# Unified UV-OS and Mass-Gap Consumer Bridge: Expanded Frontiers, Cut-Sets, and Missing-Hypothesis Register

## Integrator card

- **Exact claims / labels:**
  1. `PROVED-CONDITIONAL` (unified consumer reduction): one typed AND-dependency consumer graph (62 nodes, 80 edges, acyclic 62/62) unifies the constructive existence/UV-OS branch, the single-cubic-torus mass-gap route (historically Wall-I), and the block-averaging route (historically Wall-II). Exact source frontiers are given for 17 consumer targets with `UV_FEAS` carried as a constructible input and `BAL` expanded into `BAL_PRINT + B5_B6_READ + SMITH_4_5 + SMITH_5_11`.
  2. `PROVED` (graph/arithmetic certificate, 370 PASS / 0 FAIL): every frontier, audit cut-set, analytic cut-set, minimal closure set, single/pair root-sensitivity flip, constant identity, and no-leak assertion is machine-checked by a deterministic pure-stdlib script.
  3. `ERRATUM / ADJUDICATION`: earlier merged consumer tables compressed the block-averaging gap frontier to `{H1,H2}` while the block-averaging contract requires `(H2)_diag`, diagonal Def.-44 existence/nontriviality, and uniform Z/AC regularity. Corrected here: `BP_LOC <- {H1,H2_DIAG}`, `GAP_H2 <- {H1,H2_DIAG,DEF44_DIAG,REG_Z_AC}`, open cut-set `{H2_DIAG,DEF44_DIAG,REG_Z_AC}`.
  4. `ERRATUM` (carried and re-verified): the dyadic level `j=10` does not cover `1/8192`; exact `delta_10^max = 25/1708*(3416/3425)^1024 = 9.89266e-4 > 1/8192`, repaired at `j=11` with `delta_11^max = 6.68612e-5 < 1/8192`. The `MAC(2)` threshold `1/35072` gives `D <= 2/137`.
  5. `PROVED` (expanded-frontier consequence): with the four audit gaps `{B5_B6_READ, SMITH_4_5, SMITH_5_11, R47}` treated as separate sources, no single missing root and no pair of missing roots closes any UV-OS/existence conclusion; the minimal closure of `OS_BASE` is all four audit gaps. Among all 19 obligations, the only single-root flip is `H2_DIAG => BP_LOC` under the quoted Cor.166 supply of `H1`.
  6. `PROOF SKETCH WITH GAPS`: `R47` (Remark 4.7 reading). `OPEN`: all analytic roots `I1`, `I2`, `E_HYP`, `E_SEED`, frame inputs, `SHARP_TIME`, single-cubic-torus inputs `(B_*)`/`X<=1/35072`, `(H2)_diag`, diagonal Def.-44 limit/nontriviality, Z/AC regularity, `FB`, `RB`; actual 4D SU(2) Wilson existence, uniqueness, mass gap, Wightman/all-field reconstruction, and Clay problem remain `OPEN`.
- **Scope:** exact rational arithmetic, finite graph certificates, source-locked conditional implications, and statement-lock adjudication only. No actual 4D SU(2) Wilson theorem, construction, or mass-gap claim is proved. Band-class, relaxation-class, model-class, and external results annotate constants and obstructions; they add no edge to any Wilson conclusion.
- **Constants:** `R1(1/7)=15/49`, `R2(1/7)=15/64`; `D'=3A_L/2+2E`, `rho=(2E-A_L/2)_+`, `n0=ceil(8E/A_L)`, `C_8=16/3`, `C_6=4`; `s_*=2/137`; `C_new=426149/6250`, `q_new=426149/428125`, `1-q_new=1976/428125 > 23/5000`; gap `>23/(5000 ell0)`, improved `C_opt` gives `>93/(20000 ell0)`, simpler `29/(6250 ell0)` (factor `116/115`); `E_pm` upper `16(E_++E_-)S^4`, at `S=2,E+-=1` value `512`, ratio `35072`, extensive-only threshold `E_++E_- <= 1/(1096 S^4)`; `delta_10^max > 1/8192`, `delta_11^max < 1/8192`, `x0=13/5000`, `Phi_*(13/5000) < 2/137`; `1/35072 < 1/8192 < x0 < x_*`; `varpi=min(1/2,1/C_A)/Gamma`, `m_*^imp = (625/256) m_* = varpi/(16 e^2 ell)`; `45 ln 2 > 30 > 2/137`; `exp(128/137)=2.54545... < 3`.
- **Files:** `REPORT.md`; `consumer_bridge.py`; `consumer_bridge.log` (370 PASS / 0 FAIL, pure stdlib, deterministic, no file reads); `CLAIM.md`. The certificate script and log accompany this report in the slot directory.
- **One-line public summary:** a unified, machine-checked consumer bridge from the UV-OS existence graph to the single-cubic-torus and block-averaging mass-gap contracts, with expanded audit frontiers, exact constants, root-sensitivity closure sets, and every missing hypothesis named.
- **Opening exploited:** the earlier report 37-node consumer graph with `UV_FEAS` and mass-gap contracts, the earlier report merged 48-node graph with `E_HYP`/`E_SEED` split and block-averaging route, the earlier report frontier qualification that `{BAL,R47}` hides named sub-premises, and the accepted earlier report/244/245/246/247/248/249/250/251/252/254/258/259/260 algebra, source, and model results.
- **Ledger item moved:** C13-L8 consumer bridge (with scope enforcement for C13-L1 and C13-L7): moved from two partially consistent consumer graphs to one expanded-frontier certificate with split audit/analytic cut-sets, minimal closure and root-sensitivity tables, a corrected block-averaging gap frontier, a unified missing-hypothesis register, and an accepted-result-to-consumer map.

