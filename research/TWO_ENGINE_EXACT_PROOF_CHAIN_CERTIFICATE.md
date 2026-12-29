# Certified two-engine computation for the shortest actual-Wilson proof chain and consumer DAG

## Summary

This report delivers an independent, deterministic, pure-Python-3-standard-library certificate for the finite-graph core of the shortest proof chain toward an actual 4D SU(2) Yang-Mills Wilson theorem. It recomputes every minimal open-leaf bundle family and every minimal cut set of the canonical 41-unique-node / 16-rule proof DAG by two independent engines, reconciles the statement-locked and coarse consumer DAG presentations, certifies the rational/interval constant card, and verifies a deterministic mutation battery proving that corrupted inputs are detected. The certificate records **119 checks passed, 0 failed**. Every actual-Wilson target remains **open**; no existence theorem, mass-gap theorem, or Clay-problem claim is made.

## 1. Canonical proof DAG: exact two-engine enumeration

The canonical graph is freshly encoded as 29 open leaves, 2 available base nodes, and 16 rules producing 11 rule heads. One head, `E_HYP`, is both an open leaf and the one-way head of the rule `E_PLUS -> E_HYP`; hence the number of unique nodes is `29 + 2 + 11 - 1 = 41`. The graph is acyclic (topological sort visits all 41 nodes).

Bundles (minimal sufficient sets of open leaves) are computed by two independent algorithms: (E1) antichain dynamic programming over a topological order, and (E2) global least-fixpoint relaxation with no topological order. Minimal cut sets (minimal sets of open leaves whose removal blocks the target) are also computed by two independent algorithms: (C1) incremental minimal-hitting-set construction, and (C2) exhaustive increasing-size subset enumeration with an explicit subset-minimality test. Both engines agree on every target:

| Target | Bundles | Bundle sizes | Minimal cuts | Cut structure |
|---|---:|---|---:|---|
| `OS_BASE` | 1 | [5] | 5 | 5 singletons |
| `E_PLUS` | 6 | [1,1,1,1,3,5] | 15 | all size 6: four singleton-route leaves + one polymer leaf + one O4 leaf |
| `GAP_SEED` | 6 | [6,6,6,6,8,10] | 20 | 5 OS5 singletons plus 15 `E_PLUS` cuts; 4 shortest 6-leaf bundles |
| `GAP_H2` | 1 | [4] | 4 | 4 singletons |
| `BRIDGE_H2` | 1 | [11] | 11 | 11 singletons |
| `WIGHTMAN_SCALAR` | 7 | [7,7,7,7,7,9,11] | 21 | 6 singletons plus 15 `{E_HYP} ∪ E-cut`; 5 shortest 7-leaf bundles |
| `WIGHTMAN_ALL` | 7 | [11,11,11,11,11,13,15] | 25 | 10 singletons plus 15 `{E_HYP} ∪ E-cut`; 5 shortest 11-leaf bundles |

The shortest open frontiers are therefore: existence plus mass gap = **6 open leaves** `{B5_READING, B6_READING, SMITH_4.5, SMITH_5-11, R47, E_SEED}` (one of four 6-leaf shortest bundles, the others replacing `E_SEED` by `CB0`, `CB1`, or `UPT`); full-field Wightman reconstruction plus gap = **11 open leaves** (five shortest 11-leaf bundles, replacing the existence leaf by `E_HYP`, `E_SEED`, `CB0`, `CB1`, or `UPT`); OS-independent diagonal H2 gap = **4 open leaves** `{H1, H2_DIAG, DEF44_DIAG, REG_Z_AC}`.

Scope and non-circularity checks pass: no target is derivable from base nodes alone; every minimal bundle is nonempty and consists only of open leaves; every open leaf lies on a path to a declared target; `E_PLUS -> E_HYP` is one-way only; and `GAP_H2` has no path to `OS_BASE` or `E_HYP` and is not an ancestor of `WIGHTMAN_ALL`, `WIGHTMAN_SCALAR`, or `GAP_SEED`.

## 2. Statement-locked and coarse consumer graphs

The statement-locked consumer graph has 47 nodes (32 open leaves, 2 available nodes, 13 rule heads) and is acyclic. Its unique minimal open-leaf bundle for `WIGHTMAN_ALL` / `EXIST_AXIOMATIC_SU2` / `CLAY_SU2` has **11 leaves**:

`{B5_READING, B6_READING, SMITH_4_5, SMITH_5_11, R47, E_HYP, I2, SD_FRAME, WARD_FRAME, AN_FRAME, SHARP_TIME}`,

