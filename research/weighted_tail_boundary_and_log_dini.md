# Weighted tail contraction: boundary cases, counterexamples, and a sharp log-Dini threshold

## Scope

This note audits the abstract weighted-calculus and tail-cascade layer used for the renormalization-history-independence discussion. All results are statements about scalar recursions, abstract Banach/`ℓ²` cascades, or finite-dimensional linear models. They are not assertions about four-dimensional SU(2) lattice Wilson theory, its block covariance, or any mass-gap/continuum problem; all such actual-Wilson targets remain open.

## 1. A repaired weighted convolution bound

Consider perturbations `Δ_j = c₂(R_j) − c₂(R'_j)` whose norm distance satisfies
`|Δ_j| ≤ L_c X_j`, `X_{j+1} ≤ (1−c_j)X_j + ε_j`, with `c_j ∈ [0,1]`, `X_0 ≥ 0`, `ε_j ≥ 0`, and weights `u_j > 0`. Put `P_j = ∏_{l<j}(1−c_l)` (`P_0=1`). A printed estimate in the tail analysis asserted
```
|Σ_{j<N} Δ_j/u_j| ≤ L_c X_0 Σ_{j<N} P_j/u_j + Σ_{j<N} (L_c Σ_{l<j} P_l ε_l)/u_j.   (wrong)
```
This fails. Take `c_j = 1/2`, `ε_l = 0` except `ε_{N−2} = 1`, `X_0 = 0`, `L_c = 1`, `u_j = 1 + (N−j)`. For `N = 3`, the recurrence gives `X_2 = 1`, so the left side is `1/2`, while the right side is `P_1 ε_1/u_2 = (1/2)/2 = 1/4`. For general `N ≥ 3` the left side is `1/(h+A)` (for `u_j = h+A(N−j)`) and the printed right side is `2^{−(N−2)}` times it.

The correct estimate uses the convolution kernel `Q_{l,j} = ∏_{i=l+1}^{j−1}(1−c_i)` for `l<j` (empty product `Q_{l,l+1}=1`):
```
X_j ≤ P_j X_0 + Σ_{l=0}^{j−1} Q_{l,j} ε_l,
|Σ_{j=0}^{N−1} Δ_j/u_j| ≤ L_c X_0 Σ_{j=0}^{N−1} P_j/u_j
                          + L_c Σ_{l=0}^{N−2} ε_l Σ_{j=l+1}^{N−1} Q_{l,j}/u_j.     (1)
```
Proof is induction: `(1−c_j)Q_{l,j} = Q_{l,j+1}` and `Q_{j,j+1}=1`; summing and exchanging the finite double sum gives (1). When `P_{l+1}>0`, `Q_{l,j}=P_j/P_{l+1}`; the product form remains valid when some `c_i=1`. With `ε_j≡0`, (1) reduces to the homogeneous estimate, and the zero-defect total-contraction criterion (`Σc_j=∞` controls the logarithmic slope; `Σc_j<∞` leaves an observable-dependent slope) is unchanged. The error concerns the printed `ε`-inequality and the inference from it.

## 2. Additive defects defeat the printed sufficiency claim, and the repaired criterion

The earlier formulation claimed that `Σc_j=∞` alone makes the weighted log slopes of two trajectories coincide. With the additive defect `ε_j` present, this is false.

- **Constant defect.** Take `c_j≡1/2`, `ε_j≡ε>0`, `X_0=0`, `c₂(R)=L_c R`. Then `X_j = 2ε(1−2^{−j}) → 2ε`, and
  `Σ_{j<N} X_j/u_j = (2ε/A)\log N + O(1)` for `u_j=h+A(N−j)`. The slope difference is `2L_cε/A ≠ 0` although `Σc_j=∞` and `P_j=2^{−j}→0`. This is realized by `R_{j+1}=½R_j+ε`, `R'_{j+1}=½R'_j`, `R_0=R'_0=0`.
