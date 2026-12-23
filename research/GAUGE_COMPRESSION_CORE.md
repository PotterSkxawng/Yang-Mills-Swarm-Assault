# Campaign C15 F1: Lean/certified rational core for gauge compression, full vs invariant H2, and 1D/2D/3D/4D testbeds

**Role:** Campaign C15, Formalization/Reproducibility F1 · **Date:** 2026-12-23
**Reproducibility files:** `GaugeCompressionCore.lean` (Lean 4, imports only `Init`), `lean_compile.log`, `certify_core.py`, `certify_extra.py`, `certificate_core.json`, `certificate_extra.json`, `certify_core.log`, `certify_extra.log`, `audit.py`, `axiom_audit.txt/json`, this `REPORT.md`.
**Labels used once, strictly:** `PROVED` (exact finite rational/combinatorial core in Lean/certificates), `COUNTEREXAMPLE` (finite/β_W=0 full-vs-invariant separation and normalization errata), `OPEN` (actual 4D SU(2) Wilson β>0 H2/BL/X_avg/H1/mass gap; no breakthrough claim).

---

## 0. Verdict at a glance

1. **Actual 4D SU(2) Wilson status is unchanged (`OPEN`).** Nothing here is an actual 4D Wilson β>0 theorem or mass-gap layer; the work is the campaign's exact finite/rational core plus a machine-checked audit.
2. **Lean formalization delivered (`PROVED`, axiom-clean).** `GaugeCompressionCore.lean` is 314 lines, imports only `Init` (no Mathlib), compiles with `lake env lean` (exit 0, no warnings/errors, `lean_compile.log`), has **0** `sorry`/`admit`/`native_decide`/new `axiom`. `#print axioms` reports only `[propext, Classical.choice, Quot.sound]` for `oneD_full_frontier`, `oneD_inv_frontier`, `diag_frontier_11`, `CAstar_lt_one`, `CAstar_pos`, and **no axioms** for `toron_flat_counts`.
   - `diag_frontier_11`: abstract exact frontier theorem for a diagonal Walsh-mode system with sharp witnesses `(e,p,t)=(1,1,0)` and `(2,0,2)`, nonnegative `p,t`, and pointwise `S(1,1)`: for `CA,CB>0`, H2 holds iff `CA≥1 ∧ CB≥1`.
   - `oneD_full_frontier` / `oneD_inv_frontier`: exact 1D Z2 `4→2` (`n'=2,n=1`, v7 normalization) frontiers: full `(1,1)`, gauge-invariant `(unconstrained,1)`.
   - `CAstar_lt_one`: `n/(n+2)<1` for every `n>0` (4D β_W=0 invariant floor arithmetic), instantiated at `n=4,8`.
