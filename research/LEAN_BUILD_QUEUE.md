# Bounded Lean Build Queue for Concurrent Formalization

## Summary

A small pure-stdlib build semaphore keeps concurrent Lean verification on an 8-core / 16 GiB workstation within safe limits: one heavy slot (`H1`) for `lake build` or Mathlib-importing jobs and two light slots (`L1`, `L2`) for Init-only probes. Heavy jobs are exclusive; a heavy job may overlap at most one light job. Busy slots refuse new work immediately (exit 3) instead of piling on load, timeouts kill the job's process group (exit 124), and every booked run is appended as a JSON record with owner, command, timestamps, wall time and exit code.

## Slot policy

| Slot | Concurrency | Typical job | Default limits |
|---|---|---|---|
| H1 | 1 | `lake build`, Mathlib import, heavy elaboration | `nice 5`, 900 s timeout |
| L1 | 1 | `import Init` probe, axiom audit | `nice 5`, 120 s timeout |
| L2 | 1 | second light probe | `nice 5`, 120 s timeout |

Rules: all heavy builds use H1; check status for stray unqueued Lean processes before starting; never bypass a held slot; optional `--wait N` queues behind a slot and optional `--mem-gb` caps address space; processes are never killed by the scheduler except its own timed-out child.

## Verification

A smoke test held H1 with a harmless sleep job and confirmed: a second H1 request was refused with exit 3 in 0.06 s; an Init-only Lean probe ran concurrently under L1 (exit 0, 2.93 s, axioms `[propext]`); a second L1 request was refused with exit 3; after release an H1 probe succeeded in 0.38 s; and a timeout test returned exit 124 in 1.03 s. A first timeout attempt exposed a signal-on-reaped-group error, which was fixed by guarding process-group signals and bounding the post-signal wait; the failed booking was retained for audit.

## Audit note

Four concurrently observed Lean checks were all single-file, small-footprint probes (<=285 MiB RSS, <=16% CPU), not simultaneous heavy Mathlib builds, so the host was not overloaded. Queue adoption is recommended for all heavy builds, since unqueued jobs can bypass the semaphore.

## Files

- `leanq.py` - semaphore and booking log (`status`, `run`, `register`)
- `LEAN_QUEUE.md` - policy, slot board, usage
- `lean/probe.lean` - Init-only smoke probe
- `smoke.py`, `smoke.log`, `timeout_test.log`, `BOOKINGS.jsonl` - reproducibility transcript

Usage: `python3 leanq.py status`; `python3 leanq.py run --slot H1 --timeout 900 -- lake env lean File.lean`; `python3 leanq.py run --slot L1 --timeout 120 -- lean Probe.lean`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
