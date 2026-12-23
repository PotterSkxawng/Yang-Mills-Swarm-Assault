# Moving-coboundary characterization for literal L10/E1, saturated B_eff=B_L, and exact obstructions

**Role:** Campaign C17, Proof/Breach 4 - synthesis proof thread · **Date:** 2026-12-23
**Labels (strict):** `PROVED` = exact algebra/arithmetic/argument here; `PROVED-CONDITIONAL` = from explicitly named inputs; `COUNTEREXAMPLE` = exact model-class construction (never actual 4D Wilson unless stated); `NUMERICAL`; `OPEN`. No actual 4D SU(2) Wilson theorem or breakthrough claim is made.

## 0. Bottom line

1. **Actual 4D SU(2) Wilson status remains `OPEN`; Clay problem unsolved.** Literal L10, `(E1)`, `(SI+)`, `B_eff≤B_L`/`=B_L`, the localized `(L1)` expansion, fixed-Banach contraction, Smith `E`, `(I1)/(I2)`, UV transfer, and mass gap are not proved here.
2. **Exact characterization of the sharp moving-coboundary replacement (`PROVED`, Theorem 1).** For fixed contraction `F` (`F(0)=0`, `Lip(F)≤ρ<1`) and uniformly bounded-Lipschitz coefficient functions `c_k:B_r→R`, a bounded Lipschitz moving primitive `a_k` with
   `a_{k+1}(Fδ)−a_k(δ)=c_k(δ)−B` exists for some `B∈R` iff the scalar constant terms have bounded partial sums:
   `sup_N |Σ_{j=0}^{N−1}(c_j(0)−B)| < ∞`. Then `B`, and `a_k` modulo a common constant, are unique, and
   `a_k(δ)=α_k−Σ_{j=0}^{∞}[c_{k+j}(F^jδ)−c_{k+j}(0)]`, `α_{k+1}−α_k=c_k(0)−B`.
   Bounds: `|a_k(δ)|≤M_0+L_c r/(1−ρ)`, `Lip(a_k)≤L_c/(1−ρ)`.
   This corrects the prior report normalisation `a_k(0)=0` (their periodic example has `a_odd(0)=−1/4`) and sharpens a prior report Theorem 4.1 to an exact iff criterion with an explicit fixed-coefficient normal-form coordinate.
3. **Minimal moving-CFN theorem (`PROVED-CONDITIONAL`, Theorem 2).** Replacing `(SI+)` by the strictly weaker scalar condition (C_const), plus the one-step expansion with uniform Lipschitz `c_k` and contraction `F` with `O(1/u)` generation, gives the moving coordinate `v_k=u_k+a_k(δ_k)/u_k` satisfying
   `v_{k+1}=v_k−A_L−B/v_k+e_k`, `|e_k|≤C_v v_k^{-2}(1+log v_k)^M`,
   `C_v=4[6A_L(|B|+C_c+C_a)+2|B|C_a+2^M(C_r+4C_\theta)]`, `C_\theta=L_a C_\psi`.
   Consequences: forward containment if `B≤B_L`, two-sided normal-form window if `B=B_L`, exit if `B>B_L`, and averaged bound `|Σ_{j<N}(c_j(δ_j)−B)/u_j|≤C_avg/U_*`, `C_avg=3C_a+2C_\theta/A_L`.
   All bounded-Lipschitz state-dependent oscillations of `c_k` are absorbed geometrically; only the scalar sequence `c_k(0)` can obstruct.
