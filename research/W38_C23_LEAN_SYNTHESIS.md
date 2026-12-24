# report Campaign C23 synthesis - clean-room Lean verification gate, kernel certification of 40 candidate cores, and statement-fidelity errata

**Compiled:** 2026-12-23 (snapshot UTC 11:52). **Toolchain:** `leanprover/lean4:v4.37.0-rc2` (pinned). **Scope:** pure-core (`import Init`) and public-baseline rational/combinatorial Lean cores; Mathlib-dependent modules are static-audited only. **Nothing here is an actual 4D SU(2) Wilson proof; Clay remains OPEN.**

---

## 0. Verdict at a glance

1. **Certified clean-room kernel gate (`PROVED` computation).** A fresh verification gate (`lean_ci.py`, pure stdlib) copied **40 candidate Lean cores from 34 slots** (15,810 lines) into a clean temporary source tree, compiled their full import closure from source with `lean -o` (no prebuilt `.olean` trusted), auto-generated `#print axioms` for every top-level declaration, and parsed the kernel output. Result: **40/40 compile exit 0; 1,695 declarations audited (1,232 theorems/lemmas + 464 defs); 1,508 declarations depend only on `{propext, Classical.choice, Quot.sound}`, 184 depend on no axioms, 3 have non-standard axioms - all 3 in report from `native_decide`.** No `sorry`, `admit`, custom `axiom`, `opaque`, `unsafe`, `implemented_by`, or `extern` occurs in code in any of the other 39 candidate cores.
2. **Actionable counterexample (`COUNTEREXAMPLE` / hold).** The submitted report Lean core (`lean/W38_117_Core.lean`, 64 lines) uses `native_decide` three times (lines 20, 25, 31). Its three theorems `tripled_cube_counterexample_B`, `cubeFamily_k4`, `cubeFamily_k5_k7` carry local compiler-trust axioms `*_native.native_decide.ax_1_1`, violating the public "standard axioms only / avoid `native_decide`" policy. Replace them by `decide` or explicit proofs before any public merge. The report report does disclose this; the gate independently confirms it and the inbox copy still carries it.
3. **Public Lean tree certified from source (`PROVED` for the replayable closure).** The public tree is **101 `.lean` files, 30,441 lines, 1,287,940 bytes, 33 module directories + 2 root files**, with exactly **3 code-level `sorry` placeholders** in 2 allowlisted files (`YM/ChallengeV02/YMChallengeV02.lean:625`, `YM/report/Target.lean:57,75`), 0 custom `axiom` declarations and 0 `native_decide`. The complete transitive Mathlib-free import closure is **11 modules**; all 11 compile from source in a fresh build with **433 declarations audited: 409 standard-axiom, 24 axiom-free, 0 bad axioms, 0 `sorryAx`**. The other **89 modules** depend on Mathlib (71 direct, 18 transitive) and are **not kernel-replayable locally** because the Mathlib `.olean` files are absent; they are static-audited only.
4. **One genuine public Lean import defect.** `YM/report/AxiomAudit.lean` imports `FluxSplit` and `PinnedCore` without the `YM.report.` module prefix; these are unresolved and Lake cannot build the file as written. It is the only unresolved non-Mathlib import in the public tree.
5. **Statement-fidelity audit.** `docs/FORMALIZATION.md:27` states that source files avoid `sorry`, contradicted by the 3 declared placeholder `sorry`s; its module map omits module group `W37_377` and lists an earlier working report in two rows. Public docs contain 57 `lean/.../*.lean` path references (26 unique), of which **45 references (17 unique paths) in 9 research reports are broken**, all pointing to the nonexistent historical `lean/YM/report/...` directory. `TARGET.md:122` still says no Lean challenge exists. The claimed counts 101 files and 33 module groups are correct. A report line count of 30,542 in one C23 report is an erratum: the true count is 30,441 (off by 101).
6. **Conflict adjudication (product-Gaussian coherence).** report/389 correctly refute report/117's `A`-seam orthogonality step: `<W_{e,+}, W_{ef,++}> = 1/8 ≠ 0` (kernel-checked in report's 40-theorem core). However report's "C=1 unproved" status is **superseded by report's pair-certificate repair**: the exact pair certificate `C_{ij} ≥ 2K_{ij}` proved from capacities, `2^t ≥ 1+t`, and `(x−y)^2 ≥ 0` restores `R_coh(g) ≤ n'^3` (sharp `C=1`) for every mean-zero coarse `g` in the product-Gaussian testbed. The algebraic pair identity and exponential bound are kernel-checked in report (and related identity in report/377). Actual 4D SU(2) Wilson coherence remains `OPEN`.
7. **Reconciliation ledger.** The 40 audited cores contain heavy duplication: 13 files across 9 threads formalize the sharp `/4` Gram closure/threshold (the public `YM.W37_377` still carries the superseded lossy `/16`); 4 formalize coherence/pair algebra; 5 formalize seam row sums; 3 formalize the exact β¹⁶/series arithmetic; 5 formalize tower bounds. The integrator should merge a minimal canonical selection, not the union. No destination-path collisions occur among the 60 Lean files in 34 inbox Lean packages.

