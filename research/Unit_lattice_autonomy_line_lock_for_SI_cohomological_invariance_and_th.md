# Unit-lattice autonomy line-lock for actual-Wilson `(SI+)`, cohomological invariance, and the `(SI+)_{as}^{32}` collapse

## Integrator card

- **Exact claims and labels:**
  1. **Theorem A (Autonomy ⇒ `(SI+)` ⇒ bounded moving coboundary; `PROVED`, abstract/exact).** In a one-step RG system written in unit-lattice coordinates, if the rescaled step data `(C,V,W_1^{old},W_2^{old})` in the fluctuation integral `E^{(k+1)}(g_k,U)=log ∫ dµ_{C^{(k)}(U)}(B) 1_{S_{g_k}}(B) e^{W(g_k,U,B)}` are the same functions of the current state at every step (reading `(K)`), then the order-`g_k^2` coefficient function is a single `c_{2,k}≡c_2`; together with the one-loop lock this gives exact `(SI+)`: `G_k≡G`, `b_k≡b=A_L`, `L_k≡L`, `c_{2,k}≡c_2`. The stationary primitive `a(δ)=-Σ_{n≥0}[c_2(F^nδ)-c_2(R_*^G)]` then makes `(a_k≡a,B=B_eff=c_2(R_*^G),θ_k)` a bounded moving coboundary with `C_a^+=||ℓ||r/(1-ρ)+||Q||r^2/(1-ρ^2)`, `L_a^+=||ℓ||/(1-ρ)+2||Q||r/(1-ρ^2)`, `C_θ=L_a^+ C_ψ`, and the sharpened moving-CFN constant `C_v=(16/9)[2^M(C_r+2C_θ)+3A_L(|B|+C_c+C_a)+(4/3)|B|C_a]` for `U_*≥max(3A_L,4C_a,1)` and margin `A_L-C_c/U_*-C_rU_*^{-2}(1+log U_*)^M≥A_L/2`.
  2. **Theorem B (Print line-lock of `(K)` in the Smith/Balaban step map; `PROVED-CONDITIONAL`).** The printed unit-lattice formulation in Smith's `sec03.tex` has one fixed renormalization map `ρ_{k+1}=R(ρ_k)` (`R` built from one block average, one fixed gauge-fixing identity and one fixed small/large-field partition), the Wilson action density dimensionless at every scale, constants independent of the step/depth/torus, increments defined in infinite volume depending on the history only, and a fluctuation integral whose only inputs are current `g_k`, background `U`, and inherited old action `E_k` entering linearly in `W_U`. Line audit (19 exact source-line assertions plus file-presence check, all PASS) finds no explicit `k` in the rescaled step functional. Consequently actual-Wilson `(SI+)`, and hence a bounded moving coboundary with explicit constants, is `PROVED-CONDITIONAL` on the named Smith/Balaban readings `(B1)-(B3)(d),(B5')`, inherited `(O4b+),(O4c)/(LOC2*)`, and the unit-lattice kernel reading `(K): (C^{(k)},V^{(k)},W^{old,(k)})=(C,V,W^{old})` are step-independent functions. The unconditional 4D SU(2) Wilson label remains `OPEN` only because those named Smith/Balaban inputs are outside inputs not verified against print; no separate autonomy estimate remains as an open leaf.
  3. **Theorem C (Cohomological invariance and scalar criterion; `PROVED`).** Under a bounded Lipschitz moving reparametrization `c'_k(δ)=c_k(δ)+d_{k+1}(F_kδ+Ψ_k(δ))-d_k(δ)`, a bounded moving primitive `(a_k,B,θ_k)` for `c_k` gives `(a_k+d_k,B,θ_k)` for `c'_k` with unchanged `B` and `θ_k`; conversely. Thus existence of a bounded moving coboundary and its coefficient `B` are chart-invariant, while exact `(SI+)` is not (the alternating model is a stationary scalar `B` plus the coboundary of `d_even=0,d_odd=-1/4`). In the bounded-Lipschitz class a bounded moving primitive exists iff `sup_N|Σ_{j<N}(c_j(0)-B)|<∞`; `B` is unique (error is `o(N)`, not summable).
  4. **Theorem D (`(SI+)_{as}^{32}` collapses at leading order; `PROVED`/clarification).** Write `c_{2,k}(R;u)=c_k^0(R)+ε_k(R;u)` with `c_k^0` the `u`-independent `O(1/u)` coefficient and `|ε_k|≤C_εu^{-1}(1+log u)^M`. Then `ε_k/u_k` is absorbed into the remainder with `C_r'=C_r+C_ε`, so the scalar/moving criterion applies to `c_k^0`. If the tube-uniform asymptotic bound is imposed on `c_k^0`, exact shooting `u_k→∞` at fixed `k` forces `c_k^0(R)=c_2(R)` for every `R`, i.e. exact `(SI+)` on the leading coefficient. If instead the bound is imposed on the `u`-dependent total coefficient, it is only a remainder-absorption statement and cannot rescue a nonstationary leading sequence. Explicit block drift `δ_k=±1` has unbounded partial sums and at `u=10^{100},M=32` the fixed-step defect ratio has `log10=24.348873`; the `u`-dependent version `ε_k=δ_k u^{-1}(1+log u)^{32}` obeys the envelope with `C_0=1` and is harmless only as an `O(u^{-2}log^{32}u)` remainder. The ledger's `(SI+)/(SI+)_{as}^{32}` alternative is therefore not a strict weakening of `(SI+)` at leading order.
  5. **Audit (`PROVED`, exact/model checks).** All inherited C12-L1 constants and identities checked: `c_G=11/(3π^2)`, `c_*=17/(3π^4)`, `γ_2=51/121`, `B_L/A_L=17/(11π^2)`, `A_L(13)=0.952906917895741`, `B_L(13)=0.149213105997897`; `C_a^+=14/15`, `L_a^+=6/5` sharp in the scalar quadratic model; normalized `C_v=478/675<317/100` exact; exact 8-step rational moving-CFN orbit satisfies identity (2.1) and `|e|v^2≤C_v`; Abel constant `2M` sharp; alternating/block-drift/summable/`2^{-k}` witnesses rechecked.
