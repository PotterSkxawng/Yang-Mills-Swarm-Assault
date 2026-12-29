# Certified exact constant and erratum testbed for reproducibility and statement fidelity

## Summary

An independent, pure-standard-library exact rational/integer/enumeration testbed certifies the headline finite/rational constants of the accepted reproducibility and statement-fidelity cores, with deliberate corruption controls, while a read-only live audit confirms which errata and statement-fidelity defects persist in the public archive. No actual 4D SU(2) Wilson statement is proved, refuted or promoted; all actual-Wilson targets remain open.

## Scope

All results below are exact finite, rational, integer or enumeration certificates, or read-only snapshot findings. Decimal roots and logarithms are display values; every sign and inequality is decided in exact rational or integer arithmetic. The two-state transfer matrix is a toy/abstract testbed only. Nothing here proves or refutes actual 4D SU(2) Wilson existence, continuum/thermodynamic limits, `E`, `(H1)`, `(H2)`, `BP_loc`, the mass gap, or the Clay problem.

## 1. Threshold roots (exact rational brackets)

With `Phi_MAC(x) = 2 sum_i 2^{3-i} log(1 + (exp(2^{3+i} x)-1)^2)` and `Phi_*(x) = 2 sum_i 2^{3-i} log(1 + (exp(3^i x)-1)^2)`:

| Root | Exact rational bracket | Width | Display midpoint (only for reading) |
|---|---|---|---:|
| `Phi_MAC(x) = 2/137` | `(156373467/163840000000, 39093367/40960000000)` | `6.10e-12` | `9.544279022216797e-4` |
| `Phi_*(x) = 2/137` | `(138832477/51200000000, 55532991/20480000000)` | `9.77e-12` | `2.7115718212890627e-3` |

The brackets are disjoint and ordered (`0.0009544279... < 0.0027115718...`). Exact rational sign certificates also hold at `1/8192` (both below `2/137`), `0.0009544` (both below), `0.0009545` (`Phi_MAC` above, `Phi_*` below), `0.001` (`Phi_MAC` above, `Phi_*` below), `0.00271157` (`Phi_MAC` above, `Phi_*` below), and `0.00271158` (both above). **Erratum:** living summary files label `2.711571818e-3` as `x_crit`, while the referee report reserves `x_crit = 9.544279e-4` for the `Phi_MAC` root; the two roots must not be identified.

## 2. Exact finite-group commuting-tuple separators

For a finite group `G`, `N_G = |Hom(Z^4,G)|` is the number of ordered commuting 4-tuples and `D = 15 log(N_G/|G|)`. Every group's axioms were checked and all commuting 4-tuples enumerated exactly; `D > 2/137` is certified by the exact rational inequality `(N_G/|G|)^2055 > exp(2)`.

| `G` | `|G|` | `N_G` | `D = 15 ln(N_G/|G|)` | Public 6-dp value |
|---|---:|---:|---:|---:|
| `Z_2` | 2 | 16 | 31.191623125198 | 31.191623 |
| `Z_3` | 3 | 81 | 49.437552990065 | 49.437553 |
| `Z_4` | 4 | 256 | 62.383246250395 | 62.383246 |
| `Z_5` | 5 | 625 | 72.424706059535 | **72.424706** (public table prints **72.412725**: erratum) |
| `S_3` | 6 | 126 | 45.667836565851 | 45.667837 |
| `D_8` | 8 | 736 | 67.826828655736 | 67.826829 |
| `Q_8` | 8 | 736 | 67.826828655736 | 67.826829 |
| `A_4` | 12 | 576 | 58.068015163618 | 58.068015 |
| `2T` | 24 | 5856 | 82.457523379398 | 82.457523 |

The same public table row also prints `-15 log 5 = -24.141575`; the exact value is **`-24.141569`**. For abelian `Z_q`, `N_G=q^4` and `D=45 ln q` (`(q^4/q)^15 = q^45`); the pure-link `Z_2` exponent identity `16(-3V+3)-(-48V+3)=45` holds for `V=1,8,64`. The public errata file contains no entry for either `Z_5` number.

## 3. Weighted-coherence geometry and constants

Full 4D cube-anchor enumeration for the 7 distinct fine-link bases versus the 4 loop vertices:

| `n'` | Correct `N_touch` (7 bases) | `n'^2(n'+1)(n'+3)` | Stale count (4 vertices) | `n'^2(n'+2)^2` |
|---:|---:|---:|---:|---:|
| 2 | 60 | 60 | 64 | 64 |
| 3 | 216 | 216 | 225 | 225 |
| 4 | **560** | 560 | **576** | 576 |
| 5 | 1200 | 1200 | 1225 | 1225 |
| 6 | 2268 | 2268 | 2304 | 2304 |
| 7 | 3920 | 3920 | 3969 | 3969 |

