# Global proof DAG update for the shortest 4D SU(2) Wilson proof chain: current refresh

**Scope.** Exact finite AND-OR graph algebra, source-locked leaf accounting, and exact rational/boolean arithmetic only. No actual four-dimensional SU(2) Wilson estimate, existence theorem, mass gap, or Clay Millennium statement is proved or refuted; every actual-Wilson input leaf remains `OPEN`.

## 1. Updated global graph

The previous canonical 41-node / 16-rule graph (29 open leaves, 2 base nodes, 10 other derived nodes) is embedded in the 65-node unified consumer graph (44 open leaves, 2 base nodes, 20 rule heads, 37 rule alternatives), which combines the canonical energy-route menu with the statement-locked gap vocabulary. The updated graph is acyclic; exact monotone bundle enumeration with an independent monotone closure evaluator and Berge minimal hitting-set enumeration gives:

| Target | Minimal bundles | Bundle sizes | Minimal cuts | Min cut size |
|---|---:|---|---:|---:|
| `OS_BASE` (canonical cut) | 1 | `[5]` | 5 | 1 |
| `GAP_SEED` (OS + gap) | 6 | `[6,6,6,6,8,10]` | 20 | 1 |
| `GAP_H2` (Wall-II) | 1 | `[4]` | 4 | 1 |
| `BRIDGE_H2` | 1 | `[11]` | 11 | 1 |
| `WIGHTMAN_ALL` (literal sharp-time) | 7 | `[11,11,11,11,11,13,15]` | 25 | 1 |
| `CLAY_SU2` (unified) | 7 | `[11,11,11,11,11,13,15]` | 25 | 1 |
| `CLAY_ALL_G` (unified) | 7 | `[12,12,12,12,12,14,16]` | 26 | 1 |
| Sharp-time-split standard (`WIGHTMAN_STD`) | 7 | `[10,10,10,10,10,12,14]` | 24 | 1 |
| Composed split + SD-drop standard | 7 | `[9,9,9,9,9,11,13]` | 23 | 1 |
| Split contact (`WIGHTMAN_EXT`) | 7 | `[11,11,11,11,11,13,15]` | 25 | 1 |
| Split operator (`WIGHTMAN_OP`) | 7 | `[12,12,12,12,12,14,16]` | 26 | 1 |
| Literal Smith scope (`E1_ALL`) | 7 | `[12,12,12,12,12,14,16]` | 26 | 1 |
| Strict printed-package reading-gap `WIGHTMAN_ALL` | 7 | `[15,15,15,15,15,17,19]` | 29 | 1 |

Every bundle is sufficient and deletion-minimal; every cut is blocking and inclusion-minimal. The unified graph also reproduces `GAP_TARGET` 13 bundles / 450 cuts (minimum blocking cut size 9), `OS_PLUS_GAP` 13 bundles / 455 cuts (shortest 6 leaves, five tied), and `GAP_WALL2` 6 bundles `[2,3,3,4,4,5]` / 30 cuts.

## 2. Shortest frontiers (all leaves OPEN)

