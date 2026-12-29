# Exact One-Parameter Classification of a Two-State Reversible Transfer Family: All-Order Trace Blindness and an Exact Nontriviality Threshold

## Summary card

| Claim | Label | Exact scope | Evidence |
|---|---|---|---|
| One-parameter family `K_N(t)`, `t in [0,1]`: stochastic, reversible with `pi=(1-t,t)`, strictly positive for `t in (0,1)`, positive-spectrum reflection-positive transfer matrix, eigenvalues `{1,r_N}`, `r_N=(2N-1)/(2N+1)`, rescaled gap `Delta_N=N log((2N+1)/(2N-1))` independent of `t` | `PROVED` | finite two-state reversible Markov/reflection-positive transfer model class | Sections 1-2; `checks.py` B1-B3, C1-C2 |
| All-order trace blindness: `Tr K_N(t)^n=1+r_N^n` for every `n>=1` and every `t in [0,1]`; all periodic partition functions, characteristic polynomial, determinant, spectrum, gap and rescaled gap are identical in `t` | `PROVED` | same model class | Section 3; `checks.py` B1-B3, C3-C4 |
| Exact nontriviality threshold: along `t_N -> t_*`, the limit state is trivial iff `t_* in {0,1}` and is a nontrivial two-level OS theory with unique vacuum and exact mass gap `1` iff `0<t_*<1`; limit indicator variance is `t_*(1-t_*) in [0,1/4]` | `PROVED` + certified table | same model class; OS reconstruction finite-dimensional | Section 4; `checks.py` D1-D7, G1-G3 |
| Sharpness: endpoint sequences `t_N=(N-1)/N -> 1` and `t_N=1/N -> 0` have strictly positive finite-`N` kernels, reflection positivity, `Delta_N in (1,2N/(2N-1)] -> 1`, identical full trace sequence and one-box trace bound `X<=1/8192` for every box scale `s>=10`, yet converge to the trivial state with variance `(N-1)/N^2 -> 0` | `PROVED` / `COUNTEREXAMPLE` (model-class to dropping the nontriviality hypothesis) | finite-state reversible transfer family | Sections 4-5; `checks.py` D5-D7, F1-F3 |
| Constant `c=1/8192` is not the sharp model constant: here `Delta_N>1` for all `N`, `Delta_N -> 1`, and for every `c>1` the rescaled gap bound fails eventually; interior limits have exact mass gap `1` | `PROVED` (model-class) | two-state family only | Sections 2, 4-5; `checks.py` E1-E3, G1-G3 |
| Exact rational certificate: **64 PASS / 0 FAIL**, including 18 rejected corruptions | certified computation | deterministic pure Python 3 standard library | `checks.py`, `checks.txt` |
| Actual four-dimensional SU(2) Wilson lattice gauge theory and the Clay problem | `OPEN` | actual target | no actual-Wilson estimate or counterexample claimed |

**Scope.** This note proves an exact theorem about a finite two-state reversible stochastic transfer family (a one-dimensional classical chain or zero-plus-one-dimensional quantum mechanics) and provides an exact rational certificate. It does not prove or refute any actual four-dimensional SU(2) Wilson statement, continuum limit, mass gap or Clay problem. The actual Wilson hypotheses remain `OPEN`.

**One-line summary.** A one-parameter family of two-state reversible transfer matrices has identical complete trace and spectral data for all parameter values, but its limit state is trivial exactly at the two endpoints and a nontrivial two-level theory of exact mass gap one on the open interior, certified by 64 exact rational checks.

---

## 1. The one-parameter family

Fix `N>=1`, put `s_N=2/(2N+1)` and `r_N=1-s_N=(2N-1)/(2N+1)`. For `t in [0,1]` define

```
K_N(t) = [[1 - t s_N,       t s_N    ],
          [(1-t) s_N,   1 - (1-t) s_N]].
```

All entries are rational when `t` is rational.

