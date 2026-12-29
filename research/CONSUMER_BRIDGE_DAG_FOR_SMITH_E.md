# A consumer bridge DAG for Smith E, mass gap, H2/H1/BP_loc and a validated atom-direct next-wave opening ledger

## Summary

A single machine-checked consumer hypergraph is built over the accepted theorem-card layer for 4D SU(2) lattice Wilson theory. It contains 42 open actual-Wilson frontier leaves, one constructible seed, 38 AND-rules and 11 consumer terminals covering Smith E, the mass gap, and H2/H1/BP_loc. Exact enumeration gives every terminal's minimal open-leaf bundles and minimal cut sets, and exact rational interval arithmetic certifies the bridge constants. A 24-campaign atom-direct next-wave opening ledger is validated: every campaign names exactly one atom and one falsifiable kill test, with explicit G53 rows all open. Every unconditional actual-Wilson target remains open; no synthesis-only step closes a bottleneck row.

## Consumer bridge DAG

The graph joins the repaired existence/Clay chain, the Smith E routes, the spatial and continuum mass-gap routes, and the H2/H1/BP_loc routes.

- **Existence and Clay chain.** The repaired existence bundle is the eight-leaf set `B_ex = {BALABAN_B1_B3, R47, I2_STRESS, E_WILSON, AN_FRAME, SD_FRAME, WARD_FRAME, SHARP_TIME}`. The graph yields `OS_BASE <- {BALABAN_B1_B3, R47, UV_FEAS}`, then `E1_SCALAR <- {OS_BASE, I2_STRESS, E_WILSON}`, `E1_FRAME <- {E1_SCALAR, SD_FRAME, WARD_FRAME, AN_FRAME}`, `WIGHTMAN_ALL <- {E1_FRAME, SHARP_TIME}`, `EXIST_AXIOMATIC_SU2 <- {WIGHTMAN_ALL}`, and `CLAY_SU2 <- {EXIST_AXIOMATIC_SU2, GAP_TARGET}`. `UV_FEAS` is a proved constructible seed, not an open leaf.
- **Smith E.** `E+` is the one-sided seed: exists admissible `l0` and `K >= 1` with `D_N(h; l0) <= 2/137` for all `N >= K`. `E+-` is the strictly stronger two-sided seed `|D_N(l0)| <= 2/137`; `E+-` implies `E+`, but `E+` does not imply `E+-` (witness `G_r = -1/15`, `D_r = -1`). Routes into `E+`: the direct leaf `E_WILSON`; the one-sided weighted handoff under `(R_w^D)` with a reference value `D_inf(l0) < 2/137`; the two-sided handoff under `(W^D)`; the absolute-log route under `(L_b^D)`, `b > 1`; and the tuned-box transfer through `(B_tun)`, exact side matching, `MAC(2)`, `v4 Theorem 13(a)`, `(P)_s` and the Smith chain.
- **Mass gap.** The spatial-torus floor is `gap >= l0^{-1} log(1/q_opt) > 93/(20000 l0) = 0.00465/l0`, with `C_opt in (681822091741/10^10, 681822091742/10^10)`, `q_opt = (2/137) C_opt in (995360717870137/10^15, 995360717870138/10^15)`, and `465007/10^8 < -log q_opt < 465008/10^8`. The inherited `C_* = 1708/25` floor `log(3425/3416)/l0 > 0.00263119578/l0` stays valid but is non-sharp. The tuned-box absolute floor is `Delta >= L/t0` with `L = (1/2) log(63/32) = 0.338699411795903`. The continuum/QFT-content mass gap additionally needs the existence half, the dyadic side conditions and the O(4)/Wightman regularity inputs.
- **H2/H1/BP_loc.** `H2_DIAG_IR` denotes uniform actual-Wilson `(H2)_diag(C_A, Gamma)` on the diagonal dyadic straight-path block tower. All-beta `(H2)` on `A'` needs the uniform four-block Schur gate `H2_GATE` or the non-path curvature coupling `C_A_CURVATURE_NONPATH`. Derived uniform `BP_loc` has `varpi = min(1/2, 1/C_A)/Gamma`; the sharp zero-coupling margin is `lambda_*(n;0) = 1+2/n` (`2, 5/3, 3/2, 5/4, 9/8` at `n = 2,3,4,8,16`), with anchor count `n^3(n+2)` and overcount `n^2`, and strict upper bound `< 1+2/n` at every positive coupling. Curvature separators are `c_b = (1-b^{-2})^2/4 = 9/64, 225/1024, 3969/16384 < 1/4` with capacity ceilings `9/16, 225/256, 3969/4096`.

