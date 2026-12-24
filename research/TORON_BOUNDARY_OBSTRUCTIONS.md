# Boundary obstructions for nonzero-mode and noncommuting determinant contributions in the constant-mode torus model

**Labels:** `PROVED` (exact rational algebra/identities), `COUNTEREXAMPLE` / `ERRATUM` (reduced constant-mode/flat-chart or finite-box model), `OPEN` (actual 4D SU(2) Wilson Yang-Mills). All statements below concern the reduced constant-mode matrix quantum mechanics on a three-torus, its finite-box adjoint covariant Laplacian, and the compact-quotient constant-mode model. No actual 4D SU(2) Wilson theorem, no continuum mass-gap statement, and no breakthrough claim is made is made.

**Reproducibility:** all exact rational checks are in the accompanying pure Python 3 standard-library script (`toron_boundary_checks.py`), 53 PASS / 0 FAIL, deterministic, no third-party packages.

---

## 0. Summary

1. **Conical obstruction for the noncommuting adjoint determinant (`PROVED` finite-box; `COUNTEREXAMPLE`).** The exact fiber operator `L_k(A)=-Σ_j(ik_j+ad_{A_j})²` has zero-momentum kernel equal to the common stabilizer of the triple `A=(A_1,A_2,A_3)`: `ker L_0={X:A_j×X=0 ∀j}`, of dimension `1` on the commuting locus and `0` on noncommuting triples. Along an explicit commuting family `A_j(t)=α_j e_3+t z_j`, `e_3` is an exact eigenvector with eigenvalue `λ_C(t)=16t²`, so the zero-momentum contribution to the Casimir sum contains `½√λ_C=2|t|`, homogeneous of degree one and non-differentiable at `t=0`. No local counterterm `cW(A)` (which is smooth and even, `W(A(t))=12t²+3t⁴`) can cancel this cusp. Thus the noncommuting determinant is obstructed not only by the scheme-dependent `W`-dependent UV counterterm, but also by a non-smooth conical term along the commuting locus.
2. **Lift/periodicity boundary of the transverse zero-point potential (`PROVED` identity; `COUNTEREXAMPLE`/`ERRATUM`).** Expanding `W(V)=Σ_{i<j}|v_i×v_j|²` around a commuting triple `v_i=α_i e_3+z_i` gives the exact transverse quadratic form `|α|²Σ|z_i|²` in the tilt gauge, hence the four-dimensional harmonic zero-point energy `E_harm(α)=2|α|`. This function is **not** `π`-periodic in `α`: `2|α|` is a lift-dependent quantity, not a function on `SU(2)³/Ad`. At `α=(0,0,0)` (`g_i=I`) and `α=(π,0,0)` (`g_1=-I,g_2=g_3=I`), which have identical adjoint holonomy, `E_harm` equals `0` and `2π`. On the Weyl alcove `|α_j|≤π`, its oscillation is `2√3π=10.882796...`, not `√3π=5.441398...`; hence at `β=1` it exceeds the zero-flux free-rotor threshold `Ω_crit^0(1)=9.8372306...` and the certified correspondence allowances `6.5225` and `6.528`. The value `√3π` belongs to the π-periodic commuting one-loop potential, not to the constant-mode transverse zero-point potential.
3. **Exact counterterm rescaling and scheme boundary of the oscillation budget (`PROVED` algebra; `COUNTEREXAMPLE` to a pure-shift reading).** On the flat chart,
   `H_cl(β)+cW(V)=(β'/β)H_cl(β')`, `β'=√(β(β+c))` (`c>-β`).
   Adding `cW` is therefore not a pure `β↦β+c` shift: the kinetic coefficient stays `1/(4β)`, and Ritz eigenvalues transform as `μ_j^{(c)}(1)=(1+c)^{1/3}μ_j(1)` at `β=1`. Every negative `c∈(-1,0)` lowers all Ritz upper bounds and keeps the certified failure; large positive `c` defeats the Ritz lower-bound certificate, but on the compact quotient the flat commuting torus leaves a free-rotor trace with certified lower bound `6e^{-1/4}+8e^{-3/4}=8.4517≫δ`, so failure persists anyway by a different mechanism. On the compact chart `|v_i|≤π`, `max W=3π⁴=292.2273...`, so `osc(cW)=3π⁴|c|` exceeds the `6.5225` allowance once `|c|>0.02232`. The bounded-oscillation budget must therefore be applied to the total renormalized potential, not separately to local counterterms.
4. **The odd invariant sector (`PROVED` algebra; clarification).** For three vectors under `SO(3)`, `R[V]^{SO(3)}=R[G]⊕det(V)R[G]` with `G=VVᵀ`. Functions of `G` alone are the even (O(3)) sector; `det V` is SO(3)-invariant, odd under `V↦-V`, and invisible to `G`. The even sector at `G`-degree `≤4` has dimension `210`; the odd sector `det V·P(G)` has dimensions `1,7,28` for `G`-degree `≤0,1,2`, matching the 28-state odd cluster already present in the full invariant Ritz spectrum.

