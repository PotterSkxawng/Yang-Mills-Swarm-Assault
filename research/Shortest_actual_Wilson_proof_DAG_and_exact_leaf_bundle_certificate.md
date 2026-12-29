# Shortest actual-Wilson proof DAG: canonical contraction, exact leaf bundles, constant audit, and failing-leaf verdict

## Integrator card

- **Exact claims / labels.**
  1. **Canonical shortest proof DAG (`PROVED`, finite graph certificate).** A 41-node acyclic AND-OR hypergraph: 29 `OPEN` leaves, 1 imported printed input (`BAL_PRINT`), 1 constructible parameter node (`UV_FEAS_ETA`), and 10 derived contract nodes with 16 hyperrules and 43 support edges. Kahn order visits 41/41 nodes; every node is an ancestor of at least one target (no dead nodes); all 29 leaves are open hypotheses (none is a closed or model-class result).
  2. **Exact minimal open-leaf bundles and minimal blocking cut sets (`PROVED`, monotone evaluator: sufficiency + deletion-minimality for every bundle; blocking + irredundancy for every cut):**
     - `OS_BASE`: unique bundle size **5** `{B5_READING, B6_READING, SMITH_4.5, SMITH_5-11, R47}`; 5 singleton cuts.
     - `GAP_H2` (OS-independent quoted block-averaging gap): unique bundle size **4** `{H1, H2_DIAG, DEF44_DIAG, REG_Z_AC}`; 4 singleton cuts. This is the shortest single-target gap contract.
     - `GAP_SEED` (OS base + mass gap in the constructive core): **6 bundles**, sizes `[6,6,6,6,8,10]`, minimum **6** = `OS_BASE` five leaves plus one of `{E_SEED, CB0, CB1, UPT}`; 20 minimal cuts (5 singleton OS cuts + 15 E-supply cuts of size 6).
     - `BRIDGE_H2` (OS base + Wall-II gap): unique bundle size **11** = `OS_BASE` five leaves ∪ `{H1, H2_DIAG, DEF44_DIAG, REG_Z_AC, FB, RB}`; 11 singleton cuts.
     - `WIGHTMAN_SCALAR` (existence + scalar Wightman axioms + gap): **7 bundles**, sizes `[7,7,7,7,7,9,11]`, minimum **7** = `OS_BASE` five + one E-supply leaf + `I2`; 21 minimal cuts (6 singleton common cuts `OS_BASE ∪ {I2}` + 15 E-supply cuts).
     - `WIGHTMAN_ALL` (existence + all-field Wightman axioms + gap): **7 bundles**, sizes `[11,11,11,11,11,13,15]`, minimum **11** = `OS_BASE` five + one E-supply leaf + `I2` + `{SD_FRAME, WARD_FRAME, AN_FRAME, SHARP_TIME}`; 25 minimal cuts (10 singleton common cuts + 15 E-supply cuts).
  3. **Decisive actual-Wilson verdict (`OPEN` actual theorem; `PROVED` contract).** No accepted earlier working reports result closes any actual-Wilson target. The shortest complete conditional chain to a full all-field actual 4D SU(2) Wilson theorem (existence + Wightman axioms + mass gap) needs **11 open leaves**; the scalar version needs **7**; the OS-independent quoted gap route needs **4**. The precise failing-leaf frontier is named below; there is no single remaining lemma independent of the others, and every named leaf is open for actual 4D SU(2) Wilson.
  4. **Exact constant audit (`PROVED`, 60 PASS / 0 FAIL, pure stdlib, exact Fractions and outward-rounded 10^-60 fixed-point intervals).**
     - Exact-envelope dyadic gap: `C_exp(2/137) ∈ (680041/10000, 6800419/100000)` (central `68.00418068843942...`), `q_exp=(2/137)C_exp < 1`, `1-q_exp > 0.007238`, hence `-log(q_exp) > (1-q_exp)+(1-q_exp)^2/2 = 0.0072644341705... > 363/50000 = 0.00726`; exact improvement `(363/50000)/(93/20000)=242/155`; strictly stronger than the printed Smith rate `log(3425/3416)=0.002631195787865...`.
     - Wall-II: `varpi=min(1/2,1/C_A)/Gamma ≤ 1/2`, equality iff `C_A≤2, Gamma=1`; `m_*^imp = varpi/(16 e^2 ell) ≤ 1/(32 e^2 ell) < 1/(236 ell)`; `m_* = 16 varpi/(625 e^2 ell)`; `m_*^imp/m_* = 625/256` and `(625/256)(16/625)=1/16`.
     - Wall-I: `C_*=1708/25`, `q_*=3416/3425`, `1-q_*=9/3425`; `delta_10^max = (25/1708)(3416/3425)^1024 > 1/8192 > delta_11^max = (25/1708)(3416/3425)^2048`; MAC(2) `512/35072=2/137`, `1/35072<1/8192`; `Phi_*(1/8192)=2.794252352322495e-5 < 2/137`.
     - E split/handoff: separating family `D=-1` satisfies one-sided `E^+` but fails two-sided `E^{±}`; threshold `15·(2/2055)=2/137`; Smith split `3/274+1/274=2/137`; `17·(1/4658)=1/274`; `(2/137)/17=2/2329`; `2/137 - 17/4097 = 345/33017 = 5865/561289 > 0`.
     - Separators/terminal: `e∈(2.7,2.72)`; `45 ln2` and `15 ln2` exceed `2/137`; `15·(128/137)-14=2/137`; `1/4097=2/8194`; `1/16781312=2/8192 - 1/4097`.
  5. **Inherited-claim audit.** Five accepted or cross-report corrections/currency updates are resolved and locked: the open `OS_BASE` cut has five leaves (four printed-reading leaves were suppressed in an earlier `{R47}`-only cut); the 48-node merged graph omitted the constructible `UV_FEAS` node, corrected to 49 nodes; the C10 interface rule `{E1_SCALAR,I1} -> WIGHTMAN_SCALAR` over-couples `I1` and makes every scalar-Wightman bundle one leaf longer than the source-faithful frontier (shortest graph excludes `I1`; `I1` feeds OPE only); adding the direct one-sided `E_SEED` route to the five C10 E-route families raises the canonical E-supply minimum blocking cut from 5 to 6; older dyadic constants `C_opt=68.1822...`/gap `>93/20000` are superseded for consumer use by the exact-envelope `C_exp=68.00418...`/gap `>363/50000` while the fallback constants remain valid.
