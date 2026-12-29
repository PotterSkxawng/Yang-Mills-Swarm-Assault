# Adversarial certification audit: bounded Lean queue under hostile tests and independent exact replay of headline constants

## Integrator card

- **Exact claims / labels:**
  1. `PROVED` (bounded operational, tested snapshot `leanq_w51.py` SHA-256 `0348ceb324a865c6f976107c03d6e40202af4d822cd194234b3bb8ce676914fc`): the hardened three-slot Lean/Lake queue enforces its core safety invariants under hostile bounded sleep/stand-in tests: second `H1` refused with exit 3; `H1+L1+L2` denied (`L2` exit 3 `heavy-plus-light-already-active`); `H1` denied while `L1+L2` are held (exit 3 `heavy-with-two-lights`); `SIGTERM` to the wrapper forwards to and kills the child, removes the lease, and admits the next `H1`; `SIGKILL` to the wrapper leaves the child alive but a forked keeper retains the slot lock so a second `H1` is refused until the child exits, after which the lease is cleaned and `H1` is admitted; the adversarial close-inherited-fd + `SIGKILL` bypass is blocked on this snapshot (second `H1` refused exit 3); deterministic unqueued `lean`/`lake` entries block `H1` and lights with exit 3; a symlink named `lean` is detected through `KERN_PROCARGS2` argv0.
  2. `COUNTEREXAMPLE / GAP` (static code path, same snapshot): when the process scan fails (`scan_failed=True`), `leanq_w51.py:530-532` sets `unqueued_count = 0`, and light-slot eligibility (`leanq_w51.py:364-369`) never checks `scan_failed` (only `H1` does at `357-358`). A light request can therefore be admitted while the unqueued `lean`/`lake` population is unknown, breaking the claimed "lights capped so queued + unqueued never exceed 2" on scan failure. Repair: add `if scan_failed: return False, "process-scan-failed"` before the light-slot capacity check.
  3. `ERRATUM` (policy vs code, same snapshot): `LEAN_QUEUE.md:13` states "default 900 s heavy, 120 s light"; `leanq_w51.py:836` defines a single `--timeout` default of 900 s for every slot (`L1`/`L2` included). Repair: set the default from `slot` (900 for `H1`, 120 for `L1`/`L2`) or correct the policy.
  4. `ERRATUM` (minor, same snapshot): `leanq_w51.py:27` documents "128+signal if the wrapper itself was signalled", but a wrapper `SIGTERM` whose child dies by `SIGTERM` (`rc=-15`) returns observed process exit code `241` (via `return -15` / `sys.exit(-15)`), not `143` (`128+15`). Repair: normalize negative child return codes to `128+sig`.
  5. `PROVED` (independent exact rational/interval replay, 74-row log: 70 PASS, 0 unexpected FAIL, 2 explicit errata, 1 harness adjudication, 1 info): all audited headline constants/identities reproduce within their stated scope, including `delta=exp(1/8192)-1`, `a_*=ln(1/delta)`, `log(7/delta)`, `log(3/delta)`, `r_min`, `M_inf` and `1/4097<M_inf<1/4096`, `sqrt(3)pi`, `Phi_MAC(c)`, `(2/137)/Phi_MAC(c)`, `x_crit`, `Phi_*(c)`, `x_*`, `G(1/450)`, `G(1/69)`, `G(1/4096)`, `G(1/4097)`, `G(1/4096)<a_*<G(1/4097)`, `psi_1`, `c_*=3pi^2/11`, all eight `Omega_crit` table entries and strict monotonicity, `2ln128/ln(63/32)`, `2ln548/ln(63/32)`, `x_B`, `x_B-a_*`, `M_eff(x_B)`, `M_eff-1`, `(M_eff-1)/e^{-5x_B/3}`, `x_0`, `X(a_*)-c`, `s_*`, `t_0..t_3`, `log(1/t_i)`, `varpi_max(1/2)`, `phi^2=phi+1`, `varpi_max(1)`, plus exact seam/polynomial/`beta^16`/area-16/Borel/Krawtchouk/integer certificates.
  6. `ERRATUM` (display precision): the certified replication report's 34-decimal `x_B = 9.0108526119211074515233484911863369...` (REPORT line 82) is below that report's own certified bracket lower endpoint `9.010852611921107451523348491186336939351...` (audit output line 63). Independent bisection gives certified prefix `9.0108526119211074515233484911863370035562`; correct 34-decimal rounding is `...3370`. The root and bracket survive; quote the bracket or `...3370035...`.
  7. `ERRATUM` (component count): the clean-room gate report line 9 and `logs/ci_report.log:3` print `theorems=1232 defs=464 audited_decls=1695`, but `1232+464=1696`; the sum of candidate `axiom_stats.total` is `1695`. Axiom-status totals (`1508+184+3=1695`) and the 40/40 compile result survive; one declaration-type count is off by one.
  8. `HARNESS ADJUDICATION`: two prior replay FAIL flags are false alarms - the "delta" check compared raw `exp(1/8192)` (omitting `-1`), and the exact identities `2c-1/4097=1/16781312` and `c-1/8194=1/33562624` are true in Q (exact `Fraction` arithmetic confirms; the earlier check used finite-precision `Decimal` equality). A third prior FAIL (`x_B`) is the real display erratum above.
