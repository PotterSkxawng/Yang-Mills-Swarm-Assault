# The SHARP_TIME consumer bridge: what sharp-time operator fields add to the 4D SU(2) Wilson mass-gap proof chain

## Summary

In the consumer dependency graph for the constructive 4D SU(2) Wilson proof chain, `SHARP_TIME` is an open input leaf whose only consumer rule is `E1_FRAME ∧ SHARP_TIME → WIGHTMAN_ALL` (all-field Wightman reconstruction). A sharp scope split applies: `SHARP_TIME = SHARP_TIME_OP ∧ CONTACT_EXT`, where `SHARP_TIME_OP` denotes individual sharp-time operator-valued fields on a common invariant domain containing the vacuum, and `CONTACT_EXT` denotes restriction across spatial-coincidence diagonals / contact reconstruction (the equal-time boundary/domain and test-function extension). Standard distributional Osterwalder-Schrader/Wightman reconstruction (operator-valued tempered distributions on `S(R^{4n})`) does not require `SHARP_TIME_OP`; the single-leaf rule is therefore a scope conflation if `WIGHTMAN_ALL` is read as standard distributional all-field Wightman reconstruction. Under the split, standard distributional all-field Wightman reconstruction with gap (`WIGHTMAN_STD`) is mandatory on `CONTACT_EXT` only (11-leaf shortest frontier) and does not use `SHARP_TIME_OP`; the stronger target with individual sharp-time operator fields (`WIGHTMAN_EXT`) requires both (12 leaves). Both sub-leaves remain open for actual 4D SU(2) Wilson.

Neither sub-leaf enters any minimal proof bundle for Smith's one-sided seed `E⁺`, the Wall-I mass-gap route, scalar O(4) covariance or scalar Wightman reconstruction, frame-level O(4) covariance, the Wall-II block-averaging gap route, `BP_loc`, or the `(H2)`/`(H1)` inputs. In the shortest all-field frontier the open leaves are five Osterwalder-Schrader/reading leaves, one `E`-supply root (including the explicit direct leaf `E_HYP` as well as `E_SEED`, `CB0`, `CB1`, `UPT`, or larger routes), `I2`, three frame leaves (`SD_FRAME`, `WARD_FRAME`, `AN_FRAME`) and `SHARP_TIME` - eleven leaves in total before splitting (`CONTACT_EXT` only) and twelve with `SHARP_TIME_OP`. The genuine open minimal missing lemma is the equal-time boundary/domain + contact-extension input (`CONTACT_EXT` / `ST-B`); separately, `SHARP_TIME_OP` fails for composite Wick powers in the free massive scalar `:φ²:` model class - a model-class counterexample only, not an actual-Wilson obstruction and not a reflection-positivity/OS violation - and remains open for actual 4D SU(2) Wilson.

No actual 4D SU(2) Wilson existence, all-field Wightman, sharp-time field, mass-gap or Clay theorem is proved or refuted here. Finite-graph logic, exact rational constants and model-class statements are labelled separately below.

## 1. What the leaf says and where the source stops

