# Repaired shortest proof chain for the 4D SU(2) Wilson existence and mass-gap target

## Summary

A line-by-line reconciliation of the accepted consumer proof graphs shows that the earlier existence bundle is not sufficient when the finer 37-node ultraviolet-to-OS graph and the scalar/vector reconstruction frontiers are imposed. The earlier bundle omitted the load-bearing `R47` proof-sketch input and the `E_WILSON` clustering input, omitted the four frame and sharp-time inputs needed for full Wightman reconstruction, and over-coupled the OPE input `I1_OPE`. Repairing the graph gives a unique 8-leaf existence bundle, reduces the shortest complete existence-plus-mass-gap chain from 9 to 8 open leaves, and collapses the minimal-bundle and cut-set counts to a single bundle.

**Scope.** This is an exact finite-graph theorem and rational-arithmetic audit over named conditional proof frontiers. It does not prove or refute any actual four-dimensional SU(2) Wilson estimate, mass gap, or Clay Millennium statement; every open leaf remains open.

## 1. Exact obstruction to the earlier bundle

The earlier consumer DAG certifies a 56-node graph and claims that `EXIST_AXIOMATIC_SU2` has the unique 8-leaf bundle

`E_old = {BALABAN_B1_B3, I1_OPE, I2_STRESS, SP_BRIDGE, E1_O4_COV, E4_CLUSTERING, WIGHTMAN_FIELDS, STRESS_TENSOR}`,

with 7 bundles and 26 cuts for `CLAY_SU2` and 7 bundles and 27 cuts for `CLAY_ALL_G`.

The finer 37-node UV-OS certificate and the 52-node base/refined frontier certificate give instead:

- `R47` is a source with status "proof sketch with gaps" and lies in every open/gap cut-set: `OS_BASE` needs `{R47}`; `STRESS` needs `{I2,R47}`; `GAP` and `E4_COORD` need `{E,R47}`; scalar `E1` and Wightman reconstruction need `{E,I2,R47}`; full Wightman content adds `AN_FRAME, SD_FRAME, WARD_FRAME, SHARP_TIME`.
- `UV_FEAS` is constructible: choose `β_B=1/7` and then `0<γ²≤15/(49D')`, where `D'=3A_L/2+2E`. At `A_L=1, E=0, γ²=15/343`, one has `D'γ²=45/686`, which is at most `R1(1/7)=15/49` and `R1(1/10)=21/100` but exceeds `R1(1/100)=201/10000`; the order-lock repair makes it feasible.
- `I1_OPE` is an ancestor only of the OPE word, not of stress/Ward, scalar reconstruction, Wightman, or the gap.
- `E_WILSON` is required for scalar `E1` and Wightman reconstruction.

Therefore closing `E_old` leaves `R47` open, so `OS_BASE` and `EXIST_AXIOMATIC_SU2` remain underivable. This is an explicit counterexample to sufficiency of the claimed unique bundle. The old and repaired bundles both have size 8, share only `{BALABAN_B1_B3, I2_STRESS}`, and have symmetric difference 12 (Jaccard index `2/14 = 1/7`).

## 2. Repaired graph and exact bundle counts

Accepted rules (each arrow is an AND rule; all named leaves are open unless marked):

- `OS_BASE <- {BALABAN_B1_B3, R47, UV_FEAS}` with constructible `UV_FEAS`
- `STRESS <- {OS_BASE, I2_STRESS}`
- `OPE_WORD <- {OS_BASE, I1_OPE}`
- `E1_SCALAR <- {OS_BASE, I2_STRESS, E_WILSON}`
- `E1_FRAME <- {E1_SCALAR, SD_FRAME, WARD_FRAME, AN_FRAME}`
- `WIGHTMAN_ALL <- {E1_FRAME, SHARP_TIME}`
- `EXIST_AXIOMATIC_SU2 <- {WIGHTMAN_ALL}`
- `CLAY_SU2 <- {EXIST_AXIOMATIC_SU2, GAP_TARGET}`
- `CLAY_ALL_G <- {CLAY_SU2, ALL_G_LIFT}`

