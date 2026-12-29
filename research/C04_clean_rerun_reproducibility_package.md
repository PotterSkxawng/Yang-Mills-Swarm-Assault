# Integrator card

- **Ledger item moved:** **C04-L6 primary** - independent clean-rerun reproducibility certification of the post-snapshot FVC four-torus weighted-slack allocation computation chain (exact frontier roots, profile counts, rank-\(r\) purity allowances, sharpness witnesses, constants), with **C04-L4/C04-L3 supporting** certification of the finite-\(N\) Walsh/LP/shape/semigroup computation chain. All actual 4D SU(2) Wilson values \(z_N,r_{k,N},E_{e,0},(P_{\rm sec}),(B_{\rm tun}),E\), continuum input, and mass gap remain `OPEN`.
- **Exact claims and labels.**
  1. **Independent clean-room checks (`PROVED` finite arithmetic; 43/43 PASS).** A pure-stdlib clean-room checker re-derives the headline exact computations without importing seed code: constants and threshold ladder; Walsh identities; exact active-set enumeration of all 64 fractional Fano cover vertices (1 uniform, 7 four-caps, 28 line-plus-point, 28 bases), closure under all 168 GL(3,2) maps, all-127-subset \(K_S\) distribution (blind 35, 3/2:28, 5/4:28, 1:35, 7/8:1); cubic S3 (7 orbit-unions, 5 spanning) and tetragonal S2 (31 orbit-unions, 20 spanning, five minimal pairs) shape tables; 47,089 four-torus profiles and budget minima; certified rational brackets for all ten weighted-slack frontier roots (M=12..28); rank-\(r\) allowance identity; exact 875x gain witness and naive 7.021084353306x violation. Scope: finite-\(N\) exact centre-graded algebra and certified rational interval computation only.
  2. **Manifest-pinned clean rerun package (reproducibility certification).** `repro_harness.py` verifies SHA-256 pins for 24 pinned computation scripts/artifacts and replays them in isolated temporary sandboxes: 19 clean byte-identical replays, 2 byte-identical replays of logs that themselves contain inherited FAIL lines (89 PASS/1 FAIL; 2496 PASS/3 FAIL), 2 documented divergences (one state-dependent governance audit; one stale E3 testbed log), and 1 confirmed failing Lean build (current core fails compilation under Lean 4.37.0-rc2; Python certificate verify 3283 PASS/0 FAIL). Harness result: 60/60 checks PASS, 4/4 corruption controls rejected.
  3. **Scout self-check log adjudication (`PROVED` from timeline + isolated rerun).** The current scout self-check log replays byte-identically in an isolated mirror: `SUMMARY PASS=71 FAIL=0`, exit 0. The chief snapshot flag (`PASS=70 FAIL=2` at 02:24:46 local) predates the scout report (02:29:47) and final log (02:30:40); simulated pre-report state fails the two self-deliverable checks (missing report: exit 1 FileNotFoundError; five-line openings file: `SUMMARY PASS=70 FAIL=1`). The historical flag was accurate at snapshot time; no current log discrepancy remains.
  4. **Recorded errata and status notes for the Chief/Deputy.** (a) The strong-coupling testbed committed log (`PASS=47 FAIL=4`) is stale: its script mtime (02:31:25) postdates the log (02:30:40), and a fresh isolated rerun gives `SUMMARY: PASS=50 FAIL=1` (single FAIL: `c2 = beta^2/48 + ...`) plus a nondeterministic timing line; no report accompanies it. (b) The deputy governance audit is state-dependent: fresh output differs by 7 lines from its committed log (report count 12/20 vs 11/20) with the same `SUMMARY PASS=45 FAIL=0`. (c) The bridge/FVC functional log (`PASS=89 FAIL=1`, FAIL `S4.kernel_twists_match`) and the full-time identifiability/spectator log (`PASS=2496 FAIL=3`: 4-term Taylor delta bracket, S3 flux gaps E_2/E_3 at T=36) reproduce byte-identically with exit 1; these are inherited result failures, not corrupted logs. (d) The Lean formal-core build logs already record `CORE FAILED` (exit 1): the current core file yields two Lean errors (line 59 "No goals to be solved"; line 406 failed rewrite) plus deprecation warnings, while the Python certificate verifier passes 3283/0; it must not be cited as a passing formalization.
