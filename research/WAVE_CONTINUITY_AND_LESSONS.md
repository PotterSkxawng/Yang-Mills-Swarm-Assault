# Wave Continuity and Lessons Learned: Coordination Effectiveness Across Three Campaign Waves

**Snapshot:** 2026-12-24T05:13:21Z (UTC). **Scope:** repo-local read-only audit of coordination artifacts for three consecutive waves (report, report, report). No mathematical theorem is claimed; every actual 4D SU(2) Wilson target remains unresolved.

## Summary

The claim-card and session-registry machinery is working: every spawned worker directory in all three waves has a claim card, every campaign claim names a specific ledger item, session-registry conservation is 100%, held reserve roles were never spawned, and all campaign ledgers, lane boards, directives, and dossiers exist. Template field completeness improved from 98.0% in report to 99.3% in report and 100.0% in report.

Three coordination failures dominate the evidence. First, integration is starved: 2,209 packages sit in the submission inbox, all 967 processed packages belong to three older waves, and none of the 707 report, 664 report, or 711 report packages had been processed at snapshot; median pending age was 8.70 h for report and the created-to-processed lag rose from 0.36 h (report) to 10.89 h (report). Second, duplicate submissions inflate the queue: 630 extra packages (30.3% of the three focus-wave inbox) come from 331 multi-submit slots. Third, role missions are recycled with stale paths: 400 campaign missions are identical across report, report, and report, and 54 missions in each of report and report point to another wave's paths. Dossiers also lag their latest reports (19/20, 24/24, and 22/24 stale at snapshot, median 3.67 h, 3.17 h, and 2.49 h) and one dossier is still the launch placeholder.

Eight concrete, testable process changes are listed below: mission-template path lint, immutable claim headers with append-only logs, seed continuity and dossier freshness gates, one-package-per-slot with wave-fair queue draining, live heartbeat and stall escalation, one primary ledger item per lane with a congestion cap, a durable Lean build ledger, and automatic running of this lessons audit at every wave close.

## Method

- Standard-library audit script scanning only repository-relative manifests, role files, campaign ledgers and dossiers, agent claim and report files, the integration queue and integrator log, and the Lean file inventory. No network, no version-control operations, no edits outside the audit working directory.
- One deterministic snapshot with a canonical SHA-256 digest over the sorted payload; 39 self-consistency checks all pass, and a mutation test confirms that changing one claim count changes the digest. Machine-readable details are in `LESSONS_AUDIT.json`; generated tables are in `LESSONS_AUDIT.md`; the check log is `checks.log`; the narrative is `LESSONS_LEARNED.md`.
- The mission was originally worded for a report audit with report process changes. The dedicated lessons slots in report and report produced no output, so this audit uses report as the baseline and repeats identical measurements on report and report to test whether fixes held.

## Scorecard

| Metric | report | report | report |
|---|---:|---:|---:|
| Manifest entries (campaign + support + reserve) | 518 (400+48+70) | 596 (480+56+60) | 596 (480+56+60) |
| Active slots / registered sessions / conservation | 448 / 448 / 100% | 536 / 536 / 100% | 536 / 536 / 100% |
| Spawned dirs / claim cards / reports / status files | 447 / 447 / 445 / 10 | 535 / 535 / 527 / 11 | 535 / 535 / 498 / 27 |
| Claim coverage of spawned directories | 100% | 100% | 100% |
| Claims with all six template fields | 438 (98.0%) | 531 (99.3%) | 535 (100.0%) |
| Campaign claims naming a specific ledger item | 400/400 | 480/480 | 480/480 |
| Claims explicitly declaring distinctness | 326 | 393 | 417 |
| Claims without report at snapshot | 2 | 8 | 37 |
| Claim-vs-lane rows: match / mismatch / generic lane | 230 / 1 / 169 | 252 / 0 / 228 | 258 / 1 / 221 |
| Peak lanes sharing one ledger item | 6 | 9 | 13 |
| Campaign items with 5 or more claimant slots | 110/160 | 145/192 | 144/192 |
| Duplicate normalized claim texts | 0 | 0 | 0 |
| Missions citing another wave's repository path | 0 | 54 | 54 |
| Missions identical to previous wave (same suffix) | - | 400/536 | 515/536 |
| Required campaign files present | 80/80 | 96/96 | 96/96 |
| Dossier still a launch seed placeholder | 0 | 1 | 0 |
| Dossiers older than latest campaign report | 19/20 | 24/24 | 22/24 |
| Median dossier lag behind latest report | 3.67 h | 3.17 h | 2.49 h |
| Inbox packages / submitting slots / extra packages | 707 / 439 / 268 | 664 / 526 / 138 | 711 / 487 / 224 |
| Processed packages | 0 | 0 | 0 |
| Median / maximum pending inbox age | 8.70 / 10.92 h | 4.68 / 8.79 h | 6.11 / 7.43 h |
| Lean files written during the wave (mtime) | 0 | 0 | 1 |

## What worked

