# Finite kernel core and dependency audit for the compact-simple-group lift

## Summary

This note records a machine-checked finite core for the all-compact-simple-group lift of a Wilson-type construction. It does not prove or refute any actual four-dimensional Wilson existence or mass-gap theorem; every analytic input remains **OPEN**. The kernel-checked content is purely finite/rational: a refined dependency graph with exact minimal input bundles and cuts, exact compact-simple-group invariant arithmetic, universal rational constants, a finite matrix witness, and a quantifier audit.

## Kernel-checked finite statements - `PROVED`

- **Refined dependency core (47 nodes, 24 rules, complete and acyclic).** Starting from the repaired existence/Clay dependency graph, the all-group lift node is refined using the three alternative packages for the local block-spin bound plus reconstruction hypotheses. Kernel-checked evaluator soundness and completeness establish that Boolean closure equals inductive derivability.
  - **All-group lift:** exactly **3 minimal input bundles** of sizes **6, 6, 7** - `{BP_ALLG} ∪ {Gs, Ws, Us, EXIST_E, NONTRIV}`, `{BP0_ALLG} ∪ {Gs, Ws, Us, EXIST_E, NONTRIV}`, and `{H1_COARSEST_ALLG, H2_SPLIT_WEAK_ALLG} ∪ {Gs, Ws, Us, EXIST_E, NONTRIV}` - and exactly **7 minimal cuts**: five singletons `Gs, Ws, Us, EXIST_E, NONTRIV` and two triples `{BP_ALLG, BP0_ALLG, H1_COARSEST_ALLG}`, `{BP_ALLG, BP0_ALLG, H2_SPLIT_WEAK_ALLG}`. This is verified over all 512 subsets of the nine refined leaves.
  - **Local bound node:** exactly 3 minimal bundles `{BP_ALLG}`, `{BP0_ALLG}`, `{H1_COARSEST_ALLG, H2_SPLIT_WEAK_ALLG}`.
  - **SU(2) Clay target:** exact over all 256 subsets of its eight-leaf bundle `B_ex` - unique minimal bundle `B_ex` (8 leaves, 8 singleton cuts).
  - **All-group Clay target:** 3 minimal bundles of sizes **14, 14, 15** (`B_ex` plus each all-group-lift bundle) and **15 minimal cuts** (13 singletons and 2 triples); exhaustive factor checks show the SU(2) target depends only on `B_ex` and the all-group target is the conjunction of the SU(2) target and the all-group lift. All listed bundles are sufficient and deletion-minimal; all cuts block and are minimal; every refined leaf is load-bearing.
  - Scope of the 31 open leaves: 8 existence inputs and 23 actual-Wilson inputs; no rule concludes an open leaf.
- **Exact rational group core.** Nine compact-simple Cartan families and 14 concrete rows (SU(2), SU(3), SU(4), SU(10), SO(3), SO(5), SO(10), Sp(2), Sp(3), G2, F4, E6, E7, E8) certify `D, d_G, |Z|, h∨, ℓ_ρ, κ_G = h∨/(2ℓ_ρ)`, the curvature threshold `(2/29)Dκ_G = D h∨/(29ℓ_ρ)`, and `2D/κ_G` exactly. The invariant coupling `r = 2β_Wℓ_ρ/(D h∨) < 2/29` converts exactly to the conventional threshold. The SU(3) value `2D/κ_G = 4` is certified (not 2); SO(3) with the adjoint pullback has threshold `3/58 < 4/29` for SU(2) defining; trivial-centre groups (SO(3), odd SO(N), G2, F4, E8) have zero centre-flux sectors.
- **No uniform-in-group constant.** For every bound `B`, some SU(N) with `N = 30B+30` has threshold `N²/29 > B/29`; some Sp(n) with `n = 20B+2` has threshold `2n(n+1)/29 > B/29`; along SU(2) spin-j representations with `d = 2j+1`, `2D/κ_G = d²(d²−1)/3` exceeds `B` at `d = 3B+2`. The quantifier audit also certifies `(∀G P G) → P SU(2)`, a finite model separating SU(2) from all-group, and nonexistence of a uniform positive rational lower bound `a/b ≤ 1/(n+1)`.
- **Universal rational constants.** Exact cross-multiplied arithmetic certifies `1/4097 ≤ 2/8192 − 3/8192²`, `252·126 ≤ 251·127`, `1/127² < 1/8192`, `2/137 = 30/2055`, `(1708/25)(2/137) = 3416/3425`, `1 − 3416/3425 = 9/3425`, and `(625/256)(16/625) = 1/16`.
- **SU(3) scalar-staple witness.** Three copies of the 3×3 identity and three of the 3-cycle permutation matrix are orthogonal integer matrices with determinant +1 (in SO(3) ⊂ SU(3)); their sum `S = 3(I+C)` has `(SᵀS)_01 = 9`. No integer scalar and integer orthogonal matrix solve `S = λU`. This refutes the SU(2)-specific scalar-staple mechanism at SU(3), not an actual-Wilson theorem.
- **Kernel hygiene.** All 84 kernel-checked declarations import core Lean 4.37.0-rc2 only (no Mathlib, no `sorry`, no `admit`, no custom `axiom`, no `native_decide`, no `unsafe`). The 84 axiom checks use only subsets of `{propext, Classical.choice, Quot.sound}`: 54 use no axioms, 3 use `propext`, 7 use `propext` and choice, 8 use `propext` and quotient soundness, 12 use all three; none uses `sorryAx` or a compiler-trust axiom.

## Independent reproducibility certificate - `PROVED`

A separate pure-standard-library exact-arithmetic audit re-derives the finite statements independently, checks the frozen opening ledger digest, the toolchain version and 18 dependency-file SHA-256 pins, audits the Lean source and axiom log, matches the refined bundle/cut table against an independent clean-room manifest, and detects 10/10 in-memory corruption controls (tampered pin, injected `sorry`, injected `native_decide`, forged axiom line, dropped axiom line, mutated constant, mutated centre row, dropped graph premise, removed bundle element, count tamper). Result: 79 checks passed, 0 failed. Three independent reruns from different working directories produce byte-identical bodies, and re-running the audit reproduces its certificate byte-identically.

## Conditional context - `PROVED-CONDITIONAL`

The infinite-dimensional lifting schema behind the all-group lift and the alternative ascent route are conditional on named analytic input packages. The finite core formalizes their exact finite dependency decomposition, group invariants, non-uniformity witnesses and rational constants; it proves no analytic leaf.

## Open scope - `OPEN`

The all-group lift itself, all nine refined analytic leaves, all eight SU(2) bundle leaves, the SU(2) and all-group Clay targets, existence/UV-OS, continuum mass gap, `(H2)`, `(H1)`, `BP_loc`, Smith-type `E`, and Clay remain **OPEN**. No actual-Wilson theorem or counterexample is proved or refuted, and no actual-Wilson row is promoted. The all-group lift is not needed for the SU(2) Clay target.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
