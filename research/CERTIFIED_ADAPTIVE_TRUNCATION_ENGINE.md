# Certified Adaptive Character Truncation and Sharp Multi-Plaquette Tail-Majorant Engine

**Scope:** pure-stdlib directed-rounding interval engine, exact theorems for SU(2) character truncation, sharp multi-plaquette product constants, direct positivity certificates, tuned-box stress tests, and audited inherited constants. Actual 4D SU(2) Wilson measures are not product measures; no actual-Wilson mass-gap or H2 theorem is claimed.

## 0. Results at a glance

- `PROVED` - exact single-plaquette additive truncation constant `eta_N = (sum_{n>N}(n+1)^2 r_n^2)^{1/2}` and sharp multi-plaquette product theorem: for a product of `m` central character densities on `SU(2)^m` with exact or heterogeneous truncation degrees `N_i`,
  \[
  \|E_Q-E_{Q^{(N)}}\|_{L^2\to\mathbb R}
  =\Bigl(\prod_{i=1}^m S_i-\prod_{i=1}^m S_i(N_i)\Bigr)^{1/2},
  \qquad S_i=\sum_{n\ge0}(n+1)^2r_{i,n}^2,\quad S_i(N_i)=\sum_{n\le N_i}(n+1)^2r_{i,n}^2.
  \]
  The dual norm is attained by the normalized difference density. It is computed cancellation-free by the positive recursion `D_new = D*S_N + A*t`.
- `PROVED` - polynomial exactness: every character monomial of multi-degree `<=N` has zero additive expectation error; non-exactness for degree `>N` equals the exact nonzero product coefficient. Verified by exact `Fraction` enumeration for rational non-Wilson laws `q(x)=(1+\alpha x)^2/(1+\alpha^2/4)`.
- `PROVED` (obstruction) - the full-product unnormalized additive constant is **not** volume-uniform: `S(\beta)>1` for every `\beta>0`, so `eta_{prod}` grows like `S^{m/2}` (at `\beta=10`, certified `eta_prod` runs from `1.28e-8` at `m=2` to `5.85` at `m=16`). The volume-uniform form is the local-subset/factorized lemma (constant depends only on the number of plaquettes supporting the observable), not a naive bound for the full product density in unnormalized `L^2`.
- `PROVED` - direct interval positivity certificates closing previously open cases:
  `q_{10}(5)>0`, `q_{44}(20)>0`, and `q_{66}(30)>0`, with `q_9(5)`, `q_{43}(20)`, `q_{65}(30)` strictly negative at `x=-1`. Hence `N_pos(5)=10`, `N_pos(20)=44`, `N_pos(30)=66` by direct polynomial branch-and-bound, not via `delta_N<1` (where `delta_{44}(20)=1.90>1`, `delta_{66}(30)=3.86>1`).
- `PROVED` - certified high-order Taylor positivity certifier for degree-`N` polynomials in the Chebyshev-U basis: pointwise derivatives to order `K=12` plus rigorous Lagrange remainder defeat the interval-dependency blow-up near a near-double zero.
- `PROVED` - adaptive schedule theorem/table: the additive criterion `eta_N<=tau` gives certified minimal degrees `N_add`; at `\beta=10,50` it saves 9-87 modes over the multiplicative `delta_N<=tau` criterion, including the `O(1/n)` target `3/(16 n^2)`.
- `PROVED` - exact rational non-Wilson testbed: `\alpha=1/2` gives `S=354/289`, `m=2,N=1` tail `707/83521`; `\alpha=3` gives `S=394/169`, `m=2,N=1` tail `57267/28561`; all sharp-square enumerations and polynomial-exactness identities verified with `Fraction` arithmetic (`64 PASS / 0 FAIL`).
- `NUMERICAL`/audited - inherited constants reproduced; the prior-wave `\delta_{14}(5)` label erratum is confirmed: the true relative tail is `\delta_{14}(5)\approx2.9005\times10^{-3}`, while `1.9543\times10^{-5}` is the unweighted sum `\sum_{n>14}(n+1)^2c_n`, not `\delta`.
- `OPEN` - volume-uniform additive truncation for the actual coupled 4D Wilson measure (Bianchi constraint/plaquette sharing), application to actual non-Wilson coarse tower laws, and all actual-Wilson mass-gap conclusions.

