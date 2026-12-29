# The frame-list Ward hypothesis: consumer bridge to the Smith gap, mass gap, (H2)/H1/BP_loc, and the shortest proof chain

**Abstract.** In the Euclidean-covariance theorem for the curvature frame of the 4D SU(2) Wilson theory, the extra assumption `WARD_FRAME` is not a standalone Ward theorem. It is the Ward identity `(W_{K,Q})` with a local first-order contact `K` in the curvature-frame slot, imposed on lists consisting of one frame insertion and copies of the scalar curvature density `S`, alongside the two-frame source condition `(SD)` and the annular condition `(AN)` on one-frame lists. We give a consumer bridge card for this hypothesis: exact source anchors, its placement in the accepted three-layer proof DAG, exact minimal cuts and bundle counts, exact constants for the Smith gap, Wall-II `(H2)`/`H1`/`BP_loc` routes, and a complete register of missing hypotheses. The key structural finding is a non-edge: `WARD_FRAME` feeds exactly two nodes in the 61-node graph - full frame-list Euclidean covariance and all-field Wightman reconstruction - and has no path to Smith's scalar gap hypothesis `E`, the mass gap, `(H2)`, `H1`, or `BP_loc`. It is a singleton cut for the full existence/Clay bundle (eight open leaves, seven if the Balaban package is treated as printed-accepted) and is not needed for the scalar-sector Wightman reconstruction or either gap route. All actual 4D SU(2) Wilson inputs remain open.

## 1. Exact statement and canonical decomposition

All anchors are to the Smith manuscript TeX sections (`sec07`-`sec10`; Smith, *Yang-Mills mass gap*, Zenodo 24094979, CC-BY-4.0), verified line by line in the accompanying deterministic checker.

The Euclidean-covariance theorem `thm:euclidean(iii)` assumes three additional hypotheses on frame lists:

- **Two-frame source condition `SD_FRAME`** (`sec08.tex:998-999`): condition `(SD)` of Definition `s07:def:SD` on lists with two frame insertions and scalar spectators.
- **Frame-list Ward hypothesis `WARD_FRAME`** (`sec08.tex:999-1002`): the Ward identity `(W_{K,Q})` of Definition `s08:def-ward` with `D_n = E_n \setminus \Delta_n` and the contact `K` of the scalar-sector stress-tensor theorem (`thm:ward`, `sec07.tex:2690-2737`) in the frame slot, on lists of one frame insertion plus copies of `S`.
- **Frame-list annular condition `AN_FRAME`** (`sec08.tex:1002-1003`, `406-417`, `1031-1062`): condition `(AN)` on those same one-frame-plus-scalars lists.

The printed Ward identity is
`S_{1+n}((∇χ)^T ⊗ f) = -Σ_i S_n(div_{x_i}[χ(x_i) f]) + Σ_i S_n(K(Skew∇χ(x_i))_{[i]} f) + Σ_i S_n(Q_i(χ,f))`,
with `Q_i` collecting higher-jet and symmetric first-order terms; only the antisymmetric part `K|_{so(4)}` survives. The scalar-sector Ward theorem `thm:ward` covers scalar-sector probes only (`sec07.tex:540-544`); the remark `s08:rem:singleT` explicitly notes that for the frame lists neither side of the correlations entering `(AN)` is a word of the scalar sector, so frame-list Ward and `(AN)` are assumptions. Scalar Ward/F3 therefore does not imply `WARD_FRAME`.

