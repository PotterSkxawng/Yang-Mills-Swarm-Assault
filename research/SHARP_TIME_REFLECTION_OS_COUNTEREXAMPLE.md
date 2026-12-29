# Sharp-time fields vs. reflection positivity and OS reconstruction: an exact obstruction in the free massive scalar and a leaf-scope correction

**Scope.** This report studies the "sharp-time / spatial-coincidence fields" input used in all-field Wightman reconstruction for the 4D SU(2) Wilson programme. It proves exact model-class theorems for the massive free 4D scalar Fock theory (an Osterwalder-Schrader/Wightman theory), supplies certified rational-interval lower bounds, and states a correction to the scope of the corresponding proof-DAG leaf. It proves **no** new 4D SU(2) Wilson theorem and refutes no actual-Wilson input: actual 4D SU(2) Wilson existence, Wightman reconstruction, contact extension, mass gap, and the Clay problem remain **OPEN**. No model-class result is promoted to actual Wilson.

## 1. Bottom line

- **Sharp-time threshold theorem (model class).** In the massive free 4D scalar theory of mass `m>0` (which satisfies reflection positivity, full O(4) covariance, exponential clustering, unique vacuum, and mass gap `m`), the elementary time-zero field `phi(0,g)` exists as an essentially self-adjoint operator-valued distribution on `S(R^3)` for every real test `g`. For **every** Wick power `:phi^k:` with `k >= 2`, the sharp-time vector `:phi^k:(delta_0 (x) g) Omega` has **infinite Fock norm** for every nonzero `g in S(R^3)`; explicit certified lower bounds grow linearly in the momentum cutoff `R`. The first composite fails: there is a sharp dichotomy between `k=1` (exists) and `k>=2` (does not exist).
- **Momentum and stress descendants.** For `pi = d_0 phi`, the sharp-time vector `:pi^2:(delta_0 (x) g) Omega` diverges like `R^3`; the free energy density `T_00 = (1/2)(:pi^2: + sum_i :(d_i phi)^2: + m^2 :phi^2:)` diverges like `R^5` (no cancellation). The dimension-4 curvature density `O_s` in the scalar dictionary of the reconstruction theorem is a composite of the same type.
- **Sharp robustness - no reflection-positivity/OS violation.** The counterexample theory is a genuine OS/Wightman theory: there is no RP/OS violation in it, and no weaker axiom set repairs the failure. The obstruction is a UV/domain obstruction (a positive-definite sharp-time kernel whose smeared norm is `+infty`), not a failure of reflection positivity. OS/Wightman axioms + E1 + E4 + unique vacuum + spectral gap do **not** imply sharp-time operator fields for composites.
- **Leaf-scope correction.** The Wightman axioms used in the reconstruction theorem concern operator-valued tempered distributions on the full four-dimensional Schwartz space `S(R^{4n})`; individual sharp-time operator fields are not among them. The reconstruction theorem itself explicitly proves neither a restriction across spatial coincidences nor the existence of individual sharp-time operator fields (`sec10.tex:560-583`). The first clause (equal-time restriction/contact values across spatial coincidences) is the genuine open input; the second clause (sharp-time operator fields) is an extra non-axiomatic regularity property, refuted for composites in the basic OS model. The leaf should therefore be split into a contact-extension leaf (open) and a sharp-time-operator leaf (over-coupled / refuted for composites in the model class).

## 2. Setup and exact formulas

Mass `m>0`, dispersion `omega_p = sqrt(|p|^2+m^2)`, free Fock space with `[a_p,a_q^†] = delta^3(p-q)` and vacuum `Omega`. With `d Pi(p) = d^3p/((2 pi)^{3/2} sqrt(2 omega_p))` and `d mu(p) = d^3p/((2 pi)^3 2 omega_p)`, the field is
`phi(t,x) = int d Pi(p) (a_p e^{-i omega_p t + i p.x} + a_p^† e^{i omega_p t - i p.x})`,
with equal-time two-point kernel `G_m(x-y) = int d^3p/((2 pi)^3 2 omega_p) e^{ip.(x-y)} ~ 1/(4 pi^2 |x-y|^2)` as `x -> y`. This free theory satisfies OS E0-E4, unique vacuum, and mass gap `m`.

For a spatial test `g in S(R^3)` with Fourier transform `g_hat(P) = int e^{-iP.x} g(x) d^3x`, set `f = delta_0 (x) g` (sharp time). Then `f_hat(E,P) = g_hat(P)`.

