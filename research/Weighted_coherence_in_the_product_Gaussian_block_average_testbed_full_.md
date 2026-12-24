# Weighted coherence in the 4D product-Gaussian block-average testbed: exact full-Gram tables, failure of the geometric bound, and two-sided constant

**Scope.** All theorems and exact computations below concern the non-gauge 4D straight-path block-average product-Gaussian testbed with cube side `n'` even. They are not actual 4D SU(2) Wilson theorems. Actual Wilson coherence, weighted coherence, seam orthogonality, common-mode elimination, and the mass gap remain open.

## 1. Definitions and exact full-Gram weighted identity

On the 4D product-Gaussian testbed (fine torus side `M=2L`, coarse torus `Z_L^4`, cube side `n'=2n`), let `Jg=g∘c`, `Q=E[.;|c]`, `P=I-Q`, `P'_x` exterior conditional expectation, `R_x=I-P'_x`, and `w_x(g)=P P'_x Jg=-P R_x Jg`. For mean-zero coarse `g`,
`D(g)=sum_x ||w_x(g)||^2`, `A(g)=n'^{-4} sum_x ||R_x Jg||^2`,
`R_coh(g)=||sum_x w_x(g)||^2/D(g)`, `L(g)=D(g)/(n'^4 A(g))`,
and the weighted coherence ratio is
`R_w(g)=||sum_x w_x(g)||^2/(n'^6 A(g)) = R_coh(g)L(g)/n'^2`.
The weighted constant is `K_W = sup_g R_w(g)`.

For a Hermite monomial `He_alpha(c)=prod_e He_{m_e}(c_e)` on finite path support `S`, put `p_e=2^{-m_e}`, `p_A=prod_{e in A}p_e`. Let `N(A,sigma)` be the number of cube anchors whose cut set is `A` with outside signs `sigma` and with no edge fully inside, and let `N_I` be the number of anchors containing some edge fully inside. The exact cross-`A` Gram is
`K((A,sigma),(B,tau))/alpha! = p_{A union B} 1{sigma=tau on A cap B} - p_A p_B`.

**Exact weighted identity.**
```
N_alpha/alpha! = sum_{s,t} N_s N_t [ p_{A_s union A_t} 1{agree} - p_{A_s} p_{A_t} ],
D_alpha/alpha! = sum_{A != empty} N_A p_A (1-p_A),
n'^4 A(He_alpha)/alpha! = N_I + sum_{A != empty} (1-p_A) N_A =: T_0,
R_coh = N_alpha/D_alpha,   L = (D_alpha/alpha!)/T_0,   R_w = (N_alpha/alpha!)/(n'^2 T_0).
```
The formula follows by grouping cube anchors by cut state `(A,sigma)`, using `w_x=T_{A,sigma}-p_A He_alpha(c)` for cut cubes and `w_x=0` for cubes with an inside edge or no cut edge, and using `||R_x Jg||^2=alpha!` on inside cubes and `alpha!(1-p_A)` on cut cubes. Distinct multi-indices are orthogonal, so the results extend to every mean-zero coarse `g` in the Gaussian `L^2` closure.

Earlier weighted formulas retained only the diagonal `A=B` part and omitted the cross-`A` terms for overlapping cuts. Those terms are nonzero and negative for overlapping stars. For the orthogonal two-star at `n'=4` the cross contribution to `N/alpha!` is `-512`, giving corrected values `R_coh=1584/35`, `R_w=99/316` instead of the diagonal-only `131/316`. For the three-star at `n'=4`: `R_coh=47644/775`, `R_w=11911/22496` instead of `12295/22496`.

For the four-edge star at one vertex (`n'>=4`), the four singleton cut states (sign `-1`) and the single all-four cut cube (sign `+1`) disagree on their shared edges, producing cross term `-n'^3/4`. The exact laws are
```
R_coh = (n'^6 - n'^3/4 + 15/256) / (n'^3 + 15/256),
R_w   = (n'^6 - n'^3/4 + 15/256) / (n'^6 + 2n'^5 - n'^2/16),
L     = (n'^3 + 15/256) / (n'^4 + 2n'^3 - 1/16).
```
At `n'=4`: `R_coh=1044495/16399`, `R_w=1044495/1572608`; at `n'=6`: `R_w=3976709/5308224`. The 4-star weighted ratio still tends to `1` as `1-2/n'+O(n'^{-3})`.

## 2. Eight-edge vertex star: failure of `L<=1/n'` and `K_W>=2`

Take the eight coarse paths consisting of the four positive-direction paths from a vertex and the four incoming paths along the same four axes, all Hermite degree one. For every `n'=4,6,8,10,12` exact enumeration gives eight single-cut states with disjoint cut sets, each with `N_A=n'^3`, no other cut states, `R_coh=n'^3`, `N_I=n'^3(n'+4)`, `D/alpha!=2n'^3`, and `T_0=n'^3(n'+8)`. Hence
```
L = 2/(n'+8),    R_w = 2n'/(n'+8).
```
Values at `n'=4,6,8,10,12` are `2/3, 6/7, 1, 10/9, 6/5`, tending to `2`. Thus:
- `R_w>1` at `n'=10` (`10/9`), so no universal weighted constant at most `1` can hold;
- `L=1/9>1/10` at `n'=10` (`L=1/8` at `n'=8`), so the proposed geometric bound `L<=1/n'` for all mean-zero `g` is false for every even `n'>8`;
- `sup_{n'} R_w = 2`, so `K_W>=2` in the product-Gaussian testbed.

