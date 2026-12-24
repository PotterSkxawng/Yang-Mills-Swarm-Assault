# The Osterwalder-Schrader/AQFT route to 4D SU(2) Wilson theory: exact reduction to a uniform continuum estimate and three certified closure obstructions

## Summary

The constructive Osterwalder-Schrader (OS)/AQFT route to four-dimensional SU(2) Wilson lattice gauge theory is reduced to one sharp terminal lemma, the **Uniform Continuum Estimate (UCE)**: uniform UV-OS tightness along a sequence of cutoffs with lattice spacing `a(β)→0`, together with a uniform positive physical mass gap `a(β)^{-1} m_Λ(β) ≥ m_* > 0` and clustering of the limit. Every other step of the shortest OS chain is either proved or blocked by a certified no-go. Three natural shortcut closures are excluded exactly:

1. **Gaussian/free-field closure:** the reflection-positive 4D lattice free-Maxwell Gaussian gauge theory satisfies OS axioms (E0)-(E3), locality, Euclidean invariance and gauge invariance, but has exact finite-torus photon gap `ω_L = 2 asinh(sin(π/L)) → 0`; it has no mass gap. Reflection positivity plus (E0)-(E3) plus Gaussianity cannot imply a gap.
2. **Convergent strong-coupling / Mayer closure:** normalized SU(2) single-plaquette character coefficients have nearest poles at `β = ± i j_{1,1}`, with `3.8317059 < j_{1,1} < 3.8317060` (certified exactly). Convergent β-expansions around `β=0` are confined to `|β| < 3.8317060 < 4`, while a 4D continuum limit requires `β → ∞`.
3. **Single-plaquette exponential exact-RG closure:** for every finite coupling number `N`, no positive single-plaquette exponential coarse law reproduces the exact one-step blocked 4D SU(2) Wilson marginal beyond order `t^{4(N+1)}`; the leading mismatch is `−μ_{N+1} ≠ 0`, where `μ_n = [z^n] log {}_0F_3(;2,2,2;z)`. Exact constants: `μ_1=1/8`, `μ_2=−19/3456`, `μ_3=31/82944`, `μ_4=−43339/1492992000`, `μ_5=215857/89579520000`, `μ_6=−1106586611/5309413982208000`.

Exact finite-lattice SU(2) Wilson identities are also verified: single-plaquette character coefficients `t_{1/2}(β)=2I_2(β)/I_1(β)=β/2−β^3/48+β^5/768+O(β^7)`, `t_1(β)=3I_3(β)/I_1(β)=β^2/8−β^4/128+O(β^6)`, exact single-plaquette expectation `⟨W_{1×1}⟩=t_{1/2}`, variance `1−β^2/8+5β^4/384+O(β^6)`, and the exact center-twist vanishing `⟨W_γ⟩=0` for loops with odd homology winding on any finite 4-torus.

**Scope.** These results are exact finite-lattice identities, model-class no-gos, or method-class obstructions. They do not prove actual 4D SU(2) Wilson existence, uniqueness of the infinite-volume limit, or a mass gap; UCE and the Clay problem remain open.

## 1. The OS/AQFT chain

For the normalized 4D SU(2) Wilson measure `μ_{Λ,β}` on a finite lattice with single-plaquette weight `w_β(U)=exp((β/2)tr U)` and Wilson loops `W_γ`:

- **L0 (reflection positivity).** With reflection `θ` across a time-zero plane, `⟨θF·F⟩_{Λ,β} ≥ 0` for all bounded positive-time `F` (Osterwalder-Seiler theorem for compact gauge groups and positive-definite single-plaquette weights).
- **L1 (OS Hilbert space and transfer matrix).** The quotient of positive-time functions by the null space of the OS inner product is a Hilbert space `H_Λ`; the transfer matrix `T_Λ=e^{-H_Λ}` is bounded, self-adjoint, positivity improving in the gauge-invariant sector with simple vacuum `Ω_Λ` and eigenvalue `1`; the finite-lattice gauge-invariant gap `m_Λ(β)=−log(λ_1/λ_0)>0` for every finite β.
- **L2 (exact SU(2) character data).** Proved below.
- **L3 (strong-coupling infinite-volume regime).** For sufficiently small `β`, the classical convergent polymer expansion for the SU(2) character expansion gives a unique infinite-volume Gibbs state, exponential clustering and a positive lattice mass gap uniformly in volume; OS reconstruction yields a lattice Wightman theory. This is a standard inherited constructive theorem (blueprint only here; no quantitative threshold used).
- **L4 (single-plaquette exponential exact RG).** Blocked for all finite `N` by the exact no-go `−μ_{N+1} ≠ 0` (Section 4).
- **L5 (Gaussian/free-field approximation).** Blocked by the exact massless free-Maxwell counterexample (Section 3).
- **L6 (convergent strong-coupling analytic continuation).** Blocked by the exact analyticity radius `j_{1,1} < 4` (Section 2).
- **L7 (Uniform Continuum Estimate, UCE).** The single open terminal leaf (Section 5).
- **Conclusion.** `L0-L3` plus `UCE` imply a nontrivial 4D SU(2) Wightman quantum field theory satisfying the OS axioms with mass gap at least `m_*`. The dependency graph is acyclic and every path to the Clay conclusion passes through UCE.