## 1. Exact additive truncation theorems

### 1.1 Single plaquette (sharp dual norm)

Let `dg` be normalized SU(2) class measure, `\chi_n=U_n(\cos\theta)`, `\int\chi_m\chi_n\,dg=\delta_{mn}`, and
`q_N=\sum_{n=0}^N(n+1)r_n\chi_n`. For a real class function `f=\sum f_n\chi_n\in L^2(dg)`, orthonormality gives
\[
E_{q}[f]-E_{q_N}[f]=\sum_{n>N}(n+1)r_nf_n.
\]
Cauchy-Schwarz yields `|E_q[f]-E_{q_N}[f]|\le\eta_N\|f\|_2`, `\eta_N^2=\sum_{n>N}(n+1)^2r_n^2`. Evaluating on `g_N=\eta_N^{-1}\sum_{n>N}(n+1)r_n\chi_n` (finite truncations converge in `L^2`) attains the norm, so `\eta_N` is exact and no smaller additive `L^2` constant exists. The `L^1` companion is `\kappa_N=\sum_{n>N}(n+1)r_n`; the multiplicative relative-tail constant is `\delta_N=e^\beta c_0\sum_{n>N}(n+1)^2r_n`, `c_0=2I_1(\beta)/\beta`. These are distinct constants; in particular `\delta_N` is not an additive `L^2` bound.

### 1.2 Multi-plaquette product theorem (heterogeneous/tuned box)

Let `Q=\prod_{i=1}^m q_i` on `SU(2)^m` with product Haar measure and central class densities
`q_i=\sum_{n\ge0}(n+1)r_{i,n}\chi_n`, `r_{i,0}=1`, `S_i=\sum_{n\ge0}(n+1)^2r_{i,n}^2<\infty`. Let `Q^{(N)}=\prod_i q_i^{(N_i)}`, `q_i^{(N_i)}=\sum_{n\le N_i}(n+1)r_{i,n}\chi_n`. The product characters `\chi_{\mathbf n}=\prod_i\chi_{n_i}` form an orthonormal basis of the class-function `L^2` space, and
\[
\|Q-Q^{(N)}\|_2^2
=\sum_{\max_i?}\prod_i(n_i+1)^2r_{i,n_i}^2
=\prod_i S_i-\prod_i S_i(N_i).
\]
Since `E_Q[f]-E_{Q^{(N)}}[f]=\langle Q-Q^{(N)},f\rangle`, the operator norm equals `\|Q-Q^{(N)}\|_2`; taking `f=(Q-Q^{(N)})/\|Q-Q^{(N)}\|_2` attains it. This proves the theorem, including signed central coefficients whenever the sums are finite, and coordinatewise degrees `N_i` suited to a tuned box. It also yields exact polynomial exactness for all `f` with character support in `\prod_i\{0,\dots,N_i\}`, and the local-subset version: if `f` depends only on plaquettes in `B`, the error constant is the same formula restricted to `B`, independent of the total volume `m`.

For computation, `\prod S_i-\prod S_i(N_i)` is evaluated without cancellation by the positive recursion
`A_0=D_0=1`, `t_i=S_i-S_i(N_i)\ge0`, `D_{i+1}=D_i S_i(N_i)+A_i t_i`, `A_{i+1}=A_i S_i`. All `D_i\ge0`; this is essential when tails are `10^{-80}` and `\prod S_i\gg t`.

### 1.3 Volume-uniformity obstruction (PROVED)

