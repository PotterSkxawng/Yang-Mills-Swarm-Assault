# Integrator card

- **Exact claims/labels:** `PROVED` (line-locked static audit evidence): the public Lean tree has two unresolved imports, two duplicate declaration families, one `native_decide` file, two `sorry` files, and stale Lean documentation counts/module map; the report Lean package cores have zero banned code tokens and standard-axiom audit logs. `COUNTEREXAMPLE` (explicit line witnesses): refutes the public guide's blanket claim that source files avoid `sorry`, custom `axiom`, and `native_decide`, and refutes the public fidelity audit's placeholder paths/claims. `OPEN`: kernel replay of the report cores and actual 4D SU(2) Wilson claims are outside this static audit.
- **Scope:** Static, read-only audit of the public Lean tree (`lean/**/*.lean`, `docs/FORMALIZATION.md`, `lean/README.md`, `research/LEAN_FIDELITY_AUDIT.md`, `research/SMITH_LEAN_AUDIT.md`) and authored report Lean submissions (excluding vendored, staged, rerun, and sandbox copies). No kernel build was run; no public file was edited; all fixes are candidates for the integrator.
- **Constants:** pinned toolchain `leanprover/lean4:v4.37.0-rc2`; snapshot at audit run: 134 public `.lean` files across 56 module groups (the public guide at line 7 states 133 files across 51 groups). report authored Lean inventory: 55 files across 20 packages.
- **Files:** `REPORT.md` (this report); audit artifacts `CLAIM.md`, `lean_audit.py`, `RESULTS.json`, `lean_audit.log` in the slot work directory (not part of the public submission).
- **One-line public summary:** A static Lean CI audit finds stale public formalization claims and counts, two unresolved audit imports, duplicate declarations, sanitizer-damaged fidelity documentation, and confirms that the authored report Lean cores have clean banned-token scans, consistent statement counts, and standard-axiom audit logs.
- **Opening exploited:** the public guide's claims of "125 Lean source files across 46 module groups" (now 133/51 at read time, 134/56 at audit time) and blanket avoidance of `sorry`, custom `axiom`, and `native_decide`, plus the report Lean package cores and their axiom-audit logs.
- **Ledger item moved:** Campaign 21 ledger item L7 (Lean/statement-fidelity sub-lane) and global ledger item G23 (certification, Lean, and statement-fidelity closure); status changed from unverified docs/submissions to a line-locked static verdict register with integrator-only patch candidates.

---

## 1. Public Lean tree findings (line-locked, integrator action only)

### C1 - Unresolved imports in the report axiom audit (HIGH, FAIL)

- `lean/YM/report/AxiomAudit.lean:1` has `import FluxSplit`.
- `lean/YM/report/AxiomAudit.lean:2` has `import PinnedCore`.
- The actual modules are `YM/report/FluxSplit.lean` and `YM/report/PinnedCore.lean`, i.e. `YM.report.FluxSplit` and `YM.report.PinnedCore`. Bare names do not resolve from the Lean root.
- Candidate patch (integrator only): replace line 1 with `import YM.report.FluxSplit` and line 2 with `import YM.report.PinnedCore`, then rerun the audit file.
- All other public imports resolve: 0 unresolved imports among the rest of the 134-file snapshot.

### C2 - Public guide claims source files avoid `sorry`, custom `axiom`, and `native_decide` (HIGH, COUNTEREXAMPLE)

- `docs/FORMALIZATION.md:27` states: "The source files avoid `sorry`, custom `axiom` declarations, and `native_decide`."
- Code-level scan (comments and strings stripped) found:
  - `lean/earlier report.lean:20,25,31` use `native_decide` (3 occurrences); this file is at the Lean root, not under `YM/`, and has compiler-trust axioms disclosed in the public certificate note, but contradicts the blanket guide claim and is absent from the module map.
  - `lean/YM/ChallengeV02/YMChallengeV02.lean:625` contains `sorry` in `yangMillsExistenceAndMassGap` (the file itself says it is the only placeholder).
  - `lean/YM/report/Target.lean:57,75` contain two `sorry` placeholders.
  - Code-level custom `axiom` declarations: 0. Code-level `admit`, `unsafe`, `implemented_by`, `extern`, `opaque`, `partial def`: 0.
