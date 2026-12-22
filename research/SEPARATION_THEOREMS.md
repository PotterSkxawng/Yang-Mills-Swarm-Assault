# SEPARATION_THEOREMS - Four-bracket PSTS separation and superselection separation for E, BP_loc, H1/H2, D, (P)/(M°), twists

**Labels:** `QUOTE`, `PROVED`, `PROVED-CONDITIONAL`, `COUNTEREXAMPLE`, `CONJECTURE`.

---

## 0. Verdict at a glance

1. **New Theorem 1 - four-bracket PSTS separation (`PROVED`).** In the class of positive symmetric torus systems (PSTS) of v4, the one-cube datum `(M°)` and even the stronger pressure datum `(B°)` do **not** imply the Smith-shaped isotropic defect `D_iso ≤ 2/137`. An explicit rank-two PSTS
   \[
   Z_\beta(n_1,n_2,n_3,n_4)=1+e^{-\beta n_1n_2n_3n_4}
   \]
   with `T=3`, `y=e^{-\beta T^4}=8/25` satisfies `(B°)` and `(M°)` at the printed thresholds, while `D_iso > 4.30` versus `2/137 ≈ 0.01460`. More strongly, for every `C>0` there is a PSTS with `b_3` arbitrarily small and `b_0/b_3>C`; there is **no universal bracket-comparison constant** `C` with `b_0,b_1,b_2 ≤ C b_3`. This resolves the open four-bracket comparison of `ESTIMATE_RELATIONS.md` §7 negatively in the abstract PSTS class.
2. **New Theorem 2 - superselection separation toy (`COUNTEREXAMPLE` in an extended measurable class).** Adjoin to the `β=0` product-Haar link theory a finite label set `K` of size `M≥2` (a neutral superselection charge), and let `P_x` condition on the label as well as the exterior links. Then, exactly and simultaneously:
   - the forest-gauge condition `D(n,α)` holds for every even `n≥2` and every `α∈(0,1)` (all `C_{V,j}=0`);
   - `BP_loc(n,1)` holds;
   - the split inequalities `(H2)` hold with `C_{A,j}=C_{B,j}=1`, `Γ=1`;
   - all near-one centre-twist bounds hold (`r_n(k)=1`, `Q_n=1` for twists acting trivially on `K`);
   - `BP`, `BP^0`, `(H1)`, `(M°)`, `(B°)` fail, and the tensor/toy Smith defect equals `15 log M > 2/137`.

   Thus no general implication from `D`, `BP_loc`, `(H2)`, or twist bounds alone to `BP`, `BP^0`, `(H1)`, `(M°)/(B°)`, or `E`-type control exists once an invisible superselection factor is allowed. This includes an explicit toy instance of “`D(n,α)` holds but `BP` fails” and “`BP_loc` holds but `E` fails”.
3. **Scope warning (non-negotiable).** `K` is not part of the link variables, so Theorem 2 is an **extension-class** separation, not a counterexample to a pure-link `D ⇒ BP` theorem for Wilson measures. The literal pure-link implication status `D ↔ BP/BP_loc` remains **OPEN** (as recorded in `ESTIMATE_RELATIONS.md` §4.7). Theorem 1 is a statement about PSTS axioms only, not a refutation of literal Smith `E` or literal v4 `(M°)` for the 4D Wilson measure.
4. **What survives unchanged (`QUOTE`/`PROVED`).** `BP ⇒ BP_loc`; `(H1)+(H2) ⇒ BP` (v7 Cor. 102); `E ⇒` twist bounds; `(P) ⇒ (M°) ⇒ (B°)`; Smith telescoping gives `D = 8b_0+4b_1+2b_2+b_3 ≥ b_3 = ψ_S` at the same scale. In particular the only proved relation between the two scalar defects is the one-way bracket `b_3 ≤ D`; Theorem 1 shows the other brackets cannot be bounded by `b_3` from PSTS axioms.

---

## 1. Pinned definitions used below

Labels in this section are `QUOTE` (from the audited source documents) or `PROVED` where re-expressed.

### 1.1 Smith isotropic defect

For an admissible side `S=ℓ_0` and cutoff spacing `a_N`, put `T=S/a_N`. Smith's bare defect is
\[
D_N(h;\ell_0) = 16\log Z_N(\ell_0)-\log Z_N(2\ell_0).
\tag{1.1}
\]
`E` is the assertion that for some admissible `ℓ_0`, all sufficiently large `N`,
\[
D_N(h;\ell_0)\le \frac{2}{137}.
\tag{1.2}
\]
In an abstract torus transfer system write `Z(T,T,T,T)` for a torus of lattice side `T` and
\[
D_{\rm iso}(T):=16\log Z(T,T,T,T)-\log Z(2T,2T,2T,2T).
\tag{1.3}
\]
This is the PSTS counterpart of (1.1), not a claim that the Wilson RG measure equals the PSTS toy.

