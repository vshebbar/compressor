import {
  defaultParams,
  type SimParams,
  type SimResult,
} from "./types";

const SPCON = 50155.28;

function clamp(x: number, lo: number, hi: number) {
  return Math.max(lo, Math.min(hi, x));
}

function lag(prev: number, target: number, tau: number, dt: number) {
  if (tau <= 1e-6) return target;
  return prev + (dt / (tau + dt)) * (target - prev);
}

/**
 * EDSCAN-inspired single-section compressor train (browser port).
 *
 * Topology: suction boundary → compressor → discharge volume → process
 * resistance, with hot-gas recycle (RECLIN without cooler).
 * Controls: surge PID (SGCONT-like) on recycle, speed governor (SPGOV-like)
 * + shaft inertia (DYNAMS-like).
 */
export function runSimulation(input: Partial<SimParams> = {}): SimResult {
  const p: SimParams = { ...defaultParams, ...input };
  const samples = [];

  let rpm = p.govSetRpm;
  let pi = p.pInlet;
  let pd = p.pInlet + 42;
  let ti = p.tInlet;
  let td = p.tInlet + 55;

  let popenSurge = p.surgeMode === "manual" ? p.surgeManual : 0;
  let popenGov = p.govMode === "manual" ? p.govManual : 0.72;
  let integSurge = 0;
  let integGov = popenGov;
  let prevErrSurge = 0;
  // Discharge volume state as excess pressure above map target
  let pdDyn = pd;

  let minSmg = 1;
  let maxRecycle = 0;
  let tripped = false;

  const nSteps = Math.max(2, Math.floor(p.tEnd / p.dt) + 1);
  const stride = Math.max(1, Math.floor(nSteps / 420));

  // Process conductance at design: Qd when dP = 42
  const gDesign = p.qDes / 42;

  for (let step = 0; step < nSteps; step++) {
    const t = step * p.dt;

    let gMul = 1; // process conductance multiplier (<1 = trip / closed valve)
    let rpmSet = p.govSetRpm;
    if ((p.scenario === "trip" || p.scenario === "surgeTest") && t >= p.tripAt) {
      tripped = true;
      const sev =
        p.scenario === "surgeTest" ? p.tripSeverity * 1.25 : p.tripSeverity;
      gMul = clamp(1 - 0.82 * sev, 0.08, 1);
    }
    if (p.scenario === "speedRamp") {
      rpmSet =
        p.govSetRpm * (0.78 + 0.22 * clamp(t / Math.max(p.tEnd, 1), 0, 1));
    }

    const nRatio = clamp(rpm / p.rpmDes, 0.25, 1.1);
    pi = lag(pi, p.pInlet, 0.5, p.dt);

    const dP = Math.max(1, pdDyn - pi);

    // Process volume flow through resistance (conductance drops on trip)
    // Default resistance matches design; higher p.resistance lowers conductance.
    const g =
      gDesign *
      gMul *
      (1.15e-6 / Math.max(p.resistance, 1e-12));
    const qProcess = g * dP;

    // Hot-gas recycle ACFM; Cv scaled so full open ≈ 0.55*Qdes at design dP
    const qRecycle =
      popenSurge * (0.55 * p.qDes) * Math.sqrt(dP / 42) * (p.recycleCv / 180);

    // Compressor throughput
    let qi = qProcess + qRecycle;
    const qIdeal = p.qDes * nRatio;
    const qMax = qIdeal * 1.12;
    qi = clamp(qi, 10, qMax);

    const qRat = qi / Math.max(qIdeal, 1);
    const hd =
      p.hDes * nRatio * nRatio * Math.max(0.2, 1 - 1.05 * (qRat - 1) ** 2);
    const ef = clamp(p.efDes * (1 - 0.4 * (qRat - 1) ** 2), 0.42, 0.9);

    // Map discharge pressure from head; volume filters PD
    const pdMap = pi + hd * 0.0015;
    // On trip, process backs up: add inventory pressure rise
    const backup = (1 - gMul) * 28 * (1 - popenSurge * 0.85);
    const pdTarget = pdMap + backup;
    pdDyn = lag(pdDyn, pdTarget, 0.55 + 0.01 * p.volDischarge, p.dt);
    pd = pdDyn;

    const qSurge = p.qDes * p.surgeFrac * nRatio;
    const smg = (qi - qSurge) / Math.max(qSurge, 1);

    const dens = 0.08 * (pi / 40) * (560 / ti);
    const fi = (qi / 60) * dens;
    const fiRecycle = (qRecycle / 60) * dens;

    const tComp = ti + hd / (0.24 * 778) / Math.max(ef, 0.35);
    td = lag(td, tComp, 1.1, p.dt);
    const tMix =
      (Math.max(qProcess, 80) * p.tInlet + qRecycle * td) /
      Math.max(qProcess + qRecycle, 80);
    ti = lag(ti, tMix, 0.9, p.dt);

    const ghp = (fi * hd) / 33000 / Math.max(ef, 0.25);

    // Surge line proxy (SGCONT): SETP from flow, compare to normalized ΔP
    const diffSig = clamp(qi / Math.max(p.qDes * nRatio, 1), 0.05, 1.25);
    // At design, setp ≈ 0.90 so valve stays shut when dP/SMR ≈ 42/55≈0.76
    const setpSurge = p.surgeRatio * 0.78 * diffSig + p.surgeBias;
    const dpNorm = (pd - pi) / Math.max(p.surgeSmr, 1);
    // ERRP = DP - SETP  → open when head high vs flow (near surge / trip)
    const errSurge = dpNorm - setpSurge;

    let surgeCmd = 0;
    if (p.surgeMode === "manual") {
      surgeCmd = p.surgeManual;
    } else if (p.surgeMode === "auto") {
      const derr = (errSurge - prevErrSurge) / p.dt;
      integSurge += (Math.max(0, errSurge) * p.dt) / Math.max(p.surgeRest, 0.05);
      // Leak integral closed so valve can reseat
      if (errSurge < -0.02) integSurge *= 0.992;
      integSurge = clamp(integSurge, 0, 1);
      surgeCmd = clamp(
        (Math.max(0, errSurge) * 100) / Math.max(p.surgeProp, 1) +
          integSurge +
          (p.surgeDert > 0 ? Math.max(0, derr) * p.surgeDert * 0.1 : 0),
        0,
        1,
      );
      if (smg < 0.1) {
        surgeCmd = Math.max(surgeCmd, clamp((0.1 - smg) * 5, 0, 1));
      }
    }
    popenSurge = lag(popenSurge, surgeCmd, p.tauValve, p.dt);
    prevErrSurge = errSurge;

    // Governor
    const errGov = (rpmSet - rpm) / p.rpmDes;
    let govCmd = p.govManual;
    if (p.govMode === "auto") {
      integGov += (errGov * p.dt) / Math.max(p.govRest, 0.05);
      integGov = clamp(integGov, 0.1, 1);
      govCmd = clamp((errGov * 100) / Math.max(p.govProp, 1) + integGov, 0, 1);
    } else if (p.govMode === "off") {
      govCmd = p.govManual;
    }
    popenGov = lag(popenGov, govCmd, p.tauValve * 1.1, p.dt);

    const driveHp = popenGov * p.driveHpMax;
    const xndot =
      (SPCON * (driveHp - ghp)) /
      Math.max(p.inertia * Math.max(rpm, 300), 1);
    rpm = clamp(rpm + xndot * p.dt, 1000, p.rpmDes * 1.1);

    minSmg = Math.min(minSmg, smg);
    maxRecycle = Math.max(maxRecycle, fiRecycle);

    if (step % stride === 0 || step === nSteps - 1) {
      samples.push({
        t: Number(t.toFixed(3)),
        rpm: Number(rpm.toFixed(1)),
        qi: Number(qi.toFixed(1)),
        fi: Number(fi.toFixed(2)),
        fiRecycle: Number(fiRecycle.toFixed(2)),
        pi: Number(pi.toFixed(2)),
        pd: Number(pd.toFixed(2)),
        ti: Number(ti.toFixed(1)),
        td: Number(td.toFixed(1)),
        hd: Number(hd.toFixed(0)),
        ef: Number(ef.toFixed(3)),
        ghp: Number(ghp.toFixed(1)),
        smg: Number(smg.toFixed(3)),
        popenSurge: Number(popenSurge.toFixed(3)),
        popenGov: Number(popenGov.toFixed(3)),
        setpSurge: Number(setpSurge.toFixed(3)),
        errSurge: Number(errSurge.toFixed(3)),
      });
    }
  }

  const last = samples[samples.length - 1];
  return {
    samples,
    summary: {
      minSmg: Number(minSmg.toFixed(3)),
      maxRecycle: Number(maxRecycle.toFixed(2)),
      finalPd: last?.pd ?? 0,
      finalRpm: last?.rpm ?? 0,
      tripped,
    },
    params: p,
  };
}

export function preset(name: SimParams["scenario"]): Partial<SimParams> {
  switch (name) {
    case "steady":
      return { scenario: "steady", tEnd: 25, surgeMode: "auto", govMode: "auto" };
    case "trip":
      return {
        scenario: "trip",
        tEnd: 40,
        tripAt: 8,
        tripSeverity: 0.75,
        surgeMode: "auto",
        govMode: "auto",
      };
    case "speedRamp":
      return {
        scenario: "speedRamp",
        tEnd: 30,
        surgeMode: "auto",
        govMode: "auto",
      };
    case "surgeTest":
      return {
        scenario: "surgeTest",
        tEnd: 35,
        tripAt: 6,
        tripSeverity: 0.9,
        surgeMode: "auto",
        govMode: "auto",
        surgeProp: 22,
        surgeRest: 3.5,
      };
    default:
      return {};
  }
}
