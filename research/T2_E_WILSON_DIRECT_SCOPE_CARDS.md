# Scope firewall and consumer theorem cards for the Smith E defect target along the tuned SU(2) Wilson trajectory

**Status:** scope/consumer note (not a secondary-tier theorem and not a proof or refutation of the target). **Date:** 2026-12-25.

## Summary

This note fixes the exact statement, constants, object separations and secondary-tier qualification rules for the target "Smith E along the tuned actual 4D SU(2) Wilson trajectory", and records consumer-ready theorem cards and errata. Nothing here proves or refutes the target: the fixed-box defect seed remains **open**. Exact rational and outward-interval checks (pure standard-library arithmetic) verify every constant quoted below; a secondary-tier qualification gate with corruption controls is included in the accompanying check materials.

## 1. Exact target (`E^+`)

Fix `G = SU(2)` with the fundamental character, the Wilson plaquette action `S_W(beta) = beta * sum_p (1 - (1/2) Re Tr U_p)` on the periodic four-torus, an odd block factor `L >= 13`, a terminal coupling `h >= h_1 >= e^{20}`, an odd localization modulus `M_B`, lattice spacing `a_N = L^{-N}`, and Smith's exact-shooting bare coupling `beta_N(h) = h + c_G N log L + R_N` with `c_G = 11/(3 pi^2) in (0.371511, 0.371512)` and `|R_N| <= C_R (1 + log(1+N))^{21}` (independent of box side). For physical side `S` and spacing `a_N`, let `Z_N(S)` be the source-free periodic 4D SU(2) Wilson torus partition function at coupling `beta_N(h)` (`S/a_N = S L^N` sites per direction, normalized Haar measure), and set

    D_N(h; S) := 16 log Z_N(S) - log Z_N(2 S) = 16 S^4 [ p_N(S) - p_N(2S) ],   p_N(S) := S^{-4} log Z_N(S).

The target theorem is

    exists admissible ell_0 in 2 M_B N,  exists K >= 1,  forall N >= K:
        D_N(h; ell_0) <= 2/137.

Quantifier order is `exists ell_0, exists K, forall N >= K` (not a subsequence and not infinitely many `N`). The admissible side `ell_0`, the depth `K` and the rate `m_{ell_0}` may depend on the fixed data `(G, rho, L, h, M_B)` but not on `N`; `D_N` is source-free and dictionary-free. On the actual reflection-positive Wilson measure, purity gives the equivalent form `prod_{i=0}^3 P_i^{w_i} >= e^{-2/137}` for all `N >= K`, with weights `w = (8,4,2,1)` and `P_i = Tr A_i^2/(Tr A_i)^2 in (0,1]` on the four transverse tori `((2S)^i, S^{3-i})`. A one-cutoff sufficient form is `D_K <= 3/274` together with `C_B(ell_0,h) e^{-dK} <= 1/274`.

A decisive actual-Wilson counterexample has the uniform form

    forall admissible ell_0 in 2 M_B N,  forall K >= 1,  exists N >= K:  D_N(h; ell_0) > 2/137.

A single-`N` or fixed-slice failure is not a counterexample.

## 2. Exact constants (rational/outward-interval verified)

