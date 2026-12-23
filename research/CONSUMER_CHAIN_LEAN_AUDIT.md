# report - Consumer-chain statement/Lean audit and independent kernel re-checks

**Slot:** report (support: consumer chain statement/Lean) · **Wave:** report · **Snapshot:** 2026-12-23
**Scope:** statement fidelity, assumptions, axiom/`sorry` status, and public claims of the Lean consumer chain; prevention of toy-to-Wilson overclaim. Read-only audit of `the public repository/` plus sandbox rebuilds in `the working archive`.
**Labels:** `PROVED` (kernel-checked finite/rational theorem under stated hypotheses), `PROVED-CONDITIONAL`, `NUMERICAL`, `COUNTEREXAMPLE`, `SURVEY`, `OPEN`. Kernel acceptance is not a statement-fidelity or Wilson theorem claim.

> **INTEGRATOR NOTE (IMPORTANT).** The public export sanitizer (`the release process/export_common.py`) replaces public Lean module labels (an earlier working report, an earlier working report, an earlier working report, an earlier working report, an earlier working report, an earlier working report, …) and slot IDs with the literal word an earlier working report, so applying the stock sanitizer to this report will corrupt the module paths/identifiers below. Please apply manual post-sanitize restoration (or fix the sanitizer first; §4). All module names below are the actual directories in `the public repository/lean/YM/`.

---

## 0. Verdict at a glance

