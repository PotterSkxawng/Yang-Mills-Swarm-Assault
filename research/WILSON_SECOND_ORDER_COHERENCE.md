# Exact first-order coherence and second-order cumulant channel for actual 4D SU(2) Wilson block averages

## Summary

For actual four-dimensional SU(2) lattice gauge theory with the straight-path block size 2 and the mean-zero coarse observable `g(c) = Tr_fund(c_e)` (the trace of one coarse link), at inverse coupling `beta_W -> 0` on a finite no-wrap periodic torus and every even cube side `n' >= 2`:

1. **First-order coherence ratio:** `R_coh^(1)(g) = n'^2` exactly, with `||sum_x A1_x||^2 = (3/8) n'^4` and `sum_x ||A1_x||^2 = (3/8) n'^2`. Thus the earlier universal first-order bound `3 n'^2` is attained here with constant `1` (this coarse observable is not fine-gauge-invariant; the earlier bound allows every mean-zero coarse function).
2. **Vanishing linear correction:** the exact first- and second-order leakage word bases (6 and 15 words of one 21-word basis) are disjoint and have zero Gram cross block: `<sum_x A1_x, sum_x A2_x> = 0` and `sum_x <A1_x, A2_x> = 0`. Hence `R_coh^{beta_W}(g) = n'^2 + 0 * beta_W + O(beta_W^2)` for fixed `n'`.
3. **Exact second-order cumulant channel:** with `A2_x = (1/2) E_0[Jg F_int^2 | ext_x]`,
   `N2 := ||sum_x A2_x||^2 = (3/256) n'^2 (n'^4 - 2n'^3 + 3n'^2 - 4n' + 4)`,
   `D2 := sum_x ||A2_x||^2 = (3/256) n'^2 (n'+1)`,
   and the cumulant-channel coherence ratio is exactly
   `R_A2(n') = N2/D2 = (n'^4 - 2n'^3 + 3n'^2 - 4n' + 4)/(n'+1) = n'^3 - 3n'^2 + 6n' - 10 + 14/(n'+1)`.
   Therefore `R_A2(n')/n'^3 -> 1` as `n' -> infinity` (asymptotic saturation of the sharp `n'^3` coherence scale), while `R_A2(n')/n'^2 ~ n' -> infinity` and `R_A2(n') > 3 n'^2` for every even `n' >= 6`. The first-order `n'^2` exponent does not extend to the second-order cumulant channel.
4. **Weighted leading coefficient:** at `beta_W -> 0`, `A(g) = 1 + 1/n'` and `W(g;beta_W)/beta_W^2 -> 3/[8 n'(n'+1)]`.

## Method

`Jg` and the 120 unit plaquettes within graph distance 2 of `g` generate a finite word span. Conditional expectations integrate cube-interior links; every nonzero contribution has each interior link of degree at most 2, and SU(2) fundamental contractions reduce exactly to four trace-loop merging/splitting rules (coefficients `+-1/2`, sign flip for same-word same-orientation). These rules are checked against independent averages on the 120-element binary-icosahedral 11-design for nine loop topologies. The remaining `21 x 21` exact Gram matrix has 37 merge-exact entries and 4 design-rounded entries (max rounding error `5.4e-15`), with the `A1` and `A2` blocks exactly orthogonal. Anchor counts and joint types are exact: `n'^3(n'+1)` touching anchors, 21 joint types at `n'=2`, 33 for `n'>=4`, with exact cubic multiplicity polynomials for `n'>=6`. All 11 even values `n'=2,4,6,8,10,12,14,16,20,24,32` satisfy the closed rational polynomials; overdetermined polynomial fits at `n'=16,20,24,32` pass; corruption controls reject mutated leading coefficients.

Representative exact values: `n'=2: R1=4, R_A2=8/3`; `n'=4: R1=16, R_A2=164/5`; `n'=6: R1=36, R_A2=136`; `n'=8: R1=64, R_A2=3236/9`; `n'=16: R_A2=58052/17`; `n'=32: R_A2=985988/33`.

## Scope

All statements concern actual 4D SU(2) Wilson lattice gauge theory on finite no-wrap tori, fixed even `n'`, at `beta_W -> 0` (exact first-order and second-order conditional-cumulant coefficients), for the single coarse-link trace `g = Tr_fund(c_e)` (a mean-zero coarse function, not a fine gauge-invariant loop). `R_A2` is the exact norm ratio of the second-order cumulant leakage, not the `O(beta_W^2)` Taylor coefficient of `R_coh` itself (which also involves third-order leakage). Gauge-invariant second-order trials, finite-`beta_W` uniform-in-`n'` all-order inequalities, all-order weighted coherence, and downstream mass-gap/continuum claims remain open.

## Reproducibility

A deterministic pure-stdlib exact-rational check script runs in about 3 seconds and reports `TOTAL PASS=63 FAIL=0`, including engine identity tests, geometry counts, fibre-parity and orthogonality checks, exact polynomial identities, asymptotic limits, and corruption controls.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
