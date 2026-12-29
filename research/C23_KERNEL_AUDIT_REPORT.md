# Independent kernel certification of the C23 rational/algebraic core, per-declaration axiom audit, and clean-room replay of the strongest earlier working reports cores

## Integrator card

- **Exact claims / labels:**
  1. **PROVED (fresh kernel-checked module, 51 declarations).** `C23Core.lean` (`import Init` only; no Mathlib, no `sorry`, no custom `axiom`, no `native_decide`, no `unsafe`) defines 5 objects and proves **46 theorems** covering: the sharp `/4` vs lossy `/16` threshold (`K1star 2 0 = 1/2`, `K1lossy 2 0 = 1/8`, `K1star = 4 K1lossy`, general `K1star n0 a = 4 K1lossy n0 a` for `a != -1`, and the explicit witness `1/4`); the seam polynomial identity `W_actual - 16 R_w = 72 n^2 - 200 n + 143 = 72 (n - 25/18)^2 + 37/9 > 0`, row table `(47,1535,7439,20831,44783)`, `R_w(4)=65`, `16 R_w(4)=1040`, Krawtchouk trace `1535 + 4(-91) + 6(-25) + 4(5) - 1 = 1040`, and the strict inequality `16 R_w(4) = 1040 < 1535 = W_actual(4)`; the full product-Gaussian pair-certificate algebra (`pairNum c x y >= 0`, exact numerator identity, and reduced inequality `c((1+y)/(c+x)+(1+x)/(c+y)) >= 2` for `c>=1, x,y>=0`); aligned ratios `1/11, 4/21, 9/34` and refuted old `1/9 > 1/11`; exact `beta^16` split, area-16 sum, Borel integer sums, and `(1/16)^4 != 1/16384`; shifted dyadic tower calibration `= 3` and general `M=0` identity; all four threshold-ladder rational identities, two-box margin/admissible, bridge threshold, and CB1 budgets.
  2. **PROVED (per-declaration axiom / sorry / native_decide audit).** Under the pinned `leanprover/lean4:v4.37.0-rc2` binary, `AxiomAudit.lean` prints `#print axioms` for all 51 declarations: **48 depend only on a subset of `{propext, Classical.choice, Quot.sound}`, 3 are axiom-free** (`krawtchouk_trace_at_4`, `borel_cumulative_16`, `borel_area_cumulative`), **0 bad axioms, 0 `sorryAx`, 0 `native_decide`/compiler-trust axioms**. A comment/string-aware lexer scan finds 0 code-level occurrences of `sorry`, `admit`, `axiom` declarations, `native_decide`, `unsafe`, `opaque`, `partial`, `implemented_by`, `extern`, `sorryAx`. Core compile exit 0, 0 errors.
  3. **PROVED (independent clean-room replay of the strongest existing rational/algebraic cores).** From fresh copies, every one compiled exit 0 with only standard axioms: **earlier report C15 core** (32 declarations; 32/32 standard); **earlier report C09 core** (6 theorems; 6/6 standard); **earlier report C23 final core** (37 declarations; landed axiom log 37/37 standard; clean recompile exit 0); **earlier report / earlier report Walsh-LP flux/twist core** (`CertData` + `Core` compile exit 0; `Audit.lean` 28/28 standard); **earlier report full `beta^18` series core** (103-theorem module compiles exit 0; 5 key theorems audited standard).
  4. **PROVED (independent exact certificate + corruption controls).** `cert.py` (pure Python 3 stdlib, `fractions.Fraction` only, deterministic) passes **181 / 181 checks, 0 FAIL**, including **46 corruption controls** that reject tampered exact claims, inequalities, series amplitudes, and source tokens. Three mutated copies of the Lean core (tampered `1/2 -> 1/3`, `1535 -> 1553`, `-3427667 -> -3427668`) all fail compilation (exit 1, 1-2 errors each), proving the kernel checks are non-vacuous.
  5. **ERRATUM (stale constant in a seed report; supporting C23-L6/C23-L1).** `the working archive/earlier report/REPORT.md` lines 17, 108, 111 state that the full `beta^18` coefficient is `OPEN` and quote `-2733896513/136982613196800`. That value is only the cost<=16 drop-in contribution; the kernel-checked earlier report series gives full `beta^18 = -5694677477/547930452787200`. The difference is exactly the area-18 amplitude term `(41081/16384) * (t1^18 coeff) = 41081/4294967296`. Corrected statement: partial `beta^18 = -2733896513/136982613196800`; full `beta^18 = -5694677477/547930452787200` (PROVED, kernel-checked).
