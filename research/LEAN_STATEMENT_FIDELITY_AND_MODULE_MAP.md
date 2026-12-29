# Lean statement fidelity, broken-path audit, and canonical module map

## Integrator card

- **Exact claims and labels:**
  - **`PROVED` (static, line-locked inventory):** snapshot of 2026-12-24 05:10 UTC contains **173** `.lean` files: **172** in-library files under `lean/YM/` (**168** nested in **73** module directories plus **4** standalone files) and **1** root-level non-library file `lean/earlier report.lean` outside the `YM` Lake library. Public docs (`README.md:7,105`, `docs/FORMALIZATION.md:7`, `docs/ATTACK_MAP.md:6`) claim **172** files across **73** module groups, which matches only the in-library count and omits the root file. The `docs/FORMALIZATION.md` module table lists **34** directory tokens (**32** unique groups), repeats an earlier working report and an earlier working report, omits **41** of **73** module directories, and lists only 2 of the 5 standalone/root files (`W37Cavalry.lean`, `earlier report.lean`, `earlier report.lean` missing).
  - **`COUNTEREXAMPLE` (to the public no-sorry/no-native_decide/standard-axiom policy sentences):** code-level scan finds **3 `sorry` placeholders in 2 files** (`lean/YM/report/Target.lean:57,75`; `lean/YM/ChallengeV02/YMChallengeV02.lean:625`) and **3 `native_decide` uses in 1 root file** (`lean/earlier report.lean:20,25,31`); 0 custom `axiom` declarations and 0 `admit`/`opaque`/`unsafe`/`implemented_by`/`extern`. This contradicts the blanket sentences at `docs/FORMALIZATION.md:27`, `lean/README.md:29`, and `RESULTS.md:103`.
  - **`PROVED` (import/path defects):** `lean/YM/report/AxiomAudit.lean:1-2` has bare sibling imports `FluxSplit` and `PinnedCore` (the only 2 unresolved local imports among the 173 modules; qualified `YM.report.FluxSplit` and `YM.report.PinnedCore` exist). In public research documents **155 of 259** `lean/...lean` path references are broken (**146** are legacy `lean/YM/report/...` references); 0 broken `lean/...lean` references occur in non-research docs. **20** Lean module headers still use legacy `YM.report.*` / `lean/YM/report` paths, including `earlier report/FluxLP.lean:7-8,45`, `earlier report/Core.lean:7-8`, `earlier report/Core.lean:8`, `earlier report/TowerChain.lean:7`, `earlier report/Core.lean:6`, `earlier report/Core.lean:7`, `report/PinnedCore.lean:4,8`.
  - **`PROVED` (duplicate and superseded threshold):** `report/RationalSDPITransfer.lean` (591 lines, namespace `YM.report.RationalSDPITransfer`, 51 declarations) and `report/RationalSDPITransfer.lean` (476 lines, namespace `YM.report`, 37 declarations) share a basename and overlapping dyadic/optimizer content; neither is imported by any module. `earlier report/Core.lean:27,358-359,418,477` still states the lossy `/16` threshold `K1star = n0(1-a)^2/(16(1+a))` without a pointer to the sharp `/4` form `K1starSharp = n0(1-a)^2/(4(1+a))` in `earlier report/Optimizer.lean:7-23,42-45` (`K1starSharp = 4 * K1star`) or `K1star4` in `earlier report/Core.lean:252-253`. `RESULTS.md:477` repeats the `/16` form without the sharp pointer.
  - **`PROVED` (stale public targets):** `OPEN_PROBLEMS.md:40` and `docs/GLOSSARY.md:67` still print the superseded target `R_coh <= C n'^2`; the sharp product-Gaussian coherence bound is `R_coh <= n'^3` (C=1; `RESULTS.md:300-303,483`), and `research/W37_CROSS_WAVE_TRIAGE_ERRATA.md:67` already flags the `n'^2` target as dead. `OPEN_PROBLEMS.md:72-74` says conditional windows stop near `0.36` and `G2-rest` is unproved at `beta_W = 0.4` or `0.5`, contradicting `STATUS.md:27-29` and `ERRATA.md:45-52` (conditional hybrid `G2-rest` certificate reaches 0.539; unconditional frontier 0.3626).
  - **`PROVED` (statement fidelity):** no Lean module proves an actual 4D SU(2) Wilson theorem. All 73 groups were statically reviewed; finite/rational cores carry explicit disclaimers or stay within finite algebra. The one wording overclaim is `earlier report/FluxLP.lean:59-61` ("unconditional actual-Wilson finite-N consequence"), although lines 37-40 of the same file state the operator-symmetry inputs are cited and no actual 4D Wilson theorem is claimed. New rational cores (`W38C16`, `earlier report`, `earlier report`, `earlier report`, `earlier report`, `W38Cert`, `SharpGram`, `RatCert`, and others) are finite algebra and leave actual-Wilson inputs `OPEN`.
  - **`PROVED` (display-only stale rounding):** `delta = 1.220777633836878e-4` and `a_* = 9.010852311503` remain in several live research reports (for example `ANISOTROPIC_HOLONOMY.md:224`, `FIXEDBOX_SPECTRAL_TRACE.md:45`, `ZERO_FREE_BDEGREE_REFEREE.md:13,48`, `SHAPE_FLUX_TWIST_LP.md:22,62,221,294`, `earlier report.md:38`, `EDGE_MGF_HERGLOTZ_TRANSPORT.md:14,44`, `HOLONOMY_EXTREMA_ANISOTROPIC.md:47`). Certified values are `delta = 1.220777633837710765...e-4` and `a_* = 9.010852311502157306...`; differences are below 1e-16 and 1e-12 respectively and change no threshold conclusion.
  - **Actual-Wilson scope:** all actual 4D SU(2) Wilson existence, mass gap, coherence, and analytic estimate targets remain **`OPEN`**. No actual-Wilson theorem, gap, or Clay claim is proved or refuted here.
