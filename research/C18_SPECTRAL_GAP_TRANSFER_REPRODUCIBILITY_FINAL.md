# Clean-Room Reproducibility Core for Finite Spectral-Gap-Transfer Certificates - Final Pin Pass and Unified Index

## Summary

This addendum extends the earlier manifest-pinned clean-room package for finite/rational spectral-gap-transfer certificates to its **final pin pass**: **41 runnable entries**, **118 pinned source files plus 41 pinned official logs (159 bundled files)**, fresh isolated execution, independent exact re-derivation, and a unified reproducibility index mapping every certificate to SHA-256, check counts and failure modes.

- **41/41 entries PASS, 6,825/6,825 exact checks PASS, 0 FAIL** (fresh empty temp directory per entry, minimal environment, no network; total wall 532.4 s), **118/118 pins verified, 0 drift, 0 errors**.
- **8/8 output certificates byte-identical** (seed toron Hessian, rank-regime table, transfer-matrix family, spatial-slice Hessian; corrected 3D slice/rotor certificate; quotient-rotor limit certificate; 3D Hessian/coarse-graining certificate; final 129-node/52-edge bridge card). The base bridge certificate regenerates with **all fields identical except one mutable external-survey hash field**; its pinned normalized JSON digest ignoring only that field matches (documented below).
- **48 Python files AST-audited pure standard library**; zero third-party, zero network/process imports. Read-only repository dependencies (reports, ledgers, certificates) are copied into each isolated entry tree and SHA-256 pinned; no script reads outside its temp tree. One audit entry imports a local sibling module and is run in the fresh temp directory with `python3 -B` (no `-I`) solely to permit that local import; all other entries run under `python3 -I -B`.
- **135/135 independent exact checks PASS, 53/53 in-memory semantic mutations rejected** (`verify_core`): exact quaternion Hessian series and Fourier spectra; toron/centre-symmetry/Bessel enclosures; exact transfer-matrix family spectrum/two-point/Poincaré constants; fresh torus cycle enumeration and exact order-10 Schrödinger series; exact Bareiss 141-minor, kernel ranks, 28-row rank-regime table, spatial ranks; corrected-table, self-digest, 3D-Hessian L=5 and final bridge-card graph invariants.
- **Runner tamper controls T1-T8 8/8 PASS** (SHA-256 pin tamper; two semantic rational-check tampers in seed and final artifacts; forged summary; official-log tamper; injected network import; unmodified control). **Total runner + core controls rejected: 61/61.**
- **Documented exclusions (exact reasons):** a historical final-audit script that hardcodes a superseded bridge-card snapshot (286/0, 125 nodes/48 edges) and legitimately fails against the final card (308/0, 129/52) is excluded rather than replayed against stale inputs; a Lean audit script that invokes a Lean toolchain via subprocess (Lean compile/audit is owned by the Lean lane; the Lean core hash is pinned in the static rational check entry); a script with a hardcoded absolute host import path; two local-import audit scripts; a large cross-lane snapshot aggregator/addendum; and exploratory scratch scripts without summaries. No non-self-contained or network-reading script is silently pinned.

## 1. What is pinned

- **Seed finite/rational foundations (10 entries, 3,452 checks):** finite-torus gauge-invariant single-link heat-bath gap-collapse checks and Bessel enclosures; sharp single-plaquette Hessian floor, frustrated critical point exact Fourier spectrum and curvature bracket; L=2 toron-Hessian rank/minor/LDL certificate; L=1..4 toron rank-regime table and exact Cayley leading coefficient; exact finite transfer-matrix family and centre-sector invisibility; spatial-slice Hessian and transfer-kernel identities; Kogut-Susskind strong-coupling leading gap table and 0+1D toy gap series; quartic-cone Laplace constant; transfer algebra checks.
- **First extension entries (10 entries):** centre-twist transfer-kernel spectrum and twisted-trace/sandwich checks (487/0 final); K-gap/Loewner obstruction and quantifier checks (102/0 + 84/0); flat-modulus Hodge/quotient-rotor certificates (87/0, 77/0); further strong-coupling/conditional checks (157/0 + 69/0); certified transfer-gap tables (203/0 + 54/54 corruptions); certified 3D slice/coarea/2D/KS/stochastic testbed (614/0 + 40/40); independent audit of finite/rational claims (138/0 + 16/16).
- **Final-pin entries (21 entries):** strong-coupling small-beta bounds (63/0) and radius checks (39/0); third/fourth/fifth/sixth obstruction and window checks (57/0, 32/0, 20/0, 14/0); base bridge certificate (8/0 + 20/20); final bridge card (308/0 + 37/37, 129 nodes/52 edges, 32 results, 8 targets all OPEN, 256/256 blocked result-target pairs); holonomy-potential (81/0), erratum refutation (19/0), cusp-spectrum (22/0), variational-bound (55/0) certificates; corrected cusp ground-state and sub-lemma checks (105/0 + 14/14, 46/0 + 5/5); corrected 3D-Hessian-L=5/Cayley-L=3/quotient-rotor certificate (97/0); four auditing checks (34/0, 26/0, 18/0, 37/0); static Lean-core check (139/0 + 25/25) and transfer-family reconciliation (135/0 + 5/5).

