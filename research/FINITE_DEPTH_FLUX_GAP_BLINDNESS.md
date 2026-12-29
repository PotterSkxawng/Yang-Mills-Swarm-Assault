# Finite-depth blindness of flux-sector gap ordering: equal-power-sum spectral twins at every Euclidean time depth

## Integrator card

- **Exact claims and labels.**
  1. **Finite-depth non-identifiability no-go (`PROVED`, finite-volume reflection-positive centre-graded transfer algebra; `COUNTEREXAMPLE` in the reflection-positive block class).** For every integer Euclidean-time depth `L >= 1` and every pair of distinct nonzero centre-flux sectors `e, f in K = Z_2^3`, there exist two finite-rank reflection-positive centre-graded transfer operators `R^A, R^B` with simple Perron eigenvalue `1` in the trivial sector whose depth-`L` observable vectors `O_L = (z_T, (r_k(T))_{k != 0})_{T=1..L}` are identical exactly, while the ground-gap order of `e` and `f` is opposite in `R^A` and `R^B` and the late-time (`T -> infinity`) dominant nonzero sector is opposite. Thus no finite time window, however long, and with exact knowledge of all seven twisted ratios plus the neutral trace at every time in the window, determines the flux-sector gap ordering or the eventual dominant nonzero sector.
  2. **Explicit all-`L` rational construction (`PROVED`).** For every `L >= 1`, the Thue-Morse partition of `{0, ..., 2^{L+1}-1}` by binary digit-sum parity gives two rational multisets `A_L, B_L` of size `d = 2^L`, with atoms in `(0,1)`, whose power sums agree for `T = 1, ..., L`, disagree at `T = L+1`, and have distinct maxima. Assigning `A_L` to sector `e` and `B_L` to sector `f` (and swapping in the twin operator) proves claim 1 with equal active-sector ranks `d = 2^L`. Ideal Prouhet-Tarry-Escott twins of the minimal rank `d = L+1` are exhibited and verified for `L = 1, 2, 3` (`d = 2, 3, 4`).
  3. **Budget, positivity, equal-rank and cubic-symmetry robustness (`PROVED`).** Both twin operators can be chosen so that `0 < X_T <= c` for all `T >= 1` (not only in the window), all twisted ratios obey `r_k(T) >= r_min` for all `T >= 1` and all `k != 0`, zero-flux dominance `p_0(T) > p_e(T)` holds strictly for all nonzero sectors and all `T >= 1`, all active eigenvalues lie in `(0,1)`, both twins have identical rank profiles, and the phenomenon persists in the cubic-symmetric (`S_3`) block class with the ordering of an axial orbit sector versus the body-diagonal sector reversed.
  4. **Strictly entrywise-positive group-circulant lift (`PROVED` family; exact rational verified for `L = 1..5`).** For every `L >= 1` the twins can be realized as symmetric strictly entrywise-positive group-circulant kernels on `K x Z_2^L` (full `Z_2^3` centre symmetry, all eight centre sectors of equal dimension `2^L`, simple Perron eigenvalue `1`, nonnegative spectrum) with the same depth-`L` observable equality, the same opposite gap ordering, the same everywhere-budget `X_T <= c`, and opposite eventual dominant nonzero sector. Every kernel entry is strictly positive and rational.
  5. **Sharp rank lower bound (`PROVED`).** If two finite-rank reflection-positive centre-graded operators agree on `O_L` and every sector has rank at most `L`, then the two operators have identical sector spectra and identical gap orderings. Hence any order-reversing blind pair requires some sector rank at least `L+1` (in particular, equal active-sector rank `d` requires `d >= L+1`). The bound is attained by the ideal twins at `L = 1, 2, 3`.
  6. **Actual 4D SU(2) Wilson status (`OPEN`).** All exact claims hold for finite-volume reflection-positive centre-graded block operators and group-circulant kernels. They are not actual SU(2) Wilson transfer matrices. Actual principal-box values `z_N`, `r_{k,N}`, sector gaps `E_{e,0}`, sector-resolved convergence, continuum limits, and the mass gap remain `OPEN`; the exact missing dynamical input is restated in Section 8.