- **Scope:** operational queue invariants and finite-algebra/certified-computation constants only. No claim here is an actual 4D SU(2) Wilson theorem; all actual-Wilson/mass-gap/Clay targets remain `OPEN`. Queue tests use bounded sleeps/symlink stand-ins and never launch a Lean/Mathlib build.
- **Constants:** queue snapshot SHA-256 `0348ceb324a865c6f976107c03d6e40202af4d822cd194234b3bb8ce676914fc`; earlier snapshot `7eacf3b01f423f771859d781c246fce7d31f2369eebc9e7814aa27fd5770b879` (had an fd-close bypass, fixed in current snapshot); interval engine scale `2^256`; `c=1/8192`; `delta=1.22077763383771076503519670405316965187570e-4`; `a_*=9.01085231150215730609079738967591757391476`; `x_B=9.0108526119211074515233484911863370035562...`; `x_crit=9.544279026589619467e-4`; `x_*=0.002711571818314234894`; `t_0..t_3=(0.000913242517134, 0.001828157641943, 0.003663036489346, 0.007353207196357)`.
- **Files:** `CLAIM.md`; `REPORT.md`; `replay_constants.py`; `replay.log`; `replay.json`; `replay_run.out`; `lab/leanq.py`; `lab/attack_leanq.py`; `lab/hard/leanq_w51.py`; `lab/hard/attack_leanq_w51.py`; `lab/hard/attack_triple.py`; `lab/hard/attack_w51_queue.log`; `lab/hard/attack_w51_queue.json`; `lab/hard/attack_triple.log`; `lab/hard/attack_triple.json`.
- **One-line public summary:** Hostile bounded tests confirm the hardened Lean queue blocks triple overlap, wrapper-kill lock loss (including the close-inherited-fd attack) and unqueued-process admission, while exposing a scan-failure light-slot gap and two documentation/exit-code errata; an independent exact rational/interval replay confirms 70 headline constants/identities and isolates two inherited display/count errata.
- **Opening exploited:** the hardened report bounded-queue claim ("crash safety even if the child closes its inherited fds", "symlink/renamed aliases detected", "lights capped so queued+unqueued never exceed 2") and the certified earlier working reports/report constant ledger (138-check exact dyadic interval audit and clean-room Lean gate counts).
- **Ledger item moved:** C23-L4 moves from unqualified operational `PROVED` to **PROVED for the tested core invariants with one explicit scan-failure light-slot gap (`COUNTEREXAMPLE / GAP` path) and two policy/code errata**; C23-L1 moves to **PROVED independent replay of the audited subset with two explicit inherited errata (`x_B` display, declaration-count arithmetic) and two prior FAILs adjudicated as harness bugs**. Actual-Wilson ledger rows remain `OPEN`.

---

## 1. Opening -> result -> ledger status