The gap subgraph is unchanged as a pure numerical predicate: `GAP_TARGET` has the 7 minimal bundles `{E_WILSON}`, `{H2_DIAG_IR, DEF44_LIMIT, REG_AC}`, `{BP_LOC_WILSON_TUNING, DEF44_LIMIT, REG_AC}`, `{CUBE_D_ALPHA, DEF44_LIMIT, N_U_RATIO_LOWER}`, `{GS2_W_POSTERIOR_MIXING, H2_W_SUMMABLE, DEF44_LIMIT, REG_AC}`, `{LD_WILSON, SC_GIBBS_WILSON, BP_F_WILSON, DEF44_LIMIT, REG_AC}`, and `{H2_DIAG_IR, FT_W}`, with 18 minimal cut sets.

The unique minimal existence bundle is

`B_ex = {BALABAN_B1_B3, R47, I2_STRESS, E_WILSON, AN_FRAME, SD_FRAME, WARD_FRAME, SHARP_TIME}` (8 leaves).

Each leaf is load-bearing, and the graph is acyclic. Because `E_WILSON` lies in `B_ex`, Wall-I gap control follows automatically:

| Target | Earlier claim | Repaired exact result |
|---|---|---|
| `EXIST_AXIOMATIC_SU2` | 1 bundle, 8 leaves | 1 bundle `B_ex`, 8 leaves |
| `GAP_TARGET` (pure predicate) | 7 bundles, 18 cuts | unchanged: 7 bundles, 18 cuts |
| `CLAY_SU2` | 7 bundles, 26 cuts, shortest 9 | 1 bundle `B_ex`, 8 cuts, shortest 8 |
| `CLAY_ALL_G` | 7 bundles, 27 cuts | 1 bundle `B_ex ∪ {ALL_G_LIFT}`, 9 leaves, 9 cuts |

Under the printed-accepted `BAL` convention of the 37-node certificate, the same results are 7 leaves and 7 cuts for `CLAY_SU2`, and 8 leaves and 8 cuts for `CLAY_ALL_G`. A consumer needing only the OS base plus the mass-gap route has minimal bundle `{BALABAN_B1_B3, R47, E_WILSON}` (3 leaves, or 2 if `BAL` is printed-accepted).

## 3. Terminal constants attached to the repaired chain

- Mass-gap route: `D* = 2/137`, `C* = 1708/25`, `q = C* D* = 3416/3425`, `1-q = 9/3425`, gap at least `ell0^{-1} log(3425/3416)` with `0.002631195 < log(3425/3416) < 0.002631196`; one-cutoff split `3/274 + 1/274 = 2/137`; cubic threshold `x* = 2.711571818314235e-3`, `s* = 2.715251454291e-3`.
- Dyadic erratum and repair: `delta_10^max = (25/1708)(3416/3425)^1024 = 9.8926626483e-4 > 1/8192`, while `delta_11^max = (25/1708)(3416/3425)^2048 = 6.6861e-5 < 1/8192`; level 11 is the correct dyadic cover for `1/8192`.
- Block-averaging menu: `varpi = min(1/2, 1/C_A)/Gamma <= 1/2`, equality iff `C_A <= 2` and `Gamma = 1`; `m* = 16 varpi/(625 e^2 ell)`, improved `m*_imp = varpi/(16 e^2 ell) <= 1/(32 e^2 ell)`, ratio `625/256`.
- Reconstruction: the actual first-order weight-6 channel is nonzero, forcing channel exponent `sigma = 1` and `kappa < 1` absent its dynamical vanishing; the shared window is `eta in (0, 1-kappa)` with `eta = (1-kappa)/2`.

## 4. Verdict

- **Exact finite-graph result:** the earlier existence bundle is insufficient; the repaired unique bundle `B_ex` is sufficient and minimal; the complete existence-plus-gap chain has shortest length 8, with one bundle and 8 cuts. The gap conjunct is redundant once full Wightman existence is required because `E_WILSON` already lies in `B_ex`.
- **Open:** all actual four-dimensional SU(2) Wilson inputs (`E`, `R47`, increment-birth/stress bounds, frame and sharp-time controls, Balaban inputs, Wall-II leaves, all-group lift) remain open. No Clay or mass-gap theorem is claimed.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
