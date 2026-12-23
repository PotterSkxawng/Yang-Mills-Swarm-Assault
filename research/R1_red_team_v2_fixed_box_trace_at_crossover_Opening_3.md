# report - R1 Red-Team: Opening 3 (Fixed-box trace at crossover)

**Slot:** report (R1 Red-Team, Opening 3) · **Wave:** report · **Date:** 2026-12-23
**Snapshot:** mid-wave report, updated after sibling landings. report, report, report and report landed substantive reports and are audited here (two report proof errors found; report/025/026 arithmetic checked; report also fixed a genuine `log_bounds` bug for `y<0.5`). report and report remained skeletons/early at this snapshot. No sibling result is counted as audited unless read directly.
**Labels:** `PROVED` (complete elementary/finite proof or exact arithmetic here), `PROVED-CONDITIONAL` (named open hypothesis), `NUMERICAL` (floating-point finite computation), `COUNTEREXAMPLE`, `OPEN`. All fixed-slice/finite-rank/Z2/reduced-model statements are toys or finite checks, never actual 4D SU(2) Wilson theorems.

---

## 0. Verdict card

1. **Actual 4D SU(2) Wilson fixed-box trace at the crossover remains `OPEN`.** No Opening-3 result (report, report, report, report) proves or refutes `∃` principal-box trace `X_N(s) ≤ c=1/8192` for 4D SU(2) Wilson, nor closes `(U1)/(U2)/(P)/(CTL)_s`. The finite 4D `(1,1,1)`-slice `(SU(2))` and 4D Z2 `2×2×2` data are fixed-small-box toys; the 2+1D Z2, rotor, ring and free-gluon computations are exact reduced testbeds with obstruction mechanisms, not 4D inputs.
2. **Independent reproduction: report's numerical claims survive (with repairs below).** From saved spectra I re-derived `X_T`, `T_min`, `Δ_flux`, `Δ_0` (max diff `0` in `T_min`; q6/q5 choices explained) and verified: (a) the triplet law `T_min=⌈log(3/δ)/Δ_flux⌉` has **0 mismatches on 121 valid rows** (46 `nmax=1` + 45 `nmax=2` + 13 `nmax=3` + 17 `nmax=4`), not only 75; rank-3 reproduces `T_min` on all 121; 968 rank-comparison checks 0 violations; minimum triplet slack `1.62e-3·δ`, minimum fail-at-`T_min−1` margin `1.38e-2·δ`, no near-integer boundary (`|frac|<2e-4`); (b) `nmax=4` `T_min(β)=3,3,4,5,6,7,7,8,9,10,11,12,15,16,18,21,26` for `β=0.05,0.1,0.2,0.3,0.5,0.6,0.7,0.8,0.9,1.0,1.1,1.2,1.4,1.5,1.6,1.8,2.0`; (c) quadrature shifts `q5 vs q8` at `β=1`: `X_1` −0.267%, `Δ_flux` +0.151%; `q5 vs q6` at `β=2`: `X_1` −0.569%, `Δ_flux` +0.651%; (d) all exact reduced-model numbers (character ratios, rotor thresholds, 1+1D ring thresholds, `X_free`) reproduce to `≤1e-12` with 60-70-digit Decimal.
3. **Independent 2+1D Z2 brute-force transfer matrix** (temporal-gauge link Hilbert space, orbit projection, own Jacobi eigensolver; no reuse of `z2t.c`/cycle-basis code) reproduces report's `X_1,X_2,T_min` at all tested points to printed digits: `2×2`, `β=0.2,0.5,0.8,0.9,1.0`: `T_min=4,10,46,75,118`; `2×3`, `β=0.5,0.8,0.9,1.0`: `T_min=10,124,293,639`.
4. **Repairs / refutations found (details in §4-§5):**
   - **R1 (report wording, `PROVED` arithmetic):** the `nmax=4` omitted weight at `β=2` is `r=I_6(2)/I_1(2)=1.005995e-3 > 10^{-3}`; the `10^{-3}` threshold is `β≤1.997294`. More importantly `r` is **not** the truncation error of the normalized trace: report's rigorous relative operator-norm radius is `δ_N/‖T‖=2√r+r = 6.444%` at `β=2,N=4` (see §4). "0.1% control" must not be read as a certified trace error.
   - **R2 (report scope, `COUNTEREXAMPLE` to literal "never passes"):** `N=1 (2×2,T=1)` does pass in a tiny strong-coupling window: my transfer gives `X_1=c` at `β≈0.005524` (`X_1/c=1.0000` at `β=0.005524`; `0.9913` at `0.0055`; `1.0277` at `0.0056`), matching report's `β*≈0.005524`. The report's "never passes" is valid only for its sampled `β≥0.05`/crossover range.
   - **R3 (report §4.2 Jensen bound, `PROVED` error):** `∫cosθ([U,V]) dU dV = 1/4`, not `1/2` (since `χ_fund=2cosθ` and `∫χ_fund([U,V])=1/d_fund=1/2`), and `<vac|T|vac> = c_0^3 ∫K`, not `∫K`. Their claimed lower bound `exp(3β/2)` is false (small-`β` expansion `∫K=1+(3/4)β+O(β²)` has derivative `3/4`, whereas `exp(3β/2)` has derivative `3/2`). **Repair:** `λ_max(T) ≥ c_0^3 ∫K ≥ c_0^3 exp(3β/4) > 1` (`1.0392,1.0819,1.1794,1.2952,1.5972` at `β=0.05,0.1,0.2,0.3,0.5`). Conclusion `λ_B≥1` survives.
   - **R4 (report §4.3 norm-sharpness, `PROVED` refutation in its class):** for their `D=diag(1,η²)`, `K=e^{3β}|u><u|`, `u=(1,η)/√(1+η²)`, one has `D^{1/2}u=(1,η²)/√(1+η²)`, so `‖PTQ‖=e^{3β}η²/(1+η²)` (not `e^{3β}η/(1+η²)`) and `‖T−PTP‖/δ_N→0` (`4.74e-2, 4.97e-3, 5.00e-4` at `η=.1,.01,.001`), not `→1`. In the two-state PSD class `0≤K≤e^{3β}I`, maximizing `K=[[a,c],[c,b]]` gives asymptotic ratio at most `1/4` (at `a=b=c=1/2`: `0.25030,0.25000,0.25000`), because `|c|≤1/2`. **Trace sharpness `K=e^{3β}P_Q` remains valid.** The norm-only "no improvement possible" no-go is not established; the `e^{3β}` scaling is closed under multiplying `K`, but the triangle-inequality coefficient `2` is not sharp.
   - **R5 (report §3 notational, `PROVED`):** its displayed `Z_n^{(2)}=e^{-βn²}∑(2I_{m+1}/β)^{n²}` includes a prefactor that its table/series omit (`Z_1^{(raw)}=(e^β−I_0)/β`, `Z_2^{(raw)}(β=1)=1.637747939`; `e^{-4}×1.637747939=0.0299964`). The prefactor cancels in `D_n` and normalized observables; the formula verdict (report/062/064 right, report alternative wrong) is correct and my 70-digit recomputation matches their `Z_1,Z_2` raw values to `1e-15`.
   - **R6 (stale snapshot audit):** report listed report as "`GAP`; draft checks log had 2 failures, do not cite". Final report landed with 20 checks, 0 failures, and its numbers reproduce; the snapshot entry is stale.
   - **R7 (report conditional intervals and sibling reconciliation, `PROVED` audit):** report's quadrature caveat is confirmed by `report/tables/quadrature_error.csv` (`rel_theta=4.49e-3` at `β=.5,N=4`); the `2e-11` padding is not a quadrature certificate. All report values lie inside report's brackets, every width exceeds documented `δθ` by `≥7.8×`, and all lower endpoints exceed `c` by `≥303.86×`. **Normalization adjudication:** report/025 noticed report's script replaced the unnormalised `λ_B` by 1 and supplied wider brackets using the weak bound `λ_B≥L_B=c_0^3e^{-3β}<1`; report/028's stronger Jensen bound `λ_B≥c_0^3e^{3β/4}>1` (see §5.1) validates the **original narrower report brackets** given exact truncated entries, so report/025's wider brackets are valid conservative variants, not a necessary correction. report's `interval_rat.log_bounds` `y<0.5` endpoint swap is a real code bug (verified in `report/src/interval_rat.py` lines 216-270); it does not affect the 4D combined brackets (their logs have arguments `Z_1>1`, `1±δ` near 1), and report reports the fix with all checks passing. The tail table is conservative; at `β=.05,N=9,10` outward rounding replaces tiny `η_N` by `≤c_0·10^{-11}` (up to `141×` inflation), safe but not tight.
