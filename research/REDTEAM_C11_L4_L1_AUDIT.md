# Adversarial Audit of the Existence-Side O4c/LOC2 and B_eff Residual Chain

## Scope

This note is an adversarial audit of two conditional targets in the renormalization chain: (i) the uniform-in-background `(LOC2*) ⇒ (O4c)` constant/source package; and (ii) the exact `B_eff = B_L` residual logic, finite-depth estimator, and pinned cancellation testbed. All new statements are exact algebra, finite combinatorics, rational-interval arithmetic, or model/abstract-class counterexamples. No actual 4D SU(2) Wilson theorem, mass-gap theorem, or continuum claim is made; actual-Wilson O4c/LOC2, `c₂∞ = B_L`, history independence, and `B_eff = B_L` remain open.

## 1. Two corrections to inherited C11-L4 formulas

**1.1 Averaged-residual telescoping sign.** For `δ_{j+1}=Fδ_j+Ψ_j(δ_j)`, `c(δ)−B_eff=ℓδ+Qδ²`, and `a(δ)=−Σ_{n≥0}[c(F^nδ)−B_eff]`, one has `a(Fδ)−a(δ)=c(δ)−B_eff`. With `θ_j=a(δ_{j+1})−a(Fδ_j)`, exact summation by parts gives
```
Σ_{j<N}(c(δ_j)−B_eff)/u_j
 = a(δ_N)/u_{N−1} − a(δ_0)/u_0
   + Σ_{j=1}^{N−1} a(δ_j)(1/u_{j−1}−1/u_j) − Σ_{j<N} θ_j/u_j.
```
The previously printed identity reversed the two endpoint signs (`a(δ_0)/u_0−a(δ_N)/u_{N−1}`). Exact `N=2` witness `λ=1/2`, `c(δ)=δ`, `a(δ)=−2δ`, `h=A_L=1`, `δ_0=1`: LHS `=7/12`; corrected identity `=7/12`; printed identity `=−1/4`. The absolute averaged bound `|Σ(c−B_eff)/u_j| ≤ C_avg/U_*` is unaffected because both endpoint terms and the interior sum are `O(1/U_*)`.

**1.2 Finite-depth estimator normalization.** The printed estimator `\hat B_N = A_L(Σ_{j<N}c(δ_j)/u_j)/(Σ_{j<N}1/u_j)` has a spurious `A_L`: since `Σ1/u_j=(1/A_L)\log N+O_h(1)`, it converges to `A_L B_eff`, not `B_eff`. Exact witness `A_L=1/2`, `B_eff=1/2`, `c≡B_eff` gives printed value `1/4` versus correct `1/2`, and the printed explicit error bound `0` fails. The corrected estimator is
```
\hat B_N = (Σ_{j<N} c(δ_j)/u_j) / (Σ_{j<N} 1/u_j)
         = B_eff + O(A_L C_avg/(U_* log N)).
```

## 2. Residual logic and pinned cancellation: survival

The exact residual `B_eff−B_L = (c₂⁰−B_L)+L(V_∞)+Q(V_∞,V_∞)` is a single scalar equation. The conjunction `(R1) c₂⁰=B_L ∧ (R3) L(V_∞)+Q(V_∞,V_∞)=0` is sufficient but not necessary: equality holds iff `Δ₀+Δ_fb=0`, where `Δ₀=c₂⁰−B_L`, `Δ_fb=L(V_∞)+Q(V_∞,V_∞)`. In the analytic affine class `u'=u−A−(B₀+ℓR)/u`, `R'=λR+μ`, `c₂(R)=B₀+ℓR` with `λ=1/2, μ=1/50, ℓ=5/8`, one has `R_*=1/25`, `ℓR_*=1/40`, and taking `B₀=B_L−1/40` yields `B_eff=B_L` while `Δ₀=−1/40` and `Δ_fb=+1/40` are both nonzero. Exact checks also confirm the quadratic compensation witness `M=0, R_G=1, V_∞=1, B₀=B_L−3/8, ℓ=1/4, Q=1/8` (`Δ_fb=3/8`), all six truth-table rows, and the affine straddle `1/8<149/1000<B_L(13)<3/20<9/40`.

