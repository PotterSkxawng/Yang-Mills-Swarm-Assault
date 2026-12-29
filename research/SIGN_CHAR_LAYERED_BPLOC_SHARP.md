# Integrator card

- **Exact claims / labels.**
  1. **PROVED (sharp gauge-invariant local resampling margin; constrained pure-link finite-group layered sign-character model).** Let `G` be a finite group with a nontrivial homomorphism `χ:G→{±1}`. Let `b=2^k≥2`, `n_0≥2`, `L_0≥2n_0+4` even, `M=bL_0`, `n'=bn_0`, and `0<m<1`. On the 4D periodic torus `Λ_M^4` with independent time slices, latent `τ_t∈{±1}` uniform per slice, independent direction-1 line holonomies `σ_{y,t}` with density `(1+τ_t m χ(σ_{y,t}))/|G|`, `M` links on each direction-1 line Haar-conditioned on product `σ_{y,t}`, all other and temporal links i.i.d. Haar, and no temporal plaquette weights: for every real gauge-invariant function `f` supported on links with base points in a box of side `≤M/2`,
     \[
     E_{n'}(f):=\frac1{n'^4}\sum_{x\in\Lambda_M^4}\int |f-P_x f|^2\,d\mu
     \ \ge\ \Bigl(1+\frac{2}{n'}\Bigr)\operatorname{Var}_\mu(f).
     \]
     Equivalently `BP_loc(n',ϖ)` holds for every `ϖ≤1+2/n'`. The constant is **sharp**: the unit-plaquette observable `f_p(U)=χ(∏_{e∈p}U_e)` is real, gauge-invariant, local, and attains `E_{n'}(f_p)/Var_μ(f_p)=1+2/n'`. At the minimal legal geometry `n'=4` (`b=2,n_0=2,L_0=8,M=16`) the sharp rate is `3/2`; at `n'=6,8,16` it is `4/3,5/4,9/8`.
  2. **PROVED (two structural lemmas).** (a) In the `Z_2` quotient (`G=Z_2`, `χ=identity`), gauge-invariant local functions expand orthonormally in cycle characters `χ_S`; the Dirichlet matrix is diagonal and every nonconstant cycle satisfies `E_{n'}(χ_S)/Var(χ_S)=(N_{\rm inter}(S)-\sum_{\rm matched}w(t))/n'^4≥1+2/n'`. (b) For general finite `G`, decomposing `f=f¯(Q)+g` into its conditional expectation over the `χ`-bits `Q` and its fiber fluctuation, and using product-Haar ANOVA over the kernel `K=ker χ` at fixed `Q`, yields `E_{n'}(f)≥(1+2/n')[Var_{\mu_Q}(f¯)+E(g²)]=(1+2/n')Var_μ(f)`.
  3. **PROVED (separator consequence in the same constrained class).** The full-support sign-character layered measure satisfies the inherited local/pushforward properties `E`, `FVC`, `(H1)`, rank-one temporal transfer and reflection positivity, fails `(H2)_diag` along dyadic towers with the surviving capacity bound `C_A≥(9/16)m² L_0/n_0`, and now satisfies `BP_loc(n',1+2/n')`. Hence
     \[
     E+\mathrm{FVC}+(H_1)+\mathrm{RP}/\text{rank-one transfer}+BP_{\rm loc}(n',1+2/n')\ \not\Rightarrow\ (H_2)_{\rm diag}
     \]
     is **PROVED/COUNTEREXAMPLE in the constrained pure-link class** for every finite `G` with a nontrivial `Z_2` quotient (including `S_3,D_8,S_4`). This restores in strictly stronger form the withdrawn `BP_loc(n',15/16)` sign-character separator statement (`1+2/n'≥3/2>15/16`).
- **Scope:** constrained pure-link finite-group layered sign-character models only; no temporal plaquette coupling. Every positive or negative statement above concerns that model class. **Actual finite-β 4D `SU(2)` Wilson `(H1)`, `BP(n_0,ϖ)`, `BP_loc`, `(H2)`, `E/FVC`, and the mass gap remain `OPEN`**; no actual-Wilson or continuum/Clay claim is made.
- **Constants:** sharp rate `1+2/n'`; minimal legal `n'=4` gives `3/2`; `n'=6,8,16` give `4/3,5/4,9/8`; unit-plaquette anchor count `n'^3(n'+2)`, quotient `(n'+2)/n'=1+2/n'`; cycle anchor lower bound `n'^3(n'+2)`; matched weight `w(t)=m^{2t}∏_{odd slices}E[δ_{s}^2]≤m^{2t}≤m²`; separator capacity `C_A≥(9/16)m² L_0/n_0`.
- **Files:** `REPORT.md` (this), `checks.py` (pure Python 3 stdlib, exact integer/`Fraction` arithmetic), `checks.log` (`27 PASS, 0 FAIL`, exit 0).
- **One-line public summary:** The gauge-invariant local resampling margin `BP_loc` for the full-support layered sign-character model is proved sharp with exact constant `1+2/n'` for every finite group with a nontrivial `Z_2` quotient, all legal geometries and all `0<m<1`, giving a strictly stronger `3/2` separator at `n'=4` and closing the earlier open all-loop proof at rate `1`.
- **Opening exploited -> result -> ledger status change.** Opening: the preceding wave's exact erratum to the `m^4` phase-selection proof left the full all-loop gauge-invariant `BP_loc` constant for the sign-character layered model OPEN, with only a finite `2×4` `Z_2` toy quotient `1`, pointwise loop bounds, and a weaker repaired target `1-m²`. Result: the sharp global quotient `1+2/n'` is proved for the full model and all real gauge-invariant local observables, with exact rational certificates and corruption tests. Ledger change: the class sign-character `BP_loc` margin is raised from `OPEN`/withdrawn `15/16` to the exact sharp `1+2/n'`; the sign-character separator implication is restored with the stronger hypothesis `BP_loc(n',1+2/n')`; actual-Wilson `BP_loc/(H1)/(H2)` remains `OPEN`.
- **Opening/seed exploited:** the inherited full-support layered sign-character measure and its separator framework; the odd-line posterior erratum replacing the refuted `m^4` phase bound by the exact matched-line weight `m^{2t}E[δ^2]` (odd `t`); the finite gauge-invariant exact toy quotient `1`; and the product-Haar sharp zero-coupling margin `1+2/n`.

---

# 1. Setting and main theorem

Let `G` be a finite group, `|G|>1`, with a nontrivial homomorphism `χ:G→{±1}`. Fix `b=2^k≥2`, `n_0≥2`, even `L_0≥2n_0+4`, `M=bL_0`, `n'=bn_0`, and `0<m<1`. Thus `n'<M/2` and `M>2n'+4`.

On the 4D periodic torus `Λ_M^4` (vertices `Z_M^4`, positive links `e=(x,μ)` with `μ∈{0,1,2,3}` and base point `x`), direction-1 lines are indexed by `(y,t)` with `y=(y_2,y_3)∈(Z_M)^2` and `t∈Z_M`; each carries `M` links with base points `x_1∈Z_M`. The measure `μ` is defined as follows:

1. For each time slice `t∈Z_M`, draw `τ_t∈{±1}` uniformly.
2. Conditional on `τ_t`, draw `σ_{y,t}∈G` independently for each `y∈(Z_M)^2` with density
   \[
   q_{\tau_t}(h)=\frac{1+\tau_t m\,\chi(h)}{|G|}
   \]
   relative to Haar (uniform) measure; note `∫q_{\tau_t}=1` and `0<1-m≤2q_{\tau_t}≤1+m`.
3. Conditional on `σ_{y,t}`, draw the `M` direction-1 links on line `(y,t)` i.i.d. Haar subject to their ordered product being `σ_{y,t}`.
4. All links in directions `0,2,3` and all temporal links are i.i.d. Haar, independent of everything else and across time slices. There are no temporal plaquette weights.

For `x∈Λ_M^4`, the cube `V_x` is the set of links with base points in `x+[0,n')^4`. Write `P_x f=E_μ[f | σ(\text{links outside }V_x)]`, and for real local `f`,
\[
\operatorname{Var}_\mu(f)=E_\mu f^2-(E_\mu f)^2,\qquad
E_{n'}(f)=\frac1{n'^4}\sum_{x\in\Lambda_M^4} E_\mu[(f-P_x f)^2].
\]
Recall `BP_loc(n',ϖ)` is equivalent to `E_{n'}(f)≥ϖ Var_μ(f)` for every real gauge-invariant local `f` supported in a box of side `≤M/2` (Definitions of the local resampling chain; `K=M^{-4}∑_x P_x` is a positive self-adjoint contraction and `<f,(I-K)f>=(n'^4/M^4)E_{n'}(f)`).

**Theorem 1 (sharp local margin).** *For every finite group `G` with a nontrivial homomorphism `χ:G→{±1}`, every legal geometry `(b,n_0,L_0,M,n')` above, and every `0<m<1`, for every real gauge-invariant local function `f` supported in a box of side `≤M/2`,*
\[
\boxed{\ E_{n'}(f)\ \ge\ \Bigl(1+\frac{2}{n'}\Bigr)\operatorname{Var}_\mu(f).\ }
\]
*The constant is sharp: for any unit plaquette `p` in the direction-1/other-direction plane, `f_p(U)=χ(∏_{e∈p}U_e)` is real gauge-invariant local and satisfies `E_{n'}(f_p)=\bigl(1+2/n'\bigr)\operatorname{Var}_\mu(f_p)`.*

---

# 2. Proof of Theorem 1

The proof has three steps: (i) the `Z_2` quotient exact diagonalization; (ii) fiber ANOVA at fixed quotient bits; (iii) orthogonal decomposition and summation. We first record two elementary facts used throughout.

### 2.1 Local Haar marginal and cube/cycle counts

**(L1) Product-Haar box marginal.** Let `B` be a box of side `≤M/2`. Every direction-1 line meets `B` in a proper subset of its `M` links. Conditional on `τ`, the joint density of links on a line relative to Haar^M is `1+τmχ(∏_{e}U_e)`. Integrating over at least one link outside `B` kills the `χ`-term (`∫_G χ(U)dU=0`). Hence the marginal of all links based in `B` is product Haar, independent of `τ`. In particular, for any `f` supported in `B`, `Var_μ(f)` and all inner products of functions supported in `B` agree with product-Haar values.

**(L2) Anchor counts.** For a link with base point `b`, the set of cube anchors `a` with `b∈V_a` is the axis-parallel block `B_a(b)={a: a_i∈[b_i-n'+1,b_i]\pmod M,\ i=0,1,2,3}` of size `n'^4`. If `B_0` is a nonempty simple cycle in the torus link graph whose base points lie in a box of side `≤M/2`, then `|∪_{b∈B_0}B_a(b)|≥n'^3(n'+2)`: a simple cycle has at least three distinct link base points, and the union of three distinct `n'`-blocks is minimized by an `L`-shaped or collinear triple of consecutive base points, where it equals
\[
n'^4+2\,n'^3=n'^3(n'+2).
\]
(For a noncontractible wrapping cycle the same lower bound follows even more strongly from the periodic span; such a cycle cannot be supported in a box of side `≤M/2<M` anyway.) Consequently, for any nonempty Eulerian link set `S` supported in such a box, with `N_{\rm inter}(S)=#\{a:V_a∩S\ne∅\}`,
\[
N_{\rm inter}(S)\ge n'^3(n'+2),\qquad \frac{N_{\rm inter}(S)}{n'^4}\ge 1+\frac{2}{n'}.
\]

