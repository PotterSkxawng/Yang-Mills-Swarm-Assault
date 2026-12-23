# Higher-chaos exact truncation: certified `m=5` Gaussian intervals, SU(2) character certificates, and the first-chaos upper-bound question

**Slot:** report (Opening 18 scout, wave report) · **Date:** 2026-12-23
**Scope:** finite-dimensional exact-truncation testbeds (report 1D Gaussian block-averaging model; SU(2) single-plaquette character chaos and product-Haar ANOVA). **No 4D SU(2) Wilson weak-coupling estimate or continuation claim is made; the Clay problem remains open.**
**Labels:** `PROVED` (exact rational algebra/arithmetic), `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`; `QUOTE` for prior results not re-proved here.

---

## 0. Executive summary

1. **Massive Gaussian, reduced torus `L=2, n'=2, m^2=1`, chaos `m=2..5` (`PROVED`, exact rational certificates).** All seven block-averaging constants `(||S||, eps_X, alpha, beta, delta^2, eps_D, ell)` now have two-sided certified rational intervals at `m=2,3,4,5` (dims `10,20,35,56`), computed by exact `Fraction` PSD tests on the symmetric G-metric pencils plus exact rational Rayleigh quotients; no floating point enters a certificate condition. Consequences certified: `alpha` increases strictly `m=1..5` (`8/9 < ... < 0.998455 < 1`); `delta^2` peaks at `m=3` (`0.0304493`); `ell` peaks at `m=4` (`0.0705016`); `||S||, eps_X, beta, eps_D` decrease strictly on `m=1..5`.
2. **Massive Gaussian `L=4, n'=4, m=2` (`PROVED`, exact rational intervals).** All seven constants at the standard torus are certified two-sided and match prior double-precision tables: `alpha in [0.961862868,0.961863]`, `delta^2 in [0.019745011,0.0197455]`, `ell in [0.027945734,0.027946]`, `beta in [1.162027918,1.162028]`, `eps_D in [0.133599151,0.1336]`, `||S|| in [1.423210332,1.423211]`, `eps_X in [0.206657852,0.206658]`; exact interval comparison shows `alpha,delta^2,ell` at `m=2` strictly exceed their `m=1` intervals.
3. **Product Gaussian exact rational rows `m=5..8` at `L=4,n=2` and `L=8,m=1..4` (`PROVED`, exact enumeration).** `m=5` gives `||S||=9/16`, `eps_X=9/112`, `beta=29/28`, `delta^2=559/117600`, `eps_D=1/32`, `ell=79/6144`; `m=6..8` rows extend exact values. Cumulative maxima through `m=8` remain at `m=1` for `||S||,eps_X` and `m=2` for `beta,delta^2,eps_D,ell`. At `L=8`, `||S||_1=1 < ||S||_2=2 < ||S||_3=9/4`, `beta: 1,29/28,23/22,299/280`, `eps_D: 0,1/32,1/24,1/16`, confirming the product `L=8` first-chaos failure exactly.
4. **SU(2) single-plaquette character chaos (`PROVED` exact rational interval certificates at `beta=1/2,1,2`).** Bessel values are bracketed by exact rational partial sums plus geometric majorants. First-character-degree (`D=1`) truncation strictly understates every raw moment `E_beta[chi_1^k]`, `k>=2`, for all `beta>0` (nonnegative fusion coefficients); at `beta=2`, the `D=1` 3x3 Hankel determinant is exactly `1-2t_1^2`, certified `<0` (lies in `[-0.500795,-0.500794]`) while the full measure determinant is certified `>0` (`~0.40966`), so the first-character truncated moment functional is not a positive measure. Individual cumulant comparisons are not uniform in direction: certified examples have `D=1` above full (`kappa_8` at `beta=1/2`; `kappa_3,kappa_5` at `beta=2`) and below full (`kappa_8` at `beta=1`, `19.19` vs `1.36`). Exact integer Haar cumulants are reproduced through `kappa_30`.
5. **First-chaos upper bound: not general, yes in special chaos-rigid channels, never certifiable from a finite truncation alone.** Wiener chaos sectors are orthogonal, so the all-chaos value is `sup_m` and the cumulative truncation `max_{m<=D}` is a monotone lower bound. Exact rational counterexamples: product `beta,delta^2,eps_D,ell` at `m=2`; product `||S||` at `L=8,m=2`; massive `alpha` (`m=2..5`, and `liminf_m alpha_m>=1` via the single-site Wick-power vector); massive `delta^2,ell` at `m=2`. Positive exact cases: product Gaussian `alpha_m=1` for every `m` (first chaos exact), and product Gaussian `eps_X` all-chaos supremum `1/(2n+1)` attained at `m=1` (binary-support monotonicity plus per-gap certificate `phi(d)>=0`). Massive `||S||,eps_X,beta,eps_D` first chaos is largest through `m=5` at `L=2` and `m=2` at `L=4`, but the all-chaos tail is `OPEN`.

