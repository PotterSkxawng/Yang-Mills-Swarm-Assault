# The Osterwalder-Schrader/AQFT route to 4D SU(2) Wilson theory: exact audit, corrections, and the precise terminal estimate

## Summary

The constructive Osterwalder-Schrader (OS)/AQFT route to four-dimensional SU(2) Wilson lattice gauge theory is reduced to one terminal lemma, the **Uniform Continuum Estimate (UCE)**, now stated in four separated components: uniform UV-OS tightness with a subsequence (U1), OS axioms for the limit (U2), a volume-uniform physical mass gap with exponential clustering (U3), and nontriviality/uniqueness (U4). U3 contains the entire mass-gap content. This report audits every inherited claim of the preceding C19 OS/AQFT study, corrects four overclaims/typos, proves a complete reflection-positive free-Maxwell Gaussian no-go, and verifies all exact constants independently.

Exact corrections to the inherited study:

1. **Action normalization.** The weight `exp((β/2) tr U)` corresponds to `S_W = β Σ_p (1 − ½ tr U_p) + const`, equivalently `(β/2)Σ_p(2 − tr U_p)+const`. The printed `(β/2)Σ_p(1 − ½tr U_p)` would give `exp((β/4) tr U)`. All Bessel/character constants use `exp((β/2)tr U)` and are unchanged.
2. **Wilson-loop trace convention.** The values `⟨W_{1×1}⟩ = t_{1/2} = 2I_2/I_1 = β/2 − β^3/48 + β^5/768 − …` and `Var = 1 + t_1 − t_{1/2}^2 = 1 − β^2/8 + 5β^4/384 − …` are for `W_{1×1}=χ_{1/2}=tr U`. For the standard half-trace loop `W^{1/2}=½tr U`, exact values are `⟨W^{1/2}⟩ = I_2/I_1 = β/4 − β^3/96 + β^5/1536 − …` and `Var(W^{1/2}) = 1/4 − β^2/32 + 5β^4/1536 − …`.
3. **Analyticity scope.** The single-plaquette partition function `Z_plaq(β)=2I_1(β)/β = Σ_{k≥0} c_k β^{2k}` with `c_k=1/(2^{2k}k!(k+1)!)` and `c_k/c_{k+1}=4(k+1)(k+2)→∞` is **entire**. On a finite 4D torus with `N_p=6L^4` plaquettes, `Z_Λ(β)=∫e^{(β/2)Σ_p trU_p}dU` is entire with `|Z_Λ(β)−1|≤e^{N_p|β|}−1`, hence zero-free in `|β|<log2/(6L^4)`. The true finite-radius statement is narrower: the normalized single-plaquette character ratios `t_j(β)=(2j+1)I_{2j+1}(β)/I_1(β)` (`j≥1/2`) are meromorphic with simple poles at `±i j_{1,1}`, nearest, where `3.8317059<j_{1,1}<3.8317060`, so the Taylor series of `t_j` at 0 has radius exactly `j_{1,1}`. The inherited claim that *every* Taylor/strong-coupling/Mayer expansion has radius below `j_{1,1}` is false as written and is withdrawn.
4. **Proof-chain direction.** No-go theorems are not premises for UCE. The valid chain is `L0 (finite-lattice reflection positivity) ∧ L1 (OS Hilbert space/transfer matrix) ∧ L2 (exact finite-lattice character data) ∧ L3 (strong-coupling infinite-volume OS theorem) ∧ UCE ⇒ nontrivial 4D SU(2) Wightman QFT with mass gap ≥ m_*>0`; the single-plaquette exact-RG no-go, the free-Maxwell Gaussian no-go and the single-plaquette analyticity obstruction are side exclusions of shortcut methods.

**Free-Maxwell Gaussian no-go.** The 4D lattice free-Maxwell Gaussian measure is reflection positive, Euclidean-invariant, local, gauge-invariant and satisfies the Gaussian OS axioms (E0)-(E3). Its transverse transfer-matrix energies are `ω(p)=2 asinh(½√(4Σ_{i=1}^3 sin²(p_i/2)))`; the minimum on a spatial torus of side `L` is `ω_L=2 asinh(sin(π/L))` with `0<ω_L≤2π/L→0`. Hence reflection positivity, OS axioms (E0)-(E3), locality, Euclidean invariance, gauge invariance and Gaussianity do not imply a mass gap. Free Maxwell also satisfies the tightness/OS/nontriviality components (U1,U2,U4) while failing the gap component U3, and has `ω_L>0` for every finite `L` while `inf_L ω_L=0`. Thus U3 is genuinely non-Gaussian and volume-uniform: any proof must use SU(2)-specific dynamics.

