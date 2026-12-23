# Gauge-compression consumer bridge: artifact/physical witness criterion, exact 2D Z2 transfer table, and mass-gap and block-averaging routes consumer chains

**Role:** C15 Bridge/Consumer 1 (B1) · **Wave:** the current campaign
**Scope:** bridge from the C15 gauge-compression theory (full-space vs gauge-invariant H2, physical fibre, toron/flux sectors) to mass-gap and block-averaging routes consumer chains and C01-C25 campaigns. Companion pure-stdlib checks: `checks_bridge.py`, `checks_bridge.log`, `checks_bridge_results.json` (66 PASS / 0 FAIL, exact rational and Q(i) arithmetic).
**Labels:** `PROVED` = finite/exact algebra or rational-certified computation under named hypotheses; `PROVED-CONDITIONAL`; `PROOF SKETCH WITH GAPS`; `NUMERICAL`; `COUNTEREXAMPLE`; `OPEN`. Every finite/toy statement is kept separate from actual 4D SU(2) Wilson.

---

## 0. Verdict at a glance

1. **Actual 4D SU(2) Wilson remains `OPEN`.** no breakthrough claim; no actual-Wilson `(H2)`, `(BL)`, `(X_avg)`, `α_D^{gi}`, `κ^{gi}`, low-momentum covariance, toron-fluctuation, or mass-gap theorem is proved or refuted here.
2. **Theorem B1-1 (witness-splitting artifact classifier) - `PROVED`.** For any gauge-invariant measure μ′ and constants `(C_A,C_B)`, the H2 defect of an arbitrary full-space vector splits exactly over gauge averaging:
   `D(f)=D(Πf)+⟨f_⊥,(L'−C_A^{-1}I)f_⊥⟩`, and `min spec = min(min spec on A′, λ_min^⊥−C_A^{-1})`. Hence a full-space H2 violation when gauge-invariant H2 holds is a **pure-gauge artifact** (supported on `A'^⊥`); a violation with `Πf` negative is a **physical obstruction** in `A′`. This turns the prior reports compression theorem into an executable accept/reject test for claimed block-averaging route counterexamples.
3. **Transfer dictionary (full ↔ gauge-invariant; Schur/fibre) - `PROVED`.** `S_full(C_A,C_B) ⇔ S_gi(C_A,C_B) ∧ C_A ≥ F`, `F:=1/λ_min^⊥ ≥ 1`; `C_A^{min,full}=max(C_A^{min,gi},F)`, `C_B^{min,full}(C_A)=C_B^{min,gi}(C_A)` above the floor (infeasible below it); `α_D^{full}=max(α_D^{gi},α_D^⊥)`, `κ^{full}=max(κ^{gi},κ^⊥)`, while Schur data `ε_∥=inf σ(U*L'U)` and `ℓ=‖PL'U‖` are unchanged. Only the `A′` block is physical; pure-gauge modes add a `C_A`-only floor and never a `C_B`, `α_D^{gi}`, or `κ^{gi}` cost.
4. **Independent certified 2D Z2 untwisted table - `PROVED` rational brackets (finite sub-legal toy `2×2→1×1`, `n'=n=1`).** `66/0` checks reproduce prior reports and the untwisted row of a prior report: at `m=tanh β = 0, 1/2, 4/5`, `C_A^{min,gi} = 0.500000, 0.757187, 0.973284`; `C_B^{min}(∞)=0.500000,1.030545,8.348448`; `C_B^{min}(C_A=1)=0.500000,1.737133,196.185449`; pure floor `F=1/λ_min^⊥ = 1.000000, 2.017672, 13.006727`; full `C_A^{min}=F` at all three couplings. In all three cases the full-space obstruction below `F` is **artifact-only**.
5. **Explicit witness certificates - `PROVED`.** In the same toy, rational physical witnesses in `A′` (mean zero, positive defect at `C_A=1`, `C_B=1000` or `C_A=0.9` at `m=0`) and rational pure-gauge witnesses in `A'^⊥` (`Πh=0`, `Ph=h`, `T_ch=0`, negative defect) satisfy `D(g+h)=D(g)+D(h)` and `Π(g+h)=g` exactly; mixed `g+h` violates full H2 while its physical part `g` satisfies gi H2 at `m=1/2,4/5`.
6. **Covariance criterion and exact Q(i) check - `PROVED` Gaussian benchmark.** `C_c(K_*)=2/(2d+m²)(I−J/d)` for `d=1..4`, `m²=0,1,10`; co-closed compression `2/(2d+m²)I_{d−1}` (values for `d=2,3,4`: `1/2,2/5,1/7`; `1/3,2/7,1/8`; `1/4,2/9,1/9`). Longitudinal mode `1` is pure-gauge artifact; the co-closed transverse connection covariance grows `~L²/(2^{d−2}π²)`, but connection is not in `A′`; the gauge-invariant field-strength covariance scales as `K²C→P(0)` and is bounded. Therefore the connection `L²` growth is not by itself a compact-`A′` physical obstruction; actual-Wilson compact-`A′` low-K covariance is `OPEN`.
7. **Consumer bridge.** Explicit transfer constants and named missing lemmas (§5) for block-averaging route targets `(H2)`, `α_D`, `κ`, weighted `(W)`, `(BL)`, `(X_avg)`, `BP_loc`/`M2`, and for mass-gap route toron/flux/twisted-sector diagnostics; campaign crosswalk for C01-C25. No mass-gap route or block-averaging route actual-Wilson target moves to proved.

