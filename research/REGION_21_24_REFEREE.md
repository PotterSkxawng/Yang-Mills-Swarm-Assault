# report - Referee Region 21-24: triage, verification, errata, and region verdict

**Slot:** report (Referee Region 21-24) · **Wave:** report · **Snapshot:** 2026-12-23 12:05 IST (living report; 12 of 36 slots still skeleton-suspect at snapshot, see §1)
**Scope:** Openings 21-24 = slots **report..219** (36 slots): O21 Higher-chaos SDPI exact blocks (184-192); O22 Seam/offset weighted Gram and boundary layers (193-201); O23 H2 without uniform BL / low-D separators (202-210); O24 Lindeberg/cumulant boundary budget (211-219).

**Deliverables here:** this report; `scan_region.py` → `tables/slot_inventory.json`, `logs/scan.log`; `checks.py` → `logs/checks.log` (**95 PASS / 0 FAIL** independent report baseline); `checks_w37.py` → `logs/checks_w37.log` (**33 PASS / 0 FAIL** landed report triage checks; also `logs/checks_w37_js.log`, `logs/bruteforce_overlap_js.log`); referee rerun of report `src/checks.py` (**ALL CHECKS PASSED**).
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`, plus `ERRATUM`/`QUOTE` for referee notes. No breakthrough claim is made; actual 4D SU(2) Wilson remains `OPEN` everywhere.

---

## 0. Bottom line

1. **No actual 4D SU(2) Wilson theorem, top-tier, or a candidate result** in any region report inspected. Every actual-Wilson target (weighted cross-seam Gram, `(BL)`, `(X_avg)`, `(H2)_diag`, `(BC)`, `(G0)`, mass gap) is labelled `OPEN`. `PROVED` results are finite exact algebra/geometry, 1D Gaussian/Ising toy theorems, 2D Z2/Ising model-class theorems, or abstract Hilbert-space lemmas; non-Gaussian RP leakage and latent-mixture obstructions are finite-`N` `NUMERICAL` or model-class `COUNTEREXAMPLE`s, not Wilson.
2. **24/36 slots substantive at 12:05 IST; 12 remain skeletons** (report, 190, 194, 202, 203, 207, 209, 214, 215, 216, 218, 219). The region has substantial exact progress in O21-O24 but no Wall-I/Wall-II closure. See §1; re-run `scan_region.py` before final integration.
3. **Major referee findings/corrections (all in §4):**
   - **Closed-link (SITE) vs v7 base-in-cube (BASE) convention split** (report/199/200/201 independently + referee derivation): the two conventions give different 16-offset counts; earlier working reports reports often label closed-link numbers "v7/report". In BASE, offset `w=0000` cuts zero paths, `|C_w|=2|w|n^3`, `|T_w|=4n^4+|w|n^3`, and only 8 offset classes cut each path (`2n^3` each). A single theorem must pin one convention.
   - **report §0.1 eqs (0.1)-(0.3) are WRONG (R12):** its `M_k=(65,92,128,176,240)` at `n'=4`, row sum `2145=96n'^3-...`, and Walsh eigenvalues are not the fixed-cube overlap matrix. Referee brute force on closed-link SITE geometry gives `N_h=(65,84,99,108,108)`, row sum `1535=64n'^3-216n'^2+248n'-97`, independently matching report/196/198/199/200/201. report has 3 inbox submissions - **hold/correct**.
   - **report counterexample to public `research/GAUSSIAN_4D_ALLCHAOS.md` §2.1 counting lemma (R14):** `16N^c(S_β)/N'(S_α)=[2(n+1)/(2n+1)]^4=2.0736` at `n=2` vs claimed `≤1+2/n=2`; eq. (2.3) undercounts single-site `N'` (`(2n)^4`, not `(2n-1)^4`). Counterexample to lemma/proof, not necessarily to the bound `C_B≤1+2/n`; public text needs repair.
   - **report errata confirmed** (E1-E4 below: report decay-to-zero prose, report typo, report polynomial, report row-sum `W(n')` vs actual `W_actual`), plus report eigenvalue normalisation erratum (R11), report stale `rank≤4` sentence (R13), and report's audit of report/176/177/178/179 formulas/normalization (R15-R18).
   - **report claims `PROVED` all-`L_x` 2D Z2 tube theorem** `ε_X=δ(m)=m^4/(1+m^4+m^8)`, `||S||=2L_xδ(m)`, `δ(1/2)=16/273`, superseding the `OPEN` all-`L_x` statements in report/208/210 (written earlier). Referee spot-check of the proof (§2.2-2.4 variance-ratio lemma and multiplicity sum) is sound; exact checks 40/0 reported. Treat as `ACCEPT (toy 2D gauge separator)` pending full independent replay; actual Wilson `OPEN`.
