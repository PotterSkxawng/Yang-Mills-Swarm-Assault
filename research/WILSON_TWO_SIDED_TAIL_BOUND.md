# Wilson-specific two-sided compression bound for the tuned-box transfer tail

## Integrator card

- **Exact claims and labels.**
  1. `PROVED` (exact rational interval arithmetic): the sharp norm-only truncation constant on the 4D SU(2) `(1,1,1)` Wilson slice is `delta_N^sharp = e^{3 beta} c_0^3 s/(2-s)`, where `s = sqrt(r_N)`, `r_N = I_{N+2}(beta)/I_1(beta)`, `c_0 = 2 I_1(beta)/beta`.
  2. `PROVED` (Theorem 1): if `m I <= K <= M I` with `0 < m < M`, then the two-block compression error satisfies `||T - PTP|| <= M a^2 Phi(s, mu)` with `mu = m/M`, `s = b/a`, and `Phi` given explicitly below; moreover `M a^2 Phi(s, mu) < delta_N^sharp` for every `0 < s < 1` and `0 < mu < 1` (with `b/a = s`). Applied to the actual Wilson slice `K = omega([U,V]) omega([V,W]) omega([W,U])`, whose range is `[e^{-3 beta}, e^{3 beta}]`, the norm-only ceiling is strictly improved at every finite `beta > 0` and every cutoff `N`.
  3. `PROVED` / `COUNTEREXAMPLE` (sharpness classification): the norm-only constant remains sharp for `0 <= K <= M I` and even for nonnegative multiplication operators on an abstract space (exact two-state witness below). The strict Wilson improvement therefore uses the strict positivity `W >= e^{-3 beta} > 0`, not merely multiplicativity.
  4. `NUMERICAL` non-impact: at `beta = 2, N = 4` the exact intervals give `delta_N^sharp in [26.16318217, 26.16318217]` and improved bound `U in [26.16310309, 26.16310309]` (absolute gap `7.908e-5`, relative gain `3.023e-6`). This does not change `T_cert(2) = 32` or any numerical ceiling; a numerically decisive Wilson-specific tail bound remains `OPEN`.
  5. `PROVED` (Theorem 2, secondary): the gap-density Laplace bound `sum_j e^{-s E_j} <= A s/(s-gamma) exp(-(s-gamma) m)` under `E_j >= m`, `N(E) <= A e^{gamma E}`, `0 <= gamma < s`, is sharp in the measure closure; its sector-resolved refinement is also sharp and strictly beats the coarse total bound by `13.22x` on an explicit two-sector example.
  6. `PROVED` (boundary obstruction, secondary): under finite spectral convergence `(P)_s` alone, a limit `X_cont(s) = c` does not imply `X_N(s) <= c` for all large `N`; a two-level family with `X_N(s) > c` infinitely often is explicit. Thus a strict relative margin `rho > 0` (or a non-oscillation input) is necessary in the consumer chain.
- **Scope.** Theorems 1 and 2 are exact finite-dimensional/spectral-algebra or abstract positive-spectrum statements. The `(1,1,1)` application is a finite-spatial-volume slice statement at finite lattice coupling, not a thermodynamic or continuum limit. The actual 4D SU(2) Wilson tuned-box target `X_N(s) <= 1/8192`, `(B_tun)`, `(P)`, Smith `E`, and the mass gap remain `OPEN`.
- **Constants.** `c = 1/8192`; `delta = e^c - 1 = 1.220777633837711e-4`; `a_* = log(1/delta) = 9.010852311502...`; `M = e^{3 beta}`; `m = e^{-3 beta}`; `mu = e^{-6 beta}`; `t = sqrt(1 - mu)`; `r_N = I_{N+2}(beta)/I_1(beta)`; `s = sqrt(r_N)`; `delta_N^sharp = e^{3 beta} c_0^3 s/(2-s)`; `Phi(s,mu) = s(1-mu)/(2 t - s)` for `s <= t` and `Phi(s,mu) = s^2` for `s >= t`.
- **Files.** `REPORT.md` (this report), `checks.py` (deterministic exact-arithmetic checker), `checks.log` (complete run log, `PASS_CHECKS True`, exit 0).
- **One-line public summary.** A two-sided spectral bound on the Wilson commutator weight strictly improves the sharp norm-only transfer tail at every finite box while the norm-only constant stays sharp in the larger positivity class.
- **Opening exploited -> result -> ledger change.** Opening: the sharp two-block compression theorem with its explicit two-state extremizer for the `(1,1,1)` Wilson slice. Result: strict Wilson-specific improvement from `W > 0` (Theorem 1), exact sharpness classification, and retirement of the unsourced `O(864)` ceiling phrase. Ledger change: `C01-L5` moves from `OPEN` to partially decided (no, the norm-only ceiling is not sharp for the actual Wilson slice at any finite box; exact Wilson sharp constant and numerically useful improvement remain `OPEN`); `C01-L6` gains the sharp gap-density and sector-resolved gap-density theorems; `C01-L8` gains the explicit strict-margin boundary obstruction.

