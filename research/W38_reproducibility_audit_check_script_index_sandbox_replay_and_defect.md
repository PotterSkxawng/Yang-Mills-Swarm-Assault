# report reproducibility audit: check-script index, sandbox replay, and defect ledger

**Slot:** earlier report (Certified Computation 4) · **Snapshot UTC:** 2026-12-23T10:46:32Z (index) / 2026-12-23T10:52:44Z-10:56:03Z (replay) · **System:** Python 3.9.6, pure-stdlib tooling.

## 1. What was delivered

A reusable, self-tested report reproducibility engine and a point-in-time audit of every live `the working archive*/` slot (excluding this audit slot `earlier report` and the permanent integrator `earlier report`):

- `the working archive report/index_w38.py` - pure-stdlib scanner: inventories reports/scripts/logs/results, AST-audits every `.py` (syntax, stdlib vs local vs cross-slot vs third-party imports, network/danger tokens), lints reports against absent files/commands, parses logs for tracebacks/empty/FAIL tokens, checks `report/manifest.json` coverage.
- `the working archive report/repro_runner.py` - safe sandbox replay engine: static eligibility gates, throw-away slot copy, minimal environment, per-script timeout, append-only `run_records.jsonl` with `--resume`, parallel workers, full replay logs.
- `the working archive report/make_findings.py` - regenerates the detailed audit `FINDINGS.md` from the JSON snapshots.
- `the working archive report/index_w38.py --self-test` and `repro_runner.py --self-test` both pass (`tooling_tests.log`): synthetic fixtures verify syntax/third-party/log classification, sandbox isolation (original slot unmodified), accept/reject, and summary generation.

Both tooling and snapshot are pure stdlib and deterministic given the recorded snapshot. report was live during the audit, so the counts below are a point-in-time snapshot; upstream slots continued writing after capture. Exact full tables and per-script details are in `w38_index.json`, `w38_index.md`, `check_index.md`, `issues.md`, `run_summary.json`, `run_summary.md`, `FINDINGS.md`, and `runlogs/`.

## 2. Snapshot totals

| metric | value |
|---|---:|
| report slot directories scanned | 389 |
| manifest slots (506 total) with no agent dir at snapshot | 115 actionable (67 campaign, 10 support, 38 reserve) |
| reports present | 230 |
| Python files audited | 1,438 |
| check-like Python scripts | 403 |
| log files (`.log`/`.out`) | 739 |
| slots with any log or result | 325 |
| total static issue records | 573 |

Issue-code counts: `missing_report=159`, `check_script_without_companion_log=151`, `cross_slot_local_dependency=121`, `report_missing_files=40`, `scripts_without_any_log_or_result=37`, `empty_log=23`, `log_fail_tokens=13`, `log_traceback=13`, `third_party_dependency=8`, `report_missing_command_target=4`, `py_syntax_error=2`, `unresolved_nonstd_dependency=2`.

`missing_report` and absent-directory counts are dominated by live-wave in-progress/queued roles, not final compliance failures.

## 3. Defects exposed

### 3.1 Python syntax errors (2)

| slot | file | error at snapshot |
|---|---|---|
| earlier report | `explore_gauss1d.py` | `SyntaxError: line 231: =(lo+hi)/2` |
| earlier report | `checks.py` | `SyntaxError: line 196: Assume linear a0=p0+q0 x, a1=p1+q1 x.` (prose pasted into code) |

`earlier report/checks.log` is also 0 bytes.

### 3.2 Non-stdlib dependencies (third-party 8 files / 6 slots; unresolved 2)

| slot | file: module(s) |
|---|---|
| earlier report | `src/k_float_full.py`, `src/n1_matrix_float.py`: numpy |
| earlier report | `src/probe.py`: numpy |
| earlier report | `check_env.py`: numpy |
| earlier report | `explore_gauss.py`: numpy, scipy |
| earlier report | `hello.py`: numpy, scipy |
| earlier report | `work/z2-4d-heatbath-knabe-569e2bb6/paper/generate_figs.py`: matplotlib; `.../scripts/generate_diagnostics.py`: numpy, scipy |
| earlier report | `.../scripts/test_verify_negative.py`, `.../scripts/verify.py`: unresolved `flint` (vendored external repo work) |

Cross-slot local helper imports appear in 121 issue entries across 38 slots: scripts are pure Python but import a `.py` helper located in another slot (e.g. earlier report/009 `ritz_lib` from earlier report; earlier report `vnz_scan` from earlier report; earlier report `su2_common` from earlier report; earlier report `checks` from earlier report). They are indexed but not self-contained under slot-only replay.