- **Opening/seed:** the report hardened queue claims heavy exclusivity (`H1` at most one), total queued bound 2, `H1` overlaps at most one light slot, crash safety even when the child closes its inherited lock fd, unqueued `lean`/`lake` refusal including symlink/renamed argv0 aliases, timeout group kill, stale-lease cleanup, and light-slot capping of queued+unqueued jobs. Separately, the earlier working reports/report constant ledger is certified by a 138-check exact dyadic interval audit and a 40-core clean-room gate whose printed counts and values are inherited by the campaign's 34/34 replay claim.
- **Result:** (A) Bounded adversarial tests against snapshot `0348ceb3...` confirm the core safety invariants (refusal, triple denial, heavy-with-two-lights denial, wrapper `SIGTERM` child kill, wrapper `SIGKILL` lock retention, fd-close + `SIGKILL` attack refused, unqueued scan-seam refusal, symlink argv0 detection). One static scan-failure gap in light-slot capping and two policy/exit-code errata are exposed. (B) A separately written `2^256` dyadic interval engine + exact `Fraction` replay yields 70 PASS, 0 unexpected FAIL, and certifies two explicit inherited errata (`x_B` 34-digit quote, `1232+464=1696 != 1695`); two old FAIL flags are adjudicated harness bugs.
- **Ledger status change:** C23-L4 → **PROVED (tested operational invariants) + COUNTEREXAMPLE/GAP (scan-failure light admission path) + ERRATA (timeout default, signal exit code)**; C23-L1 → **PROVED (70 exact/interval checks) + ERRATA (x_B last-digit display; gate component count) + HARNESS ADJUDICATION (2 false FAILs)**. Actual 4D SU(2) Wilson claims remain `OPEN`.

---

## 2. C23-L4 hostile queue audit

### 2.1 What was tested and how

All queue tests ran against byte-identical copies of the hardened queue (`leanq_w51.py`) in an isolated state directory, using only bounded `/bin/sleep`, `/usr/bin/true`, and `/bin/sleep` symlink stand-ins (no Lean/lake/Mathlib build launched). Isolated invariant tests used the implementation's documented deterministic process-scan seam (`LEANQ_W51_SCAN_JSON`, `leanq_w51.py:149`) with an empty process list, because unrelated host processes otherwise block `H1`; a separate real-scan test exercised `libproc`/`KERN_PROCARGS2` without the seam.

### 2.2 Core invariants that survive (snapshot `0348ceb3...`)

| Test | Observation | Verdict |
|---|---|---|
| Busy `H1` refusal | second `H1` while `H1` held → rc 3, stderr `BUSY: slot H1 refused (slot-busy); no overload` | PASS |
| Triple overlap denial | `H1`+`L1` held, `L2` request → rc 3 `heavy-plus-light-already-active`; leases `{H1:true,L1:true,L2:false}`; status `active_queued_jobs: 2 (heavy=1 lights=1)`, `queued_invariant_ok: True` | PASS |
| `H1` with two lights | `L1`+`L2` held, `H1` request → rc 3 `heavy-with-two-lights`; leases `{H1:false,L1:true,L2:true}` | PASS |
| Wrapper `SIGTERM` | child killed (`alive_after_1s=False`), lease removed, next `H1` rc 0; observed wrapper exit code `241` (see erratum) | PASS (child killed) / ERRATUM (code) |
| Wrapper `SIGKILL` | child alive; second `H1` rc 3 `slot-busy` while child lives; after child exits, next `H1` rc 0 and lease removed (`orphaned` keeper cleanup) | PASS |
| Close-inherited-fd + `SIGKILL` | child closes fds 3-30, wrapper `SIGKILL`; child alive; second `H1` rc 3 in 0.10 s, `alive_during=True` | PASS (bypass blocked) |
| Deterministic unqueued scan seam | two unqueued `lean`/`lake` procs → `H1` rc 3 `unqueued-lean-or-lake-active:2`; `L1` rc 3 (total cap) | PASS |
| Symlink named `lean` → `/bin/sleep` | real-scan status lists the fake pid as unqueued `lean`/`lake` via `KERN_PROCARGS2` argv0 | PASS |

Historical note: the earlier snapshot `7eacf3b0...` failed the close-inherited-fd + `SIGKILL` test (second `H1` rc 0 in 1.02 s while the first child stayed alive) and did not detect the symlink named `lean`. The current snapshot `0348ceb3...` fixes both; those are no longer counterexamples.

### 2.3 Findings that remain (line-locked to snapshot `0348ceb3...`)

