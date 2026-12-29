# Critical legal-torus action-2 exclusion at Re(½ tr U_P) ≤ 2/3 and exact weight-6 link-star classification

## Summary

On a 4D periodic lattice torus with every side length at least 3, consider the (complexified) Wilson lattice gauge action `A_C(U)=Σ_P(1−½ tr U_P)` for `SL(2,C)` or `SU(2)` link variables. We prove two exact finite-lattice results:

1. **Weight-6 support classification.** A set `N` of six plaquettes such that every 3-cube meets `N` in 0 or at least 2 faces is exactly the link star of one edge (the six plaquettes containing that edge).
2. **Critical trace-sector exclusion at sharp threshold 2/3.** If `U` is a critical point and every noncentral plaquette `U_P∉{±I}` satisfies `Re(½ tr U_P) ≤ 2/3`, then `A_C(U) ≠ 2`. This covers both `SU(2)` and `SL(2,C)` link variables.

The threshold is sharp in the configuration sense: the single-link `SU(2)` defect with `g=2/3+i(√5/3)n·σ` and all other links identity has six noncentral plaquettes with `w=2/3`, exact action `6(1−2/3)=2`, and exact nonzero gradient `2√5 ≠ 0`; it is therefore not critical. Criticality is exactly what rules out the boundary case: equality in the action inequality forces the support to be a link star, and every non-defect edge of a star face then lies in exactly one noncentral plaquette, whose single-plaquette derivative cannot vanish because its holonomy is non-scalar.

## Proof sketch

Let `N` be the noncentral plaquette support and `c` the number of `−I` plaquettes. The cube boundary identity implies every 3-cube meets `N` in 0 or at least 2 faces; the local face-incidence count (`5^4` weight-5 choices) implies `|N| ≥ 6` when `N` is nonempty. If `A_C=2`, taking real parts gives
`2 = 2c + Σ_{P∈N} Re(1−w_P) ≥ 2c + |N|/3 ≥ 2c + 2`.
Hence `c=0`, `|N|=6` and every noncentral plaquette has `Re w_P=2/3`. The exact weight-6 classification then forces `N` to be a link star of some edge `e`, with every other plaquette equal to `+I`. Pick an edge `f≠e` of a star plaquette `P`. That plaquette is the only noncentral plaquette containing `f`; varying `U_f` on the right by a traceless `X` gives `δA_C = −½ tr(X C_f)` with `C_f` conjugate to `U_P`, which is not scalar. Hence the gradient at `f` is nonzero, contradicting criticality. The case `N=∅` is excluded by cube parity: a single `−I` face is not a Z2 2-cocycle, so central actions are `0` or at least `4`.

## Exact checks

A pure standard-library Python script runs in about 16 seconds and reports **28 PASS / 0 FAIL**:

- full cubical incidence construction on `3^4` (486 faces, 324 cubes) and `4^4` (1536 faces, 1024 cubes);
- exhaustive local enumeration of all `625` companion choices plus the extra sixth face, yielding exactly 4 weight-6 supports through a fixed face, all link stars;
- exact rational threshold arithmetic and an exact `Q(√5)` verification of the `w=2/3` defect action `2` and gradient `2√5 ≠ 0`;
- five corruption controls (single face, weight-5 local exhaustion, 3-cube boundary, link star minus a face, link-star cube incidence 12 cubes × 2 faces).

## Scope

All claims are exact statements about finite 4D periodic lattice gauge theory with all side lengths at least 3 (including the legal `8^4` torus). General legal-torus membership `2 ∈ V_crit(L)` outside the trace sector `Re w ≤ 2/3`, non-projective-flat complex saddles, nonlinear convolution coincidences, and all continuum 4D `SU(2)` Wilson existence, mass-gap, H2, O4c, or Wall-II questions remain open.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
