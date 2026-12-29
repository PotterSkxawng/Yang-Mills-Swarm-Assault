# Archive intake preflight and SHA-256 integrity audit for ten candidate workstreams

**Scope.** This report records a deterministic, read-only intake preflight of candidate packages queued for public archive inclusion from ten completed lattice-Yang-Mills workstreams. It audits package metadata, destination rules, file hashes, and the three public repository gates (hard content audit, prose audit, and offline documentation link/anchor check) after applying the standard text sanitizer to a private copy. It does not review or change any mathematical claim. No actual four-dimensional SU(2) Wilson theorem, continuum limit, mass gap, or Clay claim is promoted; all global actual-Wilson targets remain `OPEN`.

## 1. Snapshot and verdict at a glance

- Snapshot time: 2026-12-24T05:04:54Z. The completed-wave candidate queue held 707 packages in total; the audited ten-workstream slice contained **334 packages across 200 slots** (487 files, 7,525,782 bytes).
- **SHA-256 integrity: 487 / 487 packaged files matched their manifest digests (0 mismatches, 0 unlisted files).** One additional directory in the slice had no manifest and was marked missing/incomplete rather than hash-checked.
- **Superseded duplicates: 133 packages** share a slot and destination set with a newer submission; each slot has one canonical newest package to keep and older packages to reject.
- **Canonical queue (201 packages over 200 slots; one slot has an extra incomplete missing-manifest directory):**
  - **142 CLEAN-ready**: all three gates pass with verified hashes; 64 need no text changes and 78 rely only on the automatic sanitizer already applied before gating.
  - **12 FIXABLE**: all three gates pass, with non-blocking metadata advisories (over-long summaries, a pipe character in a summary, or an internal route label in the title only).
  - **47 REJECT**: blocked after exact sanitizer replay (46 gate failures) or missing manifest (1).
- **Gate outcomes across all 334 packages:** hard content audit 259 pass / 74 fail / 1 missing manifest; prose audit 333 / 333 readable packages pass; documentation link and anchor check 333 / 333 readable packages pass.
- **Independent replay cross-check:** six sampled packages (clean, auto-sanitized, metadata-advisory, disallowed log file, raw summary forbidden text, and residual Markdown forbidden text) were replayed in full against a private copy of the public tree. All 6 matched the in-memory preflight gate outcomes and exact finding counts.

## 2. Canonical verdicts by workstream

| Workstream | Canonical packages | CLEAN | FIXABLE | REJECT |
| --- | --- | --- | --- | --- |
| 1 | 20 | 19 | 0 | 1 |
| 2 | 20 | 16 | 1 | 3 |
| 3 | 20 | 14 | 1 | 5 |
| 4 | 20 | 17 | 0 | 3 |
| 5 | 20 | 5 | 0 | 15 |
| 6 | 20 | 19 | 0 | 1 |
| 7 | 20 | 11 | 1 | 8 |
| 8 | 21 | 13 | 1 | 7 |
| 9 | 20 | 17 | 2 | 1 |
| 10 | 20 | 11 | 6 | 3 |
| **Total** | **201** | **142** | **12** | **47** |

All 12 FIXABLE packages pass every gate; their advisories are 10 summaries longer than 240 characters (242 to 447 characters), one summary containing a pipe character that the index writer silently rewrites to a slash, and one title containing an internal route label (the title is not written into a public file unless a result note is also present).

## 3. Anatomy of the hard-audit blockers

Findings are counted on the sanitized stage for each package, capped at 40 lines per package in the register. The dominant categories are:

| File type | Finding | Count |
| --- | --- | --- |
| `.log` | trailing whitespace | 231 |
| `.py` | internal slot label | 153 |
| `.log` | extension not allowed | 49 |
| `.md` | forbidden text token | 16 |
| `.log` | internal slot label | 15 |
| `.json` | missing final newline | 8 |
| `.py` | trailing whitespace | 4 |
| `.md` | internal slot label | 4 |
| `.py` | forbidden text token | 2 |
| `.json` | internal slot label | 1 |
| `.sh` | internal slot label | 1 |

The 47 canonical REJECT packages decompose into five root causes:

1. **27 packages ship one or more `.log` files.** The allowed public extensions are `.md`, `.txt`, `.json`, `.toml`, `.lean`, `.py`, `.sh`, `.csv`, `.yml`, `.yaml`, and `.cff`; `.log` is rejected immediately, and log text also contains trailing whitespace and internal labels. Remediation: drop the `.log` entry from the manifest or rename it to `.txt` after stripping trailing whitespace and internal labels.
2. **8 packages contain a non-Markdown companion finding.** Scripts and JSON certificates are written verbatim (not sanitized). Trailing whitespace, a missing final newline, internal report labels in comments or strings, or forbidden tokens in a script fail the hard audit.
3. **6 packages fail through a raw manifest summary.** Summaries are inserted verbatim into the research index; wording containing internal route names (for example the internal shorthand for the two proof routes) fails the hard audit even when the report file itself is clean.
4. **5 packages retain forbidden Markdown text after sanitization.** The sanitizer removes most internal paths and labels but leaves tokens such as the internal name for the repository folder and some route labels.
5. **1 package has a missing manifest** (an empty directory in the queue); it cannot be staged and should be rejected or restored by its owner.

No package overwrote a different existing public file, no package exactly duplicated an existing public file, and no packaged file hash was inconsistent with its manifest.

## 4. Remediation checklist for queue owners and the integrator

1. Keep the canonical newest package per slot; reject or ignore the 133 superseded duplicates rather than deleting them from the archive history.
2. Remove `.log` entries from manifests or convert them to cleaned `.txt` files; never ship `.log` files.
3. Run companion Python, JSON, shell, and text files through a whitespace and label clean-up: strip trailing whitespace, add a final newline, and remove internal report labels and forbidden tokens.
4. Rewrite manifest titles and summaries in public prose without internal route names, internal labels, pipes, or em/en dashes; keep summaries under 240 characters.
5. For Markdown, rely on the standard sanitizer but check for residual forbidden tokens (the repository-folder name and unremoved route labels) before re-submitting.
6. Verify that each manifest digest equals the packaged file digest after any edit; all 487 files in this snapshot were internally consistent, so any mismatch indicates post-manifest modification.

## 5. Reproducibility

The companion pure-standard-library script verifies the frozen aggregate arithmetic and rule invariants behind this report with 26 passes and 0 failures:

```sh
python3 PUBLIC_CHECKS.py
```

The internal preflight harness replays the exact sanitizer, index/results update, overview refresh, and per-file gates in memory for every package, logs per-file SHA-256 values, and emits a machine-readable register. No inbox package, no existing archive file, and no public repository file was modified; no version-control command was run. The six-package full-stage replay independently confirms that the in-memory gate outcomes and finding counts equal the actual three-gate results.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
