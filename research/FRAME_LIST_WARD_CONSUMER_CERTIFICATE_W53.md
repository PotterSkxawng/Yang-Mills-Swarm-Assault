# Independent exact consumer certificate for the frame-list Ward hypothesis

## Summary

We give an independent machine-checked exact certificate for the frame-list Ward identity hypothesis appearing in Smith's Euclidean covariance theorem. The certificate combines source-locked extracts from the primary TeX, exact finite hypergraph enumeration of the accepted existence and Clay consumer structure, exact rational arithmetic for the Wall-I and Wall-II mass-gap constants, an independent character-average computation of the `B_4`-equivariant contact space, and an exact finite-lattice `Z_2` Ward summation-by-parts testbed, with 26 deterministic corruption controls.

The conclusions are finite logical, algebraic and testbed facts. The frame-list Ward hypothesis is one of eight open leaves in the unique minimal all-field existence/Clay bundle; it lies only on the frame-to-Wightman existence branch and has no path to Smith's scalar clustering input `E`, to the numerical mass-gap target, or to the diagonal `(H2)`/`(H1)`/`BP_loc` route. Every actual four-dimensional `SU(2)` Wilson input remains open.

## 1. Source statement and decomposition

In Smith's primary source, the frame-list Ward identity is an extra hypothesis in Theorem `thm:euclidean(iii)`, not a consequence of the scalar-sector Ward theorem. Its decomposition is:

- **Two-frame source condition `(SD)`**: assumed on lists with exactly two frame insertions and scalar spectators.
- **Frame-list Ward identity `(W_{K,Q})`**: Definition `s08:def-ward`, with `D_n = E_n \ Delta_n` and the contact `K` of item `(F3)` in the frame slot, assumed on lists consisting of one frame insertion and copies of the scalar curvature density `S`.
- **Annular condition `(AN)`**: Definition `s08:def-AN`, assumed on the same one-frame-plus-scalars lists.

Translation invariance plus `(W_{K,Q})` plus `(AN)` yields the twisted identity `S_n((L_X - K^{(n)}(X))f) = 0` (`s08:annulus`); a canonical contact `K^{(n)} = dD^{(n)}` then yields `SO(4)` covariance (`s08:spin-form`). Remark `s08:rem:singleT` states that for the one-frame lists both the frame-list Ward identity and `(AN)` are assumptions; under `(SD)`, `(AN)` would follow if the reconstruction from words with at most one frame insertion has a spectral gap. Scalar Ward `thm:ward` covers scalar-sector probes only.

A seed description called `(AN)` a "two-frame annulus input"; the primary source places `(AN)` on one-frame-plus-scalars lists and the two-frame condition is `(SD)`.

Within the ten-dimensional `B_4`-equivariant contact space `C = Hom_{B_4}(Lambda^2, End V_{19})`, the canonical derivative contact has orbit dimension 3; the normalized-frame covariance locus has codimension 3 (`K_1(W) subset W` and `K_{AA}` in the one-dimensional commutant orbit of `dD_A`), the unnormalized `N=0` branch codimension 7, and scalar Ward/F3 sees none of the ten coordinates. This contact-normalization condition is a consequence of the frame-list Ward hypothesis together with `(AN)`, nonzero stress and frame-covariance rigidity on the `N=W` branch, not an independent hypothesis, and it cannot replace the frame-list Ward hypothesis.

## 2. Consumer map and shortest proof chain

Exact hypergraph enumeration on the repaired accepted consumer graph gives:

- `EXIST_AXIOMATIC_SU2` and `CLAY_SU2` share the unique minimal open bundle
  `B_ex = {BALABAN_B1_B3, R47, I2_STRESS, E_WILSON, SD_FRAME, WARD_FRAME, AN_FRAME, SHARP_TIME}` of size 8.
- `CLAY_SU2` has exactly the eight singleton cuts and every single-leaf deletion blocks it.
- `CLAY_ALL_G` has the unique bundle `B_ex union {ALL_G_LIFT}` of size 9 and nine singleton cuts.
- `GAP_TARGET` has exactly seven minimal bundles (sizes 1, 2, 3, 3, 3, 4, 5) and eighteen minimal cuts, every cut containing `E_WILSON`.
- The earlier eight-leaf bundle omitting `R47` and `E_WILSON` and over-coupling the base OPE input is insufficient: its intersection with `B_ex` has size 2, symmetric difference 12, Jaccard index `1/7`.

The frame-list Ward hypothesis is forward-reachable to exactly six nodes: itself, `E1_FRAME`, `WIGHTMAN_ALL`, `EXIST_AXIOMATIC_SU2`, `CLAY_SU2` and `CLAY_ALL_G`. It is not an ancestor of `OS_BASE`, `STRESS`, `OPE_WORD`, `E_COORD`, `E1_SCALAR`, `WIGHTMAN_SCALAR`, `CLUSTER_SCALAR` or `GAP_TARGET`, and the Wall-II graph contains no edge to or from it. The shortest directed chain is

`WARD_FRAME -> E1_FRAME -> WIGHTMAN_ALL -> EXIST_AXIOMATIC_SU2 -> CLAY_SU2` (4 edges),

with shortest open-leaf proof length 8.

Corrected consumer frontiers place the frame-list Ward leaf in exactly `E1_FRAME` (six-leaf open cut `{AN_FRAME, E_WILSON, I2_STRESS, R47, SD_FRAME, WARD_FRAME}`) and `WIGHTMAN_ALL` (seven-leaf open cut adding `SHARP_TIME`). The constructible parameter-feasibility node `UV_FEAS` and the printed package node are not in open cuts. The Wall-II open cut is `{H2_DIAG, DEF44, Z_AC}`; `H1` is quoted from Cor. 166 on its stated diagonal range and is not in the open cut.

