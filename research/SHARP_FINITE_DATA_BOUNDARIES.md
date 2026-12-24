# Sharp Boundaries and Minimal Counterexamples for Two Finite-Data Bottlenecks

**Integrator card**

- **Claims and labels:** Theorem A (dimension-sharp trace-moment obstruction) `PROVED`; Theorem B (cutoff-sharp loop-moment obstruction with minimal Gaussian atoms) `PROVED`; explicit minimal strictly positive rational symmetric trace pairs for K=1,2,3 `COUNTEREXAMPLE` (exact); explicit 3-atom N=5 loop-moment measure `COUNTEREXAMPLE` (exact); escape-hatch separation table `PROVED` (model-class); actual 4D SU(2) Wilson existence and mass gap `OPEN`.
- **Scope:** finite-dimensional transfer-matrix trace data and single-SU(2)-variable Wilson-loop winding moments at zero coupling, plus the real perturbation family for all K. Model-class statements only; no actual 4D SU(2) Wilson theorem is claimed.
- **Constants:** minimal dimension K+1 (against 2^(K+1)); K=1 Tr=3, Tr^2 = 5 vs 13/2, gaps log 2 vs log 5; K=2 Tr^2=14, Tr^3 difference 360/343, gaps log(3/2) vs log(19/17); K=3 Tr^4 difference 720, gaps log(3/2) vs log(11/10); minimal atoms r_N=ceil((N+1)/2); Gauss measure matches W_1..W_{2r-1} and differs at W_{2r} by exactly -1; explicit 3-atom measure at N=5 has W_6=-1 against Haar 0 (4-atom seed has W_6=+1/2).
- **Files:** `REPORT.md`, `checks.py`, and the deterministic PASS transcript produced by running `python3 checks.py`.
- **One-line public summary:** The two finite-data no-go results used in cross-framework synthesis are sharpened to their exact minimal dimensions and minimal atomic supports, with explicit smaller rational or atomic counterexamples and a clean escape-hatch separation.
- **Opening exploited:** exact alternate-framework theorems from the report moonshot (trace bootstrap non-identifiability with dimension 2^(K+1); 4-atom loop-moment measure matching five windings and failing the sixth by +1/2) and the report final synthesis verdict that finite data underdetermine the next scale.
- **Ledger item moved:** C20-L5 cross-framework synthesis (common bottleneck, minimal lemma list, killed false routes): the two finite-data obstructions are replaced by sharp boundary theorems, proven independent, and removed from the load-bearing actual-Wilson bottleneck list.

---

## 0. Result in one paragraph

The synthesis reading that "finite data cannot determine the next scale" is sharpened and bounded. For transfer-matrix traces, dimension 2^(K+1) is not needed: K traces leave the gap undetermined at the minimal dimension d=K+1, and no two PSD matrices with at most K nonzero eigenvalues can share the first K traces yet differ in gap. Explicit strictly positive rational symmetric pairs of sizes 2, 3, and 4 certify this for K=1, 2, and 3. For single-plaquette Wilson-loop windings, the 4-atom measure matching W_1..W_5 is not minimal: a 3-atom measure matches W_1..W_5 and differs at W_6 by -1. In general, r=ceil((N+1)/2) atoms are necessary and sufficient to match W_1..W_N, the r-point Gauss measure matches W_1..W_{2r-1} and differs at W_{2r} by exactly -1, and all windings together determine Haar uniquely. The two obstructions are logically independent and each is removed by an explicit hypothesis, so neither is a common load-bearing bottleneck for actual 4D SU(2) Wilson; the open roots remain volume-uniform estimates.

All checks are exact rational arithmetic or certified exact polynomial Sturm counts, with a clearly labelled floating-point supplement for Gauss measures r=1..8. The deterministic check transcript reports **PASS=116 FAIL=0**.

## 1. Theorem A: trace-dimension boundary is sharp at d=K+1

Let T be a real symmetric positive-semidefinite d x d matrix with eigenvalues lambda_1 >= ... >= lambda_d >= 0. Write p_n = Tr(T^n) = sum_i lambda_i^n.

**Theorem A.** Fix K >= 1.

