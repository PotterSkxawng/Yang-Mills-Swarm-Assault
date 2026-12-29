# Clean-room exact reproducibility core - addendum II: audit of the exact sixth-order coefficient `c6(T_1,T_0) = -1/512`

## Summary

This addendum extends the clean-room exact checker (see the companion baseline note and addendum I) to audit the exact sixth-order leakage coefficient reported for the weak-disjoint singleton pair `T_1/T_0` on the canonical even-site block map at `n' = 4`: `c6(T_1,T_0) = -1/512 != 0`, giving `<W_{T_1}(beta), W_{T_0}(beta)>_beta = -beta_W^6/512 + O(beta_W^8)`.

The checker re-certifies, in exact rational arithmetic with no floating point, no randomness and no network:

1. the exact formula identity connecting the normalized coefficient `c6` to the conditional-expectation pieces `A_2`, `A_{4w}` and `F_1^2`;
2. the exact rational sum `167/6144 - 77/3072 - 157/6144 + (1/2)(11/256) = -1/512 != 0`;
3. the far-vacuum cancellation `+1 - 1 - 1 + 1 = 0` and the vanishing of the partition-function `Z^{-1}` corrections when the lower individual and cross coefficients vanish (`a2 = c2 = 0`, `a4 = c4 = 0`);
4. the weak-disjoint leading geometry of `T_1/T_0` (unique leading active plaquettes at bases `(0,1)` and `(1,1)` in the 0-1 plane, distinct two-path channels `{top,left}` vs `{top,right}`);
5. an independent exact computation of `E[A_{2,T_1} A_{2,T_0}] = 1/256` and `E[A_{2,T_1}] = E[A_{2,T_0}] = 0` from the 120-element binary-icosahedral design moments by a self-contained open-word engine.

Refreshed logs: core `TOTAL PASS=79 FAIL=0`, dependency pins `TOTAL PASS=188 FAIL=0`, corruption controls `TOTAL CONTROLS PASS=23 FAIL=0` (20 single-fault core mutants, one pin-hash flip and two clean controls).

## 1. Formula identity

Write `N_6` for the sixth-order numerator entering the connected expectation, `M_6^local` for the local `h`-insertion part of `E_0[e^{beta F_1} f_x f_y]`, and `A_{x,2}`, `A_{x,4}` for the normalized conditional-expectation coefficients (`A_{x,4} = A_{x,4w} - d_2 A_{x,2}` with `d_2 = Q_0(F_1^2)/2`). With `A_3 = 0` exactly for both anchors,

```
N_6 = E[A_{x,2} A_{y,4}] + E[A_{x,4} A_{y,2}] + (1/2) E[F_1^2 A_{x,2} A_{y,2}],
E[d_2 A_{x,2} A_{y,2}] = (1/2) E[F_1^2 A_{x,2} A_{y,2}]   (A_{x,2} A_{y,2} is coarse-measurable),
N_6 = E[A_{x,2} A_{y,4w}] + E[A_{x,4w} A_{y,2}] - (1/2) E[F_1^2 A_{x,2} A_{y,2}],
c6  = M_6^local - E[A_{x,2} A_{y,4w}] - E[A_{x,4w} A_{y,2}] + (1/2) E[F_1^2 A_{x,2} A_{y,2}].
```

The checker verifies the linear identity at several exact rational points, verifies the coarse-projection identity `E[(Q_0 f) g] = E[f (Q_0 g)]` and `E[d_2 c] = (1/2) E[F_1^2 c]` for coarse `c` on an explicit non-uniform rational finite probability space, and verifies that dropping the `-d_2 A_2` piece (i.e. using `E[A_{2} A_{4w}] + E[A_{4w} A_{2}]` without subtracting `(1/2) E[F_1^2 A_{2} A_{2}]`) breaks the identity - this is one of the injected corruption controls.

## 2. Exact input values and sum

Pinned exact inputs (SHA-256 and line-locked from the companion certificate logs):

| Quantity | Exact value |
|---|---|
| `A2` term counts `T_1`, `T_0` | `1`, `1` (coarse cumulant representation; `E[A2]=0`) |
| `A3` term counts `T_1`, `T_0` | `0`, `0` |
| `A4w` term counts `T_1`, `T_0` | `89`, `87` |
| `M_6^local` | `83/3072 + 1/2048 - 1/6144 - 1/6144 = 167/6144` |
| `E[A_{2x} A_{4w,y}]` | `77/3072` |
| `E[A_{4w,x} A_{2y}]` | `157/6144` |
| `E[F_1^2 A_{2x} A_{2y}]` | `11/256` |
| `N_6` | `77/3072 + 157/6144 - (1/2)(11/256) = 179/6144` |
| `c6` | `167/6144 - 77/3072 - 157/6144 + (1/2)(11/256) = -12/6144 = -1/512` |

