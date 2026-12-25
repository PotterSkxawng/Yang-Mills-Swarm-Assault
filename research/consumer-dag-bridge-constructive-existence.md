# Consumer DAG Bridge: Constructive Existence, Wall-I, Wall-II, and Exact Missing Hypotheses

## Integrator card

- **Exact claims / labels:**
  1. `PROVED` (finite graph/arithmetic certificate) - a 53-node typed AND/OR premise graph (30 leaves, 23 rule nodes, 91 raw rule edges, 22 consumer targets) is acyclic and expands every target to its full minimal premise antichains. It maps accepted results simultaneously to the constructive existence/UV-OS branch, Wall-I (`E ⇔ (B_*)`, MAC(2), dyadic repair), Wall-II (One Cube diagonal `(H2)_diag` route and Wilson bridge), and scope-only model outputs. Pure-stdlib deterministic checker: **93 PASS / 0 FAIL**.
  2. `PROVED` (corrected constructive-existence frontier) - with `BAL_FULL = {BAL_print, B5_reading, B6_reading, SMITH_4.5, SMITH_5.11}` and `OS_BASE = BAL_FULL ∪ {R47, UV_FEAS}`, the full frontier is `OS_BASE`; its open analytic cut-set is exactly `{R47}` and its source-audit residuals are `{B5_reading, B6_reading, SMITH_4.5}`. `OPE` adds only `I1`; `STRESS` adds only `I2`; `GAP` and `E4_COORD` have four exact `E`-root routes `X ∈ {E_HYP, E_SEED, W1_BSTAR, W1_MAC_BOUND}` with cut-set `{R47, X}`; scalar E1/Wightman/cluster add `I2`; frame E1 adds `{SD_FRAME, WARD_FRAME, AN_FRAME}`; all-field Wightman adds `{SHARP_TIME, CONTACTS}`; uniqueness adds `UNIQ`. `I1` is never needed by `GAP`, `E4_COORD`, or scalar E1/Wightman.
  3. `PROVED` / `ERRATUM` (Wall-I contract) - `E ⇔ (B_*)` with `x_*=2.711571818314235×10⁻³`, `s_*=2.715251454291×10⁻³`, rational `x0=13/5000`, `Φ_*(13/5000)<2/137`. Exact MAC(2) identity `512/35072=2/137` and `X≤1/35072 ⇒ D≤2/137 ⇒ E_SEED`. Exact dyadic erratum: `δ_10^max=25/1708·(3416/3425)^1024 > 1/8192` is false for the claimed `j=10` coverage, repaired at `j=11`: `δ_11^max=25/1708·(3416/3425)^2048 < 1/8192`. Wall-I routes: `GAP_WALL_I` cut `{R47, W1_BSTAR}`; `GAP_MAC` cut `{R47, W1_MAC_BOUND}`.
  4. `PROVED` (Wall-II contract; quoted external implication) - `W2_BP` frontier `{H1, H2_DIAG}`; `W2_GAP` frontier `{H1, H2_DIAG, DEF44_DIAG, REG_Z_AC}` with open analytic cut-set `{H2_DIAG, DEF44_DIAG, REG_Z_AC}` and `H1` quoted from Cor. 166. Improved continuum gap `m_*^imp=ϖ/(16e²ℓ)`, `ϖ=min(1/2,1/C_A)/Γ`, supersedes `16ϖ/(625e²ℓ)` by exact factor `625/256`. `BRIDGE_H2 = OS_BASE ∪ {H1, H2_DIAG, DEF44_DIAG, REG_Z_AC, FB, RB}` has cut `{R47, H2_DIAG, DEF44_DIAG, REG_Z_AC, FB, RB}`. There is no edge `E_HYP/E_SEED ↔ H2_DIAG`, `OS_BASE → W2_GAP`, or `W2_GAP → GAP`.
  5. `PROVED` / `COUNTEREXAMPLE` (scope-only outputs) - `E_±` extensive bound, reflection-positive defect interval `[0,16(E_++E_-)S^4]`, closed-flat `D=45 ln2>30>2/137`, two-sector `D=15 ln2` with ratio in `(712,713)`, inert multiplicity budget `M≤exp(128/137)<3`, relaxation separators `B⊊I`, and the unique-vacuum positive-gap model `D→60 ln2>41>2/137` (ratio `>2800`) reach only `F14`, `SCOPE_LIMITS`, or `EXT_COMPARE`; no scope leaf appears in any Wilson-target frontier.
  6. `PROVED` (accepted-result map) - twelve result families map to named consumer nodes/constants; none closes an actual-Wilson open root; model/separator results map only to scope targets; result identifiers are metadata only and never enter a premise frontier.
