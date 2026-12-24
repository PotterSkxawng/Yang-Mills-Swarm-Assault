# Integrator card

- **Ledger item moved:** C04-L1 (actual-Wilson twisted partition ratios r_{k,N} and neutral trace z_N at the principal box).
- **Claim 1 (`PROVED`, finite N, actual 4D SU(2) Wilson, cubic principal box).** At the cubic principal box (spatial side 2Ns, time T_N = floor(Ns)) the seven twists collapse to three cubic values r_{1,N}, r_{2,N}, r_{3,N}. In terms of d_i = 1 - r_i and z_N, the exact criterion (B0) X_N = log Tr R^{T_N} <= c = 1/8192 is the single rational linear inequality z_N + (1+delta)(3 d_1 + 3 d_2 + d_3)/8 <= delta, equivalently (1+z_N) 8/(8 - 3d_1 - 3d_2 - d_3) <= 1+delta. No LP loss occurs. The sharp feasible polytope, its facets, the exact marginal floors d_1,d_3 <= 2(delta-z_N)/(1+delta) and d_2 <= 4(delta-z_N)/(3(1+delta)), and the sharp sufficient cubic LP thresholds are all re-derived and exact-certified.
- **Claim 2 (`COUNTEREXAMPLE`, strictly positive symmetric center-graded cubic transfer kernels, not actual Wilson).** Even full untwisted spectrum convergence plus the uniform boundary bound X_N = c plus cubic symmetry, simple Perron eigenvalue 1, strict positivity, and positive-semigroup T-th roots for every time depth T does NOT determine r_{k,N} or its limit. Two 8x8 strictly positive cubic kernels with identical full eigenvalue multiset {1, a (x3), b (x3), c} and identical traces Tr K^T for every T >= 1 have X = c, z = 0, and different r_{1,N}, r_{3,N}. A 16x16 pair with the same full spectrum and X = c has z = 0 versus z = c_f > 0 and different twists. Hence convergence of all untwisted transfer traces (even a strengthened (P)) is strictly weaker than sector-resolved (P_sec) and cannot close C04-L1.
- **Claim 3 (`PROVED` erratum and repair).** The inherited fixed-z sharpness proof for the orbit trace/gap bound ("tensor the pure-orbit kernel at X = c with a neutral block of excited trace z") is wrong as written: tensoring multiplies the flux trace by (1+z) and gives X = log(1+z) + c > c for z > 0. The bound Z_O <= (delta-z)/g and its sharpness survive; a corrected explicit 16-dimensional strictly positive cubic kernel realizes Z_O = (delta-z)/g at X = c for every 0 <= z < delta.
- **Claim 4 (`OPEN`, actual 4D SU(2) Wilson dynamics).** The exact failing lemma is isolated as D_L1: at some fixed principal box s there must be a neutral trace bound z_N(s) <= A < delta and a twist bound on a spanning set (one axial class suffices on the cubic box) for all large N. Neither bound follows from the finite-N algebra, positivity, cubic symmetry, full-spectrum convergence, or the fixed-lattice-box weak-coupling theorem. The quantitative C04-L1 target is equivalent to (B0), not merely sufficient.
- **Scope:** finite-N actual Wilson identities are unconditional on the cubic principal box (with the quoted twist-positivity quantifier T_N >= 3). The obstruction kernels are abstract positive center-graded transfer data, never claimed as actual 4D Wilson transfer matrices. No numerical value of actual-Wilson z_N or r_{k,N} at a principal box is claimed.
- **Constants:** c = 1/8192; delta = e^c - 1 = 1.220777633837710...e-4; P = delta/(1+delta) = 1.2206286222...e-4; L = log(1/delta) = 9.010852311502157...; r_min = (1-delta)/(1+delta) = 0.999755874275555...; r_c = 1 - 4P/3 = 0.999837249517...; r_13 = 1/(1+delta) = 0.999877937138...; r_23 = (5+delta)/(5(1+delta)) = 0.999902349710...; r_1c = (3+delta)/(3(1+delta)) = 0.999918624759...; r_all = (7-delta)/(7(1+delta)) = 0.999860499586....
- **Files:** CLAIM.md, REPORT.md, checks.py, checks.log (66 PASS, 0 FAIL, pure Python 3 stdlib, deterministic, reads no files).
- **One-line public summary:** Exact cubic principal-box reduction of twisted ratios and neutral trace, a sharp same-spectrum obstruction proving sector-resolved convergence is indispensable, and a repair of the fixed-z orbit sharpness proof.
- **Opening exploited:** shape-resolved flux/twist Walsh dictionary and 127-subset LP table; cubic principal-box dictionary; sharp thresholds; the (P) versus (P_sec) separation. Result: exact reduction, exact sharp obstruction at the target boundary, fixed-z erratum and repair. Ledger status change: C04-L1 algebraic/identifiability layer is PROVED and sharp; the actual-Wilson quantitative layer remains OPEN with the precise failing lemma D_L1 named and proved equivalent to (B0).

