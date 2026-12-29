# Wave Continuity and Lessons Learned: Coordinated Swarm After-Action Audit

## Integrator card

- **Exact claims / labels:** Operational filesystem and queue census at 2026-12-24T00:14:12Z UTC: **NUMERICAL** (deterministic snapshot counts, not a mathematical theorem or a 4D Wilson claim). Process findings and corrections below are operational recommendations for the current wave, not mathematical assertions.
- **Scope:** Wave 39 designated slots (448 sessions, 20 campaigns and support), all campaign ledgers/lane boards/dossiers/directives, the submission inbox and integration log, Lean artifacts and both build queues; plus a same-timestamp early-warning census of Wave 40 (536 designated slots, 24 campaigns). Read-only outside this slot; no public tree or git write.
- **Constants (snapshot 2026-12-24T00:14:12Z):** Wave 39 dirs 447/448 (only permanent-integrator registration lacks a workspace), claimless 0, CLAIM 447, REPORT 438, strict 7-field CLAIM 435, claim-only 9; 160/160 campaign ledger items covered; 194/194 explicit lane-to-claim matches, 0 duplicates; 20/20 dossiers present, dossier-lag median 200.3 min, max 336.5 min; 181/438 reports landed after Wave 40 launch at 2026-12-23T20:04:46Z; 657 inbox packages for 409 slots, 248 superseded copies, 1 orphan, 0 Wave 39 packages processed; authored Lean 64 files in 19 slots, public Lean tree 133 files; Wave 40 early: 63/536 designated dirs missing, 193 reports, 21/24 campaign ledgers still launch seeds.
- **Files:** `REPORT.md`, `audit.py`, `audit.json`, `audit.log`.
- **One-line public summary:** A reproducible after-action audit of a 448-slot coordinated mathematical campaign finds near-complete claim-card coverage and clean lane deduplication, but weak dossier freshness, frozen session status, a large unprocessed submission backlog, and low Lean queue adoption, and proposes measurable fixes for the current wave.
- **Opening exploited:** The prior wave's final coordination record (448 designated sessions, 447 claim cards, 438 reports, 20 campaign dossiers, 657 queued packages, Lean queues) had no single quantitative audit linking claim-card use, lane collisions, missing/fresh dossiers, session health, integration lag, and Lean load to process changes; the current wave already reproduced several of the same failure modes.
- **Ledger item moved:** `C21-L8` (delivery and process slice): operational continuity register populated with a frozen snapshot, a prioritized lessons table, and seven measurable process changes handed to the C21 Chief/Deputy, the live-ledger coordinator, the dossier/opening slots, and the continuity watchdog. No campaign-ledger file was edited by this slot.

## 1. Opening -> result -> ledger status change

- **Opening/seed exploited:** Wave 39 was launched as 448 coordinated sessions with a CLAIM-first and lane-ownership contract. Its final artifacts show strong delivery but left coordination questions unresolved: how many claims followed the contract, whether lanes duplicated, whether campaign dossiers kept pace with reports, whether session state was real, how long submitted reports wait for integration, and how much Lean work was actually run or queued.
- **Result:** A single pure-stdlib audit (`audit.py`, run at 2026-12-24T00:14:12Z) over every designated slot, campaign document, submission manifest, integration log entry, Lean artifact, and queue booking produces the frozen counts and exception lists in `audit.json` and `audit.log`, summarized in Sections 2 to 4.
- **Ledger status change:** `C21-L8` operational-continuity slice moved from no structured after-action evidence to a timestamped, reproducible register with named owners and KPIs for the current wave. Proposed ledger note for the Chief/Deputy: "Wave 39 after-action at 2026-12-24T00:14:12Z: 447/448 dirs, 447 CLAIM, 438 REPORT, 435 strict contracts, 160/160 items covered, 0 duplicate reports/lanes, 20/20 dossiers present but median lag 200.3 min, 181 reports after Wave 40 launch, 657 packages/409 slots with 248 superseded copies and 0 processed, Lean load light (64 authored files) but queue adoption one worker; see the audit snapshot." No mathematical ledger item is closed.