## 1. Opening exploited and exact target dictionary

On the spatial `(1,1,1)` torus the normalized transfer operator is

```
T = D^{1/2} K D^{1/2},
K = omega([U,V]) omega([V,W]) omega([W,U]),   omega(g) = exp(beta cos theta_g),
D = diag( prod_{i=1}^3 c_{n_i} ),              c_n(beta) = 2 I_{n+1}(beta)/beta,
```

on gauge-invariant wavefunctions with link representation labels `n_i >= 0`. Let `P = P_N` be the coordinate cutoff `n_i <= N`, `Q = I - P`, and

```
a = c_0^{3/2},   b = sqrt(c_{N+1} c_0^2) = a s,
s = sqrt(r_N),   r_N = c_{N+1}/c_0 = I_{N+2}(beta)/I_1(beta) in (0,1) for beta > 0.
```

Since `omega(g) = exp(beta cos theta_g)` ranges in `[e^{-beta}, e^beta]`, the Wilson multiplication operator obeys the two-sided spectral bound

```
m I <= K <= M I,    m = e^{-3 beta},    M = e^{3 beta},    mu := m/M = e^{-6 beta} in (0,1).
```

The prior sharp two-block compression theorem assumes only `0 <= K <= M I` and gives

```
||T - P T P|| <= M a^2 b / (2 a - b) = M a^2 s/(2-s) =: delta_N^sharp,
```

with equality attained by a two-state rank-one `K` whose lower spectral bound is `0`. The campaign ledger phrase "O(864) norm-only ceiling" is not present in any seed report; the exact norm-only ceiling is `delta_N^sharp` above (for example `delta_4^sharp(2) = 26.16318217...`, `delta_4^sharp(1) = 0.09177492...`, `delta_4^sharp(1.5) = 1.680749...`, in agreement with the seed table). The audit therefore replaces that unsourced phrase by exact certified constants.

## 2. Theorem 1: sharp two-sided compression bound

**Theorem 1.** Let `H = H_P + H_Q` orthogonally, `P` the projection onto `H_P`, `D = D_P + D_Q >= 0` with `||D_P^{1/2}|| <= a` and `||D_Q^{1/2}|| <= b <= a`. Let `K` be self-adjoint with `m I <= K <= M I` for some `0 < m < M`. Put `T = D^{1/2} K D^{1/2}` and `B = P T P`. Define `s = b/a`, `mu = m/M`, `t = sqrt(1 - mu)`, and

```
Phi(s, mu) = { s (1 - mu) / (2 t - s),   if s <= t,
             { s^2,                       if s >= t.
```

Then

```
||T - B|| <= M a^2 Phi(s, mu) < M a^2 s/(2-s) = M a^2 b/(2a-b)
```

whenever `0 < s < 1` and `0 < mu < 1`.

**Proof.** Let `x = (u,v)` be a unit vector with `u in H_P`, `v in H_Q`. If `w := D_Q^{1/2} v = 0`, then `<(T-B)x,x> = 0`. Otherwise put `r = ||w|| <= b ||v||`, `zeta = r/b in [0,1]`, and `w_hat = w/r in H_Q`. Let `d = <w_hat, K w_hat> in [m,M]`.

