# earlier report REPORT - Formalization/Reproducibility 2 (F2), Campaign C22: independent clean-room rerun, runnable manifest and exact dependency list

## Integrator card

- **Exact claims / labels.**
  1. **Clean-room rerun certificate (`PROVED`, finite exact computation; reproducibility scope only).** The six load-bearing report seed check suites (earlier report `checks.py`, earlier report `scope_checks.py`, earlier report `bridge_certify.py`, earlier report `checks.py`, earlier report `checks.py`, earlier report `scope_contract.py`) were copied byte-identically into isolated clean-room directories, executed with `cwd` inside each clean-room copy and `PYTHONHASHSEED=0`, and rerun twice from fresh copies. All six exit `0` with summary totals **141/0, 37/0, 120/0, 192/0, 65/0, 183/0 → 738 PASS / 0 FAIL**. Run1 and run2 have identical stdout, stderr (empty) and generated-artifact SHA-256 digests for every suite. All copies are byte-identical to their seed scripts.
  2. **Byte-exact committed-log reproduction (`PROVED`, 5/6 suites exact).** earlier report (`checks.log` + `dag.json`), earlier report (`scope_checks_output.txt`), earlier report (`bridge_certify.log`), earlier report (`checks.log`) and earlier report (`scope_contract.log`) regenerate with SHA-256 identical to the committed seed artifacts. earlier report stdout matches committed `checks.log` after order-insensitive canonicalization of one Python `set` literal only; its raw bytes differ solely in the ordering of that set.
  3. **Reproducibility erratum (`ERRATUM`, non-semantic; earlier report `checks.py:265`, log line 15).** `checks.py:265` prints `REF` (an unsorted Python `set` defined at line 181) via `print("  refinement single-node cuts checked for:", REF)`. Committed `checks.log` line 15 is `{'FLOOR', 'OPE_EXT', 'SUB', 'I1_EXT'}`; the clean-room run with `PYTHONHASHSEED=0` prints `{'FLOOR', 'I1_EXT', 'OPE_EXT', 'SUB'}`. Raw stdout SHA-256 is `6931722a…` vs committed `427da4c2…`. A probe over `PYTHONHASHSEED=0..7` yields **6 distinct orderings** of the same four elements; the committed ordering is not among them. After sorting quoted-string set literals per line, generated stdout and committed `checks.log` hashes match, and both runs report `TOTAL PASS=192 FAIL=0`. No check result, constant or proof claim changes. Repair: print `sorted(REF)` at `the working archive/earlier report/checks.py:265` (seed slot left read-only).
  4. **Static dependency audit (`PROVED`, AST audit + runtime trace).** Every seed script imports only Python standard-library modules and performs **zero read-mode `open()` calls**; the only `open()` calls are four write-mode calls (earlier report lines 511/518, earlier report line 323, earlier report line 328). No network module is imported, no sibling script is imported, and each suite's sole runtime input is its own byte-identical script plus the Python 3.9.6 standard library. Exact per-suite imports, hashes, write locations and documentary inherited openings are recorded in `manifest.json` and `DEPENDENCIES.md`.
  5. **Opening exploited → result → ledger status change.** The six accepted seed computational certificates (all 738 exact checks) are now independently clean-room reproducible from a single manifest, with exact source hashes and dependency closure; one non-semantic hash-seed print-order erratum is identified and repaired in the report. **C22-L1 reproducibility sub-certificate:** `OPEN → PROVED` (clean-room rerun + runnable manifest + exact dependency list); secondary evidence to **C22-L6**: the five DAG/scope-certificate suites (earlier report, earlier report, earlier report, earlier report, earlier report) rerun acyclic/cut/no-leak checks at 0 FAIL. The full shortest canonical DAG and final verdict remain with the Chief and earlier report; no actual-Wilson leaf is closed and no new mathematical theorem is claimed.
