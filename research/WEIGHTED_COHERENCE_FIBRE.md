# report - Opening 15: Weighted coherence (W) vs M2 and compressed Schur

**Slot:** report (E1 Exploit-Recent, Opening 15) · **Date:** 2026-12-23
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `QUOTE`, `OPEN`.

---

## 0. Verdict card

1. **Exact fibre-factor equivalence (`PROVED`).** Let \(T=L'=\begin{pmatrix}A&C\\ C^*&D\end{pmatrix}\) on \(H_c\oplus H_v\) with \(A,D,S=A-CD^{-1}C^*\succ0\) and \(\kappa<1\). Put
   \[
   L_*:=\|C^*A^{-1/2}\|^2=\|A^{-1/2}CC^*A^{-1/2}\|,\qquad
   W:=n'^2L_*,\qquad
   \kappa:=\|A^{-1/2}CD^{-1}C^*A^{-1/2}\|=\|D^{-1/2}C^*A^{-1/2}\|^2,
   \]
   \[
   \alpha_D:=\|D^{-1}\|=\frac1{\lambda_{\min}(D)},\qquad
   \lambda_+:=\lambda_{\max}(D)\le\tau:=\|T\|.
   \]
   Then, for every positive block \(T\),
   \[
   \boxed{\ \frac{1}{\lambda_+}\,L_*\ \le\ \frac{1}{\tau}\,L_*\ \le\ \kappa\ \le\ \alpha_D\,L_*\ }
   \tag{0.1}
   \]
   and equivalently
   \[
   \boxed{\ \frac{1}{\lambda_+}\frac{W}{n'^2}\ \le\ \frac{1}{\tau}\frac{W}{n'^2}\ \le\ \kappa\ \le\ \alpha_D\,\frac{W}{n'^2}\ }.
   \tag{0.2}
   \]
   Both fibre bounds in (0.1) are sharp: explicit exact rational \(3\times3\) SPD blocks attain each equality (`checks.py §B`, blocks `T1_sharp`, `T2_sharp`; mixed block `T3_mixed` makes both strict). The weighted coherence \(W\) and the Schur/M2 leakage \(n'^2\kappa\) are therefore **exactly equivalent up to the fibre spectral factors \((\alpha_D,\lambda_+\le\tau)\)**, with no hidden \(R_{\rm coh}\) or positivity factor.
   Consequences at the uniform threshold level: if \(W\le K\) and \(\alpha_D\le\alpha_0\) then \(n'^2\kappa\le\alpha_0K\); conversely if \(n'^2\kappa\le K'\) and \(\tau\le\tau_0\) then \(W\le\tau_0K'\). In the actual 4D block geometry \(T\le a'I\) with \(a'=(L/n)^4\), so \(\lambda_+\le\tau\le a'\) is automatic on fixed-aspect-ratio tori; the only non-automatic fibre factor there is the lower fibre gap \(\alpha_D\le\alpha_0\).

2. **Direct compressed-operator criterion: exact form in (0.1), equivalence up to fibre factors, and refutation of the fibre-free formulation (`PROVED` algebra; `COUNTEREXAMPLE` abstract blocks).** With \(Z:=PTU=C^*\), the compression identity
   \[
   Z^*Z=CC^*=Q T^2Q-A^2
   \tag{0.3}
   \]
   holds identically. Hence the direct compressed-operator criterion
   \[
   L_*\le \frac{K_0}{n'^2}
   \quad\Longleftrightarrow\quad
   Q T^2Q-A^2\ \preceq\ \frac{K_0}{n'^2}\,A
   \quad\Longleftrightarrow\quad
   W\le K_0
   \tag{0.4}
   \]
   is exactly the weighted coherence bound \((W)\) of report, i.e. the bound \(\|\sum_x w_x(g)\|^2\le K_0 n'^6 A(g)\) for all coarse \(g\). It implies M2 \(n'^2\kappa\le\alpha_0K_0\) **only together with the fibre gap \(\alpha_D\le\alpha_0\)**; without a two-sided fibre control it is neither sufficient nor necessary. Exact strictly-PD counterexamples:
   - **S1** \(A=2,\ C=n'^{-1},\ D=n'^{-2}\): \(S=1>0\), \(W=1/2\) bounded, but \(\kappa=1/2\) and \(\alpha_D=n'^2\to\infty\), so M2 fails for every fixed \(K_0/n'^2\).
   - **S2** \(A=1,\ C=1,\ D=n'^2\): \(\kappa=1/n'^2\) (M2 holds), but \(W=n'^2\to\infty\) and \(\lambda_+=n'^2=\tau\)-scale, so the direct criterion fails.
   S2 cannot occur for the actual geometric block generator at fixed aspect ratio because \(T\le a'I\); S1 is not excluded by geometry, and uniform \(\alpha_D\) is therefore the real missing fibre input. For actual 4D SU(2) Wilson (all \(g\), all orders, all intermediate tower laws) the criterion remains `OPEN`; it is not refuted there.

3. **Full chain with the cross parameter \(\delta^2\) (`PROVED`).** With \(B_c\succeq0\), \(\beta_0:=\|A^{-1/2}B_cA^{-1/2}\|\), \(\beta:=\|B_c^{1/2}S^{-1}B_c^{1/2}\|\),
   \[
   \delta^2:=\|D^{-1}C^*S^{-1}B_c^{1/2}\|^2,
   \]
   and any \(c_0>0\) with \(B_c\succeq c_0A\),
   \[
   \boxed{\ \frac{c_0}{\lambda_+}\,\kappa\ \le\ \frac{c_0}{\tau}\,\kappa\ \le\ \delta^2\
   \le\ \frac{\alpha_D\,\beta}{1-\kappa}\,\kappa\ }
   \tag{0.5}
   \]
   (sharpened report upper bound; \(\beta_0\le\beta\le\beta_0/(1-\kappa)\)). Combining (0.1) and (0.5):
   \[
   \boxed{\ \frac{c_0}{\lambda_+^2}\frac{W}{n'^2}\ \le\ \delta^2\
   \le\ \frac{\alpha_D^2\,\beta}{1-\kappa}\frac{W}{n'^2}\ }.
   \tag{0.6}
   \]
   If also \(B_c\preceq b_0A\) (\(b_0<\infty\)), then \(\beta\le b_0/(1-\kappa)\) and the upper constant becomes \(\alpha_D^2b_0/(1-\kappa)^2\). Thus, on fixed-aspect-ratio towers with uniform \(\alpha_D\le\alpha_0\), \(c_0>0\), \(b_0<\infty\), \(\kappa\le\kappa_0<1\), the three statements \(W=O(1)\), \(n'^2\kappa=O(1)\), and \(\delta^2=O(n'^{-2})\) are equivalent up to the explicit factors \((c_0,\alpha_D,\tau,b_0)\) in (0.6); exponents and factors are exact and sharp at the scalar/rank-one level (RP constant sector attains equality in (0.5) upper bound).

4. **Non-Wilson reflection-positive leakage tests (`PROVED` closed forms + `NUMERICAL` dense verification; `COUNTEREXAMPLE` to RP-only routes).**
   - For the report reflection-positive block/fibre Gaussian with \(N\) blocks, cube of \(V\) blocks, \(\rho=V/N\), \(r=\rho/(3-2\rho)\), all-mode exact Fourier analysis gives
     \[
     \kappa=f(\rho)=\frac{(1-r)^2}{(1+r)(5+r)},\qquad
     L_*=\frac{\rho(1-r)^2}{6(1+r)},\qquad
     \alpha_D=\frac{6}{\rho(5+r)},
     \tag{0.7}
     \]
     with the constant coarse/fibre mode attaining both \(\kappa\) and \(L_*\); \(f\) is strictly decreasing in \(\rho\in(0,1/2]\), with \(f(1/16)=675/3619\), \(L_*(1/16)=675/69184\), \(\alpha_D(1/16)=1472/77\). Dense exact-formula whitened operators for \(N\in\{4,6,8,12,16\}\), multiple \(V\), match (0.7) to \(<7\times10^{-15}\). The fibre factors are finite and uniformly bounded as \(n'\to\infty\) at fixed \(\rho\); nevertheless \(W=n'^2L_*=\Theta(n'^2)\to\infty\) while \(\kappa\to f(\rho)>0\). Both weighted coherence and M2 fail **together**, exactly as the fibre-factor equivalence predicts; the obstruction is genuine persistent leakage, not bad fibre conditioning. On legal 4D tori \(\rho<1/16\) gives \(\kappa>675/3619\) uniformly in \(n,L\).
   - The constant sector at \(\rho=1/16\) has \(A=47/1472,D=77/1472,C^2=675/1472^2\), \(\delta^2=675/124\); it attains equality in the upper bound (0.5) (with \(\beta=77/62\)) and in report's \((1-\kappa)^{-2}\) form, and satisfies the lower bound with \(c_0=1472/1457\) (`checks.py §B`).
   - By contrast, dense exact first-chaos computations for a **local** massive scalar reflection-positive Gaussian on 1D tori (\(M=12,16\), \(m^2=0.5,1\), \(n'=2,4\); `checks.py §D`) give \(\kappa\) decaying from \(\approx0.021\) to \(\approx0.003\) when \(n'\) doubles, with \(W=n'^2L_*\) bounded (\(\le0.114\)) and fibre factors \(O(1)\). Thus reflection positivity plus locality does not force persistent leakage, while reflection positivity plus all-to-all block/fibre covariance does; neither is actual 4D SU(2) Wilson.

---

## 1. Setup and exact objects (`QUOTE`/`PROVED`)

Let \(\mu'\) be any probability measure on the fine torus, \(U:L^2(\mu^c)\to L^2(\mu')\) the coarse lift, \(Q=UU^*\), \(P=I-Q\). Let
\[
T:=\frac1{n'^4}\sum_{x\in X'}(I-P'_x)
\]
be the fine cube generator; write its block decomposition on \(H_c\oplus H_v\) as
\[
T=\begin{pmatrix}A&C\\ C^*&D\end{pmatrix},\qquad S:=A-CD^{-1}C^*.
\]
Here \(A=QTQ|_{H_c}\), \(C=QTP\), \(D=PTP\); in the actual block-average setting \(C^*g=-n'^{-4}\sum_xw_x(g)\) with \(w_x(g)=PP'_xg\circ c\) (`QUOTE` M2_LEAKAGE Lemma 1.1/report §1). Also let \(T_B:=U L_cU^*|_{H_c}=B_c\) be the lifted coarse generator, \(T_c:=UL_cU^*\), and assume \(A,D,S\succ0\), \(\kappa<1\) where required. Definitions (matching report/129/133/137 and H2_CROSS):

\[
L_*:=\|C^*A^{-1/2}\|^2=\|A^{-1/2}CC^*A^{-1/2}\|,\qquad
W:=n'^2L_*=\sup_{g\in H_c\setminus\{0\}}\frac{\|\sum_xw_x(g)\|^2}{n'^6\langle g,Ag\rangle},
\tag{1.1}
\]
\[
\kappa:=\|A^{-1/2}CD^{-1}C^*A^{-1/2}\|=\|D^{-1/2}C^*A^{-1/2}\|^2,\qquad
\alpha_D:=\|D^{-1}\|=\frac1{\lambda_{\min}(D)},
\tag{1.2}
\]
\[
\lambda_+:=\lambda_{\max}(D),\qquad \tau:=\|T\|,\qquad
\beta_0:=\|A^{-1/2}B_cA^{-1/2}\|,\qquad
\beta:=\|B_c^{1/2}S^{-1}B_c^{1/2}\|,
\tag{1.3}
\]
\[
\delta^2:=\|D^{-1}C^*S^{-1}B_c^{1/2}\|^2.
\tag{1.4}
\]
We use \(A(g)=\langle g,Ag\rangle\). For actual cube generators \(0\le(I-P'_x)\le I\) and \(|X'|=(2L)^4\), so
\[
0\le T\le n'^{-4}(2L)^4I=(L/n)^4I=:a'I,
\qquad\text{hence}\qquad \lambda_+\le\tau=\|T\|\le a'.
\tag{1.5}
\]
The normalization \(W=n'^2L_*\) is exactly report's \(K_W=\sup_g R_w(g)=n'^2\|C^*g\|^2/A(g)\) and report's \(C_{\rm wc}\); it is independent of rescaling of the coarse lift \(U\).

**Exact compression identity (`PROVED`).** On \(H_c\),
\[
Q T^2Q=A^2+CC^*,\qquad Z:=PTU=C^*,\qquad Z^*Z=CC^*=Q T^2Q-A^2.
\tag{1.6}
\]
Proof: multiply the symmetric block matrix \(T\) by itself; the top-left block is \(A^2+CC^*\). The identity \(CC^*=Q T^2Q-A^2\) is checked exactly in `checks.py §A` on a 4×4 rational SPD block (exact Fractions; no floating error).

---

## 2. Theorem 1 - exact fibre-factor equivalence (`PROVED`)

### 2.1 Two-sided operator sandwich

For \(v\in H_v\), \(D^{-1}\succeq\lambda_+^{-1}I\) and \(D^{-1}\preceq\alpha_D I\), since \(D\preceq\lambda_+ I\) and \(D\succeq\lambda_{\min}(D)I\). Hence
\[
\frac{1}{\lambda_+}C^*C\ \preceq\ C^*D^{-1}C\ \preceq\ \alpha_D\,C^*C.
\]
Conjugating by \(A^{-1/2}\) and taking operator norms gives
\[
\boxed{\ \frac{1}{\lambda_+}L_*\ \le\ \kappa\ \le\ \alpha_D\,L_*\ }.
\tag{2.1}
\]
Because \(\lambda_+\le\tau\), the middle bound is
\[
\frac{W}{\tau n'^2}\le\frac{W}{\lambda_+n'^2}\le\kappa\le\alpha_D\frac{W}{n'^2}.
\tag{2.2}
\]
This proves (0.1)-(0.2). Note that (2.1) uses the **two-sided spectrum of \(D\) restricted through \(C^*\)**; the sharpest general constants are \(1/\lambda_{\max}(D)\) and \(1/\lambda_{\min}(D)=\alpha_D\). If \(R:=\overline{\operatorname{ran}}(C^*A^{-1/2})\subset H_v\), the optimal constants in \(m_-L_*\le\kappa\le m_+L_*\) are \(m_\pm=\sup/\inf_{y\in R\setminus0}\langle y,D^{-1}y\rangle/\|y\|^2\), with \(1/\lambda_+\le m_-\le m_+\le\alpha_D\); the global bounds (2.1) are the measure-agnostic version.

**Proof of the threshold equivalence (`PROVED`).** Let \(K,\alpha_0,K',\tau_0>0\).
- If \(W\le K\) and \(\alpha_D\le\alpha_0\), (2.2) gives \(n'^2\kappa\le\alpha_D W\le\alpha_0K\).
- If \(n'^2\kappa\le K'\) and \(\tau\le\tau_0\), (2.2) left gives \(L_*\le\lambda_+\kappa\le\tau\kappa\), so \(W=n'^2L_*\le\tau n'^2\kappa\le\tau_0K'\).

Thus, in a class with \(0<c_D I\le D\le\tau_0 I\), the uniform weighted-coherence inequality \(W\le K\) and the uniform Schur/M2 inequality \(n'^2\kappa\le K'\) are equivalent up to the explicit fibre factors: \(K'=\alpha_D K\le\alpha_0K\) and \(K=\tau K'\le\tau_0K'\). In the actual 4D geometry, (1.5) supplies \(\tau\le a'=(L/n)^4\) automatically; on fixed-aspect-ratio tori \(\tau\le\tau_0<\infty\), so only the **uniform lower fibre gap** \(\alpha_D\le\alpha_0\) (equivalently \(\lambda_{\min}(D)\ge\lambda_0>0\)) is a genuinely extra input. When aspect ratios are unbounded, the factor \(a'=(L/n)^4\) enters explicitly.

### 2.2 Sharpness (`PROVED` exact rational blocks; `checks.py §B`)

The constants in (2.1) cannot be improved universally. Using \(T=\begin{pmatrix}a&c^T\\ c&D\end{pmatrix}\) with one coarse dimension \(a=4\), vertical \(D=\operatorname{diag}(1,2)\):
- \(T_1=\begin{pmatrix}4&1/2&0\\1/2&1&0\\0&0&2\end{pmatrix}\) is SPD; \(L_*=1/16\), \(\kappa=1/16=\alpha_DL_*\), so the upper constant \(1/\lambda_{\min}(D)=1\) is attained (here \(C^*\) lands on the \(\lambda_{\min}(D)\)-eigenvector).
- \(T_2=\begin{pmatrix}4&0&1/2\\0&1&0\\1/2&0&2\end{pmatrix}\) is SPD; \(L_*=1/16\), \(\kappa=1/32=(1/\lambda_+)L_*\), so the lower constant \(1/\lambda_{\max}(D)=1/2\) is attained (here \(C^*\) lands on the \(\lambda_{\max}(D)\)-eigenvector).
- \(T_3=\begin{pmatrix}4&1/2&1/2\\1/2&1&0\\1/2&0&2\end{pmatrix}\) is SPD; \(L_*=1/8\), \(\kappa=3/32\), and \(1/16<\kappa<1/8\): both bounds are strict when the range of \(C^*\) mixes both eigenvectors.

### 2.3 Necessity of the fibre factors (`COUNTEREXAMPLE`, exact Fractions)

- **S1 (strictly PD):** \(A=2,\ C=1/n',\ D=1/n'^2\). Then \(S=1>0\), \(L_*=1/(2n'^2)\), \(W=1/2\) (bounded), but \(\kappa=C^2/(AD)=1/2\) and \(\alpha_D=n'^2\to\infty\). M2 \(n'^2\kappa=O(1)\) fails while the direct weighted criterion holds; the missing input is exactly the lower fibre gap.
- **S2:** \(A=1,\ C=1,\ D=n'^2\). Then \(S=1-1/n'^2>0\), \(L_*=1\), \(W=n'^2\to\infty\), but \(\kappa=1/n'^2\) and \(\alpha_D=1/n'^2\to0\). M2 holds while the direct criterion fails; the missing factor is the upper fibre scale \(\lambda_+=\tau\asymp n'^2\). Note S2 violates the geometric bound \(\tau\le a'\) at fixed aspect ratio and cannot be realized by the cube generator there; S1 satisfies the geometric type of bound (\(\tau=O(1)\)) and shows the lower fibre gap cannot be dropped in general.

---

## 3. Theorem 2 - direct compressed-operator criterion: exact statement and status

The direct compressed-operator route of report/133 is the estimate
\[
\tag{DC}\qquad L_*\le \frac{K_0}{n'^2}.
\]
Using (1.6) and the definitions (1.1),
\[
\tag{3.1}
\text{(DC)}\iff
A^{-1/2}(Q T^2Q-A^2)A^{-1/2}\preceq\frac{K_0}{n'^2}I
\iff
W\le K_0
\iff
\|\textstyle\sum_x w_x(g)\|^2\le K_0 n'^6 A(g)\ \ \forall g\in H_c.
\]
Thus (DC) is **exactly** the weighted coherence bound \((W)\), phrased as a compression defect of \(T^2\) on \(H_c\); no complement basis or \(w_x\) is needed to state it, and no \(R_{\rm coh}\) enters. This is `PROVED` measure-agnostically (`checks.py §A`, exact identity (1.6); numerical norm equality on random blocks).

**Logical relation to M2 (`PROVED` / `COUNTEREXAMPLE`).** From Theorem 1,
\[
\text{(DC) with }K_0\text{ and }\alpha_D\le\alpha_0
\ \Longrightarrow\
n'^2\kappa\le\alpha_0K_0\quad(\text{M2}),
\tag{3.2}
\]
\[
n'^2\kappa\le K'\text{ and }\lambda_+\le\tau_0
\ \Longrightarrow\
\text{(DC) with }K_0=\tau_0K'.
\tag{3.3}
\]
Both fibre hypotheses are needed for abstract blocks (S1, S2 in §2.3); on the actual geometric cube generator at fixed aspect ratio, \(\lambda_+\le\tau\le a'\) is automatic (1.5), so (3.3) holds automatically and (DC) is equivalent to M2 **modulo the single fibre gap \(\alpha_D\le\alpha_0\)**. Claims that (DC) alone implies M2 with no fibre factor are refuted by S1 (exact strict PD block family). Conversely, claims that M2 requires (DC) with no upper fibre factor are refuted by S2 abstractly, though S2 is not geometrically realizable at fixed aspect ratio.

**Status for actual 4D SU(2) Wilson.** `OPEN`. The audited corpus proves only the first-order all-\(g\) weighted bound \(W^{(1)}\le36\) (from report's \(R_{\rm coh}^{(1)}\le36n'^2\) plus \(\sum_x\|w_x\|^2\le n'^4A\); `QUOTE` report (3.1)) and the single-plaquette flat-face compatibility \(K_{V2}<1/64\) (`QUOTE`/`PROVED` arithmetic report §2). The all-\(g\), all-order, all-intermediate-law bound (DC)/(W), and uniform \(\alpha_D\) at non-Wilson rungs, remain `OPEN`. No new actual-Wilson estimate is claimed here.

---

## 4. Theorem 3 - exact chain with \(\delta^2\), \(c_0\), \(\alpha_D\), \(\tau\)

Let \(B_c\succeq0\), \(B_c\succeq c_0A\) for some \(c_0>0\), and \(A,D,S\succ0\) with \(\kappa<1\). The upper bound is the sharpened earlier working reports interpolation inequality; we recheck its algebra here.

### 4.1 Upper \(\delta^2\) bound (`PROVED`, report Theorem 1 re-derived)

Write \(H:=A^{-1/2}CD^{-1}C^*A^{-1/2}\succeq0\), so \(\|H\|=\kappa<1\) and
\[
(1-\kappa)A\preceq S\preceq A,\qquad A\preceq(1-\kappa)^{-1}S,\qquad A-S=CD^{-1}C^*\succeq0.
\]
By the nonzero-spectrum identity for \(XY\) and \(YX\),
\[
\delta^2=\|D^{-1}C^*S^{-1}B_c^{1/2}\|^2
=\|B_c^{1/2}S^{-1}CD^{-2}C^*S^{-1}B_c^{1/2}\|.
\]
Since \(D^{-1}\preceq\alpha_D I\), we have \(D^{-2}=D^{-1}D^{-1}\preceq\alpha_D D^{-1}\), and hence
\[
\delta^2\le\alpha_D\,\|B_c^{1/2}S^{-1}(A-S)S^{-1}B_c^{1/2}\|.
\]
Since \(A-S\preceq\kappa A\preceq\kappa(1-\kappa)^{-1}S\), conjugating by \(S^{-1}\) and then \(B_c^{1/2}\) gives
\[
S^{-1}(A-S)S^{-1}\preceq\frac{\kappa}{1-\kappa}S^{-1},
\]
so
\[
\delta^2\le\alpha_D\,\frac{\kappa}{1-\kappa}\,
\|B_c^{1/2}S^{-1}B_c^{1/2}\|
=\frac{\alpha_D\beta\kappa}{1-\kappa}.
\tag{4.1}
\]
Moreover, \(S\preceq A\) gives \(S^{-1}\succeq A^{-1}\), hence \(\beta_0\le\beta\); and \(S\succeq(1-\kappa)A\) gives \(S^{-1}\preceq(1-\kappa)^{-1}A^{-1}\), hence \(\beta\le\beta_0/(1-\kappa)\). Therefore the older report bound follows:
\[
\delta^2\le\frac{\alpha_D\beta_0\kappa}{(1-\kappa)^2}
\le\frac{\alpha_D\beta\kappa}{(1-\kappa)}.
\tag{4.2}
\]
Equality in (4.1) holds for every scalar/rank-one block, and in (4.2) for the RP Gaussian constant sector (verified exactly below).

### 4.2 Lower \(\delta^2\) bound (`PROVED`, report Lemma 2 re-derived)

Write \(\delta:=\|D^{-1}C^*S^{-1}B_c^{1/2}\|\). Let \(u\in H_c\) be a unit vector (or a maximizing sequence) with \(\|D^{-1/2}C^*A^{-1/2}u\|^2=\kappa\), and put \(M:=A^{1/2}S^{-1}B_c^{1/2}\). Since \(B_c\succeq c_0A\),
\[
\|M^{-1}\|
=\|B_c^{-1/2}SA^{-1/2}\|
\le\|B_c^{-1/2}A^{1/2}\|\,\|A^{-1/2}SA^{-1/2}\|
\le c_0^{-1/2}\cdot1,
\]
because \(\|B_c^{-1/2}A^{1/2}\|^2=\|A^{1/2}B_c^{-1}A^{1/2}\|\le c_0^{-1}\) and \(0\preceq A^{-1/2}SA^{-1/2}=I-H\preceq I\). Set \(x:=M^{-1}u\), so \(\|x\|\le c_0^{-1/2}\) and \(A^{1/2}S^{-1}B_c^{1/2}x=u\). Therefore
\[
\|D^{-1}C^*S^{-1}B_c^{1/2}x\|
=\|D^{-1}C^*A^{-1/2}u\|
=\|D^{-1/2}(D^{-1/2}C^*A^{-1/2}u)\|
\ge\lambda_+^{-1/2}\sqrt{\kappa},
\]
since for every \(v\in H_v\), \(\|D^{-1/2}v\|^2=\langle v,D^{-1}v\rangle\ge\lambda_+^{-1}\|v\|^2\). On the other hand \(\|D^{-1}C^*S^{-1}B_c^{1/2}x\|\le\delta\|x\|\le\delta c_0^{-1/2}\). Squaring and rearranging gives
\[
\delta^2\ge\frac{c_0}{\lambda_+}\,\kappa\ge\frac{c_0}{\tau}\,\kappa.
\]
Combined with (4.1):
\[
\boxed{\ \frac{c_0}{\lambda_+}\kappa\le\frac{c_0}{\tau}\kappa\le\delta^2\le\frac{\alpha_D\beta}{1-\kappa}\kappa\ }.
\tag{4.3}
\]
(Checks: exact scalar blocks in `checks.py §B`; 25 random rational 4×4 SPD blocks with \(B_c=I\) in `checks.py §A` satisfy both bounds and \(\beta_0\le\beta\le\beta_0/(1-\kappa)\) within floating rounding.)

### 4.3 Combined direct sandwich and equivalence of targets (`PROVED`)

Combine (2.1) with (4.3):
\[
\boxed{\ \frac{c_0}{\lambda_+^2}\frac{W}{n'^2}\ \le\ \delta^2\
\le\ \frac{\alpha_D^2\beta}{1-\kappa}\frac{W}{n'^2}\ }.
\tag{4.4}
\]
In particular:
\[
\frac{c_0}{\tau^2}\frac{W}{n'^2}\le\delta^2\le
\frac{\alpha_D^2\beta_0}{(1-\kappa)^2}\frac{W}{n'^2},
\tag{4.5}
\]
and if \(B_c\preceq b_0A\), then \(\beta_0\le b_0\) and \(\beta\le b_0/(1-\kappa)\), so
\[
\frac{c_0}{\tau^2}\frac{W}{n'^2}\le
\frac{c_0}{\lambda_+^2}\frac{W}{n'^2}\le\delta^2\le
\frac{\alpha_D^2 b_0}{(1-\kappa)^2}\frac{W}{n'^2}.
\tag{4.6}
\]
**Reading of the factors (exact, no hidden losses beyond those displayed):**
- \(c_0\) is the lower coarse-defect comparison \(B_c\succeq c_0A\); \(b_0\) is the upper coarse-defect comparison \(B_c\preceq b_0A\) when available.
- \(\alpha_D=\|D^{-1}\|=1/\lambda_{\min}(D)\) is the lower fibre-gap factor.
- \(\lambda_+\le\tau=\|T\|\) is the upper fibre-scale factor; for actual cube generators \(\tau\le a'=(L/n)^4\) by (1.5), so \(\lambda_+\le\tau\le a'\) is geometry-controlled and is bounded on fixed-aspect-ratio tori.
- \(\kappa<1\) and \(1/(1-\kappa)\) are the Schur positivity gap.

**Equivalence of the three target statements (`PROVED` conditional on the listed uniform bounds).** Suppose along a tower \(\alpha_D\le\alpha_0\), \(B_c\preceq b_0A\), \(B_c\succeq c_0A\) (\(c_0>0\)), \(\tau\le\tau_0\) (automatic on fixed-aspect-ratio actual tori by (1.5)), and \(\kappa\le\kappa_0<1\). Then (2.2) and (4.6) give
\[
\frac{c_0}{\tau_0^2}\frac{W}{n'^2}\le\delta^2\le
\frac{\alpha_0^2b_0}{(1-\kappa_0)^2}\frac{W}{n'^2},\qquad
\frac{1}{\tau_0}\frac{W}{n'^2}\le\kappa\le\alpha_0\frac{W}{n'^2}.
\]
Consequently \(W=O(1)\), \(n'^2\kappa=O(1)\), and \(\delta^2=O(n'^{-2})\) are pairwise equivalent up to the displayed constants; in particular the strong consumer target \(\delta_j^2=O(m/n)\) (which only needs \(O(1/n)\)) follows from any of them, and the sharper \(\delta_j^2=O(n'^{-2})\) follows iff \(W=O(1)\) under these fibre bounds. What remains `OPEN` for actual 4D SU(2) Wilson is precisely whether these uniform bounds hold for all coarse \(g\), all orders in \(\beta_W\), and every intermediate non-Wilson tower law; no such bound is proved here.

---

## 5. Non-Wilson reflection-positive leakage tests

### 5.1 All-to-all RP Gaussian block/fibre law (`PROVED` closed forms; `NUMERICAL` dense verification)

We independently reconstruct the report/M2_LEAKAGE/model of §3 in exact-formula whitened coordinates and test (2.1), (2.2), (4.3)-(4.6).

**Model and exact formulas.** Take \(N\) coarse blocks on a cycle, \(2N\) fine variables \(x=(c_0,d_0,c_1,d_1,\ldots)\) (interleaved; \(c_y\) coarse, \(d_y\) fibre) with centred Gaussian covariance \(C=I_{2N}+\frac1N J_{2N}\), eigenvalues \(1\) (mult \(2N-1\)) and \(3\) (mult \(1\)); positive. The cube form averaged over cyclic windows of \(V\) blocks (\(\rho=V/N\)) is
\[
M_{\rm fine}=\rho I_{2N}+\frac1{N(3N-2V)}\sum_S\mathbf 1_{2S}\mathbf 1_{2S}^T,
\]
and the Riesz operator in \(L^2(\mu')\) is \(T=C^{-1/2}M_{\rm fine}C^{-1/2}\); the coarse subspace is spanned by \(C^{1/2}e_{c_y}\). Reflection positivity holds as in report (for a reflection pairing disjoint block halves, \(C_{A,\theta A}=N^{-1}J\succeq0\)). Fourier diagonalization over the block cycle gives:
- non-zero mode \(j\ne0\): \(C=I_2\), \(M_j=\rho I_2+\beta_j\begin{pmatrix}1&1\\1&1\end{pmatrix}\), \(\beta_j=\frac1{N(3N-2V)}|\widehat{\mathbf 1}_{S}(\theta_j)|^2\le\gamma=\frac{V^2}{N(3N-2V)}=\rho r\); blocks \(A_j=D_j=\rho+\beta_j\), \(C_j=\beta_j\); \(\kappa_j=\beta_j^2/(\rho+\beta_j)^2\), \(L_j=\beta_j^2/(\rho+\beta_j)\);
- constant sector \(j=0\): \(A=(\rho+\gamma)/2=\rho(1+r)/2\), \(D=(5\rho+\gamma)/6=\rho(5+r)/6\), \(C^2=(\rho-\gamma)^2/12=\rho^2(1-r)^2/12\). Hence
\[
\kappa_0=\frac{C^2}{AD}=\frac{(1-r)^2}{(1+r)(5+r)}=f(\rho),\qquad
L_*=\frac{C^2}{A}=\frac{\rho(1-r)^2}{6(1+r)},\qquad
\alpha_D=\frac1D=\frac{6}{\rho(5+r)}.
\]
Since \(\beta_j\le\gamma\), \(\kappa_j\le r^2/(1+r)^2\le f(\rho)\) for \(r\le1/3\) (indeed \(\rho\le1/2\Rightarrow r\le1/4\)); and \(f(\rho)-r^2/(1+r)^2=(1-3r)(1+2r)/[(1+r)^2(5+r)]\ge0\). The constant mode also maximizes \(L_j\) (checked directly: \(L_0/(\max_{j\ne0}L_j)= (1-r)^2/(6r^2)>1\) on \(0<r\le1/4\)) and minimizes \(D_j\) (since \(D_0=\rho(5+r)/6\le\rho\le D_j\)). Thus all three global quantities \(\kappa,L_*,\alpha_D\) are given exactly by (0.7), and \(\kappa=\alpha_DL_*\) holds exactly (upper fibre bound attained in (2.1)). Moreover \(f'(r)<0\) on \((0,1)\) (numerator \(8(r+2)(r-1)\)), \(dr/d\rho=3/(3-2\rho)^2>0\), so \(f\) is strictly decreasing in \(\rho\in(0,1/2]\). At \(\rho=1/16\), \(r=1/46\), giving \(f=675/3619\), \(L_*=675/69184\), \(\alpha_D=1472/77\), all exact Fractions checked in `checks.py §C`.

**Dense verification (`NUMERICAL`).** `checks.py §C` builds \(T=C^{-1/2}M_{\rm fine}C^{-1/2}\) explicitly (no Fourier shortcut) and computes \(A,C,D\) and the generalized eigenvalues of \(C^*A^{-1/2}\) etc. for \((N,V)\in\{(4,1),(4,2),(6,1),(6,2),(8,1),(8,2),(12,1),(16,1)\}\). Maximum errors vs (0.7): \(|\kappa-\text{closed}|\le6.9\times10^{-15}\), \(|L_*-L_{*,\rm closed}|\le7.6\times10^{-16}\); \(\lambda_{\min}(D)=D_0\) to \(10^{-8}\); (2.1) and \(\lambda_+\le\tau\) hold. Table (exact values from Fractions; dense matches):

| \(N\) | \(V\) | \(\rho\) | \(\kappa=f(\rho)\) | \(L_*\) | \(\alpha_D\) |
|---:|---:|---:|---:|---:|---:|
| 4 | 1 | 1/4 | 0.144385026738 | 0.030681818182 | 4.705882 |
| 4 | 2 | 1/2 | 0.085714285714 | 0.037500000000 | 2.285714 |
| 6 | 1 | 1/6 | 0.163398692810 | 0.022977941176 | 7.111111 |
| 8 | 1 | 1/8 | 0.172737955347 | 0.018157114625 | 9.513514 |
| 16 | 1 | 1/16 | 0.186515612048 | 0.009756591119 | 19.116883 |

**Consequences.**
- For every fixed \(\rho\in(0,1/2]\), \(\kappa=f(\rho)>0\) is independent of \(n'\); on legal 4D tori \(\rho=(n/L)^4<1/16\), so \(\kappa>675/3619\) for every \(n,L\) and every rung with \(\rho\le1/16\). This is a positive reflection-positive non-Wilson Gaussian law with \(\alpha_D=O(1)\) (uniformly bounded fibre gap) and \(\tau=O(1)\) at fixed \(\rho\), so (2.1)/(2.2) apply with finite fibre factors: \(W=n'^2L_*=\Theta(n'^2)\) grows while \(n'^2\kappa=\Theta(n'^2)\) grows, and both \(W\le K\) and \(n'^2\kappa\le K'\) fail for every fixed \(K,K'\). The failure is genuine persistent leakage, not loss in the fibre equivalence.
- Exact constant-sector and chain check: at \(\rho=1/16\), \(A=47/1472,\ D=77/1472,\ C^2=675/1472^2\), \(\kappa=675/3619\), \(\alpha_D=1472/77\), \(L_*=675/69184\), \(W=n'^2\cdot675/69184\). The full-model coarse form used in report has \(B_c=1/31\) on the constant sector, giving \(c_0=B_c/A=1472/1457\), \(\beta_0=1472/1457\), \(\beta=77/62\), \(\delta^2=675/124\). Exact arithmetic verifies:
  \[
  \delta^2=\frac{\alpha_D\beta\kappa}{1-\kappa}
  =\frac{\alpha_D\beta_0\kappa}{(1-\kappa)^2}
  =\frac{675}{124},\qquad
  \delta^2\ge\frac{c_0}{\lambda_+}\kappa,\qquad
  \delta^2\ge\frac{c_0}{\lambda_+^2}L_*,
  \qquad
  \delta^2\le\frac{\alpha_D^2\beta}{1-\kappa}L_*,
  \]
  all as Fractions (`checks.py §B`). Thus (4.3) upper and report upper are both equalities here, and (4.4)-(4.6) hold; the RP constant sector is a sharp testbed for all constants in Theorem 3.

### 5.2 Local massive scalar reflection-positive Gaussian contrast (`NUMERICAL`)

To separate reflection positivity from persistent leakage, `checks.py §D` builds an exactly whitened 1D periodic massive scalar Gaussian field (\(\varphi\sim N(0,(m^2-\Delta)^{-1})\), coarse blocks of 2 sites, cube side \(n'\in\{2,4\}\), fine tori \(M=12,16\)), using the exact conditional projection representation \(T=n'^{-1}\sum_x(I-P'_x)\). The covariance is reflection-positive (minimum eigenvalue of the reflection submatrix \(G_{A,\theta A}\) is \(>0\) in all eight rows). Results:

| \(M\) | \(m^2\) | \(n'\) | \(\kappa\) | \(L_*\) | \(W=n'^2L_*\) | \(\lambda_{\min}(D)\) | \(\lambda_{\max}(D)\) |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 12 | 0.5 | 2 | 0.02124044 | 0.02705628 | 0.10822511 | 1.1905 | 1.3065 |
| 12 | 0.5 | 4 | 0.00275633 | 0.00319862 | 0.05117798 | 1.0997 | 1.1613 |
| 12 | 1.0 | 2 | 0.01549943 | 0.01854396 | 0.07417582 | 1.1250 | 1.2500 |
| 12 | 1.0 | 4 | 0.00222001 | 0.00250255 | 0.04004086 | 1.0636 | 1.1364 |
| 16 | 0.5 | 2 | 0.02170139 | 0.02834467 | 0.11337868 | 1.1905 | 1.3061 |
| 16 | 0.5 | 4 | 0.00305239 | 0.00349803 | 0.05596851 | 1.0997 | 1.1627 |
| 16 | 1.0 | 2 | 0.01627486 | 0.02008929 | 0.08035714 | 1.1250 | 1.2516 |
| 16 | 1.0 | 4 | 0.00290604 | 0.00322967 | 0.05167464 | 1.0636 | 1.1364 |

Both \(\kappa\) and \(L_*\) decrease when \(n'\) doubles (by factor \(\approx7\)-\(8\)), \(W\) stays bounded, and fibre factors stay \(O(1)\); (2.1) holds in every row. This is a local non-gauge reflection-positive family with decaying leakage, in contrast to the all-to-all RP block/fibre law. It is not a 4D SU(2) Wilson result; it confirms that the non-Wilson RP obstruction is specifically the nonlocal coherent-mode/all-to-all construction, not merely positivity/RP plus Gaussianity.

---

## 6. Consumer-chain reading and what is still missing

- **Exact bridge.** The consumer chain of earlier working reports needs \(\kappa_j\le K_2/n_{j-1}\) (or stronger \(n'^{-2}\)) at every rung \(j\). By (0.2), this follows from the weighted coherence bound \(W\le K\) plus the independent fibre gap \(\alpha_D\le(1-\delta)C_A^0\); conversely on fixed-aspect-ratio actual tori (where \(\lambda_+\le\tau\le a'\)), any M2 bound \(n'^2\kappa\le K'\) automatically yields \(W\le a'K'\). Thus, at the block level and on fixed aspect ratios, **weighted coherence and M2 are not two independent avenues**: they are the same statement up to the fibre factors \((\alpha_D,\tau)\), and the only additional input for the forward direction is the lower fibre gap. Our (0.6) adds the exact cross-parameter chain to \(\delta^2\) with factors \((c_0,\alpha_D,\tau,b_0)\).
- **What is not proved for actual Wilson.** For actual 4D SU(2) Wilson (top step or intermediate non-Wilson \(\mu^{(j)}\)): (i) all-\(g\), all-order bound on \(W\) or \(\kappa\) is `OPEN`; (ii) uniform lower fibre gap \(\alpha_D\le\alpha_0\) / \(\lambda_{\min}(D)\ge\lambda_0>0\) at intermediate rungs is `OPEN`; (iii) uniform coarse defect comparisons \(c_0>0\), \(b_0<\infty\), and \(\beta\) control at intermediate rungs are `OPEN` (as recorded in earlier working reports/report). No positivity/RP-only proof can supply them (RP Gaussian obstruction in §5.1). No top-tier/a candidate result actual-Wilson claim is made.
- **External context from report.** The report survey (2026-12-23 04:20Z) found no external 4D weak-coupling H2/SDPI/coherence theorem usable as an input; external sources there (Shoal issues #8/#11; an external public claim package `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6`, Apache-2.0; Alpöge-Sussman cite-only; rStation, Francescato, Goldstein-Guevara, etc.) are context/statement-fidelity only. No external file was copied or used to establish any inequality here; all finite-dimensional algebra was independently derived and checked.

---

## 7. Status ledger

| Claim | Label | Witness |
|---|---|---|
| Compression identity \(Q T^2Q-A^2=CC^*=Z^*Z\), \(Z=PTU=C^*\) | `PROVED` | §1; exact Fractions `checks.py §A` |
| Fibre sandwich \((1/\lambda_+)L_*\le\kappa\le\alpha_DL_*\), \(\lambda_+\le\tau\), and \(W=n'^2L_*\) version | `PROVED` | §2.1; random blocks + exact sharp examples `checks.py §A-B` |
| Sharpness of both fibre constants | `PROVED` exact rational | `T1_sharp`, `T2_sharp` (`checks.py §B`); strict `T3_mixed` |
| Threshold equivalence \(W\le K\)+\(\alpha_D\le\alpha_0\Rightarrow n'^2\kappa\le\alpha_0K\); \(n'^2\kappa\le K'\)+\(\tau\le\tau_0\Rightarrow W\le\tau_0K'\) | `PROVED` | §2.1 |
| Direct criterion \(L_*\le K_0/n'^2\iff Q T^2Q-A^2\preceq(K_0/n'^2)A\iff W\le K_0\) | `PROVED` | §3; (1.6) |
| Direct criterion without fibre gap ⇏ M2; M2 without upper fibre factor ⇏ direct criterion | `COUNTEREXAMPLE` (strict PD exact blocks) | S1, S2 §2.3, `checks.py §B` |
| Exact three-way chain \(c_0\kappa/\lambda_+\le\delta^2\le\alpha_D\beta\kappa/(1-\kappa)\); combined \(W\) sandwich (4.4)-(4.6) | `PROVED` | §4; exact scalar & RP constant sector `checks.py §B`; random 4×4 chain `checks.py §A` |
| Equivalence of \(W=O(1)\), \(n'^2\kappa=O(1)\), \(\delta^2=O(n'^{-2})\) under uniform \(\alpha_D,c_0^{-1},b_0,\tau,\kappa<1\) | `PROVED` conditional on those uniform inputs | §4.3 |
| RP Gaussian block/fibre law exact \(\kappa=f(\rho),L_*,\alpha_D\) and monotonicity | `PROVED` closed form; `NUMERICAL` dense | §5.1; `checks.py §C`; dense error \(<7\times10^{-15}\) |
| RP Gaussian persistent leakage: \(\kappa>675/3619\) uniformly for legal 4D \(\rho<1/16\); \(W=\Theta(n'^2)\); finite fibre factors | `PROVED` arithmetic + `COUNTEREXAMPLE` to RP-only M2/W | §5.1; `checks.py §B-C` |
| RP constant-sector \(\delta^2=675/124\), equality in upper chain bound at \(\rho=1/16\) | `PROVED` exact Fractions | §5.1; `checks.py §B` |
| Local massive scalar RP Gaussian: \(\kappa,W\) decay/bounded, fibre factors \(O(1)\) | `NUMERICAL` dense float | §5.2; `checks.py §D` |
| Actual 4D SU(2) Wilson \(W\le K\), \(n'^2\kappa\le K'\), \(\delta^2=O(n'^{-2})\) all-\(g\)/all-order/all-tower; uniform \(\alpha_D\) on tower | `OPEN` | §3, §6; earlier working reports/report ledger |

---

## 8. Files and reproduction

All files in `[redacted]/yang-mills/the working archive`; pure Python 3 stdlib; no third-party packages; no shared files touched.

- `REPORT.md` - this report.
- `checks.py` - 526 assertions, 0 FAIL, ~4.3 s (`python3 checks.py > checks.log`):
  - **§A**: exact rational 4×4 SPD block check of (1.6); exact operator inequalities and numerical fibre sandwich on 40 deterministic rational random 4×4 blocks, plus mixed block `T3_mixed`; 25 deterministic random 4×4 block chain checks with \(B_c=I\) for (4.3)-(4.6).
  - **§B**: exact Fraction sharpness blocks `T1_sharp`, `T2_sharp`, `T3_mixed`; exact S1/S2 families at \(n'=4,8,16,64\); exact scalar chain equalities; exact RP constant-sector Fractions at \(\rho=1/16\).
  - **§C**: exact closed forms and monotonicity for the RP Gaussian family; explicit dense whitened computations for 8 \((N,V)\) cases matching closed forms to \(<7\times10^{-15}\); fibre bounds on dense operators.
  - **§D**: dense local massive scalar reflection-positive Gaussian contrast for \(M=12,16\), \(m^2=0.5,1\), \(n'=2,4\), including reflection-positivity submatrix check and fibre bounds.
- `checks.log` - captured output of the above (`report ALL CHECKS PASS: 526 assertions, 0 FAIL`).

**Limitations.** (i) §A/§B/§C closed forms are exact rational/algebraic; dense RP and local-scalar tables are floating-point (`NUMERICAL`), not interval-certified. (ii) S1/S2 and sharpness blocks are abstract positive block operators, not actual Wilson measures; they prove logical non-implications for block algebra only. (iii) The RP Gaussian block/fibre law is nonlocal and non-Wilson; it refutes positivity/RP/coarse-law-only routes, not actual SU(2) Wilson. (iv) The local scalar Gaussian testbed is non-gauge, first-chaos linear functions only, 1D; it is a contrast test for RP/local behaviour, not a Wilson estimate. (v) No actual 4D SU(2) Wilson bound or continuum/mass-gap claim is proved; the actual-Wilson targets remain `OPEN`.

**Bottom line.** Making the equivalence exact gives the sharp fibre-factor sandwich
\[
\frac{1}{\lambda_{\max}(D)}L_*\le\frac{1}{\tau}L_*\le\kappa\le\alpha_DL_*,
\]
equivalently \((1/\lambda_{\max}(D))W/n'^2\le\kappa\le\alpha_D W/n'^2\); the direct compressed-operator criterion \(L_*\le K_0/n'^2\) is exactly the weighted coherence bound \(W\le K_0\) via \(Q T^2Q-A^2=CC^*\), equivalent to M2 up to \((\alpha_D,\tau)\), and refuted as a fibre-free criterion by exact strict-PD blocks S1/S2. Combined with the cross-parameter bounds it yields the exact chain with \(c_0,\alpha_D,\tau\). Non-Wilson RP leakage is persistent in the block/fibre Gaussian (\(\kappa>675/3619\), \(W=\Theta(n'^2)\)) and decays in the local massive scalar RP testbed; actual Wilson remains `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
