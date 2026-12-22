# Higher-chaos truncation for BL, X_avg, and SDPI

**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`.

---

## 0. Verdict at a glance

1. **Independent exact replication of the report anchors - `PROVED` (exact rational kernels + exact PSD upper certificates, own code).**
   - Product Gaussian, `L=4, n'=4, n=2, a=2`, chaos `m=2` (`dim 36`, coarse `dim 10`):
     `||S||=1`, `eps_X=1/7`, `alpha=1` (`alpha0=2`), `beta=15/14`, `delta^2=1/100`, `eps_D=1/16`, `ell=1/48`.
   - Massive `m^2=1` Gaussian, chaos `m=1` (`dim 8`, coarse `dim 4`):
     `||S||=23547/13585`, `eps_X=7849/27115`, `alpha=110/117` (`alpha0=220/117`), `beta=880/741`, `eps_D=139/880`;
     numerical `delta^2=0.00291424284`, `ell=0.00291477273` reproduce report to all printed digits.
   - Deviations from the report printed `m<=3` table are `<=4.6e-7` in every column (`logs/replicate_check.log`), attributable to printed rounding.

2. **New exact-chaos degrees `m=4` - `NUMERICAL` (double precision, C4 Fourier sectors, Hermitian Jacobi; products/dimensions cross-checked, anchor match to `1e-6`).**
   On `M=8, L=4, n'=4, n=2, a=2` (`dim Sym^4=330`, coarse `dim 35`):
   - **Massive `m^2=1`, `m=4`:** `||S||=1.1560878505`, `eps_X=0.1650766887`, `alpha=0.9804641543`, `beta=1.1025423797`, `delta^2=0.0186432850`, `eps_D=0.0802489458`, `ell=0.0293588953`.
   - **Product Gaussian, `m=4`:** `||S||=0.625`, `eps_X=0.0892857143 (5/56)`, `alpha=1`, `beta=1.0357142857 (29/28)`, `delta^2=0.00625 (1/160)`, `eps_D=0.03125 (1/32)`, `ell=0.015625 (1/64)`.
   - **Cumulative truncation `max_{m<=4}`:**
     - massive: `||S||=1.733309` (m1), `eps_X=0.289471` (m1), `alpha=0.980464` (**m4**), `beta=1.187584` (m1), `delta^2=0.020416` (**m3**), `eps_D=0.157955` (m1), `ell=0.030341` (**m3**);
     - product: unchanged from `D=2` (`||S||=1, eps_X=1/5, alpha=1, beta=15/14, delta^2=1/100, eps_D=1/16, ell=1/48`).
   - **Verdict on first-chaos truncation:** first chaos is **not an upper bound** for `alpha, delta^2, ell` (massive `m^2=1`; jumps `delta^2: 0.00291 -> 0.01975 -> 0.02042 -> 0.01864`, `ell: 0.00291 -> 0.02795 -> 0.03034 -> 0.02936`, `alpha: 0.9402 -> 0.9619 -> 0.9745 -> 0.9805`). At lower masses first chaos also fails for `beta` and `eps_D` (`m^2=0.01`: `beta 1.2886 -> 1.3330 -> 1.3243`, `eps_D 0.2225 -> 0.2464 -> 0.2415`; `m^2=100`: `beta 1.0049 -> 1.0729 -> 1.0368`). First chaos **is** the worst degree for `||S||, eps_X` in every tested Gaussian run through `m=4`, supporting report's conjecture for BL/X_avg.