1. **Claim-card adoption is universal.** Every spawned non-reserve directory has a claim card (447/447, 535/535, 535/535), zero reports exist without a claim, and every campaign claim names a specific ledger item. Only support claims use generic ledger wording (47/47, 55/55, 55/55).
2. **Template completeness improved every wave.** All six required fields (ledger item, opening, method, dependencies, consumer, close/refute) reached 98.0% in report, 99.3% in report, and 100.0% in report. Missing report cells were method (6), dependencies (3), opening (2), consumer (1), close (1); report missed method (3), opening (1), close (1); report missed none.
3. **Lane drift stayed small.** Claim-vs-lane comparison shows two mismatches in 1,360 matched campaign rows and zero duplicate normalized claim texts. Explicit distinctness declarations rose from 326 to 417 while claim volume grew 20%. A dedicated report lane-board audit (67/0 checks, 9 findings) resolved overlaps before they became duplicate proof lanes.
4. **Registry and reserve discipline are exact.** Manifest active sets equal registered session keys in all waves (missing 0, unknown 0, reserve present 0); all session IDs are unique and well formed; held reserve was never spawned (0/70, 0/60, 0/60); the only active slot without a directory each wave is the permanent cross-wave integrator, which runs outside the worker grid.
5. **Campaign structure and report throughput are strong.** Every campaign has non-empty ledger, lane board, directives, and dossier (80/80, 96/96, 96/96). Report-to-claim completion at snapshot is 99.6% (report), 98.5% (report), and 93.1% (report, still rising).
6. **Lean load stayed low.** 90 of 91 Lean files predate report; report and report wrote zero; report wrote one (`lean/YM/report/C12Core.lean`); no build artifacts were preserved; the Lean queue policy file and report queue-keeper report both exist.

## What failed or remains fragile

1. **Recycled role missions carry stale paths.** 400 campaign missions are byte-identical to report at the same slot suffix in both report and report; 515/536 report active missions are identical to report. 54 missions in report and 54 in report direct workers to another wave's paths: for example, campaign-chief missions still name a report campaign ledger path and deputy missions still name a report claim-file glob, even though the slot contract section of the same role file names the current-wave paths. Only 353, 421, and 421 unique normalized missions exist across the three waves.
2. **Seed amnesia and dossier freshness.** report C24 still contains the launch placeholder "Seeded only" and "seeded at launch" in its dossier. 19/20 report, 24/24 report, and 22/24 report dossiers are older than their latest campaign report (median 3.67 h, 3.17 h, 2.49 h behind; maxima 6.16 h, 9.23 h, 6.02 h). report lane boards themselves flag reset amnesia and overlap with landed report results: C18 notes that the report ledger reset to one launch row and its dossier says "Seeded only", while C20 lists five report lanes overlapping landed report results.
3. **Integration lag is the largest coordination failure.** At snapshot the inbox holds 2,209 packages: 127 report, 707 report, 664 report, and 711 report. All 967 processed packages belong to report-report (55/414/498); report, report, and report have zero processed. The oldest report package dates to 2026-12-23T18:18:01Z and waited 10.92 h (median 8.70 h). Historical created-to-processed lag rose from 0.36 h median (report, n=55) to 6.79 h (report, n=414) to 10.89 h (report, n=498, max 18.02 h); the integrator was still finalizing report at 05:13:09Z. Strict FIFO processing starves the three focus waves.
4. **Duplicate submissions inflate the queue.** Focus-wave inbox has 2,082 packages for 1,452 submitting slots; 630 extra packages (30.3%) come from 133 report, 87 report, and 111 report multi-submit slots (maximum 13, 6, and 8 packages per slot). Without dedupe or supersession rules the effective backlog is 30% larger than the number of completed deliverables.
5. **Session status is frozen at launch.** Every session-log row in all three waves has status "running" with exactly one timestamp per wave (the sync time), so it is not live health. Status files were written by only 10/448 (2.2%), 11/536 (2.1%), and 27/536 (5.0%) active slots; stalled-lane detection therefore depends on file presence (2, 8, and 37 claims without reports at snapshot).
6. **Claim-first timing cannot be audited from current claim files.** Only 5.4%, 6.0%, and 11.2% of claim files are the oldest file in their slot directory, and 72.0%, 78.1%, and 76.8% have a modification time after the report because claims are rewritten when status changes. The content template works, but evidence that a claim existed before deep work is lost.
7. **Lane crowding grew.** Peak lanes per ledger item rose 6 to 9 to 13 (report: C02-L1 has 13 lanes, C22-L1 has 7, and C02-L8, C21-L1, C21-L8 each have 6). Claim mentions concentrate 17-19 slots on single campaign items. Generic lane rows without a specific ledger ID remain 38-48% of campaign rows (169/400, 228/480, 221/480), so which ledger item a generic lane moves is not machine-checkable.
8. **Lean evidence is not durable.** No build logs or build artifacts are preserved and only one Lean file timestamp falls in any wave window, so heavy-build concurrency cannot be reconstructed. Lean/formalization roles are 46/55/55; reports mentioning Lean are 183/260/247 and reports mentioning a build command are 11/12/7, but those are statements about work, not an auditable build ledger.

## Concrete process changes

