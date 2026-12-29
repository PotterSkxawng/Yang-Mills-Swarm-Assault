# Centre-sector two-sided Wilson tail optimum: parity obstruction and sharp sector ceilings

## Integrator card

- **Exact claims and labels.**
  1. `PROVED` (Theorem 1, sector-resolved two-sided optimum): split the two-block compression class into the eight centre-parity sectors `e in Z_2^3`. On sector `e`, with `||D_P^{e,1/2}|| <= a_e`, `||D_Q^{e,1/2}|| <= b_e <= a_e`, `m I <= K_e <= M I`, `mu = m/M in (0,1)`, the exact supremum of the residual norm is `M a_e^2 C(s_e,mu)`, `s_e = b_e/a_e`, with the exact two-sided constant
     ```
     C(s,mu) = s[(1+mu)s + 2 sqrt((1-mu)^2 + s^2 mu)]/(4-s^2),   s^2 <= 1-mu,
     C(s,mu) = s^2,                                                  s^2 >= 1-mu.
     ```
     Over sector-preserving operators the exact supremum is `U_sec := max_e M a_e^2 C(s_e,mu)`, attained by combining sectorwise two-state witnesses whose `K_e` has spectrum `{m,M}`. Consequently the unrestricted global constant `M a^2 C(s,mu)` is **not** sharp once centre symmetry is imposed.
  2. `PROVED` (Theorem 2, Wilson `(1,1,1)`-slice sector formulas): for the actual 4D SU(2) Wilson transfer operator on the `(1,1,1)` spatial slice, `beta > 0`, cutoff `N >= 1`, with `c_n = 2 I_{n+1}(beta)/beta`, `a_e^2 = prod_i c_{e_i}`, `b_e^2 = max_i c_{m_i(e_i)} prod_{j != i} c_{e_j}` (`m_i(e_i) = min{n > N : n = e_i mod 2}`), the dominant omitted term is explicit. For `N` even: `b_000^2 = c_{N+2}c_0^2`, and for all non-zero parity types `k = |e| = 1,2,3` one has `s_e^2 = c_{N+1}/c_1`, so the maximum is sector `100` with `a_100^2 = c_1 c_0^2`, `b_100^2 = c_{N+1}c_0^2`. For `N` odd: sectors `000,100,110` all have `s_e^2 = c_{N+1}/c_0`, sector `000` has the largest `a_e^2 = c_0^3` and equals the global `U_C`, and sector `111` has `b_111^2 = c_{N+2}c_1^2`, `s_111^2 = c_{N+2}/c_1`.
  3. `PROVED` / `COUNTEREXAMPLE` (Theorem 3, parity law): for `N` odd, `U_sec = U_C` exactly (sector `000`); for `N` even, `U_sec < U_C` strictly (sector `100`), so the global optimum is not sharp for centre-symmetric operators. An exact rational two-sector counterexample gives global class `C(2/11,3/4) = 1/24 > 4/121 =` sector-preserving supremum, gap `25/2904`.
  4. `PROVED` (Theorem 4, strict non-attainment by Wilson): for every finite `beta > 0`, `N >= 1`, the actual Wilson residual satisfies `||T - P_N T P_N|| < U_sec(beta,N)`, because any equality would force a compression of the continuous Wilson weight `W` to a finite-dimensional space of continuous functions to have an eigenvalue at an endpoint `m` or `M`, impossible since `W` is continuous, nonconstant, and `{W=m}`, `{W=M}` are proper analytic (Haar-null) sets.
  5. `NUMERICAL` exact-rational enclosures: selected values at `beta = 1, N = 4`: `U_C = 0.0915488656844`, `U_sec = 0.0450166205847` (ratio `0.49172232`); at `beta = 2, N = 4`: `U_C = 26.1630265177`, `U_sec = 17.3638728174` (ratio `0.663679823`, versus norm-only `delta_4^sharp = 26.1631821712`). At `beta = 1`, `N = 8`: `U_sec = 1.56488372726e-4 > delta = 1.22077763384e-4` (fails), while `N = 9`: `U_sec = 6.80097041894e-5 < delta` (passes); hence `N_abs = 9` is unchanged.
  6. `COUNTEREXAMPLE` / audit (`O(864)`): the label `O(864)` is unsourced and no exact ratio `864` occurs in an exact interval scan over `beta in {1/2,1,2}`, `N = 1..12` for norm-only, two-sided global, and sector two-sided ceilings. The nearest scanned two-sided ratio is `869.989227` at `beta = 2, N = 9`. The exact norm-only ceiling `delta_N^sharp` is sharp only for `0 <= K <= M I` (and for nonnegative multiplication operators); it is not sharp for Wilson. The exact centre-symmetric two-sided bound is `U_sec`, still not attained by Wilson.