**Proposition 1 (stochasticity, spectrum, reversibility, positivity).**
1. `K_N(t)` is row-stochastic: `K 1 = 1`.
2. `tr K = 2-s_N = 1+r_N` and `det K = (1-t s_N)(1-(1-t)s_N)-t(1-t)s_N^2 = 1-s_N = r_N`. Hence the characteristic polynomial is `(lambda-1)(lambda-r_N)` and the eigenvalues are `1` and `r_N in [1/3,1)`, independent of `t`.
3. `pi=(1-t,t)` is stationary and detailed balance holds: `pi_1 K_{12}=pi_2 K_{21}=t(1-t)s_N`. For `t in (0,1)`, all four entries are strictly positive: `t s_N>0`, `1-t s_N>=1-s_N=r_N>0`, `(1-t)s_N>0`, `1-(1-t)s_N>=r_N>0`. At `t=0,1`, one column is zero.
4. For `t in (0,1)`, `K_N(t)` is self-adjoint and positive on `L^2(pi)` with spectrum `{1,r_N} subset (0,infty)` and simple Perron eigenvalue `1`; equivalently the symmetrized matrix `Pi^{1/2} K Pi^{-1/2}` with `Pi=diag(pi)` is real symmetric positive definite with nonnegative entries. The nearest-neighbor path measure with transfer `K_N(t)` is reflection-positive and positivity-improving. At `t=0,1`, `pi` is a point mass and `K` is triangular with spectrum `{1,r_N}`.

All algebraic identities are verified symbolically in the variable `t` for `N=1,2,3,7,10,100` and at rational grids for `N=1..120` in `checks.py`. At `t=1/2`, `K_N(1/2)=[[1-1/(2N+1),1/(2N+1)],[1/(2N+1),1-1/(2N+1)]]`. At `t=(N-1)/N`, the off-diagonals are `p=2(N-1)/(N(2N+1))` and `q=2/(N(2N+1))`, with stationary distribution `(1/N,(N-1)/N)`.

---

## 2. Exact rescaled gap and rational series bounds

The lattice-unit gap is `gamma_N=-log r_N=log((2N+1)/(2N-1))`, independent of `t`, and the rescaled gap is

```
Delta_N = N gamma_N = N log((2N+1)/(2N-1))
        = integral_{-1}^{1} du/(2+u/N)
        = sum_{m>=0} 1/((2m+1)(4N^2)^m).
```

**Proposition 2.** For every `N>=1`, `1 < Delta_N <= 2N/(2N-1)`, `Delta_N` is strictly decreasing in `N`, and `lim_{N->infty} Delta_N = 1`.

**Proof.** The series has strictly positive terms for `m>=1`, so `Delta_N>1`. The ratio of consecutive terms is `(2m+1)/((2m+3)4N^2) <= 1/(4N^2)`, so the series converges absolutely and each term decreases strictly in `N`; the limit is the `m=0` term `1`. The upper bound follows from `1/(2+u/N) <= 1/(2-1/N)=N/(2N-1)` on `[-1,1]`, integrating over length 2. Equivalently, convexity of `u -> 1/(2+u/N)` and Jensen's inequality with mean `0` give `Delta_N>=1`, strict because the integrand is not affine. QED.

For exact rational certification, for any `M>=1` put `S_M=sum_{m=0}^{M-1} 1/((2m+1)(4N^2)^m)` and `U_M=S_M+[1/((2M+1)(4N^2)^M)]/(1-1/(4N^2))`; then `S_M<Delta_N<U_M`. `checks.py` verifies these intervals for `N=1..120` with `M=24`, cross-checks against certified rational logarithm bounds for `N=1..30`, and records:

| `N` | certified `Delta_N` interval | decimal |
|---:|---|---:|
| 1 | `(1.098612288668, 1.098612288669)` (equals `log 3`) | 1.098612288668 |
| 2 | `(1.021651247531, 1.021651247532)` (equals `2 log(5/3)`) | 1.021651247532 |
| 10 | `(1.00083458, 1.00083459)` | 1.000834585 |
| 100 | `(1.000008333, 1.000008334)` | 1.000008333 |
| 1000 | `(1.000000083, 1.000000084)` | 1.000000083 |