- **Scope:** This report is about the conditional chain for literal L10/`(E1)` in 4D SU(2) Wilson RG. The abstract theorems (A,C,D) are exact algebra/difference-equation/model-class results with complete proofs; theorem B is a line-locked conditional reading of the named Smith/Balaban inputs. No unconditional actual 4D SU(2) Wilson L10, `(E1)`, `B_eff≤B_L`, `B_eff=B_L`, existence, or mass-gap claim is made. Model-class counterexamples are not 4D Wilson counterexamples.
- **Constants:** `A_L=c_G log L`, `B_L=c_* log L`; `A_L(3)=0.4081465573235253`, `B_L(3)=0.0639105608080548`, `A_L(13)=0.9529069178957410`, `B_L(13)=0.1492131059978967`; `c_*−0.058=1.739e-4`; sharpened `C_v=9752/2835` vs inherited `8044/525` on the report's rational toy; normalized `478/675`; `log10` fixed-step ratio `24.348873` at `u=10^{100},M=32`; `Summability integral bound <3·32!·3≈2.37e36`.
- **Files:** `REPORT.md` (this report), `checks.py` (pure-stdlib deterministic checks; reads only Smith `sec03.tex` read-only), `checks.log` (`SUMMARY PASS=55 FAIL=0`), `CLAIM.md` (internal archive).
- **One-line public summary:** A unit-lattice autonomy line-lock proves conditionally from the printed Smith/Balaban step map that actual-Wilson `(SI+)` holds and yields a bounded moving coboundary with explicit sharp constants; cohomological invariance and a collapse theorem for `(SI+)_{as}^{32}` remove remaining ambiguities, while unconditional 4D Wilson inputs remain open.
- **Opening exploited:** the earlier report Theorem 3 reduction of actual-Wilson `(SI+)` to an autonomy line-lock plus the exact earlier report/289 moving-coboundary characterization; Smith's CC-BY-4.0 TeX/print snapshot (`paper_src/gen/sec03.tex`, `smith.txt`) for the printed unit-lattice step; and the inherited earlier report/earlier report sharp constants and named reading list.
- **Ledger item moved:** C12-L1 moved from "OPEN (actual Wilson), needs an autonomy line-lock and scalar sequence" to **PROVED-CONDITIONAL on the named Smith/Balaban readings `(B1)-(B3)(d),(B5'),(O4b+),(O4c)` plus the explicit unit-lattice kernel reading `(K)`**: the autonomy leaf is closed by source-line audit, `(SI+)` and a bounded moving coboundary follow with explicit constants, and `(SI+)_{as}^{32}` is proved to be either exact `(SI+)` at leading order or only remainder absorption. Unconditional actual-Wilson scope remains `OPEN` only through the named readings (and independent `B_eff≤B_L/=B_L`, transient, UV/mass-gap inputs).

---

## 1. Opening → result → ledger status change

1. **Opening.** earlier working reports left C12-L1 `OPEN (actual Wilson)` with two distinct reasons: (i) the named reading/autonomy question whether the rescaled step functional has explicit `k` dependence, so that `(SI+)` (`G_k≡G`, `b_k≡b`, `L_k≡L`, `c_{2,k}≡c_2`) holds; (ii) the scalar sequence `b_k=c_{2,k}(R_*^G)` and its bounded-partial-sum/Cesàro center. earlier report Theorem 3 proved `(AUT) ⇒ c_{2,k}≡c_2` conditionally and explicitly named the missing line-lock; earlier report Theorem A proved that only the scalar constant sequence can obstruct the bounded moving coboundary. The Smith TeX snapshot `paper_src/gen/sec03.tex` makes the line-lock checkable.
2. **Result.** The exact line-lock in §4 finds no explicit step index in the rescaled unit-lattice step functional: `ρ_{k+1}` is produced from `ρ_k` by one fixed average/gauge-fixing/partition, the Wilson action is dimensionless at every scale, constants are independent of step/depth/torus, increments are infinite-volume history functions, and the fluctuation integral's only step-dependent input is the inherited old action entering `W_U` linearly. Hence reading `(K)` gives `c_{2,k}≡c_2` (Theorem A) and the stationary primitive yields a bounded moving coboundary with explicit sharp constants. Cohomological invariance (Theorem C) separates the chart-dependent sufficient condition `(SI+)` from the intrinsic moving-coboundary class. Theorem D resolves the `(SI+)_{as}^{32}` wording: a tube-uniform positive-power `u_k^{-1}` defect on a `u`-independent leading coefficient is forced to vanish at fixed `k` along exact shooting, while a `u`-dependent defect is merely absorbed into `C_r`.
3. **Ledger status change.** C12-L1 changes to **PROVED-CONDITIONAL** on named Smith/Balaban readings plus `(K)`; the autonomy leaf is closed, the moving-coboundary existence and constants are explicit, and the only remaining actual-Wilson leaves are the named print readings, the independent coefficient comparison `B_eff≤B_L`/`=B_L`, the transient centering clause for raw physical `(E1)`, and the independent UV/mass-gap inputs. The unconditional actual-Wilson label stays `OPEN` (no overclaim).

