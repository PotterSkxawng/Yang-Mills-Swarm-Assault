# Consumer-Bridge Audit of All-Order Plaquette-Channel Coherence for 4D SU(2) Lattice Gauge Theory

## Summary

This report audits the consumer bridge from *all-order plaquette-channel coherence* (PCF) to four downstream targets: the finite-box thermodynamic target `E`, the mass gap, the diagonal `(H2)`/`(H1)` block-averaging bounds, and local block-averaging (`BP_loc`). The source target PCF asks whether, at finite Wilson coupling `beta_W`, the block-observable leakage `w_x^beta(g) = (I - Q_beta) P'_{x,beta} J g` admits an all-order orthogonal factorization indexed by fine plaquettes with uniform incidence `M_S <= C n'^2`, yielding the all-order coherence inequality `R_coh^beta(g) <= C n'^2` (equivalently `<= C_R n'^3`).

**Main audit conclusions.**

1. **Two objects are conflated in the target.** PCF-A (an exact orthogonal plaquette-indexed channel factorization) implies PCF-B (the all-order coherence inequality) by Cauchy-Schwarz, but not conversely; consumers use only PCF-B. PCF-A is not well-posed at all orders as literally stated because higher-order multi-plaquette terms do not lie in single-plaquette channel spaces, and because the channel index, coupling dependence, active-support rule and uniformity domain are unpinned. A nonzero exact inner product for two anchors kills PCF-A only, never PCF-B.
2. **No bridge to the finite-box target `E`.** In the accepted 39-node consumer dependency graph, coherence feeds only the block-spin branch; the graph certifies no path from any coherence node to `E`, and no implication between the finite-box branch and the block-spin branch. `E` is equivalent to its own single-box thermal criterion `(B_*)` and remains open.
3. **The mass-gap, `(H2)_diag`, `(H1)` and `BP_loc` bridge is conditional on at least ten independent open inputs**, and PCF supplies exactly one of them (the all-order coherence root). Two inputs are routinely omitted from summary cards: (i) uniformity of the block-averaging Gram inputs on intermediate non-Wilson laws along the dyadic tower, and (ii) a quantitative closure budget `alpha_D C <= 2m(Kbar - K_0)/(m + 1 + a)` (finiteness of `C` alone is insufficient; at `m=1, a=0, K_0=0, Kbar=3/2` the budget is `3/2`, already violated by `alpha_D=1` and `C=2`).
4. **Corrected first-order baseline.** The first-order all-observable coherence bound `3 n'^2` (base-in-cube) / `5 n'^2` (site) and its four-path channels hold only for a direction-staggered pairing. On the canonical even-site straight-path block map used by the leading-order computations and the coarse-plaquette trial `g_P`, only `1/8` of fine links are assigned to coarse paths and each unit fine plaquette has `0` or `2` assigned links, never four. The accepted canonical-map first-order theorem gives the stronger baseline `R_coh^(1)(g) <= 2 n'^2` (both conventions) for all mean-zero coarse `g`, via two-path channels indexed by the perpendicular coarse-path pair of a plaquette, with anchor counts `n'^2, n'^2, n'^2, 2 n'^2` (base-in-cube) or `2 n'^2` each (site), trial value `R_coh^(1)(g_P) = n'(7n'^2+8)/(5n'+8) ~ (7/5) n'^2`, and first-order constant bracket `7/5 <= C_1 <= 2` (exact value open). In the `n'^3` normalization this is `C_R = 1`; the first-order transport feed with uniform fibre margin `alpha_D` is `kappa^(1) <= alpha_D/(2 n^2)`.
5. **Quantifier and degeneracy issues.** At `beta_W = 0` the leakage vanishes identically and `R_coh` is `0/0`; the exact-shooting tower runs to `beta_k -> infinity`, so a coupling-uniform constant `C` is required and small-coupling nonvanishing does not address the tower. Restricting coherence to gauge-invariant coarse observables bounds only a compressed transport constant, not the full one. The universal leakage bound is `L <= 1`; the sharper `L <= 1/2` and `L <= 2/(n'+3)` are product-Gaussian testbed statements and must not be imported. A constant `alpha_D C/4` in the quadratic `1/n^2` transport rate coincides numerically with a testbed-only constant in the linear `1/n` rate but is a different statement.

All four downstream targets (`E`, mass gap, `(H2)_diag`/`(H1)`, `BP_loc`) and all-order PCF-A/PCF-B remain open for actual four-dimensional SU(2) Wilson lattice gauge theory.

## 1. Definitions and established layers

