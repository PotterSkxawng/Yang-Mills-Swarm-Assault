# All-Coupling Single-Link Wilson-Closure No-Go from Six-Plaquette Star Cumulants

## Summary

For the actual four-dimensional SU(2) Wilson lattice gauge theory on a periodic torus of side L >= 4, integrate out one lattice link. Earlier work proved that the resulting marginal weight is not of single-plaquette Wilson form for all sufficiently small nonzero coupling, using a perturbative six-link Fourier mode, and separately showed that the local six-plaquette star kernel has nonzero connected central-sign cumulants at three sample couplings. This report removes the small-coupling restriction.

Let F(y) = I_1(2y)/y and G(y) = log F(y). For the exact six-plaquette star kernel

    W_x(A_1,...,A_6) = int_SU(2) dU prod_{k=1}^6 exp(x chi(U A_k)),

the full six-way connected central-sign cumulant

    C_6(x) = 2 ( G(6x) - 6 G(4x) + 15 G(2x) )

is strictly positive for every real x != 0. The proof uses the product formula for I_1 and an exact polynomial inequality: with t > 0,

    (1 + 36 t)(1 + 4 t)^15 - (1 + 16 t)^6 = sum_{r=3}^{16} c_r t^r,

where all fourteen coefficients c_r are strictly positive and c_3 = 7680. Consequently the exact single-link marginal of the actual four-dimensional SU(2) Wilson weight is never single-plaquette Wilson form at any nonzero real coupling, even allowing arbitrary per-plaquette couplings or arbitrary functions of individual remaining plaquette holonomies. The result is a local finite-volume theorem; the thermodynamic and continuum limits, mass gap, and the Clay statement remain open.

## 1. Setup and conventions

Let G = SU(2) carry normalized Haar measure dU, let chi(U) = tr_f(U) in [-2,2] be the fundamental character, and define the single-plaquette weight

    w_x(h) = exp(x chi(h)),    x real.

In the convention w_beta = exp((beta/2) sum_P chi(U_P)) one has x = beta/2; in the convention beta_W = 4x one has x = beta_W/4. Thus "every nonzero real x" is equivalent to "every nonzero real beta" and "every nonzero real beta_W" in the corresponding conventions.

Fix a periodic four-dimensional torus Lambda_L = (Z/LZ)^4 with L >= 4 and one link g. Exactly six elementary plaquettes contain g. For each incident plaquette p, orient its boundary word so that its holonomy is g B_p; this is possible because chi(V) = chi(V^{-1}). Each B_p is a product of three remaining links. Define

    W_x(A_1,...,A_6) = int_SU(2) dU prod_{k=1}^6 exp(x chi(U A_k)).

The exact marginal weight on all links other than g is

    W_marg,x({U_l}_{l != g}) = exp(x sum_{P: g not in P} chi(U_P)) W_x(B_1,...,B_6).   (1)

The six outer paths B_1,...,B_6 have pairwise disjoint supports of three links each on L >= 4 (18 distinct links on L = 4), so the A_k can be varied independently by varying those outer links.

Define

    F(y) = int_SU(2) dU exp(y chi(U)) = I_1(2y)/y = sum_{m>=0} y^{2m} / (m! (m+1)!),
    G(y) = log F(y).

Both are even; F(y) > 0 for real y, F(0) = 1, G(0) = 0. For A_k = eps_k I with eps_k = +/-1, since chi(U eps_k I) = eps_k chi(U),

    W_x(eps_1 I,...,eps_6 I) = F(x sum_k eps_k).   (2)

Define the central-sign connected cumulants

    C_m(x) = sum_{k=0}^m (-1)^k binom(m,k) G((6 - 2k) x),    m in {2,4,6}.

Using evenness of G:

    C_2(x) = G(6x) - 2 G(4x) + G(2x),
    C_4(x) = G(6x) - 4 G(4x) + 7 G(2x),
    C_6(x) = 2 (G(6x) - 6 G(4x) + 15 G(2x)).

C_6(x) is the full six-way alternating (Walsh) coefficient of G(x sum_k delta_k) over all six signs delta_k in {+1,-1}.

