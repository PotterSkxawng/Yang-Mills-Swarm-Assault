# Lean Public CI Audit: forbidden tokens, unresolved imports, duplicates, stale docs, and statement fidelity

## Integrator card

- **Exact claims/labels.**
  - `PROVED` (static, line-locked source verdict): the public `lean/` tree has 133 `.lean` files (132 under `lean/YM/`, 128 inside 50 module-group directories, 4 root-level files under `lean/YM/`, 1 root-level file `lean/earlier report.lean`); 128 files pass the static CI gate and 5 files fail it.
  - `PROVED` (static): code-level forbidden tokens are exactly 3 `sorry` (`YM/report/Target.lean:57,75`, `YM/ChallengeV02/YMChallengeV02.lean:625`) and 3 `native_decide` (`lean/earlier report.lean:20,25,31`); 0 custom `axiom` declarations, 0 `admit`, `implemented_by`, `extern`, `unsafe`, `partial`, `opaque`.
  - `PROVED` (static): exactly 2 unresolved imports (`YM/report/AxiomAudit.lean:1` `FluxSplit`; `:2` `PinnedCore`); 0 import cycles; 0 duplicate-content files; 13 duplicate basenames; 32 shared namespaces.
  - `PROVED` (static, line-locked): 217 references in 44 public files point to nonexistent `YM/report/...` paths or `research/report.py|txt`; public docs also carry stale Lean counts (132/98/99) and claim source files "avoid `sorry` ... and `native_decide`" (`docs/FORMALIZATION.md:27,83`) despite the hits above.
  - `PROVED` (static, line-locked): 7 statement-fidelity anchors remain present in code (`report/Target`, `report/Target`, `report/SpectralCertificate`, `report/Definitions`, `report/PSTS`) plus the scratch module `report/Scratch.lean`, the quarantined `earlier report.lean`, and the draft `ChallengeV02` `sorry`.
  - `PROVED` (static, line-locked): 7 pre-publication inbox packages contain 10 Lean files in 5 unique Lean submissions (2 duplicated snapshot pairs); all 10 have 0 forbidden tokens and 0 custom axioms; 2 packages are duplicates; 1 Lean/AxiomAudit pair is outside the `lean/` tree with a bare unresolved `MoonshotCore` import; report-vs-file mismatches are confined to one principal-core submission (filenames, 0 vs claimed 31 `#print axioms`, 42 vs claimed 31 theorems), one Wick-core submission (21 vs claimed 17 audited declarations), and file-name prose in two others.
  - **Overall static CI verdict:** `FAIL` (5/133 public files flagged). **Full kernel rebuild/replay:** `OPEN` - no `lake build`/`lean` replay was performed in this lane; the findings are static/lexical/structural line-locked verdicts.
- **Scope.** Read-only audit of `the public repository/lean/` and pre-publication inbox Lean candidates. All candidate Lean files inspected are finite/rational/model-class cores whose reports state actual 4D SU(2) Wilson and Clay remain `OPEN`; no toy-to-Wilson overclaim was found in those Lean files. No actual-Wilson G-row is closed; no claim below is an actual 4D SU(2) Wilson theorem or proof.
- **Constants.** No new mathematical constants are claimed. Exact audit constants: 133 public `.lean` files (132 under `YM/`, 128 in 50 groups, 4 root under `YM/`, 1 root under `lean/`); 6 forbidden token sites (3 `sorry`, 3 `native_decide`); 2 unresolved imports; 13 duplicate basenames; 217 stale path references in 44 files; 7 inbox packages / 10 Lean files / 5 unique submissions / 2 duplicate snapshot pairs.
- **Files.** `lean_public_ci.py` (pure-stdlib deterministic checker), `LEAN_PUBLIC_CI_AUDIT.json` (machine-readable public findings), `check.log` (deterministic run log), `PATCH_NOTES.md` (candidate fixes for integrator only), `REPORT.md`. No `the public repository` file was modified.
- **One-line public summary.** Independent static CI audit of the public Lean tree and pre-publication Lean candidates finds 5 flagged public files (3 `sorry`, 3 `native_decide`, 2 bare unresolved imports, 1 stale scratch module), 217 broken `YM/report` documentation references, stale Lean counts and contradicted sorry-free/native_decide policy sentences, 7 unchanged statement-fidelity anchors, and report-vs-code count/filename mismatches in inbox Lean submissions; the public repository remains untouched and full kernel replay is `OPEN`.
- **Opening exploited.** The public Lean tree and pre-publication inbox Lean candidates had no standalone machine CI for forbidden tokens, import resolution, duplicate modules, stale Lean documentation, or statement-to-actual-Wilson fidelity; the existing GitHub workflow only runs `scripts/check_docs.py` (Markdown link/anchor checks, which pass with 0 broken Markdown links while code-span `YM/report/...` references remain broken).
- **Ledger item moved.** C21-L7 (Lean/public-doc stale-constant and toy-to-Wilson slice) -> line-locked source verdict delivered; C23-L6 (stale constants, broken paths, duplicate modules, errata) -> exact defect register and candidate patches delivered; C23-L3 (statement fidelity) -> secondary anchor re-verification delivered. Actual 4D Wilson G-rows remain `OPEN`.

