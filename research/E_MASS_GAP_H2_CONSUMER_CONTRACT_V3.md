# Consumer contract for E, mass gap and H2: theorem-and-constant sheet, graph-derived frontiers, and overclaim corrections

## Summary card

- **Deliverable:** a consumer-ready theorem-and-constant sheet for the E-seed, mass-gap and block-averaging (H2) routes to the 4D SU(2) Wilson problem; a graph-derived frontier certificate for the 49-node typed AND-dependency graph; and an eight-item errata register correcting inherited consumer statements. Pure Python 3 stdlib exact arithmetic certificate: 64 PASS / 0 FAIL, deterministic, no file reads.
- **Exact claims and labels:**
  1. `PROVED-CONDITIONAL` consumer statements with exact constants and graph-derived source frontiers for `OS_BASE`, `OPE`, `STRESS`, `GAP` (terminal clustering `E_HYP`), `GAP_SEED` (finite-box seed `E_SEED` with exact optimal dyadic constants), `E4_COORD`, scalar `E1`/Wightman/clustering, `E1_FRAME`, `WIGHTMAN_ALL`, the `H2`/`BP_loc` gap statement, `BRIDGE_H2`, and `F14`. All actual-Wilson inputs remain `OPEN`.
  2. `PROVED` exact arithmetic: `C_opt` bracket `68.1822091741 < C_opt < 68.1822091742`, `q_opt=2C_opt/137`, gap rate `> 93/(20000 ell_0)`, threshold bracket `s_opt in (0.014658165750861829, 0.014658165750861830)`, fallback `C_new=426149/6250` with gap `> 23/(5000 ell_0)`, torus-route constants (`delta_10^max > 1/8192`, `j=11` repair, `Phi_*(13/5000) < 2/137`, `1/35072`), block-averaging constant `m_*^imp = varpi/(16 e^2 ell)` with improvement factor `625/256`, and scope separators (`45 ln 2`, `15 ln 2`, inert-multiplicity budget `exp(128/137) < 3`).
  3. `PROVED` graph certificate: explicit 48-node baseline graph (48/48 acyclic, 64 edges, 24 sources); corrected 49-node graph adding the constructible parameter-feasibility node `UV_FEAS -> T48_5` (49/49 acyclic, 65 edges, 25 sources; exactly 16 frontiers change by union with `{UV_FEAS}`); 6-node block-averaging component; every consumer frontier derived from ancestry, not asserted.
  4. `ERRATUM` / `COUNTEREXAMPLE`: eight inherited consumer overclaims/scope errors corrected, including the tautological (non-graph-derived) frontier table of the prior consumer contract, the suppressed four open Balaban reading leaves in the `{R47}`-only cut-set, the range-restricted availability of `(H1)` from Cor. 166, and the actual-DS1 eta-sharpening of the UV-transfer criteria.
- **Scope:** exact rational arithmetic, finite graph/ancestry certificates, and source-locked conditional statements only. No actual 4D SU(2) Wilson existence, continuum construction, uniqueness, E1/E4, Wightman, mass gap, or Clay theorem is claimed; no band, trajectory-class, model, or adjacent-dimension result is promoted to actual Wilson.
- **Key constants:** `R1(1/7)=15/49`, `R2(1/7)=15/64`, `R1(1/10)=21/100`, `R2(1/10)=21/121`; `D'=3A_L/2+2E`, `rho=(2E-A_L/2)_+`, `delta=min(A_L/2,2E)`, `G=gamma^2/(1+delta gamma^2)`; actual-DS1 `eta=C_1 phi(gamma)<=A_L/2`, `D_eta=A_L+eta+2E`, `rho_eta=(2E-A_L+eta)_+`, `delta_eta=min(A_L-eta,2E)`, `G_eta=1/(gamma^{-2}+delta_eta)`; `n0=ceil(8E/A_L)`, `C_nu=2^{nu/2+1}/(A_L(nu-2))`, `C_8=16/3`; `s_seed=2/137`, `C_opt=68.1822091741044...`, `q_opt=2C_opt/137`, `x_opt+x_opt^2/2+x_opt^3/3>93/20000`, `s_opt=0.014658165750861829...`; `C_new=426149/6250=68.18384`, `q_new=426149/428125`, `1-q_new=1976/428125>23/5000`; `x0=13/5000`, `delta_10^max=25/1708*(3416/3425)^1024`, `delta_11^max=25/1708*(3416/3425)^2048`, `512*(1/35072)=2/137`, `16(E_++E_-)S^4` at `S=2,E_+=E_-=1` gives `[0,512]`; `varpi=min(1/2,1/C_A)/Gamma`, `m_*^imp=varpi/(16 e^2 ell)=min(1/2,1/C_A)/(16 e^2 Gamma ell)`, `625/256`, old `16/625`; `15*(128/137)-14=2/137`, `5/2<exp(128/137)<3`.
- **One-line public summary:** A graph-derived consumer contract fixing the exact frontiers and constants for the E, mass-gap and H2 routes, with an eight-item errata register correcting inherited overclaims.
- **Files:** `REPORT.md`, `PUBLIC_REPORT.md`, `consumer_v3.py`, `consumer_v3.log`.