- **OS base cut (5 leaves, canonical):** `{B5_READING, B6_READING, SMITH_4.5, SMITH_5-11, R47}`; `BAL_PRINT` is treated as imported printed input and `UV_FEAS_ETA` as constructible. On the coarse one-leaf Balaban vocabulary the bare-torus continuum-existence frontier is `{BALABAN_B1_B3, R47}`.
- **Shortest OS + gap chain (6 leaves):** OS5 plus one one-leaf energy route `E_SEED`, `CB0`, `CB1`, or `UPT`; four tied shortest bundles.
- **Wall-II gap (4 leaves):** `{H1, H2_DIAG, DEF44_DIAG, REG_Z_AC}`; bridge to H2 uses 11 leaves (OS5 + Wall-II + `FB, RB`).
- **Standard all-field Wightman chain after the sharp-time separation:** 10 leaves in five tied bundles (OS5 + `I2` + `AN_FRAME, SD_FRAME, WARD_FRAME` + one one-leaf energy route), 24 cuts; the old `SHARP_TIME` leaf is excluded. Dropping the proof-unused `SD_FRAME` (given Ward + annulus hypotheses) gives a composed 9-leaf standard chain, 23 cuts (coarse composed bundle `B_6` of 6 leaves).
- **Contact and operator readings:** adding `CONTACT_EXT` raises the standard chain to 11 leaves (25 cuts); adding both `CONTACT_EXT` and `SHARP_TIME_OP` gives 12 leaves (26 cuts).
- **Literal Smith scope:** full-dictionary covariance splits into `E1_DER` and `E1_CONT`; the canonical literal standard chain is 12 leaves (26 cuts), and the coarse literal bundle is 9 leaves `B_7 + {E1_DER, E1_CONT}`.
- **Strict printed-package Balaban frontier:** the strict printed-package reading-gap analysis adds `L_ADD, L_F1, L_RESERVE, L_B6b` to the Balaban reading leaves; `L_ADD` (the added-family extension not printed in the cited statement) is the primary strict-scope witness; the strict 9-leaf `OS_BASE` bundle and 15-leaf shortest `WIGHTMAN_ALL_STRICT` frontier remain open reading-level leaves.
- **Global Clay extension:** unified `CLAY_SU2` has 6/7 bundles of sizes `[11x5,13,15]` and 25 cuts; adding `ALL_G_LIFT` gives `[12x5,14,16]` and 26 cuts. `ALL_G_LIFT` has no derivation edge into any SU(2) leaf.

## 3. Wave refresh: source-locked deltas and scope audit

The live wave corpus was hashed and scanned with full coverage (163 reports at the snapshot; manifest with per-report hashes, labels and snippets). Forty-six curated, anchor-verified deltas were recorded: 19 route-kill findings and 27 open-status/reduction/card entries. Among the structural findings:

- Exact finite-box equivalence cluster for the open Wall-I defect: `E` is equivalent to the four-torus reverse-purity inequality `(M0)`, the single-cubic-torus excited-trace bound `(B_*(x))` for every fixed threshold `x` in `(0, x_*]` (`x_* = 0.002711571818314...`), and the finite-volume confinement package on a dyadic dilation. The implications are proved from quoted inputs; `E =>` spectral/OS mass gap is conditional on the existence/reconstruction package, while mass-gap `=> E` is open and fails in reflection-positive model classes. The equivalents are not strictly easier than `E`.
- Moving principal-box trace bound: `(B_tun) <=> (FL_princ) <=> (FL_shell)`, with unique open leaf `(FL_shell)`; moving-box contraction and spectral-transfer programs hit exact class-only obstructions.
- The target `(P)/(M0)` in the box-datum form is the same open Wall-I leaf as `E` up to fixed box factors.
- The fixed-spacing thermodynamic limit separates into a classical compactness/reflection-positivity part (proved) and a neutral-sector uniform transfer-gap plus uniqueness input (open); the continuum Wightman step needs the separate open existence chain.
- Route kills in polymer, stochastic-localization, functional-inequality, character-expansion, loop-equation, transfer-spectrum and representation-theory routes remain method/class obstructions; none closes a campaign or a leaf. All-G verbatim/uniform-constant lifts fail for other compact simple groups; the remaining per-group analytic inputs are open.

No scanned report closes, refutes, or newly derives any actual-Wilson leaf of the canonical, unified, sharp-time-split, literal-Smith or strict-Balaban graphs. All collected leaf tokens remain `OPEN`.

## 4. Reproducibility and verdict

A deterministic pure-stdlib script reproduces the canonical graph table, the coarse repaired graph, the unified graph table, the sharp-time-split variants, the proof-minimized SD-drop variants, the literal Smith and strict Balaban variants, and the wave scan/delta audit: 115 PASS / 0 FAIL. Labels: graph algebra and exact leaf accounting `PROVED`; consumer implications `PROVED-CONDITIONAL` on named open leaves; method/route obstructions `ROUTE-KILLED` (method scope, no leaf promotion); every actual 4D SU(2) Wilson leaf, existence theorem, mass gap, and Clay target `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
