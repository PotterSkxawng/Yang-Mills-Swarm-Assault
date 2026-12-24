# Exact two-sided compression constant for the tuned-box Wilson transfer tail

## Integrator card

- **Exact claims and labels.**
  1. `PROVED` (Theorem 1, exact two-sided compression constant): for a two-block operator `T = D^{1/2} K D^{1/2}` with `D = D_P \oplus D_Q \ge 0`, `||D_P^{1/2}|| <= a`, `||D_Q^{1/2}|| <= b = a s` (`0 < s <= 1`), and self-adjoint `K` obeying `m I <= K <= M I` (`0 < m <= M`), put `mu = m/M`, `rho = (1-mu)/(1+mu)`, `t = sqrt(1-mu)`. Then
     ```
     sup_{D,K} ||T - P T P|| = M a^2 C(s,mu),
     C(s,mu) = { 2 s (s + w) / ((1 + rho)(4 - s^2)),  w = sqrt(s^2 + rho^2(4 - s^2)),   if s <= t,
               { s^2,                                                              if s >= t.
     ```
     The supremum is attained in both branches.
  2. `PROVED` / `COUNTEREXAMPLE` (sharpness in the multiplication-operator class): for every `0 < mu < 1`, `0 < s < 1` the constant `C(s,mu)` is already attained when `K` is multiplication by a two-valued function with range `{m,M}` on an `L^2` space and `D` has rank-one blocks. Hence no bound below `M a^2 C(s,mu)` follows from the spectral range `[m,M]` and multiplicativity alone.
  3. `PROVED` (comparison with the previous explicit bound): let `Phi(s,mu) = s(1-mu)/(2 sqrt(1-mu)-s)` for `s <= sqrt(1-mu)` and `Phi(s,mu) = s^2` otherwise. Then `C(s,mu) <= Phi(s,mu)`, with equality iff `s >= t` or `mu = 0` or `s = t`; for `0 < mu < 1` and `0 < s < t` the inequality is strict. In particular the previous bound is exact in the branch `s >= t` and non-sharp in the interior branch `s < t`.
  4. `PROVED` (Wilson `(1,1,1)` slice application, finite volume): with `a = c_0^{3/2}`, `b = a sqrt(r_N)`, `s = sqrt(r_N)`, `c_0 = 2 I_1(beta)/beta`, `r_N = I_{N+2}(beta)/I_1(beta)`, `m = e^{-3 beta}`, `M = e^{3 beta}`, `mu = e^{-6 beta}`,
     ```
     ||T - P_N T P_N|| <= e^{3 beta} c_0^3 C(s, e^{-6 beta})
                        < e^{3 beta} c_0^3 Phi(s, e^{-6 beta})
                        < delta_N^sharp = e^{3 beta} c_0^3 s/(2-s)
     ```
     at every tested pair `(beta,N)` in `{1/2,1,3/2,2,3} x {2,3,4}` (exact rational interval certificates; all 15 pairs have `s < t` and strict disjoint intervals).
  5. `CERTIFIED` / `NUMERICAL`: at the production point `beta=2, N=4`, `delta_4^sharp = 26.1631821712`, previous bound `U_39 = 26.1631030902`, new exact-class bound `U_exact = 26.1630265177`; the gap below `delta_4^sharp` grows from `7.9081e-5` to `1.55654e-4` (extra improvement `7.65725e-5`, relative gain `2.927e-6` over the previous two-sided bound and `5.949e-6` over `delta_4^sharp`). At `beta=1, N=4`: `delta_4^sharp = 0.0917749179453`, `U_39 = 0.0916614638446`, `U_exact = 0.0915488656844` (gap `1.13454e-4` -> `2.26052e-4`). At `beta=1` the first cutoff with the exact two-sided bound below `delta = e^{1/8192}-1` is still `N=9` (`N=8`: `U_exact >= 3.19298e-4 > delta`; `N=9`: `U_exact <= 6.80097e-5 < delta`). No integer truncation threshold in the pinned tables changes.
