# Sharp-time fields in the distributional reconstruction chain: redundancy of the sharp-time leaf and exact model-class obstruction

**Scope.** This report audits the role of sharp-time operator fields and spatial-coincidence contacts in the Osterwalder-Schrader/Wightman reconstruction of Yang-Mills-type Euclidean field theories. It adopts the scope split `SHARP_TIME = SHARP_TIME_OP ∧ CONTACT_EXT`: `SHARP_TIME_OP` denotes individual sharp-time operator-valued fields on a common invariant domain containing the vacuum, and `CONTACT_EXT` denotes restriction across spatial-coincidence diagonals / contact reconstruction. Both sub-leaves remain **OPEN** for the actual four-dimensional SU(2) Wilson construction; no actual-Wilson proof or obstruction is claimed. The report supplies a distributional reconstruction transfer theorem, an exact free-scalar model-class counterexample to `SHARP_TIME_OP`, a conditional short-distance kernel observation for the curvature density of the Wilson construction (not an actual-Wilson obstruction), and an exact recomputation of the affected proof-chain frontiers. It proves no new unconditional 4D SU(2) Wilson existence, Wightman, mass-gap, or Clay theorem; all actual-Wilson analytic inputs remain **OPEN**, and no model-class, finite, or conditional statement is promoted to an actual-Wilson theorem.

## 1. Bottom line