1. **`COUNTEREXAMPLE / GAP` - light slots admit under scan failure.** In `leanq_w51.py`, `scan_failed=True` triggers `if scan_failed: qprocs, unq = [], []; unqueued_count = 0` at lines 530-532; `eligibility` refuses `H1` on `scan_failed` at lines 357-358, but its light-slot branch (lines 364-369) tests only `unqueued_count + heavy + lights >= MAX_TOTAL`, with `unqueued_count` forced to 0. Thus if both libproc and `ps` scans fail, `L1`/`L2` can be admitted with an unknown unqueued `lean`/`lake` population, violating the claimed "queued + unqueued never exceed 2" bound. Minimal repair: in `eligibility`, reject lights when `scan_failed` is true (or make `scan_failed` force `unqueued_count = MAX_TOTAL`).
2. **`ERRATUM` - light default timeout mismatch.** `LEAN_QUEUE.md:13` states "default 900 s heavy, 120 s light". `leanq_w51.py:836` defines one parser default `--timeout` = 900 s for all slots; `args.timeout` is used unchanged at line 669. `L1`/`L2` therefore default to 900 s, not 120 s. Repair: make the default slot-dependent or correct the policy.
3. **`ERRATUM` - wrapper signal exit code.** `leanq_w51.py:27` documents "128+signal if the wrapper itself was signalled". A wrapper receiving `SIGTERM` whose child dies by `SIGTERM` has `rc = -15`; `cmd_run` returns `-15` (line 744), and the observed process exit code is `241` (`256-15`), not `143` (`128+15`). Repair: when `stop_state["sig"]` is set, normalize any negative `rc` to `128 + sig` before returning.
4. **Residual cooperative/TOCTOU limitation (disclosed in policy):** the unqueued guard is a point-in-time scan before `Popen`; host load at test time was `79-136` on 8 cores/16 GiB with real unqueued `lean` processes observed, and the queue correctly refused `H1` while they ran. Host-wide non-overload remains conditional on every heavy builder using the queue; the queue is not itself an enforcement layer.

---

## 3. C23-L1 independent exact replay

### 3.1 Method (independent engine)

`replay_constants.py` is pure Python 3 stdlib and does not import any seed/author code. Intervals use integer endpoints scaled by `S = 2^256` with outward rounding (floor for lower, ceil for upper); `exp` uses range reduction and Taylor sum with geometric tail; `ln` uses the atanh series with explicit geometric remainder and a separately certified `ln 2`; `sqrt` uses integer `isqrt`; `pi` uses Machin/alternating arctan with explicit remainder; `theta3`, `theta_free`, `F`, `Phi_MAC`, `Phi_*`, `G` and FVC thresholds are interval-composed with explicit monotone tails; roots use bisection with strict rational sign invariants at both endpoints. All PASS/FAIL decisions are exact integer/Fraction comparisons; the displayed decimal brackets in `replay.log` are diagnostics only.

### 3.2 Result

`replay.log`: `SUMMARY: checks=74 PASS=70 FAIL_OR_ERRATUM=2 elapsed_s=21.2`.

- **Exact `Fraction` identities (all PASS):** `2c-1/4097=1/16781312`; `c-1/8194=1/33562624`; `W_actual(2,4,6,8,10)=(47,1535,7439,20831,44783)`; `R_w(2)=1`, `R_w(4)=65`, `16R_w(4)=1040`; `W_actual-16R_w=72n^2-200n+143=72(n-25/18)^2+37/9` for `n=0..24`; raw union `(2n-1)^4-(2n-4)^4=W_dd(n)` for `n=2..8` with `81!=47` at `n=2`; `beta^16` split `-4103867/11415217766400+161/2717908992=-3427667/11415217766400`; area-16 `7160/32768+3136/8192+6272/2048=15007/4096`; Borel cumulative `-8350288`/`-8372560`; Krawtchouk weighted trace `1040`; all six integer certificates `4097^2*2^65<63^15`, `4097^2*2^60>63^14`, `2^89<63^15`, `2^84>63^14`, `4097*2^70<63^15`, `4097*2^30>63^7`; `(1/16)^4=1/65536!=1/16384`.
- **Certified interval/root constants (all PASS within quoted digits):** `delta`, `a_*`, `log(7/delta)`, `log(3/delta)`, `r_min`, `M_inf`, `1/4097<M_inf<1/4096`, `sqrt(3)pi`, `Phi_MAC(c)`, `(2/137)/Phi_MAC(c)`, `x_crit`, `Phi_*(c)`, `x_*`, `G(1/450)`, `G(1/69)`, `G(1/4096)`, `G(1/4097)`, `G(1/4096)<a_*<G(1/4097)`, `psi_1`, `psi_1>1/4097`, `c_*`, `c_*>2`, all eight `Omega_crit(beta)` values with strict monotonicity, `2ln128/ln(63/32)`, `2ln548/ln(63/32)`, `x_B` certified prefix 40 digits, `x_B-a_*`, `M_eff(x_B)`, `M_eff-1`, `(M_eff-1)/e^{-5x_B/3}`, `x_0`, `X(a_*)-c`, `s_*`, `t_0..t_3`, `log(1/t_i)`, `varpi_max(1/2)`, `phi^2=phi+1`, `varpi_max(1)`.