4. **Transient and saturated `B_eff=B_L` control (`PROVED`, Theorem 3).** Under Theorem 2, for any fixed early step `k` along exact-shooting histories with `u_k→∞`, literal physical-coordinate `(E1)` with fixed `B` holds iff `c_k(F^kδ_0)=B` for every `k≥0`. If `B=B_L`, the normal-form two-sided window holds regardless of transient; physical `(E1)` still fails whenever `c_k(F^kδ_0)≠B_L` at some fixed `k`. The transient layer is `k_*` with `ρ^k` and `C_r` terms explicit.
5. **Definitive exact Gaussian-class counterexample even with `(SI+)` and `B_eff=B_L` (`COUNTEREXAMPLE` in the stated model class).** In `M(θ,N,s)` with `N=1/4`, `s=1/20`, `R_*=1`, fixed `θ=B_L−3/10`, one has fixed quadratic `c_2(R)=θ+R/4+1/20`, `F(δ)=δ/2`, `B_eff=c_2(1)=B_L` symbolic, and pure-Wilson orbit `c_{2,k}=B_L−2^{-(k+2)}`. Every `(M1)-(M2)`, `(SI+)`, `B_eff=B_L`, and (C_const) with `B=B_L` holds; two-sided normal-form pinning and averaged `1/(2h)` bound hold; yet literal physical `(E1)` fails for every fixed `B` (at `k=0,u=10^{100},M=32`, `log10` residual ratio `23.7468`, ratio `>5×10^{23}`). Structural hypotheses cannot imply literal `(E1)` without the centering condition `c_k(F^kδ_0)=B`.
6. **Sharp separation of hypotheses (`PROVED`/`COUNTEREXAMPLE`).**
   - Alternating `c_k(0)=3/10,4/5` (mean `11/20`) and summable `2^{-k}` pass (C_const) and admit bounded moving primitives (so moving CFN holds); `2^{-k}` is covered by moving CFN, unlike the fixed-coordinate/physical `(E1)` where it fails.
   - Harmonic convergent `c_k(0)=B_L+1/(k+2)` (`→B_L`) and block drift `±1` on doubling blocks fail (C_const): convergence of `c_k(0)` does not imply bounded partial sums, hence no bounded moving coboundary.
   - Nonconstant bounded state-dependent `ℓ_k,Q_k` (periodic test with exact rational primitive) pass with the same scalar condition.
7. **Minimal package `L_min^mov` and dependency DAG.** `(L1)` one-step expansion with uniform Lipschitz `c_k` and remainder `M=32`; `(L2)` fixed contraction `F` with `O(1/u)` generation; `(L3)` scalar bounded-partial-sum condition (C_const) with canonical `B`; `(L4)` `B≤B_L` or `=B_L`; optional `(T)` transient condition `c_k(F^kδ_0)=B`. DAG: 23 nodes/25 edges acyclic; no L10/CFN node reaches `E`, UV transfer, or mass gap.

## 1. Setting, dictionary, inherited status, errata

SU(2) fundamental, Wilson normalisation `u_k=g_k^{-2}=β_W=4x`, odd block factor `L≥13` (illustrative `L=3`), recursion `u_{k+1}=u_k−β^B_{k+1}(g_0,…,g_k)`. Constants:
`c_G=11/(3π²)=0.3715110066885718`, `c_*=17/(3π⁴)=0.0581738994432112`, `γ₂=c_*/c_G²=51/121` exact (`(11/3)²·51/121=17/3`), `A_L=c_G log L`, `B_L=c_* log L`, `B_L/A_L=17/(11π²)` independent of `L`.
Values: `A_L(3)=0.4081465573235253`, `B_L(3)=0.0639105608080548`, `A_L(13)=0.9529069178957410`, `B_L(13)=0.1492131059978967`. `c_*≠0.058` (difference `1.739×10^{-4}`), distinct from one-box seed thresholds.

Inherited Smith/Balaban package (quoted/audited in prior reports; not re-verified against print here): `(B1)-(B3)(d)`, `(B5′)`, `(O4a)`, `(O4b+)` on `(A1)-(A3)`, `(O4c)` on `(LOC2*)` and readings `(W),(H),(A),(TL)`, `(F1-lin)` from Lemma 4.34's linear-reading caveat, `(CH2)` Lemma 5.21, and `(SI+)` step homogeneity. `(SI+)` fixes `G_k≡G`, `b_k≡b` (Smith Thm 4.24 forces `b=A_L`), fixed contraction `F`/`L_k`, and `c_{2,k}≡c_2`. Bare `(SI)` is false as stated (prior reports `θ_k` model: `B_eff=3/10` even vs `4/5` odd).

