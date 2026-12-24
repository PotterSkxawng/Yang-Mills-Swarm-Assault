# Partial-twist identifiability, neutral-spectral collapse, and sharp ambiguity witnesses for flux/twist traces

## Integrator card

- **Ledger item moved:** L4, twisted-ratio constraints with neutral trace / bound / neutral spectral input; partial-twist blindness and sharp witnesses.
- **Claims and labels:**
  - **Theorem A (`PROVED`, finite-N centre-graded algebra; exact rational certificates):** complete partial-twist identifiability and order-certification theorem for all 127 nonempty subsets S of Z_2^3\\{0}. Determined functionals are exactly those whose Walsh support lies in S u {0}; the observation kernel is span{chi_e : e not in S u {0}} of dimension 7-|S|; p_a - p_b is determined by r_S if and only if the affine hyperplane H_{a+b} = {k : (a+b).k = 1} is contained in S. Sharp reversal witness pairs are constructed for every uncertified (S,pair), with strictly positive probabilities, strictly positive measured twists, identical measured twists, and opposite orderings. A positive-twist obstruction and an erratum to a prior parenthetical kernel claim at |S|=6 are proved.
  - **Theorem B (`PROVED`, finite-N algebra; `PROVED-CONDITIONAL` continuum under sector-resolved convergence):** neutral-spectral collapse lemma. Twisted ratios and the one-box trace depend on the neutral sector only through z = Z_0 - 1. For any neutral spectral datum I (full spectrum, gap with rank, truncated tail) that implies z <= A(I), all compatible data satisfy X <= c if and only if B_S(d) <= (delta - A(I))/(1 + delta), where B_S(d) is the exact flux maximum at fixed measured deficits d. No finer neutral spectral shape can improve this at fixed z. Sharp neutral gap/rank corollary A_eff = (D_0 - 1) rho^T. Minimal missing dynamical inputs for actual Wilson are named.
  - **Theorem C (`PROVED` exact rational computation; `COUNTEREXAMPLE` in the stated positive-sector/kernel class, never actual 4D SU(2) Wilson):** exact order/flux ambiguity diameter for all six spanning subset orbits, exact dual-vertex counts for the twist-budget polyhedra (1, 4, 5, 13, 31, 64 for basis, line-4, cap-4, 5-set, 6-set, all-7), and sharp non-box boundary witnesses showing the axis-aligned uniform-deficit thresholds are sufficient but not necessary.
- **Scope:** finite-N exact Walsh algebra on K = Z_2^3 and positive centre-graded convolution kernels / nonnegative sector probability vectors. This is not an actual 4D SU(2) Wilson continuum theorem. Actual Wilson values z_N(s), r_{k,N}(s), X_N(s), sector-resolved convergence, and any mass-gap or constructive claim remain `OPEN`.
- **Exact constants:** c = 1/8192 = 1.220703125e-4; delta = e^c - 1 = 1.220777633837710765...e-4; L = log(1/delta) = 9.010852311502157306...; P = delta/(1+delta) = 1.220628622225587...e-4; r_min = 0.999755874275555...; r_1c = 0.999918624758518...; r_23 = 0.999902349710222...; r_13 = 0.999877937137777...; r_all = 0.999860499586031...; r_c = 0.999837249517037....
- **Files:** primary public report is this file. Companion reproducibility artifacts (deterministic pure Python 3 stdlib check script, 43 PASS / 0 FAIL, and JSON witness catalogue) are delivered to the integrator.
- **One-line public summary:** Complete exact identifiability, neutral-spectral reduction, ambiguity-diameter and sharp witness theory for flux/twist sector traces on Z_2^3, with rational certificates and explicit scope separation from actual Wilson dynamics.
- **Opening exploited:** prior exact finite-volume flux/twist Walsh dictionary, sharp subset LP thresholds, shape-resolved bounds, and time-depth root-positivity audit; this report converts their partial-twist blindness remarks into an exact identifiability and order-certification theorem, reduces all neutral spectral inputs to the scalar z-bound, and supplies sharp ambiguity and non-box witnesses.
- **Checks:** 43/43 PASS, exact `fractions.Fraction` arithmetic for all algebraic/LP/witness claims and 80-digit `Decimal` for inherited constants.

