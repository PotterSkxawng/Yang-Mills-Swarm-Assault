# Governance and constant audit for the O4c/LOC2, complex-B, Wick-pairing, c2-infinity and B_eff renormalization campaign

## Scope

This note is a reproducibility and ledger-governance audit of a coordinated campaign on the existence-side renormalization chain: actual-Wilson `(O4c)/(LOC2*)`, complex-`B` holomorphy, 23-pairing/463-monomial Wick control, `c2_infinity = B_L`, history independence, and the Balaban Gaussian-determinant `B_eff`. It proves no new mathematical theorem beyond exact rational/interval verification of inherited constants and states no actual 4D SU(2) Wilson closure. Every actual-Wilson target remains open; conditional, finite-model, abstract and combinatorial statements are kept in their own scope.

## 1. Certified exact-rational verification of the inherited constants

All enclosures below were recomputed from definitions in a deterministic pure standard-library script (rational interval arithmetic, exact fractions; `pi` from Machin's formula, logarithms from all-positive `atanh` series with explicit remainder bounds). They independently reproduce the campaign's shared constants:

| Quantity | Certified enclosure / exact value |
|---|---|
| `pi` | `3.14159 < pi < 3.14160`, `pi < 22/7` |
| `c_G = 11/(3 pi^2)` | in `[0.371511006, 0.371511007]` |
| `c_* = 17/(3 pi^4)` | in `[0.058173899, 0.058173900]` |
| `B_L(13)` | in `[0.149213105997, 0.149213105998]`; `149/1000 < B_L(13) < 3/20`; `1/8 < B_L < 9/40` |
| `A_L(13)` | in `[0.952906917895, 0.952906917896]` |
| `B_L/A_L` | equals `17/(11 pi^2)`; in `(149/1000, 0.157)` |
| `gamma_2 = c_*/c_G^2` | `51/121` |
| Pinned single-plaquette `c_2(tau) = 1507/6144 - (167/384) tau + (1/8) tau^2` | `c_2(0)=1507/6144 > 3/20`; `c_2(1/4)=887/6144 < 149/1000`; `c_2(1)=-397/6144`; `c_2(7/2)=521/2048 > 3/20` |
| Quadratic vertex / minimum | `tau_v = 167/96`, `c_2(tau_v) = -9805/73728`, discriminant positive |
| Pinned `2x2` determinant cascade | `||F||_inf = 5/8 < 1`; `(I-F)^{-1} = [[48/23, 8/23], [8/23, 32/23]]`; `ell((I-F)^{-1}) = 400/529` |
| Pinned straddle | `887/6144 < 149/1000 < B_L(13) < 3/20 < 521/2048` |
| Affine compensation family `lambda=1/2, mu=1/50, ell=5/8` | `R_* = 1/25`, `ell R_* = 1/40`, `B_eff(B0=1/10)=1/8`, `B_eff(B0=1/5)=9/40`; compensation rows sum to zero, pure-matching row overshoots by `+1/40` |
| Scheme covariance test tuple `(A,B,C;c0,c1)=(7,11,19;2,-3)` | `B' = 11`, `C' = C + B c0 - A c1 = 62` |
| Bridge gate constants | `C_* = 1708/25`, `q = 3416/3425`, `1-q = 9/3425`, `log(3425/3416) > 0` |
| Separators | `15 ln 2 > 2/137`; `ln 2 > 1/8192` |
| Determinant-tail coefficient sets | right-trivialized `(-6155/12288, 361/2048)` and ordinary-coordinate `(-4015/9216, 625/4608)` are exact and distinct |

The audit also line-locks 31 predecessor facts by exact token plus SHA-256 file hash, and confirms three predecessor absences (unfinished print-lock, bibliographic and prior ledger-officer lanes never filed a report). Four negative controls confirm the checks are not vacuous: removing a token breaks its locator, a missing file fails, a mutated fraction is rejected, and a value outside the certified `pi` interval is rejected.

## 2. Ledger-governance findings and dispositions

The campaign launched with its live ledger re-seeding every item open, an empty verdict card, and a seed list pointing at previous-wave campaign files that had remained launch stubs while three previous-wave reports had landed unadjudicated. The ledger-officer audit recorded four resulting governance findings; the campaign Chief's revision 1 resolved them:

1. **Prior-wave import and adjudication.** The Chief's revision 1 imports the previous final verdict as the accepted base and explicitly adjudicates the three landed reports: the determinant-tail/two-plaquette ladder computation accepted as finite-model evidence, the residual-logic truth-table/compensation/cancellation supplement accepted with the earlier erratum credited first, and the clean-rerun manifest accepted for reproducibility only. Unfinished prior-wave lanes (including a partial consumer contract at 45 pass / 2 fail) are explicitly not accepted.
2. **Priority of the residual erratum.** The corrected single-scalar criterion `B_eff = B_L` iff `(c2^0 - B_L) + L(V_inf) + Q(V_inf,V_inf) = 0` (with `(R1) and (R3)` only sufficient) had already been accepted in the previous wave; revision 1 credits that source first and accepts the new truth table, exact affine compensation witnesses and pinned two-root cancellation locus only as supplement. Actual-Wilson status is unchanged.
3. **Seed-list extension.** The seed list now names the three landed prior-wave reports rather than only the stale campaign stubs.
4. **Weighted-Dini scope clarification.** One new lane reports that weighted-Dini, exact for `N`-independent survival arrays, fails to be universally necessary once contraction coefficients depend on the step-dependent `u_j` profile: at `q = 1`, `c_j = gamma/u_j`, the functional `W_N` converges to `1/gamma` while `P_{N/2} log N` diverges. The Chief entered a provisional scope separation (fixed-sequence versus triangular profiles, no contradiction with the prior sufficient/necessary statement) pending red-team and reproducibility verification of the filed report.

## 3. Live lane-board snapshot and open coordination flags

At the recorded snapshot all 20 campaign lanes had filed claims, and 9 of 20 reports had landed, each with an integrator card and an explicit opening-exploited line (owner-claimed check totals included 68/0, 39/0, 64/0, 75/0, 59/0 and 24/0; these are log counts, not independent reruns by the auditor). Primary-claim clusters were: pairing/Wick item 5 lanes; residual/history item 6 lanes; determinant item 5 lanes; bridge item 3 lanes; complex-`B` item 2 lanes; total-contraction item 4 lanes; O4c/LOC2 item 4 lanes; the testbed-separator item had no primary non-governance claimant (only a scope audit).

Open coordination flags recorded for the Chief:

- **Duplicate source rendering on complex-`B` holomorphy.** Two lanes claimed the same print-lock item and both rendered the same journal pages 8-11 of the Balaban RG2 paper (one also holding pages 5-7 and two PDFs). The audit recommends consolidation so the certification lane verifies the proof lane's page-locked transcription instead of duplicating proof work.
- **Declared overlaps needing cross-citation, not duplicate work:** the two bridge lanes on the consumer interface; the formalization lane and the rerun-manifest lane on finite/combinatorial residual cores; the adversarial referee lane and the rerun lane on the same three finite cores; and a scout lane repeating the previously flagged role drift into primary computation on the determinant and residual items.
- **Predecessor artefact dependency.** The print-lock lane relies on a published PDF retrieved in the previous wave by a lane that filed no report and was excluded from the prior clean-rerun manifest; it must deliver a reproducible page-locked verdict rather than retrieval-only artefacts.

## 4. Reproducibility and limitations

The audit script uses only the Python 3 standard library, performs no network access, writes only its own JSON/log outputs and reads every sibling/campaign file read-only. Exact arithmetic and predecessor line-locks are deterministic while those files are unchanged; the live snapshot counts and file hashes are time-sensitive by design. This note certifies no proof-lane theorem, reruns no sibling check suite, and promotes no actual 4D SU(2) Wilson target.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
