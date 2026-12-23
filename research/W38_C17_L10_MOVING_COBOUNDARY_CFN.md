# Campaign C17 Synthesis: Normalization-Free Moving-Coboundary CFN, Exact Scalar Classification, Sharp Asymptotic (SI+), and Transient/Abel Audits for Literal L10

**Scope.** This is the integrated Opening-30/C17 report on the literal L10 / `(E1)` / `(L10-NF)` conditional chain for 4D SU(2) Wilson theory. All actual-Wilson statements remain `OPEN`; the theorems below are exact difference-equation/algebra theorems (`PROVED`), conditional transfers from named readings (`PROVED-CONDITIONAL`), or model-class counterexamples (`COUNTEREXAMPLE`). No breakthrough, existence, or mass-gap claim is made.

## 0. Bottom line

1. **Actual 4D SU(2) Wilson literal L10, `(E1)`, `(L10-NF)`, `(SI+)`, `B_eff≤B_L`/`=B_L`, and the Gaussian-orbit transient condition remain `OPEN`.** The repaired conditional chain is: named Smith/Balaban readings + one of the step-homogeneity/coboundary hypotheses + `L_min` clauses + `B_eff≤B_L` (containment) or `B_eff=B_L` (two-sided normal-form window), then Fatou/barrier yields `(T1)`/`(T2)`. Literal pointwise `(E1)` in the physical coordinate additionally needs the transient clause.

2. **New result (repair of the moving-CFN theorem and exact classification; `PROVED`).** The moving-coboundary theorem needs **no normalization** `a_k(0)=0`; requiring it is inconsistent with the exact periodic rescue and makes the theorem false. After dropping it:
   - **Theorem M1 (unnormalized moving CFN).** Under `(M1)-(M2)` and a bounded uniformly Lipschitz moving coboundary `a_{k+1}(F_kδ+Ψ_kδ)−a_k(δ)=c_k(δ)−B+θ_k(δ)`, `sup_k sup|a_k|≤C_a<∞`, `|θ_k|≤C_θ u_k^{-1}(1+\log u_k)^M`, the coordinate `v_k=u_k+a_k(δ_k)/u_k` obeys `v_{k+1}=v_k−A−B/v_k+e_k`, `|e_k|≤C_v v_k^{-2}(1+\log v_k)^M`, with explicit `C_v=4[6A(|B|+C_c+C_a)+2|B|C_a+2^M(C_r+4C_θ)]`. The coefficient `B` is unique.
   - **Theorem M2 (exact classification in the scalar affine-quadratic class; `PROVED`).** For `E=R`, `F(δ)=λδ` (`0<λ<1`), `c_k(δ)=b_k+ℓ_kδ+q_kδ²`, `sup_k|b_k|+|ℓ_k|+|q_k|<∞`, an exact (`θ≡0`) bounded moving coboundary `a_k(δ)=α_k+β_kδ+γ_kδ²` with coefficient `B` exists **iff** the centered partial sums `S_N=Σ_{k<N}(b_k−B)` are bounded in `N`. The linear/quadratic coefficients always have the explicit bounded solutions `β_k=−Σ_{n≥0}λ^nℓ_{k+n}`, `γ_k=−Σ_{n≥0}λ^{2n}q_{k+n}`, and then `α_k=S_k` works. Such `B` is unique and equals `lim_N N^{-1}Σ_{k<N}b_k`. Hence periodic `b_k` (coefficient = period mean), zero-mean bounded primitives, and `b_k−B=O(u_k^{-1}(1+\log u_k)^M)` (absorbed with `α=0`) all admit moving CFN; block-drift with unbounded centered partial sums admits none for any `B`.

3. **Campaign adjudication (`PROVED`).** "Fixed-coefficient CFN in `v`" has two inequivalent meanings:
   - **Stationary coordinate** `v_k=u_k+a(δ_k)/u_k` (`a` time-independent): exact `(SI+)` is sufficient, and the sharp asymptotic replacement `c_{2,k}=c₂+O(u_k^{-1}(1+\log u_k)^{32})` tube-uniformly is also sufficient; a nonzero fixed-step defect of size independent of `u_k` is not absorbable.
   - **Moving coordinate** `v_k=u_k+a_k(δ_k)/u_k`: bounded moving coboundary is the exact condition; `(SI+)` is sufficient but not necessary. The alternating `θ_k` model proves the distinction: stationary CFN fails for every `B`, while unnormalized `a_k(δ)=α_k−δ/2`, `α_even=0`, `α_odd=−1/4`, gives exact MC-CFN with `B=11/20`. Statements that `(SI+)` is necessary for fixed-coefficient CFN in `v` must therefore be read as requiring a stationary coordinate.

