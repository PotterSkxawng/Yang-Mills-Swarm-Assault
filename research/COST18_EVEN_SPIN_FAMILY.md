# A New Cost-18 Missing Even-Spin Family and the Corrected Partial Cost-20 Series/Borel Ledger

## Summary card

- **Exact results (finite computer-assisted enumeration and exact rational spin-network evaluation):**
  1. A new cost-18 missing even-spin family: an all-half area-16 connected odd support with fixed `2×2` boundary, plus one even spin-1 face not in the support whose four links are all covered by the support, with exact SU(2) fusion at every link. There are **17,472** configurations, in **326** symmetry orbits; every exact amplitude is `1/24576` (384 configurations) or `1/32768` (17,088 configurations), so the exact summed coefficient of `ρ_{1/2}^{16}ρ_1` is
     \[
     384\cdot\frac{1}{24576}+17088\cdot\frac{1}{32768}=\frac{275}{512}.
     \]
     These configurations lie outside the old boundary-support expansion and beyond the previously enumerated cost≤16 missing even-spin sector. They show that the full-expansion cost≤20 mixed-spin list is not exhausted by the four previously reported families.
  2. Corrected-partial connected-odd series and Borel `t=2` ledger, including the nine known missing even-spin monomials and this new family:
     \[
     [\beta^{18}]E_{c1}=-\frac{8\,019\,352\,517}{547\,930\,452\,787\,200},\qquad
     [\beta^{20}]E_{c1}=\frac{264\,754\,504\,951}{65\,751\,654\,334\,464\,000}=4.026583173166\times10^{-6}.
     \]
     The `β20` value decomposes as the old boundary-support partial value `57453578057/21917218111488000`, plus the nine-monomial correction `7075507289/3287582716723200`, plus the new-family contribution `-9625/12884901888`.
     The Borel `t=2` leading-log cumulative magnitude through cost 20 changes from `33,016,720` (old boundary-support) to `38,500,624` after adding the nine known missing monomials (`+2,104,704`) and the new family (`+3,379,200`). The new family alone has leading-log magnitude `3,379,200`.
  3. Conditional thresholds (conditional on the unenumerated further cost-18/20 even-spin contributions and the area-20 all-half leading term `A20/2^20`): `β20>0` iff `A20 > -264754504951/62705664000 ≈ -4.222178477`, and Borel strict positivity iff `A20 > -2406289/2621440 ≈ -0.917926407`.
- **Scope:** exact finite strong-coupling graph/spin-network and formal Borel algebra on the `8^4` torus. No actual 4D SU(2) Wilson existence, `(H2)`, mass-gap, continuum or Clay claim is made.
- **Files:** report; standalone exact-arithmetic certificate script and log; enumeration, orbit-reduction and evaluation scripts; orbit and pair data; independent-evaluator cross-check.
- **One-line summary:** A new 17,472-configuration cost-18 even-spin family with exact coefficient 275/512 corrects the partial cost-20 series and Borel ledger and invalidates old-support completeness claims beyond their declared class.

---

## 1. New cost-18 missing even-spin family

### 1.1 Construction and exhaustive enumeration

Use the `8^4` lattice plaquette/link setup with the fixed coarse `2×2` boundary loop `B0` of 8 links and the verified area-16 connected-support list (16,568 supports with boundary `B0`).

For each area-16 support `O`, label every face with `twoj=1` (spin 1/2). For each plaquette `Q∉O`, insert one even face with `twoj=2` (spin 1) when:
1. all four links of `Q` belong to the link set of `O`;
2. exact SU(2) fusion holds at every link, including the external boundary loop (`twoj=1` on `B0` links).

Scanning only plaquettes incident to `O` links gives candidate-count distribution `{0:10072, 1:912, 2:192, 3:5392}` over the 16,568 supports, hence **17,472** pairs `(O,Q)`. Each has activity cost `16·1+2=18`. Since `Q∉O`, the total boundary is `B0+∂Q≠B0`, so these configurations are absent from the old boundary-support expansion; they are also beyond the previously enumerated cost≤16 missing sector. Each total support is connected.