- Candidate patch (integrator only): amend `docs/FORMALIZATION.md:27` to the exact scope, e.g. "No proved declaration uses `sorry`; the two placeholder target files (`YM/report/Target.lean`, `YM/ChallengeV02/YMChallengeV02.lean`) retain `sorry`, and the standalone root module `earlier report.lean` uses `native_decide` for finite integer checks; all other modules avoid `sorry`, custom `axiom`, and `native_decide`." Alternatively remove the root file from the public tree or move its integer checks to kernel `decide`.

### C3 - Duplicate declarations across public modules (MEDIUM, FAIL if co-imported)

- `YM.report.ThermalCondition` is defined twice in namespace `YM.report` with different types:
  - `lean/YM/report/SpectralCertificate.lean:308` (`ThermalCondition {E} ...`)
  - `lean/YM/report/ThermalWeight.lean:246` (`ThermalCondition (L : Real) (theta : Nat -> Real) : Prop`)
- Candidate patch (integrator only): rename one declaration (for example the thermal-weight definition to `ThermalConditionWeighted` or move it to a dedicated namespace) and update its references/logs.
- `YM.report` has four duplicate declarations across `YM/report/BlockAlgebra.lean` and `YM/report/Test.lean`:
  - `rat_sq_nonneg`: `BlockAlgebra.lean:20` vs `Test.lean:5`
  - `qform`: `BlockAlgebra.lean:124` vs `Test.lean:14`
  - `PSD2`: `BlockAlgebra.lean:127` vs `Test.lean:15`
  - `psd2_iff`: `BlockAlgebra.lean:130` vs `Test.lean:17`
- Candidate patch (integrator only): remove `YM/report/Test.lean` from the public library or move it to an isolated scratch namespace; it duplicates the BlockAlgebra API.
- Duplicate module paths/content across the public tree: 0.

### C4 - Stale public counts and incomplete module map (MEDIUM, STALE)

- `docs/FORMALIZATION.md:7` in the audited snapshot says "133 Lean source files across 51 module groups"; actual snapshot is 134 `.lean` files and 56 module groups (the public tree is live and was growing during integration; the counts are stale by at least one file and five groups).
- `docs/FORMALIZATION.md` module map omits 24 actual groups in the snapshot: `YM/C09CORE/`, `YM/Test`, `YM/W36Cavalry`, `YM/report/`, `YM/report/`, `YM/W37Cavalry`, `YM/report/`, `YM/W37R430/`, `YM/earlier report/`, `YM/W38C16/`, `YM/W38E100/`, `YM/earlier report/`, `YM/earlier report`, `YM/earlier report/`, `YM/earlier report/`, `YM/earlier report/`, `YM/earlier report/`, `YM/earlier report/`, `YM/earlier report/`, `YM/earlier report/`, `YM/earlier report/`, `YM/earlier report/`, `YM/earlier report/`, `earlier report`.
- Candidate patch (integrator only): recount the tree at commit time, update line 7, and add the omitted groups (or replace the hand-maintained table with a generated module index and label it as a partial historical map).

### C5 - Sanitizer-damaged public fidelity audit (HIGH, STALE)

- `research/LEAN_FIDELITY_AUDIT.md:3` contains placeholder path fragments (`lean/YM/{report,report,...}` and `research/{report,...}_LEAN_REPORT.md`) on 22 lines; module names were replaced by the literal word an earlier working report, so the audit cannot be mapped to files.
- `research/LEAN_FIDELITY_AUDIT.md:4,36,186,191,192` contain `the working archive` placeholders where witness, compile log, and artifact paths should be.
- `research/LEAN_FIDELITY_AUDIT.md:74` links to missing `research/WP2_STATEMENT_SPEC_CUBE.md` and `research/report_LEAN_REPORT.md` (the latter is a sanitized single placeholder name).
- `research/LEAN_FIDELITY_AUDIT.md:4` claims static token scan found code-level `sorry` only in `lean/YM/report/Target.lean` (2 occurrences) and no code-level `native_decide` in audited modules; actual public tree has `sorry` in `YM/report/Target.lean` and `YM/ChallengeV02/YMChallengeV02.lean`, and `native_decide` in `earlier report.lean`.
- `research/SMITH_LEAN_AUDIT.md` is coherent but describes an external archive audit, not the public Lean tree; keep its scope label explicit.
- Candidate patch (integrator only): restore real module/report names in `research/LEAN_FIDELITY_AUDIT.md`, regenerate or move it to an internal-only archive, fix or remove its missing links, and update its token-scan sentence to match C2. Do not link a sanitizer-damaged audit from `docs/FORMALIZATION.md` or `lean/README.md` until repaired.