---

## 1. Opening -> result -> change

**Opening.** The inherited consumer contract for E/mass gap/H2 (a carried prior-wave script, 58 PASS / 0 FAIL, no final report) listed an expanded frontier `BAL_FULL + {R47, UV_FEAS}` but implemented its frontier "checks" as literal `frozenset` membership assertions with no graph, edges, ancestry or topological order. It advertised an "open analytic cut-set `{R47}`" after subtracting the four Balaban reading sub-premises first, and stated that `(H1)` is supplied by Cor. 166 outside the open cut-set. Earlier merged-graph reports omitted the accepted `UV_FEAS` node entirely, quoted compressed frontiers `{BAL,R47}` and `{H1,H2}`, and quoted a superseded gap constant.

**Result.** (1) A statement-locked consumer theorem/constant sheet for the existence-OS core, `GAP` (`E_HYP`), `GAP_SEED` (`E_SEED`), the single-cubic-torus mass-gap equivalence, the `H2`/`BP_loc` block-averaging route, and the H2 separators. (2) An explicit graph derivation from the corrected 49-node graph (plus the 6-node block-averaging component and `BAL` expansion), giving exact source frontiers, open cut-sets, branch independence and no-leak checks (64 PASS / 0 FAIL). (3) An eight-item errata register (E1-E9 in the internal report; summarized in §3 below).

**Change.** The consumer statement/constant sheet is moved from a hardcoded, unfiled table to a graph-derived, statement-locked contract with exact optimal constants and corrected scope; actual-Wilson targets remain `OPEN`.

---

## 2. Consumer theorem and constant sheet

### 2.1 Frontier table (graph-derived)

`Full source frontier` below means: expand `BAL` into `{BAL_PRINT, B5_READING, B6_READING, SMITH_4.5, SMITH_5-11}` and refine `GAP_H2` by the 6-node block-averaging component. `BAL_PRINT` is the imported printed Balaban package; the four reading sub-premises and `R47` remain unverified in the corpus; `UV_FEAS` is constructible (choose `beta_B=1/7` first, then `gamma` small enough).

| Consumer statement | Full source frontier | Open-leaf cut-set (actual Wilson) | Label |
|---|---|---|---|
| `OS_BASE` | `BAL_PRINT, B5_READING, B6_READING, SMITH_4.5, SMITH_5-11, R47, UV_FEAS` | `B5_READING, B6_READING, SMITH_4.5, SMITH_5-11, R47` | `PROVED-CONDITIONAL` |
| `OPE` | `OS_BASE + I1` | above `+ I1` | `PROVED-CONDITIONAL` |
| `STRESS` | `OS_BASE + I2` | above `+ I2` | `PROVED-CONDITIONAL` |
| `GAP` | `OS_BASE + E_HYP` | above `+ E_HYP` | `PROVED-CONDITIONAL` |
| `GAP_SEED` | `OS_BASE + E_SEED` | above `+ E_SEED` | `PROVED-CONDITIONAL` |
| `E4_COORD` | `OS_BASE + E_HYP` | above `+ E_HYP` | `PROVED-CONDITIONAL` |
| `E1_SCALAR`, `WIGHTMAN_SCALAR`, `CLUSTER_SCALAR` | `OS_BASE + E_HYP + I2` | above `+ E_HYP + I2` | `PROVED-CONDITIONAL` |
| `E1_FRAME` | `OS_BASE + E_HYP + I2 + SD_FRAME + WARD_FRAME + AN_FRAME` | above `+` frame inputs | `OPEN` |
| `WIGHTMAN_ALL` | `E1_FRAME + SHARP_TIME` | above `+ SHARP_TIME` | `OPEN` |
| `BP_LOC` | `H1, H2_diag` | `H1, H2_diag` | `PROVED-CONDITIONAL` on quoted external implication |
| `GAP_H2` | `H1, H2_diag, DEF44_DIAG, REG_Z_AC` | `H1, H2_diag, DEF44_DIAG, REG_Z_AC` | `PROVED-CONDITIONAL` on quoted external implication |
| `BRIDGE_H2` | `OS_BASE + GAP_H2 + FB + RB` | `OS_BASE` cut-set `+ H1, H2_diag, DEF44_DIAG, REG_Z_AC, FB, RB` | `OPEN` |
| `F14` | `Epm` | `Epm` (printed quote) | `PROVED-CONDITIONAL` (extensive only) |