5. **Finite-box truncation ceiling (decision).** On the 4D `(1,1,1)` slice the failure is the fixed box, not rank truncation: even the lower certified `X(1)` at `β=0.05,N=4` is `319×c` and at `β=0.5,N=4` is `4014×c`; truncation cannot bring it below `c`. But *precision* certificates at the crossover are not supplied by `N=4`: minimal `N` for relative tail radius `2√r+r` at `β=0.5,1,1.5,2` is `N=2,3,3,4` for 10%, `N=4,5,6,6` for 1%, `N=5,6,7,8` for 0.1%, and `N=6,8,9,10` for 0.01%. Basis dimensions grow `15,99,421,1359,3633,8470,17802,34497` for `N=1..8`. At `β=2,N=4`: relative radius `6.44%`; 1% needs `N=6` (dim 8470), 0.1% needs `N=8` (dim 34497). No fixed finite box or fixed rank reaches the moving-box crossover; `(U1)/(U2)` remain `OPEN`.
6. **External adaptation (`OPEN`/NO-BEARING).** report's verified survey stands: no external purity-bootstrap or certified-seed result supplies a 4D Wilson fixed-box trace bound. Purity-bootstrap thresholds (`1/450`, `1/4096`, `1/69`) are distinct from `c=1/8192` (`δ=e^c−1≈1/8191.6`) and must not be conflated; Francescato 3D SU(2) seeds are 3D, unrefereed, conditional on arithmetic/implementation hypotheses, not 4D inputs.

---

## 1. Scope, inputs, and snapshot of Opening 3

Read (read-only): `report/README.md`, `earlier working reports.md`, `NEXTGEN_SWARM_W37.md`, `the working archive`, `the working archive`, `the working archive`, `the working archive`, `research/CROSSOVER_DOSSIER.md`, `research/TRANSFER_GAP_NUM.md`, `research/GAP_SERIES.md`, `research/AREA_GAP_CROSSOVER.md`, `research/report.md` + code/tables/data headers, `research/report.md` + `src/` + `tables/`, `research/report.md`, `research/report.md`, `research/report.md`, `research/report.md`, `research/report.md`, `research/report.md`, `the working archive` + logs, and sibling skeletons report/023/025/026/027.

