# Bounded-density full-space H2, all-coupling finite-torus actual-Wilson H2, and the exact remaining tower obstruction

## Integrator card

- **Exact claims / labels:**
  1. **`PROVED` - bounded-density H2 lemma.** For any probability measure `mu` on the links of a finite torus with density `rho = d mu / d nu` relative to product Haar `nu` satisfying `0 < m <= rho <= M < infinity`, and any cube side `n'` with every link in `n'^d` cubes (all legal tori), the fine cube form `L' = n'^{-d} sum_x (I - P'_x)` obeys
     `L' >= (m/M)^2 I` on mean-zero `L^2(mu)` (full space, no gauge invariance required). Consequently full-space and gauge-invariant `(H2)` hold with the explicit pair `C_A = C_B = 2 (M/m)^2`.
  2. **`PROVED` - all-coupling fixed-torus actual 4D SU(2) Wilson H2.** On every fixed legal 4D torus `Lambda_M`, `M = 2L`, and every `beta_W >= 0`, the actual Wilson measure satisfies `(H2)` both on the gauge-invariant space `A'` and on full `L^2(mu_beta)` with `C_A = C_B = 2 exp(4 beta_W P) = 2 exp(24 beta_W M^4)`, where `P = 6 M^4` is the number of plaquettes. The exact density ratio is `M/m = exp(2 beta_W P)`, attained by the flat (`+I` plaquettes) and sign-cocycle (`-I` plaquettes) configurations. Constants are explicit but non-uniform in volume and coupling; the sharper small-coupling constants are unaffected.
  3. **`PROVED` - rung-uniform one-step H2 for all intermediate blocked laws.** For the straight dyadic block map `c_{y,mu}(U) = U_{2y,mu} U_{2y+e_mu,mu}`, pushforward preserves product Haar and conditional expectation preserves the density range `[m, M]`. Hence every intermediate blocked law `mu^{(j)}` along any finite dyadic tower on a fixed top torus again has density ratio `<= M/m <= exp(2 beta_W P_0)` at its own scale, and satisfies full-space and gauge-invariant one-step `(H2)` at every rung with the same pair `C_A = C_B = 2 (M/m)^2`, independent of rung, cube side and tower height. This qualifies the inherited statement that no uniform one-step estimate exists for intermediate non-Wilson laws: what remains missing is not a one-step split bound, but uniformity in torus/coupling and summability of the `C_B` excess.
  4. **`OPEN` - exact remaining failing lemma.** Uniform-in-torus/all-beta `(H2)` on `A'` and full space and the diagonal `(H2)_diag` tower remain open. The precise missing input is: uniform `C_A < infinity` and admissible `C_{B,j}` with summable excess `C_{B,j} <= 1 + delta_j`, `sum_j delta_j < infinity` (equivalently bounded dyadic product `prod_{i=j}^k C_{B,i} <= Gamma` uniformly in `k, j`, torus and tuning). The density-ratio route cannot give this: its constants blow up as `exp(24 beta_W M^4)`, and a gauge-invariant positive-density counterexample in the literature forces `max(C_A, C_B) >= (49/64)(bL)^2/n'^2`. A proof must use Wilson-specific plaquette-curvature/cancellation structure.