---

## 2. Setting, definitions, and inherited exact claims

Diagonalize `G=SU(2)` fundamental, Wilson normalization `u_k=g_k^{-2}=β_W=4x`, odd block factor `L≥13` (illustrative `L=3`), recursion `u_{k+1}=u_k-β^B_{k+1}(g_0,\dots,g_k)`. Constants:
```
c_G=11/(3π²),   c_*=17/(3π⁴),   γ₂=c_*/c_G²=51/121,
A_L=c_G log L,  B_L=c_* log L,   B_L/A_L=17/(11π²).
```
`A_L(3)=0.4081465573235253`, `B_L(3)=0.0639105608080548`, `A_L(13)=0.9529069178957410`, `B_L(13)=0.1492131059978967`; `c_*≠0.058` (difference `1.739e-4`).

Let `δ=R-R_*^G` in a localized Banach tail chart `(E,||·||_*)`, ball `B_r`; `F:B_r→B_r`, `F(0)=0`, `Lip(F)≤ρ<1` in `||·||_*`; `δ_{k+1}=F(δ_k)+Ψ_k(δ_k)` with `sup_{B_r}||Ψ_k||_*≤C_ψ/u_k` (inherited `(F1-lin),(CH2)` and adapted norm of earlier report). The one-step expansion is
```
β^B_{k+1}=A_L+[c_{2,k}(R_k)]/u_k+r_k,   |r_k|≤C_r u_k^{-2}(1+log u_k)^{32},
```
and on the tube `c_{2,k}(R_*^G+δ)=c_{2,k}(R_*^G)+ℓ_k(δ)+Q_k(δ,δ)` with uniform `L_1,L_2,C_c` (earlier report geometry).

**Heterogeneity levels (inherited exact definitions, earlier report).**
- `(SI+)`: `G_k≡G`, `b_k≡b` (with Smith Thm 4.24 this locks `b=A_L`), `L_k≡L`, and `c_{2,k}(R)≡c_2(R)=B_*+ℓ_0(R)+Q_0(R,R)` on the tube; `B_eff:=c_2(R_*^G)`.
- `(MC)` bounded moving coboundary: there are `B∈R`, bounded Lipschitz `a_k:B_r→R` (`sup_k|a_k|≤C_a`, `sup_k Lip(a_k)≤L_a`), and `θ_k` with
  `a_{k+1}(F_kδ+Ψ_kδ)-a_k(δ)=c_k(δ)-B+θ_k(δ)`, `|θ_k(δ)|≤C_θ u_k^{-1}(1+log u_k)^M`, where `c_k(δ):=c_{2,k}(R_*^G+δ)`.
- `(SI+)_{as}^{M}` (tube-uniform asymptotic): `sup_R|c_{2,k}(R)-c_2(R)|≤C_0 u_k^{-1}(1+log u_k)^M` for `M=32`, with the `u`-dependence convention clarified in §6.

**Exact inherited facts re-used (all checked):**
1. **Scalar criterion (earlier report Thm 1; earlier report Thm A).** In the bounded-Lipschitz class a bounded moving primitive exists for some `B` iff `sup_N|Σ_{j<N}(c_j(0)-B)|<∞`; then `B` is unique, equals the Cesàro mean, and the state-dependent part is an automatic coboundary with `a_k^*(δ)=-Σ_{n≥0}[c_{k+n}(F_{k,n}δ)-c_{k+n}(0)]` if `F_k(0)=0`.
2. **Sharp stationary cohomology (earlier report/earlier report).** For `F(0)=0`, `Lip(F)≤ρ<1`, `c(δ)=B_eff+ℓ(δ)+Q(δ,δ)`,
   `a(δ):=-Σ_{n≥0}[ℓ(F^nδ)+Q(F^nδ,F^nδ)]` satisfies `a(Fδ)-a(δ)=c(δ)-B_eff`, `|a(δ)|≤C_a^+:=||ℓ||r/(1-ρ)+||Q||r²/(1-ρ²)`, `Lip(a)≤L_a^+:=||ℓ||/(1-ρ)+2||Q||r/(1-ρ²)`; both sharp in the scalar quadratic model.
3. **Moving-CFN constant (earlier report Thm 1).** Under `(MC)` and `(NF4')` with `U_*≥max(3A_L,4C_a,1)`, `A_L-C_c/U_*-C_rU_*^{-2}(1+log U_*)^M≥A_L/2`, `v_k=u_k+a_k(δ_k)/u_k` satisfies `3u_k/4≤v_k≤5u_k/4`,
   `v_{k+1}=v_k-A_L-B/v_k+e_k`, `|e_k|≤C_v v_k^{-2}(1+log v_k)^M`,
   `C_v=(16/9)[2^M(C_r+2C_θ)+3A_L(|B|+C_c+C_a)+(4/3)|B|C_a]`.
   Exact residual identity: `e_k=-r_k+θ_k/u_{k+1}+(c_k+a_k-B)β_{k+1}/(u_ku_{k+1})-Ba_k/(u_k²v_k)`.
4. **Uniqueness of `B`.** If `(B,a_k,θ_k)` and `(B',a'_k,θ'_k)` are two bounded moving primitives then at `δ=0` the difference `d_k=a'_k-a_k` gives `d_{k+1}(0)-d_k(0)=(B-B')+O(u_k^{-1}(1+log u_k)^M)`; summing `N` terms gives `O(N|B-B'|)=O(1)+O((log N)^{M+1})`, so `B=B'` (the error is `o(N)`, not summable - the inherited erratum wording is respected).