---

## 1. Setting and inherited compression theorem

Let `Λ_M` be a finite torus, `Λ_L` its `b=2` coarse torus, `U f = f∘c` the straight-path block lift, `P'_x` the cube conditional expectation, `L'=n'^{-d}Σ_x(I−P'_x)`, `μ′` any gauge-invariant probability measure, `A'=L²(μ′)^{G^V}` the gauge-invariant subspace, `Π` the gauge average, `A'^⊥=ker Π`, `Q=UU*`, `P=I−Q`, `T_c=U L_c U*`.

**Inherited Theorem A (`PROVED`, a prior report §0.2/§1.1; a prior report T1/T3; a prior report Thm 1.1; a prior report).** `P'_x, L', Q, T_c` and the coarse `P_T,M_x,D_x,S,A` commute with `Π`, so `L²(μ′)=A'⊕A'^⊥` is reducing. On `A'^⊥`, `Q=0`, `P=I`, `T_c=0`. With `λ_min^⊥:=inf σ(L'|_{A'^⊥})>0` (positive at finite `β` since `ker L'={constants}⊂A'`), and `F:=1/λ_min^⊥`,
`S_full(C_A,C_B) ⇔ S_gi(C_A,C_B) ∧ C_A ≥ F`,
`C_A^{min,full}=max(C_A^{min,gi},F)`, and `C_B^{min,full}(C_A)=C_B^{min,gi}(C_A)` for `C_A ≥ F`, infeasible below `F`. All Schur/fibre operators split as `X=X_{gi}⊕X_⊥`, giving `α_D=max(α_D^{gi},α_D^⊥)`, `κ=max(κ^{gi},κ^⊥)`, with `ε_∥` and `ℓ` unchanged. Also `λ_min^⊥ ≤ 1` universally (single-link mean-zero test function, a prior report Thm 2.1), so `F ≥ 1`.

---

## 2. Theorem B1-1 - exact witness splitting and artifact classifier

For `A,C_A,C_B>0` and any `f∈L²_0(μ′)` define the H2 defect
`D_{C_A,C_B}(f) := ⟨f,(L'−C_A^{-1}P−C_B^{-1}T_c)f⟩`.