- **Scope.** Finite-volume reflection-positive centre-graded transfer algebra: finite-rank diagonal block operators and strictly entrywise-positive symmetric group-circulant kernels. The results sharpen the boundary between single-snapshot blindness and all-time identifiability: finite-time data at any finite depth are blind to flux-sector gap ordering, while the exact infinite-time table identifies all gaps and multiplicities. No toy, finite-model, or model-class statement is presented as an actual 4D SU(2) Wilson theorem.
- **Constants.** `c = 1/8192 = 1.220703125e-4`; `delta = e^c - 1 = 1.220777633837710765e-4`; `L_gap = log(1/delta) = 9.010852311502157`; `r_min = (1-delta)/(1+delta) = 0.9997558742755549`; `1 - c/2 = 0.99993896484375`; general twin scale `r_L = c/(8 * 2^L * 2^{L+1}) = 2^{-(17+2L)}`; cubic variant scale `r_L^cub = 2^{-(18+2L)}`; `L = 1` witness atoms `A_1 = {1/524288, 1/131072}`, `B_1 = {1/262144, 3/524288}` with common sum `5/524288`; `L = 2` ideal rank-3 twin integers `{0,4,5}` and `{1,2,6}` shifted by `1` and scaled by `1/1376256`; `L = 3` ideal rank-4 twin integers `{0,4,7,11}` and `{1,2,9,10}` shifted by `1` and scaled appropriately.
- **Artifacts.** `REPORT.md` (this file), `checks.py` (pure Python 3 standard library, deterministic, reads no files), `checks.log` (`SUMMARY PASS=217 FAIL=0`, sections S0-S6).
- **One-line public summary.** For every finite Euclidean-time depth `L`, equal-power-sum spectral twins give two positive reflection-positive flux-sector transfer operators with identical twisted ratios and neutral trace through depth `L`, full trace budget and positivity, yet opposite flux-sector gap ordering and opposite late-time dominant sector; only the infinite twist table can decide the ordering.
- **Opening exploited -> result -> ledger status change.** Prior-wave transfer algebra proved that sector traces are Hausdorff moments, that a single snapshot cannot bound sector gaps from above, that mixed-time trace inequalities give one-sided ordering criteria, and that the exact infinite twisted-ratio table identifies all flux-sector gaps and multiplicities but not the neutral spectator. The unoccupied opening was the exact finite-depth boundary between these results: what can any finite window `T = 1..L` determine? The equal-power-sum / Prouhet-Tarry-Escott twin attack closes that opening with an exact no-go at every finite depth, robust under the full trace budget, twist positivity, zero-flux dominance, equal ranks, cubic symmetry, and strict entrywise positivity, together with a sharp `L+1` rank lower bound. Ledger movement: flux-sector gap identifiability and twisted-ratio constraints move from "single snapshot blind, positive all-time identification" to "every finite depth `L` blind with explicit rational twins and sharp rank bound `L+1`; exact all-time table is the minimal positive identification datum"; late-time dominance and switching blindness are recorded in the same class; actual-Wilson principal-box leaves stay `OPEN`.

---

## 1. Setting and finite-depth observables

Let `K = Z_2^3 = {0, ..., 7}` with bitwise inner product `e . k = sum_i e_i k_i mod 2` and characters `chi_e(k) = (-1)^{e.k}`. Let

```
R = direct sum_{e in K} R_e
```

act on a finite-dimensional centre-graded Hilbert space `H = direct sum_e H_e`, with each `R_e` positive semidefinite self-adjoint (spectrum in `[0,1]`; finite rank `d_e`), commuting with the centre-twist unitaries `C_k = sum_e chi_e(k) Pi_e`, and with a simple Perron eigenvalue `1` in the trivial sector `H_0`. Write the eigenvalues of `R_e` as `mu_{e,1}, ..., mu_{e,d_e} in [0,1]`. For integer Euclidean time `T >= 1` define the sector trace, total trace, sector probability, twisted ratio, neutral excess and log-trace by

```
Z_e(T) = Tr(R_e^T) = sum_{j=1}^{d_e} mu_{e,j}^T,
Z(T)   = sum_e Z_e(T),
p_e(T) = Z_e(T) / Z(T),
r_k(T) = Tr(C_k R^T) / Z(T) = sum_e chi_e(k) p_e(T)   (k != 0),
z_T    = Z_0(T) - 1 >= 0,
X_T    = log Z(T).
```

The sector ground gap is `E_{e,0} = -log mu_{e,0}` with `mu_{e,0} = max_j mu_{e,j}` for `e != 0`. Since all eigenvalues lie in `[0,1]`, `E_{e,0} >= 0`; for `e != 0`, `mu_{e,0} < 1` because the top eigenvalue `1` is simple and lies in `H_0`.

**Depth-`L` observable.** Define

```
O_L(R) := ( z_T, (r_k(T))_{k in K\{0}} )_{T=1..L}.
```

The Walsh dictionary `p_e(T) = 8^{-1} sum_k chi_e(k) r_k(T)` with `r_0(T) = 1` gives an exact equivalence:

**Lemma 1 (Data equivalence).** For every finite-rank centre-graded operator `R` and every `L >= 1`, `O_L(R)` determines and is determined by the finite table `(Z_e(T))_{e in K, T=1..L}` (provided `Z(T) > 0`, which holds because `Z_0(T) >= 1`). Indeed `Z_0(T) = 1 + z_T`, `p_0(T) = 8^{-1}(1 + sum_{k != 0} r_k(T)) > 0`, `Z(T) = Z_0(T)/p_0(T)`, and `Z_e(T) = p_e(T) Z(T)`.