---

## 0. Setup and inherited identities

Let K = Z_2^3 = {0,1,2,3,4,5,6,7}, with bitwise inner product a.k = sum_j a_j k_j mod 2 and characters chi_a(k) = (-1)^(a.k). For finite-N SU(2) Wilson on a rectangular spatial 3-torus with centre-twist unitaries C_k and electric-centre-flux projections Pi_e, let

\[
Z_e = \operatorname{Tr}(\Pi_e R^T) \ge 0,\quad Z = \sum_{e\in K} Z_e,\quad p_e = Z_e/Z,\quad z = Z_0 - 1,
\]

\[
r_k = \operatorname{Tr}(C_k R^T)/Z = \sum_{e\in K}\chi_e(k)p_e,\quad d_k = 1-r_k = 2\sum_{e:k.e=1} p_e.
\]

Here `R` is the positive normalised transfer operator and `T` the time depth. The following finite-N identities are exact (re-verified in exact rational arithmetic on 60 random spectra):

\[
p_e = \frac18\sum_{k\in K}\chi_e(k) r_k,\quad r_0=1,\quad p_0-p_e=\frac14\sum_{k\in H_e} r_k,
\tag{0.1}
\]

\[
\sum_{k\ne0} d_k = 8(1-p_0),\quad X:=\log Z = \log(1+z)+\log(1+q),\quad q=\frac{\varphi}{1+z},\quad \varphi=\sum_{e\ne0}Z_e,
\tag{0.2}
\]

\[
X\le c \iff z+\varphi\le \delta \iff p_{\mathrm{flux}}:=\varphi/Z \le \frac{\delta-z}{1+\delta}.
\tag{0.3}
\]

For every nonzero f, define the 4-element affine hyperplane

\[
H_f := \{k\in K : f.k = 1\}.
\]

Note f is not in H_f because f.f = 0. All four-element sets H_f (f = 1..7) are exactly the non-linear affine hyperplanes of F_2^3.

---

## 1. Theorem A: exact partial-twist identifiability and order certification

### 1.1 Determined functionals and kernel basis (`PROVED`)

Fix a nonempty subset S of K\\{0}; measured data are (r_k)_{k in S} together with the automatic identity r_0 = 1. For a linear functional L(p) = sum_e c_e p_e, write its Walsh coefficients

\[
\hat c(k) = \frac18\sum_{e\in K} c_e\chi_e(k),\qquad L(p)=\sum_{k\in K}\hat c(k) r_k.
\]

**Theorem A.1.** L is uniquely determined by (r_k)_{k in S} if and only if supp(\hat c) is contained in S u {0}. Equivalently, the coefficient vector c lies in span{chi_0, chi_k : k in S}, where chi_0 is the constant vector 1.

*Proof.* The eight Walsh characters chi_k(e) = (-1)^(k.e), k in K, form an orthogonal basis of R^8 (row orthogonality of the Hadamard matrix). The known linear functionals on p are r_0 = 1 (character chi_0) and r_k (character chi_k) for k in S. Since characters are linearly independent, the span of the known functionals is exactly the set of vectors with zero Walsh coefficient at every k not in S u {0}. ∎

Equivalently, the kernel of the observation map p -> (r_k)_{k in S} restricted to sum-zero perturbations is

\[
\ker = \operatorname{span}\{\chi_e : e\in K\setminus(\{0\}\cup S)\},\qquad \dim\ker = 7-|S|.
\tag{1.1}
\]

Here chi_e denotes the vector (chi_e(x))_{x in K} over probability indices x. Exact rank certificates over Q verify both the dimension formula and the basis for all 127 subsets.

**Corollaries.**
1. Sector weight p_e is determined by r_S iff e in S u {0}.
2. Total flux p_flux = 1 - p_0 has full nonzero Walsh support and is determined by r_S iff S = K\\{0} (all seven twists).
3. For any a != b in K, put f = a + b (XOR). Since chi_a(k) - chi_b(k) is nonzero exactly on H_f,

