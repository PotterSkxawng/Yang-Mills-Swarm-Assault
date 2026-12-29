# Clean-Rerun Package: Hash-Pinned Isolated Reproduction of Counterexample and Obstruction Bridge-Lemma Checks

## Integrator card

- **Claims and labels:** `PROVED` (clean-rerun reproducibility certificate for 13 pinned finite, model-class, finite-group and local finite-torus check suites). All 13 of 13 targets reproduce with 1,254 PASS and 0 FAIL in byte-identical twice-run isolated execution; 13 of 13 companion logs match; 13 of 13 single-token tamper flips are caught; AST audit finds zero non-stdlib imports across all targets and zero forbidden calls in 12 of 13 targets, with exactly one declared self-log write waiver. This is a certified computation and reproducibility result, not a new continuum theorem. Actual 4D SU(2) Wilson continuum existence, mass gap and the Clay problem remain `OPEN`.
- **Scope:** exact rational and finite-dimensional algebra, 80-digit Decimal constant re-derivation, finite-group and reflection-positive model-class testbeds, actual 4D SU(2) Wilson finite-torus local single-link decimation checks, and actual finite-volume curvature checks. No toy, finite-model or local finite-torus result is presented as an actual-Wilson continuum or mass-gap proof.
- **Exact constants re-verified:** `c = 1/8192`; pinning `q = 2^34/63^8` with `q < c` and exponent `R = 8` minimal; `rho0 = 0.4328813542056263...`; `L0 = 0.5671867453025691...`; 2D thresholds `s_Z2 = 2.1225989154221008065...` and `s_SU2 = 2.122598950805486883...` with gap `3.538338608e-8`; fixed-box `q_T <= 186/2821` and `X >= log(60/31) > c`; 6 incident plaquettes per 4D link, 15 unordered pairs, each pair loop using 6 distinct remaining links, coefficient `beta^2/8` per loop with `x^2/2 - x^4/6 + O(x^6)` for `(c_{1/2}/c0)^2/2`; corrected 4-star coherence `R_coh(4) = 1044495/16399` and `R_w(4) = 1044495/1572608`; 8-star `R_w = 2n'/(n'+8)` and `L = 2/(n'+8)`; curvature thresholds `beta = 1/3` (linkwise) and `beta = 1/15` (global CD); Schur relative-gap witness `0.1812010931647328... < 1/5`; finite-group census minimum `kappa3(S3) = 21`. Rerun totals: targets 13/13; checks 1254/1254 (11 seed suites with 1210 checks plus 44 independent re-checks); tamper flips caught 13/13; deterministic runs 26/26; companion logs matched 13/13; stdlib-only 13/13.
- **Files:** `REPORT.md` (this report); `clean_rerun.py` (pure-stdlib harness); `clean_rerun_config.json` (hash-pinned runnable configuration); `manifest.json` (machine-readable run record with hashes, audits, counts and timings); `rerun.log` (full console record); `independent_c21_checks.py` (from-scratch stdlib re-derivation); `independent_c21_checks.log` (its console record); `DEPENDENCIES.md` (exact dependency list and per-target hash table).
- **One-line public summary:** A hash-pinned, isolated, twice-run and tamper-tested clean rerun reproduces 1,254 checks across 13 counterexample and obstruction suites with zero failures, zero nondeterminism and zero non-stdlib dependencies.
- **Opening exploited:** the prior-wave counterexample and obstruction reports whose load-bearing bridge-lemma verdicts are backed by pure-stdlib check suites: the floor-free rescaling obstruction and 2D threshold separation, the coarse spatial-link transfer-spectrum counterexample, the positive-twist reflection-positive thermal-switching witness, the fibre-margin/Schur sharp-constant certificate and finite Z2 block testbed, the layered separator and H1-H2 counterexamples, the total-contraction and neutral-mode boundary counterexamples, the four-dimensional single-link Wilson decimation no-go, the finite-volume curvature obstruction, the Schur-complement gap-persistence refutation, and the finite-group separator census.
- **Ledger item moved:** C21-L1 (bridge-lemma enumeration with verdict and counterexample tests) and C21-L8 (counterexample/obstruction ledger delivery) gain a hash-pinned reproducibility certificate: every pinned check suite behind the selected kills reproduces 1254/1254 with 13/13 tamper sensitivity and exact dependency recording. No proof-status change: actual 4D SU(2) Wilson and Clay remain `OPEN`.