---

## 1. Setup and conventions

report 1D periodic torus `M=2L`, coarse blocks `{2y,2y+1}`, fine cube `V'_x={x,...,x+n'-1}` (`n'=2n`), coarse cube `T_c(y)={y,...,y+n-1}`, `a=L/n`; touching-block `Q_T(x)` projects onto exterior blocks for `V'_x` (can be `n+1` blocks for odd `x`), distinct from the `n`-consecutive `T_c(y)` used in `T_B`. Product covariance `C=I_M`; massive `C=(m^2 I+L_periodic)^{-1}` with `m^2=1`. On `m`-th Wiener chaos, operators are `T_0=I-(1/M)sum_x Sym^m(Q'_x)`, `T_A=I-Sym^m(Q_par)`, `T_B=Sym^m(Q_par)(I-(1/L)sum_y Sym^m(Q_{T_c(y)}))Sym^m(Q_par)`, with the standard block-averaging constants (`PROJECTOR_EXACT`; see `research/HIGHER_CHAOS_TRUNCATION.md` for prior context). The harmonic truncation at depth `D` is the cumulative maximum over `1<=m<=D` (or the corresponding extremum for `eps_D`/`ell`), while each row is a single chaos degree.

Exact certification method for the massive tables: rational matrices are built in the Wick-monomial basis with exact Gram `G`; upper bounds are certified by exact rational PSD of `hi*B - A` (`G T_A,G T_B,G T_0` symmetric pencils; coarse restrictions for `||S||,eps_X,eps_D,ell`; for `delta^2`, an exact rank factor `G T_B=W K W^T` reduces the pencil to `(K A_red K,K)` with `A_red=W^T T^{-1} T_A T^{-1} G^{-1}W` computed by exact rational solves); lower bounds are exact rational Rayleigh quotients of explicit rational vectors. Floats only propose candidates.

---

## 2. Massive Gaussian certified intervals

### 2.1 `L=2, n'=2, m^2=1` (`m=1..5`; `m=2..5` rational PSD-certified)

| `m` | `||S||` | `eps_X` | `alpha` | `beta` | `delta^2` | `eps_D` | `ell` |
|---:|---|---|---|---|---|---|---|
| 1 | 3/2 | 3/5 | 8/9 | 4/3 | 0 | 1/4 | 0 |
| 2 | 9/8 (exact) | [0.401484153, 0.401485000] | [0.957445933, 0.957446000] | [1.287451475, 1.287452000] | [0.023123939, 0.023124000] | [0.209519400, 0.209520000] | [0.050488901, 0.050490000] |
| 3 | [0.843749999, 0.843750000] | [0.280269353, 0.280270000] | [0.985062632, 0.985063000] | [1.227239916, 1.227240000] | [0.030449286, 0.030449500] | [0.167475128, 0.167476000] | [0.069587601, 0.069588000] |
| 4 | [0.632812500, 0.632813000] | [0.199634254, 0.199635000] | [0.995085957, 0.995086000] | [1.178187636, 1.178188000] | [0.030354328, 0.030354500] | [0.132272653, 0.132273000] | [0.070501581, 0.070502000] |
| 5 | [0.474609375, 0.474610000] | [0.143776027, 0.143777000] | [0.998455007, 0.998455500] | [1.138547444, 1.138548000] | [0.026784189, 0.026784500] | [0.103297398, 0.103298000] | [0.062676302, 0.062678000] |

All interval widths `<= 2e-6`. Certified strict comparisons (`PROVED`): `alpha` strictly increases `m=1..5` and `alpha_5<1`; `delta^2` peaks at `m=3`; `ell` peaks at `m=4`; `||S||,eps_X,beta,eps_D` strictly decrease `m=1..5`. `BL` upper bounds are `3/2,9/8,27/32,81/128,243/512` for `m=1..5` (exact for `m=1,2`; lower bounds within `2e-15` for `m>=3`).

### 2.2 `L=4, n'=4, m^2=1, m=2`

