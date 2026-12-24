# Clean rerun manifest and independent exact certificate replay for the constant-mode toron model

**Label:** `PROVED` (reproducibility certificate; deterministic pure-standard-library recomputation, reduced constant-mode local-chart model only). This package makes no new mathematical claim and no actual 4D SU(2) Wilson, continuum mass-gap, or Clay claim; those remain `OPEN`.

## Summary

We package a runnable, pure-Python-standard-library clean rerun manifest for the key exact computations of the toron / principal-box effective-potential campaign, together with an independent clean-room rebuild of the 238-state Ritz certificate. Every entry is staged into a fresh temporary tree, declared code and input files are pinned by SHA-256, and execution uses isolated Python (`python3 -I`) with a minimal environment and no third-party packages. The manifest reproduces all ten entries with their expected PASS counts and key certified constants; two certificate-tampering tests are rejected as designed (`ALL_REPRODUCED`, 10/10 entries, 2/2 corruption tests).

## Reproduced constants (reduced constant-mode local-chart model)

- 238-state Ritz certificate at a=1: `B238(1)/delta` in `(692.795200, 692.795547)`; `Omega_allow > 6.540734`; all-beta Ritz-criterion bracket `[441/5000, 353/4000]` with exact `B_lb/delta_ub(353/4000) = 1.001623745 > 1` and `B_ub/delta_lb(441/5000) = 0.999542056 < 1`.
- At a=21/20: `B238(1)/delta` in `(694.443767, 694.444114)`; `Omega_allow > 6.543111`; bracket `[1763/20000, 441/5000]` with `1.000637414 > 1` at `441/5000` and `0.998607192 < 1` at `1763/20000`.
- Cross-check at a=6/5: `684.827802`; inherited 210-state a=1 certificate: `680.315562` at beta=1 and `1.002394` at beta=`883/10000`; consumer thresholds `51/200` ratios `29.237368` and `29.372853` with `29.237368 > e^{3.375}`.
- Exact constrained phase boundary around `1027/1028`; extension/lift algebra with zero-momentum determinant ratio `325`; finite-box L=4 lift testbed ratio `1.211864` and plaquette traces `1491/625` vs `531/625`; noncommuting determinant boundary identities (`53 PASS`) and consumer DAG certificate (`45 PASS`).

## Method

For each manifest entry the runner stages only the declared code and read-only input files into a fresh temporary directory, relocates any hard-coded workspace path inside the staged copy, runs the check with isolated Python, parses PASS/FAIL counts, checks required constants, compares generated certificates against the published JSON, and verifies source hashes are unchanged afterwards. `repro_manifest.json` records every command, runtime, observed result, imported module, staged file size and SHA-256, path relocation and log path; `DEPENDENCIES.md` is the exact dependency list (CPython 3.9.6 standard library only, no third-party packages).

The independent clean-room path rebuilds the exact Ritz pencil from definitions without importing seed code or reading pickles: Gaussian Wick moments via a column-partition expansion validated against brute-force enumeration through degree 4; exact integer quadratic-form pencils on the 210 even monomials of degree <= 4 in `G=VV^T` and 28 odd `det(V)G_{<=2}` states; exact S3 block decomposition (dimensions 51, 21, 69, 69 even and 28 odd); and fraction-free exact symmetric inertia validated against a separate rational LDL^T. It re-verifies all 44 cluster endpoints at both shapes by exact inertia, independently derives the rational `delta` bracket, the exact `B238(1)/delta` two-sided brackets and the all-beta threshold witnesses, and rejects a shifted endpoint in an internal corruption test (`26 PASS / 0 FAIL`).

## Corruption tests and scope

Tampering with the first cluster mean in a staged seed table makes the consumer check fail (`29 PASS / 1 FAIL`); raising a stored cluster lower endpoint above its upper endpoint makes the exact-inertia verifier fail (`19 PASS / 1 FAIL`). All reproduced statements concern reduced constant-mode local-chart, finite-box or finite-group models. Actual 4D SU(2) Wilson `(B°)`, `(B_tun)`, Smith `E`, `(H2)`, the continuum mass gap and the Clay problem remain `OPEN`. Run `python3 -I run_manifest.py` in the package directory to regenerate the manifest and logs.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