## 2. Main theorems

**Theorem 1 (all-coupling six-plaquette cumulant positivity).** For every real x != 0, C_6(x) > 0.

**Theorem 2 (second cumulant positivity).** For every real x != 0, C_2(x) > 0; more generally G is strictly convex on the real line.

**Theorem 3 (four-plaquette cumulant sign change).** C_4(63/100) < 0 < C_4(127/200). Hence C_4 has a zero in (63/100, 127/200), that is x_c in (0.63, 0.635), beta_W = 4 x_c in (2.52, 2.54), and beta = 2 x_c in (1.26, 1.27) in the exp((beta/2) chi) convention. Uniqueness of the zero is not claimed.

**Theorem 4 (all-coupling local star-kernel non-factorization).** For every real x != 0, log W_x(A_1,...,A_6) is not a sum of functions each depending on at most five of the six arguments A_1,...,A_6. In particular it is not a sum of single-plaquette functions C(x) + sum_k b_k(x) chi(A_k).

**Theorem 5 (all-coupling single-link Wilson-closure no-go).** Let L >= 4 and let W_marg,x be the exact marginal weight of the actual four-dimensional SU(2) Wilson measure on Lambda_L after integrating out one link g. For every real x != 0, log W_marg,x is not of the single-plaquette Wilson form

    log W_marg,x({U_l}) = C(x) + sum_{P: g not in P} b_P(x) chi(U_P)   (3)

for any constant C(x) and any per-plaquette coefficients b_P(x). More generally, it is not a sum of arbitrary functions of individual remaining plaquette holonomies. Thus the single-link Wilson-closure bridge fails at every nonzero real coupling.

## 3. Proofs

### 3.1 Product formula and proof of Theorem 1

**Lemma 1.** F(y) = I_1(2y)/y = prod_{n>=1} (1 + 4 y^2 / j_{1,n}^2), where 0 < j_{1,1} < j_{1,2} < ... are the positive zeros of the Bessel function J_1.

Proof. F is an even entire function of y of order 1 with simple zeros at y = +/- i j_{1,n}/2, because I_1(z) = -i J_1(i z) and the zeros of J_1 are real and simple. Hadamard factorization, pairing the product pairs +/- i j_{1,n}/2, gives F(y) = exp(A + B y) prod_n (1 + 4 y^2 / j_{1,n}^2). Evenness forces B = 0, and F(0) = 1 gives exp(A) = 1. This is the standard Weierstrass product for I_1. QED

**Lemma 2.** For every a > 0,

    D_6(a) := sum_{k=0}^6 (-1)^k binom(6,k) log(1 + a^2 (6 - 2k)^2) > 0.

Proof. The k = 3 term vanishes, and the remaining terms pair by evenness:

    D_6(a) = 2 log( (1 + 36 a^2)(1 + 4 a^2)^15 / (1 + 16 a^2)^6 ).

Set t = a^2 > 0. Then

    P(t) := (1 + 36 t)(1 + 4 t)^15 - (1 + 16 t)^6 = sum_{r=3}^{16} c_r t^r,

where exact binomial expansion gives c_r > 0 for every r = 3,...,16. In particular c_3 = 7680 and c_16 = 36 * 4^15 = 38654705664. For example the lower coefficients are 7680, 414720, 9363456, 114425856. Since all coefficients of P(t) are nonnegative and c_3 > 0, P(t) > 0 for every t > 0. Hence the rational function inside the logarithm is > 1 and D_6(a) > 0. QED

Proof of Theorem 1. For real y all factors in Lemma 1 are positive and sum_n log(1 + 4 y^2 / j_{1,n}^2) converges absolutely, because the terms are O(y^2 / j_{1,n}^2) and sum_n j_{1,n}^{-2} < infinity. Thus G(y) = sum_n log(1 + 4 y^2 / j_{1,n}^2). Taking the finite alternating combination defining C_6 and interchanging with the absolutely convergent sum gives

    C_6(x) = sum_{n>=1} D_6(2x / j_{1,n}).   (4)

