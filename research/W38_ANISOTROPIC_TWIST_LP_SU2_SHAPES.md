# Ultratwist camp: complete anisotropic twisted-ratio classification and certified 2D SU(2) flux-sector spectra

**Theme:** block (principal-box flux/twist sector theory; computation and certification)
**Files in package:** `checks.py` (pure Python 3 stdlib, deterministic), `checks.log`
(93 PASS / 0 FAIL), `tables/twist_subset_lp.csv`, `tables/anisotropic_S2_unions.csv`,
`tables/boundary_kernels.csv`, `tables/su2_2d_shapes.csv`,
`tables/product_z2cubed_switching.csv`.

## 0. Summary

This note replaces lossy "minimum-twist" and cubic-only flux/twist bounds by a complete exact
linear-programming classification of every subset of the seven $Z_2^3$ centre twists, for arbitrary
anisotropic rectangular boxes (residual symmetry $S_3$, $S_2$, or trivial), and supplies certified
interval spectra of the exact solvable 2D SU(2) lattice gauge theory across shapes together with an
anisotropic flux-direction-switching truncation. All algebra is exact rational arithmetic with a
certified rational bracket for $\delta=e^{1/8192}-1$ of width $<10^{-80}$; all decimal spectra come
from directed-rounding interval arithmetic with explicit Bessel-tail majorants.

---

## 1. General anisotropic twisted-ratio theorem (`PROVED`, finite-N algebra)

Let $K=\widehat K=\mathbb F_2^3$ with pairing $k\cdot e\in\mathbb F_2$, $p_e=Z_e/Z\ge0$,
$\sum_e p_e=1$, $r_k=\sum_e(-1)^{k\cdot e}p_e\in\mathbb R$, $z=Z_0-1$, $\phi=\sum_{e\ne0}Z_e$,
$d_k:=1-r_k=2\sum_{e:\,k\cdot e=1}p_e$. No spatial symmetry is assumed. Walsh inversion gives
unconditionally for every finite $N,\beta$, aspect ratio and coupling anisotropy:
\[
p_0=\frac18\sum_k r_k,\qquad \sum_{k\ne0}d_k=8(1-p_0),\qquad
X=\log Z=\log\frac{1+z}{p_0}=\log(1+z+\phi),
\]
and $(B^\circ)\iff z+\phi\le\delta$. Put $P_{\rm allow}(A):=(\delta-A)/(1+\delta)$.

**Theorem 1.1 (all-subset LP and sharp threshold).** Fix a set $S\subseteq\mathbb F_2^3\setminus\{0\}$
of twist directions and bounds $r_k\ge1-\varepsilon_k$ ($\varepsilon_k\ge0$) for $k\in S$, and
$z\le A$. Then every compatible spectrum satisfies
\[
p_{\rm flux}=1-p_0\le\frac12\,C_S(\varepsilon),\qquad
C_S(\varepsilon):=\min\Bigl\{\sum_{k\in S}\varepsilon_k y_k:\ y_k\ge0,\
\sum_{k\in S:\,k\cdot e=1}y_k\ge1\ \ \forall e\ne0\Bigr\}.
\tag{1.1}
\]
If $\operatorname{rank}S=3$ then $C_S(\varepsilon)<\infty$, and $(B^\circ)$ is guaranteed exactly when
$\frac12 C_S(\varepsilon)\le P_{\rm allow}(A)$; if $\operatorname{rank}S<3$ there is a nonzero
$e\in S^\perp$ with $p_e=1$, every $r_k=1$ ($k\in S$), and $X=\log2>c$, so no threshold exists.
For uniform bounds $\varepsilon_k=\varepsilon$ one has $C_S(\varepsilon)=\varepsilon C_S$ with
\[
C_S=\min\Bigl\{\sum_{k\in S}y_k:\ y_k\ge0,\ \sum_{k\in S:\,k\cdot e=1}y_k\ge1\ \forall e\ne0\Bigr\},
\qquad
\varepsilon_{\max}(A,S)=\frac{2(\delta-A)}{C_S(1+\delta)}.
\tag{1.2}
\]
*Proof.* Summing $y_kd_k/2=\sum_e p_e\sum_{k:\,k\cdot e=1}y_k$ over feasible $y$ and using
$\sum_e p_e=1$ plus the constraints gives (1.1) (weak duality); the primal LP
$\max\{\sum_{e\ne0}x_e:\sum_{e:\,k\cdot e=1}x_e\le1\ \forall k\in S,\ x_e\ge0\}$ has the same value
by strong duality, and explicit primal vertices attain it (verified exactly in `checks.py` §2--3).
If $\operatorname{rank}S<3$, choose $e_*\ne0$ orthogonal to $S$; the probability vector
$p_{e_*}=\alpha$, $p_0=1-\alpha$ ($0<\alpha\le1$) gives $r_k=1$ for all $k\in S$ and
$X=\log(1/(1-\alpha))\to\log2$ at $\alpha=1/2>c$. Sufficiency is (1.1) with $p_{\rm flux}\le P_{\rm allow}$;
sharpness is provided below by explicit strictly positive rational kernels at $X=c$ and failing
1%-rescaled kernels. $\square$