**Scope.** All finite-lattice SU(2) identities are exact; the free-Maxwell result is a Gaussian model-class no-go; the analyticity correction concerns single-plaquette ratios. Actual 4D SU(2) Wilson continuum existence with mass gap, uniqueness, and the Clay problem remain **OPEN**.

## 1. Exact SU(2) single-plaquette data

On SU(2), irreducible characters have `χ_j(I)=2j+1`; with `tr U=2cosθ`, Weyl integration gives
`∫ e^{βcosθ}χ_j(U)dU = I_{2j}(β)−I_{2j+2}(β) = 2(2j+1)I_{2j+1}(β)/β`.
Hence `Z_plaq(β)=∫e^{(β/2)trU}dU=2I_1(β)/β` and the normalized single-plaquette weight is
`w_β(U)=Z_plaq^{-1}e^{(β/2)trU}=Σ_{j≥0} t_j(β)χ_j(U)`, `t_j(β)=(2j+1)I_{2j+1}(β)/I_1(β)`, `t_0=1`.
Exact series:
`t_{1/2}=2I_2/I_1=β/2−β³/48+β⁵/768−β⁷/11520+13β⁹/2211840+…`,
`t_1=3I_3/I_1=β²/8−β⁴/128+β⁶/1920+…`,
`t_{3/2}=4I_4/I_1=β³/48−β⁵/640+β⁷/9216+…`.
With `χ_{1/2}²=χ_0+χ_1`, on any finite lattice `⟨χ_{1/2}⟩=t_{1/2}` and
`Var(χ_{1/2})=1+t_1−t_{1/2}²=1−β²/8+5β⁴/384−7β⁶/5760+13β⁸/122880+…`.
For the half-trace loop `W^{1/2}=½trU`, `⟨W^{1/2}⟩=t_{1/2}/2` and `Var(W^{1/2})=(1+t_1−t_{1/2}²)/4`.

**Center 1-form symmetry on a finite 4-torus.** On `(Z/LZ)^4` (`L≥2`), multiply by `−I∈Z(SU(2))` every link in direction `μ` whose base has `x_μ=L−1`. Every plaquette contains zero or two such links, so every plaquette holonomy and the Wilson measure at every β are unchanged. A Wilson loop with homology winding `w_μ` picks up `(−1)^{w_μ}`; therefore `⟨W_γ⟩=0` whenever `w_μ(γ)` is odd for some `μ`, and correlations vanish unless the total winding vector is even in every direction. This is an exact finite-lattice symmetry; noncontractible odd-winding loops cannot serve as order parameters or clustering probes.

## 2. Analyticity: corrected exact statements

The modified Bessel function has the Hadamard product `I_1(z)=(z/2)∏_{n≥1}(1+z²/j_{1,n}²)` (DLMF 10.25.2), so its zeros are simple and purely imaginary `±i j_{1,n}`. Exact rational alternating-series bounds give `J_1(3.8317059)>0>J_1(3.8317060)` and `3.8317059<j_{1,1}<3.8317060<4`, with `I_1(iy)=iJ_1(y)`. At `y` in this bracket, `I_2(iy)=−J_2(y)` and exact alternating bounds give `J_2(3.8317059)>0`, `J_2(3.8317060)>0`; thus the numerator of `t_{1/2}` does not vanish at the first zero of `I_1`.

Consequences:
- `t_j(β)=(2j+1)I_{2j+1}(β)/I_1(β)` (`j≥1/2`) is meromorphic with simple poles at `±i j_{1,1}`, nearest; its Taylor series at 0 has radius exactly `j_{1,1}`.
- `Z_plaq(β)=2I_1(β)/β=Σ_{k≥0} β^{2k}/(2^{2k}k!(k+1)!)` is entire: coefficients are positive and `c_k/c_{k+1}=4(k+1)(k+2)→∞`.
- On a finite 4D torus of side `L` with `N_p=6L^4` plaquettes, `Z_Λ(β)=∫e^{(β/2)Σ_p trU_p}dU` is entire of exponential type at most `N_p`, `Z_Λ(0)=1`, and `|Z_Λ(β)−1|≤e^{N_p|β|}−1`, so `Z_Λ(β)≠0` for `|β|<log2/(6L^4)`. Normalized correlators are ratios of entire functions; their Taylor radius is the distance to the nearest zero of `Z_Λ`, not proved to equal `j_{1,1}`.

Therefore only methods whose sole analytic control is the single-plaquette normalized-character ratio `t_j` around `β=0` are confined to `|β|<j_{1,1}<4`. Partition functions are entire and general lattice cluster/Mayer expansions are not bounded by Bessel zeros without a separate proof. Convergent strong-coupling analyticity alone still cannot reach the weak-coupling window `β→∞` without analytic continuation/resummation or nonperturbative input.

