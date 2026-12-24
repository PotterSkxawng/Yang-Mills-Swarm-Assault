# Multi-defect twist frontier: the complete fractional Fano cover catalogue, sharp witnesses, and shape-saturated slices

## Integrator card

- **Ledger item moved:** L4 (twisted-ratio constraints with neutral trace, bound or neutral spectral input; partial-twist blindness and sharp witnesses), primary; L3 (shape-resolved LP thresholds: cubic S3, rectangular S2, generic), supporting. Ledger items L1, L2, L5, L6, L7, L8 remain OPEN on actual 4D SU(2) Wilson dynamics.
- **Claim 1 (`PROVED`, finite-N exact algebra; exact rational primal-dual certificates).** Fix the centre flux group K = F_2^3 = {0,1,...,7} and twist defects d_k = 1 - r_k = 2 sum_{e: k.e=1} p_e. For any nonempty twist set S and any defect bounds eps_k >= 0 (k in S), the sharp flux budget is
  `p_flux <= tau_S(eps) := min { sum_k w_k eps_k : w_k >= 0 supported on S, sum_{k in S: e.k=1} w_k >= 1/2 for all e != 0 }`,
  and this bound is exact (attained by a nonnegative sector vector) whenever S spans K; for non-spanning S the dual set is empty and the flux probability is unbounded. Equivalently, for z <= A <= delta = e^(1/8192) - 1, X = log Z <= c = 1/8192 holds for every positive finite-N Wilson box with d_k <= eps_k (k in S) whenever `tau_S(eps) <= (delta - A)/(1 + delta)`; if `tau_S(eps) > (delta - A)/(1 + delta)` there is a strictly positive symmetric group-circulant kernel tensored with a neutral block having z = A, d_k <= eps_k (k in S), and X > c. The threshold is necessary and sufficient in the positive centre-graded transfer class.
- **Claim 2 (`PROVED`, exact enumeration).** The dual polytope W_all = {w >= 0 on all 7 twists : sum_{k: e.k=1} w_k >= 1/2 for all e != 0} has exactly 64 vertices in 4 GL(3,2) orbits: (i) 1 uniform vertex w = (1/8,...,1/8), sum 7/8 (the Walsh identity); (ii) 7 four-cap vertices (1/4 on a 4-cap), sum 1; (iii) 28 line-plus-point vertices (1/4 on a Fano line, 1/2 on the remaining point), sum 5/4; (iv) 28 basis vertices (1/2 on three independent twists), sum 3/2. Every tau_S equals the minimum of w.eps over the catalogue vertices supported in S. The uniform-defect slice reproduces the complete 127-subset / 9-orbit table K_S in {3/2, 5/4, 1, 1, 1, 7/8} (unbounded for the 35 non-spanning subsets), including the cubic S3 (5 symmetric cover vertices) and rectangular S2 (14 symmetric cover vertices) orbit tables.
- **Claim 3 (`PROVED` finite-N algebra with exact rational checks; witness evaluation also certified at the true constants to 60+ digits).** Every catalogue vertex is tight: for the 6 spanning subset orbits and 3 defect patterns each (18 primal-dual tests, plus 36 in an independent adversarial audit) exact primal maximum equals exact dual minimum; boundary kernels have strictly positive entries (>= 0.12499 for the true delta), z = A, X = c exactly, tight defects, and a rational scale-up by 1001/1000 gives X > c while preserving d_k <= eps_k. Non-uniform gain is real: if one twist bound is 1000 times looser than six others, the uniform all-7 threshold demands 7/8 * max eps while the multi-defect frontier uses the cap cover on tight twists, tau = 1e-5 versus 8.75e-3 (875 times sharper), certifying X <= c where the uniform rule fails.
- **Claim 4 (`NUMERICAL` seed audit, reduced model only).** The anisotropic free-rotor row reproduces the inherited printed values at T2=(2,2,1), beta=1 (theta_0^exc = 5.069480103, theta_001^exc = 4.928680709, r_111 = 0.0110996109, max r_k = 0.0112019091) and T1=(2,1,1), beta=1/2 and beta=1; the Walsh identity (1/8) sum d_k = p_flux holds to 70 digits, and the minimum over the 64 covers equals (1/8) sum d_k.
- **Scope:** finite-N centre-graded Walsh algebra and positive convolution kernels / sector weights only. No actual 4D SU(2) Wilson value, continuum theorem, gap, coupling threshold, or mass-gap claim is made. The free-rotor application is a reduced model.
- **Constants:** c = 1/8192 = 1.220703125e-4; delta = e^c - 1 = 1.220777633837710765...e-4; P = delta/(1+delta) = 1.220628622225587...e-4; r_min = (1-delta)/(1+delta) = 0.999755874275555...; r_13 = 1/(1+delta) = 0.999877937137777...; r_23 = (5+delta)/(5(1+delta)) = 0.999902349710222...; r_1c = (3+delta)/(3(1+delta)) = 0.999918624758518...; r_all = (7-delta)/(7(1+delta)) = 0.999860499586031...
- **Files:** `REPORT.md`, `CLAIM.md`, `multidefect.py`, `multidefect.log` (49 PASS / 0 FAIL, pure Python 3 stdlib, deterministic, reads no files).
- **One-line public summary:** The complete 64-vertex fractional Fano cover catalogue turns the uniform-defect twisted-ratio thresholds into an exact multi-defect sharp frontier, with sharp positive-kernel witnesses and shape-saturated cubic and rectangular slices.
- **Opening exploited -> result -> ledger change:** inherited shape-resolved Walsh dictionary, 127-subset LP K_S table, and sharp-threshold algebra -> replace the uniform-defect sufficient threshold by the exact piecewise-linear multi-defect frontier tau_S(eps), enumerate all 64 dual cover vertices, prove sharpness at every orbit and exact shape slices -> L4 finite-N algebra moves from "uniform-threshold sufficient, sharpness only at common defect" to "complete multi-defect sharp frontier with exact rational certificates, all-vertex catalogue, and witness kernels"; L3 shape-resolved slice refined to multi-defect class-mean form. Actual-Wilson layer stays OPEN.