An AQFT net route (isotony, locality, covariance, spectrum condition, vacuum) receives the same finite-lattice input and the same open leaf: the algebraic reconstruction adds no mass-gap estimate, and Haag duality is not needed for existence. Hence it is subject to the same UCE obstruction.

## 2. Exact SU(2) data and the analyticity wall

### 2.1 Character coefficients, single-plaquette expectation and variance

For SU(2), irreducible characters `χ_j` have `d_j=2j+1` and `χ_j(I)=2j+1`. With `tr U=2cos θ`, Weyl integration and the Bessel integral representation give
`w_β(U)=Σ_{j≥0} t_j(β)χ_j(U)`, `t_j(β)=(2j+1) I_{2j+1}(β)/I_1(β)`, `t_0=1`, `t_j>0`.
Exact series:
\[
t_{1/2}(\beta)=\frac{2I_2(\beta)}{I_1(\beta)}=\frac{\beta}{2}-\frac{\beta^3}{48}+\frac{\beta^5}{768}+O(\beta^7),\qquad
t_1(\beta)=\frac{3I_3(\beta)}{I_1(\beta)}=\frac{\beta^2}{8}-\frac{\beta^4}{128}+O(\beta^6).
\]
By character orthogonality, on any finite lattice,
\[
\langle W_{1\times1}\rangle_\beta=t_{1/2}(\beta),\qquad
\operatorname{Var}(W_{1\times1})=1+t_1(\beta)-t_{1/2}(\beta)^2=1-\frac{\beta^2}{8}+\frac{5\beta^4}{384}+O(\beta^6).
\]

### 2.2 Center 1-form symmetry on a finite 4-torus

On a periodic torus `(Z/LZ)^4` (`L≥2`), fix a direction `μ` and multiply by `−I∈Z(SU(2))` every link in direction `μ` whose base vertex has `x_μ=L−1`. Every plaquette contains zero or two such links, so all plaquette holonomies and the Wilson measure at every β are unchanged. A Wilson loop `γ` picks up `(−1)^{w_μ(γ)}`, where `w_μ` is the homology winding number. Therefore `⟨W_γ⟩_β=0` whenever `w_μ(γ)` is odd for some `μ`, and correlations of loops vanish unless the total winding vector is even. This is an exact finite-lattice symmetry of actual 4D SU(2) Wilson theory; noncontractible loops are zero for all β and cannot be order parameters or clustering probes.

### 2.3 Strong-coupling analyticity radius

The modified Bessel function `I_1` is entire of order 1 with Hadamard product (DLMF 10.25.2)
\[
I_1(z)=\frac{z}{2}\prod_{n=1}^{\infty}\left(1+\frac{z^2}{j_{1,n}^2}\right),
\]
where `j_{1,n}` are the positive zeros of `J_1` (all real). Thus the zeros of `I_1` are simple and purely imaginary, `± i j_{1,n}`. Since `I_2` has no common zero with `I_1` (the Wronskian of `I_0,I_1` is nonzero and the recurrence `I_0−I_2=2I_1/z` would force `I_0=I_1=I_2=0`), every `t_j(β)=(2j+1)I_{2j+1}/I_1` has genuine poles at `±i j_{1,1}`.

The first positive zero of `J_1` is certified exactly: for `x∈[3.8317,3.832]`, the terms of `J_1(x)=Σ_{k≥0}(−1)^k(x/2)^{2k+1}/(k!(k+1)!)` decrease in modulus from `k=1` onward, so exact rational partial sums plus the next term give rigorous enclosures. Evaluation at `x=3.8317059` and `x=3.8317060` gives opposite signs, hence
\[
3.8317059<j_{1,1}<3.8317060<4.
\]
Consequently every Taylor/strong-coupling/Mayer expansion in β around `0` has convergence domain inside `|β|<j_{1,1}<4`, whereas the 4D continuum limit requires `β→∞` (asymptotic freedom). Convergent strong-coupling analyticity alone cannot reach the UV/continuum window; nonperturbative input is mandatory. This is a method-class obstruction, not a claim about nonperturbative resummations or expansions around `β=∞`.

