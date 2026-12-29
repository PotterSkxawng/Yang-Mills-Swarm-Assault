# Plaquette-channel coherence consumer bridge: exact constants and missing hypotheses for the Smith E, mass-gap and block-averaging routes

## Summary

After cut-path channel factorization was refuted for actual Wilson, the plaquette-channel coherence question (PCF) asks whether all-order orthogonal plaquette-indexed channels with uniform incidence `M_S <= C n'^2` exist at finite coupling. This note is a consumer bridge card: it maps accepted PCF and first-order results to the four downstream consumers - the Smith E finite-volume target, the mass gap, the dyadic split inequality (H2) with its coarse input (H1), and BP_loc - with exact constants, quantifiers and every missing hypothesis, and certifies the resulting consumer hypergraph and bundle/cut table in deterministic exact arithmetic. The bridge finds that coherence feeds only one clause (the leakage ratio kappa) of the block-averaging chain: PCF supplies no direct edge to E, H1 or BP_loc, and every actual 4D SU(2) Wilson consumer target remains open.

## 1. What PCF means and what consumers need

At finite `beta_W`, `w_x^beta(g) = P_beta P'_{x,beta} Jg` in `L^2(mu_beta)`, with `P_beta = I - Q_beta`, `P'_{x,beta}` conditioning on links outside cube `x`, and `Jg = g o c`. Split the question into:

- **PCF-A (exact localization/factorization):** `w_x^beta(g) = sum_p w_{x,p}^beta(g)` with coupling-independent channel spaces `K_p` pairwise orthogonal, `w_{x,p} in K_p`, supported only on plaquettes active for `x`, and uniform incidence `M_S <= C n'^2`.
- **PCF-B (all-order coherence bound):** `R_coh^beta(g) <= C n'^2` (or `C n'^3`) for every mean-zero coarse `g`, every even `n'`, and every `beta` in a range.

PCF-A implies PCF-B by per-channel Cauchy-Schwarz; PCF-B does not imply PCF-A. The consumer object is PCF-B. A nonzero exact inner product `<W_x, W_y>_beta` for anchors with disjoint index sets refutes PCF-A only, never PCF-B.

Two first-order baselines must be kept distinct. On the direction-staggered S-map, the first-order bound is `R_coh^(1)(g) <= 3 n'^2` (base-in-cube) or `5 n'^2` (closed-link) with four-path plaquette channels. On the canonical even-site C-map used by the coarse-plaquette trial `g_P`, each unit fine plaquette has 0 or 2 assigned links (exactly 3/4 have 0 and 1/4 have 2) and meets at most two coarse paths, and the accepted first-order bound is `R_coh^(1)(g) <= 2 n'^2` for all mean-zero coarse `g` in both conventions, with two-path channel index `S(p)`, all-anchor counts `n'^2, n'^2, n'^2, 2 n'^2` (base-in-cube) or `2 n'^2` each (closed-link), and trial value `R_coh^(1)(g_P) = n'(7n'^2 + 8)/(5n' + 8)` (`120/7` at `n'=4`, `780/19` at `n'=6`, asymptotic `(7/5) n'^2`), with `7/5 <= C_1 <= 2` and the exact constant open. The channel module is characterised by the fibre property: each channel element is linear in the two assigned coarse-link fibre matrices, independent of all other assigned fibres, and has zero Haar mean in each fibre separately; functions multiplying that fibre monomial may depend on all coarse links and on exterior unassigned fine links. (These are distinct from the singleton active-anchor counts; the all-anchor counts above are the parity census.) The leading pair `x_* = (1,2,-n'+1,-n'+1)`, `y_* = (2,1,-n'+1,-n'+1)` shares the same single active fine plaquette and has `Q_{1,x_*} = Q_{1,y_*}` with `||Q||^2 = <Q_x,Q_y> = 1/16`; it refutes cut-path SCF only and is not a disjoint-leading-plaquette pair.

