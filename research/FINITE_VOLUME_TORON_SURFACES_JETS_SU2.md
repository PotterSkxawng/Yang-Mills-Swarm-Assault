# Finite-Volume Toron Surfaces and Exact Strong-Coupling Jets for 4D SU(2) Wilson at beta = 1.0 and 1.1

## Integrator card

- **Exact claims and labels:**
  - `PROVED` (exact finite algebra and computation, finite-volume actual 4D SU(2) Wilson): on the periodic 2x2x2x2 box there are exactly 24 closed fundamental-character surfaces of weight 4, each a noncontractible wrapped 2-torus with group-integral amplitude 1/16, and exactly 64 closed fundamental surfaces of weight 6, all 3-cube boundaries with amplitude 1/1024; no weight-5 surfaces exist. Every plaquette lies in exactly one weight-4 torus and in exactly four weight-6 cubes.
  - `PROVED` (same finite computation): on the anisotropic 2x2x2x4 box the same 24 weight-4 wrapped tori survive (96 plaquettes lie in one, 96 spatial-temporal plaquettes lie in none) and the 128 weight-6 surfaces are all 3-cube boundaries (amplitude 1/1024), again no weight-5 surfaces. On 4x4x4x4 there are no weight-4 wrapped surfaces and 1024 cube boundaries (each plaquette in four cubes).
  - `PROVED` (exact rational strong-coupling jets for actual finite-volume 4D SU(2) Wilson through order x^6, x = beta/2; the x^6 coefficient of the plaquette expectation is zero by center parity, so the first omitted order is O(x^7)):
    - Let chi_p = Tr_fund(U_p) = 2 cos(theta_p) and r(x) = c_{1/2}(x)/c_0(x) = x - x^3/6 + x^5/24 + O(x^7).
    - 2x2x2x2: `<chi_p> = x - (5/48) x^3 - (1141/768) x^5 + O(x^7)`. Hence `<1/2 Tr U_p>` jet is `(1/2)x - (5/96)x^3 - (1141/1536)x^5`.
    - 2x2x2x4 average over its two plaquette classes: `<chi_p> = x - (13/96) x^3 - (1129/768) x^5 + O(x^7)`. Short-short plaquettes (in a weight-4 torus): `x - (5/48)x^3 - (1141/768)x^5`; spatial-temporal plaquettes (in no weight-4 torus): `x - (1/6)x^3 - (1117/768)x^5`.
    - 4x4x4x4 (no weight-4 torus): `<chi_p> = x - (1/6) x^3 + (35/768) x^5 + O(x^7)`.
  - `PROVED` (exact rational values of the sixth-order finite-box jets, NOT full untruncated Wilson expectations): at beta = 1.0 (x = 1/2), `<chi_p>` jet is 3609/8192 on 2x2x2x2, 3581/8192 on 2x2x2x4, 3937/8192 on 4x4x4x4; equivalently `<1/2 Tr U_p>` jets are 3609/16384 = 0.22027587890625, 3581/16384 = 0.21856689453125, and 3937/16384 = 0.24029541015625. On 2x2x2x4 the long-plane and short-short classes are 3553/8192 and 3609/8192, an exact splitting of 7/1024. At beta = 1.1 (x = 11/20), exact `<chi_p>` jet values are 375109603/819200000 on 2x2x2x2 and 85944639/163840000 on 4x4x4x4.
  - `PROVED` sharp finite-volume obstruction: the noncontractible weight-4 surfaces contribute a volume-non-extensive factor `Z / c_0^P = 1 + (3/2) r^4 + ...` to the partition function on every box with at least two side lengths equal to 2 (24 tori on both 2x2x2x2 and 2x2x2x4). This shifts the beta = 1 truncated `<chi_p>` by 8.3 percent relative to the bare single-plaquette ratio r(1/2) = 0.480382 and splits the two plaquette classes of 2x2x2x4 by 7/1024. Therefore L = 2 boxes are dominated by wrapped toron-like surfaces and cannot serve as substitutes for principal-box continuum data; the reduced constant-mode toron Ritz model of the prior wave is not an actual 4D Wilson finite-box value.
  - `OPEN`: the exact untruncated finite-box expectation at beta = 1.0/1.1 with a certified remainder bound beyond the exact sixth-order jet; continuum limit; existence; mass gap; Clay problem. No continuum or mass-gap inference is made.