- **Scope:** exact rational identities, rational inequalities, integer sums, finite calibration arithmetic, and exact finite power-series arithmetic. Transcendental constants (`delta`, `Phi_MAC`, `Phi_*`, roots), analytic limits, LP strong duality, continuum transfer, and **all actual 4D SU(2) Wilson / mass-gap / Clay statements remain OPEN** and are not formalized or claimed here.
- **Constants:** `K1star(2,0)=1/2`, `K1lossy(2,0)=1/8`; `W_actual(2,4,6,8,10)=(47,1535,7439,20831,44783)`; `R_w(4)=65`, `16 R_w(4)=1040`; `beta^16=-3427667/11415217766400 = -4103867/11415217766400 + 161/2717908992`; area-16 `=15007/4096` (16568 supports); full `beta^18=-5694677477/547930452787200`, partial cost<=16 `-2733896513/136982613196800`, area-18 amplitude `41081/16384` (101616 supports); Borel cost<=16 cumulative `-8372560` (area-only `-8350288`), cost<=18 cumulative `-32035216` with area-18 increment `-23662656`; `(1/16)^4=1/65536 != 1/16384`; tower calibration `3`; `2/137-17/4097=345/33017>0`; `15*(2/2055)=2/137`; CB1 budgets `1/16781312`, `4093/274945015808`.
- **Files:** `C23Core.lean` (SHA-256 `9d8002d67e49107854808c67b36ddc33a661dbe6c67c8f28e142343e2181d871`), `AxiomAudit.lean` (`459fdc2bc60b23f5f29e0d360be1facc01e89f9d17e265fe3516cd37575205ae`), `cert.py` (`b0f3d6db7feda2e731eb4a516083002c04a798b29cd351ff64bf3d6ee9e8781c`), `audit_cores.py`, `run_all.sh`, `cert.log`/`cert_stdout.log`/`cert_summary.json`, `audit.log`/`audit_stdout.log`/`audit_summary.json`, `logs/lean_core.log`, `logs/axioms.log`, `logs/lean_W*.log`, `logs/axioms_*.log`, `logs/corrupt_*.log`, `corrupt/`, `cleanroom/`, `REPORT.md`. Public copy: `research/C23_KERNEL_AUDIT/`.
- **One-line public summary:** A fresh 51-declaration Init-only Lean module kernel-checks 46 exact rational/algebraic theorems of the C23 certification ledger with per-declaration axiom audit (standard axioms only, zero `sorry`/`native_decide`), independently replays the earlier report, earlier report, earlier report, earlier report and earlier report cores, and flags a stale "full beta^18 OPEN" claim against the kernel-checked full value, with 181 exact checks and 46 corruption controls.
- **Opening exploited:** at the campaign's 23:25Z snapshot, the Lean kernel-check lane was **OPEN (partial infrastructure only; no landed per-declaration axiom audit)**, even though the strongest rational/algebraic cores existed on disk; there was no single independent clean-room recompile + axiom audit, and a seed report still carried the stale partial `beta^18` claim.
- **Ledger item moved:** **C23-L2** from `OPEN (partial infrastructure)` to **PROVED for the listed cores** (fresh 51-declaration module; clean-room replay and per-declaration axiom audit of earlier report, earlier report, earlier report, earlier report, earlier report); supporting C23-L1/C23-L6/C23-L7 status: exact certificate 181/181 and stale `beta^18` erratum line-locked. All actual-Wilson rows remain `OPEN`.

---

## 1. Opening -> result -> ledger status change

| Opening / seed | Result delivered | Ledger status change |
|---|---|---|
| C23-L2 snapshot: OPEN (partial infrastructure; no landed per-declaration axiom audit) | Fresh `import Init` Lean module (46 thm + 5 defs = 51 declarations) compiled exit 0 under the pinned Lean 4.37.0-rc2 binary; 51/51 declarations `#print axioms`-audited (48 standard-only, 3 axiom-free, 0 bad); 0 banned code tokens | C23-L2 `OPEN -> PROVED` for the listed cores |
| Strongest earlier working reports rational/algebraic cores on disk without one report independent clean-room audit | Clean-room recompile + axiom audit: earlier report (32 standard), earlier report (6 standard), earlier report (37 standard in landed log, exit 0), earlier report Walsh/LP (CertData+Core exit 0, 28 standard), earlier report series (exit 0, 5 audited standard) | Supporting certification for C23-L2; no defect found in these snapshots |
| earlier report report §3 item 3: full `beta^18` OPEN, partial `-2733896513/136982613196800` | Exact series replay reproduces full `beta^18 = -5694677477/547930452787200` (kernel-checked earlier report) and partial `-2733896513/136982613196800`; difference = area-18 amplitude term `41081/4294967296` | C23-L6/C23-L1 supporting **ERRATUM** (stale "full beta^18 OPEN" claim) |