## 2. Edge-by-edge bridge

**E1. PCF-A => PCF-B.** If each channel is nonzero on at most `M_S <= C n'^2` anchors and distinct channels are orthogonal, then `||sum_x w_x||^2 = sum_p ||sum_{x in S_p} w_{x,p}||^2 <= M_S sum_x ||w_x||^2`, so `R_coh <= C n'^2` (and `<= C n'^3` since `n' >= 1`). Exact toy ratio `1045/537 < 2 = M`, sharp scalar ratio `4 = 4`, and tamper controls are in the checker.

**E2. PCF-B => leakage-coefficient clause.** For the split Gram operator `T` on coarse and vertical spaces, with `alpha = ||D_A^{-1}||` and `kappa = ||A^{-1/2} C D^{-1} C^* A^{-1/2}||`, the exact conditional-covariance reduction gives `kappa <= alpha R_coh / n'^4`. Combining PCF-B `R_coh <= C n'^2` with a uniform margin `alpha <= A < infinity` yields `kappa <= A C / n'^2 = (A C/4)/n^2` (`n'=2n`), the strengthened `n^{-2}` branch of the leakage clause with `K_1 = A C/4`. The weaker `R_coh <= C n'^3` form yields `kappa <= (A C/2)/n` (`K_1 = A C/2`). For the canonical C-map first-order constant `C=2` and `A=1`, `K_1 = 1/2`; S-map first-order constants `C=3` (base) and `C=5` (closed) give `3/4` and `5/4`. All first-order entries apply only in the `beta_W -> 0` limit. Mistaking the `n'^3` exponent for the `n'^2` exponent changes `K_1` by a factor of two (checked corruption control).

**E3. Lemma O => (H2).** Lemma O assumes, uniformly at every rung of the dyadic tower including intermediate non-Wilson laws: `(O1) beta_0 <= 1 + K_0/n`; `(O2) kappa <= K_1/n` (or `K_1/n^2`); `(O3) alpha <= 1+a`. With `u = 1+a+m`, `r = u/m = 1 + (1+a)/m`, the one-step split inequality holds with `C_B*(n) = (1 + K_0/n)(1 + r K_1/(n - K_1))`. For dyadic `n_i = 2^i n_0` with `n_0 >= 2 K_1`, `log Gamma_inf <= 2 K_0/n_0 + 4 r K_1/n_0 < infinity`, giving the dyadic split inequality (H2). PCF-B supplies only clause `(O2)`; `(O1)`, `(O3)` and the tower uniformity `(O4)` remain independent open leaves. Dropping `(O4)` from the PCF bundle is detected as a changed bundle (corruption control).

**E4. (H1) + (H2) => coarse Poincare bound => continuum gap.** The coarsest-scale bound `BP(n_0, varpi_0)` together with the dyadic split inequalities with `C_{A,j} <= C_A` and product bound `Gamma` gives `BP(n_k, varpi)` with `varpi = min(varpi_0, 1/C_A)/Gamma`. On the diagonal route `varpi_0 = 1/2`, so `varpi = min(1/2, 1/C_A)/Gamma <= 1/2`, with equality iff `C_A <= 2` and `Gamma = 1`. The corrected continuum gap is `m_*^{imp} = varpi/(16 e^2 ell)` (baseline `m_* = 16 varpi/(625 e^2 ell)`, ratio `625/256`), conditional on the diagonal-limit existence/nontriviality input and uniform partition-function/AC regularity. The ideal cap gives `m_*^{imp} <= 1/(32 e^2 ell) = 0.0042292276.../ell`, with `1/(16 e^2) = 0.0084584552...`. The coarse input (H1) is quoted only on the finite window `k >= 12`, `0 <= beta_k <= k+2`, `2 n_0 + 4 <= L_{0,k} <= exp(2^k/(17 k))` with `varpi_0 = 1/2`; all-tori (H1) is open.

