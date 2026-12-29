# Clean-rerun manifest and independent re-derivation for tuned-box Wilson transfer checks

## Scope

All statements verified here are exact rational or fixed-point interval arithmetic, finite-slice `(1,1,1)` beta~1 Wilson trace computations, exact symmetry-reduction dimensions and rational tail bounds, exact two-sided compression algebra, consumer constant arithmetic, and isolated deterministic replay of existing check scripts. No actual 4D SU(2) Wilson moving-box theorem is claimed; the moving principal tuned-box criterion `X_N(s) <= 1/8192`, `(B_tun)`, `(B°)`, `(P)`, Smith `E`, and the mass gap remain open.

## What is certified

An independent clean-rerun package re-executes the campaign's key finite-slice and consumer checks from fresh, empty, temporary sandboxes using CPython 3.9.6 and only the Python standard library. Fourteen scripts, inputs, and reference logs are pinned in a SHA-256 lockfile verified before and after the run. Six check targets run twice each in fresh sandboxes with isolated Python (`python3 -I -B`), minimal environment, and read-only sandbox copies of scripts and inputs. Result: **6/6 targets PASS, 190/190 subchecks PASS, 0 FAIL**, exit code 0, empty stderr, deterministic normalized stdout across both runs, and exact normalized agreement with the pinned reference logs, including the produced certificate log of the PSD-index target.

A separate fresh-code script, with no seed imports and no seed-script execution, re-derives **91/91 checks PASS** from definitions in about seven seconds. It reads only the two SHA-256-pinned raw-spectrum CSV data files; every other input is an exact fraction or integer from the definitions. Its interval arithmetic is a self-contained outward-rounded Fraction and fixed-point implementation (`10^50` scale, `10^-50` series tolerance, fixed-point `atanh` logarithms, positive Bessel and exponential series with geometric tails, integer square-root brackets).

A corruption suite mutates a lockfile hash, a manifest expectation, a script literal, and a pinned raw-spectrum eigenvalue in temporary sandbox copies; **4/4 mutations are detected** (`TAMPER_TEST_PASS caught=4/4`).

## Verified constants and certificates