Theorem `s08:annulus` shows that translation invariance plus `(W_{K,Q})` plus `(AN)` gives the twisted identity `S_n((L_X − K^{(n)}(X))f)=0`; if `K^{(n)}(X)=dD^{(n)}(X)` is canonical, `s08:spin-form` yields `SO(4)` covariance. The normalized-frame theorem `s08:frame-cov` allows a contact null space `N ∈ {0,A,W,V_{19}}`; nonvanishing of the traceless stress insertion excludes `N=A,V_{19}`, leaving `N=0` (contact codimension 7) or `N=W` (codimension 3). On the normalized-frame `N=W` branch the required contact condition is `K_{W→A}=0` together with `K_{AA}` lying in the one-dimensional `B_4`-commutant orbit of the canonical `dD_A` inside the three-dimensional `Hom_{B_4}(Λ²,End A)`. The all-frame-list extension additionally requires `N=0` and frame-list regularity/definition on `C_c^∞(E_n\setminus\Delta_n)` for `(W_{K,Q})` and `(AN)` (together named `LIST_EXT`).

A wording erratum should be noted: an earlier internal seed table described `AN_FRAME` as a "two-frame annulus input"; the primary source places `(AN)` on one-frame-plus-scalars lists, and the two-frame condition is `(SD)`.

## 2. Consumer DAG card: where the leaf goes and where it does not

The accepted 61-node three-layer consumer DAG (26 roots, 35 derived nodes) is acyclic and has exact frontiers. Rebuilding it and checking every reachability query gives:

- `WARD_FRAME` reaches **exactly** `E1_FRAME` and `WIGHTMAN_ALL`.
- `WARD_FRAME` is **not** an ancestor of `OS_BASE`, `STRESS_WARD`, `F3`, `GAP_H`, `SPECTRAL_GAP`, `E4_COORD`, `FVC_DYADIC`, `AN`, `EUCL_SCALAR`, `E1_SCALAR`, `RECON`, `WIGHTMAN_SCALAR`, `JOINT_SPEC`, `CLUSTER_SCALAR`, `MASS_GAP_QFTCONTENT`, `DIAG_BP`, `WALL2_GAP`, `GAP_VIA_TUNING`, `GAP_VIA_FVC`, `GAP_VIA_IT`, `OPE_WORD`, or the OPE/floor channel.
- Conversely, `H1`, `H2_DIAG`, `DEF44`, `Z_AC` reach only `DIAG_BP`/`WALL2_GAP`; none reaches `E1_FRAME`, `WIGHTMAN_ALL`, `E1_SCALAR`, or `MASS_GAP_QFTCONTENT`. `E` reaches `GAP_H`, `SPECTRAL_GAP`, `E4_COORD`, `FVC_DYADIC`, `AN`, scalar/frame E1, Wightman reconstruction and mass-gap QFT content, but never `OS_BASE`, `STRESS_WARD`, `F3`, `DIAG_BP`, or `WALL2_GAP`.
- Removing `WARD_FRAME` with all other roots available kills exactly `E1_FRAME` and `WIGHTMAN_ALL`; every `E`/mass-gap/`(H2)`/`H1`/`BP_loc` node remains derivable.

The base frontiers are: `E1_FRAME = {BAL,R47,E,I2,SD_FRAME,WARD_FRAME,AN_FRAME}` and `WIGHTMAN_ALL = {BAL,R47,E,I2,SD_FRAME,WARD_FRAME,AN_FRAME,SHARP_TIME}`. Replacing `I2` by the sufficient four-root refinement `{I1_EXT,OPE_EXT,SUB,FLOOR}` adds exactly three open leaves to all 11 `I2`-dependent targets and changes no `E`-only or Wall-II node.

In the repaired eight-leaf bundle graph, the unique minimal existence/Clay bundle is
`B_ex = {BALABAN_B1_B3, R47, I2_STRESS, E_WILSON, AN_FRAME, SD_FRAME, WARD_FRAME, SHARP_TIME}`
(8 leaves; 7 if `BALABAN_B1_B3` is treated as printed-accepted), with 8 singleton cuts (all 8 leaves, including `WARD_FRAME`). The all-groups bundle adds `ALL_G_LIFT` (9 leaves, 9 cuts). The gap predicate `GAP_TARGET` keeps 7 minimal bundles and 18 minimal cuts; every cut contains `E_WILSON` and none contains `WARD_FRAME`. The earlier eight-leaf bundle omitting `R47` and the frame/sharp-time leaves is insufficient: its intersection with `B_ex` has size 2, symmetric difference 12, Jaccard 1/7, and `OS_BASE` is underivable.

