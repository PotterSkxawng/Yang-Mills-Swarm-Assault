# Lean statement fidelity and canonical module map

## Integrator card

- **Exact claims / labels:** Static, line-locked source audit (`PROVED` as source-level verdicts, each with a file:line witness and a deterministic pure-standard-library check log; no mathematical theorem is proved or refuted here). Public tree verdict: `FAIL` on one blanket statement-policy claim, two unresolved local imports, ten duplicate qualified declarations, stale Lean-file and module-map counts, incomplete module-map coverage, one absent set of ledger file references, one stale strong-coupling headline, and one unindexed report. No actual-Wilson statement is promoted; actual 4D SU(2) Wilson targets remain `OPEN`.
- **Scope:** public tree snapshot 2026-12-25T18:15:54Z. `lean/`: 193 `.lean` files = 191 under `YM/` (83 module directories plus 9 top-level files) plus 2 root files; 94 canonical module groups; 6 standalone `.lean` files under `research/`; 1,741 Markdown files; `scripts/check_docs.py` returns PASS with 21,400 relative links. The correction audit and style audit pass on the repository at this snapshot.
- **Constants:** 193 workspace `.lean` files; 94 canonical groups (83 `YM/` directories, 9 `YM/` top-level files, 2 root files); 57,236 lines; 3,748 theorem/lemma declaration lines; 3 code `sorry` in 2 library files; 3 `native_decide` in 1 root-level non-library file; 0 custom `axiom`, `admit`, `unsafe`, or `implemented_by`; 2 unresolved local imports; 10 duplicate namespace-qualified declarations; 34 of 94 groups named in the `docs/FORMALIZATION.md` map and 60 omitted; 25 Mathlib-importing groups and 69 Init/core or local-import-only groups; 1 report file absent from `research/INDEX.md` (`EXACT_SERIES16_AUDIT.md`); 702 backticked `.lean` references (221 unique) in 110 historical reports do not match a public `.lean` path; 319 research Markdown files carry sanitizer placeholder tokens (7,367 occurrences).
- **One-line public summary:** Read-only audit of the public Lean tree and documentation finds a false no-`sorry`/no-`native_decide` policy claim, two broken imports that break `lake build`, ten duplicate qualified declarations, stale Lean counts and a partial module map, absent ledger references, and inbox pre-merge layout fixes, with exact candidate patches and a complete 94-group canonical module map.
- **Ledger item moved:** support audit only; no G53 row is changed or promoted; actual 4D SU(2) Wilson targets remain `OPEN`.

## 1. Method and checks

Pure Python 3 standard-library checks walk the public tree read-only. Lean comments are stripped while preserving line numbers and columns. The checks resolve every local `YM.*` import against the module map, hash every `.lean` file for content duplicates, track namespace and section blocks to compare namespace-qualified theorem and lemma names across files, reconcile documented counts against the tree, and scan the submission queue for Lean-file records and destination collisions. No Lean build was run (no Mathlib cache is present); compile and axiom verdicts are static source verdicts. Prior public reports record kernel replays for the pure-core modules.

The deterministic check log is `research/checks/LEAN_STATEMENT_FIDELITY_LOG.txt` (37 checks, 37 PASS, 0 FAIL at snapshot, including four negative controls). The machine-readable canonical map is `research/checks/LEAN_MODULE_MAP.json` (94 groups with exact member file lists, line counts, declaration counts, infrastructure class, theme, and role).

### 1.1 Checks that passed at snapshot

- `scripts/check_docs.py`: PASS, 1,741 Markdown files, 21,400 relative links, 27 required files.
- 193 workspace `.lean` files = 191 under `YM/` + 2 root files; 94 canonical groups; 0 duplicate file-content hashes.
- 0 code-level custom `axiom` declarations, 0 `admit`, 0 `unsafe`, 0 `implemented_by`.
- All `YM.*` imports resolve except the two listed in F2.
- The 20 Lean file records in the Wave 52 and Wave 53 inbox submissions contain 0 code-level `sorry`, `admit`, or `native_decide` tokens; every inspected submission header states that actual Wilson targets remain OPEN.
- No public Lean theorem proves the Clay target: the only declaration named `yangMillsExistenceAndMassGap` is the draft placeholder at `lean/YM/ChallengeV02/YMChallengeV02.lean:625` with `by sorry`.

## 2. Findings and candidate patches

