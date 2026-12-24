# Independent replication and referee report: constrained pure-link separators, `BP_loc`, and gauge compression

**Scope.** This report independently replicates the core computations and exact algebra behind the campaign's constrained pure-link and finite-model separator results. Every positive result verified here is a finite-algebra, finite-enumeration, toy, or constrained pure-link/layered model-class theorem. No actual finite-β four-dimensional SU(2) Wilson theorem, top-tier/a candidate result, or mass-gap claim is made; those targets remain open.

## 1. Verdict at a glance

- All available seed check suites were rerun read-only from scratch: 335, 322, 164, 22, and 31 checks passed with zero failures; three exact two-dimensional Z2 compression/refinement scripts exited cleanly and reproduced the reported exact brackets and fixed-torus frontier.
- An independent pure-stdlib verifier (exact integer/Fraction arithmetic, exhaustive small toys, graph potentials) passed 208 checks with 0 failures.
- No seed theorem was refuted. All results are confirmed at their stated constrained-pure-link/finite-model scope; actual Wilson targets remain open.

## 2. What was independently checked

1. **Layered finite-group separator and `BP_loc`.** Exact sign-character tables for S3, D8, and S4 (homomorphism, class function, mean zero, variance one, sup-norm one); constants `varpi = 1 − m^4 = 15/16` at `m = 1/2` and `9/16·m² = 9/64`; exact four-dimensional cube-translate count `n'^4`; legal geometry `n'^2 < |S|` and `ε = (n0/L0)^4`. Exhaustive exact two-line and three-line layered Z2 toys confirm that only even full-line matched subsets have nonzero conditional expectation, with squared norm exactly `m^4` (`1/16` at `m = 1/2`, `81/625` at `m = 3/5`); single-line odd matched modes project to zero exactly. Thus the sign-character phase-selection argument and `BP_loc(n', 1 − m^4)` survive hostile replication. Extension to non-±1 real class functions was not claimed by these results and remains open.
2. **Deterministic common-mode layered `BP_loc` and gauge ordering.** Independent box/cycle-potential checks confirm zero net special-link weight on every tested non-path cycle (1536, 532, 1431, 107, 621, and 1971 fundamental cycles across two torus sizes and several box sides, including boxes straddling the origin). Independent 200-trial tests for S3 and Q8 confirm the repaired conjugation prescription `U_e = g_x U0_e g_y^{-1}` is gauge covariant (200/200) and path-telescoping (200/200); the literal inherited right-multiplication ordering fails gauge covariance in most trials (188/200 for S3, 168/200 for Q8). The `BP_loc(n',1)` proof, `E'=0`, and `C_A=∞` separator survive at constrained pure-link scope.
3. **Finite-group counts and restricted-holonomy defect.** Exact enumeration gives `c4(Z2)=16`, `c4(Z3)=81`, `c4(S3)=126`, `c4(Q8)=736`, with the centralizer identity `c4 = Σ_g c3(C_G(g))`. Exact rational identities confirm `Z(S)^16/Z(2S) = (NΩ/|G|)^15` and `DΩ = 15 ln(NΩ/|G|)`, including negative defect for a single orbit and failure thresholds above `|G|`. Exact Q8 two-dimensional character moments and the variance/E′ algebra for the nonabelian layered separator replicate.
4. **Two-dimensional Z2 compression and exact brackets.** The exact full-space/invariant decomposition, rational brackets, twisted-sector table, and two-dimensional `4×4 → 2×2` product-Haar fixed-torus frontier `(CA_min, CB_min) = (1/2, 1/4)` were reproduced. Clarification: the uniform `CB_min = 1` statement is a large-torus infimum, not a lower bound on every fixed small torus; each exact certificate lists 7 nontrivial complement sectors plus the gauge-invariant sector (8 total).

## 3. Scope and errata

No errata are required against the verified claims. The only scope clarification is that the potential odd matched-line subtlety belongs to the general non-±1 class-function extension (open), not to the proved sign-character `g = χ` theorem, whose density contains only even line subsets. All actual-Wilson `BP_loc`, `(H1)`, `(H2)`/`(H2)_diag`, `E`/FVC, and mass-gap statements remain open.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
