# The Remark 4.7 reading of Balaban’s `(B4)` estimate: consumer theorem cards, exact thresholds, and scope lock

**Scope:** actual 4D SU(2) Wilson UV-OS / constructive existence chain - source-locked re-derivation and class-scope algebra for the `R47` leaf (Smith, *Construction of four-dimensional quantum Yang-Mills theory…*, Zenodo 24094979, DOI 10.5281/zenodo.24094979, CC-BY-4.0; Balaban, Comm. Math. Phys. **109** (1987) 249-301 and **122** (1989) 355-392, Project Euclid open-access page images). **No actual-Wilson leaf is closed; no 4D SU(2) Wilson existence, UV-OS continuum, Wightman, mass-gap, or Clay claim is made.**

## 1. What R47 is

In Smith’s deposited source (`sec03.tex`), `(B4)` (“Large fields”, lines 213-228) literally assumes Balaban’s two-sided bound `(0.31)` at every step. Remark 4.7 (`s03:rem:B4coupling`, lines 558-598) records a **reading** of Balaban’s proofs that replaces `(0.31)` with five coupling-sequence properties:

1. the comparisons `(2.6)` for every pair of steps `0 ≤ m < n`;
2. the summation inequality `∑_{j≤n} g_j^{κ_*} ≤ θ_B g_n^{κ_*−6}`;
3. the upper half of `(0.31)` at every step;
4. the lower half of `(0.31)` on every window of length `m ≥ n_0 := ceil(8E/A_L)`;
5. the envelope `g_k ≤ γ_k := (γ^{-2} + ½ c_G (N−k) log L)^{-1/2}` at every step.

Remark 4.7 states explicitly that this is “a reading of the proofs … and not a printed statement”, and that the literal lower half on the last `n_0` steps (`u_k − u_N ≥ c(N−k) log L`) “would require the last increments to be positive, and the band … does not give this.”

The page image of Balaban’s RG1 p. 259 agrees that `(0.31)` is `u_K + β(K−k) log L ≤ u_k ≤ u_K + β'(K−k) log L` with **existential** `0 < β ≤ β'` (no numerical lower bound on `β`), and that the proof of RG1 Theorem 2 was deferred and (per LF2 p. 355, 1989) remains unpublished. Thus the printed lower half is of “positive linear rate” type with constant `β`, not a literal `A_L/4` bound; the literal `A_L/4` bound is the stronger third display `(s03:eq:031)` in Smith’s Proposition 4.30 (`u_k ≥ h + (c_G/4) m log L = h + (A_L/4) m` for `m ≥ n_0`).

## 2. First action: the `E < 3A_L/8` discharge, line by line

With `A_L = c_G log L`, `φ(g) = g²(1+log(1/g))^{20}`, `η := C_1 φ(γ) ≤ A_L/2`, `v := γ^{-2}`, `h_1 := v + 2E`, and `DS1`/`DS2` (`|B_{j+1}−b_j| ≤ C_1 φ(g_j)`, `|B_n − nA_L| ≤ E`), every admitted history satisfies, for `t = n−k ≥ 1`,

`(A_L − η) t − 2E ≤ u_k − u_n ≤ (A_L + η) t + 2E`.

Choose `η ≤ min(A_L/2, 3A_L/4 − 2E)`; since `η = C_1φ(γ) → 0` as `γ → 0`, this is possible iff `E < 3A_L/8`. Then for every `m = N−k ≥ 1`,

`(A_L − η) m − 2E − (A_L/4) m = (3A_L/4 − 2E − η) m + 2E(m−1) ≥ 0`,

so `u_k − h ≥ (A_L/4) m`. Since `η ≤ A_L/2` and `2E ≤ 2Em`,

`u_k − h ≤ (A_L + η) m + 2E ≤ (3A_L/2 + 2E) m = (3c_G/2 + 2E/log L) m log L`.