with 11 singleton cuts. `CLAY_ALL_G` adds `ALL_G_LIFT` (12 leaves, 12 cuts). The scalar Wightman bundle has 7 leaves and the frame bundle has 10 leaves. `GAP_TARGET` has 7 minimal bundles (8 raw alternatives, with `{E_HYP, SC_W}` subsumed by `{E_HYP}`) and **30 minimal cuts**, all containing `E_HYP`. `GAP_H2` has 4 leaves and `BRIDGE_H2` has 11 leaves. When `H1` is supplied on the quoted Corollary 166 tower range, `GAP_TARGET` cuts drop from 30 to 18, `GAP_H2` drops to 3 leaves, and `BRIDGE_H2` to 10 leaves.

The coarse consumer graph (one Balaban leaf, `E_HYP` frontier) has 42 nodes and a unique 8-leaf Wightman bundle, 8 cuts, and 30 `GAP_TARGET` cuts. The coarse reproduction using `E_WILSON` likewise yields an 8-leaf bundle and 8 cuts.

Reconciliation tests confirm: the coarse 8-leaf bundle is not sufficient in the statement-locked graph because it omits the four separate Balaban/Smith reading leaves; `E_WILSON` cannot substitute for `E_HYP` in the E_HYP-vocabulary graph; a fixed 11-leaf statement-locked bundle containing the four reading leaves and `E_HYP` derives `CLAY_SU2`; and the older 8-leaf bundle has intersection 2, symmetric difference 12, and Jaccard index 1/7 with the coarse bundle while missing `R47` and all four frame/sharp-time inputs. The canonical graph uses `E_SEED`/`E_HYP` (no `E_WILSON` node); `E_SEED` and the other `E_PLUS` routes are sufficient open-leaf routes to `E_HYP`, while `E_HYP` is the exact frontier node in the statement-locked presentation.

## 3. Exact rational and interval constant card

All decisions use exact rational arithmetic with rational series enclosures (no floating-point comparisons). Certified facts include:

- Smith/existence constants: `C* = 1708/25`, `q = 3416/3425`, `1 - q = 9/3425`, `3/274 + 1/274 = 2/137`, `512/35072 = 2/137`, `512/(2/137) = 35072`. `log(3425/3416)` is enclosed in `(0.002631195, 0.002631196)` and in `(0.0026311957878, 0.0026311957880)`. Rate ordering: `93/20000 > 29/6250 > 23/5000 > log(3425/3416)`.
- Dyadic erratum and repair: `delta_10^max = (25/1708)(3416/3425)^1024 > 1/8192 > delta_11^max = (25/1708)(3416/3425)^2048`, verified by exact integer powers; decimal prefixes `9.8926626483e-4` and `6.6861e-5`.
- Torus thresholds: `1/35072 < 1/8192 < x0 = 13/5000 < x_W1 = 0.002711571818314235 < sigma_W1 = 0.002715251454291`, and `exp(x_W1) - 1` matches `sigma_W1` to better than `1e-12`.
- `Phi_*(13/5000)` is enclosed exactly in `[0.013389842534680, 0.013389842534680]`. The previously quoted rational certificate `0.014300116441340...` is strictly above this value and strictly below `2/137`; it is a valid upper-bound certificate, not an equality value.
- Envelope constants: `C_opt` lies in `(68.1822091741, 68.1822091742)`; `C_exp` lies in `(68.004180688439, 68.004180688440)`; `C_exp < C_opt < C_new = 426149/6250 = 68.18384 < C* = 68.32`, with `C_new - C_opt > 1/625`. `q_exp` lies in `(0.992761761875, 0.992761761876)` and `-log(q_exp) > 0.007264561 > 363/50000 > log(3425/3416)`. Also `1 - q_opt > 463/100000` and `-log(q_opt) > 93/20000`; `1 - q_new = 1976/428125 > 23/5000`.
- UV feasibility: with `R1(beta) = beta(2+beta)` and `R2(beta) = R1(beta)/(1+beta)^2`, `R1(1/7) = 15/49`, `R1(1/10) = 21/100`, `R1(1/100) = 201/10000`, and `R2(1/7) = 15/64`. The witness `A=1, E=0, gamma^2=15/343` gives `D' gamma^2 = 45/686 > R1(1/100)` and is feasible at beta `1/7` and `1/10`; the two-bound witness `A=1, E=9, gamma^2 = 10/637` gives `D' gamma^2 = 15/49` but `2E gamma^2 = 180/637 > 15/64`.
- H2 ceilings: `varpi = min(1/2, 1/C_A)/Gamma <= 1/2` on a rational grid with `Gamma >= 1`, with equality iff `C_A <= 2` and `Gamma = 1`. If `Gamma < 1` were admitted, the ceiling would fail (e.g., `C_A <= 2`, `Gamma = 1/2` gives `varpi = 1`). Numerically certified ceilings: `0.0017322 < 8/(625 e^2) < 0.0017323` and `0.0042292 < 1/(32 e^2) < 0.0042293`; ratio `625/256 = 2.44140625`; matched-length dominance `1/(32 e^2) > (8/5) log(3425/3416)`.
- Separators: `15 log 2` in `(10.39, 10.40)`, `45 log 2 > 30 > 2/137`, `5/2 < exp(128/137) < 3`, and `15*(128/137) - 14 = 2/137`.
- C14 data: block count `N_P(n) = 6 n^2 (n+1)^2`, `N_P(1) = 24`, `N_P(n) <= 24 n^4`, `142 = 1+21+120`, `780 = 20+360+400`; for `kappa` in `[n, n+1)`, the minimal prefix is `{0,4,...,5+n}`, worst channel `d = 6+n`, and `sigma_worst = 1 + kappa - n` in `[1,2)`.
- Finite-dimensional class test at beta = 1: `c = 1/8192`, `delta = e^c - 1` in `(1.220777e-4, 1.220778e-4)`, `r_1 = I_2(1)/I_1(1)` in `(0.24019, 0.24020)`, `r_3 < r_2 < r_1 < 1`; `A_1 > delta`, `A_2 < delta` with `A_2/delta < 0.141`, and `A_3 < delta` with `A_3/delta < 6e-5`; the invariant lower bound `e^{-6}Q_1 > delta` and `e^{-12}Q_2` in `(1.19e-6, 1.195e-6)`; exact attainment of the class extremum for `T = 1, 2, 3` on a rational 3x3 spectrum. These are class-scope finite-dimensional statements, not bounds on the actual Wilson operator.

