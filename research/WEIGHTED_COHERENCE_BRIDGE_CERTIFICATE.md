# Exact bridge-and-consumer certificate for actual-Wilson weighted coherence

## Scope and status

This note certifies the algebraic conversions, exact rational constants, finite consumer-graph structure, and corruption controls for the weighted coherence `(W)` bridge on the canonical even-site block map of four-dimensional SU(2) Wilson lattice gauge theory. It proves no all-order actual-Wilson weighted-coherence bound and no mass-gap or Clay theorem: the all-order weighted target remains open, the leading-order values below are small-coupling coefficients only, and all non-Wilson values are explicitly labelled as testbed checks. The row kind is actual-Wilson leaf and its status stays open.

## Weighted coherence and exact conversions

With a finite no-wrap periodic torus, even cube side `n' = 2n`, and the Wilson measure at coupling `beta_W`, let `w_x(g)` be the block leakage of a mean-zero coarse function `g`, `N = ||sum_x w_x(g)||^2`, `D = sum_x ||w_x(g)||^2`, `B = sum_x ||(I-P'_x)Jg||^2`, and `A = n'^{-4} B`. The weighted coherence is

`R_w = N/(n'^6 A) = N/(n'^2 B) = R_coh L/n'^2`, `R_coh = N/D`, `L = D/B in [0,1]`.

Equivalently, with `report = N/(n'^4 B) = R_w/n'^2`, the bound `(W)_K : R_w <= K` is equivalent to `report <= K/n'^2`. The sharp fibre-factor sandwich gives `kappa <= alpha_D report`; hence `(W)_K` together with a uniform fibre margin `alpha_D <= a0` gives

`kappa <= a0 K/n'^2 = (a0 K/4)/n^2`,

so the coarse-scale constant is `K_1 = a0 K/4`. Alternatively `R_coh <= C_R n'^3` plus `L <= C_L/n'` gives `R_w <= C_R C_L`. These identities and conversions are verified in exact rational arithmetic.

For the gauge-invariant coarse-plaquette trial `g_P`, the corrected canonical BASE small-coupling values are

`R_coh^(1) = n'(7n'^2+8)/(5n'+8)`, `L_1 = (5n'+8)/(16 n'(n'+1)(n'+3))`,
`W_1 = (7n'^2+8)/(16 n'^2(n'+1)(n'+3))`,

namely `3/80, 3/224, 65/9072, 19/4224` at `n' = 2, 4, 6, 8`, with maximum `3/224` at `n' = 4` over even `n' >= 4`. The touch count is `n'^2(n'+1)(n'+3)` (seven distinct link bases). Exact deficits are `7/16 - n'^2 W_1 = (28n'+13)/(16(n'+1)(n'+3))` and `5/16 - n'^2 L_1 = 3(4n'+5)/(16(n'+1)(n'+3))`. A non-gauge-invariant single-link trace gives the comparison value `3/(8n'(n'+1))`, with ratio `(7n'^2+8)/(6n'(n'+3))` to the plaquette trial (crossing at even `n' = 18`). These are leading-order `beta_W^2` datum; all-`g` leading bounds and the true next-order `beta_W^4` coefficient remain open. A sign involution sends every plaquette to minus itself while fixing coarse links, so weighted coherence is even in `beta_W`; the `beta_W^3` coefficient vanishes identically (verified on a four-site-side torus: every plaquette has flux `-1` and every coarse link is invariant).

A non-Wilson product-Gaussian testbed check gives the four-star value `15887/32704` at `n' = 2` (strictly above the raw eight-star value `8372479/20970496` and the `2/5` extrapolation, below `4/5`), with the diagonal-only numerator error `16399/32704` rejected. The second-order cumulant channel gives `R_A2 = n'^3 - 3n'^2 + 6n' - 10 + 14/(n'+1)`, which first exceeds `3n'^2` at even `n' = 6`; it is not the `beta_W^2` coefficient of coherence and is recorded as a scope guard.

## Consumer/bridge map

Conditional on named open leaves, weighted coherence feeds only the block-averaging route:

- `(W)_K` plus uniform fibre margin supplies a `kappa` bound with `K_1 = a0 K/4`.
- Lemma O gives diagonal block-averaging with `C_B*(n) = (1+K_0/n)(1+rK_1/(n-K_1))`, `r = 1+(1+a)/m`; the weighted bundle has four leaves: tower-uniform weighted bound, `O1`, fibre margin `O3`, and level-uniformity `O4`.
- Adding `(H1)` gives a coarse Poincare bound with `varpi = min(1/2,1/C_A)/Gamma <= 1/2`; the corrected continuum gap is `m_*imp = varpi/(16 e^2 ell) = (625/256) m_*`, conditional on the diagonal-limit and regularity leaves. The weighted gap bundle has seven leaves.
- There is no edge from weighted coherence to Smith `E`, to `E_WILSON`, to UV-OS, to `(H1)`, to direct `BP_loc` tuning, or to `ALL_G_LIFT`. Weighted coherence reaches `BP_loc` only indirectly through the coarse Poincare route.
- The shortest Clay chain is the unique eight-leaf existence bundle `{BALABAN_B1_B3, R47, I2_STRESS, E_WILSON, AN_FRAME, SD_FRAME, WARD_FRAME, SHARP_TIME}` (seven if the first is treated as printed-accepted); weighted coherence does not shorten it. Combining the weighted gap route with that bundle gives a disjoint fifteen-leaf conditional route.

Exact rational constants certified include `2/137`, `1708/25`, `3416/3425`, `9/3425`, `log(3425/3416) in (0.002631195, 0.002631196)`, `61407/23338112 = x - x^2/2` with `x = 9/3416`, the dyadic window `delta11 < 1/8192 < delta10`, the gap ceilings `8/(625e^2) < 61407/23338112 < 1/(32e^2)`, the ratio `625/256`, and the `BP_loc` exponent identity `eps = varpi n^4/L^4 = varpi n'^4/M^4` (at `n=2,L=8,varpi=1/2`, `eps = 1/512`; an earlier printed `1/256` sample is corrected).

The deterministic pure-standard-library certificate runs 413 checks with zero failures, including 23 rejected corruption mutants (stale touch-count formulas, diagonal-only numerator, tampered testbed value, flipped inequalities, wrong conversion factors and exponents, stale `BP_loc` sample, false consumer edges, dropped hypotheses, a cycle, and premature row promotion). All actual-Wilson consumer targets and the all-order weighted coherence bound remain open.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