- **Scope.** Finite-\(N\) exact algebra/LP/enumeration, rational-interval root certification, and reproducibility/control audit only. No actual 4D SU(2) Wilson value \(z_N\), \(r_{k,N}\), sector gap \(E_{e,0}\), beta~1 hierarchy, anisotropic switching theorem, continuum transfer, sector-resolved \((P_{\rm sec})\), FVC input, Smith \(E\), or mass gap is proved here. Toy/model/positive-kernel results are never labelled actual Wilson.
- **Constants.** \(c=1/8192\); \(\delta=e^c-1=1.220777633837710765\times10^{-4}\); \(P=\delta/(1+\delta)=1.220628622225587\times10^{-4}\); \(L=\log(1/\delta)=9.010852311502157\); threshold ladder \(r_{\min}=0.999755874275555<r_c=0.999837249517037<r_{\rm all}=0.999860499586031<r_{13}=0.999877937137777<r_{23}=0.999902349710222<r_{1c}=0.999918624758518<1\); \(D_*=2/137\); \(c_0=1-e^{-1/2055}=4.864996255274679\times10^{-4}\); \(\eta_*=e^{1/2055}-1=4.867364226148006\times10^{-4}\); \(C_{\rm opt}=2054.50004055\); \(x_*=2.711571818314235\times10^{-3}\); \(30c/D_*=4110/16384\); \(\delta_3=3.243330836849786\times10^{-4}\); \(\delta_4=4.864996255274679\times10^{-4}\); \(\delta_7=5.559995720313919\times10^{-4}\); frontier roots \(M=13:3.944552289711589\times10^{-4}\), \(M=14:4.422688284023717\times10^{-4}\), \(M=15:4.708044197963663\times10^{-4}\), \(M=18:5.032723430857443\times10^{-4}\), \(M=19:5.212490324594551\times10^{-4}\), \(M=22:5.405547334339237\times10^{-4}\), \(M=25:5.507541260351218\times10^{-4}\); \(\delta_{\min}=3.742272478511060\times10^{-4}\); rank-1 allowance \(\delta_1=1.353784588595815\times10^{-7}\); naive violation ratio \(7.021084353306\); non-uniform gain \(875\).
- **Files.** `CLAIM.md`, `REPORT.md`, `cleanroom_w51.py`, `cleanroom_w51.log`, `repro_harness.py`, `manifest.json`, `dependencies.md`, `run_all.sh`, `repro_run.log`.
- **One-line public summary.** A manifest-pinned independent clean-room rerun certifies the finite-volume flux/twist constants, fractional Fano cover catalogue, shape tables, weighted-slack frontier roots, purity allowances, and sharp witnesses, while documenting reproducible divergences and a failing Lean build without claiming actual Wilson dynamics.
- **Opening exploited -> result -> ledger change.** Opening: the campaign's post-snapshot weighted-slack allocation, shape/semigroup, and identifiability computations plus the earlier clean-room and chief-audit seeds, with a scout check-log flag requiring adjudication. Result: 43/43 independent exact clean-room checks, 24 pinned seed replays (19 clean, 2 inherited-fail exact, 2 divergences, 1 failing Lean build), 60/60 harness checks, scout timeline resolution, and four rejected corruption controls. Ledger change: C04-L6 finite-\(N\) reproducibility moves from unaudited post-snapshot artifacts to independently re-certified and one-command reproducible; C04-L4/L3 supporting algebra replay is certified; actual-Wilson items remain `OPEN` with the missing dynamical input unchanged.