- **Slow total contraction with decaying defect.** Take `c_j=1/(j+1)`, `ε_j=1/(j+1)`, `X_1=1`. Exactly `P_j=1/j` and `X_j≡1` for all `j≥1`, so `Σc_j=∞` and `ε_j→0`, yet `Σ_{j<N}X_j/u_j = (1/A)\log N+O(1)`: a nonzero slope shift `L_c/A`.
- **Slow total contraction with logarithmic defect.** With `c_j=1/(j+1)`, `ε_j=1/\log(e+j)`, equation (1) gives `X_j = 1/j + (1/j)Σ_{l=1}^{j−1}(l+1)ε_l`; for `j≥N/2` the block `l∈[j/2,j]` gives `X_j ≥ N/(8\log(e+N))`, hence `Σ_{j<N}X_j/u_j ≥ N/(8A)+O(1)` and no logarithmic slope exists at all.

Thus the repaired statement is: slope independence requires the defect convolution in (1) to be `o(\log N)`, and an `O(1)` window requires it to be `O(1)` (see §3). Under uniform contraction `c_j≡c>0`, nonnegative nonincreasing `ε_j` satisfy `ε_{j−1} ≤ X_j ≤ ε_{j−1}/c` (up to the initial term), so the residual has the same frontier as `Σε_j/u_j`: bounded for `ε_j=1/\log(e+j)`, divergent like `2\log N/(A\ell_2(N))` for `ε_j=1/\ell_2(j)`, where `\ell_2(j)=\log(e+\log(e+j))`.

## 3. Sharp weighted-Dini frontier for monotone tails

Let `h,A>0`, `ρ_j≥0` nonincreasing, and `S_N := Σ_{j=0}^{N−1} ρ_j/(h+A(N−j))`. Then:
1. `sup_N S_N < ∞` if and only if `sup_j ρ_j \log(e+j) < ∞`;
2. `S_N/\log N → 0` if and only if `ρ_j → 0`.

For the lower bound, restrict to `j∈[⌈N/2⌉,N−1]`: monotonicity gives `ρ_j≥ρ_{N−1}` and `S_N ≥ ρ_{N−1}Σ_{m=1}^{⌊N/2⌋}1/(h+Am) ≥ c_A ρ_{N−1}\log N`. For the upper bound, split at `N/2`: the early part `j<N/2` is at most `(Σ_{j<N/2}ρ_j)/(h+AN/2)` (which is bounded, or `→0` when `ρ_j→0`), while the late part is at most `ρ_{N/2}Σ_{m=1}^{⌊N/2⌋}1/(h+Am) ≤ (ρ_{N/2}/A)(\log N+O_h(1))`. This proves both equivalences.

Consequences and sharp boundary examples (all evaluated directly with `h=A=1`):
- `ρ_j=1/\log(e+j)` is the exact boundary (`ρ_j\log(e+j)=1`): `S_N` is bounded and tends to `1/A` (`0.9779` at `N=10^5`).
- `ρ_j=1/[\log(e+j)\log(e+\log(e+j))]` has `ρ_j\log(e+j)→0`: `S_N→0` (`0.3702` at `N=10^5`, with `S_N\log(e+\log(e+N))≈0.983`).
- `ρ_j=\log(e+\log(e+j))/\log(e+j)` has `ρ_j\log(e+j)→∞`: `S_N` diverges like `\log(e+\log N)` (`2.5840` at `N=10^5`).
- `ρ_j=1/\ell_2(j)` has `ρ_j\log j→∞`: `S_N` diverges like `\log N/(A\ell_2(N))` (`4.1946` at `N=10^5`, scaled ratio `0.9675`).

Hence a sufficient Dini rate `(\log j)^{−1−ε}` is not sharp for monotone sequences: `O(1/\log j)` is the exact boundary for a bounded window, while `ρ_j→0` alone is exactly equivalent to the ratio/slope statement `S_N=o(\log N)`. This also locates the two known cascade rates: `ρ_j=Θ((\log j)^{−α})` (`0<α<1`) gives `S_N=Θ((\log N)^{1−α})→∞`, while `ρ_j=Θ(1/\log\log j)` still has `S_N/\log N→0` but its `O(1)` window fails as `Θ(\log N/\log\log N)`.