### 2.2 Step 1: exact `Z_2` quotient theorem

Take first `G=Z_2`, `χ(b)=b` (write `b=±1` multiplicatively for link bits). Let `Q`-links be the bits `χ(U_e)`; under `μ`, their marginal `μ_Q` is the same layered model over `Z_2` (the line-holonomy bits have conditional law `(1+τmσ_{y,t})/2`, and the `M` line bits are uniform subject to product `σ_{y,t}`). All links in directions `μ≠1` are i.i.d. uniform signs.

Let `f` be a real `Z_2`-gauge-invariant local function supported in a box `B` of side `≤M/2`. Expand `f` in the Walsh characters of the links in `B`:
\[
f=\sum_{S\in\mathcal K(B)}a_S\,\chi_S,\qquad \chi_S(U)=\prod_{e\in S}\chi(U_e),
\]
where `K(B)` is the cycle space over `F_2`: the sets `S` of links in `B` having even incidence at every vertex of the torus graph. The nonconstant characters have `S≠∅`. Under `μ`, all links in directions `μ≠1` are uniform and independent, and the marginal on `B` is product Haar by (L1).

**Claim 2.1 (orthonormality).** `〈χ_S,χ_T〉_μ=δ_{S,T}` for `S,T∈K(B)`.

*Proof.* `χ_Sχ_T=χ_{SΔT}`. If `SΔT≠∅` contains any link in direction `μ≠1`, averaging its uniform independent sign gives `0`. If `SΔT` contains only direction-1 links, it is a union of full direction-1 lines (the only even-incidence direction-1 subgraphs), which cannot be contained in `B` because `B` has side `≤M/2<M`. Hence `SΔT=∅`. ∎