Thus the rescaled gap bound holds with `c=1` along every subsequence (`Delta_N>1` for every finite `N`); any `c>1` fails eventually because `Delta_N -> 1`; and `r_N^N=e^{-Delta_N}` increases strictly to `e^{-1}`.

---

## 3. All-order trace blindness and the one-box trace bound

**Theorem 3.** For every `N>=1`, every `t in [0,1]` and every integer `n>=1`,

```
Tr K_N(t)^n = 1 + r_N^n.
```

Hence the characteristic polynomial, determinant, all power traces, spectrum `{1,r_N}`, gap `gamma_N`, rescaled gap `Delta_N`, and every periodic time-circle partition function `Z_n=Tr K_N(t)^n` are identical for all `t in [0,1]`. No finite or infinite collection of such trace/spectral data determines the stationary weight `t`, the equal-time variance of a nonconstant observable, or whether the limit state is trivial.

**Proof.** `K_N(t)` has distinct eigenvalues `1` and `r_N`; the trace of its `n`-th power is the sum of the `n`-th powers of the eigenvalues. Equivalently, Cayley-Hamilton `K^2-(1+r_N)K+r_N I=0` gives the recurrence `T_n=(1+r_N)T_{n-1}-r_N T_{n-2}` with `T_0=2,T_1=1+r_N`, whose unique solution is `T_n=1+r_N^n`. All identities are verified symbolically in `t` through `n=12` and by exact matrix powers on sampled rational parameters. QED.

**Proposition 4 (one-box trace bound independent of `t`).** Let `T=floor(Ns)` with box scale `s>=10`. Since the only excited eigenvalue is `r_N` with multiplicity one, `theta_T=sum_{j>=1}r_j^T=r_N^T`, and for every `N>=1`, `t in [0,1]`, `s>=10`,

```
theta_T = r_N^{floor(Ns)} <= r_N^{10N} = e^{-10 Delta_N} < e^{-10} < 1/8192 < delta,
X_N(s) := log(1+theta_T) < log(1+delta) = 1/8192.
```

Here `delta=e^{1/8192}-1`. **Proof.** `T>=10N` because `10N` is an integer `<=Ns`; `r_N in (0,1)` gives the first inequality; `Delta_N>1` gives `e^{-10 Delta_N}<e^{-10}`; exact rational bounds give `e^{-10}<1/8192` and `delta>1/8192`; finally `log(1+delta)=1/8192`. The certificate checks `r_N^{10N}<delta` exactly for `N=1..120` (worst `N=1`: `r_1^{10}=1/59049`), `T>=10N` samples, and the analytic all-`N` chain. Thus even the one-box trace bound and the entire trace sequence are blind to `t` and to nontriviality. QED.

---

## 4. Exact correlations, OS limit, and the nontriviality threshold

For a real function `f=(f_1,f_2)` on the two states, write `E_pi f=(1-t)f_1+t f_2`. For bounded `f,g`,

```
Cov_t(f,g) = E_pi(fg) - E_pi f E_pi g = t(1-t)(f_1-f_2)(g_1-g_2),
Var_t(f)   = t(1-t)(f_1-f_2)^2.
```

Because `K_N(t)` is self-adjoint in `L^2(pi)` with eigenvalues `1,r_N`, centered functions satisfy `K g_0 = r_N g_0` where `g_0=g-E_pi g`, and for every integer `k>=0`,

```
E_{pi}[f(X_0) g(X_k)] - E_pi f E_pi g = Cov_t(f,g) r_N^k.
```

**Theorem 5 (exact threshold).** Let `N_j->infty` and rational `t_{N_j} in [0,1]` converge to `t_* in [0,1]`, and let `tau>=0` be a fixed physical time with `k_j=floor(N_j tau)` lattice steps. Then:

1. For every bounded local `f`, `omega_{N_j}(f)=(1-t_{N_j})f_1+t_{N_j}f_2 -> omega_*(f)=(1-t_*)f_1+t_* f_2`.
2. Connected correlations converge: `C_{fg,N_j}(k_j)=Cov_{t_{N_j}}(f,g) r_{N_j}^{k_j} -> Cov_{t_*}(f,g) e^{-tau}`.
3. If `t_* in {0,1}`, then `pi_*` is `delta_1` or `delta_2`, `omega_*` is a point-evaluation character, every local variance vanishes (`Var_{t_{N_j}}(f) <= |f_1-f_2|^2 t_{N_j}(1-t_{N_j}) -> 0`), the reconstructed OS Hilbert space is one-dimensional (vacuum only), and the limit is the trivial state.
4. If `0<t_*<1`, then `L^2(pi_*)` is two-dimensional, `Omega=1` is a unique normalized vacuum, the OS Hamiltonian is `H=diag(0,1)` on `span{1} oplus span{1}^perp` with spectrum `{0,1}` and exact mass gap `1`, and every nonconstant `f` has positive variance `t_*(1-t_*)(f_1-f_2)^2>0`.

**Proof.** On the orthogonal complement of constants, `K_{N_j}` acts by multiplication by `r_{N_j}`, giving item 2 for integer steps. With `k_j=floor(N_j tau)`, `k_j/N_j -> tau` and `Delta_{N_j}->1`, so `r_{N_j}^{k_j}=exp(-Delta_{N_j} k_j/N_j)->e^{-tau}`. Compactness of `[0,1]` gives the subsequential limit `t_*`; all equal-time moments converge to the two-point measure `pi_*`, and reflection positivity passes to the limit because the expectation of every positive reflection-positive polynomial is nonnegative at each finite `N`. In the finite two-point OS reconstruction, `omega_*` is expectation in `L^2(pi_*)` with vacuum vector the constant function `1`; the semigroup on the orthogonal complement of constants converges to multiplication by `e^{-tau}`, so its generator has eigenvalue `1` there. If `0<t_*<1`, `pi_*` has positive mass on both points, the inner product is positive definite on a two-dimensional space, `1` is the unique normalized vacuum, and the orthogonal complement is one-dimensional with energy `1`. If `t_* in {0,1}`, `L^2(pi_*)` is one-dimensional and `omega_*` is a character, hence trivial. QED.

**Exact variance/phase table (`t` rational):**

| `t` | `pi=(1-t,t)` | `Var_t(1_{state 1})=t(1-t)` | limit classification |
|---:|---|---:|---|
| 0 | `(1,0)` | `0` | trivial (endpoint) |
| 1/4 | `(3/4,1/4)` | `3/16` | nontrivial, gap 1 |
| 1/3 | `(2/3,1/3)` | `2/9` | nontrivial, gap 1 |
| 1/2 | `(1/2,1/2)` | `1/4` | nontrivial, gap 1 (maximum variance) |
| 2/3 | `(1/3,2/3)` | `2/9` | nontrivial, gap 1 |
| 3/4 | `(1/4,3/4)` | `3/16` | nontrivial, gap 1 |
| 1 | `(0,1)` | `0` | trivial (endpoint) |

The map `t -> t(1-t)` maps `[0,1]` onto `[0,1/4]` (two-to-one except at `1/2`). Thus every real limit variance `alpha in [0,1/4]` is attained by `t_*=(1 +- sqrt(1-4alpha))/2`; rational `t_*` give a dense rational subset including `0,1/4,2/9,3/16`. Nontriviality is decided exactly by `t_* in (0,1)`; no trace or spectral criterion can decide it.