---

## 1. Setting, dictionary, and the multi-defect theorem

Let K = F_2^3 with elements e,k in {0,...,7} written as bit vectors, dot product e.k mod 2, characters chi_e(k) = (-1)^(e.k). For finite-N SU(2) Wilson transfer data on any rectangular spatial 3-torus, any beta > 0 and any Euclidean time, let R be the positive normalized transfer operator with top eigenvalue 1, C_k the commuting centre-twist unitaries, Pi_e = (1/8) sum_k chi_e(k) C_k, Z_e = Tr(Pi_e R^T) >= 0, Z = sum_e Z_e, p_e = Z_e/Z, z = Z_0 - 1, phi = sum_{e != 0} Z_e, p_flux = phi/Z, and r_k = Tr(C_k R^T)/Z = sum_e chi_e(k) p_e. Then exactly

```
d_k := 1 - r_k = 2 sum_{e: k.e=1} p_e,   p_e = (1/8) sum_k chi_e(k) r_k,
p_flux = (1/8) sum_{k != 0} d_k,        X = log Z = log((1+z)/(1 - p_flux)).
```

The criterion X <= c = log(1+delta) is equivalent to z + phi <= delta and to p_flux <= (delta - z)/(1 + delta).

For a nonempty subset S of K \ {0} and bounds eps = (eps_k)_{k in S} >= 0 define the primal maximum and its dual:

```
tau_S^P(eps) = max { p_flux = sum_{e != 0} p_e : p_e >= 0, d_k <= eps_k for all k in S },
W_S = { w in R^S_{>= 0} : sum_{k in S: e.k=1} w_k >= 1/2 for every e != 0 },
tau_S(eps) = min { sum_{k in S} w_k eps_k : w in W_S }.
```