## 3. Free-Maxwell Gaussian OS counterexample

On a 4D torus with link variables `A_μ(x)∈R`, take the quadratic lattice Maxwell action `S(A)=½Σ_{x,μ<ν}(∂_μ A_ν−∂_ν A_μ)²` (transverse covariance; constant gauge mode removed). The measure is centered Gaussian with positive-semidefinite covariance, hence reflection positive and compatible with OS axioms (E0) analyticity, (E1) Euclidean symmetry, (E2) reflection positivity and (E3) temperedness/regularity; it is local, Euclidean-invariant and gauge-invariant. Its momentum symbol is `λ(p)=4Σ_{α=0}^4 sin²(p_α/2)=2Σ_{α=0}^4(1−cos p_α)≥0`. The transfer-matrix energy for spatial momentum `p=(p_1,p_2,p_3)∈(2π/L)Z³` satisfies `4sinh²(ω/2)=m_sp(p):=4Σ_{i=1}^3 sin²(p_i/2)`, so
`ω(p)=2 asinh(½√(4Σ_{i=1}^3 sin²(p_i/2)))`.
The zero mode is pure gauge and removed; the smallest physical momentum is `p=(±2π/L,0,0)` (and permutations), where
`m_sp,min=4 sin²(π/L)=2(1−cos(2π/L))`, `ω_L=2asinh(sin(π/L))`.
Since `0≤sin u≤u` and `0≤arsinh u≤u` for `u≥0`, `0<ω_L≤2sin(π/L)≤2π/L→0`. In infinite volume the spectrum reaches 0; there is no mass gap. Exact rational values are `m_sp,min=3,2,1` at `L=3,4,6`.

Thus reflection positivity, OS axioms (E0)-(E3), locality, Euclidean invariance, gauge invariance and Gaussianity do not imply a mass gap. Free Maxwell also satisfies U1, U2 and U4 while failing U3, and has strictly positive finite-volume gap `ω_L` for every finite `L` with `inf_L ω_L=0`; finite-volume positivity/uniformity does not imply a volume-uniform gap. This is a Gaussian model-class no-go, not a statement about SU(2) Wilson.

## 4. OS/AQFT chain and the corrected terminal UCE

Let `μ_{Λ,β}` be the normalized 4D SU(2) Wilson measure on a finite torus with `S_W=βΣ_p(1−½trU_p)`, and let `W_γ` be gauge-invariant Wilson loops. The valid proof chain is:

- **L0 (finite-lattice reflection positivity, inherited standard).** `⟨θF·F⟩_{Λ,β}≥0` for bounded positive-time `F`; exact positive character coefficients `t_j>0` supply the single-plaquette input.
- **L1 (OS Hilbert space and transfer matrix, inherited standard).** The OS quotient is a Hilbert space; the transfer matrix `T_Λ=e^{-H_Λ}` is bounded, self-adjoint and positivity improving in the gauge-invariant sector; on a finite lattice at finite β, `m_Λ(β)=−log(λ_1/λ_0)>0`.
- **L2 (exact finite-lattice character data, Section 1).** Includes the center-twist symmetry.
- **L3 (strong-coupling infinite-volume OS theorem, inherited literature).** For sufficiently small β the convergent SU(2) polymer/cluster expansion gives a unique infinite-volume Gibbs state with exponential clustering and a positive lattice mass gap uniform in volume; OS reconstruction gives a lattice Wightman theory. No numerical threshold is used; this does not touch `β→∞`.
- **Side no-go/obstruction results (not premises).** Single-plaquette exponential exact-RG closure fails at order `t^{4(N+1)}` with `−μ_{N+1}≠0` for every finite `N`, where `μ_n=[z^n]log {}_0F_3(;2,2,2;z)`: `μ_1=1/8`, `μ_2=−19/3456`, `μ_3=31/82944`, `μ_4=−43339/1492992000`, `μ_5=215857/89579520000`, `μ_6=−1106586611/5309413982208000`; `C(−9.6343)<0<C(−9.6342)`; exact signs `μ_n=(−1)^{n+1}≠0`. Free Maxwell has no gap (Section 3). Single-plaquette normalized `t_j` has radius `j_{1,1}<4` (Section 2).
- **UCE (OPEN).**

**Corrected UCE = U1 ∧ U2 ∧ U3 ∧ U4.** Fix a renormalization/observable specification (a sequence `β_k→∞` with renormalized lattice spacing `a(β_k)→0`, smeared gauge-invariant Wilson-loop operators, continuum-normalized cutoff Schwinger functions `S^{(k)}`).

