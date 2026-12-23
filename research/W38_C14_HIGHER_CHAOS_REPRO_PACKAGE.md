# C14 F2 Independent Reproducibility Package: Higher-Chaos SDPI, SU(2) Character Chaos, and Wilson Rigidity

**Role:** Campaign C14, F2 Formalization/Reproducibility 2 · **Date:** 2026-12-23
**Scope labels:** `PROVED` (finite exact algebra/model-class theorem), `COUNTEREXAMPLE` (explicit toy/model-class counterexample), `OPEN` (actual 4D SU(2) Wilson and unresolved all-order statements). Every `PROVED` item below is a finite exact computation, formal-series identity, or model-class theorem; none is an actual 4D SU(2) Wilson theorem or a Clay claim.

---

## 0. Verdict card

1. **Clean independent rerun shipped and green.** `python3 run_all.py` reruns `verify_c14.py` in a few seconds, pure Python 3 standard library, deterministic, reading no files, and produces `verify_c14.log` (**135 PASS / 0 FAIL**), `MANIFEST.json`, and `MANIFEST.md`. No external packages, no network access, no missing artifacts; audited source reports are hashed in the manifest.
2. **Product-Gaussian higher-chaos SDPI blocks independently reproduced.** Exact `Fraction` enumeration in 1D reproduces the `L=4,n=2,L=8,n=2` sector constants through chaos `m=12` (`L=4`) and `m=6` (`L=8`): exact maxima, the all-chaos `alpha=1` floor/equality, and first-chaos counterexamples (`beta,delta^2,eps_D,ell,kappa` strictly exceed chaos 1 at chaos 2). Cumulative maxima through the checked depths remain at `m=2` anchors: `(15/14,1/100,1/16,1/48,1/71)` for `L=4,m<=12`; `(299/280,1/100,1/16,1/48,1/71)` for `L=8,m<=6`.
3. **SU(2) character-chaos rational certificates independently reproduced.** The positive rational plaquette density gives exact full-minus-`D<=1` moment gaps `k=2..8`, exact variances `67/64` vs `63/64`, exact cumulants through `kappa_8`, exact PD `11x11` character Gram and `5x5` moment Hankel. The gauge-invariant `P=4` fusion model has exact dimension `55`, idempotent rank-5 coarse projection `Q`, exact PSD `GQ`, exact channel-cutoff residuals `3/4,8/9,15/16,24/25`, and spin-cutoff capture `1,0,0,0`.
4. **Wilson rigidity and intermediate-law invariants independently reproduced.** Wilson `W_n=0` holds through `beta^24` (`n=1..4`) and normalized `W_1=0` through `beta^32`; the non-Wilson centre mixture `r_even=1,r_odd=1/3` satisfies `W_n=0` for `n=1..22`; explicit finite-`M` smooth positive densities satisfy `W_1=0` or `W_1=W_2=0`; the 2D rung-1 law `r_n -> r_n^4` has normalized `W_1` leading coefficient `19 beta^8/1769472` and general `W_2` leading `37 beta^16/2348273369088`; the U(1) Villain residual is exact.
5. **Non-Gaussian reflection-positive scale-mixture persistence is a proved model-class theorem and resolves a stale audit conflict.** The scale mixture with `sigma^2 in {1,4}` is RP and non-Gaussian (kurtosis factor `34/25`), preserves the linear-subspace compressed leakage `kappa=675/3619`, and hence has full nonlinear `kappa>=675/3619`. A prior report's statement that non-Gaussian RP persistent leakage is `OPEN` is stale/superseded by prior reports; this package verifies the proof algebra.
6. **Minor erratum located.** A prior report §0(4) parenthetical “finite checks through `m<=6` at `L=8` give max `kappa=1/127`” is wrong: the exact maximum is `1/71` at `m=2` (the §2 per-`m` list `1/71,1/85,11/1131,1/127,1/127` is correct; `1/127` occurs at `m=5,6`).
7. **Consumer bridge:** these are certified toy/model-class anchors and route exclusions. Actual 4D SU(2) Wilson SDPI, `kappa<=K/n'^2`, intermediate-law `(H2)_diag`, and mass gap remain `OPEN`.

