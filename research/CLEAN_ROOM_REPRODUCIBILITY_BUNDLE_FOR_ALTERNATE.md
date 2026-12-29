# Clean-Room Reproducibility Bundle for Alternate-Framework Yang-Mills Certificates (2026 Wave)

**Label:** `PROVED` (exact rational/finite certificates, independent clean rerun: **18,084 PASS / 0 FAIL**). **Scope:** Every certificate in this bundle is an exact model-class, finite-dimensional, single-plaquette, 2D, 1D-transfer, finite-group, product-Gaussian, or finite-volume lattice-algebra result. Some verify finite-volume actual 4D SU(2) Wilson lattice identities or weak-coupling toron obstructions, but **none is an actual 4D SU(2) Wilson continuum existence or mass-gap proof; the Clay problem remains `OPEN`.**

## Summary

We packaged **33** deterministic pure-standard-library certificates from the alternate-framework Yang-Mills moonshot into a manifest-driven clean-room rerun bundle: 5 seed certificates, 16 earlier finalized in-wave certificates, and 12 current-wave in-wave certificates. Every script and official log was copied into an immutable bundle, SHA-256 pinned, AST-audited, and re-executed in a fresh empty temporary directory containing only `check.py`, under `python3 -I -B`, a minimal locale/timezone environment, stdin from `/dev/null`, and no network or external data files. All 33 reproduced with zero failures (**18,084 PASS / 0 FAIL** across 33 entries; 0 bundle hash errors; 0 source-pin drift; 0 stderr bytes). A second full clean rerun produced identical status, counts, summaries, normalized stdout hashes, and generated-output hashes for all 33 entries.

## Certificates reproduced

| Certificate content | Exact checks |
|---|---:|
| Trace-only transfer-matrix counterexample, 2D exact RG, single-plaquette loop moments, heat-bath Bessel gap brackets | 141 |
| 1D product-Gaussian sharp compressed-SDPI constant and reflection-positive leakage `675/3619` | 12,701 |
| Spin-network seam tensor, nonorientable K5 amplitude `-1/256`, cubical positivity counts | 30 |
| All-`N` single-plaquette exact-RG closure no-go via nonzero cumulants | 24 |
| Sharp product-Gaussian coherence `C=1`, m-occurrence lemma, kernel `1/8` | 84 |
| All-K strictly positive rational transfer-matrix pairs via rational Cayley conjugation | 218 |
| Strictly positive rational transfer pairs K=3 (8×8) and K=4 (16×16) | 36 + 31 |
| OS/AQFT route DAG arithmetic and Bessel brackets | 41 |
| Raw-link Gibbs/spectral-independence obstruction arithmetic | 189 |
| Single-plaquette IBP recurrence, Prouhet moment family, sharp x=0 interval | 108 |
| Tensor-network cut-rank table and bond-dimension thresholds | 38 |
| Independent exact degree-40 2D exact-RG character-series certification | 8 |
| One-plaquette Gibbs resampling gap `1` and certified convolution-gap table | 32 |
| 2D finite-group Z2 torus IBP/SD testbed and Stein/IBP residual checks | 46 |
| Independent referee reimplementation of seed checks, errata and scope verdicts | 141 |
| Sharp fixed-dimension trace-bootstrap boundary pairs and stochastic Perron pair | 56 |
| Consumer-DAG exact arithmetic and non-promotion assertions | 219 |
| Actual-Wilson scope contract arithmetic and boundary witnesses | 183 |
| Independent finite algebraic core certificate (transfer pairs, moment interval, K5/seam, kernel) | 143 |
| Scout constant audit and source-verdict numbering | 163 |
| Minimal-dimension K=4 d=5 and K=5 d=6 strictly positive rational transfer pairs | 61 |
| Toron zero-mode obstruction certificate for finite-torus gauge-invariant single-link heat bath | 2,296 |
| Nonzero-coupling IBP moment-cone pencil, sharp x=1 N=4 interval, 4D colour-marked lattice loop equation | 59 |
| Corrected character normalization, contiguous/crossing cut ranks, finite-cut error lower bound, Bessel calibration | 65 |
| Finite-lattice plaquette mean correction and SU(2) cube spin-network amplitudes (with red-team variance erratum recorded) | 66 |
| 4D finite-group Z2 open-box loop/IBP/SD testbed and positive truncation perturbation | 31 |
| Independent adversarial audit of cut-rank route and finite-lattice plaquette corrections; errata record | 53 |
| Sharp K=4 PTE boundary, determinant-aware boundary, gap/conditioning robustness pairs | 61 |
| Current-wave consumer-DAG delta, route mortality and scope firewall checks | 370 |
| Current-wave theorem/scope card constants and overclaim corrections | 165 |
| Independent pure-Python certificate for finite algebraic cores plus corruption controls | 107 |
| Scout exact arithmetic check of constants, thresholds and ledger mapping | 118 |
| **Total** | **18,084 / 0 FAIL** |

## Clean rerun, output artifacts, tamper and determinism tests