- **Scope.** Theorem 1 and the sharpness/comparison results are exact finite-dimensional/spectral-algebra theorems for the stated class (`m I <= K <= M I`, and in claim 2 for multiplication operators with range in `[m,M]`). The Wilson application is a finite-spatial-volume `(1,1,1)` slice upper bound at finite lattice coupling. The actual 4D SU(2) Wilson tuned-box target `X_N(s) <= 1/8192`, `(B_tun)`, `(P)`, Smith `E`, and the mass gap remain `OPEN`; the exact sharp constant for the actual Wilson product operator remains `OPEN`.
- **Constants.** `c = 1/8192`; `delta = e^c - 1 = 0.000122077763383771...`; `a_* = log(1/delta) = 9.010852311502157...`; `m = e^{-3 beta}`; `M = e^{3 beta}`; `mu = e^{-6 beta}`; `rho = (1-mu)/(1+mu)`; `t = sqrt(1-mu)`; `A = 4 - s^2`; `w = sqrt(s^2 + rho^2 A)`; `C(s,mu)` as above; `r_N = I_{N+2}(beta)/I_1(beta)`; `s = sqrt(r_N)`; `c_0 = 2 I_1(beta)/beta`.
- **Files.** `REPORT.md` (this report), `checks.py` (pure-stdlib exact rational-interval checker, 60 PASS / 0 FAIL), `checks.log` (complete run log; `ALL CHECKS PASS`, exit 0).
- **One-line public summary.** The non-optimal two-sided compression bound for the Wilson transfer tail is replaced by the exact sharp constant of the full two-sided class, with an explicit multiplication-operator extremizer and certified finite-slice improvements.
- **Opening exploited -> result -> ledger change.** Opening: the explicit two-sided bound `Phi(s,mu)` of the prior report, which was strict but not claimed optimal, and its stated open target "determine the exact two-sided-class optimum". Result: exact constant `C(s,mu)` with proof of the upper bound and attaining witnesses, multiplication-class sharpness, strict comparison `C < Phi` in the interior branch, and exact-interval Wilson-slice evaluations. Ledger change: `C01-L5` advances from "partially decided, exact two-sided optimum OPEN" to the exact two-sided-class optimum `PROVED` and sharp; the prior `Phi` is superseded in the interior branch and remains exact in the boundary branch; the actual-Wilson sharp constant stays `OPEN`. `C01-L1` receives a sharper certified finite-slice tail ceiling (`N_abs=9` and the tested integer budgets unchanged); `C01-L4` receives the same sharper truncation upper bound with no observed integer `T_cert` change.

## 1. Setting and notation

Let `H = H_P \oplus H_Q` orthogonally with `P` the projection onto `H_P`, and `D = D_P \oplus D_Q \ge 0` with `||D_P^{1/2}|| <= a`, `||D_Q^{1/2}|| <= b = a s`, `0 < s <= 1`. Let `K` be self-adjoint on `H` with `0 < m I <= K <= M I`; put `mu = m/M in (0,1]`, `t = sqrt(1-mu)`, and `T = D^{1/2} K D^{1/2}`. The two-block compression residual is `T - P T P`. By scaling `K -> K/M` and `D -> D/a^2`, it suffices to prove the dimensionless case `M = 1`, `a = 1`, `b = s`, `K in [mu I, I]`; general bounds follow by multiplying by `M a^2`.

The prior two-sided bound used the ansatz
```
Phi(s,mu) = { s(1-mu)/(2 t - s),  if s <= t,
            { s^2,                 if s >= t,
```
and satisfied `Phi(s,mu) < s/(2-s)` for every `0 < s < 1`, `0 < mu < 1`. Its derivation was not claimed optimal. We determine the exact supremum in the same class.

## 2. Theorem 1: exact two-sided constant and proof

### 2.1 Reduction to a two-dimensional extremal problem

