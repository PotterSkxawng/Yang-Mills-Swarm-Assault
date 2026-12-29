# Night Continuity and Recovery: Wave 40 Delivery-Stage and Session-Activity Watchdog

**One-line public summary:** A reproducible two-clock audit of all 536 designated Wave 40 lanes classifies 149 submitted, 34 report-ready unsubmitted, 284 claim-only, 4 directory-only and 65 no-directory lanes, and shows that the launch registry alone cannot distinguish active from silent sessions.

## Integrator card

| Field | Content |
|---|---|
| **Ledger item moved** | Delivery and recovery register for the counterexample/obstruction sweep campaign (delivery-ledger item), feeding the next-wave opening ledger and continuity card. |
| **Exact claims / labels** | `PROVED` (exact finite file-audit; 8/8 machine checks pass): stage partition of all 536 designated lanes; launch-registry staleness; live session-activity distribution; prioritized recovery queue. No mathematical theorem is claimed and no scientific content is certified. |
| **Scope** | Point-in-time operational audit of 536 designated Wave 40 lanes (480 campaign, 56 support; 60 held reserve lanes excluded). Session-activity snapshot fetched 2026-12-24T00:09:04Z; on-disk artifact and package scan completed 2026-12-24T00:13:01Z. Counts drift as sessions finish. |
| **Constants** | Designated 536 = 480 campaign + 56 support. Stages: submitted 149 (141 + 8), report-unsubmitted 34 (29 + 5), claim-only 284 (247 + 37), directory-only 4 (2 + 2), no-directory 65 (61 + 4). Reports 183 (149 + 34), all 183 contain an Integrator card, zero-byte 0, bytes min 7,222 / median 20,100 / max 47,322; CLAIM files 467 (183 + 284). Inbox packages 175 over 149 slots (19 slots carry more than one), unreadable 0, processed 0, rejected 0. Live sessions 535/536 (one permanent-integrator exception), session-ID mismatches 0. Age bands: hot <5 min 77, recent 5-15 1, warm 15-30 274, quiet 30-60 79, silent >=60 104, no-live 1; age min 0.168 / median 26.031 / p90 185.451 / max 222.51 min. Silent lanes: 86 submitted (settled) + 18 report-unsubmitted (actionable). Launch registry: 535 entries, all status running, 0 duplicates, 0 session-ID mismatches, one launch timestamp 2026-12-23T20:04:46Z; session log 535 rows, all running. Recovery priorities: 0 / 18 / 16 / 0 / 68 / 284 / 63 / 86 / 1 (sum 536). Certificate SHA-256 `3c2f00d7979dfb459edf872cca116c8ae4a021443c8bcd40960ff23b51ab3328`. |
| **Files** | `REPORT.md` (this report); companion audit packet retained in the campaign archive: `watchdog_audit.py`, `fetch_sessions.py`, `sessions_live.json`, `WATCHDOG.json`, `RECOVERY_QUEUE.md`, `checks.log`. |
| **Opening exploited** | The launch records are write-once: every registered lane says running and the session log has a single launch timestamp. No certified map linked the 536 registered lanes to delivered artifacts or to session silence. Combining launch records with a live session-activity listing and on-disk artifact/package state resolves that gap. |
| **Ledger status change** | Delivery/recovery register moves from "no certified lane-delivery or recovery map; launch status uninformative" to "snapshot-certified register: 149 submitted, 34 report-ready unsubmitted, 284 claim-only and active, 4 directory-only and active, 68 ordinary empty-but-active lanes, 1 permanent-integrator exception; 0 stalled claims and 0 silent empty lanes; 18 silent report-ready lanes ranked as top recovery priority." |

---

## 1. Method and two-clock lock

The audit is pure standard-library Python 3 and reads only existing wave records. It performs no edits outside its own audit directory and never touches the public repository or version control.

Inputs read:

- Wave 40 lane manifest: 596 entries total, of which 536 are designated (480 campaign lanes and 56 support lanes) and 60 are held reserve lanes. Only the 536 designated lanes enter the partition.
- Session registration map: 536 slot-to-session identifiers.
- Launch registry and launch session log: 535 entries each.
- Live child-session listing: paginated to exhaustion (35 pages, 3,347 unique child sessions seen), filtered by exact lane-title pattern to 535 Wave 40 sessions. Each record contributes its session identifier, creation time, last-update time, and busy marker.
- Lane directories: presence of directory, `CLAIM.md`, `REPORT.md`, file count, report size, and presence of an Integrator card heading.
- Package queue directories: all package manifests with wave label Wave 40 in inbox, processed, and rejected locations, parsed for slot and wave only. Manifest hygiene is out of scope for this report.

