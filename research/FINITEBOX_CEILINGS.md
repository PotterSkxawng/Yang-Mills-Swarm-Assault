# report (X3) - Finite-box ceilings and the raw-tail square-root bottleneck on the 4D `1^3` Wilson slice

**Slot:** report, Campaign C02, Adversarial/Red-Team 3 (X3) · **Date:** 2026-12-23

## 0. Verdict at a glance

1. **`PROVED` - 2D SU(2) fixed-box divergence ceiling (exact lower-dimensional impossibility).** For every fixed lattice torus `L x T` with `LT >= 2`,
   \[
   X_{L,T}(\beta)=\log\sum_{m\ge0}\Bigl(\frac{I_{m+1}(\beta)}{I_1(\beta)}\Bigr)^{LT}\ \xrightarrow[\beta\to\infty]{}\ +\infty .
   \]
   Hence every fixed 2D box has a finite ceiling `beta_* (L,T)` above which `X_{L,T}>c=1/8192` permanently. Numerically (unique crossings, `NUMERICAL`): for principal boxes `L=2T`, `beta_* = 0.0441979, 1.3984847, 3.3765465, 5.7863700` at `T=1,2,3,4`; crossing principal scaling gives the exact heat-kernel threshold `x_B = 9.0108526119`. This is the sharp finite-box no-go in a solvable gauge testbed: growing `beta` on a fixed box always fails, while the principal path `beta_N ∝ N²` has a finite limit and passes for `x >= x_B`.

2. **`PROVED` - exact two-sided trace-truncation floor and a repaired proof step (ERRATUM to report).** On the 4D `(1,1,1)` Wilson slice `T=D^{1/2}KD^{1/2}`, `K` is multiplication by `∏_3 w_beta(U_p)` with `e^{-3beta} <= K <= e^{3beta}` pointwise, so for `P=P_N`, `Q=1-P`, `B=PTP`,
   \[
   e^{-3\beta}\operatorname{Tr}(QD)\ \le\ \operatorname{Tr}T-\operatorname{Tr}B\ \le\ e^{3\beta}\operatorname{Tr}(QD).
   \]
   The lower bound is new: the omitted trace is strictly positive for every finite `N` and the raw upper-tail constant `e^{3beta}` is sharp only up to the exponential factor `e^{6beta}`. **Erratum:** report §1.2 asserts `B<=T` in quadratic form; this is false in general (explicit positive 2x2 counterexample `T=[[1,1],[1,1]]`, `P=diag(1,0)`: `T-PTP=[[0,1],[1,1]]` has eigenvalue `(1-sqrt5)/2=-0.618<0`). The consequent `T-B>=0` derivation of the `t>=3` trace-tail bound is invalid. `Tr B^t <= Tr T^t` survives by Cauchy interlacing/min-max; the `t=1,2` bounds are independently proved in report Lemma 3.1 (positive `K`). No `t>=3` tail bound should be cited without a new proof.

3. **`PROVED` - square-root gap bottleneck of the raw operator-norm tail.** With `mu_e >= ||Q_e T_e Q_e||` the earlier working reports operator-norm tail, `lambda_1^F <= (sqrt(lambda_1^P)+sqrt(mu_e))^2`, `lambda_0^F >= lambda_0^P`, and `Delta^P=log(lambda_0^P/lambda_1^P)`, `rho=sqrt(mu_e/lambda_1^P)`, the certified flux-gap lower bound loses exactly
   \[
   \Delta^P-\Delta_{\rm lo}=2\log(1+\rho).
   \]
   Thus resolving the gap to additive accuracy `eps` requires `mu_e/lambda_1^P <= (e^{eps/2}-1)^2 = O(eps^2)`, not the linear `O(eps)` needed for trace tails. **This is the quantitative truncation ceiling of the raw-tail method:** the square root of the omitted operator norm, not the trace tail, controls gap certification.