For Wilson `q_\beta=e^{\beta x}/c_0` with `x=\cos\theta`, `S(\beta)=\int q_\beta^2\,dg=\beta I_1(2\beta)/(4I_1(\beta)^2)>1` for every `\beta>0` (because `q_\beta` is nonconstant and `\int q_\beta=1`, so `\int q_\beta^2>1`). Consequently for `m` identical plaquettes with common truncation `N`, `\eta_{prod}^2=S^m-S_N^m\ge S^{m-1}(S-S_N)`, so the full-product unnormalized `L^2` constant grows at least as `S^{(m-1)/2}`. At `\beta=10`, `S\approx14.8773167`, and the certified run gives `\eta_prod=1.2827e-8` (`m=2`), `2.6988e-7` (`m=4`), `8.4477e-5` (`m=8`), `5.8526` (`m=16`) with `N=22`. Thus no unnormalized `m`-uniform additive `L^2` truncation constant exists for the full product law; the correct volume-uniform statements are the local-subset lemma above or ratio/normalized formulations.

## 2. Interval-certified engine

`engine.py` implements pure-stdlib directed-rounding arithmetic with `decimal.Decimal` `ROUND_FLOOR` for every lower endpoint and `ROUND_CEILING` for every upper endpoint; no floating point enters any sign decision or certified enclosure.

- **Positive series:** `e^\beta` and `I_1(\beta)` use positive power series with explicit geometric tail bounds. A prior bug class (unary minus rounding through the global decimal context) was eliminated by using directed context `minus` in interval negation; exact cancellation tests and the tail identity `S-S_N=\eta_N^2` are included as self-audits.
- **Bessel ratio sweep:** `t_m=I_{m+1}/I_m=1/(a_m+t_{m+1})`, `a_m=2(m+1)/\beta`, with proved terminal enclosure `t_M\in[0,1/a_M]` and one backward interval sweep gives certified enclosures for all `r_n=\prod_{k=1}^n t_k` in `O(N)` interval operations. This avoids the slow contraction of the continued fraction near `m=1` at large `\beta` while remaining fully rigorous.
- **Tail constants:** exact interval enclosures of `\eta_N^2`, `\eta_N`, `\kappa_N`, `T_N=\sum_{n>N}(n+1)^2r_n`, and `\delta_N=e^\beta c_0T_N`, with finite partial sums plus proved geometric far-tail majorants; explicit geometric majorants of report Lemma B and a certified 3-term continued-fraction upper bound are also exported.
- **Positivity certifier:** for `P_N(x)=\sum_{n=0}^N(n+1)r_nU_n(x)` on `[-1,1]`, `certify_q_positive` evaluates pointwise derivatives `P^{(0)},\dots,P^{(K)}` at the interval center via the exact recurrence for `U_n^{(k)}`, evaluates a Taylor polynomial in `t=x-m`, and adds the rigorous Lagrange remainder `|P^{(K+1)}(\xi)|h^{K+1}/(K+1)!` with `K=12`. Adaptive interval subdivision then certifies positivity; all signs are outward-rounded.
- **Product and rational layers:** cancellation-free product tail DP; exact `Fraction` rational central laws and exact moment integration `E[x^{2k}]=C_k/4^k`; certified Lemma T perturbation enclosure `|\lambda_N-\lambda|\le(\lambda+1)\varepsilon/(\beta_0-\varepsilon)`.

## 3. Certified computations and audits

### 3.1 Single-plaquette constants (outward-rounded intervals)

| `\beta,N` | `\eta_N` (midpoint of certified interval) | `\delta_N` | `\kappa_N` | `r_{N+1}` | geometric `\eta` ratio upper |
|---:|---:|---:|---:|---:|---:|
| 10, 22 | `2.35156982e-9` | `0.820571905` | `2.87629719e-9` | `9.59912696e-11` | `1.003595` |
| 20, 44 | `1.61638468e-17` | `1.90068373` | `1.99473404e-17` | `3.43678165e-19` | `1.003116` |
| 50, 112 | `7.44217813e-44` | `0.633202691` | `9.20427521e-44` | `6.38293099e-46` | `1.002584` |
| 100, 224 | `3.33078865e-87` | `0.536407725` | `4.12736912e-87` | `1.44048177e-89` | `1.002457` |