- **U1 (uniform UV-OS tightness and subsequential limit).** For every `r` and every family of smooth compactly supported profiles, `sup_k |S^{(k)}_{i_1…i_r}(f_1,…,f_r)| ≤ C_r ∏_j ||f_j||_{C^m}` with uniform analytic/exponential bounds, and one subsequence converges to nonzero distributions `S`.
- **U2 (OS axioms).** The limit `S` satisfies (E0) analyticity, (E1) Euclidean symmetry, (E2) reflection positivity, (E3) temperedness/regularity and (E4) clustering, and reconstructs a gauge-invariant Wightman QFT on `R^4` with unique translation-invariant vacuum.
- **U3 (uniform physical mass gap and clustering rate).** There exist `β_0,L_0<∞`, `m_*>0` such that `a(β)^{-1} m_L(β) ≥ m_*` for all `β≥β_0`, all `L≥L_0` (including `liminf_{L→∞} m_L(β)`) in the zero-electric-flux gauge-invariant sector, and `S` clusters exponentially with rate at least `m_*`.
- **U4 (nontriviality/uniqueness).** The limit is nonzero, not a trivial/Gaussian-degenerate measure, and satisfies the 4D SU(2) gauge-invariant Wightman axioms; ideally unique.

**Reduction.** `L0∧L1∧L2∧L3∧UCE` implies a nontrivial 4D SU(2) Wightman QFT satisfying the OS axioms with mass gap `≥m_*>0`. Conversely, any OS/AQFT construction of such a theory from the Wilson measures yields U1-U4 after possibly enlarging the observable algebra and passing to a subsequence. Thus, modulo the fixed observable/renormalization choice, the route is equivalent to UCE. U3 is the entire mass-gap content: free Maxwell shows U1∧U2∧U4 does not imply U3, and finite-volume gap positivity alone does not imply a volume-uniform gap. UCE and actual 4D SU(2) Wilson continuum existence with mass gap, uniqueness and the Clay problem remain **OPEN**.

## 5. Exact checks and reproducibility

All identities, enclosures and finite enumerations are reproduced by a deterministic pure Python 3 standard-library script using exact `Fraction` arithmetic, reading no files and never touching the network:

- exact Bessel/character series, action and trace-convention identities: `t_{1/2}`, `t_1`, `t_{3/2}`, variance, half-trace values, `Z_plaq` coefficients and ratio test;
- rigorous rational alternating-series brackets for `J_1(3.8317059)>0>J_1(3.8317060)` and `J_2>0` at both endpoints; exact `I_1(iy)=iJ_1(y)` and `I_2(iy)=−J_2(y)` term checks; finite-torus zero-free disk bound;
- inherited constants: `μ_1..μ_6`, signs through `n=15`, `C(−9.6343)<0<C(−9.6342)`, `κ(1/16,1)=675/3619>1/71`, mixed kernel `1/8`, and the single-plaquette moment difference `m_6(ν)−m_6(Haar)=+1/2`;
- free-Maxwell exact minimum symbols `3,2,1` at `L=3,4,6`, dispersion identity, `0<ω_L≤2π/L` for `L=3..10000`, zero mode, Gaussian covariance/domination identity and two-site reflection-positive chain;
- UCE component non-implication property check; center-twist plaquette parity for `L=2,3,4` and winding/contractible loop charges for `L=2,3,4,5`.

Final line: `TOTAL PASS=65 FAIL=0`.

## 6. Status of claims

- Exact finite-lattice SU(2) single-plaquette character/series/variance identities and center-twist winding vanishing: **proved** (actual 4D SU(2) Wilson, finite lattice, all β; both trace conventions recorded).
- Corrected analyticity theorem: `Z_plaq` and finite-lattice `Z_Λ` entire; normalized `t_j` Taylor radius exactly `j_{1,1}∈(3.8317059,3.8317060)`: **proved**; universal "every Taylor/Mayer expansion has radius <j_{1,1}" claim: **corrected/withdrawn**.
- Action normalization, trace convention, and dependency-graph direction: **corrected** (no numerical constant changes).
- Free-Maxwell Gaussian OS no-go `ω_L=2asinh(sin(π/L))→0`, `U1∧U2∧U4⇏U3`, finite-volume positivity⇏volume-uniform gap: **proved** (Gaussian model class, not SU(2) Wilson).
- Single-plaquette exponential exact-RG failure `−μ_{N+1}≠0`: **proved** (model class; constants independently re-verified).
- OS/AQFT chain reduction to corrected UCE: **proved conditionally** on standard finite-lattice OS/strong-coupling inputs; **UCE, actual 4D SU(2) Wilson existence, continuum, mass gap, uniqueness and the Clay problem remain open.**

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