## Exact minimal bundles and cut sets

| Consumer terminal | Minimal bundles | Minimal cuts | Shortest cut | Shortest bundle | Missing hypotheses |
|---|---:|---:|---:|---:|---|
| `EXIST_AXIOMATIC_SU2` | 1 | 8 | 1 | 8 | `B_ex` (8 leaves) |
| `CLAY_SU2` | 1 | 8 | 1 | 8 | `B_ex` (Wall-I gap automatic) |
| `CLAY_ALL_G` | 1 | 9 | 1 | 9 | `B_ex` plus `ALL_G_LIFT` |
| `GAP_TARGET` (pure gap predicate) | 7 | 18 | 3 | 1 | seven bundles: `{E_WILSON}`; `{H2_DIAG_IR, FT_W}`; `{BP_LOC_WILSON_TUNING, DEF44_LIMIT, REG_AC}`; `{CUBE_D_ALPHA, DEF44_LIMIT, N_U_RATIO_LOWER}`; `{H2_DIAG_IR, DEF44_LIMIT, REG_AC}`; `{GS2_W_POSTERIOR_MIXING, H2_W_SUMMABLE, DEF44_LIMIT, REG_AC}`; `{LD_WILSON, SC_GIBBS_WILSON, BP_F_WILSON, DEF44_LIMIT, REG_AC}` |
| `GAP_QFT_CONTINUUM` | 1 | 10 | 1 | 10 | **`B_ex` plus `{DYADIC_SIDE, O4_WIGHTMAN}`** (unique) |
| `SMITH_E_PM` | 2 | 2 | 1 | 2 | `{WD_TWOSIDED, ABSDINF_REF_LT}`; `{LBD_LOGTWO, ABSDINF_REF_LT}` |
| `SMITH_E_PLUS` | 5 | 24 | 4 | 1 | `{E_WILSON}`; `{ABSDINF_REF_LT, LBD_LOGTWO}`; `{ABSDINF_REF_LT, WD_TWOSIDED}`; `{DINF_REF_LT, RwD_WEIGHTED}`; `{B_TUN, EXACT_SIDE, MAC2, P_S, SMITH_CHAIN, V4_T13A}` |
| `GAP_SPATIAL` | 5 | 24 | 4 | 1 | same five bundles as `SMITH_E_PLUS` |
| `H2_DIAG_TARGET` | 1 | 1 | 1 | 1 | `{H2_DIAG_IR}` |
| `H2_AP_TARGET` | 2 | 1 | 2 | 1 | `{H2_GATE}`; `{C_A_CURVATURE_NONPATH}` |
| `H1_BP_LOC_TARGET` | 4 | 2 | 4 | 1 | `{H2_DIAG_IR}`; `{H1_ALL_TORI, BP_LOC_UNIFORM_BETA}`; `{BP_LOC_SHIFTED}`; `{BP_LOC_WILSON_TUNING}` |

Two bridge consequences stand out. First, `SMITH_E_PLUS` has the single-leaf bundle `{E_WILSON}`, but closing all five accepted routes requires 24 minimal cuts of shortest size 4. Second, the continuum/QFT-content mass gap collapses to the unique ten-leaf bundle `B_ex` plus `{DYADIC_SIDE, O4_WIGHTMAN}`: because `E_WILSON` lies in `B_ex`, closing the existence pack already triggers the Wall-I gap rule, so no Wall-II leaf is independently required once `B_ex` is closed.

## Certified constants

All constants are checked with exact rational arithmetic and exact rational logarithm enclosures (no floating point enters the certificates):

