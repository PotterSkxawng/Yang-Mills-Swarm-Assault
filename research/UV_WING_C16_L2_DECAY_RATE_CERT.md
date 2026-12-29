# Decay-rate threshold for the UV-wing covariance no-go and generalized small-volume exponent ceiling

**Scope.** Conditional class-level theorems and exact rational/interval certificates only. The actual four-dimensional SU(2) Wilson targets - polynomial and subexponential covariance lower bounds and the small-volume Gaussian comparison - remain open. Quoted Theorem 64 is used only conditionally and is not proved here. No Gaussian, finite, or model-class result is presented as an actual-Wilson theorem.

## 1. Result

On the UV-wing sequence `beta_k = k + 2`, `L_0,k = 2^(k/2)`, `L_k = 2^(3k/2)`, `n_k = 2^k n_0` (`n_0 = 2` in the certificates), `d_k = floor(sqrt(n_k L_k))`, and `lambda_n(mu) = inf_{f bounded, gauge-invariant, Var>0} E_n(f)/Var_mu(f)`:

1. **Decay-class covariance no-go (conditional on quoted Theorem 64).** If `lambda_{n_k}(mu_k) >= c_* L_k^(-alpha)` for all large even `k`, with rational `0 <= alpha < 1/6` and `c_* > 0`, then for every fixed bounded local real gauge-invariant observable `O` the quoted Theorem-64 estimate forces
   `|Cov(O_0, O_{d_k e_0})| < c_0 k^(-A) d_k^(-B)`
   for every `c_0 > 0`, integers `A, B >= 0`, and all sufficiently large even `k`. Hence the polynomial covariance lower-bound target fails. Equivalently, the Theorem-64 exponent at distance `d_k` is at least `c_* L_k^(-alpha) x_k / 289`, where `x_k = d_k/(2n_k)` and `x_k L_k^(-alpha)` grows like `2^((1/4 - 3 alpha/2) k)`. This strictly generalizes the uniform-`lambda` (`alpha = 0`) class no-go.
2. **Sharp boundary `alpha = 1/6` (proved).** For every `alpha >= 1/6` with `lambda_{n_k} >= c_* L_k^(-alpha)`, the Theorem-64 exponent satisfies `E_k <= c_*/(16 e_lo^2 sqrt(2))` for all `k`, with `e_lo = 271/100`; hence `exp(-E_k) >= 1 - E_max`. The Theorem-64 covariance upper bound `P_O(1 + d_k) exp(-E_k)` is therefore at least `c_0 k^(-A) d_k^(-B)` for every even `k >= 12` on the certified grid. Quoted Theorem 64 alone cannot exclude the polynomial covariance lower bound at `alpha = 1/6` or above; `alpha = 1/6` is the exact critical exponent of this mechanism.
3. **Generalized small-volume exponent ceiling (proved).** If `lambda_{n_k}(mu_k) >= c_* L_k^(-alpha)` for all large even `k` (`alpha >= 0`), then a bounded gauge-invariant witness with `Var(f_k) >= c beta_k^(-2)` and `E_{n_k}(f_k) <= C (n_k/L_k)^gamma beta_k^(-2)` can exist only for `gamma <= 3 alpha`. At `gamma = 3 alpha` the identity `(n_k/L_k)^(3 alpha) = n_0^(3 alpha) L_k^(-alpha)` is exact; `gamma > 3 alpha` is impossible for large `k`. The Gaussian free-Maxwell benchmark (`alpha = 2`, `lambda_{n_k} >= 1/L_k^2`) gives `gamma <= 6`, recovering the earlier ceiling; uniform `alpha = 0` forbids every `gamma > 0`.
4. **Subexponential boundary.** If `lambda_{n_k} -> 0` (any `alpha > 0`), then `lambda_{n_k} r/n_k = o(r/n_k)` for every admissible `r`, so the Theorem-64 exponent is `o(r/n_k)` and cannot contradict a subexponential covariance lower bound `c_m` with `log(1/c_m) + log(1 + r_m) = o(r_m/n_k)`. Thus the uniform `alpha = 0` hypothesis is sharp for that route.

## 2. Proofs

Let `x_k = d_k/(2n_k)`. For `d_k >= 6 n_k`, `kappa_k = floor((d_k+2)/n_k) - 2` satisfies `x_k <= kappa_k <= d_k/n_k`.

