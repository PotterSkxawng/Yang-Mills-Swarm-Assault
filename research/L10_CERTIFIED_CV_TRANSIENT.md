# Certified sharpening of the moving-coboundary CFN constant, quantitative coefficient uniqueness, and transient / pinned-determinant model certificates

## Scope

This note proves an improved explicit constant for the moving-coboundary centered-feedback normal form (CFN), gives an explicit finite-depth uniqueness radius for its coefficient `B`, and records machine-checkable rational-interval, PSD/LDL, Sturm, and exact-rational certificates for saturated transient models and a finite pinned Gaussian-determinant model. All statements are exact difference-equation theorems, certified interval computations, or finite-dimensional model-class results. They do **not** discharge any actual 4D SU(2) Wilson input: step homogeneity / moving coboundary for actual Wilson, literal L10/`(E1)`, `B_eff≤B_L`/`=B_L`, the actual 4D Balaban determinant, and the mass gap remain open.

## 1. Sharpened moving-CFN constant

Use the moving-coboundary CFN setting: `u_{k+1}=u_k-β_{k+1}`, `β_{k+1}=A+c_k(δ_k)/u_k+r_k`, `|r_k|≤C_r u_k^{-2}(1+log u_k)^M`, `|c_k|≤C_c`; a bounded un-normalized moving coboundary `a_{k+1}(F_kδ+Ψ_kδ)-a_k(δ)=c_k(δ)-B+θ_k(δ)` with `sup_k sup|a_k|≤C_a`, `Lip(a_k)≤L_a`, `|θ_k|≤C_θ u_k^{-1}(1+log u_k)^M`; and `v_k=u_k+a_k(δ_k)/u_k`. Assume
```
U_* ≥ max(3A, 4C_a, 1),     A - C_c/U_* - C_r U_*^{-2}(1+log U_*)^M ≥ A/2.
```
Put `ρ=C_a/U_*²≤1/4`, `τ=3A/(2U_*)≤1/2`, `v_min=(1-ρ)U_*≥3/4`, `L=log(1/(1-ρ))`, `λ=1+L/(1+log v_min)`, and `δ_*=min(1,1+log v_min)>0`. Then
```
v_{k+1} = v_k - A - B/v_k + e_k,
|e_k| ≤ C_v^sharp v_k^{-2}(1+log v_k)^M,
C_v^sharp = (1+ρ)^2 [ λ^M ( C_r + C_θ/(1-τ) )
                    + δ_*^{-M} ( (3A/(2(1-τ)))(|B|+C_c+C_a) + |B|C_a/(1-ρ) ) ].
```
For `U_*≥4/3` one has `v_min≥1` and `δ_*=1`. If `M=0` or `U_*` is large, `λ` is close to `1`; e.g. at `U_*=10^30, M=32`, `λ^{32}=1+O(10^{-31})`.

**Proof.** The margin gives `β_{k+1}∈[A/2,3A/2]`, hence `u_{k+1}≥u_k(1-τ)` and `u_{k+1}≥u_k/2`. Since `v_k/u_k=1+a_k/u_k²` and `|a_k|/u_k²≤ρ≤1/4`, one has `1-ρ≤v_k/u_k≤1+ρ`, `v_k≥v_min`, `u_k^{-2}=(v_k/u_k)^2v_k^{-2}≤(1+ρ)^2v_k^{-2}`, and `u_k/v_k≤1/(1-ρ)`. Thus `1+log u_k≤1+log v_k+L`, and monotonicity in `v_k≥v_min` gives `(1+log u_k)^M≤λ^M(1+log v_k)^M`; also `(1+log v_k)^M≥δ_*^M`, so constant terms are absorbed with `δ_*^{-M}`. Substituting the exact identity
```
e_k = -r_k + θ_k/u_{k+1} + (c_k+a_k-B)(1/u_{k+1}-1/u_k) - B a_k/(u_k² v_k)
```
and using `|1/u_{k+1}-1/u_k|=β_{k+1}/(u_k u_{k+1})≤(3A/2)/[u_k²(1-τ)]`, `|θ_k|/u_{k+1}≤C_θ u_k^{-2}(1+log u_k)^M/(1-τ)`, and `|B a_k|/(u_k²v_k)≤|B|C_a/[(1-ρ)u_k³]≤|B|C_a/[(1-ρ)u_k²]` (`u_k≥1`) yields the bound. ∎

