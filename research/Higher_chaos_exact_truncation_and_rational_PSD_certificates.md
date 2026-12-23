# report - B1 Breach-Direct: Opening 18 (Higher-chaos exact truncation)

**Slot:** report (B1 Breach-Direct) · **Date:** 2026-12-23
**Target:** Compute massive/product Gaussian chaos `m>=5` and SU(2) character chaos; give rational PSD certificates and settle whether first-chaos truncation is ever an upper bound.

---

## 0. Verdict at a glance

1. **First-chaos truncation is NOT an upper bound for the SDPI constants `alpha, delta^2, ell` in the massive Gaussian - exact rational certificates at the first failing degree `m=2`, plus an exact finite-degree witness with `alpha_m > alpha_1` at `m=9` (`PROVED`, exact `Fraction`).**
   - Massive `m^2=1`, `L=4, n'=4, n=2` (`M=8`, `a=2`): at `m=1` (dim 8) all seven constants are certified by exact rational kernel vectors + exact rational PSD upper certificates in the G-metric (`logs/certificates_m1_m2.log`, all `kernel_dim>=1`, `psd=True`):
     `alpha=110/117`, `beta=880/741`, `delta^2=4125/1415462`, `eps_D=139/880`, `ell=513/176000`, `||S||=23547/13585`, `eps_X=7849/27115`.
   - At `m=2` (dim 36, coarse dim 10) we upgrade report/114's one-sided witnesses into rigorous **two-sided exact rational PSD intervals** for all seven constants (`logs/certificates_m1_m2.json`):
     | constant | massive `m=1` exact | massive `m=2` exact rational interval | `m=2 > m=1`? |
     |---|---:|---:|---|
     | `alpha` | `110/117 = 0.940170940171` | `[0.961862868305, 0.961862870000]` (`upper=96186287/10^8`) | **YES** (`+0.02169`) |
     | `delta^2` | `4125/1415462 = 0.002914242841` | `[0.019745011326, 0.019745015000]` (`upper=3949003/2·10^8`) | **YES** (`6.78x`) |
     | `ell` | `513/176000 = 0.002914772727` | `[0.027945734296, 0.027945740000]` (`upper=1397287/5·10^7`) | **YES** (`9.59x`) |
     | `beta` | `880/741 = 1.187584345479` | `[1.162027918767, 1.162027920000]` | no (m=1 max here) |
     | `eps_D` | `139/880 = 0.157954545455` | `[0.133599151064, 0.133599151100]` | no (m=1 max here) |
     | `||S||` | `23547/13585 = 1.733308796467` | `[1.423210332057, 1.423210340000]` | no (m=1 max here) |
     | `eps_X` | `7849/27115 = 0.289470772635` | `[0.206657852783, 0.206657860000]` | no (m=1 max here) |
     Lower bounds are exact rational Rayleigh quotients of rational witness vectors (denominator `10^6`); upper bounds are certified by exact rational PSD of `c B - A` (36×36 or 10×10, exact `Fraction` symmetric pivoting). All `A-S ⪰ 0` checks True at m=1 and m=2.
   - **Exact finite-m witness (`PROVED`, exact rational, no floating eigenvalues):** report's single-site Wick-power test state `v_m=:phi_j^m:` gives `alpha_m >= (1-q_j^m)/(a(1-(1/M)Σ_x ρ_{x,j}^m))` with exact `q_j=535/752`, `ρ_{x,j}∈{1 (4×), 76/517 (2×), 13/517 (2×)}` (re-derived from `C Q_{par}` and `C Q'_x` in `src/certify_m1_m2.py`). For `m<=8` this vector's bound stays below `alpha_1=110/117`; at **`m=9`** it is exactly
     `24696241311823676027112944968205381/25905780699878712611761729233223680 = 0.953310058397... > 110/117 = 0.940170940171` (excess `1.314e-2`; at `m=10`: `0.966783...`). This turns report's `liminf alpha_m>=1` into a **finite exact counterexample** `alpha_9>alpha_1`; no 792- or 19448-dimensional matrix certificate is needed.
2. **Product Gaussian `L=4, n'=4` exact rational chaos through `m=12` (`PROVED`, exact `Fraction` fiber arithmetic; independently reran report code copy).** `alpha_m=1` all `m`; for `m>=3`, `beta_m=29/28`, `eps_D,m=1/32`, with exact per-chaos `delta^2_m` and `ell_m` strictly decreasing for `m>=2`: `m=5: (559/117600, 79/6144)`, `m=6: (1927/470400, 287/24576)`, `m=7: (1009/268800, 1087/98304)`, `m=8: (5387/1505280, 4223/393216)`, `m=9: (105079/30105600, 16639/1572864)`, `m=10: (59281/17203200, 66047/6291456)`, `m=11: (1649143/481689600, 263167/25165824)`, `m=12: (1315019/385351680, 1050623/100663296)`. Cumulative maxima remain exactly `m=2`: `(beta, delta^2, eps_D, ell)=(15/14,1/100,1/16,1/48)` (`logs/product_exact_m8.log`, `logs/product_exact_m12.log`). Thus first chaos (`1,0,0,0`) fails as an upper bound for **every** SDPI defect in the product model.
3. **Massive Gaussian `m=4,5` independent replication (`NUMERICAL`, double precision):** our rerun of the low-rank-factor pipeline (`logs/recheck_massive_m4_m5.log`, 27.7 s and 219.8 s) reproduces report to all 8 printed decimals: `m=4: alpha=0.98046415, beta=1.10254238, delta^2=0.01864328, eps_D=0.08024895, ell=0.02935890, ||S||=1.15608785, eps_X=0.16507669`; **`m=5` (dim 792, coarse 56): `alpha=0.98418887, beta=1.09127851, delta^2=0.01657959, eps_D=0.07286339, ell=0.02759778, ||S||=1.04155930, eps_X=0.14859707`**. Cumulative maxima through `m=5` on this torus: `delta^2=0.02041605` (m=3), `ell=0.03034145` (m=3), `beta=1.18758435`, `eps_D=0.15795455`, `||S||=1.73330880`, `eps_X=0.28947077` (m=1), `alpha=0.98418887` (m=5, still rising; exact `alpha_9>=0.95331` and limit `>=1` via Wick vector). No `m>=6` float run performed here.
4. **SU(2) single-plaquette character chaos (`PROVED` exact formal series + rigorous rational Bessel bounds + exact positivity-failure certificate at `β=2`).**
   - Exact formal series: `t_n(β)= (n+1)I_{n+1}/I_1` has leading term `β^n/(2^n n!)` for `n=1..9` (e.g. `t_1=β/2-β^3/48+β^5/768-...`, `t_2=β^2/8-β^4/128+β^6/1920-...`), all coefficients computed exactly to order 30 (`logs/su2_character_chaos.log`).
   - Fusion multiplicities `c_{k,n}=[χ_0]χ_{n/2}χ_{1/2}^k` (integer table k≤12: e.g. k=2 `[1,0,1]`, k=4 `[2,0,3,0,1]`, k=8 `[14,0,28,0,20,0,7,0,1]`, k=12 `[132,0,297,0,275,0,154,0,54,0,11,0,1]`). Exact moment identity `E_full[X^k]-E_{D≤1}[X^k]=Σ_{n=2}^k c_{k,n} t_n > 0` for every `k>=2`, `β>0` since `t_n>0`; **first-character-chaos truncation strictly understates every moment `k>=2`** (e.g. `E[X²]=1+t_2`, `E[X⁴]=2+3t_2+t_4`).
   - Rigorous rational Bessel bounds (exact `Fraction` Taylor + geometric tail, K=40): `t_1(1)=0.4803874477<1/2`; `t_1(3/2)=0.6882880141>1/2`; `t_1(2)=0.8662548534 > 17/20`; `t_2(1)=0.1176753136` (matches report variance gap `1.117675314-1`). Since `X=χ_{1/2}` ranges over `[-2,2]`, the truncated density `1+t_1 X` is pointwise nonnegative iff `t_1<=1/2`; the crossing `β_*=1.0445...` is bracketed to `[1.044434,1.044678]` (`NUMERICAL` root location; signs at rational endpoints `PROVED`).
   - **Exact positivity-failure certificate at `β=2` (`PROVED`):** for `q(X)=(2-X)^5 >= 0` on `[-2,2]`, exact Haar moments (Catalan `1,1,2,5,14,42,132`) give `E_{D≤1}[q]=132-165 t_1=33(4-5t_1)`. Since the exact Bessel bounds prove `t_1(2)>17/20`, `E_{D≤1}[q] < 132-165·(17/20) = -33/4 < 0`. Hence the first-character-chaos truncated functional is **not a positive measure** at `β=2` (no PSD moment matrix / Hankel positivity can realize it); this is an exact rational certificate built from rational Bessel bounds.
   - Exact Haar cumulants `κ_2..κ_20 = [1,-1,5,-56,1092,-32670,1387815,-79389310,5882844968,-548129834616]` match report's sequence (`PROVED` exact series).