Take a unit vector `z = (u,v) in H_P \oplus H_Q` and set `x = D_P^{1/2} u in H_P`, `y = D_Q^{1/2} v in H_Q`. Since `T - P T P = D^{1/2} K D^{1/2} - D^{1/2} P K P D^{1/2}` and `K` is self-adjoint,
```
<(T - P T P) z, z> = 2 Re <K x, y> + <K y, y>.
```
Also `r := ||x|| <= ||u||` and `q := ||y|| <= s ||v||` (dimensionless `a=1`, `b=s`), so `r^2 + q^2/s^2 <= 1` when `||u||^2 + ||v||^2 = 1`.

If `y = 0`, the expectation is `0`. If `x = 0`, then `<K y, y> <= ||y||^2 <= s^2`, which is at most `C(s,mu)` (the formula below satisfies `C(s,mu) >= s^2`). Assume `x,y` are both non-zero and write `x = r x_hat`, `y = q y_hat` with unit `x_hat in H_P`, `y_hat in H_Q`. Define the compression
```
K_2 = [[alpha, c], [c*, beta]] = [[<x_hat, K x_hat>, <x_hat, K y_hat>],
                                  [<y_hat, K x_hat>, <y_hat, K y_hat>]].
```
Then `mu I_2 <= K_2 <= I_2` and the expectation equals `2 r q Re c + q^2 beta`.

For fixed `x_hat, y_hat, r, q`, this is a real-linear functional of the `2 x 2` matrix `K_2` over the compact convex matrix interval `[mu I_2, I_2]`. Its extreme points are `K_2 = mu I_2 + (1-mu) Q` with `Q` an orthogonal projection of rank `0`, `1`, or `2`:
- rank `0`: `K_2 = mu I_2`, giving `mu q^2 <= q^2 <= s^2`;
- rank `2`: `K_2 = I_2`, giving `q^2 <= s^2`;
- rank `1`: `Q = w w*` with unit `w = (cos theta e^{i phi}, sin theta)`. Choosing the phase to make `Re c >= 0` gives `beta = mu + (1-mu) sin^2 theta` and `|c| = (1-mu) sin theta cos theta`.

Thus for fixed `r,q` the maximal expectation over `K_2` is
```
E(r,q,u) = q^2 [mu + (1-mu) u] + 2 r q (1-mu) sqrt(u(1-u)),    u = sin^2 theta in [0,1].
```
All coefficients are non-negative, so the maximum over `r^2 + q^2/s^2 <= 1` occurs on the boundary. Put `q = s tau`, `r = sqrt(1-tau^2)` with `0 <= tau <= 1`.

### 2.2 Maximizing over the angle

For fixed `tau`, write `A = s tau`, `B = sqrt(1-tau^2)`, `u = sin^2 theta`. Then
```
E(tau,u) = mu s^2 tau^2 + (1-mu)[ A^2 u + 2 A B sin theta cos theta ]
         = mu s^2 tau^2 + (1-mu)[ A^2/2 + (A/2)(-A cos 2theta + 2 B sin 2theta) ].
```
Maximizing over `2theta` gives `-A cos 2theta + 2B sin 2theta <= sqrt(A^2+4B^2)`, with equality at `(cos 2theta, sin 2theta) = (-A, 2B)/sqrt(A^2+4B^2)`. Therefore
```
max_u E(tau,u) = E(tau) := mu s^2 tau^2 + (1-mu)/2 [ s^2 tau^2 + s tau D(tau) ],
D(tau) = sqrt(4 - (4-s^2) tau^2).
```
Note `D(tau) >= s > 0` on `[0,1]`, and `E(0)=0`, `E(1)=s^2`.

### 2.3 Exact one-variable maximum

