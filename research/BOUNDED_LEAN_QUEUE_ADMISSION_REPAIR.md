# Integrator card: repaired bounded Lean build queue with strict admission and live unqueued-work guard

- **Exact claims / labels:**
  - `PROVED` (queue-mediated bounded-admission invariant): the repaired pure-stdlib queue `leanq_w40.py` admits at most 2 concurrent jobs, at most 1 heavy job (H1), and never H1 together with both light slots (L1 and L2). H1 may overlap one light slot; L1 and L2 may overlap while H1 is idle. All admission decisions are serialized by a global flock; slot occupancy is read from the live slot flocks, so the policy is preserved by every admission and release. A regression booking-interval sweep over 15 harmless jobs confirms max H1 = 1, max total = 2, zero triple-overlap instants, zero H1-plus-two-lights instants.
  - `PROVED` (wrapper-failure safety): the admitted slot flock file descriptor is inherited by the child (`pass_fds`), so wrapper SIGKILL cannot free a live slot. Test: wrapper rc = -9, child alive, H1 busy, second H1 refused exit 3; after child exit the slot is free with stale lease ignored and a new H1 succeeds. Wrapper SIGTERM is forwarded to the child process group: wrapper exit 143, child dead, slot free, new H1 admitted.
  - `PROVED` (unqueued-work guard and real probe): H1 admission refuses with exit 3 when any `lean`/`lake` process not descended from an active queue lease is observed, with no bypass flag. On the live busy host, H1 was refused while two real unqueued processes were active (`lake env lean` at 19.9% CPU / 541 MiB RSS and `lean -o` at 114 MiB); both were visible in status with `[UNQUEUED]`. A real Init-only Lean probe was then run through L1: exit 0 in 1.006 s, axioms `[propext]`, one booking with child-held slot flock.
  - `COUNTEREXAMPLE` (legacy queue, replayed and repaired): against a copy of the legacy three-slot queue, an independent red-team audit established three defects: H1 admitted while both lights are held (T2), wrapper SIGTERM releasing H1 while its child lives and admitting a second H1 (T3), and H1 admitted while an unqueued `lean` is active (T4). The repaired queue blocks all three: T2 H1 rc = 3 with policy reason, T3 child killed and slot free, T4 H1 rc = 3 with `UNQUEUED_LEAN`. A parallel hardened keeper lane closes T3/T4 under a 1-heavy-plus-2-light policy and an optional unqueued bypass; the present queue is strictly tighter, closing T2 under the original "H1 overlaps at most one light" policy and removing the bypass.
  - `PROVED-CONDITIONAL` / residual `OPEN`: host-wide overload prevention is conditional on cooperative routing of heavy Lean builds into H1. The guard closes the deterministic T4 hole for work already visible at admission, but a direct launch after the admission scan cannot be prevented in user space (TOCTOU). Adoption is partial: the legacy queue has 26 bookings, of which only 4 are current-wave records (two H1 `sleep 8` placeholders and two light Lean runs), and the campaign's formalization and gate lanes booked zero of their Lean runs while live unqueued jobs were observed. Actual 4D SU(2) Wilson targets remain `OPEN`; no mathematical Wilson theorem is claimed.
- **Scope:** host scheduling and operational invariants on an 8-core / 16 GiB macOS host; harmless sleep/symlink regression plus one bounded real `import Init` Lean probe and live status snapshots. No heavy Mathlib or `lake build` job was launched; no other slot's process was killed.
- **Constants:** slots H1 = 1 heavy, L1 = 1 light, L2 = 1 light; total concurrent cap = 2; heavy-light overlap cap = 1; default nice = 5; default timeouts H1 = 900 s, lights = 120 s; refusal exit = 3; timeout exit = 124; signal exits = 130/143; regression 18 PASS / 0 FAIL; lab bookings 15 with max H1 = 1 and max total = 2; live probe wall = 1.006 s; live host 2 unqueued processes at refusal, one `lake env lean` at 541 MiB RSS and 19.9% CPU; stale lease ignored; legacy queue 26 bookings / 4 current-wave / 0 formalization-lane bookings.
- **Files:** `REPORT.md`, `CLAIM.md`, `leanq_w40.py`, `test_queue.py`, `queue_test.log`, `probe.lean`, `live_queue_run.log`, `status_before.log`, `audit_adoption.py`, `legacy_adoption.log`, `LEAN_QUEUE_W40.md`, `queue_state/BOOKINGS.jsonl`, `lab/` (isolated test copy), `queue_state/slots/`.
- **One-line public summary:** A repaired bounded Lean build queue enforces at most two concurrent jobs with H1 overlapping at most one light slot, keeps slot locks held across wrapper SIGKILL, refuses H1 while unqueued Lean work is active, and passes all 18 regression checks including the three legacy-queue counterexamples plus a live Lean probe.
- **Opening exploited:** the legacy three-slot flock queue claimed bounded heavy-build admission but had no coupled admission check, released its H1 lock when the wrapper died, and treated unqueued Lean processes as advisory; the independent red-team audit supplied three concrete counterexamples, and live wave activity showed unqueued Lean and gate processes running while all slots were free.
- **Ledger item moved:** C23-L4 moved from `OPEN` to `PROVED` for the queue-mediated bounded-admission, wrapper-failure, timeout, and admission-time unqueued-guard invariants, with the cooperative-routing condition and partial adoption flagged as the isolated residual gap; combines with the parallel hardened keeper lane (which independently closes wrapper-death and unqueued-admission defects) into a single operational closure. No C23 mathematical item and no actual-Wilson claim is touched.

