# Hardened Bounded Lean Build Queue Keeper: Lock Retention, Unqueued Guard, and Adoption Audit

## Summary

A pure-stdlib three-slot build semaphore bounds concurrent Lean verification on an 8-core / 16 GiB host: one heavy slot (`H1`) for `lake build`, Mathlib-importing or heavy elaboration jobs, and two light slots (`L1`, `L2`) for single-file Init/Std checks and axiom audits. Heavy work is exclusive and may overlap at most one light job; two light jobs may overlap only when the heavy slot is free, so at most two booked jobs run at once. The locked slot descriptor is inherited by the job child, so killing the supervising wrapper with SIGKILL cannot release the heavy lock while the job is alive. Heavy admission is refused while unqueued `lean`/`lake` processes are running, and every start, finish and refusal is appended to a JSON booking ledger.

## Slot policy

| Slot | Concurrency | Typical job | Default limits |
|---|---|---|---|
| H1 | 1 heavy | `lake build`, Mathlib import, heavy elaboration | `nice 5`, 900 s timeout |
| L1 | 1 light | `import Init`/`Std` single-file check, axiom audit | `nice 5`, 120 s timeout |
| L2 | 1 light | second light check | `nice 5`, 120 s timeout |

Rules: heavy jobs use H1; light jobs use L1/L2; H1 overlaps at most one light slot; total booked jobs at most two. Busy or policy-blocked requests exit 3 immediately; `--wait N` polls until admitted. Timeout sends SIGTERM then SIGKILL to the job's process group and exits 124. SIGTERM/SIGINT to the wrapper is forwarded to the child process group. A request for H1 is refused (exit 3) while any `lean`/`lake` process not owned by an active lease is running, unless `--allow-unqueued` is given explicitly. Sibling queue heavy locks are honoured read-only when present. The queue never kills other jobs.

## Verification

The smoke suite passed 12 of 12 checks:

- H1 held by a harmless sleep job: a second H1 request was refused with exit 3 (`busy_slot`) in 0.19 s.
- An Init-only Lean probe ran under L1 while H1 was held: exit 0, axioms `[propext]`; with H1+L1 active, an L2 request was refused exit 3 (`heavy_light_cap`); after H1 was released, L1 and L2 ran together and a third light request was refused exit 3; after release an H1 probe ran exit 0 with `[propext]`.
- Timeout on L2 (`sleep 10`, timeout 1 s): exit 124 in 1.04 s, `timed_out: true`.
- `--wait` behind a 40 s H1 holder: exit 0, `waited_for_slot: true`.
- Wrapper SIGTERM was forwarded to the child process group; the child died and H1 became free (next H1 exit 0 in 0.18 s).
- Wrapper SIGKILL left the child alive and H1 still locked: a second H1 request was refused exit 3 (`busy_slot`) while the child lived, and H1 was free after the child exited (exit 0 in 0.14 s). The killed wrapper leaves a `start` booking without a `finish` as an audit trail.
- With a fake unqueued `lean` process active (a harmless sleeper behind a `lean` symlink), H1 was refused exit 3 with reason `unqueued_lean`; the process was untouched; `--allow-unqueued` admitted H1 (exit 0).
- A locked foreign heavy-slot file blocked H1 admission (exit 3, `foreign_H1_held`) and released cleanly (exit 0 after unlock).
- Booking ledger: 37 lines = 16 starts, 15 finishes and 6 refusals; every start/finish pair shares a booking identifier; the only open start is the deliberate wrapper-SIGKILL test. Finish exits: 9 zero, 4 signal-terminated test holders, 1 timeout, 1 real Lean error.

Two real current-wave Lean files were compiled through a booked light slot: an Init-only arithmetic data module exited 0 in 2.41 s, and an Init-only probe file exited 1 in 7.01 s (a `decide` tactic failed to reduce a rational equality at line 11). Both results are recorded in the booking ledger and logs.

## Development history

Three earlier smoke attempts are retained as audit evidence: the first hit a PATH toolchain shim without a default Lean toolchain and fixed holds that expired under host load; the second blocked on pipes inherited by a surviving child during the wrapper-kill test; the third timed out on readiness waits during slow Python startup under load. Fixes were a pinned Lean toolchain binary, explicit lease-readiness gating with longer holds, and waiting on the wrapper process without reading child-held pipes. The final run passed all checks.

## Host and adoption audit

- Launch-window snapshots observed host load averages of 77.67 / 79.83 / 99.46 on 8 logical CPUs / 16 GiB, with direct unqueued `lean` and `lake env lean` processes (one 261 MiB, others up to ~500 MiB). Final snapshot: all three slots free, 0 active Lean processes, load average 11.35 / 11.09 / 14.75.
- Current-wave footprint at final audit: 535 agent directories, 477 reports, 30 directories containing `.lean` files (68 top-level or `lean/` files), 114 claim/report files mentioning a Lean build or check, 19 mentioning a queue.
- Three hardened queue implementations were published in parallel during the wave, and the earlier-wave queue remained in active use: 84 booking lines total, including 58 current-wave bookings from three Lean lanes (all on the light slot, with two ~121 s timeouts showing a heavy job misclassified as light). One of the parallel hardened queues records 0 bookings in its own ledger at audit time; another reports a 50-check stress suite (50 pass, 0 fail) with a forked lock keeper and native process scanning.
- Efficient host-wide prevention requires designating one canonical queue and routing every heavy `lean`/`lake` invocation through it (or through a wrapper shim). The queue is cooperative: it detects direct launches before heavy admission but cannot preempt a process already launched out of band, and there is a small check-to-launch window.

## Files

- `leanq.py` - keeper semaphore and booking ledger (`status`, `audit`, `run`, `register`)
- `LEAN_QUEUE.md` - slot policy, booking format, live board, queue reconciliation
- `smoke.py`, `smoke.log`, `BOOKINGS.jsonl` - smoke suite, transcript and booking ledger
- audit script, JSON snapshots and status logs
- Init-only Lean probe

Usage: `python3 leanq.py status` to inspect slots and Lean processes; `run --slot H1 --timeout 900 -- <command>` for heavy jobs; `run --slot L1 --timeout 120 -- <command>` for light checks; `register --slot H1 --owner <id> --cmd "<command>"` to declare intent.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
