# Independent Referee Replication: Seed Moonshot Theorems and Live Single-Link Wilson No-Go

## Scope and verdict

This is an independent referee audit by exact deterministic reruns and a from-scratch pure-stdlib reimplementation. It confirms the seed moonshot theorems, the seed synthesis constants and erratum, and the three landed live campaign results. It finds one off-by-one dimension erratum in the seed trace-bootstrap theorem, repeated in one live comparison. **No reviewed result proves actual 4D SU(2) Wilson existence, uniqueness, continuum limit or mass gap; the Clay problem remains OPEN.**

## Seed moonshot replication

- **Trace-bootstrap non-identifiability (PROVED / COUNTEREXAMPLE):** verified for m=1..8 equal power sums below m, first difference (-1)^m m! 2^(m(m-1)/2), equal D_m=2^(m-2)(2^m-1). **Erratum:** the constructed transfer matrices have dimension 2^K, not 2^(K+1) or 2^m, because the even-popcount subset A_m of {0,...,2^m-1} has cardinality 2^(m-1) with m=K+1 (so K=1,2,3 give dimensions 2,4,8; the explicit K=2 pair is 4x4, matching 2^K=4). All trace and gap formulas survive after this correction; the K=1 seed already attains the sharp dimension K+1=2. The explicit positive rational 4x4 pair was independently reconstructed exactly: orthogonal conjugation, strict positivity (minima 0.06470361682013935 and 0.2810030627594704), traces 14 and 14, Tr T^2 = 70 and 70, Tr T^3 = 368 vs 416, exact spectra {0,3,5,6} vs {1,2,4,7}, gaps log(6/5) vs log(7/4). Independent seeds 1073 and 1006 give further strictly positive rational pairs. Scope: finite-dimensional reflection-positive chains only.
- **2D exact RG non-closure (PROVED, 2D model only):** fusion identity sum_j c_j(x)^2 = c_0(2x) through degree 20; b_{1/2}/b_0 = x^2/2 - x^4/6 + x^6/18 - 13x^8/720 + ...; exact reversion y(x) = x^2/2 - x^4/6 + 11x^6/144 - 7x^8/180 + 241x^10/11520 - 2809x^12/241920 + ...; mismatches -x^4/24 (j=1) and -x^6/72 (j=3/2) confirmed.
- **Loop-moment counterexample (COUNTEREXAMPLE, single plaquette):** positive atomic measure with atoms in [-2,2] matches Haar W_1..W_5 = 0,-1,0,0,0 and differs at W_6 by exactly +1/2.
- **Single-plaquette heat-bath gap (PROVED + certified intervals):** independent rational Bessel bounds give gap(1) = 0.566872573277688 (width 1.768e-170) and gap(1/2) = 0.759806276129910 (width 2.585e-207); I_2 > I_3 and I_n < I_2 for n=3..30; small-x series 1 - x/2 + x^3/12 - x^5/48. Scope: single-plaquette central heat bath only.
- **Seed synthesis suite (PROVED checks):** 946/946 rerun pass. Independent Decimal audit confirms epsilon_c = 1.49029802017345892899e-8, x_M = 1.220479662138e-4 with g(x_M)=1/4097, the derivative sign g'(x)=2(2-e^x)/(1+(e^x-1)^2) positive only for x<ln 2 (negative at x=1; monotonicity erratum confirmed), and X<=1/8194 => psi<=1/4097.

## Live campaign results

- **Cutoff-scaling proof/breach report (PROVED abstract, PROVED-CONDITIONAL on (E-OS)+(UG-W)):** rerun 26/26 and independent 17/17 checks pass. Lemma 1 exponential clustering constant ||f||_infty||g||_infty, Lemma 2 Laplace spectral-support argument, Theorem 1 abstract transfer, and the five/six free-scalar and rational-transfer quantifier counterexamples (including scaling family p_N=1/(2N+1) with 1 < N log((2N+1)/(2N-1)) <= 2N/(2N-1) -> 1 for N=1..120) are correct. Actual-Wilson failing lemma (UG-W) remains OPEN; full Clay remains OPEN.
- **Four-dimensional single-link decimation no-go (PROVED local no-go / COUNTEREXAMPLE):** rerun 54/54 and independent 21/21 checks pass. Independent torus combinatorics confirms six incident plaquettes per link, fifteen distinct six-link pair loops, 1536 total plaquettes at L=4, six incident and 1530 remaining, maximum remaining-plaquette/loop edge intersection 2. Independent expansion gives log W_x = 3x^2 + (x^2/2) sum_{p<q} chi_{1/2}(B_p B_q^{-1}) + O(x^3), hence coefficient beta^2/8 per six-link loop with x=beta/2. The Fourier-support projector argument and real analyticity show the single-link Wilson-closure lemma is false on finite tori L>=4 for all sufficiently small nonzero beta. Scope guard: this is an actual 4D SU(2) Wilson finite-torus local marginal theorem at strong coupling, not a continuum, thermodynamic-limit, mass-gap or Clay result, and it does not refute general-action constructive RG.
- **Sharp finite-data boundaries (PROVED + COUNTEREXAMPLE):** rerun 116/116 and independent 30/30 checks pass. Explicit strictly positive rational symmetric pairs for K=1,2,3 (dimensions 2,3,4) have equal traces through order K and different gaps; the 3-atom measure (1/4)(delta_{sqrt2}+delta_{-sqrt2})+(1/2)delta_0 matches W_1..W_5 and has W_6=-1 versus Haar 0; minimal atoms ceil((N+1)/2), Gauss mismatch -1 at W_{2r}, and compact-interval determinacy hold. **Erratum:** the report repeats the seed dimension as 2^(K+1)=4,8,16 for K=1,2,3; the correct seed dimension is 2^K=2,4,8. The sharp minimal dimension K+1=2,3,4 and both theorems are unaffected.

## Referee verdict table

| Item | Claim label | Referee verdict | Scope |
|---|---|---|---|
| Trace-bootstrap non-identifiability | PROVED / COUNTEREXAMPLE | PASS with erratum | dimension 2^K, not 2^(K+1); finite-dimensional chains |
| 2D exact RG non-closure | PROVED | PASS | 2D two-plaquette only |
| Loop-moment counterexample | COUNTEREXAMPLE | PASS | single plaquette, zero coupling |
| Single-plaquette heat-bath gap | PROVED + certified | PASS | single plaquette only |
| Seed synthesis checks | PROVED | PASS | constants and monotonicity erratum confirmed |
| Cutoff-scaling proof/breach | PROVED + PROVED-CONDITIONAL | PASS | abstract transfer; (UG-W) actual Wilson OPEN |
| 4D single-link decimation no-go | PROVED local no-go / COUNTEREXAMPLE | PASS | actual Wilson finite torus L>=4, small nonzero beta; not continuum or mass gap |
| Sharp finite-data boundaries | PROVED / COUNTEREXAMPLE | PASS with erratum | model-class trace and loop-moment theorems; seed dimension is 2^K |

**Final line:** all audited computations replicate; the only substantive erratum is the trace-bootstrap dimension off-by-one (2^K rather than 2^(K+1)); actual 4D SU(2) Wilson existence, continuum limit, mass gap and Clay remain OPEN.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
