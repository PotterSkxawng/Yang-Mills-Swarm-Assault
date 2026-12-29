# Scope-enforced consumer contract for the shortest actual-Wilson proof chain: corrected census, theorem cards, constants, and Phi_* adjudication

## Integrator card

- **Exact claims and labels.**
  1. `PROVED` (finite consumer-graph logic; 90 checks pass, 0 fail; pure standard-library deterministic certificate). The canonical consumer graph has **41 unique node names = 28 pure open leaves + 1 hybrid `E_HYP` (open leaf OR derived one-way from `E_PLUS`) + 2 base nodes (`BAL_PRINT` imported printed package, `UV_FEAS_ETA` constructible) + 10 other derived nodes**, with 29 open-leaf tokens, 11 rule heads and 16 rules; it is acyclic. Exact minimal-bundle / minimal-cut tables: `OS_BASE` 1 bundle `[5]` / 5 cuts; `E_PLUS` 6 bundles `[1,1,1,1,3,5]` / 15 cuts; `GAP_SEED` 6 bundles `[6,6,6,6,8,10]` / 20 cuts; `GAP_H2` 1 bundle `[4]` / 4 cuts (specific repaired One-Cube rule; not the globally smallest OS-independent gap bundle); `BRIDGE_H2` 1 bundle `[11]` / 11 cuts; `WIGHTMAN_SCALAR` 7 bundles `[7,7,7,7,7,9,11]` / 21 cuts; `WIGHTMAN_ALL` 7 bundles `[11,11,11,11,11,13,15]` / 25 cuts. The three shortest frontiers are unchanged by the census: **6** (strict `GAP_SEED` shortest `OS5 + {E_SEED|CB0|CB1|UPT}`, 4 tied; `GAP` via `E_HYP` makes 5 tied for the OS+gap disjunction), **11** (`WIGHTMAN_ALL` statement-locked bundle `B_ex^SL`, 5 tied), **4** (`GAP_H2 = {H1, H2_DIAG, DEF44_DIAG, REG_Z_AC}`, specific rule), plus **11** for `BRIDGE_H2`. Consumer-added targets in the 46-node extension: `GAP` 7 bundles `[6,6,6,6,6,8,10]` / 20 cuts / blocking 1; `BP_LOC` 1 bundle `[2]` / 2 cuts; `GAP_TARGET` 8 bundles / 80 cuts / blocking 2 (this extension only); `CLAY_SU2` has the same bundle/cut family as `WIGHTMAN_ALL` because `E_HYP` is exactly gap-equivalent. The C14 four-root alternative on `I2` raises `WIGHTMAN_SCALAR` to 14 bundles / 24 cuts (shortest stays 7; C14 shortest 10) and `WIGHTMAN_ALL` to 14 bundles / 28 cuts (shortest stays 11; C14 shortest 14).
  2. `PROVED` (exact rational directed-interval arithmetic). Recomputed constants: printed Smith baseline `C*=1708/25=68.32`, `s_seed=2/137`, `q*=3416/3425`, `1-q*=9/3425`, `log(3425/3416)=0.002631195787865...`; exact-envelope greedy `C_exp(2/137)=68.004180688439417043...`, `q_exp=0.992761761875027986...`, `-log(q_exp)=0.007264561269590074... > 363/50000 = 0.00726`, improvement factor `242/155`; rational-majorant `C_opt=68.182209174104400744...`, gap `>93/20000`, fallback `C_new=426149/6250`, gap `>23/5000`; self-consistent thresholds `s_opt_exp ∈ (0.01469226812432777, 0.01469226812432778)` and `s_opt_rat ∈ (0.014658165750861829, 0.014658165750861830)`; torus and dyadic constants `delta_10^max=9.89266264832659e-4 > 1/8192 > delta_11^max=6.6861213783720e-5`, `x0=13/5000 < x_W1 < sigma_W1`, `512/35072=2/137`; block-averaging constants `varpi=min(1/2,1/C_A)/Gamma ≤ 1/2` (equality iff `C_A≤2, Gamma=1`), `m*_imp=varpi/(16 e^2 ell) ≤ 1/(32 e^2 ell) ≈ 0.0042292276/ell`, old `m*=16 varpi/(625 e^2 ell) ≤ 8/(625 e^2 ell) ≈ 0.0017322916/ell`, ratio `625/256`; model-class separators `15 log2 ∈ (10.39,10.40)`, `45 log2>30`, `15·(128/137)-14=2/137`, `5/2<exp(128/137)<3`; UV feasibility `R1(1/7)=15/49`, `R1(1/10)=21/100`, `R1(1/100)=201/10000`, witnesses `45/686` and `180/637>15/64`; one-sided/two-sided E strictness witness and relation graph.
  3. `PROVED` (exact rational `Phi_*` adjudication). With `Phi_*(x) = 2 Σ_{i=0}^3 2^{3-i} log(1 + (e^{3^i x} - 1)^2)`, directed rational evaluation gives `Phi_*(13/5000) ∈ (0.013389842534680, 0.013389842534681)` (≈`0.013389842534680054`). The rational `4510755686051960411795948830/315434892055266535668205698961 = 0.014300116441340428...` is exactly the rational **envelope** `U(x0)=2 Σ 2^{3-i}(u_i/(1-u_i))^2`, `u_i=3^i x0`, not the value: `Phi_*(x0) < U(x0) < 2/137`, with margins `U-Phi ≈ 9.10e-4` and `2/137-U ≈ 2.98e-4`. The unique root satisfies `x_* ∈ (0.00271157, 0.00271158)` and `x0=13/5000 < x_*`.
  4. `ERRATA` (consumer reconciliation). An earlier consumer card wrote `Phi_*(13/5000)=4510.../3154...=0.014300116441340...`, conflating envelope with value; the correct inequality is `Phi_*(13/5000) ≤ 4510.../3154... < 2/137`. An earlier gap card quoted the rational-majorant `C_opt` gap `>93/(20000 ell0)` without noting the exact-envelope update `>363/(50000 ell0)`; both are valid, the exact-envelope route is sharpest. The shortest 6-leaf chain is non-unique: strict `GAP_SEED` has four tied bundles, the OS+gap disjunction has five tied bundles `OS5 + {E_HYP, E_SEED, CB0, CB1, UPT}`. "Unique 11-leaf bundle" is the `E_HYP`-collapsed presentation; the E-expanded and unified accepted DAG have five tied shortest 11-leaf bundles and 25 minimal cuts. The torus threshold is renamed `sigma_W1 = e^{x_W1}-1` to avoid the old `s_*` collision with `s_seed=2/137`. A unified-DAG reconciliation qualifies all projection-dependent counts: over the accepted union (65 nodes, 44 open leaves), the smallest open gap bundle is the singleton `{E_HYP}`, the smallest OS-independent gap bundle is `{H2_DIAG_IR, FT_W}` (2 leaves, not the 4-leaf `GAP_H2` rule), and the accepted-union `GAP_TARGET` has 13 bundles, 450 cuts, blocking number 9 (the 8-bundle/80-cut/blocking-2 version is a reduced 46-node projection without the six non-E Wall-II routes).