4. **Sharp asymptotic `(SI+)` theorem and rates (`PROVED-CONDITIONAL`).** Under stationary `(NF2)` and `(L1)`, the tube-uniform condition
   `sup_{R∈R_*+B_r}|c_{2,k}(R)−c₂(R)|≤C_0 u_k^{-1}(1+\log u_k)^{32}`
   is absorbed into `(NF1′)` with the same `M=32` remainder and `B_eff=c₂(R_*)` (`C_r' = C_r+C_0`). Rates: `u_k^{-1}(1+\log u_k)^β` is absorbed iff `β≤32` (at `M=32`); `u_k^{-α}` with `α<1` fails for every finite `M` at fixed-step shooting; `α=0` (including `k`-summable `2^{-k}`) also fails at fixed early step because `u_k→∞` along shooting. Tube uniformity is essential: a model with `c_{2,k}(0)≡1/20` but alternating slopes `7/20,3/20` has `B_eff(k)=2/5,1/5` with `c_{2,k}(0)` constant.

5. **Sharp Abel lemma (`PROVED`).** If `E_k=Σ_{j<k}ε_j`, `E_0=0`, `sup_k|E_k|≤M`, and `v_0>…>v_{N−1}>0`, then
   `|Σ_{j<N} ε_j/v_j| ≤ 2M/v_{N−1} − M/v_0 ≤ 2M/h`.
   The constant is **exactly optimal**: `ε_0=−M`, `ε_{N−1}=2M`, `ε_j=0` otherwise attains `2M w_{N−1}−M w_0` (and approaches `2M/h` as `v_0→∞`). Thus the coarse/averaged containment, window, and exit conclusions survive any bounded primitive `sup_N|Σ_{j<N}ε_j(δ_j)|≤M` with terminal shift `O(M/h)`, and the `2M` prefactor cannot be improved.

6. **Transient/saturated audit (`PROVED`/`COUNTEREXAMPLE`).** The exact block-map model `R_{k+1}=½R_k+1`, `R_0=0`, `c₂(R)=B_L−2+R`, `B_eff=B_L` satisfies exact `(SI+)` and has `c_{2,k}=B_L−2^{1−k}` (`B_L−2,B_L−1,B_L−½,…`). It has:
   - `inf_B sup_k |c_{2,k}−B|=1` (attained at `B_L−1`), so no fixed `B` satisfies pointwise raw-`u` `(E1)`;
   - `Σ_{k<N}2^{1−k}=4(1−2^{−N})<4`, so the averaged bound has sharp constant `4/h` (not `2/h`);
   - moving coordinate `a(δ)=−2δ` restores fixed-`B_L` CFN and the two-sided window; centered `R_0=R_*=2` gives `c_{2,k}≡B_L` and literal `(E1)`.
   The corrected transient-layer length is `k_*=max(0,⌈[log(C_{a,1}u_0)−log C_r−M log(1+log U_*)]/|\log ρ|⌉)`, with `C_{a,1}=‖ℓ‖r/(1−ρ)+‖Q‖r²/(1−ρ²)`; the earlier prose `k_*=55` at `M=32,u_0=200` is an erratum (`k_*=0`).