The geometric majorant `\delta` ratios are `1.024140, 1.019372, 1.015300, 1.014190`; these reproduce the inherited truncation tables and confirm the strict upper-bound constants `\delta_{22}(10)<0.840381`, `\delta_{112}(50)<0.642891`, `\delta_{224}(100)<0.544020`. At `(\beta,N)=(10,28)` the certified 3-term continued-fraction majorant reduces `\eta^2` upper bound from `7.884568e-27` to `7.858303e-27` (ratio `0.996669`); at `(50,118)` from `3.188117e-95` to `3.174580e-95` (ratio `0.995754`). At `\beta=5,N=14`, the engine certifies `\delta_{14}(5)\approx2.9004995e-3` and unweighted `\sum_{n>14}(n+1)^2c_n\approx1.954341e-5`, confirming the inherited label erratum (the `1.9543e-5` figure is not `\delta_{14}`).

### 3.2 Direct positivity certificates (new PROVED thresholds)

Each certificate proves global positivity on `[-1,1]` via outward-rounded adaptive Taylor branch-and-bound, and proves negativity of the preceding degree at the exact rational point `x=-1`:

| `\beta` | positive `N` | intervals used | certified lower bound | `q_{N-1}(-1)` certified upper bound | status |
|---:|---:|---:|---:|---:|---|
| 5 | 10 | 18 | `+7.54403e-5` | `-3.290661e-3` | `PROVED` |
| 20 | 44 | 76 | `+3.95309e-17` | `-2.258771e-15` | `PROVED` |
| 30 | 66 | 322 | `+3.58100e-25` | `-1.914511e-23` | `PROVED` |

Thus `N_pos(5)=10`, `N_pos(20)=44`, `N_pos(30)=66` are proved by direct polynomial positivity, not by the multiplicative `\delta_N<1` route (which fails at all three: `\delta_{10}(5)=2.17`, `\delta_{44}(20)=1.90`, `\delta_{66}(30)=3.86`). The `\beta=30` run was obtained with the same script (default `K=12`, 322 intervals, runtime about 55 s; `--skip-pos30` gives the faster 5/20 log). Direct positivity for `\beta=40,60,80` remains `OPEN` in this note; their `N_pos` values from high-precision scans remain `NUMERICAL`.

### 3.3 Multi-plaquette / tuned-box certified constants

All Wilson product entries use certified `S(\beta)` and `S_N(\beta)` intervals. Representative certified values:

| product law | truncation degrees | `\eta_{prod}` certified | note |
|---|---|---:|---|
| `\beta=10`, `m=2` | 22,22 | `1.28272979e-8` | homogeneous |
| `\beta=10`, `m=4` | 22 x4 | `2.69882539e-7` | homogeneous |
| `\beta=10`, `m=8` | 22 x8 | `8.44771014e-5` | homogeneous |
| `\beta=10`, `m=16` | 22 x16 | `5.85264845` | volume-growth obstruction |
| `[5,10,20,30,50,100]` | `[10,22,44,66,112,224]` | `5.66858586` | hetero certified `N_pos` |
| `[5,10,20]` | `[44,44,44]` | `1.48031868e-16` | common degree 44 |
| `[5,50,100]` | `[224,224,224]` | `<4.9752e-40` | extreme-ratio certified upper |

The heterogeneous `[5,10,20,30,50,100]` row is the tuned-box stress test: every coordinate is truncated at its certified positivity-optimal degree, the product sharp constant is finite, and the exact product DP yields a tight enclosure. The first-order union bound equals the exact constant here to displayed precision because cross-tail terms are negligible relative to single-tail terms at these couplings. At `\beta=10`, `m=16`, the sharp constant exceeds 1, quantitatively showing why the unnormalized product statement cannot be volume-uniform; for a local observable supported on `k` coordinates, use the restricted `B`-formula, which stays `O(1)` in `m`.

### 3.4 Exact rational non-Wilson product laws (`Fraction` certificates)