---

## 1. Reproducibility package and exact dependencies

| Artifact | Role |
|---|---|
| `verify_c14.py` | Independent exact verifier (no sibling code imported, no file reads) |
| `verify_c14.log` | Deterministic output, **`SUMMARY PASS=135 FAIL=0`** |
| `run_all.py` | Runnable manifest: executes verifier, writes log, hashes artifacts, regenerates manifests |
| `MANIFEST.json` | Machine-readable command, dependencies, hashes, audited source SHA-256s, claim matrix |
| `MANIFEST.md` | Human-readable manifest summary |

Run from the repository root:

```sh
python3 run_all.py
```

Exact dependencies: Python 3.9.6 standard library only (`fractions`, `itertools`, `math`, `platform`, `sys`); no third-party or non-stdlib requirements; no network access; verifier reads no files; computations use exact `Fraction`/integer arithmetic. Manifest records `verify_c14.py` SHA-256 `b876a1eba40400abc149832eea5b1936000cb35b3cfd657849b89041483bece3` and `verify_c14.log` SHA-256 `7ffc80adc31ba90507288dbb668731e226fea8234e7484808ff9e070b1fdc10e`. Audited source reports: A prior report, a prior report, a prior report, a prior report, a prior report, a prior report, a prior report, a prior report, a prior report, a prior report; all present and hashed in `MANIFEST.json`.

---

## 2. Product-Gaussian higher-chaos SDPI blocks (`PROVED` finite exact; `COUNTEREXAMPLE` to first-chaos upper bounds)

### 2.1 Exact sector reduction

Take the 1D product-Gaussian block model: fine torus `M=2L` sites, blocks `{2y,2y+1}` (`y in Z_L`), coarse cube side `n`, fine cube side `n'=2n`, aspect `a=L/n`. A chaos-`m` block-degree sector is a weak composition `beta=(beta_y)` of `m` into `L` blocks. For a fine occupation `k_y in {0,...,beta_y}` at block `y`, the fine support is the set of sites with positive occupation; its binomial weight is `prod_y C(beta_y,k_y)/2^m`.

Let `C(k)` be the number of fine `n'`-cubes touching the fine support, `B(beta)` the number of coarse `n`-cubes touching the coarse support, and set `t_0(k)=C(k)/M`, `t_B=B(beta)/L`. Direct Gaussian Wick projection gives the exact rank-one sector formulas

```
beta_SDPI = t_B E[1/t_0]
delta^2   = (t_B/a) Var(1/t_0)
eps_D     = 1 - E[t_0]/t_B
ell       = a Var(t_0)/t_B
kappa     = 1 - 1/(E[t_0] E[1/t_0])
```

with expectation under the product-binomial occupation law. These are exact rational moments; the independent verifier enumerates every composition and occupation state without importing the prior campaign code.

### 2.2 All-chaos `alpha=1` proof

Every occupied fine site lies in exactly `n'=2n` fine cubes, so any nonempty support meets at least `2n` fine cubes. Hence `C(k)>=2n`, i.e. `t_0(k)>=2n/(2L)=n/L=1/a`, so `T_0 >= (1/a)I`. Meanwhile `T_A=I-vv^T <= I`. Therefore `lambda_max(T_A,T_0) <= a` and `alpha=(1/a)lambda_max(T_A,T_0)<=1`. In the single-block `m=1` sector both occupation states attain `C=n'`, so `t_0=1/a`, and the vector orthogonal to the rank-one coarse vector gives `lambda_max(T_A,T_0)=a`, hence `alpha=1` exactly. The verifier confirms `min C=4=2n` across all enumerated sectors for `L=4,8` and checks the equality sector exactly.

### 2.3 Certified exact maxima

`L=4, n=2` (`M=8`), per chaos `m`:

| `m` | `max beta` | `max delta^2` | `max eps_D` | `max ell` | `max kappa` |
|---:|---|---|---|---|---|
| 1 | `1` | `0` | `0` | `0` | `0` |
| 2 | `15/14` | `1/100` | `1/16` | `1/48` | `1/71` |
| 3 | `29/28` | `29/3675` | `1/32` | `7/384` | `1/85` |
| 4 | `29/28` | `1/160` | `1/32` | `1/64` | `11/1131` |
| 5 | `29/28` | `559/117600` | `1/32` | `79/6144` | `209/27089` |
| 6 | `29/28` | `1927/470400` | `1/32` | `287/24576` | `247/36087` |
| 7 | `29/28` | `1009/268800` | `1/32` | `1087/98304` | `79/12367` |
| 8 | `29/28` | `5387/1505280` | `1/32` | `4223/393216` | `3551/576991` |
| 9 | `29/28` | `105079/30105600` | `1/32` | `16639/1572864` | `41789/6923069` |
| 10 | `29/28` | `59281/17203200` | `1/32` | `66047/6291456` | `7881/1318601` |
| 11 | `29/28` | `1649143/481689600` | `1/32` | `263167/25165824` | `131737/22151833` |
| 12 | `29/28` | `1315019/385351680` | `1/32` | `1050623/100663296` | `876031/147676671` |

Cumulative maxima through `m=12` remain `(15/14, 1/100, 1/16, 1/48, 1/71)` at `m=2`.

`L=8, n=2` (`M=16`):

| `m` | `max beta` | `max delta^2` | `max eps_D` | `max ell` | `max kappa` |
|---:|---|---|---|---|---|
| 1 | `1` | `0` | `0` | `0` | `0` |
| 2 | `29/28` | `1/100` | `1/32` | `1/48` | `1/71` |
| 3 | `23/22` | `29/3675` | `1/24` | `7/384` | `1/85` |
| 4 | `299/280` | `1/160` | `1/16` | `1/48` | `11/1131` |
| 5 | `883/840` | `559/117600` | `3/64` | `5/256` | `1/127` |
| 6 | `353/336` | `1927/470400` | `3/64` | `7/384` | `1/127` |

Cumulative maxima through `m=6` are `(299/280, 1/100, 1/16, 1/48, 1/71)`. The `m=4` ring sector on blocks `(1,3,5,7)` is independently checked to give `beta=299/280`. The exact rational values also reproduce the anchors of prior reports, including `L=4,m=2` single-block `(9/10,1/100,-1/8,1/64,1/81)`, adjacent `(71/70,73/7350,0,1/48,1/71)`, and separation-2 `(15/14,1/392,1/16,1/128,1/225)`.

**Consequence (`COUNTEREXAMPLE` to first-chaos truncation as upper bound):** in every listed model, chaos 1 gives `(beta,delta^2,eps_D,ell,kappa)=(1,0,0,0,0)` while chaos 2 has all five defects strictly positive. Finite chaos is a lower bound; only an all-chaos proof can give an upper bound.

---

## 3. SU(2) character-chaos exact rational certificates (`PROVED` finite exact)

### 3.1 Positive single-plaquette class density

Let `x=cos theta`, `chi_n=U_n(x)`, and take

```
w(x) = 1 + sum_{n=1}^{10} (1/4) 2^{-n} chi_n(x).
```

Since `|chi_n(x)|<=n+1`, the exact pointwise lower bound is

```
w(x) >= 1 - sum_{n=1}^{10} (n+1)(1/4)2^{-n} = 1037/4096 > 1/4 > 0.
```