**Theorem B1-1 (`PROVED`, finite-dimensional algebra).** Write `f = f_∥ + f_⊥` with `f_∥=Πf∈A'`, `f_⊥∈A'^⊥`. Then:
1. **Exact splitting:** `D(f)=D(f_∥) + ⟨f_⊥,(L'−C_A^{-1}I)f_⊥⟩ = D(f_∥) + ‖f_⊥‖²(R_L(f_⊥)−C_A^{-1})`, where `R_L(h)=⟨h,L'h⟩/‖h‖²`.
2. **Spectral splitting:** `inf_{f∈L²_0,‖f‖=1} D(f) = min( μ_gi(C_A,C_B), λ_min^⊥−C_A^{-1})`, where `μ_gi` is the minimal eigenvalue of the gi-compressed H2 form on `A'_0`.
3. **Classifier.** If `S_gi(C_A,C_B)` holds:
   - every `f` with `D(f)<0` has `f_⊥≠0` and `C_A < F`; its physical projection satisfies `D(f_∥)≥0`, so the failure is **pure gauge artifact** (no gauge-invariant observable sees it);
   - `S_full(C_A,C_B)` holds iff `C_A ≥ F`.
   If `S_gi(C_A,C_B)` fails, some `f_∥∈A'_0` has `D(f_∥)<0`; this is a **physical obstruction** and adding or removing `A'^⊥` cannot change it.
4. **Normalized form:** for `‖f‖=1`, `w=‖f_∥‖²`, `D(f)=w D(f_∥/‖f_∥‖)+(1−w)(R_L(f_⊥/‖f_⊥‖)−C_A^{-1})` (terms with zero norm omitted).

*Proof.* `L',P,T_c` preserve the orthogonal decomposition, `P|_{A'^⊥}=I`, `T_c|_{A'^⊥}=0`, `P,Q,T_c` vanish/act as stated on `A'^⊥`; expand the quadratic form. The classifier is immediate from (1): `D(f_∥)≥0` when `S_gi` holds, so negative `D(f)` must come entirely from the `f_⊥` term. ∎

**Consequence for consumers.** A candidate full-space H2 counterexample `f` must be projected: compute `Πf`. If `Πf` satisfies the gi inequality and only `f_⊥` is negative, reject it as a gauge artifact (it certifies only `C_A<F`, a non-physical floor). If `D(Πf)<0`, accept it as a physical gi counterexample. Exact certificate in the toy: at `m=1/2,4/5`, `D(g+h)=D(g)+D(h)` with `D(g)>0`, `D(h)<0`, `D(g+h)<0`, `Π(g+h)=g`.

---

## 3. Certified computation: 2D Z2 `2×2→1×1` untwisted frontier

Pure-stdlib exact arithmetic (`Fraction`), independent of prior reports implementations: gauge orbits (32), four cube conditional expectations, coarse `c`, and the eight gauge-character sectors (each dimension 32) are built from the 256 configurations. For each `m=p/q` the symmetric quadratic-form matrices `G=diag(p_orbit)`, `L'`, `Q`, `P=G−Q` are exact; rational `LDL^T` positivity bounds every generalized eigenvalue from above and rationalized eigenvectors give lower witnesses. The determinant formulas were re-derived with `P=G−Q` (not `L'−Q`).

| `m=tanh β` | `C_A^{min,gi}` (rational bracket) | `C_B^{min}(∞)` | `C_B^{min}(C_A=1)` | `λ_min^⊥` bracket | floor `F=1/λ_min^⊥` | full `C_A^{min}` | stratum |
|---:|---|---:|---:|---|---|---|---|
| 0 | `[31379794084/62759588169, 50001/100000]` = 0.500000 | 0.500000 | 0.500000 | `[100000/100001, 1]` | `[1, 100001/100000]` | 1.000000 | artifact-only (below 1) |
| 1/2 | `[1361680272411/1798341617578, 75719/100000]` = 0.757187 | 1.030545 | 1.737133 | `[12500/25221, 938571609723/1893730083728]` = 0.495621 | `[1893730083728/938571609723, 25221/12500]` = 2.017672 | 2.017672 | artifact-only |
| 4/5 | `[160317196293740031/164717757764759596, 97329/100000]` = 0.973284 | 8.348448 | 196.185449 | `[100000/1300673, 3705962776082388/48202447525863379]` = 0.076883 | `[48202447525863379/3705962776082388, 1300673/100000]` = 13.006727 | 13.006727 | artifact-only |