**Theorem 1 (sharp-time threshold).**
(a) For real `g in S(R^3)`,
`||phi(0,g) Omega||^2 = int d^3p |g_hat(p)|^2/((2 pi)^3 2 omega_p) <= ||g||_2^2/(2m) < infty`;
`phi(0,g)` is a Segal field `a(h_g)+a(h_g)^*` with `h_g(p)=g_hat(p)/((2 pi)^{3/2} sqrt(2 omega_p))`, essentially self-adjoint on the finite-particle domain. For `g(x)=e^{-|x|^2/2}`, `||phi(0,g)Omega||^2 <= pi^{3/2}/2 = 2.784164...`.

(b) For every integer `k >= 2` and every nonzero `g in S(R^3)`,
`|| :phi^k: (delta_0 (x) g) Omega ||^2 = k! int_{p_1,...,p_k} prod d mu(p_i) |g_hat(p_1+...+p_k)|^2 = +infty`.
More precisely, for every `rho>0` and `R >= 2m+rho+(k-2)`,
`|| :phi^k: (delta_0 (x) g) Omega ||^2 >= k! c_m^{k-2} · R/(432 pi^5) · int_{|P|<=rho} |g_hat(P)|^2 d^3P`, with `c_m = 1/(12 pi^2 sqrt(m^2+1))` (`k=2`: coefficient `R/(216 pi^5)`).

*Proof.* `:phi^k:(x)Omega = (phi^+(x))^k Omega` with `phi^+(x) = int d Pi(p) e^{ip.x} a_p^†`. For `f = delta_0 (x) g`, the state is `int prod d Pi(p_i) g_hat(sum p_i) a_{p_1}^†...a_{p_k}^† Omega`; Wick's theorem and `d Pi(p)^2 = d mu(p)` give the displayed norm formula. For `k>=2`, insert `1 = int d^3P delta^3(P-sum p_i)`, resolve the last two momenta into `p_{k-1}=K+Q/2, p_k=-K+Q/2` with `Q=P-p_1-...-p_{k-2}`, and restrict the nonnegative integrand to `|P|<=rho`, `|p_i|<=1` (`i<=k-2`), `|K|<=R`. Then `|Q|<=rho+(k-2)=:sigma`, `omega_{K±Q/2} <= m+R+sigma/2`, and `int_{|p|<=1} d mu(p) >= (4 pi/3)/((2 pi)^3 · 2 sqrt(m^2+1)) = c_m`. Using `R^3/(R+c)^2 >= (4/9)R` for `R>=2c` with `c=m+sigma/2`, and `(1/(4(2 pi)^6))·(4 pi/3)·(4/9) = 1/(432 pi^5)`, gives the bound; it tends to `+infty` linearly in `R`. ∎

For `m=1, rho=1/2, g=e^{-|x|^2/2}`: `G_rho := int_{|P|<=1/2}|g_hat|^2 d^3P >= (4 pi^4/3)e^{-1/4} = 101.149702...`, and the lower bounds become
`k=2: R e^{-1/4}/(162 pi)`, `k=3: R e^{-1/4}/(648 sqrt2 pi^3)`, `k=4: R e^{-1/4}/(3888 pi^5)` (for `R>=5/2, 7/2, 9/2` respectively).

Certified lower bounds on `|| :phi^k: (delta_0 (x) g) Omega ||^2` (`m=1, rho=1/2`, Gaussian `g`):

| `R` | `k=2` | `k=3` | `k=4` | `k=5` |
|---:|---:|---:|---:|---:|
| 3 | 0.00459074053 | - | - | - |
| 5 | 0.00765123422 | 0.00013704297 | 3.27280978e-6 | - |
| 10 | 0.0153024684 | 0.00027408594 | 6.54561956e-6 | 1.95400097e-7 |
| 20 | 0.0306049369 | 0.00054817188 | 1.30912391e-5 | 3.90800194e-7 |
| 40 | 0.0612098737 | 0.00109634376 | 2.61824782e-5 | 7.81600388e-7 |
| 80 | 0.122419747 | 0.00219268752 | 5.23649565e-5 | 1.56320078e-6 |

**Corollary 2 (`:pi^2:` and `T_00`).** For `pi = d_0 phi`,
`|| :pi^2: (delta_0 (x) g) Omega ||^2 = (1/(2(2 pi)^6)) int d^3p d^3q omega_p omega_q |g_hat(p+q)|^2 >= m^2 R^3/(96 pi^5) · int_{|P|<=rho}|g_hat|^2` (Gaussian `m=1, rho=1/2`: `>= R^3 e^{-1/4}/(72 pi)`; values `0.0929625, 0.430382, 3.44306, 27.5444, 220.356, 1762.84` at `R=3,5,10,20,40,80`). For the energy density `T_00 = (1/2)(:pi^2: + sum_i :(d_i phi)^2: + m^2 :phi^2:)`, on `rho <= |K| <= R` the creation-creation coefficient satisfies `omega_p omega_q + p.q - m^2 >= p.q >= (3/4)|K|^2`, so
`|| T_00 (delta_0 (x) g) Omega ||^2 >= 9(R^7-rho^7)/(14336 pi^5 (m+R+rho/2)^2) · int_{|P|<=rho}|g_hat|^2` (Gaussian `m=1, rho=1/2`: `>= 3(R^7-1/128)e^{-1/4}/(3584 pi (1+R+1/4)^2)`; values `0.00251447, 0.415011, 16.3955, 588.196, 19980.3` at `R=2,5,10,20,40`, growth `~R^5`). Neither `:pi^2:` nor `T_00` has a sharp-time operator field.