## 3. Missing hypotheses named

All of the following are open for actual four-dimensional `SU(2)` Wilson unless marked otherwise:

- `BALABAN_B1_B3` (printed package with formal patches), `R47` (proof sketch with gaps), `UV_FEAS` (constructible: `beta_B=1/7` first, then `0 < gamma^2 <= 15/(49 D')`).
- `E_WILSON` (Smith Hypothesis 10.16: `D_N(h;l_0) <= 2/137` for all `N >= K`, equivalently `(B_*)` along tuning; Wall-I cut).
- `I2_STRESS` (increment-birth bound; refinement alternative `{I1_EXT, OPE_EXT, SUB, FLOOR}`).
- `SD_FRAME` (two-frame source condition), `WARD_FRAME` (one-frame-plus-scalars `(W_{K,Q})` with `(F3)` frame-slot contact), `AN_FRAME` (one-frame-plus-scalars annular condition), `SHARP_TIME` (sharp-time fields and spatial-coincidence contacts).
- `CNORM` (contact normalization condition on the actual contact; finite representation fact, actual-Wilson contact status open).
- `I1_OPE` (base OPE input; feeds only `OPE_WORD`), `ALL_G_LIFT` (optional all-`G` extension; not needed for `SU(2)`).
- Wall-II inputs: `H2_DIAG`, diagonal `DEF44` limit existence and nontriviality, uniform `Z`/AC regularity `Z_AC`; `H1` quoted conditional on its diagonal range.

## 4. Exact rational constants

All constants are checked with exact rational arithmetic and rigorous rational interval enclosures:

- Wall-I: `C_* = 1708/25`, `q = C_* (2/137) = 3416/3425`, `1 - q = 9/3425`, `3/274 + 1/274 = 2/137`, `0.0026311 < log(3425/3416) < 0.0026312`; sharpened `C_new = 426149/6250`, `q_new = 426149/428125`, `1 - q_new = 1976/428125 > 23/5000 > log`.
- Dyadic coverage: `delta_j^max = (25/1708) (3416/3425)^{2^j}`; exact comparison gives `delta_10^max > 1/8192`, while `delta_11^max < 1/8192 < x_0 = 13/5000` and `delta_10^max < x_0 < delta_9^max`. Rational certificate `512 * (1/35072) = 2/137`; thresholds `1/35072 < 1/8192 < 13/5000`.
- Wall-II: `varpi = min(1/2, 1/C_A)/Gamma <= 1/2`; ceilings `m_* <= 8/(625 e^2 l) < 0.001733/l` and `m_*^{imp} <= 1/(32 e^2 l) < 0.004230/l`; exact checks `0.001732 < 8/(625 e^2) < 0.001733`, `0.004229 < 1/(32 e^2) < 0.004230`; `m_*^{imp}/m_* = 625/256`, `(625/256)(16/625) = 1/16`.

## 5. Finite `B_4` character average and `Z_2` testbed

An independent exact character average over all 384 signed permutation matrices gives: `dim F^{B_4} = 1` (the scalar `s`), sign-isotypic dimension `1` (the volume form `omega`), hence scalar part dimension 2; `dim End_{B_4}(V_{19}) = 5`; `dim Hom_{B_4}(Lambda^2, End V_{19}) = 10`; `(V_{19})^{B_4} = 0`; `(Lambda^2)^{B_4} = 0`; identity character 21. The refinement into contact blocks `3+5+1+1`, branch dimensions `(3,6,7,10)` and codimensions `(7,4,3,0)` is prior work, checked here only for arithmetic consistency.

On the `Z_2` 2x2 torus (4 sites, 8 links, 4 plaquettes, 256 configurations, 16 gauge maps), with rational gauge-invariant weights `W(U) = prod_p (3 + P_p(U))` (gauge invariant over all 4096 configuration-map pairs) and `R_chi F(U) = sum_e chi(base e) Q_e(U) (F(U^e) - F(U))` where `Q_e` is a product of three links of a plaquette containing `e` (independent of `U_e`): the exact integer identity `sum_U (R_chi F)(U) W(U) = sum_U F(U) (R_chi W)(U)` holds for three profiles and five observables (15 exact equalities), and `sum (R_chi W) = 0`. This is a finite testbed only, not an actual-Wilson continuum theorem.

## 6. Corruption controls, reproducibility and scope

Twenty-six deterministic controls are all rejected by their detectors: 15 mutated source tokens (one per anchor window), 4 graph/leaf mutilations (dropping the frame Ward leaf from the frame rule, adding a spurious edge to the gap target, undischarging the constructible parameter node, dropping the annular leaf), 3 group/character corruptions (trivial group, wrong scalar-part character, permutation-only subgroup), and 4 testbed corruptions (coefficient depending on its own link, wrong source sign, mismatched operator, corrupted gauge map). The bridge card is cross-checked against the same run. All checks pass with zero failures (118 checks total).

**Scope.** All graph, source-lock, rational-arithmetic, finite-representation and finite-testbed checks are exact finite facts. Consumer implications are conditional on their named open leaves. Nothing here proves the frame-list Ward identity, the scalar clustering input, any other actual-Wilson hypothesis, existence, Wightman reconstruction, the mass gap, or the Clay problem for four-dimensional `SU(2)` Yang-Mills. No finite, toy, or conditional result is promoted to an actual-Wilson theorem.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
