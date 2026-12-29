# Consumer bridge for weighted OPE, exact subtraction, Ward/F3 and reconstruction: audited three-layer DAG, corrected minimal cuts, and exact constants

## Integrator card

- **Exact claims / labels.**
  1. `PROVED` (61-node finite AND-dependency graph certificate): the integrated consumer DAG has three explicit layers - constructive existence / UV-OS, Wall-I / Wall-II gap and reconstruction, and the C14 weighted-OPE refinement - over 26 roots and 35 derived nodes. It is acyclic in both the base and C14-refined presentations; exact root frontiers are certified for every node; refinement substitutes exactly `{I1_EXT, OPE_EXT, SUB, FLOOR}` for `I2` in every `I2`-dependent consumer frontier; every such frontier grows by exactly `+3` open leaves, while every existence, `E`-only gap, Wall-I alternative and Wall-II target is unchanged. Single-node cuts and all non-reachabilities are certified.
  2. `PROVED` (finite hypergraph enumeration + line-locked source audit): corrected minimal-cut theorem for Ward/F3, clustering, scalar covariance/reconstruction, and frame covariance. In particular `FRAME_E1` requires one `E` alternative, one `I2` alternative, and `{SD2, WFRAME, ANFRAME}`: four inclusion-minimal cuts, minimum cardinality **5**. `FRAME_E1_ALL` additionally requires `LIST_EXT` (the `N=0` and frame-list definition/regularity hypotheses), four cuts, minimum cardinality **6**. **ERRATUM E-consumer-1:** the earlier rule `FRAME_E1 <- E + SD2 + WFRAME + ANFRAME` (two cuts, minimum cardinality 4) omits the `I2` alternatives and is unsound. Smith's Euclidean-covariance theorem constructs its `S` from the stress tensor of the Ward theorem (which assumes `(I2)`), and its proof of frame covariance `(iii)` uses the scalar canonical-contact conclusion of `(ii)` (hence `F3`, hence `(I2)`). The corrected graph agrees with the previously published `E1_FRAME` frontier, which already contained `I2`; no consumer theorem or constant changes.
  3. `PROVED-CONDITIONAL` (bridge theorem): the C14 chain `I1_EXT + OPE_EXT + SUB + FLOOR => CHANNEL_IB => I2` is a sufficient proof route to the single base node `I2`, not a dependency of `I2` in Smith. Substituting it replaces `I2` by four named open roots in the frontiers of `STRESS_WARD`, `F3`, `EUCL_SCALAR`, `E1_SCALAR`, `RECON`, `WIGHTMAN_SCALAR`, `CLUSTER_SCALAR`, `JOINT_SPEC`, `MASS_GAP_QFTCONTENT`, `E1_FRAME`, and `WIGHTMAN_ALL`. It does not alter `T48_14`, `B4plus`, `T48_5`, `TRAJ`, `CS`, `LF`, `OS_BASE`, `OPE_WORD`, `GAP_H`, `E4_COORD`, `AN`, `SPECTRAL_GAP`, `FVC_DYADIC`, `DIAG_BP`, `WALL2_GAP`, or any alternative gap route.
  4. `PROVED` (exact rational/algebraic arithmetic, `TOTAL PASS=393 FAIL=0`): all seed, gap-rate, Wall-II, density, minimax, channel/subtraction, B4 weight-6, quantile-floor and frame-contact constants listed below. Landed report finite-representation results refine the weight-6 first-order multiplicity to exact actual values: `dim V_6=500`, `Hom_{B4}(S_1,V_6)=889`, `Hom_{SO(4)}(S_1,V_6)=234`, `Hom_{O(4)}(S_1,V_6)=120` (with ambient `1373` in `dim V_{6,big}=780` and bosonic quotient `1048` in `dim V_{6,bo}=590`); all three symmetries leave the critical `m=1,w=6,d_C=6` channel nonzero, so `σ=1`, `κ<1` is unchanged. Landed report weighted-floor results replace the weight-based floor test by the exact atom-mass quantile criterion `κ_eff(eps)<1`; the printed large-field upper bound alone is insufficient (`c_*=7A_0/4` is only a necessary threshold), the Gaussian-determinant `κ=∞` obstruction is retracted, and the finite-volume positivity bound remains only a worst-case guarantee, not a no-go on the quantile floor.
  5. `OPEN` (actual 4D SU(2) Wilson): `BAL` source patches, `R47`, `I1`, `I2`, `E`/Hypothesis 10.16 and the seed `D_N<=2/137`, `I1_EXT`, `OPE_EXT`, `SUB`, `FLOOR` (leaves `Q_FLOOR`, `LF_MASS`, `GC_CC`), `H_VANISH_D6`, `SD_FRAME`, `WARD_FRAME`, `AN_FRAME`, `SHARP_TIME`, `LIST_EXT`, `M2_TRAJ`, `P_BOX`, `FVC_WILSON`, `IT_T`, `G_ZERO_FLUX`, `FG_FLUX`, `H2_DIAG`, `DEF44`, `Z_AC`, frame/all-field `E1`/Wightman, mass gap and Clay. `H1` is `PROVED-QUOTE`; `STEP_INV` is an optional `PROVED-CONDITIONAL` trajectory strengthening, not a substitute for any root.
