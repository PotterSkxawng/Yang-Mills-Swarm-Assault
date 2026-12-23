# Lean credit and license audit

**Scope:** Lean-related outputs across the current wave and the public archive: source credit, licenses, external snapshots, and absence of copied unlicensed files. Snapshot: 2026-12-23 07:25 UTC; the wave is still active. This is a provenance and license audit, not a mathematical review.

**Labels:** `PROVED` means an exact finite count or presence check in the audit scripts; `OPEN` means remediation or verification remains.

## 0. Bottom line

1. **`PROVED` No unlicensed material was copied.** The Alpoge-Sussman development (`ethanwsussman/Yang--Mills-LLM-experiment`, no license file), `arhancanli/yang-mills-mass-gap` (no license), rStation preprints, and Yi Yu's Zenodo package are cited only; no Lean or prose files from them were copied into working slots or the public archive. Where Alpoge-Sussman is used materially, the text says it has no license and is cite-only with no files copied.
2. **`PROVED` External Lean snapshots in private slots are licensed and retain notices.** The only external Lean trees present are Apache-2.0 repositories (Goldstein-Guevara `qed3-mass-gap`, Srivats `fisher-lorentz-formalization`, Bundschu `mass-gap`, Armstrong `balaban-lean`, and the October 2026 `yang-mills-group/YM` package) plus Smith's CC-BY-4.0 Lean companion. Full clones/archives retain `LICENSE`; 28 files reused from `balaban-lean` inside `qed3-mass-gap` are hash-identical with their LICENSE.
3. **Main credit defect is the export sanitizer, not copying.** The sanitizer rewrites the proper name `an external public claim` to `an external public claim`, and replaces report identifiers and paths with an earlier working report or archive placeholders. In the public archive 84 files carry such artifacts: 51 occurrences of `an external public claim` (47 in `research/GLOBAL_EXTERNAL_SURVEY.md`, plus `LOWDIM_RECONCILIATION.md`, `PRINCIPAL_FLUX_LEAN.md`, `LEAN_COUNTEREXAMPLE_CERTIFICATES.md`), 108 legacy `an external claim` occurrences (`ledger/CLAIMS.md` 75, `UV_OS_RECONSTRUCTION.md` 32, `ledger/MANIFEST-sources.md` 1), 68 `the working archive`, 81 `the working archive`, and 54 report-identifier corruptions. Lean provenance files (`CAVALRY_LEAN.md`, `LEAN_FIDELITY_AUDIT.md`, `SDPIGRAM_LEAN.md`, `WILSON_PSTS_AUDIT.md`, `SMITH_LEAN_AUDIT.md`) lost module names, report names, and commands.
4. **Forward-looking export risk:** simulating the same sanitizer on the pending wave inbox shows `an external public claim` going from 1013 occurrences to 0 across 342 unique credit-bearing Markdown/Lean files, including every Lean-focused public candidate (statement-fidelity 23 to 0, external watch 12 to 0, verification scout 6 to 0, audit kit 3 to 0, Lean rational cores 2 to 0, Lean core 1 to 0, consumer audit 1 to 0). Exporting those files without fixing the sanitizer erases an external public claim attribution from every public credit table.
5. **Public acknowledgments are mostly fixed but incomplete.** `docs/ACKNOWLEDGMENTS.md` now correctly credits `hairer/humanise-yang-mills` (CC-BY-4.0) and `scottnarmstrong/yang-mills-informalization` (Apache-2.0) separately, and tags the October package Apache-2.0. It still omits `AIdevsmartdata/yang-mills-lean-statement` (Apache-2.0), despite being cited as a statement-fidelity comparator. `OPEN`.
6. **Public Lean provenance is clean except two local items.** The public workspace has 98 Lean files in 31 module groups. Imports use only `Init`, `Mathlib.*`, and `YM.*`, except two bare sibling imports in `YM/report/AxiomAudit.lean`. Code-level `sorry` occurs only in the two documented placeholder targets (`report/Target.lean` with 2, `ChallengeV02/YMChallengeV02.lean` with 1); there is no code-level `axiom`, `admit`, or `native_decide`. Attribution headers appear in exactly three report modules and carry Shoal URL plus issues #8/#11, the October commit pin, and Alpoge-Sussman cite-only language. One pointer in `YM/report/Counterexamples.lean` to `research/SHOAL_YM_AUDIT.md` is broken because that file is not in the public archive. `OPEN`.
7. **Slot-level license hygiene:** external snapshots in two working slots have full LICENSE files, commit pins, and results tables. Two scratch/derived caches lack a local license copy: a derived Lean 4.37 copy of Bundschu's Lean files (parent has Apache-2.0 LICENSE) and four fetched an external public claim `.lean` files with retained headers but no local LICENSE text. Both are private evidence caches and should carry a LICENSE/provenance note or be removed before release. `OPEN`.

