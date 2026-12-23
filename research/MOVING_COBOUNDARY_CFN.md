# Bounded-Moving-Coboundary Theorem and Moving-CFN for the Literal L10 Step-Homogeneity Problem

**Campaign:** Literal L10, `(E1)`, `(SI+)`, transient control, and CFN
**Labels:** abstract identities/theorems `PROVED`; actual-Wilson consequences `PROVED-CONDITIONAL`; finite models `COUNTEREXAMPLE`/`NUMERICAL`; actual-Wilson closure `OPEN`. No breakthrough/Clay claim.

## 0. Result summary

We isolate and solve the cohomological content of the `(SI+)` step-homogeneity gap without requiring either exact step-independence of the full coefficient functional `c_{2,k}` or a fixed state-space coordinate.

1. **Moving-CFN Theorem (`PROVED`, abstract difference equation; `PROVED-CONDITIONAL` for Wilson on named readings).** For step-dependent contractions `F_k` with `F_k(0)=0`, uniform `Lip(F_k)≤ρ<1`, perturbations `||Ψ_k||≤C_ψ/u_k`, and uniformly Lipschitz functionals `c_{2,k}`, replace `(SI+)` by a uniformly bounded moving coboundary `{a_k}` satisfying
   `c_{2,k}(δ) = B + a_{k+1}(F_kδ) − a_k(δ)` on the tube `B_r` and `k≥0`.
   Then `v_k := u_k + a_k(δ_k)/u_k` obeys the fixed-coefficient normal form
   `v_{k+1} = v_k − A_L − B/v_k + e_k`, `|e_k| ≤ C_e u_k^{-2}(1+log u_k)^M`, with explicit
   `C_e = C_r + L_a C_ψ + 3 A_L C_a + 2|B| C_a`,
   `C_a = sup_k sup_{B_r}|a_k|`, `L_a = sup_k Lip(a_k)`.
   All barrier consequences follow with the single coefficient `B`: `B≤B_L` forward containment, `B=B_L` two-sided pinning, `B>B_L` tuned-tube exit; the averaged coboundary bound and a transient estimate `|v_k−u_k|≤C_a/u_k` also hold. An asymptotic version `(AMC)` with defect `O(u_k^{-1}(1+log u_k)^M)` absorbs into `C_r`.

2. **Sharp scalar reduction (`PROVED`).** Under `F_k(0)=0` and uniform `Lip(c_{2,k})≤L_c`, existence of a bounded moving coboundary with coefficient `B` is equivalent to bounded scalar discrepancy at the common profile:
   `ε_k:=c_{2,k}(0)`, `S_N:=Σ_{j=0}^{N−1}(ε_j−B)`, `sup_N|S_N|≤M`.
   The explicit primitive is
   `w_k=S_k`, `δ^{(k,0)}=δ`, `δ^{(k,m+1)}=F_{k+m}(δ^{(k,m)})`,
   `ã_k(δ)=−Σ_{m≥0}[c_{2,k+m}(δ^{(k,m)})−ε_{k+m}]`, `a_k=w_k+ã_k`,
   with `C_a≤M+L_c r/(1−ρ)`, `L_a≤L_c/(1−ρ)`.
   The series converges geometrically; it is unique up to one global additive constant. Thus all state-dependent step dependence of `c_{2,k}` is cohomologically removable in a moving coordinate; the sole scalar obstruction is bounded discrepancy of `ε_k=c_{2,k}(0)` from slope `B`.

3. **Sharp examples and scope corrections (`PROVED`/model-class `COUNTEREXAMPLE`).**
   - **Alternating contractions:** for `F_0(δ)=δ/2`, `F_1(δ)=δ/4`, `c(δ)=B_*+ηδ`, no fixed linear `A(δ)` solves cancellation (`α=−2η` vs `α=−4η/3`), but the periodic moving primitive `a_0(δ)=−(12/7)ηδ`, `a_1(δ)=−(10/7)ηδ` satisfies the exact moving equation with `B=B_*`. Thus "fixed `F` is load-bearing" holds only for a time-independent coordinate, not for the moving-CFN normal form.
   - **Alternating `θ_k` model:** `c_{2,k}(R)=θ_k+NR+s` with `θ_even=0`, `θ_odd=1/2`, `N=1/4,s=1/20,R_*=1` gives `ε_even=3/10`, `ε_odd=4/5`; `B=11/20` yields `w_k∈{0,−1/4}`, `ã(δ)=−δ/2`, `a_k=w_k−δ/2`, `C_a=5/4`, `L_a=1/2`. The moving normal form holds with `B=11/20>B_L(13)=0.149213`, so this model is a moving-CFN exit example; fixed-origin CFN with `B=3/10` or `4/5` still fails.
   - **Three-regime positive log-log boundary:** `ε_k=(1+log(k+e))^{-α}` has unbounded partial sums for every `α>0`, so no bounded moving primitive exists. For `0<α<1`, weighted drift forces tube exit (physical containment fails); for `α≥1`, containment/pinning survives but every primitive grows like `k/(log k)^α→∞`, so any canceling moving coordinate leaves `|v_k−u_k|→∞` near terminal `u_N=h`. Bounded alternating `ε_k=(−1)^k` instead has bounded discrepancy and full moving-CFN.
   - **Saturated transient `B_eff=B_L`:** `R_{k+1}=R_k/2+1`, `R_0=0`, `c_2(R)=B_L−2+R`, `R_*=2` gives `c_{2,k}=B_L−2^{1−k}` all distinct, `a(δ)=−2δ`, `C_a≤4`. Moving-CFN pinning holds while literal fixed-`B` physical `(E1)` fails for every `B`; the exact transient sum is `Σ_{k<N}2^{1−k}=4(1−2^{−N})<4`, confirming sharp `4/h` (not `2/h`).