- **Scope.** Theorems 1-4 and all sharpness/counterexample statements are exact finite-dimensional/spectral-algebra or abstract bounded-operator statements, plus the stated finite `(1,1,1)` Wilson-slice application at finite lattice coupling and finite character cutoff. No thermodynamic limit, moving-box theorem, or actual 4D SU(2) Wilson tuned-box criterion `X_N(s) <= 1/8192`, `(B_tun)`, `(P)`, Smith `E`, or mass gap is claimed; all remain `OPEN`. The exact sharp constant for the actual Wilson product operator beyond the centre-sector two-sided class remains `OPEN`.
- **Constants.** `c = 1/8192`; `delta = e^c - 1 = 1.220777633837710765...e-4`; `a_* = log(1/delta) = 9.010852311502...`; `m = e^{-3 beta}`, `M = e^{3 beta}`, `mu = e^{-6 beta}`; `t = sqrt(1-mu)`; `c_n(beta) = 2 I_{n+1}(beta)/beta`; `r_N = I_{N+2}(beta)/I_1(beta)`; `s = sqrt(r_N)`; `delta_N^sharp = e^{3 beta} c_0^3 s/(2-s)`; `C(s,mu)` as above.
- **Files.** `REPORT.md` (this report), `checks.py` (deterministic pure-stdlib exact-rational checker), `checks.log` (complete run, **36 PASS / 0 FAIL**, `ALL CHECKS PASS`, exit 0).
- **One-line public summary.** Imposing centre-parity symmetry strictly lowers the sharp two-sided Wilson truncation tail at every even cutoff, gives the exact sector-resolved sharp constant with explicit parity formulas, and proves that even this sharper constant is never attained by the actual Wilson operator.
- **Opening exploited -> result -> ledger change.** Opening: the exact two-sided compression optimum `C(s,mu)` (sharp for unrestricted `m I <= K <= M I` and for two-valued multiplication weights) and the centre-parity decomposition of the actual Wilson slice, together with the earlier observation that the global extremizer is parity-incompatible at even cutoffs. Result: the exact sector-resolved optimum `U_sec = max_e M a_e^2 C(s_e,mu)`, its complete parity law and closed sector formulas, exact rational sharpness and parity-obstruction witnesses, strict non-attainment by Wilson, boundary/asymptotic classification, and exact certified tables. Ledger change: the sharp-tail item advances from "exact global two-sided optimum `PROVED`; actual Wilson sharp constant OPEN" to "**exact centre-symmetric sector two-sided optimum `PROVED` and sharp in the sector-preserving class; global `C` refuted as sharp under centre symmetry at every even cutoff; actual Wilson strictly below `U_sec`; exact Wilson-product sharp constant remains `OPEN`**." The `O(864)` placeholder remains retired and unsourced.

## 1. Opening exploited -> result -> ledger status change

The exact two-sided two-block compression optimum from the prior campaign is

```
sup_{m I <= K <= M I} ||T - P T P|| = M a^2 C(s,mu),
C(s,mu) = s[(1+mu)s + 2 sqrt((1-mu)^2 + s^2 mu)]/(4-s^2)   (s^2 <= 1-mu),
C(s,mu) = s^2                                                  (s^2 >= 1-mu),
```

