# Public Preflight Snapshot: First Ten Campaign Clusters

This note reports a read-only preflight of candidate archive updates from the first ten campaign clusters of the current wave. It is an operations snapshot, not a mathematical result.

## What was checked

- Manifest integrity: identifier/folder agreement, wave and slot scope, allowed themes, destination rules, duplicate destinations, and SHA-256 of every submitted file.
- Public-content audit on staged copies using the same sanitization and footer rules as the integrator: forbidden internal text and paths, dashes, whitespace, final newlines, allowed extensions, and file names.
- Offline relative-link and heading-anchor resolution against the current public tree.
- Prose gate for Markdown files.
- Integrator-card metadata: required fields, evidence-label tokens, listed-file existence, and unresolved placeholders.
- Duplicate detection by `(slot, destination, SHA-256)` across queued packages.

## Snapshot at 2026-12-23 19:15 UTC

- Current wave inbox packages in total: 271.
- Packages in the first ten campaign clusters: 118.
- Candidate reports present from those clusters: 118.
- Cards produced: 236 (137 pass, 31 warn, 68 block).
- Inbox cards: 58 pass, 5 warn, 55 block.
- Pre-submission report cards: 79 pass, 26 warn, 13 block.
- Verified repaired package copies: 117.
- Manifest SHA-256 mismatches: 0.
- Relative-link or anchor failures: 0.
- Prose-gate failures: 0.
- Baseline public tree: offline docs check passes (721 Markdown files, 9156 relative links, 27 required files); prose gate passes (721 Markdown files).

## Defect classes found

All findings are mechanical and fixable; none is a mathematical refutation.

1. Public-audit findings after standard sanitization: trailing whitespace (153), internal slot labels in helper files (95), disallowed `.log` attachments (24), bare repository-mirror wording that the standard replacement misses (17), other forbidden text (2), missing final newline (1).
2. Metadata defects: route names in manifest title or summary that the public audit rejects (11), slot-prefixed destination filename (1), missing manifest file (1 malformed early package).
3. Queue duplication: 31 duplicate package content/destination findings across the first ten clusters.
4. Hygiene warnings: destination filenames with a wave prefix (15), staged text retaining campaign paths (16), Integrator cards listing missing files (13), cards missing a required field (9), unresolved `__` placeholders (2).

## Integrator guidance

1. Apply clean pass packages first; 58 are clean unmodified.
2. For blocked or warning packages, use the pre-sanitized, gate-verified package copies prepared for this snapshot (117 available; every readable package in scope), or ask the owner to resubmit with the one-line fix.
3. Process only the earliest canonical package for each duplicate slot/destination/content set; discard stale duplicates from the queue by status, never by deleting source records.
4. Mechanical repairs already prepared: replace bare repository-mirror wording with neutral archive wording, pre-sanitize helper files, rename `.log` extras to `.txt`, strip leading slot prefixes from public filenames, and sanitize manifest title/summary fields.
5. Manual review remains required for mathematical soundness, actual-Wilson versus model scope, evidence labels, and licence/credit correctness.

Counts are a live snapshot because the inbox mutates continuously; rerunning the preflight script in the operating slot reproduces and refreshes them.

## Labels

`NUMERICAL`: exact static preflight counts and SHA-256 comparisons. `OPEN`: end-of-wave totals and manual mathematical, scope, and licence review.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
