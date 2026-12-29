# Layered sign-character `BP_loc` at `lambda = 15/16`: proof, sharp quotients, class scopes, and the zero-coupling Wilson anchor

## Summary

- **Layered sign-character theorem (`PROVED`, model class).** In the full-support latent-`tau` layered pure-link model for a finite group `G` with nontrivial sign character `chi : G -> {+1,-1}`, every legal geometry `b = 2^k >= 2`, `n0 >= 2`, even `L0 >= 2 n0 + 4`, `M = b L0`, `n' = b n0 >= 4` (so `K_s = M^2 - n'^2 >= 240`), every `0 < m < 1`, and every real local mean-zero `f` supported in a box of side `<= M/2` (gauge invariance not required),
  `E_{n'}(f) >= (1 - m^4) Var_mu(f)`.
  At `m = 1/2`, this is `BP_loc(n', 15/16)`: `E_{n'}(f) >= (15/16) Var_mu(f)`, with contraction exponent `(15/16) (n0/L0)^4`.
- **The constant `15/16` is true but strictly non-sharp (`PROVED`, model class).** The sharp local quotients in the same layered sign-character model are `Q_all = 1` for all real local functions (attained by a single-link mode) and `Q_GI = 1 + 2/n'` for gauge-invariant local functions (attained by a unit-plaquette character; `3/2` at `n'=4`, `4/3` at `n'=6`). Exact hierarchy at `n'=4, m=1/2, K_s=240`: `3/2 > 1 > 15/16 > 3/4 + (1/4)(1-rho_240) > 3/4 + 3^240/(3^240+1)^2 > 3/4`, where `rho_240 = 0.999999999999999852724596...`.
- **No layered counterexample.** Exhaustive and structured exact tests at non-legal `n'=2` and legal `n'=4,6` find no mode with quotient below `15/16` (nor below `1` in legal geometry); the per-mode counting inequality holds throughout the legal local-box domain. The per-cube bound `||P_x phi||^2 <= m^4` is false (`m^2 rho_2 = 1/10 > 1/16`, and `m^2 rho_240 > 1/16`), but the averaged global theorem does not use it.
- **Class-scoped `127/128` refutation (`COUNTEREXAMPLE`, compact SU(2) `Tr_fund` only).** For `g = Tr_fund = chi_{1/2}` on SU(2), the mode `phi_{n'}(U_1,...,U_{n'}) = chi_{1/2}(U_1 ... U_{n'})` satisfies `||R_g phi_{n'}||^2 = 1/4`, exceeding the claimed `beta_{n'}^2 = 2^{-(n'+1)}` for every `n' >= 2` (exact binary-tetrahedral witness). The advertised `127/128` rate and `beta_{n'}` response norm are refuted. Because `||Tr_fund||_inf = 2`, the legal layered coupling for this class is `0 < m < 1/2`: legal `m=1/4` gives uniform `1 - m^2 Lambda^2 = 63/64` (`Lambda=1/2`) and `K=1` value `1023/1024`; `15/16` is only the boundary limit `m -> 1/2^-`, not attained. At legal `m=1/4, n'=4, K_s>=240`, the per-cube ceiling is refuted by `rho_{240}(1/4)/64 > 1/512 = m^2 beta_4^2`; at legal `m=1/4, K=1, n'=6` by `1/1024 > 1/2048`; at legal `n'=4, K=1` the bound is `1/1024 < 1/512`. The sign-character class (`||chi||_inf=1`) keeps legal `m=1/2` and averaged rate `15/16`, with per-cube uniform rate `3/4`.
- **Valid weaker sign-character bounds.** The per-cube posterior envelope `1 - m^2 tanh^2(K_s atanh m)` equals `3/4 + 3^240/(3^240+1)^2 > 3/4` at legal minimum `K_s=240, m=1/2`; it is valid but strictly weaker than `15/16`. Per-cube posterior moments `e_K = E[delta_K^2]` at `m=1/2`: `e_1=1/4, e_2=2/5, e_3=29/56, e_4=124/205, e_6=10942/14965, e_8=7990648/9820033`; `m^2 e_2 = 1/10 > 1/16`.
- **Actual 4D SU(2) Wilson zero-coupling anchor and positive-coupling deficit (`PROVED`).** At `beta_W = 0` on finite even tori `L >= 2n+4`, the sharp `BP`/`BP_loc` constant is `lambda_*(n;0) = 1 + 2/n = n^3(n+2)/n^4`, attained by the unit-plaquette trace `Re Tr U_p`. The four plaquette links have only three link-base sites, so `(1+1/n)^2` overcounts by exactly `1/n^2`. At every `beta_W > 0` and every finite legal torus, the unit-plaquette conditional-variance deficit gives `lambda_*(n;beta_W) < 1 + 2/n` strictly; hence `BP_loc(n, 1+2/n)` is FALSE at positive coupling and `1+2/n` is not sharp at positive `beta_W`. This is an actual-Wilson upper obstruction, not a layered counterexample.
- **Layered versus actual-Wilson scope.** The identical formula `1 + 2/n'` for the layered gauge-invariant quotient and `1 + 2/n` for the zero-coupling Wilson anchor at `n'=n` comes from the same three-base-site anchor count, but the measures differ; there is no transfer. In particular, no layered or zero-coupling number supplies an actual-Wilson positive-beta lower margin.
- **Open status.** Actual-Wilson positive-`beta_W` lower/exact `BP_loc` margins, all-tori `(H1)`, `(H2)/(H2)_diag`, Smith `E`/FVC, UV-OS reconstruction, continuum mass gap and `CLAY_SU2` remain **OPEN** at finite positive coupling. The layered results are model-class results and do not promote any actual-Wilson target. The shortest actual-Wilson existence bundle has eight open leaves (`BALABAN_B1_B3`, `R47`, `I2_STRESS`, `E_WILSON`, `AN_FRAME`, `SD_FRAME`, `WARD_FRAME`, `SHARP_TIME`), with no edge from the layered sign-character atom; the layered separator shows `E+FVC+(H1)+RP/rank-one time transfer+BP_loc(n',15/16) =/=> (H2)_diag` in the constrained pure-link layered class only.

