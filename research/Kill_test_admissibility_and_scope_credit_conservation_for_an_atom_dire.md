# Kill-test admissibility and scope-credit conservation for an atom-direct proof-chain campaign

## Summary

A synthesis-only wave cannot close an actual-Wilson proof-chain row, but the fixed-point no-go argument usually quoted for this fact only covers added inference rules that bring a new premise from outside the current closure. This note closes that loophole with a semantic invariant, the **Scope-Credit Conservation theorem**, and turns it into a machine-checkable audit of what makes a one-atom, one-kill-test campaign able to move a row. The invariant is applied to the frozen 24-campaign opening ledger for the next wave: 14 campaigns pass all six admissibility criteria unchanged, 10 are non-admissible (4 repairable kill-test defects and 6 scoped support or audit rows), and 12 errata are recorded, of which 5 are resolved in the frozen revision and 7 remain open. Every actual-Wilson target remains open.

## 1. Scope-Credit Conservation

Let atoms be statements, `(L, <=, meet, top)` a meet-semilattice, and `v` a valuation assigning to each atom a scope value in `L`. A rule `P -> h` with nonempty finite premise set `P` is `v`-contractive when

`v(h) <= meet_{p in P} v(p)`.

This is the lattice form of meet-label propagation: a conclusion inherits no more scope than the weakest premise.

**Theorem A (Scope-Credit Conservation).** If every rule in `R` is `v`-contractive, then every atom `x` derived from a set of axioms `S` satisfies `v(x) <= meet_{t in T} v(t)` for the finite set `T` of axioms used by its derivation tree. In particular, if `v(s) <= lambda` for every `s` in `S`, then `v(x) <= lambda` for every derived `x`.

*Proof.* Induction on the derivation tree. Leaves satisfy `v(t) <= v(t)`. At a rule node with premises `p_i`, `v(h) <= meet_i v(p_i) <= meet_i (meet_{t in T_i} v(t)) = meet_{t in union_i T_i} v(t)`. QED.

**Corollary A1 (Soundness-or-Stagnation).** For any rule extension `R'`, if some derived atom `x` has `v(x)` not `<= lambda` while every axiom has `v(s) <= lambda`, then at least one rule used in the derivation of `x` is not `v`-contractive. A derivation that inflates scope must contain an explicit scope-inflating step; the audit can name it.

**Corollary A2 (Why closure-only no-go is not enough).** Take `L = {0,1}` with `meet = min`, axiom `s` with `v(s)=0`, and rule `s -> g` with `v(g)=1`. The closure of `{s}` contains `g`, yet the rule has its premise inside the closure, so a fixed-point argument restricted to rules with a premise outside the closure does not apply. The rule is clearly non-contractive, and Corollary A1 flags it. Every synthesis-only route that claims an actual-Wilson row must contain such a step.

Three concrete valuations were machine-checked: a five-level credit chain, the Boolean lattice, and the scope-domain lattice `(2^Theta, subset)` where `Theta` is a finite grid of geometries and couplings and `meet` is intersection. In the domain lattice, a claim's value is the set of parameters where it is established. A rule concluding a claim on a larger parameter set than the intersection of its premises is non-contractive. With the synthesis facts available from fixed-slice and finite-window actual-Wilson results (one-site `T=1` window, one-site `T=2` window, and the `beta=1, T=1` slice ceiling), the contractive closure derives no claim on any moving principal box (`L=2T, T >= 3`). Adding one natural leap rule combining the two windows derives the principal-box claim and is caught as the scope-inflating rule. Randomized tests covered 250 credit-chain systems, 150 Boolean systems, 200 subset-lattice systems, 120 non-contractive negative controls and 150 dichotomy trials, all with zero failures.

## 2. Kill-test admissibility

A one-atom campaign is a pair `(a, K)` where `a` is an open frontier atom and `K` is a kill test. Six criteria (K1 to K6) are imposed:

- **K1 single-atom anchor:** exactly one atom, no undeclared bundling of separate obligations into one label.
- **K2 single split on the declared kill predicate:** one prove branch and one kill branch, each a single decidable predicate. Under the ledger's kill-test semantics, card-hygiene, errata and format clauses are gates and never count as kills.
- **K3 decisive forced transition:** the prove branch forces PROVED or CLOSED for the atom; the kill branch forces COUNTEREXAMPLE, NO-GO or REMOVED. A branch that leaves the atom OPEN is not decisive.
- **K4 non-vacuity:** neither branch is already settled by the accepted corpus.
- **K5 same scope:** both branch certificates live at the atom's scope class. Under Scope-Credit Conservation a toy, finite-model, external or adjacent-dimension certificate has scope credit zero and cannot move an actual-Wilson row; it can only kill a proposed derivation route.
- **K6 bounded witness:** the kill branch admits a finite witness with an explicit certificate schema.