- **Scope.** Exact finite AND-OR consumer-graph logic, exact rational/interval arithmetic, and conditional theorem cards on named open leaves. Every actual 4D SU(2) Wilson leaf remains `OPEN`; no actual-Wilson existence, mass-gap, or Clay theorem is proved or refuted, and no toy, finite-model, or conditional result is promoted.
- **Constants.** `2/137`; `C*=1708/25`; `q*=3416/3425`; `1-q*=9/3425`; `log(3425/3416)=0.002631195787865...`; `C_exp=68.004180688439...`; `q_exp=0.992761761875...`; `-log q_exp=0.007264561269590...`; `363/50000=0.00726`; `C_opt=68.182209174104400...`; `93/20000=0.00465`; `23/5000=0.0046`; `C_new=426149/6250`; `q_new=426149/428125`; `1-q_new=1976/428125`; `242/155`; `x0=13/5000`; `x_W1=0.002711571818314235`; `sigma_W1=0.002715251454291...`; `delta_10^max=9.8926626483e-4`; `delta_11^max=6.6861213784e-5`; `1/8192=1.220703125e-4`; `1/35072`; `Phi_*(13/5000)=0.013389842534680...`; `U(13/5000)=0.014300116441340...`; `x_* ∈ (0.00271157,0.00271158)`; `varpi=min(1/2,1/C_A)/Gamma`; `m*_imp=varpi/(16 e^2 ell)`; `m*=16 varpi/(625 e^2 ell)`; `625/256=2.44140625`; `1/(32 e^2)=0.004229228...`; `8/(625 e^2)=0.001732292...`; `R1(1/7)=15/49`; `R2(1/7)=15/64`; `15 log2=10.397207708...`; `15·(128/137)-14=2/137`; `exp(128/137)=2.545447754...`.
- **Artifacts.** Pure standard-library deterministic certificate (90 checks pass, 0 fail, no file reads, no network), its log, and a public report. Independent replays of the two seed certificates reproduce 115/0 (byte-identical log) and 114/0; an independent unified-DAG certificate replays at 138/0.
- **One-line public summary.** A scope-enforced consumer contract certifies a corrected 41-name census (`28+1+2+10`), exact 6/11/4/11 open-leaf frontiers and bundle/cut tables, four ordered gap-rate route labels headed by the exact-envelope `>363/(50000 ell0)`, and an exact rational adjudication of the `Phi_*` envelope conflation; every actual-Wilson target remains open.
- **Opening exploited.** The canonical 41-node/16-rule shortest-chain certificate, the statement-locked consumer contract and overclaim register, the consumer contract v3 and errata E1-E9, the exact-envelope sharpening of the dyadic defect-doubling constant, the eta-sharpened UV feasibility card, the one-sided/two-sided seed split, and the `Phi_*` definition/adjudication record.
- **Ledger item moved.** Consumer/bridge theorem-card and constant certificate: open to `PROVED-CONDITIONAL` with exact missing-hypothesis lists; inputs to the shortest-chain identity, cut-set, errata and scope-verdict items. Lead owns the official ledger; no actual-Wilson leaf is closed.