The character coefficients are `t_0=1`, `t_n=(1/4)2^{-n}`. The exact fusion recursion `chi_1^m` reproduces `chi_1^5=chi_5+4chi_3+5chi_1`, `chi_1^6=chi_6+5chi_4+9chi_2+5chi_0`, and `chi_1^12=chi_12+11chi_10+54chi_8+154chi_6+275chi_4+297chi_2+132chi_0`. For `X=chi_1`, full minus degree-`D<=1` moments are exactly `(1/16, 1/32, 13/64, 17/128, 165/256, 249/512, 2141/1024)` for `k=2..8`; `E[X^2]=17/16`, `E[X^8]=16477/1024`, `Var_full=67/64` vs `Var_D1=63/64` (gap `1/16`). Cumulants are exact: `kappa_2=67/64` vs `63/64`, `kappa_4=-2307/2048` vs `-1923/2048`, `kappa_6=194521/32768` vs `144305/32768`, `kappa_8=-72373851/1048576` vs `-47626299/1048576`. The `11x11` character Gram and `5x5` moment Hankel have exact positive rational LDL pivots. Thus first-character truncation is a strict lower truncation for moments/variance/cumulants, not an upper bound.

### 3.2 Gauge-invariant two-holonomy fusion model

In `L^2(SU(2)^2)^{SU(2)_diag}` with doubled-spin labels `0..P=4`, basis triples `(i,j,k)` with `|i-j|<=k<=i+j` and `i+j+k` even, Gram `g_{ijk}=(k+1)/((i+1)(j+1))`, the verifier constructs:

- dimension `55` exactly;
- coarse vectors `chi_l = sum_{k even <=2l} Phi_{llk}` with exact norms `1` and mutual orthogonality;
- idempotent coarse projection `Q` of exact trace/rank `5`, with `GQ` symmetric and exactly PSD;
- fusion-channel cutoff `k<=1`: exact captured norms `1/(l+1)^2` and residual norms `3/4,8/9,15/16,24/25` for `l=1..4`;
- spin cutoff `i,j<=1`: exact captured norms `(1,0,0,0)` for `l=1..4`, i.e. `chi_1` retained fully and `chi_2` missed completely.

---

## 4. Wilson rigidity and intermediate-law invariants (`PROVED` finite/FPS; `COUNTEREXAMPLE`)

For a central SU(2) measure with normalized character ratios `r_n=E[chi_n]/(n+1)`, `r_0=1`, `|r_n|<=1`, define

```
W_n(r) = (n+1) r_n (r_n-r_{n+2}) - (n+2) r_{n+1} (r_{n-1}-r_{n+1}).
```

The exact Bessel recurrence for the Wilson law `r_n=I_{n+1}(beta)/I_1(beta)` gives `W_n=0` for all `n`. The verifier confirms `W_n=0` through `beta^24` for `n=1..4` and normalized `W_1=r_1(r_1-r_3)-(3/2)r_2(1-r_2)=0` through `beta^32`.

**Rigidity and counterexamples:**

- The non-Wilson centre mixture `mu_a=(1+a)/2 delta_I+(1-a)/2 delta_{-I}` has `r_{2k}=1`, `r_{2k+1}=a`, and `W_n=0` for every `n`. The verifier checks `a=1/3` through `n=22`; hence `W_n=0` alone does not force Wilson. With `r_n!=0`, boundedness, and decay `r_n->0` (e.g. `L^1` density), the centre branch is excluded and the recurrence forces the Wilson curve (or Haar at `beta=0`).
- **Finite truncations cannot isolate Wilson (`COUNTEREXAMPLE`):** `r_1=1/10,r_2=1/150,r_3=1/1500`, rest zero satisfies `W_1=0`, `W_2=-37/281250`, and `sum(n+1)^2|r_n|=353/750<1` (strictly positive smooth density); adding `r_4=-37/5625` satisfies `W_1=W_2=0`, `W_3=11071/25312500`, with positivity sum `1429/2250<1`.
- **2D rung-1 intermediate law:** under `r_n -> r_n^4`, normalized `W_1(r^4)` starts `19 beta^8/1769472 - 7 beta^10/1769472 + 373 beta^12/424673280 + ...`, and general `W_2(r^4)` starts at `37 beta^16/2348273369088 > 0`. The U(1) Villain residual `q^2-q^10-2q^4(1-q^4)=q^2(1-q^2)^3(1+q^2)>0` is exact (checked at `q=1/2`).