**Endpoint sequences (sharp failure witness).** For `N>=2` put `t_N^+=(N-1)/N -> 1` and `t_N^-=1/N -> 0`. At every finite `N`, `0<t_N^\pm<1`, so `K_N(t_N^\pm)` has all entries strictly positive, is reflection-positive and positivity-improving, has spectrum `{1,r_N}`, gap `Delta_N>1`, full trace sequence `1+r_N^n` identical to the nontrivial `t=1/2` family, and the one-box trace bound `X<=1/8192` for every `s>=10`; nevertheless its indicator variance is `(N-1)/N^2 -> 0` and its limit is trivial (`pi_*` is `delta_1` or `delta_2`). Thus no finite-volume positivity, reflection positivity, rescaled gap bound, one-box trace bound, or trace/spectral data can replace the nontriviality hypothesis. Conversely, any constant rational `t_* in (0,1)` gives an exact rational family satisfying the nontriviality condition with limit mass gap exactly `1`.

**Sharpness of the gap constant.** On every interior sequence the limit OS Hamiltonian has exact spectrum `{0,1}`, so the mass gap is exactly `1`; along the same family `Delta_N>1` for every `N` and every `c>1` fails eventually. Hence the lower bound `mass gap >= c` is attained exactly at `c=1` in this model class and cannot be improved to `1+epsilon`.

---

## 5. Consequence and killed false route

The repaired cutoff-scaling blueprint `(E-OS)_sub + (UG-W)_sub(c) + (NT) => nontrivial OS theory with mass gap >= c` is sharpened:

1. The demonstration that `(NT)` cannot be dropped is not a sporadic pair of matrices: the entire admissible two-state reversible family is a one-parameter interval `t in [0,1]`, all of whose points share spectrum, gap profile and complete trace sequence; the failing subset is exactly the two limit endpoints, and the holding interior realizes every limit variance in `[0,1/4]`.
2. No finite or infinite trace/spectral data can replace `(NT)`: all power traces, characteristic polynomial, gap, rescaled gap, periodic partition functions and the one-box trace bound are `t`-independent. The missing information is equal-time/stationary variance, not spectral data.
3. The lower-bound constant `c=1` and the conclusion `mass gap >= c` are exactly sharp in this model class.

**Killed false route.** False route: "Finite-volume reflection positivity, positivity improving, the cutoff-scaling rescaled gap bound, the one-box trace bound and the complete trace sequence force a nontrivial variance/limit." Exact kill: the endpoint sequences `K_N(t_N^\pm)` satisfy all of these at every finite `N` and share all trace/spectral data with the nontrivial `t=1/2` family, yet their limit is the trivial one-dimensional state (`Var=(N-1)/N^2 -> 0`). Escape: add the nontriviality/variance hypothesis, or equivalently a uniform finite-volume variance lower bound, or any hypothesis that keeps the stationary weight away from `0,1`.

**Actual four-dimensional scope.** No result here is an actual four-dimensional SU(2) Wilson existence, uniqueness, continuum, mass-gap or Clay theorem. The finite-state family is only a model-class demonstration that the logical implication cannot be repaired without an equal-time nontriviality input.

---

## 6. Certified exact computation

`checks.py` is deterministic pure Python 3 standard library, reads no files, uses no network, and ends with `SUMMARY PASS=64 FAIL=0` (transcript in `checks.txt`):

