# Certified moment-bootstrap obstruction: exact PTE spectra, truncated moment-cone certificates, and 2D SU(2) interval benchmarks

Status labels: The finite moment-cone theorems, PTE certificates and the 2D SU(2) interval computation below are `PROVED`. The finite-moment bootstrap route for a 4D spectral gap is `COUNTEREXAMPLE` (blocked). The actual 4D SU(2) Wilson mass gap remains `OPEN`.

## 1. Setup

Let T be a positive trace-class operator with leading simple eigenvalue 1 and remaining spectrum in [0,1]. Write the excited power traces
  b_k = Tr(T^k) - 1 = sum_j lambda_j^k,  k = 1,...,K.
A finite-moment bootstrap tries to lower-bound the gap 1 - lambda_1 (or -log lambda_1) using only b_1,...,b_K. We certify here that this is impossible on an explicit nonempty open class, and quantify exactly what a positive gap certificate needs.

## 2. Truncated moment-cone lemma

For even K = 2n and m = (m_0,...,m_{2n}), form
  H_n(m)_{ij} = m_{i+j},  0 <= i,j <= n,
  M_{n-1}(x(1-x)m)_{ij} = m_{i+j+1} - m_{i+j+2},  0 <= i,j <= n-1.
Lemma (`PROVED`, Markov-Lukacs / truncated Stieltjes). m is the moment vector of a positive measure on [0,1] iff H_n(m) and M_{n-1}(x(1-x)m) are PSD. It lies in the interior of the truncated moment cone iff both matrices are positive definite.

We check PSD/PD exactly over Q by enumerating all principal minors with `Fraction` arithmetic (no floats, no tolerances). This is a machine-checkable dual-free certificate.

## 3. Exact PTE spectra: identical first K power sums, different gaps

For each K, the table gives two rational spectra in [0,1] with exactly equal power sums sum x^k for k=1,...,K, but gaps 0 and positive. Rows K=4,5,6 are the normalized Thue-Morse partitions of {0,...,2^{K+1}-1}; K=1,2,3 are small exact PTE pairs. All identities are verified by exact rational exponentiation in the companion script.

| K | gap A | gap B | positive gap difference | zero-gap side |
|---|---|---|---|---|
| 1 | 1/3 | 0 | 1/3 | B = {1,0} |
| 2 | 1/6 | 0 | 1/6 | B = {1,1/3,1/6} |
| 3 | 0 | 1/11 | 1/11 | A = {0,4/11,7/11,1} |
| 4 | 1/31 | 0 | 1/31 | side of size 16 containing 1 |
| 5 | 0 | 1/63 | 1/63 | side of size 32 containing 1 |
| 6 | 1/127 | 0 | 1/127 | side of size 64 containing 1 |

This rigorously extends the K=2,3 PTE witness to K=1,...,6 (and the Thue-Morse construction gives every K at size 2^K).

## 4. Open-class no-go theorem and exact certificates

Theorem 1 (`PROVED`). Fix even K=2n. Let b=(b_1,...,b_K). Suppose there is m_0 >= 1 such that
  (i) (m_0,b) is in the interior of the [0,1] truncated moment cone, and
  (ii) (m_0-1, b_1-1,...,b_K-1) is in the interior of that cone.
Then b is realized by a positive spectrum with an atom of weight at least 1 at lambda=1 (gap 0), and by a positive-gap spectrum; the same holds on an open neighborhood of b. Hence no function of b_1,...,b_K alone can give a positive uniform lower bound on 1-lambda_1 on that neighborhood.

Proof. By the lemma, (ii) gives a positive measure nu on [0,1] with moments (m_0-1, b_1-1,...,b_K-1). Then delta_1 + nu matches (m_0,b_1,...,b_K) and has an atom at 1. By (i), the moment cone has interior near b, yielding a positive-gap neighbor; openness follows from strict positivity of principal minors. QED.

Exact interior certificates (all principal minors positive; values are the minimum principal minor):

| K | m_0 | full H_n / M_{n-1} minors | residual H_n / M_{n-1} minors |
|---|---|---|---|
| 2 | 3 | 41/36 ; 13/36 | 1/36 ; 13/36 |
| 4 | 16 | 1048256/923521 ; 306240/923521 | 571104/923521 ; 306240/923521 |
| 6 | 64 | 6172001374268620800/8594754748609397887 ; 1453664719503360000/8594754748609397887 | 4796755465362739200/8594754748609397887 ; 1453664719503360000/8594754748609397887 |

For K=2 the vector is b=(3/2,41/36), realized by both {5/6,2/3,0} (gap 1/6) and {1,1/3,1/6} (gap 0). The minimum full minors are positive by margins 41/36 and 13/36, so the no-go open class contains an explicit rational ball.

