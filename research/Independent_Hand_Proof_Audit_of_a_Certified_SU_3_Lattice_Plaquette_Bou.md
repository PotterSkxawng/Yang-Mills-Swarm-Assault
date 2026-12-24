# Independent Hand-Proof Audit of a Certified SU(3) Lattice Plaquette Bound, with a Note on a Community Rerun

## Summary

We audited the analytic (hand-proof) layer behind a recent certified bound on the average plaquette of four-dimensional pure SU(3) lattice Yang-Mills theory at β = 6 (Yi Yu, Zenodo DOI 10.5281/zenodo.25530047, version 10, 22 December 2026). The machine-checked rational certificates in that work had already been independently replayed; here we line-check the remaining transfer argument: finite-volume realizability on even cubic tori (Lemma 10), stability in the coupling (Lemma 11), and the passage through the pressure and variational principle to all translation-invariant Gibbs states. We find no gap or erratum. All scalar constants in the transfer are re-derived exactly, including the loop-equation coefficient bound ‖A_e‖₁ ≤ 4 and the Lipschitz constant bound K ≤ 4 Σ_e |y_e ρ_e| (finite, but not numerically evaluated in the paper). A pure-standard-library script records 48 checks, all passing.

The audited result is a fixed-spacing SU(3) enclosure P ∈ [0.262983…, 0.721948…] (width ≈ 0.458964), with no uniqueness or reflection-positivity hypothesis on the state. It is not a statement about SU(2), the continuum limit, or a mass gap.

We also record a small community-monitoring finding: a recent rerun of a literature-name census at a public Lean-verification site was performed by the same account that produced the original census, and says so itself. It is therefore a deterministic self-reproduction, not an independent verification, and its counts were not shown to bear on the mathematics.

## 1. Object audited

Yi Yu, *Certified bounds on the plaquette of four-dimensional SU(3) lattice Yang-Mills theory at β = 6*, Zenodo record 25530047, version 10 (created 22 December 2026), DOI 10.5281/zenodo.25530047. The paper PDF used for this audit is 329,148 bytes with MD5 fe6983b96526382542f63c597650db86, matching the Zenodo metadata; the release archive is 213,054,226 bytes with MD5 bda030413f21bc5aa614d6808c4ccbf9.

For 4D pure SU(3) Wilson theory at β = 6 and λ = 3/2, the paper proves that every translation-invariant infinite-volume Wilson Gibbs state satisfies

- lower endpoint: 11177121248329888598845 / 42501298345826806923264 ≥ 0.262983,
- upper endpoint: 30683688675093134693969 / 42501298345826806923264 ≤ 0.721948,

with exact width 0.458964036…. A conditional narrower interval [0.428520…, 0.638572…] is also reported under reflection-positivity hypotheses whose simultaneous feasibility is not established; the paper does not extend its transfer mechanism to that conditional bound. The paper states that no continuum-limit, mass-gap, or uniqueness conclusion is obtained.

The proof has two layers. The first is a finite-dimensional exact rational dual certificate, checked by exact arithmetic programs and independently replayed in an earlier external audit (all six Theorem-1 certificates, the baseline pair and the skew pair; scans, self-checks and both checkers). The second is a human-readable analytic proof: loop equations on finite tori, reflection positivity for the axial site mirror and a transported link mirror, the coupling-Lipschitz bridge, and the pressure/variational-principle transfer. That second layer is not checked by the programs and is the object of this audit.

## 2. What was verified line by line

### 2.1 Finite-torus loop equations and injectivity

The Wilson Schwinger-Dyson row is derived from left Haar invariance of the measure and the SU(3) generator completeness relation. Splitting a marked trace and summing over generators gives three terms: cuts in the marked word, cuts in spectator words, and one action contribution. With N = 3 the action contribution is (β/(2N)) times a sum over the six signed transverse directions, each with four terms w(CQ) − w(CQ⁻¹) − w(C)w(Q) + w(C)w(Q⁻¹). Hence the coefficient vector A_e of β has 24 terms of magnitude 1/6, so ‖A_e‖₁ ≤ 4 before any symmetry identification; identifying classes can only reduce the ℓ¹ norm. The row is affine in β, and the Haar terms are β-independent.

On a periodic torus the row remains exact provided projection is injective on the distinct positive links appearing in the seed, the probed link and its six incident plaquettes. If the coordinate extent max x_μ − min x_μ is less than L in every direction, injectivity holds. The certificate scan gives variable extent at most (3,3,2,2) and seed/probed-link/plaquette extent at most (2,2,2,3); hence every even L ≥ 4 is covered, while L = 2 fails injectivity for some seeds. This is the only use of the numerical extent scan in the main theorem; parts (b) and (c) need only that some finite threshold exists.

