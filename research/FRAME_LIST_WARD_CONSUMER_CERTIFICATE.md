# Consumer certificate for the frame-list Ward hypothesis: exact proof bundles, shortest chain, and separation from the mass-gap inputs

## Summary

We give a machine-checked exact consumer certificate for the frame-list Ward identity hypothesis appearing in Smith's Euclidean covariance theorem. The certificate combines (i) source-locked extracts from the primary TeX, (ii) exact finite hypergraph enumeration of the accepted existence/Clay consumer graph and of the Ward/reconstruction/frame cut structure, (iii) exact rational arithmetic for the Wall-I and Wall-II mass-gap constants, and (iv) sixteen deterministic corruption controls.

The main conclusions are finite logical and arithmetic facts, not new analytical estimates. The frame-list Ward hypothesis is one of eight open leaves in the unique minimal all-field existence/Clay bundle; it lies only on the frame-to-Wightman existence branch and has no path to Smith's scalar clustering input `E`, to the numerical mass-gap target, or to the diagonal `(H2)`/`(H1)`/`BP_loc` route. Every actual four-dimensional `SU(2)` Wilson input remains open.

## 1. Source statement and canonical decomposition

In Smith's primary source (`sec08.tex`), the frame-list Ward identity is an extra hypothesis in Theorem `thm:euclidean(iii)` (`sec08.tex:998-1014`), not a consequence of the scalar-sector Ward theorem. Its canonical decomposition is:

- **Two-frame source condition `(SD)`**: assumed on lists with exactly two frame insertions and scalar spectators (`thm:euclidean(iii)`, lines 998-999).
- **Frame-list Ward identity `(W_{K,Q})`**: Definition `s08:def-ward` (`sec08.tex:379-404`), with `D_n = E_n \ Delta_n` and the contact `K` of item `(F3)` (`sec08.tex:958-966`) in the frame slot, assumed on lists consisting of one frame insertion and copies of the scalar curvature density `S` (`thm:euclidean(iii)`, lines 999-1002).
- **Annular condition `(AN)`**: Definition `s08:def-AN` (`sec08.tex:406-417`), assumed on the same one-frame-plus-scalars lists (`thm:euclidean(iii)`, lines 1002-1003).

The theorem proves that translation invariance plus `(W_{K,Q})` plus `(AN)` yields the twisted identity `S_n((L_X - K^{(n)}(X))f) = 0` (`s08:annulus`, lines 422-429); a canonical contact `K^{(n)} = dD^{(n)}` then yields `SO(4)` covariance (`s08:spin-form`, lines 478-483). Remark `s08:rem:singleT` (lines 1031-1062) states explicitly that for the one-frame lists neither side of the correlations entering `(AN)` is a scalar-sector word, so the frame-list Ward identity and `(AN)` are assumptions; under `(SD)`, `(AN)` would follow if the reconstruction from words with at most one frame insertion has a spectral gap. Scalar Ward `thm:ward` (`sec07.tex:2690-2737`) covers scalar-sector probes only; its scope paragraph is `sec07.tex:540-544`.

**Wording erratum.** A seed opening row described the annular condition as a "two-frame annulus input". The primary source places `(AN)` on one-frame-plus-scalars lists; the two-frame condition is `(SD)`. The certificate checks the corrected wording and rejects the old wording as a corruption control.

**Contact normalization condition.** Within the ten-dimensional `B_4`-equivariant contact space `C = Hom_{B_4}(Lambda^2, End V_{19})`, exact finite representation theory (prior result cited, not redone here) gives `dim C = 10` with blocks `3+5+1+1`, `dim End_{B_4}(V_{19}) = 5 = 2+3`, orbit dimension `3` for the canonical derivative contact `dD`, and branch dimensions `dim C(N=0)=3`, `dim C(N=A)=6`, `dim C(N=W)=7`, `dim C(N=V_{19})=10`. Nonzero stress correlation excludes `N=A,V_{19}`, leaving `N in {0,W}`. The normalized-frame covariance locus has dimension `7` and codimension `3`: `K_1(W) subset W` (one condition) and `K_{AA}` in the one-dimensional commutant orbit of `dD_A` inside the three-dimensional `Hom_{B_4}(Lambda^2, End A)` (two conditions). Unnormalized `N=0` covariance has codimension `7`. Scalar Ward/F3 sees none of the ten coordinates (`Hom_{B_4}(Lambda^2, End 1)=0`). This condition on the actual contact `K` is named separately; by K-15 it is a **consequence** of `WARD_FRAME` + `AN` + nonzero stress + frame-cov rigidity on the `N=W` branch, not an independent hypothesis and cannot replace `WARD_FRAME`; it is not an additional hypothesis in the statement of `thm:euclidean(iii)`, and its actual-Wilson status is open.

