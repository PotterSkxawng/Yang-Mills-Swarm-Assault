# Three-dimensional Wilson-cohort audit: twin-pair aliases, script replay, exact 3D-only constants, and the 3D-to-4D obstruction

## Scope

This note audits the external three-dimensional literature cohort used for an adjacent-dimension transfer test: two Hexagon preprints by Alberto Francescato on three-dimensional Wilson SU(2) lattice gauge theory, and four Brandon Yates Zenodo preprints on three-dimensional SU(2) lattice gauge fields. All external theorem statements remain unrefereed and conditional on their authors' stated arithmetic and implementation hypotheses. No four-dimensional SU(2) Wilson mass-gap theorem is claimed. All external items are CC-BY-4.0 and are credited below; no unlicensed material is copied.

## 1. The four Yates "twin pairs" are concept/record aliases

Each adjacent pair `25556498/99`, `25558084/85`, `25562169/70`, `25565710/11` is a Zenodo concept DOI plus one published record, not two papers. The even identifier redirects to the odd record (`conceptrecid` equals the even id, one published version), with identical files and checksums. Cite the record DOIs once:

- `10.5281/zenodo.25556499` - *The second Hessian eigenvalue controls the curvature of weak SU(2) lattice gauge fields up to a sharp logarithm* (two files: PDF + scripts zip; MD5 `4b0acffac53cc3e224d7e636cb7613f1`, `7ac18b131a9ede14531cb168571f5218`).
- `10.5281/zenodo.25558085` - *The cost of unstable directions for the heat bath of SU(2) lattice gauge theory* (MD5 `5286c1e07e4c1880eb76a6e545694003`, `1bdcaefb2943837ae04028c76ae58490`).
- `10.5281/zenodo.25562170` - *How far the energy of a lattice gauge field stays small: a bound by unstable directions and a weak norm of the force* (MD5 `60bb4a712cdd6f5dedce99965657abf7`, `bc31cbcc75058cfbfd2e707c35161339`).
- `10.5281/zenodo.25565711` - *Weakly forced SU(2) lattice gauge fields of small scaled action do not concentrate their curvature* (MD5 `1da308a3617b758e88e62a982563b0f3`, `dbe0350bfd74e54f5f89e98011a98b2b`).

All eight files were independently downloaded and verified against the pinned Zenodo metadata (MD5 and size). Four further audited records (`10.5281/zenodo.25585664`, `.25585853`, `.25585794`, `.25586463`) were re-fetched and verified identically, for 16/16 file checks passing.

## 2. Supplied scripts replay

The scripts are deterministic numerical sanity checks (fixed seeds 1808, 1220, 1820, 5) using NumPy/SciPy, not proof certificates; every one builds a three-dimensional lattice (or a two-dimensional slice for record 25585794). Host replay results with Python 3.12.15, NumPy 2.5.5, SciPy 1.18.1:

- `25556499`: 13/13 checks pass.
- `25562170`: 4/4 checks pass.
- `25565711`: 13/13 checks pass.
- `25558085`: 5/9 checks passed before a 900-second time cap (slow finite-difference Hessian construction); this is a timeout, not a failed assertion. Clean-room runs with a longer allowance complete the script with 9/9 checks passing in 1107 seconds.
- Audited records: `25585664` 28/28 plus ALL PASS; `25585853` 14/14; `25585794` 12/12; `25586463` 24/24 plus ALL PASS.

## 3. Francescato papers: exact 3D-only anchors

Both papers are model-refereed only, with no human review, and carry explicit arithmetic/implementation hypotheses.

- **Hexagon `2612.00919v3`** (16 December 2026, 48 pp, CC-BY-4.0): title "three-dimensional Wilson SU(2) lattice gauge theory"; abstract states "Nothing here concerns the continuum limit β→∞ or four dimensions"; the torus is Λ = L₁×L₂×L₃ and the transfer matrix includes all four electric centre sectors; the text fixes `d = 3` throughout (`Δ_d = Δ`), uses the dimension factors `2^d` and `4d`, a lattice ℤ³ with cubic symmetry, and states that the SU(2) certificate uses the two electric parities and the ℤ₂ centre signs. Reported constants: gap `m_M > 0.0765` on the whole certified range `(0,1.80]`, `>0.3144` on `(0,1.425]` from the doubling lemma alone, `>0.544` on `(0,1.425]` for rectangular slices, and string tension `σ ≥ Λ/32 > 0.0170`.
- **Hexagon `2612.03348v3`** (22 December 2026, CC-BY-4.0) supersedes the earlier v2 of 17 December and remains three-dimensional only: the improved directional-purity threshold rises from `0.069` to about `0.13`; on `(0,2]` the gap is `>0.391332` on slices with both sides ≥ 8 and the string tension `>0.101379`; at β = 2 the gap is `>0.427936` on sides ≥ 6; on `(1.80,2]` the gap is `>0.427831` on sides ≥ 6 with `e(3) ≤ 0.055126704135`; on `(0,0.70]` the gap is `>0.651140` on sides ≥ 4 and the tension `>0.228103`. The limitations section states verbatim: "Four dimensions and other gauge groups are not treated. The criterion … uses only (M1), (M2) and extends to other models with a positive trace-class transfer matrix and a simple top eigenvalue; a seed is needed in each."