- Defect threshold `D_star = 2/137 = 0.014598540145985...`; trace threshold `c = 1/8192 = 1.220703125e-4`; `delta := e^c - 1 in (0.0001220777, 0.0001220778)`; `a_* := log(1/delta) = 9.010852311...`.
- Smith chain constants: `C_star = 1708/25 = 68.32`; `q = C_star * (2/137) = 3416/3425`; `1 - q = 9/3425`; `log(3425/3416) in (0.002631195, 0.002631196)`.
- Dyadic maxima (printed `C_star`): `delta_10^max = (25/1708) q^{1024} = 9.892662648327e-4`; `delta_11^max = (25/1708) q^{2048} = 6.686121378e-5`; exact rational `delta_11^max < c < delta_10^max`, and outward-interval `delta_11^max < delta < delta_10^max`.
- Tuned-box bridge function `Phi_*(x) = 2 sum_{i=0}^3 2^{3-i} log(1 + (e^{3^i x} - 1)^2)` is strictly increasing; its unique root `x_*` of `Phi_*(x_*) = 2/137` satisfies `0.00271157 < x_* < 0.00271158` (`x_* = 0.002711571818314...`). `x_*` is **not** equal to `2/137`. Also `s_tun := e^{x_*} - 1 = 0.002715251454...`; `x_0 = 13/5000 = 0.0026` gives `Phi_*(x_0) <= 4510755686051960411795948830/315434892055266535668205698961 = 0.0143001164... < 2/137`; `Phi_*(1/8192) = 2.79425235e-5 < 2/137`.
- MAC(2) one-way bridge: `512/35072 = 2/137`; `1/35072 < 1/8192`; `X_{(2S)^3}(S) <= 1/35072` implies `D(2S) <= 512 X <= 2/137`. One-cutoff `3/274 < 2/137`.
- Conditional gap floors (all conditional on the defect seed plus existence and `0 < q < 1`): printed `C_star` gives `log(3425/3416)/ell_0 = 0.002631195787865.../ell_0`; fallback `C_new = 426149/6250` gives `23/(5000 ell_0)`; rounded-majorant `C_opt_rat in (68.1822091741, 68.1822091742)` gives `93/(20000 ell_0)`; exact envelope `C_exp in (680041/10000, 6800419/100000)` (central `68.004180688439...`) gives `363/(50000 ell_0)` (strongest). Ordering: `363/50000 > 93/20000 > 29/6250 > 23/5000 > log(3425/3416)`.

## 3. Object separation and one-way implications

- `E^{±}` (`|D_N| <= 2/137` eventually) implies `E^+`; the converse fails in the abstract positive-partition class (`log Z_r ≡ -1/15` gives `D_r ≡ -1`, `K = 1`; outside reflection-positive Wilson where `D_N >= 0`).
- `D_inf < 2/137 => E^+` and `E^+ => D_inf <= 2/137`; the boundary `D_inf = 2/137` is undecided.
- `E^+ => E_HYP` (Smith Hypothesis 10.16 / the exact Wightman-existence frontier) one-way, conditional on the existence chain and on a dyadic family `ell_N = 2^{j_N} ell_0` with `j_N >= 1`, `N 2^{-j_N} -> 0`.
- `(B_*(x)) <=> E^+` holds only for `0 < x <= x_*` through a quoted bridge and remains conditional; it is not an accepted unconditional actual-Wilson equivalence.
- `E^+` is **not** the tuned-box trace bound `X_T <= 1/8192`, `(B_tun)`, `(FL_princ)` or `(FL_shell)`; these are linked only through the `Phi_*`/`(B_*(x))` bridge. The frozen moving-principal-box functional `F_T := [prod_i P_i^{(T),w_i}]^{-1}` (target `F_T <= e^{2/137}` for all `T = T_N = floor(N s)`, one fixed `s > 0`) is likewise a moving-box statement; its equivalence to the fixed-box `E^+` block is conditional through that bridge. A single-`T` failure of `F_T` is not an `E^+` counterexample.
- No accepted edge exists between `E^+` and `(H2)_diag`, all-tori `(H1)` or `BP_loc` in either direction; these form a distinct Wall-II branch. `E^+` is not a mass gap; with the existence/OS leaves and the dyadic family, Lemma 10.75 and Proposition 10.76 yield a uniform dyadic transfer gap `>= ell_0^{-1} log(3425/3416)` and Hypothesis 10.16.

## 4. Route-level and finite-scope results that are not `E^+`

