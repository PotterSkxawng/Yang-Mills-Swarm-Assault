# Exact Quadratic Transfer-Action Holonomy Potential, Conical Cusp Spectrum, and Variational Error Terms for the 4D SU(2) Wilson Transfer Operator

**Scope.** Actual 4D SU(2) Wilson lattice gauge theory on a finite periodic spatial 3-torus `Λ_L=(Z/LZ)^3`, isotropic row-to-row transfer operator `T=D^{1/2}KD^{1/2}` on gauge-invariant functions, all finite couplings `β>0`. Exact finite-dimensional quadratic transfer-action expansion and holonomy potential; exact spectral theory of the reduced 1D cusp operator `-1/2 d²/dy²+2|y|`; exact actual-Wilson variational identity and explicit error terms blocking transfer to full Wilson. Reduced cusp/rotor models are explicitly marked model-level. The fixed-`β` uniform-in-volume gap lower bound, an actual-Wilson fixed-`β` collapsing torus family, and any continuum/mass-gap/Clay claim remain **OPEN**.

## 1. Exact quadratic transfer-action holonomy potential (all L≥2)

At a flat connection with constant Cartan holonomy `θ=(θ_1,θ_2,θ_3)` on `Λ_L³`, diagonalize the twisted lattice curl-curl Hessian `H(θ)=D_A^*D_A` on link fluctuations. In a real eigenmode with eigenvalue `λ_n(θ)>0`, the quadratic kernel of `T` is
`T_λ(x,y)=exp(-(β/2)[a(x²+y²)-2xy]),  a=1+λ/2`,
whose top eigenvalue per mode is `μ_λ=sqrt(2π/(β(a+a_*)))`, `a_*=sqrt(a²-1)`, Hermite ratio `q_λ=1/(a+a_*)`, normal-mode gap `1-q_λ=(a+a_*-1)/(a+a_*)`. Writing `φ(λ)=0.5 log(a+a_*)`, we have `-log μ_λ=0.5 log β-0.5 log(2π)+φ(λ)`. Integrating out the normal modes multiplies the toron-modulus kernel by `∏_n μ_{λ_n(θ)}`; the θ-dependent holonomy potential is, in closed form for every `L≥2`,
`V_L(θ)=2 Σ_{n∈Z_L³, n≠0} φ(4Σ_μ sin²(π n_μ/L)) + 4 Σ_{n∈Z_L³} φ(4Σ_μ sin²((2π n_μ+θ_μ)/(2L)))`.

Mode counts: `2(L³-1)` neutral Cartan transverse modes plus `4L³` charged transverse real modes give `6L³-2=c_reg` (regular spatial Hessian rank; matches certified ranks `46,160,382` for `L=2,3,4`). At `θ=0` the positive-mode count is `6L³-6=c_cent` (`42,156,378`), with 4 charged `k=0` transverse modes at zero quadratic eigenvalue.

**β-independence.** The holonomy-dependent part `V_L(θ)-V_L(0)` is independent of `β` (only the additive constant `0.5 log β` per mode carries β). Hence no `L³/β³` term appears at strict quadratic order, and a lower bound `κ_L ≥ c(1/L+L³/β³)` with fixed `c>0` cannot hold for a curvature derived from this quadratic action.

**Conical cusp and concavity.** The only non-analytic θ-dependence at center comes from the 4 charged `k=0` modes: `λ_0(θ)=4Σ_μ sin²(θ_μ/(2L))=|θ|²/L²+O(|θ|⁴)`, and `φ(λ)=0.5√λ+O(λ^{3/2})`; therefore
`V_L(θ)-V_L(0) = (2/L)|θ| + O(|θ|²)` (all directions).
The holonomy potential has a conical cusp at `θ=0` with exact slope `2/L` and no finite quadratic curvature there; the same 4 modes have normal-mode gap `1-q_λ=|θ|/L+O(|θ|²)→0`. At `θ=π e_1` the potential is concave: exact rational interval enclosures give `V''(π)∈[-0.5518,-0.5509]` at `L=2` and `[-0.3217,-0.3209]` at `L=3`, and float grids for `L=2..5` show `V''<0` on `(0,π)` with maximum at `θ=π`. Thus the exact quadratic transfer action yields **no non-degenerate positive holonomy curvature `κ_L`**.

The local cusp effective Hamiltonian `H_eff=-(1/(2βL))Δ_{R³}+(2/L)|θ|` rescales (`θ=β^{-1/3}y`) to `β^{-1/3}/L·[-1/2 Δ_y+2|y|]`, whose gap vanishes as `β^{-1/3}/L→0` at fixed β; the exact quadratic kernel therefore predicts a volume-decreasing gap, not a uniform-in-`L` positive lower bound.

