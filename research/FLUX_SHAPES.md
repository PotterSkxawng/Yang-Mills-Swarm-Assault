# report (Campaign C04) - Shape-resolved flux/twist budgets, orbit trace/gap bounds, and exact 2+1D Z2 anisotropy tables

**Role:** Campaign C04 Chief (flux/twist sector thermodynamics and twisted-ratio constraints).
**Scope:** Complete finite-\(N\) flux/twist algebra on arbitrary rectangular spatial 3-tori; sharp shape-symmetry tables; exact finite-lattice 2+1D Z2 gauge transfer matrices across shapes and couplings as the tractable anisotropic testbed. No actual 4D SU(2) Wilson dynamics is assumed or proved.

---

## 0. Verdict at a glance

1. **Shape-resolved Walsh simplex and exact subset budget (`PROVED`, finite \(N\); conditional continuum under sector convergence).** On any rectangular spatial 3-torus (no cubic symmetry assumed), with \(p_e=Z_e/Z\), \(d_k=1-r_k=2\sum_{e:k\cdot e=1}p_e\),
   \[
   p_e=\frac18\sum_{k\in\mathbb Z_2^3}\chi_e(k)r_k,\qquad
   p_{\rm flux}=\frac18\sum_{k\ne0}d_k,\qquad
   p_e=\frac14\sum_{k:k\cdot e=1}d_k-p_{\rm flux}\quad(e\ne0).
   \tag{0.1}
   \]
   Hence all seven twisted ratios determine every sector probability \(p_e\) exactly, while any proper subset \(S\) has a sharp budget constant \(K_S=\max\{p_{\rm flux}:p\ge0,\ d_k\le1\ \forall k\in S\}\):
   \[
   \begin{array}{c|cccccc}
   S\text{ type (GL}(3,2)\text{ orbit)}&\text{basis }(3)&\text{4-set with line}&\text{4-cap}&5\text{-set}&6\text{-set}&\text{all }7\\ \hline
   \#\text{ sets}&28&28&7&21&7&1\\
   K_S&\frac32&\frac54&1&1&1&\frac78
   \end{array}
   \tag{0.2}
   \]
   and \(K_S=\infty\) for all \(35\) non-spanning sets (7 singles, 21 pairs, 7 lines). Exact rational primal vertices and dual multipliers certify every value (`lp_twist.py`, 127/127 subsets). If \(z\le A\le\delta:=e^{1/8192}-1\) and \(d_k\le(\delta-A)/[K_S(1+\delta)]\) for \(k\in S\), then \(X=\log\operatorname{Tr}R^T\le1/8192\); thresholds are sharp in the positive centre-graded transfer class (`PROVED` finite \(N\); `PROVED-CONDITIONAL` in the continuum under sector-resolved (P)).
2. **Shape symmetry hierarchy and orbit-resolved trace/gap bounds (`PROVED`, finite \(N\)).** Spatial rectangular shapes leave residual symmetry \(G=S_3\) (cube), \(S_2\) (two equal sides), or \(1\) (generic):
   - twist orbits on nonzero \(k\): \(S_3\): \(3,3,1\); \(S_2\): \(2,2,1,1,1\); \(1\): \(1^7\);
   - flux-sector orbits \(O\subseteq\mathbb Z_2^3\setminus\{0\}\): same size patterns; traces equal on each orbit;
   - under \(X\le c:=1/8192\), for every sector orbit of size \(g=|O|\) and bottom multiplicity \(m_e\),
     \[
     Z_e\le\frac{\delta-z}{g},\qquad
     sE_{e,0}\ge L+\log(g\,m_e),\qquad L:=\log(1/\delta)=9.0108523115\ldots
     \tag{0.3}
     \]
     Sharp at \(z=0\) by pure-orbit positive kernels; sharp at fixed \(z\) by tensoring with a neutral positive block. Table:
     \[
     \begin{array}{c|c|c}
     \text{shape}&\text{orbit sizes}& z=0,\ m_e=1\text{ sharp gap lower bounds}\\ \hline
     S_3\text{ cubic}&3,3,1&L+\log3=10.1094646\ \text{(non-singlet)},\quad L=9.0108523\ \text{(singlet)}\\
     S_2\text{ rectangle}&2,2,1,1,1&L+\log2=9.7039990\ \text{(pairs)},\quad L\ \text{(singlets)}\\
     \text{generic}&1^7&L\quad\text{(every sector)}
     \end{array}
     \tag{0.4}
     \]
   This extends the cubic table of report (`TRACE_TWIST`) across all rectangular shapes and corrects any use of a universal factor \(7\): the exact factor is the orbit size \(g\in\{1,2,3\}\), never \(7\).