## 1. Setting and exact finite-N dictionary

At a fixed principal box s > 0, spatial lattice side 2Ns, time depth T_N = floor(Ns), bare coupling beta_N -> infinity along asymptotic freedom. Let R_{N,s} = T/||T|| be the normalized positive Wilson transfer operator on the cubic spatial torus, C_k (k in K = F_2^3) the commuting center-twist unitaries, Pi_e = 8^{-1} sum_k chi_e(k) C_k, chi_e(k) = (-1)^{e.k}. Put
Z_{e,N} = Tr(Pi_e R_{N,s}^{T_N}) >= 0, Z_N = sum_e Z_{e,N}, p_e = Z_{e,N}/Z_N, z_N = Z_{0,N} - 1 >= 0,
r_{k,N} = Tr(C_k R_{N,s}^{T_N})/Z_N = sum_e chi_e(k) p_e, d_{k,N} = 1 - r_{k,N} = 2 sum_{e:k.e=1} p_e.
Exact Walsh inversion gives p_e = 8^{-1} sum_k chi_e(k) r_k, p_flux = 1 - p_0 = (1/8) sum_{k!=0} d_k, and p_e = (1/4) sum_{k:k.e=1} d_k - p_flux. Put D = sum_{k!=0} d_k. Then
X_N = log Z_N = log(1+z_N) + log(1/(1-p_flux)) = log[(1+z_N) 8/(8-D)].
Therefore X_N <= c if and only if z_N + (1+delta) D/8 <= delta if and only if (1+z_N) 8/(8-D) <= 1+delta. This is an identity, not a sufficient LP bound.

Cubic spatial symmetry acts by permuting the three cycles and gives three twist classes (Hamming weight 1,2,3), three flux-sector orbit probabilities P_1,P_2,P_3, and
d_1 = (2/3)P_1 + (4/3)P_2 + 2P_3,  d_2 = (4/3)(P_1+P_2),  d_3 = 2(P_1+P_3),
P_1 = 3(d_2+d_3-d_1)/8, P_2 = 3(d_1+d_2-d_3)/8, P_3 = (3d_1-3d_2+d_3)/8.
The feasible cubic twist polytope is P_1,P_2,P_3 >= 0, P_1+P_2+P_3 <= 1. Actual Wilson adds 0 <= d_{k,N} < 1 (strict twist positivity, quoted for time depth T_N >= 3; see the quantifier note below).

## 2. Audit of inherited constants, tables, and quantifiers

`checks.py` re-derives independently, using exact Fraction arithmetic and an exact Fraction Taylor bracket for delta (0 < delta < 1/8000), without importing any seed code:

1. The 127 nonempty twist subsets split under GL(3,2) (168 matrices) into 9 orbits of sizes 1,7,7,7,7,21,21,28,28. Every orbit representative is solved by an exact rational simplex with primal/dual certificates: basis triples K = 3/2 (28 subsets); 4-sets containing a line K = 5/4 (28); 4-caps K = 1 (7); 5-sets K = 1 (21); 6-sets K = 1 (7); all seven K = 7/8 (1); all 35 nonspanning subsets are unbounded. Rank<3 agrees exactly with unboundedness on all 127 subsets.
2. The cubic S_3 orbit LP table is exact: {1} -> 3/2; {2},{3} blind; {1,2},{1,3} -> 1; {2,3} -> 5/4; {1,2,3} -> 7/8.
3. The five-orbit prism dictionary and inverse are exact on rational samples; the 31 nonempty orbit subsets give blind 11, K = 3/2: 4, K = 5/4: 4, K = 1: 11, K = 7/8: 1.
4. All decimal thresholds match the inherited values to the displayed digits, with the strict ordering r_min < r_c < r_all < r_13 < r_23 < r_1c < 1. Threshold sufficiency z <= A, d_k <= (delta-A)/(K_S(1+delta)) implies X <= c is verified in exact arithmetic at boundary kernels for K = 3/2 and 7/8 at A = 0 and A = delta/4; the LP vertex kernels tensored with the neutral 2x2 block are strictly positive, symmetric, row-stochastic and have X = c exactly at the boundary.

**Erratum E1 (fixed-z sharpness proof).** The inherited orbit trace/gap theorem states Z_e <= (delta-z)/g for a flux orbit O of size g, and claims sharpness at fixed z in (0,delta) by "tensoring the pure-orbit kernel at X = c with a neutral block of excited trace z". That construction is wrong: tensoring a trace-(1+delta) pure-orbit kernel with the neutral block of eigenvalues (1,z) produces total trace (1+delta)(1+z), hence X = log(1+z) + c > c for every z > 0. The statement itself is true. A correct exact construction on 16 states labeled (x,i), x in F_2^3, i in {0,1}, is R = J/16 + E, where J is the all-ones matrix and E has Walsh blocks A_0 = z P_1, A_e = w P_1 for e in O, and 0 otherwise, with w = (delta-z)/g, P_0 = (1/2)[[1,1],[1,1]] and P_1 = (1/2)[[1,-1],[-1,1]]. The base J/16 contributes block P_0 at e = 0 (Perron eigenvalue 1), so the full e = 0 block is P_0 + z P_1 (eigenvalues 1 and z), the e in O blocks have eigenvalues w and 0, and all other blocks vanish. Then Tr R = 1 + z + g w = 1 + delta, Z_0 = 1 + z, Z_e = w = (delta-z)/g for e in O, and every entry of R is at least 1/16 - delta/16 > 0. `checks.py` verifies symmetry, row sums, strict positivity and exact traces for g = 3 and g = 1, and confirms the tensoring discrepancy. A companion 16x16 pair in Section 4 uses the same construction.

**Quantifier note Q1.** Strict twist positivity r_{k,N} > 0 for actual Wilson is inherited from Smith Lemma 4.39 / zero-flux trace Proposition 1.1(b), whose cited proof covers time depth T_N >= 3; an earlier audit (shape-stratified dictionary report, item E4) already flagged that the statement should carry T_N >= 3 (or direct reflection positivity for T_N < 3). Every principal box with T_N = floor(Ns) >= 3 satisfies this. At T_N = 1,2 we do not claim the quote.

## 3. Theorem 1: exact cubic principal-box reduction and sharp certificates (`PROVED`, finite N, actual Wilson)