| ID | Severity | Witness | Verdict and evidence | Candidate patch (integrator) |
| --- | --- | --- | --- | --- |
| F1 | High | `docs/FORMALIZATION.md:27,83`; `lean/YM/ChallengeV02/YMChallengeV02.lean:625`; `lean/YM/report/Target.lean:57,75`; `lean/earlier report.lean:20,25,31` | Blanket claim "The source files avoid `sorry`, custom `axiom` declarations, and `native_decide`" is false. Code-only scan finds 3 `sorry` in 2 library files (including the draft Clay target placeholder `yangMillsExistenceAndMassGap : YangMillsTarget := by sorry`) and 3 `native_decide` in root `earlier report.lean`, which is outside the `YM` library and whose own public report already says it must be repaired before merge. | Replace the blanket sentences at `docs/FORMALIZATION.md:27-28` and `:83` with the scoped paragraph in section 2.1; optionally replace the three `native_decide` proofs by `decide` or explicit arithmetic proofs, or drop the root file from the public tree. |
| F2 | High | `lean/YM/C17Series/AxiomAudit.lean:2`; `lean/YM/earlier report/Core.lean:1` | Two unresolved local imports break `lake build`: `import YM.earlier report.earlier report` has no public module, and `import YM.earlier report.SDPIFinite` has no public module. Both imported files exist only in earlier wave work and were not included in the merged submission packages. | `C17Series/AxiomAudit.lean:2`: replace with `import YM.C17Series.Core`; all 12 `#print axioms YM.W39C17.*` names exist in `C17Series/Core.lean` (namespace `YM.W39C17`). `earlier report/Core.lean:1`: add `lean/YM/earlier report/SDPIFinite.lean` (namespace `YM.SDPI137`, `import YM.earlier report.Core`, which is present) from the earlier report SDPI finite module artifact, or inline the needed definitions. |
| F3 | Medium | `lean/YM/C11FormalCore.lean` vs `lean/YM/C11FormalCore/FormalCore.lean` (8 names); `lean/YM/report/BlockAlgebra.lean` vs `lean/YM/report/Test.lean` (2 names) | Ten namespace-qualified theorem names are declared in two public modules each: `FormalCore.Wick.count_2`, `count_4`, `count_6`, `six_legs_split`, `pairings_sum`, `p0_six_exponent_false`, `p0_witness_values`, `FormalCore.Constants.exponent_transfer`; `YM.report.rat_sq_nonneg`, `YM.report.psd2_iff`. No public module imports either colliding pair at snapshot, so single-module builds can pass, but any module importing both fails with duplicate declarations. | Keep one canonical `C11FormalCore`: the subdirectory module (`YM/C11FormalCore/FormalCore.lean`, 473 lines, 49 declarations) is the expanded version with explicit `import Init`; remove or archive the root `YM/C11FormalCore.lean` (183 lines, 21 declarations), which no public module imports. Remove or rename `YM/report/Test.lean` (sanity duplicate; 2 colliding declarations) or change its namespace. |
| F4 | Medium | `docs/FORMALIZATION.md:7,61-72`; `README.md:7,79,105`; `docs/ATTACK_MAP.md:6` | Counts and map are stale or partial. Actual: 193 `.lean` files in `lean/` = 191 under `YM/` (83 directories + 9 top-level files) + 2 root files; 94 canonical groups. Docs say 191 files across 83 module groups. The `docs/FORMALIZATION.md` table names only 34 of 94 groups; 60 groups are omitted, including all earlier working reports/report rational cores and campaign cores. Six standalone `.lean` files under `research/` are outside the workspace count. | Apply the count and module-map patch in section 2.2, and replace or extend the `docs/FORMALIZATION.md` table using the canonical 94-row table in section 3 and the JSON member list. State the 6 standalone research `.lean` files separately as non-library certificates. |
| F5 | Medium | `README.md:108` | Documentation-graph metric says `1691 documents, 1,300+ links`; `scripts/check_docs.py` reports 1,741 Markdown files and 21,400 relative links at snapshot (document count grows as the integrator merges reports). | Replace with `1,741 documents, 21,400+ relative links` at merge time, or remove numeric link and document counts from the table to avoid drift. |
| F6 | Medium | `ledger/CLAIMS.md:3` and `:5`; `ledger/README.md:8` | Header references `claims.json` (machine-readable twin), `sources/MANIFEST.md`, `sources/raw/`, and `sources/text/`; none exists in the repository (`ledger/` contains only `CLAIMS.md`, `MANIFEST-sources.md`, `README.md`; `ledger/README.md` says raw sources and extracted text are not redistributed). | Rewrite the header line as in section 2.3, pointing to `MANIFEST-sources.md`, dropping `claims.json` unless the JSON is added, and marking raw and extracted sources as not redistributed. |
| F7 | Medium | `research/EXACT_SERIES16_AUDIT.md` (108 lines, dated 2026-12-23) | The only report file missing from `research/INDEX.md`: 1,716 Markdown files excluding `INDEX.md`, 1,715 index rows, and this file is not indexed. It is a finite exact-series report labelled `PROVED`/`NUMERICAL` with no actual-Wilson claim. | Add an index row in the series section: `| [EXACT_SERIES16_AUDIT.md](EXACT_SERIES16_AUDIT.md) | Exact series and spin-network enumeration through beta^16/area 16: corrected beta^16 coefficient, area-16 support audit, and Borel t=2 strengthening. |` |
| F8 | Medium | `STATUS.md:27-30` vs `RESULTS.md:286,291` and `ERRATA.md:48-51` | Stale conditional strong-coupling headline: `STATUS.md` says the conditional hybrid `(G2-rest)` certificate reaches `beta_W = 0.539`, while later verified results record conditional `0.5402` and `0.556` certificates; `ERRATA.md` states that G2-rest at 0.4/0.5 is not unconditional and the unconditional frontier remains `0.3626`. | Replace the strong-coupling bullet with the corrected paragraph in section 2.4, keeping the explicit conditional-tail caveat and the ERRATA precedence. |
| F9 | Medium | Wave 52/53 inbox Lean submission records | Pre-merge layout and import defects in candidate Lean submissions: see section 2.5. One C15 constructive finite-core audit imports absent `YM.C15Core.Core` while both files are destined for `research/`; four candidate `.lean` files target `research/`; one Wave 53 core targets `lean/SD_FRAME/` outside the `YM` library; five duplicate identical manifests exist; new `YM/report/...` and `YM/W53_BOREL/...` targets need module-map rows when merged. | Apply the per-submission fixes in section 2.5 before merge; process only the latest manifest for duplicate identical submissions. |
| F10 | Low | `research/LEAN_FIDELITY_AUDIT.md:3-4,12,167`; 319 research Markdown files | Historical Lean fidelity report is stale and sanitizer-corrupted: its scope line contains `{report,...}` placeholder paths; it cites `lean/YM/report/Target.lean` (now `YM/report/Target.lean` with 2 `sorry`), says code `sorry` appears only there and no `native_decide` occurs in audited modules, and does not cover the 3 `native_decide` in root `earlier report.lean` or later earlier working reports/report modules. Across `research/`, 319 Markdown files contain 7,367 placeholder tokens (an earlier working report substitutions) and 702 backticked `.lean` references (221 unique) in 110 files do not match a public path; the worst files are `ROUTE_MAP_OPENINGS_1_13.md` (268), `CHIEF_REFEREE_C13_C17.md` (183), `C18_LEDGER_LANE_AUDIT.md` (177), `C08_EXTERNAL_OPENINGS_TOP5_W40.md` (165), `W38_C05_C08_Chief_Referee_Triage_Certified_Errata_Replication_and_Regi.md` (160), and `LEAN_HUMAN_MAP.md` (110). | Add a dated update note at the top of `research/LEAN_FIDELITY_AUDIT.md` and `research/LEAN_HUMAN_MAP.md` stating that paths and token counts are a historical snapshot and that this audit supersedes the current-tree statements. Do not bulk-rewrite historical reports; `scripts/check_docs.py` passes on all Markdown links. |