5. **Bottom line on "is first-chaos ever an upper bound?":** in Gaussian quadratic-form constants chaos sectors are orthogonal, so the all-chaos value is `sup_m c_m>=c_1`: first-chaos truncation is an upper bound only when `m=1` itself happens to be the global maximizer. Exact counterexamples: massive `alpha_2>alpha_1` (PSD interval), `delta^2_2>delta^2_1`, `ell_2>ell_1`, `alpha_9>alpha_1` (exact finite witness); product `beta_2>beta_1`, `delta^2_2>delta^2_1`, `eps_D,2>eps_D,1`, `ell_2>ell_1` (exact). Genuine positive cases: product Gaussian `L=4` `alpha_m=1` and `||S||,eps_X` maxima at `m=1` (report/118 exact all-chaos formulas), and massive `m^2=1` `beta,eps_D,||S||,eps_X` at `m<=5` (our PSD intervals + earlier working reports m=5 log; but `beta,eps_D` fail at other masses per report). **No universal first-chaos upper-bound theorem exists; only model/constant-specific coincidences.**

---

## 1. Exact massive Gaussian certificates (`PROVED`)

- **Model:** report 1D torus, `M=8`, `L=4` blocks `{2y,2y+1}`, fine cube length `n'=4`, `n=2`, `a=L/n=2`; covariance `C=I` (product) or `C=(I+L_periodic)^{-1}` (massive `m²=1`, rational). Chaos `m` in Wick monomial basis with Gram `G_m`; `T_0=I-(1/M)Σ Sym^m(Q'_x)`, `T_A=I-Sym^m(Q_par)`, `T_B=Sym^m(Q_par)(I-(1/L)Σ Sym^m(Q_{T_c(y)}))Sym^m(Q_par)`; `S=Σ_x(P_par Sym^m(Q'_x)P_par − Sym^m(Q_{T(x)}))`, `A=Σ_x(I−Sym^m(Q_{T(x)}))` on coarse subspace.
- **Certificates:** `src/certify_m1_m2.py` → `logs/certificates_m1_m2.log`, `logs/certificates_m1_m2.json`.
  - m=1: exact rational kernel + exact PSD upper via `psd_rat` for all seven constants (G-metric forms `G T_A, G T_B, G T_0`; coarse restricted forms for `epsD, ell, delta², BL, epsX`).
  - m=2: rational generalized-eigenvector lower witnesses + exact PSD upper `cB−A ⪰0` (symmetric 1×1 pivot exact arithmetic); intervals in §0 table.
  - `A-S ⪰0` exact True (m=1 and m=2).
