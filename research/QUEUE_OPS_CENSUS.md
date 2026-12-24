# Queue census and upload hygiene: certified operations snapshot

**Label:** PROVED (certified computation on a timestamped filesystem snapshot; operations result, not a physics theorem).

## Scope and evidence

Snapshot time: 2026-12-23T11:10:15.106400+00:00. The audit is a read-only pure-stdlib script over the coordination records,
slot directories, upload queue, and integration state. Every count below is recomputed from
filesystem primitives and checked by assertions; the assertion error list is empty.

- Machine-readable audit SHA-256: `65d775e2ac2d08cbf6a7fce1b82298886e42a1a8b8f8a41e46df352a9190c6f9`.
- Status snapshot SHA-256 taken during this census: `290797bd7285b61728a5e4f5b88439bb7d25717b9ccb71e9039c81d13ee2f4bb`.
- Slot-level follow-up prompts with identifiers stay in the internal working archive; this report is aggregate and public-safe.

## 1. Slot census

| Quantity | Total | Campaign | Support | Reserve |
|---|---:|---:|---:|---:|
| Slots defined | 506 | 425 | 36 | 45 |
| Slot directories present | 461 | 391 | 33 | 37 |
| Slot directories missing | 45 | 34 | 3 | 8 |
| Present but empty (no files at all) | 11 | 10 | 0 | 1 |
| Has REPORT.md | 278 | 273 | 4 | 1 |
| No REPORT.md | 183 | 118 | 29 | 36 |

The no-report set splits by last write time into 17 quiet slots (no REPORT.md and no file write
for more than 30 minutes) and 166 active slots (write inside the 30-minute window).
Workers were still writing during the audit, so these numbers are exact only at the snapshot time.

## 2. Upload duplicates and conflicts

The queue holds 344 valid packages from the current wave across 273 distinct slots, plus 526 valid packages from the previous wave.

- Exact duplicate groups: 45 groups containing 63 redundant copies (identical destination and file hash sets).
- Revision groups: 8 slots with more than one distinct content signature (older superseded versions plus a newer revision).
- Keeping only the newest package per slot reduces the current-wave queue from 344 to 273 packages, removing 71.
- No file content hash is shared across distinct slots (cross-slot content overlap: 0).
- Cross-slot destination collisions: 2. Each collision targets one public report path from two different slots with different content hashes:
  - `research/CERTIFIED_ADAPTIVE_TRUNCATION_ENGINE.md`.
  - `research/GAUGE_COMPRESSION_CONSUMER_BRIDGE.md`.

### Duplicate surplus identity

Let a slot have `k` content signatures with multiplicities `c_1, ..., c_k`. The exact duplicate surplus is `sum(c_i - 1)`, and the revision surplus is `k - 1`. Summing over slots gives the exact partition identity

`packages - occupied slots = exact duplicate surplus + revision surplus`.

For this snapshot: `344 - 273 = 71 = 63 + 8`. The left side counts, per slot, every package after the first signature representative; the right side splits those packages into repeated signatures and additional signatures.
The queue helper also reports 42 duplicate slot-and-title groups with 53 redundant copies; the signature count above is the stricter byte-level dedupe measure.

### Malformed uploads (invisible to the queue)

The queue enumerator only admits directories containing a readable manifest. At snapshot, 8 current-wave upload directories (plus 3 older-wave directories) had no manifest.
Those 8 current-wave directories cover 7 distinct slots: 6 are completely empty and 2 contain orphan payload files.
One malformed slot is already processed (discard the empty leftover), one also has a valid package (no action needed), and the remaining slots need a clean resubmission or payload salvage. Exact identifiers are in the internal pack.

### Processed packages

4 current-wave packages are processed and 0 are rejected. Processed slots with byte-identical upload echoes: 2; processed slots whose queue packages have different content from the processed version: 0. No post-processing content drift is present at snapshot.

## 3. Queue ordering and starvation bound

The queue helper orders packages by manifest modification time ascending. At snapshot the queue contains 870 packages: 526 previous-wave and 344 current-wave.
The first current-wave package is at 0-based queue position 526; hence 526 previous-wave packages precede it.
Queue composition: previous wave 60.5%, current wave 39.5%.
Deduping current-wave packages to one per slot shrinks the total queue from 870 to 799, a 8.2% reduction. Deduping alone still leaves the current wave behind 526 previous-wave packages unless priority is set explicitly.

## 4. Coordination bookkeeping and liveness

- Session map: 506 entries, 506 unique identifiers, 0 duplicate identifiers.
- Session log: 505 rows, all marked running; 1 slot absent from the log (the permanent coordinator).
- Agent registry: 506 current-wave entries, all marked running; 278 slots already have REPORT.md and 183 do not.
- Registry identifiers match the session map for every checked slot; mismatches: 0.

Therefore the status field has zero discriminative power at snapshot: a completed slot and an empty slot carry the same running value. A filesystem census is the reliable completion signal.

Integrator liveness: ACTIVE (lock age 0.5 minutes, log age 0.4 minutes; last log entry at 2026-12-23T11:09:51.781486+00:00). The bottleneck is queue order and duplicate volume, not an idle integrator.
Orphan staging directories not present in the prepared list: 2 (ages in minutes: 347.1, 123.5).

## 5. Follow-up pack for the lead (aggregate summary)

Six prompts are drafted with exact slot identifiers in the internal pack:

1. Dedupe before more preparation: keep newest per slot; 71 removable current-wave packages; resolve the 2 destination collisions.
2. Repair malformed uploads: 8 manifest-less directories across 7 slots (6 empty); resubmit or salvage the affected slots.
3. Triage quiet, empty, and missing slots: 17 quiet no-report slots, 11 empty directories, 45 missing directories.
4. Nudge completed-but-unsubmitted work: 3 slots have REPORT.md but no valid upload and no processed package.
5. Queue priority and stale staging: set current-wave priority after dedupe; inspect 2 orphan stage directories.
6. Refresh status bookkeeping: update all-running statuses from the REPORT.md census.

## 6. Certification summary

All invariants passed: session uniqueness, category sums, queue partition, duplicate arithmetic, and manifest parsing. The audit script, machine-readable JSON, and internal follow-up pack are reproducible from the snapshot inputs; rerunning against live state produces a new timestamped snapshot because workers are still submitting.

Label: PROVED (certified operations census at the recorded snapshot; no mathematical physics claim).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