## 1. Canonical source and license ledger

| Source | License | Required credit form |
|---|---|---|
| Shoal `shoal/yang-mills-mass-gap`, issues #8 (V-2), #11 (V-5) | public issue tracker | URL and issue ids; verification protocol only, not a proof |
| an external public claim October 2026 Lean package, `yang-mills-group/YM` | Apache-2.0 | commit `319ecd5274241200b27bb5b143a59133fd670ea6`; retain LICENSE/NOTICE/THIRD_PARTY if files reused |
| L. Alpoge and E. Sussman, `ethanwsussman/Yang--Mills-LLM-experiment` | no license file | cite only; no files copied or redistributed |
| M. Goldstein and A. Guevara, `marikgoldstein/qed3-mass-gap` | Apache-2.0 (code), CC-BY-4.0 (Hexagon companion papers) | authors, repo, licenses; 3D abelian Higgs only |
| S. Armstrong, `scottnarmstrong/balaban-lean` | Apache-2.0 | author, repo, license |
| B. G. Srivats, `bharathsrivats/fisher-lorentz-formalization` | Apache-2.0 | author, repo, license; strong-coupling area law only |
| C. Bundschu, `ColinBundschu/mass-gap` | Apache-2.0 | author, repo, license; in-progress |
| S. Armstrong, `scottnarmstrong/yang-mills-informalization` | Apache-2.0 | author, repo, license |
| M. Hairer et al., `hairer/humanise-yang-mills` | CC-BY-4.0 | Hairer, repo, license; free-field control only |
| `AIdevsmartdata/yang-mills-lean-statement` | Apache-2.0 | repo, license; definitions only |
| rStation preprints, `rstation.ai/problems/yang_mills/papers` | no explicit license | cite URL and paper id; unrefereed; no copying |
| `arhancanli/yang-mills-mass-gap` | no license file | cite only; no copying |
| Yi Yu, Zenodo 25530047 | no license listed | cite only |
| A. Francescato, Hexagon 2612.00919v3, 2612.03348v2 | CC-BY-4.0 | cite; 3D SU(2), unrefereed |
| A. T. Smith, Zenodo 24094979 Lean companion | CC-BY-4.0 | cite record; private patched copies carry attribution |
| `xiyin137/OSreconstruction` (vendored in October package, noted by external audit) | Apache-2.0 | ModularPhysics Contributors, commit `936defd39f199b38301c05e8caeae6b16eb7d167` |

## 2. External Lean snapshots found in working slots

| Repository | Files (`.lean`) | License | Notices and pins |
|---|---:|---|---|
| `marikgoldstein/qed3-mass-gap` | 396 | Apache-2.0 | LICENSE and `lean/Balaban/LICENSE` retained; commit `ae798153...` |
| `bharathsrivats/fisher-lorentz-formalization` | 41 | Apache-2.0 | LICENSE retained; commit `43ed0011...` |
| `ColinBundschu/mass-gap` | 289 | Apache-2.0 | LICENSE retained; commit `9a93f328...` |
| `scottnarmstrong/balaban-lean` | 3,715 | Apache-2.0 | LICENSE retained; commit `493e9eb9...`; 28 reused files hash-identical |
| October 2026 package (`yang-mills-group/YM`) | 4 fetched files (not full clone) | Apache-2.0 | headers retained; commit `319ecd5...`; no local LICENSE copy in fetch cache |
| Smith Lean companion (patched copies) | 6 | CC-BY-4.0 | credited in report and cited to Zenodo 24094979 |

