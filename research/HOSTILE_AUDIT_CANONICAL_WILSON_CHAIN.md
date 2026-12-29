# Hostile Audit of the Canonical Shortest Proof Chain and Constant Certificates

## Summary

An independent adversarial audit re-derived the canonical acyclic 41-node, 16-rule proof DAG for the shortest conditional route to a 4D SU(2) Wilson theorem, together with its minimal open-leaf bundles, minimal blocking cut sets, exact constant/interval cards, and the `beta = 1` Bessel kill-test table. The independent verifier passes **82 checks with 0 failures** in pure standard-library Python and is deterministic across repeated runs. All actual 4D SU(2) Wilson targets remain **OPEN**; no existence, mass-gap, or Clay theorem is proved or claimed.

## Independent verification results

Fresh re-encoding (not importing the seed code) reproduces every baseline frontier:

| Target | Bundles | Bundle sizes | Minimal cuts | Shortest open leaves |
|---|---:|---|---:|---:|
| `OS_BASE` | 1 | 5 | 5 | 5 |
| `GAP_H2` | 1 | 4 | 4 | 4 |
| `GAP_SEED` | 6 | 6, 6, 6, 6, 8, 10 | 20 | 6 |
| `BRIDGE_H2` | 1 | 11 | 11 | 11 |
| `WIGHTMAN_SCALAR` | 7 | 7, 7, 7, 7, 7, 9, 11 | 21 | 7 |
| `WIGHTMAN_ALL` | 7 | 11, 11, 11, 11, 11, 13, 15 | 25 | 11 |
| `E_PLUS` | 6 | 1, 1, 1, 1, 3, 5 | 15 | 6 (cut size) |

Every bundle is sufficient and deletion-minimal; every cut blocks and is inclusion-minimal; dualization `MHS(MHS(B)) = B` certifies cut completeness; targets with at most 19 ancestor leaves also match exhaustive all-subsets truth-table enumeration. Twelve deterministic corruption controls (dropped rules, cycle creation, leaf renames, tampered counts/sizes/constants) are all rejected.

## Findings and corrections

1. **Census of node roles.** The 41 unique names decompose as 28 pure open leaves + 1 hybrid node (`E_HYP`, usable both as an open leaf and as a rule conclusion) + 2 base nodes + 10 other derived nodes, giving 29 leaf tokens. Shortest bundle sizes 6 (OS+gap), 11 (full Wightman+gap), and 4 (OS-independent gap) are unchanged. If the hybrid is treated as purely derived, the count of minimal bundles for scalar and full Wightman targets drops from 7 to 6, while shortest sizes 7 and 11 and cut counts 21 and 25 are unchanged.
2. **`Phi_*` value versus rational upper bound.** The true value is `Phi_*(13/5000) = 0.013389842534680…`. The fraction `4510755686051960411795948830 / 315434892055266535668205698961 = 0.014300116441340…` is an exact rational **upper bound** (from `e^u - 1 <= u/(1-u)` and `ln(1+z) <= z`), not the value. Correct statement: `Phi_*(13/5000) = 0.013389842534680… <= 0.014300116441340… < 2/137`; margins to `2/137` are `1.2087e-3` (value) and `2.9842e-4` (bound). The root bracket `Phi_*(0.00271157) < 2/137 < Phi_*(0.00271158)` is confirmed.
3. **Seed checker defects.** Four genuine checker-hygiene defects were located and corrected in audit: (i) a tautological "every derived node has a producing rule" assertion; (ii) a dead disjunct that makes one no-dead-leaf reachability check vacuous; (iii) a missing predicate for nodes that are simultaneously open leaves and rule outputs; (iv) an uppercase-string scope scan (`"O4C"`) that misses a canonical node `O4c` and is never applied to the canonical graph, contradicting a prose claim that no such node lies in an actual-Wilson ancestry. Only 20 of the 115 seed checks actually target the canonical graph; 40 concern superseded graph presentations and 51 are constant replays.
4. **Quantifier qualification.** The gap rule consumes the six-route `E_PLUS` disjunction while attaching a quantitative rate proved for the one-sided finite-box seed `E_SEED`. The five alternative routes must either deliver the identical finite-box quantifiers (all large boxes, admissible side, dyadic sides) or the rule should consume `E_SEED` directly. The shortest six-leaf route already uses `E_SEED`, so headline sizes are unaffected.
5. **Consumer-contract checker.** Replay gives 114 checks and 0 failures. No vacuous graph check was found. Its rational `Phi` certificate inherits the value-versus-bound wording defect noted above.
6. **Wildcard checker and snapshot drift.** The filed snapshot is 70 checks / 0 failures; the live rerun gives 68 / 2 because the live global ledger marks rows `**OPEN**` while two checks test a literal older cell format. This is snapshot-format drift, not a mathematical failure. Static defects independent of drift: one check's label overclaims cut verification while testing only list length and distinctness; two comparisons convert binary floats to rationals instead of exact decimals; one public-safety check tests only the substring "no".
7. **Reproducibility and reporting hygiene.** The seed proof-chain log is reproduced byte-for-byte (SHA-256 `de1ea879…`); the independent verifier passes 82/0 with a stable content hash (`6df0e70d…`). A live report-file audit found duplicate entries and timestamp inversions, recorded as reporting-hygiene drift with no mathematical content.

## Constant and interval re-derivations

All key constants re-certify in exact rational or outward-rounded interval arithmetic: `C_* = 1708/25`, `q_* = 3416/3425`, `1 - q_* = 9/3425`, `3/274 + 1/274 = 2/137`; `delta_10^max > 1/8192 > delta_11^max`; `C_new = 426149/6250`, `q_new = 426149/428125`, `1 - q_new = 1976/428125 > 23/5000`; `C_exp` in `(68.0041, 68.00419)`, `-ln(q_exp) >= 0.007264424 > 363/50000`; `R1(1/7) = 15/49`, `R2(1/7) = 15/64`, `45/686 > 201/10000`, `180/637 > 15/64`; `15 ln 2 > 2/137`, `45 ln 2 > 30 > 2/137`, `15*(128/137) - 14 = 2/137`. The `beta = 1` Bessel table reproduces `S_1 ≈ 4.423925318`, `S_2 ≈ 1.558870650`, `S_3 ≈ 1.126231900`, `delta ≈ 1.2207776338e-4`, `A_1 ≈ 0.212134467 > delta`, `A_2 ≈ 1.713115041e-5 < 0.141 delta`, `A_3 ≈ 6.526208e-9 < 6e-5 delta`, `e^{-6} Q_1 ≈ 2.815928988e-3 > delta`, and `e^{-12} Q_2 ≈ 1.192039484e-6`.

## Scope

All results are finite graph algebra, exact rational/interval arithmetic, finite testbed checks, or read-only source auditing. Every actual 4D SU(2) Wilson input remains `OPEN`. Model-class, finite-dimensional, conditional, and adjacent-dimension results are not promoted to actual-Wilson theorems.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