- **Scope / method:** read-only static audit of `lean/`, `docs/`, `research/`, `README.md`, `STATUS.md`, `RESULTS.md`, `ERRATA.md`, `OPEN_PROBLEMS.md`, `docs/`, `reviews/`, and `lean/README.md`; comment/string-aware token scan, import resolution, module-map reconciliation, path/link scan, stale-constant scan, case-level statement-fidelity review, deterministic checks with tamper tests. No Lean kernel build was run.
- **Constants:** 173 total `.lean` = 172 in-library (168 nested in 73 directories + 4 standalone) + 1 root; 3 `sorry` lines in 2 files; 3 `native_decide` lines in 1 root file; 0 custom axioms; 2 unresolved imports; 155/259 broken research path refs (146 legacy `lean/YM/report/...`); 20 stale header path refs; module table 34 tokens / 32 unique groups / 2 duplicated / 41 missing directories / 3 missing files.
- **Files:** `REPORT.md`, `MODULE_MAP.md`, `module_map.json`, `PATCHES.md`, `patches/*.diff`, `audit.py`, `analyze2.py`, `build_map.py`, `verify.py`, `out/audit.json`, `out/lean_manifest.json`, `out/details.json`, `out/verify.log`.
- **One-line public summary:** The Lean workspace is a collection of finite rational and conditional cores that leave actual 4D Wilson open, but the public counts and module map omit the root-level `native_decide` file and 41 module groups, several documentation policy/target sentences are stale or overclaimed, and a canonical module map plus candidate-only patches are delivered.
- **Opening exploited -> result -> ledger status change:** Prior statement-fidelity seeds (C23 statement-fidelity errata, the earlier canonical-module-map and candidate-patch audit, the Lean heavy-build queue policy, and certification/Lean/statement-fidelity ledger seeds) plus the live public Lean/documentation tree -> current-snapshot line-locked register with 8 defects, canonical module map of all 73 groups and 173 `.lean` files, and 14 candidate diffs plus path/rounding tables -> **C21-L7 `OPEN` -> audit evidence delivered (Lean/public-documentation stale-threshold, broken-path, duplicate and toy-to-Wilson scope register)**; secondary input to C21-L3 scope/kill register. No public file was edited; no ledger file was edited.