**Errata/clarifications.** (i) a prior report §2.1 definition requires `a_k(0)=0` for all `k`, but its moving example §5.1 has `a_k(0)=α_k` with `α_odd=−1/4`; if `a_k(0)=0` and `F(0)=0`, the coboundary at `δ=0` forces `c_k(0)=B` for every `k`, excluding periodic/alternating examples. Replace `a_k(0)=0` by `sup_k|a_k(0)|≤C_a<∞`; Theorem 1 gives the exact corrected criterion. (ii) a prior report §3.1/E4's statement that `θ_k=2^{-k}` "fails at every fixed k" is correct only for physical fixed-coordinate `(E1)`; in the moving-coboundary class `2^{-k}` has bounded partial sums and is rescued with `α_k=2(1−2^{-k})`, `B=0`. The true dividing line is bounded partial sums, not convergence. (iii) a prior report Theorem 4.1's Abel forcing bound is superseded for fixed-coefficient normal-form purposes by the exact moving primitive of Theorem 1 (their bounded-primitive assumption is equivalent to (C_const) for `δ_0=0` plus geometric absorption of state dependence).

## 2. Theorem 1 - exact backward-orbit characterization (`PROVED`)

Let `E` be a real Banach space, `B_r={δ:||δ||≤r}`, `F:B_r→B_r`, `F(0)=0`, `Lip(F)≤ρ<1`. Let `c_k:B_r→R` satisfy `L_c:=sup_k Lip(c_k)<∞` and `C_0:=sup_k|c_k(0)|<∞`. Call `a_k` a bounded moving primitive for `(c_k,B)` if `sup_k sup_{B_r}|a_k|≤C_a<∞`, `sup_k Lip(a_k)≤L_a<∞`, and `a_{k+1}(Fδ)−a_k(δ)=c_k(δ)−B` for all `k≥0,δ∈B_r`.

**Theorem 1.** A bounded moving primitive exists for some `B` iff
`(C_const)  M_0 := sup_{N≥1}|Σ_{j=0}^{N−1}(c_j(0)−B)| < ∞` for some `B∈R`.
Then `B` is unique (if `B,B'` both satisfy, `|(B−B')N|≤2M_0` forces equality); any two primitives differ by a common constant; choosing `α_0=0`, `α_{k+1}:=α_k+c_k(0)−B` (so `|α_k|≤M_0`), the unique normalized primitive is
`a_k(δ)=α_k−Σ_{j=0}^{∞}[c_{k+j}(F^jδ)−c_{k+j}(0)]`,
with `|a_k(δ)|≤C_a:=M_0+L_c r/(1−ρ)`, `Lip(a_k)≤L_a:=L_c/(1−ρ)`.

*Proof.* (`⇒`) At `δ=0`, `F(0)=0` gives `a_{k+1}(0)−a_k(0)=c_k(0)−B`; summing, `a_N(0)−a_0(0)=Σ_{j<N}(c_j(0)−B)`, bounded by `2C_a`. So (C_const) holds with `M_0≤2C_a+C_0` (if `α_0` normalized, `M_0≤C_a`). (`⇐`) Define `b_k(δ):=c_k(δ)−c_k(0)`, so `b_k(0)=0` and `Lip(b_k)≤L_c`. For fixed `k,δ`, `||F^jδ||≤ρ^j r`, so `|b_{k+j}(F^jδ)|≤L_c r ρ^j`; the series converges absolutely and uniformly in `k,δ`. Define `a_k` by the displayed formula. Then `a_k(0)=0+α_k`, etc. bounds hold; `Lip` bound: for `δ,δ'`, `|b_{k+j}(F^jδ)−b_{k+j}(F^jδ')|≤L_cρ^j||δ−δ'||`, summing gives `L_c/(1−ρ)`. Check coboundary:
`a_{k+1}(Fδ)=α_{k+1}−Σ_{j≥0}b_{k+1+j}(F^j(Fδ))=α_{k+1}−Σ_{j≥1}b_{k+j}(F^jδ)`
`=α_k+c_k(0)−B+[b_k(δ)−Σ_{j≥0}b_{k+j}(F^jδ)]=a_k(δ)+c_k(δ)−B`. ∎

**Corollary 1.1.** For a state-independent perturbation `c_k(δ)=c_2(δ)+ε_k` (or any `ε_k(δ)` with uniform Lipschitz), the state-dependent part is always absorbed geometrically; (C_const) reduces to bounded partial sums of `ε_k(0)`. Thus (C_const) is strictly weaker than `(SI+)`, strictly stronger than convergence `c_k(0)→B` when partial sums diverge (e.g. `1/(k+2)`), and exactly necessary and sufficient in the bounded-Lipschitz class.