## 3. Gaussian/free-Maxwell counterexample

Consider the quadratic (free-field) expansion of the lattice gauge action around the identity, `U_μ(x)=exp(i A_μ(x))`, i.e. the 4D lattice free Maxwell Gaussian measure with inverse covariance given by the lattice curl Laplacian on transverse modes. It is a centered Gaussian measure with positive-semidefinite covariance, hence reflection positive and compatible with OS axioms (E0) analyticity, (E1) Euclidean symmetry, (E2) reflection positivity and (E3) regularity/temperedness; it is local, Euclidean-invariant and gauge-invariant. Its momentum symbol on a 4D torus is
\[
\lambda(p)=4\sum_{\alpha=0}^{3}\sin^2\!\left(\frac{p_\alpha}{2}\right)=2\sum_{\alpha=0}^{3}(1-\cos p_\alpha)\ge0.
\]
The transfer-matrix energy for spatial momentum `p=(p_1,p_2,p_3)` is determined by `4\sinh^2(\omega/2)=m_{sp}(p):=4\sum_{i=1}^3\sin^2(p_i/2)`, so
\[
\omega(p)=2\operatorname{arsinh}\!\left(\frac12\sqrt{4\sum_{i=1}^3\sin^2(p_i/2)}\right).
\]
The zero momentum mode is pure gauge; the smallest physical momentum is `p=(±2π/L,0,0)` (up to permutations), where
\[
m_{sp,\min}=4\sin^2(\pi/L)=2(1-\cos(2\pi/L)),\qquad
\omega_L=2\operatorname{arsinh}(\sin(\pi/L)).
\]
Since `0≤sin u≤u` and `0≤arsinh u≤u` for `u≥0`, `0<ω_L≤2π/L→0`. In infinite volume the spectrum reaches `0`, so there is no mass gap. Exact rational checks at `L=3,4,6` give `m_{sp,\min}=3,2,1` and verify the dispersion identity.

Therefore reflection positivity, (E0)-(E3), locality, Euclidean invariance, gauge invariance and Gaussianity do not imply a mass gap. Any proof of the SU(2) Wilson mass gap must use non-Gaussian, SU(2)-specific dynamics. This is a counterexample in the Gaussian model class, not a statement about SU(2) Wilson.

## 4. Single-plaquette exponential exact-RG no-go

Let
\[
C(z)={}_0F_3(;2,2,2;z)=\sum_{k\ge0}\frac{z^k}{k!\,((k+1)!)^3},\qquad \log C(z)=\sum_{n\ge1}\mu_n z^n.
\]
The leading-weight `2×2` blocked 4D SU(2) Wilson amplitude is governed by `C(z)`, and the cumulants are all nonzero with alternating sign `sign μ_n=(−1)^{n+1}`. Independent exact rational series inversion gives
\[
\mu_1=\frac18,\quad \mu_2=-\frac{19}{3456},\quad \mu_3=\frac{31}{82944},\quad \mu_4=-\frac{43339}{1492992000},
\]
\[
\mu_5=\frac{215857}{89579520000},\quad \mu_6=-\frac{1106586611}{5309413982208000},
\]
and exact signs/nonvanishing through `n=12`; an exact alternating-series enclosure gives `C(−9.6343)<0<C(−9.6342)`. Combined with the leading-weight reduction, for every finite `N≥1` no positive single-plaquette exponential law `q ∝ exp(Σ_{k=1}^N λ_k χ_k)` can reproduce the exact one-step blocked marginal beyond order `t^{4(N+1)}`; the leading mismatch is `−μ_{N+1}≠0`. Thus an OS-plus-exact-RG flow that stays in the finite-`N` single-plaquette exponential class cannot transport strong-coupling control to `β→∞`. Nonlocal, multi-loop or growing-cutoff couplings are unavoidable. This excludes only the finite-`N` single-plaquette exponential class at leading weight, not general renormalized trajectories.

## 5. Terminal open lemma: Uniform Continuum Estimate (UCE)