## 2. Consumer map and shortest proof chain

Exact hypergraph enumeration on the repaired accepted consumer graph gives:

- `EXIST_AXIOMATIC_SU2` and `CLAY_SU2` share the unique minimal open bundle
  `B_ex = {BALABAN_B1_B3, R47, I2_STRESS, E_WILSON, SD_FRAME, WARD_FRAME, AN_FRAME, SHARP_TIME}` of size 8.
- `CLAY_SU2` has exactly the eight singleton cuts and every single-leaf deletion blocks it.
- `CLAY_ALL_G` has the unique bundle `B_ex union {ALL_G_LIFT}` of size 9 and nine singleton cuts.
- `GAP_TARGET` has exactly seven minimal bundles and eighteen minimal cuts, every cut containing `E_WILSON`.
- The earlier eight-leaf bundle omitting `R47` and `E_WILSON` and over-coupling the base OPE input is insufficient: its intersection with `B_ex` has size 2, symmetric difference 12, Jaccard index `1/7`.

The frame-list Ward hypothesis is forward-reachable to exactly six nodes: itself, `E1_FRAME`, `WIGHTMAN_ALL`, `EXIST_AXIOMATIC_SU2`, `CLAY_SU2` and `CLAY_ALL_G`. It is not an ancestor of `OS_BASE`, `STRESS`, `OPE_WORD`, `E4_COORD`, `E1_SCALAR`, `WIGHTMAN_SCALAR`, `CLUSTER_SCALAR` or `GAP_TARGET`, and the Wall-II graph contains no edge to or from it. The shortest directed chain is

`WARD_FRAME -> E1_FRAME -> WIGHTMAN_ALL -> EXIST_AXIOMATIC_SU2 -> CLAY_SU2` (4 edges),

with shortest open-leaf proof length 8. The base OPE input reaches only `OPE_WORD`.

For the Ward/F3, clustering, scalar reconstruction and frame covariance sub-hypergraph, the exact minimal derivation bundles are:

- Ward/F3: `{I2_DIRECT}` and `{I1_EXT, OPE_EXT, SUB, FLOOR}` (minimum cardinality 1).
- Coordinate clustering: `{E_HYP}` and `{E_SEED}` (minimum 1).
- Scalar Euclidean covariance and scalar Wightman reconstruction: four unions of one `E`-alternative with one `I2`-alternative (minimum 2).
- Frame Euclidean covariance: `{E_HYP | E_SEED} union {SD2, WFRAME, ANFRAME}` (two bundles, minimum 4); every bundle contains the two-frame `(SD)` leaf, the frame-list Ward leaf and the one-frame `(AN)` leaf.

Corrected consumer frontiers place the frame-list Ward leaf in exactly `E1_FRAME` (six-leaf open cut `{AN_FRAME, E, I2, R47, SD_FRAME, WARD_FRAME}`) and `WIGHTMAN_ALL` (seven-leaf open cut adding `SHARP_TIME`). The constructible parameter-feasibility node `UV_FEAS` and the printed package node `BAL` are not in open cuts.

**Separation from Smith `E`, mass gap, `(H2)`, `H1` and `BP_loc`.** The frame-list Ward leaf has no path to the Smith clustering hypothesis `E` (`E_WILSON`), to the numerical mass gap (`GAP_TARGET`), or to the diagonal `(H2)`/`H1`/`BP_loc`/Wall-II route. The Wall-II open cut is `{H2_DIAG, DEF44, Z_AC}`; `H1` is quoted from Cor. 166 on its stated diagonal range and is not in the open cut. On `CLAY_SU2`, `E_WILSON` already lies inside `B_ex`, so the Wall-I gap rule fires automatically; the gap source is independent of the frame-list Ward hypothesis.

## 3. Missing hypotheses named

All of the following are open for actual four-dimensional `SU(2)` Wilson unless marked otherwise:

- `BALABAN_B1_B3` (printed package with formal patches), `R47` (reading of Remark 4.7; proof sketch with gaps), `UV_FEAS` (constructible: `beta_B=1/7` first, then `0 < gamma^2 <= 15/(49 D')`; witness `A=1, E=0, gamma^2=15/343` feasible at `beta_B=1/7,1/10` and failing at `1/100`, since `45/686 > 201/10000`).
- `E_WILSON` (Smith Hypothesis 10.16 / `D_N(h;l_0) <= 2/137` for all `N >= K`, equivalently `(B_*)` along tuning; Wall-I cut; also open alternates `M2_TRAJ`, `P_BOX`, `FVC_WILSON`, `IT_T`).
- `I2_STRESS` (increment-birth bound `(I2)`; refinement alternative `{I1_EXT, OPE_EXT, SUB, FLOOR}`, with optional `H_VANISH_D6` for a stronger window).
- `SD_FRAME` (two-frame source condition), `WARD_FRAME` (one-frame-plus-scalars `(W_{K,Q})` with `(F3)` frame-slot contact on `D_n = E_n \ Delta_n`), `AN_FRAME` (one-frame-plus-scalars annular condition), `SHARP_TIME` (sharp-time fields and spatial-coincidence contacts).
- `CNORM` (contact normalization condition on the actual `(F3)` contact `K`: `K_1(W) subset W` and `K_{AA}` in the commutant orbit of `dD_A`; codimension 3; finite representation fact proved, actual-Wilson contact status open).
- `I1_OPE` (base OPE input; feeds only `OPE_WORD`), `ALL_G_LIFT` (optional all-`G` extension; not needed for `SU(2)`).
- Wall-II inputs: `H2_DIAG`, diagonal `DEF44` limit existence and nontriviality, uniform `Z`/AC regularity `Z_AC`; `H1` quoted conditional on its diagonal range.

