# Public statement-fidelity and scope audit of the Yang-Mills archive

**Integrator card**

- **Exact claims and labels.** `PROVED` (deterministic audit findings and exact rational/arithmetic testbeds): the public Markdown corpus contains **zero unhedged "solves/proves the Clay or Yang-Mills mass gap" sentences** (917 Markdown files scanned, 426 hedged strong-assertion sentences, 8 toy-plus-Wilson unhedged candidates all benign); exact testbeds pass **66/66** and certify two distinct threshold functions, finite-group separator counts, a positive 2-state toy transfer, and the integer arithmetic of `lean/earlier report.lean`. The archive has concrete statement-fidelity defects: **Lean axiom-policy contradiction** (`native_decide` in public `lean/earlier report.lean` against living-doc policy sentences), **false "avoid sorry" claim** (3 code-level `sorry` placeholders), **threshold symbol collision** (`x_crit = 9.544279e-4` vs `x_crit = 2.711571818e-3`), **stale Lean module map and unresolved bare imports**, **2,944 scrubbed provenance placeholders in 574 Markdown files and 527 broken inline paths**, and one **finite-group arithmetic erratum** (`45 log 5 = 72.412725` printed instead of `72.424706`). Actual 4D SU(2) Wilson estimates and the Clay problem remain `OPEN`; no public document reviewed claims otherwise.
- **Scope.** Read-only snapshot of the public archive at **2026-12-24T04:14:36Z**: 917 Markdown files (893 under `research/`), 165 Lean `.lean` files (164 under `lean/YM/` in 68 module groups plus root `lean/earlier report.lean`), 48,846 Lean lines, 4,288 top-level declarations, 51 primary-source claims, 20 numbered open problems. No public file was edited by this audit. The archive is live and grew rapidly during the audit (from 133 Lean files/50 groups to 165/68); every finding below was rechecked at the final snapshot and full SHA-256 hashes are in the snapshot log.
- **Constants (final snapshot).** Code-level Lean tokens: `sorry` 3 (`lean/YM/ChallengeV02/YMChallengeV02.lean:625`; `lean/YM/report/Target.lean:57,75`), `native_decide` 3 (`lean/earlier report.lean:20,25,31`), `admit`/custom `axiom`/`opaque`/`unsafe`/`implemented_by`/`extern` 0. Unresolved non-Mathlib imports 2 (`lean/YM/report/AxiomAudit.lean:1-2`, bare `FluxSplit`, `PinnedCore`). `docs/FORMALIZATION.md` module map lists 34 unique names against 68 actual groups: **36 groups missing**, an earlier working report and an earlier working report duplicated. Markdown: 917 files, 0 broken Markdown file links, 0 broken inline paths in living docs, **527 broken inline paths in `research/`** (426 missing `research/*.md`, 92 `lean/YM/report/...`, 8 other, 1 script path), **2,944 placeholder hits in 574 files** (`report/<n>` 2,043; `the working archive` 288; `[redacted]` 243; `report report` 166; `lean/YM/report/` 161; `{report,...}` 32; `report-<n>` 11), 199 slot-ID-like tokens in 20 reports. Threshold roots (90-digit Decimal display; exact rational signs in testbeds): `x_crit_MAC = 9.544279026589619e-4`, `x_star = 2.711571818314235e-3`. Exact finite-group defect `45 ln 5 = 72.424706059535`, not `72.412725`. Counts at snapshot: README badge/table 892 reports vs 893 unique local Markdown links in `research/INDEX.md` vs 893 `.md` files in `research/` (including `INDEX.md`); README/Formalization claim 164 Lean files across 68 groups (the `lean/YM/` tree count) vs 165 `.lean` files under `lean/` including the omitted root file; README docs count 918 vs 917 Markdown files on disk.
- **Files.** Working audit artifacts: `audit_fidelity.py`, `audit_report.json`, `audit.log`, `exact_testbeds.py`, `exact_testbeds.log`. Submitted public files: `research/PUBLIC_STATEMENT_FIDELITY_AND_SCOPE_AUDIT.md` and `research/code/statement_fidelity_testbeds.py`.
- **One-line public summary.** Independent read-only audit finds no public claim of a Clay solution and no toy-to-Wilson overclaim in prose, but identifies concrete statement-fidelity defects in Lean policy text, a threshold symbol collision, scrubbed provenance references, a stale Lean module map with broken imports, and one finite-group constant erratum.
- **Opening exploited.** Prior Lean fidelity/statement audits (vacuous bridge, placeholder targets, `sSup` defect, two-Phi adjudication), adversarial finite-group separator tables, and the archive's own OPEN/no-claim policy. The opening is that policy sentences and provenance links had not been rechecked against the enlarged public tree.
- **Ledger item moved.** Statement-fidelity audit of all Lean and public claims against Clay/actual-Wilson statements, plus exposure of unverifiable artifacts: status changed from `OPEN` to "audit delivered with line-locked verdict matrix, exact testbeds 66/66 PASS, and named errata"; actual-Wilson targets remain `OPEN`.

---

## 1. Verdict at a glance

The public archive's **prose discipline is strong**: the official Clay target is quoted correctly (`ledger/CLAIMS.md:52`), every living summary states the problem is open and the actual 4D Wilson weak-coupling estimate is unproved, and a sentence-level scan of all 917 Markdown files found no unhedged public claim of a Clay proof. However, **statement fidelity of the machine-checked layer and of provenance fails in specific, actionable places**:

| ID | Finding | Evidence (final snapshot) | Label | Required action |
|---|---|---|---|---|
| SF1 | **Lean axiom-policy contradiction (high).** Public `lean/earlier report.lean` proves three theorems by `native_decide`, creating local compiler-trust axioms, while living docs say source files avoid `native_decide` and proved declarations use only the standard three axioms. The root file is also omitted from the Lean count and module map. Its theorem `link_cube_count_12` is only the arithmetic identity `12 = 2*(2*3)` and its own comment questions the geometric count. | `lean/earlier report.lean:20,25,31,44-48`; `docs/FORMALIZATION.md:27,83`; `RESULTS.md:103`; `lean/README.md:29-31`; `research/MACHINE_CHECKABLE_CORE_CERTIFICATE.md:14,18,34` | `COUNTEREXAMPLE` to policy text; audit finding `PROVED` | Replace the three `native_decide` proofs by `decide`/explicit proofs or remove the file from public; include it in the inventory/module map, or qualify every standard-axiom/avoid-`native_decide` sentence. |
| SF2 | **False "avoid `sorry`" claim (high).** Living docs say source files avoid `sorry`; three code-level `sorry` placeholders remain in two files, both explicitly labelled placeholders. `report/Target.lean` also calls itself "exact section 3.5" targets while its own notes admit the torus-limit link `hω` is not represented. | `docs/FORMALIZATION.md:27,83`; `lean/YM/ChallengeV02/YMChallengeV02.lean:4,21-24,622-625`; `lean/YM/report/Target.lean:7,11,21-31,42-57,60-75`; `research/STATEMENT_FIDELITY_WP0_EXTERNAL.md:58` | `ERRATUM`; `PROVED` static finding | Change policy wording to "proved modules avoid `sorry`; exactly three placeholders remain in `ChallengeV02` and `report/Target`; none is a proved theorem"; never cite the two target names as proved. |
| SF3 | **Threshold symbol collision (medium).** Living docs call `2.711571818e-3` by the name `x_crit`; the referee report defines `x_crit = 9.5442790266e-4` as the root of `Phi_MAC`, and calls `2.71157182e-3` `x_crit,conv`; another report uses `x_*`; errata use `x_crit*`. | `README.md:126`; `STATUS.md:35`; `RESULTS.md:10`; `docs/GLOSSARY.md:35`; `ERRATA.md:16`; `research/MAC_REFEREE.md:39,247,267`; `research/THRESHOLDS.md:27,104` | `PROVED` exact rational root comparison | Rename the living-doc symbol to `x_*` or `x_crit*` and qualify "sharp threshold" as the best static `C=2` / convex-elongation threshold; keep `x_crit = 9.544279e-4` for `Phi_MAC`. |
| SF4 | **Stale module map and broken imports (medium).** The formalization guide lists 34 unique names against 68 actual `lean/YM/` groups: 36 groups missing (`C09CORE`, `SharpGram`, an earlier working report, an earlier working report, an earlier working report, `W37R430`, `earlier report`, `W38C16`, `W38C18`, `W38C21`, `W38Cert`, `W38E100`, `W38F1`, `earlier report`, `earlier report`, `earlier report`, `earlier report`, `earlier report`, `earlier report`, `earlier report`, `earlier report`, `earlier report`, `earlier report`, `earlier report`, `earlier report`, `earlier report`, `earlier report`, `earlier report`, `earlier report`, `earlier report`, `earlier report`, `earlier report`, `earlier report`, `earlier report`, `earlier report`, `earlier report`); an earlier working report and an earlier working report appear twice; `lean/YM/report/AxiomAudit.lean:1-2` has unresolved bare imports `FluxSplit` and `PinnedCore`. | `docs/FORMALIZATION.md:7,55-76`; `lean/YM/report/AxiomAudit.lean:1-2` | `ERRATUM` / broken import | Regenerate the map; deduplicate an earlier working report, an earlier working report; fix imports to `YM.report.FluxSplit` and `YM.report.PinnedCore`. |
| SF5 | **Scrubbed provenance and unverifiable artifacts (medium).** 2,944 literal placeholder replacements occur in 574 Markdown files and 527 inline artifact paths do not resolve (including 92 `lean/YM/report/...` paths). The public index discloses that reports may cite historical files not in the curated set, but module/path replacements by the literal word an earlier working report and `the working archive` destroy identifiers that are still presented as audit evidence. | Snapshot totals; examples `research/LEAN_FIDELITY_AUDIT.md:3-4,12`; `research/CAVALRY_LEAN.md:11`; `ledger/MANIFEST-sources.md:3`; `lean/YM/report/AxiomAudit.lean`; 199 slot-ID tokens in 20 files | `ERRATUM` / `OPEN` reproducibility defect | Restore real module paths and public artifact hashes, or add a mapping table; at minimum repair the fidelity-audit pointers to current paths (`lean/YM/report/Target.lean`, `lean/YM/report/...`) and remove `the working archive` from the living ledger manifest. |
| SF6 | **Finite-group arithmetic erratum (medium).** The separator table prints `45 log 5 = 72.412725`; exact `45 ln 5 = 72.424706059535`. The referee report of the same opening already prints the correct `72.424706`. All other enumerated group values match. | `research/WALL_BRIDGES_BUDGETS_SEPARATORS.md:155`; correct value `research/OPENING38_WALL_BRIDGE_REFEREE.md:16`; testbeds T2 | `COUNTEREXAMPLE` / erratum | Replace `72.412725` by `72.424706` in the table and record the erratum in `ERRATA.md`. |
| SF7 | **Lean interface caveats still present (low/medium).** `CompactSimpleGroup` has no simplicity/Lie/connected hypothesis and by its own docstring is not allowed to stand for the Clay group, yet the class name implies it; old `YM.report.HasLimitBridge` is trivially inhabited (documented by `report/LimitInstances` and `report/Negative`); refined `YM.report.HasLimitBridge` is non-vacuous. `DeltaPerp` uses `sSup` on a possibly unbounded set and `Theorem_10_18_statement` is a plain `def : Prop`, matching the prior counterexample. | `lean/YM/report/Definitions.lean:95-111`; `lean/YM/report/LimitInstances.lean:12-19`; `lean/YM/report/LimitBridge.lean:10-29`; `lean/YM/report/SpectralCertificate.lean:171-175,262-267`; `reviews/CONSOLIDATED_REVIEW.md:45` | `OPEN` interface fidelity; no proved declaration shown false | Rename `CompactSimpleGroup` (or add connected/Lie/simple fields) before any Clay-scope citation; always qualify which `HasLimitBridge` is meant; fix or relabel `DeltaPerp`/`Theorem_10_18_statement`. |
| SF8 | **Count drift at snapshot (low).** README badge/table report 892 reports, INDEX links 893 local reports, `research/` has 893 `.md` files including `INDEX.md`; Lean count 164 matches `lean/YM/` but omits root `lean/earlier report.lean` (165 total); README docs count 918 vs 917 Markdown files on disk. | Snapshot count line in `audit.log` | `ERRATUM` | Define counts explicitly (for example "reports excluding INDEX" and "Lean files under lean/YM plus root files") and regenerate from a manifest; the archive is being updated live, so counts must be generated, not hand-maintained. |