`dim Sym^2(R^8)=36`, coarse dim `10`; all seven constants have certified rational intervals: `||S|| in [1.423210332,1.423211]`, `eps_X in [0.206657852,0.206658]`, `alpha in [0.961862868,0.961863]`, `beta in [1.162027918,1.162028]`, `delta^2 in [0.019745011,0.0197455]`, `eps_D in [0.133599151,0.133600]`, `ell in [0.027945734,0.027946]`. Exact comparison with certified `m=1` intervals gives `alpha,delta^2,ell` strictly larger at `m=2`, and `||S||,eps_X,beta,eps_D` strictly smaller.

---

## 3. Product Gaussian exact rational rows

`L=4,n=2` (exact `Fraction` occupation-basis evaluation):

| `m` | `||S||` | `eps_X` | `beta` | `delta^2` | `eps_D` | `ell` |
|---:|---|---|---|---|---|---|
| 5 | 9/16 | 9/112 | 29/28 | 559/117600 | 1/32 | 79/6144 |
| 6 | 17/32 | 17/224 | 29/28 | 1927/470400 | 1/32 | 287/24576 |
| 7 | 33/64 | 33/448 | 29/28 | 1009/268800 | 1/32 | 1087/98304 |
| 8 | 65/128 | 65/896 | 29/28 | 5387/1505280 | 1/32 | 4223/393216 |

`alpha_m=1` for all evaluated `m`; cumulative maxima through `m=8` remain `m=1` for `||S||,eps_X` and `m=2` for `beta,delta^2,eps_D,ell`. Companion independent Opening-18 checks extend the exact table to `m=12` and agree on every overlapping entry.

`L=8,n=2`:

| `m` | `||S||` | `eps_X` | `beta` | `delta^2` | `eps_D` | `ell` |
|---:|---|---|---|---|---|---|
| 1 | 1 | 1/5 | 1 | 0 | 0 | 0 |
| 2 | 2 | 1/5 | 29/28 | 1/100 | 1/32 | 1/48 |
| 3 | 9/4 | 1/6 | 23/22 | 29/3675 | 1/24 | 7/384 |
| 4 | 2 | 7/48 | 299/280 | 1/160 | 1/16 | 1/48 |

---

## 4. SU(2) single-plaquette character chaos

Model: `dmu_beta(U)=exp(beta cos theta)dU/a_0(beta)`, `a_0=2I_1(beta)/beta`; density `1+sum_{n>=1}t_n(beta) chi_{n/2}` with `t_n=(n+1)I_{n+1}/I_1>0`, `t_n <= (beta/2)^n/n!`, and fusion moments `E[chi_1^k]=sum_r [C(k,r)-C(k,r-1)]t_{k-2r}`. Exact rational Bessel intervals at `beta=1/2,1,2` (`t_1(1)=0.480387447740`, `t_2(1)=0.117675313559`) certify:
- **Moments:** `E_beta[chi_1^k] > E^{D=1}_beta[chi_1^k]` strictly for every `k=2..8` at `beta=1/2,1,2` (exact rational interval comparisons); analytically `PROVED` for all `k>=2, beta>0` because all higher fusion coefficients are nonnegative and at least one positive higher-degree term occurs. Thus first-character truncation is a strict lower bound for all raw moments `k>=2`.
- **Hankel positivity failure:** the `D=1` truncated moment functional has 3x3 Hankel determinant exactly `1-2t_1^2`; at `beta=2` it lies in `[-0.500795,-0.500794]<0` (certified), while the full measure's 3x3 determinant is certified positive (`~0.40966`). Hence the `D=1` functional is not a positive measure and cannot be an upper-bounding comparison measure. Independently, `q(X)=(2-X)^5>=0` has `E_{D<=1}[q]<0` at `beta=2` since `t_1(2)>17/20`.
- **Cumulants:** direction is not uniform. Certified interval comparisons include `kappa_8(beta=1)`: full `~19.19 > D=1 ~1.36`; `kappa_8(beta=1/2)`: `D=1 ~-22.55 > full ~-26.75` (truncation is an upper bound for this cumulant); at `beta=2`, `kappa_3,kappa_5` have `D=1>full` while `kappa_4,kappa_6` have `full>D=1`.
- **Exact Haar cumulants:** `kappa_{2k}=2^{2k}(2k)![beta^{2k}]log a_0(beta)` are integers through `kappa_30` (`1,-1,5,-56,1092,-32670,1387815,-79389310,5882844968,...`); exact `t_n,p_n` series through `beta^10` as in prior work.
- **Product-Haar ANOVA (quoted/proved prior, exact fractions checked):** `E[chi_i(U)chi_j(V)|W=UV]=delta_ij chi_i(W)/(i+1)`; diagonal sector coarse rank fraction `1/(i+1)^2`; truncated coarse fraction over spins `p,q<=P` is `1/sum_{p<=P}(p+1)^2=6/((P+1)(P+2)(2P+3))` (`P=2,4,8,16,32`: `1/14,1/55,1/285,1/1785,1/12529`). This is a scalar link-variable ANOVA, not a gauge-invariant 4D Wilson statement.

