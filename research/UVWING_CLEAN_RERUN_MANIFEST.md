# Pinned clean rerun of UV-wing Gaussian and bounded-density barrier checks

**Public summary.** A runnable, hash-pinned manifest reruns 16 exact finite checks from the UV-wing fine/fibre barrier campaign (Gaussian all-chaos resampling-Poincaré barrier, bounded-density `a/b` barrier, parity/degenerate boundaries, smooth isotropic non-Gaussian counterexample, finite 2D Z2 testbed, and a certified interval/PSD/spectral verifier with corruption tests). Every entry reproduces exit 0 and byte-identical stdout; an independent clean-room recheck passes 42/42; one non-load-bearing arithmetic erratum is corrected (`6/5`, not `3/5`).

## Result

- **Pinned rerun:** 16/16 entries OK (4 seed checks, 11 campaign computation/check scripts, 1 independent recheck), 0 FAIL lines, byte-identical stdout against pinned SHA-256 and pinned expected-output files, and byte-identical stdout versus committed seed logs for all 4 seed entries. Harness self-test rejects a flipped PASS count and a tampered script hash (3/3).
- **Independent clean-room recheck:** 42 PASS / 0 FAIL using Python standard-library exact `Fraction`/`Decimal` arithmetic and no imports from any pinned script. It confirms UV-wing constants, the tensor lemma, rank-one sharpness `N/(3N−2)`, exact two-site Gaussian conditional-variance ratios, parity and degenerate-Gaussian boundaries, the smooth counterexample identity `E[(X1−X2X3)²]=3ε²+ε⁴` and its ratio table, all seven bounded-density PSD constants, and inherited unit-norm/bit-length errata.
- **Erratum corrected (non-load-bearing):** in an early seed check, the two-site quadratic Wick value for `:X0X1:` under covariance `[[2,1],[1,2]]` was printed/asserted as `3/5`. Exact conditional moments give `E_1=6`, `Var=5`, ratio `6/5` (the seed value mistakenly averaged the two anchors while its linear and common-mode entries summed them). The corrected value agrees with two later independent checks. The barrier inequality `≥1/3` and all theorem conclusions are unchanged.
- **Wording corrections pinned:** product `N=2` has `Q−C` PSD but not zero on the `x1x2` interaction component (`E_1/Var=2`); single-site `x1` attains ratio 1. Counting conventions are pinned explicitly (a 6 printed-PASS-line / 9 total-count check; a 7 item-PASS + `ALL PASS` check).

## Scope and labels

All pinned entries concern **model/testbed finite exact arithmetic**: bounded-spectrum Gaussian all-chaos barriers, bounded-density `a/b` barriers, parity/degenerate boundary counterexamples, smooth isotropic non-Gaussian counterexamples, and finite low-dimensional lattice-gauge testbeds. They are **not** proofs or counterexamples for actual 4D SU(2) lattice Yang-Mills. The corresponding actual-Wilson covariance/variance questions remain **OPEN**, as does the Millennium Prize problem.

## Reproducibility and dependencies

- Environment: CPython 3.9.6 on macOS-arm64; Python standard library only (`fractions`, `itertools`, `decimal`, `math`, `sys`, seeded `random`, `collections`, `functools`, `json`, `os`, `copy`); no third-party packages, no network, no downloads.
- Isolation: each script (plus one declared auxiliary certificate JSON, SHA-256 pinned) is copied into a fresh empty temporary directory and run with a sanitized environment (`PYTHONHASHSEED=0`, `LC_ALL=C`, `LANG=C`, `TZ=UTC`).
- Commands: `python3 rerun.py` (exit 0 iff all 16 entries match), `python3 rerun.py --list`, `python3 rerun.py --selftest`, `python3 build_manifest.py` (intentional re-pin).
- Artifacts: `REPORT.md`, `CLAIM.md`, `manifest.json`, `DEPENDENCIES.md`, `rerun.py`, `build_manifest.py`, `independent_recheck.py`, `expected_out/`, `rerun.log`, `selftest.log`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