---

## 1. What was rerun and what changed

The campaign's computation stack has three layers: (i) exact rational algebra on the eight centre sectors of \(\mathbb Z_2^3\), (ii) certified constants/roots and LP tables derived from that algebra, and (iii) reduced-model or toy numbers. This package independently re-derives the headline exact computations in clean-room code that imports no seed script and reads no file (`cleanroom_w51.py`), and then replays 24 pinned computation scripts/artifacts in isolated temporary sandboxes, comparing normalized outputs with committed logs (`repro_harness.py` + `manifest.json`).

**Result:** the exact finite-\(N\) algebra, FVC weighted-slack frontier, shape tables, sharp witnesses, and all cleanly committed computation logs reproduce. Four reproducibility issues in post-snapshot archives are isolated and documented: two divergent logs (state-dependent governance scan; stale strong-coupling testbed log), two logs whose inherited FAIL lines reproduce exactly, and one Lean build that fails compilation. The scout self-check log flag is resolved by file timeline and snapshot simulation.

**Ledger movement:** C04-L6 finite-\(N\) computations are independently re-certified and reproducible; C04-L4/C04-L3 finite-\(N\) algebra gains pinned supporting replay; actual 4D SU(2) Wilson targets do not move and remain `OPEN`.

## 2. Clean-room checks (43/43 PASS, exit 0)

`cleanroom_w51.py` uses only the Python standard library with fixed RNG seed 20261224, exact `fractions.Fraction` for all rational claims and rational interval brackets, and 80-digit `decimal.Decimal` for display/log and rank-\(r\) comparisons. It reads no files. Log: `cleanroom_w51.log`, SHA-256 `f87b858057717cbf3694cd3dff58729977f70d1d50b37c32cf664218b444dd23`, final lines `SUMMARY: PASS=43 FAIL=0` and `ALL CLEANROOM CHECKS PASSED`.

| Section | Independent clean-room check | Checks | Result |
|---|---|---|---|
| S0 | Constants: exact rational exp brackets (width < 1e-50), \(\delta,P,c_0,\eta_*,L,L+\log2,L+\log3\), exact identity \(c_0/(1-c_0)=\eta_*\), strict ladder and six defect identities, FVC constants \(D_*,30c,30c/D_*\), C_opt, H2 separators | 13 | PASS |
| S1 | Walsh inversion and \(\sum_k d_k=8p_{\rm flux}\) on 30 deterministic rational spectra; normalization \(p_{\rm flux}=q/(1+q)\); cubic and tetragonal linear forms; pure-B witness refuting the printed \(2d_B\) formula (true 1 vs printed 5/4) | 5 | PASS |
| S2 | Active-set exact enumeration of all 64 cover vertices; support/inequality feasibility; orbit counts (1,7,28,28); GL(3,2) order 168 and full closure; all-127 \(K_S\) distribution and blind/spanning classification; cubic S3 and tetragonal S2 tables and minimal spanning pairs | 12 | PASS |
| S3 | 47,089 total profiles, 10,000 spanning profiles; all-1 count 484, all-3/2 count 16, unique all-7/8 profile, best non-all count 2; budget minima \(m=3:(3/2)^4\), \(m=4..6:(1)^4\), \(m=7:(7/8)^4\) and counts 9,64,484 | 3 | PASS |
| S4 | \(e^{-1/137}\) rational bracket; uniform roots \(\delta_3,\delta_4,\delta_7\); exact identity \((1-c_0)^{15}=e^{-1/137}\); ten frontier roots \(M=12..28\) verified to 1e-12 and strictly increasing; \(\delta_{\min}<\delta_{14}\) and near-tie; rank-\(r\) identity/monotonicity; exact Cauchy-Schwarz purity; 875x gain witness; naive per-torus violation ratio | 10 | PASS |

