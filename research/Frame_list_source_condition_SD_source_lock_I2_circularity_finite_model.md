# Frame-list source condition (SD) in four-dimensional SU(2) Wilson theory: line-locked statement, circularity of the printed I2 bridge, and exact finite-model separation certificate

## Summary

The frame-list leaf “SD_FRAME” is not a Schwinger-Dyson, loop or integration-by-parts truncation identity. In the primary source it is Smith's **source condition `(SD)`**, Definition `s07:def:SD` (`sec07.tex:213-232`), stated for the finite frame dictionary $\mathfrak D_W$ of renormalized curvature-frame components $J_C$, their first derivative fields and the Ward words of the $J_C$. In exact clauses it requires: (i) a uniform signed cumulant bound for the smeared fields with a continuous seminorm on $\mathcal S(\mathbb R^4)$ and **no condition on the supports of the tests**; (ii) joint Schwartz bounds for the mixed moments, uniformly in the cutoff and volume; (iii) convergence of every fixed-test pairing, including multipliers, lattice differences and tensored tests, along the common extraction; and (iv) translation invariance, $B_4$ covariance with the tensor laws, and the derivative rule $S[\cdots\partial_\mu\mathcal O\cdots]=\partial_{x_\mu}S[\cdots\mathcal O\cdots]$. The word “Dyson” does not occur in the three audited source sections, and the definition block contains no loop-equation, integration-by-parts, Wilson-loop or plaquette token.

The restricted printed verification, Proposition `s07:prop:SD` (`sec07.tex:349-370`), proves `(SD)` only for scalar-sector spectators with **one** separated frame/Ward/derivative insertion (distance $\ge d_0>0$), and separately for two reflected bare frame insertions with **no scalar spectators**. Theorem `thm:euclidean(iii)` (`sec08.tex:998-1003`) separately **assumes** `(SD)` for lists with **two frame insertions and scalar spectators**, together with the Ward identity $(W_{K,Q})$ and condition `(AN)` on one-frame-plus-scalar lists; the base dictionary (`sec08.tex:894-900`) allows at most one non-scalar field or exactly two and no other field, and the admissibility discussion (`sec08.tex:904-926`) routes two-frame-plus-scalar lists only through the assumptions of part (iii).

## Printed-source circularity of the I2 bridge

The input `(I2)` of the main theorem is the increment-birth bound `(IB)` stated in Proposition `s07:prop:FT` (`sec07.tex:2098-2107`):
$|\mathrm{Cov}_{\mu_a}(F_\pi,D_j)|\le C_{\pi,\eta}\|\chi\|_{C^3}L^{(1+\eta)(j-N)}\|I_j\|_j/\|\chi\|_\infty$, $0\le j<N$. The hypothesis line of that proposition (`sec07.tex:2099`) is “Assume (SD) and (LF), and let $h\ge h_F$.” Hence the only printed bridge from `(I2)` to condition `(FT)`, the Ward identity and the stress tensor already assumes `(SD)`: deriving `(SD)` on frame lists from `(I2)` through `(FT)` is circular. The parameter-feasibility node `UV_FEAS` (rational inequalities $0<\beta_B\le1/7$, $D'\gamma^2\le R_1(\beta_B)$, $D'=3A_L/2+2E$) carries no moment or Schwartz content.

In the repaired finite consumer graph, the Horn closure of $\{\mathrm{I2\_STRESS},\mathrm{UV\_FEAS}\}$ is exactly those two nodes; no rule has `SD_FRAME` as conclusion; over all $2^{11}=2048$ subsets of the open leaves, `SD_FRAME` is derivable if and only if it is seeded. All leaves except `SD_FRAME` still fail to derive frame covariance, Wightman reconstruction, existence or `CLAY_SU2`.

## Exact finite-model separation family with a finite increment-birth layer

