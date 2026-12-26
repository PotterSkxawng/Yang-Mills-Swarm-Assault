# Curvature-Spectrum and Conditional Heat-Bath Ceilings for the Actual 4D SU(2) Wilson Measure

## Integrator card

| Claim | Label | Exact scope | Evidence |
|---|---|---|---|
| Theorem 1 (Bakry-Emery curvature ceiling): at the fully frustrated Z_2 background `g*` on an even 4D torus `L >= 2`, the exact Bakry-Emery curvature operator of the actual finite-volume SU(2) Wilson Gibbs measure is `K = Ric - Hess S = 2I - beta M` with `M = sum_P s_P s_P^T (x) I_3`; its exact spectrum is `2 - beta lambda_k` with `lambda_k = 4 sum_{mu=1}^4 sin^2(pi k_mu/L)`, multiplicity 9 (3 coexact x 3 colours) for each nonzero momentum `k`, and `2` with multiplicity `3(L^4+3)` on the kernel (exact/constant modes). The minimum at this configuration is exactly `2 - 16 beta` with multiplicity 9; the pointwise curvature-dimension condition `CD(rho,infinity)` (equivalently `Ric - Hess S >= rho g`) fails for every `rho > 0` whenever `beta > 1/8`. The negative-curvature eigenvector is the staggered coexact (divergence-free, gauge-horizontal) mode `k*=(L/2,...,L/2)`, `a=(1,-1,0,0)`. At the ordered configuration `K = 2I + beta M >= 2I` is positive for every `beta > 0`. | `PROVED` + sharp method obstruction (exact finite-volume geometry) | actual finite-volume 4D SU(2) Wilson Gibbs measure, even side `L >= 2`, arbitrary volume, `beta > 0`; NOT a continuum, existence, mass-gap or Clay theorem | Sections 2.1-2.6; companion checks A5-A8, B1-B14, C1-C7 |
| Theorem 2 (conditional single-link heat-bath spectrum): in any environment on the actual 4D torus, the conditional law of one link `g` is `propto exp((beta/2) tr(g B))` with `B = sum_{p incident} B_p` a quaternion sum of six three-link path matrices, `|B| <= 6`; after a bi-invariant rotation it is the single-plaquette Gibbs law `exp(x chi_{1/2}(g'))` with `x = beta |B|/2 in [0, 3 beta]`. The conditional single-link heat-bath kernel has exact spectrum `lambda_j = I_{2j+1}(2x)/I_1(2x)` (`j in (1/2) Z_{>=0}`) and exact gap `gamma(x) = 1 - I_2(2x)/I_1(2x)`. At the ordered or anti-ordered background (`|B| = 6`, `x = 3 beta`): `gamma(3 beta) = 1 - I_2(6 beta)/I_1(6 beta) = 1 - 3 beta/2 + 9 beta^3/4 - 81 beta^5/16 + O(beta^7)`, strictly decreasing in `beta`, with `gamma(1) = 0.2372739242508082...`, `gamma(2) = 0.1221508714312628...`, and `gamma(3 beta) = 1/(4 beta) + O(beta^-2) -> 0` as `beta -> infinity`. | `PROVED` (exact conditional kernel and spectrum) + weak-coupling local-dynamics ceiling | actual finite-volume 4D SU(2) Wilson conditional single-link kernel in a frozen environment; not the global random-scan/heat-bath spectral gap | Sections 3.1-3.5; companion checks D1-D10 |
| Certified exact arithmetic: quaternion SU(2) conventions, gauge invariance on the exact `L=2` Wilson action, Hessian expansions, complete rational 64-dimensional eigenbasis of the scalar `M` on `L=2` (rank 64, multiplicities `{0:19,4:12,8:18,12:12,16:3}`), staggered eigenvector `Mv=16v` and divergence-freeness on `L=2,4`, fully frustrated background on `L=2,4`, character and fusion series through degree 16, Bessel-ratio gap series and 40-digit rational interval brackets at `beta = 1/8,1/4,1/2,1,2,4`. | `PROVED` (certified computation) | pure Python 3 stdlib, exact `Fraction`/integer arithmetic, deterministic, reads no files, no network | companion check script, **SUMMARY PASS=60 FAIL=0** |
| Actual 4D SU(2) Wilson continuum existence, uniqueness, mass gap, and the Clay statement | `OPEN` | full target | no actual-Wilson mass-gap estimate is proved, refuted or imported here |