- **Consumer content and scope split.** `SHARP_TIME` denotes the input needed beyond frame-level Euclidean covariance `E1_FRAME`; it carries no numerical constant. It splits into two distinct conditions: `SHARP_TIME_OP` (individual sharp-time operator-valued fields on a common invariant domain containing the vacuum) and `CONTACT_EXT` (distributional restriction across spatial-coincidence diagonals / contact extension, i.e. the equal-time boundary/domain and test-function extension). Standard distributional all-field Wightman reconstruction does not require `SHARP_TIME_OP`, so the single-leaf rule is a scope conflation if `WIGHTMAN_ALL` means standard distributional Wightman reconstruction. Both sub-leaves are open for actual 4D SU(2) Wilson; the genuine open minimal missing lemma is `CONTACT_EXT` / `ST-B` (equal-time boundary hypothesis).
- **Smith's reconstruction boundary.** Smith's scalar-sector reconstruction theorem (Zenodo 24094979, §10) assumes the terminal-clustering hypothesis at some rate `m > 0` and reconstructs the scalar test-function algebra `D₀` on the scalar Hilbert space `H₀`. The time-smoothing limit in the same section gives equal-time Schwinger/Wightman values away from spatial coincidences, and explicitly disclaims "neither a restriction across spatial coincidences nor the existence of individual sharp-time operator fields."
- **Frame covariance is itself conditional.** Frame/non-scalar O(4) covariance needs additional inputs `(SD)` (two-frame insertions), `(W_{K,Q})` (Ward identity on one-frame-plus-scalar lists) and `(AN)` (annulus/clustering on those lists), recorded as `SD_FRAME`, `WARD_FRAME`, `AN_FRAME`.
- **Reflection positivity at sharp Euclidean time is already known** for finite-lattice Wilson measures (Osterwalder-Seiler; Lüscher): it gives the Osterwalder-Schrader Hilbert space, a positive self-adjoint transfer matrix, a simple vacuum and a positive finite-volume gap at each finite coupling. It does not produce individual sharp-time continuum operator fields; the obstacle is precisely restriction to the equal-time hypersurface and its spatial coincidence diagonals.

## 2. Consumer-position theorem (finite graph, PROVED)

The canonical shortest actual-Wilson consumer graph has 41 nodes (29 open leaves, one imported printed package `BAL_PRINT`, one constructible parameter node `UV_FEAS_ETA`, 10 derived heads), 16 hyperrules and 43 support edges; it is acyclic. Re-encoding the graph and enumerating inclusion-minimal proof bundles and minimal blocking cuts reproduces the published spectra exactly:

| Target | Minimal bundle sizes | Minimal cuts | `SHARP_TIME` role | Shortest open frontier |
|---|---|---:|---|---|
| `OS_BASE` | `[5]` | 5 | absent | `B5_READING, B6_READING, SMITH_4.5, SMITH_5-11, R47` |
| `E_PLUS` (six E-supply routes) | `[1,1,1,1,3,5]` | 15 | absent | `E_SEED` (or `CB0`, `CB1`, `UPT`) |
| `GAP_SEED` (OS + Smith `E` gap) | `[6,6,6,6,8,10]` | 20 | absent | `OS_BASE` five + `E_SEED` |
| `E1_SCALAR` (scalar O(4) covariance) | `[7,7,7,7,7,9,11]` | - | absent | `OS_BASE` five + one E root (including explicit `E_HYP`) + `I2`; statement: O(4) covariance on scalar `D₀`, not reconstruction |
| `WIGHTMAN_SCALAR` (scalar Wightman reconstruction + gap) | `[7,7,7,7,7,9,11]` | 21 | absent | `OS_BASE` five + one E root (including explicit `E_HYP`) + `I2`; statement: scalar Wightman axioms on `H₀` + gap (same spectrum as `E1_SCALAR`, distinct statement) |
| `E1_FRAME` | `[10,10,10,10,10,12,14]` | - | absent | scalar + `SD_FRAME, WARD_FRAME, AN_FRAME` |
| `GAP_H2` (Wall-II gap) | `[4]` | 4 | absent | `H1, H2_DIAG, DEF44_DIAG, REG_Z_AC` |
| `BRIDGE_H2` | `[11]` | 11 | absent | `OS_BASE` five + `GAP_H2` four + `FB, RB` |
| `WIGHTMAN_ALL` | `[11,11,11,11,11,13,15]` | 25 | **mandatory** | `OS_BASE` five + E leaf + `I2` + three frame leaves + `SHARP_TIME` |

`SHARP_TIME` has no premises, occurs in exactly one rule premise, and its only descendant is `WIGHTMAN_ALL`. Closing all 28 other open leaves still derives every target in the table except `WIGHTMAN_ALL`; closing all 29 leaves derives it; `SHARP_TIME` alone derives nothing. The minimum-size `WIGHTMAN_ALL` bundles (size 11) are obtained by pairing `SHARP_TIME` with any one-leaf E route (`E_HYP`, `E_SEED`, `CB0`, `CB1`, `UPT`); the polymer route gives size 13 and the O(4)/pinning route size 15.

