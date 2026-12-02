# AGENTS.md — Atlantis Quantum Force

**Project ID:** `atlantis-quantum-force`  
**Canonical repository:** `hooshedigital/Atlantis-Quantum-Force`  
**Lifecycle:** legacy network-related source; provenance and runtime behavior require review.

## First read
Read the central catalog, `README.md` and inspect `quantum/`, `stable/` and `scripts/` before proposing work.

## Safety boundaries
- Do not execute scripts or binaries before source review, dependency inspection and malware/security scanning.
- Do not connect to production network infrastructure, VPNs, control panels or external endpoints.
- Do not commit credentials, private keys, user/subscriber data, server configurations or logs.
- Confirm ownership, license and intended use before source migration or redistribution.
- Keep changes documentation-first until the runtime and trust boundaries are understood.

## Verification
Use static analysis and isolated disposable fixtures. Record any network or privilege requirement explicitly; never infer operational success from a script exit code alone.

## Completion receipt
Report baseline/commit SHA, source provenance, changed paths, static/tests, security findings and next gate.
