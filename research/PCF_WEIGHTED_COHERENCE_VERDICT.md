# Weighted coherence for actual four-dimensional SU(2) Wilson block averages: exact leading coefficient, coupling parity, all-order operator criterion, and the open uniform bound

**Date:** 2026-12-25
**Scope:** actual 4D SU(2) lattice Wilson measure on a finite periodic no-wrap 4D torus, canonical even-site two-step straight-path block map, BASE cube convention, gauge-invariant coarse-plaquette trace. All positive statements below are exact for this measure; testbeds (product-Gaussian, finite-group, rational-model) are labelled as such and are never used as Wilson evidence.

## Summary

For the weighted coherence functional `(W)` of the gauge-invariant coarse-plaquette trace `g_P = Tr_fund` of the 2x2 fine square loop, we establish:

1. **Exact leading nonzero small-coupling coefficient** for every even cube side `n' >= 2`:
   `W(g_P; beta_W) = beta_W^2 * (7 n'^2 + 8) / [16 n'^2 (n'+1)(n'+3)] + O(beta_W^4)`.
   Exact values at `n' = 2,4,6,8,10,12`: `3/80, 3/224, 65/9072, 19/4224, 177/57200, 127/56160`; the coefficient is strictly decreasing in `n'`, with supremum `3/80` at `n'=2` (and `3/224` at `n'=4` for even `n' >= 4`). Limits: `R_coh^(1)/n'^2 -> 7/5`, `n'^2 L/beta_W^2 -> 5/16`, `n'^2 W/beta_W^2 -> 7/16`.
2. **A finite-size erratum:** the previously published cube-touch count `n'^2(n'+2)^2` counted the eight loop vertices; under the BASE base-in-cube convention the eight loop links have only seven distinct positive-direction base sites, so the correct count is `N_touch = n'^2(n'+1)(n'+3)` (`60, 560, 2268, 6336` at `n'=2,4,6,8`). At `n'=4` the corrected weighted coefficient is `3/224` (the superseded value was `5/384`; difference `1/2688`).
3. **Exact all-order coupling parity:** under the Z2 flux-sign involution flipping every plaquette flux while fixing every straight coarse path and `g_P`, `N, D, A, R_coh, L, W` are even in `beta_W` for every mean-zero coarse `g`; all odd Taylor coefficients vanish. The true next order after leading is `beta_W^4`, and its exact coefficient is open.
4. **Exact next-order structure:** the denominator has `A_2 = -(5n'+8)/(16 n'^3) = -A_0 L_1`, giving `W_2 = W_1(N_4/N_1 + L_1)` with an explicit `N_4` including beta-measure insertions. At `n'=2`, `c4_W(2) = N_4/240 + 9/6400`. A grouped-symmetry reduction gives 9 BASE anchor orbits, 3 first-order active orbits, 15 interior classes, raw connected cluster counts 1032/11080/147744 against 424,673,280 naive plaquette triples, and distinct topology classes 180/1360/17220; an exact `N_4` still requires a new second/third-order Fierz-word engine. A separate feasibility count gives naive ordered-pair and ordered-triple universes 200 and 32,568 across the 60 touching anchors (each with 192 plaquettes / 152 masks), and a first-order word space of 17 types, 57 monomials, 25 canonical trace words.
5. **Independent all-order operator criterion:** with `T_beta = n'^{-4} sum_x (I - P'_{x,beta}) = [[A_beta, C_beta],[C_beta^*, D_beta]]` on coarse-mean-zero plus orthogonal directions,
   `W(g;beta) = ||sum_x w_x||^2 / (n'^6 A_beta(g)) = R_coh L/n'^2 = n'^2 <g, C_beta C_beta^* g> / <g, A_beta g>`,
   and `W_max(beta) = n'^2 ||A_beta^{-1/2} C_beta C_beta^* A_beta^{-1/2}||`.
   Hence the uniform weighted bound `(W)_K` (`W(g;beta) <= K` for all mean-zero coarse `g`) is exactly the quadratic-form / coarse-preservation defect inequality
   `A_beta - (K/n'^2) C_beta C_beta^* >= 0` on the coarse-mean-zero space, equivalently
   `||P_beta T_beta Jg||^2 <= (K/n'^2) <g, A_beta g>` for all `g`.
   With the transport operator `kappa = ||A^{-1/2} C D^{-1} C^* A^{-1/2}||` one has `0 < kappa <= 1` and `n'^2 m_D kappa <= W_max <= n'^2 M_D kappa`; `R_coh <= C n'^2` for all `g` implies `(W)_C`; `R_coh <= C n'^3` plus `L(g;beta) <= K_L/n'` implies `(W)_{C K_L}`. `W(g;beta)` is real-analytic on `R`; a coarse link character with no spin-1/2 component (e.g. `chi_1(c_e)`) has vanishing `beta_W^2` coefficient and `W = O(beta_W^4)`, so the leading coefficient alone does not determine all-order `W`.
