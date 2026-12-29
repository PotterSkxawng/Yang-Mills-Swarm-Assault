# Finite-box lift-indexed resonances, massless noncommuting zero modes, and commuting-slice obstructions for Ad-invariant group-link determinants

**Scope.** Reduced finite-box 3D periodic adjoint lattice models, a finite-torus flat-chart Lie-algebra spectral model, and finite-group testbeds. All results are exact rational/algebraic computations. Nothing here is an actual 4D SU(2) Wilson theorem; actual 4D Wilson targets, the continuum nonperturbative determinant, and the mass gap remain open.

## Summary

For constant rational links `R_1,R_2,R_3 in SO(3)` on a periodic `L^3` lattice, let
\[
H_m(k)=(6+m)I-\sum_{j=1}^3\bigl(e^{ik_j}R_j+e^{-ik_j}R_j^T\bigr),\qquad k_j=\frac{2\pi n_j}{L},\ n_j\in\{0,\dots,L-1\},
\]
and `D_m^L(R)=\prod_k \det H_m(k)`.

1. **Massless noncommuting zero modes (exact counterexample).** Each one-link block `2I-e^{ik}R-e^{-ik}R^T` is positive semidefinite with kernel `{v:e^{ik}Rv=v}`. At `m=0`, `H_0(k)` can therefore be singular on **noncommuting** triples: for the exact rational order-2 rotations `R_n=2nn^T-I`, `R_m=2mm^T-I` with `n=(3/5,4/5,0)` and `m=(3/5,-4/5,0)`, one has `R_nR_m\ne R_mR_n`, `R_ne_3=R_me_3=-e_3`, and at `k=(\pi,\pi,0)`
   \[
   H_0(k)=\operatorname{diag}(72/25,128/25,0),\qquad \ker H_0(k)=\operatorname{span}(e_3),
   \]
   so `D_0^2(R_n,R_m,I)=0` while `D_1^2>0` (exact block determinants `14841/625` at `m=1`, `43432/625` at `m=2`). Every mass `m>0` gives strict positivity `H_m\ge mI`. This disproves the overgeneralisation "noncommuting holonomy implies nonzero determinant at `m=0`".

2. **Exact commuting-link spectrum.** If all `R_j` commute, sharing an axis with rotation angles `\phi_j`, then `H_m(k)` has exact eigenvalues
   `6+m-2\sum_j\cos k_j` (axis) and `6+m-2\sum_j\cos(k_j\mp\phi_j)` (transverse circular polarizations). At `m=0`, zeros occur exactly at `k_j=0` (axis) or `k_j=\pm\phi_j\pmod{2\pi}` (transverse). This reproduces the exact commuting `P=\operatorname{diag}(-1,-1,1)` corner block `\operatorname{diag}(0,0,12)` at `k=(\pi,\pi,\pi)` and its mass shift.

3. **Commuting sign sectors are not individual angles, but determinants are blind to them.** The commuting triples `A=(R_z,R_z,R_z)` and `B=(R_z,R_z,R_z^{-1})` (`R_z` rotation with `\cos a=3/5`) have equal individual traces `11/5` but are distinct simultaneous-conjugacy orbits: pair traces are `(11/25,11/25,11/25)` versus `(11/25,3,3)`, and the triple trace is `-109/125` versus `11/5`. Nevertheless `D_m^L(A)=D_m^L(B)` for all `L,m`: replacing one link by its transpose changes `H(k_i;R_i^T)` to `H(-k_i;R_i)`, so every individual link inversion (and every link permutation) leaves `D_m^L` invariant. On the commuting locus `D_m^L` therefore depends only on the unordered multiset of individual class angles; it cannot separate commuting sign sectors and, being smooth and even, cannot reproduce the Weyl-wall cusp of the toron remainder.

4. **All-mass `L=2` coarse-box lift blindness and `L=4` mass dependence.** Comparing `(R_z,R_x,I)` with `(D R_z,R_x,I)`, `D=\operatorname{diag}(-1,-1,1)`, the two `L=2` determinants are identical degree-24 polynomials in `m` over the rationals (leading coefficient `1`), and for each fixed `(s_2,s_3)` the products over `s_1=\pm1` are identical polynomials. Thus the `L=2` lift blindness holds for every mass, not only at `m=1`. At `L=4` the ratio is nontrivial and mass-dependent:
   `m=0`: `37381623138889946466305184016/20159507270736094544023569361` (`1.854292500...`),
   `m=1`: `5214665125857285410390060094122708456020233409/4303010132973908868379526232116851010303978689` (`1.211864477...`),
   `m=2`: `1.090991972...`, `m=3`: `1.047905173...` (all `>1`, strictly decreasing on this sample).

