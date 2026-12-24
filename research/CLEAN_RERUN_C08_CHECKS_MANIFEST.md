# Integrator card

- **Exact claims / labels:**
  1. `PROVED` (machine-checkable reproducibility; finite/testbed scripts): all eight C08 seed check scripts rerun cleanly from byte-identical pinned copies in fresh empty working directories under an isolated environment and the system CPython 3.9.6: exit 0, stderr empty, fresh stdout byte-identical to each deposited `.log`, summary PASS counts match the claims (22, 31, 335, 164, 322), both regenerated JSON result files are byte-identical to the deposited JSON, every static import is stdlib or a copied sibling module, and no unexpected files appear. The campaign chief's erratum check (`earlier report`) also reruns cleanly: 14 `PASS` lines in 7 sections, 0 FAIL, byte-identical stdout/log. Aggregate 9/9 jobs clean, 888 `PASS` lines, 0 `FAIL`.
  2. `COUNTEREXAMPLE` (exact rational, constrained layered sign-character model; campaign chief erratum, arithmetic independently rerun here): the earlier report phase-selection bound `||P_x phi||^2 <= m^4` is false; at `M=4, n=2, m=1/2` exact `E[(P_x phi)^2] = 1/10 > 1/16 = m^4`. The earlier report `checks.py` 335-PASS run does **not** certify that bound: its two-line toy is the degenerate `K=1` case (`E[delta^2] = m^2`), which hides the odd-`T` exterior latent-`tau` posterior factor.
  3. `OPEN` (scope ceiling): no result here is a theorem about the actual finite-beta 4D SU(2) Wilson measure. Script/log reproducibility is not theorem truth, and this package never upgrades one into the other.
- **Scope:** reproducibility of pinned finite/testbed and constrained pure-link checks only. Actual-Wilson `(H2)_diag`, `(H2)`, `(H1)`, `BP_loc`, `(X_avg)`, `(BL)`, UV-wing, and the Clay mass gap remain `OPEN`.
- **Constants:** summary counts 22 / 31 / 335 / 164 / 322 / 14 (detail PASS lines) and 7 sections, all with FAIL=0; exact counterexample witness `1/10 > 1/16` (ratio `8/5`), corrected per-mode ceiling `m^2` (`=1/4` at `m=1/2`), surviving separator inputs `9/64 * L0/n0` at `m=1/2` and `BP_loc(n',1)`; interpreter CPython 3.9.6 (Clang 21.0.0), macOS arm64.
- **Files:** `REPORT.md`, `run_all.py`, `MANIFEST.json`, `RESULTS.json`, `run_all.log`, `README.md`, `_clean_runs/` (fresh stdout/stderr for jobs whose output was retained), all under `the working archive report/`.
- **One-line public summary:** A hash-pinned, dependency-audited clean-room rerun reproduces every C08 seed check log byte-for-byte (9/9 jobs, 888 PASS, 0 FAIL) and confirms the exact `1/10 > 1/16` counterexample to the layered `m^4` phase bound, while keeping script reproducibility strictly separate from theorem truth.
- **Opening exploited:** deposited pure-stdlib exact check scripts and logs of the campaign seeds (C13/C15/C21/C22: `earlier report`, `earlier report` full/twist/4x4, `earlier report`, `earlier report`, `earlier report`, `earlier report`), plus the chief erratum check `earlier report/checks.py` reproducing the `1/10 > 1/16` witness.
- **Ledger item moved:** **C08-L7** (composite split/capacity constants and counterexample separators), with reproducibility backing for checks cited by C08-L2/L4/L5/L6. Status change: certified clean-rerun manifest for the surviving separator evidence (`E+FVC+(H1)+RP+BP_loc(n',1) =>/=> (H2)_diag`, `C_A >= (9/16)m^2 L0/n0`); the `BP_loc(n',15/16)` strengthened citation stays withdrawn; the `m^4` phase bound is `COUNTEREXAMPLE`; actual-Wilson implication remains `OPEN`.

---

# Clean-room rerun manifest for the C08 seed computations

## 1. Result

The repository's campaign C08 rests on exact finite/testbed computations deposited as pure-stdlib Python check scripts. This report packages an independent clean rerun of every seed check plus the chief's erratum check, with one runnable manifest.

Fresh rerun verdict (details in `RESULTS.json`):

