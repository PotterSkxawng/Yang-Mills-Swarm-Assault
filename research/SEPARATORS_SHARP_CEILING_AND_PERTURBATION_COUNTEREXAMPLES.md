# Sharp ceiling for real-class/SU(2) layered separators, and counterexamples to qualitative temporal-coupling avoidance

## Integrator card

- **Exact claims and labels.**
  1. `PROVED` (constrained pure-link layered class; arbitrary compact group `G`, including SU(2)-valued links and all continuous real central class functions `g` with mean zero, `v = E_Haar g^2 > 0`, `Gmax = ||g||_inf`, `0 < m Gmax < 1`): the general real-class-function forward separator has capacity bound
     `C_A >= [m^2 v (b^2-1)^2 / b^4] L_0/n_0`, and this coefficient has the **sharp universal ceiling**
     `m^2 v (b^2-1)^2/b^4 <= (1-b^-2)^2 v/Gmax^2 <= (1-b^-2)^2` (`9/16` at `b = 2`).
     The ceiling is strict for every admissible `(g,m)` but is the supremum over all real class functions/SU(2) classes: finite sign characters attain `v = Gmax^2 = 1` (at fixed normalization/m), and the explicit continuous SU(2) class-function sequence `g_k(t)` (odd polynomial integrals of `(1-s^2/4)^k`, normalized) has `Gmax = 1`, `mean = 0`, exact rational `v_k -> 1` (`v_1 = 101/256`, `v_2 = 15709/32768`, ..., `v_5 = 83896252273/137438953472 ≈ 0.6104`), so SU(2) classes approach the same `(1-b^-2)^2` ceiling (`9/16` at `b=2`) with admissible `m` and scaling.
  2. `PROVED` (correction of inherited constants in the constrained layered class): for SU(2) `g = Tr_fund` (`Gmax = 2`, `v = 1`, exact single-link convolution norm `Lambda = 1/2`), the corrected `BP_loc` rate `varpi_K = 1 - m^2 Lambda^2 rho_K >= 1 - m^2/4` gives the **sharp uniform guarantee `BP_loc(n', 15/16)` over every admissible `m < 1/2` and every legal geometry**, with `inf_{m<1/2, K} varpi_K = 15/16` approached as `m -> 1/2`, `L_0 -> infinity` (`rho_K -> 1`); at `m = 1/4` the uniform guarantee is `63/64`. The concurrent `127/128` row for `Tr_fund` is rejected because it used the illegal boundary `mGmax = 1` and the refuted `beta_{n'}` norm; `15/16` is recovered legitimately as the sharp boundary constant.
  3. `COUNTEREXAMPLE` (constrained pure-link class; arbitrary compact `G`, arbitrary real central `g` including SU(2) classes): **skeleton temporal coupling does not avoid the separator.** Reweight the non-path latent layered measure by an arbitrary positive bounded density `w` depending on plaquettes that do not touch non-path direction-1 lines (this includes all plaquettes in planes `(2,3),(2,4),(3,4)` and all plane-`(1,4)` plaquettes on the coarse path skeleton `y in (bZ_{L0})^2`, of arbitrary strength). The reweighted law still has full support, strictly positive density, temporal coupling in all three temporal-spatial planes, yet `Var(f_4) >= m^2 v^2`, `E[f_4|c_b] = 0`, `E'_{n'}(f_4) <= v b^4 n_0/((b^2-1)^2 L_0)`, hence `C_A >= [m^2 v (b^2-1)^2/b^4] L_0/n_0 -> infinity` along `L_0 -> infinity`. Thus full support, positive density, nonzero temporal plaquettes in all planes, and non-degenerate plane-`(1,4)` coupling on the skeleton are all insufficient.
  4. `COUNTEREXAMPLE` (same class, sharper): **qualitative isotropic plaquette positivity does not avoid the separator either.** Reweight the layered measure by `mu_eta(dU) ∝ exp(eps sum_p g(U_p)) mu_0(dU)` over all plaquettes `p` in all 6 planes of the 4-torus, with `eps = eta/(6 M^4 Gmax)`, `eta = min(1/8, m^2 v^2/(512 Gmax^2))`. Every one of the 6 plaquette planes is weighted everywhere with strictly positive density, but bounded-density perturbation bounds give `E_mu[Var_mu(f_4|c_b)] >= (5/8)m^2 v^2` and the same `E'` bound, hence `C_A >= [(5/8)m^2 v^2 (b^2-1)^2/(Gmax^2 b^4)] L_0/n_0 -> infinity`. So full-support isotropic plaquette curvature with a strength decaying with volume (`eps ~ L_0^-4`) still admits the separator mechanism.
  5. `PROVED` scope verdict on the actual-Wilson avoiding property: the exact missing property is **quantitative, volume-uniform plane-`(1,4)` plaquette curvature coupling on the non-path columns carrying the hidden winding mode** (equivalently, absence of a positive-density set of direction-1 columns whose time evolution is decoupled/weakly coupled and whose latent line-holonomy average has non-vanishing variance). Actual finite-beta 4D SU(2) Wilson at fixed `beta_W > 0` weights every plaquette in all 6 planes with the same `beta_W`, so it is outside all three counterexample families; this is a property statement, not an actual-Wilson theorem. Actual-Wilson `(H2)`, `(H2)_diag`, `(H1)`, `BP_loc`, `E`, `FVC`, mass gap remain `OPEN`.
