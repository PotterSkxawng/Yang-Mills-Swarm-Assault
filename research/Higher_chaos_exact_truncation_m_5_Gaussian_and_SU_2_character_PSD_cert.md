# report - E1 Exploit-Recent: Higher-chaos exact truncation (Opening 18)

**Slot:** report (E1 Exploit-Recent, Opening 18). **Date:** 2026-12-23.
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`.

---

## 0. Verdict at a glance

1. **Exact rational chaos `m=5` reached for the massive 1D Gaussian block model (`M=6, L=3, n'=4, n=2, a=3/2, m^2=1`) - `PROVED` exact rational PSD certificates.** A new exact-`Fraction` Wick/Fock solver diagonalises the covariance rationally (`C=L D L^T`), makes the Wick Gram diagonal, and reduces all 21-dimensional coarse pencils using a 36-column exact low-rank Woodbury identity (no floating-point step in any certificate). For chaos `m=5` it produces exact rational upper certificates `t*Den-Num ⪰ 0` (exact Fraction LDL) and exact rational witness vectors for every constant `beta, eps_D, delta^2, ell, ||S||, eps_X`. All certificates re-verified independently: `logs/verify_all.log` gives **88 PASS / 0 FAIL**.
2. **First-chaos truncation is NOT an upper bound in general - exact rational `COUNTEREXAMPLE`s for every SDPI constant.**
   - Product Gaussian (`L=4, M=8, n'=4, n=2, a=2`): exact rational recomputation through `m=12` (independent of report) confirms at `m=2`: `beta: 1 -> 15/14`, `delta^2: 0 -> 1/100`, `eps_D: 0 -> 1/16`, `ell: 0 -> 1/48`; at `m=5`: `beta=29/28`, `delta^2=559/117600`, `eps_D=1/32`, `ell=79/6144`, all strictly above first chaos for the four SDPI constants. Exactly: `m=1` misses every positive SDPI defect.
   - Massive `M=6,L=3,m^2=1`, exact rational intervals: `delta^2` rises from `[0.002249747005, 0.002249753673]` (`m=1`) to `[0.010672125576, 0.010672125577]` (`m=5`), and `ell` from `0.001979951161` to `[0.014967612065, 0.014967612066]`. Exact rational witness at `m=5` gives `alpha_5 >= 0.973051191903 > 42020/45689 = 0.919696206964`, where `42020/45689` is the exact PSD-certified upper bound for `alpha_1` (`COUNTEREXAMPLE`, exact Fractions).
   - Massive `M=6,L=3,m^2=100`, exact rational intervals: `beta` increases from `1.00370374336` (`m=1`) to `1.05125306572` (`m=2`), and `eps_D` from `0.00368563257` to `0.04270485258` (`COUNTEREXAMPLE`, exact PSD + witness; repairs the finite-mass/chaos evidence of report into rational certificates).
3. **Cases where first-chaos truncation IS an upper bound are only special/equality cases.**
   - Product Gaussian `alpha=1` for every chaos `m>=1` (exact product-fiber theorem, report; reproduced by our exact `m<=12` free-fiber formula), so first chaos is exact (hence an upper bound attaining equality) for `alpha` only in this degenerate model.
   - In massive `M=6,L=3,m^2=1`, `beta, eps_D, ||S||, eps_X` decrease from `m=1` to `m=5` (`beta: 1.16148 -> 1.06499`, `eps_D: 0.13721 -> 0.05075`, `||S||: 1.6 -> 0.33878`, `eps_X: 0.36364 -> 0.06685`), so first chaos is the **tested** maximum through `m=5`; however `m^2=100` already reverses `beta, eps_D`, and the exact product-Gaussian full-space `||S||_full` grows with `L` (`QUOTE`/`PROVED` earlier working reports: first chaos `1`, full-space `9/4` at `L=8`) so first-chaos truncation is not a general full-space `(BL)` upper bound either. `eps_X,full=1/(n'+1)` is an exact equality case in the tested product torus (`QUOTE` report), not a theorem for massive/Wilson.
   - SU(2) character chaos: first-character truncation is a strict **lower** truncation for moments/variance in our positive rational single-plaquette measure (`var_full - var_D1 = 1/16 > 0` exact), and truncated fusion-channel/spin models miss positive coarse norm (`chi_1` residual `3/4`, `chi_2` residual `1`; exact rational PSD certificates).