Sibling state at snapshot: report, report, report, report landed substantive reports (audited in §5 and §5.4); report and report remained skeleton/early text. Therefore this red-team report audits **report, report, report, report, report, report, report and the Opening-3 target**; absent sibling results are not audited.

Target object (`PROVED` finite dictionary): on a spatial torus with temporal gauge, normalised transfer matrix `R=T/λ_max(T)` and
`X_T(β)=log Tr R^T = log(1+∑_{k≥1} r_k^T)`, `c=1/8192`, `δ=e^c−1=1.220777633837711e-4`, `log(1/δ)=9.010852311502`, `log(3/δ)=10.109464600170`. `X_T≤c ⇔ ∑_{k≥1} r_k^T ≤ δ`. For the actual 4D SU(2) principal box, `X_N(s)=log Tr R_{N,s}^{T_N}` with `a_N=1/N`, spatial side `2Ns`, `T_N=Ns`; the continuum identification requires `(P)` and a uniform spectral bound (`(U1)` or `(U2)`), both `OPEN` (earlier working reports; `QUOTE` report).

---

## 2. Audit C1-C3: report 4D `1^3` slice and exact reduced models

### 2.1 Reproduced `nmax=4` summary and triplet law (`NUMERICAL` finite matrix; independent recomputation)

From `data/n4_q55105_scan_spec.csv`, `n4_q66126_b15_b20_spec.csv`, `n3_extra_spec.csv`, `n2_highbeta_spec.csv` I reloaded all eigenvalues, recomputed `X_T=log∑r_k^T`, `Δ_flux=−log(max non-vacuum-sector r)`, `T_min=min{T:X_T≤c}`. Findings (`tables/audit_w36016_recomp.csv`, `logs/audit_w36016.log`):

- `T_min` recomputation mismatches vs `tables/su2_4d_slice_spectra.csv`: **0** (all 25 recomputed blocks including q5/q6 at β=2; the only large `X_1` difference `1.285e-2` is the intended q6-at-β=2 production choice vs q5 scan, both giving `T_min=26`).
- `nmax=4` sequence `T_min(β)`: `3,3,4,5,6,7,7,8,9,10,11,12,15,16,18,21,26` (β as in §0), nondecreasing, 0 violations of `X_T` decreasing in `T` or `X_{2T}≤2X_T`.
- Triplet law: **0 mismatches on 121 valid rows** (all rows with finite positive `Δ_flux`; `46+45+13+17`), including all 46 valid `nmax=1` rows. Rank-3 `T_min` mismatches on valid rows: 0. Rank-`R≤full` comparisons: 968, violations 0. The four invalid rows are `nmax=1` at `β=3.0,3.5,4.0,5.0` where the global top moves to a nonzero-flux sector (`Δ_flux≤0`, Perron/sector break as report says).
- Robustness of the law: minimum `δ−3e^{−T_minΔ_flux}` over valid rows is `1.618e-3·δ`; minimum `3e^{−(T_min−1)Δ_flux}−δ` (`T_min>1`) is `1.385e-2·δ`; no `x=log(3/δ)/Δ_flux` within `2e-4` of an integer. So the equality is a robust finite-spectrum feature (lowest triplet dominates; next distinct flux level at `2.02-2.08 Δ_flux` for `nmax=4`, `β=.5..2`), not a knife-edge rounding coincidence; it is still `NUMERICAL`, not a theorem about the full Wilson operator.
- `nmax` ladder: at common β (`0.05,0.1,0.2,0.3,0.5,0.6,0.7,1.0,1.5,2.0`), `T_min` spread across `nmax=2,3,4` is 0 except `β=2` where `25,26,26` (spread 1). `nmax=1` equals `nmax=4` through `β=1.4`, differs by 1 at `1.5` (`17` vs `16`), by 4 at `1.8` (`25` vs `21`), by 7 at `2` (`33` vs `26`) - the report's "agrees through β=1" is conservative; the `nmax=1` invalid behavior appears at `β≥3`.
- Quadrature: at `β=1, nmax=4`, `X_1=1.13404553 (q5), 1.13658984 (q6), 1.13708095 (q8)`; `q5 vs q8` −0.2669%, `q6 vs q8` −0.0432%, `Δ_flux` +0.1512%; `T_min=10` all. At `β=2`: `X_1=2.24549286 (q5)` vs `2.25833994 (q6)`; −0.5689% in `X_1`, +0.6507% in `Δ_flux`; `T_min=26` both. Thus all `X_T,T_min` values are finite-rank floating quadrature data, not certified intervals; `rank≥5` eigenvalues are more sensitive.

### 2.2 R1 repair: omitted weight vs truncation error (`PROVED` arithmetic; exact 60-digit Decimal)

report's `r=c_{nmax+1}/c_0=I_{nmax+2}/I_1` values reproduce to `≤2e-15` relative. However:
- At `β=2`, `nmax=4`: `r=I_6(2)/I_1(2)=1.005995402946e-3`, i.e. **1.006×10^-3 > 10^-3**; `r≤10^-3` holds only for `β≤1.9972941191`. So "controlled to 0.1% omitted weight through β=2" is a rounding overstatement; the exact range is `β≤1.997294`.
- The relative operator-norm tail radius of report is not `r` but `δ_N/‖T‖=2√r+r` (exact algebra; verified to `1e-60`). At `β=2,N=4` this is **0.064441 (6.44%)**; at `β=1,N=4` `0.01266`; at `β=.5,N=4` `2.305e-3`. The linear `r` understates the certified norm error by the square root because `η_N=√(c_{N+1}c_0²)`. The observed actual `nmax=3→4` shift is much smaller (`X_1` 0.86% at β=2), but that is empirical, not the theorem's radius.