- **Exact RG contraction route (killed as a standalone route):** isotropic exact block pushforward preserves the four purity brackets and `D` exactly (`D(BA;S) = D(A;S)`, eigenvalue 1), so strict contraction is impossible for positive defect; actual 4D Wilson is not a one-coupling Wilson-form exact RG orbit (single-link marginal non-Wilson at small nonzero coupling; one-step block coarse `beta^8` mismatch `8/27`, `19 beta^8/884736`); the surviving exact-RG implication needs a terminal strong-coupling landing at a scale gap of at least `5.09e8` blockings (for `L = 13`, `h = e^{20}`) or an off-orbit finite-size sensitivity bound with `p < 4`, both open. Positive block-spin model-class examples with the same scalar running-coupling history have opposite defects (`D = 0` vs `D = 15 log 2 > 2/137`); a 4D massless Gaussian sector has `X_free >= 6[-log(1 - e^{-pi})] = 0.26505... > c`. These are route/model-class obstructions, not a theorem or counterexample for actual Wilson.
- **Class-only tuned-box route (killed with exact scope):** for the relaxed class `mI <= K <= MI` (`m = e^{-beta P}`, `M = e^{beta P}`, `P = 3L^3`), the exact class infimum of `X_T = log(Tr T_D^T / lambda_max^T)` is `log(1 + e^{-2 beta P T} sum_{i>=1}(d_i/d_0)^T)`, attained at `K_* = mI + (M-m)P_0`. At `beta = 1, L = 1, T = 2`, canonical E10-corrected values are: exact gauge `e^{-12} G_2 = 0.0100609331 delta`; tight product upper `0.0203985015 delta`; full-space upper `0.0467963399 delta`; old full-space overcounts `0.140329819 delta` and `5.346e-5 delta` are superseded. At `T = 3`, exact gauge `e^{-18} G_3 = 5.3557528e-6 delta`. The class supremum side is witnessed by `K = mI` at `T = 2,3` (and `T <= 7` only; at `T = 8` it falls below `c`) and for all `T >= 1` by admissible class operators `K_eq` (`X_T >= log 15`), `K_multi` (`log 33`), `K_tie` (`log 4`), and `K_loop` (`log 2` at `L >= 2, beta >= 1`). The class straddles `c`; no class-only inequality decides actual-Wilson `X_T`. This is a class-level route kill only: it neither refutes `E^+` nor is an actual-Wilson no-go. Related `L >= 2` cycle-parity/loop-compression claims are withdrawn and must not be cited.
- **Actual-Wilson finite fixed-slice ceilings (finite scope only):** e.g. fixed `(1,1,1)`, `beta = 1`, `T = 1`: `X(1) > 0.699862173 = 5733.2709 c`; `T = 1`, `beta in [1/5000, 8/5]`: `X_1 > c`; `T = 2`, `beta in [1/30, 12/25]`: `X_2 > c` (class-only lower bound); `beta = 1`, `T = 3..7`: `X_T >= log(1 + 3(alpha/U_hi)^T)` with `alpha = 1.758811885305...`, `U_hi = 6.279606331929...` (`522.9223c, 149.8583c, 42.2499c, 11.8555c, 3.3222c`), while the `T = 8` bound is `0.9306c < c` (method threshold; actual `X_8` open); fixed `(1,1,1)`, `beta = 1`, parity-sector compression gives `X_T > c` for `T = 1..9`; at `L = 1` weak coupling every fixed `T >= 1` has `X_T >= log 2 - o(1) > c`. All are fixed non-principal boxes, not the moving principal box `(2T_N)^3 x T_N`, not exact-shooting `beta_N(h)`, not `E^+`, and never secondary-tier.

## 5. secondary-tier qualification and scope errata

**Counts as secondary-tier (only):** (1) a new, independently verified actual 4D SU(2) Wilson theorem proving `E^+` along exact shooting with all constants, uniformity, quantifiers and scope explicit and no unproved hypotheses; (2) a decisive certified actual-Wilson counterexample in the uniform form above; (3) an independently verified, director-accepted decisive no-go/reduction of a principal actual-Wilson route to a strictly easier concrete theorem. **Never secondary-tier:** toy, finite-model, finite-box/fixed-slice, model-class, class-only, conditional, adjacent-dimension, Lean-only, constant-only, audit, survey, synthesis, reproducibility, route kills, obstructions or errata.