**Corruption controls** on the evaluator: a misspelled `SHARP_TIME` leaf breaks closure; deleting `SHARP_TIME` from the rule premise makes `WIGHTMAN_ALL` derivable without it; a spurious edge `SHARP_TIME → E1_SCALAR` changes the ancestor set of `WIGHTMAN_SCALAR`; no target derives from the closed base nodes alone.

**Split graph (`SHARP_TIME = SHARP_TIME_OP ∧ CONTACT_EXT`).** Replacing the single leaf by its two sub-leaves gives an acyclic 43-node/17-rule graph: `WIGHTMAN_STD` (`E1_FRAME ∧ CONTACT_EXT → WIGHTMAN_STD`, standard distributional all-field Wightman + gap) has bundles `[11,11,11,11,11,13,15]` with `CONTACT_EXT` mandatory and `SHARP_TIME_OP` absent; `WIGHTMAN_EXT` (`E1_FRAME ∧ SHARP_TIME_OP ∧ CONTACT_EXT → WIGHTMAN_EXT`, adding individual sharp-time operator fields) has bundles `[12,12,12,12,12,14,16]` with both sub-leaves mandatory; all eight other targets have unchanged bundles containing neither sub-leaf. Deleting `CONTACT_EXT` from the standard rule makes `WIGHTMAN_STD` derivable without it (corruption control detected).

In coarser legacy graphs the unique existence bundle has 8 leaves (`BALABAN_B1_B3, R47, I2_STRESS, E_WILSON, AN_FRAME, SD_FRAME, WARD_FRAME, SHARP_TIME`). There, `CLAY_SU2` collapses to that single bundle only because `E_WILSON` already supplies the Wall-I gap; `SHARP_TIME` sits on the existence/all-field Wightman side, and none of the seven Wall-II/E gap bundles contains it. Opening `SHARP_TIME` alone blocks all-field existence but not the gap predicate.

A note on errata folded into this card: `E1_SCALAR` and `WIGHTMAN_SCALAR` are distinct statements even though they share a bundle spectrum; `E_HYP` is explicitly listed as a direct open-leaf E root for the Wightman/E1 targets (it is not a `GAP_SEED` premise, which consumes `E_PLUS` only); `BP_loc` is a quoted external implication, not a node of the canonical 41-node graph; and the `:φ²:` sharp-time witness is model-class only.

## 3. What the mass gap and `H2` actually need - exact constants

### 3.1 Smith `E` and the Wall-I gap (no `SHARP_TIME`)

- One-sided seed: `D_N(h; ℓ₀) ≤ 2/137` eventually, `D* = 2/137`.
- Printed constants: `C* = 1708/25`, `q* = C* D* = 3416/3425 < 1`, `1 − q* = 9/3425`, `log(3425/3416) ∈ (0.002631195, 0.002631196)`.
- Exact-envelope improvement: `C_exp ∈ (680041/10000, 6800419/100000)`, `q_exp = (2/137) C_exp < 1`, `1 − q_exp > 0.007237`, hence `−log q_exp > (1−q_exp) + (1−q_exp)²/2 > 363/50000 = 0.00726`; gap `> 363/(50000 ℓ₀)` (improvement factor `242/155` over `93/20000`).
- Rational-majorant and fallback: `C_opt ∈ (681822091741/10¹⁰, 681822091742/10¹⁰)`, gap `> 93/(20000 ℓ₀)`; `C_new = 426149/6250`, `q_new = 426149/428125`, `1 − q_new = 1976/428125 > 23/5000`, gap `> 23/(5000 ℓ₀)`.
- Wall-I dyadic certificate: `δ₁₀^max = (25/1708)(3416/3425)^1024 > 1/8192 > δ₁₁^max = (25/1708)(3416/3425)^2048`; `MAC(2)`: `512/35072 = 2/137`, `1/35072 < 1/8192`.
- Constructible parameter node `UV_FEAS_ETA`: `R1(1/7) = (1+1/7)² − 1 = 15/49`, `R2(1/7) = 1 − (1+1/7)⁻² = 15/64`.