---

## 1. Snapshot and opening

The public tree was actively receiving reports and modules while this audit ran. The audit therefore records an immutable snapshot: audit time `2026-12-24T05:10:13Z`, public-tree aggregate SHA-256 recorded in `MODULE_MAP.md` and `PATCHES.md`, with 173 `.lean` files in 73 module directories. Counts can drift after this snapshot; `audit.py`, `analyze2.py`, `build_map.py`, and `verify.py` re-run deterministically on any later snapshot.

The opening is the current public Lean/documentation tree, extending the earlier 122-file/45-directory statement-fidelity audit and the live public docs. The tree grew to 173 files and 73 module groups while retaining the earlier defects and exposing new ones (`earlier report` sharp `/4` core missing from the module map, new groups `W38C16`, `earlier report`, `earlier report`, `earlier report`, `earlier report`, `W38Cert`, `SharpGram`, `RatCert`, and others absent from the map).

## 2. Findings (line-locked)

### F1 (High) - Root-level `earlier report.lean` breaks the stated axiom policy and count

- `lean/earlier report.lean:20,25,31` use `native_decide`; the file has no namespace, sits outside the `YM` library (lakefile defines only `[lean_library] name = "YM"`), and `link_cube_count_12` at lines 42-48 proves only `12 = 2 * (2 * 3)` rather than a cube-count statement.
- `docs/FORMALIZATION.md:27` says source files avoid `sorry`, custom `axiom` declarations, and `native_decide`; `lean/README.md:29` and `RESULTS.md:103` make the standard-axiom claim. Actual code-level scan: 3 `sorry` placeholders (`lean/YM/report/Target.lean:57,75`; `lean/YM/ChallengeV02/YMChallengeV02.lean:625`) and 3 `native_decide` uses (root file). No custom `axiom` declaration exists.
- Candidate patches: P2a/P2b/P2c qualify the sentences; P1a/P1b/P1c reconcile counts (root file omitted everywhere: docs claim 172, total `.lean` files are 173).

### F2 (High) - Module map is incomplete and duplicated

- `docs/FORMALIZATION.md:61-72`: 34 directory tokens, 32 unique groups; repeats an earlier working report and an earlier working report; omits 41 of 73 actual module directories; lists only `W36Cavalry.lean` and `Test.lean` of the 4 standalone files and omits root `earlier report.lean`.
- Missing directories include `C09CORE`, `RatCert`, `SharpGram`, an earlier working report, an earlier working report, an earlier working report, `W37R430`, `earlier report`, all `report*` groups, and the new `earlier report`, `earlier report`, `earlier report`, `earlier report`, `W38C16`, `W38C18`, `W38C21`, `W38Cert`, `W38E100`, `W38F1`, `earlier report`, `earlier report`, `earlier report`, `earlier report`, `earlier report`, `earlier report`, `earlier report`, `earlier report`, `earlier report`, `earlier report`, `earlier report`, `earlier report`, `earlier report`, `earlier report`, `earlier report`, `earlier report`, `earlier report`, `earlier report`, `earlier report`, `earlier report`, `earlier report`, `earlier report`, `earlier report`.
- Candidate patch P3 replaces the table with a complete 73-group table plus standalone/root rows; the full canonical map is in `MODULE_MAP.md` and `module_map.json`.
- Low-severity count drift also exists across top-level docs at snapshot (README/INDEX/ATTACK_MAP report counts differ by a few rows); reconcile separately by the overview-doc owner.

### F3 (High) - Unresolved imports and legacy paths