---

## 1. Clean-room kernel verification of report candidate cores

**Method.** No prebuilt `.olean` or author-written axiom log is trusted. The gate (pure Python 3 stdlib + the pinned `lean` binary) copies each candidate source into a fresh tree under a canonical module path, resolves imports recursively against the public baseline (`lean/`) plus explicitly listed public-safe extra modules, rejects banned code tokens with a comment/string-aware lexer (nested block comments, docstrings, strings, chars), compiles dependencies and candidate from source with `lean -o`, then writes and runs an audit module containing `#print axioms <name>` for every non-private top-level `theorem`/`lemma`/`def` and parses the results. Allowed axiom sets are subsets of `{propext, Classical.choice, Quot.sound}`; `sorryAx` or any local/native axiom fails.

**Result (snapshot 2026-12-23T11:52:36Z).**

| Metric | Value |
|---|---:|
| Candidate cores / source slots | 40 / 34 |
| Candidate source lines | 15,810 |
| Compiled from source (`lean -o`) | 40 / 40 |
| Top-level declarations auto-audited | 1,695 |
| Theorems + lemmas | 1,232 |
| Definitions | 464 |
| Declarations with standard axioms only | 1,508 |
| Declarations depending on no axioms | 184 |
| Declarations with non-standard axioms | 3 (all report) |
| Hard failures | 2 (same report: banned token + bad axioms) |

report failure detail:
- `tripled_cube_counterexample_B` → `tripled_cube_counterexample_B._native.native_decide.ax_1_1`
- `cubeFamily_k4` → `cubeFamily_k4._native.native_decide.ax_1_1`
- `cubeFamily_k5_k7` → `cubeFamily_k5_k7._native.native_decide.ax_1_1`

Every other candidate (39/40) compiled and passed with standard axioms only or no axioms, including the newly consolidated campaign-specific cores report (103 theorems / 128 audited declarations), report (157 theorems / 196 declarations), report (46 theorems / 53 declarations), report (39 theorems / 50 declarations), report (40 theorems / 65 declarations), report (54 theorems / 77 declarations), report (62 theorems / 80 declarations), report (45 theorems / 62 declarations), and report (4 theorems closing the all-K shifted dyadic tower bound).

---

## 2. Public Lean tree verification and statement fidelity

**Whole-tree snapshot (recomputed from source).** 101 `.lean` files; 30,441 lines; 1,287,940 bytes; 33 module directories + 2 root files (`Test.lean`, `W36Cavalry.lean`). Comment-aware scan: code-level `sorry` occurrences exactly `3` in two files (`YM/ChallengeV02/YMChallengeV02.lean:625`; `YM/report/Target.lean:57,75`); 0 `admit`; 0 custom `axiom` declarations; 0 `native_decide`; 0 `unsafe`; 0 `opaque`.

