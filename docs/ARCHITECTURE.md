# EDSCAN / ELEIIH — Architecture Document

## 1. Purpose

This repository is the **Elliott Dynamic Process Simulation** system, historically known as **EDSCAN** / **ELEIIH**. It is a Fortran 77–era engineering simulator for analyzing the **steady-state and transient behavior of centrifugal and axial compressor trains**, including drivers (steam turbines, motors, generators), process piping volumes, valves, coolers, anti-surge controls, and related plant equipment.

The branded run banner in the code is:

> **** ELLIOTT DYNAMIC PROCESS SIMULATION ****

Primary uses include:

- Compressor train sizing and map-based performance studies
- Transient response to trips, startups, recycle/blowoff, and load changes
- Anti-surge and process control strategy evaluation
- Steam turbine / motor / generator shaft dynamics
- Post-processing plots from simulation time histories

---

## 2. System Context

```text
┌──────────────────┐     namelist / cards      ┌─────────────────────┐
│  Engineer / Case │ ─────────────────────────▶│  Simulation Core     │
│  Input (DATA)    │                           │  (check / main)     │
└──────────────────┘                           └─────────┬───────────┘
                                                         │
                         PLDATA (binary)                 │ DATA.list
                         ┌───────────────────────────────┤
                         ▼                               ▼
              ┌────────────────────┐          ┌────────────────────┐
              │ Plot / Curve Tools │          │ Text listing       │
              │ eleiih24, showcurve│          │ (datap / print*)   │
              │ smoothcurve        │          └────────────────────┘
              └────────────────────┘
```

External dependencies (historical SunOS / PRIME environment):

| Library / path | Role |
|---|---|
| `/home/svlib/*.a` | Graphics, utilities, date/time, curve libraries |
| `/u/lib/gaspro.a` | Gas property routines |
| `/u/lib/primos.a` | Portability / PRIME compatibility layer |
| `SDIR = /home/edscan/SunOS` | Preprocessed `.f` compile directory |

The checked-in binaries (`check`, `eleiih24`, etc.) are **32-bit SPARC ELF** artifacts from that environment; they are not runnable on typical modern Linux x86_64 hosts without a SPARC toolchain/emulator and the missing proprietary libraries.

---

## 3. Architectural Style

The architecture is a **monolithic, common-block-centric process simulator**:

1. **Shared global state** — nearly all physics and control state lives in Fortran `COMMON` blocks declared in `ELEIIHCO`.
2. **Component library** — each equipment type is a subroutine that reads/writes indexed slots in those commons (`IND` = component number).
3. **Case-specific topology** — plant wiring is expressed by a generated (or hand-written) `CONFIG` subroutine that calls component routines in order. The repository ships a **stub** `CONFIG`/`RUN`; real cases replace these.
4. **Nested nonlinear iteration** — flow balances, shaft speeds, and valve solutions are closed by `SSERCH` / `SERCH` search loops.
5. **Time marching** — transient studies advance `TIME` via `AUTOS` → `VAR` → `CONFIG`, with trapezoidal / first-order lag integrations stored in `/DYN/`.

This is not a layered OOP design; it is a classic engineering-code pattern: **common memory + procedural modules + per-case driver**.

---

## 4. Logical Layers

### 4.1 Executive / I/O layer

| Module | Responsibility |
|---|---|
| `main.f` | Open `DATA` / `DATA.list` / `PLDATA`; call `RUN`, then loop run cards through `PRINTA` → `TELLIO` → `AUTOS` |
| `autos.f` | Time/variable sweep: for each step call `VAR`, optional `TIMVAR`, then `CONFIG`, then print/plot |
| `var.F` | Maps sweep variable `NVAR` onto physical quantities (time, RPM, PI, TI, WG, …) |
| `printa.f` / `print*.f` | Case header and specialized listings |
| `datap.f` / `datapl.f` | Periodic result printout and binary plot dump |
| `setvar.f` / `setint.f` / `setlog.F` | Pack/unpack namelist arrays for input |
| `input.f`, `blocin.f`, `setin.f` | Component design-point initialization |

### 4.2 Plant configuration layer

| Module | Responsibility |
|---|---|
| `config.f` | **Case topology driver** (stub in repo; real cases call volumes, compressors, valves, controllers, `CONVG`, `DYNAMS`, …) |
| `run.F` | Optional case-specific setup hook (stub) |
| `setsys.F` / `setmul.F` / `setcon.F` | Multi-section / multi-train bookkeeping |
| `ICONFG(100)` | Component type codes used for printing |
| `ICONT(100)` | Controller type codes |
| `JCON(10)` | Flow-boundary condition type per driven system |

### 4.3 Equipment / physics layer

Grouped by domain:

**Gas path / fluid network**