- `lean/YM/report/AxiomAudit.lean:1-2` import `FluxSplit` and `PinnedCore` without the `YM.report.` prefix; both are unresolved local imports. Candidate patch P4 prefixes them as `YM.report.FluxSplit` and `YM.report.PinnedCore`.
- Import graph: all other local imports resolve; 0 import cycles; 82 modules are unimported leaves/audit files/standalone modules (normal for this tree, with the duplicate earlier working reports pair noted below).
- `155` of `259` `lean/...lean` path references in research documents are broken, `146` pointing to the historical `lean/YM/report/...` location (for example 26 references to `lean/YM/report/SDPIGram.lean`, 13 to `lean/YM/report/SDPIGramUpgrades.lean`); 0 broken `lean/...lean` references in non-research docs. Research reports may cite historical archive paths for provenance, but concrete broken paths remain in `PRINCIPAL_FLUX_LEAN.md:21,178,180` (`report/PinnedBox.lean`, `report/MAC.lean`), `RATIONAL_SDPI_TRANSFER_CORE.md:142-143`, `LEAN_CREDIT_AXIOM_CI.md:20`, `W38_LEAN_VERIFICATION_CI.md:143`, `YANG_MILLS_LEAN_REFEREE_AUDIT.md:148`.
- 20 Lean headers still use legacy `YM.report.*` / `lean/YM/report` names; candidate replacements are listed in `PATCHES.md`. Representative patch P5 fixes `earlier report/FluxLP.lean:7-8,45,47,59-61`.

### F4 (Medium) - Duplicate and superseded rational modules

- `lean/YM/report/RationalSDPITransfer.lean` (591 lines, namespace `YM.report.RationalSDPITransfer`, 51 declarations) and `lean/YM/report/RationalSDPITransfer.lean` (476 lines, namespace `YM.report`, 37 declarations) share a basename and overlapping dyadic/optimizer content; neither is imported anywhere. Candidate action: mark the report copy legacy/superseded or archive it outside the `YM` library after consumer check.
- `lean/YM/earlier report/Core.lean:27,358-359,418,477` states the lossy `/16` threshold `K1star = n0(1-a)^2/(16(1+a))` with no deprecation note. The sharp `/4` version is `K1starSharp = n0(1-a)^2/(4(1+a))` in `lean/YM/earlier report/Optimizer.lean:7-23,42-45` (`K1starSharp_eq_four : K1starSharp = 4 * K1star`) and `K1star4` in `lean/YM/earlier report/Core.lean:252-253`. Candidate patches P6a/P6b add the pointer in the Core docstring and in `RESULTS.md:477`.

### F5 (Medium) - Stale public target statements

- `OPEN_PROBLEMS.md:39-41` item 8 asks for `R_coh <= C n'^2`; `docs/GLOSSARY.md:65-68` states the same target. Product-Gaussian coherence has sharp growth `R_coh <= n'^3` (C=1; `RESULTS.md:300-303,483`), and `research/W37_CROSS_WAVE_TRIAGE_ERRATA.md:67` already flags the `n'^2` target as dead. Candidate patches P7a/P7b replace `n'^2` by `n'^3` with the fibre-margin qualification.
- `OPEN_PROBLEMS.md:72-74` says conditional windows stop near `0.36` and `G2-rest` is unproved at `beta_W = 0.4` or `0.5`, contradicting `STATUS.md:27-29` and `ERRATA.md:45-52` (conditional hybrid `G2-rest` at 0.539; unconditional frontier 0.3626). Candidate patch P7a reconciles the item while keeping the conditional/unconditional distinction.

### F6 (Medium) - Statement-fidelity overclaim wording

- `lean/YM/earlier report/FluxLP.lean:59-61` says "the unconditional actual-Wilson finite-N consequence (given only the cubic symmetry...)" while lines 37-40 explicitly say the operator-theoretic inputs are cited finite-N symmetry inputs and no statement is an actual 4D SU(2) Wilson theorem. Candidate patch P5 replaces it with the rational finite-N conditional statement and fixes the "axiomss" typo at line 47.
- `lean/YM/W37Cavalry.lean:27-29` is a disclaimer ("Nothing here proves or disproves actual 4D SU(2) Wilson...") and is not an overclaim. All other reviewed group headers either contain finite/rational/OPEN disclaimers or make no actual-Wilson claim. No Lean module proves actual 4D SU(2) Wilson existence, a positive mass gap, or any open Wilson estimate.