Additional exact brackets: `C_B^{min}(C_A=2)` = `[1/2,50001/100000]` (`m=0`), `[1389964177344526/1222517041468239, 113697/100000]` = 1.136969 (`m=1/2`), `[22479414433707647654/1722148649146442187, 1305313/100000]` = 13.053121 (`m=4/5`). At `m=0`, the floor is exactly `1`; at `m>0` it is strictly `>1` and `λ_min^⊥<1`, so full-space `S(1,1)` fails even though gi H2 passes at `C_A=1` (since all three `C_A^{min,gi}<1`). The seven charged sectors give `λ_min^⊥`; e.g. at `m=1/2`, six sectors have floor `2.017672` and the character `(1,0,1)` has floor `1.5`; at `m=4/5`, six have `13.006727` and `(1,0,1)` has `10.5`. This matches the sector facts of prior reports.

**Witness certificates (`checks_bridge_results.json`).**
- `m=0`, `C_A=9/10`, `C_B=1000`: physical witness `g∈A'_0` has `P/L = 31379794084/62759588169`, `D(g)=251038352681/960000000000 > 0`; artifact witness `h∈A'^⊥` has `L/G=1` (`Πh=0`, `P h=h`, `T_c h=0`), `D(h)=−2618570321/45000000000 < 0`; `D(g+h)=D(g)+D(h)` exactly.
- `m=1/2`, `C_A=1`, `C_B=1000`: `P(g)/L(g)=1361680272411/1798341617578`, `D(g)>0`; `L(h)/‖h‖²=1389758796045/2804078041492`, `D(h)<0`; `D(g+h)=D(g)+D(h)<0` and `Π(g+h)=g`.
- `m=4/5`, `C_A=1`, `C_B=1000`: `P(g)/L(g)=160317196293740031/164717757764759596`, `D(g)>0`; `L(h)/‖h‖²=2252532102957072/29298070986273271`, `D(h)<0`; `D(g+h)=D(g)+D(h)<0`, `Π(g+h)=g`.
Thus every tested full-space failure at `C_A=1` is entirely pure gauge; no physical observable witnesses it.

---

## 4. Gauge-artifact vs physical-obstruction criterion

