# Compressing the actual-Wilson O4c/LOC2 chain: added-family discharge, complex-background operator localization, and exact constants

**Public report - principal theme.** We sharpen the conditional renormalization-group chain for the uniform-in-background second-background-derivative kernel `Π^{(2)}` of four-dimensional lattice gauge theory. Working from the current primary source (A. T. Smith, 9 November 2026), the previously missing old-birth "added-family" clause is discharged by Lemma 5.19 (with Lemma 4.5) modulo Bałaban's printed small-field theorem, with explicit Stage-1 and Stage-2 constants. The three remaining complex-background localization inputs - the local first variation of the background minimizer `(H)`, the covariance kernel/tree bounds `(W)`, and torus locality of base factors and minimizers `(TL)` - are derived from Smith's Lemma 4.11 (Lean-verified torus locality, explicit rate), Lemma 4.22 (operator bounds on the small-background class), and the quoted localized linearized-lift walk expansion. Together with a corrected rate split (`κ_B=κ/2+δ_pre`, `δ_pre=(1/2−2δ)κ`, using Bałaban's `δ=11/130<1/4`) and Cauchy-min on `D_{r0/4}`, this gives `(LOC2*)` and hence `(O4c)` with explicit constants:
```
|Π^{(2)}_{μν}(x)| ≤ C_5^{(2)} e^{-(δ_0/2)|x|_1},
C_5^{(2)} = (4A_0²+9A_0³)S² + (27A_0³+48A_0⁴)S⁴ + 375A_0⁵S⁶,   S = ((1+e^{-δ_0/2})/(1-e^{-δ_0/2}))^4,
M_2^{(2)} ≤ C_5^{(2)} · 8q(1+q)^4/(1−q)^6,   q=e^{-δ_0/2},
|Π^{(T_ℓ),2}_{μν}(x)−Π^{(2)}_{μν}(x)| ≤ C_V(η)e^{-ηℓ}   for every η<min(κ_0,δ_0/4), |x|_∞≤ℓ/4.
```
All results are **PROVED-CONDITIONAL** on Bałaban's printed Theorem 4.1 `(B1),(B2),(B3)(a,b),(B5)` and the named primary-source lemmas; the unconditional self-contained actual-Wilson statements, `c_2^∞=B_L`, history independence, `B_eff=B_L`, and the mass gap remain **OPEN**. No 4D counterexample to `(LOC2*)`/`(O4c)` is found.

## 1. Setting and exact objects

Fix compact simple structure group `G=SU(2)` (the proof works for any compact simple `G`), odd block factor `L≥13`, a complex background ball `D_{r0/2}` on coarse bonds, and constants uniform in step `k`, admitted history `g_{<k}`, torus side `ℓ`, and coupling `g∈(0,γ_B]`. Let `U_A=U_{k+1}(e^{iA})` be the background minimizer of Theorem 4.1(B1), `C_A` the fluctuation covariance `C^{(k)}(U_A)` of (B3)(b) (identified with `C=QK^{-1}Q^*` of Section 4.5 of the primary source), and `W_{A,1},W_{A,2}` the homogeneous fluctuation coefficients of `W(g,U_A,B)=g^{-2}\mathcal V_{U_A}(gB)+\mathcal W_{U_A}(gB)`.

The base-localization hypothesis `(LOC2*)` on a domain `D` requires constants `A_0≥1, Γ_0≥1, δ_0>0, κ_0>0` uniform in step/history/torus/g such that:
- **(L1\*)** `A↦C_A(i,j)` and every homogeneous coefficient tensor of `W_{A,1},W_{A,2}` are holomorphic on `D`; `C_A^{-1}≥(2a+ϑ)1` at real `A`; `|C_A(i,j)|≤Γ_0`; every base-tensor operator row sum and `sup_iΣ_j|C_A(i,j)|` is `≤A_0`.
- **(L2\*)** for every base factor `t_F(A)` (covariance entry or homogeneous coefficient; `F≠∅`), `p∈{0,1,2}`, and background-bond multiset `B=(b_1,…,b_p)`:
  `|∂^p_{A(B)}t_F(A)| ≤ A_0 e^{-δ_0 T(B∪F)}` on `D`, where `T(S)` is the length of a smallest connected lattice tree spanning `S`.
- **(L3\*)** for admissible `T_ℓ` (`ℓ≥ℓ_0=16LM`), `A` supported on at most two bonds inside the `ℓ/4` ball, `F` inside the `ℓ/4` ball, and `p≤2`:
  `|∂^p_A t_F^{T_ℓ}(A)−∂^p_A t_F^∞(A)| ≤ A_0 e^{-κ_0ℓ}`.

The target `(O4c)` states that, uniformly in step and admitted history, the kernel `Π^{(2)}_{μν}(x)=∂_{A_μ(0)}∂_{A_ν(x)}F_2|_0` (second derivative of the order-`g²` localized coefficient functional `F_2=z_2(A)-z_2(0)` of the fluctuation Wick contraction) has an infinite-volume limit with exponential decay `C_5^{(2)}e^{-(δ_0/2)|x|_1}`, finite second moment, and finite-torus comparison at rate every `η<min(κ_0,δ_0/4)`.

The four previously separate local inputs were: `(W)` covariance walk expansion on `D_{r0/2}`; `(H)` uniform complex-`A` first variation `|∂_{A(b)}U_A(y)|≤C_He^{-δ_Hd(b,y)}`; `(A)` localized `W_{A,1},W_{A,2}` coefficient decomposition uniform in step/history; `(TL)` torus locality of base factors, lifts and minimizers.

## 2. The added-family clause `(A)` is discharged

**Primary-source facts (9 November 2026).**
- Theorem 4.1(B5): current activities `V_k(Y,·)` are gauge invariant, holomorphic on the complex domains, and bounded by `B_0e^{-(1−2δ)κd_k(Y)}`; the extension to an added family "is Lemma 4.5 below, and it is not part of the printed statement."
- Lemma 4.5: added gauge-invariant complex-holomorphic activities bounded by `δ_*e^{-(1−2δ)κd_k(Y)}` in the `(1.36)/(1.43)` form, quadratic growth `≤⅛ϑ‖B‖²`, and Gaussian domination `≤∏_i2e^{δκd(Y_i)}` are admitted by the second stage with the same constants and complex holomorphy.
- Lemma 5.19 (Lean registry: named inputs): for the inherited family `E_k` of Theorem 4.1(B3)(a),(d), holomorphic in complex parameters, the two-stage localization outputs `|E^{(k+1)}(X)|≤½E_0e^{-κ_Bd_{k+1}(X)}` and restores `κ_T=κ_B`. Its proof gives the Stage-1 bound
  `|W_U^{(k)}(Y;gB)|≤½δ_*e^{-(1−δ)κ_Bd_k(Y)}` on the complex fluctuation ball `{|B|_{∞,Y}<α_2/g}` and quadratic domination `¼ϑ_k‖B‖²_{2,Y}+δ_*e^{-(1−2δ)κ_Bd_k(Y)}` on the real cutoff; the entering rule `Y=X^{(k)}` sums over all old births with one history-uniform constant. Stage 2 gives `|E^{(k+1)}(X)|≤O(1)C_3ε_1e^{-(1−10δ)(L/2)κ_Bd_{k+1}(X)}`; with Bałaban's `δ=(1/10)(1−2L^{-1})` one has `(1−10δ)(L/2)=1` and `κ_T=κ_B` for every `L≥13`.

**Lemma 1 (`(A)`; PROVED-CONDITIONAL on printed Bałaban [9, §2] + Theorem 4.1).** Let `κ` be the (B3)(a) rate and `δ=11/130` at `L=13`, so `δ<1/4` and `κ_B=(1−2δ)κ=κ/2+δ_pre`, `δ_pre=(1/2−2δ)κ=43κ/130>0`. There are `A_B,κ_B>0`, uniform in step, history, torus and `g`, such that every homogeneous coefficient tensor `t_F(A)` of `W_{A,1},W_{A,2}` admits
`t_F(A)=Σ_{Y⊃F}t^Y_F(A)`, `|t^Y_F(A)|≤A_Be^{-κ_Bd(Y)}`,
where `Y` ranges over current-stage localization domains and inherited old-action domains entered by the Lemma 5.19 rule.

*Proof.* `W_{A,1}` has degrees `1,3` and `W_{A,2}` degrees `2,4` in the fluctuation variable; they are the Taylor coefficients in `z=gB` of degree `≤4` of `g^{-2}\mathcal V_U(gB)+\mathcal W_U(gB)`. The current family is localized and complex-holomorphic by printed (B5) with rate `(1−2δ)κ=κ_B`; the inherited family is localized by Lemma 5.19 on the complex ball `|z(b)|<α_2` with Stage-1 rate `(1−δ)κ≥κ_B`, and composition with the holomorphic `U_A` preserves complex holomorphy ((B1) + Lemma 5.19). Put `r_z=½min(α_2,ε_1)`. Cauchy in each `z_b` on `|z_b|<r_z` bounds every coefficient of total degree `≤4` by `M r_z^{-4}`; summing the at most `4!` orderings into the symmetric tensor gives `A_B=24·max(B_0,½δ_*)/r_z^4`. ∎

**Summability erratum repair.** `(B3)(a)` gives `Σ_{Y∋□}e^{-κ'd(Y)}≤c_Σ` only for `κ'≥κ/2`. Since `κ_B=κ/2+δ_pre`, the correct split is `e^{-κ_Bd}=e^{-(κ/2)d}e^{-δ_pred}`. The older `κ_B/2` split is invalid for `δ>0`; `δ<1/4` is automatic at `δ=11/130`. Below, all `p=0` rates use `δ_pre`, `p=1` rates `min(δ_pre,δ_H,…)`, and `p=2` rates half of that.

## 3. `(H)`: uniform complex-background lift localization

**Lemma 2 (`(H)`; PROVED-CONDITIONAL on `(B1),(B2)` + the lift walk expansion quoted in Lemma 4.11 proof).** After shrinking `r_0>0` once, there are `C_H<∞,δ_H>0` such that for every step, admitted history, torus or `Z⁴`, every coarse bond `b`, fine bond `y`, and every `A∈D_{r0/2}`,
`|∂_{A(b)}U_A(y)|≤C_He^{-δ_Hd(b,y)}`, and `A↦∂_{A(b)}U_A(y)` is holomorphic on `D_{r0/2}`.

*Proof.* By (B1) the minimizer map is analytic near real configurations and extends holomorphically near the identity; shrinking `r_0`, `U_A` lies in the complex domains `(3.35)-(3.38)` of [5] used in (B2) and in the small-background class `𝔅` of Lemma 4.22 (`sup|B|+sup|∇B|+sup|∇²B|≤Cr_0≤ρ_*`). The linearized background lifts `∂_{A(b)}U_A` on `T_ℓ` and `Z⁴` are given by the same localized walk expansion [5, Theorem 3.12/(3.133)], as quoted in the proof of Lemma 4.11: every factor of a walk depends on the background only in a bounded neighbourhood of the walk and is bounded by the common operator/lift constant `C_*` of [5, p.423] with geometric weight `C_*ρ^n`, `ρ<1`. The complex bounds of (B2) are uniform on `(3.35)-(3.38)`, hence uniformly on the compact ball `D_{r0/2}` and in step/history/torus/g; the walk series converges uniformly and gives holomorphy. A walk of length `n` joining coarse bond `b` to fine bond `y` has length at least `c_Ld(b,y)`. Absorbing polynomial factors into `ρ'<1` and summing yields `C_He^{-δ_Hd(b,y)}` with `δ_H=c_L(-logρ')/2`, `C_H=C_*/(1-ρ')`. *Cross-check:* with `H_1=K^{-1}Q^*C^{-1}` of Section 4.5, the same conclusion follows from Lemma 4.22(O1) (holomorphy and kernel decay `C_{co}e^{-κ_A|r(j)-r(k)|}` for `C,C'`) plus (B2) exponential decay of `K^{-1},C^{-1}` and the block locality (O2) of `Q^*`. ∎

## 4. `(W)`: covariance holomorphy, tree decay, derivatives

**Lemma 3 (`(W*)`; PROVED-CONDITIONAL on `(B2)`, Lemma 4.11 proof (G5)/Lemma 4.22(O1), and Lemma 2).** There are `Γ_0,A_0,C_1<∞` and `δ_w,δ_1>0` such that for all `A∈D_{r0/2}`:
1. `C_A(i,j)` is holomorphic on `D_{r0/2}`; `|C_A(i,j)|≤Γ_0e^{-δ_wT(\{i,j\})}`; `sup_iΣ_j|C_A(i,j)|≤Γ_0S_4(δ_w)≤A_0`, `S_4(δ)=((1+e^{-δ})/(1-e^{-δ}))^4`.
2. `|∂_{A(b)}C_A(i,j)|≤C_1e^{-δ_1T(\{b,i,j\})}` for every coarse bond `b`.
3. On `D_{r0/4}` (`r=r_0/4`, `2r=r_0/2`), `|∂_{A(b_1)}∂_{A(b_2)}C_A(i,j)|≤(C_1/r)e^{-(δ_1/2)T(\{b_1,b_2,i,j\})}` (no halving when `b_1=b_2`).

*Proof.* (1) `C_A` is the kernel of `C^{(k)}(U_A)=QK^{-1}Q^*`. By the proof of Lemma 4.11 (G5), `C^{(k)}`, `Δ_k` and the resolvents have generalized random-walk expansions whose factors depend on the background only near the walk; (B2)'s complex bounds make the weights uniform on `D_{r0/2}`. A walk from `i` to `j` has length `≥cT(\{i,j\})`, giving geometric summation and tree decay `δ_w`; the row sum is `Γ_0S_4(δ_w)<∞`. Independently, Lemma 4.22(O1) gives holomorphy along holomorphic families in `𝔅` and `|C_{jk}|≤C_{co}e^{-κ_A|r(j)-r(k)|}` directly. Positivity is (B3)(b). (2) Differentiate the walk expansion or `QK^{-1}Q^*`: `∂_{A(b)}U_A` is localized by Lemma 2, and local factors depend on fields near the walk; a length-`L` walk has at most `L` factor positions, each at distance `≥r−O(1)` from `b` (`r=dist(b,ω)`). Absorbing `poly(L)` into `ρ'<1` and using that the walk path plus a shortest path from `b` spans `\{b,i,j\}` of length `L+r` gives `C_1e^{-δ_1T}` with `δ_1=½min(δ_w',δ_H)` (up to `c_L`). (3) Apply the Cauchy-min lemma: holomorphy on the `2r`-bidisc `D_{r0/2}` plus the one-derivative bound gives on `D_{r0/4}` the factor `1/r` and the halved exponent `δ_1/2`; for `b_1=b_2` one-variable Cauchy avoids halving. ∎

The literal `(W)` walk expansion on `D_{r0/2}` is proved at the same time by (G5)+(B2); every consequence used downstream is in Lemma 3.

## 5. `(TL)`: torus locality of base factors, lifts and minimizers

**Lemma 4 (`(TL*)`; PROVED-CONDITIONAL on Lemma 4.11 (Lean-verified) + its proof + `(B1),(B2)` + Lemmas 2-3).** There are `A_T<∞` and an explicit `κ_T>0` such that for every admissible `T_ℓ` with `ℓ≥ℓ_0=16LM`, every `A` supported on at most two coarse bonds inside the `ℓ/4` ball, every background bond `b`, every `z` with `|z−supp A|_∞≤ℓ/4`, and every `F` inside the `ℓ/4` ball:
1. `|U_A^{T_ℓ}(z)−U_A^∞(z)|≤A_Te^{-κ_Tℓ}` and `|∂_{A(b)}U_A^{T_ℓ}(z)−∂_{A(b)}U_A^∞(z)|≤A_Te^{-κ_Tℓ}`.
2. `|∂^p_A t_F^{T_ℓ}(A)−∂^p_A t_F^∞(A)|≤A_Te^{-κ_Tℓ}` for `p=0,1,2` (constants enlarged at `p=2`) - i.e. `(L3*)` with `κ_0=κ_T`.

*Proof.* Lemma 4.11 (Lean-verified) proves torus locality of the localized terms `E^{(j)}(X,·)` and vacuum terms and the kernel comparison `|Π^{(ℓ)}_{j,μν}(x)−Π_{j,μν}(x)|≤C_Ve^{-κ_Vℓ}` with `κ_V=min{δ_0^{Bal}/4, κ/(16M), δ_1^{Bal}/8}`. Its proof gives the local operations (O1)-(O8)/(G1)-(G9) preserving torus locality, bad-domain bound `d(Y)≥ℓ/(8M)−1`, and winding/leaving walks of length `≥¾ℓ`. The same operations apply to the complex inherited family (Lemma 5.19 holomorphy/entering rule): on `ℓ`-small domains activities coincide, bad domains contribute `≤C_me^{-κ_Bℓ/(16M)}` after the `κ/2` split. The linearized background lifts on `T_ℓ` and `Z⁴` have the same localized walk expansion; a walk contributing to their difference at a bond of an `ℓ`-small domain either winds or leaves the ball of radius `ℓ/3`, so has length `≥¾ℓ`, giving `|∂_{A(b)}U_A^{T_ℓ}−∂_{A(b)}U_A^∞|≤C_He^{-δ_0^{Bal}ℓ/2}` uniformly in complex `A`. Differentiating the activity once and summing gives the `p=1` base-factor difference at rate `κ_T<½min(δ_0^{Bal}/2,κ/(16M),δ_1^{Bal}/8,-\logρ)`. For the nonlinear minimizer, integrate `∂_{tA}(U_{tA}^{T_ℓ}−U_{tA}^∞)` from `t=0` to `1`; at `t=0` both minimizers equal `1`, so the `p=1` lift bound gives `|U_A^{T_ℓ}−U_A^∞|≤A_Te^{-κ_Tℓ}`. The `p=1` base-factor difference follows from the lift comparison, and `p=2` from the Cauchy-min lemma applied to the holomorphic difference `h_T(A)=t_F^{T_ℓ}−t_F^∞` on the two-bond slice (`F≠∅`; the tree factor is `≤1` on the `ℓ/4` ball). Covariance entries use winding suppression in (G5) and Cauchy-min; coefficient tensors use activity torus locality and Cauchy in `z=gB`. Constants are independent of step/history/torus/g. ∎

## 6. Compressed chain theorem and exact constants

**Theorem (PROVED-CONDITIONAL).** Assume printed Bałaban Theorem 4.1 `(B1),(B2),(B3)(a,b),(B5)` for fixed odd `L≥13`, together with the current primary-source Lemma 4.5/Lemma 5.19, Lemma 4.11, and Lemma 4.22. Then there exist `r_0,A_0,Γ_0,δ_0,κ_0>0`, uniform in step, admitted history, torus side and `g`, such that:
1. `(LOC2*)` holds on `D_{r0/4}` with `δ_0=½δ_1`, `δ_1=min(δ_pre,δ_H,δ_w)`, `δ_pre=(½−2δ)κ=43κ/130` (`δ=11/130` at `L=13`), and `κ_0=½min{δ_0^{Bal}/4,κ/(16M),δ_1^{Bal}/8,-\logρ}` (any smaller positive fixed constants work).
2. `(O4c)` holds with the exact constants of the opening display, uniformly in step, admitted history, torus and `g`.

*Proof.*
- **(L1\*)** Holomorphy of `C_A` and coefficients is Lemma 3(1) and Lemma 1 with (B1); margin is (B3)(b). For a degree-`m` coefficient tensor, Lemma 1 with the exact `κ_B=κ/2+δ_pre` split, `|Y|≤16(1+d(Y))`, and `(B3)(a)` summability at `κ/2` give
  `sup_{i_1}Σ_{i_2…i_m}|t_{i_1…i_m}(A)|≤A_Bc_Σ sup_{d≥0}(16(1+d))^m e^{-δ_pred}=:A_m<∞`,
  uniform in `N_b` (no volume factor); old births are already summed in Lemma 5.19's single constant. Covariance row sum is `Γ_0S_4(δ_w)≤A_0` by Lemma 3(1). Choose `A_0≥max_m A_m`.
- **(L2\*) `p=0`** For coefficient tensors, `|t_F(A)|≤Σ_{Y⊃F}A_Be^{-κ_Bd(Y)}=Σ A_Be^{-(κ/2)d(Y)}e^{-δ_pred(Y)}≤A_Bc_Σe^{-δ_preT(F)}`. For covariance entries, Lemma 3(1). The `p=0` rate is `≤min(δ_pre,δ_w)`.
- **`p=1`** Differentiate the localized sum, apply the chain rule with `(H)` and `(16(1+d))^m e^{-δ_pred}≤C_m`; using `κ_B=κ/2+δ_pre` gives `|∂_{A(b)}t_F(A)|≤A_1e^{-δ_1T(\{b\}∪F)}` with `δ_1=min(δ_pre,δ_H)` (when `δ_H<δ_pre`, split off `δ_H` and absorb `e^{-(δ_pre−δ_H)d}` into the constant). For covariance entries Lemma 3(2) gives the same with `δ_w'`; take the minimum of all rates, still called `δ_1`.
- **`p=2`** Cauchy-min on the `2r`-bidisc `D_{r0/2}` (`r=r_0/4`) gives on `D_{r0/4}` `|∂_{b_1}∂_{b_2}t_F|≤(A_1/r)e^{-(δ_1/2)T(\{b_1,b_2\}∪F)}` (no halving if `b_1=b_2`); absorb `1/r` into `A_0` and set `δ_0=δ_1/2`.
- **(L3\*)** Lemma 4 with `κ_0=κ_T` gives all `p≤2` torus comparisons uniformly in step/history/torus/g.
- **`(LOC2*)⇒(O4c)`** The Wick expansion of `z_2=E_A[W_{A,2}+½W_{A,1}^2]` has 23 connected pairings in five channels `qC(1),rCC(3),aaC(1),avCC(3),vvCCC(15)` with `(m,n)=(2,2),(3,4),(3,2),(4,4),(5,6)` and `463=4+27+9+48+375` ordered product-rule monomials. The union of the factor spanning trees of any monomial is connected and spans `\{0,x\}∪F_{all}`, so `ΣT_j≥T(\{0,x\}∪F_{all})≥|x|_1`. Splitting `q^{Σ}=q^{Σ/2}q^{Σ/2}` (`q=e^{-δ_0}`) yields
  `|Π^{(2)}_{μν}(x)|≤C_5^{(2)}e^{-(δ_0/2)|x|_1}`, `C_5^{(2)}=(4A_0²+9A_0³)S²+(27A_0³+48A_0⁴)S⁴+375A_0⁵S⁶`, `S=S_4(δ_0/2)`.
  The second moment is `Σ_{x∈Z⁴}|x|_2²q^{|x|_1}=4S_2(q)S_1(q)^3=8q(1+q)^4/(1−q)^6`, `S_1=(1+q)/(1−q)`, `S_2=2q(1+q)/(1−q)^3`. For the torus comparison, split each monomial's internal indices into the `ℓ/4` ball (Lemma 4 `(L3*)`; removing one error factor leaves at most `c_0≤2` unanchored components, so the good contribution is `O(ℓ^{24})e^{-κ_0ℓ}`, absorbed into `e^{-(κ_0−η)ℓ}`) and its complement (connected-tree distance `≥ℓ/4` from `\{0,x\}`; split `e^{-δ_0Σ}` with `θ` giving `e^{-(1-θ)δ_0ℓ/4}` plus geometric sums, choosing `(1−θ)δ_0/4>η`). Hence every `η<min(κ_0,δ_0/4)` is admissible; Cauchy convergence in `ℓ` gives the infinite-volume kernel. ∎

**Specialization.** At `δ=1/20`, `δ_pre=(1/2−2/20)κ=2κ/5`; if `δ_H≥2κ/5` and `δ_w≥2κ/5`, then `δ_1=2κ/5`, `δ_0=κ/5`. At Bałaban's `L=13` value `δ=11/130`, `δ_pre=43κ/130≈0.3308κ`.

## 7. Audit of inherited constants and claims

| Claim | Verdict |
|---|---|
| Old-birth added-family clause `(A)` was the first failing lemma | Superseded: current Lemma 5.19 + Lemma 4.5 prove the complex inherited-family extension from printed Bałaban [9, §2] (Lean status "named inputs"); Cauchy extraction gives `(A)` with explicit `A_B`. |
| `(W),(H),(TL)` complex-background uniformity | Derived in Lemmas 2-4 from `(B1),(B2)`, Lemma 4.11 (Lean `verified`), Lemma 4.22(O1), and the quoted lift walk expansion [5, Thm 3.12/(3.133)]. |
| `(B3)(a)` summability split `κ_B/2` | Erratum repaired: `κ_B/2<κ/2` for `δ>0`; exact split `κ_B=κ/2+δ_pre`, `δ_pre=(1/2−2δ)κ>0` iff `δ<1/4`, automatic at `δ=11/130`. |
| `D_{r0/4}` radius and Cauchy-min | Confirmed: `p=1` on `D_{r0/2}`, `r=r_0/4`, `2r=r_0/2`, `p=2` on `D_{r0/4}`; exponent halving `δ_1/2` sharp in the abstract holomorphic class. |
| `C_5^{(2)}`, `M_2^{(2)}`, 23/463/271, rate ordering | Confirmed by exact checks; `C_5≤463A_0^5S^6` for `A_0,S≥1`; `S(1/2)=81`; `ℓ^{24}e^{-aℓ}` integer maxima at `24/a`; `B_L(13)=0.149213105997897…`, `149/1000<B_L(13)<3/20`. |
| Complex-`B` holomorphy `(A1-C)` | Not needed for `(LOC2*)`/`(O4c)` beyond complex-domain holomorphy of activities in printed (B5) and Lemma 5.19; separate print-lock lane. |

## 8. Exact residual and scope

- **Within the printed-Bałaban trust base:** no internal failing lemma remains in `(B1),(B2),(B3)(a,b),(B5) ⇒ (LOC2*) ⇒ (O4c)`; the remaining inputs are printed Bałaban `[5, Thm 3.12/(3.133)], [8], [9]` and the primary-source Lemmas 4.5/5.19, 4.11, 4.22. If the paper's reading of `[9, §2]` in Lemma 5.19 is refused, the exact unmet clause is the added-family hypothesis of Lemma 4.5 (quadratic growth `≤⅛ϑ‖B‖²` and product Gaussian domination `≤∏_i2e^{δκd(Y_i)}` for the inherited family), absent from printed `(B5)`.
- **Self-contained/unconditional actual Wilson:** `OPEN` at the printed-Bałaban trust base; `c_2^∞=B_L`, history independence, `B_eff=B_L`, mass gap and Clay remain `OPEN` and outside this report.
- No 4D Wilson counterexample to `(LOC2*)`/`(O4c)` is found.

## 9. Reproducibility and credits

All checks are pure Python 3 standard library, deterministic, no network; 78 checks PASS, 0 FAIL. They cover: exact source locators in Smith (9 Nov 2026) for Theorem 4.1, `(B3)(b),(d)`, `(B5)`, Lemmas 4.5, 4.11 (statement, proof, rate `κ_V=min{δ0/4,κ/(16M),δ1/8}`), 4.22 `(O1),(O2),(O4)`, 5.19 (statement, Stage-1/Stage-2 bounds, rate restoration, registry status), Section 4.5 `H_1`, covariance identification, `(G5)` walks, and the older TeX locators; exact rational/decimal checks of `δ=11/130`, `(1−10δ)(L/2)=1`, `δ<1/4` for odd `L∈[13,199]`, `κ_B=κ/2+δ_pre`, `δ_pre=43κ/130`, invalidity of the `κ_B/2` split, `δ=1/20⇒δ_0=κ/5`, rate ordering and dominance, `C_5` grouping and channel sum, `C_5≤463A_0^5S^6`, `S_4(1/2)=81`, `M_2` generating functions, `80≠128`, 80-digit `c_G=11/(3π²)`, `c_*=17/(3π⁴)`, `γ_2=51/121`, `c_G^2γ_2=c_*`, `c_Gγ_2=17/(11π²)`, `B_L(13)` interval, `B_L/A_L=17/(11π²)`, attachment sum `21.927626627…`, torus maxima, radius identities, and the new `δ_1,δ_0` arithmetic.

**Sources (read-only, credited):** A. T. Smith, *Construction of four-dimensional quantum Yang-Mills theory, with a conditional mass gap and a formal companion in Lean*, 9 November 2026 (Lemmas 4.5, 4.11, 4.22, 5.19 and Section 4.5); Smith TeX section 3; prior conditional O4c/LOC2 chain analyses; prior Lemma 4.22(O1) covariance cross-check; Bałaban [5], [8], [9] as cited inside Smith. No external unlicensed material was copied.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