- **Manifest pinning:** every certificate script and official log has SHA-256/byte/line pins; bundle copies re-hashed after copy; bundle hash errors 0; source pins matched at both runs (drift 0).
- **Isolation:** fresh empty temporary directory per certificate containing only `check.py`; `python3 -I -B check.py`; minimal env (`PATH`, `LC_ALL=C`, `LANG=C`, `TZ=UTC`); stdin `/dev/null`; timeout never approached.
- **Comparison:** exit code 0, empty stderr, expected last summary line, exact PASS/FAIL counts, zero FAIL lines, and stdout against pinned official log. 32 certificates matched stdout byte-for-byte. One printed trailing spaces on 13 lines absent from its checked-in log; per-line right-strip normalization gave exact match (13 whitespace-only differences recorded). Three official logs carried a harness-appended final line (`rc=0`, `EXIT=0`, `DONE`) absent from script stdout; each was stripped as a declared normalization and reported.
- **Generated outputs:** one certificate freshly wrote `certificate.json` in its temp directory, reloaded it, and matched the reference SHA-256 (`3559f399…`); another freshly wrote `scope_contract.log` and matched the reference SHA-256 (`8e814fff…`).
- **Tamper controls:** (T1) appending bytes to a pinned bundle script is caught by the SHA-256 pin; (T2) replacing the summary print by an injected `FAIL` line and bogus summary while bypassing the hash check makes the comparator return FAIL with stdout, summary-line, count, and fail-line reasons; (T3) the unmodified control PASSes. 3/3 expected outcomes.
- **Determinism repeat:** second full clean rerun produced identical status, exit codes, counts, summary lines, normalized stdout hashes, and output hashes for all 33 entries.

## Excluded work products and auxiliary preflight

- **Heavy 2^4-torus positivity certificate (139-check selftest + 2764/2764 positive boundary table):** auxiliary clean rerun exited rc=0 with 139/139 PASS, 0 FAIL, but took 270 s on an idle host and its current stdout emits extra progress checkpoint lines absent from its checked-in log; excluded from the deterministic 33-entry all-pass manifest, with the preflight result recorded explicitly. Its companion degree-40 exact-RG series certificate (8 PASS) is bundled.
- **Non-hermetic or toolchain-dependent artifacts:** repo-root source-hash audit scripts, Lean kernel/axiom and fidelity audits (Lean toolchain + live source files), chief/deputy replay logs: excluded from clean bundle and listed with exact reasons in the dependency list.
- **In-progress logs:** earlier snapshots with nonzero FAIL were superseded by final clean logs before the final bundle build; no nonzero-FAIL log is bundled.

## Errata and scope guards

- **Dimension erratum:** inherited transfer-matrix report text states dimension `2^m`; actual matrices have dimension `2^(m-1)=2^K` (K=2 pair is 4×4). Certificates unaffected.
- **Grid-minimum erratum:** inherited exact-RG report text quotes rational-grid minimum at `z=50i`; code and independent grid give `z=-50` (equivalently `+50`); Rouché bound unaffected.
- **Operator scope correction:** one-plaquette single-link Gibbs heat bath has gap `1`; `1-I_2(2x)/I_1(2x)` is the central convolution random-walk gap, not the Gibbs sampler. One plaquette only.
- **Current-wave erratum recorded by red-team audit:** the finite-lattice plaquette certificate's variance correction `-beta^6/128` is wrong (omits cube `chi_1` term); exact correction is `-beta^6/256` in the character convention (`-beta^6/1024` for half-trace `W`), while the mean correction `beta^5/256` is confirmed. The certificate reproduces its embedded checks but the erratum must be cited.
- **Actual Wilson status:** finite-dimensional transfer/bootstrap counterexamples, loop-moment and IBP truncation obstructions, product-Gaussian SDPI/coherence benchmarks, spin-network/abstract K5 obstructions, single-plaquette dynamics, 4D finite-group Z2 open-box testbeds, and finite-volume lattice-algebra identities supply no actual 4D SU(2) Wilson continuum existence or mass-gap proof. Actual 4D SU(2) Wilson and the Clay problem remain `OPEN`.

## Exact dependencies

- Reference host: CPython `3.9.6` (`Clang 21.0.0`), `macOS-27.2.1-arm64-arm-64bit`, executable `/Applications/Xcode.app/Contents/Developer/usr/bin/python3`.
- Standard-library modules only: `collections`, `copy`, `decimal`, `fractions`, `functools`, `itertools`, `json`, `math`, `os`, `random`, `sys`; dynamic imports only literal `math`. No third-party packages, no network, no process spawning, no external seed/sibling input files.
- `random.Random` with fixed integer seeds appears only in the rational orthogonal-conjugation search (seed certificate), an independent referee search, and the toron symmetry checks; no OS entropy or time enters any certificate.
- Rerun entry points: `python3 build_bundle.py` (recreate pinned bundle), `python3 rerun.py` (clean rerun), `python3 rerun.py --repeat` (determinism repeat), `python3 rerun.py --tamper-test` (negative controls), `python3 compare_repeats.py` (repeat comparison), `python3 make_dependencies.py` (dependency list). Full pins, AST import/IO audit, results and logs are in the manifest, dependency list, and rerun JSON/log files.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