- **Scope:** exact measure-theoretic/operator algebra, and actual 4D SU(2) Wilson on fixed finite legal tori at every finite coupling. Finite volume only; no uniform all-torus or all-beta constants, no continuum, no mass-gap, no Clay claim. Finite Z2 testbeds certify algebra only and are never promoted to Wilson scope.
- **Constants:** `lambda = (m/M)^2 = exp(-4 beta_W P)`; `C_A = C_B = 2 (M/m)^2 = 2 exp(4 beta_W P) = 2 exp(24 beta_W M^4)`; `P = 6 M^4 = 96 L^4`; `M/m = exp(2 beta_W P) = exp(12 beta_W M^4)`; `beta_W = 0` sharp gauge-invariant pair `C_A' = (n'+1)/(n'+2)`, `C_B' = 3/2` (inherited, verified); corrected single-link trial coefficient `3/(16 n')` replacing `3/(4 n'^4)`; qualifying-incidence count `3 n'^3`, cubes with three qualifying plaquettes `n'`; inherited `W`-floors `6/7` (a `C_B` floor below 1), `5963867/5900463`, `273/269`.
- **Files:** `REPORT.md`, `CLAIM.md`, `checks.py`, `checks.log` (69 PASS / 0 FAIL), `seed_rereplays` logs (59 PASS / 0 FAIL and 105 PASS / 0 FAIL). Pure Python 3 stdlib, exact `Fraction`/integer arithmetic, deterministic.
- **One-line public summary:** A bounded-density spectral-gap lemma proves all-coupling `(H2)` for actual 4D SU(2) Wilson on every fixed finite torus on both gauge-invariant and full spaces, shows every intermediate blocked law admits a rung-uniform one-step split bound, and isolates the exact remaining open core: volume/coupling-uniform `C_A` and summable `C_B` excess along towers.
- **Opening exploited:** the small-coupling finite-torus actual-Wilson H2 theorem and its four-block full-space repair; the corrected single-link coefficient `3/(16 n')`; the inherited one-torus positive-density gauge-invariant split bound (Prop. 115) and positive-density volume-growth witness (Prop. 132(iv)); the campaign statement that all-beta/all-tori `(H2)`, `(H2)_diag` and tower uniformity remain open.
- **Ledger item moved:** actual-Wilson `(H2)_diag` and `(H2)` on gauge-invariant/full space at `beta_W > 0` (Campaign C08-L1): all-coupling finite-torus full-space and gauge-invariant `(H2)` moved from open to `PROVED`; rung-uniform intermediate-law one-step `(H2)` moved to `PROVED`; the open content is narrowed exactly to torus/coupling-uniform `C_A` plus summable `C_B`-excess/bounded dyadic product.

---

## 1. Setting and exact operator form of `(H2)`

Let `Lambda_M = (Z/MZ)^d` be a finite torus of side `M` (a multiple of the dyadic factor; `d = 4` for Wilson), with link set `E`, compact group `G` (`SU(2)` for Wilson), and product Haar `nu = bigotimes_{e in E} dU_e`. Fix a cube side `n'` with `n' <= M`; the fine cube `V_x` based at `x in Lambda_M` is the set of links whose base point lies in `x + [0, n')^d`. Then each cube contains `n'^d` links of each direction and, for every fixed link `e`, exactly `n'^d` translates `x` satisfy `e in V_x`. All legal tori satisfy `n' <= M` (indeed `M = 2L >= 4n + 8 = 2n' + 8`).

For a probability measure `mu` on `G^E`, let `P'_x` be the conditional expectation given the links outside `V_x`, and define
```
L' = n'^{-d} sum_{x in Lambda_M} (I - P'_x) .
```
For real `f in L^2(mu)`, `E'_{n'}(f) = <f, L' f>_mu = n'^{-d} sum_x E_mu Var_mu(f | outside V_x)`. Let `c` be a block map to the coarse torus and `Q = U U^*`, where `U F = F o c` is the isometry from coarse `L^2(mu^c)`, `P = I - Q`, and `T_c = U L_c U^* = U (n^{-d} sum_y (I - Q_y^c)) U^*` with coarse cube side `n = n'/b`. The full-space `(H2)` inequality with constants `(C_A, C_B)` is
```
mu(Var(f | c)) / C_A + E^c_n(E[f | c]) / C_B <= E'_{n'}(f)   for all real f in L^2(mu),
```
equivalently
```
L' >= C_A^{-1} P + C_B^{-1} T_c    on mean-zero L^2(mu).        (1.1)
```
On the gauge-invariant subspace `A'`, the same inequality is the gauge-invariant `(H2)` condition. This is the exact measure-agnostic operator form used in the predecessor operator-obstruction and four-block reports; no approximation, Gaussianity or gauge fixing is introduced here.

Note `0 <= P <= I` and `0 <= T_c <= I` because `P` is an orthogonal projection and `L_c = n^{-d} sum_y (I - Q_y^c)` is an average of orthogonal projections.

