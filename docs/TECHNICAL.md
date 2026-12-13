# EDSCAN / ELEIIH — Technical Document

## 1. Overview

**EDSCAN** (Elliott Dynamic Simulation / ELEIIH family) is a double-precision Fortran process simulator for compressor trains and associated plant equipment. This document describes technical contracts: data structures, algorithms, I/O formats, module APIs, build details, and operational constraints.

Companion document: [`ARCHITECTURE.md`](./ARCHITECTURE.md).

---

## 2. Language, Precision, and Conventions

| Item | Convention |
|---|---|
| Language | FORTRAN 77 with vendor extensions; some C helpers |
| Default floating type | `REAL*8` via `IMPLICIT REAL*8 (A-H,O-Z)` |
| Integers | Default `INTEGER`; some `INTEGER*2` / `INTEGER*4` in plot code |
| Include mechanism | `#include "ELEIIHCO"` (cpp-style) or inlined by `f77 -F` |
| Member banner | `C MEMBER NAME  XXXXX` on most routines |
| Indexing | 1-based Fortran arrays; component index `IND` |
| Units | Engineering English units (psia, °R, lb/s, RPM, HP, ft³, …) |

### 2.1 Important physical constants (`ELEIIHDA`)

| Symbol | Default | Role |
|---|---:|---|
| `S` | 60 | Seconds per minute factor (flow averaging / residuals) |
| `SQF` | 144 | in²/ft² (specific volume formula) |
| `BH` | 33000 | ft·lbf/min per HP |
| `B` | 550 | ft·lbf/s per HP |
| `PY` | π | Geometry |
| `GC` | 32.2 | Gravity constant |
| `BT` | 778 | Mechanical equivalent of heat (ft·lbf/Btu) |
| `BG` | 2545 | Btu/HP·hr |
| `SPCON` | 50155.28 | Shaft dynamics scaling (`XNDOT = SPCON*ΣGHP/(I*N)`) |
| `T` | 0.1 | Default integration time step (s) |
| `TOL` | 0.05 | Flow/pressure search tolerance scale |
| `IMAX` | 15 | Default max search iterations |

Gas constant usage: when molecular weight changes,

```text
R(IND) = 1545 / WG(IND)
```

---

## 3. Global State Reference

### 3.1 Per-component gas-path state (`/PARAMS/`, `/DESIGN/`)

Naming pattern for station properties:

| Prefix/suffix | Meaning |
|---|---|
| `*I` | Inlet / suction side instantaneous |
| `*D` (state) | Discharge / downstream instantaneous (`PD`, `TD`, …) |
| `*D` (design arrays in `/DESIGN/`) | Design-point values (`PID`, `TID`, `FID`, `RPMD`, …) |
| `*R` | Reference / rated map point |
| `FOLI` / `FOLD` | Inlet / outlet mass flow along primary path |
| `FI` / `FD` | Total mass flow in / out (includes side streams) |
| `FSUM(IND,1|2)` | Side inflow / outflow additions |

Core thermodynamic relation used throughout:

```text
V = Z * R * T / (P * SQF)
Q = F * V
```

### 3.2 Control / dynamic state (`/DYN/`)

| Array | Role |
|---|---|
| `XT(2,2700)`, `TIMR(2,2700)` | Generic 1st-order / trapezoidal integrator storage (slot-addressed) |
| `PROP`, `REST`, `DERT` | PID P / I / D tuning |
| `SETP`, `SENS`, `ERR` | Setpoint, measured, error |
| `PIDO`, `PIDI` | Controller output / internal setpoint |
| `CLIM`, `CLIMLO` | Output clamps |
| `RANGL`, `RANGH` | Transmitter range |
| `POPEN` | Normalized valve / governor position [0,1] |
| `SMG`, `SMR` | Surge margin / reference |
| `TAUV`, `TOPEN`, `TCLOSE` | Valve time constants / stroke times |

### 3.3 System topology indices (`/SCALAR/`, `/TITLES/`, `/SHAFTS/`)

| Symbol | Role |
|---|---|
| `NPART` | Number of modeled components |
| `NCONT` | Number of controllers |
| `NVALV` | Number of explicit valves (separate print block) |
| `NSYS` | Current driven-system index during solve |
| `INCO(k)`, `NCO(k)` | First/last component index of system `k` |
| `NIT(k)` | Iteration / terminal component for system `k` |
| `JCON(k)` | Boundary condition type (see Architecture §8) |
| `ISHAFT(i)` | Shaft number owning component `i` |
| `CCINER(i)` | Inertia contribution of component `i` |
| `ICONFG(i)` | Component type code for listings |
| `ICONT(j)` | Controller type code |

