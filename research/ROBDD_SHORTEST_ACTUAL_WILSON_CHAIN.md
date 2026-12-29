# An Independent ROBDD-Semantics Route to the Shortest Actual-Wilson Proof Chain and Consumer DAG

## Summary card

- **Result type.** Exact finite monotone-Boolean theorem plus deterministic machine-checked computation (94 checks passed, 0 failed), independent of the reference bundle-enumeration certificate.
- **Main results.**
  1. **Monotone-Boolean semantics and dual cuts.** Each AND-OR rule graph over open-leaf status bits defines a monotone Boolean function per target. Its prime implicants are exactly the minimal sufficient open-leaf bundles; the prime implicants of the dual function `g(y) = not f(not y)` are exactly the minimal cut sets; minimal cuts are the blocker of minimal bundles (`b(b(H)) = H`); shortest proof length is the minimum bundle size and minimum cut size is the minimum cut cardinality.
  2. **Exact canonical table.** Compiling the 41-node, 16-rule canonical proof graph (29 open leaves, 2 available base nodes, 10 derived nodes) to reduced ordered binary decision diagrams (ROBDDs) reproduces the exact bundle/cut table, with bundle lists certified both sufficient and exhaustive by the symbolic identities `f = OR_B AND_B x` and `dual(f) = OR_C AND_C y`.
  3. **New invariants.** Exact model counts over the `2^29` leaf-status space, reliability (rank) polynomials by number of resolved leaves, and minimum-length derivation counts, all cross-checked by a min-plus shortest-hyperpath dynamic program.
  4. **Exact consumer-DAG relation.** The canonical all-field Wightman function factors as `rest AND (E_HYP OR E_PLUS)`; the `E_HYP`-atomic quotient (E-route rules absent) has a single 11-leaf minimal bundle and 11 singleton cuts, while the full canonical graph has 7 minimal bundles and 25 cuts. The exact difference function is `rest AND E_PLUS AND not E_HYP`; both agree on shortest length 11 and minimum cut size 1. Hence "unique 11-leaf bundle" is exact only in the quotient convention.
- **Scope.** The results concern the finite monotone Boolean semantics of the accepted proof/consumer graphs and exact integer computation only. No actual four-dimensional SU(2) Wilson theorem, mass-gap theorem, or Clay-problem claim is proved or refuted; every analytic open leaf remains open.

## 1. Canonical bundle and cut table

Canonical graph: 41 nodes, 16 rules, 29 open leaves; no circular rule; acyclic with a 41-node topological order.

| Target | Minimal bundles | Bundle sizes | Minimal cuts | Cut sizes | Shortest chain | Minimum cut |
|---|---:|---|---:|---|---:|---:|
| `OS_BASE` | 1 | `[5]` | 5 | `1×5` | 5 | 1 |
| `E_PLUS` | 6 | `[1,1,1,1,3,5]` | 15 | `6×15` | 1 | 6 |
| `GAP_SEED` | 6 | `[6,6,6,6,8,10]` | 20 | `1×5, 6×15` | 6 | 1 |
| `GAP_H2` | 1 | `[4]` | 4 | `1×4` | 4 | 1 |
| `BRIDGE_H2` | 1 | `[11]` | 11 | `1×11` | 11 | 1 |
| `WIGHTMAN_SCALAR` | 7 | `[7,7,7,7,7,9,11]` | 21 | `1×6, 7×15` | 7 | 1 |
| `WIGHTMAN_ALL` | 7 | `[11,11,11,11,11,13,15]` | 25 | `1×10, 7×15` | 11 | 1 |

Exact bundle identities: the five-leaf `OS_BASE` bundle is `{B5_READING, B6_READING, SMITH_4.5, SMITH_5-11, R47}`; the six `E_PLUS` routes are `{E_SEED}`, `{CB0}`, `{CB1}`, `{UPT}`, the three-leaf polymer bundle `{CF_SN, REF_KP, L7_TAIL_TRUNC}`, and the five-leaf pinning bundle `{O4a, O4bplus, O4c, UNIF_C2, V4_P}`; `GAP_SEED` bundles are `OS5` plus one E route; `GAP_H2` is `{H1, H2_DIAG, DEF44_DIAG, REG_Z_AC}`; `BRIDGE_H2` is `OS5 + GAP_H2 + {FB, RB}`. Because `E_HYP` is both an open leaf and derivable from `E_PLUS`, the scalar and all-field Wightman bundle families have seven E alternatives (the leaf plus six routes); the E-side cuts have size 7 (five mandatory singletons plus one polymer and one pinning premise), and the scalar/all-field cut families are 6 and 10 singleton cuts respectively plus the same 15 size-7 cuts.