No cross-branch edge: `GAP` has no `H1/H2/FB/RB` ancestor; `GAP_H2` has no `E_HYP/E_SEED/BAL/R47/UV_FEAS/I1/I2` ancestor; external and model-class nodes reach only comparison/independence notes; `Epm` reaches only `F14`.

### 2.2 Existence-OS core and enrichments

Under `BAL_PRINT + B5_READING + B6_READING + SMITH_4.5 + SMITH_5-11 + R47 + UV_FEAS_eta`, along the exact-shooting Wilson family with admissible sides `ell_N = 2^{j_N} ell_0`, `N 2^{-j_N} -> 0`, there are a common extraction and limiting hierarchy for the gauge-invariant scalar dictionary satisfying tempered growth, reflection positivity, symmetry, translation invariance, covariance, derivative/contact extension, renormalized local fields, the scalar short-distance law, nontriviality, and a separable Hilbert space `H >= 0` with vacuum and Hamiltonian/translation semigroup. `I1`, `I2`, `E_HYP`, `E_SEED`, `H1`, `H2`, `FB`, `RB` are not used.

- `OPE` adds `I1` only; `STRESS` adds `I2` only.
- `GAP` adds `E_HYP`: `ker H = C Omega`; `spec H subset {0} union [m, infinity)` for every `0 < m <= Delta_perp`; `Delta := inf(spec H \ {0}) >= m`; `E4_coord` exponential clustering at rate `m` for coordinate directions. `I1`, `I2` are not used.
- Scalar E1/Wightman/clustering add `E_HYP` and `I2` (not `I1`). `E1_FRAME` adds the three frame inputs; `WIGHTMAN_ALL` further adds `SHARP_TIME` and contact reconstruction. Both `OPEN`.

### 2.3 UV-transfer criteria feeding `UV_FEAS` (exact algebra)

Let `A_L > 0`, `E >= 0`, `phi(g) = g^2 (1+log(1/g))^{20}`, `eta := C_1 phi(gamma) <= A_L/2` (the actual Smith `(DS1)` allowance).

- **Actual-DS1 eta-band:** every admitted history satisfies `(A_L - eta)t - 2E <= u_k - u_n <= (A_L + eta)t + 2E` (`t=n-k`), floor `u_n >= h - rho_eta` with `rho_eta := max(0, 2E - A_L + eta)`; with `D_eta := A_L + eta + 2E`, `delta_eta := min(A_L - eta, 2E)`, `G_eta := 1/(gamma^{-2}+delta_eta)`, all Smith growth comparisons hold on fixed terminal `h` if `D_eta/(h-rho_eta) <= R1(beta_B)`, and for every Smith-admissible history (`h >= h_1 := gamma^{-2}+2E`) if `D_eta G_eta <= R1(beta_B)`.
- **Strictness witness:** `A_L = E = 10^11`, `gamma = 10^{-6}`, `eta = A_L/4`, `beta = 1/7`, `h = 1.2e12`: the relaxed ratios are `D'/(h-rho) = D'G = 1/3 > 15/49`, while the eta-sharpened ratios are `D_eta/(h-rho_eta) = D_eta G_eta = 13/43 <= 15/49`.
- **Relaxed constant-allowance class `|epsilon_j| <= A_L/2`:** `D' = 3A_L/2 + 2E`, `rho = (2E - A_L/2)_+`, `delta = min(A_L/2, 2E)`, `G = gamma^2/(1+delta gamma^2)`, `h_1 - rho = gamma^{-2}+delta`. Pointwise fixed-`h` criterion `D'/(h-rho) <= R1(beta_B)`; uniform Smith-admissible criterion `D'G <= R1(beta_B)` is exactly its `h=h_1` worst case. Fixed-`h` strictness witness `h=30`, `u=(32,53/2,30)` at `A_L=1, E=2, beta=1/10, gamma=1/5`: comparisons hold and `D'/(h-rho)=11/53 <= 21/100`, while `D'G=11/51 > 21/100`.
- **Witnesses:** unrestricted T0 sharpness `u=(61/2,25)`; terminal-condition counterexample `u=(31,51/2,29)` (`D'/h=11/58`, `rho/h=7/58` pass, comparison `62/51 > 121/100` fails, `D'/(h-rho)=11/51 > 21/100`); second-comparison threshold `eps gamma^2 <= R1(beta_B)` with `eps=(2E-A_L/2)_+` (separator `25/121 > 21/121` but `<= 21/100`; history `(146/25,121/25)` holds); `T1\T2` witness `(18,18)`; `T2` algebra `1+R1 t <= (1+beta)^2 t` for `t>=1`.
- **Critical exponent:** `nu > 2` exact power-sum threshold, `C_nu = 2^{nu/2+1}/(A_L(nu-2))`, `C_8 = 16/3` at `A_L=1`; `nu=2` logarithmic boundary; sharp `n0 = ceil(8E/A_L)`; final-increment erratum `u_9 - u_10 = -3/2` (not `-1/2`).
- `STEP_INV`/`T2` membership (`n0=1`) remains `OPEN`; exact rational 1D quartic block-spin certificates (`b_0 != b_1`) are model-class only and do not address actual Wilson step invariance.

