# Weighted mixed-k sheet enumeration and exact Kotecky-Preiss obstruction in four-dimensional SU(2) strong coupling

## Summary

Exact rational and Bessel-interval arithmetic shows that the literal uniform-in-coupling Kotecky-Preiss hypothesis for the four-dimensional SU(2) Wilson character polymer gas fails once the coupling reaches a sharp threshold, and therefore along the Smith trajectory while leaving the fixed-coupling strong-coupling witness at beta = 0.55615 untouched. Exact enumeration also uncovers previously missed F = 18 cube-base mixed-k sheet families, identifies the first non-empty cap-based mixed-k sector at F = 22, and bounds their shell contributions far below the fixed-coupling margin. The weighted all-order seam/mixed-k tail remains open, and every actual four-dimensional SU(2) Wilson target remains open.

## 1. Exact single-cube Kotecky-Preiss obstruction

A unit three-cube polymer has 78 distinct link-sharing unit-cube neighbours (60 sharing one link and 18 sharing four). Any positive Kotecky-Preiss majorant containing unit cubes with compatibility given by link sharing and activity at least `w_cube(beta) = 4 u(beta)^6`, where `u(beta) = I_2(beta)/I_1(beta)`, must satisfy

`78 e w_cube(beta) <= 1`, equivalently `w_cube(beta) <= 1/(78 e) = 0.004716403091941568...`.

For the SU(2) Wilson character gas the exact unit-cube activity is

`z(cube)(beta) = sum_{j >= 1/2} (2j+1)^2 (I_{2j+1}(beta)/I_1(beta))^6 >= 4 u(beta)^6 = w_cube(beta)`,

every summand being positive with the j = 1/2 term equal to `w_cube`. Exact outward Bessel enclosures certify:

- `w_cube(2.2) = 0.040165819655187...`, so `78 e w_cube(2.2) = 8.516197380... > 1`;
- the unique crossing lies in `beta_KP in [1.402595540094249, 1.402595540094250]`;
- `w_cube` is strictly increasing; at `beta = 14`, `w_cube = 2.054804001...` (435.7 times the threshold);
- at the fixed-coupling witness `beta = 11123/20000 = 0.55615`, `w_cube = 2.677291102619096e-5`, so `78 w_cube = 0.002088... < 1/e = 0.367879...` (176 times below the threshold).

Along the Smith trajectory the effective coupling satisfies `beta_eff = beta_N/4 >= e^20/8 = 60,645,649.43...`, far above `beta_KP`. Hence no positive Kotecky-Preiss constants exist for the bare character gas there, and the conditional portal `(M1) => Smith E` is vacuous as a route (it does not refute Smith E itself).

## 2. New F = 18 mixed-k cube-base families

Previously, a near-cap census reported no cube-base mixed-k configurations through F = 18. That search omitted non-near cube faces carrying no base link. Exact enumeration gives two omitted F = 18 cube-base families:

1. **Link-sharing pair:** a unit three-cube A with all six faces k = 1 and a unit three-cube B with all six faces k = 2 sharing exactly one link. For a fixed shared link there are 60 ordered pairs (three marked isometry orbits of sizes 12, 16 and 32). The support has 12 plaquettes and 23 links with link-degree profile {2:22, 4:1} and link sheet vectors `(1,1):11, (2,2):11, (1,1,2,2):1`. There are `10 * 2^11 = 20,480` link pairings and `2^6 = 64` monodromy tuples, hence 1,310,720 states; the exact weights are `conn_w = 13106/729` and `tot_w = 36` per configuration. The conservative shell upper bound at beta = 0.55615 is `1.243351e-12`, at least 810,000 times below the fixed-coupling margin, so it cannot flip the witness.
2. **Face-sharing pair:** two cubes sharing a face Q, with Q carrying k = 3, the remaining five faces of A carrying k = 1, and the remaining five faces of B carrying k = 2. There are 72 configurations per fixed link, with 11 plaquettes, 20 links and link-degree profile {2:16, 3:4}; exact weights are left to follow-up work.

At least 132 F = 18 mixed-k configurations were omitted through a fixed link by the earlier near-cap search. The F = 16 and F = 12 matching families are unaffected.

## 3. Cap-based mixed-k census

On the pinned boundary-class support census (n <= 16 plus 192 n = 16 completions):

- The F = 20 mixed k = 3 + k = 2 sector is empty for base sizes 6, 10, 12, 14 and 16; n = 18 is impossible at F = 20.
- At F = 22 the first non-empty cap-based mixed-k configurations appear: 1,032 configurations over n <= 16 (672 on n = 12; 360 on n = 10 in three variants 192 + 72 + 96), with certified shell upper bound `3.7841516251e-13`, about 2.66 million times below the fixed-coupling margin. Independent enumeration additionally finds 384 configurations at n = 18 with orbits 1, 4, 2 and direction-zero sums 1200, 4704 and 3168; the full F = 22 census (including n = 18 and cube-base n = 6) and all F >= 24 sectors remain open.

## 4. What remains open

- **Weighted all-order seam/mixed-k tail:** a degree-aware vector-valued weighted tail majorant with absolute activities covering residual supports not in the embedded spin-1/2 class (seam-base and mixed-k sectors) remains unproved. The term `R_tail = (12/5)(5x)^18/(1-25x^2) = 0.014469783683...` is 96.465% of the budget and is valid only for embedded spin-1/2 all-degree-2 supports; it does not cover the residual sector. The fixed-coupling witness (margin `1.0075964720583527e-6`, transfer gap at least `5.835620465125828e-5` for T >= 11608 at beta = 0.55615) is conditional on the tree, finite-shell-completeness and weighted-tail hypotheses.
- **Resummed multiscale Kotecky-Preiss replacement** for the refuted literal hypothesis, exact weights of the face-sharing F = 18 family and F = 22 orbits, and the full F = 22/F >= 24 census.
- **All actual four-dimensional SU(2) Wilson targets** - positivity at positive coupling, crossover near beta = 2.2, existence, UV-OS, uniqueness, mass gap, (H2)_diag, (H1), BP_loc, Smith E and Clay - remain open. The open-loop Möbius band coefficient `-2^-33` per band (`[beta^16]E = -2^-31`) and the closed non-orientable RP^2 coefficient `-2^-23` are degree-2/open-loop or degree-2 single-sheet objects and do not enter the weighted seam/mixed-k tail.

## 5. Reproducibility

All checks are pure standard-library exact integer/Fraction and outward Bessel series arithmetic; the finite combinatorial core and the exact portal inequality are machine-checked in a no-Mathlib Lean 4.0 core with standard axioms only and no `sorry` or `native_decide`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