Shortest OS + gap frontier: `OS_BASE` five leaves plus one `E_PLUS` route root (`E_SEED`, `CB0`, `CB1`, `UPT`; or the 3-leaf polymer package, 5-leaf O(4)/pinning package) - 6 leaves. `E_HYP` is not a `GAP_SEED` premise (it enters the Wightman/E1 targets below).

### 3.2 Wall-II `H2` / `H1` / `BP_loc` route (no `SHARP_TIME`, no `E`)

Quoted One-Cube implication (Cor. 102, Thm. 84, Cor. 166; constants cited, not re-proved): `(H1)` gives `BP(n₀, 1/2)`; `(H1)` plus `(H2)_diag` with uniform `C_A < ∞`, `Γ < ∞` gives `BP(n_k, ϖ)` and `BP_loc`, with

- `ϖ = min(1/2, 1/C_A)/Γ ≤ 1/2`, equality iff `C_A ≤ 2` and `Γ = 1`;
- improved gap constant `m_*^imp = ϖ/(16 e² ℓ) ≤ 1/(32 e² ℓ) < 1/(236 ℓ)`;
- older constant `m_* = 16 ϖ/(625 e² ℓ) ≤ 8/(625 e² ℓ) < 1/(100 ℓ)`;
- ratio `m_*^imp/m_* = 625/256 = 2.44140625`, `(625/256)(16/625) = 1/16`;
- exact `e ∈ (2.718, 2.719)`.

Open frontier: `GAP_H2 = {H1, H2_DIAG, DEF44_DIAG, REG_Z_AC}` (4 leaves; `H1` drops only inside the quoted Cor. 166 tower range); `BP_loc` is a quoted external One-Cube intermediate with hypotheses `{H1, H2_DIAG}`, not a node of the canonical 41-node graph; `BRIDGE_H2 = OS_BASE ∪ GAP_H2 ∪ {FB, RB}` (11 leaves). There is no accepted graph edge `E ⇒ (H2)` or `(H2) ⇒ E`; model-class separators give `(H2)` and `BP_loc` with `D = 45 ln 2 > 30 > 2/137`, a reflection-positive two-sector model with `D = 15 ln 2`, and an inert-multiplicity budget `15·(128/137) − 14 = 2/137`; conversely a constrained forward separator satisfies `E`, `(H1)` and reflection positivity with a vanishing top-step fibre Dirichlet energy.

### 3.3 The shortest chains

- OS + Wall-I mass gap: **6 open leaves** (`OS_BASE` five + one `E_PLUS` route root; larger routes give bundles of size 8 or 10).
- Scalar O(4) covariance (`E1_SCALAR`): **7** (the above + `I2`; one E root may be the explicit direct open leaf `E_HYP`).
- Scalar Wightman + gap (`WIGHTMAN_SCALAR`): **7** (same bundle spectrum as `E1_SCALAR`, distinct statement adding scalar Wightman reconstruction on `H₀`).
- Frame E1: **10** (add three frame leaves).
- All-field Wightman + gap: **11** (add `SHARP_TIME`; split: standard distributional `WIGHTMAN_STD` 11 with `CONTACT_EXT` only, extended `WIGHTMAN_EXT` 12 with `CONTACT_EXT` + `SHARP_TIME_OP`).
- OS-independent Wall-II gap: **4** (`GAP_H2`).
- Existence + Wall-II gap bridge: **11** (`BRIDGE_H2`).

Thus neither `SHARP_TIME_OP` nor `CONTACT_EXT` is a hypothesis of any mass-gap conclusion; they enter only the all-field Wightman contract, where `CONTACT_EXT` adds one leaf beyond frame E1 for standard distributional reconstruction and `SHARP_TIME_OP` adds one more for the strong sharp-time version.

## 4. Reflection positivity / strong-coupling LSI seed (context only; not a premise of any bundle)

The constants in this section are ambient context/seed only: they are not hypotheses of any minimal bundle in this card, and the fixed-lattice strong-coupling inequality below cannot bridge to the weak-coupling continuum `SHARP_TIME`.