Hence for `E < 3A_L/8` the full literal three-line display holds at every step, and Balaban’s printed large-field theorem with hypothesis `(0.31)` applies directly. An earlier displayed intermediate chain `(A_L−η)m−2E ≥ (3A_L/4)m−2E ≥ (A_L/4)m` has two separate defects: (i) the first inequality needs `η ≤ A_L/4`, whereas the sufficient selector `η ≤ 3A_L/4−2E` permits `η > A_L/4` whenever `E < A_L/4` (e.g. `A_L=8, E=1, η=4, m=1`: `(A_L−η)m−2E=2 < 4=(3A_L/4)m−2E`); (ii) the second inequality is equivalent to `m ≥ 4E/A_L`, so at `m=1` it fails whenever `E > A_L/4` (e.g. `A_L=4, E=7/5, η=1/5, m=1`: the first inequality gives `1 ≥ 1/5`, but `1/5 < 1 = A_L/4`; or `A_L=4, E=3/2, η=0, m=1`: `1 ≥ 0`, but `0 < 1`). The corrected identity above, `(A_L−η)m−2E = (A_L/4)m + 2E(m−1) + (3A_L/4−2E−η)m ≥ (A_L/4)m` for `η ≤ 3A_L/4−2E` and `m ≥ 1`, proves the same conclusion without either defective inequality.

**Minimal stopping window.** At `E > 3A_L/8`, the explicit zero-error `N=2` history `u_2 = h_1`, `u_1 = h_1 + A_L − 2E`, `u_0 = u_1 + A_L + E`, with one-loop numbers `b_0 = A_L + E`, `b_1 = A_L − 2E` (cumulative `B_1 = A_L + E`, `B_2 = 2A_L − E`), satisfies DS1, DS2 (`±E`), admissibility and the band, but `u_1 − h = A_L − 2E < A_L/4` at `m = 1`. At `E = 3A_L/8`, zero-error gives equality `A_L/4`; adding `ε_1 = −c`, `0 < c ≤ C_1 φ(g_1)`, gives strict failure `u_1 − h = A_L/4 − c < A_L/4` while DS1/DS2 remain intact (DS2 uses the one-loop numbers `b_j`). Therefore the literal all-window `(A_L/4)` bound holds from DS1/DS2 for some admissible `γ` (fixed `C_1 > 0`) **iff `E < 3A_L/8`**, and the sketch stops exactly at `E ≥ 3A_L/8` (equivalently `8E/(3A_L) ≥ 1`). For `E < 3A_L/8` the window threshold collapses to `1`; the refined threshold is `ceil(2E/(3A_L/4 − η))`, tending to `ceil(8E/(3A_L))`. The sharp crude-band window `n_0 = ceil(8E/A_L)` (valid for all `E ≥ 0`) comes from `A_L m/2 − 2E ≥ A_L m/4 ⇔ m ≥ 8E/A_L`.

These are exact rational identities, verified together with explicit witnesses (`A_L=8, E=4, v=100`; boundary `A_L=4, E=3/2, v=100, ε_1=−1/2`; `A_L=10^{11}, E=4·10^{10}, v=10^{12}`; `A_L=4, E=3/2, v=10^9, b=(11/2,1), ε=(0,−1)`) by 73 exact rational/algebra checks (0 failures).

## 3. What is proved for every `E ≥ 0`: the five-property reading

Smith’s Proposition 4.30 proves from DS1/DS2 alone (without assuming `(B4)`) all five Remark 4.7 property groups for **every finite `E ≥ 0`** once admissible `γ` is chosen small enough (`UV_FEAS_ETA` is constructible: choose `β_B = 1/7` first, then `γ` small):