3. **Twist-subset thresholds by shape (`PROVED`; exact LP).** With \(d_k\le\varepsilon\) for \(k\in S\), the sharp sufficient threshold is \(r_k\ge1-(\delta-A)/[K_S(1+\delta)]\). Consequences: generic boxes need a spanning set of \(3\) twists (any basis gives \(K=3/2\), threshold \(r_3(A)=(3+\delta+2A)/(3(1+\delta))\)); cubic symmetry lets **one axial twist** reach the same \(K=3/2\) (all three axial twists equal), while one weight-2 or weight-3 twist is blind (\(K=\infty\)); cubic class-pairs \(\{1,2\}\) and \(\{1,3\}\) give \(K=1\), \(\{2,3\}\) gives \(5/4\), all seven give \(7/8\); \(S_2\) has \(15\) saturated subsets with constants \(3/2,5/4,1,7/8\) and no single twist orbit controlling flux. Numeric \(r_{\rm req}(A=0)\): \(1-2\delta/[3(1+\delta)]=0.9999186248\) (\(K=3/2\)), \(1-4\delta/[5(1+\delta)]=0.9999023497\) (\(K=5/4\)), \(1-\delta/(1+\delta)=0.9998779371\) (\(K=1\)), \(1-8\delta/[7(1+\delta)]=0.9998604996\) (\(K=7/8\)).
4. **Exact anisotropic 2+1D Z2 gauge transfer matrices on rectangular tori (`NUMERICAL` finite matrices; toy, not 4D SU(2)).** Using cycle-space convolution with anisotropic couplings \((\beta_s,\beta_t)\), we compute exact sector spectra for shapes \(2\times2,2\times3,2\times4,3\times3\) (\(B=8,32,128,256\) per homology block; dense Jacobi for \(B\le32\), Lanczos \(m=56\) otherwise). Results: (i) the dominant nonzero-flux sector is always the shortest-cycle winding sector: \((1,0)\) for \(L_x<L_y\) (\(2\times3,2\times4\)) and the transposed \((0,1)\) for \(L_x>L_y\), tied at \(L_x=L_y\) (\(2\times2,3\times3\)); \((1,1)\) never dominates; (ii) **flux-vacuum switching** occurs only across the symmetry-protected aspect crossing \(L_x=L_y\) (and correspondingly the twisted-ratio ordering \(r_{10}\lessgtr r_{01}\) switches); no genuine re-entrant or thermal-\(n\) switching was found in \(n=1,2,3,4,6,8,12,16\) and nine \((\beta_s,\beta_t)\) anisotropy points; apparent switches in \(3\times3\) are exact floating-point ties of symmetry-degenerate sectors; (iii) coupling anisotropy does not change the dominant sector in the tested range. Table in §3.
5. **Partial-twist non-identifiability and explicit counterexamples (`COUNTEREXAMPLE` in the positive centre-graded transfer class, not actual Wilson).** All seven twists determine \(p_e\), but any non-spanning \(S\) leaves a nonzero sector \(e\perp S\) invisible: putting arbitrary flux weight in \(e\) gives \(r_k=1\) for all \(k\in S\) while \(X>c\) (e.g. cubic \(r_{(1,1,0)}=1\) with pure singlet flux \(>c\); cubic \(r_{(1,1,1)}=1\) with pure weight-2 orbit flux \(>c\); \(S_2\) any single twist orbit). Even a spanning proper subset cannot determine the dominant flux sector; three twists fix only \(3\) linear functionals of \(p\), so two positive probability vectors with the same measured twists can have different dominant sectors and different \(X\). One axial twist controls all flux **only** on the cubic box; on \(S_2\) or generic boxes it is blind.
6. **Consumer bridge to C02/C03 and FVC tori (`PROVED-CONDITIONAL` on sector convergence).** The four Smith/FVC tori have shapes \((2S,2S,2S)\) (i=0, \(S_3\)), \((2S,S,S)\) (i=1, \(S_2\)), \((2S,2S,S)\) (i=2, \(S_2\)), \((S,S,S)\) (i=3, \(S_3\)). Thus the shape table (0.2)-(0.4) applies blockwise: on i=0,3 one axial twist can replace the seven-twist package in the sufficient twist alternative (with the weaker \(K=3/2\) threshold \(q^*=3\delta_i/(2-3\delta_i)\), or all seven for the strongest \(K=7/8\)); on i=1,2 the \(S_2\) saturated table gives all minimal pairs. The necessary scalar torus bounds \(\theta_i\le t_i\), \(r_{i,k}\ge(1-t_i)/(1+t_i)\) and \(\ell_0\Delta_{\rm flux,i}\ge\log(G_{\rm flux,i}/t_i)\) of earlier working reports are unchanged; no factor \(7\) is introduced. For C02/C03 principal boxes: the minimal sufficient twisted-ratio package requires \(z_N(s)\le A\) plus a spanning twist set (three on generic boxes, one axial on cubic), and the orbit gap bounds (0.4) supply shape-sharp sector budgets.
7. **Status.** Exact finite-volume algebra and LP tables are `PROVED`; their continuum transfer is `PROVED-CONDITIONAL` on sector-resolved (P), which is `OPEN` for actual 4D SU(2) Wilson. The 2+1D Z2 transfer data are `NUMERICAL` finite-matrix results. Counterexamples are `COUNTEREXAMPLE` only in the positive centre-graded transfer class. Actual 4D SU(2) information about \(z_N(s)\), \(r_{k,N}(s)\), flux/neutral gaps and thermal traces at a fixed principal box along \(\beta_N\to\infty\), hence \((B^\circ)\)/\((P_{\rm sec})\), remains `OPEN`; no top-tier/a candidate result actual-Wilson breakthrough is claimed.

