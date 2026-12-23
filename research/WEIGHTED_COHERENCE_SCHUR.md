# report - Opening 15: Weighted coherence (W) vs M2 and compressed Schur

**Slot:** report (E3 Exploit-Computation, Opening 15) · **Wave:** report · **Date:** 2026-12-23
**Deliverables:** `REPORT.md`, `checks.py` → `checks.log` (**154 PASS / 0 FAIL**, deterministic, pure stdlib), public submission via `the release process/submit_public.py`.
**Labels used strictly:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`.
**Scope:** actual 4D SU(2) Wilson measures throughout the weak-coupling tower remain **OPEN**. Every `PROVED` statement below is finite-dimensional Hilbert-space algebra, exact rational arithmetic, or a specified non-Wilson/Gaussian model; no actual-Wilson theorem or top-tier/a breakthrough claim is made.

---

## 0. Verdict at a glance

1. **Sharp fibre-factor sandwich (`PROVED`, §2).** Let \(T=\begin{pmatrix}A&Z^*\\ Z&D\end{pmatrix}\succeq0\) on \(H_c\oplus H_v\) with \(D\succ0\), \(d_{\min}=\lambda_{\min}(D)\), \(d_{\max}=\|D\|=\lambda_{\max}(D)\), \(\alpha_D=1/d_{\min}=\|D^{-1}\|\), \(\tau_T=\|T\|\le c_0=(2L/n')^4\). Define the undressed direct leakage and the dressed Schur leakage by
   \[
   \Lambda:=\|ZA^{-1/2}\|^2=\sup_{g\ne0}\frac{\|Zg\|^2}{\langle g,Ag\rangle},
   \qquad
   \kappa:=\|A^{-1/2}Z^*D^{-1}ZA^{-1/2}\|=\sup_{g\ne0}\frac{\langle Zg,D^{-1}Zg\rangle}{\langle g,Ag\rangle}.
   \]
   Then exactly
   \[
   \boxed{\ \frac{\Lambda}{d_{\max}}\ \le\ \kappa\ \le\ \frac{\Lambda}{d_{\min}}=\alpha_D\Lambda\ }
   \qquad\Longleftrightarrow\qquad
   \boxed{\ \frac{C_{\rm wc}}{n'^2\,d_{\max}}\ \le\ \kappa\ \le\ \frac{\alpha_D C_{\rm wc}}{n'^2}\ },
   \quad C_{\rm wc}:=n'^2\Lambda.
   \]
   Both inequalities are attained (separately on non-scalar blocks; simultaneously on scalar blocks). In particular, since \(d_{\max}\le\tau_T\le c_0\), **\(C_{\rm wc}/(n'^2\tau_T)\le\kappa\le\alpha_D C_{\rm wc}/n'^2\)** holds, and \(d_{\max}\le\tau_T\le c_0\) are upper bounds on the optimal lower fibre factor \(d_{\max}\). The weighted coherence target \((W)\) \(C_{\rm wc}\le K_W\) is **literally** \(\Lambda\le K_W/n'^2\), not a new independent inequality.

2. **Weighted vs M2 is an exact equivalence up to the two fibre factors \((d_{\max},\alpha_D)\), not an easier target (`PROVED`, §2).** Let \(M2(K_M)\) be \(\kappa\le K_M/n'^2\) and \((W)(K_W)\) be \(C_{\rm wc}\le K_W\). Then exactly
   \[
   n'^2 d_{\min}\kappa\ \le\ C_{\rm wc}\ \le\ n'^2 d_{\max}\kappa,
   \qquad
   d_{\min}K_M\le K_W\le d_{\max}K_M.
   \]
   Hence \(M2(K_M)\Rightarrow(W)(K_W)\) with any \(K_W\ge d_{\max}K_M\) (e.g. \(\tau_T K_M\le c_0K_M\)), and \((W)(K_W)\) plus \(\alpha_D\le\alpha_0\) \(\Rightarrow M2(\alpha_0K_W)\). The exact sharp block families S1 (\(A=1,Z=1/n',D=1/n'^2\): \((W)\) holds with \(K_W=1\) but \(\kappa=1\)) and S2 (\(A=1,Z=1,D=n'^2\): \(M2(1)\) holds but \(C_{\rm wc}=n'^2\)) show no implication holds without the stated factors; both are rechecked in exact `Fraction` arithmetic (`checks.py` §B). The factor pair \((d_{\max},1/d_{\min})\) is optimal; \((c_0,\alpha_D,\tau_T)\) are valid non-optimal upper bounds with \(d_{\max}\le\tau_T\le c_0\).

3. **Direct compressed-operator criterion is `PROVED`, not refuted (§3).** \(\kappa\) is the exact squared cosine / Schur defect: with \(S(0)=A-Z^*D^{-1}Z\),
   \[
   S(0)=A^{1/2}(I-K)A^{1/2},\qquad K:=A^{-1/2}Z^*D^{-1}ZA^{-1/2},\quad \|K\|=\kappa,
   \]
   and for every \(\delta\in[0,1]\)
   \[
   \boxed{\ S(0)\succeq(1-\delta)A\quad\Longleftrightarrow\quad \kappa\le\delta\ }.
   \]
   More generally, for \(0\le\alpha<d_{\min}\), \(S(\alpha)=A-Z^*(D-\alpha I)^{-1}Z\) satisfies
   \[
   S(\alpha)=S(0)-\alpha\,Z^*D^{-1}(D-\alpha I)^{-1}Z,\qquad
   \kappa\le\kappa(\alpha):=\|A^{-1/2}Z^*(D-\alpha I)^{-1}ZA^{-1/2}\|\le\frac{\kappa}{1-\alpha/d_{\min}},
   \]
   \[
   \Bigl(1-\frac{\kappa}{1-\alpha/d_{\min}}\Bigr)A\ \preceq\ S(\alpha)\ \preceq\ A,\qquad
   S(\alpha)\preceq A-\frac{1}{d_{\max}-\alpha}Z^*Z.
   \]
   The scalar case has equality \(S(\alpha)=(1-\eta(\alpha))A\), \(\eta(\alpha)=\kappa/(1-\alpha/d_{\min})\); a rational \(2\times2\) non-commuting example certifies both bounds by exact PSD tests (`checks.py` §C). No bypass of the dressed estimate beyond the explicit fibre factor exists.

4. **Non-Wilson RP persistent leakage is exact and robust (`COUNTEREXAMPLE` in the RP-Gaussian class, §4).** The report all-to-all reflection-positive Gaussian block/fibre law with block fraction \(\rho\) has exact constant-sector data
   \[
   A=\frac{\rho(1+r)}2,\quad D=\frac{\rho(5+r)}6,\quad C^2=\frac{\rho^2(1-r)^2}{12},
   \quad r=\frac{\rho}{3-2\rho},
   \]
   hence, independently of the torus scale (and of \(n'\) once \(\rho\) is fixed),
   \[
   \boxed{\ \kappa(\rho)=\frac{(1-r)^2}{(1+r)(5+r)},\qquad
   \Lambda(\rho)=\frac{\rho(1-r)^2}{6(1+r)},\qquad
   C_{\rm wc}=n'^2\Lambda(\rho).\ }
   \]
   At \(\rho=1/16\): \(r=1/46\), \(A=47/1472\), \(D=77/1472\), \(C^2=675/1472^2\), \(\Lambda=675/69184\), \(\kappa=675/3619\approx0.1865156\), \(\alpha_D=1472/77\), with both sandwich inequalities equalities (scalar sector). For every fixed \(\rho\in(0,1)\), \(\kappa(\rho)>0\) (limits \(\kappa(\rho)\to1/5\) as \(\rho\to0\), \(\to0\) as \(\rho\to1\)); thus both \(M2(K)\) and \((W)(K)\) fail for every fixed \(K\) once \(n'\) is large. This law is positive and reflection-positive but nonlocal; it refutes positivity/RP/coarse-law-only proofs, not actual Wilson.

5. **Local Gaussian contrast (`NUMERICAL`, §4).** In the local massive 1D Gaussian block-average testbed (alias formula exact algebra, double-precision eigensolve), \(n'^2\Lambda\) stays in \((0,0.0571)\) and \(n'^2\kappa\) in \((0,0.0465)\) for \(m^2\in[0.01,10]\), \(n=2..32\), with \(\alpha_D\in(0.84,0.9998)\); fixed \(n=2\), \(L=5..48\) ranges are \([0.0400,0.0517]\) and \([0.0355,0.0465]\). Thus local finite-range Gaussian RP laws decay at target \(O(1/n'^2)\) scale, while the dense all-to-all RP law persists. No local non-Wilson model with persistent leakage is known; whether locality forces \(O(1/n'^2)\) for general Gibbs/RP laws is `OPEN`.

6. **Exact product-Gaussian quadratic-chaos block (`PROVED` exact Fractions, §5).** For the local 4D product-Gaussian trial \(g=c^2-1\) (independent fine normals, \(w_\pm=(\pm2cd+d^2-1)/4\)) the full exact block computation gives
   \[
   \|w_\pm\|^2=\tfrac38,\quad \|w_++w_-\|^2=\tfrac12,\quad R_{\rm coh}=(2/3)n'^3,\quad A(g)=2+\frac1{n'},
   \]
   \[
   \Lambda(g)=\frac{1}{2n'(2n'+1)},\qquad
   \kappa(g)=\frac{1}{(2n'+1)^2}=\frac{\Lambda}{D_{\rm eff}},\qquad
   D_{\rm eff}=1+\frac{1}{2n'},\qquad
   C_{\rm wc}(g)=\frac{n'}{4n'+2}\nearrow\frac14.
   \]
   Here \(D_{\rm eff}\to1\), so both fibre factors collapse to \(1\) in this exact local channel, while raw \(R_{\rm coh}\le Cn'^2\) is killed. This independently recomputes the values flagged after the report erratum; report's \(1/(2n'-1)^2\), \(A=2-1/n'\) are not the correct eigenvalues.

7. **Single-plaquette geometry adjudication (`PROVED` brute force, §5).** Under the v7/report **base-in-cube** convention (a fine link belongs to a cube iff its base point lies in it), exhaustive 4D anchor counts for \(n'=2,4,6\) give \(N_{\rm touch}=60,560,2268=n'^2(n'+1)(n'+3)\) and \(A_0(g)=N_{\rm touch}/n'^4=(n'+1)(n'+3)/n'^2=1+4/n'+3/n'^2\). Under the **both-endpoints/site-cube** convention the count is \(n'^3(n'+4)=48,512,2160\) and \(A_0=1+4/n'\). report's \(n'^3(n'+4)\), \(A_0=1+4/n'\) are correct only for the second convention and are not the v7 constant; report/133/134's v7 \(A_0=(n'+1)(n'+3)/n'^2\) is confirmed. The v7 \(V_2\) weighted quotient is
   \[
   \frac{N_2}{n'^6A_0}=\frac{2n'^2-2n'+1}{128(n'+1)(n'+3)}\longrightarrow\frac1{64},
   \qquad
   \frac{\Lambda_{\beta^4}}{1}=\frac{2n'^2-2n'+1}{128n'^2(n'+1)(n'+3)}\sim\frac1{64n'^2}.
   \]

8. **Actual 4D SU(2) Wilson status: `OPEN`.** No actual-Wilson proof or refutation of \((W)\), \(M2\), the direct criterion, uniform \(\alpha_D\), or all-intermediate-law control is obtained. The exact algebra proves the equivalence dictionary; the finite/Gaussian/RP results calibrate sharp constants and kill shortcut classes only.

---

## 1. Setup and reconciled dictionary

Let \(\mu'\) be a probability law on a fine torus, \(U:L^2(\mu^c)\to L^2(\mu')\), \(T=n'^{-4}\sum_x(I-P'_x)\) on mean-zero spaces with blocks
\[
T=\begin{pmatrix}A&Z^*\\ Z&D\end{pmatrix}
:
H_c\oplus H_v\to H_c\oplus H_v,\qquad H_c=\operatorname{Ran}U,\ H_v=H_c^\perp,
\]
\(A:H_c\to H_c\), \(Z:H_c\to H_v\), \(D:H_v\to H_v\). In the notation of report/134, \(Z=C^*\) (their \(C:H_c\to H_v\) is the off-diagonal map \(PL'U\)) and \(Z^*=C\); in report, \(Z=P T U\) is our \(Z\). With \(w_x(g)=P P'_xJg\) and \(C^*g=-n'^{-4}\sum_xw_x(g)\),
\[
Zg=C^*g=-\frac1{n'^4}\sum_xw_x(g),\qquad
\langle g,Ag\rangle=E'_{n'}(g\circ c),
\]
\[
\Lambda=\|ZA^{-1/2}\|^2=\sup_{g\ne0}\frac{\|\sum_xw_x(g)\|^2}{n'^8\langle g,Ag\rangle},\qquad
C_{\rm wc}:=n'^2\Lambda=\sup_{g\ne0}\frac{\|\sum_xw_x(g)\|^2}{n'^6\langle g,Ag\rangle}.
\]
Here \(C_{\rm wc}\) is report's \(C_{\rm wc}\) (and report's \(\kappa_A=\Lambda\)); report's undressed \(A^{-1/2}C^*CA^{-1/2}\) is our \(A^{-1/2}Z^*ZA^{-1/2}\) of norm \(\Lambda\). The dressed Schur leakage is
\[
\kappa=\|A^{-1/2}Z^*D^{-1}ZA^{-1/2}\|=\|D^{-1/2}ZA^{-1/2}\|^2.
\]
Hypotheses: \(A\succ0\) on the mean-zero coarse space, \(D\succ0\) on \(H_v\); \(\alpha_D:=\|D^{-1}\|=1/d_{\min}\), \(\tau_T:=\|T\|\), \(c_0:=|X'|/n'^4=(2L/n')^4=(L/n)^4\) for coarse side \(n=n'/2\) on a torus with fine side \(2L\). Then \(0\preceq D\preceq \|T\|I\preceq c_0I\), so \(d_{\max}\le \tau_T\le c_0\).

Labels of targets:
\[
M2(K_M):\quad \kappa\le\frac{K_M}{n'^2};
\qquad
(W)(K_W):\quad C_{\rm wc}\le K_W
\quad\Longleftrightarrow\quad
\|\sum_xw_x(g)\|^2\le K_W n'^6\langle g,Ag\rangle\ \ \forall g\in H_c.
\]

---

## 2. Exact weighted-coherence equivalence up to fibre factors (`PROVED`)

### Proposition 2.1 (sharp sandwich)
For every PSD block \(T=\begin{pmatrix}A&Z^*\\ Z&D\end{pmatrix}\) with \(A\succ0,D\succ0\),
\[
\frac{\Lambda}{d_{\max}}\le\kappa\le\alpha_D\Lambda
\qquad\text{and}\qquad
n'^2d_{\min}\kappa\le C_{\rm wc}\le n'^2d_{\max}\kappa.
\]
**Proof.** \(d_{\min}I\preceq D\preceq d_{\max}I\) implies \(d_{\max}^{-1}I\preceq D^{-1}\preceq d_{\min}^{-1}I\). Sandwiching between \(Z A^{-1/2}\) and its adjoint gives
\[
A^{-1/2}Z^*D^{-1}ZA^{-1/2}\preceq \frac1{d_{\min}}A^{-1/2}Z^*ZA^{-1/2}
\quad\text{and}\quad
A^{-1/2}Z^*D^{-1}ZA^{-1/2}\succeq \frac1{d_{\max}}A^{-1/2}Z^*ZA^{-1/2}.
\]
Taking operator norms yields the result; multiply by \(n'^2\) for \(C_{\rm wc}=n'^2\Lambda\). ∎

**Sharpness.** Scalar blocks \(A,Z,D>0\) satisfy \(\kappa=\Lambda/D=\alpha_D\Lambda\) with \(d_{\max}=d_{\min}=D\), so both inequalities are equalities simultaneously. The non-scalar block \(A=I_2\), \(D=\mathrm{diag}(1,4)\), \(Z=\mathrm{diag}(2,0)\) gives \(\Lambda=4,\kappa=4\) (attains upper), while \(Z=\mathrm{diag}(0,2)\) gives \(\Lambda=4,\kappa=1\) (attains lower); `checks.py` §A verifies both exactly. Random rational PSD \(2+3\) blocks show no violation (`max violation=0`), and exact `Fraction` scalar checks confirm equality.

### Corollary 2.2 (exact weighted ↔ M2 dictionary)
With \(K_M,K_W>0\), the constant conversion set is exact:
\[
M2(K_M)\ \Longrightarrow\ (W)(K_W)\ \ \text{for every }K_W\ge d_{\max}K_M
\ \ (\text{so }K_W=\tau_TK_M\le c_0K_M\text{ works}),
\]
\[
(W)(K_W)\ \text{and}\ \alpha_D\le\alpha_0\ \Longrightarrow\ M2(\alpha_0 K_W).
\]
Conversely \(M2\) with a uniform constant forces \((W)\) with \(K_W\le c_0K_M\), and \((W)\) plus a uniform fibre gap forces \(M2\). The pair \((d_{\max},1/d_{\min})\) is exact and optimal; the data \((c_0,\alpha_D,\tau_T)\) are valid but lose the factor \(c_0/d_{\max}\ge1\).

**Sharpness families (exact, `checks.py` §B).**
- S1: \(A=1\), \(Z=1/n'\), \(D=1/n'^2\). Then \(\Lambda=1/n'^2\), \(C_{\rm wc}=1\) (\((W)\) holds with \(K_W=1\)), but \(\kappa=1\) and \(\alpha_D=n'^2\): \((W)\) does not imply \(M2\) without a fibre gap.
- S2: \(A=1\), \(Z=1\), \(D=n'^2\). Then \(\Lambda=1\), \(C_{\rm wc}=n'^2\) (no uniform \((W)\)), but \(\kappa=1/n'^2\) and \(\alpha_D=1/n'^2\): \(M2\) does not imply \((W)\) without an upper bound on \(D\).
- For every scalar block (\(D=d\)), \(\Lambda=d\kappa\), so \(\kappa\le\alpha_D\Lambda\) and \(\Lambda\le\tau_T\kappa\) are equalities; the two fibre factors are independent of the coarse algebra and cannot be removed.

**Circularity verdict.** Viewing \((W)\) as a separate weaker input is circular: it is literally \(\Lambda\le K_W/n'^2\), and \(\Lambda\) differs from \(\kappa\) only by fibre spectral factors \(d_{\min}\le\Lambda/\kappa\le d_{\max}\). The only genuine content is proving the all-\(g\), all-order, all-intermediate-law bound \(\Lambda=O(1/n'^2)\) together with a uniform fibre margin; neither is available for actual Wilson. This reconciles report/087/089/134: report's \(C_{\rm wc}\) and report's \(\kappa_A\) coincide with \(n'^2\Lambda\) and \(\Lambda\), report's S1/S2 remain correct as sharpness witnesses, and report's \(c_0^{-1}\Lambda\le\kappa\) is weakened to the sharper \(\Lambda/d_{\max}\le\kappa\) (since \(d_{\max}\le c_0\)).

---

## 3. Direct compressed-operator criterion and exact Schur bounds (`PROVED`)

### Theorem 3.1 (compressed/Schur equivalence)
Let \(S(\alpha):=A-Z^*(D-\alpha I)^{-1}Z\) for \(0\le\alpha<d_{\min}\), and \(K(\alpha):=A^{-1/2}Z^*(D-\alpha I)^{-1}ZA^{-1/2}\), \(\kappa(\alpha)=\|K(\alpha)\|\). Then:
1. **Quadratic-form criterion.** \(\kappa=\|K(0)\|=\sup_{g\ne0}\frac{\langle Zg,D^{-1}Zg\rangle}{\langle g,Ag\rangle}\), and for \(\delta\in[0,1]\),
   \[
   S(0)\succeq(1-\delta)A\quad\Longleftrightarrow\quad \kappa\le\delta;
   \qquad S(0)\succ0\Longleftrightarrow\kappa<1.
   \]
   **Proof.** \(S(0)=A^{1/2}(I-K(0))A^{1/2}\) and \(0\preceq K(0)\preceq\kappa I\), with \(\|K(0)\|=\kappa\); \(S(0)-(1-\delta)A=A^{1/2}(\delta I-K(0))A^{1/2}\succeq0\) iff \(\kappa\le\delta\). ∎
2. **Monotonicity and exact increment identity.**
   \[
   S(\alpha)=S(0)-\alpha Z^*D^{-1}(D-\alpha I)^{-1}Z,\qquad
   S(\alpha)\preceq S(0)\preceq A.
   \]
   (Because \(D^{-1}-(D-\alpha I)^{-1}=-\alpha D^{-1}(D-\alpha I)^{-1}\).)
3. **Two-sided shift bounds.**
   \[
   \Bigl(1-\frac{\kappa}{1-\alpha/d_{\min}}\Bigr)A\ \preceq\ S(\alpha)\ \preceq\ A,
   \qquad
   S(\alpha)\ \preceq\ A-\frac1{d_{\max}-\alpha}Z^*Z,
   \]
   and \(\kappa\le\kappa(\alpha)\le\kappa/(1-\alpha/d_{\min})\) with \(\eta(\alpha)=\kappa/(1-\alpha/d_{\min})\).
   **Proof.** \(D-\alpha I\succeq(1-\alpha/d_{\min})D\) gives \((D-\alpha I)^{-1}\preceq(1-\alpha/d_{\min})^{-1}D^{-1}\), hence \(Z^*(D-\alpha I)^{-1}Z\preceq(1-\alpha/d_{\min})^{-1}Z^*D^{-1}Z\preceq\kappa/(1-\alpha/d_{\min})\,A\). The upper bound on \(S(\alpha)\) uses \(D-\alpha I\preceq d_{\max}-\alpha\). The last identity is immediate. ∎
4. **Capacity corollary (restated from earlier working reports).** For \(0<\alpha<d_{\min}\), \(S(\alpha)\succeq(1-\eta(\alpha))A\) yields \(C_B=\beta/(1-\eta(\alpha))\), \(C_A=1/\alpha\), and \(\mathrm{Cap}_\alpha(UF)\ge(1-\eta(\alpha))C_A^{-1}\langle F,AF\rangle\). This is pure Schur algebra; its Wilson inputs are open.
5. **Exact checks.** Scalar blocks satisfy \(S(0)=(1-\kappa)A\) and \(S(\alpha)=(1-\eta(\alpha))A\) identically (exact `Fraction` for several blocks and \(\alpha/D=0,1/4,1/2,3/4\)). For a rational non-commuting \(2\times2\) block \(A=[[2,1],[1,2]]\), \(Z=[[1,2],[0,1]]\), \(D=[[3,1],[1,5]]\), exact PSD certificates bracket \(\kappa\) (`0.66<κ<0.69`; float \(\kappa=0.6792321\)): \(S(0)-(1-0.69)A\) is rational-PSD and a rational vector \(v\approx A^{-1/2}w_{\max}(K)\) gives negative quadratic form for \(S(0)-(1-0.66)A\); the exact increment identity \(S(\alpha)=S(0)-\alpha Z^*D^{-1}(D-\alpha I)^{-1}Z\) and \(S(0)-S(\alpha)\succeq0\) are checked as rational matrices (`checks.py` §C).
6. **Direct criterion.** \(M2(K_M)\) plus \(\alpha_D\le\alpha_0\) is equivalent to the direct operator bound \(\Lambda=\|ZA^{-1/2}\|^2\le K_M/(\alpha_0n'^2)\) together with the fibre margin; \(M2(K_M)\) alone implies \(\Lambda\le d_{\max}K_M/n'^2\le c_0K_M/n'^2\). There is no additional compressed criterion that removes \(D^{-1}\); \(S(0)\succeq(1-\delta)A\) is an exact reformulation, not a weakening.

---

## 4. Non-Wilson reflection-positive persistent leakage (`COUNTEREXAMPLE`, class-stated) and local contrast

### 4.1 All-to-all RP Gaussian block/fibre law (quoted model, algebra independently re-derived)
On \(2N\) centred Gaussian variables \(x=(c_1,\ldots,c_N,d_1,\ldots,d_N)\) with \(\mathrm{Cov}(x)=I_{2N}+N^{-1}J_{2N}\) (eigenvalues \(1\) multiplicity \(2N-1\), \(3\) multiplicity \(1\); positive; RP with \(C_{A,\theta A}=N^{-1}J\succeq0\)), coarse algebra generated by \(c_1,\dots,c_N\), block fraction \(\rho=V/N\), the constant coarse/fibre sector has \(C_0=\begin{pmatrix}2&1\\1&2\end{pmatrix}\), \(\gamma=V^2/[N(3N-2V)]=\rho^2/(3-2\rho)\), \(r=\gamma/\rho=\rho/(3-2\rho)\), and exact blocks
\[
A=\frac{\rho(1+r)}2,\qquad D=\frac{\rho(5+r)}6,\qquad C^2=\frac{\rho^2(1-r)^2}{12},
\]
\[
\kappa=\frac{C^2}{AD}=\frac{(1-r)^2}{(1+r)(5+r)},\qquad
\Lambda=\frac{C^2}{A}=\frac{\rho(1-r)^2}{6(1+r)},\qquad
\alpha_D=\frac1D=\frac6{\rho(5+r)}.
\]
At \(\rho=1/16\): \(r=1/46\), \(A=47/1472\), \(D=77/1472\), \(C^2=675/1472^2\), \(\Lambda=675/69184\), \(\kappa=675/3619\), \(\alpha_D=1472/77\). All are `Fraction`-verified in `checks.py` §F. Because the constant sector is scalar (\(A,C,D\) numbers), both sandwich inequalities are equalities: \(\kappa=\Lambda/D=\alpha_D\Lambda\).

**General-\(\rho\) table (`checks.py` §F).**
| \(\rho\) | \(r\) | \(A\) | \(D\) | \(\Lambda\) | \(\kappa\) |
|---:|---:|---:|---:|---:|---:|
| \(1/100\) | \(1/298\) | \(299/59600\) | \(497/59600\) | \(29403/17820400\) | \(29403/148603\approx0.19786\) |
| \(1/16\) | \(1/46\) | \(47/1472\) | \(77/1472\) | \(675/69184\) | \(675/3619\approx0.18652\) |
| \(1/8\) | \(1/22\) | \(23/352\) | \(37/352\) | \(147/8096\) | \(147/851\approx0.17274\) |
| \(1/4\) | \(1/10\) | \(11/80\) | \(17/80\) | \(27/880\) | \(27/187\approx0.14439\) |
| \(1/2\) | \(1/4\) | \(5/16\) | \(7/16\) | \(3/80\) | \(3/35\approx0.08571\) |
| \(3/4\) | \(1/2\) | \(9/16\) | \(11/16\) | \(1/48\) | \(1/33\approx0.03030\) |

For any fixed \(\rho\in(0,1)\), \(\kappa(\rho)>0\) and \(\Lambda(\rho)>0\), so both \(M2(K)\) and \((W)(K)\) fail at large \(n'\) (e.g. \(K=1\) already at \(n'=17\) for \(\rho=1/16\), since \(n'^2\Lambda=675/69184\cdot n'^2>1\)); \(C_{\rm wc}(n')=n'^2\Lambda(\rho)\) grows quadratically. This refutes positivity, reflection positivity, and coarse-law structure as sufficient proof inputs; it is **not** an SU(2) Wilson measure.

### 4.2 Local massive Gaussian contrast (`NUMERICAL`)
Independent pure-stdlib reimplementation of the exact 1D alias-block formula (precision \(m^2-\Delta\), fine torus side \(2L\), \(n'=2n\), coarse side \(L=2n+4\) unless varied) gives (`checks.py` §F log):
```text
n  n'   L   m2     n'^2*Lambda   n'^2*kappa   alpha_D
 2  4   8  0.01     0.057088     0.046414    0.84162
 8 16  20  0.01     0.006364     0.006002    0.94712