- Fine periodic no-wrap torus, Wilson measure with inverse coupling `beta_W`, straight-path `b = 2` block map, cube side `n' = 2n` even.
- Coarse links `c(U)`, `Jg = g o c`, `Q_beta = E_beta[ . | c ]`, `P_beta = I - Q_beta`, `P'_{x,beta} = E_beta[ . | ext_x ]`, `w_x^beta(g) = P_beta P'_{x,beta} J g`, and `R_coh^beta(g) = ||sum_x w_x^beta(g)||^2 / sum_x ||w_x^beta(g)||^2`.
- Trial observable `g_P = chi_{1/2}(V_{[0,2]^2})` (trace of the fundamental `2x2` coarse plaquette).

Established actual-Wilson inputs used:

- **Cut-path factorization fails at small nonzero coupling.** For `x_* = (1,2,-n'+1,-n'+1)` and `y_* = (2,1,-n'+1,-n'+1)`, both have the same unique leading active fine plaquette at base `(1,1,0,0)` in the `(0,1)` plane, `Q_{1,x_*} = Q_{1,y_*}`, `||Q||^2 = <Q,Q> = 1/16`, and `<W_{x_*}(beta), W_{y_*}(beta)>_beta = beta_W^2/16 + O(beta_W^3) != 0`. This refutes signed and unsigned cut-path channel factorization, not PCF-B.
- **Canonical-map first-order coherence.** `R_coh^(1)(g) <= 2 n'^2` in both conventions for every mean-zero coarse `g` and even `n' >= 2`, with the two-path channel structure and counts above; `7/5 <= C_1 <= 2`.
- **Staggered-map first-order coherence.** `3 n'^2` / `5 n'^2` with four-path channels, valid only for the direction-staggered pairing.
- **Map geometry.** On the canonical map: `1/8` of fine links assigned; unit plaquettes with `0` (`3/4`) or `2` (`1/4`) assigned links, never four.

## 2. Consumer verdicts and shortest chain

The accepted dependency graph separates three branches: constructive existence, finite-box thermal (`E`), and block-spin coherence (`M2` → Gram/`(H2)` → gap). Coherence feeds only the block-spin branch.

- **Finite-box target `E`:** no edge from PCF. `E` is equivalent to the eventual single-box bound `theta_N^cub(s) <= s_*`, with `s_* = e^{x_*^E} - 1` the root of an explicit series equation. Neither a positive nor a negative implication from the block-spin branch to `E` is proved for actual Wilson; separators exist only in constrained pure-link classes.
- **Mass gap:** conditional on PCF-B plus uniform fibre margin `alpha_D`, level-uniform SDPI Gram inputs, diagonal-torus `(H1)` (quoted), the closure algebra, intermediate-law uniformity, the quantitative budget, the diagonal-limit and regularity inputs, constructive existence, and a thermal condition. Shortest chain:
  `PCF-B + alpha_D => kappa <= alpha_D C/n'^2 = alpha_D C/(4 n^2)`, `K_1^(2) = alpha_D C/4`;
  closure `C_B*(n) = (1 + K_0/n)(1 + r K_1/(n - K_1))`, `r = (1+a+m)/m`, with budget `alpha_D C <= 2m(Kbar-K_0)/(m+1+a)`;
  `(H2)_diag` and `BP(n_k, varpi)`, `varpi = min(1/2, 1/u)/Gamma_inf`;
  gap `m_* = 16 varpi/(625 e^2 ell)` (baseline) or `m_*^{imp} = varpi/(16 e^2 ell) = (625/256) m_*` (repaired constant; ideal maxima `8/(625e^2) = 0.00173229...` and `1/(32e^2) = 0.00422923...`, with exact rational certificate `8/(625e^2) < 61407/23338112 = 9/3416 - (1/2)(9/3416)^2 < log(3425/3416) < 1/(32e^2)`);
  then diagonal limit, `Z`/regularity, existence and thermal input yield the gap statement.
- **`(H2)_diag`:** same chain truncated at the Gram closure; weighted branch additionally needs a uniform weighted-coherence bound, which diagonal coherence does not imply.
- **`(H1)`:** independent input; diagonal-torus version quoted only, all-tori open.
- **`BP_loc`:** only through `(H1) + (H2)_diag => BP(n_k, varpi) => BP_loc`, with local parameter `eps = varpi n^4/L^4`; not implied directly by PCF.

## 3. Missing-hypothesis register