- **Scope.** Graph/cut/frontier statements are `PROVED` on the encoded source-locked dependency graph; all quantitative bits are exact finite/kinematic arithmetic; the bridge is `PROVED-CONDITIONAL` on named open roots. Nothing here proves or refutes an actual 4D SU(2) Wilson estimate, Ward/F3 theorem, Wightman reconstruction, or mass gap.
- **Key constants (exact-checked).** Seed/gap: `C_*=1708/25`, `s_*=2/137`, `3/274+1/274=2/137`, `C_*s_*=3416/3425`, `1-C_*s_*=9/3425`, `26311/10^7 < log(3425/3416) < 26312/10^7` (`log=0.002631195787865…`), sharpened `C_new=426149/6250`, `q_new=426149/428125`, `1-q_new=1976/428125 > 23/5000`; single-cutoff seed `D_K<=3/274` and `C_B e^{-dK}<=1/274`. Wall-II: `m*=16ϖ/(625e^2ℓ)`, `m_imp=ϖ/(16e^2ℓ)`, ratio `625/256`, `q_n=(2+1/n)^4`, `q_2=625/16`, `q_1=81>625/16`. Channel/subtraction: `σ(w,d;κ,θ)=max(7-w-θ,7-d+κ-θ)=7-min(w+θ,d-κ+θ)`; fixed `d_C<=5` gives `σ=1`, threshold `κ<1`; adaptive `m_min=floor(4+κ-θ)+1`, `σ=1+frac(κ)` at `θ=0`; low space dim `142=1+21+120` (`141` connected); minimal removal `{0,4,5}` (`{4,5}` connected); `raw(m=1,w=6,d=6)=raw(m=0,w=7,d=6)=a^{-1}L(1-a)/(L-1)<=2a^{-1}`; `raw_{d=7}=N`, `raw_{d>=8}<=1/(L-1)`. B4 weight-6: `dim V_4=21`, `V_5=120`, `V_{6,big}=780=20+360+400`, `V_{6,bo}=590`, `V_6=500=20+270+210`; order-zero `Hom_{B4}(R^4⊗V_4,V_d)=(0,0,53,0)` at `d=0,4,5,6`; first-order tables at `m=1,3,5`: ambient `(1373,6841,19142)`, bosonic `(1048,5202,14534)`, actual `B4` `(889,4413,12326)`, `SO(4)` `(234,569,677)`, `O(4)` `(120,291,347)`; hierarchy `1373>1048>889>234>120>0`; first-order splits `36+632+705=1373`, `36+632+380=1048`, `36+473+380=889`; kernel `1373-889=484=(632-473)+(705-380)=159+325`, module kernel `780-500=280=6·15+190`. Floor: quantile `Q_j(1-eps)>=c s_j^κ(log 1/s_j)^K` iff `κ_eff(eps)=limsup_j log Q_j(1-eps)/log s_j<1`, sharp constant `C_*(f,eps)=f/Q_j(1-eps)`; large-field necessity `c_*=2A_0/(1+β_0)=7A_0/4`; one-block Gaussian threshold `r^2 a_->8Dλ_max log L`; single plaquette `Z(β)=e^{-β}2I_1(β)/β`, `e^{-2β}<ρ_min=e^{-β}β/(2I_1(β))<e^{-β}`. Contact/frame gap: `dim Hom_{B4}(Λ^2,End(V_{19}))=10=3+5+1+1`, noncanonical gap `7`. Density: exact `N_P=6n^2(n+1)^2<=24n^4` (equality iff `n=1`), safe band `e^{-2βN_P}<=ρ_B<=e^{2βN_P}`, positivity-only worst-case floor `>=e^{-12βn^2(n+1)^2}>=e^{-48βn^4}` (`κ=∞` as a worst-case guarantee only), old `768βn^4` loose by factor `16` generally and up to `64` on cubes. Minimax: `U_2(1)=(101-14√7)/108 in (9/16,19/32)`, `U_2<=1427/3822` at boundary `C=1/2`.
- **Files.** `REPORT.md`, `checks.py` (pure Python 3 standard library, deterministic, no file reads), `checks.log` (`TOTAL PASS=393 FAIL=0`, sections S1-S3).
- **One-line public summary.** The accepted weighted-OPE/subtraction results attach to the global consumer DAG at exactly one node (`I2`) as a four-root sufficient refinement (+3 open leaves on every `I2`-dependent target), leave Wall-I and Wall-II untouched, and isolate a corrected minimal-cut theorem in which frame covariance additionally requires `(I2)`.
- **Opening exploited.** The previously certified 52-node C14 consumer graph and frontier substitution; the 36-node UV-OS existence contract; the base Smith DAG and Frame-E1 contact-space obstruction; the exact Ward/F3/reconstruction minimal-cut hypergraph and finite countermodels; sharp weighted-norm, channel-margin, seed and Wall-II constants; landed report finite-representation results on the actual weight-6 dictionary (exact `B4/SO(4)/O(4)` first-order tables) and landed report weighted-floor results (exact quantile criterion, upper-bound-only counterexample, Gaussian-determinant retraction); and the Smith manuscript sections for the Ward theorem and Euclidean covariance (`sec07`, `sec08`) as source locks.
- **Ledger item moved.** `C14-L8` (Bridge to C11/C12/C15/E/mass gap): advanced from an unmapped open bridge to an audited three-layer graph with corrected minimal-cut theorem, explicit errata, exact constants, and a complete missing-hypothesis register.

---

## 1. Opening exploited → result → ledger change

- **Opening.** Prior C14 work certified a 52-node consumer graph whose C14 refinement replaces `I2` by `{I1_EXT,OPE_EXT,SUB,FLOOR}` and whose `E1_FRAME` frontier already contains `I2`; a separate Ward/F3/reconstruction cut-set audit encoded the open leaves in a ten-leaf hypergraph and reported `FRAME_E1` cuts of size 4. The existence contract and Smith source locate the Ward theorem on `(I2)` and the Euclidean-covariance theorem on the stress tensor of the Ward theorem.
- **Result.** (i) A three-layer 61-node graph now exposes the constructive-existence layer, the Wall-I/II gap layer, and the C14 refinement in one acyclic object with exact frontiers, cuts, non-reachabilities, and a refinement-cost invariant. (ii) A line-locked audit found that the frame cut-set rule is missing the `I2` alternatives; the corrected hypergraph yields four minimal cuts for `FRAME_E1` (minimum size 5) and identifies `LIST_EXT` for all-frame lists. (iii) Landed report finite results are integrated: the exact actual weight-6 `B4` multiplicity is `889` in `dim V_6=500` (with `SO(4)` `234`, `O(4)` `120`, all nonzero), confirming the critical channel survives every rotation symmetry; and the weighted floor is exactly the atom-mass quantile condition `κ_eff(eps)<1`, with the Gaussian-determinant `κ=∞` obstruction retracted and the positivity-only bound reduced to a worst-case guarantee. Neither result changes any frontier or cut; both refine the named open leaves. All exact constants, frontier substitutions and the new finite arithmetic are certified by a deterministic pure-stdlib script.
- **Ledger change.** `C14-L8`: open/unmapped → bridged-conditional with a machine-checked graph certificate and corrected cut theorem; C14-L1's `FLOOR` leaf is refined to `(Q-floor)`, `(LF-mass)`/`LB-large-field`, `(GC)+(CC)`; C14-L2's `SUB`/channel edge is locked to ambient `1373`, bosonic `1048`, actual `889`/`234`/`120` with `σ=1`, `κ<1`. All actual-Wilson roots remain `OPEN`.

---

## 2. Three-layer consumer DAG and exact frontiers