7. **Minimal local lemma `L_min` (final consolidated, `PROVED-CONDITIONAL` sufficiency; every clause has a model-class witness).**
   - `(L0s)` stationary step-homogeneity `c_{2,k}≡c₂` or tube-uniform asymptotic `O(u_k^{-1}(1+\log u_k)^{32})`, lock `b_k≡A_L`; **or** `(L0m)` bounded moving coboundary with coefficient `B` and `θ=O(u_k^{-1}(1+\log u_k)^M)`.
   - `(L1)` one-step expansion `β^B_{k+1}=A_L+c_k(R_k)/u_k+r_k`, `c_k(δ)=B_k+ℓ_k(δ)+Q_k(δ,δ)` (or Lipschitz), `|r_k|≤C_r u_k^{-2}(1+\log u_k)^{32}`.
   - `(L2)` fixed-Banach-norm contraction `δ_{k+1}=F_k(δ_k)+Ψ_k(δ_k)`, `F_k(0)=0`, `Lip(F_k)≤ρ<1`, `sup‖Ψ_k‖≤C_ψ/u_k` (`p=1` critical), `ρr+C_ψ/U_*≤r`, `δ_0∈B_r`.
   - `(L3)` coefficient inequality `B≤B_L` (forward containment `(T1)`) or `B=B_L` (two-sided normal-form window `(T2)`).
   - `(T)` transient clause for literal raw-`u` `(E1)`: `c_k(R_*+F_k^{∘k}δ_0+R_*−R_*)=B` along the Gaussian orbit, or `δ_0=0`; otherwise only normal-form/averaged conclusions hold.
   No clause follows from the others: drop `(L0s)` → alternating `θ_k`; drop `(L0m)` boundedness → block drift; drop `(L1)` order → Smith `O(u^{-1}\log^{20}u)` ratio `10^{141.3}`/`10^{65.65}`; drop `(L2)` fixed norm → `q_t=1`/Jordan tail; drop `(L3)` → free-`B_eff` model; drop `(T)` → saturated model above.

8. **Constants.** `c_G=11/(3π²)=0.371511006688…`, `c_*=17/(3π⁴)=0.058173899…`, `γ₂=51/121`; `A_L=c_G\log L`, `B_L=c_*\log L`, `B_L/A_L=17/(11π²)`. For `L=3`: `A_L=0.408146557323525`, `B_L=0.063910560808055`; for `L=13`: `A_L=0.952906917895741`, `B_L=0.149213105997897`. Stationary cohomology sharp constants: `C_a^+=‖ℓ‖r/(1−ρ)+‖Q‖r²/(1−ρ²)`, `L_a^+=‖ℓ‖/(1−ρ)+2‖Q‖r/(1−ρ²)` (improving both `Q` denominators from `1−ρ` to `1−ρ²`; attained at `δ=±r` in the scalar linear model). Moving-CFN constant `C_v` as in §2. Thresholds (route envelopes, `NUMERICAL`): `T1 log10 U_*=29.793` (`L=13`) / `30.032` (`L=3`); `T2 72.526`; `T5 70.896`; `T3 420.376`; `T4 28.899`.

## 1. Setup and conditional chain

Pinned dictionary (`QUOTE`/`PROVED`): `G=SU(2)`, odd block factor `L≥13` (`L=3` illustrative), `u_k=g_k^{-2}=β_W=4x`, `u_{k+1}=u_k−β^B_{k+1}` with Smith's infinite-volume increment. The three inequivalent targets are:
- `(T1)` forward containment under `B_eff≤B_L`;
- `(T2)` two-sided normal-form window under `B_eff=B_L` in `v`;
- `(T3)` literal pointwise `(E1)` in physical `u`, strictly stronger and requiring the transient clause.

The repaired conditional theorem under `(SI+)` (or `(SI+)_{as}^{32}`) states: given named readings `(B1)-(B3)(d), (B5′), (F1-lin), (CH2), (OC)=(O4a,O4b+,O4c)` and uniform-in-`R` `(O4c)`/embedding on `R_*+B_r`, there are `r,U_*,ρ,C_r,C_ψ` and a single `B_eff=c₂(R_*^G)` such that for `δ_0=R_0−R_*^G∈B_r`:
```
(NF1') β^B_{k+1}=A_L+c(δ_k)/u_k+r_k, c(δ)=B_eff+ℓ(δ)+Q(δ,δ), |r_k|≤C_r u_k^{-2}(1+\log u_k)^{32};
(NF2)  δ_{k+1}=Lδ_k+Ψ_k(δ_k), Lip(L)≤ρ<1, sup_{B_r}||Ψ_k||_*≤C_ψ/u_k;
(NF3)  ρr+C_ψ/U_*≤r;
(NF4)  (|B_eff|+||ℓ||r+||Q||r²)/U_*+C_r U_*^{-2}(1+\log U_*)^{32}≤A_L/2.
```
`a(δ)=−Σ_{n≥0}[c(L^nδ)−B_eff]` (or `F^nδ` for nonlinear contraction `F`) gives `a(Lδ)−a(δ)=c(δ)−B_eff`; `v=u+a(δ)/u` obeys `v_{k+1}=v_k−A_L−B_eff/v_k+e_k` with explicit remainder; `(NF1′)-(NF4)` plus `(T1)/(T2)` follows from `L10_LITERAL` Lemmas 3.3-3.5. `(F2)` is unused; the domain must be `δ_0∈B_r`, not `R_0∈B_r`. For actual Wilson all analytic readings and `B_eff` remain `OPEN`.

