# Public Preflight Snapshot: Campaigns Eleven to Twenty and Support Submissions

This note reports a read-only preflight of candidate archive updates from campaign clusters eleven to twenty and the support roles of the current wave. It is an operations snapshot, not a mathematical result.

## What was checked

- Manifest integrity: identifier and folder agreement, wave and slot scope, allowed themes, destination rules, duplicate destinations, listed and unlisted package files, and SHA-256 of every submitted file.
- Staged integrator replay on a sandbox copy: apply the standard text sanitization and archive footer to Markdown, the standard comment sanitization to Lean source, copy other attachments, insert the research index row, apply any results note, refresh automatic counts, then run the public-content audit, the prose audit, and the offline documentation check.
- Metadata hygiene on fields that bypass text sanitization: manifest title, summary, and results note are checked for forbidden text, internal labels, dashes, whitespace, and table-breaking characters.
- Offline relative-link and heading-anchor resolution for changed Markdown files against the staged tree.
- Integrator-card metadata: required fields, evidence-label tokens, listed-file existence, and unresolved placeholders.
- Duplicate detection by `(slot, destination, SHA-256)` across queued packages.

## Snapshot at 2026-12-24 01:01 UTC

- Current wave inbox packages in total: 705.
- Packages in scope (campaigns eleven to twenty and support roles): 371 (94 pass, 107 warn, 170 block).
- Pre-submission report cards in scope: 243 (131 pass, 95 warn, 17 block).
- Combined cards: 614 (225 pass, 202 warn, 187 block).
- Duplicate pending package pairs: 0.
- Manifest SHA-256 mismatches: 0.
- Baseline public tree: public-content audit passes; prose audit passes (824 Markdown files); offline documentation check passes (824 Markdown files, 10,392 relative links, 27 required files).
- Staged sanitizer volume across in-scope packages: 3,896 slot-label replacements, 24 internal lines dropped, 7 private paths rewritten, 731 em dashes and 1,071 en dashes normalized, 84 slot labels rewritten inside code fences.

## Defect classes found

All findings are mechanical and fixable; none is a mathematical refutation.

1. Public-content audit findings after standard sanitization (overlapping): trailing whitespace 893; internal slot labels in helper attachments 603; disallowed file extensions 126; working-directory paths 72; forbidden route names 23 and 17; internal channel word 16; archive-mirror wording 16; absolute home paths 12 and account name 12; missing final newline 2; internal process wording 2; one secret-like pattern.
2. Documentation-link findings: 11 missing relative link targets across 2 packages.
3. Metadata defects: forbidden route names or wave labels in manifest title, summary, or results note (32 findings across 13 packages); 191 destination filenames carrying an internal slot or wave prefix; 2 destinations already listed in the research index; 1 destination colliding with an existing public file.
4. Hygiene warnings: 95 packages without an Integrator card near the top; 29 packages with slot labels inside code fences; 23 packages with internal lines dropped by the standard sanitizer; card fields missing in a minority of packages; 3 cards with no evidence-label token.

## Integrator guidance

1. Apply clean pass packages first: 94 in-scope packages pass all staged gates and hygiene checks unmodified; 131 pre-submission reports pass all staged gates.
2. For blocked packages, resolve one-line mechanical defects before submission: replace bare archive-mirror wording and working-directory paths, pre-sanitize helper attachments, rename disallowed extensions, fix or remove missing relative links, strip slot or wave prefixes from public destination names, and sanitize manifest title, summary, and results note fields.
3. Process only one canonical package per destination and content set; treat slot-prefixed destinations and metadata leaks as policy blocks even where the automated gates pass.
4. Manual review remains required for mathematical soundness, actual-Wilson versus model scope, evidence labels, and licence and credit correctness.

Counts are a live snapshot because the inbox mutates continuously; rerunning the preflight script in the operating slot reproduces and refreshes them.

## Labels

`NUMERICAL`: exact static preflight counts and SHA-256 comparisons. `OPEN`: end-of-wave totals and manual mathematical, scope, and licence review.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
