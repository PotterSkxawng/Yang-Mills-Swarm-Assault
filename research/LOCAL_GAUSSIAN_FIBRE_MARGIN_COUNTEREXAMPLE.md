# report - C11 F1: Local reflection-positive Gaussian counterexample to uniform fibre margin, exact fibre dictionary, and Lean/rational certificates

**Slot:** report (Campaign C11, F1 Formalization/Reproducibility) · **Wave:** report · **Date:** 2026-12-23
**Labels:** `PROVED` (exact finite-dimensional/rational algebra and exact Gaussian computation), `COUNTEREXAMPLE` (explicit model class; never actual Wilson), `QUOTE` (inherited constants checked), `OPEN` (actual 4D SU(2) Wilson).

---

## 0. Verdict at a glance

1. **New local finite-range counterexample to a universal fibre margin (`PROVED` model-class theorem; `COUNTEREXAMPLE` in the local reflection-positive Gaussian class, in every dimension including 4D and at fixed aspect).** For the nearest-neighbour Gaussian measure on the torus \((\mathbb Z/M)^d\) with precision
   \[
   J = aI + cA \qquad (A = \text{torus adjacency},\ a > 2dc,\ c>0),
   \]
   coarse blocks of side 2 and cube side \(n'=2\), let \(s_x=(-1)^{x_1+\cdots+x_d}\). Then \(f=\sum_x s_x\varphi_x\in H_v\) is an exact eigenfunction of \(D_{\rm block}\) with eigenvalue
   \[
   \boxed{\ \lambda_*=\frac{a-2dc}{a-dc}\ }
   \]
   and consequently \(\lambda_{\min}(D_{\rm block})\le \lambda_*\), \(\alpha_D=\|D_{\rm block}^{-1}\|\ge (a-dc)/(a-2dc)\to\infty\) as \(a\downarrow 2dc\). In particular for \(d=4\), \(a=1\), \(c=(1-\delta)/8\) (\(\delta>0\) rational):
   \[
   \lambda_*=\frac{2\delta}{1+\delta}<2\delta,\qquad \alpha_D\ge \frac{1+\delta}{2\delta}>\frac{1}{2\delta}.
   \]
   The integer certificate \((a,c)=(8000,999)\) gives the exact eigenvalue \(\lambda_*=2/1001\) and \(\alpha_D\ge1001/2=500.5\). This refutes any uniform-in-coupling bound on \(\lambda_{\min}(D_{\rm block})\) in the class of local, finite-range, positive Gausssian measures with standard nearby-neighbour precision; in 1D the same family is explicitly reflection-positive (rank-one Hankel covariance proof below), and in 4D it is the staggered-sign conjugate of the standard ferromagnetic free field. It is **not** an actual 4D SU(2) Wilson counterexample: gauge/Wilson structure is still an essential possible source of a uniform bound.
2. **Exact fibre/Schur/weighted-M2 dictionary formalized (`PROVED`).** For every scalar block \(T=\begin{pmatrix}A&C\\C&D\end{pmatrix}\) with \(A,D>0, AD>C^2\), with
   \[
   S_V=D-\frac{C^2}{A},\quad \alpha_D=\frac1D,\quad \alpha=\frac1{S_V},\quad
   \kappa=\frac{C^2}{AD},\quad \Lambda=\frac{C^2}{A},\quad \tau=D,
   \]
   one has exactly \(S_V=D(1-\kappa)\), \(\alpha_D\le\alpha=\alpha_D/(1-\kappa)\), and \(\Lambda/\tau=\kappa=\alpha_D\Lambda\). All are proved in Lean (`YM.W38_185.BlockF.fibre_dictionary`), together with the sharp family \(S1'\): \(A=1,C=1/n,D=2/n^2\) gives \(\kappa=1/2\), \(\Lambda=1/n^2\), \(n^2\Lambda=1\), \(\alpha_D=n^2/2\), \(\alpha=n^2=\alpha_D/(1-\kappa)\). Thus the exact weighted-coherence/M2 comparison is \(\tau^{-1}\Lambda\le\kappa\le\alpha_D\Lambda\), sharp on scalar/rank-one blocks (report), and the scalar core is machine-checked.
3. **Exact RP-Gaussian constant-mode constants re-verified (`PROVED`, `QUOTE`).** At \(\rho=1/16\): \(r=1/46\), \(A=47/1472\), \(D_0=77/1472\), \(\kappa=675/3619\), \(\Lambda=675/69184\), \(\alpha_D=1472/77\), with \(D_0<\rho\) so all nonconstant modes \(\rho+\beta_j\) sit above \(D_0\). Proved in Lean (`rp_1_16_values`) and checked in `fibre_cert.py §E`, agreeing with earlier working reports.
4. **Lean/rational audit.** `FibreCore.lean` compiles under `leanprover/lean4:v4.37.0-rc2` with `import Init` only (no Mathlib), zero `sorry`/placeholders; `#print axioms` reports only Lean's standard `[propext, Classical.choice, Quot.sound]` for all eight audited theorems (no `sorryAx`, no extra axioms). `fibre_cert.py` is pure Python 3 stdlib and logs 72 PASS / 0 FAIL. Inherited constants checked: report \(\kappa,\Lambda,\alpha_D,D_0\); report scalar/positive-definite family; report product-Gaussian/1D checks; no inherited error found in these constants.

---

## 1. Exact local Gaussian counterexample (`PROVED` model-class theorem)

### 1.1 Setup
Let \(d\ge1\), \(M\) even, fine torus \(G=(\mathbb Z/M)^d\), adjacency \(A\) (nearest-neighbour, degree \(2d\)), and take a centred Gaussian field \(\varphi=(\varphi_x)_{x\in G}\) with precision \(J=aI+cA\), \(a>2dc\), \(c>0\) (positive definite: eigenvalues \(a+c\lambda_A\), \(\min\lambda_A=-2d\) at \(k=(\pi,\dots,\pi)\)). Coarse blocks are side-2 cubes (partition of \(G\), \(2^d\) sites per block, coarse torus side \(M/2\)); the coarse variable is the block average \(c_B=2^{-d}\sum_{x\in B}\varphi_x\). Fine cubes are side \(n'=2\) cubes \(I_x=\{x_\mu,x_\mu+1\}_\mu\), with exterior conditional expectations \(P'_x\), and
\[
T=\frac1{2^d}\sum_{x\in G}(I-P'_x),\qquad
Q=E[\,\cdot\mid c],\quad P=I-Q,\quad D_{\rm block}=PTP|_{H_v},\ H_v=\ker Q\cap L^2_0.
\]
In the first Gaussian chaos (linear functions \(f_v=\sum_x v_x\varphi_x\), inner product \(\langle f_v,f_w\rangle_{L^2}=v^TCw\), \(C=J^{-1}\)), the quadratic form of \(T\) is
\[
\langle f_v,Tf_v\rangle
=\frac1{2^d}\sum_{x\in G} v_{I_x}^{\,T}(J_{I_x,I_x})^{-1}v_{I_x},
\tag{1.1}
\]
since conditional covariance of \(\varphi_{I_x}\) given the outside is \((J_{I_x,I_x})^{-1}\).

### 1.2 Exact staggered eigenfunction
Let \(s_x=(-1)^{x_1+\cdots+x_d}\) and \(f=\sum_x s_x\varphi_x\).

- **Torus action.** Every torus edge connects opposite parity, so each vertex has \(2d\) neighbours all of sign \(-s_x\); hence
  \[
  (Js)_x= a\,s_x+c\sum_{y\sim x}s_y=(a-2dc)s_x,\qquad C s=\frac1{a-2dc}s.
  \]
- **Cube action.** Every side-2 cube \(I_x\) induces the \(d\)-cube graph \(Q_d\): each vertex \(y\in I_x\) has exactly one neighbour in \(I_x\) per coordinate (degree \(d\)), and all \(d\) of them have opposite sign. Thus \(J_{I_x,I_x}s_{I_x}=(a-dc)s_{I_x}\), so \((J_{I_x,I_x})^{-1}s_{I_x}=(a-dc)^{-1}s_{I_x}\) (the cube matrix is positive definite by strict diagonal dominance \(a>dc\), implied by \(a>2dc\)).
- **\(s\) is coarse-orthogonal.** Every coarse block \(B\) contains \(2^d\) sites, half of each sign, so \(\sum_{x\in B}s_x=(1-1)^d=0\). Hence \(\langle f,c_B\rangle_{L^2}=s^TC\,\mathbf 1_B=(a-2dc)^{-1}\sum_{x\in B}s_x=0\) for all coarse blocks; therefore \(f\in H_v\) (in first chaos, and odd so mean zero).
- **\(D_{\rm block}\) eigenvalue.** In (1.1), for each cube \(I_x\) containing a given site \(y\), the contribution at \(y\) is \(s_y/(a-dc)\); each site lies in exactly \(2^d\) cube starts (one per choice of cube start among the two adjacent pairs coordinated with the cube partition), hence
  \[
  T_{\rm mat}s=\frac1{2^d}\cdot 2^d\cdot\frac{s}{a-dc}=\frac{s}{a-dc}.
  \]
  Passing from quadratic forms to the operator on functions, \(T\) acts on coefficients by \(C^{-1}T_{\rm mat}=J\,T_{\rm mat}\), so
  \[
  T f = J\Big(\frac{s}{a-dc}\Big)=\frac{a-2dc}{a-dc}\,s=\lambda_* f.
  \]
  Since \(f\in H_v\), \(Pf=f\), and \(D_{\rm block}f=PTPf=PTf=\lambda_*f\). Thus \(\lambda_*\) is an exact eigenvalue of \(D_{\rm block}\), giving \(\lambda_{\min}(D_{\rm block})\le\lambda_*\) and \(\alpha_D\ge1/\lambda_*\).

For \(d=4\), \(a=1\), \(c=(1-\delta)/8\), \(0<\delta<1\) rational: \(a-8c=\delta>0\), \(a-4c=(1+\delta)/2\), so \(\lambda_*=2\delta/(1+\delta)<2\delta\) and \(\alpha_D>(2\delta)^{-1}\). The integer scaling \(a=8000,c=999\) corresponds to \(\delta=8/8000=1/1000\): \(a-8c=8\), \(a-4c=4004\), \(\lambda_*=8/4004=2/1001\), \(\alpha_D\ge1001/2\).

### 1.3 Reflection positivity and scope
- **1D (`d=1`) explicit RP proof (`PROVED`).** For \(J=aI+cA\) on \(\mathbb Z/M\), \(a>2c\), the covariance entries are \(C_n=f_0(-r)^{|n|}\) with \(f_0=1/\sqrt{a^2-4c^2}\) and \(r=(a-\sqrt{a^2-4c^2})/(2c)\in(0,1)\) (Fourier sum of \(1/(a+2c\cos k)\)). For reflection about a site with positive half-line \(A_+=\{1,\dots\}\), the RP matrix \(M_{ij}=C_{i+j}=f_0(-r)^{i+j}=f_0(-r)^i(-r)^j\) is rank-one PSD. Thus the local Gaussian is reflection-positive and \(\lambda_{\min}(D_{\rm block})\to0\) as \(c\uparrow a/2\) (for every fixed even \(M\), and for \(n'=2\) exactly \(\lambda_*=(a-2c)/(a-c)\); explicit exact check \(M=8,a=1,c=49/100\) gives \(\lambda_*=2/51\), `fibre_cert.py §B`). This already refutes a uniform fibre margin in the 1D local RP Gaussian class.
- **4D statement.** The antiferromagnetic precision \(J_+=aI+cA= S(aI-cA)S\) with \(S=\mathrm{diag}(s_x)\) is the staggered-sign conjugate of the standard ferromagnetic free field \(J_-=aI-cA\). The ferromagnetic massive lattice free field is reflection-positive for site-plane reflections (standard random-walk/transfer-matrix Gaussian RP theorem), and diagonal congruence by \(s_x s_y\) with \(s(\theta x)=s(x)\) for site-plane reflection preserves the PSD property of \(C_{A,\theta A}\). Thus the 4D model is reflection-positive as well. It remains a nonlocal-gauge, non-Wilson Gaussian model: **it does not refute actual 4D SU(2) Wilson uniform \(\alpha_D\).** Its role is as a local finite-range, fixed-aspect, RP Gaussian obstruction showing locality + positivity + RP + fixed aspect are insufficient without Wilson/gauge structure.
- **General cube side \(n'\).** For any fixed finite \(n'\) and cube \(I_x\), the restriction \(s_{I_x}\) is nonzero and \(J_{I_x,I_x}\succ0\) at \(a=2dc\) (minimum path adjacency eigenvector strictly above \(-2d\) for finite \(n'\)), so \(g_{n'}:=s_{I}^{T}(J_{I,I})^{-1}s_I>0\) stays bounded as \(a\downarrow2dc\); the same \(s\) is coarse-orthogonal and yields Rayleigh quotient \((a-2dc)g_{n'}/n'^d\to0\). Thus the obstruction applies to every fixed dyadic cube side \(n'\), with the coupling \(c/a\uparrow1/(2d)\) along the tower; no fixed-aspect anomaly is needed.
- **Reconciliation with earlier working reports.** Their nonlocal RP Gaussian has \(\alpha_D\sim n'^2\) along \(\rho=6K/n'^2\) with \(\kappa\to1/5\); the present nearest-neighbour model reaches \(\alpha_D\to\infty\) at fixed aspect by approaching the antiferromagnetic critical point, and is local. Both are model-class counterexamples, not Wilson.

---

## 2. Exact fibre/Schur/weighted-M2 dictionary (`PROVED`, Lean-checked)

For the scalar block \(T=\begin{pmatrix}A&C\\C&D\end{pmatrix}\) with \(A,D>0, AD>C^2\):
\[
S_V:=D-\frac{C^2}{A}=D(1-\kappa),\qquad
\alpha_D:=\frac1D,\quad \alpha:=\frac1{S_V},\quad
\kappa:=\frac{C^2}{AD},\quad \Lambda:=\frac{C^2}{A},\quad \tau:=D.
\]
Then:
\[
\boxed{\ \alpha_D\le\alpha=\frac{\alpha_D}{1-\kappa},\qquad
\frac{\Lambda}{\tau}=\kappa=\alpha_D\Lambda\ }
\tag{2.1}
\]
(all exact equalities except \(\alpha_D\le\alpha\), strict iff \(C\ne0\)). In arbitrary finite dimensions, earlier working reports give the sharp operator versions
\[
(1-\kappa)D\preceq S_V\preceq D,\qquad
\alpha_D\le\alpha\le\frac{\alpha_D}{1-\kappa},\qquad
\frac{\Lambda}{\tau}\le\kappa\le\alpha_D\Lambda,
\]
with both bounds attained by scalar/rank-one blocks. The two-sided identifications show exactly what a Wilson proof needs: fixed-margin SDPI follows from bounded \(\alpha_D\) plus weighted coherence \((W)\), and neither factor can be dropped (the local Gaussian counterexample gives \(\alpha_D\to\infty\) while \(\kappa\) stays bounded on tested shells; scalar S1' gives \(n^2\Lambda=1,\kappa=1/2,\alpha_D=n^2/2\)).

Sharp family \(S1'\): \((A,C,D)=(1,1/n,2/n^2)\), \(n\ne0\):
\[
\det=1/n^2>0,\quad \kappa=1/2,\quad \Lambda=1/n^2,\quad
n^2\Lambda=1,\quad \alpha_D=n^2/2,\quad \alpha=n^2=\frac{\alpha_D}{1-\kappa}.
\]
All proved in `FibreCore.lean`: `BlockF.fibre_dictionary`, `s1p_kappa`, `s1p_Lambda`, `s1p_alphaD`, `s1p_alpha`, `s1p_weighted_constant`.

---

## 3. Formalization and reproducibility

### 3.1 Lean 4 core (`FibreCore.lean`)
- Self-contained `import Init` only; no Mathlib; no `sorry`/admit/placeholder; definitions and theorems:
  - `BlockF` and scalar S1' results (`BlockF.fibre_dictionary`, `s1p_*`);
  - local Gaussian eigenvalue core (`lamStar`, `lamStar_4d_param`, `lamStar_4d_pos`, `lamStar_4d_lt_two_delta`, `lamStar_4d_alpha_bound`, `lamStar_integer_certificate`);
  - RP-Gaussian constant-mode exact values (`rp_1_16_values`).
- Compilation: `cd lean && lake env lean ../the working archive` → exit 0, no output.
- Axiom audit (`lean_audit.log`): all eight `#print axioms` queries report `[propext, Classical.choice, Quot.sound]` only (standard Lean kernel axioms; no `sorryAx`, no `Lean.ofReduceBool`).
- Statement fidelity: all Lean statements are exact rational/algebraic identities; no measure-theoretic or actual-Wilson claim is encoded in Lean.

### 3.2 Exact rational certificate (`fibre_cert.py` → `cert.log`: 72 PASS / 0 FAIL)
- §A: scalar dictionary and S1' exact checks (`n'=4,8,16,64`).
- §B: 1D exact \(M=8,n'=2\), \(a=1,c=49/100\): full exact \(J^{-1}\), \(T\)-matrix, \(Js=(a-2c)s\), \(T_{\rm mat}s=(a-c)^{-1}s\), coarse orthogonality, Rayleigh quotient \(2/51\), \(\alpha_D\ge51/2\).
- §C: 4D exact integer certificate \(M=4,d=4,n'=2,J=8000I+999A\): 256 sites; degree 8; every edge flips \(s\); \(Js=8s\); 16 coarse blocks with sign sum 0; every side-2 cube \(Q_4\) degree-4 and \(J_I s_I=4004s_I\); every site in 16 cube starts; \(T_{\rm mat}s=s/4004\); operator eigenvalue \(2/1001\); strict diagonal dominance \(8000>7992\) and \(8000>3996\) gives positive definiteness of \(J\) and all cube blocks; \(\alpha_D\ge1001/2\).
- §D: exact rational family \(\delta\in\{10^{-2},10^{-3},10^{-4},10^{-6}\}\): \(\lambda_*=2\delta/(1+\delta)\), \(0<\lambda_*<2\delta\), \(1/\lambda_*=(1+\delta)/(2\delta)\).
- §E: exact RP-Gaussian \(\rho=1/16\) values and \(D_0<\rho\).

---

## 4. Consumer bridge and status

- **Consumer constants (C11):** scalar dictionary (2.1) with S1' sharp constants; local Gaussian obstruction \((\lambda_*,\alpha_D)\) exact family; RP Gaussian constants at \(\rho=1/16\); product-Gaussian/product-measure baseline \(\lambda_{\min}(D_{\rm block})\ge1\) remains `QUOTE` report/406/126.
- **What this moves:** (i) exact equivalence \((W)\leftrightarrow M2\) in scalar rational core and sharp two-sided fibre comparison; (ii) a new **local finite-range RP Gaussian** counterexample showing no universal uniform \(\alpha_D\) follows from locality, positive-definite nearest-neighbour precision, fixed aspect, or reflection positivity alone; (iii) finished Lean/rational audit trail with zero `sorry` and standard axioms only.
- **What stays `OPEN`:** uniform \(\lambda_{\min}(D_{\rm block})\ge\lambda_0>0\) (equivalently \(\alpha_D\le\alpha_0\)) for actual 4D SU(2) Wilson at weak coupling/tuned tower and all intermediate non-Wilson interacting tower laws; actual-Wilson counterexample to uniform \(\alpha_D\); actual-Wilson weighted coherence \((W)\)/M2. No actual-Wilson theorem or counterexample is claimed.
- **Inherited constants checked:** report RP Gaussian \(\kappa=675/3619\), \(\Lambda=675/69184\), \(\alpha_D=1472/77\), \(D_0=77/1472\); report scalar blocks/S1'; report 1D/product Gaussian; no new errata found in those constants. earlier working reports had already established the sharp operator inequalities; our contribution is the local Gaussian counterexample and the Lean/exact-rational core.

**Credits:** internal report (fibre dictionary, exact product-Gaussian/RP formulas), report (sharp weighted-vs-M2 scalar/operator block dictionary, RP Gaussian model), report/128 (product/1D checks), report/417 (adjudicated constants and route map); Lean pattern follows public `YM/report/SDPIGram.lean` rational-algebra style (read-only). No external result is used as proof input; external status remains Clay "Unsolved" per report/HANDOFF (not re-fetched here).

**Final labels:** local Gaussian counterexample `PROVED` (exact model-class theorem; `COUNTEREXAMPLE` for universal local RP Gaussian fibre margin); scalar dictionary and S1' `PROVED` (Lean kernel-checked); RP Gaussian constants `PROVED` exact algebra (matching `QUOTE` report); actual 4D SU(2) Wilson uniform fibre margin, \((W)\), M2: `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
