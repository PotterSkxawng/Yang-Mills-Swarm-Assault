# Canonical-Map First-Order Wilson Coherence of the Single-Coarse-Link Trial and a No-Go on Dimer-Proof Transfer

**Scope.** The statements below concern actual 4D SU(2) lattice gauge theory on a finite no-wrap periodic torus at leading (first) order in the inverse coupling `beta_W`, equivalently the `beta_W -> 0` limit of the coherence ratio for a fixed coarse observable, for the canonical even-site `b=2` block map `C_{y,mu}=U_{2y,mu}U_{2y+e_mu,mu}` and base-in-cube cube convention. They do not prove or refute a finite-`beta_W` all-observable coherence bound, an all-observable first-order bound for this block map, weighted coherence, mass gap, or the continuum limit.

## 1. Setup

Let `Lambda_M` (`M=2L` even) be the fine torus with product-Haar link variables `U_{v,mu} in SU(2)`. The coarse link at coarse site `y` in direction `mu` is `C_{y,mu}=U_{2y,mu}U_{2y+e_mu,mu}`. Under product Haar each coarse link is Haar and distinct coarse links are independent. The Wilson weight is `dmu_beta = Z(beta)^{-1} exp(beta_W F_1) dmu_0` with `F_1 = (1/2) sum_p chi_{1/2}(U_p)`, `chi_{1/2}=tr_fund`.

For a cube anchor `x` (fine cube `V_x = x+{0,...,n'-1}^4`, even side `n'=2n>=2`; a fine link with base `v` is inside iff `v in x+{0,...,n'-1}^4`) and a coarse function `g`, let `Jg = g o c`, `P_beta = I - E[ . | c]`, `P'_{x,beta} = E[ . | ext(x)]`, `w_x^beta(g) = P_beta P'_{x,beta} Jg`, and

```
R_coh^beta(g) = ||sum_x w_x^beta(g)||^2 / sum_x ||w_x^beta(g)||^2.
```

At first order, for anchors where `P'_{x,0} Jg = 0`,

```
w_x^beta(g) = beta_W Q_{1,x}(g) + O(beta_W^2),    Q_{1,x}(g) = E_0[Jg F_1 | ext(x)],
```

and `Q_{1,x}(g)` is orthogonal to coarse functions by the sign involution, so `R_coh^beta(g) -> ||sum_x Q_{1,x}(g)||^2 / sum_x ||Q_{1,x}(g)||^2 =: R_coh^(1)(g)`.

**Trial.** Let `C_e = U_1 U_2` with `U_1=U_0(0)`, `U_2=U_0(e_0)`, and `g = chi_{1/2}(C_e) = tr(U_1 U_2)` (mean-zero, gauge-covariant coarse function).

The exact SU(2) Haar identities used are `int tr(UX) tr(UY) dU = (1/2)[tr X tr Y - tr(XY)]` and `int tr(UX) tr(U^-1 Z) dU = (1/2) tr(XZ)`, with the degree-2 tensor moments `int U_ij U_kl = (1/2)(delta_ik delta_jl - delta_il delta_kj)` and `int U_ij U^-1_kl = (1/2) delta_il delta_jk`.

## 2. Matching rule and channel functions

A unit plaquette `p` contributes to `Q_{1,x}(g)` only if the fine links of `p` inside `V_x` equal the fine links of `supp(g)` inside `V_x` (a link appearing linearly in only one trace factor integrates to zero over Haar). No unit plaquette contains both collinear links `U_1,U_2`, so nonzero anchors cut exactly one of them.

- **Type A:** `x=(1-n', a_1,a_2,a_3)`, `a in [1-n',0]^3` (contains `U_1`, not `U_2`). The only surviving plaquettes are `P2_nu` at base `-e_nu` in plane `(0,nu)`, and they survive iff `a_nu=0`. Here `W_nu=U_0(-e_nu)`, `X_nu=U_nu(e_0-e_nu)`, `Y_nu=U_nu(-e_nu)` and
  ```
  Q_{1,x} = (1/4) sum_{nu in {1,2,3}: a_nu=0} A_nu,     A_nu = tr(U_2 Y_nu^{-1} W_nu X_nu).
  ```
