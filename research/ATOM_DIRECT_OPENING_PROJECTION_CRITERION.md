# Atom-direct openings for the Yang-Mills Clay chain: a mandatory eight-leaf core and an exact projection criterion

## Scope and summary

This note is a finite derivation and Boolean-algebra result about how an atom-direct research programme can decide a formalised Clay proof chain. It does not prove or refute any statement about four-dimensional SU(2) Wilson lattice gauge theory. Every actual-Wilson target named below remains open.

Two questions are answered exactly:

1. If a proof chain is represented by a finite AND/OR hypergraph of accepted derivation rules and open leaf atoms, when can a set of named atoms decide whether the target is derivable? We prove an exact projection criterion: a set of atoms decides a monotone target if and only if every minimal leaf bundle of the target contains a minimal leaf bundle lying inside the named set.
2. Applying the criterion to the accepted repaired Clay chain shows that its minimal bundle is a unique eight-leaf set. Every deciding set of atom campaigns must therefore name all eight leaves; a twenty-four-campaign opening ledger that covers the whole frontier board is sound, but exactly its first nine campaigns are load-bearing for the canonical Clay bundle, with the remaining fifteen targeting other rows and unable to change the Clay status without adding new derivation rules.

A companion scope-grade calculus proves that grade-sound synthesis, conditional, or testbed-only derivation rules cannot create an actual-Wilson theorem from non-actual-Wilson leaves. Any purported synthesis-only route to an actual-Wilson row must use a promotion rule whose head grade exceeds the meet of its premises.

## 1. Projection criterion for monotone derivations

Let V be a finite set of atoms, and let f from subsets of V to {0,1} be a monotone Boolean function, with antichain of minimal true sets (minterms) M(f). For a set O contained in V, the following are equivalent:

(a) f depends only on the coordinates in O: any two truth assignments that agree on O give the same value.
(b) For every M in M(f) there exists M-prime in M(f) with M-prime contained in M intersect O.

In that case f equals the disjunction over minterms M-prime contained in O of the conjunction of the variables in M-prime.

The proof is short. For (b) implies (a), every minterm is subsumed by a minterm inside O, so the displayed formula uses only O. For (a) implies (b), take a minterm M, set the atoms of M intersect O to true and the other atoms of O to false, and consider the two extensions with all atoms outside O set to true and to false. The true extension satisfies M; since f depends only on O the false extension also has value one, so it contains a minterm M-prime inside M intersect O.

The equivalence and the displayed formula were checked exhaustively for all 168 monotone Boolean functions on four variables (298 determining pairs) and all 7581 monotone functions on five variables (8698 determining pairs).

## 2. Exact evaluation of the repaired Clay chain

The accepted repaired proof chain over 24 leaf atoms was encoded exactly: an existence subchain with eight open leaves (Balaban B1-B3, Remark 4.7, the stress input, the E target, and four frame/sharp-time inputs), a gap subchain with seven minimal bundles over thirteen leaves, and the Clay targets. An exhaustive truth-table comparison over all 16,777,216 assignments of the 24 leaf variables gives, bit for bit:

- Clay SU(2) equals UV feasibility AND all eight leaves of the minimal existence bundle B_ex;
- Clay all-groups equals Clay SU(2) AND the all-groups lift leaf;
- the gap target equals the disjunction of exactly seven minimal bundles.

The resulting exact counts are:

- Clay SU(2): one minimal bundle B_ex of size 8, eight singleton minimal cuts, 255 hitting sets, and one determining set over its eight leaves (B_ex itself). Over the nine variables B_ex plus the all-groups lift, exactly two sets determine it: B_ex and B_ex plus the lift.
- Clay all-groups: one minimal bundle of size 9, nine singleton minimal cuts, 511 hitting sets, and one determining set.
- Gap target: seven minimal bundles, eighteen minimal cuts, 2238 hitting sets, 5954 proof-complete subsets, and a unique determining set, namely all thirteen leaves.

For every omitted leaf of B_ex there are two explicit worlds that agree on the other seven leaves and disagree on the Clay target. Hence no campaign set that omits a leaf of B_ex can decide Clay SU(2), even if every campaign on the remaining atoms is completely resolved.

## 3. Atom-direct opening completeness and kill-test duality

An atom-direct opening is a finite list of campaigns, each naming one atom and one falsifiable kill test. Assume each kill test is sound: an accepted certificate refutes its named atom. Relative to the accepted repaired rule set, with no new rules admitted:

- a set U of named atoms decides Clay SU(2) for all outcome patterns if and only if B_ex is contained in U; the inclusion-minimal complete opening has exactly eight campaigns, one per leaf of B_ex, and nine campaigns decide Clay all-groups;
- if all eight leaves are proved and UV feasibility is accepted, Clay SU(2) follows; a sound kill of any one leaf refutes Clay SU(2), because the eight singletons are the minimal cuts;
- killing or proving any gap alternative outside B_ex cannot change Clay SU(2) when all eight B_ex leaves hold, so alternative gap routes cannot bypass the existence bundle.

For the canonical twenty-four-campaign next-wave opening ledger, every campaign names exactly one distinct atom and one distinct nonempty kill test, and its twenty-four explicit next-wave rows are all open. The ledger's named atom set is decisive for the canonical Clay bundle; its unique inclusion-minimal decisive subset is its first eight campaigns for Clay SU(2) and its first nine campaigns for Clay all-groups. The remaining fifteen campaigns target other frontier atoms and cannot affect the canonical Clay bundle without new rules. The ledger should record this load-bearing subset explicitly.

## 4. Scope-grade calculus: no synthesis-only promotion

Let atoms carry a scope class (non-actual, actual-Wilson fixed finite box, actual-Wilson uniform lattice, actual-Wilson continuum) and a label strength, with the meet of premises giving the grade of a conclusion. For any finite AND-rule system, the least fixed point of the grade operator equals the join over all finite proof trees of the meet of the base grades of their leaves. Consequently:

- no derivation can raise scope or label above the meet of its source leaves;
- non-actual-Wilson sources derive no actual-Wilson scope;
- circular self-support does not fire in the least fixed point;
- a derivation of an actual-Wilson proved conclusion from sources lacking that grade must use a promotion rule whose head grade strictly exceeds the meet of its premises.

The statement is sharp: a finite example with one declared promotion rule shows the closure changes exactly when that rule is added, while the same system without it derives no actual-Wilson atom. For the accepted repaired chain, all eight leaves set to proved gives the Clay target proved, dropping any single leaf returns it to open, and the all-groups lift remains open unless separately proved.

## 5. Verification and limitations

All finite claims are verified by deterministic pure-standard-library checks: the exhaustive truth table over 2 to the 24 assignments, all 168 and 7581 monotone functions in the projection test, all subsets for the gap target and Clay targets, 200 random finite rule systems for the grade calculus, the schema and projection audit of the canonical opening ledger, and ten corruption controls that fire as expected. The checks read local files only and use no floating point.

The limitations are strict: all results are finite derivation, lattice, and Boolean-algebra statements plus a ledger schema audit. They do not prove any four-dimensional SU(2) Wilson theorem, do not close any actual-Wilson row, and assume the accepted repaired rule set and sound kill tests. Every actual-Wilson bottleneck row and every next-wave row remains open.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
