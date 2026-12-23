# report - Certified Computation 5: Reproducibility Runner and Check-Script Index

**Slot:** report (Certified Computation 5) · **Snapshot (UTC):** 2026-12-23T07:30:52Z · **System Python:** 3.9.6 (`/usr/bin/python3`)
**Scope:** cross-wave support tooling and audit of `the working archive*/`: report/script/log inventory, pure-stdlib AST import audit, report-reference consistency, log failure/traceback scan, and sandbox replay of eligible check scripts. **No mathematical claim about 4D SU(2) Wilson theory is made or checked here; all upstream mathematical claims remain with their slots and remain `OPEN` unless their own reports prove otherwise.**

All factual counts below are finite script observations (`PROVED` = reproducible finite static scan or sandbox replay check; replay pass-token counts are `NUMERICAL` observations). report is live, so counts are a timestamped snapshot; rerun the scripts for current numbers.

## 0. Deliverables in `the working archive`

- `index_w37.py` - pure-stdlib scanner: recursive inventory (depth ≤ 3, excluding `_scan`, `_pubcheck`, `_sandbox`, `.git`, `__pycache__`), AST audit of every `.py` (syntax, stdlib/local/cross-slot/third-party imports, network/shell-danger tokens, `__main__` guard, exact-arithmetic imports), report lint (accepted labels, TBD/skeleton, referenced local code/log files, `python3`/`bash` command targets), log audit (empty, traceback, PASS/FAIL tokens with `0 FAIL` discounting and failure examples), stable issue codes. Outputs `w37_index.json`, `w37_index.md`, `check_index.md`, `issues.md`.
- `repro_runner.py` - pure-stdlib sandbox runner: selects eligible check/test/verify/audit scripts (parse ok, stdlib + same-slot local imports only, no network or shell-danger tokens, slot ≤ 80 MB), copies the slot to a throw-away `the working archive*` directory with minimal env, executes `sys.executable <script>`, captures stdout/stderr to `runlogs/`, deletes the copy, and writes `run_summary.json/md`. Supports `--list`, `--slot`, `--script`, `--timeout`, `--limit`, `--offset`, `--append`. Original slots are never written.
- `make_findings.py`, `FINDINGS.md` - full rendered findings tables (all traceback logs, empty logs, fail logs, 30 sample missing references, 43 replay records).
- `tooling_tests.log` - both self-tests pass: `SELF-TEST PASS: synthetic fixture classification verified`; `SELF-TEST PASS: direct-run accept/reject, sandbox isolation, and summary verified`.
- `w37_index.json`, `w37_index.md`, `check_index.md`, `issues.md`, `runlogs/` (43 logs), `run_summary.json`, `run_summary.md`.

## 1. Snapshot totals (`PROVED`, finite scan 07:30:52Z)

| metric | value |
|---|---:|
| slots scanned / manifest slots | 430 / 430 |
| reports present / skeleton-placeholder | 429 / 10 |
| Python files (recursive) / check-like scripts | 2483 / 806 |
| slots with third-party non-stdlib imports | 10 |
| slots with cross-slot local helper imports | 36 |
| slots with at least one log/result file | 425 |
| log files inventoried | 1445 |
| logs with traceback/error pattern | 26 |
| logs with effective FAIL tokens (heuristic) | 19 |
| issue records (all codes) | 723 |

Issue codes: `check_script_without_companion_log=304`, `report_missing_files=161`, `cross_slot_local_dependency=142`, `empty_log=41`, `log_traceback=26`, `log_fail_tokens=12`, `third_party_dependency=11`, `skeleton_report=10`, `log_operational_fail_tokens=7`, `scripts_without_any_log_or_result=4`, `py_syntax_error=2`, `missing_report=1` (cancelled historical report), `report_missing_command_target=1`, `report_without_accepted_labels=1`. Manifest mismatch: only report (permanent integrator, no agent dir expected); report itself is the one extra dir not in `manifest.json`.

## 2. Non-stdlib and environment dependencies (`PROVED`, AST)

Third-party imports (not stdlib and not a local repo helper): 10 slots / 11 issues.

| slot | module(s) | script(s) |
|---|---|---|
| report | numpy, scipy | `check_env.py` |
| report | mpmath | `src/lib_char.py` |
| report | numpy | `zeros_test.py` |
| report | numpy | `test_numpy.py` |
| report | numpy | `src/probe2.py` |
| report | numpy | `checks.py`, `rstation_check.py` |
| report | sympy | `src/checksym.py` |
| report | sympy | `checksym.py` |
| report | numpy | `scratch2.py` |
| report | numpy | `replication/083/zeros_test.py` |