- comparisons `(2.6)` for every pair of steps;
- summation `∑_{j≤n} g_j^{κ_*} ≤ θ_B g_n^{κ_*−6}` for every real `κ_* > 6` (the exponent printed in Smith’s source), with the sharp band-system endpoint `κ_* = 6`, `C_6 = 4/A_L`, `θ_6 = (γ² + 4/A_L) γ⁴` requiring `θ_6 ≤ θ_B`. For every real `κ > 2` the summation bound itself holds under `(γ² + C_κ)γ⁴ ≤ θ_B`; for `2 < κ < 6` the band-admissible family `u = (h + A_L/2, h)` gives `g_n^{κ−6} = h^{(6−κ)/2} → ∞`, so what fails is the CRE p. 263 closing step `R_1(1/7) ∑_n |Γ_n| g_n^{κ_0−6} < ∑_n |Γ_n|` (for `|Γ_n| = 1`, i.e. `R_1(1/7) g_n^{κ−6} < 1`), not the displayed summation inequality `∑_{j≤n} g_j^κ ≤ θ_B g_n^{κ−6}`; hence the admissible decay exponent is `κ_* ≥ 6`, with the explicit `θ_6` smallness at `κ_* = 6`. The shorthand `κ_* ≥ 7` (and Balaban’s printed `κ_0 ≥ 7`) is a sound but non-sharp integer lock, not a Smith TeX hypothesis;
- upper half at every step;
- lower half on windows `m ≥ n_0 = ceil(8E/A_L)` (for all `E ≥ 0`, from the crude band);
- envelope `g_k ≤ γ_k` at every step.

**Consequence for the kill test.** No admissible pair `(A_L, E)` with `E ≥ 3A_L/8` can fail a displayed Remark 4.7 inequality; the literal kill predicate (“explicit admissible `(A_L,E)` with `E ≥ 3A_L/8` failing a displayed Remark 4.7 inequality”) is **unsatisfiable**. The only inequality that fails at `E ≥ 3A_L/8` is the un-displayed all-window extension to `m < n_0` of the literal `(A_L/4)` lower bound, which Remark 4.7 explicitly does not assert. The only displayed positive-rate bound that can fail does so only at `E ≥ A_L/2`, also outside the reading’s assertion range.

## 4. Consumer theorem card: `(T1)`, `(T2)`, `(T3)`

Let `e_*(η) ∈ (0, η)` be the unique fixed point of `e = η r(1 + (A_L − e)/v)` with `r(x) = x^{-1}[(1 + ½ log(vx))/(1 + ½ log v)]^{20}`, and `bar_e_* = e_*(A_L/2) ∈ (0, A_L/2)` (worst case over admissible `C_1`).

| Property | Quantifier | Band class | State-dependent DS1/DS2 class |
|---|---|---|---|
| `(T1)` five analytic properties above | all histories, `γ` chosen small | - | holds for every `E ≥ 0`; **PROVED**; never refuted |
| `(T2)` literal all-window `(A_L/4)` lower half | exists-`γ`, fixed `C_1 > 0` | - | **iff `E < 3A_L/8`** |
| `(T2)` | fixed `(γ, C_1)` | iff `E ≤ A_L/8` | iff `2E + e_*(η) ≤ 3A_L/4` |
| `(T2)` | fixed `γ`, worst admissible `C_1` | (same) | iff `E ≤ 3A_L/8 − bar_e_*/2` |
| `(T2)` | uniform over all `γ, C_1` | - | iff `E ≤ A_L/8` |
| `(T3)` `(LIT)`: `∃` fixed `c > 0`, `u_k − h ≥ c(N−k) log L` | exists-`γ`, fixed `C_1 > 0` | - | **iff `E < A_L/2`** |
| `(T3)` | fixed `(γ, C_1)` | iff `E < A_L/4` | iff `2E + e_*(η) < A_L` |
| `(T3)` | fixed `γ`, worst admissible `C_1` | (same) | iff `E < A_L/2 − bar_e_*/2` |
| `(T3)` | uniform over all `γ, C_1` | - | iff `E ≤ A_L/4` |
| sharp proportional constant | all `m ≥ 1` | `c_*(E) = 1/2 − 2E/A_L` | increment floor `A_L − 2E − e_*(η)` |

