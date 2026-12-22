# XAVG_RP - Averaged exterior-information bound `(X_avg)`: operator identities, boundary-layer reduction, exact p=1, and sharp p=2 obstruction

**Work dir (all writes):** `[internal archive]`.
**Labels:** `QUOTE`, `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `CONJECTURE`.

---

## 0. Verdict at a glance

1. **Exact operator form of `(X_avg)` and of the missing response - `PROVED`.** Let `U F=F∘c`, `Q=UU^*`, `P'_x` the fine-cube exterior conditional expectation, and `P_T=P_{T(x)}^{μ^c}` the coarse conditional expectation given coarse links outside `T(x)`. Define
   \[
   M_x:=U^*P'_xU,\qquad D_x:=M_x-P_{T(x)}\ge0,\qquad D_x=(I-P_{T(x)})M_x(I-P_{T(x)}).
   \tag{0.1}
   \]
   Then for every real `F∈L²(μ^c)` and `g_x=F-P_{T(x)}F`:
   \[
   \|P'_x(g_x\circ c)\|^2=\langle F,D_xF\rangle,\qquad
   \sum_x\|g_x\|^2=\langle F,A F\rangle,\quad A:=\sum_x(I-P_{T(x)}),
   \tag{0.2}
   \]
   and `(X_avg)` with constant `ε_X` is exactly the operator inequality
   \[
   \boxed{\ S:=\sum_{x\in X'}D_x\ \le\ \varepsilon_X\, A=\varepsilon_X\sum_x(I-P_{T(x)})\ }
   \tag{0.3}
   \]
   on mean-zero `L²(μ^c)`. Equivalently `E'_{n'}(F∘c) ≥ (1-ε_X)Σ(F)` (v7 Prop. 109(ii) gives the upper `E'≤Σ`). `M_x` is the self-adjoint Markov kernel of “fine cube-`x` heat-bath followed by coarse-graining”; `D_x` is the nonnegative innovation operator. `M_x` fixes `σ(c_{E\T(x)})` pointwise, whence `M_xP_T=P_TM_x=P_T` and (0.1). Also `D_x=A_xA_x^*` with `A_xh=(I-P_T)E[h|c]`, `h∈L²(F'_x)` (`PROVED`). For any Haar refinement / `β_W=0` product measure, `D_x=0` identically and `ε_X=0`.

2. **Reduction of `(X_avg)` to two named inputs; exact p=1 - `PROVED`.**
   - **(BP_f) fine Poincaré at the cube size `n'`:** `E'_{n'}(f)≥ϖ Var_{μ'}(f)` for all real `f∈A'` (equivalently `Σ(F)≥ϖ||F||²` for all coarse mean-zero `F`, using `E'_{n'}(F∘c)≤Σ(F)`).
   - **(BL) boundary-layer operator bound:** `||S||=||∑_x D_x||_{L²(μ^c)} ≤ C_∂ n'^3` (in `d=4`; generally `C_∂ n'^{d-1}`).

   Then `(X_avg)` holds with
   \[
   \boxed{\ \varepsilon_X\le \frac{C_\partial}{\varpi\,n'}=:\frac{B}{n'},\qquad p=1,\ B=\frac{C_\partial}{\varpi}.\ }
   \tag{0.4}
   \]
   Indeed `⟨F,SF⟩≤C_∂n'^3||F||²≤(C_∂/(ϖ n'))·n'^4Σ(F)=(C_∂/(ϖ n'))∑_x||g_x||²`. This is an algebraic theorem, no approximation.

3. **Status of the two inputs - honest.**
   - **(BP_f) is `PROVED` unconditionally by v7 Theorem 72(i) in the strong-coupling range** (`QUOTE` + exact arithmetic): with `c=|β_W|/4`, `ξ=18c=9|β_W|/2<1`, `α_{n'}=c(18n'-3)/((1-18c)n'^2)`, `BP(n',1-α_{n'})` holds on every torus with `M=2L≥2n'+4`. For `n'≥4` this is admissible for `|β_W|<64/357=0.1792717…` (worst `n'=4`); then `ϖ=1-α_{n'}≥1-α_4>0` (`1-α_4=0.28125` at `β_W=1/6`, `0.69196` at `β_W=1/8`). For weak coupling/along tuning (BP_f) is open.
   - **(BL) is NOT proved here for Wilson at any `β_W>0`.** It is the sharpened single remaining exterior-covariance input in this route; a v7-coupling/depth-weighted martingale proof is sketched (§3.3) and labelled `PROOF SKETCH WITH GAPS`. It holds exactly in the iid block-average Gaussian (`C_∂=1`, `d=1`; §4.1) and numerically in the 1D periodic massive Gaussian (`C_∂(m)=lim||S||` finite independent of `n`, §4.2).

4. **Exact p=1 is sharp; p=2 is false in a reflection-positive Gaussian block model - `PROVED` (first chaos) / `COUNTEREXAMPLE` to p≥2.** In the 1D reflection-positive iid-fine Gaussian with block-average map `c_y=(φ_{2y}+φ_{2y+1})/2`, `b=2`, `n'=2n`, first-chaos computation gives
   \[
   \varepsilon_X^{\text{linear}}(n)=\frac{1}{n'+1}=\frac{1}{2n+1}\quad\text{exactly for every }n\ge2,
   \tag{0.5}
   \]
   achieved with exact operator identities (even cubes have `D_x=0`; odd cubes cut exactly two blocks and each conditional-expectation projection has first-chaos norm squared `1/2`). Hence the full-space `ε_X≥1/(n'+1)`, so `ε_X=O(B/n'^{1+δ})` is impossible for any `δ>0` in this RP model even though its fine field has a uniform spectral gap. In the correlated periodic massive Gaussian, `n'ε_X` converges to the finite constant `||∑_x D_x||` (e.g. `2.4893` at `m²=0.1`, `1.8363` at `m²=1`, `1.1741` at `m²=10`), confirming p=1 with `B=lim∑D_x` and no p=2 (`n²ε_X→∞`, `NUMERICAL`, §4.2). For the tiny-mass sequence `m²=1e-8` on `L=2n+4`, `nε_X` grows slowly `1.43→2.06` for `n=4→64`: without a uniform gap/BP constant, `B` is not uniform (`NUMERICAL`).

5. **Exact consequence for report's theorem - `PROVED-CONDITIONAL` on (BL).** Inserting `ε_X≤B/n'` (p=1) into report Theorem 3.1 with (F) and (D) (`R≤C_R n'^4`, e.g. `R_shell` or v7 `R_{n'}`, `C_R≈16` asymptotically) gives `η≤√(B C_R C_F^0)/√n'`, hence
   \[
   C_A\le\frac{C_F^0}{1-\eta},\qquad
   C_B\le 1+\frac{K_1}{\sqrt{n'}},\qquad K_1=2B+2\sqrt{B C_R C_F^0}\ \ (\text{for }n'\ge N_0),
   \tag{0.6}
   \]
   which along `n_j=2^{j-1}n_1` has bounded product `∏_{i=j}^k C_{B,i}≤exp((2+\sqrt2)K_1/\sqrt{n_{j-1}})` (summable, sufficient for Cor. 102 / BP/gap). This is **not** the literal `1+K/n'`; that requires p=2 or `R=O(n'^3)`. report §4.3 proves the shell kernel cannot have `R=O(n'^3)` without new cancellation, and §4 below proves p=2 fails already in an RP Gaussian toy; so the p=1 route through `(F),(X_avg),(D)` tops out at the `1/√n'` fallback. No a candidate result claim; in particular `(BL)` and weak-coupling `(BP_f)` remain open.

---

## 1. Exact Hilbert-space identities

### 1.1 Notation (`QUOTE`/`PROVED`, matching report §3)

We are in v7's setting: fine torus `Λ_{bL}`, `b=2`, coarse torus `Λ_L`, `n'=2n`, straight-path block map `c`, coarse links `E=π(e)`-paths `π(e)`. For `F∈L²(μ^c)` let `F∘c=UF`, `Q=UU^*=E[·|c]`. For a fine cube `V'_x`, `F'_x` is the σ-algebra of fine links outside `V'_x`, `P'_x=Π_{F'_x}`. Let `T(x)={e∈E: π(e)∩V'_x≠∅}` and `P_T=P_{T(x)}^{μ^c}=E_{μ^c}[·|c_e,e∉T(x)]`; `σ(c_{E\T(x)})⊂F'_x` (v7 Def. 107, `QUOTE`). For `F∈L²(μ^c)` set `g_x=F-P_TF` and `Σ(F)=n'^{-4}∑_x μ^c(g_x^2)`. The target `(X_avg)` (report eq. (15)) is
\[
\sum_x\|P'_x(g_x\circ c)\|^2_{L^2(\mu')}\le\varepsilon_X\sum_x\|g_x\|^2_{L^2(\mu^c)}.
\tag{1.1}
\]

### 1.2 Proposition 1 (operator form) - `PROVED`

Define on `L²(μ^c)`:
\[
M_x:=U^*P'_xU,\qquad D_x:=M_x-P_T,\qquad S:=\sum_xD_x,\qquad A:=\sum_x(I-P_T).
\tag{1.2}
\]
Then:
1. `M_x` is self-adjoint, `0≤M_x≤I`; it is the Markov operator of the coarse transition obtained by sampling the fine cube `V'_x` from its Wilson Gibbs conditional given exterior (`γ^0_{V'_x}`) and applying `c`.
2. `M_x` fixes `P_T`-measurable functions (`M_xP_T=P_T`), hence `P_TM_x=P_T` by self-adjointness. Therefore `D_x` is self-adjoint, `D_x≥0`, `D_x≤I-P_T`, and `D_x=(I-P_T)D_x(I-P_T)=(I-P_T)M_x(I-P_T)`.
3. For every `F∈L²(μ^c)`, with `g_x=(I-P_T)F`:
   \[
   \langle F,D_xF\rangle=\langle g_x,M_xg_x\rangle=\|P'_x(g_x\circ c)\|^2,\qquad
   \langle F,AF\rangle=\|g_x\|^2.
   \tag{1.3}
   \]
4. Consequently `(X_avg)` with constant `ε_X` is equivalent to `S≤ε_X A` as quadratic forms on `L²(μ^c)`; and using v7 Prop. 109(ii) for `f=F∘c` (the fibre term vanishes),
   \[
   E'_{n'}(F∘c)=\Sigma(F)-n'^{-4}\langle F,SF\rangle\le\Sigma(F).
   \tag{1.4}
   \]
5. Dual form: with `H_x=L²(F'_x)`, define `A_x:H_x→L²(μ^c)` by `A_xh=(I-P_T)E[h|c]`. Then `A_x^*F(h)=⟨F,A_xh⟩` and
   \[
   D_x=A_xA_x^*.
   \tag{1.5}
   \]
   Because the Wilson interaction has finite range, for `h∈L²(F'_x)` the conditional expectation `E[h|c]` depends only on coarse links within a finite boundary shell of `V'_x` and outside `T(x)`; hence `A_xh`, and therefore the range of `D_x`, is supported on a finite-width coarse boundary layer `T_{bd}(x)⊂T(x)` around `∂V'_x` (`PROVED` for finite-range Gibbs measures with strictly positive density; no decay rate is implied by this algebraic support statement).

**Proof.** `M_x=U^*P'_xU` is a compression of an orthogonal projection, hence `0≤M_x≤I`; self-adjoint since `U` is an isometry (`c_*μ'=μ^c`). If `h` is `σ(c_{E\T})`-measurable, then `h∘c` is `F'_x`-measurable because every path `π(e)` with `e∉T` lies outside `V'_x`; thus `P'_x(h∘c)=h∘c`, i.e. `M_xh=h`, giving `M_xP_T=P_T` and `P_TM_x=P_T` by adjoint. With `g_x=(I-P_T)F`, `M_xg_x=(M_x-P_T)g_x=D_xg_x`, and `U M_xg_x=P'_xU g_x`; since `U` is an isometry, `‖P'_xg_x∘c‖²=⟨g_x,M_xg_x⟩=⟨F,D_xF⟩`. The remaining statements are immediate. For (1.5), `A_x^*:L²(μ^c)→H_x` is `A_x^*F=Π_{F'_x}(F∘c)` (because for `h∈L²(F'_x)`, `⟨F,A_xh⟩=⟨F∘c,h⟩`); hence `A_xA_x^*F=(I-P_T)E[Π_{F'_x}(F∘c)|c]=(I-P_T)E[F∘c|c]=M_xF-P_TF=D_xF`. ∎

**Remark 1.1 (`M_x-P_T` is the Wilson leakage).** For a Haar refinement, v7 Lemma 108(ii) gives `M_x=P_T`, so `D_x=0` and `ε_X=0`; for Wilson at `β_W≠0`, v7 Prop. 112 says `D_x≠0` in general. v7's uniform `(X)` is `‖D_x‖≤q²` with `q=ξ/(1-ξ)` (v7 Thm. 119(i)), which yields the uniform bound `S≤q²A`; our `(X_avg)` needs the averaged operator bound (0.3), where the boundary-layer structure of `D_x` gives the expected gain `1/n'`.

---

## 2. Conditional theorem: `(X_avg)` with exact `p=1`

### 2.1 Theorem 2.1 (`BL + BP_f ⇒ (X_avg)`, p=1) - `PROVED`

Fix `n'≥2`, `b=2`, torus side conditions of v7 (e.g. `L≥2n+4`, `bL≥2n'+4` even). Assume:

**(BP_f)** There is `ϖ>0` such that for every real `F∈L²(μ^c)`,
\[
\Sigma(F)\ :=\ \frac1{n'^4}\sum_x\|F-P_{T(x)}^{μ^c}F\|_{L^2(\mu^c)}^2\ \ge\ \varpi\,\operatorname{Var}_{\mu^c}(F).
\tag{2.1}
\]
(Sufficient: the fine measure satisfies the cube Poincaré inequality `BP_{μ'}(n',ϖ)` of v7, because `E'_{n'}(F∘c)≥ϖ Var_{μ'}(F∘c)=ϖ Var_{μ^c}(F)` and `E'_{n'}(F∘c)≤Σ(F)` by (1.4).)

**(BL) Boundary-layer exterior-covariance operator bound.** There is `C_∂<∞` such that
\[
\|S\|_{L²(\mu^c)\to L²(\mu^c)}=\Big\|\sum_{x\in X'}D_x\Big\|\le C_\partial\,n'^3
\tag{2.2}
\]
(in dimension `d`: `C_∂ n'^{d-1}`). Then for every real `F∈L²(μ^c)`,
\[
\sum_x\|P'_x(g_x\circ c)\|^2
=\langle F,SF\rangle\le C_\partial n'^3\|F\|^2
\le \frac{C_\partial}{\varpi\,n'}\cdot n'^4\Sigma(F)
=\frac{C_\partial}{\varpi\,n'}\sum_x\|g_x\|^2.
\tag{2.3}
\]
Thus `(X_avg)` holds with
\[
\boxed{\ \varepsilon_X\le \varepsilon_X^{\rm cond}:=\frac{B}{n'},\qquad B:=\frac{C_\partial}{\varpi},\qquad p=1.\ }
\tag{2.4}
\]
If instead `(BL)` holds at strength `C_∂ n'^2`, the same proof gives `p=2`; if `(BL)` holds with a log/`o(n'^3)` boundary count, one gets the corresponding `B` / `log` factor.

**Constants are exact:** no shell decay constant enters (2.3)-(2.4) except through `C_∂`; `B` is literally `C_∂/ϖ`. The boundary exponent `n'^3` is forced by the 4D path/cube count of §2.3 (a fixed coarse path is cut by exactly `2n'^3` cube translates out of the `n'^4` translates for which it belongs to `T(x)`).

### 2.2 What is proved about `(BP_f)` and its exact coupling range - `QUOTE` + `PROVED`

v7 Theorem 72(i) (`QUOTE`, flow lines 5140-5180): on a torus with side `≥2m+4`, if the single-link coefficients satisfy `C^0_{ee'}≤c` for partners and `18c<1`, then `BP(m,1-α_m)` holds for every real `L²` function with
\[
\alpha_m=\frac{c(18m-3)}{(1-18c)m^2}.
\]
For the fine SU(2) Wilson measure on `Λ_{2L}` with torus side `2L=4n+8=2n'+8`, the cube size `m=n'=2n`, and v7's normalization `c=|β_W|/4` (v7 proof of Thm 1/Cor. 74: `C^0_{ee'}≤|β_W|/4` for SU(2)), we have `ξ=18c=9|β_W|/2`. Therefore, for every `|β_W|<2/9` with `α_{n'}<1`, `BP_{μ'}(n',1-α_{n'})` holds uniformly in the torus. Since `α_{n'}` decreases in `n'` (`d/dn((18n-3)/n²)<0` for `n>1/3`), for all `n'≥4` this holds in the exact range
\[
|\beta_W|<\frac{64}{357}=0.1792717\ldots,\qquad
\varpi(\beta_W):=1-\alpha_4
=1-\frac{69|\beta_W|}{64(1-\frac92|\beta_W|)}>0.
\tag{2.5}
\]
Examples: `ϖ(1/8)=1-69/224=155/224≈0.6920`, `ϖ(1/6)=1-23/32=9/32=0.28125`. Then by (1.4), `(BP_f)` holds with `ϖ=ϖ(β_W)` uniformly in `n'≥4` and the torus. For `|β_W|≥2/9` (weak coupling/tuning) v7 Thm 72 does not apply and `(BP_f)` is open; our theorem is conditional there. At `β_W=0`, `D_x=0`, so `(X_avg)` holds with `ε_X=0` without `(BL)`.

**Corollary 2.2 (conditional `(X_avg)` in strong coupling, modulo BL) - `PROVED-CONDITIONAL` on (BL).** For `0≤|β_W|<64/357` and `n'≥4`, if `(BL)` holds with constant `C_∂(β_W)`, then `(X_avg)` holds with
\[
\varepsilon_X\le \frac{B(\beta_W)}{n'},\qquad B(\beta_W)=\frac{C_\partial(\beta_W)}{\varpi(\beta_W)}.
\tag{2.6}
\]
This removes `(BP_f)` as an unknown in the strong-coupling range; `(BL)` is the sole remaining input there in this route. (report §3.3 had `(X_avg)` open at every `β_W>0`; here it is reduced to one named operator bound for `β_W<64/357`.)

### 2.3 Boundary-layer geometry in 4D - `PROVED` exact counts

For a fixed coarse link `e` with straight path `π(e)` of two collinear fine links (`b=2`), let `x` range over cube translates `V'_x=x+[0,n'-1]^4`.

- A fixed fine link belongs to `V'_x` for `n'^3(n'-1)` translates `x` (both endpoints in the cube).
- Two collinear adjacent fine links (the path `π(e)`) both belong to `V'_x` for `n'^3(n'-2)` translates.
- Hence `e∈T(x)` (at least one path link in `V'_x`) for
  \[
  2n'^3(n'-1)-n'^3(n'-2)=n'^4\quad\text{translates }x.
  \]
- Exactly `2n'^3` translates have one path link inside and one outside (`|A△B|=2n'^3`); these are the cubes whose boundary **cuts** the path. The remaining `n'^3(n'-2)` have both links strictly inside.
- A coarse boundary layer of width `O(1)` (paths within `O(1)` links of `∂V'_x`) contains `O(n'^3)` coarse links (`~C n'^3` out of `~n'^4/16` in `T(x)`), i.e. a volume fraction `O(1/n')`.

Exact enumeration for `n'=4,5,6,8` is in `src/boundary_counts.py` / `logs/boundary_counts.log` and `tables/boundary_counts.csv`; all formula checks pass. In dimension `d` the same count is `n'^d` for `T`-membership and `2n'^{d-1}` for cuts. This is the combinatorial origin of `p=1`: per cube only `O(n'^3)` of the `O(n'^4)` coarse path links can transmit fine-exterior information at depth `0`, and deeper layers are suppressed by the response decay.

---

## 3. The remaining input `(BL)`: status, proof sketch, and what would prove it

### 3.1 Why `(BL)` is the exact operator form of averaged exterior covariance

`(BL)` is `||∑_x D_x||≤C_∂n'^3`. Expanding `D_x=A_xA_x^*` (1.5),
\[
\|S\|=\sup_{\|h_x\|=1}\Big\|\sum_x A_xh_x\Big\|^2
=\sup_{\|F\|=1}\sum_x\|P'_x(g_x\circ c)\|^2,
\]
i.e. it is precisely a bound on the **sum over cubes of the squared exterior covariance of the coarse innovation `g_x`**, with the Hilbert-space norm on `F` (not weighted by `A`). It is stronger than `(X_avg)` at fixed `F` norm, and with `(BP_f)` it implies `(X_avg)` with `B=C_∂/ϖ` (Thm. 2.1). It does not follow from RP alone or from a uniform `(X)` constant: v7's `(X)` gives `D_x≤q²(I-P_T)` per cube, i.e. `S≤q²A`, with no boundary gain; for a spiky random measure even the coarse boundary projection sum `∑_x E_{bd,x}` can have norm comparable to the number of cubes (we checked this in an exploratory 1D binary test), so measure-specific mixing is necessary.

### 3.2 What is proved about `(BL)`

- **`β_W=0` / Haar refinements:** `M_x=P_T` ⇒ `D_x=0` ⇒ `(BL)` holds with `C_∂=0` and `(X_avg)` with `ε_X=0` (`PROVED`, v7 Lemma 108(ii)).
- **1D iid-fine block-average Gaussian:** `(BL)` holds exactly with `C_∂=1` (first chaos; §4.1 gives `ε_X=1/(n'+1)` and `||S||=1` on linear functions).
- **1D periodic massive Gaussian:** numerically `||S||` converges to a finite `n`-independent limit `C_∂(m²)` (`2.489` at `m²=0.1`, `1.836` at `m²=1`, `1.174` at `m²=10`, `2.725` at `m²=0.01`; §4.2, `NUMERICAL`), and `n'ε_X→C_∂(m²)` to 4-6 digits (the top mode is the staggered coarse mode, not the zero mode). This is `(BL)` in the `d=1` boundary exponent `n'^0`.
- **Actual 4D SU(2) Wilson for any `β_W>0`:** **not proved.** No claim beyond the sketch below.

### 3.3 Proof sketch of `(BL)` from v7 coupling / transfer-matrix decay - `PROOF SKETCH WITH GAPS`

The mechanism (the same gap isolated for 2D Ising in `H2_ISING_THEOREM.md` §5.3, now with exact operator form):

1. **Shell factorization (`PROVED` algebraically, §1.2(5)).** `D_x=A_xA_x^*` where `A_xh=(I-P_T)E[h|c]` for `h∈L²(F'_x)`. For finite-range Wilson measure, only fine links in a shell of width `1` outside `V'_x` (plus the outer halves of paths cut by `∂V'_x`) matter, so `A_xh` is measurable with respect to the coarse **boundary layer** `T_{bd}(x)` of width `O(1)` modulo `σ(c_{E\T(x)})`. Thus `D_x=Π_{bd,x}D_xΠ_{bd,x}` with `Π_{bd,x}` the projection onto boundary-layer innovations.
2. **Depth decay from the response/coupling estimate.** At strong coupling, v7 Lemma 117(i)-(ii) and Lemma 70 give: changing a coarse link `e` at fine distance `d` from a set of links `A` changes the conditional law on `A` in Kantorovich distance `≤ξ^d/(1-ξ)` times the link displacement (`ξ=18c=9|β_W|/2<1`); equivalently the response of `P'_x` to a coarse link at depth `d` in `V'_x` is bounded by `O(q ξ^{d})` with `q=ξ/(1-ξ)` (and `v7 Thm. 119(i)` takes the worst case `d=0`: `‖D_x‖≤q²`). This is the coupling/transfer-matrix decay: v7 Prop. 11(vi) shows that a Dobrushin row-sum coefficient `α<1` gives transfer-matrix gap `≥-\log α` for that specification (`QUOTE`), and on the fine torus Wilson measure the single-link matrix of Lemma 70/117 has row sum `18c=ξ<1`, giving the finite-volume coupling decay used here (for the actual weak-coupling transfer matrix no such bound is proved).
3. **Depth-weighted martingale/Schur summation (the gap).** Let `T^{(d)}(x)` be the coarse links of `T(x)` whose path lies at depth `≥d` from `∂V'_x` (`T^{(0)}=T`, `T^{(d)}=∅` for `d>n'/2`). Decompose `F-P_TF` into layer innovations `Δ^{(d)}_xF=(P_{T^{(d+1)}(x)}-P_{T^{(d)}(x)})F`, orthogonal for fixed `x`; by step 2 the exterior response of layer `d` should be `O(ρ^{2d})` (`ρ=ξ` or `q`) times its variance, and the number of cube translates with a fixed coarse path at depth `d` is `O(n'^3)` for every `d`, summable geometrically in `d`. A Schur test over `x` would then give
   \[
   \Big\|\sum_xD_x\Big\|\le C_{\rm geom}(\xi)\,n'^3,\qquad
   C_{\rm geom}(\xi)\lesssim C_0\, q^2/(1-\xi^2)\quad(\text{expected shape}),
   \tag{3.1}
   \]
   finite for every `ξ<1`. **Gap:** the layer innovations `Δ^{(d)}_x` depend on `x` (the σ-algebras `σ(c_{T^{(d)}(x)})` are not nested across different cubes `x`), so their cross terms in `∑_xD_x` are not orthogonal; a uniform weighted Schur/Parseval bound over arbitrary correlated coarse `F` is not written out. This is exactly the “uniform weighted coupling bound over all coarse functions `F`” flagged in the Ising analogue. We do not claim (3.1) as proved.

**What would close it:** prove a **boundary-layer covariance bound** under the fine cube-resampling/coarse-innovation chain, e.g. a weighted inequality of the form
\[
\sum_x\langle F,D_xF\rangle\le C_0\sum_{x}\sum_{e\in T_{bd}(x)} w_x(e)\,\|\Delta^x_eF\|^2,\qquad
\sum_x w_x(e)\le C_\partial n'^3\quad\text{for every coarse link }e,
\tag{3.2}
\]
for a martingale decomposition `g_x=∑_eΔ^x_eF` with `∑_e‖Δ^x_eF‖²=‖g_x‖²` (or a Schur form with off-diagonal decay `ξ^{dist(e,e')}`). At strong coupling, v7 coupling gives the decay factors in (3.2); the missing piece is the uniform operator inequality across `x`, not a new thermodynamic input beyond the strong-coupling cluster/coupling regime. At weak coupling one needs the same statement for the actual blocked laws (or a transfer-matrix gap for the block-averaged theory), where no proof exists.

---

## 4. Sharp obstructions: exact p=1 in RP Gaussian block models, p=2 fails

### 4.1 Exact iid-fine block-average Gaussian: `ε_X=1/(n'+1)` on first chaos - `PROVED`

Take dimension `d=1` (analogue of the block-average scalar testbed of `GAUSSIAN_H2`/`H2_SECOND_MOMENT`), fine torus `M=2L`, `L=2n+4`, fine sites `φ_j∼iid N(0,1)`, coarse blocks `y∈Z_L`, `c_y=(φ_{2y}+φ_{2y+1})/2`, cube `V'_x=[x,x+n'-1]`, `n'=2n`. This is a reflection-positive probability measure (product Gaussian; all hoppings `0`, uniform spectral gap `1`). Then `c_y` are iid `N(0,1/2)` and independent of `r_y=(φ_{2y}-φ_{2y+1})/2`.

- **Even `x`:** `V'_x` is a union of `n` whole blocks. The fine exterior `F'_x` consists of all fine spins of blocks `T(x)^c`; it determines `c_{T(x)^c}` and, by product independence, is independent of the fine spins inside `V'_x` (hence of `c_{T(x)}`). Thus for every real `F`, `P'_x(g_x∘c)=E_{c_{T(x)}}[F(\cdot,c_{T^c})]-E[F|c_{T^c}]=0` (since `g_x=F-P_TF` and `P_TF=E[F|c_{T^c}]`), so `D_x=0` (`PROVED`).
- **Odd `x`:** `V'_x` cuts exactly two blocks (left and right ends) and contains `n-1` whole blocks in between. `F'_x` contains one fine spin from each cut block and all fine spins outside `T(x)`; the fine spins of the `n-1` interior whole blocks are hidden. For first-chaos `F=∑_ya_yc_y`, `g_x=∑_{y∈T(x)}a_yc_y`; the exterior conditional expectation projects only onto the two cut-block spins:
  \[
  E[c_y\mid\text{one fine spin of block }y]=\tfrac12(\text{that spin}),\qquad
  \|E[c_y\mid\text{spin}]\|^2=\tfrac14=\tfrac12\operatorname{Var}(c_y).
  \]
  Hence `⟨F,D_xF⟩=∑_{y∈Cut(x)}a_y^2/4`.
- Each block `y` belongs to `T(x)` for `n'+1=2n+1` cubes (contain one of its two sites: `n'` each, overlap `n'-1`, union `n'+1`), and is cut by exactly `2` odd cubes. Therefore
  \[
  \sum_x\langle F,D_xF\rangle=\sum_y a_y^2\cdot\frac{2}{4}=\frac12\sum_y a_y^2,
  \qquad
  \sum_x\|g_x\|^2=\sum_y a_y^2\cdot\frac{2n+1}{2}
  \]
  for every linear `F`, giving
  \[
  \boxed{\ \varepsilon_X^{\rm linear}(n)=\frac{1}{2n+1}=\frac{1}{n'+1}\quad\text{for all }n\ge2,L=2n+4.\ }
  \tag{4.1}
  \]
This is also `||∑_xD_x||=1` on linear chaos (`C_∂=1` in `d=1`). Direct numerical linear-algebra evaluation in `src/run_gauss1d_final.py` reproduces (4.1) to `1e-17` for `n=2,3,4,5,8,12,16` (`logs/run_gauss1d_final.log`, part (b)). **Consequence (`PROVED`/`COUNTEREXAMPLE`):** the full `ε_X` is `≥1/(n'+1)`, so `ε_X=O(B/n'^{1+δ})` is false for every `δ>0` in a reflection-positive Gaussian block model with a uniform spectral gap. Since `p=1` is proved by `(BL)+(BP_f)` (Thm. 2.1) and `p=2` is impossible in this RP model, the exact boundary-layer exponent is `p=1`.

### 4.2 Correlated periodic massive Gaussian: p=1 persists; exact `n'ε_X→||∑D_x||` - `NUMERICAL`

Fine periodic scalar with precision `A=m²+2-S-S^*` on `M=2L`, block average `b=2`, `n'=2n`, `L=2n+4`, `m²>0`. We build the exact first-chaos quadratic forms `N_{ij}=∑_x⟨B^Te_i,K_{E_x}B^Te_j⟩` and `D_{ij}=∑_x⟨e_i,(I-P_T)e_j⟩_{C_c}` (via `src/xavg_gauss1d_fast.py`, translation-reduced to the two base cubes `x=0,1`; cross-checked against dense `src/xavg_gauss1d.py` to `1e-16` in `logs/crosscheck_dense_fast.log`) and compute `ε_X=λ_max(D^{-1}N)` and `||S||=λ_max(C_c^{-1}N)` (`c_*` coarse covariance). Results (`logs/run_gauss1d_final.log`, `tables/xavg_gauss1d_summary.csv`):

| `m²` | `n=8` `ε_X` | `n=32` `ε_X` | `n=64` `ε_X` | fit `1/ε_X=a n+c` (`n≥16`) | `lim n' ε_X` | `lim ||∑D_x||` |
|---:|---:|---:|---:|---|---:|---:|
| `0.01` | 0.179619 | 0.040299 | 0.020703 | `0.733915 n+1.331` | **2.7251** | **2.7250** |
| `0.1` | 0.129718 | 0.037057 | 0.018976 | `0.803442 n+1.276` | **2.4893** | **2.4894** |
| `1` | 0.101520 | 0.027789 | 0.014116 | `1.089140 n+1.134` | **1.8363** | **1.8364** |
| `10` | 0.068316 | 0.018011 | 0.009088 | `1.703504 n+1.009` | **1.1741** | **1.1741** |

`max residual` of the linear fit is `≤1.6e-3` in `1/ε` over `n∈[16,64]`; `n²ε_X` grows linearly (`n²ε_X=8.30,18.11,37.95,77.73` at `n=8,16,32,64` for `m²=0.1`), excluding p=2. For `m²=0.1,1,10` (and large `n`) the top generalized mode is the **staggered** coarse mode `k=L/2`, not the zero mode; at `m²=0.01,n=16` the zero mode is nearly degenerate and slightly higher, and the asymptotic constant matches `||∑D_x||` in all cases. The effective denominator is `(n'+O(1))‖F‖²`, so `n'ε_X` equals `||∑D_x||` to the digits shown, exactly as Theorem 2.1 predicts with `ϖ_eff→1` and `C_∂=||∑D_x||(m²)`. With tiny mass `m²=1e-8` (finite-torus gapless sequence `L=2n+4`), `nε_X=1.433,1.711,1.895,2.002,2.060` at `n=4,8,16,32,64` and `||∑D_x||=2.73→2.82`: the `p=1` decay persists but the constant `B` is not uniform as the gap closes (`NUMERICAL`; consistent with a `log`/slowly growing `B` in the gapless limit, so a uniform-B p=1 theorem needs a uniform gap/BP input).

### 4.3 What the obstruction does and does not say

- It **does not** refute `(X_avg)` with p=1 for SU(2) Wilson; it shows p=1 is the exact exponent of the boundary-layer mechanism and p=2 is false already for an RP Gaussian block model with uniform gap.
- It is **not** an SU(2) Wilson counterexample: the iid model uses the block-average map rather than the nonabelian straight-path map; at β_W=0 Wilson is a Haar refinement with `D_x=0`. For `β_W>0`, proving `(X_avg)` with p=1 still requires `(BL)` (and at weak coupling `(BP_f)`/transfer-matrix control). No lower bound for actual 4D SU(2) Wilson at β_W>0 is claimed beyond `D_x≠0`.
- For report's literal `C_B≤1+K/n`, both routes are obstructed: `(X_avg)` with p=1 gives only `1/√n` via their `(D)` constant `R~n'^4`, and p=2 is false in the RP Gaussian block model (4.1). A `1+K/n` bound would need a new `R=O(n'^3)` cancellation (excluded for the shell kernel by report §4.3) or a different proof of `(D)`.

---

## 5. Exact coupling to report and resulting conditional shapes

Assume `(BL)` (with constant `C_∂(β_W)`) and `(BP_f)` with `ϖ(β_W)>0`. Theorem 2.1 gives `ε_X≤B/n'`, `B=C_∂/ϖ`, p=1. Combine with report Theorem 3.1 and Corollary 3.2:

- (F) (`PROVED` v7 Thm. 118): `C_F(n')=1/(1-α_{n'})≤C_F^0` for `n'≥4` in the range `|β_W|<64/357`.
- (D) (`PROVED` report §1.3): `R≤R_{\rm shell}` or `R_{n'}≤C_R^0 n'^4`; e.g. `C_R^0` can be taken as `sup_{n'≥4}R_{n'}(n')/n'^4` (asymptotically `16`; for `R_{\rm shell}` smaller).
- `η=√(ε_X R C_F)/n'^2 ≤ √(B C_R^0 C_F^0)/√n'`.
- For `n'≥N_0` such that `B/n'+η≤1/2`,
  \[
  C_A\le\frac{C_F^0}{1-\eta}\le C_F^0(1+O(n'^{-1/2})),\qquad
  C_B\le 1+\frac{K_1}{\sqrt{n'}},\quad K_1=2B+2\sqrt{B C_R^0 C_F^0}
  \tag{5.1}
  \]
  (with `C_R^0=16`, `K_1=2(B+4√(B C_F^0))`, matching report's `K_1`).
- Along a dyadic tower `n_j=2^{j-1}n_1`, `∏_{i=j}^k C_{B,i}≤exp((2+\sqrt2)K_1/\sqrt{n_{j-1}})<∞`, so Cor. 102 gives `BP(n_k,ϖ)` with `ϖ=min(ϖ_0,1/C_A^0)/Γ_1` and the continuum gap `m_*=16ϖ/(625e^2ℓ)` (`QUOTE`/`PROVED` CORE Cor. 102/Thm. 321). This is the **summable `1/√n` fallback**, not the literal `1+K/n` target; `p=1` suffices for the fallback, `p=2` would be needed for literal `1+K/n` with `R~n'^4`.

**Exact β range and what is unconditional:** for `|β_W|<64/357`, `(F)` and `(BP_f)` and `(D)` are unconditional (v7 + report), so the only conditional input is `(BL)`. For `|β_W|≥64/357` (including the continuum tuning `β_k→∞`), both `(BP_f)` and `(BL)` are open; no unconditional `(X_avg)` at any `β_W>0` is proved here. At `β_W=0`, `ε_X=0`. No a candidate result result is claimed.

---

## 6. Concrete next step

1. **Prove `(BL)` for Wilson at strong coupling** (the only remaining input for `(X_avg)` in `|β_W|<64/357`): establish the weighted boundary-layer inequality (3.2) with `C_∂` finite for `ξ=9|β_W|/2<1`, using v7 Lemma 117 coupling. Expected result: `C_∂(ξ)≤C_{\rm geom}q²/(1-ξ²)(1+o(1))`, `q=ξ/(1-ξ)`, giving an explicit `B(β_W)=C_∂(β_W)/ϖ(β_W)` and therefore the first rigorous `(X_avg)` at any `β_W>0`.
2. **Transfer-matrix-gap version:** if the actual fine Wilson transfer matrix has gap `m>0` (or the coarse blocked theory has BP constant `ϖ>0` at the corresponding cube scales), sharpen the depth-decay constant in step 1 to `ρ=e^{-m,\text{coarse}}` and obtain `C_∂=C(m)`; this is conditional on a gap/transfer-matrix spectral-gap input at weak coupling, which is the open core.
3. **Check whether `(BL)` can be bypassed directly in the Schur form** (`H2_RP_SPECTRAL.md` Thm. 2): replacing `(X_avg)+(D)` by a direct estimate of the dressed coarse operator `S_H^c(1/C_A)` could avoid the `η` loss `1/√n'→1/n'`; our operator `S=∑D_x` is the exact leakage term in `E'_{n'}(F∘c)=Σ(F)-n'^{-4}⟨F,SF⟩`.

---

## 7. Status table, files, reproducibility

| Item | Result | Label |
|---|---|---|
| Operator identity `D_x=M_x-P_T=(I-P_T)M_x(I-P_T)≥0`, `D_x=A_xA_x^*`, `(X_avg)⇔S≤ε_XA` | Prop. 1, eqs. (1.2)-(1.5) | `PROVED` |
| `(BL)+(BP_f) ⇒ (X_avg)` with `ε_X≤C_∂/(ϖ n')`, exact `p=1`, `B=C_∂/ϖ` | Thm. 2.1, eq. (2.4) | `PROVED` |
| `(BP_f)` for SU(2) Wilson, `|β_W|<64/357`, `n'≥4`: `ϖ=1-α_{n'}>0` | v7 Thm. 72(i) + arithmetic | `QUOTE`/`PROVED` |
| `(BL)` for Wilson at any `β_W>0` | coupling/depth sketch; not proved | `PROOF SKETCH WITH GAPS` |
| `(BL)` at `β_W=0`/Haar refinements | `D_x=0`, `ε_X=0` | `PROVED` |
| 4D boundary-layer counts: `T`-membership `n'^4`, cuts `2n'^3`, depth histogram | `src/boundary_counts.py` | `PROVED` |
| 1D iid block-average Gaussian first chaos: `ε_X=1/(n'+1)` exactly, `||∑D_x||=1` | eq. (4.1), code check `1e-17` | `PROVED` (linear chaos) / `COUNTEREXAMPLE` to p≥2 |
| 1D periodic massive Gaussian: `n'ε_X→||∑D_x||` finite; p=2 fails; `m²→0` constant grows | table §4.2, `logs/run_gauss1d_final.log` | `NUMERICAL` |
| Literal `C_B≤1+K/n` via `(X_avg)+(D)` at p=1 | needs p=2 or `R=O(n'^3)`; both obstructed | `PROVED` ceiling (given report §4.3 + §4.1) |
| Actual `(X_avg)` at weak coupling/tuning | open | `OPEN` |

**Files (all in `[internal archive]`, pure Python stdlib):**
- `src/linalg.py` - dense SPD Cholesky/solve, generalized power iteration (fixed deterministic non-eigenvector start; validated against dense direct construction).
- `src/xavg_gauss1d.py` - dense 1D Gaussian `(X_avg)` construction (independent cross-check).
- `src/xavg_gauss1d_fast.py` - translation-reduced 1D Gaussian construction (`base_contrib`, `run_fast`).
- `src/run_gauss1d_final.py` - final tables: iid exact `1/(2n+1)`, periodic massive scaling/fits, `||∑D_x||`, `n²ε_X`, tiny-mass sequence; log `logs/run_gauss1d_final.log`; table `tables/xavg_gauss1d_summary.csv`.
- `src/boundary_counts.py` - exact 4D path/cube enumeration; log `logs/boundary_counts.log`; table `tables/boundary_counts.csv`.
- `logs/crosscheck_dense_fast.log` - dense vs fast agreement to `1e-16`; `logs/xavg_gauss1d_fast_scan_v2.log` - corrected scan.
- `src/bd_projection_test.py` - exploratory binary boundary-innovation projection sum (shows arbitrary correlated measures can make coarse `∑E_{bd,x}` large; not used in any bound).

---

## 8. Bottom line

- **Exact answer delivered:** `(X_avg)` is equivalent to `S=∑_xD_x ≤ ε_X∑_x(I-P_{T(x)})`; it follows from `(BP_f)+(BL)` with **p=1 and `B=C_∂/ϖ` exactly**. In the strong-coupling range `|β_W|<64/357` (`n'≥4`), `(BP_f)` is proved by v7 Thm. 72(i), so the only missing input there is the boundary-layer operator bound `||∑_xD_x||≤C_∂n'^3`.
- **Exact p is 1, not 2:** proved by `(BL)+(BP_f)` and made sharp by the exact RP iid-Gaussian block model `ε_X^{linear}=1/(n'+1)` and the periodic massive Gaussian scaling `n'ε_X→||∑D_x||∈(0,∞)`; `n²ε_X→∞`, so p=2 is false in RP Gaussian block models even with a uniform gap. In 4D, the boundary count is `2n'^3` cuts out of `n'^4`, confirming the same p=1 exponent.
- **Coupling:** `ε_X≤B(β_W)/n'` conditionally for `|β_W|<64/357` with `B=C_∂(β_W)/ϖ(β_W)`, `ϖ=1-α_4`; using report gives `C_A≤C_F^0/(1-\eta)`, `C_B≤1+K_1/√n'` with `K_1=2B+2√(B C_R^0 C_F^0)` and summable dyadic product, **not** literal `1+K/n`. No unconditional `(X_avg)` for any `β_W>0`; `(BL)` at strong coupling and `(BP_f)` at weak coupling are the named remaining gaps. No a candidate result claim.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