- **Scope / labels.** Theorems 1, 3, 4 and the boundary constant are exact results in constrained pure-link layered measures or bounded-density reweightings of them; none is an actual finite-beta 4D SU(2) Wilson theorem, continuum construction, top-tier/a breakthrough claim, or mass-gap claim.
- **Constants.** Sharp capacity coefficient `m^2 v (b^2-1)^2/b^4`; universal ceiling `(1-b^-2)^2` (`9/16` at `b=2`); normalized sign/fixed-`m=1/2,b=2` value `9/64`; SU(2) polynomial sequence exact rationals `v_1=101/256`, printed for `k=1..5`; SU(2) `Tr_fund` sharp uniform `BP_loc` guarantee `15/16` (`63/64` at `m=1/4`), `Lambda=1/2`; skeleton counterexample `Var>=m^2 v^2`, `E' <= v b^4 n_0/((b^2-1)^2 L_0)`, `C_A >= (9/64)(L_0/n_0)` at `b=2,m=1/2,v=1`; weak isotropic perturbation `eta`, `rho <= 4 eta`, conditional variance `>= (5/8)m^2v^2`, `C_A >= (5/8)m^2v^2(b^2-1)^2/(Gmax^2 b^4) L_0/n_0` (`45/512 * L_0/n_0` for Z2 sign `m=1/2,b=2`; `45/8192 * L_0/n_0` for SU(2) `Tr_fund` `m=1/4,b=2`).
- **Files.** `the working archive{CLAIM.md,REPORT.md,checks.py,checks.log}`; `python3 checks.py > checks.log` gives **73 PASS / 0 FAIL**, pure Python 3 stdlib, deterministic, exit 0.
- **One-line public summary.** A sharp capacity ceiling and boundary `BP_loc` constant for real-class/SU(2) layered separators, plus two explicit full-support temporal/isotropic plaquette-coupled counterexample families showing that qualitative temporal coupling and qualitative plaquette positivity do not avoid the separator mechanism.
- **Opening exploited.** report general real-class-function layered forward separator and its qualitative report-report "finite-beta isotropic plaquette curvature" avoiding-property claim; report exact erratum replacing `beta_{n'}` by `Lambda(g)=max_rho |c_rho|/d_rho` and corrected `BP_loc` rate `1-m^2 Lambda^2 rho_K`; report class-function testbeds and rank-one-vs-isotropic toy; report/370/492 separator constructions.
- **Ledger item moved.** C08-L3 (nonabelian layered separators: extend to real class functions/SU(2) classes and state what actual-Wilson property avoids them): replaces the qualitative avoiding-property statement by a sharp capacity ceiling and two exact counterexample families, and fixes the SU(2)-class boundary constant; secondary impact on C08-L2/C08-L7 constants. Actual-Wilson targets remain `OPEN`.