The graph has 26 roots (`BAL, R47, I1, I2, E, SD_FRAME, WARD_FRAME, AN_FRAME, SHARP_TIME, STEP_INV, Epm, H1, H2_DIAG, DEF44, Z_AC, M2_TRAJ, P_BOX, FVC_WILSON, IT_T, G_ZERO_FLUX, FG_FLUX, H_VANISH_D6, I1_EXT, OPE_EXT, SUB, FLOOR`) and 35 derived nodes.

**Constructive existence / UV-OS layer.** `T48_14 <- BAL`; `B4plus <- T48_14,R47`; `T48_5 <- B4plus`; `TRAJ <- T48_14,T48_5`; `CS <- TRAJ`; `LF <- TRAJ,CS`; `OS_BASE <- CS,LF,TRAJ`; `F14 <- Epm`; optional `STEP_BOUND <- TRAJ,STEP_INV`. Neither `I1`, `I2`, `E`, nor any C14 refinement root is an ancestor of `T48_14`, `B4plus`, `T48_5`, `TRAJ`, `CS`, `LF`, or `OS_BASE`. `Epm` reaches only `F14`; `STEP_INV` reaches only `STEP_BOUND`.

**Enrichment and gap layer.** `OPE_WORD <- LF,CS,I1`; `STRESS_WARD <- LF,I2`; `F3 <- STRESS_WARD`; `GAP_H <- E,OS_BASE,TRAJ`; `E4_COORD <- E,OS_BASE,LF`; `AN <- GAP_H`; `EUCL_SCALAR <- F3,AN,OS_BASE,GAP_H`; `E1_SCALAR <- EUCL_SCALAR`; `RECON <- EUCL_SCALAR,OS_BASE,GAP_H`; `WIGHTMAN_SCALAR <- RECON`; `JOINT_SPEC <- WIGHTMAN_SCALAR,GAP_H`; `CLUSTER_SCALAR <- WIGHTMAN_SCALAR,GAP_H`; `SPECTRAL_GAP <- GAP_H`; `MASS_GAP_QFTCONTENT <- SPECTRAL_GAP,JOINT_SPEC,WIGHTMAN_SCALAR`; `E1_FRAME <- E1_SCALAR,E,I2,SD_FRAME,WARD_FRAME,AN_FRAME`; `WIGHTMAN_ALL <- WIGHTMAN_SCALAR,E1_FRAME,SHARP_TIME`.

**Wall-I alternative routes.** `FVC_DYADIC <- GAP_H`; `B_TUNING <- P_BOX,M2_TRAJ`; `M_DEG <- B_TUNING`; `GAP_VIA_TUNING <- B_TUNING`; `GAP_VIA_FVC <- FVC_WILSON`; `GAP_VIA_IT <- IT_T,G_ZERO_FLUX,FG_FLUX`.

**Wall-II layer.** `DIAG_BP <- H1,H2_DIAG`; `WALL2_GAP <- DIAG_BP,DEF44,Z_AC`.

**C14 refinement.** `CHANNEL_IB <- I1_EXT,OPE_EXT,SUB,FLOOR`; optional `CHANNEL_IB_SIGMA0 <- I1_EXT,OPE_EXT,SUB,FLOOR,H_VANISH_D6`; in the refined presentation only, `I2 <- CHANNEL_IB`.

### 2.1 Exact frontier table

| Consumer statement | Base frontier | C14-refined frontier |
|---|---|---|
| `OS_BASE`, `SCALAR_SD` | `{BAL,R47}` | unchanged |
| `OPE_WORD` | `{BAL,R47,I1}` | unchanged (`I1 != I1_EXT`) |
| `STRESS_WARD`, `F3` | `{BAL,R47,I2}` | `{BAL,R47,I1_EXT,OPE_EXT,SUB,FLOOR}` |
| `GAP_H`, `E4_COORD`, `SPECTRAL_GAP`, `FVC_DYADIC` | `{BAL,R47,E}` | unchanged |
| `EUCL_SCALAR`, `E1_SCALAR`, `RECON`, `WIGHTMAN_SCALAR`, `CLUSTER_SCALAR`, `JOINT_SPEC` | `{BAL,R47,E,I2}` | `{BAL,R47,E,I1_EXT,OPE_EXT,SUB,FLOOR}` |
| `MASS_GAP_QFTCONTENT` | `{BAL,R47,E,I2}` | `{BAL,R47,E,I1_EXT,OPE_EXT,SUB,FLOOR}` |
| `E1_FRAME` | `{BAL,R47,E,I2,SD_FRAME,WARD_FRAME,AN_FRAME}` | add `{I1_EXT,OPE_EXT,SUB,FLOOR}` in place of `I2` |
| `WIGHTMAN_ALL` | above + `SHARP_TIME` | same replacement |
| `GAP_VIA_TUNING` | `{P_BOX,M2_TRAJ}` | unchanged |
| `GAP_VIA_FVC` | `{FVC_WILSON}` | unchanged |
| `GAP_VIA_IT` | `{IT_T,G_ZERO_FLUX,FG_FLUX}` | unchanged |
| `DIAG_BP` | `{H1,H2_DIAG}` | unchanged |
| `WALL2_GAP` | `{H1,H2_DIAG,DEF44,Z_AC}` | unchanged |
| `CHANNEL_IB` | `{I1_EXT,OPE_EXT,SUB,FLOOR}` | unchanged |
| `CHANNEL_IB_SIGMA0` | `{I1_EXT,OPE_EXT,SUB,FLOOR,H_VANISH_D6}` | unchanged |

### 2.2 Bridge theorem (`PROVED-CONDITIONAL`) and refinement cost (`PROVED`)

The C14 refinement is a sufficient proof route to `I2` only. In the AND-dependency graph, every one of the 11 `I2`-dependent targets has frontier size exactly `base + 3` under refinement; every `I2`-independent node has an identical frontier. Cutting any of the four refinement roots kills `CHANNEL_IB`, `I2`, `STRESS_WARD`, `F3`, scalar `E1`/Wightman, `MASS_GAP_QFTCONTENT`, and `E1_FRAME`, while `OS_BASE`, `OPE_WORD`, `SPECTRAL_GAP`, and `WALL2_GAP` survive. `H_VANISH_D6` is needed only for the optional `σ=0, κ<2` upgrade; `CHANNEL_IB` is derivable without it.

Certified non-reachabilities: `I1` is never an ancestor of `STRESS_WARD`, `F3`, `E1_SCALAR`, `WIGHTMAN_SCALAR`, `MASS_GAP_QFTCONTENT`, or `GAP_H`; `E` is never an ancestor of `OS_BASE`, `TRAJ`, `OPE_WORD`, or `STRESS_WARD`; `I2` is never an ancestor of `GAP_H`, `SPECTRAL_GAP`, `E4_COORD`, or `FVC_DYADIC`; `E` and all refinement roots are never ancestors of `WALL2_GAP`; `H1`, `H2_DIAG`, `DEF44`, `Z_AC` and the Smith-branch roots are mutually unreachable in the gap direction; `BAL`/`R47` are not ancestors of `WALL2_GAP`.