## 3. Theorem 2 - minimal moving-CFN and T0/T1/T2/T3 (`PROVED-CONDITIONAL`)

Assume for `u_k≥U_*`, `δ_k∈B_r`:
- `(M1')` `u_k−u_{k+1}=β^B_{k+1}=A_L+c_k(δ_k)/u_k+r_k`, `c_k` uniformly Lipschitz with `L_c=sup Lip(c_k)<∞`, `C_c:=sup_k sup_{B_r}|c_k|<∞`, `|r_k|≤C_r u_k^{-2}(1+log u_k)^M` (`M=32` in the Smith route);
- `(M2')` `δ_{k+1}=F(δ_k)+Ψ_k(δ_k)`, `F(0)=0`, `Lip(F)≤ρ<1`, `sup_{B_r}||Ψ_k||≤C_ψ/u_k`, tube closure `ρr+C_ψ/U_*≤r`;
- `(C_const)` with canonical `B`.

Let `a_k` be the primitive of Theorem 1 (`C_a=M_0+L_c r/(1−ρ)`, `L_a=L_c/(1−ρ)`), `v_k=u_k+a_k(δ_k)/u_k`. Under the step margin `(NF4'): (|B|+C_c+C_a)/U_*+C_r U_*^{-2}(1+log U_*)^M≤A_L/2` and `U_*≥max(4,3A_L,4C_a)`, the orbit satisfies `u_k,v_k` comparable (`u_k/2≤v_k≤2u_k`, `|v_k−u_k|≤C_a/u_k`), and
`v_{k+1}=v_k−A_L−B/v_k+e_k`, `|e_k|≤C_v v_k^{-2}(1+log v_k)^M`,
`C_v=4[6A_L(|B|+C_c+C_a)+2|B|C_a+2^M(C_r+4C_\theta)]`, `C_\theta=L_a C_ψ`.

*Proof.* `a_{k+1}(δ_{k+1})=a_{k+1}(Fδ_k+Ψ_k(δ_k))=a_k(δ_k)+c_k(δ_k)−B+θ_k`, `|θ_k|≤L_a C_ψ/u_k`. Substitute `u_{k+1}−u_k=−A_L−c_k/u_k−r_k`:
`v_{k+1}−v_k=−A_L−B/u_k+(a_k+c_k−B)(1/u_{k+1}−1/u_k)+θ_k/u_{k+1}−r_k`.
The first difference term is `≤(C_a+C_c+|B|)·6A_L/u_k²`; `|θ_k/u_{k+1}|≤4C_\theta/u_k²`; replacing `B/u_k` by `B/v_k` costs `≤2|B|C_a/u_k²` (conservative). Converting `u_k^{-2}≤4v_k^{-2}` and `(1+log u_k)^M≤2^M(1+log v_k)^M` gives `C_v`. ∎

**Corollary 2.1 (two-loop outcomes; using inherited L10_LITERAL Lemmas 3.3-3.4/Theorem 3.5 barrier).** With the two-loop-tuned initial value `v_0=Φ_{B_L}^{-1}(Φ_{B_L}(h)+N)` and `u_0=v_0−a_0(δ_0)/v_0+O(v_0^{-3})`:
(i) if `B≤B_L`, forward containment `u_k≥U_*` and `u_N≥h−C_h^†`, uniform in `N`;
(ii) if `B=B_L`, two-sided normal-form window `|v_N−h|≤2A_LΔ(h)`, `|u_N−h|≤C_h^†`;
(iii) if `B>B_L`, tube exit for all sufficiently large `N`;
(iv) averaged bound `S_N:=Σ_{j<N}(c_j(δ_j)−B)/u_j`, `|S_N|≤C_avg/U_*`, `C_avg:=3C_a+2C_\theta/A_L` (summation by parts on `c_j(δ_j)−B=a_{j+1}(δ_{j+1})−a_j(δ_j)−θ_j`).
Constants depend on fixed data and `h`, not on `N,k,torus,history` in the tube.