- **Scope.** Finite graph/ancestry/bundle/cut certificate, exact rational and interval arithmetic, and source-locked conditional consumer statements only. Every actual 4D SU(2) Wilson input - `B5_READING`, `B6_READING`, `SMITH_4.5`, `SMITH_5-11`, `R47`, `E_SEED`, `E_HYP`, `I1`, `I2`, `H1`, `H2_DIAG`, `DEF44_DIAG`, `REG_Z_AC`, `FB`, `RB`, frame inputs, `SHARP_TIME`, and all C10 E-route leaves - remains `OPEN`. No actual-Wilson existence, continuum, Wightman, mass-gap, or Clay theorem is proved or refuted; no toy, finite, model-class, or adjacent-dimension result is promoted.
- **Key constants.** `C_exp=68.00418068843942...`; `q_exp=0.992761761875028...`; `-log q_exp=0.007264561269... > 363/50000`; `C_opt_rat=68.1822091741...`; `C_*=1708/25=68.32`; `q_*=3416/3425`; `C_new=426149/6250`; `m_*^imp=varpi/(16e^2 ell)`; `m_*=16varpi/(625e^2 ell)`; `625/256`; `varpi=min(1/2,1/C_A)/Gamma`; `2/137`; `3/274+1/274`; `2/2329`; `1/4658`; `1/8192`; `delta_10^max`, `delta_11^max`; `Phi_*(1/8192)`; `1/35072`; `45 ln2`.
- **Files.** `CLAIM.md`, `REPORT.md`, `checks.py`, `checks.log`, `submission.log`.
- **One-line public summary.** A 41-node acyclic contraction of the accepted earlier working reports consumer results gives the shortest rigorous conditional route to a 4D SU(2) Wilson theorem: 11 open leaves for existence plus all-field Wightman axioms and mass gap, 7 for the scalar route, and 4 for the OS-independent quoted gap route, with exact constants, certified minimal bundles and blocking cuts, and an audited erratum list.
- **Opening exploited.** Accepted report consumer DAGs (Wall-I/II bundles, three-gate E/H2/existence separation, 37-node UV-OS graph, C14 refinement, series/Borel cut, E/H2/M0 contracts) merged with the accepted report consumer contract v3 (49-node graph-derived frontier), the exact-envelope dyadic defect-doubling envelope, the E-handoff atlas and E+/E− split, the C10 interface proof sets, the C05 coherence consumer DAG v3, the C12 consumer contract, and the tuned-box absolute gap floor.
- **Ledger item moved.** Shortest actual-Wilson proof DAG (C22-L1): from bare `OPEN` to `PROVED` canonical contracted DAG + exact minimal leaf-bundle/cut certificate + full constant/erratum audit; the actual-Wilson theorem itself remains `OPEN` with the precise 11-leaf (full), 7-leaf (scalar), and 4-leaf (OS-independent gap) frontiers named.

