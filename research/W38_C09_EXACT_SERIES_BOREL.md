# report C09 - Exact series through β¹⁶, cost-16 Borel ledger, and legal-torus t=2 status

**Campaign C09 (exact series, Borel analytic structure, legal-torus singularities).**
**Labels:** `PROVED` = exact finite algebra / certified enumeration; `PROVED-CONDITIONAL` = proof from named hypotheses; `NUMERICAL` = float illustration only; `COUNTEREXAMPLE` = explicit refutation; `OPEN` = unresolved (including all actual 4D SU(2) Wilson existence/mass-gap/H2 targets). No actual 4D continuum or H2 theorem is claimed.

---

## 0. Verdict at a glance

| # | Result | Label |
|---:|---|---|
| 1 | **Exact connected-graph strong-coupling series through β¹⁶ (`E_c1`).** With `ρ_j = (2j+1) I_{2j+1}/I_1`, the all-half amplitude sums through area 16 are `1/8, 1/8, 21/32, 77/512, 89/64, 15007/4096`, and the two cost-16 mixed terms are `(10/81)ρ_{1/2}^4 ρ_1^6` and `(3/256)ρ_{1/2}^{13} ρ_{3/2}`. Exact Bessel-ratio expansion reproduces `β⁴…β¹⁶` including `−3427667 β¹⁶ / 11415217766400` (`all-half −4103867/11415217766400 + mixed 161/2717908992`). The drop-in cost≤16 contribution to `β¹⁸` is `−2733896513/136982613196800`; full `β¹⁸` (area-18 and mixed cost-18) is `OPEN`. | `PROVED` exact; β¹⁸ partial |
| 2 | **Exact Borel leading-log ledger at `t=2`.** For every monomial `C ∏_f ρ_{j_f}`, `C_log(t=2) = −(2/π) C ∏_f (2j_f+1) N_odd`, where `N_odd` counts half-integer-spin faces (`2j_f` odd). All connected graph terms through cost 16 have strictly negative `C_log`; cumulative area≤16 all-half is `−8350288/π`; adding mixed cost 16 gives `−8372560/π`. No cancellation at any finite order through cost 16. | `PROVED` exact algebra |
| 3 | **Area-16 distribution / stale-file erratum.** Corrected area-16 amplitudes: `7160/32768 + 3136/8192 + 6272/2048 = 15007/4096` over 16,568 supports (433 total orbits). The auxiliary file `report/orbit_amps_16.csv` is the *uncorrected* report table (sum `137023/36864`); it must not be cited as corrected. | `PROVED` exact check / `ERRATUM` |
| 4 | **Legal-torus real center-cocycle exclusion.** On any `L⁴` torus with `L≥2`, an all-central real critical point with action `A=2` would require exactly one `−I` plaquette. Cube-cochain parity forbids one face (every 3-cube boundary has six distinct faces), so all-central real critical action values are `0` or `≥4`; multiplication by transverse directions lifts the non-legal `(2,2,1,1)` action-2 saddle to action `2L_3L_4≥128` for `L≥8`. Together with the constant-link/U(1)-flux exclusions carried from report, no real constant/center/abelian action-2 channel exists on legal `L≥8`. Full legal-torus `2∈V_crit(L)` (general nonabelian real or complex saddles) remains `OPEN`. | `PROVED` finite exclusion / `OPEN` general |
| 5 | **Atypical `t=2` in the exact one-vertex `SU(2)` worldsheet `C_m`.** For `C_m`, `A=2j+(m−2j)(1−cos α)`, `α=(2πk−jπ)/(m−2j)`. Niven's theorem gives `2∉V_m` for all `m≥2` (replaces case scans); nearest positive `t_min(m)=m(1−cos(2π/m))` for `m≥5`, `4` for `m=2,3,4`; `t_min>c_*=3π²/11` iff `m≤6` (`m=7` gives `2.635571<c_*`, `m≥10` gives `<2`). Full spin sum cancels the `t=2` branch in this toy; this does **not** transfer to 4D Wilson. | `PROVED` toy theorem |
| 6 | **Consequence for H2 / mass-gap routeI.** Every actual finite connected-graph term has nearest Borel singularity `t=2 < c_*=2.6917102912`; the termwise graph Borel transform fails the dyadic `c_r>c_*` disk requirement. Only a resummed 4D block-map/H2 transform cancelling the `t=2` log can pass; actual 4D SU(2) Wilson H2/mass-gap remain `OPEN`. | `PROVED` algebra / `PROVED-CONDITIONAL` route / `OPEN` target |

---

## 1. Exact series ledger

Normalized activities are `ρ_j = a_j/a_0 = (2j+1) I_{2j+1}(β)/I_1(β)`; in `β²`-series with `I_m = (β/2)^m A_m`, `A_m = Σ_k (β²/4)^k/(k!(k+m)!)`, one has exact rational coefficients. All computations use exact `Fraction` arithmetic (`exact_ledger.py`).

Area/amplitude ledger (all-connected supports with boundary the `b=2` coarse plaquette loop; validated against report):
| area | supports | exact amplitude sum |
|---:|---:|---:|
| 4 | 1 | `1/8` |
| 8 | 16 | `1/8` |
| 10 | 96 | `21/32` |
| 12 | 308 | `77/512` |
| 14 | 3424 | `89/64` |
| 16 | 16568 | `15007/4096` |

Mixed cost-16 terms: `(10/81) ρ_{1/2}^4 ρ_1^6` (80 supports × `1/648`) and `(3/256) ρ_{1/2}^{13} ρ_{3/2}` (24 supports × `1/2048`). Expanding exactly:

\[
E_{c1}(\beta)=\frac{\beta^4}{128}-\frac{\beta^6}{768}+\frac{\beta^8}{1536}
+\frac{509\beta^{10}}{1105920}-\frac{165277\beta^{12}}{849346560}
+\frac{1515833\beta^{14}}{11890851840}
-\frac{3427667\beta^{16}}{11415217766400}
-\frac{2733896513\beta^{18}}{136982613196800}+\cdots
\]

The displayed `β¹⁸` coefficient is **only** the contribution of all terms with support area/work through cost `≤16`; area-18 all-half and cost-18 mixed contributions are not included and remain `OPEN`. Exact `β¹⁶` splits as all-half `−4103867/11415217766400` plus mixed `161/2717908992`, totalling `−3427667/11415217766400`.

---

## 2. Borel singularity and finite-order cancellation ledger

For `ρ_j=(2j+1)S_{2j+1}`, `S_m=I_m/I_1`, the nearest Borel singularity in `z=1/β` is exactly `t=2`; `S_m` has leading log coefficient `((−1)^{m−1}−1)/π` (`−2/π` for `m` even, `0` for `m=1`). Under Borel convolution, the leading log coefficient of a monomial `C∏ρ_{j_f}` is `−(2/π)C∏(2j_f+1)N_odd`; integer-spin factors have zero leading log but retain a `(t−2)log(1−t/2)` branch.

Exact cumulative ledger (`K` in `C_log=K/π`):
| term | `K` | cumulative `K` |
|---|---:|---:|
| area 4 | `−16` | `−16` |
| area 8 | `−512` | `−528` |
| area 10 | `−13440` | `−13968` |
| area 12 | `−14784` | `−28752` |
| area 14 | `−637952` | `−666704` |
| area 16 | `−7683584` | `−8350288` |
| mixed A `ρ_{1/2}^4ρ_1^6` | `−11520` | `−8361808` |
| mixed B `ρ_{1/2}^{13}ρ_{3/2}` | `−10752` | `−8372560` |

Every entry through cost 16 has the same negative sign, so the leading log coefficient cannot cancel in any finite truncation through this order; the full all-order limit is `OPEN`. The dyadic threshold is `c_*=3π²/11=2.691710291206…>2`, so the termwise graph Borel series has no uniform disk with `c_r>c_*`; at the one-loop dyadic tuning the `t=2` remainder/tolerance ratio grows (`5.937` at `k=10`, `1242.58` at `k=40` for `n_0=1`).

---

## 3. Legal-torus `t=2` decision status

**PROVED finite exclusions.** (i) All-central real critical points on `L⁴`, `L≥2`: plaquette signs form a closed `Z₂` 2-cochain on the cubical complex; every 3-cube boundary has six distinct faces, so a single `−I` plaquette (the unique way to get action 2 from central plaquettes) violates cube parity; hence central critical actions are `0` or `≥4`. (ii) The non-legal `(2,2,1,1)` action-2 Morse saddle lifts on `(L_1,L_2,L_3,L_4)` with action `2L_3L_4`, hence `≥128` for legal `L≥8`. (iii) Constant-link non-flat SU(2) stationary points on `L≥2` have action `≥2L⁴≥8192`; constant abelian flux has action `2L⁴(1−cos(2πk/L²))` (or anisotropic closed form) and never equals 2 (Niven); positive 2D U(1) torus critical actions with both sides `≥2` are `≥3`. (iv) On legal `L≥8`, a real action-2 saddle cannot lie in the enumerated constant/abelian/center sectors.

**OPEN.** General nonabelian noncentral real critical points, complex saddles, nonlinear H2 convolution collisions/accumulation at `t=2`, and exact finite-torus `2∈V_crit(L)` membership for legal `L≥8`.

**Toy benchmark (`PROVED`).** For the one-vertex constrained SU(2) `m`-gon `C_m`, `2∉V_m` for all `m≥2`; nearest positive critical value is `4` for `m=2,3,4` and `m(1−cos(2π/m))` for `m≥5`; `t_min(5)=3.454915`, `t_min(6)=3`, `t_min(7)=2.635571<c_*`, `t_min(10)=1.909830<2`. Thus cancellation of `t=2` in a constrained toy can simultaneously create singularities below `t=2`; it does not imply a larger Borel disk and does not transfer to the 4D legal torus.

---

## 4. Reproducibility and files

- `exact_ledger.py` → `exact_ledger.log`: exact Bessel-ratio expansion, area-16 distribution check, Borel log ledger, cumulative `−8372560/π`, budget arithmetic; all asserts pass.
- `c09_extras.py` → `c09_extras.log`: cube-face parity for `L=2,3,4`; exact `C_m` critical-value scan `m=2..10`; passes.
- `enum18.c`, `enum_first.c`, `cube_closure.c`: C support enumerators (memoized full DFS validated to area 14 `3845`; first-closure+ 3-cube closure reproduces full area-16 count `20413`). Raw area-18 enumeration was not completed; full `β¹⁸` is `OPEN`.
- Inherited/credited: report, report, report, report/091/319/323/326/414 exact-series/Borel/saddle results; all external status remains unchanged (no external 4D input). Actual 4D SU(2) Wilson theorem/mass gap: `OPEN`.

**Final labels:** exact series through cost 16: `PROVED`; area-16 distribution check: `PROVED`; full `β¹⁸`: `OPEN`; legal-torus central/constant/abelian exclusions: `PROVED` finite; general legal-torus `2∈V_crit`: `OPEN`; one-vertex `C_m` atypicality: `PROVED` toy; actual 4D SU(2) Wilson H2/mass gap: `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