6. **Exact leading-order all-`g` status:** `W_1(g) = R_coh^(1)(g) L_1(g)/n'^2`. The inference `L(beta)<=1 => L_1(g)<=1` is invalid (it yields only `0 <= B_0` in the limit). Direct trial values `L_1(g_P) <= 3/80`, `W_1(g_P) <= 3/80` and the S-map non-gauge-invariant comparison `L_1(Tr c_e) <= 1/16` stand; finite-basis tests at `n'=2,4` (rectangles, plaquette families sharing a link or a vertex, coherent sums, 13+3 loop shapes) find no violation of `L_1 <= 1` or `W_1 <= 2`, but the all-`g` leading ceiling `W_1(g) <= 2` is open / conditional on `L_1(g) <= 1`. A non-planar bump loop at `n'=2` gives `Q_1 = 63/416 > 3/20` of `g_P`, still `< 1/2`; `g_P` is not the exact `n'=2` maximizer over all shapes.
7. **Kill-test outcome:** no exact all-order actual-Wilson computation where weighted `(W)` fails was found; no source mis-cites the leading-order coefficient as all-order. The known channel-factorization counterexamples (SCF at order `beta_W^2`; plaquette-channel factorization at `c6 = -1/512`) are not weighted-`(W)` failures and cannot be: since `W = R_coh L/n'^2 <= R_coh/n'^2`, any `(W)_K` counterexample for `K >= 2` requires finite-coupling `R_coh > K n'^2`.

**Final status of the atom:** OPEN. The exact minimal missing lemma is the uniform-in-`g`, uniform-in-`n'` all-order weighted Rayleigh bound above (equivalently the coarse-preservation defect bound `(W-OP)`, or the all-`g` coherence bound `R_coh <= K n'^2`, or `R_coh <= C n'^3` plus `L(g;beta) <= K_L/n'`). It is neither proved nor refuted for actual Wilson.

## Weighted identity and definitions

With `dmu_beta = Z^{-1} exp(beta_W F) dmu_0`, `F = sum_p (1/2) Tr(U_p)`, `Jg = g o c`, `Q_beta = E_beta[.|c]`, `P_beta = I - Q_beta`, `P'_{x,beta} = E_beta[.|ext_x]`, `w_x = P_beta P'_{x,beta} Jg`, and `g_P` the 2x2 fine-loop trace:
`N = ||sum_x w_x||^2_beta`, `T_0 = sum_x ||(I - P'_{x,beta}) Jg||^2_beta`, `A = n'^{-4} T_0`, `D = sum_x ||w_x||^2_beta`,
`R_coh = N/D`, `L = D/T_0 in [0,1]`, `W = N/(n'^6 A) = R_coh L/n'^2`.
At `beta_W = 0`, `W(g;0)=0` for every mean-zero coarse `g` with `A(g)>0`.

## Leading-order computation