- **Scope.** Exact finite reproducibility audit, static dependency audit and hash-seed sensitivity erratum for the six seed check suites. Not an actual 4D SU(2) Wilson theorem; every actual-Wilson target (`E`/`E_Smith`, `(H2)_diag`, `BP_loc`, existence, mass gap, Clay) remains `OPEN` exactly as in the seed reports.
- **Constants / hashes.** `run_cleanroom.py` SHA-256 `d6f60f25475cc8f437b2b8fbac72ccb6280d2207fa4e58a823d8c2bd763bd22d`; `build_dependencies.py` SHA-256 `5e36a1c254b1767b0a5532998b2b96d1d1ffe05b230a6e4862b68170456a3e0c`; `manifest.json` SHA-256 `32cb8f5520e85c269067a93383b5d4e003829eae1e5a3ad1d76e8f37c8ed271f`; `DEPENDENCIES.md` SHA-256 `eae85cdaa2b1e2fdb70e0a3fd6180d6f48a7ca4a7f93ad07f213cf2da27318cf`; `rerun.log` SHA-256 `fa8c9fab2ba7485873f23c0438211f92cb673213d124b44bb0f9c2822e8c9f2e`; totals `6/6` semantic PASS, `5` byte-exact, `1` with erratum, `738 PASS / 0 FAIL`, Python `3.9.6`.
- **Files.** `CLAIM.md`, `REPORT.md`, `PUBLIC_REPORT.md`, `run_cleanroom.py`, `build_dependencies.py`, `manifest.json`, `DEPENDENCIES.md`, `rerun.log`, `harness.out`, `build_deps.out`, `hashes.txt`, `cleanroom/<slot>/{run1,run2,hashseed_probe}` (byte-identical copies and generated outputs), `submission.log`.
- **One-line public summary.** An independent clean-room rerun reproduces 738/738 checks across six load-bearing exact-arithmetic seed suites with a complete SHA-256 manifest and dependency list, finding only one non-semantic `PYTHONHASHSEED` print-order erratum in the C14 bridge check log.
- **Opening exploited.** Accepted seed checks and logs from earlier report, earlier report, earlier report, earlier report, earlier report and earlier report; campaign C22 ledger/lanes and report live ledger as context.
- **Ledger item moved.** C22-L1 (primary; reproducibility certificate for the shortest actual-Wilson proof DAG's leaves/constants/bundles) and C22-L6 (secondary evidence; independent rerun of acyclicity/scope/cut certificates). No actual-Wilson target promoted.

---

## 1. Clean-room protocol

1. For each suite, `run_cleanroom.py` creates `the working archive/earlier report/cleanroom/<slot>/run1` and `run2`, copies the seed script byte-identically, and verifies source/copy SHA-256 equality.
2. Each copy is executed via `python3 <script>` with working directory inside its clean-room run directory, `PYTHONHASHSEED=0`, `PYTHONDONTWRITEBYTECODE=1`, `LC_ALL=C`, stdout/stderr captured as bytes, timeout 180 s. No seed script is imported; no sibling artifact is read by any seed script.
3. Exit code, stdout/stderr SHA-256, generated-file hashes and parsed summary counts are recorded. Run1 and run2 are compared for determinism; generated artifacts/stdout are compared with committed sibling logs (`checks.log`, `dag.json`, `scope_checks_output.txt`, `bridge_certify.log`, `scope_contract.log`).
4. A static AST audit extracts every `import`/`from … import` and every `open()` call with its source line, target expression and mode. The runner fails a suite if any non-stdlib/network module is imported or any read-mode `open()` appears.
5. For the single byte-level mismatch, an order-insensitive canonicalization sorts quoted-string set literals per line, and a hash-seed probe reruns the script under `PYTHONHASHSEED=0..7` to localize the cause.
6. `manifest.json` stores all hashes/results; `build_dependencies.py` renders `DEPENDENCIES.md` deterministically from it. No writes leave `the working archive/earlier report/`.

## 2. Results table

| Seed slot | Script | Expected | Run1 summary | Run2 summary | Exit | Deterministic | Committed match | Static audit | Status |
|---|---|---:|---:|---:|---:|---|---|---|---|
| earlier report | `checks.py` | 141/0 | 141/0 | 141/0 | 0 | yes | exact (`checks.log`, `dag.json`) | stdlib-only, 0 reads | PASS |
| earlier report | `scope_checks.py` | 37/0 | 37/0 | 37/0 | 0 | yes | exact (`scope_checks_output.txt`) | stdlib-only, 0 reads | PASS |
| earlier report | `bridge_certify.py` | 120/0 | 120/0 | 120/0 | 0 | yes | exact (`bridge_certify.log`) | stdlib-only, 0 reads | PASS |
| earlier report | `checks.py` | 192/0 | 192/0 | 192/0 | 0 | yes | normalized only (set order; erratum §3) | stdlib-only, 0 reads | PASS_WITH_ERRATUM |
| earlier report | `checks.py` | 65/0 | 65/0 | 65/0 | 0 | yes | exact (`checks.log`) | stdlib-only, 0 reads | PASS |
| earlier report | `scope_contract.py` | 183/0 | 183/0 | 183/0 | 0 | yes | exact (`scope_contract.log`) | stdlib-only, 0 reads | PASS |

Aggregate: **6/6 suites semantic PASS, 738 PASS / 0 FAIL, 5 byte-exact, 1 PASS_WITH_ERRATUM**. Script SHA-256 values and committed/generated artifact hashes are in `manifest.json` and `DEPENDENCIES.md` §2/§4.

## 3. Exact erratum: unordered set print in earlier report

- **Location:** `the working archive/earlier report/checks.py:265` (`print("  refinement single-node cuts checked for:", REF)`); `REF` is defined at `the working archive/earlier report/checks.py:181` as `{"I1_EXT", "OPE_EXT", "SUB", "FLOOR"}`.
- **Observed mismatch:** committed `the working archive/earlier report/checks.log` line 15 (SHA-256 of full log `427da4c2f8fc09e284d4ed6751fa97ee1bd855cccb367b962c7427d27da45f9f`) has order `{'FLOOR', 'OPE_EXT', 'SUB', 'I1_EXT'}`; clean-room stdout under `PYTHONHASHSEED=0` (SHA-256 `6931722a55cc129fe385784be96d8ec3ed90e37a3d77a86e3e172271ec65afb9`) has `{'FLOOR', 'I1_EXT', 'OPE_EXT', 'SUB'}`.
- **Cause and probe:** Python set iteration order for strings depends on hash randomization. Probing `PYTHONHASHSEED=0..7` produces **6 distinct orderings** of the same four elements; the committed ordering is not among them. The committed log was produced under an unrecorded hash seed.
- **Semantic status:** both committed and clean-room logs contain identical check lines and `TOTAL PASS=192 FAIL=0`; after canonicalizing the set literal order on line 15 the stdout SHA-256 matches committed exactly (`normalized_match=True`). No numeric identity, graph node, frontier, cut set, constant or conclusion changes.
- **Repair:** use `print("  refinement single-node cuts checked for:", sorted(REF))` in the seed script (not edited here), or treat that log line as order-insensitive. Reproducible commands should set `PYTHONHASHSEED=0` as this manifest does.

## 4. Dependency audit and exact dependency list

- **Runtime closure:** for every suite, the only runtime file input is its byte-identical copied script; all other dependencies are CPython 3.9.6 standard-library modules. No file reads; no network; no sibling imports. Four write-only `open()` calls: earlier report line 511 (`dag.json`), line 518 (`checks.log`); earlier report line 323 (`scope_checks_output.txt`); earlier report line 328 (`scope_contract.log`). earlier report, earlier report and earlier report write no files.
- **Imports:** earlier report: `fractions`, `json`, `math`, `os`; earlier report: `decimal`, `fractions`, `sys`; earlier report: `fractions`; earlier report: `fractions`, `sys`; earlier report: `collections`, `fractions`, `math`, `sys`; earlier report: `fractions`, `os`.
- **Documentary inherited openings:** `DEPENDENCIES.md` §3 records, for each seed report, the exact "Opening exploited", "Ledger item moved" and "Files" fields with report SHA-256. These are inherited read-only inputs cited by the reports, not file reads by the check scripts.
- **Context files hashed in `manifest.json`:** `campaigns/report/C22/LEDGER.md`, `campaigns/report/C22/LANES.md`, `campaigns/report/LIVE_LEDGER.md`, and this slot's `CLAIM.md` at manifest-generation time.
- **Artifacts:** `manifest.json` carries full per-suite script/report/committed/generated hashes, static audit records, run metadata, determinism flags and erratum probe; `DEPENDENCIES.md` renders the human-readable exact table; `run_cleanroom.py` and `build_dependencies.py` are pure-stdlib deterministic and rerun the whole package.

## 5. Ledger status change and scope verdict

- **C22-L1 (primary):** reproducibility sub-certificate moves from `OPEN` to **`PROVED`** - six seed computational certificates (738 exact checks) independently rerun clean-room, deterministic, matched to committed artifacts (5 exact, 1 with non-semantic set-order erratum), with runnable manifest and exact dependency list. This supplies the reproducibility evidence for the constant/leaf/bundle tables; earlier report and the Chief retain ownership of the final shortest canonical DAG and verdict card.
- **C22-L6 (secondary evidence):** the five graph/scope suites (earlier report 56-node DAG/bundles/cut sets; earlier report 37-node scope DAG/no-edge checks; earlier report 36/37-node UV-OS graph/acyclicity/frontiers; earlier report 36-node cut theorem; earlier report scope graph/no-leak) rerun with all acyclicity, cut and no-leak checks PASS/0 FAIL, independently confirming the seed dependency certificates are reproducible. Final DAG-level acyclicity remains with the Chief/earlier report.
- **Actual-Wilson scope unchanged:** all actual 4D SU(2) Wilson leaves and targets remain `OPEN`; this report proves no physics/mathematics theorem and changes no seed claim except the non-semantic reproducibility erratum in §3.

## 6. Final labels

- **`PROVED`:** clean-room reproducibility certificate (6/6 suites semantic PASS; 738 PASS / 0 FAIL; deterministic reruns; 5/6 byte-exact committed logs; static stdlib-only/zero-read audit; complete manifest and exact dependency list; normalized match for the sixth suite).
- **`ERRATUM` (reproducibility, non-semantic):** earlier report `checks.py:265` prints unsorted `REF`; committed log ordering depends on `PYTHONHASHSEED`; repair `sorted(REF)`; all 192 checks and all constants unchanged.
- **`OPEN`:** all actual 4D SU(2) Wilson targets from the seed DAGs (`E`/`E_Smith`, `(H2)_diag`, `BP_loc`, existence, mass gap, Clay) and the final canonical shortest-DAG/verdict items owned by the Chief/earlier report.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
