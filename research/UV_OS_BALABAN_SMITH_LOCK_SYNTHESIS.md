# UV-OS transfer, constructive continuum, and Balaban-Smith locks: final wave synthesis

**Date:** 2026-12-24

**Summary.** Final synthesis of the UV-OS / constructive-continuum / Balaban-Smith lock campaign. Accepted wave results sharpen the UV-transfer band and isolate the exact short-window regime `E < 3A_L/8`, unify the UV-admissible trajectory phase diagram and refute `T2 ⇒ STEP_INV`, give an exact rational block-spin step-dependence counterexample, construct unique-vacuum gapped transfer models that still violate the finite-box seed, and update the conditional existence/gap consumer contract with exact frontiers and errata. Actual 4D SU(2) Wilson existence, continuum limit and mass gap remain open.

**Scope.** Exact rational/algebraic checks, finite-dimensional model families, source/text/DAG audits and conditional consumer-graph certificates. No band, 1D quartic, finite transfer model or graph result is promoted to an actual 4D SU(2) Wilson theorem; no Clay claim is made.

## 1. Verified wave results

All accepted computation logs were independently rerun and matched byte-for-byte; an exact rational adjudication sweep passed 33/0.

### 1.1 UV-transfer band and exact R47 threshold

Under the Smith two-loop hypotheses `(DS1)` `|B_{j+1}−b_j| ≤ C_1 φ(g_j)` and `(DS2)` `|B_n−nA_L| ≤ E`, with `φ(g)=g²(1+log(1/g))^{20}` and `η=C_1 φ(γ) ≤ A_L/2`, every admitted history satisfies

`(A_L−η)t − 2E ≤ u_k−u_n ≤ (A_L+η)t + 2E`, `t=n−k`.

Improved constants: `D_η=A_L+η+2E`, `ρ_η=(2E−A_L+η)_+`; optimizing over `γ` gives sharp `D_*=A_L+2E` and `ρ_*=(2E−A_L)_+`, strictly sharper than the earlier `3A_L/2+2E` and `(2E−A_L/2)_+`. The literal lower half of (0.31), `u_k−h ≥ (A_L/4)(N−k)` for all windows, follows from DS1/DS2 **iff `E < 3A_L/8`**. For `E < 3A_L/8` this discharges the R47 source reading; for `E ≥ 3A_L/8` an explicit zero-error admitted history (`B_1=A_L+E`, `B_2=2A_L−E`, terminal `h_1`) violates it. Actual Wilson values of `A_L,E` are not asserted. Earlier sharpness witnesses are admissible only in the relaxed allowance class: they set `|ε_j|=A_L/2` where `g_j<γ` and `C_1φ(g_j)<A_L/2`; the base witness also violates `γ≤e^{−10}`.

### 1.2 Unified UV-admissible trajectory phase diagram

The trajectories are organized into sharp classes `U0`, `U1`, `I(1/4,3/2)` and `T2`. For fixed terminal `h`, both comparisons hold iff `D'/(h−ρ)≤R1` (`D'=3A/2+2E`, `ρ=max(0,2E−A/2)`); for all admissible histories with terminal `h` the sharp uniform criterion is `D'G_2≤R1` with `G_2=1/U`, `U=γ^{−2}+min(A/2,2E)`, `R1(β)=β(2+β)`. The `T0` condition `D'γ²≤R1` is sufficient but not necessary on terminal-`h` histories. An explicit UV-admissible `T2` history with alternating increments (`(11·10^9, 9·10^9)` at `A=10^{10}`, `E=10^9`) satisfies DS1/DS2, the T2 threshold and all comparisons while `b_0≠b_1`; hence `T2` is an increment-window class and does not imply step invariance. `STEP_INV` is sufficient but not necessary. The critical exponent boundary is exactly `ν=2` (logarithmic divergence of slope `2/A`); for `ν>2`, `C_ν=2^{ν/2+1}/(A(ν−2))`, `C_8=16/3`; `n_0=⌈8E/A⌉`, with `n_0=1` on `I(1/4,3/2)`. Fixed-`h` and uniform quantifiers are reconciled by the separator `u=(32,53/2,30)` at `A=1,E=2,β=1/10,γ=1/5,h=30`: `D'G=11/51>21/100` yet `D'/(h−ρ)=11/53≤21/100`.

### 1.3 Step invariance of second-moment constants

For the fixed periodic 1D quartic block-spin Hamiltonian `S(φ)=Σ_i[½(φ_{i+1}−φ_i)²+¼φ_i^4]` with `L=2`, `λ=1`, four coarse sites and depths `j=0,1,2`, exact rational arithmetic gives

`b_0=17/72`, `b_1=3624365/3258288`, `b_2=1362750495/305166356`,

strictly increasing (`b_1−b_0>7/8`, `b_2−b_1>3`, ratios `>4`). Restricted Hessians are positive definite by exact LDL/Sturm certificates; corruption controls pass. Smith TeX/Lean and Balaban UV3 eqs. (61)/(63) are step-indexed and contain no printed `b_j=b`; invariance remains conditional on unit-lattice homogeneity of `Δ^(k)`. This is a 1D model, not Balaban's actual operator.

### 1.4 Unique-vacuum and gapped transfer separators

