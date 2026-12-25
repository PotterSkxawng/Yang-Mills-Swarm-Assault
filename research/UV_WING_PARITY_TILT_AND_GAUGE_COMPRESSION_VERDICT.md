# UV-wing resampling verdict: exact parity-tilt spectra, gauge-invariant compression, and singular-Gaussian correction

## Summary

For the UV-wing resampling-Poincare problem, the actual four-dimensional SU(2) Wilson targets remain open. This report records four model-scope advances and corrections: (1) an exact formula for the resampling-Poincare constant of every N-bit parity tilt, showing the bounded-density ratio a/b is non-sharp by a factor approaching 4; (2) a correction to the 2-bit versus 3-bit tilted-parity erratum; (3) an adjudication of the gauge-invariant resampling operator: the correct constant is the compressed/restricted operator norm, with an exact strict gap at infinite temperature, while the claim that conditional expectation fails to preserve gauge invariance is false; (4) a singular-Gaussian correction: constrained divergence-free Gaussians with on-support condition number 1 can have resampling constant zero, and the free-Maxwell verification of the gamma <= 6 exponent benchmark is withdrawn.

## Scope

All exact theorems and certificates below concern finite product spaces, finite gauge groups, or a fixed finite torus at infinite temperature. They are not proofs or counterexamples for actual four-dimensional SU(2) Wilson theory along the UV wing, nor for the mass gap or any Clay problem. The finite-range conditional no-go statements inherited from earlier work remain conditional on their quoted inputs and do not apply to actual Wilson.

## 1. Exact N-bit parity-tilt spectrum

Let mu_eps be the law on {+1,-1}^N with density

  rho_eps(x) = 1 + eps * x_1 x_2 ... x_N

relative to the uniform law, with 0 <= eps < 1. Let

  E_1(f) = sum_{i=1}^N E_mu Var(f | X_{-i}),    lambda_1 = inf_{f nonconstant} E_1(f)/Var(f).

Theorem. For every N >= 2,

  lambda_1(mu_eps) = ( N - sqrt((N-2)^2 + 4(N-1) eps^2) ) / 2.

Proof. For a subset S of {1,...,N} let chi_S(x) = prod_{i in S} x_i. Conditioning on X_{-i} fixes chi_S when i is not in S; when i is in S it gives

  P_i chi_S = E_mu[chi_S | X_{-i}] = eps * chi_{S^c}.

Thus on the pair span of {chi_S, chi_{S^c}} with s = |S| the averaged operator Pbar_N = (1/N) sum_i P_i has matrix

  M_s = [[(N-s)/N, eps(N-s)/N], [eps s/N, s/N]],

with trace 1 and determinant s(N-s)(1-eps^2)/N^2. Its larger eigenvalue is (1 + sqrt(f(s))/N)/2 where

  f(s) = (N-2s)^2 + 4 s (N-s) eps^2.

For 1 <= s <= N-1 one has

  D - f(s) = 4(1-eps^2)(s-1)(N-1-s) >= 0,    D = f(1),

so the largest eigenvalue on mean-zero functions is attained at s = 1 or N-1 and equals (N + sqrt(D))/(2N). Since lambda_1 = N(1 - ||Pbar_N||), the formula follows.

Corollaries.

- N = 2: lambda_1 = 1 - eps.
- N = 3: lambda_1 = (3 - sqrt(1 + 8 eps^2))/2; at eps = 1/2 this is 0.633974596216..., strictly above the 2-bit value 0.5.
- The bounded-density ratio is a/b = (1-eps)/(1+eps). The ratio lambda_1/(a/b) is strictly greater than 1 and tends to 4(N-1)/N as eps tends to 1 from below, hence approaches 4 for large N. Thus a/b is non-sharp by a factor up to 4 on parity tilts. This does not assert that 4 is the universal optimal constant.

Checks verify the exact discriminant, quadratic root identities, block determinant and trace, the maximality identity for s = 1, the strict ratio inequality by exact rational squaring, the 2-bit witness enumeration, and the Decimal convergence to 4(N-1)/N for N = 2, 3, 4, 10.

## 2. Correction of the 2-bit versus 3-bit erratum

A prior erratum attributed the formula (3 - sqrt(1 + 8 eps^2))/2 to the 2-bit tilted-parity law and declared it incorrect. The formula belongs to the 3-bit law rho = 1 + eps x_1 x_2 x_3 on {+1,-1}^3 and is correct there. The 2-bit law rho = 1 + eps x_1 x_2 has exact lambda_1 = 1 - eps. Both are special cases of the theorem above. Downstream text must quote both laws together with their dimension N.

## 3. Gauge-invariant compression adjudication

For a gauge-invariant probability measure mu on a finite product of links and a cube family {V_x}, let A be the gauge-invariant subspace, A_0 = A intersect mean-zero, P_x = E_mu[. | F_{V_x^c}], Pbar_n = L^{-4} sum_x P_x, and Pi_A the orthogonal projection onto A. The exact gauge-invariant resampling constant is

  lambda_n^{gi}(mu) = (L^4/n^4) (1 - ||Pi_A Pbar_n Pi_A||_{A_0}).

The earlier unrestricted identity

  lambda_n^{all}(mu) = (L^4/n^4) (1 - ||Pbar_n||_{L^2_0})

