# report - R1 Red-Team, Opening 13: `R_coh <= C n'^3`, seam orthogonality and common-mode

**Slot:** report (R1 Red-Team, Opening 13) · **Wave:** report · **Date:** 2026-12-23

**Labels used strictly:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`; `QUOTE`/`ERRATUM` are ancillary. Finite exact algebra is `PROVED` only for the finite/truncated/testbed object actually checked; no actual 4D SU(2) Wilson theorem is claimed anywhere.

---

## 0. Verdict at a glance

1. **Product-Gaussian single-path all-chaos is EXACT (`PROVED`).** In the block-average product Gaussian with orthonormal coarse/fibre coordinates `c_e=(phi_0+phi_1)/sqrt(2)`, `d_e=(phi_1-phi_0)/sqrt(2)`, for `g=H_m(c_e)` (probabilists' Hermite) on one coarse path, in dimension `d` (`n'^{d-1}` transverse cut translates per sign; `d=4` gives `n'^3`),
   \[
   \|w_\pm\|^2=m!\bigl(2^{-m}-4^{-m}\bigr),\qquad
   \langle w_+,w_-\rangle=-m!\,4^{-m},
   \]
   \[
   \boxed{\ R_{\rm coh}(H_m(c_e))=c_m\,n'^{d-1},\qquad
   c_m=\frac{2^m-2}{2^m-1}=1-\frac{1}{2^m-1}\in(0,1).\ }
   \tag{0.1}
   \]
   `c_m` is strictly increasing to `1` (`2/3, 6/7, 14/15, 30/31, ...`). Hence the all-chaos single-path constant is `C=1` (supremum, not attained at finite `m`), **not** the second-chaos value `2/3`. Any all-`g` product-Gaussian inequality `R_coh <= C n'^3` needs `C>=1`. `NUMERICAL` exact-basis 1D diagonalization (`product_gaussian_Rcoh_1d.py`, `product_gaussian_1d.log`) reproduces `c_m` for `n'=2` and `m=1..4`, and gives maximum `1.000000` for `n'=4` at `m=2,3`.
2. **Product-Gaussian full-space multi-path: exact diagonalization (`PROVED`) and exact saturation of `C=1` (`PROVED`, `COUNTEREXAMPLE` to `C<1`).**
   - In the orthonormal multi-Hermite monomial basis `v_alpha=prod_e H_{alpha_e}(c_e)/sqrt(alpha_e!)`, both `||sum_x w_x(v)||^2` and `D(v)=sum_x ||w_x(v)||^2` are **diagonal** in `alpha`: there is no cross-monomial mixing, and `R_coh(v)=sum_alpha |v_alpha|^2 A_alpha / sum_alpha |v_alpha|^2 B_alpha`. Exact formula (2.3)-(2.5) below.
   - Exact 4D enumeration (`product_gaussian_Rcoh_nd.py`, `search_nd.py`; class-compressed Fractions) reproduces (0.1) for single paths and shows the adjacent longitudinal pair `c_{e}c_{f}` (`e=((0,0,0,0),0)`, `f=((1,0,0,0),0)`) attains **`R_coh = n'^3` exactly** for `n'=4,6` (two classes of `n'^3` cubes, each cutting one path with the other outside; the opposite-sign partner cube is killed by the interior support path). So `C=1` is attained, not merely approached.
   - All tested multi-path monomials (longitudinal runs, transverse offsets, `(m_1,m_2)=(1,2),(2,1),(2,2),(1,3)`, plaquette supports; `n'=2,4,6`) satisfy `R_coh <= n'^3`. **Conjecture/`OPEN`:** `R_coh(g) <= n'^3` for every `g` in the product-Gaussian full space. Proving the remaining all-`alpha` combinatorial inequality is open; finite exact checks do not prove it.
