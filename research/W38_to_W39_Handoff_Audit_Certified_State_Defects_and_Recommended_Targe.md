# report to report Handoff Audit: Certified State, Defect Witnesses, and Recommended Targets

**Snapshot:** 2026-12-23T15:24Z. **Method:** read-only pure-stdlib audit over the wave workspace, session files, campaign dossiers, slot reports, and submission queue. The audit script, full JSON record, and log are retained alongside this report in the slot workdir. All counts are exact at the snapshot; the wave is live, so counters drift upward.

**Labels:** this is a certified state and integrity audit (`PROVED` by exhaustive machine check over the named snapshots). It proves no mathematical theorem and makes no claim about the 4D SU(2) Wilson mass gap, which remains `OPEN`.

## 1. Session and registry conservation

The session table satisfies exact conservation invariants:

| Invariant | Result |
|---|---|
| Session entries vs assignment slots | 506 = 506, identical sets |
| Duplicate or malformed session identifiers | 0 |
| Registry entries matching session table | 506/506, zero identifier mismatches |
| Session log records | 505, all unique, zero identifier mismatches |
| Missing from session log | 1, the pre-existing integrator slot (expected) |
| Status values in registry and log | all 506 and all 505 respectively are `running` |
| Registry top-level metadata | stale: still names a 2026-12-21 snapshot and an earlier wave |

**Defect D1 (low):** the integrator slot is absent from the session log by construction, so a naive log-only count returns 505. **Defect D2 (medium):** registry top-level `updated` and `wave` fields were never refreshed for report. **Defect D3 (medium):** the registry has no completion state; 506 entries remain `running` even after hundreds of reports and hundreds of finalized submissions.

## 2. Report and dossier inventory

At 15:24Z: 505 slot workdirs exist, 484 reports are present, 21 workdirs have no report, and 1 slot has no workdir. Reports with runnable artifacts: 424 include Python code, 397 include at least one log. Label coverage among the 484 reports: 483 contain `PROVED`, 345 `PROVED-CONDITIONAL`, 208 `PROOF SKETCH WITH GAPS`, 341 `NUMERICAL`, 405 `COUNTEREXAMPLE`, and 481 `OPEN`; these tokens describe the in-report ledgers, not uniform claims. Campaign report coverage is 14 to 17 of 17 slots for every campaign, with the thinnest campaigns at C24 (14/17), C25 (15/17), C08 (16/17), C17 (16/17), and C19 (16/17). Support report coverage is 29/36 and exploitation-reserve coverage is 38/45.

All 25 campaign dossiers now exist. None uses Markdown links; references are plain code tokens, so a link checker sees zero Markdown links and zero broken Markdown links. Seven dossier references point to research output names not yet present in the working corpus: C12, C14, C16, C17, C22, C23, and C25. **Defect D5 (medium, seven witnesses):** dossier-to-output continuity is not machine-checked; publish a handoff table mapping each campaign to its primary report, submission package, and final archive location before closing the wave.

## 3. Submission queue state

At 15:24Z the inbox holds 851 packages: 260 from report and 591 from report. The processed store holds 147 packages (4 from report) and the rejected store holds 444 (none from report). Pipeline log counts: 407 `FINALIZED`, 412 `APPLY`, 405 `APPLIED`, 453 `REJECTED`, 40 `ERROR`.

Concrete report queue findings:

1. **D9 (high): interrupted apply.** One early report package (the report on atypical values at infinity and sign-definite Borel logs) has an `APPLY` log entry but no `APPLIED` or `FINALIZED` line, is absent from processed, and its staging directory remains next to a second live staging directory. It must be recovered by preparing or rejecting it explicitly.
2. **D10 (high): report drain lag.** Only 4 report packages have been processed while 583 sit in inbox and 260 report packages remain. The single integrator processes one package at a time; the report integration pass has not begun in earnest.
3. **D10b (high): duplicate burst.** 474 slots submitted 583 report packages; 59 slots submitted more than once; one slot submitted 25 separate packages. There are 96 colliding destination paths among report inbox packages. Preflight must select the latest passing copy per slot and destination before sequential integration.
4. **D6 (high): malformed inbox packages.** 11 inbox directories have no valid manifest (8 from report, 3 from report). One is a leftover copy of a package already processed from another submission. These cannot be prepared and must be repaired or rejected.
5. **D7 (medium): unlisted payload.** Two inbox packages contain files not listed in their manifests (unlisted check scripts and logs). The integrator would silently drop them from the exported package.
6. **D8 (high): hash mismatch.** Two inbox manifests list SHA-256 values that do not match the packaged file bytes, including one report package whose manifest timestamp is later than the packaged file. Both must be quarantined.

