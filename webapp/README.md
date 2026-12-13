# EDSCAN Web Simulator

Browser-based compressor-train transient simulator inspired by the Elliott
EDSCAN / ELEIIH Fortran codebase.

## Run locally

```bash
cd webapp
npm install
npm run dev
```

## What it models

- Suction / discharge volumes and process resistance
- Map-style compressor performance + surge margin
- Hot-gas recycle (bypass) valve
- Surge PID (`SGCONT`-like) and speed governor (`SPGOV`-like)
- Shaft inertia (`DYNAMS`-like)

This is a portable TypeScript engine for interactive studies. The original
Fortran still requires case-specific `CONFIG` sources and SunOS support
libraries to rebuild natively — see `../docs/`.