3. **Wilson `V_2` audit (`PROVED` algebra; nonperturbative upgrade `PROOF SKETCH WITH GAPS`).** The exact order-`beta_W^2` flat-face formula
   \[
   R_{\rm coh}^{(2)}=\frac{n'^2((n'-1)^2+n'^2)}{2n'-1}
   =n'^3-\frac12 n'^2+\frac14 n'+\frac18+\frac{1}{8(2n'-1)}
   \tag{0.2}
   \]
   matches report and report, approaches `n'^3` from below, and has leakage energy `N_2/n'^8 ~ 1/(64n'^2)` (compatible with M2). The named remainder hypothesis `(U)` of report §3 is **insufficient as written** to promote (0.2) to the nonperturbative Wilson asymptotic `R_coh ~ n'^3`: `||sum_x w_x^{(k)}(g)||^2 <= C^k n'^6` allows `k=1` and `k>=3` terms to dominate the `k=2` channel at the claimed tuning (`C=10, beta=1/40` explicit rational check). Repair in §3.3. Full Wilson conclusion stays `PROOF SKETCH WITH GAPS`.
4. **Seam orthogonality / common-mode isolation.** Exact seam counts rechecked: for one coarse path, `2n'^3` cubes cut it (`n'^3` of each sign); per cube `|T|=n'^4/4`, `|C|=n'^3/2`; cut-set overlap row sum `R_w=(n'-1)^4-(n'-2)^4 ~4n'^3`, and 16 offsets cost `<=64n'^3` (`PROVED`). The `n'^4` seam-dominant families of report/157/159 violate the **synthesis/denominator** quantity `||S|| = sup D(g)/||g||^2` (or `(BL)`), not the ratio `R_coh = ||sum_x w_x(g)||^2/D(g)`; they carry a global coarse-fibre common mode (`Cov(c,d) != 0`, or common vector `e_0 in cap H_x`) and do **not** refute `R_coh <= C n'^3`. Product Gaussian has no such common mode and its exact `R_coh` stays `<= n'^3` on tested monomials. Whether actual Wilson innovation spaces admit a coherent common mode remains `OPEN`; a proof of `R_coh<=Cn'^3` does not need the full boundary-support orthogonality of the synthesis route.
5. **Erratum (`PROVED`, exact).** report (1.4) states `(n'-1)^4-(n'-2)^4 = 4n'^3-6n'^2+4n'-1`. That polynomial is `n'^4-(n'-1)^4`. Correct:
   \[
   (n'-1)^4-(n'-2)^4 = 4n'^3-18n'^2+28n'-15 = 4(n'-2)^3+6(n'-2)^2+4(n'-2)+1.
   \tag{0.3}
   \]
   At `n'=4` both `81-16=65` and the correct polynomial give `65`; the printed polynomial gives `175`. report's explicit values `65,369,1105` and `16R_w <= 64n'^3` survive (leading term unchanged); the printed polynomial must be corrected before public reuse. (report's `(2n-1)^4-(2n-2)^4` and values `65,369,1105` are correct.)
6. **Dimension/constant caveat (`QUOTE`).** In the exact 2D `Z_2` gauge testbed (an earlier working report quoting `LOWDIM_SCALING`), `R_coh=4` on the `8x2` tube at `n'=2,4`, i.e. `R_coh/n'^{d-1}=R_coh/n'=2` at `n'=2`. Thus any dimension-uniform statement `R_coh<=C n'^{d-1}` in non-Wilson gauge/positive classes must allow `C>=2` in `d=2`; the `d=4` coefficient-1 observation is dimension- and model-specific, not a universal constant.

---

## 1. Definitions and target audit