---

## 5. Is first-chaos truncation ever an upper bound?

**Quantifier lemma (`PROVED`).** Chaos sectors are orthogonal, so each block-averaging constant is `sup_m X_m`, and cumulative truncation `X_{\le D}=max_{m<=D}X_m` is monotone nondecreasing in `D` and bounded above by `X_inf`. A finite truncation is a lower bound on `sup_m`; it is an upper bound only if one proves `X_m<=X_1` for every `m>=2`.

**Exact counterexamples (`COUNTEREXAMPLE`, `PROVED` exact rational).** Product `L=4`: `(beta,delta^2,eps_D,ell)` at `m=1` is `(1,0,0,0)`, at `m=2` is `(15/14,1/100,1/16,1/48)`; product `L=8`: `||S||_1=1<||S||_2=2<||S||_3=9/4`; massive `L=2`: `alpha_1<...<alpha_5`, `delta^2_1=0<delta^2_2<delta^2_3>delta^2_4>delta^2_5`, `ell_1=0<ell_2<ell_3<ell_4>ell_5`; massive `L=4,m=2`: `alpha,delta^2,ell` exceed their certified `m=1` intervals; massive `alpha` also satisfies `liminf_m alpha_m>=1>alpha_1=110/117` (single-site Wick-power vector, prior result); SU(2) raw moments `k>=2` strictly exceed `D=1`.

**Exact positive cases (`PROVED`).** Product Gaussian `alpha_m=1` for every `m` (first chaos is exact all-chaos value); product Gaussian `eps_X` all-chaos supremum is `1/(2n+1)` attained at `m=1` (binary-support monotonicity: replacing multiplicities by binary support does not decrease `S` and leaves `A`; per-gap `phi(d)=2d-max(0,d-n)-max(0,d-(n+1))-(2n+1)w(d)>=0`, checked for `n<=12,d<=60`). Massive `L=2` first chaos is largest through `m=5` for `||S||,eps_X,beta,eps_D`, and massive `L=4` through `m=2` (all-chaos tail `OPEN`; massive `L=8,m=2` `||S||` first-chaos failure is `NUMERICAL` in prior work). SU(2) cumulants can have `D=1` above full for individual orders/couplings as listed above.

**Answer.** First-chaos truncation is not an upper bound in general; it is an exact all-chaos upper bound in special chaos-rigid channels (product `alpha`, product `eps_X`), and order-dependent for SU(2) cumulants. No finite-depth check can certify `sup_m` without a tail argument.

---

## 6. Open items and credits

**OPEN:** actual 4D SU(2) Wilson all-chaos uniform constants (no a breakthrough claim); exact rational certification of massive `L=4,m=3..5` (dims 120,330,792) and all-chaos tails (`alpha_m<=1` for all finite `m`; massive `delta^2,ell` decay beyond `m=5`; product `beta` all-chaos supremum); exact certification of massive `L=8,m=2` `||S||` counterexample; multi-plaquette/4D SU(2) character chaos.

**Credits (method analogues only, no proof input):** an external public claim, "The periodic spin-one Haldane gap" (Sept 24, 2026, `openai/math`); T. Grover, arXiv:2611.07400; rStation papers (AI-generated, unrefereed; `https://rstation.ai/problems/yang_mills/papers`, paper #4 total-purity recursion, cited only); A. Francescato, Hexagon `2612.00919v3`/`2612.03348v2` (3D SU(2), unrefereed, CC-BY-4.0); Yi Yu, Zenodo `25530047` (unrefereed, no licence listed; rational-certificate workflow analogue); Shoal `shoal/yang-mills-mass-gap` issues #8/#11 and an external public claim `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0) for verification/statement context. Internal campaign lineage: report `PROJECTOR_EXACT`, report..118 Opening 13 reports, and concurrent Opening-18 sibling reports (report/158/164) whose overlapping exact values agree. All code made for this report is pure Python 3 stdlib (`Fraction`).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