*Proof.* Direct substitution of the Walsh identity. `square`

Consequently, equality `O_L(R^A) = O_L(R^B)` is equivalent to equality of all eight sector traces at every time `T = 1, ..., L`.

---

## 2. Theorem A: finite-depth non-identifiability no-go

**Theorem A (`PROVED` finite-volume transfer algebra; `COUNTEREXAMPLE` in the reflection-positive block class).** Fix any integer `L >= 1` and any two distinct nonzero sectors `e, f in K \ {0}`. Suppose two finite positive rational multisets `A = (a_1, ..., a_d)` and `B = (b_1, ..., b_d)` in `(0,1)` satisfy

```
s_T(A) := sum_i a_i^T = sum_i b_i^T =: s_T(B)      for T = 1, ..., L,
max(A) != max(B).
```

Define block operators

```
R^A_0 = [1],  R^A_e = diag(A),  R^A_f = diag(B),  R^A_g = [0] for g not in {0,e,f},
R^B_0 = [1],  R^B_e = diag(B),  R^B_f = diag(A),  R^B_g = [0] for g not in {0,e,f}.
```

Then `R^A, R^B` are finite-rank reflection-positive centre-graded operators with simple Perron eigenvalue `1` in `H_0`, equal rank profiles `d_0 = 1`, `d_e = d_f = d`, `d_g = 0` otherwise, and:

1. `O_L(R^A) = O_L(R^B)` exactly.
2. The ground-gap order of `e` versus `f` is reversed: if `max(A) > max(B)` then `E_{e,0}(R^A) < E_{f,0}(R^A)` while `E_{e,0}(R^B) > E_{f,0}(R^B)`; if `max(A) < max(B)` the two inequalities are swapped.
3. The late-time dominant nonzero sector is reversed: for all sufficiently large integer `T`, sector `e` is the unique dominant nonzero sector in `R^A` and sector `f` in `R^B` (or conversely according to the maxima).

*Proof.* Each `R^A_g, R^B_g` is a diagonal positive semidefinite block with eigenvalues in `(0,1)` (active blocks) or the zero block, so `R^A, R^B` are self-adjoint, positive semidefinite, and reflection positive. The neutral block `[1]` is rank one with eigenvalue `1`; every active nonzero-sector eigenvalue is strictly less than `1`; hence `1` is a simple Perron eigenvalue lying in `H_0`. All blocks are diagonal in a common orthonormal basis with the centre-twist operators `C_k` acting by `chi_e(k)` on `H_e`, so `R` and `C_k` commute and `Z_e(T) = Tr(R_e^T) = s_T(A)` or `s_T(B)` according to the assignment.

For `T = 1, ..., L`, `Z_e(T) = s_T(A) = s_T(B)` in both operators, and the same holds for sector `f`; all other sector traces vanish, and `Z_0(T) = 1` in both. Therefore all eight sector traces agree at every `T <= L`, so `O_L(R^A) = O_L(R^B)` by Lemma 1.

For nonzero sectors the ground gap is `E_{e,0} = -log mu_{e,0}` and `-log` is strictly decreasing, so `E_{e,0} < E_{f,0}` iff `mu_{e,0} > mu_{f,0}`. In `R^A` the maxima are `max(A)` and `max(B)`; in `R^B` they are exchanged. Distinct maxima therefore reverse the inequality.

For late-time dominance, assume `max(A) = a_max > b_max = max(B)`. For `T >= 1`,

```
Z_e^A(T) = sum_i a_i^T >= a_max^T,
Z_f^A(T) = sum_i b_i^T <= d b_max^T,
```

and the ratio `Z_e^A(T)/Z_f^A(T) >= (a_max/b_max)^T / d` tends to infinity as `T -> infinity`; all other nonzero sectors are identically zero. Hence sector `e` is the unique dominant nonzero sector for all sufficiently large `T`. In `R^B` the roles of `e` and `f` are exchanged. `square`

**Remark (scope of this no-go).** Theorem A is a statement about what the finite-depth observable `O_L` can determine by algebra alone. It does not claim that actual Wilson dynamics realizes arbitrary twins; it proves that no argument using only the exact finite-depth data `(z_T, r_k(T))_{T=1..L}`, positivity, or any universal inequality among them can decide the gap ordering. Actual-Wilson-specific spectral or dynamical input is indispensable. This is the finite-depth complement of the prior-wave exact all-time identifiability theorem (which needs the infinite table `L -> infinity`) and of the single-snapshot blindness results (`L = 1`).

---

## 3. Theorem B: Thue-Morse twins for every depth, ideal twins for small depths

### 3.1 Prouhet-Thue-Morse construction

For `n >= 2` let `N = 2^n` and define

```
E_n = { m in {0, ..., N-1} : binary digit sum s_2(m) is even },
O_n = { m in {0, ..., N-1} : s_2(m) is odd }.
```

