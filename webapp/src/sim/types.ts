export type ControlMode = "auto" | "manual" | "off";

export interface SimParams {
  /** Integration step, seconds */
  dt: number;
  /** End time, seconds */
  tEnd: number;

  /** Suction volume ft³ */
  volSuction: number;
  /** Discharge volume ft³ */
  volDischarge: number;

  /** Design compressor volume flow ACFM */
  qDes: number;
  /** Design head (ft·lbf/lbm proxy / pressure-rise scale) */
  hDes: number;
  /** Design speed RPM */
  rpmDes: number;
  /** Design efficiency */
  efDes: number;
  /** Polar inertia proxy */
  inertia: number;
  /** Surge flow fraction of design at design speed */
  surgeFrac: number;

  /** Process resistance (higher → higher PD for given flow) */
  resistance: number;
  /** Inlet pressure psia */
  pInlet: number;
  /** Inlet temperature °R */
  tInlet: number;
  /** Molecular weight */
  molWt: number;

  /** Recycle valve Cv */
  recycleCv: number;
  /** Valve open time constant s */
  tauValve: number;

  /** Surge controller */
  surgeMode: ControlMode;
  surgeProp: number;
  surgeRest: number;
  surgeDert: number;
  surgeRatio: number;
  surgeBias: number;
  surgeSmr: number;
  /** Manual recycle position 0..1 when surgeMode=manual */
  surgeManual: number;

  /** Speed governor */
  govMode: ControlMode;
  govProp: number;
  govRest: number;
  govSetRpm: number;
  govManual: number;
  /** Max driver HP */
  driveHpMax: number;

  /** Scenario disturbance */
  scenario: "steady" | "trip" | "speedRamp" | "surgeTest";
  tripAt: number;
  tripSeverity: number;
}

export interface SimSample {
  t: number;
  rpm: number;
  qi: number;
  fi: number;
  fiRecycle: number;
  pi: number;
  pd: number;
  ti: number;
  td: number;
  hd: number;
  ef: number;
  ghp: number;
  smg: number;
  popenSurge: number;
  popenGov: number;
  setpSurge: number;
  errSurge: number;
}

export interface SimResult {
  samples: SimSample[];
  summary: {
    minSmg: number;
    maxRecycle: number;
    finalPd: number;
    finalRpm: number;
    tripped: boolean;
  };
  params: SimParams;
}

export const defaultParams: SimParams = {
  dt: 0.05,
  tEnd: 40,
  volSuction: 80,
  volDischarge: 120,
  qDes: 12000,
  hDes: 28000,
  rpmDes: 10000,
  efDes: 0.82,
  inertia: 180,
  surgeFrac: 0.55,
  resistance: 1.15e-6,
  pInlet: 40,
  tInlet: 560,
  molWt: 28.5,
  recycleCv: 180,
  tauValve: 0.8,
  surgeMode: "auto",
  surgeProp: 35,
  surgeRest: 8,
  surgeDert: 0.4,
  surgeRatio: 1.08,
  surgeBias: 0.02,
  surgeSmr: 55,
  surgeManual: 0,
  govMode: "auto",
  govProp: 20,
  govRest: 12,
  govSetRpm: 10000,
  govManual: 0.75,
  driveHpMax: 8500,
  scenario: "trip",
  tripAt: 8,
  tripSeverity: 0.7,
};
