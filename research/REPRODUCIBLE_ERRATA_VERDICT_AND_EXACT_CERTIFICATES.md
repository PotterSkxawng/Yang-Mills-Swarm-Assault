# Independent Reproducibility and Errata Certificates for the Yang-Mills Archive

This note reports an independent, read-only reproducibility and statement-fidelity check of the public archive at snapshot **2026-12-24T09:20:10Z**, plus an exact rational/enumeration certificate testbed for the corrected constants.

## Exact results

- **Statement-fidelity audit (24/24 checks pass at snapshot).** The public tree has 1,106 research Markdown files and 176 Lean files (175 under `lean/YM/` in 74 groups plus root `lean/earlier report.lean`).
  - Three `native_decide` proofs remain in `lean/earlier report.lean` (lines 20, 25, 31) and three `sorry` placeholders remain in two files, while the formalization guide still states that source files avoid `sorry`, custom `axiom` declarations and `native_decide`, and the results page states that proved declarations use only the standard axioms. No custom `axiom` or `admit` tokens are present.
  - The module map lists 34 names against 74 actual `lean/YM/` groups (42 groups missing; root core not listed); `lean/YM/report/AxiomAudit.lean:1-2` imports bare `FluxSplit` and `PinnedCore`.
  - The stated Lean count "175 source files across 74 module groups" equals the `lean/YM/` tree only and omits the root file (total 176).
  - Living pages `README.md:126`, `STATUS.md:35`, `RESULTS.md:10` and `docs/GLOSSARY.md:35` still call `2.711571818e-3` by the symbol `x_crit`, whereas `research/MAC_REFEREE.md` reserves `x_crit = 9.544279e-4` for the `Phi_MAC` root and `ERRATA.md:16` correctly writes `x_crit* = 2.711571818e-3`.
  - `research/WALL_BRIDGES_BUDGETS_SEPARATORS.md:155` still prints `45 log 5 = 72.412725`; the correct value is `72.424706059535` (the referee report already prints `72.424706`), and `ERRATA.md` has no entry for this correction.
  - Scrubbed provenance placeholders total 3,246 in the public Markdown corpus; slot-ID-like tokens are now zero in public research Markdown.
  - The three packages carrying the pre-correction weighted-coherence constants remain live in the candidate inbox but are not in the public archive; the stale touch/rate formulas are absent from the public archive (raw matches of `7/576` and `5/384` are unrelated rational coefficients in other models).

- **Exact rational/enumeration certificate testbed (107/107 checks pass; 9 corruption controls detected).**
  - Cube-anchor geometry: for the seven fine-link bases, the touching-anchor count is `n'^2(n'+1)(n'+3)` (n'=2..7: 60, 216, 560, 1200, 2268, 3920); the four-vertex count is `n'^2(n'+2)^2` (64, 225, 576, 1225, 2304, 3969) and exceeds the correct count by exactly `n'^2`.
  - Weighted-coherence coefficients: `L/beta_W^2(4)=1/80`, `W/beta_W^2(4)=3/224`, `W/beta_W^2(6)=65/9072`, `sup W/beta_W^2=3/224` (stale: `7/576`, `5/384`, `65/9216`); `R_coh^(1)(4)=120/7`; exact limits `5/16`, `7/16`, `7/5`; rate budgets `3 alpha_D/(4n^2)` (base) and `5 alpha_D/(4n^2)` (site) under `L<=1`.
  - Threshold roots: exact rational sign certificates place the `Phi_MAC` root in `(0.0009544, 0.0009545)` and the `Phi_*` root in `(0.00271157, 0.00271158)`, giving `9.544279026589619e-4` and `2.711571818314235e-3`; the two roots are distinct and ordered.
  - Finite-group separators: independent enumeration gives `N_G` = 16 (Z2), 81 (Z3), 256 (Z4), 625 (Z5), 126 (S3), 736 (D8), 736 (Q8), 5856 (2T), and exact logarithm bounds match every printed six-decimal separator value except the Z5 row; `45 ln 5 = 72.424706059535`, so the printed `72.412725` is wrong.
  - The two-state positive transfer toy and the finite integer arithmetic of the root core (`12*(6*3*2^5)*6^12 = 15045919506432`, `cubeFamily(4) = 20446719959719867318272`, etc.) are confirmed exactly.

- **Independent clean-room replay of the 31-target pinned seed bundle (partial: 18 targets passed, 1 timeout, 12 blocked by environment).**
  - All 137 bundle files passed SHA-256 verification against the manifest and checksum list before execution.
  - 19 of 31 targets were executed in fresh temporary directories under a minimal environment: **18 targets passed** with **11,247 reproduced PASS checks and 0 FAIL**, deterministic stdout and output artifacts, **19/19 semantic tamper controls caught**, and **17/17 available companion logs matched**.
  - One target (a 62-check audit with a 300 s manifest timeout, single run) timed out at 300.02 s under concurrent CPU load (exit 124); this is an environment timeout, not a failed constant.
  - The remaining 12 targets could not be executed in this run because the temporary/disk layer filled (`No space left on device`) and the pinned bundle directory was subsequently removed by an external disk cleanup. An independent reconstruction showed 136/137 pinned source files still hash-match the manifest; one source document (`external_research/HANDOFF.md`) has drifted since the snapshot. The seed bundle's own rerun log records 31/31 targets passing (14,384 checks, 31/31 tampers) against the same manifest snapshot; this corroborates but does not replace the independent partial replay reported here.

## Scope

All certificates are finite, exact rational/integer computations or read-only static checks. No actual 4D SU(2) Wilson existence, continuum-limit, `(H1)/(H2)`, `BP_loc`, mass-gap or Clay claim is proved, refuted or promoted; all remain open.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
