# report - R2 Referee/Replication: Weighted coherence (W) vs M2 and compressed Schur

**Slot:** report (R2 Referee/Replication, Opening 15) · **Wave:** report · **Date:** 2026-12-23.
**Checks:** `checks.py` → `checks.log` (**650 PASS / 0 FAIL**; exact `Fraction` arithmetic plus deterministic double-precision checks).
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `QUOTE`, `OPEN`.

---

## 0. Verdict card (at a glance)

1. **Exact weighted-coherence ↔ M2 equivalence with explicit fibre factors (`PROVED`, sharp).** In the block decomposition \(T=L'=\begin{pmatrix}A&Z^*\\ Z&D\end{pmatrix}\) on \(H_c\oplus H_v\), set
   \[
   \Lambda:=\|A^{-1/2}Z^*ZA^{-1/2}\|
   =\sup_{g\ne0}\frac{\|C^*g\|^2}{\langle g,Ag\rangle}
   =\sup_{g\ne0}\frac{\|\sum_xw_x(g)\|^2}{n'^8A(g)},\qquad
   C_W:=n'^2\Lambda\quad(d=4),
   \]
   \[
   \kappa:=\|A^{-1/2}Z^*D^{-1}ZA^{-1/2}\|,\qquad
   \lambda_D:=\lambda_{\min}(D),\quad \Lambda_D:=\lambda_{\max}(D),\quad
   \alpha_D:=\|D^{-1}\|=\frac1{\lambda_D}.
   \]
   Then exactly
   \[
   \boxed{\ \frac{\Lambda}{\Lambda_D}\le\kappa\le\frac{\Lambda}{\lambda_D}=\alpha_D\Lambda,
   \qquad
   \frac{C_W}{\Lambda_D}\le n'^2\kappa\le\alpha_D C_W\ }
   \tag{0.1}
   \]
   and, on a legal torus of fine side \(2L\), \(D\preceq T\preceq c_0^{\rm vol}I\) with \(c_0^{\rm vol}:=|X'|/n'^4=(L/n)^4\), so \(\Lambda\le c_0^{\rm vol}\kappa\) and
   \[
   \boxed{\ \frac{C_W}{c_0^{\rm vol}}\le n'^2\kappa\le\alpha_D C_W\ } \tag{0.2}
   \]
   (`PROVED`, §1; exact checks `checks.py §A`). Consequently, **uniform weighted coherence** \(C_W\le K\) plus a **uniform fibre gap** \(\alpha_D\le\alpha_0\) implies M2 \(n'^2\kappa\le\alpha_0K\); conversely **uniform M2** \(n'^2\kappa\le K\) implies \(C_W\le c_0^{\rm vol}K\) (on fixed-aspect tori \(c_0^{\rm vol}\) is bounded). Both constants in (0.2) are sharp in the class of positive blocks: exact block families \(S_1,S_2\) attain equality and show \(\alpha_D\) and \(c_0^{\rm vol}\) cannot be dropped (`PROVED`/`COUNTEREXAMPLE` to factor-free equivalence; §1.3).

2. **Exact role of \(c_0,\alpha_D,\tau\) (`PROVED`; referee clarification).** The opening shorthand “(c0, alpha_D, tau)” conflates two distinct constants: the volume upper bound \(c_0^{\rm vol}=(L/n)^4\) and a **lower coarse comparability** constant \(c_0^{B_c}\) in \(B_c\succeq c_0^{B_c}A\). For the cross parameter \(\delta^2=\|D^{-1}Z^*S^{-1}B_c^{1/2}\|^2\) (\(S=A-Z^*D^{-1}Z\)) with \(\beta_0=\|A^{-1/2}B_cA^{-1/2}\|\),
   \[
   \delta^2\le\frac{\alpha_D\beta_0}{(1-\kappa)^2}\kappa
   \qquad(\kappa<1),
   \qquad
   \delta^2\ge\frac{c_0^{B_c}}{\tau}\kappa\quad\text{if }B_c\succeq c_0^{B_c}A,\ \tau\ge\lambda_{\max}(T)\text{ or }\|T\|
   \tag{0.3}
   \]
   (`PROVED`; scalar 2×2 exact check `checks.py §A2`). Since \(\|T\|\le c_0^{\rm vol}\) **identically** on legal tori, \(\tau\) is not an independent fibre factor: one may take \(\tau=c_0^{\rm vol}\). Thus the complete constant set for the chain \(\Lambda\leftrightarrow\kappa\leftrightarrow\delta^2\) is \((c_0^{\rm vol},\alpha_D,c_0^{B_c})\) with \(c_0^{\rm vol}\) upper-bounding \(D,T\) and \(c_0^{B_c}\) lower-bounding \(B_c/A\). Writing both constants as “\(c_0\)” is an erreur de plume with content: they have opposite monotonicity and one is automatic while the other is an open Wilson input.

3. **Direct compressed-operator criterion: valid as an identity, refuted as a free criterion from compression data alone (`PROVED` + `COUNTEREXAMPLE`).** With \(S:=A-Z^*D^{-1}Z\),
   \[
   Z^*Z=QT^2Q-A^2,\qquad
   S=A^{1/2}(I-A^{-1/2}Z^*D^{-1}ZA^{-1/2})A^{1/2},\qquad
   \kappa=1-\lambda_{\min}(A^{-1/2}SA^{-1/2}).
   \tag{0.4}
   \]
   Hence the **direct leakage/compressed criterion**
   \[
   \text{(D2)}\quad \Lambda\le\frac{K}{n'^2}
   \iff QT^2Q-A^2\preceq\frac{K}{n'^2}A
   \iff \Big\|\sum_xw_x(g)\Big\|^2\le K\,n'^6A(g)\ \forall g
   \tag{0.5}
   \]
   is exactly the weighted-coherence inequality with \(K=C_W\), and the **compressed Schur criterion** is
   \[
   \text{(M2)}\quad \kappa\le\frac{K}{n'^2}
   \iff S\succeq\Big(1-\frac{K}{n'^2}\Big)A.
   \tag{0.6}
   \]
   (D2) + uniform \(\alpha_D\) implies (M2); (M2) implies (D2) with \(K\le c_0^{\rm vol}K_{\!M2}\). The resolved capacity form \(S_c(\alpha)=A-Z^*(D-\alpha I)^{-1}Z\) satisfies the exact resolvent sandwich \(Z^*D^{-1}Z\preceq Z^*(D-\alpha I)^{-1}Z\preceq(1-\alpha/\lambda_D)^{-1}Z^*D^{-1}Z\) (`checks.py §F`). **But** the two compressed operators \(QTQ=A\) and \(QT^2Q=A^2+Z^*Z\) do **not** determine \(\kappa\): the exact blocks \(H_c=\mathbb R\), \(H_v=\mathbb R^2\), \(A=1\), \(D=\operatorname{diag}(1,4)\), \(Z_1=(1/2,0)^T\), \(Z_2=(0,1/2)^T\) both have \(T\succ0\), \(QTQ=1\), \(QT^2Q=5/4\), but \(\kappa_1=1/4\) and \(\kappa_2=1/16\) (`COUNTEREXAMPLE`, `checks.py §B`). A direct criterion must therefore retain \(D^{-1}\)/a fibre factor \(\alpha_D\); it cannot be read off from compressions of \(T,T^2\) alone.

4. **Exact channel checks: (D2)/(W) survive both known raw-coherence obstructions (`PROVED` exact Fractions).**
   - 4D product-Gaussian trial \(g(c)=c^2-1\): \(R_{\rm coh}=(2/3)n'^3\) (kills raw \(R_{\rm coh}\le Cn'^2\)), but \(A=(2n'+1)/n'\), \(\Lambda=1/[2n'(2n'+1)]\), \(C_W=n'/(4n'+2)\nearrow 1/4\), and \(v=Zg=-(d^2-1)/(2n')\) is an eigenvector of \(D\) with eigenvalue \(d_0=(2n'+1)/(2n')\), giving \(\kappa_{\rm trial}=\Lambda/d_0=1/(2n'+1)^2=1/(4n'^2)+O(n'^{-3})\) (`checks.py §C`; sharp two-sided equality on this vector).
   - Wilson single-coarse-plaquette \(V_1/V_2\): \(A_0(g)=((n'+2)^2-1)/n'^2=(n'+1)(n'+3)/n'^2\to1\) (independently enumerated at \(n'=4\): 560 touching anchors, \(A_0=35/16\)); \(C_{W,1}=N_1/(n'^6A_0)\to0\); \(C_{W,2}=N_2/(n'^6A_0)\to1/64\), while \(R_{\rm coh}^{(2)}/n'^2\sim n'\to\infty\); graded \(R_{\rm gr}/n'^2=22.117575\) at \(n'=2048,\beta_W=1/100\) (`checks.py §D`). The \(n'^{-2}\) exponent is saturated in \(\Lambda\) by the \(V_2\) flat-face channel; the finite-order \(\kappa\) lower-bound sharpness remains `PROVED-CONDITIONAL` on isolating the same-parity \(w^{(1)}\)-\(w^{(3)}\) cross term (as flagged in report).

5. **Non-Wilson RP persistent leakage replicated exactly (`PROVED`/`COUNTEREXAMPLE` to generic positivity/RP).** In the report all-to-all reflection-positive Gaussian block/fibre law (\(\rho=1/16\)): \(A=47/1472\), \(C^2=675/1472^2\), \(D=77/1472\), \(\kappa=675/3619=0.186515612\ldots\), \(\Lambda=675/69184=0.009756591\ldots\), \(\alpha_D=1472/77=19.116883\ldots\), with equality \(\kappa=\alpha_D\Lambda=\Lambda/D\) (`checks.py §E`). \(\kappa,\Lambda\) are independent of \(N,n'\); \(\lambda_D=D>0\) is bounded below, so the failure is **not** a fibre-degeneracy artifact: both weighted coherence (\(C_W=n'^2\Lambda\to\infty\)) and M2 fail together. Varying \(\rho\) gives exact \(\kappa(\rho)>0\) for every \(0<\rho<1\) (table §4), vanishing only at the degenerate \(\rho=1\). By contrast, the local product-Gaussian trial has \(\Lambda\sim1/(4n'^2)\), \(C_W\to1/4\) bounded. Positivity/RP/coarse-law alone cannot prove (W) or M2; finite-range locality (or Wilson-specific cancellation) is essential.

6. **Audit/errata ledger (`PROVED` corrections/clarifications; no actual-Wilson claim changed).**
   - Confirmed erratum to report: its \(A\to1/4\) and Wilson \(V_2\) quotient \(1/16\) are off by factor 4; correct \(A_0\to1\) and \(C_{W,2}\to1/64\) (report/090/085/137 all agree; independent enumeration here).
   - report's abstract \(S_1,S_2\) blocks are valid counterexamples to factor-free equivalence; its phrase “not equivalent to M2” must be read with the fixed-aspect legal-torus qualification. On legal tori with aspect bounded, (W) and M2 are equivalent **provided** \(\alpha_D\) is uniformly bounded; M2⇒(W) needs no \(\alpha_D\) bound (only finite \(c_0^{\rm vol}\)). With unbounded \(\alpha_D\), \(S_1\) shows (W) can hold while M2 fails even with bounded \(c_0^{\rm vol}\); \(S_2\) shows M2 can hold while (W) fails only when \(c_0^{\rm vol}\) grows (growing aspect ratio).
   - Minor wording in report: equality \(\kappa=\Lambda(g)\) for a vector \(g\) iff \(Dv=v\) (\(v=C^*g\)), i.e. \(D\) has eigenvalue 1 on the direction of \(v\), not necessarily \(D=I\) globally.
   - Symbol collision: \(W\) in report/136 is the undressed norm \(\Lambda\), while the “weighted coherence constant” is \(C_W=n'^2\Lambda\) (report/085 call it \(C_{\rm wc}\)); all formulas agree once \(n'^{2d-2}=n'^6\) is kept explicit. Recommend publishing only \((C_W,\Lambda,\kappa,\alpha_D,c_0^{\rm vol})\) with their displayed definitions.
   - Nothing here proves or refutes actual 4D SU(2) Wilson (W)/(D2)/M2; all actual-Wilson conclusions remain `OPEN`.

7. **External integration (report survey).** No external source in `the working archive` supplies a 4D weak-coupling estimate for (W), (D2), compressed Schur/M2, or a local non-Wilson RP counterexample. The nearest external items are provenance/statement-architecture only: the an external public claim October existence package (Apache-2.0, pin `319ecd5…`; no unique limit, no gap), Shoal verification protocol/issues #8/#11, Alpöge-Sussman (cite only, no licence; SU(2), subsequential, one observable), 3D abelian-Higgs Lean (not 4D pure YM), and claimed purity/strong-coupling comparators. None is used as a mathematical hypothesis here. Credits in §7.

---

## 1. Exact normal form and fibre-factor equivalence (`PROVED`)

### 1.1 Setup and identities

Let \(\mu'\) be a probability measure on the fine torus, \(U:L^2(\mu^c)\to L^2(\mu')\) the coarse lift, \(Q=UU^*\), \(P=I-Q\), \(Jg=g\circ c\), \(T=L'=n'^{-4}\sum_x(I-P'_x)\) on \(H_c\oplus H_v\). Write (coarse-first)
\[
T=\begin{pmatrix}A&Z^*\\ Z&D\end{pmatrix},\qquad Z=P T U:H_c\to H_v,\qquad
w_x(g)=PP'_xJg,\qquad Zg=P T Jg=-\frac1{n'^4}\sum_xw_x(g).
\]
(The identity \(Zg=-n'^{-4}\sum_xw_x(g)\) is `QUOTE` report Lemma 1.1; exact checks in report/129 and §1 here via the compressed-square identity.) Since \(T^2=\begin{pmatrix}A^2+Z^*Z&*\\ *&*\end{pmatrix}\),
\[
Z^*Z=QT^2Q-A^2\qquad(PROVED).
\tag{1.1}
\]
On the mean-zero coarse space where \(A\succ0\) and in the positive regime \(T\succ0\) (so \(D\succ0\)),
\[
\Lambda=\|A^{-1/2}Z^*ZA^{-1/2}\|=\|ZA^{-1/2}\|^2
=\sup_{g\ne0}\frac{\|Zg\|^2}{\langle g,Ag\rangle}
=\sup_{g\ne0}\frac{\|\sum_xw_x(g)\|^2}{n'^8A(g)},
\tag{1.2}
\]
\[
\kappa=\|A^{-1/2}Z^*D^{-1}ZA^{-1/2}\|=\|D^{-1/2}ZA^{-1/2}\|^2
=\sup_{g\ne0}\frac{\langle Zg,D^{-1}Zg\rangle}{\langle g,Ag\rangle}.
\tag{1.3}
\]
The weighted coherence inequality in the form used by report/085/088 is
\[
\text{(W)}_{K}:\quad \|\sum_xw_x(g)\|^2\le K\,n'^6A(g)\quad\forall g
\iff C_W:=n'^2\Lambda\le K\quad(d=4).
\tag{1.4}
\]
M2 is \(\kappa\le K/n'^2\) (or \(K_{\!M}/n^2=4K_{\!M}/n'^2\) in coarse-side units).

### 1.2 Proof of (0.1)-(0.2)

Since \(T\succeq0\) and \(T=n'^{-4}\sum_{x\in X'}(I-P'_x)\) with each \(I-P'_x\preceq I\), we have
\[
0\preceq D\preceq T\preceq c_0^{\rm vol}I,\qquad c_0^{\rm vol}:=\frac{|X'|}{n'^4}=\Big(\frac{L}{n}\Big)^4
\tag{1.5}
\]
(\(|X'|=(2L)^4\), \(n'=2n\); `PROVED`). Hence \(\lambda_D I\preceq D\preceq\Lambda_D I\) with \(\Lambda_D\le c_0^{\rm vol}\), and \(\Lambda_D^{-1}I\preceq D^{-1}\preceq\lambda_D^{-1}I=\alpha_D I\). Inserting this Loewner sandwich between \(Z^*\) and \(Z\) and multiplying by \(A^{-1/2}\) on both sides gives
\[
\Lambda_D^{-1}A^{-1/2}Z^*ZA^{-1/2}\preceq A^{-1/2}Z^*D^{-1}ZA^{-1/2}\preceq\lambda_D^{-1}A^{-1/2}Z^*ZA^{-1/2}.
\]
Taking operator norms yields \(\Lambda/\Lambda_D\le\kappa\le\alpha_D\Lambda\); multiplying by \(n'^2\) and using \(\Lambda_D\le c_0^{\rm vol}\) gives (0.1)-(0.2). ∎

Because \(D^{-1}\succeq\Lambda_D^{-1}I\), also \(\alpha_D^{-1}\kappa\le\Lambda\le c_0^{\rm vol}\kappa\). Exact random-block checks: 40 rational blocks with diagonal SPD \(A,D\) and full \(Z\), all exact Loewner certificates pass (0 violations); max numerical \(\kappa/(\alpha_D\Lambda)=1.000000000000\), max \((\Lambda/\Lambda_D)/\kappa=0.9601\) on that sample (the latter equality requires aligned eigenvector) (`checks.py §A`).

**Uniform equivalence statement (`PROVED`).**
- If \(C_W\le K\) uniformly and \(\alpha_D\le\alpha_0\) uniformly, then \(n'^2\kappa\le\alpha_0K\) uniformly (M2).
- If \(n'^2\kappa\le K\) uniformly, then \(C_W\le c_0^{\rm vol}K\); on any fixed-aspect-ratio family \(c_0^{\rm vol}\) is bounded, so (W) holds uniformly. No \(\alpha_D\) control is needed in this direction.
- Conversely M2 does **not** imply (W) uniformly if the aspect ratio is unbounded (so \(c_0^{\rm vol}\to\infty\)); (W) does **not** imply M2 if \(\alpha_D\) is unbounded.

### 1.3 Sharpness and the roles of \(\alpha_D\) and \(c_0^{\rm vol}\)

All checks exact rational (`checks.py §A`).

- **Upper factor \(\alpha_D\) is attained:** scalar block \(A=1\), \(Z=\lambda\), \(D=\lambda\) gives \(\Lambda=\lambda^2\), \(\kappa=\lambda\), so \(\kappa/\Lambda=1/\lambda=\alpha_D\).
- **Volume factor \(c_0^{\rm vol}\) is attained:** scalar block \(A=1\), \(Z=1\), \(D=c_0\) gives \(\Lambda=1\), \(\kappa=1/c_0=\Lambda/D\), so \(\Lambda/\kappa=c_0\).
- **\(S_1\) (bounded \(C_W\), failing M2, bounded \(c_0^{\rm vol}\) possible):** \(A=1\), \(Z=1/(2n')\), \(D=1/n'^2\). Then \(C_W=n'^2\Lambda=1/4\) bounded, \(\alpha_D=n'^2\to\infty\), and \(\kappa=1/4\) is constant - M2 fails for every fixed \(K\). Here \(D\le1\), so a fixed \(c_0^{\rm vol}\ge1\) does not rule it out; unbounded \(\alpha_D\) is genuinely necessary. This is the strict-positive version of report \(S_1\) (`det T>0`, checked SPD).
- **\(S_2\) (M2 holds, weighted fails; needs growing volume):** \(A=1\), \(Z=1\), \(D=n'^2\). Then \(\kappa=1/n'^2\) (M2 holds with constant 1), \(\alpha_D=1/n'^2\), but \(C_W=n'^2\to\infty\) (weighted fails). Here \(D=n'^2\le c_0^{\rm vol}\) forces \(c_0^{\rm vol}\ge n'^2\), i.e. growing aspect ratio; on fixed-aspect legal tori this block violates the geometric bound \(D\le c_0^{\rm vol}\).
- **Cross/\(\delta^2\) exact scalar check:** \(T=\begin{pmatrix}3/10&1/5\\1/5&4/5\end{pmatrix}\), \(B_c=1/4\): \(S=2/5\), \(\kappa=1/6\), \(\delta^2=1/4\), \(\alpha_D=5/4\), \(\beta_0=5/6\), and (0.3) upper bound \(=\frac54\cdot\frac56\cdot\frac16/(\frac56)^2=\frac14=\delta^2\) equality; with \(c_0^{B_c}=5/6\), \(\tau=1\ge\|T\|\) (`T\preceq I` checked), lower bound \((5/6)(1/6)=5/36\le1/4\) (`checks.py §A2`).

---

## 2. Direct compressed-operator / compressed-Schur criterion (proof and refutation)

The identity (1.1) makes the direct leakage criterion (D2) fully equivalent to a statement about the two compressions \(QTQ=A\) and \(QT^2Q\):
\[
\Lambda\le\frac{K}{n'^2}\iff
QT^2Q-A^2\preceq\frac{K}{n'^2}A
\iff
QT^2Q\preceq A^2+\frac{K}{n'^2}A.
\tag{2.1}
\]
The exact Schur data satisfy
\[
S=A-Z^*D^{-1}Z=A^{1/2}(I-K_A)A^{1/2},\qquad
K_A:=A^{-1/2}Z^*D^{-1}ZA^{-1/2},
\]
so
\[
\kappa=\|K_A\|=1-\lambda_{\min}(A^{-1/2}SA^{-1/2}),
\qquad
\kappa\le\frac{K}{n'^2}\iff S\succeq\Big(1-\frac{K}{n'^2}\Big)A.
\tag{2.2}
\]
For \(0<\alpha<\lambda_D\), \(S_c(\alpha)=A-Z^*(D-\alpha I)^{-1}Z\) obeys
\[
Z^*D^{-1}Z\preceq Z^*(D-\alpha I)^{-1}Z
\preceq \frac{1}{1-\alpha/\lambda_D}Z^*D^{-1}Z
\tag{2.3}
\]
(exact Loewner checks on 53 random rational blocks, `checks.py §F`), hence \(S_c(\alpha)\succeq(1-\kappa/(1-\alpha/\lambda_D))A\).

**What is proved vs refuted.**
- **Proved (`PROVED`):** (2.1)-(2.3) are identities; (D2) is exactly weighted coherence \(C_W\le K\) and is strictly weaker than the dead raw coherence \(R_{\rm coh}\le Cn'^2\) (product Gaussian and Wilson \(V_2\) pass it; §3). (D2)+uniform \(\alpha_D\) proves M2.
- **Refuted (`COUNTEREXAMPLE`):** any claim that the compressed operators \(QTQ\) and \(QT^2Q\) alone decide M2. On \(H_c=\mathbb R,H_v=\mathbb R^2\), \(A=1,D=\operatorname{diag}(1,4)\):
  \[
  Z_1=\binom{1/2}{0}:\quad T_1=\begin{pmatrix}1&1/2&0\\1/2&1&0\\0&0&4\end{pmatrix}\succ0,\quad \kappa_1=\frac14;
  \]
  \[
  Z_2=\binom{0}{1/2}:\quad T_2=\begin{pmatrix}1&0&1/2\\0&1&0\\1/2&0&4\end{pmatrix}\succ0,\quad \kappa_2=\frac1{16}.
  \]
  Both have \(Z_i^*Z_i=1/4\), \(A=1\), hence \(QTQ=1\) and \(QT^2Q=1+1/4=5/4\), but \(\kappa\) differs by factor 4. Exact check `checks.py §B`. The missing datum is the orientation of \(Z\) relative to \(D^{-1}\), i.e. exactly the fibre factor \(\alpha_D\) or the operator \(D^{-1}\).
- **Not a free theorem:** for actual Wilson, (D2) / (2.1) remains `OPEN`; no positivity/RP argument can supply it (counterexample §4).

---

## 3. Exact local and Wilson channel replication (`PROVED` Fractions)

### 3.1 4D product Gaussian \(g=c^2-1\)

Fine iid \(N(0,1)\) variables \(\phi_0,\phi_1\), \(c=(\phi_0+\phi_1)/\sqrt2\), \(d=(\phi_1-\phi_0)/\sqrt2\). Then (`checks.py §C`):
\[
w_+=\frac{2cd+d^2-1}{4},\quad w_-=\frac{-2cd+d^2-1}{4},\quad
\|w_\pm\|^2=\frac38,\quad \|w_++w_-\|^2=\frac12,
\]
\[
D_{\rm coh}=\sum_x\|w_x\|^2=\frac34n'^3,\quad
R_{\rm coh}=\frac{2}{3}n'^3,\quad
A=\frac{2n'+1}{n'},\quad
\Lambda=\frac{1}{2n'(2n'+1)},\quad
C_W=\frac{n'}{4n'+2}\nearrow\frac14.
\]
The vector \(v=Zg=-n'^{-4}\sum_xw_x=-(d^2-1)/(2n')\) is a \(D\)-eigenvector with eigenvalue
\[
d_0=\frac{2n'+1}{2n'}=1+\frac1{2n'},\qquad
\kappa_{\rm trial}=\frac{\Lambda}{d_0}=\frac{1}{(2n'+1)^2}=\frac{1}{4n'^2}+O(n'^{-3}).
\]
Values:

| \(n'\) | \(R_{\rm coh}\) | \(A\) | \(\Lambda\) | \(C_W\) | \(\kappa_{\rm trial}\) | \(d_0\) |
|---:|---:|---:|---:|---:|---:|---:|
| 4 | 42.666667 | 2.25 | 0.01388889 | 0.22222222 | 0.01234568 | 1.125 |
| 8 | 341.333333 | 2.125 | 0.00367647 | 0.23529412 | 0.00346021 | 1.0625 |
| 16 | 2730.666667 | 2.0625 | 0.00094697 | 0.24242424 | 0.00091827 | 1.03125 |
| 64 | 174762.666667 | 2.015625 | 0.00006056 | 0.24806202 | 0.00006009 | 1.0078125 |

### 3.2 Wilson single-coarse-plaquette \(V_1/V_2\) arithmetic

For \(g=\chi_{1/2}(V_{\partial[0,2]^2})\), \(n'=2n\), at \(\beta_W=0\) (`checks.py §D`):
\[
A_0(g)=\frac{(n'+2)^2-1}{n'^2}=\frac{(n'+1)(n'+3)}{n'^2}=1+\frac4{n'}+\frac3{n'^2}\to1.
\]
Independent anchor enumeration at \(n=2\) (coarse torus side \(L=8\), fine side 16, cube side 4) with the positively oriented base-site convention gives 560 touching anchors and \(A_0=35/16\). (The cube averages link variables whose positive-direction base site lies in its \(n'^d\) site block; the 8 loop links have 7 distinct bases, omitting centre (1,1) and unused corner (2,2), so planar anchors count \((n'+2)^2-1\).)

| \(n\) | \(n'\) | \(A_0\) | \(R_1\) | \(R_2/n'^2\) | \(C_{W,1}\) | \(C_{W,2}\) |
|---:|---:|---:|---:|---:|---:|---:|
| 2 | 4 | 35/16 | 17.1429 | 3.5714 | 0.01339 | 0.00558036 |
| 3 | 6 | 7/4 | 41.0526 | 5.5455 | 0.007165 | 0.00756448 |
| 4 | 8 | 99/64 | 76.0000 | 7.5333 | 0.004498 | 0.00891730 |
| 8 | 16 | 323/256 | 327.2727 | 15.5161 | 0.001361 | 0.01163409 |

Exact formulas: \(N_1=7n^4+2n^2\), \(D_1=n(5n+4)/4\), \(N_2=n'^4((n'-1)^2+n'^2)/128\), \(D_2=n'^2(2n'-1)/128\), \(R_2=n'^3-\frac12n'^2+\frac14n'+\frac18+\frac{1}{8(2n'-1)}\), \(C_{W,2}=N_2/(n'^6A_0)\to1/64\) from below, \(C_{W,1}\to0\). Graded at \(\beta_W=1/100,n'=2048\): \(R_{\rm gr}/n'^2=22.117575\) (matches quoted 22.1176), while \(C_{W,\rm gr}=[\beta^2N_1+\beta^4N_2]/(n'^6A_0)\to0\) at fixed \(\beta_W\) (asymptotically \(\beta_W^4/64\)). Thus the \(V_2\) channel saturates the weighted exponent with coefficient \(1/64\) but does not refute (D2); the dead quantity is \(R_{\rm coh}/n'^2\sim n'\to\infty\).

**Label note.** \(C_{W,2}\to1/64\) and \(R_2\) are unconditional exact arithmetic. Any deduced lower bound on \(\kappa\) for finite \(\beta_W\) is `PROVED-CONDITIONAL` on isolating the same-parity \(\beta_W^4\) cross term \(2\operatorname{Re}\langle\sum w^{(1)},\sum w^{(3)}\rangle\) (report).

---

## 4. Non-Wilson RP persistent leakage (`PROVED` exact Fractions; `COUNTEREXAMPLE` scope)

For the report all-to-all reflection-positive block/fibre Gaussian (\(\operatorname{Cov}=I_{2N}+N^{-1}J_{2N}\), spectrum \(\{1,3\}\), cube fraction \(\rho=V/N\), \(\gamma=\rho^2/(3-2\rho)\), \(r=\gamma/\rho=\rho/(3-2\rho)\)), the constant coarse/fibre sector has
\[
A=\frac{\rho+\gamma}{2},\quad C^2=\frac{(\gamma-\rho)^2}{12},\quad D=\frac{5\rho+\gamma}{6},
\]
\[
\kappa=\frac{C^2}{AD}=\frac{(1-r)^2}{(1+r)(5+r)},\qquad
\Lambda=\frac{C^2}{A}=\frac{\rho(1-r)^2}{6(1+r)},\qquad
\alpha_D=\frac1D.
\tag{4.1}
\]
At \(\rho=1/16\):
\[
A=\frac{47}{1472},\quad C^2=\frac{675}{1472^2},\quad D=\frac{77}{1472},\quad
\kappa=\frac{675}{3619}=0.186515612\ldots,\quad
\Lambda=\frac{675}{69184}=0.009756591\ldots,\quad
\alpha_D=\frac{1472}{77}=19.116883\ldots,
\]
with exact scalar-block equalities \(\kappa=\alpha_D\Lambda=\Lambda/D\) (`checks.py §E`). General-\(\rho\) table (`checks.py §E`):

| \(\rho\) | \(r\) | \(D=\lambda_D=\Lambda_D\) | \(\kappa\) | \(\Lambda\) | \(\alpha_D\) |
|---:|---:|---:|---:|---:|---:|
| 1/16 | 1/46 | 0.052310 | 0.18651561 | 0.00975659 | 19.116883 |
| 1/8 | 1/22 | 0.105114 | 0.17273796 | 0.01815711 | 9.513514 |
| 1/4 | 1/10 | 0.212500 | 0.14438503 | 0.03068182 | 4.705882 |
| 1/2 | 1/4 | 0.437500 | 0.08571429 | 0.03750000 | 2.285714 |
| 3/4 | 1/2 | 0.687500 | 0.03030303 | 0.02083333 | 1.454545 |
| 1 | 1 | 1.000000 | 0 | 0 | 1 |

At \(\rho=1/16\) (the legal-torus limit \(L=2n+4\), \(n'=2n\)), both \(\kappa\) and \(\Lambda\) are independent of \(N,n'\); \(D\) stays bounded below, so \(\alpha_D\) is finite, yet \(C_W=n'^2\Lambda\to\infty\) (e.g. \(2.4977\) at \(n'=16\), \(>10\) at \(n'=1024\)) and \(n'^2\kappa\to\infty\). Thus **both** (W) and M2 fail simultaneously in a positive, reflection-positive, uniformly bounded-covariance block law - the failure is genuine persistent leakage, not a soft vertical mode. The local product-Gaussian model has \(C_W\le1/4\) and \(\kappa_{\rm trial}=O(n'^{-2})\), isolating finite-range locality/Wilson dynamics as the missing structural property. This is not an actual SU(2) Wilson counterexample.

---

## 5. Referee audit, errata, and statement fidelity

| # | Item | Verdict | Evidence |
|---:|---|---|---|
| 1 | Exact equivalence (W)↔M2 up to \((c_0^{\rm vol},\alpha_D)\) with sharp constants | `PROVED` | §1; `checks.py §A` |
| 2 | Opening factor list “(c0, alpha_D, tau)” | clarified: \(c_0^{\rm vol}\) vs \(c_0^{B_c}\); \(\tau\) redundant (\(\|T\|\le c_0^{\rm vol}\)) | §0.2, §1; `checks.py §A2` |
| 3 | Compressed criteria (D2)/(M2) identities | `PROVED` | §2 (2.1)-(2.3); `checks.py §F` |
| 4 | Compressions \(QTQ,QT^2Q\) alone determine \(\kappa\) | `COUNTEREXAMPLE` | §2 exact \(3\times3\) pair \(\kappa=1/4\) vs \(1/16\); `checks.py §B` |
| 5 | report erratum \(A_0\to1/4\), \(V_2\) quotient \(1/16\) | confirmed wrong; correct \(A_0\to1\), \(C_{W,2}\to1/64\) | §3.2; `checks.py §D`; agrees report |
| 6 | report “(W) not equivalent to M2” | overbroad wording; exact on fixed-aspect legal tori with uniform \(\alpha_D\); \(S_1\) valid, \(S_2\) needs growing volume | §1.3; exact block checks |
| 7 | report “equality only where \(D=I\)” | minor wording: vectorwise equality iff \(Dv=v\) (\(v=Zg\)) | §1.2-1.3; scalar equality |
| 8 | Product-Gaussian trial \(\kappa_{\rm trial}=1/(2n'+1)^2\) | `PROVED`; derived via \(D\)-eigenvalue \(d_0=(2n'+1)/(2n')\) | §3.1; `checks.py §C` |
| 9 | Wilson \(V_2\) weighted constant \(\to1/64\); exponent sharp | `PROVED` arithmetic (channel); full \(\kappa\) lower bound `PROVED-CONDITIONAL` on \(w^{(1)}\)-\(w^{(3)}\) isolation | §3.2; `checks.py §D` |
| 10 | RP Gaussian persistent leakage \(\kappa=675/3619\), \(\Lambda=675/69184\) | `PROVED` exact; `COUNTEREXAMPLE` to positivity/RP-only proof | §4; `checks.py §E` |
| 11 | Actual SU(2) Wilson all-\(g\), all-order (W)/(D2)/M2, uniform \(\alpha_D\), tower laws | `OPEN` | no input closes them; report external survey none |

**Additional quantifier notes.** (i) report's \(W\le|X'|/n'^4=c_0^{\rm vol}\) trivial ceiling is consistent with \(\Lambda\le\Lambda_D\kappa\le c_0^{\rm vol}\kappa\); it is the same volume factor. (ii) The consumer-chain warning of report/141 is confirmed: proving M2 alone does not close diagonal H2; it needs the margin and tower hypotheses. (iii) In coarse-side units \(n\), all constants convert by \(K/n^2=4K/n'^2\) since \(n'=2n\).

---

## 6. OPEN items and blockers

1. **Actual-Wilson weighted coherence / direct criterion:** prove or refute \(\|\sum_xw_x(g)\|^2\le K n'^6A(g)\) for all real mean-zero coarse gauge-invariant \(g\), fixed small \(\beta_W>0\), all orders in \(\beta_W\), uniformly in legal torus side \(L\). `OPEN` (all current proofs are finite-order/channel/trial or abstract).
2. **Uniform fibre gap:** uniform \(\lambda_{\min}(D)\ge\lambda_0>0\) (equivalently \(\alpha_D\le\alpha_0\)) along the dyadic tower; known at product Haar/top leading order only; no all-tower proof in the audited corpus. `OPEN`.
3. **Uniform coarse comparability:** \(B_c\succeq c_0^{B_c}A\) and a sharp \(\tau\) bound for the lower \(\delta^2\leftrightarrow\kappa\) direction; \(\tau\le c_0^{\rm vol}\) is explicit but not sharp; \(c_0^{B_c}>0\) is `OPEN`.
4. **Local non-Wilson RP leakage:** only the nonlocal dense all-to-all RP Gaussian exhibits persistent \(\kappa,\Lambda\); existence of a local finite-range non-Wilson RP law with persistent leakage, or a proof that Wilson locality excludes it, is `OPEN`.
5. **All-order same-parity cross-term isolation** for the Wilson \(V_2\) finite-\(\beta_W\) lower constant (`PROVED-CONDITIONAL` part only). `OPEN`.
6. No blockers in the algebra/computation; `checks.py` reruns deterministically with pure stdlib. External survey (report) gives no new mathematical input; actual Clay problem untouched.

---

## 7. Files, reproduction, credits

**Files (all in `the working archive`):**
- `REPORT.md` - this verdict card.
- `checks.py` - pure Python 3 stdlib (no third-party imports); writes `checks.log`; sections §A (factor sandwich, sharpness, 40 random exact Loewner-certified blocks), §A2 (scalar \(\delta^2\) bounds), §B (same-compression different-\(\kappa\) counterexample), §C (product-Gaussian exact trial), §D (Wilson \(A_0,V_1,V_2\), touch enumeration), §E (RP Gaussian exact family), §F (compressed-Schur/capacity exact random identities).
- `checks.log` - captured output (`SUMMARY PASS=650 FAIL=0`).

Reproduce from `the working archive`: `python3 checks.py` (or `python3 -c "exec(open('checks.py').read())"`); no external files read.

**Credits and external provenance (as required):**
- report external survey `the working archive` (2026-12-23 snapshot) for verified external status; no external mathematical input used here.
- Shoal, `shoal/yang-mills-mass-gap`, <https://shoal.club/shoal/yang-mills-mass-gap>, issues #8 (V-2) and #11 (V-5), for verification protocol/statement fidelity (no gap input).
- an external public claim October Yang-Mills Lean package archived in `yang-mills-group/YM`, commit `319ecd5274241200b27bb5b143a59133fd670ea6`, folder `submissions/openai-20261028/submission` (Apache-2.0; existence, no unique infinite-volume limit, no mass gap); related `an external public claim-YM-20261028` at `3456e5e`; KITP Working Group statements 3-4 (Nov 2026).
- L. Alpöge and E. Sussman, `ethanwsussman/Yang--Mills-LLM-experiment` (cite only; no licence file; do not copy files; SU(2), subsequential, one observable, no gap).
- M. Goldstein and A. Guevara, `marikgoldstein/qed3-mass-gap` (Apache-2.0) and Hexagon 2611.00321v2/2611.00369v2 (CC-BY-4.0) - 3D abelian Higgs, not 4D pure YM; S. Armstrong `scottnarmstrong/balaban-lean` (Apache-2.0); `hairer/humanise-yang-mills` (CC-BY-4.0); `scottnarmstrong/yang-mills-informalization` (Apache-2.0).
- Internal earlier working reports sources read as data: report/085/088/089/090/129/132/134/136/137/141/144, report, H2_CROSS, M2_COHERENCE, M2_LEAKAGE_PROOF, SCHUR_CAPACITY_H2; errors in report are corrected here with credit to report/090 where first flagged. report model data quoted through those reports. No unlicensed external files copied.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