## 1. Method and reproducibility

`lean_public_ci.py` is pure Python 3 standard-library, deterministic, and read-only on the repository. It:

1. enumerates every `.lean` file under `the public repository/lean` and parses module name from path, imports, declarations, namespaces, and hashes;
2. strips nested `/- ... -/` block comments, `--` line comments, and string literals before scanning for `sorry`, `admit`, `native_decide`, `implemented_by`, `extern`, `unsafe`, `partial`, `opaque`, and declaration-level `axiom`;
3. resolves every import against `YM.*` modules, `Init`/`Lean`/`Mathlib*`, and detects cycles;
4. checks duplicate content, duplicate basenames, shared namespaces/declarations;
5. audits public Lean docs for count claims, contradicted policy sentences, stale `YM/report`/`research/report` paths, broken Markdown links, and redacted fidelity text;
6. anchors statement-fidelity checks at exact source lines;
7. scans pre-publication inbox packages for `.lean` files, parses manifests, verifies Lean hashes, checks import resolution against declared destinations, duplicate packages/namespaces, forbidden tokens, and report-vs-code filename/count claims.

Run output headline (`check.log`): `PUBLIC_LEAN_FILES=133 (YM=132, module_groups=50, inside_groups=128, root_under_ym=4, root_under_lean=1)`, `PUBLIC_CI_PASS=128 PUBLIC_CI_FAIL=5`, forbidden code tokens `native_decide=3, sorry=3`, `IMPORT_CYCLES=0 DUPLICATE_HASH_GROUPS=0 DUPLICATE_BASENAMES=13 SHARED_NAMESPACES=32`, `STALE_YM_REPORT_REFS=217 in 44 files; BROKEN_MARKDOWN_LINKS=0`, `DOC_FINDINGS=11 FIDELITY_FINDINGS=11`, inbox Lean files 10 in 7 packages (2 duplicate snapshot pairs, 1 shared namespace, 0 overlapping declaration names), `VERDICT=FAIL_PUBLIC_LEAN_CI`.

Limits: static lexical/structural checks cannot replace kernel elaboration; all proved declarations still require a pinned Lean/Mathlib rebuild (`OPEN`; Mathlib build cache absent in this environment). The inbox reports' claimed compile/axiom exits were not replayed here.

## 2. Public Lean tree CI results

**Pass/fail:** 128 `PASS`, 5 `FAIL`:

| File | Verdict flag | Exact line-locked evidence |
|---|---|---|
| `lean/earlier report.lean` | `FORBIDDEN:native_decide`, `OUTSIDE_YM_LIBRARY` | `native_decide` at `:20:39`, `:25:37`, `:31:37`; root-level file outside the `YM` Lake library (not built by `lake build`); comments reference `report-117`/`report-101` at `:1,:17,:22`. |
| `lean/YM/ChallengeV02/YMChallengeV02.lean` | `FORBIDDEN:sorry` | `:625:3` `sorry` (draft target theorem `yangMillsExistenceAndMassGap`; header `:21-22` declares this single placeholder). |
| `lean/YM/report/Target.lean` | `FORBIDDEN:sorry` | `:57:3` and `:75:3` `sorry` placeholders (`continuum_spectral_gap_of_BPloc`, `mass_gap_of_nontrivial_continuum_limit`). |
| `lean/YM/report/AxiomAudit.lean` | `UNRESOLVED_IMPORT` | `:1` `import FluxSplit`, `:2` `import PinnedCore`; actual modules are `YM.report.FluxSplit` and `YM.report.PinnedCore`. |
| `lean/YM/report/Scratch.lean` | `STALE_SCRATCH` | Unreferenced scratch module; `trace_state` at `:7`; duplicate root-level `Spatial`/`ext` definitions at `:2-3` collide conceptually with `YM/report/PSTS.lean:35-39`. |