Differentiating,
```
E'(tau) = (1+mu) s^2 tau + (1-mu) s (2 - (4-s^2) tau^2) / D(tau).
```
Set `A = 4 - s^2` (so `D^2 = 4 - A tau^2`). The critical point condition `E'(tau)=0` is, after multiplying by `D` and dividing by `s > 0`,
```
(1+mu) s tau D = (1-mu)(A tau^2 - 2).                      (2.1)
```
The right side is positive, so `A tau^2 > 2`. Put `y = tau^2`, `rho = (1-mu)/(1+mu)`, `B = s^2 + rho^2 A`, `w = sqrt(B)`. Squaring (2.1) gives
```
s^2 y (4 - A y) = rho^2 (A y - 2)^2.
```
Expanding as a quadratic in `y` yields
```
A B y^2 - 4 B y + 4 rho^2 = 0,
```
whose discriminant is `16 B (B - A rho^2) = 16 B s^2`. The two roots are
```
y_+ = 2(1 + s/w)/A,       y_- = 2(1 - s/w)/A.
```
The root `y_-` has `A y_- - 2 = -2s/w < 0` and violates the sign condition in (2.1); the only admissible critical point is `y_+`.

The condition `y_+ <= 1` is equivalent to
```
s/w <= A/2 - 1 = (2 - s^2)/2
  <=> w >= 2s/(2-s^2)
  <=> rho >= s^2/(2-s^2)      (using w^2 = s^2 + rho^2 A)
  <=> mu <= 1 - s^2  <=>  s <= t.
```
Hence:
- If `s >= t` (equivalently `mu >= 1-s^2`), then `y_+ >= 1`: `E'` has no zero on `(0,1)`, is positive near `0`, hence positive on `(0,1)`, and the maximum is at `tau = 1`, `E(1) = s^2`.
- If `s <= t`, then `tau_+ = sqrt(y_+) in (0,1]` is the unique critical point; `E'(0)>0` and `E'(1) = 2(s^2 - t^2) <= 0`, so the global maximum is at `tau_+`. At `s=t`, `tau_+=1` and both formulas agree.

It remains to evaluate `E(tau_+)`. At `tau = tau_+`, using `y = 2(1+s/w)/A` and `D^2 = 4 - A y = 2(w-s)/w`, one finds `tau D = 2 rho / w` (because `y D^2 = 4 rho^2/w^2`). Hence, using `1+mu = 2/(1+rho)` and `1-mu = 2 rho/(1+rho)`,
```
E(tau_+) = (1+mu)/2 s^2 y + (1-mu)/2 * s * (tau D)
         = (1+mu)/2 s^2 * 2(1+s/w)/A + (1-mu) s rho / w
         = (2/(1+rho)) [ s^2/A + s^3/(A w) + s rho^2 / w ]
         = (2/(1+rho)) [ s^2/A + (s/(A w))(s^2 + rho^2 A) ]
         = (2/(1+rho)) [ s^2/A + s w/A ]
         = 2 s (s+w) / ((1+rho) A).
```
This is `C(s,mu)` in the interior branch. Together with the boundary branch this proves the upper bound `||T-PTP|| <= M a^2 C(s,mu)`.

### 2.4 Attainment (sharpness)

Dimensionless `M=a=1`, `b=s`.

**Boundary branch `s >= t`.** Take `H_P = span{e}`, `H_Q = span{f}`, `D_P = 1`, `D_Q = s^2`, and `K = I`. Then `T - PTP = diag(0,s^2)`, whose norm is `s^2 = C(s,mu)`. Equivalently `K=MI` in general scales.

