# Coherence-to-M2 transport, 16-offset seam bounds, and an asymmetric-fibre obstruction

## Result card

- **Main results / labels.** (1) **PROVED** exact operator identities on any block-averaged gauge theory: writing `M_x=U^*P'_xU` on coarse functions, `||w_x(g)||^2=<g,M_x(I-M_x)g>`, `A(g)=n'^{-4}\sum_x<g,(I-M_x)g>` and the exact nonnegative slack identity `n'^4A(g)-D_coh(g)=\sum_x||(I-M_x)g||^2>=0`. Hence `L(g)=D_coh(g)/(n'^4A(g))<=1`, and uniform coherence `R_coh(g)<=C n'^3` plus uniform fibre margin `alpha_D=||D_block^{-1}||` imply `\kappa=\|A^{-1/2}CD_block^{-1}C^*A^{-1/2}\|<=\alpha_D C/n'`. Also `\kappa=1-\lambda_{\min}(A^{-1/2}SA^{-1/2})` with `S=A-CD^{-1}C^*`. (2) **PROVED** a 16-offset splitting theorem: per-offset coherence bounds `R_w<=C_w n'^3` give global coherence `R_coh<=(\sum_w C_w)n'^3<=16\max_w C_w n'^3`, with factor `16` sharp. (3) **PROVED** a seam-Gram row-sum bound: any symmetric weight `\omega` with `|G_xy|<=\omega_xy\sqrt{G_xxG_yy}` and row sum `B` gives `R_coh<=B`; disjoint-cut orthogonality gives `B=W_actual=64n'^3-216n'^2+248n'-97<64n'^3`, and offset-diagonal orthogonality gives `B=16R_w=64n'^3-288n'^2+448n'-240`. Exact 16-offset counts and Walsh spectrum `(1535,-91,-25,5,-1)` with multiplicities `(1,4,6,4,1)` are certified. (4) **PROVED / COUNTEREXAMPLE in a non-Wilson Gaussian class:** in the exact-seam, reflection-positive, bounded-covariance asymmetric-fibre family `C_\pm=I+(2\mp s)J/M`, `Cov(c,d)=-(s/(2M))J`, the linear coarse mode `F_0=\sum_e c_e` has exact asymptotic
  \[
  R_{\rm coh}(F_0)=\frac{80(9-s^2)}{46-5s^2}(n')^4+O((n')^3)\qquad(0<|s|\le2),
  \]
  `L(F_0)->5s^2/(2116-225s^2)`, and `\Lambda(F_0)->400s^2(9-s^2)/[(46-5s^2)(2116-225s^2)]>0`; since `\tau=||D_block||<=1`, `\kappa>=\Lambda/\tau` does not decay. Thus exact seam incidence + translation covariance + reflection positivity + bounded covariance do not imply coherence or transport. At `s=0`, `R_coh(F_0)=0` exactly.
- **Scope.** All positive results above are exact Hilbert/block algebra or exact rational/asymptotic computation; the obstruction family is a nonlocal, non-Wilson Gaussian testbed. For actual 4D SU(2) Wilson the transport implication is **PROVED-CONDITIONAL** on the two named open inputs: uniform all-`g` coherence `C<infinity` and uniform fibre margin `alpha_D<infinity`. Actual-Wilson coherence, uniform `alpha_D`, seam-Gram orthogonality/common-mode elimination, weighted coherence and the mass-gap/Clay problem remain **OPEN**. No Tier claim is made.
- **Constants.** `n'=2n`, `\kappa<=\alpha_D C/n'=\alpha_D C/(2n_{j-1})` (`K_2=\alpha_D C/2`); scalar-block sharpness and `S1/S2` counterexamples to dropping either input; `W_actual=1535`, `R_w=65`, `16R_w=1040` at `n'=4`; raw union `2145`; exact symmetry limits at `s=1`: `R/n'^4->640/41`, `L->5/1891`, `\Lambda->3200/77531`.
- **Files.** `PUBLIC_REPORT.md`; `checks.py` -> `checks.log` (**206 PASS / 0 FAIL**, pure Python 3 stdlib, exact `Fraction`, deterministic, reads no files).
- **Opening exploited.** Exact coherence-to-M2 transport algebra, the exact product-Gaussian coherence testbed theorem (model class only), exact 16-offset seam incidence/spectra, and the asymmetric-fibre reflection-positive Gaussian family; the previously open question whether that family violates coherence at power `n'^3` is answered affirmatively for every `0<|s|<=2`.

## 1. Setup and exact operator identities