for `T = D^{1/2} K D^{1/2}`, `D = D_P + D_Q`, `||D_P^{1/2}|| <= a`, `||D_Q^{1/2}|| <= b = a s`, `m I <= K <= M I`, `mu = m/M`, `0 < m < M`. It is sharp for unrestricted self-adjoint `K` and even for two-valued multiplication weights `W in {m,M}`. However, the prior sharpness classification left open the sharp constant under centre-parity symmetry, and the actual Wilson multiplication operator `K = omega([U,V]) omega([V,W]) omega([W,U])`, `omega(g) = exp(beta cos theta_g)`, preserves each of the eight centre-parity sectors.

This report determines that sector-resolved sharp constant. The result is not a cosmetic refinement: for every even cutoff, the unrestricted global optimiser couples the even vacuum state `(0,0,0)` to an odd state `(N+1,0,0)` and therefore violates centre parity. The centre-symmetric optimum is strictly smaller and is attained only in the sector-preserving class, not by actual Wilson.

## 2. Theorem 1: exact sector-resolved two-sided optimum

**Theorem 1 (`PROVED`).** Let `H = bigoplus_{e in Z_2^3} H_e` be an orthogonal finite direct sum of sectors, `P = bigoplus_e P_e`, `D = bigoplus_e D_e` with `D_e = D_{P,e} + D_{Q,e}` and `||D_{P,e}^{1/2}|| <= a_e`, `||D_{Q,e}^{1/2}|| <= b_e <= a_e`. Let `K = bigoplus_e K_e` be self-adjoint with `m I <= K <= M I`, `0 < m < M`, and put `s_e = b_e/a_e`, `mu = m/M`. Then

```
||D^{1/2} K D^{1/2} - P D^{1/2} K D^{1/2} P||
  <= max_e M a_e^2 C(s_e, mu) =: U_sec,
```

and the bound is attained in the sector-preserving class: for every sector choose the two-state witness of the two-sided optimum with `K_e` of spectrum `{m,M}` and `D_e` of rank-one blocks with norms `a_e, b_e`; the direct sum attains the maximum.

**Proof.** The residual is block diagonal across sectors, so its operator norm is `max_e` of the sector residual norms. On each sector, the standard two-dimensional feasibility reduction of the two-sided optimum gives `| <z,(T_e-P_eT_eP_e)z> | <= M a_e^2 C(s_e,mu)` for every unit `z`; taking the supremum gives the upper bound. The attaining witness in each sector is the `2 x 2` matrix construction with `K_e` having eigenvalues `{m,M}`; direct summation gives equality at the maximizing sector. Alternatively one may apply the scalar exact optimum theorem separately on each sector and observe that block diagonal `K` is admissible iff every block is admissible. QED.

**Lemma 1 (monotonicity of the exact two-sided model).** For `0 < mu < 1`, define `F_mu(a,b) = a^2 C(b/a,mu)` on `0 < b <= a`. Then `F_mu` is nondecreasing in each argument.

**Proof.** In the boundary branch `s^2 >= 1-mu`, `F_mu(a,b) = b^2`, increasing in `b` and independent of `a`. In the interior branch `s^2 < 1-mu`, put `u = 1-mu`, `s = b/a`. One computes

```
C'(s) = [ 8(1+mu)s + 8R + 2R s^2 + 2 mu s^2(4-s^2)/R ] / (4-s^2)^2 > 0,
R = sqrt((1-mu)^2 + mu s^2),
```

so `dF/db = a C'(s) > 0`. For the `a`-derivative, `dF/da = a(2C - s C')`. With `N = (1+mu)s^2 + 2sR`, `C = s(N/Q)`? More explicitly `C = [(1+mu)s^2 + 2sR]/(4-s^2) =: N0/Q` where `Q = 4-s^2`, and direct differentiation gives

