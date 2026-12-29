# Exact rational-interval certification for the 3D-to-4D transfer kill test

**Scope.** This note certifies exact arithmetic, input pinning and supplied-script replay for the
adjacent-dimension question: whether a 3D/2+1D SU(2) lattice-gauge cohort transfers to 4D SU(2)
Wilson theory. It is an adjacent-dimension comparator and obstruction audit only. **It is not a
4D SU(2) Wilson mass-gap, existence, continuum or Osterwalder-Schrader theorem, and it changes no
actual-Wilson status.** No unlicensed material is copied; external preprints are cited under
CC-BY-4.0 and treated as unrefereed, model-refereed, AI-assisted claims.

## 1. Pinned inputs and supplied-script replay

Four Yates twin pairs resolve by HTTP 302 to terminal Zenodo records (all `cc-by-4.0`; each has a
PDF and a `scripts.zip`):

| Pair | Terminal DOI | PDF MD5 | scripts.zip MD5 |
|---|---:|---|---|
| 25556498/99 | 10.5281/zenodo.25556499 | `4b0acffac53cc3e224d7e636cb7613f1` | `7ac18b131a9ede14531cb168571f5218` |
| 25558084/85 | 10.5281/zenodo.25558085 | `5286c1e07e4c1880eb76a6e545694003` | `1bdcaefb2943837ae04028c76ae58490` |
| 25562169/70 | 10.5281/zenodo.25562170 | `60bb4a712cdd6f5dedce99965657abf7` | `bc31cbcc75058cfbfd2e707c35161339` |
| 25565710/11 | 10.5281/zenodo.25565711 | `1da308a3617b758e88e62a982563b0f3` | `dbe0350bfd74e54f5f89e98011a98b2b` |

All 8 files match Zenodo metadata in MD5 and byte size (PDFs 310395, 344302, 296058, 306779 B;
zips 4099, 3376, 3441, 3761 B). The four first ids are version pointers to the same deposit, not
independent duplicate files.

Each archive contains one `verify.py`. All four were replayed unmodified with Python 3.12.15,
numpy 2.5.5, scipy 1.18.1, `OMP_NUM_THREADS=1`, with the fixed seeds embedded in the scripts:
13/13, 9/9, 4/4 and 13/13 checks pass, **39 PASS / 0 FAIL**, exit code 0 each. These scripts are
numerical sanity checks (quaternion identities, finite-difference Hessians, heat-bath forms,
Green-function norms, moment-generating functions), not proof kernels.

## 2. Exact rational/interval certificate for the 2+1D comparator (Zenodo 25585794)

The audited 2+1D comparator gives coarse-grid ground-state overlap
`(12β^{3/2})^{-(M²−m²)} ≤ ⟨Ω,PΩ⟩ ≤ v_β^{M²−m²}` with
`v_β = 8β^{-3/2} k(β/2)²/k(β)`, `k(r)=r^{3/2}·2e^{-r}I₁(r)/r`, valid for `β≥1`, `M=mb`, `b≥2`.

Using only exact `Fraction` arithmetic, define
`A(r)=2I₁(r)=∑_{m≥0} r^{2m+1}/(4^m m!(m+1)!)` (positive terms for rational `r`). Then
`k(r)=sqrt(r)e^{-r}A(r)`, and at `β=4` the factors cancel exactly:
`v₄ = l(2)²/l(4) = k(2)²/k(4) = A(2)²/A(4)`.

With 30 series terms and the rigorous positive tail bound `t_M/(1−q)` (first omitted term `t_M`,
`q=r²/[4(M+1)(M+2)]`, nested under `M=20→30`):

- `v₄ ∈ [0.5184967748709…, 0.5184967748709…]`, certified width `5.64e-50`; 8-decimal rounding
  **`0.51849677`**.
- `v₄ < sqrt(2/π) = 0.7978845608…` and `8sqrt(2/π) = 6.383076486… < 6.39`, with an exact rational
  π bracket from Machin's formula (90 alternating arctan terms for `1/5` and `1/239`).
- For `M=20, m=10` (`K=M²−m²=300`):
  `2.65e-86 < v₄^300 < 2.655e-86`, i.e. `v₄^300 = 2.65349214687e-86`, exactly
  `10^-86 < v₄^300 < 10^-85`; the lower bound `(12·4^{3/2})^{-300}=96^{-300}` satisfies
  `10^594 < 96^300 < 10^595` (`log10 = −594.68137`), and `log10(v₄^300) = −85.57618`.
- Base warning: the `β≥1` envelope `6.39β^{-3/2}` at `β=4` equals `639/800=0.79875` and gives
  `(639/800)^300 ≈ 5.29e-30`, far weaker than `v₄^300`; the sharp finite-`β` overlap bound uses
  `v_β`, not the envelope. The warning prevents quoting `1e-85` from the wrong base.
- Dimension count: coarse-grid exponent `K(d_s)=C(d_s,2)(M^{d_s}−m^{d_s})`. At `M=20,m=10`,
  2 spatial dimensions give `K=300`; a naive 3-spatial-dimensional (4D spacetime) count gives
  `K=3(M³−m³)=21000=70×300`, with `(639/800)^21000 < 10^-2049`. This is a dimension-exponent
  obstruction warning, not a 4D overlap theorem.

## 3. Dimension-transfer exact table and 3D-only steps