For the actual finite-torus 4D SU(2) Wilson action with unit-sphere metric (`Ric = 2`), the Hessian of the action satisfies `Hess S ≤ 4d = 16`; the bound is attained at an explicit checkerboard configuration on `L = 4` (`Hess S[Y,Y] = 16·1024 = 16384`, `|H_G|² = 1024`, `Ric = 2048`), where the termwise Bakry-Émery curvature bound is `(3 − 16β)·1024`; it vanishes at `β = 3/16` and is negative for `β > 3/16`. The resulting gauge-invariant log-Sobolev inequality holds for `β < 3/16` with `ρ = 2 + 4/d − 4dβ` (4D: `ρ = 3 − 16β`), thresholds `1/2, 5/18, 3/16` in `d = 2, 3, 4`. Its Wilson-loop consequence is only `Var(f) ≤ ℓ/(ℓ + ρ)`, which at `β = 0` reads `ℓ/(ℓ + 3)` (`4/7` for a plaquette, rising to `1` as `ℓ → ∞`). It gives no area law, exponential clustering, mass-gap lower bound, or weak-coupling/continuum input. Reflection positivity alone is compatible with gapless theories: the free massless lattice Maxwell field is reflection positive with minimal photon energy `ω_L = 2 asinh(sin(π/L)) → 0`.

## 5. Missing lemma and model-class obstruction

**Scope split.** `SHARP_TIME = SHARP_TIME_OP ∧ CONTACT_EXT`, with both sub-leaves open for actual 4D SU(2) Wilson. Standard distributional Osterwalder-Schrader/Wightman reconstruction on `S(R^{4n})` does not require `SHARP_TIME_OP`.

**Genuine open minimal missing lemma: `CONTACT_EXT` / `ST-B`.** From the `E1_FRAME` hypotheses (`OS_BASE + E_HYP + I2 + SD_FRAME + WARD_FRAME + AN_FRAME`) construct the equal-time boundary/domain estimate and test-function/contact extension across spatial coincidence diagonals for all fields in the continuum dictionary, uniformly along the exact-shooting continuum family (one subsequence and one cutoff-independent domain), matching the Osterwalder-Schrader-reconstructed time-smeared Wightman distributions away from coincidences. A sufficient source-level extra hypothesis is an equal-time extension across spatial coincidences together with a time-restriction/domain estimate. No numerical constant is attached. Proving `CONTACT_EXT` from `E1_FRAME` reduces the standard distributional all-field frontier from 11 to 10 leaves plus `CONTACT_EXT` (11); proving `SHARP_TIME_OP` in addition reduces the extended frontier to the same 11.

**Separate sub-leaf `SHARP_TIME_OP` (open for actual Wilson; model-class obstruction only).** In the massive free 4D scalar theory - which satisfies the Osterwalder-Schrader/Wightman axioms, O(4) covariance, exponential clustering, unique vacuum and a gap - the composite field `:φ²:` has no sharp-time operator field on a domain containing the vacuum. The squared Fock norm of `:φ²:(δ₀⊗g)Ω` reduces to `C ∫ d³P |ĝ(P)|² ∫ d³K/(ω_p ω_q)`; on `|P| ≤ 1/2, |K| ≤ R`, `ω_p, ω_q ≤ m + 1/4 + R`, so the inner integral is at least

`(4π/3) R³/(m + R + 1/4)² ≥ (π/3) R → ∞`,

using the exact factorization `4R³ − R(R + c)² = R(R − c)(3R + c) ≥ 0` for `R ≥ c = m + 1/4`. Hence `:φ²:(0,g)Ω` is not in Fock space. Independently, the distribution `S₂ = Σ_μ ∂_μ² δ⁴` has no sharp-time restriction. This refutes derivation of individual sharp-time composite operator fields from scalar Osterwalder-Schrader/Wightman, E1, E4 and unique-vacuum data - **in the free-scalar model class only**; it is not an actual-Wilson obstruction, not a reflection-positivity/OS violation, and it does not certify the frame inputs `SD_FRAME`/`WARD_FRAME`/`AN_FRAME` for the free-scalar witness. Whether a model realizing the full frame-level `E1_FRAME` package can fail sharp-time coincidence remains open.