### 2.4 `GAP_SEED`: E_SEED -> gap with exact optimal constants

Assume `E_SEED` (`D_N(h; ell_0) <= 2/137` for all `N>=K` at one admissible side `ell_0`, plus dyadic sides `ell_N = 2^{j_N} ell_0`, `N 2^{-j_N} -> 0`; one-way `E_SEED => E_HYP`, not equivalent). Put `s_seed := 2/137`, `delta_0(N) := D_N(h; ell_0)`, `q_N := C delta_0(N)`, `Q := C sup_{M>=K} D_M(h; ell_0)`.

- **Greedy optimum at `s_seed`:** `u_0 = s_seed`; `b_k = u_k/s_seed`; `c_k = g(u_k)/s_seed^2` with `y(u)=u(6+u)/(6-2u)`, `g(u)=y(u)^2/(2-y(u)^2)`; `u_{k+1}=2u_k+g(u_k)` for `k=0,1,2`; `C_opt = 8c_0+4c_1+2c_2+c_3`, with exact bracket `681822091741/10^10 < C_opt < 681822091742/10^10` (display `68.1822091741044...`); `q_opt := C_opt s_seed = 2C_opt/137`; `C_opt < C_new := 426149/6250 < C_* := 1708/25`; `C_new - C_opt > 1/625`; `q_opt < q_new := 426149/428125 < q^* := 3416/3425 < 1`; `1 - q_opt > 463/100000`.
- **Gap rate:** with `x_opt := 1 - q_opt`, exact `x_opt + x_opt^2/2 > 29/6250` and `x_opt + x_opt^2/2 + x_opt^3/3 > 93/20000`; since `-log(1-x) = x + x^2/2 + x^3/3 + sum_{k>=4} x^k/k`, for every `N>=K`, `j>=0`:
  `delta_{j+1} <= C_opt delta_j^2`, `0 < delta_j <= C_opt^{-1} q_N^{2^j}`;
  `gap(H_{T^(j)}) >= ell_0^{-1} log(1/q_N) >= ell_0^{-1} log(1/Q) >= ell_0^{-1} log(1/q_opt) > 93/(20000 ell_0)`;
  `theta(2^{j-1} ell_0/a_N) <= (2/C_opt) q_N^{2^{j-1}}` for `j>=1` (prefactors `q_opt/C_opt = s_seed`, `2q_opt/C_opt = 4/137`).
  The derived rate `m_{ell_0} := ell_0^{-1} log(1/Q)` satisfies `Delta_perp >= m_{ell_0}` and Hypothesis 10.16 holds at rate `m_{ell_0}`.