---

## 2. Theorem 1 (bounded-density H2 lemma) - `PROVED`

**Theorem 1.** Let `mu` be a probability measure on `G^E` with density `rho = d mu / d nu` relative to product Haar satisfying
```
0 < m <= rho(U) <= M < infinity        for mu-a.e. U,
```
and put `R = M/m`. Then for every cube side `n' <= M` (so each link lies in `n'^d` cubes):
```
<f, L' f>_mu >= R^{-2} ||f||_{L^2(mu)}^2        for every f with mu(f) = 0.   (2.1)
```
Consequently `(H2)` holds in full space `L^2(mu)`, and hence on `A'`, with
```
C_A = C_B = 2 R^2 .                                                        (2.2)
```
The lemma uses neither gauge invariance of `mu` nor gauge invariance of `f`, and holds for any compact group `G` and any dimension `d`.

**Proof.** Write `nu` for product Haar and `P_x` for `nu`-conditional expectation given the links outside `V_x`; let `L'_0 = n'^{-d} sum_x (I - P_x)`. For `f in L^2(mu)`, `F_x = sigma(links outside V_x)`.

*Step 1 (product-Haar ANOVA gap: `L'_0 >= I` on mean-zero `L^2(nu)`).* Under product Haar, decompose `f = sum_{S subset E} f_S` into ANOVA components: `f_S` depends only on links in `S` and has zero conditional mean in each link variable of `S`. For a cube `V_x`, `P_x f_S = f_S` if `S subset E \ V_x` (then `f_S` is outside-measurable), and `P_x f_S = 0` if `S cap V_x != empty` (integrate over one link in `S cap V_x`). Therefore
```
(I - P_x) f_S = 0  if S subset E \ V_x,        (I - P_x) f_S = f_S  if S cap V_x != empty,
```
and, using orthogonality of ANOVA components,
```
<f, L'_0 f>_nu = sum_{S != empty} ( #{x : V_x cap S != empty} / n'^d ) ||f_S||_nu^2 .
```
For every nonempty `S`, choose `e in S`. Every cube containing `e` meets `S`, and exactly `n'^d` cubes contain `e`; hence the coefficient is `>= 1`. Thus
```
<f, L'_0 f>_nu >= sum_{S != empty} ||f_S||_nu^2 = Var_nu(f) .             (2.3)
```
No upper bound on `n'` beyond `n' <= M` is used.

*Step 2 (slice-wise variance comparison).* Fix a cube `x` and write a configuration as `(y, z)` with `y` the exterior links and `z in V_x` the interior links, `nu = nu_y tensor nu_z`. Let `rho_F(y) = E_{nu_z}[rho(y, .)] in [m, M]`. Then `d mu = rho_F(y) d nu_y(y) d mu_y(z)` where the conditional law `mu_y` on the interior has density `rho(y,z)/rho_F(y)` with respect to `nu_z`, and this density lies in `[m/M, M/m] = [R^{-1}, R]`. For two probability measures `alpha >= c beta` on the same space and any real `g in L^2(alpha)`, writing `alpha = c beta + (1-c) gamma` with `gamma` a probability gives
```
Var_alpha(g) = c Var_beta(g) + (1-c) Var_gamma(g) + c(1-c)(E_beta g - E_gamma g)^2 >= c Var_beta(g).
```
Applying this with `alpha = mu_y`, `beta = nu_z`, `c = R^{-1}` gives, for each `y`,
```
Var_{mu_y}(f) >= R^{-1} Var_{nu_z}(f).
```
Using the exact identity `E_mu[Var_mu(f | F_x)] = int rho_F(y) Var_{mu_y}(f) d nu_y(y)` and `rho_F >= m`,
```
E_mu Var_mu(f | F_x)
  >= R^{-1} int rho_F(y) Var_{nu_z}(f) d nu_y(y)
  >= (m/R) E_nu Var_nu(f | F_x) .                                         (2.4)
```
Averaging over `x` with weight `n'^{-d}` and using (2.3):
```
<f, L' f>_mu >= (m/R) <f, L'_0 f>_nu >= (m/R) Var_nu(f).                  (2.5)
```