Christoffel sharp dual certificate. For K=2, m_0=3, the maximal possible atom weight at x=1 among all representing measures is lambda_max = 1/(v^T H^{-1} v) = 42/41 > 1, with v=(1,1). This independent dual calculation confirms that weight 1 at 1 is feasible with room. Boundary witness: the single-atom spectrum {1/2} has m=(1,1/2,1/4), H_1 singular (det 0), and the checker returns BOUNDARY_PSD, not INTERIOR.

## 5. Certified interval Bessel computation for the 2D SU(2) Wilson transfer operator

Let w_beta(U)=exp(beta tr U) on SU(2), and let C_w be the class-function convolution (single-plaquette transfer) operator. Its character eigenvalues are
  lambda_j = a_j/(2j+1),  a_j = I_{2j}(2 beta) - I_{2j+2}(2 beta) = ((2j+1)/beta) I_{2j+1}(2 beta),
with normalized excited eigenvalues r_j=lambda_j/lambda_0 (j>=1). This is the standard 2D SU(2) Wilson character transfer spectrum; it is not a 4D statement.

All enclosures use exact rational arithmetic: I_n(2 beta)=sum_{k>=0} beta^{n+2k}/(k!(n+k)!) is a positive series; its tail after L terms is bounded by t_L/(1-q) with q=beta^2/((L+1)(n+L+1)). We used L=24, J=10 and telescoping sum_{j>J} a_j=I_{2J+2}. Strict decrease lambda_0>lambda_1>...>lambda_J was certified at every beta.

| beta | b_1 interval | b_2 interval | certified gap -log(lambda_1/lambda_0) | moment gap certificate |
|---|---|---|---|---|
| 1 | [0.1400655018,0.1400655018] | [0.017925942,0.017925942] | [2.0118191813,2.0118191813] | b_1<1 one-moment |
| 2 | [0.3981256538,0.3981256538] | [0.119624237,0.119624237] | [1.0730827601,1.0730827601] | b_1<1 one-moment |
| 4 | [0.8636896164,0.8636896164] | [0.396894101,0.396894101] | [0.5269968514,0.5269968514] | b_1<1 one-moment |
| 6 | [1.2428705938,1.2428706015] | [0.647343393,0.647343399] | [0.3461821523,0.3461821523] | b_2<1 two-moment |
| 8 | [1.5680632107,1.5680635821] | [0.867800506,0.867800794] | [0.2574163499,0.2574163506] | b_2<1 two-moment |
| 10 | [1.8569344162,1.8569411149] | [1.065935414,1.065941426] | [0.2048088547,0.2048097447] | open-class no-go |

At beta=10 the certified box for (b_1,b_2) lies strictly inside the K=2 no-go class. Exact rational corner checks at m_0=13 (all four corners of the b_1,b_2 box) give minimum principal minors: full H 1.065935, full M 0.790993, residual H 0.056877, residual M 0.790993, all strictly positive. Therefore even exact first two moments of this actual 2D SU(2) Wilson transfer operator admit a zero-gap spoofer; the positive gap in the table comes from the operator, not from those two moments. At beta=1,2,4,6,8 the certified sign of b_1 or b_2 gives the elementary positive gap bounds lambda_1 <= b_1 or lambda_1 <= sqrt(b_2).

## 6. Machine-checkable certificates and corruption tests

Pure-stdlib code uses `fractions.Fraction` only. Output artifacts: `certificates.json` (all exact matrices, principal minors, interval endpoints, corner certificates) and `checks.log`. Every certificate line ends PASS; the script exits 0 only if all pass. Corruption tests: (1) tampering one PTE element is REJECTED (power sums unequal); (2) replacing the positive-gap side by an identical spectrum is REJECTED (equal gaps); (3) lowering b_2 below the moment-cone boundary is REJECTED (negative principal minor); (4) a Christoffel parameter with lambda_max<1 is REJECTED; (5) Bessel interval containment passes from L=2 to L=20 with width shrinking from 1.07e-9 to 1.55e-51.

## 7. Red-team audit and consumer bridge

Red-team checks: principal-minor enumeration is basis-independent and exact; the localizing matrix indexing was checked against the Markov-Lukacs identity p(x)=a(x)^2+x(1-x)b(x)^2; the Bessel normalization lambda_j=a_j/(2j+1) was checked via chi_j(I)=2j+1 and orthogonality; the tail q<1 is verified explicitly for every Bessel input; all interval endpoints are rational with outward rounding. A hostile reviewer can rerun the script and compare SHA-256 hashes of `certificates.json`.

Consumer bridge: (a) finite-K moment-only lower bounds on a spectral gap are impossible on the certified open class, closing the naive transfer-matrix bootstrap route; (b) one moment still gives lambda_1<=b_1, and X(s)<=c<1 gives the one-moment gap bound; (c) rank cap D<=K plus Newton identities, or an operator-norm/tail bound eta plus Weyl, restores a valid gap certificate; (d) the 2D SU(2) table supplies certified benchmarks for any proposed moment-plus-tail algorithm. These implications are conditional on the named rank/tail input; they do not close any 4D SU(2) Wilson step.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