4. **SU(2) character chaos exact rational PSD certificates (two finite models) - `PROVED`.**
   - Positive polynomial class density `w(x)=1+Σ_{n=1}^{10} (1/4)2^{-n} chi_n(x)` (`x=cos theta`), with exact positivity certificate `w(x)>=1/4`; exact rational character coefficients `t_n=(1/4)2^{-n}`; exact PD character Gram (`11x11`, all rational LDL pivots `>0`), PSD moment Hankel (`5x5`), exact moments `E[chi_1^k]` and cumulants; full moments strictly exceed first-chaos (`D<=1`) moments for `k=2..8` (e.g. `E[X^2]=17/16` vs `1`; `E[X^8]=16477/1024` vs `14`; `kappa_2=67/64` vs `63/64`; `kappa_8=-72373851/1048576` vs `-47626299/1048576`).
   - Gauge-invariant two-holonomy fusion model (`L^2(SU(2)^2)^{SU(2)_diag}`, rational fusion basis `Phi_{ijk}`, Gram `g=d_k/(d_i d_j)`), spin cutoff `P=4`: dimension `55`, exact rational coarse projection `Q` idempotent, `GQ` PSD with trace `rank=5`. Truncating fusion channel `k<=1` captures only `1/(l+1)^2` of `chi_l(UV)` (residual `3/4, 8/9, 15/16, 24/25` for `l=1..4`, exact rational); spin cutoff `i,j<=1` captures `chi_1` fully but misses `chi_2` completely (captured norm `0`, residual `1`).
5. **Bottom line for Opening 18.** Higher-chaos exact truncation is now certified exactly at `m=5` (massive Gaussian) and `m<=12` (product Gaussian), with rational PSD certificates + rational witnesses, and exact SU(2) character-chaos PSD certificates at spin degree up to `10` (doubled label) / fusion cutoff `P=4`. First-chaos truncation is not an upper bound for `alpha, beta, delta^2, ell` (or full-space BL `||S||`, or SU(2) moments/fusion norms); only equality/degenerate cases survive. **All statements are finite 1D Gaussian testbeds and finite SU(2) character models, not actual 4D SU(2) Wilson estimates.** Actual-Wilson all-chaos bounds remain `OPEN`; no a breakthrough claim.

---

## 1. Exact rational Gaussian chaos method

### 1.1 Diagonalised Wick-Fock representation (`PROVED` algebra)

For covariance `C` SPD rational, rational `LDL^T` gives `C=L D L^T`, `D=diag(d_i)>0`. With `phi=L xi`, `xi~N(0,D)`, first-chaos projectors transform by `P_xi=L^T P L^{-T}` and remain rational idempotents, `D`-self-adjoint. In the site Wick-monomial basis of `Sym^m(R^M)` the Gram matrix is **diagonal**:
`G_alpha = prod_i alpha_i! d_i^{alpha_i}`, `|alpha|=m`.
This removes all dense Wick Grams and all square roots. For `M=6,L=3,m=5`, `D=dim Sym^5=C(10,5)=252`, coarse `r=C(7,5)=21`.

Range factors: for any rational projection `P` (`Q'_x, Q_T(x), Q_CT(y), Q_par`) choose a rational basis `g_1..g_q` of the coefficient range and expand the rank-`C(q+m-1,m)` family of Wick monomials in those linear forms; then `Sym^m(P)=F (F^T G F)^{-1} F^T G`. For `M=6,m=5`, exterior cubes have `q=2`, so `F_x` has `6` columns and `T0` has the exact low-rank form
`T0 = I - F B F^T G`, `B = blockdiag(C_x^{-1}/M)`, `R=6*6=36`.
Woodbury gives exact rational
`T0^{-1}=I+F(I-BF^T G F)^{-1}B F^T G`,
and all constants reduce to exact rational `r x r` generalized pencils:
- `beta = lambda_max(Bp, Gc A^{-1} Gc)`, `A=U^T G T0^{-1}U`;
- `eps_D = 1 - lambda_min(H0, Bp)`, `H0=U^T G T0 U`;
- `delta^2 = (1/a) lambda_max(Cdelta, Gc Bp^{-1} Gc)`, `Cdelta=V^T G V - A Gc^{-1} A`, `V=T0^{-1}U`;
- `ell = a lambda_max(Num, Bp)`, `Num=(T0 U)^T G(T0 U) - H0 Gc^{-1}H0`;
- `||S||, eps_X` from `B_S,B_A` using compressed `Q'_x,Q_T(x)`.
Every generalized upper bound `lambda_max <= t` is checked by exact rational PSD of `t Den - Num` (`psd_rat`, symmetric exact Fraction LDL); every lower bound is an exact rational witness vector `v` with exact Rayleigh quotient `v^T Num v / v^T Den v`. For `alpha`, the first-chaos upper bound is certified as a full `6 x 6` generalized pair `(G T_A, G T0)`; the `m=5` lower witness is an exact rational vector evaluated by exact Wick quadratic forms.