1. **Determination below the boundary.** If the number of nonzero eigenvalues of each matrix is at most K, then p_1,...,p_K determine the nonzero spectrum, and hence the mass gap -log(lambda_2/lambda_1), uniquely. In particular a dimension bound d <= K suffices.
2. **Sharp existence.** For every K >= 1 there exist two real symmetric positive-definite (K+1) x (K+1) matrices with p_n(A)=p_n(B) for n=1,...,K and strictly different gaps.
3. **Rational strictly positive certificates.** For K=1,2,3 there exist pairs of strictly positive rational symmetric matrices of size K+1 with the stated equality and gap separation.

**Proof of (1).** Newton identities give, for n >= 1,

  n e_n = sum_{j=1}^n (-1)^(j-1) e_{n-j} p_j,

where e_n is the n-th elementary symmetric polynomial in the eigenvalues (e_0=1). Thus p_1,...,p_K determine e_1,...,e_K. If at most K eigenvalues are nonzero, all elementary symmetric polynomials of the nonzero eigenvalues are determined, so their characteristic polynomial and multiset are determined; zero eigenvalues do not change the gap.

**Proof of (2).** Choose distinct positive reals lambda_1,...,lambda_d with d=K+1 and let Q(t)=prod_i (t-lambda_i). For rational s != 0 small, P_s(t)=Q(t)+s differs from Q only in the constant term, so e_1,...,e_K are unchanged while e_{K+1} changes. Since the roots of Q are simple, for small s the roots r_i(s) remain real, positive, simple, and ordered near lambda_i. Newton identities then give p_n(r(s))=p_n(lambda) for n <= K, while p_d changes because the Newton identity at n=d contains the term (-1)^d d e_d. For the gap, implicit differentiation gives r_i'(0) = -1/Q'(lambda_i). With lambda_1<...<lambda_d, Q'(lambda_d)>0 and Q'(lambda_{d-1}) has sign (-1), so

  d/ds [log(r_d/r_{d-1})] at s=0 = -1/(lambda_d Q'(lambda_d)) + 1/(lambda_{d-1} Q'(lambda_{d-1})) < 0.

Hence the gap changes strictly for every nonzero small s. Diagonal matrices diag(r_i(s)) are symmetric positive-definite witnesses.

**Proof of (3), explicit certificates.** Let H be rational orthogonal and D diagonal positive; then M=H D H^T is rational symmetric, strictly positive if all entries are positive, and has the same power sums and gap as D.

- **K=1, d=2.** A=[[3/2,1/2],[1/2,3/2]] has eigenvalues {1,2}; B=[[3/2,1],[1,3/2]] has eigenvalues {1/2,5/2}. Both are strictly positive rational symmetric, Tr(A)=Tr(B)=3, Tr(A^2)=5 vs Tr(B^2)=13/2, and gaps log 2 vs log 5.
- **K=2, d=3.** Take D_A=diag(1,2,3) and D_B=diag(6/7,17/7,19/7), and conjugate by the rational orthogonal matrix

  H = [[5/13, 108/125, 528/1625], [-12/13, 9/25, 44/325], [0, -44/125, 117/125]].

  Exact checks verify H^T H=I, all entries of H D_A H^T and H D_B H^T are strictly positive, both have Tr=6 and Tr^2=14, Tr^3 is 36 vs 11988/343 (difference 360/343), and the gaps are log(3/2)=0.405465... vs log(19/17)=0.111226..., a ratio 3.645.
- **K=3, d=4.** Take D_A=diag(1,5,8,12) and D_B=diag(2,3,10,11) (the report PTE(4,3) pair shifted by +1), conjugated by

  H = [[4/5, 0, 24/85, 9/17], [0, 16/65, -189/221, 504/1105], [-3/5, 0, 32/85, 12/17], [0, -63/65, -48/221, 128/1105]].

  Exact checks verify H^T H=I, strict positivity, equal traces 26, 234, 2366 for n=1,2,3, fourth-power traces 25458 vs 24738 (difference 720), and gaps log(3/2)=0.405465... vs log(11/10)=0.095310..., a ratio 4.254.

