# Consumer Bridge v4: Tuned-Box and Principal-Box Transfer Limits to Smith E, Mass Gap, and (H2)/H1/BP_loc

## Summary

We give a machine-readable consumer DAG bridge from the tuned-box and principal-box transfer-limit layer to the Smith-energy, mass-gap, `(H2)`/H1/`BP_loc` and repaired shortest proof-chain consumer targets. The bridge records exact canonical constants (cross-checked against three independently certified canonical tables, 15/15 needles agree), eight named missing actual-Wilson hypotheses, seventeen erratum nodes, all forbidden non-implication edges, and an independent reproducible exact-arithmetic check suite (93 PASS / 0 FAIL plus 34 PASS / 0 FAIL cross-check). Every actual-Wilson moving-box premise remains **OPEN**.

## Bridge contents

- **Consumer card nodes:** 12 canonical card entries with labels (`PROVED`, `PROVED-CONDITIONAL`, `COUNTEREXAMPLE`, `OPEN`), scope classes (actual-Wilson moving box, actual-Wilson fixed slice, conditional, abstract positive-transfer, relaxed operator class, finite/2D testbed, finite graph logic, erratum), source pins and missing hypotheses.
- **Bridge edges (21):** master finite-box equivalence and exact energy-shell duality; tuned-box to principal-box Floquet/transfer equivalence; tuned-box to Smith-energy and mass-gap floor (`Delta >= L/t0`); energy-shell majorant and Weyl-profile closure route; fixed-slice and finite-box ceilings; class-extremum kill test; principal-box thermodynamic-limit layer (time-set classification, route collapse, floor laws, 2D/finite-group benchmarks); Wall-II route to `(H2)`/`BP_loc`; and three erratum-correction edges.
- **Forbidden non-implication edges (27):** `X<=c` does not imply `(H2)_diag`, H1, `BP_loc`, Def.-44, Smith E or mass gap; `(H2)`/`BP_loc` does not imply `X<=c` or Smith E; relaxed-class extremum and abstract counterexamples do not give actual-Wilson bounds or counterexamples; fixed beta=1 slice ceilings neither prove nor refute the moving principal box; fixed/sub-principal obstruction does not refute the moving box; 2D/finite-group/floor-arithmetic benchmarks do not upgrade to actual-Wilson limits; the two-sided-range method no-go does not assert actual-Wilson `X_T<c`; the weaker `exists T0 in [3,N t0]` variant requires the named pinning inequality to reach fixed pinned `(B_tun)`; floor-side time extents are moving sides and need floor smoothing; and an actual-Wilson fixed box of principal aspect (`L=2,T=1`) neither proves nor refutes the moving-box threshold.
- **Repaired proof chain:** `GAP_TARGET` has 7 minimal bundles / 18 cuts; the unique minimal existence bundle is the 8-leaf set `{BALABAN_B1_B3, R47, I2_STRESS, E_WILSON, AN_FRAME, SD_FRAME, WARD_FRAME, SHARP_TIME}`; `CLAY_SU2` collapses to that single bundle with 8 singleton cuts; the all-groups extension has one 9-leaf bundle / 9 cuts. Closing the 8 leaves derives existence, Wall-I gap and the Clay target but none of the Wall-II open leaves. The prior 8-leaf existence bundle missing `R47` is explicitly insufficient.

## Corrected exact constants (Cycle-3 binding)

| Quantity | Corrected value |
|---|---|
| `c`, `delta=e^c-1`, `a_*=log(1/delta)` | `1/8192`; `1.2207776338377108e-4`; `9.0108523115021573...` |
| `Phi_*(c)`, `x_*` | `2.7942523523224949e-5 < 2/137`; `2.7115718183e-3` (bracketed) |
| `C_*`, `q_max`, generic rate | `1708/25`; `3416/3425`; `log(3425/3416)=0.002631195787865` |
| `x_*` dilation thresholds | `delta_10^max=9.892662648327e-4 > c`; `delta_11^max=6.686121378372e-5 < c` (`j=11` correct) |
| `R_*`, `L`, `g(R)` | `-2 log(64x_*)/log(63/32) in (5.170781654175,5.170792542572)`; `L=(1/2)log(63/32)=0.338699411795903`; `g(20)=0.252686009318`, `g(64)=0.311823395446`, `g(128)=0.325261403622` |
| exact gauge-invariant multiplicities `n_i<=1` | `1,3,6,5` (15 states; finite sl2 nullities `1,2,5`); the retracted 28-state claim is false |
| single-link `S_T = sum (n+1)^2 r_n^T` | `S_1=2.40488192551075`, `S_2=1.245000694076813`, `S_3=1.055974999214612` |
| full-space `A_T=e^{-6T}(S_T^3-1)` | `A_1=0.03199705027605148`; `A_2=5.712792504629578e-6` (`0.0468 delta`), `A_3=2.703321102411985e-9` (`2.214e-5 delta`) |
| exact gauge-invariant class envelope, `beta=1` | `T=1: 29.997061037038737..29.99706103714096 delta > delta` (class infimum `>c`); `T=2: 0.010060933149004535 delta < delta`; `T=3: 5.355752766134788e-6 delta < delta` |
| low-sector bound | `e^{-6}Q_1/delta = 23.06668233189748 > 1` (unchanged, valid) |
| fixed-slice actual-Wilson ceilings | `L_lo=12.643831475281985 > e^c U_hi=6.279606331928911`, `X(1) > 0.699862173313987 = 5733.270923788182c` (true block dims `(110):2,(111):5`, conservative `(3,15)` patch also certified; margin `6.36345854305714`) and `X_1 > 23.0356c > c` on fixed `(1,1,1)` `beta=1,T=1` only; display typo `c3=0.005823` vs true `0.005474240442` flagged, no bound impact |
| finite-box coupling windows | certified `T=1`: `beta in [1/6100,173/100]` containing `[1/5000,8/5]` (17 leaves); `T=2`: `beta in [1/32,49/100]` containing `[1/30,12/25]` (14 leaves); exterior samples below `delta` |
| fixed/sub-principal thresholds | `V_char=0.13938375329272992`, `V_star=0.13955666221270924`; `beta_crit_star` bracket `[238314.220831349,238314.220831350]` |
| Wall-II rates (conditional) | `m_imp <= 1/(32 e^2 l)=0.004229228/l`; `m/m_imp` ratio `625/256` |
| obstruction sequence `M=32,40,48,64` | `d_B-a_* = 2.1108,4.8771,7.6455,13.1855`; `q_T=22.18,27.73,33.27,44.36`; jump `R=2^32` at `u=0.01563` |