## 1. Opening exploited -> result -> ledger status change

**Opening.** The counterexample and obstruction campaign rests on finite, algebraic, model-class and local finite-torus verdicts that are individually backed by stand-alone `checks.py` suites and companion logs. Those logs were single-run records: they did not uniformly pin source hashes, rerun in isolated mode, require byte-identical repeated stdout, or test whether flipping a load-bearing constant is actually caught.

**Result.** `clean_rerun.py` pins each source script and companion log by SHA-256, audits imports and forbidden calls by AST, copies each script alone into a fresh temporary directory, runs it twice under `python3 -I` with a minimal environment, checks exit status, expected PASS/FAIL counts, byte-identical stdout across runs, and byte-identical companion-log agreement under an explicitly declared normalization, then flips one load-bearing token per target and requires the script to fail or change its PASS/FAIL summary. A separate `independent_c21_checks.py` re-derives the headline arithmetic from scratch without importing or executing any seed script.

**Result matrix.** Final run: 13 targets, 13 passed, 1254 checks passed, 0 failed, 13 tamper flips caught, 26 deterministic runs, 13 companion logs matched, 13 stdlib-only AST audits.

**Ledger status change.** The reproducibility layer of C21-L1 and C21-L8 moves from inherited single-run logs to an isolated, hash-pinned, twice-run, tamper-tested certificate covering 13 suites and 1254 checks. The actual-Wilson root items remain `OPEN`.

## 2. Result matrix

| Target (neutral label) | What is rerun | Checks PASS/FAIL | Log comparison | Tamper flip caught |
|---|---|---|---|---|
| Coarse-transfer counterexample suite | Finite GF(2) gauge dimensions, 90-digit Decimal 2D thresholds, aligned-plane intertwining enumeration | 31 / 0 | exact | yes, 30/1 |
| Flux-switching witness suite | Exact finite-rank reflection-positive centre-graded sector traces, gap ordering, twisted-ratio positivity and thermal switching | 32 / 0 | stdout plus declared `EXIT=0` wrapper suffix | yes, 27/5 |
| Fibre-margin/Schur suite | Exact rational block sandwich, unbounded-gap `T_c` family, multi-channel and random-block PSD certificates | 90 / 0 | exact | yes, 89/1 |
| Finite Z2 fibre testbed suite | Exact rational sandwich and Schur constants plus 1D Z2 block-map operator spectra and eigenspaces | 123 / 0 | exact | yes, 122/1 |
| Separator counterexample suite | Exact rational constrained-class separator and character testbed counterexamples | 75 / 0 | exact | yes, 74/1 |
| Layered-separator suite | SU(2) character norms, variance identity, density bounds, finite-group specializations | 491 / 0 | stdout with `== ` section-header lines removed | yes, 459/32 |
| Total-contraction counterexample suite | Exact rational sequences, capacity contraction counterexample, high-precision Decimal brackets | 29 / 0 | exact | yes, 28/1 |
| Neutral-mode boundary suite | Exact rational recurrences, hidden-Q visibility, neutral-mode residual and rotation quadratic means | 20 / 0 | exact | yes, 19/1 |
| Wilson single-link no-go suite | 4D torus incidence, 6 plaquettes per link, 15 six-link loops, character fusion, Fourier support, rational quaternion sanity | 54 / 0 | exact | yes, 53/1 |
| Curvature obstruction suite | Quaternion SU(2) geometry, plaquette Hessian formula, torus incidence, beta=1/3 witness and global bounds | 51 / 0 | exact | yes, 50/1 |
| Schur-complement gap refutation suite | Exact rational 2x2/3x3 witnesses, relative-gap certificate, sharp scalar bound and threshold | 66 / 0 | exact | yes, 65/1 |
| Finite-group separator suite | Commuting-tuple census on 13 groups, sharp nonabelian kappa2/kappa3 bounds, errata witnesses and Decimal defect constants | 148 / 0 | exact | yes, 147/1 |
| Independent from-scratch recheck | 44 exact/Decimal re-derivations spanning rescaling constants, flux-switching witness, coherence/fibre arithmetic, 4D decimation geometry and beta^2/8 series, curvature and Schur witnesses | 44 / 0 | exact | yes, 37/7 |

