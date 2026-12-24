# Wave 38 session ledger and submission queue: a certified state audit

Snapshot: 2026-12-23T10:50:38Z, with one queue-ordering probe at 2026-12-23T10:51:38Z.
Method: read-only, pure standard-library audit of the wave's identity map, append log, central worker index, worker report tree, and public submission queue. The audit script is deterministic and re-runnable; its JSON snapshot is the source of every count below.

## Abstract

The identity layer for all 506 launched wave-38 sessions is intact: 506 distinct identifiers cover all 506 planned roles, all 506 role assignments exist, and the central index agrees with the identity map on every identifier. The health telemetry built on top of that identity layer is not intact. The append log is write-once: 505 rows, all with status `running`, all from one source (`delegate_sync`), written in ten spawn bursts ending at 09:00:55Z, with the permanent integrator absent. No terminal status is ever recorded, even though 228 of the 238 reports on disk at snapshot time were modified after the last log row. The central index carries frozen metadata from 2026-12-21 and likewise marks all 506 wave-38 entries `running`. Consequently neither ledger can distinguish active from completed sessions; completion can only be inferred from report presence on disk.

Separately, the public submission queue has a concrete starvation mechanism. The queue contained 834 packages: 530 older-wave-37 packages and 304 wave-38 packages. Default `next` selection sorts globally by manifest modification time and never filters on the requested wave. In the 10:51:38Z probe, 526 of 527 readable wave-37 manifests predated the oldest wave-38 manifest, so `--prepare next --wave report` would select an older wave-37 package, not a wave-38 package. Only explicit identifiers have moved wave-38 work through the queue (4 processed at snapshot). In addition, wave-38 queue packages duplicate 46 slots (69 extra packages), and 8 orphan package directories have no manifest and are invisible to queue selection.

Exact labels: the finite ledger invariants, the code-path obstruction, and the snapshot counts are `PROVED` as certified finite computation or direct code inspection; actual live worker liveness and mathematical outcomes are `OPEN`; no claim in this report is a 4D SU(2) Wilson result.

## 1. Identity and assignment integrity

Exact checks over the snapshot:

- Planned roles: 506 (slots 001-425 campaign, 426-461 support, 462-506 reserve).
- Identity map entries: 506; missing slots: 0; duplicate identifiers: 0.
- Role assignment files present: 506 of 506; missing: 0.
- Central index wave-38 entries: 506; missing slots: 0; duplicate slots: 0; identifiers disagreeing with the identity map: 0.
- Index entries by role: 505 worker, 1 integrator. All 506 carry the same parent identifier and spawn date 2026-12-23.

This part of the coordination stack is internally consistent and needs no repair.

## 2. Write-once append log defect

The append log has 505 valid JSON rows and no malformed rows. Every row has the same five keys (`sessionID`, `slot`, `source`, `status`, `timestamp`), one row per identity, 505 unique slots and 505 unique identifiers. The missing slot is the permanent integrator. Observed statuses: 505 `running`, 0 any other status. Observed source: 505 `delegate_sync`, 0 other. Timestamps form ten bursts of sizes 50, 50, 50, 50, 50, 100, 50, 50, 25, 30 from 07:53:44Z to 09:00:55Z.

The code path explains every observation: the sync utility inserts the permanent integrator into the identity map with `setdefault` but appends to the log only for newly discovered child identities, and every appended row hard-codes status `running`. There is no update path. Evidence that this loses completion information: report modification times on disk span 08:26:01Z to 10:50:00Z, and 228 of the 238 present reports are newer than the final log timestamp 09:00:55Z. The log is a spawn ledger, not a liveness or completion ledger.

## 3. Frozen central index metadata

The index header reports `updated: 2026-12-21 23:50 IST` and a wave field naming earlier working reports plus report, two days and several waves stale. All 506 wave-38 entries have status `running`; status counts are 506 `running`, 0 terminal. Wave-38 entries carry only eight fields (slot, role, directory, identifier, status, nested count, spawn date, parent) and no review, report, or progress field. The index is therefore a spawn record, not a health record.

## 4. Report and directory coverage at snapshot

| Range | Planned | Reports present | Worker folders present | Reports missing | Folders missing |
| --- | ---: | ---: | ---: | ---: | ---: |
| Campaign (001-425) | 425 | 238 | 363 | 187 | 62 |
| Support (426-461) | 36 | 0 | 27 | 36 | 9 |
| Reserve (462-506) | 45 | 0 | 21 | 45 | 24 |
| Total | 506 | 238 | 411 | 268 | 95 |