## 2. Repaired moving-coboundary CFN theorem and normalization erratum

**Erratum (`PROVED`/`COUNTEREXAMPLE`).** The prior moving-CFN theorem assumed `a_k(0)=0`. Its alternating rescue used `a_k(δ)=α_k+βδ`, `β=−1/2`, `α_even=0`, `α_odd=−1/4`, so `a_odd(0)=−1/4≠0`. The two requirements are inconsistent: with `a_k(0)=0`, the coboundary at `δ=0` gives `0=c_k(0)−B+θ_k(0)`; for `c_even(0)=3/10`, `c_odd(0)=4/5`, every `B` leaves `|θ_k(0)|≥1/4` at one parity, impossible when `|θ_k|≤C_θu_k^{-1}(1+\log u_k)^M→0` along shooting (`>10^{21}` times the envelope at `u=10^{100}`, `M=32`). Removing `a_k(0)=0` makes the proof and both periodic rescues valid.

**Theorem M1.** Let `(M1)` `β^B_{k+1}=A+c_k(δ_k)/u_k+r_k`, `c_k(δ)=c_k(0)+ℓ_k(δ)+Q_k(δ,δ)`, `|r_k|≤C_r u_k^{-2}(1+\log u_k)^M`, `sup_k‖ℓ_k‖≤L1`, `sup_k‖Q_k‖≤L2`, `C_c=sup|c_k|<∞`; `(M2)` `δ_0∈B_r`, `δ_{k+1}=F_k(δ_k)+Ψ_k(δ_k)`, `F_k(0)=0`, `Lip(F_k)≤ρ<1`, `sup‖Ψ_k‖≤C_ψ/u_k`, `ρr+C_ψ/U_*≤r`. Assume there are `B∈R`, `a_k:B_r→R`, `θ_k` with `sup_k sup|a_k|≤C_a<∞`, `sup_k Lip(a_k)≤L_a<∞`, and
```
a_{k+1}(F_k(δ)+Ψ_k(δ))−a_k(δ)=c_k(δ)−B+θ_k(δ),   |θ_k(δ)|≤C_θu_k^{-1}(1+\log u_k)^M.
```
If `U_*≥max(4,3A,4C_a)` and `(|B|+C_c+C_a)/U_*+C_vU_*^{-2}(1+\log U_*)^M≤A/2`, then `v_k=u_k+a_k(δ_k)/u_k` satisfies `|v_k−u_k|≤C_a/u_k`, `u_k/2≤v_k≤2u_k`,
```
v_{k+1}=v_k−A−B/v_k+e_k,   |e_k|≤C_v v_k^{-2}(1+\log v_k)^M,
C_v=4[6A(|B|+C_c+C_a)+2|B|C_a+2^M(C_r+4C_θ)].
```
*Proof.* Substitute `u_{k+1}−u_k=−A−c_k/u_k−r_k` and the coboundary; the algebra is identical to the original moving calculation and uses no value of `a_k(0)`. `B` uniqueness: two solutions give bounded `h_k=a'_k−a_k` with increments at `δ=0` equal to `(B−B')+O(u_k^{-1}(1+\log u_k)^M)` (the `Ψ_k(0)` term is Lipschitz-small); summing `N` terms, boundedness forces `B=B'` because `Σ_{k<N}u_k^{-1}(1+\log u_k)^M=o(N)`.