### F7 (Low-Medium) - Stale printed rounding in research reports

- `delta = 1.220777633836878e-4` and/or `a_* = 9.010852311503` remain in live reports, including `ANISOTROPIC_HOLONOMY.md:224`, `FIXEDBOX_SPECTRAL_TRACE.md:45`, `ZERO_FREE_BDEGREE_REFEREE.md:13,48`, `ZERO_FREE_B_DEGREE.md:10`, `ZERO_FREE_PF_THRESHOLDS.md:62`, `SHAPE_FLUX_TWIST_LP.md:22,62,221,294`, `earlier report.md:38`, `Principal_box_asymptotic_and_CTL_s_tightness_UV_tail_directionality_ex.md:228`, `REGION1-4_REFEREE.md:25`, `EDGE_MGF_HERGLOTZ_TRANSPORT.md:14,44`, `HOLONOMY_EXTREMA_ANISOTROPIC.md:47`, `ZERO_FREE_BOUNDARIES.md:189`, `R2_REFEREE_REPLICATION.md:18,55`. Certified values are `delta = 1.2207776338377107650...e-4` and `a_* = 9.010852311502157306...` (12-dp rounding `9.010852311502`). These are display-only rounding slips; no threshold conclusion changes. `PATCHES.md` lists all scanned occurrences, and P8 gives a representative diff.

## 3. Statement-fidelity summary

| Module(s) | Formal content | Actual-Wilson scope / verdict |
| --- | --- | --- |
| `earlier report.lean` (root) | Integer cube-family identities, `Ldeg2_values`, vacuous `link_cube_count_12` | Uses `native_decide` (lines 20,25,31), no namespace, outside `YM` library; **FAIL policy/statement fidelity**; quarantine or repair |
| `earlier report/FluxLP.lean` | Cubic flux-twist rational LP algebra | Header lines 37-40 disclaim actual Wilson; line 59-61 wording overclaim flagged (P5); math is rational algebra |
| `earlier report/Core.lean`, `earlier report/*`, `earlier report/Core.lean` | Rational Gram-margin/tower/optimizer algebra | `/16` (lossy) and `/4` (sharp) both formalized; add deprecation pointer; no actual-Wilson estimate |
| `report/Target.lean`, `ChallengeV02/YMChallengeV02.lean` | Abstract spectral interface / draft challenge target | Declared `sorry` placeholders only (3); not completed theorems; actual-Wilson OPEN |
| All other 70+ rational/finite groups (including `W38C16`, `W38C18`, `W38C21`, `W38Cert`, `W38E100`, `W38F1`, `earlier report`, `earlier report`, `earlier report`, `earlier report`, `earlier report`, `earlier report`, `earlier report`, `earlier report`, `earlier report`, `earlier report`, `earlier report`, `earlier report`, `earlier report`, `earlier report`, `earlier report`, `earlier report`, `earlier report`, `earlier report`, `earlier report`, `earlier report`, `earlier report`, `earlier report`, `earlier report`, `earlier report`, `earlier report`, `earlier report`, `RatCert`, `SharpGram`, `C09CORE`, etc.) | Rational/algebraic/finite-combinatorial cores and certificates | **PASS** static statement fidelity: finite rational scope; no actual 4D SU(2) Wilson theorem; all actual-Wilson inputs remain OPEN |

## 4. Canonical module map

`MODULE_MAP.md` and `module_map.json` cover every discovered `.lean` file: 73 module groups (168 nested files), 4 standalone `lean/YM/` files (`Test.lean`, `W36Cavalry.lean`, `W37Cavalry.lean`, `earlier report.lean`), and the root file `lean/earlier report.lean`. Each group row records files, line/declaration counts, namespaces, internal/external/unresolved import counts, `#print axioms` markers, code-token markers, and scope note; the JSON records per-file paths, SHA-256, declarations, imports, and tokens.