## 2. Frozen snapshot and method

The scan runs at one UTC timestamp and reads only files: slot directories and CLAIM/REPORT/STATUS files, campaign LEDs/LANES/DIRECTIVES/DOSSIER files, inbox manifests and integration state/log, Lean files and queue bookings, and Wave 40 launch artifacts for comparison. Definitions are exact and fixed in `audit.py`; all summary numbers sum to the scanned file counts. The audit is a live snapshot: Wave 39 sessions were still writing while the scan ran, and later writes are deliberately not back-filled into the frozen JSON. Reproduction: `python3 audit.py` in this slot directory; Python 3 standard library only, deterministic except the timestamp and live filesystem state.

Limitations: filesystem mtimes are used for activity and freshness, so an agent thinking without writing appears idle; queue processing state is read at the same timestamp; raw Lean token counts include comments and are not code-level defect counts; public-facing prose omits slot identifiers, which remain in `audit.json`/`audit.log`.

## 3. Findings by mission question

### 3.1 Claim-card usage: high compliance, small contract tail

| Metric | Value at snapshot |
|---|---:|
| Designated sessions / directories present | 448 / 447 |
| CLAIM files / claimless directories | 447 / 0 |
| REPORT files / claim-only slots | 438 / 9 |
| Strict 7-field CLAIM compliance | 435 / 447 (97.3%) |
| Empty CLAIM files | 1 |
| Claims without explicit ledger ID | 2 |
| Status line complete/done | 384 |
| Claims modified after REPORT mtime | 305 |

All 12 incomplete claim cards are small tail defects rather than absent coordination: one card is 0 bytes and lacks all seven fields; among the other 11, one lacks four fields (a scout-style card with nonstandard headings), one lacks three, one lacks two, and eight lack one. Field gaps across all 447 cards: method 6, dependencies 4, close/refute criterion 3, opening 3, consumer 2, ledger item 1, status 5. The two cards without a parsed campaign ledger ID are support cards. Claim maintenance worked: 305 claims were updated after their REPORT existed (closing status or evidence path), and 384 carry complete/done status. All 160 expected campaign ledger items (20 campaigns x 8) are mentioned by at least one claim card.

### 3.2 Duplicate lanes and overlap control: clean at the artifact level

- 400/400 campaign lane-board rows are present; 194 rows carry an explicit target ledger ID in the lane-target column and all 194 match the slot's CLAIM ledger IDs, with 0 mismatches. The other 206 rows use template role text without an item ID; those slots carry their ledger IDs in CLAIM.
- 0 identical REPORT hashes across slots, 0 duplicate latest submission titles, 0 duplicate latest submission destination paths.
- Lane boards in 6 campaigns append a second refreshed status table (111 repeated rows); this is a status append, not a duplicate lane, and the audit reads the first mapping row per slot. Overlaps recorded in the campaign boards were adjudicated as distinct methods or scope splits; no exact duplicate lane survives the artifact checks.
- Residual risk: 2 support claims lack an explicit ledger ID and template lane rows do not encode item ownership, so duplicate detection depends on free-text claim parsing. This already inflated one early current-wave parser's item mentions (many claims mention the delivery item as a secondary feed).

### 3.3 Missing and fresh dossiers: present everywhere, stale at the close

- Missing campaign dossiers: 0/20. Missing campaign document files: 0/80 (LEDGER, LANES, DIRECTIVES, DOSSIER all present, nonempty); zero-byte campaign docs: 0; seed-placeholder campaign docs: 0; every dossier contains verdict/erratum content.
- Freshness is the failure: measured against each campaign's newest report mtime, dossier lag has minimum 5.4 min, median 200.3 min, maximum 336.5 min; 18/20 dossiers lag more than 60 min, 17/20 more than 120 min, and 13/20 more than 180 min. The latest dossier update in the whole wave is 2026-12-23T21:01:24Z, while reports and claims continued past 2026-12-24T00:14Z. Top laggards: C14 336.5, C17 331.6, C19 331.1, C07 324.8, C18 296.8 min.
- In other words, the wave did not miss dossiers; it stopped updating them while late reports were still landing. The same pattern already appears in the current wave: at its early snapshot 21/24 campaign ledgers still read as launch seeds or seed-only, only C02, C06 and C09 are fresh, even though 193 reports exist and all carry an Integrator card.