**Exposure:** report `checks.py` itself is not pure stdlib; report `check_env.py` tests the environment; report `src/constants_draft.py` is not parseable (see §3). report/194/204/337/367 have numpy/sympy helper/probe/scratch scripts; any claims resting only on those scripts are not reproducible on the system Python without those packages.

Cross-slot local helper imports: 36 slots / 142 issues. These scripts are pure Python but not self-contained within their slot; providers live in other agent slots (examples): report `z2_2p1d_certified` → `the working archive`; report/090/092/093 `bl_common`, `coarse_integral`, `eval_area_orbits` → earlier working reports src; report `seamlib` → report, `sn_v3` → report; report `run_mc` → report; report `core`/`ladder`/`pinned_family`/`sector2` → earlier working reports; report/222/223/224 → earlier working reports etc. The sandbox runner cannot replay these from a slot-only copy; they need either copying helpers or an explicit repo-path run.

## 3. Parse failures and report/command inconsistencies (`PROVED`, finite checks)

Two Python syntax errors on Python 3.9.6:

| slot | file | error |
|---|---|---|
| report | `src/constants_draft.py` | line 36: `def tan_series?` (stray non-code line) |
| report | `explore_closure.py` | line 135: `import sympy? no external. ...` (stray non-code line) |

Earlier in the wave report `concordance.py` failed with a PEP 701 f-string backslash on Python 3.9.6 and report `checks.py` had a syntax error; both were fixed/removed in the live slots by 07:30Z, illustrating snapshot volatility.

Report consistency: 161 report-to-artifact missing-reference issues (sample: report `submit_result.log`; report `tables/constants.csv`; report `combined_4d_intervals.py` / `logs/tail4d.log`; report `combined_4d_intervals.py`, `src/interval_rat.py`, `tables/full_spectrum_summary.csv`; report `src/interval_rat.py`, `src/z2_2p1d_certified.py`; report and report `verify.py`; report `logs/cert_alpha.log`; report/077 `check_pair.py`, `referee_pair.py`; report/088/089/090 CSV/log references). Some may be planned public destinations, renamed files, or reports written ahead of code; these are reproducibly flagged for the owning slot to fix. One command target absent: report `python3 report.py`. 304 check-like scripts have no companion log/result whose filename contains the script stem (heuristic; differently named logs can hide this). 4 slots have Python scripts but no log/result at all; 1 filled report lacks any accepted label token.

## 4. Log failures and tracebacks (`PROVED` scan; `NUMERICAL` replay where run)

**26 logs contain traceback/error patterns.** Examples (full list in `FINDINGS.md` §3.1): report `full_K20.log` `OSError: [Errno 28] No space left on device`; report `progress.log` `IndexError: list index out of range`; report `scan_a.log` `ValueError: math domain error`; report `logs/verify_run.out` `AssertionError: B: stored tail lower above B upper bound`; report `checks.log` `NameError: name 'diff' is not defined`; report `logs/z2_lamD.log` `ZeroDivisionError`; report `ising_kappa*.log` `ValueError: not SPD` (3 files); report `logs/w36118_reduced_product_m1-4.log` `FileNotFoundError` absolute cache path; report `explore.log` `AttributeError: 'int' object has no attribute 'bit_count'` (Python <3.10); report `bl_*.log` `AssertionError: ('not weighted-selfadjoint', ..., 30369.282079787914, 30369.282079787918)` (≈1e-12 relative float discrepancy at magnitude 3e4); report `balaban1982.log` `urllib.error.HTTPError: HTTP Error 429`; report sibling logs `FileNotFoundError` and `OverflowError`. Many are early/debug/scratch logs or stale runs; each owning slot should either mark them as superseded debug logs or fix the reproducible failure. Do not read a traceback log as a mathematical refutation or a pass.

**41 empty log files** (0 bytes), e.g. report `logs/run2p1d.out`, `logs/run4d_*.out`, `logs/tail_run.out`; report `eval_mixed.log`; report `logs_series_check.log`; report `logs/mask63.log`; report `logs/push5395.log`; report `logs/profile_parity.log`; report `logs/sep_big.log`; report `walls_check.log`; report `logs/su2_character_chaos.log`; report `logs/make_tables.log`; report `numeric_rmax_general.log`; full list in `FINDINGS.md` §3.2.