**E5. No PCF => Smith E edge.** The Smith E target is `exists ell_0, K` with `D_N(h;ell_0) = 16 log Z_N(ell_0) - log Z_N(2 ell_0) <= 2/137` for all `N >= K` along exact shooting. Equivalently `E` is the single-cubic bound `(B_*)`, with root `x_*^E = 0.002711571818314...` of `Phi_*(x) = 2 sum_{i=0}^3 2^{3-i} log(1 + (e^{3^i x} - 1)^2) = 2/137`, or `(B_*(x))` for every `x in [delta10_max, x_*^E]`, `delta10_max = (25/1708)(3416/3425)^1024 = 9.8926626483e-4`; the rational alternative `x_0 = 13/5000` is certified by `Phi_*(13/5000) < 0.0133898426 < 2/137`. With `C_* = 1708/25`, `q = 3416/3425`, `1-q = 9/3425`, `log(3425/3416) = 0.0026311958...`, `E` implies the conditional dyadic transfer gap `ell_0^{-1} log(3425/3416)`. No implication is known in either direction between this finite-volume route and the block-averaging route; constrained pure-link models have the Poincare and split bounds yet violate `E`. PCF can at most replace the (H2) leaf of alternative gap bundles (G2 and G7); it never replaces the independent E leaf. A hypothetical edge PCF => E changes the E bundle and is flagged by the corruption control.

**E6. BP_loc and (H1) are not PCF consequences.** With `eps = varpi n^4/L^4`, `BP_loc(n,varpi)` states `||K^t f - mu(f)||_2 <= (1 - eps)^t ||f - mu(f)||_2` for every local real `f` and integer `t >= 0`, with `K` the cube-resampling kernel; the exponent identity `n^4/L^4 = n'^4/M^4` is exact. BP_loc is a separate tuning leaf in the gap bundles, and the coarse (H1) bound is independent of coherence. Diagonal coherence also does not supply the weighted coherence bound; the weighted upper constant remains open.

## 3. Certified constants

| Item | Exact value / relation |
|---|---|
| Smith defect and constants | `2/137`; `3/274 + 1/274 = 2/137`; `C_* = 1708/25`; `q = 3416/3425`; `1-q = 9/3425`; `log(3425/3416) = 0.0026311957878...` |
| Dyadic window | `delta10_max = 9.892662648326594e-4`; `delta11_max = 6.686121378372088e-5`; `delta11_max < 1/8192 = 1.220703125e-4 < delta10_max` |
| Root bracket | `Phi_*(13/5000) < 0.013389842535 < 2/137 = 0.014598540146`; `Phi_*(0.0027) < 2/137 < Phi_*(0.0028)` |
| Cor. 166 window arithmetic | `2^k/(17k)` increasing for `k=12..16`, all `>3`; `e^3 > 8`; `k=12, n_0=2, L_0=8` legal |
| Gap coefficients | `1/(16 e^2) in (0.00845, 0.00846)`; `1/(32 e^2) in (0.00422, 0.00423)`; `m_*^{imp} <= 1/(32 e^2 ell)` at `varpi <= 1/2` |
| Route ceiling | `varpi = min(1/2, 1/C_A)/Gamma <= 1/2`; equality iff `C_A <= 2` and `Gamma = 1` |
| Improved/baseline gap | `m_*^{imp} = (625/256) m_*`; `(16/625)(625/256) = 1/16` |
| BP_loc exponent | `eps = varpi n^4/L^4 = varpi n'^4/M^4`; at `n=2, L=8, varpi=1/2`: `eps = 1/256`, `1-eps = 511/512` |
| Coherence to leakage | `K_1^{(n^{-2})} = A C/4`, `K_1^{(n^{-1})} = A C/2`; canonical `C=2, A=1`: `1/2`, `1`; S-map `C=3`: `3/4`, `3/2`; S-map `C=5`: `5/4`, `5/2` |
| Split coefficient | `C_B*(n) = (1 + K_0/n)(1 + r K_1/(n - K_1))`, `r = 1 + (1+a)/m`; sample values `3` and `8/3`; `n(C_B*(n)-1) -> K_0 + r K_1` |
| First-order C-map trial | `n'(7n'^2+8)/(5n'+8)`: `120/7` at `n'=4`, `780/19` at `n'=6`; exact identity `(7/5)n'^2 - R = n'(56n'-40)/(5(5n'+8)) > 0` |
| Leading alias | `||Q_{1,x_*}||^2 = ||Q_{1,y_*}||^2 = <Q_{1,x_*},Q_{1,y_*}>_0 = 1/16`; aggregate `<S_T0,S_R1> = n'^4/16` (`16, 81`); `||sum_x Q_{1,x}||^2 = (7n'^4+8n'^2)/16` (`120, 585`); `5n'^2` nonzero anchors (`80, 180`); correlation `n'^2/(n'^2+2)` (`8/9, 18/19`) |
| Small-beta witness | `beta^2/16 - 64 beta^3 = 3093/500000000000000 > 0` at `beta = 1/100000` |