Let `β_k→∞` be a sequence with renormalized lattice spacing `a(β_k)→0` (asymptotic freedom), `m_Λ(β)` the gauge-invariant OS transfer-matrix gap in lattice units on a spatial torus of side `L`, and `S^{(k)}` the continuum-normalized Schwinger functions of smeared gauge-invariant Wilson-loop observables at cutoff `β_k`.

**UCE (open).** There exist `β_0<∞`, `m_*>0`, `C<∞` and a sequence `β_k→∞` with `a(β_k)→0` such that:

1. **UV-OS tightness and subsequential OS limit.** For every fixed collection of smooth compactly supported loop/smearing profiles, `S^{(k)}` satisfies uniform analytic/exponential bounds and converges subsequentially to nonzero Schwinger functions `S` satisfying OS axioms (E0)-(E3).
2. **Uniform physical mass gap and clustering.** For all `β≥β_0` and all spatial volumes `L`, uniformly in `L` (including the infinite-volume limit), the zero-electric-flux gauge-invariant sector satisfies `a(β)^{-1} m_Λ(β) ≥ m_* > 0`; and the limit `S` satisfies exponential clustering with rate at least `m_*` (OS axiom (E4)) and has a unique translation-invariant vacuum.
3. **Nontriviality and uniqueness.** The subsequential limit is nontrivial (not degenerate, Gaussian or trivial) and satisfies the 4D SU(2) gauge-invariant Wightman axioms; ideally the limit is unique.

**Reduction.** `L0-L3 + UCE` implies a nontrivial 4D SU(2) Wightman QFT satisfying the OS axioms with mass gap at least `m_*`. Conversely, any constructive OS/AQFT proof of the Clay mass gap for 4D SU(2) Wilson must establish a statement at least as strong as UCE, possibly in a different gauge-invariant smeared field algebra and renormalization scheme. UCE is the only open node of the chain.

The three obstructions explain why none of the elementary closures can prove UCE: Gaussianity kills the gap; convergent strong-coupling analyticity cannot reach `β→∞`; and finite-`N` single-plaquette exact RG cannot carry control from strong coupling to the continuum. External reports of a Wightman construction from the Wilson lattice (without uniqueness or mass gap) supply at most part of UCE(1) and none of UCE(2)-(3); actual 4D SU(2) Wilson existence with mass gap, uniqueness and the Clay problem remain open.

## 6. Exact checks and reproducibility

All finite identities, constants and enumerations above are reproduced by a deterministic pure Python 3 standard-library script using exact `Fraction` arithmetic, reading no files and using the network never:

- exact Bessel/character series `A1-A5`;
- rigorous rational enclosures for `J_1(3.8317059)>0>J_1(3.8317060)` (`B1-B3`);
- independent cumulant recurrence `μ_1..μ_6`, alternating nonzero signs through `n=12`, and exact signs `C(−9.6343)<0<C(−9.6342)` (`C1-C10`);
- inherited-exact-constant audit `κ(1/16,1)=675/3619>1/71` and mixed cut kernel `1/8` (`D1-D3`);
- free-Maxwell exact minimum symbol `3,2,1` at `L=3,4,6`, dispersion identity, and `0<ω_L≤2π/L` for `L=3..1000` (`E1-E4`);
- center-twist plaquette parity and winding/contractible loop charges on `L=2,3,5` tori (`F1-F3`);
- acyclicity of the OS chain DAG, reachability of the Clay conclusion only through the open UCE node, and uniqueness of the open leaf (`G1-G5`).

Final line: `TOTAL PASS=41 FAIL=0`.

## 7. Status of claims

- Exact finite-lattice SU(2) character/single-plaquette/variance identities and center-twist winding vanishing: proved (actual 4D SU(2) Wilson, finite lattice, all β).
- Free-Maxwell Gaussian OS counterexample `ω_L=2asinh(sin(π/L))→0`: proved (Gaussian model class; no-go for RP+(E0)-(E3)+Gaussianity ⇒ gap).
- Strong-coupling analyticity radius `j_{1,1}∈(3.8317059,3.8317060)`: proved (method-class no-go for convergent β-expansion).
- Single-plaquette exponential exact-RG closure failure `−μ_{N+1}≠0`: proved (model class, leading weight; constants and zero bracket independently re-verified).
- OS/AQFT chain reduction to UCE and the three closure obstructions: proved conditionally on the standard finite-lattice OS/strong-coupling inputs; **UCE, actual 4D SU(2) Wilson continuum existence, mass gap, uniqueness and the Clay problem remain open.**

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
