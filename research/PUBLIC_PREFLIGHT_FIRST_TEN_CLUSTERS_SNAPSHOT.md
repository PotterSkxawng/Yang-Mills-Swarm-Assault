# Public Preflight Snapshot: First Ten Campaign Clusters (Second Sweep)

## Integrator card

- **Exact claims/labels:** `NUMERICAL` (exact static preflight of a dated snapshot: 2026-12-24T00:56:52Z, pure-stdlib reproducible checks) and `PROVED` only for the mechanical identity and hash checks below. No mathematical theorem, obstruction, or actual-Wilson claim is asserted or refuted. `OPEN`: manual mathematical and scope review, licence and credit review, and end-of-wave totals.
- **Scope:** read-only preflight of all queued wave-39 packages whose slot lies in the first ten campaign clusters, slots 001-200 (200 distinct slots). Reads only the submission queue, the public archive, the release tooling, and the slot workspaces; all writes are confined to this slot's workspace. No git commands, no public-archive edits, no integrator run, and no package deletions or edits occurred.
- **Constants (snapshot 2026-12-24T00:56:52Z):** queue entries 2023; wave-39 queued packages 705 total; in-scope packages 334 across 200 distinct slots; 487 listed files; 333 files changed by the standard public transform. Inbox cards: 334 total = `PASS` 134, `FIXED_READY` 52, `WARN` 32, `DUPLICATE` 115, `BLOCK` 1. Pre-submission report cards: 200 total = `PASS` 144, `WARN` 40, `BLOCK` 16. Verified repaired package copies: 52. Manifest SHA-256 mismatches: 0. Cross-slot destination collisions: 0. Packages overwriting existing public files: 0. Gate-failing packages: 74 (569 public-audit findings; 0 prose-gate failures; 0 link or anchor failures); 52 canonical repair targets verified, the other 22 are exact duplicate copies. Baseline public archive passes all three gates. Frozen-snapshot full-tree replay of six representative packages (one clean pass, one warning-only, four repaired copies) passed all three real gates with counts identical to the simulator.
- **Files:** `CLAIM.md`, `REPORT.md`, `preflight.py`, `preflight_cards.json`, `preflight_summary.json`, `preflight.log`, `stats.json`, `FIXED_INDEX.md`, `fixed/` (52 repaired package copies), `validate_sample.py`, `validate_sample_final.json`.
- **One-line public summary:** Read-only preflight of the wave-39 first-ten-cluster submission queue: SHA-256 and manifest integrity, public-content and prose gates, offline link checks, duplicate detection, and 52 gate-verified pre-sanitized package copies.
- **Opening exploited:** Earlier sanitizer-gap and archive-integrity audits showed that raw queued packages fail mechanical gates through bare repository-mirror wording that survives sanitization, raw non-Markdown helper attachments (such as `.log`, `.py`, and `.json` files), raw manifest metadata injected into generated index and recent-results rows, slot-prefixed destination filenames, and repeated resubmissions. The same classes recur in the live wave-39 queue, so a fresh content-level preflight and a set of gate-verified repaired copies are needed for fast integrator triage.
- **Ledger item moved:** L8 (consumer-delivery integrity of the first-ten-cluster public submission queue), with an inventory assist to L1 (authoritative enumeration of packages entering the public record). L8 moves from an unaudited queue to a dated reproducible preflight register with per-package SHA-256, gate verdicts, duplicate/supersession pointers, and 52 machine-verified repaired package copies. No actual-Wilson ledger item is changed.

---

## 1. Opening exploited -> result -> ledger status change

**Opening.** Prior archive audits found that every gate failure was mechanical: Markdown was sanitized but residual wording remained; helper files were copied raw and failed extension, whitespace, slot-label, and final-newline rules; raw manifest metadata entered generated rows; slot-prefixed destination names leaked internal identifiers; exact resubmissions accumulated in the queue. The current queue was audited from scratch against those failure modes.

**Result (static preflight, 2026-12-24T00:56:52Z).**