---

## 3. Corrected minimal cuts and erratum E-consumer-1

### 3.1 Source lock

- Ward theorem (`sec07`, `thm:ward`): "Under the hypotheses of Theorem `thm:local-fields(ii)` and the input `(I2)` … the increment-birth bound `(IB)` …" produces the stress tensor `T=xA+yδD+zδS` and the scalar-sector Ward identity/F3. Hence `F3` requires `I2`.
- Euclidean covariance (`sec08`, `thm:euclidean`): the theorem begins "Let `S` be the Schwinger distributions of the curvature frame of Theorem `thm:local-fields`, of the stress tensor `T` of Theorem `thm:ward` and of their derivatives". Thus `T` (and hence `I2`) is built into the theorem statement. Its proof of `(iii)` starts "The scalar sector consists of fields with canonical contact, by the previous step" - step `(ii)` is scalar `O(4)` covariance obtained from F3/twisted identity - and then assumes `(SD)` on two-frame lists, the Ward identity and `(AN)` on one-frame-plus-scalars lists. Therefore frame covariance requires `E` (Hypothesis 10.16 for `(ii)`-`(iv)`), `I2`, `SD2`, `WFRAME`, `ANFRAME`.
- All-frame-list extension (`sec08`, end of `thm:euclidean(iii)`): the extension to all frame-field lists and derivatives additionally assumes `N=0` and that those Schwinger distributions are defined on `C_c^∞(E_n\Δ_n)` with `(F1)-(F2)`, `(W)`, and `(AN)`. This conjunction is named `LIST_EXT`.

### 3.2 Hypergraph and exact cut sets

Open leaves: `I2_DIRECT`, `I1_EXT`, `OPE_EXT`, `SUB`, `FLOOR`, `E_HYP`, `E_SEED`, `SD2`, `WFRAME`, `ANFRAME`, `LIST_EXT`. Source-locked rules:

```
I2            <- I2_DIRECT | I1_EXT + OPE_EXT + SUB + FLOOR
E             <- E_HYP | E_SEED
F3            <- I2
CLUSTER       <- E
SCALAR_E1     <- E + F3
SCALAR_RECON  <- E + SCALAR_E1
FRAME_E1      <- E + I2 + SD2 + WFRAME + ANFRAME          [corrected]
FRAME_E1_ALL  <- E + I2 + SD2 + WFRAME + ANFRAME + LIST_EXT
```

The rules are acyclic. Exact inclusion-minimal cut sets (`PROVED`, full enumeration over `2^11` leaf subsets):

| Target | Inclusion-minimal cut sets | Minimum cardinality |
|---|---|---|
| `F3` | `{I2_DIRECT}`; `{I1_EXT,OPE_EXT,SUB,FLOOR}` | 1 |
| `CLUSTER` | `{E_HYP}`; `{E_SEED}` | 1 |
| `SCALAR_E1`, `SCALAR_RECON` | `{E_HYP|E_SEED}` × `{I2_DIRECT | I1_EXT+OPE_EXT+SUB+FLOOR}`: 4 cuts | 2 |
| `FRAME_E1` | `{E_HYP|E_SEED}` × `{I2_DIRECT | I1_EXT+OPE_EXT+SUB+FLOOR}` × `{SD2,WFRAME,ANFRAME}`: 4 cuts | **5** |
| `FRAME_E1_ALL` | `FRAME_E1` cut × `LIST_EXT`: 4 cuts | **6** |

Every corrected `SCALAR_E1`, `SCALAR_RECON`, `FRAME_E1`, and `FRAME_E1_ALL` cut contains one `I2` alternative. Base `(I1)` is not a leaf and appears in no cut. The refinement is robust across the competing `σ=1`/`σ=0` scenarios for every `κ<1`: the choice `η=(1-κ)/2` satisfies `0<η<1`, `κ+η<1`, and `κ+η<2`.

### 3.3 Erratum E-consumer-1

The earlier hypergraph rule `FRAME_E1 <- E + SD2 + WFRAME + ANFRAME` (and its repetition in a 52-node bridge narrative row) yields exactly two cuts, `{E_HYP,SD2,WFRAME,ANFRAME}` and `{E_SEED,SD2,WFRAME,ANFRAME}`, of size 4, and derives `FRAME_E1` with no `I2` alternative. This contradicts the Ward/Euclidean source lock above and also contradicts the 61-node graph and the 36-node existence contract, whose `E1_FRAME` frontiers already include `I2`. **Correction:** use the four size-5 cuts (or the size-8 variants with the four-root refinement) and add `LIST_EXT` for `FRAME_E1_ALL`. No constant, frontier, or theorem beyond the cut display is affected.

---

## 4. Wall-I / Wall-II verdict and exact constants

- **Wall-I cut.** In the Smith branch, after `BAL,R47`, the single actual-Wilson cut for `GAP_H`, `SPECTRAL_GAP`, `E4_COORD`, and `FVC_DYADIC` is `E` (Hypothesis 10.16, equivalently the seed `D_N(h;ℓ_0)<=2/137` for all `N>=K` on an admissible side with dyadic sides `ℓ_N=2^{j_N}ℓ_0`, `N2^{-j_N}->0`). One-cutoff form: `D_K<=3/274` and `C_B e^{-dK}<=1/274`. With `q=C_* sup_{N>=K}D_N`, `C_*=1708/25`, `s_*=2/137`, `q<=3416/3425`, `1-q>=9/3425`, and spatial-torus gap `m_{ℓ_0}>=ℓ_0^{-1}log(3425/3416)>0`; sharpened `q_new=426149/428125`, `1-q_new=1976/428125>23/5000`. Alternative equivalent/stronger gap routes have their own cuts (`{FVC_WILSON}`, `{P_BOX,M2_TRAJ}`, `{IT_T,G_ZERO_FLUX,FG_FLUX}`); none is discharged by C14. `Epm` and `STEP_INV` do not replace `E` or `R47`.
- **Wall-II cut.** Independent of the Smith branch: `{H1,H2_DIAG,DEF44,Z_AC}` (with the general form also using `BP_loc` obtained from `(H2)_diag`/`BP` plus suffix `Γ`). Constants: `ϖ=min(ϖ_0,1/C_A)/Γ`, official gap `m*=16ϖ/(625e^2ℓ)`, improved `m_imp=ϖ/(16e^2ℓ)`, ratio `625/256`; `q_n=(2+1/n)^4`, `q_2=625/16`, `q_1=81>625/16`, `q_n` strictly decreasing for `n>=2`, `q_n n` strictly increasing, so `m_n>=m*` for `2<=n<=ℓ`. Level-uniform SDPI form: `K=K_β+K_δ/m`, `Γ_∞<=e^{K/n_0}`; boundary `K_δ*=n_0(1-a)^2/2`; interior optimizer `m*=(c+√(c^2+4c(1+a)))/2`, `c=K_δ/n_0`.
- **Wall separation.** No graph path connects `E` to `WALL2_GAP` or any Wall-II root to `SPECTRAL_GAP`/`WIGHTMAN_SCALAR`. C14 refinement reaches neither wall. Model-level `COUNTEREXAMPLE` separators remain constrained: massless free scalar (OPE/Ward/F3/reconstruction without gap), massive scalar plus free Maxwell (scalar gap without full gap), constrained pure-link models showing `E+FVC+(H1)+RP+rank-one transfer` does not imply `(H2)_diag` and `(H2)_diag+BP_loc` does not imply `E`.

