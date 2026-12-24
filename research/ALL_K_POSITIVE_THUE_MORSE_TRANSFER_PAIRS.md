# All-Order Strictly Positive Rational Thue-Morse Transfer Pairs

## Summary

We resolve the open positivity step of the trace-moment bootstrap obstruction for the Thue-Morse/Prouhet spectral pair. For every K >= 1 there are rational symmetric positive-semidefinite transfer matrices T_A, T_B of dimension 2^K, with every entry strictly positive, whose spectra are the even-popcount and odd-popcount subset-sum sets A_m, B_m (m = K+1) of {0,...,2^m - 1}. Hence Tr(T_A^n) = Tr(T_B^n) for n = 1,...,K, the first difference at n = K+1 is (-1)^(K+1)(K+1)! 2^(K(K+1)/2), and the mass gaps differ. This removes the diagonal-matrix weakness of the trace-only bootstrap counterexample: the ambiguity persists under strict entrywise positivity, rationality, reflection positivity, nearest-neighbour locality and known dimension.

An explicit certified 8x8 rational strictly positive pair is given for K = 3. Scope: finite-dimensional one-dimensional reflection-positive nearest-neighbour transfer matrices/models only. No claim is made about actual four-dimensional SU(2) Wilson lattice gauge theory, continuum limits, or the Clay problem.

## 1. Thue-Morse/Prouhet spectra

For m >= 2 set
A_m = { a in {0,...,2^m - 1} : popcount(a) is even },
B_m = { b in {0,...,2^m - 1} : popcount(b) is odd }.

Binary subset sums of {1,2,...,2^(m-1)} are unique, so each set has n = 2^(m-1) = 2^K distinct nonnegative elements (K = m-1). The product identity gives
F_m(t) = sum_{a in A_m} e^(a t) - sum_{b in B_m} e^(b t)
       = prod_{j=0}^{m-1} (1 - e^(2^j t))
       = (-1)^m 2^(m(m-1)/2) t^m + O(t^(m+1)).
Therefore sum_{A_m} a^r = sum_{B_m} b^r for r = 0,...,m-1, while at r = m the difference is
Delta_m = (-1)^m m! 2^(m(m-1)/2) = (-1)^(K+1) (K+1)! 2^(K(K+1)/2).
Because all elements are distinct, each set has a strictly largest element: the hypotheses of the positive-symmetric realization theorem hold.

## 2. All-order positive rational realization

**Real positivity lemma (Ccapa and Soto, 2009).** If lambda_1 > lambda_2 >= ... >= lambda_n >= 0, there exists an orthogonal matrix Q in O(n) such that Q diag(lambda_1,...,lambda_n) Q^T has all entries strictly positive. This is the positive-symmetric realization theorem of J. Ccapa and R. L. Soto, "On spectra perturbation and elementary divisors of positive matrices", Electronic Journal of Linear Algebra 18 (2009), 462-481, https://journals.uwyo.edu/index.php/ela/article/view/651 (abstract and main theorem; cited, not copied).

**Rational density lemma.** Rational orthogonal matrices are dense in O(n). For rational t, the plane rotation with c = (1 - t^2)/(1 + t^2), s = 2t/(1 + t^2) is rational and these rotations are dense in SO(2); embedded plane rotations generate SO(n); SO(n) is dense in O(n) (compose with a fixed rational reflection in the other component). Approximating a realizing Q from the real positivity lemma by a rational orthogonal Q close enough preserves strict positivity, because the set of matrices with all entries positive is open.