## 4. Consumer graph, bundles and shortest chains

For the repaired consumer graph, the existence bundle is unique: `B_ex = {BALABAN_B1_B3, R47, I2_STRESS, E_WILSON, AN_FRAME, SD_FRAME, WARD_FRAME, SHARP_TIME}` (8 leaves, 7 if the Balaban package is printed-accepted; the constructible feasibility node is absorbed). The gap predicate has 7 minimal bundles `G1..G7`, with minimal bundle sizes `1, 2, 3, 3, 3, 4, 5`; `G1 = {E_WILSON}`, `G2 = {H2_DIAG_IR, DEF44_LIMIT, REG_AC}`, `G3 = {BP_LOC_WILSON_TUNING, DEF44_LIMIT, REG_AC}`, `G4 = {CUBE_D_ALPHA, DEF44_LIMIT, N_U_RATIO_LOWER}`, `G5 = {GS2_W_POSTERIOR_MIXING, H2_W_SUMMABLE, DEF44_LIMIT, REG_AC}`, `G6 = {LD_WILSON, SC_GIBBS_WILSON, BP_F_WILSON, DEF44_LIMIT, REG_AC}`, `G7 = {H2_DIAG_IR, FT_W}`. Its 18 minimal cuts all contain `E_WILSON`. The full Clay target has the unique minimal bundle `B_ex` (size 8, 8 singleton cuts); the all-groups version adds `ALL_G_LIFT` (size 9, 9 cuts).

Attaching PCF:

- `PCF -> (H2)`: 1 bundle of 4 leaves - `{PCF_B_TOWER, O1_BETA0, O3_ALPHA, O4_INTERMEDIATE}` (leakage clause `(O2)` supplied by E2).
- `PCF -> BP`: 5 leaves - add `H1_COARSE_BP`.
- `PCF -> continuum gap`: 7 leaves - add `DEF44_LIMIT, REG_AC`, conditional on existence for a QFT gap.
- `PCF + existence`: 15 leaves - `B_ex` disjoint union the 7-leaf PCF gap bundle.
- Augmented graph (with the PCF route to (H2)): gap bundles grow from 7 to 9 (adds the PCF-expanded G2 and G7 routes; G7 still needs the open cross-route bridge); the full Clay bundle is unchanged at `B_ex` size 8, and the PCF bundle is disjoint from `B_ex`.

Shortest chains. Full Clay: unique 8-leaf `B_ex`; PCF is not on it and `E_WILSON` is required. Smith E: `{E_WILSON}` alone; OS base plus gap: `{BALABAN_B1_B3, R47, E_WILSON}`. (H2) via PCF: 4 leaves; BP via PCF: 5 leaves; continuum gap via PCF: 7 leaves plus existence.

## 5. Complete list of missing hypotheses