---

## 5. Accepted result → consumer edge → constants → missing hypotheses

| Ledger item | Accepted result (label) | Consumer node/edge | Exact constants/content | Missing hypotheses (all OPEN) |
|---|---|---|---|---|
| C14-L1 | Quantile criterion for weighted floor; WPD norm dictionary; tower-martingale loss; minimax correction; Gaussian-determinant retraction (`PROVED` abstract/finite; `COUNTEREXAMPLE` finite-`q` and exponential models; `ERRATUM` E-QFL-1/E-GD-2) | inputs to `FLOOR` and `I1_EXT`; `Q_FLOOR, LF_MASS, GC_CC -> FLOOR` (leaf decomposition) | only `L^1->L^∞` norm `ess sup w/p_G` gives a pointwise atom floor; `FLOOR(f,eps)` iff `Q_j(1-eps)>=c f_j`, sharp `C_*(f,eps)=f/Q_j(1-eps)`, floor exponent `κ_eff(eps)=limsup_j log Q_j(1-eps)/log s_j<1`; large-field upper bound gives only necessary `c_*=2A_0/(1+β_0)=7A_0/4`, not admissibility; one-block centered Gaussian chart gives nested atom mass `>=49/50` and `κ_eff=0`, multi-block threshold `r^2 a_->8Dλ_max log L`; single plaquette `Z=e^{-β}2I_1(β)/β`, `e^{-2β}<ρ_min=e^{-β}β/(2I_1(β))<e^{-β}`; repaired finite-`q` witness `k=t^q,p=1/k^2,w=p^{1-1/q}`; tower loss `+log_L M`; `U_2(1)=(101-14√7)/108`, `U_2<=1427/3822` at `C=1/2` | `FLOOR` decomposed into `(Q-floor)` (`κ_eff(eps)<1`), `(LF-mass)`/`LB-large-field` or mass exclusion, `(GC)+(CC)` (chart confinement/covering or multi-block entropy); `I1_EXT`; worst-case positivity `e^{-48βn^4}` gives `κ=∞` only as a worst-case guarantee, not a no-go on the quantile floor |
| C14-L2 | B4 weight-6 selection and exact first-order channel (`PROVED` finite rep; ambient/bosonic/actual hierarchy carried) | `SUB`; critical `d_C=6` edge feeding `CHANNEL_IB` | `V_4=21,V_5=120,V_{6,big}=780=20+360+400,V_{6,bo}=590,V_6=500=20+270+210`; order-zero `(0,0,53,0)` at `d=0,4,5,6`; first-order `m=1,3,5`: ambient `(1373,6841,19142)` (ambient only), bosonic `(1048,5202,14534)`, actual `B4` `(889,4413,12326)`, `SO(4)` `(234,569,677)`, `O(4)` `(120,291,347)`; splits `36+632+705=1373`, `36+632+380=1048`, `36+473+380=889`; kernel `484=159+325=(632-473)+(705-380)`, module kernel `280=6·15+190`; raw identity `a^{-1}L(1-a)/(L-1)<=2a^{-1}`; low space `142/141`; minimal `{0,4,5}` (`{4,5}` connected) | `OPE_EXT`; `SUB`; optional `H_VANISH_D6` for `σ=0,κ<2`; no multiplicity leaf remains open (the finite exact value is `889`/`234`/`120`; actual Wilson dynamical coefficient remains open) |
| C14-L3 | Channel/subtraction theorem `σ(w,d;κ,θ)`, minimal subtraction, first-order decision (`PROVED` algebra/kinematic) | `CHANNEL_IB -> I2` exponents | `σ=max(7-w-θ,7-d+κ-θ)`; fixed `d_C<=5`: worst `d=6` gives `σ=1`, window `η∈(0,1-κ)` (endpoint iff `P<=K`), nonempty iff `κ<1`; adaptive `m_min=floor(4+κ-θ)+1`, `σ_adapt=1+frac(κ)`; shared `η=(1-κ)/2` robust for `κ<1`; unremoved `d=0,4,5` give `σ=7,3,2` | `I1_EXT,OPE_EXT,SUB,FLOOR`; `H_VANISH_D6` only for stronger window |
| C14-L4 | Ward/F3 from `(I2)`, gap clustering, scalar reconstruction, frame contact gap (`PROVED-CONDITIONAL`; corrected cuts `PROVED`; finite countermodels) | `STRESS_WARD,F3,AN,EUCL_SCALAR,E1_SCALAR,RECON,WIGHTMAN_SCALAR,CLUSTER_SCALAR,JOINT_SPEC,MASS_GAP_QFTCONTENT,E1_FRAME,WIGHTMAN_ALL` | corrected cuts table §3.2; frame contact `dim=10=3+5+1+1`, noncanonical gap `7`; scalar sector `D_0` only; two countermodels: two-vacuum transfer kills replacing `E`, anisotropic `B4` Gaussian `D(1,0,0,0)=1/3 != 625/1587=D(3/5,4/5,0,0)` kills deriving scalar `O(4)` from `E+B4` | `I2` or four-root refinement; `E`; `SD_FRAME,WARD_FRAME,AN_FRAME`; `SHARP_TIME`; `LIST_EXT` for all-frame lists |
| C14-L5 | Weighted `L^p`/conditional-expectation norms, minimax, quantile/scale-adaptive criterion (`PROVED` finite/abstract; boundary repairs) | `FLOOR` shapes | exact `C_p(w)`; quantile feasibility `Q_j(1-eps)>=c f_j` and `κ_eff(eps)<1`; `κ_*^{(L)}=limsup_m log g(L^{-m})/(m log L)<1` in place of pointwise "iff"; scale-adaptive `(S'): sup_m[m(κ(m)+η-1)+(P(m)-K(m))log_L(1+m log L)]<∞`; `κ(m)=1-1/m` fails every fixed `η>0`; finite anomaly `κ(1)=100` gives `sup=199/2` at `η=1/2` | any positive floor with `κ_*^{(L)}<1` uniformly at coarse scales, or quantile `(Q-floor)`; Wilson does not have it |
| C14-L6 | Exact finite-volume density and free-QFT counterexamples (`PROVED`/`COUNTEREXAMPLE`; erratum carried) | negative/positive lemmas on `FLOOR`; cut justification for `E` vs `I2` | exact `N_P=6n^2(n+1)^2<=24n^4` (`N_P(1)=24`), safe band `e^{-2βN_P}<=ρ_B<=e^{2βN_P}`, worst-case floor `>=e^{-12βn^2(n+1)^2}>=e^{-48βn^4}` (`κ=∞` as worst-case only), old `768βn^4` valid but loose factor `16` generally/up to `64` cubes; claimed Jensen lower bound `e^{-βN_P}` is false (`U_p=-I` witness); single-plaquette exact `ρ_min=e^{-β}β/(2I_1(β))`; free-QFT support sets `{0}` vs `{0,m}` | actual Wilson RG-cancellation/quantile floor remains `OPEN`; positivity-only bound is not a no-go on `(Q-floor)` |
| C14-L7 | Separators for non-atomic weights and cap-1 subtraction (`PROVED`/`COUNTEREXAMPLE` abstract) | necessity lemmas for `FLOOR` and `SUB` | cap-1 `e_j=1/w_j>=1` leaves every `d<=5` channel with `T>=1`; unremoved `d<=5` fails every `η>0`; no positive admissible weight on non-atomic spaces | actual Wilson floor/subtraction; no Wilson counterexample claimed |
| C14-L8 | This bridge (`PROVED` graph/cut; `PROVED-CONDITIONAL` bridge; `ERRATUM` E-consumer-1) | all nodes above | exact frontiers/cuts/constants §2-§6 | complete register §6 |