**Kernel replay of the Mathlib-free closure.** 11 modules compile from scratch and all 433 declarations audit clean (409 with standard axioms, 24 with none, 0 bad, 0 `sorryAx`): `YM/report/{BlockAlgebra,Test}.lean`, `YM/report/SDPIGram.lean`, `YM/report/{FluxSplit,PinnedCore}.lean`, `YM/report/Counterexamples.lean`, `YM/W36Cavalry.lean`, `YM/report/SDPIGramUpgrades.lean`, `YM/W37B2/TransferTower.lean`, `YM/W37_377/{AxiomAudit,Core}.lean`. The remaining 89 modules depend on Mathlib (71 direct + 18 via dependencies); `Mathlib.olean` is absent, so they are static-audited, not freshly kernel-replayed. `YM/report/AxiomAudit.lean` is the single hard defect (bare local imports `FluxSplit`, `PinnedCore`).

**Statement-fidelity table.**

| ID | Finding | Evidence | Action |
|---|---|---|---|
| F1 | `docs/FORMALIZATION.md:27` says source files avoid `sorry`, custom axioms, `native_decide` while 3 declared placeholder `sorry`s exist | exact count/locations above | refine wording: "all modules avoid `sorry` except declared target placeholders in `ChallengeV02` and `report/Target`" |
| F2 | `docs/FORMALIZATION.md` module map omits `W37_377`; an earlier working report appears in two rows | module-group dirs 33; map inspection | add `W37_377`, deduplicate an earlier working report, update counts after merges |
| F3 | 45 broken `lean/YM/report/...` path references (17 unique paths) in 9 research docs | `EXISTENCE_LEAN_AUDIT.md`, `EXISTENCE_LEAN_AUDIT_KIT.md`, `EXISTENCE_LEAN_HYPOTHESIS_MINIMALITY.md`, `LEAN_FIDELITY_AUDIT.md`, `PRINCIPAL_FLUX_LEAN.md`, `SDPIGRAM_LEAN.md`, `SDPIGRAM_LEAN_UPGRADES.md`, `W37_LEAN_GRAM_CORE.md`, `WILSON_PSTS_AUDIT.md` | rewrite to current `lean/YM/...` module paths |
| F4 | Public `YM.W37_377` still states the lossy `/16` threshold `n0(1−a)^2/[16(1+a)]` | public `W37_377/Core.lean` (`K1star`, `opt_threshold_iff`) | add deprecation note / supersede with sharp `/4` module; keep `AxiomAudit.lean` in sync |
| F5 | `YM/report/AxiomAudit.lean` imports `FluxSplit`, `PinnedCore` (unresolved) | fresh import-resolution scan | change to `YM.report.FluxSplit`, `YM.report.PinnedCore` |
| F6 | `TARGET.md:122` says no Lean challenge exists | challenge file present at `lean/YM/ChallengeV02/` | refresh stale sentence |
| F7 | One C23 report prints public-tree line count 30,542 | actual `wc`/lexer count 30,441 | correct to 30,441 |
| F8 | report submitted core uses `native_decide` three times | kernel audit above | replace with `decide` / explicit proof before merge |

---

## 3. C23 technical results and exact constants