**Labels.** `(T1)` five properties: **PROVED** on admitted histories for every `E ≥ 0` with admissible `γ`; **PROVED-CONDITIONAL** on the printed source frontier for actual Wilson. `(T2)`/`(T3)` thresholds: **PROVED** in the stated trajectory classes. Reversed thresholds: **COUNTEREXAMPLE (state-dependent DS1/DS2 class only)** (or band-admissible class only for `c_*(E)`/`A_L/8`, `A_L/4`). The source-use reading that Balaban `(B4)` needs only the five properties is **not** proved by Proposition 4.30: `R47` remains **PROOF SKETCH WITH GAPS**, and the proof of RG1 Theorem 2 / `(0.31)` is unpublished.

## 5. What stays open (no promotion)

- Actual 4D SU(2) Wilson values of `A_L, E, C_1, γ, η, e_*(η), bar_e_*`; the sign of `E − 3A_L/8`; actual trajectory membership in any threshold (`OPEN`).
- `R47` source-use reading (`PROOF SKETCH WITH GAPS`); four reading leaves `{B5_READING, B6_READING, SMITH_4.5, SMITH_5-11}`; `UV_FEAS_ETA` is constructible, not an open leaf.
- Consumer frontier: the base OS node is conditional on the printed package plus `R47` plus constructible `UV_FEAS_ETA`, with open cut `{B5_READING, B6_READING, SMITH_4.5, SMITH_5-11, R47}` (5 leaves). The seed-gap node adds `E_SEED` (6-leaf shortest bundle). Scalar Wightman nodes add `E_HYP, I2`; frame nodes add `SD_FRAME, WARD_FRAME, AN_FRAME`; all-field Wightman adds `SHARP_TIME`; the diagonal-gap route is independent (`H1, H2_DIAG, DEF44_DIAG, REG_Z_AC`); bridging it adds `FB, RB`.
- Conditional branch only: if the actual Wilson constants satisfied `E < 3A_L/8`, the literal all-window bound would hold by the `γ`-choice above and `R47` would leave the base OS frontier (open cut reduced to the four reading leaves). Whether actual Wilson satisfies `E < 3A_L/8` is `OPEN`.
- Actual 4D SU(2) Wilson existence, UV-OS continuum, uniqueness, Wightman/E1/E4, mass gap, and the Clay problem remain **OPEN**; the actual-Wilson `R47` leaf remains open and is not promoted by any class-scope result here.

## 6. Errata highlights

1. **`κ_*`:** Smith’s TeX prints `κ_* > 6`; `κ_* ≥ 7` occurs nowhere in Smith’s source and is only a sound non-sharp sufficient integer lock (Balaban CRE p. 263 `κ_0 ≥ 7`, Lean lock); the sharp band-system threshold is `κ_* ≥ 6` with `θ_6 = (γ² + 4/A_L) γ⁴`.
2. **Source-use reading vs analytic properties:** the five properties are proved; the reading that `(B4)` needs only them is not; page images of RG1 p. 259 are closed but the proof of `(0.31)` is unpublished.
3. **`(T2)` vs printed `(0.31)`:** the printed `(0.31)` lower half is positive-linear with unspecified `β > 0`; the literal `A_L/4` all-window bound `(T2)` is a strictly stronger display from Smith’s Proposition 4.30 extended beyond `m ≥ n_0`.
4. **Chain slip:** an earlier report displayed `(A_L−η)m−2E ≥ (3A_L/4)m−2E ≥ (A_L/4)m`; the valid inequality is `(A_L−η)m−2E ≥ (A_L/4)m + 2E(m−1) ≥ (A_L/4)m` for `η ≤ 3A_L/4−2E`, and the conclusion stands.
5. **Quantifier discipline:** `E ≤ A_L/8` vs `E < A_L/4`; `2E + e_*(η) ≤ 3A_L/4` vs `< A_L`; `E ≤ 3A_L/8 − bar_e_*/2` vs `E < A_L/2 − bar_e_*/2`; strict vs non-strict must be preserved.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