**Forbidden-token totals (comment/string-aware):** `sorry` 3, `native_decide` 3, custom `axiom` 0, `admit` 0, `implemented_by` 0, `extern` 0, `unsafe` 0, `partial` 0, `opaque` 0.

**Imports:** 0 cycles; only the two bare sibling imports above are unresolved. All `YM.*` edges resolve to files under `lean/`.

**Duplicates:** 0 byte-identical content pairs. 13 duplicate basenames, including two distinct `RationalSDPITransfer.lean` modules (`YM/report/RationalSDPITransfer.lean` and `YM/report/RationalSDPITransfer.lean`, different content and headers referring to stale `YM.report`/an earlier working report namespaces) and repeated `Test`/`Core`/`AxiomAudit` basenames across distinct module groups. 32 shared namespaces are expected within module families; the only ambiguous canonical-module case in the public tree is the duplicated `RationalSDPITransfer` basename plus the an earlier working report/an earlier working report `BlockAlgebra` basename.

## 3. Stale docs and broken-path findings

| Check | Path:line | Evidence / result |
|---|---|---|
| Stale Lean count | `README.md:7` | Badge "Lean 4: 132 source files"; actual 133 `.lean` files under `lean/` (132 under `YM/`, 128 inside 50 module-group dirs, 4 root under `YM/`, 1 root under `lean/`). |
| Stale Lean count | `README.md:79` | `132 source files, 50 module groups`; same mismatch. |
| Stale Lean count | `README.md:105` | `132 files across 50 module groups`; same mismatch. |
| Stale Lean count | `docs/FORMALIZATION.md:7` | "132 Lean source files across 50 module groups"; same mismatch (the 50 groups contain 128 files; 132 is the count under `YM/` including 4 root-level files). |
| Historical count | `research/EXISTENCE_LEAN_AUDIT.md:15` | "98 `.lean` files, 29,251 lines, 2,207 declarations"; stale snapshot vs current 133 files. |
| Historical count | `research/LEAN_HUMAN_MAP.md:14` | "**99 Lean modules**, **29,679 lines**"; stale snapshot. |
| Contradicted policy | `docs/FORMALIZATION.md:27` | "The source files avoid `sorry`, custom `axiom` declarations, and `native_decide`." Contradicted by the 6 hits above. |
| Contradicted policy | `docs/FORMALIZATION.md:83` | "It avoids `sorry`, custom axioms, and `native_decide`." Same contradiction. |
| Stale paths | 44 public files | 217 references to missing `YM/report/...` paths and `research/report.py|txt`; no `lean/YM/report/` exists. Top tokens: `lean/YM/report/SDPIGram.lean` x22, `YM/report/SDPIGram.lean` x19, `research/report.py` x11, `YM/report/SDPIGramUpgrades.lean` x10, `lean/YM/report/SDPIGramUpgrades.lean` x9, `lean/YM/report/Target.lean` x9, `lean/YM/report/SpectralCertificate.lean` x7, `YM/report/Counterexamples.lean` x6. Root cause: public sanitization replaced module/slot names with an earlier working report/`the public repository` placeholders. |
| Missing pointer | `lean/YM/report/Counterexamples.lean:8` | Points to `research/SHOAL_YM_AUDIT.md`; file absent from `the public repository/research/`. |
| Redacted audit | `research/LEAN_FIDELITY_AUDIT.md:3` | Scope is `lean/YM/{report,report,...}` and `research/{report,...}_LEAN_REPORT.md`; actual paths are `YM/report/Target.lean`, `YM/report/SpectralCertificate.lean`, etc. Static-scan sentence at `:4` also omits `ChallengeV02:625` and `earlier report.lean:20,25,31`. |

`scripts/check_docs.py` reports 0 broken Markdown links in key docs; the 217 broken references are code-span/path prose not covered by that checker.

## 4. Statement-fidelity anchors (exact source lines)

All findings below are static anchors/placeholders; no proved theorem is falsified, and none is an actual 4D SU(2) Wilson statement. Candidate fixes are routed via the integrator only.