1. All-order coherence bound PCF-B itself (open; first order proved as `2 n'^2` above; exact `C_1` open in `[7/5, 2]`).
2. Uniform fibre margin `alpha_D = ||D^{-1}|| <= a_0` (open; indispensable by exact scalar blocks; infinite if `D` has a zero mode).
3. Uniform weighted-coherence upper bound (open; listed by the accepted graph for the weighted `M2` branch; only lower bounds and testbed values known).
4. Level-uniform SDPI Gram inputs along every dyadic rung and intermediate tower law (open; only zero-coupling window proved).
5. `(H1)` coarse block-averaging bound: diagonal-tori quoted, all-tori open.
6. Uniformity on intermediate non-Wilson tower laws (first non-derivable clause is the intermediate-rung transport bound); actual-Wilson coherence at the top rung does not supply it.
7. Wilson seam/common-mode elimination: old disjoint-cut orthogonality is counterexampled at leading order; row-sum route blocked; weaker replacement open.
8. Quantitative closure budget `alpha_D C <= 2m(Kbar-K_0)/(m+1+a)` with explicit constants and `K_1 < n_0`.
9. Diagonal-limit existence/nontriviality.
10. Uniform bounded `Z` and analytic-continuation regularity.
11. Constructive existence package: Balaban bounds, exact-shooting/L10 inputs, OPE subtraction inputs, constructive RG inputs, `(O4c)`, `c_2^inf`.
12. Finite-box/thermal inputs for `E` and the mass-gap conversion (tuned-box threshold `2/137`, `X_N <= 1/8192`, thermal condition, Smith existence package).
13. Quantifier choice: full mean-zero coarse space versus compressed gauge-invariant transport constant.
14. Coupling/tower/torus uniformity of `C`; exclusion of `beta_W = 0` where `R_coh = 0/0`.
15. Universal `L <= 1` only; testbed `L <= 1/2` and `L <= 2/(n'+3)` are not actual-Wilson inputs.
16. Local block-averaging hypotheses (definition of the local parameter and its admissibility); layered-class `15/16` and `63/64` results are constrained-class, and the per-cube `m^4` bound is false (`1/10 > 1/16`).
17. A new bridge theorem from the block-spin branch to `E`; none accepted.

**Do not use:** `L <= 1/n'` (false at `n'=10`); old disjoint-cut orthogonality (false); `K >= 1/64` as an upper bound (lower bound only); testbed sharp constants `C=1`, `K_W=2`, `kappa <= 1/(4n)` as actual-Wilson inputs; "mass gap if and only if `(B_*)`" (only `E iff (B_*)`; the gap-to-`E` converse is unproved).

## 4. Hostile-audit errata

- Exact PCF-A requires a channel index, coupling-independence and active-support rule; higher-order multi-plaquette terms escape single-plaquette channels, so an all-order cluster-indexed formulation is needed (with its own incidence count, not the first-order one).
- The published kill-test example using the two SCF anchors is invalid because both share the same unique leading active plaquette; valid disjoint-leading-plaquette pairs require a fresh geometry scan for each cube size. A kill needs a proved/assumed coupling-independent channel assignment and an exact nonzero finite-order coefficient valid for all small nonzero coupling; it refutes PCF-A only.
- First-order constants `3 n'^2` / `5 n'^2` must not be quoted for the canonical map; use `2 n'^2` and the two-path channels.
- `beta_W = 0` degeneracy, tower uniformity, full-versus-compressed observable quantifier, the intermediate-law uniformity clause and the quantitative budget must appear in every consumer card.
- No dependency cycle was found; intermediate-law uniformity and quoted `(H1)` status must not be dropped; diagonal coherence does not imply weighted coherence.

## 5. Verification

A deterministic pure-standard-library exact-rational checker accompanies this report and reproduces all algebra and constants quoted here: orthogonal-channel Cauchy-Schwarz ratio with equality/negative/corruption controls; transport identities and `K_1^(2)=alpha_D C/4`; scalar block identities; closure formula with `C_B*(2)=8/3`, `C_B*(4)=14/9`; dyadic summability; budget counterexample `3/2 < 2`; gap ratio `625/256` and the rational certificate above; inherited leading-order constants (`1/16`, `n'^4/16 = 16,81`, totals `120,585`, trial values `4, 120/7, 780/19`, `V_2` values `25/28, 113/120, 481/496, 8065/8128`); canonical-map fractions `1/8, 3/4, 1/4`; and scope/corruption controls (testbed `1/(4n)` versus PCF-B `1/(4n^2)`, zero-coupling `0/0` flag, stale first-order feed values). All checks pass (159 passed, 0 failed, 0 skipped).

## 6. Scope statement

This report contains topology, conditional implication algebra, exact rational arithmetic and source-fidelity corrections only. It proves no all-order actual-Wilson theorem and no actual-Wilson counterexample to the coherence inequality. Every actual four-dimensional SU(2) Wilson target - `E`, mass gap, `(H1)`, `(H2)_diag`, `BP_loc`, all-order coherence, existence, and the Clay mass gap - remains open.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