**Criterion (summary of `PROVED` items).**
- **Gauge artifact ↔ `A'^⊥` (ker `Π`).** These modes are non-invariant link functions; `Q=T_c=0`, `P=I`; they enter H2 only through the additive floor `C_A ≥ F=1/λ_min^⊥ ≥ 1`. They do not affect `C_B`, `α_D^{gi}`, `κ^{gi}`, `(W)`, `<BL>` or `X_avg` on `A′`, and are invisible to all gauge-invariant observables. Examples: single-link character in product Haar (`λ=1`, `F=1`); pure-gauge floor `2.017672` at `m=1/2` and `13.006727` at `m=4/5` in the 2×2 toy; the `β=0` product-Haar inflation `F=1` vs `gi C_A=n'/(n'+2)` (ratio `1+2/n'`).
- **Physical obstruction ↔ `A′` (nonzero `Πf`).** This includes the gauge-invariant fibre `H_⊥=A'⊖Ran U` and the coarse block. A negative gi defect survives gauge quotient; it is the only object block-averaging route consumers may use. Exact toy: gi `C_A^{min}=0.5,0.757,0.973` and mixed-witness projection; exact 1D holonomy trivializes `H_⊥`; exact 3D product-Haar `2^3` gives `C_A^{min,gi}=C_B^{min}=1/2` vs full `1`.
- **`S(1,1)` box:** `S_full(1,1)` fails iff `S_gi(1,1)` fails or `λ_min^⊥<1` (since `λ_min^⊥≤1` always). At `m=1/2` twisted `w=1`, a prior report's table has gi `S(1,1)` minimum `+0.53873>0` while `λ_min^⊥=0.71171<1`, so full `S(1,1)` minimum is `−0.28829`: a pure artifact.
- **Toron/flux sectors.** Flat torons are in `A′`; on the exact flat law `Q=I` and H2 is fibre-wise trivial/benign. Their finite-`β` fluctuations are physical (`H_⊥`), as are hidden-holonomy/pinning modes, so gauge quotient cannot remove them. Toron/holonomy support is not reducing under plaquette-factorized measures; the reducing decomposition is by 1-form gauge-character sectors. Twisted cocycle measures `μ_w` are still gauge-invariant, so the split and Theorem B1-1 hold sector-wise; sector-uniform constants are `max_w C^{min}(μ_w)` (a prior report two-class `H²(T²,Z2)` table; a prior report 3D `Z_w` flux polynomials `Z_w(1/2)/Z_0=0.615,0.4265,0.3202` for `|w|=1,2,3`).
- **Low-momentum covariance.** Pure-gauge longitudinal connection modes are artifacts. In the free-Maxwell Gaussian benchmark, `C_c(K_*)=2/(2d+m²)(I−J/d)`; null vector `1` is coarse longitudinal pure gauge, and the co-closed transverse eigenvalue is `2/(2d+m²)` (exact table in §0.6). Along `K=(2π/L,0,..)`, `λ_min(B_c^*C_cB_c)=L²/(2^{d−2}π²)+O(1)` (`NUMERICAL` a prior report), so `|K|²λ_min→2^{4−d}` (`1,2,4` for `d=4,3,2`): field-strength covariance `K²C→P(0)` is bounded. The connection covariance `C_c` is gauge-covariant, not an `A′` observable; its `L²` growth does not by itself prove a compact-`A′` physical obstruction. Actual-Wilson compact-`A′` low-K covariance is `OPEN`.

---

## 5. mass-gap and block-averaging routes consumer chains, transfer constants, missing lemmas

### 5.1 Transfer dictionary for block-averaging route consumers