| Job | Seed entry | Pinned script SHA-256 (prefix) | Fresh result | Seconds | Verdict |
|---|---|---|---|---:|---|
| 1 | `the working archive report/checks.py` | `df06dc4aa6fa` | 22 PASS / 0 FAIL; stdout = log bytes | 0.226 | PASS |
| 2 | `the working archive report/z2_2x2_full_exact.py` | `15ef8b1306c0` | exit 0; stdout = log bytes; regenerated JSON = deposited JSON | 52.205 | PASS |
| 3 | `the working archive report/z2_2x2_twist_exact.py` (+ sibling `z2_2x2_full_exact.py`) | `41e6c4c9bd9c` | exit 0; stdout = log bytes; regenerated JSON = deposited JSON | 133.546 | PASS |
| 4 | `the working archive report/z2_4x4_haar_frontier.py` | `7380904c0fe4` | exit 0; stdout = log bytes | 7.169 | PASS |
| 5 | `the working archive report/checks.py` | `430ceeb315c1` | 31 PASS / 0 FAIL; stdout = log bytes | 0.127 | PASS |
| 6 | `the working archive report/checks.py` | `0adc8db0a2d9` | 335 PASS / 0 FAIL; stdout = log bytes | 9.093 | PASS |
| 7 | `the working archive report/checks.py` | `48d7bab4032a` | 164 PASS / 0 FAIL; stdout = log bytes | 2.623 | PASS |
| 8 | `the working archive report/checks.py` | `559a6f34bec2` | 322 PASS / 0 FAIL; stdout = log bytes | 45.203 | PASS |
| 9 | `the working archive report/checks.py` | `33ac580827e1` | 14 PASS lines / 7 sections, 0 FAIL; stdout = log bytes | 37.115 | PASS |

Totals: **9/9 jobs ok**; 874 + 14 = **888 PASS lines**, **0 FAIL**; zero bytes of stdout drift against all nine deposited logs; both regenerated JSON artifacts byte-identical (SHA-256 `f9fa3e0c30de...` and `7064313b45b1...`); stderr empty everywhere; no unexpected files created in any clean cwd.

## 2. Method

Each job in `run_all.py` performs, in order:

1. **Pin check.** SHA-256 of every seed script, deposited log, and deposited output JSON is compared with the pin in `MANIFEST.json`. The job refuses to run on any mismatch.
2. **Isolated copy.** The clean run directory `_clean_runs/<job>/cwd/` is removed and recreated empty; seed files are copied byte-identically into it; the seed directory is never used as cwd.
3. **Clean execution.** Command `python3 -E -s <entry>` with minimal environment `PATH=/usr/bin:/bin:/usr/sbin:/sbin`, `LC_ALL=C`, `PYTHONIOENCODING=utf-8`, `PYTHONNOUSERSITE=1` and no `PYTHONPATH`; timeout 1800 s; stdout/stderr/exit captured.
4. **Log fidelity.** Fresh stdout bytes are compared with the deposited log bytes; a normalised comparison is also recorded and any first differing line reported. No job required normalisation.
5. **Independent counts.** The summary count is parsed from fresh stdout and compared with the claimed value; detail `PASS`/`FAIL` lines are tallied directly from fresh stdout, never copied from the seed log.
6. **Artifacts.** Regenerated `z2_2x2_full_results.json` and `z2_2x2_twist_results.json` are compared byte-for-byte with the deposited JSON.
7. **Dependency audit.** An AST walk over every copied file lists all top-level imports; each must be stdlib according to `importlib.util.find_spec` resolved under the interpreter's stdlib path, or be a sibling module copied into the cwd. Dynamic imports (`__import__`, `import_module`) are flagged (none found).
8. **Hygiene.** stderr must be empty; the clean cwd must contain exactly the copied inputs and expected regenerated outputs.

Provenance note (also in `README.md`): the eight seed jobs were cleanly rerun in the first pass (`2026-12-23T18:20:41Z`, isolated cwds as above; total ~250.2 s run time). A post-hoc bug in the static import classifier mislabelled builtin modules (`sys`, `itertools`) as non-stdlib, making five records report `ok=False` despite every execution check passing; fixing only that classifier changed no execution measurement. The final pass (`2026-12-23T19:06:16Z`) ran `python3 run_all.py --reuse-verified`, which reused the eight verified records after re-checking every pin and interpreter match, and freshly reran job 9 (`earlier report`) under the corrected driver. The flag never bypasses a pin mismatch or a failed check; the default invocation without the flag freshly reruns all nine jobs. Fresh stdout for job 2's first pass was overwritten by an aborted rerun during a host load spike and is not retained as a file; its byte-equality verdict and stdout SHA-256 are recorded in `RESULTS.json`.

## 3. Exact dependency list