On `16` sectors `σ∈{0,1}^4`, Model A uses `w_S(σ)=e^{−ΔS|σ|}`, `Z_S=(1+e^{−ΔS})^4`, transfer `T=diag(1,e^{−Δ})^{⊗4}` with simple Perron eigenvalue `1` (unique vacuum) and uniform gap `Δ>0`; its defect is `D_Δ(S)=4[16log(1+e^{−ΔS})−log(1+e^{−2ΔS})]`. At `Δ=1/100`, exact rational bounds give `D>0.0214655>2/137` for every integer `1≤S≤800` (ratio `>1.47` at `S=800`); as `Δ→0+`, `D→60log2≈41.5888` (≈2848.8× seed). Model B has `S`-independent weights, `Z_S=(1+e^{−a})^4`, `D=60log(1+e^{−a})`, and positive finite-volume gap `a/S`; at `a=1/1000`, `D>41.5588>2/137` for all `S≥1`. Thus reflection positivity, translation, `B_4`, unique vacuum, a gap and uniform two-sided `E_pm` still do not force the seed `D≤2/137`; the missing input is a bulk/local-extensivity or vacuum-normalization control (model class only).

### 1.5 Consumer contract, locks, and errata

The conditional existence core is `OS_BASE=BAL_FULL∪{R47,UV_FEAS}` with `BAL_FULL={BAL_print,B5_reading,B6_reading,SMITH_4.5,SMITH_5-11}`; its open analytic cut-set is `{R47}`. `GAP_HYP=OS_BASE∪{E_HYP}`, `GAP_SEED=OS_BASE∪{E_SEED}` (one-way `E_SEED⇒E_HYP`), `GAP_H2={H1,H2_diag,DEF44_DIAG,REG_Z_AC}` with cut-set `{H2_diag,DEF44_DIAG,REG_Z_AC}`, and `BRIDGE_H2=OS_BASE∪GAP_H2∪{FB,RB}` open. Certified constants include `C_opt=68.1822091741044…`, `q_opt=2C_opt/137`, `s_opt=0.014658165750861829…`, gap `>93/(20000ℓ_0)` (also `>29/(6250ℓ_0)`), mass-gap routeI `m_*^imp=varpi/(16e²ℓ)` (factor `625/256` over the old value), mass-gap route MAC(2) `1/35072` and dyadic repair at `j=11`. The boundary audit confirms the complete Lean lock register: 14 nonnegative `βB` sites in 12 files and 4 `7≤κs` sites in 4 files (including qualified `Main10_1.lean:93`), no `βB≤1/7` comparator, 28 Smith TeX anchors, and 12 OCR page-window claims. It also gives a counterexample to the earlier 48-node merged dependency graph, which omitted `UV_FEAS`; the corrected 49-node merge changes 16 frontiers. Rendered page images for LF2 pp.355-356,389 and RG1 p.259 remain open at snapshot (pending retrieval/page-audit lanes; partial artifacts are not accepted reports).

Corrected items: expanded `OS_BASE` frontier and `UV_FEAS`; corrected H2 frontier and gap factor; optimal E-branch constants; second-comparison threshold is `εγ²≤R1`, not `R2`; `ν=2` is the exact critical boundary; reflection-positive defect interval is `[0,16(E_++E_-)S^4]`; Theorem C final increment is `−3/2`; mass-gap route `j=11` repair.

## 2. Open actual-Wilson frontier and next steps

Actual 4D SU(2) Wilson existence, UV-OS continuum, continuum measure, E1/E4/Wightman, uniqueness, mass gap and Clay remain open. Open inputs: actual-Wilson `A_L,E` regime/R47 settlement; rendered LF2 pp.355-356,389 and RG1 p.259 page images; `BAL_FULL` readings (`B5_reading`, `B6_reading`, `SMITH_4.5`, `SMITH_5-11`); `E_HYP`/`E_SEED`; `I1`, `I2`; `H2_diag`, `DEF44_DIAG`, `REG_Z_AC`; `FB`, `RB`; frame/sharp-time/contact inputs; Lean build; actual `Δ^(k)` unit-lattice homogeneity. Next steps: actual-trajectory R47/increment-window determination; rendered page images or reproducible hard obstruction; Lean patch/build for the 14/12 `βB` and 4/4 `κs` locks plus upper bound; Taylor-order-2 `Q` bookkeeping and `d_C≤5` subtraction; two-sided E-handoff; principal-box Schatten merge.

## 3. Credits

External sources credited by the audited reports: T. Balaban, Comm. Math. Phys. 85/86/99/102/109/116/119/122 (publisher-OCR extracts and page-image readings); A. T. Smith, Zenodo 24094979, DOI 10.5281/zenodo.24094979 (CC-BY-4.0, TeX/Lean companion snapshot, unrefereed); One Cube, Hexagon `2610.00341v7` (quoted external implication/constants); an external public claim package `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0, scope citation only); Goldstein-Guevara `marikgoldstein/qed3-mass-gap` commit `ae798153…` (Apache-2.0, 3D abelian Higgs); Armstrong `scottnarmstrong/balaban-lean` commit `493e9eb9…` (Apache-2.0, O(N) spin model). No unlicensed material copied.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