- **Scope:** actual 4D SU(2) Wilson lattice gauge theory on periodic finite boxes 2x2x2x2, 2x2x2x4, and 4x4x4x4; exact finite-volume character-expansion coefficients through order x^6. Not a model-class theorem, not a 2D or single-plaquette result, and not a continuum theorem.
- **Constants:** N4 = 24 wrapped tori with amplitude 1/16; N6 = 64 (2x2x2x2), 128 (2x2x2x4), 1024 (4x4x4x4) cubes with amplitude 1/1024; per-plaquette n4 = 1 (all 96 on 2x2x2x2; 96 of 192 on 2x2x2x4) or 0 (other 96 on 2x2x2x4); n6 = 4; exact coefficient vectors listed above; check summary 50 PASS / 0 FAIL.
- **Files:** `REPORT.md`, `checks.py`, `checks.log`, `lattice_surface.py`, `cycle_amp.py`, `contract.py`, `weight5.py`, `weight6.py`, `exact_series.py`, `CLAIM.md`.
- **One-line public summary:** Exact surface enumeration on small periodic 4D SU(2) Wilson boxes yields rational strong-coupling jets through sixth order at beta = 1.0/1.1 and shows that wrapped weight-4 toron surfaces dominate L = 2 finite-volume plaquette values.
- **Opening exploited:** the hottest certified/computational finite-box opening in the hostile-refutation campaign: actual small-box 4D SU(2) Wilson values at beta near 1 with exact rational coefficients, replacing model-only toron/constant-mode numbers by actual lattice character-expansion computation.
- **Ledger item moved:** C20-L6, finite-volume actual-Wilson numerical/certified exploration (finite boxes and toron/wrapped-sector weights), from OPEN to a closed exact sixth-order jet plus sharp finite-volume obstruction; full untruncated finite-box value remains an explicit open remainder problem.

## 1. Opening, question, and exact statement

The campaign asks for actual 4D SU(2) Wilson finite-box numbers near beta = 1 rather than reduced models. We attack that target by exact finite-volume character expansion. Use the standard Wilson action
`S = beta sum_p (1 - (1/2) Tr_f U_p)`, so the Boltzmann weight per plaquette is
`w(U) = exp(x chi_{1/2}(U)) = sum_j c_j(x) chi_j(U)`, with `x = beta/2` and
`c_j(x) = (2j+1) I_{2j+1}(2x)/x`.
For a periodic box with P plaquettes and link Haar measure, expanding the product of plaquette weights gives a sum over assignments of representations to plaquettes. A nonzero term must have a closed support and a nonzero SU(2) contraction. Through total order x^6 only fundamental (j = 1/2) closed surfaces contribute; integer-spin or mixed supports of total order at most 6 either fail center parity at a link, cannot cover every link at least twice, or reduce to a plaquette already carrying a fundamental face.

The smallest closed fundamental surfaces are exactly the mod-2 2-cycles of the lattice plaquette-link incidence complex:

- Weight 4: noncontractible 2-tori wrapping two side lengths equal to 2 (24 such tori on both 2x2x2x2 and 2x2x2x4).
- Weight 5: none (exhaustive pair/triple meet-in-the-middle check on both boxes).
- Weight 6: exactly the boundaries of 3-dimensional elementary cubes (64 on 2x2x2x2, 128 on 2x2x2x4); exhaustive meet-in-the-middle enumeration finds no other weight-6 cycles, and every link in these cycles has multiplicity 2.

Each weight-4 torus carries 8 links each incident to two fundamental faces. Integrating row and column indices gives a factor 1/2 per link and 2 per connected index loop; exact contraction gives amplitude 1/16. Each cube boundary has 12 links, six of them joining two same-orientation fundamental matrices (SU(2) pseudo-real epsilon contraction) and six opposite-orientation pairs; the parity union-find contraction gives amplitude 1/1024. These amplitudes are exact rationals verified by `contract.py` and `checks.py`.

