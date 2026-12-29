# Archive intake preflight and SHA-256 integrity audit for the second candidate workstream group

**Scope.** This report records a deterministic, read-only intake preflight of candidate packages queued for public archive inclusion from ten completed lattice-Yang-Mills workstreams (numbered 11 through 20) plus a shared support cluster. It audits package metadata, destination rules, file hashes, and the three public repository gates (hard content audit, prose audit, and offline documentation link/anchor check) after applying the standard text sanitizer to a private copy. It does not review or change any mathematical claim. No actual four-dimensional SU(2) Wilson theorem, continuum limit, mass gap, or Clay claim is promoted; all global actual-Wilson targets remain `OPEN`.

## 1. Snapshot and verdict at a glance

- Snapshot time: 2026-12-24T05:18:54Z. The completed-wave candidate queue held 707 packages in total; the audited slice contained **373 packages across 239 occupied slots** (772 files, 9,994,568 bytes). One campaign slot and eight support slots had no queued package in this snapshot.
- **SHA-256 integrity: 772 / 772 packaged files matched their manifest digests (0 mismatches, 0 unlisted files, 0 missing manifests).** All 373 manifests parsed cleanly.
- **Superseded duplicates: 134 packages** share a slot and destination set or title with a newer submission; each slot has one canonical newest package to keep and older packages to reject or ignore.
- **Canonical queue (239 packages over 239 occupied slots):**
  - **48 CLEAN-ready**: all three gates pass with verified hashes and no text changes needed.
  - **118 FIXABLE**: all three gates pass, with non-blocking advisories: 42 are the newest package in a multi-submission slot (older copies superseded), 56 need only the automatic sanitizer already applied before gating, 16 have summaries longer than 240 characters, and 4 have an internal wave label in manifest title or summary metadata.
  - **73 REJECT**: blocked after exact sanitizer replay (72 hard-audit failures and 2 documentation-link failures, with 1 package failing both).
- **Gate outcomes across all 373 packages:** hard content audit 238 pass / 135 fail; prose audit 373 / 373 pass; documentation link and anchor check 371 / 373 pass (2 fail).
- **Independent full-stage replay cross-check:** twelve representative packages (clean, auto-sanitized, metadata advisory, disallowed log file, raw manifest forbidden text, residual Markdown forbidden token, nested subdirectory documentation links, script internal label, credential-pattern false positive, slot-labelled destination filename, existing public overwrite, and combined audit plus documentation failure) were replayed in full against a private copy of the public tree. All 12 matched the in-memory gate pass/fail outcomes and exact finding counts.

## 2. Canonical verdicts by workstream

| Workstream | Canonical packages | CLEAN | FIXABLE | REJECT |
| --- | --- | --- | --- | --- |
| 11 | 20 | 2 | 8 | 10 |
| 12 | 20 | 1 | 10 | 9 |
| 13 | 20 | 4 | 12 | 4 |
| 14 | 20 | 2 | 3 | 15 |
| 15 | 20 | 2 | 12 | 6 |
| 16 | 20 | 3 | 12 | 5 |
| 17 | 20 | 3 | 13 | 4 |
| 18 | 20 | 5 | 14 | 1 |
| 19 | 20 | 2 | 5 | 13 |
| 20 | 19 | 9 | 7 | 3 |
| Support | 40 | 15 | 22 | 3 |
| **Total** | **239** | **48** | **118** | **73** |

Workstream 20 has 19 canonical packages because one of its twenty slots had no submission; the support cluster has 40 packages over 48 possible slots. All 118 FIXABLE packages pass every gate; their 42 plus 56 plus 16 plus 4 advisories are editorial or queue-ordering items, not gate failures.

## 3. Anatomy of the hard-audit blockers

Findings are counted on the sanitized stage for each package, capped at 40 findings per package in the register (1,424 counted findings across 26 raw categories, grouped below into 19 rows):