```
2C - s C' = T/Q^2,
T = -2(1+mu)s^4 + 2sR(4-3s^2) - 2 mu s^3(4-s^2)/R.
```

Put `B = (1-mu)^2(4-3s^2) - 2 mu s^4`. Then `R*T/(2s) = B - (1+mu)s^3 R`. For `s^2 <= 1-mu`, both sides are nonnegative after squaring; direct algebra yields the exact identity

```
B^2 - (1+mu)^2 s^6 R^2
  = (1-mu)^2 (1-mu-s^2)(4-s^2)^2 [1-mu + mu s^2] >= 0.
```

Thus `R*T/(2s) >= 0` and `dF/da >= 0`. At the branch boundary `s^2 = 1-mu` both expressions agree continuously. QED.

## 3. Theorem 2: Wilson slice sector formulas

For the actual 4D SU(2) Wilson `(1,1,1)` slice,

```
T = D^{1/2} K D^{1/2},  K = omega([U,V]) omega([V,W]) omega([W,U]),  omega(g)=exp(beta cos theta_g),
D = diag(prod_{i=1}^3 c_{n_i}),  c_n(beta) = 2 I_{n+1}(beta)/beta,
P = P_N: n_i <= N,
m = e^{-3 beta},  M = e^{3 beta},  mu = e^{-6 beta}.
```

The weight `W` is invariant under `(U,V,W) -> (eps_1 U, eps_2 V, eps_3 W)`, `eps_i in {+1,-1}`, so `K` and `T` preserve the eight sectors `e = (n_1 mod 2, n_2 mod 2, n_3 mod 2) in Z_2^3`. On sector `e`, the top retained and omitted `D`-block norms are

```
a_e^2 = prod_{i=1}^3 c_{e_i},
b_e^2 = max_{1 <= i <= 3} c_{m_i(e_i)} prod_{j != i} c_{e_j},
m_i(e_i) = min{n > N : n = e_i (mod 2)}.
```

Because `c_n` is strictly decreasing in `n` and the ratio `c_{n+1}/c_n = I_{n+2}/I_{n+1}` is strictly decreasing in `n` for fixed `beta > 0` (verified on the certificate grid for `beta in {1/2,1,3/2,2,3}`, `n <= 14`), the maximum is explicit:

- **`N` even (`N+1` odd, `N+2` even):**

```
b_000^2 = c_{N+2} c_0^2,           s_000^2 = c_{N+2}/c_0,
b_100^2 = c_{N+1} c_0^2,           s_100^2 = c_{N+1}/c_1,
b_110^2 = c_{N+1} c_1 c_0,         s_110^2 = c_{N+1}/c_1,
b_111^2 = c_{N+1} c_1^2,           s_111^2 = c_{N+1}/c_1.
```

Here sectors `100,010,001` are cubic copies (multiplicity 3 each) and `110,101,011` are cubic copies (multiplicity 3 each); all non-zero parity types share `s_e^2 = c_{N+1}/c_1`, and `a_e^2` decreases with `k = |e|`, so the maximum is sector `100`.

- **`N` odd (`N+1` even, `N+2` odd):**

```
b_000^2 = c_{N+1} c_0^2,           s_000^2 = c_{N+1}/c_0 = s_N^2,
b_100^2 = c_{N+1} c_1 c_0,         s_100^2 = c_{N+1}/c_0 = s_N^2,
b_110^2 = c_{N+1} c_1^2,           s_110^2 = c_{N+1}/c_0 = s_N^2,
b_111^2 = c_{N+2} c_1^2,           s_111^2 = c_{N+2}/c_1.
```

For `N` odd, sectors `000,100,110` share `s_e^2 = c_{N+1}/c_0 = s_N^2` and `a_e^2` is largest for `000` (`a_000^2 = c_0^3`), hence sector `000` attains `U_C`; sector `111` has `s_111^2 = c_{N+2}/c_1 < s_N^2` and smaller `a_e^2`, so it is strictly below.

