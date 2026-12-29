# Certified Exact Constants and Mechanical Validation of the Atom-Direct report Opening Ledger

## Summary

An independent exact-rational interval kernel certifies the load-bearing numerical constants of the synthesis and next-wave opening ledger, an exact finite testbed confirms the class-extremum witness behind the flagship kill test, and a mechanical validator confirms that the frozen 24-campaign opening ledger names exactly one atom and one falsifiable kill test per campaign while every actual-Wilson row stays open. No unconditional 4D SU(2) Wilson target is claimed.

## 1. Certified exact constants

All decisions use exact rational arithmetic (`fractions.Fraction`) with explicit series remainder bounds; decimal strings are presentation only.

| Quantity | Certified value (rounded display) |
|---|---|
| tuned-box ceiling constant `c` | `1/8192 = 0.0001220703125` |
| `delta = e^c - 1` | `0.000122077763383771…` (`> c`) |
| `r_1 = I_2(1)/I_1(1)` | `0.240193723870090…` |
| `r_2 = I_3(1)/I_1(1)` | `0.039225104519641…` |
| `r_3 = I_4(1)/I_1(1)` | `0.004843096752244…` |
| `S_1, S_2, S_3` | `4.423925317880…`, `1.558870650273…`, `1.126231900185…` |
| `A_T = e^{-6T}(S_T^3 - 1)` | `A_1 = 0.212134467081… > delta`; `A_2 = 1.7131150405964e-5`; `A_3 = 6.526208059e-9` |
| `A_2/delta`, `A_3/delta` | `0.14032981872…` (0.14033), `5.345943e-5…` (5.346e-5) |
| low-sector witnesses | `Q_2 = 0.1940101376…` (~0.194), `Q_3 = 0.0427379951…` (~0.0427) |
| `log(1+Q_2)`, `log(1+Q_3)` | `0.1773175054… > c`, `0.0418499413… > c` |
| fixed-slice ceiling `ln(12.643831475/6.279606331)` | `0.699862173439610… = 5733.270925 c` |
| `L = (1/2) ln(63/32)` | `0.3386994117959031…` |
| gap chain | `ln(3425/3416) = 0.002631195787865182… < 23/5000 < 29/6250 < 93/20000` |
| exact rational identities | `C_* = 1708/25`, `s_* = 2/137`, `C_* s_* = 3416/3425`, `1-q = 9/3425`; `1+2/n = (1+1/n)^2 - 1/n^2`; `(n/(n-1))^3 = 8, 27/8, 64/27`; `6n^2(n+1)^2 <= 24n^4` |
| further exact checks | `B_min = 536666441/1536288768 = 0.34932654080304… > 3/20`; `77^77/76^78 = 0.0360019181644313…` |

Fifty-eight deterministic checks pass with zero failures; fourteen deliberately corrupted claims (wrong thresholds, misplaced digits, wrong signs, non-optimal grid equality, suboptimal non-diagonal candidates) are all rejected.

## 2. Finite testbed for the class extremum

On the rational spectrum `(1, 1/2, 1/4)` with `m = 1/10`, `M = 10`:

- `K_* = mI + (M-m)P_0` attains `Tr(T_D^T)/lambda_max(T_D)^T = 1 + sum_{i>=1}(m d_i/(M d_0))^T` exactly for `T = 1, 2, 3`;
- over all 343 diagonal grid points with 7 levels per eigenvalue it is the unique minimizer for each `T`;
- the exact identity also holds on eight deterministic rational four-dimensional spectra;
- four non-diagonal rational rank-one admissible `K` samples are rigorously strictly worse using a rational characteristic-polynomial bracket for the largest eigenvalue.

This is a finite-dimensional statement about the trace-ratio class; it is not a statement about the actual Wilson operator.

## 3. Mechanical validation of the frozen opening ledger

The frozen ledger (43,387 bytes; SHA-256 `923c8a39580e55799fb555ebb2be0ce500d8b0a71e133e3c185c883ee187b77b`) passes 39 of 39 checks:

- 24 campaigns with 24 unique single-token atoms and ordered rows `G53-01..G53-24`, all open (18 actual-Wilson leaf rows plus 6 structural/proof-chain/kinematic/external/scope/adjacent-dimension rows);
- each campaign carries one falsifiable kill test (all pass a decisive-token lexicon) and one consumer; no synthesis-only or survey-only campaign is present;
- the top-five scout mapping of atoms to campaigns is exact;
- all four numeric literals in the flagship kill test (`0.14033`, `5.346e-5`, `0.194`, `0.0427`) agree with the independent exact certificates within half an ulp of the quoted precision;
- 18 tamper controls (dropped campaign, duplicate row, `PROVED` label, closed status, empty or weak kill test, two atoms, duplicate atom, missing consumer, swapped ids, scout mismatch, wrong schema, missing rules, synthesis-only text, short kill test, non-string atom, missing no-go block) are all rejected.

**Errata note.** A draft of the ledger quoted `A_3 = 6.526223088e-9`, which is the upper endpoint of an enclosure rather than the tight value `6.526208059e-9`; the frozen ledger instead states `A_3 = 5.346e-5 delta`, which is certified consistent. The frozen ledger's additional low-sector witness (`K = mI`, `X_T >= log(1+Q_T) > c`, `Q_2 ≈ 0.194`, `Q_3 ≈ 0.0427`) is independently certified.

**Corpus census.** The wave contains 24 campaign ledgers with 192 seeded ledger-item rows and zero enumerated actual-Wilson G-row records; the "72 G-rows" phrase is a policy count only. Of 415 reports, 414 carry an Integrator card in their opening block (the single exception is a support report).

## 4. Scope

Everything above is a finite exact computation or a mechanical ledger validation. All actual-Wilson targets - existence, UV-OS, uniqueness, continuum mass gap, Clay, and all opening-ledger rows `G53-01..G53-24` - remain open.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