### 2.1 Candidate patch for `docs/FORMALIZATION.md` policy text (F1)

Replace lines 23-28 (the paragraph beginning "Proved declarations use only the standard Lean axioms") with:

```markdown
Proved declarations use only the standard Lean axioms:

`[propext, Classical.choice, Quot.sound]`

No source file declares a custom `axiom` or uses `admit`, `unsafe`, or `implemented_by`.
Three placeholder declarations in two library files use `sorry`: `YM/report/Target.lean:57,75`
and the draft target `YM/ChallengeV02/YMChallengeV02.lean:625` (`yangMillsExistenceAndMassGap`).
One root-level file outside the `YM` library, `lean/earlier report.lean:20,25,31`, uses
`native_decide`. Every other theorem or lemma is checked without these devices. The
[Lean fidelity audit](../research/LEAN_FIDELITY_AUDIT.md) (historical snapshot) and
[Smith Lean audit](../research/SMITH_LEAN_AUDIT.md) record statement-fidelity checks
between formal statements and the working reports.
```

Replace line 83 ("2. It avoids `sorry`, custom axioms, and `native_decide`.") with:

```markdown
2. It avoids `sorry`, custom axioms, and `native_decide`, except documented placeholder
   targets or root-level non-library files.
```

Also add a warning after the module-map intro in `docs/FORMALIZATION.md`: the declaration named `yangMillsExistenceAndMassGap` in `YM/ChallengeV02/YMChallengeV02.lean` is an unproved draft target placeholder (`by sorry`), not a proof of the Clay target.

### 2.2 Candidate patch for counts and module map (F4)

- `docs/FORMALIZATION.md:7`: replace with "The workspace currently contains 193 Lean source files across 94 canonical module groups: 191 files under `YM/` (83 module directories plus 9 top-level files) and 2 root-level files."
- `README.md:7`: badge `Lean 4: 193 source files`.
- `README.md:79`: diagram node `Lean 4 workspace<br/>193 source files, 94 module groups`.
- `README.md:105`: table row `193 files across 94 module groups`.
- `docs/ATTACK_MAP.md:6`: "and 193 Lean source files".
- `docs/FORMALIZATION.md` module-map table: replace the 10-theme, 34-group partial table with the canonical 94-group table in section 3 (or add the missing 60 groups and a footnote that the JSON map lists the exact member files). State that the 2 root-level files are outside the `YM` Lake library and that 6 standalone `.lean` files under `research/` are non-library certificates listed in section 3.3.

### 2.3 Candidate patch for `ledger/CLAIMS.md` header (F6)

Replace line 3 with:

```markdown
Generated 2026-12-20. SHA-256 provenance: `MANIFEST-sources.md`. Raw source files and extracted text are not redistributed; see `README.md`.
```

In line 5, mark extracted text as not redistributed: "Extracted plain-text copies (not redistributed) under `sources/text/` are derived, not primary."

### 2.4 Candidate patch for `STATUS.md` strong-coupling bullet (F8)

Replace lines 27-30 with:

```markdown
- **Strong coupling.** Conditional star/flow bounds reach `beta_W <= 0.3637`, and refined
  conditional hybrid `(G2-rest)` certificates reach `beta_W = 0.5402` and `0.556` with exact
  interval brackets, conditional on the unproved all-order multi-sheet tail count. Full
  finite-volume confinement certificates stop below `beta_W = 0.001836866`; the unconditional
  frontier remains near `0.3626`. The crossover is near `2.2`, so local strong-coupling
  methods cannot bridge it.
```

### 2.5 Pre-merge fixes for Wave 52 and Wave 53 Lean submissions (F9)

The queue snapshot contains 20 Lean file records across Wave 52 and Wave 53 manifests. Static scan finds no code-level `sorry`, `admit`, or `native_decide` in these records, and every inspected header carries an explicit actual-Wilson scope wall. The following pre-merge defects were found.

1. **C15 constructive finite-core submission (2 Lean files under `research/`).** Destinations are `research/constructive_uv_os_mass_gap_core_w52.lean` and `research/constructive_uv_os_mass_gap_axiom_audit_w52.lean`. The audit file line 1 is `import YM.C15Core.Core`, but no `lean/YM/C15Core/Core.lean` exists or is packaged; the core is destined for `research/` and uses namespace `YM.C15Core`. Candidate fix: move core to `lean/YM/C15Core/Core.lean` and audit to `lean/YM/C15Core/AxiomAudit.lean` (then the import resolves and `lake build` covers both), or keep both under `research/` as standalone files and drop the Lean library import. The core's own scope wall (lines 20-24) states that no actual 4D SU(2) Wilson existence, UV-OS, continuum limit, mass gap, or Clay statement is formalized; its report title and file name should be captioned as a finite rational core, not as a continuum or mass-gap theorem.
2. **Research-destination Lean files.** Four candidate files target `research/`: `research/SCHWINGER_DYSON_FRAME_SDCore.lean`, `research/code/C23L7_Core.lean`, and the two C15 files above. They are not part of the `YM` library or the 94-group module map. Either relocate them under `lean/YM/...` (with namespace and import fixes) or document them explicitly as standalone non-library certificates, together with the 6 existing standalone `.lean` files under `research/` (`FLUX_TWIST_CORE/lean/Audit.lean`, `FLUX_TWIST_CORE/lean/YM/FluxTwist/CertData.lean`, `FLUX_TWIST_CORE/lean/YM/FluxTwist/Core.lean`, `MOONSHOT_FINITE_ALGEBRAIC_CORE_AxiomAudit.lean`, `MOONSHOT_FINITE_ALGEBRAIC_CORE_MoonshotCore.lean`, `W39_SIGPACK_AxiomAudit.lean`).
3. **Wave 53 SD-frame core outside the library.** Destination `lean/SD_FRAME/SDCoreW53.lean` is outside the `YM` library directory and will not be built by `lake build`; its module group would not be counted in the workspace map. Candidate fix: relocate to `lean/YM/SD_Frame/SDCore.lean` or document it as a standalone non-library certificate; ensure the integrator comment sanitizer removes the internal slot label from its header comment (the export sanitizer already rewrites comment slot tokens).
4. **New `YM/` targets.** Two Wave 53 submissions target `lean/YM/report/PCFWeightedCore.lean`, `lean/YM/report/PCFWeightedGeometry.lean`, and `lean/YM/W53_BOREL/BorelBeta18Reconcile.lean`; these are inside the `YM` library and should be added to the canonical map (three new groups, two files plus one file) when merged. Their headers state that actual Wilson targets remain OPEN.
5. **Duplicate identical manifests.** Five excess manifests duplicate earlier ones with identical file hashes: two manifests for the E_WILSON finite rational core (2 Lean files), two for the toron Hessian rational core (1 Lean file), and three for the weighted-coherence core (2 Lean files). Process the latest manifest only; do not merge duplicates.
6. **C15 finite-core naming and statement fidelity.** Title/name overclaim risk only: the Lean core and report explicitly say finite-dimensional/rational/abstract and actual Wilson/Clay remain OPEN; keep that scope wall visible in the public summary and index entry.

## 3. Canonical Lean module map (snapshot 2026-12-25T18:15:54Z)

### 3.1 Definition and totals

A canonical group is one `YM/` subdirectory containing Lean files (83), one top-level `YM/*.lean` file (9), or one root-level `lean/*.lean` file (2): 94 groups, 193 files, 57,236 lines, and 3,748 theorem/lemma declaration lines. The `YM` Lake library builds the 83 directory groups plus the 9 top-level `YM/` files; the two root files are outside the library. Standalone `.lean` files under `research/` (6) are listed separately in section 3.3 and are not library modules.

| Theme | Groups |
| --- | ---: |
| Later-wave rational certificates, coherence/SDPI/transfer cores, and referee cores | 39 |
| Campaign cores and exact rational certificates | 15 |
| Block inequalities and conditional split theorems | 7 |
| Mixed-aspect comparison and tuning | 7 |
| Transfer spectra and spectral criteria | 7 |
| Existence-side rational/transfer cores and strict-gap certificates | 6 |
| Finite-volume criteria and reconstruction | 4 |
| Flow and constants | 3 |
| Exact rational certificates | 2 |
| Cavalry rational lemmas | 1 |
| Principal-box flux and pinned core | 1 |
| Rational dyadic tower core | 1 |
| Sanity and auxiliary modules | 1 |
| **Total** | **94** |