---

## 1. Opening exploited and ledger change

The prior consumer certificates are not jointly closed under their own corrections:

1. The 37-node graph adds the constructible parameter node `UV_FEAS` below `T48_5` and supplies the single-cubic-torus and block-averaging contracts, but keeps `BAL` compressed to a single node and uses a compressed `BAL`/`R47` frontier.
2. The 48-node merged graph separates `E_HYP` from `E_SEED`, adds the block-averaging branch and its model separators, but drops `UV_FEAS` and displays the block-averaging gap frontier as `{H1,H2}`. Its own prose says the conclusion holds for every Def.-44 limit, and the block-averaging contract explicitly requires the diagonal Def.-44 limit with existence/nontriviality and uniform Z/AC regularity. Those are load-bearing hypotheses, not bookkeeping.
3. The frontier audit of earlier report records that `OS_BASE <- {BAL,R47}` is valid only as a high-level summary if `BAL` is expanded to `BAL_PRINT + {B5,B6}_reading + SMITH_4_5 + SMITH_5_11`, none of the first four fully line-audited.

This report closes those gaps as a consumer deliverable: one 62-node graph, exact frontiers, split cut-sets, minimal closures, root-sensitivity flips, and a hypothesis register. The opening exploited is the pair of accepted consumer graphs plus the accepted frontier audit; the result is the unified certificate below; the ledger change is a corrected C13-L8 frontier and contract with exact missing-hypothesis obligations.

## 2. Unified consumer graph and exact frontiers

### 2.1 Premise classes

- **Printed input (not an open analytic root):** `BAL_PRINT` = Balaban `(B1)-(B6)` at printed/OCR-audited scope with the formal citation/wording patches (add the CMP 102 reference for (B1); narrow B2 to its printed theorems; bypass unprinted `(3.132)` via Smith Lemma 4.22(O1); align B3(b), B4 wording, and Lean locks). `BAL_PRINT` is assumed as the printed package and is not re-audited here.
- **Constructible parameter node:** `UV_FEAS` = `0 < beta_B <= 1/7`, order lock, `D' gamma^2 <= R1(beta_B)`, redundant second comparison, summation condition `(gamma^2 + C_{kappa_*}) gamma^4 <= theta_B`, and gamma smallness. It is constructible by choosing `beta_B = 1/7` first and then `0 < gamma^2 <= 15/(49 D')`. Exact failing witness: `A_L=1, E=0, D'=3/2, gamma^2=15/343, beta_B=1/100` gives `D' gamma^2 = 45/686 > 201/10000 = R1(1/100)`.
- **Audit gaps:** `AUDIT = {B5_B6_READ, SMITH_4_5, SMITH_5_11, R47}`. These are reading, verification, or line-audit obligations, not analytic inputs.
- **Analytic open roots:** `OPEN = {I1, I2, E_HYP, E_SEED, SD_FRAME, WARD_FRAME, AN_FRAME, SHARP_TIME, W1_BSTAR, W1_X_MAC2, H2_DIAG, DEF44_DIAG, REG_Z_AC, FB, RB}`.
- **Quoted supplied input:** `H1` (One Cube `(H1)`, supplied on the diagonal tower for `k>=12` by quoted Corollary 166 of Hexagon `2610.00341v7`; actual Wilson input remains open outside the quoted implication).
- **Printed quote (extensive only):** `E_pm` (LF2 CMP 122 p.356: `E_-,E_+` independent of `k,T_eta,U_k`). It reaches only `F14`.
- **Diagnostic non-frontier input:** `STEP_INV` = step invariance `b_j = b = A_L`. It is source-unsupported (line-locked source obstruction plus 1D block-spin and alternating-kernel model counterexamples) and is absent from every consumer frontier.
- **Non-Wilson sinks:** five external packages and seven model-class separators terminate in `EXT_COMPARE` or `INDEP` only.