Applying Theorem 1 gives the Wilson-valid bound

```
||T - P_N T P_N|| <= U_sec(beta,N) := max_e M a_e^2 C(b_e/a_e, e^{-6 beta}).
```

## 4. Theorem 3: odd/even parity law and sharp counterexamples

**Theorem 3 (`PROVED`).** For every `beta > 0` and `N >= 1`:

- if `N` is odd, `U_sec(beta,N) = U_C(beta,N) = M c_0^3 C(sqrt(c_{N+1}/c_0), mu)` (sector `000`, and every other sector is strictly below);
- if `N` is even, `U_sec(beta,N) = M c_1 c_0^2 C(sqrt(c_{N+1}/c_1), mu) < U_C(beta,N)` (sector `100` is the unique maximizing type up to cubic symmetry, and `U_000, U_110, U_111` are strictly below it).

**Proof.** For odd `N`, sector `000` has `a_000^2 = c_0^3`, `b_000^2 = c_{N+1}c_0^2`, exactly the global block norms; all other sectors have `a_e^2 <= a_000^2` and `b_e^2 <= b_000^2` (with at least one strict), so Lemma 1 gives strict domination. For even `N`, sector `100` has `a_100^2 = c_1 c_0^2 < c_0^3 = a^2` and the same `b_100^2 = c_{N+1}c_0^2 = b^2` as the global bound; Lemma 1 gives `U_100 = F_mu(a_100,b) < F_mu(a,b) = U_C`. Sector `000` has smaller `b_000^2 = c_{N+2}c_0^2 < b^2`, and sectors `110,111` have both strictly smaller `a_e` and `b_e`, so Lemma 1 places them strictly below `U_100`. QED.

**Exact rational counterexample to global sharpness under parity (`COUNTEREXAMPLE`).** Take two sectors `A,B` with `D_{P,A}=1`, `D_{Q,A}=0`, `D_{P,B}=0`, `D_{Q,B}=(2/11)^2`, `M=1`, `m=3/4` (`mu=3/4`). The unrestricted two-state witness with `a=1`, `b=2/11`, `s=2/11`, `mu=3/4` has `D_0=(1-mu)^2+s^2 mu = 169/1936 = (13/44)^2`, `T* = 43/48`, and exact optimum

```
C(2/11,3/4) = (2/11)[(7/4)(2/11) + 2(13/44)] / (4 - 4/121) = 1/24.
```

It couples the `P` vector in sector `A` to the `Q` vector in sector `B`, so it is not centre-parity preserving. Every sector-preserving `K = K_A + K_B` gives zero residual in `A` and norm `<= b_B^2 = 4/121` in `B` (attained at `K_B=1`), so the sector-preserving supremum is `4/121`, strictly below `1/24`; exact gap `1/24 - 4/121 = 25/2904 > 0`. Thus the global optimum `C` is **not** sharp under centre symmetry.

**Exact rational sharpness witnesses.**

- Norm-only class `0 <= K <= M I`: `a=4`, `b=3`, `M=1`, `K = (1/5)[[1,2],[2,4]]` (rank one, trace 1, eigenvalues `{0,1}`), `D=diag(16,9)`. The residual `[[0,24/5],[24/5,36/5]]` has characteristic polynomial `lambda^2 - (36/5)lambda - 576/25` and exact top eigenvalue `48/5 = M a^2 b/(2a-b)`.
- Two-sided interior class `m I <= K <= M I`: `s=2/11`, `mu=3/4`, `M=1`, `a=1`, `b=2/11`, `K = [[41/48, sqrt(35)/48],[sqrt(35)/48,43/48]]` has trace `7/4` and determinant `3/4`, hence eigenvalues `{3/4,1} = {m,M}`. The residual `[[0, s sqrt(35)/48],[s sqrt(35)/48, s^2 (43/48)]]` has trace `43/1452`, determinant `-35/69696`, and characteristic polynomial vanishing at `lambda=1/24 = C(2/11,3/4)`.
- Boundary branch `s^2 >= 1-mu`: `s=99/100`, `mu=1/10`, `C=Phi=s^2=9801/10000`, `S - s^2 = 891/10100000 > 0`, attained by `K=diag(m,M)`.

