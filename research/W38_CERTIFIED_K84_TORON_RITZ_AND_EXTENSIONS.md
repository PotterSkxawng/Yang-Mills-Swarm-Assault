# Certified K=84 toron Ritz spectrum, all-β obstruction, canonical SO(3) extensions, and chart gluing

**Wave:** report · **Date:** 2026-12-23

**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`. All statements concern the reduced constant-mode/one-loop torus model unless explicitly labeled. **Actual 4D SU(2) Wilson / Clay remains `OPEN`; no top-tier or a candidate result actual-Wilson claim is made.**

## 1. Verdict card

1. **`PROVED` (certified computation) - exact rational Ritz K=84 at β=1.** In the full SO(3)-invariant polynomial basis of all monomials in the six entries of G=VVᵀ of total degree ≤3 (K=C(6+3,3)=84; a=1), exact integer Wishart moments and exact rational Sylvester inertia certify every Ritz eigenvalue upper bound λ_j<μ_j (j=1,…,83). Results: λ_1<4.833763900 (5-fold), λ_83<15.159950, and
   B_84(1)=∑_{j=1}^{83} e^{−λ_j} ≥ 7.01804307×10⁻² = 574.883 δ_ub,
   Ω_allow^{(84)}(1)=log(B_84(1)/δ) ≥ 6.354167.
   This more than doubles the earlier K=28 certified allowance 6.0751 and exceeds the K≥40 target. The first-gap bound is E_1−E_0≤λ_1<4.8338<log(1/δ)=9.01085.
2. **`PROVED` (exact scaling + exact rational Taylor check) - all β≥0.092 in the local-chart constant-mode model.** Under V=β^{−1/3}X, H_cl(β)=β^{−1/3}H_cl(1) and a(β)=β^{2/3}a_0. Rational alternating Taylor bounds with X³≥1/β give B_lb/δ_ub=1.03229 at β=23/250=0.092 (X=2769/1250) and 1.07504 at β=93/1000=0.093 (X=2759/1250). Hence (B°) fails for every β≥0.092 on the local chart, improving the earlier 0.102 certificate; numerical root of the K=84 certificate is β_c≈0.091128. On the compact quotient the transfer below 0.21 remains `PROOF SKETCH WITH GAPS`.
3. **`PROVED` (min-max + certified allowance) - added SO(3)-invariant potential budget.** Any bounded SO(3)-invariant added potential U with dimensionless oscillation Ω=sup U−inf U below the certified allowance (Ω<6.354 at β=1) cannot lift (B°): θ(H_cl+U)≥e^{−Ω}B_K. Both the gauge-invariant one-loop potential extension (oscillation Ω_1ℓ=2.066494) and the minimal oscillation of any V_nz extension agreeing on the commuting torus (Ω_nz=√3π−Ω_1ℓ=3.374904) lie strictly below 6.354.
4. **`PROVED` - canonical SO(3) invariance uses row norms, not eigenvalues of G; extension exists but is not unique.** On the commuting cone G=ααᵀ is rank 1, so spectral functions of G lose the individual |α_i|; the six entries of G (the SO(3) invariants v_i·v_j) are all needed. The explicit row-norm extension F_row(V)=V_nz(φ(|v_1|),φ(|v_2|),φ(|v_3|)), φ(r)=min(r,π−r)/π, is SO(3)-invariant, bounded, agrees with V_nz on the commuting torus, and has range [−Ω_nz,0] on the commuting cell (grid certified; corner/zero values exact). Every extension agreeing on the commuting torus has oscillation ≥Ω_nz; extensions are non-unique off the commuting cone. `COUNTEREXAMPLE` to uniqueness of a canonical extension.
5. **`PROVED` chart gluing / `PROOF SKETCH WITH GAPS` analytic compact transfer.** Exponential coordinates give a diffeomorphism of the open ball ||v_i||<π onto SU(2)³ minus the −I strata; boundary spheres ||v_i||=π collapse to g_i=−I (verified exactly for σ_x,σ_y,σ_z and diagonal unit n). On |v_i|≤π/2 the Haar-to-flat density ratio per SU(2) factor is (sin r/r)²∈[4/π²,1], so the triple ratio is ≥64/π⁶=0.0665. The topological/chart gluing is resolved, but the flat-chart Laplacian is not the compact quotient operator.
6. **`PROVED` obstruction - noncommuting one-loop determinants are lift-dependent.** Noncommuting holonomies cannot come from a flat connection: [h_i,h_j]≠0 gives curvature. Explicitly g_1=iσ_3, g_2=iσ_1 are noncommuting; the lifts h_1=(π/2)σ_3 and h_1'=(π/2+2π)σ_3 have the same exponential g_1 but curvature commutator norm ratio 5. Thus a noncommuting one-loop determinant is not a function on the holonomy quotient SU(2)³/Ad alone; any SO(3)-invariant bounded realization is nevertheless covered by the oscillation budget of item 3.
7. **`PROVED` adjudication - thin-torus one-loop asymptotic constant.** The constant C=Z_2(3/2)/(2π)=1.437745544887643 is correct; the parity-restricted C=0.50832… claim is a false erratum. Both m_1+m_2 parities contribute the same leading π/(2A^{3/2}r). Numerical residual at r=0.02 equals the full-lattice truncated sum (1.430274), not the even-parity sum (0.507196).
8. **`OPEN`.** Actual 4D SU(2) Wilson V_eff, (B°)/(B_tun), E, flux-sector transfer, compact-quotient analytic transfer below β=0.21, and nonperturbative one-loop determinants remain OPEN.

## 2. Model, exact moment engine, certification protocol

The constant-mode Hamiltonian is
\[
\widehat H_{\rm cl}(\beta)=-\frac{1}{4\beta}\Delta_V+\beta W(V),\qquad W(V)=\sum_{i<j}|v_i\times v_j|^2=\tfrac12[(\operatorname{Tr}G)^2-\operatorname{Tr}G^2]=e_2(G),
\]
with G=VVᵀ, SO(3) acting by simultaneous row rotations V↦RV; physical wavefunctions depend on the six entries of G. The commuting cone is rank(V)=1 (rank G=1), where W=0. Trial functions F_P(V)=P(G)e^{−a Tr G}; under the Gaussian weight the nine entries of V are i.i.d. N(0,σ²), σ²=1/(4a). Moments are exact integers by the Stein/Wishart recursion E[G_{ij}X]=3σ²δ_{ij}E[X]+2σ²∑_l E[(S_X)_{il}G_{jl}]. The engine forms integer matrices S_int,H_int (a=1: p=q=2, D_max=8, DS=8⁸, DH=4·8⁸).

Exact scaling: V=β^{−1/3}X gives H_cl(β)=β^{−1/3}H_cl(1), λ_j(β;a(β))=β^{−1/3}λ_j(1;a_0), a(β)=β^{2/3}a_0. Thus θ_cl(β) and B_K(β) are increasing in β; one β=1 certificate yields all β≥β_0 with rational X≥β_0^{−1/3}.

Certification: floating Jacobi eigenvalues propose rationals μ_j=⌊10^D λ_j⌋+2; exact rational Sylvester inertia of A=10^D DS·H_int−μ_j DH·S_int (Fraction LDLᵀ) verifies n_−(A)≥j+1, i.e. λ_j<μ_j. For y>0 the odd alternating Taylor partial sum ∑_{n=0}^{101}(−y)^n/n! is an exact rational lower bound for e^{−y}; every B_K(β)>δ inequality is verified in rational arithmetic.

**Certified K=84 table (a=1, β=1; G≤3, all 84 monomials):**

| quantity | certified value |
|---|---:|
| λ_0< | 3.274349 |
| λ_1< (5-fold) | 4.833764 |
| λ_6< | 5.265765 |
| λ_83< | 15.159950 |
| B_84(1)≥ | 7.018043×10⁻² |
| B_84(1)/δ_ub≥ (exact rational) | 574.883 |
| Ω_allow^{(84)}(1)≥ | 6.354167 |

The nested K=28 basis (G≤2) at a=11/10 reproduces λ_1<5.010046, B_28/δ≥434.90, Ω_allow≥6.0751.

**All-β exact rational checks (K=84, a=1):**

| β_0 | X=ceil(β_0^{−1/3}10⁴)/10⁴ | exact B_lb/δ_ub |
|---|---:|---:|
| 1 | 1 | 574.88300 |
| 23/250=0.092 | 2769/1250=2.2152 | 1.03229 |
| 93/1000=0.093 | 2759/1250=2.2072 | 1.07504 |

Therefore (B°) fails for every β≥0.092 in the local-chart constant-mode model; certified bracket [0.0911,0.092] by monotonicity.

## 3. Added-potential theorem, canonical extensions, noncommuting lifts

**Theorem (added potential).** Let U be bounded, SO(3)-invariant on the constant-mode chart, with oscillation Ω=s(sup U−inf U) in H_cl units. Then θ(H_cl+U)≥e^{−Ω}B_K(β). Hence (B°) fails whenever Ω<log(B_K(β)/δ). At β=1 with K=84 this excludes Ω<6.354 (certified); at β=0.092 the allowance is ≥0.0318, at β=0.093 ≥0.0723.

**Corollary.** U_1ℓ has range [0,2.06649415] on the fundamental adjoint cell and row-norm extension oscillation 2.0665<6.354. V_nz=U_1ℓ−2π|d| has V_nz(0)=0, V_nz(1/2,1/2,1/2)=−Ω_nz=−3.37490394; any extension agreeing on the commuting torus has oscillation ≥Ω_nz<6.354. Neither can lift (B°) at β=1 under min-max; lifting requires an added SO(3)-invariant potential with oscillation >6.354.

**Canonical extension.** F_row(V)=V_nz(φ(|v_1|),φ(|v_2|),φ(|v_3|)), φ(r)=min(r,π−r)/π, is SO(3)-invariant (|v_i|²=G_ii), bounded, agrees with V_nz on commuting triples, attains 0 at V=0 and −Ω_nz at |v_i|=π/2. Uniqueness fails: adding c·W(V)/(1+W(V)) gives a distinct SO(3)-invariant extension agreeing on the commuting cone. Eigenvalue-only functions of G cannot reproduce V_nz because G=ααᵀ has eigenvalues (|α|²,0,0); diagonal entries G_ii are required.

**Noncommuting determinant obstruction.** g_1=iσ_3, g_2=iσ_1 are noncommuting; lifts h_1=(π/2)σ_3 and h_1'=(π/2+2π)σ_3 have the same exponential but [h_1',h_2]=5[h_1,h_2]. A noncommuting one-loop determinant is lift/curvature-dependent and not a function on SU(2)³/Ad; no canonical lift-independent extension exists. Any bounded SO(3)-invariant realization enters the oscillation theorem and must exceed 6.354 at β=1 to change the conclusion.

## 4. Compact quotient chart gluing

1. exp: B_π(0)⊂su(2)→SU(2)\{−I} is a diffeomorphism; boundary |v|=π collapses to −I (exp(iπ n·σ)=−I verified for σ_x,σ_y,σ_z and diagonal n). The flat chart {||v_i||<π}/SO(3) is an open dense chart in SU(2)³/SO(3)_conj.
2. Haar density relative to flat Lebesgue in exponential coordinates is (sin r/r)²/(2π²); on |v_i|≤π/2 the triple-chart density ratio is in [64/π⁶,1]≈[0.0665,1].
3. The flat-chart Laplacian is not the Laplace-Beltrami operator of the glued compact quotient; therefore the rational K=84 certificate is proved on the local/cutoff model, while compact transfer below β=0.21 remains `PROOF SKETCH WITH GAPS`. At β≥0.21 the earlier cutoff margin is inherited; the K=84 allowance improves it by ≈1.25 in Ω.

## 5. Thin-torus asymptotic adjudication

For L=(1,1,r), T=1/2,
Ω_1ℓ(r)=π²/(24r³)+(r/π²)∑_{(m1,m2)≠0}[S_+(A;r)−(−1)^{m1+m2}S_−(A;r)], A=m1²+m2²,
with rS_+(A;r)→π/(2A^{3/2}) and S_−=O(r^{−1}e^{−π√A/r}). Both parities m1+m2 contribute π/(2A^{3/2}), so C=Z_2(3/2)/(2π)=1.437745544887643…. At r=0.02 residual 1.430274 equals the R=90 full-lattice truncated sum to <10⁻⁹; even-only truncated sum is 0.507196. The parity-restricted 0.50832 claim is refuted.

## 6. Consumer bridge and reproducibility

In the reduced constant-mode Hamiltonian, (B°) fails for every β≥0.092 locally (exact rational K=84 certificate), with first gap ≤4.834/s; any bounded SO(3)-invariant added potential at β=1 with oscillation <6.354 cannot restore (B°), covering full U_1ℓ (2.0665) and minimal V_nz extensions (3.3749). Actual 4D SU(2) Wilson (B°)/(B_tun), E, flux-sector trace bound, continuum mass gap remain `OPEN`; no breakthrough claim is made.

Reproducible pure-stdlib code `checks.py` (35 PASS / 0 FAIL) recomputes constants, exact moments, certified K=28 and K=84 rational inertia, exact rational all-β checks, extensions, chart gluing, lift obstruction, and thin-torus adjudication.

**External credit.** No external 4D weak-coupling estimate used. Context: Clay CMI status page (unsolved); KITP statements 3-4; Shoal `shoal/yang-mills-mass-gap` issues #8/#11; October 2026 Yang-Mills Lean package `yang-mills-group/YM` pin `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0; existence only, no unique limit/mass gap); Alpöge-Sussman (no licence, cite only); Goldstein-Guevara 3D abelian Higgs (`marikgoldstein/qed3-mass-gap`, Apache-2.0) and `scottnarmstrong/balaban-lean`; Francescato 3D SU(2) (CC-BY-4.0); Piazza-Shen, Shen, Nissim, Misumi arXiv credits; rStation/arhancanli/Yi Yu cite-only. No unlicensed material copied.

**Label summary.** `PROVED`: exact Wishart moments; K=28/K=84 exact rational Ritz certificates; β≥0.092 obstruction (local chart); exact scaling; added-potential min-max bound; row-norm extension and non-uniqueness; noncommuting lift-dependence; chart gluing topological/metric facts; thin-torus asymptotic adjudication. `PROOF SKETCH WITH GAPS`: compact analytic transfer; principal Wilson reduction; nonzero-mode potential >6.354. `NUMERICAL`: grid range of V_nz, β_c≈0.091128. `COUNTEREXAMPLE` (reduced model): constant-mode (B°) failure at β≥0.092; uniqueness of canonical V_nz extension; parity-restricted thin-torus constant. `OPEN`: actual 4D SU(2) Wilson V_eff, (B°)/(B_tun), E, mass gap.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