Write `CORE = {BAL_PRINT, B5_B6_READ, SMITH_4_5, SMITH_5_11, R47, UV_FEAS}`. Every frontier below is the exact set of source ancestors in the 62-node graph.

| Consumer target | Exact expanded source frontier | Label |
|---|---|---|
| `OS_BASE` | `CORE` | `PROVED-CONDITIONAL` |
| `OPE` | `CORE + {I1}` | `PROVED-CONDITIONAL` |
| `STRESS` | `CORE + {I2}` | `PROVED-CONDITIONAL` |
| `GAP` | `CORE + {E_HYP}` | `PROVED-CONDITIONAL` |
| `GAP_SEED` | `CORE + {E_SEED}` | `PROVED-CONDITIONAL` |
| `GAP_W1` | `CORE + {W1_BSTAR}` | `PROVED-CONDITIONAL` |
| `GAP_MAC2` | `CORE + {W1_X_MAC2}` | `PROVED-CONDITIONAL` |
| `E4_COORD` | `CORE + {E_HYP}` | `PROVED-CONDITIONAL` |
| `E1_SCALAR`, `WIGHTMAN_SCALAR`, `CLUSTER_SCALAR` | `CORE + {E_HYP, I2}` | `PROVED-CONDITIONAL` |
| `E1_FRAME` | `CORE + {E_HYP, I2, SD_FRAME, WARD_FRAME, AN_FRAME}` | `OPEN` |
| `WIGHTMAN_ALL` | `CORE + {E_HYP, I2, SD_FRAME, WARD_FRAME, AN_FRAME, SHARP_TIME}` | `OPEN` |
| `BP_LOC` | `{H1, H2_DIAG}` | `PROVED-CONDITIONAL` on quoted external input |
| `GAP_H2` | `{H1, H2_DIAG, DEF44_DIAG, REG_Z_AC}` | `PROVED-CONDITIONAL` on quoted external input |
| `BRIDGE_H2` | `CORE + {H1, H2_DIAG, DEF44_DIAG, REG_Z_AC, FB, RB}` | `OPEN` |
| `F14` | `{Epm}` | `PROVED-CONDITIONAL` (extensive only) |

### 2.2 Audit and analytic cut-sets

The obligations are `AUDIT` (4 audit gaps) and `OPEN` (15 analytic roots). The exact cut-sets split as follows.

| Consumer target | Audit cut-set | Analytic cut-set |
|---|---|---|
| `OS_BASE` | `AUDIT` | empty |
| `OPE` | `AUDIT` | `{I1}` |
| `STRESS` | `AUDIT` | `{I2}` |
| `GAP`, `E4_COORD` | `AUDIT` | `{E_HYP}` |
| `GAP_SEED` | `AUDIT` | `{E_SEED}` |
| `GAP_W1` | `AUDIT` | `{W1_BSTAR}` |
| `GAP_MAC2` | `AUDIT` | `{W1_X_MAC2}` |
| `E1_SCALAR`, `WIGHTMAN_SCALAR`, `CLUSTER_SCALAR` | `AUDIT` | `{E_HYP, I2}` |
| `E1_FRAME` | `AUDIT` | `{E_HYP, I2, SD_FRAME, WARD_FRAME, AN_FRAME}` |
| `WIGHTMAN_ALL` | `AUDIT` | `{E_HYP, I2, SD_FRAME, WARD_FRAME, AN_FRAME, SHARP_TIME}` |
| `BP_LOC` | empty | `{H2_DIAG}` |
| `GAP_H2` | empty | `{H2_DIAG, DEF44_DIAG, REG_Z_AC}` |
| `BRIDGE_H2` | `AUDIT` | `{H2_DIAG, DEF44_DIAG, REG_Z_AC, FB, RB}` |
| `F14` | empty | empty |