---

## 1. Canonical consumer graph and corrected census

Rules (16 AND-rules): `BAL_FULL <- {BAL_PRINT, B5_READING, B6_READING, SMITH_4.5, SMITH_5-11}`; `OS_BASE <- {BAL_FULL, R47, UV_FEAS_ETA}`; `E_PLUS <- {E_SEED} | {CB0} | {CB1} | {UPT} | {CF_SN,REF_KP,L7_TAIL_TRUNC} | {O4a,O4bplus,O4c,UNIF_C2,V4_P}`; `E_HYP <- {E_PLUS}` one-way plus open `E_HYP` leaf alternative; `GAP_SEED <- {OS_BASE, E_PLUS}`; `GAP_H2 <- {H1, H2_DIAG, DEF44_DIAG, REG_Z_AC}`; `BRIDGE_H2 <- {OS_BASE, GAP_H2, FB, RB}`; `E1_SCALAR <- {OS_BASE, E_HYP, I2}`; `WIGHTMAN_SCALAR <- {E1_SCALAR}`; `E1_FRAME <- {OS_BASE, E_HYP, I2, SD_FRAME, WARD_FRAME, AN_FRAME}`; `WIGHTMAN_ALL <- {E1_FRAME, SHARP_TIME}`.

The 41 unique names split as 28 pure open leaves, 1 hybrid `E_HYP` (open leaf and rule head), 2 base nodes, and 10 other derived nodes. Shortest open-leaf frontiers are unchanged:

- **6 leaves (existence + gap):** `OS5 ∪ {X}` for `X ∈ {E_HYP, E_SEED, CB0, CB1, UPT}` where `OS5 = {B5_READING, B6_READING, SMITH_4.5, SMITH_5-11, R47}`. The `E_SEED/CB0/CB1/UPT` bundles pass through `GAP_SEED` for the quantitative gap; `OS5 ∪ {E_HYP}` gives the exact gap-equivalent terminal node.
- **11 leaves (all-field Wightman + gap):** `B_ex^SL = OS5 ∪ {E_HYP, I2, SD_FRAME, WARD_FRAME, AN_FRAME, SHARP_TIME}`, with equal-size alternatives replacing `E_HYP` by `E_SEED`, `CB0`, `CB1`, or `UPT`.
- **4 leaves (`GAP_H2`, specific repaired One-Cube rule):** `{H1, H2_DIAG, DEF44_DIAG, REG_Z_AC}`. This is not the globally smallest gap bundle: over the accepted union the smallest open gap bundle is the singleton `{E_HYP}` and the smallest OS-independent gap bundle is `{H2_DIAG_IR, FT_W}` (2 leaves).
- **11 leaves (`BRIDGE_H2`):** `OS5 ∪ GAP_H2 ∪ {FB, RB}`.

**Unified accepted consumer DAG (projection qualification).** Merging the E-expanded canonical graph with the statement-locked graph yields 65 nodes, 44 open leaves, 2 available base nodes, 20 rule nodes and 37 rule alternatives. Exact accepted-union invariants: `GAP_SEED` 6 bundles `[6,6,6,6,8,10]` / 20 cuts vs `GAP_SEED_HYP` 7 bundles `[6,6,6,6,6,8,10]` / 20 cuts; `GAP_WALL2` (six non-E Wall-II routes) 6 bundles `[2,3,3,4,4,5]` / 30 cuts / blocking number 2 with exactly two minimum cuts `{DEF44_LIMIT, H2_DIAG_IR}` and `{DEF44_LIMIT, FT_W}`; statement-locked `GAP_TARGET` 7 bundles `[1,2,3,3,4,4,5]` / 30 cuts / blocking number 3; unified `GAP_TARGET` 13 bundles `[1,1,1,1,1,2,3,3,3,4,4,5,5]` / 450 cuts = 15×30 / blocking number 9 (30 minimum cuts); unified `OS_PLUS_GAP` shortest length 6 with five tied bundles; unified `CLAY_SU2` 7 bundles `[11×5,13,15]` / 25 cuts / five tied 11-leaf shortest bundles. The gap blocking number is projection-dependent (1 for `GAP_SEED`/`GAP`, 2 for `GAP_WALL2` and the 8-bundle projection, 3 for statement-locked `GAP_TARGET`, 9 for unified `GAP_TARGET`); every cut count must be quoted with its graph and target.

| Target | Bundles | Bundle sizes | Cuts |
|---|---:|---|---:|
| `OS_BASE` | 1 | `[5]` | 5 |
| `E_PLUS` | 6 | `[1,1,1,1,3,5]` | 15 |
| `GAP_SEED` | 6 | `[6,6,6,6,8,10]` | 20 |
| `GAP_H2` | 1 | `[4]` | 4 |
| `BRIDGE_H2` | 1 | `[11]` | 11 |
| `WIGHTMAN_SCALAR` | 7 | `[7,7,7,7,7,9,11]` | 21 |
| `WIGHTMAN_ALL` / `CLAY_SU2` | 7 | `[11,11,11,11,11,13,15]` | 25 |
| `GAP` | 7 | `[6,6,6,6,6,8,10]` | 20 |
| `BP_LOC` | 1 | `[2]` | 2 |
| `GAP_TARGET` (reduced 46-node projection only) | 8 | `[4,6,6,6,6,6,8,10]` | 80 |

The `GAP_TARGET` row is the reduced projection including the 4-leaf `GAP_H2` rule; the accepted-union target has 13 bundles and 450 cuts with blocking number 9 (Section 1). `GAP` has blocking number 1 (five singleton `OS5` cuts plus 15 size-7 cuts); the reduced `GAP_TARGET` has blocking number 2 (20 minimum cuts of size 2, cut distribution `{2:20, 8:60}`).

Branch isolation: no path from `GAP_H2/BRIDGE_H2/BP_LOC` to `OS_BASE/E_HYP/E_SEED/R47/BAL_FULL`; no path from `OS_BASE/E_PLUS/E_HYP/E_SEED/R47` to `GAP_H2`; `E_PLUS -> E_HYP` is one-way; `E_HYP` alone does not reach `GAP_SEED`; `I1` is absent from the whole graph.

