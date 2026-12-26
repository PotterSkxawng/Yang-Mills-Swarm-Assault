# Sharp Obstruction to One-Box Trace-Bound Implications for the Rescaled Transfer Gap

## Card

- **Claims and labels:** Theorem 1 (`PROVED`, exact model-class theorem): an explicit rational family of symmetric stochastic `2x2` transfer matrices satisfies the uniform one-box trace bound `X_N(s) = log(1 + r^floor(Ns)) < c = 1/8192` for every `N >= 1` and `s > 0` (with `floor(Ns) >= 1`), while its physical rescaled gap obeys `K_0/s <= Delta_{N,s} <= 2(K_0 + eps')/s`. Corollary 2 (`COUNTEREXAMPLE`, model class): `inf_{N,s} Delta_{N,s} = 0`, so a uniform one-box trace bound alone does not imply a uniform rescaled gap.
- **Scope:** finite-dimensional reflection-positive transfer matrices (nearest-neighbor one-dimensional chains). This is not a statement about the four-dimensional `SU(2)` Wilson lattice gauge theory; no continuum, thermodynamic-limit, mass-gap, or Clay-problem result is claimed or refuted.
- **Constants:** `c = 1/8192 = 1.220703125e-4`; `L_0 = c + c^2/2 + c^3/6 + c^4/24`; `K_0 = log(1/L_0) = 9.010852311502157...`; `a_* = log(1/(e^c - 1)) = 9.0108523115021573...`; `0 < K_0 - a_* < 1e-17`; `eps = 10^-6`, `eps' = -log(1 - eps) < 2e-6`. Examples: `s = 10` gives `Delta ~ 0.901085232`; `s = 25` gives `Delta ~ 0.360434093`.
- **Files:** report, `checks.py`, `checks_output.txt` (captured run ends `SUMMARY PASS=9 FAIL=0`).
- **One-line summary:** A rational reflection-positive two-state transfer family meets the uniform `1/8192` one-box trace bound at every box while its rescaled spectral gap decays to zero like `9.01085/s`, proving that this trace bound alone cannot supply a volume-uniform gap.

## 1. Setting and result

For a positive trace-class transfer operator `T` with simple Perron eigenvalue `1` and remaining eigenvalues `r_j`, put `theta_T = sum_{j>=1} r_j^T` and `X_N(s) = log(1 + theta_T)` with `T = floor(Ns)`. The one-box trace budget `X_N(s) <= c = 1/8192` yields the finite-box bound `E_1 >= (N/T) log(1/(e^c - 1)) >= a_*/s`, which decays as `s -> infinity`. The question addressed here is whether imposing this one-box trace bound uniformly over all boxes can nevertheless force a volume-uniform rescaled gap.

**Theorem 1 (`PROVED`, model class).** Let `c = 1/8192`, `L_0 = c + c^2/2 + c^3/6 + c^4/24`, `K_0 = log(1/L_0)`, `eps = 10^-6`, and `eps' = -log(1 - eps)`. For every integer `N >= 1` and real `s > 0` with `T := floor(Ns) >= 1`, there exists a rational `r = r_{N,s} in (0,1)` such that, with `p = (1 - r)/2` and

    T_{N,s} = [[1 - p, p], [p, 1 - p]],

the following hold.

