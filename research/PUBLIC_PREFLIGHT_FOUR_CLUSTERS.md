# Release preflight for the final campaign clusters: integrity, gate residuals, and repaired copies

**Snapshot (UTC):** 2026-12-24T03:24:47.578121+00:00. **Status label:** `NUMERICAL` (exact static audit counts and reproducible gate checks). No mathematical theorem, counterexample, or actual 4D SU(2) Wilson claim is asserted or refuted by this note.

## Summary

A read-only release preflight was run over public candidate packages from the final four campaign clusters of the current wave (the counterexample/obstruction sweep, shortest proof-chain, certification/formalization closure, and final synthesis clusters). The audit replayed the release staging transform, ran the public-content gate, the prose gate, and the offline relative-link and heading-anchor check on a private copy of the public tree, validated manifests and SHA-256 integrity, and generated self-contained repaired copies for candidates that fail a mechanical gate.

## Snapshot counts

| Item | Count |
|---|---:|
| All wave-40 packages in the release queue at snapshot | 630 |
| In-scope packages processed (present at final inventory: 90) | 88 |
| In-scope pre-submission report candidates | 71 |
| Total cards in this register | 159 |
| In-scope packages passing all gates unmodified | 52 |
| In-scope packages with a repaired, re-verified copy | 36 |
| In-scope packages needing manual remediation after repair | 0 |
| Pre-submission report candidates clean as-is | 62 |
| Pre-submission report candidates with a cleaned copy | 2 |
| Repaired copies re-verified by all three gates | 38 of 38 |

Baseline full-tree gates on the private copy: all three gates PASS (0 findings; 844 Markdown files; 10632 relative links; 27 required files)..

## What was checked

1. Manifest schema, id/directory consistency, allowed destination prefixes, duplicate destinations, unlisted files, and SHA-256 of every submitted payload against its manifest.
2. Exact staging transform: Markdown text sanitization with archive footer, Lean comment sanitization, raw helper attachments, research index row insertion, recent-results note, and automatic corpus-count refresh.
3. Three real release gates on the staged tree: public-content audit, prose/Markdown quality audit, and the offline documentation link/anchor checker.
4. Raw manifest metadata (title, summary, results note) against the same forbidden-token, slot-label, dash, e-mail, secret and whitespace rules, which the text sanitizer does not cover for metadata.
5. Integrator-card field presence and an advisory line-locked scope scan for affirmative proved-plus-actual-Wilson co-occurrences and unnegated toy/model-plus-Wilson co-occurrences.

## Failure taxonomy (in-scope packages and candidates)

Raw staged gate failures among in-scope packages: 35 of 88. By gate: audit_public=35.

Top gate finding classes (occurrences across packages, overlapping):

- 729 occurrences: `audit_public: internal slot label line N`
- 68 occurrences: `audit_public: trailing whitespace line N`
- 50 occurrences: `audit_public: forbidden text 'route-name token' line N`
- 36 occurrences: `audit_public: forbidden text 'internal path/' line N`
- 27 occurrences: `audit_public: extension not allowed: .log`
- 13 occurrences: `audit_public: forbidden text 'route-name token' line N`
- 9 occurrences: `audit_public: forbidden text 'archive' line N`
- 1 occurrences: `audit_public: missing final newline`

Raw metadata findings: title: forbidden text '...'=5; summary: forbidden text '...'=4; results_note: forbidden text '...'=1.

Advisory scope scan over primary Markdown candidates: affirmative proved-plus-actual-Wilson co-occurrence candidates = 6; unnegated toy/model-plus-Wilson co-occurrence candidates = 33. These are review flags only, not mathematical verdicts.

## Repairs and remaining manual work

Repaired copies are self-contained alternative packages (rewritten sanitized payloads, recomputed manifest hashes, and, where a gate cannot ever accept an attachment by type, that attachment omitted from the alternative manifest and listed in the repair notes). Originals in the queue are never edited, deleted, or moved.

For every repaired copy the staging transform and all three gates were replayed; 38 of 38 copies re-pass all three gates. The remaining 0 cards need author or integrator action (most often an author-supplied replacement for helper attachments with embedded internal labels or disallowed file types, or a manifest correction).

A calibration run over out-of-scope wave packages validated the gate against live queue input: 30 packages, 25 staged passes, 5 staged failures, and 5 packages with any failure including metadata or manifest checks.
Top out-of-scope failure classes: audit_public: extension not allowed: .log (4); audit_public: internal slot label line N (4); audit_public: forbidden text 'internal path/' line N (3); audit_public: forbidden text 'route-name token' line N (2); audit_public: forbidden text 'route-name token' line N (2).

## Scope, integrity, and limitations

- Read-only: no queued package, agent directory, or public-tree file was modified; all outputs are written under the preflight working directory only. Manual review of mathematical soundness, actual-Wilson scope, and licence/credit correctness remains `OPEN`.
- Counts are snapshot values because the release queue mutates continuously; rerun the offline checker for the current state.
- Original packages were re-hashed after the run; all processed package hashes matched.

## Labels

`NUMERICAL`: exact static audit counts and SHA-256 comparisons reproducible from the offline checker. `OPEN`: manual mathematical/scope/licence review and end-of-wave totals. No mathematical result is claimed or refuted here.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
