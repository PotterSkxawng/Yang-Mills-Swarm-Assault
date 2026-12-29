# Conservation of Actual-Wilson Support and Bundle-Cut Certification of a 24-Campaign Next-Wave Opening Ledger

## Summary

This note supplies an independent proof route for two claims that govern how a synthesis wave may be turned into an atom-direct next-wave opening:

1. **Conservation theorem (support / path-hitting duality).** In any finite graded derivation system where each claim carries an actual-Wilson support set, an atom is supported by a claim if and only if some finite proof tree for that claim carries a direct atom anchor on every root-to-leaf path. Synthesis-only rules have empty direct-witness sets, so a synthesis-only wave built on zero-support seeds conserves empty support: it cannot add an actual-Wilson row. The result is checked exhaustively on all 2,048 small acyclic systems and on 1,200 deterministic sampled systems.
2. **Bundle-cut necessity theorem.** On the repaired existence/Clay proof graph, the unique minimal leaf bundle for Wightman existence and for the Clay target is the same 8-leaf set (`BALABAN_B1_B3`, `R47`, `I2_STRESS`, `E_WILSON`, `AN_FRAME`, `SD_FRAME`, `WARD_FRAME`, `SHARP_TIME`); the all-groups target adds one leaf (`ALL_G_LIFT`). The minimal cuts are the 8 singleton leaves (9 for all groups). Closing all eight core atoms derives the Clay target; dropping any single core atom blocks it. The bundle and cut counts are independently re-derived from the repaired graph rules, and bundle-versus-cut duality is checked over all 2^10 leaf subsets.

These two results give a machine-checkable certification of the frozen canonical 24-campaign report opening ledger: 24 campaigns, 24 unique atoms with canonical leaf identifiers and aliases, explicit rows G53-01 through G53-24 all OPEN, exactly one atom and exactly one falsifiable kill test per campaign (plus a single-predicate kill-when field), zero synthesis-only campaigns, and 19 corruption controls that all fire. Errata and improvement findings are recorded. A live snapshot screen of 420 wave reports finds 420/420 with an integrator card and zero unflagged actual-Wilson promotion hits. Every actual-Wilson target remains OPEN; no Yang-Mills theorem is proved or refuted here.

## 1. Support / path-hitting conservation theorem

Let `(U, A, Sigma, R)` be a finite graded derivation system: `U` a finite set of claims, `A` a finite set of actual-Wilson rows, `Sigma: U -> 2^A` seed support, and `R` a finite set of rules `r = (h, P, W)` with head `h`, finite nonempty premise list `P`, and direct witness set `W` (empty for synthesis-only rules). Derivability is the least set containing the seeds and closed under `P subset D implies h in D`. Support is the least fixed point of

`F(sigma)(h) = Sigma(h) union (union over r with head h and P subset D of (intersection over p in P of sigma(p)) union W_r)`.

A proof tree rooted at `c` is a leaf `c` (support and anchor `Sigma(c)`) or a rule node whose children are proof trees for the premises (support `(intersection of child supports) union W_r`, anchor `W_r`).

**Theorem 1.** For every claim `c`: (i) `sigma(c)` is the union over finite proof trees rooted at `c` of their supports; (ii) an atom `a` lies in a tree support if and only if every root-to-leaf path of the tree meets a node whose anchor contains `a`.

**Proof.** (i) The least fixed point of the monotone operator `F` equals the union of supports of finite unfoldings: the union is closed under every rule whose premises are derivable, and every pre-fixed point contains all proof-tree supports by induction on tree height. (ii) Structural induction on the tree: at a leaf it is the definition; at a rule node, `a` is in `(intersection of child supports) union W_r` exactly when `a` is in `W_r` or in every child, which is the path statement. QED.

**Conservation corollary.** If every rule has empty witness set, then every proof-tree support is contained in the union of the seed supports of its leaves; with zero seed support, every claim has empty support. Encoding the support table as an integer bit potential makes the statement injective: synthesis-only steps form only intersections of premise potentials and cannot create a bit absent from the seeds. This strengthens a first-firing set-closure no-go theorem by characterizing exactly when a support bit can appear at all.

**Machine verification.** All acyclic systems on 3 claims with one row (8 candidate rules, 256 rule sets, 8 seed vectors, 2,048 systems) satisfy: tree-union support equals least fixed point in 2,048/2,048; path-hitting support equals least fixed point in 2,048/2,048; all 128 zero-seed synthesis-only systems have empty support; every supported bit appears in a seed or witness anchor. Deterministic samples on 4 claims with 1 and 2 rows (600 each) also pass, and a hidden-witness corruption control fires.

## 2. Bundle-cut duality and kill-test necessity

On the repaired existence and Clay graph (constructible seed `UV_FEAS`; gate rules for `OS_BASE`, `STRESS`, `OPE_WORD`, `E1_SCALAR`, `E1_FRAME`, `WIGHTMAN_ALL`, `EXIST_AXIOMATIC_SU2`, the six Wall-II alternatives, `GAP_TARGET`, `CLAY_SU2`, `CLAY_ALL_G`), a bundle is a minimal leaf subset deriving the target and a cut is a minimal hitting set of all bundles.

