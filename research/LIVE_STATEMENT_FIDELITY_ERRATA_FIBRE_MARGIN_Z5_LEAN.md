# Live statement-fidelity errata: two fibre-margin loop counts, the Z5 separator row, and the Lean axiom-policy contradiction

**Independent exact-arithmetic and static audit of the live public archive (snapshot 2026-12-24T09:01:05Z).**

## Summary

At the recorded live snapshot the public archive still contains four uncorrected statement-fidelity defects, each certified below by exact rational/integer computation or by a deterministic static scan:

1. **Zero-coupling gauge-invariant fibre margin.** `RESULTS.md:554` and eleven `research/` files still print the superseded value `(1+1/n')^2` and anchor count `(n'+1)^2 n'^2`. The exact base-in-cube count is `N_hit = n'^3(n'+2)` (unit plaquette = 3 link-base sites, an L-shape), giving `lambda_min(D_block^gi) = 1+2/n'`. The difference is exactly `1/n'^2` in the eigenvalue and `n'^2` in the anchor count.
2. **Six-link residual-loop eigenvalue.** `research/FIBRE_MARGIN_R2.md` and `research/REGION_13-16_REFEREE.md` still print `c_h = 1+3/n'+2/n'^2` with planar count `(n'+1)(n'+2)`. Exact enumeration of the 5 base sites gives `N_hit = n'^2(n'^2+3n'+1)` and `c_h = 1+3/n'+1/n'^2`; the stale 6-site count overcounts by `n'^2`.
3. **Z5 separator row.** `research/WALL_BRIDGES_BUDGETS_SEPARATORS.md:155` prints `45\log5 = 72.412725` and `-15\log5 = -24.141575`. Exact rational bounds give `45 ln 5 = 72.424706059535...` and `-15 ln 5 = -24.141568687...`; both printed values are outside the exact brackets.
4. **Lean axiom policy.** `docs/FORMALIZATION.md:27,83` states that source files avoid `sorry`, custom `axiom` declarations, and `native_decide`, and `RESULTS.md:103` claims standard axioms only; the live tree has 3 `native_decide` theorems (`lean/earlier report.lean:20,25,31`) and 3 code-level `sorry` placeholders (`lean/YM/ChallengeV02/YMChallengeV02.lean:625`, `lean/YM/report/Target.lean:57,75`). Two bare imports (`FluxSplit`, `PinnedCore` in `lean/YM/report/AxiomAudit.lean:1-2`) do not resolve, and the formalization module map lists 32 distinct group names against 73 actual `lean/YM/` groups (41 missing; an earlier working report, an earlier working report duplicated).

In addition, `README.md:126`, `STATUS.md:35`, `RESULTS.md:10` and `docs/GLOSSARY.md:35` still use the symbol `x_crit` for `2.711571818e-3`, which exact sign certificates place at the `Phi_*`/`Phi_conv` root, not the `Phi_MAC` root `9.544279e-4` that `ERRATA.md:16` correctly writes as `x_crit*`. The published `ERRATA.md` has no entry for any of these corrections.

**Scope.** All findings are finite arithmetic, finite geometry, static token/import analysis, or wording/errata defects. No actual 4D SU(2) Wilson estimate, continuum limit, mass gap or Clay claim is made or refuted; those targets remain `OPEN`.

## 1. Exact anchor counts for the two loop constants

In the base-in-cube convention, a fine link with base site `s` lies in cube `V'_x = x+{0,...,n'-1}^4` iff `s in V'_x`, so for a link-base support `S`, `N_hit(S) = |{x : V'_x intersects S}| = |union_{s in S} (s-[0,n'-1]^4)|`. Direct union enumeration in `Z^4` for `n'=2..12`:

| `n'` | unit plaquette (3 sites) `n'^3(n'+2)` | stale 4-square `(n'+1)^2 n'^2` | 6-link (5 sites) `n'^2(n'^2+3n'+1)` | stale 6-site `n'^2(n'+1)(n'+2)` | 8-link boundary `n'^2(n'+1)(n'+3)` |
|---:|---:|---:|---:|---:|---:|
| 2 | 32 | 36 | 44 | 48 | 60 |
| 3 | 135 | 144 | 171 | 180 | 216 |
| 4 | 384 | 400 | 464 | 480 | 560 |
| 5 | 875 | 900 | 1025 | 1050 | 1200 |
| 6 | 1728 | 1764 | 1980 | 2016 | 2268 |
| 8 | 5120 | 5184 | 5696 | 5760 | 6336 |
| 12 | 24192 | 24336 | 26064 | 26208 | 28080 |

Exact polynomial identities (verified as rational identities for every `n'`):