4. **O21 cross-slot consistency:** report/185/187/188/189/191/192 agree on product-Hermite sector reduction, `κ=1−1/[β(1−ε_D)]`, first-chaos `κ=0`, chaos-2 adjacent-pair maximum `κ=1/(8n²+16n+7)` (`K=1/8` n-units / `1/2` n'^2), single-block `1/(4n+1)^2`, chaos3 `1/85` (n=2), chaos4 `11/1131`, and non-Gaussian RP leakage (finite models / scale mixtures). All label all-chaos extremality `CONJECTURE` and Wilson `OPEN`. Quantifier caution: report's `β_max^{(2)}=1+1/(8n-2)`, `ε_D,max^{(2)}=1/(8n)` are maxima over `L=n+1..2n+2` (periodn pair `L=2n`); on legal `L≥2n+4`, report gives `β_max=(16n−3)/(16n−4)`, `ε_D,max=1/(16n)` (e.g. `L=8,n=2`: `29/28`, `1/32` vs `L=4`: `15/14`, `1/16`). Both valid under their L-domains; public text must state `L`.

---

## 1. Slot inventory at snapshot (`logs/scan.log`, 2026-12-23 12:05:20 IST)

All 36 reports exist; skeleton-suspect 12/36. Substantive: report,185,187,188,189,191,192 (O21 except 186,190); report,195,196,197,198,199,200,201 (O22 except 194); report (partial),205,206,208,210 (O23; 202,203,207,209 skeleton); report,212,213,217 (O24; 214,215,216,218,219 skeleton). Inbox entries during scan: O21 7 (184:1,185:2,188:1,191:3); O22 10 (193:1,195:1,196:1,197:3,198:1,200:1,201:2); O23 2 (208:1,210:1); O24 3 (213:2,217:1). Multiple duplicate-like entries (193/196/197/201/213/191/185) need integrator dedupe. Non-stdlib flags: report `sympy` (third-party violation); report/206 local sibling imports; report/207 `traceback` static-scan false positive; report `subprocess` stdlib; `operator` in report also stdlib.

| Opening | Slots | Substantive at 12:05 | Still skeletons |
|---|---|---:|---|
| 21 Higher-chaos SDPI | 184-192 | 184,185,187,188,189,191,192 | 186, 190 |
| 22 Seam/offset Gram | 193-201 | 193,195,196,197,198,199,200,201 | 194 (has sympy script) |
| 23 H2 without BL | 202-210 | 204(partial),205,206,208,210 | 202,203,207,209 |
| 24 Lindeberg budget | 211-219 | 211,212,213,217 | 214,215,216,218,219 |

---

## 2. Independent verification performed by referee

### 2.1 Baseline (`checks.py` → `logs/checks.log`, 95 PASS / 0 FAIL, exact Fraction)
- **O21:** product `L=4,n=2` per-chaos formulas m=1..12 (`1,1,3/4,5/8,9/16,...`, limit `1/2`, `eps_X→1/14`; E1 confirmed); `L=2,n=1` formulas; certified rational tables m=2,3,4; SU(2) `∫χ_{1/2}^{2m}=Catalan_m` (`2,5`); legacy `19/432` vs `1/64`; `n'_*=20β^{-2}`; E2 typo.
- **O22:** 16 offsets; `T=4n^4=n'^4/4`, `C=4n^3=n'^3/2`, `I=4n^3(n-1)`; `C/T=2/n'`; overlap brute n=1..4 = `(2n-1)^4-(2n-2)^4=4n'^3-18n'^2+28n'-15` (E3); `16R_w≤64n'^3`; n=1 norms `L^4/2, 8L^4`; linear constants `n'^3, C_∂=1`.
- **O23:** `q_n=Q0∞+Q1∞`, `a_n=A0∞+A1∞>0`; coarse marginal Lemma1 brute L=3,4,5; Lemma4 joint law brute L=4,n=1; rank measurability example; `(2+8/n')^4≤256`.
- **O24:** report exact product toy exhaustive **171** subset triples match spectral formulas; N=8 exact `C_B^min` table rows (p=2/3,3/4,5/8) all match; single-site `C_A^min` N=8,12,16; `(1/2)(1/24)^2·120=5/48`.

### 2.2 Landed report claims (`checks_w37.py`/JS → `logs/checks_w37_js.log`, `logs/bruteforce_overlap_js.log`)
- N_h closed-link SITE `(65,84,99,108,108)` and `(369,430,475,500,500)`, row sums `1535,7439`, `W_actual` table `47,1535,7439,20831,82367,210719,1883807` = `64n'^3-216n'^2+248n'-97`; report `81,2145,10545,29889`; **referee brute force of closed-link cut sets at n'=4,L=6 gave exactly `65,84,99,108,108` (sum 1535), settling conflict in favour of 193/196/198/199/200/201 and against report**.
- report eigenvalue erratum: true radial convolution eigenvalues `(1535,-91,-25,5,-1)`; listed `(1535,-364,-150,20,-1)=C(4,r)λ_r`; trace `1040=16·65`.
- report `K(α,β)` identity exact; `K(2,0)=60/713`, `K(1,3)=960/43493`, `K(2,2)=0`, `K(2−s,2+s)=B(s)`; finite `Ray` table rows `2.009621..0.139251` and `1.339716..0.057616` match table; referee reran `the working archive`: 12 dense Fraction Schur `Q_w` checks match, K algebra exact, `ALL report CHECKS PASSED`.
- report aspect constants: per-offset bracket `[L^4/n',4L^4/n']`, total `[16,64]Λ^4 n'^3`; `n'=4,L=8` grid `k=256, λ_w=1024, λ_tot=16384`.
- report SITE vs BASE brute force n=1,L=6: SITE fixed path `T=16,C=16,I=0`, all 16 offsets cut 1 cube, per-cube `(4,4,0)`; BASE fixed path `T=24,C=16,I=8`, exactly 8 cut offset classes `w_0=1` each `2` cubes, per-cube `|C|=2|w|`, `|T|=4+|w|`, examples `0000→(4,0,4)`, `1000→(5,2,3)`, `1100→(6,4,2)`, `1111→(8,8,0)` - all PASS.
- report counterexample arithmetic reproduced by hand: `16(n+1)^4/(2n+1)^4=(2(n+1)/(2n+1))^4`; n=2 `1296/625=2.0736>2`; n=4 `10000/6561=1.52416>1.5`; n=16 `1336336/1185921=1.12683>1.125`.

---

## 3. Triage of landed report reports (all `NOT-TIER2`, actual Wilson `OPEN`)

### 3.1 O21 Higher-chaos SDPI exact blocks (184,185,187,188,189,191,192)
- **report (B1, 89 lines, COMPLETE):** mode-resolved product-Hermite sector theorem (`PROVED`), `α=1` all chaos, chaos m=2/m=3/m=4 exact tables (`n=2,4,6`), general adjacent `(p,q)` formulas `n'^2κ→Var(r)` (`1/2,7/16,3/8`), compressed bounds sharp (`β=β0/(1−κ)` equality), non-Gaussian RP scale-mixture `κ≥675/3619` `PROVED` model-class, finite Ising testbed `NUMERICAL`. All-chaos `κ≤K/n'^2` `OPEN`; labels/scope proper. **ACCEPT.**
- **report (B2, 203 lines):** independent exact mode/fiber theorem; exact key fibers `(2,0...)`: `κ=1/(2n'+1)^2=(1/(4n+1))^2`; adjacent `(1,1)`: `κ=1/[2(n'+2)^2−1]`; truncation failures (chaos-3/2 not upper bounds for β, ε_D); non-Gaussian scale-mixture `κ=675/3619` model-class. Labels proper. **ACCEPT.**
- **report (E1, 141 lines):** exact compressed operators `κ_f=1−G²/(A0Y1)`, `L_*`; chaos-2 constants; m≤8 table at L=4,n=2 (`κ`: `0,1/71,1/85,11/1131,209/27089,247/36087,79/12367,3551/576991`); block-momentum isospectrality; non-Gaussian latent RP exact rational lower bounds. **ACCEPT.**
- **report (E2, 151 lines):** scalar-coarse identity, exact `m=2` formulas, all-chaos binary scan, latent-mixture RP finite-N `NUMERICAL`, Ising channel `NUMERICAL`. Rerived m=2 algebra matches. **ACCEPT** with L-domain caveat on `β_max^{(2)},ε_D,max^{(2)}` (R20).
- **report (E3, 182 lines):** sector dictionary with secular `α(ms)`; same m=2 κ constants; exact rational counterexample to simplified `δ²≤αβκ` without `1/(1−κ)` (`sector (0,1,0,1), L=4,n=2`: `δ²=1/392 > 4/1575`, exact `1/88200` gap; verified by hand); Ising exact rational witness; non-Gaussian RP. **ACCEPT.**
- **report (R2, 118 lines):** independent replication 62/62 exact checks; re-ran report float engine; new 4-spin Ising RP testbed; corrections `Block2`/closure; honest `OPEN` labels. **ACCEPT.**
- **report (S, 161 lines):** state map; independent chaos-2 operator reproduction; mode-resolved momentum blocks (`κ=1/71` each sector); product Bernoulli non-Gaussian nonzero defects. Minor: its line 14 writes `||S||_m=1/2+2^{-(m-1)}` (correct) while older report prose decay claim superseded; fine. **ACCEPT.**
- **O21 net:** coherent, mutually consistent exact/toy package; all `PROVED` finite/model-class, `CONJECTURE` all-chaos, actual Wilson `OPEN`. No fatal error found; minor normalization/domain notes in §4. Remaining report/190 skeleton at snapshot.

### 3.2 O22 Seam/offset weighted Gram and boundary layers (193,195,196,197,198,199,200,201)
- **report (B1, 201):** new `PROVED` full product-Gaussian all-chaos seam theorem `λ_A(S_w)≤4L^4/n'`, `||S||≤64Λ^4 n'^3`, single-direction `≤L^4/n'`, grid lower `16Λ^4 n'^3` when `n|L`, exact aspect `Θ(Λ^4 n'^3)` with `[16,64]` constants; cross-offset `N_h`/row sum matching actual geometry; exact 16 offsets; conditional Schur. Referee spot-checked proof algebra; exhaustive code pending optional replay. **ACCEPT** (closed-link SITE convention).
- **report (B3, 176):** unified `(α,β)` Gaussian family, exact `Q_w`, `K(α,β)=960(α−β)^2/den`, `Ray/n^4→4K/(2+α+β)`, phase diagram `α=β` cancellation; boundary-support `2n'^3`; report/155 reconciliation. `src/checks.py` referee rerun PASS. **ACCEPT** (write-up had shell-outage note; resolved).
- **report (E1, 201):** exact 16 offsets + `N_h`/`W_actual`; correction to report (valid; report disagrees - see R12); strict coordinate-boundary `||ΣD_x||≤κM` proof valid; strict boundary-supported `Θ(n'^4)` family iff `κ=Θ(n')` exact `λ_max=κn^3/[1+(κ−1)n^3/L^4]` (sample values verified); common-mode 652/974 check. **ACCEPT with minor erratum R11** (eigenvalues listed = `C(4,r)λ_r`; true `(1535,-91,-25,5,-1)`).
- **report (E2, 186):** **MAJOR ERRATUM R12:** eqs (0.1)-(0.3) `M_k`, row sum `96n'^3-...=2145`, Walsh eigenvalues and "rank-2 leading" are not the fixed-cube overlap matrix; referee brute force gives `N_h=(65,84,99,108,108)`, row sum 1535. Its later boundary-only checks (linear-chaos exact `D_x` range, equi family bounds, hidden-fibre `(15/272)n'^4`, L-ledger) are model-class observations; its "sharp overlap constant 96n'^3" must be corrected to `W_actual=64n'^3-216n'^2+248n'-97` per −offset / `64n'^3` full row sum. **HOLD/CORRECT** (3 inbox submissions). Also `ε_X≥(1-q)/2` vs `q→1/4` line ambiguity check.
- **report (E3, 164):** dual-convention correction; exact BASE per-cube `|C_w|=2k n^3`, `|T_w|=4n^4+k n^3`, per-path `w_μ=0: (n^4,0,n^4)`, `w_μ=1: ((n+1)n^3,2n^3,(n-1)n^3)`; exact BASE overlap `R_{w,w'}` and row sums (`Row_bic(k)`), closed-link `R_k` matching N_h and `Row_cl=64n'^3-216n'^2+248n'-97`; boundary-layer `B(x)` overlap `Θ(n'^4)`; reconciles report/157. Referee BASE n=1 brute checks agree. **ACCEPT** (high-value convention/reconciliation).
- **report (R1, 118):** declares major convention erratum (closed-link numbers mislabelled v7); confirms `W_actual`/`R_closed(s)` exact `(65,84,99,108,108)`, base row sums `0,24,44,62,79` at n=1; linear-chaos per-offset conventions; replicates report ray; `Ray_ext` shows `n'^4` is bulk-exterior-driven; report phrase correction; honest statuses. **ACCEPT.**
- **report (R2, 194):** independent replication; exact full row sum `T_full=64(n'-1)^3-24(n'-1)^2+8(n'-1)-1`, per-offset decomposition `C_s(n)=4a^3-C(s,2)a^2+C(s,3)a-C(s,4)`; explicit spurious report shift; report/162/320 notes; aspect ledger; honest. Note its "open exact ceiling" `Φ_w≤L^4/n'` is partially addressed by report (proved `≤4L^4/n'` all chaos; exact `L^4/n'` single-direction/grid; bracket remains). **ACCEPT.**
- **report (S, 101, COMPLETE):** SITE vs BASE theorem; exact SITE table `a_d` (matches N_h; `(65,84,99,108,108)`, `(369,430,475,500,500)`), row sums; product/linear boundary bounds `D(n')=W_actual`, `2κn'^3`; local Gaussian scan `NUMERICAL`; L-aspect three regimes; honest `OPEN`. **ACCEPT.**
- **O22 net:** strong exact geometry/Gaussian/condition-number/convention package. Main defect: report eqs (0.1)-(0.3); report L-quantifier wording; report eigenvalue erratum; convention mislabels in older earlier working reports text. No Wilson proof/counterexample; weighted `O(n'^3)`/`(BL)`/`(X_avg)` `OPEN`.

### 3.3 O23 H2 without uniform BL / low-D separators (204,205,206,208,210)
- **report (E1, 305):** 1D Ising all-L BL divergence consolidated + exact SOS `q_n`; boundary-rank counterexample; **new `PROVED` all-`d` product-block geometry inequality** `N_S/D_S≤1−((n'-1)/(n'+1))^d` (closes report conjecture per its claim; proof via discrete box-Brunn-Minkowski) giving full-`L²` `p=1` `(X_avg)` for arbitrary product blocks with `ε_X≤ρ_d(n')`, uniformly in L; 2D Z2 tube exact certificates `L_x=4,6,8`; 1D Ising open aspects honest. **ACCEPT (toy/product-block theorem; check proof when publicizing; supersedes report's OPEN listing for general-d product block)**.
- **report (E2, 312):** **all-`L_x` exact 2D Z2 tube theorem** `D_x=δ(I−P_T)`, `δ=m^4/(1+m^4+m^8)`, `ε_X=δ`, `||S||=2L_xδ`, `δ(1/2)=16/273`; exact checks 40/0; proof sound on spot read; independent 1D Ising/product-Gaussian/boundary-rank consolidation. Caveats: base-link convention; sub-legal `L_y=2` toy; no Wilson claim. **ACCEPT** (see R22 cross-slot).
- **report (R1, 100):** adversarial audit; confirms 1D Ising formulas/rank; identifies **ERRATUM R13 report stale sentence** ("boundary rank ≤q²=4 fixed"); 2D Ising table `NUMERICAL`; 2D Z2 tubes called numerical/toy and full-L H2 `OPEN` (written before report final; reconcile per R22); precise `(BL)` vs `(H2)` vs `(X_avg)` separation; `OPEN` labels. **ACCEPT** (reconcile Z2 status with report).
- **report (S, 159):** state map; exact checks; product Gaussian all-L (1D) vs general-d conjecture listed OPEN (superseded by report claim if valid); finite Z2 certificates `L_x=4,6`; honest. **ACCEPT as map**; note superseded items.
- **report (B3):** still skeleton/WIP (`IN PROGRESS`, TBD). Pending; final recheck if updated.
- **Other O23 (202,203,207,209):** skeleton at snapshot; recheck list.
- **O23 net:** exact low-dimensional/toy separators; report all-L Z2 theorem and report product-block theorem are the strongest new `PROVED` results; actual 4D Wilson `(BL)/(X_avg)/(H2)` `OPEN`; no overclaim found.

### 3.4 O24 Lindeberg/cumulant boundary budget (211,212,213,217)
- **report (B1, 326):** complete-coarse product-site ANOVA diagonalization, exact 1D/4D boundary localization constants (bias-independent eigenvalues), `B_d(n')`, first-variation `(BC)` in product toy; exact `w(S)` formulas; honest product-toy scope. Spot: 1D `w(S)∈{−1/(2n),0,+1/(2n)}` and 4D bound plausible; `PROVED` toy not Wilson. **ACCEPT (product-toy exact; verify sanity of model vs report/213 different complete-coarse vs block-product model)**.
- **report (B2, 79):** exact full-operator product-toy result: naive diagonal misses O(t) coarse-residual mixing when `p≠1/2` (`C` off-diagonal `b1,b3`; exact 64-dim); `p=1/2` `(C_Amin,C_Bmin)=(1,1)` PSD; exact LP counterexample to literal `κ^3` pair in rectangle relaxation (`1,κ=1.1, C_A^0=1000,C_B^0=1`); exact SU(2) cumulant series through t^7 (`σ²`, κ4/σ⁴, κ6, κ8, `D_plaq=5/48 t²+53/432 t³+...`); four budget scales; 43/0 checks claimed; honest. **ACCEPT** (no errata found; independent replay optional).
- **report (B3, 181):** general-d product-measure diagonalization (extends report to B=16); exact 4D ratios (λ1²=1/231627523606480, etc.); **COUNTEREXAMPLE R14 to public `GAUSSIAN_4D_ALLCHAOS.md` §2.1 eq (2.1)/(2.3)** verified by hand; cumulant/BC/GO audit; honest bound-not-refuted note. **ACCEPT with public erratum required (R14).**
- **report (R1, 224):** audit of report Opening20; **finds/repairs R15-R18:** report factor-4 exponent error (`+2α²/σ²`, values `278.05` vs `105.0`, slope `+2.9348β` vs `-0.7663β`); report χ² formula error (`1+χ²=1/sqrt(s(2−s))`, printed `s/sqrt(2−s)`); report/179 missing aspect factor `A_L=(L_c/n)^d` (B-form estimates; counterexample `B_n(h)=(L_c/n)^dE[h²]`); report volume-normalization scaling (`C_Amin` scaled by `m/n`, v7 values `(1+τ)/2`; headline ratio unchanged); minor threshold wording `β≈6.9387` vs `7.6055`; rStation #10 strong-coupling `β<1/9` claimed only. **ACCEPT** (high-value errata).
- **Other O24 (214,215,216,218,219):** skeleton at snapshot; recheck list.
- **O24 net:** exact product-toy/product-measure/LP/cumulant-series results and serious report/public errata; actual Wilson `(BC),(G0),(XS),(H2)` `OPEN`; no overclaim found.

---

## 4. Errata / corrections ledger for integrator

| ID | Target | Finding | Action |
|---|---|---|---|
| R1 | report §0(2),§2.3,§5 | Product `L=4` per-chaos `||S||_m=(2^{m−2}+1)/2^{m−1}→1/2`, `eps_X→1/14`, not 0; "decay to 0/summable tail" false for L=4 (true L=2); cum-max D=2/1 unaffected. | Fix public wording. |
| R2 | report line 115 | `eps_X,full` typo `0.166667` for n=3; exact `1/7=0.142857`. | Fix. |
| R3 | report eq (1.4)/public `SEAM_GRAM_BOUND.md` | `R_w` polynomial typo `4n'^3−6n'^2+4n'−1`; correct `4n'^3−18n'^2+28n'−15` (65 vs 175 at n'=4). | Fix public (report/195/196/199 already flag). |
| R4 | report §1.2/public | `W(n')=96n'^3−...` is raw `D-D` union, not fixed-cube row sum; actual closed-link SITE `W_actual=64n'^3−216n'^2+248n'−97` (1535 vs 2145 n'=4; 7439 vs 10545 n'=6). | Fix; conditional O(n'^3) survives. |
| R5 | report/156/157/160-163 + report/195/196 wording (see R19) | Closed-link numbers mislabelled "v7/report"; v7 base-in-cube has offset-dependent counts; report/199/200/201 + referee derivation. | Pin convention everywhere in public text. |
| R6 | report src | Third-party `sympy` import (report skeleton). | Require pure-stdlib replacement. |
| R7 | report | Rerun done by referee: `src/checks.py` PASS. | Resolved. |
| R8 | Inbox | Many duplicate-like submissions (report x3, 185 x2, 193 x1, 196 x1, 197 x3, 201 x2, 213 x2, etc.). | Dedupe; review latest versions. |
| R9 | report | Complete now (was partial); ACCEPT. | No hold. |
| R10 | report | All-L Z2 theorem upgraded from WIP; proof spot-checked; supersedes earlier OPEN. | Accept toy theorem; check exact replay if desired. |
| R11 | report §1.1/log | Listed Krawtchouk eigenvalues `(1535,−364,−150,20,−1)` = `C(4,r)λ_r`; true `(1535,−91,−25,5,−1)` (trace 1040=16·65). Row sum/counts unaffected. | Patch before export. |
| R12 | **report §0.1 eq (0.1)-(0.3)** | `M_k=(65,92,128,176,240)`, row sum `2145=96n'^3−...`, Walsh eigenvalues/rank-2 leading are NOT fixed-cube overlap matrix. Referee brute force + report/196/198/199/200/201 give `N_h=(65,84,99,108,108)`, row sum `1535=W_actual`. | **HOLD 3 inbox submissions; require correction/withdraw eqs; replace 96n'^3 by W_actual 64n'^3−...** |
| R13 | report Remark | Stale sentence "boundary rank ≤q²=4 per cube (Theorem 3) is fixed" contradicts earlier working reports exact rank `2^{L-|T|}` (8/4 at L=4, 32/16 at L=6). | Strike/correct public consolidation. |
| R14 | Public `research/GAUSSIAN_4D_ALLCHAOS.md` §2.1 | report counterexample to eq (2.1) counting lemma: `16N^c/N'=[2(n+1)/(2n+1)]^4=2.0736>2` at n=2; eq (2.3) undercounts single site `(2n)^4` vs `(2n−1)^4`, `n=2:256` not 81. Lemma/proof broken; `C_B≤1+2/n` itself not refuted; sector algebra/table reproduced. | Patch public lemma/proof; corrected candidate `R_max(n)` proof OPEN. |
| R15 | report eq (2.1)/code | Factor-4 exponent error (`α²/(2σ²)` vs correct `2α²/σ²`); oscillation numbers wrong (`278.05` vs `105.0` at β=100; slope `+2.9348β` vs `-0.7663β`); qualitative `ess inf r=0` survives. | Patch public/errata (report). |
| R16 | report latent-Gaussian code | `1+χ²=1/sqrt(s(2−s))`, not `s/sqrt(2−s)`; affinity/KL/threshold survive. | Patch. |
| R17 | report/179 B-form estimates | Missing aspect factor `A_L=(L_c/n)^d`; `||h||_{B0}≤||h||_{L2}` false; repairs `sqrt(A_L)`/`A_L`; bounded-aspect survivals. | Patch formulas; bounded-aspect caveat. |
| R18 | report normalizations | Product toy used volume normalization `(1/m,1/N)` vs v7 `(1/n^d,1/n'^d)`; `C_Amin` scaled by `m/n` (e.g. N=16 18/5→v7 9/10); headline `(1+τ)/2` and frontier ratio values unchanged. | Relabel normalizations. |
| R19 | Cross-report conventions | SITE(closed-link) vs BASE(v7) counts differ; report/195/196 use SITE; report wrongly mixes; report/199/200/201 pin both. | Include convention in every public statement. |
| R20 | report §0(2) | `β_max^{(2)}=1+1/(8n−2)`, `ε_D,max^{(2)}=1/(8n)` are maxima over `L=n+1..2n+2` (period-n pair L=2n); on legal `L≥2n+4`, report gives `(16n−3)/(16n−4)`, `1/(16n)` (L=8,n=2: 29/28, 1/32). | State L-domain in public text. |
| R21 | O21 cross-slot | 184/185/187/188/189/191/192 agree on all main constants; no contradiction. `n=1` adjacent denominator discrete exception (report: 65 vs formula 31). | Cite jointly with domain caveats. |
| R22 | O23 Z2 tube status | report PROVED all-L `δ=m^4/(1+m^4+m^8)`, `ε_X=δ`, `||S||=2L_xδ`, `δ(1/2)=16/273`; report/208/210 written earlier list all-L OPEN/certify L=4,6,8 (and report calls numeric/toy). | Prefer report proof; update cross-references; report also claims all-d product-block geometry theorem vs report OPEN listing - verify proof, then prefer report. |

---

## 5. Region verdict (at 12:05 snapshot)

- **O21:** `ACCEPT` exact/toy package (184,185,187,188,189,191,192); **NOT-TIER2**; all-chaos extremality `CONJECTURE`, actual Wilson `OPEN`. Pending 186,190 if they deliver.
- **O22:** `ACCEPT` for 193,195,196 (R11 minor),198,199,200,201; **HOLD/CORRECT report** (R12 major math error in eqs (0.1)-(0.3) and 3 inbox submissions); convention pinning R5/R19 required across public text. Exact model-class theorems (product-Gaussian aspect `Θ(Λ^4 n'^3)`, `(α,β)` `Θ(n'^4)` phase diagram, boundary-support `κM` dichotomy, base-vs-closed geometry) are valid; actual Wilson weighted Gram/`(BL)`/`(X_avg)` `OPEN`.
- **O23:** `ACCEPT` for 205,206,208,210 (204 pending) as exact low-dimensional/product-block theorems; report all-L Z2 tube and report product-block geometry are new `PROVED` toy results consistent with `(BL)`-fail/`(X_avg)`-hold separation; actual Wilson `(BL)/(X_avg)/(H2)` `OPEN`.
- **O24:** `ACCEPT` for 211,212,213,217 (214-216,218,219 pending) as exact product-toy/cumulant-series results + report public errata (R14-R18); actual Wilson `(BC)/(G0)/(XS)/(H2)` `OPEN`.
- **Overall:** Region 21-24 has **0 top-tier / 0 a candidate result**; no actual 4D SU(2) Wilson proof or refutation; Clay `OPEN`. Public submissions via integrator should be restricted to corrected reports; hold/reject report until R12 fixed; patch public errata R1-R5, R13-R18 before citing.

---

## 6. Pending re-check list (if remaining skeletons deliver)
1. Rescan `scan_region.py`; update §1 and check any new inbox entries from skeleton slots (186,190,194,202,203,207,209,214,215,216,218,219). At snapshot these have no inbox submissions.
2. O21 186/190: verify mode-resolved Gram/chaos/RP claims against report..192 consistency and all-chaos `CONJECTURE` labelling.
3. O22 194: ensure `sympy` dependency removed; if report delivers, check convention and overlap values vs R12/R19.
4. O23 202,203,207,209: verify any 2D Z2/tube claims vs report all-L theorem; ensure stale `rank≤q²` and earlier open Z2 statuses updated (R13/R22).
5. O24 214,215,216,218,219: verify product-toy exact ratios vs our D1-D4 checks, operator BC/G0 claims vs R17, rStation comparator labelled `CLAIMED` strong-coupling only.
6. Rerun `checks_w37.py` in shell when stable (Python file updated E3/E3b, `Nv` fixed; JS log 22/0). Optional replay of report `src/checks.py` (40/0 claimed) and report public-lemma calculations.

---

## 7. Execution notes / blockers
- Shell was intermittently unavailable (`Unable to execute command: unknown`) with server restarts at ~10:50-11:10 IST; recovered to run `scan_region.py` at 12:47 IST, report `src/checks.py` (PASS), and `checks_w37.py` in shell at 12:49 IST (**33 PASS / 0 FAIL**, `logs/checks_w37.log`).
- Public submission made: `the release process/submit_public.py --wave report --slot report --theme block --src the working archive --dest research/REGION_21_24_REFEREE.md` → first inbox entry `integration/inbox/W37__W37-370__20261223T054846821175Z__referee-region-21-24-seam-gram-higher-chaos-sdpi-h2-without-`; this updated snapshot is resubmitted (integrator should use latest, dedupe). `the public repository` untouched by this slot.
- Credits: internal report baseline (113/114/115/116/129/153/155/156/157/158/159/161/162/164/169/170/174/176/177/178/179/209/320/291/294) and report reports cited inline; external context via report (Shoal issues #8/#11 <https://shoal.club/shoal/yang-mills-mass-gap>; an external public claim October `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` Apache-2.0; Alpoge-Sussman cite-only no-licence; rStation AI preprints unrefereed/no explicit licence cite-only; KITP; Goldstein-Guevara Apache-2.0; bharathsrivats/ColinBundschu/scottnarmstrong Apache-2.0; humanise CC-BY-4.0; Francescato Hexagon CC-BY-4.0; Piazza-Shen; Misumi; Shen; Nissim; Yi Yu Zenodo 25530047 no-licence cite-only). No external result used as proof input; all external claims `CLAIMED`/context only, never 4D Wilson theorems.

---

## 8. Final snapshot update (2026-12-23 12:47 IST) - all 36/36 slots substantive (report still WIP content)

`scan_region.py` at 12:47:24 IST: reports present 36/36; skeleton-suspect 0/36 per heuristic; **but report is still a 48-line `IN PROGRESS`/TBD skeleton** (its scripts import third-party `sympy`; no inbox submission) - treat as **INCOMPLETE/HOLD** rather than a delivered final report. All other 35 slots delivered full reports. Late reports triaged (all actual Wilson `OPEN`, no top-tier/2):

- **report (B3 O21, 245 lines):** exact product-Hermite block theorem (`α=1` all chaos, exact scalar SDPI frontier `C_B*(C_A)=w_c C_A q/(C_A+q)`), chaos-2 general `d=1..4` exact tables, type I/II asymptotics `κ~d/(16n²)` and `(d+1)/(16n²)`, chaos 2+ d=1 tables, non-Gaussian RP toy. Consistent with O21 (`d=1` Type I `1/(4n+1)^2`, adjacent `1/(8(n+1)^2−1)`). **ACCEPT.**
- **report (R1 O21, 138 lines):** independent 99/0 checks, mode-resolved Gram, product-Hermite exact tables, chaos defect, RP Gaussian obstruction, report/090 errata re-confirmed. **One stale statement (R25):** says non-Gaussian RP persistent-`κ` is `OPEN`/not constructed; report/185 construct an exact non-Gaussian RP **Gaussian scale mixture** with linear-sector `κ≥675/3619` for all legal tori (`PROVED` model-class; finite-`N` latent mixtures in report/188). report audited an earlier corpus; revise to cite 184/185. **ACCEPT with R25.**
- **report (B2 O22, 274 lines):** independent SITE enumeration, `R_w` E3 erratum, `W(n')=96n'^3−...` explicitly treated as distinct all-offset raw union vs same-offset overlap (consistent with report/199/200/201; do not call it row sum), L-legality thresholds `L≥2n−1`, Gaussian families replication, new `s→0` critical window `lim Ray(t/√n,n)/n'^3=(4416+20t²)/12167` (`s=0:192/529`) and `Ray/n'^3~(20/12167)s²n`; product Gaussian `κ` etc. **ACCEPT subject to R6:** `src` imports third-party `sympy`; must replace with pure stdlib before export (inbox has 1 submission).
- **report (B1 O23, 224 lines):** consolidated 1D Ising all-L theorem/exact brute checks, rank counterexample (ranks `[8,4,...]`), exact 2D Z2 tube certificates Lx=4,6,8 and general-`Lx` formula (`PROVED` for certified cases / conjecture); consistent with report proof. **ACCEPT.**
- **report (B2 O23, 143 lines, delivered 12:45):** **new `PROVED` all-`L,n,β` 1D Ising normalized `(X_avg)` bound** `D_x≤R_x(I−P_T)`, `ε_X≤min(tanh²β,2/3)` uniformly in `L,n` (sharp `2/3` supremum; closes report open item); all-`L,n` rank formula `rank(D_x)=2^{L−|T|}`; all-L BL divergence; exact Z2 certificates Lx=4,6. **ACCEPT.**
- **report (B3 O23, 48 lines):** still `Status: IN PROGRESS - skeleton + verified inputs; computations running`, TBD claims, 9 scripts incl. third-party `sympy`, no inbox. **HOLD/INCOMPLETE**; if a final version lands, re-triage. (Its preliminary text repeats old `rank≤q²=4` as input without noting refutation; must correct.)
- **report (E3 O23, 225 lines):** exact rational closed form Z2 tube `ε_X=u^4/(1+u^4+u^8)`, `||S||=2Lx ε_X` certified Lx=4,6 (and Lx=8 u=1/2 kernel+interval), rational `p=1 (X_avg)` certificates 1D Ising, all-L BL re-proof, rank counterexample, `n'ε_X≤2/3` bound; general-Lx extension stated `OPEN`/conditional (superseded by report proof). **ACCEPT.**
- **report (R2 O23, 156 lines):** independent replication of 1D Ising exact 266 checks, no-bypass exact table, rank rank 8/4 etc., Z2 exact certificates Lx=4,6, Lx=8 lower bound+numeric; explicit `OPEN` Wilson; independent new certificates. **ACCEPT.**
- **report (E1 O24, 164 lines):** general-`n,N,t` product mode theorem; normalization reconciliation v7 vs average (`C_Amin,v7=n/m C_Amin,avg`); new `n=3,4` frontier tables; **R24** counterexample to report universal ratio (straddling pair regime); first-variation exact rational `n'R_{1,1}=−8` example; `5/48` Wick; `PROVED`/exact. **ACCEPT.**
- **report (E2 O24, 252 lines):** d-dimensional product-spin diagonalization `r_k=t^{2(B-k)}(1-t²)^k/(1-t^{2B})`, 4D `C_Amin(t)/C_Amin(0)=1−r_1(t)` single-site global maximizer proof (`n=1`, `m=2^4`), `κ` toy sharpness etc., boundary/global cumulant matching; honest. **ACCEPT.**
- **report (E3 O24, 194 lines):** exact SU(2) series `κ4/σ4`, `D(p||g)` coefficients, and `D(p||q4)` leading **`679/1280=0.53046875`**, **R23 correction:** report's quoted `0.5220` wrong (β=1000 double-precision cancellation); generalized site-dependent product diagonalization; honest. **ACCEPT with R23.**
- **report (R1 O24, 224):** errata R15-R18 (already §4). **ACCEPT.**
- **report (R2 O24, 150 lines):** 281/0 independent replication; 171/171 triples, 12+27 frontier entries; **R24 erratum** eq (0.2) unqualified identity fails at `(n,N,tau)=(2,12,5/13)`: exact `1836/845` vs claimed `27/13`; also fails (2,16,1/5),(3,12,3/5),(4,16,3/5); adjacent pair extremal; **R27 label correction** report `D_plaq≥c/β²` proved only abstractly via compactness (explicit `c OPEN`), scope correction sharp transfer constant `κ` for A,C,P not `κ³`, B-step gap; **ACCEPT with R24/R27.**
- **report (S O24, 240 lines):** 62/0 checks; 1D phase diagram single↔straddling pair at `τ=1−1/n`, pair↔full block at `τ=3−2√2≈0.171573`; exact counterexamples (n=2,τ=1/5,N=12: `84/125` vs `3/5`; n=3 τ=3/5: `144/175` vs `4/5`; n=4: `64/75` vs `4/5`); 4D single-site global optimality for n=2,4 `(1−q^15)/(1−q^16)`; **R26 convention note** `∑g_j²/n_{j-1}=6π²/11 vs 12π²/11` factor 2 depending `n_{j-1}` convention; normalization caveat; **ACCEPT with R24/R26.**

**Additional errata for §4 ledger (late reports):**
| ID | Target | Finding | Action |
|---|---|---|---|
| R23 | report quoted asymptotic | `0.5220` wrong; exact `679/1280=0.53046875`; β=1000 table entry double-precision cancellation (`D~5.3e-13`) (report). | Correct public/tables; β=200/100 entries consistent. |
| R24 | report eq (0.2) & "single site/full block exhaustive" & universal `C_B` stabilisation | Ratio `(1+τ)/2` holds only in single-site regime; fails at `(2,12,5/13)` (`1836/845` vs `27/13`), `(2,16,1/5)`, `(3,12,3/5)`, `(4,16,3/5)`, etc.; straddling-pair/full-block/3-site extremals; phase thresholds `τ=1−1/n`, `3−2√2`; `C_B` differs at `τ=15/17` n=3,4 between N=12,16 (report/218/219). | Add regime conditions/correct public theorem; headline single-site values unchanged. |
| R25 | report §0(3) | Claims non-Gaussian RP persistent-κ `OPEN`/not constructed; contradicted by report/185 exact Gaussian scale-mixture `κ≥675/3619` all legal tori (and report/188 finite/latent). | Update report review; cite 184/185. |
| R26 | report / report E2 | Normalized dyadic sum convention factor 2: `∑g_j²/n_{j-1}=12π²/11=10.7668411648` under `n_j=2^{j+1}` (`n_{j-1}=2^j`) vs `6π²/11=5.3834205824` under shifted convention; report v7 vs report anchor-average normalization caveat (`C_Amin` scales, `C−A−B` sign changes). | State convention in tables. |
| R27 | report claim `D_plaq≥c/β²` on [0.5,6] `PROVED` | Only existence of some `c>0` proved via continuity+strict positivity; explicit `c` OPEN (needs interval cert); `κ³` transfer only established for A,C,P? Scope fixed: sharp transfer `κ` for A,C,P, B-step gap (report). | Relabel; correct transfer statement. |
| R28 | report / report / report? scripts | report incomplete + `sympy`; report `sympy`; report/206 local sibling imports disclosed. | Hold 204; require stdlib-only scripts for 194 before export. |
| R29 | O23 Z2 / 1D Ising status | report PROVED all-L Z2 + report product-block geometry + report all-L Ising `ε_X≤min(tanh²β,2/3)` supersede earlier `OPEN` statements in report/207/208/210 (written before) for those specific theorems; report/207/209 certified finite cases agree. | Cross-update final verdicts; keep full-L interacting H2 OPEN. |

**Final region verdict (12:47 IST):** 36/36 reports present; **0 top-tier / 0 a candidate result**; actual 4D SU(2) Wilson `(BL)`, `(X_avg) p=1`, `(H2)_diag`, `(BC)`, `(G0)`, `(XS)`, `(P)`, mass gap all `OPEN`. Accept 34 slots as exact/toy/conditional mathematics with listed corrections; **HOLD/CORRECT report** (R12 major math error; 3 inbox entries); **INCOMPLETE/HOLD report** (WIP + sympy); require pure-stdlib replacement for report sympy; dedupe inbox (O21 15 entries, O22 13, O23 11, O24 14 observed at 12:47; many multi-submissions per slot). Public errata to patch before export: R1-R5, R13-R18, R23-R27, R29. Clay problem unchanged `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
