# Campaign C20 Clean Rerun: Hash-Pinned Isolated Rerun of Key Checks

## Integrator card

- **Claims and labels:** `PROVED` (clean-rerun reproducibility certificate for the pinned finite, model-class and local finite-torus check suites). Four of four targets reproduce with 1,277 PASS and 0 FAIL: 141/0 exact model-class certificate, 946/0 synthesis check suite, 54/0 four-dimensional single-link decimation checks, 136/0 independent referee reimplementation. Each target is executed twice in fresh isolated directories with byte-identical stdout, byte-identical match to its companion log, zero non-stdlib imports or forbidden calls, and one caught tamper test. This is a certified computation/reproducibility result, not a new continuum theorem.
- **Scope:** exact rational/finite algebra, 2D and single-plaquette model classes, finite-torus local single-link decimation checks, and independent reimplementation of model-class constants only. Actual 4D SU(2) Wilson continuum existence, mass gap and the Clay problem remain `OPEN`; the 54/0 decimation checks support the local finite-torus no-go for the single-link Wilson-closure bridge only.
- **Exact constants:** `c = 1/8192 = 2^-13`; `delta = e^c - 1 = 1.2207776338377108e-4`; `a_* = log(1/delta) = 9.0108523115`; `epsilon_c = 1.490298020173e-8`; `x_M = 1.2204796621e-4`. Rerun totals: targets 4/4 PASS; checks 1277/1277 (141 + 946 + 54 + 136); tampers caught 4/4; deterministic runs 8/8; companion-log matches 4/4.
- **Files:** `C20_CLEAN_RERUN.md` (this report); `C20_clean_rerun.py` (harness); `C20_clean_rerun_manifest.json` (runnable manifest); `C20_clean_rerun_config.json` (portable hash-pinned config); `C20_clean_rerun_dependencies.md` (exact dependency list); `C20_clean_rerun_output.txt` (full rerun console record).
- **One-line public summary:** A hash-pinned, isolated, twice-run and tamper-tested clean rerun reproduces 1,277 checks across four campaign C20 suites with zero failures and zero non-stdlib dependencies.
- **Opening exploited:** the prior-wave exact model-class certificate (141 checks), the certified synthesis suite (946 checks), and the newly landed four-dimensional single-link decimation check suite (54 checks) and independent referee reimplementation (136 checks).
- **Ledger item moved:** C20-L8 (final moonshot verdict: checked lemmas or decisive obstruction list) gains a hash-pinned reproducibility certificate for its key finite/model-class checks; supports C20-L4 and C20-L5 by making all pinned constants, tamper sensitivity and dependency claims machine-rerunnable. No proof-status change: actual 4D SU(2) Wilson and Clay stay `OPEN`.

## 1. Result

| Target id | What was rerun | Checks PASS/FAIL | Runs | Deterministic stdout | Companion log matches | Tamper test | Status and label |
|---|---|---|---|---|---|---|---|
| `c25_exact_certificate` | Exact model-class certificate: Thue-Morse trace non-identifiability, 2D SU(2) exact-RG mismatch at `-x^4/24`, loop-moment counterexample, Bessel gap brackets | 141/0 | 2 | yes | yes | flipped `-1/24` to `+1/24`; exit 1, PASS/FAIL 140/1 | PASS; `PROVED` (model class) |
| `synthesis_exact_checks` | Certified synthesis checks: universal thresholds, constants, errata and conflict adjudications | 946/0 | 2 | yes | yes | flipped `c=1/8192` to `1/4096`; exit 1, PASS/FAIL 945/1 | PASS; `PROVED` (synthesis check suite) |
| `four_d_local_decimation_checks` | Four-dimensional SU(2) Wilson one-link decimation: torus incidence (6 plaquettes per link, 15 pairs, six-link loops), character fusion, Fourier support, rational quaternion sanity | 54/0 | 2 | yes | yes | flipped `-1/6` to `+1/6` in the fusion coefficient check; exit 1, PASS/FAIL 53/1 | PASS; `PROVED` (finite-torus local no-go check suite) |
| `independent_referee_checks` | Independent from-scratch reimplementation of the model-class certificate, 2D RG series, loop moments, Bessel brackets and key synthesis constants | 136/0 | 2 | yes | yes | flipped `epsilon_c` string check to `...202`; exit 0 but PASS/FAIL 135/1 and stdout differs | PASS; `PROVED` (independent model-class referee checks) |

