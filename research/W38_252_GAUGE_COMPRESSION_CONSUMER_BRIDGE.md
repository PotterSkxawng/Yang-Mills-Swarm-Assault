# Gauge-compression consumer bridge: exact Pareto transfer, artifact criterion, and acyclic existence/UV/OPE/Lean dependency audit

**Role:** this report (Campaign C15, Bridge/Consumer 2). **Scope:** consumer-ready theorem statements and constants for the C15 gauge-compression theory, mapped to the existence/UV/OPE/Ward and Lean consumer chains and to the public dependency DAG, with no circularity and no toy-to-Wilson promotion.
**Reproduce:** pure Python 3 stdlib in the slot workdir: `python3 consumer_audit.py` → `consumer_audit.log` (**159 PASS / 0 FAIL**), `c15_consumer_dag.json`; `python3 exact_1d.py` → `exact_1d.log`. Exact rational certificates are `Fraction`/integer arithmetic; no floating point is used as a certificate.
**Labels:** `PROVED` (finite-dimensional algebra, exact rational/model-class theorem under displayed hypotheses), `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`. Every finite-group/1D/2D/3D testbed is model-class only; actual 4D SU(2) Wilson `(H2)`, `(BL)`, `(X_avg)`, `(H1)`, toron fluctuations, mass gap, and Clay remain `OPEN`.

---

## 0. Verdict at a glance

1. **Actual 4D SU(2) Wilson remains `OPEN`; no breakthrough claim.** The compression theory is an exact reduction; it supplies no analytic estimate for actual Wilson and removes no open root from the existence/UV/OPE chain.
2. **Consumer-ready compression theorem (`PROVED`, finite algebra).** For every compact-group gauge-invariant probability measure `μ'` and equivariant block map `c` with surjective vertex map `ρ`, gauge averaging `Π` commutes with all H2/BL/X_avg operators, `L²(μ')=A'⊕A'^⊥`, `A'=Ran Π`, and on `A'^⊥` one has `Q=0`, `P=I`, `T_c=0`. With `λ_min^⊥:=inf σ(L'|_{A'^⊥})∈(0,1]` and `F:=1/λ_min^⊥≥1`,
   \[
   S_{\rm full}(C_A,C_B)\iff S_{\rm gi}(C_A,C_B)\ \wedge\ C_A\ge F,\qquad
   C_A^{\min,\rm full}=\max(C_A^{\min,gi},F),\qquad
   C_B^{\min,\rm full}(C_A)=C_B^{\min,gi}(C_A)\ (C_A\ge F).
   \]
   Above the floor the `C_B` frontier is unchanged; below it no finite `C_B` helps. Schur/fibre data split as `X=X_{gi}⊕X_⊥`, so `α_D=\max(α_D^{gi},α_D^⊥)`, `κ=\max(κ^{gi},κ^⊥)`, while `ε_∥` and `ℓ` are unchanged. Only the `A'` block is physical.