\[
p_a - p_b = \frac14\sum_{k\in H_{a+b}}\chi_a(k)\,r_k = -\frac14\sum_{k\in H_{a+b}}\chi_b(k)\,r_k.
\tag{1.2}
\]

Hence p_a - p_b is determined by r_S if and only if H_{a+b} is contained in S. In particular the flux-vacuum comparison p_0 - p_e is determined by r_S iff H_e is contained in S.

The exact row-span test was run for all 127 subsets and all 7 hyperplanes H_f (equivalently all 3556 unordered-pair cases), and the coefficient support identity was verified for all 28 pairs per subset. Across the 127 x 7 pairs (S,e), exactly 56 satisfy H_e contained in S (7 with S = all seven, 49 proper S).

### 1.2 Sharp reversal witnesses (`PROVED`; `COUNTEREXAMPLE` in the nonnegative probability class)

Let S be a proper subset of K\\{0}. For every pair a != b with H_{a+b} not contained in S, choose k* in H_{a+b}\\S. Put rho = 1/64, t = 1/16 and define, for x in K,

\[
p^0_x = \frac18\Bigl(1+\rho\sum_{k\in S}\chi_k(x)\Bigr),\qquad
\eta_x = \chi_{k^*}(x),\qquad
p^\pm = p^0 \pm t\,\eta.
\tag{1.3}
\]

**Theorem A.2.** For every such (S,a,b) the vectors p^+ and p^- satisfy:
1. p^+, p^- are strictly positive probability vectors (entries at least 13/256 > 0; exact check in all cases);
2. r_k(p^+) = r_k(p^-) = rho > 0 for every k in S (identical measured twists);
3. (p^+_a - p^+_b)(p^-_a - p^-_b) < 0 and both differences are nonzero.

*Proof.* By Walsh inversion p^0 has r_0 = 1, r_k = rho for k in S and r_k = 0 for k not in S u {0}; its entries satisfy p^0_x >= 1/8 - 6 rho/8 = 29/256 (for |S| <= 6), so p^0 +- t eta has entries at least 29/256 - 1/16 = 13/256 > 0 and sums to 1 since sum_x eta_x = 0. The perturbation eta = chi_{k*} has Walsh transform supported only at k*, with coefficient 8t in r_{k*}; because k* is not in S, all measured twists are unchanged. Finally p_a - p_b is a linear functional of r_{k*} with coefficient (1/4) chi_a(k*) (or -(1/4) chi_b(k*)), nonzero; adding +- t eta changes it by +- (t/4)(chi_a(k*) - chi_b(k*)) = +- t chi_a(k*) = +- 1/16, while the base value has absolute value at most |S| rho/4 <= 1/64 < 1/16. Therefore the two signs are opposite. ∎

Exact verification: all 3332 uncertified (S,pair) cases pass (certified 224 + reversible 3332 = 3556 = 127 x 28 unordered pairs).

### 1.3 Positive-twist and flux-vacuum refinements (`PROVED`)

1. **Flux-sector pairs with all seven twists positive.** For a,b in K\\{0} (flux sectors, not vacuum), every uncertified pair admits a pair with strictly positive probabilities and all seven twists strictly positive. Take eps = 1/100, base vector p^0_0 = 1 - 7 eps, p^0_x = eps (x != 0), so r_k(p^0) = 1 - 8 eps = 23/25 for all k != 0. With k* in H_{a+b}\\S and p^+- = p^0 +- (1/200) chi_{k*}, entries are at least eps - 1/200 = 1/200 > 0; all twists stay positive because r_{k*}(p^+-) = 23/25 +- 1/25 in {22/25, 24/25} and r_k = 23/25 for k in S; measured twists are identical and p_a - p_b has opposite signs +-1/100. Verified for all 2499 uncertified flux-sector pairs (168 certified + 2499 = 2667 = 127 x 21 pairs among seven nonzero sectors).