32 64  68  0.01     0.002340     0.002306    0.98613
 2  4   8  1.00     0.051675     0.046497    0.94017
 8 16  20  1.00     0.045663     0.044439    0.98433
32 64  68  1.00     0.045396     0.045094    0.99604
32 64 68 10.00     0.005867     0.005859    0.99978
```
(The full table for \(m^2=0.01,0.1,0.25,1,10\) and \(n=2,4,8,16,32\) is in `checks.log`; exact printed values are authoritative.) All entries satisfy \(0<n'^2\Lambda,n'^2\kappa<0.058\) and \(\alpha_D<2\); fixed \(n=2\), \(L=5..48\) gives \(\Lambda n'^2\in[0.0400,0.0517]\), \(\kappa n'^2\in[0.0355,0.0465]\). Thus local finite-range Gaussian RP laws show target-scale decay, in sharp contrast to the dense RP law. Local proof of such a bound for general non-Gaussian/RP or actual Wilson laws is `OPEN`; the local Gaussian data are `NUMERICAL` (float eigensolves; exact alias algebra).

---

## 5. Exact Wilson-channel calibrations and conflict adjudication

### 5.1 Product-Gaussian quadratic trial (`PROVED` exact Fractions)
Using independent standard normals \(c,d\) with \(c=(\phi_0+\phi_1)/\sqrt2\), \(d=(\phi_1-\phi_0)/\sqrt2\), \(g=c^2-1\), and exact Wick/projection algebra for \(T=n'^{-4}\sum_x(I-P'_x)\) (`checks.py` §D), the compressed block on the invariant even quadratic space is
\[
A_c=E'(u_c,u_c)=1+\frac1{2n'},\qquad
C_1=E'(u_c,u_{v1})=-\frac1{2n'},\qquad
D_{11}=E'(u_{v1},u_{v1})=1+\frac1{2n'},\qquad
u_c=\frac{g}{\sqrt2},\ u_{v1}=\frac{d^2-1}{\sqrt2},
\]
with \(cd\) decoupled. Hence \(\Lambda=1/[2n'(2n'+1)]\), \(\kappa=1/(2n'+1)^2=\Lambda/D_{\rm eff}\), \(D_{\rm eff}=1+1/(2n')\), \(A(g)=2+1/n'\), \(R_{\rm coh}=(2/3)n'^3\), \(C_{\rm wc}=n'/(4n'+2)\to1/4\). Exact for \(n'=4,6,8,16,64\) in `checks.py` §D. Both sandwich inequalities equalities on this scalar channel. Higher even Hermite leading constants \(K_m=(2^{m-1}-1)/2^{2m-2}\) (`m=2,4,6,8`: \(1/4,7/64,31/1024,127/16384\)) are exact and maximized at \(m=2\). The report 4D block values \(\kappa=1/(2n'-1)^2\), \(A=2-1/n'\) are wrong (already flagged by report/295); our exact block computation confirms report's \(1/(2n'+1)^2\).

### 5.2 Wilson single-plaquette anchor geometry: convention adjudication (`PROVED`)
Loop: 8 fine links on the boundary of the \(2\times2\) square with vertex set \(\{0,1,2\}^2\) (four coarse links, each of two fine links). Legal fine torus side \(2L\), \(L=n'+4\) minimal.

- **v7/report base-in-cube convention** (link belongs to cube iff its base point lies in cube): base points of the 8 links are the 7 vertices \(\{(0,0),(1,0),(2,0),(2,1),(0,2),(1,2),(0,1)\}\) (missing \((1,1),(2,2)\) from the \(3\times3\) grid). A planar cube interval of length \(n'\) intersects \(\{0,1,2\}\) in one of \(\{0\},\{2\},\{0,1\},\{1,2\},\{0,1,2\}\) with counts \(1,1,1,1,n'-2\) (total \(n'+2\)); the unique failing pair in the plane is \(\{2\}\times\{2\}\) (hits only \((2,2)\), not a link base). Thus planar hits \(=(n'+2)^2-1=(n'+1)(n'+3)\); transverse positions \(n'^2\); total \(N_{\rm touch}=n'^2(n'+1)(n'+3)\) and \(A_0=(n'+1)(n'+3)/n'^2=1+4/n'+3/n'^2\). Brute-force 4D enumeration at \(n'=2,4,6\) gives \(60,560,2268\) exactly.
- **Both-endpoints/site-cube convention** (cube contains both endpoints of some link): the four corner-only placements \(\{0\}\times\{0\},\{0\}\times\{2\},\{2\}\times\{0\},\{2\}\times\{2\}\) fail, giving \(N_{\rm touch}=n'^2[(n'+2)^2-4]=n'^3(n'+4)\), \(A_0=1+4/n'\). Brute-force 4D gives \(48,512,2160\) at \(n'=2,4,6\).

Therefore report's \(n'^3(n'+4)\)/\(A_0=1+4/n'\) is a valid count **only** for the both-endpoints convention, not the v7 base-in-cube convention used by report and report/133/134; its report's product of that \(A_0\) with the v7 \(V_2\) count is cross-convention. The v7 weighted \(V_2\) quotient is
\[
\frac{N_2}{n'^6A_0^{(v7)}}=\frac{2n'^2-2n'+1}{128(n'+1)(n'+3)}\longrightarrow\frac1{64},
\]
and the free-leakage coefficient is \(\Lambda_{\beta^4}=(2n'^2-2n'+1)/[128n'^2(n'+1)(n'+3)]\sim1/(64n'^2)\). The earlier report finite quotient formula and its limit \(1/64\) are confirmed; its conservative channel-level lower-bound constant \(1/1024\) used \(c_0^{-1}\Lambda\le\kappa\); the sharper sandwich \(\Lambda/d_{\max}\le\kappa\) with \(d_{\max}\to1\) on the residual channel (report \(c_h=1+3/n'+O(n'^{-2})\)) gives the sharper channel coefficient \(1/64\), conditional on isolating the order-\(\beta_W^4\) contribution as noted in report.

---

## 6. Consumer-chain / quantifier status and what remains `OPEN`

**Proved algebra / conditional chain.** Given for every dyadic step \(j\) and every actual intermediate law \(\mu^{(j)}\):
- (a) uniform fibre margin \(\alpha_{D,j}=\|D_j^{-1}\|\le\alpha_0<\infty\) (equivalently \(\lambda_{\min}(D_j)\ge1/\alpha_0\));
- (b) directed weighted/direct bound \((W)_j\): \(C_{{\rm wc},j}\le K_W\), equivalently \(\Lambda_j\le K_W/n_j'^2\), i.e. \(\|\sum_xw_{x,j}(g)\|^2\le K_W n_j'^6\langle g,A_jg\rangle\) for all coarse mean-zero gauge-invariant \(g\);
- (c) coarse defect \(\beta_j\le1+K_1/n_{j-1}\) and initial \((H1)\),
then \(\kappa_j\le\alpha_0K_W/n_j'^2=\alpha_0K_W/(4n_{j-1}^2)\), and the earlier working reports dyadic Schur-capacity corollary gives \(C_{B,j}\le1+K/n_{j-1}\) and \(\prod_{j\le J}C_{B,j}\le\exp(2K/n_0)\), i.e. `PROVED-CONDITIONAL` diagonal \(BP\)/gap chain (with the usual separate existence/continuity inputs). All of (a)-(c) for actual 4D SU(2) Wilson and intermediate tower laws remain **OPEN**; top-step strong-coupling partial controls (e.g. first-order \(R_{\rm coh}^{(1)}\le36n'^2\), leading \(V_2\) channel compatible with \((W)\)) do not prove (b) all-order/all-\(g\), nor (a), nor intermediate laws.

**Why the reframing helps only as a target.** The exact dictionary shows \((W)\) cannot be easier than \(M2\): they are the same inequality up to \((d_{\max},\alpha_D)\), and the direct criterion \(S(0)\succeq(1-\delta)A\) is literally the Schur leakage threshold \(\kappa\le\delta\). Thus any proof of \((W)\) for Wilson must supply a genuinely Wilson-specific all-\(g\), all-order dressed cancellation (or an equivalent compressed-operator bound) and a uniform vertical gap; the RP Gaussian counterexample shows positivity/RP/coarse-law structure alone cannot do it. No top-tier/a breakthrough is claimed.

---

## 7. Reproducibility, checks, and provenance

- `checks.py` (pure Python 3 stdlib, deterministic, no file reads or third-party imports) → `checks.log`; **SUMMARY: PASS=154 FAIL=0**. Sections: **A** scalar/non-scalar/random PSD block sandwich; **B** S1/S2 sharpness families and exact constant conversion arithmetic; **C** exact Schur identity/P SD certificates and algebraic increment identity; **D** exact product-Gaussian Wick/projection block through \(n'=64\) and Hermite constants; **E** brute-force 4D plaquette anchor counts in both conventions, \(V_2\) quotients/limits; **F** exact RP Gaussian constant sector for several \(\rho\) and 1D local massive Gaussian alias tables; **G** consumer conversion sample.
- No external network was used in this slot. report's verified survey (`the working archive`, `PUBLIC_SURVEY.md`, `checks.log`) was read and its snapshot of Shoal/an external public claim material inspected for statement patterns only: no coherence/Schur-specific theorem or usable input was found; all finite-dimensional algebra here was verified independently. External credits as required: Shoal `shoal/yang-mills-mass-gap` issues #8/#11 (verification/provenance context only); an external public claim October package `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0, statement architecture context); Alpöge-Sussman `ethanwsussman/Yang--Mills-LLM-experiment` (cite only, no licence, no files copied); no external result is used as a mathematical input.
- Prior internal work credited and re-used read-only: report/087/089/129/130/131/134/136 (Opening 15/10), report (Opening 16), report (consumer bridge), report (`SCHUR_CAPACITY_H2.md`), report (`H2_CROSS.md`), report (`M2_LEAKAGE_PROOF.md`), report (`SDPI_DELTA_SCALING.md`), report (`M2_RP.md`), report/295 referee errata. New in this slot: exact sharp fibre-factor theorem with \((d_{\max},\alpha_D)\) and explicit reconciliation, exact Schur-compressed criterion with rational PSD certificates, exact all-chaos quadratic-trial block computation, general-\(\rho\) RP persistence table, local Gaussian contrast reimplementation, and the 4D brute-force geometry adjudication between report and the v7 base-in-cube convention.
- **OPEN / blockers:** actual 4D SU(2) Wilson \((W)/M2\) all-\(g\)/all-order/all-intermediate-laws and uniform \(\alpha_D\); existence of a local non-Wilson RP law with persistent leakage; proof that Wilson locality/pinning forces \(\Lambda=O(1/n'^2)\); all mass-gap route/II continuity and mass-gap inputs. The Clay problem remains OPEN.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
