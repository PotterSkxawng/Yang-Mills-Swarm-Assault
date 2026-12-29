# Exact reproducibility and errata testbeds for the public Yang-Mills archive

## Summary

An independent exact-rational certificate table, a self-contained finite testbed, a clean-room replay of the seed statement-fidelity testbed, and a hash-pinned snapshot audit of the public archive were produced. All decisions use Python 3 standard-library `fractions.Fraction` interval arithmetic with explicit series remainders and outward-rounded dyadic endpoints; no floating-point value decides a pass or fail.

Key results at a glance:

- **Exact constant table (PROVED):** 73 of 79 registered entries certified, 0 failures; 6 headline values are explicitly marked numerical-only and are **not** certified by this exact engine.
- **Public testbed (PROVED):** `research/code/reproducibility_errata_testbeds.py` is self-contained, reads no files, prints deterministic output, reports **53 PASS / 0 FAIL**, and catches **10/10** deliberate corruption controls.
- **Clean-room replay (PROVED):** the seed statement-fidelity testbed (66 PASS / 0 FAIL) and this note's testbed (53 PASS / 0 FAIL) each ran twice in fresh temporary clean rooms under `python3 -E -s -B` with a minimal environment, byte-identical stdout, zero stderr, and verified companion-log equality; all 6 replay controls (semantic tamper, hash tamper, missing dependency, source immutability) were caught.
- **Public snapshot audit (PROVED audit finding, 9/9 checks):** the archive snapshot `2026-12-24T15:39:56Z` (1,397 files, 26,272,068 bytes, 1,146 Markdown files, 177 Lean files, 1,186 research entries) still contains concrete statement-fidelity defects (Lean policy contradiction, stale module map, threshold symbol collision, the printed Z5 erratum without an errata entry, scrubbed provenance placeholders), while a conservative prose scan found **no genuine unhedged Clay or mass-gap overclaim**.
- **Scope:** all results are exact finite rational arithmetic, exact finite-group enumeration, deterministic testbed replay, or a read-only text audit of a fixed snapshot. No actual 4D SU(2) Wilson theorem, uniform-lattice estimate, continuum limit, mass gap, or Clay result is proved, refuted, or promoted; all actual-Wilson targets remain **OPEN**.

## 1. Exact certificate table

The certificate engine uses:

- `log(x)` via `x = 2^k y`, `y in [2/3,4/3]`, `ln y = 2 atanh(z)` with explicit geometric-tail remainder `2|z|^(2N+1)/((2N+1)(1-z^2))`, plus `ln 2 = 2 atanh(1/3)`;
- `exp(x)` via a Taylor sum with remainder `x^n/n! / (1 - x/(n+1))`;
- `pi` via Machin's formula `16 atan(1/5) - 4 atan(1/239)` with alternating-series remainder;
- `sqrt(x)` via scaled integer square root;
- outward rounding of every interval endpoint to the dyadic grid `2^-110`;
- root-rounding certificates by exact rational sign tests on strictly increasing defining functions: `Phi_*` and `Phi_vol` (all summands increasing for `x > 0`), `f(x)=2log(1+x)-log(1+x^2)` and `g7(x)=2log(1+7x)-log(1+7x^2)` (derivatives `2(1-x)/((1+x)(1+x^2))` and `14(1-x)/((1+7x)(1+7x^2))`, positive on `(0,1)`).

Certified printed values include:

| Group | Certified constants (printed rounding cells) |
|---|---|
| Flux-gap roots and logs | `t0 = f^{-1}(1/548) = 0.000913242517` (12 dp); `log(1/t0) = 6.998509086`; `log(3/t0) = 8.097121375`; `log(7/t0) = 8.944419235`; `log(1/t1..t3) = 6.304447, 5.609463, 4.912619`; exact sevenfold rank-one boundary `x7` solving `2log(1+7x)-log(1+7x^2)=1/548` is `0.000130412102` (12 dp) with gap `log(1/x7) = 8.944811110` (9 dp); the gap difference between the two seven-flux variants rounds to `0.000392`; `log 7 = 1.945910` |
| Quadratic MAC thresholds | `x_*` root of `Phi_*(x)=2/137` rounds to `2.711571818e-3` (also `2.7115718183e-3`, `2.711571818314e-3`); `x_crit` root of `Phi_vol(x)=2/137` rounds to `9.5442790266e-4` (also `9.544279e-4`); the two rounding cells are disjoint; `D_* = 2/137 = 0.0145985401459854`; `Phi_vol(1/8192) = 2.3014909717e-4`; `Phi_*(1/8192) = 2.7942523523e-5`; `R_* = 5.1707905627`; `2R_* = 10.3415811`; routing ratios `18.61909135`, `14.32547591`, `8.25367648`; `c = 1/8192 = 1.220703125e-4`; `delta = e^c - 1 = 1.220777633837710765e-4`; `L = log(1/delta) = 9.010852311502157`; `L+log2 = 9.7039994921`; `r_min = 0.999755874275555` |
| S1_5 thresholds | `H_* = f^{-1}(2/2055) = 4.8685499419e-4`; `s5# = H_*^(1/32) = 0.7879183925` (also `0.787918392532`); `eta_* = e^(1/2055)-1 = 4.867364226148e-4`; `s5 = 0.787912395126`; `s5# - s5 = 5.9974e-6`; `C_opt = 1/eta_* = 2054.50004055` |
| Finite-group defects | `D(G)=15 ln(N_G/|G|)` at 6 and 12 dp for `Z2, Z3, Z4, Z5, S3, D8, Q8, 2T` with exact commuting 4-tuple counts `N_G = 16, 81, 256, 625, 126, 736, 736, 5856`; stale printed `72.412725` is rejected from the rounding cell of `45 ln 5`; pure-link `Z2` exponent identity `16(-3V+3)-(-48V+3)=45` for `V=1,8,64` |
| Weighted-coherence corrections | `N_touch(n)=n^2(n+1)(n+3)` anchors `60,216,560,1200,2268,3920` and exact difference `n^2` from the stale count; `L(4)=1/80` (stale `7/576`); `W(4)=3/224` (stale `5/384`); `W(6)=65/9072` (stale `65/9216`); monotone decrease of `W(n)` for `n>=4` proved by a nonnegative cross-difference polynomial; `R_coh(4)=120/7`; limits `7/5, 5/16, 7/16`; rate-budget coefficient factors BASE `3/(4n^2)` vs stale `3/(8n^2)` and SITE `5/(4n^2)` vs `5/(8n^2)` |
| Weyl-cell pi constants | `sqrt(3) pi = 5.441398` and `5.4413980927`; `2 sqrt(3) pi = 10.882796` and `10.8827961854` |

The 6 entries explicitly **not** certified here (declared numerical-only) are `Omega_1l = 2.066494151` (Ewald lattice sum), strong-coupling window values `0.3637`, `0.363724`, `0.001836866`, `0.009446`, `0.009578`, `0.3626`, `beta_s = 0.00202125` (needs the upstream `r_KP` input), and the small-torus crossing `beta* = 0.31528`. They must not be cited as exact certificates from this note.

The certificate table's 10 deliberate corruption controls were all caught: wrong rounding literals for `x_*`, `x_crit`, `t0`, `s5#`; stale `72.412725` accepted as `45 ln 5`; stale `7/576` or `5/384` accepted; `8.944419` accepted as the exact sevenfold gap; wrong `sqrt(3) pi`; `8.944811` accepted as `log(7/t0)`.

## 2. Public self-contained testbed

`research/code/reproducibility_errata_testbeds.py` uses only the Python standard library, reads no files, and prints deterministic lines. It runs 53 checks:

- 11 flux-gap constants (including the two distinct seven-flux values and the exact sevenfold boundary);
- 10 two-threshold MAC checks (rounding cells, separation, values at `1/8192`, `R_*`, routing ratios, `D_*`);
- 6 `S1_5` threshold checks;
- 9 finite-group checks from **exact enumeration** of commuting 4-tuples for `Z2, Z3, Z4, Z5, S3, D8, Q8, 2T`, including rejection of stale `72.412725`;
- 9 weighted-coherence rational checks;
- 4 Weyl-cell `sqrt(3) pi` checks;
- 4 exact `1/8192` calibration checks (`c`, `delta`, `L`, `r_min`).

It finishes with `SUMMARY PASS=53 FAIL=0` and `CORRUPTION CONTROLS 10/10 caught`, exiting 0 only when both hold. Required scope: exact finite arithmetic and finite-group enumeration only; no 4D Wilson theorem is claimed.

## 3. Clean-room replay

The seed statement-fidelity testbed and this note's testbed were each staged by hash into fresh temporary clean rooms and run twice under `python3 -E -s -B` with a minimal environment (`PATH`, `LC_ALL=C`, `LANG=C`, `TZ=UTC`, `HOME=clean-room`, stdin closed):

| Target | Source SHA-256 | Run 1 & 2 | Deterministic | Companion log |
|---|---|---|---|---|
| seed statement-fidelity testbed (66 checks) | `4247507d...499ba24b` | rc 0, `SUMMARY PASS=66 FAIL=0`, 0 stderr | byte-identical stdout | equals stdout |
| this note's testbed (53 checks) | `01cdb81b...42594703` | rc 0, `SUMMARY PASS=53 FAIL=0`, 10/10 controls, 0 stderr | byte-identical stdout | none |