## 4. Exact rational constants

Every constant below is checked with exact `Fraction` arithmetic (rigorous rational log bracket via atanh series with explicit remainder; `2.7182 < e < 2.7183` via series remainder):

- Wall-I: `C_* = 1708/25`, `q = C_* (2/137) = 3416/3425`, `1 - q = 9/3425`, `3/274 + 1/274 = 2/137`, `0.0026311 < log(3425/3416) < 0.0026312`; sharpened `C_new = 426149/6250 < C_*`, `q_new = 426149/428125`, `1 - q_new = 1976/428125 > 23/5000 > log(3425/3416)`.
- Dyadic coverage: `delta_j^max = (25/1708) (3416/3425)^{2^j}`; exact comparison gives `delta_10^max > 1/8192` (so the claim `delta_10^max < 1/8192` is an erratum), while `delta_11^max < 1/8192 < x_0 = 13/5000` and `delta_10^max < x_0 < delta_9^max`. Rational certificate `Phi_*(13/5000) = 4510755686051960411795948830/315434892055266535668205698961 < 2/137`.
- MAC(2): `512 * (1/35072) = 2/137`; thresholds `1/35072 < 1/8192 < 13/5000`.
- Wall-II: `varpi = min(1/2, 1/C_A)/Gamma <= 1/2`, equality iff `C_A <= 2` and `Gamma = 1`; ceilings `m_* <= 8/(625 e^2 l) < 0.001732292/l` and `m_*^{imp} <= 1/(32 e^2 l) < 0.004229228/l`; exact checks `0.001732 < 8/(625 e^2) < 0.001733`, `0.004229 < 1/(32 e^2) < 0.004230`; `m_*^{imp}/m_* = 625/256`, `(625/256)(16/625) = 1/16`.
- UV feasibility: `R_1(1/7) = 15/49`, `R_2(1/7) = 15/64`, `R_1(1/10) = 21/100`, `R_1(1/100) = 201/10000`, maximum feasible `gamma^2 = 15/(49D') = 10/49` at `A=1,E=0`.

## 5. Corruption controls, reproducibility and scope

Sixteen deterministic corruption controls mutate the encoded graph, leaf set, statements or constants and are all rejected by the corresponding detectors: dropping the frame-list Ward leaf from the frame rule or from available leaves; swapping the two-frame and one-frame condition descriptions; adding a spurious edge from the Ward leaf to the gap target; corrupting `C_*`; corrupting the branch dimension from `7` to `8`; claiming the Ward leaf is proved; dropping `UV_FEAS`; replacing `SHARP_TIME` by the OPE input; asserting `delta_10^max < 1/8192`; dropping the frame Ward leaf from the frame-covariance rule; corrupting the Wall-II gain to `625/255`; using an over-coarse bound for `e`; deleting the frame Ward entry from the missing-hypothesis register; changing a bundle leaf; reusing the old two-frame annular wording.

The certificate is a pure standard-library deterministic script: `checks.py` reads its sibling `consumers.json` and the read-only primary TeX snapshot, and reports `SUMMARY PASS=172 FAIL=0 TOTAL=172` (exit 0). Contents hash: `consumers.json` sha256 `384dbe3681e36ccc2560749a2c7f50e2c3ea14f1e42bb93f40c20fc2a22e1b37`; `checks.py` sha256 `da1d4afa01b80cadea03de2c73eaf9117ac60dfa4d774427fbb787912bdced6d`.

**Scope.** All graph, source-lock and rational-arithmetic checks are exact finite facts. Consumer implications are conditional on their named open leaves. Nothing here proves the frame-list Ward identity, the scalar clustering input, any other actual-Wilson hypothesis, existence, Wightman reconstruction, the mass gap, or the Clay problem for four-dimensional `SU(2)` Yang-Mills. No finite, toy, or conditional result is promoted to an actual-Wilson theorem.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
