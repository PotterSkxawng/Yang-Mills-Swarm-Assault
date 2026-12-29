# Bounded Lean Build Queue and Wave Lean-Lane Audit

**Date:** 2026-12-24. **Scope:** shared-host Lean build scheduling and read-only build audit; no mathematical theorem is claimed, and all actual 4D SU(2) Wilson targets remain open.

## Summary

A pure-stdlib `flock` semaphore keeps concurrent Lean verification within a fixed budget on an 8-core / 16 GiB host: one heavy slot (`H1`) for Lake/Mathlib builds and two light slots (`L1`, `L2`) for single-file `Init`/`Std` checks. Admission is serialized so that `H1` may overlap at most one light slot, two light slots may run together only while `H1` is free, and at most two booked jobs are active. Busy or policy-blocked requests are refused immediately (exit 3) and recorded; timeouts kill the job's process group (exit 124); heavy-looking commands are refused on light slots (exit 64).

## Hardening

- **Crash safety (T3):** the child inherits the locked slot file descriptor, so killing the wrapper does not release the slot while the child lives. `SIGTERM`/`SIGINT` to the wrapper are forwarded to the child process group.
- **Unqueued-work guard (T4):** `H1` admission is refused while any `lean`/`lake` process not owned by a booked child is active, with the observed PIDs pinned in the refusal record; an explicit `--allow-unqueued` override exists. `status` marks booked vs unbooked processes; other jobs are reported, never killed.
- **Leases and bookings:** per-slot locks under `slots/`, live leases under `leases/`, append-only JSON bookings with slot, kind, owner, command, timestamps, wall time, exit code, timeout flag, wait time and admitted/refused reason.

## Verification

The passing smoke transcript covers nine checks: H1 exclusivity refusal; cross-slot refusal (`H1+L1` blocks `L2`); a real Init-only Lean probe on `L1` while `H1` is held (exit 0, `#print axioms` → `[propext]`); `L2` admitted while `H1` is held; timeout exit 124; heavy-command refusal on a light slot; T4 unqueued-process refusal; T3 wrapper-SIGKILL lock retention until the child exits (during-probe refused, waiting request admitted only after child exit); and a real rational-core candidate recompiled under a booked light slot (exit 0). Five development iterations are archived with their fixes (pinned Lean 4.37.0-rc2 binary, axiom-bearing probe witness, deterministic unqueued-process fixture, non-blocking T3 test output, scanner false-positive and staging-copy exclusions).

## Lane and queue audit

The read-only audit covered 31 wave lanes carrying candidate Lean files, 29 with selected core candidates (the remaining two are support/probe lanes). Candidate universe: 91 `.lean` files, **0 Mathlib imports** and **0 forbidden tokens** (`sorry`, `admit`, custom `axiom`, `native_decide`, `unsafe`, `implemented_by`, `extern`, etc.) in candidate cores. Selected cores import only `Init`, `Std`, or a local Init-only module; all have standard-axiom or axiom-free audit evidence and no current compile-error logs. One lane retains a historical failed-snapshot log documenting the posterior repair.

Process sampling observed at most 1-2 concurrent light Lean jobs and no heavy jobs, with no booked-policy violations; direct/unqueued `lean -o ...` launches were observed and reported, not killed. The inherited legacy queue accumulated 84 booking lines, including 58 bookings from three formalization lanes (22/28/8): 52 exit 0, 27 exit 1 (iterative fixes plus intentional corruption tests), 4 timeouts (exit 124), and one historical null exit; the exact interval check finds 0 policy-violation windows. An independent keeper queue logged 37 lines (16 starts, 15 finishes, 6 refusals) with a passing 12-check smoke test. Host load average fell from 121 to 7 as the wave drained while free disk rose from 0.13 to 3.28 GiB.

## Reconciliation and residual limits

Four cooperative queue implementations existed during the wave (legacy, hardened keeper variants, and this scheduler). The recommendation is to select one canonical production queue and keep this scheduler's board as the mirrored build record. The queue is cooperative: a direct `lean`/`lake` launch bypasses it (T4 blocks heavy admission only while unqueued work is already visible, with a scan-to-spawn window), so universal admission would require a PATH-level or CI wrapper.

## Reproduce

```sh
python3 leanq_w51.py status
python3 audit_w51.py --sample-seconds 10 --interval 2
python3 smoke_w51.py
python3 queue_stats.py
```

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