*Step 3 (from Haar variance to `L^2(mu)` norm).* Suppose `E_mu[f] = 0`, and set `c = E_nu[f]`. Since `mu <= M nu`, for any `g`,
`E_mu[g^2] <= M E_nu[g^2]`, i.e. `E_nu[g^2] >= M^{-1} E_mu[g^2]`. With `g = f - c`,
```
Var_nu(f) = E_nu[(f-c)^2] >= M^{-1} E_mu[(f-c)^2]
          = M^{-1} ( E_mu[f^2] + c^2 ) >= M^{-1} E_mu[f^2] ,
```
because `E_mu[f] = 0` makes the cross term vanish. Substituting into (2.5) yields
```
<f, L' f>_mu >= (m/R)(1/M) E_mu[f^2] = (m/(R M)) E_mu[f^2] = (m/M)^2 ||f||_mu^2 = R^{-2} ||f||_mu^2 ,
```
since `R = M/m`. This proves (2.1).

*Step 4 (H2).* By (2.1) and `0 <= P, T_c <= I`, on mean-zero `L^2(mu)`,
```
L' >= R^{-2} I >= (R^{-2}/2)(P + T_c) = C_A^{-1} P + C_B^{-1} T_c
```
with `C_A = C_B = 2 R^2`. Restricting to `A'` gives gauge-invariant `(H2)`. ∎

**Remarks.** (i) The factor `R^{-2}` is not claimed optimal; for correlated finite testbeds `L' >= I` already fails while (2.1) is exact-certified (checks §B). (ii) The proof is independent of the group and of the dimension; `d` enters only through `n'^d` cubes per link.

---

## 3. Theorem 2 (all-coupling fixed-torus actual Wilson H2) - `PROVED`

Use the standard 4D SU(2) Wilson measure on `Lambda_M`, `M = 2L`, with `dU` normalized Haar on `SU(2)` links:
```
d mu_beta(U) = Z(beta)^{-1} exp( (beta_W/2) sum_p tr U_p ) dU ,    beta_W >= 0,
```
where `tr U_p in [-2, 2]` is real for `U_p in SU(2)` and `p` ranges over the `P = 6 M^4` unoriented plaquettes (six coordinate planes times `M^4` base points). Let `n' <= M` be any legal cube side.

**Theorem 2.** For every fixed legal 4D torus `Lambda_M`, every `beta_W >= 0`, and every legal cube side `n' <= M`, the actual Wilson measure satisfies full-space `(H2)` and gauge-invariant `(H2)` with
```
C_A = C_B = 2 exp(4 beta_W P) = 2 exp(24 beta_W M^4) ,    P = 6 M^4 .       (3.1)
```
**Proof.** The normalized density `rho_beta(U) = Z^{-1} exp(S(U))` with `S(U) = (beta_W/2) sum_p tr U_p` is continuous and strictly positive on the compact space `SU(2)^E`. Its exact log-oscillation is
```
log(M/m) = max S - min S .
```
For each plaquette `p`, `tr U_p in [-2, 2]`, so `max S - min S <= (beta_W/2) * P * (2 - (-2)) = 2 beta_W P`. Both endpoints are attained:
- the flat configuration `U_e = I` for all links has `U_p = I`, `tr U_p = 2`, hence `S = +beta_W P`;
- for even `M`, the sign cocycle `U_{(x,mu)} = (-1)^{sum_{nu<mu} x_nu} I` is a well-defined periodic link configuration on `Lambda_M` (shifting `x_nu` by `M` even does not change the sign), and every plaquette in every coordinate plane `(alpha < beta)` has product `-I`: the mod-2 exponent of the four link signs is `1`. Hence `tr U_p = -2`, `S = -beta_W P`.

Therefore `M/m = exp(2 beta_W P)` exactly. Theorem 1 with `R = exp(2 beta_W P)` gives
`L' >= exp(-4 beta_W P) I` on mean-zero `L^2(mu_beta)` and feasible `C_A = C_B = 2 exp(4 beta_W P) = 2 exp(24 beta_W M^4)` on both spaces. ∎

