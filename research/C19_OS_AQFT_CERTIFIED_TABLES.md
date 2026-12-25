# Certified Exact-Rational Tables for the OS/AQFT Route to 4D SU(2) Wilson Theory

## Integrator card

- **Exact claims and labels.**
  1. **Actual finite-lattice SU(2) Wilson character and interval identities (`PROVED / CERTIFIED`, finite lattice).** With single-plaquette weight `w_beta(U)=exp((beta/2)tr U)=sum_j t_j(beta) chi_j(U)` and `t_j=(2j+1)I_{2j+1}/I_1`, exact Fraction series give
     `t_{1/2}(beta)=beta/2-beta^3/48+beta^5/768-beta^7/11520+O(beta^9)`,
     `t_1(beta)=beta^2/8-beta^4/128+beta^6/1920+O(beta^8)`,
     `Var(W_{1x1})=1+t_1-t_{1/2}^2=1-beta^2/8+5 beta^4/384-7 beta^6/5760+O(beta^8)`,
     `Z_plaq=2I_1(beta)/beta=1+beta^2/8+beta^4/192+beta^6/9216+O(beta^8)`.
     Certified rational intervals at `beta=1,2,4` prove `t_{1/2}>0`, `t_1>0`, `Var(W_{1x1})>0` with interval widths below `1e-9` (Table A). These are exact finite-lattice identities of actual 4D SU(2) Wilson theory; the series extend the previously recorded terms for `t_{1/2}` and `t_1` by two orders and `Var` by one order.
  2. **Certified Bessel-zero brackets and pole table (`PROVED / CERTIFIED`, method-class obstruction).** Rigorous rational alternating-series bounds and exact bisection give
     `j_{1,1} in (3.831705970207..., 3.831705970207...)` with rational bracket width `7.1e-16`,
     `j_{1,2} in (7.015586669815..., 7.015586669815...)` with width `9.1e-14`,
     `j_{1,3} in (10.173468135062..., 10.173468135062...)` with width `9.1e-14`.
     Rational bounds certify `3.831 < j_{1,1} < 3.832`, `j_{1,1}^2 < 15`, and `j_{1,1} < 4`. At `beta=+/- i j_{1,n}` (`n=1,2,3`), `t_{1/2}` has a simple pole, `t_1` has a simple pole, and `Var(W_{1x1})` has a double pole; the nearest singularities of every `t_j` and of `Var` are at `beta=+/- i j_{1,1}`. This sharpens the seed bracket `3.8317059 < j_{1,1} < 3.8317060` by eight decimal orders.
  3. **Exact single-plaquette exponential exact-RG mismatch table (`PROVED / CERTIFIED`, model-class obstruction).** Exact Fraction series give `mu_n=[z^n]log _0F_3(;2,2,2;z)`:
     `mu_1=1/8`, `mu_2=-19/3456`, `mu_3=31/82944`, `mu_4=-43339/1492992000`, `mu_5=215857/89579520000`, `mu_6=-1106586611/5309413982208000`;
     `sign(mu_n)=(-1)^{n+1}` and `mu_n!=0` for `n=1..20`. For every `N=1..8`, the exact truncated-exponential predicted coefficient satisfies `[z^{N+1}]exp(sum_{j<=N} mu_j z^j) = c_{N+1}-mu_{N+1}` with `c_k=1/[k!((k+1)!)^3]`; the predicted-minus-exact mismatch is exactly `-mu_{N+1} != 0` with alternating sign (Table C; for example `N=1`: predicted `1/128`, exact `1/432`, mismatch `+19/3456`; `N=2`: predicted `-5/13824`, exact `1/82944`, mismatch `-31/82944`). The unique nearby real negative zero is bracketed by `z_0 in (-9.6342700038, -9.6342700037)` with rational width `5.8e-15`, and the all-other-zero tail ratio at `n=3` is at most `0.363409790 < 1`.
  4. **Free-Maxwell photon-gap rational intervals (`PROVED / CERTIFIED`, Gaussian model-class no-go).** For the 4D lattice free-Maxwell transfer matrix, `m_sp(p)=2 sum_i(1-cos p_i)` has exact minimum nonzero values `3, 2, 1` at `L=3,4,6`, and exact rational interval arithmetic with certified `pi` bounds and alternating Taylor series for `sin` and `asinh` gives rational enclosures of `omega_L=2 asinh(sin(pi/L))` for `L=3,4,5,6,8,10,12,16,20` (Table D), proving `0 < omega_L < 2 pi/L < 44/(7L)` for every listed `L` without floating point. In particular `omega_3 in (1.566799157386, 1.566799347945)`, `omega_4 in (1.316957896924, 1.316957896924)` (width below `1e-9`), `omega_6 in (0.962423650119, 0.962423650119)` (width below `1e-9`); `omega_L -> 0` as `L -> infinity`, so the reflection-positive free-Maxwell theory has no mass gap.
  5. **Center 1-form symmetry parity enumeration (`PROVED / CERTIFIED`, actual finite lattice).** Exhaustive enumeration on `(Z/LZ)^4` for `L=2,3,4` checks all `96`, `486`, `1536` oriented plaquettes against all four center cuts, with even crossing parity in every case; straight winding loops in all four directions carry odd charge under their own cut; contractible plaquette loops carry even charge under all four cuts. Hence `[W_gamma]=0` exactly for odd homology winding on these tori.
  6. **Seed-constant audit (`PROVED / CERTIFIED`, exact).** `kappa(1/16,1)=675/3619`, `675/3619 > 1/71` and `> 1/32`, mixed cut-set kernel `mu_A mu_A2 (1/mu_inter -1)=1/8`, `c_2=1/432`, `c_3=1/(6*24^3)`. No seed constant was contradicted. The earlier finite-lattice series truncated at `beta^5`/`beta^4` are confirmed; this report adds the next two exact terms and certified rational intervals. The previous floating-point checks of the photon-gap inequalities and the schematic graph checks are replaced here by exact rational interval inequalities; no graph check is counted as mathematical content.
