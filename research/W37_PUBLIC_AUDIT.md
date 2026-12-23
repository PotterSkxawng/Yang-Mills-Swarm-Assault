# Pre-publication audit of the 2026-12-23 candidate reports

**Scope.** A read-only static audit of the latest candidate package for each of 118 active slots in the 2026-12-23 wave (164 queued packages at scan start; the queue kept growing during the scan). The audit checks the public hygiene gate, metadata insertion, relative Markdown links, evidence-label vocabulary, external-credit mentions, and a conservative overclaim keyword list. It makes no mathematical claim about any report.

## Headline

`NUMERICAL`: **90 of 118** latest candidates fail at least one hard public check before manual review: 72 fail the post-sanitize file gate, 48 fail through unsanitized metadata fields, and 1 fails the offline link checker (categories overlap). Only 28 pass all three checks. Every failure is mechanical and repairable.

## Findings

1. **Bare repository phrase survives sanitization (50 findings, 41 candidates).** The public gate forbids the bare phrase naming the showcase repository, but the sanitizer only removes the slash-suffixed form. Thus 41 otherwise clean Markdown reports would still fail; for 27 of them this is the only failure. Add a replacement for the bare phrase before running the gate.

2. **Manifest metadata bypasses the sanitizer (48 candidates).** Report titles, index summaries, and recent-result notes are inserted into the public index and results pages without sanitization. Fatal hits: 29 recent-result notes with internal slot labels, 16 titles with slot labels, 12 summaries with slot labels, 1 title with an em dash, and 1 recent-result note with internal tier wording. Sanitize these three fields (single-line) or validate them at submission time. By contrast, slot-like destination filenames are not rejected by the public gate and are not a defect.

3. **Helper attachments are copied unsanitized (72 candidates affected overall; 31 only through helpers).** Sanitization covers Markdown and Lean files only. Raw Python helpers contribute 315 findings across 45 candidates (291 internal slot labels, 15 internal directory paths, 2 absolute home paths, 2 personal-name hits, 2 mentions of an internal service name, 2 em dashes, 1 trailing-whitespace line). Log files contribute 91 findings across 10 candidates, and the `.log` extension is itself forbidden; one candidate also ships a disallowed `logs/` directory. Text attachments add 5 slot-label findings in 2 candidates. Pre-validate helper files, strip internal labels and paths, drop `.log` files and `logs/` directories, or publish the report without unsanitized helpers.

4. **One Markdown math trap in the link checker.** In one report, display math contains a bracketed superscript immediately followed by parentheses, which the offline link parser reads as a relative link to a nonexistent file. Insert a space between the bracket and parenthesis or place the display math in a code fence. Across all candidates this was the only broken relative link or anchor.

5. **Labels and credits look healthy on static checks.** All 118 candidates use the evidence-label vocabulary (`OPEN` 118, `PROVED` 117, `PROVED-CONDITIONAL` 116, `NUMERICAL` 116, `COUNTEREXAMPLE` 115, `PROOF SKETCH WITH GAPS` 103). A conservative overclaim keyword scan found 0 hits. Mention rates for tracked external sources are Shoal 104, the October 2026 public package 99, Alpoge-Sussman 98, rStation 95, the Goldstein-Guevara package 80, and Smith 42; six self-contained candidates mention none of the six. Keyword coverage is not a substitute for manual credit and license review.

## Pre-sanitization load and recommendation

The raw candidates contain 5,921 internal slot labels across all 118 packages, 163 absolute home-directory references in 96 packages, 861 internal-directory references in 111 packages, and 617 em dashes in 114 packages. Sanitization is doing substantial necessary work, but three gaps remain: metadata, non-Markdown attachments, and the bare repository phrase. Closing those three gaps plus the single math-link trap would clear the hard public gate for the whole audited snapshot without weakening the existing label, link, or credit policy.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
