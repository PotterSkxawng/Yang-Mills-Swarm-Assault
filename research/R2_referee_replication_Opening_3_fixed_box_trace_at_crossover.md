# report - R2 Referee/Replication: Opening 3 (Fixed-box trace at crossover)

**Slot:** report (R2 Referee/Replication, Opening 3; report Opening 3 = report Opening 2 "fixed-box spectral trace `X_N(s)` at the crossover") · **Date:** 2026-12-23
**Independent checks:** pure Python 3 stdlib; **150 PASS / 0 FAIL** (`21+45+28+56`). Reproduce each `python3 check_*.py > check_*.log`.
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`; `CLAIMED`/`QUOTE`/`TOY` used as in source. No fixed-slice, finite-rank, Z2 or reduced-model result is called an actual 4D SU(2) Wilson theorem.

---

## 0. Verdict card

1. **Actual 4D SU(2) Wilson fixed-box trace at the crossover (`∃` principal-box `X_N(s) ≤ c=1/8192` along tuning, `(B_tun)`/`E`/`(U1)`/`(U2)`) remains `OPEN`.** No result in report or report Opening 3 proves or refutes it; no external comparator supplies it. The finite `(1,1,1)` SU(2) slice, 4D Z2 `2×2×2`, 2+1D Z2 and 3D-spatial Z2 boxes are `TOY`/finite-matrix diagnostics.
2. **Finite-box truncation ceiling (decided, `PROVED` algebra + finite tables):** on the 4D `(1,1,1)` slice the obstruction is the fixed box (lower conditional `X(1)` is `≥303×c` for `β∈[0.05,0.5]`), not character truncation; the relative norm-tail radius is exactly `ρ_N(β)=2√r_N+r_N` with `r_N=I_{N+2}/I_1`, finite `N_min(β,ε)` at every fixed `β` (`N_min(2,1e-4)=10`) and **`ρ_N(β)→3` as `β→∞`** for every fixed `N` (not `4`: see E4), so no fixed cutoff is uniform along weak-coupling tuning. The `N_min` table of report independently reproduced (4 rows × 6 tolerances).
3. **Independent replications passed (strongest Opening-3 results):**
   - **report tail theorem/tables:** state dims `15,99,421,1359`; all 60 table rows' `η_N, δ_N, ||T||, Tr(DQ_N)` recomputed; bracket containment `0` failures; identity `δ_N/||T||_upper=2√r_N+r_N` verified. One **proof erratum** (E1: `T−PTP` need not be PSD) with the trace-power inequality surviving by Cauchy interlacing + MVT.
   - **report `1^3` slice:** 75 valid `nmax≥2` rows satisfy the triplet law `T_min=⌈log(3/δ)/Δ_flux⌉` with 0 mismatches; convexity `X_2≤2X_1`, `X_4≤2X_2` 0 violations; character-rank 1%/0.1% thresholds match (`0.4936/0.1550`, `1.2933/0.5817`, `2.3051/1.2122`, `3.5149/1.9973` for `N=1..4`).
   - **2D SU(2) torus conflict (report item #1) resolved independently:** exact formula is `Z_n=e^{-βn²}Σ_m(a_m/(m+1))^{n²}=Σ_m q_m^{n²}` (report/062/064), **not** `Σ_m a_m^{n²}` (report). New independent evidence: exact finite-group `S_3` brute force on `1×1,1×2,2×2` tori (`6²,6⁴,6⁸` configs) gives `1+(t/dim)^{n²}` (`17/16` and `2` for `2×2` at `t=1,2`, vs surrogate `2,17`), plus exact `n=3` crossing `β=2.725105597` (q), `1.127499967` (a-surrogate), p-toy bounded. Agrees with earlier working reports.
   - **earlier working reports:** `T_cert(all)=T_min` for `β≤1.0`; loosens only at `β=1.5` (`20` vs `16`) and `β=2` (`78` vs `26`); 33 brackets ordered; quadrature-grid mismatch with report at 5/10 rows confirmed.
4. **External comparators replicated only at the scalar/algebra level, never as 4D inputs:** Grover's threshold `1/[2(2^D−1)^2]` (`D=4: 1/450`); rStation #4 exact `Ψ_D` recursion with directed 64-bit dyadic arithmetic (success seeds `1/6,1/19,1/69,1/265`, failures `1/5,1/18,1/68,1/264`, gap constants `0.202558/0.041516/0.007898/0.001547`; Grover-threshold gaps `1.35897,1.57362,1.65830,1.69669` for `D=2..5`; `D=6..8 > log2`; `K_D`, `E_D≤K_Dδ²` for `D=2..6`; closed-form `δ=2^{-9} ⇒ gap ≥ log4`). All external items are `CLAIMED`/unrefereed; rStation is AI-generated with no explicit licence (cite only).
5. **Errata issued (details §4):** E1 report `B≤T` proof sentence; E2 report Jensen cos-average `1/2→1/4`; E3 report norm-sharpness refuted (confirmed); E4 report `ρ_N→4` should be `3`; E5 **report corrected upper intervals omit `−t log(1−δ_N/L_B)`** (not valid upper bounds; report formula/values correct); E6 report 2D formula; E7 report `0.1%`/`never passes` scope; E8 report directional-vs-full-hypercube statement clarity; E9 grid caveat.
6. **Public submission:** filed via `the release process/submit_public.py --wave report --slot report --theme principal --src the working archive --dest research/report.md` (see §6). `the public repository` untouched.

---

## 1. Opening-3 target and finite-box truncation ceiling

`X_T(β)=log Tr R^T`, `c=1/8192`, `δ=e^c−1=1.220777633837711e-4`, `log(1/δ)=9.010852311502`, `log(3/δ)=10.109464600170`.
- **Actual target (`OPEN`):** `X_N(s)=log Tr R_{N,s}^{T_N}≤c` at principal box `L=2Ns`, `T_N=Ns`, with `a_N=1/N`, `β_N→∞`. Requires `(U1)` uniform-in-`N` profile or `(U2)` continuum `(P)+` trace bound; both `OPEN`.
- **Fixed-box no-go (`QUOTE`, earlier working reports):** every fixed lattice box with `16T⁴ε(β/2)≤3/32` has `X≥0.659>2/137>c`; free gluons `X_free=2.954107801=24200c`; toron threshold `β_eff<0.024729`. These exclude off-trajectory/shrinking boxes but do not refute the moving principal box.
- **Truncation ceiling (`PROVED` algebra + independent table check, `check_w37.py` §1):** on the `(1,1,1)` slice, `η_N=√(c_{N+1}c_0²)`, `δ_N=e^{3β}(2c_0^{3/2}η_N+η_N²)`, `||T||_upper=e^{3β}c_0³`, so
  `δ_N/||T||_upper = 2√r_N + r_N`, `r_N=c_{N+1}/c_0=I_{N+2}(β)/I_1(β)∈(0,1]`.
  Hence `ρ_N≤3` always and `ρ_N(β)→3` as `β→∞` for fixed `N` (`ρ_4(10)=?`, `2.3788` at `β=50`, `2.6704` at `β=100`; asymptotic `3−35/β`, `ρ_1(400)=?` matches `3−8/400`); **correction E4: not `4`**. For each fixed `β` a finite `N_min(β,ε)` exists; for fixed `N` no uniformity. My recomputation reproduces report's `N_min` rows: `β=0.05:(2,3,4,4,5,7)`, `0.5:(4,5,6,8,9,11)`, `1.0:(5,6,8,9,11,14)`, `2.0:(6,8,10,12,14,17)` for `ε=1e-2..1e-8`.
- **Higher-box truncation (`NUMERICAL`/`TOY`):** on the exact 4D Z2 `2×2×2` box report certifies `X(1)<c` at `t=1/630` (`β=0.0031746`) and `>c` at `t=1/625` (`β=0.0032000`), bracketing `β*_1`; leading `12β²=c ⇒ β=0.003189440` lies inside and agrees with report doubles (my consistency check; exact Collatz logs read, not re-run). Passing window is `0.0072 β_c`; at `t=4/11` (`β=0.76214`) certified `X(1)=2.182038… =17875c`, `t=1/2` `2.085314…=17082c`.

---

## 2. Independent replications (internal)

### 2.1 report tail theorem and tables (`check_w36.py` §A,D,E; `check_w37.py` §1-2)
- State dims `15,99,421,1359` recomputed from `d(n₁,n₂,n₃)=#{(j_i):0≤j_i≤n_i, |j₁−j₂|≤j₃≤j₁+j₂}`.
- All 60 rows of `tail_bounds_4d.csv`: my `η_N (float Bessel)`, `δ_N`, `Tr(DQ_N)` (sum over dims to `M=20`), `||T||_upper` lie inside report brackets (`0` containment failures; max midpoint deviation `1.26e-7` on resolved rows; deep-tail rows `N=9,10` loose by construction, safe). Example `β=0.3,N=4`: `η=3.2895e-4`, `δ=1.6460e-3`, `TrDQ=4.5183e-7`, `||T||=2.5439`, matching CSV.
- **E1 (original referee erratum):** report's sentence "Since `B≤T` in quadratic form" is false in general: `T=[[1,2],[2,4]]≥0`, `P=diag(1,0)`, `B=PTP=[[1,0],[0,0]]`, `T−B=[[0,2],[2,4]]`, `v=(2,−1)` gives `vᵀ(T−B)v=−4<0`. **The trace-power inequality survives:** compression `B=PTP` satisfies Cauchy interlacing `μ_j(B)≤λ_j(T)` for all `j` (`μ_j` padded by zeros), so `0≤Tr T^t−Tr B^t=Σ(λ_j^t−μ_j^t)≤t||T||^{t−1}Σ(λ_j−μ_j)=t||T||^{t−1}Tr(TQ)≤t||T||^{t−1}e^{3β}Tr(DQ_N)`; and `Tr(TQ)≤e^{3β}Tr(DQ)` directly. The log-bracket formula is then valid. Repair the proof sentence, not the theorem.
- **Normalization:** report's combined script sets `λ_B=1` and uses `−t log(1−δ_N)` in the upper bound. This is valid once `λ_B≥1`. Repair (report §5.1, independently confirmed): `λ_B≥⟨0|T|0⟩=c_0³∫K≥c_0³ exp(3β/4)>1`, since `c_0=2I_1(β)/β≥1` and `∫cosθ([U,V])dUdV=1/4` (**E2:** not `1/2`; `χ_fund=2cosθ`, `∫χ_fund([U,V])=1/2`). Values `c_0³e^{3β/4}=1.03919, 1.08193, 1.17938, 1.29523, 1.59722` at `β=.05,.1,.2,.3,.5`; report's displayed `e^{3β/2}` bound is invalid but its conclusion `λ_B≥1` survives.
- **E5 (original referee erratum, report):** report replaces `λ_B` by lower bound `L_B=c_0³e^{-3β}>0` but its `bounds_t` upper is `log(Z_t+τ_t/L_B^t)` **without** the needed `−t log(1−δ_N/L_B)` factor. Since `λ_max(T)≥λ_B−δ_N`, the correct upper is `log(Z_t+τ_t/L_B^t)−t log(1−δ_N/L_B)` (report has it). Missing terms: `β=0.5,N=4`: `−log(1−δ/L_B)=0.047401`; report `X1_hi=0.501395` becomes `0.548796`, exactly report's corrected upper; `β=0.3,N=4`: `0.003922`, `0.274319→0.278241=report`. report's **lower** bounds and `Δ0` formulas are valid; its printed upper endpoints are too small and must not be exported as upper bounds. report's corrected table (`[0.0389603,0.0389802]`, `[0.2704104,0.2782410]`, `[0.4560549,0.5487957]` at `β=.05,.3,.5`, `N=4`) is the valid `L_B` version; conclusion `X(1)>c` unchanged (lower endpoints `≥303c`).
- **2D thresholds & 2+1D Z2:** own `s_B=2.1225989154221`, `x_B=9.0108526119211`, `x_D=5.6113894822885` match report brackets. Own exact Fraction 32-state cycle-space `2+1D Z2` transfer at `t=4/11` gives `X(1)=1.380372536422845` (report bracket `[1.3803725364227983,1.3803725364228125]`, `1e-10` tol), `X(2)=0.962934238331`, `gap01=0.259011029248`, `gap11=0.465855455850`, sector `(0,0)` dominant; mine uses `T=C diag(κ) C` with `κ=tanh(β)^{|m|}` and exact Collatz-Wielandt, agreeing with report's alternate operator.