## 2. Exact partition-function and plaquette-expansion formulas

Let `r = c_{1/2}/c_0 = x - x^3/6 + x^5/24 + O(x^7)`. With N4 wrapped tori of amplitude 1/16 and N6 cubes of amplitude 1/1024,
`Z / c_0^P = 1 + N4 (1/16) r^4 + N6 (1/1024) r^6 + O(r^8)`.
For a plaquette p, the numerator with one external chi_p is
`N_p / c_0^P = r + n4(p) (1/16) r^3 + n6(p) (1/1024) r^5 + O(r^7)`,
where n4(p) is the number of weight-4 tori containing p and n6(p) the number of cubes containing p. Dividing gives the exact jets above. The x^6 term vanishes because the numerator is odd in r and the denominator even through r^6.

Numerical exact rational evaluations of the finite jets (`checks.py` verifies every fraction):

| box | beta = 1.0 `<chi_p>` jet | beta = 1.0 `<1/2 Tr U_p>` | beta = 1.1 `<chi_p>` jet |
|---|---:|---:|---:|
| 2x2x2x2 | 3609/8192 | 3609/16384 = 0.22027587890625 | 375109603/819200000 |
| 2x2x2x4 average | 3581/8192 | 3581/16384 = 0.21856689453125 | 371494607/819200000 |
| 2x2x2x4 short-short | 3609/8192 | 3609/16384 | 375109603/819200000 |
| 2x2x2x4 long-plane | 3553/8192 | 3553/16384 | 367879611/819200000 |
| 4x4x4x4 | 3937/8192 | 3937/16384 = 0.24029541015625 | 85944639/163840000 |

## 3. Sharp finite-volume obstruction and consumer consequence

The 24 weight-4 tori are topological: on any box with two side lengths equal to 2 they contribute `(24)(1/16) = 3/2` times `r^4` to `Z/c_0^P`, independent of the other two side lengths. Hence the 2x2x2x4 partition function is not an extensive deformation of 2x2x2x2; the extra time extent adds cubes (64 to 128) but no new weight-4 tori. In the plaquette expectation this non-extensive denominator suppresses the value by 8.3 percent relative to the naive bare ratio at beta = 1, and produces an exact spatial-temporal versus short-short splitting of 7/1024. The 2x2x2x2 and 4x4x4x4 beta = 1 jet values differ by 328/8192 = 4.0 percent in `<chi>` (8.3 percent in the deviation from the bare ratio), so a small L = 2 box is not a controlled approximation to a 4x4x4x4 or principal box.

Consumer consequence: any finite-volume number entering a continuum or transfer argument must carry its exact closed-surface numerator and denominator normalization; quoting a single-plaquette or reduced constant-mode toron value as an actual small-box Wilson value is invalid at beta = 1. The exact jets here provide benchmark fractions that any future full finite-box computation on these boxes must match order by order. The full untruncated values and rigorous tail bounds beyond O(x^7) remain open.

## 4. Reproducibility and checks

Run `python3 checks.py > checks.log` (pure Python 3 standard library, deterministic, no network, no reads outside the slot files). The log records 50 PASS / 0 FAIL. Checks independently verify: lattice counts and link incidences; exact weight-4 and weight-6 cycle counts, amplitudes, and per-plaquette incidence; absence of weight-5 cycles on 2x2x2x2; exact c0, c1/2 and r power series; every exact jet coefficient; vanishing even coefficients through x^6; exact rational evaluations at beta = 1.0 and 1.1; the anisotropy splitting; and the > 5 percent finite-volume shift from wrapped tori. Supporting scripts `lattice_surface.py`, `cycle_amp.py`, `contract.py`, `weight5.py`, `weight6.py`, and `exact_series.py` produce the exhaustive enumerations and contractions; the meet-in-the-middle weight-6 run checked 142,880 triples on 2x2x2x2 (64 cycles) and 1,161,280 triples on 2x2x2x4 (128 cycles), with every cycle a cube boundary of amplitude 1/1024.

No external source was used; all arithmetic, group contractions and enumerations are derived from first principles with exact integers and fractions. Prior finite-volume context is limited to the campaign seed reports already read for this lane.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