---

## 1. Finite-\(N\) shape-resolved Walsh dictionary and LP theorem

Let \(K=\mathbb Z_2^3\), \(\chi_e(k)=(-1)^{e\cdot k}\). On a rectangular spatial torus of any shape and any finite \(N,\beta,T\), let \(R\) be the positive normalized Wilson transfer operator, \(\Pi_e\) the flux projections, \(Z_e=\operatorname{Tr}(\Pi_e R^T)\ge0\), \(Z=\sum_eZ_e\), \(p_e=Z_e/Z\), \(z=Z_0-1\), \(r_k=\operatorname{Tr}(C_kR^T)/Z=\sum_e\chi_e(k)p_e\), \(d_k=1-r_k\). Reflection positivity gives \(r_k>0\) (`QUOTE` earlier working reports). Then exactly
\[
p_e=\frac18\sum_k\chi_e(k)r_k,\qquad
p_{\rm flux}=\frac{\varphi}{Z}=1-p_0=\frac18\sum_{k\ne0}d_k,\qquad
X=\log Z=\log(1+z)+\log(1+q),\quad q=\frac{p_{\rm flux}}{1-p_{\rm flux}}.
\tag{1.1}
\]
Also for \(e\ne0\), since \(\sum_{k\ne0}\chi_e(k)=-1\),
\[
p_e=\frac14\sum_{k:\,k\cdot e=1}d_k-p_{\rm flux}.
\tag{1.2}
\]
The criterion \(X\le c\) is exactly \(z+\varphi\le\delta\) and equivalently
\(z\le A,\ p_{\rm flux}\le(\delta-A)/(1+\delta)\) is sufficient/sharp for scalar data.

**Theorem 1.1 (sharp twist-subset LP; `PROVED` finite \(N\)).** For nonempty \(S\subseteq K\setminus\{0\}\), let
\[
K_S:=\max\Bigl\{\sum_{e\ne0}p_e:\ p_e\ge0\ (e\ne0),\ 2\sum_{e:k\cdot e=1}p_e\le1\ \forall k\in S\Bigr\}.
\tag{1.3}
\]
Then \(K_S=\infty\) iff \(\operatorname{rank}_{\mathbb F_2}S<3\); for spanning \(S\), \(K_S\) is given by (0.2), and the values are attained at explicit rational vertices with exact rational dual certificates (`lp_twist.py`, all 127 subsets; e.g. basis \(\{100,010,001\}\): \(p_{100}=p_{010}=p_{001}=1/2\), dual \(y=1\) on the three twists; four-set \(\{110,101,011,111\}\): \(p=1/4,1/4,1/4,1/2\), dual \(y=1/2,1/2,1/2,1\); all seven: \(p_e=1/8\), dual \(y_k=1/4\)).
Consequently, if \(z\le A\le\delta\) and \(r_k\ge1-\varepsilon\) for all \(k\in S\) with
\[
\varepsilon\le\frac{\delta-A}{K_S(1+\delta)},
\tag{1.4}
\]
then \(X\le c\); conversely for any larger \(\varepsilon\) (same \(A\)) there is a strictly positive symmetric \(8\times8\) group-circulant kernel tensored with a neutral block having \(X>c\) and all constraints \(d_k\le\varepsilon\).