`I1` is never needed for `GAP`, `E4_COORD`, or `E1_SCALAR`; `I2` is never needed for `GAP`, `E4_COORD`, or `GAP_H2`; `E_HYP` and `E_SEED` are separate branches (`E_SEED => E_HYP` one-way via Proposition 10.76 with `E_DISCHARGE`); `E_pm` reaches only `F14`; `STEP_INV` reaches no conclusion.

### 2.3 Minimal closures and root-sensitivity theorem

Because every conclusion is an AND of its exact source frontier, its unique minimal closure set is its total cut-set.

| Consumer target | Minimal closure size | Minimal closure set |
|---|---|---|
| `F14` | 0 | empty |
| `BP_LOC` | 1 | `{H2_DIAG}` (with `H1` quoted supplied) |
| `GAP_H2` | 3 | `{H2_DIAG, DEF44_DIAG, REG_Z_AC}` |
| `OS_BASE` | 4 | `AUDIT` |
| `GAP`, `GAP_SEED`, `GAP_W1`, `GAP_MAC2`, `OPE`, `STRESS`, `E4_COORD` | 5 | `AUDIT` + one analytic root |
| `E1_SCALAR`, `WIGHTMAN_SCALAR`, `CLUSTER_SCALAR` | 6 | `AUDIT + {E_HYP,I2}` |
| `E1_FRAME` | 9 | `AUDIT + {E_HYP,I2,SD_FRAME,WARD_FRAME,AN_FRAME}` |
| `WIGHTMAN_ALL` | 10 | `AUDIT + {E_HYP,I2,SD_FRAME,WARD_FRAME,AN_FRAME,SHARP_TIME}` |
| `BRIDGE_H2` | 9 | `AUDIT + {H2_DIAG,DEF44_DIAG,REG_Z_AC,FB,RB}` |

**Root-sensitivity (`PROVED` by exhaustive enumeration over the 19 obligations):**

1. Single-root flips: only `{H2_DIAG}` discharges one conclusion (`BP_LOC`, relying on quoted `H1`). No single root discharges any UV-OS/existence conclusion, `GAP_H2`, or `BRIDGE_H2`.
2. Pair flips: no pair adds any conclusion beyond `BP_LOC`; every pair hit contains `H2_DIAG`. In particular no pair of analytic roots closes `GAP_H2` (needs `H2_DIAG + DEF44_DIAG + REG_Z_AC`) and no pair closes `OS_BASE` (needs all four audit gaps).
3. After all four audit gaps are assumed resolved: `E_HYP` discharges `GAP` and `E4_COORD`; `E_SEED` discharges `GAP_SEED`; `I1` discharges only `OPE`; `I2` discharges only `STRESS`; `W1_BSTAR` discharges `GAP_W1`; `W1_X_MAC2` discharges `GAP_MAC2`; `{E_HYP,I2}` discharges the scalar trio `E1_SCALAR`, `WIGHTMAN_SCALAR`, `CLUSTER_SCALAR`; `{H2_DIAG,DEF44_DIAG,REG_Z_AC}` discharges `GAP_H2`. No arrow crosses between the two branches without the named bridge roots `FB`, `RB`.

## 3. Adjudications and errata carried into the report consumer contract