- **Finite-m Wick witness:** formula `alpha_m >= (1-q_j^m)/(a(1-(1/M)Σ_x ρ_{x,j}^m))`, `q_j=535/752`, `ρ∈{1×4,76/517×2,13/517×2}`, verified against direct G-metric chaos-2 quotient: `e_0^2` quotient `536393/537024 = 2·R(2)/a` (`logs/exact_m2_upper.log` line 13). First crossing at `m=9`; exact `alpha_9` lower fraction in JSON/log; `m=1..8` below `alpha_1`.
- **Other scripts/logs:** `src/exact_massive_step1.py` (`logs/exact_massive_step1.log`), `src/exact_massive_m2_intervals.py` (`logs/exact_m2_intervals.log`), `src/exact_m2_upper.py` (`logs/exact_m2_upper.log`, direct G-metric check + all coarse PSD upper tests). The Euclidean-coordinate Rayleigh check in `exact_massive_step1.log` line 28 used `e^T A e` without G; G-metric is the correct quotient (see `exact_m2_upper.log` line 13).

---

## 2. Product Gaussian chaos `m>=5` exact table (`PROVED`)

`src/product_allchaos.py` (copy of report read-only code, unedited) uses the exact fiber decomposition in site Wick-occupation basis: `T_0` diagonal with `λ_0=1−c(α)/M`, `T_A,T_B` block diagonal over coarse occupations `β`; every value exact `Fraction`; asserts Gram identity `G=∏ b_y!2^{b_y}`. `logs/product_exact_m8.log` (`m<=8`) and `logs/product_exact_m12.log` (`m<=12`, 79 s).