For `q(x)=(1+\alpha x)^2/(1+\alpha^2/4)` (positive by an exact square), exact rational coefficients are `r_1=\alpha/(2Z)`, `r_2=\alpha^2/(12Z)`, `Z=1+\alpha^2/4`, `S=\sum(n+1)^2r_n^2`. The engine and independent self-check confirm:

- `\alpha=1/2`: `S=354/289`; `m=2`: `\eta^2(N=0)=41795/83521`, `\eta^2(N=1)=707/83521`, `\eta^2(N=2)=0`; `m=4`: `N=0` gives `8728342415/6975757441`, `N=1` gives `176696975/6975757441`.
- `\alpha=3`: `S=394/169`; `m=2`: `N=0` gives `126675/28561`, `N=1` gives `57267/28561`; `m=4`: `N=0` gives `23282484975/815730721`, `N=1` gives `14500290735/815730721`.
- All entries equal the exact sum of squares of omitted product character coefficients (enumerated over `\{0,1,2\}^m`), proving sharpness algebraically with no transcendental arithmetic; polynomial exactness holds exactly for all monomials of degree `\le N` and fails by the exact product coefficient for degree `>N`.

### 3.5 Adaptive schedule table (certified minimal `N`)

Target error `\tau` and minimal degree with certified `\eta_N\le\tau` (`N_add`) versus `\delta_N\le\tau` (`N_mult`):

| `\beta` | target | `N_add` | `N_mult` |
|---:|---|---:|---:|
| 10 | `1e-2` | 11 | 25 |
| 10 | `1e-4` | 15 | 28 |
| 10 | `x_*=0.00271157` | 12 | 26 |
| 10 | `3/(16\cdot2^2)` | 9 | 24 |
| 10 | `3/(16\cdot4096^2)` | 22 | 33 |
| 50 | `1e-2` | 27 | 115 |
| 50 | `1e-4` | 35 | 118 |
| 50 | `x_*` | 30 | 116 |
| 50 | `3/(16\cdot2^2)` | 24 | 114 |
| 50 | `3/(16\cdot4096^2)` | 47 | 124 |

Every `N_add` entry is certified by interval upper bound `\eta_N\le\tau` and lower failure at `N-1`; every `N_mult` entry uses certified `\delta_N`. This quantifies the practical separation: additive truncation reaches the positivity-optimal degree at `\beta=10, N=22` for `\tau=3/(16\cdot4096^2)`, while multiplicative certification needs 33 modes and at `\beta=50` needs roughly the positivity threshold plus a few modes (`112` vs `124` for the same target).

### 3.6 Lemma T perturbation enclosure

For symmetric forms with `b\ge\beta_0`, `b_N\ge\beta_0-\varepsilon`, and `|a_N-a|,|b_N-b|\le\varepsilon`, the engine exports the interval enclosure
\[
|\lambda_N-\lambda|\le\frac{(\lambda+1)\varepsilon}{\beta_0-\varepsilon}.
\]
For the rational law `\alpha=1/2,N=0`, the exact matrix entries `D_{mn}=E_Q[\chi_m\chi_n]-E_{Q_0}[\chi_m\chi_n]` for `0\le m,n\le2` satisfy the exact rational Cauchy-Schwarz bound `D_{mn}^2\le\eta_0^2(\min(m,n)+1)` with `\eta_0^2=65/289`; the scalar radius check `(\lambda+1)\varepsilon/(\beta_0-\varepsilon)=2/3` also passes. This is a certified finite-trial-space Lemma T template; it does not by itself supply a lower form bound or tail control for actual 4D coarse intermediate laws.

## 4. Red-team audit and scope

