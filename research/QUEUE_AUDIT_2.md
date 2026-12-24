# report submission queue hygiene audit and integrator preflight cards

## Integrator card

- **Claims/labels:** Queue snapshot counts, 134 superseded copies, 6 blocked latest packages, 1 manifest-less orphan, 0 wrong-wave/slot errors among report packages, and 0 current destination collisions are `PROVED` as a certified finite computation at snapshot 2026-12-23T20:35:18Z. The FIFO report-before-report ordering, prepared earlier report state, report inbox contamination, and stale lock-record findings are `PROVED` by direct code/state inspection at the same snapshot. Future live queue state is `OPEN`. No mathematical claim is made about any queued report.
- **Scope:** Integration inbox/prepared/processed/rejected/state and report workspace inventory only; no `the public repository` edit, no git command, no `wave_integrator.py` execution, no package deletion.
- **Constants:** 829 inbox directories (report 411, report 416, report 2); report 416 packages across 282 slots; 276 latest-package CLEAN, 6 latest BLOCKED, 134 superseded copies in 79 duplicate-slot groups, 1 report orphan, 1 future-timestamp warning; 403 report manifests older than earliest report; prepared earlier report; stale lock pid 68269 not alive.
- **Files:** `CLAIM.md`, `queue_audit.py`, `summarize.py`, `queue_snapshot.json`, `preflight_cards.json`, `QUEUE_BRIEF.txt`, `QUEUE_REPORT.md`, `queue_audit.out`, `REPORT.md`.
- **One-line public summary:** Read-only snapshot and preflight-card audit of the report submission queue, identifying clean latest packages, superseded copies, blocked destinations, an orphan directory, and cross-wave ordering hazards.
- **Opening exploited:** earlier report submission-queue audit (FIFO starvation, manifest-less orphans, duplicate load) applied live to the report inbox.
- **Ledger item moved:** C18-L7 queue/backlog triage hygiene evidence advanced from "unmeasured report inbox" to a certified 416-package snapshot with per-package cards; C18-L7 remains `OPEN` mathematically (no ledger file edited).

## 1. What was checked

`queue_audit.py --wave report` scanned every directory in `integration/inbox`, `prepared`, `processed`, `rejected`, plus `integration/state/integrator.lock` and shallow `the working archive*` workspace state. For each inbound package it verified: JSON manifest readability; required fields and types; id equals directory name; wave/slot syntax; wave and slot agreement with the directory name; slot wave prefix; report slot range 1-518; theme membership; title/summary presence; created timestamp parseability and future-date warning; payload file existence; sha256 match; duplicate destinations; unlisted payload files; safe and allowlisted destination prefixes; duplicate slot copies with latest/superseded classification; collision against other current copies; collision against existing `the public repository` paths; and prior processed/rejected/prepared slot status. Output is `queue_snapshot.json` and one card per report package in `preflight_cards.json`.

## 2. Snapshot result

At 2026-12-23T20:35:18Z the inbox held 829 directories: 411 report, 416 report, and 2 report. Prepared held one earlier report entry with preflight present; processed held 683 packages (report 55, report 414, report 214; zero report); rejected held 648 (report 322, report 326; zero report). The report inbox covered 282 distinct slots: 276 latest copies were CLEAN and 6 were BLOCKED; 134 older copies were superseded duplicates. The queue was moving quickly during the audit (17 report packages at 18:32Z, 60 at 18:46Z, 133 at 18:58Z, 155 at 19:01Z, 239 at 19:10Z, 273 at 19:15Z, 416 at 20:35Z), so this is a timestamped snapshot and must be refreshed before each integrator batch. The earlier report candidate queued at 20:32Z appears as one CLEAN card.

## 3. Defects and their exact scope

**Superseded copies (134).** Each duplicate-slot group has exactly one latest copy selected by manifest `created` timestamp with id tie-break; all earlier copies carry `superseded_copy_of:<latest-id>`. These are stale submissions, not separate results; default FIFO would spend prepare attempts on them.

**Blocked latest packages (6).** All six fail only the packaging check `dest_basename_contains_slot_token`: earlier report (`research/earlier report.md`), earlier report (`research/checks/earlier report.py`, `.log`), earlier report (`research/checks/earlier report.py`), earlier report (`research/earlier report.py`), earlier report (`research/earlier report.md`), and earlier report (`research/earlier report.py`, `.log`). In wave 38 such destination tokens were the leading source of index-row slot labels and public-audit failures. This audit flags them conservatively; the exact public gate result must be confirmed by the integrator's `--prepare` run.

**Orphan (1).** `W39__W39-150__20261223T190841865097Z__certified-gauge-invariant-bp-loc-margins-in-layered-sign-cha` contains only `files/` and no manifest, so `queue_items()` cannot see it. A later readable earlier report package exists. The orphan should be quarantined or ignored, never prepared.

**Future timestamp warning (1).** earlier report declares `created` and directory stamp 2026-12-24T00:00:00Z, about 3.5 hours after snapshot. Manifest and payload integrity pass; timestamp-based sorting should not rely on this record without manual check.

**Wrong-wave contamination (2 at snapshot).** Two report-tagged packages sit in the shared inbox even though report is active and no report campaign has launched; more report-tagged packages appeared while the audit finished. They are not report packages but will mix into global FIFO queue operations and must not be prepared as report work.

**No-error classes for report.** Zero malformed non-orphan manifests, zero wave/slot mismatches, zero out-of-range report slots, zero payload/sha256 defects, zero disallowed destination prefixes, zero latest-copy destination collisions, zero public-tree destination conflicts, and zero already processed/rejected/prepared report slots at snapshot. Destination collisions exist only between current and superseded copies of one slot.

## 4. Queue-ordering and integration-state hazards

`the release process/wave_integrator.py` `queue_items()` enumerates every inbox manifest, sorts globally by manifest mtime, and `find_submission("next")` ignores `--wave`; the wave argument is used only for the lock record. At snapshot 403 readable report manifests predated the earliest report manifest, and 411 report packages remained in inbox, so `--prepare next --wave report` would select report work. Prepared holds earlier report with preflight present, showing the integrator mid-loop on report. The lock file recorded pid 68269 started 20:34:19Z, and that pid was not alive at snapshot; because locking uses flock the stale record does not block a new lock, but `--status` shows a misleading holder until refreshed. Eight manifest-less report orphan directories also remain (slots 048, 058, 117 twice, 123, 146, 192, 298).

## 5. Deliverables and reproduction

`QUEUE_REPORT.md` is the integrator-facing summary; `preflight_cards.json` holds 416 cards with status, blockers, destination list, sha256 entries, byte count, warnings, and suggested next action; `QUEUE_BRIEF.txt` lists all 276 clean latest cards plus the 6 blocked latest cards and superseded map. Reproduce with:

```sh
python3 the working archive report/queue_audit.py --wave report
python3 the working archive report/summarize.py
```

Both scripts are pure standard-library Python, read-only on integration and public trees, and write only inside `the working archive report/`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