**Theorem M2 (exact classification).** Take `E=R`, `F_k(δ)=λδ`, `λ∈(0,1)`, `Ψ_k≡0`, `c_k(δ)=b_k+ℓ_kδ+q_kδ²` uniformly bounded, `θ≡0`. A bounded sequence `a_k(δ)=α_k+β_kδ+γ_kδ²` solves `a_{k+1}(λδ)−a_k(δ)=c_k(δ)−B` for all `k` and `|δ|≤r` iff `S_N=Σ_{k<N}(b_k−B)` is bounded in `N` (the `δ,δ²` coefficients are always solvable). Proof: compare coefficients:
```
α_{k+1}−α_k=b_k−B,   λβ_{k+1}−β_k=ℓ_k,   λ²γ_{k+1}−γ_k=q_k.
```
`β_k=−Σ_{n≥0}λ^nℓ_{k+n}` is bounded by `sup|ℓ|/(1−λ)` and satisfies `λβ_{k+1}−β_k=ℓ_k`; similarly `γ_k=−Σ_{n≥0}λ^{2n}q_{k+n}`. The constant equation has bounded solution iff the partial sums `S_N` are bounded; then `α_k=S_k` works. Averaging gives `N^{-1}Σ_{k<N}b_k=B+S_N/N→B`; conversely bounded partial sums of `b_k−B` give the Cesàro mean `B`. ∎

**Consequences.** Periodic `b_k`: `B` = period mean, bounded partial sums (alternating `θ_k` model gives `B=11/20`, `α` as above); zero-mean bounded primitives work; block drift `δ_k=+1` on blocks of length `M_j=2^{j+2}` and `−1` on the next equal block has centered partial sums `M_j→∞`, so no bounded moving coboundary exists for any `B` (consistent with the `h−u_N` drift `0.078,0.152,0.291,…,3.877`). With `θ` tolerance, the constant equation becomes bounded `α_k` with `|α_{k+1}−α_k−(b_k−B)|≤C_θu_k^{-1}(1+\log u_k)^M`; in particular any `b_k−B=O(u_k^{-1}(1+\log u_k)^M)` works with `α=0`.

## 3. Stationary vs moving CFN and sharp asymptotic (SI+)

**Proposition S (`PROVED`, scalar/Lipschitz class).** Let `c_k(δ)=c₂(δ)+ε_k(δ)` with fixed `F,Ψ_k` and `|ε_k|≤C_c` on `B_r`. A single time-independent coordinate `v=u+a(δ)/u` with `a(Fδ)−a(δ)=c₂(δ)−B` gives a fixed-`B` CFN remainder `O(u^{-2}(1+\log u)^M)` iff `ε_k(δ_k)/u_k` is absorbable, i.e. `sup_{B_r}|ε_k|≤C_0u_k^{-1}(1+\log u_k)^M`. Sufficiency: abs orb `C_0u_k^{-2}(1+\log u_k)^M` into `C_r` by `C_r'=C_r+C_0`. Necessity: a nonzero fixed-step `ε_k` independent of `u_k` yields ratio `|ε_k|u_k/(1+\log u_k)^M→∞` along exact shooting. This is the exact content of `(SI+)` and its asymptotic weakening `(SI+)_{as}^{M}`. The moving theorem (M1)/(M2) replaces this by a time-dependent `a_k`; hence no contradiction with the alternating-`θ_k` rescue.

**Rate classification (`PROVED`/`COUNTEREXAMPLE`).** For `ε_k=C u_k^{-α}(1+\log u_k)^β` at fixed early step along shooting:
- `α>1`, or `α=1, β≤32`: absorbed at `M=32` (more generally `β≤M`);
- `α=1, β>32`: fails at `M=32`, passes at `M=β`;
- `α<1`: fails for every finite `M` (e.g. `α=1/2` eventually exceeds at `u≈10^{165}`, so finite-`u` checks can mislead);
- `α=0`: fails for every finite `M` and every fixed `k` (including `2^{-k}`; at `k=10,u=10^{120},M=32` the ratio is `>10^{20}`).
**Tube-uniformity counterexample (`COUNTEREXAMPLE`).** In the local Gaussian model `c_{2,k}(R)=1/20+N_kR`, `N_even=7/20`, `N_odd=3/20`, one has `c_{2,k}(0)=1/20` for all `k`, yet `B_eff(k)=2/5,1/5` (reference `c₂(R)=1/20+R/4` gives `3/10`) and uniform-in-`R` gap `3/10` on `[-1,3]`. Pointwise convergence at `R=0` is insufficient.