These are single-plaquette/character-RG statements; actual 4D SU(2) Wilson blocked-law `(H2)_diag` remains `OPEN`.

---

## 5. Non-Gaussian reflection-positive scale-mixture persistence (`PROVED` model-class; `COUNTEREXAMPLE` to universal RP-only bound)

Take the prior report block/fibre Gaussian `x_i=sigma(epsilon_i+eta/sqrt(N))` with `sigma^2 in {1,4}` equal weights, independent `epsilon_i,eta~N(0,1)`.

- **Non-Gaussian (`PROVED`):** `E[sigma^2]=5/2`, `E[sigma^4]=17/2`, so the kurtosis factor is `E[sigma^4]/(E[sigma^2])^2=34/25 != 1`; coordinate kurtosis ratio is `102/25`, not Gaussian `3`.
- **Reflection positivity (`PROVED`):** conditional on `(sigma,eta)`, the sites are i.i.d. across reflection halves, so for every half-space `f`, `E[f theta f | sigma,eta]=(E[f|sigma,eta])^2>=0`, hence `E[f theta f]>=0`.
- **Persistent leakage (`PROVED`):** all covariance blocks scale by `sigma^2`; Gaussian linear regression coefficients and the coarse linear projection are independent of `sigma^2`, while every linear-form Dirichlet matrix is multiplied by the common scalar `E[sigma^2]`. Thus the linear-subspace leakage is unchanged. At `rho=1/16`, exact arithmetic gives `gamma=1/736`, `r=1/46`, `A=47/1472`, `C^2=675/1472^2`, `D=77/1472`, and

```
kappa_lin = C^2/(AD) = 675/3619.
```

Because the full nonlinear compressed leakage is a supremum over all mean-zero coarse test functions, restriction to the linear subspace gives `kappa(mu)>=kappa_lin=675/3619` for every `n`. Hence `kappa<=K/n'^2` fails for every fixed `K` in the non-Gaussian RP block/fibre class. This is not an actual 4D SU(2) Wilson counterexample; actual Wilson remains `OPEN`.

---

## 6. Adjudications and consumer bridge

1. **a prior report stale on non-Gaussian RP persistence.** A prior report §0(3)/§3.4 labels persistent non-Gaussian RP leakage `OPEN`; prior reports give the explicit scale-mixture construction above, and the linear-subspace restriction proves the lower bound. Treat a prior report's `OPEN` there as superseded.
2. **a prior report minor erratum.** In §0(4), replace “finite checks through `m<=6` at `L=8` give max `kappa=1/127`” by “max `kappa=1/71` at `m=2`; `1/127` occurs at `m=5,6`.” The §2 per-`m` list and all other tables are correct.
3. **Consumer implications within C14/model classes.** Certified anchors: product-Gaussian exact maxima through the stated depths; `alpha=1` all-chaos proof; SU(2) exact moment/cumulant/fusion residuals; Wilson recurrence and finite-truncation counterexamples; RP scale-mixture obstruction. Route exclusions: first-chaos upper bound; positivity/RP/coarse-law-only compressed-SDPI proof; unqualified `W_n=0` rigidity without tail/density/nonvanishing hypotheses; finite-truncation characterization.
4. **Actual 4D SU(2) Wilson.** All actual-Wilson targets - SDPI/H2 split inequality, all-chaos bounds, compressed `kappa<=K/n'^2`, intermediate-law rigidity, and the Clay mass gap - remain `OPEN`. no breakthrough claim is made.

**Canonical labels:** `PROVED` (finite exact/model-class theorem), `COUNTEREXAMPLE` (explicit toy/model-class counterexample), `OPEN` (actual 4D SU(2) Wilson and unresolved all-order limits). External credit is unchanged from the the prior campaign survey and not used as an input here.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