4. **`NUMERICAL` - exact ceiling table on the `1^3` slice at `beta=1.5,2.0` (raw-tail `mu_1(N)`, oracle eigenvalues from the nmax=4 spectrum).**
   At `beta=2` (`lambda_0^P=122.9794`, `lambda_1^P=82.5787`, `Delta^P=0.3983`, `Tr(QD)|_{N=4}=0.103600`, `delta_N=41.795` matching report `41.8`):

   | `N` | `mu_1(N)` | gap loss `2log(1+sqrt(mu_1/lambda_1^P))` | bracketed gap `Delta_lo` | loss `<0.01` / `<0.004` |
   |---:|---:|---:|---:|---|
   | 4 | `1.633e+0` | `0.2632` | `0.1351` | no / no |
   | 5 | `9.931e-2` | `0.0682` | `0.3301` | no / no |
   | 6 | `2.827e-2` | `0.0367` | `0.3616` | no / no |
   | 7 | `1.346e-3` | `0.00806` | `0.3902` | yes / no |
   | 8 | `3.080e-4` | `0.00386` | `0.3944` | yes / yes |
   | 9 | `1.204e-5` | `0.00076` | `0.3975` | yes / yes |

   At `beta=1.5` (`lambda_0^P=21.7417`, `lambda_1^P=11.3484`, `Delta^P=0.6502`) the loss is `0.1347 (N=4), 0.0264 (5), 0.0138 (6), 0.00234 (7), 0.00109 (8)`. Consequently **`nmax=5/6` cannot bring the raw-`||K||` gap bracket within 1% at `beta=2`; `nmax>=8` is necessary for loss `<=0.004` (and `nmax>=7` for loss `<=0.01`).** Values agree with the report rational tail at matched `N=4` (`delta=41.8`, `0.8655`).

5. **`PROVED-CONDITIONAL` / `NUMERICAL` - audit of report `T_cert` and the all-`T` corollary overhead.** Reproducing report's `beta=2, nmax=4` brackets (`Delta_lo=0.1343152`, `theta_1^hi=8.7849`, `theta_2^hi=3.1686`, `theta_4^hi=2.4222`) gives `T_cert(k)=85,78,78` for `k=1,2,4`; `min=78`, matching report. **Even after replacing the tail by the N=8 oracle gap `Delta_lo=0.39441` and using the converged numerical `theta_1,theta_2,theta_4`**, the `k<=4` all-`T` corollary yields `T_cert=30 (k=1), 28 (k=2), 27 (k=4)`, still one step above the numerical `T_min=26`. The deficit is not only the tail: `k<=4` loses `log(theta_4/(3e^{-4Delta})) / Delta ~ 1` time step. Using the report `theta_{16}=0.005414` (separate quadrature grid; grid caveat retained) gives `T_need=25.614 -> 26`. Thus at `beta=2` the `T_min=26` target needs **either `k=8/16` certified trace brackets or a flux-triplet-resolved bound**, not just a stronger gap bracket.

6. **Consumer reading for C02/report.** (i) Do not spend slots computing `nmax=5/6` hoping the raw-`||K||` tail closes `beta=2` gap certification; the `sqrt(mu)` bottleneck forces `nmax>=8` (or a materially sharper positivity/Cauchy-Schwarz tail). (ii) If using the report all-`T` corollary at the `T_min=26` crossing, include `k=8/16` trace brackets or the `m_f=3` triplet form. (iii) The 2D result shows finite-box passage is not monotone in `beta`: every fixed 2D box has a finite ceiling, while the principal `beta_N ∝ N²` path has the exact threshold `x_B=9.0108526119`; any 4D finite-box claim must keep the moving-box/continuum quantifier explicit.

## 1. Proofs

### 1.1 2D SU(2) fixed-box ceiling (`PROVED`)
On a spatial ring of length `L`, gauge reduction leaves one holonomy per irrep `m>=0`, with transfer eigenvalue `e_m(beta)^L`, `e_m=(I_m-I_{m+2})/(m+1)=2I_{m+1}(beta)/beta`. Hence `Z_{L,T}=sum_m e_m^{LT}` and
`X_{L,T}=log sum_m (e_m/e_0)^{LT}=log sum_m (I_{m+1}(beta)/I_1(beta))^{LT}`.
For each fixed `m`, `I_{m+1}(beta)/I_1(beta)->1` as `beta->infinity` (standard Debye asymptotic `I_nu(beta) ~ e^beta/sqrt(2 pi beta)` at fixed `nu`). For any `M`, `sum_{m<M}(...)^{LT} >= M(1-o(1))`, so `liminf X_{L,T} >= log M` for every `M`; therefore `X_{L,T}->+infinity`. Since `X_{L,T}(0)=0`, continuity gives for every `c>0` a finite `beta_*(L,T)` with `X_{L,T}(beta)>c` for all `beta>=beta_*`. `checks.py` bisects the unique crossing for `L=2T` and reproduces `x_B=9.0108526119` from the continuum sum `Z(x)=sum_m e^{-x m(m+2)/3}`.