## 4. Sharp Abel lemma and averaged/coarse survival

Let `E_0=0`, `E_k=Σ_{j<k}ε_j`, `sup_k|E_k|≤M`, and `v_0>…>v_{N−1}>0`, `w_j=1/v_j` increasing. Summation by parts gives
```
Σ_{j=0}^{N−1} ε_j w_j = E_N w_{N−1} − Σ_{j=1}^{N−1} E_j (w_j−w_{j−1}),
|Σ_{j<N}ε_j/v_j| ≤ M w_{N−1}+M(w_{N−1}−w_0) = 2M/v_{N−1}−M/v_0 ≤ 2M/h.
```
The bound is sharp: with `ε_0=−M`, `ε_{N−1}=2M`, all other `ε_j=0`, the partial sums lie in `[−M,M]` (`E_1=…==E_{N−1}=−M`, `E_N=M`) and equality holds. In the CFN/Fatou comparison, a bounded-primitive defect contributes an accumulated forcing bounded by `2M/h` (`O(M/(A_Lh))` in the Fatou coordinate), so `(T1)` containment, `(T2)` two-sided window, and exit for `B>B_L` survive with enlarged `C_h^†`; the constant `2M` is optimal. A nonzero mean `ε_j` gives partial sums growing linearly and is fatal to the coarse thresholds.

## 5. Transient control and saturated `B_eff=B_L`

The model `R_{k+1}=½R_k+1`, `R_0=0`, `R_*=2`, `c₂(R)=B_L−2+R`, `β_{k+1}=A_L+c₂(R_k)/u_k` satisfies `(SI+)` exactly (one fixed `c₂`), has `B_eff=c₂(R_*)=B_L`, `δ_k=R_k−R_*=−2^{1−k}`, `c_{2,k}=B_L−2^{1−k}`, `a(δ)=−2δ`, `v=u+a/u`. It proves:
- **pointwise obstruction:** `inf_B sup_k|c_{2,k}−B|=1` and for every fixed `B` the raw-`u` residual ratio diverges at some early fixed step (`>10^{24}` at `u=10^{100},M=32`), so `(T1)/(T2)` do not imply literal physical `(E1)`;
- **centering:** `R_0=R_*=2` gives `c_{2,k}≡B_L`, restoring literal `(E1)` with `B=B_L,M=0`; more generally `(E1)` holds iff `c_k` is constant along the Gaussian orbit;
- **averaging:** `Σ_{k<N}(c_{2,k}−B_L)/u_k` is bounded by `4/h` (sharp envelope `Σ_{k<N}2^{1−k}=4(1−2^{−N})<4`);
- **transient layer:** with `δ_k=F^kδ_0+η_k`, `‖η_k‖≤C_ψ/((1−ρ)u_k)`, `|a(F^kδ_0)|≤C_{a,1}ρ^k`, the transient is absorbed into the `M`-remainder for
```
k_*(u_0)=max(0, ⌈[log(C_{a,1}u_0)−log C_r−M log(1+log U_*)]/|log ρ|⌉),
C_{a,1}=||ℓ||r/(1−ρ)+||Q||r²/(1−ρ²).
```
The formula grows as `log u_0/|log ρ|` (so fixed-orbit centering after `k_*` is compatible with failure of uniform-in-history raw-`u` `(E1)`); at `M=32,u_0=200`, `k_*=0` (the inherited prose `k_*=55` is an erratum; `k_*=55` was from the `M=0` run). `C_r` shifts `k_*` by `log C_r/|log ρ|`.

## 6. Minimal local lemma and dependency DAG

