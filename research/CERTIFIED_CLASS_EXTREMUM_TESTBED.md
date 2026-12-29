# Certified rational bounds for the two-sided Wilson transfer class extremum and a fixed-slice testbed

## Summary

We report deterministic exact-rational and outward-interval computations for the two-sided transfer-operator class `mI <= K <= MI` associated with the finite-box SU(2) Wilson transfer operator `T_D = D^{1/2} K D^{1/2}`, together with an independent replication of a fixed-slice parity-sector testbed. This is a finite-dimensional operator-algebra and finite-slice computation. It does not prove the actual-Wilson fixed-box defect target, any moving principal-box bound, continuum existence, or a mass gap.

## 1. Definitions

On a spatial three-torus of side `L` with `P = 3 L^3` plaquettes, let `D` be the diagonal link-representation operator with decreasing eigenvalues `d_0 >= d_1 >= ... > 0`, `c_n(beta) = 2 I_{n+1}(beta)/beta`, `d_n = prod_e c_{n_e}(beta)`, and `K = prod_p omega(U_p)`, `omega(g) = exp(beta cos theta_g)`. Then `m I <= K <= M I` with `m = e^{-beta P}`, `M = e^{beta P}`. For an admissible gauge-invariant operator `K` put `T_D = D^{1/2} K D^{1/2}` and `X_T = log(Tr(T_D^T)/lambda_max(T_D)^T)`. The class extremum is

```
min_{mI <= K <= MI} X_T = log(1 + e^{-2 beta P T} sum_{i>=1} (d_i/d_0)^T),
```

attained at `K_* = m I + (M-m) P_0` (`P_0` the projector onto the top eigenvector of `D`). The admissible choice `K = m I` gives `X_T = log(1 + sum_{i>=1} (d_i/d_0)^T)`.

For link representation labels `(n_1,n_2,n_3)` (`n=2j`), the gauge-invariant multiplicity is `dim Hom_G(W,W)` with `W = V_{n1} tensor V_{n2} tensor V_{n3}`, i.e. `sum_J mult_J(W)^2`. For `n_i <= 1` this gives `1`, `3`, `6`, `5` for the `(000)`, `(100)`, `(110)`, `(111)` classes (total 15); the full-space link block dimension is `(n+1)^2`.

## 2. Class-extremum table at L=1, beta=1 (certified intervals)

With `c = 1/8192`, `delta = e^c - 1`, and exact gauge-invariant multiplicities plus a rigorous tail bound by the corrected full-space dimension `(n+1)^2`, we obtain:

| `T` | gauge upper exponent `e^{-6T} G_T^{up}` | relation to `delta` | `K=mI` lower exponent `Q_T` | admissible `K=mI` bound |
|---:|---|---|---|---|
| 1 | `30.0497 delta` (full `262.104 delta`) | class infimum `> c` (lower `23.0667 delta > delta`) | `Q_1 = 1.136026834` | `log(1+Q_1) > c` |
| 2 | `0.0100609332 delta` (full `0.04679634 delta`; old `(2n+1)^2` overcount `0.14032982 delta`) | **class infimum `< c`** (attained at `K_*`) | `Q_2 = 0.194010137632` | **`log(1+Q_2) >= 0.177317505 = 1452.585 c`** |
| 3 | `5.3558e-6 delta` (full `2.214e-5 delta`; old overcount `5.346e-5 delta`) | **class infimum `< c`** (attained at `K_*`) | `Q_3 = 0.042737995101` | **`log(1+Q_3) >= 0.041849941 = 342.835 c`** |

At `beta=1`, `T=2` and `T=3`, the class **straddles** `c`: the class infimum is below `c`, while the admissible element `K=mI` is above `c`; hence neither a class-only proof of `X_T > c` nor a class-only proof of `X_T <= c` is valid at this point.

## 3. Certified beta-window phase diagram for the class infimum at L=1

Using monotonicity of `r_n(beta) = I_{n+1}(beta)/I_1(beta)` and interval evaluation on dyadic subintervals:

- `T=2`: class infimum `> c` for every `beta in [3/32, 15/32] = [0.09375, 0.46875]` (lower bound `e^{-12 beta} Q_2(beta) > delta`; at `beta=1/6` the exponent is `5.781 delta`), and class infimum `< c` for every `beta in [9/16, 3/2] = [0.5625, 1.5]` (gauge upper). The crossing boundary therefore lies in the certified bracket `(15/32, 9/16)`.
- `T=3`: class infimum `< c` for every `beta in [3/32, 3/2]` (full corrected upper), and for all `beta > 0` by the known two-sided no-go theorem (whose older upper bound is larger).
- Scope qualification: at `T=2, L=1` the two-sided class is not dead at every coupling; it is alive (infimum `> c`) on the certified low-beta window above. At `L >= 2, T >= 3` and at `T >= 3` on `L=1` it is dead for all `beta > 0`.
- Principal box at `T=2` (`L=4`, 192 links/plaquettes), `beta=1`: the class infimum exponent is `< 1.223e-36 < delta` (conservative outward bound `e^{-768} S_2^{192}`), while the admissible `K=mI` gives `X_2 >= log(1 + 192 r_1^8) >= 0.002124873 = 17.407 c > c` from 192 orthogonal plaquette-loop gauge-invariant states. Hence the class straddles `c` at the principal box `T=2, beta=1` too (a finite-dimensional class statement, not an actual-Wilson trajectory statement).

## 4. Fixed-slice actual-Wilson parity-sector testbed (replication)

On the fixed spatial one-site torus `(1,1,1)` at `beta=1`, the actual untruncated Wilson transfer operator has a four-state compression on `span{1, chi_1(U_1), chi_1(U_2), chi_1(U_3)}` with exact diagonal entries `t000 = c_0^3 e^3 E_000[e^{-2S'}]`, `t100 = c_1 c_0^2 e^3 E_100[e^{-2S'}]`. Using exact rational sphere moments (`k=0..6`) and a degree-6 Chebyshev-Bessel envelope with tail `5.480706e-4`, certified intervals are

```
E000[e^{-2S'}] in [0.176173222, 0.177269363],   E100[e^{-2S'}] in [0.252448108, 0.253544249],
t000 >= 5.110054273685,   t100 >= 1.758811885305,   lambda_max <= U_hi = 6.279606331929,
alpha/U_hi = 0.280083144124,   X_T >= log(1 + 3(alpha/U_hi)^T).
```

This certifies `X_T > 1/8192` for `T=1,2,3,4,5,6,7` on that fixed slice (ratios `4996.3c, 1731.3c, 522.9c, 149.9c, 42.25c, 11.86c, 3.32c`), while the same bound is `0.9306c < c` at `T=8` (the actual `T=8` value is not decided). The exact moments were independently rederived from scratch in a separate run. Moreover the actual Wilson multiplication satisfies `<000|K|000> >= 3.538533749` and `<100|K|100> >= 5.070555791 > 100 e^{-3}`, while `e^{-3} = 0.049787068` and `e^3 = 20.085536923`, showing quantitatively how the actual multiplication structure beats the class lower endpoint on excited parity sectors. This is a fixed `(1,1,1)`, `beta=1` finite-slice statement only.

## 5. Exact rational matrix tests

On `D = diag(1, 1/2, 1/3)`, `m=1/10`, `M=10`, `T=2`, the operator `K_* = diag(10, 1/10, 1/10)` gives exactly `13/360000`, equal to the class formula, while `K = mI` gives `13/36 > 13/360000`. On the 27-point diagonal grid `{1/10, 1/2, 10}^3`, `K_*` is the unique minimiser. A second spectrum `D=diag(1,2/3,1/5,1/11)`, `m=1/7`, `M=7`, `T=3` also satisfies exact attainment. Twelve corruption controls (threshold mutations, tail removal, inflated bounds, swapped multiplicities, sign corruption, wrong extremiser) are all detected.

## 6. Method and scope

All arithmetic uses exact rational numbers with outward-rounded 180-bit dyadic intervals; no floating-point value enters any assertion. The pure-Python checker is deterministic, offline, and standard-library only. The results are finite-dimensional operator-algebra certificates and finite-slice testbeds. The actual-Wilson fixed-box defect target, the moving principal-box transfer bound, exact-shooting continuum limits, mass gap and Clay remain open; no finite/model-class statement here is promoted to an actual-Wilson theorem.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
