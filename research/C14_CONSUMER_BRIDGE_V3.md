# C14 Consumer Bridge v3: corrected existence frontier, unified consumer DAG, exact minimal hypothesis packages, and Wall-I / Wall-II separation

## Integrator card

- **Exact claims / labels.**
  1. `PROVED` (finite graph/arithmetic certificate, 335 checks / 0 fail): the unified consumer graph (81 nodes expanded; 78 with collapsed `BAL` plus `UV_FEAS`; 77 with collapsed `BAL` and no `UV_FEAS`) is acyclic and reproduces every prior key frontier exactly - the 22 C14-bridge frontiers, the 14-node `UV_FEAS` frontier delta, and the C14 refinement substitution `I2 → CHANNEL_IB = {I1_EXT, OPE_EXT, SUB, FLOOR}` on every affected node and no other.
  2. `ERRATUM E-C14-B1-1` (repaired `PROVED`): both the merged E/H2 contract and the C14 consumer bridge carry the collapsed existence frontier `OS_BASE = {BAL, R47}` (and downstream `BAL, R47, …`). That frontier omits the constructible parameter node `UV_FEAS` and three named source/reading obligations: the repaired v3 frontier is `{BAL_PRINT, B5_B6_READING, SMITH_45, SMITH_5_11, R47, UV_FEAS}`. Excluding the `PROVED-CONSTRUCTIBLE` `UV_FEAS`, the audit cut is `{BAL_PRINT, B5_B6_READING, SMITH_45, SMITH_5_11, R47}`; the old analytic-only cut `{R47}` was valid only after silently discharging all four printed/line-audit obligations inside `BAL`.
  3. `PROVED` (finite AND/OR enumeration): exact inclusion-minimal sufficient open-hypothesis packages for every consumer target: Ward/F3 `{I2}` or `{I1_EXT, OPE_EXT, SUB, FLOOR}`; coordinate clustering/gap `{E_HYP}` or `{E_SEED}`; scalar `E1`/scalar Wightman the four combinations of one E-alternative with one I2-alternative; frame `E1` additionally `{SD_FRAME, WARD_FRAME, AN_FRAME}`; Wall-II gap `{H2_DIAG, DEF44, Z_AC}`; H2-to-existence bridge adds `{H2_DIAG, FB, RB}`. Exact agreement with the independently enumerated Ward/reconstruction cut sets.
  4. `PROVED-CONDITIONAL` (bridge theorem): the C14 refinement is a sufficient proof route to `I2` only; it reaches `STRESS`/`F3`/`MASS_GAP_QFTCONTENT` and scalar Wightman content through `I2`, and never reaches `OS_BASE`, `GAP`, `E4_COORD`, `SPECTRAL_GAP`, `FVC_DYADIC`, `GAP_SEED`, `WALL2_GAP`, or `BRIDGE_H2`. Every C14 root remains an independent open leaf; `H_VANISH_D6` is optional and only upgrades `CHANNEL_IB_SIGMA0`.
  5. `OPEN` (actual 4D SU(2) Wilson): `BAL_PRINT` patches, `B5_B6_READING`, `SMITH_45`, `SMITH_5_11`, `R47`, `I1`, `I2`, `I1_EXT`, `OPE_EXT`, `SUB`, `FLOOR`, `E_HYP`, `E_SEED`, `H1` range audits, `H2_DIAG`, `DEF44`, `Z_AC`, `FB`, `RB`, frame and sharp-time inputs, `H_VANISH_D6`, all Wall-I alternates; actual existence, Ward/F3, scalar/full Wightman reconstruction, mass gap and Clay remain `OPEN`.
  6. `PROVED` finite multiplicity adoption (from the landed weight-6 multiplicity adjudication, non-load-bearing for the graph): actual `B4` first-order multiplicity `889` in `dim V_6 = 500`; `1048` is exact for the bosonic quotient `V_6bos` (`dim 590`); `1373` is ambient `V_6big` (`dim 780`). Any nonzero actual value forces `sigma = 1`, `kappa < 1`.