Two timestamps are locked in the certificate:

1. **Session clock:** live listing fetched at 2026-12-24T00:09:04Z (`fetched_at_utc` in `sessions_live.json`). All age values are measured against this instant.
2. **Artifact clock:** filesystem and package scan completed at 2026-12-24T00:13:01Z (`audit_generated_utc` in `WATCHDOG.json`). All stage counts are as of that instant.

Each designated lane receives exactly one delivery stage, in priority order:

- `SUBMITTED`: at least one Wave 40 package manifest exists in inbox, processed, or rejected.
- `REPORT_UNSUBMITTED`: `REPORT.md` exists on disk but no Wave 40 package exists for the lane.
- `CLAIM_ONLY`: `CLAIM.md` exists but no `REPORT.md` and no package.
- `DIR_ONLY`: lane directory exists but neither `CLAIM.md` nor `REPORT.md`.
- `NO_DIR`: no lane directory exists.

Session-activity bands are defined from `last_updated` age in minutes: hot <5, recent 5-15, warm 15-30, quiet 30-60, silent >=60; `NO_LIVE` when no matching live session exists. The busy marker was non-zero for all 535 live sessions and therefore is not used as a liveness criterion.

## 2. Delivery-stage partition

| Stage | Campaign | Support | Total |
|---|---:|---:|---:|
| `SUBMITTED` (at least one package) | 141 | 8 | 149 |
| `REPORT_UNSUBMITTED` (report on disk, no package) | 29 | 5 | 34 |
| `CLAIM_ONLY` (claim on disk, no report) | 247 | 37 | 284 |
| `DIR_ONLY` (directory only) | 2 | 2 | 4 |
| `NO_DIR` (no directory) | 61 | 4 | 65 |
| **Total designated** | **480** | **56** | **536** |

Partition identity: 149 + 34 + 284 + 4 + 65 = 536. Campaign column sums to 480; support column sums to 56.

Artifact completeness at the artifact clock:

- Reports on disk: 183 = 149 submitted + 34 report-unsubmitted. All 183 contain an Integrator card heading; none is zero bytes; byte sizes min 7,222, median 20,100, max 47,322.
- Claim files on disk: 467 = 183 reports + 284 claim-only lanes.
- Inbox packages: 175 parsed manifests across 149 slots; 0 unreadable Wave 40 manifests; 19 slots carry multiple packages (26 extra packages). Processed packages: 0. Rejected packages: 0. The queue stage is outside this audit.

Support exception: one `NO_DIR` support lane is the permanent cross-wave integrator. Its session is registered in the registration map but is absent from the Wave 40 child-session listing, launch registry, launch session log, and lane directories by design. Excluding this exception, there are 64 ordinary `NO_DIR` lanes and 68 empty-but-active lanes (`DIR_ONLY` 4 + ordinary `NO_DIR` 64).

## 3. Session activity and launch-registry audit

### 3.1 Live activity

Of 536 designated lanes, 535 matching live sessions were found with server session identifiers; one lane (the permanent cross-wave integrator) has no live Wave 40 child session. Among the 535 matched identifiers, 0 disagree with the registration map; there are 0 extra Wave 40-titled sessions.

| Age band | Lanes |
|---|---:|
| hot <5 min | 77 |
| recent 5-15 min | 1 |
| warm 15-30 min | 274 |
| quiet 30-60 min | 79 |
| silent >=60 min | 104 |
| no live entry | 1 |
| **Total** | **536** |

For the 535 live lanes, age min 0.168 min, median 26.031 min, p90 185.451 min, max 222.51 min. All 104 silent lanes are campaign lanes. Crossing activity with delivery stage gives the load-bearing finding:

- Silent 104 = 86 `SUBMITTED` (settled lanes, no recovery action) + 18 `REPORT_UNSUBMITTED` (actionable recovery).
- 0 `CLAIM_ONLY` lanes are silent: all 284 claimed-only lanes have activity within 60 min.
- 0 ordinary empty lanes are silent: all 68 are active within 60 min.
- The 18 silent report-unsubmitted lanes have ages from 183.1 to 188.2 min (about 3.05 to 3.14 hours) at the session clock.

### 3.2 Launch registry and session log are launch-only