| # | Change | Owner | Trigger | Close and verification test | Baseline at snapshot |
|---|---|---|---|---|---|
| P1 | Mission-template path lint before spawn: generate every slot mission from the current wave and fail launch if a mission mentions another wave's repository path or is byte-identical to the prior wave's same-suffix mission. | Wave launch builder and Deputy | Before each mass spawn | Launch lint reports zero cross-wave paths and zero unchanged campaign missions; spot checks confirm current-wave paths. | 54/54 cross-wave paths in earlier working reports; 400 unchanged campaign missions; 515/536 report missions identical to report. |
| P2 | Immutable claim header plus append-only log: fixed header fields (slot, opened timestamp, primary ledger item, method tag); append dated status rows instead of rewriting the file; linter checks opened timestamp against report timestamps. | All workers; Deputy enforces | Claim creation, report landing, wave close | 100% of claims have six of six fields and an immutable opened timestamp; claim-first audit passes by file content, not mtime. | Six-field completeness 98.0/99.3/100%; claim mtime before report 28.0/21.9/23.2%; claim oldest file 5.4/6.0/11.2%. |
| P3 | Seed continuity and dossier freshness gate: launch seeds copy the previous wave's final verdict card and dossier as inherited rows, never blank seed templates; Chief replaces seed dossier before accepting a report; wave close blocks on seed phrases or unacknowledged stale dossiers. | Campaign Chiefs, launch builder, Deputy audit | Seed render, report acceptance, wave close | Zero seed-placeholder dossiers; zero unacknowledged stale dossiers; every dossier is newer than its latest accepted report or cites the report as folded in. | report C24 seed dossier; 19/20, 24/24, 22/24 dossiers stale; median lag 3.67/3.17/2.49 h. |
| P4 | One slot, one active submission, and wave-fair queue: at most one pending package per slot and kind with new packages superseding old ones; cap duplicate destinations; drain earlier-wave queues before opening the next wave; alert when median pending age exceeds 2 h. | Release pipeline, integrator, queue-hygiene support | Every submission; every 15 min in wave; wave close | Extra packages at or below 5% of inbox; focus waves have processed packages; median pending age below 2 h; no unprocessed package older than 24 h. | 630/2,082 extra packages (30.3%); zero report-report processed; median pending 8.70/4.68/6.11 h; max 10.92 h; report median lag 10.89 h. |
| P5 | Live heartbeat and stall escalation: derive per-slot active/reported/stalled/absent state from artifact mtimes on a fixed cadence; require a one-line status or machine-readable heartbeat; escalate any claim without report after 30 min. | Operations health, Deputy, sync tooling | Periodic heartbeat; claim age over 30 min | Heartbeat age at most 15 min; every active slot has a status or derived state; stalled count reported and acted on in every digest. | Session log has one frozen timestamp per wave; status coverage 2.2/2.1/5.0%; stalled 2/8/37. |
| P6 | One primary ledger item per lane and a congestion cap: every campaign slot names exactly one primary ledger item plus optional secondary; the lane linter counts primary claimants and requires a Chief ruling when more than four slots share a primary item. | Campaign Chiefs and Deputy | Lane-board and directive freeze; before claims accepted | Zero generic campaign lane rows; every campaign item has a named primary owner; no item has more than four primary claimants without a recorded split. | Generic rows 169/400, 228/480, 221/480; peak lanes per item 6/9/13; items with 5+ claimant slots 110/160, 145/192, 144/192. |
| P7 | Durable Lean build ledger: the queue keeper records every request as JSON lines (slot, module, start, end, result, commit, heavy or light) and preserves the build log hash; report overlap counts at wave close. | Lean queue keeper and formalization leads | Before any heavy build; wave close | Every build invocation has a matching ledger row with start and end; maximum concurrent heavy builds equals 1; wave report includes build count and overlap. | Zero build artifacts, zero build logs, one Lean file written in report, no concurrency evidence. |
| P8 | Run this lessons audit automatically at wave close: publish snapshot digest, deltas from this baseline, and unresolved lessons into the next opening; require zero failures before the next wave spawns. | Continuity and lessons support plus integrator | Wave close and next opening | Audit reaches 39/39 PASS, digest archived, deltas attached to the next-wave opening. | This audit: 39/39 PASS, digest 206127d1a0eddd7b8e9c7afe45d20a6175a6212d8ad7dd1ce9092482bea6999b, snapshot 2026-12-24T05:13:21Z. |

## Reproducibility and limitations

- The audit script is pure standard-library, deterministic across re-reads, and checks 39 invariants with 0 failures. The canonical digest excludes the snapshot timestamp and mutation-test block; incrementing one claim count changes the digest.
- The snapshot is a single point while report was still active. Between the first scan at 05:08Z and the final snapshot at 05:13Z, report reports rose from 488 to 498, inbox packages moved from 2,211 to 2,209, and processed packages rose from 958 to 967. report values are a moving snapshot, not a close-out.
- File modification time is an indicator of ordering, not tamper-proof timing. Session health is registry and artifact based with no live probing. Queue analysis counts packages and manifest creation times but does not re-verify payload hashes. Lean concurrency cannot be reconstructed from preserved logs.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