For any unit `y in H_P`, consider the `2 x 2` compression `A = [[alpha, c], [c*, d]]` of `K` to `span{y, w_hat}`, where `alpha = <y,Ky> in [m,M]` and `c = <y, K w_hat>`. The matrix `A' = (A - m I)/(M - m)` satisfies `0 <= A' <= I`. Hence, with `u' = (alpha - m)/(M - m)`, `v' = (d - m)/(M - m)`, we have `|c|^2/(M-m)^2 <= min(u' v', (1-u')(1-v'))`. Maximizing the right side over `u' in [0,1]` gives `v'(1-v')` at `u' = 1-v'`. Therefore

```
|c|^2 <= (d - m)(M - d)     for every unit y in H_P,
||P K w_hat|| <= sqrt((d - m)(M - d)).
```

Using the block form `T - B = [[0, D_P^{1/2} K_{PQ} D_Q^{1/2}], [D_Q^{1/2} K_{QP} D_P^{1/2}, D_Q^{1/2} K_{QQ} D_Q^{1/2}]]` and `||u|| <= sqrt(1 - zeta^2)` (because `||v|| >= zeta` and `||u||^2 + ||v||^2 = 1`),

```
|<(T-B)x,x>| <= 2 ||D_P^{1/2} u|| ||P K w_hat|| r + r^2 d
              <= 2 a b ||u|| zeta sqrt((d-m)(M-d)) + b^2 zeta^2 d.
```

Write `d = M T'` with `T' in [mu,1]`. Then `(d-m)(M-d) = M^2 (T'-mu)(1-T')`. With `eta = zeta sqrt(T') in [0,1]`,

```
zeta^2 (1-zeta^2)(T'-mu)(1-T') = eta^2 (1-zeta^2)(1-T')(1 - mu/T')
                                       <= eta^2 (1-eta)^2 (1-mu),
```

using `(1-zeta^2)(1-T') <= (1-eta)^2` (equivalent to `(zeta - sqrt(T'))^2 >= 0`) and `1 - mu/T' <= 1 - mu` for `T' <= 1`. The second term is `b^2 zeta^2 d = b^2 M eta^2`. Hence

```
|<(T-B)x,x>| <= M [ 2 a b sqrt(1-mu) eta(1-eta) + b^2 eta^2 ].
```

Since `T - B` is self-adjoint, take the supremum over unit `x`. Put `b = a s`; the bracket is `a^2 [2 s t eta(1-eta) + s^2 eta^2]` with `t = sqrt(1-mu)`. This concave quadratic in `eta` has vertex `eta_* = t/(2 t - s)`. If `s <= t`, then `eta_* <= 1` and the maximum is `s t^2/(2t-s) = s(1-mu)/(2t-s) = Phi(s,mu)`. If `s >= t`, then `eta_* >= 1` and the maximum on `[0,1]` is at `eta = 1`, giving `s^2 = Phi(s,mu)`. This proves the displayed bound.

For the strict inequality: in the branch `s <= t`, since `s <= t < 1`,

```
2t - s(t+1) >= 2t - t(t+1) = t(1-t) > 0,
```

and `t^2(2-s) < 2t - s` is equivalent to `(t-1)(2t - s(t+1)) < 0`, so `Phi(s,mu) = s t^2/(2t-s) < s/(2-s)`. In the branch `s >= t`, `Phi(s,mu) = s^2 < s/(2-s)` because `s(2-s) < 1` for `0 < s < 1`. QED.

**Application to the Wilson slice.** For `K = omega([U,V]) omega([V,W]) omega([W,U])`, `W` is multiplication by a function with `e^{-3 beta} <= W <= e^{3 beta}`. Thus `m I <= K <= M I` with `m = e^{-3 beta}`, `M = e^{3 beta}`, `mu = e^{-6 beta}`. For every finite `beta > 0` and `N >= 0`, `c_{N+1} < c_0` (modified Bessel functions `I_{n+1}(beta)` are strictly decreasing in `n >= 1`), so `0 < s = sqrt(r_N) < 1`. Theorem 1 therefore gives an explicit strict improvement over the norm-only ceiling:

