# Product-Gaussian coherence: vertex reduction, exact two-path closure, and 4-edge certificate

**Scope:** product-Gaussian testbed and finite exact computations; no actual 4D SU(2) Wilson theorem is claimed.

## 1. Vertex-reduction theorem

For a fixed coarse Hermite multi-index `α` on a support `S` of coarse straight paths, let `N_{A,σ}≥0` be the count of cut-cube anchors with cut set `A` and signs `σ` (the only exact geometric input used is the cut-sign conservation law `Σ_{A∋e,σ_e=s} N_{A,σ} ≤ n'^3`). With `p_e=2^{-α_e}`, `p_A=∏_{e∈A}p_e`, the exact coherence ratio is `R_coh=Q/D` where
`Q(N)=Σ N_C N_{C'}[p_{A∪A'} 1_{agree}−p_Ap_{A'}]` and `D(N)=Σ N_C p_A(1−p_A)`.
The kernel is the Gram matrix of the leakage polynomials `W_C`, hence `Q` is convex and `D−Q` is concave on the polytope `P_S={N≥0: M_{e,s}(N)≤n'^3}`. A concave function attains its minimum at a vertex; so `C_*=1` (`R_coh≤n'^3`) reduces to a finite vertex inequality.

## 2. Exact closure for supports of at most two paths

For `|S|=2` the constraint matrix has two row blocks with at most one `1` per column per block (a bipartite incidence matrix after adding a root for singletons), so it is totally unimodular and `P_S` is integral. Every vertex is a disjoint-support `{0,1}` packing; cross Gram entries between disjoint supports vanish, so `Q=D` at every vertex. By concavity `D−Q≥0` on all of `P_S`. Hence `R_coh(He_α)≤n'^3` for every coarse Hermite monomial supported on at most two paths, for all `α_e≥1` and all legal no-wrap tori (equality `=n'^3` at collinear pairs). An exact `Fraction` enumeration of all 33 vertices of `P_2` confirms max `R=1`.

## 3. Certified finite checks beyond two paths

- Fractional vertices already appear at `|S|=3` (odd-cycle pair states with weight `1/2` give `R/n'^3=5/6`; hypergraph cycles give `1/3,2/3`), but sampled vertices for `|S|=4,5` (13,201 feasible vertices at `k=4`; 15,000 samples at `k=5`) still satisfy `R≤n'^3` and the stronger pointwise vertex bound `(GN)_C≤G_CC`.
- Exact rational evaluation of the top 4-edge geometric configuration (support `{((0,0,0,0),0),((0,0,0,−2),3),((0,0,0,0),1),((0,2,0,0),1)}`, `α=(3,3,2,3)`, `n'=4`) gives `R_coh/n'^3=5497519/5540848=0.9921800778…<1`.
- An independent 400-trial search over 4-8 edge supports, `n'=4`, `α∈{1,2,3}^k` finds no `R_coh>n'^3` (max `0.81324`).

**Status:** the abstract vertex inequality for `|S|≥3` and the general product-Gaussian sharp constant `C_*` remain open with the proved bracket `1≤C_*≤2` (no counterexample); actual 4D SU(2) Wilson coherence and all downstream fibre/weighted-coherence targets remain open.

*Credits: earlier report/159/166/171 and earlier report/116/117/356/360/363/376 (internal); no external material used.*

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