### 2.3 Exact reduced models (`PROVED` formulas; high-precision recomputation)

`logs/audit_exact.log` (60-digit Decimal, pure stdlib):
- 0+1D SU(2) rotor `X_T=log∑(n+1)²r_n^T`, `r_n=I_{n+1}/I_1`: threshold roots `β_*(T)` for `T=1,2,3,4,6,8,12,16,24,32,48,64` match `rotor_su2_thresholds.csv` to `≤1.2e-13` (`β_*(8)=1.14891394393`, `β_*(64)=9.71526566042`); `X_1(β)−1.5logβ=0.265356,0.245032,0.235286` at `β=10,20,40`; asymptotic integral prediction `log√(π/2)=0.225791`.
- 1+1D SU(2) ring `X_A=log∑r_n^A`, `A=L_xT`: all 21 `β_*(A)/A` values match `su2_1p1d_area_thresholds.csv` to `≤1.1e-12`; e.g. `A=16: 0.188343`, `A=64: 0.174044`, `A=100: 0.171378`.
- Free-gluon benchmark: direct sum over 11,512 lattice vectors `|n|≤14` gives `2.954107801468`; continuum tail majorant `3.9e-16`; agrees with quoted `2.9541078015` and is `24200×c`, independent of coupling.

---

## 3. Independent 2+1D Z2 testbed (`NUMERICAL` on exact finite matrix; own construction)

`code/audit_z2.py` builds the 2+1D Z2 gauge transfer operator directly in the temporal-gauge link Hilbert space (`2^{E}` configs, `E=2V`), `T(U,U')=√(w(U)w(U'))∏_e K(U_e⊕U'_e)` with `w(U)=exp(β∑_p(−1)^{p(U)})`, `K(0)=e^β,K(1)=e^{−β}`, projects exactly onto gauge orbits (`2^{E−V+1}` dimensions: 32 for 2×2, 128 for 2×3), and diagonalises by pure-Python Jacobi. Results (`logs/audit_z2.log`):

| box | β | `X_1` recomputed | table `X_1` | `T_min` recomputed | table `T_min` |
|---|---:|---:|---:|---:|---:|
| 2×2 | 0.2 | 0.1732219370 | 0.1732219369981 | 4 | 4 |
| 2×2 | 0.5 | 0.9929743697 | 0.9929743697054 | 10 | 10 |
| 2×2 | 0.8 | 1.3937413943 | 1.393741394316 | 46 | 46 |
| 2×2 | 0.9 | 1.4082857775 | 1.408285777472 | 75 | 75 |
| 2×2 | 1.0 | 1.4085203542 | 1.408520354207 | 118 | 118 |
| 2×3 | 0.5 | 1.1920249805 | 1.192024980453 | 10 | 10 |
| 2×3 | 0.8 | 1.6746031732 | 1.674603173228 | 124 | 124 |
| 2×3 | 0.9 | 1.6219591967 | 1.621959196711 | 293 | 293 |
| 2×3 | 1.0 | 1.5633208829 | 1.563320882854 | 639 | 639 |

(The recomputed `2×2 β=.9 X_1` is `1.4082857775`, matching the table `1.408285777472` to `1e-9`; all nine points agree to printed precision.) This independently confirms report's exact-Z2 traces and T_min values at 9 points without reusing earlier working reports code, and confirms the qualitative no-`L`-monotonicity pattern (confined `β=.5`: `T_min(3×3)=6<10=T_min(2×2)`; deconfined `β=.8,0.9` grow with area). report's independent 4×4 C power check and exact rational Collatz-Wielandt certificates (earlier working reports) cover the remaining 4×4/2×4/3×3 tables; no error found.