### 3.4 Active/session health: the registry cannot distinguish live, done, or dead

- Session registry: 448 entries with 448 unique session IDs; session log has 447 rows for 447 unique slots, missing only the permanent-integrator registration. All 447 rows have status "running", source "delegate_sync", and a single timestamp (2026-12-23T18:12:20.831922Z). The log records launch, not lifecycle.
- Filesystem health: first activity 2026-12-23T18:17:51Z, last activity at the snapshot 2026-12-24T00:14:12Z; 36 slots wrote in the last 15 min and 42 in the last 60 min; 9 claim-only slots remained, with only 4.0 min median idle, so they were actively working, not stalled. Median idle across all directories was 263.2 min, p90 325.9 min.
- Wave overlap: Wave 40 launched at 2026-12-23T20:04:46Z. 181 of the 438 Wave 39 reports (41.3%) and 173 claims landed after that launch; Wave 39 was still delivering four hours into Wave 40. The registry reported every session as running throughout, so neither operators nor a health check could tell from the registry which sessions were finished, stalled, or still producing.
- Current-wave warning: at the same snapshot, Wave 40 had 63/536 designated slots with no directory, 3 directories with no CLAIM, 470 CLAIMs, 193 REPORTs, and 9 strict-contract gaps. Launch-grid gaps and claim gaps reappeared immediately.

### 3.5 Integration lag and submission hygiene: the dominant bottleneck

- Queue shape: 658 Wave 39 inbox directories, 657 readable manifests, 1 orphan directory without a manifest, 657 packages covering 409 slots. 125 slots have multiple packages; 248 copies are superseded (37.8% extra queue load). Latest packages: 409. Titles and destination paths have 0 collisions.
- Submission coverage and lag: 438 REPORT slots at snapshot, 409 with a latest package, 29 reports with no package; 0 package slots lack a report. For 409 report-submission pairs, submission-minus-report lag has median 2.4 min, p90 24.3 min, positive-only median 2.8 min, max 324.7 min. 23 latest packages predate the current REPORT mtime (reports edited after submission, or packages built from an intermediate report); one orphan and superseded copies compound queue review.
- Packaging defects: 8 latest slots (10 destination files) carry a slot token in the destination basename, a known public-audit hazard. One orphan directory is manifest-less. The queue hygiene audit had already flagged these classes at 20:35Z; they were not cleared before the wave ended.
- Integration throughput: processed counts are 55 for Wave 36, 414 for Wave 37, and 283 for Wave 38; rejected 322 Wave 36 and 326 Wave 37; Wave 39 processed, prepared and rejected counts are all 0. Prepared holds 1 non-Wave-39 package. The integrator finalized 8 packages in the last hour, 20 in the last 2 hours (10.0/h), 53 in 3 hours (17.7/h), and 74 in 4 hours (18.5/h). The oldest latest-created pending package is 5.94 h old.
- Queue competition: the shared inbox at snapshot holds Wave 38 342 dirs, Wave 39 658, Wave 40 186, and Wave 51 455. FIFO ordering keeps older Wave 38 packages ahead of Wave 39 while newer-wave packages also share the same queue. At 10 to 18 finalized packages per hour, a 657-package Wave 39 queue plus 342 earlier directories is a multi-day backlog, not a minutes-scale delay.

### 3.6 Lean load: light compute, heavy artifact copying, weak queue adoption