Exact purity/doubling constants (`2^D` sub-boxes; `δ*_D=2^{-(2D+1)}`; `K_D=2^{D−1}(2^D−1)`):

| D (spacetime) | `2^D` | `K_D` | `δ*_D` | `K_Dδ*_D` | seed success / failure | Grover threshold | gap per `t₀` at `δ*_D` |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 3 | 8 | 28 | 1/128 | 7/32 | `1/19` / `1/18` | `1/98` | `log(32/7)=1.51982575` |
| 4 | 16 | 120 | 1/512 | 15/64 | `1/69` / `1/68` | `1/450` | `log(64/15)=1.45083288` |

The identity `K_Dδ*_D=(2^D−1)/2^{D+2}<1/4` was verified exactly for `D=2..8`. A printed seed-text
formula with denominator `2^{D+1}` is inconsistent with its listed values; exact arithmetic gives
`2^{D+2}`.

Line-anchored 3D-only steps (30 anchors checked against extracted PDF text of the four
MD5-verified Yates records and local CC-BY-4.0 Hexagon page extracts):

- **Yates 25556499:** unit cube in `Z³`; dyadic gauge-variation scales `ℓ=1,2,4,…` and logarithmic
  factor; force exponent `23`; single-link constant `√35`; endpoint theorem "smooth Yang-Mills on
  `R³` with nonzero semisimple curvature has infinite Morse index"; distance weight `(1+d)^{-2}`.
- **Yates 25558085:** three-dimensional SU(2) Wilson measure; heat-bath estimate with threshold
  `βη³ ≥ K log²(2n)`, `n=3|Λ|`, `12` neighbours per link; geometric input from smooth Yang-Mills
  on a ball in `R³` with curvature `≤CR^{-2}`.
- **Yates 25562170:** energy in a ball multiplied by the radius is a pure number in 3D; compactness
  at scale `ρ`; Palais-Smale condition for Yang-Mills on compact manifolds of dimension 2 or 3;
  exponents `4/3`; optimal gradient exponent `4` for `m≥16`; weight `(1+d)^{-2}`.
- **Yates 25565711:** `d(x)^{-3/2}` boundary threshold; force variance `C(ℓ³+ℓ²u)/β`; `ℓ⁴≪β`
  vs `ℓ⁶≪β`; one step imported from 4D to 3D by constant continuation (not dimension-blocking).
- **Francescato Hexagon `2612.00919v3` and `2612.03348v2`:** periodic three-dimensional tori,
  fixed spacing, SU(2) Wilson only; doubling defect `Δ(n)=8log Z_{n³}−log Z_{(2n)³}`; seeds
  `n₀=4` on `[1.50,1.80]`, `n₀=2` on `(0,0.70]`, `n₀=4` on `[0.50,1.50]`; gaps `0.0765` whole,
  `0.3144` and `0.544` on `(0,1.425]`, rectangular sub-ranges `0.227`, `0.019`; string tension
  `σ>0.0170`; v2 adds directional threshold `0.13` vs `0.069`, gaps `0.3913`, `0.651140`,
  `0.427936`, `0.427831`, `0.391332`, string tensions `0.127823`, `0.228103`, `0.101379`; the
  page explicitly states nothing concerns the continuum limit or four dimensions. A 4D translation
  would change `8→16`, `1/128→1/512`, thresholds `1/19→1/69`, and requires `n⁴`-box seed
  certificates absent from the cohort.

## 4. Exact local 4D translation (finite/local only)

The Lemma 6 gauge-orbit algebra of Zenodo 25556499 admits an exact dimension-`d` rational
translation: `n=2d−1` further links per endpoint, `a=1/(2d)`, `γ²=(4d²−1)/(4d²)`, `a²+γ²=1`,
gauge-orbit quotient squared `1/(4d²−1)`, total norm `(4d²−1)/d`, constant `√(4d²−1)`. At `d=3`:
`a=1/6`, `γ²=35/36`, norm `35/3`, constant `√35`. At `d=4`: `a=1/8`, `γ²=63/64`, norm `63/4`,
constant **`√63`**. Named removed 3D-only step: five further links per endpoint (six links per
vertex) become seven further links per endpoint (eight links per vertex). This is a finite local
Hessian/gauge-orbit identity only, not a 4D mass-gap, existence or transfer-matrix theorem.

## 5. Corruption controls and limits

Five controls pass: (C1) a one-bit flip in a supplied scripts zip changes its MD5;
(C2) one-byte truncation changes MD5 and size; (C3) corrupting an expected MD5 digit is rejected;
(C4) `v₄±1e-8` decimals lie outside the certified interval/rounding bucket; (C5) exact rational
arithmetic catches the `2^{D+1}` vs `2^{D+2}` formula slip. During development, an interval-nesting
check caught an earlier tails bound that omitted the first omitted series term `t_M`; it was
corrected to `t_M/(1−q)`, and the final pure-stdlib certificate is 74/74 checks passing.

**Limits.** External papers remain unrefereed, model-refereed, AI-assisted claims. Local checks
certify MD5 pins, deterministic replay of supplied numerical scripts, exact rational arithmetic of
the quoted comparator/dimension constants, and string anchors only. No 4D SU(2) Wilson theorem,
mass gap, continuum limit, or actual-Wilson promotion follows.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