- **Type B:** `x=(1,a_1,a_2,a_3)`, `a in [1-n',0]^3` (contains `U_2`, not `U_1`). The only surviving plaquettes are `P2'_nu` at base `e_0-e_nu`, surviving iff `a_nu=0`. With `V_nu=U_0(e_0-e_nu)`, `Z_nu=U_nu(2e_0-e_nu)`, `X_nu=U_nu(e_0-e_nu)`,
  ```
  Q_{1,x} = (1/4) sum_{nu in {1,2,3}: a_nu=0} B_nu,     B_nu = tr(U_1 X_nu^{-1} V_nu Z_nu).
  ```

The six functions `A_1,A_2,A_3,B_1,B_2,B_3` are orthonormal in `L^2(mu_0)` (exact Gram matrix `I_6`): each is the trace of a product of four distinct independent Haar links (norm-squared `1`), any two distinct words share at most one link, and every unshared link occurs in only one trace, so the integral vanishes.

## 3. Exact theorem

For every even `n' >= 2`, the leakage is nonzero on exactly `2(3n'^2-3n'+1)` anchors, and

```
sum_x Q_{1,x}(g) = (n'^2/4)(A_1+A_2+A_3+B_1+B_2+B_3),
||sum_x Q_{1,x}(g)||^2 = 3 n'^4 / 8,
sum_x ||Q_{1,x}(g)||^2 = 3 n'^2 / 8,
R_coh^(1)(g) = n'^2.
```

Exact values (`n' = 2,4,6,8,10,12`): `R = 4,16,36,64,100,144`; numerator `6,96,486,1536,3750,7776`; denominator `3/2,6,27/2,24,75/2,54`; anchors `14,74,182,338,542,794`.

## 4. No-go on transferring the staggered-pairing first-order proof

The earlier first-order all-observable bound `R_coh^(1)(g) <= 3n'^2` (BASE) / `5n'^2` (SITE) was proved only for the longitudinal-dimer path system (length-2 straight paths with longitudinal-even start and arbitrary transverse coordinates; `32L^4` paths at `L^4` coarse sites, every fine link assigned once, every unit plaquette touching four distinct paths). None of its three structural pillars transfers to the canonical even-site block map:

1. **Path cover:** the canonical map has `4L^4` coarse paths covering `1/8` of the fine links (`648/5184` at `M=6`); `3/4` of unit plaquettes touch zero coarse paths and `1/4` touch two, never four (`M=6`: `{0: 5832, 2: 1944}` of `7776`).
2. **Closed-loop fibre channels:** the single-coarse-link leakage is carried by six gauge-covariant open 4-link Wilson lines with endpoints `0` and `2e_0`, not by closed-loop character functions of the form used in the dimer proof.
3. **Anchor geometry:** the active-anchor count `2(3n'^2-3n'+1)` exceeds `3n'^2` for every even `n'>=2` (excess `3n'^2-6n'+2`) and exceeds `5n'^2` for `n'>=6`; the dimer geometry count cannot be imported.

This is a no-go for the direct proof transfer only. It does not refute `R_coh^(1)(g) <= 3n'^2` on the canonical map: the present trial gives `R_coh^(1)/n'^2 = 1`, and the exact coarse-plaquette trial gives `R_coh^(1)(g_P) = n'(7n'^2+8)/(5n'+8)`, i.e. `R_coh^(1)(g_P)/n'^2 -> 7/5`. The canonical-map all-observable first-order bound therefore remains open with certified lower bound `C_1 >= 7/5`.

## 5. Certification

A deterministic pure-Python standard-library script (exact `Fraction`, no external reads) verifies 56 exact assertions: the 24-element binary tetrahedral 2-design tensor moments and trace identities; the exact trace-word inner-product engine; the `6x6` channel Gram matrix `I_6`; the canonical-map coverage and plaquette-touch histogram; the brute-force anchor/plaquette matching enumeration for `n'=2,4,6` against the closed forms; the exact `R_coh^(1)=n'^2`, numerator/denominator and anchor counts for `n'=2..12`; the comparisons with `3n'^2` and `5n'^2`; and four corruption tests (all detected).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