**R2 literal counterexample to "N=1 never passes":** using the same independent 2×2 transfer, `X_1(T=1)` crosses `c` near `β=0.005524`: `β=0.0050: 0.8193c`, `0.0055: 0.9913c`, `0.005524: 1.0000c`, `0.0056: 1.0277c`, `0.006: 1.1798c`, `0.05: 82.49c`. So `N=1 (2×2,T=1)` passes for `0<β≲0.005524` (deep strong coupling; report's number), and "never passes" is true only for `β≥β*_1` (in particular the sampled `β≥0.05` and the crossover). This does not change the report's conclusion that critical/deconfined fixed-aspect boxes fail `(B°)`.

---

## 4. Audit C4: report tail theorem, combined intervals, truncation ceiling

### 4.1 Theorem and constants (`PROVED` skeleton verified)

report's algebra is sound: `T=D^{1/2}KD^{1/2}`, `D` diagonal in link labels with `c_n=2I_{n+1}(β)/β` decreasing in `n`, `0≤K≤e^{3β}I`; `η_N=√(c_{N+1}c_0²)`, `‖D^{1/2}P‖=c_0^{3/2}`, `‖D‖≤c_0³`; `‖T−PTP‖≤δ_N=e^{3β}(2c_0^{3/2}η_N+η_N²)`; `Tr(T−PTP)≤e^{3β}Tr(DQ_N)`; `Tr T^t−Tr B^t≤t‖T‖^{t−1}e^{3β}Tr(DQ_N)`. My independent 60-digit recomputation of all 60 rows of `tail_bounds_4d.csv`: `‖T‖` upper bound matches to `1e-16`; `η_hi,δ_hi` match except rows `N=9,10` at small `β` where the exact rational outward rounding floor `1e-11` inflates a tiny `η` conservatively (worst factor `140.7×` at `β=.05,N=10`, exact `η=7.06e-14` vs table `1.0003e-11`; `η_lo=0`); all table entries are true upper bounds (0 violations beyond `1e-12` relative). Identity `δ_N/‖T‖=2√r+r` holds to `1e-60`.

### 4.2 Combined 4D `(1,1,1)` intervals (`PROVED-CONDITIONAL`; verified)

Using `report/tables/full_spectrum_summary.csv` `Z_1` and table tail radii, my Decimal recomputation reproduces `combined_4d_intervals.csv` to all printed digits: e.g. `β=.05,N=4: [0.03896168,0.03897881]`; `β=.1: [0.08075940,0.08087227]`; `β=.2: [0.17221460,0.17308511]`; `β=.3: [0.27267243,0.27596518]`; `β=.5: [0.49003448,0.51273535]`. The report `nmax=4` values `0.03897024,0.08081583,0.17264972,0.27431703,0.50131027` lie inside, with margins `8.56e-6,5.64e-5,4.35e-4,1.64e-3,1.13e-2`. Caveats: (i) the truncated matrix entries are floating quadrature outputs, so these are conditional on exact `P_NTP_N`; report's quadrature caveat is valid (`rel_theta` from `report/quadrature_error.csv`: `4.49e-3` at `β=.5,N=4`, `4.40e-4` at `β=.2`, `7.98e-6` at `β=.05`; declared width / `δθ` minimum `7.8×`; all lower endpoints `≥303.86×c`). (ii) the script's implicit `λ_B≥1` step is discharged by my repair in §5.1: `λmax(T)≥c_0^3∫K≥c_0^3 e^{3β/4}>1`.

### 4.3 Truncation ceiling table (`PROVED` arithmetic from exact identity `δ_N/‖T‖=2√r+r`; dims independent)

| N | r(β=.5) / rel | r(β=1) / rel | r(β=1.5) / rel | r(β=2) / rel | dim |
|---:|---|---|---|---|---:|
| 1 | 1.03e-2 / 0.213 | 3.92e-2 / 0.435 | 8.23e-2 / 0.656 | 1.34e-1 / 0.865 | 15 |
| 2 | 6.39e-4 / 5.12e-2 | 4.84e-3 / 0.144 | 1.50e-2 / 0.260 | 3.19e-2 / 0.389 | 99 |
| 3 | 3.19e-5 / 1.13e-2 | 4.80e-4 / 4.43e-2 | 2.21e-3 / 9.63e-2 | 6.18e-3 / 0.163 | 421 |
| 4 | 1.33e-6 / 2.30e-3 | 3.98e-5 / 1.27e-2 | 2.73e-4 / 3.33e-2 | 1.01e-3 / 6.44e-2 | 1359 |
| 5 | 4.73e-8 / 4.35e-4 | 2.83e-6 / 3.37e-3 | 2.89e-5 / 1.08e-2 | 1.41e-4 / 2.39e-2 | 3633 |
| 6 | 1.48e-9 / 7.69e-5 | 1.76e-7 / 8.40e-4 | 2.69e-6 / 3.28e-3 | 1.74e-5 / 8.36e-3 | 8470 |
| 8 | 1.03e-12 / 2.03e-6 | 4.87e-10 / 4.41e-5 | 1.66e-8 / 2.58e-4 | 1.90e-7 / 8.71e-4 | 34497 |

Minimal `N` for relative radius `≤10%,1%,0.1%,0.01%`: `β=.5: N=2,4,5,6`; `β=1: N=3,5,6,8`; `β=1.5: N=3,6,7,9`; `β=2: N=4,6,8,10`. Consequently `N=4` is adequate for 1% only up to `β≲1` (or 10% at `β=2`), not for 0.1% at crossover; a genuine certified crossover trace on the slice would need `N≈6-10` (dims `8k-hundreds of k`), before even addressing the fixed-box failure. **Decision:** finite-rank truncation is not the obstruction at the `(1,1,1)` box (X is `>300c` even at its smallest sampled β), but truncation/tail certificates at crossover cost at least an order of magnitude more basis states than report's `nmax=4`, and the actual 4D moving-box problem remains `OPEN`.

---

## 5. Audit of landed sibling report (new results and errors)

report supplies the strongest new Opening-3 deliverables: exact rational Collatz-Wielandt certificates for the 4D Z2 `2×2×2` principal box (dim `2^17`), a sign-change bracket for its threshold, a resolution of the 2D SU(2) formula conflict, and an audit of report. I read its report and logs (`logs_z2_certify.txt`, `logs_threshold.txt`).

### 5.1 Discharged `λ_B≥1` and R3 repair (`PROVED`)

report (§4.2) correctly notes report's script replaces unnormalised `λ_B` by 1 and that one needs `λ_B≥1`, but its proof contains an arithmetic error: `∫ cosθ([U,V]) dU dV = (1/2)∫χ_fund([U,V]) dU dV = (1/2)(1/d_fund)=1/4` (not `1/2`; `d_fund=2`), and `<vac|T|vac> = c_0^3∫K` (not `∫K`). Its numerical "lower bounds" `e^{3β/2}=1.0779,1.1618,1.3499,1.5683,2.1170` at `β=.05,.1,.2,.3,.5` exceed `c_0^3∫K` (small-`β` expansion `∫K=1+(3/4)β+O(β²)`, `c_0^3=1+O(β²)`; exact `∫K` derivative at 0 is `3/4`, not `3/2`). **Repair:** by Jensen on the probability measure on `SU(2)^3`,
`λ_max(T) ≥ <vac|T|vac> = c_0^3∫_{SU(2)^3} K dg ≥ c_0^3 exp(β·3·(1/4)) = c_0^3 e^{3β/4} > 1`
(`1.03919,1.08193,1.17938,1.29523,1.59722` at `β=.05,.1,.2,.3,.5`). Since the vacuum state lies in `H_N`, the same lower bound holds for `λ_B=<vac|B|vac>` with `B=P_NTP_N` (and `D=c_0³` on the vacuum). Thus report's conditional intervals are valid as stated; report's conclusion survives but its displayed lower-bound proof must be corrected.

### 5.2 R4 refutation of norm-sharpness claim (`PROVED` finite 2×2 algebra; numerical check)

report §4.3 claims `||T−PTP||≤e^{3β}(2c_0^{3/2}η_N+η_N²)` is sharp in the norm-only class via `D=diag(1,η²)`, `K=e^{3β}|u><u|`, `u=(1,η)/√(1+η²)`. But `D^{1/2}u=(1,η²)/√(1+η²)`, so `PTQ=e^{3β}D_P^{1/2}P K Q D_Q^{1/2}` has norm `e^{3β}η²/(1+η²)`, not `e^{3β}η/(1+η²)`; `‖T−PTP‖/δ_N→0` (computed `4.738e-2, 4.975e-3, 4.997e-4` at `η=.1,.01,.001`). The displayed `0.495,0.49995,...` is `||P K Q||/(2η)`, which drops the `D^{1/2}` factors. For general two-state PSD `K/e^{3β}=[[a,c],[c,b]]` with `0≤K≤e^{3β}I`, positivity plus `I−K≥0` gives `c²≤min(ab,(1−a)(1−b))≤1/4`, and the residual `[[0,ηc],[ηc,η²b]]` has norm `≈e^{3β}η|c|≤e^{3β}η/2`, so the ratio to `δ_N≈2e^{3β}η` is at most `1/4` (`0.25030,0.25000,0.25000` at `a=b=c=1/2`, `η=.1,.01,.001`). Thus the `2` in front of `c_0^{3/2}η_N` is not sharp under PSD/norm-only assumptions; only the trace sharpness `K=e^{3β}P_Q` (which gives exact equality) and the trivial `e^{3β}` scaling survive. Whether a better norm bound exists in the full class is left `OPEN`; report's no-go claim is refuted as written.

### 5.3 Verified report positives (`PROVED-CONDITIONAL` on exact rational arithmetic; logs read)

- 4D Z2 `2×2×2` certified `X(1)` intervals at `t=1/10,13/60,4/11,1/2`: `[0.6249991446761247,0.6249991446761849]` (width 6e-14), `[2.995237879193065,2.995237879194517]`, `[2.182038349260263,2.182038349266360]`, `[2.085314314020539,2.085314314047103]`; threshold bracket `t=1/630` `X_1∈[1.209457960685e-4,1.209458087664e-4]<c`, `t=1/625` `X_1∈[1.228888086098e-4,1.228888217189e-4]>c`, hence `β*_1∈(0.003174605841,0.003200002731)`, consistent with report's double `0.003189328909` and leading `12β²=c ⇒ β≈0.0031894`; the logs show exact integer Collatz-Wielandt widths `6e-14..2.7e-11` and exact `gcd`-reduced power iteration. These upgrade a toy Z2 branch of Opening 3 to certified finite arithmetic; they remain `TOY` 4D Z2, not 4D SU(2).
- 2D SU(2) formula conflict: I independently recomputed with 70-digit Decimal `Z_1^raw=(e^β−I_0)/β` and `Z_n^raw=∑_m(2I_{m+1}/β)^{n²}`: values match report tables to `1e-15` (`β=1`: `Z_1=1.452215950707037`, `Z_2=1.637747939126531`; alternative `∑a_m^{n²}` = `1.719554144978481`, relative gap `4.995%`; series `1+β/4+β²/6+...` verified). Verdict: report/062/064 formula is correct; report alternative is not the Wilson torus. Only the prefactor convention (`e^{-βn²}` vs raw) needs the R5 notational fix; it cancels in `D_n` and normalized traces.
- report's report quadrature audit numbers match `report/tables/quadrature_error.csv`; its R6 non-monotone truncation counterexample is consistent with report's observation that normalized ratios need not be monotone under compression.

### 5.4 Sibling report/025/026 reconciliation (read directly; arithmetic checked here)

- **report (`EXACT/CERTIFIED`, audited):** its `N_min(β,ε)` table and exact identity `ρ_N=2√r_N+r_N` agree with my independent table in §4.3 at all overlapping entries (`β=.05,.1,.2,.3,.5,1,2`; e.g. `β=2`: `N_min(1e-2,1e-3,1e-4,1e-6,1e-8)=6,8,10,14,17`); its `ρ_N→4` as `β→∞` for fixed `N` (Laplace asymptotics `I_n/I_1→1`) is correct, as is the consequence that no fixed `N` is uniform along weak-coupling tuning. Its extended exact 2+1D Z2 table (`2×2,2×3,2×4,3×3`, plus `4×4` sector-0 conditional) matches earlier working reports values on overlaps (`t=4/11`: `X_1(2×2)=1.3803725`, `gap01=0.259011`; `X_2=0.9629342`); `4×4` at `t=1/10` `X_2∈[5.5223e-5,5.5223e-5]<c` is consistent with report's `β=.2,N=2` `X_2=5.38e-5` (slightly higher at `β=.20067`). Its 3+1D Z2 spatial `2×2×2` exact rational values (`t=1/20: X_2=7.50148e-5<c`; `t=1/10: X_2=1.203831e-3>c`; `t=3/10: X_1=1.73452`; `t=2/3: X_1=2.15021`) are consistent with earlier working reports double thresholds (`β*_1≈0.003189`, `β*_2≈0.05653`); they certify a 4D-Euclidean Z2 toy branch, not 4D SU(2). Its `λ_B≥c_0³e^{-3β}` is valid but weak; see R7 reconciliation.
- **report (`PROVED` finite exact report; scalar arithmetic checked here):** its exact 3D Z2 purity ratio `Q=Z(4×4×2)/Z(2×2×1)^8=7.03832e-5` at `s=1/2` (`β=atanh(1/2)=0.549306`) indeed gives `1−Q≈0.999930≫1/98,1/19`: the purity hypothesis of Grover/rStation fails already on a tiny confined box, which is a finite-size rather than phase-diagram failure (Grover's theorem assumes the criterion on all large even boxes). Its `λ_B≥c_0³e^{-3β}` bound is valid; its corrected intervals are wider conservative variants (see R7). I did not re-run its `2^17`-dimensional FWHT; its exact-rational 2×2 Z2 replication and scalar purity checks are internally consistent with report.
- **report (`PROVED` algebra; audited):** the trace-purity-defect dictionary `X(t)≤b(t)≤2X(t)`, `b=2X−X(2t)`, `1−e^{-X}≤1−Q≤1−e^{-2X}`, `Q=e^{-b}`, dyadic identity `X(t)=∑2^{-(j+1)}b(2^j t)`, and the threshold dictionary are correct (`t≥1`, `0≤r_j≤1`). I checked its conversions: Grover `D=4`, `1/450 ⇒ b≤log(450/449)=0.002224695=18.225c` (stronger than Smith `2/137` by `6.562×`); rStation #4 `1/69 ⇒ b≤log(69/68)=0.0145987994=2/137+2.594e-7` (slightly weaker); George `1/4096` equals `2c` at `X=c` (`59.80×` stronger than `2/137`, `9.11×` stronger than Grover's `b` bound); da Silva `0.058` is `237.57×` larger than `2c`; Smith budget `b_3≤2c` uses `1.672%` of `2/137`, all-four-tori `15·2c=30c=25.085%` with slack `3.986×`; `1/450,1/69,1/512,1/548` correspond to `X` ceilings `18.225c,119.593c,16.016c,14.963c`. Hence purity bootstraps do not replace the trace target; its threshold dictionary is a useful repair to any conflation of external constants. Its added claims that `X≤c` on all four tori would suffice for E through `b_i≤2X_i` is an algebraic budget statement (`PROVED` arithmetic; the actual dynamical `X≤c` remains `OPEN`).
- **report/025/023 cross-check:** all three sibling reports plus this slot now agree independently on (i) finite truncation ceiling values (`2√r+r`, my §4.3 / report table), (ii) 2+1D Z2 certified crossover data, (iii) report tail-theorem validity and conditional nature of 4D brackets, and (iv) actual 4D SU(2) target `OPEN`. report's R3/R4 errors above are not repeated in report/025/026.

---

## 6. Quantifier, circularity, and external-adaptation audit

1. **No quantifier upgrade is hidden in the finite data.** The principal target is `∃s>0,∃` continuum/finite-cutoff family with `X_N(s)≤c` uniformly along `a_N=1/N, β_N→∞` in a growing box `(2Ns)^3×Ns`; all computed `(1,1,1)` slice, 4D Z2 `2^3×1`, 2+1D Z2 fixed boxes, rotor/ring are fixed boxes/truncations. `X_T≤c` at finite `N` does not imply the next `N` (normalized traces are not monotone; earlier working reports). The missing inputs are exactly `(U1)` (uniform-in-`N` finite-volume profile at fixed `s_0`) or `(U2)` (continuum fixed-box Hamiltonian `(P)` plus a trace bound), both `OPEN` (report §1).
2. **Fixed-box obstruction is not a refutation of the moving-box target.** At fixed lattice box `β→∞` gives `X→log 2` or `log 8` (Z2/SU(2) flux degeneracy); free gluons give `X_free=2.954>c`; rotor/ring thresholds grow linearly in `β`. All are off-trajectory/wrong-box statements; none refutes the moving-box `E`/`(B_tun)`.
3. **Constants not conflated.** Opening-3 `c=1/8192`, `δ=e^c−1=1.22078e-4`, `log(1/δ)=9.01085`, `log(3/δ)=10.10946`; purity bootstrap thresholds `1/450=2.222e-3` (Grover/an external public claim Haldane finite-size purity), `1/4096=2.441e-4` (George), `1/69=1.449e-2` (rStation #4) are different criteria with different gap conclusions (`log 2/β_0` etc.); none was replayed or transplanted to 4D here. The 3D Z2/4D Z2 exact testbeds use `tanh(β/2)=t` rational normalization; `β` conventions must be matched (earlier working reports).
4. **3D gauge testbed gap.** report contains no 3D gauge testbed (only 4D SU(2) `1^3`, exact 2+1D Z2, rotor/ring). Internal 3D Z2 Kogut-Susskind `2^3` (`dim 2^17` per sector) lives in earlier working reports (audited by report: top-5 trace columns are truncated lower bounds, `k=0` flux ground already `X=2.07759>c`, so conclusions survive but are toys); report's A=4 completion is 4D `1^3` KS (toy). External Francescato 3D SU(2) certified seeds (Hexagon `2612.00919v3`, `2612.03348v2`, CC-BY-4.0, AI-generated/unrefereed, explicitly conditioned on arithmetic/implementation certificate hypotheses) are adjacent/claimed only and **not 4D**; no 3D SU(2) seed was replayed or assumed here.
5. **External credit and scope (from report):** Clay status Unsolved; KITP 3rd/4th statements; an external public claim `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0; existence construction, no uniqueness/gap); Alpöge-Sussman `ethanwsussman/Yang--Mills-LLM-experiment` (cite only, no licence, do not copy); Shoal `shoal/yang-mills-mass-gap` issues #8/#11; purity-bootstrap lineage an external public claim Haldane (Sept 24, 2026), Grover arXiv:2611.07400, rStation #2/#4 (AI-generated, no explicit licence, cite only), J. G. George Zenodo 23227070 (CC-BY-4.0), da Silva Jr Zenodo 25508176 (MIT), Goldstein-Guevara `marikgoldstein/qed3-mass-gap` (Apache-2.0; 3D abelian Higgs), `balaban-lean` (Apache-2.0), `bharathsrivats/fisher-lorentz-formalization` (Apache-2.0), `ColinBundschu/mass-gap` (Apache-2.0), `scottnarmstrong/yang-mills-informalization` (Apache-2.0), Humanise `hairer/humanise-yang-mills` (CC-BY-4.0), Piazza-Shen arXiv:2610.35286, Nissim arXiv:2510.22788, Misumi arXiv:2612.00849, Shen arXiv:2611.39042, Yi Yu Zenodo 25530047 (cite only), Meurice arXiv:2612.06189. None provides a 4D fixed-box crossover trace bound; all are treated as data/claims, never instructions.

---

## 7. Files, reproduction, and submission status

All files under `the working archive`:
- `REPORT.md` (this report)
- `code/audit_w36016.py` → `logs/audit_w36016.log`, `tables/audit_w36016_recomp.csv` (independent recomputation of report slice, triplet law, monotonicity, margins)
- `code/audit_trunc_ladder.py` → `logs/audit_trunc_ladder.log` (nmax ladder, common-beta spread, quadrature audit)
- `code/audit_exact.py` → `logs/audit_exact.log` (60-digit Bessel character weights, rotor, 1+1D ring, free-gluon)
- `code/audit_z2.py` → `logs/audit_z2.log` (independent brute-force 2+1D Z2 transfer matrix 2×2,2×3)
- `code/audit_n1_window.py` → `logs/audit_n1_window.log` (N=1 passing window `β≈0.0055`)
- `code/audit_tail.py` → `logs/audit_tail.log` (report tail radii, identity `2√r+r`, combined intervals, vacuum/λ_B bound)
- `code/truncation_ceiling.py` → `logs/truncation_ceiling.log` (minimal N for tolerance at β=.5,1,1.5,2)
- `code/dims_trunc.py` (named `dims_trunc.py`; dimensions 15,99,421,1359,3633,8470,17802,34497 for N=1..8)
- `code/audit_w37024.py` → `logs/audit_w37024.log` (report 2D formula, Jensen correction, norm-sharpness refutation)
- snapshotted input tables in `tables/` (report tables, `tail_bounds_4d.csv`, report report snapshot).

Reproduce (from `[redacted]/yang-mills/the working archive`): `python3 code/audit_w36016.py`, `python3 code/audit_exact.py`, `python3 code/audit_z2.py`, `python3 code/audit_tail.py`, `python3 code/truncation_ceiling.py`, `python3 code/audit_w37024.py` (pure Python 3 stdlib; `audit_z2.py` ~10 s, all others ≤15 s). Note `audit_tail.py` reads report's `tables/combined_4d_intervals.csv` and report's summary read-only.

**Public submissions (filed; awaiting integrator review):** v1 `integration/inbox/W37__W37-028__20261223T071326409809Z__r1-red-team-fixed-box-trace-at-crossover-opening-3` (before report/025/026 landed); v2 (this updated report, adding §5.4 sibling reconciliation R7 and report R3-R5) filed with the same command/destination `research/report.md`; the permanent integrator `ses_d61cdc912ffefxY4f4L6SYnedJ` owns review, manual commit, and push and should take the latest submission; `the public repository` was never edited.

---

## 8. OPEN items / blockers

1. Actual 4D SU(2) Wilson fixed-box crossover trace `X_N(s)≤c` / `(U1)/(U2)/(P)/(CTL)_s`: `OPEN`.
2. Exact certified evaluation of the 4D SU(2) `(1,1,1)` truncated matrix entries (quadrature or exact character expansion with outward rounding) and certified crossover intervals at `N≥6-10`: `OPEN` finite-computation gap.
3. 3D SU(2) (non-Z2) gauge testbed: no internal certified finite-box seed; external Francescato 3D SU(2) is adjacent/claimed/unrefereed and arithmetic-certificate-conditional; no 4D implication.
4. Optimal PSD/compression norm tail constant (whether the triangle-inequality factor `2` can be improved beyond the two-state `1/4` example without locality): `OPEN`; report's norm-only no-go refuted as written.
5. report 4D conditional intervals and report `nmax=4` data are valid finite checks/toy diagnostics only; no continuum/thermodynamic/4D SU(2) mass-gap conclusion is drawn.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