- **Interpreter:** system CPython 3.9.6 (`Clang 21.0.0`), executable `/Applications/Xcode.app/Contents/Developer/usr/bin/python3`, platform `macOS-27.2.1-arm64-arm-64bit`; exact strings recorded under `MANIFEST.json.python`.
- **Third-party packages:** none. No pip, no virtualenv, no compiled extension, no network access, no files read outside the repository.
- **Stdlib modules used by all seeds (union):** `collections`, `fractions`, `itertools`, `json`, `math`, `random`, `sys`.
- **Local module dependency:** only `z2_2x2_twist_exact.py` imports a sibling, `z2_2x2_full_exact.py`; both are pinned and copied into the same clean cwd. All other seeds are self-contained single files.
- **Pinned files:** 9 scripts, 9 logs, 2 output JSON files, with full SHA-256 values in `MANIFEST.json`.
- **Run environment:** four variables listed in §2; values recorded under `MANIFEST.json.run_env`.

## 4. What the rerun does and does not certify

**Certified (reproducibility).** Every deposited check log is exactly reproducible from its pinned script, with the claimed PASS counts and no hidden dependency, nondeterminism observed, or filesystem side effect beyond the declared JSON outputs. In particular:

- `earlier report` exact tables (`C_sec^(1) = 79/20, 101/18, 4019/576, 730531/69632`; ladder identities), 22 checks.
- `earlier report` exact rational brackets for 2D Z2 2x2 -> 1x1 full-vs-gauge-invariant H2 (e.g. `1/lambda_min^perp` brackets `1`, `2.0176724547`, `13.0067273848`), twisted flux-sector table, and the 4x4 -> 2x2 product-Haar frontier `(C_A^min, C_B^min) = (1/2, 1/4)` with 131072 cycles and 31 coarse-measurable cycles.
- `earlier report` Gaussian all-chaos barrier checks, 31 PASS.
- `earlier report` layered finite-group algebra: `varpi=1-m^4=15/16`, coefficient `(9/16)m^2=9/64`, `D*=2/137`, sign-character tables `S3,D8,S4`, 256-configuration two-line toy; 335 PASS.
- `earlier report` nonabelian flat-coarse `BP_loc` and orbit table; 164 PASS (fixed seed 370).
- `earlier report` deterministic common-mode `BP_loc(n',1)`, seam cancellation, ANOVA and gauge-covariance ordering repair; 322 PASS.
- `earlier report` exact `E[delta^2]` ladder, probe values `1/10, 31/205, 5471/29930, 29/224`, and counterexample `1/10 > 1/16`; 14 PASS lines.

**Not certified (theorem truth).** A PASS line in a seed script proves only what the script computes. `earlier report/checks.py` passes 335 checks but its accompanying phase bound `||P_x phi||^2 <= m^4` is false: the two-line toy used `K=1` non-hit line, the degenerate case where `E[delta_out^2] = m^2`, so `m^2 E = m^4`; at legal `K >= 240` the odd-`T` posterior gives `E[delta_out^2] -> 1`, and the minimal exact witness `M=4, n=2, m=1/2` yields `E[(P_x phi)^2] = 1/10 > 1/16`. The clean rerun of `earlier report/checks.py` independently confirms both the witness and the corrected per-mode ceiling `m^2`. The gauge-invariant `BP_loc(n',1-m^4)` inequality itself is not refuted by this non-gauge-invariant mode witness and remains `OPEN`; the repair target is `BP_loc(n',1-m^2)` (`3/4` at `m=1/2`).

**Surviving ledger content (C08-L7).** The separator conclusion `E+FVC+(H1)+RP+BP_loc(n',1) =>/=> (H2)_diag` survives independently of the refuted phase bound via the deterministic common-mode layered model (`E'=0`, `Var=v>0`, `C_A=+inf`, any compact group with a nontrivial character, `BP_loc(n',1)`), and the full-support sign-character capacity `C_A >= (9/16)m^2 L0/n0` (`= 9L0/(64n0)` at `m=1/2`) survives because it does not use the phase bound. The `BP_loc(n', 15/16)`-specific strengthened hypothesis is withdrawn. The actual-Wilson implication remains `OPEN`, with the missing input being finite-beta isotropic temporal-spatial plaquette curvature coupling controlling nonlocal/wrapping hidden holonomy modes.

## 5. Reproduction

```sh
cd the working archive report
python3 run_all.py                 # fresh clean rerun of all 9 jobs, writes MANIFEST/RESULTS
# or
python3 run_all.py --reuse-verified  # reuse only pin-matched, interpreter-matched passing records
```

`MANIFEST.json` holds the pins and dependency list; `RESULTS.json` holds per-job checks, hashes, timings, import audits, and provenance; `run_all.log` holds the console summary; `_clean_runs/` retains fresh stdout/stderr where available. Exit code 0 iff 9/9 jobs pass all checks.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