## 1. Model and definitions

Fix a finite group `G` with a nontrivial homomorphism `chi : G -> {+1,-1}`. Legal geometry: `b = 2^k >= 2`, `n_0 >= 2`, even `L_0 >= 2 n_0 + 4`, `M = b L_0`, `n' = b n_0 >= 4`, `K_s = M^2 - n'^2 >= 240`, `0 < m < 1`. On `Lambda_M^4` with coordinates `(x_1,y_2,y_3,t)`, direction-1 lines run along `x_1` at fixed `(y_2,y_3,t)`. On each time slice independently: draw `tau_t in {+1,-1}` uniformly; conditional on `tau_t`, draw line holonomies `sigma_y in G` independently with density `(1 + tau_t m chi(sigma_y))/|G|`; conditional on `sigma_y`, draw the `M` links on each line i.i.d. Haar subject to ordered product `sigma_y`; all other links are independent Haar. There are no temporal plaquettes and time slices are independent. Every box of side `<= M/2` meets each line in a proper subset of its links, so the measure restricted to it is product Haar.

For cube translates `V_x` of side `n'`, let `P_x f = E_mu[f | links outside V_x]`,
`E_{n'}(f) = n'^{-4} sum_x ||f - P_x f||_2^2`, `Var_mu(f) = ||f - E_mu f||_2^2`.
`BP_loc(n', varpi)` means `E_{n'}(f) >= varpi Var_mu(f)` for every local real mean-zero `f` supported in a box of side `<= M/2` (or for gauge-invariant `f` when stated).

## 2. Proof mechanisms for `BP_loc(n', 15/16)`

**Averaged cube-overlap proof.** Expand `f` in the product-Haar orthonormal basis on its support box. For a fixed cube `V_x`, a basis mode has nonzero conditional expectation only if its intersection with `V_x` is a union of full `n'`-link inside segments on `T` direction-1 lines carrying `chi` (with no other inside links); then, with `T_t` the matched lines in hit slice `t` and `delta_t` the slice posterior mean,
`P_x phi = m^{|T|} (prod_{t: |T_t| odd} delta_t) chi(D_T) phi_out`, so `||P_x phi||^2 <= m^2` for `|T|=1` and `<= m^4` for `|T|>=2`. Distinct matched images are orthogonal. Summing over cube translates gives, for each mode support `A` with `C = count(A)` total meeting cubes, `M_1` one-line matches, `M_2` multi-line matches,
`C - m^2 M_1 - m^4 M_2 >= (1 - m^4) n'^4`
inside the local-box domain (for a matchable support, the repaired cyclic-interval argument gives at least `2(n'-1)n'^3 = d_0` unmatched cubes; the two-case algebra in `x=m^2` closes the bound). Summing over modes yields `E_{n'}(f) >= (1-m^4) Var_mu(f)`. At `m=1/2`, `BP_loc(n',15/16)`.