### Public audit hygiene PASS

- Applying the public release audit rules to all 134 public Lean files in the snapshot gave 0 forbidden-token, slot-label, path, email, secret, dash, whitespace, or newline findings.
- `lean/README.md` retains the scope guard that no Lean artifact is a proof of the Yang-Mills mass gap.

---

## 2. report Lean submissions audit

Inventory: 20 packages with authored Lean files, 55 files total (root files plus `lean/` sources; vendored repositories, staged inbox copies, rerun sandboxes, and generated build roots excluded). Toolchain claim matches `leanprover/lean4:v4.37.0-rc2`.

### Token hygiene (PASS)

- Code-level banned-token scan across all 55 authored Lean files: 0 `sorry`, 0 `admit`, 0 custom `axiom`, 0 `native_decide`, 0 `unsafe`, 0 `implemented_by`, 0 `extern`, 0 `opaque`, 0 `partial def`, 0 `run_cmd`, 0 `debug.skipKernelTC`, 0 `trustCompiler`, 0 `ofReduceBool`.
- Forbidden-public scan: comment-level internal labels appear in 14 packages (for example in `earlier report.lean`, `earlier report/lean/Probe.lean`, `earlier report/AxiomAudit.lean`); these are internal archive comments only and are sanitized in comments by the export helper. They are not public-tree leaks because none of these files is in the public tree yet.

### Imports and module names

- Authored report cores import only `Init`, `Std`, `Init.Omega`, or their own staged module path. One import requires staged layout: report package 377 `AxiomAudit.lean:1` imports `YM.earlier report.MoonshotCore` while `MoonshotCore.lean` sits at the package root and `run_lean_audit.sh` copies it to `build/leanroot/YM/earlier report/MoonshotCore.lean`; no other report unresolved import was found.
- No duplicate module paths were found among authored report files after copies were excluded.
- Distinctive basename collision hazard: report package 177 `lean/C09Core.lean` (namespace `W39C09`, imports `Std`) has the same basename as the already-public `lean/YM/C09CORE/C09Core.lean` (namespace `earlier report`, imports `Init`, different hash and wrong theorems). Candidate integrator action: never stage the package 177 file at `lean/YM/C09CORE/C09Core.lean`; use a distinct public path such as `lean/YM/W39C09/C09Core.lean`.

### Statement-fidelity and axiom-log table (adjudicated)

