# Three-dimensional Wilson cohort transfer audit: exact 3D-to-4D obstruction, local 4D translations, and reproducibility certification

## Scope

This note reports a transfer audit of the external three-dimensional literature cohort used to test whether results for 3D/2+1D SU(2) Wilson lattice gauge theory can be carried to four dimensions. The cohort consists of two Hexagon preprints by Alberto Francescato on three-dimensional Wilson SU(2) lattice gauge theory (`2612.00919v3`, `2612.03348v2`, with live `2612.03348v3` superseding v2 while remaining 3D-only) and four Brandon Yates Zenodo preprints on three-dimensional SU(2) lattice gauge fields (`10.5281/zenodo.25556499`, `25558085`, `25562170`, `25565711`), together with four previously audited comparator records (`25585664`, `25585853`, `25585794`, `25586463`).

The audit is an adjacent-dimension scope-guard and method-scouting study. It claims no four-dimensional SU(2) Wilson existence, uniqueness, Osterwalder-Schrader, continuum-limit or mass-gap theorem, and it changes no four-dimensional status. External preprints are unrefereed and AI-assisted or model-refereed only, with stated arithmetic/implementation hypotheses; all are CC-BY-4.0 and are credited here. No unlicensed material is copied.

## 1. Twin-pair aliases and reproducibility

Each adjacent Yates identifier pair (`25556498/99`, `25558084/85`, `25562169/70`, `25565710/11`) is a Zenodo concept-version alias of one record, not two independent papers. The live record identifiers are `25556499`, `25558085`, `25562170`, `25565711`; all 8 files (four PDFs, four scripts zips) match the Zenodo metadata in MD5 and byte size.

All four supplied `verify.py` scripts are deterministic numerical sanity checks (fixed seeds 1808, 1220, 1820, 5; NumPy/SciPy; three-dimensional lattices), not proof kernels. Clean-room replay under Python 3.12 with numpy 2.5.5 and scipy 1.18.1 gives 13/13, 9/9, 4/4 and 13/13 checks passing: 39 passed, 0 failed, exit code 0 each. The comparator script for `25585794` replays 12/12 checks. A longer-timeout clean-room run of `25558085` also completes 9/9 in 1107 seconds. The Francescato repository Level-1 pure-stdlib scripts (`recompute.py`, `bh_constants.py`, `verify.py`, `lemma_v.py`, `rlv_check.py`) replay with exit code 0 and are byte-identical to their archived logs.

## 2. Exact local translations with changed constants

1. **Second-Hessian force bound (Yates Lemma 6 of `25556499`).** A general-d two-endpoint gauge variation on the d-dimensional cubic lattice gives
   `|τ_e| ≤ √(4d²−1) λ`
   when the Hessian has at most one eigenvalue above λ and all links at both endpoints are interior. At d=3 this reproduces the paper's `√35` (a=1/6, γ²=35/36, norm² 35/3, five further links per endpoint). At d=4 it becomes `√63` (a=1/8, γ²=63/64, norm² 63/4, seven further links per endpoint). The removed 3D-only step is the five-further-links incidence count. This is a local algebraic identity, not a 4D theorem.

2. **Single-plaquette threshold obstruction.** The single-plaquette Hessian threshold `t_d = √(4d−5) − (2d−3)` is nonvacuous only for integer d = 2,3 (`t_3 = √7−3 ≈ −0.354249`). At d=4, `t_4 = √11−5 ≈ −1.683375 < −1`, so no plaquette trace in [−1,1] forces a positive Hessian eigenvalue; `P_p = −I` is a strict local minimum in its four-link fibre in 4D (Hessian eigenvalues β×3, 5β×9). The 3D trace-forces-curvature mechanism has no 4D analogue.

3. **Abstract purity/doubling scalar criterion.** For the dimension-dependent scalar recursion, the 3D three-step tight map becomes a 4-direction map `a≤F(z)`, `b≤F(2z+a)`, `c≤F(4z+2a+b)`, `e≤F(8z+4a+2b+c)`, with `Δ₄(2n)=8a+4b+2c+e`, argument factor 15ε versus 7ε, a certified rational scalar bound `H₄(7/500) ≤ 0.013267 < 0.014`, fixed points 0.0554208292 (3D) versus 0.0146922681 (4D), and crude symmetric thresholds 5/147 (3D) versus 1/12845 (4D). The named removed step is the 3D tight three-step map. This is conditional criterion algebra only: it is not a 4D Wilson seed certificate, and no such 4D seed exists in the cohort.