**Theorem 1.2 (complete classification of all 127 subsets).** $\mathrm{GL}(3,2)$ has 10 orbits
on subsets of the 7 nonzero twists: 36 subsets in 4 orbits have rank $<3$ (blind, $C_S=\infty$), and
92 spanning subsets in 6 orbits have exact sharp constants:
\[
\begin{array}{c|c|c|c|c}
|S| & \#\text{ orbit} & \text{orbit representative} & C_S & K_S:=C_S/2\\ \hline
3 & 28 & \{1,2,4\}\ (\text{basis}) & 3 & 3/2\\
4 & 28 & \{1,2,3,4\}\ (\text{contains a line}) & 5/2 & 5/4\\
4 & 7 & \{2,3,4,5\}\ (\text{quadrangle}) & 2 & 1\\
5 & 21 & \{1,2,3,4,5\} & 2 & 1\\
6 & 7 & \{1,2,3,4,5,6\} & 2 & 1\\
7 & 1 & \{1,2,3,4,5,6,7\} & 7/4 & 7/8
\end{array}
\tag{1.3}
\]
Here labels are the nonzero vectors of $\mathbb F_2^3$ encoded $1,\dots,7$ (bitwise dot product);
all 127 subsets are reduced to these 6 values by `tables/twist_subset_lp.csv`. Thus a minimum of
three linearly independent twists is necessary and sufficient for any uniform bound, and the exact
sharp uniform thresholds are $r_k\ge1-2(\delta-A)/(C_S(1+\delta))$ for the six constants above.
The cubic $S_3$ class-unions recover the known $K_S=(3/2,1,1,5/4,7/8)$ table (checked exactly in
`checks.py` §2).

**Corollary 1.3 (unconditional untruncated-Wilson inequalities).** For actual finite-$N$ SU(2)
Wilson at every $\beta$, every rectangular anisotropic shape and every coupling anisotropy, the
identities above and every inequality (1.1)--(1.3) hold without truncation, threshold or symmetry.
In particular, for any three linearly independent measured twists,
$p_{\rm flux}\le\frac12(d_{k_1}+d_{k_2}+d_{k_3})$ only when flux lies in weight-1 sectors; the
exact LP value is $\frac32\varepsilon$ for uniform bounds. This is a law about any positive
centre-graded transfer spectrum; it does not prove any 4D SU(2) Wilson bound on $d_k$ or $z$.

---

## 2. Anisotropic boxes: residual $S_2$ (mixed aspect) and trivial symmetry (`PROVED`)