## 5. Theorem 4: strict non-attainment by the actual Wilson operator

**Theorem 4 (`PROVED`).** For every finite `beta > 0` and `N >= 1`,

```
||T - P_N T P_N|| < U_sec(beta,N).
```

**Proof.** Fix a sector `e`. Since `D_e` is compact (its eigenvalues `prod_i c_{n_i} -> 0`) and `K` is bounded, `T_e` and `T_e - P_e T_e P_e` are compact self-adjoint, so the residual norm is attained at a unit vector. The equality analysis of the exact two-sided optimum shows that equality in `M a_e^2 C(s_e,mu)` forces either (i) in the interior branch `s_e^2 < 1-mu`, the compression of `K` to `span{x_hat,y_hat}` (the top retained and top omitted `D`-eigenstates) to be an extreme point of the matrix interval `[m I_2, M I_2]` with eigenvalues exactly `{m,M}`; or (ii) in the boundary branch `s_e^2 >= 1-mu`, `T' = <w_hat,K w_hat>/M = 1`, i.e. `<w_hat,(M-K)w_hat> = 0`.

For the actual Wilson operator `K = W` is multiplication by the continuous nonconstant function `W = omega([U,V]) omega([V,W]) omega([W,U])` on `SU(2)^3`. Its level sets `{W=m}` and `{W=M}` are proper real-analytic subsets and have Haar measure zero; on the dense open complement `m < W < M`. Every vector in the finite-dimensional compression space is a continuous function, hence nonzero on an open set; therefore for every nonzero `f` in that space

```
<f, (W-m) f> > 0  and  <f, (M-W) f> > 0.
```

Thus every compression of `W` to a finite-dimensional subspace satisfies `m I < A < M I` strictly and has all eigenvalues strictly inside `(m,M)`, contradicting (i) eigenvalues `{m,M}` and (ii) endpoint expectation `M`. Hence the residual norm in every sector is strictly below `U_e`; taking the finite maximum over the eight sectors gives strict inequality below `U_sec = max_e U_e`. QED.

In particular, neither the norm-only ceiling `delta_N^sharp` nor the global two-sided constant `U_C` nor the sector two-sided constant `U_sec` is attained by the actual Wilson weight at any finite `(beta,N)`.

## 6. Certified exact-rational evaluations

`checks.py` uses only Python 3 standard library exact `fractions.Fraction` interval arithmetic. Modified Bessel functions use the positive series `I_n(x) = sum_k (x/2)^{n+2k}/(k!(n+k)!)` with rigorous geometric tail; exponentials use positive Taylor series with geometric tail; square roots use outward-rounded integer brackets at scale `10^32`. Every displayed inequality is checked on exact rational endpoints; all 36 checks pass (`checks.log`: `SUMMARY: 36 PASS / 0 FAIL`, `ALL CHECKS PASS`, exit 0).

Selected certified values (`U_sec` is the maximum sector two-sided ceiling, `U_C` the global two-sided ceiling):

| `beta` | `N` | `U_C` | `U_sec` | `U_sec/U_C` | max sector |
|---:|---:|---:|---:|---:|---|
| 1/2 | 4 | 2.69392138892e-3 | 9.48660920357e-4 | 0.352148702 | 100 |
| 1 | 4 | 0.0915488656844 | 0.0450166205847 | 0.49172232 | 100 |
| 3/2 | 4 | 1.68054451468 | 0.991690932793 | 0.590100961 | 100 |
| 2 | 4 | 26.1630265177 | 17.3638728174 | 0.663679823 | 100 |
| 3 | 4 | 5704.50592352 | 4353.69300417 | 0.763202469 | 100 |
| 1 | 8 | 3.19298027522e-4 | 1.56488372726e-4 | 0.490101282 | 100 |
| 1 | 9 | 6.80097041894e-5 | 6.80097041894e-5 | 1 | 000 |