2. **Vacuum-versus-sector ordering with all twists positive.** By (0.1), p_0 - p_e = (1/4) sum_{k in H_e} r_k is a positive linear combination of the four twists in H_e. If all seven twists are strictly positive (reflection positivity of actual Wilson), p_0 > p_e holds for every e regardless of S. Thus vacuum-vs-sector reversal is impossible in the all-positive-twist class; partial-twist ambiguity there concerns only the value of p_0 - p_e, the total flux, and sector-sector orderings. In the nonnegative probability class the witness (1.3) reverses the vacuum-vs-sector order whenever H_e is not contained in S.

### 1.4 Erratum to a prior kernel parenthetical (`PROVED`)

A prior report remarked for proper spanning S that the kernel direction eta could be chosen with sum_{e != 0} eta_e = 0 because p_flux is not determined. This is backwards at |S| = 6. If S = K\\{0}\\{e}, the kernel is one-dimensional, spanned by chi_e; and sum_{x != 0} chi_e(x) = -chi_e(0) = -1 != 0. Thus at |S| = 6 there is no nonzero kernel direction preserving p_flux; p_flux is undetermined exactly because its variation along the unique kernel direction is nonzero. For |S| <= 5, sum-zero kernel directions exist. The ambiguity conclusion is unchanged; only the parenthetical is corrected.

---

## 2. Theorem B: neutral-spectral collapse lemma

### 2.1 Neutral input enters only through z (`PROVED`)

Let a finite-N centre-graded datum consist of neutral sector trace Z_0 = 1 + z (with Perron vacuum eigenvalue normalised to 1) and flux sector traces Z_e >= 0 (e != 0). A neutral spectral datum I is any information about the neutral eigenvalues / weights lambda_j^T whose sum is z.

**Theorem B.1 (neutral-spectral collapse).** For fixed flux-to-neutral weight q = phi/(1+z) and fixed relative flux distribution p_e (e != 0) = Z_e/(1+z+phi), the twisted ratios r_k and the trace X depend on the neutral spectrum only through z. In particular, two neutral spectra with the same z (for example {1, z}, {1, z/2, z/2}, and {1, z/3, z/3, z/3}) produce identical r_k and identical X for every common set of flux ratios.

*Proof.* Z_e = p_e(1+z+phi) with sum_{e != 0} p_e = phi/(1+z+phi); Z_0 = 1+z. Hence r_k = sum_e chi_e(k) Z_e/Z is a function of the normalised sector weights p_e alone, and X = log Z = log(1+z) + log(1+phi/(1+z)). The neutral eigenvalues enter only through their sum Z_0 = 1+z. ∎

If a neutral spectral datum instead fixes the exact neutral spectrum, then z is fixed and no additional parameter remains; if it only bounds the spectrum, it produces an upper bound z <= A(I). Thus the scalar bound A(I) is a sufficient statistic for any neutral spectral input.

### 2.2 Exact twist-budget criterion with z <= A (`PROVED`)

For measured deficits d = (d_k)_{k in S}, define the compatible flux-weight set and its maximum

\[
\mathcal{P}_S(d) = \Bigl\{p\in\mathbb{R}_{\ge0}^{K\setminus\{0\}} : 2\sum_{e:k.e=1} p_e = d_k\ \forall k\in S,\ \sum_{e\ne0} p_e\le 1\Bigr\},
\]

\[
B_S(d) := \max_{p\in\mathcal{P}_S(d)} \sum_{e\ne0} p_e.
\tag{2.1}
\]

(As a fraction of total probability the maximum flux probability is the same B_S(d), since p_0 = 1 - sum_{e != 0} p_e is free and unmeasured; the equality constraints involve only d.)

**Theorem B.2 (exact twist-budget criterion).** Let S be spanning (rank 3 over F_2), d be feasible, and A in [0, delta). Every compatible datum with measured deficits d and neutral trace z <= A satisfies X <= c if and only if

\[
B_S(d) \le \frac{\delta - A}{1+\delta}.
\tag{2.2}
\]