At order `beta_W`, `w_x = q_{1,x} + O(beta_W^2)` (the exact conditional-expectation word algebra of the coarse-plaquette trial). Exact SU(2) Haar integration of all 17 first-order types and the full 17x17 Gram matrix (all 289 entries equal the pinned rational table with zero rounding) gives
`N_1 = ||sum_x q_{1,x}||^2 = (7n'^4 + 8n'^2)/16`, `S_1 = sum_x ||q_{1,x}||^2 = n'(5n'+8)/16`, `R_coh^(1) = N_1/S_1 = n'(7n'^2+8)/(5n'+8)`.
The 8 fine links of `g_P` are based at 7 distinct positive-direction sites, so the exact BASE cube-touch count is `N_touch = n'^2(n'+1)(n'+3)`; at `beta_W=0` each touching anchor contributes `||Jg_P||_0^2 = 1`, giving `A(0) = N_touch/n'^4`. Hence `L_1 = S_1/N_touch = (5n'+8)/[16 n'(n'+1)(n'+3)]` and `W_1 = N_1/(n'^2 N_touch) = (7n'^2+8)/[16 n'^2(n'+1)(n'+3)]`.

| `n'` | `N_touch` | `R_coh^(1)` | `L_1` | `W_1` |
|---:|---:|---:|---:|---:|
| 2 | 60 | 4 | 3/80 | 3/80 |
| 4 | 560 | 120/7 | 1/80 | 3/224 |
| 6 | 2268 | 780/19 | 19/3024 | 65/9072 |
| 8 | 6336 | 76 | 1/264 | 19/4224 |
| 10 | 14300 | 3540/29 | 29/11440 | 177/57200 |
| 12 | 28080 | 3048/17 | 17/9360 | 127/56160 |

Exact monotonicity: `7/16 - n'^2 W_1 = (28n'+13)/[16(n'+1)(n'+3)] > 0`, `5/16 - n'^2 L_1 = 3(4n'+5)/[16(n'+1)(n'+3)] > 0`; `W_1` strictly decreases on even `n' >= 2`. Comparison with the non-gauge-invariant single-coarse-link trace (a different, direction-staggered path system): `W_1(Tr c_e) = 3/[8n'(n'+1)]`; the exact ratio is `(7n'^2+8)/[6n'(n'+3)] -> 7/6`.

## Parity, operator criterion, and next order

- Parity involution: `s: U_{v,mu} -> (-1)^{f_mu(v)} U_{v,mu}`, `f_mu(v) = sum_{nu>mu} v_nu mod 2`. Every unit plaquette has odd negative-link count, so `F(sU) = -F(U)`; every canonical straight coarse path has even sign, so `c(sU)=c(U)`; `g_P` is invariant. Thus `s` is an isometry from `mu_beta` to `mu_{-beta}` fixing coarse functions, and `W(-beta)=W(beta)` for every mean-zero coarse `g`.
- Operator criterion: with `T_beta = n'^{-4} sum_x (I-P'_{x,beta})`, the block form gives the exact all-order formulas stated in Summary item 5. In particular `(W)_K` is equivalent to positive semidefiniteness of `A_beta - (K/n'^2) C_beta C_beta^*` on coarse-mean-zero functions, and to the defect bound `||P_beta T_beta Jg||^2 <= (K/n'^2)<g,A_beta g>` for all `g`. This isolates the one missing estimate.
- Next order: `A = A_0 + beta_W^2 A_2 + O(beta_W^4)` with `A_2 = -(5n'+8)/(16 n'^3) = -A_0 L_1`; `N = beta_W^2 N_1 + beta_W^4 N_4 + O(beta_W^6)`; `W = beta_W^2 W_1 + beta_W^4 W_2 + O(beta_W^6)` with `W_2 = W_1(N_4/N_1 + L_1)`. The exact `N_4` formula includes the beta-measure insertion terms `2 E_0[F (sum W_1)(sum W_2)] + (1/2)(E_0[F^2 (sum W_1)^2] - E_0[F^2] E_0[(sum W_1)^2])` along with `E_0[(sum W_2)^2] + 2 E_0[(sum W_1)(sum W_3)]`. Its exact numeric evaluation is open (see Summary item 4).