*Proof.* (1.1)-(1.2) are Walsh inversion. For (1.3), homogeneity fixes \(\varepsilon=1\); the LP has 7 variables and 7 positivity constraints plus \(|S|\) inequalities. For spanning \(S\) it is bounded (every \(e\ne0\) is seen by some \(k\in S\)). Exact vertex enumeration over \(\mathbb Q\) and dual verification give the table; `lp_twist.log` records primal/dual pairs for all 9 \(GL(3,2)\) orbits (sizes \(7,21,28,7,28,7,21,7,1\), sum 127). Since the objective and constraints are \(G\)-invariant for any shape symmetry \(G\), averaging any optimal \(p\) over \(G\) yields a \(G\)-invariant optimum, so the same \(K_S\) is sharp in the \(G\)-symmetric class. Sharp kernels: for a target probability vector \(p\) with \(p_{\rm flux}\le1.3\times10^{-4}\), set \(\lambda_0=1\), \(\lambda_e=p_e/p_0\) (\(e\ne0\)), \(k(x)=\frac18\sum_e\lambda_e\chi_e(x)\); all entries satisfy \(k(x)\ge(1-7\cdot1.3\times10^{-4})/8>0.124>0\), so \(K(x,y)=k(x\oplus y)\) is strictly positive, symmetric, row-stochastic with simple Perron eigenvalue \(1\), realizes \(Z=1/p_0\), \(r_k=\sum_e p_e\chi_e(k)\), and inherits invariance under \(G\). Tensoring with the positive \(2\times2\) neutral block of eigenvalue \(A\) realizes the neutral trace bound \(A\) without changing twists. \(\square\)

**Shape-symmetry specializations (`PROVED`; exact tables in `shape_lp.log`).**
- \(G=S_3\) (cube): twist orbits are \(K_1=\{100,010,001\}\) (weight1, size3), \(K_2=\{110,101,011\}\) (weight2, size3), \(K_3=\{111\}\) (size1).
  Saturated \(S\) and \(K_S\): \(K_1\to3/2\); \(K_2,K_3\to\infty\); \(K_1\cup K_2\to1\); \(K_1\cup K_3\to1\); \(K_2\cup K_3\to5/4\); \(K_1\cup K_2\cup K_3\to7/8\). This reproduces report's five finite values and shows they are the \(S_3\)-saturated slice of the 9-orbit \(GL(3,2)\) table.
- \(G=S_2\) (two equal sides, swap coordinates 1,2): twist orbits \(\{001\}\), \(\{111\}\), \(\{110\}\), \(\{010,100\}\), \(\{011,101\}\) (sizes \(1,1,1,2,2\)); flux-sector orbits have sizes \(2,2,1,1,1\). There are \(31\) saturated nonempty subsets; finite \(K\) distribution: four sets with \(K=3/2\) (all minimal bounded sets have size \(3\): \(\{001\}\cup\{010,100\}\), \(\{111\}\cup\{010,100\}\), \(\{001\}\cup\{011,101\}\), \(\{111\}\cup\{011,101\}\)), four with \(K=5/4\), eleven with \(K=1\), and the full set with \(K=7/8\); \(11\) saturated sets are blind (\(K=\infty\)). No single twist orbit controls flux.
- \(G=1\) (generic box): all \(127\) subsets fall into the 9 \(GL(3,2)\) orbits of Theorem 1.1; minimal bounded sets are the 28 bases (3 twists), and adding twists improves \(K\) non-monotonically only through the orbit type (\(5/4\) for generic 4-sets, \(1\) for the special 4-caps/5-/6-sets, \(7/8\) for all seven).

## 2. Shape-orbit trace and gap theorem across shapes