**Comparison with the seed theorem.** The seed trace theorem uses dimension 2^(K+1): 4, 8, 16 for K=1,2,3, and its explicit K=2 strictly positive pair has dimension 4. The sharp minimal dimension is K+1: 2, 3, 4. The obstruction is therefore a genuine unbounded-state-space effect, not an artifact of exponential dimension, and any a priori state-space bound d <= K removes it completely.

## 2. Theorem B: every finite loop cutoff is sharp, minimal, and escaped by completeness

Let t=chi_{1/2}(U)=2 cos(theta) in [-2,2]. A positive class measure on SU(2) pushes to a positive probability measure mu on [-2,2]. Haar pushes to the Wigner semicircle law with even moments m_{2k}=Catalan(k) = 1,1,2,5,14,42,... and odd moments 0. For a loop winding n times around the single plaquette, W_n = integral P_n(t) dmu with P_n(t)=2 T_n(t/2), the monic Chebyshev polynomial: P_0=2, P_1=t, P_{n+1}=t P_n - P_{n-1}. Hence Haar W_1..W_6 = 0,-1,0,0,0,0.

**Theorem B.** Fix N >= 1 and put r_N = ceil((N+1)/2).

1. **Minimal atoms.** A positive atomic measure matching W_1,...,W_N (with total mass 1) needs at least r_N atoms; r_N atoms suffice.
2. **Gauss witness.** For every r >= 1, the r-point Gauss quadrature measure nu_r for the semicircle law (nodes the r roots of U_r(t/2), positive Gauss weights) matches W_1,...,W_{2r-1} exactly and satisfies W_{2r}(nu_r) - W_{2r}(Haar) = -1.
3. **Explicit minimal witness at N=5.** nu_3 = (1/4)(delta_{sqrt 2} + delta_{-sqrt 2}) + (1/2) delta_0 has 3 atoms, moments m_0=1 and m_{2k}=2^(k-1) for k>=1, matches W_1..W_5 = 0,-1,0,0,0, and has W_6=-1 against Haar 0, difference -1.
4. **Infinite cutoff.** The only positive measure on [-2,2] matching all W_n is Haar.

**Proof of (1).** Because {1, P_1, ..., P_N} is a basis of polynomials of degree at most N, matching W_1..W_N plus normalization is equivalent to matching all moments m_0..m_N. If a positive r-atom measure nu = sum_{j=1}^r w_j delta_{t_j} matched m_0..m_N with 2r <= N, then q(t)=prod_{j=1}^r (t-t_j)^2 has degree 2r <= N, integral q dnu = 0, while integral q dHaar > 0 because the semicircle density is positive on the interior; contradiction. Hence 2r > N and r >= ceil((N+1)/2). Gauss quadrature with r_N nodes is exact for degree <= 2r_N-1 >= N, giving sufficiency.

**Proof of (2).** For monic P_{2r}, Euclidean division by the monic orthogonal polynomial pi_r=U_r(t/2) gives P_{2r}=pi_r s_r + rem with deg(s_r)=r, deg(rem)<r, and s_r=pi_r+lower. Gauss evaluation at the zeros of pi_r gives integral rem dHaar, so

  W_{2r}(Haar) - W_{2r}(nu_r) = integral pi_r s_r dHaar = integral pi_r^2 dHaar = 1,

using orthogonality of pi_r to lower-degree polynomials and the standard monic semicircle norm integral pi_r^2 dHaar = 1. Thus W_{2r}(nu_r) - W_{2r}(Haar) = -1. Exact rational checks verify moment sequences for r=1 (delta_0), r=2 ((delta_{-1}+delta_1)/2), and r=3 (nu_3), and a labelled floating-point check verifies moments and the -1 difference for r=1..8.

**Proof of (3).** Direct evaluation: m_0=1, m_2=1, m_4=2 give W_1=0, W_2=-1, W_3=0, W_4=0, W_5=0; m_6=4 gives W_6 = m_6 - 6m_4 + 9m_2 - 2 = 4 - 12 + 9 - 2 = -1.

**Proof of (4).** Matching all W_n plus normalization matches all polynomial moments. Polynomials are uniformly dense in C([-2,2]), so the two compactly supported probability measures coincide.