**Interior branch `s < t`.** Let `theta` attain the maximum over `u` in Section 2.2 at `tau = tau_+`, i.e. `u = sin^2 theta = (1 + A_tau / sqrt(A_tau^2 + 4 B_tau^2))/2` with `A_tau = s tau_+`, `B_tau = sqrt(1 - tau_+^2)`, and take `cos theta, sin theta > 0`. On the abstract measure space `A \sqcup A^c` with unit vectors `f in L^2(A)`, `g in L^2(A^c)`, set
```
W = 1 on A,   W = mu on A^c,
phi = cos theta f + sin theta g,   psi = sin theta f - cos theta g.
```
Then `phi, psi` are orthonormal because `<phi,psi> = cos theta sin theta - sin theta cos theta = 0`, and `||phi||^2 = ||psi||^2 = 1`. The compression of multiplication by `W` to `span{phi,psi}` in the ordered basis `(phi, psi)` is
```
[[mu + (1-mu) cos^2 theta, (1-mu) cos theta sin theta],
 [(1-mu) cos theta sin theta, mu + (1-mu) sin^2 theta]]
```
and multiplication by `W` maps `span{phi,psi}` into itself. Let `H_P = span{phi}`, `H_Q = phi^\perp`, `P = |phi><phi|`, `K` be multiplication by `W`, `D_P = |phi><phi|` (norm `1`), and `D_Q = s^2 |psi><psi|` (norm `s^2` on `H_Q`). Then `T = D^{1/2} K D^{1/2}` is supported on `span{phi,psi}`, and `T - PTP` on this span is
```
R = [[0, s k_01], [s k_01, s^2 k_11]],
k_01 = (1-mu) cos theta sin theta,   k_11 = mu + (1-mu) sin^2 theta.
```
Its top eigenvalue is
```
lambda_max(R) = (s^2 k_11 + sqrt(s^4 k_11^2 + 4 s^2 k_01^2))/2,
```
and the maximization over `theta` and `tau` in Section 2.2 shows `lambda_max(R) = E(tau_+) = C(s,mu)`. Thus equality is attained. The same construction works for general `M,a` by `K -> M K`, `D -> a^2 D`.

Because the attaining `K` in this construction is multiplication by the two-valued function `W` with range `{mu,1}` (i.e. `{m,M}` after scaling), the constant is sharp already in the subclass of multiplication operators with range in `[m,M]`. This is the `COUNTEREXAMPLE` component of claim 2: any further reduction of the bound must use more than the two-sided range and multiplicativity.

## 3. Comparison with the previous explicit bound

Recall `Phi(s,mu) = s(1-mu)/(2t-s)` for `s <= t` and `Phi(s,mu) = s^2` for `s >= t`.

In the boundary branch `s >= t`, `C(s,mu) = s^2 = Phi(s,mu)`: the previous bound is exact there. At `mu = 0` (`t=1`), `rho=1`, `w=2`, and the interior formula gives
```
C(s,0) = 2s(s+2)/(2(4-s^2)) = s/(2-s) = Phi(s,0),
```
which is the sharp norm-only constant. At `s=t` (`mu=1-s^2`), both formulas give `s^2 = Phi`.

Now suppose `0 < mu < 1` and `0 < s < t`, so `0 < s < t < 1` and `0 < rho < 1`. Using `t^2 = 1-mu = 2 rho/(1+rho)`, the inequality `C(s,mu) < Phi(s,mu)` is equivalent to
```
(s + w)(2t - s) < rho (4 - s^2).                              (3.1)
```
Put `q = s/t in (0,1)`, so `rho = t^2/(2-t^2)` and
```
w^2 = s^2 + rho^2(4-s^2) = 4 t^2 (t^2 + q^2(1-t^2))/(2-t^2)^2,
w = 2 t z/(2-t^2),   z = sqrt(q^2 + t^2(1-q^2)).
```
Substituting in (3.1) and multiplying by `(2-t^2)/t^2 > 0` gives
```
(2-q)( q(2-t^2) + 2 z ) < 4 - q^2 t^2.
```
The difference right minus left is `2 E` with
```
E = 1 + (1-q)^2 + q(1-q)t^2 - (2-q) z.
```
Let `M_0 = 1 + (1-q)^2 + q(1-q)t^2 > 0`. A direct expansion yields the identity
```
M_0^2 - (2-q)^2 z^2 = (1 - t^2)(1 - q)^2 (4 - q^2 t^2) > 0
```
for `0 < q < 1`, `0 < t < 1`. Hence `M_0 > (2-q) z`, so `E > 0` and (3.1) is strict. This proves claim 3.