- **Scope.** Items 1 and 5 are exact finite-lattice identities of actual 4D SU(2) Wilson theory. Items 2-4 are certified method-class or model-class obstructions (Gaussian theory, convergent beta-expansion, finite-N single-plaquette exponential truncation). Actual 4D SU(2) Wilson existence, continuum limit, uniqueness, mass gap, the terminal Uniform Continuum Estimate (UCE), and the Clay problem remain **OPEN**. No model, finite-volume, or finite-truncation statement is presented as a 4D SU(2) Wilson proof.
- **Constants.** `j_{1,1}=3.831705970207...` (bracket width `7.1e-16`); `j_{1,2}=7.015586669815...`; `j_{1,3}=10.173468135062...`; `mu_1..mu_6` as listed above; `z_0=-9.634270003779...` (bracket width `5.8e-15`); `rho_3 <= 0.363409790`; `omega_3 in (1.566799157386, 1.566799347945)`; `omega_4=1.316957896924...`; `omega_6=0.962423650119...`; `t_{1/2}(1)=0.48038744774017...`, `t_{1/2}(2)=0.86625485344462...`, `t_{1/2}(4)=1.31609453471871...`; `Var(1)=0.88690321361259...`, `Var(2)=0.65083796854976...`, `Var(4)=0.29375337360543...`; `675/3619=0.1865156...`.
- **Files.** `REPORT.md` (this report), `checks.py` (pure Python 3 standard library, deterministic, exact `Fraction` arithmetic for every asserted bound), `checks.log` (`61 PASS / 0 FAIL`).
- **One-line public summary:** Exact rational certification supplies refined Bessel-zero brackets and pole orders, a verified mismatch table for finite-order single-plaquette exact-RG closure, certified rational photon-gap bounds for the free-Maxwell counterexample, and exact finite-lattice SU(2) character intervals, while the actual 4D SU(2) Wilson continuum and mass gap remain open.
- **Opening exploited -> result -> ledger status change.** Opening exploited: the reduced OS/AQFT chain to the single open Uniform Continuum Estimate plus three exact closure obstructions (Gaussian free-Maxwell gap, strong-coupling analyticity radius, single-plaquette exact-RG closure), and the exact finite-lattice SU(2) character inputs. Result: independent exact-rational certified tables for every quantitative node of that chain, with refined constants and replacement of floating-point inequalities by rational interval bounds. Ledger status change: **C19-L1 remains `OPEN`** for actual 4D SU(2) Wilson (UCE is untouched); the item now carries independently certified exact tables, a refined singularity bracket, an eight-order exact-RG mismatch table, and exact rational free-Maxwell gap intervals. No proof of UCE, 4D SU(2) Wilson existence, mass gap, or Clay is claimed.