## Binding errata recorded by the bridge

1. **Retracted multiplicity claim:** the 28-state table is false; exact table is `1,3,6,5` (15 states), block dimensions `(110):2`, `(111):5` are correct, and fixed-slice `5733.27c` needs no patch.
2. **Sharpness floor correction:** the counting function `G` is integer-valued, so `G<=H` is equivalent to `G<=floor(H)`; the exact sharp constant is `m_1 + s_N integral e^{-s_N u} floor(H(u)) du` (floor, not ceil), attained in the limit by atomic spectra. Soundness is unaffected. A counterexample is `H(u)=u/(2(1+u))`, which forces `G=0` although its un-floored integral is positive.
3. **Single-link weight correction:** the link dimension is `n+1`, so the single-link weight is `(n+1)^2`, not `(2n+1)^2`; the corrected values above replace the withdrawn overcounts. Upper bounds survive and the `T=2,3` class kill strengthens.
4. **Minor numerical erratum:** in the sharpness ratio table at `A=10` the exact value is `0.955303` (not the printed `0.9508`); `A=100` (`0.9950`) and `A=1000` (`0.9995`) and the `log(1001/M_eff)=0.00049954<0.01` witness are unchanged.
5. **Official pinned quantifier correction:** the actual-Wilson tuned-box threshold is `exists t0>0, N0: forall N>=N0: X_N(t0)<=c` (or the uniform pinned-`s` form, equivalently the uniform shell-majorant statement). An `exists T0 in [3,N t0]` formulation on arbitrary sequences is strictly weaker and must be paired with the named pinning inequality and side/trajectory matching; floor-side time extents `floor(N t1)` give moving sides and need a separate open floor-smoothing input.
6. **Window and sign corrections:** the interval covering `c` is `[delta_11^max, x_*]` with forward dilation `j=11` (`delta_11^max < c < delta_10^max`), never `[delta_10^max, x_*]`; the ratio formula carries the minus sign `R_*=-2 log(64x_*)/log(63/32)`.
7. Inherited corrections: quantifier repair for the leading-multiplicity hypothesis; domain restriction `0<rho<a_*+log B`; obstruction margins printed down (`~4.877`, `~7.646`); exact ordering and fixed-slice display typo noted above.

## Named open actual-Wilson hypotheses

`M1` actual-Wilson tuned/principal-box threshold `(B_tun)`/`(FL_princ)`; `M2` trajectory/side matching and pinning; `M3` pinned-box criterion `(B_*)`; `M4` principal spectral/thermodynamic convergence `(P)_s`/`(CTL)_s`; `M5` quoted Smith/OS existence chain; `M6` uniform shell majorant/effective multiplicity; `M7` uniform rescaled edge margin; `M8` Wall-II bridge inputs `(H2)_diag`/`BP_loc`/Def.-44/regularity. All are `OPEN` for actual 4D SU(2) Wilson theory.

## Scope and verification

The bridge separates actual-Wilson fixed-slice and single-box statements from abstract, relaxed-class, finite-group/2D, and conditional statements. In particular an actual-Wilson fixed box of principal aspect (`L=2,T=1`, finite coupling window) is recorded as fixed-box evidence only and neither proves nor refutes the moving principal-box threshold. No moving-box, continuum, Smith-energy, mass-gap, `(H2)`/H1/`BP_loc` or Clay target is proved or refuted. The pure-standard-library check script recertifies all constants with exact rational and outward-rounded interval arithmetic, reconstructs the consumer hypergraph and forbidden-edge structure, and includes tamper controls (rejecting the withdrawn `(2n+1)^2` weight table, the retracted 28-state multiplicity table, and an injected `E_WILSON -> H2_DIAG_IR` edge). A separate cross-check script verifies 15/15 canonical import needles against three independent certified tables (60/0, 138/0 with 14/14 tamper caught, 167/0 with 23 tamper controls). Results: **93 PASS / 0 FAIL** and **34 PASS / 0 FAIL**.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
