# Consumer-DAG bridge for the C11 renormalization chain: exact missing-input bundles, constants, and a no-path theorem

## Integrator card

- **Exact claims/labels:**
  1. **Baseline fidelity and invariance (`PROVED`, finite graph theorem).** The 56-node AND-OR consumer hypergraph (26 OPEN leaves, 21 accepted nodes, 9 derived targets, 16 rules) is reproduced exactly: acyclic, 7 inclusion-minimal gap bundles, 1 defect-route bundle `{E}`, 6 diagonal-route bundles, unique 8-leaf existence pack, 7 theorem-target bundles, and 18 / 26 minimal cut sets for the gap / full theorem targets. Adding a 31-node C11 refinement layer (12 OPEN leaves, 3 accepted nodes, 16 derived nodes, 18 rules; extended graph 87 nodes, 34 rules) is acyclic, leaves every baseline bundle and cut set identical, and creates no path from any C11 node to any gap, existence, or full-theorem target.
  2. **C11 refinement frontier (`PROVED`, finite graph theorem).** Conditional on the C11 layer, the tuning target has exactly two inclusion-minimal missing-input bundles of size 7: the containment bundle using the single scalar leaf `M<=` and the two-sided-window bundle using `M0`; the literal `(E1)` node adds the transient-centering leaf `(T)` for size 8. The tuning target has exactly 7 minimal cut sets: six shared singleton leaves plus `{M0, M<=}`. Every missing actual-Wilson hypothesis is named on its edge.
  3. **Errata and constant propagation (`PROVED`, exact algebra/arithmetic).** The corrected residual logic (single scalar equation `Delta0 + Delta_fb = 0`, not `(R1) and (R3)`) is used in the graph; a 9-row sign truth table gives 3 equality rows against 1 row for `(R1) and (R3)`. The dyadic coverage repair (`delta_10^max > 1/8192 > delta_11^max`, level 11 required) and the rate-currency correction (retired fallbacks `1/16` and `3/16` strictly below the ceiling `1/4` at `kappa0=delta0=1`) are propagated as consumer facts. All edge constants are recomputed exactly in 60-digit Decimal and Fraction arithmetic.
  4. **Consumer verdict (`PROVED-CONDITIONAL` bridge; actual-Wilson roots `OPEN`).** The C11 conditional chain supplies only normal-form containment/window (`T1/T2`, and `T3` with `(T)`); it supplies no route to the defect gate `E`, the diagonal gate `(H2)_diag`, the existence pack, the mass gap, or the full theorem. Finite and local model values (single-plaquette coefficients, pinned 2x2 determinant straddle, compensation witnesses) are model-class only and reach no actual-Wilson target. No actual 4D SU(2) Wilson statement is promoted.
- **Scope:** Exact finite hypergraph logic, exact rational/Decimal arithmetic, conditional implication packaging, and model-class boundary witnesses only. Every actual-Wilson target remains `OPEN`.
- **Constants:** `c_G=11/(3 pi^2)=0.3715110066885718...`; `c_*=17/(3 pi^4)=0.0581738994432112...`; `gamma2=51/121`; `A_L(13)=0.952906917895...`, `B_L(13)=0.149213105997...` with `149/1000 < B_L(13) < 3/20`; `B_L/A_L=17/(11 pi^2)=c_G gamma2`; `M(a)=4a+8`, `M(3)=20`; 23 pairings (`1+3+1+3+15`), 463 monomials (`4+27+9+48+375`), 2183 error pairs; `C_*=1708/25`, `D*=2/137`, `q=C_* D*=3416/3425`, `1-q=9/3425`, `log(3425/3416)=0.002631195787...`; `x_*=0.002711571818...`, `x0=13/5000`, `512/35072=2/137`, `delta_10^max=9.8926626483e-4 > 1/8192 > delta_11^max=6.6861213784e-5`; diagonal constants `varpi=min(1/2,1/C_A)/Gamma`, `m_*^imp=varpi/(16 e^2 ell)`, `m_*=16 varpi/(625 e^2 ell)`, ratio `625/256=2.44140625`; C11 model constants `c_2^pure=1507/6144`, `L=-167/384`, `Q=1/8`, `c_2(1/4)=887/6144`, `c_2(1)=-397/6144`, `c_2(7/2)=521/2048`, `||F||_inf=5/8`, `ell((I-F)^-1)=400/529`; retired rate fallbacks `1/16`, `3/16`, ceiling `1/4`.
- **Files:** `REPORT.md`; `consumer_dag_checks.py` (pure Python 3 stdlib, deterministic, no network, no file reads); `consumer_dag_checks.log` (`SUMMARY PASS=46 FAIL=0 TOTAL=46`).
- **One-line public summary:** Inserting the C11 renormalization-chain refinement into the 56-node AND-OR gap and existence consumer graph leaves every baseline missing-input bundle and cut set unchanged, shows the chain feeds only a conditional tuning target with two 7-leaf missing-input bundles and seven minimal cuts, and keeps every actual-Wilson and full-theorem target strictly open.
- **Opening exploited:** Predecessor consumer-DAG cut theorem for the two mass-gap routes and constructive existence; terminal consumer contracts and dyadic-threshold erratum; scope-typed C11 theorem sheet and constant-currency ruling; corrected residual logic and pinned single-plaquette/Gaussian-determinant cancellation locus; accepted Wick, row-sum, contraction and determinant model constants.
- **Ledger item moved:** C11-L8 bridge to C10/C12/C13/C14/E and the global consumer DAGs: from unmapped `OPEN` to a certified refinement substitution with exact frontiers, minimal missing-input bundles, cut sets, constants, errata propagation, and a no-path certificate to gap, existence, and full-theorem targets. Actual-Wilson inputs remain `OPEN`.

