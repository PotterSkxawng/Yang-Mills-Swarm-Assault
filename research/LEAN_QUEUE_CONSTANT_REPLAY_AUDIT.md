# Bounded Lean Build Queue and Exact Constant Replay: Adversarial Audit

## Integrator card

- **Exact claims / labels:**
  - `PROVED` (independent exact replay): 77/77 constant/arithmetic checks pass on an independent re-derivation of the seed certification and multi-defect constants (exact `Fraction` series enclosure for `delta`; 140-digit independent `Decimal` series/bisection for transcendental constants; exact `Fraction` identities), plus 19/19 exact combinatorial checks of the fractional Fano cover catalogue (64 vertices, GL(3,2) orbits 1/7/28/28, all 127 `K_S` values, S3 and S2 slice distributions). No source-constant error beyond the single display erratum below.
  - `ERRATUM` (display-only, line-locked): the seed exact-interval audit prints `x_B = 9.0108526119211074515233484911863369...`. Its own certified bracket is `[9.010852611921107451523348491186336939351, 9.010852611921107451523348491186337016388]`; the true root is `9.010852611921107451523348491186337003556...`, so the correctly rounded 34-decimal value is `9.0108526119211074515233484911863370` and the printed last digit `9` is wrong by `1.036 ulp` (`1.036e-34`). Value is otherwise correct to 33 decimal places; conclusions unchanged.
  - `COUNTEREXAMPLE` (public queue-exclusivity / overload-prevention claim): harmless-sleep tests on an unchanged copy of the three-slot flock queue show: (i) H1 is admitted concurrently with **both** L1 and L2 although the policy says heavy work may overlap at most one light slot; (ii) `SIGTERM` to the queue wrapper releases the flock while its `setsid` child keeps running, and a second H1 job is then admitted while the first H1 child is alive; (iii) an unqueued `lean`/`lake` process is reported by `status` but does not block H1 admission. Live host snapshots observed real unqueued `lean`/`lake env lean` jobs (up to 485 MiB RSS, >1 min; two simultaneously at one snapshot) while all queue slots were free, and all 26 real booking records contain zero actual Lean/lake builds booked under H1 (the only H1 bookings are two `sleep 8` placeholders).
  - **Qualified survival** (narrow cooperative use): second H1 refused with exit 3 in 0.08 s; L1 admitted while H1 held; `--wait` serializes (waited 4.18 s, `waited_for_slot=true`); timeout returns 124 in 1.12 s and kills the grandchild; stale lease without flock is shown as free.
  - `OPEN` (scope): replay covers the audited seed constants and catalogue only; no new-wave report was filed at launch and not every later claim was audited. No actual 4D SU(2) Wilson theorem is claimed; all actual-Wilson targets remain `OPEN`.
- **Scope:** finite exact arithmetic/combinatorial replay and operational scheduler tests only; sleep-only tests plus harmless process stand-ins, no heavy build launched by this audit.
- **Constants checked:** `c=1/8192`, `delta`, `a_*`, `log(7/delta)`, `log(3/delta)`, `r_min`, `M_inf`, `sqrt3*pi`, `Phi_MAC(c)`, `(2/137)/Phi_MAC(c)`, `x_crit`, `Phi_*(c)`, `x_*`, `G(1/450)`, `G(1/69)`, `G(1/4096)`, `G(1/4097)`, `psi_1`, `Omega_crit(0.21..10)`, `x_B`, `x_0`, `x_B-a_*`, `M_eff(x_B)`, `X(a_*)-c`, `s_*`, four FVC thresholds `t_0..t_3`, `eta_*`, `C_opt`, threshold ladder `P, r_13, r_23, r_1c, r_all`, non-uniform 875x gain, exact series/seam/tower identities, 64-vertex catalogue, 127-subset `K_S` table, S3 (5 bounded/2 blind) and S2 (20 bounded/11 blind) slices.
- **Files:** `REPORT.md`; `queue_redteam.py`, `queue_redteam.log`, `queue_redteam.out`, `queue_status_snapshot.txt`, `lab/` (unchanged queue-script copy and sandbox bookings); `verify_constants.py`, `l1_constants.log`; `verify_catalogue.py`, `l1_catalogue.log`.
- **One-line public summary:** The seed constants and the 64-cover finite-N frontier replay cleanly, with one last-digit display erratum; the bounded Lean queue works only for cooperative intra-tool use and is refuted as a global heavy-build exclusion mechanism by three reproducible counterexamples and live unqueued jobs.
- **Opening exploited:** the seed bounded-queue report and the seed exact-interval/multi-defect certification reports; both were self-reported and neither had independent adversarial replay of the queue invariants or the headline constants.
- **Ledger item moved:** bounded Lean build queue (C23-L4) from `OPEN` to **refuted as stated / repair required**; headline-constant verification (C23-L1) from `OPEN` to **audited set independently replayed with 1 display erratum**; feeds final certification verdict (C23-L8).