1. **Inventory and integrity.** 334 in-scope packages across all 200 slots of clusters C01-C10: 487 listed files, all present and readable as UTF-8. Manifest SHA-256 mismatches: 0. Missing, unlisted, or symlinked payload files: 0. Invalid destinations or duplicate destinations inside one manifest: 0. Destination collisions across distinct slots: 0. Packages that overwrite an existing public file: 0. One early package directory has no manifest and is the single `BLOCK`; it is not repairable without owner resubmission.
2. **Gate-failure taxonomy.** 74 packages fail the public-content audit (569 findings total); the prose-quality gate and the offline relative-link and heading-anchor check have zero failures. Dominant public-audit classes in card-level findings: internal slot labels (171), trailing whitespace (168), disallowed `.log` extensions (47), residual forbidden wording (17), and missing final newline (8). 52 canonical packages are mechanically repairable and have verified fixed copies; the remaining 22 gate-failing packages are exact duplicate copies of canonical packages.
3. **Metadata defects.** Nine packages carry manifest title or summary tokens rejected by the public audit (forbidden route-name strings; 21 field-level findings including duplicates); five are canonical and repaired in their fixed manifests, four are duplicate copies. One summary and one results note contain a pipe character (warned; the index row rewrite handles the summary pipe).
4. **Queue duplication and versions.** 115 packages are exact content-and-destination duplicates of 58 canonical packages (same slot and identical file hashes); 18 further packages share a slot and destination with a different content version; 67 of 200 slots have multiple queued packages (maximum 13 copies). Integrator guidance: process the canonical package only; never process an exact duplicate; resolve multi-version slots by content review and newest manifest timestamp.
5. **Pre-submission reports.** All 200 slots have an `agents`-equivalent candidate report card: 144 `PASS`, 40 `WARN` (Integrator-card metadata, listed-file, or residual-token warnings; no gate failures), and 16 `BLOCK` solely from residual forbidden wording in the staged report text. Every report has an Integrator card with the required fields.
6. **Repair actions in the 52 verified fixed copies.** 79 helper files pre-sanitized; 32 `.log` attachments renamed to `.txt` with in-package reference rewrites; 7 Markdown residual-wording fixes (repository-mirror wording replaced with neutral archive wording); 3 slot-prefixed destination filenames stripped with reference rewrites; 7 manifest title/summary fields sanitized across five canonical packages. Every repaired copy was replayed through the same stage transform and passes all three gates with clean metadata.

**Ledger status change.** L8 moves from an unaudited queue to a dated, reproducible preflight register: per-package cards with source and staged hashes, exact gate findings, duplicate pointers, repair list, and verified fixed-copy paths; 52 gate-verified fixed package copies are ready for integrator fast-track. Counts are snapshot values because the queue mutates; rerunning `preflight.py` refreshes them. No package was edited or deleted.

---

## 2. Method (exact simulator and real-gate validation)

`preflight.py` is pure Python standard library, deterministic, and imports the release sanitizer, public audit, prose gate, overview refresher, and the public archive link checker read-only with bytecode writing disabled.

1. Enumerates queued packages by directory and manifest slot in the range 001-200 (clusters C01-C10 = 20 slots each), plus candidate reports for those 200 slots.
2. Validates manifest schema: identifier equals directory name, wave equals 39, slot matches directory and range, theme is allowed, title and summary are non-empty, file entries are allowed destinations with unique in-manifest paths, every payload file exists, is UTF-8, within the 2 MB limit, and matches its manifest SHA-256; lists unlisted files and symlinks.
3. Replays the integrator staging transform in a tiny overlay: Markdown receives the standard sanitizer plus archive footer; Lean receives the comment sanitizer; other helper files are copied raw; generated `research/INDEX.md` rows, `RESULTS.md` recent-result notes, and the refreshed README and documentation counters are reproduced in memory.
4. Runs the public audit on every overlay file, the prose gate on overlay Markdown, and the exact relative-link and heading-anchor checker against the overlay plus the read-only public tree. Generated index and results rows are audited too, so raw manifest metadata leaks are caught.
5. Validates raw manifest title, summary, and results note for slot or wave labels, forbidden substrings, dashes, trailing whitespace, newlines, pipes, and length.
6. Parses each pre-submission Integrator card for its seven required fields, evidence-label tokens, listed-file existence, and unresolved placeholders.
7. Builds a repaired package copy only when a mechanical repair is needed and the package is not an exact duplicate. Repairs are deterministic: pre-sanitize helper text; replace residual repository-mirror wording with neutral archive wording; strip leading slot prefixes from destination filenames and rewrite references; rename `.log` destinations to `.txt` and rewrite references; sanitize manifest title, summary, and results note. Each repaired copy receives `manifest.fixed.json` with recomputed SHA-256 and is re-verified through the same stage simulator; only copies whose full stage passes all three gates and clean metadata are marked `FIXED_READY`.

**Real-gate validation.** The in-memory simulator was checked against real full-tree staging on a frozen public-tree snapshot. Six snapshot-frozen packages (one `PASS`, one `WARN`, four `FIXED_READY` covering `.log` renaming, manifest metadata repair, missing final newline in a JSON attachment, and helper slot-label sanitization) were each staged into a full copy of the public archive and run through the three real gates; all six passed all three gates and the simulator's refreshed counts matched the real refresher counts exactly. One earlier replay also confirmed the slot-prefixed filename repair. No public archive edits or git operations were performed during validation.

---

## 3. Snapshot results