---

## 1. Opening exploited to result

The predecessor consumer graph encodes the two mass-gap routes (defect `E` and diagonal `(H2)_diag`) and the constructive-existence pack as a 56-node AND-OR hypergraph: 26 OPEN leaves, 21 accepted nodes, 9 derived targets, 16 rules. Its published output is 7 minimal gap bundles, one defect bundle `{E}`, 6 diagonal bundles, one 8-leaf existence pack, 7 full-theorem bundles, and 18 / 26 minimal cut sets. It does not contain the C11 renormalization chain, so C11's conditional `(O4c)`/normal-form outputs have no exact consumer placement in that graph.

C11 has since produced: (i) a scope-typed conditional chain from printed RG inputs and complex-`B` holomorphy to `(O4c)`, the row-sum remainder `M=20`, and the normal form `T1/T2/T3`; (ii) a corrected residual logic in which `B_eff = B_L` is the single scalar equation `Delta0 + Delta_fb = 0`, not the conjunction `(R1) and (R3)`; (iii) exact finite/local model values for the single-plaquette coefficients, the pinned 2x2 determinant straddle, and the pinned cancellation locus; (iv) an erratum repair at dyadic level 11 for the `1/8192` coverage claim; and (v) a currency update replacing stale `kappa_V` fallbacks by the sharp ceiling `min(kappa0, delta0/4)`.

This report integrates C11 as a refinement layer in the full AND-OR graph, recomputes every frontier/bundle/cut exactly, verifies that baseline targets are unchanged, and certifies no path from C11 to gap, existence, or full-theorem targets.

## 2. Graph construction and baseline fidelity

Nodes are partitioned into OPEN leaves (actual-Wilson or unproved inputs), accepted nodes (proved algebra, finite checks, or quoted inputs), and derived nodes (AND-OR targets). A rule is an AND implication `inputs -> out`; multiple rules with the same output are OR alternatives. Bundles are inclusion-minimal sets of OPEN leaves sufficient to derive a target (accepted nodes are free). Cuts are inclusion-minimal sets of OPEN leaves meeting every bundle.

Baseline reproduction in `consumer_dag_checks.py` (sections A and B):

| Item | Expected | Certified |
|---|---:|---:|
| OPEN leaves / accepted / derived / total | 26 / 21 / 9 / 56 | 26 / 21 / 9 / 56 |
| Rules / support edges / acyclic toposort | 16 / 34 / 56 | 16 / 34 / 56 |
| Gap target minimal bundles | 7 | 7 |
| Defect-route bundles | 1 (`{E}`) | 1 (`{E}`) |
| Diagonal-route bundles | 6 | 6 |
| Existence-pack leaves | 8 | 8 |
| Full-theorem bundles | 7 | 7 |
| Gap / full-theorem minimal cut sets | 18 / 26 | 18 / 26 |