## 2. Higher-order/quartic breakdown and L^p regimes

The leading non-Gaussian terms are the quartic nonabelian curvature `β Σ|[A,A]|²` (plus `-(β/24)Σθ_p⁴`) and a generic cubic three-gluon vertex `β B_1B_2~β A³`. For charged harmonic modes (`λ~|θ|²/L²`, Gaussian width² `x²=1/(βλ)=L²/(β|θ|²)`):
- quartic/quadratic ratio `=x²/λ=L⁴/(β|θ|⁴)`: small only for `β≫L⁴/|θ|⁴` (p=4 at `|θ|~1`); quadratic control fails inside the cone `|θ|≲L/β^{1/4}`;
- generic cubic/quadratic ratio `=x/λ=L³/(√β|θ|³)`: small only for `β≫L⁶/|θ|⁶` (p=6, conservative when the cubic vertex is active);
- Gaussian width `<1` requires `β≫L²/|θ|²` (p=2); weak-coupling `u=g_3²L=4L/β≪1` is p=1.

Inside the quartic cone at center, the 9 harmonic modes have `Q_3(h)=Σ_{μ<ν}|h_μ×h_ν|²` whose zero set on `S^8` is `(S²×S²)/±` (dim 4, vol `8π²`, normal dim 4, normal Hessian `2I_4`), giving `J_3(β;ε)=∫_{|h|≤ε}e^{-βQ_3}dh=8π⁴εβ^{-2}+O(β^{-9/4})`. Multiplying by the `6L³-6` quadratic non-harmonic modes gives central spatial exponent `3L³-3+2=3L³-1`, equal to regular `(6L³-2)/2=3L³-1`; there is no `β^{-1/4}` separation. The 4D `β^{-3}log β` exponent is unchanged. At fixed β, all `p>0` conditions fail as `L→∞`.

## 3. Exact 1D cusp spectrum and reduced-model neutral gap

Let `H_1=-1/2 d²/dy²+2|y|` on `L²(R)` with form domain `H¹(R)`. On `y>0`, `-1/2 ψ''+2yψ=Eψ` is solved by `ψ(y)=Ai(2^{2/3}(y-E/2))` (decaying solution). At `y=0`, `x=-E/2^{1/3}`; even states satisfy `Ai'(x)=0`, odd states `Ai(x)=0`. By parity/Sturm oscillation the ground state is even with `x=a'_1` and the first excited state is odd with `x=a_1`, where `...<a_2<a_1<0` and `...<a'_2<a'_1<0` are the zeros of `Ai` and `Ai'`. Hence
`E_0^{even}=-2^{1/3}a'_1`, `E_1^{odd}=-2^{1/3}a_1`, and the exact 1D cusp spectral gap is
`C_0=E_1^{odd}-E_0^{even}=2^{1/3}(a'_1-a_1)`.

Certified high-precision enclosures (exact rational Gamma/log/zeta series and directed-rounding Decimal interval Airy evaluation/bisection):
`a_1 ∈ [-2.338107410459767038571343713, -2.338107410459767038397871366]`,
`a'_1 ∈ [-1.018792971647471089051417706, -1.018792971647471088964681532]`,
`a_2 ∈ [-4.087949444130970616658946049, -4.087949444130970616615577962]`,
`E_0^{even} ∈ [1.2835987104635995237345014, 1.2835987104635995237345015]`,
`E_1^{odd} ∈ [2.9458307433534529629071130, 2.9458307433534529629071131]`,
`C_0 ∈ [1.662232032889853313782070469781831592765245222216779162, 1.662232032889853314109912662341799343924730954856363791]` (width `3.28e-19`), and 3D radial `l=0` gap constant `C_rad=2^{1/3}(a_1-a_2) ∈ [2.204662812213203, 2.204662812213204]`.

Since `H_eff=β^{-1/3}/L·H_1` after `θ=β^{-1/3}y`, the reduced-model neutral gap is
`Δ_neutral^{red}(L,β)=C_0 β^{-1/3}/L·(1+o(1))`
(larger than the free rotor `1/(2βL)` by `2C_0β^{2/3}`, and still `→0` as `L→∞` at fixed β). In 3D toron space `-1/2Δ_{R³}+2|y|`, the `l=0` radial ground state is `-2^{1/3}a_1` and the next radial state `-2^{1/3}a_2`, gap constant `C_rad`; Weyl-even functions keep even `l`.

## 4. Actual-Wilson variational bound and exact blocking error terms