**Corollary 2.2 (sharp quadratic/asymptotic replacement).** If `c_k(R)=c_2(R)+ε_k(R)` with `c_2=B_*+ℓ_0(R)+Q_0(R,R)`, `ε_k` uniformly Lipschitz, then (C_const) is a condition only on the scalar sequence `c_k(R_*)=B_*+\ell_0(R_*)+Q_0(R_*,R_*)+\epsilon_k(R_*)`: `B` is its bounded-partial-sum mean. The linear/quadratic coefficient sequences `ℓ_k,Q_k` may vary arbitrarily within uniform Lipschitz bounds. Jacobi/state-independent deviations `|Δ_k(R)|≤C_\Delta u_k^{-1}(1+log u_k)^{M_\Delta}` are absorbed directly into `r_k` by raising `M` to `max(M,M_\Delta)`, giving the asymptotic replacement `(SI+_as)` with `B=c_2(R_*)` without changing `C_v`.

## 4. Theorem 3 - transient and saturated `B_eff=B_L` control (`PROVED`)

Under (M1')-(M2') and (C_const), suppose for fixed `k` that exact-shooting histories have `u_k→∞` as depth `N→∞` (Smith band: `u_k≥h+(A_L/2)(N−k)` for fixed early `k`). Write `δ_k=F^kδ_0+η_k`; then `||η_k||≤C_ψ/((1−ρ)u_k)` and `|c_k(δ_k)−c_k(F^kδ_0)|≤L_c||η_k||`. Hence
`(E1_k)  β^B_{k+1}=A_L+c_k(F^kδ_0)/u_k+O(u_k^{-2}(1+log u_k)^M)`.
Therefore literal physical-coordinate `(E1)` with fixed `B` holds along that family iff
`(T_center)  c_k(F^kδ_0)=B` for every `k≥0`.
If (T_center) holds, taking `k→∞` (`F^kδ_0→0`) gives `c_k(0)→B`; conversely `c_k(0)→B` does not imply (T_center) at finite fixed steps. For stationary `c_2(R)=B_eff+ℓ(R−R_*)+Q(R−R_*,R−R_*)` and pure-Wilson `R_0=0` (`δ_0=−R_*`), (T_center) is `c_2(R_*−F^kR_*)=B` for all `k`, `B=B_eff`; centered data `δ_0=0` satisfy it automatically.

**Saturated `B_eff=B_L`.** Take stationary `c_2(0)=B_L` (so `B=B_L`). Theorem 2 always gives normal-form T2 in `v` and the averaged bound, regardless of the transient. But physical `(E1)` holds iff `g(F^kδ_0):=c_2(0+F^kδ_0)−B_L=0` for all `k`. If not, for every fixed `B` there is a fixed `k` with `c_k(F^kδ_0)≠B`, and the residual ratio `|c_k(F^kδ_0)−B|u_k/(1+log u_k)^M→∞` along shooting; no choice of constants repairs it.

**Exact saturated Gaussian model (`COUNTEREXAMPLE` in model class).** `M(θ,N,s)` on `Z^4`: `r_x=1+(θ+NR)a_x+b_{x+e}`, `t_x=s a_x b_{x+e}`, `W_{A,1}=Σr_xφ_x`, `W_{A,2}=Σt_xφ_x²`. Exact Gaussian integration gives `F_2=Σ(t_x+1/2 r_x²)` and `∂_{a_0}∂_{b_e}F_2|_0=θ+NR+s` (verified by exact rational polynomial expansion). Fix `N=1/4`, `s=1/20`, `R_*=1`, `θ:=B_L−3/10` (constant in `k`), `F(δ)=δ/2`. Then `c_2(R)=θ+R/4+1/20=B_*+ℓ_0(R)` is a single fixed affine functional, `c_2(0)=θ+1/20=B_L−1/4`? Careful in `R` coordinates: `c_2(1)=θ+1/4+1/20=B_L`, so in `δ=R−1` coordinates `c_2(δ)=B_L+δ/4`, `B_eff=c_2(0)=B_L`. Pure-Wilson `R_0=0` gives `δ_0=−1`, `δ_k=−2^{-k}`, and
`c_{2,k}=c_2(R_*+δ_k)=B_L−2^{-(k+2)}`, `k≥0` (`B_L−1/4,B_L−1/8,B_L−1/16,...`).
All of `(SI+)` (single fixed `c_2`, fixed `F`, fixed `b_k=A_L`), `(M1)-(M2)`, (C_const) with `M_0=1/2`, `B=B_L`, and `B_eff=B_L` hold; T2 in `v` and averaged `Σ|c_{2,k}−B_L|/u_k≤1/(2h)` hold. Yet for every fixed `B`, choose `k` with `2^{-(k+2)}≤|B_L−B|/2` (or `B=B_L` any `k`); then at that fixed step the scaled physical residual diverges like `|c_{2,k}−B|u_k/(1+log u_k)^M→∞`. At `u=10^{100},M=32,k=0`, `log10` ratio is `23.7468` (`>5×10^{23}`). Thus even `(SI+)` plus `B_eff=B_L` does not imply physical pointwise `(E1)` without centering; this realizes prior reports' transient obstruction inside the exact fixed-`θ` Gaussian class.