For a rectangular spatial $3$-torus with two equal sides (the mixed-aspect FVC tori $2S,S,S$ and
$2S,2S,S$), the residual cycle symmetry is $S_2$ (swap of two coordinates), not $S_3$. On
$\mathbb F_2^3\setminus\{0\}$ the five $S_2$ twist orbits are
$\{1,2\}$ (size 2), $\{3\}$ (size 1), $\{4\}$ (size 1), $\{5,6\}$ (size 2), $\{7\}$ (size 1).
Of the $2^5-1=31$ nonempty orbit-unions, exactly 20 have rank 3 and hence finite $C_S$; the five
inclusion-minimal spanning unions and their constants are
\[
\begin{array}{c|c}
S & C_S\\ \hline
\{1,2,4\},\ \{1,2,7\},\ \{4,5,6\},\ \{5,6,7\} & 3\\
\{1,2,5,6\} & 2
\end{array}
\tag{2.1}
\]
(all 31 rows in `tables/anisotropic_S2_unions.csv`; independent exact LP checks for small unions in
`checks.log` §3). Thus on $S_2$ tori a single weight-1 twist class $\{1,2\}$ is blind (rank 2);
adding any one of $\{4\}$ or $\{7\}$ gives a basis with $C=3$ (threshold
$\varepsilon_{\max}=2\delta/(3(1+\delta))=8.1375241\times10^{-5}$ at $A=0$), while the four-twist
union $\{1,2,5,6\}$ gives $C=2$ (threshold $1.2206286\times10^{-4}$). The all-seven threshold
$C=7/4$ is unchanged and remains the weakest uniform sufficient hypothesis. On a fully generic
orthorhombic box with all sides and couplings distinct the symmetry is trivial: every singleton
and every rank-$\le2$ subset is blind, and Theorem 1.2 applies verbatim via the 10 GL orbits.

**Class-wise (nonuniform) LP.** The dual value function $C_S(\varepsilon)$ in (1.1) is piecewise
linear; its exact vertices give class-weighted certificates. Examples: for the basis $S=\{1,2,4\}$
the unique minimal dual vertex is $y=(1,1,1)$, so
$p_{\rm flux}\le(d_1+d_2+d_4)/2$; with $d_1=d_2=\varepsilon_A$ and $d_4=\varepsilon_B$ this is
$p_{\rm flux}\le\varepsilon_A+\varepsilon_B/2$. For the quadrangle $S=\{1,2,5,6\}$ the dual
certificate $y=(1/2,1/2,1/2,1/2)$ gives
$p_{\rm flux}\le(d_1+d_2+d_5+d_6)/4=(\varepsilon_A+\varepsilon_B)/2$ under $S_2$ symmetry.
For all seven twists one has the exact identity $p_{\rm flux}=\frac18\sum_{k\ne0}d_k$, so in the
cubic class $p_{\rm flux}=(3d_1+3d_2+d_3)/8$, recovering the exact cubic facet; in the $S_2$
class the corresponding exact form is $p_{\rm flux}=\frac14(d_1+d_2+d_3+d_4+d_5+d_6+d_7)$ with
$r_1=r_2$, $r_5=r_6$ forced by symmetry. This quantifies anisotropy-induced twist compensation:
using only a minimum twist discards class information and gives strictly weaker certificates.

**Sharpness, boundary witnesses, corruption tests (`PROVED` rational certificates;
`COUNTEREXAMPLE` in the positive centre-graded class).** For each of the six spanning GL orbit
representatives `checks.py` constructs the exact rational primal optimizer $x$, normalises it to a
sector distribution and builds the strictly positive convolution kernel
$k(z)=\frac18\bigl(1+\sum_{e\ne0}\alpha_e(-1)^{e\cdot z}\bigr)$ with
$\alpha_e=\frac{\delta_{\rm pass}}{1+\delta_{\rm pass}}x_e/\sum x$. Every entry is positive, rows sum
to 1, all active $d_k$ equal $\varepsilon_{\max}$ exactly, and $Z=1+\delta_{\rm pass}<e^c$ using a
certified rational floor $\delta_{\rm pass}<\delta$. Rescaling $\delta\to1.01\,\delta_{\rm pass}$
gives the same positive kernel with all active $d_k$ equal and $Z=1.000123299>e^c$ (table
`tables/boundary_kernels.csv`), proving the threshold cannot be lowered. The rank-deficient blind
witness $p_0=p_4=1/2$ has $r_1=r_2=1$ exactly and $X=\log2>c$. Six corruption families
(negative probability, broken normalisation, declared-twist mismatch / missing factor 2, violated
twist bound, $X>c$ with $z=0$, wrong cubic orbit multiplicity 7 vs $3+3+1$) are all rejected by the
exact checker (`checks.log` §3). These are extremals of the positive centre-graded spectral class,
not actual 4D Wilson transfer matrices.

---

## 3. Certified 2D SU(2) lattice gauge theory across shapes (`PROVED` formulas; certified intervals)