The unique existence pack is `{BALABAN_B1_B3, I1_OPE, I2_STRESS, SP_BRIDGE, E1_O4_COV, E4_CLUSTERING, WIGHTMAN_FIELDS, STRESS_TENSOR}`. The gap bundles are the 1 defect bundle, 5 diagonal-route bundles, and 1 cross-route bundle; the full-theorem target is the existence pack union each gap bundle (7 bundles, 26 cuts).

## 3. C11 refinement layer: exact structure, bundles, cuts, and no-path theorem

The C11 layer adds 31 nodes: 12 OPEN leaves (`C11_COMPLEX_B`, `C11_READINGS_B5P`, `C11_SI_PLUS`, `C11_CONTRACTION`, `C11_TAIL_LINEAR`, `C11_MATCH_M0`, `C11_MATCH_LE`, `C11_T_CENTER`, `C11_L6_ACTUAL`, and three sufficient-split-only leaves `C11_R1`, `C11_R3_EQ`, `C11_R3_LE`), 3 accepted nodes (`C11_WICK`, `C11_ROWSUM_15D`, `C11_MODEL_COEFFS`), and 16 derived nodes, with 18 rules. The extended graph has 87 nodes (38 OPEN, 24 accepted, 25 derived), 34 rules, and is acyclic.

Core edges (all AND unless marked OR):

- `C11_LOC2_STAR <- BALABAN_B1_B3 + C11_COMPLEX_B + C11_READINGS_B5P + C11_WICK`.
- `C11_O4C <- C11_LOC2_STAR + C11_WICK`; `C11_C2_LOC <- C11_LOC2_STAR`; `C11_M20 <- C11_O4C + C11_ROWSUM_15D`.
- `C11_VINF <- C11_TAIL_LINEAR + C11_CONTRACTION`; `C11_BEFF_ID <- C11_VINF + C11_C2_LOC`.
- `C11_BEFF_LE <- C11_BEFF_ID + C11_MATCH_LE`; `C11_BEFF_EQ <- C11_BEFF_ID + C11_MATCH_M0`.
- `C11_LMIN_LE <- C11_O4C + C11_M20 + C11_SI_PLUS + C11_BEFF_LE`; `C11_LMIN_EQ` likewise with `C11_BEFF_EQ`.
- `C11_CFN_LE <- C11_LMIN_LE`; `C11_CFN_EQ <- C11_LMIN_EQ`.
- `C11_T1_CONTAIN <- C11_CFN_LE`; `C11_T2_WINDOW <- C11_CFN_EQ`; `C11_T3_E1 <- C11_T2_WINDOW + C11_T_CENTER`.
- `C11_TUNING_TARGET <- C11_T1_CONTAIN` OR `C11_T2_WINDOW` OR `C11_T3_E1`.

Exact C11 bundles and cuts (section C):

| Target | Minimal bundles (OPEN leaves) | Count | Minimal cuts |
|---|---|---:|---:|
| `C11_LOC2_STAR` | `{BALABAN_B1_B3, C11_COMPLEX_B, C11_READINGS_B5P}` | 1 | 3 singletons |
| `C11_BEFF_ID` | above + `{C11_TAIL_LINEAR, C11_CONTRACTION}` | 1 | 5 singletons |
| `C11_T1_CONTAIN` | `{BALABAN_B1_B3, C11_COMPLEX_B, C11_READINGS_B5P, C11_SI_PLUS, C11_CONTRACTION, C11_TAIL_LINEAR, C11_MATCH_LE}` | 1 | 7 singletons |
| `C11_T2_WINDOW` | same with `C11_MATCH_M0` instead of `C11_MATCH_LE` | 1 | 7 singletons |
| `C11_T3_E1` | T2 bundle + `C11_T_CENTER` | 1 (size 8) | 8 singletons |
| `C11_TUNING_TARGET` | T1 bundle OR T2 bundle (T3 is a superset of T2 and not minimal) | 2 | 7: six shared single leaves plus `{C11_MATCH_LE, C11_MATCH_M0}` |

`C11_R1`, `C11_R3_EQ`, `C11_R3_LE` are isolated sufficient-split leaves: no minimal C11 bundle requires them. The `C11_L6_ACTUAL` leaf (actual 4D pinned determinant value) is isolated and receives no edge from `C11_MODEL_COEFFS`.

