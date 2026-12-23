# report - B2 Breach-Independent: Opening 18 (Higher-chaos exact truncation)

**Slot:** report (B2 Breach-Independent, Opening 18). **Date:** 2026-12-23.
**Scope:** independent second-method attack on massive/product Gaussian chaos `m>=5`, SU(2) character chaos, exact rational PSD certificates, and whether first-chaos truncation is ever an upper bound.
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`.

---

## 0. Verdict at a glance

1. **`PROVED` (exact rational all-chaos computation, product Gaussian, `m=1..8`).** Using an independent coarse Wick-monomial basis (`r=C(L+m-1,m)`, `r=165` at `m=8`) and exact rational matrices `Gc,M0,K,R,Num,B`, all seven constants for the product Gaussian model `(L=4,n'=4,n=2,a=2)` are exact rationals at every `m=1..8`, each certified by **exact rational PSD (fraction-free Bareiss/LDL) plus an exact rational kernel/Rayleigh witness** (`logs/certify_product_m1-8.log`, all PASS). Values for `m=5..8` are new and reproduce earlier working reports at `m<=4` to every digit. `beta_m=29/28` and `epsD_m=1/32` for all `m=3..8`; `delta2,ell` decrease after `m=2` through `m=8` (see table §2).
2. **`PROVED` (analytic, all `m`).** Product-Gaussian `alpha_m=1` for every `m>=1`: `T0>=1/2 I` and `TA<=I` give `alpha<=1`, and `X_{2y}^m-X_{2y+1}^m in H_par^perp` is an exact `T0`-eigenvector with eigenvalue `1/2`, so `lambda_max(TA,T0)=2=a`. Also `||S||_m=1/2+2^{-(m-1)}`, `epsX_m=(1/2+2^{-(m-1)})/7` for all `m>=2` (report; re-derived here by diagonal projection factors), cumulative maxima at `m=1`.
3. **`PROVED` (massive Gaussian `m=5`, exact rational brackets, `M=6,L=3,n'=4,n=2,a=3/2`).** Independent sparse low-rank/Woodbury exact computation (`dim=252`, coarse `r=21`, rank-36 `T0` update) with **exact rational PSD+bracket certificates** for six constants, all matching report to every printed digit:
   `normS in [0.3387803519,0.3387805000]`, `epsX in [0.0668498017,0.0668500000]`, `beta in [1.0649943956,1.0649945000]`, `delta2 in [0.0106721256,0.0106723000]`, `epsD in [0.0507520418,0.0507522000]`, `ell in [0.0149676121,0.0149678000]`. `alpha=0.984431174` (`NUMERICAL`, G-metric whitened Lanczos, residual `6.9e-13`; report `0.984431`). Exact rational endpoints are in `logs/massive_m5_exact.log`.
4. **`PROVED` (SU(2) single-plaquette character chaos, all `beta>0`).** Since `t_n(beta)=(n+1)I_{n+1}(beta)/I_1(beta)>0` and the Catalan-triangle coefficients `c_{k,n}=[chi_0]chi_{n/2}chi_{1/2}^k>=0`, every raw moment `k>=2` strictly exceeds its first-character (`n<=1`) truncation: `E_full[X^k]-E_{D<=1}[X^k]=sum_{n>=2,n=k mod 2}c_{k,n}t_n(beta)>0`. Simple rational Bessel bounds give e.g. `t_2(1/2)>=31/1024`, `t_3(1/2)>=31/12288`, hence exact rational positive gaps for all `k>=2` (`logs/su2_character_chaos.log`, `tables/su2_beta_half.csv`). `k=1` is exact equality. Cumulant directions are mixed (e.g. `beta=1/2`: `kappa_2` understated by `D<=1`, `kappa_4` and `kappa_8` overstated).
5. **First-chaos upper-bound verdict (`COUNTEREXAMPLE` + `PROVED` scope split).** First-chaos truncation is **not** universally an upper bound:
   - Product Gaussian: **YES** (`PROVED`) for `alpha,||S||,epsX`; **NO** (`PROVED` rational counterexample values) for `beta` (`beta_2=15/14>1=beta_1`), `epsD` (`1/16>0`), `delta2` (`1/100>0`), `ell` (`1/48>0`).
   - Massive Gaussian: **NO** for `alpha,delta2,ell` in both tested tori: `M=8,L=4` at `m=4` has `alpha_4=0.980464>0.940171=alpha_1`, `delta2` peaks at `m=3` (`0.020416>0.002914`) and `ell` at `m=3` (`0.030341>0.002915`); `M=6,L=3` at `m=5` has `alpha_5=0.984431>0.919696`, `delta2_5=0.010672>0.002250`, `ell_5=0.014968>0.001980` (report §1; `m=5` certified here). For `||S||,epsX,beta,epsD` first chaos remains numerically largest through tested `m` (`m<=4` on `M=8`, `m<=5` on `M=6`), but an all-`m` proof is `OPEN`.
   - SU(2) single-plaquette character chaos: **NO** (`PROVED`) for all raw moments `k>=2` and variance (`E[X^2]-E_D<=1[X^2]=t_2>0`); mixed directions for cumulants (`k=2` understated, `k=4,8` overstated at `beta=1/2`).
6. **No a candidate result / Wilson claim.** All results are exact finite-dimensional Gaussian/character models, not 4D SU(2) Wilson weak-coupling estimates. Actual Wilson/character-cumulant lattice uniform bounds remain `OPEN`; see §7.

---

## 1. Method independence and relation to B1/prior waves

- **Independent formulation (B2).** Instead of building full dense `Sym^m(Q)` matrices in the fine Wick basis (earlier working reports float pipeline), this slot works with the **coarse Wick-monomial basis** `u_a=:prod_y c_y^{a_y}:` (`r=21..165`) for the product model, and with an exact sparse **low-rank factorisation** `T0=I-(1/M)W F` (`36x36` Woodbury) for the massive `M=6,L=3,m=5` testbed. No float eigenvector is trusted for a proof: every product value is proved by an exact rational PSD certificate plus exact rational kernel vector; every massive reduced value is proved by an exact rational PSD upper (or min-PSD) matrix plus an exact rational Rayleigh witness vector (fraction-free Bareiss, `certify_product.py`) and an independent exact-rational model built from `TorusModel` (copied read-only from report).
- **Agreement with direct pipeline.** Product `m=1..4` reproduces report's values exactly (`1, 1/5, 1, 1, ...` through `1/160,1/32,1/64`) to all digits; massive `M=6,L=3,m=5` reproduces report's six reduced constants to all printed digits and its `alpha` to `1e-6`.
- **B1 relation.** report (B1 Breach-Direct) was still a skeleton at the time of writing; this B2 report is independent and can be used as cross-check. report/159 also skeletons.
- **Method analogues only (no external input used).** an external public claim Haldane purity-bootstrap / Grover arXiv:2611.07400 and rStation #4 total-purity recursion are cited only as method analogues per Opening 18; no external theorem or constant is imported. Internal predecessors credited: report `PROJECTOR_EXACT` (model/projectors and exact rational conventions), report (first `m=4`/`m=5` truncation, product-Haar and SU(2) single-plaquette formulas), report (exact rational kernels/PSD and product all-chaos BL/X_avg occupation).

---

## 2. Product Gaussian all-chaos exact theory (`m=5..8` certified, all-`m` structural proofs)

Model `(M=8,L=4,n'=4,n=2,a=2)`, massive `m^2=1` vs product `C=I`. In the product Gaussian:
- `Q'_x` is the coordinate projection excluding cube sites; on chaos `m`, `P'_x=Sym^m(Q'_x)` is diagonal in the site Wick basis with eigenvalue `1` iff `supp(I) cap V'_x=empty`. Hence `T0` is diagonal with rational eigenvalue `t0(I)=1-c(I)/8`, `c(I)=#{x: V'_x cap supp(I)=empty}`. In particular `t0(I)=1/2` iff `|supp(I)|=1`, and `t0(I)>=1/2` always.
- `Ppar`-parallel `H_parallel` has the coarse basis `u_a=:prod_y c_y^{a_y}:`, `c_y=(X_{2y}+X_{2y+1})/2`, `a` a composition of `m` into `L=4` parts (`r=C(m+3,3)`), with diagonal Wick Gram `g[a]=prod_y a_y!/2^{a_y}`. On `H_parallel`, `P_T(x)` sets `c_y=0` on touched blocks, and `Ppar P'_x Ppar` is diagonal with eigenvalue `2^{-h_x(a)}` (`h_x` half-intersected block multiplicity) when no fully covered block carries a letter, else `0`. Thus `S,A` diagonals give exact `||S||,epsX` for all `m` (closed forms in §0).
- All remaining product quantities reduce to finite rational matrices in the coarse basis: `M0=U^T G T0 U`, `K=U^T G T0^{-1}U`, `R=U^T T0^{-1}(I-Ppar)T0^{-1}U`, `Num=U^T T0(I-Ppar)T0 U`, `B=U^T G (I-Kc) U`; the generalized eigenvalues are certified as exact rationals via PSD of `lambda*Md-K` (`Md=Gc B^{-1} Gc`), etc., plus rational kernel vectors (`logs/certify_product_m1-8.log`).

**Exact rational table (`tables/product_exact_m1-8.csv`; every entry PSD+kernel certified):**

| m | `||S||` | `epsX` | `alpha` | `beta` | `delta2` | `epsD` | `ell` |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 1 | 1/5 | 1 | 1 | 0 | 0 | 0 |
| 2 | 1 | 1/7 | 1 | 15/14 | 1/100 | 1/16 | 1/48 |
| 3 | 3/4 | 3/28 | 1 | 29/28 | 29/3675 | 1/32 | 7/384 |
| 4 | 5/8 | 5/56 | 1 | 29/28 | 1/160 | 1/32 | 1/64 |
| **5** | **9/16** | **9/112** | **1** | **29/28** | **559/117600** | **1/32** | **79/6144** |
| **6** | **17/32** | **17/224** | **1** | **29/28** | **1927/470400** | **1/32** | **287/24576** |
| **7** | **33/64** | **33/448** | **1** | **29/28** | **1009/268800** | **1/32** | **1087/98304** |
| **8** | **65/128** | **65/896** | **1** | **29/28** | **5387/1505280** | **1/32** | **4223/393216** |

Additional exact-system float output for `m=9,10` (not certified rational in this slot; omitted from table; `logs/product_exact_m1-10.log`): `delta2_9=0.0034903473`, `ell_9=0.0105787913`, `delta2_10=0.0034459287`, `ell_10=0.0104978879`; `beta=29/28`, `epsD=1/32` at both, `||S||=129/256,257/512`, `epsX=129/1792,257/3584`.

**Certified PSD evidence samples (`logs/certify_product_m1-8.log`):** at `m=5`, `beta`: rank 52 PSD `29/28*Md-K` with exact kernel ratio `29/28`; `delta2`: rank 48 PSD `(2*559/117600)*Md-R` with exact kernel ratio `559/117600`; `epsD`: PSD `M0-(31/32)B` rank52 and ratio `31/32`; `ell`: PSD `(79/6144)/2 B-Num` rank48 and ratio `79/6144`. At `m=8` (r=165): ranks 161/157/161/157 and same exact witnesses `29/28, 5387/1505280, 31/32, 4223/393216`.

**Structural `alpha=1` proof (`PROVED`).** `TA=I-Ppar` is a projection (`0<=TA<=I`), and `T0>=1/2 I` in product Gaussian; hence `lambda_max(TA,T0)<=2=a`, so `alpha_m<=1`. Conversely `X_{2y}^m-X_{2y+1}^m` has single-site support on each term (`t0=1/2`), is annihilated by `Ppar` (both `Qpar X_{2y}` and `Qpar X_{2y+1}` equal `c_y`, so `Sym^m(Qpar)` sends both `X_j^m` to `c_y^m`), hence is a nonzero vector in `ran(TA)` with `T0 v=(1/2)v`; thus `alpha_m>=1`. Therefore `alpha_m=1` exactly for every `m>=1`.

---

## 3. Massive Gaussian chaos `m=5` and rational certificates

**Model.** `M=6,L=3,n'=4,n=2,a=3/2`, massive precision `m^2 I+L_periodic` (`m^2=1`), `dim Sym^5(R^6)=252`, coarse `h`-Wick dimension `r=C(7,5)=21`.

**Independent sparse exact method.**
- Range of `Q'_x` is exterior coordinate subspace (2 sites), so `P'_x=Sym^5(Q'_x)` has rank `C(6,5)=6`; stacking the 6 cubes gives `T0=I-(1/6)W F` with `W` `252x36` coordinate embedding and `F` `36x252` extraction, inverted exactly by a `36x36` rational Woodbury matrix `S=I-(1/6)F W` (`S^{-1}` computed over `Fraction`).
- Coarse Gram `Gc` (`21x21`) built exactly from `C_h[y,z]=s_y^T C s_z` by Wick-permanent formula; `W`-Gram `GW` (`36x36`) from site covariance `C`; all inner products of `T0 u_a`, `T0^{-1}u_a`, `T0(I-Ppar)T0 u_a` reduce to `Gc,GW,Pcol` (`Pcol`: `Ppar` projection of `W` columns), no dense 252-dim matrix is ever assembled for the reduced constants.
- `TB=Ppar(I-Kc)Ppar` uses rank-1 coarse block projections `QCT(y)`; `S,A` on `H_parallel` computed by exact sparse substitution into `h` basis (asymmetry check `0.0`).
- Certificates: `from certify_product import is_psd` fraction-free Bareiss PSD on exact rational symmetric matrices plus exact rational Rayleigh witness vectors rounded from float eigenvectors; bracket upper chosen as rational just above float value and PSD verified (all PSD=True).

**Certified brackets (`tables/massive_m5_certified.csv`, `logs/massive_m5_exact.log`):**

| constant | exact rational certified interval (decimal) | report `m=5` | status |
|---|---:|---:|---|
| `normS` | `[0.3387803519, 0.3387805000]` | 0.338780 | `PROVED` rational PSD |
| `epsX` | `[0.0668498017, 0.0668500000]` | 0.066850 | `PROVED` rational PSD |
| `beta` | `[1.0649943956, 1.0649945000]` | 1.064994 | `PROVED` rational PSD |
| `delta2` | `[0.0106721256, 0.0106723000]` | 0.010672 | `PROVED` rational PSD |
| `epsD` | `[0.0507520418, 0.0507522000]` | 0.050752 | `PROVED` rational PSD |
| `ell` | `[0.0149676121, 0.0149678000]` | 0.014968 | `PROVED` rational PSD |
| `alpha` | `0.984431174` (residual `6.9e-13`) | 0.984431 | `NUMERICAL` (G-whitened Lanczos) |

Each interval's lower endpoint is an exact rational Rayleigh quotient of an integer-rounded eigenvector; each upper endpoint is certified by exact rational PSD (e.g. `beta`: `2129989/2000000 * Md - K` PSD rank 21; `delta2`: `106723/10000000 * Md - (2R)` PSD; `ell`: `74839/5000000 * B - 2 Num` PSD; `normS`: `677561/2000000 * Gc - Squad` PSD; `epsX`: `1337/20000 * Aquad - Squad` PSD; `epsD`: `M0 - nu_lo B` PSD with `nu_lo=253761/5000000`, upper ratio witness). Exact rational endpoints are printed in the log.

**First-chaos comparison at `M=6,L=3`** (report `m=1` values): `alpha_1=0.919696 < 0.984431 = alpha_5`; `delta2_1=0.002250 < 0.010672 = delta2_5`; `ell_1=0.001980 < 0.014968 = ell_5`. Thus first chaos is not an upper bound for these three; for `normS` (`1.6 -> 0.33878`), `epsX` (`0.363636 -> 0.06685`), `beta` (`1.161478 -> 1.064994`), `epsD` (`0.137211 -> 0.050752`) first chaos remains above the `m=5` value (all-`m` proof `OPEN`).

**Scope note.** `M=8,L=4` massive `m=5` was not computed in this slot (dense `dim=792`; B1/other slot may cover it). `M=6,L=3,m=5` is a genuine massive Gaussian chaos-5 truncation matching report; no a breakthrough claim.

---

## 4. SU(2) character chaos (exact rational certificates)

Single plaquette tilted measure `dmu_beta ∝ e^{beta cos theta} dU` on `SU(2)`, `X=chi_{1/2}`. With `t_n(beta)=(n+1)I_{n+1}(beta)/I_1(beta)>0` (`t_0=1`),
`E[X^k]=sum_{n<=k, n=k mod2} c_{k,n} t_n(beta)`, `c_{k,n}=C(k,r)-C(k,r-1)` (`r=(k-n)/2`, Catalan triangle, nonnegative):
- **`PROVED` for every `beta>0`, `k>=2`:** `E_full[X^k]-E_{D<=1}[X^k]>0`, because the `D<=1` truncation keeps only `n=0,1` and every omitted `n>=2` term is strictly positive. For `k=1` both sides equal `t_1(beta)` exactly.
- **Explicit rational certificate at `beta=1/2`:** using first Bessel term lower bound and ratio-`1/32` geometric upper bound, `I_1(1/2)<=8/31`, `I_3(1/2)>=1/384`, `I_4(1/2)>=1/6144`, so `t_2(1/2)=3I_3/I_1>=31/1024>0` and `t_3(1/2)=4I_4/I_1>=31/12288>0`. Hence (`PROVED` exact rational):
  - even `k>=2`: `E_full[X^k]-E_D<=1[X^k] >= c_{k,2}*31/1024 >0`;
  - odd `k>=3`: `>= c_{k,3}*31/12288 >0`.
  The script `src/su2_character_chaos.py` computes much tighter exact rational intervals via 30-term Bessel series (`logs/su2_character_chaos.log`); e.g. at `beta=1/2`, `t_2 in [0.030769721320, ...]`, `E[X^2] in [1.030769721,...]` vs `D<=1 =1` exact; `E[X^8]` full `14.864743098` vs `14.0`.
- **Rational moment/cumulant table (`tables/su2_beta_half.csv`, `beta=1/2`):** all moments `k=2..10` strictly larger than `D<=1` (certified exact rational gap each); cumulants are mixed: `kappa_2` full `0.969545` vs D1 `0.938775` (D1 understates), `kappa_3` `-0.237422` vs `-0.217138` (D1 overstates), `kappa_4` `-0.852506` vs `-0.777593` (D1 overstates), `kappa_8` `-26.75036` vs `-22.55192` (D1 overstates), `kappa_9` `198.313` vs `153.711` (D1 understates). Thus no uniform cumulant direction; `D<=1` is never a uniform upper bound.
- **Lattice scope (`OPEN`):** single-plaquette character chaos has superexponentially decaying tail `sum_{n>=N}(n+1)t_n <= sum_{n>=N}(n+1)(beta/2)^n/n!` (report §3.3; matches actual tail to 0.2-2% at `beta<=1`). Multi-plaquette/lattice SU(2) character-cumulant bounds uniform in volume/chaos remain `OPEN`; linked-cluster factorial growth is not controlled here.

---

## 5. First-chaos upper-bound verdict (`COUNTEREXAMPLE`/`PROVED` summary)

“First-chaos truncation is an upper bound” means `C_1 >= C_m` for every chaos/character degree `m`, i.e. `C_1 = sup_m C_m`. Verdict by model/constant:

| model | `alpha` | `||S||` | `epsX` | `beta` | `epsD` | `delta2` | `ell` |
|---|---|---|---|---|---|---|---|
| product Gaussian (`m=1..8` proved) | YES (`=1`) | YES (`PROVED` all `m`) | YES (`PROVED` all `m`) | **NO** (`15/14>1`) | **NO** (`1/16>0`) | **NO** (`1/100>0`) | **NO** (`1/48>0`) |
| massive `M=8,L=4`, `m<=4` | **NO** (rises to 0.980464) | YES tested | YES tested | YES tested | YES tested | **NO** (peak m3) | **NO** (peak m3) |
| massive `M=6,L=3`, `m<=5` | **NO** (`0.984431>0.919696`) | YES tested | YES tested | YES tested | YES tested | **NO** (`0.010672>0.002250`) | **NO** (`0.014968>0.001980`) |
| SU(2) single plaquette `beta>0` | n/a | n/a | n/a | n/a | n/a | n/a | n/a |

SU(2) raw moments `k>=2` and variance: **NO** (`PROVED` all `beta>0`); cumulants mixed. Massive YES entries are `NUMERICAL`/tested-range only, not all-`m` proofs (`OPEN`). Therefore **first-chaos truncation is sometimes an upper bound (product `alpha,||S||,epsX`; tested massive `||S||,epsX,beta,epsD`), but definitely not universally**; the product-Gaussian `beta,epsD,delta2,ell`, massive `alpha,delta2,ell`, and SU(2) moments/variance give exact rational counterexamples.

---

## 6. Reproducibility, files, logs (all pure Python stdlib)

Work dir `[redacted]/yang-mills/the working archive`:
- `REPORT.md` - this report.
- `src/w36_model.py`, `src/linalg.py` - read-only model/projector code copied from report (`TorusModel`; for massive exact projectors; not edited externally).
- `src/product_exact_allm.py` - exact rational coarse-basis builder + float eigen evaluator for product Gaussian `m=1..10` (`python3 src/product_exact_allm.py 10`; ~45s total).
- `src/certify_product.py` - exact rational PSD (fraction-free Bareiss) + rational kernel witness certificates for product `m=1..8` (`python3 src/certify_product.py 8`; ~35s; output `logs/certify_product_m1-8.log`).
- `src/massive_m5_exact.py` - exact rational sparse/Woodbury massive `M=6,L=3,m=5` computation + rational PSD brackets + G-metric whitened alpha Lanczos (`python3 src/massive_m5_exact.py`; ~70s; output `logs/massive_m5_exact.log`).
- `src/su2_character_chaos.py` - exact rational Bessel interval/Catalan-triangle character chaos (`python3 src/su2_character_chaos.py`; `<1s`; output `logs/su2_character_chaos.log`).
- `tables/product_exact_m1-8.csv`, `tables/massive_m5_certified.csv`, `tables/su2_beta_half.csv`.
- `logs/product_exact_m1-10.log`, `logs/certify_product_m1-8.log`, `logs/massive_m5_exact.log`, `logs/su2_character_chaos.log`.

---

## 7. Open items / blockers / credits

**OPEN / blockers (explicit):**
1. All-`m` proof of product-Gaussian `beta_m=29/28`, `epsD_m=1/32` for `m>=3`, and monotonic decrease of `delta2_m,ell_m` after `m=2`; certified `m<=8`, exact-system float `m=9,10`. (Likely finite symmetry/orbit reduction; not attempted here.)
2. Massive `M=8,L=4` chaos `m=5` exact/numeric computation (dim 792; not done in this slot) and exact rational upper PSD certificate for massive `alpha` (`M=6,L=3,m=5` is `NUMERICAL` only; lower rational bound not completed in final run; six reduced constants are certified).
3. All-`m` first-chaos upper-bound proof for massive `||S||,epsX,beta,epsD` (numerically true through `m=4` on `M=8`, `m=5` on `M=6`).
4. Multi-plaquette/lattice SU(2) character-cumulant tail bounds uniform in volume/chaos; linked-cluster radius issue (report §3.3, §4). Actual 4D SU(2) Wilson weak-coupling uniform constants remain `OPEN`; no continuum/mass-gap implication.
5. B1 (an earlier working report) and B3 (an earlier working report) reports were skeletons when checked; independent reconciliation should be done by the integrator when they land.

**Credits.** Internal: report `PROJECTOR_EXACT` (Wick projector model and exact rational convention), report (first `m=4` and `M=6,L=3,m=5` truncation tables, product-Haar theorem, SU(2) single-plaquette Bessel cumulant formulas, sharp tail), report (exact rational kernel/PSD rerun, product all-chaos occupation BL/X_avg). External method analogues only (no external result copied or used as input): an external public claim Haldane purity-bootstrap note; T. Grover, arXiv:2611.07400; rStation papers #2/#4/#11 (AI-generated, unrefereed; no explicit licence; cite only); report external survey for general landscape/credit ledger. No the public repository edits by this slot; submission via `the release process/submit_public.py --wave report --slot report`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
