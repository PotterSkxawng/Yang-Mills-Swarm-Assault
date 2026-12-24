# report consumer graph: acyclic implication DAG, minimal proof frontiers, and coherence-repair verification

**Scope:** cross-campaign consumer-graph audit of the report corpus (reduced/abstract/testbed results, existence-side chain, mass-gap routes, bridges, and errata). **Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`. Graph invariants are relative to the explicit labelled 126-node consumer model; they are not unconditional 4D SU(2) Wilson theorems.

## 0. Verdict

1. **Actual 4D SU(2) Wilson existence, mass gap, and Clay remain `OPEN`.** No report report closes an actual-Wilson step. The canonical consumer DAG has **126 nodes, 126 directed premise-to-consumer edges, and is acyclic**; all 46 actual-Wilson nodes and all 3 targets are `OPEN`. No unconditional derivation of the Clay target exists.
2. **Exact minimal proof frontiers: 15 minimal sufficient unresolved-root sets for the Clay target** (sizes 5 to 10). Four unresolved nodes are mandatory in every set: the formal `0 < beta_B <= 1/7` / Remark 4.7 reading, the Smith sections 5-6 marked readings, `(I1)`, and `(I2)`. The remaining roots select one of two independent mass-gap routes: a purity/finite-box route (Smith `E`, FVC, `(B_tun)`, key-polymer portal, `(UCA*)`, `(UPT)`, IT tail) or a block-averaging route (`(H2)_diag`, `(X_avg)`, or SDPI `(M1)-(M4)` with the Def.-44 diagonal limit and repaired Theorem A').
3. **The L10/O4c/CFN branch is graph-isolated from the Clay target:** none of literal L10, `c_2^infty = B_L`, `(O4c)`, the `c_2` functional, Theorem T under `(SI+)`, CFN, `(SI+)`, or the `(L3)` bound is an ancestor of the Clay target. Exact finite output from other campaigns (toron Ritz, fixed-box transfer ceilings, twist LP, series/Borel coefficients, polymer ceilings, spin-network amplitudes, gauge compression, nonabelian pure-link `BP_loc`, moonshot obstructions) is real but likewise does not reach the target in the current implication graph.
4. **Sensitivity:** if full scalar Wightman reconstruction (which uses `E`) is folded into the existence target, the frontier shrinks to 11 minimal sets and every one covers an `E` witness; the block-averaging route then ceases to be an independent alternative on the Clay target without the purity route. The independence of the two mass-gap routes is therefore sensitive to how much of Wightman reconstruction is included in "existence".

## 1. Certified computation

A pure-stdlib verifier builds the 126-node AND/OR hypergraph, checks acyclicity and status discipline, and computes minimal unresolved-root antichains by exact set algebra. Summary: **28 PASS / 0 FAIL**. Snapshot corpus scan: 363 reports, 0 positive overclaims of an actual-Wilson/Clay closure, all campaign reports carry canonical labels.

Label distribution of the 126 nodes: `PROVED` 36, `PROVED-CONDITIONAL` 28, `PROOF SKETCH WITH GAPS` 4, `NUMERICAL` 1, `COUNTEREXAMPLE` 8, `OPEN` 49. Categories: abstract 47, actual Wilson 46, barrier 8, external quoted 3, target 3, testbed 19.

## 2. Minimal sufficient unresolved-root sets

Writing `MAND = {beta_B lock, sections 5-6 readings, (I1), (I2)}`, the 15 minimal sets are `MAND` plus one of:

| # | size | additional unresolved roots |
|---:|---:|---|
| 1 | 5 | `(B_tun)` |
| 2 | 5 | Smith `E` |
| 3 | 5 | FVC package |
| 4 | 5 | key-polymer condition at tuned `beta_N/4` |
| 5 | 5 | `(UCA*_RT)` terminal reference class |
| 6 | 5 | `(UPT)` uniform all-torus KP response |
| 7 | 5 | continuum tuned-box trace `X_cont <= 1/8192` |
| 8 | 6 | `(REF)_KP` and `(CF)_SN` |
| 9 | 6 | `(H2)_diag` and Def.-44 diagonal limit |
| 10 | 6 | `p=1 (X_avg)` and Def.-44 diagonal limit |
| 11 | 7 | zero-flux gap, neutral thermal trace, flux gap/multiplicity |
| 12 | 7 | zero-flux gap, neutral thermal trace, twist-ratio package |
| 13 | 7 | quantitative IT tail, zero-flux gap, flux gap/multiplicity |
| 14 | 9 | `(M1)`, `(M2)`, `(M3)`, `(M4)`, Def.-44 diagonal limit |
| 15 | 10 | `(M1)`, `(M3)`, `(M4)`, Wilson coherence, uniform fibre margin, Def.-44 diagonal limit |

Frequency across the 15 sets: mandatory 15/15; Def.-44 limit 4/15; zero-flux gap 3/15; flux gap/multiplicity, neutral thermal, `(M1)`, `(M3)`, `(M4)` 2/15; each other singleton root 1/15. Top shared bottlenecks by downstream consumer count include `FLUX_GAP_MULT`/`ZERO_FLUX_GAP` 11, the section 5-6 readings 10, `(CF)_SN` 10, quantitative IT tail 10, key-polymer-at-tuning 10, `X_cont` 10, `beta_B` lock 9, `E` 8, `UV_STABILITY` 8, `CONT_SCHWINGER` 7, `(I2)` 6.

## 3. Independent verification of the product-Gaussian coherence repair

The report proof of `R_coh(g) <= n'^3` used `A`-seam orthogonality, which is false: for `alpha=(1,1)`, `<W_{e,+}, W_{ef,++}> = 1/8`. A report audit left the sharp constant open in `[1,2]`; a second report report repairs the proof with the exact Gram formula `(G)` and pair certificate `(PC)`:

`K_ij = P(A union B) 1[compatible] - P(A)P(B)`, `d_i = P(A_i)(1-P(A_i))`,
`C_ij = sum_{e in A_i cap A_j, compatible} (d_i/|A_i| + d_j/|A_j|) >= 2 K_ij`.

Independent exact checks passed: 486 integer polynomial cases for
`c(c-1)(x+y)+c(x^2+y^2)-2xy = (x-y)^2 + (c-1)[c(x+y)+x^2+y^2] >= 0`,
600 exact rational grid cases for `c(2^y/(c+x)+2^x/(c+y)) >= 2`, 409 exact Gram/pair comparisons over `m=(1,1),(1,2),(2,2),(1,1,1)`, diagonal identity, and sharp single-edge ratios `(2^m-2)/(2^m-1)` through `m=10`. Capacity rearrangement gives `sum_i d_i u_i - u^T K u >= sum_{i<j}(C_ij-2K_ij)u_i u_j >= 0`, hence `R_coh <= n'^3` and sharp `C=1`.

**Minor erratum:** the repaired report's displayed intermediate equality `K_ij = P Q_A Q_B (1/P - 1)` is wrong; the factor `(1/P - 1)` should be dropped, and the correct value is `K_ij = P Q_A Q_B (1-P)`, which is what the subsequent inequality uses. With `P=1/2, Q_A=1, Q_B=1/2`, exact `K=1/8`, while the wrong display gives `1/4`. The certificate is unaffected.

Status: product-Gaussian all-chaos `R_coh <= n'^3`, sharp `C=1`, is `PROVED` as a testbed theorem after the repair and independent check; actual 4D SU(2) Wilson coherence remains `OPEN`, with the Wilson `V_2` channel forcing only `C >= 1`. Reports still marking `C_*` open in `[1,2]` are stale on this point.

## 4. Other adjudications recorded in the graph