**Remarks.**
1. At `beta_W = 0`, (3.1) gives `C_A = C_B = 2`; the sharper product-Haar gauge-invariant pair `C_A' = (n'+1)/(n'+2) < 1`, `C_B' = 3/2` of the inherited small-coupling theorem is of course retained where applicable. The present theorem is a global existence/quantitative finiteness statement, not a sharp-frontier theorem.
2. The constants in (3.1) are doubly exponential in the torus volume (`M^4`) and exponential in `beta_W`; they are not uniform in torus, cube size or coupling. The theorem nevertheless settles the literal all-coupling fixed-torus `(H2)` question on both gauge-invariant and full spaces, and it requires no four-block/W-Schur analysis because (2.1) is a full-`L^2` spectral gap.
3. The exact density ratio `exp(2 beta_W P)` is attained by configurations in the support, so no smaller global density-ratio input can be used in Theorem 1.

**Relation to the inherited one-torus Prop. 115 bound.** The inherited positive-density bound for gauge-invariant measures on one torus gives (in its recorded notation `q = (bn/n')^4 = 1` for dyadic blocks, `B = (L/n)^4`, `v = (M_h - 1)(1 - m_h)`)
```
C_A^{115} = 2 M_h / m_h ,      C_B^{115} = (1 + 2 B v) / m_h ,
```
with gauge-invariant functional scope and a volume factor `B`. The present theorem is distinct in three ways: it gives a full-space bound, it has no `(L/n)^4` factor in `C_B`, and its constants are rung-uniform (Theorem 3). It does not dominate Prop. 115 uniformly: for the sample `m_h = 1/2, M_h = 2, B = (8/2)^4 = 256` one gets `C_A^{115} = 8`, `C_B^{115} = 514`, versus the present pair `32, 32` (checks §E). The two bounds are complementary; both are credited.

---

## 4. Theorem 3 (pushforward density ratio and rung-uniform intermediate-law H2) - `PROVED`

Let `c : G^{E'} -> G^E` be the straight dyadic block map between `Lambda_{2N}` and `Lambda_N`:
```
c_{y,mu}(U) = U_{2y,mu} U_{2y+e_mu,mu},     y in Lambda_N , mu = 0,...,d-1 .
```
The pairs `{2y, 2y+e_mu}` indexed by `(y,mu)` are disjoint, and each coarse link is the SU(2) (or compact-group) product of one independent pair of fine links.

**Lemma 3.1.** `c_* nu_fine = nu_coarse`; and if `mu` has density `rho` with `0 < m <= rho <= M < infinity` relative to Haar on the fine lattice, then `c_* mu` has density `rho^c(V) = E_{nu_fine}[rho | c = V]` relative to Haar on the coarse lattice, with `m <= rho^c <= M`; in particular its density ratio is at most `R = M/m`.

*Proof.* For each pair `(a,b)` independent Haar, the product `ab` is Haar (fixing `a`, `b -> ab` preserves Haar; averaging over `a`), and the pairs are disjoint, while unused fine links integrate to 1; hence `c_* nu = nu`. For measurable `g(V)`,
`E_{c_*mu}[g] = E_{nu}[rho(U) g(c(U))] = E_{nu_coarse}[ E_nu[rho | c](V) g(V) ]`,
so the density is the conditional expectation, whose bounds lie between `min rho` and `max rho` (the conditional expectation of a constant-a.e. bounded function stays in the same interval and has mean 1). ∎

