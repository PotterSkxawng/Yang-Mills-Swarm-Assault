# Certified constant and interval table, class-envelope kill phase, and next-wave opening-ledger validation

## Summary

We give an exact rational certificate table for the load-bearing constants of the wave synthesis, a certified coupling phase diagram for the two-sided envelope route to the tuned-box ceiling, and a deterministic validation of the 24-campaign next-wave opening ledger together with a finite fixed-point testbed and seeded corruption controls. No unconditional 4D SU(2) Wilson target is closed; every actual-Wilson row remains OPEN.

## Certified exact constant and interval table

All enclosures are exact rational intervals (no floating point enters any assertion):

- `c = 1/8192 = 1.220703125e-4`; `delta = e^c - 1` in `(1.22077763383771e-4, 1.22077763383772e-4)`; `a_* = log(1/delta)` in `(9.010852311, 9.010852312)`.
- `I_1(1)` in `(0.565159103992, 0.565159103993)`; `r_1 = I_2(1)/I_1(1)` in `(0.24019, 0.24020)`; `r_3 < r_2 < r_1 < 1`.
- At the one-site box and inverse coupling `beta = 1`: full-space exponents `A_1 = 2.121344670813e-1`, `A_2 = 1.713115040596e-5` (`0.14033 delta`), `A_3 = 6.526208058570e-9` (`5.34594e-5 delta`); invariant low-sector exponents `e^-6 Q_1 > 0.002815928988 > delta` and `e^-12 Q_2` lower `1.192039484e-6`.
- `C_* s_* = (1708/25)(2/137) = 3416/3425`, `1 - C_* s_* = 9/3425`; `93/20000 > 29/6250 > 23/5000 > log(3425/3416)`; `L = (1/2) log(63/32)` in `(0.338699411795902, 0.338699411795904)`.
- Zero-coupling margin `1+2/n` takes values `(2, 5/3, 3/2, 4/3, 5/4)`; the incorrect `(1+1/n)^2` overcounts by exactly `1/n^2`; anchor count `n^3(n+2)`; tuned-box constant `2.7942523523224949e-5 < 2/137`.

## Certified class-envelope kill phase

For the two-sided operator class `mI <= K <= MI` on the one-site box, the class infimum of the trace exponent satisfies

`log(1 + e^{-6 beta T} Q_T) <= inf_{mI<=K<=MI} X_T(beta) <= log(1 + A_T(beta))`,

with `A_T(beta) = e^{-6 beta T}(S_T(beta)^3 - 1)`, `S_T = sum_n (2n+1)^2 r_n(beta)^T`, `Q_T = 3 r_1^T + 6 r_1^{2T} + 5 r_1^{3T}`. Exact rational point bounds, adaptive bisection and an analytic tail bound (`S_T <= 292 x^3` for `x = beta/2 >= 1`) give:

| T | certified class infimum > c (LIVE) | certified class infimum < c (KILLED) | certified killed intervals | all-coupling tail |
|---|---|---|---|---|
| 1 | beta = 1/100, 1/10, 1/4, 1/2, 1 | beta = 3, 4, 8 | [3, 8] | beta >= 8 |
| 2 | beta = 1/10, 1/6, 1/4 | beta = 1, 3/2, 2, 4 | [1, 4] | beta >= 4 |
| 3 | none found | beta = 1/100, 1/10, 1/6, 1/4, 1/2, 1, 3/2, 2 | [1/10, 2] | beta >= 2 |

At `beta = 2` and `T = 1` the certified bracket is undecided, as are `(T=2, beta = 1/100, 1/2, 3/4)`. The table is a statement about the relaxed two-sided class, not about actual Wilson `X_T`; the actual moving-box and principal-box targets remain OPEN.

## Next-wave opening-ledger validation and finite testbed

The canonical 24-campaign next-wave opening ledger (snapshot sha256 `c9c2759e3d24017889f2b866cad068a86d0c90da1c89c7b6c2a9ed75cb8f9710`) was validated deterministically: 24 ordered campaigns and 24 ordered rows, 24 distinct single-token atoms, every campaign names one atom, one substantive kill test (147 to 656 characters, each with a falsifiable witness or failure clause), one consumer, and one first action; all labels and actual-Wilson status flags are OPEN; zero synthesis-only campaigns; every row carries a legal row kind: 18 actual-Wilson leaf rows, 1 actual-Wilson scope-audit row and 5 scoped support rows. Eighteen seeded ledger corruptions and six constant corruptions are all rejected by the checker.

A finite Horn-closure testbed over the repaired 11-rule proof graph verifies that the 8-leaf core is minimal with 8 singleton cuts, that the all-group lift is needed only for the all-group target, that 300 deterministic absorption systems satisfy the synthesis fixed-point no-go, and that a direct atom-premise rule restores the top target while a synthesis-only rule cannot substitute for any leaf.

Residual wording fixes were reported to the campaign lead: narrow the no-go corollary's "actual-Wilson G53-01..G53-24 rows" to the 19 actual-Wilson rows plus 5 scoped support rows; replace "attains the class infimum log(1 + A_T)" by "attains the class infimum, which is <= log(1 + A_T) < c" (strictly below because non-gauge-invariant states are excluded); and quote the tighter value `A_3 = 6.526208059e-9` instead of the old upper endpoint `6.526223088e-9`.

## Scope

Exact rational finite-dimensional operator algebra, deterministic corpus and schema validation, finite Horn testbed and corruption controls only. No actual 4D SU(2) Wilson existence, uniqueness, mass gap, `E`, `BP_loc`, `(H2)`, `(H1)`, or Clay statement is claimed; every actual-Wilson row remains OPEN.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