Let \(G\le S_3\) be the residual permutation symmetry of the rectangular shape, acting on sectors \(e\in\mathbb Z_2^3\setminus\{0\}\) by coordinate permutations. Lemma 1.1 of report (cubic isospectrality) extends verbatim to any \(G\): \(Z_e=Z_{e'}\) and spectra coincide on \(G\)-orbits. Put \(g=|O|\) and common trace \(Z_O\). Then \(Z=1+z+\sum_O gZ_O\), \(\varphi=\sum_OgZ_O\).

**Theorem 2.1 (`PROVED` finite \(N\)).** Assume \(X\le c\) (i.e. \(z+\varphi\le\delta\)) and let \(m_e\ge1\) be the multiplicity of the bottom energy \(E_{e,0}\). For every sector orbit \(O\) of size \(g\):
\[
Z_O\le\frac{\delta-z}{g},\qquad
sE_{e,0}\ge L+\log(g\,m_e)\quad(e\in O),\qquad
L=\log(1/\delta).
\tag{2.1}
\]
These bounds are sharp at fixed \(z\in[0,\delta)\) in the \(G\)-symmetric strictly positive class (tensor the pure-orbit kernel \(T_O\) at \(X=c\) with a neutral block of excited trace \(z\)), and at \(z=0\) with \(m_e=1\) by the pure-orbit kernel \(T_O\) with \(Z_O=\delta/g\). For the three shape types, \(g\in\{3,3,1\}\) (\(S_3\)), \(\{2,2,1,1,1\}\) (\(S_2\)), \(\{1^7\}\) (generic), yielding (0.4). No factor \(7\) appears; \(G\ne S_3\) cannot use orbit-triple gaps \(L+\log3\) on singlets.

*Proof.* \(gZ_O\le\varphi\le\delta-z\) gives the trace bound; \(Z_O\ge m_e e^{-sE_{e,0}}\) gives the gap bound. Sharpness: pure-orbit group-circulant kernel with eigenvalues \(1\) on \(e=0\), \(\delta/g\) on each \(e\in O\), \(0\) elsewhere; entries \(k(x)=\frac18(1+\frac{\delta}{g}\sum_{e\in O}\chi_e(x))\ge(1-\delta/2)/8>0.124>0\) for \(g\ge1\) except? For \(g=1,O=\{111\}\) or weight-2 singlet? \(\delta\) times ±1: entries \((1\pm\delta)/8>0\). Cubic kernels \(K(\alpha,\beta,\gamma)\) of report give the symmetric cases; tensor with neutral \(2\times2\) block \(T_z\) gives fixed \(z\). \(\square\)

**Unconditional twist-deficit inequalities (`PROVED`).** Without assuming \(X\le c\),
\[
p_{\rm flux}=\frac18\sum_{k\ne0}d_k,\qquad
p_{\rm flux}\le\frac78\max_{k\ne0}d_k,\qquad
p_{\rm flux}\le K_S\max_{k\in S}d_k\ \ \text{for every spanning }S.
\tag{2.2}
\]
Under \(G=S_3\), \(p_{\rm flux}=(3d_1+3d_2+d_3)/8\) and the cubic polytope inequalities of report (e.g. \(p_{\rm flux}\le\frac32d_1\)) hold; under \(S_2\), \(p_{\rm flux}=(2d_{A}+2d_{B}+d_C+d_D+d_E)/8\) over the five twist orbits, and no single orbit alone bounds \(p_{\rm flux}\).

## 3. Exact anisotropic 2+1D Z2 gauge transfer matrix tables (toy testbed)

We construct the exact transfer matrix of 2+1D Z2 lattice gauge theory on rectangular spatial tori \(L_x\times L_y\) with separate spatial and temporal plaquette couplings \((\beta_s,\beta_t)\):
\[
T=C_sD_tC_s,\quad (D_t)_{mm'}=\delta_{mm'}\cosh(\beta_t)^E\tanh(\beta_t)^{|m|},\quad
(C_s)_{mm'}=ch\_\cdot\,d_{\rm map}(m\oplus m'),
\]
where cycles \(m\) are even subgraphs (dimension \(2^{V+1}\)), \(E=2V\), \(P=V\), \(ch=\cosh(\beta_s/2)^P\), \(th=\tanh(\beta_s/2)\), and \(d_{\rm map}\) accumulates \(th^{|S|}\) over plaquette subsets \(S\) with boundary \(\partial S=m\oplus m'\). At \(\beta_s=\beta_t=\beta\) this reproduces report's exact matrices to all printed digits. Cycle space splits as \(B\oplus H\), \(\dim B=V-1\), \(|H|=4\), so \(T\) block-diagonalizes into four homology sectors of size \(2^{V-1}\); \(C_s\) is an XOR convolution on \(B\) evaluated by fast Walsh-Hadamard transform. Eigenvalues: dense Jacobi for \(B=8,32\) (\(2\times2,2\times3\)); Lanczos with full reorthogonalization \(m=56\) for \(B=128,256\) (\(2\times4,3\times3\); stable to \(<10^{-8}\) between \(m=40,60,80\) at tested points). All numbers are double-precision finite matrices (`NUMERICAL`, toy).

**Isotropic shape table (select rows, \(c=1.220703125\times10^{-4}\)):**

\[
\begin{array}{c|c|r|r|r|r|r|r|r|r|r|c|c}
\text{shape}&\beta&n&X&z&q&r_{10}&r_{01}&r_{11}&\Delta_{10}&\Delta_{01}&\Delta_{11}&X\le c\\\hline
2\times2&0.60&16&1.05256e-4&2.2e-16&1.0526e-4&0.999895&0.999895&0.999790&0.6158&0.6158&1.0378&\text{yes}\\
2\times2&0.65&16&1.06988e-3&2.2e-16&1.0705e-3&0.998928&0.998928&0.997866&0.4709&0.4709&0.8086&\text{no}\\
2\times3&0.55&16&2.43853e-5&1.2e-14&2.4386e-5&0.999951&1.000000&0.999951&0.6638&1.3198&1.5669&\text{yes}\\
2\times3&0.60&16&7.16611e-4&2.6e-13&7.1687e-4&0.998568&1.000000&0.998567&0.4525&0.9954&1.1660&\text{no}\\
2\times4&0.55&16&5.03022e-5&6.0e-13&5.0304e-5&0.999899&1.000000&0.999899&0.6186&1.8140&1.9440&\text{yes}\\
2\times4&0.60&16&2.02191e-3&3.7e-11&2.0240e-3&0.995960&1.000000&0.995960&0.3877&1.3474&1.4240&\text{no}\\
3\times3&0.55&8&1.00201e-4&2.1e-8&1.0019e-4&0.999899&0.999899&0.999801&1.2390&1.2390&1.7644&\text{yes}\\
3\times3&0.60&8&2.15416e-3&5.5e-7&2.1559e-3&0.997789&0.997789&0.995816&0.8576&0.8576&1.2164&\text{no}
\end{array}
\]
All rows satisfy the exact \(M=4\) Walsh identities \(q=4/\sum_kr_k-1\) and \(\sum_{k\ne0}(1-r_k)=4q/(1+q)\) to \(<10^{-9}\); gaps \(\Delta_h=-\log(\lambda_{\max,h}/\lambda_{0,\max})\).

**Flux-vacuum switching findings (`NUMERICAL`).**
- Dominant nonzero-flux sector by ground gap (equivalently by \(Z_h(n)\) at every tested \(n\)) is \((1,0)\) whenever \(L_x<L_y\) (\(2\times3,2\times4\)), tied \((1,0)\sim(0,1)\) when \(L_x=L_y\) (\(2\times2,3\times3\)), and swaps to \((0,1)\) on transposing the torus. Sector \((1,1)\) is never dominant (e.g. \(2\times4,\beta=0.55\): gaps \(0.619,1.814,1.944\); \(3\times3,\beta=0.60\): \(0.858,0.858,1.216\)).
- Thermal weights \(Z_h(n)/\sum_{h'\ne0}Z_{h'}(n)\) at \(n=1,2,3,4,6,8,12,16\) show no genuine termination switch in any shape/\(\beta\); the only changes of argmax occur at exact symmetry ties \((1,0)\leftrightarrow(0,1)\) on square tori and are floating-point artifacts of degeneracy, not transitions. Example \(2\times3,\beta=0.6\): fractions \(p_{10}/p_{01}/p_{11}=0.460/0.285/0.255\) at \(n=1\), \(0.639/0.212/0.150\) at \(n=2\), \(0.984/0.013/0.003\) at \(n=8\), \(1.000/0.000/0.000\) at \(n=16\).
- Coupling anisotropy \((\beta_s,\beta_t)\) on \(0.4\le\beta_s,\beta_t\le1.5\) (nine points per shape, e.g. \((0.4,1.2),(1.2,0.4),(0.6,1.5),(1.5,0.6)\)) leaves the dominant sector unchanged: shortest-cycle sector wins everywhere tested, including cases where \(X\) crosses \(c\) (e.g. \(2\times2,(\beta_s,\beta_t)=(0.8,0.4)\): \(X=1.13e-4<c\), gaps \(1.222,1.222,2.087\); \((0.4,0.8)\): \(X=0.117\), gaps \(0.357,0.357,0.592\)).
- Twisted-ratio ordering tracks dominance: on a non-square box with \(L_x<L_y\) (where the shortest-cycle sector is \((1,0)\)), \(r_{01}\) is closest to \(1\) and \(r_{11}\le r_{10}<r_{01}\) in all tested rows (e.g. \(2\times3,\beta=0.60\): \(r_{10}=0.998568,r_{11}=0.998567,r_{01}=1.000000\)); transposition swaps \(r_{10}\leftrightarrow r_{01}\). On square tori \(r_{10}=r_{01}>r_{11}\). No ordering reversal between \(r_{11}\) and the dominant-twist ratio was observed across shapes or anisotropies.

## 4. Counterexamples and identifiability

**Proposition 4.1 (partial-twist non-identifiability; `PROVED` algebra, `COUNTEREXAMPLE` in the positive-sector class).**
1. *Hidden sector:* For any non-spanning \(S\ne\emptyset\), choose \(0\ne e\in S^\perp\). Positive data with flux only in sector \(e\) has \(r_k=1\) for all \(k\in S\) and \(X>c\) whenever its weight exceeds \(\delta\). E.g. cubic \(S=\{110,101,011\}\) (\(K_2\)) is blind to the singlet \(e=111\); cubic \(S=\{111\}\) (\(K_3\)) is blind to weight-2 orbit \(e=110\); \(S_2\) single twist orbits are blind to an explicit pair of sectors (sector orbit of size 2 or fixed sector).
2. *Dominant-sector ambiguity:* For any proper spanning \(S\) with \(|S|<7\), the linear map \(p\mapsto(d_k)_{k\in S}\) has a nonzero kernel direction \(\eta\) with \(\sum_{e\ne0}\eta_e=0\) (because \(p_{\rm flux}=(1/8)\sum_{k\ne0}d_k\) is not determined by \(S\)). Perturb a strictly positive \(p\) supported on two weight-one sectors with opposite signs along such \(\eta\) (small enough to keep positivity) to obtain two positive transfer data with identical measured twists \(r_k\) (\(k\in S\)), identical \(p_{\rm flux}\) and \(X\) if desired, but opposite ordering \(p_e>p_{e'}\) of the dominant flux sector. Thus no proper subset of twisted ratios determines the flux-vacuum sector; only all seven do.
3. *Sharpness witnesses:* The LP vertices of Theorem 1.1 are realized by strictly positive group-circulant kernels: e.g. for the cubic one-axial class \(S=K_1\), pure weight-1 orbit kernel with \((\alpha,\beta,\gamma)=(\delta/3,0,0)\) (report pure \(A\)) has entries \(\ge(1-\delta/3)/8>0.124\), \(Z=1+\delta\), \(X=c\), and \(r_1=r_{1c}=(3+\delta)/(3(1+\delta))\); the all-seven sharp kernel is \(K_7(\delta/7)\) with all twists \(r_{\rm all}=(7-\delta)/(7(1+\delta))\); the bad endpoint \(K_7(\delta/(4-3\delta))\) has all twists \(r_{\min}=(1-\delta)/(1+\delta)\) and \(X=2.136\times10^{-4}>c\).
4. *Not actual Wilson:* These are extremal positive centre-graded kernels (tensor neutral blocks for \(z>0\) and powers/tensor products as in report), not 4D SU(2) Wilson transfer matrices. They refute implications in the positive-sector class only.

## 5. Consumer bridge and FVC shape allocation

The four Smith/FVC transverse tori have rectangular shapes with nontrivial symmetry:
\[
T_0=(2S,2S,2S)\ (S_3),\quad T_1=(2S,S,S)\ (S_2),\quad T_2=(2S,2S,S)\ (S_2),\quad T_3=(S,S,S)\ (S_3).
\]
Hence:
- Per-torus sector-orbit gap/trace bounds from Theorem 2.1 hold with \(g=3,3,1\) on \(T_0,T_3\), and \(g=2,2,1,1,1\) on \(T_1,T_2\) (not uniformly \(g=1\) or \(7\)).
- In the twist alternative of the sufficient FVC criterion (`QUOTE` report Thm 3.1 / FVC Thm 2.2), one may replace the all-seven uniform twist condition by the shape-saturated LP thresholds (1.4) with \(K_S\) from Theorem 1.1 and \(G\)-saturation; on cubic tori a single axial twist has \(K=3/2\) (giving \(q_i^*=3\delta_i/(2-3\delta_i)\)), while all seven give the strongest \(K=7/8\) (\(q_i^*=7\delta_i/(8-7\delta_i)\)); on \(S_2\) tori the minimal bounded sets are the size-3 saturated pairs of `shape_lp.log` (constants \(3/2\) or \(1\)), and all seven give \(7/8\). The uniform weighted FVC slack must still satisfy \(\sum_iw_i2\log(1+q_i^*)\le2/137\); setting \(\delta_i=D_*/w_i\) is not valid (see C04 thread audit report).
- For C02/C03 principal boxes, the minimal sufficient twisted-ratio input is: \(z_N(s)\le A\) plus a spanning twist set \(S\). On a cubic principal box one axial twist suffices with threshold \(r_1\ge(3+\delta+2A)/(3(1+\delta))\); on a generic rectangular box three twists forming a basis are needed (same threshold); on \(S_2\) shapes the saturated pair table applies. Sector budgets under \(X\le c\): \(Z_e\le(\delta-z)/g_O\), \(sE_{e,0}\ge L+\log(g_Om_e)\).
- Necessary bounds of earlier working reports (scalar FVC constants \(t_i\), twist ratios \(\ge(1-t_i)/(1+t_i)\), corrected flux-gap \(\ell_0\Delta_{\rm flux,i}\ge\log(G_{\rm flux,i}/t_i)\)) remain unchanged and are not weakened by shape symmetry; the factor-7 error remains corrected.

## 6. Reproducibility

- `lp_twist.py` / `lp_twist.log` - exact rational LP classification of all 127 nonempty twist subsets under \(GL(3,2)\); primal/dual certificates; 9 orbits; `ALL LP CHECKS PASSED`.
- `shape_lp.py` / `shape_lp.log` - exact \(G\)-saturated tables for \(S_3,S_2,1\); orbit trace/gap constants; numeric \(A\)-tables; `ALL SHAPE TABLE CHECKS PASSED`.
- `aniso_2p1d.py`, `fast_2p1d.py`, `scan_2p1d.py` / logs - exact anisotropic 2+1D Z2 gauge transfer matrices (cycle-space convolution + FWT + dense Jacobi/Lanczos), reproduction of report isotropic rows, shape/anisotropy/n scans. `fast_2p1d.py` validates isotropic \(2\times2,2\times3\) against report; `scan_2p1d.py` produced the tables in §3.

Run: `cd the working archive && python3 lp_twist.py && python3 shape_lp.py && python3 scan_2p1d.py`.

## 7. Labels

`PROVED` (finite \(N\), exact algebra): Walsh dictionary (1.1)-(1.2); LP Theorem 1.1 with exact rational primal/dual certificates for all 127 subsets and all shape-symmetry specializations; sharp threshold (1.4) and sharpness kernels in the positive centre-graded class; shape-orbit Theorem 2.1 and unconditional inequalities (2.2); non-identifiability Proposition 4.1; exact isotropic 2+1D Z2 transfer construction and Walsh identities. `PROVED-CONDITIONAL` on sector-resolved (P): continuum versions of Theorems 1.1/2.1 and FVC shape allocation. `NUMERICAL`: all decimal thresholds/tables and finite 2+1D Z2 eigenvalues/gaps/twists (dense Jacobi/Lanczos, double precision). `COUNTEREXAMPLE`: finite strictly positive centre-graded kernels and partial-twist data of §4 (not actual 4D SU(2) Wilson). `OPEN`: actual 4D SU(2) Wilson values \(z_N(s),r_{k,N}(s),E_{e,0},m_e\), thermal flux traces at a fixed principal box along \(\beta_N\to\infty\); (P)/(P\(_{\rm sec}\)); \((B^\circ)\)/\((B_{\rm tun})\)/\(E\); any top-tier/a candidate result actual-Wilson claim.

*End of report report.*

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