---

## 1. Setting and inherited separator

Let `G` be a compact group (finite or SU(2) with Haar probability), and let `g: G -> R` be a continuous real central class function with `E g = 0`, `v = E g^2 > 0`, `Gmax = ||g||_inf > 0`. Fix `0 < m < 1/Gmax` (so `1 + tau m g(h) >= 1 - mGmax > 0` for `tau = ±1`), `b = 2^k >= 2`, `n_0 >= 2`, even `L_0 >= 2 n_0 + 4`, `M = b L_0`, `n' = b n_0`. On the 4-torus `Λ_M^4` with direction-1 lines `ell_{y,t}` (`y in (Z_M)^2`, `t in Z_M`):

- Non-path columns `S = {y in (Z_M)^2 : (y_2,y_3) not in (b Z_{L_0})^2}`, `|S| = M^2 - L_0^2 = (b^2-1)L_0^2`; path columns `P = (bZ_{L_0})^2` (`|P| = L_0^2`, fraction `b^-2`).
- In each time slice `t`, draw `tau_t in {±1}` uniformly; conditional on `tau_t`, draw `sigma_{y,t} in G` for `y in S` independently with density `(1 + tau_t m g(h)) dHaar(h)`; conditional on `sigma_{y,t}`, draw the `M` links of `ell_{y,t}` i.i.d. Haar subject to their ordered product being `sigma_{y,t}`. All path-line direction-1 links, all spatial links in directions 2,3, and all temporal links are i.i.d. Haar; different time slices are independent. This is the report non-path layered measure `mu_0`. It is gauge invariant, full support with density `(1-mGmax)^{N_P} <= dmu_0/dHaar <= (1+mGmax)^{N_P}`, `N_P = M|S|`, product-Haar on all contractible boxes of side `<= M/2`, and has rank-one time transfer (no temporal plaquettes).

For `f_4(U) = |S|^{-1} sum_{y in S} g(sigma_{y,t=1}(U))` on a non-block time slice `t=1`:
- `E_0 f_4 = 0`, `E_0[f_4 | c_b] = 0` (path/temporal block map `c_b` is a function of the non-latent links, independent of all non-path latents);
- `Var_0(f_4) = v/|S| + (1 - 1/|S|) m^2 v^2 >= m^2 v^2` (conditional on `tau_1`, distinct lines have covariance `m^2 v^2` and unit variance `v`; averaging over `tau_1` leaves cross moments `m^2 v^2`);
- for any cube `V_x` of side `n'`, `P_x f_4 = f_4` if the cube's time interval avoids `t=1`, while a cube meeting `t=1` hits at most `n'^2` lines of `S`; since `P_x` is an `L^2` orthogonal projection, `||(I-P_x) g(sigma_y)||_2^2 <= E_0 g(sigma_y)^2 = v`. The triangle inequality and the count `n' M^3` of cube anchors meeting `t=1` give
  `E'_{n'}(f_4) = n'^{-4} sum_x ||f_4 - P_x f_4||_2^2 <= n'^{-4} (n' M^3) (n'^2/|S|)^2 v = v b^4 n_0/((b^2-1)^2 L_0).`
Applying the composite split `S(n',n_0; C_A, C_B)` to `f_4` forces
`Var_0(f_4)/C_A <= E'_{n'}(f_4)`, hence

`C_A >= [m^2 v (b^2-1)^2 / b^4] (L_0/n_0).`