**Theorem 3.** Fix a finite legal top torus `Lambda_{M_0}`, `beta_W >= 0`, and the actual Wilson law `mu^{(0)} = mu_beta`. Let `mu^{(j)}` be the law of the block variables after `j` straight dyadic block-spin steps (`j = 0, 1, ..., k`), on its own torus `Lambda_{M_0/2^j}`. Then for every `j` and every legal cube side at that level:
```
m <= d mu^{(j)} / d nu_j <= M < infinity ,
```
where `m, M` are the density bounds of the top Wilson law; hence every `mu^{(j)}` satisfies full-space and gauge-invariant one-step `(H2)` with the same pair
```
C_A = C_B = 2 (M/m)^2 = 2 exp(4 beta_W P_0) ,    P_0 = 6 M_0^4 ,
```
independent of `j`, of the cube side, and of the tower height `k`. In particular, for each `j <= k`,
```
C_{A,j} <= 2 exp(4 beta_W P_0) ,      prod_{i=j}^k C_{B,i} <= ( 2 exp(4 beta_W P_0) )^k < infinity .
```
**Proof.** The top density satisfies `m <= rho_beta <= M` with `M/m = exp(2 beta_W P_0)` by Theorem 2. Apply Lemma 3.1 once: `mu^{(1)}` has density `rho^{(1)} = E_nu[rho_beta | c] in [m,M]` relative to Haar on `Lambda_{M_0/2}`. By induction, applying Lemma 3.1 at each step preserves the interval `[m,M]`; the conditional expectation of a function in `[m,M]` remains in `[m,M]`. Theorem 1 applied to each level `mu^{(j)}` (whose density ratio is `<= M/m` and whose legal cube side has every link in `n'^d` cubes) gives the stated pair at every rung. ∎

**Qualification of the inherited failing-lemma statement.** The predecessor small-coupling report described intermediate non-Wilson block laws as laws for which "no proof or uniform estimate exists". The literal statement is too strong: every intermediate law of an actual Wilson tower on a fixed top torus is comparable to product Haar with ratio `<= exp(2 beta_W P_0)`, and Theorem 3 supplies a rung-uniform one-step split estimate with a fixed finite pair. What is genuinely missing-and what the open ledger item requires-is a **scale- and torus-uniform** estimate with `C_A` bounded uniformly and `C_B` excess summable (or dyadic product bounded uniformly in tower height), plus the sharp `C_A'<1, C_B'=3/2`-type constants at a controlled beta range. The literal wording "only finite-torus small-beta proved" in one inherited red-team scope check is superseded by Theorems 2-3 (and, for the gauge-invariant functional on one torus, already by Prop. 115); the torus-uniform reading remains open.

---

## 5. The exact remaining failing lemma for C08-L1 - `OPEN`

The proven results leave the following exact open core.

**Open target (U, uniform all-tori/all-beta `(H2)`).** Produce `C_A < infinity`, `C_B < infinity`, independent of torus `L`, cube side `n'`, and coupling `beta_W` over the required torus family and tuning, such that for the actual Wilson measure `mu_{k,L}` and every legal cube side,
```
L' >= C_A^{-1} P + C_B^{-1} T_c    on mean-zero L^2(mu_{k,L}) .
```

**Open target (D, diagonal `(H2)_diag`).** Produce `C_A < infinity` and `Gamma < infinity`, uniform over the tower levels `j <= k`, tori and tunings, together with admissible `C_{A,j} <= C_A` and `C_{B,j}` such that
```
S(n_j, n_{j-1}; C_{A,j}, C_{B,j}) holds for mu^{(j)},
C_{A,j} <= C_A ,       prod_{i=j}^k C_{B,i} <= Gamma       for all j <= k .
```
Equivalently (up to standard monotonicity), one needs `C_{B,j} <= 1 + delta_j` with `sum_j delta_j < infinity` (natural scale `delta_j = O(n_{j-1}^{-1})`), uniformly in the tower and torus.

**Precise failing lemma (`OPEN`).** For the actual 4D SU(2) Wilson dyadic tower there is no proof of the following single quantitative statement:

> There exist constants `C_A < infinity`, `K < infinity` (independent of `k, L, j` and the tuning) and admissible `C_{A,j} <= C_A` such that at every intermediate law `mu^{(j)}` and every rung, `C_{B,j} <= 1 + K / n_{j-1}` (or `1 + delta_j` with `sum_j delta_j <= K`), with `C_{A,j}` bounded uniformly.