- **Scope.** Consumer logic, exact finite graph/frontier/cut cryptography and exact rational/algebraic constants only. No actual 4D SU(2) Wilson estimate, Ward/F3 theorem, Wightman reconstruction, or mass gap is proved or refuted; no toy, model, finite-volume, or conditional implication is promoted to an actual-Wilson theorem.
- **Key constants.** Existence/seed: `C_* = 1708/25`, `s_* = 2/137`, `C_* s_* = 3416/3425`, `1 − 3416/3425 = 9/3425`, `3/274 + 1/274 = 2/137`, `26311/10^7 < log(3425/3416) < 26312/10^7`, `C_new = 426149/6250`, `q_new = 426149/428125`, `1 − q_new = 1976/428125 > 23/5000`; exact-optimal dyadic seed `C_opt = 68.1822091741044…`, `s_opt ∈ (14658165750861829/10^18, 14658165750861830/10^18)`, `2/137 < 25/1708 < s_opt < 6250/426149`, gap `> 93/(20000ℓ₀) > 29/(6250ℓ₀) > 23/(5000ℓ₀) > log(3425/3416)/ℓ₀`. Channel/subtraction: `σ(w,d;κ,θ) = max(7−w−θ, 7−d+κ−θ)`, table `d = 0,4,5,6,7,8 → 7,3,2,1,0,0` at `(w,κ,θ)=(7,0,0)`, fixed-`d≤5` worst `σ=1`, `κ<1`; adaptive `m_min = ⌊4+κ⌋+1 = 5+⌊κ⌋`, `σ_adapt = 1+frac(κ)`; unique inclusion-minimal subtraction `{0,4,5}` (`{4,5}` connected), low space `142 = 1+21+120` (`141` connected); raw `raw(m=1,w=6,d=6) = raw(m=0,w=7,d=6) = a^{-1}L(1−a)/(L−1) ≤ 2a^{-1}`; `raw_d7 = N`, `raw_{d≥8} ≤ 1/(L−1)`; `dim V_4=21`, `V_5=120`, `V_6big=780`, `V_6bos=590`, `V_6=500`; `Hom(R^4⊗V_4,V_d)=(0,0,53,0)` for `d=0,4,5,6`; `1373 = 36+632+705`, `1048 = 36+632+380`, `889 = 36+473+380`, `1373−889 = 484 = 159+325`, `780−500 = 280 = 90+190`; frame contact `10 = 3+5+1+1`, noncanonical gap `7`. Density/floor: exact `N_P = 6n²(n+1)² ≤ 24n⁴` (`N_P(1)=24`), safe floor `e^{−2βN_P} ≥ e^{−12βn²(n+1)²} ≥ e^{−48βn⁴}` (old `768` factor 16 loose generally, up to 64 on cubes), positivity-only `κ=∞`. Minimax: `U_2(1) = (101−14√7)/108 ∈ (9/16,19/32)`, boundary `C=1/2: U_2 ≤ 1427/3822 = 3/8 − 25/15288`, iterates `3/4 > 39/64 > 8463/16384 > 1/2`. Wall-I: `E ⇔ (B_*)`, `x0 = 13/5000`, `δ_10^max = 25/1708·(3416/3425)^1024 > 1/8192`, repaired `δ_11^max < 1/8192`, `MAC(2): X ≤ 1/35072 ⇒ D(2S) ≤ 2/137`, rational `Φ_*(13/5000) < 2/137`. Wall-II: `m_imp/m_* = 625/256`, `q_2 = 625/16`, `ϖ = min(1/2,1/C_A)/Γ`.
- **Files.** `REPORT.md`; `checks.py` (pure Python 3 stdlib, deterministic, no file reads); `checks.log` (`TOTAL PASS=335 FAIL=0`, sections S0-S5); `CLAIM.md`.
- **One-line public summary.** A unified C14/Wall-I/Wall-II/existence consumer DAG repairs the collapsed `OS_BASE` frontier to six named roots, certifies exact minimal open-hypothesis packages for every consumer target, and confirms that C14 discharges neither wall nor any existence-core input.
- **Opening exploited.** The 52-node C14 consumer bridge; the 37-node UV-OS graph with `UV_FEAS`; the merged 48-node E/H2 contract; the existence-frontier erratum; exact Ward/F3/reconstruction cut sets; the accepted C14 Chief synthesis and finite/kinematic results; the exact-optimal dyadic seed results; the C15 repaired `(UPT) ⇒ E` consumer bridge; and the landed weight-6 multiplicity adjudication.
- **Ledger item moved.** `C14-L8` (Bridge to C11/C12/C15/E/mass gap): advanced from the conditional 52-node bridge to consumer bridge v3 - repaired six-node existence frontier, exact minimal open-hypothesis packages for all consumer targets, exact single-node cuts and non-reachabilities, and confirmed no-discharge of Wall-I, Wall-II, or the UV-OS existence core. Consumer edge content for C14-L1..L7 attached with exact constants and all missing hypotheses named; C14-L2/L3 finite multiplicity recorded as `889` (`B4`).

---

## 1. Opening exploited → result → ledger status change