- **Exact constants:** `beta_c^{geom} = 1/8 = 0.125` (point where the anti-ordered-critical-point curvature minimum `2 - 16 beta` vanishes); curvature slope `-16` per unit `beta`; `lambda_k = 4 sum sin^2(pi k_mu/L)`; `lambda_max = 16` (even `L`, unique momentum `k*=(L/2,...,L/2)`); multiplicity of `lambda_max` = 9; L=2 K-spectrum at `beta=1`: `{-14:9, -10:36, -6:54, -2:36, 2:57}`; `L=2` scalar M multiplicities `{0:19,4:12,8:18,12:12,16:3}` (coloured x3: `{0:57,4:36,8:54,12:36,16:9}`); ordered-configuration curvature `2I + beta M`, minimum `2`; conditional heat-bath `x = beta|B|/2`, `|B| <= 6`, ordered/anti-ordered `x = 3 beta`; `gamma(1/8)=0.8167456170566868...`, `gamma(1/4)=0.6558559929312391...`, `gamma(1/2)=0.4320763506927336...`, `gamma(1)=0.2372739242508082...`, `gamma(2)=0.1221508714312628...`, `gamma(4)=0.0618202311519404...`; `4 beta gamma(3 beta)|_{beta=4} = 0.989124...` approaching 1 from below; series coefficients `1, -3/2, 0, 9/4, 0, -81/16`.
- **One-line public summary:** The actual finite-volume 4D SU(2) Wilson Gibbs measure has an exact staggered negative-curvature mode at the fully frustrated configuration, forcing pointwise Bakry-Emery curvature to turn negative for every coupling above 1/8, while its conditional single-link heat bath has an exact Bessel-ratio gap that decays like 1/(4 beta) at weak coupling.
- **Opening exploited:** an earlier stalled alternate-framework attack on the stochastic-localization/Bakry-Emery curvature route, the exact single-plaquette heat-bath spectrum from an earlier moonshot report, and the exact 4D Wilson quaternion convention and single-link incidence geometry (6 incident plaquettes, `beta/2` character normalization) from the single-link decimation report.
- **Result:** proved the exact curvature operator spectrum at the fully frustrated Z_2 configuration of actual 4D SU(2) Wilson on even tori, yielding the negative-curvature threshold `beta > 1/8` with explicit horizontal staggered witness; proved the exact conditional single-link heat-bath spectrum in arbitrary 4D Wilson environments and its `1/(4 beta)` weak-coupling gap decay at aligned environments; certified 60 exact checks.
- **Ledger status change:** the alternate-formulation item moves from generic open to an exact proved curvature-spectrum obstruction and an exact proved conditional heat-bath spectrum/ceiling, with explicit quantifiers and constants. It is a sharp ceiling on the pointwise Bakry-Emery curvature proof route and on frozen-environment local heat-bath moves, not a refutation of all stochastic-localization algorithms and not a Clay result; the actual 4D SU(2) Wilson mass gap remains `OPEN`.

---

## 1. Setup, conventions and target

Let `Lambda_L = (Z/LZ)^4` with `L >= 2` even when a fully frustrated background is used. Links are `g_e in G = SU(2)`, edges `E = {(x,mu): x in Lambda_L, mu=1,2,3,4}` (`|E| = 4 L^4`), and elementary plaquettes are oriented pairs `(mu,nu)`, `mu<nu`. Plaquette holonomy is

    U_p = g_mu(x) g_nu(x+mu) g_mu(x+nu)^{-1} g_nu(x)^{-1}.

We identify `SU(2)` with the unit quaternions `S^3 = {q in H : |q|=1}`; the fundamental trace is `tr_fund(q) = 2 Re(q) = chi_{1/2}(q)`. The actual Wilson Gibbs measure on `G^E` is

    dmu_beta({g}) = Z(beta)^{-1} exp(S({g})) prod_e dg_e,
    S({g}) = (beta/2) sum_p chi_{1/2}(U_p) = beta sum_p Re(U_p) = beta sum_p cos(theta_p),

with `dg_e` normalized Haar = round volume on unit `S^3`, `beta > 0` real. This is the standard Wilson convention `exp(-S_W)` with `S_W = beta sum_p (1 - cos theta_p)`; an alternative convention `exp(beta_alt sum_p Re tr U_p)` has `beta_alt = beta/2` and threshold `beta_alt > 1/16`.

Each link factor `S^3` carries its round bi-invariant metric; `G^E` carries the product metric and product volume. The group of gauge transformations acts by isometries and leaves `S` invariant; the theorem below uses an explicit eigenvector that is divergence-free (coexact), hence orthogonal to all pure-gradient gauge directions, so the obstruction is not a gauge artifact.

