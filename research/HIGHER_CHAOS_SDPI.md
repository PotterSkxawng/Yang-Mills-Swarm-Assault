# report - Cavalry Higher Chaos: higher-chaos SDPI/truncation, exact rational PSD certificates and first-chaos failure tables

**Slot:** report (Cavalry, rapid exploitation) · **Wave:** report · **Date:** 2026-12-23
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`. Every exact/numeric statement below concerns the 1D Gaussian block-averaging toy models of report / report,115,116,117 / report, or finite-dimensional character algebra. **No actual 4D SU(2) Wilson theorem, mass-gap proof, or a breakthrough claim is made.** Clay problem remains `OPEN`.

---

## 0. Verdict at a glance

1. **Exact product-Gaussian higher-chaos sector audit (`PROVED`, exact `Fraction`; new independent code).** All-sector scans (every block-degree composition, Gram identity `G=prod_y b_y! 2^{b_y}` asserted, `alpha=1` upper inequality `a*min lam0 >= 1` asserted at every sector) reproduce and extend report/115/116/157:
   - **`L=4, n=2, n'=4`**: exact per-chaos maxima through `m=8`; cumulative maxima `(beta, delta^2, eps_D, ell)=(15/14, 1/100, 1/16, 1/48)` at `m=2`.
   - **`L=8, n=2` (legal window)**: `m=2:(29/28, 1/100, 1/32, 1/48)`, `m=3:(23/22, 29/3675, 1/24, 7/384)`, `m=4:(299/280, 1/160, 1/16, 1/48)`. Therefore `beta` strictly rises `29/28 < 23/22 < 299/280` at `m=2,3,4` and `eps_D` rises `1/32 < 1/24 < 1/16`: **`D=2` stabilization is false exactly at `L=8`**.
   - **`L=12, n=2`**: `m=2` and `m=3` maxima equal `L=8` values (`29/28,1/100,1/32,1/48`; `23/22,29/3675,1/24,7/384`).
2. **Exact rational PSD certificates (`PROVED`).**
   - Product sectors: exact PSD of `beta*G*T0 - G*T_B >= 0` on the winning fiber plus exact zero kernel witness `v_alpha=E_alpha/lam0_alpha`: `PSD=True, kernel_witness=True` for `L=4,m=2` sector `(0,1,0,1)` (`beta=15/14`) and `L=8,m=4` sector `(0,1,0,1,0,1,0,1)` (`beta=299/280`); full JSON in `logs/product_sector_certificates.json`.
   - Massive Gaussian `L=4, m^2=1`: independent exact rational PSD brackets (fraction-free Bareiss) **replicate report** for `alpha,beta,BL,epsX,eps_D` at `m=1,2`; all intervals contain report's certified values (`logs/certificates_massive_L4_selfcheck.json`).
   - Massive Gaussian **`L=8, n'=4, m^2=1`, legal window, first chaos `m=1`** (new; `logs/certificates_massive_L8.json`): exact rational PSD intervals `alpha in [0.940168008543, 0.94019575]`, `beta in [1.192646431592, 1.192657]`, `BL in [30646729/16752395=1.829393886665, 457351/250000=1.829404]`, `epsX in [0.300692328438, 0.300703]`, `eps_D in [0.161527869162, 0.161538]`; contain report's float values.
3. **First-chaos failure tables (`PROVED` exact rational where exact; `NUMERICAL` labelled).** See `tables/FIRST_CHAOS_FAILURES.md` and §3. Product Gaussian: first chaos `(beta,delta^2,eps_D,ell)=(1,0,0,0)`; `m=2` strictly positive for all four (`L=4,8,12`), and at `L>=8` `beta,eps_D` exceed `m=2` again at `m=3,4`. Product BL norm `||S||`: first chaos `1`, all-chaos exact supremum `9/4` (`L=8`) and `4` (`L=12`); first-chaos failure. Massive `L=4,m^2=1`: first chaos fails for `alpha,delta^2,ell` (report exact intervals; our independent PSD brackets confirm `alpha_2>alpha_1`, and `beta,eps_D,BL,epsX` first-chaos maximum at `m<=2`). Massive `L=8,m^2=1`: report `NUMERICAL` `m=2` values (`||S||_2=3.3354407043 > ||S||_1=1.8294`, `alpha,delta^2,ell` increase; `beta,eps_D,epsX` decrease) remain `NUMERICAL`; exact `m=2` PSD is `OPEN` (dim 136; our direct form build would be too slow under host load).
4. **Open / blockers:** exact `L=8` massive `m=2` PSD certificates; exact rational `delta^2,ell` intervals for massive models (our script omitted `T^{-1}`; report has L=4 exact); product-model all-`m` proof of `delta^2/ell` maxima at `m=2` and global `beta` bound `7/6`; actual 4D SU(2) Wilson higher-chaos/truncation bounds. External survey report supplies no 4D weak-coupling input.