For the corrected hypergraph, `FRAME_E1` has four inclusion-minimal cuts, minimum cardinality 5: one clustering alternative, one `F3/I2` alternative, and `{SD_FRAME,WARD_FRAME,AN_FRAME}`. Adding `LIST_EXT` for all-frame-list covariance raises the minimum to 6. Scalar E1/reconstruction cuts remain one `E` alternative plus one `I2` alternative (minimum 2).

## 3. Shortest chains

**Using `WARD_FRAME` (full all-field Wightman/Clay existence):**
`BAL + R47 (+ constructible UV_FEAS) → OS_BASE`; `OS_BASE + I2 → STRESS_WARD → F3`; `OS_BASE + E + I2 → E1_SCALAR`; `E1_SCALAR + E + I2 + SD_FRAME + WARD_FRAME + AN_FRAME → E1_FRAME`; `E1_FRAME + SHARP_TIME → WIGHTMAN_ALL → EXIST_AXIOMATIC_SU2`; `EXIST_AXIOMATIC_SU2 + GAP_TARGET → CLAY_SU2` (with `E_WILSON` already supplying the Wall-I gap). Open leaves: the 8 of `B_ex`.

**Not using `WARD_FRAME`:**
- Smith `E`/Wall-I gap: `{BAL,R47,E}`; cut `{E,R47}` after `BAL` (or `E_SEED`/`FVC_WILSON`/`P_BOX` alternatives); no frame leaf.
- Scalar Wightman reconstruction and mass-gap QFT content: `{BAL,R47,E,I2}` (or the four-root refinement); no `SD_FRAME`, `WARD_FRAME`, `AN_FRAME`, or `SHARP_TIME`.
- Wall-II gap: `{H1 (quoted coarse BP), H2_DIAG, DEF44, Z_AC} → WALL2_GAP`; independent of the Smith branch and of all frame leaves.

## 4. Exact constants

**Frame contact:** `F = Sym²(Λ²R⁴) = F_0 ⊕ A ⊕ W`, `dim(F,F_0,A,W,V_{19})=(21,2,9,10,19)`; `|B_4|=384`; `dim End_{B_4}(V_{19})=5` (`A:2`, `W:3`); `dim Hom_{B_4}(Λ²,End V_{19}) = 10 = 3+5+1+1`; `Hom_{B_4}(Λ²,F)=0` (scalar blindness); branch dimensions/codimensions `(3,6,7,10)/(7,4,3,0)`; actual stress/frame branches `N∈{0,W}` with codimensions `7` and `3`. A pure `Hom(W,A)` contact satisfies all scalar-sector contact conditions yet is outside every nonvacuous branch.

**Smith `E` / Wall-I:** `C_*=1708/25`, `s_*=2/137`, `q=C_*s_*=3416/3425`, `1−q=9/3425`, `3/274+1/274=2/137`; `26311/10⁷ < log(3425/3416) < 26312/10⁷` (`0.002631195787865…`), gap `≥ ℓ_0^{-1} log(3425/3416)`; `δ_10^max = 25/1708·(3416/3425)^1024 = 9.8926626483×10^{-4} > 1/8192` while `δ_11^max = 6.6861213784×10^{-5} < 1/8192` (dyadic repair at `j=11`); sharpened `C_new=426149/6250`, `q_new=426149/428125`, `1−q_new=1976/428125 > 23/5000`, gap `>23/(5000ℓ_0)`; `x_*=2.711571818314235×10^{-3}`, `x0=13/5000`, MAC(2) `512/35072=2/137`. Constructible `UV_FEAS`: `R1(1/7)=15/49`, `R2(1/7)=15/64`; witness `D'γ²=45/686` admissible at `β_B=1/7,1/10`, fails at `1/100` (`45/686>201/10000`); max `γ²=10/49` at `A_L=1,E=0`.