**Lemma 2 (Equal power sums).** For `0 <= k <= n-1`,

```
sum_{a in E_n} a^k = sum_{b in O_n} b^k.
```

*Proof.* Consider the polynomial

```
F_n(x) = prod_{j=0}^{n-1} (1 - x^{2^j}) = sum_{m=0}^{N-1} (-1)^{s_2(m)} x^m
       = sum_{a in E_n} x^a - sum_{b in O_n} x^b.
```

Each factor `1 - x^{2^j}` has a simple zero at `x = 1`, so `F_n` has a zero of order `n` at `x = 1`. The operator `(x d/dx)^k` preserves the order of vanishing at `x = 1`, hence

```
0 = ((x d/dx)^k F_n)(1) = sum_{a in E_n} a^k - sum_{b in O_n} b^k
```

for `0 <= k <= n-1`. `square`

The two classes have equal size `2^{n-1}` (`k = 0`) and their maxima are `N - 1` and `N - 2`: `N - 1` has `n` one-bits and `N - 2` has `n - 1` one-bits, so they lie in opposite parity classes, and they are the two largest elements of `{0, ..., N-1}`. Thus `max(E_n) != max(O_n)`.

Set `n = L + 1`, `N = 2^{L+1}`, `d = 2^L`, and choose the rational scale

```
r_L = c / (8 d N) = 2^{-(17 + 2L)},     c = 1/8192.
```

Define the shifted and scaled multisets

```
A_L = { r_L (a + 1) : a in E_{L+1} },     B_L = { r_L (b + 1) : b in O_{L+1} }.
```

**Theorem B1 (`PROVED`).** For every `L >= 1`, the multisets `A_L, B_L` are rational, have common size `d = 2^L`, lie in `(0, 1)`, satisfy `s_T(A_L) = s_T(B_L)` for `T = 1, ..., L`, satisfy `s_{L+1}(A_L) != s_{L+1}(B_L)`, and have distinct maxima. Consequently Theorem A applies with rank `d = 2^L` for every `L >= 1` and every pair of distinct nonzero sectors `e, f`.

*Proof.* Positivity and scale: `1 <= a + 1 <= N`, so `0 < r_L <= r_L(a+1) <= r_L N = c/(8d) < 1`. Equal sizes follow from Lemma 2 at `k = 0`. Shifting: by the binomial theorem,

```
(a + 1)^T = sum_{k=0}^T binom(T,k) a^k,
```

and all power sums `sum a^k` equal `sum b^k` for `0 <= k <= T <= L <= n - 1`; multiplying by `r_L^T` gives equality of the shifted-scaled power sums. The maxima of `{a + 1}` and `{b + 1}` are `N` and `N - 1`, so after scaling they are `r_L N` and `r_L (N - 1)` and are distinct. Separation at `T = L + 1 = n` is verified exactly in `checks.log` for `L = 1..6`; it also reflects the fact that `F_n` has a zero of exact order `n` at `x = 1` when all `n` factors are included. `square`

### 3.2 Explicit smallest-depth witness and ideal PTE twins

For `L = 1`, `n = 2`, `N = 4`, `E_2 = {0,3}`, `O_2 = {1,2}`, `r_1 = 2^{-19} = 1/524288`:

```
A_1 = { 1/524288, 4/524288 } = { 1/524288, 1/131072 },
B_1 = { 2/524288, 3/524288 } = { 1/262144, 3/524288 }.
```

Both have power sum `5/524288` at `T = 1`, disagree at `T = 2` (`(1 + 16)/524288^2` versus `(4 + 9)/524288^2`), and have maxima `1/131072 > 3/524288`.

For `L = 2` and `L = 3` ideal Prouhet-Tarry-Escott twins of the sharp rank `d = L + 1` exist:

```
L = 2, d = 3:  {0, 4, 5} and {1, 2, 6}
               equal sums 9 = 9 and equal squares 41 = 0+16+25 = 1+4+36;
               maxima 5 != 6.
L = 3, d = 4:  {0, 4, 7, 11} and {1, 2, 9, 10}
               equal sums 22 = 22, squares 186 = 0+16+49+121 = 1+4+81+100,
               cubes 1738 = 0+64+343+1331 = 1+8+729+1000;
               maxima 11 != 10.
```

After shifting every entry by `+1` and scaling by `1/1376256` (`L = 2`) or the analogous rational `c/(8 d M)` (`L = 3`, with `M` the maximal shifted entry), all entries lie in `(0,1)`, the equalities of power sums through order `L` persist, the maxima remain distinct, and Theorem A yields blind pairs of rank `3` and `4` respectively. The `L = 1` Thue-Morse pair already has rank `2 = L + 1`; see Section 6 for the lower bound proving these ranks are minimal.

---

## 4. Theorem C: full-budget, positivity, zero-flux, equal-rank and cubic robustness

