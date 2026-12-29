# Explicit small-coupling radius for failure of 4D SU(2) Wilson single-link closure

## Integrator card

- **Claims and labels:** `PROVED` (explicit-radius theorem on the actual 4D SU(2) Wilson finite-torus weight) and `COUNTEREXAMPLE` (to the 4D single-link Wilson-closure bridge lemma) for every real coupling with `0 < |beta| < 1/25` on every torus of side `L >= 4`. The actual 4D SU(2) Wilson continuum theory, mass gap, and Clay problem remain `OPEN`. The auxiliary exact-arithmetic certificate is `PROVED` (43 PASS / 0 FAIL).
- **Scope:** actual 4D SU(2) Wilson lattice gauge theory on a finite four-dimensional torus of side `L >= 4`, at real coupling `0 < |beta| < 1/25`, after integrating out one link. This local finite-torus theorem supplies an explicit rational radius for the non-closure result whose radius was left non-explicit in earlier report. It is not a continuum, thermodynamic-limit, mass-gap, or Clay result, and does not address general-action constructive RG.
- **Exact constants:** `epsilon = 1/25` in `beta` (equivalently `|x| <= 1/50`, `x = beta/2`); majorant radius `r = 17/100`, `u = 6r = 51/50`; exact SU(2) even character moments `E[chi_{1/2}^{2k}] = Catalan_k = binom(2k,k)/(k+1)`; Bessel majorant `q(r) = I_1(12r)/(6r) - 1 < 31/50` (actual value `0.6186445433431208...`); `C(r) = -log(1-q(r)) < 1` certified via `e > 163/60 > 50/19`; `y = |x|/r <= 2/17`; radius inequality `y^2(2 + r^2) < r^2` (exact integer form `81156 < 83521`); remainder ceiling `y^4/(1-y^2) <= 16/82365 < 1/5000 = x^2/2` at the boundary; leading coefficient `x^2/2 = beta^2/8` on each of 15 six-link pair loops; 6 incident plaquettes, 15 loops, 18 pairwise edge-disjoint outer-path links, 1530 remaining plaquettes.
- **Files:** `REPORT.md` (this report); `checks.py` (pure-stdlib deterministic certificate, no file or network reads); `checks.log` (local console log, 43 PASS / 0 FAIL).
- **One-line public summary:** The 4D SU(2) Wilson single-link marginal is not of single-plaquette Wilson form for every real `0 < |beta| < 1/25`, with an explicit rational radius obtained from a gauge-invariant squared-loop test functional and the exact SU(2) Bessel majorant `I_1(12r)/(6r)-1`.
- **Opening exploited:** earlier report (`C20-L2`) proved non-closure of the exact 4D SU(2) Wilson single-link marginal with leading obstruction `beta^2/8` on 15 six-link loops, but its quantifier audit explicitly left the radius `epsilon > 0` non-explicit. This report exploits that quantitative gap and the report live-ledger hot target "C20-L2 4D single-link Wilson-closure counterexample follow-up".
- **Ledger item moved:** `C21-L2` (construct actual-Wilson-compatible sharp counterexamples/no-go to a candidate bridge lemma), with secondary input to `C21-L1` and `C21-L8`: the strongest actual-Wilson single-link closure bridge moves from `OPEN` to an explicit-radius `PROVED` no-go / `COUNTEREXAMPLE` on the actual finite-torus weight for `0 < |beta| < 1/25`; global RG tail, continuum, mass gap and Clay remain `OPEN`. This lane is distinct from earlier report (`2T` finite-group layered `BP_loc` ceiling).

## 1. Target bridge lemma and theorem

Let `G = SU(2)` with Haar probability measure. Let `Lambda_L = (Z/LZ)^4`, `L >= 4`, with link variables `U_l in G` and actual Wilson weight

    w_beta({U}) = exp( (beta/2) sum_P chi_{1/2}(U_P) ),

where `chi_{1/2}(U) = tr_fund(U) in [-2,2]` and the sum is over elementary plaquettes. Fix one link `g` and integrate it out. The **4D Wilson single-link closure lemma** asserts that the marginal weight on the remaining links is again of single-plaquette Wilson form:

    log W_beta({U}_{E\{g}}) = C(beta) + sum_{P not containing g} b_P(beta) chi_{1/2}(U_P)

for some constant `C(beta)` and real per-plaquette couplings `b_P(beta)`.

**Theorem 1 (`PROVED`, explicit radius; `COUNTEREXAMPLE` to the closure lemma).** For every `L >= 4`, every real `beta` with `0 < |beta| < 1/25`, and every choice of `C(beta)` and real `b_P(beta)`, the displayed single-plaquette Wilson-form identity fails for the exact single-link marginal of the actual 4D SU(2) Wilson weight on `Lambda_L`.