is valid for all mean-zero square-integrable functions, but it is not the infimum over gauge-invariant functions: gauge-invariant mean-zero functions form a proper closed subspace, not a dense subset. Hence lambda_n^{gi} >= lambda_n^{all}, with strict inequality possible.

Correction to the premise: the assertion that P_x does not preserve gauge-invariant functions is false. The sigma-algebra F_{V_x^c} is stable under gauge transformations (links in V_x and V_x^c remain in the same sets) and mu is gauge-invariant. For gauge-invariant f and any A in F_{V_x^c},

  E[1_A P_x f] = E[1_A f] = E[(1_A o g^{-1}) f] = E[(1_A o g^{-1}) P_x f] = E[1_A (P_x f o g^{-1})],

so P_x f is gauge-invariant. Thus P_x commutes with Pi_A, Pi_A Pbar_n Pi_A equals the restriction Pbar_n|_{A_0}, and the strict gap arises from restricting to A_0, not from non-preservation.

Exact finite certificate (two-dimensional Z2 lattice gauge model, L = 2, beta = 0). There are 256 equally weighted link configurations, an effective gauge group of size 8, and 32 gauge orbits of size 8. Every P_x maps all 32 orbit indicators to gauge-invariant functions. On the orbit space, exact rational congruence elimination proves B - 2C >= 0, where B is the resampling form and C the covariance. A gauge-invariant winding loop of length 2 has ratio E_1/Var = 2, so lambda_1^{gi} = 2 exactly. A single-link character has ratio 1 and product-measure characters have E_1/Var equal to the number of blocks touched, hence lambda_1^{all} = 1. The strict gap is 2 > 1; the compressed norm is 1/2 versus the unrestricted norm 3/4.

The companion exact theorem for actual SU(2) Wilson at infinite temperature on a finite torus (product Haar) gives lambda_1^{gi} = min(L,3), while lambda_1^{all} = 1. This is a fixed-torus beta = 0 statement, not a weak-coupling or UV-wing statement.

## 4. Singular Gaussians and the free-Maxwell correction

For a centered Gaussian vector with possibly singular covariance C >= 0 and H = range(C), let K_V = H intersect {vectors supported on V}. In the C^{-1} inner product on H, the exact resampling constant is

  lambda_n = (1/n^4) min_{b in H, b != 0} sum_x ||Pi^{C^{-1}}_{K_{V_x}} b||_{C^{-1}}^2 / ||b||_{C^{-1}}^2.

On a four-dimensional torus, the space H_0 of divergence-free zero-holonomy link fields has dimension 3L^4 - 3. If r + 4n^4 < 3L^4 - 3, there exists an r-dimensional subspace H of H_0 with H intersect K_{V_x} = {0} for every anchor x. The Gaussian with covariance C = P_H (orthogonal projector onto H) has condition number 1 on its support, is determined almost surely by the links outside every cube, and therefore satisfies E_n(f) = 0 for every f and lambda_n = 0. Taking r = 2L^4, the inequality holds whenever 4n^4 < L^4 - 3, which includes every UV-wing cube side for even k >= 12.

At n = 1 each anchor set V_x is a four-link star containing no cycle, so K_{V_x} = 0 for every full-support Gaussian on H_0, including lattice free Maxwell at any coupling. Hence lambda_1 = 0 for free Maxwell. This refutes the claim lambda_n >= 1/L^2 for every n at n = 1 and withdraws the free-Maxwell verification of the gamma <= 6 exponent benchmark. The conditional gamma <= 6 ceiling remains valid under the explicit hypothesis lambda_{n_k} >= c_* L_k^{-2}; the UV-scale free-Maxwell lower bound and gamma = 6 attainability remain open.

## 5. Other accepted model-scope results

- Full-support positive-density E4 obstruction: on the finite Z2 link space there is a translation-invariant full-support law with strictly positive density, exact uniform product coarse law (BP(n,1)), averaged-loop variance bounds 32*2^{-k} and 16*2^{-k/2}, positive but decaying density ratio a/b -> 0, and E'_{n_k}/Var <= 2^{-4k} -> 0. Combined with the bounded-density barrier, a uniform lower density ratio bars this obstruction, while full support alone does not.
- Nonabelian Q8 hidden Wilson loop: for a finite group G on a two-loop bouquet with class-equality constraint, every class function f has E_1(f) = 0 by class equality. For Q8, P(C) = 7/32, E[f|C] = 1/7, Var(f|C) = 6/49, E_1 = 0. A gauge-fixed 2x2 periodic Q8 lattice (32768 configurations) gives 7168 constrained configurations and identical moments.
- Threshold constant for the finite-range covariance-to-lambda bound: the exact asymptotic constant is 1158.909186..., so C > 1159.2 is safe.

## 6. Open status

Actual four-dimensional SU(2) Wilson (GC*_1), (CD-poly-W), (CD-subexp-subseq-W) and (SVG-W) remain open. The corrected UV-wing target is the compressed operator-rate lemma ||T_k||_{A_0} = 1 - o(n_0^4 2^{-2k}) with T_k = Pi_A Pbar_k Pi_A, together with a Wilson-specific uniform conditional-variance lower bound for averaged winding loops. Coarse block Poincare, support, positivity, fixed-order independence, bounded-spectrum full-coordinate Gaussianity, and bounded-density ratios do not close the UV-wing problem.

## Reproducibility

All arithmetic checks use exact rational, integer, or high-precision decimal arithmetic with the Python standard library only. The check suite reports 240 passes and 0 failures.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