---

## 2. Positive result: no toy-to-Wilson overclaim in the prose corpus

**Method (deterministic classifier over every Markdown file).** Each of the 917 Markdown files was split into sentences. A strong-assertion pattern flagged sentences asserting that Yang-Mills, the mass gap, or the Clay/Millennium problem is proved, solved, resolved, settled, established, closed, achieved, or that a "proof of" one exists. A hedge/scope pattern classified the hit as negated, conditional, hypothetical, target, toy/model, or open.

**Result.** Of 917 files, **0 sentences were unhedged strong assertions**; **426 strong-assertion sentences were hedged** (disclaimers, negations, conditionals, or scope labels). Eight sentences matched toy-relevant terms plus Wilson terms with an assertion verb and no hedge; manual adjudication found all eight benign:
- `research/BOREL_T2_SADDLE_AND_CONSTRAINED_SUMS.md:11` states a `PROVED` finite-torus saddle on the non-legal shape `(2,2,1,1)` of the finite 4D SU(2) Wilson torus: finite lattice, non-legal shape, not a continuum theorem.
- `research/CERTIFIED_COMPUTATION_2.md:3`, `research/FIBRE_MARGIN_GAUSSIAN_COLLAPSE.md:3`, `research/PRINCIPAL_BOX_TIGHTNESS_REDTEAM.md:5`, and `research/NONABELIAN_LAYERED_SEPARATORS_WALL_BRIDGE_CHAIN.md:3` explicitly say the item is not an actual 4D SU(2) Wilson theorem / lives in constrained pure-link finite-group classes.
- `research/PRINCIPAL_BOX_CTL_INTEGER_TIME_TIGHTNESS_AND_2D_SU2_RATE.md:3` distinguishes a 2D SU(2) rate theorem from "attacks for actual 4D Wilson".
- `research/earlier report.md:25` says the decay "must still be proved uniformly in chaos and for actual Wilson".
- `research/UVWING_NONGAUSSIAN_BARRIER.md:186` says a surviving witness "must be neither ...", a scope constraint, not a claim of proof.

**Living-doc scope check.** `README.md:20` ("The Yang-Mills existence and mass gap problem is unsolved."), `STATUS.md:7-10` ("The Clay problem is open."; actual 4D weak-coupling estimate remains unproved), `OPEN_PROBLEMS.md:81-84` (complete refereed proof required), `docs/EVIDENCE_POLICY.md:9-16` (no-claim rule), `RESULTS.md:101-105` (no Lean artifact presented as a mass-gap proof), `reviews/CONSOLIDATED_REVIEW.md:5-6,65-68` (no entry is a mass-gap proof; "Not accepted as a breakthrough"), and `ERRATA.md:151-154` (Lean/numerical scope warnings) are faithful. `ledger/CLAIMS.md:52` quotes the official Clay statement word for word: "any compact simple gauge group G", nontrivial theory on R4, Wightman/OS-level axioms, and mass gap Delta > 0.

**Label.** `PROVED` audit finding for the corpus scan and living-doc read; this is a negative overclaim finding, not a proof of any Wilson estimate. Actual 4D SU(2) Wilson `E`, `(B_tun)`, `(H1)`, `(H2)`, `(P)`, continuum limit, and mass gap remain `OPEN`.

---

## 3. Statement-fidelity defect details

### SF1. Lean axiom-policy contradiction (`native_decide` in public root file)

The formalization guide says: "The source files avoid `sorry`, custom `axiom` declarations, and `native_decide`." (`docs/FORMALIZATION.md:27`; repeated as a module rule at line 83). `RESULTS.md:103` says "All proved declarations use only `[propext, Classical.choice, Quot.sound]`." `lean/README.md:29-31` says "Proved declarations use only the standard Lean axioms" and "No Lean artifact here is a proof of the Yang-Mills mass gap."

The comment/string-aware code scan of all 165 public `.lean` files finds three `native_decide` tokens, all in `lean/earlier report.lean` at lines 20, 25, and 31:
- line 20: `tripled_cube_counterexample_B`;
- line 25: `cubeFamily_k4`;
- line 31: `cubeFamily_k5_k7`.

