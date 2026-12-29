# Cross-DAG consumer bridge for the 4D SU(2) Wilson mass-gap routes: cut-set reconciliation, leaf alias map, and exact missing-hypothesis register

**Scope.** Finite consumer-graph algebra, exact rational/series arithmetic, and cross-namespace logical translation. Every actual 4D SU(2) Wilson target (the defect bound `E`, diagonal block averaging `H2`, existence and Wightman reconstruction, the mass gap, the all-group extension, and the Clay problem) remains open. No finite, model-class, conditional, or adjacent-dimension result is presented as an actual-Wilson theorem.

## Summary

Three independently maintained consumer graphs describe the same four-dimensional SU(2) Wilson mass-gap architecture under different node names and granularities: a coarse typed AND-OR graph (56 nodes), a 37-node UV/OS graph, and a 52-node C14-refined graph. We give a certified leaf-by-leaf bridge between them:

1. **Cut-set reconciliation.** For ten shared consumer targets, the 37-node graph's open/gap cut-set equals the 52-node graph's base frontier minus the printed Balaban package root `BAL`. For the diagonal block-averaging gap, the cut-set equals the frontier minus the quoted Corollary 166 input `H1`. All eleven set identities hold exactly. The only discrepancy is a label tier: the printed Balaban package (with its patch obligations) is treated as a quoted base in one graph and as an open root in the other; `H1` is quoted. The conservative accounting adds `BAL` and keeps `H1` tagged quoted.
2. **Complete alias map.** All 26 leaves of the coarse graph are classified: 6 identical leaves, 1 identical-with-refinement (`I2_STRESS`), 1 scope-restricted alias (`H2_DIAG_IR` equals `H2_DIAG` only on the legal IR/Smith-matched range; the full-range reading is false conditional on `E` and `(GC*)`), 1 subsumed leaf (Balaban B1-B3 inside the full package), 1 bridge that refines into `R47` (open) plus `UV_FEAS` (constructible), 4 consequences of the refined scalar frontier, 1 route-specific leaf, and 11 route-specific leaves with no counterpart. Every hypothesis introduced by the refined graph is named.
3. **Bundle translation and two cross-graph errata.** Translated into the refined namespace, the old diagonal block-averaging bundle `{DEF44_LIMIT, H2_DIAG_IR, REG_AC}` is exactly `{DEF44, H2_DIAG, Z_AC}`, and the old defect leaf `{E_WILSON}` becomes `{E}`, which with the open UV/OS environment `{R47}` gives the refined `GAP` cut. Two alignment findings follow: (i) the coarse graph's unique 8-leaf existence pack includes `I1_OPE`, but the refined source-locked graph proves `I1` feeds only the OPE word branch, not Ward/stress, reconstruction, or the gap; it is over-coupled relative to the refined graph; (ii) the same pack omits `E`, which is a single-node cut for scalar reconstruction and for QFT-content-plus-gap in the refined graph. Closing the old pack's alias image derives only the OS base, OPE word, Ward/stress and free-scalar-descent nodes, not Wightman reconstruction or the gap. This is a granularity/alignment finding, not a refutation of the coarse graph, which uses a different axiomatic ontology.
4. **Shortest refined frontiers.** In the refined consumer namespace: scalar QFT content plus gap has frontier `{BAL, R47, E, I2}` (4 leaves including the printed package `BAL`; 3 excluding it; the C14 refinement replaces `I2` by four roots, giving 7 including `BAL` or 6 excluding it). All-field Wightman content has frontier `{BAL, R47, E, I2, AN_FRAME, SD_FRAME, WARD_FRAME, SHARP_TIME}` (8 including `BAL`, 7 excluding; 11 refined). The diagonal block-averaging gap has open cut `{H2_DIAG, DEF44, Z_AC}` (3). Leaf counts at different granularities are not equal-weight inputs: `BAL` packages the Balaban B1-B6 inputs, `R47` is a proof sketch with gaps, and the four consequence leaves are discharged by derivations bottoming out in `{BAL, R47, E, I2}`.

## Exact constants on bridge edges