### 2.2 report `1^3` slice, report, report (`check_w36.py` §C-E)
- 125 rows parsed; 75 valid `nmax∈{2,3,4}` rows: `T_min=⌈log(3/δ)/Δ_flux⌉` **0 mismatches**; convexity 0 violations. (report additionally checks 121 rows including valid `nmax=1`; consistent.)
- Character thresholds `I_{N+2}/I_1`: 1% `0.4936,1.2933,2.3051,3.5149`; 0.1% `0.1550,0.5817,1.2122,1.9973` for `N=1..4` (all match quoted to rounding). **E7:** at `β=2,N=4`, `r=1.005995e-3>1e-3` (so `r≤1e-3` only `β≤1.997294`), and the certified operator-norm radius is `2√r+r=6.44%`, not `r`; report's R1 repair confirmed (`ρ_4(2)=0.064441`, `ρ_4(1)=0.012656`, `ρ_4(0.5)=2.305e-3`).
- report 33-row trace brackets: ordered; `T_cert(all)` equals numerical `T_min` through `β=1.0`; mismatches only `(1.5: 20 vs 16)` and `(2.0: 78 vs 26)`. report `θ_1` brackets contain report values only at 5/10 rows (`β=0.1,0.2,0.3,0.5,1.5` outside; `β=.5` 1.8e-4, `β=1.5` 8e-3); these are different quadrature grids (`N5/q5/q6`), not a formula contradiction (**E9**).
- report's all-`T` corollary `θ_T≤r_1^{T−k}θ_k`, `θ_T≤θ_k^{T/k}` verified by 5000 random spectra in its own log; my independent checks confirm its triplet-law/table cross-checks.