## 5. Sharp examples and finite arithmetic

1. **Alternating `c_k(0)=3/10,4/5` (`B=11/20`)** passes (C_const) with `M_0=1/4`; moving primitive `α_even=0, α_odd=−1/4, β=−1/2` gives fixed-coefficient CFN with `B=mean`; exact rational coboundary holds at both parities. Pointwise `B_eff(even)≠B_eff(odd)`; `(SI+)` not necessary.
2. **Summable `ε_k=2^{-k}`** passes with `B=0`, `α_k=2(1−2^{-k})`; moving CFN holds even though physical fixed-coordinate `(E1)` fails at every fixed `k`. (Clarifies a prior report E4.)
3. **Harmonic convergent `c_k(0)=B_L+1/(k+2)`** has `c_k(0)→B_L`, but `Σ_{k=0}^{N−1}1/(k+2)→∞` (exact `N=128` sum `4.440899>4`; numeric `N=1024` `6.510151>6.4`); no bounded moving primitive exists (for `B≠B_L` linear drift; for `B=B_L` harmonic divergence). Same for block drift `+1` on lengths `4,8,16,...` with partial sums `4,8,16,32,64` at `+` block ends. Convergence alone is insufficient.
4. **Periodic state-dependent coefficients** with `λ=1/2`, `b_even=4/5,b_odd=3/10`, `ℓ_even=1/3,ℓ_odd=−1/2`, `q_even=1/5,q_odd=−1/7`: exact primitive `a_even(δ)=−δ/9−(92/525)δ²`, `a_odd(δ)=1/4+4δ/9+(52/525)δ²`; exact coboundary at both parities, `L_c=11/14`, `C_a=51/28`, `Lip(a)=11/7`. On an exact rational orbit with `Ψ_k=1/(2u_k)`, `A=1/2`, `B=11/20`, explicit `C_θ=11/14`, `C_v=4553/70≈65.043`, `C_avg=241/28≈8.607`, all `|e_k|v_k²≤0.353<65.04` and `|S_N|≤C_avg/U_*` verify exactly (`M=0`, 6 steps); `M=32` inherited threshold discussion unchanged (T1 `log10 U_*≈29.79`, T2 `log10 h≈72.53`).
5. **Sharp hierarchy `T0<T1<T2<T3`:** T0 averaged bound always under M1'-M2'+(C_const); T1 forward containment with `B≤B_L`; T2 two-sided normal-form with `B=B_L`; T3 physical pointwise `(E1)` with (T_center). Exact witnesses: `B=B_L−1/2` (T1 not T2), `B=B_L+1` (exit), fixed-`θ` saturated Gaussian (T2 not T3).

## 6. Minimal local lemma `L_min^mov`, dependency DAG, and remaining OPEN roots

> `L_min^mov`: (L1) one-step expansion `β_{k+1}=A_L+c_k(δ_k)/u_k+r_k`, uniform Lipschitz `c_k`, `|r_k|≤C_r u_k^{-2}(1+log u_k)^M` (`M=32`); (L2) fixed contraction `F` in a fixed Banach norm, `Lip(F)≤ρ<1`, `δ_{k+1}=Fδ_k+Ψ_k`, `sup||Ψ_k||≤C_ψ/u_k`, `δ_0∈B_r`, tube closure; (L3) scalar (C_const) with canonical `B`; (L4) `B≤B_L` (T1) or `B=B_L` (T2); (T) optional `c_k(F^kδ_0)=B` for T3. Sufficiency is Theorems 1-3; each clause is necessary in exact model classes (Theorem 1 necessity for L3; block drift/harmonic failure; a prior report alternating `F_k` and `α<1` generation; a prior report free `B_eff`; fixed-`θ` Gaussian for T).

