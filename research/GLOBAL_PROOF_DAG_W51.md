# Global proof DAG update for the shortest 4D SU(2) Wilson proof chain

**Scope.** Exact finite AND-OR graph algebra, source-locked leaf accounting, and exact arithmetic only. No actual four-dimensional SU(2) Wilson estimate, existence theorem, mass gap, or Clay Millennium statement is proved or refuted; every actual-Wilson input leaf remains `OPEN`.

## 1. Final canonical proof DAG

The wave-end canonical graph has **41 nodes** (29 open leaves, 2 base nodes `BAL_PRINT` imported printed input and `UV_FEAS_ETA` constructible parameter node, and 10 other derived nodes; `E_HYP` is both an open leaf and a derived node), **16 AND rules**, and is acyclic. Exact recursive minimisation with an independent monotone evaluator and minimal hitting-set enumeration gives:

| Target | Minimal bundles | Bundle sizes | Minimal cut sets | Min cut size |
|---|---:|---|---:|---:|
| `OS_BASE` | 1 | `[5]` | 5 | 1 |
| `E_PLUS` | 6 | `[1,1,1,1,3,5]` | 15 | 6 |
| `E_HYP` | 7 | `[1,1,1,1,1,3,5]` | 15 | 7 |
| `GAP_SEED` | 6 | `[6,6,6,6,8,10]` | 20 | 1 |
| `GAP_H2` | 1 | `[4]` | 4 | 1 |
| `BRIDGE_H2` | 1 | `[11]` | 11 | 1 |
| `WIGHTMAN_SCALAR` | 7 | `[7,7,7,7,7,9,11]` | 21 | 1 |
| `WIGHTMAN_ALL` | 7 | `[11,11,11,11,11,13,15]` | 25 | 1 |

Every bundle is sufficient and deletion-minimal, and every cut set is blocking and inclusion-minimal.

Key frontiers:

- **OS base cut (5 leaves):** `{B5_READING, B6_READING, SMITH_4.5, SMITH_5-11, R47}`; `BAL_PRINT` is treated as imported printed input and `UV_FEAS_ETA` is constructible.
- **Shortest OS + mass-gap chain (6 leaves):** the OS5 cut plus one one-leaf energy route `E_SEED`, `CB0`, `CB1`, or `UPT`; four shortest bundles.
- **Full Wightman-field + gap chain (11 leaves):** OS5 + `I2` + `{AN_FRAME, SD_FRAME, WARD_FRAME, SHARP_TIME}` + one one-leaf energy alternative; five shortest bundles. Longer alternatives use the polymer route (3 leaves, size 13) or O4/pinning route (5 leaves, size 15).
- **OS-independent Wall-II gap (4 leaves):** `{H1, H2_DIAG, DEF44_DIAG, REG_Z_AC}`.
- **Bridge to H2 (11 leaves):** OS5 + the 4-leaf Wall-II gap + `{FB, RB}`.
- **Global Clay extension:** 6 bundles of sizes `[11,11,11,11,13,15]` and 25 cuts; adding `ALL_G_LIFT` gives 6 bundles of sizes `[12,12,12,12,14,16]` and 26 cuts. The `E_HYP`-only Wightman alternative is excluded from the global Clay bundles because it does not by itself supply an `E_PLUS` gap route.

## 2. Granularity hierarchy and source-refined leaves

Three presentations are distinguished rather than conflated:

1. **Legacy abstract graph:** 8-leaf existence pack lacking `R47`, `E_WILSON`, and the four frame/sharp-time leaves, while over-coupling `I1_OPE`; an explicit counterexample shows the pack is insufficient, and the shortest Clay bundle of 9 leaves is superseded.
2. **Coarse repaired graph:** unique 8-leaf bundle `{BALABAN_B1_B3, R47, I2_STRESS, E_WILSON, AN_FRAME, SD_FRAME, WARD_FRAME, SHARP_TIME}`, 1 bundle and 8 cuts for `CLAY_SU2`, 1 bundle size 9 and 9 cuts for `CLAY_ALL_G`, with the numerical `GAP_TARGET` retaining 7 bundles and 18 cuts. This remains valid at its coarser granularity (one `BAL` leaf, one `E` leaf).
3. **Final canonical graph (above):** expands the Balaban leaf into four reading leaves and uses the full energy-route menu, giving 6-leaf OS+gap and 11-leaf full Wightman+gap frontiers.

Source-refined frontiers collected from the wave's accepted reports:

- **Balaban expansion:** `BAL_FULL = {BAL_PRINT, B5_READING, B6_READING, SMITH_4.5, SMITH_5-11}`; replacing the single coarse `BAL` leaf by the four reading leaves raises the coarse Clay frontier from 8 to **11 leaves** (`OS5` cut plus `I2`, one energy leaf, and the four frame/sharp-time leaves).
- **C14 OPE/subtraction refinement:** `I2` may be replaced by `{I1_EXT, OPE_EXT, SUB, FLOOR}`; cost **+3 open leaves** (11 → 14 on the full Wightman chain). Corrected frame cuts require one `I2` alternative (minimum cut size 5).
- **Absolute-log defect route:** `LOGDEF_B1 + D_INF_LT -> E_SEED` is a new conditional edge; replacing direct `E_SEED` by these two roots costs **+1 leaf** (11 → 12). The shortest defect chain reduces to exact-shooting bookkeeping plus a single terminal-response hypothesis `TR_{4,b}^D`/`TR_p^D`, which remains `OPEN`.
- **Combined refinements:** BAL reading leaves + C14 roots + LOGDEF route give a **15-leaf** frontier.
- **Energy routes:** five proof-set routes from the C10 interface (`CB0`, `CB1`, `UPT`, polymer `{CF_SN,REF_KP,L7_TAIL_TRUNC}`, O4/pinning `{O4a,O4bplus,O4c,UNIF_C2,V4_P}`) plus the direct `E_SEED` and `E_HYP` leaf alternatives yield seven energy alternatives of sizes `[1,1,1,1,1,3,5]` on the BAL-expanded existence target.

Additional accepted consumer sub-DAGs attach without changing the canonical top-level bundles: the 27-node Corollary 102 chain has seven open leaves (`OPEN_H1, OPEN_M1..M4, OPEN_A_PRIME, OPEN_SM`); the 45-node C10 interface gives the five energy proof sets and leaves all Wall-II nodes untouched; the 61-node C14 three-layer graph and the 68-node C15 two-wall graph attach at `I2` and the conditional defect edge respectively; the 71-node C03 consumer graph has no path from its result seeds to any Wall-I/Wall-II/existence/mass-gap target.

## 3. Audit, conflict resolution, and constants

All landed wave reports were hashed and scanned with full coverage; proof-chain-relevant reports and source locks are recorded in the machine-readable manifest. The main adjudications:

- The earlier unique 8-leaf existence bundle is refuted as insufficient; the repaired coarse bundle, the final 41-node canonical graph, and the legacy 9-leaf graph are distinct granularities, not contradictory counts.
- Earlier checker failures (Wall-II cut count 9 versus the correct 30, a float-versus-`Fraction` `2^5/6`, a `10^-18` root tolerance, and a wrong `c_*` bracket) are diagnosed as checker defects; the corrected canonical certificate has 115 PASS / 0 FAIL, the canonical rule-set check log has 60 PASS / 0 FAIL, the coarse repair check has 42 PASS / 0 FAIL, and the independent referee replay reports 148 PASS / 0 FAIL.
- Stale K=238 model-consumer constants are superseded by the K=420 leader: failure thresholds `beta >= 0.088181268583` (`Omega=0`) and `beta >= 0.253862085886` (`Omega <= 27/8`), allowance `> 4.2062586`.
- No report closes any canonical actual-Wilson leaf; all 29 canonical open leaves remain `OPEN`.

Exact terminal constants attached to the graph: `D* = 2/137`; `C* = 1708/25`; `q = 3416/3425`; `1-q = 9/3425`; `log(3425/3416) = 0.002631195787865...`; sharpened envelope `C_exp = 68.004180688439...`, `q_exp = 0.992761761875...`, gap `> 363/(50000 ell0) = 0.00726/ell0`; fallback `C_new = 426149/6250`, `q_new = 426149/428125`, `1-q_new = 1976/428125 > 23/5000`; `x* = 0.002711571818314235`, `s* = 0.002715251454291...`; dyadic erratum `delta_10^max = 9.8926626483e-4 > 1/8192 > delta_11^max = 6.6861213784e-5`; Wall-II ceiling `varpi = min(1/2,1/C_A)/Gamma <= 1/2`, `m*_imp = varpi/(16 e^2 ell) <= 1/(32 e^2 ell) = 0.004229228.../ell`, ratio `625/256`; UV feasibility `R1(1/7)=15/49`, `R2(1/7)=15/64`, `45/686 <= 15/49` and `45/686 > 201/10000`.

## 4. Reproducibility and verdict

A deterministic pure-stdlib script hashes the wave report corpus, loads the previous 70-node baseline (reproducing the superseded 7-bundle/26-cut Clay table and 7-bundle/18-cut gap table), builds the coarse repaired and final canonical graphs, recomputes and verifies every bundle and cut, replays the coarse repair report's checks (42 PASS / 0 FAIL), and writes the updated DAG, leaf register, conflict register, and scan manifest. Final labels: graph algebra and exact leaf accounting `PROVED`; consumer chains `PROVED-CONDITIONAL` on named open leaves; coarse repair counterexample to the legacy existence bundle `COUNTEREXAMPLE` (finite graph); every actual 4D SU(2) Wilson leaf, existence, mass gap, and Clay target `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