Let `Jg=g\circ c`, `Q=E[\cdot\mid c]`, `P=I-Q`, `P'_x` exterior conditional expectation of cube `V'_x`, and
\[
w_x(g)=P P'_x Jg,\qquad D(g)=\sum_x\|w_x(g)\|^2,\qquad
R_{\rm coh}(g)=\frac{\|\sum_x w_x(g)\|^2}{D(g)}.
\tag{1.1}
\]
Also `A(g)=n'^{-d}\sum_x\|(I-P'_x)Jg\|^2`, `C^*g=-n'^{-d}\sum_xw_x(g)`, so (report (0.1), `PROVED` Hilbert algebra)
\[
K_{\rm leak}:=\sup_g\frac{\|C^*g\|^2}{A(g)}
=\sup_g\frac{R_{\rm coh}(g)D(g)}{n'^{2d}A(g)},\qquad D(g)\le n'^d A(g),
\tag{1.2}
\]
hence `K_leak <= R_coh/n'^d`. In `d=4`, `R_coh<=C n'^3` gives `K_leak<=C/n'` (condition (c)/report with fibre factor `alpha_D`), **not** the M2 target `O(1/n'^2)`; the weighted target `(W)` is the direct M2 . This confirms the gateway-13 framing: `R_coh<=C n'^3` is a sharp **sufficient weakening**, not equivalent to M2; actual Wilson `(C2)` at `n'^2` is false (exact product Gaussian `m=2` and Wilson `V_2` of earlier working reports).

**Quantifier audit.** The target must specify: (i) all coarse gauge-invariant `g` (not bounded chaos degree); (ii) bounded/fixed aspect `L/n'` or legal-torus constants (report: literal `L`-uniform version is false even at product Gaussian/products; the Cor. 102 tower is bounded aspect); (iii) constant `C` may depend on dimension/measure class (`C>=1` product Gaussian in `d=4`; `C>=2` 2D `Z_2` gauge testbed); (iv) `R_coh` ratio vs the synthesis norm `||S||` (distinct; §4). Any claim `C=1` for actual Wilson all orders is `OPEN`; `C` unspecified is the only currently safe form.

---

## 2. Product-Gaussian exact all-chaos analysis

### 2.1 Single path (`PROVED`)

Take one coarse path with fine variables `phi_0,phi_1` iid `N(0,1)`, `c=(phi_0+phi_1)/sqrt(2)`, `d=(phi_1-phi_0)/sqrt(2)`. Let `H_m` be probabilists' Hermite. Writing `Q_m(x)=2^{m/2}H_m(x/\sqrt2)` (integer polynomial), the conditional projections give
\[
w_+^{(m)}=\frac{Q_m(c-d)-H_m(c)}{2^m},\qquad
w_-^{(m)}=\frac{Q_m(c+d)-H_m(c)}{2^m}.
\tag{2.1}
\]
Equivalently in Fock form, `w_\pm^{(m)}=2^{-m/2}u_\pm^{\otimes m}-2^{-m}c^{\otimes m}` with `u_\pm=(c\pm d)/\sqrt2`. Exact Gaussian Wick moments (`single_path_hermite.py`, `checks.py §A`; checked `m<=20`) give
\[
\|w_\pm^{(m)}\|^2=m!\bigl(2^{-m}-4^{-m}\bigr),\qquad
\langle w_+^{(m)},w_-^{(m)}\rangle=-m!\,4^{-m},
\tag{2.2}
\]
\[
\|w_+^{(m)}+w_-^{(m)}\|^2=2m!\,2^{-m}\bigl(1-2^{1-m}\bigr).
\tag{2.3}
\]
In `d=4`, cubes cutting the path: `n'^3` of sign `+`, `n'^3` of sign `-` (exact enumeration `candidate_cubes`: `2n'^3` total for `n'=2,4,6,8`; `checks.py §A,C`). Therefore
\[
R_{\rm coh}(H_m(c_e))
=\frac{(n'^3)^2\|w_+^{(m)}+w_-^{(m)}\|^2}{2n'^3\|w_+^{(m)}\|^2}
=c_m n'^3,\qquad c_m=\frac{2^m-2}{2^m-1}.
\tag{2.4}
\]
Values: `m=1:0`, `m=2:2/3`, `m=3:6/7`, `m=4:14/15`, `m=5:30/31`, `m=10:1022/1023`, `m=20:1048574/1048575`. `c_m` strictly increases to `1`. Thus the sharp single-path all-chaos constant is `1` (supremum; every finite `m` has `c_m<1`). `m=3` alone already exceeds the second-chaos coefficient `2/3`; truncating at `m<=2` or `m<=4` underestimates the all-chaos constant (`0.9333` at `m=4` vs `1`).

### 2.2 Multi-path diagonalization in the full space (`PROVED`)

Let `K` be the one-particle Gaussian Hilbert space with orthonormal basis `{c_e,d_e}_e` over coarse paths, `K_c=span{c_e}`, `q_c` projection onto `K_c`, `p_x` projection onto fine exterior link space of cube `x`. In the symmetric Fock space, `Q=\Gamma(q_c)`, `P'_x=\Gamma(p_x)`, and on the degree-`m` chaos `J v = v` for `v\in Sym^m K_c`. For a multi-index `alpha=(alpha_e)` with total degree `m`, `v_alpha=prod_e h_{alpha_e}(c_e)` (`h_k=H_k/\sqrt{k!}`) is a unit vector and an eigenvector of `D_x=\Gamma(q_c p_x)|_{Sym^m K_c}`:
\[
D_x v_\alpha=\lambda_x(\alpha)v_\alpha,\qquad
\lambda_x(\alpha)=\begin{cases}2^{-k_x(\alpha)},&\text{no support path interior to }x,\\0,&\text{otherwise,}\end{cases}
\quad k_x(\alpha)=\sum_{e\in C(x)}\alpha_e.
\tag{2.5}
\]
Hence
\[
\|w_x(v_\alpha)\|^2=\lambda_x-\lambda_x^2=:b_x(\alpha),\qquad
B_\alpha=\sum_x b_x(\alpha).
\tag{2.6}
\]
For two cubes `x,x'`, one-particle matrix elements are diagonal in `c_e`: `g_e=<p_x c_e,p_{x'} c_e>` equals `1` (both outside), `1/2` (one cut, one outside), `1/2` (both cut same sign), `0` (both cut opposite signs); `h_e=<D_x c_e,D_{x'} c_e>` equals `1,1/2,1/4` respectively (and 0 if interior). Gaussian factorization gives
\[
\langle w_x(v_\alpha),w_{x'}(v_\alpha)\rangle
=\prod_e g_e^{\alpha_e}-\prod_e h_e^{\alpha_e}=:G_\alpha(x,x'),
\tag{2.7}
\]
\[
A_\alpha=\sum_{x,x'}G_\alpha(x,x'),\qquad
R_{\rm coh}(v)=\frac{\sum_\alpha |v_\alpha|^2 A_\alpha}
{\sum_\alpha |v_\alpha|^2 B_\alpha}\le\max_\alpha\frac{A_\alpha}{B_\alpha}.
\tag{2.8}
\]
So the product-Gaussian full-space supremum is exactly the supremum over monomials `alpha` of `A_alpha/B_alpha`; no cross-chaos cancellation exists. Cubes with identical status pattern `(O/C+,C-/I)` on the support can be grouped with their integer counts (used in `product_gaussian_Rcoh_nd.py` for exact Fractions).

### 2.3 Exact 4D evaluations and sharp saturation (`PROVED` for listed monomials; all-`alpha` `OPEN`)

`search_nd.py` evaluates exact class sums for supports within a few cells at `n'=2,4,6`:
- single path `m=1..6`: `R_coh/n'^3 = 0, 2/3, 6/7, 14/15, 30/31, 62/63` exactly (matches (2.4));
- adjacent longitudinal pair `e=((0,0,0,0),0)`, `f=((1,0,0,0),0)`, `m_e=m_f=1`: for `n'=4,6`,
  \[
  R_{\rm coh}=n'^3\quad\text{exactly}
  \]
  (`n'=4`: valid classes `(C+,O)` count `64=n'^3` and `(O,C-)` count `64=n'^3`; `B=32`, `A=2048`, `R=64=n'^3`; `n'=6`: `R=216=n'^3`). For `n'=2` both opposite-sign cuts occur simultaneously and the pair gives `R=0` (no saturation at minimal `n'`).
- other tested supports (longitudinal separation `2,3`, transverse offsets, perpendicular pairs, runs `0,1,2`, `0,1,2,3`, square plaquettes, multiplicities `(1,2),(2,1),(2,2),(1,3)`) all have `R_coh <= n'^3`; best ratios printed in `checks.py §B` (all `<=1`; none exceeds `n'^3`).
- 1D exact-basis generalized eigen (`product_gaussian_Rcoh_1d.py`, `product_gaussian_1d.log`): `L=4,n'=2` gives `max R_coh = 0, 2/3, 6/7, 14/15` for `m=1..4` (single-path values); `L=8,n'=4` gives `0, 1, 1` for `m=1,2,3` (multi-path attains `1=n'^0`). This independently confirms that multi-path support raises the full-space max from `2/3` to the sharp `1` at `n'=4`.

**Status of all-`g` product-Gaussian bound.** We conjecture `R_coh(g)<=n'^{d-1}` for all `g` in the product-Gaussian full space (equivalently `A_alpha<=n'^{d-1}B_alpha` for every finite multi-index `alpha`). The evidence is exact on the tested family and the mechanism is transparent: every nonempty status class has at most `n'^{d-1}` cubes (a cut fixes one coordinate; other `d-1` coordinates lie in an interval of length `n'`), diagonal classes contribute `c_p^2 b_p <= n'^{d-1} c_p b_p`, and tested positive off-diagonal terms do not overcome this. **A general proof of the off-diagonal combinatorial inequality is `OPEN`.** Even without it, the single-path and adjacent-pair exact formulas establish the sharp constant lower bounds `C>=1` and attainment `C=1`.

---

## 3. Wilson `V_2` audit and `(U)` gap

### 3.1 Exact channel formula (`PROVED` algebra; enumeration `QUOTE`/independently cross-checked report, report)

For one coarse-plaquette source `g=chi_{1/2}(V_{\partial[0,2]^2})`, the order-`beta_W^2` even (`V_2`) channel has four 6-link residual loops with multiplicities `[n'^2(n'-1),n'^2(n'-1),n'^3,n'^3]` (`n'=4`: `[48,48,64,64]`; `n'=6`: `[180,180,216,216]`; `n'=8`: `[448,448,512,512]`, `QUOTE` report `checks.py §B`; report reports the same formula independently). Then
\[
N_2=\frac{1}{256}\sum_i m_i^2=\frac{n'^4(2n'^2-2n'+1)}{128},\qquad
D_2^{\rm len6}=\frac{4n'^3-2n'^2}{256}=\frac{n'^2(2n'-1)}{128},
\]
\[
R_{\rm coh}^{(2)}=\frac{N_2}{D_2^{\rm len6}}
=\frac{n'^2(2n'^2-2n'+1)}{2n'-1}
=n'^3-\frac12n'^2+\frac14n'+\frac18+\frac{1}{8(2n'-1)}.
\tag{3.1}
\]
Exact Fraction checks for `n'=4,6,8,16,64,256,4096` (`checks.py §D`) confirm formula, expansion, `<n'^3`, and `R_coh^{(2)}/n'^3>0.999` at `n'=4096`. Leakage energy: `||C^*g||^2=N_2/n'^8=(2n'^2-2n'+1)/(128n'^4) ~ 1/(64n'^2)`, compatible with M2 (`QUOTE`/checked). The subleading non-len6 pairs `O(n'^2)` are `o(n'^3)` in `D_2` (report enumeration `240,500,856` for `n'=2,3,4`).

**Note on exponent:** `R_coh^{(2)}` has coefficient `1` asymptotically from below (`n'^3 - n'^2/2+...`), matching single-path product-Gaussian `c_m\to1` from below; the exact adjacent-pair product-Gaussian attains `n'^3` outright. Thus `R_coh<=C n'^3` is a sharp exponent statement at `C=1` for both leading testbeds (but actual Wilson all-order `C=1` is `OPEN`).

### 3.2 Nonperturbative status (`PROOF SKETCH WITH GAPS`)

Upgrading `R_coh^{(2)}~n'^3` to fixed-small-`beta_W` actual SU(2) Wilson remains conditional on a uniform strong-coupling tail. report names `(U)`:
\[
\sum_x\|w_x^{(k)}(g)\|^2\le C^k n'^3,\qquad
\Big\|\sum_x w_x^{(k)}(g)\Big\|^2\le C^k n'^6
\qquad\text{all }k,\ n',L.
\tag{U}
\]
### 3.3 Red-team finding: `(U)` is too weak (`PROVED` counterexample to the inference)

Even if `(U)` holds, `k=1` numerator is only bounded by `C n'^6` (actual `N_1~7n'^4/4`) and `k>=3` numerators only by `(C)^k n'^6`; at `beta<1/(2C)` the upper bounds do not make `k=2` unique leading at `n'^6`:
- for `C=10, beta=1/40<1/(2C)`: `beta^2 C n'^6 = (1/160)n'^6` exceeds `beta^4 C^2 n'^6 = (1/25600)n'^6` (`checks.py §E` PASS);
- the `k>=3` upper tail `sum_{k>=3}(beta C)^k = (beta C)^3/(1-beta C) = 1/48` at `C=10,beta=1/40` exceeds the claimed `k=2` leading coefficient `beta^4/64 = 1/163840000` by a huge factor.

So `(U)` supplies at most an `O(n'^3)` **upper** bound through `k=1`, not the asymptotic `R_coh ~ n'^3` with coefficient from `k=2`. **Repair:** require the sharper numerator bounds `N_1=||sum_x w_x^{(1)}(g)||^2 <= C_1 n'^4` (actual earlier working reports `N_1=7n^4+2n^2~ (7/16)n'^4`), `N_{>=3} <= o(beta^4 n'^6)` (e.g. `sum_{k>=3} ||sum_x w_x^{(k)}||^2 <= A beta^6 n'^6` uniformly for small `beta`), plus denominator `D_{>=3}=o(beta^4 n'^3)` and a lower bound preserving `D_2^{len6}=n'^3/64+O(n'^2)`. With these, `(U)` would yield full Wilson `R_coh~n'^3`; without them, nonperturbative Wilson stays `PROOF SKETCH WITH GAPS`/`OPEN`.

---

## 4. Seam orthogonality and common-mode hypotheses: what they do and do not prove

1. **Exact seam geometry and `R_w` (`PROVED`, with erratum).** `candidate_cubes` and `status_of_path` give `2n'^3` cut cubes per coarse path (`n'^3` each sign) for `n'=2,4,6,8`; `|C|=n'^3/2`, `|T|=n'^4/4`, seam fraction `2/n'` (`QUOTE` report/157/159/160; rechecked single-path counts). For an offset class `w`, disjoint-boundary orthogonality of the seam synthesis maps yields `||S_w||<=R_w=(n'-1)^4-(n'-2)^4` (report Lemma 1.1, `PROVED` abstract Schur). Correct polynomial (0.3): `R_w=4n'^3-18n'^2+28n'-15`; at `n'=2,4,6,8`: `1,65,369,1105`. Summing 16 offsets: `16R_w<=64n'^3`, checked. **Erratum:** report (1.4) printed `4n'^3-6n'^2+4n'-1` (which is `n'^4-(n'-1)^4`); correct is (0.3). Constraint `16R_w<=64n'^3` and all values `65,369,1105` survive.
2. **`R_coh` vs synthesis `||S||`.** report §2.3's asymmetric-fibre family computes `Ray(s,n)=<F_0,SF_0>/||F_0||^2=D(F_0)/||F_0||^2 ~ c_s n^4` (and report/159 common-mode families similarly show `||S_w||>=const n'^4`). These are bounds on the **denominator normalized by `||g||^2`**, not on `R_coh=||sum_x w_x(g)||^2/D(g)`. Since `||S||=sup_g D(g)/||g||^2` (`QUOTE`/definition match), these examples show translation covariance + exact seam incidence + reflection positivity + bounded covariance do not imply `||S||<=C n'^3`; they do **not** refute `R_coh<=C n'^3`. For `g=F_0` linear in that family, `R_coh` could be smaller (`OPEN`; not computed here), and in product Gaussian `R_coh` remains `<=n'^3` on our exact checks. Thus Opening 13's `R_coh<=C n'^3` is strictly weaker/orthogonal to the seam-orthogonality obstruction for `(BL)`.
3. **Common-mode elimination.** report/157 show the `n'^4` mode requires the coarse-fibre cross-covariance (`Cov(c,d)=-s/(2M)J_M !=0`) or a shared global latent `Z`; at `β=0` (independent fibre) the linear-chaos operator norm is `n'^3` (report; report Lemma 2.1 channel-frame: `||S_w||<=c_0 n^3`, sum `<=2c_0 n'^3`). report's abstract common vector `e_0\in\cap_xH_x` likewise is forbidden by product-Haar ANOVA (each coarse path is interior to some cube) but whether actual Wilson innovation spaces have such a mode is `OPEN`. For `R_coh`, product-Gaussian exact diagonalization shows absence of a common mode yields per-monomial diagonal Gram and no `n'^4`; a seam-orthogonality-free proof of `R_coh<=C n'^3` for actual Wilson would still need to exclude coherent common modes at `β_W≠0` or prove weighted/cut-channel factorization (report Lemma 2.1, `PROVED-CONDITIONAL` for Wilson).
4. **Practical hypothesis ledger.**
   - Product Gaussian all-`g`: per-monomial diagonalization `PROVED`; all-`alpha` bound `A_alpha<=n'^3 B_alpha` `OPEN`; exact `C>=1` attained.
   - Actual Wilson `V_2`: leading order `PROVED` (from quoted counts); all-order `R_coh<=C n'^3` `OPEN`; `(U)` repair required; `n'^4` seam obstruction belongs to `||S||`, not this ratio.
   - Common-mode absence: `PROVED` for product Gaussian/no shared mode; `OPEN` for actual Wilson; sufficient channel-frame hypothesis `PROVED` abstractly (an earlier working report Lemma 2.1) and `OPEN` for Wilson.

---

## 5. Reproducibility and files

All pure Python 3 stdlib; all writes in `the working archive`; no imports of sibling code except our own modules.

| File | Content / status |
|---|---|
| `REPORT.md` | this red-team report |
| `checks.py` -> `checks.log` | consolidated exact checks, **162 PASS / 0 FAIL** (single-path Hermite `m<=10`, exact 4D monomial enumerations `n'=2,4,6`, seam counts `n'=2..8`, `R_w` erratum, Wilson `V_2` formula/expansion/leak energy, `(U)` insufficiency rational examples, weighted `K_leak` identities) |
| `single_path_hermite.py` | exact Fraction Wick polynomial algebra for `H_m`, reproduces `c_m` `m<=20`; `PROVED` formula (2.4) |
| `product_gaussian_Rcoh_1d.py` -> `product_gaussian_1d.log` | independent 1D full-space truncated-Hermite generalized eigen (exact basis, float eigensolve) at `L=4,n'=2,m<=4` and `L=8,n'=4,m<=3`; reproduces `c_m` and multi-path saturation `1.0` |
| `product_gaussian_Rcoh_nd.py`, `search_nd.py` | exact 4D class-compressed monomial `R_coh` (Fractions), single-path formula `m<=8`, adjacent longitudinal pair `R=n'^3` at `n'=4,6`, tested families all `<=n'^3` |
| `test_comp.py` | tiny temporary sanity script (not part of claims) |

**External context (credit, no 4D transfer assumed).** report survey: Piazza-Shen arXiv:2610.35286 (2D SU(N) LSI two-scale, `CLAIMED`), Francescato 3D SU(2) transfer/purity bootstrap (Hexagon 2612.00919v3/2612.03348v2, `CLAIMED`/AI-generated, not 4D), an external public claim October package `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0, existence no gap), Shoal issues #8/#11 (verification only), Alpöge-Sussman (cite only, unlicensed). These do not supply a 4D all-`g` `R_coh<=C n'^3` proof; we assume no transfer.

---

## 6. Open problems / blockers

1. **All-`alpha` product-Gaussian inequality (`OPEN`).** Prove `A_alpha<=n'^3 B_alpha` for every multi-index `alpha` in `d=4` (or find a tested support exceeding `n'^3`). Reduction (2.7)-(2.8) makes this a finite combinatorial class inequality (`c_p<=n'^3` per class; off-diagonal `G_alpha` signed).
2. **Actual Wilson all-order `R_coh<=C n'^3` (`OPEN`).** Needs repaired strong-coupling remainder (replace `(U)`) or nonperturbative weighted/cut-channel estimate; current best is leading `V_2` (3.1) and abstract weighted criterion `(W)`.
3. **`R_coh` of report asymmetric-fibre family (`OPEN`).** Compute `||sum_x w_x(F_0)||^2/D(F_0)` to confirm it is not an `R_coh` obstruction; our structural audit says it only refutes `||S||<=C n'^3`.
4. **Actual Wilson common-mode exclusion (`OPEN`).** Whether `D_x` innovation spaces admit a coherent vector at `β_W≠0`; product Gaussian/ANOVA has none.
5. **Constant `C` in actual Wilson (`OPEN`).** Product Gaussian and leading Wilson `V_2` both approach/attain `C=1`; 2D `Z_2` gauge requires `C>=2`; no proof fixes a universal `C`.

---

## 7. Public submission

Prepared via `the release process/submit_public.py --wave report --slot report` with this report to `research/report.md`; the public repository itself untouched.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