**Theorem 1.1.** For every finite N, every beta, every cubic box side 2Ns and T_N >= 3:
(i) the exact criterion (B0) is z_N + (1+delta)(3d_1+3d_2+d_3)/8 <= delta, equivalently (1+z_N) 8/(8-3d_1-3d_2-d_3) <= 1+delta;
(ii) the feasible region of (z_N,d_1,d_2,d_3) is z_N >= 0, P_i(d) >= 0 (i = 1,2,3), P_1+P_2+P_3 <= 1, plus 0 <= d_i < 1 for actual Wilson;
(iii) under (B0) the sharp marginal floors are d_1,d_3 <= 2(delta-z_N)/(1+delta) and d_2 <= 4(delta-z_N)/(3(1+delta)), all attained in the strictly positive cubic class (at z = 0 by pure orbits: pure weight-1 gives r = (r_1c,r_c,r_min), pure weight-2 gives (r_c,r_c,1), pure singlet gives (r_min,1,r_min));
(iv) if z_N <= A <= delta then each of the sharp sufficient cubic LP thresholds r_1 >= r_1c(A) = 1 - (delta-A)/((3/2)(1+delta)) [one axial class], any pair gives K = 1 (threshold r_13(A)), the pair {2,3} gives K = 5/4 (threshold r_23(A)), and all three classes give K = 7/8 (threshold r_all(A)); each is exact at X = c in the strictly positive cubic class when paired with the appropriate flux kernel at p_flux = (delta-A)/(1+delta) tensored with the neutral block (1,A);
(v) decision certificate: given rational intervals for (z_N,d_1,d_2,d_3) and the exact linear inequality, (B0) is decidable in rational arithmetic with no numerical slack; if both endpoints of the interval evaluation straddle zero, the data are undecidable from the intervals alone.

*Proof.* (i) is the Walsh identity of Section 1 with D = (3d_1+3d_2+d_3); (ii) is the exact inverse dictionary; (iii) maximizes each d_i over the scaled cubic simplex with total flux P = (delta-z)/(1+delta): the coefficient vectors of d_1 = (2/3,4/3,2), d_2 = (4/3,4/3,0), d_3 = (2,0,2) have maxima 2, 4/3, 2 over vertices P_i = P; (iv) is LP duality (exact simplex certificates in `checks.py`) plus the explicit boundary kernels; (v) is immediate from the rational coefficients. Square.

**Convergence equivalence (`PROVED` conditional).** At a fixed principal box s, sector-resolved convergence (P_sec): Z_{e,N} -> Z_e(s) (with no escaping trace) is equivalent to convergence of X_N, all seven r_{k,N}, and z_N, with the explicit Walsh inverse bound |Delta p_e| <= (1/8) sum_k |Delta r_k|. The forward direction is immediate; the converse follows from p_e = 8^{-1} sum_k chi_e(k) r_k and Z_{e,N} = p_e Z_N. Under (P_sec) the same identities and sharp polytope hold in the limit with z(s) = Z_0(s) - 1.

## 4. Theorem 2: same-full-spectrum non-identifiability at the boundary (`COUNTEREXAMPLE` in the strictly positive center-graded cubic class)

The following sharpens the earlier (P) versus (P_sec) oscillation example from X = log 2 (outside the target regime) to the exact boundary X = c, z = 0, and adds a neutral-trace exchange pair.

### 4.1 Orbit-swap pair with positive-semigroup roots for every T

Let 0 < a, b, c_3 and 3a + 3b + c_3 = delta. Define the 8x8 cubic kernel K(alpha,beta,gamma) by row k(z) = (1/8) sum_e lambda_e chi_e(z), with lambda_0 = 1, lambda_e = alpha on the three weight-1 characters, beta on the three weight-2 characters, and gamma on the weight-3 character. Equivalently its entries at x of weights 0,1,2,3 are
(1+3a+3b+c_3)/8, (1+a-b-c_3)/8, (1-a-b+c_3)/8, (1-3a+3b-c_3)/8.
Set K_A = K(a,b,c_3), K_B = K(b,a,c_3), and choose c_3 = delta/20, a = 11(delta-c_3)/63, b = 10(delta-c_3)/63 (so 3a+3b+c_3 = delta). Then:
- K_A and K_B are symmetric, row-stochastic, strictly positive (entries > 0.12), simple Perron eigenvalue 1, cubic invariant.
- Both have the identical full eigenvalue multiset {1, a (x3), b (x3), c_3}; hence Tr K_A^T = Tr K_B^T = 1 + 3a^T + 3b^T + c_3^T for every integer T >= 1. `checks.py` verifies this by matrix powers for T = 1..6 in exact arithmetic.
- Both have X = log(1+delta) = c exactly, z = 0 exactly, and satisfy the cubic polytope and all sharp necessary bounds.
- Their twist triples differ. Numerically at the actual delta,
  r_A = (0.999873674625128, 0.999845387041185, 0.999866312103280),
  r_B = (0.999869993364204, 0.999845387041185, 0.999877355886053),
  with r_2 identical and |Delta r_1| = 3.681e-6, |Delta r_3| = 1.104e-5.