---

## 1. Setup

The flat-chart constant-mode Hamiltonian is
`H_cl(β) = -(4β)^{-1}Δ_V + β W(V)`, `V∈R^{3×3}`, `W(V)=Σ_{1≤i<j≤3}|v_i×v_j|²=½[(Tr G)²-Tr G²]`, `G=VVᵀ`, with `SO(3)` acting by simultaneous row rotations. The compact-quotient model uses `M_R=SU(2)_R³/Ad(SU(2))`, `H_{β,R}=-(4β)^{-1}Δ_{g_R}+βU_R`, `U_R(V)=(R⁴/2)Σ_{i<j}(1-\cos(2|v_i×v_j|/R²))`.

For a constant connection `A=(A_1,A_2,A_3)∈(su(2)≅R³)³` with `ad_{A_j}=2[A_j]_×`, the adjoint covariant Laplacian on momentum `k` is
`L_k(A)=k²I+4SI-4Σ_j A_jA_jᵀ-4i[B]_×`, `S=Σ_j|A_j|²`, `B=Σ_j k_jA_j`,
with Casimir sum `F(A)=½Σ_k Σ_{α=1}^3 √λ_α(k,A)` (regularized). Exact checks confirm the identity, `Tr L_k=3k²+8S` with zero imaginary trace, and the lift example `[h_1',h_2]=5[h_1,h_2]` for `h_1=(π/2)σ_3`, `h_1'=(π/2+2π)σ_3`, `h_2=(π/2)σ_1`.

---

## 2. R1 - Kernel and conical term of the noncommuting determinant

At `k=0`, `L_0(A)=4(SI-Σ_j A_jA_jᵀ)` satisfies, for every `X∈R³`,
`XᵀL_0(A)X = 4Σ_{j=1}^3 |A_j×X|² ≥ 0`.
Hence `ker L_0(A)={X: A_j×X=0 ∀j}`: dimension `3` at `A=0`, dimension `1` for collinear nonzero `A_j` (commuting triple), and dimension `0` iff some `A_i×A_j≠0` (noncommuting triple). Exact rational examples verify singularity on a commuting triple and positive definiteness (`det=2`) on the pair `((π/2)e_3,(π/2)e_1,0)`.

For the explicit family
`A_j(t)=α_j e_3+t z_j`, `α=(1,1,1)`, `z_1=(1,0,0)`, `z_2=(0,1,0)`, `z_3=(-1,-1,0)`,
one has `Σα_i z_i=0` and exact identities:
- `W(A(t)) = Σ_{i<j}|α_i z_j-α_j z_i|² + t⁴Σ_{i<j}(z_i×z_j)² = 12t²+3t⁴`;
- `L_0(A(t))e_3 = 16t² e_3` (exact eigenvector for all tested rational `t`, including `t=±1/10, 3/100, -7/50`);
- the other two eigenvalues are positive and analytic in `t²` (at `t=1/10` exactly `12.04` and `12.12`, with `λ_C=4/25`).

Therefore the `k=0` Casimir term is `½√λ_C + analytic even = 2|t| + analytic even`: even, homogeneous of degree one, one-sided slopes `±2` at the commuting point, not differentiable. Every local counterterm `cW(A(t))=c(12t²+3t⁴)` is smooth and even and cannot cancel `2|t|`. Thus, for the literal Casimir sum including `k=0`, the noncommuting determinant differs from the commuting one-loop potential by a non-smooth conical term, not merely by `cW` plus a smooth bounded function. If the zero-momentum mode is excluded (standard nonzero-mode convention), the finite-box sum is analytic in `A` across the commuting locus, and the analogous non-analyticity appears only in the infinite-volume continuum limit as the standard `λ_C^{3/2}` (`|t|³`) term, which is likewise not a polynomial counterterm.

---

## 3. R2 - Transverse zero-point potential: lift dependence and periodicity erratum

Write `v_i=α_i e_3+z_i` with `z_i⊥e_3`. Exact algebra gives
`Σ_{i<j}|α_i z_j-α_j z_i|² = |α|²Σ_i|z_i|² - |Σ_i α_i z_i|²`,
`W(V) = Σ_{i<j}|α_i z_j-α_j z_i|² + Σ_{i<j}(z_i×z_j)²`.
In the tilt gauge `Σα_i z_i=0` the transverse quadratic Hamiltonian is a four-dimensional isotropic oscillator `-(4β)^{-1}Δ_z + β|α|²|z|²`; matching `(1/2)mω²=β|α|²`, `1/(2m)=(4β)^{-1}` gives `m=2β`, `ω=|α|`, and ground energy `E_harm(α)=4·ω/2=2|α|` in dimensionless units; the quartic term only raises the exact transverse ground energy, `E_f^exact(α,β)≥2|α|`.