3. **Cancellation or destruction? Both, in different channels - `NUMERICAL` + structural `PROVED` observation.**
   Chaos sectors are mutually orthogonal, so operator norms/suprema satisfy `sup_m` and cumulative truncations are monotone: there is no additive cross-chaos cancellation that can be invoked to bound the all-chaos constant. Within sectors:
   - `S, A` (**BL/X_avg**): higher chaos **attenuates** (`||S||: 1.7333 -> 1.4232 -> 1.2766 -> 1.1561`; `eps_X: 0.2895 -> 0.2067 -> 0.1825 -> 0.1651`), i.e. cancellation inside the compressed innovation increases with degree; first chaos overstates.
   - `delta^2, ell`: huge growth from `m=1` to `m=2` (up to factor `~1700` near product `m^2=100`: `delta^2 5.89e-6 -> 1.00e-2`), peak at `m=3` in massive `m^2=1`, then **turn down** at `m=4` (`~9%` for `delta^2`, `~3%` for `ell`): higher chaos supplies partial cancellation only after the first-chaos bound is already destroyed. Peak cumulative `delta^2 ~ 0.0204` at `L=4` across tested masses; whether it stays bounded as `m->infinity` is `OPEN`.
   - `alpha`: monotone increasing toward `1` in the tested massive family; no cancellation through `m=4`.

4. **Product-Haar / strong-coupling `beta_W=0` baseline - `PROVED` (exact Z2 Walsh enumeration + general straight-path argument).**
   In the exact `Z2` product-Haar model (`c_y = sigma_{2y} sigma_{2y+1}`, all `2^8` characters, stratified by Walsh degree `m=|S|`): `S=0` identically, `delta^2=ell=eps_D=0`, `||S||=eps_X=0`, `alpha=1` (attained already at `m=1`), `beta=1` (attained at `m=4,6,8`). More generally for any compact group at `beta_W=0` with straight-path block map `c(U_1,U_2)=U_1U_2`, `P'_x P_par = P_T` on coarse functions because integrating one Haar link makes the product uniform, hence `D_x=0` on `H_par`. Product-Haar has no higher-chaos growth; the massive-Gaussian growth comes from non-commuting block average/conditioning, not from chaos degree per se.

5. **SU(2) character tail - `PROVED` single-plaquette coefficient estimate / `NUMERICAL` tail table; actual 4D Wilson `OPEN`.**
   For `w_beta(theta)=exp(beta cos theta)=sum_{n>=0} a_n(beta) chi_n`, `a_n = I_n(beta)-I_{n+2}(beta) = 2(n+1)/beta I_{n+1}(beta) > 0`. Exact Bessel-series table (`logs/su2_character_tail.log`): the L2(Haar) fraction of the single-plaquette density beyond character degree `D=2` is `2.7e-8` (`beta=0.2`), `6.2e-6` (`beta=0.5`), `3.1e-4` (`beta=1`), `4.7e-1` (`beta=10`); minimal degree for 99% density is `D=2,2,3,4,7` at `beta=1,2,3,5,10`. Proven series bound for `n>=1`: `a_n <= (beta/2)^n/n! * exp(beta^2/4)` (ratio `<=0.846` at `beta=1`), superexponential in `n` at fixed `beta`. **No beta-uniform fixed-degree tail bound exists** (the maximum-weight character degree grows without bound: `peak n = 0,0,1,2,3,6,9` at `beta=1,2,5,10,20,50,100`, consistent with `~sqrt(beta)`); any uniform strong-coupling tail must be volume/coupling-quantified. The actual 4D SU(2) Wilson higher-chaos tail at weak coupling is `OPEN`.

6. **Opening 13 verdict:** higher chaos **destroys** the first-chaos-truncation-as-upper-bound reading for SDPI constants (`alpha, delta^2, ell`, and `beta, eps_D` in parts of the mass range), while **attenuating** BL/X_avg (`S,A`) in tested Gaussian models. On small tori higher chaos does not rescue the bounds; it enlarges the worst cumulative constants and reveals non-monotone (`m=3 -> m=4`) behavior in `delta^2, ell`. No a breakthrough claim; no actual-Wilson theorem is proved.

---

## 1. Independent method (pure stdlib, `src/`)