3. **Artifact-vs-physical classification (`PROVED`).** For the H2 defect `D_{C_A,C_B}(f)=⟨f,L'f⟩−C_A^{-1}‖(I−Q)f‖²−C_B^{-1}⟨U^*f,L_cU^*f⟩`, with `f=f_∥+f_⊥`, `f_∥=Πf`,
   \[
   D(f)=D(f_∥)+\langle f_\perp,(L'-C_A^{-1}I)f_\perp\rangle,\qquad
   \inf_{\|f\|=1} D(f)=\min\!\big(\mu_{gi}(C_A,C_B),\,\lambda_{\min}^\perp-C_A^{-1}\big).
   \]
   A failure of the full-space inequality with `S_{gi}` holding is a **pure-gauge artifact** on `A'^⊥` (invisible to every gauge-invariant observable; only the `C_A` floor changes). A failure with `D(f_∥)<0` is a **physical obstruction** in `A'`. At `(1,1)`: `S_full(1,1)` fails iff `S_gi(1,1)` fails or `λ_min^⊥<1`.
4. **Sectors/torons (`PROVED` finite/exact; near-flat fluctuations `OPEN`).** The straight-path block map preserves fundamental-cycle holonomies/conjugacy classes and cocycle twists; sector frontiers combine by `max_w`. On the exact flat/toron law, `Q=I` on `A'`; for `d≥2` every proper cube exterior determines all flat holonomies, so `P_xf=f`, `E'=E^c=0` on mean-zero `A'` and flat torons are benign for H2. In `d=1`, `P_x=0`, `E'=(M/n')Var`, `E^c=(L/n)Var=(M/n')Var`, and the exact frontier is `C_A` arbitrary, `C_B^{min}=1`.
5. **Exact testbeds/constants.** Exact 1D `Z2` chain (`M=4→L=2`, `n'=2→1`): exact rational matrices verify compression with zero error, gi frontier `C_A` free, `C_B^{min}=1`, full floor `F=1` (`full: C_A≥1,C_B≥1`) for all tested toron weights. Exact rational brackets on 2D `Z2` `2×2→1×1` (`n'=n=1`, sub-legal toy): untwisted `gi C_A^{min}=(0.5,0.757187,0.973284)` vs floors `F=(1,2.017672,13.006727)` at `m=0,1/2,4/5`; twisted `m=1/2,4/5` has `S_gi(1,1)`-minimum strictly positive (`+0.538728,+0.360162`) while `λ_min^⊥=(0.711706,0.574960)<1`, so full-space `S(1,1)` fails purely by the artifact floor (`−0.28829,−0.42504`). Exact Gaussian corner `C_c(K_*)=2/(2d+m²)(I−J/d)`, co-closed compression `2/(2d+m²)I_{d−1}`; exact kernel dimensions gauge `45L⁴` vs physical `135L⁴`.
6. **Consumer bridge/DAG audit (`PROVED` graph + exact checks).** The prior report existence/L10/UV-OS/OPE/Ward consumer DAG (72 nodes, 89 edges) is imported and augmented with 12 C15 theorem nodes, open actual-Wilson targets, and 3 interface/Lean nodes (**93 nodes, 137 edges**). Verified: acyclic; root semantics reproduce the stored a prior report roots; **root sets are exactly preserved for every imported node**; C15 is not an open root of any existence/UV/OPE/Lean target; no imported→C15 edge exists; C15 theorem nodes are unreachable from `MASS_GAP_CLAY`; no toy/Gaussian node has an edge into an existence/UV/OPE target; every actual-Wilson target is `OPEN` or conditional on open roots, never `PROVED`.
7. **No overclaim.** No finite/toy/Gaussian statement in C15 is promoted to actual 4D SU(2) Wilson. The physical 4D targets remain open: gi H2 frontier, uniform physical fibre gap `λ_perp`, Schur leakage `PL'U`, compact-`A'` low-K covariance, toron near-flat dynamics, `(BL)/(X_avg)` on `A'`, and mass gap.

---

## 1. Consumer-ready theorem statements

### Theorem C15-C (Compression and exact full/gi Pareto transfer) - `PROVED`

Let `G` be compact, `Λ` a finite lattice graph/torus with links `E`, vertices `V`, and `μ'` any gauge-invariant probability measure on `G^E` (positive full support at finite `β_W`). Let `c` be a gauge-equivariant block map, `c(g·U)=ρ(g)·c(U)` with `ρ` surjective, `μ^c=c_*μ'`, `U F=F∘c`, `Q=UU^*`, `P=I-Q`, `P_x` the cube conditional expectation, `L'=n'^{-d}Σ_x(I-P_x)`, `T_c=U L_c U^*`, `A'=L²(μ')^{G^V}=Ran Π`. Then:
1. `P_x,L',Q,T_c,P_T,M_x,D_x,S,A` commute with `Π` (respective fine/coarse), so `L²(μ')=A'⊕A'^⊥` and `L²(μ^c)=A^c⊕A^{c⊥}` are reducing.
2. On `A'^⊥`: `U^*=0`, `Q=0`, `P=I`, `T_c=0`. On `A'`, the gi Schur data are the compressions `λ_perp=inf σ(P L' P|_{P A'_0})`, `S(α)=U^*L'U-U^*L'P(P L'P-α I)^{-1}P L'U` (`α=1/C_A`).
3. With `λ_min^⊥:=inf σ(L'|_{A'^⊥})∈(0,1]` and `F=1/λ_min^⊥≥1`, for all `C_A,C_B>0`:
   `S_full(C_A,C_B) ⇔ S_gi(C_A,C_B) ∧ C_A ≥ F`;
   `C_A^{min,full}=max(C_A^{min,gi},F)`; `C_B^{min,full}(C_A)=C_B^{min,gi}(C_A)` for `C_A≥F` and infeasible below `F`.
4. Schur/fibre blocks split: `α_D^{full}=max(α_D^{gi},α_D^⊥)`, `κ^{full}=max(κ^{gi},κ^⊥)`, `ε_∥`, `ℓ` unchanged. For BL/X_avg, commutation gives only one-sided `‖S_gi‖≤‖S_full‖=max(‖S_gi‖,‖S_⊥‖)` and `ε_X^{gi}≤ε_X^{full}=max(ε_X^{gi},ε_X^⊥)`; equality `‖S_⊥‖≤‖S_gi‖` is `OPEN`.

*Proof.* Site gauge transformations preserve the base-point membership of every link in a cube and Haar measure, so `P_x` commutes with `Π`; `c` equivariance with surjective `ρ` makes `Q,T_c` commute; coarse `P_T,M_x,D_x,S,A` likewise. Since `U(L²(μ^c))⊂A'`, `Q=0` and `T_c=UL_cU^*=0` on `A'^⊥`, and `P=I`. Both sides of the H2 inequality are `Π`-invariant, so it splits orthogonally into its `A'` compression and `C_A^{-1}I≼L'|_{A'^⊥}`. `λ_min^⊥≤1` follows from the single-link mean-zero test function (it lies in `A'^⊥`, touches exactly `n'^d` cubes). ∎

### Theorem C15-A (Artifact witness splitting) - `PROVED`

For every real `f∈L²_0(μ')` and `C_A,C_B>0`, with `D` as in §0.3:
`D(f)=D(Πf)+⟨f_⊥,(L'−C_A^{-1}I)f_⊥⟩=D(Πf)+‖f_⊥‖²(R_L(f_⊥)−C_A^{-1})`, and `inf_{‖f‖=1}D(f)=min(μ_gi(C_A,C_B), λ_min^⊥−C_A^{-1})`.
A claimed full-space counterexample with `S_gi(C_A,C_B)` true and `C_A<F` is rejected as pure gauge: its negative direction lies in `A'^⊥` and no observable in `A'` sees it. A negative `D(Πf)` is a physical gi counterexample. For `S(1,1)`: `S_full(1,1)` fails iff `S_gi(1,1)` fails or `λ_min^⊥<1`.

### Theorem C15-S (Sectors, twists, flat torons) - `PROVED`

1. `c` preserves each fundamental-cycle product (winding holonomy/conjugacy class) and every cocycle twist `w∈H²(T^d,Z(G))`. Gauge-invariant measures decompose over sectors; `Q,L',T_c` preserve the sector decomposition and the mixture frontier is the sector supremum `sup_w C_*^{min}(μ_w)`.
2. Flat-connection/toron law: `c` preserves all flat holonomies, so `Q=I` on `A'`. For `d≥2`, for every proper cube (`n'<M`) the exterior links contain loops in all fundamental directions; on a flat connection they determine all holonomies, hence `P_xf=f` for all `f∈A'` and all `x`, so `E'_{n'}(f)=E^c_n(U^*f)=0` on mean-zero `A'`; flat H2 is trivial for all `C_A,C_B>0`.
3. In `d=1`, exterior of a cube is an interval; for holonomy laws `w(h)`, `P_xf=E f` and `E'=(M/n')Var`, `E^c=(L/n)Var`; exact frontier `C_A` free, `C_B^{min}=1`.

### Theorem C15-G (Gaussian corner and low-momentum benchmark) - `PROVED` algebra for Gaussian benchmark

For fractional Gaussian free-Maxwell straight-path coarse covariance with mass `m²`, at the Brillouin corner `K_*=(π,…,π)`:
`C_c(K_*)=(2/(2d+m²))(I−J/d)`; the longitudinal null vector `w=-s_c(K_*)/4` is pure gauge; the co-closed physical compression is `(2/(2d+m²))I_{d−1}`. Values: `d=4: (1/4,2/9,1/9)`; `d=3: (1/3,2/7,1/8)`; `d=2: (1/2,2/5,1/7)` at `m²=0,1,10`. At `K_L=(2π/L,0,…,0)`, the physical transverse eigenvalue is
\[
\lambda_L^{(d)}=2^{-d}\big(f_d(\sin^2\tfrac{\pi}{2L})+f_d(\cos^2\tfrac{\pi}{2L})\big),\quad
f_d(x)=\sum_{r=0}^{d-2}\binom{d-2}{r}\frac1{x+r},
\]
with expansion `λ_L^{(d)}=L²/(2^{d-2}π²)+c_d+O(L^{-2})`, `c_2=1/3`, `c_3=17/48`, `c_4=31/96`. The connection covariance `C_c` is gauge-covariant, not an `A'` observable; gauge-invariant field-strength covariance satisfies `K²C→P(0)=O(1)`. A compact-`A'` low-K Wilson obstruction is not established by this linearized benchmark.

### Theorem C15-K (Linearized gauge/physical kernel dimensions) - `PROVED`

On a 4D torus side `M=2L` at a flat connection, per all colours: `dim im d_0=3(V−1)`, `dim H¹=12`, `dim ker curl=3(V−1)+12`; the straight-path block tangent `B` has `dim ker B=12(M⁴−L⁴)=45L⁴(gauge)+135L⁴(physical)`. Gauge projection removes exactly the `45L⁴` pure-gauge kernel; the `135L⁴` physical fibre kernel remains and is where the H2 Schur data live.

### Theorem C15-1D/2D/3D testbed module - `PROVED` finite exact; `TOY/MODEL-CLASS` only

- Exact 1D `Z2` (`M=4→L=2`, `n'=2→1`, toron weights `w=(p0,p1)`): exact rational matrices have `aL=2,aQ=1,aP=0,aT=2`, zero commutation error, `λ_min^⊥=1`; gi frontier `(C_A free,C_B≥1)` vs full `(C_A≥1,C_B≥1)`.
- 2D `Z2` `2×2→1×1` (`n'=n=1`, sub-legal): exact rational brackets in §2; strict artifact gap `gi C_A^{min}<F` in untwisted and twisted sectors; twisted `w=1` witnesses `S_gi(1,1)>0` with `λ_min^⊥<1`.
- Product-Haar/model-class table: 2D `2×2` m=0 gi `C_A=C_B=1/2` vs full `1`; 3D `2³` m=0 gi `C_A=C_B=1/2` vs full `1`; 4D `β=0` proper cube gi `C_A=n'/(n'+2), C_B=1` vs full `(1,1)`; fixed 2D `Z2` `4×4→2×2` product-Haar fixed-torus frontier `(C_A^{min},C_B^{min})=(1/2,1/4)` (clarifying that `C_B^{min}=1` in `H2_REP` is a uniform large-torus infimum, not a fixed-torus lower bound).

---

## 2. Exact certified constants and tables

### 2.1 Exact 1D `Z2` rational enumeration (`exact_1d.py`, `exact_1d.log`; zero deviations)

Weights `w(h)=p0` if fine holonomy `h=0`, `p1` if `h=1`; tested `(p0,p1)∈{(1,1),(2,1),(4,1),(8,1),(1,4),(1,16),(16,1)}`:
`L'` orbit scalars `aL=2`, `Q` scalar `aQ=1`, `P` scalar `aP=0`, `T_c` scalar `aT=2`; `λ_min^⊥=1.000000000` at every tested pair; `gi: C_A∈(0,∞], C_B≥1`; `full: C_A≥1, C_B≥1`. This is an exact finite-algebra counterexample to the claim that restriction to `A'` is equivalent to full-space H2.

### 2.2 2D `Z2` `2×2→1×1` untwisted frontier (prior reports; rechecked exactly here)

| `m=tanhβ` | `gi C_A^{min}` bracket | `C_B^{min}(∞)` | `C_B^{min}(1)` | `λ_min^⊥` bracket | floor `F=1/λ_min^⊥` | full `C_A^{min}` |
|---:|---|---:|---:|---|---|---|
| 0 | `[31379794084/62759588169, 50001/100000]` =0.5 | 0.5 | 0.5 | `[100000/100001, 1]` | `[1,100001/100000]` | 1 |
| 1/2 | `[1361680272411/1798341617578, 75719/100000]` =0.757187 | 1.030545 | 1.737133 | `[12500/25221,938571609723/1893730083728]` =0.495621 | `[1893730083728/938571609723,25221/12500]` =2.017672 | 2.017672 |
| 4/5 | `[160317196293740031/164717757764759596,97329/100000]` =0.973284 | 8.348448 | 196.185449 | `[100000/1300673,3705962776082388/48202447525863379]` =0.076883 | `[48202447525863379/3705962776082388,1300673/100000]` =13.006727 | 13.006727 |

Exact checks (`consumer_audit.py` B): in every row `gi_hi < floor_lo` (strict artifact gap), and `full C_A` bracket equals the pure-floor bracket.

### 2.3 Twisted-sector artifact witness (a prior report exact brackets, rechecked)

At `m=1/2`, sector `w=1`: `S_gi(1,1)` minimum eigenvalue `∈[53871/100000, 18101206821829/33599887129074]` (strictly `>0`), while `λ_min^⊥∈[71169/100000, 11956655624782/16799998053153]<1`; hence full-space `S(1,1)` minimum `=λ_min^⊥−1<0` (numerically `−0.28829`): pure artifact. At `m=4/5`, `S_gi(1,1)∈[7203/20000,6053155240467113/16806761520122994]>0`, `λ_min^⊥∈[11499/20000,1610530539641081/2801116120244694]<1` (`full min −0.42504`). Sector non-uniformity: twisted gi `C_A^{min}=0.649887` (`m=1/2`), `0.735207` (`m=4/5`) differs from untwisted, so `sup_w` is required.

### 2.4 Gaussian corner exact values (all `Fraction` checks passed)

`d=4`: `1/4, 2/9, 1/9`; `d=3`: `1/3, 2/7, 1/8`; `d=2`: `1/2, 2/5, 1/7` for `m²=0,1,10`. `P0=I−J/d` satisfies `P0²=P0` and `P0 1=0` exactly; co-closed compression equals `(2/(2d+m²))I_{d−1}` exactly.

### 2.5 Kernel dimensions (exact integers)

`M=4,L=2`: `ker curl=777=765+12`; `ker B=2880=720(gauge 45·2⁴)+2160(physical 135·2⁴)`. General `L`: `45L⁴` gauge + `135L⁴` physical = `12(M⁴−L⁴)`.

---

## 3. Existence/UV/OPE/Lean consumer chains and public dependency DAG

### 3.1 Mapping to the existence / UV / OPE / Ward chain (a prior report 72-node graph)

The imported graph separates three branches meeting only at the final Clay target. C15 touches them only through **root-preserving interfaces**:

| Consumer chain node(s) | What C15 supplies | What C15 does **not** supply / open roots preserved |
|---|---|---|
| Constructive RG/L10: `(O4c)`, `c2`, Theorem T, `CFN`, `T1_CONTAIN`, `T2_WINDOW`, `L10_LITERAL` | Exact gauge-invariant algebra/compression interface: observables live on `A'` with no gauge-fixing/Gribov input; pure-gauge modes decouple | No RG estimates: roots `{CH2,F1LIN,L3_LE,LOC2_READINGS_WHAL,SI_PLUS,UNIFORM_BALL_O4C}` for `T1_CONTAIN`, `SM_SCHEME_MATCH` for `T2_WINDOW`, `L10_LITERAL` stays `OPEN`; `THEOREM_T_SI` stays `COUNTEREXAMPLE` |
| UV/OS: `T481V_UV`, `CONT_SCHWINGER`, `OS_HILBERT`, `WIGHTMAN_SCALAR` | Gauge-invariant observable space `A'`; pure-gauge longitudinal corner artifacts identified; field-strength covariance bounded `O(1)` in Gaussian benchmark only | No Balaban/UV/OS bound: `β_B>0`, `Remark 4.7`, `READINGS_56`, `I1`, `SEED_E` remain the open roots; no gauge fixing is needed by the OS chain |
| OPE/Ward: `OPE_THM743`, `I2_IB`, `WARD_THM846`, `E1_SCALAR`, `MASS_GAP_CLAY` | Compression commutes with gauge average; linked/fibre sectors `H_⊥` are gauge-invariant physical directions, not pure-gauge artifacts | No density floor/channel power/subtraction bound: `I1`,`I1_VARPI`,`RESIDUAL_OPE_EXT`,`D_C5_SUBTRACTION`,`FLOOR_DENSITY`,`I2_IB`,`SEED_E` remain `OPEN`; `MASS_GAP_CLAY` roots remain `{I2_IB,READINGS_56,REMARK47_READING,SEED_E}` |
| Lean/formalization | Finite-dimensional rational algebra statements ready for Lean: compression splitting, witness identity, 1D exact matrices, 2D rational LDL brackets, Gaussian corner rational matrices, kernel ranks | No kernel-checked Lean produced in this slot; prior reports standard-axiom cores and statement-fidelity ledger unchanged; actual-Wilson statements not frozen |

### 3.2 Public dependency DAG audit (`consumer_audit.py` E; `c15_consumer_dag.json`)

Audit result: **159 PASS / 0 FAIL**, augmented graph **93 nodes / 137 edges** (imported a prior report graph + C15 theorem/interface/open-target nodes). Verified properties:
1. **Acyclic**: Kahn topological count equals all 93 nodes.
2. **Root semantics**: roots computed as reachable `OPEN` or `PROOF SKETCH WITH GAPS` nodes reproduce every stored a prior report root set.
3. **Root preservation**: for every imported node, roots before and after adding C15/interface edges are identical. Since each C15 theorem node is `PROVED` with empty open-root set, interfaces from `C15_IFACE_OBS_A_PRIME`/`C15_IFACE_NO_ANALYTIC_INPUT` (consuming only `C15_COMP`, `C15_ART`, `C15_SECTOR`) add no root and remove none.
4. **No circularity**: no imported chain node has an edge into any C15 theorem node; `MASS_GAP_CLAY` cannot reach C15 theorem nodes; C15 nodes are not in the root set of any key target (`O4C`, `OPE_THM743`, `WARD_THM846`, `I1`, `I2_IB`, `E1_SCALAR`, `T1_CONTAIN`, `T2_WINDOW`, `L10_LITERAL`, `SEED_E`, `R0`, `OPENAI_FORMAL`, `MASS_GAP_CLAY`).
5. **No toy-to-Wilson promotion**: scopes distinguish `WALL_I_EXISTENCE_UV_OPE`, `C15_ABSTRACT`, `C15_TOY_OR_TESTBED`, `C15_GAUSSIAN`, `C15_OPEN_ACTUAL_WILSON`, `LEAN_FINITE_STATEMENT_SPEC`; the checker finds **zero** edges from toy/Gaussian C15 nodes into existence/UV/OPE targets; every actual-Wilson node is `OPEN` (except the Clay target `C15_CLAY` which is `PROVED-CONDITIONAL` on open roots) and none is `PROVED`.
6. **Status immutability**: all imported chain node statuses are unchanged; actual Wilson open nodes `C15_ACTUAL_H2_GI`, `C15_ACTUAL_BL_XAVG`, `C15_ACTUAL_TORON_FLUCT`, `C15_ACTUAL_LOWK_COMPACT_A`, `C15_ACTUAL_ALPHA_D_GI`, `C15_CLAY` have open roots including `C15_ACTUAL_H2_GI` and/or the original a prior report roots.

### 3.3 Lean-ready consumer statements (specification only)

Finite, rational, Lean-ready target statements (no compact-measure-theory prerequisite for the algebraic core):
- `compression_split`: for a finite-dimensional inner-product space `H`, an orthogonal projection `Π` commuting with self-adjoint `L,P,T`, and `Ran U⊆Ran Π`, `Q=UU*`, `P=I−Q`, `T=ULcU*`, the subspace `ker Π` is reducing with `Q=0`, `P=I`, `T=0`, and positivity of the quadratic form splits as `A'` compression plus `C_A^{-1}I≤L|ker Π`.
- `defect_split`: `D(f)=D(Πf)+⟨f_⊥,(L−C_A^{-1}I)f_⊥⟩` and the min-spectrum formula.
- `exact_1d`: the 16×16 rational matrices of `L',Q,T_c,R'` satisfy the exact commutator zeros and orbit reductions `(aL,aQ,aP,aT)=(2,1,0,2)`.
- `corner_gaussian`: exact rational `P0=I−J/d`, `P0²=P0`, `P0 1=0`, co-closed compression `(2/(2d+m²))I_{d−1}` for `d=1..4`, `m²=0,1,10`.
- `kernel_dims`: exact integer identities `ker B=45L⁴+135L⁴=12(M⁴−L⁴)` and `ker curl=3(V−1)+12`.
- **Formalization status:** mathematical statements `PROVED`; Lean kernel-checking `OPEN` in this slot (owned by prior reports and the the prior campaign Lean core).

---

## 4. Red-team audit / errata and overclaim guards

- **a prior report (and a prior report Lemma 1) full-space equivalence is false** (`COUNTEREXAMPLE`, exact 1D `Z2`, 2D `Z2`, product-Haar 4D/2D): full-space H2 is gi H2 plus `C_A≥F`; the Pareto frontier is clipped in `C_A` only. Do not quote `C_A^{min,full}` as a physical gauge-invariant constant when `F>gi C_A^{min}`.
- **a prior report mixture `ε_X(full)≠ε_X(inv)` retracted**; equality of `‖S‖`/`ε_X` full vs invariant is `OPEN`; only one-sided inequalities are proved. Our preliminary single-orbit scan (`probe_single_orbit.py`: 200/512 keys sampled; `S_inv=S_perp=0`) and a prior report sparse search (`max ratio <1`) find no counterexample to perpendicular domination; no claim from these partial finite checks.
- **Corner inequality direction** (prior reports) corrected: `2/(2d+m²)I_{d−1} ≤ 1/4` in `d=4` (`1/4,2/9,1/9`), not `≥`.
- **1D normalization factor 2** corrected to canonical `E'=(M/n')Var`; exact frontier `(C_A free,C_B≥1)`. **`H2_REP` fixed-torus `C_B^{min}=1`** is a uniform large-torus infimum, not a fixed-torus bound (`4×4→2×2` product Haar `(1/2,1/4)`).
- **Gaussian connection vs field strength:** the `L²/(4π²)+31/96` growth is the transverse *connection* covariance in the Gaussian benchmark; it is gauge-covariant, not an `A'` observable. Gauge-invariant field-strength covariance is `O(1)`; compact-`A'` Wilson low-K remains `OPEN`. Do not cite the connection growth as a compact-`A'` physical obstruction.
- **Toy scope:** all 2D `Z2` `2×2→1×1` results are sub-legal finite toys; 3D `2³`/4D `β=0` product-Haar and 1D `Z2` are model-class testbeds; none is actual 4D SU(2) Wilson.
- **DAG hygiene:** C15 adds no analytic estimate to existence/UV/OPE; any future citation claiming `(H2)`, `(BL)`, `(X_avg)`, `(H1)`, `E`, `(SI+)`, `(I1)`, `(I2)`, or mass-gap closure from C15 is a scope error.

---

## 5. Reproducibility and files

All files in the slot workdir; pure stdlib deterministic:
- `consumer_audit.py` → `consumer_audit.log` (**159 PASS / 0 FAIL**), `c15_consumer_dag.json` (augmented 93-node/137-edge DAG export).
- `exact_1d.py` → `exact_1d.log` (exact rational 1D `Z2` chain, seven toron weight pairs; zero commutator error; frontiers above).
- `probe_single_orbit.py` → `single_orbit_scan.log` (preliminary partial single-orbit check; not used in claims).
- Inherited campaign tables/facts: prior reports exact rational brackets and prior reports theorem statements; a prior report 72-node DAG; prior reports; prior reports; prior reports errata ledger. External context only (no external code/text copied): Shoal `shoal/yang-mills-mass-gap` issues #8/#11; the external public package `yang-mills-group/YM` pin `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0); Alpöge-Sussman (cite only, no licence); Goldstein-Guevara `marikgoldstein/qed3-mass-gap` (Apache-2.0, 3D abelian Higgs only); Francescato Hexagon `2612.00919v3`/`2612.03348v2` (CC-BY-4.0, 3D only); Misumi arXiv:2612.00849 (`R²×T²` flux only).

**Final labels:** compression/Pareto transfer, defect splitting/artifact criterion, sector/toron preservation, Gaussian corner/low-K algebra, kernel dimensions, exact 1D/2D rational brackets and bounded 3D/product-Haar testbeds, and the augmented DAG audit are `PROVED` (finite/exact/model-class under stated hypotheses); inherited numerical low-K/2D scans are `NUMERICAL`; a prior report full-space equivalence and unprojected corner/obstruction uses are `COUNTEREXAMPLE`; actual 4D SU(2) Wilson `(H2)`, `(BL)`, `(X_avg)`, `(H1)`, `α_D^{gi}`, `κ^{gi}`, compact-`A'` low-K, toron fluctuations, existence/UV/OPE roots, mass gap, and Clay are `OPEN`; Lean kernel-checking of the stated finite cores is `OPEN`. no breakthrough claim.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