## 5. Candidate patches (not applied)

`PATCHES.md` and `patches/` contain 14 unified diffs and tables, all candidates only:

- **P1a-c:** reconcile the `.lean` count to 173 total = 172 library + 1 root in `docs/FORMALIZATION.md`, `README.md`, `docs/ATTACK_MAP.md`.
- **P2a-c:** qualify the blanket no-sorry/no-native_decide/standard-axiom sentence in `docs/FORMALIZATION.md`, `lean/README.md`, `RESULTS.md`.
- **P3:** replace the incomplete `docs/FORMALIZATION.md` module table with a complete 73-group/standalone/root map.
- **P4:** fix the two imports in `lean/YM/report/AxiomAudit.lean` to `YM.report.FluxSplit` and `YM.report.PinnedCore`.
- **P5:** fix `earlier report/FluxLP.lean` statement wording, legacy namespace labels, and the `axiomss` typo.
- **P6a-b:** add sharp `/4` deprecation pointers to `earlier report/Core.lean` and `RESULTS.md:477`.
- **P7a-b:** replace stale `R_coh <= C n'^2` targets and reconcile `OPEN_PROBLEMS.md` item 19 with `STATUS.md`/`ERRATA.md`.
- **P8:** representative stale rounding fix in `ANISOTROPIC_HOLONOMY.md:224` plus the full scanned occurrence table.
- Additional path/statement fixes are tabulated in `PATCHES.md` (legacy header comments in `earlier report`, `earlier report`, `earlier report`, `earlier report`, `earlier report`, an earlier working report, an earlier working report, an earlier working report, an earlier working report, an earlier working report; duplicate earlier working reports disposition; research path fixes).

## 6. Reproducibility, checks, and limits

- Run from the workspace root: `python3 audit.py`, `python3 analyze2.py`, `python3 build_map.py`, `python3 verify.py` (all pure Python 3 stdlib, read-only on the public tree; write only under the work package).
- `verify.py` snapshot result: **PASS=75 FAIL=0** (log: `out/verify.log`). Checks cover count reconciliation, exact token locations, unresolved imports, module-map defects, duplicate/unimported modules, `/16` vs `/4` threshold lines, stale public targets, overclaim/disclaimer lines, broken path families, stale rounding occurrences, artifact presence, public-safe output, and tamper tests: mutating `native_decide` -> `decide` drops detected hits 3 -> 0; mutating `sorry` drops 2 -> 0; synthetic broken links/paths are detected; replacing the stale `a_*` literal removes the match; fully-qualified imports resolve while bare names do not.
- `audit.py` builds `out/audit.json` and `out/lean_manifest.json`; `analyze2.py` builds `out/details.json`; `build_map.py` builds `MODULE_MAP.md`, `module_map.json`, `PATCHES.md`, and `patches/*.diff` from the snapshot.
- Limit: static audit only; no Lean kernel build or `#print axioms` run was executed. The public tree was live during the audit; all counts, line numbers, and diffs refer to the recorded snapshot and should be re-resolved before applying candidates.

## 7. Ledger movement and remaining open items

- **C21-L7** (series/Borel/Lean/consumer-DAG stale constants and toy-to-Wilson leaks; Lean/public-doc slice): `OPEN` -> audit evidence delivered: line-locked kill/flag register covering counts, policy sentence contradiction, broken imports/paths, duplicate/superseded modules and thresholds, stale public targets, overclaim wording, and stale rounding, with canonical module map and candidate patches.
- **C21-L3** (constants/quantifiers/uniformity/scope kill/retain register): secondary input delivered (statement-fidelity and scope rows).
- No actual 4D SU(2) Wilson theorem is proved, refuted, or strengthened; all actual-Wilson ledger rows remain **`OPEN`**. No public file was edited.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