- `src/exact_rat.py` - Fraction matrix algebra, exact symmetric-pivot PSD test, exact RREF kernel, first-chaos `TorusModel` (`Q'_x, Q_T, Q_par, Q_CT(y)`), Wick Gram via multiplicity recursion.
- `src/exact_certify_anchor.py`, `src/run_exact_anchor.py` - exact Fraction chaos build and certificates:
  - generalized eigen upper bound `lam*B - A` PSD (`G`-quadratic-form matrices for SDPI pencils), plus exact kernel vector at `lam`;
  - `delta^2`: exact kernel of `K = T_A T_0^{-1} T_B T_0^{-1}` at `lam=1/50`, exact Rayleigh quotient `1/50` (so `delta^2 = lam/a = 1/100`);
  - `ell`: exact generalized pencil `(Num, Den)` at `lam=1/96`, PSD upper `lam*Den - Num` (so `ell=a*lam=1/48`);
  - `eps_D`: exact kernel + PSD of `T0_r - (1-eps_D) TB_r` on the coarse range.
  All exact tests pass; logs: `logs/exact_anchor_product_m2.log`, `logs/exact_anchor_massive_m1.log`, `logs/exact_anchor_both.log`.
- `src/chaos_scan.py` - numerical chaos scan for `m=1..4`:
  - sparse `Sym^m(Q)` in the site Wick-monomial basis (only distinct translated operators `Q'_{0,1}, Q_{T,0/1}, Q_{CT,0}, Q_par` needed);
  - block-translation `C4` Fourier sectors (`omega in {1,i,-1,-i}`): dimensions at `m=4` are `86,80,84,80` (sum `330`; coarse `10,8,9,8`, sum `35`), reducing all eigenproblems to `d<=86` complex Hermitian matrices;
  - complex Cholesky/solve, Gram-metric whitening `L^dag A L^{-dag}` (`G=L L^dag`), complex Hermitian cyclic Jacobi with residual/unitarity self-test; `T0` whitening yields standard matrices `A',B'`; `alpha=(1/a) lambda_max(A')`, `beta=lambda_max(B')`, `delta^2=(1/a) lambda_max(A'^{1/2} B' A'^{1/2})`; coarse restrictions use an orthonormal basis of `range(Q_par)`; `eps_D=1-1/lambda_max(TB,T0)`; `ell=a lambda_max(W^dag H_T0 (I-H_Qp) H_T0 W, W^dag H_TB W)`; BL/X_avg use `(S_r,I)` and `(S_r,A_r)`.
  - Anchor check: `src/replicate_check.py` compares all `m<=3` values with report: max absolute deviation `3.3e-7` (`normS`), `2.3e-7` (`epsX`), `3.6e-7` (`alpha`), `3.5e-7` (`beta`), `4.9e-8` (`delta2`), `4.5e-7` (`epsD`), `4.5e-7` (`ell`).
- `src/product_haar_boolean.py` - exact enumeration of all 255 nonempty Walsh characters for the `Z2` product-Haar straight-path model (exact Fractions).
- `src/su2_character_tail.py` - pure-stdlib Bessel series for SU(2) character coefficients and L2 density tail table.
- `src/make_tables.py` - builds `tables/chaos_truncation_L4.csv` (20 rows) and `tables/chaos_cumulative_L4.csv` from logs.

Reproduce:
```sh
cd the working archive
python3 run_exact_anchor.py both
python3 chaos_scan.py product 4 0
python3 chaos_scan.py massive 4 1.0
for m2 in 0.01 0.1 10 100; do python3 chaos_scan.py massive 3 $m2; done
python3 product_haar_boolean.py
python3 su2_character_tail.py
python3 make_tables.py && python3 replicate_check.py
```

---

## 2. Truncation tables (`M=8,L=4,n'=4,n=2,a=2`; `m` is the per-chaos value; `RESULT` rows in `logs/`)

### 2.1 Massive `m^2=1` (NEW `m=4` row bold)

