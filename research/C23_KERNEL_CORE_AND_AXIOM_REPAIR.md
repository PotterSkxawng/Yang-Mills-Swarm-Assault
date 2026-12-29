# Independent kernel-checked C23 rational core, false-theorem counterexample, and kernel repair of the earlier report finite core

## Integrator card

- **Exact claims / labels:**
  1. **`PROVED` (kernel-checked finite rational/integer algebra).** Fresh independent Lean 4 module `C23Core.lean` (`import Init` only; pinned `leanprover/lean4:v4.37.0-rc2`; compile EXIT=0) proves **34 theorems**: 25 depend only on `{propext, Classical.choice, Quot.sound}`, 9 depend on no axioms, **0 non-standard axioms**; static comment/string-aware scan finds **0** code occurrences of `sorry`, `admit`, custom `axiom`, `native_decide`, `implemented_by`, `extern`, `unsafe`, `opaque`, `partial`. Coverage: sharp `/4` vs lossy `/16` threshold at `(2,0)`; seam polynomial `W_actual - 16 R_w = 72 n^2 - 200 n + 143 = 72(n-25/18)^2 + 37/9 > 0` for all rational `n`; exact row values `(47,1535,7439,20831,44783)`; Krawtchouk trace `1040 = 16 R_w(4)`; pair-certificate numerator nonnegativity; aligned ratios `1/11, 4/21, 9/34` and `1/9 > 1/11`; `beta^16` split, area-16 sum `15007/4096`, Borel cumulative `-8372560`, area-only `-8350288`, `(1/16)^4 != 1/16384`; tower calibration `=3` and `M=0` identity; four threshold-ladder ratios and bridge constants.
  2. **`COUNTEREXAMPLE` (to a sha256-locked candidate-core snapshot) + C23-L7 unverifiable-artifact exposure.** Snapshot `evidence/earlier report.lean` (sha256 `3754cb8db246c5a1da1eb0511f27cdc63cf61d68964af556233ed6b3d827dbef`, captured 2026-12-24 around 04:47 UTC) failed to compile with **12 error diagnostics** (EXIT=1; reproduced in `evidence/earlier report.log`) and contains the **false theorem** `seam_row_4_eq_trace : Wactual 4 = 16 * Rw 4`, i.e. `1535 = 1040` (false; exact gap `495`). Its Lean error at line 105 is literally "`decide` proved that the proposition `1535 = 1040` is false". It also contains two **vacuous tautologies** `series_beta4 : 1/128 = 1/128` and `series_beta6 : (-1)/768 = (-1)/768`, which assert nothing about series coefficients, and had no report or axiom audit at snapshot time. Note: the originating Wave-40 slot concurrently revised its core after this snapshot (live file sha256 `3b184195...` with its own report); the counterexample and artifact label apply strictly to the locked snapshot, not to the later revision. Our independent core confirms all rational constants without reusing that file.
  3. **`PROVED` (kernel-only repair of earlier report).** `earlier report.lean` keeps all theorem names and statements of the public `lean/earlier report.lean` and replaces the 3 `native_decide` proofs by kernel `decide`: compile EXIT=0; **7 theorems, 6 axiom-free, 1 standard-axiom** (`cubeFamily_F_even`), **0 non-standard**; the three former `native_decide` theorems `tripled_cube_counterexample_B`, `cubeFamily_k4`, `cubeFamily_k5_k7` now **depend on no axioms** (previously on local `*_native.native_decide.ax_1_1` trust axioms). Also adds the previously missing `#print axioms link_cube_count_12` (the original public file audited 6 of 7 theorems). Public tree unedited; drop-in patch supplied. `link_cube_count_12` remains the trivial arithmetic identity flagged by earlier fidelity audits; this repair does not change statement fidelity.
  4. **`ERRATA` (Wave-38 gate report headline count off by +1).** The Wave-38 clean-room Lean verification gate report states "1,695 declarations audited (1,232 theorems/lemmas + 464 defs)"; `1,232 + 464 = 1,696 != 1,695`. The axiom-bucket breakdown is internally consistent: `1,508 + 184 + 3 = 1,695`. One type count or the total is off by one; no theorem is affected.
  5. **`PROVED` (exact replay with tamper controls).** `verify_exact.py` (pure Python 3 stdlib, exact `Fraction`/`Int`) passes **79 PASS / 0 FAIL**, covering every rational/integer claim above, the false-theorem counterexample, earlier report numbers, the Wave-38 gate count arithmetic, and three corruption controls.