**Wall-II / `(H2)` / `H1` / `BP_loc`:** `ϖ=min(1/2,1/C_A)/Γ ≤ 1/2`, equality iff `C_A≤2` and `Γ=1`; `m_*=16ϖ/(625e²ℓ) ≤ 8/(625e²ℓ) ≈ 0.001732292/ℓ`; `m_*^imp=ϖ/(16e²ℓ) ≤ 1/(32e²ℓ) ≈ 0.004229228/ℓ`; `m_*^imp/m_*=625/256`; `q_n=(2+1/n)^4`, `q_2=625/16`, `q_1=81`. `H1` is the quoted coarse `BP(n_0,1/2)` for `k≥12`, `0≤β_k≤k+2`, `2n_0+4≤L_{0,k}≤exp(2^k/(17k))`; `(H2)_diag`, `DEF44`, `Z_AC` remain open.

**Relaxed two-sided class (`mI≤K≤MI`) extremum:** `min X_T = log(1+e^{-2βPT}Σ_{i≥1}(d_i/d_0)^T)`, attained by `K_*=mI+(M−m)P_0`. At `β=1,L=1` with `c=1/8192`, `δ=e^c−1≈1.2207776338×10^{-4}`: exact rational enclosures give `S_1≈4.423925318`, `S_2≈1.558870650`, `S_3≈1.126231900`; `A_1≈0.212134467 > δ`, `A_2≈1.713115041×10^{-5} < 0.141δ`, `A_3≈6.526208×10^{-9} < 6×10^{-5}δ`; `Q_1=3r_1+6r_1^2+5r_1^3∈(1.136,1.137)` and `e^{-6}Q_1 > δ` (ratio >23). This is a statement about the relaxed operator class, not about actual Wilson multiplication.

## 5. Missing hypotheses

Every open leaf on the bridge: `WARD_FRAME` (one-frame-plus-scalars `(W_{K,Q})` with F3 frame contact, plus the codim-3 normalized-frame/`N=W` or codim-7 `N=0` contact condition), `SD_FRAME` (two-frame `(SD)`), `AN_FRAME` (one-frame `(AN)`), `LIST_EXT`, `SHARP_TIME`, `BAL` patches, `R47` (proof sketch with gaps), `E`/Hypothesis 10.16 or seed `D_N≤2/137`, `I2` (increment-birth bound) or its sufficient four-root refinement `I1_EXT+OPE_EXT+SUB+FLOOR`, `H_VANISH_D6` (optional only), `H1` (quoted), `H2_DIAG`, `DEF44`, `Z_AC`, alternative Wall-I leaves (`FVC_WILSON`, `P_BOX+M2_TRAJ`, `IT_T+G_ZERO_FLUX+FG_FLUX`), alternative Wall-II bundles (`BP_loc` route, cube-D, all-tori, Gibbs), and `ALL_G_LIFT` for all compact simple groups. No actual 4D SU(2) Wilson existence, Ward identity, Euclidean covariance, Wightman reconstruction, mass gap, or Clay claim is proved.

## 6. Reproducibility and scope

An accompanying deterministic pure-Python standard-library script verifies all finite statements: Smith TeX line locators, the canonical leaf decomposition and wording erratum, the 61-node DAG frontiers/reachability/single-node cut, exhaustive minimal-cut enumeration (11-leaf hypergraph), the repaired bundle/cut tables (including the earlier insufficient bundle counterexample and convention comparison), exact rational/algebraic constants and Bessel-interval enclosures, and an independent exact 384-element `B_4` character/projection computation of the contact space and branch codimensions. Its output is `SUMMARY PASS=146 FAIL=0 TOTAL=146`. All graph, cut, representation and arithmetic results are finite/exact; the analytic implications are quoted at their printed scope; every actual 4D SU(2) Wilson leaf remains open.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