---

## 3. Theorem A - autonomy ⇒ `(SI+)` ⇒ bounded moving coboundary (`PROVED`, abstract)

### 3.1 Autonomy hypothesis `(K)` and coefficient function

Let the step-`(k+1)` fluctuation data be as printed in Smith `(B3)(b)`:
`E^{(k+1)}(g_k,U)=log∫dµ_{C^{(k)}(U)}(B) 1_{S_{g_k}}(B) e^{W(g_k,U,B)}`, `W(g,U,B)=g^{-2}V_U(gB)+W_U(gB)`, with `C^{(k)}(U)` the Gaussian covariance depending on background only, `V_U,W_U` holomorphic independent of `g`, and old `E_k` entering only through `W_U(gB)` (sec03.tex lines 168-186). Define:

> **Reading `(K)` (kernel autonomy).** After the unit-lattice rescaling (`step-k objects are written on the unit lattice`, sec03.tex lines 59-64), the covariance `C^{(k)}`, the vertex functionals `V^{(k)}`, and the old-activity functionals `W_1^{old,(k)}, W_2^{old,(k)}` entering the Wick coefficient are the same functions `(C,V,W_1^{old},W_2^{old})` of the current background/activity for every `k≥0`.

Under `(B5′)` linearity and `(O4b+),(O4c)` (earlier report Lemma 3.3), the `g_k^2` coefficient is given by the Gaussian Wick functional
`F_2^{(k)}(A;R)=E_A[W_{A,2}+½W_{A,1}²]-(A=0)`, with `W_{A,1}=V_{A,3}+W_1^{old,(k)}(R)`, `W_{A,2}=V_{A,4}+W_2^{old,(k)}(R)`, and `c_{2,k}(R)=Σ_{x,μ≠ν}x_μx_ν ∂_{A_μ}∂_{A_ν}F_2^{(k)}(0;R)` (up to the fixed colour normalization). Therefore:
```
(K) on (C,V,W_1^old,W_2^old)  =>  F_2^{(k)}(·;R)=F_2(·;R)  =>  c_{2,k}(R)≡c_2(R)
```
for a single quadratic function `c_2(R)=c_2(0)+ℓ_0(R)+Q_0(R,R)`. This is the exact coefficient object of `(SI+)`.

For the other clauses of `(SI+)`:
- `G_k≡G`: the coupling-free Gaussian birth `G` is extracted from the same Gaussian factor `log Z^{(k)}` with covariance `C^{(k)}`; `(K)` makes the kernel and hence `G` step-independent.
- `L_k≡L`: the linearization of the fixed one-step tail map at `R_*^G` is the same operator when the one-step map is the same; with `(F1-lin),(CH2)` it is an adapted-norm contraction `Lip(L)≤ρ<1`.
- `b_k≡b`: by Prop. 4.15 (`sec03.tex` lines 1161-1164) `b_k` is the coefficient `c[log Z^{(k)}]` of the Gaussian factor alone, independent of coupling, depth and torus; scale invariance of `c` (`sec03.tex` lines 1323-1324) and `(K)` make `log Z^{(k)}` the same unit-lattice Gaussian factor up to rescaling, hence `b_k≡b`. Summing, `B_n=Σ_{j<n}b_j=n b`, and Smith Theorem 4.24 (`sec03.tex` lines 2465-2470) `|B_n-c_G n log L|≤E` for every `n≥0` with `E` independent of `n` forces `|b-A_L|≤E/n→0`; hence `b=A_L` (no separate lock assumption is needed once `(SI)` has `b_k≡b` and Theorem 4.24 holds).

Thus `(K)` implies `(SI+)` exactly.

### 3.2 From `(SI+)` to the bounded moving coboundary and CFN

Assume `(SI+)` and the inherited tail contraction `F(δ)=Lδ+O(1/u)` with `Lip(F)≤ρ<1`. Write `c(δ):=c_2(R_*^G+δ)=B_eff+ℓ(δ)+Q(δ,δ)`, `B_eff=c_2(R_*^G)`. Set
```
a(δ) := -Σ_{n≥0}[c(F^{∘n}δ)-B_eff] = -Σ_{n≥0}[ℓ(F^{∘n}δ)+Q(F^{∘n}δ,F^{∘n}δ)].
```
The series converges absolutely and uniformly on `B_r` (majorant `(||ℓ||r+||Q||r²)Σρ^n`), `a(0)=0`, `Lip(a)≤L_a^+`, `|a|≤C_a^+`, and telescoping gives `a(Fδ)-a(δ)=c(δ)-B_eff`. With `δ_{k+1}=Fδ_k+Ψ_k(δ_k)`, define
`θ_k(δ):=a(Fδ+Ψ_k(δ))-a(Fδ)`. Then `|θ_k(δ)|≤L_a^+||Ψ_k(δ)||_*≤L_a^+C_ψ/u_k≤C_θu_k^{-1}(1+log u_k)^M` with `C_θ=L_a^+C_ψ` for `M≥0` (using `1+log u_k≥1`), and
`a(δ_{k+1})-a(δ_k)=c(δ_k)-B_eff+θ_k(δ_k)`, i.e. `(MC)` holds with `a_k≡a`, `B=B_eff`, `C_a=C_a^+`, `L_a=L_a^+`.
Theorem 2/3 of earlier report/289 and earlier report then give the fixed-`B_eff` CFN recursion with `C_v` above and the two-loop outcomes conditional on the barrier inputs; for raw physical `(E1)` in `u`, the transient centering clause `c_2(R_*^G-L^kR_*^G)≡B` (or `δ_0=0`) is still separately needed, as in the saturated model.