- **Maximal self-consistent threshold:** `s_opt in (14658165750861829/10^18, 14658165750861830/10^18) = 0.014658165750861829...`, with ordering `s_seed = 2/137 < 25/1708 < s_opt,lo < s_opt,hi < 6250/426149`.
- **Fallback constant:** `C_new = 426149/6250 = 68.18384`, `q_new = 426149/428125`, `1 - q_new = 1976/428125 > 23/5000`, `x_new + x_new^2/2 > 23/5000`, gap `> 23/(5000 ell_0)`, trace `(2/C_new) q_N^{2^{j-1}}`.

### 2.5 Mass-gap equivalence (single-cubic-torus route; constants `PROVED`, actual Wilson `OPEN`)

`E <=> (B_*(x))` for every `x in [delta_10^max, x_W1]`, where `x_W1 = 2.711571818314235e-3`, `sigma_W1 := e^{x_W1}-1 = 2.715251454291e-3` (inherited quoted decimals; renamed to avoid collision with the seed threshold `2/137`), rational `x0 = 13/5000`. Exact: `delta_10^max = 25/1708*(3416/3425)^1024 = 9.8926626483e-4 > 1/8192`, repaired at `j=11` (`delta_11^max = 6.6861e-5 < 1/8192`); `delta_10^max < x0`; `Phi_*(13/5000) <= 4510755686051960411795948830/315434892055266535668205698961 < 2/137`. Linear bridge: `X_{(2S)^3}(S) <= 1/35072 => D(2S) <= 512 X <= 2/137`, with `512*(1/35072)=2/137` and `1/35072 < 1/8192 < x0`. Reflection positivity gives the extensive-defect interval `[0, 16(E_++E_-)S^4]` (at `S=2, E_+=E_-=1`: `[0,512]`, ratio `35072`); `E_pm` reaches only `F14`.

### 2.6 Block-averaging H2 route (`GAP_H2`; `PROVED-CONDITIONAL` on quoted external implication; actual Wilson `OPEN`)

Assume the quoted One-Cube implication: `(H1)` gives `BP(n_0,1/2)` and `(H2)_diag` with uniform `C_A < infinity`, `Gamma < infinity` gives `BP(n_k, varpi)` and `BP_loc`, with `varpi = min(1/2, 1/C_A)/Gamma > 0`.

- **Gap theorem:** provided the diagonal Def.-44 limit exists, is nontrivial, and uniform `Z_k`/AC regularity holds, every Def.-44 limit has continuum spectral gap
  `m_*^imp = varpi/(16 e^2 ell) = min(1/2, 1/C_A)/(16 e^2 Gamma ell) > 0`,
  superseding `m_* = 16 varpi/(625 e^2 ell)` with exact factor `625/256 = 2.44140625`.
- **Frontier:** `GAP_H2 = {H1, H2_diag, DEF44_DIAG, REG_Z_AC}`. `H1` is supplied by the quoted Cor. 166 only inside its stated tower range (`k>=12`, `0<=beta_k<=k+2`, `2n_0+4<=L_{0,k}<=exp(2^k/(17k))`, `varpi_0=1/2`); the quoted source states `(H1)` along the tuning is not proved. Hence the actual-Wilson open cut-set keeps all four leaves; only under the Cor. 166 tower-range hypothesis does `H1` drop, giving `{H2_diag, DEF44_DIAG, REG_Z_AC}`.
- **Independence / bridge:** this route uses none of `BAL`, `R47`, `E_HYP`, `E_SEED`, and gives no actual-Wilson existence limit; conversely the existence branch gives no `H1/H2/BP_loc`. `BRIDGE_H2` requires `OS_BASE + GAP_H2 + FB + RB`, label `OPEN`. Do not cite `m_*^imp` as an actual-Wilson mass gap.
- **H2 scope separators (model class only):** closed-flat law `D = 45 ln 2 > 30 > 2/137`; reflection-positive two-sector model `D = 15 ln 2` with `712 < D/(2/137) < 713`; inert-label multiplicity `D = 15 ln M - 14 + o(1)` with `15*(128/137) - 14 = 2/137`, `ln 3 > 1 > 128/137`, `5/2 < exp(128/137) < 3`, so every asymptotic `M >= 3` fails the seed threshold.

---

## 3. Errata and overclaim register