On an $L\times T$ torus, the Wilson character expansion $e^{\beta\chi_{1/2}(g)}
=\sum_{m\ge0}a_m\chi_m(g)$ gives $a_m=(m+1)I_{m+1}(2\beta)/\beta$ and the exact lattice partition
\[
Z_F(\beta)=\sum_{m=0}^\infty \left(\frac{I_{m+1}(2\beta)}{I_1(2\beta)}\right)^{F},
\qquad F=LT,
\tag{3.1}
\]
with centre-parity flux sectors $Z_0=\sum_{m\ \mathrm{even}}x_m^F$,
$Z_1=\sum_{m\ \mathrm{odd}}x_m^F$, $x_m=I_{m+1}(2\beta)/I_1(2\beta)$, and twist ratio
$r=(Z_0-Z_1)/Z$. Because (3.1) depends only on $F$, uniform-coupling 2D SU(2) lattice gauge
theory on any rectangular torus has **exact area-only spectral dependence**; the apparent aspect
ratio cannot change the flux spectrum at fixed $F$ (verified: certified rows for $3\times4$ and
$2\times6$ at $F=12$, and $3\times8$ vs $4\times6$ at $F=24$, are identical). This is an exact
obstruction to shape-anisotropy claims in the 2D truncation and a sharp calibration of what 4D
shape dependence must add.

Directed-rounding interval arithmetic with the rigorous Bessel bound
$I_{m+1}(2\beta)\le\frac{\beta^{m+1}}{(m+1)!}e^{\beta^2/(m+2)}$, geometric tail majorants
($<10^{-35}$) and $x_m\le V_m/I_1$ gives certified brackets for the crossing
$X=\log Z=c$ for principal $F=2N^2$ ($N=1,\ldots,8$) and anisotropic shapes. Selected certified
values (full table `tables/su2_2d_shapes.csv`; all checks PASS):

| $L\times T$ | $F$ | $\beta_c$ | $z=Z_0-1$ | $\phi=Z_1$ | $r$ | $\varepsilon_{\rm flux}$ | $\varepsilon_{\rm neutral}$ |
|---:|---:|---:|---:|---:|---:|---:|---:|
|2×1|2|0.022098960295280|6.62337e-9|1.2207114e-4|0.999755887521|9.01090657|18.83266|
|4×2|8|0.699242342832851|7.78266e-10|1.2207699e-4|0.999755875832|9.01085869|20.97395|
|6×3|18|1.688273236103332|1.26480e-10|1.2207764e-4|0.999755874528|9.01085335|22.79094|
|8×4|32|2.893185002949048|5.65580e-11|1.2207771e-4|0.999755874389|9.01085277|23.59575|
|12×6|72|6.236295142097387|3.96629e-11|1.2207772e-4|0.999755874355|9.01085264|23.95061|
|16×8|128|10.900513961914861|3.75506e-11|1.2207773e-4|0.999755874351|9.01085262|24.00533|
|3×4, 2×6|12|1.124961927820314|3.02607e-10|1.2207746e-4|0.999755874881|9.01085479|21.91859|

Every row satisfies $z+\phi=\delta$ (certified brackets), strict twisted-ratio excess
$r>r_{\min}=(1-\delta)/(1+\delta)$ because $z>0$ (from even-$m$ neutral excitations; the excess is
positive by a certified interval), and the additive shell budget $x_1^F+x_2^F<\delta$. Flux gaps
approach $L=\log(1/\delta)=9.0108523115$ from above and neutral gaps grow to $\approx24$ as $F$
grows. This is a certified exact truncation/benchmark, not a 4D SU(2) Wilson bound.

---

## 4. Anisotropic flux-direction switching in a tractable $Z_2^3$ product truncation (`NUMERICAL` toy; exact identities)

Take the product of three independent 2D $Z_2$ gauge layers with $x_j=t\,r_j$ ($j=1,2,3$):
$Z_e\propto\prod_j q_j^{e_j}$ with $q_j=e^{-x_j}$, $Z=\prod_j(1+q_j)$, twists
$r_k=\prod_{j\in\operatorname{supp}k}\tanh(x_j/2)$. Adjusting $t$ to solve $X=\log Z=c$ gives
$p_{\rm flux}=P=\delta/(1+\delta)=1.220628622\times10^{-4}$ exactly, and the dominant nonzero flux
sector is the coordinate direction with smallest $x_j$. Table
(`tables/product_z2cubed_switching.csv`):

