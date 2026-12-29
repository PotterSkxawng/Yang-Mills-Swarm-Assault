# Campaign C20 Clean Rerun: Hash-Pinned Isolated Rerun of Key Computations and Checks

## Integrator card

- **Claims and labels:** `PROVED` (clean-rerun reproducibility certificate for 19 pinned finite, model-class, finite-group, finite-volume and consumer-contract suites). All 19 targets reproduce with 1,923 PASS and 0 FAIL. Each target executes twice in fresh isolated directories with byte-identical stdout, byte-identical match to its companion log, pinned script, log and support SHA-256 hashes, zero unexpected non-stdlib imports or forbidden network or process calls, deterministic created-file behaviour, and one caught single-token tamper test. This is a certified computation and reproducibility result, not a new continuum theorem.
- **Scope:** exact rational and finite algebra, 2D and single-plaquette model classes, finite-group 2D and 3D testbeds, finite-torus local decimation, abstract transfer models, scope-typed consumer constants, and finite-volume actual 4D SU(2) Wilson checks: linkwise and global curvature bounds, the one-site periodic 1^4 exact series and certified intervals, the local six-plaquette star-kernel certified computation, and the finite-torus local single-link closure no-go. Actual 4D SU(2) Wilson continuum existence, thermodynamic limit, mass gap and Clay remain `OPEN`.
- **Exact constants:** `c = 1/8192 = 2^-13`; `delta = e^c - 1 = 1.2207776338377108e-4`; `a_* = log(1/delta) = 9.0108523115`; `epsilon_c = 1.490298020173e-8`; `x_M = 1.2204796621e-4`; `D_* = 2/137`; `C_* = 1708/25`; `q_max = 3416/3425`; linkwise curvature threshold `1/3`; global curvature threshold `1/15`; six-plaquette cumulant `C6` leading term `320 x^6`; `C4` root `beta` in `[1.263165886448230, 1.263165886448697)`. Rerun totals: targets 19/19; checks 1923/1923; tampers caught 19/19; deterministic clean runs 38/38; companion-log byte matches 19/19; script pins 19/19; log pins 19/19; support pins 6/6; AST audits clean 19/19; created-file checks deterministic 19/19.
- **Files:** `C20_CLEAN_RERUN.md` (this report); `C20_clean_rerun.py` (harness); `C20_clean_rerun_manifest.json` (runnable manifest); `C20_clean_rerun_config.json` (portable hash-pinned config); `C20_clean_rerun_dependencies.md` (exact dependency list); `C20_clean_rerun_output.txt` (full console record).
- **One-line public summary:** A hash-pinned, isolated, twice-run and tamper-tested clean rerun reproduces 1,923 checks across 19 Campaign C20 computational suites with zero failures and zero third-party dependencies.
- **Opening exploited:** the four-suite clean-rerun baseline (1,277 checks in the exact model-class certificate, certified synthesis suite, four-dimensional single-link decimation checks and independent model-class referee), plus the completed Campaign C20 key suites not in that baseline: transfer and gap blueprint, finite-volume actual-Wilson curvature, sharp finite-data boundaries, scope-typed consumer contract, Schur-complement no-go, actual 1^4 Wilson series, finite Z2 testbed verifier, repaired gap blueprint and independent replica, local six-plaquette star-kernel certificate, all-coupling single-link Wilson closure no-go, and external-claim transcription checks.
- **Ledger item moved:** C20-L8 (final moonshot verdict: checked lemmas or decisive obstruction list) gains a hash-pinned, isolated, twice-run and tamper-tested clean-rerun certificate over 19 suites and 1,923 assertions. It also supplies reproducibility backing to C20-L4 (statement and constant fidelity), C20-L2 (finite-torus local single-link closure no-go), C20-L3 (finite-volume curvature and finite-group testbeds), C20-L6 (finite-volume 1^4 series and star-kernel local computations) and C20-L7 (external-claim transcription checks). No proof-status change: actual 4D SU(2) Wilson and the Clay statement remain `OPEN`.

## 1. Result

Snapshot UTC: `2026-12-24T01:10:02Z`. All 19 targets passed; the four baseline suites retain their prior SHA-256 pins and reproduce exactly 1,277 checks, and the 15 added suites contribute 646 checks for 1,923 total.