**Theorem 1 (multi-defect sharp twist frontier; `PROVED`, finite N).**
1. If S does not span K over F_2, then W_S is empty and tau_S^P(eps) = +infinity for every eps > 0: for any M there is a nonnegative sector vector with d_k = 0 for all k in S and p_flux = M (put mass on a nonzero e in S^perp). No twist bound on S controls flux.
2. If S spans K, then W_S is nonempty, tau_S^P(eps) = tau_S(eps) for every eps >= 0, and the minimum is attained at a vertex of W_S. The value is finite and positively homogeneous, concave, and piecewise linear in eps.
3. Let A in [0, delta). If z <= A and tau_S(eps) <= (delta - A)/(1 + delta), then X <= c. If tau_S(eps) > (delta - A)/(1 + delta), there is a strictly positive symmetric group-circulant kernel on K tensored with a neutral 2x2 block with z = A, d_k <= eps_k (k in S), and X > c. Thus the condition is sharp in the positive centre-graded class and, by the same construction restricted to G-invariant kernels, sharp on every G-symmetric class for G-invariant defect patterns.

**Proof.**
(1) Pick nonzero e with k.e = 0 for all k in S (exists iff S is contained in a proper subspace). Put p_e = M and all other p = 0 except p_0 = 1 - M for M < 1 (or rescale for larger M); then d_k = 0 on S while p_flux = M. In the dual, the constraint for that e reads 0 >= 1/2, impossible.
(2) The primal is a linear program in the 7 variables (p_e)_{e != 0} with nonnegativity and |S| inequalities d_k(p) <= eps_k. For spanning S it is bounded: choose a basis B = {a,b,c} subset S; for every e != 0 the number of k in B with k.e = 1 is the Hamming weight of e in basis coordinates, which lies in {1,2,3}, so 2 p_flux = 2 sum_e p_e <= sum_{k in B} d_k <= sum_{k in B} eps_k (this is the basis cover inequality of Section 2). The dual of this LP is exactly min { sum w_k eps_k : w >= 0 on S, 2 sum_{k in S: e.k=1} w_k >= 1 for all e } = tau_S(eps). Strong duality gives equality and vertex attainment because the feasible set has no lines.
(3) Sufficiency: for any w in W_S, p_flux <= sum_k w_k d_k <= sum_k w_k eps_k by summing the constraints d_k >= 2 sum_{e: e.k=1} p_e with weights w_k. With p_flux <= (delta - A)/(1 + delta) and z <= A, the algebra of the dictionary gives z + phi <= delta, hence X <= c. Sharpness: let p* be a primal optimizer for eps with p_flux = tau_S(eps). Set p_0 = 1 - p_flux and define kappa(g) = (1/(8 p_0)) (p_0 + sum_{e != 0} p_e chi_e(g)) for g in K, and the 8x8 symmetric group-circulant kernel K_{x,y} = kappa(x xor y). Its block eigenvalues are lambda_0 = 1 and lambda_e = p_e/p_0, its trace is 1/p_0, its twist ratios are Tr(T_k K)/Tr K = 1 - d_k(p*), and all entries are at least (1 - 2 p_flux)/(8 p_0) > 0 whenever p_flux < 1/2. Tensor K with the neutral 2x2 block N = (1/2)[[1+A, 1-A], [1-A, 1+A]] (eigenvalues 1 and A). The product has zero-flux trace 1 + A, hence z = A; twist ratios unchanged; and total trace (1+A)/p_0 = (1+A)/(1 - tau_S(eps)) > 1 + delta exactly when tau_S(eps) > 1 - (1+A)/(1+delta) = (delta - A)/(1 + delta). If some eps_k = 0, use a nearby positive eps' < eps with tau_S(eps') still above the boundary, or take M large in (1). Square.

**Remark (relation to inherited uniform theorem).** Setting eps_k = eps for all k in S gives tau_S(eps) = K_S eps with K_S = min { sum w : w in W_S }, recovering the known threshold eps <= (delta - A)/(K_S (1 + delta)) and its sharpness. Theorem 1 strictly generalizes it: the sharp region in eps-space is the polyhedron `{eps >= 0 : tau_S(eps) <= (delta - A)/(1 + delta)}`, with facets indexed by the cover vertices supported in S.

## 2. Complete fractional Fano cover catalogue and the K_S table

**Theorem 2 (`PROVED`, exact enumeration).** The vertices of W_all are exactly the following 64 vectors, grouped into 4 GL(3,2) orbits (GL(3,2) has 168 elements):