### 2.3 report sibling deliverables (landed snapshot)
- **report:** 2D formula/phase verdict correct (agrees with my independent `S_3`/series checks); exact 3D Z2 purity fraction `Q=7.038321648266e-5`, `1−Q=0.999929616784` (numerator/denominator arithmetic checked); `1−Q≫1/98`, so purity test fails on a gapped confined 3D box (`PROVED` finite rational, `TOY` 3D Z2). Its `Ψ_D` recursion log matches my independent values to 8 digits. Its `L_B`-corrected 4D brackets include the missing `−t log(1−δ/L_B)` term and are valid conditional on report floats; curvature/grid caveat remains.
- **report:** certified 4D Z2 `2×2×2` intervals, threshold bracket, 2D resolution and report audit read and consistency-checked (`check_w37.py` §4); exact Collatz computation not re-run. E2 and E3 are its two errors (E3 independently confirmed: report's rank-one `u=(1,η)/√(1+η²)` gives ratio `0.04738, 0.004975, 0.0005` at `η=.1,.01,.001` → `0`, not `1`; max PSD two-state ratio `0.2503, 0.2500` → `1/4` asymptotically; trace sharpness `K=P_Q` exact equality survives). `2D` formula verdict and report quadrature audit survive (`R5` notational prefactor note: raw `Z_1=(e^β−I_0)/β`; `e^{-βn²}` prefactor cancels in `D_n`/normalized traces).
- **report:** N_min table verified; E4 and E5 are its two errors. Its 2+1D Z2 extended values (`2×4,3×3,4×4`) and 3+1D Z2 rational boxes are plausible/consistent (`4×4` sector-0 conditional); I did not re-run the 131072-state FWHT. Its lower bounds and truncation-ceiling qualitative decision survive.
- **report:** trace-purity-defect bridge Lemma 1 (`X≤b≤2X`) and Lemma 2(a) (`1−Q≤ε⇒X≤−log(1−ε)`) verified on 5000 random finite spectra; constants `log(450/449)=0.002224695`, `log(69/68)=0.0145987994`, ratio to `2/137` `6.562` and `+2.593e-7`, `1−e^{-2c}=2.4411082510e-4`, `(1/450)/(1−e^{-2c})=9.102`, `(1/512)/(2c)=8.000`, `0.058/(2c)=237.57`, Smith slot `1.672%`, all-four-tori `25.085%`/slack `3.9864` all match. **E8 statement-fidelity caution:** Lemma 1 is for directional purity `Q(t)=Z(2t)/Z(t)^2`; full-hypercube Grover/George ratios use exponent `2^D=16` and mix spatial doubling, so `X≤c⇒1−Q_directional≤1−e^{-2c}` passes external thresholds in `1−Q`-value (`9.10×` vs `1/450`), but `X≤c⇒Q_full passes` needs additional directional-purity control (in the same-transfer ansatz `Δ_full=8X−X₂∈[7X,8X]`, so `X≤c⇒Δ_full≤8c=1/1024`, not `2c`). report's "automatically passes every external purity threshold" should be read for directional purities/`D` threshold values only.
- **report and report:** reports were skeletons at my final snapshot (report had artifacts only); not audited, no verdict card credit.

---

## 3. External comparator replication and fidelity

All external statements remain `CLAIMED` and unrefereed; hypothèses not transplanted to 4D. Raw text used read-only from `the working archive` (untrusted data).

| Source | What I independently verified (`check_external.py`) | Fidelity / scope |
|---|---|---|
| **Grover arXiv:2611.07400** (unrefereed; an external public claim Haldane lineage) | threshold `1/[2(2^D−1)^2]`: `1/18,1/98,1/450,1/1922,1/7938` for `D=2..6`; `D=4` = `1/450`; `Q(L,β)=Z(2L,2L,2L,2β)/Z(L,L,L,β)^{16}`, gap `log2/β₀` | Requires Hermitian spatial transfer matrices in each direction and hypercubes; not 4D Wilson weak-coupling seed; threshold is on full-hypercube purity, not directional `b_i` |
| **rStation #4** (AI-generated, no explicit licence, cite only; `rstation_p4.txt`) | `Ψ_D` exact directed 64-bit dyadic implementation: success seeds `1/6,1/19,1/69,1/265` (`D=2..5`) with gap constants `0.202558,0.041516,0.007898,0.001547` (paper `0.2025,0.0415,0.00789,0.00154`); failure seeds `1/5,1/18,1/68,1/264` leave domain in `3,6,8,11` steps under upward rounding; Grover seeds `D=2..5` give gaps `1.35897,1.57362,1.65830,1.69669` (paper `1.358,1.573,1.658,1.696`), `D=6,7,8` succeed with `>log2`; `K_D=2^{D−1}(2^D−1)`, `δ*_D=2^{-2D-1}`, exact `E_D(δ*)≤K_Dδ*²` and `K_Dδ*<1/4` for `D=2..6`; closed-form `δ=2^{-9}: log(1/(120δ))=1.450833≥log4` | Scalar recursion replicated; analytic Theorem A/gauge application and converse not independently formalized; `Ψ_D` exact threshold `1/69` vs failure `1/68` verified. No 4D weak-coupling seed. `1/69` slightly weaker than `2/137` by `+1.78e-5` rel in `−logQ`; `1/450` stronger by `6.56×` |
| **George Zenodo 23227070** (CC-BY-4.0) | `D=16logZ(n^4)−logZ((2n)^4)≤1/4096 ⇒ gap ≥log2/n`; threshold `1/4096=2.44140625e-4` vs `1−e^{-1/4096}=2.4411082510e-4`; `1/4096 > 2/2055` (Smith per-torus) | Full-hypercube purity defect; no weak-coupling seed; not actually `=2c` max-directional purity (E8); cite only as comparator |
| **da Silva Jr Zenodo 25508176** (MIT) | `D_ret(L)=2logZ(L×(2L)³)−logZ((2L)^4)=b(L)` temporal purity defect on spatial `(2L)³`; `0.058/(2c)=237.57`; `X≤c⇒b≤2c` if directional `X` at same torus | Seed `L≥256` even, `≤0.058`, open on trajectory; Lean build claims not replayed; 4D conditional only |
| **Smith `E` / FVC budget** (Zenodo 24094979 context) | per-torus `b=2/2055=9.73236e-4`; orientation `(1/450)/b=2.283`, `(1/69)/b=14.891`; Smith `D=2/137=0.01459854`; all-four-tori `X_i≤c` gives `30c=0.003662=25.085%` of `D*`, slack `3.986` | Different objects (total purity vs per-torus `b_i`); ratios calibrate only |
| **Francescato 3D SU(2)** (Hexagon `2612.00919v3`, `2612.03348v2`, CC-BY-4.0, unrefereed) | thresholds `0.069→0.13`, directional seed; 3D not 4D | Not replayed; adjacent/claimed; 3D testbed cannot substitute 4D input |

**Internal `c=1/8192` vs external thresholds (directional bridge, `PROVED`):** with `b(t)=2X(t)−X(2t)=−log Q(t)`, `X≤b≤2X`; `X≤c ⇒ b≤2c=1/4096=2.44140625e-4`, `1−Q≤1−e^{-2c}=2.4411082510e-4`, which is below `1/450` (`9.102×`), `1/512` (`8.000×`), `1/69` (`59.37×`), and above `1/4096`? `2c=1/4096` exactly equals George's threshold value, but George's `D` is full-hypercube (exponent 16) so the only clean statement is directional; in the single-transfer full-hypercube ansatz `7X≤Δ≤8X`, so `X≤c` gives `Δ≤8c=1/1024`, weaker than `1/4096` (see `check_external.py` §D). Conclusion: purity bootstrap thresholds do not replace fixed-box trace control; no external result closes Opening 3.

---

## 4. Errata ledger (actionable)

| ID | Severity | Source | Finding | Required action |
|---|---|---|---|---|
| E1 | Medium (proof sentence only) | report Thm 1.2 proof | "`B≤T` in quadratic form" false; explicit counterexample `T=[[1,2],[2,4]]`, `P=diag(1,0)`, `v=(2,−1)` gives `−4`. Trace-power inequality itself survives via Cauchy interlacing + MVT + `Tr(TQ)≤e^{3β}Tr(DQ)`. | Replace proof sentence; keep theorem/numbers. |
| E2 | Medium (proof), conclusion survives | report §4.2 (also report R3) | `∫cosθ([U,V])dUdV=1/4`, not `1/2`; ⟨0\|T\|0⟩=c₀³∫K, so `λ_B≥c₀³e^{3β/4}>1` (valid), report's `e^{3β/2}` lower bound invalid. | Use report repair; keep `λ_B≥1` and report conditional validity. |
| E3 | Medium (refutation confirmed) | report §4.3 / report R4 | Rank-one `u=(1,η)/√(1+η²)` example has `||T−PTP||/δ_N→0` (`0.04738,0.004975,0.0005`), not `→1`; two-state PSD max ratio ≈`1/4` (`0.250297,0.250003`); trace sharpness `K=P_Q` exact remains. | Withdraw "norm-sharpness no-go" as written; keep trace sharpness; norm-coefficient optimum `OPEN`. |
| E4 | Low (constant/limit), conclusion survives | report §0/§1, §5 | `ρ_N=2√r_N+r_N`, `r_N=I_{N+2}/I_1≤1`, so `ρ_N≤3` and `ρ_N→3` (not `4`) as `β→∞`; "any ε<4" → "any ε<3". | Fix text; `N_min` table unchanged. |
| E5 | **High (invalid upper bounds)** | report `src/combined_corrected.py`, `tables/combined_4d_corrected.csv`, §0.3/§2 | Upper `log(Z_t+τ_t/L_B^t)` omits `−t log(1−δ_N/L_B)` (`0.047401` at `β=.5,N=4`; `0.003922` at `β=.3,N=4`). report includes term; adding it reproduces report uppers `0.548796`/`0.278241` exactly. | Replace report upper intervals with report values (or add factor); lower bounds and `>c` conclusion unchanged; hold any report export until fixed. |
| E6 | High (prior) | report 2D SU(2) torus | `Σa_m^{n²}` is a surrogate, not Wilson torus (`n=3` crossing `1.12750` vs exact `2.7251056`; `D_1(β=1)=1.8779` vs exact `0.999040` + p-toy `0.504510`; `S_3` finite-group exact confirms `d_m^{-F}`). | Use report/062/064 + report + this report; retire report 2D "exact" table. |
| E7 | Low (scope/rounding) | report §0.3/§3 | `r=I_6(2)/I_1(2)=1.005995e-3>1e-3` (`0.1%` holds only `β≤1.997294`); certified norm radius is `2√r+r=6.44%` at `β=2,N=4`; "N=1 never passes" true only for sampled `β≥0.05`/above `β*_1≈0.005524`. | Use report R1/R2 wording; do not conflate `r` with operator-norm error. |
| E8 | Low (statement clarity) | report §0.2/§2 | Lemma 1 applies to directional `Q(t)=Z(2t)/Z(t)^2`; full-hypercube Grover/George ratios have exponent 16 and spatial doubling. `X≤c` passes external thresholds in directional `1−Q` value, not automatically full-hypercube `Q_4` without extra directional control. | State "directional purity" explicitly in threshold table; no arithmetic change. |
| E9 | Low (caveat) | report vs report | 5/10 `θ_1` brackets exclude report values (different quadrature grids `N5 vs q5/q6`; max rel `5.9e-3` at `β=1.5`); both conditional on truncated entries. | Do not mix grids; quote report caveat, and quadrature error `OPEN`. |

---

## 5. OPEN items

1. Actual 4D SU(2) Wilson principal-box `X_N(s)≤1/8192` at `β_eff=O(1)`, equivalently `(B_tun)`/`(U1)`/`(U2)`/`(P)`/FVC/`E`: **`OPEN`**.
2. Interval-certified (outward-rounded rational) evaluation of 4D `(1,1,1)` truncated matrix entries at `N≤4` (earlier working reports quadrature remains floating): **`OPEN` finite-computation gap**; conditional brackets only.
3. Certified crossover `nmax=5,6` / sector-trace tail tightening beyond earlier working reports (`T_cert(2)=78` vs numerical `26`; gap `Δ_flux` bracket not trace width is bottleneck): **`OPEN`**.
4. 3D SU(2) nonabelian certified seeds (Francescato) and analytic Theorem A/gauge application of rStation #4: **`CLAIMED`/unrefereed, not replayed here**; no 4D implication.
5. Optimal PSD/compression norm tail constant (`2` coefficient in `δ_N`): **`OPEN`** (two-state `1/4` example shows report's no-go false).
6. report upper-bound correction (E5) and report E2/E3 errata to be applied by integrator before any public export; report directional wording (E8); report/027 reports incomplete at snapshot.

---

## 6. Files, reproduction, credits, submission

**Files under `the working archive`:**
- `REPORT.md` - this verdict card.
- `check_2d.py` → `check_2d.log` (**21 PASS**): `S_3` exact brute force `1×1,1×2,2×2` tori; 2D SU(2) `D_n` q/a/p comparison, roots `2.725105597` vs `1.127499967`, `D_3(32)=2.847933`.
- `check_external.py` → `check_external.log` (**45 PASS**): Grover formula; rStation `Ψ_D` directed recursion success/failure seeds, gap constants, `K_D`, `E_D`; threshold conversion table; Smith per-torus ratios.
- `check_w36.py` → `check_w36.log` (**28 PASS**): report tail quantities/brackets; 2D thresholds; exact `2+1D Z2 2×2` transfer at `t=4/11`; report 75-row triplet law/convexity/character thresholds; report `T_cert` & ordering; `T−PTP` counterexample.
- `check_w37.py` → `check_w37.log` (**56 PASS**): `ρ_N` identity/N_min table/limit 3 erratum; vacuum lower bound/E2; E3 two-state norm refutation/trace sharpness; report threshold consistency/leading `12β²`; report exact Q fraction; report bridge/constants; E5 missing-factor arithmetic.
- `rstation_p4.txt` - extracted text of rStation #4 (`the working archive`), untrusted data; scratch `scratch_*.py`.

**Reproduce:** `cd [redacted]/yang-mills/the working archive && python3 check_2d.py > check_2d.log && python3 check_external.py > check_external.log && python3 check_w36.py > check_w36.log && python3 check_w37.py > check_w37.log` (pure stdlib; `check_2d.py` ~35 s for `S_3 2×2`; others <5 s each).

**Credits:** internal report, report, report, report, report, report, report, report, report, report, report, report, report, report, report, report (all read-only; report sibling results credited as their authors'). External: Clay (Unsolved), KITP statements 3/4, Shoal `shoal/yang-mills-mass-gap` issues #8/#11, an external public claim October package `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0), Alpöge-Sussman (cite only, no licence), an external public claim Haldane preprint (openai/math), T. Grover arXiv:2611.07400, rStation #2/#4 (AI-generated, no explicit licence, cite only), George Zenodo 23227070 (CC-BY-4.0), da Silva Jr Zenodo 25508176 (MIT), Francescato Hexagon `2612.00919v3`/`2612.03348v2` (CC-BY-4.0, unrefereed), Smith Zenodo 24094979, One Cube `2610.00341v7`, v4 Preprints `202611.1282.v4`, Goldstein-Guevara `qed3-mass-gap` (Apache-2.0), `balaban-lean` (Apache-2.0), `bharathsrivats/fisher-lorentz-formalization` (Apache-2.0), `ColinBundschu/mass-gap` (Apache-2.0), `scottnarmstrong/yang-mills-informalization` (Apache-2.0), `hairer/humanise-yang-mills` (CC-BY-4.0), Yi Yu Zenodo 25530047 (cite only), Piazza-Shen arXiv:2610.35286, Shen arXiv:2611.39042, Misumi arXiv:2612.00849, Nissim arXiv:2510.22788. No unlicensed files copied; fetched content treated as data only.

**Public submission:** `python3 the release process/submit_public.py --wave report --slot report --theme principal --title "R2 referee replication: Opening 3 fixed-box trace at crossover" --summary "Independent referee replication of Opening-3 tail/trace/testbed and external purity-bootstrap comparators; OPEN target, truncation ceiling, errata E1-E9." --src the working archive --dest research/report.md --results-note "150/150 independent checks pass; 2D SU(2) torus conflict resolved by S_3 finite-group check; rStation #4 exact recursion replicated; errata E1-E9 incl. report invalid upper bounds and rho_N->3 not 4; actual 4D Wilson target remains OPEN."`

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