In the finite local single-plaquette plus `2×2` determinant testbed, `c₂(τ)=1507/6144−(167/384)τ+(1/8)τ²` and `B_L(13)≈0.14921310599789670∈(149/1000,3/20)`. Certified interval signs give `p(0)>0`, `p(1/4)<0`, `p(1)<0`, `p(7/2)>0` for `p(τ)=c₂(τ)−B_L(13)`; the vertex is `167/96` with minimum `−9805/73728`, discriminant `D≈0.14110096489130947>0`, and the two roots are `τ₁≈0.237046998244910`, `τ₂≈3.242119668421729`, both in the negative-feedback region. At both roots `Δ₀>0`, `Δ_fb<0`, and `Δ₀+Δ_fb=0`. These are model-class statements, not 4D Wilson evaluations.

## 3. C11-L1 conditional package: constants, sharpness-gap repair, source fidelity

Exact independent re-derivation confirms: 23 Wick pairings and 463 monomials with `(m,n)` distribution `{(2,2):4,(3,2):9,(3,4):27,(4,4):48,(5,6):375}`; the `c₀` histogram over 2183 `(monomial,error-factor)` pairs `0:1524, 1:622, 2:37` with per-channel maxima `1,2,2,2,2`; the `C₅` grouping `(4A₀²+9A₀³)S²+(27A₀³+48A₀⁴)S⁴+375A₀⁵S⁶` and value `C₅≈7.914515×10⁷` at `A₀=1, δ₀=12ln2`; `S₄(δ₀/2)=(65/63)⁴`, `S₄(δ₀/4)=(9/7)⁴`, `S₄(δ₀/6)=(5/3)⁴`; the polynomial-absorption function `K_n(ε)=max(1,e^{4ε}(n/(eε))^{4n})` for `n=2,4,6`; and second-moment formulas giving `1296` (Euclidean) and `3024` (`ℓ¹`-squared) at `q=1/2`.

**Sharpness proof gap repaired.** The claimed torus-rate ceiling `min(κ₀,δ₀/4)` had an explicit outside-leg obstruction only to rates `>δ₀/4`; the obstruction to `κ>κ₀` when `κ₀<δ₀/4` was omitted. For the qC monomial `q_{ij}∂_{A(0)}∂_{A(x)}C_{ij}` with both anchors on `C` and error factor `q`, the remaining graph has no unanchored component (`c₀=0`), so its single-error contribution is `O(e^{−κ₀ℓ})` with no `ℓ⁸` factor. In the abstract `(L3*)` factor-bound class this rules out any uniform rate `>κ₀`. Hence every `κ<min(κ₀,δ₀/4)` is admissible and the ceiling is sharp once this witness is supplied.

**Source fidelity.** The quoted primary source lines are confirmed: printed `(B5)` explicitly states at lines 248-251 that the added-family extension "is not part of the printed statement"; Lemma `added` is at lines 370-393; the torus-locality definition/lemma are at lines 794-823 and the proof at 961-987 ends with the printed rate `κ_V=min{¼δ₀,κ/(16M),⅛δ₁}`. Thus the first failing literal-print lemma remains `(A)` (old-birth/added-family clause), followed by the complex-uniform `(W),(H)` and nonlinear `(TL)` readings. Conditional on `(LOC2*)`, `(LOC2*)⇒(O4c)` survives with no circularity; literal derivation from print and the actual background-ball extension remain open.

## 4. Check hygiene and reproducibility

One inherited verification script contains a vacuous subcheck `strict &= (...) or True` for the fixed-rate ordering (the ordering is true and checked separately at one sample), and its Cauchy-radius check uses a non-strict boundary at `|A|=r₀/4` rather than the open domain; neither affects a mathematical conclusion.

A pure-standard-library exact/interval check suite (`checks.py`, `checks.log`) passes 36/36 checks, covering rational intervals for `π`, `log 13`, `e`, `c_G`, `c_*`, `A_L(13)`, `B_L(13)`, the constants/census above, the source line locks, the affine and pinned testbed arithmetic, the `N=2` sign witness, the estimator counterexample, and the repaired three-mode Hilbert-cascade identity.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