---

## 4. Executive Program Contract

### 4.1 `MAIN`

1. Sets `IOUT` (historically unit 6 terminal, overridden to 3 for TEK listing file).
2. Opens:
   - unit 5 → `DATA` (formatted input)
   - unit `IOUT` → `DATA.list`
   - unit 7 → `PLDATA` (unformatted plot database)
3. Calls `SETSIG`, `RUN`.
4. Reads run cards until EOF:

```text
READ(5, *) NVAR, VINC, FIV, VIN, INDV, NP, NPLOT
```

| Field | Meaning |
|---|---|
| `NVAR` | Sweep variable selector (1 = TIME, 2 = RPM, 3 = PI, …) |
| `VINC` | Increment |
| `FIV` | Final value |
| `VIN` | Initial value |
| `INDV` | Component/index for the swept variable |
| `NP` | Print every N steps (and interesting events) |
| `NPLOT` | Nonzero enables `DATAPL` plot samples |

Plot sample budget guard: if the implied sample count exceeds 24576 points, `FIV` is truncated.

### 4.2 `AUTOS` loop

```text
NTIME = int((FIV - VIN)/VINC + 1.01)
for NT = 1 .. NTIME:
    VAR(...)
    if NVAR==1 and TIME>0: TIMVAR
    if interesting: DATAP [+ DATAPL]
    CONFIG
    if interesting or mod(NT-1,NP)==0 or last: DATAP [+ DATAPL]
```

`interesting` forces high-rate print around events (trips, surge actions, etc.).

### 4.3 `VAR` sweep map (`NVAR`)

| NVAR | Variable assigned |
|---:|---|
| 1 | `TIME` (and `T = VINC` as Δt) |
| 2 | `RPM` on shaft components |
| 3 | `PI` |
| 4 | `TI` |
| 5 | `WG` |
| 6 | `XK` |
| 7 | `PP` |
| 8 | `GHPD` |
| 9 | `SVA` |
| 10 | `PD` |
| 11 | `PEX` |
| 12 | `FEX` |
| 13 | `FC` |
| 14 | `TCI` |
| 15 | `A` |
| 16 | `CV` |
| 17 | `POPEN` |
| 18 | `CPC` |
| 19 | `PFLO` |
| 20 | `CLIM` (negated) |
| 21 | `TOR` |
| 22 | `TDD` |
| 23 | `DLPD` |

---

## 5. Component Technical Notes

### 5.1 Design vs operating pass

Most equipment routines begin:

```fortran
IF (.NOT. DESGN(IND)) GO TO 100
CALL SETIN(IND)
... one-time design initialization ...
DESGN(IND) = .FALSE.
100 CONTINUE
... every-call operating calculations ...
```

`DESGN` starts `.TRUE.` for all indices (`ELEIIHDA`). First visit loads design maps / sets derived design flows; later calls skip that cost.

### 5.2 Volumes

Typical volume residual (mass accumulation):

```text
ferr = (FI - FD) / S
vmcal = TRINT(IND, ferr, vmic)     ! integrate mass holdup
PD derived from equation of state and VOL
```

Specializations:

| Routine | Behavior |
|---|---|
| `INVOLV` | Inlet volume + optional throttle; sideload-aware |
| `DIVOLV` | Discharge volume + throttle |
| `SDLVOL` / `QSDLVOL` | Side-stream volumes (optional quench) |
| `HEADER` | Mix parallel trains into a header volume with lag (`TIMCC`) |
| `DCOOLR` / `COOLER` | Volume with ΔP and heat transfer |

### 5.3 Compressors

Pipeline for centrifugal machines (representative):

1. `COMPRS` — load map once via `COMMAP(MAP(IND), …)`; seed `FID`/`RPMD`/`HDD` from map if unset.
2. `CENCOM` — evaluate operating point (head, efficiency, power) from current `QI`, `RPM`, inlet conditions.
3. `DELPT` / `DELZRT` — correct map outputs for off-design suction conditions.
4. Surge margin `SMG` from operating point vs surge line (`ASURGE` for axial / stator-vane cases).

Axial path uses `AXCOM`, `AXMAP`, `SVAMAP`, `ACOMPR`.

### 5.4 Valves

Multiple valve models share a pattern:

1. Controller produces demanded position / Cv fraction (`PIDC`, surge controllers, …).
2. Actuator dynamics: first-order lag (`VALVE` with `TAUV`) or open/close slew (`SLEWC` with `TOPEN`/`TCLOSE`).
3. Flow from upstream P/T and downstream P using Fisher-style characteristics (`VCHAR`) and flow-parameter helpers (`FPARM`, `FPRM2`).
4. Recycle / blowoff topology via `RECLIN` / `XRECLIN` (links source component, destination or silencer, anti-surge controller).

### 5.5 Steam turbines

`TURBIN` (condensing, no extraction):

1. Force steam fluid constants (`WGD=18`, critical P/T).
2. `TURBS` map evaluation → `DELPT` → `TPROP`.
3. Subtract bearing + windage losses scaled by speed ratio.
4. Torque: `TOR = BH * GHP / (2π * RPM)`.

Steam property helpers: `STEAM`, `STMHO`, `STMPH`, `STMVO`, `GAMMA`, `TSAT`. Steam chest: `STEAMC`, ring pressure `PRING`.

### 5.6 Shaft dynamics (`DYNAMS`)

Inputs: shaft number `IND`, governor controller `INDI` (0 if motor), sync machine component `INDG` (0 if none).

Transient (non-ramp):

```text
SUMHP = Σ GHP(i) for ISHAFT(i)==IND   [special sync handling]
SSINER = Σ CCINER(i)
XNDOT = SPCON * SUMHP / (SSINER * RPM)
RPMC  = SPINT(IND, XNDOT, RPM)        ! trapezoidal integrate
iterate RPM until |RPM - RPMC| < 0.01
```

Sync motor options:

- Torque-limited: clamp at `VR * RPMD`, back-solve electrical HP when clamped.
- Stiff sync: force `RPM = RPMD`, solve required `GHP`.

Ramp / steady HP balance iterates `POPEN` of the governor to drive `SUMHP → 0` (after subtracting inertial term when `TIME>0`).

---

## 6. Control Algorithms

### 6.1 `PIDC` — PID with anti-reset windup

```text
SENS = RANGE(measured)
SP   = RANGE(setpoint)
ERR  = SENS - SP
XERI = derivative-filtered (-ERR) via RLDLG if DERT>0
integral state updated trapezoidally
YOUT = CSC + integral/REST , clamped to [0, CLIM]
PIDO = proportional_term + YOUT , clamped
```

When `CLIM < 0`, controller is forced to a fixed output magnitude (`manual` / disabled dynamic integrate path).

Related: `PIDWR`, `PIDRWR` (variants without ranging / for intermediate valves).

### 6.2 Anti-surge (`SGCONT` / `SSGCON` / `FSGCONT`)

`SGCONT` builds a dimensionless differential-pressure setpoint from flow-based calculated ΔP signature, compares to measured `PD-PI`, and drives recycle via `PIDC` + `VALVE`/`SLEWC`.

`SMSTD` selects conventional vs classic EDSCAN surge-margin definition.

### 6.3 Process / speed interfaces

| Routine | Role |
|---|---|
| `SPGOV` | Speed governor |
| `FCONTL` | Flow control ↔ speed governor |
| `PCONTL` / `PDCONT` | Pressure control ↔ speed governor |
| `MVCONT` / `FVCONT` / `PVCONT` | Mass / volume / pressure path valve controls |
| `EXTCON` | Extraction control |

---

## 7. Numerical Methods

### 7.1 `SSERCH` / `SERCH`

Iteration descriptor `ITTYPE` bit-field (from source comments):

| Bits | Meaning |
|---|---|
| +0 / +1 | Multiplicative vs additive perturbation |
| +0 / +2 | Wait for hi-lo bracket vs extrapolate early |
| +0 / +4 | Binary search vs linear interpolation |
| +0 / +8 | Residual goal vs `F==X` auto-iteration |

Each logical iteration channel `I` keeps its own history so **nested** searches (flow inside volume inside shaft) do not collide.

### 7.2 Integrators / filters

| Routine | Use |
|---|---|
| `TRINT` | Trapezoidal / holdup integration for volumes |
| `SPINT` | Speed integration |
| `TIMCC` | First-order lag (headers, filters) |
| `RLDLG` | Rate / derivative lag for PID D-term |
| `DERIV` | Numerical d/dt from stored history |
| `SLEWC` | Asymmetric slew-rate limit |
| `RANGE` | Linear transmitter scaling |