---

## 2. Consumer theorem cards and missing hypotheses

### 2.1 E-target split

| Node | Statement | Label |
|---|---|---|
| `E^+` (`E_SEED`) | One-sided Smith seed: `∃ ell0,K: D_N(h;ell0) ≤ 2/137` for all `N≥K`; equivalently `D_∞<2/137`, or one-cutoff `D_K≤3/274` and `C_B e^{-dK}≤1/274`. | `OPEN` actual Wilson; source-faithful |
| `E^{±}` | Same with `|D_N| ≤ 2/137`; strictly stronger than `E^+` (witness `log Z_r ≡ -1/15` gives `D=-1≤2/137` yet `|D|=1>2/137`; constant family `D=15c` exceeds `2/137` iff `c>2/2055`, and `c=log2/15` gives `log2∈(0.693147,0.693148)>2/137`). | `OPEN`; abstract strictness `COUNTEREXAMPLE` |
| `E_HYP` | Smith Hypothesis 10.16 terminal clustering; exactly equivalent to `Δ_⊥>0` and spectral gap (Thm 10.18); `E^+ -> E_HYP` one-way, no converse. Exact frontier node for scalar and all-field Wightman reconstruction. | `OPEN` actual Wilson |
| `SPECTRAL_GAP` | `ker H = ℂΩ` and `spec H ⊂ {0} ∪ [m,∞)` for all `0<m≤Δ_⊥`. | conditional on existence half |

### 2.2 E_SEED -> mass gap: four ordered route labels

Conditional on `OS_BASE` (5 open leaves) and `E^+` at admissible `ell0,K`, with dyadic sides `ell_N=2^{j_N}ell0`, `N2^{-j_N}->0`:

| Route label | Exact constant / gap floor | Status |
|---|---|---|
| Printed Smith baseline | `C*=1708/25=68.32`, `q*=3416/3425`, `1-q*=9/3425`; gap `≥ ell0^{-1} log(3425/3416) = 0.002631195787865.../ell0` | `PROVED-CONDITIONAL` on `E^+` |
| Exact-envelope (sharpest) | `C_exp=68.004180688439417043...`, `q_exp=0.992761761875027986...`; gap `≥ ell0^{-1} log(1/q_exp) > 363/(50000 ell0) = 0.00726/ell0`; `-log q_exp=0.007264561269590074...`; trace bound `≤ (2/C_exp) q_N^{2^{j-1}}`; self-consistent threshold `s_opt_exp ∈ (0.01469226812432777, 0.01469226812432778)` | `PROVED-CONDITIONAL` on `E^+`; exact rational intervals `PROVED` |
| Rational-majorant fallback (valid, superseded for sharpness) | `C_opt=68.182209174104400744...` (bracket `681822091741/10^10 < C_opt < 681822091742/10^10`), `q_opt=2C_opt/137<1`; gap `> 93/(20000 ell0) = 0.00465/ell0`; `s_opt_rat ∈ (0.014658165750861829, 0.014658165750861830)`; improvement factor `242/155` | `PROVED-CONDITIONAL` on `E^+` |
| Rounded fallback | `C_new=426149/6250`, `q_new=426149/428125`, `1-q_new=1976/428125 > 23/5000`; gap `> 23/(5000 ell0) = 0.0046/ell0` | `PROVED-CONDITIONAL` on `E^+` |

Strict order: printed `0.002631...` < fallback `0.0046` < rational-majorant `0.00465` < exact-envelope `0.00726`. **Missing hypotheses:** `OS_BASE` leaves `{B5_READING, B6_READING, SMITH_4.5, SMITH_5-11, R47}`, `E_SEED` (or `CB0/CB1/UPT`, polymer, O4 route to `E_PLUS`), and the Smith existence/continuum chain (admissible `ell0`, dyadic defect-doubling lemma, Prop 10.76/Thm 10.18). `E_HYP` alone gives qualitative gap `m≤Δ_⊥` without a quantitative floor.