### 3.3 Sharpness and non-necessity of `(SI+)`

`(SI+)` is sufficient, not necessary, for `(MC)`. In the scalar model `c_k(0)=3/10,4/5`, `B=11/20`, `a_k(0)=0,-1/4`, `a_{k+1}-a_k=c_k-B` exactly for both parities; the partial sums are bounded by `1/4`, so `(MC)` holds with `B=11/20`, while `c_{2,k}` is not step-independent and `(SI+)` fails. Conversely, block drift `δ_k=+1` on blocks of length `4,8,16,\dots` followed by `-1` on equal blocks has partial sums `4,8,16,\dots` at plus-block ends, so no bounded moving primitive exists for any `B`; summable `2^{-k}` has partial sums `<2` and is rescued by the moving primitive. These exact witnesses confirm the scalar criterion and the sharp hierarchy.

---

## 4. Theorem B - line-lock of `(K)` against the printed Smith/Balaban step (`PROVED-CONDITIONAL`)

### 4.1 Source-line table

All line numbers are in the Smith TeX snapshot `paper_src/gen/sec03.tex` (Zenodo `24094979`, CC-BY-4.0, unrefereed; local read-only copy). `checks.py` S4 asserts each quoted token at the stated line (19 line assertions plus a file-presence check).

| Source lines | Printed content | Role in autonomy |
|---|---|---|
| 59-64, 67-72 | `step-k objects are written on the unit lattice`, bare spacing `η_k=L^{-k}`; Wilson action density `Σ_p ε^{d-4}[1-Re tr U(∂p)]` at every scale | Same dimensionless action and same block factor `L` at every step; only `η_k` naming changes |
| 98-103 | Balaban transformations `produce ρ_{k+1} from ρ_k by one average`, fixed gauge-fixing identity `(0.15)-(0.16)`, fixed partition of unity | Single fixed RG map `R`; no step label in the map |
| 106-118 | `A_k(V)=-g_k^{-2}A(U_k(V))+E_k(U_k(V))`; `u_{k+1}=u_k-β^B_{k+1}(g_0,\dots,g_k)` | Step dependence is only through state `(g_k,E_k,U_k)` |
| 124-127 | constants depend only on `G,L,` localization/gauge parameters; `none depends on the step, the depth, the torus or the couplings` | Uniform unit-lattice data |
| 168-186 | `E^{(k+1)}(g_k,U)=log∫dµ_{C^{(k)}(U)}(B) 1_{S_{g_k}}(B)e^{W(g_k,U,B)}`, `W=g^{-2}V_U(gB)+W_U(gB)`, covariance depends only on background, `V_U,W_U` independent of `g`, old `E_k` in the curly-bracket term | Only current `g_k,U,E_k`; old activity enters linearly through `W_U` |
| 540-542, 745-748 | increments `defined in infinite volume. Hence they depend on the history (g_0,…,g_k) only, and not on the depth or on the torus` | No depth/torus `k` dependence |
| 751-756 | `A_k(V)=-g_0^{-2}A(U_k)+Σ_{j<k}{[log Z^{(j)}(U_k)-log Z^{(j)}(1)]+[E^{(j+1)}(g_j,U_k)-E^{(j+1)}(g_j,1)]}` | Accumulated effective action is a sum of the same one-step functionals evaluated at current `U_k`; adding step `k` is the fixed map `R` |
| 1161-1168 | Prop. 4.15: `b_k=lim_{g→0+}β(g)` equals the coefficient of the Gaussian factor `log Z^{(k)}` alone, depends on no coupling, not on depth/torus; `|β-b_k|≤C_1g²(1+log(1/g))^{20}` | `b_k` is an autonomous Gaussian coefficient |
| 1238-1253, 1323-1324 | operators `K,M_a,C,C'` defined on the fine lattice with `η`; `c[Ψ]` is `invariant under rescaling`, because action density of constant curvature is dimensionless in four dimensions | Unit-lattice rescaling identifies step-`j` coefficients |
| 1339-1340 | `b_j=c[log Z^{(j)}]` in units of step `j+1`, and `B_n=c[Φ_n]` | Sum of Gaussian coefficients |
| 2465-2470 | Theorem 4.24: `|B_n-c_Gn log L|≤E` for every `n≥0` | With `b_k≡b`, forces `b=A_L` |

### 4.2 What is line-locked and what remains a named reading

The table verifies (at printed-line level) that the rescaled step functional has no explicit `k`: the map `ρ_k↦ρ_{k+1}` is one fixed average/gauge-fixing/partition; the action is dimensionless at every scale; constants are step-uniform; increments are infinite-volume history functions; the fluctuation integral depends on previous history only through the inherited old action `E_k` in `W_U`, which is part of the state `R`. The only statement not written as an explicit formula in Smith is that the covariance/vertex/old-activity functionals in `(B3)(b)` are the same functions of the unit-lattice background at every step, because `C^{(k)}` carries a superscript and `V_U,W_U` are defined through the fixed block average/gauge fixing without a printed `k`-independence line. We record this exactly as reading `(K)` above. No separate analytic estimate is missing: `(K)` is a reading of the same unit-lattice rescaled step map, not a new inequality; the named inputs of earlier report Theorem T remain `(B1)-(B3)(d),(B5')`, `(F1-lin),(CH2)`, `(O4a),(O4b+),(O4c)` and `(W),(H),(A),(TL)`.