Controls caught (6/6): one-token semantic tamper on each target (run fails with rc 1 and changed output); one-byte hash tamper on each target (SHA-256 mismatch detected); missing-dependency control (removing the imported module from a clean room gives `ModuleNotFoundError`; restoring it gives `IMPORT_OK 110`); source-slot immutability (target file hashes and source directory listing unchanged after all runs).

## 4. Hash-pinned public snapshot audit

Snapshot `2026-12-24T15:39:56Z`: **1,397 files, 26,272,068 bytes, 1,146 Markdown files, 177 Lean files, 1,186 research entries**; every file SHA-256 is recorded in the snapshot manifest. Independent checks (9/9 executed without failure):

1. **Key files present and hashed:** `README.md`, `STATUS.md`, `RESULTS.md`, `ERRATA.md`, `docs/FORMALIZATION.md`, `docs/GLOSSARY.md`, `lean/earlier report.lean`, `research/WALL_BRIDGES_BUDGETS_SEPARATORS.md`.
2. **Lean code-level token scan** (comments and strings stripped): `sorry` = 3 (`lean/YM/ChallengeV02/YMChallengeV02.lean:625`; `lean/YM/report/Target.lean:57,75`); `native_decide` = 3 (`lean/earlier report.lean:20,25,31`); `admit`, custom `axiom`, `opaque`, `unsafe`, `implemented_by`, `extern` = 0. `docs/FORMALIZATION.md:27` still states that source files avoid `sorry` and `native_decide`, so the policy-text contradiction persists.
3. **Module map and imports:** 74 actual `lean/YM/` group directories vs 34 unique module names listed in the map table (42 groups missing; an earlier working report and an earlier working report duplicated); 369 import lines, 3 unresolved imports (`lean/YM/report/AxiomAudit.lean:1 FluxSplit`, `:2 PinnedCore`, `research/W39_SIGPACK_AxiomAudit.lean:1 SigPack`).
4. **Threshold symbol collision persists:** `README.md:126`, `STATUS.md:35`, `RESULTS.md:10`, `docs/GLOSSARY.md:35` call `2.711571818e-3` by `x_crit`, while `research/MAC_REFEREE.md:39` defines `x_crit = 9.5442790266e-4`. Exact certificates above prove the two rounding cells are disjoint and the second symbol must be renamed (`x_*` or `x_crit*`).
5. **Z5 erratum persists:** `72.412725` occurs 4 times across 3 research files, including `research/WALL_BRIDGES_BUDGETS_SEPARATORS.md:155`; `ERRATA.md` does not mention `72.412725`; the exact value is `45 ln 5 = 72.424706059535...`.
6. **Scrubbed provenance placeholders:** 3,302 token hits in 653 Markdown files (`report/<digits>` 2,337; `the working archive` 288; `[redacted]` 247; `report report` 195; `lean/YM/report/` 175; `{report` 49; `report-<n>` 11). Slot-ID-like tokens in public Markdown: 0 at snapshot.
7. **Strong-claim and toy-to-Wilson scan:** 720 hedged strong-claim sentences; 40 conservative unhedged candidate sentences, all reviewed as quoted Clay-target statements, theorem-antecedent descriptions, or explicit negations (e.g. `README.md:13`, `ledger/CLAIMS.md:52`, "Nothing here proves ..."); 3 toy/model-to-Wilson candidates are explicit negative disclaimers. **No genuine unhedged Clay or mass-gap overclaim was found.**
8. **Withdrawn/stale token scan:** 13 errata tokens across the snapshot total 289 occurrences, all in errata, referee, audit, or convention-contrast contexts in the sampled files; no fresh live use outside those contexts was established (token-level screen, not full semantic classification).

Recommended public corrections, in priority order: fix the `native_decide`/`sorry` policy sentence or the files; regenerate the module map and repair the three bare imports; rename the living-doc `x_crit` for `2.711571818e-3` to `x_*` and reserve `x_crit` for `9.5442790266e-4`; correct the Z5 table entry to `72.424706` and record it in `ERRATA.md`; restore or map scrubbed artifact identifiers.

## 5. Scope statement and limitations

- All certificates are exact finite rational enclosures or exact finite-group calculations. The numerical-only list in §1 is outside exact certification.
- The snapshot audit is tied to the recorded hashes; the live archive is under active update and can drift after this snapshot.
- The prose scanner is conservative syntax-level; its candidate list is a review queue, not a semantic proof. No public document was edited by this work.
- Actual 4D SU(2) Wilson existence, uniqueness, uniform-lattice and continuum limits, `E`, `(B_tun)`, `(H1)`, `(H2)`, `(BP_loc)`, the mass gap and the Clay problem remain **OPEN**. Nothing here is a Clay proof or a toy-to-Wilson promotion.

## Files

- `research/EXACT_REPRODUCIBILITY_ERRATA_TESTBEDS.md` (this note)
- `research/code/reproducibility_errata_testbeds.py` (self-contained 53-check exact testbed with 10 corruption controls)

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