3. **Independent exact Python certificate agrees (`PROVED` finite arithmetic, exact `Fraction` only).**
   - **1D Z2 `4→2` (16 states, actual operators `P_x,Q,L',T_c`):** `E'(χ_15)=2`, `E^c(χ_15)=2`, `T_c(χ_15)=2`, `Pχ_15=0`; `E'(χ_1)=1`; full frontier `(1,1)`, invariant frontier `(unconstrained,1)`. Also arbitrary 1D Z2 toron weights `w(U)=w(h(U))`: the BL leakage matrix `S=Σ_x(M_x−P_T(x))` is identically zero on 9 exact rational samples `(p0,p1)∈{(1,1),(2,1),(1,2),(5,1),(1,5),(7,3),(3,7),(100,1),(1,100)}` (corroborates a prior report's 1D observation).
   - **2D Z2 `4×2→2×1`, `n'=2,n=1` (exhaustive 65,535 nonzero Walsh subsets):** 511 nonzero cycles (512 total, cycle dim 9), row dim 4, row∩cycles total 8; **full and A′ frontiers both `(1,1)`**; exact witnesses: `C_A` full single-link `S=1` (`N=4,e=1`), `C_A` invariant hidden cycle `S=160` (`N=4,e=1`), `C_B` `T=2,S=10` (`N=4,Nc=1,t/e=1`). `E'(single link)=4/4=1`.
   - **3D Z2 `2×2×2→1×1×1`, `n'=2,n=1` (exhaustive 131,071 nonzero cycles):** every nonempty cycle has `N=8,e=1`; row dim 3, row∩cycles total 8; **both frontiers `(1,1)`**. Plaquette rank 14, flat dim 10 = 7 gauge + 3 toron, 1024 flat configs, 8 flat orbits.
   - **4D β_W=0 support count (exact union):** `|∪_{s∈{0,e0,e1}} (s+[0,n'−1]^4)| = n'^3(n'+2)` verified for `n'=2,3,4,6,8` as `32,135,384,1728,5120`; hence `λ_plaq=(n'+2)/n'`, `C_A^{min,gi}=n'/(n'+2)<1` (`1/2,3/5,2/3,3/4,4/5,8/9,16/17` for `n'=2,3,4,6,8,16,32`), `C_B^min=1`, versus full-space `C_A^min=1`.
   - **4D Z2 `2^4` flat toron count:** `V=16,E=64`, 96 plaquettes, rank 45, flat dim 19 = 15 gauge + 4 toron, `2^19` flat configs, 16 flat orbits.
   - **Positive-β exact rational separation in the 2D Z2 `4×2` toy (new exactification of a prior report):** for Wilson weight `w(U)∝∏_p(q+p s_p)` with `m=p/q`, the non-path single-link character `χ_e` (`e` = our link id 9, base `(1,0),μ=1`) has `E[χ_e|c]=0` exactly (`Qχ_e=0`), and exact `E'(χ_e)` gives full-space lower bounds `C_A≥1/E'(χ_e)`:
     `m=1/2`: `E'=20389/23387`, `C_A≥23387/20389≈1.1470`; `m=4/5`: `E'=58364349907/93689539307`, `C_A≥93689539307/58364349907≈1.6051`; `m=9/10`: `C_A≥29847659753661841/15948550830413791≈1.8715`; `m=0`: `E'=1,C_A≥1`. Thus exact rational `C_A^{full}>1` for every tested `m>0`.
   - **2D flat-toron weights:** exact fractions `1/128`, `6561/32896`, `43046721/58388608` at `m=0,1/2,4/5`, matching a prior report.

---

## 1. Theorem / proof chain and statement fidelity

### 1.1 Walsh diagonalization (`PROVED` in certificates; algebraic schema in Lean)

On a `d`-dimensional periodic Z2 torus with product Haar measure (`β_W=0`) and fine cube side `n'`, the Walsh characters `χ_S(U)=(-1)^{Σ_{e∈S}U_e}` are an orthonormal `L²` basis. For any base-link cube `V_x`:

- `P_x χ_S = χ_S` if `S∩V_x=∅`, else `0`; hence `E'_{n'}(χ_S)=N(S)/n'^d`, where `N(S)=#{anchors x: V_x∩S≠∅}`.
- `Qχ_S=χ_S` iff `S∈Row(c)` (a union of straight length-2 paths), else `0`; on `S=π(T)∈Row(c)`, `T_c χ_S=E^c_n(χ_T)χ_S=N_c(T)/n^d·χ_S`.
- On mean-zero modes, H2 is diagonal: `p_S/C_A + t_S/C_B ≤ e_S`, with `p_S=1_{S∉Row(c)}`, `t_S=1_{S∈Row(c)}N_c(T)/n^d`, `e_S=N(S)/n'^d`.
- Gauge-invariant functions are exactly the span of cycle subsets `S` (even degree at every vertex); full space allows all `S≠∅`. `C_A^{min}` is `1/min_{nonrow} e_S` (unconstrained if none), `C_B^{min}=max_{row} t_S/e_S`.

This matches v7 `E_m=(1/m^d)Σ_x E|f−P_x f|²`; the `1/n'^d` denominator is why the prior report `1/4` scaling and a prior report `1/8`-anchor average are wrong.

### 1.2 Exact finite evaluation (`PROVED`)

- **1D `4→2`:** cycles are `∅,{0,1,2,3}`; both are c-measurable, so `P=0` on `A'`; `e_{15}=2`, `t_{15}=2` give `C_B^{min}=1`; single link `S={0}` has `e=1,p=1,t=0` so full `C_A^{min}=1`. Lean proves the full/invariant frontier equivalence and exact values; Python builds the 16-state operators explicitly.
- **2D `4×2`:** `λ_S≥1` for every nonempty `S` because each link lies in `n'^2=4` cubes; row modes are 16 checks `N(π(T))≥4N_c(T)`, all verified exhaustively along with all 65,536 Walsh subsets. Both sharpnesses realized (witnesses in §0). This independently reproduces a prior report (corrected full `C_A^{min}=1`).
- **3D `2^3`:** `n'=2` equals the torus side, so every cube contains all 24 links and every nonempty `S` has `N(S)=8,e=1`; row dim 3 all cycles; frontier `(1,1)`. Exact cycle-basis enumeration confirms count 131,071 nonzero.
- **4D `β_W=0`:** slab decomposition of `B∪(B+e_0)∪(B+e_1)` gives `n'^4+2n'^3=n'^3(n'+2)` anchors (for legal torus `M≥n'+1`, verified `M=2n'` for `n'≤8`); minimal invariant non-row mode is a single plaquette, so `e_min=(n'+2)/n'`, `C_A^{min}=n'/(n'+2)<1`, while a single fine link has `e=1` and `S∉Row(c)`, forcing full-space `C_A≥1`; `L'≥I` on full space and `C_B=1` from the holonomy. This is the exact 4D β_W=0 actual-Wilson-product-Haar separation; `β_W>0` remains `OPEN`.

---

## 2. Red-team audit, errata, and limits

- **a prior report erratum (confirmed):** `exact_1d_compression.py` scaled fine `L'` by `1/4` instead of v7 `1/n'=1/2`; correct 1D `4→2` values are `E'(hol)=2`, `E^c(hol)=2`, `T_c(hol)=2`; invariant frontier `(unconstrained,1)`, full `(1,1)`; `S(1,1)` holds on both. The qualitative full/invariant separation survives via full `C_A^{min}=1` vs invariant `C_A` unconstrained.
- **a prior report erratum (confirmed):** 2D Z2 `4×2→2×1`, `β=0` single-link `E'=4/4=1` (not `1/2`); full `C_A^{min}=1` (not `2`), equal to the invariant value; the 2D tiny toy is **not** a full-vs-invariant separation witness. Genuine β=0 separation is 1D and 4D.
- **a prior report positive-β result:** its numerical β table is not replaced, but for rational `m=tanhβ∈{1/2,4/5,9/10}` we supply exact fractions with `C_A^{full}>1` and `Qχ_e=0` verified exactly; invariant frontier at β>0 remains numerical in the prior report, not claimed exact here.
- **a prior report 1D toron-weight lemma:** `S=0` checked only on 9 rational weight pairs, not a symbolic proof; consistent with the structural argument that 1D toron weights are c-measurable and `M_x=P_T` there. No claim extends to 2D/4D.
- **Audit (`audit.py`, `axiom_audit.txt`):** our Lean file has `banned_hits=[]`, `imports=["import Init"]`, compile log no errors/`sorryAx`; inherited public tree scan finds 101 `.lean` files under `the public repository/lean/YM` and only the 3 declared placeholders in `the legacy Target.lean module` (2) and `ChallengeV02/YMChallengeV02.lean` (1). No the public repository edits made.
- **Scope:** all 4D β_W=0 statements are actual Wilson product-Haar endpoint results; all 2D/3D and positive-β toy statements are finite/testbed algebra. Actual 4D SU(2) Wilson β>0 H2/BL/X_avg/H1 and the mass gap remain `OPEN`.

---

## 3. Consumer bridge and reproduction

- **Consumers:** C15 chief a prior report can use `GaugeCompressionCore.lean` + `diag_frontier_11` as the axiom-clean rational core and `certificate_core.json`/`certificate_extra.json` as exact tables/witnesses; B1/B2 and E-threads get bitmask witnesses and exact positive-β rational bounds; integrator a prior report gets compile/audit logs.
- **Reproduce:**
  `cd the working archive && python3 certify_core.py && python3 certify_extra.py && python3 audit.py`
  `cd ../../lean && lake env lean ../GaugeCompressionCore.lean`
- **Files submitted public-only via `the submission tool --wave the current campaign --slot this report`** (integ early; the public repository untouched).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