- **Scope:** finite exact rational/integer algebra, finite kernel arithmetic, static/axiom audit. No transcendental constant (`delta`, `Phi_MAC`, `Phi_*`, roots) and no analytic/limit statement is formalized here. **Nothing here is an actual 4D SU(2) Wilson theorem; all actual-Wilson targets remain `OPEN`.**
- **Constants:** `K1*(2,0)=1/2`, lossy `1/8`; `W_actual(2,4,6,8,10)=(47,1535,7439,20831,44783)`; `R_w(4)=65`, `16R_w(4)=1040`, row-minus-trace `495`; `beta^16 = -4103867/11415217766400 + 161/2717908992 = -3427667/11415217766400`; area-16 `15007/4096`; Borel `-8372560` / area `-8350288`; `(1/16)^4 = 1/65536 != 1/16384`; tower calibration `3`; `2/137 - 17/4097 = 345/33017 > 0`; `15*(2/2055) = 2/137`; CB1 budgets `1/16781312` and `4093/274945015808`; earlier report `12*2^12=49152 > 3*5^5`, `12*(6*3*2^5)*6^12 = 15045919506432 > 3*5^17`, `cubeFamily 4 = 20446719959719867318272 > 3*5^23`.
- **Files:** `CLAIM.md`, `REPORT.md`; `C23Core.lean`; `earlier report.lean`; `verify_exact.py` -> `verify_exact.log`; `lean_audit.py` -> `lean_audit.log`; `lean_C23Core.log`; `lean_W38_117_decide.log`; `lean_timing.log`; `lean_timing_W38_117.log`; `lean_version.log`; `evidence/earlier report.lean`; `evidence/earlier report.log`; `SHA256SUMS`.
- **One-line public summary:** An independent kernel-checked Lean 4 core certifies 34 exact rational/integer identities of the certification ledger with only standard axioms, exposes a false seam-equality theorem and two vacuous tautologies in a locked earlier candidate snapshot, eliminates the three `native_decide` trust axioms of the earlier report finite core by kernel `decide`, and flags a one-off headline count in the Wave-38 gate report.
- **Opening exploited:** a broken earlier Wave-40 C23 Lean candidate core (non-compiling at snapshot, false `seam_row_4_eq_trace`, vacuous `series_beta4`/`series_beta6`, no report or axiom audit) plus the earlier report `native_decide` public-policy exception and the Wave-38 gate headline-count inconsistency.
- **Ledger item moved:** **C23-L2** (independent kernel-checked C23 rational/algebraic core; earlier report non-standard trust axioms eliminated by kernel `decide`), **C23-L7** (sha256-locked unverifiable/false artifact exposed; original earlier report audited only 6/7 theorems), **C23-L1** (79-check exact replay with tamper controls), supporting **C23-L6** (Wave-38 gate count erratum; earlier report policy patch) and **C23-L3** (statement-fidelity table and vacuity flags). Broader earlier working reports core coverage and C23-L8 final verdict remain with the Chief; actual 4D SU(2) Wilson stays `OPEN`.

---

## 1. Opening -> result -> ledger change