Coverage details: zero present reports are empty, zero are under 400 bytes, and zero pairs share a content hash. The report label scan finds 238 `PROVED`, 183 `PROVED-CONDITIONAL`, 107 `PROOF SKETCH WITH GAPS`, 200 `COUNTEREXAMPLE`, 185 `NUMERICAL`, and 238 `OPEN` occurrences; a report can carry several labels, so these are not exclusive partitions. The 268 missing reports decompose into 125 campaign slots that have a folder but no report, 62 campaign slots with no folder, 36 support slots (9 with no folder), and 45 reserve slots (24 with no folder). The internal follow-up table has these 268 rows ordered by priority.

Liveness caveat: the wave was actively growing during the audit. Report count rose from 167 at 10:18:36Z to 207 at 10:44:06Z to 238 at 10:50:38Z (about 2.2 reports per minute over the full window), and folders increased from 320 to 411. Snapshot missing counts are not claims of worker failure.

## 5. Submission queue and starvation obstruction

Queue state at 10:50:38Z:

- Inbox: 834 packages, 530 wave-37 and 304 wave-38. Wave-38 packages map to 235 distinct slots; 46 slots have multiple packages, totaling 69 extra packages. Wave-38 themes among readable manifests: block 169, principal 84, existence 43 (296 manifests plus 8 orphans equals 304 directories).
- Orphan directories without a readable manifest: 8 wave-38 directories with ages 3.3 to 74.8 minutes and 0 or 1 file inside. Queue listing requires a manifest file, so these directories are silently skipped.
- Prepared: 1 package, wave-37. Processed: 147 total, of which 4 wave-38 (wave-36 55, wave-37 88). Rejected: 444 total, of which 0 wave-38 (wave-36 322, wave-37 122).
- Historical acceptance among resolved older-wave packages: wave-37, 88 of 210 (41.9 percent); wave-36, 55 of 377 (14.6 percent). This indicates heavy triage burden, not a causal rejection probability for wave-38.

Starvation mechanism, proved by reading the queue script and probing manifest times. Queue listing sorts all readable manifests by manifest modification time. The `next` selector returns the first item of that global sorted list. The wave option is passed only to the lock label and is never used to filter or prioritize the listing. At the 10:51:38Z probe there were 527 readable wave-37 manifests and 300 readable wave-38 manifests. The oldest wave-38 manifest is 08:27:28Z; 526 of 527 wave-37 manifests are older. Only one wave-37 manifest is newer, timestamped 10:45:08Z. Therefore default next selection is an older wave-37 item, and wave-38 can advance only through explicit package identifiers or after older-wave triage. Four processed wave-38 packages demonstrate that explicit selection works; the starvation claim concerns the default selection path, not a total blockage.

## 6. Exact repairs and follow-up priorities

Code-level repairs, stated as recommendations only, not applied by this audit:

1. Make the append log an upsert keyed by session identifier: append completion/failure rows and include the integrator row at initialization.
2. Refresh index header metadata and persist review/report fields when work completes.
3. Add a wave filter to the `next` selector, or triage and archive the older-wave backlog before default selection; keep explicit identifiers for wave-38 while the backlog is large.
4. Make package creation atomic with respect to visibility: build in a temporary directory and rename into the inbox, or write a placeholder manifest before copying files; remove orphan directories older than a threshold.
5. Deduplicate or supersede packages by slot before review, since 69 extra wave-38 packages inflate manual review cost.

Follow-up priorities from the 268-row table: priority 1, 125 campaign slots with a worker folder but no report; priority 2, 62 campaign slots with no folder; priority 3, 36 support slots (9 without folders); priority 4, 45 reserve slots (24 without folders). Support and reserve slots may still be ramping up, so only the priority 1 list is an immediate candidate for gentle check-ins once the wave passes its expected working window.

## 7. Red-team audit of this audit

- Snapshot race: all counts are exact at 10:50:38Z and drift quickly; the 10:51:38Z manifest probe is labeled separately. Re-running the script produces a fresh snapshot with the same invariants.
- No mutation: the audit only reads files and writes its own state file and follow-up table in its own folder.
- No liveness overreach: status `running` in both ledgers reflects spawn code, not observed activity; report presence and folder creation are the only positive activity signals available.
- Orphan directories can disappear if the integrator cleans them; the 8 listed are those present at snapshot time.
- Acceptance ratios are historical queue outcomes, not an estimate of merit or future decisions.

Labels: `PROVED` for the finite identity, ledger, coverage, and queue-ordering invariants and code-path statements; `NUMERICAL` for the snapshot counts and rates; `OPEN` for true live worker status and all mathematical outcomes.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