---

## 6. Missing-hypothesis register

| Root | Exact statement | Label | Source locator / credit | Feeds |
|---|---|---|---|---|
| `BAL` | Balaban `(B1)-(B6)` at audited print scope with formal patches | quoted external package; patches `OPEN` | Smith `sec03.tex:131-283`; UV-OS contract | all Smith-branch targets |
| `R47` | Remark 4.7 reading of `(B4)`: comparisons `(2.6)`, summation `(2.46)` with `κ_*>=7`, upper half `(0.31)` every step, lower half on windows `m>=n_0`, envelope | `PROOF SKETCH WITH GAPS` | Smith `sec03.tex:558-598` | all Smith-branch targets |
| `E` / `E_HYP` | Hypothesis 10.16 terminal clustering with rate `m>0`; equivalent to `ker H=CΩ`, `spec H⊂{0}∪[m,∞)` | `OPEN` Wall-I cut | Smith `sec09.tex:834-840` | `GAP_H`, `SPECTRAL_GAP`, `E4_COORD`, `AN`, `FVC_DYADIC`, scalar/frame `E1`, Wightman, mass gap |
| `E_SEED` | `D_N(h;ℓ_0)<=2/137` for all `N>=K` on an admissible side + dyadic sides; one-cutoff `D_K<=3/274` and `C_B e^{-dK}<=1/274` | `OPEN` | Smith `sec09` Prop. 10.76; `C_*=1708/25` | `E`, hence same targets |
| `I1` | joining-scale local-norm OPE input | `OPEN` | Smith Thm 1.1(c), `sec06` | `OPE_WORD` only |
| `I2` / `I2_DIRECT` | increment-birth bound `|Cov_{μ_a}(F_π,D_j)|<=C_{π,η}||χ||_{C^3}L^{(1+η)(j-N)}||I_j||_j/||χ||_∞`, some `η∈(0,1)` | `OPEN` | Smith Prop. `FT`, `sec07.tex:2098-2112` | `STRESS_WARD`, `F3`, `EUCL_SCALAR`, scalar `E1`/reconstruction, frame `E1`, mass-gap QFT content |
| `I1_EXT` | Smith `(I1)` for extended dictionary containing `W_7=a^{-7}R_ν`, renormalized representative, lower-mixing partners, frame fields | `OPEN` | prior weighted-OPE/consumer synthesis | `CHANNEL_IB` → `I2` refinement |
| `OPE_EXT` | repaired `R_ν`-frame OPE: fixed finite dictionary/truncation uniform in `a,N,volume`; coefficient bound; uniform two-sided coincident-subtraction/lower-mixing map; all `d_C<=5` channels identified; connectedness handling of `d_C=0`; remainder `<=C_{n,Ψ}g(r)^n r^{-11}` | `OPEN` | prior OPE synthesis | `CHANNEL_IB` |
| `SUB` | exact coincident subtraction of `{0,4,5}` (`{4,5}` if connectedness kills `d_C=0`), no leftover contact | `OPEN` | Smith low-parts lemma; finite-parts audit | `CHANNEL_IB` |
| `FLOOR` | positive floor `w_j>=c s_j^κ(log 1/s_j)^K` with `κ<1` on receiving atoms, or scale-adaptive `(S')` uniformly; general `κ_*^{(L)}<1`; equivalently (finite/countable atomic model) the atom-mass quantile `κ_eff(eps)<1` | `OPEN` for Wilson; decomposes into the three leaves below | weighted-floor/quantile and scale-adaptive synthesis | `CHANNEL_IB` |
| `Q_FLOOR` | actual joining-scale filtration admits fixed `eps in (0,1)` with `κ_eff(eps)=limsup_j log Q_j(1-eps)/log s_j<1`, i.e. `Q_j(1-eps)>=c s_j^κ(log)^K` for some `κ<1` | `OPEN` (C14-L1 leaf) | quantile theorem; prior weighted-norm synthesis | `FLOOR` |
| `LF_MASS` | `LB-large-field`: matching large-field cell-mass lower bound `q_k>=c_0 exp(-c_*' p(g_k))` with `c_*'<=c_*=7A_0/4`, or proof that long-lived large-field histories are `eps`-negligible in the quantile sense | `OPEN` (C14-L1 leaf) | upper-bound-only counterexample E-QFL-1 | `FLOOR` |
| `GC_CC` | analytic chart confinement/covering for actual Wilson along all scales: conditional ball-mass lower bound for interacting fluctuation law, and either one-block cell covering with `r^2 a_->8Dλ_max log L` or rigorous multi-block/history entropy estimate | `OPEN` (C14-L1 leaf) | Gaussian chart-step analysis; E-GD-2 retraction | `FLOOR` |
| `H_VANISH_D6` | dynamical vanishing or exact subtraction of the `m=1,w=6,d_C=6` coefficient | `OPEN` | B4/weight-6 channel audits | optional `CHANNEL_IB_SIGMA0` only |
| `SD_FRAME` | `(SD)` for lists with two frame insertions and scalar spectators | `OPEN` | Smith `thm:euclidean(iii)` | `E1_FRAME`, `WIGHTMAN_ALL` |
| `WARD_FRAME` | Ward identity on lists of one frame insertion and copies of `S` | `OPEN` | Smith `thm:euclidean(iii)` | `E1_FRAME`, `WIGHTMAN_ALL` |
| `AN_FRAME` | `(AN)` on one-frame-plus-scalars lists | `OPEN` | Smith `thm:euclidean(iii)` | `E1_FRAME`, `WIGHTMAN_ALL` |
| `LIST_EXT` | `N=0` and all frame-field lists defined on `C_c^∞(E_n\Δ_n)` with `(F1)-(F2)`, `(W)`, `(AN)` for derivatives | `OPEN` | Smith `thm:euclidean(iii)` closing sentence | `E1_FRAME_ALL`, `WIGHTMAN_ALL` |
| `SHARP_TIME` | sharp-time operator fields and spatial-coincidence contacts | `OPEN` | Smith `sec10` closing scope | `WIGHTMAN_ALL` |
| `M2_TRAJ` | trajectory/admissibility matching between shooting family and common tuning sequence | `OPEN` bookkeeping | master implication graph | `B_TUNING` equivalences |
| `P_BOX` | one-box pressure `X(T·2^{n_D(β)};β)<=x_*≈3.486e-5` for all `β>1/3` | `OPEN` stronger seed | master implication graph | `B_TUNING`, `GAP_VIA_TUNING` |
| `FVC_WILSON` | finite-box FVC package (zero-flux gap + neutral/thermal trace + flux gap/multiplicity or twist) at one admissible box | `OPEN`, equivalent to `E` up to dyadic box | finite-volume criterion | `GAP_VIA_FVC` |
| `IT_T`, `G_ZERO_FLUX`, `FG_FLUX` | quantitative instantaneous tunneling at fixed `τ∈(0,1)` plus zero-flux gap and flux trace gap | `OPEN` | master implication graph | `GAP_VIA_IT` |
| `H1` | coarse `BP(n_0,1/2)` on diagonal block variables (Cor. 166, `k>=12`, `0<=β_k<=k+2`, `2n_0+4<=L_{0,k}<=exp(2^k/(17k))`) | `PROVED-QUOTE` | master implication graph | `DIAG_BP` |
| `H2_DIAG` | split inequality for all `j=1..k`, intermediate non-Wilson laws included, uniform `C_{A,j}<=C_A`, `∏ C_{B,i}<=Γ` | `OPEN` Wall-II cut | master implication graph | `DIAG_BP`, `WALL2_GAP` |
| `DEF44` | Def. 44 diagonal limit existence and nontriviality `H!=CΩ` | `OPEN` | master implication graph | `WALL2_GAP` |
| `Z_AC` | uniform `Z` bounds and observable/AC regularity | `OPEN` | master implication graph | `WALL2_GAP` |