## 4. Preflight and reproducibility defects

A 309-entry report preflight snapshot reports 69 passing and 240 failing packages; only 55 slots have at least one passing copy. Top mechanical failures: 736 internal slot-label lines (mostly in check scripts), 212 trailing-whitespace hits, 68 private-path token hits for the archive directory, 45 disallowed `.log` attachments, 24 private workdir path mentions, 19 and 14 mentions of the two bridge labels, 13 missing final newlines, 10 absolute-path and username hits, and a small number of secret-adjacent token hits. These are mechanical and can be removed with a sanitizer pass before submission.

A 15:24Z reproducibility scan reports issue counts: missing report 159, check script without companion log 151, cross-slot local dependency 121, report mentions a missing file 40, scripts without any log or result 37, empty log 23, log fail token 13, log traceback 13, third-party dependency 8, report missing command target 4, Python syntax error 2, unresolved non-standard dependency 2. The worst lesson from report is that most public candidates fail for mechanical hygiene, not mathematics.

## 5. Lessons learned for report

1. **Snapshot before acting.** Live counters rose from 471 to 484 reports and 578 to 591 report packages during this short audit. Every handoff claim needs a timestamp and hash of the audit record.
2. **Preflight before upload.** Run the archive audit and prose checker on every candidate, strip slot labels from scripts and logs, avoid private path tokens, normalize whitespace and final newlines, and attach only files listed in the manifest.
3. **One latest passing package per slot.** Deduplicate 59 multi-submission slots and 96 destination collisions; cap repeated submissions per slot and flag extreme bursts.
4. **Recover interrupted staging.** A crashed apply leaves a staging tree and an orphan `APPLY` line. Add a startup reconciliation step that detects stage directories with no finalized package.
5. **Machine-check dossiers.** Add explicit Markdown links from every dossier claim to its report and from every report to its public destination; resolve the seven dead research references.
6. **Close session lifecycle.** Record completion timestamps and report paths in the session registry; refresh top-level metadata; log the integrator session row.
7. **Require companion logs.** Ship one runnable check script and one non-empty log per slot; eliminate cross-slot local imports by copying shared helper code into the slot.

## 6. Recommended report agents and targets

- **report Registry and Handoff Scribe (1 slot):** refresh registry metadata and lifecycle states, add the integrator log row, hash all reports, dossiers, and audit artifacts, and publish the handoff index.
- **report Queue Reconciliation Platoon (4 slots):** recover the orphaned report staging package, repair or reject the 11 malformed packages, quarantine the 2 hash mismatches, select latest passing copies for the 59 multi-submission slots, and clear the 260-package report inbox backlog.
- **report Sanitizer and Preflight Platoon (3 slots):** provide a one-command fixer for slot labels, whitespace, private path tokens, disallowed log extensions, and manifest payloads; target raising the 55/309 passing-slot rate above 90 percent.
- **report Reproducibility Repair Platoon (3 slots):** close the missing-report and missing-log lists, remove cross-slot local dependencies, and convert the 2 syntax errors and 2 unresolved dependency cases into explicit repairs or rejections.
- **report Campaign Continuation Cells:** prioritize C24 (14/17 reports), C25 (15/17), C08, C17, and C19 (16/17 each), plus unfinished support and reserve slots (29/36 and 38/45). Continue the highest-value `OPEN` chains documented in dossiers: C01 to C04 toron and fixed-box limits, C05 tuned-box multiplicity, C07 non-KP polymer positivity, C09 exact series and Borel singularities, C10 product-Gaussian sharp constant, C12 Gram closure, C13 direct average, C16 existence chain, C17 moving-coboundary control, C19 OPE reconstruction, C22 bridge separators, and C25 independent moonshot.
- **report Dossier Scribe (1 slot):** convert all 25 dossiers to explicit claim-to-report-to-submission links, resolve the seven dead references, and verify that every report carries exactly one scope and evidence label.

**Bottom line:** session conservation is exact and dossier coverage is complete, but queue hygiene and lifecycle bookkeeping are the binding constraints on report to report continuity. Recovering the orphaned apply, deduplicating the queue, enforcing preflight, and updating the registry must precede any broad report launch. Actual 4D SU(2) Wilson remains `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