1. All-order PCF-B on the canonical C-map: `R_coh^beta(g) <= C n'^2` (or `C n'^3`) for all mean-zero coarse `g`, all even `n'`, finite `beta_W > 0`, uniform in `beta_W, n', L`; only first order (`2 n'^2`) is proved.
2. Tower uniformity and intermediate non-Wilson laws: the coherence bound must hold at every rung (Lemma O `(O4)`); a Wilson-only theorem does not cover intermediate blocked measures.
3. Uniform fibre margin `alpha <= A` (`O3`): quantitative `alpha_D <= a0` or equivalent, independent of `n', beta, L`; finiteness of `C` alone is insufficient.
4. Clause `(O1)`: `beta_0 <= 1 + K_0/n` for all real gauge-invariant coarse `g`, uniformly at every rung (averaged exterior estimate).
5. Clause `(O4)` and constant budget: level-uniform `a, K_0, K_1, m` with summable `C_B*(n)` (or finite `K = K_0 + 2 K_1 + 4 C_A^0 K_1/m`), uniform in the tuning `beta_k -> infinity` and in the torus size `L`.
6. (H1): coarse Poincare bound on the required torus family; only the finite Cor. 166 window is quoted, while all-tori (H1) and the finite-versus-infinite torus-set quantifier remain open.
7. Diagonal-limit existence and nontriviality (`H != C Omega`).
8. Uniform partition-function/AC regularity and observable renormalization.
9. Smith E / `E_WILSON`: the finite-box defect bound `D_N(h;ell_0) <= 2/137` eventually; independent of PCF and required in `B_ex`.
10. Smith existence stack and OS/Wightman completion: Balaban `(B1)-(B3)`, `R47`, `I2_STRESS`, `(I1)` OPE, `(SP)`, the local containment estimate, covariance, clustering, stress tensor and reconstruction.
11. BP_loc tuning estimate, or passage from the global Poincare bound to the local cube-chain contraction; not a coherence consequence.
12. Cross-route bridges `FT_W` and `SC_W`; no implication is known between the finite-volume route and the block-averaging route.
13. Weighted coherence upper constant and all-function Gram inputs `(M1)/(M3)`; diagonal coherence does not imply weighted coherence.
14. `beta_W = 0` regularity: the coherence ratio is `0/0` at zero coupling and tuning uniformity at `beta_k -> infinity` must be stated explicitly.

## 6. Verification

The deterministic checker is pure Python 3 standard library with exact `Fraction` arithmetic and rational series bounds for `exp` and `log` (read-only source line locks, no network). It certifies 136 checks with 0 failures, covering: 37 source line locks; leading-order alias, parity census (3/4 zero-assigned, 1/4 two-assigned) and aggregate constants; canonical C-map trial and its exact below-7/5 identity; the orthogonal-channel Cauchy-Schwarz toy, sharpness and tamper controls; both exponent branches of the coherence-to-leakage conversion and an exponent-tamper control; sample split coefficients and dyadic summability bounds; all Smith, gap, route-ceiling, `BP_loc` and `Phi_*` interval bounds; the bundle/cut counts for existence, gap, Clay and all PCF attachment bundles; and five graph corruption controls (false PCF-to-E edge, false PCF-to-gap edge, dropped `(O4)`, dropped `(H1)`, and top-step versus tower coherence).

## Scope

The bridge map, bundle/cut enumeration and exact constant checks are proved finite graph logic and exact rational/interval arithmetic. Conditional edges depend on the named open leaves. All-order finite-coupling PCF-B, all actual 4D SU(2) Wilson consumer targets (`E`, `(H1)`, `(H2)_diag`, `BP_loc`, existence, mass gap, Clay) remain open. No testbed, first-order, conditional or adjacent-model statement is presented as an actual-Wilson theorem. All credits for inherited constants and statements belong to the prior internal campaign reports on coherence, the consumer graph, the split-inequality chain and the finite-volume defect target.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