| chaos m | dim | `||S||` | `eps_X` | `alpha` | `beta` | `delta^2` | `delta` | `eps_D` | `ell` |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 8 | 1.7333087965 | 0.2894707726 | 0.9401709402 | 1.1875843455 | 2.9142428e-3 | 0.05398373 | 0.1579545455 | 2.9147727e-3 |
| 2 | 36 | 1.4232103321 | 0.2066578528 | 0.9618628683 | 1.1620279188 | 1.9745012e-2 | 0.14051695 | 0.1335991511 | 2.7945734e-2 |
| 3 | 120 | 1.2765888902 | 0.1825302167 | 0.9744543649 | 1.1260570592 | 2.0416049e-2 | 0.14288474 | 0.0993077635 | 3.0341453e-2 |
| **4** | **330** | **1.1560878505** | **0.1650766887** | **0.9804641543** | **1.1025423797** | **1.8643285e-2** | **0.13654042** | **0.0802489458** | **2.9358895e-2** |

Cumulative `D=4`: `BL=1.733309 (m1)`, `eps_X=0.289471 (m1)`, `alpha=0.980464 (m4)`, `beta=1.187584 (m1)`, `delta^2=0.020416 (m3)`, `eps_D=0.157955 (m1)`, `ell=0.030341 (m3)`.

### 2.2 Product Gaussian (NEW `m=4` row bold; cumulative equals `D=2`)

| chaos m | dim | `||S||` | `eps_X` | `alpha` | `beta` | `delta^2` | `eps_D` | `ell` |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 8 | 1 | 1/5 | 1 | 1 | 0 | 0 | 0 |
| 2 | 36 | 1 | 1/7 | 1 | 15/14 | 1/100 | 1/16 | 1/48 |
| 3 | 120 | 0.75 | 0.1071428571 | 1 | 1.0357142857 | 7.891156e-3 | 0.03125 | 0.018229167 |
| **4** | **330** | **0.625** | **0.0892857143** | **1** | **1.0357142857** | **0.00625** | **0.03125** | **0.015625** |

`D=4` cumulative: `||S||=1`, `eps_X=1/5`, `alpha=1`, `beta=15/14`, `delta^2=1/100`, `eps_D=1/16`, `ell=1/48` - report's `D=2` saturation is confirmed at `m=4`.

### 2.3 Mass scan into higher chaos (`m=1..3`; full CSV in `tables/chaos_truncation_L4.csv`)

| `m^2` | m | `||S||` | `eps_X` | `alpha` | `beta` | `delta^2` | `eps_D` | `ell` |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 0.01 | 1 | 2.569140 | 0.491024 | 0.836062 | 1.288634 | 2.0159e-3 | 0.222491 | 1.8365e-3 |
| 0.01 | 2 | 2.498898 | 0.487346 | 0.839951 | 1.332999 | 1.3130e-2 | 0.246375 | 2.4166e-2 |
| 0.01 | 3 | 2.431882 | 0.483675 | 0.843618 | 1.324264 | 1.3670e-2 | 0.241451 | 2.6550e-2 |
| 0.1 | 1 | 2.183577 | 0.429046 | 0.856941 | 1.250826 | 2.4211e-3 | 0.200529 | 2.2812e-3 |
| 0.1 | 2 | 1.938914 | 0.400978 | 0.877282 | 1.275070 | 1.6163e-2 | 0.211773 | 2.7066e-2 |
| 0.1 | 3 | 1.921209 | 0.374416 | 0.893573 | 1.238374 | 2.0099e-2 | 0.187924 | 3.0428e-2 |
| 10 | 1 | 1.170300 | 0.225740 | 0.996516 | 1.043332 | 3.6473e-4 | 0.041532 | 3.6517e-4 |
| 10 | 2 | 1.086779 | 0.155357 | 0.997957 | 1.088236 | 1.1019e-2 | 0.075788 | 2.1529e-2 |
| 10 | 3 | 0.859812 | 0.122859 | 0.999016 | 1.046984 | 9.2540e-3 | 0.040734 | 1.9900e-2 |
| 100 | 1 | 1.019656 | 0.203125 | 0.999952 | 1.004926 | 5.8901e-6 | 0.004902 | 5.8902e-6 |
| 100 | 2 | 1.009852 | 0.144266 | 0.999971 | 1.072902 | 1.0001e-2 | 0.063768 | 2.0844e-2 |
| 100 | 3 | 0.762328 | 0.108904 | 0.999988 | 1.036795 | 8.0050e-3 | 0.032191 | 1.8387e-2 |