| m | beta | delta² | eps_D | ell | alpha |
|---:|---:|---:|---:|---:|---:|
|1|1|0|0|0|1|
|2|15/14|1/100|1/16|1/48|1|
|3|29/28|29/3675|1/32|7/384|1|
|4|29/28|1/160|1/32|1/64|1|
|5|29/28|559/117600|1/32|79/6144|1|
|6|29/28|1927/470400|1/32|287/24576|1|
|7|29/28|1009/268800|1/32|1087/98304|1|
|8|29/28|5387/1505280|1/32|4223/393216|1|
|9|29/28|105079/30105600|1/32|16639/1572864|1|
|10|29/28|59281/17203200|1/32|66047/6291456|1|
|11|29/28|1649143/481689600|1/32|263167/25165824|1|
|12|29/28|1315019/385351680|1/32|1050623/100663296|1|

Cumulative maxima all at `D=2`: `(beta, delta², eps_D, ell)=(15/14,1/100,1/16,1/48)`; `||S||,eps_X` product all-chaos exact formulas from report/118 (`L=4,n=2`: `||S||_m=1/2+2^{-(m-1)}` (`m>=2`), `||S||_1=1`; `eps_X,m=1/5` at m=1, `(1/2+2^{-(m-1)})/7` for m>=2) have `m=1` maximum. General-`m` monotonicity of `delta²_m,ell_m` for `m>=2` is suggested by exact `m<=12` values but not proved here (`OPEN`).

---

## 3. SU(2) character chaos (`PROVED` exactly; details in §0.4)

`src/su2_character_chaos.py` → `logs/su2_character_chaos.log`, `logs/su2_character_chaos.json`.
- Exact formal series `t_n` to order 30 for `n=1..9`; leading term verified; `w_β/a_0=1+Σ_{n≥1}t_n χ_{n/2}`, `t_n=(n+1)I_{n+1}(β)/I_1(β)>0`.
- Fusion/moment table through `k=12`; exact moment identity and strict positivity of `E_full[X^k]−E_{D≤1}[X^k]` for all `k>=2`, `β>0`; `E[X²]=1+t_2`, `E[X⁴]=2+3t_2+t_4`, `E[X⁶]=5+9t_2+5t_4+t_6`, etc.
- Rigorous rational Bessel interval bounds (Taylor + exact geometric tail) at `β=1/10,1/2,1,3/2,2,3`; `t_1` bounds and threshold bracket `β_*∈[1.044434,1.044678]` for `t_1=1/2`.
- Exact positivity failure of D≤1 truncated density at `β=2`: `q(X)=(2-X)^5`, `E_{D≤1}[q]=132−165t_1 < −33/4 <0` using `t_1(2)>17/20` (proved exact). Note `X` range `[-2,2]`, so threshold is `t_1≤1/2`, not `1`; at `β=2` `t_1≈0.866`.
- Haar cumulants κ_2..κ_20 exact, matching report sequence.

---

## 4. What this means for Opening 18 / consumer chain