No actual 4D SU(2) Wilson statement is proved, strengthened, or implied. All results are finite exact algebra and exact finite series arithmetic.

## 2. Fresh kernel-checked Lean module (PROVED)

`C23Core.lean` imports only `Init`. Its 46 theorems fall into six groups:

| Group | Theorems (examples) | Exact content |
|---|---|---|
| A. Sharp `/4` threshold | `sharp_threshold_at_2_0`, `lossy_threshold_at_2_0`, `sharp_threshold_four_times_lossy`, `lossy_misclassifies_boundary`, `lossy_witness`, `sharp_eq_four_mul_lossy` | `1/2`, `1/8`, exact 4x ratio, `1/8 != 1/2`, explicit witness `1/4` satisfying sharp but violating lossy, general rational identity for `1+a != 0` |
| B. Seam / Krawtchouk | `seam_difference`, `seam_completed_square`, `seam_difference_positive`, `seam_row_2/4/6/8/10`, `seam_row_values`, `Rw_4`, `seam_trace_at_4`, `krawtchouk_trace_at_4`, `seam_row4_gt_trace`, `seam_row4_ne_trace` | symbolic difference, completed square, positivity for all rational `n`, row table, `Rw(4)=65`, `16Rw(4)=1040`, trace `1040`, strict `1040 < 1535`, non-equality |
| C. Pair-certificate algebra | `rat_sq_nonneg`, `rat_div_pos`, `rat_div_nonneg`, `pairNum_nonneg`, `pair_identity`, `pair_cert_reduced`, `aligned_ratio_4`, `aligned_ratios_6_8` | numerator nonnegativity for `c>=1, x,y>=0`; full cleared-denominator identity; reduced inequality `c((1+y)/(c+x)+(1+x)/(c+y)) >= 2`; new ratios `1/11,4/21,9/34`; old `1/9>1/11` |
| D. Series / Borel arithmetic | `beta16_split`, `area16_sum`, `borel_cumulative_16`, `borel_area_cumulative`, `sixteenth_power_ne` | exact `beta^16` split; area-16 sum `15007/4096`; Borel cumulative `-8372560`, area `-8350288`; `(1/16)^4=1/65536 != 1/16384` |
| E. Dyadic tower | `tower_calibration`, `tower_M0` | calibration `=3` at `(n0,K,M)=(2,1,1)`; `M=0` recovers `n0/(n0-2K)` |
| F. Threshold ladder / bridge | `ratio_K3_2`, `ratio_K5_4`, `ratio_K1`, `ratio_K7_8`, `two_box_admissible`, `two_box_margin`, `two_box_margin_exact`, `bridge_threshold_exact`, `cb1_budget_first`, `cb1_budget_second`, `cb1_budget_positive` | four ladder ratios for arbitrary `delta` with `1+delta != 0`; `2/137-17/4097=345/33017>0`; `(2/137)/17=2/2329`; `15*(2/2055)=2/137`; CB1 budgets positive |

Compared with the earlier report canonical core (33 theorems / 37 declarations), this module adds the general `K1star = 4 K1lossy` identity, the explicit lossy-threshold witness, `seam_row4_ne_trace`, the full pair identity and reduced pair inequality (not only numerator nonnegativity), `two_box_admissible`, and `cb1_budget_positive`, while keeping all proof terms self-contained (`import Init`).

## 3. Axiom / sorry / native_decide audit and clean-room replay (PROVED)