## 4. Neutral-mode boundary cases

For a unit-modulus scalar `λ≠1` define `D_N(λ)=Σ_{j=0}^{N−1}λ^j/u_j` with `u_j=h+A(N−j)`. Reindexing `m=N−j` gives `D_N(λ)=λ^NΣ_{m=1}^{N}λ^{−m}/(h+Am)`; positive decreasing weights and geometric partial sums bounded by `2/|1−λ|` yield, by summation by parts,
`|D_N(λ)| ≤ 2/(|1−λ|(h+A))` for every `N`.
The constant is not uniform as `λ→1`. Take the semisimple neutral root of unity `λ_N=e^{2πi/N}≠1` at horizon `N`. Then
`Re D_N(λ_N)=Σ_{m=1}^N \cos(2πm/N)/(h+Am)`.
For `1≤m≤⌊N/8⌋`, `\cos(2πm/N)≥\cos(π/4)=√2/2`; subtracting the absolute tail gives, for large `N`,
`Re D_N(λ_N) ≥ (√2/(2A))\log N − C_{h,A}`,
so `|D_N(λ_N)|≥c\log N−C`. Thus no spectrum-uniform “bounded oscillatory remainder” exists for neutral eigenvalues accumulating at `1`: a neutral `λ≠1` can mimic eigenvalue `1` over a finite horizon and produce a `Θ(\log N)` weighted shift. Numerically (`h=A=1`, `N=10^4`), `|D_N|` for `θ=π/2, 0.1, 0.01` is `0.4076, 1.9316, 3.9186`; horizon-tuned `θ=2π/N` gives `4.2869, 6.5063, 8.7679` at `N=10^3,10^4,10^5`.

For a quadratic observable `c₂(V)=c₂⁰+Q(V,V)` with `M=−1`, `R_G=0`, `V_0=v`, one has `V_j=(−1)^jv` and `c₂(j)−c₂⁰=Q(v,v)` for all `j`: the effective coefficient `B_{\rm eff}=c₂⁰+Q(v,v)` depends on the initial amplitude even though `λ=−1` is semisimple neutral. For linear `ℓ` (`Q=0`) the history difference `Δ_j=(−1)^jℓ(v)` has weighted sum bounded by `|ℓ(v)|/(h+A)`.

## 5. Two boundary assumptions

**Threshold side condition.** For `c_j=γ/u_j` with `u_j=h+A(N−j)`, the standing class `c_j∈[0,1]` requires `γ≤h+A` because `min_j u_j=u_{N−1}=h+A` (more generally `γ≤(h+A)^q` for `q`-powers). At the boundary `γ=h+A` (`h=A=1,γ=2`) the weighted product satisfies `ΣP_j/u_j→1/γ=1/2`.

**Capacity contraction is sufficient, not necessary.** Take `M=−1` on `ℝ`, `R_G=0`, and `c₂(V)=c₂⁰+ℓ(V)` linear. Then `‖M^a‖=1` for every `a` (no capacity contraction) and `V_j=(−1)^jV_0` does not converge (no weighted decay), yet the history difference `Δ_j=(−1)^jℓ(v)` has `|Σ_{j<N}Δ_j/u_j|≤|ℓ(v)|/(h+A)`, giving a bounded residual and history-independent slope. With `Q≠0`, the neutral amplitude re-enters `B_{\rm eff}` as above, so history independence requires either capacity contraction, weighted-Dini control of the observable defect, or an explicit neutral-projection decomposition with quadratic neutral invariants controlled.

## Reproducibility

A pure standard-library deterministic script accompanies this note. It checks the exact rational counterexample and the repaired convolution identity (including the degenerate case `c_i=1`), the constant-defect and slow-contraction witnesses, the finite-`N` sandwich inequalities and boundary tables of §3, the exact Dirichlet bounds and neutral non-uniformity of §4, the threshold side condition, and the neutral non-necessity example, with 23 checks passing and no failures.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
