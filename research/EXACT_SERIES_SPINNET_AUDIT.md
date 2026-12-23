# report - R1 Red-Team: Opening 10 exact series and spin-network enumeration

**Slot:** report (R1 Red-Team, Opening 10) · **Snapshot:** 2026-12-23
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`. No actual 4D Wilson theorem or mass-gap claim is made; no external result is copied or overclaimed.

---

## 0. Verdict at a glance

| # | Result | Label |
|---:|---|---|
| 1 | **β¹⁶ conflict report vs report resolved exactly.** The two cost-16 mixed-spin amplitudes are exactly `1/648` (case A, `ρ_{1/2}^4 ρ_1^6` sum `10/81`) and `1/2048` (case B, `ρ_{1/2}^{13} ρ_{3/2}` sum `3/256`). Full coarse-activity β¹⁶ coefficient is **`−3427667/11415217766400`**; all-half-only β¹⁶ is `−4103867/11415217766400`; correct mixed contribution is `161/2717908992`. report's "full β¹⁶ OPEN" is superseded; report's mixed values `61201/4251528`, `263/55296` are refuted. | `PROVED` exact |
| 2 | **Area-16 support/orbit audit.** `full_16.txt` has exactly 20,413 distinct supports with counts `1,16,96,308,3424,16568`; all 20,413 satisfy boundary=BL and link-connectivity; 433 orbit reps have orbit-size sums matching counts; independent C evaluation of all 433 reps reproduces corrected distributions and sums (`15007/4096` at area 16). | `PROVED` on supplied support list; raw area-16 DFS `OPEN` |
| 3 | **Mismatch accounting corrected.** 52 mismatching orbit reps = weighted **1,976 supports**: 8 at area 12, 288 at area 14, **1,680** at area 16 (1, 11, 40 orbit reps). report §0's "8 at area 16" is a typo; report's log "mismatch support count" is actually orbit-rep count. | `PROVED` / `ERRATUM` |
| 4 | **Evaluator reconciliation.** report's orientation-sign defect diagnosis is consistent with the corrected evaluators: our independent C matching evaluator agrees with report `sn_v3` on the weight-14 2⁴ support (`1/2048`) and with report `spinint_fixed`, report Gram and report Chebyshev exact values. | `PROVED` finite checks |
| 5 | **Borel/tolerance audit.** Exact `E_80`, `t_est(80)`, majorant fraction `20 e_rat w_up = 0.996227898179 < 1` at `β=91/5000`, window edge `0.018268445…` (with `e_rat=2.7183`), and corrected cost-16 KP roots: β-Taylor16 **`1.206712010`**, Bessel14 **`1.217070194`**, Bessel16 all-half `1.210651917`, Bessel16 full corrected **`1.210644709`**. Nearest Borel singularity remains exactly `t=2`; corrected area-16/mixed log coefficients (`−7683584/π`, `−11520/π`, `−10752/π`) add without cancellation. | `PROVED` exact algebra + `NUMERICAL` roots |
| 6 | Opening 10 actual-Wilson target and Clay problem remain **`OPEN`**; all results here are finite series / spin-network algebra. | `OPEN` |

---

## 1. Exact resolution of the β¹⁶ mixed-spin conflict (`PROVED`)

### 1.1 Exact mixed-spin amplitudes

Representatives decoded from an earlier working report `full_16.txt` / `full_14.txt` PID tables (mod-8 convention, `id2p`):

- **Case A** (`pids = [0,384,3072,3456,3457,3458,3461,3463,3506,6533]`): area-10 support with 4 fixed fundamental faces, 6 free cube-bubble faces, boundary 8-loop. Assign spin 1 (`twoj=2`) to the 6 free faces. Using the exact SU(2) character identity
  `χ_1(U) = χ_{1/2}(U)^2 − 1`,
  expand the 6 factors into 64 fundamental-loop networks and evaluate each exactly:
  - our independent C matching evaluator `fast_fund.c`: **amplitude `1/648`** (`64` terms, exact Fractions; 2.5 s);
  - report exact Chebyshev C binary `spin_eval` on the same rep: **`1/648`**;
  - report C Monte Carlo (`20M` samples, `logs/mc_highspin.log`): `0.00161587 ± 2.29e−4`, `z=+0.32` for `1/648` vs `z=−55.91` for report `61201/4251528`.
  Sum over 80 supports: **`80 × 1/648 = 10/81`** (matches earlier working reports).

- **Case B** (`pids = [0,384,3072,3073,...,3458,6147,6148]`): area-14 support, face index 2 is the free size-1 patch; assign spin 3/2 (`twoj=3`) there. Using
  `χ_{3/2}(U) = χ_{1/2}(U)^3 − 2 χ_{1/2}(U)`,
  the amplitude is `eval(loop^3) − 2 eval(loop)`:
  - our independent C `fast_fund.c`: `5/2048 − 2·(1/1024) = **1/2048**`;
  - report `spinint_fixed.py` (read-only exact Python): **`1/2048`**;
  - report Chebyshev C `spin_eval`: **`1/2048`**;
  - report Monte Carlo: two orbit reps `0.00085766 ± 2.36e−4` (`z=+1.56`), `0.00043238 ± 2.20e−4` (`z=−0.25`) for `1/2048`; report `263/55296` excluded at `z=−16.5/−19.6`.
  Sum over 24 supports: **`24 × 1/2048 = 3/256`** (matches earlier working reports).

report `spinint_exact.py` / `spin_eval2` produced `61201/4251528` and `263/55296` via its defective orientation/pairing evaluator (same defect that gives `∫χ_{1/2}^4 = 86/27` instead of `2`).

### 1.2 Corrected exact series through β¹⁶

With corrected all-half sums `1/8, 1/8, 21/32, 77/512, 89/64, 15007/4096` and mixed sums `10/81, 3/256`, exact Fraction Bessel-ratio series gives:

\[
E_{c1}(\beta)=\frac{\beta^4}{128}-\frac{\beta^6}{768}+\frac{\beta^8}{1536}
+\frac{509\beta^{10}}{1105920}
-\frac{165277\beta^{12}}{849346560}
+\frac{1515833\beta^{14}}{11890851840}
\boxed{-\frac{3427667\,\beta^{16}}{11415217766400}}+O(\beta^{18}).
\]

All seven coefficients β⁴-β¹⁶ verified exactly against report's corrected table. Decomposition at β¹⁶:
- all-half-only full series coefficient: `−4103867/11415217766400` (includes lower-area Bessel subleading contributions);
- correct mixed contribution: `161/2717908992 ≈ 5.92367e−8`;
- report published/old mixed terms (wrong): would give `+10072709/17832200896512` and total `+5126635471/24965081255116800` (report's arithmetic was right but the inputs are refuted);
- report published full: `−10111943129/24965081255116800 ≈ −4.05043e−7` (wrong).

**Consequence:** report's corrected β¹⁶ series is confirmed; report's statement that full β¹⁶ is `OPEN` because the higher-spin terms were not evaluated is resolved (`PROVED`). No downstream value needing β¹⁶ should remain `OPEN` on this ground; only the raw area-16 DFS count remains un-replayed here.

---

## 2. Area-16 support counts, orbits, and mismatch audit

`redteam_audit.py` read report `full_16.txt` (20,413 supports) and `orbit_amps_16_py.csv` (433 orbit reps):

- Counts per area: `{4:1, 8:16, 10:96, 12:308, 14:3424, 16:16568}`; total 20,413; **0 duplicates**.
- Every support has mod-2 boundary exactly the 8-link boundary of the flat 2×2 coarse block and is link-connected (with boundary) using the mod-8 wrapped plaquette convention; 0 bad.
- Orbit table: 433 rows; orbit-size sums per area equal `1,16,96,308,3424,16568` exactly. Representatives are distinct and included in the support set.
- Re-evaluating all 433 orbit reps with our independent C evaluator `fast_fund.c` gives exact weighted distributions:

| area | supports | corrected amplitude distribution | sum |
|---:|---:|---|---:|
| 4 | 1 | `1/8 ×1` | `1/8` |
| 8 | 16 | `1/128 ×16` | `1/8` |
| 10 | 96 | `1/512 ×16`, `1/128 ×80` | `21/32` |
| 12 | 308 | `1/2048 ×308` | `77/512` |
| 14 | 3424 | `1/8192 ×800`, `1/2048 ×2600`, `1/1024 ×24` | `89/64` |
| 16 | 16568 | `1/32768 ×7160`, `1/8192 ×3136`, `1/2048 ×6272` | `15007/4096` |

Our values match report's `amp_fixed` column on all 433/433 rows (0 differences) and reproduce report's Gram-corrected distribution.

**Mismatch accounting (reconciles report vs report):**
- Mismatching orbit reps: **52** = `{area 12: 1, area 14: 11, area 16: 40}`.
- Weighted mismatching supports: **1,976** = `{area 12: 8, area 14: 288, area 16: 1,680}`.
- report §0 says "8 supports at area 12, 288 at area 14, and **8** at area 16": the last number is erroneous (should be **1,680 supports / 40 orbit reps**); its own log prints `mismatched orbit reps: 52 (weighted supports 1976)` correctly.
- report log line `mismatch support count by area {12:1,14:11,16:40}` is mislabelled: it is the orbit-rep count, not support count.

**Scope caveat:** This audit verifies internal consistency, boundary, connectivity, distinctness, and the full orbit-weight accounting of the supplied 20,413-support list; it does **not** re-run an independent area-16 DFS enumeration (report's boundary DFS also stopped at area 14; area-16 raw support generation remains `QUOTE` from earlier working reports, `OPEN` for independent re-enumeration).

---

## 3. Evaluator reconciliation (report / report / report)

- report's audit of the earlier working reports/report pairing-loop orientation bug is sound in its diagnostic: legacy returns `86/27` for `∫χ_{1/2}^4`, `43/55296` for the weight-14 2⁴ support.
- Our independent C evaluator matches report `sn_v3` on `[0]^m` moments (`0,1,2` for `m=1,2,4`) and on the weight-14 support `(0,12,13,37,48,52,60,61,63,64,65,69,85,89)` (`1/2048`), see `check_snv3.py`/`logs/check_snv3.log`.
- report `spinint_fixed`, earlier working reports Gram evaluator, report `sn_v3` and our `fast_fund` all agree on every re-evaluated coarse-activity orbit and mixed cost-16 term. The only defective evaluators identified are earlier working reports's `spinint_exact`/`spin_eval2` and the legacy pairing-loop code; their wrong values are excluded from all corrected tables.
- Minor wording: report's log and report's §0 count slips above are non-load-bearing numeric/report slips only; no corrected amplitude or series changes.

---

## 4. Borel singularity radius and tolerance audit (`PROVED` algebra + `NUMERICAL` roots)

### 4.1 Independent recomputation (matches report)
`redteam_audit.py` exact `K=100` Fraction Bessel series reproduces:
- `E_80`: `2R^4 = 4.6263` (target `16/π=5.0930`), `32R^8 = 126.9749` (target `512/π=162.9747`);
- `t_est(80)`: `R^4 1.997509`, `R^8 1.993548`, mixed A `1.976785`, mixed B `1.984184`;
- majorant at `β=91/5000`: `20 · (27183/10000) · w_up = 0.996227898179 < 1`, exact fraction
  `21683825455006825824936489042258946220677719664878429517898078009 / 21765928754496093750000000000000000000000000000000000000000000000` (exact value in `logs/redteam_audit.log`);
- exact-rational bisection window edge `β_c ∈ [0.018268445, 0.018268445]` (with `e_rat=2.7183`; tighter `e` bound gives `0.018268566…`, as in report). This confirms the rigorous convergence window and the exact tolerance arithmetic.

### 4.2 New corrected cost-16 KP tolerance (`kp_tolerance16.py`)
With the now-certified full β¹⁶ coefficient:
- β-Taylor truncations root sequence order 4,6,8,10,12,14,16:
  `1.238714933, 1.357778272, 1.256496803, 1.205554799, 1.234504812, 1.206637411, **1.206712010**` (order-16 root now certified; report left it open);
- exact Bessel-resummed roots:
  `cost≤14: 1.217070194`; `cost≤16 all-half: 1.210651917`; **`cost≤16 full corrected: 1.210644709`** (old illustrative `1.2105833` used refuted report mixed terms);
- order-16 values at β=1,2: Taylor16 `7.5542941517e-3`, `1.9515122825`; Bessel16 full `7.5417076560e-3`, `8.4820810640e-1` (unchanged to displayed digits; full table in log).
These remain optimistic truncated scales far from the rigorous window and do not close anything; they remove the stale "β¹⁶ uncertified" caveat.

### 4.3 Borel singularity
Every graph term is a finite product/ratio of `I_n(β)/I_1(β)` with nearest Borel singularity exactly `t=2` (an earlier working report zero-balanced hypergeometric; `E_k→−C_log`). Corrected cost-16 terms have nonvanishing log coefficients:
- all-half area-16 `(15007/4096)ρ_{1/2}^{16}`: `C_log = −7683584/π`;
- mixed A `(10/81)ρ_{1/2}^4 ρ_1^6`: `C_log = −11520/π`;
- mixed B `(3/256)ρ_{1/2}^{13} ρ_{3/2}`: `C_log = −10752/π`.
All add in the same direction (no cancellation); hence the corrected series still has nearest Borel singularity `t=2 < c_*=3π²/11=2.691710` and no uniform Borel disk `c_r>c_*` for the termwise graph expansion. Whether the full resummed 4D block-map/H2 transform cancels `t=2` remains `OPEN`/conjectural.

### 4.4 Series-singularity certificate audit
Code inspection of report `cert_series_singularity.py`: its exact-Fraction Rouché test uses `L1=max(|Re b1|,|Im b1|) ≤ |b1|` and triangle-inequality upper bounds for the constant/remainder, so `lhs < L1 r` is a valid (conservative) one-root certificate in `|w|<r`; reported roots/poles are in the conservative direction. Not independently re-run here (its tabulated values are quoted as report `PROVED` finite arithmetic; our audit only confirms the inequality logic and the Borel/tolerance outputs above).

---

## 5. Errata / reconciliation ledger

| Item | Source | Finding | Action |
|---|---|---|---|
| β¹⁶ full series | report §0; report §1 | report called full β¹⁶ `OPEN`; exact mixed terms resolved here: full `−3427667/11415217766400`. report mixed `61201/4251528`, `263/55296` refuted (`COUNTEREXAMPLE` to published arithmetic). | Patch any doc still saying β¹⁶ OPEN or quoting report mixed values. |
| Mismatch counts | report §0; report log | 52 orbit reps / 1976 supports: 1/11/40 orbits and 8/288/1680 supports by area 12/14/16. report "8 at area 16" wrong; report "support count" mislabel. | Use weighted support counts 8/288/1680 (orbit reps 1/11/40). |
| β-Taylor16 / Bessel16 roots | report §0; report cert_borel | Full corrected β¹⁶ gives β-Taylor16 `1.206712010`, Bessel16 full `1.210644709`. | Replace "OPEN/unverified cost16" root caveat. |
| earlier working reports amplitudes & β¹²-β¹⁶ | report BL_SERIES; report | Wrong evaluator (`∫χ^4=86/27`); corrected β¹²-β¹⁶ as in §1. | Already patched in report/339; keep report excluded. |
| report supports | report LANDING_RG | Missing 60 cube-attached area-10 supports (`36→96`); stale coefficients. | Already reconciled report/028/339. |
| report cert_borel log | report | `published vs corrected` values confirmed; its β-Taylor root `1.206712` and Bessel `1.210645` are the full corrected values (not order-14). | No numeric error; label order16. |
| report evaluator defect | report; earlier working reports/report | Orientation-sign legacy bug real; corrected evaluators agree. | Keep corrected evaluator; legacy values excluded. |

---

## 6. Files and reproducibility (all under `the working archive`)

- `REPORT.md` - this report.
- `fast_fund.c`, `fast_fund` - independent pure-C99 exact SU(2) fundamental matching evaluator (compiled `cc -O3 -o fast_fund fast_fund.c`); used for 433 orbit reps and 64-term case-A expansion.
- `eval_mixed16.py` → `logs/eval_mixed16.log` - exact mixed-spin case A/B amplitudes, exact β⁴-β¹⁶ series checks (all pass).
- `redteam_audit.py` → `logs/redteam_audit.log` - full_16 boundary/connectivity/duplicates, orbit accounting, 433-rep independent evaluation, Borel/majorant recomputation (`ALL REDTEAM AUDIT CHECKS PASSED`).
- `kp_tolerance16.py` → `logs/kp_tolerance16.log` - corrected order-16 KP roots, value table, exact `C_log` checks.
- `explore_caseA.py`, `show_support.py`, `debug_A.py`, `debug_area10.py` - support decoding/classification diagnostics.
- `check_snv3.py` → `logs/check_snv3.log` - cross-check vs report `sn_v3` (weight-14 support `1/2048`; moments).
- `check_w29_cheb.py` → `logs/check_w29_cheb.log` - read-only report `spin_eval` exact Chebyshev confirmation (`1/648`, `1/2048`).
- `test_fast_fund.py` - basic evaluator checks vs `spinint_fixed`.

**Bottom line:** exact β¹⁶ series is now fully certified (`−3427667/11415217766400`), area-16/orbit tables are reconciled with exact 52-orbit / 1,976-support error counts, evaluators agree after fixing the legacy orientation bug, and Borel/tolerance audits are tightened. Actual 4D SU(2) Wilson physics and the Clay mass gap remain `OPEN`; no top-tier/a candidate result or actual-Wilson claim is made.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