**Comparison with the earlier explicit constant**
```
C_v^{old} = (16/9)[ 2^M(C_r+2C_θ) + 3A(|B|+C_c+C_a) + (4/3)|B|C_a ].
```
Termwise `C_v^sharp≤C_v^{old}` because `(1+ρ)^2≤25/16<16/9`, `λ^M<2^M` for `M≥1` (and `λ<2`), `1/(1-τ)≤2`, `3A/(2(1-τ))≤3A`, and `(1+ρ)^2/(1-ρ)≤25/12<64/27`; for positive coefficients the first factor is strict even at `M=0` and at the boundary corner `U_*=1,ρ=1/4,τ=1/2`. The gain is large: among certified panel cases the ratio `C_v^{old}/C_v^sharp` reaches `4.856×10^9` at `M=32,U_*=10^30`.

A proof-line correction: the earlier derivation wrote `u_k≤(4/3)v_k` to conclude `u_k^{-2}≤(16/9)v_k^{-2}`; that implication has the opposite direction. The conclusion is nevertheless valid, with the sharper constant supplied by `v_k/u_k≤5/4`. Absorbing the constant term into `(1+log v_k)^M` also needs `v_k≥1`, which holds for `U_*≥4/3`; for `U_*∈[1,4/3)` the explicit `δ_*^{-M}` factor above repairs it.

## 2. Two-scale variant

With `v_k=u_k+α_k+a_k(δ_k)/u_k`, `|α_k|≤E`, `|a_k|≤C_a`, `Δ=E+C_a`, `K=A+2E+C_c+C_rU_*^{-2}(1+log U_*)^M`, and `U_*≥max(1,2Δ,4(A+E+C_a),3A)`, put `ε=Δ/U_*≤1/4` and `λ_2=1+log(1/(1-ε))/(1+log((1-ε)U_*))<2`. Then
```
|e_k| ≤ C_v^{2,sharp} v_k^{-2}(1+log v_k)^M,
C_v^{2,sharp} = (1+ε)^2 λ_2^M (C_r+2C_θ) + 2(1+ε)|B|(K+Δ) + 2(1+ε)^2 K(C_a+C_c),
```
strictly below the earlier `4[2|B|(K+Δ)+2K(C_a+C_c)+2^M(C_r+2C_θ)]`. Proof uses `1-ε≤v_k/u_k≤1+ε`, `u_k^{-2}≤(1+ε)^2v_k^{-2}`, `u_k≥v_k/(1+ε)`, and `1+log u_k≤λ_2(1+log v_k)` in the exact identity
`e_k=B(1/v_k-1/u_{k+1})+(a_k+c_k)(1/u_{k+1}-1/u_k)+θ_k/u_{k+1}-r_k`.

## 3. Certified threshold and interval arithmetic

All enclosures use exact rational interval arithmetic, Machin `atan` series for `π`, and range-reduced `atanh` series with rigorous geometric tail for logarithms. Certified values:
- `B_L(13)∈(149/1000,3/20)`, with 16-digit midpoint `0.1492131059978967`; `A_L(13)∈(0.952906917,0.952906919)`; `3.14159<π<3.141593`.
- For `(A,B,C_c,C_a,C_r,C_θ,M)=(1,1/10,1/2,1/10,1,1/10,32)`, the minimal `U_*` satisfying `C_v U_*^{-2}(1+log U_*)^{32}≤A/2` has `log10 U_*∈[29.792772,29.810146]` using `C_v^sharp`, versus `[35.881387,35.898761]` using the earlier displayed constant. Both endpoint inequalities are checked by exact interval arithmetic.

## 4. Quantitative uniqueness radius for `B`

For two bounded moving coboundaries `(B,a_k,θ_k)`, `(B',a'_k,θ'_k)` with constants `C_a,L_a,C_θ,C_ψ` along the exact-shooting band `u_k≥h+(A/2)(N-k)` (`β≤3A/2`), set `c=A/2`. Then
```
|B-B'| ≤ R_N := (1/N)[ 2C_a + (2C_θ/c)(1+log(h+(3A/2)N))^M log(1+cN/h)
                           + (2L_aC_ψ/c) log(1+cN/h) ]  → 0.
```
Thus `B` is unique, with an explicit finite-depth radius `R_N=O((log N)^{M+1}/N)`. Certified rows with `A=1/2,h=50,C_a=L_a=C_θ=C_ψ=1`:
- `M=4`: `R_N=30.58, 0.1407, 1.153×10^-4, 5.019×10^-8` at `N=10^4,10^8,10^12,10^16`.
- `M=32`: `R_N=6.39×10^25, 9.72×10^18, 3.89×10^11, 5.00×10^-5, 7.75×10^-22` at `N=10^40,10^50,10^60,10^80,10^100`.