---

## 1. Opening and relation to prior results

The seed wave reduced the shortest constructive Osterwalder-Schrader (OS) and algebraic-QFT (AQFT) route for actual 4D SU(2) Wilson theory to one terminal open lemma, the Uniform Continuum Estimate (UCE), after proving finite-lattice reflection positivity, the finite-lattice transfer-matrix gap, exact SU(2) character data, and the center-twist winding vanishing, and after obstructing three shortcut closures by exact constants:

1. the reflection-positive 4D lattice free-Maxwell Gaussian theory has exact finite-torus photon gap `omega_L = 2 asinh(sin(pi/L)) -> 0`, so reflection positivity plus OS axioms (E0)-(E3), locality, Euclidean invariance, gauge invariance and Gaussianity cannot imply a mass gap;
2. normalized SU(2) character coefficients have nearest poles at `beta = +/- i j_{1,1}` with `3.8317059 < j_{1,1} < 3.8317060 < 4`, so convergent beta/Mayer expansions around `beta=0` cannot reach the continuum window `beta -> infinity`;
3. for every finite `N`, no positive single-plaquette exponential law reproduces the one-step blocked 4D SU(2) Wilson marginal through order `t^{4(N+1)}`; the mismatch is `-mu_{N+1} != 0`, where `mu_n=[z^n]log _0F_3(;2,2,2;z)`.

The present computation/certification lane does not duplicate the proof-chain work. It supplies independent exact-rational certificates and certified tables for every quantitative constant above, extends the exact series and brackets, and replaces the remaining floating-point evaluations and schematic graph checks by exact rational inequalities and explicit finite enumeration.

## 2. Exact SU(2) finite-lattice character data and rational intervals

For SU(2), irreducible characters `chi_j` have dimension `d_j=2j+1`, and Haar measure in the eigenangle `theta` is `(2/pi) sin^2(theta) d theta` with `tr U = 2 cos theta`. With normalized single-plaquette weight `w_beta(U)=exp(beta cos theta)` one has

`Z_plaq = integral exp(beta cos theta) (2/pi) sin^2 theta d theta = 2 I_1(beta)/beta`,

and the character coefficients are `t_j(beta) = (2j+1) I_{2j+1}(beta)/I_1(beta)`, `t_0=1`. On any finite lattice the plaquette variable is Haar-marginalized, so `[W_{1x1}] = t_{1/2}(beta)` exactly, and orthogonality plus `chi_{1/2}^2 = chi_0 + chi_1` gives `Var(W_{1x1}) = 1 + t_1(beta) - t_{1/2}(beta)^2`.

Writing `I_nu(beta)/beta^nu = sum_{k>=0} beta^{2k}/(2^{nu+2k} k!(k+nu)!)` and dividing the exact Fraction series (`R_nu/R_1`) gives the following exact coefficients through the displayed orders:

| Quantity | Exact series |
|---|---|
| `t_{1/2}(beta)` | `beta/2 - beta^3/48 + beta^5/768 - beta^7/11520 + O(beta^9)` |
| `t_1(beta)` | `beta^2/8 - beta^4/128 + beta^6/1920 + O(beta^8)` |
| `Var(W_{1x1})` | `1 - beta^2/8 + 5 beta^4/384 - 7 beta^6/5760 + O(beta^8)` |
| `Z_plaq(beta)` | `1 + beta^2/8 + beta^4/192 + beta^6/9216 + O(beta^8)` |

For rational `beta>0`, the positive-term Bessel series is enclosed by partial sums plus a geometric tail bound: with `q=(beta/2)^2` and term ratio `r_k = q/((k+1)(k+nu+1))`, the loop stops at the first `k` with `r_k <= 1/1024` and returns `[S_k, S_k + T_{k+1}/(1-r_k)]`, a fully rational interval. Quotient, product and difference intervals then enclose `t_{1/2}`, `t_1` and `Var` without floating point.

