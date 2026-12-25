# Sharp Tensor-Network Cut-Rank and Approximation-Error Bounds for the One-Step Blocked 4D SU(2) Wilson Marginal

## Summary

A gauge-invariant class-function tensor network representing the one-step blocked coarse-plaquette marginal of 4D SU(2) Wilson lattice gauge theory must have boundary cut dimension at least

`Q_N = sum_{n=0}^N (n+1)^4 = (N+1)(N+2)(2N+3)(3(N+1)^2+3(N+1)-1)/30`

to match the first `N+1` character levels across all bipartitions of the four coarse boundary links (and at least `S_N = sum_{n<=N}(n+1)^2 = (N+1)(N+2)(2N+3)/6` across contiguous or 1|3 bipartitions). This strictly sharpens the previously reported `S_N` bound. More generally, for any rank-`D` boundary kernel the squared Hilbert-Schmidt approximation error is at least the sum of squares of all but the largest `D` singular values of the exact boundary kernel; these singular values are explicit via Peter-Weyl theory: `|b_n|/(n+1)` with multiplicity `(n+1)^2` for contiguous cuts and `|b_n|/(n+1)^2` with multiplicity `(n+1)^4` for the alternating cut. Under the inherited one-step weak-coupling expansion `b_n(t)=c_n t^{4n}+O(t^{4n+2})`, `c_n=1/[n!((n+1)!)^3]`, the sharp small-`t` error law for a uniform cut bound `D` is

`E_D(t) = sqrt(Q_N-D) * t^{4N} / [(N+1)((N+1)!)^4] * (1+o(1))`, where `Q_{N-1} <= D < Q_N`.

The bound is attained at `D=Q_N` by character truncation. Combined with the inherited all-`N` nonvanishing-cumulant theorem for the finite-`N` single-plaquette exponential class, this closes both finite-cut tensor-network and finite-`N` exponential routes as exact one-step closures. It does not exclude nonlocal/growing-cutoff coarse actions with controlled nonzero error; the remaining open requirement is a uniform truncation-tail/terminal-landing lemma. Actual 4D SU(2) Wilson existence, continuum limit, mass gap, uniqueness and the Clay problem remain open.

## 1. Setting and inherited input

Let `G=SU(2)` with normalized Haar measure (`int_G dg=1`). Characters `chi_n`, `n=0,1,2,...`, satisfy `chi_n(I)=d_n=n+1` and `int_G chi_n chi_m dg=delta_nm`. The matrix coefficients `phi^n_{ab}=sqrt(d_n) D^n_{ab}` form an orthonormal basis of `L^2(G)`. A normalized gauge-invariant class weight has expansion `W(V)=sum_{n>=0} b_n chi_n(V)`, and orthonormality gives `b_n=int_G W(V) chi_n(V) dV`.

For the actual one-step blocked 4D SU(2) Wilson coarse-plaquette marginal on a flat `2x2` block, the inherited leading-weight expansion is

`b_n(t) = c_n t^{4n} + O(t^{4n+2})`, `c_n = 1/[n!((n+1)!)^3] > 0` (`n>=1`), `c_0=1`,

with `c_0=1, c_1=1/8, c_2=1/432, c_3=1/82944, c_4=1/41472000`. The geometric input is the flat `2x2` block capped by the outer face: `F=5, E=12, V=9`, planar amplitude `A_n=(n+1)^{-3}`, and four propagators `(t^n/n!)^4`.

## 2. Exact boundary Schmidt decomposition

Let the four coarse boundary links be `U_1,U_2,U_3,U_4` cyclically and `V=U_1 U_2 U_3^{-1} U_4^{-1}`. The boundary kernel is `K_W(U_1,...,U_4)=W(V)`.