- Volumes: `volume`, `involv`, `involm`, `divolv`, `dvolum`, `sdlvol`, `qinvolv`, `header`, `provol`, `intvol`
- Compressors: `comprs` + `cencom` / `axcom` + maps (`commap`, `axmap`, `svamap`)
- Expanders: `expdr`, `expdrs`, `expmap`
- Valves / recycle: `valve`, `pvalv`, `dvalv`, `avalve`, `bvalve`, `svalve`, `tvalve`, `reclin`, `xreclin`, `vent`
- Coolers / heat transfer: `cooler`, `dcoolr`, `hetxfr`, `vhtxfr`, `qcal`
- Flow junctions: `combin`, `comitr`, `brncho`, `fsum`, `mix`, `segment`
- Quench / sidestream: `quench`, `qsdlvol`, `sqcont`

**Drivers / shaft**

- Steam turbines: `turbin`, `turbs`, `steamc`, `pring`, steam props (`steam`, `stmho`, `stmph`, `stmvo`, `tprop`, `gamma`)
- Motors / generators: `motor`, `motitr`, `synmot`, `rsynmot`, `syngen`
- Shaft dynamics: `dynams`, `spint`, `lotorq`, `brake`
- Inertia / shaft map: `/SHAFTS/` (`ISHAFT`, `CCINER`)

**Controls**

- PID family: `pidc`, `pidwr`, `pidrwr`
- Process/speed interfaces: `fcontl`, `pcontl`, `pdcont`, `spgov`, `mvcont`, `fvcont`, `pvcont`, `sgcont`, `ssgcon`, `fsgcont`
- Actuators / ramps: `valve` (τ dynamics), `slewc`, `ramp`, `rampsw`, `stimc`, `SoftStart`

**Thermodynamics / maps / numerics**

- Gas props: `zcalc`, `molwt`, `dens`, `delpt`, `delzrt`
- Curve readers: `famc`, `famc2`, `bivc`, `sserch`, `serch`
- Integrators / lags: `trint`, `timcc`, `deriv`, `taucal`

### 4.4 Post-processing layer

| Program | Role |
|---|---|
| `eleiih24` | Main plotter: reads `PLDATA` + `PLOT` requests → drawings / CSV |
| `showcurve` / `smoothcurve` | Map/curve visualization utilities |
| `eleiih01` / `eleiih01.pl` | Job/control helpers (JCL converter lineage) |
| `cvt` | Conversion utility binary |

---

## 5. Runtime Data Flow

```text
DATA (formatted) ──▶ MAIN
                       │
                       ├─ RUN()                 # case hook
                       └─ loop cards:
                            NVAR,VINC,FIV,VIN,INDV,NP,NPLOT
                              │
                              ▼
                           PRINTA / TELLIO
                              │
                              ▼
                            AUTOS
                              │
                 ┌────────────┴────────────┐
                 │ for NT = 1 .. NTIME     │
                 │   VAR(...)              │  # set TIME or swept param
                 │   CONFIG()              │  # full plant residual solve
                 │   DATAP / DATAPL        │  # print & plot samples
                 └─────────────────────────┘
                              │
                    DATA.list + PLDATA
```

Inside a typical `CONFIG` pass (conceptual):

```text
Initialize / update boundary conditions
    │
    ▼
For each process train / section:
    volumes → compressors → coolers → valves → recycles
    │
    ▼
CONVG / DCNVG   ── nested SSERCH closes mass-flow balance (FGES)
    │
    ▼
Controllers (PID / surge / speed governor) update POPEN, setpoints
    │
    ▼
DYNAMS          ── shaft speed from ΣGHP and inertia (or HP iteration)
    │
    ▼
Convergence flags (SPEED, ISTART, CONTRL) gate outer loops
```

---

## 6. Shared Memory Model

Central include: **`ELEIIHCO`** (also inlined into many preprocessed `.f` files).

| COMMON | Contents |
|---|---|
| `/SCALAR/` | Time step `T`, constants (`SQF`, `BH`, `GC`, …), system indices (`NCO`, `INCO`, `JCON`, `NSYS`, `IMAX`) |
| `/TITLES/` | Run title, dates, `ICONFG`, `ICONT`, counts `NPART`/`NCONT`/`NVALV` |
| `/BLOGIC/` | Logical modes: `FRONT`, `SPEED`, `CONTRL`, `DESGN`, `RAMPS`, `CHECK`, surge flags, … |
| `/DESIGN/` | Design-point arrays (`*D` suffix): `WGD`, `PID`, `FID`, `RPMD`, `VOL`, maps, valve τ, … |
| `/PARAMS/` | Instantaneous state: `PI/TI/VI/ZI/FI/QI`, `PD/TD/…`, `RPM`, `GHP`, `SMG`, valve flows, … |
| `/PARAM2/` | Extra params (`WGI`) |
| `/DYN/` | Dynamic history buffers `XT`, `TIMR`, PID internals, limits, biases |
| `/FSUM_C/` | Side-stream flow sums into/out of volumes |
| `/SHAFTS/` | Component→shaft map and polar inertias |

Default numeric constants are set in **`ELEIIHDA`** (e.g. `T=0.1`, `TOL=0.05`, `SPCON=50155.28`, engineering unit factors).

Namelist mirror for input: **`ELEIIHNL`**.