**Table A. Certified rational intervals for actual finite-lattice single-plaquette observables (displayed to 14 digits; each certified interval width is below `1e-9`).**

| `beta` | `t_{1/2}(beta)` | `t_1(beta)` | `Var(W_{1x1})` |
|---:|---|---|---|
| 1 | `0.48038744774017` | `0.11767531355892` | `0.88690321361259` |
| 2 | `0.86625485344462` | `0.40123543966612` | `0.65083796854976` |
| 4 | `1.31609453471871` | `1.02585819792192` | `0.29375337360543` |

In each row the exact Fraction lower bound is positive for all three quantities, so positivity is certified, not sampled.

## 3. Certified Bessel-zero brackets and pole table

For integer order `nu` and rational `x>0`, the alternating Taylor series `J_nu(x)=sum_{k>=0} (-1)^k (x/2)^{2k+nu}/(k!(k+nu)!)` has terms decreasing in modulus once `x^2 < 4(k+1)(k+nu+1)`. The check script sums exact Fraction terms until `k` is past this monotonicity threshold and the next term is below `10^-24`; the remainder then has the sign of the next term and magnitude at most that term. Sign-definite rational intervals at both endpoints of a bracket allow exact bisection to any rational width.

**Table B. Certified rational brackets of the first three positive zeros of `J_1` and exact endpoint signs.**

| zero | certified decimal bracket | rational width | `sgn J_2` | `sgn J_3` | `sgn J_0` |
|---|---|---:|---:|---:|---:|
| `j_{1,1}` | `(3.831705970207, 3.831705970207)` | `7.1e-16` | `+` | `+` | `-` |
| `j_{1,2}` | `(7.015586669815, 7.015586669815)` | `9.1e-14` | `-` | `-` | `+` |
| `j_{1,3}` | `(10.173468135062, 10.173468135062)` | `9.1e-14` | `+` | `+` | `-` |

The endpoints coincide at the displayed 12 decimal digits; the exact rational endpoints are recorded in `checks.log` (for example `j_{1,1} in (1078529348726241/281474976710656, 2696323371815603/703687441776640)`). Rational inequalities also certify `3831/1000 < j_{1,1} < 3832/1000`, `j_{1,1}^2 < 15` and `j_{1,1} < 4`.

Since `I_nu(i y)=i^nu J_nu(y)`, the zeros of `I_1` are the simple zeros `+/- i j_{1,n}` (the Hadamard product of `I_1` has these zeros and the recurrence `J_0 + J_2 = 2 J_1/x` forbids common positive zeros of `J_1` and `J_2`, and then of all `J_n`, contradicting `sum_n J_n(x)^2=1`). At each of the three bracketed zeros, the table records definite nonzero signs of `J_2` and `J_3`, so `t_{1/2}=2I_2/I_1` and `t_1=3I_3/I_1` each have a simple pole there and `Var=1+t_1-t_{1/2}^2` has a double pole with leading coefficient `-4 J_2^2/(J_1')^2 != 0`. The nearest poles of every `t_j` and of the variance are at `beta=+/- i j_{1,1}`, giving convergence radius `j_{1,1}=3.831705970207... < 4` for any convergent Taylor/Mayer expansion around `beta=0`.

## 4. Exact single-plaquette exponential exact-RG mismatch table

Let `C(z)=_0F_3(;2,2,2;z)=sum_{k>=0} c_k z^k` with `c_k=1/[k!((k+1)!)^3]` and `log C(z)=sum_{n>=1} mu_n z^n`. Exact Fraction power-series logarithm verifies the six seed values `mu_1..mu_6`, and the recurrence gives alternating nonzero `mu_n` for `n=1..20`.

For a finite-`N` positive single-plaquette exponential family, matching `c_k` for `k<=N` forces the couplings to equal `mu_k` for `k<=N`; at order `N+1` the truncated exponential predicts `[z^{N+1}] exp(sum_{j=1}^N mu_j z^j) = c_{N+1} - mu_{N+1}`. The exact Fraction expansions confirm this identity and nonzero mismatch for every `N=1..8`:

**Table C. Exact predicted coefficient, exact marginal coefficient and mismatch for finite-`N` single-plaquette exponential closure.**

| `N` | predicted `[z^{N+1}]` | exact `c_{N+1}` | predicted minus exact `= -mu_{N+1}` |
|---:|---|---|---|
| 1 | `1/128` | `1/432` | `+19/3456` |
| 2 | `-5/13824` | `1/82944` | `-31/82944` |
| 3 | `347/11943936` | `1/41472000` | `+43339/1492992000` |
| 4 | `-43171/17915904000` | `1/44789760000` | `-215857/89579520000` |
| 5 | `16131001/77396705280000` | `1/92177326080000` | `+1106586611/5309413982208000` |
| 6 | `-1969006987/106188279644160000` | `1/330363536670720000` | `-11026439129/594654366007296000` |
| 7 | `9012944214073/5351889294065664000000` | `1/1926680145863639040000` | `+1448508891547/860125065117696000000` |
| 8 | `-149681388790169/963340072931819520000000` | `1/17340121312772751360000000` | `-384894999746149/2477160187538964480000000` |

For the unique zero `z_0` of `C` near `-9.63427`, the alternating series `C(-x)=sum_{k>=0} (-1)^k x^k/[k!((k+1)!)^3]` is rigorously bounded by partial sums plus the next term for `x` in the bracket; exact rational bisection gives

`z_0 in (-9.6342700038, -9.6342700037)` with certified width `5.8e-15` (exact endpoints in `checks.log`),

improving the seed bracket `(-9.6343, -9.6342)` by about ten orders. The all-other-zero tail-ratio bound at `n=3` evaluates, using `|z_0| < 9.6342700038`, to `0.363409790 < 1`, improving the seed value `0.363413`; the ratio decreases with `n`.

## 5. Free-Maxwell photon gap: exact rational interval table

For the 4D lattice free-Maxwell Gaussian theory, the spatial symbol is `m_sp(p)=2 sum_{i=1}^3 (1-cos p_i)` on momenta `p_i=2 pi n_i/L`. Direct exact rational enumeration at `L=3,4,6` gives minimum nonzero values `3, 2, 1` respectively, equal to `2(1-cos(2 pi/L))=4 sin^2(pi/L)`. The transfer-matrix energy is `omega(p)=2 asinh(sqrt(m_sp(p))/2)` and the minimum is `omega_L=2 asinh(sin(pi/L))`.

The check script certifies the rational bracket `3141592653589793/10^15 < pi < 3141592653589794/10^15`. For each integer `L>=3`, `u=pi/L in (0,1.05) < pi/2`; alternating Taylor partial sums with next-term remainders enclose `sin(u)` at the rational endpoints, and the alternating Taylor series `asinh(s)=sum_{n>=0} (-1)^n (2n)! s^{2n+1}/(4^n (n!)^2 (2n+1))` (terms decreasing for `0<s<1`) encloses `asinh` at the resulting rational bounds. All endpoints are exact `Fraction` values.

**Table D. Certified rational intervals for the free-Maxwell finite-torus photon gap `omega_L` (no floating point).**

| `L` | certified rational interval for `omega_L` | rational upper bound `44/(7L)` |
|---:|---|---:|
| 3 | `(1.566799157386, 1.566799347945)` | `2.095238` |
| 4 | `(1.316957896924, 1.316957896924)` (width `<1e-9`) | `1.571428` |
| 5 | `(1.116645316201, 1.116645316201)` (width `<1e-9`) | `1.257142` |
| 6 | `(0.962423650119, 0.962423650119)` (width `<1e-9`) | `1.047619` |
| 8 | `(0.747819401588, 0.747819401588)` (width `<1e-9`) | `0.785714` |
| 10 | `(0.608597928970, 0.608597928970)` (width `<1e-9`) | `0.628571` |
| 12 | `(0.512026459250, 0.512026459250)` (width `<1e-9`) | `0.523809` |
| 16 | `(0.387747037420, 0.387747037420)` (width `<1e-9`) | `0.392857` |
| 20 | `(0.311606706614, 0.311606706614)` (width `<1e-9`) | `0.314285` |