- **Locked constants:** `c = 1/8192`; `delta = e^c - 1 = 1.2207776338377108e-4`; `a_* = -log(delta) = 9.010852311502157...`; the stale value `9.010852311502839` is rejected by gap `6.817e-13`.
- **Consumer map and rates:** `Phi_*(c) = 2.7942523523224949e-5 < 2/137`; `Phi_vol(c) = 2.3014909716850124e-4 > 8 Phi_*(c)`; `x_*` bracketed in `(2.71157e-3, 2.71158e-3)`; direct fixed-side rate `6.261158339.../l0`; generic rate `log(3425/3416) = 0.002631195787865.../l0`; ascent rates for `R = 6,8,10,16,20` equal `0.578667049812, 1.955651990354, 3.321907613363, 7.396678162178, 10.107440372705` per `l0`; `j=10` value `9.892663e-4 = 8.104 c > c > delta_11 = 6.686e-5 = 0.5477 c`; `R* = 26/5` works and `R = 5` fails; floor-safe certificate `16 * 137^2 * 32^19 < 63^19` with ratio `0.772574`; linear `512 c = 1/16 > 2/137`.
- **Actual-Wilson beta=1 `(1,1,1)` slice ceiling:** multiplicities `1,3,6,5` (15 states); `c0 = 2 I1(1) = 1.13031820798497...`, `c1 = 2 I2(1) = 0.271495339534...`, `r = 0.240193723870...`; `Q = 1 + 3r + 6r^2 + 5r^3 = 2.13602683409404`; with `e^{-6}` and `x - x^2/2` lower bound, `X_1 >= 0.0028119642597299 = 23.035611 c > c`. The sharp two-sided-class witness gives `5/4` both from the trace ratio and the formula. Pinning chain: factor 14 gives `u^7/64 > c`; factor 15 gives `u^{15/2}/64 < c`; factor 16 is minimal for an integer exponent at least 8 and gives `q16 = 2^34/63^8 = 6.923017938764e-5 < c`; factor 17 gives `q17 = q16 sqrt(u) = 4.934012e-5`; factor 32 gives `q32 < delta/e`.
- **Block-class erratum counterexample:** `D_min = c1^3 = 0.020011845292...`, `c2 c0^2 = 0.056645612909... > D_min`; adjoining the three-state orbit `(2,0,0)` to the 15-state cutoff space gives 18 equal eigenvalues, hence `X_T = log 18 > log 15 = log dim H_1` for every `T >= 1`. A diagonal construction gives the stronger `T = 1` bound `X_1 >= log 34.11236...` from 1,341 additional states. The previously retracted exact-supremum claim is not re-certified; only the exact sector-tail and dimension computations of that check script are consumed.
- **Symmetry reduction:** exact character-count enumeration reproduces all rows for `N = 1..5`: totals `15, 99, 421, 1359, 3633`; cutoff `N = 4` has sectors `285, 3x192, 3x134, 96`, neutral `S3` multiplicities `(64,37,92)`, triple `(21,15,30)`, single-wrap `S2` `(100,92)`, pair `S2` `(76,58)`, and 21,842 distinct real-symmetric parameters versus 924,120 full (`42.31x`).
- **Exact beta=1 tails:** sector `mu / delta` values `(000): 8.20772e-5 / 3.139998e-4`, `(100): 1.154193e-3 / 1.572353e-3`, `(110): 2.772300e-4 / 1.426338e-3`, `(111): 6.658889e-5 / 1.321462e-3`; total trace tails `N=1: 9.9002472009`, `N=4: 1.0631534954e-2`, `N=8: 1.2673239809e-7`, `N=12: 3.2365890524e-13`.
- **PSD-index all-time certificate from pinned raw spectra:** `theta_9^up = 1.8632808675e-4 > delta` and `theta_10^up = 6.3509335319e-5 < delta`, so `T_cert(1) = 10` equals the numerical threshold; padding sensitivity `1e-8` and `1e-12` leaves `T=9` uncertified and `T=10` certified; corrupting `delta -> 0` or scaling retained eigenvalues by `1.1` rejects `T=10`. At the stored `q6` spectra, `theta_15^up = 1.9629484746e-4 > delta > theta_16^up = 1.0326517175e-4` gives `T_cert(3/2) = 16`, and `theta_26^up = 1.7140946734e-4 > delta > theta_27^up = 1.1771642753e-4` gives `T_cert(2) = 27`. The `T_cert` statements remain conditional on the stored double-precision raw spectra; padding covers diagonalizer rounding, not quadrature error.
- **Exact two-sided compression optimum:** `C(s,mu)` branch identity `C = s/(2-s)` at `mu=0` and `C = Phi = s^2` for `s >= sqrt(1-mu)`; six interior witnesses attain `C` with `K` spectrum `{mu,1}` and satisfy `C < Phi < s/(2-s)` where applicable; 60 rational admissible rank-one samples produce zero violations. All 15 tested Wilson pairs satisfy `U_exact < U_39 < delta_N^sharp`. Production values: at `beta=1, N=4`, `0.0917749179453`, `0.0916614638446`, `0.0915488656844`; at `beta=2, N=4`, `26.1631821712`, `26.1631030902`, `26.1630265177`. At `beta=1`, `N=8` remains above `delta` (`3.19298e-4`) and `N=9` below (`6.80097e-5`), giving `N_abs(1) = 9`.

## Independent re-derivation blocks

R01 locked constants (4 checks); R02 consumer constants and rate schedule (19); R03 actual-Wilson beta=1 slice ceiling and pinning audit (20); R04 18-state counterexample and stronger `T=1` bound (7); R05 symmetry-reduced dimensions and parameters (6); R06 beta=1 sector and total tails (8); R07 PSD-index certificate from pinned spectra, sensitivity and corruption controls (19); R08 exact two-sided optimum and Wilson pairs (8). Total 91 PASS / 0 FAIL. No numerical errata were found in the covered constants, logs, or certificates.

## Reproducibility notes

- Fresh sandbox per run; only the target script and explicit read-only inputs are copied; minimal environment; `python3 -I -B`; sandbox removed after the run; two independent runs per target.
- Normalization rules are limited to CRLF and trailing-space canonicalization, dropping shell capture-wrapper exit lines, replacing numeric timing tokens with a placeholder, and replacing hexadecimal object addresses with a placeholder. All other bytes are compared verbatim.
- The isolated-mode flags remove user site-packages and environment variables from the import path. The pinned scripts use only Python standard-library modules.
- The lockfile records the exact hashes of the certified versions and is verified before and after every run; any later edit requires an explicit re-pin.

## Artifacts

A runnable pure-standard-library harness, 14-entry SHA-256 lockfile, machine-readable manifest, exact interpreter/standard-library/input dependency list, per-target transcripts, result JSON, tamper-suite log, and fresh-code re-derivation log accompany this report.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