### 3.3 Errata and adjudications

1. **`ERRATUM` - `x_B` display over-precision.** The certified replication report line 82 prints `x_B = 9.0108526119211074515233484911863369...`. The report's own audit output line 63 gives the certified bracket `[9.010852611921107451523348491186336939351..., 9.010852611921107451523348491186337016388...]`; the printed 34-decimal value `...3369` is `3.94e-35` below the bracket's lower endpoint and is excluded by the report's own certificate. Independent bisection to width `<1e-45` gives the 40-digit certified prefix `9.0108526119211074515233484911863370035562`; correct 34-decimal rounding is `9.0108526119211074515233484911863370`. The root, bracket, and all downstream constants (`x_B-a_*`, `M_eff`, `x_0`, `s_*`, `(M_eff-1)/e^{-5x_B/3}`) survive. Recommendation: quote at most 30 decimals (`9.010852611921107451523348491186...`) or the bracket endpoints.
2. **`ERRATUM` - clean-room gate declaration count.** The gate report line 9 and `logs/ci_report.log:3` print `theorems=1232 defs=464 audited_decls=1695`; `1232+464=1696`, while summing candidate `axiom_stats.total` gives `1695`. The axiom-status split (`1508 standard + 184 none + 3 nonstandard = 1695`), 40/40 compilation, and all per-declaration axiom results are consistent; one of the theorem/def counters is off by one (or one declaration is collapsed/unclassified). Correct the component count or name the excluded declaration.
3. **`HARNESS ADJUDICATION` - two prior FAIL flags are not source errors.** (i) `delta=exp(1/8192)-1` prior FAIL compared the raw `exp(1/8192)` interval `1.000122077...` without subtracting 1; `delta` is `1.22077763383771076503519670405316965187570e-4` and PASSes independently. (ii) `2c-1/4097=1/16781312` and `c-1/8194=1/33562624` are exact rational truths; the prior checker used finite-precision `Decimal` equality instead of exact `Fraction` equality. All four previously flagged constants survive; only the `x_B` print needs correction.
4. **Scope note on the interval-engine counterexample.** A concurrent certification lane reports an exact rational counterexample at `x=1/10000` to the unconditional soundness of the seed `theta3_iv`/`theta_free_iv` branch (`nmax=500` truncation without a tail) and a sound-domain guard `x.lo >= 1/999`; the structural code defect and guard are consistent with this audit's line reading, and all 138 audit calls lie at `x >= 1/40`. This report's own 70 checks are independent of that engine and do not rely on the unsound branch.

---

## 4. Reproduction

From the lane directory (pure Python 3 stdlib, no network, no third-party packages):

```sh
python3 replay_constants.py                 # writes replay.log / replay.json; ~21 s
cd lab/hard
python3 attack_leanq_w51.py                 # hostile queue suite; writes attack_w51_queue.{log,json}
python3 attack_triple.py                    # long-holder triple/two-light invariant tests; writes attack_triple.{log,json}
```

No Lean/Lake/Mathlib build is launched by any reproducer in this lane; all queue jobs are bounded sleeps/true/symlink stand-ins.

## 5. Final labels

- `PROVED` (tested operational): hardened queue snapshot `0348ceb3...` core invariants (busy refusal, triple/light-cap denial, wrapper `SIGTERM` child kill, wrapper `SIGKILL` keeper lock retention, close-inherited-fd bypass blocked, deterministic unqueued refusal, symlink argv0 detection).
- `COUNTEREXAMPLE / GAP`: scan-failure light-slot admission path (`leanq_w51.py:530-532` + `364-369`).
- `ERRATUM`: light-slot default timeout 900 vs policy 120 (`LEAN_QUEUE.md:13` vs `leanq_w51.py:836`); wrapper signal exit code 241 vs documented 128+signal (`leanq_w51.py:27`); `x_B` 34-digit display (`...3369` -> `...3370`); gate declaration count `1232+464=1696 != 1695`.
- `PROVED` (independent certified computation): 70/70 applicable exact/interval checks in `replay.log`; two prior FAILs adjudicated harness bugs.
- `OPEN`: actual 4D SU(2) Wilson theorem, mass gap, continuum, Clay; host-wide non-overload remains conditional on adoption of the queue by all heavy builders.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