1. `T_{N,s}` is symmetric, strictly positive, stochastic, and positive definite, with eigenvalues `1` and `r`; it is a normalized reflection-positive transfer operator with simple Perron eigenvalue `1` and lattice-unit gap `gamma_{N,s} = -log r > 0`.
2. `(1 - eps) L_0 < r^T <= L_0`. Hence `theta_T = r^T` and the one-box trace bound holds uniformly: `X_N(s) = log(1 + r^T) <= log(1 + L_0) < c`.
3. The rescaled gap `Delta_{N,s} := N gamma_{N,s}` satisfies

       K_0 / s <= Delta_{N,s} <= (2/s)(K_0 + eps').

   If `s` is an integer (so `T = Ns`), the tighter bound `K_0/s <= Delta_{N,s} < (K_0 + eps')/s` holds.

**Corollary 2 (`COUNTEREXAMPLE`, model class).** The single family `{T_{N,s}}` satisfies `X_N(s) < 1/8192` for every box, has a strictly positive gap in every finite box, and has `inf_{N,s} Delta_{N,s} = 0`. Therefore the uniform one-box trace bound cannot imply a uniform rescaled gap in the reflection-positive finite-dimensional transfer class. The lower bound `a_*/s` is asymptotically sharp with constant `K_0 = a_* + O(1e-17)`.

## 2. Proof

Let `c = 1/8192`. Since `e^c - 1 = sum_{k>=1} c^k/k!`, the partial sums satisfy `L_0 = sum_{k=1}^4 c^k/k! < sum_{k=1}^{10} c^k/k! < e^c - 1`. Hence `1 + L_0 < e^c`, so `log(1 + L_0) < c`. Also `L_0 > c` and `K_0 = log(1/L_0) > log(1/(e^c - 1)) = a_*`; the omitted tail is below `3e-22`, giving `0 < K_0 - a_* < 1e-17`.

For `T >= 1`, the map `r -> r^T` is continuous and strictly increasing on `(0,1)`, with values `0` at `0` and `1` at `1`. Since `0 < (1 - eps)L_0 < L_0 < 1`, choose a rational `r` in the nonempty interval between `(1 - eps)^{1/T} rho` and `rho`, where `rho^T = L_0`. Then `(1 - eps)L_0 < r^T <= L_0`.

With `p = (1 - r)/2`, one has `0 < p < 1/2`, `1 - p = (1 + r)/2`, row sums `(1 - p) + p = 1`, trace `2(1 - p) = 1 + r`, and determinant `(1 - p)^2 - p^2 = 1 - 2p = r`. Thus the eigenvalues are `1` and `r`, so `T_{N,s}` is positive definite, symmetric, stochastic, and reflection-positive, with simple Perron eigenvalue `1` and gap `gamma = -log r > 0`. Its `T`-th trace is `1 + r^T`, so `theta_T = r^T` and `X_N(s) = log(1 + r^T) <= log(1 + L_0) < c`.

From `r^T <= L_0`, `gamma >= (1/T) log(1/L_0) = K_0/T`. From `r^T > (1 - eps)L_0`, `gamma < (1/T) log(1/((1 - eps)L_0)) = (K_0 + eps')/T`. Multiplying by `N` gives

    (N/T) K_0 <= Delta_{N,s} < (N/T)(K_0 + eps').

For `T = floor(Ns) >= 1`, `T <= Ns` gives `N/T >= 1/s`, while `T >= Ns/2` (if `1 <= Ns < 2` then `T = 1 >= Ns/2`; if `Ns >= 2` then `floor(Ns) > Ns - 1 >= Ns/2`) gives `N/T <= 2/s`. This proves the stated two-sided bound. For integer `s`, `T = Ns` and `N/T = 1/s` exactly. Taking `s -> infinity` gives `inf_{N,s} Delta_{N,s} = 0` while `Delta_{N,s} > 0` for every finite box.

## 3. Exact checks

`checks.py` is deterministic, pure Python 3 standard library, uses only exact `fractions.Fraction` arithmetic, reads no files, and uses no network. It certifies rational logarithm enclosures using atanh series with range reduction and constructs rational dyadic witnesses by exact integer bisection. Running `python3 checks.py` ends with `SUMMARY PASS=9 FAIL=0`.

- **Constants:** `L_0 < sum_{k=1}^{10} c^k/k! < e^c - 1`; `L_0 in (c, c/(1-c))`; certified brackets show `a_* < K_0`, `K_0 - a_* < 1e-17`, bracket width `< 1e-30`, and `eps' < 2e-6`.
- **Transfer family:** 42 exact rational matrices on the grid `N in {1,2,3,5,10,25,100}`, `s in {1,2,3,5,10,25}`. Every matrix is checked to be symmetric, strictly positive, stochastic, and positive definite with eigenvalues `1` and `r`, to satisfy `(1 - eps)L_0 < r^T <= L_0`, and to satisfy the certified gap bounds. At `N = 10`, sample gap brackets are `[9.010852321, 9.010852321]` for `s = 1`, `[0.901085232, 0.901085232]` for `s = 10`, and `[0.360434093, 0.360434093]` for `s = 25`.
- **Infimum:** an explicit threshold `s_0` with `2(K_0 + eps')/s_0 < 1/1000` is checked, and `K_0 > 0`.

## 4. Scope and interpretation

1. The construction is a model-class theorem about `2x2` reflection-positive transfer matrices. It is not a four-dimensional `SU(2)` Wilson lattice result and does not resolve any continuum existence or mass-gap problem.
2. The result isolates exactly what a one-box trace budget can and cannot supply: the sharp finite-box bound `a_*/s` and an explicit extremal family whose gap decays as `K_0/s`, with no volume-uniform lower bound. Any route from a trace budget to a uniform gap must use additional structure beyond the trace bound alone.
3. Every finite box has a strictly positive gap, consistent with the finite-volume gap theorem. The `K_0/s` decay parallels the massless free-field finite-torus gap `pi/s`, while the uniform trace bound holds because `e^{-K_0} = L_0` is slightly below `e^c - 1`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