### 3.3 Missing logs

- **151 check-like scripts** have no companion log/result in their own slot whose filename tracks the script stem; full list in `issues.md`/`check_index.md`.
- **37 slots** have Python scripts but no log or result at all at snapshot (e.g. earlier report, earlier report, earlier report, earlier report, earlier report, earlier report, earlier report, earlier report, earlier report, earlier report, earlier report; full list in `FINDINGS.md`).
- **40 `REPORT.md` references** point to files absent from the slot/repo, including missing logs: earlier report `cert_k91.log`; earlier report `checks.log`; earlier report `certificates_all.log`, `multiplaquette.log`, `redteam_numbers.log`; earlier report `logs/orbit_eval18.log`; earlier report `checks.log`; earlier report `earlier report.log`; plus missing scripts/data such as earlier report `vnz.py`, earlier report `combined_sharp.csv`, earlier report/027/106/112/113/120/126/147/153/262 CSVs/JSONs and several scripts in earlier report/033/054/103/105/110/131/138/141/152/159/196/238/259/263. Full exact list is in `FINDINGS.md` §4.3.
- **4 report command targets** are absent: earlier report `src/build_series_corrected_o8.py`; earlier report `research/code/w38_rg_finite_core_cert.py`; earlier report `research/earlier report.py`; earlier report `research/earlier report.py`.

### 3.4 Existing logs needing attention

- **23 empty logs**, including earlier report `logs/fullspec_n4_q5.log`/`q6.log`, earlier report `logs/lean_core.log`, earlier report `logs/fullspec_q6_b05.log`, earlier report `err.log`, earlier report `lean_compile.log`, earlier report `logs/certify.log`, earlier report `logs/ceiling_5541.log`, earlier report/139/140/489 `enum18/20` logs, earlier report, earlier report, earlier report, earlier report, earlier report, earlier report, earlier report, earlier report, earlier report, earlier report, earlier report.
- **13 logs with tracebacks**: earlier report `certify_k238.log`, earlier report `code/run_z2.out`, earlier report `prism_dictionary.log`, earlier report `out/artifact_audit.log`, earlier report `run_skip30.log`, earlier report `logs/bern_pos.log`, earlier report `logs/borel_cost18.log`/`logs/check_supports.log`, earlier report `logs/analyze16.log`, earlier report `sdpi_cert.log`, earlier report `certify.log`, earlier report `checks.log`, earlier report `certify.log`.
- **13 logs with effective FAIL tokens** (heuristic): earlier report (2 logs, verdict=FAIL), earlier report (FIRST FAIL T=10), earlier report (3 FAIL rows yet `TOTAL PASS=55 FAIL=0`), earlier report (`FAIL count = 0` false positive), earlier report (exact family ratio FAIL), earlier report (7 FAIL), earlier report (5 FAIL connected factor graphs), earlier report (2 FAIL), earlier report (8 FAIL in self-audit), earlier report (2 FAIL Molien Q), earlier report (380 FAIL tokens; also 2 summary FAIL), earlier report (18 FAIL). Context matters: `FAIL count = 0` and self-audit logs are not test failures.

## 4. Sandbox replay: 364 eligible check scripts

Eligible = check-like filename, parses, stdlib/local imports only, no network imports, no shell-danger tokens in source, slot copy <= 80 MB. Replay: 8 workers, 12 s timeout, cwd = throw-away slot copy, original slots never modified. Duration 198.7 s; 364 records.

| status / class | count |
|---|---:|
| PASS (exit 0, no traceback, no effective FAIL token) | 257 |
| TIMEOUT (12 s) | 82 |
| PATH_EXTERNAL_OR_CWD (FileNotFoundError on repo-root/cross-slot/sibling file) | 13 |
| IMPORT_MISSING (missing local/cross-slot module) | 1 |
| SELF_CHECK_FAIL_TOKENS (genuine FAIL output or token) | 7 |
| RUNTIME_OR_EXIT_FAIL (uncaught runtime/assert) | 1 |
| SKIPPED_TOO_LARGE (earlier report is 6.09 GB) | 3 |

### 4.1 Current-script failures needing slot action