The accompanying public report is transparent: `research/MACHINE_CHECKABLE_CORE_CERTIFICATE.md:14` states that the three `native_decide` theorems depend on their local generated `native_decide.ax_1_1` compiler-trust axioms, and line 18 says `native_decide` adds compiler trust. Thus the report and living policy sentences contradict each other. A prior clean-room certification had already recorded this file as a hold item (replace `native_decide` before public merge); the file is nevertheless present at the `lean/` root and is not counted in the "164 Lean source files across 68 module groups" statement (the count equals the `lean/YM/` tree only; the public `lean/` directory contains 165 `.lean` files). The root file is also absent from the module map.

A second statement-fidelity issue in the same file: theorem `link_cube_count_12` (line 48) proves only `(12 : Nat) = 2 * (2 * 3)`; its docstring (lines 42-47) asks whether the link-fixed cube count is 12 or 8 and says the campaign's count is "encoded here as the finite identity 12 = 2 * (2*3)". That arithmetic identity does not encode the geometric claim "12 cubes through a fixed link" in Z^4. The other integer identities in the file are true (verified in T4); the policy defect is `native_decide`, and the formalization of `link_cube_count_12` is weak.

**Verdict:** `COUNTEREXAMPLE` to the living policy sentence; `PROVED` static audit finding (token scan is deterministic; `native_decide`'s compiler-trust axiom semantics are also stated in the public report itself).

### SF2. `sorry` placeholders and wording

`docs/FORMALIZATION.md:27` says the source files avoid `sorry`. The code scan finds exactly 3 code-level `sorry` tokens in 2 files:
- `lean/YM/ChallengeV02/YMChallengeV02.lean:625`, theorem `yangMillsExistenceAndMassGap : YangMillsTarget`; file header lines 4 and 21-24 say "DRAFT, NOT FROZEN" and "There is exactly one `sorry` in this file".
- `lean/YM/report/Target.lean:57,75`, theorems `continuum_spectral_gap_of_BPloc` and `mass_gap_of_nontrivial_continuum_limit`; header lines 7-12 say "ISOLATED PLACEHOLDER TARGETS (`sorry` - NOT PROVED)".

Both files disclose their placeholders, and `research/STATEMENT_FIDELITY_WP0_EXTERNAL.md:58` already lists the guide contradiction as discrepancy E3. The formalization guide should say proved modules avoid `sorry`, with exactly these three named placeholder exceptions. A separate fidelity caveat inside `report/Target.lean`: line 9 claims "exact section 3.5 One Cube main target statements", while lines 21-27 note that the torus-limit hypothesis `hω` is not representable without a `StateZ4` type and that `BP_loc` etc. are abstract surrogate fields. The theorem names mention "continuum mass gap" but the declarations are `sorry` placeholders, not proved theorems, and must never be cited as such.

### SF3. Two distinct threshold functions and a symbol collision

The archive contains two different quadratic trace-to-defect functions:
- `Phi_MAC(x) = 2 sum_{i=0}^3 2^{3-i} log(1 + (e^{2^{3+i} x} - 1)^2)`, whose root of `Phi_MAC(x) = 2/137` is `x_crit = 9.544279026589619e-4` (`research/MAC_REFEREE.md:30-39,267`).
- `Phi_*(x) = 2 sum_{i=0}^3 2^{3-i} log(1 + (e^{3^i x} - 1)^2)` (also called `Phi_conv`), whose root is `x_* = x_crit,conv = 2.711571818314235e-3` (`research/MAC_REFEREE.md:243-247`; `research/THRESHOLDS.md:27,104`; `research/STATEMENT_FIDELITY_WP0_EXTERNAL.md:16`).

The living summary files `README.md:126`, `STATUS.md:35`, `RESULTS.md:10`, and `docs/GLOSSARY.md:35` call `2.711571818e-3` by the symbol `x_crit` (without star or `conv`). `ERRATA.md:16-18` correctly distinguishes the two historical thresholds by writing `x_crit* = 2.711571818e-3` and `9.544279e-4`, and `research/MAC_REFEREE.md:39,267` uses `x_crit = 9.5442790266e-4`. Thus the same symbol `x_crit` denotes two different roots in different public pages. Exact rational certificates in T1 prove the roots are distinct and bracket them; see Section 5.1. The pair `(x_crit, x_*)` must not be identified; living docs should adopt `x_*` (or `x_crit*`) for `2.711571818e-3` and qualify "sharp threshold" as the best static `C = 2` / convex-elongation threshold.

### SF4. Formalization module map and unresolved imports

`docs/FORMALIZATION.md:7` states "The workspace currently contains 164 Lean source files across 68 module groups." The `lean/YM/` tree has 68 group directories and 164 `.lean` files; `lean/` also has root `lean/earlier report.lean` (165 total). The module map table (lines 61-72) lists 34 unique module names. Against the 68 actual `lean/YM/` groups it omits 36 groups: `C09CORE`, `SharpGram`, an earlier working report, an earlier working report, an earlier working report, `W37R430`, `earlier report`, `W38C16`, `W38C18`, `W38C21`, `W38Cert`, `W38E100`, `W38F1`, `earlier report`, `earlier report`, `earlier report`, `earlier report`, `earlier report`, `earlier report`, `earlier report`, `earlier report`, `earlier report`, `earlier report`, `earlier report`, `earlier report`, `earlier report`, `earlier report`, `earlier report`, `earlier report`, `earlier report`, `earlier report`, `earlier report`, `earlier report`, `earlier report`, `earlier report`, `earlier report`; it lists an earlier working report and an earlier working report twice. The root files `W36Cavalry.lean`, `W37Cavalry.lean`, `earlier report.lean`, `Test.lean`, and `earlier report.lean` are also not represented as root files (two are placed in table cells). In addition, `lean/YM/report/AxiomAudit.lean:1-2` imports bare `FluxSplit` and `PinnedCore`; the import checker resolves 0 other unresolved non-Mathlib imports among 164 `lean/YM/` modules (118 Mathlib import edges), so these two are the only hard import defects and match the prior all-files-compile finding.

### SF5. Provenance scrubbing, broken inline paths, and unverifiable artifacts

The snapshot has 2,944 literal placeholder hits in 574 distinct Markdown files:
`report/<n>`: 2,043; `the working archive`: 288; `[redacted]`: 243; `report report`: 166; `lean/YM/report/`: 161; `{report,...}`: 32; `report-<n>`: 11.

Examples:
- `research/LEAN_FIDELITY_AUDIT.md:3-4` has scope strings `lean/YM/{report,report,...}` and `research/{report,...}_LEAN_REPORT.md`, and line 4 refers to `lean/YM/report/Target.lean`, which does not exist in the current tree; the actual placeholder target is `lean/YM/report/Target.lean`. The audit's module verdict table cannot be mapped to current paths without external context.
- `research/CAVALRY_LEAN.md:11` says the core proves identities "extracted from the report reports report, report, report..." (identifiers lost).
- `ledger/MANIFEST-sources.md:3` (a living ledger page) contains `working dir 'the working archive'`.
- `research/ROUTE_MAP_OPENINGS_1_13.md`, `research/W37_OPENING40_REFEREE_SYNTHESIS.md`, and `research/W37_FINAL_DOSSIER.md` have 74, 55, and 51 placeholder hits respectively.

Inline path audit: 527 broken inline artifact references in `research/` (426 missing `research/*.md`; 92 `lean/YM/report/...`; 8 other; 1 script path) covering 220 unique targets; 0 broken inline paths in living docs; 0 broken Markdown file links. `research/INDEX.md:9-10` explicitly warns that reports may cite historical working-archive files outside the curated set, which explains some missing `research/*.md` references as provenance-only; however, it does not cover the literal identifier replacements (`report/<n>`, `the working archive`, `{report,...}`), which are not recoverable names and make the affected claims unverifiable from the public archive. There are also 199 slot-ID-like tokens (`W##-###` patterns) inside 20 public reports (top files `research/LEAN_CORE_AXIOM_AUDIT_CI.md` 18, `research/W38_CERTIFIED_LEAN_SHARP4_PAIR_CI.md` 17, `research/W38_SHARP_R9_LEAN_AND_SEAM.md` 17, `research/LEAN_REDTEAM.md` 12, `research/W37_LEAN_GRAM_CORE.md` 12), contrary to the public sanitization goal.

### SF6. Finite-group arithmetic erratum

`research/WALL_BRIDGES_BUDGETS_SEPARATORS.md:150-160` tabulates `D = 15 log(N_G/|G|)` for finite groups. Our independent commuting-tuple enumeration (T2) reproduces every `N_G` and every displayed `D` except the `Z_5` row:
- line 155: `45\log5=72.412725` in the table; exact `45 ln 5 = 72.424706059535` (six decimals `72.424706`).
- `research/OPENING38_WALL_BRIDGE_REFEREE.md:16` already gives the correct `Z5:72.424706`.

The table's `Z_5` value is an error; `Z_2`, `Z_3`, `Z_4`, `Z_8`, `S_3`, `D_8`, `Q_8`, `2T` rows (including `45 log 2 = 31.191623`) match exact arithmetic. The public `RESULTS.md:58` and `docs/ATTACK_MAP.md:127` claim "Smith defect `45 log 2`" for the pure-link `Z_2` model; T2 confirms the exact exponent arithmetic `16(-3V+3) - (-48V+3) = 45` for V = 1, 8, 64. This is a constrained pure-link finite-group separator/toy, not an actual 4D Wilson theorem, and the public prose says so ("Constrained class; shows the need for a Wilson trace bridge").

### SF7. Lean interface caveats (inherited, still present)

No proved Lean declaration was found unsound by this static audit; the caveats concern interfaces and naming:
- `lean/YM/report/Definitions.lean:90-111`: `CompactSimpleGroup` extends only group/topology/measure/Borel/second-countable fields plus a faithful finite-dimensional unitary representation. It has no connected/Lie/simple field; the docstring itself says "must not be instantiated by a finite abstract group in the Clay statement", yet U(1) and finite groups satisfy the fields. The class name overstates Clay scope for any theorem taking `[CompactSimpleGroup G]` (including `report/Main.lean`, `report/Target.lean`, `report/W2AInterface.lean`).
- `lean/YM/report`: old `HasLimitBridge` is inhabited for every tuning by the trivial one-dimensional datum (`report/LimitInstances.lean:12-19`, `report/Negative.lean`). `report/LimitBridge.lean:10-29` defines a refined non-vacuous predicate tied to transfer-matrix and nontriviality data. `reviews/CONSOLIDATED_REVIEW.md:45` says fixes supply a non-vacuous limit bridge; that is true only for the refined an earlier working report predicate, never for the old an earlier working report name.
- `lean/YM/report/SpectralCertificate.lean:171-175`: `DeltaPerp` is `sSup {m | SpectralGapAt S m}` with no `BddAbove`; for the identity semigroup the set is `(0, infinity)` and `sSup` returns 0 in Mathlib, so `Theorem1018e`/`Theorem_10_18_statement` (lines 262-267) is false as stated. This matches the prior audit counterexample and remains a plain `def : Prop`, not a proved theorem.

### SF8. Count drift and live updates

At snapshot: 165 Lean `.lean` files under `lean/` (164 in `lean/YM/`, 68 groups, plus `lean/earlier report.lean`); README badge and `docs/FORMALIZATION.md:7` report 164 files across 68 groups (YM-only count); Markdown 917 files, README docs count 918 (off by one); `research/` contains 893 `.md` files including `INDEX.md`, `research/INDEX.md` links 893 unique local Markdown targets, and README badge/table report 892 reports. These off-by-one differences are consistent with live report additions during the audit; they should be generated from a manifest and defined explicitly rather than hand-edited.

---

## 4. Statement-fidelity matrix (line-locked at final snapshot)

| Source:line | Statement (short) | Scope class | Verdict |
|---|---|---|---|
| `ledger/CLAIMS.md:52` | Clay problem: any compact simple G, nontrivial theory on R4, Wightman/OS axioms, mass gap Delta > 0 | Official Clay baseline | `FAITHFUL` exact quote |
| `README.md:20` | "The Yang-Mills existence and mass gap problem is unsolved." | Actual Clay | `FAITHFUL` explicit OPEN |
| `STATUS.md:7` | "The Clay problem is open." | Actual Clay | `FAITHFUL` |
| `STATUS.md:9-10` | actual 4D SU(2)/SU(N)/compact-simple Wilson weak-coupling estimate remains unproved | Actual Wilson | `FAITHFUL` |
| `STATUS.md:35` | `x_crit = 2.71157e-3` | Abstract PSTS threshold | `NAMING-COLLISION` (SF3) |
| `README.md:126` | `x_crit = 2.711571818e-3`; C = 1 fails | Abstract PSTS threshold | `NAMING-COLLISION` (SF3); C=1 counterexample valid in class |
| `RESULTS.md:10` | `x_crit = 2.711571818e-3` with C = 2 | Abstract PSTS threshold | `NAMING-COLLISION` (SF3) |
| `docs/GLOSSARY.md:35` | threshold `x_crit = 2.711571818e-3` | Abstract PSTS threshold | `NAMING-COLLISION` (SF3) |
| `ERRATA.md:16-18` | `x_crit* = 2.711571818e-3` vs earlier `9.544279e-4` | Abstract PSTS threshold | `FAITHFUL-QUALIFIED` (correct distinction) |
| `research/MAC_REFEREE.md:39,267` | `x_crit = 9.5442790266e-4` root of `Phi` | Abstract PSTS threshold | `FAITHFUL` (Phi_MAC root) |
| `research/MAC_REFEREE.md:247` | `x_crit,conv = 2.71157182e-3` | Abstract PSTS threshold | `FAITHFUL` (Phi_conv root) |
| `research/THRESHOLDS.md:27` | `x_* = 2.711571818e-3` | Abstract PSTS threshold | `FAITHFUL` |
| `RESULTS.md:58` | pure-link gauge-invariant 4D Z2 model has Smith defect `45 log 2` | Finite-group constrained separator | `FAITHFUL-SCOPED`; exact T2; actual Wilson OPEN per adjacent sentence |
| `RESULTS.md:101-105` | no Lean artifact is a proof of the mass gap; standard axioms claim | Lean scope | Disclaimer `FAITHFUL`; axiom sentence `OVERCLAIM-POLICY` due SF1 |
| `docs/FORMALIZATION.md:27` | source files avoid `sorry`, custom `axiom`, `native_decide` | Lean policy | `FALSE` (SF1, SF2) |
| `docs/FORMALIZATION.md:7` | 164 Lean source files across 68 module groups | Inventory | `AMBIGUOUS-COUNT` (excludes root file; total 165) |
| `lean/README.md:29-31` | proved declarations use only standard axioms; no mass-gap proof | Lean policy | Axiom sentence `OVERCLAIM-POLICY` for root file; scope disclaimer `FAITHFUL` |
| `reviews/CONSOLIDATED_REVIEW.md:5-6` | "No entry is a proof of the Yang-Mills mass gap." | Actual Clay | `FAITHFUL` |
| `reviews/CONSOLIDATED_REVIEW.md:45` | fixes supply non-vacuous limit bridge | Lean interface | `NUANCED`: true for refined report predicate; old report remains vacuous |
| `research/STATEMENT_FIDELITY_WP0_EXTERNAL.md:58` | E3: formalization guide sorry sentence contradicts ChallengeV02 | Audit | `CONFIRMED-ERRATUM` (still true at snapshot) |
| `research/MACHINE_CHECKABLE_CORE_CERTIFICATE.md:14` | three `native_decide` theorems use local compiler-trust axioms | Lean policy | `DISCLOSED-EXCEPTION`; contradicts living policy (SF1) |
| `research/LEAN_FIDELITY_AUDIT.md:3-4` | scope table and `lean/YM/report/Target.lean` skeleton | Audit provenance | `BROKEN-POINTER` (SF5) |
| `docs/EVIDENCE_POLICY.md:9-16` | no solution claimed; conditional/toy/Lean-only not solution | Actual Clay | `FAITHFUL` |
| `OPEN_PROBLEMS.md:81-84` | complete refereed proof required; no conditional/toy/numerical solution | Actual Clay | `FAITHFUL` |

All line-locked entries above were found by whitespace-flexible exact text search in the snapshot; the full machine-readable table is in `audit_report.json` with key-file SHA-256 hashes in `audit.log`.

---

## 5. Exact testbeds (66 PASS / 0 FAIL)

Public testbed code: `research/code/statement_fidelity_testbeds.py` (pure Python 3 standard library, no file reads, deterministic). It prints 66 PASS / 0 FAIL and writes an `ERRATUM` line for SF6. Run from any directory with `python3 research/code/statement_fidelity_testbeds.py`.

### 5.1 T1: exact rational comparison of the two threshold functions (12 PASS)

For positive rational `x` and nonnegative `q`, the testbed bounds `exp(q)` between exact `Fraction` lower and upper sums: after `K` Taylor terms, the remainder is bounded by `q^{K+1}/(K+1)! / (1 - q/(K+2))`. It then evaluates
`P(x) = product_{i=0}^3 (1 + (exp(c_i x) - 1)^2)^{2^{3-i}}`
for `c = (8,16,32,64)` (`Phi_MAC`) and `c = (1,3,9,27)` (`Phi_*`). Since `Phi(x) = 2 log P(x)`, the comparison `Phi(x) < 2/137` is exactly `P_hi < exp_lo(1/137)`, and `Phi(x) > 2/137` is exactly `P_lo > exp_hi(1/137)`. All signs below are exact rational certificates, not floating comparisons:

| Rational x | `Phi_MAC` vs `2/137` | `Phi_*` vs `2/137` | Consequence |
|---|---|---|---|
| `1/8192` | `<` | `<` | both trace margins pass at `x = 1/8192` |
| `9544/10^7 = 0.0009544` | `<` | (not needed) | root bracket lower |
| `9545/10^7 = 0.0009545` | `>` | `<` | `Phi_MAC` root lies in `(0.0009544, 0.0009545)` |
| `271157/10^8 = 0.00271157` | `>` | `<` | at the `Phi_*` lower bracket, `Phi_MAC` already exceeds `2/137` |
| `271158/10^8 = 0.00271158` | `>` | `>` | `Phi_*` root lies in `(0.00271157, 0.00271158)` |
| `1/1000` | `>` | `<` | the two roots are distinct and ordered |

Display-only 90-digit Decimal bisection gives `x_crit_MAC = 9.544279026589619e-4` and `x_star = 2.711571818314235e-3`, matching the certified brackets of the prior exact-rational audit. **Conclusion:** the living-doc value `2.711571818e-3` is the `Phi_*`/`Phi_conv` root (`x_*` or `x_crit*`), not the `Phi_MAC` `x_crit` (9.544279e-4). The two functions and symbols must not be identified. Label: `PROVED` exact rational sign certificates; numerical root digits `NUMERICAL` display only.

### 5.2 T2: finite-group reverse separators (exact enumeration, 49 PASS)

For a finite group `G`, `N_G = |Hom(Z^4, G)|` is the number of ordered pairwise-commuting 4-tuples; the separator defect is `D = 15 log(N_G/|G|)` (`research/WALL_BRIDGES_BUDGETS_SEPARATORS.md:145,150-162`). The testbed explicitly constructs group multiplication for cyclic groups `Z_2, Z_3, Z_4, Z_5`, symmetric group `S_3` (permutations), dihedral `D_8` (pairs `(r,s)` with `s r = r^{-1} s`), quaternion `Q_8`, and binary tetrahedral `2T` (24 unit quaternions scaled by 2, exact integer multiplication). It enumerates all commuting quadruples and checks the public values:

| G | order | N_G | D = 15 ln(N_G/|G|) | public D (6 dp) | match |
|---|---:|---:|---:|---:|---|
| Z2 | 2 | 16 | 31.191623125198 | 31.191623 | PASS |
| Z3 | 3 | 81 | 49.437552990065 | 49.437553 | PASS |
| Z4 | 4 | 256 | 62.383246250395 | 62.383246 | PASS |
| Z5 | 5 | 625 | 72.424706059535 | 72.424706 (referee line 16); 72.412725 (table line 155) | table `72.412725` is **ERRATUM** |
| S3 | 6 | 126 | 45.667836565851 | 45.667837 | PASS |
| D8 | 8 | 736 | 67.826828655736 | 67.826829 | PASS |
| Q8 | 8 | 736 | 67.826828655736 | 67.826829 | PASS |
| 2T | 24 | 5856 | 82.457523379398 | 82.457523 | PASS |

All groups satisfy the integer bound `N_G >= 2|G| - 1` and `D > 2/137`. The abelian closed form `N_G = q^4`, `D = 45 ln q` is checked for `q = 2,3,4,5,8`; the pure-link Z2 exponent arithmetic `16(-3V+3) - (-48V+3) = 45` is checked for `V = 1,8,64`, recovering `45 ln 2 = 31.191623`. **Scope:** these are exact finite-group calculations and a constrained pure-link reverse separator against a toy/abstract class; they are not actual 4D SU(2) Wilson estimates and no Wilson counterexample is claimed. Label: `PROVED` finite integer enumeration / exact finite algebra; `D` decimal display is `NUMERICAL` formatting of the logarithm. Erratum label: `COUNTEREXAMPLE` to the printed Z5 table entry.

### 5.3 T3: positive 2-state transfer toy (6 PASS)

Take `J = ln 2`, so the Ising transfer matrix is `T = [[2, 1/2], [1/2, 2]]` with exact trace 4 and determinant `15/4`; its exact rational eigenvalues are `5/2` and `3/2`, both positive (symmetric positive definite), and the gap is `E_1 = ln(5/3) > 0`. The normalized spectral trace is `X(s) = ln(1 + exp(-s E_1)) = ln(1 + (3/5)^s)`. Exact rational exponential bounds certify:
- at `s = 18`, `1 + (3/5)^18 = 1.000101560... <= exp_lo(1/8192) = 1.000122078...`, so `X(18) <= 1/8192`;
- at `s = 10`, `1 + (3/5)^10 > exp_hi(1/8192)`, so the threshold is nontrivial.

**Scope:** this is a two-state toy/abstract positive-transfer system that satisfies the `X(s) <= 1/8192` trace target at a suitable time scale with a fixed positive gap; it illustrates why the trace criterion alone is kinematic and cannot be cited as a 4D Wilson theorem. Label: `PROVED` finite exact rational/testbed statement; scope `TOY/ABSTRACT` only.

### 5.4 T4: exact arithmetic of the public earlier report core (8 PASS)

Exact integer checks confirm the finite arithmetic statements in `lean/earlier report.lean` are true: `12*(6*3*2^5)*6^12 = 15045919506432 > 3*5^17`; `cubeFamily(4) = 12*(4!)^12*(3!)^6 = 20446719959719867318272 > 3*5^23`; `cubeFamily(k) > 3*5^{6k-1}` for `k = 5,6,7`; the degree-2 cross-multiplied values `L(k,k) = 2^k/(k+1)` for `k = 1..4`; `(6k) % 2 = 0`; and `12 = 2*(2*3)`. The arithmetic is correct; the problems are the `native_decide` axiom policy (SF1) and the fact that `link_cube_count_12` is only an arithmetic identity, not a combinatorial geometry theorem.

---

## 6. Recommended corrections (priority order)

1. **SF1:** remove or replace the three `native_decide` proofs in `lean/earlier report.lean` (for example by `decide` or explicit integer proofs) before retaining the file in public; otherwise qualify every living-doc standard-axiom sentence and include the root file in the Lean count and module map. Clarify that `link_cube_count_12` is arithmetic only.
2. **SF2:** change `docs/FORMALIZATION.md:27` and any policy restatement to "proved modules avoid `sorry`; exactly three placeholders remain in `lean/YM/ChallengeV02/YMChallengeV02.lean:625` and `lean/YM/report/Target.lean:57,75`"; keep placeholder declarations explicitly non-proved and do not cite the target names as theorems.
3. **SF3:** in `README.md:126`, `STATUS.md:35`, `RESULTS.md:10`, `docs/GLOSSARY.md:35`, replace `x_crit` for `2.711571818e-3` with `x_*` (or `x_crit*`) and state that it is the `Phi_*`/convex-elongation threshold; reserve `x_crit = 9.5442790266e-4` for `Phi_MAC`.
4. **SF4:** regenerate the module map in `docs/FORMALIZATION.md` from `lean/YM/` (add the 20 missing groups, remove duplicate an earlier working report/an earlier working report rows, list root `.lean` files explicitly); fix `lean/YM/report/AxiomAudit.lean:1-2` to `import YM.report.FluxSplit` and `import YM.report.PinnedCore`.
5. **SF5:** repair public provenance: restore real module/report identifiers where the scrubber wrote `report/<n>`, `the working archive`, `[redacted]`, `{report,...}`, and `lean/YM/report/...`; update `research/LEAN_FIDELITY_AUDIT.md` and other affected reports to current paths; remove `the working archive` from `ledger/MANIFEST-sources.md:3`; add a manifest mapping historical artifact names to public files or mark them non-reproducible; remove legacy slot-ID tokens from public reports.
6. **SF6:** correct `research/WALL_BRIDGES_BUDGETS_SEPARATORS.md:155` to `72.424706` and add the Z5 erratum to `ERRATA.md`.
7. **SF7:** rename or strengthen `CompactSimpleGroup` before any Clay-scope citation, qualify old versus refined `HasLimitBridge`, and fix/relabel `DeltaPerp` and `Theorem_10_18_statement`.
8. **SF8:** generate the Lean and report counts from manifests and state what each count includes; do not hand-edit numeric badges.

---

## 7. Limitations and reproducibility

- This is a **static audit** of the public tree plus exact Python testbeds. No Lean kernel rebuild was performed here; the `native_decide` axiom consequence is taken from standard Lean semantics and is also disclosed in `research/MACHINE_CHECKABLE_CORE_CERTIFICATE.md:14,18`. No proved Lean theorem was checked by a kernel in this slot, and no unsound proved theorem is claimed to exist; the Lean findings are statement/policy/interface issues and static token/import results.
- The sentence classifier is deterministic and was run over all 917 Markdown files; manual review covered the 8 toy-plus-Wilson candidates and the living-doc statements. It does not read or validate every mathematical proof in the 893 `research/` Markdown files.
- The public archive was being updated concurrently during the audit: the first snapshot had 133 Lean files/50 groups and the final snapshot has 165/68; markers such as `sorry` tokens, `native_decide` tokens, the living-doc threshold symbol collision, the module-map omissions, the placeholder counts, and the Z5 erratum persisted across snapshots. All numeric claims in this report are tied to the timestamped snapshot and key-file SHA-256 values in `audit.log` / `audit_report.json`.
- Exact testbeds use only Python 3 standard library (`fractions.Fraction`, exact integers) for all pass/fail inequalities; Decimal 90-digit values are shown for readability only and are not used to decide any PASS/FAIL. The testbeds read no files and are deterministic. A reader can run `python3 research/code/statement_fidelity_testbeds.py` and should see `SUMMARY PASS=66 FAIL=0`.
- No external code or unlicensed material was copied; all cited sources are public archive files or the Clay statement already quoted in `ledger/CLAIMS.md`.

**Final labels:** audit findings and exact testbeds: `PROVED` (static/deterministic or exact rational/integer); finite-group and two-state toy testbeds: `PROVED` in stated toy/finite class only; Z5 table mismatch: `COUNTEREXAMPLE` / erratum; prose overclaim scan: `PROVED` negative finding; actual 4D SU(2) Wilson `E`, `(B_tun)`, `(H1)`, `(H2)`, `(P)`, continuum limit, and mass gap: `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
