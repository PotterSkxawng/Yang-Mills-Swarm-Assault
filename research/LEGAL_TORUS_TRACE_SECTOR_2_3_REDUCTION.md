# Sharp 2/3 trace-sector reduction for action-2 configurations on 4D legal tori

**Status:** Exact finite-lattice theorems with certified rational interval arithmetic; no continuum or actual 4D Wilson theorem is claimed. All actual-Wilson targets remain open.

## Main result

Let `Λ = (Z/L_0 Z) × ... × (Z/L_3 Z)` be a 4D periodic lattice torus with every side `L_i ≥ 3` (hence every legal `L ≥ 8` torus). For a connection `U` with links in `SL(2,C)` (in particular `SU(2)`), write `U_P` for the plaquette holonomy, `w_P = ½ tr U_P`, Wilson action `A_C(U) = Σ_P (1 − w_P)`, and let `N = {P : U_P ∉ {+I,−I}}` be the set of noncentral plaquettes.

**Theorem 1 (sharp trace-sector reduction).** Suppose every noncentral plaquette satisfies `Re w_P ≤ 2/3`. Then `A_C(U) = 2` forces:
1. no plaquette equals `−I`;
2. `|N| = 6`;
3. `Re w_P = 2/3` for every `P ∈ N`;
4. `N` is exactly the six-face link star of a single link `e` (all six plaquettes containing `e`).

Equivalently, outside this rigid link-star equality locus, no configuration in the sector `Re w ≤ 2/3` on an all-side-`≥3` torus has complex action `2`. Over `SU(2)` the same holds for the real Wilson action. In particular every action-2 critical point on such a torus must either have a noncentral plaquette with `Re w > 2/3` or lie in the link-star equality locus.

This strengthens the previous `Re w ≤ 1/2` trace-sector exclusion (where the action floor is `3`) to the sharp boundary `2/3`.

## Proof chain

- **Cube condition.** Every 3-cube meets `N` in `0` or at least `2` faces: the ordered product of the six face holonomies transported to a vertex is the identity, and five central factors with one noncentral factor have noncentral product.
- **Support floor.** Each face lies in exactly four 3-cubes, and the four cubes through a face `P` pairwise intersect only in `P`. If `N` is nonempty, `|N| ≥ 5`; an exhaustive exact check of the `5^4 = 625` five-face companion choices finds no support meeting every cube in `0` or `≥2` faces, so `|N| ≥ 6`.
- **Weight-6 classification.** The same exact enumeration of all `625` companion choices plus the forced sixth face finds exactly `4` valid six-face supports through `P`, and all four are the link stars of the four edges of `P` (each meeting `12` cubes in `2` faces and all others in `0`). The local incidence pattern is identical for every torus with all sides `≥3` (checked explicitly on side lengths `3, 4, 8`).
- **Action bound.** If `N` is empty, all plaquettes are `±I` and form a `Z₂` cocycle, so the number of `−I` plaquettes is `0` or at least `6` and `A_C = 2·#{−I} ∈ {0} ∪ [12,∞)`, never `2`. If `N` is nonempty, then
  `Re A_C = 2·#{−I} + Σ_{P∈N} (1 − Re w_P) ≥ 0 + 6·(1 − 2/3) = 2`.
  If `A_C = 2`, equality must hold throughout: no `−I` faces, `|N| = 6`, and `Re w_P = 2/3` on all of `N`. The weight-6 classification then forces `N` to be a link star.

## Sharpness and certified boundary defect

Take a single link `e`, set its holonomy to `g` with `cos θ = 2/3`, `sin θ = √5/3`, and all other links to `I`. Exactly six plaquettes contain `e`: three have holonomy `g`, three `g^{-1}`. Hence `A = 6(1 − 2/3) = 2` exactly on every torus with all sides `≥3`, and `Re w = 2/3` on every noncentral plaquette, so this defect saturates the boundary of Theorem 1. It is **not critical**: the exact gradient component along the generator is `6 sin θ = 2√5`, certified nonzero by the rational bracket `√5 ∈ (2.236067, 2.236068)`.

The earlier floor-attaining defect at `cos θ = 1/2` has action `3` and certified gradient `3√3` with `√3 ∈ (1.732050, 1.732051)`, also noncritical.

## Certified rational intervals and exact constants

Pure rational arithmetic certifies:
- `π ∈ (3.1415926535, 3.1415926537)` via a Machin arctangent series with rational remainder bounds;
- `c_* = 3π²/11 ∈ (2.6917102912, 2.6917102913)`, so the Borel point `t = 2` lies strictly below `c_*`;
- `s = 11 log 2/(3π²) ∈ (0.25751180, 0.25751181)`;
- `√5 ∈ (2.236067, 2.236068)` and `√3 ∈ (1.732050, 1.732051)` by exact squaring;
- the load-bearing formal Borel constants: `Q_0 = −38,000,400`, `Q_1 = −1,831,151,992`, `Q_2 = −21,234,143,413`, `Q_3 = −629,276,828,575/6`, all negative; quadratic Stokes discriminant `Q_1² − 8Q_0Q_2 = −3,102,129,929,005,353,536 < 0`; Stokes ratio `Q_1/(2Q_0) = 228,893,999/9,500,100`; `2|Q_0| = 76,000,800`; `K = −Q_0 = 38,000,400`.

## What remains open

- Criticality of the link-star equality locus (`|N| = 6`, all `Re w = 2/3`); the explicit single-link defect there is noncritical.
- General legal-torus action-2 critical membership in the remaining `Re w > 2/3` sector and for general non-projective-flat complex `SL(2,C)` saddles.
- The actual-Wilson bridge: the finite `8^4`-lattice one-step coarse-plaquette exact series and its formal Borel singularity at `t = 2` are not a continuum 4D SU(2) Wilson theorem. The unproved lemmas are the general legal-torus action-2 classification and uniform sectorial Borel-Laplace/Stokes resummation without a physical singularity at `a = 2`. A finite-order shortcut "every truncated Stokes prefactor keeps the sign of the leading log coefficient for all `β > 0`" is false: at odd truncation orders `1,3,5,7,9,11,13` the prefactor has exactly one simple positive root (first at exactly `β = 228,893,999/9,500,100`), while even orders `2..24` and orders `15..24` certify global negativity.
- Actual 4D SU(2) Wilson existence, mass gap, `(H2)`, `H1`, `BP_loc`, `O4c`, Wall-II and Clay targets remain open.

## Reproducibility

A deterministic pure-Python standard-library script performs 64 checks (exact constants, rational interval certificates, the `625`-choice support enumeration for side lengths `3, 4, 8`, threshold arithmetic, sharp boundary defects, and six corruption controls); all 64 pass with zero failures. No external code or unlicensed material was used.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