**Integrated landed results and non-edges.** Landed report finite-representation results fix the exact actual weight-6 dictionary values (`dim V_6=500`; `B4` `889`, `SO(4)` `234`, `O(4)` `120`, all nonzero at `m=1`) and are integrated as annotations/constants on C14-L2; they do not add or remove any graph edge or leaf because `CHANNEL_IB` uses only nonvanishing of the actual first-order channel. Landed report weighted-floor results replace the weight-based `FLOOR` test by the quantile/three-leaf decomposition `Q_FLOOR + LF_MASS + GC_CC -> FLOOR` (named in the register and table) while the graph keeps the single consumer root `FLOOR` for cut purposes; the positivity-only finite-volume floor is not a no-go on `(Q-floor)`. Alternative dilation-defect/`(UPT)`/`(CB0)/(CB1)` routes to `E` and any later report sibling results remain open and are not represented as accepted edges here. No exact actual-`V_6` multiplicity leaf remains open.

---

## 7. Errata and corrections carried

1. **E-consumer-1 (new):** `FRAME_E1` minimal cuts must include one `I2` alternative; old size-4 cuts were missing `I2`. `FRAME_E1_ALL` adds `LIST_EXT`. Graph frontiers that already included `I2` (`E1_FRAME = {…,E,I2,…}`) are confirmed, not changed.
2. **Ambient-vs-actual weight-6 erratum (carried):** `1373` is the ambient `V_{6,big}` first-order multiplicity; the actual dictionary first-order channel is nonzero (`>=3`, explicit `C_6` map), so `σ=1`, `κ<1`. `σ=0, κ<2` holds only for the order-zero residual or under `H_VANISH_D6`. `1373-1048=325`, `1048-889=159`, sum `484`.
3. **Over-coupling erratum (carried):** `I1` is only on `OPE_WORD`; Ward/F3/scalar reconstruction depend on `I2` (+ `E` for `E1`/reconstruction), not base `I1`. The C14 refinement proves `I2` only.
4. **Full-frame scope lock (carried):** reconstruction is scalar sector `D_0` only; frame covariance needs `I2`, `E`, `SD_FRAME`, `WARD_FRAME`, `AN_FRAME`; all-frame lists add `LIST_EXT`; sharp-time fields add `SHARP_TIME`.
5. **Floor / density corrections (carried and updated):** exact block count `N_P=6n^2(n+1)^2<=24n^4`, safe floor `>=e^{-48βn^4}` general / `e^{-12βn^2(n+1)^2}` cubes; `768` is valid but loose by factor 16 (up to 64 on cubes); the claimed Jensen improvement `e^{-βN_P}` is false. **New:** the weight-based `FLOOR-kappa` is equivalent in the finite/countable atomic model to the quantile condition `κ_eff(eps)<1` with sharp `C_*(f,eps)=f/Q_j(1-eps)`; the printed large-field upper bound gives only the necessary exponent threshold `c_*=7A_0/4` and needs `LF_MASS`/`LB-large-field`; the Gaussian-determinant `κ=∞` obstruction is retracted (`E-GD-2`) because `g^D` is fluctuation volume, not atom mass, and one-block chart balls give nested mass `>=49/50`; single-plaquette worst-case `e^{-2β}<ρ_min<e^{-β}` shows the positivity floor is strict and loose, remaining only a worst-case `κ=∞` guarantee, not a no-go on the quantile floor.
6. **Scale-adaptive correction (carried):** pointwise `κ(m)<1` is insufficient; use `(S')`/`(S)`. General floor-loss "iff" needs the `L`-adic sequence limsup `κ_*^{(L)}<1`. Centered `L^1` constant is `0` at trivial atom; minimax boundary `C=1/2` gives `U_2<=1427/3822`.
7. **Weighted-norm counterexample repair (carried):** for finite `q>2`, use `k=t^q`, `p=1/k^2`, `w=p^{1-1/q}` so uniform `L^1->L^q` norm `=1` while `C_WPD=t^2->∞`.
8. **Channel display correction (carried):** per-step prefactor carries `a^{w-5+θ}`; axiom is `σ=max(7-w-θ,7-d+κ-θ)` (no extra `-θ`).
9. **Frame contact gap (carried):** `dim Hom_{B4}(Λ^2,End(V_{19}))=10=3+5+1+1`; canonical `dD` orbit dimension 3 leaves a 7-dimensional noncanonical contact gap unconstrained by scalar F3.