**Target:** alternate mathematical formulation (stochastic/optimization/random geometry) attack on the Clay statement. We attack two load-bearing proof architectures in that class: (i) the Bakry-Emery / curvature-dimension route `Ric + Hess V >= rho g` (including curvature-based stochastic-localization and Brascamp-Lieb implementations), and (ii) local random-update (single-link heat-bath) dynamics as a source of a weak-coupling uniform gap. Both are given exact finite-volume theorems on the actual Wilson measure. The actual 4D SU(2) Wilson continuum theory and mass gap remain `OPEN`.

---

## 2. Theorem 1: exact curvature spectrum and the beta > 1/8 obstruction

### 2.1 Fully frustrated Z_2 background on even tori

For even `L`, define site signs `s_mu(x) = (-1)^{a_mu(x)}` with `a_mu(x) = sum_{nu<mu} x_nu mod 2` (coordinates `x_nu in {0,...,L-1}`), and set `g_e^* = s_mu(x) in {+1,-1} subset SU(2)`. Since central signs commute, the plaquette holonomy is the product of the four link signs. Moving once around a plaquette, the parity exponent is

    a_mu(x) + a_nu(x+e_mu) - a_mu(x+e_nu) - a_nu(x)
    = 1[nu<mu] + 1[mu<nu] = 1 (mod 2)   for all mu != nu,

so `U_p^* = -1` for every plaquette `p`. For odd `L` this is impossible because the product of all plaquettes in a coordinate plane would be `(-1)^{L^2} = -1` while it equals `+1` by telescoping; hence the theorem below is stated for even `L`. Existence is verified explicitly on `L=2` and `L=4` in companion checks A8.

The configuration `g*` is a critical point of `S`: at `U_p^* = -1`, any first variation `delta g_e = g_e^* X_e` gives `delta U_p = -X_e` up to sign and `delta Re(U_p) = Re(U_p^*) * (traceless scalar part of X_e) = 0`. Second derivatives are computed in the next subsection.

### 2.2 Exact Hessian at the fully frustrated point

Write `g_e = g_e^* exp(X_e)` with `X_e in su(2) = Im H`, and identify `su(2)` with `R^3` with the Euclidean metric `|X|^2 = -tr(X^2)/2` (geodesic speed on unit `S^3`). Because the background links `g_e^* = +-1` are central,

    U_p = (prod_{e in p} (g_e^*)^{s_{p,e}}) exp(X_1) exp(X_2) exp(-X_3) exp(-X_4)
        = - exp(X_1) exp(X_2) exp(-X_3) exp(-X_4),

where `s_{p,e}` are the oriented incidence signs of the plaquette boundary (`+` for the first and second edge, `-` for the two inverse edges). To second order in `X`, the Lie-algebra logarithm of the product is

    W_p = X_1 + X_2 - X_3 - X_4 + O(X^2) =: Omega_p + O(X^2).

Since `Re(-exp(W)) = -1 + |W|^2/2 + O(|W|^4)` (checked exactly as a rational power series in A7), we obtain

    S(g) = - beta |P| + (beta/2) sum_p |Omega_p + O(X^2)|^2 + O(|X|^3)
         = const + (beta/2) sum_p |Omega_p(X)|^2 + O(|X|^3).

Hence the Hessian of `S` at `g*` is the positive-semidefinite block operator

    Hess S(g*) = + beta M,    M = sum_p s_p s_p^T (x) I_3,

where `s_p` is the signed incidence vector of plaquette `p` on the `|E|` edges and `I_3` acts on the three Lie-algebra directions. In particular `M` is independent of the background signs: conjugating `M` by the diagonal sign matrix `diag(g_e^*)` leaves its spectrum invariant. Explicitly

    <X, M X> = sum_p |sum_{e in p} s_{p,e} X_e|^2 >= 0.

The ordered configuration `g_e = 1` (all `U_p = +1`) has the opposite sign, `Hess S(1) = - beta M`; it is treated in Section 2.5.

### 2.3 Curvature operator and the Bakry-Emery criterion

For a smooth measure `mu = e^{-V} dvol` on a Riemannian manifold, the Bakry-Emery curvature operator is `K = Ric + Hess V`; the pointwise curvature-dimension condition `CD(rho,infinity)` is `K >= rho g` pointwise, and `rho > 0` implies a log-Sobolev inequality with constant `2/rho` and a spectral gap at least `rho` for the generator `L = Delta - grad V . grad`. For the Wilson measure `mu_beta propto e^{S} dvol`, we have `V = -S`, so

    K(g) = Ric(g) - Hess S(g).

On the product of unit `S^3` factors, each `S^3` has constant sectional curvature `1`, hence Ricci tensor `Ric_{S^3} = (3-1) * 1 * g = 2 g`; therefore `Ric = 2 I_{3|E|}` at every configuration, independent of `g` and of `beta` and of the volume. At the fully frustrated critical point `g*`,

    K(g*) = 2 I_{3|E|} - beta M (x) I_3.

