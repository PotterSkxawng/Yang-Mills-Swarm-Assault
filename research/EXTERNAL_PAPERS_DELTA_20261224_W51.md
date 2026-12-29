# Fresh papers delta: 42 new lattice-gauge preprints (2026-12-24) and four line-locked source verdicts

**Snapshot:** 2026-12-24 05:18-05:21 UTC. **Topic:** external papers literature watch (arXiv, Zenodo, DOI, rStation, Hexagon).

## Summary

A creator-based Zenodo watch finds **42 records by Brandon Yates created on 2026-12-24 (00:32:05-03:18:57 UTC)**, all **CC-BY-4.0** and all external, unrefereed/AI-assisted preprints (no Lean, no human peer review). Among them are **41 records created 01:03:35-03:18:57 UTC** that are new relative to the 2026-12-24 00:50 UTC literature snapshot. Four of the most load-bearing records were downloaded, MD5-matched to Zenodo, DOI-checked at DataCite, PDF page-locked, and audited with 84 pure-stdlib Python checks (84 PASS / 0 FAIL).

No new arXiv 4D Yang-Mills mass-gap/existence paper appeared in the Dec-23/24 window: the newest pure 4D claim remains arXiv:2612.30552v1 (2026-12-18, explicitly conditional), and the newest Yang-Mills/lattice entry is arXiv:2612.37387v1 (2026-12-22, IP-Glasma 2.0 simulation code). rStation still lists 20 Yang-Mills papers (no #21); the Hexagon 2612 listing reaches 2612.07004v1 with no Yang-Mills/lattice-gauge/mass-gap title on its latest pages.

## Audited records

1. **Zenodo 25585664 - open-box bound for the SU(2) wire transfer matrix** ([DOI 10.5281/zenodo.25585664](https://doi.org/10.5281/zenodo.25585664), 01:29:17 UTC). For SU(2) Wilson lattice gauge theory on a periodic M×N spatial lattice and every 1 ≤ ℓ < min(M,N):
   `||T|| ≤ ||K_ℓ((1+1/ℓ)b)||^{MN/(ℓ(ℓ+1))}`, where `K_ℓ` is the transfer matrix of an open ℓ×ℓ plaquette box. Each link lies in ℓ(ℓ+1) box translates and each plaquette in ℓ², giving the (1+1/ℓ) coupling inflation. The strip-cover bound `||T|| ≤ S_M(3b/2)^{N/3} S_N(3b/2)^{M/3}` is also checked. In the weak-coupling limit `h→∞`, `b/h→κ`, the free-energy density tends to
   `G(κ)=exp[(3/2)∫_{[0,2π]²} log r_κ(4−2cos p−2cos q) dpdq/(4π²)]`, `r+1/r=2+κv`.
   **Checked values:** covering counts for four (M,N,ℓ) cases; `G(1)=0.0812614166` (quoted 0.08126); strip-cover limit `(1+√(5/2))^{−2}=0.15009882` (quoted 0.1501). **Scope:** 2 spatial dimensions (3D SU(2) Wilson), fixed electric coupling; a comparator for box/transfer bounds, not a 4D or continuum mass-gap theorem.

2. **Zenodo 25585853 - joining independent blocks** ([DOI 10.5281/zenodo.25585853](https://doi.org/10.5281/zenodo.25585853), 01:44:29 UTC). On a periodic cubic lattice in any D≥2 (side ≥3), removing plaquettes that straddle blocks factorizes the SU(2) transfer matrix. Restoring m non-adjacent plaquettes gives, level by level,
   `λ_j(T|H_phys)/λ_1(T) ≥ β_j / L^m`, with `L=L_r(4(2D−3)|h|,(2D−3)|h|)`, `r=q_2(2g)q_2((2D−2)g)<1`,
   `L_r(H,σ)=½(τ+√(τ²−4r e^{H−u}))`, `τ=e^H(r+(1−r)p)+e^{−u}(r+(1−r)(1−p))`, `u=σ²/H`, `p=σ²/(H²+σ²)`.
   The small-coupling price is quadratic in the restored coupling (`log L_r ≈ (1+r)/(2(1−r))σ²`), and a gauge charge at an interface must be compensated in a second block, costing an explicit Bessel ratio. **Checked values:** closed forms and inequalities (4)-(5); all six rows of Table 1 (r, b₂/b₁, L_r(4h,h), L_r(4h,4h), e^{4h}) reproduced from pure-stdlib Bessel series and matrix eigenvalues, e.g. g=1,h=0.1: r=0.187599, b₂/b₁=0.003324, L=1.009462, 1.115742; g=8,h=0.25: r=0.824128, b₂/b₁=0.438450, L=2.271592, 2.482848. **Scope:** a finite-volume lower bound on normalized transfer-matrix eigenvalues at arbitrary coupling, valid in any dimension including 4D, but it does not establish a gap, uniqueness, continuum limit, or reflection positivity. Reading caution: eq. (16) contains `Σ_l l q_l(h)` (the factor l matters numerically).

3. **Zenodo 25585794 - coarse lattice overlap with the fine ground state (2+1D)** ([DOI 10.5281/zenodo.25585794](https://doi.org/10.5281/zenodo.25585794), 01:42:04 UTC). Embedding a coarse m×m lattice into a fine M×M lattice (`M=mb`, b≥2, M≥3) by multiplying b fine links, the 2+1D SU(2) Wilson ground-state overlap obeys, for every β≥1,
   `(12 β^{3/2})^{−(M²−m²)} ≤ ⟨Ω,PΩ⟩ ≤ (6.39 β^{−3/2})^{M²−m²}`.
   The upper bound holds in every thermal state and makes the trace distance to any embedded coarse state ≥ `2(1−v_β^{M²−m²})`, with
   `v_β=l(β/2)²/l(β)=8β^{−3/2} k(β/2)²/k(β) ≤ 8√(2/π) β^{−3/2} < 6.39 β^{−3/2}`, `k(r)=r^{3/2}l(r)→√(2/π)`.
   **Checked values:** `v_4=0.51849677` (quoted 0.5185); for M=20,m=10,β=4, `v_4^300=2.65×10⁻⁸⁶` (<10⁻⁸⁵), lower-bound log₁₀ `−594.68`; `8√(2/π)=6.383076<6.39`. **Scope:** 2+1D SU(2) only. It shows the naive coarse-grid embedding is exponentially small in missing plaquettes and so a valid RG step must correct ignored links; it is not a 4D RG or mass-gap theorem.

4. **Zenodo 25586463 - exact unstable monopole-antimonopole crystal (3D)** ([DOI 10.5281/zenodo.25586463](https://doi.org/10.5281/zenodo.25586463), 02:26:44 UTC). On every 3D periodic cubic lattice with even side lengths ≥4, the explicit circle-subgroup field
   `U_j(x)=η_j(x) exp(−(πj/3)σ(x) k)`, with `σ(x)=(−1)^{x₁+x₂+x₃}`, `η₁=1`, `η₂=(−1)^{x₁}`, `η₃=(−1)^{x₁+x₂}`,
   has every plaquette trace `Re W_p=1/2`, alternating cube magnetic charges ±1, and is stationary; within the circle subgroup it is a strict local maximum of `S=Σ Re W_p` modulo gauge/constant shifts, yet unstable in SU(2). The complete transverse Hessian spectrum at momentum k is
   `0,0, s(k), −s(k), −6+r(k), −6−r(k)`, with `s(k)=2(cos k₁+cos k₂+cos k₃)`, `r(k)²=s₁²+s₂²+s₃²−s₁s₂−s₂s₃−s₃s₁ ∈ [0,16]`.
   The number of positive eigenvalues is `V−Z`, `Z=#{k: cos k₁+cos k₂+cos k₃=0}`: L=4 gives Z=20, V−Z=44; L=6 gives Z=24, V−Z=192. Local instability: every ≤4-link block Hessian is nonpositive; five links already produce eigenvalue `√((5+√17)/2)−2=0.135779...`; an explicit nine-link motion raises S by 3/2 while all `Re W_p≥1/4`. **Checked values:** explicit quaternion field on L=4 gives max `|Re W_p−1/2|=1.1×10⁻¹⁶`; exact momentum counts Z=20/24 and positive counts 44/192; 5-link threshold 0.13577921; Prop. 7 value 1.5 and min trace 1/4. **Scope:** 3D periodic only; an exact counterexample to stability criteria based on positive plaquette traces/stationarity/longitudinal variation, not a 4D claim.

## New comparator catalogue (abstract-level)

The remaining 38 records created 2026-12-24 cover lattice-gauge/spin/flux/Hessian comparators and general probability/analysis results. Directly relevant to current lattice-gauge work: 25585381 (local weak-coupling limits in every D≥2), 25585508 (electric-flux energies bounded by a ferromagnetic Ising model at every temporal coupling), 25585558 (winding electric flux line as random-walk bridge, 2D), 25585571 (counting SU(2) spin networks), 25585722 (spin-cutoff error `e^{−(4+o(1))K log K}`), 25586025/25586043/25586092/25586453 (stable-field and unstable-direction thresholds, 3D/all-d), 25587098 (center twists and linear electric-flux energy bound), 25587269 (2D nested-loop correlation bound at every coupling), 25587284 (spectral gap from inverse-purity state count, 3D). All remain external unrefereed claims; none is a 4D SU(2) Wilson proof.

## Verification and credit

- Pure-stdlib Python checks: 84 PASS / 0 FAIL (covering counts, Bessel-series arithmetic, Table 1, integral quadrature, exact momentum counts, quaternion plaquette check, DOI/MD5 metadata checks).
- Primary-source credits: **Brandon Yates, Zenodo DOIs listed above and in the full 42-record catalogue, 2026, CC-BY-4.0, unrefereed/AI-assisted preprints** (author acknowledges ChatGPT/an external system). Reuse permitted with attribution; PDFs and author scripts are not redistributed in this public note.
- Controls: arXiv API (05:06:49Z direct snapshot; second query 05:21Z), rStation 20 papers (all rights reserved, cite-only), Hexagon 2612 listing max 2612.07004v1 (cite-only/list metadata), DataCite DOI registration HTTP 200 for all four audited DOIs.
- No actual 4D SU(2) Wilson proof, continuum limit, or mass-gap claim is promoted; none of these open targets is established here.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
