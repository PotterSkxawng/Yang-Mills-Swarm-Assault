# Final-Synthesis Clean-Rerun Package and Exact Dependency List

**Scope:** reproducibility evidence for the Wave 40 final-synthesis computations and the headline exact checks they rest on. All actual 4D SU(2) Wilson targets remain **OPEN**. This package certifies that pinned check scripts rerun deterministically and that headline structural invariants and constants re-derive in fresh code; it proves no new theorem and upgrades no toy, finite-model, reduced-chart, conditional or adjacent-dimension result to an actual-Wilson statement.

## 1. Summary

- **15 hash-pinned check targets** (5 final-synthesis layer, 10 cross-campaign headline exact checks) rerun twice each in fresh sandboxes under `python3 -I -S -B` with a minimal environment.
- **Result:** 15/15 targets certified: identical exit status, PASS/FAIL counts and normalized stdout SHA-256 across two fresh runs and against the pinned expectation; 1282 parsed PASS / 0 FAIL across the 13 PASS-counted targets (the two census scripts emit no PASS/FAIL lines and are certified by exit 0, deterministic stdout hash and normalized JSON output hash).
- **Independent fresh-code re-derivation:** 34 PASS / 0 FAIL from the frozen raw inputs, importing no pinned script and trusting no pinned log.
- **Negative controls:** 3/3 seeded corruptions detected (script-literal tamper, frozen-input tamper, pin-hash tamper).
- **Dependencies:** pure Python 3 standard library only; CPython 3.9.6; flags `-I -S -B`; zero non-standard-library imports; no network, no compiler, no Lean toolchain.

## 2. Pinned targets

| Target area | Source lane | Mode | Parsed PASS/FAIL |
|---|---|---|---:|
| Final-synthesis Chief census snapshot | final-synthesis Chief | frozen inputs | 0/0 (census; exit 0, stdout and JSON SHA pinned) |
| Final-synthesis report scan and ranking | final-synthesis card lane | frozen inputs | 0/0 (census; exit 0, stdout SHA pinned) |
| External credit and attack register | final-synthesis external lane | frozen inputs (`--json`) | 105/0 |
| Tuned-box failing-lemma rescaling checks | final-synthesis erratum/opening lane | isolated | 46/0 |
| Opening kill-threshold checks | final-synthesis wildcard lane | isolated | 42/0 |
| Tuned-box transfer and trace control checks | campaign C01 | isolated | 39/0 |
| beta=1 slab ceiling and shortest-chain audit | campaign C01 | isolated | 30/0 |
| Source-delta map and line-locked constants | campaign C01 | isolated | 44/0 |
| Inherited constant and erratum-witness recheck | campaign C02 | isolated | 21/0 |
| Finite-horizon optimizer and consumer constants | campaign C07 | isolated | 126/0 |
| Moving-coboundary/Abel clean-room replication | campaign C12 | isolated | 93/0 |
| UV-admissible trajectory phase diagram | campaign C13 | isolated | 120/0 |
| Weight-6 multiplicity reconciliation | campaign C14 | isolated | 41/0 |
| Gaussian-model separator witness | campaign C15 | isolated | 432/0 |
| Log-defect-to-E bridge and consumer graph | campaign C15 | isolated | 143/0 |

Each pinned target is copied into a fresh temporary directory (with the frozen read-only inputs tree for frozen-input targets) and executed as `python3 -I -S -B <script> [args]` with `PATH=/usr/bin:/bin`, `LANG=C`, `LC_ALL=C`, `PYTHONHASHSEED=0`, `PYTHONDONTWRITEBYTECODE=1`, `TZ=UTC` and `HOME` set to the sandbox. Stdout is normalized only for declared volatile lines (`utc ...` timestamp in the Chief census) before SHA-256 comparison.

## 3. Independent fresh-code re-derivation (34 PASS / 0 FAIL)

