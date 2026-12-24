# Independent adjudication of the even-spin gap in the exact coarse-Wilson series and top-five attack map

**Scope.** All statements below are exact finite strong-coupling character/spin-network algebra for the one-step coarse-plaquette activity `E_c1`, or explicit open problems. No actual four-dimensional SU(2) Wilson existence, mass-gap, or `H2` theorem is claimed.

## Result card

- **Certified counterexample to the restricted support formula.** The mainline connected-support expansion sums only over face sets `S` with mod-2 boundary `∂S=B0`. A valid connected network exists with eight spin-1/2 faces `O` (`∂O=B0`, area 8) and one spin-1 face `Q` attached along four links of `O`; because `∂Q≠0`, `O∪Q` is omitted. On area-8 supports there are exactly 16 such cost-10 configurations. Each has exact amplitude `1/128` by two independent evaluators (oriented-epsilon DSU and Gram projector), summing to `1/8`; the omitted `β^10` term is `+(1/8) ρ_{1/2}^{8} ρ_1`, i.e. `+1/16384`.
- **Corrected rational coefficients.** Old mainline vs corrected connected-universe values:
  - `β^10: 509/1105920 → 1153/2211840`
  - `β^12: -165277/849346560 → -185797/849346560`
  - `β^14: 1515833/11890851840 → 1692667/11890851840`
  - `β^16: -3427667/11415217766400 → +51396613/11415217766400`
  - cost≤16 `β^18: -2733896513/136982613196800 → -3455397773/136982613196800`
  - Borel leading-log numerator `K` at cost≤16: `8,372,560 → 10,477,264` (missing `2,104,704`).
- **Open boundary.** Missing cost-18 even-spin insertions were not enumerated; full `β^18`, `β^20`/area-20, all-order Borel cancellation, physical legal-torus `t=2`, and all actual-Wilson targets remain open. The old cost≤18 Borel jet `(-32,035,216, -1,531,579,704, -17,612,915,901)/π` is an old-universe value until recomputed.
- **Checks.** Independent `Fraction` arithmetic and exact evaluator replay: 28 checks passed, 0 failed.

## Opening map

| Topic | Established / opening | Credits |
|---|---|---|
| Series and supports | Area-18 census: 122,029 supports, 1,764 area-18 orbits, `A18=41081/16384`, 128 nonorientable Möbius bands of amplitude `-1/262144`; old-universe `β^18=-5694677477/547930452787200`; cost-20 mixed families `C=35/216 ρ_{1/2}^8ρ_1^6`, `D=27/1024 ρ_{1/2}^{17}ρ_{3/2}`; partial `β^20=57453578057/21917218111488000+A20/2^20` | area-18 enumeration/amplitude reports (Dec 2026); cost-20 mixed-spin report and independent audit (Dec 2026) |
| Even-spin omission | Cost-10 `+(1/8)ρ_{1/2}^8ρ_1`; corrected cost≤16 series and `K=10,477,264`; disconnected closed odd components and cost-18 insertions open | even-spin omission audit; independently confirmed here |
| Borel and Stokes | Cost≤16 jet `(-8,372,560,-360,278,232)/π`; old-universe cost≤18 jet `(-32,035,216,-1,531,579,704,-17,612,915,901)/π` and Stokes ratio `191,447,463/8,008,004`; positive-coefficient sign theorem; hypergeometric Borel zeros and convolutional closure | cost-16 Borel-jet report; cost-18 jet cavalry report; sign-theorem and Borel-zero reports |
| Legal torus `t=2` | Atypical values infinity are all complex numbers on every legal torus; level sets are unbounded at every value; real `{0,π}` minimum action 12; 2D U(1) excluded; nonlegal `(2,2,1,1)` lift 128; anisotropic-shape flux can straddle 2: `(79,8,8,8)` gives `1.9988907565<2<c_*`, `(37,17,8,8)` gives `2.0084242585>2`; physical non-`{0,π}`/complex `A_C=2` open | atypical-value/unbounded-level-set reports; legal-torus audit and flux-erratum reports |
| Area 20 and signs | Area-20 all-half sum `A20` uncomputed; sign thresholds `A20>-412709/524288` for cost≤20 leading-log negativity and `A20>0` for positive aggregate coefficient; closed-support lattice negativity open | cost-20 mixed-spin report/audit; negative-support report |
| External handoff | No new four-dimensional weak-coupling/series/Borel input; external additions are lower-dimensional, Lean/formal, finite-group, or certified SU(3) plaquette work and do not decide `E_c1`, legal-torus `A_C=2`, or actual-Wilson `H2`; cited sources keep their licences and no material is copied | external research handoff snapshot (Dec 2026) |

## Top-five concrete attack list

1. **Complete corrected `E_c1` through cost 20 (series/support ledger).** Exploit the nine known missing monomials (cost≤16), the residual disconnected odd-component caveat, and missing cost-18 insertions. Extend the exact frontier search to all connected odd supports plus even-face insertions at cost≤20, evaluate with two independent exact evaluators, and recompute `β^18` and `β^20`. Kill test: any valid omitted configuration or amplitude mismatch; a corrected sign change.
2. **Recompute the cost≤18 Borel-Stokes jet on the corrected universe.** Apply the exact product-rule jet to the corrected monomial list; recheck `Q0,Q1,Q2<0`, large-`β` data, descendants, lateral jump, and the positive-coefficient theorem. Kill test: corrected aggregate coefficient negative at a leading odd-face monomial or a `Q_N` sign/cancellation. Do not certify old `-32,035,216/π` as full `E_c1`.
3. **Finish area-20 `A20` and negative-support/orbit census.** Resume canonical area-20 enumeration/evaluation, classify nonorientable supports, compute `A20`, and test `A20>-412709/524288` and `A20>0`; check whether even-spin insertions create new mixed families at cost 18/20. Kill test: certified `A20≤-412709/524288` flips the cost≤20 leading log; `A20<0` kills positive-coefficient extension.
4. **Decide physical legal-torus `A_C=2`.** Atypical-infinity and unbounded-level-set routes cannot exclude 2, so work on the unitary slice/physical critical set: exact algebraic or interval elimination on the cubic `L=8` one-site constant-link action `A_1=1/2048` and symmetry-reduced sectors, small-action rigidity for non-`{0,π}` real critical points, anisotropic flux-shape tests, and convolution-collision rules. Kill test: explicit physical critical point `A_C=2` on legal `L≥8`; certified exclusion plus rigidity closes the finite-critical sector.
5. **Gate downstream `H2`/O4c/bridge constants and public tables on the corrected series.** Freeze old `-8,372,560/π`, `-32,035,216/π`, and old cost≤18 jet/descendant constants; recompute conditional transfer constants and sign statements from attacks 1-2; propagate errata to public tables and require every claim to distinguish restricted-universe vs full `E_c1` and finite algebra vs actual Wilson. Kill test: any consumer statement citing old constants as full `E_c1` without qualifier, or any toy/bridge result promoted to actual Wilson `H2`.

## Reproducibility and no-overclaim

The check script recomputes Bessel-ratio series in exact rational arithmetic, derives old/missing/corrected coefficients and Borel numerators, independently scans all area-8/even-face cost-10 configurations, and evaluates them with two separate exact evaluators. Read-only inputs are the certified area-8 support list and an independent exact spin-network evaluator. No shared files were edited; all actual four-dimensional SU(2) Wilson targets remain open.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