**Gauge-horizontal witness.** The negative eigendirections of `K` found below are coexact modes `a perp q(k)` (`q_mu(k) = e^{i k_mu} - 1`), i.e., divergence-free (`sum_mu (X_mu(x) - X_mu(x-mu)) = 0`) and orthogonal to all gradient (pure-gauge) modes `X_e = grad f`. For the extremal staggered mode `X_mu(x) = (-1)^{x_1+x_2+x_3+x_4} a_mu` with `a=(1,-1,0,0)`, both `M X = 16 X` and `div X = 0` are checked exactly on `L=2` and `L=4` in checks B13-B14. The obstruction therefore lives in the physical horizontal (gauge-orthogonal) tangent space and cannot be removed by gauge fixing or quotienting.

### 2.4 Exact Fourier/Hodge spectrum of M

Let `q_mu(k) = e^{2 pi i k_mu/L} - 1`, `k in {0,...,L-1}^4`, `lambda_k = sum_mu |q_mu(k)|^2 = 4 sum_mu sin^2(pi k_mu/L)`. For an edge Fourier mode `X_mu(x) = a_mu e^{i k · x}`, the plaquette curl is

    Omega_{mu nu}(x) = e^{i k · x} ( q_mu a_nu - q_nu a_mu ),   mu < nu.

Summing over `mu<nu` gives the Hermitian form

    sum_{mu<nu} |Omega_{mu nu}|^2 = |q|^2 |a|^2 - |sum_mu conj(q_mu) a_mu|^2,

so the 4 x 4 matrix `M(k)` acting on edge polarizations equals `lambda_k (I - P_{q})`, with `P_q` the rank-one projector onto the vector `q = (q_mu)_mu`. Therefore per Lie-algebra colour:

- for `k = 0`: `q = 0`, `M(0) = 0` on the 4-dimensional space of constant edge fields (toron / flat-connection zero modes);
- for each nonzero momentum `k != 0`: `M(k)` has eigenvalue `0` with multiplicity `1` (gradient/exact vector `a = q`) and eigenvalue `lambda_k` with multiplicity `3` (the coexact subspace `a perp q`).

Because all Fourier characters on `Lambda_L` are independent, the full scalar `M` on `R^{4 L^4}` has spectrum:

- `0` with multiplicity `4 + (L^4 - 1) = L^4 + 3`;
- `lambda_k = 4 sum_{mu=1}^4 sin^2(pi k_mu / L)` with multiplicity `3`, for each nonzero `k in {0,...,L-1}^4`.

Restoring three Lie-algebra colours multiplies all multiplicities by `3`. The summed dimension is `3[(L^4+3) + 3(L^4-1)] = 12 L^4 = 3|E|`, and the trace checks as `sum_e tr M_ee = 3 * 6 * 4 L^4 = 72 L^4`. For `L=2`: scalar multiplicities `{0:19, 4:12, 8:18, 12:12, 16:3}`, coloured `{0:57, 4:36, 8:54, 12:36, 16:9}`; these are certified by a complete rational eigenbasis of rank 64 (checks B7-B12), since for `L=2` all Fourier coefficients are `+-1`.

**Maximum eigenvalue.** For real `x`, `sin^2(x) <= 1`, with equality at `x = pi/2 mod pi`. On an even torus `k_mu = L/2` is a lattice momentum, so

    lambda_max(M) = 16,   attained exactly at the unique momentum k* = (L/2, L/2, L/2, L/2),

with scalar multiplicity 3 and coloured multiplicity 9. The corresponding real staggered field is `X_mu(x) = (-1)^{x_1+...+x_4} a_mu` with any `a perp (1,1,1,1)`; the choice `a=(1,-1,0,0)` is divergence-free. Hence the curvature operator at the fully frustrated configuration has spectrum

    spec K(g*) = { 2 - beta lambda_k (mult 9) for k != 0 } union { 2 (mult 3(L^4+3)) },

and in particular

    min spec K(g*) = 2 - 16 beta,   multiplicity 9  (on the staggered coexact mode).

For `L=2, beta=1` the full coloured spectrum is `{-14:9, -10:36, -6:54, -2:36, 2:57}`.

### 2.5 Theorem 1 and its exact threshold

**Theorem 1 (curvature ceiling on actual finite-volume 4D SU(2) Wilson).** Let `L >= 2` be even and let `mu_beta` be the actual 4D SU(2) Wilson Gibbs measure on `Lambda_L` at coupling `beta > 0`. At the fully frustrated configuration `g*` (all plaquette holonomies `-1`),

    rho_*(beta, L) := inf_{g in G^E} lambda_min(K(g)) <= 2 - 16 beta.

