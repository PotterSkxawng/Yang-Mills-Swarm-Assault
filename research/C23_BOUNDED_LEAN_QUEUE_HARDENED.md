# Hardened Bounded Lean/Lake Build Queue: Closing Triple-Overlap, Wrapper-Death, and Unqueued-Build Holes

## Integrator card

- **Exact claims / labels:**
  1. **PROVED (operational, 50/50 stress checks):** the pure-stdlib bounded queue `leanq_w51.py` enforces one heavy slot `H1`, two light slots `L1`/`L2`, invariant `heavy<=1`, `total<=2`, and `heavy => lights<=1` (H1 never overlaps both lights). A 14-request concurrent stampede produced 14 logged decisions (2 admits, 12 refusals), exactly 2 bookings, and booking-interval sampling confirmed the invariant with no H1 overlap. Busy/blocked requests refuse immediately with exit 3 unless `--wait` is given; `--wait` logged a wait decision and ran after release; timeout returned 124 and killed the grandchild process group; stale leases were shown free, cleaned, and reusable.
  2. **PROVED (mechanism, crash-safe slot lock):** the job child inherits the per-slot flock fd (`pass_fds`) **and** a forked lock keeper holds a duplicate of the same flock until the wrapper closes its control pipe and the job pid exits. SIGTERM to the wrapper killed the job group and freed the slot. SIGKILL to the wrapper left the child running while a second H1 was refused (`slot-busy`). Even when the child closed all inherited fds (3..30) before wrapper SIGKILL, the keeper kept the slot locked, refused the second H1, wrote an orphan booking (`orphaned: true, exit: null`) after the child exited, and only then admitted H1.
  3. **PROVED (mechanism, unqueued-process admission guard):** on macOS the queue scans `lean`/`lake` processes via native `libproc` executable path plus `KERN_PROCARGS2` argv[0] (fallback `ps` elsewhere), excluding queued job trees by lease `child_pid`/`pgid` and descendant closure. While an unqueued `lean` (including a compiled sleeper named `lean` and a symlink alias named `lean` -> `/bin/sleep`) was live, H1 was refused with `unqueued-lean-or-lake-active:N`. With one unqueued process, one light was allowed and the second light refused (`total-cap-2-with-unqueued:1`); after unqueued cleared, H1 was admitted alongside one active light. Two real pinned Lean 4.37.0-rc2 jobs ran concurrently under H1 and L1, both exit 0 with `#print axioms` reporting no axioms, while a second H1 and a light L2 were refused.
  4. **PROVED-CONDITIONAL / residual OPEN (host-wide enforcement):** host-wide prevention is conditional on all heavy builders routing through the queue. The queue is cooperative: it cannot preempt or stop an out-of-band `lean`/`lake` invocation after admission. Live snapshots during the wave observed 1-4 unqueued `lean` processes and host load averages up to 161-318 on 8 cores / 16 GiB. Static audit found the seed clean-room gate `lean_ci.py` defaults to `--jobs 4` with `ThreadPoolExecutor(max_workers=args.jobs)` and no queue integration. The legacy queue has 70 bookings (H1=4: 2 smoke + 2 non-smoke; L1=61; L2=5; 44 from current-wave owners), including two light-slot jobs over 60 s (121.309 s and 121.085 s, both timed out) - a heavy-on-light misclassification. Duplicate hardened queues exist in two other current-wave lanes; one canonical queue plus an adoption shim is required.