**Capacity limits (hard-coded):** up to ~100 components, ~100 controllers, ~20 valves, ~10 shafts/systems, dynamic buffer `XT(2,2700)`.

---

## 7. Component Type Taxonomy

Printed names from `datap.f` (`CONFNM`), indexed by `ICONFG(I)+1`:

| Code (ICONFG) | Name | Typical meaning |
|---:|---|---|
| 0 | ???? | Unset / unknown |
| 1 | VOLM | Process volume |
| 2 | COMP | Compressor |
| 3 | COOL | Cooler |
| 4 | TURB | Turbine |
| 5 | STCT | Steam chest |
| 6 | EXPT | Extraction |
| 7 | SURG | Surge-related element |
| 8 | FLOW | Flow element |
| 9 | PRES | Pressure element |
| 10 | SPGV | Speed governor |
| 11 | EXPD | Expander |
| 12 | PVOL | Pressure volume |
| 13 | VALV | Valve |
| 14 | TEMP | Temperature element |
| 15 | LOAD | Load |
| 16 | MOTR | Motor |
| 17 | GENR | Generator |
| 18 | POSI | Position |
| 19 | SPED | Speed |
| 20 | BRAK | Brake |
| 21 | SLNC | Silencer |

---

## 8. Boundary / Solver Architecture

### 8.1 Flow closure (`CONVG` / `DCNVG`)

Each driven system `IND` iterates guessed throughput `FGES(IND)` until a boundary residual is satisfied. `JCON(IND)` selects the residual:

| JCON | Boundary condition |
|---:|---|
| 1 | Constant system resistance / operating line |
| 2 | Constant discharge volume pressure |
| 3 | Constant discharge pressure |
| 4 | Choked-flow expander area match |
| 5 | Sideload first section (flow + pressure) |
| 6 | Sideload intermediate section |
| 7 | Sideload last section (constant discharge volume P) |

### 8.2 Generic search engine (`SSERCH` / `SERCH`)

Supports nested iterations identified by integer slots. Modes encode:

- Multiplicative vs additive steps
- Binary vs linear-interpolation search
- Auto-iteration when `F == X` is the goal
- Min/max iteration counts and perturbation size

This is the **backbone numerical method** of the code: physics modules compute residuals; search modules adjust free variables until flags such as `ISTART` / `SPEED` become true.

### 8.3 Shaft solution (`DYNAMS`)

For shaft `IND`:

\[
\dot{N} \propto \frac{\sum \mathrm{GHP}}{I \cdot N}
\]

with trapezoidal integration (`SPINT`) and optional synchronous motor/generator constraints. In ramp / steady modes it may iterate turbine valve position (`POPEN`) to balance horsepower instead of integrating speed.

---

## 9. Build Architecture

`Makefile` builds:

| Target | Description |
|---|---|
| `main.a` | Executive objects (`MFILES`) |
| `rest.a` / `rest.so` | Physics/control library (`RFILES1` + `RFILES2`) |
| `check` | Full linked simulator |
| `eleiih24` | Plot program |
| `eleiih01` | C helper |
| `showcurve` / `smoothcurve` | Curve tools |

Compile pattern for most modules:

1. `f77 -F file.F` → preprocess into `$SDIR/file.f` (expands `#include "ELEIIHCO"`)
2. `f77 -c` → object
3. Archive / link with external `svlib` / `gaspro` / `primos`

Wrapper script `make` remotes builds to host `ss10` when not already there — reflecting a 1990s–2000s Sun workstation farm.

---

## 10. Key Architectural Implications

1. **Case = code.** Topology is not a data graph; it is Fortran call order in `CONFIG`. Changing plant layout means regenerating or editing that routine.
2. **Index-addressed state.** All components share parallel arrays; correctness depends on consistent `IND` / controller / valve numbering.
3. **Tight coupling via commons.** Any routine can read/write global state; there is no encapsulation boundary beyond naming convention.
4. **Iteration-driven physics.** Explicit DAE solvers are not used; nested fixed-point / search loops approximate simultaneous equations each time step.
5. **Platform lock-in.** SPARC binaries, SunOS paths, and proprietary libraries mean modern rebuild needs a porting project (gfortran + replacement libs), not a simple `make`.
6. **Dual history.** Comments and conditionals show ports among **PRIME**, **TEK**, and **SunOS**; several `.old` / dated variants of the same routine remain in-tree.

---

## 11. Recommended Mental Model for Maintainers

Think of EDSCAN as:

> A **component-based fluid/mechanical simulator** where the **plant schematic is compiled into `CONFIG`**, the **state vector lives in `ELEIIHCO` commons**, and **every time step re-solves a nested set of nonlinear loops** for flows, pressures, controls, and shaft speeds.

To modify behavior safely:

1. Identify the component routine and its `IND` contract.
2. Trace which free variable `SSERCH` adjusts and which residual it closes.
3. Confirm design-point init (`DESGN` / `SETIN`) vs transient path (`TIME > 0`).
4. Update print/plot codes (`ICONFG` / parameter codes) if new outputs are needed.
5. Rebuild on a compatible Fortran toolchain with the required support libraries.