In particular:

1. `CD(rho, infinity)` (i.e. `Ric - Hess S >= rho g` pointwise) fails for every `rho > 0` whenever `beta > 1/8`; at `beta = 1/8` the curvature has a zero eigenvalue; for `beta > 1/8` the minimum curvature at `g*` is `-16(beta - 1/8) < 0` and diverges to `-infinity` linearly in `beta` at slope `16`.
2. The failure is witnessed by the staggered coexact mode `X_mu(x) = (-1)^{x_1+...+x_4} a_mu`, `a=(1,-1,0,0)`, which satisfies `div X = 0` and is orthogonal to all pure-gradient gauge directions; the obstruction is gauge-horizontal.
3. On `L=2` (and, by the Fourier formula, all even `L`), the ordered configuration `g=1` has `Hess S(1) = - beta M` and `K(1) = 2I + beta M`, whose minimum is `2` on the kernel modes; it is strictly positive for all `beta > 0`. The obstruction is specific to the frustrated configuration and is not an artifact of the ordered point.
4. For any `beta < 1/8`, the anti-ordered critical point itself has strictly positive curvature (`min K(g*) = 2 - 16 beta > 0`); the threshold `beta = 1/8` is sharp for the sign change at this critical point. We make no claim that `rho_*(beta,L) > 0` for all `beta < 1/8` (that would require a global Hessian bound over all configurations, which is not needed here and is left open).

**Proof.** Section 2.2 gives `Hess S(g*) = beta M`, Section 2.3 gives `Ric = 2 I`, hence `K(g*) = 2I - beta M`; Section 2.4 gives `min spec K(g*) = 2 - 16 beta`. The remaining assertions are immediate specializations and the ordered-point sign. The Fourier diagonalization and finite-size spectrum are exact; companion checks B1-B14, C1-C7 verify the rational `L=2` diagonalization, the staggered vector on `L=2,4`, and the threshold arithmetic. QED.

**What Theorem 1 kills.** Any proof route that obtains a volume- and cutoff-uniform Poincare or log-Sobolev inequality for actual 4D SU(2) Wilson purely from a pointwise positive Bakry-Emery curvature lower bound `Ric - Hess S >= rho g` (`rho > 0`), including curvature-based stochastic-localization and Brascamp-Lieb/Hessian-positivity applications on the full link configuration space, cannot work for any coupling `beta > 1/8` on any even torus, at any volume. Since the physical continuum limit is `beta -> infinity`, the failure grows without bound; it is not a small-coupling technicality. The constant `1/8` is the exact threshold of the anti-ordered critical-point curvature; the slope `16` is exact.

**What Theorem 1 does not kill.** It does not prove or refute the existence of a spectral gap, mass gap, or LSI by other means. Failure of a sufficient curvature condition is not failure of the inequality. It does not refute stochastic-localization algorithms that do not rely on a pointwise curvature lower bound (for example localization schemes using non-convex tilt families, moment estimates, or absorbing barriers); those remain logically open. It is not a counterexample to any actual-Wilson mass-gap statement.

---

## 3. Theorem 2: exact conditional single-link heat-bath spectrum

### 3.1 Conditional law of one link in an arbitrary environment

Fix a link `e = (x,mu)`. Exactly `2(d-1) = 6` plaquettes contain `e`. For each incident plaquette `p`, cyclically rotate its boundary word (using `chi(V) = chi(V^{-1})`) to write

    chi_{1/2}(U_p) = chi_{1/2}(g B_p),

where `g` is the variable link and `B_p` is the product of the other three link variables (a unit quaternion). Then the conditional log-weight is linear in the quaternion `g`:

    S(g | rest) = (beta/2) sum_{p incident} chi_{1/2}(g B_p)
                = (beta/2) tr_fund( g B ),     B := sum_{p incident} B_p in H.