| Result | Exact content | Label |
|---|---|---|
| Sharp `/4` Gram threshold | `K1* = n0(1−a)^2/[4(1+a)]`; at `(n0,a)=(2,0)`: old `/16` gives `1/8`, sharp gives `1/2` (exact 4×); boundary `K∞=K0+2K1/(1−a)`; sharp closure `C_B*=(1+K0/n)(1+rK1/(n−K1))` valid for `n>K1` | `PROVED` rational algebra, kernel-checked in multiple cores |
| Closed-link seam row sum | `T_full(n)=64n^3−216n^2+248n−97`; `T_full(2,4,6,8,10)=(47,1535,7439,20831,44783)`; `R_cut=4n^3−18n^2+28n−15`; `T_full−16R_cut=72n^2−200n+143=72(n−25/18)^2+37/9>0` | `PROVED` polynomial identity, kernel-checked (report/387) |
| Product-Gaussian coherence repair | Pair certificate `C_ij = Σ_{e∈Ai∩Aj compat}(d_i/|Ai|+d_j/|Aj|) ≥ 2K_ij`, reduced to `c(2^y/(c+x)+2^x/(c+y)) ≥ 2`; identity numerator `(x−y)^2+(c−1)[c(x+y)+x^2+y^2] ≥ 0`; sharp `C=1`, aligned transverse ratio `2(1−2/n')^2/(3+10n')` = `1/11,4/21,9/34` at `n'=4,6,8`; old `C=2` ratio `2(1−2/n')^2/(1+14/n')` refuted (`1/9>1/11` at `n'=4`) | `PROVED` (product-Gaussian testbed; algebra kernel-checked in report/379/377; capacity step exact finite enumeration and analytic algebra) |
| Cross-`A` Wick counterexample | For `α=(1,1)`: `⟨W_{e,+},W_{e,+}⟩=1/4`, `⟨W_{e,+},W_{e,−}⟩=−1/4`, `⟨W_{ef,++},W_{ef,++}⟩=3/16`, `⟨W_{ef,++},W_{ef,−+}⟩=−1/16`, `⟨W_{e,+},W_{ef,++}⟩=+1/8`, `⟨W_{e,+},W_{ef,−+}⟩=−1/8` | `COUNTEREXAMPLE` to A-seam orthogonality; kernel-checked (report) |
| Fixed-`T` obstruction | `tBlockExcess(6)=288=(4/3)·6^3>6^3` while total transverse-pair `R=288/7=(4/21)·6^3`; per-`T` bound fails at `n'=6` | `COUNTEREXAMPLE` / kernel-checked |
| Exact series arithmetic | `−4103867/11415217766400 + 161/2717908992 = −3427667/11415217766400`; area-16 amplitude sum `15007/4096`; area-16 `C_log` numerator `7683584`; cost-16 chain `−8372560`; `2(9/200)e<1/4` but `(2·9/200+(9/200)^2)e>1/4` for `2717/1000<e<25/9`; `(1/16)^4=1/65536≠1/16384` | `PROVED` rational identities, kernel-checked (report/380/381/389) |
| All-`K` dyadic Gram tower | shifted bound `∏_{j<J} C_{B,j} ≤ (1+K/n0)^M · n0 2^M/(n0 2^M − 2K)` for any shift with `2K<n0 2^M`; recovers `n0/(n0−2K)` at `M=0`; calibration `=3` at `n0=2,K=1,M=1` | `PROVED`, kernel-checked (report) |
| Additive truncation tail bound | Lagrange/Cauchy-Schwarz additive tail bound, attainment/exactness, finite geometric majorant | `PROVED`, kernel-checked (report) |
| Control-limit/escape cores | all-`L` block-spin power-trace identity, two-atom power-trace uniqueness, rational escape/tail-loading obstructions | `PROVED`, kernel-checked (report/321) |

Exact audit candidates table is in the companion CI log (40 rows: line count, theorems, defs, audited declarations, standard-axiom count, axiom-free count, non-standard count). Only report has non-standard count 3; all others 0.

---

## 4. C23 thread map and reconciliation

| Thread(s) | Main deliverable | Status |
|---|---|---|
| report, 377, 378, 379, 382, 383, 387, 389 | kernel-checked sharp `/4` closure/threshold, seam row sums, pair/coherence algebra, series arithmetic, cross-`A` counterexample, report 40-theorem Wick core | all compile and audit PASS; heavy overlap |
| report, 381 | consolidated series core (103 thm) and certified-series core | compile/audit PASS |
| report | new all-`K` shifted dyadic tower theorem closing recorded open Lean-polish item | compile/audit PASS (4 thm) |
| report | lexer-aware policy CI, boundary counterexamples, external static replay audit | PASS; 2 public doc defects flagged |
| report | independent rerun package: static tree audit, rational/poly re-derivation, 7 Init-only public cores kernel-checked, corruption test rejected | PASS; external replay artifacts incomplete (flagged) |
| report | independent inventory/audit scaffold | static audit logs |
| report, 219, 202 | coherence/seam and sharp-closure earlier cores | compile/audit PASS |
| report report | cites public-tree line count 30,542 | erratum: actual 30,441 |