5. **Finite-torus flat-chart resonance/nodal census.** For the finite-torus Lie-algebra operator `P_A^{(L)}` with commuting constant `A_j=\pi a_j e_3`, momenta `p_j=2\pi n_j/L` (`n_j=0,\dots,L-1`), and the universal Cartan zero removed, the exact reduced determinant is
   \[
   \Delta_L(a)=\prod_{n\ne0} 4\sum_j (n_j/L)^2\ \prod_n 4\sum_j(n_j/L-a_j)^2\ \prod_n 4\sum_j(n_j/L+a_j)^2 .
   \]
   For the principal lift `k=0` and `a\in[0,1/2]^3`, `\Delta_L(a)=0` exactly on the finite grid `a\in (1/L)\{0,\dots,\lfloor L/2\rfloor\}^3` (quadratic vanishing at generic grid points, quartic at `a=0`), and is strictly positive off the grid. Every nonzero lift `a_j\mapsto a_j+2k_j`, `k\in\mathbb Z^3\setminus\{0\}`, gives `\Delta_L^{(k)}(a)>0` on all of `[0,1/2]^3`, because shifted resonances lie outside the finite Brillouin zone. Every non-collinear (in particular noncommuting) `A` gives strictly positive blocks for every momentum and every lift. Exact nonresonant lift ratios at `L=2`: at `a=(1/3,1/3,1/3)` the ratio is `36462789356802325475/99`; at `a=(1/4,1/4,1/4)` it is `266446598488763385347486377/201675177`. Exhaustive grid checks at `L=2,4` confirm the census. The resonance/nodal set is thus lift-dependent on the finite torus, in contrast with continuum-torus resonance grids; any pole statement must state its momentum set and lift convention.

6. **Finite-group invariant-function testbeds.** Extending the exact simultaneous-conjugation orbit census, `A_5` at `k=3` gives `T=3675, C=97, K=3578` orbits (`1320/216000` commuting triples), signature excess `E=3640`, maximum multiplicity `M=360`; binary tetrahedral `2T` (order 24) and binary octahedral `2O` (order 48, exact unit quaternions over `\mathbb Q(\sqrt2)`) give, respectively,
   `2T`: `(k=2) T=76,C=42,K=34, 168/576\text{ commuting},S=28,E=48,M=4`; `(k=3) T=1312,C=244,K=1068, 1008/13824,S=84,E=1228,M=48`;
   `2O`: `(k=2) T=136,C=56,K=80, 384/2304,S=36,E=100,M=8`; `(k=3) T=4888,C=392,K=4496, 2688/110592,S=120,E=4768,M=192`.
   Every tested row has nonzero noncommuting restriction-kernel dimension `K>0` and individual conjugacy classes fail to separate simultaneous orbits even on the commuting locus. These are finite-group toys only.

## Exact verification

All claims are backed by deterministic pure-standard-library exact rational arithmetic: polynomial identities in `\mathbb Q[m]`, exhaustive small-lattice determinants over Gaussian rationals, exact Burnside-per-signature finite-group counts, and rational interval brackets for inherited constants (`\Omega_{nz}=\sqrt3\pi-\Omega_{1l}\in(3.374903941761,3.374903941762)`). Inherited exact values (fiber determinants `2,650` with ratio `325`; the `L=2` commuting base determinant `50898931120352409237/5`; the `L=4,m=1` noncommuting lift ratio above) are reproduced exactly.

## Limits and open leaves

No actual 4D SU(2) Wilson `(B^o)/(B_{tun})/E`, flux-gap, continuum mass-gap or Clay statement is proved or refuted here. The canonical continuum/4D Ad-invariant noncommuting determinant, principal holonomy reduction, and nonzero-mode control remain open. The massless `m=0` group-link Hessian is degenerate on a noncommuting family, so `m>0` is an essential regulator for the nonperturbative finite-box determinant.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