## Consumer / bridge implications (conditional; all targets open)

- Weighted transport: if `(W)_K` holds and the fibre margin satisfies `alpha_D <= A`, then the M2 transport operator obeys `kappa <= alpha_D K/n'^2 = (alpha_D K/4)/n^2` (`n'=2n`); the tight linear conversion is `alpha_D K/8` per `1/n`.
- Weighted coherence supplies the `(O2)` input `K_1 = alpha_D K/4` into the dyadic four-leaf bundle for `(H2)_diag` (`{WEIGHTED_W_TOWER, O1_BETA0, O3_ALPHA, O4_INTERMEDIATE}`); the coherence `BP(n_k,varpi)` bundle has five leaves (`+H1_COARSE_BP`); the continuum-gap bundle has seven (`+DEF44_LIMIT, REG_AC`); together with the eight-leaf input `B_ex`, fifteen leaves are involved. The unique minimal `CLAY_SU2` bundle remains `B_ex` of size 8 (unchanged); `CLAY_ALL_G` has size 9.
- Non-edges: there is no direct weighted-coherence edge to Smith `E`/`E_WILSON`, UV-OS/`OS_BASE`, `(H1)`, direct `BP_loc` tuning, `M1/M4`, `FT_W`, `SC_W`, or `ALL_G_LIFT`; `BP_loc` is reached only indirectly via `BP(n,varpi)`. A sample-value erratum: the previously printed `BP_loc` sample `eps=1/256` at `n=2, L=8, varpi=1/2` is `eps=1/512` (`1-eps=511/512`).

## Formalization and reproducibility

- A Lean 4.37.0-rc2 Init-only core (28 theorems) and geometry file compile with exit 0; core axioms are only `propext`, `Classical.choice`, `Quot.sound`, with no `sorryAx` or `native_decide`; concrete geometry decisions are axiom-free (`touchPlaq_2=60`, `touchPlaq_4=560`, `touchLink_2=24`, `touchLink_4=320`, superseded vertex count 576 rejected). An accompanying exact-rational Python check suite reports 394/394 passes.
- Clean-room reproducibility: 38 dependency pins (including the frozen opening ledger hash), 5/5 independent seed replays matching line-for-line, an independent exact-rational core at 96/96 passes, and corruption controls rejecting the superseded vertex-touch formula.
- Independent exact certificates (all pure standard-library exact rational arithmetic, deterministic): leading weighted law and Gram 102/102; certified leading table and 289-entry exact-Haar Gram recompute 58/58; parity 16/16; exact `A_2` 22/22; `N_4` feasibility 8/8; full exact package 139/139; audit 338/338 plus addendum 156/156 and clean-room replay 102/102; red-team 155/155 with 11 controls and 37/37; hostile audit 96/96; consumer bridge certificates 413/413 (with 23 rejected mutants) and 1115/1115; scope/errata card 389/389; adversarial audit 209/209; clean-room core 96/96; scout checks 69/69; wildcard checks 116/116.

## Open problems

- Prove or refute `(W-OP)` / the uniform all-`g` all-order weighted bound `(W)_K` for actual 4D SU(2) Wilson.
- Determine the exact `beta_W^4` coefficient `c4_W(g_P)` via a second/third-order Fierz-word/symmetry engine.
- Prove or refute the all-`g` leading-order ceiling `W_1(g) <= 2` (`L_1(g) <= 1`).
- Establish any direct actual-Wilson weighted-`(W)` failure witness (which must exhibit finite-coupling `R_coh > K n'^2`), or prove the all-`g` all-order coherence bound.
- All downstream targets (Smith `E`, mass gap, `(H2)_diag`, `(H1)`, `BP_loc`, UV-OS, existence, Clay) remain open.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
