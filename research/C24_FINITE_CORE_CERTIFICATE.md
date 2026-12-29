# Finite-core certificate: synthesis fixed-point no-go, exact two-sided class extremum, and atom-direct next-wave ledger validation

## Summary

A synthesis-only wave cannot close an actual-Wilson bottleneck row. This card records a machine-checked finite core for that statement: a kernel-checked fixed-point theorem for Horn derivations, an exact rational certificate that the relaxed two-sided class bound for the tuned-box route crosses below the target threshold already at propagation distance two, and a schema validation of the frozen 24-campaign atom-direct opening ledger in which every campaign names exactly one frontier atom and one falsifiable kill test. All actual four-dimensional SU(2) Yang-Mills targets remain open; nothing here is an actual-Wilson theorem.

## 1. Synthesis fixed-point no-go (kernel-checked)

Let atoms be targets, let `R` be a finite set of AND-rules on atoms, let `S` be the initially available atoms (for example constructible or imported inputs), and let `Cl_R(S)` be their closure. If every rule `(h, ps)` in an added set `Δ` has at least one premise `p ∈ ps` outside `Cl_R(S)`, then adjoining `Δ` changes no derivable atom: `Cl_{R ∪ Δ}(S) = Cl_R(S)`.

The Lean 4 file proves this by recursion on derivations (`derives_delta_invariant`), together with monotonicity in the rule set and the corollary that a target atom outside `Cl_R(S)` cannot be produced by synthesis-only rules (`synthesis_only_cannot_close`). The file imports only Lean's `Init`, uses no Mathlib, contains no `sorry`, no new axioms, and no `native_decide`; the axiom audit lists only `propext` and `Quot.sound` (or no axioms) for every declaration. The same audit also proves the correctness of an integer-pair rational claim checker and kernel-decides twelve concrete rational claims and four endpoint inequalities.

Instantiated on the statement-locked consumer graph (47 nodes, acyclic), the closure of the constructible/imported inputs contains no target; the existence/Wightman/Clay target has a unique minimal bundle of 11 open leaves, `{B5_READING, B6_READING, SMITH_4_5, SMITH_5_11, R47, E_HYP, I2, SD_FRAME, WARD_FRAME, AN_FRAME, SHARP_TIME}`, eleven singleton cuts, and deleting any leaf blocks the target. Adding the all-groups lift gives twelve leaves and twelve cuts. The gap target has seven minimal bundles and thirty minimal cuts, and the diagonal gap bundle has four leaves including the open hypothesis `H1`. Deterministic absorption tests (300 plus 240 independent cases) confirm the closure invariant, with negative controls that strictly grow the closure when a rule's premises all lie inside it.

## 2. Exact two-sided class extremum and certified beta-one bounds

On a finite torus, let `D` be the positive link-representation operator with decreasing rational eigenvalues `d_0 ≥ d_1 ≥ ... > 0`, let `m = e^{-βP}` and `M = e^{βP}`, and consider positive gauge-invariant operators `K` with `mI ≤ K ≤ MI`. For `X_T = log(Tr((D^{1/2} K D^{1/2})^T) / λ_max^T)`, the class infimum is exactly

`log(1 + Σ_{i≥1} (m d_i / (M d_0))^T)`,

attained by `K_* = mI + (M - m)P_0`, where `P_0` projects onto the top eigenvector of `D`. The minimizer is an operator, not multiplication by a class function, and is not the actual Wilson operator.

At `β = 1`, `L = 1` (so the exponent is `6T`), exact rational interval arithmetic with certified Bessel-series tails gives:

- `c = 1/8192`, `δ = e^c - 1 ∈ (1220777/10^10, 1220778/10^10)`, i.e. `1.2207776338e-4`;
- `r_1 = I_2(1)/I_1(1) = 0.240193723870090... ∈ (0.24019, 0.24020)`;
- `S_1 = 4.4239253179`, `S_2 = 1.5588706503`, `S_3 = 1.1262319002` (each enclosed to the displayed digits);
- full-space upper exponents `A_T = e^{-6T}(S_T^3 - 1)`: `A_1 = 2.121344671e-1`, `A_2 = 1.713115041e-5`, `A_3 ≤ 6.526208474e-9`;
- certified inequalities: `A_1 > δ` (so the `T = 1` class infimum is above `c`), `A_2 < 0.141 δ` and `A_3 < 6e-5 δ` (so the class infimum is below `c` at `T = 2` and `T = 3`); the invariant low-sector lower bound `e^{-6} Q_1 = 2.815928988e-3 > δ` with `Q_1 = 3r_1 + 6r_1^2 + 5r_1^3 = 1.136026834...` confirms the `T = 1` side; and `e^{-12} Q_2 = 1.192039484e-6 < δ`.

Consequence: any proof of the tuned-box ceiling at `T ≥ 2` or at the moving principal box that uses only the envelope `mI ≤ K ≤ MI` and the spectrum of `D` is refuted by the exact class minimizer. A viable campaign must use a genuinely Wilson-specific estimate beyond the envelope or certify an actual finite box. This says nothing about actual Wilson `X_T` at `T ≥ 2`; that remains open.

## 3. Atom-direct opening ledger validation

The frozen canonical opening ledger for the next wave contains 24 campaigns, 24 distinct atoms, and 24 explicit watched rows, all marked open. Validation checks that each campaign carries exactly one atom, exactly one falsifiable kill test, a single-predicate kill condition (`kill_when`), a `leaf_alias` equal to its atom, a `row_kind`, an admissible six-label status (`OPEN` for each row), and that no synthesis-only campaign is admitted. Negative controls reject a missing kill test, a duplicated atom, a closed row, and a synthesis-only atom. Two low-severity recommendations are recorded: four campaign scope strings (the all-groups lift, an external kernel replay, a finite-volume strong-coupling scope, and an adjacent-dimension transfer) should add an explicit scope guard stating that they are not actual-Wilson row closures; and an optional typed `kill_test_type` field would make the falsifiability class machine-readable. A previously noted symbol mismatch between an atom name and its kill-test text was corrected in the frozen ledger.

## 4. Scope and verification

- **Labels:** the fixed-point theorem, rational claim checker, graph bundles/cuts, rational attainment arithmetic, and the certified `β = 1` interval enclosures are proved at their stated finite/exact scope; the canonical ledger passes schema validation. Recommendations are low-severity errata. Every actual four-dimensional SU(2) Wilson target - existence, UV-OS completeness, uniqueness, mass gap, `(H2)`, `(H1)`, `BP_loc`, and the Clay problem - remains open.
- **Verification:** pure Python 3 standard-library exact `Fraction` builder plus an independent verifier (different truncation and separately written graph routine) report 53 checks passed, 0 failed, including four rejected in-memory tamperings and five builder corruption controls. The Lean 4 core compiles with zero warnings and a full axiom audit.
- **Limits:** the Bessel tail inequality and the trace/log step linking `X_T` to the class infimum are inherited analytic lemmas cited at source scope; Lean formalizes the finite closure theorem, the rational checker, and the endpoint integer arithmetic, while Python exact arithmetic certifies the interval enclosures. No toy, finite-model, conditional, or adjacent-dimension result is promoted to an actual Wilson theorem.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