The consolidated `L_min` clauses are listed in §0.7; sufficiency is `PROVED-CONDITIONAL` on `(L0s)` or `(L0m)` and the named Smith/Balaban readings; clause necessity is `COUNTEREXAMPLE` in the stated model classes. The acyclic dependency structure (all edges prerequisite → consumer; verified by topological sort in the checks) is:
```
C0 constants ──► T1_contain, T2_window
A0 named readings ──► A1_Lmin_L1, A2_Lmin_L2
Coh_Thm2 ──► MoveCFN_M1, AsymSI_S3
MoveCFN_M1 ──► MoveClass_M2, Adj_SC_MC, Fatou_L10
MoveClass_M2 ──► Adj_SC_MC
A1_Lmin_L1 + A2_Lmin_L2 ──► AsymSI_S3
AsymSI_S3 ──► Fatou_L10
Abel_S5 ──► Avg_bound, Fatou_L10
SatTrans_S6 ──► T3_rawE1, Avg_bound
Fatou_L10 ──► T1_contain, T2_window, T3_rawE1
A1_Lmin_L1 + A2_Lmin_L2 + Adj_SC_MC ──► Open_sigma_Wilson (four open inputs)
Open_sigma_Wilson ──► T1_contain, T2_window, T3_rawE1
```
Open roots for actual Wilson: `(SI+)`/`(SI+)_as^{32}`/bounded moving coboundary; named readings and print verification; localized `(LL1)`; `B_eff≤B_L`/`=B_L`; transient constancy `c₂(R_k^G)≡B`. No cycle and no actual-Wilson closure is claimed.

## 7. Exact checks and reproducibility

`checks.py` (pure Python 3 stdlib: `fractions`, `decimal`, `math`; deterministic; reads no files) → `checks.log`: **PASS/FAIL summary printed on run; all sections PASS** (S0 constants; S1 normalization erratum and repaired moving CFN; S2 exact classification incl. periodic, zero-mean, block drift, tolerance; S3 stationary-vs-moving adjudication and sharpened cohomology constants; S4 sharp asymptotic rates and tube-uniform counterexample; S5 sharp Abel lemma/extremal sequence; S6 saturated transient model, minimax and `k_*`; S7 `L_min` witness arithmetic; S8 DAG acyclicity). All identities are exact `Fraction`/`Decimal` checks; floating-point quantities are display-only `NUMERICAL` checks.

## 8. Exact status labels

`PROVED`: Theorem M1 (normalization-free moving CFN + explicit `C_v` and uniqueness); Theorem M2 scalar affine-quadratic classification; Proposition S stationary equivalence; sharp Abel lemma and optimality; sharpened cohomology constants; saturated-model identities, minimax `1`, partial sums `4(1−2^{-N})`, `k_*` formula; contractivity/parameter arithmetic. `PROVED-CONDITIONAL`: repaired Theorem T under `(SI+)`/`(SI+)_{as}^{32}` + named readings; `L_min` sufficiency; `(T1)/(T2)` conditional transfers. `COUNTEREXAMPLE` (model class only): alternating `θ_k` stationary failure and unnormalized rescue; normalized `a_k(0)=0` obstruction; tube-uniformity `N_k` model; block drift; saturated transient model. `NUMERICAL`: threshold roots T1-T5 and finite-orbit displays. `OPEN`: actual 4D SU(2) Wilson `(SI+)`/coboundary, `B_eff≤B_L`/`=B_L`, transient condition, literal L10/`(E1)`/`(L10-NF)`, mass gap, and all named readings.

**External credit (comparators only; none closes L10):** November 2026 4D Yang-Mills Lean package `yang-mills-group/YM` (commit `319ecd5274241200b27bb5b143a59133fd670ea6`, Apache-2.0; existence only, no unique infinite-volume limit, no mass gap; all-orders MS-bar matching outside scope); Alpöge-Sussman (no licence; cite only); Shoal `shoal/yang-mills-mass-gap` issues #8/#11 (verification only); Smith Zenodo 24094979 (CC-BY-4.0; conditional, one-box defect open); da Silva Jr Zenodo 25508176 (MIT; seed open); Goldstein-Guevara 3D scalar QED3 (Apache-2.0/CC-BY-4.0) and Francescato 3D SU(2) (CC-BY-4.0) are lower-dimensional comparators; rStation arXiv/preprints and unlicensed repos cite only; no unlicensed material copied.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