The unweighted error partial sum is not summable: certified lower bounds grow `182.9→2098→14025→51211` at `N=10^2,10^4,10^6,10^8` for `M=4`; the earlier “summable” wording is an erratum though uniqueness survives because the error is `o(N)`.

## 5. Saturated / transient model certificates

- **Block model** `R_{k+1}=R_k/2+1`, `R_0=0`, `c_2(R)=B_L-2+R`: `c_{2,k}=B_L-2^{1-k}`, partial absolute sum `4(1-2^{-N})<4`, minimax `inf_B sup_{k≥0}|c_{2,k}-B|=1` attained at offset `-1`, and averaged envelope sharp at `4/h` (witness `W=(4(1-2^{-20}))/(50+1/1000)=0.07999832<4/50=0.08` for `h=50`).
- **Gaussian fixed-`θ` model**: offsets `2^{-(k+2)}` have partial sum `½(1-2^{-N})<½`, averaged envelope `1/(2h)`. The factor 8 between `2^{1-k}` (sum `4`) and `2^{-(k+2)}` (sum `1/2`) is a model normalization difference, not a contradiction. Exact polynomial integration of `r_x=1+(θ+NR)a_x+b_{x+e}`, `t_x=s a_x b_{x+e}`, `F_2=Σ(t_x+½r_x²)` gives `[ab]F_2=θ+NR+s` over `ℚ[θ,N,R,s]`.
- **Transient layer** `k_*=max(0,⌈[log(C_{a,1}u_0)-log C_r-M log(1+log U_*)]/|log ρ|⌉)`: with `U_*=5,C_{a,1}=C_r=1,ρ=1/2,M=32,u_0=200`, the numerator is `≤-25.39` so `k_*=0`; at `u_0=10^13` it is `≤-0.7587` and at `u_0=10^14` it is `≥1.5439`, bracketing the first switch.

## 6. Pinned Gaussian-determinant model (PSD / Sturm / spectral certificate)

Let `H(R)` be the 5-site chain matrix with diagonal `3+R` and off-diagonal `-1`. For `R=0,1,2`, exact rational certificates check symmetry, `LDLᵀ` reconstruction `H=LDLᵀ` with all `D_j>0`, `det H=∏D_j`, `H H^{-1}=I`, `det(λI-H(R))=p_R(λ)` at sample rational `λ`, and exact Sturm counts: `0` eigenvalues in `(-10^6,0]`, `5` in `(0,12)`, `5` in `(1,8)`. Since `H(R)=H(0)+R I`, positive definiteness at `R=0` certifies positive definiteness for all `R≥0` (Loewner monotonicity). At `R=2`, `det H=2640` and `log det H` is enclosed to width `3.19×10^-30`.

Perturbing `H` by `a t E_{00}+b t E_{11}` gives the Gaussian mixed derivative `c_2(R)=½t²((H(R)^{-1})_{01})²`. At `t=14`, exact rational values are `c_2(0)=2.084201389`, `c_2(1)=0.5051413544`, `c_2(2)=0.1859575872=25921/139392`, nonconstant along the pinned rational orbit `R_{k+1}=R_k/2+1`, `R_0=0`; the minimax lower bound over `{R_0,R_∞}` is `|c_2(0)-c_2(2)|/2`. Exact rational `B_eff` values straddle the certified `B_L(13)` bracket: `t=12531/1000 → 0.1489804533<149/1000`, and `t=6287/500 → 0.1500046574>3/20`. All of this is a finite-dimensional model-class statement, not the 4D Balaban determinant.

## 7. Reproducibility and corruption tests

The accompanying pure standard-library Python implementation writes a machine-checkable certificate file (constants, exact identity tuples, parameter panels, threshold brackets, uniqueness rows, saturated witnesses, Sturm/LDL matrices, determinant/log enclosure, and straddle data). An independent verifier re-derives all fields using its own interval arithmetic and recovers the exact identity check, with 112 certificate checks passing. It then mutates the certificate in 26 distinct ways (narrowed interval bounds, altered signs/identities, inadmissible parameters, perturbed uniqueness radii, changed Sturm counts, destroyed PSD pivots, corrupted determinant/inverse/log bounds, wrong straddle coefficient) and rejects all 26 mutants.

**Verdict.** Proved abstract sharpening (`C_v^sharp`, `C_v^{2,sharp}`, quantitative uniqueness `R_N`); certified rational/interval/model-class computations (thresholds, saturated/transient identities, pinned determinant PSD/Sturm/logdet/transient); actual 4D SU(2) Wilson inputs remain open.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