- Defect-to-gap route: `2/137`; `C* = 1708/25`; `q = C* (2/137) = 3416/3425`; `1 - q = 9/3425`; `log(3425/3416) = 0.002631195787...`; one-cutoff split `3/274 + 1/274 = 2/137`; gap `>= ell0^{-1} log(3425/3416)`.
- Equivalent single-cubic threshold: `x_* = 0.002711571818314235`, `s_* = e^{x_*} - 1 = 0.002715251454291...`; rational certificate `Phi_*(13/5000) = 4510755686051960411795948830/315434892055266535668205698961 < 2/137`; MAC(2) gives `X <= 1/35072 => D <= 512 X = 2/137`; dyadic band `delta_10^max = (25/1708)(3416/3425)^1024 > 1/8192 > delta_11^max = (25/1708)(3416/3425)^2048`, so the legal repair of the inherited interval claim is level `j = 11`.
- Improved defect-gap card (accepted optimal recurrence constant): `C_opt(2/137) = 68.004180688439... < 1708/25`, `q_opt = 0.992761761875... < 1241/1250`, `-log q_opt > 1 - q_opt > 9/1250 = 0.0072`, with method ceiling `2/137 < 1/60` for the one-direction quadratic-squaring class. The inherited `C_new = 426149/6250`, `q_new = 426149/428125`, `1 - q_new = 1976/428125 > 23/5000` remains valid but is superseded.
- Diagonal block-averaging route: `varpi = min(1/2, 1/C_A)/Gamma <= 1/2` with equality iff `C_A <= 2` and `Gamma = 1`; `m_* = 16 varpi/(625 e^2 ell)`, improved `m_*^imp = varpi/(16 e^2 ell)`; ceilings `8/(625 e^2 ell) = 0.001732292.../ell` and `1/(32 e^2 ell) = 0.004229228.../ell`; ratio `m_*^imp/m_* = 625/256`; matched-length ordering `8/(625 e^2) < log(3425/3416) < 1/(32 e^2) < 23/5000`.
- One-cube datum: `1/4097 < 2/137` (ratio `8194/137`, not a strength comparison); `0.677 < log(63/32) < 0.678`; gap `> 0.677/t0`.
- UV/OS feasibility: `R1(1/7) = 15/49`, `R2(1/7) = 15/64`; `UV_FEAS` is constructible by choosing `beta_B = 1/7` then `gamma^2 <= 15/(49 D')`; failing witness at `beta_B = 1/100` gives `45/686 > 201/10000`, while `45/686` is admissible at `1/7` and `1/10`.
- C14 refinement: `{I1_EXT, OPE_EXT, SUB, FLOOR} -> CHANNEL_IB -> I2` only, with no path to either gap wall; exact channel `sigma = 1`, `kappa < 1`; density block count `N_P = 6 n^2 (n+1)^2 <= 24 n^4`, safe density factor `16` over the old `768`; `q_2 = 625/16`; `U_2(1) = (101 - 14 sqrt(7))/108 in (9/16, 19/32)`; low space `142 = 1+21+120`, `V_{6,big} = 780 = 20+360+400`.
- Gate separations: no C11 tuning/O4c/B_eff node reaches `E`, mass gap or `H2`; spectator `D_N = 15 log 2 = 10.397207708... > 2/137`; `M = 20` supersedes `M = 32`; `kappa_V = min(kappa_0/2, 3 delta_0/16)`; Borel frontier `c_* = 3 pi^2/11 = 2.691710291206...`, `s = 11 log 2/(3 pi^2) = 0.257511806833...`.

## Accepted sibling integration

- The extended shortest-chain certificate (adding the one-cube datum as a second single-leaf gap route and the refined existence bundle) is reproduced independently: 8 gap bundles of sizes `[1,1,2,3,3,3,4,5]`, 18 gap cut-sets all containing both defect leaves; 2 existence bundles (8 and 11 leaves), 11 existence cut-sets (7 singletons and 4 pairs `{I2_STRESS, root}`); 16 `CLAY_SU2` bundles of sizes 9 to 16 with 29 minimal cuts.
- The 26-node terminal-contract card gives 4 gap bundles (`{E}`, `{H2_DIAG, DEF44, Z_AC}`, `{BP_LOC, DEF44, Z_AC}`, `{M0, W_PACKAGE}`) and exactly 6 minimal cuts; matched-length ordering holds exactly.
- Boundary cards mapped to their consumer edges without closing any leaf: the `H2` route ceiling is attained in an abstract 3-dimensional block-operator class; `R47` is obstructed in an abstract band-admissible class for `E > A_L/8`; `FLOOR-kappa` has the sharp fixed-cutoff boundary `kappa < m - 4`. The refined C14 roots have no path to either gap wall.

## Acyclicity, scope soundness, and barriers

The canonical union of the coarse rule list and the 52-node refined graph has 100 nodes, is acyclic (topological sort visits all nodes), and every node is derivable when all roots are present. Starting from accepted-only roots, the monotone closure contains zero derived nodes and no terminal; every terminal has only nonempty open-leaf bundles. Six explicit barrier entries (C11 gate separation, defect-gate one-way implication, Borel/legal-torus finite frontier of 12 hypotheses, alternate-framework seed boundary of 10 seeds, constrained pure-link separators, C14 refinement attachment at `I2` only) are recorded with exact witnesses. None of the 12 Borel barrier hypotheses or 10 alternate-framework seed nodes is an ancestor of any terminal.

## Reproducibility

The internal certificate is a single deterministic pure-stdlib script (exact `Fraction` arithmetic, integer-power comparisons, and rational `atanh`/`atan` series brackets) producing 141 PASS / 0 FAIL across constants, graph reconstruction, alias classification, cut-set reconciliation, bundle translation, merged acyclicity/scope, and sibling recomputations. A sanitized copy of the script and its PASS/FAIL log accompanies this note.

## Labels

- **Proved:** finite graph/arithmetic certificate (141/0); cut-set reconciliation; 26-leaf alias map; bundle translation; merged union acyclicity and scope soundness; exact constant audits and sibling bundle/cut recomputations; cross-graph alignment findings.
- **Proved conditional:** every consumer implication on its named open leaves; shortest refined frontiers.
- **Proof sketch with gaps:** `R47`.
- **Constructible:** `UV_FEAS`.
- **Errata:** dyadic interval repair at `j = 11`; `BAL`/`H1` tier reconciliation; supersession of the inherited improved defect constant by the optimal recurrence constant; cross-graph alignment findings (over-coupled `I1_OPE`, missing shared `E`).
- **Open:** all actual 4D SU(2) Wilson leaves (`E`, `H2_DIAG`, `R47`, `BAL` patches, `I1`, `I2`, `I1_EXT`, `OPE_EXT`, `SUB`, `FLOOR`, frame and sharp-time leaves, `BP_loc`, `M0`, `W_PACKAGE`, route-specific leaves, `ALL_G_LIFT`), actual mass gap, all-group extension, and the Clay problem.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
