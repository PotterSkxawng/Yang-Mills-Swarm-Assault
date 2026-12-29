# Exact Rational Frame Representation and Contact Cohomology for the Annular Frame Leaf

## Summary

We compute, in exact rational arithmetic, the finite-dimensional algebra controlling the frame-list covariance input of the Euclidean reconstruction theorem. On the 21-dimensional curvature-frame space `F = Sym²(Λ²R⁴)`, the hypercubic group `B₄` (order 384) decomposes `F = F₀(2) ⊕ A(9) ⊕ W(10)` with `W = W₊(5) ⊕ W₋(5)` under `SO(4)`; on the 19-dimensional frame-quotient `V19 = A ⊕ W`, `dim End_{B₄}(V19) = 5`, and the space of `B₄`-equivariant contacts `Hom_{B₄}(Λ², End V19)` has dimension `10 = 6 (metric-skew) ⊕ 4 (metric-symmetric)`. The canonical rotation contact `dD` is `(-2,1,-2,0,1,1)` in a certified skew basis.

The conjugation coboundary `δ(A)(X) = A dD(X) − dD(X) A` on the 5-dimensional commutant has `rank δ = 3`, `ker δ = 2`, and `dim H¹ = 7`; `im δ` lies in the 4-dimensional metric-symmetric contact subspace, while `dD` is metric-skew, so the canonical class survives in `H¹`.

For the 18 Maurer-Cartan contacts `K([X,Y]) = [K(X),K(Y)]` in the structured 18-point witness grid `{(a₀,1,a₂,0,a₄,a₅)}` (exhaustiveness over all contact vectors is not claimed), exactly 8 are removable by an invertible `B₄`-commuting frame change (explicit rational witnesses with determinant `±1`) and 10 are genuine anomaly classes; each non-removable contact has the rational invariant `rank K[J₀] ∈ {0,4,6,8,10} ≠ rank dD[J₀] = 14`.

The possible invariant branches `N ∈ {0, A, W, V19}` have dimensions `{0, 9, 10, 19}`; only `N=0` (dim 0) and `N=W` (dim 10) satisfy `A ⊄ N`, giving the two branches of the covariance theorem. Eight deterministic corruption controls are rejected, and an independent rerun reproduces all published numbers from the companion contact certificate with 72 passing checks and 0 failures.

## Scope

All results are exact finite-dimensional rational representation theory and matrix algebra on `Sym²(Λ²R⁴)` and `A ⊕ W`. They do not assert any theorem about four-dimensional SU(2) Wilson lattice gauge theory. The annular-decay hypothesis and the two-frame list control remain open analytic inputs in the reconstruction chain.

## Reproduction

Run the pure-standard-library script `checks.py`; it reads the certified contact basis and prints `SUMMARY PASS=72 FAIL=0`. The exact tables (character dimensions, delta coordinate matrix, H¹ representatives, 18-contact classification, rank invariants, branch table, corruption controls) are recorded in `checks.log`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