The frontier roots are certified by exact rational sign checks: for rational \(\delta\), the product \(\prod_i(1-K_i\delta)^{w_i}\) is compared with a rational bracket for \(e^{-1/137}\) obtained from a Taylor series with geometric tail bound. No unproven floating-point comparison is used for the rational claims.

## 3. Seed replay package (24 pins, 60/60 harness checks PASS)

`repro_harness.py` reads `manifest.json`, verifies SHA-256 pins for scripts, logs, and extra inputs, and runs each seed in a fresh temporary directory. Three sandbox modes: `temp_copy` (script copied alone), `mirror_copy` (own slot copied; other archive inputs symlinked read-only to satisfy line-lock reads), and `bundle_copy` (the certificate engine plus its source data file). Four seeds that read mutable or cross-file inputs are handled explicitly. It prints per-check PASS/FAIL plus `REPRO SUMMARY: PASS=60 FAIL=0` and exits nonzero on any mismatch (`repro_run.log`).

| Replay class | Count | Seeds (descriptive lane) and observed summary |
|---|---|---|
| Clean byte-identical | 19 | FVC weighted-slack checks 50/0; multi-defect sharp frontier 49/0; partial-twist identifiability 43/0 (2 output files); spectral-moment checks 32/0 (EXIT=0 normalization); finite-\(N\) clean-room algebra 63/0; chief exact audit 88/0; strong-coupling shape-LP faces 60/0; four-torus weighted-slack allocation 79/0; cubic reduction checks 143/0; finite-\(N\) spectral ordering 1068/0; strong-coupling LP tightness 45/0; all-T semigroup refinement 59/0; exact 4D Z2 anisotropic table 37/0; beta=1 truncated-slice certificate engine 60/0; referee audit 43/0; class-boundary switching 58/0 (trailing-space normalization); consumer audit 87/0; clean-room weighted-allocation rerun 56/0; scout self-checks 71/0 |
| Inherited-FAIL byte-identical (exit 1) | 2 | Bridge/FVC functional checks 89/1 (FAIL `S4.kernel_twists_match`); full-time identifiability/spectator checks 2496/3 (FAIL: 4-term Taylor delta bracket; S3 flux gaps E_2 and E_3 within 1e-4 at T=36) |
| Documented divergence | 2 | Deputy governance audit: fresh `SUMMARY PASS=45 FAIL=0`, 7 changed lines vs committed log (report count 12/20 vs 11/20; own log SUMMARY parsing changed), state-dependent; strong-coupling testbed: committed `PASS=47 FAIL=4` is stale, fresh `PASS=50 FAIL=1` (single FAIL `c2 = beta^2/48 + ...`), script mtime 02:31:25 postdates log 02:30:40, timing line nondeterministic |
| Confirmed failing build | 1 | Lean formal core: committed build output already reads `CORE FAILED` (exit 1); fresh temp-copy rerun reproduces `CORE FAILED`; current core file fails Lean 4.37.0-rc2 with two errors (line 59 no goals to be solved; line 406 failed rewrite) plus deprecation warnings; Python certificate verifier 3283/0 |

The 43-check clean-room suite is also replayed from a temp copy inside the harness: exit 0, 43 PASS, 0 FAIL, output SHA-256 matching the committed clean-room log and manifest.

## 4. Scout check-log adjudication

The campaign chief snapshot recorded the scout self-check log as `PASS=70 FAIL=2` and flagged it. Current-tree replay and file mtimes resolve the discrepancy:

| Artifact | Observed local mtime |
|---|---|
| Scout self-check script | 02:24:14 |
| Chief audit log (snapshot) | 02:24:46 |
| Scout report file | 02:29:47 |
| Scout claim update | 02:29:50 |
| Scout self-check log (current committed) | 02:30:40 |

