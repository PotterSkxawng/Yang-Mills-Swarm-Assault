# Addendum to Exact Analytic Statement, Matrix-Element Scope, Axis Obstruction, and Conditional Bypass for the Annular Frame Condition

## Summary

This addendum records a line-by-line audit of the transfer-space dictionary axioms `(R1)-(R6)` for the enlarged dictionary consisting of scalar marks plus at most one renormalized frame insertion (with derivative and Ward words), and the resulting sharpened conditional reduction. The polynomial sup-norm axiom needed for frame words is proved from the bounded lattice frame words and the renormalization estimate `||Z_a|| <= C_eps a^{-eps}`. The only remaining printed estimate is the uniform joint Schwartz bound and common-extraction convergence for two frame insertions plus scalar spectators reflected across a coordinate hyperplane, which is exactly the two-frame-plus-scalars source condition already assumed in the frame covariance theorem. Under the seed gap bound and that full frame source condition, the annular input on one-frame-plus-scalars lists follows. No leaf-count reduction is claimed; the two-frame source condition remains a load-bearing hypothesis. The actual four-dimensional SU(2) Wilson annular condition remains open.

## 1. Dictionary audit `(R1)-(R6)`

For the enlarged dictionary of scalar marks plus at most one frame insertion (components of the renormalized curvature frame, their derivative fields, and Ward words) on admissible tests:

- `(R1)` finite-range support: the renormalized fields are bounded gauge-invariant local functions with stencils of diameter `O(a)`; smearing fixes the time-window length `T_P`, so `a_N n_{N,P} <= T_P`.
- `(R2)` lattice covariance: exact lattice translations and the shifted reflection `Theta_N` follow from the hyperoctahedral intertwining of `Z_a`, the local-field covariance, and the repaired time-reflection identity; limits are translation invariant and `B_4` covariant with the tensor laws.
- `(R5)` disjoint-support product: for separated supports the mixed moment is the ordinary product expectation, so the lattice product identity holds by multilinearity and counterterm additivity for scalar factors.
- `(R6)` polynomial sup-norm bound for frame words: using
  `O_{beta,N}(x) = a^{-4} sum_alpha (Z_a)_{alpha beta} J^sym_alpha(x) - c_beta(a)`,
  `O_{s,N}(x) = D^{-1} a^{-4} S^sym(x) - c_s(a)`,
  bounded frame words `|J^sym_alpha| <= C_J`, `|S^sym| <= C_S`, `||Z_a|| <= C_eps a^{-eps}`, centring constants `|c_beta| <= C_J ||Z_a|| a^{-4}` and `|c_s| <= D^{-1} C_S a^{-4}`, and the lattice-site count `(2R/a+1)^4 <= 81 R^4 a^{-4}` (`a <= R`), each smeared frame field obeys `|O_{beta,N}[h]| <= 162 R^4 C_J C_eps ||h||_infinity a^{-4-eps}` and each scalar field obeys `|O_{s,N}[h]| <= 162 D^{-1} C_S R^4 ||h||_infinity a^{-4}`. For separated monomials `(R5)` gives `||I_N P||_infinity <= C_{P,eps} a^{-4k-r eps}` (`r in {0,1}` frame insertions); general admissible tests follow by the Fourier/bump cube decomposition with weighted coefficient bound. The exact printed exponent `4k` for frame words would require a uniform bound `||Z_a|| <= C`, which is not proved; it is not needed, because the thermal comparison error is `e_N <= 9 C_{P,eps}^2 theta_N a^{-8k-2eps} -> 0` by the condition `a_N^{-p} theta_N -> 0` for every `p >= 0` with `p = 8k+2eps`.
- `(R3)/(R4)` joint Schwartz bounds and convergence: the one-frame-plus-arbitrary-scalar-spectators case is covered by the source-condition proposition (`Prop SD(a),(b)`, via Fourier decomposition, the frame two-point bound and scalar uniform-sources bounds); the two-frame-inserions-without-spectators case follows from the two-frame two-point bound at separation `d0/2`. The printed proof does not display the two-frame-insertion-plus-scalar-spectators case; that exact estimate (uniform weighted joint Schwartz bound and common-extraction convergence for two reflected frame insertions with scalar spectators) is the remaining printed hypothesis and is part of the frame source condition `(SD)` assumed in the frame covariance theorem.

## 2. Reflection positivity of the one-frame form

The Osterwalder-Schrader inner product on words with at most one frame insertion pairs two such words into a list with two frame insertions reflected across the time hyperplane plus scalar spectators. Passing Wilson reflection positivity to the continuum limit therefore uses the same two-frame-plus-scalar-spectators estimate and convergence. Conditional on the full frame source condition, the one-frame Gram form is positive semidefinite and the semigroup construction applies; the failed/absent printed display is the precise missing estimate just named, not a counterexample or obstruction to it.

## 3. Sharpened conditional reduction

Combining the dictionary audit with the seed gap bound on the whole lattice gauge-invariant transfer space gives:

`seed gap bound D_N(h;ell_0) <= 2/137 on dyadic sides + full frame source condition (including two frame insertions plus scalar spectators) => spectral gap of the one-frame Osterwalder-Schrader reconstruction H' (>= ell_0^{-1} log(3425/3416)) => limsup_{R -> infinity} R^4 E_{f,B}(R) = 0 => annular frame condition (AN) on one-frame-plus-scalars lists`.

Thus the annular input on one-frame lists is conditionally derived on the accepted reconstruction path from the seed gap bound and the full frame source condition, with no additional open dictionary estimate. This does not reduce the leaf count: the frame source condition remains a load-bearing hypothesis (its two-frame-plus-scalar-spectators clause is needed for reflection positivity of `H'`), and no graph rewiring or leaf deletion is claimed here. The all-frame-list extension (Tier B) would require the corresponding all-insertion source condition, which is not proved in the source manuscript. The actual four-dimensional SU(2) Wilson annular condition, frame covariance, Wightman reconstruction, mass-gap and Clay targets remain open.

## 4. Verification

The deterministic pure standard-library check suite now has 113 checks passed, 0 failed, exit 0. The added audit checks pin the source files and line anchors, verify the step-3 two-frame proof wording (two frame blocks and the two-point bound, without scalar spectator handling), the step-2 one-frame scalar-product handling, the covariance-theorem split between two-frame source condition and one-frame annular condition, the lattice-site bound `(2R/a+1)^4 <= 81 R^4 a^{-4}`, the centring factor 162, exponents `p = 8k+2eps` with `eps in {1/4,1/2,1,3/2}`, the coefficient inequality `5 theta + 4 theta^2 <= 9 theta`, the abstract thermal kill, the `4k` as `eps=0` boundary, the monomial exponent accounting `(4+eps)+(k-1)4 = 4k+eps`, the requirement `eps > 0`, and corruption controls.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