Fine torus `Lambda_{2L}`, coarse torus `Lambda_L`, straight-path `b=2` block map, cube side `n'=2n`. Let `mu'` be a fine gauge-invariant law, `mu^c=c_*mu'`, `Q=E_{mu'}[.\|c]=UU^*` the orthogonal projection onto coarse functions, `P=I-Q`, `Jg=g\circ c=Ug`, and `P'_x` the conditional expectation onto fine links outside cube `V'_x`. For mean-zero coarse `g`:
`w_x(g)=P P'_x Jg`, `D_coh(g)=\sum_x\|w_x(g)\|^2`, `N(g)=\|\sum_xw_x(g)\|^2`, `R_coh=N/D_coh`, `A(g)=n'^{-4}\sum_x\|(I-P'_x)Jg\|^2`, `T=n'^{-4}\sum_x(I-P'_x)=[[A,C],[C^*,D_block]]`, `C^*g=-n'^{-4}\sum_xw_x(g)`, `\kappa=\|A^{-1/2}CD_block^{-1}C^*A^{-1/2}\|`, `\Lambda=\|A^{-1/2}CC^*A^{-1/2}\|`, `\tau=\|D_block\|`, `\alpha_D=\|D_block^{-1}\|`.

**Proposition 1 (PROVED).** With `M_x=U^*P'_xU` on the coarse Hilbert space (`0<=M_x<=I`):
\[
w_x(g)=-P(I-P'_x)Jg,\qquad \|w_x(g)\|^2=\langle g,M_x(I-M_x)g\rangle,
\]
\[
A(g)=n'^{-4}\sum_x\langle g,(I-M_x)g\rangle,\qquad
n'^4A(g)-D_{\rm coh}(g)=\sum_x\|(I-M_x)g\|^2\ge0.
\]
So `0<=L(g):=D_coh(g)/(n'^4A(g))<=1`. The proof uses only `Q=UU^*`, `U^*U=I` and `P'_x=P'_x{}^*=P'_x{}^2`, so it holds in particular for actual 4D SU(2) Wilson.

## 2. Transport closure, sharpness, exact Schur identity

**Theorem 2 (PROVED algebra).** `\|C^*g\|^2=N(g)/n'^8=R_coh(g)L(g)A(g)/n'^4`. Hence if `R_coh(g)<=C n'^3` for all mean-zero `g`, then `\Lambda<=C/n'` and
\[
\kappa\le\alpha_D\Lambda\le\frac{\alpha_D C}{n'}=\frac{\alpha_D C}{2n_{j-1}}.
\]
Moreover `\tau^{-1}\Lambda<=\kappa<=\alpha_D\Lambda`, `\tau<=1`, and with `S=A-CD^{-1}C^*>0`:
\[
\kappa=1-\lambda_{\min}(A^{-1/2}SA^{-1/2}).
\]
Sharpness/necessity (`PROVED`):
- Scalar block `T=[[a,c],[c,d]]`: `\kappa=c^2/(ad)=\alpha_D\Lambda`, `\Lambda=\tau\kappa`; both sandwich inequalities are equalities.
- `S1: [[1,1/n'],[1/n',2/n'^2]]` has `\Lambda=1/n'^2` but `\kappa=1/2`, `\alpha_D=n'^2/2`: weighted coherence alone cannot give M2 without `\alpha_D`.
- `S2: [[1,1],[1,n'^2]]` has `\kappa=1/n'^2` but `\Lambda=1`, `\tau=n'^2`: M2 cannot give weighted coherence without a bound on `\tau`.
- Abstract saturation: at `n'=2`, `\alpha_D=2`, `C=1/2`, `A=1`, `c=1/2`, `d=1/2`, `D_coh=16`, one has `R_coh=4=C n'^3`, `\Lambda=1/4`, `\kappa=1/2=\alpha_D C/n'`; the constant `1` cannot be improved from these two hypotheses alone.
- Wilson flat-face `V_2` channel: `R^{(2)}/n'^3=1-(n'-1)/(n'(2n'-1))\uparrow1` forces `C>=1`; weighted quotient `q_2=(2n'^2-2n'+1)/[128(n'+1)(n'+3)]\uparrow1/64`; `K_2=\alpha_D C/2`.

**Scope status.** For actual Wilson the implication is **PROVED-CONDITIONAL** on uniform all-`g` coherence `C<infinity` and uniform fibre margin `\alpha_D<infinity`; both are open. The product-Gaussian `C=1` theorem is a non-gauge model-class result and does not lift to Wilson. The weighted refinement requiring `L<=C_L/n'` is not used here; in the product-Gaussian testbed the geometric bound `L<=1/n'` is false (exact counterexample at `n'=10`: `L=1/9>1/10`), and the weighted constant satisfies `2<=K_W<=12/5`.

## 3. 16-offset seam reduction and row-sum bounds

Write each fine cube anchor uniquely as `x=2y-w`, `y\in\Lambda_L`, `w\in\{0,1\}^4`. Put
\[
V_w(g)=\sum_{y\in\Lambda_L}w_{2y-w}(g),\quad D_w(g)=\sum_y\|w_{2y-w}(g)\|^2,\quad R_w^{\rm coh}(g)=\frac{\|V_w(g)\|^2}{D_w(g)}.
\]
Then `N(g)=\|\sum_wV_w(g)\|^2`, `D_coh(g)=\sum_wD_w(g)`.

**Theorem 3 (16-offset splitting; PROVED).** If `R_w^coh(g)<=C_w n'^3` for all `g,w`, then
\[
R_{\rm coh}(g)\le\frac{(\sum_w\sqrt{R_w^{\rm coh}(g)D_w(g)})^2}{\sum_wD_w(g)}
\le\Big(\sum_wC_w\Big)n'^3\le16\max_wC_w\,n'^3,
\]
and `\kappa<=\alpha_D(\sum_wC_w)/n'`. Factor `16` is sharp: 16 abstract blocks with equal `D_w` and parallel `V_w` attain `16C_0n'^3`; orthogonal blocks give only `C_0n'^3`.

**Theorem 4 (seam-Gram row-sum bound; PROVED).** If `G_xy(g)=<w_x(g),w_y(g)>` satisfies `|G_xy|<=\omega_xy\sqrt{G_xxG_yy}` for a symmetric nonnegative `\omega` with `B=\max_x\sum_y\omega_xy`, then `R_coh(g)<=B`. In particular:
- If `G_xy=0` whenever cut sets `C(x)\cap C(y)=\emptyset` (disjoint-cut orthogonality), the row sum is
  \[
  W_{\rm actual}(n')=64n'^3-216n'^2+248n'-97<64n'^3,
  \]
  giving `C<64` and `\kappa<64\alpha_D/n'`.
- If in addition `G_xy=0` across different offsets, the per-offset row sum is
  \[
  R_w(n')=(n'-1)^4-(n'-2)^4=4n'^3-18n'^2+28n'-15,
  \]
  and `16R_w=64n'^3-288n'^2+448n'-240<W_actual` (`W_actual-16R_w=72n'^2-200n'+143>0`), giving `C<4`.

**Certified seam arithmetic (`checks.py`).** For `n'=2,4,6,8,10,16,32`, with `s=n'-1`, `N_h=4s^3-\binom{4-h}2s^2+\binom{4-h}3s-\binom{4-h}4`: `N_0=R_w`, `\sum_h\binom4hN_h=W_actual`. At `n'=4`: `(N_0,\ldots,N_4)=(65,84,99,108,108)`, `W_actual=1535`, `16R_w=1040`, raw union `(2n'-1)^4-(2n'-4)^4=2145`. The Walsh transform of the 16x16 Hamming-scheme matrix has eigenvalues `(1535,-91,-25,5,-1)` with multiplicities `(1,4,6,4,1)`, trace `1040`; the constant-character eigenvalue is `1535=W_actual`. (The tuple `(1535,-364,-150,20,-1)` is the multiplicity-scaled transform, not the spectrum.)

**Minimal missing input.** For actual Wilson, obtaining `(WC)` or the seam route requires a uniform seam-Gram row-sum bound `B<=C n'^3` with summable overlap weight (clean sufficient form: disjoint-cut orthogonality, giving `C<=W_actual/n'^3<64`, or offset-diagonal orthogonality, giving `C<=R_w/n'^3<4`). This is the Wilson-specific seam-orthogonality/common-mode estimate and remains open. Seam incidence alone is insufficient, as shown next.

## 4. Exact asymmetric-fibre obstruction

Let `n'=2n`, `L=2n+4`, `M=4L^4` coarse paths. Let `U^+,U^-\in\mathbb R^M` be independent centered Gaussians with
\[
C_+=I_M+\frac{2-s}{M}J_M,\qquad C_-=I_M+\frac{2+s}{M}J_M,\qquad c=\frac{U^++U^-}{2},\quad d=\frac{U^+-U^-}{2}.
\]
Then `C_c=C_d=\frac12I+\frac1MJ_M` and `Cov(c,d)=-\frac{s}{2M}J_M`; for `0<=s<=2`, `1<=C_\pm<=5` uniformly, the law is reflection-positive and translation-covariant, the coarse law is independent of `s`, and the exact 16-offset seam incidence counts hold.

**Theorem 5 (PROVED).** For `F_0=\sum_ec_e` and every fixed `s`, as `n->\infty` on the standard fixed-aspect torus:
\[
R_{\rm coh}(F_0)=\frac{20(9-s^2)}{46-5s^2}M+O(n^3)=\frac{80(9-s^2)}{46-5s^2}(n')^4+O((n')^3),
\]
\[
L(F_0)\longrightarrow\frac{5s^2}{2116-225s^2},\qquad
\Lambda(F_0)\longrightarrow\frac{400s^2(9-s^2)}{(46-5s^2)(2116-225s^2)}.
\]
Hence for every `0<|s|<=2`: `R_coh(F_0)/n'^3\to\infty` and `\kappa>=\Lambda(F_0)` does not decay (since `\tau<=1`), so neither uniform coherence nor transport `\kappa<=alpha_D C/n'` with finite constants can hold in this class. At `s=0`, `N(F_0)=0` and `R_coh(F_0)=0` exactly.

**Proof sketch (exact finite formulas in `checks.py`).** With `T=4n^4`, `C=4n^3`, `I=T-C`, offsets `k=0,\dots,4`, `p_+=M-I-kn^3`, `p_-=M-I-(4-k)n^3`, `A_+=(3-s)M/(M+(2-s)p_+)`, `A_-=(3+s)M/(M+(2+s)p_-)`, `q_k=\frac12(A_+p_+-A_-p_-)`, exact Gaussian regression gives `w_x(F_0)=\frac12(A_+D_{O_+}-A_-D_{O_-})+\lambda_kS_c` with `\lambda_k=sq_k/(3M)`. Its coefficient vector on `d` is `\beta=\frac12(A_+1_{O_+}-A_-1_{O_-})` and
\[
\|w_k\|^2=\frac12\|\beta\|^2+\Big(1-\frac{s^2}{6}\Big)\frac{q_k^2}{M},\quad
\|\beta\|^2=\frac14(A_+^2p_++A_-^2p_--2A_+A_-(M-T)).
\]
Thus `D_coh(F_0)=L^4\sum_k\binom4k\|w_k\|^2`. Summing over cubes, `\sum_xw_x=(sb/3)S_c+bS_d` with `b=\frac18\sum_k\binom4k(A_+p_+-A_-p_-)`, and `Var(S_c)=Var(S_d)=3M/2`, `Cov(S_c,S_d)=-sM/2`, so `N(F_0)=b^2M(3/2-s^2/6)`. Also `A(F_0)=(n')^{-4}(6M^2-L^4\sum_k\binom4k\frac{A_+(3-s)p_++A_-(3+s)p_-}{4})`. Expanding at `p_\pm/M\to15/16`, `A_\pm\to16(3\mp s)/(46\mp15s)` yields the limits. At `s=0`, `b=0` by `k\leftrightarrow4-k` symmetry, so `N(F_0)=0`. Certified finite values at `s=1`: `n'=8`: `R/n'^4=0.50311886`, `L=0.07236291`, `\Lambda=0.03640714`; `n'=32`: `R/n'^4=2.21717193`, `L=0.01810887`, `\Lambda=0.04015048` (limit `3200/77531`). This family is nonlocal and non-Wilson; it is an obstruction to abstract seam-incidence/RP/bounded-covariance arguments, not an actual-Wilson counterexample.

## 5. Repro and labels

`python3 checks.py > checks.log` gives **SUMMARY PASS=206 FAIL=0** (pure Python 3 stdlib, exact `Fraction`, deterministic, reads no files). Sections verify transport/Schur/S1-S2/scalar sharpness, exact finite-Hilbert operator/slack identities, 16-offset counts and Walsh spectrum, factor-16 and row-sum bounds, the asymmetric-family exact closed forms/direct Gaussian-regression validation/asymptotic growth, the dense reflection-positive common-mode counterexample (`R_coh=720/47`, `\kappa=675/3619`, bounded-aspect `R/n'^4->45/47`), and Wilson `V_2`/`1/64` constants.

**Labels:** exact operator/slack identities, transport theorem, Schur identity, S1/S2 sharpness, 16-offset splitting and row-sum theorems, seam arithmetic/spectrum, asymmetric-family finite formulas and limits = **PROVED** (the asymmetric violation is a **COUNTEREXAMPLE** in a non-Wilson Gaussian class); actual-Wilson transport/seam implications = **PROVED-CONDITIONAL** on uniform coherence and fibre margin (or the seam-Gram row-sum bound); actual 4D SU(2) Wilson coherence, uniform `\alpha_D`, seam orthogonality/common-mode elimination, weighted coherence/M2 and Clay = **OPEN**.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