- Positive-semigroup roots for every time depth T: for every T >= 1, a^{1/T} K_A-root and b^{1/T} K_B-root are again strictly positive cubic kernels. Indeed, with alpha = a^{1/T}, beta = b^{1/T}, gamma = c_3^{1/T}, the four entries are positive if 3|alpha-beta| < 1-gamma, |alpha-beta| < 1-gamma and 1-alpha-beta+gamma > 0. Let D = |log(a/b)| = log(11/10) < 0.1 and C = log(1/c_3) > log(160000) > 11. Since |alpha-beta| <= D/T and 1-gamma >= C/(T+C), the first two inequalities follow from D < C/3 and T(C-3D) > 3DC, which holds for all T >= 1; the third follows from (1-alpha)+(1-beta) >= 1-a-b > 0 because 1-gamma <= 1. `checks.py` confirms the sample values and the elementary log bounds.
- Elastic single-time maximum: releasing the positive-root condition, the pure weight-1/weight-2 swap at c_3 = 0 gives identical spectrum {1, delta/3 (x3), 0...}, X = c, z = 0, r_A = (r_1c,r_c,r_min) and r_B = (r_c,r_c,1), with |Delta r_1| = 2P/3 = 2delta/[3(1+delta)] = 8.137524e-5 and |Delta r_3| = 2P = 2.441257e-4.

### 4.2 Neutral-trace exchange pair on 16 states

Use the 16-dimensional construction R = J/16 + E of Section 2 with Fourier blocks M_0 = P_0 + A_0 and M_e = A_e (e != 0). Take c_f = delta/4, a = 3delta/20, b = delta/10, so 3a + 3b + c_f = delta. Define:
- R_A: A_0 = 0; A_e = a P_1 on weight-1 characters, b P_1 on weight-2 characters, c_f P_1 on the weight-3 character.
- R_B: A_0 = c_f P_1; A_e = a P_1 on weight-1, b P_1 on weight-2, 0 on weight-3.
Then R_A and R_B are symmetric, row-stochastic, strictly positive (entries >= 1/16 - delta/16 > 0), cubic invariant, and have the identical full spectrum {1, c_f, a (x3), b (x3), 0 (x8)}. Both have Tr R = 1 + delta, hence X = c; Tr R_A^T = Tr R_B^T for all T. Yet z_A = 0 while z_B = c_f = delta/4 > 0, and their twist triples differ (r_1, r_3 change). Thus even full-spectrum knowledge at the boundary X = c does not determine z_N or r_{k,N}. (These 16-state kernels are single-time positive matrices; no positive-semigroup-root claim is made for this pair.)

### 4.3 Consequences for C04-L1

1. Even the strongest untwisted spectral convergence, namely convergence of Tr R^{T} for all integer T (equivalently of the full untwisted spectrum) plus the uniform boundary bound X_N <= c, cubic symmetry, simple Perron 1, strict positivity and positive-semigroup roots for all T, does not imply convergence of r_{k,N} or z_N. Alternating the K_A/K_B roots along N with time depth T_N gives a sequence with full-spectrum convergence and X_N = c for every N, yet r_{1,N} and r_{3,N} alternate between two distinct limits.
2. Consequently (P), even strengthened to full untwisted-spectrum convergence, is strictly weaker than sector-resolved (P_sec); C04-L1 limit values require (P_sec) (or an equivalent sector-resolved input). No finite-N algebraic, positivity, Perron, cubic-symmetry, full-spectrum or positive-semigroup argument can determine r_{k,N} or z_N beyond the exact polytope of Theorem 1.1.
3. The sharpness kernel construction of Theorem 1.1(iv) is unaffected: there the flux kernel is normalized at p_flux = (delta-A)/(1+delta), so tensoring with the neutral block (1,A) gives total trace (1+A)(1+delta)/(1+A) = 1+delta. Only the fixed-z orbit trace proof (Erratum E1) used the wrong normalization.