**Independent endpoint-incidence proof.** With `N(A)` meating cubes and `M(A)` matched anchors, `U(A)=N(A)-M(A)`. For every nonempty local-box support `A`, maximal-run endpoint counting gives `U(A)>=n'^4` (unmatched anchors at the run ends). For any three distinct link-base points `b_1,b_2,b_3`, `|union_{i=1}^3 Block_{n'}(b_i)| >= n'^3(n'+2)`. For Eulerian (gauge-invariant) `A`: if there is no direction-1 run of `n'` links, `M(A)=0` and a simple cycle in `A` gives `N(A)>=n'^3(n'+2)`; if there is such a run, Eulerian parity forces non-direction-1 links at both run endpoints with disjoint unmatched anchor blocks, giving `U(A)>=2 n'^4`. Since every matched weight is `<=m^2<1`, `B(A)>=U(A)`; hence `E_{n'}(f)>=Var_mu(f)` for all local real `f` (all `n'>=2`) and `E_{n'}(f)>=(1+2/n')Var_mu(f)` for gauge-invariant `f` (even `n'>=4`). This yields `15/16` as a non-sharp corollary and identifies the sharp constants.

## 3. Sharp quotients and exact constants

For gauge-invariant local `f`, `E_{n'}(f)/Var_mu(f) >= 1+2/n'`, attained by a unit-plaquette character `chi(U_p)` (`n'>=4`), whose `n'^3(n'+2)` meeting cubes are all unmatched. For all-local real `f`, the sharp quotient is `1`, attained by a single-link mode `chi(U_e)`. At `n'=4, m=1/2, K_s=240`:

| Class / quantity | Exact value / status |
|---|---|
| Gauge-invariant sharp quotient `Q_GI` | `3/2 > 1` |
| All-local sharp quotient `Q_all` | `1 > 15/16` |
| Averaged theorem rate `1-m^4` | `15/16` (valid, non-sharp) |
| Sign-character posterior `1-m^2 rho_240` | `3/4 + (1-rho_240)/4 = 0.7500000000000000368188...` |
| Per-cube envelope `1-m^2 tanh^2(K_s atanh m)` | `3/4 + 3^240/(3^240+1)^2 = 3/4 + 3.096698... x 10^-115` |
| Uniform per-cube sign-character rate `1-m^2` | `3/4` |
| Sign-character posterior moments `rho_K(1/2)` | `1/4, 2/5, 29/56, 124/205, 10942/14965, 7990648/9820033` for `K=1,2,3,4,6,8` |
| Per-cube `m^4` bound | FALSE: `m^2 rho_2 = 1/10 > 1/16`; `m^2 rho_240 > 1/16` |
| `rho_240` (exact reduced rational) | 5577-digit numerator/denominator; `1-rho_240 = 1.47275403954248344177... x 10^-16` |

## 4. Compact SU(2) `Tr_fund`: refuted `127/128` and legal rates

Let `g = Tr_fund = chi_{1/2}` on SU(2), `||g||_inf = 2`, `Lambda = 1/2`. For `phi_{n'}(U_1,...,U_{n'}) = chi_{1/2}(U_1...U_{n'})`, Schur orthogonality gives `R_g phi_{n'}(D) = (1/2) chi_{1/2}(D)` and `||R_g phi_{n'}||^2 = 1/4`, verified exactly on the binary tetrahedral subgroup `2T subset SU(2)`. Hence the claimed response norm `beta_{n'}^2 = 2^{-(n'+1)}` and rate `127/128` are false for all `n'>=2`. Admissibility `0 < m ||g||_inf < 1` requires `0 < m < 1/2`; `m=1/2` is inadmissible (boundary only). At legal `m=1/4`: uniform rate `1-m^2 Lambda^2 = 63/64`, `K=1` rate `1-m^2 Lambda^2 rho_1 = 1023/1024`; at legal `n'=4, m=1/4, K_s>=240`, the per-cube lower bound `rho_{K_s}(1/4)/64 >= 407/155648 > 1/512 = m^2 beta_4^2` refutes the claimed ceiling (at `n'=4, K=1` it is `1/1024<1/512`; at `n'=6, K=1` it is `1/1024>1/2048`). The boundary limit `m -> 1/2^-` gives `15/16`; it is not attained in the `Tr_fund` class and must not be conflated with the sign-character `15/16` at legal `m=1/2`.