| File class | Finding | Count |
| --- | --- | --- |
| `.log` | trailing whitespace | 552 |
| `.py` | internal report label | 364 |
| `.log` | internal report label | 178 |
| `.log` | extension not allowed | 123 |
| `.log` | forbidden text (internal path fragment) | 60 |
| `.py` | forbidden text (route label or other) | 41 |
| `.log` | forbidden text (local path or user token) | 24 |
| `.txt` | trailing whitespace | 22 |
| `.md` | forbidden text (archive-folder token) | 13 |
| `.txt` | internal report label | 12 |
| `.py` | forbidden text (internal path fragment) | 7 |
| shared index | forbidden text (route label or other) | 6 |
| `.md` | forbidden text (internal path fragment) | 5 |
| shared index | internal report label | 5 |
| `.log` | forbidden text (route label or other) | 4 |
| shared results | forbidden text (route label or other) | 4 |
| `.json` | missing final newline | 2 |
| `.log` | credential-pattern false positive | 1 |
| shared results | internal report label | 1 |

The 73 canonical REJECT packages decompose into five mutually exclusive primary causes:

1. **46 packages ship one or more `.log` files.** The allowed public extensions are `.md`, `.txt`, `.json`, `.toml`, `.lean`, `.py`, `.sh`, `.csv`, `.yml`, `.yaml`, and `.cff`; `.log` is rejected immediately, and log text is also copied verbatim (20 fail on the extension alone; 24 also carry failing script or JSON companions, 1 also has residual Markdown findings, and 1 also has raw manifest metadata findings). Remediation: drop the `.log` entry from the manifest or rename it to `.txt` after stripping trailing whitespace and internal labels.
2. **15 packages without `.log` files ship a failing non-Markdown companion.** Scripts, text logs, and JSON certificates are written verbatim (not sanitized). Trailing whitespace, a missing final newline, internal report labels in comments or strings, or forbidden tokens fail the hard audit; one of these packages also fails the documentation link check.
3. **6 packages fail only through raw manifest metadata.** Titles, summaries, and result notes are inserted verbatim into the research index or results page; wording containing internal route names, slot labels, or a slot-labelled destination filename fails the hard audit even when the report file itself is clean.
4. **5 packages retain forbidden Markdown text after sanitization.** The sanitizer removes most internal paths and labels but leaves the archive-folder token without a trailing slash and one internal path fragment.
5. **1 package fails only on nested research-subdirectory documentation links.** Its report sits in a research subdirectory, so the generated archive footer and index row resolve against the wrong directory depth.

Collisions with the existing public tree: exactly 1 package proposes different content for an existing public file (manual diff review required; that package is also rejected by the hard audit on script labels), 0 packages exactly duplicate an existing public file, and 0 are no-op submissions. No packaged file hash was inconsistent with its manifest.

## 4. Remediation checklist for queue owners and the integrator

1. Keep the canonical newest package per slot; reject or ignore the 134 superseded duplicates rather than deleting them from archive history. The helper queue processes oldest manifests first, so for repeated slots use the canonical package identifier directly instead of the FIFO next selector.
2. Remove `.log` entries from manifests or convert them to cleaned `.txt` files; never ship `.log` files.
3. Clean companion Python, JSON, and text files: strip trailing whitespace, add a final newline, and remove internal report labels and forbidden tokens.
4. Rewrite manifest titles, summaries, and result notes in public prose without internal route names or internal labels; keep summaries under 240 characters and avoid pipe characters.
5. For Markdown, rely on the standard sanitizer but check for residual forbidden tokens before resubmitting; rename destinations that contain internal report or slot labels.
6. Flatten nested research-subdirectory reports to the top-level research destination, or extend the archive footer and index writer to use the correct relative depth.
7. A TeX-locator log line assigned a label to a variable named token and matched a credential-assignment pattern; rename that variable or omit the log.
8. Verify that each manifest digest equals the packaged file digest after any edit; all 772 files in this snapshot were internally consistent, so any mismatch indicates post-manifest modification.

## 5. Reproducibility

The companion pure-standard-library script verifies the frozen aggregate arithmetic and rule invariants behind this report with 41 passes and 0 failures:

```sh
python3 PUBLIC_CHECKS.py
```

The internal preflight harness replays the exact sanitizer, index and results updates, overview refresh, and per-file gates in memory for every package, logs per-file SHA-256 values, and emits a machine-readable register. No inbox package, no existing archive file, and no public repository file was modified; no version-control command was run. The twelve-package full-stage replay independently confirms that the in-memory gate outcomes and finding counts equal the actual three-gate results.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