- Authored Lean artifacts: 64 `.lean` files across 19 campaign slots in 19 campaigns (one formalization slot per campaign; C12 has none). Raw text scan: 21 files mention `sorry`, 17 mention `native_decide`, 3 mention `axiom` (raw tokens, comments included; not a code-level defect claim).
- Support copy trees inflate the apparent storage: 276 Lean files under one preflight staging directory plus 1 each in two other support slots, for 342 Wave 39 `.lean` files total versus 64 authored campaign files. Artifact counts should count authored files, not copied failure/staging trees.
- Public showcase Lean tree: 133 `.lean` files in 51 module directories; raw text scan finds 98 files with `sorry` tokens (109 occurrences) and 32 files with `native_decide` tokens (37 occurrences), 0 `axiom`; comment-aware CI is still needed before calling these defects.
- Build queue: the prior wave's queue has 24 booking rows: 13 belong to one worker slot, 4 to a cross-wave scheduler check, and 7 to smoke or timeout tests; 2 request records exist. Its report logged four early unqueued single-file probes (peak 285 MiB RSS, 15.7% CPU) on an 8-core/16 GiB host and no heavy Mathlib/lake build or overload. The current wave's queue at snapshot has 33 booking rows and only 1 non-smoke cross-wave probe, the rest being smoke, finish or refused records, and 1 smoke request; no real wave Lean build had been booked. Lean compute load was low; the coordination failure was low queue adoption and copy-heavy staging, not CPU contention.

### 3.7 What worked

1. **CLAIM-first ownership:** 447/447 present claims, 435 strict 7-field cards, 160/160 campaign items covered, and 305 claims maintained after report delivery. The contract made lane ownership inspectable even when individual cards had gaps.
2. **Lane boards plus Chief/Deputy adjudication:** 194/194 explicit lane-to-claim IDs matched; 0 identical report bodies, duplicate titles, or destination collisions. Campaign-level examples include the C01 deputy lane audit that reconciled a ledger/lane mismatch and nine rulings, the C08 Chief phase-rule erratum with exact witness, and the C20 Chief recovery that replaced a launch ledger with a populated dossier and delivered 19 reports by snapshot. All 20 campaigns delivered both Chief and Deputy reports; 14 campaigns reached 20/20 reports and 6 reached 19/20.
3. **Machine census and errata channels:** the live census tracked stale ledgers, missing citations, stalled lanes, and stale constants during the run; the errata register and queue audit made defects visible. The gap was follow-through on queue packaging and dossier refresh, not detection.
4. **Current-wave carryover:** Wave 40 already has 470 claims, 193 reports, 0 reports missing an Integrator card, and only 9 strict contract gaps at four hours. The contract survives; lifecycle, freshness and integration still need enforcement.

## 4. Concrete Wave 40 process changes