## 5. Actual-Wilson `beta_W=0` anchor and positive-coupling obstruction

In actual 4D SU(2) Wilson theory on `Lambda_L`, `L` even `>= 2n+4`, `n>=2`, at `beta_W=0` the measure is product Haar. Gauge-invariant ANOVA supports contain a cycle; the smallest anchor union is a unit plaquette, whose four links have three link-base sites `{0,e_1,e_2}`. Hence the sharp constant is `1 + 2/n = n^3(n+2)/n^4` (`n=2:2`, `n=3:5/3`, `n=4:3/2`, `n=6:4/3`), attained by `f_p = Re Tr U_p`; the four-corner count `(n+1)^2 n^2` overcounts by `n^2`. At every `beta_W>0` and every finite legal torus,
`E_n^{beta_W}(f_p)/Var_{beta_W}(f_p) = 1 + 2/n - [sum_{x: V_x cap p != empty} Var_{beta_W}(P_x^{beta_W} f_p)] / (n^4 Var_{beta_W}(f_p)) < 1 + 2/n`,
because every meeting cube has strictly positive conditional variance (two configurations with opposite-sign conditional means). Thus `lambda_*(n;beta_W) < 1+2/n` strictly, `BP_loc(n,1+2/n)` fails at every positive coupling, and `1+2/n` is not sharp at positive `beta_W`. Positive-`beta_W` lower/exact margins remain OPEN.

## 6. Scope, missing hypotheses, and consumer position

- **Layered model-class statements:** the averaged `15/16` theorem, the sharp quotients `1+2/n'` and `1`, the posterior/envelope constants, and the separator require the latent-`tau` pure-link layered model (independent time slices, no temporal plaquettes, direction-1 latent line holonomies only, product-Haar local boxes of side `<= M/2`).
- **Compact SU(2) `Tr_fund` statements:** the operator-norm refutation and corrected `Lambda=1/2` rates live in the compact-class-function layered layer, not the sign-character model and not actual Wilson.
- **Actual 4D SU(2) Wilson:** only the `beta_W=0` sharp anchor and the `beta_W>0` strict upper deficit are proved here. Positive-`beta_W` all-tori `(H1)`, any uniform positive lower bound `lambda_*(n;beta_W) >= varpi_0 > 0` (equivalently a coarse pushforward `BP(n0,varpi0)` at positive coupling), `(H2)/(H2)_diag`, Smith `E`/FVC, UV-OS reconstruction, stress/frame/Wightman nodes, continuum mass gap, existence and `CLAY_SU2`/`CLAY_ALL_G` remain OPEN.
- **Consumer graph:** the layered sign-character atom has only a conditional edge to the shifted positive-coupling `BP_loc` target and then all-tori `(H1)`/uniform positive-coupling `BP_loc`; no path reaches Smith `E`, the mass gap, `(H2)_diag`, UV-OS, or Clay. The shortest actual-Wilson chain is the eight-leaf existence bundle `B_ex = {BALABAN_B1_B3, R47, I2_STRESS, E_WILSON, AN_FRAME, SD_FRAME, WARD_FRAME, SHARP_TIME}` plus Wall-I/II gap leaves; `CLAY_ALL_G` adds `ALL_G_LIFT`. No layered sign-character result promotes any actual-Wilson leaf.

## 7. Verification

All finite checks use pure standard-library exact integer/rational arithmetic unless a labelled numerical probe is noted. Independent exact checks verify anchor counts, posterior moments (including exact 5577-digit `rho_240` and 12869-digit `rho_364`), counting inequalities (exhaustive subset families and structured/random supports at `n'=2,4,6`), mode quotients, the `2T` operator witness, class-orderings, and corruption controls. A Lean 4 kernel certificate (`Init` only, no `sorry`/`native_decide`) checks the finite rational/combinatorial core; all concrete `decide` theorems report no axioms, and the parametric gap theorem depends only on `[propext, Quot.sound]`. A separate clean-room exact-rational checker and corruption-control suite reproduce the final constants with pinned inputs and clean-directory seed reruns.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
