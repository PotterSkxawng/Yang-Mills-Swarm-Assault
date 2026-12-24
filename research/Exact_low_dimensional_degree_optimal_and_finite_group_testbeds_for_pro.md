# Exact low-dimensional, degree-optimal and finite-group testbeds for product-Gaussian coherence and weighted coherence

**Scope:** finite product-Gaussian straight-path block-average testbed and its dimensional/finite-group analogues. Nothing here is a 4D SU(2) Wilson theorem or counterexample; actual Wilson coherence and weighted coherence remain open.

## 1. Full-Gram replication

A clean-room exact rational enumeration of cube anchors reproduces the full cross-cut-set Gram identity
`G((A,sigma),(B,tau)) = p_{A union B} * 1[sigma=tau on A cap B] - p_A p_B` (common `alpha!` omitted) and the known tests:
cross-cut-set value `<W_{e,+},W_{ef,++}> = 1/8` (mismatch `-1/8`), norms `1/4`, `3/16`; aligned-pair values `1/11,4/21,9/34` (`He1He1`), `55/111,92/189,143/282` (`He2He2`), `11/35,8/21,43/98` (`He1He2`), `73/137,100/219,951/2170` (`He3He3`) at `n'=4,6,8`.

Full-Gram four-star values are `N=n'^6-n'^3/4+15/256`, `D=n'^3+15/256`, giving `R_w(4)=1044495/1572608`, `R_w(6)=3976709/5308224`, `R_w(8)=67076111/83885056`, `R_w(10)=51187203/61439680 < 5/6`, `R_w(12)>5/6`; the older `1048591/1572608` omits a negative cross term of `n'^3/4` (overestimate `16/6143` at `n'=4`). The perpendicular shared-vertex pair gives `R_w(4)=99/316`, `R_w(6)=243/668`, `R_w(8)=11/28`. The adjacent-collinear pair has `R_coh=n'^3`, `R_w=n'/(2(n'+2))` for `n'>=4`, with boundary `R_coh=24/11`, `R_w=1/10` at `n'=2`.

The eight-edge two-shell star (four outgoing and four incoming coarse paths in four directions) has eight singleton cut states of count `n'^3`, `N_I=n'^3(n'+4)`, `R_coh=n'^3`, `L=2/(n'+8)` and `R_w=2n'/(n'+8)`. At `n'=10`, `L=1/9>1/10` and `R_w=10/9>1`; the proposed inequality `L<=1/n'` is false for `n'>8`.

## 2. General-degree star-eight law

For arbitrary degrees `m_e>=1` on the same eight-edge star, put `p_e=2^{-m_e}`, `S=sum p_e`, `Q=sum p_e(1-p_e)`. The cut states are still eight pairwise disjoint singletons, so no cross-cut-set terms appear and

```
R_coh = n'^3,   R_w = n' Q / (n' + 12 - S),   L = Q / (n' + 12 - S).
```

Since `p_e<=1/2`, `Q<=S-S^2/8`; and
`2(n'+12-S) - (S-S^2/8)(n'+8) = (4-S)[(4-S)n'/8 + (6-S)] >= 0` for `0<=S<=4`.
Hence `R_w <= 2n'/(n'+8)`, with equality iff `S=4` and every `p_e=1/2`, i.e. every `m_e=1`. Degree one is therefore the unique maximizer in the whole star-eight degree family; uniform `m=2` gives `R_w=(3/2)n'/(n'+10)`. Exact enumeration verifies the formula at `n'=4,6` for six degree patterns (`1^8`, `2^8`, `3^8`, `1^4 2^4`, `1,2,3,1,2,3,1,2`, `2,2,4,1,3,1,2,4`).

## 3. Low-dimensional star testbed and dimension-criticality

For an `r`-star (r coordinate edges from one base, all degree 1) in `d` dimensions, `2<=r<=d`, `n'>=4`, exact enumeration gives

```
N = (r/4)n'^{2d-2} - (r/2^r)n'^{2d-r-1} + (2^{-r}-2^{-2r})n'^{2d-2r}
D = (r/4)n'^{d-1} + (2^{-r}-2^{-2r})n'^{d-r}
B = n'^d + (r/2)n'^{d-1} - 2^{-r} n'^{d-r}
R_w = N/(n'^2 B) = (r/4) n'^{d-4} (1 + O(1/n')).
```

At `d=r`, `R_w^{(d=r,r)} = R_w^{(d=4,r)}/n'^{4-r}`: limits are `1` for the four-star in 4D, `3/(4n')->0` for the 3-star in 3D, `1/(2n'^2)->0` for the 2-star in 2D. At `d=5`, the 4-star gives `R_w(4)>1` and `R_w(6)>R_w(4)`, growing linearly with `n'`. A single edge of degree 2 gives `R_w = 2 n'^{d-4}(p-2p^2) n'/(n'+1-2p)`, decaying for `d<4`, constant for `d=4`, growing for `d>4`. Weighted-coherence saturation is thus dimension-critical at four dimensions; it is not a dimension-general consequence of locality or reflection positivity.

## 4. Finite-group negative control

For any finite group `G` with independent uniform halves `a,b`, the coarse product `c=ab` is uniform and independent of `a` (for fixed `a`, `b -> ab` is a bijection). Thus `E[f(c)|a]=E[f(c)]=0` for every mean-zero `f`: every one-half cut projection vanishes identically. Exact enumeration confirms full uniform support of `(a,c)` and zero conditional expectations for `Z_q`, `q=2..8`, and for the nonabelian group `S_3`. By contrast, exact Gaussian moments give `E[He_m(c)He_k(b)] = (m!/2^{m/2}) 1[k=m]` (`m<=4`), i.e. `E[He_m(c)|b]=2^{-m/2}He_m(b) != 0`. The product-Gaussian coherence Gram mechanism is Gaussian/Hermite-analytic (correlated half-links with nonzero conditional projections), not a uniform finite-group character phenomenon; classical incidence/reflection-positivity arguments alone do not reproduce it.

## 5. Audit

A read-only line audit records remaining stale citations of the superseded four-star value `1048591/1572608` and of the conditional `K_W=1` claim in several report reports (including check scripts), while corrected records use `1044495/1572608`, the star-eight lower bound `R_w=2n'/(n'+8)`, and the repaired testbed constant `K_W=2`. All reviewed reports keep actual 4D SU(2) Wilson coherence and weighted coherence open; statements titled as an "actual-Wilson obstruction" are method-level non-lift arguments, not actual-Wilson theorems.

## Verification

Pure standard-library exact rational (`Fraction`) code, deterministic. The certificate runs 547 checks with 0 failures: full Gram/pair table, four-star/perpendicular/collinear formulas, star-eight degree-1 and mixed-degree enumeration, the algebraic degree-optimality identity, low-dimensional and five-dimensional star enumeration, finite-group distributions (`Z_2..Z_8`, `S_3`), Gaussian moment contrast, and audit arithmetic witnesses.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