---

## 8. Reproducible checks and credits

- **Run.** `python3 checks.py` (pure Python 3 standard library, deterministic, reads no files) → `checks.log`: `TOTAL PASS=393 FAIL=0`, exit 0. Sections: **S1** 61-node three-layer graph acyclicity, exact base/refined frontiers, refinement cost `+3`, non-reachabilities, auxiliary-root isolation, single-node cuts; **S2** corrected minimal-cut hypergraph, erratum comparison with the old rule, `LIST_EXT` necessity, robustness of `η=(1-κ)/2`; **S3** exact seed/log/sharpened/Wall-II/density/minimax/channel/subtraction/B4 weight-6 (including landed ambient/bosonic/actual/`SO(4)`/`O(4)` tables and kernel splits), quantile-floor constants and frame-contact arithmetic.
- **Limitations.** Checks certify finite rational/algebraic identities, finite graph/hypergraph enumeration, and the stated source-locked dependency bookkeeping. Analytic implications are quoted from the cited theorem statements at their exact scope; no actual-Wilson estimate is verified or refuted.
- **External credits (context only; none used as proof input).** A. T. Smith, "Yang-Mills mass gap", Zenodo 24094979 (CC-BY-4.0); T. Balaban CMP 85/86/99/102/109/116/119/122; an external public claim October package `yang-mills-group/YM` (Apache-2.0; existence only); Shoal `shoal/yang-mills-mass-gap` issues #8/#11 (protocol context); Alpöge-Sussman (no licence, cite only); `hairer/humanise-yang-mills` PR #339 (CC-BY-4.0); `scottnarmstrong/yang-mills-informalization` and `balaban-lean` (Apache-2.0). No unlicensed material copied. Internal credits: prior C14 seed synthesis, weighted-norm/channel/floor synthesis, consumer-DAG audit, Ward/F3 hypergraph and frame-contact obstruction, and landed report finite weight-6 and weighted-floor studies (read-only; all constants independently rechecked in `checks.py` S3).

---

## 9. Exact labels / open leaves

- `PROVED`: 61-node base and refined graph acyclicity; exact frontiers; refinement cost `+3`; single-node cuts and non-reachabilities; corrected minimal-cut theorem (`F3` 2 cuts min 1; `CLUSTER` 2 cuts min 1; `SCALAR_E1`/`SCALAR_RECON` 4 cuts min 2; `FRAME_E1` 4 cuts min 5; `FRAME_E1_ALL` 4 cuts min 6); exact actual weight-6 tables (`889/234/120`, ambient `1373`, bosonic `1048`) and quantile-floor constants; all exact arithmetic in the Integrator card and S3.
- `PROVED-CONDITIONAL`: bridge theorem `{I1_EXT,OPE_EXT,SUB,FLOOR} => CHANNEL_IB => I2` and frontier substitution; refined scalar reconstruction on `{BAL,R47,E,I1_EXT,OPE_EXT,SUB,FLOOR}`; frame reconstruction on that plus `{SD_FRAME,WARD_FRAME,AN_FRAME}`; all-frame list reconstruction plus `LIST_EXT`; sharpened gap rates conditional on `E`/seed.
- `ERRATUM`: E-consumer-1 above; E-QFL-1 (upper-bound-only deterministic floor is insufficient) and E-GD-2 (Gaussian-determinant `κ=∞` retraction) carried from landed report weighted-floor work; carried errata 2-9.
- `COUNTEREXAMPLE` (model/finite only): two-vacuum reflection-positive transfer model; anisotropic `B4` massive Gaussian (`1/3 != 625/1587`); free massless scalar and massive scalar+Maxwell separators; cap-1 and unremoved `d_C<=5` failures; `κ(m)=1-1/m` failure; finite exponential upper-bound-only models; one-plaquette worst-case positivity floor `κ=∞` as a guarantee only.
- `OPEN`: actual 4D SU(2) Wilson `BAL` patches, `R47`, `I1`, `I2`, `E`/Hypothesis 10.16 and seed `D_N<=2/137`, `I1_EXT`, `OPE_EXT`, `SUB`, `FLOOR` (decomposed into `Q_FLOOR`/`κ_eff(eps)<1`, `LF_MASS`/`LB-large-field` or mass exclusion, `GC_CC`/chart confinement-covering or multi-block entropy), `H_VANISH_D6`, `SD_FRAME`, `WARD_FRAME`, `AN_FRAME`, `SHARP_TIME`, `LIST_EXT`, `M2_TRAJ`, `P_BOX`, `FVC_WILSON`, `IT_T`, `G_ZERO_FLUX`, `FG_FLUX`, `H2_DIAG`, `DEF44`, `Z_AC`, actual Wilson dynamical coefficients (including the `m=1,w=6,d_C=6` OPE coefficient), alternative `(UPT)`/`(CB0)/(CB1)` routes to `E`, frame/all-field Wightman reconstruction, mass gap, Clay problem.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