### 1.2 Symmetry reduction, exact amplitudes, and cross-check

Under the 64-element stabilizer of `B0` the 17,472 labeled configurations form **326 orbits** with sizes summing to 17,472 (all sizes 16, 32, or 64; every image of every orbit representative lies in the enumerated set). All 326 representatives were evaluated with an exact SU(2) pairing evaluator; every amplitude is `1/24576` or `1/32768`. The weighted counts solve `x+y=17472`, `x/24576+y/32768=275/512`, giving `x=384`, `y=17088`, and total `275/512`. A separate exact S³ quaternion-moment contraction evaluator re-evaluated three representatives (two of amplitude `1/24576`, one of `1/32768`) with exact matches.

**Exact result:** the connected-odd `E_c1` coefficient of `ρ_{1/2}^{16}ρ_1` is at least `275/512` (exact for this enumerated family). The full-expansion cost≤20 mixed-spin list is not exhausted by the four previously listed families.

---

## 2. Corrected-partial cost-20 series and Borel ledger

The certificate is an independent pure-stdlib exact-rational implementation from the definitions (`t_n=(n+1)I_{n+1}/I_1`, Bessel series, monomial products). It first reproduces the old boundary-support partial constants exactly: old `[β^18]=-5694677477/547930452787200`, old `[β^20]=57453578057/21917218111488000`, and old-support Borel magnitude `K=33,016,720` through cost 20.

The nine previously known missing even-spin monomials contribute exact `[β^20]` correction `7075507289/3287582716723200` and Borel magnitude `2,104,704`. The new family contributes `β18` shift `(275/512)/2^19 = 275/268435456`, `β20` shift `-9625/12884901888`, and Borel magnitude `K=2·(275/512)·(2^16·3)·16=3,379,200`.

| quantity | exact value |
|---|---:|
| `[β^18]`, corrected partial | `-8019352517/547930452787200` |
| `[β^20]`, corrected partial | `264754504951/65751654334464000` |
| `β20` old partial | `57453578057/21917218111488000` |
| nine-monomial `β20` correction | `7075507289/3287582716723200` |
| new-family `β20` contribution | `-9625/12884901888` |
| Borel magnitude through cost 20, old boundary-support | `33,016,720` |
| plus nine missing monomials | `35,121,424` |
| plus new family | `38,500,624` |

Conditional thresholds if no further cost-18/20 even-spin contributions enter: `β20>0 ⇔ A20 > -264754504951/62705664000 ≈ -4.222178477`; Borel strict positivity `⇔ A20 > -2406289/2621440 ≈ -0.917926407`. These are not final until the remaining even-spin families and `A20` are enumerated.

---

## 3. Adjudication notes

- The previously reported “only mixed-spin terms through cost 20” classification is valid only inside the declared old boundary-support class (supports with boundary `B0` and higher spins on patches inside the support). The full connected-odd activity already has missing even-spin faces with nonzero boundary at costs 10, 14, 16 (nine monomials) and now certified cost-18 configurations `ρ_{1/2}^{16}ρ_1` (17,472 configurations, coefficient `275/512`). The old cost-20 partial series and Borel ledger therefore shift as tabulated.
- The earlier corrected-partial `β18=-8580682517/547930452787200` and Borel magnitude `10,477,264` through cost 16 are confirmed as cost≤16 missing-sector corrections; including the new cost-18 family gives `β18=-8019352517/547930452787200` and shows that the remaining cost-18 missing input is nonzero.

---

## 4. Reproducibility

All accompanying scripts are pure Python 3 standard library and deterministic; seed inputs are read-only. Reproduce in order:

```sh
python3 scan18.py 16
python3 eval18.py
python3 crosscheck18.py
python3 cert.py
```

Expected: 16,568 supports -> 17,472 pairs; 326 orbits with total amplitude `275/512`; all three cross-checks match; exact certificate ends `ALL ASSERTIONS PASS`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