```
||T - P_N T P_N|| <= e^{3 beta} c_0^3 Phi(s, e^{-6 beta}) < delta_N^sharp.
```

The bound is strictly lower at every finite coupling and cutoff. Equality in the norm-only extremizer is excluded because the extremal rank-one `K` has lowest spectral value `0`, whereas the Wilson weight is bounded below by `e^{-3 beta} > 0`.

## 3. Sharpness classification and counterexample to improvement from multiplicativity alone

The norm-only constant `M a^2 b/(2a-b)` is already sharp for nonnegative multiplication operators, so the Wilson improvement in Theorem 1 is specifically due to strict positivity `K >= m I`, not to multiplicativity of `K`.

Take `a = 1`, `b = 1/3`, `M = 1`, `m = 0`, and `rho = a/(2a-b) = 3/5`, `q^2 = rho(1-rho) = 6/25`. On an abstract space split into a set `A` and its complement, choose orthonormal functions `phi, psi` with `||phi||_{L^2(A)}^2 = 1-rho = 2/5`, `||psi||_{L^2(A)}^2 = rho = 3/5`, and `<phi,psi>_{L^2(A)} = sqrt(rho(1-rho)) = sqrt(6)/5` (take restrictions to `A` collinear with norms `sqrt(2/5)`, `sqrt(3/5)`, and choose the `A`-complement parts of equal norms with opposite signs so that `phi, psi` are globally orthonormal). Let `K = M_W` be multiplication by `W = 1_A` and `P` project onto `span{phi}`, `D = diag(a^2, b^2)`. Then

```
K_2 = [[2/5, sqrt(6)/5], [sqrt(6)/5, 3/5]],
T - B = [[0, sqrt(6)/15], [sqrt(6)/15, 1/15]],
```

whose characteristic polynomial is `lambda^2 - (1/15) lambda - 2/75 = 0`, with largest eigenvalue `1/5 = M a^2 b/(2a-b)` exactly (the other root is `-2/15`). Thus the norm-only ceiling survives the subclass of nonnegative multiplication operators; the strict Theorem 1 bound uses the lower spectral bound `m > 0`.

The exact sharp constant for the actual Wilson `K` (beyond the explicit strict bound `U` of Theorem 1) is not determined here; it remains `OPEN`. Numerically useful Wilson-specific improvements must use more of the commutator-product and Fourier/representation structure than the spectral interval `[e^{-3 beta}, e^{3 beta}]`.

## 4. Certified exact-arithmetic computations

`checks.py` uses only Python integer/Fraction arithmetic: positive Taylor series with geometric remainder for `I_n(beta)` and `exp(q)`, outward-rounded rational intervals for `sqrt`, and explicit branch certification (`s.hi <= t.lo` or `s.lo >= t.hi`). Every interval endpoint is a `Fraction`; no floating point enters a certificate (floats appear only in printed diagnostics). The run log is `checks.log`; the script exits 0 with `PASS_CHECKS True`.

Selected certified rows (all values upper-endpoint enclosures for positive quantities; full 15-row table in `checks.log`):

| beta | N | s = sqrt(r_N) | delta_N^sharp | U_improved | relative gain |
|---:|---:|---:|---:|---:|---:|
| 0.5 | 4 | 1.151783e-3 | 2.834900e-3 | 2.763470e-3 | 2.520e-2 |
| 1.0 | 4 | 6.308069e-3 | 9.177492e-2 | 9.166146e-2 | 1.236e-3 |
| 1.5 | 4 | 1.651575e-2 | 1.680749e+0 | 1.680646e+0 | 6.119e-5 |
| 2.0 | 4 | 3.171743e-2 | 2.616318e+1 | 2.616310e+1 | 3.023e-6 |
| 3.0 | 4 | 7.405968e-2 | 5.704506e+3 | 5.704506e+3 | 7.322e-9 |