| cover type | orbit size | weights | sum (K) | count |
|---|---:|---|---:|---:|
| uniform all-7 | 1 | 1/8 on all 7 twists | 7/8 | 1 |
| 4-cap | 7 | 1/4 on a 4-set with no Fano line | 1 | 7 |
| line-plus-point | 28 | 1/4 on a Fano line, 1/2 on a point outside it | 5/4 | 28 |
| basis | 28 | 1/2 on three independent twists | 3/2 | 28 |

Total 1 + 7 + 28 + 28 = 64 vertices. Every subset S has
`tau_S(eps) = min { sum_k w_k eps_k : w in catalogue, supp(w) subset S }`,
with the minimum over the empty set read as +infinity. Consequently the following are all valid unconditional inequalities for every positive centre-graded datum on K (and the first is an identity):
```
p_flux = (1/8) sum_{k != 0} d_k;
p_flux <= (1/4) sum_{k in C} d_k                    for each of the 7 four-caps C;
p_flux <= (1/4) sum_{k in L} d_k + (1/2) d_j       for each Fano line L and j not in L (28);
p_flux <= (1/2) (d_a + d_b + d_c)                   for each of the 28 bases {a,b,c}.
```

**Proof (enumeration).** W_all is a 7-dimensional polyhedron defined by 14 linear inequalities (7 covering rows sum_{k: e.k=1} w_k >= 1/2 and 7 nonnegativity constraints). It is pointed (contained in the nonnegative orthant, no lines). Every vertex is the unique solution of 7 independent active constraints. Exhaustive exact rational enumeration over all C(14,7) = 3432 active sets (`multidefect.py`, exact Fraction alternates with a cached determinant/inverse oracle; only independent nonsingular systems are kept) yields exactly 64 feasible vectors, listed in `multidefect.log`. GL(3,2) acts on weights by (L.w)_j = w_{L^{-1} j} and preserves feasibility; the 64 vectors split into orbits of sizes 1, 7, 28, 28 with representatives (1/8,...,1/8), (0,0,0,1/4,1/4,1/4,1/4), (0,0,1/4,0,1/4,1/4,1/2), (0,0,0,0,1/2,1/2,1/2). An independent adversarial audit reproduced the same 64 vertices, the same 4 orbit sizes, and closedness under GL(3,2). Square.

**Corollary 1 (the 9-orbit K_S table as the uniform slice; `PROVED`).** For uniform eps_k = 1 on S, K_S = min { sum w : w in catalogue, supp(w) subset S }; the 127 nonempty subsets split into 9 GL(3,2) orbits with sizes and values:

| subset type | orbit size | K_S |
|---|---:|---:|
| single (1-set) | 7 | unbounded |
| pair (2-set) | 21 | unbounded |
| line (3-set, dependent) | 7 | unbounded |
| basis (3-set, independent) | 28 | 3/2 |
| 4-set containing a line | 28 | 5/4 |
| 4-cap | 7 | 1 |
| 5-set | 21 | 1 |
| 6-set | 7 | 1 |
| all 7 | 1 | 7/8 |

Proof: a cover supported in S with sum <= 7/8 requires support size 7; among 4-element supports the smallest sum is 1 for a cap and 5/4 for line-plus-point; among 3-element supports only bases admit a cover, with sum 3/2; sets of size 5 or 6 contain a 4-cap (a 5-set contains a cap; a 6-set contains three caps), giving K = 1, while no 4-set contains a smaller-sum cover. The script checks all 127 subsets against the table. Square.

**Corollary 2 (threshold ladder; `PROVED` finite N).** With z <= A <= delta, uniform defect bounds d_k <= eps on S imply X <= c whenever eps <= (delta - A)/(K_S(1+delta)), i.e. r_k >= 1 - (delta - A)/(K_S(1+delta)). At A = 0 the four constants are r_1c = (3+delta)/(3(1+delta)) = 0.999918624758518... (basis or cubic one-axial class), r_23 = (5+delta)/(5(1+delta)) = 0.999902349710222... (line-containing 4-set), r_13 = 1/(1+delta) = 0.999877937137777... (cap 4-set, any 5-set or 6-set), r_all = (7-delta)/(7(1+delta)) = 0.999860499586031... (all seven). These values match the inherited constants to all digits. Square.