**Theorem (all K).** For every K >= 1 (m = K+1) there exist rational symmetric positive-semidefinite n x n matrices T_A^(K), T_B^(K), n = 2^K, with all entries strictly positive, having spectra A_m and B_m respectively. Consequently:
1. Tr(T_A^n) = Tr(T_B^n) for n = 1,...,K, and Tr(T_A^(K+1)) - Tr(T_B^(K+1)) = (-1)^(K+1)(K+1)! 2^(K(K+1)/2).
2. Both matrices are exact rational nearest-neighbour transfer matrices of a one-dimensional chain with 2^K states and strictly positive Boltzmann weights; being PSD, they are reflection-positive. Perron-Frobenius makes the top eigenvalue simple in each.
3. The mass gaps -log(lambda_2/lambda_1) differ for every K. For K = 1: A_2 = {0,3} has infinite gap and B_2 = {1,2} has gap log 2. For m >= 3, writing x = 2^m, the top two eigenvalues are (x-1, x-4) in one set and (x-2, x-3) in the other (order swapped by parity of m). Their gap ratios differ because (x-1)(x-3) - (x-2)(x-4) = 2x - 5 > 0. Examples: K = 2 gives ratios 6/5 vs 7/4; K = 3 gives ratios 15/12 = 5/4 vs 14/13.
4. Hence even with dimension 2^K, rational weights, strict positivity and reflection positivity fixed, vacuum traces Z_1,...,Z_K do not determine the mass gap. Any trace-only bootstrap inference of a gap needs additional independent input. This is a model-class obstruction, not a statement about four-dimensional SU(2) Wilson theory.

## 3. Explicit certified K = 3 (m = 4) pair

Spectra: A_4 = {0,3,5,6,9,10,12,15}, B_4 = {1,2,4,7,8,11,13,14}; dimension 8 = 2^3.
The deterministic pure-standard-library certificate constructs real orthogonal proposals by rational-Givens coordinate search, maps them through the exact rational Cayley transform Q_r = (I-A)(I+A)^(-1) with a rational skew matrix A having denominator 1000, and checks everything in exact rational arithmetic:

- Q_A, Q_B are exactly orthogonal (Q^T Q = I) and rational.
- T_A = Q_A diag(A_4) Q_A^T and T_B = Q_B diag(B_4) Q_B^T are exactly symmetric and every one of their 64 entries is strictly positive.
- Minimum entries: T_A min = 556709179062102579983040567811198933293938409030000 / 69279784755150133843708297231614597308275523992778881, approximately 0.00803566554; T_B min = 116261928714875585843225699937996065312108353600 / 6934180928424010942368510929167133482001304063147, approximately 0.01676649772.
- Exact traces computed from T (not merely from the spectrum): Tr T_A = Tr T_B = 60; Tr T_A^2 = Tr T_B^2 = 620; Tr T_A^3 = Tr T_B^3 = 7200; Tr T_A^4 = 89924 and Tr T_B^4 = 88388, difference 1536 = 4! 2^6.
- Gaps: log(15/12) = log(5/4) = 0.22314355... versus log(14/13) = 0.07410797..., different.

The certificate also independently checks the Thue-Morse/Prouhet identity, set sizes, distinctness, trace first-difference formula, gap inequalities and closed-form top pairs for m = 2 through 11. Result: 115 PASS, 0 FAIL. The script is deterministic, uses only the Python 3 standard library, reads no files and uses no network.

## 4. Correction to the inherited statement

The earlier trace-bootstrap report and its campaign dossier state the two matrices have dimension 2^(K+1), and the report's theorem states dimension 2^m for diag over A_m. Since A_m and B_m each contain 2^(m-1) = 2^K elements (m = K+1), the correct dimension is 2^(m-1) = 2^K: K = 2 gives 4x4, matching the explicit pair in that report, and K = 3 gives the 8x8 pair certified here. The trace first-difference formula and all other constants in that result are unchanged. The correction is an off-by-one/dimension factor of two only; the non-identifiability conclusion stands.

## 5. Reproduction

The certificate is one Python 3 file, `ALL_K_POSITIVE_THUE_MORSE_certify.py`, with no third-party dependencies. Running `python3 ALL_K_POSITIVE_THUE_MORSE_certify.py` reproduces all 115 checks. External credit: Ccapa and Soto (2009), Electronic Journal of Linear Algebra 18, 462-481, used as a cited theorem for real positive symmetric realization.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