- **Theorem 1.** Since `e < 68/25` and `q_n = (2 + 1/n)^4 <= 625/16`, the exponent is `E_k = lambda_{n_k} kappa_k/(e^2 q_{n_k}) >= c_* L_k^(-alpha) x_k / ((68/25)^2 (625/16)) = c_* L_k^(-alpha) x_k / 289`. Put `r = 2^(-3 alpha)`, so `L_k^(-alpha) = r^(k/2)`; replace `r` by a certified rational lower bound `r_lo`. With `y_k = c_* r_lo^(k/2) x_k / 289` and `m_k = floor(y_k)`, we have `exp(-E_k) <= 2^(-m_k)`. Since `1 + d_k <= 2 d_k`, it suffices to prove `G_k := (2P_O/c_0) k^A d_k^(B+1) 2^(-m_k) < 1`. From `d_{k+2} = floor(sqrt(32 n_k L_k)) > 4 sqrt(2) d_k - 1` one gets `x_{k+2} >= sqrt(2)_lo x_k - 1/(8n_k)`; the error-to-signal ratio is at most `1/(4d_K)`. If `d_K(lambda_0 - 1) >= 1/2` with `lambda_0 = sqrt(2)_lo r_lo`, then `y_{k+2} >= lambda_1 y_k` with `lambda_1 = (lambda_0 + 1)/2 > 1`, and `m_{k+2} - m_k >= floor(lambda_1 m_K) - m_K =: D`. Hence `G_{k+2}/G_k <= ((K+2)/K)^A 12^(B+1) 2^(-D) =: R`. Verifying the sequence inequalities, `d_K(lambda_0 - 1) >= 1/2`, `G_K < 1`, and `R < 1` at a finite `K` proves `G_k < 1` for all even `k >= K`. Such a `K` exists for every `A, B, c_0` because `m_k` grows exponentially in `k`.
- **Theorem 2.** Since `kappa_k <= d_k/n_k`, `q_n >= 16`, and `e > 271/100`, `E_k <= c_* L_k^(-alpha)(d_k/n_k)/(16 e_lo^2)`. For `alpha >= 1/6`, `L_k^(-alpha) d_k/n_k <= L_k^(-1/6) 2x_k = 2 x_k L_k^(-1/6) = (1/sqrt(2)) d_k/sqrt(n_k L_k) <= 1/sqrt(2)`. Thus `E_k <= c_*/(16 e_lo^2 sqrt(2)) = E_max`. Since `exp(-E_k) >= 1 - E_max` and `d_k` grows, the upper bound exceeds `c_0 k^(-A) d_k^(-B)` for all large even `k`.
- **Theorem 3.** `c_* c L_k^(-alpha) beta_k^(-2) <= lambda_{n_k} Var(f_k) <= E_{n_k}(f_k) <= C (n_k/L_k)^gamma beta_k^(-2) = C n_0^gamma L_k^(-gamma/3) beta_k^(-2)`; cancelling and multiplying by `L_k^alpha` gives `L_k^(gamma/3 - alpha) <= C n_0^gamma/(c_* c)`. Divergence for `gamma > 3 alpha` is impossible for large `k`. At `gamma = 3 alpha`, `(n_k/L_k)^(3 alpha) = n_0^(3 alpha) L_k^(-alpha)` identically.

## 3. Machine-checked certificates

The certificate uses exact integer and rational arithmetic throughout. Irrational inputs are replaced by certified rational enclosures: `sqrt(2)` from exact integer squares at 18 decimals; `e in (271/100, 68/25)` from a 12-term Taylor sum plus remainder; `pi` from 80-term Machin alternating arctangent bounds rounded outward at 60 decimals; `2^(-3 alpha)` by exact integer `b`-th roots at 4 decimals.