### 2.3 Wightman existence frontier

- Scalar: `OS5 ∪ {E_HYP, I2}` (7 leaves; five tied shortest bundles with `E_SEED/CB0/CB1/UPT`); `I1` is not an ancestor (`I1` is only OPE-word).
- All-field: `B_ex^SL = OS5 ∪ {E_HYP, I2, SD_FRAME, WARD_FRAME, AN_FRAME, SHARP_TIME}` (11 leaves; 25 cuts; 10 singleton cuts). C14 refinement `{I1_EXT, OPE_EXT, SUB, FLOOR} -> I2` is a sufficient alternative adding three leaves (C14 shortest 14 for all-field), never on the shortest chain.
- **Missing hypotheses:** every leaf above is `OPEN`; `E_HYP` is not proved equivalent to `E^+`.

### 2.4 Block-averaging H2 / BP_LOC card

Assume the quoted One-Cube implication (Cor. 102 / Thm 84 / Cor. 166, not re-proved): `(H1)` gives `BP(n0,1/2)`, and `(H2)_diag` with uniform `C_A<∞`, product `Γ<∞` gives `BP(n_k,varpi)` and `BP_loc` with `varpi = min(1/2, 1/C_A)/Γ > 0`; `varpi ≤ 1/2` with equality iff `C_A≤2` and `Γ=1`.

- `BP_LOC = {H1, H2_DIAG}` (2 open leaves).
- `GAP_H2 = {H1, H2_DIAG, DEF44_DIAG, REG_Z_AC}` (4 open leaves; OS-independent specific repaired One-Cube rule; 4 cuts). Not the globally smallest OS-independent gap bundle: over the accepted union that is `{H2_DIAG_IR, FT_W}` (2 leaves); smallest gap bundle overall `{E_HYP}` (1 leaf).
- `BRIDGE_H2 = OS5 ∪ GAP_H2 ∪ {FB, RB}` (11 open leaves).
- Improved gap constant `m*_imp = varpi/(16 e^2 ell) ≤ 1/(32 e^2 ell) ≈ 0.0042292276/ell`, conditional on `(H2)_diag`, diagonal Def.-44 limit existence/nontriviality, uniform `Z`/AC regularity, `H1`, **and the separate route hypothesis `n_k -> ∞`** required for the improved rate. Older constant `m* = 16 varpi/(625 e^2 ell) ≤ 8/(625 e^2 ell) ≈ 0.0017322916/ell`; ratio `m*_imp/m* = 625/256`.
- If `H1` is supplied only inside its quoted Cor.166 range (`k≥12`, `0≤β_k≤k+2`, `2n0+4≤L_{0,k}≤exp(2^k/(17k))`, `varpi0=1/2`), the H2 bundle drops `H1` to `{H2_DIAG, DEF44_DIAG, REG_Z_AC}` (3 leaves); outside that range `H1` is open.
- Model-class separators only (never actual-Wilson counterexamples): closed-flat pure-link `D=45 log2 ∈ (31.19,31.20) > 30 > 2/137`; reflection-positive two-sector `D=15 log2 ∈ (10.39,10.40)`; inert-multiplicity budget `15·(128/137)-14=2/137`, `5/2<exp(128/137)<3`.
- No accepted edge `E -> (H2)_diag` or `(H2)_diag -> E`; do not cite `m*_imp` as an actual-Wilson mass gap.

---

## 3. `Phi_*` adjudication (exact rational proof)

**Definition.** `Phi_*(x) = 2 Σ_{i=0}^3 2^{3-i} log(1 + (e^{3^i x} - 1)^2)`.

**Value.** Directed rational evaluation (`e^u` monotone bounds, alternating `log(1+z)` bracket, fixed 10^-45 outward rounding) gives `Phi_*(13/5000) ∈ (0.013389842534680, 0.013389842534681)` (≈`0.013389842534680054`).