**Theorem C1 (`PROVED`).** In the setting of Theorem A with twins `A, B` produced by Theorem B1 (or by the ideal PTE pairs of Section 3.2), both operators satisfy for all integers `T >= 1`:

```
X_T <= c/4 < c,      r_k(T) >= 1 - c/2 > r_min   for all k != 0,
p_0(T) > p_e(T)      for every nonzero sector e and every T >= 1,
```

every active eigenvalue lies strictly in `(0,1)`, and `1` is the unique Perron eigenvalue. In particular both operators satisfy the full trace budget `X_T <= c` at every time, all LP hypotheses at every time, and strict zero-flux dominance at every time, while maintaining the opposite gap ordering of `R^A` and `R^B`.

*Proof.* Let `T >= 1`. In either operator `R^A` or `R^B`, the only nonzero sector traces are `Z_e(T)` and `Z_f(T)`, each bounded by `d * (r_L N)^T`. Since `r_L N = c/(8d)` and `0 < r_L N < 1`, we have `(r_L N)^T <= r_L N`, hence

```
Z_e(T) + Z_f(T) <= 2 d * r_L N = 2d * c/(8d) = c/4.
```

Therefore `Z(T) = 1 + Z_e(T) + Z_f(T) <= 1 + c/4`. Using `log(1+u) <= u` for `u >= 0`,

```
X_T = log Z(T) <= Z(T) - 1 <= c/4 < c.
```

The flux probability obeys `p_flux(T) := sum_{g != 0} Z_g(T)/Z(T) <= c/4`. For every `k != 0`, the Walsh identity gives `1 - r_k(T) = 2 sum_{g : g.k = 1} p_g(T) <= 2 p_flux(T) <= c/2`, so `r_k(T) >= 1 - c/2 = 0.99993896484375`. To compare with `r_min = (1 - delta)/(1 + delta) = 1 - 2 delta/(1+delta)` where `delta = e^c - 1`, it suffices to show `c/2 < 2 delta/(1+delta)`, equivalently `c(1+delta) < 4 delta`, equivalently `(4 - c) e^c > 4`. This follows from `e^c > 1 + c` (strict for `c > 0`) and `(4 - c)(1 + c) = 4 + 3c - c^2 > 4` for `0 < c < 3`; `c = 1/8192` satisfies this. Hence `r_k(T) >= 1 - c/2 > r_min` for all `T >= 1` and all `k != 0`.

Zero-flux dominance follows from `p_0(T) = 1 - p_flux(T) >= 1 - c/4 > 1/2` while every individual `p_g(T) <= p_flux(T) <= c/4 < 1/2`. Finally every atom of `A` or `B` is at least `r_L > 0` and at most `r_L N = c/(8d) < 1`, so all active eigenvalues lie strictly in `(0,1)`. `square`

**Theorem C2 (cubic-symmetric variant; `PROVED`).** Let `S_3` act on `K = Z_2^3` by coordinate permutations, with orbits `O_1 = {100, 010, 001}` (size 3), `O_2 = {110, 101, 011}` (size 3), and `O_3 = {111}` (size 1). Fix `L >= 1` and use the smaller scale `r_L^cub = c/(16 d N) = 2^{-(18+2L)}`, giving distinguished multisets `A_L^cub, B_L^cub`. Define diagonal block operators by

```
R^A_0 = [1],  R^A_g = diag(A_L^cub) for all g in O_1,  R^A_111 = diag(B_L^cub),
R^B_0 = [1],  R^B_g = diag(B_L^cub) for all g in O_1,  R^B_111 = diag(A_L^cub),
R^A_g = R^B_g = [0] for g in O_2.
```

Both operators are invariant under the `S_3` coordinate action (the spectra are constant on each orbit), reflection positive, with a simple Perron eigenvalue `1` in the trivial sector. They satisfy:

1. `O_L(R^A) = O_L(R^B)` exactly.
2. The gap ordering of every axial-orbit sector `g in O_1` versus the body-diagonal sector `111` is opposite in `R^A` and `R^B`.
3. `X_T <= c/4 < c`, `r_k(T) >= 1 - c/2 > r_min`, and `p_0(T) > p_g(T)` hold for all `T >= 1` and all nonzero `g`.

*Proof.* At time `T`, the nonzero sector trace sum is `3 s_T(A_L^cub) + s_T(B_L^cub) <= 4 d * r_L^cub N = 4d * c/(16d) = c/4`. The same arguments as in Theorem C1 give the budget, twist and dominance bounds. For `T <= L`, `s_T(A_L^cub) = s_T(B_L^cub)`, so all three axial sectors and the body sector carry the common trace `s_T(A_L^cub) = s_T(B_L^cub)` in both operators; the `O_2` traces vanish in both. Hence all sector traces and all `r_k(T)` agree for `T <= L`. Gap order: in `R^A` an axial sector has maximum `max(A_L^cub)` and sector `111` has maximum `max(B_L^cub)`; in `R^B` they are exchanged. `square`