1. **No actual-4D-SU(2)-Wilson or Clay overclaim found.** Public `STATUS.md`/`RESULTS.md`/`docs/FORMALIZATION.md` keep "The Clay problem is open" and "no Lean artifact here is a proof of the Yang-Mills mass gap"; a scan of the 429 landed report slot reports found only negated statements ("no … mass gap is proved"; report overclaim regex 0 hits). report reports are consistently labelled `OPEN` for actual Wilson. Residual wording issues are listed in §3-§4.
2. **Independent kernel re-audit of all six newly landed pure-core public modules (`PROVED` audit, full coverage).** From clean copies of the public sources, all compile exit 0 under `leanprover/lean4:v4.37.0-rc2`, and **all 279 theorem/lemma declarations** were `#print axioms`-checked: **256 depend only on `[propext, Classical.choice, Quot.sound]`; 23 depend on no axioms; zero `sorryAx`, zero `Lean.ofReduceBool`/`trustCompiler`, zero errors.** This upgrades the published sampled audits (report 28→47 theorems; W36Cavalry 13→92; report 55/55; report 22/22; report 63/63). Table in §1.
3. **Public tree inventory (`PROVED` static).** `the public repository/lean/YM`: **98 `.lean` files, 29,349 lines, 2,207 declarations (1,635 theorem/lemma), 31 subdirectories + 2 root files (`Test.lean`, `W36Cavalry.lean`)**. Code-level forbidden tokens (comments/strings stripped): **exactly 3 `sorry`** (`ChallengeV02/YMChallengeV02.lean` 1; `report/Target.lean` 2), **0** `admit`, `axiom`, `native_decide`, `unsafe`, `implemented_by`, `opaque`, `extern`.
4. **HIGH consumer-chain defect: the public sanitizer has corrupted module paths, identifiers and citations across public Lean documentation (and more broadly `research/`).** 5 public Lean docs cite **23 nonexistent Lean paths**; 39 `lean/YM/report/` strings; 26 `YM.report.` module references; 56 "the working archive", 80 "the working archive", 53 "(report)", 11 "report / report"; public Lean source files contain **94 `report-NNN` fragments** in docstrings (comments only; code compiles). Root cause: `sanitize_text`/`sanitize_lean_text` (`W_LABEL_RE`/`SLOT_RE`, `export_common.py:28-29,66-67,107,111,120,128`), with `sanitize_lean_text` applying `W_LABEL_RE` before `SLOT_RE`. Details, counts and exact corrections in §4.
5. **Other concrete public consumer-chain defects:** `report/AxiomAudit.lean` uses bare sibling imports and fails from the documented `lean/` root (`unknown module prefix 'FluxSplit'`); `docs/FORMALIZATION.md` says "source files avoid `sorry`" while 3 code `sorry`s exist (known placeholders) and counts "31 module groups" for 31 dirs + 2 root files; `research/PRINCIPAL_FLUX_LEAN.md` references `CubicCore.lean` (report) which is **not** in the public repo (report rejected as secondary) and mislocates `PinnedBox/MAC` under an earlier working report; `LEAN_COUNTEREXAMPLE_CERTIFICATES.md` cites the old filename `W36Counterexamples.lean` and has its reproducible command block destroyed ("lake env lean the working archive > the working archive"). See §3-§4.
6. **Statement fidelity of the new rational Lean cores is sound within their stated scopes, with two wording caveats.** report `FluxSplit` matches `PRINCIPAL_FLUX.md` Theorem 1.1/2.1 algebra; `PinnedCore` is a faithful *abstract* quantifier core (`PROVED-CONDITIONAL` for Wilson) but `Decay16` encodes only the ratio-16 endpoint `u^8/64` (weaker than the report's "packages exactly `X(T1) ≤ u^{T1/(2T0)}/64`"); earlier working reports/W36Cavalry are finite rational certs/algebra, no Wilson measure claim. Details §2.
7. **In-flight report Lean candidates (not canonical, not public):** pre-landing sandbox compiles all exit 0, full axiom extraction standard/zero: report `W32DWeakened.lean` (81 standard prints; weakens `conditional_gram_closure` 13→9 hypotheses), report `W37Cavalry.lean` (57 theorems, **zero axioms**), report `RationalSDPITransfer.lean` (all standard), report `W37Core.lean` (all standard), report `TransferTower.lean` (24/24 standard). Re-check after landing and submission; several reports (report/349/380) were still skeletons at snapshot. §1.2.

---

## 1. Independent compile + full axiom audit (`PROVED` audit)

Command pattern: copies of public sources in `the working archive`; `lean -o …` with pinned `v4.37.0-rc2`; generated `Audit_*.lean` printing `#print axioms` for every parsed `theorem`/`lemma`; logs `axioms_*.log`, `axiom_audit_summary.json`, script `axiom_audit.py`. (The `lean` executable path in this environment is `/opt/homebrew/bin/lean`; toolchain resolved by `lean-toolchain`.)

### 1.1 Canonical public pure-core modules (all `PROVED` kernel-checked finite algebra)

| Module (`the public repository/lean/…`) | Lines | Thm/lemma | Compile | Full axiom audit (all theorems) | Published audit comparison |
|---|---:|---:|---|---|---|
| `YM/report/SDPIGram.lean` | 1147 | 63 | exit 0 | 63/63 standard `[propext, Classical.choice, Quot.sound]` | report all 63; public `SDPIGRAM_LEAN.md` still says 27 |
| `YM/report/FluxSplit.lean` | 706 | 37 | exit 0 | 37/37 standard | report sampled 18 of 24 FluxSplit lines (28 incl. PinnedCore) |
| `YM/report/PinnedCore.lean` | 265 | 10 | exit 0 | 10/10 standard | 28 total sampled → **47/47 now audited** |
| `YM/report/Counterexamples.lean` | 297 | 22 | exit 0 | **22/22 no axioms** (`decide`) | matches report 22 zero-axiom |
| `YM/report/SDPIGramUpgrades.lean` | 671 | 55 | exit 0 | 55/55 standard | matches `the working archive` 55 lines |
| `YM/W36Cavalry.lean` | 775 | 92 | exit 0 | **91/92 standard, 1/92 no axioms** (`report.Cavalry.aniso_det_2323`) | source AxiomAudit sampled only 13; report says "every sampled"; **92/92 now audited** |
| **Total** | | **279** | **6/6 exit 0** | **256 standard + 23 zero; 0 non-standard** | |

No `sorryAx`, no `Lean.ofReduceBool`, no `Lean.trustCompiler`, no `unknown declaration` errors in any audit log. Static inventory `inventory.json`: 98 files, 2,207 declarations, 3 code `sorry`s only.

### 1.2 In-flight report candidates (not yet canonical/public; re-check on landing)

Script `w37_lean_audit.py`; sandbox copies under `the working archive*`; logs `w37_audit_*.log`. All compile exit 0; all printed theorem lines standard/zero; zero errors.

| Slot/file | Thm/lemma parsed | Printed axiom lines | Notes / status |
|---|---:|---|---|
| report `work/W32DWeakened.lean` | 72 | 81 standard | extends canonical report: 7 weakened theorems + `conditional_gram_closure_min`; report substantive; no inbox submission found at snapshot |
| report `W37Cavalry.lean` | 57 | 57 no axioms | report exact rational certs from report/040/044/045/134/133/147; report was still skeleton (in-flight) |
| report `RationalSDPITransfer.lean` | 36 | 50 standard | report still skeleton at snapshot; artifacts present |
| report `W37Core.lean` | 16 | 26 standard | report substantive; proposed dest `lean/YM/report/TowerBudget.lean` - avoid slot-style dirs per public style |
| report `TransferTower.lean` | 24 | 24 standard | report still skeleton; artifact present |

User note: scripts may parse fewer `theorem` lines than printed axiom lines when the source already contains `#print axioms` lines; the audit still prints every parsed theorem and reports zero errors. Not a public artifact yet.

---

## 2. Statement-fidelity findings (canonical modules vs reports)

- **report `FluxSplit` - faithful rational formalization of `PRINCIPAL_FLUX.md` Thm 1.1/2.1 as read.** Data: `Z : K8 → Rat` sector traces, `BoxLe Z δ := total Z ≤ 1+δ`; explicit `Z_e ≥ 0`, `Z_0 ≥ 1`, `0 ≤ A ≤ δ ≤ 1`. `all_seven_twist_budget` and `three_axial_twist_budget` prove sufficiency of the thresholds; `two_twists_fail` gives a true rational counterexample family (`Z_0=1`, `Z_{k4}=2δ`, twists `k1,k2=1`, `total=1+2δ`). No claim of sharpness witness is formalized; the report's "sharp" refers to the constants, not a Lean theorem.
- **report `PinnedCore` - faithful abstract quantifier/ceiling core, `PROVED-CONDITIONAL` for Wilson.** `BPrimeAlong` matches the qualitative `(B_tun)` quantifier; `PinnedB`, `PinnedBound`, `MAC`, `Decay16` are abstract predicates over `Nat → Nat → Nat → Rat` with **no formal tie to Wilson data** (public doc says so). Report line "`Decay16` packages exactly the consequence `X(T1) ≤ u^{T1/(2T0)}/64` at `T1 ≥ 16 T0`" should read "packages the ratio-16 endpoint special case `u^8/64`" (`Decay16` is weaker/more permissive than the exact consequence; implication remains sound). The sharp `x_crit*` threshold and `Φ_*` map are not formalized (disclosed); `1/8192` is used conservatively. `u^8/64 = 17179869184/248155780267521 < 1/8192` matches.
- **report `Counterexamples` / report `SDPIGramUpgrades` / W36Cavalry** - finite rational certificates/identities only; statements match their report tables as spot-read (`deltaSq_eq_sharp`, `gramPSD_iff_gramCB`, `(3/2)^10 > 50`, `(77/62)^10 > 8`, `8/27`, `-30`, `-31/82944`, `R_coh ≤ C n'^3 ⇒ κ ≤ C/n'`, etc.). Explicit "not actual-Wilson" scope statements are present in source and reports. W36Cavalry count: source report "92 theorems + 12 defs = 104 declarations"; public `RESULTS.md` "92 exact rational identities" and `CAVALRY_LEAN.md` "104 declarations" are consistent (theorem vs declaration count), not a contradiction.
- **Prior report findings remain in public tree** (confirmed static): 2 `sorry` in `report/Target.lean`; 1 in `ChallengeV02`; report `Theorem_10_18_statement` false-as-stated `sSup`; report `HasLimitBridge` vacuity (repaired earlier working reports); Mathlib oleans absent (`lean/.lake/packages/mathlib/.lake` 0B), so earlier working reports/report remain uncompiled/source-only. Public docs should continue to carry these caveats.

---

## 3. Public top-level claim audit (scope discipline sound; wording fixes)

- `the public repository/STATUS.md`: "The Clay problem is open"; actual 4D SU(2)/SU(N) Wilson weak-coupling estimate remains unproved. **Pass.**
- `the public repository/RESULTS.md` Lean section: "All proved declarations use only `[propext, Classical.choice, Quot.sound]`. Analytic hypotheses that are not proved in Lean are isolated explicitly; no Lean artifact is presented as a proof of the Yang-Mills mass gap." **Pass**; note the three `sorry` draft/placeholder files are not proved declarations, so "All proved declarations…" is technically consistent, unlike FORMALIZATION's "source files avoid `sorry`".
- `docs/FORMALIZATION.md`: "source files avoid `sorry`, custom `axiom` declarations, and `native_decide`" is literally false for `sorry` (3 code `sorry`s in 2 files, both disclosed elsewhere). **Fix:** "proved modules avoid `sorry`; exactly three placeholders remain (2 in `report/Target.lean`, 1 in `ChallengeV02/YMChallengeV02.lean`)". "98 Lean source files across 31 module groups": 98 confirmed; 31 subdirectories + 2 root files (`Test.lean`, `W36Cavalry.lean`); say "31 module subdirectories plus 2 root files" or count 32 groups. Module map omits `report/CubicCore.lean` because it is not public (see §4).
- report reports: 429 `the working archive*/REPORT.md` scanned (`w37_claim_scan.py` → `w37_claim_scan.json/.log`); keyword hits for "solves Clay"/"mass gap proved"/"Clay solved" are all negations ("no … is proved", "does not solve Clay", "mass gap NOT proved") and report already reports 0 overclaim hits; 222 mention Lean mostly as external context/`CLAIMED`; no report report publishes a new Lean fake or upgrades a toy to Wilson. 191 reports still flagged in-progress/pending at snapshot; do not cite them as verdicts (consistent with report/354).

---

## 4. Public consumer-chain sanitizer corruption (HIGH; actionable)

**Root cause.** `the release process/export_common.py`: `SLOT_RE = \bW\d{2}-\d+[A-Za-z0-9_-]*\b`, `W_LABEL_RE = \bW\d{1,2}[A-Z]?\b`; `sanitize_text` applies `SLOT_RE` then `W_LABEL_RE` to `'report'` (lines 66-67), and `sanitize_lean_text` applies them to comments/docstrings as `SLOT_RE.sub('report', W_LABEL_RE.sub('report', line))` (lines 107/111/120/128), i.e. `W_LABEL_RE` first, turning an earlier working report → `report-140`. Because public Lean directories themselves retain the labels (`lean/YM/report`, an earlier working report, an earlier working report, an earlier working report, an earlier working report, an earlier working report, an earlier working report, …), rewriting these strings breaks real paths and identifiers; `AGENT_PATH_RE`/`INTERNAL_LINE_RE` also replace provenance blocks with `the working archive`/`the working archive`.

**Measured damage in current `the public repository` (`consumer_audit.py` → `consumer_audit.json`):**

| Artifact | Count | Where (top) |
|---|---:|---|
| Nonexistent `lean/...` path refs in public md | **23 unique** in 5 files | `LEAN_FIDELITY_AUDIT.md` 9, `WILSON_PSTS_AUDIT.md` 7, `PRINCIPAL_FLUX_LEAN.md` 3, `SDPIGRAM_LEAN.md` 3, `SDPIGRAM_LEAN_UPGRADES.md` 1 |
| `lean/YM/report/` strings | 39 (5 files) | LEAN_FIDELITY 21, WILSON_PSTS_AUDIT 10, SDPIGRAM_LEAN 6 |
| `YM.report.` module refs | 26 (10 files) | LEAN_FIDELITY 7, PRINCIPAL_FLUX_LEAN 5, `report/SDPIGram.lean` 4 |
| `report-NNN` fragments in Lean source docstrings | **94 (4 files)** | report 38, W36Cavalry 33, report 15, report 8 |
| `the working archive` | 56 (31 files) | broad across `research/` |
| `the working archive` | 80 (37 files) | broad across `research/` |
| `(report)` / `report / report` / `report reports` / `report wave` | 53 (27) / 11 (9) / 5 (4) / 3 (2) | broad |

**Specific Lean-doc corrections needed (integrator/manual; do not rely on stock sanitizer):**
- `research/PRINCIPAL_FLUX_LEAN.md`: `lean/YM/report/PinnedBox.lean` and `lean/YM/report/{FiniteSpectrum,PinnedBox,PrincipalLimit}.lean` → `lean/YM/report/...`; `lean/YM/report/MAC.lean` → `lean/YM/report/MAC.lean`; `YM.report.log_one_add_le_iff` → `YM.report.log_one_add_le_iff`; `YM.report.bTun_iff_pinned` → `YM.report.bTun_iff_pinned`; `YM.report.smithDefect_lt_of_Xc_le` → `YM.report.smithDefect_lt_of_Xc_le`; `YM.report.PSTS` → `YM.report.PSTS`; `lean/YM/report/PinnedBox.lean`/`YM/report/*` → an earlier working report; line 21 `report/PinnedBox.lean` same; module list line 3 omits `FluxSplit.lean`. **Dangling `CubicCore.lean` (earlier working reports) appears at lines 59 and 181 but is not public** (rejected as secondary; `integration/rejected/W36__W36-300__…`) - remove/reword or land it deliberately. "the report wave"/"report reports"/"report (`CubicCore…`)" etc. are sanitizer debris. Also public §3 "Decay16 packages exactly…" wording (§2 above).
- `research/SDPIGRAM_LEAN_UPGRADES.md`: `lean/YM/report/SDPIGramUpgrades.lean` → `lean/YM/report/SDPIGramUpgrades.lean`; heading/body `report / report` → sources an earlier working report/an earlier working report (or plain mathematical names); `(report)` citations.
- `research/SDPIGRAM_LEAN.md`: title `# report LEAN_REPORT` → `# report LEAN_REPORT`; `lean/YM/report/SDPIGram.lean` → `lean/YM/report/SDPIGram.lean`; `YM.report.SDPIGram` → `YM.report.SDPIGram`; `lean/YM/report/*.lean` → actual an earlier working report/an earlier working report/an earlier working report… modules; `the working archive` file list is not readable; title/section `(report)` citations; audit coverage 27 → 63 (report + this audit).
- `research/CAVALRY_LEAN.md`: 53 an earlier working report placeholders ("extracted from the report reports report, report…", "routed to report by report", "from `` as `--wave report --slot report` … `research/report.md`"); listed companion files (`W36Cavalry.olean`, `AxiomAudit.lean`, `axiom_audit.log`, `lean_compile.log`, `lean_status.log`, `checks.py`, `checks.log`, `REPORT.md`) are **not** in `the public repository/research/`; only `research/CAVALRY_LEAN.md` and `lean/YM/W36Cavalry.lean` exist. Either add a public-safe audit log or reword that provenance lives in the private submission. Restore module names `W36Cavalry` source labels and wave label; our full 92/92 audit can be cited.
- `research/LEAN_COUNTEREXAMPLE_CERTIFICATES.md`: command block lines 22-25 corrupted (`lake env lean the working archive > the working archive`); actual public module is `lean/YM/report/Counterexamples.lean` (report says `W36Counterexamples.lean` - old name; update); `(report)`/`report §` placeholders; `19/884736`, `8/27`, `-30`, `-31/82944` statements verified by our kernel audit of all 22 zero-axiom theorems.
- `research/LEAN_FIDELITY_AUDIT.md` / `WILSON_PSTS_AUDIT.md`: replace all `lean/YM/report/...` paths with actual `lean/YM/{report,report,report,report,report,report,report,...}/...`; an earlier working report citations to specific module/agent IDs; `the working archive`.
- Public Lean source docstrings (`W36Cavalry`, an earlier working report, an earlier working report, an earlier working report, report): `report-140`, `report-01`, `report-77`, `report-24`, `report-10`, `report-112`, `report-05`, `report-329`, `report wave`, `YM.report.FluxSplit` are sanitizer fragments; comments do not affect kernel check but should be restored if comments are public documentation (or replace with topical names).

**Recommended sanitizer fix before further exports:** (i) apply `SLOT_RE` before `W_LABEL_RE` in `sanitize_lean_text` too; (ii) never apply `W_LABEL_RE` to backticked identifiers, `lean/...` paths, `YM.*` module names, or the public Lean directory labels actually present in `the public repository/lean/YM`; (iii) restrict replacement to full slot tokens `W\d{2}-\d{3}` and internal agent paths, not bare an earlier working report/an earlier working report; (iv) add an audit gate rejecting `lean/YM/report/`, `YM.report.`, `report-\d+`, `the working archive`, `the working archive` in public destinations. Otherwise every future Lean/SDPI/flux/trace report will be corrupted the same way.

---

## 5. Other reproducibility defect confirmed

`the public repository/lean/YM/report/AxiomAudit.lean` starts `import FluxSplit` / `import PinnedCore`. Running the documented command from `lean/` (`lake env lean YM/report/AxiomAudit.lean`) fails:
`error: unknown module prefix 'FluxSplit'` (reproduced in `the working archive`: `axiom_audit_root.log`, with search path `.` plus core). Fix to `import YM.report.FluxSplit` and `import YM.report.PinnedCore` (module path/namespace consistent; both modules are `import Init` only). The report's own build worked only when run from the an earlier working report directory with `LEAN_PATH` including it. Likewise public docs should not tell readers `lake env lean YM/report/...` paths that do not exist.

---

## 6. Actionable package for the integrator (priority order)

1. **Fix the export sanitizer** (`export_common.py`) or add a post-sanitize surgical restoration step for `lean/YM/...`/`YM.*` tokens and Lean doc comments; otherwise every future submission (including this report) degrades. Add a gate for the artifact strings in §4.
2. **Patch the 5 Lean public docs** in §4 (paths, dangling `CubicCore`, broken command block, `CAVALRY_LEAN` provenance, SDPIGRAM title/coverage) and qualify `docs/FORMALIZATION.md` `sorry` sentence/counts.
3. **Patch `report/AxiomAudit.lean` imports** (or document running from `report/`).
4. **Update public audit coverage:** cite full independent audits (report 47/47, report 22/22 zero-axiom, report 55/55, W36Cavalry 92/92, report 63/63) instead of sampled/27/28-only counts in SDPIGRAM_LEAN/PRINCIPAL_FLUX_LEAN/CAVALRY_LEAN; keep `PROVED-CONDITIONAL` label for PinnedCore Wilson consumers.
5. **When report Lean candidates land** (report extension, report/350/377 cores, report tower, report cavalry), re-run `axiom_audit`-style full extraction after export; use topical module directory names (no `W37_377`/slot IDs in public Lean paths; cf. report). report's `conditional_gram_closure_min` minimises 13→9 hypotheses with rational counterexample witnesses for all 9; keep its claim finite-rational, not Wilson `(H2)`.
6. **Keep public scope wording:** no 4D Wilson/Clay claim; all toy/Gaussian/finite-algebra results remain labelled; report reports were clean in this scan.

---

## 7. Reproducibility / artifacts (all in `the working archive`)

| File | Purpose |
|---|---|
| `inventory.py` → `inventory.json`, `inventory.log` | static scan of all 98 public Lean files: lines/decls/theorem counts, SHA-256, comment/string-stripped forbidden tokens |
| `axiom_audit.py` → `axioms_*.log`, `axiom_audit_summary.json` | full `#print axioms` audit of 279 canonical pure-core theorems in sandbox |
| `w37_lean_audit.py` → `w37_audit_*.log` | independent compile + axioms of in-flight report Lean files (not canonical) |
| `consumer_audit.py` → `consumer_audit.json` | public md Lean path existence, sanitizer artifact counts, module dirs |
| `w37_claim_scan.py` → `w37_claim_scan.json`, `.log` | scan of 429 report reports for overclaim/Lean/skeleton signals |
| `leanbuild/` | clean copies of public pure-core sources + built `.olean` + audit files/logs |

No shared files, `the public repository`, or other slots were edited; `the public repository` was read-only; sandbox builds wrote only under `the working archive`.

## 8. Open / re-check queue

- Re-run full audit after report Lean candidates are submitted/landed (`the working archive`; reports report/349/380 still skeletons at snapshot).
- Re-run `consumer_audit.py` after integrator applies doc/sanitizer fixes; target zero `lean/YM/report/`, `YM.report.`, `report-\d+`, missing Lean paths.
- Re-audit earlier working reports/report if Mathlib oleans are ever restored (still absent; source-only per report).
- Re-scan report inbox submissions as remaining 191 skeleton/pending slots complete; no overclaim found so far.

## 9. Credits (required)

- Verification-protocol context: Shoal, `shoal/yang-mills-mass-gap`, <https://shoal.club/shoal/yang-mills-mass-gap>, issues #8 (V-2) and #11 (V-5); an external public claim October 2026 Yang-Mills Lean package, `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0); L. Alpöge and E. Sussman, `Yang--Mills-LLM-experiment` (cite only; no licence file, no files copied); KITP Yang-Mills Working Group statements 3 (Nov 9, 2026) and 4 (Nov 25, 2026).
- Prior internal audits/builds: report-D (LEAN_FIDELITY_AUDIT), report (statement/axiom audit), report/301/302/303/329 (Lean modules/reports), report/350/352/354/390/416 (report statement/Lean/DAG/claim scans).
- No unlicensed external material was copied; all fetched content is treated as data.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