DAG (checked acyclic in `checks.py`, 23 nodes/25 edges): Smith `(B1)-(B3)`, `(B5′)`, `(OC)` → `(L1)`; `(F1-lin),(CH2)` → `(L2)`; `(SI+)` or moving condition → `(L3)` (with `(SI+_as)` absorbed into `(L1)`); `(L1)+(L2)+(L3)` → Theorem 1/2 CFN → T0/T1/T2; T2 + (T) → T3. Separate independent roots `E_seed`, `(I1)`, `(I2)`, UV transfer → mass gap; no L10/CFN node reaches them. Remaining actual-Wilson roots (all `OPEN`): `(SI+)` or scalar `(C_const)` for the actual block map; localized `(L1)` order-`g⁴` (`(O4b+)`,`(O4c)`,`(LOC2*)`) with uniform-in-`R`/torus constants; fixed-Banach-norm contraction `(F1-lin),(CH2)` and `O(1/u)` generation without `N_b` gates; coefficient comparison `B≤B_L`/`=B_L` (actual `B_eff` uncomputed; `B_eff=B_L` pure-Wilson is a `CONJECTURE`, independent of structural estimates); for literal physical `(E1)`, centering `c_k(F^kδ_0)=B`; plus Smith/Balaban print readings and `E,(I1),(I2)` untouched.

## 7. Checks, reproducibility, verdict

`python3 checks.py` (pure Python 3 stdlib; deterministic; no external files) → `checks_output.txt`: **SUMMARY PASS=124 FAIL=0**. Sections: S0 constants; S1 exact rational stationary/periodic/nonlinear coboundaries; S2 (C_const) sharp examples; S3 moving-CFN exact rational orbit and explicit `C_v=4553/70`, `C_avg=241/28`; S4 saturated transient sums, exact Gaussian mixed derivative `θ+NR+s`, symbolic `B_L` orbit `c_{2,k}=B_L−2^{-(k+2)}`, Decimal divergence ratio; S5 DAG acyclicity/no false ancestry; S6 inherited definition-conflict and `2^{-k}` rescue checks.

**Verdict labels.** Theorem 1 (correction of a prior report definition, exact iff characterization) `PROVED`; Corollary 1.1 `PROVED`; Theorem 2 and Corollary 2.1-2.2 `PROVED-CONDITIONAL` on named Smith/Balaban inputs; explicit `C_v,C_avg` and rational orbit checks `PROVED` algebra / `NUMERICAL` toy; Theorem 3, (T_center), saturated B_eff=B_L criterion `PROVED`; exact Gaussian model and saturated counterexample `COUNTEREXAMPLE` in model class (not 4D Wilson); harmonic/block-drift failures `PROVED`/`COUNTEREXAMPLE`; actual 4D SU(2) Wilson literal L10/E1/(SI+)/B_eff/`(O4c)`/`E`/mass gap `OPEN`.

**Credits (external inputs only; none closes L10 or gap).** Smith Zenodo 24094979 (CC-BY-4.0; unrefereed, Hypothesis 10.16 open); Balaban 1982/1984-88 RG papers; the external public October package `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0; existence only, no unique limit/mass gap), the external public Nov 15 informal note; Shoal `shoal/yang-mills-mass-gap` issues #8/#11; Alpoge-Sussman (`Yang--Mills-LLM-experiment`, no licence, cite only); Goldstein-Guevara 3D abelian Higgs `marikgoldstein/qed3-mass-gap` (Apache-2.0) and Hexagon 2611.00321v2/2611.00369v2 (CC-BY-4.0), `balaban-lean` (Apache-2.0); Francescato 3D SU(2) Hexagon 2612.00919v3/2612.03348v2 (CC-BY-4.0); Piazza-Shen 2610.35286, Shen 2611.39042, Nissim 2510.22788, Misumi 2612.00849; rStation papers (AI-generated, cite only, no licence); arhancanli, Yi Yu Zenodo 25530047 (no licence, cite only); da Silva Jr Zenodo 25508176 (MIT), One Cube v7 (CC-BY-4.0), v4 Preprints 202611.1282.v4; KITP statements 3-4; internal corpus prior reports.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
