# Two-frame source condition: exact missing piece bound, finite positive obstructions, proof-redundancy audit, and a Fricke rewrite of the marked loop-equation boundary

## Summary

We isolate the exact source-condition statement needed for two curvature-frame insertions together with scalar-sector spectators in the Euclidean covariance theorem for the four-dimensional Wilson theory as a single separated product-piece bound `(PB2)`. All other clauses (joint Schwartz bounds on separated classes, convergence of pairings, translation invariance, hypercubic covariance, and the derivative rule) follow from `(PB2)` through the existing general decomposition and transfer lemmas. We show that `(PB2)` cannot be derived from the printed two-frame covariance bound, the one-frame-plus-scalar bounds, the scalar joint Schwartz bounds, positivity/reflection positivity, or the three-source conditional third-cumulant bound alone: two exact finite positive probability models (a strictly positive parity-coupling perturbation and a two-step martingale model with zero conditional third cumulant but nonzero global third moment) certify the failure of any such derivation. We also audit the printed proof of the Euclidean covariance theorem: its proof of clause (iii) never invokes the two-frame source condition; the hypothesis is needed only to make the off-dictionary two-frame-plus-scalar pairings in the Ward and annular hypotheses well-formed (or can be replaced by a separate existence assumption). Finally, the SU(2) Fricke/Cayley-Hamilton identity rewrites the length-`L+4` double-staple trace in the colour-marked lattice loop equation as a product of two shorter loop traces minus the length-`L+2` split trace, so the claimed irreducible length-`L+4` boundary does not stand; non-closure on the linear span of single-trace observables of length at most `L` survives via the length-`L+2` split trace (and the degree-2 product).

## 1. Exact statement isolated

The source condition in the separated form used by the paper has, for a finite list of two frame-type fields `Psi_1, Psi_2` (renormalized curvature-frame components, Ward words, or first derivative fields) and `m` scalar-sector fields `Phi_1,...,Phi_m`, with each frame slot at distance at least `d0 > 0` from every other point:

1. a uniform joint Schwartz bound `|S_a[list; F]| <= C(d0, list) Q_q(F)` for all cutoffs and volumes on tests supported in that separated class;
2. convergence of all fixed-test pairings and of pairings with multipliers/lattice differences/tensored tests along a common extraction;
3. translation invariance, `B4` covariance with the tensor laws, and the derivative rule for the limits.

The paper's verification proposition covers only (i) one frame insertion plus scalar spectators and (ii) two frame insertions with no scalar spectators. Its admissible dictionary explicitly allows only at most one non-scalar field, or exactly two non-scalar fields and no other field. The formal proof ledger likewise has no piece bound for two frame insertions plus scalar spectators. Hence the two-frame-plus-scalar case is genuinely assumed rather than proved.

## 2. Reduction to one sub-lemma

The already-proved decomposition lemma writes every separated test as a convergent sum of separated boxed product pieces (blocks of side `3 min(d0/20, 1)`, each inserted block at distance at least `d0/2` from every other block) with summable weights. The bound-transfer and diagonal-extraction lemmas are quantified over arbitrary lists and insertion patterns and depend only on a single product-piece bound. Consequently all clauses above reduce to:

**`(PB2)`** For every fixed finite list `(Psi_1, Psi_2, Phi_1,...,Phi_m)` and fixed `d0 > 0`, there is `K(d0, list)` such that every separated boxed product piece satisfies
`|S_a(Psi_1(u_1) tensor Psi_2(u_2) tensor Phi_1(v_1)...Phi_m(v_m))| <= K prod_i max(C1(u_i), nu1_9(u_i)) prod_j nu1_9(v_j)`
uniformly in cutoff and volume.

`(PB2)` is the exact minimal missing sub-lemma. A sufficient analytic strengthening is the pair of estimates `(H_var2)` a uniform variance bound for `Var(Psi_2(u_2) F_sc)` and `(H_UV2)` an averaged ultraviolet birth/localized-piece bound for the mixed product source `Psi_2 F_sc` against `Psi_1`; these feed the existing frame two-point covariance theorem with `A = Psi_1` and `F = Psi_2 F_sc`.

## 3. Why the printed inputs do not imply `(PB2)`

The printed analytic inputs at a product piece are the two-frame covariance bound at separated supports, the one-frame-plus-scalar bound, the scalar joint bounds, positivity/reflection positivity, and the three-source conditional third-cumulant bound. None controls the target three-source moment:

- **Parity-coupling positive perturbation.** On `{+-1}^{m+2}` with variables `X,Y` (frame slots) and `Z_1,...,Z_m` (scalar spectators), compare the uniform measure `w_0 = 2^{-(m+2)}` with `w_eps(v) = (1 + eps X Y Z_1)/2^{m+2}`, `0 < eps < 1` (at `eps = 1/2` weights are `3/2^{m+3}` and `1/2^{m+3}`, all strictly positive and summing to 1). Every Walsh-subset moment except `{X,Y,Z_1}` is identical to the uniform reference; in particular all one-frame-plus-scalar moments, all two-frame-only moments, and all scalar moments agree. Single-slice reflection positivity holds by the exact Gram factorisation with positive weights. Yet `E[XYZ_1]` changes from `0` to `eps`. No derivation from the printed one- and two-source bounds can therefore give `(PB2)` without an additional joint estimate.
- **Martingale conditional-cumulant model.** On the four equiprobable atoms with `XYZ = +1` in `{+-1}^3`, with `G = sigma(Y)`, one has `E[X|G] = E[Z|G] = 0`, `E[Y|G] = Y`, `Cov(X,Z|G) = Y`, and conditional third cumulant `kappa_3(X,Y,Z|G) = 0` almost surely, while all global pair moments vanish and `E[XYZ] = kappa_3 = 1`. The law of total cumulance attributes this to the cross term `Cov(E[XZ|G], E[Y|G]) = 1`. A scaled family shows separate `L1`/`L2` aggregate bounds do not control the product. Thus even the printed conditional third-cumulant bound alone cannot supply `(PB2)`.

A route through the existing covariance machine with `A = Psi_1`, `F = Psi_2 F_sc` would additionally require a uniform coincident-frame variance `E[Psi_2(u_2)^2 F_sc^2]` (not controlled by the separated two-frame bound) and a two-frame-plus-scalar-product source class in the averaged ultraviolet localization theorem (which explicitly stops at one frame slot with a fixed scalar product or three first sources and disclaims additional complex tensor-source families).

## 4. Redundancy audit of the Euclidean covariance proof

The printed proof of clause (iii) of the Euclidean covariance theorem contains no occurrence of the two-frame source condition, its definition or verification proposition, or the two-frame covariance theorem. It cites the annulus theorem, the derivative-field lemma, the normalized-frame covariance theorem, the all-frame-lists proposition, the nonzero-traceless-insertion proposition and the covariant-operations lemma; the proofs of all six contain no two-frame source-condition use. The remark that the annular condition on one-frame lists follows under the two-frame source condition plus a spectral gap on the one-frame reconstruction is a sufficiency route not used in clause (iii), which assumes the annular condition directly.

The redundancy is conditional: relative to the paper's admissible dictionary (at most one non-scalar field, or two non-scalar fields with no spectators), the Ward and annular hypotheses on lists with one frame insertion plus scalar copies involve two-frame-plus-scalar pairings. The two-frame source condition is what makes those pairings exist and converge along the extraction. Removing it from the theorem statement is therefore valid for the implication proof only together with a replacement existence/well-posedness hypothesis for those off-dictionary pairings; the frame Ward identity and frame annular condition remain independent open hypotheses.

## 5. Fricke rewrite of the marked loop-equation boundary

For all `SU(2)` matrices `M, N`, Cayley-Hamilton `M + M^{-1} = tr(M) I` gives
`tr(M) tr(N) = tr(MN) + tr(M^{-1}N) = tr(MN) + tr(M N^{-1})`.
With `M = U A`, `N = U B_P`, one has `tr(M^{-1}N) = tr(A^{-1}B_P)`, hence
`tr((UA)(UB_P)) = W(C) W(P) - tr(A^{-1}B_P)`.
Substituting in the colour-marked lattice loop equation `(3/4)<W(C)> = (beta/8) sum_{P ni e}(<tr(A^{-1}B_P)> - <tr(MN)>)` gives the exactly equivalent form
`(3/4)<W(C)> = (beta/8) sum_{P ni e}( 2<tr(A^{-1}B_P)> - <W(C)W(P)> )`.

Thus the length-`L+4` double-staple trace is not an irreducible boundary: it is a degree-2 product of shorter loop traces of lengths `L` and `4` minus the length-`L+2` split trace. The non-closure conclusion survives for the linear span of single-trace observables of length at most `L` (and for the loop-trace algebra truncated at generator length `L`) through the length-`L+2` split trace with coefficient `+beta/4 = 2(beta/8)`, and/or the quadratic product; it should not be proved by claiming an irreducible length-`L+4` boundary. For a single plaquette `C = P` (`L = 4`), the identity is `(3/4)<W(C)> = (beta/8)(4 - <W(C)^2>)` because `tr(M^2) = tr(M)^2 - 2`; the length-8 trace is completely redundant. The single-plaquette moment-cone theorems and finite-group finite-box testbeds are unaffected; the exact marked lattice identity itself is unaffected.

## 6. Verification and scope

A deterministic exact-arithmetic verification script checks the source line anchors, the proof-dependency scans, all parity-model moments and reflection positivity factorisations, the martingale conditional expectations and law-of-total-cumulance identity, the Fricke/Cayley-Hamilton identities and the loop-equation rewrite on exact Gaussian-rational `SU(2)` matrices, plus five corruption controls. It reports 116 PASS, 0 FAIL (exact rational arithmetic, no network).

**Scope.** The source audit concerns the printed and formal statements of the construction. The two countermodels are finite-dimensional positive probability models about moment bounds, not lattice gauge theories; the matrix checks are exact algebraic identities on `SU(2)`. No actual four-dimensional `SU(2)` Wilson theorem or counterexample is claimed. The two-frame-plus-scalar-spectator source condition for actual Wilson remains open, with exact minimal missing lemma `(PB2)` (equivalently the variance/ultraviolet package `(H_var2) + (H_UV2)`); no toy-model or finite-dimensional result is promoted to actual Wilson.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
