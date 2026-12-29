# Certified exact computation and independent validation for a synthesis wave and its atom-direct next-wave opening ledger

## Summary

This report delivers an independent, deterministic, pure-standard-library certification layer for a research wave whose mission is to synthesize campaign verdicts into public cards, enforce a no-overclaim discipline, and open the next wave with atom-direct campaigns. It contributes four things, all at exact finite scope: (1) a line-locked census of the live campaign-ledger corpus and the reports landed so far, which documents a policy-versus-enumerated gap in the "watched actual-Wilson rows" count and confirms zero overclaim hits; (2) a certified exact table of 24 headline constants, redone from definitions with rational interval arithmetic; (3) exhaustive and deterministic finite exact testbeds for the synthesis fixed-point no-go theorem, for the two-sided class extremum at the tuned box, and for the repaired eight-leaf shortest proof-chain core; and (4) an independent structural validator for the canonical next-wave opening ledger, with 24 atom-direct campaigns, 24 falsifiable kill tests, all rows OPEN, and 17 corruption controls that all fire.

Nothing in this report proves a new theorem about four-dimensional SU(2) lattice Yang-Mills theory. Every actual-Wilson target (existence and ultraviolet-oscillator completeness, uniqueness, continuum mass gap, and the Clay problem) remains OPEN. All mathematical statements here are finite exact arithmetic, finite graph or Horn-rule logic, or ledger/schema validation; no toy, finite-model, conditional, or adjacent-dimension result is promoted.

## 1. Corpus census and the policy-versus-enumerated row gap

The certifier scans the 24 campaign ledgers of the live wave and the reports that have landed. At its run snapshot:

| Object | Count | Result |
|---|---:|---|
| Campaign ledgers | 24 | all present, exact identifier set |
| Unique ledger items | 192 | 24 lanes times 8 items, each identifier once |
| Ledgers with a Named target and a Kill test | 24 / 24 | header fields nonempty |
| Enumerated watched-row records inside the 24 ledgers | 0 | the "72 watched rows" statement is a policy count only (24 campaigns times 3), not an enumerated table |
| Landed campaign reports / support reports | 421 / 9 | all campaign reports carry an Integrator card (0 missing) |
| Overclaim-detector hits | 0 | no line asserts an actual-Wilson row closure outside negated context |

The gap between the policy count of 72 watched rows and the 0 enumerated row records is reported as an erratum. The next-wave opening ledger resolves it by enumerating one explicit OPEN row per campaign (24 rows), each tagged with a row kind that separates 18 actual-Wilson frontier leaves from 6 structural, kinematic, scope-audit, external-replay, or adjacent-dimension support rows.

## 2. Certified exact constant table

Twenty-four exact checks were recomputed from definitions using rational interval arithmetic: Taylor series with explicit rational remainders for the exponential, an atanh series with remainder for the logarithm, and Bessel series with a geometric tail bound plus the proved ratio bound r_n <= (4/3) 2^-n / (n+1)! for the modified Bessel ratios. All 24 pass.