`E_harm(α)=2|α|` is not `π`-periodic in `α_j` and is not a function on the adjoint holonomy quotient:
- `E_harm(0,0,0)=0` versus `E_harm(π,0,0)=2π` for `g_1=-I,g_2=g_3=I` versus `g_i=I`, although `Ad(g_j)=id` in both cases;
- on the Weyl alcove `|α_j|≤π`, `max E_harm = 2√3π = 10.882796...` at `α=(±π,±π,±π)` (all `g_i=-I`), where the π-periodic commuting one-loop potential has its cusp minimum `0`.

Certified rational brackets give `2√3π > 10.882796 > Ω_crit^0(1)=9.837230644 > 6.528 > 6.5225 > √3π=5.441398...`. Consequently, at `β=1`, the constant-mode transverse zero-point potential is not excluded by the oscillation budget: its harmonic oscillation exceeds both the zero-flux free-rotor threshold and the K=210/K=238 allowances. The periodic benchmark `√3π` applies to the commuting one-loop potential `U_T(d;L)` and its harmonic approximation, not to `E_harm`.

---

## 4. R3 - Exact `cW` counterterm coupling rescaling and scheme boundary

For `c>-β`, set `β'=√(β(β+c))` and `λ=β'/β`. Matching kinetic and potential coefficients gives the exact operator identity
`H_cl(β)+cW(V) = (-(4β)^{-1}Δ_V + (β+c)W) = λ H_cl(β')`.
Exact rational triples `(β,c,β',λ)=(1,9/16,5/4,5/4),(2,5/2,3,3/2),(3/4,9/4,3/2,2)` verify the identity.

With `μ_j(β')=β'^{-1/3}μ_j(1)` from exact dilation, the compressed shifted Ritz eigenvalues satisfy
`μ_j^{(c)}(β)=λ μ_j(β')`, and at `β=1`, `μ_j^{(c)}(1)=(1+c)^{1/3}μ_j(1)`.
- For `c∈(-1,0)`, `(1+c)^{1/3}<1`, every Ritz upper bound decreases, and the K=210 lower bound becomes strictly larger than its `c=0` value `680δ`; negative `cW` never removes the certified flat-chart failure.
- For `c>0`, `(1+c)^{1/3}>1`, the lower bound decreases and eventually drops below `δ`; the Ritz certificate alone then stops certifying failure. On the compact quotient the limit `c→+∞` still fails: `W=0` identically on the commuting torus `V=α nᵀ`, transverse modes acquire mass `∼√c|α|`, and the low-lying spectrum reduces to the three-dimensional free rotor at `x=1/(4β)`, whose trace is at least `6e^{-1/4}+8e^{-3/4}=8.4517≫δ` at `β=1` (certified).
- On the compact chart `|v_i|≤π`, `0≤W≤3π⁴=292.2273...` (max attained at three pairwise orthogonal length-`π` vectors), so `osc(cW)=3π⁴|c|`, exceeding the `6.5225` allowance iff `|c|>0.02232`. Since `c` is a finite renormalization-scheme parameter, a tiny `|c|=0.03` is outside the oscillation budget even though the exact coupling law shows it is harmless to the failure conclusion. The bounded-oscillation budget applies to the total renormalized potential, not to a separately subtracted local counterterm.

---

## 5. R4 - Odd `det V` sector

The `SO(3)` invariant ring of three vectors is `R[V]^{SO(3)}=R[G]⊕det(V)R[G]`, `(\det V)²=\det G`. Exact checks: `det(RV)=det V` for a rational `SO(3)` rotation, `det(-V)=-det V`, `V` and `-V` have the same `G` and the same `W`, and `W` is SO(3)-invariant and even. Hence `H_cl` commutes with `V↦-V` and preserves both sectors. Polynomials in `G` of `G`-degree `≤4` number `1+6+21+56+126=210` (even sector); odd states `det V·P(G)` number `1,7,28` at `G`-degree `≤0,1,2`. Thus "physical wavefunctions are functions of `G`" describes the even/O(3) sector only; the 28-state odd sector must accompany the 210-state even sector in full SO(3)-invariant Ritz statements.

---

## 6. Scope and robustness

Robust and unchanged: the fiber-operator identity and trace orientation-independence; the lift commutator ratio `5`; the zero-mode kernel iff commuting holonomy; the bounded-potential min-max oscillation theorem; the certified K=210 even and K=238 full-invariant Ritz bounds; the compact-quotient cutoff-transfer theorem. The findings above sharpen the description of nonzero-mode and noncommuting determinant contributions in the reduced models: a conical non-smooth term that no local counterterm cancels, a lift-dependent transverse zero-point potential with oscillation `2√3π`, an exact `(β',λ)` law for `W`-dependent counterterms, and the missing odd invariant sector. Actual 4D SU(2) Wilson `(B°)`, `(B_tun)`, `E`, the nonperturbative effective potential, flux/twist sectors, and the mass gap remain `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