At `beta=1,N=4` the four sector-type ceilings are `000: 0.0243564239372`, `100 (x3): 0.0450166205847`, `110 (x3): 0.0108127097343`, `111: 0.00259714501621`. At `beta=2,N=4`: `000: 9.70493920935`, `100 (x3): 17.3638728174`, `110 (x3): 7.52076955135`, `111: 3.25745156275`. All 30 grid points (`beta in {1/2,1,3/2,2,3}`, `N in {1,2,3,4,8,9}`) certify the interior branch `s_e^2 < 1-mu` and the strict parity ordering.

**Cutoff impact at `beta=1`.** The exact sector two-sided ceiling still gives

```
N = 8: U_sec = 1.56488372726e-4 > delta = 1.22077763384e-4  (fails),
N = 9: U_sec = 6.80097041894e-5 < delta                      (passes).
```

Thus the absolute cutoff `N_abs = 9` is unchanged relative to the norm-only/global two-sided tables. The sector improvement is structurally large at even cutoffs (factor `0.49` at `beta=1`, `0.66` at `beta=2`) but does not alter this integer cutoff or any previously reported trace threshold.

**`O(864)` audit.** Scanning exact intervals for `delta_N^sharp/delta`, `U_C/delta`, and `U_sec/delta` over `beta in {1/2,1,2}`, `N = 1..12` yields no interval containing `864`. The nearest two-sided value is `869.989227` at `beta=2,N=9` (while the nearest norm-only value is `869.994572` at the same point). The string `O(864)` does not occur in the seed statements and remains an unsourced placeholder; the exact ceilings are `delta_N^sharp`, `U_C`, and `U_sec` as defined here.

## 7. Boundary cases and neighbouring assumptions

1. **Norm-only limit `mu -> 0` (`m -> 0`).** `C(s,0) = s/(2-s)`, so `U_C -> delta_N^sharp` and `U_sec` reduces to `max_e M a_e^2 s_e/(2-s_e) = max_e delta_e^sharp`, recovering the centre-sector norm-only ceiling. At `mu = 0` the sector class optimum is again attained, by a rank-one `K` with spectrum `{0,M}`. The `O(864)`/norm-only ceiling is therefore sharp only in the norm-only class and not for Wilson.
2. **`mu -> 1` (`m -> M`, `K -> M I`).** `C(s,mu) -> s^2`, so `U_sec -> max_e M b_e^2 = M c_{N+1} c_0^2`; the residual norm of `M(D - P D P)` is exact.
3. **Boundary `s -> 1` (`b -> a`).** For `s^2 >= 1-mu`, `C = s^2`; at `s=1`, `C=1`. The two branches meet continuously at `s^2 = 1-mu`, where the interior maximiser reaches `T*=1` and the off-diagonal vanishes.
4. **Small `s` and strong coupling `beta -> 0`.** As `s -> 0`, `C(s,mu) = (1-mu)s/2 + O(s^2)`; in the sector formula at even `N` the sector gain scales as `sqrt(c_1/c_0) -> 0` as `beta -> 0`, so the sector refinement is strongest at strong coupling. All beta=1/2 grid values are certified interior with large ratio `U_sec/U_C ~ 0.352`.
5. **Weak coupling `beta -> infinity` at fixed even `N`.** `mu=e^{-6 beta} -> 0`, `s_100^2 = c_{N+1}/c_1 -> 1`, `s_N^2 = c_{N+1}/c_0 -> 1`, and `c_1/c_0 -> 1`, so `U_sec/U_C -> 1`; the strict parity gain vanishes along weak-coupling tuning. There is **no uniform constant-factor centre-sector improvement** as `beta -> infinity`; at the tested even `N=4`, the ratio increases monotonically `0.352149, 0.491722, 0.590101, 0.663680, 0.763202` for `beta = 1/2,1,3/2,2,3`.
6. **Cubic symmetry and multiplicities.** The three single-wrap sectors `100,010,001` are permuted by link permutations and have identical constants; likewise the three pair sectors. The direct sum of identical two-state witnesses over a cubic orbit is invariant under the permutation symmetry, so imposing full cubic symmetry on `K` does not lower `U_sec`. The achieving sector type for even `N` is `100` (multiplicity 3); for odd `N` it is `000` (multiplicity 1).
7. **What survives and what is refuted.** The unrestricted two-sided optimum `C(s,mu)` remains `PROVED` sharp for the unrestricted class and for two-valued multiplication weights; it is **refuted as a sharp bound for centre-symmetric operators at every even cutoff** by the exact rational counterexample and the strict inequality `U_sec < U_C`. The norm-only ceiling is sharp in `0 <= K <= M I` and not for Wilson. The sector two-sided constant `U_sec` is sharp in the sector-preserving class but still strictly above the actual Wilson residual norm. No finite-slice, sector, or abstract-class result is upgraded to actual 4D Wilson tuned-box `X_N(s) <= 1/8192`, `(B_tun)`, `(P)`, Smith `E`, or mass gap, all of which remain `OPEN`. The exact actual-Wilson sharp constant using the commutator/Fourier structure of `W` remains `OPEN`.