| Constant | Certified enclosure or exact value |
|---|---|
| c | 1/8192 exact |
| delta = e^c - 1 | 1.2207776338377107650e-4 to 1.22077763383771077e-4, strictly greater than c |
| X(1) = log(L_lo / U_hi) | 0.699862173439610, greater than 0.699862173; X(1)/c = 5733.27092482; ratio to 1794.18 c = 3.1954826 |
| log(3425/3416) | 0.00263119578786518, below 23/5000, 29/6250, and 93/20000 |
| L = (1/2) log(63/32) | 0.338699411795903 |
| Smith floor constants | C_* = 1708/25, s_* = 2/137, product 3416/3425, 1 - product 9/3425 exact |
| (2/137) / Phi_*(c) | 522.44888, with Phi_* = 2.7942523523224949e-5 below 2/137 |
| Zero-coupling H2 margin | (1 + 1/n)^2 - (1 + 2/n) = 1/n^2 for n = 2..20; anchor count at n = 4 is 384 |
| Straight-path floor values | (n'/(n'-1))^3 = 8, 27/8, 64/27 for n' = 2, 3, 4 |
| Plaquette-count inequality | 6 n'^2 (n'+1)^2 <= 24 n'^4 for n' = 2..32, with exact difference 6 n'^2 (3n'+1)(n'-1) |
| Step-invariance coefficients | 17/72 < 3624365/3258288 < 1362750495/305166356, with gaps 0.87624 > 7/8 and 3.35325 > 3 |
| Ladder tail bound | B_min = 536666441/1536288768 = 0.349326540803 > 3/20; vertex 879085/1012683 < 1; derivative 66799/12002256 > 0 |
| Root of 8m^3 - 7m - 2 | unique root in (1.054546675, 1.054546676); 1/(1+m) in (0.486725374352, 0.486725374589) |
| q = 1/(e^{2/2055} - 1) | 1027 < q < 1028, certified from 1 + 1/1028 < e^{2/2055} < 1 + 1/1027 |
| Bessel ratios | r1 = 0.240193723870, r2 = 0.039225104520, r3 = 0.004843096752, with r3 < r2 < r1 < 1 |
| Bessel sums | S1 = 4.4239253179, S2 = 1.5588706503, S3 = 1.1262319002 |
| Class extremum exponents | A1 = 0.2121344671 > delta; A2 = 1.713115041e-5 < 0.141 delta; A3 = 6.526208059e-9 < 6e-5 delta; log(1+A2)/c = 0.140337 |
| Low-sector invariants | Q1 = 1.13602683409 in (1.136, 1.137); e^{-6} Q1 = 0.002815928988 > delta; e^{-12} Q2 = 1.1920395e-6 in (1.19e-6, 1.195e-6) |

The withdrawn ladder root 0.749495667 is not reinstated; the retained finite-model root 0.5675971599415687 stays at its local-model scope.

## 3. Finite exact testbeds

1. **Two-sided class extremum (diagonal testbed).** On 45 deterministic rational systems (five decreasing spectra of lengths 2 to 6, three rational envelope pairs, three powers T = 1, 2, 3), the exact rational ratio sum(d_i k_i)^T / max_i(d_i k_i)^T was evaluated on every diagonal admissible K with entries in {m, midpoint, M} plus 30 fixed-seed samples. All 11,151 evaluations satisfy X_T(K) >= X_T(K_*); the class minimum is attained at K_* = mI + (M - m)P_0 in 45 of 45 systems, with zero improvements over K_*. The verdict is that the two-sided envelope-only route is dead for T >= 2; an actual-Wilson-specific lower bound or a certified finite box is required to attack the tuned-box ceiling. The testbed is diagonal finite-dimensional and says nothing about the actual Wilson multiplication operator.

2. **Synthesis fixed-point no-go, exhaustively checked.** For nonempty-premise AND-rules over finite atom sets, with initial constructible set S0, the certifier verified: for n = 3 atoms, all 232 rule sets of size at most 2 and all 29,410 added-rule pairs whose rules each have at least one premise outside the closure leave the closure unchanged (0 violations); for n = 4 atoms, all 61 rule sets of size at most 1 and all 93,021 added-rule pairs of size at most 2 leave the closure unchanged (0 violations); 300 deterministic five-atom synthesis-only template runs never added the modelled watched-row atom. Sharpness: every one of 490 tested rules whose premises already lie in the closure but whose head lies outside it strictly grew the closure, so the "premise outside the closure" hypothesis is necessary. This is the exact finite obstruction to any synthesis-only route that claims an actual-Wilson row.

3. **Repaired eight-leaf shortest-chain core.** Encoding the 10-rule, 21-atom repaired existence and Clay core: the constructible base closure contains none of the existence or gap targets; the eight-leaf bundle derives the SU(2) Clay target; deleting any single leaf blocks it (8 of 8); the all-groups lift is the ninth leaf and controls only the all-groups target; the OPE-only atom is not load-bearing; the core is acyclic with a 21-node topological order.

## 4. Independent validation of the canonical next-wave opening ledger

The certifier validates the live canonical next-wave opening ledger, owned by the campaign lead and re-run on each invocation as the lead applies errata. At the final run the file's SHA-256 is 923c8a39580e55799fb555ebb2be0ce500d8b0a71e133e3c185c883ee187b77b. Validation result: zero errors.

- 24 campaigns with exact identifiers in order, 24 unique atom tokens, and 24 explicit OPEN rows in order.
- Every campaign has label OPEN and actual-Wilson status OPEN; the row-kind partition is 18 actual-Wilson frontier leaves plus 6 support rows (one each: all-groups lift, proof-chain structural, kinematic exact algebra, external kernel replay, actual-Wilson scope audit, adjacent-dimension transfer).
- All 24 kill tests pass admissibility: length 147 to 884 characters, an explicit falsifier marker, a decisive outcome structure, and a scope guard.
- All 9 canonical repaired-chain atoms are covered (the eight-leaf bundle plus the all-groups lift); 15 further distinct atoms are admitted.
- The five integrated scout targets map to the intended campaigns; six rules R0 to R5 and the no-go statement are present; 18 errata entries are recorded.
- 17 corruption controls are all detected: dropped campaign; duplicate atom; duplicate row; out-of-range row; CLOSED status; PROVED label; missing kill test; unfalsifiable kill test; synthesis-only atom; two-atom token; claim promotion; missing top-five list; missing rule; missing bundle atom; missing no-go block; empty scope; bad row kind.

Six non-fatal advisories are handed to the lead: the finite-graph shortest-chain atom is structurally meta and must keep its non-leaf row kind; the OPE-floor atom is kinematic exact algebra and its row is frontier tracking only; the external kernel replay, scope-audit, and adjacent-dimension atoms must never be cited as four-dimensional SU(2) Wilson proofs; and the recorded ledger hash is not pinned because the lead owns continuing errata updates.

## 5. Reproduction and scope statement

Run the certifier with a pure CPython 3 standard library (copy, glob, hashlib, json, os, random, re, sys, decimal, fractions, itertools, math); it is deterministic, reads only local corpus files, and writes a JSON table and Markdown table beside its transcript. Final transcript: 58 PASS, 0 FAIL, exit 0. Input digests are recorded in the JSON table. The census is a moving snapshot and its structural assertions re-evaluate on every run; the analytic enclosures certify only the finite inequalities stated; no Lean build, network access, or new actual-Wilson theorem is involved. Actual four-dimensional SU(2) Wilson existence, ultraviolet-oscillator completeness, uniqueness, continuum mass gap, and the Clay problem remain OPEN, and zero rows are promoted.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
