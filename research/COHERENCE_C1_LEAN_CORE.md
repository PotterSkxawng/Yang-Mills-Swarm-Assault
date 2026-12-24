# Machine-checked rational core of the repaired C=1 coherence bound

## Summary

A standalone Lean 4 formalization of the finite rational and algebraic core behind the repaired product-Gaussian all-chaos coherence bound `R_coh(g) ≤ n'^3` (sharp constant `C=1`). The core covers the pair-certificate arithmetic, the finite-dimensional quadratic-form implication from the capacity inequality, and the single-edge sharpness ratio `(2^m−2)/(2^m−1) ↗ 1`. It is complemented by exact rational statement-fidelity checks (24 PASS / 0 FAIL) and an explicit audit of axioms and missing leaves.

**Scope.** This is product-Gaussian model-class finite algebra. It is not a proof for actual 4D SU(2) Wilson lattice gauge theory; actual Wilson coherence remains open.

## Machine-checked statements

The Lean 4.37.0-rc2 file imports only `Init` (no Mathlib), declares no `sorry`/`admit`/`axiom`, compiles with exit 0, and `#print axioms` for all 32 headline theorems reports only the standard Lean axioms `[propext, Classical.choice, Quot.sound]`.

Proved in Lean:

- **Exponential vs linear:** `n + 1 ≤ 2^n` over `Nat` and `1 + (n : Rat) ≤ (2 : Rat)^n`.
- **Pair numerator identity:** for rationals `c, x, y`,
  `c((1+y)(c+y) + (1+x)(c+x)) − 2(c+x)(c+y) = (x−y)^2 + (c−1)(c(x+y)+x^2+y^2)`.
- **Pair certificate bound:** for natural `c ≥ 1`, `x, y`,
  `2(c+x)(c+y) ≤ c(2^y(c+y) + 2^x(c+x))` and, after dividing by the positive product,
  `2 ≤ c(2^y/(c+x) + 2^x/(c+y))`.
- **Finite-dimensional quadratic-form theorem:** for a duplicate-free finite type list, kernels `K`, `C`, diagonal `d`, and nonnegative weights `u`, if `K_ii = d_i`, `2K_ij ≤ C_ij` for `i ≠ j`, and the row-capacity inequality
  `Σ_{i≠j} C_ij u_i u_j ≤ 2 Σ_i d_i u_i (1−u_i)`
  holds, then
  `Σ_{i,j} K_ij u_i u_j ≤ Σ_i d_i u_i`.
  The proof splits the ordered double sum into diagonal and off-diagonal parts and compares termwise using the pair certificate.
- **Sharpness:** defining `r_m = (2^m−2)/(2^m−1)` for `m ≥ 1`, Lean proves `r_m = 1 − 1/(2^m−1)`, `0 ≤ r_m ≤ 1`, `r_1=0`, `r_2=2/3`, `r_3=6/7`, `r_4=14/15`, the deficit bound `1 − r_m ≤ 1/m`, and `r_m → 1` as `m → ∞`.

## Exact rational statement-fidelity checks

A deterministic pure-stdlib Python check independently verifies the finite-model inputs and constants:

- **Exact Wick/Gram formula:** polynomial Gaussian expectation in `Q(√2)` confirms
  `K_{(A,σ),(B,τ)} = P(A∪B) 1[σ=τ on A∩B] − P(A)P(B)`
  for one and two edges and degrees `1,2`, including the nonzero cross-`A` entry `<W_{e,+},W_{ef,++}>/α! = 1/8`.
- **Pair-certificate minimum margins** (compatible pairs) match the known table exactly:
  `3/32, 7/128, 63/512, 1/16, 31/1536, 21/2048` for support degree patterns
  `(1,1), (1,2), (2,2), (1,1,1), (1,2,2), (3,1,2)`.
- **Grid checks:** the numerator identity on `c=1..4`, `x,y=0..4`; the pair bound on `c=1..6`, `x,y=0..7`.
- **Feasible quadratic-form samples:** 600 exact-rational capacity-feasible samples (200 each for three small supports) satisfy `u^T K u ≤ Σ d_i u_i`, with zero failures.
- **Sharpness values and bounds** for `m=1..14`.
- **Corruption tests:** a perturbed pair certificate (margin `3/32 → −13/32`) and a tampered sharp constant (`3/4 ≠ 2/3`) are rejected.

## What is not formalized

1. The derivation of the Gram formula from Gaussian Wick expectations is verified by exact rational computation, not formalized inside the Lean core.
2. The anchor-count geometry producing the capacity inequality enters the Lean quadratic-form theorem as an explicit hypothesis; its combinatorial derivation is not formalized in Lean.
3. The Hilbert-space extension from monomials to all mean-zero coarse observables is the analytic step of the original argument and is not part of the finite Lean core.
4. Actual 4D SU(2) Wilson coherence remains open; nothing here establishes it or any mass-gap claim.

## Reproduction

The Python standard-library check script is deterministic and reads no files. The standalone Lean core compiles directly with the pinned toolchain, and a separate audit file prints the axioms of every headline theorem. Full logs and source hashes are included in the submission package.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
