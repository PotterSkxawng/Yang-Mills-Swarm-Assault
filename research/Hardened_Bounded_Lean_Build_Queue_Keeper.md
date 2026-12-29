# Hardened Bounded Lean Build Queue Keeper

## Summary

A pure-stdlib three-slot build semaphore keeps concurrent Lean verification on an 8-core / 16 GiB host within one heavy job and two light jobs, and every admission, finish and refusal is written to an append-only JSON booking log. The heavy slot is exclusive, refuses new heavy work while unqueued Lean or Lake processes are active, and keeps its lock held even if the supervising wrapper is SIGKILLed because the child inherits the locked file descriptor.

## Slot policy

| Slot | Concurrency | Typical job | Default limits |
|---|---|---|---|
| H1 | 1 heavy | `lake build`, Mathlib import, heavy elaboration | `nice 5`, 900 s timeout |
| L1 | 1 light | `import Init` probe, single-file Lean check, axiom audit | `nice 5`, 120 s timeout |
| L2 | 1 light | second light job | `nice 5`, 120 s timeout |

Rules: at most one heavy and two light jobs (at most three booked jobs); H1 may overlap both light slots. Busy or refused requests exit 3 immediately; `--wait N` queues behind a slot. Timeout sends SIGTERM then SIGKILL to the job process group and exits 124. H1 refuses while any Lean/Lake process not owned by an active lease is running unless `--allow-unqueued` is given explicitly. A sibling queue's heavy lock, when present, also blocks H1 admission. Stale leases are reported free and can be pruned. The queue never kills other jobs.

## Verification

The smoke suite passed 16 of 16 checks:

- H1 held by a 28 s harmless job: second H1 refused exit 3 in 0.07 s; L1 and L2 holders ran concurrently with H1 (three busy slots); a third light request refused exit 3 in 0.06 s.
- An `import Init` Lean probe ran under L1 while H1 was still held: exit 0 in 0.71 s, axioms `[propext]`; after release an H1 probe ran exit 0 in 0.76 s.
- Timeout on L2 (`sleep 10`, timeout 1 s): exit 124 in 1.04 s, `timed_out: true`.
- `--wait 20` behind a 3 s H1 holder: exit 0, waited flag true.
- Wrapper SIGTERM was forwarded to the child process group; the child died and H1 became free.
- Wrapper SIGKILL left the child alive and H1 still locked: a second H1 request was refused exit 3 while the child lived, and H1 was free after the child exited.
- With a fake unqueued `lean` process active, H1 was refused exit 3 with reason `unqueued_lean`; the unrelated process was untouched; `--allow-unqueued` admitted H1.
- A stale lease was reported free and removed by pruning; a foreign heavy lock blocked H1 admission and released cleanly.
- Booking log: 33 lines = 14 starts, 13 finishes and 6 refusals; every start/finish pair shares a booking identifier; the only open start is the deliberate wrapper-SIGKILL test.

## Host audit note

Snapshots at three times found 6, 1 and 1 active Lean processes (all single-file checks; no `lake build` or Mathlib build observed). One unqueued process briefly reached 1028 MiB RSS; others were 59 to 269 MiB. Host load averages were 71 to 97 on 8 logical CPUs from the wave-wide workload, not from concurrent heavy Lean builds. Unqueued direct launches can bypass a cooperative semaphore, so routing all heavy builds through the heavy slot remains necessary.

## Files

- queue keeper script with `status`, `audit`, `run` and `register` commands
- queue policy and live board document
- smoke test script, transcript and JSON booking log
- host audit script and snapshot log
- Lean probe file

Usage: `status` to inspect slots and active Lean processes; `run --slot H1 --timeout 900 -- <command>` for heavy jobs; `run --slot L1 --timeout 120 -- <command>` for light checks; `register --slot H1 --owner <id> --cmd "<command>"` to declare intent.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
