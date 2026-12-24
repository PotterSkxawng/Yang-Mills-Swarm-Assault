# earlier report (C11 F2) - Clean-rerun manifest and reproducibility certification for Campaign C11 key computations

## Integrator card

| Field | Entry |
|---|---|
| Exact claims / labels | **Reproducibility package (CERTIFIED-REPRODUCED exact checks; stdlib-only):** 7 seed check scripts (6 from five report C16 agents + earlier report) clean-rerun in isolated fresh sandboxes under `python3 -I -B` with SHA-256-pinned scripts and inputs reproduce **270 PASS / 0 FAIL** (232 report-claimed + 38 earlier report), exit 0, zero stderr, 100% deterministic across independent repeat runs, stdout and all 13 produced CSV/log files byte-identical to seed artifacts after a single documented wall-clock normalization. Corruption suite: 7/7 script-literal mutations, 2/2 workspace source-input tampers, 1/1 frozen-script pin tamper all detected. Scope/labels of mathematical claims are unchanged from seeds (`PROVED` exact algebra/combinatorics; `PROVED-CONDITIONAL` on named `(LOC2*)`/reading inputs; `COUNTEREXAMPLE` model/abstract; `OPEN` actual 4D SU(2) Wilson). |
| Scope | Reproducibility certification of already-claimed exact arithmetic/combinatorics/finite-model/conditional-constant checks for C11-L1..L8. No new mathematical theorem; no actual-Wilson closure; reproducibility PASS does not upgrade any conditional input or print reading. |
| Constants | Totals: scripts=7, PASS=270, FAIL=0. Per script: earlier report 41, earlier report 43, earlier report 4, earlier report 44, earlier report 62, earlier report 38, earlier report 38. Python CPython 3.9.6; 0 third-party packages; 2 pinned external input files (`rg2.txt` SHA-256 `3145eee6…d2d`, 53,915 B; `sec03.tex` SHA-256 `513bc045…142`, 238,451 B). |
| Files | `the working archive/earlier report/CLAIM.md`, `REPORT.md`; `the working archive/earlier report/rerun/run_manifest.py` (runner+builder, stdlib), `manifest.json` (hash-pinned manifest), `manifest_summary.py`, `RERUN_RESULTS.json`, `rerun.log`; `frozen/scripts/` (7), `frozen/inputs/` (2), `golden/<id>/stdout.txt` + `golden/<id>/files/` (13). |
| One-line public summary | An independent clean-room rerun packages all seven Campaign C11 check scripts with a single hash-pinned stdlib manifest: 270/270 checks reproduce bit-for-bit, and every deliberate constant, input, and hash corruption is detected. |
| Opening exploited | report C16 seeds earlier report/261/268/269/455 check scripts + earlier report checker; seed verdict card claim of 232 PASS/0 FAIL had no unified clean-rerun manifest, external workspace dependencies were undocumented, and no corruption sensitivity test existed. |
| Ledger item moved | C11-L3 and C11-L6 (plus exact-arithmetic layers of C11-L1/L4/L5/L7/L8): key computations promoted from "seed-reported PASS" to **CERTIFIED-REPRODUCED** with pinned manifest, exact dependency list, golden hashes, and tamper detection. Reproducibility findings F1-F6 below (silent 2-check SKIP without pinned workspace inputs; exit-0-on-FAIL in 3 scripts; timing-line normalization; output beside script; substring-only locator checks). Actual-Wilson targets remain `OPEN`. |

---

## 1. What was rerun

All writes confined to `the working archive/earlier report/`. No independent workers, no git, no `the public repository` edits, no network. The package gives an independent clean rerun of every seed check script that carries the campaign's exact computations:

