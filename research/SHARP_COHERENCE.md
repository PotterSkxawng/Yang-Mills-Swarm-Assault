# report - B1 Breach-Direct: Opening 13 (`R_coh <= C n'^3` and seam orthogonality)

**Slot:** report (B1 Breach-Direct, Opening 13) · **Date:** 2026-12-23 · **Work dir (all writes):** `[redacted]/yang-mills/the working archive`
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`, `QUOTE`.

---

## 0. Verdict at a glance

1. **Main result - sharp all-`g`, all-chaos full-space product-Gaussian coherence theorem (`PROVED`, exact).**
   In the full-space product-Gaussian `b=2` block-average law on the 4D straight-path geometry (`φ_{e,0},φ_{e,1} iid N(0,1)`, `c_e=(φ_{e,0}+φ_{e,1})/√2`, `d_e=(φ_{e,1}-φ_{e,0})/√2 iid N(0,1)`), for **every** mean-zero coarse observable `g∈L²_0(μ^c)` - all orders, all multi-edge ANOVA components, arbitrary superpositions - and every legal torus (`n'=2n≥4`, `L≥2n'+4`):
   \[
   \boxed{\ R_{\rm coh}(g)=\sup_{g\ne0}\frac{\|\sum_x w_x(g)\|^2}{\sum_x\|w_x(g)\|^2}\ \le\ \frac{10}{9}\,n'^3,\qquad
   \sup_{g,n'}\frac{R_{\rm coh}(g)}{n'^3}=\frac{10}{9}\ } \tag{0.1}
   \]
   The constant `10/9` is **sharp** (attained as a limit `n'→∞`, exceeded `1` already for finite `n'≥214`):
   \[
   \frac{R_{\rm pair}(n')}{n'^3}
   =\frac{256+10(n'-2)^2}{n'(9n'+174)}
   =\frac{10}{9}-\frac{2100n'-2664}{9\,n'(9n'+174)}\ \nearrow\ \frac{10}{9}. \tag{0.2}
   \]
   It is attained by the two-edge quadratic product `g=(c_e^2-1)(c_f^2-1)` on two parallel coarse edges at the same longitudinal layer, separated by one coarse unit in a transverse direction (`PROVED` exact Fractions; brute-force cube counts `n=2,3`; code §2-§3).

2. **Correction to the single-mode benchmark.** The previously quoted product-Gaussian value `R_coh=(2/3)n'^3` (report / report) is the **single-edge degree-`m=2`** value, not the full-space supremum. For a single edge with `g=He_m(c_e)` one has exactly
   \[
   \frac{R_{\rm coh}(He_m)}{n'^3}=1-\frac{1}{2^m-1}\quad(m\ge1), \tag{0.3}
   \]
   which rises from `0` (`m=1`, exact cancellation) and `2/3` (`m=2`) to `1` as `m→∞`; the transverse two-edge quadratic lifts it further to `10/9`. Thus **high chaos matters** also for the normalized coherence constant: any proposed all-`g` theorem with a constant `C<10/9` in this model is false, and `C=1` fails for all even `n'≥214` (`PROVED`).

3. **Seam orthogonality is isolated and proved to be the exact mechanism (`PROVED` in product Gaussian; hypothesis named).** In Hermite/ANOVA coordinates the cut operator per edge is `K_σ He_m = 2^{-m/2}He_m(φ_σ)-2^{-m}He_m(c)`, and the **seam orthogonality identity**
   \[
   \langle K_\sigma He_m,\ He_{m'}(c)\rangle=0\qquad(\text{all }m,m'\ge1) \tag{SO}
   \]
   implies that the leakage vectors `w_x(g)` for cubes with different cut sets `D(x)=C(x)∩S` are mutually orthogonal. Combined with the exact geometry count `|{cubes cutting a fixed edge with a fixed sign}|=n'^3` and `|{cubes cutting two non-parallel edges}|≤4n'^2≤n'^3`, this closes the all-`g` bound (0.1). Without (SO) the cross-cut-set seam Gram is uncontrolled (`PROOF SKETCH WITH GAPS` for non-product/gauge laws; `OPEN` for Wilson).

4. **Common-mode obstruction - exact `Θ(n'^4)` blow-up without shared-mode elimination (`PROVED` algebra + exact rational asymptotic coefficient, table).**
   On the same straight-path geometry take the bounded-spectrum, reflection-positive asymmetric-fibre Gaussian family of report §2.1: `U^±` independent blocks with covariance `C_±=I+(2∓s)M^{-1}J_M`, `c_e=(U_e^++U_e^-)/2`, `M=4L^4`, `0≤s≤2`. For the linear translation-invariant observable `F=Σ_e c_e`:
   - at `s=0` (`Cov(c,d)=0`, no common mode) the numerator `||Σ_x w_x(F)||^2` cancels **identically** (`R_coh(F)=0`, `PROVED` exact rational identity);
   - for `s=1` (`Cov(c,d)=-(2M)^{-1}J_M≠0`, shared coarse-fibre common mode) exact rational evaluation gives `R_coh(F)/n'^3 → ∞` and
     \[
     R_{\rm coh}(F)\sim c(1)\,n'^4,\qquad c(1)=\frac{640}{41}=15.609756\ldots \tag{CM}
     \]
     (exact rational asymptotic coefficient; finite-`n'` table in §2). Thus exact seam geometry + translation covariance + reflection positivity + uniformly bounded covariance **do not imply `R_coh≤C n'^3`**: elimination of a shared coarse-fibre common mode (`Cov(c,d)` decay/orthogonality) is load-bearing. The family is nonlocal (rank-one global covariance), hence **not** a finite-range Wilson counterexample (`COUNTEREXAMPLE` to geometry/RP/bounded-covariance-only routes; Wilson remains `OPEN`).

5. **Wilson `V_2` test (`PROVED` formula re-verified; no obstruction found).** The single-coarse-plaquette even channel is exactly
   \[
   R_{\rm coh}^{(2)}(n')=\frac{n'^2\big((n'-1)^2+n'^2\big)}{2n'-1}
   =n'^3-\tfrac12 n'^2+\tfrac14 n'+\tfrac18+\frac{1}{8(2n'-1)}<n'^3, \tag{0.4}
   \]
   with `R_coh^{(2)}/n'^3→1<10/9` from below (`PROVED` exact division; matches earlier working reports). It is compatible with `R_coh≤(10/9)n'^3`; the sharp Wilson all-`g` constant (including multi-plaquette `V_2` and nonperturbative orders) remains `OPEN`.

6. **External integration (`QUOTE`/`ASSESSMENT` from report verified survey).** No external result supplies a 4D all-`g` coherence bound or closes `E/H1/H2/P`. Piazza-Shen arXiv:2610.35286 is volume-uniform LSI for **2D** SU(N) Wilson at all couplings via two-scale disintegration; Francescato Hexagon 2612.00919v3/2612.03348v2 is **3D** SU(2) transfer/purity bootstrap (`0<β≤1.80`, arithmetic hypotheses, unrefereed, CC-BY-4.0); neither transfers to 4D `R_coh`, and no 4D transfer is assumed here. an external public claim October package `yang-mills-group/YM` (`319ecd5...`, Apache-2.0) and Shoal issues #8/#11 provide existence/statement-fidelity only (no unique infinite-volume limit, no mass gap). Actual 4D SU(2) Wilson all-`g` `R_coh≤C n'^3` and the consumer `κ≤K/n'` remain `OPEN`.

7. **Consumer status.** The already-established `PROVED` implication `R_coh≤C n'^3 ⇒ κ≤R_coh/n'^4≤C/n'` (report; using `D_coh≤n'^4A`) is unchanged and is **not** a proof of the Wilson target: our results show that in non-product/RP block classes (i) the constant must be `≥10/9` already in product Gaussian (for all-`g` full space), and (ii) `n'^3` can fail at the power level when a global coarse-fibre common mode is present.

---

## 1. Exact definitions and operator identities (recall)

Let `Λ_{2L}` be the fine 4D torus (side `2L`), coarse torus `Λ_L`, `b=2`, `n'=2n`, cube `V'_x` of side `n'` with site anchors `x∈Λ_{2L}`. For each coarse straight path `e` along direction `μ` at coarse site `y`, the two fine link bases are `z_0=2y` and `z_1=2y+\hat μ`; a cube **contains** a fine half-link if its base lies in `V'_x` (the M2_SHELL/M2_COHERENCE convention), and **cuts** `e` if exactly one of `z_0,z_1` is contained. For an edge along `μ`, cut anchors are `x_μ=2y_μ-n'+1` (contains `z_0`, excludes `z_1`; sign `+`) or `x_μ=2y_μ+1` (contains `z_1`, excludes `z_0`; sign `-`), with `n'` choices in each transverse coordinate (hence `n'^3` per sign, `2n'^3` total).

For fine law `μ'`, coarse marginal `μ^c=c_*μ'`, `Q=E[·|c]`, `P=I-Q`, `P'_x=E'[·|ext_x]`, `Jg=g∘c`, `w_x(g)=P P'_x Jg`:
\[
R_{\rm coh}(g)=\frac{\|\sum_x w_x(g)\|^2}{\sum_x\|w_x(g)\|^2},\qquad
A_x=P P'_x J,\quad w_x(g)=A_xg,\quad
\sum_x w_x(g)=-n'^4 C^*g . \tag{1.1}
\]
Exact consumer consequences (`QUOTE` report): `D_coh(g)≤n'^4A(g)`, so `κ≤R_coh/n'^4`; uniform `R_coh≤C n'^3` gives `κ≤C/n'`.

### 1.1 Product-Gaussian model and per-edge Hermite calculus (`PROVED`)

Per coarse path `e`: `φ_0,φ_1 iid N(0,1)`, `c=(φ_0+φ_1)/√2`, `d=(φ_1-φ_0)/√2` iid `N(0,1)`; `φ_+:=φ_1=(c+d)/√2`, `φ_-:=φ_0=(c-d)/√2`. Define standard Hermites `He_m` (`E[He_m(c)He_{m'}(c)]=m!\,δ_{mm'}`) and
\[
K_\pm He_m:=2^{-m/2}He_m(\phi_\pm)-2^{-m}He_m(c)=w_\pm(He_m). \tag{1.2}
\]
Orthogonality to coarse functions and exact Gram entries:
\[
\langle K_\sigma He_m,C_{m'}\rangle=0,\quad C_{m'}=He_{m'}(c)\quad(\text{(SO));}
\tag{1.3}
\]
\[
\langle K_\sigma He_m,K_{\sigma'}He_m\rangle
=\begin{cases}m!\,p_m,& \sigma=\sigma',\\ m!\,q_m,&\sigma\ne\sigma',\end{cases}
\quad p_m=2^{-m}-4^{-m},\quad q_m=-4^{-m},\quad \rho_m=\frac{q_m}{p_m}=-\frac{1}{2^m-1}. \tag{1.4}
\]
For `m=1`: `p_1=1/4,q_1=-1/4,ρ_1=-1`; `w_+(c)=d/2,w_-(c)=-d/2` cancel. For `m=2`: `p_2=3/16,q_2=-1/16,ρ_2=-1/3`; `||w_+||^2=||w_-||^2=3/8`, `⟨w_+,w_-⟩=-1/8`, `||w_++w_-||^2=1/2`. For all `m≥2`, `-1/3≤ρ_m<0`.

### 1.2 Multi-index / ANOVA decomposition and cut-set orthogonality (`PROVED`)

Expand `g∈L²_0(μ^c)` in the product Hermite basis on finite edge sets `S`: `g=Σ_{α}g_α h_α`, `h_α=⊗_{e∈S}He_{α_e}(c_e)`. Since `A_x` maps each `h_α` to a tensor state whose per-edge factors are `2^{-m/2}He_m(φ_{σ})` on cut edges and `He_{m'}(c)` on outside edges, and `He_m(φ_σ), He_m(c)` are orthogonal across different degrees `m`, the spaces for different multi-indices `α` are mutually orthogonal both in the denominator and in the numerator (`⟨A_x h_α,A_y h_β⟩=δ_{αβ}·...`). Hence
\[
R_{\rm coh}\Big(\sum_\alpha g_\alpha h_\alpha\Big)
=\frac{\sum_\alpha\|g_\alpha\|^2\,\|\sum_x w_x(h_\alpha)\|^2}{\sum_\alpha\|g_\alpha\|^2\,\sum_x\|w_x(h_\alpha)\|^2}
\le\max_\alpha R_{\rm coh}(h_\alpha). \tag{1.5}
\]
Fix `α` and `S=supp α`. For a cube `x`, let `D(x)=C(x)∩S`. If `S∩I(x)≠∅` (some `e∈S` has both halves inside `V'_x`), conditional expectation over that inside variable kills `h_α`, so `w_x(h_α)=0`. If `D(x)=∅` and no inside edge, `P'_x h_α=h_α` is coarse and `P` kills it. Otherwise
\[
w_x(h_\alpha)=\Big(\prod_{e\in D}a_{m_e}\Big)\bigotimes_{e\in D}He_{m_e}(\phi_{\sigma_x(e)})\otimes\bigotimes_{e\in S\setminus D}He_{m_e}(c_e)
-\Big(\prod_{e\in D}b_{m_e}\Big)h_\alpha(c), \tag{1.6}
\]
with `a_m=2^{-m/2}`, `b_m=2^{-m}`. For `D≠D'`, pick `e∈D\D'`; cube `y` is outside on `e`, giving factor `C_{m_e}`, while cube `x` gives `a_m He_m(φ_σ)-b_m C_m`; the inner product is exactly (SO) `=0`. Therefore
\[
\langle w_x(h_\alpha),w_y(h_\alpha)\rangle=0\quad\text{whenever }D(x)\ne D(y). \tag{1.7}
\]
Within a fixed `D`, all `w_x` have the same norm squared
\[
\|w_x(h_\alpha)\|^2=W_D:=\Big(\prod_{e\in S}m_e!\Big)\Big(\prod_{e\in D}p_{m_e}\Big), \tag{1.8}
\]
and for sign patterns `σ,τ∈{±}^D`
\[
\frac{\langle w_{D,\sigma},w_{D,\tau}\rangle}{W_D}
=\prod_{e\in D:\,\sigma_e\ne\tau_e}\rho_{m_e}. \tag{1.9}
\]
Thus with `n_{D,\sigma}=#{x:D(x)=D, σ_x=σ}`,
\[
\frac{\|\sum_x w_x(h_\alpha)\|^2}{\sum_x\|w_x(h_\alpha)\|^2}
=\frac{\sum_{D}W_D\sum_{\sigma,\tau}n_{D,\sigma}n_{D,\tau}\prod_{e:\sigma_e\ne\tau_e}\rho_{m_e}}
{\sum_D W_D\sum_\sigma n_{D,\sigma}}
=\sum_D \theta_D\,\frac{\mathrm{Num}_D}{\mathrm{Den}_D},\qquad
\theta_D=\frac{\mathrm{Den}_D}{\sum_{D'}\mathrm{Den}_{D'}}, \tag{1.10}
\]
so `R_coh(h_α) ≤ max_D Num_D/Den_D`. This reduction is exact and purely rational.

### 1.3 Geometry bounds and completion of the proof of (0.1) (`PROVED`)

Fix nonempty `D` and degrees `m_e`. We bound `Num_D/Den_D` in three exhaustive geometric cases.

**Case A: `|D|=1`, `D={e}`.** For each sign `σ`, the set of all cube anchors cutting `e` with sign `σ` has exactly `n'^3` elements (transverse `n'` choices per coordinate); filtering by the outside condition on `S\D` only removes cubes, so `0≤n_{e,+},n_{e,-}≤n'^3`. Using (1.9) with `ρ=ρ_{m_e}∈[-1,0]`:
\[
\frac{\mathrm{Num}_D}{\mathrm{Den}_D}
=\frac{a^2+b^2+2\rho ab}{a+b}\le\max(a,b)\le n'^3 \tag{1.11}
\]
(the inequality follows since `a^2+b^2+2ρab≤(a+b)max(a,b)` for `ρ≤0`).

**Case B: `D` contains two edges in non-parallel directions.** Pick `e` along `μ`, `f` along `ν≠μ`. Cutting `e` fixes `x_μ` to one of 2 values (`2y_e-n'+1` or `2y_e+1`) and requires the 3 transverse intervals to contain `e`'s transverse fine coordinate; cutting `f` fixes `x_ν` to 2 values and requires transverse containment. Simultaneously: `x_μ∈(2 values)∩I_{f,\mu}` gives at most 2 choices; `x_ν∈(2 values)∩I_{e,\nu}` at most 2; the remaining two coordinates lie in intersections of two length-`n'` intervals, giving at most `n'` choices each. Hence
\[
|X_D|\le 4n'^2\le n'^3\quad(n'\ge4),\qquad
\frac{\mathrm{Num}_D}{\mathrm{Den}_D}\le |X_D|\le n'^3 \tag{1.12}
\]
(Cauchy-Schwarz with equal norms `√W_D`).

**Case C: `D` all parallel to one direction `μ`, `|D|≥2`.** A cube `x` cuts parallel edges only at longitudinal coarse layers `{y'(x), y'(x)+n}` (one on each face; `x_μ` must be odd and determines `y'`), with opposite signs at the two faces. Therefore all longitudinal coordinates `{y_e:e∈D}` must lie in a single pair `{y_0,y_0+n}` modulo `L`; otherwise `X_D=∅`.

- *(C1) `D` meets both layers `y_0` and `y_0+n`.* Then `x_μ` is uniquely fixed, all cubes in `X_D` have the **same** sign pattern `σ` (signs fixed opposite between the two layers). Hence `Num_D/Den_D=|X_D|≤∏_{ν≠μ}(n'-2|Δ_{e,f,\nu}|)_+≤n'^3` using any fixed `e,f∈D` (transverse interval intersection; equality only if all transverse coordinates coincide).
- *(C2) `D` lies in one layer `y_0`.* Then `X_D` splits into at most two sign classes `σ` (all `+`) and `-σ` (all `-`), because the two possible longitudinal anchors cut the whole layer with opposite signs. Within one class all edges of `D` have the same sign; the transverse intersection count is the same for both classes and equals
  `N_D=∏_{ν≠μ}(n'-2(\max_{e∈D}y_{e,\nu}-\min_{e∈D}y_{e,\nu}))_+`.
  If `|D|≥2` are distinct edges, at least one transverse spread is `≥1` coarse unit (`fine 2`), so `N_D≤(n'-2)n'^2=n'^3(1-2/n')`; clearly `N_D≤n'^3` generally. Let `a,b≤N_D` be the counts of the two sign classes (filtering by other edges of `S` can only reduce them). The normalized sign correlation is `ρ_{\rm glob}=∏_{e∈D}ρ_{m_e}`.
  - If `|D|` is odd, `ρ_glob<0`; the same inequality as (1.11) gives ratio `≤max(a,b)≤N_D≤n'^3`.
  - If `|D|` is even, `ρ_glob=∏(2^{m_e}-1)^{-1}∈(0,1/9]` for `|D|≥2` (maximum at `|D|=2,m_e=2`: `(1/3)^2=1/9`). For `0≤a,b≤N_D`,
    \[
    \frac{a^2+b^2+2\rho_{\rm glob}ab}{a+b}\le(1+\rho_{\rm glob})N_D
    \le \frac{10}{9}N_D\le\frac{10}{9}\Big(1-\frac{2}{n'}\Big)n'^3<\frac{10}{9}n'^3. \tag{1.13}
    \]
    (Maximum of the homogeneous quadratic ratio on the square `[0,N_D]^2` is at a corner; corners give `N_D` or `(1+\rho_{\rm glob})N_D`, and `ρ_glob∈(0,1]`.)
Combining all cases and the convex average (1.10), `R_coh(h_α)≤(10/9)n'^3`; by (1.5), `R_coh(g)≤(10/9)n'^3` for **all** coarse mean-zero `g`, all chaos and all superpositions. ∎

### 1.4 Sharpness (0.2)-(0.3) (`PROVED`)

For a single edge `e` of degree `m`, `D={e}` with `n_{e,+}=n_{e,-}=n'^3` and `ρ_m=-1/(2^m-1)` gives
`R_coh(He_m)/n'^3=(n'^3+n'^3+2ρ_m n'^3)/(2n'^3)=1+ρ_m=1-1/(2^m-1)`, proving (0.3). At `m=1` this is `0`; at `m=2` it is `2/3`, reproducing report; as `m→∞` it tends to `1` from below.

For the transverse adjacent quadratic pair take direction `0`, longitudinal layer `y=0`, edges `e=(0,0,0,0)` and `f=(0,1,0,0)` (coarse coordinates; transverse coarse offset 1), and `h=He_2(c_e)He_2(c_f)`. Cube counts (`PROVED` directly by geometry and brute force §2 of `checks.py` for `n=2,3`):
\[
n_{e,+}=n_{e,-}=n_{f,+}=n_{f,-}=2n'^2,\qquad
n_{ef,++}=n_{ef,--}=(n'-2)n'^2,\qquad n_{ef,+-}=n_{ef,-+}=0.
\]
With `W_{\{e\}}=m!^2 p_2=(2!)^2(3/16)=3/4`, `W_{\{e,f\}}=m!^2p_2^2=9/64`, `ρ_2=-1/3`, the exact sum (1.10) gives
\[
R_{\rm pair}(n')=\frac{n'^2\big(256+10(n'-2)^2\big)}{9n'+174}, \tag{1.14}
\]
verified as exact `Fraction` identity in `checks.py §3`. Then `R_pair/n'^3=(256+10(n'-2)^2)/(n'(9n'+174))→10/9`; the gap identity in (0.2) is exact, so `R_pair<(10/9)n'^3` for every finite `n'` and `R_pair>n'^3` iff `n'^2-214n'+296>0`, i.e. for every even `n'≥214` (`212` is still below: `R/n'^3=0.99971`; `214`: `1.00066`; `256`: `1.01742`; `1024`: `1.08629`). Hence `sup_{g,n'} R_coh/n'^3=10/9`.

---

## 2. Common-mode elimination and the failure of `R_coh≤C n'^3` in RP bounded-covariance block laws (`PROVED` algebra + exact rational asymptotic; table `NUMERICAL` for finite approach)

Take the asymmetric-fibre rank-one Gaussian family of report §2.1: `M=4L^4` coarse straight paths, independent `U^+,U^-∈R^M` with
\[
C_+=I_M+\frac{2-s}{M}J_M,\qquad C_-=I_M+\frac{2+s}{M}J_M,\qquad 0\le s\le2,\qquad
c_e=\frac{U_e^++U_e^-}{2},\quad d_e=\frac{U_e^+-U_e^-}{2}. \tag{2.1}
\]
Its fine covariance has spectrum in `[1,5]` (`PROVED`), is reflection-positive and translation-covariant with the exact straight-path seam geometry; `C_c=½I+(1/M)J` is independent of `s`, while
\[
\mathrm{Cov}(c_e,d_f)=-\frac{s}{2M}J_M \tag{2.2}
\]
is a rank-one coarse-fibre **common mode** nonzero for every `s∈(0,2]`. Take the linear coarse observable `F=Σ_e c_e=½(S_++S_-)`, `S_±=Σ_e U_e^±`, `||F||²=3M/2`.

**Exact cube-category calculus (`PROVED`).** For a cube `x=(x_1,...,x_4)` with `k=#\{ν:x_ν\ odd\}`, the numbers of paths whose `+` half-link is outside / `-` half-link is outside are both `m_0=M-T` with `T=4n^4` (an interval of `2n` fine anchors contains exactly `n` even and `n` odd sites per coarse line); the four categories `(outside+,outside-)=A`, `(inside+,outside-)=B`, `(outside+,inside-)=C`, `(inside+,inside-)=D` have exact cardinalities
\[
|A|=M-T-kn^3,\quad |B|=|C|=kn^3,\quad |D|=T-kn^3,\qquad k=0,1,2,3,4, \tag{2.3}
\]
with `\binom4k L^4` cubes of class `k`. (Brute-force verification of these category counts on the torus for `n=2,3` is included in `checks.py §4`; the per-cube Q-projection algebra and category formulas are checked exactly against dense linear algebra on a synthetic cube.)

Let `m_0=M-T`, `b_+= (2-s)/M`, `b_-=(2+s)/M`. For a cube `x`, `L_x:=P'_x F=co_+\sum_{e\in O_+}U_e^+ + co_-\sum_{e\in O_-}U_e^-`, with `co_\pm=\frac12(1+T b_\pm/(1+m_0b_\pm))`. Let `b_f=\langle L_x,c_f\rangle=\frac12[p_f+q_f+b_+ co_+ m_0+b_- co_- m_0]`, taking one of four values `b_A,b_B,b_C,b_D` on categories `A,B,C,D`. Since `C_c=½I+M^{-1}J`, `C_c^{-1}=2I-\frac{4}{3M}J`, so
\[
||Q L_x||^2=b^T C_c^{-1}b=2\sum_f b_f^2-\frac{4}{3M}\Big(\sum_f b_f\Big)^2,\qquad
||w_x(F)||^2=||L_x||^2-||Q L_x||^2. \tag{2.4}
\]
Summing over all cubes `x` gives the exact rational denominator `Den=Σ_x||w_x(F)||^2`. For the numerator, `Σ_x L_x= S_p S_+ + S_-` with uniform coefficients on every half-link:
\[
S_p=16(L^4-n^4)co_+,\qquad S_-:=S_m=16(L^4-n^4)co_-, \tag{2.5}
\]
because each fine half-link is excluded from `\binom4k(L^4-n^4)` cubes of class `k`; projecting onto the coarse space gives the exact numerator
\[
\mathrm{Num}=M\Big[S_p^2(3-s)+S_m^2(3+s)-\frac{\big((3-s)S_p+(3+s)S_m\big)^2}{6}\Big]
=\frac{M(9-s^2)}{6}\,(S_p-S_m)^2. \tag{2.6}
\]
(The identity uses `||F||²=3M/2` and `M b_±=2∓s`; the exact rational code in `checks.py §4` evaluates the un-simplified expression directly.)

Consequences (`PROVED` / exact rational):
- **`s=0`**: `b_+=b_-`, `co_+=co_-`, hence `S_p=S_m`, `Num=0` **identically**: `R_coh(F)=0`.
- **`s>0`**: `co_+≠co_-`, `S_p≠S_m`, numerator positive; `Den=Θ(L^4 M)=Θ(n'^8)`, `Num=Θ(L^8 M)=Θ(n'^{12})` (since `S_p,S_m=Θ(n'^4)`, `M=Θ(n'^4)`), so `R_coh(F)=Θ(n'^4)` with exact rational leading coefficient `c(s)=lim_{n'}R_coh(F)/n'^4` computed in `checks.py` (`c(1)=640/41≈15.6098`, exact rational printed in `logs/checks.log` and `checks.py`). Finite-`n'` table at `s=1`:

| `n'` | `4` | `8` | `16` | `32` | `64` | `128` | `256` | `512` | `1024` | `2048` |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| `R_coh/n'^3` | 1.328 | 5.241 | 20.24 | 75.10 | 261.4 | 829.1 | 2344 | 5910 | 13590 | 29381 |
| `R_coh/n'^4` | 0.332 | 0.655 | 1.265 | 2.347 | 4.085 | 6.478 | 9.157 | 11.543 | 13.272 | 14.346 |

(`NUMERICAL` float continuation in `common_mode_float.py`; exact Fractions for `n'≤128` in `checks.py`; `R/n'^3` grows by `~2.2×` per doubling at `n'=1024→2048`, while `R/n'^4→640/41≈15.61`.)

**Interpretation.** The exact seam incidence counts, translation covariance, reflection positivity and bounded covariance are identical for all `s`, yet `R_coh/n'^3` changes from `0` (`s=0`) to unbounded linearly (`s=1`). The mechanism is exactly the rank-one shared coarse-fibre mode `Cov(c,d)∝s J_M`, which defeats the per-edge seam orthogonality (SO) and makes cut-set cross terms coherent across all `M` paths. Therefore any proof of `R_coh≤C n'^3` for a general (including non-product/non-Gaussian intermediate) law must prove a **common-mode elimination / seam-orthogonality / decaying cross-seam Gram** statement; geometry and RP alone cannot. Scope label: `COUNTEREXAMPLE` in the RP bounded-covariance nonlocal Gaussian block class; **not** an actual Wilson/finite-range counterexample (`OPEN`).

---

## 3. Seam orthogonality hypothesis (SO) - formulation and scope

- **(SO) per-edge orthogonality (`PROVED` in product Gaussian):** `⟨K_σ He_m,He_{m'}(c)⟩=0` for all `m,m'≥1`. In operator form, the range of cut-edge innovation `K_σ` is orthogonal to the coarse edge algebra `L²(c_e)`. It is exact at `β_W=0`/product measure and fails at `β_W>0` for Wilson at order `β_W` (the conditional fibre law given coarse depends globally; cf. report exact Gaussian counterexample to boundary-locality `(Loc)` and report §2.5).
- **Sufficient non-product formulation (`PROOF SKETCH WITH GAPS`):** Replace (SO) by a weighted cross-cut-set Gram bound / decay
  \[
  \big|\langle w_x(h_\alpha),w_y(h_\alpha)\rangle\big|
  \le \omega(D(x),D(y))\,\|w_x\|\,\|w_y\|,
  \quad \sup_D\sum_{D'}\omega(D,D')\#(\text{cubes }D')\lesssim n'^3,
  \]
  or the report overlap-locality bound with row sum `O(n'^3)` and `L`-uniform/aspect-ratio control. Then the same Schur/Cauchy-Schwarz step yields `R_coh≤C n'^3`. For actual Wilson no such local decay/orthogonality beyond leading order is proved: `OPEN`.
- **Common-mode condition (CM):** the coarse-fibre cross-covariance (or conditional coarse dependence of outside fibre variables) must be summable/decay at the cube scale so that cross-`D` seam blocks do not add coherently. In product Gaussian `Cov(c,d)=0` exactly; in the family (2.1), `Cov(c,d)∝-s J_M` produces the `Θ(n'^4)` blow-up (2.6). For actual Wilson at weak coupling, the expected decay of `Cov(c,d)` is not established (`OPEN`; cf. `BL_BOUND`/`BL_BCK`/`BL_COVAR` findings in the corpus).

---

## 4. Wilson `V_2` single-plaquette channel and `R_coh≤(10/9)n'^3`

For the single coarse-plaquette trial `g=χ_{1/2}(V_{∂[0,2]^2})`, `β_W=0`:
- odd channel: `R_coh^{(1)}=4n(7n²+2)/(5n+4)~(7/5)n'^2` (`QUOTE` report/M2_COHERENCE);
- even `V_2` channel: from earlier working reports exact len-6 counts `m_L=m_B=n'^2(n'-1)`, `m_R=m_T=n'^3`, `N_2= n'^4((n'-1)^2+n'^2)/128`, `D_2=n'^3/64+O(n'^2)`, giving (0.4). Exact polynomial division (`checks.py §5`):
  \[
  R_{\rm coh}^{(2)}=n'^3-\frac12n'^2+\frac14n'+\frac18+\frac{1}{8(2n'-1)}<n'^3\quad\forall n'\ge4,
  \]
  so `R_coh^{(2)}/n'^3→1<10/9` from below (values `0.8929,0.9417,0.9698,0.9922,0.9981,0.9995` at `n'=4,8,16,64,256,1024`).
- The weighted denominator for this channel is `A_0(g)=((n'+2)^2-1)/n'^2→1`, `W_2→1/64` (`PROVED`/`QUOTE` report), compatible with `(W)` and with `R_coh≤(10/9)n'^3`. We did not find a Wilson `V_2` all-`g` counterexample to `C=10/9`; establishing the sharp Wilson all-`g` constant (or an upper bound `C<∞`) over multi-plaquette superpositions, all orders and intermediate laws is `OPEN`.

---

## 5. Integration of report verified external survey

From `the working archive` (snapshot 2026-12-23 04:20Z; 97/97 checks PASS):
- **Clay status:** unsolved; "no proof of this property is known" (`QUOTE` CMI fetch 2026-12-23T03:06Z).
- **an external public claim October package** (`yang-mills-group/YM`, commit `319ecd5274241200b27bb5b143a59133fd670ea6`, Apache-2.0; folder `submissions/openai-20261028/submission`; 9,477 Lean files): Wightman QFT existence from 4D Wilson lattice for every simple compact `G`; **no unique infinite-volume limit, no mass gap** (`QUOTE` README/KITP statements 3-4; Shoal issue #8). Use only as existence/statement-fidelity reference; no `R_coh`/M2 input.
- **Shoal** `shoal/yang-mills-mass-gap` issues #8 (V-2) and #11 (V-5) verified build/replay/reporting status; Alpoge-Sussman `ethanwsussman/Yang--Mills-LLM-experiment` (`SU(2)`, subsequential, one observable, no gap; **no licence file → cite only, do not copy files**; credit L. Alpöge and E. Sussman). Free-field control humanise PR #339; Armstrong informalization. None supplies `E/H1/H2/P` or an all-`g` coherence estimate.
- **Piazza-Shen arXiv:2610.35286** (J. Piazza & H. Shen, 2026-10-26): volume-uniform log-Sobolev inequality for **2D** SU(N) Wilson at all `β` via two-scale disintegration (`CLAIMED`, external; not 4D). No 4D transfer is assumed; it is method context only for Opening 22/24, not a lemma for `R_coh`.
- **Francescato** Hexagon `2612.00919v3` and `2612.03348v2` (A. Francescato, CC-BY-4.0; AI-generated, unrefereed, arithmetic-certificate-conditional): 3D SU(2) Wilson transfer gap, area law, dyadic unique limit for `0<β≤1.80`; **3D, not 4D**; method analogy for directional purity/bootstrap only, not an input to `R_coh`.
- **Adjacent/other:** Smith Zenodo 24094979 (conditional mass gap on Hypothesis 10.16; one-box defect open), One Cube Hexagon `2610.00341v7` (one averaged cube estimate open; does not solve Clay), v4 six-author Preprints 202611.1282.v4 (`4Y-M` v4.37.0; `P/(E_D)/(A)` open), da Silva Jr Zenodo 25508176 (seed 0.058 open), arhancanli WIP conditional reduction (no licence, internal AI referees, mass gap not proved), rStation #2/#4/#10/#11/#19/#20 and Hexagon/Yi Yu zenodo certificates - all `CLAIMED`/unverified conditional or fixed-spacing; none closes a weak-coupling Wilson bound. No external 4D weak-coupling LSI/H2/SDPI/SDPI-coherence or mass-gap proof was found (an earlier working report §7).

**External adaptation verdict:** our exact product-Gaussian theorem and common-mode obstruction are self-contained internal advances; the external frontier remains lower-dimensional/conditional and does not alter the `OPEN` status of actual 4D SU(2) Wilson `R_coh≤C n'^3` or M2.

---

## 6. Status ledger

| # | Claim / object | Status | Evidence |
|---|---|---|---|
| 1 | Full-space product-Gaussian all-`g`/all-chaos `R_coh(g)≤(10/9)n'^3` on legal tori | `PROVED` | §1; Hermite (1.2)-(1.14); code §1-§3 |
| 2 | Sharp constant `sup R_coh/n'^3=10/9`, exceeded `1` for even `n'≥214`; exact `R_pair` formula | `PROVED` | (0.2), (1.14); code §3 exact Fractions + brute counts `n=2,3` |
| 3 | Single-edge `He_m`: `R_coh/n'^3=1-1/(2^m-1)`; `m=2` gives `2/3`; `m→∞`→`1` | `PROVED` | (0.3), `checks.py §1,§3` |
| 4 | Seam orthogonality `(SO)` holds in product Gaussian and makes cut-set subspaces orthogonal; load-bearing for proof | `PROVED` | (1.3), (1.7); §3 |
| 5 | Common-mode family (report covariance) `s=0`: `R_coh(F)=0` exact; `s=1`: `R_coh(F)~c(1)n'^4`, `R/n'^3→∞` (`c(1)=640/41≈15.6098`) | `PROVED` algebra/exact rationals; numeric table | §2; `checks.py §4`; `common_mode_float.py` |
| 6 | Wilson `V_2` single-plaquette exact `R_2=n'^3-½n'^2+¼n'+1/8+1/(8(2n'-1))<n'^3`, limit `1<10/9` | `PROVED` (reverified) | (0.4); `checks.py §5` |
| 7 | Actual 4D SU(2) Wilson all-`g` `R_coh≤C n'^3` (all orders, all intermediate laws); `κ≤K/n'` via coherence | `OPEN` | not proved/refuted; product/RP tests neither prove nor refute Wilson |
| 8 | Non-product seam decay / common-mode elimination for Wilson | `PROOF SKETCH WITH GAPS`/`OPEN` | §3; report/157/161 obstructions |
| 9 | External `E/H1/H2/P` inputs | `OPEN` (no new external input; report) | §5 |

---

## 7. Files and reproducibility

All files in `[redacted]/yang-mills/the working archive`; pure Python 3 stdlib (`fractions`, `math`, `itertools`).

- `REPORT.md` - this report.
- `checks.py` - authoritative exact checks:
  - §1 single-edge Hermite Gram (`m=1..8`), `p_m,q_m,ρ_m`, exact `m=2` moments;
  - §2 brute-force 4D cube geometry on the legal torus `L=2n+4` for `n=2,3`: single-edge counts `±=n'^3`; transverse adjacent pair counts `D={e}` `2n'^2` per sign, `D={ef}` `(n'-2)n'^2` per sign; opposite-face pair `n'^3` single sign classes; nonparallel pair `≤4n'^2`;
  - §3 exact Fraction `R_coh` from the kernel formula: single-edge `He_m` formula; transverse pair closed form (1.14), exact gap to `10/9`, threshold `n'=212/214`, crossing; opposite-face pair `R=n'^3`; 3-edge cluster `<n'^3`; nonparallel `4n'^2≤n'^3`;
  - §4 dense exact check of the per-cube category/Q-projection algebra; exact Fraction `R_coh(F)` for common-mode family `n=2..64`, `s=0` exact zero numerator, `s=1` growth table, exact rational asymptotic coefficient `c(1)`;
  - §5 Wilson `V_2` exact division identity and comparison table.
- `logs/checks.log` - full output; `ALL report CHECKS PASS` (run exit 0).
- `common_mode_float.py` - double-precision continuation of the common-mode table to `n'=2048` (derivation cross-check; `NUMERICAL`); `common_mode_probe.py`, `common_mode_probe2.py`, `common_mode_large.py`, `common_mode_float2.py` are exploratory/superseded provenance scripts kept for audit (not authoritative).

Run:
```sh
cd [redacted]/yang-mills/the working archive
python3 checks.py > logs/checks.log 2>&1
tail -5 logs/checks.log
```
Public submission copy (pending integrator review): `research/report.md` plus `research/code/report.py` (pure-stdlib exact checks; `logs/checks.log` output `ALL report CHECKS PASS`).

---

## 8. Credit and external provenance

- **report internal prior work credited:** report `M2_SHELL` (product-Gaussian `R_coh=(2/3)n'^3` single-edge quadratic and Wilson `V_2` flat-face count), earlier working reports `M2_RP` (first-order all-`g` `R_coh^{(1)}≤36n'^2`, `V_2`), report (weighted coherence/dressed Schur separation, `R_coh≤Cn'^3⇒κ≤C/n'`, exact `V_2` arithmetic), report (verdict card/independent `V_2`), report (exact seam counts/Gaussian seam-dominant family), report (asymmetric-fibre family `C_\pm`, `s=0` cancellation mechanism, weighted overlap Gram), report (erratum `||S_lin||=n'^3`, `(Loc)` counterexample), report/291/294 (wave synthesis/audits), report (verified external survey).
- **Shoal:** `shoal/yang-mills-mass-gap`, <https://shoal.club/shoal/yang-mills-mass-gap>, issues #8 (V-2), #11 (V-5); credit Shoal.
- **an external public claim:** 2026 Yang-Mills Lean construction package in `yang-mills-group/YM` at commit `319ecd5274241200b27bb5b143a59133fd670ea6`, folder `submissions/openai-20261028/submission` (Apache-2.0; no unique infinite-volume limit/mass gap). Related `an external public claim-YM-20261028` at `3456e5e`.
- **Alpöge-Sussman:** `ethanwsussman/Yang--Mills-LLM-experiment` (cite only; no licence file; do not copy files).
- **KITP Yang-Mills Working Group** statements 3 (2026-11-09) and 4 (2026-11-25); Clay Mathematics Institute Yang-Mills problem page (fetched 2026-12-23).
- **Piazza-Shen:** J. Piazza and H. Shen, arXiv:2610.35286 (2D SU(N) LSI two-scale; not 4D).
- **Francescato:** A. Francescato, Hexagon `2612.00919v3`, `2612.03348v2` (CC-BY-4.0; 3D SU(2), unrefereed, conditional).
- **Other report sources (context only):** Goldstein-Guevara `marikgoldstein/qed3-mass-gap` (Apache-2.0; 3D abelian Higgs), `scottnarmstrong/balaban-lean` (Apache-2.0), `hairer/humanise-yang-mills` (CC-BY-4.0), `scottnarmstrong/yang-mills-informalization` (Apache-2.0), `bharathsrivats/fisher-lorentz-formalization` (Apache-2.0), `ColinBundschu/mass-gap` (Apache-2.0), `AIdevsmartdata/yang-mills-lean-statement` (Apache-2.0), T. Grover arXiv:2611.07400, an external public claim Haldane gap (Sept 24 2026), Y. Meurice arXiv:2612.06189, H. Shen arXiv:2611.39042, R. Nissim arXiv:2510.22788, T. Misumi arXiv:2612.00849, P. M. Aronow & P. Lopatto Hexagon `2610.00512v1` (CC-BY-4.0), rStation papers (cite URLs only; AI-generated), arhancanli/yang-mills-mass-gap (no licence; cite only), Yi Yu Zenodo 25530047 (cite only), Smith Zenodo 24094979, da Silva Jr Zenodo 25508176 (MIT), SYLforge, Rémondière, Maloney, George Zenodo 23227070 (CC-BY-4.0), One Cube Hexagon `2610.00341v7` (CC-BY-4.0), v4 six-author Preprints 202611.1282.v4. No unlicensed material copied.

---

## 9. Bottom line

In the full-space product-Gaussian `b=2` block-average model we prove the sharp all-`g`, all-chaos bound `R_coh(g)≤(10/9)n'^3`, with exact sharp constant `10/9` and exact two-edge quadratic extremizer formula (exceeding `n'^3` for all even `n'≥214`), correcting the single-edge benchmark `(2/3)n'^3` and showing the constant cannot be `1`. The proof isolates per-edge seam orthogonality `(SO)` as the exact mechanism; an exact RP bounded-covariance asymmetric-fibre Gaussian family shows that a shared coarse-fibre common mode makes `R_coh/n'^3→∞` (`Θ(n'^4)`), while `Cov(c,d)=0` cancels it. Wilson `V_2` single-plaquette is re-verified (`<n'^3`, limit `1<10/9`), compatible with the bound. Actual 4D SU(2) Wilson all-`g` coherence, intermediate-law extension and `κ≤K/n'` remain `OPEN`; external 2D/3D results (Piazza-Shen, Francescato) and existence packages do not close them.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