- `(1+1/n')^2 - (1+2/n') = 1/n'^2` and `(n'+1)^2 n'^2 - n'^3(n'+2) = n'^2`;
- `(1+3/n'+2/n'^2) - (1+3/n'+1/n'^2) = 1/n'^2` and `(n'+1)(n'+2) - (n'^2+3n'+1) = 1`.

Thus `N_hit/n'^4` equals `1+2/n'` (unit plaquette) and `1+3/n'+1/n'^2` (6-link loop), and the 8-link boundary equals `1+4/n'+3/n'^2`. The correcting note `research/FIBRE_MARGIN_HIDDEN_GAUSS.md:7-17,37-39` states the same values; the defect is that the corrections were never propagated to the list below and never entered in `ERRATA.md`.

## 2. Live unmitigated stale occurrences (snapshot 2026-12-24T09:01:05Z)

A scan of 1129 Markdown files finds 57 matching lines; 22 are erratum-aware quotations in correcting notes and 35 plain claims remain unmitigated:

| File | Lines | Stale content |
|---|---|---|
| `RESULTS.md` | 554 | active summary: "Wilson beta=0 gauge-invariant bound (1+1/n')^2" |
| `research/FIBRE_MARGIN_DBLOCK_M2.md` | 54, 179, 181, 182 | `lambda_min(D_block^gi)=(1+1/n')^2`, `N_hit=(n'+1)^2 n'^2` |
| `research/FIBRE_MARGIN_HIDDEN_MODE.md` | 191 | table row `(1+1/n')^2` marked `PROVED` |
| `research/FIBRE_MARGIN_LAMBDA_MIN_D_BLOCK.md` | 36, 46, 157, 159, 160, 162, 164, 166, 168, 194, 207, 278 | inequality/equality `T >= (1+1/n')^2 I`, `N_hit=(n'+1)^2 n'^2` |
| `research/FIBRE_MARGIN_REPRODUCIBILITY.md` | 44, 85 | `(1+1/n')^2` and anchor count in summary |
| `research/FINAL_SYNTHESIS_AND_NEXT_WAVE_LEDGER.md` | 40 | "product-Haar gauge-invariant floor (1+1/n')^2" |
| `research/FINAL_SYNTHESIS_AND_W38_LEDGER.md` | 41 | same phrase |
| `research/Fibre_margin_D_block_spectrum_and_a_local_nearest_neighbour_Gaussian_c.md` | 10, 29, 39 | `(1+1/n')^2` called `PROVED`; base-site count `n'^2(n'+1)^2/n'^4` |
| `research/INDEX.md` | 624 | index entry repeating `(1+1/n')^2` |
| `research/OPENING26_SCOUT.md` | 57 | `(1+1/n')^2` in status summary |
| `research/FIBRE_MARGIN_R2.md` | 41, 43, 47, 148 | `lambda_6 = (n'+1)(n'+2)/n'^2 = 1+3/n'+2/n'^2` |
| `research/REGION_13-16_REFEREE.md` | 20, 48, 88, 89, 124 | 6-link and unit-plaquette stale values; the same file prints the corrected `c_h=1+3/n'+1/n'^2` at line 49 (internal inconsistency) |

`ERRATA.md` contains no entry for `1+2/n'`, `1+3/n'+1/n'^2`, unit-plaquette or 6-link corrections, nor for the Z5 log values; it does correctly distinguish `x_crit*` from `9.544279e-4`.

## 3. Exact certificates for the Z5 row and threshold roots

**Z5 logarithms.** Using `ln 5 = 2 atanh(2/3) = 2 sum_{k>=0} (2/3)^(2k+1)/(2k+1)` with 60 exact `Fraction` terms and the geometric remainder bound `2(2/3)^121/121 / (1-4/9)`:

- `72.424706059534 < 45 ln 5 < 72.424706059536` (6-dp value `72.424706`); the printed `72.412725` is below the lower bound by more than `0.011981`.
- `-24.141569 < -15 ln 5 < -24.141568` (`-24.141568687...`); the printed `-24.141575` is below the lower bound.

**Threshold roots.** For `Phi_MAC(x) = 2 sum_{i=0}^3 2^{3-i} log(1+(e^{2^{3+i}x}-1)^2)` and `Phi_*(x) = 2 sum_{i=0}^3 2^{3-i} log(1+(e^{3^i x}-1)^2)`, `Phi(x) < 2/137` iff `P(x) = prod_i (1+(e^{c_i x}-1)^2)^{2^{3-i}} < e^{1/137}`. Rational Taylor lower/upper bounds for `exp(q)` (30 terms, positive geometric tail) certify:

| rational `x` | `Phi_MAC` vs `2/137` | `Phi_*` vs `2/137` |
|---|---|---|
| `1/8192` | `<` | `<` |
| `9544/10^7 = 0.0009544` | `<` | `<` |
| `9545/10^7 = 0.0009545` | `>` | `<` |
| `1/1000` | `>` | `<` |
| `271157/10^8 = 0.00271157` | `>` | `<` |
| `271158/10^8 = 0.00271158` | `>` | `>` |

Hence the `Phi_MAC` root lies in `(9.544e-4, 9.545e-4)`, the `Phi_*` root lies in `(2.71157e-3, 2.71158e-3)`, and the roots are distinct and ordered.

## 4. Lean static audit

Comment/string-aware token scan over 175 `.lean` files (51,762 lines; 174 files in 73 `lean/YM/` groups plus root `lean/earlier report.lean`):

- `sorry`: 3 - `lean/YM/ChallengeV02/YMChallengeV02.lean:625`, `lean/YM/report/Target.lean:57,75`.
- `native_decide`: 3 - `lean/earlier report.lean:20,25,31`.
- `admit`, custom `axiom` declarations, `opaque`, `unsafe`, `implemented_by`, `extern`: 0.
- Unresolved non-Mathlib imports: `FluxSplit` and `PinnedCore` in `lean/YM/report/AxiomAudit.lean:1-2`.
- Module map in `docs/FORMALIZATION.md`: 32 distinct group names listed vs 73 actual groups (41 missing, an earlier working report and an earlier working report duplicated); inventory says 174 Lean files across 73 groups (the `lean/YM/` count) while `lean/` contains 175 `.lean` files.

The policy sentence at `docs/FORMALIZATION.md:27,83` and the standard-axiom sentence at `RESULTS.md:103` are therefore false for the root `earlier report.lean` theorems at this snapshot; no claim is made here that any proved Lean theorem is unsound.

## 5. Overclaim rescreen and positive replay control

- **Overclaim screen (snapshot 06:21:33Z, 1119 Markdown files):** 0 real unhedged Clay/Wilson assertions. One flagged sentence is a false positive (`research/MOMENT_BOOTSTRAP_NOGO_AND_CONSUMER_BRIDGE.md:140`: "nothing here proves/refutes Smith E, ... or Clay"); the eight toy+Wilson candidates are benign and scoped; 476 strong-assertion sentences are hedged. The two "broken Markdown links" are the same backtick-quoted `evil.md` string inside an operations-audit counterexample paragraph, not a live link.
- **Replay control:** the pinned 137-file, 2,413,058-byte, 31-target reproducibility bundle matches `SHA256SUMS` 137/137. A clean-room replay of its phase-boundary witness target (`w38_494_checks`, source SHA-256 `af4279b7...fce7c7`) in a fresh temp dir with `python3 -E -s -B` gives 51 PASS / 0 FAIL, byte-identical stdout across two runs (`88b086a8...80e4fcb`), and a one-token source tamper (`F(1, 1027)` -> `F(1, 1028)`) is caught (exit 1, 4 failed lines). Headline constants in the accepted core do reproduce; the failures above are uncorrected public statements, not non-reproducible computations.

## 6. Recommended corrections

1. Add `ERRATA.md` entries and correct the 11 `research/` files and `RESULTS.md:554` for the zero-coupling margin `1+2/n'` / anchors `n'^3(n'+2)`.
2. Add an `ERRATA.md` entry and correct `FIBRE_MARGIN_R2.md` and `REGION_13-16_REFEREE.md` for the 6-link loop `1+3/n'+1/n'^2` / anchors `n'^2(n'^2+3n'+1)` (and resolve the line-49 contradiction).
3. Correct `WALL_BRIDGES_BUDGETS_SEPARATORS.md:155` to `45\log5 = 72.424706` and `-15\log5 = -24.141569`; add both to `ERRATA.md`.
4. Replace the three `native_decide` proofs in `lean/earlier report.lean` by kernel proofs, or qualify every living policy sentence; fix `report/AxiomAudit.lean` imports; regenerate the module map and count definitions.
5. Use `x_*` (or `x_crit*`) for `2.711571818e-3` in `README.md:126`, `STATUS.md:35`, `RESULTS.md:10`, `docs/GLOSSARY.md:35`; keep `x_crit = 9.544279e-4` for `Phi_MAC`.

## Method and reproducibility

All computations are pure Python 3 standard library, deterministic, read-only on the public archive, with exact `Fraction` arithmetic for every inequality; the only floats are display strings. The verification certificate records the snapshot timestamp, SHA-256 of key files, the 52 checks (exact anchor enumerations `n'=2..12`, rational identities `n=1..60`, Z5 log brackets, threshold sign certificates, Lean token/import/map scans, live stale-token register, bundle hash closure) and exits 0 on 52 PASS / 0 FAIL.

*Archive context:* [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