All 15 tested `(beta, N)` pairs (`beta in {1/2, 1, 3/2, 2, 3}`, `N in {2,3,4}`) satisfy the exact strict inequality `U.hi < delta_N^sharp.lo`, with `r_N.hi < 1`, `s.hi < 1`. For `beta = 2, N = 4` the exact intervals are

```
r_N in [0.001005995403, 0.001005995403],  s in [0.03171743059, 0.03171743059],
mu in [6.144212353e-6, 6.144212353e-6],   t in [0.9999969279, 0.9999969279],
delta_N^sharp in [26.16318217, 26.16318217], U in [26.16310309, 26.16310309],
absolute gap 7.908e-5, relative gain 3.023e-6.
```

Additional checks in `checks.log`: (i) exact branch-2 rational witness `s = 99/100`, `mu = 1/10` gives `orig = 99/101`, improved `s^2 = 9801/10000`, strict positive gap `9.802e-5`; (ii) the exact two-state multiplication-operator witness has `lambda_max(T-B) = 1/5`; (iii) 400 deterministic random `2 x 2` two-sided matrices `m I <= K <= M I` satisfy the Theorem 1 bound with zero violations.

**Numerical impact.** At the crossover regime used for finite-box trace certificates (`beta = 1.5` and `2.0`, `N = 4`), the relative improvement is only `6.1e-5` and `3.0e-6`. It therefore does not change `T_cert(2) = 32` versus `T_min = 26`, nor any other certified trace threshold. This is an honest `NUMERICAL` limitation of the two-sided spectral bound; a numerically larger Wilson-specific improvement remains an `OPEN` target.

## 5. Secondary sharp/obstruction results

### 5.1 Theorem 2: sharp gap-density Laplace bound

Let `{E_j}_{j>=1}` be a positive spectrum with counting function `N(E) = #{j : E_j <= E}`. Suppose `E_j >= m` for all `j` and `N(E) <= A exp(gamma E)` for all `E >= m`, with `A > 0` and `0 <= gamma < s`. Then

```
S(s) := sum_j exp(-s E_j) <= A s/(s-gamma) exp(-(s-gamma) m).
```

Proof: layer-cake `exp(-s E) = integral_E^infinity s exp(-s t) dt` gives

```
S(s) = integral_0^infinity s exp(-s t) N(t) dt
     <= integral_m^infinity s exp(-s t) A exp(gamma t) dt
     = A s/(s-gamma) exp(-(s-gamma) m).
```

Sharpness in the positive-measure closure: the measure `dN_*(E) = A exp(gamma m) delta_m + gamma A exp(gamma E) 1_{E>m} dE` has counting function `N_*(E) = A exp(gamma E)` for all `E >= m`, is supported on `[m,infinity)`, and attains equality in the layer-cake integral. Discrete positive spectra with integer multiplicities approximate this measure arbitrarily closely by fine grids, so no improvement is possible from the gap and density exponent alone. With `s = T` and `A/(1-gamma/T) = A T/(T-gamma)`, the criterion `S(T) <= delta` is equivalent to `(T-gamma) m >= a_* + log(A T/(T-gamma))`, exactly the seed gap-density form, now proved sharp.

**Sector-resolved refinement.** Partition the spectrum into finitely many sectors `e` with `E_{e,j} >= m_e`, `N_e(E) <= A_e exp(gamma_e E)`, `0 <= gamma_e < s`. Then

```
S(s) = sum_e sum_j exp(-s E_{e,j})
     <= sum_e A_e s/(s - gamma_e) exp(-(s - gamma_e) m_e),
```

and the bound is simultaneously sharp by taking each sector's extremal measure. On the exact rational example `s = 4` with sector 1 `(A=1, gamma=0, m=2)` and sector 2 `(A=1, gamma=1, m=3)`, the sector-resolved bound is `5.000090e-4` while the coarse total `A = 2`, `gamma = 1`, `m = 2` gives `6.610006e-3`, a `13.22x` strict gain (`checks.log` Section 7). This is an abstract positive-spectrum result; actual sector gaps and densities for 4D Wilson remain `OPEN`.