1. **Merged-graph omission.** The prior 48-node merged DAG omits the accepted constructible node `UV_FEAS`; the corrected 49-node/65-edge graph changes exactly 16 frontiers by union with `{UV_FEAS}` (`T48_5, TRAJ, CS, LF, OS_BASE, STRESS, OPE, GAP, GAP_SEED, E4_COORD, E1_SCALAR, WIGHTMAN_SCALAR, CLUSTER_SCALAR, E1_FRAME, WIGHTMAN_ALL, BRIDGE_H2`).
2. **Tautological frontier table.** The prior consumer contract's section D checks are literal `frozenset` membership assertions with no graph, edge list, ancestry or topological order; they cannot detect a missing node and "pass by construction". Its declared row values coincide with the derived rows once `BAL` is expanded and the H2 component refined, but the graph derivation replaces the literal assertions.
3. **`E_DISCHARGE` local frontier.** It is `(E_SEED,)` in the merged graph although Proposition 10.76 is used under `BAL, R47`; adding those two edges changes only the local `E_DISCHARGE` row to `{BAL, R47, E_SEED}` (`GAP_SEED` is unchanged).
4. **`H1` availability.** The claim that Cor. 166 supplies `(H1)` outside the open cut-set holds only inside its quoted tower range; the quoted source says `(H1)` along the tuning is not proved. Actual-Wilson cut-set keeps `H1`.
5. **Compressed frontiers and superseded constant.** `{BAL,R47}` is corrected to `BAL_FULL + {R47, UV_FEAS}`; `{H1,H2}` to `{H1, H2_diag, DEF44_DIAG, REG_Z_AC}`; `m_* = 16 varpi/(625 e^2 ell)` to `m_*^imp = varpi/(16 e^2 ell)`.
6. **Notation collision.** The seed threshold is `s_seed := 2/137`; the greedy threshold is `s_opt = 0.014658165750861829...`; the torus threshold is `sigma_W1 := e^{x_W1}-1 = 2.715251454291e-3`. Do not reuse one symbol `s_*` for both.
7. **`{R47}`-only cut-set.** Subtracting `BAL_FULL` first hides four open Balaban reading sub-premises (`B5_READING, B6_READING, SMITH_4.5, SMITH_5-11`). The true open-leaf cut-set of `OS_BASE` is `{B5_READING, B6_READING, SMITH_4.5, SMITH_5-11, R47}` (5 leaves; `BAL_PRINT` imported, `UV_FEAS` constructible), inherited by all seven `OS_BASE`-based conclusions.
8. **UV-transfer quantifiers.** Uniform `D'G <= R1` is the `h=h_1` worst case of pointwise `D'/(h-rho) <= R1`; the second-comparison band threshold is `eps gamma^2 <= R1(beta)` (not `R2`); under actual Smith `(DS1)` the eta-band (`D_eta, rho_eta, delta_eta, G_eta`) strictly sharpens the criteria, while `D', rho, G` remain exact in the relaxed `|epsilon| <= A_L/2` class. `STEP_INV`/`T2` membership remains `OPEN`; exact rational block-spin `b_0 != b_1` certificates are model-class only.

---

## 4. Reproducibility and labels

`python3 consumer_v3.py > consumer_v3.log` exits 0 with `TOTAL PASS=64 FAIL=0` (pure stdlib `fractions`; deterministic; no file reads, no network). Sections: (A) 19 trajectory/UV-transfer and eta-band checks; (B) 11 seed-to-gap constant checks; (C) 11 torus-route, H2 and separator checks; (D) 23 graph/ancestry/cut-set/errata checks.

**Final labels.** `PROVED`: exact rational constant checks, witnesses, greedy optimum, graph derivation, ancestry, cut-set and erratum arithmetic (64/0). `PROVED-CONDITIONAL`: consumer statements on their stated graph-derived frontiers. `ERRATUM`/`COUNTEREXAMPLE`: §3 (scope/statement level only). `PROOF SKETCH WITH GAPS`: `R47`. `OPEN`: actual 4D SU(2) Wilson existence, uniqueness, continuum limit, mass gap, E1/E4/Wightman all-field reconstruction, sharp-time fields, contacts, `E_HYP`, `E_SEED`, `I1`, `I2`, `H1`, `H2_diag`, `DEF44_DIAG`, `REG_Z_AC`, the four Balaban reading sub-premises, `FB`, `RB`, `STEP_INV`, and Clay. External credits: T. Balaban (Comm. Math. Phys. 85/86/99/102/109/116/119/122, OCR extracts); A. T. Smith, Zenodo 24094979, DOI 10.5281/zenodo.24094979 (CC-BY-4.0, unrefereed); One Cube, Hexagon `2610.00341v7` (quoted constants, not re-proved). No unlicensed material copied.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