| Target id | Seed script | SHA-256 (frozen) | Lines | Imports (all stdlib) | PASS/FAIL | Exit | Deterministic | Seed stdout match |
|---|---|---|---|---|---:|---:|---|---|
| earlier report | `the working archive/earlier report/checks.py` | `dfed5457f6156991cc871d26fe1861daf3c47d6d1ff18842633cc1c8a152f23a` | 412 | decimal, fractions, itertools, math, os, random, sys | 41/0 | 0 | yes | yes |
| earlier report | `the working archive/earlier report/w38_261_checks.py` | `8e38c5255f95dafeaa044f023c2ece436f5934d90c03e46967b9dc2135f83108` | 546 | csv, decimal, fractions, itertools, math | 43/0 | 0 | yes | yes |
| earlier report | `the working archive/earlier report/plaquette_exact.py` | `76e26b0ad3dab351b9b369c36f810f016a6b78ff75cae5541cc418cf585ab866` | 207 | csv, fractions, time | 4/0 | 0 | yes | yes |
| earlier report | `the working archive/earlier report/bridge_checks.py` | `ce5cdc4c9746d4786e6a050f4a11afd6d44eab622abef0598a5e2b499496a6e1` | 474 | collections, decimal, fractions, itertools, math, sys | 44/0 | 0 | yes | yes |
| earlier report | `the working archive/earlier report/checks.py` | `437f22526a78a8d9377afda4b911d6f1a3d978b9d43bac2be71d1e9d39a9f869` | 397 | decimal, fractions, math | 62/0 | 0 | yes | yes |
| earlier report | `the working archive/earlier report/checks.py` | `54fff2ce6a5f1272cbedf6da7b34171009f5f1b8ee6dcd4ebbc8fd7a6dda63ef` | 241 | fractions, itertools | 38/0 | 0 | yes | yes |
| earlier report | `the working archive/earlier report/w39_209_checks.py` | `96ac215f181eaecf4ab586a87f62e774673af34f2054c8039590d9f71cf7a887` | 656 | collections, fractions, itertools, math, os, random, sys | 38/0 | 0 | yes | yes |
| **TOTAL** | **7 scripts / 6 seed slots** | - | **2,933** | **stdlib only** | **270/0** | **0** | **yes** | **yes** |

Produced artifacts (all byte-identical to seed artifacts after normalization):
- `earlier report`: `w38_261_checks_output.txt`, `table_certified_constants.csv`, `table_wick_oracle.csv`, `table_tree_exponent.csv`, `table_weighted_counterexample.csv`, `table_forcing_counterexample.csv`, `table_scheme_cov.csv` (7).
- `earlier report`: `plaquette_exact_output.txt`, `table_plaquette_exact.csv` (2).
- `earlier report`: `checks.log` (1).
- `earlier report`: `w39_209_checks.log`, `table_w39_209_constants.csv`, `table_w39_209_kernel_bounds.csv` (3).

Each target was run twice at build time in independent fresh temp sandboxes: all stdout, produced files, summaries and exit codes identical. The final `--full` rerun reproduced the same 270/0 (elapsed 0.3-12 s per script).

## 2. Runnable manifest and exact dependency list

Run from the workspace root (or any directory):

```
python3 the working archive/earlier report/rerun/run_manifest.py --full   # clean rerun + corruption/tamper suite; writes RERUN_RESULTS.json
python3 the working archive/earlier report/rerun/run_manifest.py           # clean rerun only
python3 the working archive/earlier report/rerun/run_manifest.py --build   # re-freeze source scripts/inputs, capture goldens, rewrite manifest.json
python3 the working archive/earlier report/rerun/manifest_summary.py       # print dependency/result table from manifest.json
```

Exact runtime dependency list:
- **Interpreter:** CPython 3.9.6 (`python3 -I -B` - isolated mode, no user site, no bytecode writes), macOS. No lower bound tested beyond the seed scripts' own syntax; `run_manifest.py` avoids 3.10+ features.
- **Third-party packages:** none. Static AST import scan of all 7 frozen scripts resolves every import to the standard library (`stdlib_only=true` for all). Union of imports: built-ins + `collections`, `csv`, `decimal`, `fractions`, `itertools`, `math`, `os`, `random`, `time`.
- **Network:** none; no target script imports `socket`, `urllib`, `http`, `requests`, `subprocess`, or `ftplib`.
- **External data inputs (2, pinned by SHA-256 and placed at the exact relative paths expected by `earlier report/checks.py`):**
  - `the working archive/earlier report/rg2.txt` - SHA-256 `3145eee62e132ad87972aa5aefe0bf98c050f828c11721374341682e53261d2d`, 53,915 bytes.
  - `the working archive/report-C-smith-audit/paper_src/gen/sec03.tex` - SHA-256 `513bc045c79119860537e0510b38d0267fb1f45a98c001970b0c36ad8fbb5142`, 238,451 bytes.
- **Sandbox layout:** fresh `tempfile.mkdtemp` per run containing `the working archive/<slot>/<script>`, `the working archive/<external-input relpath>`, cwd `work/<slot>`; frozen copies copied in, sandbox removed after run. No seed directory is read during verification except by the build step.
- **Determinism controls:** `-I -B`, minimal environment (`PATH`, `LC_ALL=C`, `LANG=C`), fixed seeds inside scripts (all PRNG uses seeded), fixed file order, timeout 300 s.
- **Normalization (only rule):** wall-clock elapsed line `took <number>s` → `took <TIME>s` (applies to `plaquette_exact.py` stdout and `plaquette_exact_output.txt`), plus CRLF→LF canonicalization. All other bytes hashed raw.