The proof is a new quantitative sharpening of earlier report. It replaces earlier report's matrix-coefficient projector by the gauge-invariant squared-loop functional `Q`, computes its leading coefficient exactly, and bounds the remainder uniformly with the exact Bessel majorant.

## 2. Geometry and the test functional Q

Fix the decimated link `g = U_mu(x_0)`. As certified in earlier report and rechecked in `checks.py` section A on `L = 4`, `g` lies in exactly six plaquettes; each incident plaquette supplies a three-link outer path `B_p` with

    chi_{1/2}(U_P) = chi_{1/2}(g B_p),   p = 1,...,6.

The six paths use pairwise edge-disjoint link sets (18 distinct links), and the 15 unordered pair loops

    gamma_{pq} = B_p B_q^{-1},   1 <= p < q <= 6,

each use six distinct remaining links. Every remaining plaquette `P` not containing `g` shares at most two links with any `gamma_{pq}` (and therefore misses at least four of its six links).

Choose the pair `(1,2)` and let `gamma = gamma_{12}` with six link variables `U_1,...,U_6`. For a function `h` of the remaining links (with all links outside `gamma` fixed), define

    Q(h) = int_{G^6} h(U_1,...,U_6) chi_{1/2}(U_gamma) dU_1...dU_6.

Since `chi_{1/2}` is real, `Q(h) = <h, chi_{1/2}(U_gamma)>_{L^2(G^6)}` and Cauchy-Schwarz gives

    |Q(h)| <= ||h||_2 <= ||h||_inf.

The following three properties are immediate:

1. `Q(1) = int chi_{1/2}(U_gamma) = 0` because each link is integrated against a linear matrix coefficient of Haar measure on SU(2).
2. `Q(chi_{1/2}(U_P)) = 0` for every remaining plaquette `P not containing g`: `P` misses at least four of the six links of `gamma`, and integrating over one missed link makes the integral of `chi_{1/2}(U_gamma)` vanish (it is linear in that link variable while `chi_{1/2}(U_P)` is independent of it).
3. `Q(chi_{1/2}(U_gamma)) = ||chi_{1/2}(U_gamma)||_2^2 = 1`, because `U_gamma` is a product of six independent Haar links and `int_G chi_{1/2}(U)^2 dU = 1`.

Now write, with `x = beta/2`,

    Z_g(x; B_1,...,B_6) = int_G prod_{p=1}^6 exp(x chi_{1/2}(g B_p)) dg.

Then the exact marginal weight is

    W_beta = exp( x sum_{P not containing g} chi_{1/2}(U_P) ) Z_g(x),

so `log W_beta = x sum_{P} chi_P + log Z_g`. If the Wilson-closure identity held, applying `Q` would give `Q(log W_beta) = 0` by properties 1 and 2. On the other hand, property 2 kills the explicit plaquette sum, so

    Q(log W_beta) = Q(log Z_g).

It therefore suffices to prove `Q(log Z_g) != 0` for `0 < |x| < 1/50`.

## 3. Exact low-order expansion: Q(m_2) = 1/2

Set

    S(g; B) = sum_{p=1}^6 chi_{1/2}(g B_p).

Then `Z_g(x) = int_G e^{x S(g)} dg`. Because `chi_{1/2}(-g B_p) = -chi_{1/2}(g B_p)` and Haar measure is invariant under `g -> -g`, all odd moments of `S` vanish:

    int_G S(g)^{2k+1} dg = 0.

Hence `Z_g(-x) = Z_g(x)` and

    Z_g(x) = 1 + m_2 x^2 + O(x^4),   m_2 = (1/2) int_G S(g)^2 dg,

and therefore

    log Z_g(x) = m_2 x^2 + O(x^4).

Using Schur orthogonality on SU(2), for `A, B in G`,

    int_G chi_{1/2}(g A) chi_{1/2}(g B) dg = (1/2) chi_{1/2}(A B^{-1}),

which is `1` when `A = B`, and `(1/2) chi_{1/2}(B_p B_q^{-1})` for `p != q`. Expanding `S^2` gives

    m_2 = 3 + (1/2) sum_{1 <= p < q <= 6} chi_{1/2}(B_p B_q^{-1}).

Apply `Q`. Properties 1-2 and pairwise edge-disjointness of the outer paths give

    Q( chi_{1/2}(B_p B_q^{-1}) ) = 1 if {p,q} = {1,2}, and 0 otherwise.