- **Scope:** finite graph/arithmetic certificate, exact rational constants, conditional theorem frontiers, and scope separation only. No actual 4D SU(2) Wilson existence, uniqueness, UV-OS continuum, E1/E4, Wightman reconstruction, OPE, Ward/stress tensor, or mass-gap theorem is proved; Clay remains `OPEN`.
- **Constants:** `R1(1/7)=15/49`, `R2(1/7)=15/64`, `R2(1/1000)=2001/1002001`; `D'=3A_L/2+2E`, `E_*=(2E−A_L/2)_+`, `n0=⌈8E/A_L⌉`, `C_ν=2^{ν/2+1}/(A_L(ν−2))`, `C_8=16/3`; `G=γ²/(1+δγ²)`, `δ=min(A_L/2,2E)`, `h1=γ⁻²+2E`, `h1−ρ=1/G`; `x_*=2.711571818314235×10⁻³`, `s_*=2.715251454291×10⁻³`, `x0=13/5000`, `Φ_*(x0)<2/137`, `δ_10^max>1/8192>δ_11^max`, `1/35072`; `ϖ=min(1/2,1/C_A)/Γ`, `m_*^imp=ϖ/(16e²ℓ)=min(1/2,1/C_A)/(16e²Γℓ)`, `m_*^imp/m_*=625/256`; `C_opt∈(681822091741/10¹⁰,681822091742/10¹⁰)`, `q_opt=2C_opt/137`, `s_opt∈(0.014658165750861829,0.014658165750861830)`, `gap>93/(20000ℓ0)`, trace prefactor `2/C_opt`; `C_new=426149/6250`, `q_new=426149/428125`, `1−q_new=1976/428125>23/5000>log(3425/3416)`; `D=15 ln2,45 ln2`; `M≤exp(128/137)=2.54545…`.
- **Files:** `REPORT.md`, `bridge_map.py`, `bridge_map.log`, `CLAIM.md`.
- **One-line public summary:** a 53-node machine-checked consumer DAG that maps accepted UV-OS, Wall-I, Wall-II, and model-separator results to every constructive-existence consumer with exact constants, expanded frontiers, computed open cut-sets, and every missing actual-Wilson hypothesis named.
- **Opening exploited:** the 36-node seed consumer DAG and its 37-node `UV_FEAS` extension, the 48-node merged existence/H2 graph and scope locks, the sharp UV-transfer/order-lock theorem, the sharp Smith-admissible criterion `D'G≤R1` with second-comparison erratum `εγ²≤R1`, the Wall-I `E⇔(B_*)`/MAC(2) contract with `j=11` dyadic repair, the Wall-II improved gap constant `m_*^imp=ϖ/(16e²ℓ)`, the exact optimal dyadic seed constants `C_opt,q_opt,s_opt`, and the reflection-positive `E_±` interval. The unclosed opening was the lack of one audited graph mapping accepted results across all three consumer families with full frontiers, cut-sets, and exact constant/hypothesis pairing.
- **Ledger item moved:** bridge-to-consumer DAG item (existence-mass-gap bridge, C13-L8): from separate conditional contracts to one reconciled 53-node typed graph with four-route `E` frontier, expanded `BAL_FULL`+`UV_FEAS`, exact Wall-I/Wall-II contract nodes, computed open cut-sets and audit residuals, scope-only isolation, and a twelve-result consumer map.

---

## 1. Graph construction and certificate

`bridge_map.py` encodes a typed premise graph: 30 leaves carry a status (`PRINTED`, `READING_GAP`, `VERIFY_GAP`, `PROOF_SKETCH`, `CONSTRUCTIBLE`, `OPEN`, `QUOTED`, `SCOPE_ONLY`) and 23 rule nodes carry disjunctions of AND-sets. Frontiers are expanded by exact antichain minimisation: every target receives its full list of inclusion-minimal premise sets. For each target the checker reports:

- **full frontier(s):** every minimal AND-set of leaves that implies the target;
- **open analytic cut-set(s):** the residual leaves with status `OPEN` or `PROOF_SKETCH` on each route;
- **source-audit residuals:** `READING_GAP`/`VERIFY_GAP` leaves in `BAL_FULL`;
- **quoted externals:** `QUOTED` leaves (Cor. 166 supplies `H1` conditionally, not re-proved here);
- **scope-only leaves:** model/separator/external inputs that must never appear in a Wilson conclusion.

Machine checks (`bridge_map.log`, 200 lines): **93 PASS / 0 FAIL**. Key checks:

- acyclicity over all 53 nodes (topological order 53/53);
- exact expanded frontiers `F2-F12`;
- exact open cut-sets and residuals `F13-F21`;
- branch independence `F22-F24`, `F30-F31`;
- scope isolation `F25-F29`;
- `UV_FEAS` present in every `OS_BASE`-derived full frontier and absent from every open cut-set `F32`;
- result-map invariants `G1-G7`.

The graph count: `nodes=53`, `rule_nodes=23`, `raw_rule_edges=91`, `leaves=30`, `targets=22`.

---

## 2. Constructive existence / UV-OS consumer frontiers

Notation: `BAL_FULL = {BAL_print, B5_reading, B6_reading, SMITH_4.5, SMITH_5.11}`, `OS_BASE = BAL_FULL ∪ {R47, UV_FEAS}`, and `X` ranges over the four `E`-root routes `{E_HYP, E_SEED, W1_BSTAR, W1_MAC_BOUND}`.

| Consumer target | Exact full frontier (minimal alternatives) | Open analytic cut-set | Label |
|---|---|---|---|
| `OS_BASE` | `OS_BASE` | `{R47}` | `PROVED-CONDITIONAL` |
| `OPE` | `OS_BASE ∪ {I1}` | `{I1, R47}` | `PROVED-CONDITIONAL` |
| `STRESS` | `OS_BASE ∪ {I2}` | `{I2, R47}` | `PROVED-CONDITIONAL` |
| `GAP`, `E4_COORD` | `OS_BASE ∪ {X}` for each `X` | `{R47, X}` each route | `PROVED-CONDITIONAL`; actual Wilson `OPEN` |
| `GAP_SEED` | `OS_BASE ∪ {E_SEED}` or `OS_BASE ∪ {W1_MAC_BOUND}` | `{R47, E_SEED}` or `{R47, W1_MAC_BOUND}` | `PROVED-CONDITIONAL` |
| `E1_SCALAR`, `WIGHTMAN_SCALAR`, `CLUSTER_SCALAR` | `OS_BASE ∪ {I2, X}` | `{R47, I2, X}` | `PROVED-CONDITIONAL` |
| `E1_FRAME` | `OS_BASE ∪ {I2, SD_FRAME, WARD_FRAME, AN_FRAME, X}` | `{R47, I2, SD_FRAME, WARD_FRAME, AN_FRAME, X}` | `OPEN` |
| `WIGHTMAN_ALL` | `E1_FRAME` frontier `∪ {SHARP_TIME, CONTACTS}` | `{R47, I2, SD_FRAME, WARD_FRAME, AN_FRAME, SHARP_TIME, CONTACTS, X}` | `OPEN` |
| `UNIQUENESS` | `OS_BASE ∪ {UNIQ}` | `{R47, UNIQ}` | `OPEN` |

All targets share the source-audit residuals `{B5_reading, B6_reading, SMITH_4.5}` where `BAL_FULL` occurs. `UV_FEAS` is `PROVED-CONSTRUCTIBLE` (order lock `β_B=1/7` first, then `0<γ²≤15/(49D')`) and is never an open root. The one-way implication `E_SEED ⇒ E_HYP` leaves `E_HYP` and `E_SEED` as distinct routes, not equivalent roots. `I1` enters only `OPE`; it is absent from `GAP`, `E4_COORD`, scalar E1/Wightman, and all `E`-route frontiers. `F13-F21` certify these cut-sets and `F24` certifies that `FB`/`RB` occur only in `BRIDGE_H2`.

---

## 3. Wall-I mapping

The Wall-I component is the exact contract `E ⇔ (B_*)` together with MAC(2) and the dyadic repair:

- `x_* = 2.711571818314235×10⁻³` lies in `(2711571/10⁹, 2711572/10⁹)`; `s_* = 2.715251454291×10⁻³` lies in `(2715251/10⁹, 2715252/10⁹)`; `s_* > x_*` holds since `e^x−1>x` for `x>0` (checked `C6-C8`).
- `x0=13/5000` satisfies `1/8192 < x0 < x_*` and `x_*/(1/8192) ∈ (22,23)` (`C7`).
- `Φ_*(13/5000)=4510755686051960411795948830/315434892055266535668205698961 < 2/137` (`C4`).
- MAC(2): for every positive symmetric torus system `X_{(2S)^3}(S)≤x ⇒ D(2S)≤512x`; hence `X≤1/35072 ⇒ D≤512/35072=2/137`, with exact `512/(2/137)=35072` and endpoint identity `16(1+1)2⁴=512` (`C5`, `C9`).
- Dyadic coverage erratum: `δ_10^max=25/1708·(3416/3425)^1024 > 1/8192` (`C1`) and `δ_10^max < x0` (`C3`); repair at `j=11`: `δ_11^max=25/1708·(3416/3425)^2048 < 1/8192` (`C2`). The equivalence at `x_*` and `x0` is unaffected.

Graph impact: `WALL_I_CONTRACT` has frontier `{W1_BSTAR}` with cut `{W1_BSTAR}`; `GAP_WALL_I = OS_BASE ∪ {W1_BSTAR}` has cut `{R47, W1_BSTAR}`; `WALL_I_MAC_ROUTE` and `GAP_MAC` have frontier `OS_BASE ∪ {W1_MAC_BOUND}` with cut `{R47, W1_MAC_BOUND}`. Both `W1_BSTAR` and `W1_MAC_BOUND` remain `OPEN` for actual Wilson. No implication from Wall-II to Wall-I (or converse) is inserted.

---

## 4. Wall-II mapping and scope separators

The Wall-II branch is a separate typed subgraph:

- `W2_BP`: frontier `{H1, H2_DIAG}`; open cut `{H2_DIAG}`; `H1` quoted from Cor. 166.
- `W2_GAP`: frontier `{H1, H2_DIAG, DEF44_DIAG, REG_Z_AC}`; open cut `{H2_DIAG, DEF44_DIAG, REG_Z_AC}`; `H1` quoted.
- `BRIDGE_H2`: frontier `OS_BASE ∪ {H1, H2_DIAG, DEF44_DIAG, REG_Z_AC, FB, RB}`; open cut `{R47, H2_DIAG, DEF44_DIAG, REG_Z_AC, FB, RB}`.

Exact constants and separators checked:

- `ϖ=min(1/2,1/C_A)/Γ`; sample `C_A=2, Γ=3 ⇒ ϖ=1/6` (`D2`); `m_*^imp=ϖ/(16e²ℓ)` and old `m_*=16ϖ/(625e²ℓ)` satisfy `m_*^imp/m_*=625/256` and `(625/256)(16/625)=1/16` (`D1-D2`).
- Exact `ln2` bounds `1424/2055 < ln2 < 1426/2055` (`D3`); `D=15 ln2` ratio to `2/137` lies strictly in `(712,713)` (`D4`); `15 ln2>10>2/137` and closed-flat `45 ln2>30>2/137` (`D5`).
- Inert multiplicity identity `15·(128/137)−14=2/137` (`D6`); exponential series bounds certify `5/2<exp(128/137)<3` (`D7`); `ln3>1>128/137`, so `M=3` fails (`D8`).
- Reflection-positive defect interval corrected to `[0,16(E_++E_-)S^4]=[0,512]` at `S=2,E_±=1` (`D10`); old negative endpoint is removed.
- Unique-vacuum positive-gap model (pre-integration scope-only): `D→60 ln2>41>2/137`, ratio `>2800` (`D9`).

Branch-independence checks: `W2_BP`, `W2_GAP` contain no `BAL_FULL/R47/UV_FEAS/E_HYP/E_SEED/W1_BSTAR` ancestor (`F22`), `GAP` alternatives contain no Wall-II/`FB`/`RB` leaf (`F23`), `FB/RB` appear only in `BRIDGE_H2` (`F24`), `H1` appears only in Wall-II branch targets (`F30`), and `E_SEED` is not an ancestor of `OS_BASE`, `OPE`, `STRESS`, `GAP_WALL_I`, or `WALL_I_CONTRACT` (`F31`). No scope leaf enters any Wilson target (`F25-F29`): `EPM_BOUND` reaches only `F14`/`SCOPE_LIMITS`, RP/closed-flat/unique-vacuum models reach only `SCOPE_LIMITS`, and `EXT_PKG` reaches only `EXT_COMPARE`.