- **Current committed state:** isolated mirror rerun of the scout self-check script is byte-identical to its committed log: `SUMMARY PASS=71 FAIL=0`, exit 0.
- **Simulated pre-report snapshot (remove scout report in temp mirror):** script raises FileNotFoundError at the final report self-check, exit 1.
- **Simulated short openings file (truncate to 5 lines in temp mirror):** `SUMMARY PASS=70 FAIL=1`, exit 1, with FAIL on the five-row openings check.
- **Verdict:** the snapshot flag was accurate at 02:24:46 because the scout report and final self-check log landed at 02:29:47-02:30:40. The current committed log is clean and reproduces byte-identically; no current check-log discrepancy remains.

## 5. Corruption controls and manifest exactness

All four negative controls behave as required (`repro_run.log`):

1. A tampered byte in a committed seed log fails its SHA-256 pin.
2. A tampered copy of a seed script (appended print, exit 0) changes normalized stdout SHA-256.
3. Perturbing clean-room constant `c = F(1, 8192)` to `F(1, 8191)` makes the clean-room script exit nonzero with 6 FAIL lines.
4. Mutating the manifest clean-room log hash fails the consistency comparison.

`manifest.json` records for every seed: repo-relative script and log path, script/log SHA-256, sandbox mode, output mode, normalization, expected outcome, expected exit code, expected summary, committed summary where divergent, and hashes for extra inputs/output files. `dependencies.md` lists the exact runtime (CPython 3.9.6 tested, >=3.9; standard library only; no network), every stdlib import, read-only input dependencies, and the optional Lean 4.37.0-rc2 binary path and SHA-256 used only by the failing-build seed. `run_all.sh` executes the harness and tees `repro_run.log`.

## 6. Scope and consequences for the campaign

- **C04-L6 (primary):** the post-snapshot four-torus FVC weighted-slack allocation computation chain is independently re-certified at the finite-\(N\) algebra/certified-computation layer: clean-room 43/43 (including all ten frontier roots and rank-\(r\) identities), plus byte-identical replay of both weighted-slack computation logs (79/0 and 56/0). Actual Wilson inputs \(z_N,r_{k,N},(P_{\rm sec}),(B_{\rm tun}),E\) remain `OPEN`.
- **C04-L4/C04-L3 (supporting):** the 127-subset fractional Fano catalogue, S3/S2 shape tables, 47,089-profile counts, chief exact audit (88/0), semigroup refinement (59/0), identifiability files (43/0 plus witness catalogue), and related finite-\(N\) logs replay cleanly; exact finite-\(N\) algebra is independently confirmed.
- **Items requiring campaign adjudication:** the strong-coupling testbed committed log is stale (fresh 50/1 vs committed 47/4; no report); the deputy governance audit is state-dependent but same verdict; the bridge/FVC functional log and the full-time identifiability/spectator log contain reproducible inherited FAIL lines; the Lean formal-core build fails compilation and must not be cited as a passing formalization; the scout log flag is resolved as a pre-report timing artifact.
- **Actual 4D SU(2) Wilson:** nothing in this package evaluates or bounds actual principal-box \(z_N,r_{k,N},E_{e,0}\), anisotropic switching, \((P_{\rm sec})\), \((B_{\rm tun})\), Smith \(E\), or the mass gap. The exact missing dynamical input is unchanged: uniform-in-\(N\) neutral trace bound \(z_N(s)\le A<\delta\) plus spanning twist-defect bounds at one fixed principal box, or an equivalent sector-resolved convergence/limit datum.

## 7. Reproduction and credits

```sh
# from a clean copy of this package directory
bash run_all.sh
# equivalently
python3 cleanroom_w51.py > cleanroom_w51.log
python3 repro_harness.py > repro_run.log
```

No external code or data was downloaded or copied. All mathematical inputs are internal campaign reports, scripts, and logs cited by SHA-256 in the manifest; the clean-room checker is independently written from the published mathematical definitions; seed scripts run only in isolated temporary copies. No unlicensed material is redistributed.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