**No-path theorem (`PROVED`, finite graph enumeration).** After adding the C11 layer: (i) every baseline bundle and cut set is identical; (ii) no C11 node reaches `WALL_I_GAP`, `WALL_II_BP_DIAG`, `WALL_II_GAP`, `H2_DIAG_VIA_XAVG`, `GAP_TARGET`, `SCHWINGER_SUBSEQ`, `EXIST_AXIOMATIC_SU2`, `CLAY_SU2`, `CLAY_ALL_G`, or `C11_L6_ACTUAL`; (iii) `BALABAN_B1_B3` reaches both `SCHWINGER_SUBSEQ` and `C11_TUNING_TARGET` but not `GAP_TARGET`; (iv) `C11_O4C` does not reach `C11_BEFF_ID`, `C11_BEFF_EQ`, or `C11_BEFF_LE`; only the `C11_C2_LOC` branch feeds `C11_BEFF_ID`.

## 4. Consumer edge map: accepted C11 result -> node -> exact constants -> missing hypotheses

| C11 accepted result (label) | Consumer node / edge | Exact constants / content | Missing actual-Wilson hypotheses (all OPEN) | Consumer status |
|---|---|---|---|---|
| Complex-`B` holomorphy from printed RG2 Lemmas 1-2 (`PROVED-CONDITIONAL`, OCR reading; print-only OPEN) | `C11_COMPLEX_B -> C11_LOC2_STAR` | printed domain `{|B|<epsilon_1 g_k^-1}`; strict page-image lock at `(A1-C)` | page-image/line lock of RG2 Lemmas 1-2 | `OPEN` at print lock |
| Printed (B1)-(B3)(d), (B5') plus readings (W),(H),(A),(TL) (`PROVED-CONDITIONAL` on named readings) | `BALABAN_B1_B3 + C11_READINGS_B5P -> C11_LOC2_STAR` | first failing clause `(A)` printed-family extension absent; `(W),(H),(TL)` readings | `(B5')` and `(W),(H),(A),(TL)` line-by-line | `OPEN` |
| `(LOC2*) => (O4c)` with kernel bound and torus comparison (`PROVED-CONDITIONAL`) | `C11_LOC2_STAR -> C11_O4C`, `C11_LOC2_STAR -> C11_C2_LOC` | polynomial prefactor `c2|B|^2 S4(delta0/2)^2 + c4|B|^4 S4(delta0/4)^4 + c6|B|^6 S4(delta0/6)^6`; pure exponential at every `delta<delta0`; torus rate `kappa<min(kappa0,delta0/4)`, ceiling sharp not attained; retired fallbacks `min(kappa0/2,3delta0/16)` and `min(kappa0/2,delta0/16)` valid only as conservative | `(LOC2*)` uniform-in-background and all printed inputs | `PROVED-CONDITIONAL`; actual `(O4c)` `OPEN` |
| Wick/tree localization, row-sum and `M=20` (`PROVED` algebra/combinatorics) | `C11_WICK`, `C11_ROWSUM_15D -> C11_M20` | 23 pairings `1+3+1+3+15`; 463 monomials `4+27+9+48+375`; 271 Wick-weighted; 2183 error pairs; `p0=24` sharp; row-sum `|z2|<=15 A0^5 D`, `|F2|<=30 A0^5 D`; `M(a)=4a+8`, `M(3)=20` | none (algebra/combinatorics); no actual-Wilson closure by itself | `PROVED` |
| Linear-source tail plus capacity contraction/weighted Dini (`PROVED-CONDITIONAL`) | `C11_TAIL_LINEAR + C11_CONTRACTION -> C11_VINF` | `V_inf=(I-M_0)^-1 R_G`; no visible `+1`/Jordan mode | actual `M_0, R_G`, linear-source tail; capacity contraction or weighted-Dini decay (and fixed-F contraction where used) | `OPEN` |
| Exact residual `B_eff-B_L = (c2^0-B_L)+L(V_inf)+Q(V_inf,V_inf)` with corrected scalar matching (`PROVED` algebra; residual-logic erratum) | `C11_VINF + C11_C2_LOC -> C11_BEFF_ID -> C11_BEFF_LE/CE` | `Delta0=c2^0-B_L`, `Delta_fb=L(V_inf)+Q(V_inf,V_inf)`, `B_eff-B_L=Delta0+Delta_fb`; equality iff `M0: Delta0+Delta_fb=0`; containment iff `M<=: Delta0+Delta_fb<=0`; `(R1)&(R3)` is sufficient but not necessary | single scalar `C11_MATCH_M0` or `C11_MATCH_LE`; sufficient-only split `C11_R1` (`c2^0=B_L`) and `C11_R3_EQ/LE` | residual algebra `PROVED`; actual matching `OPEN` |
| Step homogeneity `(SI+)` and CFN normal form (`PROVED-CONDITIONAL`) | `C11_SI_PLUS + C11_O4C + C11_M20 + C11_BEFF_* -> C11_LMIN_* -> C11_CFN_* -> C11_T1/T2/T3` | remainder `|e_k| <= C v_k^-2 (1+log v_k)^20`; `B_eff<,=,>B_L` gives containment / two-sided window / exit; literal `(E1)` additionally needs `(T)` | actual `(SI+)`/`(SI+_as)`, actual `(T)` transient centering for T3; `B_eff` branch matching | `PROVED-CONDITIONAL`; actual `OPEN` |
| Single-plaquette and pinned 2x2 determinant model values (`PROVED` finite/local model; `COUNTEREXAMPLE` model class) | `C11_MODEL_COEFFS`; isolated `C11_L6_ACTUAL` | `c2(tau)=1507/6144-(167/384)tau+(1/8)tau^2`; `c2(1/4)=887/6144 < 149/1000 < B_L(13) < 3/20 < 521/2048=c2(7/2)`; `||F||_inf=5/8`; `ell((I-F)^-1)=400/529`; two pinned cancellation roots in `(0,1/4)` and `(1,7/2)` | actual 4D pinned Balaban determinant value | model only; actual `OPEN` |

**Consumer placement summary.**

| Downstream target | Entry from C11? | Exact frontier / constant | Verdict |
|---|---|---|---|
| Defect route gap (`WALL_I_GAP`, `GAP_TARGET`) | No | unique cut `{E_WILSON}`; `E => gap >= ell0^-1 log(3425/3416)`; `q=3416/3425`; alternative trace threshold `x_*=0.002711571818...`, `1/35072` linear sufficient threshold | unchanged; `OPEN` |
| Diagonal route gap (`WALL_II_GAP`, `GAP_TARGET`) | No | cut `{H1, H2_DIAG_IR, DEF44_LIMIT, REG_AC}`; `varpi=min(1/2,1/C_A)/Gamma`; `m_*^imp=varpi/(16 e^2 ell)`; old `m_*=16 varpi/(625 e^2 ell)`; ratio `625/256` | unchanged; `OPEN` |
| Constructive existence (`EXIST_AXIOMATIC_SU2`) | Only shared `BALABAN_B1_B3`; no C11 node reaches it | unique 8-leaf pack | unchanged; `OPEN` |
| Full theorem (`CLAY_SU2`, `CLAY_ALL_G`) | No | 7 bundles, 26 cuts (SU(2)); 7 bundles with `ALL_G_LIFT` | unchanged; `OPEN` |
| C11 tuning normal form (`C11_TUNING_TARGET`) | Yes, conditional only | 2 bundles of 7 leaves; 7 cuts; `M=20`, `C_*`, `q`, `B_L` constants | new conditional consumer target; no edge to gap/existence |

## 5. Exact constants, errata propagation, and model-class boundary

All arithmetic checks D1-D17 in `consumer_dag_checks.py` pass with 60-digit Decimal and exact Fraction arithmetic:

- **C11 and matching constants:** `gamma2=51/121`, `c_G=11/(3 pi^2)`, `c_*=17/(3 pi^4)`, `c_G^2 gamma2 = c_*`; `A_L(13), B_L(13)` brackets; `149/1000 < B_L(13) < 3/20`; `B_L/A_L = 17/(11 pi^2) = c_G gamma2`; row-sum counts 23/463/2183; `M(3)=20`, `M(6)=32`; row-sum coefficient sum `15+15=30`.
- **Defect route:** `C_*=1708/25`, `D*=2/137`, `q=3416/3425`, `1-q=9/3425`, `1/C_*=25/1708`, `log(3425/3416)=0.002631195787...` in `[0.002631195, 0.002631196]`; one-cutoff split `3/274+1/274=2/137`; spectator `15 log 2=10.397207... > 2/137`; `x0=13/5000 < x_*=0.002711571818...`; `512/35072=2/137`; `x_*/(1/8192)>22`.
- **Dyadic erratum repair:** exact Fraction powers give `delta_10^max = (25/1708)(3416/3425)^1024 = 9.8926626483e-4 > 1/8192 = 1.220703125e-4`, while `delta_11^max = (25/1708)(3416/3425)^2048 = 6.6861213784e-5 < 1/8192`. Level 11 is the correct cover for the `1/8192` threshold; the `x_*` and `x0` equivalences are unaffected.
- **Diagonal route:** `m_*^imp/m_* = 625/256 = 2.44140625`; `(16/625)(625/256)=1/16`; quoted domain nonempty at `k=12, n0=2`: `log 8=2.079 < 2^12/(17*12)=20.078`.
- **C11 model constants (model class only):** exact `c2(1/4)=887/6144`, `c2(1)=-397/6144`, `c2(7/2)=521/2048`; `||F||_inf=5/8`; `ell((I-F)^-1)=400/529`; rational discriminant lower bound `>0.1409 >0`; sign sequence `+,-,-,+` at `0,1/4,1,7/2` brackets one root in `(0,1/4)` and one in `(1,7/2)`. These are finite/local model facts, not actual 4D Wilson inputs.
- **Rate currency:** at `kappa0=delta0=1` the retired fallback is `1/16`, the prior value is `3/16`, and the sharp ceiling is `1/4`; `3/16 < 1/4` and `1/16 < 3/16`, so the fallbacks remain valid conservative rates only.
- **Corrected residual logic:** over sign states `Delta0, Delta_fb in {-1,0,1}`, the scalar equality `M0` holds in 3 of 9 rows (`(-1,+1),(0,0),(+1,-1)`) while `(R1)&(R3)` holds in only 1 of 9. The implication `(R1)&(R3) => M0` is strict; the split is not necessary. The main DAG therefore uses `M0`/`M<=` as the minimal missing leaves and keeps `R1,R3` isolated as sufficient-only leaves.

## 6. Certified checks and tamper controls

`python3 consumer_dag_checks.py` writes `consumer_dag_checks.log` with `SUMMARY PASS=46 FAIL=0 TOTAL=46` (sections A-D, 42 PASS; tamper controls E, 4 PASS). Controls: (E1) injecting a forbidden `C11_O4C -> WALL_I_GAP` edge is detected by the no-leak check; (E2) corrupting `q` to `3415/3425` fails the exact `q` check; (E3) a fabricated rate `1/5` is rejected against `3/16 < 1/4`; (E4) dropping the `C11_R_T3` rule makes `C11_T3_E1` underivable and is detected. The script is pure standard library, deterministic, reads no files, and uses no network.

## 7. Sources, credits, and limits

- Predecessor consumer graph and exact cut theorem: internal read-only accepted map, used with credit; no external files copied.
- Consumer-DAG corrections and terminal contracts: predecessor existence/UV-OS bridge reports, used read-only with credit; the dyadic `delta_10^max > 1/8192` erratum and its level-11 repair are inherited and rechecked.
- C11 scope, residual, and model inputs: accepted C11 reports and check suites (complex-`B` reading, `(LOC2*) => (O4c)` constants, 23/463/271 and `M=20`, `C_*`/`q`, CE-1/CE-2 tail obstruction, single-plaquette and pinned determinant values); corrected residual logic and pinned cancellation locus are rechecked against exact rational brackets.
- Smith exact-shooting constants `C_*=1708/25`, `D*=2/137`, gap floor `log(3425/3416)/ell0`, trace thresholds `x_*`, `1/35072` are quoted from the published deterministic chain and checked arithmetically.
- Limits: all graph statements are finite logical facts about the declared hypergraph; all non-OPEN analytic claims are conditional on named hypotheses or belong to finite/local model classes. Actual 4D SU(2) Wilson `(O4c)`, `(SI+)`, matching `M0`/`M<=`, capacity contraction, defect `E`, diagonal `(H2)_diag`, constructive existence, mass gap, and the full theorem remain `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