---

## 1. Canonical shortest DAG

### 1.1 Node classes

- **Open leaves (29).** `B5_READING`, `B6_READING`, `SMITH_4.5`, `SMITH_5-11`, `R47`; `E_SEED`, `E_HYP`, `I2`; `H1`, `H2_DIAG`, `DEF44_DIAG`, `REG_Z_AC`; `FB`, `RB`; `SD_FRAME`, `WARD_FRAME`, `AN_FRAME`, `SHARP_TIME`; `CB0`, `CB1`, `UPT`, `CF_SN`, `REF_KP`, `L7_TAIL_TRUNC`, `O4a`, `O4bplus`, `O4c`, `UNIF_C2`, `V4_P`.
- **Imported printed input.** `BAL_PRINT` (printed Balaban package, requiring formal citation patches only; not counted as an open analytic leaf).
- **Constructible parameter node.** `UV_FEAS_ETA` (choose `beta_B=1/7`, then `gamma` satisfying Smith's DS1 conditions; not an open leaf).
- **Derived nodes (10).** `BAL_FULL`, `OS_BASE`, `E_PLUS`, `GAP_SEED`, `GAP_H2`, `BRIDGE_H2`, `E1_SCALAR`, `WIGHTMAN_SCALAR`, `E1_FRAME`, `WIGHTMAN_ALL`.

### 1.2 Hyperrules and exact constants

| Rule | Premises → conclusion | Source/scope | Exact content |
|---|---|---|---|
| R_BAL_FULL | `BAL_PRINT` ∧ four reading leaves → `BAL_FULL` | graph-corrected v3 frontier | `BAL_FULL = BAL_PRINT + {B5_READING,B6_READING,SMITH_4.5,SMITH_5-11}` |
| R_OS | `BAL_FULL` ∧ `R47` ∧ `UV_FEAS_ETA` → `OS_BASE` | v3 frontier / actual-DS1 parameter | OS axioms and UV-OS core; no `I1/I2/E` |
| R_E_DIRECT | `E_SEED` → `E_PLUS` | Smith one-sided seed | `D_N(h;ell_0)≤2/137` eventually |
| R_E_CB0 | `CB0` → `E_PLUS` | C10 interface R9 | terminal tuned/coarse class member |
| R_E_CB1 | `CB1` → `E_PLUS` | C10 interface R11 | rank-aware terminal budget |
| R_E_UPT | `UPT` → `E_PLUS` | C10 interface R5 | direct wrapping |
| R_E_POLY | `CF_SN` ∧ `REF_KP` ∧ `L7_TAIL_TRUNC` → `E_PLUS` | C10 interface R1/R2 | weighted spin-network/polymer route |
| R_E_O4 | `O4a` ∧ `O4bplus` ∧ `O4c` ∧ `UNIF_C2` ∧ `V4_P` → `E_PLUS` | C10 interface R12/R13 | O4/pinning gate |
| R_EHYP | `E_PLUS` → `E_HYP` | one-way implication | `E_SEED ⇒ E_HYP`, not conversely |
| R_GAP_SEED | `OS_BASE` ∧ `E_PLUS` → `GAP_SEED` | exact-envelope dyadic doubling | `delta_{j+1} ≤ C_exp delta_j²`, `q_exp=(2/137)C_exp<1`, `gap(H_{T^(j)}) ≥ ell_0⁻¹ log(1/q_exp) > 363/(50000 ell_0)`; `theta(2^{j-1}ell_0/a_N) ≤ 2 C_exp⁻¹ q_exp^{2^{j-1}}` |
| R_GAP_H2 | `H1` ∧ `H2_DIAG` ∧ `DEF44_DIAG` ∧ `REG_Z_AC` → `GAP_H2` | quoted One-Cube implication | `varpi=min(1/2,1/C_A)/Gamma`, `m_*^imp=varpi/(16e²ell)≤1/(32e²ell)`, old `m_*=16varpi/(625e²ell)`, ratio `625/256` |
| R_BRIDGE_H2 | `OS_BASE` ∧ `GAP_H2` ∧ `FB` ∧ `RB` → `BRIDGE_H2` | v3 bridge frontier | existence plus Wall-II gap bridge |
| R_E1_SCALAR | `OS_BASE` ∧ `E_HYP` ∧ `I2` → `E1_SCALAR` | scalar reconstruction | no `I1`; `I1` feeds OPE only |
| R_WSCALAR | `E1_SCALAR` → `WIGHTMAN_SCALAR` | source-faithful scalar Wightman | shortest scalar chain excludes over-coupled `I1` |
| R_E1_FRAME | `OS_BASE` ∧ `E_HYP` ∧ `I2` ∧ `SD_FRAME` ∧ `WARD_FRAME` ∧ `AN_FRAME` → `E1_FRAME` | frame E1 | three frame inputs added |
| R_WALL | `E1_FRAME` ∧ `SHARP_TIME` → `WIGHTMAN_ALL` | all-field Wightman | sharp-time fields added |

Graph certificate: 41 nodes, 16 rules, 43 support edges, Kahn order 41/41; every node reaches at least one target in reverse; all premises in all minimal bundles are open leaves.

### 1.3 E-supply and exact bundle computation

`E_PLUS` has exactly six inclusion-minimal proof sets: `{E_SEED}`, `{CB0}`, `{CB1}`, `{UPT}`, `{CF_SN,REF_KP,L7_TAIL_TRUNC}`, `{O4a,O4bplus,O4c,UNIF_C2,V4_P}` (sizes `[1,1,1,1,3,5]`). Its minimal blocking cuts are the 15 sets `{E_SEED,CB0,CB1,UPT,x,y}` with `x∈{CF_SN,REF_KP,L7_TAIL_TRUNC}`, `y∈{O4a,O4bplus,O4c,UNIF_C2,V4_P}` (size 6). Restricted to the five non-direct C10 routes, the minimum cut is size 5, reproducing the earlier interface count.

For every target, bundles are computed recursively by union over AND-premises and OR-rules, then reduced to inclusion-minimal sets; each bundle is rechecked by forward closure (sufficient) and by deleting each leaf (fails). Minimal blocking cuts are computed as minimal hitting sets and rechecked by opening exactly the cut with all other leaves closed (target not derivable) and closing any one cut element (target derivable).

| Target | Bundles | Bundle sizes | Minimal cuts | Min cut | Shortest bundle |
|---|---:|---|---:|---:|---|
| `OS_BASE` | 1 | `[5]` | 5 | 1 | `{B5_READING,B6_READING,SMITH_4.5,SMITH_5-11,R47}` |
| `GAP_H2` | 1 | `[4]` | 4 | 1 | `{H1,H2_DIAG,DEF44_DIAG,REG_Z_AC}` |
| `GAP_SEED` | 6 | `[6,6,6,6,8,10]` | 20 | 1 | `OS_BASE` five + `{E_SEED}` (or `CB0`/`CB1`/`UPT`) |
| `BRIDGE_H2` | 1 | `[11]` | 11 | 1 | `OS_BASE` five + `{H1,H2_DIAG,DEF44_DIAG,REG_Z_AC,FB,RB}` |
| `WIGHTMAN_SCALAR` | 7 | `[7,7,7,7,7,9,11]` | 21 | 1 | `OS_BASE` five + `{E_SEED}` (or singleton E route) + `I2` |
| `WIGHTMAN_ALL` | 7 | `[11,11,11,11,11,13,15]` | 25 | 1 | `OS_BASE` five + singleton E route + `I2` + `{SD_FRAME,WARD_FRAME,AN_FRAME,SHARP_TIME}` |

Cut structure: `GAP_SEED` has 5 singleton cuts (one for each `OS_BASE` leaf) plus 15 E-supply cuts of size 6; `WIGHTMAN_SCALAR` has 6 singleton cuts (`OS_BASE` five + `I2`) plus 15 E-supply cuts; `WIGHTMAN_ALL` has 10 singleton cuts (`OS_BASE` five + `I2` + three frame inputs + `SHARP_TIME`) plus 15 E-supply cuts. The singleton cuts mean that opening any one shared mandatory leaf blocks every proof tree of that target; they do not reduce the size of a sufficient bundle.

### 1.4 Shortest-chain verdict

- **Shortest OS-independent gap route:** 4 leaves `{H1,H2_DIAG,DEF44_DIAG,REG_Z_AC}` (`GAP_H2`). Its gap constant is `m_*^imp=varpi/(16e²ell) ≤ 1/(32e²ell)`. It does not imply `E`, existence, or `OS_BASE`.
- **Shortest existence-plus-gap route in the constructive core:** 6 leaves = the five `OS_BASE` reading leaves plus one singleton E-supply leaf (`E_SEED`, `CB0`, `CB1`, or `UPT`); gap floor `>363/(50000 ell_0)` using the exact-envelope dyadic theorem.
- **Shortest existence + scalar Wightman + gap route:** 7 leaves = the above 6 plus `I2`.
- **Shortest existence + all-field Wightman + gap route:** 11 leaves = the 6 plus `I2`, `SD_FRAME`, `WARD_FRAME`, `AN_FRAME`, `SHARP_TIME`.
- **Remaining failing leaves.** In the shortest 11-leaf frontier the mandatory open leaves are `B5_READING`, `B6_READING`, `SMITH_4.5`, `SMITH_5-11`, `R47`, one of `{E_SEED,CB0,CB1,UPT}` (or a larger E package), `I2`, `SD_FRAME`, `WARD_FRAME`, `AN_FRAME`, `SHARP_TIME`. No accepted result closes any of them. In the shortest OS-independent gap frontier the four open leaves are `H1`, `H2_DIAG`, `DEF44_DIAG`, `REG_Z_AC`.

---

## 2. Exact constant and erratum audit

`checks.py` runs with pure Python standard library and emits `TOTAL PASS=60 FAIL=0`. All analytic comparisons use exact Fractions or outward-rounded fixed-point interval arithmetic at scale `10^60`; no floating-point value enters a pass/fail decision.

### 2.1 New exact-envelope gap constant

At `s=2/137`, with `Phi(u)=-log(1-(e^u-1)^2/2)` and the four-step greedy recursion `b_0=1`, `c_k=Phi(b_k s)/s^2`, `b_{k+1}=2b_k+c_k s`, `C_exp=8c_0+4c_1+2c_2+c_3`:
- `680041/10000 = 68.0041 < C_exp < 6800419/100000 = 68.00419` (central `68.00418068843942...`), strictly below the rational-majorant optimum `C_opt_rat=68.1822091741...` and printed `C_*=68.32`;
- `q_exp=(2/137)C_exp=0.992761761875028... < 1`, `1-q_exp > 0.007237`;
- `-log(q_exp) > (1-q_exp)+(1-q_exp)^2/2 = 0.00726443417055... > 363/50000 = 0.00726`;
- `363/50000` improves the previous clean constant `93/20000` by exact factor `242/155 = 1.56129...` and exceeds printed Smith `log(3425/3416)=0.002631195787865...`.

### 2.2 Printed and inherited constants independently checked

- `C_*=1708/25`, `q_*=C_*(2/137)=3416/3425`, `1-q_*=9/3425`; `log(3425/3416)∈(0.002631,0.002632)`.
- `delta_10^max=(25/1708)(3416/3425)^1024 > 1/8192` and `delta_11^max=(25/1708)(3416/3425)^2048 < 1/8192` (dyadic coverage erratum confirmed; repair at level 11).
- `512/35072=2/137`, `1/35072<1/8192`; `Phi_*(1/8192)=2.794252352322495e-5<2/137`; `2/2055` threshold `15·(2/2055)=2/137`.
- Smith split `3/274+1/274=2/137`; two-box `17·(1/4658)=1/274`, `(2/137)/17=2/2329`; `2/137−17/4097=345/33017=5865/561289>0`.
- H2: `varpi=min(1/2,1/C_A)/Gamma≤1/2`, equality iff `C_A≤2,Gamma=1`; `625/256·16/625=1/16`; `1/(32e^2)<1/236`; `8/(625e^2)<1/100`; `e∈(2.7,2.72)`.
- Separators/terminal: `45 ln2` and `15 ln2` exceed `2/137`; `15·(128/137)-14=2/137`; `1/4097=2/8194`; `1/16781312=2/8192−1/4097`.

### 2.3 Errata and currency resolutions

1. **Open `OS_BASE` cut suppressed four leaves.** An earlier consumer contract advertised `{R47}` as the open cut-set by subtracting `BAL_FULL` first; `B5_READING`, `B6_READING`, `SMITH_4.5`, `SMITH_5-11` are open reading sub-premises. Adopted cut: five leaves. Canonical graph keeps all four as explicit leaves.
2. **Omitted constructible `UV_FEAS` node.** The earlier merged 48-node graph omitted `UV_FEAS`; corrected graph adds it downstream of the UV-OS core and refines to `UV_FEAS_ETA` under actual-DS1. It is constructible and never lies in an open bundle.
3. **Over-coupled `I1` in scalar Wightman rule.** The C10 interface rule `{E1_SCALAR,I1} → WIGHTMAN_SCALAR` adds `I1` to every scalar-Wightman bundle; the source-faithful consumer contract and the C14 bridge audit place `I1` only on OPE and derive scalar Wightman/E1 from `E` plus `I2`. With `I1`, the seven scalar bundles become sizes `[8,8,8,8,8,10,12]`; excluding `I1` gives `[7,7,7,7,7,9,11]`, one leaf shorter. Adopted: no `I1` edge.
4. **E-supply cut count extension.** The five-route C10 E interface has minimum cut size 5 (15 cuts). Adding the direct one-sided `E_SEED` proof route yields six E proof sets and minimum canonical E cut size 6 (still 15 cuts). Both counts are certified on their stated classes.
5. **One-sided vs two-sided E.** Smith's actual target is one-sided `E^+`; the campaign stronger `E^{±}` is separated by the abstract family `log Z_r≡−1/15` (`D≡−1≤2/137`, `|D|=1>2/137`). Inside actual Wilson, positivity `D_N>0` collapses the distinction in the chain; the canonical DAG uses `E^+`.
6. **Dyadic consumer constant currency.** The exact-envelope result `C_exp=68.00418...`, gap `>363/50000` supersedes the rational-majorant `C_opt=68.1822...`, gap `>93/20000` as the sharpest certified clean rate; the fallback `C_new=426149/6250`, gap `>23/5000`, and `C_*=1708/25` remain valid.

---

## 3. Reproducibility and final labels

Run `python3 checks.py` from this report directory (pure Python 3 stdlib, deterministic, no file reads, exact Fractions and 10^-60 outward-rounded integer intervals); it rewrites `checks.log` with `TOTAL PASS=60 FAIL=0` and exits 0.

- **`PROVED`:** canonical 41-node DAG acyclicity/minimality/scope certificate; exact minimal bundles and minimal blocking cuts for all six targets; E-supply six-route proof sets and cuts; all exact rational/interval constant inequalities and errata witnesses.
- **`PROVED-CONDITIONAL`:** every target statement on its named open-leaf frontier (DAG logic and constants exact; all actual-Wilson leaves open).
- **`OPEN`:** actual 4D SU(2) Wilson existence/continuum, OS/Wightman all-field reconstruction, `E_HYP`/`E_SEED`, `I1`, `I2`, `H1`, `H2_DIAG`, `DEF44_DIAG`, `REG_Z_AC`, `FB`, `RB`, frame inputs, `SHARP_TIME`, all E-route leaves, mass gap, and Clay. No unconditional actual-Wilson theorem is asserted.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