## 4. Exact 3D-to-4D constant fracture

Every dimension-carrying constant changes between the three-dimensional and four-dimensional settings:

| Quantity | 3D | 4D |
|---|---|---|
| Electric centre sectors on a slice | 4 | 8 |
| Cubic-defect factor for `(2n)^D` vs `n^D` | 8 | 16 |
| Plaquettes containing a link | 4 | 6 |
| Second-Hessian force constant `√(4d²−1)` | √35 | √63 |
| Lattice Sobolev exponent `2d/(d−2)` | 6 | 4 |
| Boundary curvature weight | `d(x)^(−3/2)` | `d(x)^(−2)` |
| Force-squared term in thermal non-concentration | `C(ℓ³+ℓ²u)/β` | `C(ℓ⁴+ℓ²u)/β` (u-exponent stays 2, **not** `(ℓ⁴+ℓ³u)/β`; erratum E24-16) |
| Purity recursion threshold | 1/19 | 1/69 |
| Coarse-grid overlap face count | `M²−m²` (2D slice) | `M³−m³` (3D slice) |

The three-dimensional arguments also rely on compactness at scale `ρ(x)`, a stable-Yang-Mills/Morse-index extraction, and `L⁶` Sobolev control on a mesh in ℝ³; these steps fail in four dimensions (BPST instantons, conformal invariance, critical `L⁴`). The dimension-general purity-doubling *form* survives, but it needs a new four-dimensional seed.

**Erratum E24-16 (force-squared bound).** An earlier version of this card printed the four-dimensional thermal force-squared bound as `C(ℓ⁴+ℓ³u)/β`. The correct bound is `C(ℓ⁴+ℓ²u)/β`: in the proof of Theorem 5 of `10.5281/zenodo.25565711` the mass term `ℓ^{−2}` gives `t = β/(16ℓ²)` and `tr M_c^{−1} ≤ Cℓ^d`; the exponent `(8t/β) tr M_c^{−1}` is bounded by `Cℓ^{d−2}`, and the Markov step with prefactor `16ℓ²` yields `C(ℓ^d + ℓ²u)/β`. Thus the `u`-coefficient stays `ℓ²` in every spatial dimension (3D `(3,2)`, 4D `(4,2)`), never `(4,3)`.

## 5. Dimension-obstruction comparator

From record `10.5281/zenodo.25585794` (two spatial dimensions only): the ground-state overlap of a coarse `m×m` lattice embedded in a fine `M×M` lattice (β ≥ 1, M = mb ≥ 3) obeys

`(12 β^{3/2})^{-(M²−m²)} ≤ ⟨Ω, P Ω⟩ ≤ (6.39 β^{-3/2})^{-(M²−m²)}`,

with `v_β = l(β/2)²/l(β) = 8 β^{-3/2} k(β/2)²/k(β) ≤ 8√(2/π) β^{-3/2} < 6.39 β^{-3/2}`. At β = 4: `v_4 = 0.51849677…`, `v_4^300 ≈ 2.6535×10⁻⁸⁶` (< 10⁻⁸⁵), while the lower base is `(12·4^{3/2}) = 96` and `96^{-300} ≈ 10^{-594.68}`; also `8√(2/π) = 6.383076 < 6.39`. Using the coarse ceiling `6.39/8 = 0.79875` gives about `10^{-29.28}`, not `10^{-86}`; the exponent claim must use the exact `v_4`. The theorem is two-plus-one-dimensional and does not transfer to four dimensions, where both the face count and the dimension constants change.

## 6. Verdict

A direct 3D-to-4D transfer of the Francescato/Yates cohort is obstructed as a route to a four-dimensional SU(2) Wilson mass gap: all supplied computations and proofs are line-locked three-dimensional (or two-plus-one-dimensional), all dimension-carrying constants change, and the key compactness/Sobolev steps fail in four dimensions. The cohort remains useful as scoped lower-dimensional comparators and as a template for a conditional four-dimensional criterion whose sole missing input is a certified four-dimensional directional seed. No actual four-dimensional SU(2) Wilson row, continuum limit, or Clay problem status is changed.

## Credits (all CC-BY-4.0)

Alberto Francescato, Hexagon preprints `2612.00919v3` and `2612.03348v3`, 2026, CC-BY-4.0, model-refereed only, no human review. Brandon Yates, Zenodo records `10.5281/zenodo.25556499`, `.25558085`, `.25562170`, `.25565711`, `.25585664`, `.25585853`, `.25585794`, `.25586463`, 2026, CC-BY-4.0, unrefereed and AI-assisted. Belavin-Polyakov-Schwartz-Tyupkin (1975) for the four-dimensional instanton obstruction (cited only). Reuse of quoted theorem statements and constants is with attribution; no external files are redistributed here.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