1. **Expanded existence frontier.** `OS_BASE` is not recorded as `{BAL,R47}`; the audited frontier is `CORE = {BAL_PRINT,B5_B6_READ,SMITH_4_5,SMITH_5_11,R47,UV_FEAS}`. `UV_FEAS` is restored from the 37-node graph; the four audit gaps are separated from 15 analytic open roots. This implements the earlier report frontier qualification at consumer level.
2. **Block-averaging gap frontier conflict resolved.** Earlier merged table displayed `GAP_H2 <- {H1,H2}`; the block-averaging contract requires `(H2)_diag`, diagonal Def.-44 limit with existence/nontriviality, and uniform Z/AC regularity, while `H1` is supplied by quoted Corollary 166. Corrected consumer statement: `BP_LOC <- {H1,H2_DIAG}`; `GAP_H2 <- {H1,H2_DIAG,DEF44_DIAG,REG_Z_AC}`; open cut-set `{H2_DIAG,DEF44_DIAG,REG_Z_AC}`; `BRIDGE_H2 <- {OS_BASE,GAP_H2,FB,RB}`. The unfiled earlier report script independently encodes the same correction (its `GAP_H2` includes `DEF44_DIAG` and `REG_Z_AC`); no report report was filed, so the adjudication here rests on the earlier report contract and the earlier report prose itself.
3. **Single-cubic-torus dyadic erratum.** `delta_10^max = 25/1708*(3416/3425)^1024 > 1/8192` exactly; `j=10` does not cover `1/8192`. Repair at `j=11`: `delta_11^max < 1/8192`. Also `delta_10^max < 13/5000` and `Phi_*(13/5000) <= 4510755686051960411795948830/315434892055266535668205698961 < 2/137`. Threshold chain `1/35072 < 1/8192 < 13/5000 < x_*`.
4. **Seed versus gap hypothesis and rates.** `E_HYP` (Hypothesis 10.16) and `E_SEED` (`D_N(h;ell0)<=2/137` for all `N>=K` at one admissible side plus dyadic sides) are distinct consumer nodes; `E_SEED => E_HYP` one-way via `E_DISCHARGE` (Proposition 10.76). Under `E_SEED`, the derived rate `m_{ell0}=ell0^{-1} log(1/Q) >= ell0^{-1} log(1/q_new) > 23/(5000 ell0)` bounds `Delta_perp`; an arbitrary admissible rate `m` merely satisfies `0<m<=Delta_perp`. The optimal `C_opt` refinement (earlier report/249) gives `gap > 93/(20000 ell0)` and the simpler certified `gap > 29/(6250 ell0)`, beating `23/(5000 ell0)` by exact factor `116/115`; the seed ordering is `2/137 < 25/1708 < 1/C_new = 6250/426149`.
5. **Trajectory criterion erratum and repair.** The all-pairs terminal-`h` conditions `D'/h<=R1, rho/h<=R2` are false from the band alone; witness `A_L=1,E=2,beta=1/10,gamma=1/5,h=29,u=(31,51/2,29)` satisfies both (`11/58<=21/100`, `7/58<=21/121`) and every band inequality, but `u0/u1=62/51>121/100`. The sharp band-class criterion is `D'/(h-rho)<=R1(beta)` (here `11/51>21/100`); the trajectory-sharp floor theorem is `D' <= R1(beta)(h-rho)` with `u_n>=h-rho`. The corrected second-comparison threshold is `rho*gamma^2 <= R1` (not `R2`); Smith's older `2E*gamma^2 <= R2` is redundant and not necessary (exact admissible history `(21/2,21/2,23/2,13)` at `A_L=1,E=2,beta=3/10,gamma=1/3`: `4/9>69/169` fails while `11/18<=69/100` and both comparisons hold).
6. **Critical exponent and lock wording.** `nu>2` is the exact critical power-sum threshold; `nu=2` diverges logarithmically; `C_6=4` at `A_L=1` and `kappa=6` is the least integer giving a uniform `g_n^{nu-6}` right-hand side; `kappa_*>=7` is a sufficient convenient choice, not sharp. Parameter order lock: fix `beta_B in (0,1/7]` before `gamma` or impose `D' gamma^2<=15/49` and choose `beta_B in [sqrt(1+D' gamma^2)-1,1/7]`. Lean lock inventory carried from the page-image/static audits: 14 nonnegative `beta_B` sites in 12 files and 4 `7<=kappa_s` sites in 4 files, zero `beta_B<=1/7` sites, three positive `0<beta_B` sites; residual page images LF2 and RG1 remain open.
7. **Step invariance is not exported.** `STEP_INV` reverts to `OPEN_UNSUPPORTED`: depth-`j` nested `log Z^(j)` and k-indexed `Delta_k`/`Q_j` block comparison across steps, plus a 1D quartic block-spin analogy `b_0 != b_1` and a finite 4D box determinant model. The conditional algebra `b_j=b => b=A_L => [A_L/2,3A_L/2]` is valid, but no consumer conclusion uses it; `T2` membership in the trajectory phase diagram is `OPEN`.
8. **Extensive defect refinement.** Reflection positivity tightens the `E_pm` defect interval to `[0, 16(E_++E_-)S^4]` (negative endpoint unattainable under RP), while the upper endpoint and ratio remain `512` and `35072` at `S=2,E+-=1`; the extensive-only equivalence threshold is `E_++E_- <= 1/(1096 S^4)` (`1/17536` at `S=2`). An explicit RP/translation/`B_4` d-sector model (`Z_S=d`, zero transfer gap) has `D=15 log d` (`d=2`: `15 log 2 > 2/137`), so `E_pm` plus those symmetries still cannot imply the seed or clustering. `E_pm` reaches only `F14`.