The heuristic dimension count matches: in `d_s` spatial dimensions, `:phi^k:` has sharp-time short-distance singularity `|x-y|^{-k(d_s-1)}`, locally integrable iff `k(d_s-1)<d_s` (in `d_s=3`, only `k=1`).

## 3. Interpretation: sharp robustness and no reflection-positivity violation

1. **No RP/OS violation exists in the model class.** The massive free scalar is reflection positive (its positive-time covariance kernel factorizes as a positive Gram kernel) and satisfies all OS/Wightman axioms with a unique vacuum and gap `m`. The sharp-time failure is not a failure of positivity: the formal sharp-time two-point kernel `2 G_m(x-y)^2` is positive pointwise but behaves like `|x-y|^{-4}` and is not locally integrable on `R^3`; every smeared Fock norm is `+infty`.
2. **Sharp dichotomy.** The elementary field (and its derivatives at fixed time) exist as sharp-time operator-valued distributions; the first composite `:phi^2:` already fails, and all higher Wick powers, `:pi^2:`, and `T_00` fail. Adding E1, E4, a unique vacuum, or a spectral gap does not help; the failure is structural in the UV coincidence region `|K| -> infty` at fixed total momentum.
3. **Relation to the reconstruction theorem.** The reconstruction theorem constructs 4D operator-valued tempered distributions on the full Schwartz space `S(R^{4n})` (including contact extensions) satisfying the Wightman axioms; these do not include individual sharp-time operator fields. In the free theory the Wick square is such a 4D field (all Wightman functions are defined by analytic continuation, including contact boundary values), yet no sharp-time `:phi^2:` operator field exists. The two properties are independent.

## 4. Leaf-scope correction

The proof-DAG leaf "sharp-time / spatial-coincidence fields" is an open input on the edge from frame covariance to all-field Wightman reconstruction. The results above show that this leaf conflates two different assertions:

- **Sharp-time operator fields.** Not a Wightman axiom; false for all composites in the basic OS model (Theorem 1, Corollary 2); cannot be a consequence of OS/Wightman + E1 + E4 + unique vacuum + gap. It should be removed as a load-bearing input.
- **Restriction across spatial coincidences / contact values.** This is the genuine content of the reconstruction theorem's disclaimer (`sec10.tex:560-583`) and remains **OPEN**. (Zero-diagonal tests cannot determine contact extensions: a distribution supported on a coincidence diagonal annihilates every test vanishing to all orders there.)

**Minimal repair.** Replace the leaf by a contact-extension leaf ("equal-time restriction / contact values across spatial coincidences", open) and record "existence of individual sharp-time operator fields" only as an additional, strictly stronger regularity hypothesis, refuted for composites in the model class. The number of open leaves in the existence bundle is unchanged; the content and label of the leaf change. No actual-Wilson existence, reconstruction, or gap claim is affected.

## 5. Certified checks and reproducibility

The companion checker (pure Python 3 standard library, deterministic, exact `Fraction` arithmetic and rational interval enclosures) reports **45 PASS / 0 FAIL / 45 TOTAL**: source anchors for the reconstruction theorem and leaf statements; certified enclosures of `pi` (Machin's formula with exact alternating-series remainder), `e`, `e^{-1/4}`, and `sqrt(2)`; exact symbolic identities for every prefactor; exact finite-mode Fock-space checks of the `k!` Wick combinatorial identity for `k=1..4`; certified lower-bound tables for `:phi^k:` (`k=2..5`), `:pi^2:`, and `T_00`; the dimension-count table; and corruption controls (perturbed `pi`, out-of-threshold `R`, wrong combinatorial factor, monotonicity direction). Every constant stated above is enclosed by exact rational arithmetic.

## Final labels

Sharp-time threshold theorem and `:pi^2:`/`T_00` corollary: **PROVED** (model class, massive free 4D scalar). OS/Wightman + E1 + E4 + unique vacuum + gap do not imply sharp-time operator fields for composites: **COUNTEREXAMPLE** (model class). Leaf-scope correction and minimal repair: proposal for the campaign ledger. Actual 4D SU(2) Wilson existence, Wightman reconstruction, contact extension, sharp-time regularity, mass gap, and Clay problem: **OPEN**.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