**Theorem 2.** A leaf subset derives the target if and only if it contains a bundle if and only if it meets every cut. Exact computation gives: unique bundle `B_ex` of size 8 for Wightman existence and for the Clay target; unique bundle of size 9 for the all-groups target; 8 and 9 singleton cuts respectively; 7 bundles and 18 cuts for the numerical gap predicate, every cut containing `E_WILSON`; the BAL-accepted convention leaves a unique bundle of size 7; the graph is acyclic with longest path depth 6; the Clay target is derivable from exactly 1 of the 256 subsets of `B_ex` (the full bundle), so failure of any single core campaign blocks it. Every leaf has a recorded first blocked gate rule.

This yields the kill-test necessity property of an atom-direct opening: eight core campaigns mapped bijectively to `B_ex` are jointly sufficient and individually necessary; a campaign kill predicate is sound only if firing it implies its atom remains OPEN.

## 3. Canonical 24-campaign opening ledger audit

The frozen canonical report opening ledger (validated revision SHA-256 `923c8a39580e55799fb555ebb2be0ce500d8b0a71e133e3c185c883ee187b77b`, 43,387 bytes; final v4 freeze; canonical leaf identifiers restored with a leaf-alias field on all 24 campaigns, and a kill-when single-predicate field with declared kill-test semantics) passes every integrity check applied:

- 24 campaigns (report-C01 through report-C24), 24 unique atoms, 24 leaf aliases matching the atom identifiers, explicit rows G53-01 through G53-24, all rows OPEN and all labels OPEN.
- Exactly one atom string and one kill-test string per campaign (no plural fields); 24 textually distinct kill tests with minimum length 147, no placeholders, each carrying a decision cue, plus a single-predicate kill-when field on all 24 campaigns (minimum length 67), and a proposed 24-row decidable kill-test type taxonomy that covers all campaigns.
- First eight atoms biject to the 8-leaf core bundle with canonical leaf identifiers; campaign 9 is the all-groups lift; campaign 19 is the single uncovered local RP/PSTS separator atom; campaign 14 is the principal-box trace atom; zero synthesis-only campaigns; the no-go corollary states zero synthesis-only admission, all G53 rows OPEN, and the 18 leaf / 1 scope-audit / 5 scoped non-leaf split.
- Scope firewall scan finds zero unflagged actual-Wilson promotion sentences in the ledger; cited constants agree with the class-extremum values (`L = 0.5 log(63/32) = 0.338699411795903`, `A_2/delta = 0.140330`, `A_3/delta = 5.346e-5` for `delta = exp(1/8192) - 1`), and both the class-extremum contradiction (`K_*`) and the opposite class inequality (`K=mI`) are stated.
- Every campaign carries a row-kind tag (18 actual-Wilson leaf rows, 1 actual-Wilson scope-audit row, and 5 scoped non-leaf rows: all-group lift, proof-chain structural, kinematic exact algebra, external kernel replay, adjacent-dimension transfer), and the ledger records applied errata and the five integrated frontier atoms.
- Nineteen corruption controls all fire: missing kill test, missing kill-when, missing leaf alias, missing freeze note, missing kill-test semantics, duplicate atom, duplicate or missing G53 row, promotion to PROVED, plural atom or kill-test fields, empty or placeholder kill test, dropped no-go block, dropped campaign, synthesis atom, bad row kind, bad campaign identifier.

**Errata and improvement findings.** (E1) add a machine-readable kill-test type per campaign using the proposed taxonomy alongside the kill-when predicate; (E2) rule R0 requires a dated kill test but the ledger carries no registration date field; (E3) add an explicit machine-readable excluded synthesis-only register rather than only a prose corollary; (E4) record the independent conservation/necessity citations (Theorems 1 and 2 above) in the no-go block; (E5) confirm that the policy-only "72 watched rows" wording of the previous wave live ledger had zero row-table lines and that the explicit G53 rows close that documentation gap. Earlier findings (an atom-class field, separation of the class-extremum and explicit-box kill predicates, a volume-uniform dyadic-tower scope for the diagonal H2 campaign, and errata/no-go row-count self-consistency) are resolved in the frozen revision, whose row-kind counts (18 leaf, 1 scope-audit, 5 scoped non-leaf) match both the applied-errata note and the no-go corollary.

## 4. Live corpus snapshot screen

At the recorded snapshot: 24/24 wave campaign ledgers carry a named target and a kill test; 192 ledger items are enumerated (147 exact OPEN, 45 in-progress or accepted at snapshot); 420 wave reports have landed, 420/420 with an integrator card, and the negation-aware overclaim screen returns zero unflagged actual-Wilson promotion hits. Mutation controls confirm that synthetic unconditional claims fire and scoped disclaimers stay silent. Exact arithmetic checks confirm the zero-coupling correction `1+2/n` (overcount exactly `1/n^2`, anchor overcount exactly `n^2`) and the unrestricted `6*5^(n-1)` failure at `n=2` (`105 > 30`). The corpus is live; exact counts are those recorded in the check log at run time.

## 5. Deterministic checks and reproduction

The pure Python standard-library checker runs 103 checks with result PASS=103 FAIL=0 TOTAL=103, covering the support/path-hitting duality testbed, graph and bundle/cut checks, validation of the superseded 15-campaign lane input as an input only (not a competing ledger), the frozen canonical 24-campaign ledger audit with a pinned digest and 19 corruption controls, and the corpus-screen and detector controls. No external network, no unlicensed material, no binary floating point for rational bounds. All actual-Wilson targets and all G53 rows remain OPEN; nothing here proves or refutes a 4D SU(2) Wilson theorem.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