Scope errata recorded (binding for consumers):

1. Quote the full statement: admissible `ell_0 in 2 M_B N`, exact-shooting fixed data, source-free two-side torus, `forall N >= K`.
2. "Tuned trajectory" means Smith's exact-shooting `beta_N(h)` only (not a two-loop band, not another tuning, not an arbitrary `beta_N -> infinity`); trajectory-matching assertions remain open.
3. `x_* = 0.002711571818314...` is the root of `Phi_*(x) = 2/137` and is not equal to `2/137 = 0.014598540145985...`; keep `2/137`, `e^{x_*}-1 = 0.002715251454...` and `0.014692268124...` separate.
4. `F_T` is a moving-box functional; its link to `E^+` is conditional on the `(B_*(x))` bridge for `0 < x <= x_*`.
5. `delta = e^c - 1 = 1.2207776e-4`, `c = 1/8192` and `2/137` are distinct; `1/35072` and `1/8192` are distinct bridge thresholds with `512/35072 = 2/137`.
6. Every conditional gap floor is conditional on the defect seed, existence and `0 < q < 1`; `93/20000` is the `C_opt_rat` rounded-majorant floor, not the strongest (`363/50000` is strongest).
7. Smith's preprint (Zenodo 24094979, CC-BY-4.0, unrefereed) states that it does not prove the seed; the passage to a uniform gap/Hypothesis 10.16 requires the dyadic family `N 2^{-j_N} -> 0` and the named existence/OS inputs; the full Wightman conclusions require additional open leaves (stress-tensor/OPE, analytic and Ward frames, short-time control), and the all-compact-group lift requires a separate open input. The formal companion's outline pins many results (including the main existence theorem) to trivially true placeholders and has no formalization of the mass-gap half, so Lean artifacts are not substitutes for the analytic inputs.
8. Constant trap: `512 c = 512/8192 = 1/16 = 0.0625 > 2/137`. At `X_T <= c = 1/8192` use the sharp bound `D(2S) <= Phi_*(c) = 2.79425e-5 < 2/137` (or `D(2S) <= 310547/33032192 = 0.00940134... < 2/137`), not the crude `D(2S) <= 512 X`; the crude bound needs `X < 2/(137*512) = 1/35072`.
9. Index convention: Smith cutoff depth `N` has spacing `a_N = L^{-N}` and lattice side `S L^N`; the tuned-box notation `T_N = floor(N s)` uses inverse spacing `N_v4 = L^N` and box side `2T_N`. Bridge explicitly via `N_v4 = L^N`, `T_N = floor(t_0 N_v4)`, `ell_0 = 2t_0`; do not read `floor(N s)` at Smith depth `N` (that physical box would shrink as `N s L^{-N}`).
10. Coupling convention: with the standard action `S_W(beta) = beta sum_p (1 - (1/2) Re Tr U_p)` the coupling is `beta_W^{std} = beta_N(h)`, whereas the `exp(D beta_v4 sum_p Re Tr Q_p)` normalization has `beta_v4 = beta_N(h)/D^2 = beta_N(h)/4` for SU(2) (`D^2 = 9` for SU(3)); the bulk plaquette constants cancel in the defect identity. Never mix the two normalizations or compare `beta_N(h)` directly to strong-coupling thresholds quoted in `beta_v4`.

## 6. Verdict

The target `E^+` along the exact-shooting actual 4D SU(2) Wilson trajectory is **OPEN**: no actual-Wilson proof, no actual-Wilson counterexample, and no decisive actual-Wilson no-go/reduction has been established. No secondary-tier result is claimed in this note. The Route-1 exact-RG contraction and class-only tuned-box routes are killed at route/class scope only; the unitarist, finite-slice, conditional and audit results catalogued above never promote the actual-Wilson target and never count as secondary-tier.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