| Target id | What was rerun | Checks PASS/FAIL | Tamper (caught, FAIL count) | Label and scope |
|---|---|---:|---|---|
| `c25_exact_certificate` | Thue-Morse trace non-identifiability, 2D SU(2) exact-RG mismatch, loop-moment counterexample, Bessel gap brackets | 141/0 | caught, 1 | `PROVED` (model class) |
| `synthesis_exact_checks` | Thresholds, constants, errata and conflict adjudications | 946/0 | caught, 1 | `PROVED` (synthesis check suite) |
| `gap_transfer_checks` | Constants, spectral lemma, exact scaling families, free-scalar obstructions | 26/0 | caught, 5 | `PROVED` (model-class transfer checks) |
| `four_d_local_decimation_checks` | Torus incidence, character fusion, Fourier support, rational quaternion sanity | 54/0 | caught, 1 | `PROVED` (finite-torus local no-go check suite) |
| `curvature_checks` | Finite-volume 4D SU(2) Wilson linkwise curvature ceiling and global Hessian bound | 51/0 | caught, 1 | `PROVED` (finite-volume actual-Wilson curvature check suite) |
| `independent_referee_checks` | Independent from-scratch reimplementation of the model-class certificate and constants | 136/0 | caught, 1 | `PROVED` (independent model-class referee checks) |
| `referee_gap_checks` | Independent referee checks for transfer and gap blueprint constants | 17/0 | caught, 1 | `PROVED` (independent model-class referee checks) |
| `referee_decimation_precheck` | Independent precheck of six incident plaquettes, fifteen six-link loops and L=4 incidence | 21/0 | caught, 1 | `PROVED` (independent finite-torus referee checks) |
| `referee_finite_data_checks` | Independent referee checks for trace determinacy, Gauss loop measures and seed dimension audit | 30/0 | caught, 1 | `PROVED` (independent model-class referee checks) |
| `finite_data_checks` | Sharp finite-data boundaries: Newton determinacy, minimal realizations, Gauss witnesses, N=5 atom comparison | 116/0 | caught, 1 | `PROVED` (model-class boundary check suite) |
| `consumer_contract_checks` | E constants, root brackets, H2 gap ratio, flux-sector constants, Schur witnesses | 45/0 | caught, 3 | `PROVED` (consumer-contract check suite) |
| `schur_complement_checks` | Exact rational two-by-two and three-by-three Schur witnesses, sharp scalar bound, threshold equivalence | 66/0 | caught, 1 | `PROVED` / `COUNTEREXAMPLE` (finite-dimensional model-class check suite) |
| `wilson_1site_series_checks` | Exact rational moments and certified Chebyshev-Bessel intervals for actual 4D SU(2) Wilson on periodic 1^4 | 36/0 | caught, 1 | `PROVED` (finite-volume exact and certified interval checks) |
| `z2_testbed_verify_checks` | Finite Z2 2D and 3D landscape counts, heat-bath spectral brackets and report hygiene | 98/0 | caught, 1 | `PROVED` (finite-group testbed verifier) |
| `gap_repair_checks` | Spectral-variance identity, one-step Poincare equivalence, nontrivial and trivial scaling families, trace bound, Laplace gap lemma | 27/0 | caught, 6 | `PROVED` (model-class repair check suite) |
| `star_kernel_certified_checks` | Actual 4D SU(2) Wilson six-plaquette star kernel: exact log-F and cumulant series, certified intervals, C4 root bracket, corruption rejection | 38/0 | caught, 1 | `PROVED` (finite-volume local exact and certified computation) |
| `referee_gap_repair_checks` | Independent replica for the repaired gap blueprint: two reversible two-state families, exact rescaled gaps, trace bound | 18/0 | caught, 4 | `PROVED` (independent model-class referee checks) |
| `external_scout_checks` | External-claim constants: StarCert arithmetic, inherited transfer and curvature constants, Yates thresholds, Yi Yu endpoint and transfer constants, GF(2) sector count | 32/0 | caught, 1 | `PROVED` (external-claim transcription check suite) |
| `all_coupling_closure_no_go_checks` | Six-link central-flip annihilator, star combinatorics, Bessel-log finite difference, corruption rejection | 25/0 | caught, 1 | `PROVED` / `COUNTEREXAMPLE` (finite-volume actual-Wilson local no-go check suite) |

**Opening exploited to result to ledger status change.** The pinned baseline and the completed key Campaign C20 suites were hash-pinned and rerun from scratch. Result: 19/19 targets and 1,923/1,923 checks reproduce cleanly with all 19 tamper tests caught and all 38 clean runs deterministic. Ledger change: C20-L8's reproducibility layer is upgraded from a four-suite, 1,277-check clean-rerun baseline to a 19-suite, 1,923-check isolated, hash-pinned, tamper-tested certificate, with independent referee, repaired-gap, finite-volume actual-Wilson, all-coupling local no-go and external-claim checks included. No `OPEN` actual-Wilson root is closed; actual 4D SU(2) Wilson and Clay remain `OPEN`.

## 2. Clean rerun protocol

For every target the harness (`C20_clean_rerun.py`, pure Python 3 stdlib) performs:

1. **Hash pinning:** verifies the exact SHA-256 of the script, companion log and every declared support file against the pinned config; any mismatch is an immediate FAIL. Script pins 19/19, log pins 19/19 and support pins 6/6 matched.
2. **Static AST audit:** parses each script, records imported modules and rejects unexpected non-stdlib imports, relative imports, `open` in sealed targets, dynamic execution, network, subprocess, pickle, ctypes and OS process calls. Sealed targets must have zero file I/O. Data-pinned targets may read their hash-pinned support files. Sandbox-io targets may write only inside the fresh temporary directory, and produced files are checked against the declared list.
3. **Three isolation tiers:** 16 sealed targets run as a script-only copy with zero file I/O; 2 data-pinned targets receive declared hash-pinned support files (four JSON and report support files for the Z2 verifier; a pure-stdlib support module and pinned series data for the 1^4 Wilson series); 1 sandbox-io target writes only `certificate.json` and `certify.log` inside its isolated directory. Every run uses a fresh temporary directory, a script-only or declared-support copy, the minimal environment `PATH`, `TZ=UTC`, `LC_ALL=C`, `LANG=C`, and an isolated interpreter invocation. Data-pinned local-module runs prepend only their fresh temporary directory to `sys.path`.
4. **Determinism and log match:** runs each script twice in independent fresh directories. Requires exit code 0, zero stderr, expected PASS/FAIL counts, byte-identical stdout across both runs, byte-identical created-file lists across both runs, and byte-identical match to the pinned companion log. All 19 targets passed both runs and all 19 companion logs matched byte-for-byte.
5. **Tamper sensitivity:** changes one exact token in a temporary script copy and reruns it. Requires changed stdout together with a failed exit status or changed failing-assertion counts. All 19 tamper tests were caught, each with a nonzero FAIL count (range 1 to 6 failed assertions).

## 3. Manifest, runtime and exact dependencies

- Tested runtime: CPython 3.9.6 on Darwin, pure Python 3 standard library. No third-party packages, no `pip` installs, no OS packages, no network access, no file reads by sealed targets.
- Standard-library modules observed across targets: `collections`, `copy`, `decimal`, `fractions`, `functools`, `itertools`, `json`, `math`, `os`, `random`, `sys`. Declared local support module observed: `engine_packed` (data-pinned 1^4 series target only). Per-target module, file-I/O and created-file lists are in `C20_clean_rerun_dependencies.md` and `C20_clean_rerun_manifest.json`.
- Runtime: 38 clean isolated runs totalled about 82.2 seconds (one clean pass about 41.9 seconds; slowest targets were the star-kernel and 1^4 series certificates at roughly 2 to 6 seconds per run). Tamper runs are additional and recorded in the manifest.
- Manifest summary: `targets_total=19`, `targets_passed=19`, `targets_failed=0`, `total_checks_passed=1923`, `total_checks_failed=0`, `all_deterministic=true`, `all_companion_logs_match=true`, `all_companion_logs_exact_bytes_match=true`, `all_hash_pins_matched=true`, `all_tampers_caught=true`, `all_sealed_audits_clean=true`, `all_created_files_deterministic=true`.

## 4. What this certifies and what remains open

- **Certified:** exact script, log and support hashes; isolated dependency-free execution; deterministic byte-identical output and created-file behaviour; exact agreement with pinned companion logs; expected PASS/FAIL counts; clean AST audits; and load-bearing tamper sensitivity for 19 pinned suites covering 1,923 assertions.
- **Not certified as new mathematics:** this is a clean-rerun certificate; it does not replace the mathematical proofs or independent human review of the underlying results. Actual-Wilson targets remain finite-volume local statements: finite-torus curvature checks, the periodic 1^4 one-site series, the local six-plaquette star kernel and the finite-torus local single-link closure no-go. None is a continuum, thermodynamic-limit, mass-gap, OS-reconstruction or Clay theorem.
- **Snapshot scope limit:** two in-progress campaign sibling scripts at snapshot exited nonzero with failing assertions (52 PASS / 2 FAIL and 63 PASS / 1 FAIL) and were excluded; numerical finite-box Monte Carlo scripts and other in-progress files without a matching companion log were also excluded. Only completed green suites with matching pinned stdout were packaged. The live wave may land later revisions not covered by this snapshot hash.
- **Open:** actual 4D SU(2) Wilson existence, thermodynamic and continuum limits, mass gap and the Clay problem remain `OPEN`.

## 5. Reproduce

Place archive copies of the pinned inputs at the neutral aliases listed in `C20_clean_rerun_dependencies.md` (each copy must match its pinned SHA-256), then run:

```sh
python3 C20_clean_rerun.py --config C20_clean_rerun_config.json \
  --manifest rerun_manifest_out.json --log rerun_out.log
```

Exit status is 0 only if every hash, AST audit, expected count, deterministic repeat, created-file check, companion log match and tamper test passes.

## 6. Public files

| File | Role |
|---|---|
| `C20_CLEAN_RERUN.md` | This integrator report |
| `C20_clean_rerun.py` | Runnable pure-stdlib clean-rerun harness |
| `C20_clean_rerun_manifest.json` | Pinned manifest with hashes, counts, runtimes, audits, tamper records, tiers and scope verdict |
| `C20_clean_rerun_config.json` | Portable hash-pinned rerun config using neutral artifact aliases |
| `C20_clean_rerun_dependencies.md` | Exact dependency list, module and file-I/O table, hash tables and commands |
| `C20_clean_rerun_output.txt` | Full console record of the 19-target clean rerun |

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