## 3. Shape-saturated slices (S3 cubic and S2 rectangle)

For a residual coordinate-permutation group G (S3 on a cube; S2 swapping two equal sides), G-invariant covered weights live in orbit-total variables y_j = |K_j| w_k (constant on each twist class K_j). The covering constraints become C^T y >= 1 on flux orbits, where C[i][j] is the coefficient of the flux-orbit total Q_i in the mean defect of twist class j, C[i][j] = 2 N_{ji}/(|K_j||O_i|) with N_{ji} the number of pairs (k,e) in K_j x O_i with k.e = 1.

**S3 cubic.** Twist/flux orbits: K1 = weight 1 (size 3), K2 = weight 2 (size 3), K3 = weight 3 (size 1). The constraint matrix rows (flux orbit i=1,2,3; columns twist class j=1,2,3) are
```
[1/3, 2/3, 1], [2/3, 2/3, 0], [1, 0, 1].
```
The 5 symmetric cover vertices y = (y1,y2,y3) are (3/2,0,0) [sum 3/2], (1/2,1/2,0) [1], (3/4,0,1/4) [1], (0,3/4,1/2) [5/4], (3/8,3/8,1/8) [7/8]. Over the 7 nonempty unions of twist classes the K values are 1 x 3/2, 2 x 1, 1 x 5/4, 1 x 7/8, and 2 blind (the weight-2 and weight-3 singletons); exact primal and dual enumerations agree on all 5 bounded orbit-unions. This reproduces the inherited cubic class table.

**S2 rectangle (unique axis 1; swap coordinates 2 and 3).** Twist and flux orbits are O1 = {100}, O2 = {010,001}, O3 = {110,101}, O4 = {011}, O5 = {111}. The coefficient matrix C (flux orbit rows i=1..5, twist class columns j=1..5), where C[i][j] = 2 N_{ji}/(|K_j||O_i|), is
```
[2,   0,   2,   0,   2  ]
[0,   1,   1,   2,   2  ]
[2,   1,   1,   2,   0  ]
[0,   2,   2,   0,   0  ]
[2,   2,   0,   0,   2  ]
```
These are the exact integer entries printed in `multidefect.log`. W_S^S2 has 14 vertices, listed in `multidefect.log`: (0,0,1/2,1/4,1/2), (0,0,1,0,1/2), (0,1/4,1/4,1/4,1/4), (0,1/2,0,1/4,1/2), (0,1/2,1/2,0,0), (0,1,0,0,1/2), (1/8,1/4,1/4,1/8,1/8), (1/4,0,1/2,0,1/4), (1/4,1/4,1/4,1/4,0), (1/4,1/2,0,0,1/4), (1/2,0,1/2,1/4,0), (1/2,0,1,0,0), (1/2,1/2,0,1/4,0), (1/2,1,0,0,0). Over the 31 nonempty unions of the 5 twist classes the K distribution is 4 x 3/2, 4 x 5/4, 11 x 1, 1 x 7/8, and 11 blind, with primal = dual exactly on all 20 bounded orbit-unions. The five inclusion-minimal bounded pairs are {1,2}: 3/2, {1,3}: 3/2, {2,3}: 1, {2,5}: 3/2, {3,5}: 3/2, matching the inherited red-team table. The 20 finite + 11 blind count corrects the stale "15 saturated" remark in earlier prose (the finite count is 20, blind 11, total 31).

**Adjudication of the adversary's slice log.** A live adversarial audit of the same slices printed "primal=dual failures: 2" (S3) and "11" (S2). Those are exactly the blind (non-spanning) orbit-unions, where the dual has no supported cover and the primal is unbounded; comparing K = None with the maximum over bounded vertices is not a valid equality test. For every bounded orbit-union the audit and this script agree exactly. A genuine caveat from the audit stands and is incorporated: the cap-4 and basis vertex orbits are not S3-invariant, so in an S3-symmetric class only symmetrized covers or faces can be tight; Theorem 1 is stated for arbitrary positive data, and the S3/S2 slices above use G-invariant covers, so both statements are consistent.