- Chaos sectors are orthogonal invariant blocks; `c_all=sup_m c_m>=c_1`. Cumulative truncation is running max; no inter-chaos cancellation. First-chaos-only arguments are quantitatively wrong by factors `6.8-9.6×` at the first failing massive degree and miss every product SDPI defect (zero at m=1 vs positive at m=2).
- Massive `m^2=1` through `m=5` (our rerun): `delta²,ell` peak at `m=3` and decay `m=4,5`; `alpha` keeps increasing (`0.9402→0.9842`); `beta,eps_D,||S||,eps_X` peak at `m=1`. For product `L=4` cumulative maxima stabilize at `D=2` exactly through `m=12`; exact all-chaos BL/X_avg decay geometric (report/118).
- No actual 4D SU(2) Wilson claim: finite Gaussian toys and single-plaquette character algebra only. report external survey: no external 4D weak-coupling estimate; Haldane purity bootstrap / Grover arXiv:2611.07400 / rStation #4 are method analogues only (cite only; rStation unrefereed, no explicit licence).

---

## 5. OPEN items / blockers

- Massive `m>=6` (float not run here; report did only m≤5; our m=5 replication 220 s); exact rational PSD for massive `m>=3` (dim 120; not attempted); proof of massive high-`m` decay/boundedness for `delta²,ell,||S||,eps_X`; proof of `alpha_m` behavior (`liminf>=1`; whether `alpha_m>1` finite; our Wick witness `<1` approaching 1).
- General-`m` monotonicity/tail theorem for product `L=4` `delta²_m,ell_m` (`OPEN`; exact through m=12).
- Multi-plaquette/Wilson-lattice character chaos and actual `(H2)`/SDPI implications (`OPEN`); single-plaquette only here.
- No external 4D input found by report; no effect on Clay status.

---

## 6. Files and reproducibility (all under `the working archive`, pure stdlib)

- `REPORT.md` - this report.
- `src/certify_m1_m2.py` → `logs/certificates_m1_m2.log`, `logs/certificates_m1_m2.json` (m=1 exact kernels+PSD; m=2 tight rational PSD intervals; m=9 exact Wick witness; ~32 s).
- `src/exact_massive_step1.py`, `src/exact_massive_m2_intervals.py`, `src/exact_m2_upper.py` + logs (`exact_massive_step1.log`, `exact_m2_intervals.log`, `exact_m2_upper.log`).
- `src/product_allchaos.py` → `logs/product_exact_m8.log`, `logs/product_exact_m12.log`.
- `src/su2_character_chaos.py` → `logs/su2_character_chaos.log`, `logs/su2_character_chaos.json`.
- `src/run_gauss_scan.py` + `src/fast_chaos.py`, `src/gauss_fock.py`, `src/linalg_111.py` → `logs/recheck_massive_m4_m5.log` (m=4 27.7 s; m=5 219.8 s; matches report 8 digits).
- Copied read-only dependencies: `src/model.py`, `src/exact_ops.py`, `src/linalg.py` (from report), `src/fast_chaos.py`, `src/gauss_fock.py`, `src/linalg_111.py`, `src/run_gauss_scan.py`, `src/product_allchaos.py` (from report/112; only import redirect `linalg`→`linalg_111` in the two fast files; no math edits).
- `tables/` - CSV summaries (certified constants, product exact table, SU2 summary).
- Reproduce quick: `python3 src/certify_m1_m2.py`, `python3 src/su2_character_chaos.py`, `python3 src/product_allchaos.py 12 4`, `python3 src/run_gauss_scan.py --model massive --ms 5`.

---

## 7. Labels / credits

`PROVED` = exact rational kernel/PSD/formal-series checks or exact algebra; `NUMERICAL` = double precision (m=4,5 rerun; β_* root bracket); `COUNTEREXAMPLE` = explicit failing degrees in Gaussian/single-plaquette testbeds; `OPEN` = actual Wilson/all-`m` questions. Prior report/111/112/113/114/117/118 (same opening, previous wave) credited for baseline models, m≤4 rows, Wick-power theorem and product fiber code; our new contributions: tight two-sided exact rational PSD intervals at massive m=2, m=9 exact finite α witness, product exact m=5..12 displayed table, m=5 independent numeric rerun, SU(2) exact moment/fusion/positivity-failure certificates and Bessel bounds. External survey credit per report (Shoal issues #8/#11; an external public claim YM commit `319ecd52...`; Alpöge-Sussman cite only; Haldane/Grover arXiv:2611.07400/rStation #4 method analogues only; no external code copied).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
