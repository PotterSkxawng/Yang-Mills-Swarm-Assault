# Nonabelian layered separators for real class functions and SU(2) classes: corrected latent-posterior phase rule, Peter-Weyl BP_loc rate, and the actual-Wilson avoiding property

## Integrator card

- **Exact claims and labels.**
  1. `PROVED` (constrained pure-link layered class; arbitrary compact group G including SU(2); real central mean-zero g; 0 < m ||g||_inf < 1): exact cube conditional density with latent-parity factor kappa_|T|(delta_t), and fine-scale local Poincare inequality `BP_loc(n', varpi)` with
     `varpi = 1 - m^2 beta_{n'}(g)^2`, where `beta_n(g) = max_rho |c_rho| / d_rho^{(n+1)/2}` is the exact n'-link Peter-Weyl response norm (c_rho = Haar Fourier coefficient of g, d_rho = irreducible dimension).
  2. `PROVED` SU(2) class corollary: for every real central g on SU(2) with mean 0 and variance v, `beta_{n'}(g)^2 <= v / 2^{n'+1}`, hence `BP_loc(n', 1 - m^2 v / 2^{n'+1})`; for g = Tr_fund and n' >= 4 this is at least `1 - m^2/32` (127/128 at m = 1/2, n' = 4).
  3. `COUNTEREXAMPLE` to the inherited phase-selection Lemma 2.3 (odd matched-line terms and the `m^4` projection-norm coefficient), not to the `BP_loc` inequality itself: exact 3-line shell at m = 1/2, n' = 2 gives `||P_x phi||^2 = 1/10 > m^4 = 1/16`; every legal geometry has `K_t = M^2 - n'^2 >= 240` non-hit lines in a cube slice (and 176 in the non-path model), where `E[delta_t^2] > 0.999999` and the projection norm approaches `m^2`. The true per-cube ceiling `m^2 beta_{n'}(g)^2` is sharp as `K_t -> infinity`.
  4. `PROVED` / `COUNTEREXAMPLE` in the constrained pure-link class: general real-class-function forward separator (nonabelian finite groups and SU(2)-valued links): `Var(f_4) >= m^2 v^2`, `E'_{n'}(f_4) <= v b^4 n_0 / ((b^2-1)^2 L_0)`, so every split forces
     `C_A >= [m^2 v (b^2-1)^2 / b^4] L_0 / n_0` (9/64 L_0/n_0 at b = 2, m = 1/2, v = 1), diverging along `L_0 -> infinity`; `(H2)_diag` fails while E, FVC, coarse (H1), reflection positivity, rank-one transfer, and `BP_loc(n', 1 - m^2 beta_{n'}^2)` hold.
  5. `PROVED` qualitative scope statement: the actual finite-beta 4D SU(2) Wilson measure is avoided by the separators through its finite-beta isotropic temporal-spatial plaquette curvature coupling (full 4D Gibbs locality, non-rank-one transfer, no decoupled wrapping-line holonomy). Actual-Wilson E, FVC, (H1), (H2)_diag, BP_loc, block-spin split, mass gap remain `OPEN`.
- **Scope / labels.** All new theorems are exact results in constrained pure-link layered measures or finite/compact operator algebra. None is an actual finite-beta 4D SU(2) Wilson theorem, continuum construction, or mass-gap claim.
- **Constants.** `beta_n(g) = max_rho |c_rho| / d_rho^{(n+1)/2}`; `varpi = 1 - m^2 beta_{n'}(g)^2`; SU(2) universal `beta_{n'}^2 <= v / 2^{n'+1}`; shell witness `1/10 > 1/16`; legal `K_t >= 240`; forward separator coefficient `(b^2-1)^2/b^4` (`9/16, 225/256, 3969/4096` at b = 2, 4, 8); SU(2) Tr_fund rate 127/128 at m = 1/2, n' = 4.
- **Files.** `REPORT.md` (this report), `checks.py` (pure Python 3 stdlib, exact Fractions), `checks.log` (95 PASS / 0 FAIL, exit 0).
- **One-line public summary.** Exact latent-posterior phase rule and Peter-Weyl BP_loc rate for layered nonabelian separators with arbitrary real class functions and SU(2) classes, correcting the inherited m^4 phase coefficient, plus the general forward separator and the finite-beta plaquette property that excludes actual Wilson.
- **Opening exploited.** Prior full-support layered phase-selection proof of `BP_loc(n', 1 - m^4)` for 1D sign characters, and its explicit open item to extend the phase lemma to arbitrary real class functions (Q8, 2T, A4, A5, SU(2) classes) via convolution-operator norms and determine the sharp constant; plus the finite-group layered forward separator theorem and deterministic common-mode separator.
- **Ledger item moved.** Campaign ledger item C08-L3 (nonabelian layered separators: extend to real class functions/SU(2) classes and state what actual-Wilson property avoids them), with secondary impact on C08-L2 (BP_loc margins) and C08-L7 (capacity constants and separator counterexamples).

---

## 0. Verdict at a glance

1. The inherited phase-selection rule for the full-support latent-tau layered measure drops the parity-constrained sum over non-hit lines. Conditioning on exterior links reveals the latent sign `tau_t` through the `K_t = M^2 - n'^2` non-hit lines in each time slice. The exact conditional density therefore contains odd matched-line subsets with coefficient `m^{|T|} delta_t`, where `delta_t = (Z_+ - Z_-)/(Z_+ + Z_-)` is the exterior posterior bias.
2. The exact n'-link convolution response of a real class function `g` has singular value `beta_rho = |c_rho| / d_rho^{(n+1)/2}` on each irreducible component, not the single-link value `|c_rho|/d_rho`. Combining this with `|kappa_even| = 1`, `|kappa_odd| <= 1` gives the certified rate `1 - m^2 beta_{n'}(g)^2` for every compact group, every real central mean-zero g, and both latent versions (all direction-1 lines, or non-path lines only).
3. The inherited `m^4` coefficient is genuinely realized only in the degenerate two-line toy with one non-hit line (`K_t = 1`). With `K_t = 2` it already fails: at m = 1/2 the exact projection norm of the full-segment mode is 1/10, not 1/16. Every legal torus has `K_t >= 240`. The repaired per-cube ceiling `m^2 beta_{n'}^2` is sharp as `K_t -> infinity`.
4. For SU(2) classes the absence of nontrivial 1D characters makes the rate strong: `beta_{n'}^2 <= v / 2^{n'+1}`, giving 127/128 for `g = Tr_fund` at m = 1/2, n' = 4. For sign characters (d = 1) the certified rate is `1 - m^2` (3/4 at m = 1/2), weaker than the inherited `1 - m^4` claim but rigorously valid without the flawed phase lemma.
5. The same latent construction, with latent data only on non-path direction-1 lines, gives a full-support nonabelian forward separator for every real class function g (including SU(2)-valued links): `Var(f_4) >= m^2 v^2` and `E'_{n'}(f_4) <= v b^4 n_0/((b^2-1)^2 L_0)`, forcing `C_A >= [(b^2-1)^2/b^4] m^2 v L_0/n_0 -> infinity`. This simultaneously preserves E/FVC/(H1)/RP/BP_loc and refutes `(H2)_diag` in the constrained pure-link layered class.
6. The actual-Wilson property that avoids all these separators is finite-beta isotropic local plaquette coupling: every temporal-spatial and spatial-spatial plaquette carries `exp(beta_W Re tr U_p)` with beta_W > 0, coupling consecutive time slices and neighboring winding lines. The separators have no temporal plaquettes, independent time layers, rank-one transfer, and free wrapping-line holonomy labels. Actual-Wilson targets remain OPEN.

---

## 1. Setting, exact posterior-parity rule, and proof

### 1.1 Full-support latent-tau layered measures

Let G be a compact group (finite or SU(2) with Haar probability dU), and let `g: G -> R` be a continuous class function (central: `g(h U h^{-1}) = g(U)`) with Haar mean zero, variance `v = int g^2 dU > 0`, and `G_max = ||g||_inf > 0`. Fix `0 < m < 1/G_max`, so `1 + m g(h) >= 1 - m G_max > 0` and `1 - m g(h) > 0` for all h.

Geometry: `b = 2^k >= 2`, `n_0 >= 2`, even `L_0 >= 2 n_0 + 4`, `M = b L_0`, `n' = b n_0`. On the 4D torus `Lambda_M^4`, for each time slice t and transverse position `y in (Z_M)^2`, let `ell_{y,t}` be the direction-1 line of M links. Two versions are used below:

- **All-lines version** (for the conditional-density and BP_loc theorem): latent labels on every line `ell_{y,t}`.
- **Non-path version** (for the forward separator): `S = {y in (Z_M)^2 : (y_2, y_3) not in (b Z_{L_0})^2}`, `|S| = M^2 - L_0^2 = (b^2 - 1) L_0^2`; latent labels only on non-path lines `ell_y` with `y in S`; path lines and other links are i.i.d. Haar. In both versions the analysis of a cube is identical with `K_t = M^2 - n'^2` or `K_t = |S| - n'^2` non-hit latent lines.

Construction per time slice t:
1. Draw `tau_t in {+1, -1}` uniformly.
2. Conditional on `tau_t`, for each latent line y independently draw `sigma_{y,t} in G` with density `q_{tau_t}(h) = (1 + tau_t m g(h)) dHaar(h)` relative to Haar (positive by `m G_max < 1`).
3. Conditional on `(sigma_{y,t})`, on each latent line draw its M links i.i.d. Haar subject to the ordered product being `sigma_{y,t}`. All other spatial links, all path links in the non-path version, and all temporal links are i.i.d. Haar independent. There are no temporal plaquette weights; time slices are independent copies.

Properties (`PROVED` in the constrained pure-link layered class):
- Gauge invariance: `g` is central, so the `sigma` density is conjugation invariant, and the conditional line-fiber law is gauge covariant; Haar is invariant.
- Strictly positive density relative to product Haar, bounded by `(1 - m G_max)^{N_P} <= dmu/dHaar <= (1 + m G_max)^{N_P}` with `N_P` the number of latent lines per slice (positive constants; at G_max = 1, m = 1/2: `2^{-N_P} <= rho <= (3/2)^{N_P}`).
- Every contractible box B of side `<= M/2` meets every latent line in a proper subset of its M links; on a proper subset the link marginal is product Haar (conditional on the full product, any proper subset product is uniform Haar independent of the full product and of tau). Hence `mu` restricted to B is product Haar. This is the only marginal fact needed for the basis orthogonality below.
- Coarse block map `c_b` on the torus uses only path lines and temporal links, which are i.i.d. Haar in the non-path version; block paths are disjoint, so `(c_b)_* mu` is product Haar. Thus coarse `(H1)` `BP(n_0, 1)` holds, time transfer is rank one, reflection positivity holds, and `E/FVC` hold exactly (`theta_i = 0`, `D = 0`).

### 1.2 Exact cube conditional density (Theorem 1)

**Theorem 1 (`PROVED`).** Fix a cube `V_x` of side `n'` on `Lambda_M^4`, one time slice t meeting it. Let `H_t` be the set of `n'^2` latent lines meeting `V_x` (or `|H_t| <= n'^2` in the non-path version) and `K_t` the latent lines not meeting `V_x`. For a hit line `ell in H_t`, write `sigma_ell = P_ell D_ell`, with `P_ell` the ordered product of the `n'` links inside `V_x` and `D_ell` the ordered product of the `M - n'` exterior links. Define `Z_{t,+} = prod_{ell in K_t}(1 + m g(sigma_ell))`, `Z_{t,-} = prod_{ell in K_t}(1 - m g(sigma_ell))`, and
`delta_t = (Z_{t,+} - Z_{t,-}) / (Z_{t,+} + Z_{t,-}) in [-1, 1]`.
Then, conditional on all links outside `V_x`, the density of the interior direction-1 links relative to product Haar factorizes over time slices as `prod_t L_t`, with
`L_t = sum_{T subset H_t} m^{|T|} kappa_|T|(delta_t) prod_{ell in T} g(P_ell D_ell)`,
where `kappa_k(delta) = 1` for even k and `kappa_k(delta) = delta` for odd k. All other interior links are free Haar.

**Proof.** In one time slice, the density of all latent line labels relative to product Haar on the lines is
`rho = (1/2)[ prod_{H_t}(1 + m g(P_l D_l)) prod_{K_t}(1 + m g(sigma_k)) + prod_{H_t}(1 - m g(P_l D_l)) prod_{K_t}(1 - m g(sigma_k)) ]`.
The second symmetric term is understood as the tau = -1 product. Integrating over the interior links: each `P_l` is a product of `n'` independent Haar links, hence Haar uniform on G; since `int g(P D) dP = int g dHaar = 0`, integrating the first product over interior gives `Z_{t,+}`, the second gives `Z_{t,-}`. Therefore the normalizing factor is `(Z_{t,+} + Z_{t,-})/2` and
`L_t = [Z_{t,+} prod_{H_t}(1 + m g_l) + Z_{t,-} prod_{H_t}(1 - m g_l)] / (Z_{t,+} + Z_{t,-})`.
Expanding both products over `T subset H_t` and collecting the coefficient of `prod_{ell in T} g_l` gives `m^{|T|} (Z_{t,+} + (-1)^{|T|} Z_{t,-})/(Z_{t,+} + Z_{t,-})`, which equals `m^{|T|}` for even `|T|` and `m^{|T|} delta_t` for odd `|T|`. qed.

**Audit remark (repair of inherited Lemma 2.3).** The inherited proof treated `rho` as a sum over even subsets of all lines and then asserted that lines outside `H_t` contribute only to an exterior normalization common to all exterior factors. That is false: fixing `T = S cap H_t` restricts the parity of `S cap K_t` to match `|T|`, producing the odd-parity sum `(Z_{t,+} - Z_{t,-})/2`, not the even sum `(Z_{t,+} + Z_{t,-})/2`. This is exactly the factor `delta_t`.

**Exact shell witness (`COUNTEREXAMPLE` to inherited Lemma 2.3).** Take `G = Z_2`, `g = chi` the sign character, one hit line with `n'` inside links and `M - n'` outside links, and `K` non-hit full lines in the same time slice, at `m = 1/2`. For the chain mode `phi(P) = chi(P) = prod_{inside} chi(U_e)`, Theorem 1 gives `P_x phi = m delta_t chi(D)`. Enumerating all parity configurations exactly (`checks.py` Section A):
- `K = 1`: `E[delta_t^2] = m^2 = 1/4` and `||P_x phi||^2 = m^4 = 1/16`. This is the inherited two-line toy;
- `K = 2`: `E[delta_t^2] = 2/5` and `||P_x phi||^2 = m^2 (2/5) = 1/10 > 1/16 = m^4`;
- `K = 3`: `||P_x phi||^2 = 29/224 > 1/10`;
- proper-subset modes on the hit line have `P_x phi = 0`.

In the all-lines model a legal cube has `K_t = M^2 - n'^2 >= 16^2 - 4^2 = 240` non-hit lines; in the non-path model `K_t = |S| - n'^2 >= 192 - 16 = 176`. At `m = 1/2`, `E[delta_t^2] > 0.999999` for `K = 240`. Thus the inherited `m^4` projection-norm bound fails in every legal geometry. This refutes the inherited phase rule and its `m^4` coefficient; it does not by itself refute the `BP_loc` inequality at rate `1 - m^4`, which could in principle be recovered from the geometric `#hooks > n'^4` redundancy. The certified rate proved next is `1 - m^2 beta_{n'}^2`.

---

## 2. Peter-Weyl response norm and the BP_loc theorem

### 2.1 The n'-link response operator

For a real class function `g` on compact G, Peter-Weyl gives `g = sum_rho c_rho chi_rho` with `c_rho = int g(h) conj(chi_rho(h)) dHaar(h)` over irreducible characters `chi_rho` (dimension `d_rho`), and Parseval `v = int g^2 = sum_rho |c_rho|^2`. For complex-type irreps, `rho` and its dual pair with conjugate coefficients; all norms below use magnitudes `|c_rho|`.

Define `R_g: L^2(G^{n'}) -> L^2(G)` by
`(R_g phi)(D) = int_{G^{n'}} conj(phi(U_1,...,U_{n'})) g(U_1 ... U_{n'} D) dU_1...dU_{n'}`.

**Lemma 2 (`PROVED`).** In the Peter-Weyl decomposition of `L^2(G^{n'})`, `R_g` annihilates all components except the n'-fold chain subspace of each irrep rho in the Fourier support of g, where it acts as a scalar of singular value `beta_rho = |c_rho| / d_rho^{(n+1)/2}`. Hence `||R_g|| = beta_{n'}(g) := max_rho |c_rho| / d_rho^{(n+1)/2}`.

**Proof.** For an irreducible unitary rep `rho` of dimension d, take the normalized chain tensor on n' links
`phi(U_1,...,U_{n'}) = d^{n'/2} rho_{a_0 a_1}(U_1) rho_{a_1 a_2}(U_2) ... rho_{a_{n'-1} a_{n'}}(U_{n'})`, `||phi||_2 = 1`.
Expand `chi_rho(U_1...U_{n'}D) = sum_{b_0,...,b_{n'}} rho_{b_0 b_1}(U_1)...rho_{b_{n'-1}b_{n'}}(U_{n'}) rho_{b_{n'} b_0}(D)`. Schur orthogonality `int conj(rho_{ij}(U)) rho_{kl}(U) dU = delta_{ik} delta_{jl}` / d makes each link integral `(1/d) delta_{a_{i-1},b_{i-1}} delta_{a_i,b_i}`, so all indices collapse and
`int conj(phi) chi_rho(U_1...U_{n'}D) dU_1...dU_{n'} = d^{-n'/2} rho_{a_{n'} a_0}(D)`.
Multiplying by `c_rho` and taking the L^2 Haar norm (matrix coefficient norm squared `1/d`) gives `|c_rho| d^{-(n'+1)/2}`. Orthogonality of matrix coefficients across irreps and indices shows these are exactly the singular values on the chain subspaces; all other subspaces integrate to zero against every `chi_rho` because some link carries a different irrep or the trivial representation. qed.

Two immediate bounds will be used:
- **Scaling bound:** `|c_rho| <= G_max int |chi_rho| <= G_max d_rho`, hence `beta_{n'}(g) <= G_max d_rho^{(1-n')/2} <= G_max` for `n' >= 1`; therefore `m beta_{n'}(g) <= m G_max < 1`.
- **SU(2) no-1D bound:** every nontrivial SU(2) irrep has `d_j = 2j + 1 >= 2` (`j >= 1/2` because mean zero removes the trivial), so
  `beta_{n'}(g)^2 <= (max_j |c_j|^2) / 2^{n'+1} <= v / 2^{n'+1}`.

### 2.2 Cube projection bound and BP_loc

For a local real gauge-invariant function f supported in a box B of side `<= M/2`, expand f in the product-Haar orthonormal Peter-Weyl basis on B: `f = sum_phi c_phi phi`, with `Var_mu(f) = sum_phi |c_phi|^2` because `mu` restricted to B is product Haar. For a cube `V_x`, let `P_x f = E_mu[f | links outside V_x]` and let `W_x` be the span of basis modes whose support meets `V_x`. Write `f = f_out^x + f_in^x` with `f_out^x` the modes disjoint from `V_x` (exterior measurable, `P_x f_out^x = f_out^x`) and `f_in^x` the modes in `W_x`. Since `P_x` is an orthogonal projection,
`||f - P_x f||_mu^2 = ||f_in^x - P_x f_in^x||_mu^2 = ||f_in^x||_mu^2 - ||P_x f_in^x||_mu^2`.

**Lemma 3 (`PROVED`).** For every cube anchor x, every compact G, every real central g with mean zero, and every local box of side `<= M/2`,
`||P_x restricted to W_x||^2 <= m^2 beta_{n'}(g)^2`.

**Proof.** Fix a product basis mode `phi = phi_in phi_out` in `W_x`. By Theorem 1, `P_x phi` receives only the term `T` equal to the set of hit latent lines on which `phi_in` is nontrivial: lines outside `T` have `phi_in = 1`, whose integral against `g(P D)` is `int g dHaar = 0`; lines in `T` require `phi_in` to lie in the Fourier support of g on the `n'` inside links, otherwise the link integrals vanish (in particular, any nontrivial factor on an interior link not lying on a hit latent line averages to zero because the density does not depend on it). Thus
`P_x phi = m^{|T|} (prod_t kappa_{|T cap H_t|}(delta_t)) (tensor_{ell in T} R_g phi_ell)(D_ell) phi_out`.
The scalar has absolute value at most `m^{|T|}`. Under `mu_out`, the exterior segments `D_ell` are i.i.d. Haar and independent of the non-hit line data `delta_t` (because any proper subset of a line's links is product Haar independent of the full line product), and the portion of `phi_out` on `B \ V_x` is a proper subset of every line; it is therefore product Haar and independent of the full-line data `D_ell`, `sigma_k` entering `R_g` and `delta_t`, with norm 1. Hence
`||P_x phi||_2^2 = m^{2|T|} E[prod_t kappa^2] ||tensor_T R_g phi_ell||^2 <= m^{2|T|} beta_{n'}^{2|T|} <= m^2 beta_{n'}^2`,
using `|kappa| <= 1`, `m beta < 1`, and `|T| >= 1`. Images for distinct sets T live in orthogonal exterior line sectors (trivial factors outside T, mean-zero Fourier responses on T), so the squared norm of `P_x` on `W_x` is the maximum of these sector bounds. qed.

**Theorem 4 (`PROVED`; BP_loc for arbitrary real class functions and SU(2) classes).** Let G be compact, g a real central mean-zero class function with `v > 0`, `0 < m G_max < 1`. On either latent layered version of Section 1.1, for every real gauge-invariant local f (support box side `<= M/2`) and every legal `(b, n_0, L_0)`,
`E_{n'}(f) := n'^{-4} sum_x E_mu[(f - P_x f)^2] >= (1 - m^2 beta_{n'}(g)^2) Var_mu(f)`.
Equivalently `BP_loc(n', varpi)` holds with `varpi = 1 - m^2 beta_{n'}(g)^2` and contraction exponent `varpi n'^4/M^4`, for all t >= 0 and all local real gauge-invariant f.

**Proof.** Using the orthonormal expansion on B,
`E_{n'}(f) = n'^{-4} sum_x ||f - P_x f||^2 >= n'^{-4} sum_x (1 - m^2 beta_{n'}^2) ||f_in^x||^2`.
Now `||f_in^x||^2 = sum_{phi: supp(phi) cap V_x != empty} |c_phi|^2`. Every nonconstant basis mode has nonempty support, and every fixed 4D link lies in exactly `n'^4` translated cubes V_x (n' choices of anchor in each of the four coordinates). Hence each nonconstant mode is counted in at least `n'^4` cubes, so the sum over x is at least `n'^4 sum_phi |c_phi|^2 = n'^4 Var_mu(f)`. Substituting gives the claim. The spectral power form follows from `0 <= P_x <= I`, `K = M^{-4} sum_x P_x`, and `<f,(I-K)f> = (n'^4/M^4) E_{n'}(f)`. qed.

### 2.3 Sharp per-cube ceiling and examples

**Proposition 5 (`PROVED`; sharp cube ceiling).** In the same setting, the operator norm bound of Lemma 3 is sharp over legal geometries:
`sup_{legal (b,n_0,L_0)} ||P_x restricted to W_x||^2 = m^2 beta_{n'}(g)^2`.
Indeed, take a single hit line in one time slice and an inside mode `phi_in` whose response has norm `beta_{n'}` (a normalized chain tensor of an irrep maximizing `beta_rho`); then `|T| = 1`, `kappa_1 = delta_t`, and `||P_x phi||^2 = m^2 beta_{n'}^2 E[delta_t^2]`. Under the actual exterior law, conditional on `tau_t = +1`, the K_t line values are i.i.d. with density `(1 + m g) dHaar`, and
`log(Z_{t,+}/Z_{t,-}) = sum_{ell in K_t} log((1 + m g(sigma_ell))/(1 - m g(sigma_ell)))`.
The summand has strictly positive mean under `tau_t = +1` (its expectation is `int (1+m g) log((1+m g)/(1-m g)) dHaar > 0` whenever g is not zero), so by the law of large numbers `delta_t -> 1` almost surely under `tau_t = +1` and `delta_t -> -1` under `tau_t = -1`. Hence `E[delta_t^2] -> 1` as `K_t -> infinity` (keeping `n_0, b` fixed and taking `L_0 -> infinity`). qed.

**Table 1. Exact rates at `m = 1/2`, `n' = 4` (`beta_{n'}` exact).**

| Group / class function g | d | c_rho | v | beta_{n'}^2 | certified varpi |
|---|---:|---:|---:|---:|---:|
| sign character on S3, D8, S4 (or Z2) | 1 | 1 | 1 | 1 | 3/4 |
| standard 2D character on S3 | 2 | 1 | 1 | 2^{-5} = 1/32 | 127/128 |
| faithful 2D character on D8 | 2 | 1 | 1 | 1/32 | 127/128 |
| 2D character chi_2 on Q8 | 2 | 1 | 1 | 1/32 | 127/128 |
| SU(2) Tr_fund = chi_{1/2} | 2 | 1 | 1 | 1/32 | 127/128 |
| SU(2) general real central g | >=2 | c_j | v | <= v/32 | >= 1 - v/128 |
| Q8 mixed chi_2 + 1D char (m=1/4) | 2 and 1 | 1, 1 | 2 | beta^2=1 | 15/16 |

The last row uses `G_max = 3`, `m = 1/4 < 1/3`, and shows that a nonzero 1D Fourier component restores `beta = 1` even when higher-dimensional components are present. For SU(2), no nontrivial 1D character exists, so every real central g gets the `2^{-(n'+1)}` suppression.

---

## 3. General real-class-function forward separator

Use the non-path latent version of Section 1.1: `S = {y in (Z_M)^2 : (y_2,y_3) not in (b Z_{L_0})^2}`, `|S| = (b^2 - 1) L_0^2`; latent `tau_t, sigma_y` per time slice on `y in S`; all path lines, other spatial links, and temporal links are i.i.d. Haar; time slices independent; no temporal plaquettes. Then `mu` is gauge invariant, full support with density bounds, product-Haar on every contractible box of side `<= M/2`, coarse pushforward product Haar (`(H1)` `BP(n_0,1)`), reflection positive, rank-one time transfer, and `E/FVC` exact. By Theorem 4 it also satisfies `BP_loc(n', 1 - m^2 beta_{n'}(g)^2)`.

Let `f_4(U) = |S|^{-1} sum_{y in S} g(sigma_y(U|_{t=1}))` be the hidden-winding average in a non-block time slice `t = 1` (all links on these lines are outside the coarse block paths). Then:

1. `E f_4 = 0` and `E[f_4 | c_b] = 0` because `c_b` is independent of `(tau, sigma)` and `E g(sigma_y) = E_tau int g(h) (1 + tau m g(h)) dHaar = 0`.
2. `Var(f_4) = (1/|S|) v + (1 - 1/|S|) m^2 v^2 >= m^2 v^2`, using `E[g(sigma_y) g(sigma_{y'}) | tau] = tau^2 m^2 v^2 = m^2 v^2` for y != y' and `E[g(sigma_y)^2] = v` after tau averaging.
3. For any cube `V_x`, at most `n'^2` lines in S meet `V_x` in slice t = 1; non-hit lines have `P_x g(sigma_y) = g(sigma_y)`. For each hit line, since `P_x` is an orthogonal projection in `L^2(mu)` and `E g(sigma_y) = 0`, `||g(sigma_y) - P_x g(sigma_y)||_2^2 <= E[g(sigma_y)^2] = v`. By the triangle inequality, on cubes whose time interval meets t = 1,
   `||f_4 - P_x f_4||_2 <= |S|^{-1} sum_{hit y} ||g(sigma_y) - P_x g(sigma_y)||_2 <= (n'^2/|S|) sqrt(v)`.
   There are `n' M^3` cube anchors whose time interval contains t = 1 (out of `M^4`). Therefore
   `E'_{n'}(f_4) = n'^{-4} sum_x ||f_4 - P_x f_4||^2 <= n'^{-4} (n' M^3) (n'^4 v / |S|^2) = v n' M^3 / |S|^2 = v b^4 n_0 / ((b^2 - 1)^2 L_0)`.
4. Apply the composite split `S(n', n_0; C_A, C_B)`: since `E[f_4 | c_b] = 0`, `mu'(Var(f_4 | c_b)) = Var(f_4)`, so
   `Var(f_4)/C_A <= E'_{n'}(f_4)`, hence
   `C_A >= Var(f_4)/E'_{n'}(f_4) >= [m^2 v (b^2 - 1)^2 / b^4] L_0/n_0`.
   Along `L_0 -> infinity` with `n_0, b` fixed this diverges. At b = 2, m = 1/2, v = 1 the coefficient is 9/64, recovering the sign-character layered constant and extending it to every real class function g and to SU(2)-valued links.

**Theorem 6 (`PROVED` / `COUNTEREXAMPLE` in the constrained pure-link layered class).** For every compact G and every real central mean-zero class function g with `v > 0`, `0 < m G_max < 1`, the non-path latent layered measure on `Lambda_M^4` satisfies E, FVC, coarse (H1), reflection positivity, rank-one time transfer, and `BP_loc(n', 1 - m^2 beta_{n'}(g)^2)`, yet every composite split forces `C_A >= [(b^2-1)^2/b^4] m^2 v L_0/n_0`; therefore `(H2)_diag` fails and
`E + FVC + (H1) + RP/rank-one transfer + BP_loc(n', 1 - m^2 beta_{n'}(g)^2)` does not imply `(H2)_diag`.
This is a counterexample in the constrained pure-link layered class only, not an actual finite-beta Wilson Gibbs measure.

**Relation to inherited results.** For G with a nontrivial sign character and g = chi, v = 1, `beta_{n'} = 1`, the general theorem recovers the full-support nonabelian forward separator and adds an explicit certified BP_loc rate `1 - m^2`. For g = a nontrivial irreducible character of complex type (for example the standard character on Q8 or 2T), `v = 1`, `beta_{n'} = d^{-(n'+1)/2} <= 2^{-(n'+1)/2}`, so the same construction works with genuinely nonabelian links and a much smaller boundary offset. For SU(2), g = Tr_fund has v = 1, G_max = 2, so any `0 < m < 1/2` is admissible and `beta_{n'}^2 = 2^{-(n'+1)}`.

---

## 4. What actual-Wilson property avoids these separators

The layered separators, despite satisfying full support, product-Haar local marginals, coarse (H1), RP, E/FVC, and fine-scale BP_loc, all share two structural features absent from the actual finite-beta 4D SU(2) Wilson lattice measure:

1. **No temporal plaquettes / independent time layers.** Temporal links are i.i.d. Haar and time slices are independent copies; there are no temporal-spatial plaquette weights. Consequently the time transfer matrix is rank one (`theta_i = 0`), `D = 0`, and the hidden winding-line averages `f_4` are orthogonal to the coarse block data `c_b` and vary slowly under local cubes (`E'_{n'}(f_4) -> 0`). In the deterministic common-mode variant the same defect is maximal: `E'_{n'}(f_4) = 0` and `C_A = infinity`.
2. **Decoupled hiding of winding-line holonomy.** The latent `sigma_y` are drawn independently per line from a conjugation-invariant class density and are not coupled to local plaquette curvature; local cubes see at most `n'^2` lines and cannot determine the global line average, while proper-subset link products remain product Haar.

**The actual-Wilson avoiding property is finite-beta isotropic plaquette curvature coupling.** For the actual 4D SU(2) Wilson measure at beta_W > 0,
`dmu_W(U) proportional to prod_{p in all 6 plaquette planes, including temporal-spatial plaquettes} exp(beta_W Re tr U_p) dHaar(U)`,
every temporal-spatial and spatial-spatial plaquette is weighted. This has three consequences that exclude the separator mechanism:
- (report) **Full 4D Gibbs locality and non-degenerate transfer:** the density is strictly positive on all links with local interactions in all four directions, time slices are coupled by temporal plaquettes, and the transfer matrix is not rank one; there is no exact layer factorization or `theta_i = 0`.
- (report) **No decoupled wrapping-line holonomy:** a winding-line holonomy is not a conserved label independent of local plaquettes; local plaquettes overlapping a line couple its links to parallel neighboring lines and adjacent time slices, so global line modes are not orthogonal to, or invisible under, the local cube algebra in the way used by `f_4`.
- (report) **Plaquette curvature controls the hidden mode:** the weight `exp(beta_W Re tr U_p)` penalizes non-flat line-to-line defects and supplies exactly the isotropic temporal-spatial local structure absent from the separators.

Thus the separator counterexamples do not apply to actual Wilson: any proof of the block-spin split `(H2)_diag` or of the forward bridge must use this finite-beta isotropic plaquette interaction beyond transfer purity, reflection positivity, coarse (H1), and fine-scale BP_loc. Actual finite-beta 4D SU(2) Wilson E, FVC, (H1), (H2)_diag, BP_loc, the forward split, and the mass gap remain `OPEN`.

---

## 5. Certified checks (`checks.py` / `checks.log`, 95 PASS / 0 FAIL)

Run from this directory: `python3 checks.py > checks.log 2>&1` (pure Python 3 stdlib, exact Fractions, deterministic, exit 0). Sections:

- **A. Shell conditional density and refutation (17 checks):** exact enumeration for `K = 1, 2, 3` at `m = 1/2`; verifies `P_x phi = m delta chi(D)`, `E[(P_x phi)^2] = m^2 E[delta^2]`, `K = 1` gives `1/16 = m^4`, `K = 2` gives `1/10 > 1/16`, `K = 3` gives `29/224`, proper-subset mode has `P_x = 0`, legal `K = 240` has `E[delta^2] > 0.999999`, legal minimum `K = 240`.
- **B. Finite groups (27 checks):** S3 sign and standard characters orthonormal, means zero, Fourier coefficients and `beta` powers; D8 faithful orthogonal 2D representation over Q, exact chain response `R_g phi(D) = (1/2) rho_00(D)` with norm squared `1/8 = beta^2` for n' = 2; D8 and S4 sign characters `beta = 1`; Q8 group axioms, full character table orthonormal, 1D homomorphisms, 2D character chi_2 mean zero v = 1, mixed `chi_2 + 1D` with v = 2, G_max = 3, `beta = 1`, m = 1/4 admissibility.
- **C. SU(2) classes (12 checks):** exact Catalan moments `(2/pi) sqrt(1-x^2) dx` on [-1,1]; character recurrence and orthonormality of `U_2..U_5`; Tr_fund variance 1; beta powers and rates 127/128 (n'=4) and 511/512 (n'=6); mixed `U_2 + U_3` variance 2, beta squared `2^{-(n'+1)}`, universal bound `beta^2 <= v/2^{n'+1}`.
- **D. Forward separator constants (17 checks):** b = 2, n_0 = 2, m = 1/2, v = 1 coefficient 9/64; `|S| = (b^2-1) L_0^2`, `n'^2 < |S|`; exact lower bound `C_A >= (9/64) L_0/n_0` grows with L_0 for L_0 = 8, 10, 12, 16, 32; b = 2, 4, 8 coefficients in (0,1).
- **E. Density and geometry (23 checks):** `m G_max < 1` sample cases; legal triples (b, n_0) with L_0 = 2 n_0 + 4 satisfy `n' < M/2`, `K >= 2`, `n' >= 4`.

---

## 6. Labels, credits, and open boundary

- **`PROVED`:** Theorem 1 (exact posterior-parity conditional density), Lemma 2 (n'-link Peter-Weyl response norm `beta_{n'}(g)`), Lemma 3 (cube projection bound), Theorem 4 (BP_loc for arbitrary real class functions and SU(2) classes with rate `1 - m^2 beta_{n'}(g)^2`), Proposition 5 (sharp cube ceiling as `K_t -> infinity`), Theorem 6 forward separator variance/Dirichlet bounds in the constrained pure-link layered class, and all exact checks in `checks.py`.
- **`COUNTEREXAMPLE`:** to inherited Lemma 2.3 and its `m^4` projection-norm coefficient via the exact 3-line shell `K = 2` (`1/10 > 1/16`, and every legal geometry has `K_t >= 240`); and to `(H2)_diag` in the constrained pure-link layered class with arbitrary real class functions (Theorem 6).
- **`OPEN`:** actual finite-beta 4D SU(2) Wilson E, FVC, (H1), (H2)_diag, BP_loc, block-spin split, mass gap; the optimal BP_loc constant of the layered model (our certified rate is `1 - m^2 beta_{n'}^2`, and whether the geometric hook redundancy improves it to a larger constant, for example toward the inherited `1 - m^4` for sign characters, is left open); extension of exact sharp constants to non-central or non-class test functions.
- **Internal prior art credits (descriptive, read-only inputs):** prior campaign reports on the layered full-support phase-selection BP_loc theorem and its real-class-function open item; finite-group layered forward separator theorem; deterministic common-mode layered separator and ordering repair; gauge-compression and physical-kernel dossier; lower-dimensional pinned-ladder and product-measure sector-covering results. No external material was copied; no external result enters the proofs.
- **Reproducibility:** `python3 checks.py` in this directory prints `ALL 95 CHECKS PASSED` and exits 0; `checks.log` contains the full transcript.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