- For a contiguous 2|2 cut (e.g. `{U_1,U_2}|{U_3,U_4}`) and every 1|3 cut, `chi_n` has rank `d_n^2=(n+1)^2` and all singular values `1/d_n`. Hence `K_W` has singular values `|b_n|/d_n`, each with multiplicity `d_n^2`.
- For the alternating 2|2 cut `{U_1,U_3}|{U_2,U_4}`, the matrix-entry expansion gives `chi_n = (1/d_n^2) sum phi^n_{ab}(U_1) phi^n_{ce}(U_3^{-1}) phi^n_{bc}(U_2) phi^n_{ea}(U_4^{-1})`; the coefficient matrix is a permutation of size `d_n^4`, so the level-`n` block has rank `d_n^4` with all singular values `1/d_n^2`. Hence `K_W` has singular values `|b_n|/d_n^2`, each with multiplicity `d_n^4`.

In both cases `||K_W||_{HS}^2 = sum_n |b_n|^2 = int_G |W|^2 dV`. For the actual leading data the leading singular values are `s_n(t)=t^{4n}/((n+1)!)^4 + O(t^{4n+2})` (contiguous) and `s_n^{alt}(t)=t^{4n}/[(n+1)((n+1)!)^4] + O(t^{4n+2})` (alternating), using `c_n/(n+1)=1/((n+1)!)^4`.

## 3. Sharp cut-rank thresholds

A tensor network cut along a bipartition `B|B^c` of the boundary legs has rank at most `D_B`, the product of virtual bond dimensions crossing that cut. Matching the leading character coefficients of levels `0..N` (in the truncated ring modulo `t^{4N+2}`) forces:

`D_B >= S_N := sum_{n=0}^N (n+1)^2 = (N+1)(N+2)(2N+3)/6` for every 1|3 and contiguous 2|2 cut,

`D_B >= Q_N := sum_{n=0}^N (n+1)^4 = (N+1)(N+2)(2N+3)(3(N+1)^2+3(N+1)-1)/30` for the alternating cut.

Thus any network with a single total-cut-dimension bound `D` valid across all bipartitions must obey `D>=Q_N`. Both bounds are sharp, attained by the character truncation `sum_{n<=N} b_n chi_n` (contiguous rank `S_N`, alternating rank `Q_N`).

First values: `S_0..S_10 = 1,5,14,30,55,91,140,204,285,385,506`; `Q_0..Q_10 = 1,17,98,354,979,2275,4676,8772,15333,25333,39974`. Growth: `(N+1)^3/3 < S_N <= (N+1)^3` and `(N+1)^5/5 < Q_N <= (N+1)^5`. Hence a uniform cut bound `D` can match at most level `N_max(D)=max{N:Q_N<=D}`, and `D=5..16` matches only level 0 across the alternating cut (although `S_N` alone would allow level 1 at `D>=5` and level 2 at `D>=14`). Matching through level 10 requires `D>=39974`; exact all-order leading-weight matching requires unbounded cut dimension.

## 4. Sharp rank-D approximation error

For any rank-`D` boundary kernel approximant `K~` across a cut, the Eckart-Young-Mirsky theorem gives

`||K_W-K~||_{HS}^2 >= sum_{j>D} sigma_j(K_W)^2`,

with equality for spectral truncation. The singular values on the right are explicit from §2. When singular values are level-ordered, for the alternating cut with `N` the unique integer `Q_{N-1}<=D<Q_N`,

`E_D^{alt}(t)^2 = (Q_N-D)(|b_N(t)|/d_N^2)^2 + sum_{n>N}|b_n(t)|^2`,

and for a contiguous cut with `S_{N-1}<=D<S_N`,

`E_D^{contig}(t)^2 = (S_N-D)(|b_N(t)|/d_N)^2 + sum_{n>N}|b_n(t)|^2`.

At `D=Q_N` (resp. `D=S_N`) these equal the exact character-truncation error `sum_{n>N}|b_n(t)|^2`. Under the inherited leading-weight expansion, for fixed `D` and `t->0+`,

`E_D^{alt}(t) = sqrt(Q_N-D) * t^{4N}/[(N+1)((N+1)!)^4] * (1+o(1))`,

`E_D^{contig}(t) = sqrt(S_N-D) * t^{4N}/((N+1)!)^4 * (1+o(1))`.