Smith's exact telescoping (`E_ROUTES` (2.1), `CORE_REDERIVATION` §1.5) gives, with the four transverse spatial tori `s_i=(2T)^i×T^{3-i}`,
\[
b_i(T):=2\log \operatorname{Tr}A_i-\log\operatorname{Tr}A_i^2
      =2\log Z(s_i,T)-\log Z(s_i,2T)\ge0,
\tag{1.4}
\]
\[
D_{\rm iso}(T)=8b_0(T)+4b_1(T)+2b_2(T)+b_3(T).
\tag{1.5}
\]
Here `b_3(T)=2 log Z(2T,2T,2T,T)-log Z(2T,2T,2T,2T)` is exactly v4's thermal purity defect `ψ_{(2T)^3}(T)` at the same scale.

### 1.2 v4 `(M°)` and `(B°)`

Let `s=(2T)^3` be the spatial cube and `Z_s(M)=Tr R_s^M` with `R_s≥0`, top eigenvalue normalized to `1` (absorbing the bulk normalization). Then (`V4_CORE_AUDIT` §1.4, `ESTIMATE_RELATIONS` §1.2)
\[
\psi_s(T):=2\log Z_s(T)-\log Z_s(2T),\qquad X_s(T):=\log Z_s(T).
\tag{1.6}
\]
`(M°)` at `T` is `ψ_s(T) ≤ 1/4097`; `(B°)` at `T` is `X_s(T) ≤ 1/8192`. In the torus notation above:
\[
(M^\circ)\ \Longleftrightarrow\ b_3(T)\le\frac1{4097},\qquad
(B^\circ)\ \Longleftrightarrow\ \log Z(2T,2T,2T,T)\le\frac1{8192}.
\tag{1.7}
\]

### 1.3 `BP_loc`, `D(n,α)`, `(H1)+(H2)`, twists

- `BP_loc(n,ϖ)` (`QUOTE` v7 Def. 83(a)): on `Λ_L`, with `ε=ϖ n^4/L^4`, every local real gauge-invariant `f` and every integer `t≥0` satisfy
  \[
  \|K^t f-\mu(f)\|_2\le(1-\varepsilon)^t\|f-\mu(f)\|_2,
  \qquad K=\frac1{|X|}\sum_{x\in X}P_x.
  \tag{1.8}
  \]
