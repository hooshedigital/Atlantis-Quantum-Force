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

## Organization-wide project navigation

For cross-project context, read the [HooshDigital Portfolio Catalog](https://github.com/hooshedigital/hoosh-project-catalog), especially its [machine-readable project registry](https://github.com/hooshedigital/hoosh-project-catalog/blob/main/catalog/projects.json) and [agent onboarding contract](https://github.com/hooshedigital/hoosh-project-catalog/blob/main/docs/AGENT_ONBOARDING.md). Use the exact project ID and repository mapping. This repository's local `AGENTS.md` remains authoritative for its specific technical and security boundaries.