- **288 decay-class crossover rows:** `alpha in {0, 1/24, 1/16, 1/12, 1/8, 1/7}`, `c_* in {1, 1/10}`, `P_O in {13, 100, 1000}`, `c_0 in {1, 1/10}`, `(A, B) in {(0,8), (2,8), (10,20), (2,0)}`. Each row stores the minimal even `K`, exact `m_K`, `D`, `lambda_0`, `G_upper < 1`, and `ratio_upper < 1`. Ranges:

  | `alpha` | `c_*=1`: `K` range | `c_*=1/10`: `K` range |
  |---:|---:|---:|
  | `0` | 66-84 | 80-98 |
  | `1/24` | 90-114 | 110-134 |
  | `1/16` | 110-138 | 132-162 |
  | `1/12` | 140-176 | 168-204 |
  | `1/8` | 294-368 | 350-424 |
  | `1/7` | 538-668 | 638-768 |

  Sample: `alpha=0, c_*=1, P_O=13, c_0=1, A=0, B=8` gives `K=78, m_K=907, D=187`; `alpha=1/7` same parameters gives `K=632, m_K=7316, D=185`.
- **48 boundary rows (`alpha >= 1/6`):** `E_max = 0.006017643...` for `c_* = 1` and `0.000601764...` for `c_* = 1/10`; every row has `K_boundary = 12` and `Q_K = P_O(1 - E_max)(1 + d_K) K^A d_K^B / c_0 >= 1`.
- **84 small-volume exponent rows:** `alpha in {0, 1/24, 1/16, 1/12, 1/8, 1/7, 1/6, 2}` and `gamma` in `{1/4, 1/2, 1, 3/2, 2, 3, 6, 13/2, 7, 8}` plus `3 alpha`. Examples: `alpha=2, gamma=6` critical; `alpha=2, gamma=13/2` impossible with sample critical `k=28`; `alpha=2, gamma=7` impossible, `k=16`; `alpha=1/6, gamma=1/2` critical; `alpha=0, gamma=1/2` impossible, `k=12`. Sixteen exact identity rows check `(n_k/L_k)^(3 alpha) = n_0^(3 alpha) L_k^(-alpha)`.
- **Threshold constant:** for even `k` divisible by 4, `z_k = x_k L_k^(-1/6) = d_k/(2 n_k 2^(k/4)) -> 1/(2 sqrt(2)) = 0.353553390593...`; certified values `k=12: 0.353546142578`, `k=20: 0.353553384542`, `k=40,80,160` agree to shown precision.
- **Spectral benchmark:** certified `pi` and Taylor brackets verify `sin^2(pi/L)/4 >= 1/L^2` for `L in {2,4,6,8,16,32,64,128,512,4096}` (e.g. `L=4096: 1.470685e-7 >= 5.960464e-8`). Exhaustive nonzero-momentum enumeration for `L=2,4,6,8` checks `15, 255, 1295, 4095` modes, with `mu_min = 4 sin^2(pi/L)` bracketed (`4, 2, 1, 2 - sqrt(2) = 0.585786437627...`) and `mu_max = 16`. Hence the Gaussian free-Maxwell benchmark has `lambda >= 1/L^2` (`alpha = 2`), outside the `alpha < 1/6` no-go and consistent with its known `r^(-8)` covariance.
- **Independent verifier and corruption tests:** all values, minimal thresholds, grids, spectral brackets, Laplacian modes, exponent verdicts, and identities are recomputed from scratch without trusting stored booleans. Result: `errors = 0`, clean certificate passes, and all `24/24` tampering mutations are rejected (sequence values, `pi` bound, spectral brackets, Laplacian min/max, threshold `z` and limit, class `K, m_K, D, G_upper, ratio_upper`, row deletion, alpha domain, boundary `K_boundary, E_max, Q_K`, exponent verdict and critical `k`, identity value, `sqrt(2)` bound). Pure Python 3 standard library; deterministic.

## 4. Scope and credits

These results are class-level statements conditional on quoted Theorem 64 or exact algebra/certificates. They do not prove or refute the actual four-dimensional SU(2) Wilson polynomial/subexponential covariance lower bounds or small-volume comparison, nor the diagonal split hypothesis, mass gap, constructive existence, or Clay problem, all of which remain open. No edge to trace-gap or constructive-existence inputs is created.

Credits: the uniform-`lambda` class no-go, UV-wing sequence, Theorem-64 notation, Gaussian Maxwell benchmark and `gamma <= 6` ceiling come from an earlier certification report; normalization and the quoted Theorem 64 statement from an earlier consumer bridge; Gaussian all-chaos and bounded-density barriers from earlier seed reports. All code is pure standard-library Python with no external material.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