## 1. Opening -> result -> ledger status change

- **Opening / seed:** legacy bounded queue policy: H1 exclusive heavy, L1 and L2 light, H1 may overlap at most one light; wrappers use exclusive flock per slot plus a status listing of `lean`/`lake` processes. Independent red-team produced T2 (H1 + L1 + L2 all alive together), T3 (wrapper SIGTERM released H1 while child stayed alive and second H1 admitted), T4 (H1 admitted while unqueued `lean` alive). Live adoption audit: 26 legacy bookings, 4 current-wave records, zero bookings by the campaign's formalization and kernel-gate lanes; live status snapshots showed real unqueued Lean processes while all slots were free, including a 541 MiB `lake env lean` job.
- **Result:** new `leanq_w40.py` with global admission mutex, coupled slot policy, child-inherited slot flock FD, signal-forwarding cleanup, unconditional H1 unqueued guard, timeout group kill, stale-lease reporting, and append-only bookings with epoch timestamps. Regression suite `test_queue.py`: 18 PASS / 0 FAIL (`queue_test.log`), covering T1/T2/T2b/T3/T3b/T4/T4b/T5/T6/T7/T8. Live run: H1 refused exit 3 on real unqueued processes; real Init-only Lean probe ran through L1 exit 0 in 1.006 s with `[propext]` (`live_queue_run.log`).
- **Ledger status change:** C23-L4 `OPEN -> PROVED` (queue-mediated invariant), `PROVED-CONDITIONAL` for host-wide overload prevention pending cooperative routing; minimal missing lemma isolated in Section 6. Actual-Wilson scope unchanged (`OPEN`).

## 2. Admission invariant: statement and proof

**Theorem (bounded admission).** For every interval of time during which all jobs are submitted through `leanq_w40.py`, the set of active slots satisfies: `H1 <= 1`, `H1 + L1 + L2 <= 2`, and `H1 + min(L1, L2) <= 1` when both lights are active (equivalently, H1 never overlaps two lights).

**Proof.**

1. *Serialized admission.* Every `run` acquires `queue_state/slots/GLOBAL.lock` exclusively before reading slot occupancy and holds it until after the slot flock is acquired, the lease is written, and the child is spawned with the inherited slot FD. Slot releases occur only by closing the flock FD (wrapper or last child). Therefore no two admissions can make decisions from the same stale occupancy state.
2. *Occupancy is ground truth.* `check_admission` computes `busy[s] = lock_held(s)` by attempting a nonblocking exclusive flock on each slot lock and releasing it on success. A slot is busy if and only if a live wrapper or inherited child holds its flock; stale leases without a lock read as free and never block.
3. *H1 rule.* H1 is refused if H1 is busy, if both L1 and L2 are busy, if any unqueued `lean`/`lake` process is observed, or if total busy count is already at least 2. If admitted, before admission H1 was idle, at most one light was busy (otherwise refused), and the total busy count was at most one (otherwise refused). After adding H1, exactly one heavy is active and total active is at most 2.
4. *Light rules.* L1 (respectively L2) is refused if its own slot is busy, if H1 and the other light are both busy, or if total busy count is at least 2. If admitted, either H1 is idle (so adding one light to at most one other light gives total at most 2), or H1 is busy and the other light is idle (giving H1 plus one light, total 2). Thus no light can create H1 plus two lights or total 3.
5. *Persistence.* The child receives the locked slot FD through `pass_fds` and holds it until exit. On normal exit the wrapper waits for the child, removes its own lease, unlocks the slot lock, and closes the FD. On SIGTERM/SIGINT the handler forwards the signal to the child process group and waits for termination before cleanup. On wrapper SIGKILL the OS closes the wrapper copies but the child copy keeps the flock held; the slot therefore remains busy and new admissions are refused until the child exits. This establishes all three inequalities in every interval. QED.

**Regression evidence.** `queue_test.log`: 18 PASS / 0 FAIL. The booking-interval sweep over 15 lab jobs gives `max_H1 = 1`, `max_total = 2`, `triple_instants = 0`, `h1_two_lights = 0`.

## 3. Legacy counterexamples and blocked replays