For each row the exact rational lower endpoint is positive, the upper endpoint is below `2*pi_hi/L < 44/(7L)`, and `14*pi_hi < 44`; hence `0 < omega_L < 44/(7L) -> 0`. This proves the reflection-positive Gaussian free-Maxwell theory has no mass gap, and it does so entirely in exact rational arithmetic.

## 6. Center 1-form symmetry: exhaustive parity enumeration

On the 4D periodic torus `(Z/LZ)^4`, multiply every link in direction `mu` with base coordinate `x_mu=L-1` by `-I`, the central element of SU(2). Every plaquette contains zero or two such links, so all plaquette holonomies are unchanged. Exhaustive enumeration gives:

| `L` | oriented plaquettes checked | cuts checked per plaquette | odd parity count | straight winding loops (all 4 directions) | contractible plaquette loops |
|---:|---:|---:|---:|---|---|
| 2 | 96 | 4 | 0 | all odd under own cut | even under all 4 cuts |
| 3 | 486 | 4 | 0 | all odd under own cut | even under all 4 cuts |
| 4 | 1536 | 4 | 0 | all odd under own cut | even under all 4 cuts |

A Wilson loop with odd homology winding in some direction picks up `(-1)^{w_mu(gamma)}`, so its expectation vanishes identically on these tori at every beta.

## 7. Seed-constant audit and precision notes

- `kappa(rho,a)=a^2(1-rho)^2(1+2a)/[(1+a(2-rho))(1+a(2-rho)+2a^2(1-rho))]` gives `kappa(1/16,1)=675/3619` exactly; `675/3619 > 1/71` and `> 1/32`.
- The mixed cut-set kernel `mu_A mu_A2 (1/mu_inter - 1)` with `mu_A=1/2`, `mu_A2=1/4`, `mu_inter=1/2` equals `1/8` exactly.
- `c_2=1/432` and `c_3=1/(6*24^3)` are confirmed.
- The earlier finite-lattice character series through `beta^5` for `t_{1/2}` and through `beta^4` for `t_1` and variance are correct; this report extends them to `beta^7`, `beta^6`, and `beta^6` respectively, with no discrepancy in the shared coefficients.
- The earlier photon-gap numerical checks used binary floating-point (`math.asinh`, `math.sinh`); all inequalities here are certified with exact `Fraction` endpoints. The earlier schematic dependency-graph checks are not counted as PASS checks or mathematical content in this report.
- No erratum is raised against any seed constant.

## 8. Reproducibility

Run from the report directory:

```
python3 checks.py > checks.log 2>&1
```

Requirements: Python 3 standard library only (`fractions`, `math`, `itertools`); deterministic; no file reads, no network, no floating point in any check or bound. The script's final line is `TOTAL PASS=61 FAIL=0`; every table in this report is printed by the script into `checks.log`.

Sections of `checks.log`: A (exact SU(2) character series and rational intervals, 8 checks); B (certified zero brackets, endpoint signs, rational inequalities, 8 checks plus analytic pole note); C (exact-RG constants, sign law, mismatch table, refined zero bracket, tail ratio, 18 checks); D (rational `pi` bracket, exact Maxwell minima, rational photon-gap inequalities, 14 checks); E (center-twist enumeration, 9 checks); F (seed constants, 4 checks).

## 9. Ledger status

- **Ledger item C19-L1 (constructive QFT/AQFT/OS route for 4D SU(2) Wilson): remains `OPEN` for actual 4D SU(2) Wilson.** The terminal Uniform Continuum Estimate is untouched; no continuum existence, uniqueness, or mass-gap theorem is claimed.
- **Scoped certified move:** exact-rational certified tables for all quantitative nodes of the reduced OS/AQFT chain: finite-lattice SU(2) character series and intervals, refined Bessel-zero brackets and pole orders, an eight-order exact-RG mismatch table, exact rational free-Maxwell gap intervals, and exhaustive center-twist parity counts.
- **Labels:** finite-lattice SU(2) character and center-twist identities: `PROVED` (actual finite-lattice Wilson); certified Bessel brackets, exact-RG mismatch table, rational Maxwell gap intervals: `PROVED` as exact certified computations (method-class or Gaussian model-class); UCE and actual 4D SU(2) Wilson existence, continuum, mass gap, uniqueness and Clay: `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