- **Scope:** host operational scheduling and Lean build governance only. No mathematical theorem, kernel-proof, or actual 4D SU(2) Wilson / mass-gap / continuum claim is made or modified. No `sorry`/axiom status of any Lean module is changed.
- **Constants:** host 8 logical CPUs / 16.0 GiB; slots `H1=1` heavy, `L1=1`, `L2=1` light; max total queued jobs `2`; heavy may overlap at most `1` light; default timeouts H1 `900 s`, lights `120 s`; `nice 5`; signal escalation grace `2.0 s`; pinned toolchain `leanprover/lean4:v4.37.0-rc2`; stress suite `PASS=50 FAIL=0`; legacy queue `70` bookings, `2` light-slot jobs `>60 s`; static scan `528` agent directories, `33` containing `.lean` files, `17` referencing a queue or queue board; current queue SHA-256 `0348ceb324a865c6f976107c03d6e40202af4d822cd194234b3bb8ce676914fc`.
- **Files:** `leanq_w51.py` (hardened queue), `stress_test.py` (`stress.log`, `stress_results.json`, 50 PASS / 0 FAIL), `probe.lean` (Init-only kernel probe), `host_audit.py` (`audit.log`, `audit.json`), `LEAN_QUEUE.md` (policy/invariants/residual), `BOOKINGS.jsonl`, `DECISIONS.jsonl` (audit trails).
- **One-line public summary:** A hardened stdlib Lean/Lake build queue closes the triple-overlap, wrapper-death orphan and unqueued-build holes - 50/50 stress checks pass with real pinned Lean jobs - while host-wide overload prevention remains conditional on adoption because direct out-of-band `lean` launches are only detected, not preempted.
- **Opening exploited:** the prior-wave bounded-queue policy and its adversarial red-team findings (T2: H1 ran with both L1 and L2; T3: wrapper SIGTERM released the flock while the setsid child kept running and a second H1 was admitted; T4: an unqueued `lean` did not block H1), plus the seed clean-room gate's unqueued `--jobs 4` parallel `lean -o` path and live host overload from unqueued direct `lean` invocations.
- **Ledger item moved:** bounded Lean build queue / concurrent heavy-build overload prevention - moved from **OPEN with known counterexamples** to **PROVED-CONDITIONAL (queue mechanism PROVED by 50/50 stress checks and construction; host-wide prevention OPEN on the adoption/enforcement lemma)**. Minimal missing lemma: *every heavy `lean`/`lake` invocation is admitted through the canonical queue* - not provable inside the queue; requires a PATH shim or CI wrapper around direct invocations and retiring duplicate queues.

---

## 1. Opening -> result -> ledger status change

- **Opening/seed exploited:** the prior bounded queue published a three-slot `fcntl.flock` semaphore (H1/L1/L2) with a smoke test, but the prior-wave adversarial log recorded three concrete violations: (T2) H1 + L1 + L2 ran together despite the "H1 may overlap at most one light" rule; (T3) SIGTERM to the wrapper released the H1 flock while its child kept running, admitting a second H1 over a live job; (T4) an unqueued `lean` did not block H1 admission. The queue also read the whole process table via `ps` on every call (4-21 s wall under load) and never detected argv0 aliases.
- **Result:** `leanq_w51.py` adds a global admission gate over per-slot leases, the coupled invariant `heavy<=1, total<=2, heavy => lights<=1`, a forked lock keeper plus `pass_fds` inheritance for wrapper-death safety, signal forwarding with 2 s SIGKILL escalation, native `libproc` + `KERN_PROCARGS2` argv0 process scanning, unqueued admission guard for H1 and total cap for lights, orphan booking by the keeper, and microsecond booking timestamps for interval checks. `stress_test.py` passes **50/50** checks (0 FAIL), including two real pinned Lean jobs overlapping under H1+L1.
- **Ledger status change:** queue item moved from OPEN/counterexample state to **PROVED-CONDITIONAL** (operational queue invariants PROVED; host-wide prevention OPEN pending adoption). No mathematical ledger item or actual-Wilson claim is affected.

## 2. Invariant lemmas and implementation