| $r=(r_1,r_2,r_3)$ | $t$ | dominant $e^*$ | $p_{e^*}$ | $r_{111}$ | $\min_{k\ne0}r_k$ |
|---|---:|---:|---:|---:|---:|
|(1,1,1)|10.109505290|1|4.06860e-5|0.9997558842|0.9997558842|
|(1,2,3)|9.0109743967|1|1.22048e-4|0.9997558742|0.9997558742|
|(3,2,1)|9.0109743967|4|1.22048e-4|0.9997558742|0.9997558742|
|(2,1,1)|9.7040605290|2|6.10277e-5|0.9997558817|0.9997558817|
|(1,1,4)|9.7040300101|1|6.10296e-5|0.9997558817|0.9997558817|

The dominant electric-flux direction switches from $e=(1,0,0)$ to $(0,1,0)$ or $(0,0,1)$ as the
anisotropy permutes the smallest $x_j$; all Walsh identities hold to $<10^{-12}$. This is a
finite exact-arithmetic benchmark for anisotropy/flux-vacuum switching, not a 4D SU(2) model.

---

## 5. Red-team audit and consumer bridge

* **Inherited constants checked.** $c=1/8192$, $\delta=e^c-1$, $L=9.0108523115$,
  $r_{\min}=0.999755874276$, $r_7(0)=0.999860499586$, $r_3(0)=0.999918624759$ reproduced;
  exact rational bracket width $<10^{-80}$. Cubic $K_S$ table recovered independently.
* **Quantifier/scope audit.** Theorems 1.1--1.2 hold for arbitrary finite positive centre-graded
  spectra (including actual finite-$N$ Wilson at any rectangular box and anisotropy, for identities);
  they do **not** provide any estimate of $z,r_k,\phi$ for actual 4D SU(2) Wilson at the principal
  crossover. The 2D SU(2) theorem is a 2D lattice identity; the $Z_2^3$ product is a toy. The
  cubic-only "one axial twist" statement is not transportable to the mixed-aspect $S_2$ tori
  (section 2: minimal spanning union needs three twists or the pair $\{1,2,5,6\}$); on those tori
  use the exact LP (1.1)/(2.1), not a uniform min-twist bound.
* **Corruption/edge tests.** All six corruption families are rejected; exact rational boundary
  kernels show sharpness at $X=c$ and violation at $1.01\times$ the threshold; the blind rank-2
  witness saturates $r_k=1$ with $X=\log2$.
* **Consumer bridge.** For C02/C03 sector budgets: (i) replace min-twist checks by the exact
  LP (1.1) with coefficients $C_S$ from (1.3)/(2.1); (ii) use $p_{\rm flux}\le\frac12 C_S(\varepsilon)$
  for arbitrary subsets and $p_{\rm flux}=\frac18\sum_{k\ne0}d_k$ for all seven; (iii) on mixed-aspect
  tori at most $S_2$ applies, so only 20 orbit-unions are observable; (iv) the certified 2D SU(2)
  shape table is a calibration/benchmark, not a 4D input; (v) the rank-deficiency blind witness and
  sharp rational kernels are ready-made red-team test cases for any claimed sector certificate.
* **Open.** Actual 4D SU(2) Wilson $z_N(s)$, $r_{N,k}(s)$, flux/orbit spectra, gaps, continuum
  convergence and $(B^\circ)$/$E$ remain open at the principal crossover; no top-tier/a candidate result actual
  Wilson claim is made.

**Labels.** `PROVED`: Theorems 1.1-1.2, Corollary 1.3, the $S_2$ orbit/union classification and
class-wise LP identities, exact 2D area-only formula (3.1) and its algebraic identities, exact
rational boundary kernels and blind witness. `NUMERICAL` (certified interval): 2D SU(2) threshold
table in §3 and its identities. `COUNTEREXAMPLE`: rank-deficient blind witnesses and 1%-rescued
violation kernels in the positive centre-graded spectral class only. `OPEN`: actual 4D SU(2) Wilson
sector data, principal-box convergence and all continuum/mass-gap targets.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