## 4. Corruption controls and reproducibility

The mutation battery checks that corrupted inputs fail. Detected canonical mutations include: dropped rules (`R_OS`, `R_GAP_H2`, `R_EHYP`), deleted open-leaf premises (`R47`, `O4c`, `SHARP_TIME`), promotion of an open leaf to an available base node, demotion of a base node to an open leaf, removal of the `E_HYP` open-leaf alternative, added shortcuts (`E_HYP -> GAP_H2`, `E_SEED -> GAP_H2`, `{R47, BAL_PRINT} -> OS_BASE`), a backward cycle `E_HYP -> E_PLUS`, a self-loop, and 27 of 27 deterministic random open-leaf premise deletions (seed 409). Consumer mutations detected include vocabulary substitution `E_HYP -> E_WILSON`, dropped Balaban reading leaf, unsupported H1 supply, direct shortcuts to `GAP_H2` or `CLAY_SU2`, demotion of the constructible feasibility node, deleted rule, and backward `GAP_TARGET -> OS_BASE`. Constant corruptions detected include `q >= 1`, flipped dyadic inequality, corrupted `R1`, flipped feasibility witness, `C_new > C*`, `q_exp` failing the cubic gap bound, a `Phi` certificate below the true value, an invalid ceiling, a false `varpi` equality, and an out-of-range `C_opt` bracket. Clean controls pass, and base-premise deletion is noted as frontier-inert but still detected by the rule-set lock.

The certificate is deterministic and prints SHA-256 digests of the read-only source artifacts it cross-checks. Running `two_engine_certificate.py` reproduces `SUMMARY: PASS=119 FAIL=0 TOTAL=119`.

## 5. Qualifications and scope

- The canonical graph has 11 rule heads, not 10: `E_HYP` is both an open leaf and a one-way rule head, giving 41 unique nodes as `29 + 2 + 11 - 1`.
- The shortest 6-leaf existence-plus-gap, 7-leaf scalar Wightman, and 11-leaf all-field Wightman bundles are each representatives of exact families of 4, 5, and 5 shortest bundles respectively; `E_SEED` is one representative among `E_HYP`, `E_SEED`, `CB0`, `CB1`, and `UPT`.
- `Phi_*(13/5000)` equals approximately `0.013389842534680`, not `0.014300116441340...`; the latter is a strict rational upper bound below `2/137`.
- The `varpi <= 1/2` ceiling requires the normalization `Gamma >= 1`.
- All actual 4D SU(2) Wilson targets remain **open**. This work certifies finite graph algebra, exact rational/interval arithmetic, and reproducibility only; it does not prove or refute existence, mass gap, or the Clay problem.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