Exact identities: `n'^2(n'+2)^2 - n'^2(n'+1)(n'+3) = n'^2`. With `N_touch=n'^2(n'+1)(n'+3)`: `L(4)=1/80` (stale `7/576`), `W(4)=3/224` (stale `5/384`), `W(6)=65/9072` (stale `65/9216`), and `W_corr(n') <= 3/224` for every even `n'>=4` with equality at `n'=4`, certified by `48n'^2(n'+1)(n'+3)-224(7n'^2+8)=16(n'-4)(3n'^3+24n'^2+7n'+28) >= 0`. Also `R_coh^(1)(4)=120/7`, `R_coh^(1)(n') <= 3n'^2` (BASE) and `<= 5n'^2` (SITE) for all `n'>=1`; under universal `L <= 1`, the rate budget is `kappa <= 3 alpha_D/(4n^2)` BASE and `5 alpha_D/(4n^2)` SITE (the stale `3/(8n^2)`, `5/(8n^2)` are exactly a factor 2 smaller).

## 4. Zero-coupling gauge-invariant margin erratum

The superseded margin `(1+1/n')^2` with four-corner anchors `n'^2(n'+1)^2` differs from the corrected exact value `1+2/n'` with anchors `n'^3(n'+2)` by exactly `1/n'^2` (anchors differ by `n'^2`). At `n'=4`: stale `25/16` (400 anchors) versus corrected `3/2` (384 anchors), difference `1/16`. A live snapshot finds the superseded `(1+1/n')^2` on 49 lines in 18 public Markdown files (including `RESULTS.md:554`), the corrected `1+2/n'` on 107 lines, and no entry in `ERRATA.md`.

## 5. Hash-pinned replay closure and findings

A 31-target, 137-file clean-room rerun manifest was verified file-by-file when its bundle was present (137/137 SHA-256 and byte matches against both the manifest and `SHA256SUMS`; 0 extra/missing; AST scan of 67 staged Python files found imports only from 19 standard-library modules plus 13 local support modules, zero third-party). Its recorded summary is 31/31 targets passing with 14,384 checks. Both recorded findings were re-verified against artifacts: a missing derived toron certificate regenerates to canonical hash `e6fa24ebed5eac304bdb64cbd11b8858d67c74ae3b250f846266eaa46846006e` (4,113 bytes); and one shipped engine certificate (`81f0931e...483`, 2,015,990 bytes) differs from its recorded deterministic regeneration (`3d142811...de9`, 2,015,984 bytes) only by equivalent interval-node endpoints (benign representation drift, not a constant change). **Availability caveat:** the staged bundle directory was absent on a later rerun; the manifest, checksum list and rerun results remain present and mutually consistent, but the payload should be restored or rebuilt for a complete current clean-room replay.

## 6. Live statement-fidelity defects at snapshot `2026-12-24T15:40:27Z`

The public archive has 1,129 Markdown files and 175 Lean files (174 under `lean/YM` in 74 module groups plus 1 root). Comment/string-aware token scanning and line-locked text checks find:

- **Lean policy contradiction:** three `native_decide` proofs at `lean/earlier report.lean:20,25,31` while `docs/FORMALIZATION.md:27,83` says source files avoid `native_decide`.
- **`sorry` policy contradiction:** three code-level placeholders at `lean/YM/ChallengeV02/YMChallengeV02.lean:625` and `lean/YM/report/Target.lean:57,75` while `docs/FORMALIZATION.md` says source files avoid `sorry`.
- **Threshold symbol collision:** living files `README.md:126`, `STATUS.md:35`, `RESULTS.md:10`, `docs/GLOSSARY.md:35` call `2.711571818e-3` `x_crit`, while `research/MAC_REFEREE.md` defines `x_crit = 9.544279...e-4`.
- **`Z_5` row errors** at `research/WALL_BRIDGES_BUDGETS_SEPARATORS.md:155`: both `72.412725` and `-24.141575` are wrong; no entry in `ERRATA.md`.
- **Zero-coupling erratum** `(1+1/n')^2 -> 1+2/n'` still live in public Markdown (49 lines in 18 files, including `RESULTS.md:554`); no `ERRATA.md` entry.
- Three unmerged candidate packages in the live submission inbox still carry the stale weighted-coherence constants (`N_touch=n'^2(n'+2)^2`, `7/576`, `5/384`, `3 alpha_D/(8n^2)`, `5 alpha_D/(8n^2)`); they are not present in the public repository.

## 7. Reproducibility and corruption controls

The companion public testbed `research/code/c23_l4_exact_testbed.py` is pure Python 3 standard library, reads no files, uses no clock, randomness or network, and prints a PASS/FAIL summary. It checks the threshold sign table, nine finite-group enumerations, cube-anchor counts and coherence constants, zero-coupling identity, `Z_5` erratum values, a two-state toy transfer spectrum, and synthetic corruption controls that verify stale constants and wrong signs are rejected. The full working testbed logs `SUMMARY PASS=161 FAIL=0`; the live snapshot audit logs `SUMMARY SNAPSHOT_CHECKS_PASS=17 FAIL=0 stale_rule_hits=74`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
