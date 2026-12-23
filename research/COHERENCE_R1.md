# report - E3 Exploit-Computation: Opening 13 (`R_coh ≤ C n'^3` and seam orthogonality)

**Slot:** report (E3 Exploit-Computation, Opening 13 / mass-gap routeI R1) · **Date:** 2026-12-23
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `QUOTE`, `OPEN`.

---

## 0. Verdict at a glance

1. **Exact all-`g`, all-chaos theorem in the 4D product-Gaussian straight-path testbed (`PROVED`; sharp constant `C=1`):**
   \[
   \boxed{\ R_{\rm coh}(g)=\frac{\|\sum_x w_x(g)\|^2}{\sum_x\|w_x(g)\|^2}\ \le\ n'^3\quad
   \text{for every mean-zero coarse }g\in L^2(\mu^c),\ \text{all chaos degrees }m\ge1,\ \text{all legal tori}. \ }
   \]
   Two independent proofs are now reconciled. (i) A monomial-support proof (`PROVED` here, §2.2) gives `R_coh(g)≤2n'^3`: in the fine orthonormal Wick basis per coarse path, a fine monomial with a fibre factor `d_e^{b_e}`, `b_e>0`, can appear in `w_x(g)` only when cube `V'_x` **cuts** path `e`; there are exactly `2n'^3` such cube anchors (`PROVED` exact count, exhaustive check `n'=2,4`), and Wick orthogonality + Cauchy-Schwarz on each monomial coefficient give `R_coh≤2n'^3`. (ii) The sharper sign-Gram proof of sibling report, whose algebra we re-derived and exact-checked here (§2.4), gives
   \[
   \|W_{A,\sigma}\|^2=D_T-D_C>0,\qquad
   \langle W_{A,\sigma},W_{A,\sigma'}\rangle=-D_C\le0\quad(\sigma\ne\sigma'),\qquad
   N(A,\sigma)\le n'^3,
   \]
   and hence `R_coh≤n'^3` (the negative off-diagonal sign Gram can only lower the numerator). Both proofs are uniform in chaos degree `m` (covering `m=2..8` and all higher orders) and in torus size on no-wrap legal tori. So the product-Gaussian sharp constant is `C=1`.