**Proposition B (vacuous campaign).** If every outcome of a campaign fixes the atom's label, the campaign cannot move that label in any sequence of waves. Machine-checked on random label-transition systems: vacuous transitions fix every state, while a decisive transition flips exactly its target atom.

## 3. Audit of the frozen 24-campaign opening ledger

The frozen ledger names 24 campaigns with explicit rows, all open. Row kinds partition as 18 actual-Wilson leaf rows, 1 actual-Wilson scope-audit row, and 5 scoped non-leaf support rows; all nine leaf campaigns use the canonical leaf identifiers verbatim with matching alias fields.

- **Admissible unchanged (14):** the Balaban package campaign, the Remark 4.7 parameter-window campaign, the stress-tensor channel campaign, the all-group lift campaign, the diagonal-H2 campaign, the layered sign-character campaign, the weighted-coherence campaign, the E4-ratio witness campaign, the principal-box trace campaign, the polymer mixed-k tail campaign, the Borel constant-reconciliation campaign, the UV step-invariance campaign, the spectral-gap transfer campaign, and the local RP/PSTS separator campaign.
- **Non-admissible (10),** falling into recurring defects:
  1. **Settled method refutation used as a fresh kill predicate.** One campaign (Wall-I defect bound) has its direction corrected and the opposite class-only inequality added, but its kill predicate still reports settled class-only route facts and explicitly says neither decides actual Wilson. It lists no outcome that forces a terminal transition for its atom.
  2. **Model-class counterexample branches.** Four frame and sharp-time kill predicates mix a same-scope bypass branch with a finite-dimensional, oscillator or gauge-invariant model branch. Such models move zero actual-Wilson rows; they can only guard a proposed derivation.
  3. **Scoped support and audit rows with residual defects.** Five non-leaf rows are a finite-graph cut audit (whose fixed-graph minimality is already proved for the fixed accepted graph), a kinematic channel algebra missing a positive prove branch, an external kernel replay with two clauses and no prove branch, and an adjacent-dimension transfer test; the scope-audit row still bundles an audit sweep with a loop-moment decision in two disjoint clauses. These are legitimate support or audit work, but they cannot move an actual-Wilson row.

**Errata register (12 items: 5 resolved in the frozen revision, 7 open; 3 open are high severity).** Resolved in the frozen revision: leaf-name drift (all nine canonical leaf identifiers restored and alias fields added), support-row mislabelling (row kinds retained and the no-go corollary corrected to 18 + 1 + 5), the moving-box settled-component defect (atom restated as a direction-neutral trace statement with a clean complementary split), compound kill-test structure (single-predicate kill-when field and explicit kill-test semantics added; two conjunction-style decision atoms remain recorded as residuals), and dual scout naming (campaign ids mapped in the priority list). Open: the Wall-I settled-predicate defect, the four model-class branches, the graph-cut and kinematic support-atom defects, the external-replay, scope-audit and adjacent-dimension defects, missing per-campaign kill-test dates, missing machine-readable certificate schemas in the ledger itself, and the omission of the contractivity hypothesis from the quoted no-go statement. Every non-admissible campaign has a repaired prove branch, kill branch and route-guard list in the overlay certificate.

## 4. Verification

A deterministic pure-standard-library checker runs the full audit: source anchors and corpus census; 720 randomized contractive-valuation systems plus 120 negative controls and 150 dichotomy trials; the finite scope-domain testbed; the report and report kill-test structural scan; frozen-ledger and overlay validation with 16 corruption controls (9 ledger mutations and 7 overlay mutations, all rejected); public-card safety scan with an injection control; and a SHA-256 manifest of pinned sources. Final run: 69 checks passed, 0 failed.

## 5. Scope

Everything proved here is finite derivation algebra, finite parameter-grid set theory, and schema-level administrative logic. No actual 4D SU(2) Wilson target, no continuum statement, and no Clay problem consequence is proved, refuted or promoted. All actual-Wilson rows remain OPEN. Finite, model-class, conditional and external results remain at their own scopes.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