### 1.2 Validation against report/111 (`exact` rational reduced pairs, double-precision diagonalisation)

`M=6,L=3,n'=4,m^2=1,a=3/2`. Exact solver reproduces report `M6` `m=1..3` at all printed digits and extends exact rational construction to `m=4,5` (`logs/exact_m6_L3_massive_m5.log`):

| m | beta | eps_D | delta^2 | ell | ||S|| | eps_X |
|---:|---:|---:|---:|---:|---:|---:|
| 1 | 1.16147759855 | 0.137210615471 | 0.002249747005 | 0.001979951161 | 1.6 | 0.363636363636 |
| 2 | 1.11061293386 | 0.086520283900 | 0.013854501940 | 0.016765934545 | 1.02539476744 | 0.212729962709 |
| 3 | 1.09879049593 | 0.076753837177 | 0.014165965972 | 0.018653689552 | 0.696055712739 | 0.140481004598 |
| 4 | 1.08123411914 | 0.063248868976 | 0.012605001217 | 0.017749165003 | 0.482568711817 | 0.096225615762 |
| 5 | 1.06499439557 | 0.050752041835 | 0.010672125576 | 0.014967612065 | 0.338780351866 | 0.066849801651 |

`NUMERICAL` diagonalisation of exact rational matrices; all `m=1,5` entries also carry exact rational PSD intervals in `data/gauss_certs_M6_L3_massive_m5.json`.

### 1.3 Exact rational `m=5` certificates (`PROVED` exact rational)

Selected exact rational bounds from `data/gauss_certs_M6_L3_massive_m5.json` (both lower witness and PSD-certified upper; `logs/verify_all.log` rechecks each):

| quantity | chaos 1 certified bracket | chaos 5 certified bracket |
|---|---|---|
| beta | `[938011901938936018938785454362877785/807602232804685566183988444139874044, 212267/182756]` | `[..., 453387004/425717737]` |
| eps_D | `[4938565134286571918279860272334067577/35992587871693493280962075774727439825, 243/1771]` | `[194763.../383755... , 3978502983909781/78390978100000000]` |
| delta^2 | `[9392625/4174969442, 12789154564607/5684691050000000]` | `[..., 2277253/213383265]` |
| ell | `[270/136367, 270/136367]` | `[..., 12013557/802636850]` |
| ||S|| | `[8/5, 8/5]` | `[..., 324708491/958463173]` |
| eps_X | `[4/11, 4/11]` | `[..., 15237310/227933511]` |

Here `...` abbreviates the exact rational witness lower bound stored in the JSON (the witness is a 21-component rational vector; exact Fractions are printed in `logs/verify_all.log`, lines 17-41). In particular:
- `delta^2_5` lower `11854960.../74055602... > 12789154564607/5684691050000000` (`delta^2_1` PSD upper);
- `ell_5` lower `16166445.../16201427... > 270/136367` (`ell_1` exact);
- `alpha_5` exact rational witness gives `>= 7422554465239829380170351601316000083698607890625/7628123296088041200682186920193463579583086609709 = 0.973051191903 > 42020/45689 = 0.919696206964` (`alpha_1` PSD upper; `data/alpha_counterexample_M6_L3_massive.json`, `logs/alpha_counterexample.log`). Note the witness was found at rational denominator 10; the certified lower bound is already far above first chaos.
- At `m^2=100` (`M=6,L=3`, exact rational pairs): `beta_1 in [1.00370374336,...]`, `beta_2 > beta_1`; `eps_D_1=0.00368563257`, `eps_D_2=0.04270485258` (`data/beta_epsd_counterexample_M6_L3_m2_100.json`, `logs/beta_epsd_counterexample.log`). Both are `COUNTEREXAMPLE` to first-chaos upper bounds at `m=2` with exact PSD certificates.