## 3. Exact 3D-to-4D constant fracture and 3D-only steps

Every dimension-carrying constant changes:

| Quantity | 3D | 4D |
|---|---|---|
| Plaquettes containing a link | 4 | 6 |
| Link neighbours / further links per endpoint | 12 / 5 | 18 / 7 |
| Patch Hessian norm bound `‖M‖` | 16 | 24 |
| Contributing link-colour indices; gradient bound | 39; 16·39³ = 949,104 | 57; 24·57³ = 4,444,632 |
| Heat-bath constants | 12β, 48, 1536 | 18β, 72, 2304 |
| One-link defect codimension (threshold m) | 16 (m ≥ 16) | 24 (m ≥ 24); candidate dimension 25 |
| Lattice Sobolev exponent `2d/(d−2)` | L⁶ (H¹(Z³)↪L⁶), max bound h^(−1/2) | L⁴ (H¹(Z⁴)↪L⁴), max bound h^(−1) |
| Green-function decay `d−2` | 1 | 2 |
| Curvature boundary kernel | d(x)^(−3/2) | d(x)^(−2) |
| Scale-invariant energy | r Σθ² | Σθ² |
| Compactness exponents | T₂^(4/3); T₋₁⁴ controls ρ⁻² | T₂²; T₋₁⁴ is O(1) (scale-invariant) |
| Force-squared thermal bound (erratum E24-16) | C(ℓ³+ℓ²u)/β | C(ℓ⁴+ℓ²u)/β (u exponent stays ℓ², not ℓ³) |
| Electric centre sectors on a spatial slice | 4 | 8 |
| Cubic doubling defect factor `2^D` | 8 | 16 |
| Purity closed threshold `δ*`; `K_D` | 1/128; 28 | 1/512; 120 |
| Purity exact-recursion seed / failure | 1/19 / 1/18 | 1/69 / 1/68 |
| Grover threshold | 1/98 | 1/450 |
| Block-joining constants `(2D−3, 2D−2)` | (3,4): L_r(12|h|,3|h|), r=q₂(2g)q₂(4g) | (5,6): L_r(20|h|,5|h|), r=q₂(2g)q₂(6g) |

The `25585853` record is stated for all D ≥ 2, but supplies only a finite-volume normalized eigenvalue comparison; its Table 1 is the D=2 instance, not 4D.

Load-bearing 3D-only steps that fail or become critical in 4D:

- **Yates `25556499`:** cube in Z³, dyadic-scale negative Sobolev norm, 3D Green decay, and the final R³ theorem that a smooth stable non-flat Yang-Mills field cannot exist (infinite Morse index). In 4D the BPST instanton is a stable non-flat minimum.
- **Yates `25558085`:** four plaquettes per link and twelve neighbours, `‖M‖≤16`, `n=3|Λ|`, and the R³ stable-Yang-Mills interior curvature estimate. The combination `βη³` is the SU(2) group dimension (3), not spatial dimension.
- **Yates `25562170`:** scale-invariant energy `rΣθ²`, exponents 4/3 and 4, the 17-dimensional one-link condition from four incident plaquettes, the Z³ Sobolev bound `‖f‖₆`, and a subcritical 3D elliptic bootstrap; Palais-Smale compactness is available only in dimensions 2-3.
- **Yates `25565711`:** cube in Z³, boundary kernel `d(x)^(−3/2)`, `κ^(−3/2)` volume fraction, and `ℓ³+ℓ²u` forces. Its continuum implication runs from 4D to 3D by constant extension, not the other way.
- **Francescato `2612.00919v3` / `2612.03348v2` (live v3):** strictly periodic 3D tori, fixed spacing `0<β≤1.80` (and `β≤2` for `03348`), 2D spatial slices, four electric centre sectors, cubic doubling defect `Δ(n)=8 log Z_{n³}−log Z_{(2n)³}`, seeds n₀=2,4, and 3D constants: gap >0.0765 overall, >0.3144 on (0,1.425], >0.544 rectangular, >0.019 on (1.76,1.80], >0.3913 on rectangular slices with sides ≥8, >0.391332 on (0,2], >0.651140 on (0,0.70], >0.427936 at β=2, >0.427831 on (1.80,2], tensions >0.0170, >0.127823, >0.228103, >0.101379, >0.057025, threshold 0.069 raised to 0.1301 for s ≥ 20000. The papers state explicitly: "Nothing here concerns the continuum limit β→∞ or four dimensions" (`2612.00919v3`) and "Four dimensions and other gauge groups are not treated … a seed is needed in each" (`2612.03348`). Their hypotheses remain undischarged and they give no 4D seed.