---

## 5. Accepted-result to consumer map

Twelve accepted result families are mapped; each is metadata only, never a premise frontier node (check `G6`), and none closes an actual-Wilson root (`G2`).

| Result id | Label | Exact consumer effect / constant | Named consumers |
|---|---|---|---|
| `R01_sharp_band_transfer` | `PROVED` | Single sharp criterion `D'γ²≤R1(β_B)`; `R2` redundant; `R1(1/7)=15/49`, `R2(1/7)=15/64`; order lock `β_B=1/7` first; `γ²` gain `≤64/49`; improvement region `A/E<20/49`; witness `γ²=15/343` fails at `β=1/100` (`45/686>201/10000`) but holds at `1/7,1/10` | `UV_FEAS`, `OS_BASE`, `GAP`, `W2_GAP` |
| `R02_critical_power_sum` | `PROVED` | `ν>2` sharp; `C_ν=2^{ν/2+1}/(A_L(ν−2))`; `C_8=16/3`; `κ_*=6` suffices algebraically for the uniform `g_n^{κ−6}` form | `UV_FEAS`, `OS_BASE` |
| `R03_sharp_n0_window` | `PROVED / COUNTEREXAMPLE` | `n0=⌈8E/A_L⌉` sharp; negative-increment witness final increment `−3/2` (erratum to `−1/2`); removes no open root alone | `UV_FEAS`, `GAP` |
| `R04_smith_admissible_criterion` | `PROVED` | For `h≥h1`: `D'G≤R1` with `G=γ²/(1+δγ²)`, `δ=min(A_L/2,2E)`, `h1−ρ=1/G`; witness `γ=10/51`: `D'G=50/241≤21/100` while `D'γ²=550/2601>21/100`; second-comparison erratum `εγ²≤R1` not `R2` with separator `25/121>21/121=R2` but `≤R1=21/100` | `UV_FEAS`, `GAP` |
| `R05_W2_terminal_counterexample` | `COUNTEREXAMPLE` | Witness `(31,51/2,29)` at `A=1,E=2,β=1/10,γ=1/5,h=29`: `D'/h=11/58≤21/100`, `ρ/h=7/58≤21/121`, yet `u0/u1=62/51>121/100`; all-pairs terminal-`h` form refuted; repaired criterion `D'/(h−ρ)≤R1`; terminal `n=N` survives | `GAP`, `E1_SCALAR` |
| `R06_step_invariance_conditional` | `PROVED-CONDITIONAL` | `b_j≡b=A_L ⇒ A_L/2≤B_{j+1}≤3A_L/2` and all-window floor; removes last-`n0` caveat if canonical unit-lattice identification holds; `b_j≡b` not proved in source | `GAP`, `E4_COORD` |
| `R07_finite_box_second_moment` | `PROVED` (finite model) | 4D box second-moment `β=1`; companion determinant `−189854968/590101875`; rescaling `L^{(d−4)m}` equals `1` in `d=4` versus `2^{−m}` in `d=3`; alternating model `b_j=1±1/10` has cumulative DS2 error `≤1/10` | `GAP` |
| `R08_optimal_dyadic_seed` | `PROVED-CONDITIONAL` on `E_SEED` | `C_opt∈(681822091741/10¹⁰,681822091742/10¹⁰)`, `q_opt=2C_opt/137`, `s_opt∈(0.014658165750861829,0.014658165750861830)`, ordering `2/137<25/1708<s_opt<6250/426149`, gap `>93/(20000ℓ0)`, trace `≤(2/C_opt)q_opt^{2^{j−1}}`; prior `C_new=426149/6250`, `q_new=426149/428125`, gap `>23/(5000ℓ0)` | `GAP_SEED`, `GAP`, `E4_COORD` |
| `R09_Epm_extensive_no_go` | `COUNTEREXAMPLE` (model) | Two-sided extensive `E_±` envelope cannot yield the finite-box seed; RP defect interval `[0,16(E_++E_-)S^4]`; separators `D=15 ln2`, `45 ln2` | `SCOPE_LIMITS`, `F14` |
| `R10_relaxation_separators` | `PROVED / COUNTEREXAMPLE` (model) | Per-step interval class loses uniform falling threshold; horizon `N_max=⌊R1/(E_*γ²)⌋`; `B⊊I`; extensive-only iff `E_++E_-≤1/(1096S^4)` | `SCOPE_LIMITS` |
| `R11_unique_vacuum_gap_model` | `COUNTEREXAMPLE` (model; pre-integration) | Simple Perron eigenvalue `1`, positive finite-`S` gap, uniform `E_pm`, `D→60 ln2` as `Δ→0`; assigned to scope only | `SCOPE_LIMITS` |
| `R12_consumer_contract_constants` | `PROVED` (finite/arithmetic) | Companion 58/0 contract: re-derives `C_opt/q_opt/s_opt`, expanded `BAL_FULL`+`UV_FEAS`, corrected `H2` frontier, Wall-I/II constants; assigned as validation metadata | `OS_BASE`, `GAP`, `GAP_SEED`, `W2_GAP`, `BRIDGE_H2` |