**Comparison with the seed witness.** The seed 4-atom measure nu_4=(1/10)(delta_{sqrt 3}+delta_{-sqrt 3})+(2/5)(delta_{1/sqrt 2}+delta_{-1/sqrt 2}) has moments (1/5)3^k+(4/5)(1/2)^k; exact replay confirms W_1..W_5 match Haar and W_6=+1/2. It is valid but uses 4 atoms and is not minimal: nu_3 uses the minimal 3 atoms and gives the larger-magnitude canonical mismatch -1. At every finite N the obstruction is exact and sharp, but it is purely a cutoff effect: an infinite moment sequence is determinate on the compact interval.

## 3. Escape-hatch lattice and killed false routes (C20-L5 synthesis verdict)

| Candidate common bottleneck | Sharp obstruction | Exact threshold | Exact escape hatch |
|---|---|---|---|
| Trace-only transfer data determine the gap | Theorem A | undetermined iff effective dimension can reach K+1; impossible if at most K nonzero eigenvalues | state-space bound d <= K, or the (K+1)-th trace |
| Finitely many Wilson-loop moments determine the next winding | Theorem B | at least ceil((N+1)/2) atoms; Gauss witness fails W_{2r} by -1 | full moment sequence (unique Haar on [-2,2]), or one further loop |

**Separation.** Neither obstruction implies the other. Theorem A is a finite-dimensional matrix statement over arbitrary PSD spectra at minimal dimension K+1; it is not a single-class-measure statement on SU(2). Theorem B is a compact-interval measure statement with an unbounded number of atoms; its unique-determinacy escape uses infinitely many moments, which says nothing about the gap of a general positive (K+1)-state transfer matrix with K traces. Each escape hatch removes only its own obstruction.

**Killed or corrected false routes for synthesis.**

1. **False:** "the trace obstruction needs exponential dimension 2^(K+1), so unbounded dimension is the operational bottleneck." Corrected: dimension K+1 is necessary and sufficient; a bound d<=K kills it. Any synthesis lemma stating an exponential dimension requirement is replaced by the sharp K+1 threshold.
2. **False:** "the 4-atom loop measure is a minimal/sporadic exhibition." Corrected: 3 atoms are minimal at N=5, the canonical -1 mismatch is exact at every even cutoff 2r, and infinite loop data determine Haar uniquely. Finite loop-moment incompleteness is a cutoff artifact, not a structural barrier.
3. **False:** "finite data underdetermination is the common load-bearing bottleneck across frameworks." Corrected: the two finite-data obstructions are sharp model-class statements, are logically independent, and are each removable by explicit hypotheses; they are not actual 4D SU(2) Wilson no-go theorems and do not replace the open volume-uniform roots. The load-bearing common bottleneck remains the uniform finite-to-infinite-volume control.

## 4. Scope and limitations

- Both theorems concern model classes: finite symmetric PSD transfer matrices with trace data, and positive class measures on a single SU(2) plaquette at zero coupling. They are not actual 4D SU(2) Wilson theorems.
- Theorem A covers power traces of positive operators; it does not address off-diagonal correlators, locality-constrained transfer matrices beyond PSD/positivity, or reflection positivity beyond PSD. The explicit matrices are strictly positive, hence irreducible Perron-Frobenius transfer weights for a one-dimensional nearest-neighbor chain with K+1 states.
- Theorem B covers only single-plaquette winding loops at zero coupling; nonzero coupling, multiple plaquettes, and full Schwinger-Dyson or lattice gauge-invariance constraints are outside its scope. The numerical check for r=4..8 is a labelled floating-point supplement and is not used in the exact statements.
- Actual 4D SU(2) Wilson existence, uniqueness, and mass gap remain `OPEN`.

## 5. Files and verification

- `checks.py`: deterministic pure Python 3 standard library, exact Fraction arithmetic, no network and no file reads. Sections A (trace-dimension boundary, Newton identities, explicit K=1,2,3 pairs, Sturm certification of the K=4,5 perturbation family), B (Chebyshev loop moments, exact r=1,2,3 Gauss witnesses, inherited 4-atom replay, floating-point r=1..8 supplement), C (separation and Catalan recurrence checks).
- Verification transcript: running `python3 checks.py` prints all PASS lines and ends with `SUMMARY PASS=116 FAIL=0`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