## 2. Checks and invariants

- **Global identities:** for every target the BDD of the exact function equals the disjunction of its minimal-bundle terms, and the dual BDD equals the disjunction of its minimal-cut terms. Every bundle is closure-sufficient and deletion-minimal; every cut blocks derivation and is deletion-minimal; transversal duality holds in both directions.
- **Brute-force agreement:** BDD evaluation equals forward-chaining closure on all subsets of at most three leaves plus 1,200 deterministic pseudo-random subsets (5,290 subsets × 7 targets, zero mismatches).
- **Model counts and rank polynomials:** exact counts of satisfying leaf-status assignments: `OS_BASE 16,777,216` (`2^24`), `E_PLUS 508,428,288`, `GAP_SEED 15,888,384`, `GAP_H2 33,554,432` (`2^25`), `BRIDGE_H2 262,144` (`2^18`), `WIGHTMAN_SCALAR 8,166,400`, `WIGHTMAN_ALL 510,400` (out of `2^29 = 536,870,912`). For each target the rank polynomial sums to the model count, its minimum degree equals the shortest chain length, the coefficient at minimum degree equals the number of minimum-size bundles, and the top coefficient is 1. Low coefficients for `WIGHTMAN_ALL`: `c11=5, c12=80, c13=606, c14=2886, c15=9682`.
- **Shortest-hyperpath DP:** minimum lengths and minimum-length derivation counts are `OS_BASE 5/1`, `E_PLUS 1/4`, `GAP_SEED 6/4`, `GAP_H2 4/1`, `BRIDGE_H2 11/1`, `WIGHTMAN_SCALAR 7/5`, `WIGHTMAN_ALL 11/5`.
- **Robustness:** results are invariant under four independent variable orders; all 16 rules are semantically essential; adding absorbed or duplicate rules leaves all 41 node functions unchanged; five deliberate corruption controls are all detected; least-fixed-point semantics handles cyclic presentations (a pure cycle yields constant false; a back-rule from `E_HYP` to `E_PLUS` changes exactly `E_PLUS` and `GAP_SEED` by adding the six-leaf bundle `OS5 + {E_HYP}`).
- **Independent consumer-graph check:** the statement-locked 47-node/32-leaf consumer graph, its `H1`-supplied variant, and the coarse 42-node graph are compiled independently and reproduce their reported bundle/cut counts (including `WIGHTMAN_ALL` unique 11-leaf bundle/11 cuts in the statement-locked graph, `GAP_TARGET` 7 bundles with 30 cuts and 18 cuts under supplied `H1`, and coarse `WIGHTMAN_ALL` unique 8-leaf bundle/8 cuts); BDD evaluation matches closure on sampled subsets.

## 3. Interpretation and limits

The exact table confirms the canonical shortest-length hierarchy: the shortest OS-plus-mass-gap chain has 6 open leaves (`OS_BASE` five leaves plus one E-route leaf), the full scalar Wightman frontier needs 7, the full all-field Wightman frontier needs 11, the OS-independent diagonal-H2 gap route needs 4, and the bridged H2 route needs 11. The symbolic semantics also clarifies consumer wording: the "unique minimal 11-leaf bundle / 11 cuts" statement is exact for the quotient that treats `E_HYP` as an atomic leaf and omits the E-route rules; the full canonical graph has seven minimal bundles (five of size 11, one of size 13, one of size 15) and 25 cuts, with the same shortest length 11 and minimum cut size 1. All actual-Wilson leaf statuses and analytic claims are unchanged and remain open.

## 4. Reproducibility

The certificate uses only the Python 3 standard library, reads no input files, performs no network access, and is deterministic. It prints `SUMMARY PASS=94 FAIL=0 TOTAL=94` with exit code 0. Coverage includes ROBDD compilation, prime-implicant and dual-cut extraction, global DNF identities, closure checks, blocker duality, brute-force and sampled agreement, model counts and rank polynomials, shortest-hyperpath DP, variable-order invariance, rule essentiality, absorbed-rule invariance, corruption controls, cyclic least-fixed-point tests, consumer-quotient equivalence, and the independent consumer-graph reproduction.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
