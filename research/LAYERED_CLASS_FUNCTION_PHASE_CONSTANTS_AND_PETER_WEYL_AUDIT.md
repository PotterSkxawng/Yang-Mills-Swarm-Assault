# Exact phase-selection constants for layered class-function separators: latent posterior factor, single-link convolution norm, and a finite-group audit of the n'-link response bound

## Integrator card

- **Exact claims and labels.**
  1. `PROVED` (constrained pure-link layered class; compact group G including SU(2); real central mean-zero g with v = E g^2 > 0 and Gmax = ||g||_inf < infinity; 0 < m Gmax < 1): in the full-support latent-tau layered measure, for every cube V_x and every local product-Haar/Peter-Weyl basis mode phi supported inside V_x, the conditional expectation has the parity-decomposed form P_x phi = m^{|T|} (prod_t kappa_{|T_t|}(delta_t)) (tensor_{l in T} R_g phi_l)(D_l), with kappa_even = 1, kappa_odd = delta_t = (Z_{t,+} - Z_{t,-})/(Z_{t,+} + Z_{t,-}); the squared norm is bounded by m^2 Lambda(g)^2 rho_K(g,m), where
     Lambda(g) = max_rho |c_rho| / d_rho is the single-link convolution operator norm on L^2(G), and
     rho_K(g,m) = E[(E[tau_t | exterior non-hit lines])^2] is an explicit exact rational function in the sign-character case, with K = M^2 - n'^2 >= 240 in every legal geometry.
  2. `PROVED` (same class): fine-scale local Poincare inequality
     E_{n'}(f) >= (1 - m^2 Lambda(g)^2 rho_K(g,m)) Var(f) >= (1 - m^2 Lambda(g)^2) Var(f),
     hence BP_loc(n', varpi) holds with the geometry-specific rate varpi_K(g) = 1 - m^2 Lambda(g)^2 rho_K(g,m) and with the uniform-in-geometry rate 1 - m^2 Lambda(g)^2, including arbitrary real SU(2) class functions. For a sign character, Lambda = 1 and the valid rates are 1 - m^2 rho_K (for example 1 - (1/4)(2/5) = 9/10 at K = 2, m = 1/2, and 1 - (1/4)(0.99999999999999985) = 0.75000000000000004 at K = 240, m = 1/2), strictly weaker than the inherited 1 - m^4 = 15/16.
  3. `COUNTEREXAMPLE` (exact rational, model class): the inherited phase-selection bound ||P_x phi||^2 <= m^4 is false. Exact raw enumeration and closed formula give ||P_x phi||^2 = m^2 rho_K = 1/10 > 1/16 at K = 2, m = 1/2, and m^2 rho_240 = 0.249999999999999963 at the minimal legal geometry (b, n0, L0) = (2, 2, 8). Exact rational values rho_K(1/2, 1/2) = 1/4, 2/5, 29/56, 124/205, 10942/14965, 7990648/9820033 for K = 1, 2, 3, 4, 6, 8; rho_240 has exact 5577-digit numerator and denominator and decimal 0.9999999999999998527245960457516558.
  4. `COUNTEREXAMPLE` (exact rational, model class): the concurrent n'-link response parameter beta_{n'}(g) = max_rho |c_rho| / d_rho^{(n'+1)/2} is not the operator norm of the n'-link response map for n' > 1. For the two-dimensional irreducible real character of D8 and n' = 2, each individual chain product mode has response norm squared 1/8, but the two intermediate-index modes have identical images and their coherent sum (the normalized matrix coefficient of the product, norm 1) has response norm squared 1/4 = (1/d)^2 > 1/8. The exact operator norm is Lambda(g) = max_rho |c_rho| / d_rho for every n' >= 1. The same concurrent table also uses m = 1/2 with Gmax = 2, which violates the required strict positivity condition m Gmax < 1; our table uses legal interior parameters (for example m = 1/4 for Gmax = 2).
  5. `PROVED` (exact certified finite-group/compact-group table): exact values of (Gmax, v, Lambda) and legal sample (m, varpi = 1 - (m Lambda)^2) for Z2 sign, Z3 Re chi_1, Z4 Re chi_1, S3 sign, S3 standard 2D, S3 mixed non-character std + (1/2) sign, D8 sign, D8 2D, Q8 2D, Q8 1D, A4 3D, binary tetrahedral 2T fundamental, SU(2) fundamental/adjoint/spin-3/2 characters, and U(1) cos(k theta). All finite-group character values are certified by exact convolution identities C_g^2 = (1/d) C_g, trace C_g = d; the S3 mixed case is certified by exact character inversion and Parseval.
  6. `OPEN` (live global BP_loc status): a gauge-invariant local Z2 thin-rectangle Wilson loop in the minimal legal geometry has single-cube projection norm squared m^2 rho_240 > m^4, but its global quotient is E_{n'}(f)/Var(f) = 549/256 = 2.14453125 > 1 (exact), so this loop does not refute the BP_loc inequality at rate 1 - m^4. Whether the inherited statement BP_loc(n', 1 - m^4) is true remains OPEN; its published proof is invalid because it relies on the false m^4 phase bound. The valid replacement proved here is 1 - m^2 Lambda^2 rho_K.
  7. `OPEN` (actual Wilson): actual finite-beta 4D SU(2) Wilson E, FVC, (H1), (H2)_diag, BP_loc, block-spin split, mass gap and Clay status are unchanged. Every new theorem is a constrained pure-link layered statement or an exact finite/compact operator-algebra computation.
- **Scope.** Full-support latent-tau layered pure-link measures on the 4D torus (independent time slices, no temporal plaquettes), compact groups G with Haar probability, real central mean-zero g, 0 < m ||g||_inf < 1; exact finite-group and SU(2) class computations; no actual finite-beta 4D Wilson theorem.
- **Constants.** Lambda(chi_2 on Q8/S3/D8/2T/SU(2) fundamental) = 1/2; Lambda(A4 3D) = 1/3; Lambda(sign) = 1; Lambda(SU(2) adjoint) = 1/3; Lambda(SU(2) spin-3/2) = 1/4; Lambda(U(1) cos) = 1/2; rho_240(1/2, 1/2) = 0.9999999999999998527245960457516558; K >= 240; corrected sign-character rate 1 - m^2 rho_K; witness 1/10 > 1/16; D8 audit beta_2^2 = 1/8 < Lambda^2 = 1/4; gauge-invariant loop quotient 2.14453125.
- **Files.** REPORT.md (this file), checks.py (pure Python 3 stdlib, deterministic), checks.log (194 PASS / 0 FAIL, exit 0), results.json (machine-readable table and constants), probe_phase.py (auxiliary exact probe).
- **One-line public summary.** Exact phase-selection computation for layered nonabelian separators: the latent-posterior factor replaces m^4 by m^2 Lambda(g)^2 rho_K(g,m), yields a valid BP_loc rate for all real class functions and SU(2) classes, supplies exact finite/compact constants, and audits the n'-link response bound with an exact D8 counterexample.
- **Opening exploited.** The inherited layered phase-selection proof of BP_loc(n', 1 - m^4) for sign characters and its explicitly open extension to arbitrary real class functions via convolution-operator norms; independent exact computation of the posterior factor, the single-link convolution norm, the finite/compact class-function table, and the n'-link response norm.
- **Ledger item moved.** C08-L3 (nonabelian layered separators for real class functions/SU(2) classes), with secondary C08-L2 (BP_loc margins) and C08-L7 (separator constants): the phase-selection constant is now an exact table over finite groups, 2T subset SU(2), SU(2) and U(1) classes; the valid BP_loc rate is corrected to 1 - m^2 Lambda(g)^2 rho_K(g,m); the n'-link response bound beta_{n'} and the illegal parameter row are corrected; actual-Wilson targets remain OPEN.

---

## 1. Setting and inherited phase-selection claim

Let G be a compact group with Haar probability measure and let g: G -> R be a real central (class) function with mean zero, variance v = E g^2 > 0 and Gmax = ||g||_inf < infinity. Fix 0 < m < 1/Gmax, b = 2^k >= 2, n0 >= 2, even L0 >= 2 n0 + 4, M = b L0 and n' = b n0. On Lambda_M^4, direction-1 lines l_{y,t} are indexed by y in (Z_M)^2 and t in Z_M. Each time slice t is independent: draw tau_t in {+1, -1} uniformly; conditional on tau_t, draw sigma_{y,t} in G independently with density (1 + tau_t m g(h)) dHaar(h); conditional on sigma_{y,t}, draw the M links on line l_{y,t} i.i.d. Haar conditioned on ordered product sigma_{y,t}. All other spatial links and all temporal links are i.i.d. Haar; there are no temporal plaquettes. Every box of side <= M/2 meets each line in a proper subset of its M links and therefore has product-Haar marginal. Write K = M^2 - n'^2 for the number of lines in one time slice not met by a cube V_x of side n'. In every legal geometry K >= 16^2 - 4^2 = 240 (minimum at b = 2, n0 = 2, L0 = 8).

The inherited phase-selection lemma asserted that a product-Haar basis mode phi with support A satisfies: if V_x intersects A, either P_x phi = 0, or A cap V_x is exactly a union of full inside segments of the cube on a nonempty even set T of direction-1 lines and ||P_x phi||^2 = m^{2|T|} <= m^4. That omitted the exterior sum over non-hit lines.

## 2. Exact posterior-parity factor and counterexample to m^4

### 2.1 Exact conditional density

Fix one time slice t meeting V_x, let H_t be its n'^2 hit lines and K_t = M^2 - n'^2 non-hit lines. For a hit line l write sigma_l = P_l D_l with P_l the product of the n' inside links and D_l the product of the M - n' exterior links. Define
Z_{t,+} = prod_{l in K_t} (1 + m g(sigma_l)), Z_{t,-} = prod_{l in K_t} (1 - m g(sigma_l)), delta_t = (Z_{t,+} - Z_{t,-}) / (Z_{t,+} + Z_{t,-}).

**Theorem 1 (`PROVED`).** Conditional on all outside links, the interior direction-1 density relative to product Haar factorizes over time slices as prod_t L_t, with
L_t = sum_{T subset H_t} m^{|T|} kappa_{|T|}(delta_t) prod_{l in T} g(P_l D_l), kappa_even(delta) = 1, kappa_odd(delta) = delta.
Every other interior link has free Haar law.

*Proof.* After averaging tau_t, the density of all line holonomies relative to product Haar on the lines is
rho = (1/2)[ prod_{H_t}(1 + m g(P_l D_l)) prod_{K_t}(1 + m g(sigma_k)) + prod_{H_t}(1 - m g(P_l D_l)) prod_{K_t}(1 - m g(sigma_k)) ].
Integrating over one interior product P_l gives E_{P_l} g(P_l D_l) = E g = 0, so the normalizing factor is (Z_{t,+} + Z_{t,-})/2. Expanding the two hit products and collecting the coefficient of prod_{l in T} g(P_l D_l) yields m^{|T|} (Z_{t,+} + (-1)^{|T|} Z_{t,-})/(Z_{t,+} + Z_{t,-}), which is m^{|T|} for even |T| and m^{|T|} delta_t for odd |T|. qed.

The inherited odd-T cancellation is therefore false: non-hit lines force the parity of the exterior subset to equal |T| mod 2, producing the odd sum (Z_{t,+} - Z_{t,-})/2 instead of the even normalizer. For general g, delta_t is the exact latent-tau posterior bias E[tau_t | exterior non-hit holonomies] under the exterior marginal.

### 2.2 Sign-character posterior factor rho_K

For a sign character g = chi in {+1, -1}, the K non-hit line values y_i = chi(sigma_i) are independent given tau with P(y_i | tau) = (1 + tau m y_i)/2. With k plus signs among the K lines,
W_{+,k} = (1 + m)^k (1 - m)^{K-k}, W_{-,k} = (1 - m)^k (1 + m)^{K-k}, Z_k = (W_{+,k} + W_{-,k})/2, O_k = (W_{+,k} - W_{-,k})/2,
rho_K(chi, m) = E[delta_out^2] = (1/2^K) sum_{k=0}^K binom(K, k) O_k^2 / Z_k.
This is an exact rational function of m. Monotonicity in K follows from the martingale identity E[(E[tau | Y_1,...,Y_K])^2] = E[(E[tau | Y_1,...,Y_{K-1}])^2] + E[Var(E[tau | Y_1,...,Y_K] | Y_1,...,Y_{K-1})], and rho_1 = m^2.

At m = 1/2 exact values are rho_1 = 1/4, rho_2 = 2/5, rho_3 = 29/56, rho_4 = 124/205, rho_6 = 10942/14965, rho_8 = 7990648/9820033. For K = 240, rho_240 has exact numerator and denominator of 5577 digits and decimal 0.9999999999999998527245960457516558. The inherited two-line toy had both lines hit by the cube (K = 0 exterior lines), while the one-non-hit-line case K = 1 is the degenerate point where rho_1 = m^2 and m^2 rho_1 = m^4; neither detects the posterior factor. Every legal cube slice has K >= 240.

### 2.3 Exact counterexample and raw enumeration

For a basis mode phi carried by chi on all n inside links of one hit line (one time slice), Theorem 1 gives P_x phi = m delta_t chi(D) outside-support factor, hence ||P_x phi||^2 = m^2 rho_K. At m = 1/2, K = 2 this is (1/4)(2/5) = 1/10 > 1/16 = m^4. Raw enumeration over all 2^16 link configurations of the four-line length-four line model (M = 4, n = 2, K = 2) independently gives exactly 1/10, matching the formula. At the minimal legal geometry (b = 2, n0 = 2, L0 = 8, M = 16, n' = 4, K = 240), m^2 rho_240 = 0.249999999999999963 > 1/16.

Thus the inherited Lemma 2.3 and its use to prove BP_loc(n', 1 - m^4) are invalid. The non-gauge-invariant open-segment mode refutes the phase lemma, not the global BP_loc inequality itself. A gauge-invariant local Z2 thin-rectangle Wilson loop (support: two parallel direction-1 segments of length n' separated by one transverse link, so in the abelian group the loop character is the product of the two segment characters) has, at the minimal legal geometry:
- single-side matched cubes (one long side inside the cube, the other outside): 2 n'^2 = 32 cubes, each with ||P_x f||^2 = m^2 rho_240 > m^4;
- both-side matched cubes: n'^2(n' - 1) = 48 cubes, each with ||P_x f||^2 = m^4;
- total cube neighborhood size N_B = n'^2(2n' - 1)(n' + 1) = 560, so N_B / n'^4 = 35/16 = 2.1875.
Its exact global quotient is E_{n'}(f)/Var(f) = 35/16 - [2(1/4)rho_240 + 3(1/16)]/16 = 2.14453125 > 1. Hence this gauge-invariant loop does not refute the BP_loc inequality at rate 1 - m^4. Whether the global statement BP_loc(n', 1 - m^4) survives remains OPEN; the valid replacement established next is weaker.

## 3. Single-link convolution norm Lambda(g) and valid BP_loc theorem

### 3.1 Exact response norm of a class function on n' links

For a real central g, Peter-Weyl expansion gives g = sum_rho c_rho chi_rho with c_rho = E[g conj(chi_rho)], Parseval v = sum_rho |c_rho|^2, and convolution
(C_g h)(D) = E_P[g(P D) h(P)]
acts on every matrix coefficient of an irreducible representation rho as the scalar c_rho / d_rho. Therefore the single-link convolution norm is
Lambda(g) := ||C_g||_{L^2(G) -> L^2(G)} = max_rho |c_rho| / d_rho <= sqrt(v) <= Gmax, and m Lambda(g) < 1.

**Lemma 2 (`PROVED`).** Let R_g: L^2(G^{n'}) -> L^2(G) be the n'-link response
(R_g phi)(D) = E_{U_1,...,U_{n'}}[conj(phi(U_1,...,U_{n'})) g(U_1 ... U_{n'} D)].
Then ||R_g|| = Lambda(g) = max_rho |c_rho| / d_rho, independent of n' >= 1.

*Proof.* For fixed D and phi, write h(P) = E[phi(U_1,...,U_{n'}) | U_1 ... U_{n'} = P]. Then ||h||_2 <= ||phi||_2 (conditional expectation is an orthogonal projection) and (R_g phi)(D) = (C_g h)(D) up to complex conjugation, giving ||R_g phi||_2 <= Lambda(g) ||phi||_2. Conversely, for any irreducible rho and normalized matrix coefficient f(P) = sqrt(d_rho) rho_{11}(P) (||f||_2 = 1 on G, hence also on G^{n'} by composing with the product map), one has h = f and C_g f = (c_rho / d_rho) f; choosing rho maximizing |c_rho|/d_rho gives equality. qed.

*Audit of the n'-link response parameter beta_{n'}.* A concurrent calculation treats a fixed chain product mode phi_{a0,...,a_{n'}}(U) = d^{n'/2} rho_{a0 a1}(U_1) ... rho_{a_{n'-1} a_{n'}}(U_{n'}) and obtains image norm squared |c_rho|^2 d^{-(n'+1)} = beta_{n'}(g)^2 (with beta_{n'} = max |c_rho| / d^{(n'+1)/2}), then asserts this is the operator norm. That is not the operator norm for n' > 1: for fixed outer indices (a0, a_n'), all d^{n'-1} intermediate-index modes have the same output matrix coefficient and add coherently. Their sum is the normalized product matrix coefficient with response norm squared |c_rho|^2 / d^2, larger by the factor d^{n'-1}. Exact D8 verification (section 5) gives chain image norm squared 1/8, coherent sum norm squared 1/4 = (1/2)^2, so beta_2^2 = 1/8 is false and the correct norm is Lambda^2 = 1/4. The weaker response rate 1 - m^2 beta_{n'}^2 is not justified by the phase-selection operator bound; the valid rate is 1 - m^2 Lambda(g)^2 rho_K(g,m). In addition, any table row with Gmax = 2 and m = 1/2 has m Gmax = 1 and is outside the positive-density domain 0 < m Gmax < 1.

### 3.2 BP_loc theorem

**Theorem 3 (`PROVED`; arbitrary real class functions and SU(2) classes).** In the latent-tau layered measure of section 1, for every compact group G, every real central mean-zero g with 0 < m Gmax < 1, and every real gauge-invariant local f supported in a box of side <= M/2,
E_{n'}(f) >= (1 - m^2 Lambda(g)^2 rho_K(g,m)) Var(f) >= (1 - m^2 Lambda(g)^2) Var(f).
Equivalently BP_loc(n', varpi) holds with varpi = 1 - m^2 Lambda(g)^2 rho_K(g,m) >= 1 - m^2 Lambda(g)^2 and contraction exponent varpi n'^4 / M^4.

*Proof.* Expand f in the product-Haar orthonormal Peter-Weyl basis on its support box B (valid because B has product-Haar marginal). For a cube V_x, split f = f_out + f_in in modes disjoint from or meeting V_x; P_x f = P_x f_in and ||f - P_x f||^2 = ||f_in||^2 - ||P_x f_in||^2 because P_x is an orthogonal conditional expectation. Fix a basis mode phi in W_x. By Theorem 1, its interior integral against the density is nonzero only on hit lines where phi_in carries the Fourier support of g on all n' inside links, and equals m^{|T|} (prod_t kappa_{|T cap H_t|}(delta_t)) tensor_{l in T} R_g phi_l(D_l) times the exterior factor. The factors delta_t are functions of the non-hit line holonomies in slice t; the exterior segments D_l are proper-subset products on hit lines and are i.i.d. Haar independent of delta_t and of each other. Also E[delta_t^2] = rho_K(g,m) for each touched slice and is at most 1. Since |T| >= 1, m Lambda < 1 and rho_K <= 1,
||P_x phi||^2 <= (m Lambda)^{2|T|} rho_K^{o(T)} <= max(m^2 Lambda^2 rho_K, m^4 Lambda^4) = m^2 Lambda^2 rho_K,
where the last identity uses rho_K >= rho_1 = m^2 v >= m^2 Lambda^2, so m^2 Lambda^2 rho_K >= m^4 Lambda^4. Images for distinct T are orthogonal exterior sectors, so summing over modes gives ||P_x restricted to W_x||^2 <= m^2 Lambda(g)^2 rho_K(g,m) =: kappa. Therefore E_{n'}(f) >= (1 - kappa) n'^{-4} sum_x ||f_in^x||^2. Every fixed link lies in exactly n'^4 translated cubes, so every nonconstant mode support A is met by at least n'^4 cubes; hence n'^{-4} sum_x ||f_in^x||^2 >= sum_phi |c_phi|^2 = Var(f). The spectral power form follows from 0 <= P_x <= 1 and <f,(I-K)f> = (n'^4/M^4) E_{n'}(f). qed.

*Sharpness of the single-cube ceiling.* For sign characters, the full-segment single-line mode attains ||P_x phi||^2 = m^2 rho_K; by martingale convergence rho_K -> 1 as K -> infinity (take L0 -> infinity with n0, b fixed), so the per-cube ceiling rises to m^2, not m^4. The global BP_loc quotient is smaller because of geometric cube-counting (as the Z2 loop calculation shows), so we do not claim that the BP_loc rate 1 - m^2 Lambda^2 is globally sharp; we claim only the exact cube-operator ceiling and the valid bound for the global quotient.

## 4. Certified table for finite groups, binary tetrahedral 2T, SU(2) and U(1)

All entries are exact. Finite-group real characters are certified by exact convolution matrix identities C_g^2 = (1/d) C_g and trace C_g = d, which prove ||C_g|| = 1/d for a real symmetric convolution matrix (eigenvalues 0 and 1/d). The non-character S3 mixed class function g = chi_std + (1/2) sign is certified by exact Fourier decomposition c = (0, 1/2, 1), inversion and Parseval v = 5/4. The 24-element binary tetrahedral group 2T is constructed as the scaled quaternion subgroup {+-1, +-i, +-j, +-k} union {(+-1 +- i +- j +- k)/2}; its fundamental character g(q) = 2 Re(q) is certified with d = 2 and Lambda = 1/2. SU(2) characters chi_n(theta) = sin((n+1)theta)/sin(theta), n = 2j >= 1, satisfy E chi_n chi_m = (2/pi) int_0^pi sin((n+1)theta) sin((m+1)theta) dtheta = delta_nm, Gmax = chi_n(0) = n+1, v = 1, c_n = 1, Lambda = 1/(n+1). U(1) has g = cos(k theta), Gmax = 1, v = 1/2, Fourier coefficients 1/2 at +-k, Lambda = 1/2.

| Group / real class function g | Gmax | v | Lambda | sample m | uniform varpi = 1 - (m Lambda)^2 |
|---|---:|---:|---:|---:|---:|
| Z2 sign | 1 | 1 | 1 | 1/2 | 3/4 |
| Z3 Re chi_1 | 1 | 1/2 | 1/2 | 1/2 | 15/16 |
| Z4 Re chi_1 | 1 | 1/2 | 1/2 | 1/2 | 15/16 |
| S3 sign | 1 | 1 | 1 | 1/2 | 3/4 |
| S3 standard 2D | 2 | 1 | 1/2 | 1/4 | 63/64 |
| S3 mixed std + (1/2) sign | 5/2 | 5/4 | 1/2 | 1/4 | 63/64 |
| D8 sign | 1 | 1 | 1 | 1/2 | 3/4 |
| D8 2D | 2 | 1 | 1/2 | 1/4 | 63/64 |
| Q8 2D | 2 | 1 | 1/2 | 1/4 | 63/64 |
| Q8 1D-x | 1 | 1 | 1 | 1/2 | 3/4 |
| A4 3D | 3 | 1 | 1/3 | 1/6 | 323/324 |
| 2T fundamental (in SU(2)) | 2 | 1 | 1/2 | 1/4 | 63/64 |
| SU(2) fundamental (spin 1/2) | 2 | 1 | 1/2 | 1/4 | 63/64 |
| SU(2) adjoint (spin 1) | 3 | 1 | 1/3 | 1/6 | 323/324 |
| SU(2) spin 3/2 | 4 | 1 | 1/4 | 1/8 | 1023/1024 |
| U(1) cos(k theta) | 1 | 1/2 | 1/2 | 1/2 | 15/16 |

Geometry-specific corrected constants for the sign character at m = 1/2: K = 2 gives varpi_K = 1 - (1/4)(2/5) = 9/10; K = 8 gives 7822371/9820033 = 0.796572781375; K = 240 gives 0.75000000000000004 (rounding of 1 - (1/4) rho_240). The uniform lower bound 3/4 holds in every legal geometry, matching the large-K limit.

## 5. Exact D8 audit and gauge-invariant loop arithmetic

For D8 elements (t, k) = r^k s^t with multiplication (t1, k1)(t2, k2) = ((t1+t2) mod 2, (k1 + (-1)^{t1} k2) mod 4), the 2D orthogonal representation R = [[0, -1], [1, 0]], S = diag(1, -1), rho(t, k) = R^k S^t has integer entries, is a homomorphism, satisfies rho rho^T = I, and trace rho = chi_2 (values 2, 0, -2, 0 on rotations and 0 on reflections). On L^2(D8^2), the normalized product basis modes phi_k(U1, U2) = 2 rho_{0k}(U1) rho_{k0}(U2), k = 0, 1, have norm 1. Exact averages over all 64 pairs (U1, U2) give:
- ||R_g phi_0||^2 = ||R_g phi_1||^2 = 1/8 = beta_2^2;
- R_g phi_0 = R_g phi_1 identically on D8 (rank-one coherent channel);
- f_sum = sqrt(2) rho_{00}(U1 U2) = (1/sqrt(2))(phi_0 + phi_1) has norm 1 and ||R_g f_sum||^2 = 2 * (1/8) = 1/4 = Lambda^2.
Thus the exact operator norm is 1/2, not 1/(2 sqrt(2)), and beta_2^2 = 1/8 understates it by the factor d = 2. The same multiplicity count d^{n'-1} applies for every n' >= 2 and every irrep of dimension d > 1 (including SU(2) fundamental), so Lambda(g) = max |c_rho|/d_rho is the exact norm.

For the gauge-invariant Z2 thin-rectangle loop in the minimal legal geometry (n' = 4, M = 16, K = 240, m = 1/2), exact counts are: 32 single-side matched cubes with projection norm squared (1/4) rho_240; 48 both-side matched cubes with projection norm squared 1/16; N_B = 560 cubes meeting the support; E/Var = 35/16 - (32(1/4)rho_240 + 48/16)/256 = 2.14453125. This confirms both the failure of the per-cube m^4 bound on a gauge-invariant local function and the absence of a global counterexample to BP_loc at rate 1 - m^4 from this loop.

## 6. Reproducible certified checks

Run from the report directory:
    python3 checks.py
It writes checks.log and results.json and exits 0 on success. Final log: 194 PASS / 0 FAIL.

Sections:
- A (posterior and erratum): exact rho_K for K = 1, 2, 3, 4, 6, 8; monotonicity; exact rho_240 (5577-digit numerator/denominator; decimal printed); K >= 240 over 48 legal geometry rows; raw 65536-configuration enumeration reproducing 1/10 = m^2 rho_2; gauge-invariant loop counts and E/Var = 2.14453125.
- B (finite groups): group axioms; class-function/mean/Gmax/v checks; exact convolution identities C_g^2 = (1/d) C_g, trace = d for S3 sign/std, D8 sign/2D, Q8 2D/1D, A4 3D, 2T fundamental; exact S3 mixed character inversion and Parseval.
- C (SU(2) and U(1)): exact character orthogonality E chi_n chi_m = delta_nm for n, m = 1..4; Gmax = n+1, v = 1, Lambda = 1/(n+1) for spin 1/2, 1, 3/2; U(1) cosine values.
- D (generalized rates): legal m, Lambda^2 <= v <= Gmax^2, m Lambda < 1, 0 < varpi < 1, table computations, corrected K-specific Z2 constants.
- F (n'-link response audit): D8 representation homomorphism/orthogonality/trace; chain image norms 1/8; coincident images; coherent norm 1/4; illegal m = 1/2 with Gmax = 2 flagged.

No external code or unlicensed material was copied. Inputs are the inherited layered phase-selection proof and the concurrent Peter-Weyl response note (credited as opening/seed and independently audited); no external result supplies any actual-Wilson bridge estimate.

## 7. Credits, scope and final labels

- `PROVED`: Theorem 1 (exact posterior-parity conditional density), Lemma 2 (exact single-link convolution response norm Lambda(g) = max |c_rho|/d_rho), Theorem 3 (valid BP_loc rate 1 - m^2 Lambda(g)^2 rho_K(g,m) >= 1 - m^2 Lambda(g)^2 for arbitrary real class functions and SU(2) classes), all finite/compact table values, D8 character/convolution identities, gauge-invariant loop quotient.
- `COUNTEREXAMPLE` (constrained layered model class, exact rational): inherited phase-selection bound ||P_x phi||^2 <= m^4; concurrent n'-link response bound beta_{n'}^2 = |c_rho|^2/d^{n'+1} as an operator norm for n' > 1; the illegal parameter combination m = 1/2 with Gmax = 2 in the concurrent table.
- `OPEN`: global validity of BP_loc(n', 1 - m^4) (proof invalid; statement not refuted); sharp global BP_loc spectral constant for the latent-tau layered model; actual finite-beta 4D SU(2) Wilson E, FVC, (H1), (H2)_diag, BP_loc, block-spin split, mass gap and Clay status; no actual-Wilson theorem is claimed.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