For `S∈K(B)`, let `N_{\rm dis}(S)=#\{a:V_a∩S=∅\}` and consider a cube `V_a` meeting `S`. The conditional expectation `P_aχ_S=E_μ[χ_S|\text{outside }V_a]` is computed line by line:

- If `S` contains a link of direction `μ≠1` inside `V_a`, its uniform sign integrates to `0`, so `P_aχ_S=0`.
- On a hit direction-1 line `ℓ` in time slice `s`, `S∩(V_a∩ℓ)` is either a proper nonempty inside segment, in which case averaging over an inside link outside that segment gives `0`; or none, giving factor `1`; or the full inside segment of length `n'`, in which case its product equals `σ_ℓ o_ℓ` where `o_ℓ` is the product of the `M-n'` exterior links of that line. Only the full-segment case contributes.
- Let `T_a` be the set of hit direction-1 lines whose full inside segment lies in `S`, and let `t=|T_a|`. If `T_a=∅`, then either `V_a∩S=∅` (and `P_aχ_S=χ_S`) or `P_aχ_S=0`. If some other-direction link of `S` is inside `V_a` the contribution is zero, and if `S` has any partial horizontal segment inside `V_a` the contribution is zero. Define a cube `V_a` **matched** for `S` if `V_a∩S` is exactly a nonempty union of full inside direction-1 segments and contains no other-direction link. For a matched cube,
\[
P_a\chi_S=\Bigl(\prod_{\text{outside links of }S}\chi(U_e)\Bigr)\Bigl(\prod_{\ell\in T_a}o_\ell\Bigr)\,m^{t}\prod_{s:\,|T_a\cap\text{slice }s|\ \text{odd}}\delta_s,
\]
where `δ_s=E[τ_s|\text{unhit full-line products in slice }s]∈[-1,1]`. Indeed, the `T_a` hit lines are independent across time slices given `τ_s`, with `E[χ(σ_\ell)|τ_s]=τ_s m`; slices are independent. Squaring and taking expectation (the outside-segment bits `o_ℓ` are proper-subset products and independent of `τ_s` and of unhit line products; the squared modulus of the exterior character is `1`) gives
\[
\|P_a\chi_S\|_2^2
=\Bigl(\prod_{s:\,|T_a\cap\text{slice }s|\ \text{odd}}E[\delta_s^2]\Bigr)m^{2t}
=:w(t)\ \le\ m^{2t}\ \le\ m^2\qquad(t\ge1).
\tag{2.1}
\]