---

## 1. Context read, scope, credits

Read: `report/README.md`, `earlier working reports.md`, `NEXTGEN_SWARM_W37.md`, `the working archive`, `the working archive`, `the working archive`, `the working archive`, report chaos reports `report/115/116/117`, report an earlier working report (and skeletons of opening-18/21 slots), `external_research/HANDOFF.md` (cited through report). Internal read-only exact linear algebra files `model.py`, `linalg.py`, `exact_ops.py` were copied from `the working archive` into `src/` with attribution; our new code is `certify_product_sectors.py`, `certify_massive_L.py`, `make_first_chaos_tables.py`.

External-method credit (per report README/report; no external code copied): Shoal `shoal/yang-mills-mass-gap` issues #8/#11; an external public claim October package `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0); Alpoge-Sussman (cite only, no licence); Grover arXiv:2611.07400 and an external public claim Haldane purity-bootstrap method analogues; rStation papers unrefereed/no explicit licence (cite only). None supplies a 4D Wilson all-chaos estimate or is used as input.

---

## 2. Product Gaussian exact sector audit and certificates (`PROVED`)

Model (earlier working reports/115): fine periodic sites `M=2L`, blocks `{2y,2y+1}`, block average, cube length `n'=2n`, `n=2`, prefactor `a=L/n`. On chaos `m`, decompose into block-degree sectors `beta=(beta_y)`, `sum beta_y=m`; fiber splits `r_y in 0..beta_y`, occupations `alpha` on `2L` sites, `E_alpha=prod_y C(beta_y,r_y)`, `g_alpha=prod_i alpha_i!`, weights `w=g*E^2`, `G=sum w=prod_y beta_y! 2^{beta_y}` (asserted in code), `lam0=1-c/M` (`c`=# fine cubes avoiding support), `lamB=1-d/L` (`d`=# coarse cubes avoiding block support). Exact identities used:
`beta(ms)=lamB E[1/lam0]`, `delta^2=(lamB/a) Var(1/lam0)`, `ell=(a/lamB) Var(lam0)`, `eps_D=1-E[lam0]/lamB`, `alpha=1` (since `a*min lam0>=1` each sector; attained at any `m` by single-block sector extreme occupations with `lam0=n/L`).

Results in `logs/certify_product_sectors.log` and `tables/FIRST_CHAOS_FAILURES.md` (all values exact Fractions; full table includes all m):
- `L=4`: `m=1 (1,0,0,0)`; `m=2 (15/14,1/100,1/16,1/48)`; `m=3 (29/28,29/3675,1/32,7/384)`; `m=4 (29/28,1/160,1/32,1/64)`; ... `m=8 (29/28,5387/1505280,1/32,4223/393216)`; cumulative `(15/14,1/100,1/16,1/48)`.
- `L=8`: `m=1 (1,0,0,0)`; `m=2 (29/28,1/100,1/32,1/48)`; `m=3 (23/22,29/3675,1/24,7/384)`; `m=4 (299/280,1/160,1/16,1/48)`; cumulative `(299/280,1/100,1/16,1/48)`.
- `L=12`: `m=1` zero; `m=2` same as `L=8`; `m=3` same as `L=8`; cumulative `(23/22,1/100,1/24,1/48)` through `m=3`.
- Boolean all-chaos formulas verified by exhaustive binary enumeration/checks: `||S||=floor(L/(n+1))+1/4*1[L mod(n+1)=n]` (`1, 9/4, 4` for `L=4,8,12`), `eps_X=1/(2n+1)=1/5`.

**Exact rational PSD certificate for `beta`.** In a fiber, `G*T0=diag(g_alpha lam0_alpha)`, `G*T_B=lamB * w_alpha w_gamma /G` with `w_alpha=g_alpha E_alpha`; `beta G T0-G T_B >=0` certified by exact symmetric fraction-free/1x1-pivot PSD, and `v_alpha=E_alpha/lam0_alpha` satisfies `(beta G T0-G T_B)v=0`. Verified `PSD=True, kernel_witness=True` for `(L=4,m=2,(0,1,0,1),beta=15/14)` and `(L=8,m=4,(0,1,0,1,0,1,0,1),beta=299/280)`; JSON lists winning-sector certificates for `L=4,8`, `m<=4`. `alpha` upper PSD follows from `a*lam0>=1` plus rank-one PSD; `delta^2,ell` are exact rank-one variance identities; `eps_D` exact scalar expectation.

---

## 3. First-chaos failure tables

Full exact tables: `tables/FIRST_CHAOS_FAILURES.md` (`src/make_first_chaos_tables.py`). Key verdicts:

| Model | alpha | beta | delta^2 | eps_D | ell | BL \|S\| | epsX |
|---|---|---|---|---|---|---|---|
| Product L=4, exact m<=8 | ok (1=1) | FAIL 1<15/14 | FAIL 0<1/100 | FAIL 0<1/16 | FAIL 0<1/48 | ok (1=1) | ok (1/5) |
| Product L=8, exact m<=4 | ok (1=1) | FAIL 1<299/280 | FAIL 0<1/100 | FAIL 0<1/16 | FAIL 0<1/48 | FAIL 1<9/4 | ok (1/5) |
| Product L=12, exact m<=3 | ok (1=1) | FAIL 1<23/22 | FAIL 0<1/100 | FAIL 0<1/24 | FAIL 0<1/48 | FAIL 1<4 | ok (1/5) |
| Massive L=4 m^2=1 (exact; report + our PSD recheck) | FAIL `110/117=0.940171 < 0.96186` | ok (peak m=1) | FAIL `0.002914 < 0.019745` (report) | ok (peak m=1) | FAIL `0.002914 < 0.027945` (report) | ok | ok |
| Massive L=8 m^2=1 legal window (m=1 exact report; m=2 NUMERICAL report) | m2 NUM FAIL `0.9402<0.96148` | NUM ok (peak m1) | NUM FAIL `0.00291<0.01985` | NUM ok | NUM FAIL `0.00292<0.02863` | m1 exact `1.8294`; m2 NUM FAIL `1.8294<3.33544` | NUM ok |
| Massive L=4 m^2 in {0.01,0.1,1,10,100}, m<=4 (report/117 NUMERICAL) | FAIL all | FAIL m^2<=0.1 and 10,100 | FAIL all | FAIL m^2<=0.1 and 10,100 | FAIL all | ok (NUMERICAL) | ok (NUMERICAL) |

"ok" means first chaos attains the observed/exact maximum; "FAIL" means a higher chaos is strictly larger (first-chaos truncation is not an upper bound). For product `alpha=1` and `eps_X=1/5` are exact all-chaos suprema; `||S||` all-chaos supremum is exact. For massive `L=4`, our independent exact PSD brackets contain report's rational anchors; strict `alpha_2>alpha_1` is confirmed by our own lower `0.961837` vs `110/117`. `delta^2,ell` massive `L=4` values here are report exact certified intervals (not re-run in our script).

---

## 4. Massive Gaussian exact PSD certificates (report)

Method (`src/certify_massive_L.py`): use the exact matrix identity for degree-2 Wick monomials
`<X_i X_j, Sym^2(Q) X_k X_l>_C = (C Q)_{i k}(C Q)_{j l} + (C Q)_{j k}(C Q)_{i l}`
to build the 136x136 (or 16x16 at m=1) G-metric forms `G*T, G*T_A, G*T_B, G*S_full, G*A_full` directly from the 16x16 site-space projections; restrict to the coarse subspace with sparse embedding; for each pencil `(A,B)` obtain (i) an exact rational lower bound `v^T A v/v^T B v` from an integer-scaled float top vector and (ii) an exact rational upper `c` certified by `cB-A >= 0` using fraction-free symmetric Bareiss elimination (integer-scaled). **Fraction-free PSD validated against exact Fraction 1x1-pivot PSD on 20 random 6x6 rational matrices (all agree).**

- **L=4, m^2=1, m=1** (`logs/certify_massive_L4_selfcheck.log`, JSON): `alpha0 in [1.880341880289,1.880352]` => `alpha in [0.940170940145,0.940176]`; `beta in [880/741=1.187584345479,1.187595]`; `BL in [23547/13585=1.733308796467,1.733319]`; `epsX in [0.289285754735,0.289496]`; `eps_D in [139/880=0.157954545455,0.157965]` (all exact fractions in JSON). `T_c` coarse `eps_D` via shift `2B_c - T_c` giving `eps_D = lambda_max(2B_c-T_c,B_c)-1`.
- **L=4, m^2=1, m=2** (`dim 36`, coarse `10`): `alpha in [0.961837,0.961893]`, `beta in [1.162026332135,1.162037]`, `BL in [1.423210304275,1.423221]`, `epsX in [0.206657851659,0.206668]`, `eps_D in [0.133559814703,0.13367]`; contain report's rational intervals. Strict `alpha_2>alpha_1` etc.
- **L=8, m^2=1, legal window, m=1** (`dim 16`, coarse `8`; `logs/certify_massive_L8.log`, JSON): `alpha0 in [256476808939945/68199727763952=3.760672034171, 3760783/1000000=3.760783]` => `alpha in [0.940168008543,0.94019575]`; `beta in [8714111493997093569/7306533825253386862=1.192646431592,1.192657]`; `BL in [30646729/16752395=1.829393886665,457351/250000=1.829404]`; `epsX in [774657972582219395333/2576247876381417043718=0.300692328438,0.300703]`; `eps_D in [0.161527869162,0.161538]`. All contain report's float values; `PSD_upper=True` all five.
- **L=8, m=2** (dim 136): exact rational PSD not completed (host load ~200; direct form build/PSD ~hours). report float values remain `NUMERICAL`: `||S||_2=3.3354407043`, `epsX_2=0.2905482035`, `alpha_2=0.9614802262`, `beta_2=1.1906751199`, `delta^2_2=0.0198525`, `epsD_2=0.1571641990`, `ell_2=0.0286300`; two-route residual `4.6e-15`. `OPEN` exact certificate; our `L=8` m=1 exact `BL` bracket plus report numerics give numerical first-chaos failure for legal-window BL only.

---

## 5. Files, reproduction, blockers

All under `the working archive`:
- `src/certify_product_sectors.py` → `logs/certify_product_sectors.log`, `logs/product_sector_certificates.json`, `tables/FIRST_CHAOS_FAILURES.md` (with `src/make_first_chaos_tables.py`). Runtime ~141s loaded.
- `src/certify_massive_L.py` → `logs/certify_massive_L4_selfcheck.log`, `logs/certificates_massive_L4_selfcheck.json`, `logs/certify_massive_L8.log`, `logs/certificates_massive_L8.json`. Options: `python3 src/certify_massive_L.py L out.json [maxm]`.
- `src/model.py`, `src/linalg.py`, `src/exact_ops.py` copied read-only from `the working archive` (internal campaign code; attribution).
- `src/product_first_chaos.py`, `src/build_test.py`, `src/dbg*.py`, `logs/product_first_chaos.log` are early/exploratory; official results are the certified JSONs above.

**Blockers / OPEN:**
- Exact L=8 massive m=2 PSD certificates (dim 136) and exact massive `delta^2,ell` intervals (need exact `T^{-1}`); code path exists but host load made completion impractical this slot.
- General-`m` proof in product model of `delta^2,ell` maxima at `m=2` (verified exact `m<=8` at L=4, `m<=4` at L=8, `m<=3` at L=12; `OPEN` general) and global `beta<=7/6`; `alpha` saturation `=1` means consumer needs `C_A^0>1`.
- Actual 4D SU(2) Wilson higher-chaos/character truncation, multi-plaquette cumulant tails, and any implication for `(H2)`/SDPI: `OPEN`; no external 4D weak-coupling input (report).
- Public submission: see §6.

## 6. Public submission status

Submitted via `the release process/submit_public.py --wave report --slot report` to the private inbox for permanent integrator `ses_d61cdc912ffefxY4f4L6SYnedJ` (dest `research/report.md`, extra `tables/FIRST_CHAOS_FAILURES.md` → `research/report.md`); no the public repository edits made. Integrator owns review/commit/push.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
