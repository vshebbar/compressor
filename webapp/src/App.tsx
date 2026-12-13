import { useMemo, useState, useTransition } from "react";
import {
  CartesianGrid,
  Legend,
  Line,
  LineChart,
  ResponsiveContainer,
  Tooltip,
  XAxis,
  YAxis,
} from "recharts";
import { preset, runSimulation } from "./sim/engine";
import {
  defaultParams,
  type ControlMode,
  type SimParams,
  type SimResult,
} from "./sim/types";
import "./App.css";

type Scenario = SimParams["scenario"];

const SCENARIOS: { id: Scenario; label: string; blurb: string }[] = [
  {
    id: "trip",
    label: "Process trip",
    blurb: "Downstream resistance jumps — surge valve should open.",
  },
  {
    id: "surgeTest",
    label: "Near-surge",
    blurb: "Severe backpressure stressing anti-surge PID.",
  },
  {
    id: "speedRamp",
    label: "Speed ramp",
    blurb: "Governor tracks a rising RPM setpoint.",
  },
  {
    id: "steady",
    label: "Steady",
    blurb: "Baseline hold with light control activity.",
  },
];

function num(v: string, fallback: number) {
  const n = Number(v);
  return Number.isFinite(n) ? n : fallback;
}

export default function App() {
  const [params, setParams] = useState<SimParams>({ ...defaultParams });
  const [result, setResult] = useState<SimResult | null>(() =>
    runSimulation(defaultParams),
  );
  const [pending, startTransition] = useTransition();

  const chartData = useMemo(() => result?.samples ?? [], [result]);

  function patch(partial: Partial<SimParams>) {
    setParams((prev) => ({ ...prev, ...partial }));
  }

  function applyScenario(id: Scenario) {
    const next = { ...params, ...preset(id) };
    setParams(next);
    startTransition(() => setResult(runSimulation(next)));
  }

  function run() {
    startTransition(() => setResult(runSimulation(params)));
  }

  return (
    <div className="page">
      <header className="hero">
        <div className="hero-copy">
          <p className="eyebrow">Elliott dynamic process simulation</p>
          <h1>EDSCAN</h1>
          <p className="lede">
            Run a compressor-train transient in the browser — volumes, map,
            hot-gas recycle, surge PID, and speed governor — ported from the
            classic Fortran architecture.
          </p>
          <div className="cta-row">
            <button type="button" className="btn primary" onClick={run} disabled={pending}>
              {pending ? "Running…" : "Run simulation"}
            </button>
            <span className="cta-note mono">
              sample engine · not linked to legacy SPARC binaries
            </span>
          </div>
        </div>
        <div className="hero-visual" aria-hidden="true">
          <div className="rotor" />
          <div className="rotor-ring" />
        </div>
      </header>

      <section className="section">
        <div className="section-head">
          <h2>Scenario</h2>
          <p>One disturbance at a time. Pick a case, tune controls, run.</p>
        </div>
        <div className="scenario-grid">
          {SCENARIOS.map((s) => (
            <button
              key={s.id}
              type="button"
              className={`scenario ${params.scenario === s.id ? "active" : ""}`}
              onClick={() => applyScenario(s.id)}
            >
              <strong>{s.label}</strong>
              <span>{s.blurb}</span>
            </button>
          ))}
        </div>
      </section>

      <section className="section controls">
        <div className="section-head">
          <h2>Controls & plant</h2>
          <p>PID / surge / governor knobs map to the EDSCAN commons.</p>
        </div>
        <div className="control-grid">
          <fieldset>
            <legend>Surge / HGB</legend>
            <label>
              Mode
              <select
                value={params.surgeMode}
                onChange={(e) =>
                  patch({ surgeMode: e.target.value as ControlMode })
                }
              >
                <option value="auto">Auto PID</option>
                <option value="manual">Manual open</option>
                <option value="off">Off</option>
              </select>
            </label>
            <label>
              PROP
              <input
                type="number"
                step="1"
                value={params.surgeProp}
                onChange={(e) => patch({ surgeProp: num(e.target.value, params.surgeProp) })}
              />
            </label>
            <label>
              REST (I)
              <input
                type="number"
                step="0.5"
                value={params.surgeRest}
                onChange={(e) => patch({ surgeRest: num(e.target.value, params.surgeRest) })}
              />
            </label>
            <label>
              Manual position
              <input
                type="range"
                min={0}
                max={1}
                step={0.01}
                value={params.surgeManual}
                onChange={(e) =>
                  patch({ surgeManual: num(e.target.value, params.surgeManual) })
                }
              />
              <span className="mono">{params.surgeManual.toFixed(2)}</span>
            </label>
            <label>
              Recycle Cv
              <input
                type="number"
                value={params.recycleCv}
                onChange={(e) =>
                  patch({ recycleCv: num(e.target.value, params.recycleCv) })
                }
              />
            </label>
          </fieldset>

          <fieldset>
            <legend>Speed governor</legend>
            <label>
              Mode
              <select
                value={params.govMode}
                onChange={(e) =>
                  patch({ govMode: e.target.value as ControlMode })
                }
              >
                <option value="auto">Auto</option>
                <option value="manual">Manual</option>
                <option value="off">Fixed</option>
              </select>
            </label>
            <label>
              RPM setpoint
              <input
                type="number"
                value={params.govSetRpm}
                onChange={(e) =>
                  patch({ govSetRpm: num(e.target.value, params.govSetRpm) })
                }
              />
            </label>
            <label>
              PROP
              <input
                type="number"
                value={params.govProp}
                onChange={(e) =>
                  patch({ govProp: num(e.target.value, params.govProp) })
                }
              />
            </label>
            <label>
              REST (I)
              <input
                type="number"
                value={params.govRest}
                onChange={(e) =>
                  patch({ govRest: num(e.target.value, params.govRest) })
                }
              />
            </label>
            <label>
              Drive HP max
              <input
                type="number"
                value={params.driveHpMax}
                onChange={(e) =>
                  patch({ driveHpMax: num(e.target.value, params.driveHpMax) })
                }
              />
            </label>
          </fieldset>

          <fieldset>
            <legend>Run / machine</legend>
            <label>
              End time (s)
              <input
                type="number"
                value={params.tEnd}
                onChange={(e) =>
                  patch({ tEnd: num(e.target.value, params.tEnd) })
                }
              />
            </label>
            <label>
              Δt (s)
              <input
                type="number"
                step="0.01"
                value={params.dt}
                onChange={(e) => patch({ dt: num(e.target.value, params.dt) })}
              />
            </label>
            <label>
              Trip at (s)
              <input
                type="number"
                value={params.tripAt}
                onChange={(e) =>
                  patch({ tripAt: num(e.target.value, params.tripAt) })
                }
              />
            </label>
            <label>
              Design RPM
              <input
                type="number"
                value={params.rpmDes}
                onChange={(e) =>
                  patch({ rpmDes: num(e.target.value, params.rpmDes) })
                }
              />
            </label>
            <label>
              Surge fraction
              <input
                type="number"
                step="0.01"
                value={params.surgeFrac}
                onChange={(e) =>
                  patch({ surgeFrac: num(e.target.value, params.surgeFrac) })
                }
              />
            </label>
          </fieldset>
        </div>
        <div className="run-bar">
          <button type="button" className="btn primary" onClick={run} disabled={pending}>
            {pending ? "Integrating…" : "Run simulation"}
          </button>
        </div>
      </section>

      {result && (
        <section className="section results">
          <div className="section-head">
            <h2>Results</h2>
            <p>
              Time histories mirror EDSCAN listing columns: flow, pressures,
              RPM, SMG, valve positions.
            </p>
          </div>

          <div className="stats">
            <div className="stat">
              <span>Min surge margin</span>
              <strong className={result.summary.minSmg < 0.05 ? "bad" : "ok"}>
                {result.summary.minSmg.toFixed(3)}
              </strong>
            </div>
            <div className="stat">
              <span>Max recycle</span>
              <strong>{result.summary.maxRecycle.toFixed(1)} lb/s</strong>
            </div>
            <div className="stat">
              <span>Final PD</span>
              <strong>{result.summary.finalPd.toFixed(1)} psia</strong>
            </div>
            <div className="stat">
              <span>Final RPM</span>
              <strong>{result.summary.finalRpm.toFixed(0)}</strong>
            </div>
            <div className="stat">
              <span>Disturbance</span>
              <strong>{result.summary.tripped ? "Active" : "None"}</strong>
            </div>
          </div>

          <div className="charts">
            <ChartCard title="Pressures & surge margin">
              <ResponsiveContainer width="100%" height={260}>
                <LineChart data={chartData}>
                  <CartesianGrid stroke="rgba(231,240,242,0.08)" />
                  <XAxis
                    dataKey="t"
                    stroke="#8aa3a8"
                    tick={{ fill: "#8aa3a8", fontSize: 11 }}
                    label={{ value: "Time (s)", position: "insideBottom", offset: -2, fill: "#8aa3a8" }}
                  />
                  <YAxis
                    yAxisId="p"
                    stroke="#8aa3a8"
                    tick={{ fill: "#8aa3a8", fontSize: 11 }}
                    label={{ value: "P (psia)", angle: -90, position: "insideLeft", fill: "#8aa3a8" }}
                  />
                  <YAxis
                    yAxisId="s"
                    orientation="right"
                    stroke="#8aa3a8"
                    tick={{ fill: "#8aa3a8", fontSize: 11 }}
                    label={{ value: "SMG", angle: 90, position: "insideRight", fill: "#8aa3a8" }}
                  />
                  <Tooltip
                    contentStyle={{
                      background: "#0b1f24",
                      border: "1px solid rgba(231,240,242,0.15)",
                    }}
                  />
                  <Legend />
                  <Line yAxisId="p" type="monotone" dataKey="pi" name="PI" stroke="#5eb3b4" dot={false} strokeWidth={2} />
                  <Line yAxisId="p" type="monotone" dataKey="pd" name="PD" stroke="#e8a54b" dot={false} strokeWidth={2} />
                  <Line yAxisId="s" type="monotone" dataKey="smg" name="SMG" stroke="#6fbf8b" dot={false} strokeWidth={2} />
                </LineChart>
              </ResponsiveContainer>
            </ChartCard>

            <ChartCard title="Speed, recycle & actuators">
              <ResponsiveContainer width="100%" height={260}>
                <LineChart data={chartData}>
                  <CartesianGrid stroke="rgba(231,240,242,0.08)" />
                  <XAxis
                    dataKey="t"
                    stroke="#8aa3a8"
                    tick={{ fill: "#8aa3a8", fontSize: 11 }}
                    label={{ value: "Time (s)", position: "insideBottom", offset: -2, fill: "#8aa3a8" }}
                  />
                  <YAxis
                    yAxisId="r"
                    stroke="#8aa3a8"
                    tick={{ fill: "#8aa3a8", fontSize: 11 }}
                    label={{ value: "RPM / flow", angle: -90, position: "insideLeft", fill: "#8aa3a8" }}
                  />
                  <YAxis
                    yAxisId="v"
                    orientation="right"
                    domain={[0, 1]}
                    stroke="#8aa3a8"
                    tick={{ fill: "#8aa3a8", fontSize: 11 }}
                    label={{ value: "Valve", angle: 90, position: "insideRight", fill: "#8aa3a8" }}
                  />
                  <Tooltip
                    contentStyle={{
                      background: "#0b1f24",
                      border: "1px solid rgba(231,240,242,0.15)",
                    }}
                  />
                  <Legend />
                  <Line yAxisId="r" type="monotone" dataKey="rpm" name="RPM" stroke="#e8a54b" dot={false} strokeWidth={2} />
                  <Line yAxisId="r" type="monotone" dataKey="fiRecycle" name="Recycle" stroke="#5eb3b4" dot={false} strokeWidth={2} />
                  <Line yAxisId="v" type="monotone" dataKey="popenSurge" name="HGB valve" stroke="#d65a4a" dot={false} strokeWidth={2} />
                  <Line yAxisId="v" type="monotone" dataKey="popenGov" name="Gov valve" stroke="#8aa3a8" dot={false} strokeWidth={2} />
                </LineChart>
              </ResponsiveContainer>
            </ChartCard>
          </div>

          <details className="table-wrap">
            <summary>Sample table (EDSCAN-style columns)</summary>
            <div className="table-scroll">
              <table>
                <thead>
                  <tr>
                    <th>TIME</th>
                    <th>FI</th>
                    <th>PI</th>
                    <th>PD</th>
                    <th>QI</th>
                    <th>RPM</th>
                    <th>EF</th>
                    <th>SM</th>
                    <th>HGB</th>
                    <th>GOV</th>
                    <th>GHP</th>
                  </tr>
                </thead>
                <tbody>
                  {chartData
                    .filter((_, i) => i % 8 === 0)
                    .map((row) => (
                      <tr key={row.t}>
                        <td>{row.t.toFixed(2)}</td>
                        <td>{row.fi.toFixed(1)}</td>
                        <td>{row.pi.toFixed(1)}</td>
                        <td>{row.pd.toFixed(1)}</td>
                        <td>{row.qi.toFixed(0)}</td>
                        <td>{row.rpm.toFixed(0)}</td>
                        <td>{row.ef.toFixed(3)}</td>
                        <td>{row.smg.toFixed(3)}</td>
                        <td>{row.popenSurge.toFixed(3)}</td>
                        <td>{row.popenGov.toFixed(3)}</td>
                        <td>{row.ghp.toFixed(0)}</td>
                      </tr>
                    ))}
                </tbody>
              </table>
            </div>
          </details>
        </section>
      )}

      <footer className="footer">
        <p>
          Browser physics engine inspired by EDSCAN modules (
          <code>CONVG</code>, <code>DYNAMS</code>, <code>SGCONT</code>,{" "}
          <code>SPGOV</code>, <code>RECLIN</code>). Legacy Fortran still needs
          case-specific <code>CONFIG</code> and SunOS libraries to rebuild
          natively — see <code>docs/</code> in the repo.
        </p>
      </footer>
    </div>
  );
}

function ChartCard({
  title,
  children,
}: {
  title: string;
  children: React.ReactNode;
}) {
  return (
    <div className="chart-card">
      <h3>{title}</h3>
      {children}
    </div>
  );
}
