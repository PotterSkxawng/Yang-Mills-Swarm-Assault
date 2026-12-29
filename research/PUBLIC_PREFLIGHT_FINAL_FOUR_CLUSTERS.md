# Public Audit and Preflight of the Final Four Campaign Clusters

## Summary

A read-only preflight of the final four campaign clusters in the current wave scanned 70 queued public packages and 71 pre-submission candidate reports. It classified 69 cards as clean passes, 33 as warnings, and 39 as mechanically blocked, and prepared 140 of 141 gate-verified pre-sanitized package copies. The findings are mechanical delivery defects - raw manifest metadata, helper files copied without sanitization, nested archive footer links, disallowed log files, and one Lean identifier collision with a forbidden public-content substring - and not mathematical refutations. No public file was edited, no version-control operation was run, and the integration helper was never executed.

## Scope and labels

`NUMERICAL`: exact static preflight counts, SHA-256 comparisons, gate verdicts, and a 20-check synthetic fixture test. `OPEN`: end-of-wave queue totals, manual mathematical and scope review, and one Lean identifier collision reserved for manual repair. This is an operations report; it makes no claim about four-dimensional SU(2) Wilson estimates, a mass gap, or a Clay Millennium statement.

## Opening exploited and result

Earlier preflight work showed that raw candidate packages fail mechanical gates in predictable ways: the official Markdown sanitizer misses bare archive-repository wording and bare worker-archive text, manifests enter generated index rows without sanitization, helper scripts and logs are copied raw, log extensions are disallowed, nested research reports receive footer links calculated for the top research directory, and manifests can carry slot or wave labels. At the start of this lane no preflight pass covered the final four campaign clusters. Rerunning the preflight at 2026-12-24T05:10:48.799245+00:00 produced a complete card for every queued package and candidate report present:

| Card kind | Pass | Warn | Block | Total |
|---|---:|---:|---:|---:|
| Queued public package | 29 | 8 | 33 | 70 |
| Pre-submission report | 40 | 25 | 6 | 71 |
| Total | 69 | 33 | 39 | 141 |

Across all cards, 141 pre-sanitized copies were built and 140 re-verified by the public-content audit, the prose gate, and the offline documentation link check. The single unverified copy is one submitted Lean core whose legitimate theorem identifiers contain a forbidden public-content substring that cannot be removed without renaming code and recompiling. The fixture test passed 20 of 20 checks: clean package pass, dirty package block, SHA-256 tamper detection, deterministic rerun, and a verified repaired copy.

## Defect classes and remedies

1. **Raw manifest metadata (15 queued packages).** Titles, summaries, or result notes contain slot IDs, wave labels, forbidden route names, or a pipe. Fixed manifests clean those fields and recompute all file hashes.
2. **Raw helper-file audit failures (22 queued packages).** Staged findings across all cards include 224 internal slot labels, 189 trailing-whitespace lines, 40 disallowed log extensions, 31 bare worker-archive paths, 15 occurrences each of a restricted tool name, absolute user paths, and personal user text, 14 bare archive-repository mentions, 14 and 3 internal route names, 2 bare worker-role mentions, and 1 em dash. Fixed copies pre-sanitize text, whitespace, extensions, and directory names, then re-verify all gates.
3. **Sanitizer gaps in reports (6 candidate reports blocked).** Bare archive-repository wording, bare worker-archive text, and bare worker-role wording survive the official Markdown sanitizer although the public-content audit rejects them. Fixed copies replace them with neutral archive wording.
4. **Nested archive footer links (5 queued packages).** The official footer emits links appropriate for the top research directory; nested reports point at non-existent paths. Fixed copies compute links for the actual nesting depth.
5. **Lean identifier collision (1 package unverified).** A forbidden substring appears inside legitimate Lean theorem identifiers and print-axiom lines. Manual rename and recompile, or a recorded integrator decision, is required.
6. **Queue hygiene.** Some packages need manual selection for shared destinations or a destination already present in the public archive; 13 destination filenames carry an internal wave or campaign prefix. The fixed copies rename these safely and record every change.

## Integrator guidance

Apply the 29 clean packages first. For blocked or warning packages, use the verified fixed copies prepared by the preflight lane and keep the original source records untouched. Manually resolve the single Lean identifier collision and the shared-destination cases. Do not attach raw helper files as extras without pre-sanitizing them: of 556 landed non-report artifacts, only 105 were clean if copied raw. Manual review remains mandatory for mathematical soundness, scope labels, constants, and licences.

## Reproduction

The preflight script, card register, logs, fixture test, and repaired package copies are reproducible with pure standard-library Python. Counts are a live snapshot because the submission queue mutates; rerunning refreshes the register. No public archive file was modified, no version-control command was run, and the integration helper was never executed.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