All twelve results preserve the exact frontier structure above. In particular, `R06-R08` sharpen trajectory/seed constants without discharging `R47`, `E_SEED`, or `E_HYP`; `R09-R11` are model separators that map only to scope targets and cannot be promoted to actual Wilson statements.

---

## 6. Reproduction and final labels

Run `python3 bridge_map.py > bridge_map.log` (pure Python 3 standard library, deterministic, no file reads): **93 PASS / 0 FAIL**, 200 log lines. Sections: (A) UV-transfer/trajectory constants and accepted witnesses, 20 checks; (B) step-invariance/second-moment evidence without frontier closure, 4 checks; (C) Wall-I exact dyadic/MAC/Φ constants, 9 checks; (D) Wall-II constants and scope separators, 10 checks; (E) exact optimal dyadic seed constants, 11 checks; (F) graph acyclicity, frontiers, cut-sets, branch independence and scope isolation, 32 checks; (G) accepted-result map invariants, 7 checks. The log also prints the full frontier/open-cut/residual table for all 22 consumer targets.

Credits: T. Bałaban, Comm. Math. Phys. 85/86/95/96/98/99/102/109/116/119/122 (publisher-OCR extracts, no page images); A. T. Smith, Zenodo 24094979, DOI 10.5281/zenodo.24094979 (CC-BY-4.0, unrefereed); One Cube, Hexagon `2610.00341v7` (Cor. 166/102/Theorem 84 constants quoted, not re-proved); an external public claim `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` Apache-2.0 (statement fidelity only, no unique limit or mass gap). No unlicensed material copied.

**Final labels.**
- `PROVED`: 53-node typed consumer graph/acyclicity/open-cut certificate (93/0); exact expanded `BAL_FULL`+`UV_FEAS` frontier and audit-level residuals; four-route `E` frontier; Wall-I `E⇔(B_*)`/MAC(2)/`Φ_*(x0)<2/137`/dyadic `j=11` repair constants; Wall-II gap factor `625/256` and scope-separator arithmetic; optimal dyadic seed constants; accepted-result map invariants.
- `PROVED-CONDITIONAL`: all constructive-existence targets on their stated expanded frontiers; `GAP`/`E4_COORD`/scalar E1/Wightman on each of the four `E`-routes; Wall-II `W2_BP`/`W2_GAP` on the quoted One Cube implication with `H2_DIAG`, `DEF44_DIAG`, `REG_Z_AC` open.
- `ERRATUM`: old compressed `{BAL,R47}` frontier omits four `BAL` sub-premises and `UV_FEAS`; `δ_10^max<1/8192` false, repaired at `j=11`; second-comparison threshold is `εγ²≤R1`, not `R2`; unqualified all-pairs terminal-`h` trajectory claim refuted by `(31,51/2,29)`.
- `COUNTEREXAMPLE`: band/model witnesses recorded as exact arithmetic or finite-model separators; none is a counterexample to actual Wilson dynamics.
- `PROOF SKETCH WITH GAPS`: `R47` reading of Remark 4.7.
- `OPEN`: actual 4D SU(2) Wilson existence, uniqueness, UV-OS continuum, mass gap, `E_HYP`, `E_SEED`, `I1`, `I2`, `W1_BSTAR`, `W1_MAC_BOUND`, `H1` (external quoted), `H2_DIAG`, `DEF44_DIAG`, `REG_Z_AC`, `FB`, `RB`, `UNIQ`, `SD_FRAME`, `WARD_FRAME`, `AN_FRAME`, `SHARP_TIME`, `CONTACTS`, source-level `STEP_INV`, and Clay.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