**Duplicate clusters (see reconciliation matrix).** `sharp`: 13 files across report/219/376/378/379/382/383/387/389/437; `coher`: report/377/379/383; `seam`: report/219/382/387/389; `ser16`: report/380/387; `tower`: report/376/379/391/437. Recommended minimal canonical public selection (integrator decision): one sharp-threshold/closure module set, one seam module, one coherence/pair-certificate algebra module, one series core, plus unique campaign cores (report, 049, 100, 117 after `native_decide` fix, 134, 151, 185, 236, 253, 270, 287, 304, 321, 338, 355, 372, 386 boundary, 391 tower). All 60 Lean files in 34 inbox Lean packages have unique destination paths (0 collisions).

---

## 5. Red-team audit and external replay fidelity

- The gate is adversarial to self-reported logs: it recompiles from source and derives axioms itself. A prior run on an in-flight snapshot of report failed (`moving_coboundary_residual` error at line 136); the final snapshot report compiles clean (33 declarations, standard axioms only), demonstrating why only timestamped hashes/logs should be cited.
- Comment-aware stripping is essential: naive grep counts 94 `sorry` hits in the public tree where the code-only count is 3 (91 are prose/docstrings).
- report's lexer selftest (16 cases) and report's corruption test (tampering `1/98 → 1/99` rejected) show the scanner and rational checkers are not no-ops.
- External replay state (static audit only, no local kernel replay): `marikgoldstein/qed3-mass-gap` (Apache-2.0, 396 files, clean static), `bharathsrivats/fisher-lorentz-formalization` (Apache-2.0, 41 files, documented axiom-gate `elab`), `ColinBundschu/mass-gap` (Apache-2.0, 289 files; replay incomplete 137/146, missing axiom log), an external public claim `yang-mills-group/YM` pin `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0; 9,507 source checks OK, no mass gap claim), Alpöge-Sussman (no licence: cite only, not copied). No 4D SU(2) Wilson gap input.

---

## 6. Reproduction

All tools are pure Python 3 stdlib and read-only outside the work directory:
- clean-room candidate gate: `python3 lean_ci.py --manifest manifest.json --out logs/ci_report.json --log logs/ci_report.log --jobs 4`
- public-tree gate: `python3 public_ci.py` (writes `logs/public_ci_report.{json,log}`)
- statement-fidelity audit: `python3 fidelity_audit.py` (writes `logs/fidelity_report.{json,log}`)
- inbox Lean audit: `python3 inbox_lean_audit.py` (writes `logs/inbox_lean_audit.{json,log}`)
- reconciliation matrix: `python3 reconcile.py` (writes `logs/reconcile.log`)

All runs use only the pinned toolchain binary; no network access; no third-party Python packages.

---

## 7. Labels

- `PROVED` (kernel-checked clean-room): 39 of 40 candidate cores (1,692 declarations with standard axioms only or none, 0 `sorryAx`); 11-module public Mathlib-free closure (433 declarations); exact rational identities and sharp `/4` threshold, seam row sum, pair-certificate algebra, β¹⁶ series arithmetic, and all-`K` dyadic tower inequality listed above.
- `COUNTEREXAMPLE`: report `native_decide` local axioms; cross-`A` nonzero inner product `1/8` refuting `A`-seam orthogonality; old `C=2` ratio `1/9>1/11`; old `/16` threshold misclassifying the boundary regime; report line-count discrepancy; broken doc paths and bare imports.
- `ERRATA`: public doc items F1-F8.
- `OPEN`: all actual 4D SU(2) Wilson statements (coherence for all `g`/orders, uniform fibre margin, M2/SDPI, mass gap, Clay); 89 Mathlib-dependent public modules not kernel-replayed locally; incomplete external replay artifacts; product-Gaussian C=1 is proved only in the product-Gaussian testbed, not for Wilson.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
