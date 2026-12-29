# Unified consumer DAG and exact minimal-cut certificate for the shortest conditional Wilson proof chain

## Summary

The accepted work on the shortest conditional route to an actual 4D SU(2) Wilson theorem contains two different consumer graphs: a compact 41-node/16-rule canonical projection, and a 47-node statement-locked consumer graph whose mass-gap disjunction lists seven routes. Merging them into one monotone AND-OR DAG gives an exact unified table of minimal open-leaf bundles and minimal blocking cuts, and shows that several global-minimality statements in the two source presentations are projection-dependent.

All results here are finite graph algebra over rules quoted from the two source reports. They close no actual-Wilson leaf: every analytic hypothesis (reading leaves, UV-transfer gap, E-seed, terminal clustering, Wall-II leaves, frames, sharp-time inputs) remains open.

## Graphs and method

- **Canonical projection:** 41 nodes (29 leaf tokens including the hybrid terminal-clustering leaf, 2 available base nodes, 11 rule heads, 16 rule alternatives), acyclic.
- **Statement-locked consumer graph:** 47 nodes, with the terminal-clustering hypothesis as a leaf only; its `GAP_TARGET` disjunction has seven minimal route bundles.
- **Unified graph:** 65 nodes (44 open leaves, 2 available base nodes, 20 rule nodes, 37 rule alternatives), acyclic. It combines the statement-locked rules with the one-way implication from the six UV-transfer defect routes into the terminal-clustering leaf, plus the existence+gap and gap-only targets.

For each graph and target, minimal open-leaf bundles are computed by memoised inclusion-minimal recursion over the DAG, and minimal blocking cuts are computed as inclusion-minimal transversals of the bundle family. Every bundle is re-checked semantically (sufficient under forward closure and deletion-minimal) and every cut is re-checked semantically (blocks the target when all other leaves are assumed, and restoring any one element unblocks it). Small bounded targets are also cross-checked by exhaustive enumeration, and seven deliberate corruptions (deleted route, AND/OR flips, a fake shortcut, an added cycle, altered bundles) are all detected.

## Exact results

Seed reproduction is exact: the canonical projection gives `OS_BASE` 1 bundle of 5 leaves / 5 cuts; `E_PLUS` 6 bundles of sizes [1,1,1,1,3,5] / 15 cuts; `GAP_SEED` 6 bundles [6,6,6,6,8,10] / 20 cuts; `GAP_H2` 1 bundle of 4 / 4 cuts; `BRIDGE_H2` 1 bundle of 11 / 11 cuts; `WIGHTMAN_SCALAR` 7 bundles [7,7,7,7,7,9,11] / 21 cuts; `WIGHTMAN_ALL` 7 bundles [11,11,11,11,11,13,15] / 25 cuts. The statement-locked graph gives its 1-bundle targets and a 7-bundle gap disjunction with 30 cuts.

Key unified results:

- **Smallest gap bundle:** the singleton terminal-clustering leaf (1 leaf). The smallest OS-independent accepted gap bundle is the 2-leaf pair {`H2_DIAG_IR`, `FT_W`}, not the 4-leaf `GAP_H2` rule.
- **Wall-II-only gap disjunction:** six route bundles of sizes [2,3,3,4,4,5], 30 minimal blocking cuts, blocking number **2**, with exactly two minimum cuts `{DEF44_LIMIT, H2_DIAG_IR}` and `{DEF44_LIMIT, FT_W}`. Every Wall-II gap bundle contains `DEF44_LIMIT`, or both `H2_DIAG_IR` and `FT_W`; no singleton blocks.
- **Statement-locked gap target:** the singleton terminal-clustering bundle plus the six Wall-II bundles; 30 cuts of sizes {3:2, 4:4, 6:12, 7:12}; blocking number **3**; exactly two minimum cuts `{E_HYP, DEF44_LIMIT, H2_DIAG_IR}` and `{E_HYP, DEF44_LIMIT, FT_W}`. Every cut contains `E_HYP`, and every proof bundle contains `E_HYP`, or `DEF44_LIMIT`, or both `H2_DIAG_IR` and `FT_W`.
- **Unified gap target:** with the terminal-clustering leaf expanded through the six defect routes, 13 bundles of sizes [1,1,1,1,1,2,3,3,3,4,4,5,5], 450 cuts, blocking number **9**, and 30 minimum cuts (15 defect-route cuts times the two Wall-II minimum cuts plus `E_HYP`).
- **Shortest existence+gap chains:** length **6**, with five tied six-leaf bundles: the five-leaf `OS_BASE` cut plus one of `{E_HYP, E_SEED, CB0, CB1, UPT}`. A seven-leaf alternative uses the 2-leaf gap pair. For the full 11-leaf existence-plus-gap bundle there are likewise five tied shortest bundles (the `OS_BASE` cut plus `I2`, three frame leaves and `SHARP_TIME`, plus one of the five one-leaf defect/closure inputs); the three larger bundles have sizes 13 and 15.

## Projection-dependence corrections

1. The statement that the independent block-averaging route needs four open leaves is true only for the specific `GAP_H2` rule; over all accepted routes the minimal OS-independent gap route has two leaves.
2. The four-leaf `GAP_H2` bundle is not the smallest gap bundle; the singleton terminal-clustering leaf is.
3. The canonical projection routes the gap only through its six defect routes and has no direct existence+gap bundle using the terminal-clustering leaf; adding the accepted gap disjunction creates a fifth tied six-leaf chain.
4. The gap blocking number is graph-dependent: 1 for the canonical seeded gap target, 2 for the Wall-II-only disjunction, 3 for the statement-locked gap target, and 9 for the fully expanded unified gap target.
5. The "unique 11-leaf full bundle" of the statement-locked graph holds only when the terminal-clustering leaf is kept atomic; the unified graph has five tied shortest 11-leaf bundles.
6. The canonical 41-node projection omits six non-defect gap routes and their leaves (including `H2_DIAG_IR`, `FT_W`); its table is exact for its 16-rule projection only.

## Verification

A single pure-standard-library Python program, deterministic and reading no external files, reproduces every number: 138 checks pass, 0 fail, including seed reproduction, exact unified bundles/cuts, semantic closure re-checks, exhaustive brute-force cross-checks on bounded targets, and seven corruption controls. The closure semantics use ordinary forward chaining on the DAG; acyclicity is checked independently.

## Scope

Finite graph algebra only. No 4D SU(2) Wilson existence, mass gap, continuum limit or Clay theorem is proved or refuted, and no model or toy result is promoted to an actual-Wilson statement. Every actual-Wilson leaf remains open; the singleton terminal-clustering leaf is equivalent to the spectral-gap hypothesis and cannot be closed from accepted rules without proving the mass gap.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
