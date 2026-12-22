# Seam Gram weighted bound and asymmetric-fibre seam-dominant family

**Labels:** `QUOTE`, `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `CONJECTURE`, `OPEN`.

---

## 0. Verdict at a glance

1. **Weighted cross-seam Gram reduction - `PROVED` (abstract Schur lemma + exact overlap counts).** For one offset class \(w\), if the seam synthesis maps \(A_{w,y}:\dot H_{2y-w}\to L^2(\mu^c)\) satisfy \(\|A_{w,y}\|\le1\) and the **disjoint-boundary orthogonality** \(\langle A_{w,y}h_y,A_{w,y'}h_{y'}\rangle=0\) whenever \(C_w(y)\cap C_w(y')=\varnothing\), then
   \[
   \|S_w\|=\Big\|\sum_{y\in\Lambda_L}A_{w,y}A_{w,y}^*\Big\|
   \le R_w(n):=\#\{z\in\Lambda_L:C_w(0)\cap C_w(z)\ne\varnothing\}
   =(2n-1)^4-(2n-2)^4.
   \tag{0.1}
   \]
   Summing the 16 offsets gives the explicit target bound
   \[
   \|S\|\le 16R_w(n)=16\bigl((n'-1)^4-(n'-2)^4\bigr)\le 64\,n'^3\qquad(n'=2n\ge2).
   \tag{0.2}
   \]
   Thus the \(O(n'^3)\) cross-seam bound is proved **conditionally on boundary-support orthogonality / summable overlap-localized Gram decay**, with a fully explicit row-sum constant \(R_w=(n'-1)^4-(n'-2)^4\). In the stronger first-chaos *coordinate-supported* class \(D_x=P_{C(x)}D_xP_{C(x)}\), \(0\le D_x\le I\), the exact covering multiplicity \(n^3\) per offset path gives the stronger **\(L\)-uniform** bound \(\|S_w\|\le n^3\), hence \(\|S\|\le 16n^3=2n'^3\) (`PROVED`, checked exhaustively for \(n=2,3\)): `src/checks.py` §§1-2.

2. **Seam-dominant asymmetric-fibre family - `COUNTEREXAMPLE` to any proof using only translation + exact seam geometry + reflection positivity + bounded covariance, on the *standard* torus \(L=2n+4\).** Take the additive straight-path block-average Gaussian with two fine path links \(U_e^+,U_e^-\) per coarse path \(e\) (\(M=4L^4\) paths), independent covariance blocks
   \[
   C_+=I_M+\frac{2-s}{M}J_M,\qquad C_-=I_M+\frac{2+s}{M}J_M,\qquad
   c_e=\frac{U_e^++U_e^-}{2},\qquad 0\le s\le2.
   \tag{0.3}
   \]
   For \(0<s<2\): all covariances are strictly positive definite with uniformly bounded spectrum (\(1\preceq C_\pm\preceq 5\)), the fine and coarse Gaussian laws are reflection positive under a fixed-point-free torus reflection, and the **coarse law**
   \[
   C_c=\tfrac14(C_++C_-)=\tfrac12 I_M+\tfrac1M J_M
   \tag{0.4}
   \]
   is **independent of \(s\)**. The cube/seam geometry, offsets and counts are exactly report's. Nevertheless, for the coarse sum \(F_0=\sum_e c_e\),
   \[
   \frac{\langle F_0,S F_0\rangle}{\|F_0\|^2}
   =\text{Ray}(s,n)=\frac{2B(s)}{3}\,n^4+O(n^3),\qquad
   B(s)=\frac{960\,s^2}{23(46-15s)(46+15s)}.
   \tag{0.5}
   \]
   Hence \(B(0)=0\) but \(B(s)>0\) for every \(0<|s|\le2\), so for every fixed \(s\in(0,2]\):
   \[
   \|S\|\ge \text{Ray}(s,n)\gtrsim c_s\,n^4,
   \qquad \frac{\|S\|}{n'^3}\gtrsim \frac{c_s}{8}\,n\to\infty .
   \tag{0.6}
   \]
   The family has a uniform covariance bound, reflection positivity, translation covariance and the exact \(16\)-offset seam incidence structure, yet violates `(BL)` at exponent \(n'^3\) with a full power of \(n'\) (not merely a constant or \(\log\)). The mechanism is a **long-range coarse-fibre coupling** \(\mathrm{Cov}(c,d)=-\frac{s}{2M}J_M\) (\(d=(U^+-U^-)/2\)); boundary incidence counts alone do not see it. At \(s=0\) the fibre is independent of the coarse field, the leading \(n^4\) term cancels exactly (\(B(0)=0\)), and the same family is \(O(n'^3)\). Exact rational checks for the conditional-covariance formula and finite-torus values are in `src/checks.py` §§4-5; asymptotic table in §3 below.

3. **Erratum to `SEAM_TERMS.md` §5.2 (`PROVED`, exact arithmetic).** For the additive iid straight-path Gaussian on linear chaos, eq. (5.6) of `SEAM_TERMS.md` gives
   \[
   \langle F,S_{\rm lin}F\rangle=\frac{n'^3}{2}\|h\|^2,\qquad
   \|F\|_{\mu^c}^2=\operatorname{Var}(c)\|h\|^2=\frac12\|h\|^2,
   \]
   so the operator norm is
   \[
   \boxed{\ \|S_{\rm lin}\|_{\mu^c}=n'^3,\qquad C_\partial^{\rm lin}=1,\qquad
   \|S_{w,\rm lin}\|=\frac{n^3}{2}=\frac{n'^3}{16}\quad(\text{each offset }w),\ }
   \tag{0.7}
   \]
   **not** \(n'^3/2\) and \(C_\partial=1/2\) as stated in `SEAM_TERMS` eq. (5.7). The ratio \(\varepsilon_X^{\rm lin}=1/n'\) and every p=1 consequence are unchanged (`src/checks.py` §3).

4. **Scope (no Wilson claim).** No proof or refutation of actual 4D SU(2) Wilson `(BL)`, of the weighted Gram bound (5.2) of `SEAM_TERMS`, or of weak-coupling H2 is obtained. The family (0.3) is a non-finite-range Gaussian block-average testbed, not Wilson. What is proved is that the requested \(O(n'^3)\) bound **cannot follow from the seam/offset incidence geometry, translation covariance, reflection positivity and bounded covariance alone**: a genuine locality/orthogonality or decay estimate on the cross-seam Gram (or exclusion of a global coarse-fibre mode) is indispensable. This is consistent with `BL_BOUND`, `BL_GSIGMA`, `BL_BCK`, `BL_WILSON`, and strengthens the abstract side of `SEAM_TERMS` §5.1.

---

## 1. Weighted cross-seam Gram framework (`PROVED`)

### 1.1 Notation (quoted from `SEAM_TERMS`, report)

Fine torus side \(2L\), coarse torus \(\Lambda_L\), \(b=2\), \(n'=2n\). For \(x\in\Lambda_{2L}\) write \(x=2y-w\) with \(y\in\Lambda_L\), \(w\in\{0,1\}^4\) (16 offset classes). Let
\[
T(x)=\{e:\pi(e)\cap V'_x\ne\varnothing\},\quad
C(x)=\{e\in T(x):|\pi(e)\cap V'_x|=1\},\quad
I(x)=T(x)\setminus C(x),
\]
with exact per-cube counts \(|T|=4n^4=n'^4/4\), \(|C|=4n^3=n'^3/2\), \(|I|=4n^3(n-1)\) (`QUOTE` report (0.2)); for a fixed coarse path \(e\) and fixed offset \(w\), \(\#\{y:e\in T_w(y)\}=n^4\), \(\#\{y:e\in C_w(y)\}=n^3\) (`QUOTE` report (3.1)). Write \(D_x=M_x-P_T=A_xA_x^*\), \(S_w=\sum_y D_{2y-w}\), \(S=\sum_w S_w=\sum_x D_x\). Then
\[
\|S_w\|=\|A_w\|^2=\sup_{\{h_y\in\dot H_{2y-w}\}}
\frac{\|Q\sum_y h_y\|^2}{\sum_y\|h_y\|^2}
\tag{1.1}
\]
(`QUOTE` report (0.6),(4.14)).

### 1.2 Abstract weighted Gram lemma (`PROVED`)

**Lemma 1.1 (overlap-localized Gram bound).** Fix \(w\), and for each \(y\in\Lambda_L\) let \(A_y:K_y\to H\) be bounded with \(\|A_y\|\le1\). Let \(B(y)\subset E\) be a finite set. Assume
\[
B(y)\cap B(y')=\varnothing\quad\Longrightarrow\quad
\operatorname{ran}A_y\perp\operatorname{ran}A_{y'}\quad\text{in }H .
\tag{1.2}
\]
Then
\[
\Big\|\sum_{y\in\Lambda_L}A_yA_y^*\Big\|
\le R_B:=\max_{y\in\Lambda_L}\#\{y'\in\Lambda_L:B(y)\cap B(y')\ne\varnothing\}.
\tag{1.3}
\]

*Proof.* For finite sums \(A_yh_y\),
\[
\Big\|\sum_y A_yh_y\Big\|^2
=\sum_{y,y':\,B(y)\cap B(y')\ne\varnothing}
\langle A_yh_y,A_{y'}h_{y'}\rangle
\le \sum_{y,y':\,B(y)\cap B(y')\ne\varnothing}\|h_y\|\,\|h_{y'}\|
\le R_B\sum_y\|h_y\|^2,
\]
using \(\|A_yh_y\|\le\|h_y\|\), Cauchy-Schwarz over \(y'\), and the definition of \(R_B\). Taking the supremum gives (1.3). ∎

**Corollary 1.2 (exact cut-overlap weight).** If \(B(y)=C_w(y)\) (cut coarse paths), then
\[
R_w(n)=(2n-1)^4-(2n-2)^4=(n'-1)^4-(n'-2)^4
=4n'^3-6n'^2+4n'-1.
\tag{1.4}
\]
Consequently (1.2) for all 16 offsets gives \(\|S\|\le16R_w(n)\le64\,n'^3\) for \(n'\ge2\).

*Proof of (1.4).* For the same offset \(w\), the active face in direction \(\mu\) is fixed by \(w_\mu\). Cube \(y\) cuts in direction \(\mu\) the paths at longitudinal coarse coordinate \(y_\mu+n-1\) (if \(w_\mu=0\)) or \(y_\mu-1\) (if \(w_\mu=1\)), with the other three coordinates independently in \(\{y_\nu,\dots,y_\nu+n-1\}\) (`QUOTE` report §3.1; re-derived and checked in `src/checks.py` §1). The cut sets \(C_w(y)\) and \(C_w(y+z)\) share a \(\mu\)-path iff \(z_\mu=0\) and \(|z_\nu|\le n-1\) for \(\nu\ne\mu\) (mod \(L\), with \(L\ge2n\); no wrap ambiguity on standard tori \(L=2n+4\)). The union over \(\mu=0,\dots,3\) of these sets has, by inclusion-exclusion,
\[
\sum_{k=1}^4(-1)^{k+1}\binom4k(2n-1)^{4-k}
=(2n-1)^4-(2n-2)^4 .
\]
(Equivalently, it is the shell \(\{(2n-1)^4-(2n-2)^4\}\).) Exhaustive enumeration for \(n=2,3\) gives \(65\) and \(369\) overlapping translates including \(z=0\), matching (1.4) (`src/checks.py` §1). ∎

**Remark 1.3 (comparison of constants).** The per-offset overlap constant \(R_w\approx4n'^3\) is weaker by a constant \(32\) than the pointwise path covering multiplicity \(n^3=n'^3/8\) used in §1.3; both are \(O(n'^3)\) and both require a genuine orthogonality/localization input. The weight \(1_{C(y)\cap C(y')\ne\varnothing}\) is not the normalized overlap fraction \(|C(y)\cap C(y')|/|C|\): the latter has total mass \(n^3\) but fails as a Schur weight for arbitrary \(h_y\) supported on the shared paths. The correct combinatorial weight in the abstract lemma is the **indicator weight** with row sum \(R_w\) (or exponentially weighted versions with summable decay).

**Remark 1.4 (where (1.2) comes from for Wilson - `QUOTE`/`PROOF SKETCH WITH GAPS`).** For finite-range Wilson, `SEAM_TERMS` (4.20) shows \(D_xg\in L^2(\sigma(c_{E\setminus T(x)}\cup c_{B(x)}))\cap\ker P_T\) for a boundary collar \(B(x)\) of size \(O(n'^3)\). Replacing \(C_w(y)\) by a collar \(B(y)\) of fixed width \(r\) changes the overlap neighbor count only by \((2n+2r+O(1))^4\)-type arithmetic, still \(O(n'^3)\), with a larger explicit constant. **However**, disjointness of link sets does not imply orthogonality in \(L^2(\mu^c)\) unless the boundary innovations are conditionally orthogonal (product/ANOVA coarse law, or an exponential coupling/decay bound makes cross terms summable). Proving that decay for actual Wilson at \(\beta_W\ne0\) is exactly the missing step, and §2 shows it cannot be omitted.

### 1.3 Coordinate-supported first-chaos class: \(L\)-uniform \(2n'^3\) bound (`PROVED`)

Suppose the coarse first-chaos Hilbert space is identified with coordinates \((h_e)_{e\in E}\) with diagonal/orthogonal basis (e.g. iid coarse link variables), and for every cube \(x\) in offset \(w\),
\[
D_x=P_{C(x)}D_xP_{C(x)},\qquad 0\le D_x\le I,\qquad P_{C(x)}\text{ coordinate projection}.
\tag{1.5}
\]
Then for every \(h\in\ell^2(E)\),
\[
\langle h,\sum_{x\in w}D_xh\rangle
=\sum_{x\in w}\langle h_{C(x)},D_xh_{C(x)}\rangle
\le\sum_{x\in w}\|h_{C(x)}\|^2
=\sum_{e\in E}|h_e|^2\,\#\{x\in w:e\in C(x)\}
=n^3\|h\|^2,
\tag{1.6}
\]
since \(\#\{x\in w:e\in C(x)\}=n^3\) for every path \(e\) (`QUOTE` report (3.1); rechecked in `src/checks.py` §2). Hence \(\|S_w\|\le n^3\) and
\[
\|S\|=\Big\|\sum_{w}S_w\Big\|\le 16n^3=2\,n'^3 ,
\tag{1.7}
\]
**uniformly in the torus side \(L\)** (no aspect-ratio constant). This applies, for example, to the iid additive straight-path Gaussian first chaos where \(D_x\) is supported on cut-link blocks, and shows why coordinate-support seam leakage cannot produce an \(n'^4\) counterexample.

### 1.4 Fourier-compression form (`PROVED`)

Since \(S_w\) commutes with coarse translations \(\tau_z\), decompose \(L^2(\mu^c)=\widehat\oplus_{\chi}\mathcal H_\chi\) by characters \(\chi\) of \(\Lambda_L\). For \(v\in\mathcal H_\chi\), \(\tau_z v=\chi(z)v\) and
\[
S_w v=\sum_{y\in\Lambda_L}\tau_yD_{-w}\tau_y^{-1}v
=L^4\,P_\chi D_{-w}P_\chi v,\qquad
\boxed{\ \|S_w\|=L^4\sup_\chi\|P_\chi D_{-w}P_\chi\|.\ }
\tag{1.8}
\]
Thus the target \(\|S_w\|\lesssim n'^3\) is exactly a **uniform-in-momentum \(O(n'^3/L^4)\) compression bound** on the single-cube leakage \(D_{-w}\). On the standard torus \(L=2n+4\) one has \(L^4\asymp16n^4=n'^4\), so the target requires \(\sup_\chi\|P_\chi D_{-w}P_\chi\|\lesssim C/n'\): every momentum sector, including the zero-momentum (global) sector, must be suppressed by one power of \(n'\). The model of §2 violates exactly this compression bound in the translation-invariant sector.

---

## 2. Asymmetric-fibre seam-dominant family (`COUNTEREXAMPLE`; exact algebra `PROVED`)

### 2.1 Definition

Take the standard coarse torus \(\Lambda_L\), \(L=2n+4\), with \(M=4L^4\) coarse straight paths (oriented coarse links). Introduce independent Gaussian vectors \(U^+,U^-\in\mathbb R^M\) with covariances
\[
C_+=I_M+\frac{2-s}{M}J_M,\qquad
C_-=I_M+\frac{2+s}{M}J_M,\qquad J_M=\mathbf1_M\mathbf1_M^T,\qquad 0\le s\le2,
\tag{2.1}
\]
and define
\[
c_e=\frac{U_e^++U_e^-}{2},\qquad d_e=\frac{U_e^+-U_e^-}{2},\qquad e=1,\dots,M.
\tag{2.2}
\]
This is the additive \(b=2\) straight-path block-average (average of the two fine path halves \(U^\pm\)) on the exact 4D path/cube geometry of report; it is a Gaussian block model, not SU(2) Wilson.

**Positivity, spectra, reflection positivity (`PROVED`).**
- \(C_+=I+\frac{2-s}{M}J\) has eigenvalues \(1\) (multiplicity \(M-1\)) and \(3-s\) (multiplicity 1); \(C_-=I+\frac{2+s}{M}J\) has eigenvalues \(1\) and \(3+s\). For \(0\le s<2\) (and \(s=2\) positive semidefinite with zero off-diagonal plus-block), \(1\preceq C_\pm\preceq5\), so \(1\preceq C_f\preceq5\).
- Coarse covariance:
  \[
  C_c=\tfrac14(C_++C_-)=\tfrac12 I_M+\tfrac1M J_M
  \]
  with eigenvalues \(\tfrac12\) and \(\tfrac32\), independent of \(s\). The cross-covariance between coarse and fibre is
  \[
  \mathrm{Cov}(c,d)=\tfrac14(C_+-C_-)=-\frac{s}{2M}J_M .
  \tag{2.3}
  \]
  Thus \(s=0\) is the **fibre-independent** (coarse-fibre block-diagonal) endpoint; any \(s\ne0\) couples the fibre differences \(d_e\) globally to the coarse field.
- Reflection positivity: take any fixed-point-free torus pairing \(\theta\) of coarse paths (possible since \(L\) is even; e.g. translation by half the box) preserving the \(\pm\) labels. Across the two halves \(A,\theta A\), the cross-covariance is the block matrix \(\operatorname{diag}\bigl(\frac{2-s}{M}J_{|A|},\frac{2+s}{M}J_{|A|}\bigr)\succeq0\) for \(0\le s\le2\). Hence the fine Gaussian measure is reflection positive in the same exact sense as `BL_BOUND` (2.2), and so is the coarse marginal \(C_c\) (cross block \(\frac1M J\succeq0\)). All off-diagonal entries of \(C_\pm\) are nonnegative for \(0\le s\le2\).
- The model is invariant under coarse translations/permutations of paths; the seam geometry is the exact one of §1 (16 offsets \(w\), cube sets \(T,C,I\), active-face sign selection).

### 2.2 Exact conditional covariance and single-cube quadratic form (`PROVED`)

For a linear coarse function \(F_h=\sum_e h_ec_e\), write \(h_T=(h_e)_{e\in T(x)}\). Because the law is Gaussian,
\[
\langle F_h,D_xF_h\rangle_{\mu^c}
=h_T^T\Bigl[(C_c)_{\mathrm{res},T}-(C_f)_{\mathrm{res}\to c_T}\Bigr]h_T=:h_T^TR_w h_T,
\tag{2.4}
\]
where \((C_c)_{\mathrm{res},T}\) is the conditional covariance of \(c_T\) given \(c_{E\setminus T}\), and \((C_f)_{\mathrm{res}\to c_T}\) is the conditional residual covariance of \(c_T\) given all fine links outside \(V'_x\) (the exact Gaussian analogue of `BL_BOUND` (2.7)-(2.8), with the straight-path cube geometry).

Let \(T=|T(x)|=4n^4\), \(C=|C(x)|=4n^3\), \(I=|I(x)|=4n^3(n-1)\). Fix an offset \(w\); let \(k=4-|w|=\#\{\mu:w_\mu=0\}\) be the number of directions whose active face puts the \(+\)-link inside the cube. Then the numbers of paths whose sign-\(\pm\) link is inside the cube are
\[
n_+=I+k\,n^3,\qquad n_-=I+(4-k)\,n^3,\qquad n_++n_-=2T-C .
\tag{2.5}
\]
For sign \(\sigma\in\{+,-\}\), the inside links of that sign are observed in the complement of size \(M-n_\sigma\); conditioning the rank-one covariance \(C_\pm\) on those outside links leaves residual rank-one coefficient
\[
\beta_\pm=\frac{b_\pm}{1+b_\pm(M-n_\pm)},\qquad
b_+=\frac{2-s}{M},\quad b_-=\frac{2+s}{M}.
\tag{2.6}
\]
Map the inside residual to \(c_T\): each interior path contributes \((U^++U^-)/2\), each cut path contributes only its inside half-link \(U^\pm/2\). This gives
\[
R_w=\frac14\operatorname{diag}(\mathbf1_{e\in C})
+b_{cR}\,\mathbf1_T\mathbf1_T^T
-\beta_+v_+v_+^T-\beta_-v_-v_-^T,
\tag{2.7}
\]
where
\[
b_{cR}=\frac{1}{3M-2T},\qquad
v_\pm(e)=\begin{cases}\frac12,&e\in I\ \text{or }(e\in C\text{ with sign }\pm\text{ inside}),\\0,&\text{otherwise},\end{cases}
\]
and \(1_T\) is the indicator of \(T(x)\). For \(h=\mathbf1_T\) (i.e. \(F_0=\sum_{e\in E}c_e\)), (2.7) gives
\[
Q_w:=\mathbf1_T^TR_w\mathbf1_T
=\frac{|C|}{4}+\frac{T^2}{3M-2T}
-\frac{\beta_+}{4}n_+^2-\frac{\beta_-}{4}n_-^2.
\tag{2.8}
\]
The matrix identity (2.7) and quadratic formula (2.8) were checked by exact rational Schur complements and LDL pivots for small instances \((M,T,C,k)=(10,4,2,1),(10,4,2,0),(12,5,3,2)\), \(s=0,1\) (`src/checks.py` §4; all matrix entries match exactly as `Fraction`s, all LDL pivots are \(\ge0\), and \(Q(1_T)\) matches (2.8) exactly).

### 2.3 Summing all cubes and offsets: exact asymptotic (`PROVED`)

All \(L^4\) translates within an offset have the same \(Q_w\). For \(F_0=\sum_{e\in E}c_e\), using \(C_c=\frac12I+\frac1MJ_M\),
\[
\|F_0\|_{\mu^c}^2=\mathbf1^TC_c\mathbf1
=\frac M2+\frac{M^2}{M}=\frac{3M}{2}.
\tag{2.9}
\]
There are \(\binom4k\) offsets with given \(k=4-|w|\). Therefore the Rayleigh quotient of \(F_0\) for the full operator \(S=\sum_{w}S_w\) is
\[
\text{Ray}(s,n):=\frac{\langle F_0,SF_0\rangle}{\|F_0\|^2}
=\frac{L^4}{\frac32M}\sum_{k=0}^4\binom4k Q_{w(k)}
=\frac16\sum_{k=0}^4\binom4k Q_{w(k)}
\quad(\text{since }L^4/M=1/4).
\tag{2.10}
\]
Now \(q:=T/M=4n^4/[4(2n+4)^4]\to1/16\), \(c:=C/M=4n^3/[4(2n+4)^4]\to0\) as \(n\to\infty\). Put
\[
f(s)=\frac{2-s}{1+\frac{15}{16}(2-s)}=\frac{16(2-s)}{46-15s}.
\]
Expanding (2.8) for fixed \(s\), using \(T=Mq\), \(C=Mc\), \(n_\pm=T\mp O(C)\),
\[
Q_w=Mq^2\left[\frac{1}{3-2q}-\frac{f(s)+f(-s)}4\right]+O(Mcq)+O(1),
\]
uniformly in \(k\) at leading order. The bracket at \(q=1/16\) is
\[
B(s)=\frac{8}{23}-\frac{f(s)+f(-s)}4
=\frac{960\,s^2}{23(2116-225s^2)}
=\frac{960\,s^2}{23(46-15s)(46+15s)}.
\tag{2.11}
\]
Since \(\sum_k\binom4k=16\) and \(M q^2=T^2/M=4n^8/L^4=\frac14n^4+O(n^3)\), (2.10) yields
\[
\boxed{\ \text{Ray}(s,n)=\frac{2B(s)}{3}\,n^4+O_s(n^3).\ }
\tag{2.12}
\]
In particular \(B(0)=0\), but \(B(s)>0\) for \(0<|s|\le2\), so \(\|S\|\ge\text{Ray}(s,n)\asymp n^4\) and
\[
\frac{\|S\|}{n'^3}\ge \frac{2B(s)}{3}\frac{n^4}{8n^3}(1+o(1))
=\frac{B(s)}{12}\,n\,(1+o(1))\longrightarrow\infty .
\tag{2.13}
\]
This is a genuine fixed-aspect-ratio (standard torus \(L=2n+4\)) obstruction at the power level: no bound \(\|S\|\le C_\partial n'^3\) with \(C_\partial\) independent of \(n'\) can hold in this class. The failure is already in the zero-momentum sector of the Fourier identity (1.8).

### 2.4 Exact finite cases and asymptotic table

Exact `Fraction` evaluations (`src/checks.py` §5) and double-precision continuation (`src/limits_table.py`):

| \(n\) | \(n'\) | Ray(\(s=0\)) | Ray(\(s=1\)) | Ray(\(s=0\))/\(n'^3\) | Ray(\(s=1\))/\(n'^3\) |
|---:|---:|---:|---:|---:|---:|
| 2 | 4 | 21.42740 | 21.43545 | 0.334803 | 0.334929 |
| 4 | 8 | 173.2864 | 173.8323 | 0.338450 | 0.339516 |
| 8 | 16 | 1411.243 | 1432.205 | 0.344542 | 0.349659 |
| 12 | 24 | 4816.711 | 4963.869 | 0.348431 | 0.359076 |
| 16 | 32 | 11501.88 | 12054.23 | 0.351010 | 0.367866 |
| 32 | 64 | - | - | 0.356012 | 0.400180 |
| 64 | 128 | - | - | 0.359187 | 0.460926 |
| 128 | 256 | - | - | 0.360987 | 0.579731 |
| 256 | 512 | - | - | 0.361946 | 0.815753 |

At \(s=1\) (the canonical strictly-positive, RP endpoint with \(C_+=I+\frac1MJ\) eigen \(\{1,2\}\), \(C_-=I+\frac3MJ\) eigen \(\{1,4\}\), \(C_c=\frac12I+\frac1MJ\) eigen \(\{\frac12,\frac32\}\)), \(B(1)=\frac{960}{43493}\) and the predicted \(n^4\) coefficient is \(\frac{2B(1)}3=0.01471501\ldots\); numerical values at \(n\le256\) are still crossing over from the \(O(n^3)\) diagonal \(|C|/4\) term to the positive \(n^4\) term (explaining the slow approach of Ray/\(n^4\) to \(0.014715\) in `src/family_scaling.py`), while (2.12)-(2.13) proves the eventual linear growth of Ray/\(n'^3\) for every fixed \(s\in(0,2]\). At \(s=0\) the cancellation \(B(0)=0\) leaves Ray\((0,n)/n'^3\to0.363\ldots\) bounded (`NUMERICAL`/exact expansion). At \(s=2\) (where \(C_+\) has no rank-one coupling and \(C_-\) has \(4/M\); the rotated form of a `BL_BOUND`-type covariance) the \(n^4\) coefficient is \(\frac{2B(2)}3=\frac{40}{437}=0.091533\ldots\) and Ray\((2,256)/n'^3=3.187\) already rises clearly (`src/limits_table.py`).

### 2.5 Why \(s=0\) is different, and the exact missing hypothesis

At \(s=0\), \(C_+=C_-=I+\frac2MJ\), hence \(\mathrm{Cov}(c,d)=0\): the fibre \(d\) is independent of the whole coarse field \(c\) (all cross-covariances vanish). Conditioning on the fine exterior outside a cube then supplies no more information about the coarse global mode than conditioning on the coarse exterior; the only extra coarse information comes from the cut half-links, of total seam count \(|C|=4n^3=O(n'^3)\), and the rank-one volume terms cancel in (2.8) to leading order. This is the structural reason why boundary/coordinate-local seam operators obey the \(O(n'^3)\) bounds of §1.

For \(s\ne0\), \(\mathrm{Cov}(c,d)=-\frac{s}{2M}J_M\) makes the outside fibre variables \(d_{E\setminus T(x)}\) carry \(O(1)\)-correlated information about the global coarse mode across all \(M\) paths. The single-cube leakage \(D_x\) then has a rank-one component over the full cube volume \(T(x)\sim M/16\) with coefficient \(\Theta(1/M)\) (not suppressed to the boundary seam \(|C|\sim n^3\)); summing over the \(\Theta(L^4)\) cube translates adds coherently in the zero-momentum sector, producing \(\Theta(n^4)\). This is exactly the global coarse-fibre mechanism of `BL_BOUND`, realized on a straight-path block-average geometry with exact 16-offset seam counts; it demonstrates that **seam incidence arithmetic, translation covariance, RP and bounded spectra are all insufficient** to prove the weighted Gram bound. Any valid Wilson proof of (0.1)/(5.2) must additionally establish locality/decay of the coarse-fibre response so that non-adjacent seam Gram blocks are small (or vanish), as in the depth-decay route of `BL_WILSON`/`BL_COVARIANCE` but now in the seam-synthesis form.

---

## 3. Erratum to `SEAM_TERMS` §5.2 (`PROVED`)

In the additive iid-fibre straight-path Gaussian model of `SEAM_TERMS` §5.2: \(c_e=(X_e^{(0)}+X_e^{(1)})/2\), \(X_e^{(s)}\stackrel{iid}{\sim}N(0,1)\), so \(c_e\stackrel{iid}{\sim}N(0,1/2)\). For \(F_h=\sum_e h_ec_e\):
\[
\langle F_h,D_xF_h\rangle=\frac14\sum_{e\in C(x)}h_e^2,\qquad
\langle F_h,S_{\rm lin}F_h\rangle=\frac14\,(2n'^3)\sum_e h_e^2=\frac{n'^3}{2}\|h\|^2
\]
(the last equality is `SEAM_TERMS` (5.6), correct), while
\[
\|F_h\|_{\mu^c}^2=\operatorname{Var}(c)\sum_e h_e^2=\frac12\|h\|^2.
\]
Therefore
\[
\|S_{\rm lin}\|=\sup_{h\ne0}\frac{\langle F_h,S_{\rm lin}F_h\rangle}{\|F_h\|^2}
=\frac{n'^3/2}{1/2}=n'^3,
\qquad C_\partial^{\rm lin}=1,
\]
and for a single offset class \(w\), each path is cut \(n^3\) times, so
\[
\|S_{w,\rm lin}\|=\frac{n^3/2}{1/2}=\frac{n^3}{2}=\frac{n'^3}{16}.
\]
`SEAM_TERMS` (5.7) states \(\|S_{\rm lin}\|=n'^3/2\) and §5.2 states \(C_\partial=1/2\); both are a factor \(2\) too small, apparently from substituting \(\|h\|^2\) for \(\|F\|^2\) in the final norm step. The p=1 ratio
\[
\varepsilon_X^{\rm lin}=\frac{\langle F_h,S_{\rm lin}F_h\rangle}{\sum_x\|g_x\|^2}
=\frac{n'^3/2}{n'^4/2}=\frac1{n'}
\]
is correct and unchanged; the p=2 counterexample stands. The corrected linear model still satisfies `(BL)` with the target exponent and sharp constant \(C_\partial^{\rm lin}=1\) (`PROVED`; exact checks `src/checks.py` §3).

---

## 4. Connections and consequences for the campaign

1. **Opening 18 / report seam program.** The exact abstraction is: `(BL)` at exponent \(n'^3\) follows from either (i) boundary-overlap orthogonality with row-sum weight (Lemma 1.1; constant \(64n'^3\) for cut-set overlap), or (ii) coordinate-supported first-chaos seam support (1.7; L-uniform \(2n'^3\)), or more generally from a weighted Gram bound \(|G_{yy'}|\le w(y-y')\|h_y\|\|h_{y'}\|\) with \(\sum_z w(z)\le C n'^3\) (`PROVED` Schur criterion). Our asymmetric-fibre family shows that **translation + exact seam geometry + RP + bounded covariance do not imply such a weight**; the weight must use coarse-fibre locality/orthogonality, not incidence alone.

2. **Relation to `BL_BOUND` / `BL_GSIGMA` / `BL_BCK`.** `BL_BOUND`'s block/fibre covariance \(I+\frac1NJ_{2N}\) in \((c,d)\) coordinates, after rotating to path halves \(U^\pm=c\pm d\), has one block with all-to-all coupling and one local block - i.e. the \(s=2\) endpoint of (2.1) up to diagonal scaling. Our family (0.3) interpolates from the fibre-independent seam-local endpoint \(s=0\) (where the \(n^4\) term cancels and the boundary count wins) to the `BL_BOUND`-type endpoint \(s=2\) (where the \(n^4\) term is positive), all with the **same coarse law** and same bounded spectra/RP. This is a sharp boundary map of where the volume/global obstruction turns on. `BL_GSIGMA`/`BL_BCK`'s sparse-defect obstructions to L-uniform `(GΣ)`/`(BC_K)` use boundary σ-algebra monomials and produce an aspect-ratio constant \((L/n')^4\) (on the minimal standard torus a constant \(32\) at \(n'^3\), not an \(n'^4\) power); they are complementary to (2.1)-(2.13), which already violates the power bound on the minimal standard torus.

3. **Consumer chain (unchanged, conditional).** If for actual Wilson one obtains either the weighted Gram criterion of Lemma 1.1 (with a Wilson-specific orthogonality/decay hypothesis for the non-adjacent seam blocks) or the depth-weighted Schur bound of `BL_WILSON`/`XAVG_RP`, then \(\|S\|\le C_\partial n'^3\) follows, and hence (`PROVED-CONDITIONAL`, `QUOTE` XAVG_RP Thm. 2.1 and SEAM_TERMS §5.3) \((X_{\rm avg})\) with p=1 and \(B=C_\partial/\varpi\), giving \(C_B\le1+K/\sqrt{n'}\) along the tower-not the literal \(1+K/n'\). No claim of a breakthrough/unconditional Wilson H2 is made.

4. **Quantifier warning.** All counterexample statements are for the standard torus \(L=2n+4\), i.e. fixed aspect ratio, so bounded-aspect-ratio formulations do not escape them. Conversely the \(L\)-uniform failure of `(BL)` at fixed \(n'\) and large \(L\) (`BL_KILL_ATTEMPT`, `BL_GSIGMA`) remains a separate, compatible obstruction. The coordinate-supported bound (1.7) is valid for every \(L\).

5. **What would close the Wilson weighted Gram bound.** It suffices to prove for finite-range Wilson at \(\beta_W\) (strong-coupling first, then weak-coupling blocked law) a decay/orthogonality estimate of the form
   \[
   \big|\langle A_{w,y}h_y,A_{w,y'}h_{y'}\rangle\big|
   \le \rho^{\operatorname{dist}(B(y),B(y'))}\|h_y\|\|h_{y'}\|\quad(0\le\rho<1)
   \]
   or the exact boundary-support orthogonality (1.2), plus a boundary-collars incidence count; then the Schur sum \(\sum_z \rho^{\operatorname{dist}(z)}\) times the number of boundary-overlap shifts \(O(n'^3)\) yields \(C_\partial<\infty\) (`PROOF SKETCH WITH GAPS` for Wilson; the geometric/combinatorial side is `PROVED` here). The asymmetric-fibre example shows that any proof which ignores the coarse-fibre cross-covariance cannot establish this.

---

## 5. Status ledger

| Item | Statement / equation | Label |
|---|---|---|
| Abstract overlap-localized Gram lemma | (1.2)-(1.3) | `PROVED` |
| Exact cut-overlap row sum \(R_w(n)=(n'-1)^4-(n'-2)^4\), 16-offset constant \(\le64n'^3\) | (1.4), §1.2; exhaustive \(n=2,3\) | `PROVED` |
| Coordinate-supported first-chaos bound \(\|S_w\|\le n^3\), \(\|S\|\le2n'^3\) (L-uniform) | (1.5)-(1.7); checks §2 | `PROVED` |
| Fourier compression identity \(\|S_w\|=L^4\sup_\chi\|P_\chi D_{-w}P_\chi\|\) | (1.8) | `PROVED` |
| Asymmetric-fibre family: covariance spectra/RP, \(C_c\) independent of \(s\), exact \(R_w\) and \(Q_w\) | (2.1)-(2.8); exact Fraction checks §4 | `PROVED` |
| Asymptotic \(\text{Ray}(s,n)=\frac{2B(s)}3n^4+O(n^3)\), \(B(s)=960s^2/[23(46-15s)(46+15s)]\) | (2.9)-(2.12); exact arithmetic | `PROVED` |
| Violation of \(O(n'^3)\) for every \(s\in(0,2]\) on standard torus | (2.13); table §2.4 | `PROVED` lower bound / `COUNTEREXAMPLE` to abstract seam-only route |
| \(s=0\) cancellation and \(O(n'^3)\) behavior | §2.5, table §2.4 | `PROVED` algebra (leading term) + `NUMERICAL` |
| Linear iid straight-path Gaussian \(\|S_{\rm lin}\|=n'^3\), \(C_\partial^{\rm lin}=1\), per-offset \(n^3/2\) | (0.7), §3 | `PROVED` (erratum to SEAM_TERMS (5.7)) |
| Weighted Gram bound for actual Wilson / boundary-support orthogonality at \(\beta_W\ne0\) | §1.2 Remark 1.4, §4.5 | `OPEN`; `PROOF SKETCH WITH GAPS` |
| Actual SU(2) Wilson `(BL)` and p=2 | unchanged | `OPEN` |

---

## 6. Files and reproducibility

All files are in the working archive; pure Python 3 stdlib, no third-party imports.

- `src/checks.py` - main exact checks:
  - §1 cut-set overlap enumeration \(n=2,3\) confirming \((2n-1)^4-(2n-2)^4\) and fixed-path coverage \(n^3\);
  - §2 coordinate-supported weighted bound values;
  - §3 linear iid erratum arithmetic;
  - §4 exact `Fraction` Gaussian conditional-covariance toy (Schur complements, matrix equality, LDL PSD pivots, quadratic values);
  - §5 exact finite-torus Rayleigh table and \(B(s)\) values.
- `logs/checks.log` - full output; `ALL CHECKS PASSED`.
- `src/family_scaling.py` - exact `Fraction` finite-torus Ray(s,n) for \(s=0,1,-1,1/10,29/10\).
- `src/limits.py`, `src/limits_table.py` - exact \(B(s)\) and floating asymptotic table to \(n=256\).
- `src/explore_family.py`, `src/check_scaling.py`, `src/check_s.py` - earlier diagnostic runs kept for provenance; their printed tables are superseded by `checks.py`/`limits_table.py`.

Run:
```sh
cd the working archive
python3 src/checks.py
```

---

## 7. Bottom line

- **Constructive side:** the weighted cross-seam Gram bound is exact and elementary **once** seam Gram blocks are localized to overlapping boundaries: the cut-overlap Schur constant is \(R_w=(n'-1)^4-(n'-2)^4\) per offset (total \(\le64n'^3\)), and coordinate-supported first-chaos seam leakage is even \(L\)-uniformly bounded by \(2n'^3\).
- **Breach/extremal side:** translation covariance + exact 16-offset seam incidence + reflection positivity + uniformly bounded covariance do **not** force \(O(n'^3)\). The asymmetric-fibre straight-path Gaussian family (0.3) has identical coarse law and seam geometry for all \(s\), yet its exact Rayleigh quotient is \(\frac{2B(s)}3n^4+O(n^3)\) with \(B(s)=960s^2/[23(46-15s)(46+15s)]\), violating the target at the power level on standard tori for every \(s\in(0,2]\), while \(s=0\) restores \(O(n'^3)\) by exact cancellation. What any Wilson proof must add is a genuine coarse-fibre locality/orthogonality (or damping) condition on the cross-seam Gram, not more boundary counting.
- **Erratum:** `SEAM_TERMS`'s linear-chaos constant is \(\|S_{\rm lin}\|=n'^3\), \(C_\partial^{\rm lin}=1\) (not \(n'^3/2\), \(1/2\)); p=1 and all downstream conclusions are unchanged.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