- **A (constants):** exact `c=1/8192=2^-13`; certified rational bracket and monotonicity of `delta=e^c-1`; corrected rational bounds `e^{-10}<c<delta`; independent Taylor certificate `S_24(e^{10})>8192`.
- **B (symbolic in `t`):** for `N=1,2,3,7,10,100`, exact polynomial identities: row sums, `tr K=1+r`, `det K=r`, stationarity of `pi=(1-t,t)`, detailed balance, `Tr K(t)^n=1+r^n` for `n=1..12` with all nonconstant `t`-coefficients zero, and Cayley-Hamilton `K^2-(1+r)K+rI=0` (18 checks).
- **C (finite exact grids):** `N=1..120` and rational `t in {0,1/4,1/3,1/2,2/3,3/4,1}`: stochasticity, characteristic polynomial, detailed balance, strict positivity for interior `t` and zero entries at endpoints; exact matrix powers `Tr K^n=1+r^n` for `n=1..12` on six `N` samples and seven `t` samples per `N`; identical trace sequences across `t` (C1-C4).
- **D (variance/correlations and threshold):** exact covariance identity and `K^k` centering through `k=6` on rational observables; positivity and maximum `1/4` of `t(1-t)`; exact variance table; endpoint sequences `t=(N-1)/N,1/N` for `N=2..120`: strictly positive finite-`N` matrices, `Var=(N-1)/N^2`, strict decay, match to the reference matrix forms (D1-D7).
- **E (gap series):** exact rational intervals for `Delta_N` from the positive series for `N=1..120`, strict monotonicity, independent cross-check against certified logarithm bounds for `N=1..30`, sampled decimal intervals (E1-E3).
- **F (one-box trace bound):** exact `r_N^{10N}<delta` for `N=1..120` (worst `N=1`: `r_1^{10}=1/59049`), analytic all-`N` chain, `T=floor(Ns)>=10N` samples, and `X<c` (F1-F3).
- **G (correlation scaling and limit):** certified brackets `r_100^{100 tau}=exp(-tau Delta_100)` for `tau=1,2`, strict monotonicity of `r_N^N` to `e^{-1}`, and exact bracket `0.367<r_100^{100}<e^{-1}<0.368` (G1-G3).
- **H (corruption tests):** 18 corrupted certificates all rejected, including altered row sum, swapped stationary vector, perturbed trace/determinant/Cayley-Hamilton coefficient, false endpoint positivity, false variances, false gap inequalities, false endpoint-interior assertion, and false trace-polynomial `t`-dependence (H1-H18).

Replay from the workspace root:

```
python3 checks.py
```

**Implementation note.** An earlier helper for certified negative-argument exponential bounds returned the lower and upper bounds in reversed order. This note uses the corrected orientation `lo, hi = exp_bounds(-x); return 1/hi, 1/lo`; the checks above re-certify `e^{-10}<c<delta` and `r_N^{10N}<delta` rigorously with that orientation. No conclusion of the cutoff-scaling blueprint is affected.

---

## 7. Limitations and self-audit

1. **Model class only.** `K_N(t)` is a two-state reversible stochastic transfer family (one-dimensional classical chain / zero-plus-one-dimensional quantum mechanics), not a four-dimensional SU(2) Wilson transfer matrix. It classifies the finite-dimensional counterexample space for the nontriviality clause of the cutoff-scaling blueprint only.
2. **Exactness.** Matrix identities, eigenvalues, traces, stationarity, detailed balance, variances, covariances, correlation formulas, variance table and endpoint sequences are exact rational identities. Transcendental gap bounds use exact rational positive series with explicit geometric tails; `e^{-10}<c` uses exact rational Taylor bounds. No floating point is used in any load-bearing check; printed decimals are illustrative.
3. **No spatial volume parameter.** The model has no spatial volume; the box scale `s` enters only through the temporal extent `T=floor(Ns)` in the one-box trace bound, verified for all `s>=10`. The limit is along `N_j->infty` in the finite two-state time-slice algebra, not a four-dimensional thermodynamic limit.
4. **Subsequence quantifier.** `t_{N_j}` need only converge along a subsequence; compactness of `[0,1]` guarantees a convergent subsequence. A full sequence with multiple cluster points in `(0,1)` has nontrivial gap-1 subsequential limits with different stationary weights; a cluster point `0` or `1` gives a trivial subsequential limit.

---

## 8. Files

- `PUBLIC_REPORT.md` - this public report.
- `checks.py` - deterministic pure-standard-library exact rational certificate (64 PASS / 0 FAIL, 18 corruption rejections).
- `checks.txt` - transcript of `python3 checks.py`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
