# report - Referee Region 1-4 (Opening 1-4 triage, errata, replication)

**Slot:** report (Referee Region 1-4) · **Wave:** report · **Snapshot:** 2026-12-23 (slot reports/logs written 09:49-11:15 local; live slots were still updating during this audit)
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`; `ERRATUM`/`REFEREE-CORRECTION` are ancillary audit flags. **No report in Region 1-4 proves or refutes actual 4D SU(2) Wilson Yang-Mills; all actual-Wilson targets remain `OPEN`.**

---

## 0. Region verdict at a glance

| Opening | Target | Region verdict (reduced model) | Actual 4D SU(2) Wilson | Substantive reports landed at snapshot | Missing/draft reports at snapshot |
|---|---|---|---|---|---|
| **1** | R7 toron near-threshold decision (`V_nz` chart oscillation vs K=4/K=7 allowances; rigorous Ritz K=10-20; optimize `a`; constant-mode exclusion for all `β≥0.21`; report adjudications) | **Resolved in the flat-chart constant-mode model (`PROVED` scaling + Ritz/inertia; `NUMERICAL` eigenvalues):** `H_cl(β)` fails `(B°)` for every `β≥0.21`; `V_nz` oscillation on the correct period-`π` cell is `3.374903942`, below every K=4-34 allowance; doubled-chart `10.882796` is a chart artifact. report's full six-`G`-entry K=28 basis raises the allowance to `6.0751 > √3π=5.441398`. | **`OPEN`** (compact cutoff `[0.10,0.25)`, nonperturbative `V_eff`, actual Wilson `(B°)`/`(B_tun)`/`E`) | report, report, report, report, report (all with passing checks at snapshot) | report, report, report, report (skeleton/partial) |
| **2** | Corrected holonomy extrema and anisotropic shape (exact one-loop extrema; anisotropic scaling; flux/vacuum budgets; window 9.84-12.09; Weyl cell) | **Anisotropic global-extrema theorem `PROVED` independently by report/017/020/021** (heat-kernel + Jacobi triple product): max at `d=(1/2,1/2,1/2)` for all rectangular shapes. Constants, sector budgets and Weyl-cell adjudication replicated (103/51/147/51 checks PASS). Thin-torus constant `C=Z_2(3/2)/(2π)=1.437745544888` is correct; **report item 9 erratum is itself wrong** (parity-sector omission; see E1). | **`OPEN`** (nonperturbative `V_eff`, actual flux gaps, actual Wilson) | report, report, report, report | report, report, report, report, report (skeletons/partial; see E5) |
| **3** | Fixed-box trace at crossover (`X_N(s)≤1/8192`; exact/certified 4D `1^3` slice; 2+1D Z2/3D testbeds; truncation/tail certificates) | **Target stays `OPEN`.** Only scout report report landed: exact all-`T` trace corollary `θ_T≤r_1^{T-k}θ_k`, `θ_T≤θ_k^{T/k}` and certified `T_cert(β)` table showing the `nmax=4` truncation ceiling at `β=1.5-2` (bottleneck `Δ_flux^lo=0.1343` vs numerical `0.3948`); quadrature-grid caveat (E6). No actual-Wilson certificate. | **`OPEN`** | report | report (skeletons/logs only at snapshot; various checks/code present, no report findings) |
| **4** | Principal-box asymptotic and `(CTL)_s` (fixed-coarse trace convergence, spectral equivariance, tightness/escape for `(P)`/`(FV-LIM)`) | **`(CTL)_s`/`(P)`/`(FV-LIM)`/`(RG-LIM)_s`/`E` stay `OPEN`.** report and report (plus report checks 108 PASS/0 FAIL) prove: PTE(4,3)/Thue-Morse finite-sampling barriers; sharp rank-`K` Newton tightness; escape dichotomy (infinite-atom vs finite-`k`-atom limit); all-`L≥2` sectorwise block-spin equivariance (correcting the odd-`L` restriction); abstract tightness/escape criteria and external Cohen/arhancanli audits. | **`OPEN`** | report, report; report checks/log pass but report still skeleton | report, report, report (reports skeleton/partial; logs/code present) |

**One-line verdict.** Region 1-4 reduced-model mathematics is largely replicated and consistent after corrections, with one false erratum (report→report) and one invalid counterexample claim (report→report) that must not enter the public record; actual 4D SU(2) Wilson remains `OPEN` in all four openings, and most Opening-3/4 slot reports were still skeletons at snapshot.

---

## 1. Referee checks run in this slot

`cd the working archive && python3 checks.py > checks.log` - pure stdlib, deterministic; see `checks.log`.

- **Constants:** `δ=e^{1/8192}−1=1.220777633836878e−4`, `δ−c=7.451e−9`, `log(1/δ)=9.010852311502`; `θ_free(1/4)=21.773311987327`, `θ_free^0(1/4)=2.285028122798`, `Ω_crit(1)=12.091537310562`, `Ω_crit^0(1)=9.837230643343`; free-rotor roots `x*=10.109545977619`, `β_all*=0.0247291026`, `β_0*=4β_all*=0.0989164105`; `√3π=5.441398092703`; `Ω_1l=2.06649415094156`; `V_nz` corner `=−3.374903941761`.
- **Thin-torus constant (E1):** computed `ζ(3/2)=2.612375348685`, `β_D(3/2)=0.864502653461`, `Z_2(3/2)=9.033621683101`, `C=Z_2(3/2)/(2π)=1.437745544888`; direct two-parity-sector thin-torus sum at `r=0.1,0.05` gives `Ω(r)−π²/(24r³)=1.424975` (finite `R=70` lattice cutoff; converges to `1.437746`); even-parity-only partial sum at `R=400` is `0.507196` (the report number).
- **report vs report convention (E2):** from report's own K=23 `a=1` eigenvalues at `β=1`, scaled sum `Σ_{j≥1}e^{−0.21^{−1/3}λ_j}=1.798998 δ` (`B(1)=71.6562 δ`) and `0.21^{2/3}=0.3533` - report's `1.7990` is correct under the dilation convention.
- **All-`T` trace corollary (report):** 3000 random spectra satisfy both `θ_T≤r_1^{T−k}θ_k` and `θ_T≤θ_k^{T/k}` with zero violation (max violation `0.0`).
- **PTE(4,3)/Thue-Morse (report):** exact `Fraction` check: `r_A={1,5,8,12}/13`, `r_B={2,3,10,11}/13` have equal traces `2,18/13,14/13` at `t=1,2,3` and differ at `t=4` by `720/28561`; affine Thue-Morse `m=4` agrees at `t=1..3` and differs at `t=4`.
- **Result:** `checks.log` footer: `SUMMARY: PASS=28 FAIL=0` (exit 0). The script prints no source/claim text from external targets; all inputs are constants/identities quoted in the region reports.

---

## 2. Referee corrections and errata ledger (notify integrator)

### E1 - `ERRATUM` to report item 9 (false erratum against report): thin-torus constant is `1.437745544888`, not `0.50832`
- **What report claims (verdict table item 9, §5 item 3):** report's `C=Z_2(3/2)/(2π)=1.43475` "ignores the corner parity constraint"; correct `C=0.508320...` with `m_1+m_2` even only; calls report's constant an error.
- **What is true (`PROVED`; independently checked in `checks.py` §1):** In `Ω_1l(r)=(r/π²)Σ_{(m1,m2)}Σ_{m3}[1−(−1)^{m1+m2+m3}]/(m1²+m2²+r²m3²)²`, the parity condition is `m1+m2+m3` odd. For fixed `(m1,m2)≠(0,0)`:
  - if `m1+m2` even, `m3` is odd: `Σ_{m3 odd}(a+r²m3²)^{−2} ~ π/(4r a^{3/2})`;
  - if `m1+m2` odd, `m3` is even: `Σ_{m3 even}(a+r²m3²)^{−2} ~ π/(4r a^{3/2})`.
  Both parity sectors contribute the **same** leading constant `1/(2π a^{3/2})`; summing over all `(m1,m2)≠0` gives `C=Z_2(3/2)/(2π)=1.437745544887643`.
- **Source of report's mistake:** `the working archive` loops with `if (m1+m2)%2 != 0: continue` and sums only `Tsum(a,r)−Tsum(a,2r)`; it omits the `m1+m2` odd / `m3` even sector entirely. Its stored `explore_w37021b.log` (diff `−6.4e−8` at `r=0.01`) is also not reproducible by the current script: running the current even-only code gives `Ω−lead≈+0.4994` at `r=0.05` (not `−4.4e−5`); correcting both parity sectors gives `1.424975` at `R=70`, approaching `1.4377455` as lattice cutoff grows.
- **Action:** report must withdraw/repair item 9 and the `0.50832`/`C_even` claim (including §5 item 3 and `explore_w37021b.py`/log), and credit earlier working reports/report's `Z_2(3/2)/(2π)=1.4377455449`. **Do not export report item 9 as an erratum.** report's current REPORT already gives the correct `1.43774554` (draft typo `1.4367` no longer present).

### E2 - `REFEREE-CORRECTION` to report's "COUNTEREXAMPLE to report": no counterexample; parameter-convention ambiguity
- **report §0 item 5 / §4 ledger row:** says report's sentence "at β=0.21 with K=23/a=1, B_K/δ≈1.80" is a numerical error because at `a=1` the K=23 sum is `0.6635<1`; says `1.799` occurs at optimized `a=0.3597`.
- **What is true (`NUMERICAL`/`PROVED` arithmetic; `checks.py` §2):** report §3 defines `B_K(β)=Σ_{j=1}^{K−1}e^{−β^{−1/3}λ_j(1;a_1)}` with `λ_j(1;a_1=1)` from its K=23 β=1 table; at `β=0.21`, `β^{−1/3}=1.68239` and this gives exactly `B_23(0.21)/δ=1.798998`, matching report's own optimized `a=0.3597` row (`1.799`). The scaled trial parameter is `a_β=0.21^{2/3}=0.3533`; fixed `a=1` at `β=0.21` is a different (weaker) trial space giving `0.6635`. report's table header `K (a=1)` means `a=1` at `β=1` under the scaling identity.
- **Action:** report should clarify the sentence/table header ("`a=1` at `β=1`, scaled `a_β=aβ^{2/3}`; value at `β=0.21` uses dilated trial") to avoid the misreading. report should retract/reframe its "counterexample" row: the two slots agree on all numbers under the common dilation convention.

### E3 - `REFEREE-CLARIFICATION` on the trial-space hierarchy in Opening 1 (report/005 vs report)
- report/005 build Ritz subspaces from `E1=TrG, E2=W, E3=detG` (and `detV` for the odd block): K=23 even / K=34 total, allowances `4.2719 / 4.3815` at `β=1`. report correctly states the SO(3)-invariant ring is generated by the six entries of `G` and `detV`, but its K=23/34 bases use only the smaller symmetric-in-eigenvalues (`E1,E2,E3`) subset (plus `detV`).
- report builds K=28 from **all** monomials of total degree ≤2 in the six entries of `G` (full six-`G`-entry invariant basis, including non-symmetric spatial states), giving K=10-28 certified allowances `5.6743-6.0751`, K=28 `B/δ=434.90`, `λ_1<5.010045927`, and local-chart `β_c≈0.102` (vs `0.1730` K=23 symmetric / `0.1714` K=34). The difference is the larger trial space, not a contradiction: both are valid Rayleigh-Ritz lower bounds; `K=28` is the strongest certified allowance and is the one to cite for the `V_nz` comparison (`6.0751 > √3π=5.441398 > 3.374904`). report/005 should say explicitly that their K counts are the symmetric (`E1,E2,E3`+`detV`) subspace, and that report's full-`G` K=28 supersedes the numerical allowance while their K=34 odd-sector result remains a valid stronger-than-even symmetric-subspace certificate.
- Consequence for the R7 answer: using the explicit bounded SO(3)-invariant extension of report/005/010 (oscillation `3.374904`), the added-potential bound fails `(B°)` at `β=1` with margin `>2.45` using report K=23, and by min-max with report's K=28 allowance gives `e^{6.0751−3.3749}≈14.8` margin at `β=1`. No extension with oscillation `>6.0751` is identified; the noncommuting-`V` part remains `OPEN`/`PROOF SKETCH WITH GAPS`.

### E4 - Reconciliation of Opening-1 numbers (all consistent when trial bases are distinguished)
- Shared symmetric-basis values agree across report/005/007/010/011 to printed digits: K=4 `a=1.2` `B/δ=41.6018`, allowance `3.7281`; K=7 `a=1.2` `52.8903`, `3.9682`; K=11 `64.5041`, `4.1667`; K=16 `67.4082`, `4.2108`; K=23 `71.6563`, `4.2719`. Optimized `a`: K=11 `4.1670`, K=16 `4.2111`, K=23 `4.2722`.
- K=34 total (report, adds odd `detV` block): `B/δ=79.96`, allowance `4.3815`, certified `79.633`, `4.37743`; K=23 threshold `0.173046` (report), K=34 numeric `≈0.1714` (report), report K=16 certified `β_c=0.17659`; report K=28 `β_c≈0.102`. All prove `H_cl` fails `(B°)` for all `β≥0.21` via exact dilation scaling `H_cl(β)=β^{−1/3}H_cl(1)`; thresholds differ only by trial subspace.
- `V_nz`: fundamental-cell range `[−3.374903942,0]`, oscillation `3.374904`; doubled-chart value `−10.882796` is a chart-dependent artifact (not a canonical invariant); report/005/007/010/011 agree.
- Compact-domain/quotient cutoff `[0.21,0.25)` remains `PROOF SKETCH WITH GAPS` (report/005/007/011) despite improved margins; actual Wilson `OPEN`.

### E5 - `PROOF SKETCH WITH GAPS`/open checks in incomplete Opening-2 slots (snapshot)
- report `checks.log` at snapshot: `PASS=46 FAIL=1`, failure `"extrema corroboration: 0=U(0)<=U(d)<=U(1/2,1/2,1/2); periodicity/evenness across 4 shapes"` - this is a numerical corroboration tolerance in an Ewald evaluator, not a counterexample to the proven monotonicity theorem (report Theorem 1.1 / report Theorem 2.1 / report item 3). Needs rerun/tolerance fix before public.
- report `checks.log` at snapshot: 3 FAIL lines (`heat-kernel factor monotonicity all shapes`, `scaling lambda=2.0` ×2) and a `KeyError: (0, 1, 0)` crash at line 46 of its `checks.py`; report is skeleton. No claims should be taken from report until repaired; its sector-table values nevertheless match report.
- report/018/019 had skeleton reports/no check logs at snapshot: no citable findings.
- Opening-2 substantive reports report/017/020/021 all pass their own check suites at snapshot (`103/51/147/51 PASS`). The earlier failing logs of report (`check_external.log`: 7 FAIL; `check_2d.log`: OverflowError) were later replaced/updated at snapshot to `check_external.log: SUMMARY: ALL PASS`; re-run before citing.

### E6 - report audit finding (Opening 3): quadrature-grid mismatch between report brackets and report `nmax=4` tables
- report reports (`NUMERICAL`, independent parse): report certified `θ_1` brackets contain report `nmax=4` `θ_1` values at only **5/10** matching `β`; mismatches `β=0.1,0.2,0.3,0.5,1.5` with relative offsets up to `5.9e−3` at `β=1.5` (an earlier working report uses `q5/q6` orders, report excludes quadrature error). Do not mix brackets across grids when claiming certified values; quadrature error remains `OPEN`.
- report's independent verifications: all `125` rows satisfy `θ_1=e^{X_1}−1`; all `75` `nmax≥2` rows satisfy the exact triplet law `T_min=⌈log(3/δ)/Δ_flux⌉` (0 mismatches); `T_cert(β)` equals numerical `T_min` through `β=1` (`3,3,4,5,6,7,7,10`), degrades at `β=1.5` (`20` vs `16`, `1.25×`) and `β=2` (`78` vs `26`, `3.00×`); at `β=2`, `X_26^up=0.1188 ≫ c=1.22e−4`, bottleneck `Δ_flux^lo=0.1343` vs numerical `0.3948` (not trace-tail width). All-T corollary checked independently here (`checks.py` §3).
- Opening-3 other slots: reports report were skeletons at snapshot; logs show code/work in progress (an earlier working report, an earlier working report, an earlier working report, etc.) but no final claims; report is the sole citable report. Actual 4D Wilson fixed-box trace stays `OPEN`.

### E7 - Opening 4 errata/audits to carry forward
- report/039/038 establish **all-`L≥2` sectorwise block-spin spectral equivariance** for the straight-path block map, correcting the unnecessary odd-`L` restriction in `CTL_RG`/`CTL_LIMIT`; total equivariance was already all-`L`. Exact 2D `Z_2`/`Z_3` checks confirm `L=2..6`.
- report verdict card mentions "two errata/repairs identified" but its report was still skeleton at snapshot; its checks log passes `108 PASS/0 FAIL`. The specific two errata must be read from report once its findings section is filled; do not cite them from this referee note. report (scout) independently proves the parity/finite-sample/escape results and audits Cohen/arhancanli external claims (coarse/normalized functional distinction; `2^{−13}` coincidence is a false friend).
- Opening-4 other slots report/037 reports were skeletons at snapshot (some logs/checks exist: report checks `19 PASS/0 FAIL`, report/033/034 `ALL CHECKS PASSED`, report `ALL CHECKS PASSED`; report log previously showed an AssertionError then no FAIL lines at re-read). Treat as in-progress, not final claims.

---

## 3. Region verdicts in detail

### Opening 1 - `PROVED` (reduced constant-mode model) / actual Wilson `OPEN`
- `PROVED` operator identity and finite trial-space bound: `H_cl(β)=β^{−1/3}H_cl(1)` under `V=β^{−1/3}U`; with Ritz eigenvalues `λ_j(β,a)=β^{−1/3}λ_j(1,aβ^{−2/3})`, `θ_cl(β)≥B_K(β)=Σ_{j=1}^{K−1}e^{−β^{−1/3}λ_j(1)}` is increasing in `β`. Exact rational inertia certificates at `β=0.21` (report/007/011) plus dilation monotonicity (report) prove `(B°)` fails for all `β≥0.21` in the local flat-chart model (K=34 certified `B/δ>1.8509` at `β=0.21`; K=28 report `>1.027` at `β=0.21` and at `β=0.102`).
- `V_nz` near-threshold decision: on the fundamental period-`π` Voronoi cell `V_nz=U_1l−2π|d|` has range `[−3.374903942,0]` (`max 0` at centre, `min` at corner); below K=4 `a=1.2` allowance `3.7281`, K=7 `3.9682`, and all optimized/high-K allowances (report/005/007/010/011). Explicit bounded SO(3)-invariant extensions (clipping `d_i(V)=min(|v_i|,π−|v_i|)/π`) have the same oscillation; added-potential min-max gives `θ≥e^{−Ω}B_K`, so no lift at `β=1` with margin `1.42-2.45` (symmetric bases) and `≈14.8` with report's K=28 full-`G` basis.
- `V_nz` at `β=0.21`: the crude oscillation bound is NOT uniform in `β` (report red-team: allowance `0.525<3.375` at `β=0.21`); however `H_cl` alone already fails at `β≥0.21`; with `V_nz` fixed, report numerical crossing `β_v≈0.6138` (report `0.657-0.788` depending K); rigorous at `β=1` and `β≥0.21` for `H_cl` alone.
- `ERRATUM` from report/007/010/011: report "SO(3) invariants = functions of G" should include `detV` (odd block); report free-rotor roots `0.02472895/0.09891581` solve `θ=c`, correct `0.0247291026/0.0989164105` solve `θ=δ`; corrected period-`π` Weyl cell `√3π=5.441398`, crossings `0.053345/0.213381` (not doubled-chart values); glueball ratio `3.8/0.55=6.9091` not `2.09`; threshold window `9.84-12.09` not `12.12`.
- `OPEN`: actual-Wilson `V_eff^{(s)}`, principal holonomy reduction, compact-domain cutoff `[0.21,0.25)` (`PROOF SKETCH WITH GAPS`), actual `(B°)`/`(B_tun)`/`E`, noncommuting-`V` extension; missing reports report/008/009/012.

### Opening 2 - `PROVED` anisotropic extrema and asymptotics / actual Wilson `OPEN`
- `PROVED` Theorem (report §1, report §2, report item 3, report): for every `L_1,L_2,L_3,T>0`, the continuum one-loop potential `U_T(d;L)` has global min `0` at `d∈Z³` and global max `Ω_1l(L,T)` at `d∈(1/2,1/2,1/2)+Z³`, via `K_t(d;L)=∏ k_{τ_j}(d_j)` and Jacobi triple product `∂_x ϑ_3<0` on `(0,1/2)`. §3 gives closed form `Ω_1l=(4TV/π²)Σ_{m:Σm odd}(ΣL_j²m_j²)^{-2}` and scale invariance `Ω_1l(λL;λT)=Ω_1l(L;T)`.
- Thin torus `L=(1,1,r), T=1/2, r↓0`: `Ω_1l=π²/(24r³)+Z_2(3/2)/(2π)+O(r^{-1}e^{-π/r})`, `Z_2(3/2)/(2π)=1.437745544888` (`checks.py` §1). Prolate `r→∞`: `Ω_1l=G r+π/(3r)+O(e^{-πr})`, Catalan `G=0.915965594177`. Independently confirmed report/017/020/021.
- Thresholds at `β_eff=1`: `Ω_crit(1)=12.091537310562`, `Ω_crit^0(1)=9.837230643343`; window `9.84-12.09`; `12.12` occurs at `β=1.018728`; `Ω_crit^0(β)=Ω_crit(β/4)`; one-loop crossings `β=0.0310805617` (all), `0.1243222468` (zero-flux).
- Sector budgets: `θ_w^exc=(2.285028123,2.575307114,3.589835505,4.892246258)`, `τ_w=(9.837230643,9.956821106,10.288958693,10.598503867)`; zero-flux cheapest (report Lemma 3.1; report sharpened nonvacuum `+1` and combined simultaneous budget; at `Ω_0=10.0` common gap `Δ≥13.2053`, at `Ω_0=12.0915` `Δ≥11.4205`; report values match).
- Weyl-cell adjudication upheld: periodic cell radius `√3π/2=2.720699046`, harmonic oscillation `√3π=5.441398093`; crossings `0.053345290/0.213381159`; chart `2√3π=10.882796` wrong.
- `ERRATUM` from report against report: linear `Ω_allow` scaling/`T/ℓ=0.881364` artifact (their § "Counterexamples"; not independently re-derived here - `OPEN` until report report final). report's claimed errata against report aspect scaling/shape narrative are not independently re-derived here (treat as report claims pending checks; item 9 is wrong, E1).
- `OPEN`: actual Wilson `V_eff^{(s)}`, actual flux gaps/twisted spectra, anisotropic RG matching, actual `(B°)`/`(B_tun)`/`E`; missing reports report/014/015/018/019.

### Opening 3 - `OPEN`; scout report exact results only
- `PROVED` exact algebra (report §2.1): for nonnegative transfer spectrum `r_1≥r_2≥…≥0`, `θ_T=Σ r_j^T`, `r_1=e^{−Δ}`, integers `T≥k≥1`: `θ_T≤r_1^{T−k}θ_k` and `θ_T≤θ_k^{T/k}`; sharp at rank one; independent 3000-spectrum check in `checks.py` §3.
- `PROVED-CONDITIONAL` all-`T` bracket from stored report truncated entries: `log(1+e^{−TΔ_min^hi})≤X_T≤log(1+min_{k∈{1,2,4}} min(θ_k^hi e^{−(T−k)Δ_min^lo}, (θ_k^hi)^{T/k}))`; doubles (not interval arithmetic; quadrature excluded); table `T_cert(β)` in report §2.2: equals numerical `T_min` through `β=1`, degrades at `β=1.5`/`2` (78 vs 26 at `β=2`), `X_26^up=0.1188≫c`.
- `NUMERICAL` audits: report `125` rows `θ_1=e^{X_1}−1`; `75` `nmax≥2` rows exact triplet law `T_min=⌈log(3/δ)/Δ_flux⌉`; quadrature mismatch 5/10 brackets (E6).
- `OPEN`: actual 4D SU(2) Wilson fixed-box trace `X_N(s)≤1/8192` at crossover; interval-certified truncated matrix entries; uniform `nmax→∞`/`T→∞` tail control; all other report reports still skeleton at snapshot.

### Opening 4 - `PROVED` structural theorems / `(CTL)_s`,`(P)`,`(FV-LIM)` `OPEN`
- From report/039 (both independent proofs agree; `63 PASS/0 FAIL` in report `checks.py`; report checks all PASS; report checks `108 PASS/0 FAIL`):
  - `PROVED` finite-sampling barrier via Thue-Morse: for every `M≥1`, two distinct positive rational spectra of size `2^M` with identical traces `t=1..M` and different at `M+1`; PTE(4,3) explicit 4-level example (`checks.py` §4); so `(CTL)_s` cannot be weakened to finitely many trace times without rank bound.
  - `PROVED` sharp rank-`K` Newton tightness: if a sector has `≤K` excited levels uniformly, `K` integer-time traces `t=1..K` (power sums) determine the limiting spectrum via Newton identities; sharp at `K=4` (`K−1=3` fail by PTE(4,3)).
  - `PROVED` escape dichotomy under all-`t` sector trace convergence: limit is discrete atomic with finite integer multiplicities; either infinitely many finite atoms (all ordered levels converge finitely; `(P)`-no-escape) or exactly `k<∞` atoms and every higher level `→+∞`; no non-atomic/fractional limit. Under `(CTL)_s`, `(P)` ⇔ every sector has infinitely many finite atoms; `(FV-LIM)` discreteness clause automatic but finite-atom reading allows escape. `(CTL)_s` compatible with total/partial escape and does not assert clustering.
  - `PROVED` all-`L≥2` sectorwise straight-path block-spin equivariance: aligned twist intertwining `Q_b∘C_k^{f}(Lc)=C_k^{c}∘Q_b` for every `L≥2`; `J C_k^{coarse}=C_k^{fine}J`; sector traces match; `(CTL)_s⇔(RG-LIM)_s` for all integer `L≥2` (corrects odd-`L` restriction in `CTL_RG`/`CTL_LIMIT`; exact 2D `Z_2`/`Z_3` checks `L=2..6`).
  - `PROVED` abstract `(CTL) ⇔ (U)∧(V)` tightness/vague-convergence criterion and Vitali propagation corollary (report §?); explicit low-level counterexamples (escape `E_{N,j}=j+log N`, UV blow-up, oscillating levels).
  - Exact 2D benchmarks (SU(2) tuned `E_{1/2}=2σs`, threshold `s*=2.122598951/√σ`; 2D `Z_2` analog) reproduced; not 4D.
- `ERRATUM/ADJUDICATION`: all-`L` correction to earlier working reports odd-`L` restriction (report/039); external Cohen "One phase or many?" is Lean-claimed phase-uniqueness vocabulary, not `(CTL)_s`/`(P)`/gap; arhancanli threshold `0.058` and `1/46` are a different functional/quantifier and `2^{−13}` equality is coincidental (report/039).
- `OPEN`: actual 4D SU(2) Wilson principal-tuned `(CTL)_s`, `(P)`, `(FV-LIM)`, `(RG-LIM)_s`, `(B_tun)`, `E`; no actual-Wilson counterexample; report report details/errata pending; report/037 report findings pending.

---

## 4. Submission / notification status

- Public candidate: this `REPORT.md` submitted through `the release process/submit_public.py --wave report --slot report --theme principal --src the working archive --dest research/report.md` (private inbox only; `the public repository` untouched; integrator `ses_d61cdc912ffefxY4f4L6SYnedJ` owns review/commit/push). Submission result recorded below by the integrator pipeline.
- Integrator notification: see final slot reply / any message to `ses_d61cdc912ffefxY4f4L6SYnedJ`; priority corrections are E1 (report false erratum), E2 (report invalid counterexample), E3/E4 (trial-space reconciliation), E5/E6/E7 (incomplete checks/quadrature caveat/all-L correction).
- **Blockers/OPEN:** report/008/009/012/013/014/015/018/019/022-029/031-039 reports still skeleton/finalizing at snapshot; live files may change after this snapshot. Re-read final versions before any public export; do not treat report item 9, report counterexample row, or report draft constant as final without applying E1/E2.

---

## 5. Reproducibility

```sh
cd [redacted]/yang-mills/the working archive
python3 -B checks.py > checks.log   # pure stdlib, deterministic, ~20 s (loaded host), 28 PASS / 0 FAIL
```

No shared files, other slots, or `the public repository` were modified; only `the working archive{REPORT.md,checks.py,checks.log}` and the private release inbox via `submit_public.py`.

**Credits:** internal sources report/10, report/007/009/010/011/016/018/019/032/034/035/036/038/056/058/062/064/291/294/320/344/350, report external survey, and the report slots cited above. External work follows report credit lines exactly: Shoal `shoal/yang-mills-mass-gap` issues #8/#11; an external public claim October package `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0); Alpöge-Sussman `ethanwsussman/Yang--Mills-LLM-experiment` (cite only, no licence); KITP statements 3/4; Grover arXiv:2611.07400; an external public claim Haldane; rStation (AI-generated, cite only); Goldstein-Guevara `marikgoldstein/qed3-mass-gap` and `balaban-lean` (Apache-2.0; 3D abelian Higgs); Francescato Hexagon 2612.00919v3/2612.03348v2 (CC-BY-4.0; 3D SU(2)); Piazza-Shen arXiv:2610.35286; Nissim arXiv:2510.22788; Misumi arXiv:2612.00849; Shen arXiv:2611.39042; Yi Yu Zenodo 25530047 (cite only); Cohen "One phase or many?"; arhancanli/yang-mills-mass-gap (no licence; cite only); and full lead-list credits in `the working archive`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