---

## 2. Product Gaussian exact chaos `m=5..12` (`PROVED` exact rational)

`product_exact.py` independently derives and enumerates all block-occupation fibers (`compositions_into(m,L)`) and all splits (`Binomial(beta_y,1/2)`); every probability, expectation and comparison is exact `Fraction`. Values reproduce report's independent table (`m=5`: `beta=29/28`, `delta^2=559/117600`, `eps_D=1/32`, `ell=79/6144`; `m=6`: `1927/470400`, `287/24576`; `m=12`: `1315019/385351680`, `1050623/100663296`). Selected exact rational table (`L=4,M=8,n'=4,n=2,a=2`; logs `logs/product_exact_L4_m1-12.log`, data `data/product_exact_L4_m1-12.json`):

| m | beta | delta^2 | eps_D | ell |
|---:|---|---|---|---|
| 1 | `1` | `0` | `0` | `0` |
| 2 | `15/14` | `1/100` | `1/16` | `1/48` |
| 3 | `29/28` | `29/3675` | `1/32` | `7/384` |
| 4 | `29/28` | `1/160` | `1/32` | `1/64` |
| 5 | `29/28` | `559/117600` | `1/32` | `79/6144` |
| 6 | `29/28` | `1927/470400` | `1/32` | `287/24576` |
| 12 | `29/28` | `1315019/385351680` | `1/32` | `1050623/100663296` |

Product-Gaussian exact rational PSD certificates at `M=6,L=3,m=5` (smaller torus, `r=21`) are also stored in `data/gauss_certs_M6_L3_product_m2_0_m1-5.json`; exact `m=5` values are `beta=161/160`, `eps_D=1/192`, `delta^2=3/1280`, `ell=15/4096`, `||S||=1/16`, `eps_X=1/80` (all rational intervals of zero width, rechecked in `logs/verify_all.log` lines 58-81). The exact all-chaos fiber formula gives `alpha=1` for all `m>=1` (`PROVED`; report structure, reproduced here); product first chaos captures exactly `alpha=1` (equality), but misses every positive `beta-1, delta^2, eps_D, ell` at `m=2` (exact `COUNTEREXAMPLE`).

---

## 3. SU(2) character chaos exact rational models (`PROVED` finite exact)

### 3.1 Positive rational class measure on one SU(2) plaquette

Using `x=cos theta`, Haar class moments `E[x^{2k}]=C_k/4^k`, characters `chi_n=U_n(x)` (`n=2j`, doubled spin), choose
`w(x)=1+Σ_{n=1}^{10} c_n chi_n(x)`, `c_n=(1/4)2^{-n}`.
Since `|chi_n(x)|<=n+1`, `w(x)>=1-(1/4)Σ_{n=1}^{10}(n+1)/2^n > 1-3/4=1/4>0`; `Z=∫w dU=1`; exact character coefficients `t_0=1`, `t_n=c_n=(1/4)2^{-n}>0`. Exact character Gram `G_{mn}=∫chi_m chi_n w dU=Σ_{k<=10}N_{mn}^k t_k` is rational positive definite (exact LDL pivots >0 in `data/su2_character_exact.json`); exact rational moment Hankel `H_{ij}=E[X^{i+j}]`, `0<=i,j<=4`, is PSD with positive pivots (`logs/su2_character_exact.log`). For `X=chi_1`:
- `E[X^k]=Σ_r (C(k,r)-C(k,r-1))t_{k-2r}` (all fusion coefficients nonnegative; higher character chaos adds positive terms).
- Full vs first-chaos (`D<=1`) exact differences: `k=2: 1/16`, `k=3: 1/32`, `k=4: 13/64`, `k=5: 17/128`, `k=6: 165/256`, `k=7: 249/512`, `k=8: 2141/1024` (all `>0`; `k=1` difference `0`).
- Variance: `var_full = 17/16 - (1/8)^2 = 67/64`; `var_D1 = 1 - (1/8)^2 = 63/64`; difference `1/16` exact.
- Cumulants: `kappa_2=67/64` vs `63/64`; `kappa_4=-2307/2048` vs `-1923/2048`; `kappa_6=194521/32768` vs `144305/32768`; `kappa_8=-72373851/1048576` vs `-47626299/1048576` (exact rational; first-chaos truncation is a lower truncation, not upper).
`data/su2_character_exact.json`, `logs/su2_character_exact.log`.

### 3.2 Gauge-invariant two-holonomy fusion model (`H2_REP` structure)

Take `L^2(SU(2)^2)^{SU(2)_diag}` in the rational unnormalised fusion basis `Phi_{ijk}` (`N_{ij}^k=1`), Gram diagonal `g_{ijk}=d_k/(d_i d_j)`, `d_i=i+1`. Truncate spins `0<=i,j<=P=4`: basis dimension `55`. Coarse vectors `chi_l(UV)=Σ_{k} eps_{lk} Phi_{llk}` (`eps` signs) have exact orthonormal Gram `<chi_l,chi_m>=delta_{lm}`. Orthogonal coarse projection `Q=Σ_l chi_l chi_l^T G` is exact rational, idempotent, and `GQ` is PSD (exact LDL) with rational trace `rank=5` (`P+1`). Exact truncation residuals:
- Keeping only fusion channels `k<=1` (first character channel `k=0` on diagonal even sectors) captures `1/(l+1)^2` of `chi_l(UV)` and leaves residual norm² `1-1/(l+1)^2`: exact `3/4, 8/9, 15/16, 24/25` for `l=1..4` (`>0`, exact rational).
- Keeping only spins `i,j<=1` captures `chi_1` fully (norm `1`) but misses `chi_2` entirely (captured norm `0`, residual norm² `1`).
Per-spin coarse weights `d_k/d_l^2` over fusion channels sum to `1` and rank fraction per diagonal sector is `1/(l+1)`. `data/su2_character_exact.json`, `logs/su2_character_exact.log`.

**Scope:** finite SU(2) character/fusion testbeds only; no β_W>0 interacting Wilson lattice or 4D continuum statement.

---

## 4. First-chaos truncation verdict table

| model / constant | first chaos upper? | certificate |
|---|---|---|
| Product Gaussian beta, delta^2, eps_D, ell | **NO** (`COUNTEREXAMPLE`) | exact rational `m=2,5..12` values > `m=1` |
| Product Gaussian alpha | **YES (equality)** | exact all-chaos `alpha=1`, report + our exact recomputation |
| Massive M6 `m²=1`, delta^2, ell | **NO** (`COUNTEREXAMPLE`) | exact rational `m=5` PSD + witness intervals |
| Massive M6 `m²=1`, alpha | **NO** (`COUNTEREXAMPLE`) | exact rational `m=5` witness `0.973051... > 42020/45689` |
| Massive M6 `m²=100`, beta, eps_D | **NO** (`COUNTEREXAMPLE`) | exact rational `m=2` PSD + witness |
| Massive M6 `m²=1`, beta, eps_D, ||S||, eps_X (m<=5) | YES in tested range only | exact intervals decrease m1→m5; **not** mass-uniform (m²=100 flips beta/eps_D) |
| Full-space product Gaussian ||S|| | **NO** | first chaos `1`, full space `9/4` at L=8 (`QUOTE`/`PROVED` earlier working reports) |
| Full-space product Gaussian eps_X | equality case | `eps_X,full=1/(n'+1)` exact equals first chaos (`QUOTE` report) |
| SU(2) single-plaquette moments/variance | **NO** (first chaos lower) | exact rational differences positive k=2..8; var diff `1/16` |
| SU(2) fusion coarse norm, channel/spin truncation | **NO** (first truncation lower) | residuals `3/4,8/9,15/16,24/25`, spin cutoff misses `chi_2` |

---

## 5. Files and reproducibility

- `src/exact_chaos.py` - rational LDL covariance, diagonal Wick Gram, exact projection factors, Woodbury `T0^{-1}`, exact reduced r×r pencils, float generalized eigen helper.
- `src/certify_reduced.py` - exact PSD upper certificates + rational witness lower bounds for symmetric rational pairs.
- `src/run_gauss_exact.py` - exact rational build + double-precision reduced values for `M=6,L=3` (and M=8 testbed).
- `src/make_gauss_certs.py` - produce JSON exact certificate files.
- `src/certify_alpha.py` - first-chaos exact PSD upper + `m=5` rational power-iteration witness + exact Rayleigh quotient.
- `src/certify_beta_epsd.py` - exact `m²=100` beta/eps_D counterexample intervals.
- `src/product_exact.py` - exact rational product-Gaussian fiber solution all `m=1..12`.
- `src/su2_character_exact.py` - exact rational SU(2) single-plaquette positive density + two-holonomy fusion model certificates.
- `src/verify_all.py` - independent re-check of every stored certificate and inequality (88 PASS / 0 FAIL).
- `data/` - `gauss_certs_M6_L3_massive_m5.json`, `gauss_certs_M6_L3_massive_m2_100_m1-2.json`, `gauss_certs_M6_L3_product_m2_0_m1-5.json`, `alpha_counterexample_M6_L3_massive.json`, `beta_epsd_counterexample_M6_L3_m2_100.json`, `product_exact_L4_m1-12.json`, `su2_character_exact.json`.
- `logs/` - `verify_all.log`, `exact_m6_L3_massive_m5.log`, `gauss_certs_m5.log`, `alpha_counterexample.log`, `beta_epsd_counterexample.log`, `gauss_certs_massive_m2_100.log`, `gauss_certs_product_M6.log`, `product_exact_L4_m1-12.log`, `su2_character_exact.log`.

Reproduce from `the working archive`:
```sh
python3 src/verify_all.py > logs/verify_all.log
# individual builders:
python3 src/make_gauss_certs.py 3 4 massive 1 1,5
python3 src/certify_alpha.py
python3 src/certify_beta_epsd.py
python3 src/product_exact.py 1,2,3,4,5,6,7,8,9,10,11,12
python3 src/su2_character_exact.py
```

---

## 6. Credits, scope, and OPEN items

**Credits.** Internal inputs credited above: report `PROJECTOR_EXACT` conventions and exact first-chaos anchors; report/111/112/114/117 higher-chaos tables, product-fiber formula, SU(2) character/moment and spin-sector ANOVA studies; report `H2_REP` fusion-basis theorem; report external survey (`the working archive`) supplied the external context. External method analogues only (no external 4D result used or claimed): an external public claim Haldane purity-bootstrap preprint (openai/math, Sep 24 2026), T. Grover arXiv:2611.07400, rStation #2/#4/#11/#19 (rstation.ai; AI-generated, unrefereed, no explicit licence; cite URLs only), an external public claim October package `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0), Shoal `shoal/yang-mills-mass-gap` <https://shoal.club/shoal/yang-mills-mass-gap> issues #8/#11, Alpöge-Sussman `github.com/ethanwsussman/Yang--Mills-LLM-experiment` (cite only; no licence, no files copied), and the sources listed in `the working archive` and `report/README.md`. No unlicensed material copied.

**Explicit scope.** Every new proof/certificate here concerns finite 1D Gaussian block-averaging models (`M=6,L=3` and `M=8,L=4`) or finite SU(2) character/fusion models. None is an actual 4D SU(2) Wilson lattice/continuum estimate; no top-tier/a candidate result mass-gap claim is made.

**OPEN.**
- Whether `sup_m alpha_m = 1` (rather than `>1`) in the massive Gaussian family; our exact `m=5` witness only proves finite crossing of `alpha_1`, and report's theorem proves `sup_m alpha_m >=1`.
- All-chaos limits and uniform-in-mass truncation depth for `delta^2, ell` in massive Gaussian; our exact certificates cover `m=5` at one mass plus `m=2` at `m²=100`, not all `m`.
- Whether first-chaos truncation is an upper bound for `||S||, eps_X` for all `m` in massive Gaussian (finite checks `m<=5` say yes at `m²=1`; no proof; product full-space `||S||` fails).
- SU(2) character chaos at `beta_W>0` on an interacting lattice: our SU(2) models are single-plaquette positive density and product-Haar fusion; actual 4D Wilson all-chaos bounds remain `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