| Counterexample | Legacy behavior (red-team log) | Repaired queue behavior (`queue_test.log`) |
|---|---|---|
| T2: H1 while L1 and L2 held | all three PIDs alive together; H1 exit 0 | H1 exit 3, "both light slots are active", both light PIDs stay alive |
| T2b: L2 while H1 and L1 held | not separately tested | L2 exit 3, "H1 and L1 are active"; H1 plus one light had been allowed |
| T3: SIGTERM wrapper with live child | wrapper -15, child alive, status H1 free, second H1 exit 0 | wrapper exit 143, child dead, slot free, new H1 exit 0 |
| T3b: SIGKILL wrapper with live child | not separately tested | child alive holding inherited flock, H1 busy, second H1 exit 3; after child exit slot free (stale lease ignored), new H1 exit 0 |
| T4: unqueued `lean` active | H1 exit 0 while fake `lean` alive | H1 exit 3 `UNQUEUED_LEAN`; unqueued process untouched |
| T4b: queued `lean` in L1 | status listed but not enforced | classified `queued`, unqueued count 0, H1 exits 0 overlapping one light |

Positive controls: second H1 refused exit 3 in 0.08 s; L1 during H1 exit 0; wait behind H1 exit 0 in 4.14 s with `waited_for_slot = true`; timeout exit 124 in 1.12 s with grandchild dead; stale lease reported free and ignored; timeout/signal handlers reap children.

## 4. Live host check and adoption audit

- `status_before.log` at 00:58:51Z: slots free, 2 active Lean processes both `[UNQUEUED]`: `lean Test3.lean` (159 MiB, elapsed 09:26) and `lean -o C09Core.olean C09Core.lean` (114 MiB, elapsed 00:23, child of a gate script).
- `live_queue_run.log` at 00:59:58Z: H1 `run` refused exit 3: `UNQUEUED_LEAN: H1 refused while 2 unqueued lean/lake process(es) active; e.g. pid=1875 cpu=19.9% rss=541MiB .../lake env lean .../C21Formal.lean`. L1 then admitted the real Init-only `probe.lean`; `#print axioms` printed `[propext]`; booking exit 0, wall 1.006 s, child-held slot flock true. Status after: all slots free, 2 unqueued processes still reported, neither killed.
- `legacy_adoption.log` (read-only audit): legacy bookings 26 (H1 4, L1 17, L2 5); current-wave bookings 4 from one owner: 2 H1 `sleep 8` placeholders and 2 light Lean runs started in the same second. Formalization and gate lanes booked 0. Thus the legacy queue governed only a small minority of current Lean activity, and the live example shows why the queue-mediated claim must be conditional on routing.

## 5. Cross-thread synthesis and minimal missing lemma

- The parallel hardened keeper lane independently confirms wrapper-death and unqueued-admission fixes and adds foreign-lock interop and booking identifiers, but under a 1-heavy-plus-2-light cap and an optional unqueued override. Under that policy T2 is a documented policy change rather than a violation; under the original report policy ("H1 may overlap at most one light") T2 remains a counterexample. The present queue resolves both by enforcing total cap 2 and never bypassing the unqueued guard, while sharing the inherited-FD and signal-forwarding mechanisms.
- The gate-soundness counterexample from another lane shows that arbitrary Lean files and scripts cannot be assumed well-behaved or rare; repeated gate/probe runs therefore count toward host load and must be routed like any other Lean invocation. The queue treats any `lean`/`lake` process as visible load regardless of script provenance.
- **Minimal missing lemma for an unconditional host-wide guarantee:** "Every heavy Lean/Lake invocation is launched through H1, and no direct `lean`/`lake` process starts between the admission scan and child spawn." Proof fails at the second clause: the scan is a snapshot and a direct launch after it is outside the queue's control. Closing it requires an OS-level admission mechanism (wrapped PATH/shim for `lean`/`lake`, sandboxed launcher, or process-limit policy), not a cooperative Python wrapper. Until then the proved statement is the queue-mediated invariant plus admission-time blocking of already-visible unqueued work.

## 6. Reproduce

From the queue directory (pure Python 3 stdlib, plus the pinned Lean binary for the probe):

```sh
python3 leanq_w40.py status
python3 test_queue.py                 # ~32 s; writes queue_test.log; expects PASS=18 FAIL=0
python3 audit_adoption.py             # reads legacy bookings and snapshots; writes legacy_adoption.log
python3 leanq_w40.py run --slot L1 --owner probe --timeout 120 -- lean probe.lean
python3 leanq_w40.py run --slot H1 --owner heavy --timeout 900 -- lake env lean MyCore.lean
```

## 7. Labels and scope statement

Operational invariants of the queue are `PROVED` under the queue-mediated and inherited-FD semantics above and were exercised by an 18-check deterministic regression plus one real Lean probe. The legacy queue is refuted by explicit `COUNTEREXAMPLE` records replayed and blocked here. Host-wide overload prevention is `PROVED-CONDITIONAL` on cooperative routing; unqueued direct launches are detected at H1 admission but not prevented, and adoption is partial. No result is a mathematical theorem about 4D SU(2) Wilson theory; all actual-Wilson targets remain `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