Independent clean-room contribution: the self-contained open-word engine computes, for the `T_1/T_0` anchors at `n'=4`, first-order leakage functions with `16` terms each (coefficients `±1/4`), builds `A_2` in coarse fibre coordinates and back, and evaluates exactly `E[A_{2,T_1} A_{2,T_0}] = 1/256`, `E[A_{2,T_1}] = E[A_{2,T_0}] = 0`. The `A_{4w}`, `M_6^local` and `F_1^2` expectation values are pinned inputs from the companion certificate (not recomputed here); their exact formula combination and rational sum are re-derived and audited.

## 3. Far-vacuum and partition-function corrections

- The leading far-vacuum pieces `z_2 E[A_2 A_2]` appear with signs `(+1, -1, -1, +1)` in the four terms of the `c6` formula and cancel identically (`0`).
- With `N(beta) = n2 beta^2 + n4 beta^4 + n6 beta^6 + ...` and `Z(beta) = 1 + z2 beta^2 + z4 beta^4 + z6 beta^6 + ...`, series division gives `c2 = n2`, `c4 = n4 - z2 n2`, `c6 = n6 - z2 c4 - z4 c2`. If `c2 = c4 = 0` (equivalently `n2 = n4 = 0`), then `c6 = n6` for arbitrary `z2, z4, z6`; the checker verifies this with exact rational samples and a negative control showing that nonzero lower coefficients would shift `c6`.

## 4. Geometry of the pair and an audit observation

- Leading active plaquettes at `n'=4`: `T_1 = (-3,2,-3,-3)` has unique leading active plaquette `plaquette4((0,1,0,0),0,1)` with two-path channel `{top,left}`; `T_0 = (1,2,-3,-3)` has unique leading active plaquette `plaquette4((1,1,0,0),0,1)` with channel `{top,right}`. The leading active sets are disjoint, so the pair is weak-disjoint.
- **Audit observation:** direct enumeration of the first-order geometric support condition `(U),(A),(P)` (at least one assigned link inside, both unassigned links outside, no channel path with both halves inside) gives `36` active plaquettes for `T_1` and `36` for `T_0` with **empty intersection** at `n'=4`. The parenthetical claim in the companion certificate that adjacent cubes have overlapping geometric active sets is therefore not confirmed at first order; the seven "strong-disjoint" pairs are established only by cube separation `>= 2`, which is a sufficient but not necessary condition. This observation does not change the scope of the `c6` result: a strong-form geometric-channel refutation still needs an all-order geometric support assignment `W_x^beta in sum_{S in A_geom(x)} K_S`, which is not proved for `T_1/T_0` or any pair; PCF-A^strong remains open. It does not affect the weak-disjoint inference from disjoint leading active plaquettes.

## 5. Pins and corruption controls

Dependency pins now include the companion certificate logs, report sections and source scripts (SHA-256 + byte size + line locks for `M6_local`, `77/3072`, `157/6144`, `11/256`, `167/6144`, `-1/512`, `A2=1/3=0/A4w=89/87`, `E[A2]=0`, `E[A2A2]=1/256`, far-vacuum and `Z^{-1}` statements). Twenty single-fault mutants of the core are detected by the expected failing check, including mutating an `M6` piece, flipping the sign of the final `c6`, dropping the `d_2` identity, corrupting the `T_1/T_0` plaquette assignment, and corrupting `E[A_2 A_2]`; one flipped pinned SHA-256 is also detected. Reproduction commands: `python3 -u cleanroom_core.py` -> `TOTAL PASS=79 FAIL=0`; `python3 -u pin_check.py` -> `TOTAL PASS=188 FAIL=0`; `python3 -u corruption_controls.py` -> `TOTAL CONTROLS PASS=23 FAIL=0`.

## Scope

The note audits the exact rational formula, arithmetic, geometry and corrections of the `c6` certificate using pinned inputs plus independent exact `E[A_2 A_2]` evaluation. It does not independently recompute the 89/87-term `A_{4w}` functions or `M_6^local`, does not claim any all-order coherence bound (PCF-B remains open), does not close PCF-A^strong, and makes no claim beyond the finite `n'=4` canonical-map setting.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