- **earlier report** `src/exact_checks.py` (exit 0 but 4 FAIL tokens): exact cube-family identity fails for k=4..7, e.g. k=4 F=24 `N_k=20446719959719867318272` vs `3*5^(F-1)=35762786865234375` ratio 571732; later k grow; summary claims all assertions pass-stale/incorrect check text or genuine identity error. Needs owner adjudication.
- **earlier report** `checks.py` (exit 1; PASS=317 FAIL=3): `Core.lean` banned token `sorry`, banned token `native_decide`, axiom audit artifacts pending compile.
- **earlier report** `checks.py` (exit 1; 52 PASS / 3 FAIL): inspect replay log for the 3 failing assertions.
- **earlier report** `checks.py` (exit 1; PASS=24239 FAIL=2): S4 remove E breaks `MassGap_full`; S4 remove Floor breaks `IB_eta`.
- **earlier report** `checks.py` (exit 1; PASS=104 FAIL=2): optional DAG check `I2` back-path to refinement roots fails despite later saying none reachable; assertion fails.
- **earlier report** `audit_tex_anchors.py` (0 PASS / 55 FAIL): report anchors/labels not found (reads TeX material expected in repo docs; could be path/snapshot boundary).
- **earlier report** `work/sector_check.py`: `ZeroDivisionError: float division by zero` in `sectors()`.
- **earlier report** `check_tri_geom.py`: `ModuleNotFoundError: No module named 'spin_integral_v185'` (helper missing from slot; earlier report report cites `spin_integral_v185.py` absent).

`earlier report/checks.py` is flagged `FAIL_TOKENS` only because three diagnostic rows contain the word `FAIL`; its own summary is `TOTAL PASS=55 FAIL=0`-a token-heuristic false positive.

### 4.2 Sandbox-boundary failures (not necessarily upstream bugs)

13 `PATH_EXTERNAL_OR_CWD` exits: earlier report, 034, 114, 130, 145, 189, 271, 283, 301, 302, 308, 445, 446. Examples: earlier report expects `the working archive report/tables/tail_4d_ext.csv`; earlier report expects `earlier report/data_certified_trace_all.csv`; earlier report expects `earlier report/tables/n11_caps.json`; earlier report/283/301/302/308 expect `the working archive` TeX/Smith files; earlier report/446 expect `report/sessions.json`; earlier report writes relative `the working archive report/checks.log`. These fail only because the sandbox copies the slot and does not mirror the repo root or other slots.

82 `TIMEOUT` records include many first-party campaign checks (e.g. earlier report/003/004/007/009/012/013/031/036/038/042/050/054/055/057/059/061/069/070/071/072/073/078/079/081/092/093/100/102/105/106/113/115/130/144/147/150/156/158/159/160/174/182/191/194/199/201/214/222/226/229/232/234/240/241/247/248/249/250/251/258/259/313/322/342). Timeout is resource-bounded at 12 s, not an assertion failure; rerun a heavy script with `--script <path> --timeout 120`.

### 4.3 Disk-size flag

`earlier report` is **6,091,573,254 bytes (~6.09 GB)**; its three eligible checks (`check_supports.py`, `src/coarse_enum_check.py`, `verify_fixed18.py`) were skipped by the 80 MB copy cap. This is an operational reproducibility hazard (disk/copy budget) and should be trimmed or replayed with a smaller data manifest.

## 5. Integrator action list

1. Fix the two syntax errors (earlier report `explore_gauss1d.py`, earlier report `checks.py`) and the zero-byte earlier report `checks.log`.
2. Have owners adjudicate current-script failures earlier report, earlier report, earlier report, earlier report, earlier report, earlier report, earlier report, earlier report; treat earlier report as heuristic false positive.
3. Save or cite replay logs for the 151 check scripts with no companion logs and the 37 slots with no logs/results; reconcile the 40 missing-file report references and 4 missing command targets.
4. Replace or mark external-only the 8 third-party-dependent files and 2 `flint` imports; vendor or document the cross-slot helper providers (38 slots depend on them).
5. Trim earlier report (6.09 GB) or provide a slim data subset; rerun heavy timeouts selectively with larger timeout.
6. Re-run `index_w38.py` and `repro_runner.py --resume` near wave close for a final snapshot; live-wave drift is expected.

## Labels

Stated once: **PROVED** finite snapshot/static-audit observations, sandbox isolation and tool self-tests; **NUMERICAL** replay token counts and wall times; **OPEN** verification of upstream mathematical claims. This is a reproducibility audit only and does not assert any 4D SU(2) Wilson theorem.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