Infrastructure class: 25 groups import Mathlib (or a Mathlib module) directly; 69 groups import only Init or local YM modules. 34 groups are named in the current `docs/FORMALIZATION.md` map; 60 are omitted.

### 3.2 Canonical 94-group inventory

Every group below is a source-text module group; the JSON artifact `research/checks/LEAN_MODULE_MAP.json` lists the exact member files for each group. Infrastructure `Mathlib` means at least one direct Mathlib import; `Init/core` means Init-only or local-import-only. The Role column is the first module-docstring line (sanitized placeholder `[archived label]` retained where the historical export replaced a slot token).

| Group | Theme | Files | Lines | Declarations | Infrastructure | Role |
| --- | --- | ---: | ---: | ---: | --- | --- |
| `YM/report/` | Transfer/spectral | 2 | 684 | 46 | Mathlib | [archived label]: Finite transfer spectra and the telescoping purity defect |
| `YM/report/` | Transfer/spectral | 5 | 1414 | 98 | Mathlib | report.Core - sharp FVC constants and the exact purity root |
| `YM/report/` | Transfer/spectral | 5 | 1197 | 38 | Mathlib | WP2-A: One-Cube constants and algebraic lemmas |
| `YM/report/` | Transfer/spectral | 3 | 944 | 41 | Mathlib | Dyadic defect doubling (Smith, Lemma 10.75 / Proposition 10.76, deterministic core) |
| `YM/report/` | Transfer/spectral | 2 | 363 | 13 | Init/core | YM.report.BlockAlgebra |
| `YM/report/` | Transfer/spectral | 3 | 660 | 34 | Mathlib | report.FiniteSpectrum - exact finite-`N` spectral criterion |
| `YM/report/` | Transfer/spectral | 3 | 1086 | 67 | Mathlib | Abstract covariance-decay lemma (Proposition 669 core) and report bridge |
| `YM/report/` | Mixed-aspect | 3 | 849 | 66 | Mathlib | [archived label]: Instances of the report limit interfaces |
| `YM/report/` | Mixed-aspect | 5 | 872 | 48 | Mathlib | report: Abstract block-bootstrap algebra (Theorems 100/101, Corollary 102) |
| `YM/report/` | Mixed-aspect | 4 | 558 | 24 | Mathlib | [archived label]: along-tuning `(B°)` ⇒ Smith defect bound at a fixed physical side |
| `YM/report/` | Mixed-aspect | 3 | 827 | 51 | Mathlib | [archived label]: negative witness for the corrected physical-cube bridge |
| `YM/report/` | Mixed-aspect | 3 | 514 | 19 | Mathlib | report.AlongTuning - Theorem 13(a) and the along-tuning `(B°) ⇒ D` bound |
| `YM/report/` | Mixed-aspect | 5 | 1859 | 111 | Mathlib | [archived label]: Theorem 12 (ascent from one cube) |
| `YM/report/` | Mixed-aspect | 5 | 862 | 29 | Mathlib | [archived label]: From integer-time lattice decay to dyadic semigroup bounds |
| `YM/report/` | Finite-volume | 4 | 1149 | 34 | Mathlib | [archived label]: Finite-lattice Riemann-sum cancellation (Theorem A, Step 2) |
| `YM/report/` | Finite-volume | 5 | 1074 | 32 | Mathlib | [archived label]: elementary exponential/polynomial absorption lemmas |
| `YM/report/` | Finite-volume | 3 | 812 | 53 | Mathlib | [archived label]: A non-vacuous limit bridge for report |
| `YM/report/` | Finite-volume | 5 | 1272 | 90 | Mathlib | report.Basic - abstract transfer-spectrum objects and the sharp purity function |
| `YM/report/` | Block inequalities | 3 | 813 | 36 | Mathlib | report: Abstract block-bootstrap algebra (Thm 100) |
| `YM/report/` | Block inequalities | 4 | 842 | 52 | Mathlib | [archived label]: finite-dimensional / normed-space adapted norm (Lemma 3.2) |
| `YM/report/` | Block inequalities | 3 | 907 | 23 | Mathlib | [archived label]: Finite-dimensional transfer-spectrum interface for `YM.report.PSTS` |
| `YM/report/` | Block inequalities | 1 | 850 | 152 | Init/core | report.Proved - machine-checked output of the bounded auto-lemma loop |
| `YM/report/` | Block inequalities | 4 | 1354 | 64 | Mathlib | YM.report.Constants |
| `YM/report/` | Block inequalities | 1 | 943 | 47 | Init/core | report.H2Avg - averaged H2 split theorem, BL→X_avg, dyadic product convergence |
| `YM/report/` | Block inequalities | 1 | 1147 | 63 | Init/core | YM.[archived label].BlockAlgebra |
| `YM/ChallengeV02/` | Flow/constants | 1 | 630 | 2 | Mathlib | 1. Spacetime, Lorentz/Poincaré group |
| `YM/report/` | Flow/constants | 3 | 1093 | 41 | Mathlib | Scalar two-loop reference orbit: comparison, exact shooting, forward window |
| `YM/report/` | Flow/constants | 2 | 1022 | 40 | Mathlib | Propagation of one-step monotonicity `(H4)` to the `N`-step flow map |
| `YM/report/` | Rational certs | 1 | 297 | 22 | Init/core | [archived label]-303: Counterexamples and obstructions with exact rational certificates |
| `YM/report/` | Rational certs | 1 | 671 | 55 | Init/core | YM.[archived label].SDPIGramUpgrades |
| `YM/W36Cavalry.lean` | Cavalry | 1 | 775 | 92 | Init/core | [archived label]-329 - Cavalry Lean: exact rational identities from the [archived label] wave |
| `YM/report/` | Principal flux | 3 | 1003 | 47 | Init/core | YM.[archived label].FluxSplit - exact principal-box flux-split and twist-budget algebra |
| `YM/W37B2/` | Dyadic tower | 1 | 429 | 26 | Init/core | YM.W37B2.TransferTower |
| `YM/Test.lean` | Sanity | 1 | 6 | 0 | Mathlib | (no module docstring) |
| `YM/report/` | Existence-side cores | 1 | 592 | 36 | Init/core | YM.[archived label].RationalSDPITransfer |
| `YM/earlier report/` | Existence-side cores | 2 | 764 | 38 | Init/core | YM.earlier report.Core - rational Gram-margin consumer, dyadic-tower bound, and margin-scale optimizer |
| `YM/report/` | Existence-side cores | 1 | 359 | 16 | Init/core | YM.[archived label].TowerBudget |
| `YM/W37Cavalry.lean` | Existence-side cores | 1 | 591 | 93 | Init/core | [archived label]-380 - [archived label] Cavalry Lean: exact rational certificates from the [archived label] wave |
| `YM/report/` | Existence-side cores | 1 | 477 | 31 | Init/core | [archived label].RationalSDPITransfer |
| `YM/W37R430/` | Existence-side cores | 2 | 423 | 30 | Init/core | [archived label]-430: Rational core for the [archived label]-286 margin--scale optimization |
| `earlier report.lean` | Later-wave cores | 1 | 65 | 7 | Init/core | (no module docstring) |
| `YM/earlier report/` | Later-wave cores | 2 | 307 | 25 | Init/core | YM.earlier report.Core - rational finite-box transfer-spectrum core for Campaign C02 |
| `YM/earlier report.lean` | Later-wave cores | 1 | 532 | 47 | Init/core | Basic Rat helpers |
| `YM/earlier report/` | Later-wave cores | 2 | 2247 | 157 | Init/core | YM.earlier report.FluxLP - [archived label]-066 flux/twist sector rational core |
| `YM/earlier report/` | Later-wave cores | 2 | 379 | 24 | Init/core | YM.earlier report.Core - rational/finite core of campaign C05 |
| `YM/earlier report/` | Later-wave cores | 2 | 325 | 34 | Init/core | YM.earlier report.Core - Campaign C08 rational/finite core |
| `YM/earlier report/` | Later-wave cores | 2 | 853 | 54 | Init/core | Axiom audit: every theorem below must depend only on the standard Lean axioms. |
| `YM/earlier report/` | Later-wave cores | 1 | 379 | 26 | Init/core | YM.earlier report.FibreCore |
| `YM/earlier report/` | Later-wave cores | 4 | 569 | 17 | Init/core | YM.earlier report.Core - sharp SDPI Gram closure and /4 optimizer (rational core) |
| `YM/earlier report/` | Later-wave cores | 2 | 859 | 62 | Init/core | YM.earlier report.Core - C13 rational/finite core |
| `YM/earlier report/` | Later-wave cores | 2 | 726 | 46 | Init/core | YM.earlier report.Core - rational/finite core for Campaign C14 |
| `YM/earlier report/` | Later-wave cores | 1 | 315 | 29 | Init/core | [archived label] / Campaign C15 F1: rational/finite gauge-compression core |
| `YM/earlier report/` | Later-wave cores | 1 | 235 | 16 | Init/core | [archived label] (C17 F1) - machine-checked rational/finite core for L10 / CFN / (SI+) |
| `YM/earlier report/` | Later-wave cores | 2 | 555 | 50 | Init/core | YM.earlier report.Core - machine-checked rational core for Campaign C19 |
| `YM/earlier report/` | Later-wave cores | 1 | 324 | 18 | Init/core | YM.earlier report.DilationCore |
| `YM/earlier report/` | Later-wave cores | 2 | 443 | 34 | Init/core | Finite sums over `{0, ..., k-1}` |
| `YM/earlier report/` | Later-wave cores | 3 | 454 | 19 | Init/core | YM.earlier report.SharpCore - sharp R9 Gram closure and corrected `/4` threshold |
| `YM/earlier report/` | Later-wave cores | 3 | 652 | 27 | Init/core | YM.earlier report.Coherence - exact rational core for product-Gaussian coherence C = 1 |
| `YM/earlier report/` | Later-wave cores | 2 | 709 | 106 | Init/core | YM.W38C23.Beta18Kernel |
| `YM/earlier report/` | Later-wave cores | 3 | 486 | 37 | Init/core | YM.earlier report.Core - sharp (4x) R9 margin-scale optimizer and C_B* closure algebra |
| `YM/earlier report/` | Later-wave cores | 2 | 308 | 15 | Init/core | YM.earlier report.Core - certified algebra for the sharp R9 margin threshold and the [archived label]-222 pair certificate |
| `YM/earlier report/` | Later-wave cores | 1 | 269 | 12 | Init/core | [archived label]-385 referee core (Lean 4, `import Init` only, no Mathlib, no `sorry`, no `axiom`, no `native_decide`) |
| `YM/earlier report/` | Later-wave cores | 1 | 102 | 4 | Init/core | [archived label]-386 adversarial boundary certificates |
| `YM/earlier report/` | Later-wave cores | 2 | 332 | 28 | Init/core | YM.earlier report.Core |
| `YM/earlier report/` | Later-wave cores | 2 | 408 | 40 | Init/core | Auto-generated axiom audit for YM.earlier report.W38RationalCore. |
| `YM/earlier report/` | Later-wave cores | 2 | 102 | 4 | Init/core | YM.earlier report.TowerAll - all-`K` dyadic Gram-tower closure |
| `YM/earlier report/` | Later-wave cores | 2 | 686 | 36 | Init/core | YM.earlier report.Sharp |
| `YM/earlier report/` | Later-wave cores | 2 | 1294 | 46 | Init/core | YM.earlier report.Core - sharp [archived label] scalar SDPI/Gram cores, sharpness, and rational tower bounds |
| `YM/earlier report/` | Later-wave cores | 1 | 67 | 5 | Init/core | YM.earlier report.BoundaryCert |
| `YM/W38C16/` | Later-wave cores | 2 | 321 | 38 | Init/core | YM.W38C16.HarmonicCore |
| `YM/W38C18/` | Later-wave cores | 1 | 395 | 39 | Init/core | W38C18Core |
| `YM/W38C21/` | Later-wave cores | 1 | 562 | 45 | Init/core | Finite sums over `Fin n` over `Rat`, avoiding Mathlib. |
| `YM/W38Cert/` | Later-wave cores | 2 | 193 | 10 | Init/core | [archived label]-381 certified rational power-series core |
| `YM/W38E100/` | Later-wave cores | 1 | 159 | 15 | Init/core | YM.W38E100.TruncationCore |
| `YM/W38F1/` | Later-wave cores | 1 | 263 | 17 | Init/core | YM.W38F1.C22 |
| `YM/earlier report/` | Later-wave cores | 2 | 247 | 36 | Init/core | Auto-generated axiom audit for YM.earlier report.W39C16_Core. |
| `YM/report/` | Later-wave cores | 1 | 408 | 39 | Init/core | CoherenceCore: kernel-checked rational/algebraic core for C05 |
| `YM/earlier report/` | Later-wave cores | 1 | 751 | 71 | Init/core | [archived label]-037 rational and finite algebraic core for the principal-box limit cluster |
| `YM/earlier report/` | Later-wave cores | 2 | 253 | 29 | Init/core | Axiom audit for YM.earlier report.Core. |
| `ToronK238RationalCore.lean` | Campaign cores | 1 | 560 | 28 | Init/core | YM.earlier report.ToronRitzK238RationalCore |
| `YM/C09CORE/` | Campaign cores | 1 | 242 | 62 | Init/core | Campaign C09 formalization of the exact rational/finite core. |
| `YM/C11FormalCore.lean` | Campaign cores | 1 | 183 | 21 | Init/core | Formal finite/combinatorial/rational core for the C11 renormalization chain |
| `YM/C11FormalCore/` | Campaign cores | 1 | 473 | 49 | Init/core | FormalCore: kernel-checked finite / rational / algebraic core (core Lean 4, no Mathlib) |
| `YM/C15FormalAxiomAudit.lean` | Campaign cores | 1 | 35 | 0 | Init/core | (no module docstring) |
| `YM/C15FormalCore.lean` | Campaign cores | 1 | 158 | 32 | Init/core | YM.earlier report.C15Core |
| `YM/C17Series/` | Campaign cores | 2 | 382 | 12 | Init/core | YM.W39C17.CorrectedPartialSeries |
| `YM/Coherence/` | Campaign cores | 1 | 513 | 32 | Init/core | YM.Coherence.SigPack |
| `YM/F1Core/` | Campaign cores | 1 | 303 | 18 | Init/core | [archived label]-277 F1 kernel-checked core for Campaign C14 |
| `YM/MoonshotCore/` | Campaign cores | 2 | 413 | 50 | Init/core | YM.MoonshotCore.Core - finite rational/algebraic core for the hostile moonshot seeds |
| `YM/PrincipalCore.lean` | Campaign cores | 1 | 415 | 42 | Init/core | Rational and finite algebraic core for the principal-box limit cluster |
| `YM/RatCert/` | Campaign cores | 1 | 113 | 23 | Init/core | YM.earlier report.Core |
| `YM/SDPIExact/` | Campaign cores | 1 | 620 | 34 | Init/core | YM.SDPI137.SDPIFinite |
| `YM/SharpGram/` | Campaign cores | 2 | 1059 | 58 | Init/core | Axiom audit for all declarations in `YM.SharpGram.Core`. |
| `YM/ToronK210Core.lean` | Campaign cores | 1 | 249 | 23 | Init/core | YM.ToronK210Core.ToronRitzRationalCore |