### 1.2 Trace-floor lemma (`PROVED`)
For `T_{ab}=sqrt(D_a D_b) K_{ab}`, `B=PTP`, `Tr T - Tr B = Tr(QTQ) = sum_{a in Q} D_a K_{aa}` (only diagonal `K_{aa}` enters). Since each plaquette weight lies in `[e^{-beta},e^{beta}]`, `K` is multiplication by a function in `[e^{-3beta},e^{3beta}]`, so `e^{-3beta} <= K_{aa} <= e^{3beta}` for every normalized basis state. This proves both inequalities. Equality at the lower end is approached only if every omitted state concentrates where all three plaquette weights are `~e^{-beta}`; hence the e^{6beta} span is the exact worst-case uncertainty of raw multiplication bounds.

### 1.3 Square-root gap lemma (`PROVED`)
Cauchy interlacing/min-max for a compression of a positive operator gives `lambda_j(T) >= lambda_j(B)` for shared indices, in particular `lambda_0^F >= lambda_0^P` and `lambda_1^F >= lambda_1^P`. earlier working reports proves `lambda_1^F <= (sqrt(lambda_1^P)+sqrt(mu_e))^2` for the sector operator and its tail `mu_e=e^{3beta} max_i c_{n_i^{next}} prod_{j!=i} c_{e_j}` (using `||Q_e T_e Q_e||<=mu_e` and positivity). Dividing by `lambda_0^P` and taking `-log` gives `Delta_lo = Delta^P - 2 log(1+sqrt(mu_e/lambda_1^P))`. The loss `2log(1+rho)` is `Theta(sqrt(mu_e))`, proving the quadratic requirement.

### 1.4 Erratum proof and trace-power repair (`PROVED`)
The counterexample in §0.2 is exact rational arithmetic. For positive `T`, the compression `PTP` satisfies `lambda_j(PTP) <= lambda_j(T)` by Cauchy interlacing, so `Tr(PTP)^t <= Tr T^t` for every `t>0`; but `PTP <= T` itself is false and cannot be used to expand `T^t-B^t` with nonnegative factors. The `t=1` trace bound is the diagonal identity above; the `t=2` bound follows from the exact block decomposition `Tr T^2 = Tr((PTP)^2)+2||PTQ||_2^2+Tr((QTQ)^2)` and Cauchy-Schwarz as in report Lemma 3.1.

## 2. Code and scope
`checks.py` (pure Python 3 stdlib, deterministic, ~2 s) computes every number quoted above: 2D fixed-box divergence samples and ceiling bisections, heat-kernel `x_B`, exact LJ/mcount triple sums `Tr(QD)` and `mu_1(N)` at `beta=1.5,2`, the report `T_cert=78` reproduction, the N=8 oracle `T_cert=27/26`, and the 2x2 `PTP` counterexample. `checks.log` is the captured output, ending `ALL report CHECKS COMPLETED`.

**Labels:** 2D fixed-box divergence/ceiling `PROVED`; trace-floor and square-root gap lemmas `PROVED`; `PTP<=T` counterexample and proof erratum `PROVED`/`ERRATUM`; tail table, crossings and oracle extrapolations `NUMERICAL` (exact analytic algebra; double-precision Bessel/triple sums); `T_cert` reproduction `PROVED-CONDITIONAL` on the stored report brackets; convergent `theta_16` illustration mixes the report quadrature grid and is `NUMERICAL` only. **Actual 4D SU(2) Wilson continuum crossover trace `X_cont<=1/8192` remains `OPEN`; no statement here is a 4D continuum or top-tier/a candidate result Wilson theorem.**

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