**Effective FAIL tokens (heuristic token scan):** 12 test/check-looking logs and 7 operational/audit logs. Examples requiring triage: report `checks.log` and `run_stdout.log` (15 tokens each; table row `... | FAIL`), report `checks_dbg.log` (21), report `checks.log` (12, section labelled "expected FAIL until fixed"), report `logs/make_first_chaos_tables.log` (12, table "FAIL all"), report `logs/ceiling.log`, report `verify_1d.log`, report `checks_dbg.log`, report `redteam_checks.log` (reports a separate verifier returning exit 0 despite manifest FAIL), report/308 negative-controls. Operational: report `coherence_audit.log` `== FAIL (52) ==` inbox duplicates (used by integration audit), report `audit_run_public*.log` verdict changes, report `summary.log`. Some FAIL tokens are expected negative-control outputs or code lines printed inside tracebacks; this is a heuristic, not a verdict. Full examples in `FINDINGS.md` §3.3.

## 5. Sandbox replay results (`NUMERICAL` pass counts; finite exit checks)

43 unique eligible pure-stdlib scripts replayed in slot copies: **39 PASS, 4 TIMEOUT, 0 FAIL** at the time of the run (`run_summary.json`, generated 07:24:18Z; individual runlogs in `runlogs/`). Highlights compared with reported logs:

- report `checks.py`: PASS in 503 ms, **98 PASS / 0 FAIL** tokens; `the working archive` records 98 PASS tokens (`97 PASS / 0 FAIL` in report wording, counting the summary token yields 98).
- report `checks.py`: PASS in 30.4 s, **43 PASS / 0 FAIL** tokens (`checks.log` 43 PASS tokens, report says 42 PASS/0 FAIL excluding summary token; replay tail `SUMMARY PASS=42 FAIL=0 elapsed=30.3s`).
- report `checks.py`: 48/0 PASS; report `checks.py`: 104/0 in 46.2 s; report `checks.py`: 101/0; report: 86/0; report: 52/0 in 12.5 s; report `checks.py`: 136/0.
- report `src/selftest_certkit.py`: PASS 8/0 in 369 ms (its earlier `logs/selftest.log` has FAIL tokens; replay of current script passes self-test).
- Explicit timeout retries with larger budgets that then PASSED: report `test_d6.py` (11.9 s, initially timed out at 12 s), report `vnz_check.py` (12.3 s at 60 s budget), report `vnz_check.py` (50.1 s at 60 s), report `checks.py` (46.2 s at 60 s), report `checks.py` (24.0 s at 60 s).
- Remaining TIMEOUT at 15 s budget (status `OPEN` for longer-budget replay, not failures): report `checks.py`, report `checks.py`, report `src/checks_4d.py`, report `src/test_operator.py`.

Runner hygiene (`PROVED` self-test): sandbox writes are isolated (fixture test confirmed an artifact created in the copied cwd does not appear in the original slot); `_sandbox/run_*` is deleted after each run; `runlogs/` count = 43. Replay PASS is only a runnability/exit check, not a mathematical verification; the static gates are not a security sandbox and no network namespace is enforced beyond rejecting known network imports/danger tokens.

## 6. Limitations / OPEN

- **OPEN (snapshot freshness):** report was actively writing during every scan (reports grew 375→429, Python files 194→2483 during this session); rerun `index_w37.py`, `repro_runner.py`, `make_findings.py` before citing counts.
- **OPEN (heuristics):** companion-log matching uses script-stem substring; FAIL detection is token-based and can catch expected negative controls, code text in tracebacks, or meta-audits; missing-reference resolution skips external/public paths and uses an allowlist of local prefixes; cross-slot classification uses filename stems and may pick one of several providers.
- **OPEN (coverage):** only 43 of 806 check-like scripts replayed; the 4 TIMEOUT scripts above; scripts needing numpy/scipy/sympy/mpmath or cross-slot helpers are not replayed; no security sandbox; no audit of the mathematical content or of 4D SU(2) Wilson claims (all upstream `OPEN`).
- **OPEN (submission):** public submission via `the release process/submit_public.py` to be recorded below after integrator handoff.

## 7. Re-check plan while report remains active

1. Rerun `python3 the working archive` and `make_findings.py`; diff totals/issues.
2. Replay remaining eligible scripts in batches (`--offset`, `--limit`, `--timeout`, `--append`), starting with the 4 TIMEOUT scripts at 60-120 s.
3. Re-check all `missing_referenced_files` and `py_syntax_error`/`log_traceback` entries once slots finalize; distinguish debug/stale logs from final logs.
4. Submit curated public note through `the release process/submit_public.py --wave report --slot report ...` and notify integrator `ses_d61cdc912ffefxY4f4L6SYnedJ`.