- SDPI: `beta = beta_0/(1-kappa)` is only an inequality in general; a rational 4x4 block gives `beta = 2 < 8/3`. Sharp closure `C_B*(n) = (1+K_0/n)(1+rK_1/(n-K_1))`; exact-product threshold `K_1** = 0.5941737946...`; `n^-2` branch threshold `2.083448864...`.
- Fibre margin: exact sandwich `W/(c0 n'^2) <= kappa <= alpha_D W/n'^2`; uniform `(W) <=> M2` iff `sup alpha_D < infinity`. The S2 block `D=n'^2` is not realizable by `T=L'`; only the lower-edge `alpha_D -> infinity` route is realizable in the cube-Dirichlet class. A local product-Wilson SU(2)xZ2 hidden layer drives `lambda_min(D_block) -> 0`, so gauge invariance, locality, reflection positivity, and Wilson form on a forgotten factor are insufficient.
- Block-averaging separators: `(BL)=0` and `(X_avg)=0` can hold while the H2 fibre constant diverges (hidden-only cyclic Ising ladder); `(BL)` can fail while `(X_avg)` is uniform. `p=1 (X_avg)` gives conditional dyadic H2 constants and a tower product `<= 30.3923` independent of the boundary constant after one tower-start shift.
- Wilson rigidity: `W_n=0` forces Wilson for L1/decaying central laws; centre mixtures and a mixed zero-tail law are exceptions. The flat-angle density realization is false for SU(2): for Haar `q_a = 1 + a cos theta`, `r_1 = a/4`, `r_n=0` for `n>=2`, and `W_1 = a^2/8 > 0`.
- Gauge compression: full-space H2 is `max(C_A^{min,gi}, 1/lambda_min^perp)`, with `C_B` unchanged; the prior full-space Pareto-frontier equality is refuted.
- L10/CFN: the moving-CFN theorem needs no normalization `a_k(0)=0`; dropping it is required and the proof then holds. Stationary vs moving coordinates are inequivalent; the sharp asymptotic defect rate is `u^-1 (log u)^32`; the Abel constant `2M` is optimal; the saturated transient model has `B_eff = B_L` with no fixed-`B` raw-coordinate `(E1)`.
- Existence/UV: a Gaussian covariance `exp(-m sum |x_i-y_i|)` satisfies E0/E2/E3/full-B4/E4 and the mass gap but fails E1, settling full-B4 E1 independence. `beta_B=0` is obstructed; Smith Theorem 4.1(B4) needs `0 < beta_B <= 1/7`; `kappa_* >= 7`. The certified dyadic constant improves to `C_new = 426149/6250 = 68.18384 < 1708/25`, giving gap `> 0.0046/l_0` (factor > 1.75) conditional on `E`.
- Polymer/constructive RG: 0.539/0.5398/0.5402 hybrid polymer certificates are downgraded to `PROOF SKETCH WITH GAPS`; unweighted multi-sheet entropy explodes at every coupling; only the degree-2 weighted sector is closed. Literal `(UCA)` is false (`D=1592/625 > 2/137`); `X <= 1/8192` does not imply `psi <= 1/4097` (rank-2 counterexample, `g(c)=2.4412572e-4`), while `X <= 1/8194` does. `(B_tun)` equivalence uses `E`; boundary time `t=s` is not covered; `(FV-LIM)` splits into trace and infinite-atom readings; `(P)` alone does not imply `(CTL)_s`.
- UV-wing: every centered Gaussian field with uniformly bounded covariance condition number satisfies `E_n(f) >= (m/M) Var(f)` for all `f`, excluding a Gaussian all-chaos `(GC*_1)` witness; non-Gaussian and degenerate boundary counterexamples show Gaussianity and `m>0` are essential. Actual Wilson `(GC*_1)` remains open.
- Finite-moment transfer-matrix bootstrap cannot lower-bound a spectral gap: same `Tr(T^j)` for `j<=K` with gap `eps -> 0` for every `K>=1`.

## 5. Bottom line

report delivers substantial exact/model-class theorems, certified finite computations, sharp constants, and corrected barriers, but no actual-Wilson node closes. The consumer DAG certifies exactly where the remaining proof burden lies: four shared unresolved requirements (`beta_B`/Remark 4.7, sections 5-6 readings, `(I1)`, `(I2)`) plus one of 15 explicit mass-gap frontier alternatives. Final labels: consumer-graph invariants `PROVED` relative to the explicit model; product-Gaussian sharp `C=1` `PROVED` testbed theorem after independent repair check; all actual 4D SU(2) Wilson existence, mass-gap, and Clay statements `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