For actual Wilson `T` on `H_inv`, the Perron eigenfunction `φ_0` is `τ`-even. Every gauge-invariant `τ`-odd trial `f` satisfies `<f,φ_0>=0`, hence `λ_1≥R_T(f)=<f,Tf>/<f,f>`. For any positive weight `w`, Schur's test gives `λ_0≤Λ_T(w)=sup_U (Tw)(U)/w(U)`, so the exact identity
`γ_T(L,β)=1-λ_1/λ_0 ≤ 1 - R_T(f)/Λ_T(w)`
holds. Taking the quotient-rotor/cusp test vector `f=h·w_quad` (with `w_quad` the product of Gaussian top eigenfunctions of the normal modes and a cusp holonomy wavefunction, `h` `τ`-odd), the quadratic model gives `γ_quad≈C_0β^{-1/3}/L`. For actual Wilson the following exact error terms block transfer:
1. **Cusp quartic divergence.** At the cusp support `|θ|~β^{-1/3}`, charged harmonic modes have `λ=β^{-2/3}/L²`, width `x=Lβ^{-1/6}`, and quartic/quadratic Taylor-remainder ratio `R_4=βx⁴/(βλx²)=L⁴β^{1/3}→∞` for every fixed `L≥2` as `β→∞` (cubic ratio `R_3=L³β^{1/2}` if active). Thus the quadratic cusp test vector is never error-controlled at large β; the center is quartic-dominated (`Θ(β^{-2})`, exponent `3L³-1` tying regular).
2. **Regular-holonomy route.** Localizing at regular holonomy `|θ_*|~O(1)` gives `R_4=L⁴/(β|θ_*|⁴)` (p=4), `R_3=L⁶/(β|θ_*|⁶)` (p=6), small only for `β≫L⁶`; however any Schur weight positive on the whole space has `Λ_T(w)/λ_0-1=ε=Θ(1)` from the uncontrolled central quartic cone, since central and regular exponents tie at `3L³-1` (ratio `Θ(1)`, not `o(1)`). Then `γ_T≤(γ_quad+ε)/(1+ε)` cannot tend to `0` along any sequence if `ε≥ε_0>0`.
3. **Blocking error.** `E_block(L,β)=max{L⁴β^{1/3} (cusp remainder), Θ(1) (central quartic Schur/λ_0 mismatch)}` does not vanish along any joint sequence under quadratic-only control; no rigorous actual-Wilson `γ_T(L_k,β_k)→0` follows from the quotient-rotor/cusp variational bound. Without the quartic center term, a trial vector at regular holonomy would at best give `O(1/L)` via the holonomy potential difference `V_L(π)-V_L(0)≈c/L`, still conditional on the uncontrolled Schur upper bound.

Per the campaign quantifier ruling, even a rigorous joint `(L_k,β_k)→(∞,∞)` collapse would not refute the fixed-`β` uniform-in-volume bound `(U)`; the row remains OPEN.

## 5. Exact deterministic checks

Three pure-Python standard-library suites with exact rational/interval arithmetic (directed rounding; no floating-point decisions in the certified enclosures) support these claims:
- Holonomy potential suite: **PASS=81, FAIL=0**. Mode counts/rank matches L=2..8; exact rational `θ=0,π` eigenvalue tables L=2,3; interval `V(π)>V(0)` and `V''(π)<0`; exact cusp slope `2/L` and normal gap `1/L` formal series; β-independence contradiction with `L³/β³`; quartic/cubic/width ratios and p=1,2,4,6 thresholds; 3D exponent tie; cusp-Hamilton scaling.
- Cusp spectrum suite: **PASS=22, FAIL=0**. Gamma/log/zeta intervals; Airy series/bisection enclosures `a_1,a'_1,a_2` to width `<2e-19`; `E_0,E_1,C_0` enclosures (`C_0` width `3.28e-19`); radial `C_rad`; ordering/parity conditions; corruption controls.
- Variational error-term suite: **PASS=55, FAIL=0**. Exact Schur/Ritz identity example, `γ≤(γ_quad+ε)/(1+ε)`, cusp ratios `L⁴β^{1/3}`/`L³β^{1/2}`, regular ratios `L⁴/(βθ⁴)`/`L⁶/(βθ⁶)`, central=regular exponent tie, `Θ(1)` error implication, joint-scope witness, corruption controls.

## 6. What remains open

1. Fixed-`β` uniform-in-volume transfer gap or actual-Wilson fixed-`β` collapsing family `L_n→∞`: OPEN.
2. Full-Wilson control of the central quartic cone and the cusp-region Taylor remainder (needed to make the variational bound rigorous): OPEN.
3. Continuum construction, existence, OS reconstruction, mass gap, Smith `E`, `(H2)`, `(H1)`, `BP_loc`, Clay: OPEN.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