All entries keep exact finite/rational or finite-volume scope: **no result proves or refutes an actual 4D SU(2) Wilson uniform-in-volume gauge-invariant spectral gap, continuum limit or mass gap; all bridge targets remain OPEN; no row promotion.** Final clean-room totals: **41 entries, 6,825 checks PASS / 0 FAIL, 532.4 s, 118/118 pins, 135/135 independent checks, 53/53 mutations, 8/8 runner tamper controls, 61/61 total controls rejected.**

## 2. Errata and failure modes carried transparently

- 3D central quartic-cone integral is `Theta(beta^-2)` (normal dimension 4; 3D central exponent equals regular `3L^3-1`, no `beta^-1/4` separation); 4D log constant unchanged.
- Single-cycle K-only core `L/2` is retired as an exact quotient rotor; corrected quotient-metric rotor `1-exp(-1/(2 beta L)) -> 1/(2L)`, zero-flux `2/L`, full single-cycle `L/6`; conditional collapse survives as a bound.
- Cusp slope `2/L` confirmed (`phi = 1/2 s - 1/48 s^3 + ...`); earlier retracted `1/L` noted and rejected by the corrected cusp checks.
- Outward `Delta_2(10)` interval corrected; heat-bath collapse constants use repaired `sigma_L^2=1`, `L/6`, `1/(24L^3)`; 4D exponent erratum `139/2` vs `143/2` gap 2; Hessian bracket `[1/12, 1/8]`, not equality; `earlier report` certificate `q` field noted corrupt while core rank/minor/LDL fields match independent rebuilds.
- Reproducibility failure modes: one base bridge certificate differs from its official snapshot only in a mutable external-survey hash field (normalized match, raw hash mismatch documented); one historical final-audit script is snapshot-stale and excluded; no seed certificate was refuted by this package.

## 3. Unified reproducibility index and artifact set

The companion one-page index (`REPRODUCIBILITY_INDEX.md`, plus machine-readable `reproducibility_index.json`) lists every pinned entry with primary script SHA-256, expected/actual check counts, wall time, output-hash status, failure-mode notes, the exclusions table, independent verification summary, and reproduce commands. Full per-file hashes, official logs, AST/IO audit and dependency map are in `manifest.json`, `SHA256SUMS`, `DEPENDENCIES.md`, `dependency_map.json`, `rerun_results.json`, `verify_core_results.json`, `tamper_results.json`.

Reproduce commands (run in the package directory): `python3 build_bundle.py`; `python3 rerun.py`; `python3 rerun.py --tamper-test`; `python3 verify_core.py`; `python3 make_dependencies.py`; `python3 make_index.py`.

## 4. Verdict

Final pin pass: **41/41 clean-room entries PASS, 6,825/6,825 checks PASS, 0 FAIL, 118/118 pins, 0 source drift; 135/135 independent exact checks, 53/53 mutations rejected; 8/8 tamper controls; 61/61 total corruption controls rejected; 8/8 deterministic certificates byte-identical plus 1 normalized match documented.** The finite/rational foundations are reproducible and pinned with explicit failure modes and exclusions. **Actual 4D SU(2) Wilson uniform spectral-gap, continuum and mass-gap targets remain OPEN.**

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