## 4. Sharpness witnesses, non-uniform gain, and seed audit

**Sharp kernel witnesses (`PROVED` algebra; exact rational stand-in and 60-digit true-delta check).** For each of the 6 spanning orbit representatives S and a three-component rational defect pattern, `primal_solve` and `tau_dual` agree exactly. Scaling the pattern so that tau = B = (delta - A)/(1 + delta) yields a primal optimizer p*; the group-circulant kernel K_{x,y} = kappa(x xor y) with kappa(g) = (1/(8 p_0))(p_0 + sum_{e != 0} p_e chi_e(g)), p_0 = 1 - tau, is symmetric, row-stochastic with simple Perron eigenvalue 1, has strictly positive entries (minimum 0.12499 for the true delta), twist ratios 1 - d_k(p*), and tensor with the neutral block of eigenvalues (1, A) gives exactly z = A, X = log(1 + delta) = c, and d_k <= eps*_k. Scaling the defect pattern by 1001/1000 gives X > c with d_k <= eps_out_k. Exact Fraction checks at the rational stand-in delta_q = 122077763383771/10^18 and A = delta_q/3 pass on all 6 orbits (boundary and just-outside tests); Decimal checks at the true delta with A = delta/2 verify Z = 1 + delta to 1e-69 and X > c just outside. The independent adversarial audit repeated the boundary/outside kernel test for all 9 representatives at the true delta and reported min kappa >= 0.12499 and Z - (1+delta) = 1e-69 at the boundary, 6.1e-8 outside.

**Non-uniform gain example (exact rational, Section 5 of the log).** Take eps = (1000, 1, 1, 1, 1, 1, 1) * 1e-5 on all 7 twists. The uniform all-7 rule uses K_7 max eps = (7/8) * 1e-2 = 8.75e-3, which fails the A = 0 boundary P = delta/(1+delta) = 1.2206e-4 by a factor 71.7. The multi-defect frontier picks the cap cover (1/4 on twists 4,5,6,7) or the uniform cover? The minimum over the catalogue is tau = 1e-5 (cover supported on the six tight twists, e.g. cap (1/4,...) or basis), which is below P = 1.2206e-4, so X <= c is certified exactly by Theorem 1. The ratio uniform/multi-defect is 8.75e-3 / 1e-5 = 875. This shows that a single loose twist need not force the all-7 threshold at the loose scale: the frontier automatically selects the best fractional cover consistent with the measured bounds.

**Reduced free-rotor seed audit (`NUMERICAL`, 70-digit Decimal, Section 8 of the log).** Using the inherited anisotropic free-rotor sector calculus (heat-kernel theta convention sum exp(-4x n^2); A_j = theta_3(4x_j), B_j = theta_2(4x_j); x_j = T L_j^2/(2 beta V), T = 1/2; r_k = [prod_j (A_j + (-1)^{k_j} B_j) + 1]/[2 Z], Z = [prod_j (A_j+B_j)+1]/2; theta_0^exc = [prod_j A_j - 1]/2, theta_e^exc = exp(x.e) prod_j (B_j if e_j=1 else A_j)/2 - 1):
- T2 = (2,2,1), beta = 1, x = (1/4,1/4,1/16): theta_0^exc = 5.069480103082, theta_001^exc = 4.928680708784, r_111 = 0.0110996109, max r_k = 0.0112019091 at k in {100,010}; these match the inherited printed values 5.069480103, 4.928680709, 0.0110996, 0.0112019.
- T1 = (2,1,1), beta = 1/2, x = (1,1/4,1/4): theta_0^exc = 1.128673865, theta_001^exc = 1.090826017 (thin-direction flux cheaper); beta = 1, x = (1/2,1/8,1/8): theta_0^exc = 3.494037229, min_e theta_e^exc = 3.525837059 at e = 2 (zero flux cheaper), r_111 = 0.0156253808, max r_k = 0.0297843956; these match the inherited printed values 0.0156254 and 0.0297844.
- For all three rows, (1/8) sum_k d_k equals p_flux to 70 digits (difference <= 5e-70), min over the 64 catalogue covers equals (1/8) sum d_k, and every catalogue cover satisfies p_flux <= sum w_k d_k. With the strongly unequal free-rotor defects, the 6-twist subsets omitting one twist give tau_S/p_flux between 1.12 and 1.17 (the free-rotor defects are all near 1 at these beta values, so no near-threshold certificate is expected there; the exact gain is demonstrated in the rational example above). All free-rotor numbers are reduced-model values, not actual Wilson data.