### 3.3 Root files, YM top-level files, and standalone research Lean files

- Root-level files outside the `YM` library (2): `ToronK238RationalCore.lean` (1 file, 560 lines, 28 declarations, Init/core, namespace `YM.earlier report.ToronRitzK238RationalCore`), `earlier report.lean` (1 file, 65 lines, 7 declarations, Init/core, 3 `native_decide` uses at lines 20, 25, 31).
- Top-level `YM/` files (9): `C11FormalCore.lean` (collides with `YM/C11FormalCore/FormalCore.lean`, see F3), `C15FormalAxiomAudit.lean`, `C15FormalCore.lean`, `PrincipalCore.lean`, `ToronK210Core.lean`, `W36Cavalry.lean`, `W37Cavalry.lean`, `earlier report.lean`, `Test.lean`.
- Standalone `.lean` files under `research/` outside `lean/` (6): `FLUX_TWIST_CORE/lean/Audit.lean`, `FLUX_TWIST_CORE/lean/YM/FluxTwist/CertData.lean`, `FLUX_TWIST_CORE/lean/YM/FluxTwist/Core.lean`, `MOONSHOT_FINITE_ALGEBRAIC_CORE_AxiomAudit.lean`, `MOONSHOT_FINITE_ALGEBRAIC_CORE_MoonshotCore.lean`, `W39_SIGPACK_AxiomAudit.lean`. These are not `YM` library modules and are not included in the 193-file workspace count.
- `docs/FORMALIZATION.md` currently names 34 groups in its partial table and says 191 files across 83 module groups; the canonical table above supplies all 94 groups and exact counts.