| Lemma | Statement | Mechanism | Evidence |
|---|---|---|---|
| L4a | At most one H1 job runs at a time. | Global gate mutex (`gate.lock`) + per-slot `flock` on `slots/H1.lock`; lease written atomically under gate. | T1 second H1 rc=3 `slot-busy`; T2; T8 interval check; T3b/T3c refused while orphan alive. |
| L4b | Total queued jobs ≤2; H1 overlaps ≤1 light. | Under gate, eligibility counts active leases by flock liveness: H1 refused if 2 lights active; L1/L2 refused if H1 already overlaps one light; stale leases without held flock removed. | T1 L2 refused `heavy-plus-light-already-active` while H1+L1; T2 H1 refused `heavy-with-two-lights` while L1+L2; T8 invariant. |
| L4c | Wrapper death cannot release a live job's slot, even if the child closes inherited fds. | Child inherits slot fd (`pass_fds`); forked keeper holds duplicate flock; control pipe EOF tells keeper wrapper is gone; keeper waits until child pid gone, cleans lease, appends orphan booking. Wrapper traps SIGTERM/SIGINT/SIGHUP, forwards to job group, escalates SIGKILL after 2 s. | T3 SIGTERM wrapper rc=241, child dead, next H1 rc=0; T3b SIGKILL wrapper child alive, next H1 rc=3; T3c fd-close+SIGKILL next H1 rc=3, orphan booking written, then H1 rc=0. |
| L4d | H1 is not admitted while an unqueued `lean`/`lake` is active; total lean-like jobs ≤2. | Native `libproc` path + `KERN_PROCARGS2` argv0 scan (symlink alias detected); queued descendants excluded via lease `child_pid`/`pgid`; H1 refuses `unqueued-lean-or-lake-active:N`; one unqueued permits at most one light. | T4a live compiled sleeper named `lean`: rc=3, status lists its pid, `host_clean: False`; T4b deterministic 1→refuse/allow/refuse→clear→H1 admit with light active; T4c symlink alias rc=3. |
| L4e | Timeout kills full job tree; stale leases recover; `--wait` queues. | Process-group SIGTERM then 2 s SIGKILL; timeout rc=124; lease liveness by flock; `--wait` polls, logs wait decision then admit/refuse. | T6 rc=124, grandchild dead; T7 stale L2 lease cleaned and L2 runs; T5 wait decision logged, second not admitted while held, then rc=0 `waited_for_slot: true`. |

The native scanner uses `proc_listallpids`/`proc_pidpath`/`proc_pidinfo` plus `sysctl(KERN_PROCARGS2)`; `status` dropped from 15-21 s wall (full `ps`, 0.06 s CPU) to sub-second native scan when unloaded. `LEANQ_W51_SCAN_JSON` is a deterministic test-only seam; production never sets it.

## 3. Stress-test transcript (real pinned Lean + bounded stand-ins)

Command: `python3 stress_test.py` from the lane directory (isolated state under `lab/state_main`; pinned `leanprover--lean4---v4.37.0-rc2/bin/lean`; T4a/T4c use the real native scanner, other tests use the empty scan seam so live external builds do not perturb deterministic expectations). Result `SUMMARY: PASS=50 FAIL=0` (`stress.log`, `stress_results.json`).

- T1 real Lean: H1 job `lean probe.lean` exit 0 with axioms `[]`; second H1 rc=3 `slot-busy`; L1 real Lean job exit 0 with axioms `[]` while H1 alive; L2 rc=3 `heavy-plus-light-already-active`.
- T2: L1+L2 held -> H1 rc=3 `heavy-with-two-lights`.
- T3: wrapper SIGTERM -> wrapper rc=241, child dead, booking `signaled: 15`, slot reusable.
- T3b: wrapper SIGKILL -> child alive, H1 rc=3 `slot-busy`, H1 admitted after child death, lease cleaned/orphan booking written.
- T3c: child closes fds 3..30 + wrapper SIGKILL -> child alive, H1 rc=3 `slot-busy`, after child death keeper orphan booking written and H1 rc=0.
- T4a/T4c: live unqueued compiled `lean` sleeper and symlink alias both refused H1; status lists the unqueued pid and `host_clean: False`.
- T4b: one synthetic unqueued -> H1 refused (`:1`), L1 admitted, L2 refused `total-cap-2-with-unqueued:1`; unqueued cleared -> H1 admitted with L1 still active.
- T5: `--wait` logs wait, stays unadmitted while H1 held, then rc=0, `waited_for_slot: true`.
- T6: timeout 1 s -> rc=124, booking `timed_out: true`, grandchild dead.
- T7: stale lease without flock -> L2 free, `stale_leases_cleaned: L2`, file removed, L2 rc=0.
- T8: 14 simultaneous requests (6 H1, 4 L1, 4 L2) -> decisions=14, admits=2, refusals=12, bookings=2, interval invariant true, no two H1 overlap.

Production queue smoke: `leanq_w51.py run --slot H1 --owner ... -- lean probe.lean` exit 0, 23.872 s wall under host load, axioms none (`BOOKINGS.jsonl`). Host audit probe later admitted exit 0 when host had 0 unqueued processes (`audit.log`, 04:25:41Z, load 11.8/59.7/67.8); earlier snapshots showed 1-4 unqueued `lean` processes and load 161-318.