### 7.3 Steady vs transient

- `TIME == 0`: initialize states, often solve algebraic balances with different `SSERCH` settings; many modules set `TD=TI`, `PD=PI` (or `PST`).
- `TIME > 0`: dynamic residuals active; `TIMVAR` may adjust step-related logic when sweeping time.

`RAMPS=.TRUE.` switches shaft solution into prescribed-speed / HP-iteration mode for control studies.

---

## 8. Input / Output Formats

### 8.1 `DATA` file

Formatted Fortran input consumed on unit 5. Typical contents (case-dependent):

1. Namelist `/NAMEL/` variables (see `ELEIIHNL`) and/or free-form cards processed by case `RUN`/`INPUT` paths.
2. One or more **run mode** cards: `NVAR VINC FIV VIN INDV NP NPLOT`.

Exact card layout beyond the run loop is case-specific because `CONFIG`/`RUN` are stubs in this tree.

### 8.2 `DATA.list`

Human-readable listing: run banner, CPU timing, per-component table:

```text
COMP LOC FI PI TI QI HD HP RPM EF SM FD PD TD QD
```

then valves and controller tables (`ST SS SV ER PB RT DT CK CP UP CO VO LM`).

### 8.3 `PLDATA`

Unformatted binary plot database written by `DATAPL`, read by `eleiih24`.

Header concepts (from `eleiih24.f`):

- `NTC`, `NPC`, `NUC` — counts of type codes, parameter codes, user constants
- `TC(*)`, `PC(*)`, `UC(*)` — code tables
- `UPT`, `NPT`, `IPT`, `NET` — pointer structures into saved samples
- Sample matrix sized up to `MAXPLOT = 24576`

### 8.4 Plot request language (`PLOT`)

`eleiih24` reads title + encoded plot requests:

```text
abccddeeffgghhiijjkk...
```

Where fields select line style, axis placement, type/component/parameter triples for X and one or more Y series. Trailer `0x` can suppress grid. Also supports labeled macro lines (`L name text`) and CSV export (`PLOT.csv`).

### 8.5 Runtime fingerprint

`running()` writes `running` with PID, hostname, and optional `(msg = value)` progress (e.g. current `TIME`) for operators monitoring long jobs.

---

## 9. Program Inventory (Build Targets)

| Artifact | Sources (primary) | Purpose |
|---|---|---|
| `check` | `MFILES` + `RFILES1` + `RFILES2` + `timvar.o` + `gaspro` + `primos` | Full simulator |
| `main.a` | Executive objects | Archive of I/O / sweep layer |
| `rest.a` / `rest.so` | Physics/control objects | Relocatable model library |
| `eleiih24` | `eleiih24.f` + `svlib` | Plotting |
| `eleiih01` | `eleiih01.c` | Helper |
| `showcurve` | `showcurve.F`, `pfamc2.o` | Curve display |
| `smoothcurve` | `smoothcurve.F` | Curve smoothing display |

`Makefile` expects `FC=f77`, `CC=cc`, and absolute library paths under `/home/svlib` and `/u/lib`.

---

## 10. Module Dependency Patterns

### 10.1 Typical compressor section call chain

```text
INVOLV/INVOLM  →  COMPRS/CENCOM  →  cooler/volume  →  DIVOLV
        ↑                                              │
        └──────── RECLIN (anti-surge) ◀── SGCONT ◀─────┘
CONVG(system) closes FGES
DYNAMS(shaft) closes RPM / governor
```

### 10.2 Include / common coupling

Any physics routine that needs state must include `ELEIIHCO` (or the inlined equivalent). There is **no** argument-level state object; APIs pass indices and a few locals only.

Example signatures:

```text
SUBROUTINE COMPRS(IND)
SUBROUTINE INVOLV(IND, INDC)
SUBROUTINE DYNAMS(IND, INDI, INDG)
SUBROUTINE CONVG(IND)
FUNCTION   PIDC(IND, SENV, SET, VIC)
FUNCTION   SGCONT(INDC, INDM1, INDM2, INDM3, VIC)
FUNCTION   SSERCH(I, ITTYPE, MINITC, MAXITC, DELTA)
```

---

## 11. Portability and Known Technical Debt