For the adjacent collinear pair at `n'=2`, exact computation gives `R_coh=24/11=(3/11)n'^3`, `R_w=1/10`, `L=11/60`; collinear saturation `R_coh=n'^3` requires `n'>=3`.

## 3. Upper bound `L<=2/(n'-1)` and `2 <= K_W <= 12/5`

**Theorem.** For every monomial, every legal torus and every even `n'>=4`,
`L <= 2/(n'-1)`. Combined with the known product-Gaussian theorem `R_coh(g)<=n'^3` for all mean-zero coarse `g`, this gives
`R_w(g) = R_coh(g)L(g)/n'^2 <= 2n'/(n'-1)`.
At `n'=4`, `p_A<=1/2` on every cut state already gives `L<=1/2`, hence `R_w<=2`; at `n'=2` it gives `R_w<=1`. For even `n'>=6`, `2n'/(n'-1)` is decreasing with maximum `12/5` at `n'=6`. Therefore
`2 <= K_W <= 12/5`
in the 4D product-Gaussian straight-path testbed. The exact value in `[2,12/5]` remains open; the lower bound `2` is a supremum limit not attained at finite `n'`.

**Proof sketch of `L<=2/(n'-1)`.** Split cut anchors into those with `p_A<=1/n'` and those with `p_A>1/n'`. The first group contributes at most `(1/n')u`, where `u=sum(1-p_A)` over cut anchors. For each anchor in the second group, choose one cut edge `e`, axis `mu`, and orientation, and distribute its weight `p_A(1-p_A)` uniformly over the `n'-1` anchors obtained by shifting the cube anchor along `mu` into the inside interval of `e`. Along any fixed oriented axis ray from an inside anchor `y`, at most one admissible cut anchor can charge `y`: if two cut anchors `x_s=y-s e_mu` and `x_t=y-t e_mu` with `s<t` both charged `y`, the edge controlling `x_t` would lie fully inside the cube `x_s`, contradicting admissibility of `x_s`. There are eight oriented rays, and each charge is at most `1/[4(n'-1)]` because `p_A<=1/2`; hence the load at every inside anchor is at most `2/(n'-1)`. Summing over the `N_I` inside anchors bounds the second group by `2N_I/(n'-1)`. Since `2/(n'-1)>=1/n'` for `n'>=2`, adding the two bounds gives `D/alpha! <= 2T_0/(n'-1)`, proving the theorem.

## 4. Common-mode and seam terms

**Dense reflection-positive all-to-all Gaussian model.** With `N` blocks, fine covariance `I_{2N}+N^{-1}J_{2N}`, coarse span `{c_y}`, `V` blocks per window, `M` balanced cubes and constant coarse mode `g_c=sum_y c_y`, the exact coherence is
`R_coh(g_c)=3M(N-V)/(3N-V)`.
At `N=16,V=1,M=16` this is `720/47`; with `M` growing on bounded-aspect 4D block cubes it grows like `Theta(n'^4)`, so `R_coh/n'^3` diverges. Positivity, reflection positivity, bounded covariance and the coarse-law structure alone therefore cannot yield `R_coh<=C n'^3`; common-mode elimination is essential. The same block/fibre Gaussian family has exact direct-M2 compressed-operator value `kappa=f(rho)=(1-r)^2/[(1+r)(5+r)]`, `r=rho/(3-2rho)`, `rho=V/N`, giving `kappa>=675/3619` on every legal 4D torus. These are non-Wilson models; common-mode elimination for actual Wilson remains open.

**Seam row sums.** The closed-link fixed-cube row sum is
`T_full(n')=64n'^3-216n'^2+248n'-97`, with values `47,1535,7439,20831,44783` at `n'=2,4,6,8,10`.
The per-offset weighted row is
`R_w^seam(n')=(n'-1)^4-(n'-2)^4=4n'^3-18n'^2+28n'-15`, with values `1,65,369,1105,2465`.
Moreover
`T_full(n')-16 R_w^seam(n') = 72n'^2-200n'+143 > 0` for all real `n'` (discriminant `-11616`), so the 16-offset seam rows satisfy `16 R_w^seam<T_full`. These are exact testbed identities, not actual-Wilson seam bounds.

## 5. Wilson scope

Actual 4D SU(2) Wilson `R_coh<=C n'^3` for all coarse `g` and all orders, weighted coherence `(W)`, seam orthogonality, common-mode elimination, uniform fibre margin, M2 transport, mass gap and the Clay problem remain open. The product-Gaussian proof uses independent half-link edge factorization and signed cube-cut counts; actual Wilson block averages are functions of shared Haar links and plaquettes, so the mechanism does not transfer as written. Wilson `V_2` arithmetic still forces any universal coherence constant `C>=1`, and its weighted quotient `(2n'^2-2n'+1)/[128(n'+1)(n'+3)]` tends to `1/64`.

## 6. Reproducibility

All exact values and inequalities in this report were verified with pure standard-library deterministic exact-rational arithmetic (`fractions.Fraction`) on an independent site-cube anchor enumerator implementing the full cross-`A` numerator, the diagonal-only comparison, the star-family and charging-load checks, the dense reflection-positive formula, seam polynomials and the Wilson `V_2` quotient.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