| ID | File:line | Static finding | Candidate fix |
|---|---|---|---|
| M-1 | `lean/YM/report/Target.lean:9` (header), `:24-27`, `:57,:75` | Header claims "exact §3.5 One Cube main target statements"; lines 24-27 admit `hω`/`StateZ4` torus-limit hypothesis is absent; both targets are `sorry` placeholders. | Add `StateZ4`/`IsTorusLimitAlong`/`hω`/`O` fields, or relabel as weakened abstract placeholders. |
| H-1 | `lean/YM/report/Target.lean:29-30` | `HasLimitBridge T := ∃ D : TuningLimitData, D.tuning = T`; `TuningLimitData` has no faithfulness/nontriviality tie to the Wilson tuning, so a trivial Hilbert-space datum inhabits it for every `T`. | Add faithfulness/Wilson-smear fields or relabel as trivially satisfiable abstract interface. |
| H-2 | `lean/YM/report/SpectralCertificate.lean:171-175`, `:262-270` | `DeltaPerp` uses `Real.sSup` without `BddAbove`; unbounded trivial-vacuum rate set gives `sSup = 0`, so `Theorem_10_18_statement`'s `(d)↔(e)` fails at the unbounded endpoint. `Theorem_10_18_statement` is an unproved `def : Prop`. | Use `WithTop`/`ENNReal` `sSup` or add `BddAbove`/nontriviality; add `Δ_⊥ = Δ` if claiming full fidelity. |
| M-3 | `lean/YM/report/Definitions.lean:90-111` | `CompactSimpleGroup` extends compact Hausdorff group + faithful finite unitary rep but lacks `ConnectedSpace`/Lie/simple/continuity fields; `U(1)` and finite groups inhabit it although docstring `:95-97` says not to use finite groups. | Rename to `CompactGroupWithFaithfulRep` or add connected/Lie/simplicity/continuity fields. |
| L-1 | `lean/YM/report/Definitions.lean:364-375` | `HasMassGapWitness` omits `v ∈ (span ℂ {Ω})ᗮ` from its type although docstring/prose say `Ω⊥`. | Add the orthogonality conjunct. |
| L-2 | `lean/YM/report/SpectralCertificate.lean:209-218` | `NativeDecayTest` lacks Smith Definition 10.15 upper time bound `t_j ≤ b_{N_j,P}`; weaker interface. | Add the bound if claiming Definition 10.15 fidelity. |
| L-4 | `lean/YM/report/PSTS.lean:58-66`, `:89-94` | `TransferSpectrum` permits degenerate `r 1 = 1`; `PSTS` omits Prop. 29 simplicity clause. | Document explicitly or add simplicity field. |
| Scratch | `lean/YM/report/Scratch.lean:1-11` | Scratch `trace_state` examples and duplicate `Spatial`/`ext` definitions. | Exclude/remove from public tree. |
| Root native_decide | `lean/earlier report.lean:4,20,25,31` | Outside `YM` Lake library but inside `lean/`; `native_decide` introduces compiler-trust axioms and contradicts public policy. | Move under a declared library and replace `native_decide` by kernel `decide`, or quarantine explicitly outside the count/policy. |
| Challenge sorry | `lean/YM/ChallengeV02/YMChallengeV02.lean:21-22,:625` | Draft challenge has one `sorry` at target theorem; `docs/FORMALIZATION.md` omits this placeholder. | Document the three declared `sorry` placeholders explicitly in `docs/FORMALIZATION.md`. |

## 5. Pre-publication inbox Lean submissions audit

7 packages / 10 `.lean` files / 5 unique Lean submissions; 2 duplicate snapshot pairs have identical manifest SHA-256 sets (commit one snapshot each). All 10 Lean files have manifest-matching hashes, 0 forbidden code tokens, 0 custom axioms; all reports state finite/rational/model scope and actual 4D Wilson `OPEN` (no toy-to-Wilson Lean claim).

