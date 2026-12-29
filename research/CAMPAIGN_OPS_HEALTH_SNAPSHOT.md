# Campaign Operations Health Snapshot - Wave-to-Wave Delivery Census

**Snapshot:** 2026-12-24T00:05:32Z (UTC). **Scope:** operational delivery census only; no mathematical claim, theorem, proof, or numerical-physics result. No report content was verified.

## Summary

A reproducible filesystem census tracked every spawned slot from the preceding campaign wave against the wave's session registry and delivered slot artifacts (`CLAIM.md`, `REPORT.md`, `STATUS.md`). The refresh followed an earlier first-pass triage at 2026-12-23T18:57:16Z and records how delivery progressed.

| Metric | First pass (18:57:16Z) | Refresh (00:05:32Z) | Change |
|---|---:|---:|---:|
| Spawned slots | 448 | 448 | 0 |
| Active spawned slots (excluding 2 exempt system roles) | 446 | 446 | 0 |
| Slot directories present | 439 | 445 | +6 |
| CLAIM files present | 438 | 444 | +6 |
| REPORT files present | 140 | 425 | +285 |
| Missing slot directory | 7 | 1 | -6 |
| Directory without CLAIM | 1 | 1 | 0 |
| CLAIM contract gaps | 14 | 9 | -5 |
| CLAIM without explicit ledger ID | 1 | 2 | +1 |
| Failed/blocked status signals | 0 | 0 | 0 |
| Stalled-watch slots (no REPORT, idle >= 25 min) | 35 | 3 | -32 |
| Report-watch slots (CLAIM age >= 45 min, no REPORT) | 0 | 19 | +19 |

## Method

- Enumerate spawned slots from the wave session registry and cross-check the session log and manifest metadata.
- Classify each slot as delivered (CLAIM and REPORT), claimed without REPORT, directory without CLAIM, or missing directory.
- Audit CLAIM files for required contract fields: ledger item, opening/seed, method, dependencies, consumer, close/refute criterion, and status.
- Flag failed/blocked status lines and stalled-watch slots by latest filesystem write age; report-watch is reported separately and is not itself a defect at this snapshot.
- Exempt two system roles from defect counts: the permanent integrator session (legacy registration without a slot directory) and the original triage slot. Reserved slots were not spawned and remain untouched.

## Follow-up board

Prioritized, slot-specific follow-up prompts were issued to the campaign coordination board: 1 priority-0 anchor gap (a missing external-research monitor slot), 11 priority-1 items (missing directory, claimless directory, or CLAIM contract defects), and 2 priority-2 stalled-watch items. Each flagged slot is listed once at its highest priority. Of the 19 claimed-without-report slots, 3 are stalled-watch (idle >= 25 minutes) and 16 have written within the previous 25 minutes.

## Limitations and reproducibility

- Classification uses filesystem modification times and delivered files only; an agent that is reading or reasoning without writing is invisible to the census and appears only as idle, never as failed.
- Session registry and session log are point-in-time sync snapshots; all stall classifications are relative to 2026-12-24T00:05:32Z.
- The census is produced by a pure-standard-library, deterministic script; aggregate counts are reproducible from the wave registry and slot directories at the recorded snapshot time.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