1. **Interval soundness bug found and fixed during construction:** Python `Decimal` unary minus applies the global context and truncated endpoints to 28 digits, violating outward rounding in `sub`/`neg`. Replaced by `Context.minus` with directed rounding; exact cancellation tests, tail-identity intersection tests (`S-S_N` intersects `\eta_N^2`), and signed rational inequalities now pass. All reported log values were generated after this fix.
2. **No mixing of constants:** `\eta_N` (additive `L^2` dual norm), `\kappa_N` (`L^1`), and `\delta_N` (multiplicative relative tail) are computed separately; `\delta_N<1` implies positivity but does not bound additive expectation error, while `\eta_N` does not by itself prove positivity. The table shows `\delta_N` and `\eta_N^2` can differ by up to `10^{86}` (e.g. `\beta=50,N=112`), explaining why the two adaptive schedules differ.
3. **Direct positivity is necessary at near-threshold degrees:** at `\beta=5,20,30`, `\delta_{N_pos}>1`; the direct Taylor certificate is a genuinely stronger positivity proof, not a repackaging of the geometric tail bound. Its remainder is rigorous via Lagrange, and pointwise derivative evaluation is outward-rounded; no sign decision uses floating point.
4. **Product theorem is exact but model-scoped:** the theorem applies to product laws (including heterogeneous/tuned couplings and rational non-Wilson laws), not to actual 4D Wilson measures, which are coupled by shared links and the Bianchi constraint. The volume-growth table is a sharp obstruction to claiming an unnormalized volume-uniform product bound, not a claim that the local-subset or ratio formulations fail.
5. **Inherited constants checked:** prior `\eta_N,\delta_N` anchors and the `\delta_{14}(5)` label erratum are reproduced with rigorous enclosures; prior `\beta=40,60,80` positivity boundaries are not certified here and remain `NUMERICAL`/`OPEN`. The 3-term CF bound is checked to strictly improve the geometric bound on `\eta^2` at tested points; prior reported relative-tail percentages concern a different normalization and are not conflated.

## 5. Consumer bridge and exact labels

- **Fixed-box trace (C02):** the engine exports certified `\eta_N,\kappa_N,\delta_N,r_{N+1}`, geometric/CF majorants, positivity certificates, and rational class-function matrices. For a product trial law on a set of plaquettes, the sharp additive error is immediately available; for the actual coupled Wilson measure, these constants bound only single-plaquette/decoupled pieces and remain inputs, not a proof.
- **Tuned-box/zero-free (C05):** the adaptive table gives certified minimal degrees for target `\tau` including `x_*` and `3/(16n^2)`; the heterogeneous tuned-box product test shows coordinatewise schedules compose with exact sharp constants; the volume-growth obstruction identifies the need for local/ratio norms before any volume-uniform claim.
- **Series/coefficients (C09):** exact rational non-Wilson laws and interval enclosures provide reproducible algebraic testbeds; the tail identity `S(\beta)=\beta I_1(2\beta)/(4I_1(\beta)^2)` is checked independently by series and used to audit tail sums.

**Labels (strict):** `PROVED`: single-plaquette sharp additive `eta_N`; multi-plaquette product norm theorem, coordinatewise extension, polynomial exactness, locality, and volume-growth obstruction; direct positivity certificates for `N_pos(5)=10`, `N_pos(20)=44`, `N_pos(30)=66`; rational-law exact identities and Cauchy-Schwarz matrix bounds; adaptive interval schedule certification. `PROVED-CONDITIONAL`: Lemma T application to finite trial class-function matrices with a supplied lower form bound; product-law truncation for intermediate non-Wilson measures only when the product/factorized structure and summability are assumed. `NUMERICAL`: high-precision positivity boundaries at `\beta=40,60,80` and all unverified asymptotic constants; inherited tables where marked. `OPEN`: actual 4D SU(2) Wilson volume-uniform additive truncation, actual non-Wilson coarse tower tail control, and all actual-Wilson existence/mass-gap statements.

## 6. Reproducibility

Pure Python 3 stdlib only. Files (this directory): `engine.py`, `run_engine.py`, `selfcheck.py`, `run.log`, `selfcheck.log` (`64 PASS / 0 FAIL`). Commands: `python3 -u run_engine.py --skip-pos30` (fast log includes positivity at `\beta=5,20` and all tables), `python3 -u run_engine.py` (also certifies `\beta=30, N=66`, ~1 minute), `python3 selfcheck.py`. All interval endpoints are outward-rounded; log values are reproducible, deterministic (no file reads, no random seed).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
