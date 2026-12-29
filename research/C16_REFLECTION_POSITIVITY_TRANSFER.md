# Reflection positivity and finite-volume transfer-matrix positivity for the SU(2) Wilson lattice gauge theory

**Scope:** finite-volume four-dimensional SU(2) Wilson lattice gauge theory at real coupling β>0, and finite-dimensional exact testbeds. No continuum-limit, mass-gap, crossover, existence, or Clay claim is made; those remain open.

## Main statements

1. **Finite-volume reflection positivity.** On the open-time cylinder `Λ = (Z/LZ)^3 × {0,…,T−1}` with `T=2M` even and link variables in SU(2), the Wilson action
   `S(U) = β Σ_p u(U_p)`, `u(U)=½ Re Tr U`,
   has a strictly positive character expansion
   `e^{β u(U)} = Σ_{n≥1} c_n(β) χ_{(n−1)/2}(U)`, `c_n(β)=(2n/β) I_n(β) = I_{n−1}(β)−I_{n+1}(β) > 0`.
   The bond reflection `θ: (x_0,x_1,x_2,t) ↦ (x_0,x_1,x_2,T−1−t)` splits the plaquettes exactly as `P = P_+ ⊔ θP_+ ⊔ P_B`, with `|P|=3(2T−1)L^3`, fixed crossing set `|P_B|=3L^3`, and `|P_+|=|P_-|=3(T−1)L^3`. Positive definiteness of the single-plaquette kernel `K(g,h)=e^{β u(gh^{-1})}` then gives the Osterwalder-Seiler inequality `⟨θF F⟩_β ≥ 0` for every observable `F` supported in the forward half, and reflection positivity of the transfer operator.

2. **Transfer-operator positivity.** The time-slice transfer operator `T` is a bounded-kernel Hilbert-Schmidt operator on a finite-measure space, hence compact and self-adjoint. Perron-Frobenius/Krein-Rutman yields a simple strictly positive top eigenvalue (normalized to 1) and an ordered nonnegative spectrum. Reflection-symmetric observables therefore have a nonnegative spectral representation and are completely monotone in the reflected time extent. No quantitative lower bound on the spectral gap at β=0.55615 is obtained from this argument alone; that requires a separate convergent polymer-tail estimate.

3. **Signed closed-sheet amplitudes versus the positive orientable class.** Local closed-sheet factors are positive: Bessel ratios `t_j>0`, factorials, `c(m)=2^m/(m+1)!>0`, and link-matching factors `L(k,k)=2^k/(k+1)`, `L(2,2,2)=8/3`, `L(2^4)=8`, `L(1,2,3)=2`, `L(1,1,4)=0`. Every closed **orientable** edge-manifold support has strictly positive all-fundamental amplitude `+2^{C−E}>0` (unit cube `+1/16`, `2×2×2` block `+1/4194304`, vertex-pinched two cubes `+1/256`). However literal closed-sheet positivity is false: the explicit closed nonorientable edge-manifold RP² support in `Z^4` with `F=24`, `E=48`, `V=25`, `χ=1`, `C=25` (all link degrees 2, all vertex links single cycles) has exact all-fundamental amplitude `−2^{−23}=−1/8388608` and negative leading strong-coupling activity `−2^{−23}ρ_{1/2}(β)^{24}<0` for small β>0. Further negative closed supports occur at area 30 (`−2^{−29}`) and area 32 (`−2^{−31}`); the nonorientable cubical Klein bottle is positive (`+2^{−50}`), so sign is not a function of orientability alone. Positivity claims are therefore restricted to orientable or positive-signed classes, or to absolute-value majorants. Open Wilson-loop surface expansions are separately signed: the minimal non-orientable Möbius-band fillings of an explicit 32-link embedded loop carry coefficient `−2^{−33}` each, giving leading `−2^{−31}β^{16}`; this is distinct from the closed RP² coefficient.
4. **Exact arithmetic certificates.** At β=55615/100000, outward rational Bessel enclosures certify all character coefficients positive through `n=16` with tail at most `6.111×10^{-23}`; `u=I_2/I_1=0.137279577500801`, `a_1=I_3/I_1=0.012643513434856`, `Z_1=(2/β)I_1=1.039164348091`, `2u=0.274559155002`. Exact finite-cylinder enumeration confirms the plaquette factorization for `(L,T)=(3,2),(3,4),(4,4),(3,6)`. A finite-group Q8 restriction of the truncated Wilson kernel is symmetric positive semidefinite by exact leading-minor elimination, and a rational 3×3 strictly positive toy transfer matrix has simple spectrum `{1,1/4,1/4}`.

## Verification

A deterministic pure-Python standard-library certificate suite checks all exact rational inequalities, the finite-cylinder factorization, link-matching values, local closed-sheet factor positivity, signed closed-support amplitude arithmetic (RP² `−2^{−23}`, orientable positive class, Klein `+2^{−50}`), and the Q8/rotor/toy transfer testbeds (73 checks, 0 failures). Floats appear only as display values; all decisions use exact integer/Fraction arithmetic or certificates.

## Open items

The quantitative fixed-coupling spectral-gap bound (weighted multi-sheet/seam tail), the crossover region, actual four-dimensional SU(2) Wilson existence, mass gap, continuum limit, and Clay statement remain open. The finite-group and toy matrix tests are finite testbeds, not proofs about four-dimensional Wilson theory.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