**Why the present agnostic tools cannot close it.**
1. Theorem 1-3 give feasible pairs `(2 R^2, 2 R^2)` with `R = exp(2 beta_W P_0) = exp(12 beta_W M_0^4)`. Along any growing-torus family or any tuning `beta_k -> infinity`, `R_k -> infinity` and `2 R_k^2 -> infinity`; the resulting product `(2 R_k^2)^k` diverges and the `C_B` excess is not summable (`C_B - 1 >= 2 R^2 - 1 -> infinity`).
2. By the inherited Prop. 132(iv) positive-density witness, a gauge-invariant probability measure with positive density can force `max(C_A, C_B) >= (49/64)(bL)^2/n'^2`, growing with volume as `L^2/n'^2`. Thus no argument using only "positive density" or "density ratio finite" can yield volume-uniform split constants, regardless of how sharp the density-ratio calculation is.
3. The quantitative input that is actually missing is Wilson-specific and scale-uniform: control of the exterior-information/off-diagonal leakage responsible for `C_B - 1` across dyadic scales (plaquette-curvature pinning of hidden/wrapping modes, or an equivalent Schur/Gram/SDPI estimate with summable loss). Neither the product-Haar ANOVA gap (which is exact but blind to `beta_W`), nor the bounded-density bounds (which blow up with volume and coupling), nor the constrained pure-link separators supplies it.

This is a strict sharpening of the previously recorded failing lemma: the intermediate-law one-step split inequality itself is now proved with a rung-uniform finite constant pair (Theorem 3), so the exact unfilled leaf is the quantitative summability/uniformity statement above.

---

## 6. Exact checks, inherited-claim audit, and scope

`python3 checks.py > checks.log` (pure Python 3 stdlib, exact `Fraction`/integer arithmetic, deterministic; exit 0) reports **69 PASS / 0 FAIL**. Sections:

- **A (product-Haar ANOVA gap):** exact cube-incidence counts: 1D `n'=2,3,4` every link in `n'` cubes and exhaustive minimum ANOVA coefficient `1` over all nonempty link subsets (`M=8,8,12`); 4D counts `n'^4` cubes per link for `(M,n')=(8,2),(8,4),(16,4)`; 2D counts `n'^2`.
- **B (bounded-density lemma, exact rational PSD):** builds `L'`, projects to mean-zero in a rational basis, and runs an exact congruent-pivot PSD decision on `L' - (m/M)^2 I` for four 4-bit cycle testbeds (`n'=2`): uniform (exact `L' >= I`, ANOVA gap), product-biased (`L' >= I`), and correlated ring Ising densities at `J=1/2` (weights ratio `81`, `lambda=1/6561`) and `J=9/10` (ratio `130321`, `lambda=1/16983563041`). In both correlated cases `L' >= I` is false while the `(m/M)^2` bound is exact-certified, a negative control showing the density loss is real.
- **C (pushforward density ratio tower):** exact 8-bit -> 4-bit -> 2-bit Z2 ring tower (`J=1/2`): `c_*` maps uniform Haar to uniform Haar (coarse weight 16 each), density ratios are `6561 -> 81 -> 25/9` (non-increasing), and the pushed-forward 4-bit law satisfies the exact rational `(m/M)^2` bound.
- **D (Wilson action range):** 4D torus `M=2`: `P=96=6M^4`; sign-cocycle configuration has all `96/96` plaquettes `-I` (flat config all `+I`), establishing exact oscillation `2 beta_W P`; exact expressions `log R = 2 beta P`, `log(2R^2) = log 2 + 4 beta P`; legal `M=16`: `P = 393216`, at `beta_W=1/2`, `C = 2 exp(786432)`.
- **E (inherited constants):** `3/(16 n')` vs `3/(4 n'^4)`, ratios `n'^3/4 = 2, 27/4, 16, 54, 128` at `n'=2,3,4,6,8`; crossing incidence `3 n'^3` and number of cubes with three qualifying plaquettes `n'` (enumeration `n'=2,3,4`); `beta_W=0` gaps at `n'=4,6,8`; Prop. 115 sample `(C_A,C_B)=(8,514)` vs new `(32,32)`; `W`-floors `6/7`, `5963867/5900463`, `273/269`.
- **F (negative controls):** exact PSD checker rejects indefinite `[[1,2],[2,1]]` and zero-diagonal indefinite `[[0,1],[1,0]]`, accepts rank-one PSD and `diag(2,0)`.