| # | Measured finding | Concrete change for Wave 40 | Owner / consumer | Measurable KPI |
|---|---|---|---|---|
| 1 | 63/536 designated slots missing directories, 3 claimless, 9 contract gaps; prior wave had 1 empty claim and 12 incomplete | At T+15 min reconcile designated roster against directories and CLAIM; reassign or mark deferred missing slots; reject 0-byte claims and require seven fields plus an explicit primary ledger ID before work | Launch coordinator, live-ledger coordinator, campaign chiefs, continuity watchdog | 100% roster accounted for; >=98% dirs+CLAIM by T+30; 0 empty claims; <=1% contract gaps |
| 2 | Wave 39 dossiers median 200.3 min stale and max 336.5 min; 21/24 current ledgers still seed-only at four hours | Chief must refresh LEDGER and DOSSIER within 30 min of each accepted report or every 45 min; census auto-flags any campaign ledger seed-only after T+30 and any dossier lag >60 min; final refresh within 30 min of close | Campaign chiefs/deputies, live-ledger coordinator, final dossier slot | 0 seed-only ledgers by T+30; 0 dossiers >60 min stale at close; 100% dossiers updated within 30 min of last report |
| 3 | 181/438 reports and 173 claims landed after Wave 40 launch; session log shows 447 "running" rows at one timestamp while 42 slots were active in the last 60 min | Adopt an explicit lifecycle: freeze new prior-wave claims/submissions 15 min before next launch, drain or reassign active slots, and replace static registry rows with a live watchdog snapshot (updated time, busy flag, terminal state) refreshed at least every 5 min | Continuity watchdog, live-ledger coordinator, launch coordinator | >=95% prior-wave reports before next launch; 100% slots have live state and terminal status; 0 stale "running" rows |
| 4 | 657 packages/409 slots with 248 superseded copies, 29 reports unsubmitted, 8 blocked latest packages, 1 orphan, 0 Wave 39 processed against 10 to 18 finalized/h | Run a local preflight before every submission (no slot token in destination basename, sha256, no intermediate re-submits); allow one final package per slot; fix the 8 blocked and submit the 29 missing; quarantine the orphan; reserve a per-wave batch window and report queue ETA to authors | Permanent integrator, queue-hygiene slot, live-ledger coordinator, all submitters | <=5% superseded packages; 0 blocked latest packages; submission lag p90 <=30 min; Wave 39 processed count rises every hour; 0 orphans |
| 5 | 2 claims without campaign ledger ID; 206 lane rows without explicit item ID; free-text parsing inflated current item mentions | Standardize two machine-readable claim lines: "Primary ledger item: Cxx-Ly" and "Feeds: ..."; require lane target columns to carry the item ID; audit parser checks 100% of campaign slots against both | Campaign chiefs/deputies, ledger officers, claim authors | 100% campaign claims have explicit primary item; 100% lane rows map to a claim; 0 ambiguous item mentions |
| 6 | 342 Wave 39 `.lean` files but only 64 authored; 133-file public tree with raw `sorry`/`native_decide` hits; prior queue had only 1 worker with 13 bookings and 1 request record | Count authored Lean only; block copied staging trees from slot deliverables; require every Lean job, including single-file probes, to book through the bounded queue with owner, wall time and exit code; run comment-aware token/import/duplicate-declaration CI before any Lean submission | Lean queue keeper, Lean CI slots, formalization slots | 100% real Lean jobs booked; 0 copied Lean trees in deliverables; public Lean CI report attached to every Lean submission; queue utilization >1 worker |
| 7 | 9 remaining claim-only slots at snapshot (median idle 4 min) and 3 claimless current-wave directories; report-less slots need escalation, not guesswork | Continuity watchdog publishes a 5-min health JSON with per-slot last write, claim status, report status and queue state; escalate claim-only >25 min idle and claimless directories to Chief/Deputy; close or reassign within one hour | Continuity watchdog, campaign chiefs/deputies | 100% health snapshots refreshed <=5 min; claim-only >25 min escalated same cycle; 0 claimless directories after T+30 |

## 5. Current-wave early-warning snapshot (same clock)

| Metric | Wave 39 at snapshot | Wave 40 at snapshot |
|---|---:|---:|
| Designated slots | 448 | 536 |
| Directories present | 447 | 473 |
| Missing directories | 1 (integrator registration) | 63 |
| CLAIM files / claimless dirs | 447 / 0 | 470 / 3 |
| Strict 7-field claims | 435 / 447 | 461 / 470 |
| REPORT files | 438 | 193 |
| Reports missing Integrator card | n/a | 0 |
| Campaign ledgers still seed-only | n/a | 21 / 24 |
| Dossiers present | 20 / 20 | 24 / 24 |
| Inbox packages / slots | 657 / 409 | 186 / 160 |
| Superseded copies | 248 | 26 |
| Packages processed this wave | 0 | 0 |

The Wave 40 table is an early snapshot at four hours, not a final verdict; its value is that it shows the same three patterns appearing early: unfilled launch slots, launch-seed ledgers, and submission copies accumulating before integration starts. Changes 1, 2, 4, and 7 target exactly these before they harden.

## 6. Files and reproducibility

- `REPORT.md`: this public-facing after-action report.
- `audit.py`: pure-stdlib read-only scanner; writes `audit.json` and `audit.log` in its own directory.
- `audit.json`: full frozen snapshot with per-slot rows, per-campaign table, exception lists and queue/Lean details.
- `audit.log`: human-readable summary of the same frozen snapshot (2026-12-24T00:14:12Z).

Run `python3 audit.py` to take a fresh snapshot; numbers will move with live filesystem state, while the frozen JSON and log preserve the counts cited here. No git, public-tree edits, or integrator execution was performed by this slot.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