| report package | Core artifact | Core imports | Actual theorems | Report claim / audit result |
| --- | --- | --- | ---: | --- |
| 017 tuned-box | `earlier report.lean` | `Init` | 36 | Report says 36 theorems and 23 audited; `axioms.log` 23/23 standard-only, 0 bad. PASS. |
| 037 principal | `earlier report.lean` | `Init` | 42 | Report requires 31 statements; `axioms.log` 32/32 standard-only. PASS. |
| 057 toron | `earlier report.lean` | `Init` | 23 | Report lists 23 declarations; `axioms.log` and `lean.log` 23/23 standard-only. PASS. |
| 077 certificate | `YM/earlier report/Core.lean` | `Init`, `YM.earlier report.CertData` | 53 | `CertData` present in tree; `lean_axiom_audit.log` 12/12 standard-only. PASS. |
| 117 fibre | `FibreW39Core.lean` | `Init` | 29 | Report claims 21 theorem groups; `lean_audit.log` 21/21 standard-only. PASS. |
| 137 SDPI finite | `YM/earlier report/SDPIFinite.lean` | `YM.earlier report.Core` (transitively `Init`) | 34 | Report says 34 new theorems; `axiom_audit.log` 34/34 standard-only. PASS. Report line 84 independently flags the stale public sorry claim (corroborates C2). |
| 157 H2 | `H2Core.lean` | `Init` | 41 | Report says 14 main audited; `axiom_audit.log` 14/14 standard-only. PASS. |
| 177 C09 | `lean/C09Core.lean` | `Std` | 8 | Report says imports only `Std` and lists six named theorems; all six present; `compile.log` 6/6 standard-only. PASS. Basename collision note above. |
| 197 C10 | `lean/C10Core.lean` | `Init` | 50 | Report says 50 theorems; `logs/axiom_audit.log` 50/50 standard-only. PASS. |
| 217 formal | `FormalCore.lean` | `Init` | 21 | Report says 17 audited; `lean_build.log` 17/17 standard-only. PASS. |
| 257 C13 | `W39C13Core.lean` | `Init` | 38 | `lean_axioms.log` 17/17 standard-only. PASS. |
| 277 core | `earlier report.lean` | `Init`, `Init.Omega` | 18 | `lean_compile.log` 17/17 standard-only. PASS. |
| 297 positive tower | `earlier report.lean` | `Init` | 32 | Report says 32 theorems; `axioms.log` 32/32 standard-only. PASS. |
| 317 C16 | `W39C16_Core.lean` | `Init` | 36 | Report says 36 theorems; `axiom_audit.log` 36/36 standard-only. PASS. |
| 337 C16? | `earlier report.lean` | `Init` | 12 | No report yet; core compiles statically clean. PASS (static). |
| 357 coherence | `earlier report.lean` | `Init` | 32 | Report says 32 headline theorems; `audit.log` 32/32 standard-only. PASS. |
| 377 moonshot | `MoonshotCore.lean` | `Init` | 41 | Report says 41 theorems; `axiom_audit.log` 41/41 standard-only. PASS. |
| 397 hostile phoenix | `Core.lean` | `Init` | 50 | Report says 50 theorems; `logs/axiom_audit.log` 50/50 standard-only. PASS. |
| 097 / 427 | `SigPack.lean` / `probe.lean` | `Init` | 0 core | Probe/exploratory artifacts, not theorem submissions; no banned tokens. |

- Axiom logs checked: every `depends on axioms` bracket is a subset of `{propext, Classical.choice, Quot.sound}` or says `does not depend on any axioms`; no `sorryAx`, `native_decide.ax`, `Lean.ofReduceBool`, or `trustCompiler` appears in any audited log. Two audit log lines contain the literal phrase "no sorryAx" / "PASS AXIOM_no_sorryAx" as a pass report, not as an axiom dependency.
- The static theorem-count flags for "97 theorem" in package 017 and "58 theorems" in package 137 were parser false positives from seed sentences ("a prior wave's 025/069/086/097 theorem statements" and "a seed package's 58 theorems"); adjudicated PASS above.

---

## 3. Ledger movement and remaining open items

- Opening exploited: the public guide's blanket claims and counts, plus unverified report Lean cores and their audit logs.
- Result: line-locked static verdict register above; public docs/imports/declarations are incorrect or stale in five distinct ways (C1-C5), while authored report Lean cores pass code-level banned-token checks, statement-count checks, and standard-axiom log checks.
- Ledger status change: Campaign 21 L7 Lean/statement-fidelity sub-lane moved from unverified to a line-locked register with explicit integrator patch candidates; global G23 certification/Lean closure receives the audit input. Remaining OPEN: kernel replay of the 20 report packages (not performed here to avoid concurrent heavy builds), public integrator application of C1-C5, and all actual 4D SU(2) Wilson claims which remain untouched and open.
- Reproduction: `python3 lean_audit.py` in the audit work directory regenerates `RESULTS.json` and the transcript; the audit is pure Python standard library, deterministic, and read-only. Snapshot counts and file hashes are recorded in `RESULTS.json`.

---

**Scope guard:** This is a static source and documentation audit. It does not prove or refute any mathematical theorem, does not replace a Lean kernel build, and does not promote any finite, model, or report Lean result to an actual 4D SU(2) Wilson statement.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