Since each `B_p` is a unit quaternion, the quaternion triangle inequality gives `|B| <= 6`, with equality `|B| = 6` iff all six `B_p` coincide; this happens at the ordered configuration (`B_p = 1` for all six) and at the fully frustrated configuration (`B_p = -g_e^*` for all six, all of modulus 1). Put `u = B/|B|` when `B != 0` and change variable `g' = g u` (right multiplication, a Haar-preserving isometry). Then

    S(g' | rest) = (beta |B| / 2) chi_{1/2}(g') = x chi_{1/2}(g'),   x := beta |B| / 2 in [0, 3 beta].

Thus the conditional law is exactly the single-plaquette Gibbs law `mu_x(dg') propto exp(x chi_{1/2}(g')) dg'`; when `B = 0` (`x = 0`) it is Haar measure.

### 3.2 Exact spectrum of the conditional heat-bath kernel

The single-link heat-bath update replaces `g` by an independent draw from `mu_x(· | rest)`; in the `g'` coordinate this is the central heat-bath random walk `P f(g') = integral f(g' h) mu_x(dh)` (or left convolution, equivalent by inversion invariance of `mu_x`). Since `mu_x` is a central class measure, Peter-Weyl diagonalizes `P`: on the matrix coefficients of the spin-`j` representation (`d_j = 2j+1`), `P` acts by the scalar

    lambda_j = (1/d_j) integral chi_j(h) mu_x(dh) = c_j(x)/(d_j c_0(x)) = I_{2j+1}(2x)/I_1(2x),

where the character expansion `exp(x chi_{1/2}(U)) = sum_j c_j(x) chi_j(U)`, `c_j(x) = d_j I_{d_j}(2x)/x = sum_{k>=0} d_j x^{d_j-1+2k}/(k!(d_j+k)!)`, and `c_0(x) = I_1(2x)/x` are used (re-derived and certified through degree 16 in checks D1-D2, D5). The trivial representation has `lambda_0 = 1`. Since `I_n(2x)/I_1(2x)` is decreasing in `n >= 1` (ratio monotonicity in the order; equivalently termwise comparison of the positive Bessel series), the spectral gap of the conditional heat-bath kernel is

    gamma(x) = 1 - lambda_{1/2} = 1 - I_2(2x)/I_1(2x) = 1 - x/2 + x^3/12 - x^5/48 + O(x^7).

At the ordered or fully frustrated configuration `|B| = 6`, `x = 3 beta`, hence

    gamma_align(beta) = 1 - I_2(6 beta)/I_1(6 beta) = 1 - 3 beta/2 + 9 beta^3/4 - 81 beta^5/16 + O(beta^7).

**Theorem 2 (exact conditional single-link heat-bath gap).** For actual finite-volume 4D SU(2) Wilson on any torus `L >= 2`, in any environment the conditional single-link heat-bath kernel is the central heat-bath walk on `SU(2)` with parameter `x = beta |B|/2`, `|B| <= 6`, with exact spectrum `{ I_{2j+1}(2x)/I_1(2x) : j in (1/2) Z_{>=0} }` and exact gap `gamma(x) = 1 - I_2(2x)/I_1(2x)`. At the ordered configuration (and at the fully frustrated configuration on even `L`), `x = 3 beta` and

    gamma_align(beta) = 1 - I_2(6 beta)/I_1(6 beta) -> 0   as beta -> infinity,

with exact asymptotic `gamma_align(beta) = 1/(4 beta) + O(beta^-2)` and certified rational values: `gamma_align(1/8) = 0.8167456170566868...`, `gamma_align(1/4) = 0.6558559929312391...`, `gamma_align(1/2) = 0.4320763506927336...`, `gamma_align(1) = 0.2372739242508082...`, `gamma_align(2) = 0.1221508714312628...`, `gamma_align(4) = 0.0618202311519404...`; `gamma_align` is strictly decreasing at these couplings and `4 beta gamma_align(beta) = 0.989124...` at `beta=4`.

**Proof.** The conditional density computation in Section 3.1 is exact finite-sum algebra of quaternions. Peter-Weyl diagonalization is standard and the character coefficients are certified series. The asymptotic follows from the standard large-argument Bessel expansion `I_nu(z) ~ e^z (2 pi z)^(-1/2) sum_{k>=0} (-1)^k a_k(nu) z^(-k)` with `a_1(nu) = (4 nu^2 - 1)/8`: `I_2(z)/I_1(z) = (1 - 15/(8z) + ...)/(1 - 3/(8z) + ...) = 1 - 3/(2z) + O(z^-2)`, so with `z = 6 beta`, `1 - I_2(z)/I_1(z) = 3/(2z) + O(z^-2) = 1/(4 beta) + O(beta^-2)`. Certified rational interval brackets (40 digits, positive Bessel series with geometric tails) verify the numerical values in checks D6-D9; monotonicity at the six sample couplings is checked exactly on the brackets D7. QED.

### 3.3 What Theorem 2 kills and does not kill

- **Kills** any attempt to obtain a `beta`-uniform positive lower bound on the frozen-environment single-link heat-bath step gap on actual 4D Wilson: at aligned environments the exact gap decays like `1/(4 beta)`, so the local update slows down at weak coupling even though the conditional measure concentrates. This extends the single-plaquette heat-bath gap to the actual 4D Wilson conditional kernel and explains the local dynamics ceiling quantitatively.
- **Does not kill** the global heat-bath or random-scan chain gap by itself. The spectral gap of a product of conditional kernels is not bounded above by one conditional kernel's gap; relating local slowdown to global mixing requires an additional argument (volume-uniform profile, canonical paths, or a direct Poincare/log-Sobolev bound). The theorem is a local-kernel theorem on the actual 4D Wilson measure, not a global spectral-gap estimate or refutation of the mass gap. It is consistent with stronger raw-link single-link Glauber gap collapse results in a different (conditional heat-bath) dynamics.

### 3.4 Relation to prior results and constants

- The single-plaquette central heat-bath spectrum `lambda_j = I_{2j+1}(2x)/I_1(2x)` and gap `1 - I_2(2x)/I_1(2x)` are re-derived from scratch in checks D1-D6. The new ingredients are the actual 4D conditional effective quaternion `B = sum B_p`, the bound `|B| <= 6`, the exact aligned value `x = 3 beta`, and the `1/(4 beta)` ordered/anti-ordered asymptotic.
- The six incident plaquettes, three-link path matrices `B_p`, and weight `(beta/2) chi_{1/2}` match the prior single-link decimation normalization; no constant is contradicted. The gluing of Theorem 1 and Theorem 2 at `beta = 1/8` is a coincidence of two independent exact formulas (`2 - 16 beta = 0` and `x = 3 beta`), not a claimed dynamical threshold.
- No inherited numerical constant (`c=1/8192`, `eps_c`, `a_*`, etc.) is used or changed; all constants in this report are exact algebraic or certified Bessel-ratio values.

---

## 4. Certified computation (companion check script)

The companion script is deterministic pure Python 3 standard library, uses only exact `Fraction`/integer arithmetic and certified positive-series rational intervals, reads no files, and uses no network. Running it produces **SUMMARY PASS=60 FAIL=0**. Sections:

- **A (quaternion conventions, gauge invariance, Hessian):** A0-A2 unit rational quaternions, inverses, trace convention; A3 exact gauge invariance of the actual `L=2` Wilson action `sum_p Re U_p` under a rational SU(2) gauge transformation (`S=145273/6615` before and after); A5 exact rational power-series check of `Re(exp(s_1 tx_1) ... exp(s_4 tx_4)) = 1 - (t^2/2)|sum s_i x_i|^2 + O(t^3)` on three noncommuting samples; A6 height-function Hessian identity `h(q exp(tu)) = h(q) cos t - <Im q,u> sin t`; A7 `Re(-exp(tx)) = -1 + t^2|x|^2/2 + O(t^4)`; A8 explicit fully frustrated Z_2 background with every plaquette `-1` on `L=2` and `L=4`.
- **B (plaquette-curl matrix M and spectrum):** B1-B5 `L=2` edge count 64, symmetry, diagonal 6, row sums 0, trace 384; B6 quadratic form `x^T M x = sum_p Omega_p^2`; B7-B12 complete rational 64-vector eigenbasis, rank 64 via exact Fraction elimination, eigenvalue multiplicities `{0:19,4:12,8:18,12:12,16:3}` scalar and x3 coloured; B13-B14 staggered field `v` on `L=2,4` satisfies `M v = 16 v` exactly and is divergence-free.
- **C (curvature spectrum):** C1 exact minimum `2 - 16 beta` at `beta = 1/8, 1/7, 1/4, 1, 5/4`; C2-C3 threshold `beta > 1/8` failure for every `rho > 0`; C4 lambda_max formula check (odd `L=3` gives 12, recorded as a spectral identity only); C5 anti-ordered curvature at `beta=1/10` is `2/5 > 0`; C6 ordered configuration curvature `2I + beta M >= 2I`; C7 full coloured K spectrum at `beta=1`.
- **D (conditional heat bath):** D1-D5 exact character series, fusion identity `sum_j c_j^2 = c_0(2x)` through degree 16, Bessel-ratio gap series, ordered-configuration series `1 - 3 beta/2 + 9 beta^3/4 - 81 beta^5/16 + ...`; D6 40-digit certified rational brackets at `beta = 1/8, 1/4, 1/2, 1, 2, 4`; D7 strict decrease over these samples; D8 `4 beta gamma` at `beta=4` in `(0.8, 1.05)` and equal to `0.989124...`; D9 `gamma(1/8) > 0.8`; D10 aligned coupling `x = 3 beta`.

---

## 5. Adversarial self-audit, scope, and limitations

1. **Actual Wilson vs Clay.** Theorems 1 and 2 are exact finite-volume statements about the actual 4D SU(2) Wilson Gibbs measure and its conditional kernels. Neither is a continuum-limit, existence, uniqueness, or mass-gap theorem. The Clay problem remains `OPEN`. No external proof claim is used.
2. **Sign and convention of the curvature criterion.** For `mu propto e^{-V} dvol`, `Gamma_2(f) = |Hess f|^2 + (Ric + Hess V)(grad f, grad f)`, so the curvature operator is `Ric + Hess V = Ric - Hess S`. At the ordered configuration `S` is maximal, `Hess S = -beta M`, hence `K = 2I + beta M > 0`; at the fully frustrated configuration `S` is minimal, `Hess S = +beta M`, hence `K = 2I - beta M` can be negative. A sign error would have reversed the location of the obstruction (ordered versus anti-ordered) without changing the spectrum of `M`. The factor `2` in `Ric = 2I` is the Ricci curvature of the unit round `S^3` (`(3-1)K = 2`); using SU(2) with a different radius rescales the threshold. The normalization `w_beta = exp((beta/2) sum chi_{1/2}) = exp(beta sum Re U_p)` is stated explicitly; in the alternative convention `exp(beta_alt sum Re tr U_p)` the threshold is `beta_alt > 1/16`.
3. **Gauge artifact check.** The negative-curvature vector is coexact (divergence-free) and orthogonal to all pure-gradient modes; `M` vanishes precisely on gradient/constant modes (kernel), while the negative eigenvalue sits in the coexact subspace. It is therefore not pure gauge and survives gauge quotienting. Checks B13-B14 verify both properties on `L=2` and `L=4`.
4. **Even-torus restriction and sharpness scope.** The fully frustrated background with all plaquettes `-1` exists on even `L` (`L^2` even in each plane); for odd `L` it is topologically impossible. Theorem 1 is stated for even `L`; we do not claim the exact fraction of odd tori. The constant `1/8` is the exact threshold at the fully frustrated critical point (`2 - 16 beta = 0`), and `2 - 16 beta` is an upper bound on the global curvature infimum. We do not prove that `CD(rho,infinity)` holds globally for all `beta < 1/8`; that global lower-bound question is left `OPEN` and is not needed for the weak-coupling obstruction.
5. **Conditional heat bath vs global dynamics.** Theorem 2 computes the exact conditional one-link kernel in a fixed environment and evaluates it at aligned environments. It does not by itself yield an upper bound on the global random-scan or systematic heat-bath spectral gap, because a single local kernel's gap is not an upper bound for the product/interacting chain gap. No global mixing or spectral-gap refutation is claimed.
6. **What remains open.** (a) Whether the actual 4D SU(2) Wilson measure satisfies any other LSI/Poincare proof route not based on pointwise positive Bakry-Emery curvature; (b) the global curvature lower bound for `beta < 1/8`; (c) any actual-Wilson mass-gap or continuum existence statement; (d) the `beta`-uniform global dynamical gap; (e) extension of the coexact-witness method to non-flat/frustrated sectors beyond the anti-ordered critical point.

---

## 6. Consumer bridges

| Result | Alternate-framework consumer | What it changes | What remains missing |
|---|---|---|---|
| Theorem 1 | Bakry-Emery / stochastic-localization / log-concave manifold methods; Brascamp-Lieb; curvature-based optimization relaxations | kills pointwise positive curvature proofs of uniform LSI/gap on actual 4D Wilson for every `beta > 1/8` on even tori; gives exact test spectrum for any proposed curvature tensor or SDP relaxation on the 4D Wilson log-density | a non-pointwise or non-curvature mechanism; global curvature for `beta < 1/8`; actual spectral gap |
| Theorem 2 | heat-bath / random-update / MCMC mixing analyses of actual 4D Wilson; local-dynamics benchmarks | exact conditional kernel in arbitrary environment, exact Bessel spectrum and gap; `1/(4 beta)` weak-coupling slowdown at aligned environments; rational benchmark table | global chain spectral gap; volume-uniform dynamics; relation to mass gap |

These results do not conflict with any prior-wave constants. They intersect constructive-QFT and exact-RG reports only at the shared actual-Wilson normalization and leave both of their open bridges untouched.

---

## 7. Files and reproducibility

- This report with integrator card and full proofs.
- Companion check script: deterministic pure-stdlib certificate script (60 PASS / 0 FAIL).
- Local output log: exact console output including `SUMMARY PASS=60 FAIL=0`.

**Final status line:** Theorem 1 `PROVED` exact curvature spectrum at the fully frustrated configuration of actual finite-volume 4D SU(2) Wilson with threshold `beta > 1/8` and horizontal staggered witness; Theorem 2 `PROVED` exact conditional single-link heat-bath spectrum and `1/(4 beta)` aligned weak-coupling gap ceiling; certified computation `PASS=60 FAIL=0`; actual 4D SU(2) Wilson mass gap, continuum existence and Clay remain `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
