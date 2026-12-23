# report - R2 Referee/Replication: Opening 10 (Exact series and spin-network enumeration)

**Slot:** report (R2 Referee/Replication) · **Date:** 2026-12-23
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`. No continuum, actual-Wilson, H2, or mass-gap claim is made; all results are exact finite-support strong-coupling character-series and finite-algebra statements unless labelled otherwise.

---

## 0. Verdict card (at a glance)

1. **`PROVED` - full β¹⁶ coarse-activity coefficient resolved (closes report's `OPEN`).** Re-evaluating the two mixed-spin cost-16 families with three independent exact evaluators (exact S³-moment tensor contraction; orientation-correct generalized pairing-loop DSU; report compiled `spin_eval`) confirms every support amplitude in report's two families:
   - **Case A** (area 10; six spin-1 faces + four half faces + boundary): all **80** supports have amplitude **1/648**; orbit-weighted sum `10/81`; β¹⁶ contribution `5/169869312`.
   - **Case B** (area 14; one spin-3/2 face + thirteen half faces + boundary): all **24** supports have amplitude **1/2048**; orbit-weighted sum `3/256`; β¹⁶ contribution `1/33554432`.
   Together these give mixed β¹⁶ contribution `161/2717908992`. Adding the corrected all-half β¹⁶ coefficient `-4103867/11415217766400` gives the exact full coefficient
   \[
   \boxed{\ E_{c1}(\beta)=\frac{\beta^4}{128}-\frac{\beta^6}{768}+\frac{\beta^8}{1536}
   +\frac{509\beta^{10}}{1105920}-\frac{165277\beta^{12}}{849346560}
   +\frac{1515833\beta^{14}}{11890851840}
   -\frac{3427667\beta^{16}}{11415217766400}+O(\beta^{18})\ }
   \]
   **`PROVED` formal Taylor coefficient** (all-half distribution replicated independently; mixed amplitudes exact; no higher-spin or other cost-16 family exists).
2. **`PROVED` / `COUNTEREXAMPLE` (to report arithmetic) - all-half area-4..16 enumeration replicated independently.** Using our generalized orientation-correct `sn_v3` evaluator on all 433 orbit representatives of report's orbit table: all amplitudes match the corrected earlier working reports values and **52** orbit representatives mismatch report (1 at area 12, 11 at area 14, 40 at area 16). Area sums: `1/8, 1/8, 21/32, 77/512, 89/64, 15007/4096`; area-16 distribution `7160×(1/32768)+3136×(1/8192)+6272×(1/2048)`; total 16568 supports. Four spot rows (including one mismatch per area 12/14/16) verified by the independent exact S³-moment tensor evaluator.
3. **`PROVED` (arithmetic) / `NUMERICAL` (asymptotics) - Borel singularity and tolerance audit replicated and sharpened.** earlier working reports Borel claims reproduce exactly: every finite graph term has nearest Borel singularity at `t=2` (exact hypergeometric branch point), no singularity in `|t|<2`; exact scaled leading-log targets `16/π, 512/π, 13440/π, 14784/π, 637952/π, 11520/π, 10752/π` (cumulative corrected through cost 16: `-688976/π`); `E_80/E_90`, `t_est(80)` (`1.9877-1.9975` bulk, `1.9768/1.9842` mixed), integer-only subleading limits `-16/π, -48/π, -69984/π`, and hypergeometric limits `(-1)^ν/π`. The fine-animal majorant `20 e_rat w_up(β)<1` is certified in exact rational arithmetic at `β=91/5000` (`0.996227898…`) and at the clean rational `β=4567/250000=0.018268` (`0.999975496…` with `e_rat=27183/10000`; `0.999968811…` with tighter `e_rat=271828182845905/10^14`), while `β=18269/10^6` fails (`1.000030609…`). Exact-rational bisection edge: `β_c=0.018268444610…` (`e_rat=2.7183`) / `0.018268565905…` (tighter e); hence the rigorous convergence window is sharpened to **β≤0.018268566** (clean certificate β≤0.018268).
4. **`PROVED` - reconciliation of report vs report and prior errata.** report's all-half β¹⁶ value `-4103867/11415217766400` and its "full β¹⁶ OPEN" label were correct as of its report; the `OPEN` is now closed by exact mixed-amplitude evaluation. **report's illustrative addition of report's `spin_eval2` values `612010/531441` and `263/2304` is invalid** (those are the buggy report values; using them flips the β¹⁶ sign to `+5126635471/24965081255116800`, a `COUNTEREXAMPLE` to that illustrative combination). The true mixed contribution is `+161/2717908992`, leaving the coefficient negative `-3427667/11415217766400`. Corrected `β_eff` through β¹⁴ matches report (`1/64, -1/384, 1/768, 509/552960, -330419/849346560, 3030721/11890851840`). KP roots reconcile by order: order-14 Taylor `1.206637411` (report), order-16 full Taylor `1.206712010` (report), order-14 Bessel `1.217070194`, order-16 all-half Bessel `1.210651917`, order-16 full corrected Bessel `1.210644709`, old-wrong-mixed illustrative `1.210583298`.
5. **`PROVED` finite / `OPEN` actual-Wilson:** no actual-Wilson `(BL)`, H2, continuum, or mass-gap statement follows. Full-resummation cancellation of the `t=2` Borel singularity remains `OPEN` (positive completion `CONJECTURE` only). report's global sign question (`I_β(A)<0` on some lattice-realizable support) and report's `4⁴` re-enumeration remain `OPEN`.

---

## 1. Exact mixed-spin cost-16 amplitudes (resolving β¹⁶)

### 1.1 Reconstruction of families (exact)
From report `full_14.txt` support IDs decoded with report `bl_common.id2p`, and the report patch/pattern rules (`patches`, `allowed_patterns`, `labels_from_pattern`), we reconstruct exactly **80 case-A supports** (area 10, 4 fixed half faces + 6 free spin-1 faces) and **24 case-B supports** (area 14, 13 half faces + one free spin-3/2 face). Representative IDs coincide with those used by report's Monte Carlo (`cases_reconstructed.json`).

### 1.2 Symmetry reduction
Under the 64-element lattice symmetry group preserving the coarse 2×2 boundary loop (D4 in the base plane × signed swaps of the two transverse coordinates), the supports split into:
- Case A: **3 orbits** of sizes 16, 32, 32 (total 80);
- Case B: **2 orbits** of sizes 16, 8 (total 24).
Because Haar integration and SU(2) characters are invariant under lattice automorphisms (and χ_j(U^{-1})=χ_j(U)), the orbit amplitudes determine all support amplitudes.

### 1.3 Three independent exact evaluators
1. **Exact S³-moment tensor contraction (`code/exact_link.py`, `code/tensor_contract.py`)** - independent of all prior pairing evaluators. Fundamental `U(q)` on the unit quaternion S³; spin-j = Sym^{2j} of fundamental in the unnormalized monomial basis; link Haar tensors integrated term-by-term using exact rational S³ moments `∫ q^{2m} = ∏(2m_i)!/(4^{m_i}m_i!)/(M+1)!`; variable elimination in exact `Fraction` arithmetic. Validation: `∫χ_{1/2}⁴=2`, `∫χ_1²=∫χ_{3/2}²=1`, `∫χ_1χ_{3/2}=0`, `∫χ_{1/2}⁶=5`, cube half `1/16`, cube spin-1 `1/81`, area-4 support `1/8`.
2. **Orientation-correct pairing-loop DSU (`code/sn_v3.py` generalized from report; `code/mixed_eval.py`)** - Chebyshev expansion `χ_1=t²−1`, `χ_{3/2}=t³−2t` (`t=χ_{1/2}`) into fundamental loops with rollback Z₄ potentials, generalized to the 8-link boundary loop and explicit step signs; validation reproduces the 433-orbit table and all spot checks. On case B it evaluates both orbit reps directly (`1/2048`); on case A its Chebyshev masks give `±1/8` for all 63 proper subsets (alternating sum `-1/8`), consistent with all-six doubled term `41/324`.
3. **report compiled C `spin_eval`** - pre-existing exact `__int128` evaluator, verified `∫χ_{1/2}⁴=2`; run on the five orbit representatives for cross-check; agrees with TC and DSU wherever both were run.

### 1.4 Results (exact Fractions)
| family | support count | orbit sizes | representative amplitude | expected |
|---|---:|---|---:|---:|
| A (area 10, six spin-1) | 80 | 16, 32, 32 | `1/648` (all 3 reps; TC = report C) | `1/648` |
| B (area 14, one spin-3/2) | 24 | 16, 8 | `1/2048` (both reps; TC = DSU = report C) | `1/2048` |

Additional report numerical evidence existed (20M-sample MC `0.00161587±2.29e-4` vs `1/648`, `z=+0.32`; `0.00085766±2.36e-4` and `0.00043238±2.20e-4` vs `1/2048`), but the results here are **exact**, not MC (`PROVED` finite).

### 1.5 Exact series recomputation (`code/series_check.py`, `code/errata_series.py`)
Using exact rational Bessel series `t_j=(2j+1)I_{2j+1}/I_1` through order 16:
- all-half β¹⁶: `-4103867/11415217766400` (`PROVED` after independent all-half replication);
- mixed A β¹⁶: `5/169869312`; mixed B β¹⁶: `1/33554432`; mixed total `161/2717908992`;
- full β¹⁶: `-3427667/11415217766400` (matches report's corrected value; **`PROVED`**).
- Old report full β¹⁶ `-10111943129/24965081255116800` is `COUNTEREXAMPLE` to published arithmetic; difference `1868311/17832200896512`.

---

## 2. All-half area-4..16 replication (`code/allhalf_verify.py`)

- Re-evaluated all **433** orbit representatives of `the working archive` with our generalized orientation-correct `sn_v3`. Runtime ~2.5 s; log `logs/allhalf_verify.log`.
- **52 mismatching orbit reps**: by area `{12: 1, 14: 11, 16: 40}`; amplitudes and old sums match report's table (`allhalf_mismatches.csv`).
- Corrected sums/distributions:
  - area 4: `1×1/8`, sum `1/8`;
  - area 8: `16×1/128`, sum `1/8`;
  - area 10: `16×1/512 + 80×1/128`, sum `21/32`;
  - area 12: `308×1/2048`, sum `77/512` (old `235/1536`);
  - area 14: `800×1/8192 + 2600×1/2048 + 24×1/1024`, sum `89/64` (old `1651/1152`);
  - area 16: `7160×1/32768 + 3136×1/8192 + 6272×1/2048`, sum `15007/4096` (old `137023/36864`).
- Independent exact S³-moment tensor-contraction spot checks: area-12 mismatch `1/2048`, area-14 mismatch `1/1024`, two area-16 rows `1/8192`; all match (`TC SPOT CHECKS: True`).

---

## 3. Borel singularity / tolerance audit (`code/borel_audit.py`)

All outputs reproduce report `cert_borel.log` to quoted precision (`logs/borel_audit.log`):
- exact series `R=I2/I1`, `Q=I3/I1`, `Q3=I4/I1`; `E_k=k 2^k c_k/k!`; `t_est(80)` bulk `1.987668-1.997509`, mixed A `1.976785`, B `1.984184`;
- scaled `E_80/E_90`: bulk `4.6263/4.6771` (2R⁴), `126.9749/130.6181` (32R⁸), `3087.1900/3203.3733` (672R¹⁰), `3145.6135/3292.2907` (616R¹²), `125743.0022/132744.1023` (22784R¹⁴); mixed A `1516.2785/1679.0327`, B `1843.0635/1975.9347`; exact targets `16/π, 512/π, 13440/π, 14784/π, 637952/π, 11520/π, 10752/π`;
- cumulative corrected leading-log coefficient through cost 16: `-(16+512+13440+14784+637952+11520+10752)/π = -688976/π`;
- integer-only subleading `k E_k` limits `-16/π`, `-48/π`, `-69984/π` reproduced at k=80,90 (`-5.2589→-5.0930`, `-15.7768→-15.2789`, `-13706.75/-14489.27→-22276.60`); hypergeometric `ν=1..4` limits `(-1)^ν/π` reproduced to 4 decimals;
- exact rational majorant: at `β=91/5000`, `20 e_rat w_up = 21683825455006825824936489042258946220677719664878429517898078009 / 21765928754496093750000000000000000000000000000000000000000000000 = 0.996227898179 < 1`; at `β=4567/250000=0.018268`, exact value `0.999975496153 <1` (e_rat 2.7183) and `0.999968811425 <1` (tight e bound); at `β=18269/10^6`, `1.000030609303 >1` fails;
- exact-rational bisection window edge (`tables/borel_window_cert.json`): `[0.018268444610, 0.018268444610]` with `e_rat=27183/10000`; `[0.018268565905, 0.018268565905]` with `e_rat=271828182845905/10^14`. Sharpened rigorous statement: `β≤0.018268566` (clean rational certificate `β≤4567/250000=0.018268`).
- No `t<2` Borel singularity arises in any finite graph term; full-resummation cancellation of `t=2` remains `OPEN` (cf. earlier working reports).
- `QUOTE`/not independently re-run here: report's Rouché-certified finite-torus truncated-`Z_k` roots and Padé poles (`R=1.62±0.04`, `β≈2.2` pseudo-threshold warning) and `BOREL_SADDLES` coefficient matrices; their conclusions remain conditional on report's scripts/logs and are not used for any new claim here. Constant abelian flux formula `L^4(1−cos(2π/L²))` gives `19.486840, 19.723360, 19.738218, 19.739147` for L=4,8,16,32 (`PROVED` arithmetic, consistent with report log).

---

## 4. Reconciliation / errata ledger

| item | old / competing statement | resolution (this slot) | label |
|---|---|---|---|
| report all-half areas 12/14/16 | `235/1536`, `1651/1152`, `137023/36864` | `77/512`, `89/64`, `15007/4096`; 52/433 orbit mismatches; replicated independently | `PROVED` corrected; old `COUNTEREXAMPLE` |
| report mixed cost-16 A | `612010/531441` | correct `10/81` (80×1/648); exact all 3 orbit reps | `PROVED`; old `COUNTEREXAMPLE` |
| report mixed cost-16 B | `263/2304` | correct `3/256` (24×1/2048); exact both orbit reps | `PROVED`; old `COUNTEREXAMPLE` |
| report β¹², β¹⁴ | `-164737/849346560`, `1542923/11890851840` | `-165277/849346560`, `1515833/11890851840` | `PROVED` |
| report β¹⁶ | `-10111943129/24965081255116800` | `-3427667/11415217766400` | `PROVED` corrected; old `COUNTEREXAMPLE` |
| report β¹⁶ | `-3427667/11415217766400` (supported by MC/quaternion numeric check) | exact verification of both mixed families upgrades to `PROVED` | `PROVED` |
| report β¹⁶ | all-half `-4103867/11415217766400`; full β¹⁶ `OPEN`; illustrative old higher-spin addition flips sign | all-half correct; full closed `-3427667/11415217766400`; old higher-spin values invalid | `PROVED`; report OPEN resolved |
| KP roots | old 1.210242 / 1.206276; competing 1.206637 vs 1.206712 | order-14 Taylor `1.206637411`; order-16 full Taylor `1.206712010`; order-14 Bessel `1.217070194`; order-16 full Bessel `1.210644709` (all-half only `1.210651917`) | `NUMERICAL` |
| report `β_eff` | old `β10=11/4423680`, `β12=-3277/849346560` etc. | corrected `β_eff` through β¹⁴ matches report (`509/552960`, `-330419/849346560`, `3030721/11890851840`) | `PROVED` formal |
| earlier working reports majorant | `0.0182`; report `0.01826`; report edge `0.018268445` | exact certificate at `4567/250000=0.018268`; sharpened window `β≤0.018268566`; edge `0.018268444610`/`0.018268565905` | `PROVED` arithmetic |
| report seam-sign audit | legacy pairing-loop defect `∫χ⁴=86/27` | consistent with our generalized orientation-correct `sn_v3`; used for all amplitude replication; report global negative-support question remains | `PROVED` finite / `OPEN` global |
| report BL trial `Q2=23/48`, `Q4lead=19/432`, staircase `5/24` | report Gram correction `5/16`, `1/64`, `1/8` | read/accepted as report finite cell arithmetic; **not independently re-enumerated** in this slot | `QUOTE`/`PROVED-CONDITIONAL` |

### 4.1 KP root reconciliation detail (`logs/errata_series.log`)
- Taylor order 14 (exact through β¹⁴): `1.206637411` (report's value; old report intermediate `1.206637` rounded).
- Taylor order 16 (full corrected, including exact mixed): `1.206712010` (report's `1.206712`; old BL 1.206276).
- Bessel order 14 (exact through β¹⁴): `1.217070194` (both earlier working reports; old 1.216786).
- Bessel order 16 all-half only: `1.210651917` (report).
- Bessel order 16 full corrected: `1.210644709` (report's `1.210645`; old 1.210242).
- Bessel order 16 with old wrong mixed: `1.210583298` (illustrative report).

---

## 5. report external survey integration (statement fidelity / calibration)

- report's verified external table (fetched 2026-12-23 04:20Z) reports Clay status "Unsolved"; an external public claim Oct package (`yang-mills-group/YM` pin `319ecd5274241200b27bb5b143a59133fd670ea6`, Apache-2.0), Alpöge-Sussman (`Yang--Mills-LLM-experiment`, cite-only no licence), Shoal issues #8/#11, KITP statements, and 2026 formalization/conditional-gap work all concern existence/conditional reductions and **none supplies a 4D weak-coupling mass-gap estimate or an external exact-series comparator for this Opening 10 finite series**. Our exact finite-series/certificate results stand independently and do not alter-and are not altered by-those external statuses. External strong-coupling/LSI/purity constants and `bharathsrivats/fisher-lorentz-formalization` area-law Lean templates (Apache-2.0; not weak-coupling) remain context/calibration only.
- Statement-fidelity controls (Shoal #8 mode-separated reruns, #11 statement table, free-field control `YangMills.JointExistence`, shoal issue #8/#11 caveats) reinforce the need to label all finite/lattice/toy results separately from actual 4D SU(2) Wilson theorems; no external result is cited as a proof here. Alpöge-Sussman remains cite-only (no files copied).

---

## 6. Explicit OPEN items

1. Actual 4D SU(2) Wilson `(BL)`/H2/coarse-action membership/continuum mass gap: **OPEN**; nothing in this slot touches it.
2. Full resummation of the infinite graph series and possible cancellation of the `t=2` Borel singularity: **OPEN** (`CONJECTURE` for a positive completion).
3. Non-perturbative remainder/tail bounds beyond the fine-animal majorant: **OPEN** (rigorous convergence window remains `β≤0.018268566` vs crossover `β=O(1)`).
4. report global sign question: existence of lattice-realizable support with `I_β(A)<0`: **OPEN** (abstract F=2 negatives stay `COUNTEREXAMPLE`; actual lattice 2⁴ checks through weight 10 positive).
5. report's `4⁴` closed-support re-enumeration (309/3408 counts) and `BOREL_SADDLES` independent rerun: **OPEN** here (`QUOTE` earlier working reports); Rouché finite-torus roots/Padé poles not rerun independently here (`NUMERICAL`/`QUOTE`).
6. report BL trial corrections (`Q2`, `Q4lead`, staircase) independently re-derived in this slot: **OPEN** (accepted as `PROVED-CONDITIONAL` on report cell arithmetic; they do not affect the corrected `E_c1` series or β¹⁶).
7. Higher-order cost-18+ series and support enumeration: **OPEN** (no new calculation attempted).

---

## 7. Files and reproducibility (all under `the working archive`)

- `REPORT.md` - this report.
- `code/series_check.py`, `code/errata_series.py` - exact rational series, mixed contributions, β_eff, KP roots (`logs/errata_series.log`).
- `code/recon_cases.py`, `code/analyze_support.py`, `code/sym_orbits_cases.py` - case A/B reconstruction, structure, 64-symmetry orbit partition; outputs `tables/cases_reconstructed.json`.
- `code/exact_link.py`, `code/tensor_contract.py` - independent exact S³-moment link tensors and tensor-network contraction.
- `code/mixed_eval.py`, `code/sn_v3.py` - generalized orientation-correct pairing-loop DSU + Chebyshev expansion (sn_v3 lineage report; gram_eval copy from report lineage used in earlier sanity tests only).
- `code/eval_cases_final.py`, `code/crosscheck_w29.py`, `code/test_sn.py`, `code/test_rep.py`, `code/test_join.py`, `code/debug_contract.py`, `code/debug2.py` - orbit-rep exact evaluations (TC/DSU/report C), evaluator validations; outputs `tables/cases_final_results.json`, `logs/cases_final.log`, `logs/crosscheck_w29.log`.
- `code/allhalf_verify.py` - 433-orbit all-half replication + exact S³-moment spot checks; outputs `tables/allhalf_verify.json`, `tables/allhalf_mismatches.csv`, `logs/allhalf_verify.log`.
- `code/borel_audit.py` - Borel/asymptotics/majorant replication and exact window bisection; outputs `tables/borel_window_cert.json`, `logs/borel_audit.log`.
- Logs also include `logs/timing_terms.log` (case-A Chebyshev mask diagnostics: proper-subset terms ±1/8, total nonzero only via all-six term).

**Bottom line.** Opening 10's strongest current result - the exact coarse-activity series through β¹⁶ and the area-4..16 spin-network support/amplitude enumeration - passes independent replication. The previously `OPEN` full β¹⁶ coefficient is now `PROVED`: `-3427667/11415217766400`. All prior earlier working reports arithmetic reconciles; the only substantive correction to report is that its illustrative old `spin_eval2` mixed amplitudes must not be used (they flip the β¹⁶ sign); exact mixed amplitudes are `1/648` (80 supports) and `1/2048` (24 supports). The Borel `t=2` singularity, cumulative `-688976/π` leading-log coefficient, and exact majorant window (`β≤4567/250000=0.018268`; edge `0.018268566` with tight e) are confirmed. No actual-Wilson, H2, or mass-gap claim is made; all such routes remain `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