Toolchain: `leanprover/lean4:v4.37.0-rc2` pinned binary. Every compile was a single-file Init-only check submitted through the light slot L1 of the bounded build queue (no heavy/Mathlib build, no concurrent Lean overload; booking records appended to the queue's `BOOKINGS.jsonl` with owner `earlier report`).

| Target (fresh copy in `cleanroom/`) | Result | Declarations / axioms | Log |
|---|---|---|---|
| `C23Core.lean` compile | exit 0, 0 errors, 3.19 s | - | `logs/lean_core.log` |
| `AxiomAudit.lean` (`#print axioms` on all 51) | exit 0 | 51 parsed: 48 standard-only, 3 axiom-free, 0 bad | `logs/axioms.log` |
| earlier report C15 core + AxiomAudit | exit 0 / exit 0 (0.32 s / 0.22 s) | 32/32 standard-only, 0 bad | `logs/lean_W39_297_core.log`, `logs/axioms_W39_297.log` |
| earlier report C09 core | exit 0, 2.76 s | 6/6 standard-only, 0 bad | `logs/lean_W39_177_core.log` |
| earlier report C23 final core | exit 0, 0.38 s, 0 errors | landed axiom log: 37/37 standard-only, 0 bad | `logs/lean_W40_457.log` |
| earlier report / earlier report Walsh-LP core | CertData exit 0 (0.53 s); Core exit 0 (5.03 s); Audit exit 0 | 28/28 standard-only, 0 bad | `logs/lean_W40_077_certdata.log`, `logs/lean_W40_077_core.log`, `logs/axioms_W40_077.log` |
| earlier report `beta^18` series core | exit 0, 3.53 s | 5/5 audited key theorems standard-only | `logs/lean_W38_380_seriescore.log`, `logs/axioms_W38_380.log` |

Banned-token scan on the fresh module (comment/string-aware): `sorry=0, admit=0, axiom decl=0, native_decide=0, unsafe=0, opaque=0, partial=0, implemented_by=0, extern=0, sorryAx=0` (`cert.log`). No `sorryAx`, `Lean.ofReduceBool`, `trustCompiler`, or local/native axiom appears in any axiom output. `audit_cores.py` summary: **21 PASS / 0 FAIL** (`audit.log`, `audit_summary.json`).

## 4. Independent exact rational certificate and series replay (PROVED)

`cert.py` is pure Python 3 stdlib (`fractions.Fraction` only), reads no network, uses no floats/Decimal for any decision. Result: **SUMMARY PASS=181 FAIL=0** (`cert.log`, `cert_stdout.log`, `cert_summary.json`), with 46 of the checks being corruption controls.

Verified blocks:
- **Core exact claims** (24 rational equalities plus 12 inequality checks): K1 sharp/lossy values and 4x identity on multiple `(n0,a)`, seam values and difference, `Rw(4)`, trace `1040`, tower calibration, two-box/bridge/CB1 constants, `beta^16` split, area-16 sum, `(1/16)^4`, `16Rw(4) < Wactual(4)`, `1/9 > 1/11`, etc.
- **Symbolic polynomial identities**: univariate coefficient expansion proves `W_actual(n) - 16 R_w(n) = 72n^2-200n+143` and `= 72(n-25/18)^2+37/9` for all `n` (coefficient vectors equal); discriminant `200^2 - 4*72*143 = -1184 < 0` with positive leading coefficient. A three-variable polynomial expansion proves the cleared-denominator pair identity `c[(1+y)(c+y)+(1+x)(c+x)] - 2(c+x)(c+y) = (x-y)^2 + (c-1)(c(x+y)+x^2+y^2)` identically; pair nonnegativity and the reduced inequality pass on a 180-point rational grid.
- **Full `beta`-series replay** (Bessel inversion `t_n(beta)=(n+1) z^n A_{n+1}(z)/A_1(z)`, `z=beta/2`, degree 18): reproduces `beta^4=1/128`, `beta^6=-1/768`, `beta^8=1/1536`, `beta^10=509/1105920`, `beta^12=-165277/849346560`, `beta^14=1515833/11890851840`, `beta^16=-3427667/11415217766400`; half/mixed split `-4103867/11415217766400 + 161/2717908992`; area-16 distribution (`16568` supports, sum `15007/4096`); **full `beta^18=-5694677477/547930452787200`** with half `-5675871557/547930452787200` and mixed `-5597/163074539520`; area-18 distribution (`101616` supports, `41081/16384`); identity that the earlier report partial equals full minus area-18 term `41081/4294967296`; Borel cost<=16 cumulative `-8372560`, area-only `-8350288`, cost<=18 cumulative `-32035216`, area-18 increment `-23662656`, mixed terms `-11520, -10752`.
- **earlier report artifact check**: current `earlier report.lean` contains the repaired strict-inequality theorems (`seam_row_gt_trace`, `seam_row_4_gt_collapsed_trace`) and no false equality theorem; exact values confirm `16Rw(4)=1040 < 1535=Wactual(4)`.
- **Tower and ladder**: `(1+1/2)^1*(2*2/(2*2-2))=3`; `M=0` identity checked at three rational `(n0,K)` pairs; all four ladder ratios checked at four rational `delta` values.

## 5. Corruption controls (PROVED non-vacuity)

46 Python controls: one mutated right-hand side for every exact claim in the certificate (each rejected), one boundary-crossing mutation for every inequality (each rejected), specific historical corruptions (old `/16` threshold as `1/2`, the false equality `Wactual 4 = 16 Rw(4)`, off-by-one `beta^16` split, off-by-one Krawtchouk trace), a `1/2^18` amplitude mutation that moves `beta^18` while leaving `beta^16` fixed, and scanner controls (clean source has no `sorry`; injected code-level `sorry` is detected).

Three Lean corruption controls: copying the fresh core and changing `K1star 2 0 = 1/2` to `1/3` (exit 1, 1 error), `Wactual 4 = 1535` to `1553` (exit 1, 2 errors), or the `beta^16` target `-3427667` to `-3427668` (exit 1, 1 error) all fail kernel compilation (`logs/corrupt_*.log`). Thus the axiom `#print` results and compile exit 0 are not from vacuous or unchecked statements.

## 6. Erratum and statement-fidelity finding (line-locked)

- **earlier report `beta^18` status is stale.** `the working archive/earlier report/REPORT.md:17` ("full `beta^18` is `OPEN`"), `:108` ("full `beta^18` remains `OPEN`"), and `:111` ("the full `beta^18` coefficient") are superseded by `the working archive/earlier report/REPORT.md:10-22`, which reports the independent exact recomputation and kernel-computed Lean certificate (`Efull_coeff_18 : sget Efull 18 = Q.mk (-5694677477) 547930452787200`) for the complete `beta^18` coefficient. Our certificate reproduces both numbers exactly and identifies the difference as the area-18 amplitude term `(41081/16384) * [t1^18](beta^18) = 41081/4294967296`. Corrected record: the earlier report value `-2733896513/136982613196800` is the partial cost<=16 drop-in; the full value is `-5694677477/547930452787200`.
- No other constant defect was found in the replayed cores: earlier report (32/32), earlier report (6/6), earlier report final snapshot (37/37), earlier report Walsh-LP (28/28), and earlier report (5 audited key theorems) all compile with standard axioms only.
- Scope caveats: earlier report formalizes C15 rational constants/brackets only; earlier report formalizes finite degree-2 link-matching/entropy arithmetic; earlier report formalizes finite `Z_2^3` Walsh/LP algebra; earlier report formalizes finite Bessel/series arithmetic; none is an actual-Wilson statement. Transcendental intervals and roots are outside this Lean core and covered by the certified interval replay lane.

## 7. Reproduce

```sh
cd the working archive/earlier report
python3 cert.py                     # writes cert.log, cert_summary.json; SUMMARY PASS=181 FAIL=0
python3 audit_cores.py              # light-slot Lean compiles + axiom audits; SUMMARY PASS=21 FAIL=0
cat cert_stdout.log audit_stdout.log
```

`audit_cores.py` submits every Lean invocation through `the working archive/earlier report/leanq.py run --slot L1 --owner earlier report --timeout 120 -- <lean ...>` (falling back to L2 if L1 is busy) and copies target sources into `cleanroom/` before compiling. No Mathlib, no lake, no heavy builds. `cert.py` and `audit_cores.py` exit 0 iff every check passes (`cert.py` exits 1 on first failure; `audit_cores.py` exits 1 on any FAIL).

## 8. Final labels

- `PROVED` (Lean 4 kernel, fresh module): 51 declarations, 46 theorems, standard axioms only or none, zero banned tokens.
- `PROVED` (clean-room replay/audit): earlier report (32), earlier report (6), earlier report (37), earlier report/earlier report (28), earlier report series (5 audited).
- `PROVED` (exact computation): 181/181 exact certificate checks and 46/46 corruption controls, including full `beta^4..beta^18` and Borel ledger replay.
- `ERRATUM`: earlier report report's "full beta^18 OPEN"/partial value is superseded by the kernel-checked full `beta^18 = -5694677477/547930452787200`.
- `OPEN`: all transcendental/analytic statements outside the rational cores; all actual 4D SU(2) Wilson dynamics, mass gap, existence, and Clay statements.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