*Proof.* (Sufficiency.) For any compatible datum p_flux <= B_S(d) <= (delta-A)/(1+delta) and z <= A. By (0.3), X <= c is equivalent to (1+z)(1+q) <= 1+delta, where q = p_flux/(1-p_flux); equivalently (1+z)/(1-p_flux) <= 1+delta. The left side is increasing in z and in p_flux, so (1+z)/(1-p_flux) <= (1+A)/(1-(delta-A)/(1+delta)) = 1+delta. (Necessity/sharpness.) If B_S(d) > (delta-A)/(1+delta), choose p* in P_S(d) attaining B_S(d). Realise it with z = A and Z = (1+A)/(1-B_S(d)) > 1+delta (sector traces Z_0 = 1+A, Z_e = p*_e Z); this datum has the same measured twists and X > c. Near the boundary B_S(d) = P the realising group-circulant kernel has entries k(x) = (1/8)(1 + sum_{e != 0} (p*_e/p*_0) chi_e(x)) >= (1 - 7P)/8 > 0.124, so boundary and just-outside counterexamples live in the strictly positive convolution-kernel class. ∎

**Dual form.** By LP duality,

\[
B_S(d) = \min\Bigl\{\sum_{k\in S} y_k d_k : y_k\ge0,\quad 2\sum_{k\in S:k.e=1} y_k \ge 1\ \ \forall e\ne0\Bigr\}.
\tag{2.3}
\]

The nonnegativity of y is no loss: if y_k < 0, replacing y_k by 0 preserves all coverage inequalities (all incidence coefficients are 0 or +2) and cannot increase the nonnegative objective. This verifies the sign convention used in prior exact threshold statements. For non-spanning S there is e in S-perp with no incident k, so the dual is infeasible and B_S(d) = +infinity; no twist bound certifies flux.

**Relation to uniform thresholds.** Writing d_k <= eps for all k in S, max B_S(d) over the box is K_S eps, with K_S = min{sum y_k : y in Y_S} in {3/2, 5/4, 1, 7/8} for the nine GL(3,2) orbits (basis, line-containing 4-set, 4-cap, 5-set, 6-set, all-7; infinite on the three non-spanning orbits). Thus eps <= (delta-A)/(K_S(1+delta)) is the largest axis-aligned cube inside (2.2), but (2.2) is strictly larger than the cube for asymmetric deficits; see Theorem C.

### 2.3 Neutral spectral transfer corollary (`PROVED`)

Let the neutral block at time depth T have at most D_0 eigenvalues (counting the Perron eigenvalue 1), with every excited neutral eigenvalue bounded by rho in (0,1) (neutral per-step gap g = -log rho). Then

\[
z = \sum_{j=1}^{D_0-1}\lambda_j^T \le A_{\mathrm{eff}} := (D_0-1)\rho^T = (D_0-1)e^{-Tg},
\tag{2.4}
\]

attained with equality when all D_0-1 excited levels sit at rho. For any neutral spectral datum implying z <= A(I), the exact certifying threshold is (2.2) with A = A(I).

Consequences:
- A full neutral spectrum and a single upper bound A on z produce the same threshold unless the spectrum implies a smaller A. Finer spacing or multiplicity data cannot tighten the twisted-ratio threshold at fixed z.
- If the neutral sector rank D_0 is unbounded (as in an untruncated actual Wilson transfer operator), a gap alone gives no finite A_eff; one needs either a finite-rank/truncation bound D_0 or a direct bound z_N <= A.

### 2.4 Minimal missing dynamical input for actual Wilson (`OPEN`)

For actual 4D SU(2) Wilson at a principal box, the exact algebra reduces certification of X_N(s) <= c to three named dynamical inputs:
1. a neutral trace bound z_N(s) <= A < delta at the tuned box (or an equivalent finite-rank truncation plus neutral gap bound (2.4));
2. twist deficits d_{k,N}(s) measured on a spanning subset S, or the equivalent sector-resolved flux data, with B_S(d_N) <= (delta-A)/(1+delta);
3. sector-resolved convergence (P_sec) for continuum transfer of finite-N statements.

No finer neutral spectral information is an independent missing lemma. Proving (1) or (2) for actual Wilson along the principal trajectory remains open.

---

## 3. Theorem C: exact ambiguity diameters and sharp non-box witnesses

### 3.1 Exact dual vertices and certificates (`PROVED` exact rational enumeration)