The full per-target hashes, audit records, timings and tamper details are in `manifest.json`; the exact dependency table is in `DEPENDENCIES.md`.

## 3. Clean-rerun protocol

For every target the harness (`clean_rerun.py`, pure Python 3 standard library) performs:

1. **Hash pinning:** verifies the exact SHA-256 of the source script and its companion log against `clean_rerun_config.json`; any mismatch is an immediate failure.
2. **Static audit:** parses the script AST, records all imported modules, rejects any non-stdlib or relative import, and rejects forbidden file, network, exec, subprocess, pickle or ctypes calls. Only one call is waived: the layered-separator script writes its own `checks.log` inside the script's isolated temporary directory via `__file__`; it reads no external file and touches no source path. The waiver is recorded in the manifest and dependency list.
3. **Isolation:** copies the script alone into a fresh temporary directory and runs it under `python3 -I` with a minimal environment (`PATH`, `TZ=UTC`, `LC_ALL=C`, `LANG=C`). The temporary directory is deleted after each run.
4. **Determinism and log match:** runs each script twice in independent fresh directories. Requires exit code 0, expected PASS/FAIL counts parsed from the summary line, byte-identical stdout across both runs, zero stderr, and companion-log agreement under the target's declared comparison mode. Twelve targets match exactly; the flux-switching stored log appends an outer wrapper `EXIT=0` line, and the layered-separator stored log omits seven `== ` section-header lines printed by the script. Both normalizations are explicit in the configuration and verified byte-for-byte after the declared transformation.
5. **Tamper sensitivity:** replaces one pinned token in a temporary copy and reruns it. Requires a changed stdout and either a nonzero exit or a positive FAIL count. All 13 tampers were caught.

During package development the first tamper choice for the coarse-transfer suite changed only the last decimal digit of a reference value that is compared with tolerance `1e-15`; the tamper correctly went uncaught and the manifest flagged the target as failing. The tamper token was replaced by a clearly load-bearing change of the leading digit (`2.12...` to `3.12...`), after which the flip is caught (30 PASS / 1 FAIL). The first attempt also exposed the self-log write in the layered-separator script through AST audit; it was recorded as the single declared waiver. The final manifest records zero issues on all 13 targets.

## 4. Independent from-scratch checks

`independent_c21_checks.py` imports only the Python standard library, reads no files, and does not import or execute any seed script. It re-derives 44 checks:

- **Rescaling constants:** `c = 1/8192`, exact pinning inequality `2^34 * 8192 < 63^8`, failure at exponent 7, floor exponent inequality, `rho0 = 0.432881354...`, `L0 = 0.567186745...`, equal-gap `d=2` counterexample arithmetic, `s_Z2`, bisection of `s_SU2` with theta series, strict gap `3.538338608e-8`, and fixed-box `q_T <= 186/2821`.
- **Flux-switching witness:** exact sector traces, gap ordering `5/2 < 4`, switching at `T=1` versus `T=2`, strict rate `2(5/8)^T < 1` for `T >= 2`, zero-flux dominance, and strict positivity of all seven twisted ratios for `T = 1..12`.
- **Coherence and fibre arithmetic:** corrected 4-star formulas, 8-star formula and Lemma L violation for `n' > 8`, equality at `n' = 8`, and the fibre-only Schur blow-up values `100/19 < 10000/199 < 1000000/1999`.
- **Four-dimensional decimation geometry:** independent construction of the `L=4` torus, count of 6 incident plaquettes, 15 pair loops with 6 distinct links each avoiding the decimated link, distinct edge sets, at most 2 shared links with any remaining plaquette, exact truncated SU(2) character series, fusion identity through degree 8, and coefficient `x^2/2 - x^4/6` yielding `beta^2/8` per pair loop.
- **Curvature and Schur witnesses:** exact thresholds, rational certificate `y = 111/100`, `p(y) = 1/1000 > 0`, `y^2 <= 12500/10000`, relative gap `0.181201093... < 1/5`, and the extremal `c = 9/16` and threshold `c = 1/3` eigenvalues.