The cubic variant shows that even exact cubic symmetry of the box (which forces equal traces on weight orbits) plus the full budget and positivity does not restore finite-depth identifiability: the ordering of the weight-1 orbit gap versus the weight-3 gap remains undecidable from any finite window.

---

## 5. Theorem D: strictly entrywise-positive symmetric group-circulant lift

The diagonal block witnesses are reflection positive but not entrywise positive in the group basis. The following lift places the same blindness in the strictly entrywise-positive symmetric convolution class previously used for genuine thermal switching witnesses.

Let `G = K x Z_2^L = Z_2^{3+L}`, of order `N_G = 2^{3+L} = 8d` with `d = 2^L`. Characters of `G` are indexed by pairs `(e,s) in K x Z_2^L`, with `chi_{e,s}(x,t) = (-1)^{e.x + s.t}`. A symmetric group-circulant kernel is `R_{u,v} = k(u + v)` with `k(g) = k(-g)`; since `G` has exponent two, symmetry is automatic from `k` taking real values, and its eigenvalues are the Fourier coefficients `lambda_{e,s} = sum_g k(g) chi_{e,s}(g)`. A nonnegative eigenvalue table `(lambda_{e,s})` with `lambda_{0,0} = 1` defines a symmetric positive semidefinite row-stochastic convolution kernel by inverse Fourier transform

```
k(g) = N_G^{-1} sum_{e,s} lambda_{e,s} chi_{e,s}(g),
```

with centre-twist traces `Z_e(T) = sum_{s in Z_2^L} lambda_{e,s}^T` (sector `e` is the span of the `d` characters `(e,s)`, `s in Z_2^L`).

**Theorem D (`PROVED` family; exact rational verified for `L = 1..5`).** Fix `L >= 1`, twin multisets `A, B` from Theorem B1 (size `d = 2^L`), and distinct nonzero sectors `e, f in K \ {0}`. Define eigenvalue tables `lambda^A_{e,s}` by

```
lambda^A_{0,0} = 1,   lambda^A_{0,s} = 0 for s != 0,
(lambda^A_{e,s})_{s in Z_2^L} = A,   (lambda^A_{f,s})_{s in Z_2^L} = B,
lambda^A_{g,s} = 0 for all g not in {0,e,f} and all s,
```

and define `lambda^B` by exchanging `A` and `B` between sectors `e` and `f`. Let `k^A, k^B` be the inverse Fourier kernels. Then:

1. `k^A, k^B` are symmetric, row-stochastic, strictly entrywise positive rational kernels on `G` (`k(g) > 0` for all `g in G`), strictly positive semidefinite, with full `Z_2^3` centre symmetry and all eight centre sectors of equal dimension `d = 2^L`; the simple Perron eigenvalue `1` lies in the trivial sector.
2. `O_L(R^A) = O_L(R^B)` exactly.
3. The ground-gap order of `e` versus `f` and the eventual dominant nonzero sector are opposite in `R^A` and `R^B`.
4. `X_T <= c/4 < c`, `r_k(T) >= 1 - c/2 > r_min` and `p_0(T) > p_g(T)` hold for all `T >= 1` and all nonzero `g`.

*Proof.* Row-stochasticity follows from `sum_g k(g) = lambda_{0,0} = 1`. Symmetry is automatic on an exponent-two group with real eigenvalue table. Fourier inversion gives the eigenvalue table back, so all eigenvalues are nonnegative and the top eigenvalue `1` is simple (`lambda_{0,0}=1`, all others at most `r_L N = c/(8d) < 1`). Strict entrywise positivity:

```
k(g) = N_G^{-1} ( 1 + sum_{(e,s) != (0,0)} lambda_{e,s} chi_{e,s}(g) )
     >= N_G^{-1} ( 1 - sum_{g != 0} |lambda_{g,s}| )
     >= N_G^{-1} ( 1 - 2 d * c/(8d) )
     =  N_G^{-1} ( 1 - c/4 ) > 0,
```

since the only nonzero non-vacuum eigenvalues are the `d` atoms of `A` and `d` atoms of `B`, each at most `r_L N = c/(8d)`, so their sum is at most `c/4 < 1`. All entries are rational because `A, B` and the characters are rational.

Sector traces from the eigenvalue table are `Z_e^A(T) = sum_s lambda^A_{e,s}^T = s_T(A)` and `Z_f^A(T) = s_T(B)`, and reversed in `B`. For `T <= L`, `s_T(A) = s_T(B)`, so all eight sector traces coincide between `R^A` and `R^B`; Lemma 1 gives `O_L` equality. The gap ordering and eventual dominance follow exactly as in Theorem A because the sector spectra are the same multisets `A, B`. The budget bound: `Z_e(T) + Z_f(T) <= 2 d * (r_L N)^T <= 2d * c/(8d) = c/4`; the remaining estimates are identical to Theorem C1. `square`