**Opening exploited -> result -> ledger status change.** The seed exact certificate and synthesis suite, plus the live four-dimensional decimation and referee suites, were pinned by SHA-256 and rerun from scratch. Result: 4/4 targets and 1,277/1,277 checks reproduce cleanly, with all four tamper tests caught. Ledger change: C20-L8's reproducibility layer is upgraded from inherited single-run logs to an isolated twice-run, hash-pinned, tamper-tested certificate; C20-L2's finite-torus local no-go check suite is confirmed reproducible (54/0). No `OPEN` actual-Wilson root is closed.

## 2. Clean rerun protocol

For every target the harness (`C20_clean_rerun.py`, pure Python 3 stdlib) performs:

1. **Hash pinning:** verifies the exact SHA-256 of the script and its companion log against the pinned manifest; any mismatch is an immediate FAIL.
2. **Static audit:** parses the script AST, records all imported modules, rejects any non-stdlib or relative import, and rejects forbidden file, network, exec, subprocess, pickle or ctypes calls. All four targets imported only Python standard-library modules and made zero forbidden calls.
3. **Isolation:** copies the script alone into a fresh temporary directory and runs it with `python3 -I` in a minimal environment (`PATH`, `TZ=UTC`, `LC_ALL=C`, `LANG=C`). No target read any file or used the network.
4. **Determinism and log match:** runs each script twice in independent fresh directories. Requires exit code 0, expected PASS/FAIL counts parsed from the summary line, byte-identical stdout across both runs, zero stderr, and byte-identical stdout to the pinned companion log. All four targets matched exactly.
5. **Tamper sensitivity:** changes one pinned token in a temporary copy of the script and reruns it. Requires failed exit status or positive FAIL count plus changed stdout. All four tampers were caught, showing the flipped constants are load-bearing checks rather than decorative assertions.

## 3. Manifest, runtime and exact dependencies

- Tested runtime: CPython 3.9.6 on Darwin (macOS), pure Python 3 standard library. No third-party packages, no `pip` installs, no OS packages, no network access, no file reads by targets.
- Observed standard-library modules: `decimal`, `fractions`, `itertools`, `math`, `random`. Per-target lists and exact hashes are in `C20_clean_rerun_dependencies.md` and `C20_clean_rerun_manifest.json`.
- Runtime per isolated run (seconds): `c25_exact_certificate` 25.0 and 26.9; `synthesis_exact_checks` 17.8 and 19.1; `four_d_local_decimation_checks` 24.0 and 23.1; `independent_referee_checks` 24.9 and 31.1; tamper runs 16.7, 18.5, 25.6 and 29.5.
- Manifest summary: `targets_total=4`, `targets_passed=4`, `targets_failed=0`, `total_checks_passed=1277`, `total_checks_failed=0`, `all_deterministic=true`, `all_companion_logs_match=true`, `all_tampers_caught=true`.

## 4. What this certifies and what remains open

- **Certified:** exact source and log hashes, isolated dependency-free execution, deterministic byte-identical output, exact agreement with companion logs, expected PASS/FAIL counts, and load-bearing tamper sensitivity for all four pinned suites.
- **Not certified as new mathematics:** this is a clean-rerun certificate; it does not replace the mathematical proofs or independent review of the underlying results. The referee suite is itself a model-class reimplementation, and the decimation suite establishes only the local finite-torus single-link non-closure obstruction for actual 4D SU(2) Wilson weights at strong coupling.
- **Snapshot scope limit:** the evolving actual-Wilson finite-box numerical kit had no companion log at the snapshot and was not pinned; other in-progress scripts whose logs were empty or contained tracebacks were also excluded. Only completed suites with matching hash-pinned companion logs were packaged.
- **Open:** actual 4D SU(2) Wilson existence, mass gap, continuum limit and the Clay problem remain `OPEN`.

## 5. Reproduce

Place archive copies of the four scripts and four companion logs at the neutral aliases listed in `C20_clean_rerun_dependencies.md` (each copy must match its pinned SHA-256), then run:

```sh
python3 C20_clean_rerun.py --config C20_clean_rerun_config.json \
  --manifest rerun_manifest_out.json --log rerun_out.log
```

Exit status is 0 only if every hash, AST audit, expected count, deterministic repeat, companion log match and tamper test passes.

## 6. Public files

| File | Role |
|---|---|
| `C20_CLEAN_RERUN.md` | This integrator report |
| `C20_clean_rerun.py` | Runnable pure-stdlib clean-rerun harness |
| `C20_clean_rerun_manifest.json` | Pinned manifest with hashes, counts, timings, audits, tamper records, scope verdict |
| `C20_clean_rerun_config.json` | Portable hash-pinned rerun config using neutral artifact aliases |
| `C20_clean_rerun_dependencies.md` | Exact dependency list, module table, hash table and commands |
| `C20_clean_rerun_output.txt` | Full console record of the 4-target clean rerun |

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