The independent script reports `SUMMARY PASS=44 FAIL=0`.

## 5. Manifest, runtime and exact dependencies

- Tested runtime: CPython 3.9.6 on Darwin arm64 (macOS), pure Python 3 standard library.
- Observed target imports: `cmath`, `decimal`, `fractions`, `itertools`, `math`, `os`, `random`, `sys`.
- Harness imports: `argparse`, `ast`, `concurrent.futures`, `hashlib`, `json`, `os`, `platform`, `re`, `shutil`, `subprocess`, `sys`, `tempfile`, `time`.
- No third-party packages, no `pip` installs, no OS packages, no network access, no Lean.
- On an idle machine the complete 13-target run (two isolated runs plus one tamper run per target, six workers) finished in 8.1 seconds wall clock, with individual isolated runs between 0.43 and 3.34 seconds. The manifest records each run's measured time; the earlier run under heavy machine load was slower but not used.
- Manifest summary fields: `targets_total = 13`, `targets_passed = 13`, `targets_failed = 0`, `total_checks_passed = 1254`, `total_checks_failed = 0`, `all_deterministic = true`, `all_companion_logs_match = true`, `all_tampers_caught = true`, `all_stdlib_only = true`, `exit_status = 0`.
- Package file hashes are pinned in `DEPENDENCIES.md`; the harness and config hashes are also embedded in `manifest.json`.

## 6. What this certifies and what remains open

- **Certified:** exact source and log hashes, isolated dependency-free execution, deterministic byte-identical output, companion-log agreement under declared normalizations, expected PASS/FAIL counts, load-bearing tamper sensitivity for 13 suites, and an independent 44-check arithmetic re-derivation with zero discrepancies.
- **Not certified as new mathematics:** this is a clean-rerun certificate. It does not replace the mathematical proofs or independent review of the underlying results, and it adds no new theorem or counterexample beyond confirming the seed arithmetic.
- **Limitations:** three other prior-wave candidate suites were excluded from the automated isolated package: one exact-rational rescaling suite needed about 251 seconds for a single run, so its headline constants are independently re-derived in `independent_c21_checks.py` instead; two further suites depend on sibling local modules or registry file reads and fall outside the standalone no-file-input policy. One target has the declared self-log write waiver described above. Two companion logs require the declared comparison modes rather than raw equality.
- **Open:** actual 4D SU(2) Wilson existence, mass gap, continuum limit and the Clay problem remain `OPEN`.

## 7. Reproduce

From a repository root where the pinned source files sit at the paths in `clean_rerun_config.json`:

```sh
python3 clean_rerun.py --config clean_rerun_config.json --manifest manifest.json --log rerun.log --workers 4
python3 -I independent_c21_checks.py
```

Exit status is 0 only if every hash, AST audit, expected count, deterministic repeat, companion-log match and tamper test passes.

## 8. Public files

| File | Role |
|---|---|
| `REPORT.md` | This integrator report |
| `clean_rerun.py` | Runnable pure-stdlib clean-rerun harness |
| `clean_rerun_config.json` | Hash-pinned runnable configuration |
| `manifest.json` | Machine-readable run record with hashes, counts, audits, timings and tamper records |
| `rerun.log` | Full console record of the 13-target clean rerun |
| `independent_c21_checks.py` | Independent from-scratch stdlib re-derivation |
| `independent_c21_checks.log` | Console record of the 44 independent checks |
| `DEPENDENCIES.md` | Exact dependency list, hash table, exclusions and commands |

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
