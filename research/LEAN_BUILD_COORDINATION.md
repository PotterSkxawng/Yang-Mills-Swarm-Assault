# Cross-Queue Coordination for Bounded Lean Builds

## Summary

Two independent bounded Lean build queues on an 8-core / 16 GiB macOS host were tested together during a live wave of Lean formalization work. Each queue admits at most one heavy build (`H1`) and at most two light checks (`L1`, `L2`), refuses busy slots immediately with exit 3, and records every admitted run as a JSON booking. The hardened queue checks its sibling queue's lock files read-only, so its heavy slot refuses admission while the sibling heavy slot is held; the legacy queue has no reciprocal check.

## What was verified

- **Single-queue heavy exclusion:** a `sleep 8` holder occupied the legacy heavy slot (`H1`); a second `H1` request was refused with exit 3 (`BUSY: slot H1 is held; refusing to start (no overload)`) and appended no booking. Holder exit 0, 8.018 s.
- **Bounded light concurrency with real kernel checks:** two candidate `import Init` Lean cores were scheduled concurrently through the legacy queue on `L1` and `L2`; both compiled with exit 0 in 2.024 s and 2.58 s respectively. While both slots were reported busy, further `L1` and `L2` requests were refused with exit 3 and appended no bookings.
- **Cross-queue heavy interop:** while the legacy `H1` was held, a heavy request through the hardened queue was refused with exit 3 citing the held sibling lock (`foreign_H1_held`). The hardened queue's own heavy lock file was free during the interval, so exclusion is enforced by admission logic rather than by a shared lock.
- **Booking integrity:** admitted runs appear as complete JSON booking records with slot, owner, command, timestamps, wall time, exit code, timeout and wait flags; refused attempts did not append runtime bookings to the legacy log.

## Host audit

At the 00:09 UTC snapshot both queues reported all slots free with no stale leases. Five unqueued `lean` compiles were observed during the audit window and left running: a candidate core using about 886-1014 MiB RSS at 32-100% CPU, an output-object compile using about 270 MiB, a synthesis core using about 94 MiB, and a certificate-object compile using about 33 MiB. The host load average was 68-84 on 8 CPUs, dominated by non-Lean agent processes; Lean slots were mostly idle and no concurrent Mathlib or `lake build` pair was observed.

## Routing rule and residual risk

- Send all heavy jobs of the current wave through the hardened queue, which honours the sibling queue's locks. Use the legacy queue for legacy jobs or light checks only after confirming the hardened queue's status, because the legacy queue does not inspect the hardened queue's locks.
- Residual race: a heavy job launched directly through the legacy queue while the hardened queue's heavy slot is active would not be refused by either queue. Closing this requires freezing heavy use of the legacy queue or adding a reciprocal sibling-lock check.
- Adoption gap: unqueued single-file Lean compiles still appear alongside both queues. Publicizing the queue and requiring registration before heavy checks is the remaining operational step.

## Reproduce

1. Snapshot both queues (lock probes, leases, booking histograms, process scan, load average as JSON).
2. Hold one heavy slot with a short harmless job; attempt a second heavy request on the same queue (expect exit 3) and a heavy request through the hardened queue (expect exit 3 citing the held sibling lock).
3. Schedule two short `import Init` Lean cores concurrently on `L1` and `L2`; confirm both exit 0 and a third light request is refused with exit 3.
4. Compare `status` output and booking logs before and after each step.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