- `D(n,α)` (`QUOTE` v7 Def. 42): in the forest gauge with active links `A`, even `n≥2`, `N_n=(n/2)^4`, `K_c=\sum_{j\in c\setminus V}C_{V,j}`, require `K_c≤αN_n` for every `2\mathbb Z^4` class `c`, where
  \[
  C_{V,j}=\sup_{Q,Q'}\frac{W_1^{d_V}(\gamma_V(\cdot\mid Q),\gamma_V(\cdot\mid Q'))}{\delta(Q_j,Q'_j)}.
  \tag{1.9}
  \]
- `(H2)` (`QUOTE` v7 Def. 99): `S(n',n;C_A,C_B)` for `(μ',c)` is
  \[
  \frac{\mu'(\operatorname{Var}(f\mid c))}{C_A}+\frac{E^c_n(F_f)}{C_B}\le E'_{n'}(f)
  \quad\text{for every real }f.
  \tag{1.10}
  \]
  `(H1)` is `BP(n_0,ϖ_0)` for the coarsest block law `μ^{(0)}_{k,L}`. v7 Cor. 102 gives `(H1)+(H2) ⇒ BP(n_k,ϖ)` with `ϖ=min(ϖ_0,1/C_A)/Γ`.
- Twist bounds (`QUOTE` `E_ROUTES` §2.2, corrected (2.5)): `E` implies on the all-`S` torus
  \[
  D\ge 8\log\frac{|\mathcal Z(G)|^3}{\sum_k r_n(k)^2},
  \qquad D\ge 8\log Q_n,\qquad
  Q_n=\frac{\operatorname{Tr}(T_0^nP_0)}{\operatorname{Tr}(\Pi_{\rm c}T_0^nP_0)}.
  \tag{1.11}
  \]
  Thus `Q_n≤e^{1/548}` and mean-square/lower bounds on `r_n(k)` are necessary; they are not sufficient.

---

## 2. Theorem 1 - Four-bracket separation in positive symmetric torus systems

### 2.1 A rank-two volume-weighted PSTS

**Definition 2.1 (`PROVED`).** Fix `β>0`. For integers `n_1,n_2,n_3,n_4≥3`, define
\[
Z_\beta(n_1,n_2,n_3,n_4):=1+\exp\!\bigl(-\beta\,n_1n_2n_3n_4\bigr).
\tag{2.1}
\]
For every spatial torus `s=(s_1,s_2,s_3)` let `T_s` be the diagonal positive self-adjoint operator on `\mathbb C^2` with eigenvalues
\[
\lambda_0(s)=1,\qquad \lambda_1(s)=\exp(-\beta s_1s_2s_3).
\tag{2.2}
\]
Then `T_s` is nonzero, positive, self-adjoint and Hilbert-Schmidt, and for every integer `M≥3`,
\[
\operatorname{Tr}(T_s^M)=1+\exp(-\beta M s_1s_2s_3)
=Z_\beta(s_1,s_2,s_3,M).
\tag{2.3}
\]
Since `Z_β≥1` and `n_1n_2n_3n_4` is symmetric, `(P1)` and `(P2)` of v4's PSTS definition hold. No other property (locality, reflection positivity beyond the positive transfer operator, Wilson form) is used or claimed.

### 2.2 Exact bracket formulas

Fix an integer `T≥3` and put
\[
y:=e^{-\beta T^4}\in(0,1).
\tag{2.4}
\]
For `i=0,1,2,3`, let `s_i` have `i` sides equal to `2T` and `3-i` sides equal to `T`, so `|s_i|=2^i T^3`. Then
\[
\operatorname{Tr}(T_{s_i}^T)=1+e^{-\beta\,T\cdot 2^iT^3}=1+y^{2^i},
\qquad
\operatorname{Tr}(T_{s_i}^{2T})=1+y^{2^{i+1}}.
\tag{2.5}
\]
Therefore
\[
b_i(y)=2\log(1+y^{2^i})-\log(1+y^{2^{i+1}}),\qquad i=0,1,2,3.
\tag{2.6}
\]
In particular:
\[
b_3(y)=2\log(1+y^8)-\log(1+y^{16}),\qquad
\log Z(2T,2T,2T,T)=\log(1+y^8),
\tag{2.7}
\]
and the weighted sum telescopes:
\[
\sum_{i=0}^3 2^{3-i}b_i(y)
=16\log(1+y)-\log(1+y^{16})
=:D(y)=D_{\rm iso}(T).
\tag{2.8}
\]
Indeed the intermediate `\log(1+y^2),\log(1+y^4),\log(1+y^8)` terms cancel:
`8(2L_1-L_2)+4(2L_2-L_4)+2(2L_4-L_8)+(2L_8-L_{16}) = 16L_1-L_{16}`.

### 2.3 Elementary exact inequalities

For `0≤y<1`:
\[
\log(1+y)\ge y-\frac{y^2}{2},\qquad
\log(1+y^m)\le y^m\quad(m\ge1),\qquad
b_3(y)\le 2y^8.
\tag{2.9}
\]
Also
\[
b_0(y)=2\log(1+y)-\log(1+y^2)
\ge 2\left(y-\frac{y^2}{2}\right)-y^2
=2y(1-y).
\tag{2.10}
\]
Hence
\[
\frac{b_0(y)}{b_3(y)}\ge \frac{2y(1-y)}{2y^8}=(1-y)y^{-7}\xrightarrow[y\downarrow0]{}\infty,
\qquad
\frac{D(y)}{b_3(y)}\ge 8\frac{b_0(y)}{b_3(y)}\to\infty.
\tag{2.11}
\]
All inequalities (2.9)-(2.11) are elementary and exact.

### 2.4 Theorem 1

> **Theorem 1 (`PROVED`, PSTS-class separation).**
> 1. **Printed-threshold separation.** Set `T=3`, `y=8/25`, and `\beta_0=-\log(8/25)/81>0`. For the PSTS `Z_{\beta_0}`:
>    \[
>    (B^\circ)\quad \log(1+y^8)\le (8/25)^8< \frac1{8192},
>    \]
>    \[
>    (M^\circ)\quad b_3(y)\le 2(8/25)^8<\frac1{4097},
>    \]
>    while
>    \[
>    D_{\rm iso}(T)=D(y)\ge 16\left(y-\frac{y^2}{2}\right)-y^{16}
>    =4.300799987911\ldots >\frac{2}{137}=0.014598540146\ldots .
>    \]
>    (The proved lower bound `4.3008` is more than `294` times `2/137`; the exact value is `D(8/25)=4.44210777…`.) Thus `(M°)` and `(B°)` hold at the printed thresholds and the Smith-shaped defect fails.
> 2. **No universal bracket comparison.** For every `C>0` there exist `β>0,T≥3` in this family with
>    \[
>    \frac{b_0(T)}{b_3(T)}>C,\qquad
>    \frac{b_1(T)}{b_3(T)}\to\infty,\quad
>    \frac{b_2(T)}{b_3(T)}\to\infty\quad\text{as }y\downarrow0,
>    \]
>    and `D_{\rm iso}(T)/b_3(T)>C`. Hence there is no constant `C`, universal over PSTS, such that `b_3≤ε` implies `b_0,b_1,b_2≤Cε` (nor `D_{\rm iso}≤C b_3`).
> 3. **Tuned multi-scale family.** For `k≥1` let `T_k=3\cdot2^k` and `\beta_k=-\log(8/25)/T_k^4`. Each `Z_{\beta_k}` is a PSTS; at scale `T_k` the parameter `y=e^{-\beta_k T_k^4}=8/25` is independent of `k`, so `(B°)` and `(M°)` hold at every scale `T_k` while `D_{\rm iso}(T_k)>4.30>2/137` for every `k`. If one prefers an astronomically smaller purity defect, `y=1/1000` gives
>    \[
>    b_3\le 2\cdot10^{-24},\qquad \log(1+y^8)\le 10^{-24},\qquad
>    D(y)\ge 16(10^{-3}-\tfrac12 10^{-6})-10^{-48}
>    =0.015992> \frac2{137},
>    \]
>    so `(M°)` and `(B°)` can hold by more than 20 orders of magnitude while `E`-type control fails.

**Proof.** The transfer eigenvalues and trace identities (2.3)-(2.8) prove the bracket formulas. For part 1, use `0<y<1` and (2.9). The exact rational bounds `2(8/25)^8 < 1/4097` and `(8/25)^8 < 1/8192` and the lower bound `16(y-y^2/2)-y^{16}>2/137` are checked by exact `Fraction` arithmetic in `checks.py` (`checks.log`, final section). Part 2 follows from (2.10)-(2.11); choosing `y` small enough gives the claim, and the same bound gives `b_1/b_3,b_2/b_3→∞` since `b_1≥2y^2(1-y^2)` and `b_2≥2y^4(1-y^4)` by the same estimate. Part 3 substitutes `\beta_k` into (2.4) and repeats the same rational inequalities. ∎

### 2.5 Why this is a real separation and what it does not say

- **`PROVED` consequence for the logical map.** v4 `(M°)` and `(B°)` are scalar conditions on the largest spatial torus `(2T)^3` (bracket `i=3`). Smith's defect `D_{\rm iso}` is dominated in the rank-two PSTS by the smallest torus bracket `b_0` (coefficient `8`, argument `y` instead of `y^8`). The two conditions therefore scale with different powers of the spectral weight, and no PSTS-only argument can recover `D_{\rm iso}≤2/137` from `b_3≤1/4097`.
- **It resolves the report follow-up negatively.** `ESTIMATE_RELATIONS.md` §7 asked whether `b_3≤ε` forces `b_0,b_1,b_2≤Cε` with universal `C` in a reflection-positive PSTS. The rank-two family shows `b_0/b_3∼y^{-7}→∞`; even the ordering `b_0≤C b_3` fails for every `C`.
- **It does not refute literal Smith `E` or literal v4 `(M°)`.** Those concern one fixed Wilson/RG measure; Theorem 1 only says that an implication `(M°) ⇒ E` must use more than v4's abstract PSTS axioms. It also does not construct a PSTS with `D_{\rm iso}≤2/137` and `(M°)` failing; that opposite literal-threshold direction remains `OPEN` (the proved bracket `D_{\rm iso}≥b_3` only gives `D_{\rm iso}≤1/4097 ⇒ (M°)`).
- **Relation to known one-way bracket.** `CORE_REDERIVATION` / `ESTIMATE_RELATIONS` §3.4 prove `D_{\rm iso}≥b_3=ψ_S`. Theorem 1 shows this inequality is sharp in the sense that no converse bound `D_{\rm iso}≤F(b_3)` with `F(b_3)/b_3` bounded exists; only a y-dependent bound through the other brackets could hold.

---

## 3. Theorem 2 - Superselection separation toy: `D`, `BP_loc`, `(H2)` and twists do not control `BP` or `E`

### 3.1 The extended torus measure

**Definition 3.1 (`COUNTEREXAMPLE` toy; extended measurable class).** Fix a compact group `G` (e.g. `SU(2)` with `|\mathcal Z(G)|=2`) and even torus `Λ_L`. Let:
- `λ_L` be normalized product Haar measure on the link variables `U=(U_e)_{e\in E(Λ_L)}` (the `β=0` Wilson measure);
- `K` be a finite set of "superselection labels" with `M=|K|≥2`; for `SU(N)` take the labels neutral under the centre twists;
- `\Omega_L^{\rm ext}=G^{E(Λ_L)}\times K`, with probability measure
  \[
  \mu_L^{\rm ext}=\lambda_L\otimes \operatorname{Unif}(K).
  \tag{3.1}
  \]
- Gauge transformations act only on the link factor. Let `\mathcal A_L^{\rm ext}` be all gauge-invariant measurable functions `F(U,\kappa)` on `\Omega_L^{\rm ext}`. A function is **local** if it depends only on the links with base points in a box of side at most `L/2` (and hence is independent of `\kappa`, as in v7's link-locality).
- For a cube `V_x`, let `P_x^{\rm ext}` be conditional expectation given `\kappa` and all links outside `V_x`. Define `E_n^{\rm ext}` and `K^{\rm ext}` from `P_x^{\rm ext}` exactly as in (1.8). This is the natural lift in which the global label is known once the exterior is specified.
- The forest-gauge specification `\gamma_V` is the link specification at `β=0`: density `1` on active-link configurations `G^V`, i.e. product Haar on `V` independent of exterior links. `D(n,α)` is evaluated on this link specification.

The factor `K` is a pair `(\kappa)` per configuration, not a link variable. This is an extension of the link algebra; see §3.5 for the scope caveat.

### 3.2 Theorem 2

> **Theorem 2 (`PROVED` for the toy; `COUNTEREXAMPLE` in the extended class).** For every `n≥2` and every even `L≥2n+4`:
> 1. **`D(n,α)` holds exactly.** `\gamma_V` is product Haar independent of the exterior, so `C_{V,j}=0` for every `j\notin V`; hence `K_c=0≤αN_n` for every class `c` and every `α\in(0,1)`.
> 2. **`BP_loc(n,1)` holds.** Every local `f` is independent of `\kappa`, and on the product-Haar link factor `BP(n,1)` holds (proof below); hence `BP_loc(n,1)` holds on `\Lambda_L`.
> 3. **`BP` and `BP^0` fail for every `n≥2,\varpi>0`.** Choose a nonconstant real `h` on `K` with `\mu_L^{\rm ext}(h)=0` (for `SU(N)` take any real `h(\kappa)`; it is neutral because labels are neutral). Then `P_x^{\rm ext}h=h`, so `E_n^{\rm ext}(h)=0` while `\operatorname{Var}(h)>0`. Hence no `\varpi>0` can satisfy `BP(n,\varpi)` or `BP^0(n,\varpi)`.
> 4. **`(H2)` holds with `C_{A,j}=C_{B,j}=1`, `Γ=1`; `(H1)` fails.** Let the dyadic tower have fine length `2L`, coarse length `L`, `n'=2n`, and extend the straight-path map by `c_{\rm ext}(U,\kappa)=(c(U),\kappa)`. For each fixed `\kappa`, the link factor is product Haar; v7 Prop. 103(i)/Cor. 104 gives `S(n',n;1,1)` (equivalently (1.10) with both constants `1`) on every link slice. Since `P_x^{\rm ext}`, `E^c_n` and `E'_{n'}` act slicewise in `\kappa` and integrate linearly over `K`, summing over `\kappa` yields `S(n',n;1,1)` on all of `\mathcal A^{\rm ext}`. Hence `(H2)` holds at every scale with `C_A=1,\Gamma=1`. But on the coarsest law `h(\kappa)` still has `E_{n_0}(h)=0<\varpi_0\operatorname{Var}(h)`, so `(H1)` fails for every `n_0,\varpi_0`.
> 5. **Twists and toy transfer defect.** Extend the transfer operator by the identity on `\mathbb C^M`; then `Z^{\rm toy}(S)=M` for both torus sides `S` and `2S`, so the Smith-shaped defect in the tensor toy is
>    \[
>    D^{\rm toy}=16\log M-\log M=15\log M\ge15\log2=10.3972\ldots>\frac2{137},
>    \tag{3.2}
>    \]
>    and `\log Z(2T,2T,2T,T)=\log M` so both `(M°)` and `(B°)` fail as well (`\log 2=0.6931\gg1/4097,1/8192`). If the centre twists act trivially on the neutral label space (and on the rank-one link vacuum), then
>    \[
>    r_n(k)=1\quad\text{for all }k,\qquad Q_n=1,
>    \tag{3.3}
>    \]
>    so all near-one twist bounds (`r_n(k)\ge r_{\min}`, `Q_n\le e^{1/548}`) hold, while `D^{\rm toy}` and `(M°)` fail. (Taking `SU(2)` centre-sector labels with `M=|\mathcal Z(SU(2))|^3=8` gives `D^{\rm toy}=15\log8=31.1916…`; making twists regular instead of trivial gives `r=0` and shows twist bounds can also fail for a different action on `K`.)

**Proof of product-Haar `BP(n,1)` (`PROVED`).** Let `f\in L^2(\lambda_L)` be real, mean zero. Expand `f=\sum_{A\ne\varnothing} f_A` in the product-Haar Hoeffding/ANOVA decomposition, where `f_A` depends only on the links in `A` and has zero conditional mean in each link of `A`. Then `\operatorname{Var}(f)=\sum_{A\ne\varnothing}\|f_A\|_2^2`, and `P_x f` keeps exactly the terms `f_A` with `A\cap V_x=\varnothing`. Thus
\[
\lambda_L\big((f-P_x f)^2\big)
=\sum_{A:A\cap V_x\ne\varnothing}\|f_A\|_2^2,\qquad
\sum_{x\in X}\lambda_L\big((f-P_x f)^2\big)
=\sum_{A\ne\varnothing} N(A)\|f_A\|_2^2,
\]
where `N(A)=|\{x:V_x\cap A\ne\varnothing\}|`. For nonempty `A`, pick `e\in A`; every link lies in exactly `n^4` cubes, so `N(A)\ge n^4`. Therefore `E_n(f)\ge\sum_{A\ne\varnothing}\|f_A\|_2^2=\operatorname{Var}(f)`, i.e. `BP(n,1)` holds. Restricting to gauge-invariant functions changes nothing; adjoining an independent label `\kappa` leaves local functions unchanged. ∎

### 3.3 What Theorem 2 separates

In the extended class, the following combinations hold simultaneously:
\[
D(n,\alpha)\ \text{(all }n,\alpha),\qquad
BP_{\rm loc}(n,1),\qquad
(H2)\ \text{with }C_A=C_B=1,\Gamma=1,\qquad
r_n(k)=1,\ Q_n=1,
\tag{3.4}
\]
while
\[
BP,\quad BP^0,\quad (H1),\quad (M^\circ),\quad (B^\circ),\quad
D^{\rm toy}=15\log M>\frac2{137}\ \text{(E-type) all fail.}
\tag{3.5}
\]
Consequences (all labeled `COUNTEREXAMPLE` for the extended class, not pure Wilson links):

- `BP_loc` does **not** imply `BP` even when the neutral sector is tested as well (`BP^0` fails), nor `(M°)`, `(B°)`, or `E`-type control.
- `BP_loc + (H2)` does **not** imply `(H1)` or `BP`; only `(H1)+(H2) ⇒ BP` is valid, and here `(H1)` fails exactly because the label mode is invisible to local blocks.
- `D(n,α)` can hold for every `α>0` while `BP` fails and while `(M°)`/`E`-type bounds fail. Thus `D` alone cannot bound nonlocal/topological modes.
- Twist bounds alone can hold exactly (`r=1,Q=1`) while `D^{\rm toy}` and `(M°)` fail; they do not even see neutral superselection multiplicity in this toy.

### 3.4 Why the label makes `BP` fail while `BP_loc` holds

The asymmetry is structural:
- A local function supported in a box of side `≤L/2` is independent of `\kappa`; its distribution and cube expectations see only the product-Haar link factor, so `BP_loc` has no information about `K`.
- `BP` and `BP^0` quantify over all gauge-invariant functions, including the global label function `h(\kappa)`. Because `P_x^{\rm ext}` conditions on `\kappa` (the label is a global superselection charge, not resampled by local link updates), `P_x^{\rm ext}h=h`; local block moves cannot change the label. Hence `E_n^{\rm ext}(h)=0` with positive variance.
- `D(n,α)` is a property of the link conditional kernel `\gamma_V`; at `β=0` it is independent of the exterior and has `C_{V,j}=0`, completely blind to `K`.
- The tensor/transfer trace counts all `M` labels, multiplying `Z`; the isotropic defect picks up `16\log M-\log M=15\log M`.

This is the exact mechanism that a pure-link proof of `D ⇒ BP` or `BP_loc ⇒ E` would have to exclude: an invisible global sector on which local blocks act trivially.

### 3.5 Scope caveat: pure-link versus extended

`Theorem 2` enlarges the measurable space by a classical factor `K`; it is not a measure on `G^{E(Λ_L)}` alone. Therefore:

- It does **not** refute `D(n,α) ⇒ BP(n,ϖ)` or `BP_loc ⇒ E` as statements about pure-link Wilson measures at finite `β>0`, where `\mathcal A_L` consists only of gauge-invariant functions of links and there is no independent label factor.
- It **does** prove that any proof of such implications must use, explicitly or implicitly, a condition ruling out superselection charges invisible to the local link algebra. `D` (a block-specification estimate), `BP_loc` (local test functions), `(H2)` (a coarse/fine local Dirichlet comparison), and twist near-one ratios do not by themselves supply such a condition.
- The literal pure-link status of `D ↔ BP/BP_loc` remains **OPEN**, consistent with `ESTIMATE_RELATIONS.md` §4.7. The pure-link toy tests there (massless/massive Gaussian) do not separate them; Theorem 2 identifies the missing hypothesis for any general implication.

---

## 4. Updated implication/separation table

Legend: `Y` = proved; `N` = counterexample in the stated class; `N*` = counterexample in the PSTS class (Theorem 1); `N_ext` = counterexample in the extended superselection class (Theorem 2); `?` = open/no proof. All `N*` and `N_ext` rows are abstract/toy, not assertions about the literal 4D Wilson tuning.

| source ⇒ target | status | witness / reason |
|---|---:|---|
| `BP ⇒ BP_loc` | Y | v7 Thm. 84(i); `CORE_REDERIVATION` §1.6 |
| `(H1)+(H2) ⇒ BP(n_k,ϖ)` | Y | v7 Cor. 102 / Thm. 101; `CORE_REDERIVATION` §1.8 |
| `BP_loc ⇒ BP` | N | v7 Prop. 132(ii) flat connection; Theorem 2 (`N_ext`, `BP^0` fails) |
| `BP_loc ⇒ (M°),(B°)` | N_ext | Theorem 2: `BP_loc(n,1)` holds, `\log M>\log2\gg1/4097,1/8192` |
| `BP_loc ⇒ E` (PSTS-shaped defect) | N_ext | Theorem 2: `D^{\rm toy}=15\log M>2/137`; pure Wilson `?` |
| `D(n,α) ⇒ BP` | N_ext | Theorem 2: `C_{V,j}=0` all `n,α`; `BP` fails. Pure-link `?` |
| `D(n,α) ⇒ BP_loc` | ? | no counterexample (Theorem 2 holds for both); no proof |
| `D(n,α) ⇒ E/M°` | N_ext | Theorem 2: `D` holds for all `α`, `(M°)` and `E`-type fail; pure-link `?` |
| `BP_loc + (H2) ⇒ (H1)` | N_ext | Theorem 2: `BP_loc`, `(H2)` (`C_A=C_B=1`) hold; `(H1)` fails |
| `BP_loc + (H2) + D + twist ⇒ E` | N_ext | Theorem 2: all four antecedent blocks hold; `E`-type fails |
| `M° ⇒ D_iso≤2/137` | N* | Theorem 1: `y=8/25`; `B°` and `M°` hold, `D_iso>4.30>2/137` |
| `B° ⇒ D_iso≤2/137` | N* | same witness (`B°` is stronger than `M°` here) |
| `b_3≤ε ⇒ b_0,b_1,b_2≤Cε` | N* | Theorem 1(2): `b_0/b_3∼y^{-7}→∞` |
| `E ⇒ twist bounds` | Y | Smith Prop. 4.36; `E_ROUTES` (2.4)-(2.5), corrected `Q_n≤e^{1/548}` |
| `twist bounds ⇒ E` | N/N_ext | `ESTIMATE_RELATIONS` §4.3 (neutral excitation, gap positive); Theorem 2 with `r=Q=1` |
| `(P) ⇒ (M°) ⇒ (B°)` | Y | v4 Lemma 35, Thm. 56/107; `V4_CORE_AUDIT` §2.2, §2.6 |
| `(B°) ⇒ (M°)` at printed thresholds | N | `ESTIMATE_RELATIONS` §4.1 rank-two transfer (+`4.47×10^{-8}`) |
| `(M°) ⇒ (P)` | N | `ESTIMATE_RELATIONS` §4.2 quantifier toy |
| `E_iso ⇒ M°` at literal thresholds | ? | only `D_iso≥b_3`; no converse bound in general PSTS proved here |
| `D_iso≤1/4097 ⇒ M°` | Y | Smith telescoping `b_3≤D_iso`; `ESTIMATE_RELATIONS` §3.4 |
| `D_iso≤1/8192 ⇒ B°` | Y | same bracket plus `ψ≥X` / Lemma 35 |

**Takeaway for the campaign.** The table separates the **deterministic consumer arrows** (which are valid and checked) from **cross-lane implications** (which are either false in the natural abstract/toy classes or open for pure Wilson measures). The new negative results do not reduce the difficulty of proving `E`, `BP_loc`, `(H1)+(H2)`, `D`, or `(M°)` for 4D SU(2); they show which hypotheses cannot be dropped from any proposed implication proof.

---

## 5. Reproducibility

All numerical checks are in `checks.py`; full output is in `checks.log`.

- `checks.py` uses only `decimal` and `fractions` from the Python standard library.
- Exact rational section verifies, with `Fraction`:
  - `(8/25)^8 < 1/8192` (`B°`);
  - `2(8/25)^8 < 1/4097` (`M°`);
  - `16(y-y^2/2)-y^{16} > 2/137` for `y=8/25` and `y=1/1000`;
  - `(1-y)/y^7 > 10^{20}` for `y=1/1000`.
- Decimal section prints brackets `b_0..b_3`, the telescoping identity error (`|D-D_from_brackets|<10^{-63}`), the threshold root `y_*=0.3242049423546…` where `b_3=1/4097`, and the root `y_{\rm cross}=0.00091282513…` where `D=2/137` with `b_3≈9.64×10^{-25}`.
- No floating-point value is used as a proof step; the proof uses only the elementary inequalities (2.9)-(2.11) and the exact rational checks above.

---

## 6. Limitations and non-claims

1. **Theorem 1 is a PSTS theorem, not a 4D Wilson theorem.** The rank-two system `Z_\beta(n)=1+e^{-\beta n_1n_2n_3n_4}` satisfies v4's `(P1),(P2)` with positive self-adjoint transfer matrices, but it is not asserted to arise from a local 4D lattice gauge action. It proves non-implication from the PSTS axioms and invalidates any universal bracket-comparison claim in that class; it does not refute literal `(M°) ⇒ E` for the tuned SU(2) Wilson measures.
2. **Theorem 2 is an extended-class counterexample.** Its label space `K` is a classical superselection factor outside the link variables. It proves `D`, `BP_loc`, `(H2)`, and twist bounds are not sufficient in that extended class and identifies the missing no-invisible-sector hypothesis. It does **not** settle the pure-link `D ⇒ BP/BP_loc` question; that remains open.
3. **No dynamical claim.** Nothing here proves `E`, `BP_loc`, `(H1)`, `(H2)`, `D`, `(P)`, or `(M°)` for any 4D gauge measure; no existence, nontriviality, OS/Wightman, or mass-gap statement is claimed.

---

## 7. Suggested next bounded tasks (if continued)

1. **Pure-link `D` versus `BP_loc`:** try to construct a pure-link Gaussian or finite-group counterexample where `D(n,α)` holds but local `BP_loc` fails by exploiting non-Lipschitz test functions (the gap between `W_1` in `D` and `L^2` in `BP_loc`), or prove a `W_1`-to-`L^2` implication under a Lipschitz-density/finite-diameter hypothesis.
2. **Literal `E_iso` versus `M°` in restricted PSTS:** determine whether, in the volume-exponential subclass `Z(n)=F(n_1n_2n_3n_4)` with `F` a Laplace transform of a positive measure, `D_iso≤2/137` forces `(M°)` at the printed threshold (our estimates suggest `E_iso` is much stronger there), and whether a non-product PSTS can realize `E_iso` small with `b_3` large.
3. **Formalization:** turn Theorem 1 and the exact rational inequalities of `checks.py` into a small Lean module; Theorem 2 is finite-probability algebra and can be formalized as an abstract measure-extension lemma.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