## 4. Unified missing-hypothesis register

| Symbol | Class | Exact statement | Source locator / authority | Discharge status |
|---|---|---|---|---|
| `BAL_PRINT` | printed input | Balaban `(B1)-(B6)` printed/OCR package with formal patches | earlier report section 4; earlier report; earlier report/251 | printed input; formal patches remain |
| `B5_B6_READ` | audit gap | `(B5)/(B6)` insertion and large-field history readings | RG2 CMP 116 (B5); LF2 (B6); earlier report table; earlier report section 5 | line audit open |
| `SMITH_4_5` | audit gap | Smith section 4.5 one-loop chain; `HeadInput.lh7` partial | earlier report section 3.2; earlier report section 5 | full verification open |
| `SMITH_5_11` | audit gap | Smith sections 5-11 estimates not fully line-audited | earlier report section 5 | line audit open |
| `R47` | reading gap | Remark 4.7 reading of `(B4)`: comparisons `(2.6)`, summation with `kappa_*>=7`, upper half every step, lower half on `m>=n0` | Smith sec03.tex:558-598 | `PROOF SKETCH WITH GAPS` |
| `UV_FEAS` | constructible | `0<beta_B<=1/7`, order lock, `D' gamma^2<=R1`, summation, gamma smallness | Smith sec03.tex:2679-2705; earlier report; earlier report | constructible: `beta_B=1/7` first, then `gamma^2<=15/(49D')` |
| `I1` | analytic open | `(I1)` joining-scale local-norm OPE input | Smith sec01.tex:253 | open; affects `OPE` only |
| `I2` | analytic open | `(I2)` increment-birth `(IB)`/`(FT)`/Ward input | Smith sec07.tex:2098-2112, 2690-2691 | open; `STRESS` and scalar/frame/all-field E1 branch |
| `E_HYP` | analytic open | Hypothesis 10.16 terminal clustering at some rate `m>0`; equivalently `ker H=C Omega` plus spectral gap | Smith sec09.tex:834-840 | open |
| `E_SEED` | analytic open | `D_N(h;ell0)<=2/137` all `N>=K` at one admissible side plus dyadic sides; alternatives `D_inf<2/137` or one-cutoff `3/274` with tail `<=1/274` | Smith Lemma 10.75, Prop 10.76; earlier report | open; one-way `E_SEED=>E_HYP` |
| `SD_FRAME` | analytic open | `(SD)` on two-frame lists | Smith sec08.tex:998-1015 | open |
| `WARD_FRAME` | analytic open | Ward identity on frame lists | Smith sec08.tex:998-1015 | open |
| `AN_FRAME` | analytic open | `(AN)` on frame lists | Smith sec08.tex:998-1015 | open |
| `SHARP_TIME` | analytic open | sharp-time operator fields and contacts | Smith sec10.tex:560-583 disclaimer | open |
| `W1_BSTAR` | analytic open | `(B_*)`: `theta_N^cub(s)<=e^{x_*}-1=s_*` for all `N>=K`; `E <=> (B_*)` on `[delta_10^max,x_*]` | earlier report section 2 | open actual Wilson; dyadic repair at `j=11` for `1/8192` |
| `W1_X_MAC2` | analytic open | `X_{(2S)^3}(S)<=1/35072` | earlier report section 2.1 | open actual Wilson; implies `D<=2/137` by `MAC(2)` |
| `H1` | quoted supplied | One Cube `(H1)`; Cor.166 supplies `BP(n0,1/2)` on diagonal tower `k>=12` | Hexagon `2610.00341v7` Cor.166; earlier report section 3.1 | quoted external input; actual Wilson open |
| `H2_DIAG` | analytic open | `(H2)_diag` split inequality at every dyadic scale with uniform `C_A,Gamma` | One Cube; earlier report section 3.1; earlier report premise ledger | open |
| `DEF44_DIAG` | analytic open | diagonal Def.-44 limit existence and nontriviality | earlier report section 3.2 | open |
| `REG_Z_AC` | analytic open | uniform Z/AC regularity | earlier report section 3.2 | open |
| `FB` | analytic open | finite-box gap+trace / thermal-multiplicity input | earlier report premise ledger, section 2.4 | open |
| `RB` | analytic open | transfer-to-cube/aspect bridge | earlier report premise ledger, section 2.4 | open |
| `Epm` | printed quote | LF2 CMP 122 p.356: `E_-,E_+` independent of `k,T_eta,U_k` | LF2 p.356; earlier report RP refinement | extensive only; reaches `F14` only |
| `STEP_INV` | diagnostic only | step-invariance `b_j=b=A_L` | earlier report source obstruction; earlier report model; earlier report conditional algebra | not in any consumer frontier |

