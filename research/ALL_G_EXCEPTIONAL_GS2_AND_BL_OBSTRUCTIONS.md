# Exceptional least-faithful one-link obstructions, GS2 non-reducibility, and Gaussian boundary-layer obstructions for all compact simple groups

## Summary

We record three exact structural results for arbitrary compact simple gauge groups and faithful
irreducible unitary representations: a complete order-three fixed-vector obstruction covering all
exceptional least-faithful irreps, a model-class no-go showing that four-dimensional posterior
score-covariance tails cannot be reduced to one-link/local bounds, and exact Gaussian obstructions
to the boundary-layer estimate at exponent $n'^3$. All statements are structural/one-link or
model-class; actual four-dimensional Wilson existence, mass gap and continuum targets remain open.

## 1. Order-three fixed-vector obstruction

Let $G$ be a compact connected simple Lie group and $\rho:G\to U(D)$ a faithful irreducible unitary
representation. If $(G,\rho)\ne(SU(2),V_{1/2})$, there exists $h\in G$ with $h^3=e$, $h\ne e$, and
$0<\dim V_\rho^h<D$. Then $S=\sum_{j=0}^5\rho(h)^j=6P_{V_\rho^h}$ is a sum of six group elements
(admissible six-staple matrix) and the one-link conditional density
$p_{S,b}(U)\propto \exp((b/D)\operatorname{Re}\operatorname{Tr}(\rho(U)S^*))$ satisfies
$$\lim_{b\to\infty}\frac1D\mathbb E_{p_{S,b}}[\operatorname{Re}\chi_\rho(U)]
=\frac{\dim V_\rho^h}{D}<1.$$
The only exception is the SU(2) fundamental representation, for which every nonidentity order-three
element has no fixed vector.

Explicit exceptional least-faithful witnesses:
- **F4 26:** a maximal-torus order-3 element with angles $(2\pi/3,2\pi/3,2\pi/3,0)$ has fixed space
  of dimension 4 (exact weight count: two zero weights, two vector weights $\pm e_4$, no spin-16
  weight); limiting normalized mean $4/26=2/13$.
- **E6 27:** the same element through $F_4\subset E_6$ and $27|_{F_4}=26\oplus1$ gives dimension
  $5$ and limit $5/27$.
- **E7 56:** the same element through $F_4\subset E_6\subset E_6\times U(1)\subset E_7$ and
  $56|_{E_6\times U(1)}=27\oplus27^*\oplus1\oplus1$ gives dimension $12$ and limit $12/56=3/14$.
- **E8 248 (adjoint):** the image of $(I_{E_6},\omega I_3)$ in $E_6\times SU(3)\subset E_8$ has
  order three and centralizer $E_6\times SU(3)$, fixed-space dimension $86$, limit
  $86/248=43/124$.

For adjoint-type groups and any nonidentity order-three torus element, the fixed space is
$\operatorname{Lie}C_G(h)$ of dimension $c(h)<d_G$, giving limit $c(h)/d_G<1$; for SU(N) adjoint
balanced residues give $c=\sum n_i^2-1$ and limits $1/4$ (N=3), $1/3$ (N=4,5,10), tending to $1/3$.

## 2. Posterior score-covariance non-reducibility

For the GS2/(M1) posterior covariance tail, an independent all-groups covariance theorem supplies
explicit one-link constants $q_G(r)\le Dr/\sqrt{a_G+D^2r^2}$ and prefactors $K_{G,b}$, reducing
GS2 to a dimensionless decay statement with collective constant $A_G$. This cannot be reduced to
one-link/local finite-dimensional hypotheses: in an explicit two-level model with a global sign
$S$, fine variables $X_e$ with densities within $1\pm\delta$ of uniform, and coarse variables $Y_e$
with conditional densities within $1\pm\kappa$ of uniform, balanced coarse configurations $Y$ have
posterior sign probability exactly $1/2$ and exact score covariance
$$\operatorname{Cov}_{\pi_Y}(X_e,X_j)=\frac{\delta^2(1-\kappa^2)^2}{(1-\delta^2\kappa^2)^2}>0$$
for every pair $e\ne j$, independent of separation and volume; the covariance column sum grows
linearly in the number of coarse sites. Thus a genuine collective global decay input is required.
The actual Wilson posterior covariance decay remains open.

## 3. Boundary-layer Gaussian obstructions

The reflection-positive block/fibre and coarse-product Gaussian models satisfy formal one-link
Gaussian/local-smoothing bounds with volume-independent constants, yet force
$$\Big\|\sum_x D_x\Big\|\ge\frac{\delta_{\rm RP}(N,V)V^2}{2}=\frac{15}{45632}(n')^4+o((n')^4),
\quad \varepsilon_X\ge\frac{15}{1472},$$
respectively
$$\Big\|\sum_x D_x\Big\|\ge\delta_{\rm prod}(N,V)V^2=\frac{15}{4336}(n')^4+o((n')^4),
\quad \varepsilon_X\ge\frac{15}{271},$$
with $N=L^4$, $V=m^4$, $L=2m+4$, $n'=2m$. These group-independent obstructions remain decisive
for any proof of the boundary-layer bound at exponent $n'^3$ or $p=1$ averaging from one-link,
reflection-positivity or coarse-product Gaussian inputs alone.

## 4. Scope

All results above concern one-link conditional densities, structural reductions, or model-class
obstructions. No actual 4D Wilson continuum, mass-gap, existence or Clay-level statement is proved
or refuted. Exact deterministic pure-standard-library checks accompany the results.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