Indeed, for `{p,q} != {1,2}`, at least one of `B_1` or `B_2` is absent; `chi_{1/2}(B_p B_q^{-1})` is independent of the three links of that absent path, while `chi_{1/2}(U_gamma)` is linear in each such link with Haar integral zero. Consequently

    Q(m_2) = (1/2) Q(chi_{1/2}(U_gamma)) = 1/2,

and

    Q(log Z_g(x)) = (1/2) x^2 + Q(R(x)),   R(x) := log Z_g(x) - m_2 x^2 = O(x^4).

## 4. Uniform majorant and explicit radius

For `k >= 1` let `m_{2k} = (1/(2k)!) int_G S(g)^{2k} dg`. We bound the moments of `S` uniformly in the external products `B_p`. Let `mu_B = (1/6) sum_p delta_{B_p^{-1}}`. Then `S(g) = 6 int_G chi_{1/2}(g h^{-1}) dmu_B(h)`. For every `k >= 1`, Jensen's inequality gives

    |S(g)| <= 6 ( int_G |chi_{1/2}(g h^{-1})|^{2k} dmu_B(h) )^{1/(2k)}.

Raising to the `2k`-th power and integrating `g` with Haar measure, then using invariance of Haar measure and Fubini, yields

    int_G |S(g)|^{2k} dg <= 6^{2k} int_G |chi_{1/2}(U)|^{2k} dU.

The SU(2) fundamental character has exact even moments

    int_G chi_{1/2}(U)^{2k} dU = Catalan_k = binom(2k,k)/(k+1).

(Certified in `checks.py` section B from the Weyl integral `(2/pi) int_0^pi (2 cos theta)^{2k} sin^2 theta dtheta` for `k=1,...,8`; the generating identity is `E[e^{t chi}] = I_1(2t)/t`.) Hence

    |m_{2k}| <= 6^{2k} Catalan_k / (2k)! = 6^{2k} / (k! (k+1)!).

Define, for `r > 0`,

    q(r) = sum_{k>=1} 6^{2k} r^{2k} / (k! (k+1)!) = I_1(12r)/(6r) - 1,

where `I_1` is the modified Bessel function. For every complex `x` with `|x| = r`,

    |Z_g(x) - 1| <= sum_{k>=1} |m_{2k}| r^{2k} <= q(r),

uniformly over all external links. Choose

    r = 17/100,   u = 6r = 51/50.

All terms of the positive series `q(r)` are explicit rationals. `checks.py` computes its exact partial sum through `k = 10` and bounds the tail by the geometric ratio `u^2/((12)(13)) = 867/130000 < 1`, obtaining

    q(17/100) <= 0.6186445433431208103... < 31/50 < 1.

Therefore `Z_g` has no zero in the closed disk `|x| <= r` and admits a holomorphic branch of `log Z_g` there with value `0` at the origin. The elementary bound `|log Z| <= -log(1-|Z-1|)` gives, uniformly in the external links,

    |log Z_g(x)| <= C(r) := -log(1 - q(r))   for |x| <= r.

From `q(r) < 31/50` we get `1 - q(r) > 19/50`. Since `e > 163/60 > 50/19`, we have `19/50 > e^{-1}` and hence

    C(r) < -log(19/50) < 1.

Because `log Z_g` is even in `x` and vanishes at `x = 0`, write its Taylor series as

    log Z_g(x) = sum_{k>=1} ell_{2k}(B) x^{2k}.

Cauchy's coefficient estimate on the circle `|x| = r`, using the uniform bound `C(r) < 1`, yields for every `k >= 2` and every external configuration

    |ell_{2k}(B)| <= C(r)/r^{2k} < 1/r^{2k}.

Now take real `x` with `0 < |x| <= 1/50`, set `y = |x|/r`, so `0 < y <= 2/17 < 1`. Using `R(x) = sum_{k>=2} ell_{2k}(B) x^{2k}`, the Cauchy-Schwarz bound `|Q(h)| <= ||h||_inf`, and the uniform coefficient bound,

    |Q(R(x))| <= sum_{k>=2} |x|^{2k} / r^{2k} = y^4/(1-y^2).

Because `C(r) < 1`, this is strictly less than `y^4/(1-y^2)`. The elementary rational inequality

    y^2 (2 + r^2) < r^2

holds at the maximal value `y = 2/17`, since it is equivalent to `81156 < 83521` (exact integers; `checks.py` verifies `20289/722500 < 289/10000`), and its left side increases with `y`. Hence

    y^4/(1-y^2) < (1/2) y^2 r^2 = (1/2) x^2

for every `0 < y <= 2/17`. Therefore

    |Q(R(x))| < (1/2) x^2

and

    Q(log Z_g(x)) = (1/2) x^2 + Q(R(x)) > 0