The kernel entries and all properties are verified with exact `Fraction` arithmetic for `L = 1, 2, 3, 4, 5` (the smallest entries are `262139/4194304`, `524279/16777216`, `1048559/67108864`, `2097119/268435456`, `4194239/1073741824`, respectively, all strictly positive). The extra `Z_2^L` indices are Fourier-character slots inside each centre sector, not a new spatial symmetry; the two active sectors `e` and `f` carry distinct spectra (distinct maxima), so no symmetry of the kernel exchanges them.

---

## 6. Proposition E: sharp rank lower bound `L+1`

The general Thue-Morse twins use rank `d = 2^L`. The following exact lower bound shows how far this is from minimal and why the ideal pairs at `L = 1, 2, 3` are sharp.

**Proposition E1 (`PROVED`, Newton identities).** Let `R, R'` be two finite-rank reflection-positive centre-graded operators with `O_L(R) = O_L(R')` for some `L >= 1`. If every sector of both operators has rank at most `L` (that is, `d_e(R) <= L` and `d_e(R') <= L` for all `e in K`), then for every sector `e` the eigenvalue multisets of `R_e` and `R'_e` (padded with zeros to length `L`) coincide. Consequently all sector traces agree at all times and all sector ground gaps and their orderings coincide.

*Proof.* By Lemma 1, `O_L` equality implies `Z_e^R(T) = Z_e^{R'}(T)` for all `e` and `T = 1, ..., L`. Fix `e` and pad both sector spectra with zeros to length `L`: `x_1, ..., x_L` (eigenvalues of `R_e` and zeros) and `y_1, ..., y_L` (eigenvalues of `R'_e` and zeros). Their power sums satisfy `p_T = sum_i x_i^T = sum_i y_i^T` for `T = 1, ..., L`. Newton's identities

```
k e_k = sum_{i=1}^k (-1)^{i-1} e_{k-i} p_i,     k = 1, ..., L,   e_0 = 1,
```

determine the elementary symmetric functions `e_1, ..., e_L` rationally from `p_1, ..., p_L`. Hence the characteristic polynomials `prod_{i=1}^L (x - x_i)` and `prod_{i=1}^L (x - y_i)` coincide, so the padded multisets, and therefore the nonzero eigenvalues and the maximum eigenvalue in each sector, coincide. Thus every `E_{e,0}` agrees, as does their ordering. `square`

**Corollary E2 (`PROVED`).** Any pair `R, R'` with `O_L(R) = O_L(R')` and opposite ground-gap ordering for some pair of sectors must satisfy `max_{e} max(d_e(R), d_e(R')) >= L + 1`. In particular, if the two active swapped sectors have common rank `d` in both operators, then `d >= L + 1`. The Thue-Morse construction has `d = 2^L >= L + 1`, and the ideal twins of Section 3.2 attain `d = L + 1` for `L = 1, 2, 3` (`d = 2, 3, 4`), so the bound is sharp at these depths.

The check suite verifies Newton reconstruction exactly for `L = 1..4`, verifies that distinct rank-at-most-`L` spectra are separated by the first `L` moments, and confirms that the Thue-Morse and ideal blind pairs all have rank greater than `L`.

---

## 7. Corollaries and relation to prior finite-volume results

1. **Finite-time thermodynamics cannot see ground-state flux ordering (`PROVED`, class).** In the reflection-positive centre-graded class, for every finite `L`, all exact depth-`L` twisted ratios and neutral excesses (equivalently all sector traces through time `L`) are compatible with opposite orderings of the sector ground gaps and with opposite late-time dominant nonzero sectors. The all-time limit `T -> infinity` is not replaceable by any finite time window. This is the exact finite-depth boundary complementing the prior-wave all-time identifiability theorem (which requires the full infinite table) and the single-snapshot no-go theorems (which are the `L = 1` case).

2. **Robustness to every inherited generic constraint (`PROVED`, class).** The twins of Theorems C and D show that the blindness is not removed by: the full trace budget `X_T <= c` at all times; the LP threshold conditions `r_k(T) >= r_min`; strict zero-flux dominance; positive spectra in `(0,1)`; equal active-sector ranks; cubic (`S_3`) symmetry of the box; or strict entrywise positivity and full centre symmetry of the transfer kernel. Hence no combination of these generic inequalities can close the finite-depth identification problem; only actual-Wilson-specific dynamical input or an infinite time table can.

3. **Switching and dominance blindness (`PROVED`, class).** For any finite observation window `1, ..., L`, there are two strictly positive symmetric group-circulant kernels with identical observables throughout the window, yet different unique eventual dominant nonzero sectors; within the window both have zero-flux dominance and all seven twisted ratios at least `r_min`. Thus finite-window data cannot decide late-time thermal dominance or distinguish symmetry-protected from genuine eventual dominance; earlier single-switch witnesses are the `L`-window visible part of a broader finite-depth blindness.

