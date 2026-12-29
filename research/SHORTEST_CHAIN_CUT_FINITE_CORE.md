# Machine-Checked Finite Core for the Shortest Proof-Chain Cut

## Summary

The shortest proof chain to the standard Clay target is a finite AND-OR derivation graph. This note records a machine-checked finite-graph core for three accepted versions of that graph: the repaired 35-node/18-rule graph with its 8-leaf bundle, the canonical 41-node/16-rule graph with its standard and literal all-field frontiers, and the sharp-time split graph in which standard distributional Wightman reconstruction does not require a sharp-time operator-field or contact-extension leaf.

All statements here are finite graph algebra. They do not prove or refute any analytic 4D SU(2) Wilson lattice statement, existence, mass gap, or Clay theorem; every analytic leaf remains open.

## 1. Repaired 35-node / 18-rule graph

The repaired graph has 23 open leaves, one constructible base node, 11 derived heads (35 unique nodes), and 18 rules, and is acyclic.

The unique minimal bundle for the existence/Clay target is the 8-leaf set

`B_ex = {BALABAN_B1_B3, R47, I2_STRESS, E_WILSON, AN_FRAME, SD_FRAME, WARD_FRAME, SHARP_TIME}`.

For every set `S` of open leaves, the Clay target is derivable from `S` if and only if `B_ex` is contained in `S`. The minimal cut sets are exactly the 8 singletons of `B_ex`, and the shortest derivation length is 8. The all-groups target has the unique 9-leaf bundle `B_ex ∪ {ALL_G_LIFT}` and 9 singleton cuts. The gap target has 7 minimal bundles and 18 minimal cuts, every cut containing `E_WILSON`.

Exact checks cover an exhaustive monotone truth table over the target's 21-leaf dependency cone (all 8,192 supersets of `B_ex` derive the target; all 8×8,192 subsets missing one leaf of `B_ex` do not), all 8 single-leaf deletions, all 8×15 = 120 single alternative-atom substitutions from leaves outside `B_ex`, outside-atoms-only, and base-only derivations.

## 2. Sharp-time split graph and the 7-leaf standard witness

Under the accepted sharp-time split, `SHARP_TIME` is replaced by two distinct leaves, `CONTACT_EXT` and `SHARP_TIME_OP`, and standard distributional all-field Wightman reconstruction follows from the frame frontier without either leaf.

In the corresponding augmented 45-node / 27-rule graph:

- the standard Clay-sufficient target has the unique minimal 7-leaf bundle `B_std7 = B_ex \ {SHARP_TIME}` and 7 singleton cuts;
- requiring a spatial-coincidence contact extension adds `CONTACT_EXT`, giving a unique 8-leaf bundle;
- additionally requiring individual sharp-time operator fields adds `SHARP_TIME_OP`, giving a unique 9-leaf bundle;
- `SHARP_TIME_OP` belongs to no standard, contact-only, or all-groups bundle;
- all-groups bundles have 8, 9, and 10 leaves respectively.

Thus the unqualified claim that 8 leaves are minimal holds only for the unaugmented literal-sharp-time graph. Once the standard-distributional target rule is used, a 7-leaf bundle derives the target, giving a finite-graph structural witness that kills unqualified 8-leaf minimality. Exhaustive checks over the split cone (8,192 supersets true; 7×8,192 missing-leaf subsets false), all 7 deletions, and all 7×17 = 119 single-atom substitutions confirm this.

## 3. Canonical 41-node / 16-rule graph

The canonical graph has 29 open-leaf tokens, 2 base nodes, 16 rules, and 41 unique nodes, and is acyclic. Its literal all-field frontier has 7 minimal bundles of sizes `11,11,11,11,11,13,15` with 25 minimal cuts. Its standard frontier (without `SHARP_TIME`) has 7 minimal bundles of sizes `10,10,10,10,10,12,14` with 24 minimal cuts.

The four Balaban/Smith reading leaves `B5_READING`, `B6_READING`, `SMITH_4.5`, `SMITH_5-11` are singleton cuts (along with `R47`, `I2`, and the three frame leaves), and the refined standard bundle of 10 leaves is a minimal standard bundle. Refining the coarse 8-leaf bundle replaces `BALABAN_B1_B3` by the four open reading leaves and yields an 11-leaf minimal literal bundle. Contact and sharp-time-operator extensions of the canonical standard frontier have 11-leaf and 12-leaf bundles with 25 and 26 cuts.

## 4. Machine-checked core and reproducibility

A standalone finite core was checked by the Lean 4 kernel using only core Init (no Mathlib or external dependencies), with no `sorry`, no `admit`, no axiom declarations, and no `native_decide` or compiler-trust devices. Audited theorems depend only on standard axioms (`propext`, `Classical.choice`, `Quot.sound`) or none. The kernel proofs include:

- the forward-chaining decision procedure's soundness and completeness;
- rank-potential acyclicity;
- arbitrary-leaf-set iff theorems for both the coarse graph and the sharp-time split graph;
- deletion minimality, cut characterization, and quantified substitution failure;
- the 7-leaf standard witness.

An independent pure-standard-library deterministic certificate (84 checks, 8 corruption controls, 19 hash-pinned inputs) reproduces every graph count, bundle family, cut family, exhaustive monotone truth table, deletion, substitution, and canonical crosswalk. A source/axiom/pin audit checks the Lean cores and saved axiom logs.

Scope: exact finite AND-OR graph algebra only. No analytic 4D SU(2) Wilson statement, existence or mass-gap theorem, or Clay theorem is proved or refuted, and no actual-Wilson row is promoted.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