Thus the exact constant `C` agrees with `Phi` on the boundary branch `s >= t` (and at `mu=0`, `s=t`) and strictly improves it throughout the interior branch `s < t` whenever `mu > 0`.

## 4. Wilson `(1,1,1)` slice application and certified evaluations

For the 4D SU(2) Wilson `(1,1,1)` slice with character cutoff `N`, the transfer operator is
```
T = D^{1/2} K D^{1/2},
D = diag( prod_{i=1}^3 c_{n_i}(beta) ),   c_n(beta) = 2 I_{n+1}(beta)/beta,
K = omega([U,V]) omega([V,W]) omega([W,U]),   omega(g) = exp(beta cos theta_g).
```
As in the prior sharp-tail result, `||D_P^{1/2}|| <= c_0^{3/2} =: a` with `P = P_N` cutting off `n_i <= N`, `||D_Q^{1/2}|| <= sqrt(c_{N+1} c_0^2) = a s` with
```
r_N = c_{N+1}/c_0 = I_{N+2}(beta)/I_1(beta),   s = sqrt(r_N) in (0,1),
```
and `m I <= K <= M I` with `m = e^{-3 beta}`, `M = e^{3 beta}`, hence `mu = e^{-6 beta}`. Theorem 1 therefore gives the rigorous finite-slice bound
```
||T - P_N T P_N|| <= U_exact(beta,N) := e^{3 beta} c_0(beta)^3 C(s, e^{-6 beta}).
```
Since `Phi(s,mu)` is still a valid bound, `U_exact <= U_39 := e^{3 beta} c_0^3 Phi(s,e^{-6 beta})`, and `U_39 < delta_N^sharp = e^{3 beta} c_0^3 s/(2-s)` is the prior strict two-sided improvement. At every tested pair `(beta,N) in {1/2,1,3/2,2,3} x {2,3,4}`, exact rational interval arithmetic certifies `s < t` and the strict chain
```
U_exact(beta,N) < U_39(beta,N) < delta_N^sharp(beta) .
```

Selected certified enclosures at `N=4` (all interval width `< 10^{-29}` at the working precision; printed rounded):

| `beta` | `N` | `s` | `delta_N^sharp` | `U_39` | `U_exact` |
|---:|---:|---:|---:|---:|---:|
| 1/2 | 4 | 1.1517829e-3 | 2.83490018934e-3 | 2.76346974099e-3 | 2.69392138892e-3 |
| 1 | 4 | 6.3080691e-3 | 9.17749179453e-2 | 9.16614638446e-2 | 9.15488656844e-2 |
| 3/2 | 4 | 1.6515750e-2 | 1.68074850981 | 1.68064565977 | 1.68054451468 |
| 2 | 4 | 3.1717431e-2 | 26.1631821712 | 26.1631030902 | 26.1630265177 |
| 3 | 4 | 7.4059677e-2 | 5704.50600397 | 5704.5059622 | 5704.50592352 |

The production points in detail:

- `beta=1, N=4`: `mu in [0.00247875217667,...]`, `delta_4^sharp in [0.0917749179453,...]`, `U_39 in [0.0916614638446,...]`, `U_exact in [0.0915488656844,...]`. Gap below `delta_4^sharp` grows from `1.13454e-4` to `2.26052e-4`; extra gain over the previous two-sided bound is `1.12598e-4` (relative gain `2.463e-3` over `delta_4^sharp`).
- `beta=2, N=4`: `mu in [6.144212353e-6,...]`, `delta_4^sharp in [26.1631821712,...]`, `U_39 in [26.1631030902,...]`, `U_exact in [26.1630265177,...]`. Gap below `delta_4^sharp` grows from `7.9081e-5` to `1.55654e-4`; extra gain over `U_39` is `7.65725e-5` (`2.927e-6` relative to `U_39`, `5.949e-6` relative to `delta_4^sharp`).