1. **Hard-coded host paths** in `Makefile` and some `#include "/home/edscan/src/ELEIIHCO"` lines — breaks out-of-tree builds.
2. **Stub `CONFIG` / `RUN`** — repository alone cannot simulate a plant without a case-generated configuration.
3. **Duplicate / aged sources** — many `*.old`, dated `dynams.F.*`, `invol*.new`, etc.; active objects are selected only via `Makefile` lists.
4. **Mixed line endings / preprocess artifacts** — some `.f` files contain cpp `#` lines from prior `f77 -F` expansion.
5. **SPARC 32-bit binaries** checked in — documentation/history artifacts more than portable executables.
6. **External closed-source libs** (`svlib`, `gaspro`, `primos`) required for link.
7. **Global mutable state** — thread-unsafe; single active case per process.
8. **Fixed array bounds** — large plants need source edits to raise `100` / `2700` limits.

---

## 12. Practical Workflow (Historical)

1. Prepare case input (`DATA`) and case-specific `CONFIG` (often generated offline).
2. Build `check` on SunOS build host (`make` may `rsh` to `ss10`).
3. Run simulator in the case directory (expects `DATA` present).
4. Inspect `DATA.list`; use `running` to monitor progress.
5. Author `PLOT` requests; run `eleiih24` against `PLDATA`.
6. Optionally refine curves with `showcurve` / `smoothcurve`.

Supporting Perl: `eleiih01.pl` converts legacy JCL-style decks into `SOURCE.F` / `DATA` / `PLOT` sections.

---

## 13. Variable Cheat Sheet (High-Traffic Symbols)

| Symbol | Meaning |
|---|---|
| `PI,TI,VI,ZI,FI,QI` | Inlet P, T, specific volume, Z, mass flow, volume flow |
| `PD,TD,VD,ZD,FD,QD` | Discharge analogues |
| `HD,EF,GHP,RPM,TOR` | Head, efficiency, gas HP, speed, torque |
| `WG,R,XK` | Mol weight, gas constant, Cp/Cv-related / composition param |
| `VOL,CV,A` | Geometric volume, valve Cv, area |
| `MAP,METHC` | Map ID / method selector |
| `FGES` | Guessed system mass flow (iteration variable) |
| `POPEN` | Actuator position |
| `SMG` | Surge margin |
| `TIME,T` | Simulation time and step size |
| `DESGN` | First-call design init flag |
| `CHECK` | Validation / check mode flag |
| `TRACER(i)` | Debug trace enable per iteration channel |

---

## 14. Extending the Model

To add a new equipment type:

1. Implement `SUBROUTINE NEWEQP(IND, …)` using `ELEIIHCO`.
2. Follow `DESGN`/`SETIN`/`BLOCIN` patterns; write only your `IND` slice.
3. Register type code in `ICONFG` and extend `CONFNM` in `DATAP`/`DATAPL` if it should print.
4. Call it from case `CONFIG` in the correct upstream→downstream order.
5. If it introduces a new algebraic loop, allocate a unique `SSERCH` channel ID.
6. Add object to `RFILES1`/`RFILES2` and a Makefile compile rule.
7. Document design-card fields in the namelist / case generator.

To add a controller:

1. Implement function/subroutine returning actuator demand.
2. Drive `POPEN` / valve routine; set `ICONT(j)`.
3. Ensure anti-windup and stroke limits match plant hardware assumptions.

---

## 15. Verification Tips

- Start with `TIME=0` (steady) balances before enabling transients.
- Confirm `JCON` matches the intended boundary (resistance line vs fixed P, etc.).
- Watch `DATA.list` for non-physical negatives (`FGES`, `PD`, `RPM` clamps exist but signal trouble).
- Use `TRACER(channel)` around failing `SSERCH` IDs.
- Compare compressor map operating points (`QI/QID`, `RPM/RPMD`, `HD/HDD`) against OEM maps via `showcurve`.
- For shaft issues, verify `ISHAFT`/`CCINER` coverage and sign of `GHP` (drivers vs loads).

---

## 16. Document Map

| Path | Contents |
|---|---|
| `docs/ARCHITECTURE.md` | System context, layers, data flow, build architecture |
| `docs/TECHNICAL.md` | This file — contracts, algorithms, I/O, extension guide |
| `ELEIIHCO` | Authoritative COMMON declarations |
| `ELEIIHDA` | Default DATA initialization |
| `ELEIIHNL` | Namelist field list |
| `Makefile` | Object lists and link lines |
| `main.f` / `autos.f` / `var.F` | Executive control flow |
| `sserch.f` / `convg.f` / `dynams.f` | Core solvers |