Manifest schema (`manifest.json`): `python` block, `inputs[]` with source path/frozen path/sandbox relpath/SHA-256/bytes, `targets[]` with source script, frozen path, SHA-256, bytes, lines, per-import stdlib classification, input list, output location, expected exit/summary/stdout SHA-256/golden files/produced-file SHA-256 + seed-match flag, determinism flag, mutation spec; `totals` block. `RERUN_RESULTS.json` stores the latest clean-run and corruption-suite verdicts.

## 3. Reproducibility findings (F1-F6)

**F1 - Silent 2-check degradation without pinned workspace inputs (`earlier report/checks.py`).** The script's final two checks locate `rg2.txt` and `sec03.tex` relative to the repository root; if absent it appends `SKIP rg2.txt absent`/`SKIP sec03.tex absent` and still prints `SUMMARY PASS=39 FAIL=0 TOTAL=39` with exit 0. An isolated naive copy therefore silently loses 2 of 41 claimed checks. The manifest pins both files (SHA-256 above) and restores the repository layout in the sandbox; rerun yields `SUMMARY PASS=41 FAIL=0 TOTAL=41` matching `the working archive/earlier report/checks.log`. Tampers removing `defined and analytic` from `rg2.txt` or `\mathcal V_U(z)` from `sec03.tex` each turn it into PASS=40 FAIL=1 (exit 1), proving the locator checks are live. *Reproducibility defect fixed by manifest; no change to mathematical claims.*

**F2 - Three scripts exit 0 even when a check fails.** Under single-literal mutation, `w38_261_checks.py` (42/1, exit 0), `plaquette_exact.py` (3/1, exit 0), and `w39_209_checks.py` (37/1, exit 0) leave exit status 0. A CI wrapper that trusts exit code alone would miss regressions. The manifest compares parsed summary counts (`PASS`/`FAIL`/`TOTAL`) and stdout SHA-256, not exit status alone. *Harness-level erratum in seed checkers; no mathematical content affected.*

**F3 - `plaquette_exact.py` embeds wall-clock time in its outputs.** Its stdout and `plaquette_exact_output.txt` include `plaquette exact computation took <seconds>s` (e.g. 11.52 s); byte-exact hashing across runs requires normalizing that line only. The other five scripts are raw-byte deterministic. *Documented normalization; no other nondeterminism observed.*

**F4 - `earlier report/checks.py` uses a seeded PRNG and `os.path.dirname(__file__)`.** With `random.seed(12345)` it is deterministic across fresh sandboxes and repeated runs. Confirmed identical stdout hash across independent runs. *No issue.*

**F5 - `earlier report/w39_209_checks.py` writes outputs beside the script, not in cwd.** It uses `HERE = dirname(__file__)` for `w39_209_checks.log` and two CSV tables. Manifest records `output_location: script_dir`; sandbox script dir is fresh and writable, files hash-match seed artifacts. *Packaging detail, resolved.*

**F6 - The two locator checks are substring greps on OCR text, not a page-image print lock.** They confirm `rg2.txt` lines 171-250 contain `defined and analytic` and `sec03.tex` contains `\mathcal V_U(z)` and a `Cauchy` line in 1085-1100; they do not upgrade complex-`B` holomorphy beyond `PROVED-CONDITIONAL` (strict print-only `(A1-C)` remains `OPEN`). *Scope boundary preserved.*

## 4. Corruption and tamper sensitivity (`RERUN_RESULTS.json`)

| Test | Mutation | Result | Detected |
|---|---|---|---|
| earlier report script | `0.3715110066885718` → `0.3715110` in c_G enclosure check | 40/1, exit 1 | yes |
| earlier report checks script | expected `1+3+1+3+15 == 23` → `== 24` | 42/1, exit 0 | yes (summary + hash) |
| earlier report plaquette script | `F(1507, 6144)` → `F(1507, 6145)` | 3/1, exit 0 | yes (summary + hash) |
| earlier report script | `F(51, 121)` → `F(51, 122)` in gamma2 check | 43/1, exit 1 | yes |
| earlier report script | `F(1507, 6144)` → `F(1507, 6145)` in plaquette check | 61/1, exit 1 | yes |
| earlier report script | `g2 = F(51, 121)` → `F(51, 122)` | 36/2, exit 1 | yes |
| earlier report script | `total_pairings == 23` → `== 24` | 37/1, exit 0 | yes (summary + hash) |
| Input tamper 1 | `rg2.txt`: `defined and analytic` → `defined and Xnalytic` | 40/1, exit 1 | yes |
| Input tamper 2 | `sec03.tex`: `\mathcal V_U(z)` → `\mathcal V_U(Y)` | 40/1, exit 1 | yes |
| Pin tamper | copy frozen tree, append bytes to frozen earlier report script, run `verify_pins` | hash mismatch reported | yes |