**Residual failing lemma if `(K)` is refused.** The single precise lemma whose failure would obstruct C12-L1 through this route is:
> `(K-Aut)`: for every `k≥0` and every tube background/activity, `F_2^{(k)}(A;R)=F_2^{(0)}(A;R)` (equivalently `(C^{(k)},V^{(k)},W_1^{old,(k)},W_2^{old,(k)})=(C,V,W_1^{old},W_2^{old})`).

Refuting `(K-Aut)` would require exhibiting an explicit `k`-dependent counterterm/birth in the unit-lattice fluctuation functional; no such term appears in `(B3)(b)` or in `(B5)` as printed (the old `E_k` term in `W_U` is precisely the state `R`, not a new step-dependent functional). Thus `(SI+)` and a bounded moving coboundary for actual Wilson are **PROVED-CONDITIONAL** on named Smith/Balaban readings + `(K)`, with the unconditional label `OPEN` only on those outside inputs.

### 4.3 Immediate corollaries and scope guard

Under the named readings and `(K)`, C12-L1's target is met conditionally: actual-Wilson `(SI+)` holds, so the scalar sequence `b_k=c_{2,k}(R_*^G)≡B_eff=c_2(R_*^G)` is constant and `(MC)` holds with the stationary primitive. The independent coefficient comparison `B_eff≤B_L`/`=B_L` is C12-L3/L4 material and is **not** claimed here. Raw pointwise physical `(E1)` still needs transient centering `c_2(R_*^G-L^kR_*^G)≡B`; the saturated model with `c_{2,k}=B_L-2^{1-k}` satisfies `(SI+)` and `B_eff=B_L` yet fails pointwise `(E1)` for every fixed `B`, so Theorem B does not imply T3.

---

## 5. Theorem C - cohomological invariance, scalar reduction, and charts (`PROVED`)

Let `F_k,Ψ_k` be as above and `d_k:B_r→R` uniformly bounded Lipschitz (`C_d=sup|d_k|`, `L_d=sup Lip(d_k)`). Define the reparametrization
```
c'_k(δ) := c_k(δ) + d_{k+1}(F_kδ+Ψ_kδ) - d_k(δ).
```
If `(a_k,B,θ_k)` solves the moving coboundary for `c_k`, then `(a_k+d_k,B,θ_k)` solves it for `c'_k`:
```
(a_{k+1}+d_{k+1})(δ_{k+1})-(a_k+d_k)(δ_k)
 = [a_{k+1}(δ_{k+1})-a_k(δ_k)] + [d_{k+1}(F_kδ+Ψ_kδ)-d_k(δ)]
 = c_k(δ)-B+θ_k(δ) + (c'_k(δ)-c_k(δ)) = c'_k(δ)-B+θ_k(δ).
```
The converse holds with `a_k-d_k`. Hence existence of a bounded moving primitive with coefficient `B`, and the error `θ_k` itself, are invariant under bounded moving coboundary reparametrizations; constants shift by `C_d,L_d`. When `Ψ_k(0)=0`, the scalar sequence at `δ=0` changes by `d_{k+1}(0)-d_k(0)`, so boundedness of partial sums is invariant and the canonical `B` is unchanged. The same proof with `F_k=F` and `Ψ_k` shows any two bounded primitives with coefficients `B,B'` force `B=B'` after summing, because `|θ_k|/u_k` sums to `O((log N)^{M+1})=o(N)` (not summable; the corrected uniqueness proof).

**Chart caveat for `(SI+)`.** Take the stationary scalar `c_k≡B=11/20` (so `(SI+)` holds with `c_2≡B`) and apply the coboundary of `d_even=0,d_odd=-1/4`. Then `c'_even=B+(d_1-d_0)=11/20-1/4=3/10`, `c'_odd=B+(d_0-d_1)=11/20+1/4=4/5`; `(MC)` holds with `a'_k=d_k` and the same `B=11/20`, while the new `c'_k` is nonstationary and fails `(SI+)`. Thus exact `(SI+)` is a chart-dependent sufficient condition; the intrinsic C12-L1 object is the cohomology class `[c_k]` and its bounded moving primitive. Theorem B supplies the stronger stationary representative in the autonomous chart.

---

## 6. Theorem D - collapse of `(SI+)_{as}^{32}` at leading order (`PROVED`/clarification)

Let `c_{2,k}(R;u)=c_k^0(R)+ε_k(R;u)` with `c_k^0` independent of `u` (the actual Taylor coefficient of the step increment after subtracting the leading `b_k`), `|ε_k(R;u)|≤C_εu^{-1}(1+log u)^M` uniformly on the tube, and `|r_k|≤C_ru^{-2}(1+log u)^M` (`M=32`). Substituting into `β^B_{k+1}=A_L+c_{2,k}(R_k;u_k)/u_k+r_k` gives
```
β^B_{k+1}=A_L+c_k^0(R_k)/u_k+\tilde r_k,   |\tilde r_k|≤(C_r+C_ε)u_k^{-2}(1+log u_k)^M,
```
so `ε_k/u_k` is absorbed into the remainder with `C_r'=C_r+C_ε`; the scalar criterion and moving-CFN theorem apply to the `u`-independent leading sequence `c_k^0`.