| Submission descriptor | Proposed public Lean file | Theorems / `#print axioms` | Exact line-locked findings |
|---|---|---|---|
| Principal-box rational core | `lean/YM/PrincipalCore.lean` | 42 theorem decls / 0 `#print axioms` | Report line 9 names a wave-prefixed `*_PrincipalCore.lean` plus `CheckAxioms.lean`/`axioms.log`/`checks.py` absent from the package; report lines 10,50 claim 31 `#print axioms` entries/lines but packaged file has 0; report lines 54,86 claim 31 audited/required theorems vs 42 actual; namespace lines 20,414 contain a wave/slot-derived identifier; hash matches. Duplicate snapshot pair. |
| K=210 toron rational core | `lean/YM/ToronK210Core.lean` | 23 / 23 | Report line 8 names a stale wave-prefixed `*_Core.lean` file; counts (23 theorems, 23 `#print axioms`) and manifest hash match; clean tokens. |
| C11 finite/rational Wick core | `lean/YM/C11FormalCore.lean` | 21 / 17 | Report line 15/32 names `FormalCore.lean`; report line 6 claims 17 audited declarations vs 21 theorem declarations; 4 unaudited names: `monomials_channels`, `row_sum_F2_coeff_doubled`, `p0_witness_values`, `gamma2_rational`; 17 `#print axioms` lines present; clean tokens. |
| Moonshot finite core A | `lean/YM/MoonshotCore/Core.lean` + `AxiomAudit.lean` | 50 / 50 | Report counts (50 theorems, 50 `#print axioms` lines) and hashes match; `import YM.MoonshotCore.Core` resolves under the declared `lean/` destination; clean tokens. Duplicate snapshot pair. |
| Moonshot finite core B | `research/MOONSHOT_FINITE_ALGEBRAIC_CORE_MoonshotCore.lean` + `..._AxiomAudit.lean` | 41 / 41 | Packaged under `research/` with prefixed names, outside the Lake `lean/` tree; `AxiomAudit.lean:1` bare `import MoonshotCore` is unresolved; report lines 61,75,83 name `MoonshotCore.lean` and commands that do not match packaged basenames; counts/hashes match; shares namespace `YM.MoonshotCore` with core A (0 overlapping declaration names in current snapshots, but duplicated namespace/module family). |

**Inbox verdict:** none of the 5 Lean cores carries forbidden tokens or an actual-Wilson overclaim; integration blockers are the principal-core report/count/artifact mismatches and duplicated snapshots, the Wick-core undeclared audited-count gap, the moonshot-core B out-of-tree/bare-import placement, and the shared `YM.MoonshotCore` namespace.

## 6. Opening -> result -> ledger status change

- **Opening exploited:** public Lean tree + pre-publication inbox Lean candidates lacked a standalone machine CI covering forbidden tokens, unresolved imports, duplicate/stale modules, stale Lean docs, and statement-fidelity anchors; prior docs CI checks only Markdown syntax.
- **Result:** deterministic pure-stdlib checker + 133-file public CI table (128 PASS / 5 FAIL) + 11 doc findings + 11 statement-fidelity anchors + 7-package/10-file inbox Lean audit; exact findings are catalogued in `LEAN_PUBLIC_CI_AUDIT.json` and candidate fixes in `PATCH_NOTES.md`.
- **Ledger status change:**
  - **C21-L7:** OPEN -> line-locked public Lean CI source verdict delivered (`FAIL_PUBLIC_LEAN_CI`: 6 forbidden token sites, 2 unresolved imports, 217 stale path refs, stale count/policy contradictions, 7 fidelity anchors, inbox report mismatches). Actual-Wilson portion remains `OPEN`.
  - **C23-L6:** OPEN -> exact stale-doc/broken-path/duplicate-module defect register delivered with line numbers and candidate patches; no public file edited.
  - **C23-L3:** OPEN -> secondary statement-fidelity anchor re-verification delivered (M-1, H-1, H-2, M-3, L-1, L-2, L-4 remain present in current public source).
- **Not claimed:** no 4D SU(2) Wilson theorem, no new constants, no kernel rebuild; full Lean build/replay remains `OPEN`.

## 7. Candidate fixes routed to integrator only

All edits are proposed in `PATCH_NOTES.md`; `the public repository` was not modified. Priority order: (1) fix `docs/FORMALIZATION.md:27,83` sorry-free/native_decide claim and stale counts (`README.md:7,79,105`, `docs/FORMALIZATION.md:7`, `docs/ATTACK_MAP.md:6`), (2) restore 217 redacted `YM/report/...` references and the redacted `research/LEAN_FIDELITY_AUDIT.md` scope, (3) fix `lean/YM/report/AxiomAudit.lean:1-2` bare imports and remove `report/Scratch.lean`, (4) quarantine or fix `lean/earlier report.lean` `native_decide`, (5) apply statement-fidelity fixes listed in §4, (6) resolve inbox submissions' filename/count/namespace/tree issues before committing any Lean candidate.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