## 4. Clay and actual-Wilson statement-fidelity verdicts

- **No Clay proof in the public Lean tree.** The only declaration with a Clay-target name, `YangMillsV02.yangMillsExistenceAndMassGap : YangMillsTarget`, is `by sorry` at `lean/YM/ChallengeV02/YMChallengeV02.lean:625` (the file itself calls it a draft target with one `sorry`). Every other declaration named `mass_gap_witness`, `mass_gap_of_nontrivial`, or `toy_physical_mass_gap` is an abstract conditional bridge over explicit hypotheses or a toy model. The public documentation's open-problem and status records state that Clay is open and that no Lean artifact is a Clay solution; the false blanket no-`sorry`/no-`native_decide` sentence in `docs/FORMALIZATION.md` is the one statement that must be fixed so readers cannot mistake the placeholder target for a proved declaration.
- **Actual-Wilson scope walls in candidate submissions.** All inspected Wave 52 and Wave 53 Lean headers state that actual 4D SU(2) Wilson targets remain OPEN. The C15 constructive finite-core submission has an explicit scope wall (no actual Wilson existence, UV-OS, continuum limit, mass gap, or Clay statement formalized) despite its file name; the weighted-coherence submission explicitly says no finite-beta actual-Wilson all-order theorem is proved and `PCF_WEIGHTED_COHERENCE` remains OPEN; the SD-frame submission explicitly says it does not prove or refute Smith's analytic source condition (SD) and the actual-Wilson leaf remains OPEN.
- **Strong-coupling thresholds.** Conditional star/flow windows reach `beta_W <= 0.3637`, conditional G2-rest certificates reach `0.5402` and `0.556` only under the unproved all-order multi-sheet tail count, the unconditional frontier stays near `0.3626`, and full finite-volume certificates stop below `0.001836866`; the crossover is near `2.2`. `STATUS.md` currently records only the stale conditional `0.539` value (F8).
- **Numeric constants checked against `ERRATA.md`.** No new conflict was found in the root summaries for `x_crit = 2.711571818e-3`, `X <= 1/8192`, the corrected factor-free flux bound `log(m_f/t_i)` (`6.998509` at `i=0`), `s5# = 0.7879183925`, the one-loop holonomy `2.066494`, and the toron window `9.837231` to `12.091537`. The `0.539` strong-coupling headline is the one stale threshold found in the root docs.

## 5. Reproducibility, controls, and limits

- The audit was read-only. No file in the public tree was modified; no git command was run; no Lean build or download was run.
- Check log: 37 checks, 37 PASS, 0 FAIL at snapshot 2026-12-25T18:15:54Z, plus four in-memory negative controls: injected `native_decide` caught, missing imported module caught, synthetic duplicate qualified declaration caught, and comment stripping retained raw line numbers. The public log is `research/checks/LEAN_STATEMENT_FIDELITY_LOG.txt`.
- Declaration counts are regex counts of theorem/lemma lines; namespace qualification uses namespace and section block tracking and is exact for the files checked here. Static import and token scans do not substitute for a kernel build; the pure-core modules carry their own submitted axiom audits.
- Snapshot counts move as the integrator merges reports and Lean files. Every count in this report is tied to the snapshot timestamp; rerun the check script after any merge.

## See also

- [Formalization guide](../docs/FORMALIZATION.md)
- [Lean workspace](../lean/README.md)
- [Research index](INDEX.md)
- [Open problems](../OPEN_PROBLEMS.md)
- [Errata](../ERRATA.md)
- [Evidence policy](../docs/EVIDENCE_POLICY.md)

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