**Exact rational envelope.** For `0<u<1`: `e^u - 1 = Σ_{n≥1} u^n/n! ≤ Σ_{n≥1} u^n = u/(1-u)`. For `z≥0`: `log(1+z) ≤ z`. Therefore `Phi_*(x) ≤ U(x) := 2 Σ_{i=0}^3 2^{3-i} (u_i/(1-u_i))^2`, `u_i=3^i x`. At `x0=13/5000`, exact rational evaluation gives `U(x0) = 4510755686051960411795948830/315434892055266535668205698961 = 0.014300116441340428...` - the previously hard-coded fraction exactly.

**Strict separation.** `Phi_*(x0) < U(x0) < 2/137`; `U(x0)-Phi_*(x0) ≈ 0.00091027 > 9/10000`; `2/137-U(x0) ≈ 0.00029842`. Hence the fraction is a valid strict rational upper bound/envelope, not a transcription error in its digits, and not the value of `Phi_*`.

**Root bracket.** `Phi_*(0.00271157) ≈ 0.014598519999098856 < 2/137 = 0.014598540145985... < Phi_*(0.00271158) ≈ 0.014598630799086625`. Since each summand has derivative `2(e^u-1)e^u 3^i/(1+(e^u-1)^2) > 0`, `Phi_*` is strictly increasing on `x>0`; its root `x_*` is unique, lies in `(0.00271157, 0.00271158)`, and satisfies `x0=13/5000 < x_*`. Also `x_W1=0.002711571818314235` lies in the bracket and `e^{x_W1}-1 ∈ (0.002715251454291249, ...)` agrees with `sigma_W1` to `<1e-12`.

**Torus constants.** `delta_10^max = 25/1708·(3416/3425)^1024 = 9.89266264832659e-4 > 1/8192` (old dyadic coverage at level 10 false), repaired at level 11 by `delta_11^max = 6.6861213783720e-5 < 1/8192`; `delta_10^max < x0`; `1/35072 < 1/8192 < x0`; MAC(2): `512·(1/35072)=2/137`, `512/(2/137)=35072`; `E^{±}` defect endpoint `16(E_++E_-)S^4=512` at `S=2`, reaching only `F14` (extensive), never a gap or continuum conclusion.

**Erratum.** An earlier consumer card wrote `Phi_*(13/5000) = 4510.../3154... = 0.014300116441340...`; correct is `Phi_*(13/5000) = 0.013389842534680... ≤ 4510.../3154... = 0.014300116441340... < 2/137`. A previous consumer contract line already used `≤` and is correct. The inequality `<2/137` holds for both the value and the envelope with margin.

---

## 4. Errata and presentation reconciliation