No full clone of an unlicensed repository was found. Two derived/partial caches (`ColinBundschu` Lean 4.37 scratch copy; fetched an external public claim sample files) lack a local LICENSE file and should receive a NOTICE or be removed before release.

## 3. What is already accurate

- Full external survey credits all main sources with URLs, commits, and licenses; it explicitly marks cite-only items.
- External replay report: pinned commits and licenses for three Apache-2.0 clones, hash check of 28 reused `balaban-lean` files plus LICENSE, static token audit, and a credits section naming all authors and licenses; local Mathlib-dependent builds are honestly left `OPEN`.
- Repository-watch report: correct owner `hairer/humanise-yang-mills`, CC-BY-4.0, Armstrong/Apache-2.0, Goldstein/Apache-2.0 plus Hexagon CC-BY-4.0, an external public claim/Apache-2.0, Alpoge-Sussman cite-only.
- Statement-fidelity, Lean audit-kit, rational-core, and consumer-chain reports each include explicit Shoal issues, the an external public claim commit pin, Alpoge-Sussman cite-only language with no copying, and per-repo licenses for licensed infrastructure.
- New Lean modules written in this wave use only `Init` or existing `YM.*` imports and contain no external identifiers or copied code.

## 4. Recommended remediation

1. **Fix the export sanitizer before exporting credit-bearing reports.** Remove the replacement of `an external public claim` (and other proper names) with generic phrases; stop replacing report identifiers inside code spans, filenames, and commands; collapse `report report` to an earlier working report; handle bare archive-path mentions consistently; sanitize slot labels in manifest titles, summaries, and result notes too.
2. **Curate the 84 affected public files.** Highest priority: `GLOBAL_EXTERNAL_SURVEY.md` (47 credit losses plus 5 path losses), `ledger/CLAIMS.md` (75 legacy substitutions), `UV_OS_RECONSTRUCTION.md` (32), `CAVALRY_LEAN.md` (unreadable submission provenance), `LEAN_FIDELITY_AUDIT.md` (module identifiers lost), `SDPIGRAM_LEAN.md`, `LEAN_COUNTEREXAMPLE_CERTIFICATES.md`, `PRINCIPAL_FLUX_LEAN.md`, `WILSON_PSTS_AUDIT.md`, `SMITH_LEAN_AUDIT.md`.
3. **Add the missing acknowledgment:** `AIdevsmartdata, yang-mills-lean-statement (Apache-2.0, v1.1.0): candidate ClayYM statement and mutation guards; definitions only, no files copied.`
4. **Public Lean hygiene:** change `import FluxSplit` / `import PinnedCore` in `YM/report/AxiomAudit.lean` to `YM.report.FluxSplit` / `YM.report.PinnedCore` (or document the correct invocation), and repair or remove the stale `research/SHOAL_YM_AUDIT.md` pointer in `YM/report/Counterexamples.lean`.
5. **Private caches:** copy Apache-2.0 LICENSE plus a provenance note into the derived Lean 4.37 Bundschu scratch copy and the fetched an external public claim sample directory, or delete them before release. Keep all unlicensed repositories cite-only and never copy their files.
6. **Before applying pending Lean candidates:** preflight the post-sanitize text for surviving archive-path tokens or internal slot labels; several Lean-focused reports retain bare archive-path/identifier fragments after sanitization.

## 5. Reproducibility and scope

The audit is a read-only pure-Python standard-library scan of the working slots, the public archive, and the private inbox (snapshot 2026-12-23 07:25 UTC). It performs 78 snapshot self-tests (all pass) and checks compliance findings separately (12 remain open at snapshot, mostly pipeline remediation plus the missing acknowledgment and two private-cache notices). No mathematical claim in any Lean report was re-proved or re-labelled here; actual four-dimensional SU(2) Wilson mass gap remains `OPEN`. External claims remain `CLAIMED` by their authors unless previously verified in the survey.

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