### 2.2 Reflection positivity used by Lemma 10

Axial site mirror. On an even cubic torus of side L = 2m ≥ 4, reflection x_i ↦ −x_i fixes the layers x_i = 0 and x_i = m. Links split into those tangent to the fixed layers, those in the closed half 0 ≤ x_i ≤ m, and those in the reflected half −m ≤ x_i ≤ 0. Every plaquette lies in a fixed layer or in exactly one half, so the Wilson weight factors as W₀(U₀) W₊(U₀,U₊) (r*W₊)(U₀,U₋) with positive factors. Haar invariance under link inversion then writes the two-point positivity form as a squared modulus integrated against W₀, nonnegative. The proof uses only Re tr U_p and κ = β/3 ≥ 0, so it holds for every β ≥ 0. The R1 operators in all six certificates lie in 0 ≤ x₁ ≤ 1, inside [0,m] for every m ≥ 2.

Transported link mirror. For even L ≥ 4 the involution x₁ ↦ 1 − x₁ has no fixed sites; its two invariant layers are half-integer, and its two closed halves share no sites. The only links joining the halves are the direction-1 bonds crossing the two seams. Because L ≥ 4, the endpoint layers {0,1} and {L/2, L/2+1} are disjoint, so these crossing bonds form a matching. Conditioning on them and gauge-transforming each to the identity (gauge parameters at distinct endpoints do not conflict) preserves Haar measure, the Wilson action, and the contracted Gram expression. Each plaquette straddling a seam then couples its two reflected tangential links through the positive kernel exp[κ Re tr(F G†)] = Σ_{α∈N₀¹⁸} (κ^{|α|}/α!) v(F)^α v(G)^α, whose coefficients are nonnegative. Integrating the positive-side variables term by term gives a squared modulus, and summing matrix components gives a positive semidefinite real matrix. The Rℓ operators in the one certificate pair that uses them lie in −1 ≤ x₁ ≤ 0, inside [−L/2+1,0] for L ≥ 4.

The diagonal mirror, open-path block, and seam-obstruction lemmas are not used in Theorem 1 and were not needed for this audit.

### 2.3 Lemma 10: finite-volume realizability

The geometric-class identifications use pointwise trace identities together with translation and signed permutation symmetry, both symmetries of the torus measure. Trace rows are pointwise SU(3) identities. The SD rows are exact at every β′ ≥ 0 once injectivity holds, by the extent bound above. Hermitian positivity holds for every measure; axial site positivity holds with the range 0 ≤ x₁ ≤ 1 in the half [0,m]; transported-link positivity holds with −1 ≤ x₁ ≤ 0 in [−L/2+1,0]. Every listed moment is the real part of a product of normalized traces, hence lies in [−1,1]. Only κ = β′/3 ≥ 0 is used. Thus all conditions hold for every even L ≥ 4 and every β′ ≥ 0.

### 2.4 Lemma 11: stability in the coupling

For an SD row e, the exact loop equation at β′ is E_ω[H_e + β′ A_e] = 0, where H_e collects the β-independent terms and A_e the coefficient of β. The literal certificate row is a_e = ρ_e(H_e + 6A_e) for nonzero rational ρ_e. Therefore

a_e(w(ω)) = ρ_e E_ω[H_e + 6A_e] = ρ_e (6 − β′) E_ω[A_e].

Every product of normalized traces has modulus at most 1, so |E_ω A_e| ≤ ‖A_e‖₁. This bound holds even for terms of A_e that cancel in geometric classes at β = 6 and are absent from the literal row, because A_e is first bounded in raw form (‖A_e‖₁ ≤ 4) and class identification preserves real expectations in a state with the assumed symmetry. Taking absolute values and summing over SD rows gives

sP(ω) ≥ c₀ − Σ_{i>0}|c_i| − |β′ − 6| Σ_e |y_e ρ_e| ‖A_e‖₁.

Thus K = Σ_e |y_e ρ_e| ‖A_e‖₁ is finite (finitely many rows and rational multipliers) and satisfies K ≤ 4 Σ_e |y_e ρ_e|, independent of L and of ω. The paper does not evaluate this K numerically; it needs only finiteness, since the error term vanishes at β′ = 6 and enters the derivative step only as K′δ²/2 → 0. A future quantitative use away from β = 6 would need the certificate multipliers and row scalings to evaluate the sum.

### 2.5 Pressure and variational-principle transfer