1. **Gap route update.** A rational-majorant gap card `>93/(20000 ell0)` is valid but not sharpest; the exact-envelope route `>363/(50000 ell0)=0.00726/ell0` (`242/155` improvement) supersedes it for sharpness. Consumers must quote the route label; the printed `log(3425/3416)/ell0` and rounded `23/(5000 ell0)` remain valid baselines/fallbacks.
2. **Shortest chain non-uniqueness (target-qualified).** Strict `GAP_SEED` has four tied 6-leaf bundles `OS5 + {E_SEED, CB0, CB1, UPT}`; the OS+gap disjunction (`GAP`/`GAP_SEED_HYP`/`OS_PLUS_GAP`) has five tied 6-leaf bundles, adding `OS5 + {E_HYP}`. `E_HYP` is the exact gap-equivalent node; `E_SEED=E^+` is the source-faithful quantitative seed; `CB0/CB1/UPT` are equal-size routes. The 11-leaf Wightman frontier likewise has five tied bundles.
3. **Notation.** Use `x_W1=2.711571818314235e-3`, `sigma_W1=e^{x_W1}-1=2.715251454291e-3`, `x0=13/5000`, `s_seed=2/137`; do not reuse `s_*` for two constants.
4. **Bundle-count convention.** "Unique 11-leaf bundle / 11 singleton cuts" is the `E_HYP`-collapsed statement-locked graph. The E-expanded canonical and unified accepted graphs have 7 bundles `[11×5,13,15]` and 25 minimal cuts, with five tied shortest 11-leaf bundles. Both are valid at their stated granularity; do not combine "unique" with "25 cuts".
5. **`Phi_*` bound/value conflation.** See Section 3.
6. **Projection dependence of gap counts (unified-DAG reconciliation).** Reduced 46-node projection: `GAP_TARGET` 8 bundles / 80 cuts / blocking number 2; `GAP_H2` is the specific 4-leaf repaired One-Cube rule. Accepted union: 65 nodes / 44 open leaves; `GAP_WALL2` 6 bundles `[2,3,3,4,4,5]` / 30 cuts / blocking number 2 with exactly two minimum cuts `{DEF44_LIMIT, H2_DIAG_IR}`, `{DEF44_LIMIT, FT_W}`; statement-locked `GAP_TARGET` 7 bundles / 30 cuts / blocking number 3; unified `GAP_TARGET` 13 bundles / 450 cuts / blocking number 9 (30 minimum cuts); smallest open gap bundle `{E_HYP}` (1 leaf); smallest OS-independent accepted gap bundle `{H2_DIAG_IR, FT_W}` (2 leaves); `GAP_SEED` (6 bundles) and `GAP_SEED_HYP` (7 bundles) are distinct nodes. Quote every blocking/cut number with graph and target.
7. **Carried errata.** Earlier accepted errata (E_HYP vs finite-box seed node identity; 8-leaf vs 11-leaf convention; missing `H1` in diagonal H2 bundles; eta-sharpened UV criteria counterexample `180/637>15/64`; `I1` excluded from Wightman reconstruction; `s_*` collision; one-sided `E^+` vs two-sided `E^{±}`) remain in force and are not re-litigated. No actual-Wilson overclaim appears in the final labels of the source reports; the defects are consumer wording, route-label, and frontier-granularity issues.

---

## 5. Verification

The companion certificate is pure Python 3 standard library, deterministic, reads no files, and uses no network: 90 checks pass, 0 fail. It covers the 41-name census, all bundle/cut tables and cut duality, branch isolation, C14 counts, exact rational interval constants, the `Phi_*` value/envelope/root bracket, UV/E-split witnesses, errata assertions, projection-reconciliation invariants (including blocking numbers and cut-size distributions), and four deterministic corruption controls:

1. `+1%` seed perturbation gives `q > 1.004` and is rejected;
2. `C_exp + 1/100` gives `-log q = 0.0071175... < 363/50000` and is rejected;
3. removing `E_HYP`'s open-leaf status changes the `WIGHTMAN_ALL` bundle count from 7 to 6;
4. deleting the `OS_BASE` rule makes `OS_BASE` underivable.

Independent replays of the two seed certificates reproduce 115/0 (byte-identical log) and 114/0; an independent unified-DAG certificate replays at 138/0 (matched tables quoted in Section 1). Limits: finite consumer-graph logic and exact rational arithmetic only; `Phi_*` monotonicity is analytic; `R2(1/7)=15/64` is carried as an inherited literal; no analytic estimate, Lean build, or actual-Wilson theorem is claimed.

---

## 6. Final labels

- `PROVED`: finite consumer-graph census, acyclicity, bundle/cut tables, duality, scope checks, C14 alternative counts, exact rational constants and directed intervals, `Phi_*` value/envelope/root bracket, projection-reconciliation invariants, corruption controls.
- `PROVED-CONDITIONAL`: consumer cards CENSUS/CHAIN, E-SPLIT, E_SEED-to-gap route table, Wightman frontiers, H2/BP_LOC, torus/`Phi_*` card, all on named open leaves or quoted One-Cube implication.
- `ERRATA`: the seven reconciliation items in Section 4.
- `OPEN`: actual 4D SU(2) Wilson `E^+`, `E^{±}`, `E_HYP`, `E_SEED`, `(H2)_diag`, `H1`, `DEF44_DIAG`, `REG_Z_AC`, `FB`, `RB`, `R47`, four Balaban/Smith reading leaves, `I2`/C14 roots, frame and sharp-time leaves, `ALL_G_LIFT`, all other Wall-II leaves, constructive existence, mass gap, and the Clay problem.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