| Opening / seed | Result delivered here | Ledger status change |
|---|---|---|
| The locked Wave-40 C23 candidate snapshot `3754cb8d...` fails to compile and asserts a false seam equality `Wactual 4 = 16*Rw 4` (`1535 = 1040`); earlier report uses 3 `native_decide` proofs; the Wave-38 gate headline type counts sum to 1,696 vs 1,695 declarations. | Fresh 34-theorem `import Init` kernel core `C23Core.lean` (0 bad axioms); formal kernel refutation of the false equality and true gap `495`; kernel `decide` repair of earlier report (7/7 audited, 3 trust axioms gone); locked snapshot evidence; 79-check exact replay; Wave-38 gate erratum. | C23-L2 canonical core independent PASS + trust-axiom exception closed; C23-L7 snapshot artifact exposed with hash/witness; C23-L1 replay PASS; C23-L6 erratum filed. Broader C23-L2/C23-L8 remain with the Chief; actual Wilson `OPEN`. |

No actual 4D SU(2) Wilson statement is proved, strengthened, or implied. All results concern exact finite algebra and kernel/static audits.

---

## 2. Independent kernel-checked core `C23Core.lean` (`PROVED`, finite exact algebra)

- **Build:** `~/.elan/toolchains/leanprover--lean4---v4.37.0-rc2/bin/lean C23Core.lean` -> `EXIT=0`; raw transcript `lean_C23Core.log` (34 `#print axioms` lines + `EXIT=0`); wall 79 s on first cold run (`lean_timing.log`).
- **Axiom audit (`lean_audit.py`, 24 PASS / 0 FAIL; `lean_audit.log`):** all 34 top-level theorems have a `#print axioms` line; 25 depend on `[propext, Classical.choice, Quot.sound]`, 9 depend on none, 0 contain `sorryAx` or any local/compiler-trust axiom. The 9 axiom-free theorems: `seam_row_values`, `Rw_4`, `seam_trace_at_4`, `krawtchouk_trace_at_4`, `seam_row_4_minus_trace`, `seam_row_4_gt_trace`, `seam_row_4_eq_trace_false`, `borel_cumulative_16`, `borel_area_cumulative`.
- **Static scan:** comment/string-aware lexer finds 0 code occurrences of the banned tokens and 0 custom `axiom` declarations in both repaired Lean files. Corruption controls: planted `by native_decide`, `axiom cheat`, `by sorry` are flagged; the same words inside line comments, nested block comments, or string literals are ignored.
- **Repairs relative to the locked candidate snapshot:**
  1. `rat_sq_nonneg (x : Rat) : 0 <= x^2` proved in `Init` from `Rat.le_total`, `Rat.neg_le_neg`, `Rat.pow_nonneg`, `Rat.neg_mul`, `Rat.mul_neg`, `Rat.neg_neg` (the snapshot referenced unavailable `mul_self_nonneg`/`mul_nonneg`, which are `Rat.mul_nonneg` in core).
  2. `seam_difference_positive` now rewrites `seam_difference` then `seam_completed_square`, uses `rat_sq_nonneg` and `Rat.mul_nonneg`, and closes linearly.
  3. Numeric seam evaluations are stated over `Int` (`WactualI`, `RwI`) so kernel `decide` reduces them; `Rat` numerals with `decide` get stuck in `Rat.normalize`.
  4. `pair_certificate_nonneg` is assembled from `Rat.mul_nonneg`, `Rat.pow_nonneg`, `Rat.add_nonneg`, and `rat_sq_nonneg`; no unavailable lemma names.
  5. The **false** snapshot theorem `seam_row_4_eq_trace : Wactual 4 = 16*Rw 4` is replaced by three true kernel facts: `seam_row_4_minus_trace : WactualI 4 - 16*RwI 4 = 495`, `seam_row_4_gt_trace : WactualI 4 > 16*RwI 4`, and the formal refutation `seam_row_4_eq_trace_false : not (WactualI 4 = 16*RwI 4)`.
  6. The two vacuous tautologies `series_beta4` / `series_beta6` are **removed** and flagged as statement-fidelity defects; genuine non-vacuous series/Borel content retained is `beta16_split`, `area16_sum`, `borel_cumulative_16`, `borel_area_cumulative`, `sixteenth_power_ne`.