## Opening -> result -> ledger status

- **Opening/seed:** the only queue is a three-slot `fcntl.flock` wrapper (`H1` heavy, `L1`/`L2` light) whose policy says heavy work is exclusive and may overlap at most one light slot; the seed certification reports assert an exact interval audit and a complete 64-vertex fractional Fano cover catalogue for finite-N multi-defect thresholds.
- **Result:** independent exact replay reproduces all 77 constant/arithmetic checks and 19 combinatorial checks, catching one last-digit misprint in `x_B`. Adversarial queue tests expose real concurrency holes; live snapshots show the queue does not govern wave Lean activity.
- **Ledger change:** C23-L4: `OPEN -> COUNTEREXAMPLE` against the broad overload-prevention/exclusivity claim (narrow single-slot refusal survives; repairs named in §2.4). C23-L1: `OPEN -> verified with erratum E-X1-1` for the audited set; not a closure of "every new-wave claim" because new-wave claims were still landing during the audit.

## 1. Queue red-team (C23-L4)

### 1.1 Method

`queue_redteam.py` copies the unmodified queue script into an isolated `lab/` directory and runs only harmless bounded jobs (`sleep`, `true`, a shell grandchild, and a symlink named `lean` pointing to `/bin/sleep` as an unqueued-process stand-in). No real Lean/lake build was launched; all test processes are reaped. Log: `queue_redteam.log`; live real-host snapshots: `queue_status_snapshot.txt` and the 00:36:17Z rescan recorded in the report evidence.

### 1.2 Counterexamples (all reproducible in `queue_redteam.log`)

1. **H1 + L1 + L2 overlap (T2).** Hold `L1` and `L2` with 5 s sleeps, then run `H1` (`sleep 2`). PIDs for all three slots are alive simultaneously (`alive={'L1': True, 'L2': True, 'H1': True}`), and the H1 booking exits 0. The policy's "H1 may overlap at most one light slot" is unenforced: the code never coordinates H1 against L1/L2 counts.
2. **Wrapper death leaves an orphan holding the work while freeing the slot (T3).** Start one H1 child (`sh -c 'echo $$ > pid; sleep 15'`), then send `SIGTERM` to the queue wrapper only. Wrapper exits `-15`; first child stays alive (`True`); status immediately reports `slot H1: free`; stale lease file remains; a second H1 job is admitted (`rc=0`, overlap=`True`) while the first H1 child is still alive. Cause: no signal handler forwards termination to the child process group, and `finally` unlocks the flock when the wrapper dies; the child is in its own session via `setsid` and survives. Thus two H1 jobs can run concurrently after a benign wrapper kill.
3. **Unqueued processes are advisory only (T4 + live snapshots).** `status` lists a process named `lean` as `proc lean:`, but H1 admission does not check it: H1 `true` is admitted `rc=0` while the unqueued process is alive. On the real host during the test the status output already listed an unqueued `lake env lean <test file>` (RSS 485 MiB, elapsed 01:00) while all three slots were free. Earlier/later snapshots: `20:17:33Z lake env lean --version` (RSS 304 MiB, 00:50, all slots free); `00:36:17Z` two simultaneous unqueued jobs `lean <core file>` (RSS 296 MiB, 01:36) and `lean -o <core>.olean <core>.lean` (RSS 131 MiB, 00:44), all slots free.

### 1.3 Real booking census (26 records at 00:36Z)