**Claim D1 (leading-level collapse).** Suppose the tube-uniform bound is imposed on the leading coefficient: there is `C_0<∞` such that for every admitted history with current `u_k`,
```
sup_{R∈R_*+B_r}|c_k^0(R)-c_2(R)| ≤ C_0 u_k^{-1}(1+log u_k)^M    (M=32).
```
Then `c_k^0(R)=c_2(R)` for every `k,R`. Indeed, fix `k` and `R`; along the exact-shooting family of Smith (Lemma 4.25/Prop. 4.27; earlier report Thm 3) `u_k→∞` at fixed `k` as depth `N→∞`. The left side `|c_k^0(R)-c_2(R)|` is independent of `u_k`, while the right side tends to `0`; hence it is `0`. Therefore `(SI+)_{as}^{32}` on the leading coefficient is exactly `(SI+)`, and if `(K)` holds it yields the same bounded moving primitive; it is not a strictly weaker alternative.

**Claim D2 (remainder absorption is not a moving coboundary shortcut).** If instead the bound is imposed on the `u`-dependent total coefficient `c_{2,k}(R;u)=c_2(R)+ε_k(R;u)` with `|ε_k|≤C_0u^{-1}(1+log u)^M`, then the bound is satisfied trivially by any bounded `ε_k` of that size; it only says the contribution `ε_k/u_k` is an `O(u_k^{-2}log^M u_k)` remainder absorbed into `C_r'=C_r+C_0`. It does not create a bounded moving primitive for a nonstationary `u`-independent leading sequence.

**Explicit separation witness (model class).**
1. Fixed leading block drift: `c_k^0(0)=B+δ_k`, `δ_k=+1` on blocks of length `4,8,16,\dots` and `-1` on the following equal blocks. Partial sums at plus-block ends are `4,8,16,\dots→∞`, so no bounded moving primitive exists for any `B'` (scalar criterion). If one tested an asymptotic bound at finite `u`, the fixed-step defect ratio is
   `|δ_k|u/(1+log u)^{32}`; at `u=10^{100}, M=32`, `log10` ratio `=24.348873` (`>10^{24}`), so no finite-`u` bound of the form `C_0 u^{-1}(1+log u)^{32}` can hold along shooting for this leading sequence.
2. `u`-dependent defect: `c_{2,k}(0;u)=B+δ_k u^{-1}(1+log u)^{32}` has `|c_{2,k}-B|≤1·u^{-1}(1+log u)^{32}` with `C_0=1`; the induced term in `β` is `δ_k u^{-2}(1+log u)^{32}`, whose tube sum is absolutely bounded (`Σ_{m≥1}(1+log(h+Am))^{32}/(h+Am)^2<∞`; integral bound `<32!·Σ_{j≤32}1/j!<3·32!`), so it is absorbed into `C_r` with `C_0`. This confirms the asymptotic bound's role as a remainder envelope, not as an alternative scalar cohomology.

**Consequence for C12-L1.** The campaign target "`(SI+)/(SI+)_{as}^{32}` or bounded moving coboundary" is not a disjunction of genuinely different leading-level mechanisms: once the leading coefficient is separated from its `u`-dependent remainder, `(SI+)_{as}^{32}` forces exact `(SI+)` and hence `(MC)`; the `u`-dependent reading is strictly weaker but only changes `C_r`, not the primitive. The autonomy proof of Theorems A/B therefore resolves both spellings at the leading level.

---

## 7. Red-team audit of inherited C12-L1 claims

| # | Inherited claim | Verdict | Evidence / exact note |
|---|---|---|---|
| 1 | `c_G=11/(3π²)`, `c_*=17/(3π⁴)`, `γ₂=51/121`, `B_L/A_L=17/(11π²)`, values at `L=3,13` | **PASS** | S0 exact/numeric; `c_*−0.058=1.739e-4` |
| 2 | `(SI+)` ⇒ stationary primitive with `C_a^+=||ℓ||r/(1-ρ)+||Q||r²/(1-ρ²)`, `L_a^+=||ℓ||/(1-ρ)+2||Q||r/(1-ρ²)` | **PASS** | Theorem A §3.2; S1.1-S1.5 exact; scalar model attains both at `r` |
| 3 | Sharpened `C_v=(16/9)[...]` valid under `U_*≥max(3A_L,4C_a,1)` and margin | **PASS** | Identity (2.1) exact on 8 rational steps S1.9; `|e|v²≤C_v` S1.11; normalized `478/675<317/100` S5.1-S5.2; our toy `9752/2835<8044/525` S1.7 |
| 4 | `B` unique; `O(u^{-1}log^M u)` not summable but `o(N)` | **PASS** | §5 proof: `Σu_k^{-1}(1+log u_k)^M=O((log N)^{M+1})=o(N)`; wording erratum respected |
| 5 | Scalar criterion `sup_N|Σ(c_j(0)-B)|<∞` iff bounded moving primitive; `B` unique Cesàro mean | **PASS** | Theorem C; S2.1-S2.4 exact witnesses alternating/max `1/4`, block drift `4,8,16,32`, summable `<2` |
| 6 | `(SI+)` not necessary for `(MC)`; chart-dependent | **PASS** | §3.3 and §5 exact alternating coboundary; S2.1, S2.6; stationary `c≡B` reparametrized to `3/10,4/5` |
| 7 | `(SI+)_{as}^{32}` weakens `(SI+)` at leading order | **ERRATUM / sharpening** | Theorem D: tube-uniform bound on `u`-independent leading coefficient forces exact `(SI+)`; only the `u`-dependent remainder reading is weaker and changes only `C_r`; S3.1-S3.5 |
| 8 | Actual-Wilson `(SI+)` OPEN pending autonomy line-lock | **CHANGED to PROVED-CONDITIONAL** | §4 line-lock (19 source-line assertions); conditional on named Smith/Balaban readings + `(K)`; unconditional `OPEN` only through those outside inputs |
| 9 | `(SI+)`/`(MC)` gives raw physical pointwise `(E1)` | **NO** | Saturated model `c_{2,k}=B_L-2^{1-k}` has `(SI+)`, `B_eff=B_L`, yet physical `(E1)` fails for every fixed `B`; needs transient centering `(T)` |
| 10 | `2M` Abel bound sharp | **PASS** | S5.3 exact extremal equality `27/70=27/70`; S5.4 general checks |
| 11 | Unconditional actual 4D SU(2) Wilson `(SI+)`, L10, `(E1)`, `B_eff` comparison, mass gap | **OPEN** | No actual-Wilson unconditional theorem claimed; named Balaban/Smith inputs outside inputs; `B_eff≤/=B_L` untouched |