- **Wave 40 ledger structure:** 24 campaign ledgers, each with exactly 8 load-bearing items (192 unique items); global board G1-G24 mapped to campaigns C01-C24, all OPEN; all 8 final-synthesis ledger items carry MOVED (snapshot) status; owner-slot crosswalk repair E-01 recorded and consistent; seed defect E-02 recorded.
- **Wave 39 baseline:** 20 global rows all actual-Wilson OPEN; board-rule text present; the seed-named campaign report is absent while its claim and census scripts exist; the pinned census snapshot is internally coherent (443 claims, 443 rows, 298 reports, camp mapping and report flags); all 443 snapshot slots still exist in the closed-wave tree (live drift +4 claims and +145 reports relative to the 19:44Z snapshot file, recorded as information).
- **Exact constants from definitions:** `1/8192 = 2^-13`; K=420 endpoints exactly `beta_+ = 10^15/11340125438148963 = 1/(224667/100000)^3` and `beta_- = 10^12/11340579721563 = 1/(22467/10000)^3`, ordered `beta_- < beta_+ < 441/5000`, with the 9-decimal displays 0.088178914 and 0.088182446 confirmed; `8839/100000 = 0.08839`; `55615/100000 = 0.55615` and `0.015 - 0.014991710658 = 8.289342e-6` exact decimal; `167/5000`, `1/2500`, `329/8000`; `(3/2)n'^3 = 96` at n'=4; `6n'^2(n'+1)^2 = 216` at n'=2; `(7/4)(4/7) = 1`; the finite-horizon thresholds `(sqrt33-3)/3` (inside 0.91485 to 0.91486, root of `3r^2+6r-8=0`) and `2(sqrt73-5)/3` (inside 2.362669 to 2.362670, root of `3r^2+20r-64=0`); `Phi_1=3/10 > Phi_2=9/34 > Phi_3=567/2210`; dimension identities `C(20,2)=190`, `6C(6,2)=90`, `190+90=280`, `159+C(26,2)=484`; and the slab-ceiling display identity `0.002811964 = 23.0356/8192`.
- **External credit and licence layer:** the cited external repository README line-lock (not-bounded caveat, beta=0.3626 strip limit, OneBox mention); its audit count vector (106 Lean files, 104 modules, 23086 lines, 693/693 axiom tokens, 3036 summary checks, 2749 readme lines audited, 1744/1591 theorem-lemma counts); the external register invariants (23 credit rows, 5 ranked OPEN attacks with falsifiable kill tests, 105/105 checks PASS, cite-only guard, verify-before-reuse licence note); exact evaluation of the SU(3) endpoint bracket (lower 0.262983, upper 0.721947..., width 0.458964036; the printed upper 0.721948 is a display-only erratum already recorded); presence of MIT, CC-BY-4.0 and cite-only rows in the external synthesis.
- **Frozen census:** 470 slots, 470 claims, 198 reports at freeze; all 20 final-synthesis lane slots claimed.

## 4. Negative controls (3/3 detected)

1. Injecting a failing line into a pinned isolated script changes parsed FAIL count (0 to 1) and stdout hash against the pin: detected.
2. Deleting one ledger item row from a copy of the frozen inputs changes the census rerun hash and count: detected.
3. Mutating one byte of a pinned script snapshot fails the SHA-256 pin comparison: detected.

## 5. Dependency list

- Interpreter: CPython 3.9.6; build platform: macOS arm64.
- Invocation: `python3 -I -S -B` (isolated mode, no site-packages, no bytecode).
- Third-party packages: none. Non-standard-library imports: none. The stdlib modules are listed per target in the package dependency files (fractions, decimal, math, hashlib, json, re, os, pathlib, subprocess, tempfile, time, ast, argparse, glob, shutil, platform, datetime, sys).
- External programs required: `python3` only. No network, no compiler, no Lean toolchain for the pinned reruns.

## 6. Scope, errata and limitations

- All actual 4D SU(2) Wilson statuses remain OPEN; reproducibility PASS does not upgrade any mathematical label.
- Erratum seeds carried and line-locked: final-synthesis lane crosswalk repair E-01; absent seed report E-02 (only claim, census index and two census scripts exist).
- Display erratum recorded by the external register: SU(3) upper endpoint printed as 0.721948 is 0.721947090... exactly; width 0.458964036 is unchanged.
- No new erratum in the pinned K=420 constants: the 9-decimal bracket displays 0.088178914 and 0.088182446 are correct roundings of the exact rational endpoints.
- Coverage limitation: other final-synthesis lane artifacts that were still landing or that read unbounded live inbox/ledger state at freeze time (the verdict-table mergers, candidate scope auditors, card/errata checks and the Lean certificate verifier) are not pinned here and are left to a wave-close refresh. The pinned scripts are SHA-256 snapshots; later source edits do not affect this package.
- PASS semantics: the runner verifies exit status, PASS/FAIL counts, stdout hash and declared output hashes. It does not re-prove the mathematics inside each pinned script; the independent re-derivation layer covers the headline invariants and constants above.

## 7. Reproducibility materials

The package provides: a machine-readable manifest of all 15 targets (source path, snapshot path, SHA-256, flags, volatile-line normalization, expected exit/PASS/FAIL/stdout/output hashes); a frozen input manifest with source path, size and SHA-256 for every input file; a lockfile hashing every packaged file; a one-command rerun entry point; full rerun, re-derivation and tamper logs; and AST-extracted dependency lists in text and Markdown form. Check scripts were written by the Wave 40 campaign lanes and are snapshotted with credit; external artifacts are cited only and no unlicensed material is copied.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