---

## 3. Counterexample and artifact exposure (locked candidate snapshot)

- **Locked evidence:** `evidence/earlier report.lean`, sha256 `3754cb8db246c5a1da1eb0511f27cdc63cf61d68964af556233ed6b3d827dbef` (snapshot taken before the originating slot's later revision; current live file has sha256 `3b184195...` and its own report, so this is a snapshot verdict, not a claim about the later file).
- **Compile failure at snapshot:** Lean 4.37.0-rc2 returns EXIT=1 with 12 error diagnostics (authoritative transcript `evidence/earlier report.log`): line 74 `rewrite` pattern not found; lines 88/92/96 `decide` stuck on `Rat`; line 105 `decide` proves the proposition `1535 = 1040` is **false**; lines 116/119/123/127 unknown `mul_self_nonneg`/`mul_nonneg`; line 121 `grind` failure; lines 147/149 `decide` stuck on `Rat` tautologies.
- **Exact witness:** `Wactual 4 = 64*64 - 216*16 + 248*4 - 97 = 1535`; `Rw 4 = 4*64 - 18*16 + 28*4 - 15 = 65`; `16*Rw 4 = 1040`; `1535 - 1040 = 495 != 0`. The source constants `W_actual(2,4,6,8,10) = (47,1535,7439,20831,44783)` and Krawtchouk trace `1535 - 4*91 - 6*25 + 4*5 - 1 = 1040` are both correct; the snapshot conflated the row sum `1535` with the collapsed trace `1040`.
- **Vacuity:** snapshot lines 147/149 define `theorem series_beta4 : (1 : Rat) / 128 = (1 : Rat) / 128` and `theorem series_beta6 : (-1 : Rat) / 768 = (-1 : Rat) / 768`. These are reflexive equalities, not formal statements of the `beta^4 = 1/128`, `beta^6 = -1/768` series coefficients; kernel `decide` cannot even reduce them. Flagged as statement-fidelity failure (C23-L3 supporting / C23-L7).

---

## 4. earlier report kernel repair: `native_decide` -> `decide` (`PROVED` finite arithmetic)

- **Original public file:** `lean/earlier report.lean` (sha256 `6704c7bd...`) contains three `by native_decide` proofs (lines 20, 25, 31); its own log records non-standard axioms `tripled_cube_counterexample_B._native.native_decide.ax_1_1`, `cubeFamily_k4._native.native_decide.ax_1_1`, `cubeFamily_k5_k7._native.native_decide.ax_1_1`. It also has 7 theorems but only 6 `#print axioms` lines (no audit line for `link_cube_count_12`).
- **Repair file:** `earlier report.lean` - identical definitions (`fact`, `cubeFamily`, `Lnum`, `Lden`) and identical theorem statements; the three `native_decide` proofs become `by decide`; adds `#print axioms link_cube_count_12`.
- **Result (compiled directly from source, pinned toolchain):** EXIT=0; all 7 `#print axioms` lines parsed: `doubled_cube_counterexample`, `tripled_cube_counterexample_B`, `cubeFamily_k4`, `cubeFamily_k5_k7`, `Ldeg2_values`, `link_cube_count_12` -> **no axioms**; `cubeFamily_F_even` -> `[propext, Classical.choice, Quot.sound]`. Zero non-standard axioms. The three former trust-axiom theorems are now kernel-checked with no axioms.
- **Scope caveat:** theorem names/statements are unchanged, so the pre-existing fidelity caveat that `link_cube_count_12` proves only `12 = 2*(2*3)` (not the geometric cube count) still stands; this patch fixes the axiom-policy violation, not that naming issue. Public tree untouched; the integrator may apply it as a drop-in replacement.

---

## 5. Erratum in the Wave-38 gate report (C23-L1 / C23-L6)

The Wave-38 clean-room Lean verification gate report, line 9, states "1,695 declarations audited (1,232 theorems/lemmas + 464 defs)"; its table (lines 30-35) lists theorems + lemmas 1,232; definitions 464; standard-axiom 1,508; no-axiom 184; non-standard 3.

- `1,232 + 464 = 1,696 != 1,695` (described in the Integrator card as off by +1).
- `1,508 + 184 + 3 = 1,695` (consistent with the total).
- Either the theorem/definition split or the total is off by one; the axiom-bucket accounting and every cited theorem are unaffected. `verify_exact.py` parses the report and checks both sums (`H9-H11`).

---

## 6. Exact replay and corruption controls (`verify_exact.py`)

Run from this directory: `python3 verify_exact.py > verify_exact.log` -> `SUMMARY: 79 PASS / 0 FAIL` (exit 0). Exact model functions use `fractions.Fraction`/`int` only; no floats. Check groups:

| Group | Checks |
|---|---|
| A | `K1*(2,0)=1/2`, lossy `1/8`, 4x ratio, inequality |
| B | `Wactual` at `2,4,6,8,10`; `Rw(4)=65`; `16Rw(4)=1040`; Krawtchouk trace; counterexample `Wactual(4) != 16Rw(4)`; gap `495`; polynomial identity/complete-square coefficients; discriminant `-1184 < 0`; positivity at 6 rationals |
| C | pair-certificate nonnegativity over 64 exact rational grid points; aligned ratios `1/11`, `1/9`, `4/21`, `9/34`; `1/9 > 1/11` |
| D | `beta^16` split; area-16 sum; Borel area/cumulative sums; `(1/16)^4 = 1/65536 != 1/16384` |
| E | tower calibration `3`; `M=0` identity on 3 rational pairs |
| F | four ladder ratios at 3 rational `delta`; `2/137-17/4097 = 345/33017 > 0`; `15*(2/2055)=2/137`; CB1 budgets |
| G | earlier report integer counts `49152 > 3*5^5`; `15045919506432 > 3*5^17`; `cubeFamily 4 = 20446719959719867318272 > 3*5^23`; `k=5,6,7` compare to `3*5^{6k-1}`; `Ldeg2` cross-multiplied values; `F=6k` even |
| H | line-locked artifact checks: snapshot sha256, false theorem presence, vacuous `series_beta4`/`series_beta6` presence, original public earlier report `by native_decide` count `=3`, repaired count `=0`, theorem names retained, Wave-38 gate count parsing and both sum checks |
| I | corruption controls: tampered `beta^16` denominator rejected; tampered tripled-cube count rejected; tampered `Wactual(4)=1040` rejected |

---

## 7. Statement-fidelity table (Lean theorem group -> seed -> scope)

| Lean declarations (`YM.C23Core`) | Seed anchor | Verdict / scope |
|---|---|---|
| `K1star`, `K1lossy`, `sharp_threshold_at_2_0`, `lossy_threshold_at_2_0`, `sharp_threshold_four_times_lossy`, `lossy_misclassifies_boundary` | Wave-38 gate report, sharp `/4` threshold row | `PROVED` exact rational `(2,0)` evaluations and 4x ratio; general analytic closure not formalized |
| `Wactual`, `Rw`, `seam_difference`, `seam_completed_square`, `seam_difference_positive`; `WactualI`, `RwI`, `seam_row_values`, `Rw_4`, `seam_trace_at_4`, `krawtchouk_trace_at_4`, `seam_row_4_minus_trace`, `seam_row_4_gt_trace`, `seam_row_4_eq_trace_false` | Wave-38 gate report seam row; Wave-38 interval audit report seam/Krawtchouk rows | `PROVED`; unifies `T_full`/`W_actual` and `R_cut`/`R_w`; kernel refutes the snapshot's false equality |
| `rat_sq_nonneg`, `pair_certificate_nonneg`, `aligned_ratio_4`, `aligned_ratios_6_8` | Wave-38 gate report pair-certificate row | `PROVED` displayed numerator for `x,y>=0, c>=1` and ratio evaluations; capacity/combinatorial passage and product-Gaussian scope not formalized |
| `beta16_split`, `area16_sum`, `borel_cumulative_16`, `borel_area_cumulative`, `sixteenth_power_ne` | Wave-38 gate report exact-series row; Wave-38 interval audit report series/Borel section | `PROVED` exact rational/integer arithmetic; Bessel-series derivation and convergence not formalized |
| `tower_calibration`, `tower_M0` | Wave-38 gate report dyadic-tower row | `PROVED` exact calibration and `M=0` rational identity; general product inequality/limits not formalized |
| `ratio_K3_2`, `ratio_K5_4`, `ratio_K1`, `ratio_K7_8`, `two_box_margin`, `two_box_margin_exact`, `bridge_threshold_exact`, `cb1_budget_first`, `cb1_budget_second` | Wave-39 flux/twist campaign report threshold ladder; `earlier report.lean:25-90`; Wave-38 interval audit report (`1/16781312`); Wave-40 candidate statement-fidelity table | `PROVED` rational identities for arbitrary rational `delta` with `1+delta != 0`; `delta = exp(1/8192)-1` transcendental not formalized; finite-N algebra only |
| earlier report repair (`doubled_cube_counterexample`, `tripled_cube_counterexample_B`, `cubeFamily_k4`, `cubeFamily_k5_k7`, `Ldeg2_values`, `link_cube_count_12`, `cubeFamily_F_even`) | earlier report report and `certify_core.py` | `PROVED` finite integer arithmetic (1 standard-axiom, 6 axiom-free); `link_cube_count_12` vacuity caveat retained |

Not formalized anywhere above: transcendentals `delta`, `Phi_MAC`, `Phi_*`, roots; analytic/limit theorems; LP duality; actual 4D SU(2) Wilson dynamics. None of these results closes any actual-Wilson target.

---

## 8. Reproduction

```sh
cd <workdir>
~/.elan/toolchains/leanprover--lean4---v4.37.0-rc2/bin/lean C23Core.lean > lean_C23Core.log 2>&1; echo EXIT=$? >> lean_C23Core.log
~/.elan/toolchains/leanprover--lean4---v4.37.0-rc2/bin/lean earlier report.lean > lean_W38_117_decide.log 2>&1; echo EXIT=$? >> lean_W38_117_decide.log
python3 verify_exact.py > verify_exact.log
python3 lean_audit.py > lean_audit.log
```

Expected: both Lean logs end `EXIT=0`; `verify_exact.log` ends `SUMMARY: 79 PASS / 0 FAIL`; `lean_audit.log` ends `SUMMARY: 24 PASS / 0 FAIL` (34/34 C23Core theorems audited, 9 axiom-free / 25 standard / 0 bad; 7/7 earlier report theorems audited, 6 axiom-free / 1 standard / 0 bad).

## 9. Labels

- `PROVED` (kernel-checked finite rational/integer algebra): `C23Core.lean` 34 theorems, standard axioms only or none, 0 bad; `earlier report.lean` kernel-only arithmetic repair 7 theorems, 3 trust axioms eliminated.
- `PROVED` (exact computation / static audit): 79/79 exact replay checks; 24/24 Lean audit checks.
- `COUNTEREXAMPLE`: locked snapshot theorem `seam_row_4_eq_trace` (`1535 = 1040` false, gap 495); snapshot 12 compile errors; vacuous `series_beta4`/`series_beta6`.
- `ERRATA`: Wave-38 gate type-count total off by one (`1,232 + 464 = 1,696` vs `1,695`); original public earlier report audit coverage 6/7; `native_decide` policy exception patched in workspace file.
- `OPEN`: all actual 4D SU(2) Wilson statements (including `X_cont < 1/8192`, mass gap, existence, Clay); transcendental/analytic formalization; broader earlier working reports core coverage and C23-L8 final verdict (Chief).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