At `beta=1`, direct interval evaluation of `U_exact` confirms:
- `N=8`: `U_exact >= 3.19298e-4 > delta = 1.22078e-4` (still fails);
- `N=9`: `U_exact <= 6.80097e-5 < delta` (passes).

Thus `N_abs=9` is unchanged for the exact two-sided bound. At the production points `beta=3/2, N=4` and `beta=2, N=4`, the relative improvement over `U_39` is `6.018e-5` and `2.927e-6`; since the transfer tail scales like `r_N^T` with `|log r_N| > 6.9` at these points, the corresponding shift in an integer trace-order threshold `T_cert` is below `10^{-4}`, so no certified integer threshold changes.

## 5. What remains open and exact scope

- `C(s,mu)` is the exact supremum of `||T-PTP||` over the full two-sided spectral class `||D_P^{1/2}||<=a`, `||D_Q^{1/2}||<=b`, `mI<=K<=MI`, and it is sharp already for multiplication operators with two-valued symbol in `{m,M}`. Any future improvement on the actual Wilson slice must use the specific product structure of `K = omega([U,V]) omega([V,W]) omega([W,U])` and the specific Wilson diagonal block `D` beyond their two-sided ranges.
- The exact sharp constant for the actual Wilson slice (supremum over the actual `K` and `D`) remains `OPEN`; `U_exact` is an upper bound, not an equality for the Wilson operator.
- Actual 4D SU(2) Wilson principal/post-AF tuned-box `X_N(s)<=1/8192`, `(B_tun)`, `(P)`, Smith `E`, and mass gap remain `OPEN`. No finite-slice or abstract-class result is upgraded to an actual 4D Wilson theorem.

## 6. Opening exploited -> result -> ledger change

- **Opening exploited.** The explicit strict two-sided compression bound `Phi(s,mu)` and its stated open next-wave target: determine the exact optimum in the two-sided class.
- **Result.** Exact constant `C(s,mu)` (Theorem 1) with complete reduction and one-variable maximization proof; explicit attaining witnesses in both branches, the interior one using multiplication by a two-valued `W`; proof that `C=Phi` in the boundary branch and `C<Phi` strictly in the interior branch; exact rational-interval evaluation on the `(1,1,1)` Wilson slice showing `U_exact < U_39 < delta_N^sharp` at all 15 tested `(beta,N)` pairs and no change to `N_abs=9`.
- **Ledger change.**
  - `C01-L5`: exact two-sided-class optimum `PROVED` and sharp (including in the two-valued multiplication subclass); the previous bound `Phi` is superseded in the interior branch and remains exact in the boundary branch; exact actual-Wilson sharp constant remains `OPEN`.
  - `C01-L1`: finite-slice certified upper bound sharpened (`U_exact`); at `beta=2,N=4` the gap below the norm-only sharp ceiling roughly doubles; `N_abs=9` and all tested integer budgets unchanged; actual-Wilson target remains `OPEN`.
  - `C01-L4`: sharper truncation upper bound; no observed integer `T_cert` change.
- **Reproducibility.** `python3 checks.py` runs deterministically, uses only the Python standard library, reads no files and exits 0 with `ALL CHECKS PASS` (60 PASS / 0 FAIL; see `checks.log`). Checker coverage: exact rational branch tests, boundary exact witness, six interior witnesses with interval equality to `C` at width `< 10^{-29}`, 300 deterministic random admissible rank-one `K` samples with zero violations, corruption rejection, 15 Wilson-slice pairs with strict `U_exact < U_39 < delta_N^sharp`, `beta=1 N=8/9` threshold checks, and `T_cert`-shift bounds.
- **Credits.** Prior internal results are used only with attribution: the sharp norm-only two-block compression constant and its extremizer, the `(1,1,1)` Wilson slice transfer operator/constants, and the previous two-sided bound `Phi(s,mu)` and block-class no-go tables. No external unlicensed material is copied; no external result supplies any 4D Wilson estimate.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