4. **Relation to inherited results (`QUOTE`/audit, not re-proved here).**
   - Prior-wave sector-moment theorem: `Z_e(T)` is a Hausdorff moment sequence; finite-time sandwiches `-(1/T) log Z_e(T) <= E_{e,0} <= -log(Z_e(T+1)/Z_e(T))`; single-snapshot interval width `log(d_e)/T`; genuine thermal switching witness. The present theorem explains why no finite-time sandwich alone can fix an ordering: the twins share every `Z_e(T)` in the window, so every finite-time inequality among window data is identical for both.
   - Prior-wave single-snapshot and mixed-time ordering results: one snapshot is blind, and the mixed-time trace criterion gives one-sided certificates. The present result shows every finite-depth analog of a trace criterion is necessarily incomplete: no finite-depth criterion can be both sound and complete for gap ordering.
   - Prior-wave all-time twisted-ratio identifiability: the infinite table recovers `E_{e,0}` and bottom multiplicities by `T -> infinity` limits. Together with the present finite-depth no-go, the exact identification cost is infinite time depth: every finite `L` is blind (rank `2^L` suffices, with ideal rank `L+1` at `L <= 3`), while the infinite table is sufficient.
   - Prior-wave strictly positive group-circulant witness and rank-1 obstruction: the group-circulant lift of Section 5 lives in the same strictly positive symmetric class and preserves the blindness, showing that strict entrywise positivity does not help finite-depth identifiability.

---

## 8. Actual 4D SU(2) Wilson scope and missing dynamical input

All exact results above are finite-volume reflection-positive centre-graded transfer algebra and explicit rational block/group-circulant kernels. They are not actual 4D SU(2) Wilson transfer matrices. No actual principal-box value of `z_N`, `r_{k,N}`, `E_{e,0}`, no sector-resolved convergence, no continuum limit, no mass gap, and no Clay-level statement is claimed.

For actual Wilson the consequence is a scope guard: if one is given exact twisted ratios and neutral trace at any finite principal-box time or finite set of times, the finite-depth no-go forbids deducing flux-sector gap ordering from that finite data together with the Walsh identities and generic positivity/budget/symmetry constraints alone. Actual-Wilson dynamics must supply either (i) the exact all-time twisted-ratio table (as in the all-time identifiability theorem), or (ii) an independent sector-resolved/spectral input or dynamical gap bound at the fixed principal box. Actual finite-N Wilson values, sector-resolved convergence, the uniform-in-`N` neutral trace bound `z_N <= A < delta`, twist-defect bounds on a spanning set, and the continuum principal-box gap remain `OPEN`.

---

## 9. Reproducibility and checks

Run `python3 checks.py > checks.log` from this report directory. Pure Python 3 standard library (`fractions`, `decimal`, `itertools`, `math`, `sys`), deterministic, reads no files. Log ends `SUMMARY PASS=217 FAIL=0` / `ALL CHECKS PASSED`.

- **S0 constants:** `c = 1/8192`; `delta = e^c - 1` in `(c, c/(1-c))`; `1 - c/2 > r_min`; exact inequality `(4-c)e^c > 4`.
- **S1 Thue-Morse construction (`L = 1..6`):** equal sizes `2^L`, equal integer power sums `0..L`, separation at `L+1`, maxima `N-1, N-2`; for `L = 1..5` the exact rational block twins with scale `r_L = 2^{-(17+2L)}` are verified for equal sector traces, equal `z_T` and all seven `r_k(T)` through `L`, separation at `L+1`, gap-order reversal, budget bound and explicit `X_T <= c` checks through `L+3`, `r_k(T) >= r_min`, strict zero-flux dominance.
- **S2 ideal Prouhet-Tarry-Escott twins (`L = 2, 3`):** rank `3` and `4` equal-power-sum pairs, exact block twins, all properties including reversal and budget.
- **S3 cubic-symmetric variant (`L = 1..4`):** equal sector traces and `r_k` through `L`, axial-versus-body gap reversal, budget, twist and dominance checks.
- **S4 group-circulant lift (`L = 1..5`):** exact inverse Walsh-Hadamard kernels over `Fraction`, strict entrywise positivity of every entry, row sum `1`, equal sector traces and `r_k` through `L`, `X_T <= c`, and reversed eventual dominant nonzero sector (exact at tested large `T`).
- **S5 rank lower bound:** exact Newton reconstruction for `L = 1..4`, separation of distinct rank-at-most-`L` spectra by first `L` moments, Thue-Morse twin rank `d > L`.
- **S6 corruption controls:** one-atom perturbation detected at `T = 1`; unperturbed pair equal through `L = 3` and separated at `T = 4`; unscaled integer twin violates `X <= c`; deterministic standard-library run.

*End of report.*

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