- Booking lines 1-7 are queue smoke/timeout tests; 8-20 and 25-26 are light-slot `lean` runs by one user (including L1 jobs of 30.7 s, 59.3 s and a 121.3 s timeout); 23-24 are two light-slot `lean` runs (2.0 s and 2.6 s); 21-22 are the only H1 records ever, both `sleep 8` crosscheck placeholders, **not** Lean/lake builds.
- `REQUESTS.jsonl` has only two requests, both light-slot runs. Net: the queue exists, but no heavy Lean/lake job has ever been booked through H1, multiple concurrent unqueued Lean jobs run on the host, and at least one 121.3 s job ran under a light slot nominally for short probes.

### 1.4 Positive controls that survive

- T1: second H1 while H1 held -> exit 3 (`BUSY`), 0.08 s; L1 while H1 held -> exit 0, 0.15 s.
- T5: `--wait 10` behind a held H1 starts after release; exit 0, wall 4.18 s, `waited_for_slot=true`.
- T6: `--timeout 1` on `sh -c 'sleep 8 & echo $! > pid; wait'` returns 124 in 1.12 s and the grandchild is dead.
- T7: a lease JSON without a held flock is shown as `free`; the next admitted run overwrites it.

### 1.5 Repairs required before any overload claim

1. Enforce a global concurrency invariant: while H1 is held, refuse H1 if both light slots are held (or add a shared light-count semaphore so H1 + at most one light is admitted); add a regression test for T2.
2. Install `SIGTERM`/`SIGINT`/`SIGHUP` handlers that forward the signal to the child process group and wait before releasing the lock; alternatively keep the lock fd open in the child or use a supervisor process. Add a regression test for T3.
3. Refuse H1 admission when `status` finds any unqueued `lean`/`lake` process (or make the wrapper the sole launcher in `PATH`); otherwise the queue cannot ensure host-wide exclusivity. Add a regression test for T4.
4. Enforce light-slot limits (`import Init`/short timeout) or route longer single-file `lean` jobs through H1; currently classification is purely voluntary.
5. Until 1-3 are implemented and adopted, do not cite the queue as "preventing concurrent heavy-build overload"; cite only "cooperative per-slot mutual exclusion among jobs that use the wrapper and stay alive".

## 2. Independent exact replay (C23-L1)

### 2.1 Constants (77 PASS / 1 ERRATUM / 0 FAIL; `l1_constants.log`)

- Exact `Fraction` series enclosure for `delta=exp(1/8192)-1` gives `0.000122077763383771076503519670405316965187570132...`, matching the quoted `1.22077763383771076503519670405316965187570e-4` within 1 ulp.
- 140-digit independent `Decimal` replay (own Machin `pi`, `exp`, `ln`, theta series, bisection) matches the quoted values of `a_* = 9.01085231150215730609079738967591757391476`, `log(7/delta) = 10.9567624605574706`, `log(3/delta) = 10.1094646002`, `r_min = 0.9997558742755549`, `M_inf = 2.441108251027834869e-4` (and `1/4097 < M_inf < 1/4096`), `delta-c = 7.4508837e-9...`, `psi_1 = 2.441331735098713703e-4 > 1/4097`, all four `G(1/n)` values, all eight `Omega_crit` table entries (strictly increasing), `Phi_MAC(c) = 2.301490971685012296e-4`, `(2/137)/Phi_MAC(c) = 63.430794756`, `x_crit = 9.544279026589619467e-4`, `Phi_*(c) = 2.794252352322494794e-5`, `x_* = 0.002711571818314234894`, `x_0 = 0.486569500586318051125`, `x_B-a_* = 3.004189501454325511e-7`, `M_eff(x_B) = 1.000000300418995271209`, `X(a_*)-c = 3.667002078876753477318e-11`, `s_* = 2.12259895080548688`, and `t_0..t_3 = 0.000913242517134, 0.001828157641943, 0.003663036489346, 0.007353207196357`.
- Calibrated constants replay: `eta_* = 4.867364226e-4`, `C_opt = 2054.50004055`, `x_* = 2.7115718183e-3`; threshold ladder `P`, `r_13`, `r_23`, `r_1c`, `r_all` all match; the non-uniform example gives uniform threshold `7/800 = 8.75e-3`, multi-defect threshold `1/100000`, ratio exactly `875`.
- Exact rational checks pass: `2c-1/4097=1/16781312`, `c-1/8194=1/33562624`, `beta^16` split identity, area-16 distribution `15007/4096`, seam values `W_actual(2,4,6,8)=(47,1535,7439,20831)`, `R_w(2)=1, R_w(4)=65, 16R_w(4)=1040`, `W_actual-16R_w=72n^2-200n+143=72(n-25/18)^2+37/9`, `(2n-1)^4-(2n-4)^4=W_dd(n)` for `n=2..8` with `n=2: 81 != 47`, `(1/16)^4=1/65536 != 1/16384`, `c_*=3pi^2/11=2.691710291206188714 > 2`, `C_B*` identities, `K_1*=1/2` at `(2,0)`, and the dilation integer inequalities.
- **Erratum E-X1-1:** only `x_B`'s last printed digit fails a 1-ulp test: printed `...1863369...`, true `...186337003556...`, certified own bracket `[...186336939351, ...186337016388]`; correct 34-decimal rounding `...1863370`. See Integrator card.

