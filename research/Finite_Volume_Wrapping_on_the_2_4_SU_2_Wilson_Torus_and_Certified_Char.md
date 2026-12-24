# Finite-Volume Wrapping on the 2⁴ SU(2) Wilson Torus and Certified Character/Bessel Bounds

**Method:** exact random-cluster/character-expansion closed-surface gas and certified rational-interval Bessel computation. **Companion code:** `research/earlier report.py` (pure Python 3 stdlib, exact `fractions.Fraction`, deterministic, no file reads; run prints `ALL ASSERTIONS PASSED`). **Scope:** exact finite-volume/formal-series and rational-interval results; no claim on the 4D continuum mass gap or Clay problem (both remain OPEN).

## 1. Exact wrapping theorem on the 2⁴ torus (PROVED)

Let `Λ=2⁴` be the periodic 4D lattice: 16 sites, 64 links, 96 plaquettes, SU(2) Wilson weight `exp(β Σ_p cos θ_p)` with Haar links, and SU(2) character coefficients `c_k(β)=2I_k(β)/β` (`k=2j+1`). Exact `GF(2)` enumeration of the boundary map `∂₂:C₂→C₁` gives:
- `rank ∂₂ = 45`, `dim ker ∂₂ = 51`;
- closed 2-chains of face-weight 2: 0; weight 3: 0; weight 4: **24**; weight 5: 0; weight 6: **64**;
- all 24 weight-4 chains are coordinate 2-tori (6 direction pairs × 4 fixed coordinate pairs), not contractible cubes;
- all 64 weight-6 chains have link-degree profile `(2,2,2,2,2,2,2,2,2,2,2,2)`: 8 are unit 3-cube boundaries and 56 are non-cube wrapping surfaces (example face indices `(0,24,25,27,33,37)` with directions `(01,01,02,12,12,02)`).

At order β⁴ the only nonzero SU(2) character configurations are four fundamental (`k=2`) faces on a weight-4 closed chain. Each coordinate plane of four faces has link integral `2^{-4}=1/16`, so its weight relative to the all-trivial vacuum `c_1^{96}` is `(A_2/A_1)^4/16 = (c_2/c_1)^4`. Therefore
```
log Z_{2⁴}(β) = 96 log c₁(β) + 24 (c₂/c₁)⁴ + O(β⁶)
              = 12 β² − (5/32) β⁴ + O(β⁶).
```
The infinite-volume per-site free energy is `6 log c₁ + O(β⁶)` (the smallest closed cubical 2-cycle in R⁴ is the 6-face cube boundary; no weight-4/5 cycles exist). Hence the exact **wrapping defect** is
```
log Z_{2⁴}(β) − 16 f_bulk(β) = (3/32) β⁴ + O(β⁶),
P_{2⁴}(β) − P_bulk(β) = +(1/256) β³ + O(β⁵),   P(β)=(1/96)∂_β log Z.
```
This is an exact counterexample to the claim that L=2 bulk calibration agrees through the first closed-surface order.

## 2. Certified Bessel/character intervals and cutoff wall (PROVED intervals)

Positive-term Taylor series for `I_k(β)` with exact rational geometric tail bounds certify (β=1):
```
c₁(1) ∈ [1.130318207984970, 1.130318207984970]
c₂/c₁ = 0.240193723870…,  c₃/c₁ = 0.039225104520…,  c₄/c₁ = 0.004843096752…
Z_{2,1}(1) ∈ [1.452215950707, 1.452215950707]
Z_{2,2}(1) ∈ [1.637747939127, 1.637747939127]
Z_{2,3}(1) ∈ [3.011671977155, 3.011671977155]
Z_{2,4}(1) ∈ [7.099235407959, 7.099235407959]
```
using the exact 2D SU(2) torus formula `Z_{2,n}=Σ_{k≥1} c_k^{n²}` (also `Z_{2,1}(β)=(e^β−I₀(β))/β`, `Z_{2,1}'(0)=1/4`). The certified value `1.4522159507` independently confirms the corrected 2D normalization against Monte Carlo (`1.45222`) and refutes the old unnormalized value `1.83122`. Exact series: `Z_{2,1}=1+β/4+β²/6+5β³/192+β⁴/120+…`, `Z_{2,2}=1+β²/2+91β⁴/768+…`.

Minimal cutoff `K` with `c_k(β) ≤ ε c₁(β)` for all `k>K` (certified using monotonicity in k):

| β | c₁ interval | K(10⁻³) | K(10⁻⁶) | K(10⁻¹²) |
|---:|---|---:|---:|---:|
| 1 | [1.130318207, 1.130318208] | 4 | 7 | 11 |
| 2.2 | [1.740086045, 1.740086046] | 6 | 9 | 15 |
| 5 | [9.734256856, 9.734256857] | 8 | 13 | 20 |
| 10 | [534.197660740, 534.197660741] | 12 | 17 | 26 |

At the 4D SU(2) crossover β≈2.2 any character cutoff `k≤5` leaves local relative tail `>10⁻³`; `k≤8` leaves `>10⁻⁶`. Also certified at β=1, 2.2, 5, 10: `c₁>c₂` strictly.

## 3. Limits and labels

The strong-coupling identities are formal at fixed finite volume, not certified bounds at β≈2.2; the infinite-volume minimal-area lemma is a short cubical-link argument and is exhaustively verified only on `2⁴`; the cutoff table is a local tail diagnostic, not a universal tensor-method no-go. Exact finite-volume theorems, enumerations, series and rational intervals: **PROVED**; L=2 bulk-agreement claim: **COUNTEREXAMPLE**; higher-order wrapping and actual 4D continuum mass gap: **OPEN**.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