- `2/137`; `c = 1/8192`; `C_* = 1708/25`; `C_*·2/137 = 3416/3425`; `1 - q = 9/3425`; `delta_1 <= 6832/469225 < 2/137`; `3/274 + 1/274 = 2/137`.
- `log(3425/3416) in (0.002631, 0.002632)`; `93/20000 > 29/6250 > 23/5000 > log(3425/3416)`; `L = (1/2) log(63/32) = 0.338699411795903`.
- `C_opt in (681822091741/10^10, 681822091742/10^10)`; `q_opt in (995360717870137/10^15, 995360717870138/10^15)`; `465007/10^8 < -log q_opt < 465008/10^8`; `-log q_opt > 93/20000`.
- `Phi_*(c) = 2.7942523523224949e-5 < 2/137` (ratio above 522.4); `x_* = 2.7115718183e-3`; `R_* = 5.17079056`; `j = 11`.
- Wall-II: `m_* = 16 varpi/(625 e^2 ell)`, `m_*^{imp} = varpi/(16 e^2 ell) = (625/256) m_*`, `625/256 = 2.44140625`; `q_n = (2+1/n)^4`, `q_1 = 81`, `q_2 = 625/16`; using `e^2 > 7`, `93/(20000 ell) > 1/(32 e^2 ell) >= m_*^{imp} > m_*`.
- H2/H1/BP_loc: `C_A' = (n'+1)/(n'+2) < 1`; `3/(16n')` versus `3/(4n'^4)` ratio `n'^3/4`; `(n'/(n'-1))^3 = 8, 27/8, 64/27`; `c_b = 9/64, 225/1024, 3969/16384 < 1/4`; capacity ceilings `9/16, 225/256, 3969/4096`; legal rates `63/64` and `15/16`; `15 log(5/2) > 2/137`, `3 log 2 > 2/137`.
- Class-extremum context: `A_2 = 1.713115041e-5 < 0.141 delta`, `A_3 = 6.526207878e-9 < 6e-5 delta`, where the exact class-optimal operator is `K_* = mI + (M-m) P_0`.

Withdrawn stale tokens `(1+1/n)^2`, `127/128`, `511/512`, `3/(4n'^4)` are never used.

## Validated atom-direct next-wave opening ledger

The canonical 24-campaign ledger was validated read-only at a pinned frozen hash. It has 24 campaigns, explicit rows `G53-01..G53-24`, all open, **exactly one atom and one structurally falsifiable kill test per campaign**, a `leaf_alias` on all 24 campaigns, and a single-predicate `kill_when` field on all 24. Row kinds are 18 actual-Wilson leaf campaigns, 1 actual-Wilson scope audit, and 5 scoped non-leaf campaigns (all-group lift, structural chain, kinematic exact algebra, external kernel replay, adjacent-dimension transfer). The eight existence leaves and the all-group lift use exact canonical leaf identifiers and map one-to-one onto the unique open bundle and its cuts; nine frontier atoms carry a leaf alias bound by the consumer crosswalk to the E, gap and H2/H1/BP_loc routes; six are explicit non-edges, scope guards or certification atoms. One open recommendation remains: no campaign owns the exact four-block H2 gate atoms (`H2_GATE`, `C_A_CURVATURE_NONPATH`) as a separate atom token, so the H2 gate is tracked only through the `H2_DIAG` campaign's kill-test statement and the consumer crosswalk.

## Scope and verification

- **Actual-Wilson status:** all unconditional actual-Wilson targets remain **OPEN**: `E+`, `E+-`, spatial and continuum mass gap, `(H2)_diag`, all-beta `(H2)` on `A'`, all-tori `(H1)`, uniform positive-beta `BP_loc`, continuum existence, `CLAY_SU2`, `CLAY_ALL_G`. The 72 watched bottleneck slots are a policy count with zero rows closed; no synthesis-only or conditional step is promoted.
- **Deterministic check:** a pure standard-library checker runs 44 checks, all passing, plus 10 corruption controls, all detected: cycle insertion, synthesis-only terminal derivation, label overclaim, bundle tamper, blank kill test, two-atom campaign, ungrounded atom, synthesis-node premise, constant tamper, and unconditional-label promotion.
- **Limit:** the results are exact finite consumer-graph logic, exact rational arithmetic and read-only ledger validation; they prove no actual 4D SU(2) Wilson estimate and change no open row.
- **Revision note:** validation was rebound to the frozen fourth revision of the canonical opening ledger (24 campaigns; canonical existence-leaf identifiers; `leaf_alias` on all 24); the earlier naming erratum on the `SD_FRAME` campaign is resolved and only the H2 four-block-gate ownership recommendation remains open.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
