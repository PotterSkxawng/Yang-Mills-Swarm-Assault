# Adversarial audit of the Schwinger-Dyson frame leaf: source condition, Fricke erratum, and finite-testbed scope

## Summary

A hostile audit of the "SD_FRAME" consumer leaf shows that the leaf is **not** a lattice Schwinger-Dyson or integration-by-parts loop equation. In the primary construction it is the **source condition (SD)** for the renormalized curvature-frame fields: uniform signed cumulant bounds on test functions without support restrictions, joint Schwartz bounds uniform in cutoff and volume, convergence of fixed-test pairings along a common extraction, and translation, hypercubic and derivative compatibility for frame components, their first derivatives and their Ward words. The printed verification covers separated one-frame-plus-scalar classes and a restricted two-frame class, while the Euclidean covariance theorem separately assumes (SD) for two frame insertions with scalar spectators. The missing two-frame-plus-scalar estimate remains open for actual four-dimensional SU(2) Wilson lattice gauge theory.

The audit also records three independent corrections. First, an exact Fricke trace identity shows that distinct cyclic single-trace words on SU(2) are linearly dependent, invalidating the printed linear-independence proof step of a finite-torus no-closure argument; the length-(L+4) double-staple term reduces to a product of loop traces minus the length-(L+2) split trace. Second, the printed proof of frame covariance does not invoke the two-frame source-condition hypothesis once frame-list Ward and annular hypotheses are assumed; the hypothesis is proof-redundant at that conditional level, although the printed theorem still lists it and the hypotheses themselves require well-posed classes. Third, exact finite-testbed certificates (a four-dimensional Z2 open box, a periodic two-torus Z2 model, a finite nonabelian Q8 model, and single-plaquette moment pencils) demonstrate non-identifiability under finite truncations with explicit positive perturbations, but none of them can establish or refute the uniform analytic source condition for actual four-dimensional SU(2) Wilson theory.

## 1. Source lock

The primary definitions read:

- **(SD) definition:** for the finite field set consisting of renormalized curvature-frame components, their first derivative fields and Ward words, the cutoff cumulants satisfy a uniform signed cumulant bound with a continuous seminorm on Schwartz space, with no condition on test supports; mixed moments satisfy joint Schwartz bounds uniformly in cutoff and volume; fixed-test pairings converge along the common extraction; limits are translation invariant, hypercubic-covariant with tensor laws, and satisfy the derivative rule.
- **Printed verification:** only scalar spectators plus one separated frame/Ward/derivative insertion are covered, together with a restricted two-frame statement (separated across a coordinate hyperplane; the proof uses a separated two-point bound).
- **Consumer theorem:** the Euclidean covariance clause explicitly assumes, in addition, (SD) for lists with two frame insertions and scalar spectators, the Ward identity on one-frame-plus-scalar lists, and the annular condition on those lists. The admissible-test dictionary excludes two-frame-plus-scalar lists and routes them through these assumptions.

Consequently the exact missing analytic lemma is a uniform separated product-piece bound for two frame insertions plus scalar spectators, together with its decomposition/convergence consequences. The leaf is open, not false, for actual Wilson theory.

## 2. Quantifiers, constants and redundancy

No numerical constant attaches to the source condition. Constants quoted in consumer cards belong to separate gap, torus and Wall-II routes (for example, constants `1708/25`, `3416/3425`, rate bounds, and finite-torus thresholds); they must not be migrated onto the frame leaf.

A line-by-line proof audit finds no occurrence of the source condition in the printed proof of the frame-covariance clause. The proof uses scalar canonical contact, the assumed Ward identity and annular condition on one-frame-plus-scalar lists, the covariance and all-lists frame theorems, and the separately assumed all-list extension. Thus, conditional on the Ward and annular hypotheses, the two-frame source condition is not load-bearing in that proof step. Caveats: the printed theorem states it; the well-formedness of the off-dictionary hypotheses is itself part of the missing estimate; and the annular condition is only conditionally derivable from the source condition plus an unproved non-scalar spectral gap.

## 3. Fricke trace identity and finite-volume repair

For all matrices A, B in SL(2,C) (hence SU(2)), with C = B A B^{-1}, Cayley-Hamilton gives C + C^{-1} = tr(C) I, so
\[
\operatorname{tr}(ABA^{-1}B^{-1})+\operatorname{tr}(ABAB^{-1})
 =\operatorname{tr}(A(C^{-1}+C))
 =\operatorname{tr}(A)\operatorname{tr}(B)
 =\operatorname{tr}(A^2)+2
 =\operatorname{tr}(A^2)+\operatorname{tr}(I).
\]
The four cyclic words `ABA^{-1}B^{-1}`, `ABAB^{-1}`, `A^2`, `I` are distinct. Hence distinct cyclic single-trace words are not linearly independent functions on SU(2)^E, and the printed independence proof step for the finite-torus marked loop-equation no-closure claim is invalid. For loop holonomies M = UA and N = UB_P, the trace product identity gives
\[
\operatorname{tr}((UA)(UB_P))
 = \operatorname{tr}(M)\operatorname{tr}(N)-\operatorname{tr}(A^{-1}B_P)
 = W(C)W(P)-\operatorname{tr}(A^{-1}B_P),
\]
so the length-(L+4) double-staple single-trace term reduces to a product of shorter loop traces minus the length-(L+2) split trace; it is not an independent single-trace boundary. On a finite four-torus, an L2-orthogonal projection construction nevertheless yields a strictly positive normalized perturbation of the finite-volume Wilson measure that preserves every observable in any prescribed finite-dimensional space while changing a chosen physical Wilson loop by an explicit positive amount. That is a finite-volume truncation statement, not a continuum or source-condition result.

## 4. Finite-testbed scope

Exact finite-model certificates verify: all link Schwinger-Dyson/IBP identities on a four-dimensional Z2 open box; explicit positive non-Gibbs perturbations preserving truncated loop moments and retained rows while changing a longer loop; exact single-plaquette nonzero-coupling moment intervals and positive spurious solutions; and periodic/nonabelian finite-group toy perturbations. These results are valid in their stated finite model classes. They do not address the uniform-in-volume analytic source condition, the continuum limit, reflection positivity in the continuum, existence, mass gap, or any Clay target. In particular, a perturbation satisfying a finite truncated lattice loop system is not a perturbation of a printed source-condition truncation (there is none), and the campaign kill-test phrasing must distinguish these objects.

## 5. Verdict

- Source condition and reduced-form theorem cards are **proved conditionally on printed standing hypotheses**; exact algebraic and finite-model statements are **proved in their finite scopes**.
- The two-frame-plus-scalar source condition for actual four-dimensional SU(2) Wilson theory is **open**; the exact missing lemma is the uniform separated product-piece bound.
- The finite-torus single-trace no-closure proof step is **erratum**: proof invalid, conclusion not refuted, length-(L+4) argument superseded by Fricke reduction and length-(L+2)/L2-projection repairs.
- No finite testbed proves or refutes the actual-Wilson frame source condition; all actual-Wilson existence, mass-gap, continuum and Clay statements remain open.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