2. **Sharpness of `C=1` in the product Gaussian (`PROVED` exact formulas + `PROVED` limits):**
   - Single-path Hermite family `g=He_m(c_e)` (`PROVED` for all `m`, exact Fractions checked `m=1..10`):
     \[
     R_{\rm coh}\big(\mathrm{He}_m(c_e)\big)
     =2n'^3\,\frac{2^{m-1}-1}{2^m-1},\qquad
     \frac{R_{\rm coh}}{n'^3}=\frac23,\frac67,\frac{14}{15},\frac{30}{31},\dots,0.99902\ (m=10)\ \nearrow 1 .
     \]
     `m=2` recovers `(2/3)n'^3`; arbitrary single-path functions satisfy `R_coh≤n'^3` (weighted average over `m`).
   - A collinear two-edge first-chaos product `g=c_e c_f` on two coarse paths separated by one coarse step *along their direction* (so no cube cuts both; one face of each path has the other path inside its cube and contributes `0`) gives **exactly `R_coh=n'^3`** for every `n'≥4` (`PROVED` arithmetic from the two cut-face counts `n'^3`, see §2.3/§6; agrees with earlier working reports). Thus `C=1` is attained exactly in every chaos order `m≥2` (products `He_a(c_e)He_b(c_f)`).
   - **Adjudication of sibling claim `C=2` (report).** report's two aligned parallel paths displaced transversely by `δ=2` fine sites have shared-cut cubes `N=(n'-2)n'^2` per sign, but the shared block has `||w_{++}||^2=3/16`, `<w_{++},w_{--}>=-1/16` (`ρ=-1/3`), not the single-edge `(a,b,ρ)=(1/4,-1/4,-1)`. Consequently its claimed `2(1-2/n')^2/(1+14/n')→2` is wrong; the exact formula is
     \[
     \frac{R_{\rm coh}(c_1c_2)}{n'^3}=\frac{2(1-2/n')^2}{3+10/n'}\longrightarrow \frac23
     \]
     (`PROVED` exact; `checks.py §B`; tables in §2.3). We find no product-Gaussian counterexample to `C=1`; `C=1` is optimal.

3. **Common-mode/seam-orthogonality isolation - `COUNTEREXAMPLE` in the nonlocal all-to-all reflection-positive Gaussian class:** for the report dense block/fibre Gaussian (`N` blocks, `V` touched blocks, covariance `I_{2N}+N^{-1}J_{2N}`), the constant coarse mode has exact
   \[
   R_{\rm coh}=\frac{3N(N-V)}{3N-V}
   \quad(\text{exact rational formula; direct Fraction check }N=4,6;\ N=16,V=1\Rightarrow 720/47),
   \]
   which diverges linearly in `N`. On the fixed-aspect 4D torus (`N=4L^4`, `V=n'^4/4`, `L=n'+4`, `V/N→1/16`) this gives `R_coh/n'^3→∞` like `(180/47)n'` (`R_coh∼(180/47)n'^4`). Hence `R_coh≤C n'^3` **fails at the power level** in a reflection-positive, translation-covariant, bounded-covariance Gaussian class with a **cross-path common mode**; it is not a Wilson counterexample, but it isolates the missing hypothesis: pathwise independence / no cross-path coarse-fibre common mode (or a seam-orthogonality/decay bound). The same mechanism (`s≠0` vs cancelling `s=0`) was found in report for seam `||S||`.

4. **Wilson `V_2` audit (`PROVED` arithmetic, reconciling report vs report, `QUOTE` counts):** for the order-`β_W^2` flat-face channel, four orthogonal 6-link residual loops have multiplicities `a=n'^2(n'-1)` (twice) and `b=n'^3` (twice), so the multiplicity-weighted patch identity gives
   \[
   R_{\rm coh}^{(2)}=\frac{a^2+b^2}{a+b}
   =\frac{n'^2(2n'^2-2n'+1)}{2n'-1}
   =n'^3-\tfrac12n'^2+\tfrac14n'+\frac18+O(n'^{-1})\;<\;n'^3 ,
   \]
   with `R_coh^{(2)}/n'^3→1` from below (`n'=4: 0.892857; 16: 0.969758; 256: 0.998051; 2048: 0.999756`). Thus the Wilson `V_2` channel is **compatible** with `R_coh≤Cn'^3` at `C=1` and forces `C≥1`. The odd channel `R^{(1)}∼(7/5)n'^2` is lower order. The corrected weighted quotient is `N_2/(n'^6A_0)→1/64` (`A_0=(n'+1)(n'+3)/n'^2→1`), **not** `1/16` as stated in report; our independent arithmetic confirms report's factor-4 correction. Actual-Wilson all-`g`/all-order `R_coh≤C n'^3` remains `OPEN`.

5. **Patch/seam lemma (`PROVED`):** if `w_x(g)=Σ_{P∈P(x)} b_{x,P}(g)v_P` with `{v_P}` orthonormal and each patch `P` incident to at most `M` cube anchors, then `R_coh(g)≤M` for every `g`; the exact seam-overlap constant from report is `R_w=(n'-1)^4-(n'-2)^4∼4n'^3` per offset (`≤64n'^3` total 16 offsets), and coordinate-supported first chaos is `L`-uniformly `≤2n'^3`. Product-Gaussian monomial channels and Wilson `V_2` loop channels are instances of this lemma (`M=2n'^3` and `M=n'^3` respectively). Without orthogonality/common-mode elimination the Gram can be `Θ(n'^4)` (point 3).

6. **No actual 4D SU(2) Wilson closure; no top-tier/a candidate result overclaim.** All new proofs are exact statements about the product-Gaussian, dense-reflection-positive Gaussian and leading Wilson `V_2` channel testbeds. The Wilson all-`g`/all-order/weak-coupling target `R_coh≤C n'^3` and its tower extension remain `OPEN`; the diagonal coherence route still only gives `κ≤α_D C/n'` (`PROVED-CONDITIONAL` algebra), not H2/M2 at weak coupling.

---

## 1. Definitions and the patch/seam orthogonality lemma

Fine torus `Λ_{2L}`, coarse torus `Λ_L` (`b=2`, `n'=2n`), coarse block map `c`, `Q=E[·|c]`, `P=I-Q`, `P'_x` fine-cube exterior conditional expectation, `Jg=g∘c`, `w_x(g)=P P'_x Jg`. Then (`PROVED`, earlier working reports/report):
\[
R_{\rm coh}(g)=\frac{\|\sum_xw_x(g)\|^2}{\sum_x\|w_x(g)\|^2},\qquad
D(g)=\sum_x\|w_x(g)\|^2\le n'^4 A(g),\qquad
C^*g=-\frac1{n'^4}\sum_xw_x(g),
\]
\[
\kappa=\|A^{-1/2}C D_{\rm block}^{-1}C^*A^{-1/2}\|\le\frac{\alpha_D R_{\rm coh}}{n'^4}
\quad(\alpha_D=\|D_{\rm block}^{-1}\|).
\]
Hence uniform `R_coh≤C n'^3` plus the fibre margin `α_D=O(1)` gives `κ≤Cα_D/n'=Cα_D/(2n_{j-1})`, i.e. report condition (c) with `K_2=C/2` (`PROVED-CONDITIONAL`; report §0.6, report §0.2).

**Lemma 1.1 (orthogonal patch-frame coherence; `PROVED`).** Let `X` be cube anchors and `{v_P}` an orthonormal family in `L^2(μ')`. Suppose for every `g`,
\[
w_x(g)=\sum_{P\in\mathcal P(x)} b_{x,P}(g)\,v_P,
\qquad
m:=\sup_P\#\{x:P\in\mathcal P(x)\}<\infty .
\]
Then for every `g`,
\[
\Big\|\sum_xw_x(g)\Big\|^2
=\sum_P\Big|\sum_{x:P\in\mathcal P(x)}b_{x,P}(g)\Big|^2
\le m\sum_P\sum_{x:P\in\mathcal P(x)}|b_{x,P}(g)|^2
=m\sum_x\|w_x(g)\|^2,
\]
so `R_coh(g)≤m`. This is the `R_coh` counterpart of M2_COHERENCE Theorem 4.1 / report Lemma 1.1 (their overlap Gram lemma controls `||S_w||=||ΣA_yA_y^*||`; here it controls the diagonal coherence of a single `g`). `src/checks.py §E` verifies the scalar frame equality `R_coh=m` for `m=4,16,36,64` in exact Fractions.

**Seam geometry constants (`QUOTE`/`PROVED`).** On the straight-path seam geometry (report): per-offset cut overlap count `R_w(n)=(2n-1)^4-(2n-2)^4=(n'-1)^4-(n'-2)^4=4n'^3-18n'^2+28n'-15`; sum over 16 offsets `16R_w≤64n'^3`; coordinate-supported first chaos `||S_w||≤n^3`, `||S||≤16n^3=2n'^3`; exact linear-chaos `||S_lin||=n'^3` (`C_∂=1`, correcting `SEAM_TERMS` factor 2). **Erratum (report eq. (1.4), confirmed by earlier working reports and here):** report printed the polynomial `4n'^3-6n'^2+4n'-1`, which is `(n')^4-(n'-1)^4`, not `(n'-1)^4-(n'-2)^4` (`175` vs `65` at `n'=4`); the count `R_w=(n'-1)^4-(n'-2)^4` and all `O(n'^3)` conclusions are unchanged. Disjoint-boundary orthogonality is sufficient but not necessary; what is necessary is bounded overlap Gram (or channel orthogonality/common-mode removal). report's asymmetric-fibre family (`s≠0`) has identical coarse law and seam geometry but violates `||S||=O(n'^3)` at power `n'^4` via `Cov(c,d)=-(s/2M)J_M`.

**Two distinct notions of "common mode" (isolated here).**
- *Pathwise independence of fine variables* (product Gaussian): fine pairs `(φ_{e,0},φ_{e,1})` independent across coarse paths `e`. This is the hypothesis used in §2 for the all-chaos `R_coh≤2n'^3` theorem (more generally any fine covariance block-diagonal across paths in the straight-path basis would suffice for the support argument).
- *No cross-path coarse-fibre mode / seam Gram damping*: absence of cross-path correlations that let outside fine variables of far paths carry fibre information about a cube's interior (`Cov(c,d)` rank-one or report `s≠0`). This is what fails in §3 and in report.

---

## 2. Product-Gaussian full-space theorem (all `g`, all chaos)

### 2.1 Exact cut count (`PROVED`, verified exhaustively `n'=2,4`; `src/checks.py §A`)

A coarse straight path along axis 0 has two fine half-link bases at `0` and `e_0`. On a no-wrap legal torus (`fine side M=2L>2n'`, e.g. standard `L=n'+4` coarse side so `M=2n'+8`), a cube `V'_x=x+{0,...,n'-1}^4` cuts the path iff it contains exactly one of `{0,e_0}`:
- along axis 0: exactly `2` anchors (`x_0=1-n'` contains `0` only; `x_0=1` contains `e_0` only), one for each cut sign `σ=±1`;
- in each of the three transverse axes: `n'` anchors containing the path's transverse coordinate;
- total `2n'^3` cut anchors. Both sites inside: `(n'-1)n'^3` anchors. Touched union: `(n'+1)n'^3`.

`src/checks.py §A` reproduces `cut=2n'^3`, `both=(n'-1)n'^3`, `touched=(n'+1)n'^3` for `n'=2` (`M=12`: `16,8,24`) and `n'=4` (`M=16`: `128,192,320`). The inherited pair trial `g=c^2-1` is rechecked exactly: `A(g)=(2n'+1)/n'`, `D=(3/4)n'^3`, `R_coh=(2/3)n'^3`, `N/(n'^6A)=n'/(4n'+2)→1/4` (`PROVED`; `n'=2,4,8,16,32`).

### 2.2 Theorem: all-chaos product-Gaussian coherence `R_coh≤2n'^3` (`PROVED`; elementary monomial-support proof)

Let `μ'` be the 4D product Gaussian: for each coarse path `e`, `φ_{e,0},φ_{e,1}` iid `N(0,1)`, orthonormal coarse/fibre variables
\[
c_e=\frac{\phi_{e,0}+\phi_{e,1}}{\sqrt2},\qquad d_e=\frac{\phi_{e,1}-\phi_{e,0}}{\sqrt2}.
\]
The coarse algebra `L^2(μ^c)` is generated by `{c_e}`. An orthonormal basis of `L^2(μ')` is given by fine Wick monomials
\[
M_{a,b}=\prod_e \mathrm{He}_{a_e}(c_e)\mathrm{He}_{b_e}(d_e),
\qquad \|M_{a,b}\|^2=\prod_e a_e!\,b_e!,
\]
with distinct multi-indices `(a,b)` orthogonal. Coarse Wick monomials are those with all `b_e=0`; `P` projects onto the orthogonal complement of their span.

**Claim (monomial support).** For fixed coarse mean-zero `g` and fixed multi-index `(a,b)` with at least one `b_e>0`, the coefficient `K_{a,b}(x)` in
\[
w_x(g)=\sum_{(a,b):\,\deg>0}K_{a,b}(x)\,M_{a,b}
\]
vanishes identically in `x` outside the `2n'^3` cube anchors that cut `e` (for any chosen `e` with `b_e>0`).

*Proof.* Conditional expectation `P'_x` is the second quantization of the one-particle orthogonal projection onto fine variables in the exterior of `V'_x`. For product Gaussian the paths decouple:
- if both fine halves of path `e` lie inside `V'_x`, `P'_x g` does not depend on `c_e` (or `d_e`); after `P` removes the coarse part, no monomial involving path `e` survives;
- if both halves lie outside `V'_x`, both `φ_{e,0},φ_{e,1}` (equivalently `c_e,d_e`) are observed; since `Jg` has no `d`-factors, conditioning is the identity on path `e` and generates no `d_e` factor;
- only if `V'_x` cuts path `e` is the exterior observation a nontrivial one-dimensional combination `(c_e+σ_ed_e)/√2`, which can generate `b_e>0` terms.
Hence a monomial containing `d_e` can have `K_{a,b}(x)≠0` only when `x` cuts `e`; the cut set has size `2n'^3` by §2.1. ∎

**Theorem 2.1 (`PROVED`).** For every `g∈H_c` (all chaos degrees, including arbitrary superpositions and all `m=2..8,...`) on every no-wrap legal 4D torus,
\[
R_{\rm coh}(g)\le 2n'^3.
\]
*Proof.* By orthogonality,
\[
\Big\|\sum_xw_x(g)\Big\|^2=\sum_{(a,b)}\|M_{a,b}\|^2\Big(\sum_xK_{a,b}(x)\Big)^2,\qquad
\sum_x\|w_x(g)\|^2=\sum_{(a,b)}\|M_{a,b}\|^2\sum_xK_{a,b}(x)^2.
\]
For every `(a,b)` with `Σ_xK²>0`, Cauchy-Schwarz gives `(Σ_xK)^2≤|\mathrm{supp}\,K|\sum_xK^2≤2n'^3\sum_xK^2` by the Claim (choose any `e` with `b_e>0`; the support is contained in its cut set). Weighted averaging over `(a,b)` with weights `\|M_{a,b}\|^2\sum_xK^2≥0` yields `R_coh(g)≤2n'^3`. ∎

**Remarks.**
- The proof is independent of `m` and of torus volume `L` (no aspect-ratio constant); it relies only on pathwise product factorization and the `2n'^3` codim-1 cut count.
- It also holds for generalized single-path functions and is sharp up to at most a factor 2 (Theorem 2.2).
- For 1D product Gaussian the same argument gives `2n'^{d-1}=2`; the exact full-operator value computed in report is `1`, consistent with the sharper constant `n'^{d-1}` and our 4D conjecture `C_*=1`.

### 2.3 Single-path Hermite exact formula (`PROVED`; `src/checks.py §B`)

Take `g=\mathrm{He}_m(c_e)` (`m\ge1`). Only the `2n'^3` cut cubes contribute. For a cut cube with sign `σ`,
\[
P'_x g=2^{-m/2}\mathrm{He}_m\!\Big(\frac{c_e+\sigma d_e}{\sqrt2}\Big),\qquad
QP'_x g=2^{-m}\mathrm{He}_m(c_e),
\]
and expanding in the orthonormal Hermite basis gives
\[
w_x=\sum_{b=1}^m 2^{-m}\binom mb \sigma^b\,\mathrm{He}_{m-b}(c_e)\mathrm{He}_b(d_e).
\]
Summing over the `n'^3` transverse pairs `(σ=+1,-1)` kills odd `b`; using `\binom mb^2(m-b)!b!=m!\binom mb`,
\[
\sum_x\|w_x\|^2=2n'^3\,2^{-2m}m!\sum_{b=1}^m\binom mb
=n'^3\,2^{1-2m}m!(2^m-1),
\]
\[
\Big\|\sum_xw_x\Big\|^2
=n'^6\,2^{2-2m}m!\sum_{\substack{b\ge2\\b\ {\rm even}}}\binom mb
=n'^6\,2^{2-2m}m!(2^{m-1}-1),
\]
hence
\[
\boxed{\ R_{\rm coh}(\mathrm{He}_m(c_e))
=2n'^3\frac{2^{m-1}-1}{2^m-1}\ }.
\]
Checks (`Fractions`, `m=1..10`): `m=1→0`; `m=2→(2/3)n'^3`; `m=3→(6/7)n'^3`; `m=4→(14/15)n'^3`; `m=8→(254/255)n'^3`; `m=10→(1022/1023)n'^3`; limit `n'^3`. Any single-path finite superposition `Σ a_m\mathrm{He}_m(c_e)` has `R_coh` a denominator-weighted average of these values, hence `≤n'^3` with supremum `n'^3` (`PROVED`). Therefore
\[
1\ \le\ C_*^{\rm (prod.Gauss)}:=\sup_{n',g}\frac{R_{\rm coh}(g)}{n'^3}\ \le\ 2,
\]
and the exact value (`1` conjectured from exact 1D saturation and the even/odd binomial `1/2` weights) is `OPEN`.

**Parallel-adjacent two-path quadratic (`PROVED` arithmetic; `src/checks.py §B`).** Two distinct parallel coarse paths displaced transversely by one coarse step = `δ=2` fine sites have shared-cut anchors `N=(n'-2)n'^2` per sign and single-cut/other-outside anchors `X=2n'^2` per sign. For `g=c_ec_f`:
- both cut with sign `σ`: `w_x=(σ/4)c_1d_2+(σ/4)c_2d_1+(1/4)d_1d_2`, norm² `3/16`, `⟨w_{++},w_{--}⟩=-1/16` (`ρ=-1/3`);
- cut one, other outside: `w_x=(σ/2)d_1c_2` or `(σ/2)c_1d_2`, norm² `1/4`; opposite signs cancel in the sum.
Thus numerator `N²/4`, denominator `2n'^2+(3/8)N = n'^2(3n'+10)/8`, giving
\[
R_{\rm coh}=\frac{2n'^2(n'-2)^2}{3n'+10},\qquad
\frac{R_{\rm coh}}{n'^3}=\frac{2(1-2/n')^2}{3+10/n'}\longrightarrow\frac{2}{3}
\quad(n'=8,16,32,64,1024\ \text{checked}).
\]
This corrects report's claimed limit `2` (they used single-edge `ρ=-1` for the shared block). **Collinear two-edge pair (`PROVED` arithmetic):** two coarse paths separated by one coarse step *along their direction* have disjoint cut faces; for `g=c_ec_f`, on one cut face the other path is inside the cube (residual `0`) and on the opposite face it is outside, giving `n'^3` anchors of `w_x=(σ/2)d_ec_f` (norm² `1/4`) plus `n'^3` anchors of the orthogonal monomial `w_x=(σ'/2)c_ed_f` (norm² `1/4`): summing over anchors gives `N=n'^6/2`, `D=n'^3/2`, hence **`R_coh=n'^3` exactly** (`n'=4,6,8,16,32` checked). earlier working reports report the same exact equality for collinear pairs and, more generally, for `He_a(c_e)He_b(c_f)` (`a,b≥1`; not re-enumerated here), showing `C=1` is attained in every chaos order `m≥2`.

### 2.4 Sharp constant `C=1` via sign-Gram (`PROVED`; report algebra rechecked here)

For a coarse Hermite multi-index `α=(m_e)_{e∈S}` write `He_α(c)=∏_{e∈S}He_{m_e}(c_e)`, `α!=∏m_e!`, `λ_e=2^{-m_e/2}`. For a cube `x` let `A=C(x)∩S`, `I=I(x)∩S`. If `I≠∅`, averaging over the independent unobserved coarse variable kills `He_α`, so `w_x(He_α)=0`. Otherwise `S\A⊂O(x)`; conditional expectation on the outside half `u_{e,σ_e}=(c_e+σ_ed_e)/√2` gives
\[
W_{A,\sigma}(\alpha)=
\Big(\prod_{e\in A}\lambda_e He_{m_e}(u_{e,\sigma_e})\Big)\prod_{f\in S\setminus A}He_{m_f}(c_f)
-\Big(\prod_{e\in A}\lambda_e^2\Big)He_\alpha(c),
\]
depending on `x` only through `(A,σ)` (an earlier working report eq. (1.1); verified against single-edge/two-edge Wick moments). Define `D_T=(∏_{e∈A}λ_e^2)α!`, `D_C=(∏_{e∈A}λ_e^4)α!`. Hermite orthogonality `E[He_m(u_σ)He_m(c)]=λ_em!` and `E[He_m(u_+)He_m(u_-)]=0` for `m≥1` give
\[
\|W_{A,\sigma}\|^2=D_T-D_C>0,\qquad
\langle W_{A,\sigma},W_{A,\sigma'}\rangle=-D_C\le0\quad(\sigma\ne\sigma'),\qquad
\langle W_{A,\sigma},W_{A',\sigma'}\rangle=0\quad(A\ne A').
\]
The two-edge `(1,1)` case is `D_T=1/4`, `D_C=1/16`, `||W||^2=3/16`, `⟨W_{++},W_{--}⟩=-1/16` (`ρ=-1/3`), matching §2.3. Let `N(A,σ)=#{x:C(x)∩S=A, signs=σ}`. For any `e∈A`, `N(A,σ)≤#{x:e cut with prescribed sign}=n'^3` (exact geometry). Therefore
\[
\Big\|\sum_xw_x(He_\alpha)\Big\|^2
=\sum_{A\ne\varnothing}\sum_{\sigma,\sigma'}N(A,\sigma)N(A,\sigma')\langle W_{A,\sigma},W_{A,\sigma'}\rangle
\le\sum_A(D_T-D_C)\sum_\sigma N(A,\sigma)^2
\le n'^3\sum_A(D_T-D_C)\sum_\sigma N(A,\sigma)
=n'^3\sum_x\|w_x(He_\alpha)\|^2,
\]
using `-D_C≤0` and `N(A,σ)≤n'^3`. Distinct `α` and distinct coarse chaos degrees are orthogonal in fine `L²` (Wick parity/degree), so both numerator and denominator decompose over `α` and the same bound holds for arbitrary finite superpositions and, by continuity of the two quadratic forms, all `g∈L^2(μ^c)`. Hence `R_coh(g)≤n'^3` with sharp `C=1` (`PROVED`; report §1, algebra independently checked in `report/src/checks.py §E`). Any `C<1` fails by the single-edge `He_m` limit or the exact collinear pair.

---

## 3. Common-mode counterexample: dense reflection-positive block/fibre Gaussian

The earlier working reports reflection-positive Gaussian has `N` blocks, two fine variables `(c_y,d_y)` per block with covariance `C=I_{2N}+N^{-1}J_{2N}` (positive, all off-diagonal entries `1/N>0`, spectrum `{1,3}`, reflection positive across any block pairing since cross-block covariance `N^{-1}J≥0`), coarse subspace generated by `{c_y}`, and cube `x` touching `V` blocks with fine variables in those blocks unobserved (fine exterior = all variables of the other `N−V` blocks). At `ρ=V/N=1/16` this is the class model used in M2_COHERENCE §5.1/report §4.

**Exact constant-mode formula (`PROVED`).** Let `g=F=\sum_{y=1}^N c_y`, `m=N-V`, `α=V/(3N-2V)`. By Sherman-Morrison on the outside covariance `I_{2m}+N^{-1}J_{2m}`,
\[
P'_xF=(1+\alpha)\sum_{O}c_y+\alpha\sum_{O}d_y ,
\]
and projecting off the coarse span (`Q d_y=S_c/(2N)`) gives
\[
w_x(F)=\alpha\Big(\sum_{O}d_y-\frac{m}{2N}S_c\Big).
\]
Using `Var(S_c)=Var(S_d)=2N`, `Cov(S_c,S_d)=N`, one obtains
\[
\|w_x(F)\|^2=\alpha^2m\Big(1+\frac m{2N}\Big),\qquad
\Big\|\sum_{x=1}^Nw_x(F)\Big\|^2=\alpha^2m^2\frac{3N}{2},
\]
hence
\[
\boxed{\ R_{\rm coh}(F)=\frac{3N(N-V)}{3N-V}\ }\qquad(V\ge1).
\]
`src/checks.py §C` verifies this formula against direct exact-`Fraction` dense Gaussian linear algebra for `(N,V)=(4,1),(4,2),(6,1)` (values `36/11`, `12/5`, `90/17`; numerators/denominators exact rationals), and reproduces the quoted `N=16,V=1` value `720/47=15.3191489...`.

**Scaling on fixed-aspect 4D tori (`PROVED` exact rational table + `PROVED` limit).** Taking `N=4L^4` coarse paths, `V=n'^4/4` touched paths per cube, `L=n'+4`, `n'=2n` so `ρ=V/N→1/16` and `N~4n'^4`:
\[
\frac{R_{\rm coh}(F)}{N}=\frac{3(1-\rho)}{3-\rho}\longrightarrow\frac{45}{47},\qquad
\frac{R_{\rm coh}(F)}{n'^4}\longrightarrow\frac{180}{47}\approx3.83,\qquad
\frac{R_{\rm coh}(F)}{n'^3}\longrightarrow\infty .
\]
Exact table (`src/checks.py §C`, log):
`n'=4: R/n'^3=255.3; 8: 160.7; 16: 153.6; 32: 199.6; 64: 315.4; 128: 557.3; 256: 1046.0` - after the initial `ρ` transient, `R/n'^3` grows linearly in `n'` as `R/n'^4→180/47`. Hence **no constant `C`** makes `R_coh≤C n'^3` hold in this nonlocal RP bounded-covariance Gaussian class.

**Isolation of the missing hypothesis (`PROVED`/`COUNTEREXAMPLE` class-level).** In the product Gaussian of §2, the support of every fine monomial coefficient is confined to `Cut(e)` of size `2n'^3` because outside fine variables of paths other than `e` contain no `d_e` component. In the dense model every outside fine variable correlates with every inside fibre `d_e` (`Cov=1/N`), so monomial coefficients are supported across all `N` cube positions (`N∼n'^4`). This is exactly the "common-mode elimination" hypothesis: pathwise independence / absence of cross-path coarse-fibre correlations (or else a quantitative seam-orthogonality/Gram damping estimate). The model is **not** a finite-range Wilson Gibbs measure; it refutes abstract positivity/RP/bounded-covariance-only proofs, not actual SU(2) Wilson. Our exact formula agrees independently with report §2.2 (`R_coh=3M(N-V)/(3N-V)` with `M=N` cubes).

---

## 4. Wilson `V_2` and first-order channels: exact audit

### 4.1 `V_2` multiplicity identity and exact formula (`PROVED` arithmetic from `QUOTE` counts; `src/checks.py §D`)

earlier working reports/earlier working reports enumerate the order-`β_W^2` flat-face residual 6-link loops for the single coarse plaquette `g=χ_{1/2}(V_{∂[0,2]^2})`: four orthogonal loops with full multiplicities `m_L=m_B=a=n'^2(n'-1)` and `m_R=m_T=b=n'^3`; each loop term lives in a distinct cube (`Q_2` non-len-6 pairs are `O(n'^2)` subleading). Since the four loop characters are orthonormal,
\[
N_2=\frac1{256}\sum_i m_i^2=\frac{n'^4(2n'^2-2n'+1)}{128},\qquad
D_2^{\rm len6}=\frac1{256}\sum_i m_i=\frac{n'^2(2n'-1)}{128},
\]
\[
\boxed{\ R_{\rm coh}^{(2)}=\frac{N_2}{D_2^{\rm len6}}=\frac{a^2+b^2}{a+b}
=\frac{n'^2(2n'^2-2n'+1)}{2n'-1}\;<\;n'^3\ }.
\]
This is an exact instance of Lemma 1.1: each residual loop is a patch with covering multiplicity `m_i∈{a,b}`, and the particular single-plaquette source places equal-norm orthogonal amplitudes on the four patches, giving the multiplicity-weighted average `(a²+b²)/(a+b)`; since `a<b=n'^3`, `R_coh^{(2)}<n'^3` with limit `n'^3` from below. Exact table (`Fraction`):

| `n'` | `R^{(2)}/n'^3` | `R^{(2)}/n'^2` | `A_0` | weighted `N_2/(n'^6A_0)` |
|---:|---:|---:|---:|---:|
| 4 | 0.89285714 | 3.5714286 | 35/16 | 0.00558036 |
| 6 | 0.92424242 | 5.5454545 | 7/4 | 0.00756448 |
| 8 | 0.94166667 | 7.5333333 | 99/64 | 0.00891730 |
| 16 | 0.96975806 | 15.516129 | 323/256 | 0.01163409 |
| 64 | 0.99224902 | 63.503937 | 4355/4096 | 0.01446793 |
| 256 | 0.99805070 | 255.50098 | 66563/65536 | 0.01532395 |
| 2048 | 0.99975592 | 2047.5001 | 4202499/4194304 | 0.01558692 |
| `∞` | `1` | `∞` | `1` | `1/64=0.015625` |

The weighted quotient is exactly `(2n'^2-2n'+1)/[128(n'+1)(n'+3)]→1/64` using the report `A_0=(n'+1)(n'+3)/n'^2` formula (`A_0=35/16,7/4,99/64` at `n'=4,6,8`).

**Audit of inherited numbers.**
- `R_coh^{(2)}` formula matches earlier working reports/earlier working reports exactly; `N_2/n'^6→1/64`, `D_2/n'^3→1/64`, `R_coh^{(2)}/n'^3→1`.
- report's report line that the weighted Wilson `V_2` quotient tends to `1/16` (and its `A→1/4`) is off by a factor 4; report's `1/64` and `A_0→1` are correct and confirmed here. (report's product-Gaussian pair constants `A(g)=2+1/n'`, weighted quotient `→1/4`, `κ` target scale are internally consistent and rechecked in §2.1/§A.)
- report's shorthand `κ=sup_g ||C^*g||^2/A(g)` omits `D_block^{-1}`; the exact two-sided bracket `c_0^{-1}Λ≤κ≤αΛ` of report is the correct statement. The `V_2` channel refutes `R_coh≤C n'^2` but **does not refute** `R_coh≤C n'^3` or M2: its `κ` scale is `Θ(1/n'^2)`.

### 4.2 Odd channel, graded ratio, and interpretation

The order-`β_W` channel is `R_coh^{(1)}(n)=4n(7n^2+2)/(5n+4)∼(7/5)n'^2` (`PROVED` arithmetic; table `n'=4,8,16,32,64` in log). Graded ratio `R_gr=(N_1+β_W²N_2)/(D_1+β_W²D_2)` at `β_W=1/100` (`Fraction`; matches earlier working reports printed list to all digits): `R_gr/n'^2=1.27941,1.33935,1.38548,1.46217,1.71353,2.69287,6.59372,22.1176` for `n'=16,32,64,128,256,512,1024,2048`; weighted `c_{W,gr}=[β_W²N_1+β_W^4N_2]/(n'^6A_0)=1.3617e-7,3.8055e-8,1.0193e-8,2.7394e-9,8.1052e-10,3.2033e-10,1.9705e-10,1.6628e-10` (matches report §7).

**Consequence for Opening 13's target.** If `R_coh≤C n'^3` holds uniformly for all `g`, all orders, all tower laws, then every Wilson channel must obey it; `V_2` gives the lower bound `C≥1` (and exact `R^{(2)}<n'^3` per `n'`). The odd channel is harmless (`O(n'^2)`). Thus the sharp-`n'^3` target is **not refuted by any Wilson channel we can compute**; it survives both product-Gaussian full-space (optimal `C=1` proved: §2.4; elementary `≤2`, corrected report claim) and Wilson `V_2` (`C≥1` sharp). The remaining Wilson task is all-`g`/all-order/nonperturbative control and flat-face cluster cancellation.

---

## 5. External context, consumer chain, and what would close Wilson

- **Piazza-Shen arXiv:2610.35286 (2D SU(N) Wilson LSI at all `β` via two-scale disintegration):** adjacent-dimensional volume-uniform LSI method; it does not supply `R_coh` seam orthogonality or eliminate cross-path common modes in 4D. No 4D transfer is assumed (`QUOTE`/assessment; per report).
- **Francescato 3D SU(2) transfer-matrix gap via certified finite-volume seeds/purity bootstrap (Hexagon 2612.00919v3, 2612.03348v2, AI-generated, unrefereed):** 3D finite-volume transfer gap/unique limit and directional purity certificates; not a 4D `R_coh` or weak-coupling theorem. Do not import constants to 4D (`CLAIMED`; report).
- **Consumer chain (unchanged, conditional; `PROVED-CONDITIONAL`):** uniform `R_coh≤C n'^3` + fibre margin `α_D=O(1)` implies `κ≤α_D C/n'` = report (c) with `K_2=α_D C/2`; via report/Cor. 102 this supports fixed-margin dyadic Gram summability, requiring also (a) `α` margin, (b) `β_0≤1+K_0/n`, (H1) initial BP, and all intermediate tower laws (`OPEN`). `R_coh≤Cn'^3` alone does not give `κ≤K/n'^2`; that needs weighted `n'^6A` (M2 direct).
- **What a Wilson proof of `R_coh≤C n'^3` must establish:** a seam/patch orthogonality or Gram-damping estimate with covering multiplicity `O(n'^3)` for all coarse gauge-invariant `g`, uniform in `β_W` and linked-cluster order, plus exclusion of cross-path coarse-fibre common modes (or a proof that Wilson locality provides it); then `R_coh≤C n'^3` follows by Lemma 1.1. report shows incidence + RP + bounded covariance alone cannot provide it; our §3 gives the exact `R_coh` power-law counterexample in the dense RP class, and our §2 shows pathwise independence suffices with `C=2`.

**Credits.** Internal: report survey; report opening ledger; report, report, report, report, report, report, report, report; report/M2_SHELL; report/M2_COHERENCE; report/M2_RP; report; report; report..118 (product-Gaussian chaos methodology). External (context only, no copied files): Piazza & Shen arXiv:2610.35286; Francescato Hexagon 2612.00919v3, 2612.03348v2 (CC-BY-4.0, AI-generated/unrefereed); Shoal `shoal/yang-mills-mass-gap` issues #8/#11; an external public claim YM package pin `319ecd5274241200b27bb5b143a59133fd670ea6`; Alpöge-Sussman (cite only, no licence). No unlicensed material copied.

---

## 6. Files, reproducibility, status ledger

All files in `[redacted]/yang-mills/the working archive`; pure Python 3 stdlib (`fractions`, `math`), deterministic:

- `REPORT.md` - this report.
- `src/checks.py` - exact `Fraction` checks (sections A-E); run `python3 src/checks.py`; captured log `logs/checks.log`, exit 0, `ALL report CHECKS PASSED`.

| Claim | Label | Witness |
|---|---|---|
| Orthogonal patch-frame `R_coh≤m`; scalar equality checks `m=4,16,36,64` | `PROVED` | §1; `checks.py §E` |
| Cut anchors `=2n'^3`, both `=(n'-1)n'^3`, touched `=(n'+1)n'^3` (4D straight-path, no-wrap) | `PROVED` exact count + exhaustive `n'=2,4` | §2.1; `checks.py §A` |
| Product-Gaussian all-`g`/all-chaos `R_coh≤2n'^3` (independent elementary proof) | `PROVED` | Theorem 2.1, §2.2 |
| Product-Gaussian all-`g`/all-chaos `R_coh≤n'^3` via sign-Gram (`D_T,D_C`, negative off-diagonal, `N(A,σ)≤n'^3`) | `PROVED` (report algebra rechecked) | §2.4; `checks.py §E` |
| Single-path `He_m(c_e)`: `R_m=2n'^3(2^{m-1}-1)/(2^m-1)`, `→n'^3`; arbitrary single-path `≤n'^3` | `PROVED` exact formulas | §2.3; `checks.py §B` |
| Product-Gaussian sharp constant `C_*=1`; attained by collinear `g=c_ec_f` exact `R_coh=n'^3` | `PROVED` | §2.3-§2.4; `checks.py §B/§E`; report/114/115 |
| Pair trial `g=c²-1`: `R=(2/3)n'^3`, weighted `→1/4` | `PROVED` | §2.1; `checks.py §A` |
| Aligned parallel pair `δ=2` (`g=c_ec_f`): `R/n'^3=2(1-2/n')^2/(3+10/n')→2/3`; report claimed `2` corrected | `PROVED` arithmetic / erratum | §2.3; `checks.py §B` |
| Dense RP block/fibre Gaussian: `R_coh(F)=3N(N-V)/(3N-V)`, `N=16,V=1→720/47`, direct Fraction check | `PROVED` exact | §3; `checks.py §C` |
| Fixed-aspect 4D scaling `R_coh/n'^3→∞`, `R_coh/n'^4→180/47` | `PROVED` limit / `COUNTEREXAMPLE` (nonlocal RP Gaussian class) | §3; `checks.py §C` |
| Pathwise independence/no cross-path common mode sufficient (`C=2`); common mode breaks it | `PROVED` / `COUNTEREXAMPLE` class-level | §2-§3 |
| Wilson `V_2`: `R_coh^{(2)}=(a²+b²)/(a+b)=n'^2(2n'^2-2n'+1)/(2n'-1)<n'^3→n'^3` | `QUOTE` counts + `PROVED` arithmetic | §4.1; `checks.py §D` |
| Corrected weighted quotient `→1/64`, `A_0→1`; report `1/16` correction | `PROVED` arithmetic / erratum | §4.1; `checks.py §D` |
| Graded table `R_gr/n'^2=1.2794..22.1176`; weighted `c_{W,gr}` | `PROVED` arithmetic recheck | §4.2; `checks.py §D` |
| Actual Wilson all-`g`/all-order weak-coupling `R_coh≤C n'^3` & tower | `OPEN` | §4-§5 |
| 2D `Z_2` `R_coh=4`; 1D gauge collapse; `V_2` diagnostic | `QUOTE` earlier working reports | context |

**Bottom line.** In the common-mode-free 4D product-Gaussian straight-path testbed, the sharp-exponent coherence bound is now `PROVED` for **all** coarse `g` and **all** chaos degrees with optimal constant `C=1` (elementary monomial support gives `≤2n'^3`; sign-Gram gives `≤n'^3`, attained exactly by collinear two-edge pairs and approached by single-edge `He_m` as `m→∞`). The Wilson `V_2` channel also satisfies `R^{(2)}/n'^3→1` from below. Common-mode/cross-path correlation is isolated as the exact hypothesis whose failure yields `R_coh∼n'^4` in the dense RP Gaussian. Sibling constant claims are reconciled: report's `C=2` counterexample is an exact-geometry/norm error (correct limit `2/3`); report's weighted Wilson `1/16` repeats the report factor-4 error (correct `1/64`). Actual Wilson all-`g`/all-order weak-coupling coherence remains `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