## 6. Verification and scope

An exact pure-standard-library Python certificate accompanies this card: it re-encodes the canonical 41-node graph, its scope-split variant (43 nodes, 17 rules: `WIGHTMAN_STD` with `CONTACT_EXT`, `WIGHTMAN_EXT` with `CONTACT_EXT` + `SHARP_TIME_OP`), and legacy/statement-locked variants, computes all minimal proof bundles and minimal cuts, checks sufficiency, deletion-minimality, blocking and irredundancy, runs corruption controls, and verifies every rational constant and inequality listed above using `fractions.Fraction` (exact rational `atanh`/Taylor brackets for `log(3425/3416)`, `e` and `ln 2`; exact big-integer comparisons for the dyadic certificates; 36 rational samples plus exact polynomial identities for the sharp-time factorization). All 170 checks pass with zero failures. The certificate is deterministic and reads only the cited source texts.

**Errata folded into this card.** (i) `E1_SCALAR` (scalar O(4) covariance) and `WIGHTMAN_SCALAR` (scalar Wightman reconstruction + gap) are distinct statements even though they share a bundle spectrum; (ii) `E_HYP` is explicitly listed as a direct open-leaf E root for the Wightman/E1 targets, and is not a `GAP_SEED` premise; (iii) `BP_loc` is a quoted external implication, not a canonical graph node; (iv) `SHARP_TIME` is split into `SHARP_TIME_OP` and `CONTACT_EXT`; (v) the `:φ²:` sharp-time witness is model-class only; (vi) the massless-E4 rational witness `1/2323240 > 6/13997521` (m=1, N=241) belongs to the separate massless-free-field E4 lemma and is not the sharp-time `:φ²:` certificate - the correct sharp-time certificate is `4R³−R(R+c)² = R(R−c)(3R+c) ≥ 0` for `R ≥ c = m+1/4`; (vii) per-target constant sheet: `OS_BASE` carries no constants at all (hence no Smith-E dyadic constants; the constructible parameter thresholds `R1(1/7)=15/49`, `R2(1/7)=15/64` are not gap constants of OS_BASE), `GAP_H2`, `BRIDGE_H2` and quoted `BP_loc` carry Wall-II constants only (`varpi`, `m_*^imp`, `m_*`, `625/256`, `e` bracket), and `E⁺`, `GAP_SEED`, scalar/frame/all-field Wightman rows keep the Smith-E dyadic constants; (viii) the reflection-positivity/strong-coupling LSI constants above are marked context/seed only, not a premise of any bundle.

**Labels.** Finite-graph consumer position, split-graph results and exact constant sheet: PROVED. Consumer statements on named open leaves: PROVED-CONDITIONAL. Non-derivability of individual sharp-time composite fields from scalar OS/Wightman+E1+E4+unique-vacuum data: PROVED in the free-scalar model class only (not an actual-Wilson obstruction, not an RP/OS violation). Every actual 4D SU(2) Wilson leaf (`SHARP_TIME`, `SHARP_TIME_OP`, `CONTACT_EXT`, `E_HYP`/`E_SEED`, `I2`, frame leaves, `H1`, `H2_DIAG`, `DEF44_DIAG`, `REG_Z_AC`, `FB`, `RB`, existence, all-field Wightman reconstruction, mass gap, Clay): OPEN.

**Credits.** A. T. Smith, Zenodo 24094979 (CC-BY-4.0, unrefereed); T. Balaban, Comm. Math. Phys. 85-122 (1984-1989); Osterwalder-Seiler and Lüscher (lattice Wilson reflection positivity and transfer matrix); One Cube, Hexagon 2610.00341v7 (quoted constants); B. Yates, Zenodo 25556022 (CC-BY-4.0, unrefereed; strong-coupling LSI audited). No unlicensed material copied.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