The certificate checks that the register covers exactly the 19 obligations plus `BAL_PRINT`, `UV_FEAS`, `H1`, `Epm`, and `STEP_INV`, and that every obligation lies on at least one consumer cut-set.

## 5. Accepted-result-to-consumer map

Labels and scopes are those of the accepted reports; model, relaxation-class, finite-model, and band-class results annotate constants/obstructions and add no edge to a Wilson conclusion.

| Accepted slot | Label(s) | Result carried to consumer | Consumer nodes annotated |
|---|---|---|---|
| earlier report | `PROVED`/`PROVED-CONDITIONAL` | Theorems A/B/C band criterion, `nu>2`, sharp `n0`; `E_pm` no-go | `T48_14`, `B4plus`, `T48_5`, `TRAJ`, `F14` |
| earlier report | `PROVED`/`COUNTEREXAMPLE`/`PROVED-CONDITIONAL` | trajectory-sharp terminal theorem; last-window negative increment | `GAP`, `GAP_SEED` |
| earlier report | `PROVED-CONDITIONAL`/`PROVED` | consumer reduction theorem, 36-node DAG, frontier certificate | `OS_BASE`, `GAP`, `WIGHTMAN_ALL` |
| earlier report | `PROVED` | Lean rational core, `beta_pos_of_condition`, `R2(1/1000)` erratum | `UV_FEAS` |
| earlier report | `PROVED`/`COUNTEREXAMPLE` | interval relaxation `N_max`; extensive-only iff; `B subset I` | `F14` |
| earlier report | `PROVED`/`PROVED-CONDITIONAL` | optimal `C_opt`; gap `>93/(20000 ell0)` | `GAP_SEED`, `E_DISCHARGE` |
| earlier report | `PROVED`/`COUNTEREXAMPLE` | floor `u_n>=h-rho`; `D'<=R1(h-rho)`; DS1/DS2 witness | `TRAJ`, `GAP` |
| earlier report | `COUNTEREXAMPLE`/`PROVED`/`OPEN` | source obstruction to `b_j=b`; 1D block-spin counterexample | `STEP_INV`, `INDEP` (diagnostic) |
| earlier report | `PROVED`/`QUOTE (PAGE IMAGE)` | PBG/CMP page images; `kappa=6` least integer; 14-site patch | `BAL_PRINT`, `UV_FEAS` |
| earlier report | `PROVED`/`COUNTEREXAMPLE`/`PROVED-CONDITIONAL` | T0/T1/T2 phase diagram; `nu=2` exact; sharp `n0`; SU(2) constants | `TRAJ`, `GAP` |
| earlier report | `PROVED` | greedy optimality; `s_opt` bracket; gap `>29/(6250 ell0)` | `GAP_SEED`, `E_DISCHARGE` |
| earlier report | `PROVED`/`COUNTEREXAMPLE`/`PROVED-CONDITIONAL` | finite 4D box determinant; alternating-kernel DS2 model | `STEP_INV`, `INDEP` (diagnostic) |
| earlier report | `PROVED`/`QUOTE (PAGE IMAGE)` | 14-site/12-file Register; 4 `kappa` sites; `(C2)` erratum; band exactness | `BAL_PRINT`, `UV_FEAS`, `OS_BASE` |
| earlier report | `COUNTEREXAMPLE`/`ERRATUM`/`PROVED` | all-pairs terminal-`h` refuted; `D'/(h-rho)<=R1`; expanded frontier | `GAP`, `GAP_W1`, `OS_BASE` |
| earlier report | `PROVED` | OCR counts, 28 TeX anchors, 36-node/51-edge DAG, Lean erratum | `BAL_PRINT` |
| earlier report | `PROVED`/`PROVED-CONDITIONAL`/`ERRATUM` | `UV_FEAS` node; single-cubic-torus contract; `delta_10` erratum; block-averaging cut-set | `OS_BASE`, `GAP_W1`, `GAP_MAC2`, `GAP_H2` |
| earlier report | `PROVED`/`PROVED-CONDITIONAL`/`COUNTEREXAMPLE` | `E_HYP`/`E_SEED` split; merged 48-node DAG; separators | `GAP`, `GAP_SEED`, `GAP_H2`, `BRIDGE_H2` |
| earlier report | `PROVED` | clean-room 85/0; 20/20 seed reruns; 71-input manifest | `OS_BASE`, `GAP` |
| earlier report | `PROVED`/`FACT` | external no-transfer map; licence pins | five external nodes, `EXT_COMPARE` |
| earlier report | `PROVED`/`COUNTEREXAMPLE` | RP defect interval; d-sector `D=15 log d`; no-go | `F14` |