### 5.2 Boundary strict-margin obstruction

Let `(P)_s` denote finite ordered spectral convergence of a positive transfer operator family and let `X_cont(s)` be the limit trace. The implication `X_cont(s) = c` plus `(P)_s` does not imply `X_N(s) <= c` for all large `N`. Explicit two-level family: take the limit spectrum `1` and one excited weight `delta = e^c - 1`, and set for `T_N = N s` (so `s = 1` for clarity)

```
b_N = delta (1 + 1/N)  (N even),     b_N = delta (1 - 1/N)  (N odd),
E_{1,N} = -(N/T_N) log b_N = -log b_N.
```

Then `E_{1,N} -> -log delta` and the vacuum remains `1`, so `(P)_s` holds; `b_N -> delta` so `X_cont(s) = log(1+delta) = c`; yet `X_N(s) > c` for every even `N`. Therefore a strict relative margin `rho > 0` (or an additional non-oscillation/lower-order input) is necessary for the consumer lifting step at the boundary `X_cont = c`. This is an abstract positive-spectrum obstruction; it does not assert actual Wilson spectra oscillate.

## 6. Ledger change and open items

- **Opening exploited.** Sharp two-block compression theorem and two-state extremizer for the `(1,1,1)` Wilson transfer slice.
- **Result.** Theorem 1 strict two-sided bound `U < delta_N^sharp` from `W >= e^{-3 beta} > 0`, exact sharpness classification in the positivity/multiplication class, and source audit retiring the unsourced `O(864)` ceiling phrase. Secondary Theorem 2 sharp gap-density and sector-resolved Laplace bounds; boundary strict-margin obstruction.
- **Ledger change.**
  - `C01-L5`: from `OPEN` to partially decided. The sharp norm-only ceiling is **not** sharp for the actual Wilson slice at any finite `beta > 0`, `N` (explicit strict improved bound `U`), but **is** sharp in the larger class `0 <= K <= M I` and even for nonnegative multiplication operators. Exact Wilson sharp constant and numerically significant Wilson-specific tail improvement remain `OPEN`. The ledger should replace "O(864) norm-only ceiling" by `delta_N^sharp = e^{3 beta} c_0^3 sqrt(r_N)/(2 - sqrt(r_N))`.
  - `C01-L6`: adds the sharp gap-density Laplace theorem and its sector-resolved refinement (abstract positive-spectrum class); actual Wilson sector gaps/densities remain `OPEN`.
  - `C01-L8`: adds an explicit boundary obstruction showing that a strict margin `rho > 0` (or non-oscillation) is necessary when lifting `X_cont(s) = c` under `(P)_s`.
  - Actual 4D SU(2) Wilson `X_N(s) <= 1/8192`, `(B_tun)`, `(P)`, Smith `E`, and mass gap remain `OPEN`; no toy, finite-model, or slice result is upgraded to 4D Wilson.
- **Next-wave targets.** (i) Use the explicit Fourier/representation structure of `W = omega([U,V]) omega([V,W]) omega([W,U])` to beat the `3e-6` gain and reduce finite-box `T_cert`; (ii) prove or refute sector gap-density data for Wilson flux sectors at a tuned box; (iii) determine the exact two-sided-class optimum (the bound `Phi` here is explicit and strict but not claimed optimal).

## 7. Reproducibility and credits

Run `python3 checks.py`; it is deterministic, reads no files, uses only the Python standard library, and exits 0 with `PASS_CHECKS True`. Output is reproducible in `checks.log`.

Credits: the sharp two-state compression theorem and the `(1,1,1)` slice operator/constants are prior internal wave results (the sharp compression-tail report and the 4D slice spectral-bound report for the compression theorem; the slice definition/multiplicity line for the slice operator and constants); the tuned-box multiplicity identity and sector-resolved framework are from the tuned-box multiplicity and consumer reports. No external unlicensed material is used or copied; no external result supplies any 4D Wilson estimate.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