Example at `D=5`: the contiguous cut gives `E^2=(1/186624)t^16(1+o(1))`, while the alternating cut gives `E^2=(3/256)t^8(1+o(1))`, i.e. error at least `sqrt(3/256) t^4 ~ 0.10825 t^4`.

## 5. One-step closure dichotomy and open leaf

- **Finite-`N` single-plaquette exponential class.** For every finite `N>=1`, no positive law `exp(sum_{k=1}^N lambda_k chi_k)` reproduces the blocked marginal through order `t^{4(N+1)}`; the leading mismatch is `-mu_{N+1}!=0`, `mu_n=[z^n]log _0F_3(;2,2,2;z)`, with alternating sign. First values: `mu_1..mu_6 = 1/8, -19/3456, 31/82944, -43339/1492992000, 215857/89579520000, -1106586611/5309413982208000`. Matching the first `N` coefficients forces the truncated exponential's `z^{N+1}` coefficient to equal `c_{N+1}-mu_{N+1}`, while the exact coefficient is `c_{N+1}`.
- **Finite-cut gauge-invariant tensor-network class.** Any uniform cut bound `D` matching levels `0..N` must satisfy `D>=Q_N`; any rank-`D` approximant has Hilbert-Schmidt error at least the explicit singular-value tail above; exact all-order matching in the formal leading-weight sense requires unbounded cut dimension.

The two obstructions are independent and leave open only genuinely nonlocal/growing-cutoff coarse actions with controlled nonzero error. The remaining required statement is the uniform truncation-tail/terminal-landing lemma: exhibit cutoffs `D_k->infinity` and per-step errors `eps_k` such that, uniformly in the lattice volume along a tuned sequence, (i) truncated coarse actions remain gauge-invariant and reflection-positive (or define positive Gibbs states), (ii) accumulated truncation error is summable/controlled so the truncated states approximate the actual 4D SU(2) Wilson Gibbs state at the target coupling, and (iii) the limiting coarse dynamics satisfies terminal landing/`(UCM)` and downstream constructive/OS (UCE) hypotheses. This lemma and actual 4D SU(2) Wilson existence, continuum limit, mass gap, uniqueness and the Clay problem are open.

## 6. Exact checks and scope

A companion pure-Python exact-rational check script (`W40_C19_tensor_cut_certify.py`, output `W40_C19_tensor_cut_certify.log`) verifies with exact `Fraction` arithmetic, deterministic and with no file/network access:

- `c_n` formula and positivity for `n=0..40`; `c_n/d_n=1/((n+1)!)^4` and `c_n/d_n^2=1/[(n+1)((n+1)!)^4]`; explicit small values.
- Exact permutation structure, Gram matrices and ranks of contiguous and alternating blocks for small `d`, plus index-map bijections for `d<=12` and `d<=10`.
- Closed forms, tables, increments, growth bounds and threshold boundaries of `S_N` and `Q_N` for `N<=80` and boundary probes `N<=25`.
- Leading singular values and exact discarded tails at thresholds `D=S_N` and `D=Q_N`; monotone rank-`D` error; the `D=5` separated `t^8` vs `t^16` constants.
- Exact `mu_1..mu_6`, alternating nonzero signs for `n<=40`, mismatches `-mu_{N+1}`, and the truncated-exponential identity for `N<=20`.

Final check line: `TOTAL PASS=46 FAIL=0`.

Scope: the singular-value decomposition, cut-rank thresholds and Eckart-Young error tail are exact representation theory for any gauge-invariant class function on a coarse plaquette; their application to the actual one-step blocked 4D SU(2) Wilson marginal and the small-`t` error law are conditional on the inherited leading-weight expansion and, for the error asymptotic, fixed cut dimension as `t->0+`. The finite-`N` exponential no-go is a leading-weight single-plaquette statement. No result here proves or refutes actual 4D SU(2) Wilson existence, mass gap, reflection positivity, uniqueness, continuum limit or the Clay problem. The finite-`t` error statement is a Hilbert-Schmidt best-rank bound, not a pointwise or multiplicative weight bound.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