Cross-campaign mapping (all targets remain open roots; no cross-campaign proved edge to a Wilson conclusion): C14-L1/L2/L3 -> `I1`; C14-L2/L3/L4 -> `I2`; C13-L2 -> `STEP_INV` (diagnostic only); C15-L2/L5 `(UPT)=>(R0)=>E` -> alternate `E_HYP` route; C17-L7 Borel/legal-torus H2 -> `H2_DIAG`; C10-L8 -> no proved edge into `BAL_PRINT`/`R47`/`I1`/`I2`/`E_HYP`; C11-L8 -> may harden `BAL_PRINT`, no replacement; C12-L8 literal L10/`(SI+)`/moving-CFN -> `SMITH_5_11`, no `E`, `I1`, or `I2`.

## 6. Exact constant checks and reproduction

`python3 consumer_bridge.py > consumer_bridge.log` exits 0 with **370 PASS / 0 FAIL** (pure stdlib, deterministic, no file reads). Sections:

- **A. Constants:** seed splits, `C_new/q_new`, gap rates `23/5000`, `29/6250`, `93/20000`, `R1/R2`, `n0`, `C_nu`, `UV_FEAS` failing witness, order lock, report witness and repaired `D'/(h-rho)<=R1`, Smith slack witness, `E_pm` upper endpoint `512`, ratio `35072`, extensive-only threshold `1/17536`, and `MAC(2)`.
- **B. Single-cubic-torus route:** exact `delta_10^max > 1/8192`, `delta_11^max < 1/8192`, `delta_10 < x0`, rational `Phi_*(13/5000) < 2/137`, threshold chain `1/35072 < 1/8192 < x0 < x_*`, `x_*`/`s_*` decimal consistency.
- **C. Block-averaging route:** `varpi`, `625/256` improvement, `45 ln 2` separator, `exp(128/137)` budget, `M>=3` failure.
- **D. Unified graph:** 62 nodes, 80 edges, acyclic topological order 62/62; source partition; 24 exact frontiers; 17 exact audit and analytic cut-sets; every obligation lies on a cut-set; existence-core no-leak; branch independence; `E_pm` and `STEP_INV` isolation; external/model sinks; minimal closures; exhaustive single-root and pair-root sensitivity; corrected `GAP_H2` frontier.
- **E. Register and result map:** every hypothesis entry matches its DAG status, all accepted results map only to declared nodes with scope-consistent labels, and all cross-campaign targets/statuses are valid.

**Final labels.** `PROVED`: finite graph/frontier/cut-set/closure/sensitivity certificate (370/0), exact rational constant checks, `delta_10^max > 1/8192` and `delta_11^max < 1/8192`, `MAC(2)` arithmetic, and the corrected block-averaging frontier adjudication. `PROVED-CONDITIONAL`: all consumer conclusions on their exact expanded frontiers, including the two mass-gap routes on quoted external inputs. `ERRATUM`: earlier `{BAL,R47}` over-compression, earlier `{H1,H2}` block-averaging gap frontier, and the `j=10` dyadic coverage claim. `PROOF SKETCH WITH GAPS`: `R47` reading. `OPEN`: actual 4D SU(2) Wilson existence, uniqueness, mass gap, Wightman/all-field reconstruction, sharp-time fields, contacts, all 15 analytic roots, `STEP_INV` source proof, and the Clay problem.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