For x > 0 every argument 2x / j_{1,n} is positive, so every term is strictly positive by Lemma 2. For fixed x, D_6(a) = O(a^6) as a -> 0 by (3) and sum_n j_{1,n}^{-6} < infinity, since j_{1,n} ~ pi n. Hence the series converges and C_6(x) > 0 for x > 0. Evenness C_6(-x) = C_6(x) extends this to every real x != 0. QED

### 3.2 Strict convexity and proof of Theorem 2

The pushforward of normalized Haar measure on SU(2) under chi is the semicircle law dmu(t) = (1/(2 pi)) sqrt(4 - t^2) dt on (-2,2). For real y let dmu_y(t) = F(y)^{-1} exp(y t) dmu(t) be the tilted probability measure. Then

    G'(y) = F'(y)/F(y) = int t dmu_y(t),
    G''(y) = d/dy int t dmu_y(t) = Var_{mu_y}(t) > 0,

because mu_y has a strictly positive continuous density on (-2,2) and is not a point mass. Thus G is strictly convex. For x > 0, with h = 2x,

    C_2(x) = G(6x) - 2 G(4x) + G(2x) = int_0^h int_0^h G''(2x + s + t) ds dt > 0.

Evenness gives C_2(-x) = C_2(x). QED

### 3.3 Proof of Theorem 3

Using exact rational bounds for the positive Bessel series F(y) = sum_m y^{2m}/(m!(m+1)!) with geometric tail and exact rational log interval bounds from the positive atanh series, the companion checks script certifies the strict signs

    C_4(63/100) < 0,       C_4(127/200) > 0.

The displayed 20-digit enclosures in the transcript are [-0.00143665534623235358, -0.00143665534623235358] and [0.00314827732962308968, 0.00314827732962308968]; the exact rational endpoints are slightly separated and lie strictly on the indicated sides. Continuity of C_4 gives a root in (63/100, 127/200). This separates the negative values at x = 1/4 and x = 1/2 from the positive value at x = 1. QED

### 3.4 Proof of Theorem 4

Fix x != 0 and suppose log W_x(A_1,...,A_6) = f_0 + sum_j f_j(A_{i_1},...,A_{i_{k_j}}) where each term f_j omits at least one of the six arguments. Restrict to central arguments A_k = eps_k I, eps_k in {+1,-1}, and apply the full six-way alternating sum

    Delta_6 Phi = sum_{eps in {+1,-1}^6} (prod_k eps_k) Phi(eps_1,...,eps_6).

Every term omitting some argument A_m is independent of eps_m, and summing over eps_m in {+1,-1} cancels it. Hence Delta_6(log W_x) = 0. On the other hand, by (2),

    Delta_6(log W_x(eps_1 I,...,eps_6 I))
      = sum_{eps} (prod_k eps_k) G(x sum_k eps_k) = C_6(x) > 0

by Theorem 1, a contradiction. QED

### 3.5 Proof of Theorem 5

Let L >= 4 and use the notation of Section 1. The six incident plaquettes around g have outer paths B_p with pairwise disjoint three-link supports; on L = 4 this is 18 distinct outer links (1536 plaquettes, 6 incident, 1530 remaining, 18 distinct links, pairwise disjoint). Choose one link l_p in each path B_p; the six links l_1,...,l_6 are distinct and disjoint from g.

Consider the 64 remaining-link configurations indexed by delta = (delta_1,...,delta_6) in {+1,-1}^6:

- set U_{l_p} = delta_p I for p = 1,...,6;
- set every other link equal to I; the integrated link is g.

This is a legitimate periodic SU(2) link configuration. Since delta_p I are central signs and the other two links in B_p are I, the path product is B_p = delta_p I. Since the paths are disjoint, all 64 sign patterns occur independently.

Evaluate the full alternating sum Delta_delta over delta in {+1,-1}^6 of log W_marg,x from (1).