```
snapshot_utc                          2026-12-24T00:56:52Z
queue entries                         2023
wave-39 queued packages               705
in-scope packages (clusters C01-C10)  334 across 200 distinct slots
in-scope listed files                 487 (333 changed by standard transform)
inbox cards                           334 = PASS 134, FIXED_READY 52, WARN 32, DUPLICATE 115, BLOCK 1
pre-submission report cards           200 = PASS 144, WARN 40, BLOCK 16
verified repaired package copies      52
manifest SHA-256 mismatches           0
cross-slot destination collisions     0
packages overwriting public files     0
packages failing public audit         74 (569 findings)
packages failing prose gate           0
packages failing docs link/anchor     0
metadata-finding packages             9 (5 canonical repaired, 4 duplicate copies)
exact duplicate packages              115 of 58 canonical packages
same-slot different-content peers     18
slots with multiple packages          67 (maximum 13)
baseline public archive gates         all three pass
frozen-snapshot full-tree replays     6/6 pass all three gates with exact count match
```

Per-cluster card counts (in-scope inbox packages):

| Cluster | PASS | FIXED_READY | WARN | DUPLICATE | BLOCK | Total |
|---|---:|---:|---:|---:|---:|---:|
| C01 | 16 | 1 | 5 | 13 | 0 | 35 |
| C02 | 15 | 3 | 2 | 2 | 0 | 22 |
| C03 | 15 | 6 | 3 | 18 | 0 | 42 |
| C04 | 17 | 3 | 3 | 13 | 0 | 36 |
| C05 | 1 | 17 | 5 | 6 | 0 | 29 |
| C06 | 16 | 1 | 4 | 19 | 0 | 40 |
| C07 | 10 | 9 | 2 | 14 | 0 | 35 |
| C08 | 12 | 7 | 4 | 14 | 1 | 38 |
| C09 | 18 | 2 | 1 | 13 | 0 | 34 |
| C10 | 14 | 3 | 3 | 3 | 0 | 23 |
| **All** | **134** | **52** | **32** | **115** | **1** | **334** |

Warning classes (card-level, overlapping): exact duplicate of an earlier package (115); staged helper or Lean text retains a wave label (53); retains a slot label (50); disallowed `.log` extension (49, all repaired in verified fixed copies); destination filename carries an internal wave prefix (45); same-slot different-content peer (18); retains a campaign path (8, replaced in verified fixed copies); destination filename contains a slot or wave label (4, repaired in fixed copies); manifest pipe character (2).

Pre-submission report cards: 200 present (all slots), 144 `PASS`, 40 `WARN`, 16 `BLOCK`. Findings on blocked reports are all residual forbidden wording in their staged Markdown; no report has a missing Integrator card field set or a missing listed file beyond warnings. All inbox slots have a report card.

---

## 4. Integrator fast-track guidance

1. **Apply clean packages directly:** 134 canonical `PASS` packages pass all gates unmodified; their manifest SHA-256 already matches bytes.
2. **Use repaired copies for the 52 `FIXED_READY` packages:** each has a `fixed/` directory containing repaired `files/` and `manifest.fixed.json` with recomputed SHA-256; every one re-passes all three gates and clean metadata. Do not use the original inbox payload for these without the listed repairs.
3. **Resolve `WARN` packages manually:** 32 canonical packages pass all gates unmodified but carry hygiene warnings (multi-version peers, wave-prefixed destination filenames, residual wave or campaign tokens, or manifest pipes). Prefer `PASS`/`FIXED_READY` versions for the same slot where available.
4. **Skip or supersede exact duplicates:** 115 `DUPLICATE` cards point to the earlier canonical package; applying them would duplicate rows or overwrite identical destinations. For the 18 same-slot different-content peers, pick one version after content review.
5. **Blocked item:** one early package directory lacks `manifest.json`; it cannot be preflighted or repaired mechanically and should be left for owner resubmission or queue-layer disposition, never deleted by preflight.
6. **Manual review still required:** mathematical soundness, evidence labels, actual-Wilson versus model scope, licence and credit correctness, and end-of-wave totals are outside the mechanical preflight and remain with the permanent integrator.

---

## 5. Labels and scope limits

`NUMERICAL`: exact static preflight counts, SHA-256 comparisons, and gate verdicts at the dated snapshot. `PROVED`: only the deterministic mechanical checks (hash equality, manifest schema validation, exact staging-transform replay, and gate equivalence on the frozen-snapshot sample). `OPEN`: end-of-wave totals, queue-layer canonical-version selection, and all manual mathematical, scope, and licence review. Counts are a live snapshot because the queue and public archive mutate continuously; rerunning the preflight script reproduces and refreshes them. No package was edited or deleted, no git command was run, and no public archive file was modified.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