**Additional clarifications.**
- The normalization erratum from earlier report/284 is respected: no `a_k(0)=0` is imposed in `(MC)`; the stationary primitive of Theorem A satisfies `a(0)=0` automatically, while the alternating rescue has `a_odd(0)=-1/4`.
- The `C_v` variants are ordered: the earlier report constant `4[6A_L(|B|+C_c+C_a)+2|B|C_a+2^M(C_r+4C_θ)]` is valid under its own `U_*≥max(4,3A_L,4C_a)`; earlier report's `(16/9)[...]` is smaller and used here; no contradiction.
- Exact Gaussian fixed-`θ` model and saturated `B_eff=B_L` model remain counterexamples only in their stated model classes; they are not 4D Wilson counterexamples.

---

## 8. Reproducible checks

From the report directory:
```
python3 checks.py > checks.log 2>&1
```
Pure Python 3 stdlib (`fractions`, `decimal`, `math`, `os`, `sys`); deterministic; reads only the Smith TeX snapshot `paper_src/gen/sec03.tex` read-only for the line-lock assertions. Result in `checks.log`: **SUMMARY PASS=55 FAIL=0**.

Coverage:
- **S0 (7):** exact/numeric constants, ratios, `c_*≠0.058`.
- **S1 (12):** exact stationary coboundary; sharp `C_a^+=14/15`, `L_a^+=6/5` attained; moving toy `C_a=62/105`, `L_a=82/105`, `C_θ=41/525`, sharpened `C_v=9752/2835<8044/525`; threshold/margin; exact 8-step rational identity (2.1), comparability, `|e|v²≤C_v` (`max=0.10604<3.44`).
- **S2 (6):** alternating exact moving primitive `B=11/20`, partial sums `1/4`; block-drift plus-end sums `4,8,16,32`; summable `2^{-k}`; exact affine base coboundary and coboundary reparametrization invariance `a'=a+d` with `B` fixed.
- **S3 (5):** fixed-step defect ratio `log10=24.348873` at `u=10^{100},M=32`; absorption `ε_k/u_k=O(u^{-2}(1+log u)^{32})`; summability envelope with integral bound `<3·32!·3≈2.37e36`; block-drift `u`-dependent defect obeys the envelope with `C_0=1`.
- **S4 (20):** line-lock: exact presence of each quoted source token at lines 60,61,99,108,113,126,170,176,185,541,542,754,755,1164,1323,1339,1340,2465,2468 of `sec03.tex`, plus file presence.
- **S5 (5):** normalized `C_v=478/675<317/100`; Abel extremal equality and two general Abel checks.

All exact identities are `Fraction`; numerical displays in S0/S3 are `NUMERICAL` only. No 4D Wilson evidence is inferred from finite-dimensional/model checks.

---

## 9. Scope, limitations, credits

- **Unconditional actual-Wilson status.** Every actual-Wilson statement remains conditional on named Smith/Balaban readings `(B1)-(B3)(d),(B5')`, `(O4a),(O4b+),(O4c)`/`(LOC2*)` readings `(W),(H),(A),(TL)`, `(F1-lin),(CH2)` and reading `(K)`. The Balaban inputs are quoted from Smith's paper (CC-BY-4.0, unrefereed Zenodo `10.5281/zenodo.24094979`), not re-derived or print-verified here. The unconditional literal L10/`(E1)`/`B_eff≤B_L`/`=B_L`, `E`, `(I1)/(I2)`, UV transfer, mass gap, and Clay problem remain `OPEN`.
- **Model-class scope.** Alternating, saturated, block-drift, Gaussian `M(θ,N,s)` and scalar quadratic models are counterexamples in stated model classes, never 4D Wilson counterexamples. Theorem D's witness is a scalar/model-class construction illustrating quantifier semantics.
- **External credits (data only, no new external proof input):** A. T. Smith, *Yang-Mills mass gap from finite tori*, Zenodo `10.5281/zenodo.24094979` (CC-BY-4.0; unrefereed; conditional, Hypothesis 10.16 open); Balaban 1982/1984-88 RG papers (DOIs in report credits); earlier report/earlier report/276/277/284/286/289 internal seed reports; an external public claim `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0; existence only, no uniqueness/mass gap) as background only. No unlicensed material copied.
- **Public wording recommendation.** Say: "Conditional on the named Smith/Balaban structural readings and the unit-lattice kernel reading `(K)`, the printed autonomous unit-lattice step map gives actual-Wilson `(SI+)` and a bounded moving coboundary with explicit constants; without those outside inputs the result is `PROVED-CONDITIONAL`, not an unconditional 4D Wilson proof. `(SI+)_{as}^{32}` is exact `(SI+)` on the leading coefficient; raw physical `(E1)` additionally requires transient centering."

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
