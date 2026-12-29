# Public Preflight Snapshot: C11-C20 and Support Packages

This note reports a read-only preflight of candidate archive updates from the C11-C20 campaign clusters and their support slots in the current wave. It is an operations snapshot, not a mathematical result.

## What was checked

- Manifest integrity: identifier and folder agreement, wave and slot scope, allowed themes, destination rules, duplicate destinations, collisions with the existing public tree, and SHA-256 of every submitted file.
- Public-content audit on staged copies using the same sanitization and archive-footer rules as the integrator: forbidden internal text and paths, dashes, whitespace, final newlines, allowed extensions, and file names.
- Offline relative-link and heading-anchor resolution against a read-only snapshot of the public tree.
- Prose gate for Markdown files.
- Integrator-card metadata: required fields, evidence-label tokens, listed-file existence, and unresolved placeholders.
- Duplicate package detection by slot, destination, and SHA-256.

## Snapshot at 2026-12-24 01:03 UTC

- Inbox packages in this scope: 371, spread over 237 slots.
- Candidate reports present from those slots: 243 of 248.
- Cards produced: 614 (135 pass, 291 warn, 188 block).
- Inbox cards: 73 pass, 127 warn, 171 block.
- Pre-submission report cards: 62 pass, 164 warn, 17 block.
- Verified repaired package copies: 310.
- Verified repaired report copies for blocked candidates: 16 of 17.
- Manifest SHA-256 mismatches: 0. Missing or unlisted package files: 0.
- Public tree snapshot: 1036 files, 20,613,576 bytes. Read-only baseline checks on the public tree pass: public-content audit (0 findings), prose gate (739 Markdown files), offline docs check (739 Markdown files, 9372 relative links, 27 required files).

## Defect classes found

All findings are mechanical except the three flagged exceptions; none is a mathematical refutation.

1. Public-audit findings on staged copies before repair: trailing whitespace (732), internal slot labels (597), other forbidden text (146), disallowed `.log` attachments (126), bare archive-host text that the standard replacement misses (42), missing final newline (2), and one secret-like assignment in a log helper.
2. Metadata defects: route names, wave labels, slot labels, or a table-breaking pipe in manifest title, summary, or results note (33 findings across 13 slots).
3. Destination filename labels: destination files or helpers carrying slot or wave prefixes (191 findings).
4. Public-tree collisions: two packages collide with content already present in the public tree (one duplicate research filename with different content, one already-listed research report).
5. Offline link failures: nested `research/<subdir>/` archive footers point at the wrong relative depth in two packages, and one candidate report links to two missing patch files.
6. Hygiene warnings: staged text retaining an internal token (347), derived title or summary needing sanitizing (145), Integrator cards listing missing files (101), card structure and missing-field findings (168), and reports lacking a derivable title or summary (8).

## Integrator guidance

1. Apply clean pass packages first; 73 inbox packages pass unmodified and 62 candidate reports pass pre-submission checks.
2. For blocked or warning packages, use the pre-sanitized, gate-verified fixed package copies prepared for this snapshot (310 available, each with a recomputed manifest and SHA-256), or ask the owner to resubmit with the listed one-line fix.
3. Mechanical repairs already prepared: standard text sanitization and archive footer, pre-sanitized helper attachments, `.log` helpers renamed to `.txt`, slot or wave prefixes stripped from destination filenames, manifest title/summary/results-note sanitization, and depth-correct archive footers for nested research directories.
4. Handle individually: one package whose log helper still contains a secret-like assignment (manual review, not auto-scrubbed), one candidate report with missing link targets, two public-tree collisions needing deduplication or re-destination, and the 13 metadata-gap slots whose sanitized metadata must be taken from the fixed manifests.
5. Manual review remains required for mathematical soundness, actual-Wilson versus model scope, evidence labels, and licence or credit correctness.

Counts are a live snapshot because the inbox mutates continuously; rerunning the preflight script in its operating slot reproduces and refreshes them.

## Labels

`NUMERICAL`: exact static preflight counts and SHA-256 comparisons. `OPEN`: end-of-wave totals and manual mathematical, scope, and licence review.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