| Check | Result |
|---|---|
| Wave 40 entries in launch registry | 535 |
| Registry status values | `running`: 535 |
| Designated lanes absent from registry | 1 (permanent integrator exception) |
| Duplicate session identifiers in registry | 0 |
| Registry session-ID mismatch vs registration map | 0 |
| Session log rows / distinct slots | 535 / 535 |
| Session log status values | `running`: 535 |
| Session log source values | `delegate_sync`: 535 |
| Distinct session log timestamps | 1 (`2026-12-23T20:04:46.219433Z`) |
| Designated lanes absent from session log | 1 (permanent integrator exception) |

Conclusion: both launch registry and session log record only the initial launch and were not updated to reflect completion or silence. Any monitoring or next-wave recovery that reads the registry status field alone would misclassify all 535 recorded lanes as running, including 86 lanes whose last activity was over 2 hours old at the session clock and 18 unsubmitted reports last touched over 3 hours earlier.

## 4. Recovery queue and continuity card

### 4.1 Prioritized queue

| Priority | Definition | Campaign | Support | Total |
|---|---|---|---:|---:|
| P1 | Claimed lane, no report, session silent >=60 min | 0 | 0 | 0 |
| P2a | Report exists, no package submitted, session silent >=60 min | 18 | 0 | 18 |
| P2b | Report exists, no package submitted, session active <60 min | 11 | 5 | 16 |
| P3 | Empty lane, session silent >=60 min (excluding exception) | 0 | 0 | 0 |
| P4 | Empty lane, session active <60 min (excluding exception) | 63 | 5 | 68 |
| P5 | Claimed lane, session active <60 min | 247 | 37 | 284 |
| Delivered, active | Submitted and session active <60 min | 55 | 8 | 63 |
| Delivered, settled | Submitted and session silent >=60 min | 86 | 0 | 86 |
| Exception | Permanent integrator outside child tree | 0 | 1 | 1 |
| **Total** | | **480** | **56** | **536** |

All rows of the priority table are read directly from the per-lane rows of `WATCHDOG.json` and sum to 480 campaign + 56 support = 536 designated lanes.

### 4.2 Exact stage-by-silence cross-table

| Stage | Silent >=60 | Active <60 | No live | Total |
|---|---:|---:|---:|---:|
| `SUBMITTED` | 86 | 63 | 0 | 149 |
| `REPORT_UNSUBMITTED` | 18 | 16 | 0 | 34 |
| `CLAIM_ONLY` | 0 | 284 | 0 | 284 |
| `DIR_ONLY` | 0 | 4 | 0 | 4 |
| `NO_DIR` | 0 | 64 | 1 | 65 |
| **Total** | **104** | **431** | **1** | **536** |

All cells in this cross-table are certified by the per-lane rows of `WATCHDOG.json`; the priority totals above are read directly from that certificate. The one `NO_LIVE` lane is the permanent-integrator exception.

### 4.3 Recovery actions

- **P2a (18 lanes, top priority):** reports are already on disk (all have Integrator cards, all non-zero) and their sessions have been silent for about 3.05 to 3.14 hours. Recovery requires no new scientific work: validate the lane artifacts and route the existing report package to the submission queue before next-wave work begins. This is the single largest avoidable loss risk in the snapshot: 18 complete-looking reports are absent from the package queue.
- **P2b (16 lanes):** reports exist and sessions are still active within 60 min; watch or nudge submission during the next wave handoff.
- **P4 (68 lanes):** ordinary empty lanes whose sessions are active within 60 min (or recently so); keep on the next-wave watchlist, no recovery action yet.
- **P5 (284 lanes):** claimed-only lanes all active within 60 min; carry their claim targets forward into the next-wave opening ledger and checkpoint if they remain claim-only and become silent.
- **P1 and P3 (0 lanes):** no stalled claim and no silent empty ordinary lane at the snapshot. The 86 delivered-and-settled lanes need no recovery action.

### 4.4 Next-wave continuity card