**Check log summary.** `python3 multidefect.py > multidefect.log` exits 0 with `SUMMARY: PASS=49 FAIL=0` and `ALL CHECKS PASSED`. Sections: S0 constants (6 checks), S1 GL(3,2) orbit partition (9 orbits, sizes 7,21,7,28,28,7,21,7,1, 13 checks), S2 vertex catalogue (64 feasible vertices, 4 orbits, GL-closed), S3 K_S on all 127 subsets, S4 blind hidden sectors and primal = dual on 18 non-uniform tests plus all-127 dual K_S, S5 cover inequalities, Walsh identity and 875x gain, S6 exact boundary/outside kernel witnesses and Decimal true-delta check, S7 S3 (5 vertices) and S2 (14 vertices) slices with distributions and five minimal pairs, S8 free-rotor reproduction and catalogue consistency.

## 5. Campaign synthesis and final verdict card

This section records the campaign-level verdict after reading the threads available at submission time; no claim here adds actual-Wilson dynamics.

| Ledger item | Final campaign status | Evidence class |
|---|---|---|
| L1 Actual-Wilson twisted ratios r_{k,N}, neutral trace z_N at principal box | OPEN on actual Wilson. Finite-N cubic reduction z_N + (1+delta)(3d_1+3d_2+d_3)/8 <= delta is PROVED; same-full-spectrum pair at X = c proves untwisted-spectrum convergence cannot determine twists; finite-slice truncated spectra are NUMERICAL and far below thresholds | finite-N algebra PROVED; obstruction COUNTEREXAMPLE in abstract positive centre-graded class; actual dynamics OPEN |
| L2 Actual-Wilson sector gaps and flux-vacuum ordering at beta ~ 1 | OPEN on actual Wilson. Finite-N strict spectral flux-vacuum ordering E_{e,0} > 0 is PROVED (positivity-improving kernel plus Perron-Frobenius/Krein-Rutman); quantitative beta ~ 1 gap hierarchy is obstructed on the holonomy min-max route (needs Omega < 0.125 vs Omega >= 9.859); cubic weight-order counterexamples in positive convolution class; single-snapshot no-go; genuine thermal switching witness in reflection-positive block class | finite-N ordering PROVED; beta ~ 1 hierarchy OPEN; model/class counterexamples |
| L3 Shape-resolved LP thresholds applied to actual finite Wilson boxes | OPEN on actual Wilson; finite-N shape slice strengthened to multi-defect frontier (this report), all 127 subsets and S3/S2 slices exact; actual boxes still need dynamical twist bounds | finite-N algebra PROVED; actual box application OPEN |
| L4 Twisted-ratio constraints with neutral input; partial-twist blindness and sharp witnesses | Finite-N algebra closed and sharp: multi-defect frontier Theorem 1, complete 64-vertex cover catalogue Theorem 2, complete partial-twist identifiability/ambiguity and neutral-spectral collapse (independent threads), independently audited and clean-room reproduced | finite-N algebra PROVED; actual-Wilson values OPEN |
| L5 Anisotropic principal boxes and flux-vacuum switching | Reduced free-rotor switching and extended 2+1D Z2 toy boundary scans delivered; separation of symmetry-protected aspect ties from genuine thermal switching in reflection-positive block class supplied; actual Wilson switching OPEN | reduced-model/toy/class results; actual Wilson OPEN |
| L6 Sector-resolved (P_sec)/(B_tun) and FVC four-torus slack allocation | No dedicated worker in the campaign; bridge and consumer calibration threads supply exact constants (D_* = 2/137, weighted slack constraint, uniform eta_* = e^(1/2055) - 1 = 4.867364226e-4, sharp single-cubic consumer threshold x_* = 2.7115718183e-3) but the sector-resolved weighted optimization and actual (P_sec)/(B_tun) remain OPEN | calibration PROVED algebra; optimization/actual input OPEN |
| L7 Exact 2+1D Z2 / free-rotor / 2D SU(2) sector tables and separators | Toy/reduced-model tables audited and reproduced (2+1D Z2 spot rows, free-rotor theta rows, constant checks); separators exist only in model classes; actual Wilson OPEN | toy/model PROVED/NUMERICAL; actual Wilson OPEN |
| L8 Bridge to C01/C02/E with exact missing dynamical input | Bridge DAG and consumer theorem cards supplied by two bridge threads: the exact missing input is a uniform-in-N neutral trace bound z_N(s) <= A < delta plus twist bounds on a spanning set at one fixed principal box (or an equivalent sector-resolved input); actual Wilson inputs remain OPEN | finite-N algebra PROVED; continuum bridge CONDITIONAL on named inputs; actual Wilson OPEN |