Observations: `delta^2` grows by factors `6.5` (`m^2=.01`), `6.7` (`.1`), `6.8` (`1`), `30.2` (`10`), `1698` (`100`) from `m=1` to `m=2`, then is flat or slightly decreasing by `m=3`; `alpha` increases in every mass row; `||S||, eps_X` decrease in every mass row; `beta, eps_D` are non-monotone in mass and can peak at `m=2`.

---

## 3. Product-Haar Boolean exact table (Fractions)

`Z2` spins, coarse `c_y = sigma_{2y} sigma_{2y+1}`, `a=2`; 255 Walsh characters:

| degree `m` | # chars | `alpha` | `beta` | `eps_D` | `||S||` | `eps_X` |
|---:|---:|---:|---:|---:|---:|---:|
| 1 | 8 | 1 | - | - | 0 | 0 |
| 2 | 28 | 4/5 | 4/5 | -1/4 | 0 | 0 |
| 3 | 56 | 2/3 | - | - | 0 | 0 |
| 4 | 70 | 4/7 | 1 | 0 | 0 | 0 |
| 5 | 56 | 1/2 | - | - | 0 | 0 |
| 6 | 28 | 1/2 | 1 | 0 | 0 | 0 |
| 7 | 8 | 1/2 | - | - | 0 | 0 |
| 8 | 1 | 0 | 1 | 0 | 0 | 0 |

All-chaos exact: `alpha=1, beta=1, eps_D=0, delta^2=ell=0, ||S||=eps_X=0` (`S=0` on every coarse character; `delta=ell=0` because on the coarse range `Q_par=1 => T_A=0` and `(I-P_par)T_0=0`). `-` means the chaos sector contains no nonzero coarse-range character (`TB=0` there), so `eps_D` has no finite minimizer in that sector.

---

## 4. Connections to other openings / what this changes

- **O12 (this opening):** exact rational anchors replicated; `m=4` shows `delta^2, ell` turn down after peaking at `m=3`, so a worst-case growth bound cannot be inferred from monotonicity in `m`, while first-chaos truncation is definitively not a valid upper bound for SDPI constants (`alpha` keeps rising; `beta, eps_D` also rise with `m` in parts of the mass range). `||S||, eps_X` remain worst at first chaos through `m=4` (support for report's conjecture, not proof).
- **O9/O14 (dressed Schur / direct M2):** higher-chaos `delta^2` and `ell` are the terms that increase; any SDPI proof using first-chaos `delta, ell` as upper bounds is invalid already on the `L=4` massive Gaussian. BL/X_avg (O10) is better behaved: first-chaos truncation upper-bounds `||S||, eps_X` in all tested Gaussian runs.
- **O11 (pinning/hidden holonomy):** the product-Haar straight-path calculation is the clean commuting baseline; the non-Wilson massive Gaussian shows the non-commuting conditioning needed to generate `delta, ell` at higher chaos.
- **Strong-coupling Wilson:** product-Haar (`beta_W=0`) has no higher-chaos growth (`S=0`, `delta=ell=epsD=0`); at `beta_W>0` SU(2) character coefficients decay only at fixed `beta_W` and with no beta-uniform fixed-degree tail, so extending the Gaussian `m=2+` growth to actual 4D Wilson remains `OPEN`.

---

## 5. File map

- `REPORT.md` (this file); `src/` (all scripts above); `logs/` (`exact_anchor_product_m2.log`, `exact_anchor_massive_m1.log`, `exact_anchor_both.log`, `chaos_scan_product_m1to4.log`, `chaos_scan_massive_m1to4.log`, `chaos_scan_massive_m2_*_m1to3.log`, `product_haar_boolean.log`, `su2_character_tail.log`, `replicate_check.log`); `tables/chaos_truncation_L4.csv`, `tables/chaos_cumulative_L4.csv`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