4. **Minimal local lemma and DAG.** `L_min^MC` = uniform local one-step expansion with `b_k≡A_L` and Lipschitz `c_{2,k}` + uniform contraction `F_k` / `O(1/u_k)` generation + moving-coboundary/scalar-discrepancy condition for `B` versus `B_L`; each clause is necessary in explicit model classes. It plugs into the existing Theorem T+/CFN consumer at the fixed-`B` normal-form node without cycles. Actual Wilson `(MC_B)`/`(SD_B)`, common profile contraction, named readings, coefficient `B` vs `B_L`, physical transient constancy, and mass gap remain `OPEN`.

## 1. Setting and constants

Pinned normalization: `G=SU(2)`, odd block factor `L≥13`, `u_k=g_k^{-2}=β_W`, `c_G=11/(3π²)`, `c_*=17/(3π⁴)`, `γ₂=51/121`, `A_L=c_G log L`, `B_L=c_* log L`, `B_L/A_L=17/(11π²)`. Numerically `A_L(3)=0.408146557323525`, `B_L(3)=0.0639105608080548`, `A_L(13)=0.952906917895741`, `B_L(13)=0.149213105997897`.

Local data: tail `δ_k=R_k−R_*∈B_r`, one-step expansion
`β^B_{k+1}=A_L+c_{2,k}(δ_k)/u_k+r_k`, `|r_k|≤C_r u_k^{-2}(1+log u_k)^M`, `u_{k+1}=u_k−β^B_{k+1}`,
and `δ_{k+1}=F_k(δ_k)+Ψ_k(δ_k)`, `Lip(F_k)≤ρ<1`, `F_k(0)=0`, `sup_{B_r}||Ψ_k||≤C_ψ/u_k`. Exact `(SI+)` is the special case `c_{2,k}≡c_2`, `F_k≡F`.

## 2. Moving-CFN proof identity

With `v_k=u_k+a_k(δ_k)/u_k`, `Δ_k=a_{k+1}(δ_{k+1})−a_{k+1}(F_kδ_k)`, `|Δ_k|≤L_a C_ψ/u_k`, and `(MC_B)`:
`e_k:=v_{k+1}−v_k+A_L+B/v_k = B(1/v_k−1/u_k)−r_k+Δ_k/u_k+a_{k+1}(δ_{k+1})(1/u_{k+1}−1/u_k)`.
On `u_k≥U_*` large (`u_k,v_k≥u_k/2`, `|u_k−u_{k+1}|≤3A_L/2`) each term is bounded by `u_k^{-2}` or `u_k^{-2}(1+log u_k)^M`, yielding `|e_k|≤C_e u_k^{-2}(1+log u_k)^M` with `C_e` above. Barrier comparison in `v`, plus `|u_k−v_k|≤2C_a/v_k`, gives containment/pinning/exit in physical `u`. Abel summation of `c_{2,k}(δ_k)−B=a_{k+1}(δ_{k+1})−a_k(δ_k)−Δ_k` gives the averaged bound `≤[3C_a+2L_a C_ψ/A_L]/U_*`.

## 3. Reproducible checks and credits

Pure-stdlib exact `Fraction` checks (122 PASS / 0 FAIL) verify: constants/relations; alternating-`F` moving primitive and exact residual bound `C_e=3` on 8 rational steps; alternating `θ_k` moving primitive (`C_a=5/4,L_a=1/2`) and residual bound `C_e=13/4`; general step-dependent quadratic telescoping and truncation tail; bounded vs unbounded scalar discrepancy; saturated transient exact sums and distinct coefficients; asymptotic defect absorption.

Inherited references and credits: Smith, *Construction of four-dimensional quantum Yang-Mills theory, with a conditional mass gap and a formal companion in Lean*, Zenodo 24094979 (CC-BY-4.0); Balaban 1982/1984-88 CMP DOIs `10.1007/BF01215753`, `BF01215223`, `BF01239022`, `BF01229381`, `BF01229380`; the external public October package `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0; existence-only comparator, no L10/gap input); Shoal `shoal/yang-mills-mass-gap` issues #8/#11 (verification context); Alpöge-Sussman (no licence; cite only, not copied). No external estimate is used as proof; all actual-Wilson closures remain `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