- **Opening.** The C14 bridge v1 integrated the UV-OS graph, the Smith `E` branch and the One Cube Wall-II branch, but carried two stale edges: (i) the Existence-OS `BAL` package was still a single collapsed root, although the C13 frontier audit had shown `{BAL,R47}` hides `{B5,B6}_reading`, `Smith §4.5` and `Smith §5-11`, and the UV-OS bridge had added `UV_FEAS`; (ii) the merged E/H2 contract separated `E_HYP` from `E_SEED` and added `BRIDGE_H2`/`FB`/`RB`, but was never joined back to the C14 refinement and its cut sets. The C14 bridge v1 therefore reported `OS_BASE = {BAL,R47}` for a graph that was no longer the most audited existence contract.
- **Result.** A single unified 81-node consumer DAG has three existence-display modes (`collapsed`, `UV_FEAS`, `expanded`), two C14 modes (base/refined), and two E modes (`E_HYP` direct / `E_SEED → E_DISCHARGE → E_HYP`). It reproduces all prior frontiers, exposes the collapsed-frontier erratum, proves the exact `UV_FEAS` 14-node delta on the core, certifies all single-node cuts and non-reachabilities, and enumerates exact inclusion-minimal open-hypothesis packages for every target. C14 attaches only to `I2` via `CHANNEL_IB`; the exact minimal packages show `{I2}` and `{I1_EXT, OPE_EXT, SUB, FLOOR}` are parallel sufficient routes, and every other consumer input (`E_HYP`/`E_SEED`, frame inputs, Wall-II inputs, `FB`/`RB`) is untouched by C14.
- **Erratum E-C14-B1-1.** The C14 bridge v1 frontier table (and the merged E/H2 contract's frontier table) prints `OS_BASE` frontier `{BAL,R47}`. Corrected full source frontier: `{BAL_PRINT, B5_B6_READING, SMITH_45, SMITH_5_11, R47, UV_FEAS}`; audit cut excluding constructible `UV_FEAS`: `{BAL_PRINT, B5_B6_READING, SMITH_45, SMITH_5_11, R47}`. The collapsed display is a valid abbreviation only if `BAL` is explicitly defined to contain all four sub-premises and `UV_FEAS` is silently discharged; it is not a complete human-audit frontier.
- **Ledger status change.** `C14-L8`: `BRIDGED-CONDITIONAL (v3)` - existence frontier corrected; exact packages certified; C14 non-reachability to both walls and the existence core certified; every actual-Wilson root remains `OPEN`. Proposed consumer-edge change: keep `C14-L2/L3` finite multiplicity as `889` (`B4`) with `1048` (`V_6bos`) and `1373` (`V_6big`) scoped; no consumer constant changes because nonvanishing alone forces `σ=1, κ<1`.

---

## 2. Unified consumer DAG: exact frontiers and the corrected existence cut

### 2.1 Existence display modes and `UV_FEAS` delta

The existence core follows the UV-OS bridge: `BAL → T48_14 → B4plus → T48_5 → TRAJ → {CS, LF} → OS_BASE`. Three display modes are certified:

| Mode | Existence sources | `OS_BASE` frontier | Nodes |
|---|---|---|---:|
| `collapsed` (C14 bridge v1) | `BAL`, `R47` | `{BAL, R47}` | 77 |
| `UV_FEAS` (C13 37-node graph) | `BAL`, `R47`, `UV_FEAS` | `{BAL, R47, UV_FEAS}` | 78 |
| `expanded` (v3) | `BAL_PRINT`, `B5_B6_READING`, `SMITH_45`, `SMITH_5_11`, `R47`, `UV_FEAS` | `{BAL_PRINT, B5_B6_READING, SMITH_45, SMITH_5_11, R47, UV_FEAS}` | 81 |

Adding `UV_FEAS` to the collapsed graph changes exactly the 14 downstream core nodes `{T48_5, TRAJ, CS, LF, OS_BASE, STRESS, OPE, GAP, E4_COORD, E1_SCALAR, WIGHTMAN_SCALAR, CLUSTER_SCALAR, E1_FRAME, WIGHTMAN_ALL}` by exactly `{UV_FEAS}`; `T48_14` and `B4plus` are unchanged. In the expanded graph, `UV_FEAS` is `PROVED-CONSTRUCTIBLE` (choose `β_B = 1/7`, then any `0 < γ² ≤ 15/(49D')`), so it is not an open/gap leaf; the remaining five roots are the audit cut. The four sub-premise nodes are named obligations, not discharged theorems: `BAL_PRINT` is the printed/OCR-scanned Balaban package with formal citation patches, `B5_B6_READING` is the line-level `(B5)/(B6)` reading, `SMITH_45` is the §4.5 finite-dimensional/complex analysis and one-loop chain (Lean identification only partial), `SMITH_5_11` is the §5-11 estimate package, and `R47` is the Remark 4.7 reading (`PROOF SKETCH WITH GAPS`).

### 2.2 Full frontier substitution table

Let `E = {BAL_PRINT, B5_B6_READING, SMITH_45, SMITH_5_11, R47, UV_FEAS}` (repaired existence frontier) and `R = {I1_EXT, OPE_EXT, SUB, FLOOR}` (C14 refinement). Base = no C14 refinement; Refined replaces `I2` by `CHANNEL_IB` with parents `R` on every node where `I2` appears.

| Consumer target | Base full frontier (v3) | Refined full frontier (v3) |
|---|---|---|
| `OS_BASE`, `SCALAR_SD` | `E` | unchanged |
| `OPE` | `E ∪ {I1}` | unchanged |
| `STRESS`, `F3` | `E ∪ {I2}` | `E ∪ R` |
| `GAP`, `E4_COORD`, `AN`, `SPECTRAL_GAP`, `FVC_DYADIC` | `E ∪ {E_HYP}` | unchanged |
| `GAP_SEED` | `E ∪ {E_SEED}` | unchanged |
| `EUCL_SCALAR`, `E1_SCALAR`, `RECON`, `WIGHTMAN_SCALAR`, `JOINT_SPEC`, `CLUSTER_SCALAR`, `MASS_GAP_QFTCONTENT` | `E ∪ {E_HYP, I2}` | `E ∪ {E_HYP} ∪ R` |
| `E1_FRAME` | `E ∪ {E_HYP, I2, SD_FRAME, WARD_FRAME, AN_FRAME}` | `E ∪ {E_HYP, SD_FRAME, WARD_FRAME, AN_FRAME} ∪ R` |
| `WIGHTMAN_ALL` | `E ∪ {E_HYP, I2, SD_FRAME, WARD_FRAME, AN_FRAME, SHARP_TIME}` | `E ∪ {E_HYP, SD_FRAME, WARD_FRAME, AN_FRAME, SHARP_TIME} ∪ R` |
| `DIAG_BP`, `BP_LOC`, `GAP_H2` | `{H1, H2_DIAG}` | unchanged |
| `WALL2_GAP` | `{H1, H2_DIAG, DEF44, Z_AC}` | unchanged |
| `BRIDGE_H2` | `E ∪ {H1, H2_DIAG, FB, RB}` | unchanged |
| `CHANNEL_IB` | `R` | `R` |
| `CHANNEL_IB_SIGMA0` | `R ∪ {H_VANISH_D6}` | same |
| `GAP_VIA_TUNING` | `{P_BOX, M2_TRAJ}` | unchanged |
| `GAP_VIA_FVC` | `{FVC_WILSON}` | unchanged |
| `GAP_VIA_IT` | `{IT_T, G_ZERO_FLUX, FG_FLUX}` | unchanged |

`H1` is a quoted external input (`PROVED-QUOTE` under Cor. 166's stated diagonal range `k ≥ 12`, `0 ≤ β_k ≤ k+2`, `2n_0+4 ≤ L_{0,k} ≤ exp(2^k/(17k))`), so the open Wall-II cut after discharging `H1` is `{H2_DIAG, DEF44, Z_AC}`. `UV_FEAS` is likewise discharged (constructibly). No other node has a hidden discharge.

### 2.3 Non-reachability and single-node cuts (`PROVED` on the graph)

- `I1` is not an ancestor of `STRESS`, `WIGHTMAN_SCALAR`, `GAP`, or `SPECTRAL_GAP`; it only reaches `OPE`.
- `E_HYP` is not an ancestor of `OS_BASE`, `OPE`, or `STRESS`; `E_SEED` is not an ancestor of `OS_BASE`.
- `I2` is not an ancestor of `GAP`, `SPECTRAL_GAP`, `E4_COORD`, or `FVC_DYADIC`.
- Each C14 root `r ∈ R` is an ancestor of `CHANNEL_IB`, `I2`, `STRESS`, `WIGHTMAN_SCALAR`, and `MASS_GAP_QFTCONTENT` in the refined graph, and is never an ancestor of `OS_BASE`, `GAP`, `SPECTRAL_GAP`, `GAP_SEED`, `WALL2_GAP`, or `BRIDGE_H2`.
- Every Wall-II root `{H1, H2_DIAG, DEF44, Z_AC, FB, RB}` is not an ancestor of `WIGHTMAN_SCALAR`; `H1/H2_DIAG/DEF44/Z_AC/FB/RB` are not ancestors of `GAP`, `GAP_SEED`, `OPE`, or `STRESS` (with `H2_DIAG, FB, RB` not ancestors of `OPE`/`STRESS`).
- Removing any single C14 root kills `CHANNEL_IB`, `I2`, `STRESS`, `WIGHTMAN_SCALAR`, `MASS_GAP_QFTCONTENT` while keeping `GAP`, `SPECTRAL_GAP`, `OS_BASE`, and `GAP_SEED`.
- Removing `E_HYP` kills `GAP`, `SPECTRAL_GAP`, and `WIGHTMAN_SCALAR` while keeping `GAP_SEED`, `OS_BASE`, `OPE`, `STRESS`. Removing `E_SEED` kills only `GAP_SEED` and keeps `GAP`/`WIGHTMAN_SCALAR` (via `E_HYP`). Removing `R47` or any expanded existence sub-premise kills every existence-core consumer while keeping `WALL2_GAP` derivable.
- Removing `H2_DIAG` kills `WALL2_GAP`, `BRIDGE_H2`, `BP_LOC`, `GAP_H2`, and keeps the entire Smith branch (`WIGHTMAN_SCALAR`, `MASS_GAP_QFTCONTENT`). Removing `DEF44` or `Z_AC` kills only `WALL2_GAP`; removing `FB` or `RB` kills only `BRIDGE_H2`. No external or model node reaches any Wilson conclusion.

---

## 3. Exact minimal sufficient open-hypothesis packages

Factoring out the baseline existence audit package `E_A = {BAL_PRINT, B5_B6_READING, SMITH_45, SMITH_5_11, R47}` (the expanded frontier minus the constructible `UV_FEAS`) and the discharged `H1`, the inclusion-minimal packages are:

| Consumer target | Minimal sufficient open-hypothesis package(s) (over baseline where applicable) | Min size |
|---|---|---:|
| `OS_BASE`, `SCALAR_SD` | `∅` (baseline `E_A` only) | 0 |
| `OPE` | `{I1}` | 1 |
| `STRESS`, `F3` | `{I2}`; `{I1_EXT, OPE_EXT, SUB, FLOOR}` | 1 |
| `GAP`, `E4_COORD`, `SPECTRAL_GAP`, `FVC_DYADIC` | `{E_HYP}`; `{E_SEED}` | 1 |
| `GAP_SEED` | `{E_SEED}` | 1 |
| `EUCL_SCALAR`, `E1_SCALAR`, `RECON`, `WIGHTMAN_SCALAR`, `JOINT_SPEC`, `CLUSTER_SCALAR`, `MASS_GAP_QFTCONTENT` | `{E_HYP, I2}`; `{E_SEED, I2}`; `{E_HYP} ∪ R`; `{E_SEED} ∪ R` | 2 |
| `E1_FRAME` | above four packages plus `{SD_FRAME, WARD_FRAME, AN_FRAME}` | 5 |
| `WIGHTMAN_ALL` | above four packages plus `{SD_FRAME, WARD_FRAME, AN_FRAME, SHARP_TIME}` | 6 |
| `DIAG_BP`, `BP_LOC`, `GAP_H2` | `{H2_DIAG}` (H1 quoted) | 1 |
| `WALL2_GAP` | `{H2_DIAG, DEF44, Z_AC}` (no existence baseline) | 3 |
| `BRIDGE_H2` | baseline `E_A` + `{H2_DIAG, FB, RB}` | 3 |
| `CHANNEL_IB` | `{I1_EXT, OPE_EXT, SUB, FLOOR}` | 4 |
| `CHANNEL_IB_SIGMA0` | `{I1_EXT, OPE_EXT, SUB, FLOOR, H_VANISH_D6}` | 5 |
| `GAP_VIA_TUNING` | `{P_BOX, M2_TRAJ}` | 2 |
| `GAP_VIA_FVC` | `{FVC_WILSON}` | 1 |
| `GAP_VIA_IT` | `{IT_T, G_ZERO_FLUX, FG_FLUX}` | 3 |

The enumeration is over the four graph variants `(base, refined) × (E_HYP direct, E_SEED → E_DISCHARGE → E_HYP)`, taking minimal elements under set inclusion. The scalar Ward/F3 minimum is `{I2}`; scalar reconstruction minimum is `{E_HYP, I2}` or `{E_SEED, I2}`; frame `E1` remains strictly farther at size 5; full Wightman at size 6. The Wall-II gap cut is independent of the existence baseline and C14.

---

## 4. Accepted C14 results → consumer edges → exact constants → missing hypotheses

| C14 item | Accepted result (label) | Consumer edge | Exact constants | Missing hypotheses (all `OPEN` for Wilson) |
|---|---|---|---|---|
| C14-L1 | weighted `(I1)`/density floor/operator-representative results: only `L¹→L∞` weighted conditional expectation yields an atom floor; finite-`q` norms fail (`m=k²`/repaired `k=t^q` witnesses); tower-martingale costs `+log_L M`; literal `varpi` fails (`c_eff ≥ 7A₀/4`); scale-adaptive criterion on `L`-adic sequence; `U_2`, boundary `1427/3822` (`PROVED` finite/abstract) | inputs to `FLOOR` and `I1_EXT` | `C_p(w)=max_A w(A)/ν(A)^{1/p}`; `C_WPD(w)=ess sup w/p_G`; `U_2(1)=(101−14√7)/108`; boundary `1427/3822`; density `N_P=6n²(n+1)²≤24n⁴`, floor `e^{−48βn⁴}`, `κ=∞` positivity-only | actual-Wilson `I1_EXT` and finite-`κ<1` floor `FLOOR`; `(I1)`; no positivity-only proof can supply finite `κ` |
| C14-L2 | B4 weight-6 selection and multiplicity: order-zero `(0,0,53,0)`; ambient first-order `1373`; bosonic `1048`; actual `B4` dictionary `889` (`V_6=500`, landed adjudication); exact raw identity `raw(m=1,w=6,d=6)=raw(m=0,w=7,d=6)=a^{-1}L(1−a)/(L−1)`; finite-part poles only at `d_C=5,7` (`PROVED` finite) | `SUB`, `OPE_EXT`, `CHANNEL_IB` | `dim V_4=21`, `V_5=120`, `V_6big=780`, `V_6bos=590`, `V_6=500`; `1373=36+632+705`, `1048=36+632+380`, `889=36+473+380`; `1373−889=484=159+325`; low dim `142=1+21+120` (`141` connected); unique minimal `{0,4,5}` | actual Wilson coincident subtraction of all `d_C≤5` (`OPE_EXT`, `SUB`); exact `O(4)`-refined multiplicity beyond `B4` is not computed; `d_C=0` connectedness |
| C14-L3 | channel/subtraction theorem `σ(w,d;κ,θ)=max(7−w−θ, 7−d+κ−θ)`; `σ<2 ⇔ w+θ>5` and `m+θ>4+κ`; adaptive `m_min=⌊4+κ−θ⌋+1`; fixed `d_C≤5` worst `d_C=6` gives `σ=1`, threshold `κ<1`; `(IB_η)` robust across `σ=1`/`σ=0` at `η=(1−κ)/2`; tail iff `Σ c_d L^{−d}<∞` (`PROVED` algebra) | `CHANNEL_IB → I2` exponents | `σ = 7−min(w+θ, d−κ+θ)`; table `d=0,4,5,6,7,8 → 7,3,2,1,0,0`; `raw_d7=N`, `raw_{d≥8}≤1/(L−1)`; `η_max=1−κ` at `m=5,θ=0`; adaptive `σ_adapt=1+frac(κ)`, `η_max=1−frac(κ)` | actual-Wilson `OPE_EXT`, `SUB`, `FLOOR`, `I1_EXT`; optional `H_VANISH_D6` for `σ=0,κ<2`; base `(I1)` not used on this edge |
| C14-L4 | Ward/F3 from `(I2)`, gap clustering and scalar Wightman reconstruction: source-locked DAG; minimal cuts `{I2}`/`R` for F3; `{E_HYP}`/`{E_SEED}` for clustering; `{E,I2}` combinations for scalar `E1`/reconstruction; frame adds `{SD_FRAME,WARD_FRAME,AN_FRAME}`; source statement omits `(I2)` in literal reconstruction theorem (it enters via `E1`); finite countermodels: two-vacuum RP, anisotropic `B4` Gaussian (`PROVED-CONDITIONAL`; `COUNTEREXAMPLE` finite) | `STRESS`, `F3`, `EUCL_SCALAR`, `E1_SCALAR`, `RECON`, `WIGHTMAN_SCALAR`, `CLUSTER_SCALAR`, `JOINT_SPEC`, `MASS_GAP_QFTCONTENT`; `E1_FRAME` | `dim Hom_{B4}(Λ²,End(V_{19}))=10=3+5+1+1`, noncanonical gap `7`; `D(1,0,0,0)=1/3 ≠ 625/1587=D(3/5,4/5,0,0)` for `D(p)^{-1}=1+Σp_i²+Σp_i⁴`; frontier table §2.2 | `I2` (or `R`), `E_HYP`/`E_SEED`, `SD_FRAME`, `WARD_FRAME`, `AN_FRAME`, `SHARP_TIME`; scalar sector `D_0` only |
| C14-L5 | weighted `L^p`/conditional-expectation norms, minimax floor loss, scale-adaptive criterion; boundary repairs (`L`-adic limsup; centered `L¹` at trivial atom is `0`; signed/sparse/fixed-`j` anomalies) (`PROVED` finite/abstract) | `FLOOR` all shapes | `E_{N,j}(η)=m(κ_j+η−1)+(P_j−K_j)log_L(1+m log L)−j`; `(S′): sup_m m(κ(m)+η−1)+(P(m)−K(m))log_L(1+m log L)<∞`; `κ(m)=1−1/m` fails every fixed `η>0` | actual Wilson floor with `κ<1` or `(S′)` |
| C14-L6 | finite-volume density/OPE tests and free-QFT separators: exact block count `N_P=6n²(n+1)²`, safe band `e^{−2βN_P} ≤ ρ_B ≤ e^{2βN_P}`, floor `e^{−12βn²(n+1)²} ≥ e^{−48βn⁴}` (`κ=∞`); Jensen lower-bound claim `e^{−βN_P}` false (wrong direction; `U_p=−I` witness); free massless scalar OPE/Ward/F3/reconstruction without gap; massive scalar + Maxwell scalar gap without full gap (`PROVED`/`COUNTEREXAMPLE`) | negative lemmas on `FLOOR`; independence/cut rationale for `E` vs `I2` | corrected density constants above; free-QFT support sets `{0}` vs `{0,m}` | actual Wilson RG-cancellation floor `OPEN`; no toy-to-Wilson promotion |
| C14-L7 | separators/counterexamples for non-atom weights and cap-1 subtraction: non-atomic spaces admit no positive admissible weight; cap-1 weights `w≤1` cannot rescue any unremoved `d_C≤5` channel (`e_j=1/w_j≥1`); finite-order log accuracy never gives `σ<2`; `κ_*=1` fails every fixed `η>0` (`PROVED`/`COUNTEREXAMPLE` abstract) | necessity lemmas on `SUB` and `FLOOR` | `Raw_d[e]=a^{−p}Σ_j L^{−pj}e_j(1+(N−j)M)^P`; `e_j≥1 ⇒ T≥1`; `κ_*=1` witness `L=2,N=200,K=5,η=1/2` | actual Wilson floor/subtraction; no Wilson counterexample claimed |
| C14-L8 | **this bridge v3**: unified corrected consumer DAG, exact minimal packages, erratum E-C14-B1-1, Wall-I/II/existence separation | all frontier/cut edges above | exact constants §1 and §4 | full register in §5 |

**Wall-I / Wall-II / constructive-existence consequence.**

- **Wall-I (`E`):** `E_HYP = Hypothesis 10.16` is the direct clustering root; `E_SEED = {D_N(h;ℓ0)≤2/137 for all N≥K}` implies `E_HYP` by `E_DISCHARGE` with `C_*=1708/25`, `q_new=426149/428125`, rate `m_{ℓ0} = ℓ0^{-1} log(1/Q) ≥ ℓ0^{-1} log(3425/3416) > 0`; the exact-optimal transfer strengthens this to `> 93/(20000ℓ0) > 29/(6250ℓ0)`. Wall-I equivalence `E ⇔ (B_*)` uses `x0=13/5000`, `δ_10^max > 1/8192` (erratum repaired at `j=11`), and MAC(2) `X≤1/35072 ⇒ D(2S)≤2/137`. The C15 repaired alternative (`(UPT) ⇒ (R₀)`, `(UPT) ⇒ E`; two-box identity constant 17; round trip `17/15`) is an additional `OPEN`-root conditional route, not a discharge. C14 roots never appear in the Wall-I cut `E_HYP`/`E_SEED`, and `I2`/`C14` cannot imply `E`.
- **Wall-II (`WALL2_GAP`):** full frontier `{H1, H2_DIAG, DEF44, Z_AC}`; with `H1` quoted, open cut `{H2_DIAG, DEF44, Z_AC}`; gap constants `m_* = 16ϖ/(625e²ℓ)`, improved `m_imp = ϖ/(16e²ℓ)`, ratio `625/256`, `ϖ = min(1/2,1/C_A)/Γ`, `q_2=625/16`. The separate `BRIDGE_H2` frontier is `E ∪ {H1, H2_DIAG, FB, RB}` (open package `{H2_DIAG, FB, RB}` over `E_A`); C14 does not enter it. No cross-wall arrow exists in either direction.
- **Constructive existence core:** repaired frontier `E = {BAL_PRINT, B5_B6_READING, SMITH_45, SMITH_5_11, R47, UV_FEAS}` with audit cut `E_A`; `UV_FEAS` constructible (`β_B=1/7`, `0<γ²≤15/(49D')`), witness failure at `β_B=1/100`: `D'γ²=45/686>201/10000=R1(1/100)`. C14 has no edge into this core; C14 only enters QFT content through the `I2` refinement.
- **Clay statement:** `OS_BASE` needs `E_A`; `OPE` adds `I1`; `STRESS/F3` adds `{I2}` or `R`; `GAP` adds `{E_HYP}` or `{E_SEED}`; scalar reconstruction adds one E-package and one I2-package; full Wightman adds frame + sharp-time inputs; Wall-II gap needs `{H2_DIAG, DEF44, Z_AC}` independently. All actual-Wilson inputs remain `OPEN`.

---

## 5. Missing-hypothesis register

| Root | Exact statement / status | Label | Feeds |
|---|---|---|---|
| `BAL_PRINT` | printed/OCR Balaban `(B1)-(B6)` package with formal citation patches | `PRINTED_INPUT` + patches | all existence-core targets |
| `B5_B6_READING` | line-level `(B5)/(B6)` reading | `OPEN` line-audit | all existence-core targets |
| `SMITH_45` | Smith §4.5 finite-dimensional/complex analysis and one-loop chain | `OPEN` line-audit (Lean identification partial) | all existence-core targets |
| `SMITH_5_11` | Smith §5-11 estimate package | `OPEN` line-audit | all existence-core targets |
| `R47` | Remark 4.7 reading of `(B4)`: comparisons `(2.6)`, summation `(2.46)` with `κ_*≥7`, upper half `(0.31)` every step, lower half on windows `m≥n0=⌈8E/A_L⌉` | `PROOF SKETCH WITH GAPS` | all existence-core targets |
| `UV_FEAS` | parameter feasibility: `0<β_B≤1/7`, order lock, `D'γ²≤R1(β_B)`, `(γ²+C_{κ_*})γ^4≤θ_B`, γ smallness | `PROVED-CONSTRUCTIBLE` (take `β_B=1/7`, `γ²≤15/(49D')`) | `T48_5` (not an open cut) |
| `I1` | joining-scale local-norm OPE input | `OPEN` | `OPE` only |
| `I2` | increment-birth bound `|Cov_{μ_a}(F_π,D_j)| ≤ C_{π,η}||χ||_{C^3}L^{(1+η)(j−N)}||I_j||_j/||χ||_∞`, some `η∈(0,1)` | `OPEN` | `STRESS`, `F3`, scalar E1/Wightman |
| `I1_EXT` | Smith `(I1)` for extended dictionary containing `W_7=a^{−7}R_ν`, its renormalized representative, lower-mixing partners, frame fields | `OPEN` | `CHANNEL_IB → I2` refinement |
| `OPE_EXT` | repaired `R_ν`-frame OPE: fixed finite dictionary/truncation uniform in `a,N,volume`; coefficient bound; uniform two-sided coincident subtraction/lower-mixing map; exact `d_C≤5` identification; connectedness handling of `d_C=0`; remainder `≤ C_{n,Ψ}g(r)^n r^{−11}` | `OPEN` | `CHANNEL_IB` |
| `SUB` | exact coincident subtraction of `{0,4,5}` (`{4,5}` if connectedness kills `d_C=0`), no leftover contact | `OPEN` | `CHANNEL_IB` |
| `FLOOR` | positive floor `w_j ≥ c s_j^κ (log 1/s_j)^K` with `κ<1` on receiving atoms, or scale-adaptive `(S′)` uniformly in coarse scale, or general `κ_*^{(L)}<1` | `OPEN` for Wilson | `CHANNEL_IB` |
| `H_VANISH_D6` | dynamical vanishing or exact subtraction of the first-order `m=1,w=6,d_C=6` coefficient | `OPEN` | optional `CHANNEL_IB_SIGMA0` only |
| `E_HYP` | Hypothesis 10.16 terminal clustering with rate `m>0`, equivalently `ker H=CΩ` and `spec H⊂{0}∪[m,∞)` | `OPEN` (Wall-I cut) | `GAP`, `SPECTRAL_GAP`, `E4_COORD`, `AN`, scalar/frame E1, Wightman |
| `E_SEED` | `D_N(h;ℓ0) ≤ 2/137` for all `N≥K` at one admissible side + dyadic sides `ℓ_N=2^{j_N}ℓ0`, `N2^{-j_N}→0`; one-cutoff alternative `D_K≤3/274`, `C_B e^{−dK}≤1/274` | `OPEN` | `E_DISCHARGE → E_HYP`, `GAP_SEED` |
| `SD_FRAME` | two-frame Schwinger-Dyson/list control | `OPEN` | `E1_FRAME`, `WIGHTMAN_ALL` |
| `WARD_FRAME` | Ward identity on one-frame-plus-scalars lists | `OPEN` | `E1_FRAME`, `WIGHTMAN_ALL` |
| `AN_FRAME` | annulus/analyticity on frame lists (incl. `N=0`/extension) | `OPEN` | `E1_FRAME`, `WIGHTMAN_ALL` |
| `SHARP_TIME` | sharp-time operator fields and spatial-coincidence contacts | `OPEN` | `WIGHTMAN_ALL` |
| `H1` | One Cube hypothesis `(H1)` quoted as `BP(n0,1/2)` via Cor. 166 (`k≥12`, `0≤β_k≤k+2`, `2n0+4≤L0,k≤exp(2^k/(17k))`) | `PROVED-QUOTE` (range) | `DIAG_BP`, `BP_LOC`, `GAP_H2` |
| `H2_DIAG` | split inequality all steps with uniform `C_{A,j}≤C_A` and suffix `∏ C_{B,i}≤Γ`, including intermediate non-Wilson laws | `OPEN` (Wall-II cut) | `DIAG_BP`, `WALL2_GAP`, `BRIDGE_H2` |
| `DEF44` | Def.-44 diagonal limit existence and nontriviality `H≠CΩ` | `OPEN` | `WALL2_GAP` |
| `Z_AC` | uniform `Z` and AC/observable regularity | `OPEN` | `WALL2_GAP` |
| `FB`, `RB` | finite-box gap+trace/thermal-multiplicity input; transfer-to-cube/aspect bridge | `OPEN` | `BRIDGE_H2` only |
| Wall-I alternates | `P_BOX`: one-box pressure `X(T·2^{n_D(β)};β)≤x_*≈3.486e−5` for all `β>1/3`; `M2_TRAJ`: trajectory/admissibility matching; `FVC_WILSON`: finite-box FVC package at one admissible box; `IT_T/G_ZERO_FLUX/FG_FLUX`: instantaneous tunneling, zero-flux and flux trace gaps; C15 `(UPT)/(R_0)/(TRS_2)`: actual-Wilson defect/bridge inputs | `OPEN` | alternate Wall-I gap routes only; discharged by no C14 edge |

---

## 6. Reproducible checks and exact labels

- **Run.** `python3 checks.py > checks.log` exits 0 with **TOTAL PASS=335 FAIL=0** (pure Python 3 stdlib, deterministic, reads no files). Sections: **S0** builds all six graph variants and checks acyclicity, the 22 collapsed frontiers, the 14-node `UV_FEAS` delta, the expanded six-root frontier and erratum delta, and every base/refined frontier; **S1** checks non-reachability, no model/external leak, derivability, and all single-node cuts; **S2** enumerates minimal sufficient open-hypothesis packages over `(base, refined) × (E_HYP, E_SEED)` and verifies the independent cut-set agreement and minimum cardinalities; **S3** checks seed/Wall-I/Wall-II/minimax/density exact constants; **S4** checks channel-sum grid, `σ` identity, subtraction prefix lattice, raw `m=1,w=6,d=6` identity, and the three-level multiplicity reconciliation; **S5** checks C14 scope boundaries (no edge to walls/existence/H2 bridge).
- **Credits (internal sources, read-only).** C13/C14/C15 campaign seed reports: UV-OS consumer contract, C19 synthesis, weighted norms/density/endpoint, minimax correction, exact-optimal dyadic seed, existence-frontier audit, UV-OS bridge certificate, merged E/H2 consumer contract, C14 Chief synthesis and accepted finite/kinematic reports, Ward/reconstruction cut-set enumeration, C14 bridge v1, scope-lock card, C15 dossier, and the weight-6 multiplicity adjudication. **External credits (context only; no proof input).** Smith, "Yang-Mills mass gap", Zenodo 24094979 (CC-BY-4.0); One Cube/Hexagon `2610.00341v7` (quoted constants, not re-proved); Balaban CMP 85/86/99/102/109/116/119/122; an external public claim October package `yang-mills-group/YM` pin `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0; existence only). No unlicensed material copied.
- **Final exact labels.**
  - `PROVED` (finite graph/arithmetic): all six graph variants acyclic; exact frontiers/substitutions; 14-node `UV_FEAS` delta; erratum E-C14-B1-1; non-reachabilities and single-node cuts; exact minimal open-hypothesis packages and independent cut-set agreement; exact rational/algebraic constants in §§1, 4; three-level multiplicity reconciliation arithmetic.
  - `PROVED-CONDITIONAL`: graph frontier bridge theorems; `I2 ⇒ F3`; `E_HYP + I2 ⇒` scalar `E1`/Wightman on `D_0`; `E_HYP ⇒` clustering/spectral gap; `E_SEED ⇒ E_HYP` via `E_DISCHARGE`; Wall-II conditional gap on `{H1,H2_DIAG,DEF44,Z_AC}`; H2 bridge on `E ∪ {H1,H2_DIAG,FB,RB}`; `CHANNEL_IB ⇒ I2` on `R`.
  - `ERRATUM`: E-C14-B1-1 collapsed `OS_BASE` frontier omission (UV_FEAS + four sub-premises); density Jensen `e^{−βN_P}` false; order-zero-only `σ=0,κ<2` upgrade; ambient 1373 / bosonic 1048 / actual 889 scoping.
  - `COUNTEREXAMPLE` (abstract/finite only): free massless scalar (no gap); massive scalar + Maxwell (scalar gap ≠ full gap); cap-1 no-rescue; unremoved `d_C≤5` no-margin; `κ_*=1` log-gain failure; `κ(m)=1−1/m` failure; positivity-only density `κ=∞`; two-vacuum RP and anisotropic `B4` Gaussian.
  - `OPEN`: every actual-Wilson leaf in §5, including `I1`, `I2`, `I1_EXT`, `OPE_EXT`, `SUB`, `FLOOR`, `E_HYP`, `E_SEED`, `H2_DIAG`, `DEF44`, `Z_AC`, `FB`, `RB`, frame/sharp-time inputs, Wall-I alternates, existence sub-premises, actual Ward/F3, scalar/full Wightman reconstruction, mass gap, and Clay.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