1. Remaining-plaquette terms. Every remaining plaquette P (g not in P) has four links. Under these configurations its holonomy is +/- I, so chi(U_P) = +/- 2 is a monomial in the signs of the links of P. Among the six variable links l_1,...,l_6, the plaquette P contains at most four (on L = 4, at most two, as checked). Hence chi(U_P) depends on at most four of the six variables delta_k. Therefore every term x chi(U_P) is annihilated by the full six-way alternating sum: summing over a missing variable delta_m in {+1,-1} cancels it. The same argument annihilates C(x), every per-plaquette term b_P(x) chi(U_P) in (3), and even any function of an individual plaquette holonomy.

2. Integrated star term. By (2), log W_x(B_1,...,B_6) = G(x sum_k delta_k), whose full alternating sum is exactly C_6(x) as above.

Consequently

    Delta_delta(log W_marg,x) = C_6(x) > 0   (5)

for every x != 0. If (3) held, every term on its right-hand side would be annihilated by Delta_delta, making the left-hand side zero, contradicting (5). Therefore the single-plaquette Wilson-closure bridge fails for every nonzero real coupling. QED

## 4. Certified computation

The companion checks script is deterministic pure Python 3 standard library, reads no files, uses no network, and performs exact Fraction/integer arithmetic (plus labelled 20-digit Decimal printing). It reports 45 PASS and 0 FAIL (exit 0). It certifies:

- Exact power series for F, G = log F, and C_2, C_4, C_6 through order 20: C_2 = 4 x^2 - (100/3) x^4 + (2408/9) x^6 - ..., C_4 = -16 x^4 + (640/3) x^6 - (9856/5) x^8 + ..., C_6 = 320 x^6 - 3584 x^8 + (163072/5) x^10 + ...; parity and vanishing orders; one series corruption rejected.
- Exact polynomial certificate for P(t) = (1+36t)(1+4t)^15 - (1+16t)^6: degree 16, coefficients t^0,t^1,t^2 vanish, the t^3 coefficient is exactly 7680, all fourteen coefficients t^3..t^16 are strictly positive; three corruptions rejected (zeroing t^3, a negative coefficient, and the wrong exponent (1+16t)^5).
- Rigorous rational interval enclosures: F interval with positive-term Bessel series and geometric tail; exact log bounds by positive atanh series, with ln 2 bracketed by exact 18-digit rationals; certified C_6(1/4), C_6(1/2), C_6(1) positive and matching earlier printed values to 18 digits; C_2 positive at x = 1/4, 1/2, 1, 3; C_4(63/100) < 0 < C_4(127/200); interval corruption tests rejected.
- L = 4 torus combinatorics: 1536 plaquettes, 6 incident plaquettes containing g, 1530 remaining plaquettes, six outer paths of three links each, 18 distinct pairwise-disjoint outer links, none equal to g. Six chosen flip links are distinct; every remaining plaquette contains at most four chosen flip links (maximum observed is 2); all six independent sign flips realize all central sign patterns; the full Walsh coefficient vanishes on constants and every monomial supported on at most five of the six sign variables and equals 64 on the full support; a support-of-size-five corruption test is rejected.

## 5. Scope and limitations

Theorems 1-4 concern the exact local six-plaquette star kernel of the actual four-dimensional SU(2) Wilson action, and Theorem 5 concerns the exact finite-torus single-link marginal of the actual four-dimensional SU(2) Wilson Gibbs weight on every periodic torus L >= 4, for every nonzero real coupling. No model-class or finite-group toy system is used.

The theorem is local. It does not control the global effective action generated by repeated link integration or block-spinning, its infinite-volume tail, the thermodynamic limit, the continuum limit, reflection positivity or Osterwalder-Schrader reconstruction, existence, uniqueness, the mass gap, or the Clay problem; all of those remain open. It does not refute constructive renormalization-group methods that allow general multi-loop actions; it proves that the single-plaquette Wilson-closure bridge fails at every nonzero real coupling.

The product formula in Lemma 1 is the classical Weierstrass/Hadamard product for I_1. No numerical Bessel-zero input is used in the proof of Theorem 1; only the positivity of the real zeros j_{1,n} is used. The Taylor expansions, polynomial coefficients and interval enclosures are independently checked in the companion script.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