All 7/7 script mutations, 2/2 input tampers and the pin tamper were detected: `corruption.all_detected = true`, `full_ok = true`.

## 5. Ledger mapping (reproducibility status only; mathematical labels unchanged)

| Ledger item | What the rerun certifies | Reproducibility verdict | Mathematical status unchanged |
|---|---|---|---|
| C11-L1 | earlier report sharp kernel/torus rate constant checks, c0 histogram 1524/622/37, 463 monomials; earlier report/268/269 constant algebra; earlier report Cauchy-min audit arithmetic | CERTIFIED-REPRODUCED (38+41+44+62+38 checks) | `PROVED-CONDITIONAL` on `(LOC2*)`; literal-print O4c `OPEN` |
| C11-L2 | 2 substring locator checks in earlier report with pinned `rg2.txt`/`sec03.tex`; no page-level print audit in any script | CHECK REPRODUCED ONLY; **no label upgrade** | `PROVED-CONDITIONAL` OCR-level; strict print lock `OPEN` |
| C11-L3 | 23 pairings, 463 monomials, 271 weighted, 15D saturation, p0=24 lower/upper tables, Wick oracle, 15D channel split | CERTIFIED-REPRODUCED across 5 scripts (exact outputs byte-match) | `PROVED` exact combinatorics; actual-Wilson downstream `OPEN` |
| C11-L4 | Scheme covariance, shooting log-slope, T1/T5/T2 threshold brackets (M=20/32), contraction-model orbit, CE cascade identities, local plaquette decomposition | CERTIFIED-REPRODUCED; arithmetic only | `c2∞=B_L`, history independence, `B_eff=B_L` for actual Wilson `OPEN` |
| C11-L5 | CE-1/CE-2 growth-law truncation arithmetic (earlier report), contraction model, finite-N lambda checks | CERTIFIED-REPRODUCED (model/truncation arithmetic only) | Abstract infinite-dimensional counterexample is a proof result, not checker-verified; actual Wilson `OPEN` |
| C11-L6 | Conditional B_eff decomposition `c2^0+L(V∞)+Q`, residual-separation arithmetic, local-plaquette finite-model constants | CERTIFIED-REPRODUCED; **no actual Balaban Gaussian-determinant B_eff value is computed** | Pinned Balaban determinant B_eff exact computation `OPEN` |
| C11-L7 | Finite single-plaquette SU(2) Wilson m²=1 exact rational values `1507/6144`, `-167/384`, `1/8`, `5/8`, `0`, `-397/6144`; finite-plaquette sign change | CERTIFIED-REPRODUCED byte-exact | Finite local model only (seed `PROVED`/finite testbed); not 4D |
| C11-L8 | 37-node/39-edge and 22-node/23-edge consumer DAG acyclicity/ancestry checks in earlier report/268 | CERTIFIED-REPRODUCED | Bridge connectivity only; no E/mass-gap witness |

## 6. Bottom line

- Clean rerun of all 7 campaign key-check scripts from frozen SHA-256-pinned copies: **270 PASS / 0 FAIL**, all exit 0, all deterministic, stdout and 13 produced artifacts byte-identical to seed outputs after the single documented timing normalization.
- Runnable manifest + exact dependency list delivered: Python 3.9.6 stdlib only, two pinned source text inputs, no network, no third-party packages; `python3 the working archive/earlier report/rerun/run_manifest.py --full` returns 0 with `full_ok=true`.
- Corruption/tamper sensitivity is total (10/10 tests detected), so the 270 PASS verdict is non-vacuous.
- Actionable defects for consumers: F1 (pinned inputs needed or 2 checks silently SKIP to 39 PASS), F2 (three scripts return exit 0 on FAIL), F3 (timing-line normalization). None changes any mathematical label; all actual 4D SU(2) Wilson targets remain `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