1. **Smith's reconstruction theorem is distributional and never uses sharp-time operator fields.** The proof invokes the Osterwalder-Schrader reconstruction theorem for finitely many tensor fields with hypotheses `(E0')`, `(E2)`, `(E3)` and Euclidean covariance `(E1)` on test functions vanishing to every order on coincidence diagonals. The only occurrence of “sharp” in the reconstruction section is the concluding disclaimer: *“This proves neither a restriction across spatial coincidences nor the existence of individual sharp-time operator fields.”* No sharp-time hypothesis appears in the proof.
2. **The sharp-time leaf in the accepted proof graph is over-coupled for the Wightman axioms.** `(E0')`, reflection positivity `(E2)`, symmetry `(E3)`, translations and hypercubic `B_4` covariance are unconditional for all fields of the dictionary; applying the same Osterwalder-Schrader theorem to any dictionary satisfying `(E1)` on non-coincident tests yields the Wightman axioms for all fields as operator-valued tempered distributions, without sharp-time operator fields. The only residual missing input beyond the frame package is a distributional covariance statement on the remaining field lists, not a sharp-time operator field.
3. **The strong `SHARP_TIME_OP` reading fails already in the massive free scalar model.** The elementary field `φ` has a well-defined sharp-time smeared field with finite Fock norm `≤ ||ĝ||²/(16π³ m)`. The normal-ordered square `:φ²:` is a legitimate 4D tempered distribution and a Wightman field of the free scalar theory; what fails is its sharp-time restriction: `||:φ²:(0,g)Ω||² ≥ 3R ||ĝ||²/(128π^5) → ∞`, using the exact identity `4R³ − R(R+c)² = R(R−c)(3R+c) ≥ 0` for `R ≥ c = m + 1/4`. In general, a generalized free scalar of dimension `Δ` has an integrable equal-time kernel iff `Δ < 3/2` (logarithmic at `3/2`, power divergence above).
4. **Conditional scalar-sector kernel observation (not an actual-Wilson obstruction).** Smith's scalar short-distance law gives the curvature density `O_s` an equal-time kernel behaving as `|x−y|^{-8}/[c_G log(1/|x−y|)+h]^2`. In three spatial dimensions the radial exponent is `−6` (with a logarithmic damping that still leaves `≥ r^{-29/5}/100`), so its smeared equal-time two-point form diverges at least as `ε^{-24/5}/480`. This is a conditional observation on the printed scalar-sector short-distance law, not an actual-Wilson obstruction or theorem; the genuine open minimal missing input is the equal-time boundary/domain plus contact-extension problem (`CONTACT_EXT`), not a routine Wightman axiom. Both actual-Wilson sub-leaves remain **OPEN**.
5. **Exact proof-chain repair.** Dropping the sharp-time leaf from the all-field reconstruction rule changes the canonical all-field Wightman bundles from sizes `[11,11,11,11,11,13,15]` and `25` cuts to `[10,10,10,10,10,12,14]` and `24` cuts (shortest bundle `11 → 10` leaves). The coarse existence/Clay bundle drops from `8` to `7` leaves/cuts (`CLAY_ALL_G`: `9 → 8`; `BAL`-accepted convention `7→6`, `8→7`). Numerical gap routes, scalar Wightman bundles, and all constants are unchanged. If the all-field dictionary exceeds the frame-plus-scalar sector, the sharp-time leaf is replaced one-for-one by a covariance leaf, keeping bundle sizes `[11,11,11,11,11,13,15]` with `25` cuts.
6. **No explicit reflection-positivity/OS violation exists or is claimed.** Reflection positivity `(E2)` is a theorem for the Schwinger family, and cutoff lattice reflection positivity is cited from the established continuum-Schwinger/lattice-structure results. The decisive result is the distributional reconstruction bridge together with the model-class obstruction to its strong sharp-time strengthening.

## 2. Source-locked reconstruction audit

In the reconstruction section (`sec10.tex`):

- Theorem `s10:reconstruction-thm` (statement lines 446-471) assumes Hypothesis 10.16 with a rate `m > 0` and produces, for each field `O` in the scalar sector `D_0`, an operator-valued tempered distribution on a common dense invariant domain containing the vacuum, satisfying the Wightman axioms; the Wightman functions are the analytic continuations of the Schwinger distributions.
- The proof (lines 473-584) says the Schwinger distributions satisfy temperedness and linear growth `(E0')`, Euclidean covariance on test functions vanishing to all orders at coincident points, reflection positivity `(E2)` and symmetry `(E3)` - “the hypotheses of the reconstruction theorem of Osterwalder and Schrader in its form for finitely many tensor fields” - and builds the reconstructed Hilbert space as the completion for the reflected form of time-ordered positive-time tests.
- The final paragraph proves equal-time Wightman values away from spatial coincidences via a time-smoothing limit and states: “This proves neither a restriction across spatial coincidences nor the existence of individual sharp-time operator fields.” The word “sharp” occurs exactly once in the whole section, at that disclaimer.
- The Osterwalder-Schrader axioms proposition proves `(E0')`, `(E2)`, `(E3)`, translations and `B_4` covariance for the full field dictionary unconditionally. Euclidean covariance `(E1)` is proved for the scalar sector under Hypothesis 10.16, and for lists with one frame insertion plus scalars under the frame inputs (two-frame Schwinger-Dyson control, Ward identity on frame lists, annulus/analyticity).

## 3. Distributional transfer theorem

Let `E` be a dictionary of tensor fields with finite-dimensional `O(4)` tensor laws, and let `{S_n}` satisfy `(E0')`, `(E2)`, `(E3)`, translations, `B_4` covariance and `(E1)` on all-coincidence-vanishing test functions `S_{n,≠}` for every finite list. Then the Osterwalder-Schrader reconstruction theorem for finitely many tensor fields yields a Hilbert space with vacuum, a unitary representation of the universal cover of the restricted Poincaré group, and for every field an operator-valued tempered distribution on a common dense invariant domain satisfying the Wightman axioms; vacuum uniqueness follows if the Hamiltonian kernel is `CΩ`, as supplied by Hypothesis 10.16/mass gap. No sharp-time operator fields or spatial-coincidence restrictions are used.

In Smith's architecture the `(E1)` requirement is already supplied on the scalar sector (under Hypothesis 10.16 via `I2`/Ward) and on the frame-plus-scalar sector by the three frame inputs. If the all-field dictionary contains further lists, the exact residual hypothesis is `E1_DER`: covariance on `S_{n,≠}` for those lists. It replaces the sharp-time leaf one-for-one and is strictly distributional.

## 4. Exact sharp-time obstruction in the free scalar model

For the massive free scalar in four dimensions with mass `m > 0`:

- **Elementary field succeeds.** `||φ(0,g)Ω||² = ∫ |ĝ(p)|²/((2π)^3 2ω_p) d³p ≤ ||ĝ||²/(16π³ m) < ∞`. Its equal-time kernel `|x−y|^{-2}` is integrable in three spatial dimensions.
- **Composite `:φ²:` is a 4D tempered Wightman field whose sharp-time restriction diverges.** Its formal sharp-time norm is `(1/(2(2π)^6)) ∫ d³P |ĝ(P)|² I(P)` with `I(P)=∫ d³K/(ω_{P/2+K}ω_{P/2−K})`. On `|P|≤1/2`, `|K|≤R`: `ω_{P/2±K} ≤ R + c` with `c = m + 1/4`, so `I(P) ≥ 4πR³/(3(R+c)²) ≥ (π/3)R ≥ R` for all `R ≥ c`, by `4R³ − R(R+c)² = R(R−c)(3R+c) ≥ 0`. Hence `I(P) = +∞` for every `P` and `||:φ²:(0,g)Ω||² ≥ 3R ||ĝ||²/(128π^5) → ∞`. The finite two-particle symmetry factor `norm² = 2Σ|B_ij|²` is exact-rational checked. The equal-time two-point kernel is `1/(8π^4|x−y|^4)`, whose radial exponent in `R^3` is `−2 < −1`. This is a failure of the sharp-time restriction / `SHARP_TIME_OP`, not of the 4D distributional Wightman-field property.
- **Dimension threshold.** For a generalized free scalar of dimension `Δ`, the equal-time kernel scales as `|x|^{-2Δ}`; `∫_0^ε r^{2−2Δ} dr` is finite iff `Δ < 3/2`, logarithmic at `Δ = 3/2`, power-divergent for `Δ > 3/2`. Thus `φ` (`Δ=1`) is allowed, `:φ²:` (`Δ=2`) is not.

## 5. Conditional scalar-sector kernel observation for the curvature density

The scalar short-distance law of the Wilson construction gives
`S(O_s(f_{1,r}); O_s(f_{2,r})) = ḡ(r)^4 r^{-8} [ (3 dim g/π^4) ∫∫ f_1(x)f_2(y)/|x−y|^8 dx dy + o(1) ]`, `ḡ(r)^{-2} = c_G log(1/r)+h`.
Thus the equal-time two-point kernel behaves as `c_0 |x−y|^{-8}/[c_G log(1/|x−y|)+h]^2`. Using `log(1/r) ≤ 10 r^{-1/10}` for `0<r<1`, the radial integrand is at least `r^{-29/5}/100`, and the smeared equal-time two-point form diverges at least as `ε^{-24/5}/480 → ∞`. This is a conditional scalar-sector kernel observation on the printed short-distance law; it is not an actual-Wilson obstruction or theorem. The distributional Wightman theory is the appropriate reconstruction statement and only gives equal-time values away from spatial coincidences; `SHARP_TIME_OP` and `CONTACT_EXT` remain **OPEN** for actual Wilson, and all actual-Wilson analytic inputs remain **OPEN**.

## 6. Exact proof-chain recomputation

A complete finite hypergraph recomputation reproduces the published baseline bundles and cuts for the canonical graph (`OS_BASE`, `GAP_H2`, `GAP_SEED`, `BRIDGE_H2`, `WIGHTMAN_SCALAR`, `WIGHTMAN_ALL`) and for the coarse existence/Clay graph. Replacing the all-field Wightman rule by the distributional rule gives:

| Variant | All-field Wightman bundles | Cuts | Sharp-time leaf |
|---|---|---|---|
| Original `{E1_FRAME, SHARP_TIME}` | 7, `[11,11,11,11,11,13,15]` | 25 | required |
| Drop sharp-time leaf `{E1_FRAME}` | 7, `[10,10,10,10,10,12,14]` | 24 | absent |
| Replace by covariance leaf `{E1_FRAME, E1_DER}` | 7, `[11,11,11,11,11,13,15]` | 25 | absent; `E1_DER` present |

Coarse existence/`CLAY_SU2` bundle goes from `8` leaves/`8` cuts to `7`/`7` (`CLAY_ALL_G` `9→8`; `BAL`-accepted `7→6`, `8→7`). The numerical gap, scalar Wightman, and bridge targets are unchanged. All bundles are rechecked for sufficiency and deletion-minimality and all cuts for blocking and irredundancy; corruption controls (restoring the sharp-time leaf, OR-adding the old rule, deleting `I2`, wrong factorization coefficient, wrong Fock factor) behave as expected.

## 7. Reproduction and scope

A deterministic pure-standard-library checker verifies every source anchor, exact rational Fock/factorization identity, integral-exponent classification, and finite-graph bundle/cut computation, with **56 checks passing and zero failures**. No unconditional actual-Wilson theorem or actual-Wilson obstruction is claimed; under the scope split `SHARP_TIME = SHARP_TIME_OP ∧ CONTACT_EXT`, both actual-Wilson sub-leaves remain **OPEN**, and all actual-Wilson analytic inputs remain **OPEN**.

**Credits.** Smith, Yang-Mills mass gap preprint TeX (sections `sec01.tex`, `sec10.tex`), internal source only as read-only text; Osterwalder-Schrader reconstruction theorem and Glimm-Jaffe Chapter 6 standard references; no unlicensed material copied.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