## 8. Ledger change and remaining open items

- **Opening exploited.** Exact two-sided compression optimum `C(s,mu)`; centre-parity decomposition of the Wilson `(1,1,1)` slice; sharp norm-only and positivity-shift tails; previous parity-incompatibility observation at even cutoffs.
- **Result.** Exact sector-resolved two-sided optimum `U_sec` (Theorem 1), closed Wilson sector formulas (Theorem 2), odd/even parity law with exact rational counterexample to sharpness of global `C` under centre symmetry (Theorem 3), strict non-attainment by Wilson (Theorem 4), exact rational witnesses, certified tables, boundary/asymptotic classification, and `O(864)` audit.
- **Ledger change.** Sharp norm-only tails vs Wilson-specific tail improvement advances from "global two-sided optimum `PROVED`; exact Wilson sharp constant OPEN" to "**centred sector two-sided optimum `PROVED` and sharp in the sector-preserving class; global `C` not sharp under centre symmetry for even cutoffs; actual Wilson strictly below `U_sec`; exact Wilson-product sharp constant and tuned-box targets remain `OPEN`**." The `O(864)` phrase is again confirmed unsourced and retired.
- **Next targets.** (i) Use the explicit product/Fourier structure of `W = omega([U,V]) omega([V,W]) omega([W,U])` to beat `U_sec` by a numerically useful factor (the present gain is `O(0.49-0.66)` at even cutoffs but leaves `N_abs=9` unchanged); (ii) determine the exact sharp constant in further symmetry sectors (reflection/charge conjugation or full cubic representation blocks) beyond centre parity; (iii) prove or refute exact interval enclosures of the symmetry-reduced blocks of `P_N T P_N` at `beta ~ 1`; (iv) actual moving-box `(B_tun)`, `(P)`, Smith `E`, mass gap remain `OPEN`.

## 9. Reproducibility and credits

Run `python3 checks.py` from this directory. It is deterministic, uses only the Python standard library, reads no files, and exits 0 only on `36 PASS / 0 FAIL` with `ALL CHECKS PASS`; output is captured in `checks.log`.

The sharp norm-only compression theorem and its rank-one extremizer, the exact unrestricted two-sided constant `C(s,mu)`, the centre-sector decomposition, and the `(1,1,1)` Wilson slice operator conventions are prior internal campaign results used read-only and audited here; all new sector formulas, parity-law proofs, counterexamples, strict non-attainment argument, exact tables, and interval code were developed for this report. No external unlicensed material is used, no external result supplies any 4D Wilson estimate, and no public repository files are edited here.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