- **Delivered:** 149 lanes with at least one Queue package (141 campaign, 8 support); 175 packages 0 processed or rejected at the queue clock, so integration review of these packages is the first queue task of the next wave.
- **Report-ready but unsubmitted:** 34 lanes (29 campaign, 5 support); 18 silent and 16 active.
- **Open claims:** 284 lanes (247 campaign, 37 support), all active within 60 min.
- **Empty lanes:** 68 ordinary lanes (4 directory-only, 64 no-directory) plus 1 permanent-integrator exception.
- **Registry caveat:** launch status fields are stale for every recorded lane; next-wave monitoring must refresh from a live session-activity listing and the on-disk artifact/package state rather than trusting launch status.
- **Recovery protocol:** refresh the live snapshot with `fetch_sessions.py`, rerun `watchdog_audit.py`, preserve existing `CLAIM.md` and `REPORT.md` files without overwriting, route report-ready lanes to the submission queue, and record any changed stage or priority in the recovery queue.

## 5. Machine-checkable certificate and verification

The certificate `WATCHDOG.json` contains metadata, input SHA-256 hashes, aggregate tables, the per-lane rows, and the check list. Its own SHA-256 is `3c2f00d7979dfb459edf872cca116c8ae4a021443c8bcd40960ff23b51ab3328`.

| Input | SHA-256 |
|---|---|
| Lane manifest | `bd39d0f6cde952531120d01f12f986c8b6a8d4d7d115ffeb01007b6db346ea7f` |
| Session registration map | `4da675570c7a9183c8b38a73fe4a8596e954343c014e8fd24dff4833288c14a9` |
| Launch session log | `803dcc6b0b08059f44531bca5c2f3a1f9851f5c2689457054317c6c038cad46a` |
| Launch registry | `1621d9d209dc2eff0ac56ef3d4aaec4f5831305fa09cc8228ca49e4d0c435127` |
| Live session snapshot | `022da59c0ecffbac2db01b239b5cfc54da8edb548f83bb06aab89abc0bcb56df` |
| Audit script | `39299dd2200b4e9723b3bcd4f35b15579ba12969abbffd8dbd2122a4fed39180` |

Checks printed by the audit:

1. `PASS stage_partition`: 536 = submitted 149 + report-unsubmitted 34 + claim-only 284 + directory-only 4 + no-directory 65.
2. `PASS manifest_categories`: designated 536, held reserve 60.
3. `PASS sessions_registered`: 536/536 designated lanes have a registered session.
4. `PASS registry_sid_mismatch`: 0 session-ID mismatches.
5. `PASS registry_duplicate_sids`: 0 duplicate session identifiers in the launch registry.
6. `PASS live_sid_mismatch`: 0 mismatches; 535 live sessions; missing list is exactly the permanent-integrator exception.
7. `PASS submitted_implies_report`: 0 lanes have a package without `REPORT.md`.
8. `PASS unreadable_w40_inbox_manifests`: 0 unreadable among 175 Wave 40 inbox directories.

Empty cells and failure behavior: all eight checks returned pass; the script exits non-zero if any check fails. All numeric tables in this report are frozen to the locked session snapshot and artifact scan; rerunning later will produce different stage counts while the identity checks must continue to pass.

## 6. Limitations

- This is a point-in-time operational audit, not a theorem about any mathematical result. It does not audit claim correctness, labels, constants, proofs, or manifest hygiene, and it does not certify any lane's mathematical output.
- Counts are sensitive to time: the wave was actively writing during the scan window (artifact clock 3 min 57 s after the session clock). The certified partition is the snapshot in `WATCHDOG.json`, not a live prediction.
- Session silence is measured from the last update timestamp in the session listing, not from CPU or process state; a session silent for 3 hours could still be alive but idle. Conversely, an active session may never deliver.
- The permanent cross-wave integrator is a structural exception to the child-session and lane-directory model and is excluded from ordinary recovery counts but kept in the manifest total.
- Inbox, processed, and rejected package state was read for slot and wave only; 19 slots with multiple packages are reported as a count and not adjudicated here. Queue-level duplicate resolution is a separate hygiene task.
- The public report deliberately omits per-lane slot identifiers; the complete named recovery queue remains in the campaign archive for internal handoff.

## 7. Bottom line

At the locked snapshot the wave has 536 designated lanes: 149 submitted packages, 34 report-ready-but-unsubmitted lanes, 284 active claim-only lanes, 4 directory-only lanes, 65 no-directory lanes (64 ordinary plus the permanent-integrator exception), and 60 held reserve lanes outside the count. The actionable recovery finding is the 18 report-unsubmitted lanes whose sessions have been silent for about 3 hours: their reports exist and pass basic completeness, so routing them is pure continuity gain. Launch status fields are uniformly stale and cannot be used for next-wave health monitoring; the next wave should inherit the stage/activity partition and rerun the two-script audit rather than trusting the launch registry.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
