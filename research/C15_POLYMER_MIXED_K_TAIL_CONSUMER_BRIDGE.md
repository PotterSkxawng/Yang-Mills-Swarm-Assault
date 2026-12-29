# Strong-Coupling Mixed-Sheet Tail and Consumer Bridge for 4D SU(2) Wilson Theory

## Scope and result

This card maps the strong-coupling sheet/polymer results relevant to the weighted all-order seam/mixed-sheet tail and the uniform-in-volume Kotecky-Preiss input into the Smith-Wall consumer graph. The actual four-dimensional SU(2) Wilson existence, ultraviolet Osterwalder-Schrader, uniqueness, continuum mass-gap and Clay targets remain open. No theorem or counterexample below promotes an actual-Wilson target.

## Consumer graph

The accepted consumer graph is a 90-node, 16-AND-edge, 50-relation acyclic graph. The bridge layer adds eight nodes, two conditional discharge edges and eight metadata relations, giving 98 nodes, 18 edges and 58 relations. The only added derivation edges are:

1. the weighted-tail contract -> `H_C09_tail_multisheet`;
2. the resummed-multiscale uniform-KP contract -> `OPEN_M1_uniform_KP`.

No added edge enters Smith `E`, tuned-box principal trace, Wall-I or Wall-II gaps, `(H2)_diag`, `(H1)`, actual `BP_loc`, continuum existence/UV-OS, or Clay. All original cut sets are unchanged.

## Conditional consumer paths

- **Weighted tail -> fixed-coupling gap only.** A valid weighted all-order seam/mixed-sheet tail majorant with absolute activities, together with the sheet-to-support and finite-completeness hypotheses, reaches only the fixed-coupling (M-degree) lattice gap at `beta_W = 11123/20000 = 0.55615`: total `0.014998992403527942 < 3/200`, margin `1.0075964720583527e-6 > 0`, `T0 = 11608`, and lattice gap at least `5.835620465125828e-5`. The tail term `R_tail = (12/5)(5x)^18/(1-25x^2)` is `0.014469783683`, about 96.465% of the budget, and is not a proved majorant for the residual seam/mixed-sheet sector; any single omitted positive absolute shell above `1.007596472058e-6` flips the sign. This path supplies no tuned coupling, Smith `E`, or continuum mass gap.
- **Resummed multiscale uniform KP -> Smith E portal -> Wall-I gap only.** If the Wilson character polymer gas at `beta_N(h)/4` satisfies Kotecky-Preiss with `lambda_N > alpha_N > 0`, `r_N = lambda_N - alpha_N`, and `224 alpha_N n_N^4 exp(-r_N n_N) <= 2/137` eventually, then Smith `E` follows. Exact portal arithmetic: `D_* = 2/137`, `C_* = 1708/25`, `q_max = 3416/3425`, `(alpha_*, r_*) = (17/50, 9/200)`; `U(782) = 0.014850159882 > 2/137 = 0.014598540146 > U(783) = 0.014269472333`, so `n_crit = 783`. The literal fixed-radius character-gas KP reading is refuted at large coupling: the single-cube necessary condition `78 e w_cube <= 1` with `w_cube = 4 u^6` gives `w_cube <= 1/(78e) = 0.004716403092`, while exact Bessel enclosures give `w_cube(2.2) >= 0.040165819655` and `w_cube(14) >= 2.054804000623`; the threshold is `beta_KP ~ 1.402595540094`, far below Smith's `beta_eff >= e^20/8 = 6.064565e7`. The fixed-coupling witness at `beta_W = 0.55615` is unaffected (`w_cube = 2.677e-5`). Only a resummed multiscale KP replacement remains open, together with the transfer from fixed coupling to tuned coupling, Smith's existence stack, and OS/Wightman reconstruction. The conditional Smith dyadic floor is `ell0^{-1} log(3425/3416)`, with `log(3425/3416) >= 0.002631195787865`.

## Targets with no bridge edge

- **`(H2)_diag`, actual `(H1)`, `BP_loc`:** open; exact finite-volume rate `m(n) = varpi/(e^2 (2+1/n)^4 ell)`, baseline `16 varpi/(625 e^2 ell)` at `n=2`, improved `varpi/(16 e^2 ell)` only if `n_k -> infinity`, ratio `625/256`. At `k=12, beta=14`, `w_cube(14) >= 2.054804000623` exceeds `r_min <= 0.024190252494` by at least `84.943471x`; at crossover `2.2` the ratio is at least `1.660413`. The local/profile ceilings (`beta_tree <= 2.144940249229 < 2.2`, `Hcorr in [0.5567, 0.5568]`, `F4* in [0.600170, 0.600180]`, zero-tail `< 0.9`) are method ceilings, not actual crossover bounds.
- **UV-OS, existence and Clay:** open; the full Balaban/O4c/L10/(I1)/(I2) stack, OS/Wightman reconstruction and a gap route are required. The bridge layer adds no edge to them.

## Scope and reproducibility

Open-loop Möbius `-2^-33` per band (`-2^-31 beta^16`) and closed nonorientable `RP^2` `-2^-23` (signed weight `-2` vs unsigned `+2`) are signed/open-support obstructions; neither is a weighted seam/mixed-sheet tail violation. The weighted majorant uses absolute activities. Deterministic pure-stdlib checks with exact rational, outward Bessel/exp/log arithmetic verify the graph counts, acyclicity, closures, no-edge certificate, constants and seven corruption controls (`71` checks pass, `0` fail). All actual-Wilson targets remain open.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