### 2.2 Fractional Fano cover catalogue (19 PASS / 0 FAIL; `l1_catalogue.log`)

Independent active-set enumeration over all `C(14,7)=3432` subsets of the 14 constraints, exact `Fraction` Gaussian elimination, dedup and feasibility: exactly **64 vertices**, each with 7 independent active constraints; 4 `GL(3,2)` orbits of sizes `1, 7, 28, 28`, sums `7/8, 1, 5/4, 3/2`, weight patterns uniform `1/8` on 7 twists, cap `1/4` on a line-free 4-set, basis `1/2` on 3 independent twists, line+point `1/4` on a Fano line plus `1/2` outside. All 127 nonempty subsets match the 9-class `K_S` table with counts `7,21,7,28,28,7,21,7,1` and 35 blind/unbounded (singles, pairs, lines). S3 slice: 5 bounded + 2 blind, distribution `1x3/2, 2x1, 1x5/4, 1x7/8`. S2 slice: 20 bounded + 11 blind = 31, distribution `4x3/2, 4x5/4, 11x1, 1x7/8`; five inclusion-minimal bounded pairs `{1,2}:3/2, {1,3}:3/2, {2,3}:1, {2,5}:3/2, {3,5}:3/2` match.

### 2.3 Sibling-replay false alarms (adjudicated, not source errata)

A parallel in-progress replay log observed during the audit printed FAIL lines on `delta`, `a_*`, `Phi_MAC(c)`, `Phi_*(c)`, `x_crit`, `x_*`. They are harness defects, not source errors: (i) its `check_round` uses absolute tolerance `1/(2*10**digits)` mismatched to scientific-notation last-digit scales (e.g. digits=53 for a `1.22e-4` quote); (ii) its `ln_frac` returns `9.884426...` for `a_*` instead of independently verified `9.010852...`; (iii) its `lambda=1+2/n'` check evaluates `F(2*n',n')=1+2/n'` (false) instead of `(n'+2)/n'`; its `Phi_MAC` value `2.301505...e-4` disagrees with the independently verified `2.301490...e-4`. These FAIL entries must not be counted as errata.

### 2.4 Scope limits

- The seed interval engine's universal theta3 tail claim has a separately reported small-`x` counterexample (`x=1e-7`); our independent theta replay only evaluates `x >= 0.025` (all reported `Omega_crit` arguments and tower constants), where the tail is explicitly summed below `1e-128`; that defect does not touch the constants verified here.
- No new-wave report existed at launch; later claims were not all independently replayed here. Verification is of the audited seed set above, not a blanket guarantee for every future number.

## 3. Reproduce

```sh
python3 queue_redteam.py           # harmless sleep tests; writes queue_redteam.log
python3 verify_constants.py        # writes l1_constants.log; expects PASS=77 ERRATA=1 FAIL=0
python3 verify_catalogue.py        # writes l1_catalogue.log; expects PASS=19 FAIL=0
python3 <queue-script> status      # live status snapshot (read-only; see queue_status_snapshot.txt)
```

All scripts are pure Python 3 stdlib, deterministic, read-only outside their own directory, and launch no real Lean/lake build.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