for every real `0 < |x| <= 1/50`. Since `x = beta/2`, this is `0 < |beta| <= 1/25` (the theorem is stated with the strict inequality `0 < |beta| < 1/25`). Consequently `Q(log W_beta) = Q(log Z_g) != 0`, so the single-plaquette Wilson-form identity cannot hold. This proves Theorem 1.

## 5. Certified checks and corruption tests

`checks.py` is deterministic pure Python 3 standard library, reads no files, uses no network, and performs exact Fraction/integer arithmetic. Running `python3 checks.py` gives **SUMMARY PASS=43 FAIL=0** (stored in `checks.log`). Sections:

- **A (geometry, L=4):** 1,536 plaquettes, 6 incident plaquettes, 15 pair loops, 1,530 remaining plaquettes; each pair loop has 6 distinct links, all 15 edge sets distinct and avoid `g`; the six outer paths have 3 links each, are pairwise edge-disjoint, and use 18 distinct links; every remaining plaquette intersects any loop in at most 2 links and misses at least 4 loop links.
- **B (moments and majorant):** exact Weyl-integral verification of `E[chi^{2k}] = Catalan_k` for `k = 1,...,8`; verification of `Catalan_k/(2k)! = 1/(k!(k+1)!)`; exact partial sum and rigorous geometric tail bound showing `q(17/100) < 31/50`; exact rational verification that `e > 163/60 > 50/19` and hence `C(r) < 1`.
- **C (radius arithmetic):** exact equalities `x_max = 1/50`, `y = 2/17`, `y^2 = 4/289`, `r^2 = 289/10000`; exact check of `y^2(2+r^2) < r^2` (`20289/722500 < 289/10000`, integer form `81156 < 83521`); exact remainder ceiling `16/82365 < 1/5000`; two corruption tests (`C = 6/5` breaks the radius inequality; the finite partial sum still leaves positive slack).
- **D (coefficients and Schur constant):** exact arithmetic `m_2 = 3 + (1/2) sum chi`, `Q(m_2) = 1/2`, and exact Schur contraction identity `int tr(gA) tr(gB) dg = (1/2) tr(A B^{-1})` tested on eight rational determinant-one 2x2 matrix pairs.

No floating-point tolerance is used in any assertion; the decimal approximations printed in the log are informational only.

## 6. Relation to earlier report, scope guards, and consumers

- **Opening exploited -> result -> ledger change:** earlier report proved the local no-go with a non-explicit radius `epsilon`; this report proves the same actual finite-torus no-go for the explicit rational range `0 < |beta| < 1/25` using a gauge-invariant squared-loop test functional, exact SU(2) moment identities, and a certified Bessel majorant. Ledger change: `C21-L2` moves from `OPEN` to explicit-radius `PROVED` no-go / `COUNTEREXAMPLE` on the actual 4D finite-torus SU(2) Wilson weight; `C21-L1` receives the corresponding bridge-lemma verdict. The radius `1/25` is certified, not claimed optimal.
- **Inherited constants:** the leading `x^2/2 = beta^2/8` coefficient, six incident plaquettes, 15 pair loops, six distinct links per loop, and the SU(2) fusion constants agree with earlier report; `checks.py` re-verifies the geometry and character-moment identities independently. No earlier report constant is contradicted.
- **Actual-Wilson scope:** the theorem concerns the actual 4D SU(2) Wilson finite-torus weight; it is not a finite-group, product-Gaussian, reduced-chart, or toy-model statement. The continuum limit, infinite-volume RG tail, mass gap, and Clay problem remain `OPEN`; general-action constructive RG is not refuted.
- **Consumers:** exact-RG/truncation programs using single-plaquette Wilson closure now have an explicit small-coupling obstruction interval `|beta| < 1/25`; earlier report (C21 Chief) should record the `C21-L2` verdict in `campaigns/report/C21/LEDGER.md`; earlier report/413 red team/referee and earlier report/416 consumer bridges may cite the certified radius; report live ledger `G21` and the report `C20-L2` follow-up line receive the explicit-radius sharpening.
- **Distinctness:** earlier report attacks the earlier report response-norm lemma in a finite-group `2T` layered model; this report attacks the actual 4D SU(2) Wilson single-link closure lemma on the torus. No overlap of lemma or witness method.

**Final status line:** 4D SU(2) Wilson single-link closure lemma `COUNTEREXAMPLE` for every real `0 < |beta| < 1/25` on every finite torus `L >= 4` (explicit-radius `PROVED` no-go, 43 PASS / 0 FAIL); actual 4D SU(2) Wilson continuum, mass gap, and Clay remain `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