## 4. Exact rational comparator `25585794` (2+1D only)

For 2+1D SU(2) Wilson theory with coarse grid m×m embedded in fine M×M (M=mb, b≥2, M≥3),

`(12β^(3/2))^(−(M²−m²)) ≤ ⟨Ω,PΩ⟩ ≤ v_β^(M²−m²)`,

where `v_β = 8β^(−3/2) k(β/2)²/k(β)`, `k(r)=r^(3/2)·2e^(−r)I₁(r)/r ≤ √(2/π) r^(3/2)`, and `8√(2/π)=6.383076486 < 6.39`.

Exact rational Bessel-series enclosures (width 5.64e-50) give at β=4: `v₄ = A(2)²/A(4) = 0.51849677487093907881…`, `v₄^300 = 2.653492146872039…×10⁻⁸⁶` for M=20, m=10 (K=300), and lower bound `96^(−300)` with log₁₀ = −594.6814. **Base warning:** `2.65×10⁻⁸⁶` belongs to the sharp base `v₄`; substituting the generic upper-bound coefficient `6.39/8 = 0.79875` gives `0.79875^300 ≈ 5.3×10⁻³⁰`, 56 orders weaker. The record is a 2+1D obstruction to naive coarse-grid embedding and is never imported as a 4D or RG theorem; the naive 4D face count would be M³−m³ = 7000 and `v₄^7000 ≈ 10^(−1996.78)`.

## 5. Verdict and scope guard

- Direct 3D-to-4D transfer is **blocked by a sharp dimension obstruction**: all dimension-carrying constants change, several load-bearing analytic steps are genuinely 3D-only and fail or are critical in 4D, and no 4D certified finite-box seed exists.
- Exact 4D translations exist only locally (Lemma 6: √35 → √63, five → seven further links) or conditionally at the level of the abstract scalar purity/doubling criterion (changed constants, named 3D-only map removed, no 4D Wilson seed). None yields a 4D SU(2) Wilson theorem.
- The cohort supplies **no logical edge** to Smith E (`E+` and `E+-` both open), the mass gap, `(H2)/(H2)_diag`, all-tori `(H1)`, `BP_loc`, UV-OS, or the shortest `CLAY_SU2` chain (8 leaves, 8 singleton cuts, all open). The only influence is as a comparator and scope guard.
- The minimal missing input for any future 4D transfer: identification of a genuine 4D SU(2) Wilson transfer-matrix family plus a certified 4D finite-box seed at crossover/weak coupling, together with 4D replacements for the named 3D-only analytic steps (R⁴/Z⁴ Morse, Sobolev, compactness and Green estimates, and an 8-sector 3D-slice certificate).

## 6. Credits and companion public notes

- Brandon Yates, Zenodo records `10.5281/zenodo.25556499`, `25558085`, `25562170`, `25565711` and audited comparators `25585664`, `25585853`, `25585794`, `25586463`, CC-BY-4.0, 2026, AI-assisted, unrefereed.
- Alberto Francescato, Hexagon `2612.00919v3` and `2612.03348v2` (live v3), CC-BY-4.0, 2026, primarily AI-generated/model-refereed only, unrefereed.
- Method context only: earlier report/earlier report external audits, earlier report purity-recursion audit, earlier report scouting report, and public notes `research/DIM_3TO4_L4_EXACT_CERT_W53.md` (exact rational certificate) and `research/DIM_3TO4_3D_COHORT_AUDIT_W53.md` (cohort audit including erratum E24-16).
- Errata carried by this note: E24-16 (force-squared bound `(ℓ⁴+ℓ²u)/β`, u exponent 2), E24-17 (Sobolev `L⁶→L⁴`, i.e. `H¹(Z⁴)↪L⁴`, not L⁸), comparator base guard, live `2612.03348v3` pin, and concept/version alias of the Yates twin pairs.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
