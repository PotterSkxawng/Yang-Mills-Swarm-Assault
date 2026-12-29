# Two-scale Gaussian scope obstruction for the fixed-observable nontriviality clause in cutoff-scaling OS reconstruction

## Summary

A solvable two-scale massive Gaussian lattice family on four-dimensional lattices shows that every fixed bounded local observable can converge to a constant (the trivial UV-algebra limit state) while the rescaled lattice field has a nontrivial massive continuum limit with mass gap `m`. Consequently, the fixed-observable nontriviality clause `(NT)` used in the cutoff-scaling Osterwalder-Schrader route is a sufficient but non-necessary condition for a nontrivial massive continuum limit: it tests the UV observable algebra, not the rescaled continuum field algebra. The abstract cutoff-scaling gap theorem remains valid; what fails is the identification of fixed-UV-observable nonvanishing with continuum nontriviality when the scaling limit is carried by renormalized fields. An exact single-plaquette SU(2) Wilson computation further shows that the standard bounded local Wilson observable concentrates at weak coupling: `Var_β(1−½Tr U_p) = 3/(2β²) − 3/(4β³) + O(β^{-4}) → 0`.

## 1. The two-scale massive Gaussian family

Fix `m>0` and set `a_N=1/N`. Let `φ^{(N)}` be the centered Gaussian lattice field on a four-dimensional torus with spacing `a_N` and action
`S_N(φ) = a_N^4 Σ_x [ ½ Σ_{μ=1}^4 ((φ_{x+e_μ}−φ_x)/a_N)^2 + ½ m² φ_x² ]`,
with covariance `G_N=(a_N² L_N + a_N^4 m²)^{-1}`. Define `θ^{(N)} := ε_N φ^{(N)}` with `ε_N := N^{-2}`.

**Reflection positivity and translation invariance.** `S_N` is reflection-positive and translation-invariant; scalar rescaling preserves both.

**Uniform rescaled transfer gap.** In spatial momentum `p`, with `\hat k_i=2 sin(a_N p_i/2)`, the transfer eigenvalue is `e^{−E_N(p)}` with
`E_N(p) = (2/a_N) arcsinh( ½ sqrt(\hat k² + a_N² m²) ) ≥ E_N(0) = (2/a_N) arcsinh(a_N m/2)`.
For `u=a_N m/2 ≤ 1`, `arcsinh u = u − u³/6 + R` with `0≤R≤3u⁵/40`, so
`E_N(0) ≥ m(1 − u²/6) ≥ m/2` and `E_N(0) → m`. Thus the rescaled gap is uniformly bounded below by `m/2` in volume and cutoff (`(UG-W)_sub(m/2)`).

**Concentration of fixed bounded local observables.** Writing `V=N⁴ℓ_s³ℓ_t` and `λ(k)=4Σ_μ sin²(k_μ/2)`, `G_N(0)=N²(1/V)Σ_k(λ(k)+a_N²m²)^{-1}`. Since `λ(k)≥(4/π²)|k|²` on `[−π,π]^4` and `∫ d⁴k/|k|²<∞`, `G_N(0)≤C_m N²` uniformly in volume. Hence every covariance entry of finitely many `θ`'s at arbitrary lattice separations is at most `ε_N² G_N(0)≤C_m/N²→0`, so each finite local vector converges to zero in probability and every fixed bounded continuous local observable `f` satisfies `Var(f(θ^{(N)}))→0` and `ω_N(f)→f(0)`. Also `ω_N(f(0)g(t_N))→f(0)g(0)` for every sequence `t_N`. Thus `(E-OS)_sub` holds with the trivial zero-field evaluation state `ω(f)=f(0)`, and `(NT)`/`(NT-W)` fails.

**Nontrivial rescaled limit.** The rescaled field `φ^{(N)}=θ^{(N)}/ε_N` is the original massive lattice Gaussian field. As a distribution-valued field it converges to the four-dimensional massive continuum Gaussian free field of mass `m`, a nontrivial reflection-positive OS theory with unique vacuum and mass gap `m`.

**Framing.** This does not refute the abstract theorem that `(E-OS)_sub + (UG-W)_sub(c) + (NT)` implies a nontrivial massive OS theory: the family fails `(NT)`. It shows that the fixed-observable nontriviality clause is not necessary for a nontrivial massive continuum limit, and that the continuum scaling limit requires a renormalized-algebra statement `(E-OS)_sub^ren + (NT_ren)` (convergence and nonvanishing of rescaled/Schwartz-smeared correlations). The first mis-specified step in the cutoff-scaling route is therefore the observable-algebra identification, not OS reconstruction or the Laplace-gap argument.

## 2. Finite-state rational two-scale ladder

For rational `c>0`, `N>2c`, let `p_N=c/(2N)` and `K_N=[[1−p_N,p_N],[p_N,1−p_N]]` on `{±1}`. Then `K_N` is symmetric, positive, stochastic with eigenvalues `1` and `r_N=1−c/N`; `N(1−r_N)=c`. For `f_N(σ)=σ/N²`, `Var=1/N⁴→0` and separated correlations vanish; for the rescaled `F_N(σ)=σ`, `Var=1` and `Cov(F_N(0),F_N(t_N))=r_N^{t_N}→e^{−cτ}` at `t_N/N→τ`. The same `K_N` with observable `σ` directly has `Var=1` (`(NT)` holds). Exact rational checks cover `c∈{1/2,1,2}`, `N∈{8,...,256}`, correlation brackets against `e^{−c}`, and corruption controls.

## 3. Exact single-plaquette SU(2) Wilson concentration

For `SU(2)` Wilson action, the single-plaquette holonomy distribution is `dμ_β(U)∝e^{β cos φ}sin²φ dφ`, `½Tr U=cos φ`, `Z=π I_1(β)/β`. With `r=I_2(β)/I_1(β)` and `I_1−I_3=(4/β)I_2`,
`E cos φ=r`, `E cos²φ=(1+3I_3/I_1)/4=1−(3/β)r`, and
`Var_β(1−½Tr U_p)=1−(3/β)r−r² = 3/(2β²) − 3/(4β³) + O(β^{-4}) → 0`.
Certified rational Bessel interval enclosures give `Var=0.2217258, 0.1627095, 0.07343834, 0.02161187, 0.005656922` at `β=1,2,4,8,16`; `β²Var∈(1,4)` for `β≥4` with values `1.175013, 1.383160, 1.448172 → 3/2`. The formal asymptotic series confirms coefficients `0, 0, 3/2, −3/4`. This is the exact single-plaquette marginal; no interacting four-dimensional uniform-volume theorem is claimed.

## 4. Deterministic checks and scope

The companion pure-standard-library script `checks.py` performs 163 exact rational/interval checks with corruption controls (exit 0, `SUMMARY PASS=163 FAIL=0`), covering the rational ladder, uniform free-field gap inequality, Bessel enclosures, formal asymptotics, and scaling ledger. Everything is model-class, finite-state, or single-plaquette; actual four-dimensional interacting SU(2) Wilson existence, uniform gap, continuum limit, mass gap and Clay problem remain open.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