| Consumer target | Transfer from C15 (`PROVED`) | Explicit constant / caveat | Missing lemma (`OPEN`) |
|---|---|---|---|
| `(H2)` on `A′` (block-averaging route; C13/a prior report; C15) | Full-space ⇔ gi ∧ `C_A≥F`; `C_B` frontier unchanged above `F`; `F=1/λ_min^⊥≥1` | A full-space H2 proof at `(C_A,C_B)` yields gi H2 at the same constants. A gi H2 proof at `C_A<F` does not imply full H2. `β=0`: gi `C_A=n'/(n'+2)` vs full `1`; 2×2 toy gi `0.757` vs full `2.018` (`m=1/2`), `0.973` vs `13.007` (`m=4/5`) | M1 uniform Wilson `λ_min^⊥` (only for full-space form); M2 actual-Wilson gi H2 frontier |
| Fibre margin `α_D` (C11/a prior report) | `α_D^{full}=max(α_D^{gi},α_D^⊥)`; only `A′` physical | Full-space `α_D` may be `∞` on `A'^⊥` (product-Haar single-link zero mode); a full-space bound is strictly stronger, a full-space failure is not a physical failure | M3 uniform `λ_min(D_block^{gi})≥λ_0` for Wilson |
| Schur leakage `κ`, weighted `(W)`, SDPI Gram (C12/prior reports) | `κ^{full}=max(κ^{gi},κ^⊥)`; `ε_∥,ℓ` unchanged; exact sandwich `W/τ≤κ≤α_D W≤α_SDPI W` applies to the `A′` blocks | A gi proof of `κ^{gi}≤K/n` or R9 `δ²≤αβκ` is the consumer input; full-space `κ` can be dominated by gauge noise. RP Gaussian leakage `675/3619` is a physical non-Wilson example, not a gauge artifact | M4 `κ^{gi}`, gi Gram/R9 constants for actual Wilson |
| `(BL)` / `(X_avg)` / pinning (C13/a prior report) | Commutation gives one-sided `‖S_gi‖≤‖S_full‖`, `ε_X^{gi}≤ε_X^{full}`; equality is not proved | Pinning/hidden-holonomy modes lie in `A′` (physical); flat torons are `Q=I` benign on the flat law; a full-space norm estimate upper-bounds gi | M5 equality/sharp ratio `‖S_gi‖` vs `‖S_full‖` (mixture counterexample a prior report); actual Wilson BL/X_avg |
| Wall bridges `FT-W*/SC-W` and finite-group separators (C22/a prior report) | Any separator built from a link mode in `A'^⊥` is a pure-sector artifact; physical separators must be projected to `A′` | Finite-group reverse defect `15log(3/2)=6.082>2/137` is unchanged for the gi statement; do not promote a full-space separator to `(H2)/M2` | M5; gi nonabelian `BP_loc`/separator bridge |
| Toron/flux/principal-box (mass-gap route; C01/C04/C05/C11/a prior report) | Gauge quotient retains all physical torons and twisted-sector measures; `μ_w` gauge-invariant so split holds sector-wise; sector-uniform = `max_w` | Exact flat law benign (`Q=I`); finite-`β` toron fluctuations physical (`H_⊥`); twisted `w=1` differs from `w=0` in 2D Z2 toy (gi `C_A`: `0.650` vs `0.757` at `m=1/2`; `0.735` vs `0.973` at `m=4/5`) | M6 SU(2)/4D sector-uniform twisted estimates; M8 near-flat/principal-box dynamics |
| Coherence/higher chaos/Wilson rigidity (C10/C14/C17) | Product-Haar `β=0` exact `(n'/(n'+2),1)` vs full `(1,1)`; gauge-invariant central laws remain in `A′` | Compression gives no new coherence/rigidity bound; `W_n=0`/R_coh questions are independent | M2, M4; actual-Wilson coherence/rigidity |
| Truncation/Lean (C06/C23) | T1/B1-1 are finite-dimensional rational algebra; preserve `A′` by projecting truncations symmetrically on both Peter-Weyl indices | The exact 2D Z2 certificates are Lean-ready rational `LDL^T`/witness cores | truncation-compatibility lemma; actual-Wilson adaptive tails |

### 5.2 Named missing lemmas for the actual 4D SU(2) Wilson route

- **M1 (pure-sector floor, full-space only).** Uniform-in-`(L,n')` lower bound `λ_min^⊥(β_W;L,n')≥λ_0>0` along the dyadic tower. Positive on each finite torus; `λ_min^⊥≤1` universal. Not needed for `(H2)` on `A′`; needed only if one insists on the stricter full-space statement. `OPEN`.
- **M2 (physical gi H2).** Actual-Wilson bounds on `C_A^{min,gi}` and `C_B^{min,gi}(C_A)` (the genuine block-averaging route target). `OPEN`.
- **M3 (physical fibre margin).** Uniform Wilson `λ_min(D_block^{gi})≥λ_0` (equiv. `α_D^{gi}≤a_0`); full-space `α_D` is gauge-contaminated. `OPEN`.
- **M4 (gi Schur/Gram constants).** `κ^{gi}`, weighted `(W)`, gi R9 constants, and `α_SDPI` on `A′`. `OPEN`.
- **M5 (BL/X_avg projection equality).** `‖S_gi‖=‖S_full‖` or sharp ratio; only one-sided inequality is proved, with a mixture counterexample to full-space equality. `OPEN`.
- **M6 (sector-uniform twisted constants).** `sup_w C_*^{min}(μ_w)` for SU(2)/4D; only exact 2D Z2 finite toys and 3D Z2 flux partition polynomials exist. `OPEN`.
- **M7 (compact-`A′` low-K covariance).** Interacting Wilson field-strength/gauge-invariant covariance control; Gaussian benchmark gives bounded `K²C→P(0)`, linearized connection `L²` growth is not a compact-`A′` observable. `OPEN`.
- **M8 (toron near-flat dynamics).** Nonperturbative near-flat holonomy potential and reduced-model `(B°)` obstruction are physical; gauge quotient cannot repair them. `OPEN`.