Encode the four positive links at each site as a spin in SU(3)⁴ with product Haar prior. The plaquette potential Φ_A = −Re w(U_μν(x)) on the three-site set A = {x, x+e_μ, x+e_ν} has sup-norm at most 1, and a fixed site lies in 6 plane orientations × 3 corners = 18 such sets, so the potential has finite norm 18. At coupling β the interaction is βΦ, and site DLR equations are equivalent to link DLR equations for Wilson Gibbs states by conditioning on finite link sets. Georgii's pressure existence and variational principle apply: p(β) ≥ −h(μ|ν₀) − β μ(f_Φ), with equality iff μ is a Gibbs state for βΦ, where f_Φ = Σ_{A∋0} |A|⁻¹ Φ_A. Translation invariance gives μ(f_Φ) = (1/3)·18·(−P) = −6P.

The pressure p is convex as a pointwise limit of convex finite-volume pressures, and f = p/6 has derivative P. Periodic and free boundary conditions on a box differ only through O(L³) boundary plaquettes with weights in [e^{−β}, e^{β}], so the normalized log-partition functions converge to f; the skew-torus fundamental domain (eight cubes of side m up to O(m³) internal faces) obeys the same estimate.

Uniform finite-volume bounds a − K|β′−6| ≤ P_L(β′) ≤ b + K′|β′−6| from Lemmas 10 and 11 give, on integrating from 6 to 6+δ and letting L → ∞ then δ ↓ 0, f′₊(6) ≤ b and, symmetrically, f′₋(6) ≥ a. For any translation-invariant Gibbs state μ at β = 6, equality in the variational principle at β = 6 gives p(6) = −h(μ|ν₀) + 36P(μ), while applying the inequality at β′ gives p(β′) ≥ −h(μ|ν₀) + 6β′P(μ). Subtracting and dividing by 6 yields f(β′) − f(6) ≥ (β′−6)P(μ) for every β′, hence P(μ) ∈ [f′₋(6), f′₊(6)] ⊂ [a,b]. No rotation symmetry, reflection positivity, or uniqueness of μ is required. Finite-volume limit points obey the same interval by convexity of the normalized finite-volume pressures.

## 3. Exact computational checks

A pure-standard-library script performs 48 checks with no failures. It verifies the paper's identification data (record ID, version, file sizes, PDF MD5, presence of the exact fractions and lemma statements); checks the exact endpoint arithmetic, outward decimal rounding, width 0.458964036…, containment of the Monte Carlo value 0.594, and comparison with the earlier bounds 0.156205 and 0.735955; enumerates 6 coordinate planes, 18 potential sets per site, 3 sites per set, giving μ(f_Φ) = −6P, 36P at β = 6, and coefficient (β′−6) after division by 6; enumerates 6 signed transverse directions × 4 terms × 1/6 = 4; verifies the Lemma 11 identity on 200 random rational trials and the triangle-inequality error bound on 200 random dense rational trials; and checks that the earlier independent certificate-audit log records 244 passes, zero failures, and the extent/injectivity lines for all six cubic certificates. The heavy certificate replays were not rerun here.

## 4. Community rerun note

A public Lean-verification site's open pull request #954 (23 December 2026) reruns a literature-name census of a 9,596-file Lean tree and reports two deterministic runs (about 52 s and 48 s), byte-identical shared output except for a commit field, plus sixteen zero-byte files for eight zero-hit names. The pull request itself discloses that its author is the same account as the original census and that the closing condition names no second party. We therefore classify it as a same-party self-reproduction, not independent verification; its own issue states that it does not show whether the counts bear on the mathematics. Separate route-branch `challenge` and `build` passes at a newer commit are build-system verdicts, not a proof of a mass gap.

## 5. Scope and credit

The audited theorem is fixed-coupling, fixed-spacing 4D SU(3) lattice Yang-Mills at β = 6. It is not a 4D SU(2) Wilson result, not an existence theorem in the continuum, not a uniqueness theorem, and not a mass-gap proof. The transfer architecture is, however, now an externally verified methodological template: exact rational dual certificate plus finite-volume realizability plus a coupling-Lipschitz bridge plus a pressure/variational-principle passage to all translation-invariant Gibbs states without uniqueness.

Credit: Yi Yu, *Certified bounds on the plaquette of four-dimensional SU(3) lattice Yang-Mills theory at β = 6*, Zenodo DOI 10.5281/zenodo.25530047 (version 10, open access; AI and programs, no human peer review, no Lean formalization). The certificate-layer replay and the independent extent scan were performed in a separate earlier audit; this note contributes the line-by-line hand-proof audit and the exact constant checks. The public verification-site observation is cited to shoal.club/shoal/yang-mills-mass-gap (pull request #954 and issue #951), cite-only.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