(This is the report Theorem 6 separator; report's additional `BP_loc` assertion used the refuted `beta_{n'}` norm and is replaced by the corrected statement of Section 2.)

---

## 2. Sharp capacity ceiling over real class functions and SU(2) classes

### 2.1 Theorem 1 (`PROVED`, sharp capacity ceiling)

In the constrained non-path layered class, for every compact `G`, every continuous real central mean-zero `g`, and every admissible `m, b, n_0, L_0`:

1. **Fixed-`(g,m)` bound:** the forced capacity coefficient is
   `K_cap(g,m,b) := m^2 v (b^2-1)^2/b^4`.
2. **Universal ceiling:** `K_cap(g,m,b) < (1-b^-2)^2` for every admissible pair (`m Gmax < 1`), and
   `sup_{g,m} K_cap(g,m,b) = (1-b^-2)^2`; at `b=2` the sharp ceiling is `9/16`, while for larger `b` it is `225/256` (`b=4`), `3969/4096` (`b=8`), increasing to `1` as `b -> infinity`.
3. **Fixed-`m`, fixed-`Gmax` ceiling:** if `m` and `Gmax` are held fixed (so `m Gmax < 1`), `K_cap <= m^2 Gmax^2 (1-b^-2)^2 < (1-b^-2)^2`; at `m=1/2`, normalized `Gmax=1`, `b=2` the ceiling is `9/64`, attained exactly by sign characters (`v=Gmax^2=1`).
4. **Attainment/supremum over groups:**
   - every nontrivial homomorphism `chi: G -> {±1}` of a finite (possibly nonabelian, e.g. S3, D8, S4, Q8's 1D chars) group has `Gmax=v=1`, giving `K_cap = m^2 (1-b^-2)^2` and approaching `(1-b^-2)^2` as `m -> 1` (never attained under `m<1`);
   - for continuous SU(2) classes, `v < Gmax^2` strictly for every mean-zero nonconstant `g` (if `v = Gmax^2`, continuity forces `g in {±Gmax}`, hence `g` constant on connected SU(2), contradicting mean zero), but `sup_g v/Gmax^2 = 1`. Explicitly, with `t = Tr_fund(U) in [-2,2]` and Haar density `(1/(2pi)) sqrt(4-t^2) dt`, define for `k >= 1`
     `p_k(t) = int_0^t (1 - s^2/4)^k ds`, `M_k = p_k(2) = 2 (2k)!!/(2k+1)!!`, `g_k(t) = p_k(t)/M_k`.
     Then `g_k` is an odd continuous class function (`mean=0`), `Gmax(g_k)=1`, and `v_k = E[p_k^2]/M_k^2` is exact rational with `0 < v_k < 1`, `v_k -> 1` (pointwise `g_k(t) -> sign(t)` for `t != 0` and dominated convergence). Hence scaling `g_k` up to the admissibility boundary `m Gmax -> 1` (or choosing `m -> 1` with `Gmax=1`) drives `K_cap -> (1-b^-2)^2 = 9/16` at `b=2`.
5. **Fixed `m=1/2`, `Gmax=1`, `b=2`:** `sup` over real class functions is `9/64`, approached by the SU(2) sequence `9 v_k/64` (`v_1 = 101/256`, `v_5 = 83896252273/137438953472 ≈ 0.6104`, monotone to `1`), attained by normalized finite sign characters.

**Proof.** Immediate from `K_cap = (mGmax)^2 (v/Gmax^2) (1-b^-2)^2`; `mGmax < 1`, `v/Gmax^2 <= 1` with equality iff `|g|=Gmax` a.e. (forcing a `{±Gmax}`-valued continuous function; for finite `G`, the sign character `chi` has this property; for continuous connected `G`, `g` would be constant). For `g_k`, `p_k` is odd so the mean against the symmetric `t`-distribution vanishes; `p_k` is strictly increasing on `[0,2)` with `p_k(2)=M_k`, so `|g_k|<1` on `(-2,2)` and `Gmax=1`; `v_k < 1` because `|g_k|<1` on a set of positive Haar measure, and `v_k -> 1` by dominated convergence since `|t|>0` Haar-a.e. (Haar density near `t=0` is `1/pi`). Exact rational values follow from `E[t^{2r}] = Catalan(r)` (`E[t^{odd}]=0`). qed.

Remarks. (a) This is a ceiling **within the general real-class-function forward separator family** (and its deterministic/simple variants with the same variance/Dirichlet constants); it does not rule out stronger separator mechanisms outside this class. (b) The ceiling makes the extremal class functions explicit: sign characters are extremal on finite groups with a `Z2` quotient, while on SU(2) the extremal sequence approximates a sign of `Tr_fund` and is not attained by any continuous class function.

### 2.2 Corrected SU(2) `BP_loc` boundary constant (Theorem 2, `PROVED` in the layered class)

The exact posterior-parity density of report/147 (with erratum replacing the refuted `beta_{n'}(g)=max |c_rho|/d_rho^{(n'+1)/2}` by the exact single-link convolution norm `Lambda(g) = max_rho |c_rho|/d_rho`) gives `BP_loc(n', varpi_K)` with

`varpi_K = 1 - m^2 Lambda(g)^2 rho_K(g,m) >= 1 - m^2 Lambda(g)^2`, `rho_K(g,m) = E[delta_t^2] <= 1`,

where `delta_t = E[tau_t | exterior non-hit line holonomies]`. For `g = Tr_fund` on SU(2): `Gmax=2`, `v=1`, Fourier support is the single spin-1/2 irrep with `c=1`, `d=2`, so `Lambda=1/2`. Admissibility is `m < 1/2`. Then for every legal geometry and every admissible `m`:

`varpi_K = 1 - (m^2/4) rho_K >= 1 - m^2/4 > 1 - 1/16 = 15/16.`

Hence `BP_loc(n', 15/16)` holds **uniformly over all admissible `m < 1/2` and all legal geometries** for the SU(2) fundamental-class layered model. The constant is sharp: as `m -> 1/2` and `L_0 -> infinity` (`K_t = M^2 - n'^2 -> infinity` at fixed `n_0,b`), `delta_t -> ±1` by the law of large numbers under `tau_t = ±1` (the tilted density `(1+tau m g)` has strictly positive mean log-likelihood ratio), so `rho_K -> 1` and `sup_m varpi_K -> 15/16` from above. At `m = 1/4` the uniform guarantee is `63/64` (`rho_K -> 1` sharp in `L_0`).

Erratum to report: its Table 1 row `SU(2) Tr_fund` with `m=1/2`, `beta^2=1/32`, `varpi=127/128` is invalid for two independent reasons: (i) `m Gmax = (1/2)(2) = 1` violates strict positivity `0 < m Gmax < 1`; (ii) `beta_{n'}` is not the response-operator norm for `n'>1` (report exact D8 counterexample). The legitimate sharp boundary constant is `15/16`, which coincides numerically with the withdrawn sign-character `15/16` but here has a different, valid proof and scope (`SU(2)` fundamental class, layered model only).

---

## 3. What actual-Wilson property avoids them: exact counterexamples to qualitative statements

The report/151 qualitative avoiding property says actual Wilson is excluded from separator mechanisms by (report) full support and nonzero isotropic temporal-spatial plaquette coupling / coupled time slices / non-rank-one transfer, and (report) no decoupled wrapping-line holonomy. We show that neither qualitative support/temporal-coupling statements nor qualitative isotropic plaquette positivity suffice; the hidden mode `f_4` survives under much stronger perturbations than report-report suggest.

### 3.1 Theorem 3 (`COUNTEREXAMPLE`, exact skeleton temporal coupling)

Let `P_skel` be any set of plaquettes that do not touch any direction-1 link on a non-path column `y in S`. For example, `P_skel` may contain: all plaquettes in the planes `(2,3)`, `(2,4)`, `(3,4)` (spatial 2-3 and temporal 2-4/3-4 everywhere), and all plane-`(1,4)` plaquettes at `y in P = (bZ_{L0})^2` (fraction `b^-2` of the `M^4` plaquettes of that plane). Let `w >= 0` be any positive bounded gauge-invariant weight of the links involved in `P_skel` (e.g. `w = exp(sum_{p in P_skel} beta_p Re tr U_p)` with arbitrary finite real `beta_p`, or any product over a subset), and define

`dmu_w/dmu_0 = w / E_0 w`.

Then:
1. `mu_w` is a full-support, strictly positive-density, gauge-invariant pure-link measure on `Λ_M^4`; it couples time slices through temporal plaquettes in all three temporal-spatial planes `(1,4)`, `(2,4)`, `(3,4)` (for the choice above) and has non-degenerate temporal couplings of arbitrary strength on the skeleton.
2. The marginal law of all non-path direction-1 links is **unchanged** from `mu_0` (because `w` depends only on the complementary link set, which is independent of the non-path latents under `mu_0`). Consequently for `f_4` in slice `t=1`:
   `E_mu f_4 = 0`, `E_mu[f_4 | c_b] = 0`, `Var_mu(f_4) = v/|S| + (1-1/|S|)m^2 v^2 >= m^2 v^2`.
3. For every cube, the universal orthogonal-projection bound `||(I-P_x)g(sigma_y)||^2 <= E_mu g(sigma_y)^2 = v` (unchanged marginal) gives
   `E'_{n'}(f_4) <= v b^4 n_0/((b^2-1)^2 L_0)`.
4. Therefore every composite split forces
   `C_A >= [m^2 v (b^2-1)^2/b^4] L_0/n_0 -> infinity` along `L_0 -> infinity` with `n_0,b` fixed.

Thus `mu_w` - with full support, positive density, temporal coupling in every temporal-spatial plane (on the skeleton for plane `(1,4)`, everywhere for `(2,4),(3,4)`), and arbitrary strong curvature weights there - still fails `(H2)_diag` for every real class function `g`, including SU(2) classes. In particular "full support + nonzero temporal plaquettes + non-rank-one transfer" is not a sufficient avoiding property; the plane-`(1,4)` coupling must act on the non-path columns carrying `f_4`.

*Proof.* `w` is positive bounded, so `0 < c <= w <= C < infinity` and `E_0 w > 0`; `mu_w` is equivalent to `mu_0` and therefore has full support and positive density. Under `mu_0`, the sigma-field generated by all links outside the non-path direction-1 lines is independent of the non-path latents `(tau_t, sigma_{y,t})`; `w` is measurable with respect to that outside sigma-field and gauge invariant, so the conditional law of the non-path latents given the outside set is unchanged. `c_b` is a function of path-line and other non-latent links, hence lies in the outside sigma-field, giving `E[f_4|c_b]=0`. Items 2-4 are the calculations of Section 1 applied under the unchanged non-path marginal. qed.

### 3.2 Theorem 4 (`COUNTEREXAMPLE`, weak isotropic plaquette coupling on all 6 planes)

Let `P_all` be the set of all `N_plaq = 6 M^4` plaquettes of the 4-torus (all six coordinate planes), and let `0 < eta <= 1/8` satisfy `rho := e^{2eta} - 1 <= m^2 v^2/(64 Gmax^2)` (for instance `eta = min(1/8, m^2 v^2/(512 Gmax^2))`). Set `eps = eta/(6 M^4 Gmax) > 0` and define
`dmu_eta/dmu_0 = exp(eps sum_{p in P_all} g(U_p)) / E_0 exp(eps sum_{p in P_all} g(U_p))`.
Then:
1. `mu_eta` has strictly positive density w.r.t. product Haar on all links (full support), is gauge invariant, and gives a strictly positive weight `exp(eps g(U_p)) > 0` to **every plaquette in every one of the six planes** (in particular all temporal-spatial plaquettes, isotropically in position and orientation), with `|eps g(U_p)| <= eta/(6 M^4) -> 0`.
2. `E_mu[Var_mu(f_4 | c_b)] >= (5/8) m^2 v^2`.
3. `E'_mu,n'(f_4) <= Gmax^2 b^4 n_0/((b^2-1)^2 L_0)` (using only `||g||_inf^2` in the projection bound).
4. Hence every composite split forces
   `C_A >= [(5/8) m^2 v^2 (b^2-1)^2/(Gmax^2 b^4)] L_0/n_0 -> infinity`.

For Z2 sign (`m=1/2,v=1,Gmax=1,b=2`) the coefficient is `45/512` (`C_A >= (45/512)L_0/n_0`); for SU(2) `Tr_fund` (`m=1/4,v=1,Gmax=2,b=2`) it is `45/8192`. Thus even strictly positive curvature weight on all six plaquette planes everywhere does not avoid the separator mechanism if the coupling strength is allowed to decay with the volume (`eps ~ L_0^-4`, here with total bounded-density perturbation `O(eta)`).

*Proof.* Let `S = sum_{p in P_all} g(U_p)`. Then `|S| <= N_plaq Gmax`, so `|eps S| <= eta`. Therefore `Z = E_0 e^{eps S} in [e^{-eta}, e^{eta}]` and the density ratio `w_eta = e^{eps S}/Z` satisfies `e^{-2eta} <= w_eta <= e^{2eta}`, hence `|w_eta - 1| <= rho`. For `X = f_4`, `|X| <= Gmax`:
- `|E_mu X^2 - E_0 X^2| <= rho Gmax^2` and `|E_mu X - E_0 X| <= rho Gmax`, so `|Var_mu(X) - Var_0(X)| <= 3 rho Gmax^2`; with `Var_0(X) >= m^2 v^2` and `rho Gmax^2 <= m^2v^2/64`, `Var_mu(X) >= (1 - 3/64)m^2v^2 > (3/4)m^2v^2`.
- For any `Y` measurable w.r.t. `c_b` with `|Y| <= 1`, `E_0[f_4 Y] = E_0 f_4 E_0 Y = 0` because `f_4` and `c_b` are independent under `mu_0`. Hence `|E_mu[f_4 Y]| = |E_0[f_4 Y (w_eta - 1)]| <= rho Gmax`, and `|E_mu[f_4]| <= rho Gmax`. Therefore `|Cov_mu(f_4, Y)| <= 2 rho Gmax ||Y||_inf`; taking `Y = sign(E_mu[f_4|c_b] - E_mu f_4)` gives `E_mu|E_mu[f_4|c_b] - E_mu f_4| <= 2 rho Gmax`, and since the difference is bounded by `2Gmax`, `Var_mu(E_mu[f_4|c_b]) <= E_mu[Z^2] <= 4 rho Gmax^2 <= m^2v^2/16`. Then `E_mu Var_mu(f_4|c_b) = Var_mu(f_4) - Var_mu(E_mu[f_4|c_b]) >= (3/4 - 1/16)m^2v^2 = 11/16 m^2v^2 > (5/8)m^2v^2`.
- For `E'`: for each cube `V_x`, `P_x` is the `L^2(mu_eta)` orthogonal conditional expectation; for each hit line `y` (at most `n'^2` lines if the cube meets `t=1`), `||(I-P_x)g(sigma_y)||_{2,mu_eta}^2 <= E_mu g(sigma_y)^2 <= Gmax^2`; non-hit lines cancel. The cube count `n' M^3` yields `E' <= n'^{-4} n'M^3 (n'^2/|S|)^2 Gmax^2 = Gmax^2 b^4 n_0/((b^2-1)^2 L_0)`. qed.

### 3.3 Corollary (exact avoiding property statement)

The separator mechanism above is avoided only if a measure has **volume-uniform, non-degenerate plane-`(1,4)` plaquette curvature coupling on the non-path columns** (those carrying the hidden winding-line holonomies `sigma_y`), quantitatively strong enough to destroy the latent mean-field correlation `Var(f_4) >= m^2v^2` or to make `E'_{n'}(f_4)/E[Var(f_4|c_b)]` bounded below uniformly in `L_0`. Neither (a) full support with arbitrary temporal couplings away from non-path columns (Theorem 3), nor (b) strictly positive isotropic coupling on all six plaquette planes with volume-decaying strength (Theorem 4), nor (c) qualitative non-rank-one transfer, is sufficient. Actual finite-`beta_W` 4D SU(2) Wilson has the same fixed `beta_W > 0` on every one of the 6 `M^4` plaquette planes, including every plane-`(1,4)` plaquette on non-path columns, so it lies outside the counterexample families (Theorems 3-4); however no proof is claimed here that actual Wilson satisfies any quantitative lower bound sufficient for `(H2)_diag`/`(H1)`/`BP_loc`/`E`.

---

## 4. Certified checks (`checks.py` / `checks.log`, 73 PASS / 0 FAIL)

Run from this directory: `python3 checks.py > checks.log 2>&1` (pure Python 3 stdlib, exact `Fraction` arithmetic, deterministic, no file or network I/O; exit 0). Sections:

- **A. SU(2) moments and sharp ceiling (31 checks):** Catalan moments `E[t^{2k}]`; exact polynomial approximations `p_k/M_k` (`M_k=2(2k)!!/(2k+1)!!`), exact rational `v_k` (`v_1=101/256`, `v_2=15709/32768`, `v_3=2250277/4194304`, `v_4=1241751799/2147483648`, `v_5=83896252273/137438953472`), strict increase and `0<v_k<1`; pure SU(2) characters `chi_n` with `Gmax=n+1`, `v=1`, `Lambda=1/(n+1)`, `v/Gmax^2=1/(n+1)^2`; sharp ceiling `(1-b^-2)^2` for `b=2,4,8` (`9/16, 225/256, 3969/4096`); fixed `m=1/2,b=2` normalized ceiling `9/64`; corrected `Tr_fund` boundary `15/16`, sample `m=1/4` `63/64`, illegality of inherited `127/128` (`mGmax=1`).
- **B. Exact finite groups (8 checks):** S3 class sizes and standard/sign characters (`mean=0, v=1, Gmax=1 or 2, <f,f>=1, Lambda=1 or 1/2`); Q8 multiplication/conjugacy, 2D character (`v=1, Gmax=2, Lambda=1/2`), exact 1D sign homomorphism (`Gmax=v=1`); Z2 sign; capacity constants `9/64` at `b=2,m=1/2` (L0=8,n0=2 gives `9/16`), Q8 2D at `m=1/4` gives `9/256`.
- **C. Geometry, variance, skeleton counterexample (20 checks, all exact fractions):** legal triples `n'<M/2, n'^2<|S|, K>=240`; minimal `(2,2,8)` counts; exact variance identity `>= m^2v^2` for multiple `(v,m,|S|)` including SU(2) `v=5/4`; `E' = 4/9` at minimal geometry (both formulas); `C_A >= 9/16, 9/8, 9/4, 9/2, 9` along `L_0=8,16,32,64,128`; skeleton/untouched plaquette counts; full-support density bounds; exact tiny Z2 reweighting toy verifying unchanged non-path marginal, `E[chi|z]=0`, `E[chi^2]=1` under arbitrary skeleton weight.
- **D. Weak isotropic perturbation (14 checks):** for six parameter sets (Z2 sign at `m=1/2,1/4`, S3 standard, Q8 2D, SU(2) `Tr_fund`, SU(2) `g_5`), exact admissibility, `eta0>0`, `rho<=4eta0`, variance/conditional-variance budgets; positive divergent coefficients (`45/512` for Z2 sign `m=1/2,b=2`; `45/8192` for SU(2) `Tr_fund` `m=1/4,b=2`); `N_plaq=6*16^4=393216` at minimal geometry.

No external code or unlicensed material was copied. All prior internal inputs (report/370/492, report/147/150/151) are credited as read-only seeds.

---

## 5. Final labels and open boundary

- **`PROVED` (constrained pure-link layered class / bounded-density reweightings):** Theorem 1 sharp capacity ceiling and SU(2) extremal sequence; Theorem 2 corrected SU(2) `Tr_fund` uniform `BP_loc` guarantee `15/16` (sharp inf, `63/64` at `m=1/4`) and erratum to `127/128`; all exact checks in `checks.py`.
- **`COUNTEREXAMPLE` (constrained class):** Theorem 3 skeleton temporal coupling (full support, temporal coupling in all three temporal planes, arbitrary strength, `C_A->infinity`); Theorem 4 weak isotropic coupling on all six plaquette planes (strictly positive plaquette weight everywhere, `C_A->infinity`).
- **`OPEN`:** actual finite-beta 4D SU(2) Wilson `(H2)`, `(H2)_diag`, `(H1)`, `BP_loc`, `E`, `FVC`, block-spin split, mass gap, Clay; the quantitative volume-uniform plane-`(1,4)` curvature estimate on non-path columns that would exclude the separator mechanism for actual Wilson; sharp global `BP_loc` constant in the sign-character layered model beyond the mode/cube bound; separators outside the non-path latent/real-class-function family.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