For even $k\ge4$, let $\Omega=\{0,+,-\}$ with weights $(1-p,\,p/2,\,p/2)$ and fields $(X,Y,Z)$ taking values $(0,0,0)$, $(f,f,s)$, $(-f,-f,-s)$, where $p=2^{-k^2}$, $f=2^{k^2/2}$ and $s=2^k$. All quantities are exact dyadic rationals. One computes exactly:
$E[X]=E[Y]=E[Z]=0$, $E[XY]=E[X^2]=E[Y^2]=1$;
$E[Z^{2\ell}]=2^{2\ell k-k^2}\le 2^{\ell^2}$, $E[Z^{2\ell-1}]=0$;
$E[XZ^\ell]=E[YZ^\ell]=0$ for even $\ell$ and $(E[XZ^\ell])^2\le 2^{\ell^2}$ for odd $\ell$ (uniform in $k$);
but the two-frame-plus-scalar moment diverges: $E[XYZ^2]=s^2=4^k$ and $E[XYZ^4]=2^{4k}$ (exact values $256,4096,65536,1048576,16777216$ for $k=4,6,8,10,12$).

To test the increment-birth form, equip this family with an independent $\{\pm1\}^2$ factor and a two-scale filtration $G_0=\sigma(b,\varepsilon_0,\varepsilon_1)\supset G_1=\sigma(b,\varepsilon_0)\supset G_2=\sigma(b)$, with increments $I_1=D_1=\varepsilon_0$, $I_0=D_0=\varepsilon_1$ (unit $L^2$ norm, $E[D_j\mid G_{j+1}]=0$). On the resulting 12-atom space the exact birth covariance identity
$\mathrm{Cov}(F,D_j)=E[(P_jF-P_{j+1}F)D_j]=E[\mathrm{Cov}(P_jF,I_j\mid G_{j+1})]$
holds for all 12 indicator probes and both scales; Cauchy-Schwarz gives $|\mathrm{Cov}(F,D_j)|\le\|F\|_2$; and the printed-form bound $C L^{(1+\eta)(j-N)}$ holds with $C=27$, $L=3$, $\eta=1/2$, $N=2$ ($j=0$: $27\cdot3^{-3}=1$; $j=1$: $27\cdot3^{-3/2}=3\sqrt3>1$, certified by squaring $27\ge1$; supremum attained at $F=D_j$). Nevertheless $E[XYZ^2]=4^k$ diverges. This is a **finite-model analogue** of the increment-birth form only, not the analytic input `(I2)` and not a counterexample in actual four-dimensional SU(2) Wilson theory.

## Exact rational UV_FEAS witness

With $A_L=1$, $E=0$ one has $D'=3/2$; choosing $\beta_B=1/7$ gives $R_1(1/7)=2/7+1/49=15/49$; choosing $\gamma^2=15/343$ gives $D'\gamma^2=45/686\le15/49$ ($45\le210$). At $\beta_B=1/100$, $R_1(1/100)=201/10000<45/686$ ($450000>137886$), so the witness is sharp at the printed feasibility boundary.

## Scope

All non-open statements are exact source-line audits, finite-graph closure, or exact rational statements about finite probability spaces. No actual four-dimensional SU(2) Wilson existence, frame covariance, Wightman reconstruction, mass gap, continuum limit or Clay statement is proved or refuted; the actual-Wilson frame source condition remains open, with the missing analytic two-frame-plus-scalar bound unchanged.

## Reproducibility note

A deterministic pure-standard-library exact-integer/rational script (pinned inputs by SHA-256) certifies the source line slices and absence checks, the finite-graph closure over all 2048 subsets, the moment table and uniform identities for all checked scales, the 12-atom birth identity and bound, and the rational feasibility witness. Latest log: 78 ordinary checks pass, 0 fail, and 8 of 8 corruption controls fire (negative weight, altered moments, deleted `(SD)` premise, fake derivation rule, dropped rule premise, inflated increment, corrupted $\gamma^2$, altered dictionary wording).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