For each of the six spanning GL(3,2) orbits of S, exact vertex enumeration of Y_S = {y >= 0 : 2 sum_{k in S: k.e=1} y_k >= 1 for e=1..7} gives:

| representative S | rank-3 orbit size | K_S | number of dual vertices |
|---|---:|---:|---:|
| basis {1,2,4} | 28 | 3/2 | 1 |
| line-containing 4-set {1,2,3,4} | 28 | 5/4 | 4 |
| 4-cap {1,2,4,7} | 7 | 1 | 5 |
| 5-set {1,2,3,4,5} | 21 | 1 | 13 |
| 6-set {1,2,3,4,5,6} | 7 | 1 | 31 |
| all seven {1,2,3,4,5,6,7} | 1 | 7/8 | 64 |

The three remaining GL(3,2) orbits (rank 1 size 7, rank 2 size 21, Fano line size 7) are non-spanning and have B_S = +infinity. The minimum of sum y over vertices reproduces K_S exactly in all six spanning orbits. For random rational feasible d, min_y y.d equals the maximum p_flux over basic feasible solutions exactly for all six orbits. Orbit sizes (7, 21, 7, 28, 28, 7, 21, 7, 1) sum to 127. The complete vertex lists are in the JSON witness catalogue.

### 3.2 Exact ambiguity diameter at equal measured deficits (`PROVED` rational BFS)

Normalise P := (delta-A)/(1+delta) = 1 for displayed numbers (actual p_flux values are multiplied by P). Set equal measured deficits d_k = t/K_S for k in S. Exact minimum and maximum of compatible p_flux over all p in P_S(d):

| orbit | t | measured d_k | compatible p_flux range | width |
|---|---:|---:|---|---:|
| basis {1,2,4} | 1/2 | 1/3 | [1/6, 1/2] | 1/3 |
| basis {1,2,4} | 1 | 2/3 | [1/3, 1] | 2/3 |
| line-4 {1,2,3,4} | 1/2 | 2/5 | [3/10, 1/2] | 1/5 |
| line-4 {1,2,3,4} | 1 | 4/5 | [3/5, 1] | 2/5 |
| cap-4 {1,2,4,7} | 1/2 | 1/2 | [1/4, 1/2] | 1/4 |
| cap-4 {1,2,4,7} | 1 | 1 | [1/2, 1] | 1/2 |
| 5-set {1,2,3,4,5} | 1/2 | 1/2 | [3/8, 1/2] | 1/8 |
| 5-set {1,2,3,4,5} | 1 | 1 | [3/4, 1] | 1/4 |
| 6-set {1,2,3,4,5,6} | 1/2 | 1/2 | [3/8, 1/2] | 1/8 |
| 6-set {1,2,3,4,5,6} | 1 | 1 | [3/4, 1] | 1/4 |
| all seven {1..7} | 1/2 | 4/7 | [1/2, 1/2] | 0 |
| all seven {1..7} | 1 | 8/7 | [1, 1] | 0 |

At the box boundary t = 1, every proper spanning orbit has a strictly positive ambiguity width; only all seven twists determine p_flux (width 0). At t = 1/2 (interior to the box), bandwidths are still nonzero for all proper spanning orbits. These are exact statements about the nonnegative probability class; they say that partial twist measurements at the box boundary certify X <= c for every compatible datum but leave p_flux, and hence X, ambiguous between the listed endpoints.

### 3.3 Sharp non-box boundary witnesses (`PROVED`; `COUNTEREXAMPLE` to necessity of the uniform box)

For every spanning orbit, a pure flux sector e = 1 produces raw deficits d_k = 2 if k.1 = 1 else 0, with B_S(raw) = 1. Rescaling by P gives a measured vector d with B_S(d) = P, so (2.2) certifies X <= c at z <= A, while some component exceeds the uniform box threshold P/K_S:

| orbit | normalised d with B_S(d)=1 | max d_k = 2 | box 1/K_S |
|---|---|---:|---:|
| basis {1,2,4} | (2, 0, 0) | 2 | 2/3 |
| line-4 {1,2,3,4} | (2, 0, 2, 0) | 2 | 4/5 |
| cap-4 {1,2,4,7} | (2, 0, 0, 2) | 2 | 1 |
| 5-set {1,2,3,4,5} | (2, 0, 2, 0, 2) | 2 | 1 |
| 6-set {1,2,3,4,5,6} | (2, 0, 2, 0, 2, 0) | 2 | 1 |
| all seven {1..7} | (2, 0, 2, 0, 2, 0, 2) | 2 | 8/7 |

Each rescaled vector is realised at the boundary p_flux = P by the strictly positive probability vector p_0 = 1-P, p_1 = P, p_e = 0 (e not in {0,1}), and by the strictly positive convolution kernel with eigenvalues lambda_0 = 1, lambda_1 = P/(1-P), others 0, whose entries are at least (1-7P)/8 > 0.124. Thus the axis-aligned uniform-deficit thresholds are strictly sufficient but not necessary, even in the strictly positive kernel class.

---

## 4. Labels, reproducibility, and consumer bridge

**Labels.**
- `PROVED`: finite-N exact Walsh dictionary and identities (0.1)-(0.3); Theorem A.1 identifiability, kernel basis, hyperplane criterion (1.2); Theorem A.2 reversal witness construction (1.3); positive-twist flux-sector reversal and vacuum-vs-sector obstruction; |S| = 6 erratum; Theorem B.1 neutral-spectral collapse; Theorem B.2 exact twist-budget criterion and dual form; neutral gap/rank corollary (2.4); Theorem C exact dual-vertex catalogue, ambiguity table, and non-box boundary witnesses.
- `PROVED-CONDITIONAL`: continuum transfer under sector-resolved convergence (P_sec) and a bound z(s) <= A.
- `COUNTEREXAMPLE`: explicit probability vectors and positive group-circulant kernels in the nonnegative/positive-sector centre-graded class; none is an actual 4D SU(2) Wilson transfer matrix or counterexample.
- `OPEN`: actual 4D SU(2) Wilson principal-box values z_N(s), r_{k,N}(s), X_N(s), neutral spectral data including z_N <= A, twist bounds on a spanning set, (P_sec), mass gap, and constructive existence.

**Reproducibility.** The companion deterministic stdlib check script runs with no file reads and logs 43 PASS / 0 FAIL. Sections: inherited constants (80-digit Decimal); Walsh inversion and support identities; exact row-rank kernel basis and hyperplane criterion on all 127 subsets; reversal witnesses on all 3332 uncertified pair-subsets; positive-twist flux-sector reversal on all 2499 uncertified cases; |S| = 6 erratum; GL(3,2) orbit partition and dual-vertex enumeration for the six spanning orbits; primal-dual random consistency; non-box witnesses; ambiguity ranges; neutral-spectral collapse and gap/rank bound; positive kernel realizability.

**Consumer bridge.** For downstream sector-budget users:
1. To certify X <= c from partial twisted ratios and a neutral trace bound z <= A, use the exact criterion B_S(d) <= (delta-A)/(1+delta), not the axis-aligned uniform box unless only equal per-twist bounds are available. The uniform box constants are eps_S(A) = (delta-A)/(K_S(1+delta)) with K_S from the table; the exact dual-vertex criterion is strictly sharper for asymmetric data.
2. To decide a sector ordering p_a > p_b from partial twist data in the nonnegative class, check H_{a+b} contained in S; for flux-vacuum ordering p_0 > p_e check H_e contained in S. If the twist set does not contain H_{a+b}, the ordering is reversible with identical measured twists and identical strictly positive values on S, except vacuum-vs-flux in the all-positive-twist actual Wilson class where positivity forces p_0 > p_e independently.
3. Any neutral spectral input enters only via the implied scalar bound A(I); use A_eff = (D_0 - 1) rho^T when only a neutral gap and finite rank D_0 are known. For untruncated actual Wilson, the irreducible missing dynamical lemma is a direct principal-box bound z_N(s) <= A plus twist deficits on a spanning set (and (P_sec) for the continuum). No neutral spectral shape hypothesis substitutes for z_N <= A.

---

*End of report.*

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