**Adjudications and errata from the live board.**
1. Fixed-z sharpness tensoring erratum: tensoring an X = c kernel with a neutral block of excited trace z gives X = c + log(1 + z) > c; the bound survives and is repaired by an explicit 16-state positive kernel. This report's neutral-product witnesses use the properly scaled kernel trace (1+A)/p_0 = 1+delta at the boundary, so they attain X = c with z = A exactly.
2. S2 rectangle count: 20 finite orbit-unions (4 with K = 3/2, 4 with K = 5/4, 11 with K = 1, 1 with K = 7/8) plus 11 blind = 31; prose saying 15 finite was stale. This report's exact slice reproduces 20 finite + 11 blind.
3. Blind orbits are not primal-dual failures: on a non-spanning orbit-union the dual has no supported cover and the primal is unbounded. The adversarial slice log's 2 (S3) and 11 (S2) "failures" are these blind cases.
4. Non-invariant cover vertices: cap-4 and basis orbits are not S3-invariant; in a cubic-symmetric class only symmetrized covers or faces can be tight. Theorem 1 covers arbitrary positive data; the cubic and rectangular slices use G-invariant covers.
5. Notation: the single-box trace implication is a fixed-box statement, not the moving-box condition; continuum transfer needs sector-resolved convergence (sector traces and twists), not trace-only convergence. Throughout this report, all statements are finite-N algebra unless explicitly tagged reduced-model/toy/NUMERICAL.

**Remaining OPEN items and next-wave target.**
- Actual 4D SU(2) Wilson values z_N(s), r_{k,N}(s), sector gaps E_{e,0}, flux thermal traces, and sector-resolved convergence at a fixed principal box along beta_N -> infinity; the precise missing input for L4/L3 is a uniform-in-N bound on the multi-defect vector (or on enough twists and z_N) at one box.
- L6 weighted FVC slack optimization with exact constants and sector-resolved (P_sec)/(B_tun); no dedicated worker reported.
- Actual-Wilson anisotropy switching (L5) and model-to-Wilson lift remain open; reduced-model switching does not decide Wilson.
- Next wave: combine the multi-defect frontier with certified interval data (z_N and per-twist defect intervals) once available, optimize the weighted FVC allocation, and attack the missing uniform-in-N dynamical inputs; do not relabel any positive-kernel or reduced-model statement as actual Wilson.

## 6. Reproducibility and credits

Run from this work directory: `python3 multidefect.py > multidefect.log` (pure Python 3 stdlib; deterministic; no file reads, no network). The script prints 49 PASS / 0 FAIL and `ALL CHECKS PASSED`. Credits: the exact Z_2^3 Walsh dictionary, the uniform-defect subset LP theorem and the 127-subset K_S table, the shape-resolved S3/S2 orbit tables, the anisotropic free-rotor theta calculus, and the neutral-block sharpness device are inherited from the preceding-wave flux/twist campaign and re-derived here; the multi-defect frontier theorem, the 64-vertex fractional Fano cover catalogue, the exact shape-slice cover lists, the 875x non-uniform gain example, and all checks in `multidefect.py` are new in this report. No unlicensed external material is used.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
