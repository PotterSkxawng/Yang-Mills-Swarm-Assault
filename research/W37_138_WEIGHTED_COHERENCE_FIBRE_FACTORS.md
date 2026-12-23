# Weighted coherence (W) vs M2 and compressed Schur: exact fibre-factor equivalence, bilinear criterion, and RP leakage

**Slot:** report (S Scout, Opening 15) · **Date:** 2026-12-23
**Scope:** exact finite-dimensional algebra and finite testbeds for the weighted-coherence criterion `(W)` versus the Schur leakage bound M2 `κ≤K/n'^2` in the block-averaging/SDPI architecture. **No actual 4D SU(2) Wilson proof is claimed:** actual-Wilson M2/`(W)` remains `OPEN`. All checks are pure Python 3 stdlib (`checks.py`, **130 PASS / 0 FAIL** in the slot directory `the working archive`).

**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`.

---

## 0. Summary

1. **Sharp fibre-factor chain (`PROVED`).** For the fine-cube operator `T=n'^{-4}Σ_x(I-P'_x)=[[A,C],[C*,D]]` on `H_c⊕H_v`, with `D≻0`, `κ=||A^{-1/2}CD^{-1}C*A^{-1/2}||`, `κ_A=||C*A^{-1/2}||²=sup_g||Σ_x w_x(g)||²/(n'^8 A(g))`, `τ=λ_max(D)`, `α_D=λ_min(D)^{-1}`, `α=||T^{-1/2}PT^{-1/2}||`, and `c0=|X'|/n'^4=(L/n)^4`,
   \[
   c_0^{-1}\kappa_A\le\tau^{-1}\kappa_A\le\kappa\le\alpha_D\kappa_A\le\alpha\kappa_A .
   \tag{1}
   \]
   On a fixed-aspect legal torus `c0` is finite, `τ≤c0`, and `α_D≤α`. Hence M2 (`κ≤K'/n'^2`) implies `(W)` (`κ_A≤K/n'^2`) unconditionally with `K=c0K'`; `(W)` plus a uniform fibre margin `α_D≤α_0` implies M2 with `K'=α_0K`. With `τ≤τ_0` and `α_D≤α_0` both, M2 and `(W)` are equivalent up to explicit fibre constants. Neither constant can be dropped in general: exact abstract blocks S1 (`A=1,C=1/n',D=1/n'^2`) satisfy `(W)` with `K=1` but have `κ=1`; S2 (`A=1,C=1,D=n'^2`) satisfy `κ=1/n'^2` but violate `(W)` uniformly.

2. **Direct compressed-operator criterion (`PROVED` equivalence, not a shortcut).** With `S=A−CD^{-1}C*`, `κ=1−λ_min(A^{-1/2}SA^{-1/2})`, and for every `ε≥0`,
   \[
   \kappa\le\varepsilon
   \iff S\succeq(1-\varepsilon)A
   \iff 2|\langle Jg,Th\rangle|\le\varepsilon\langle Jg,TJg\rangle+\langle h,Th\rangle
   \quad\forall g\in H_c,\ h\in H_v,
   \tag{2}
   \]
   equivalently `2|Σ_x⟨R_xJg,R_xh⟩|≤εΣ_x||R_xJg||²+Σ_x||R_xh||²`. The undressed direct criterion `κ_A≤K_0/n'^2` is the special case obtained by bounding `D^{-1}` with `α_D`; it is equivalent to M2 only with the fibre margin.

3. **Wilson `V₂` normalization (`PROVED` arithmetic; full 4D anchor check `n'=4`).** For the single coarse plaquette `g=χ_{1/2}(V_{∂[0,2]^2})`, `A_0(g)=((n'+1)(n'+3))/n'^2→1`, and the order-`β_W²` six-link channel has
   `N_2=n'^4(2n'^2−2n'+1)/128`, `D_2=n'^2(2n'−1)/128`, `R_coh^{(2)}=N_2/D_2∼n'^3`, while the weighted quotient
   `N_2/(n'^6 A_0)→1/64`. Raw `R_coh≤Cn'^2` is dead; the `V₂` channel meets the weighted `1/n'^2` target scale with coefficient `1/64`.

4. **Product-Gaussian and RP testbeds.** In the exact product-Gaussian trial `g=c²−1`, `R_coh=(2/3)n'^3` but `A(g)=(2n'+1)/n'`, `κ_A=1/(2n'(2n'+1))`, and the exact 2×2 compressed vertical quadratic sector gives `κ(g)=1/(2n'+1)²` (`κ(g)/κ_A=2n'/(2n'+1)<1`); `(W)` holds with `K=1/4`. In contrast, the nonlocal reflection-positive block/fibre Gaussian (covariance `I+(1/N)J_{2N}`) has constant-sector leakage
   `κ_c(ρ)=(1−r)²/((1+r)(5+r))`, `r=ρ/(3−2ρ)`, `κ_c(1/16)=675/3619>0`, `κ_A=675/69184` (`κ_c=κ_A/τ` in the constant sector). Dense full-operator computation confirms `κ_max=κ_c(ρ)` to `<5e-16` for six `(N,V,shape)` models (`N=8,16`; `V=1,2,4`; values `675/3619, 147/851, 27/187, 3/35`). This RP law fails both M2 and `(W)` for every fixed constant `K` at large `n'`; it is all-to-all (nonlocal), so it refutes positivity/RP-only proofs, not Wilson locality.

5. **Status (`OPEN`).** Actual 4D SU(2) Wilson M2/`(W)` at fixed `β_W>0`, all coarse `g`, all orders, all intermediate tower laws, and a uniform fibre margin `α_D=λ_min(D)^{-1}≤α_0` remain open. No local finite-range non-Wilson model with persistent positive `κ` is known. The nearest external results (Piazza-Shen 2D LSI; Francescato 3D SU(2) purity; rStation strong-coupling LSI/purity; Misumi `R²×T²` flux gap; Grover/an external public claim purity bootstrap) are `CLAIMED`/method analogies only and give no 4D Wilson bound; survey credit to report and `external_research/HANDOFF.md`.

---

## 1. Exact fibre-factor theorem (`PROVED`)

Notation as in the block-averaging/SDPI literature: `Jg=g∘c`, `Q=E[·|c]`, `P=I−Q`, `P'_x` fine-cube conditional expectation, `R_x=I−P'_x`, `w_x(g)=P P'_x Jg=−P R_xJg`, `T=n'^{-4}Σ_x R_x=[[A,C],[C*,D]]` on `H_c⊕H_v`. Thus `A(g)=⟨Jg,TJg⟩=n'^{-4}Σ_x||R_xJg||²`, `C*g=P T Jg=−n'^{-4}Σ_x w_x(g)`, and
`κ=||D^{-1/2}C*A^{-1/2}||²`, `κ_A=||C*A^{-1/2}||²`; `(W)_K` is exactly `κ_A≤K/n'^2`.

**Theorem 1.** Assume `D≻0`. With `τ=λ_max(D)`, `α_D=λ_min(D)^{-1}`, `c0=|X'|/n'^4=(2L/n')^4=(L/n)^4`, `α=||T^{-1/2}PT^{-1/2}||`,
\[
c_0^{-1}\kappa_A\le\tau^{-1}\kappa_A\le\kappa\le\alpha_D\kappa_A\le\alpha\kappa_A.
\]
*Proof.* `T≤c0I` because it is an average of `|X'|` orthogonal projections `I−P'_x` scaled by `n'^{-4}`, so `D≤τI≤c0I`. Then `τ^{-1}I≤D^{-1}` gives `κ_A/τ≤κ` (and `κ_A≤c0κ`), while `D^{-1}≤α_DI` gives `κ≤α_Dκ_A`. The block inverse identity `(T^{-1})_{vv}=(D−C*A^{-1}C)^{-1}≥D^{-1}` (continuity if `A` is only semidefinite) gives `α=λ_max((T^{-1})_{vv})≥λ_max(D^{-1})=α_D`. ∎

**Consequences.** On a fixed-aspect legal tower `L/n` is constant, so `c0` is fixed: `M2(K')⇒(W)_{c0K'}` without fibre hypotheses; `(W)_K` + `sup_jα_{D,j}≤α_0 ⇒ M2(α_0K)`. If `sup τ≤τ0` and `sup α_D≤α0`, then `τ0^{-1}κ_A≤κ≤α0κ_A`, so M2 and `(W)` are equivalent up to explicit fibre factors. Sharpness (`PROVED` arithmetic for `n'=4,8,16`): S1 gives `κ_A=1/n'^2` but `κ=1`; S2 gives `κ=1/n'^2` but `κ_A=1` (uniform `(W)` fails as `τ=n'^2`). Thus `(W)` is not a strictly easier target; the only genuinely missing input is a uniform lower bound `λ_min(D)≥1/α_0` along the tower/intermediate laws (`OPEN`).

**Reconciliation.** Reports saying `(W)` and M2 are "equivalent up to fibre factors" (`c0,α_D,τ`) are correct; the abstract S1/S2 counterexamples show the fibre factors cannot be omitted. On legal tori `τ≤c0` is automatic and `c0` is fixed by aspect ratio.

---

## 2. Direct compressed-operator criterion (`PROVED`)

Let `S=A−CD^{-1}C*`. Since `T≥0`, `S≥0`, `A^{-1/2}SA^{-1/2}≤I`, and `κ=1−λ_min(A^{-1/2}SA^{-1/2})`.

**Theorem 2.** For `ε≥0` the following are equivalent:
(i) `κ≤ε`;
(ii) `S⪰(1−ε)A`;
(iii) `2|⟨Jg,Th⟩|≤ε⟨Jg,TJg⟩+⟨h,Th⟩` for all `g∈H_c,h∈H_v`;
(iv) `2|Σ_x⟨R_xJg,R_xh⟩|≤εΣ_x||R_xJg||²+Σ_x||R_xh||²` for all `g,h`.

*Proof.* (i)⇔(ii) is `κ=λ_max(I−A^{-1/2}SA^{-1/2})`. For (ii)⇔(iii), `S⪰(1−ε)A` iff `⟨g,Ag⟩−⟨C*g,D^{-1}C*g⟩≥(1−ε)⟨g,Ag⟩`; the minimum over `h` of `⟨g,Ag⟩−2Re⟨Jg,Th⟩+⟨h,Th⟩` is `⟨g,Ag⟩−⟨C*g,D^{-1}C*g⟩`, and the inequality for all scalings of `(g,h)` is equivalent to the stated symmetric form. (iv) is (iii) multiplied by `n'^{-4}`. ∎

The undressed direct criterion `(D2): κ_A≤K_0/n'^2` follows from (iii) by replacing `D` with `τI` (equivalently `D^{-1}` by `α_DI`). Exact scalar 2×2 and 12 random 3×3 PSD blocks verify `κ_A/τ≤κ≤α_Dκ_A≤ακ_A` and `sup_{g,h}2|⟨g,Ch⟩|/(A(g)+D(h))=√κ`.

**Wilson testbed.** First-order all-`g` raw coherence is `R_coh^{(1)}≤36n'^2` (report, product-Haar fibre ANOVA), but at order `β_W²` the exact six-link flat-face channel gives `R_coh^{(2)}∼n'^3`, killing `R_coh≤Cn'^2`; its weighted value is `κ_A^{(2)}∼β_W^4/(64n'^2)` (see §3). Actual all-order Wilson criterion (iii)/(iv) is `OPEN`.

---

## 3. Wilson single-plaquette normalization (`PROVED`; full 4D anchor check)

For `g=χ_{1/2}(V_{∂[0,2]^2})` (`||g||²=1`) in the base-link cube convention, exhaustive 4D anchor enumeration at `n'=4` (`L=8, side=16`, `65536` anchors) gives exactly `560=n'^2(n'+1)(n'+3)` touching anchors, confirming
\[
A_0(g)=\frac{(n'+1)(n'+3)}{n'^2}\longrightarrow1,\qquad
N_2=\frac{n'^4(2n'^2-2n'+1)}{128},\qquad
D_2=\frac{n'^2(2n'-1)}{128},
\]
\[
R_{\rm coh}^{(2)}=\frac{N_2}{D_2}=\frac{n'^2(2n'^2-2n'+1)}{2n'-1}\sim n'^3,\qquad
\frac{N_2}{n'^6A_0}=\frac{2n'^2-2n'+1}{128(n'+1)(n'+3)}\longrightarrow\frac1{64}.
\tag{3}
\]
Formula table checked for `n'=4,6,8,16,64`. This resolves a factor-4 normalization slip (`A_0→1/4`, quotient `1/16`) in earlier notes; the correct limits are `A_0→1`, quotient `1/64`.

---

## 4. Exact testbeds

### 4.1 Product Gaussian (`PROVED` exact Fractions)
`φ_0,φ_1` iid `N(0,1)`, `c=(φ_0+φ_1)/√2`, `d=(φ_1−φ_0)/√2`, `g=c²−1`.
- `w_+=(2cd+d²−1)/4`, `w_-=(−2cd+d²−1)/4`; `||w_±||²=3/8`, `||w_++w_-||²=1/2`, `R_coh=(2/3)n'^3`.
- `A(g)=(2n'+1)/n'`, `||C*g||²=1/(2n'^2)`, `κ_A=1/(2n'(2n'+1))`, `(W)` with `K=1/4`.
- Exact 2×2 compressed sector on `span{d²−1,cd}`: Gram `diag(2,1)`, anchor matrices `M_A=[[3/2,1/2],[1/2,1/2]]`, `M_B=[[3/2,−1/2],[−1/2,1/2]]`, compressed `D=diag(9/4,1)` at `n'=4`; exact solve gives `κ(g)=1/(2n'+1)²` (`n'=4..256`), so `κ(g)/κ_A=2n'/(2n'+1)<1` and `n'^2κ(g)→1/4`.
This local RP scalar Gaussian refutes raw `R_coh≤Cn'^2` but satisfies `(W)`/M2 at the target scale.

### 4.2 Reflection-positive nonlocal Gaussian (`PROVED` constant sector; `NUMERICAL` dense full operator)
Model: `2N` variables `(c_i,d_i)`, covariance `I+(1/N)J_{2N}` (eigenvalues `1` mult `2N−1`, `3` mult `1`; positive; reflection-positive `C_{A,θA}=(1/N)J≥0`), `V`-block cubes (`ρ=V/N`), fine form `M_fine=ρI+[N(3N−2V)]^{-1}Σ_S 1_{2S}1_{2S}^T`; coarse algebra generated by `c_i`.

Constant sector: `γ=ρ²/(3−2ρ)`, `r=γ/ρ=ρ/(3−2ρ)`, `A=(ρ+γ)/2`, `D=(5ρ+γ)/6`, `C²=(ρ−γ)²/12`, hence
\[
\kappa_c(\rho)=\frac{(1-r)^2}{(1+r)(5+r)},\qquad
\rho=1/16:\ r=1/46,\ \kappa_c=\frac{675}{3619}=0.186515612\ldots,\ \kappa_A=\frac{675}{69184},\ \tau=D=\frac{77}{1472}.
\]
Full dense operator `κ_max` (all `N` coarse vs `N` vertical directions in exact `Cov`-orthonormal bases) matches `κ_c(ρ)` to `<5e-16` for six models:
`(N,V,shape)=(16,1),(16,2),(16,4),(8,1),(8,2),(8,4)` (shapes singleton, adjacent pair, 2×2 square) with exact values `675/3619` (`ρ=1/16`), `147/851` (`ρ=1/8`), `27/187` (`ρ=1/4`), `3/35` (`ρ=1/2`). Since `κ_c(ρ)>0` for every `ρ>0`, both M2 and `(W)` fail for every fixed constant `K` as `n'→∞`. The model is all-to-all (nonlocal), hence a `COUNTEREXAMPLE` to positivity/RP/coarse-law-only proofs, not to actual Wilson M2.

---

## 5. Open problems and top attack routes

1. **Actual-Wilson direct target:** prove or refute `κ≤K/n'^2` / `(W)` / bilinear criterion (2) for all real mean-zero coarse gauge-invariant `g`, all small `β_W>0`, all legal tori, and all intermediate tower laws. Missing: all-order resummation beyond the exact `V₁/V₂` channels; weighted ANOVA `(WD)` requires energy `D_U(g)≲n'^4A(g)` at first order and a flat-face/Gram cancellation beyond termwise `R_coh`.
2. **Uniform fibre margin:** prove `α_D=λ_min(D_block)^{-1}≤α_0` along the tower (or construct a legal-tower non-Wilson law where `(W)`/direct `κ_A` holds but `κ` persists because `α_D→∞`). Known: RP Gaussian has finite `α_D=1472/77` but `κ=675/3619`; free Maxwell has `C_A^{min}~0.79L^2`; no uniform bound along towers is proved.
3. **Local vs nonlocal separation:** test whether translation-invariant finite-range positive Gaussians (including massless and coupled coarse/fibre cases) all satisfy `κ=O(1/n'^2)`, or find a local finite-range counterexample; prove constant-sector saturation of `κ_max` for all `N,V` in the RP model or find a non-constant worse mode; quantify range vs leakage by replacing `J` with a finite-range kernel.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
