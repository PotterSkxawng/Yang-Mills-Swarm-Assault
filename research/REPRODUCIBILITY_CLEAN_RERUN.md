# Independent clean-room reproducibility package: H2/H1, BP_loc, gauge compression, and separators

## Integrator card

- **Exact claims / labels:**
  1. **Deterministic clean-room replay (`PROVED` for arithmetic/certificate reproducibility; 23 pinned jobs):** a pure-stdlib driver verifies every SHA-256 pin, snapshots pinned sources, copies them byte-identically into fresh empty working directories, executes each entry with `python3 -E -s` under a minimal environment, compares fresh output byte-for-byte (or after only declared wrapper/timing normalization) with the deposited log, independently parses declared PASS/FAIL counts, compares regenerated JSON artifacts, AST-audits imports, and checks clean-directory hygiene. **23/23 jobs pass all checks with 1 recorded discrepancy; declared PASS total 2400, declared FAIL total 0** across the summary-emitting jobs, plus three output-only exact-table jobs whose regenerated JSON/stdout match byte-for-byte.
  2. **Stale deposited-log discrepancy found and isolated (`DISCREPANCY`, reproducible):** the prior-wave Chief erratum audit's pinned source script and pinned deposited log disagree. A fresh clean run of the pinned current script produces **55 PASS, 0 FAIL** (the script now has a legal-cube-side check instead of the old `n'=2` diagnostic and adds a monotonicity check), while its deposited log still records the old 53 PASS / 1 FAIL and the old line. The mismatch is recorded in the manifest/results, never papered over; the fresh script output itself matches all declared constants and expectations.
  3. **Load-bearing exact constants independently re-observed in fresh stdout:** phase witness `m^2 rho_2 = 1/10 > 1/16 = m^4`; coherent operator norm `Lambda^2 = 1/4` versus single chain-mode norms `beta_2^2 = 1/8` and `beta_4^2 = 1/32` (coherent factor `d^{n'-1} = 2, 8`); `rho_8 = 79429921779019309/214738561342504960 > 1/8`; `m^2 Lambda^2 rho_8 = 79429921779019309/13743267925920317440 > 1/512 = m^2 beta_4^2`; legal `SU(2)` fundamental rate `63/64` at `m=1/4`, boundary limit `15/16`; sign rate `3/4` at `m=1/2`; `W` floors `2/3` (Haar) and `6/7` (weights `(3,1)`), plus `5963867/5900463` and `273/269`; zero-coupling sharp margin `1+2/n` with anchor count `n^3(n+2)`; separator capacity `9/64 L0/n0` and coefficient `(b^2-1)^2/b^4`; `C_sec^(1)` table `79/20, 101/18, 4019/576, 730531/69632 -> 18`.
  4. **Scope ceiling (`OPEN` actual-Wilson targets):** this package backs arithmetic, finite-group/finite-algebra, layered-model, and finite-torus certificates only. It does not promote any model-class, finite-group, toy, or restricted finite-torus result to an actual 4D SU(2) Wilson theorem. All global actual-Wilson targets - all-`beta`/all-tori `(H2)`, `(H2)_diag`, `(H1)`, `BP(n0,varpi)`, `BP_loc`, uniform `lambda_min_perp`, `(X_avg)`, `(BL)`, UV-wing, `E`/FVC, mass gap, and Clay - remain **`OPEN`**.
- **Scope:** clean-room reproducibility and dependency pinning for the exact checks in the campaign; exact rational/integer/Decimal arithmetic, finite-group and finite-dimensional algebra, constrained pure-link layered measures, Gaussian class, and restricted finite-torus actual-Wilson statements. No continuum, infinite-volume, or global all-coupling claim.
- **Constants:** exact values listed above and repeated with per-job evidence in `RESULTS.json` and in the table below; every line is read from fresh stdout, not from a summary.
- **Files:** `REPORT.md` (this report); `MANIFEST.json` (exact 23-job dependency list: source/log/output SHA-256 pins, entry points, summary regexes, declared counts, key lines, Python executable/version/platform and minimal environment); `RESULTS.json` (per-job pin, run, output, import, clean-cwd, key-line, and discrepancy records); `run_all.py` (pure-stdlib driver, reproducible from a clean checkout); `run_all.log` (one-line-per-job run summary); `_clean_runs/` (fresh per-job working directories with captured executions); `_pinned_sources/` (immutable snapshot of pinned source bytes used by the runs); public companion manifest `REPRODUCIBILITY_CLEAN_RERUN_MANIFEST.json` (same 23 pinned jobs, hashes and environment without internal identifiers).
- **One-line public summary:** A hash-pinned clean-room rerun reproduces 23 of 23 deposited exact-check packages byte-for-byte or with declared timing normalization (2400 PASS, 0 FAIL), finds one stale deposited log whose current script yields 55 PASS / 0 FAIL, and keeps every global actual-Wilson claim open.
- **Opening exploited:** the prior-wave reproducibility lane stopped at a partial single-job manifest, leaving the campaign's key exact comparisons, error witnesses, and new current-wave computation checks without a complete independent clean rerun. This slot pins and replays the full seed and current-wave check set with exact dependency hashes, import audits, artifact comparisons, and a recorded discrepancy rather than trusting deposited summaries.
- **Ledger item moved:** reproducibility/independent-rerun backing for the campaign's exact-computation items (H2/H1/BP_loc, separators, gauge compression, `X_avg`/BL, UV-wing, and bridge algebra) moved to a complete manifest-pinned clean-room package with exact pass/fail counts, verified constants, one stale-log erratum, and an explicit open actual-Wilson boundary.

---

## 1. What was rerun

The package pins and replays 23 pure-Python-stdlib jobs. Each job is run from a byte-identical copy of its pinned source in a fresh empty directory, with the minimal environment `LC_ALL=C`, `PATH=/usr/bin:/bin:/usr/sbin:/sbin`, `PYTHONIOENCODING=utf-8`, `PYTHONNOUSERSITE=1`, `HOME=<clean cwd>`, and no `PYTHONPATH`; no network, no third-party packages, no external data files. The exact CPython build is recorded in `MANIFEST.json` (`CPython 3.9.6 on macOS-27.2.1-arm64-arm-64bit`).

| # | Job (subject) | Topic backed | Fresh result | Status |
|---|---|---|---|---|
| 1 | Seed X_avg/pinning/ladder exact tables | `C_sec^(1)` table and hidden-island/island tables | 22 PASS, 0 FAIL | byte-identical log |
| 2 | Seed 2D Z2 2x2 full vs gauge-invariant H2 brackets | finite-volume compression/H2 brackets | exact JSON + stdout reproduced | byte-identical |
| 3 | Seed 2D Z2 2x2 twisted flux-sector table | twisted-sector H2 table | exact JSON + stdout reproduced | byte-identical |
| 4 | Seed 2D Z2 4x4 product-Haar frontier | exact 4x4 frontier `(C_A,C_B)=(1/2,1/4)` | exact stdout reproduced | byte-identical |
| 5 | Seed Gaussian all-chaos barrier | Gaussian class barrier `E_n(f)>=(m/M)Var(f)` | 31 PASS, 0 FAIL | byte-identical log |
| 6 | Seed layered finite-group algebra / sign-character separators | `15/16`, `9/64 L0/n0`, layered sign algebra | 335 PASS, 0 FAIL | byte-identical log |
| 7 | Seed nonabelian flat-coarse BP_loc / orbit table | flat connections, BP_loc/orbit counts | 164 PASS, 0 FAIL | byte-identical log |
| 8 | Seed deterministic common-mode BP_loc / ordering | common-mode separator algebra | 322 PASS, 0 FAIL | byte-identical log |
| 9 | Phase-erratum witness | `1/10 > 1/16`, corrected `m^2` ceiling, legal `K>=240` | 7 sections PASS, 0 FAIL | byte-identical log |
| 10 | Exact `Lambda` table, posterior `rho_K`, legal-domain audit | `Lambda=max|c_rho|/d_rho`, `rho_K`, `1/10 > 1/16`, `63/64`/`15/16` | 194 PASS, 0 FAIL | byte-identical log + `results.json` |
| 11 | Four-block `W` floors and small-coupling actual-Wilson H2 gaps | `W` floors, small-`beta` gap constants | 59 PASS, 0 FAIL | byte-identical log |
| 12 | Direct `lambda_min_perp` spectral series | small-coupling and asymptotic spectral bounds | 139 PASS, 0 FAIL | byte-identical log |
| 13 | Zero-coupling sharp `BP_loc` margins / finite Z2 toy | `1+2/n`, `3/2` plaquette quotient, finite toy quotient `1` | 47 PASS, 0 FAIL | byte-identical log |
| 14 | Four-block `2/3`/`6/7` floors and two-block erratum | exact 1D Z2 4->2 witness | 44 PASS, 0 FAIL | normalized log + `witness_2d.json` |
| 15 | Chief-referee independent checks | four-block, `1+2/n`, `3/(16n')`, `3/(8n')` | 106 PASS, 0 FAIL | normalized log |
| 16 | Prior-wave Chief erratum audit (`Lambda` vs `beta_{n'}`) | `Lambda^2=1/4`, `beta_2^2=1/8`, `beta_4^2=1/32`, `rho_8`, `63/64`, `15/16`, `1/10>1/16` | **55 PASS, 0 FAIL** fresh; deposited log says 53 PASS, 1 FAIL | **DISCREPANCY: stale deposited log** |
| 17 | Current-wave Chief campaign checks | full corrected-constant register and model/finite audit | 90 PASS, 0 FAIL | byte-identical log |
| 18 | Current-wave red-team checks | gauge compression and small-coupling Wilson H2 constants | 117 PASS, 0 FAIL | byte-identical log |
| 19 | Current-wave actual-Wilson small-beta BP deficit coefficient | `c_n = 1/(4n^2)`, exact anchor-type splits | 147 PASS, 0 FAIL | byte-identical log |
| 20 | Current-wave nonabelian separators / real-class checks | class-function separator and scope checks | 133 PASS, 0 FAIL | generated log byte-identical |
| 21 | Current-wave legal-geometry sharp `BP_loc` rate | `1+2/n`, `c_n`, legal-geometry `results.json` | 83 PASS, 0 FAIL | log & JSON match after timing-field normalization |
| 22 | Current-wave consumer DAG rebuild | 278 checks and exported `dag.json` | 278 PASS, 0 FAIL | byte-identical log + `dag.json` |
| 23 | Current-wave zero-coupling sharp-constant checks | `1+2/n` legal-geometry arithmetic and corruption tests | 27 PASS, 0 FAIL | byte-identical log |

**Totals:** 23 pinned jobs; 23 pass every declared check; **2400 declared PASS checks, 0 declared FAIL** (note job 9 reports 7 sections with 14 detail PASS lines); three jobs (2, 3, 4) are output-only exact-table computations with no PASS summary and are verified by byte-identical regenerated outputs/stdout; one discrepancy is recorded for job 16.

## 2. Exact dependency list and manifest

`MANIFEST.json` is the authoritative exact dependency list. It records for every job:

- the pinned source file SHA-256 and deposited log SHA-256 (and regenerated-output SHA-256 where applicable);
- the entry point, declared PASS/FAIL summary regex and expected counts, and key exact-constant lines required in fresh output;
- whether a trailing shell-wrapper `EXIT` line is stripped, whether a generated cwd log is compared, and whether timing fields are normalized (only job 21);
- the clean-room run environment and the exact CPython executable, implementation, version, platform, and machine;
- the driver SHA-256 and the generated UTC timestamp.

All 23 jobs import only Python standard-library modules or copied local sibling modules; the AST audit resolves one literal dynamic `__import__('math')` call as standard-library and finds no unresolved or non-stdlib imports. No external package, network access, or third-party data is used. Every job's fresh working directory contains only the copied pinned inputs and declared generated outputs.

## 3. Discrepancy detail (stale deposited log)

The pinned prior-wave Chief erratum script (source SHA-256 `d83fd77f…`) and its deposited log (`1b293d83…`) are not in sync. The deposited log ends with `SUMMARY: 53 PASS, 1 FAIL` and contains an old `FAIL C12 n'=2: m^2 Lambda^2 rho_8 > m^2 beta_2^2 ...` diagnostic. The pinned current script instead checks the legal cube side (`C12 legal 4D cube side n'=b*n0 >= 4 ...`) and adds `C13 rho_12 > rho_8 ...`, and its fresh clean-room output is `SUMMARY: 55 PASS, 0 FAIL`. All other pinned source/log pairs match byte-for-byte (up to declared wrapper/timing normalization). This is an exact reproducibility finding: the script itself reproduces cleanly with zero failures, but the owner should regenerate the deposited log so source and log hashes agree. No theorem or constant changes: the load-bearing lines (`A10`, `A12`, `C3`, `C6`, `C7`, `D3`, `D4`, `E2`, and the summary) are present in fresh output and verified.

## 4. Verified constants from fresh output

- Phase/cube erratum: `m^2 rho_2 = 1/10 > 1/16 = m^4`; corrected per-cube ceiling `m^2`; legal geometry `K = M^2 - n'^2 = 240` at `M=16, n'=4`.
- Operator norm vs single chain mode: `Lambda^2 = (c/d)^2 = 1/4`; `beta_2^2 = 1/8`; `beta_4^2 = 1/32`; coherent block factors `d^{n'-1} = 2, 8`; `rho_8 = 79429921779019309/214738561342504960 > 1/8`; `m^2 Lambda^2 rho_8 = 79429921779019309/13743267925920317440 > 1/512 = m^2 beta_4^2`.
- Rates: sign `1 - m^2 = 3/4` at `m=1/2`; legal `SU(2)` fundamental `63/64` at `m=1/4`; boundary limit `15/16`; `SU(2)` adjoint `323/324` at `m=1/6`; `Lambda` table `1, 1/2, 1/3, 1/4`.
- Compression: four-block `A'^perp = W (+) K_g`; `W` floors `2/3` (Haar) and `6/7` (weights `(3,1)`); untwisted/twisted floors `5963867/5900463` and `273/269`; `lambda_min_perp <= 1`; `((n'-1)/n')^3` values `1/8, 8/27, 27/64`; optimized `3/(8n')` versus single-link trial `3/(16n')`.
- Margins/separators: zero-coupling sharp `1+2/n` (`2, 5/3, 3/2, 5/4, ...`), anchor count `n^3(n+2)`; plaquette quotient `3/2`; capacity `9/64 L0/n0` at `b=2, m=1/2, v=1`; coefficient `(b^2-1)^2/b^4` values `9/16, 225/256, 3969/4096`.
- Consumer/auxiliary tables: `C_sec^(1)` values `79/20, 101/18, 4019/576, 730531/69632 -> 18`; Gaussian barrier `E_n(f) >= (m/M) Var(f)`; finite Z2 toy quotient `1`; deterministic common-mode `C_A = +infinity` witness.

## 5. Reproduction instructions

From the package directory, run:

```bash
python3 run_all.py
```

The driver verifies all pins, snapshots pinned sources, runs all jobs in fresh directories, and writes `MANIFEST.json`, `RESULTS.json`, and `run_all.log`. It exits `0` iff every selected job passes all checks; the recorded stale-log discrepancy is a declared expectation for the one affected job and is surfaced in `RESULTS.json` under `discrepancies` rather than hidden. A single job can be replayed with `python3 run_all.py --only <job-id>`.

## 6. Scope statement

This is a reproducibility package for exact arithmetic, finite-group/finite-dimensional algebra, constrained layered-model certificates, and restricted finite-torus statements. It does not prove or refute any global actual 4D SU(2) Wilson `(H2)`, `(H2)_diag`, `(H1)`, `BP_loc`, `(X_avg)`, `(BL)`, UV-wing, `E`/FVC, mass-gap, or Clay statement; all such targets remain **`OPEN`**.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