**Inherited-seed replay:** running the deposited predecessor check scripts read-only gives `59 PASS / 0 FAIL` (small-coupling actual-Wilson H2 / four-block / Z2 `W`-floor script) and `105 PASS / 0 FAIL` (single-link coefficient `3/(16n')` / erratum audit script). These confirm the inherited constants used above; no seed script is modified.

**Inherited-claim audit (conclusions).**
1. *Four-block criterion:* retained as valid finite-dimensional algebra; not needed for Theorem 1-3 because the full-space spectral gap bypasses the `W/K_g` block decomposition. The present feasible pair `2R^2 > 1` is consistent with the small-beta strict separation `C_A^{min,full} > 1 > C_A^{min,gi}` (a feasible pair need not attain the frontier).
2. *Single-link coefficient:* the displayed `3/(4 n'^4)` is not used; the corrected `3/(16 n')` and its incidence count `3 n'^3` are independently reproduced and adopted. `3/(16n') > 3/(4n'^4)` for all legal `n' >= 2`.
3. *Scope wording:* the literal statements "no uniform estimate exists for intermediate non-Wilson laws" and "only finite-torus small-beta proved" are superseded as explained after Theorem 3 (gauge-invariant one-torus all-beta is already in Prop. 115; full-space one-torus all-beta and rung-uniform one-step split are Theorems 2-3). No mathematical contradiction with the inherited small-coupling theorems; their torus-uniform open target remains exactly the `(U)/(D)` leaf above.
4. *`W`-floors:* `6/7` is a lower floor on `C_B` below `1`, not a `>1` full-space obstruction; the `>1` floor statements are those with exact values `5963867/5900463` and `273/269` (positive-beta 2D Z2 toy).

**Scope ceiling.** Theorems 1-3 are genuine statements about the actual 4D SU(2) Wilson measure, but on each fixed finite torus with volume- and coupling-dependent constants. They do not prove torus-uniform or tuning-uniform `(H2)`, do not prove `(H2)_diag`, and give no continuum, mass-gap or Clay claim. The finite Z2 computations in checks §A-C certify the algebra/constants only and are not Wilson theorems.

---

## 7. Labels, credits, reproducibility

- **`PROVED`:** Theorem 1 bounded-density full-space H2 lemma; Theorem 2 all-coupling fixed-torus actual-Wilson H2 on `A'` and full `L^2`; Lemma 3.1 and Theorem 3 pushforward density-ratio invariance and rung-uniform one-step intermediate-law H2; exact incidence/combinatorial identities in checks §A, §D, §E.
- **`OPEN`:** torus- and coupling-uniform `(H2)` on `A'` and full space; diagonal `(H2)_diag` with bounded dyadic product; the quantitative failing lemma of §5; actual-Wilson `(H1)`, `BP_loc`, `(X_avg)/(BL)`, UV-wing, E/FVC, mass gap.
- **No counterexample to actual-Wilson H2 is claimed or constructed.** The finite-density negative controls (§B) and the positive-density volume-growth witness (Prop. 132(iv)) delimit what the bounded-density method can prove.
- **Credits (internal predecessors; read-only):** the four-block full-space H2 criterion and small-beta finite-torus actual-Wilson H2 theorem (`3/(16n')` corrected coefficient); the single-link erratum audit; the exact product-Haar ANOVA counts and `W`-floor values; the operator-obstruction report (measure-agnostic commutator/conditional-covariance identities and exact operator form); the inherited Prop. 115 one-torus positive-density bound and Prop. 132(iv) volume-growth witness as recorded in `H1_PROBE.md` and `CUBE_AUDIT.md`; the H2/H1 campaign ledgers and partition-function context. All external literature is cited only as context in those records; no external files, code or unlicensed material are copied here.
- **Reproduce:** `python3 checks.py > checks.log` (exit 0, 69 PASS / 0 FAIL); seed replays are read-only runs of deposited predecessor scripts logged in this directory. No non-stdlib dependency, deterministic, exact rational/integer arithmetic.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