**Claim 2.2 (diagonal Dirichlet form).** For cycles `S,T∈K(B)`, `E_μ[P_aχ_S·P_aχ_T]=0` whenever `S≠T`.

*Proof.* For nonzero `P_aχ_S` and `P_aχ_T`, neither `S` nor `T` has an other-direction link inside `V_a`. The exterior functions `P_aχ_S` and `P_aχ_T` both contain the products of other-direction links of `S` and `T` outside `V_a`. If the other-direction parts `S_{\rm other}` and `T_{\rm other}` differ, a link in the symmetric difference appears once in the product and its uniform sign average is `0`. If `S_{\rm other}=T_{\rm other}`, then `SΔT` is a cycle containing only direction-1 links; as in Claim 2.1 it must be empty, so `S=T`. ∎

Because `P_a` is an orthogonal projection, `〈P_aχ_S,χ_S〉=‖P_aχ_S‖²`. Summing over anchors, using `N_{\rm inter}` and Claim 2.1/2.2,
\[
\frac{E_{n'}(\chi_S)}{\operatorname{Var}_\mu(\chi_S)}
=\frac{N_{\rm inter}(S)-\sum_{a\ \text{matched}}w(t_a)}{n'^4},
\tag{2.2}
\]
and the Dirichlet form is diagonal in the orthonormal cycle basis. Write `t_a=|T_a|` for a matched anchor and `M_{\rm set}(S)` for the set of matched anchors.

**Claim 2.3 (cycle bound).** For every nonconstant `S∈K(B)`, the RHS of (2.2) is at least `1+2/n'`.

*Proof.* Since `S` is a nonempty Eulerian subgraph supported in `B`, it contains a simple cycle, so `N_{\rm inter}(S)≥n'^3(n'+2)` by (L2). Split into two cases.

*Case A: every maximal run of consecutive direction-1 links of `S` along a line has length `<n'`.* Then no cube can contain a full inside segment of length `n'` from `S`, so there are no matched anchors; `w`-sum is zero. Claim 2.3 follows from (L2).

*Case B: some maximal direction-1 run of `S` has length `L≥n'`.* The two endpoint vertices of this run are each incident to exactly one direction-1 link of `S` (the run is maximal, and along a line there are only the entering and leaving direction-1 edges); even incidence forces at least one other-direction link of `S` incident to each endpoint. Any other-direction link incident to a vertex has the same coordinate-1 base value as that vertex (all directions `μ≠1` move only other coordinates; the base point shares coordinate 1 with both endpoints). Thus there are two other-direction links of `S` with base-point coordinate 1 equal to `a` and `a+L`, with `L≥n'`. Their anchor blocks are translates by `L≥n'` in coordinate 1, hence disjoint and of total size `2n'^4`. Therefore `|U_{\rm other}|≥2n'^4`, where `U_{\rm other}` is the union of anchor blocks of all other-direction links of `S`. No matched anchor lies in `U_{\rm other}`, so
\[
|M_{\rm set}(S)|\le N_{\rm inter}(S)-|U_{\rm other}|\le N_{\rm inter}(S)-2n'^4.
\]
Using `w(t)≤m²` from (2.1) for every matched anchor (`t≥1`),
\[
N_{\rm inter}(S)-\sum_{a\in M_{\rm set}}w(t_a)
\ge N_{\rm inter}(S)-m^2|M_{\rm set}(S)|
\ge (1-m^2)N_{\rm inter}(S)+2m^2n'^4.
\]
Divide by `n'^4`, insert `N_{\rm inter}(S)≥n'^3(n'+2)`, and use `0<m<1`:
\[
\frac{E_{n'}(\chi_S)}{\operatorname{Var}_\mu(\chi_S)}
\ge (1-m^2)\Bigl(1+\frac2{n'}\Bigr)+2m^2
=1+\frac2{n'}+m^2\Bigl(1-\frac2{n'}\Bigr)
\ge 1+\frac2{n'}
\]
for every `n'≥2`. ∎

For a general `Z_2`-gauge-invariant real `f=∑_{S≠∅}a_Sχ_S`, Claims 2.1-2.3 give
\[
E_{n'}(f)=\sum_{S\ne\emptyset}a_S^2 E_{n'}(\chi_S)\ge \Bigl(1+\frac2{n'}\Bigr)\sum_S a_S^2=\Bigl(1+\frac2{n'}\Bigr)\operatorname{Var}_\mu(f).
\tag{2.3}
\]
This proves the `Z_2` quotient theorem.

### 2.3 Step 2: fiber ANOVA at fixed quotient bits

Return to general finite `G` with nontrivial `χ:G→{±1}`, and let `K=kerχ` (`|K|=|G|/2`). Fix a set-theoretic section `s:{±1}→G` with `χ(s(b))=b` and `s(+1)=1_G`. Write each link variable uniquely as
\[
U_e=s(b_e)\,k_e,\qquad b_e=\chi(U_e)\in\{\pm1\},\quad k_e\in K.
\]
For the uniform (Haar) measure on `G`, `b_e` is uniform and `k_e` is uniform on `K`, independently of `b_e` and across links. Since the density of `μ` relative to product Haar is a function of the quotient bits `Q=(b_e)_e` only (all full-line products `χ(∏U_e)=∏b_e`), the conditional law of the fiber coordinates `F=(k_e)_e` given `Q` is exactly product-uniform on `K^{E}`, independent of `Q`. Hence, for any `f∈L²(μ)`,
\[
\bar f(Q):=E_\mu[f\mid Q]=E_{\text{Haar}}[f\mid Q],\qquad
g:=f-\bar f,\qquad E_\mu[g\mid Q]=0,\qquad
\operatorname{Var}_\mu(f)=\operatorname{Var}_{\mu_Q}(\bar f)+E_\mu[g^2].
\tag{2.4}
\]
Here `μ_Q` is the `Z_2` layered model of §2.2 (the quotient bits along each line have product distribution `(1+τ_t mχ(σ))/2`, and the `M` link quotient bits are uniform subject to that product). Because `f` is `G`-gauge-invariant, `\bar f` is `Z_2`-gauge-invariant and local in `B`, and `g` is `G`-gauge-invariant. In particular, `g` is invariant under gauge transformations with values in `K` at every vertex, which leave every quotient bit `Q` fixed.

**Claim 2.4 (fixed-`Q` fiber energy).** For `μ_Q`-almost every `Q`,
\[
\frac1{n'^4}\sum_x E_{\text{Haar}}[(g(Q,\cdot)-P_x^{F|Q}g(Q,\cdot))^2\mid Q]
\ge \Bigl(1+\frac2{n'}\Bigr)E_{\text{Haar}}[g(Q,\cdot)^2\mid Q],
\tag{2.5}
\]
where `P_x^{F|Q}` is conditional expectation over fiber links inside `V_x` given all quotient bits `Q` and fiber links outside `V_x`.

*Proof.* Fix `Q`. Under product uniform measure on `K^{E}`, expand `g(Q,\cdot)` by product ANOVA over the fiber links:
\[
g(Q,\cdot)=\sum_{A\subseteq E}g_A(Q,\cdot),
\]
where `g_A` has zero conditional mean in every link `e∈A` (orthogonal projections `I-E_{k_e}`). The ANOVA subspaces are orthogonal under product uniform measure. Each `g_A` is invariant under `K`-gauge transformations: a gauge transformation at vertex `v` by `k∈K` acts on each incident link's fiber coordinate by a fixed bijection of `K` (a left or right translation in section coordinates), hence is a product measure-preserving coordinate transformation that commutes with the ANOVA projections.

If `A` is nonempty and some vertex `v` is incident to exactly one link `e∈A`, gauge invariance at `v` by `K` acts transitively on the `k_e` coordinate while fixing all other coordinates of `A`; hence `g_A` is independent of `k_e`, so its zero conditional mean in `k_e` forces `g_A=0`. Therefore every nonzero component has every incident vertex of its support graph of degree at least `2`, so its support graph contains a simple cycle. By (L2), `N_{\rm inter}(A)≥n'^3(n'+2)`.

For a product-ANOVA component `g_A` with `A≠∅`: if `V_x∩A≠∅`, choose `e∈A∩V_x`. Since the outside-cube sigma-field is contained in the sigma-field of all fiber links except `e`, and `E[g_A|\text{all except }e]=0`, we get `P_x^{F|Q}g_A=0`. If `V_x∩A=∅`, `g_A` is outside-measurable and `P_x^{F|Q}g_A=g_A`. Hence, summing over `x`,
\[
\frac1{n'^4}\sum_x E[(g_A-P_x^{F|Q}g_A)^2]
=\frac{N_{\rm inter}(A)}{n'^4}E[g_A^2]\ge \Bigl(1+\frac2{n'}\Bigr)E[g_A^2].
\]
Summing orthogonally over `A` proves (2.5). ∎

### 2.4 Step 3: decomposition and conclusion

First compute `P_x^\mu\bar f`. Since `\bar f` is a function of `Q` alone and `(Q,F)` are independent under `μ` with `F` independent of `Q`, conditioning on outside full links gives the same as conditioning on outside quotient bits:
\[
P_x^\mu\bar f=E_\mu[\bar f\mid Q_{\rm out},F_{\rm out}]=E_{\mu_Q}[\bar f\mid Q_{\rm out}]=:P_x^Q\bar f.
\tag{2.6}
\]
For each `x`, split `f-\!P_x^\mu f=(\bar f-P_x^Q\bar f)+(g-P_x^\mu g)`. The two terms are orthogonal:
\[
E_\mu[(\bar f-P_x^Q\bar f)(g-P_x^\mu g)]
=E_\mu\Bigl[(\bar f-P_x^Q\bar f)\,E_\mu[g-P_x^\mu g\mid Q]\Bigr]=0,
\]
because `P_x^\mu g=E_\mu[g\mid Q_{\rm out},F_{\rm out}]` is a function of `(Q_{\rm out},F_{\rm out})` and for fixed `Q` its fiber mean equals `E_\mu[g\mid Q_{\rm out}]=E_\mu[E_\mu[g\mid Q]\mid Q_{\rm out}]=0`, and likewise `E_\mu[g\mid Q]=0`. Therefore
\[
E_{n'}^\mu(f)=E_{n'}^{\mu_Q}(\bar f)+\frac1{n'^4}\sum_x E_\mu[(g-P_x^\mu g)^2].
\tag{2.7}
\]
For the second term, `P_x^\mu g=E_\mu[g\mid Q_{\rm out},F_{\rm out}]` is measurable with respect to the coarser sigma-field `σ(Q_{\rm out},F_{\rm out})⊆σ(Q,F_{\rm out})`; the orthogonal projection `P_x^{F|Q}g=E[g\mid Q,F_{\rm out}]` has smaller residual:
\[
E_\mu[(g-P_x^\mu g)^2]\ge E_\mu[(g-P_x^{F|Q}g)^2].
\]
By Claim 2.4,
\[
\frac1{n'^4}\sum_x E_\mu[(g-P_x^\mu g)^2]
\ge \Bigl(1+\frac2{n'}\Bigr)E_\mu[g^2].
\]
By the `Z_2` theorem (2.3) applied to `\bar f`,
\[
E_{n'}^{\mu_Q}(\bar f)\ge \Bigl(1+\frac2{n'}\Bigr)\operatorname{Var}_{\mu_Q}(\bar f).
\]
Substituting both bounds into (2.7) and using (2.4) gives
\[
E_{n'}^\mu(f)\ge \Bigl(1+\frac2{n'}\Bigr)\bigl(\operatorname{Var}_{\mu_Q}(\bar f)+E_\mu[g^2]\bigr)
=\Bigl(1+\frac2{n'}\Bigr)\operatorname{Var}_\mu(f).
\]
This proves the lower bound of Theorem 1. ∎

### 2.5 Sharpness

Let `p` be a unit plaquette in the `(1,2)` plane with base points (links) `(x_0,x_1,x_2,x_3,1)`, `(x_0,x_1,x_2+1,x_3,1)`, `(x_0,x_1,x_2,x_3,2)`, `(x_0,x_1+1,x_2,x_3,2)`. Let `f_p(U)=χ(∏_{e∈p}U_e)=∏_{e∈p}b_e`, a real, gauge-invariant, local observable supported in a side-2 box. Put `S=p`. Since `B` is a legal box and `p` has three distinct link base points, `N_{\rm inter}(p)=((n'+1)^2-1)n'^2=n'^3(n'+2)`. Every maximal direction-1 run of `p` has length `1<n'` (`n'≥4` legally, in fact `n'≥2`), so Case A of Claim 2.3 applies: no anchor is matched and `P_aχ_p=0` for every cube meeting `p`. Also `〈χ_p,χ_p〉_μ=Var_μ(χ_p)=1` by (L1) and `Eχ_p=0`. Thus
\[
\frac{E_{n'}(f_p)}{\operatorname{Var}_\mu(f_p)}
=\frac{N_{\rm inter}(p)}{n'^4}
=\frac{n'^3(n'+2)}{n'^4}
=1+\frac2{n'}.
\]
Hence the lower bound is exact. ∎

### 2.6 Separator consequence

The inherited layered sign-character model (same `μ` as §1 with `g=χ`, `Gmax=v=1`) satisfies, as proved in the prior separator analysis: gauge invariance, full support, exact product-Haar contractible box marginals (`DB`/local-Haar), coarse pushforward product Haar and `(H1) BP(n_0,1)`, exact rank-one temporal transfer with `D=0` and reflection positivity, and `E/FVC` at zero total excited trace. The hidden-mode observable `f_4` on a non-path time slice satisfies
\[
\operatorname{Var}_\mu(f_4)\ge m^2,\qquad
E'_{n'}(f_4)\le \frac{16}{9}\frac{n_0}{L_0},
\]
and the composite split inequality `Var(f_4)/C_A≤E'_{n'}(f_4)` forces
\[
C_A\ge \frac{9}{16}m^2\frac{L_0}{n_0}
\]
along `L_0→\infty` with `n_0` fixed; hence `(H2)_diag` fails along dyadic towers `L_0=2^j`. This argument is independent of the corrected `BP_loc` phase rule. By Theorem 1 the same model satisfies `BP_loc(n',1+2/n')`, so
\[
E+\mathrm{FVC}+(H_1)+\mathrm{RP}/\text{rank-one transfer}+BP_{\rm loc}(n',1+2/n')\ \Longrightarrow\ (H_2)_{\rm diag}
\]
is **false in the constrained pure-link class** for every finite `G` with a nontrivial homomorphism to `±1` (e.g. `S_3,D_8,S_4` with sign character and `Z_2^d`). At `m=1/2`, `n'=4`, the profile is `BP_loc(4,3/2)` while `C_A≥9L_0/(64n_0)`. This strictly strengthens the withdrawn `BP_loc(n',15/16)` statement and restores it with proof.

---

# 3. Relation to the prior open problem

1. **The withdrawn `m^4` phase bound.** The earlier phase-selection proof claimed `P_xφ=0` for odd matched line sets and `‖P_xφ‖²≤m^4`. The odd-line exterior posterior `δ_out` is nonzero, and the exact matched weight is `m^{2|S|}E[\delta_{\rm out}^2]^{|S|\bmod 2}` for one slice, or the product formula (2.1) across independent slices. This refuted `m^4` but left the gauge-invariant global `BP_loc` constant open.
2. **Previous finite toy.** A finite `2×4` two-dimensional `Z_2` realisation had exact gauge-invariant quotient `1` on its 7 nonconstant local cycle modes. That geometry has transverse side `2`, far below the legal 4D cube/torus constraint `M≥2n'+4`, and its low ratio comes from noncontractible two-edge cycles absent in the legal 4D geometry. In the legal 4D geometry, the present proof gives the sharp quotient `1+2/n'`, e.g. `3/2` at `n'=4`.
3. **Previous repaired target.** The odd-`T` correction suggested the weaker target `BP_loc(n',1-m²)` (`3/4` at `m=1/2`). Theorem 1 gives the strictly stronger `BP_loc(n',1+2/n')≥3/2` at `n'=4`, independent of `m∈(0,1)`, and shows that the bias `m` does not lower the gauge-invariant local resampling constant below the product-Haar sharp value `1+2/n'`.
4. **What remains open.** The theorem is for the constrained pure-link layered sign-character model. Actual finite-`β` 4D `SU(2)` Wilson has no sign character and has temporal plaquette coupling absent here; actual-Wilson `BP_loc`, `(H1)`, `(H2)`, `E/FVC`, continuum and mass-gap statements remain `OPEN`. General real class functions `g` not of the form `χ∈{±1}` are outside this theorem; prior work leaves their uniform `BP_loc` constants and the separator mechanism outside the sign-character family open.

---

# 4. Reproducible exact checks

All checks are pure Python 3 standard library, deterministic, exact integer/`Fraction` arithmetic; run `python3 checks.py > checks.log` in the report directory. `checks.log` ends with `SUMMARY: 27 PASS, 0 FAIL` and exit code 0.

- **§A Geometry and constants (5 PASS).** Legal sample geometries `(b,n_0,L_0)=(2,2,8),(2,3,10),(4,2,8),(8,2,10)` giving `(n',M,rate)=(4,16,3/2),(6,20,4/3),(8,32,5/4),(16,80,9/8)`; inequalities `3/2>1>15/16>3/4`; rational-grid verification of `(1-m²)(1+2/n)+2m²-(1+2/n)=m²(1-2/n)≥0` for `n≥2`, strict for `n>2`.
- **§B Exact 4D cycle certificates (9 PASS).** At `M=16,n'=4,m=1/2`, exact anchor enumeration and matched-line histogram reproduce: single plaquette `N_inter=384`, matches `{}`, `R=3/2`; rectangles of length `1..5`: `R=3/2, 29/16, 17/8, 155/64, 689/256` with matches `{}`, `{}`, `{}`, `{1:16}`, `{2:48,1:48}` and `N_inter=384,464,544,624,704`. Each satisfies `R≥3/2`, the simple bound `R≥1+(1-m²)(N_inter-n'^4)/n'^4`, and (when matched anchors exist) the certificate `#matched≤N_inter-U_other` and `R≥(1-m²)N_inter/n'^4+m²U_other/n'^4`. Six deterministic random cycle sums at the reduced legal geometry `M=8,n'=2,m=1/2` all give `R≥2`.
- **§C Anchor-block geometry (3 PASS).** For `n'=2,3,4`: anchor block size `n'^4`; `L`-shape and consecutive-collinear triple union `n'^3(n'+2)`; two base points separated by `n'` in coordinate 1 have disjoint anchor blocks of total size `2n'^4`. Rectangle `L=5`: `#matched=96≤N_inter-U_other=192`, `U_other=2n'^4=512`.
- **§D Finite-group factorization (4 PASS).** Explicit group tables/homomorphisms for `Z_2`, `Z_2^2`, `S_3`, `D_8`, `Q_8`: nontrivial homomorphisms to `±1`, `|K|=|G|/2`, and for `M=2` line tuples the number of lifts per quotient-bit pair is exactly `|K|^2` with product quotient fixed; product-Haar cycle anchor ratio `n'^3(n'+2)/n'^4=1+2/n'`.
- **§E Corruption tests (8 PASS).** Rejected tampered plaquette anchor count `383`; single link (not a cycle, `N_inter=n'^4<n'^3(n'+2)`); rectangle with one link removed (non-Eulerian); fake matched weight `1>m²`; inadmissible `m=1,2`; altered non-homomorphism on `S_3`; fake ratio `7/5<3/2` for rectangle `L=5`; out-of-scope `n'=1` with negative surplus.

---

# 5. Final labels and open boundary

- **PROVED (constrained pure-link layered sign-character class):** Theorem 1, sharp constant `1+2/n'`, Claims 2.1-2.4, cycle bound (all `0<m<1`, all legal geometries, all real gauge-invariant local `f`), unit-plaquette sharpness, separator consequence with `BP_loc(n',1+2/n')`.
- **PROVED / exact finite checks:** all rational enumerations, anchor counts, group factorizations and corruption rejections in `checks.py`/`checks.log`.
- **OPEN:** actual finite-`β` 4D `SU(2)` Wilson `BP_loc`, `(H1)`, `(H2)`, `E/FVC`, mass gap and Clay; general non-sign-character class functions `g` in the layered model; separator mechanisms outside the constrained non-path/layered real-class family.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