### 5.3 Campaign crosswalk (C01-C25, relevant subset)

| Campaign | Bridge implication |
|---|---|
| C01 (toron/principal-box effective potential) | Torons are physical `A′` modes; flat-law H2 is benign, near-flat fluctuations are physical `H_⊥`; no compression shortcut to `(B°)`/`(P)`. |
| C03/C04/C05 (principal-box/flux/twist; C11 toron) | Twisted measures are distinct gauge-invariant Gibbs measures; use `max_w`; exact 2D Z2 twisted/untwisted separation and 3D Z2 `Z_w` table. |
| C06 (adaptive truncation) | Project truncations symmetrically; T1/B1-1 are finite algebra, no analytic tail input. |
| C10 (coherence) / C14 (higher chaos, rigidity) / C17 (`W_n`) | Product-Haar and 2D Z2 compression constants are model-class; coherence/rigidity targets live in `A′` and are not moved. |
| C11 (fibre margin `α_D`) | Use `α_D^{gi}`; full-space `α_D` can vanish on `A'^⊥`; missing M3. |
| C12 (SDPI Gram/leakage) | Use gi `κ`, gi Gram; full-space max adds gauge noise; RP leakage is physical. |
| C13 (`X_avg/H2/BL`, pinning) | T1/B1-1 transfer; flat torons benign; pinning physical; missing M2/M5. |
| C15 (compression) | Theorem A/a prior report + independent untwisted table + Theorem B1-1 classifier; theorem/consumer bridge is this report. |
| C22 (Wall bridges/separators) | Physical separators must project to `A′`; finite-group reverse defect unchanged on gi; missing gi nonabelian separator. |
| C23 (Lean/statement fidelity) | Rational brackets and witness decomposition are finite algebra; formalize two-sector split and `D(g+h)=D(g)+D(h)`. |

---

## 6. Reproducibility, erratum notes, credits

- Files: `checks_bridge.py` (pure Python 3 stdlib), `checks_bridge.log` (66 PASS / 0 FAIL), `checks_bridge_results.json` (all exact brackets, sectors, witness ratios). Run `python3 checks_bridge.py` from the slot directory; deterministic, no file/network reads beyond its own outputs.
- Verified inherited constants: untwisted `C_A^{min,gi}=0.5, 0.7571866541, 0.9732842316`; `λ_min^⊥=1, 0.4956205838, 0.0768832905`; floors `1, 2.0176724548, 13.0067273848`; corner `d=4` values `1/4,2/9,1/9`. All match prior reports and untwisted a prior report.
- Erratum/implementation note: during independent checking, a draft 2D full-space script used `P0=L0−Q0` instead of the Gram form `P0=G0−Q0`, which reports `gi C_A=1` spuriously; corrected scripts reproduce the table above. Consumers should verify that `P=I−Q` is represented by `G−Q` (not `L'−Q`).
- Credits: internal a prior report, a prior report, a prior report, a prior report, a prior report, a prior report, a prior report, a prior report; external comparator context only (no external code or text copied): Shoal issues #8/#11; the external public October package commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0); Francescato Hexagon `2612.00919v3`/`2612.03348v2` (CC-BY-4.0, 3D only); Misumi arXiv:2612.00849 (`R²×T²` only); Goldstein-Guevara `marikgoldstein/qed3-mass-gap` (Apache-2.0, 3D abelian Higgs).

**Final labels:** Theorem B1-1 and transfer dictionary `PROVED` (finite algebra); 2D Z2 brackets/witnesses `PROVED` finite-toy certified computation; Q(i) corner covariance `PROVED` Gaussian benchmark; low-K scaling inherited `NUMERICAL`; artifacts/obstruction criterion `PROVED` as a finite-dimensional criterion; actual 4D SU(2) Wilson `(H2)`, `α_D^{gi}`, `κ^{gi}`, `(BL)`, `(X_avg)`, compact-`A′` low-K, toron fluctuations, mass gap `OPEN`. no breakthrough claim.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