## 5. The precise failing lemma for actual 4D SU(2) Wilson

**Failing lemma D_L1 (principal-box dynamical input).** There exist a fixed s > 0, constants 0 <= A < delta and epsilon <= (delta-A)/(K_S(1+delta)) for a spanning set S (on the cubic principal box S = {axial class} suffices with K = 3/2), and N_0 such that for all N >= N_0:
  (Z) z_N(s) <= A (neutral trace bound), and
  (R) d_{k,N}(s) <= epsilon for all k in S (twist ratio bound).

**Equivalence (`PROVED`).** For the cubic principal box, D_L1 implies X_N(s) <= c for all large N, together with the sharp quantitative C04-L1 bounds on z_N and r_{k,N}; conversely, any quantitative C04-L1 package giving X_N(s) <= c with strict margin yields D_L1 with the explicit constants above by solving the linear inequality z_N + (1+delta)(3d_1+3d_2+d_3)/8 <= delta and using the sharp LP thresholds (e.g. A <= delta and d_1 <= (delta-A)/((3/2)(1+delta))).

**Why the lemma is open.** (Z) and (R) are statements about actual 4D SU(2) Wilson transfer data along beta_N -> infinity at a fixed physical box. None of the currently proved inputs supplies them:
- finite-N Walsh/LP/cubic algebra and reflection positivity alone cannot (Theorem 2 and the sharp kernels);
- full untwisted spectrum convergence cannot (Theorem 2, pair 4.1 and 4.2);
- positive-semigroup and all-T trace positivity cannot (Theorem 2, pair 4.1 roots for every T);
- the fixed-lattice-box weak-coupling theorem (X >= 0.659 > c, twist ratios -> 0 in the rotor regime) concerns a different limit (T fixed, beta -> infinity) and is not uniform at fixed physical box;
- strong-coupling/polymer expansions live at small bare beta, not along beta_N -> infinity.
A proof of D_L1 at one fixed s is equivalent to the principal-box trace target (B0) in the cubic sector, so it cannot be obtained by bookkeeping; it requires a genuine weak-coupling/RG or continuum dynamical estimate.

## 6. Reproducibility and labels

Run from this directory: `python3 checks.py > checks.log 2>&1` (pure Python 3 stdlib, deterministic, no file reads). Output: `SUMMARY PASS=66 FAIL=0`, exit code 0. Sections S0-S10 cover constants and exact delta bracket, Walsh/cubic/prism dictionaries, all-127 LP classification, cubic and prism orbit LP tables, threshold sharpness kernels, the fixed-z erratum and corrected 16-state kernel, the orbit-swap positive-semigroup pair, the 16-state z-exchange pair, Decimal values, Walsh Lipschitz stability, and the cubic simplex vertices.

**Labels.** `PROVED`: exact finite-N Walsh identities and iff criterion, cubic reduction, polytope/facets, sharp marginal and sufficient thresholds with explicit kernels, corrected 16-state orbit-trace sharpness construction, convergence equivalence under (P_sec), and the logical equivalence of the quantitative C04-L1 target with D_L1. `COUNTEREXAMPLE` (strictly positive center-graded cubic transfer kernels only, not actual 4D Wilson): same-full-spectrum pairs at X = c in Sections 4.1 and 4.2 and the elastic maximum. `NUMERICAL`: 80-digit decimal thresholds and witness values. `OPEN`: actual 4D SU(2) Wilson z_N(s), r_{k,N}(s), sector-resolved (P_sec), (B0) along beta_N -> infinity; no actual-Wilson counterexample is claimed.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