## 4. Host and adoption audit (`audit.log`, `audit.json`)

- **Live host:** 8 CPUs / 16 GiB. At 04:16:52Z loadavg 318.40/184.30/90.32 with 3 unqueued `lean` processes; at 04:23:44Z loadavg 26.35/82.84/76.05 with 0 unqueued; at 04:25:41Z loadavg 11.84/59.67/67.77 with 0 unqueued. Earlier status snapshots observed 4 unqueued `lean` (528 MiB RSS one) and 2-3 others; these are direct out-of-band builds not using any queue.
- **Legacy queue adoption:** 70 bookings total: by slot H1=4 (2 smoke holds/probes + 2 non-smoke), L1=61, L2=5; by owner includes 44 current-wave bookings (28, 8, 8 from three Lean lanes), plus 15 + 3 smoke/timeout + 4 prior-wave. Requests log has 2 intent lines. Light-slot jobs >60 s: two timeouts at 121.309 s and 121.085 s from two Lean lanes - both misclassified as light despite exceeding the 60 s heavy threshold. No active leases/locks at audit snapshot.
- **Static concurrency hazard:** `lean_ci.py` (seed clean-room gate) defaults `--jobs 4` and uses `ThreadPoolExecutor(max_workers=args.jobs)` around `lean -o` compiles; it has no queue integration and can spawn up to 4 concurrent `lean` processes, bypassing H1.
- **Current-wave Lean footprint:** 528 current-wave agent directories; 33 contain `.lean` files; 17 reference a queue/queue board (mostly CLAIM files); only three implement queues (this lane plus two duplicate hardened queues). Duplicate queue state and conflicting booking logs are an integration risk; the Chief/integrator should select one canonical queue and retire/redirect the others.

## 5. Residual obstruction and minimal missing lemma

- **Minimal missing lemma (adoption/enforcement):** every heavy `lean`/`lake` invocation is admitted through the canonical queue. This cannot be proved from inside a cooperative queue: an uncooperative process can launch `lean`/`lake` directly (the queue only detects it for future admissions; a just-launched unqueued process is a TOCTOU window before `Popen`). Closing it requires a PATH shim/wrapper (or CI harness change) that refuses or redirects direct `lean`/`lake` calls, plus fixing `lean_ci.py --jobs` to 1 or routing each `lean -o` through the queue.
- **Other residual limits:** a SIGKILL to both wrapper and keeper (or host crash) is outside the cooperative model; keeper holds lock until child pid disappears; no FIFO fairness for `--wait` (polling); light/heavy classification remains caller-declared (`--slot`) - the legacy log shows a 121 s compile on L1, so the canonical policy should require H1 for any job expected >60 s or >1 GiB RSS; OS-level CPU/memory cgroup limits are unavailable on macOS without external tooling.
- **Scope caution:** all queue results are host operational claims; no actual 4D SU(2) Wilson statement, no Clay problem, and no mathematical theorem is proved here.

## 6. Reproduction

```sh
python3 leanq_w51.py status        # slots, queued/unqueued lean/lake, host_clean
python3 leanq_w51.py check         # exit 0 iff queued invariant holds and no unqueued lean/lake
python3 stress_test.py             # 50 PASS / 0 FAIL; writes stress.log, stress_results.json
python3 host_audit.py              # writes audit.log, audit.json
python3 leanq_w51.py run --slot H1 --owner <id> --timeout 900 -- \
  ~/.elan/toolchains/leanprover--lean4---v4.37.0-rc2/bin/lean probe.lean
```

Pure Python 3 stdlib + macOS `libproc`/`sysctl` (fallback `ps`) + pinned Lean binary; no network, no third-party packages.

## 7. Labels and scope

- `PROVED` (operational, finite stress-test scope): invariants L4a-L4e of `leanq_w51.py` on the 50-check suite including real pinned Lean H1+L1 jobs; crash-safe keeper retention; native argv0 unqueued guard; timeout/wait/stale-lease behavior.
- `PROVED-CONDITIONAL`: host-wide prevention of concurrent heavy builds, conditional on all heavy builders using the canonical queue.
- `OPEN`: universal adoption/enforcement against direct out-of-band `lean`/`lake` launches; duplicate-queue consolidation; actual 4D SU(2) Wilson targets (untouched, outside scope).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
