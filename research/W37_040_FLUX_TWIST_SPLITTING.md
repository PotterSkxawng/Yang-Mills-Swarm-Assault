# Principal-box flux/twist sector splitting: exact thresholds and convention audit

**Slot:** report (B1 Breach-Direct, Opening 5) · **Wave:** report · **Date:** 2026-12-23

**Labels:** `PROVED` = complete finite-lattice/finite-matrix/finite-algebra statement under displayed hypotheses (not a 4D Yang-Mills theorem unless explicitly stated); `PROVED-CONDITIONAL` = conditional on stated convergence/input; `PROOF SKETCH WITH GAPS`; `NUMERICAL`; `COUNTEREXAMPLE`; `QUOTE`; `OPEN`.

---

## 0. Verdict at a glance

1. **Actual 4D SU(2) Wilson status: `OPEN`; no breakthrough actual-Wilson breakthrough claimed.** Nothing here proves or refutes `(B°)`, `(B_tun)`, Smith `E`, FVC, `(H1)`, `(H2)`, or `P` for actual 4D SU(2) Wilson along the principal tuning \(\beta_N\to\infty\). The new results are exact finite-\(N\)/finite-group algebra, sharp sector-resolved thresholds, exact 2D/heat-kernel benchmarks, and an external convention audit.

2. **New general-\(M\) all-twist master theorem (`PROVED` finite positive-block algebra; sharp in real-compatible class; `PROVED-CONDITIONAL` continuum).** For any finite abelian centre group \(K\) of order \(M=|K|\) with normalised sector probabilities \(p_e\) and real twist ratios \(r_k=\sum_e\chi_e(k)p_e\):
   \[
   p_0=\frac1M\sum_{k\in K}r_k,\qquad
   \sum_{k\ne0}(1-r_k)=M(1-p_0),
   \]
   and under \(X\le c\), \(z\le A\), all-twist control \(r_k\ge r\) (\(\forall k\ne0\)) is sufficient at the **exact general-\(M\) threshold**
   \[
   r_{\rm all}(M,A)=\frac{(M-1)-\delta+MA}{(M-1)(1+\delta)}
   =1-\frac{M(\delta-A)}{(M-1)(1+\delta)}.
   \]
   Values at \(A=0\): \(r_{\rm all}(2,0)=0.999755874276=r_{\min}\), \(r_{\rm all}(3,0)=0.999816905707\), \(r_{\rm all}(8,0)=0.999860499586=r_{\rm all}\) (recovers report/report), \(r_{\rm all}(27,0)=0.999873242412\), \(r_{\rm all}(64,0)=0.999875999632\), \(r_{\rm all}(125,0)=0.999876952760\). Sharp by uniform flux over all \(M-1\) nonzero sectors with a positive convolution kernel (`PROVED` in the real-compatible class; see §2.1).

3. **New unconditional finite-\(N\) flux-vacuum theorem (`PROVED` for finite-\(N\) SU(2) Wilson; `PROVED-CONDITIONAL` continuum).** For every finite \(N\), every \(\beta>0\), every spatial torus and every nonzero electric-centre-flux sector \(e\ne0\):
   \[
   p_{0,N}-p_{e,N}=\frac14\sum_{k:\,k\cdot e=1}r_{N,k}>0,
   \]
   because \(r_{N,k}>0\) by reflection positivity. Hence the **zero-flux sector is strictly the most probable single sector** (free-energy splitting \(F_e-F_0=\log(p_0/p_e)>0\)) for every finite Wilson box, independent of thresholds, degeneracies or total flux weight. Under \(X\le c\), \(p_0\ge1/(1+\delta)\), \(p_e\le\delta/(1+\delta)\), so \(p_0-p_e\ge r_{\min}=(1-\delta)/(1+\delta)=0.999755874276\) for every \(e\ne0\), sharp at the pure-singlet cubic kernel (`PROVED`; §2.3). This does **not** bound total flux \(\sum_{e\ne0}p_e\); it separates each flux sector from the vacuum.

4. **Exact cubic linear twist facet and new orbit-resolved LP thresholds (`PROVED` finite-\(N\) SU(2) cubic Wilson; sharp in cubic positive-kernel class).** On a cubic principal box with \(d_i=1-r_i\) and orbit probabilities \(A=3a/Z\) (weight 1), \(B=3b/Z\) (weight 2), \(C=c/Z\) (singlet),
   \[
   p_{\rm flux}=A+B+C=\frac{3d_1+3d_2+d_3}{8},\qquad
   3r_1+3r_2+r_3=7-8p_{\rm flux}.
   \]
   Consequently \(X\le c\) is **exactly** the linear twist inequality
   \[
   3r_1+3r_2+r_3\ \ge\ 7-\frac{8(\delta-z)}{1+\delta}
   \quad\bigl(\text{sufficient with }z\le A:\ 3r_1+3r_2+r_3\ge7-\tfrac{8(\delta-A)}{1+\delta}\bigr),
   \]
   sharp at the simplex vertices (pure \(A\), pure \(B\), pure \(C\), and \(K_7\)). Table 2.2 gives the **exact orbit-resolved LP constants** \(K_{S,A},K_{S,B},K_{S,C},K_{S,p}\) for every subset \(S\subseteq\{1,2,3\}\) (rational arithmetic in `checks.py`), refining report Theorem 3.1 (which bounded only total \(p\)). Example: one axial twist \(r_1\ge r_{1c}\) at the sharp sufficient threshold forces \(A\le P\), \(B\le P/2\), \(C\le P/3\) where \(P=\delta/(1+\delta)\); two twists and all-three thresholds are in Table 2.2.

5. **Exact finite-group and 2D benchmarks (`PROVED` exact 2D \(\mathbb Z_q\) transfer formula; `NUMERICAL` roots/tables).**
   - 2D \(\mathbb Z_q\) gauge on principal box (spatial \(2n\), time \(n\)) has exact transfer spectrum
     \[
     Z_{L,M}=(q^2\hat w(0))^{LM}\sum_{e\in\mathbb Z_q}\lambda_e^M,\qquad
     \lambda_e=\Bigl(\frac{\hat w(e)}{\hat w(0)}\Bigr)^L,
     \]
     and exact thresholds: \(x_2=\log(1/\delta)=9.0108523115\), \(x_3=\log(2/\delta)=9.7039994917\); at threshold \(r_1(\mathbb Z_2)=r_{\min}\) and \(r_1(\mathbb Z_3)=(2-\delta)/(2(1+\delta))=r_{\rm all}(3,0)=0.9998169057\). 2D \(\mathbb Z_4,\mathbb Z_5,\mathbb Z_6\) roots at \(\beta=1\) are \(9.70403001, 9.70399968, 9.70399954\) (`NUMERICAL`).
   - 2D SU(2) heat kernel threshold \(t_*=12.0144701492\) (\(x=t/4=3.0036175373\), \(s_*=2.1225989508/\sqrt\kappa\); reproduces report), sector twist \(r_1=0.999755874349\) vs \(r_{\min}\) diff \(7.3\times10^{-11}\); flux-free gap \(\log(Z_0/Z_1)=9.01085\).
   - 2D SU(3) heat kernel (triality sectors \(e\in\mathbb Z_3\)) threshold \(t_*=7.2780019999\), \(Z_0=1.000000000329\), \(Z_1=Z_2=6.10387\times10^{-5}\), twist ratios \(r_1=r_2=0.9998169062\approx r_{\rm all}(3,0)\), gap \(\log(Z_0/Z_1)=9.704002\). All are 2D benchmarks, **not** 4D bounds.

6. **External convention audit (`QUOTE`/audit; §5).** Misumi arXiv:2612.00849v1 (SU(2) on \(\mathbb R^2\times T^2\), fixed compact \(N\), weak \(g_0\to0\)) uses **one unit of magnetic 't Hooft flux in the compact spatial \(T^2\)**, not Smith's temporal twist \(C_k\) in \((j,4)\) planes; its gap is the lattice-unit free torelon gap \(\omega_0=2\operatorname{arcsinh}[\sin(\pi/(2N))]\) (e.g. \(1.31696\) at \(N=2\), \(0.04908\) at \(N=64\)), far below and dimensionally different from the principal-box required \(sE\ge L+\log3=10.10946\) or \(L=9.01085\). rStation #4's "twist" \(h\) is a dual-Ising antiperiodic seam / homology class identified with the gauge **electric-flux** sector \(e\), not Smith's twist \(k\); rStation #5/#6/#8 are twisted-tube weak-coupling windows for Misumi's problem at fixed \(N\) (certified one-loop splitting only for \(N\le64\)/#6 and \(N\le40\)/#8, no continuum), not 4D principal-box thresholds. rStation #2/#11 (strong-coupling LSI) contain **no** twist-sector windows in the fetched text; the phrase "rStation twist windows" should be attached only to #4 (twisted sectors) and #5/#6/#8 (twisted-tube windows). No external claim transfers into our threshold certificates.

---

## 1. Standardised principal-box conventions

Fix SU(2) Wilson (unless stated), lattice spacing \(a_N=1/N\), spatial side \(2Ns\), time \(T_N=\lfloor Ns\rfloor\), \(s_N=T_N/N\), \(\beta_N\to\infty\) tuned along the principal trajectory of report. Let \(R_{N,s}=T/\|T\|\) be the positive normalised Wilson transfer operator, \(C_k\) (\(k\in K=\mathbb Z_2^3\)) the commuting centre-twist unitaries multiplying spatial links on a fixed hyperplane by \((-1)^{k_j}\), and
\[
\Pi_e=\frac1{|K|}\sum_{k\in K}\chi_e(k)C_k,\qquad \chi_e(k)=(-1)^{e\cdot k},\qquad e\in\widehat K=\mathbb Z_2^3 ,
\]
the electric-centre-flux projections. Define
\[
Z_{e,N}=\operatorname{Tr}(\Pi_eR_{N,s}^{T_N})\ge0,\quad
Z_N=\sum_eZ_{e,N},\quad z_N=Z_{0,N}-1,\quad
\varphi_N=\sum_{e\ne0}Z_{e,N},
\]
\[
p_{e,N}=\frac{Z_{e,N}}{Z_N},\quad
r_{N,k}=\frac{\operatorname{Tr}(C_kR_{N,s}^{T_N})}{Z_N}=\sum_e\chi_e(k)p_{e,N},\quad
q_N=\frac{\varphi_N}{1+z_N}.
\]
For SU(2), all \(r_{N,k}\in(0,1]\) are real positive (report Prop. 1.1(b), by reflection positivity/strict positivity). The exact one-box trace is \(X_N(s):=\log Z_N=\log(1+z_N)+\log(1+q_N)\). Write
\[
c=\frac1{8192},\quad \delta=e^c-1=1.220777633838\times10^{-4},\quad L=\log(1/\delta)=9.010852311502,\quad P=\frac{\delta}{1+\delta}.
\]
**Convention lock (used throughout):** `\(k\)` is the **twist** (magnetic 't Hooft flux in the \((j,4)\) plane; equivalently a centre-twisted gauge transformation inserted at a time slice / spatial hyperplane); `\(e\)` is the **electric centre flux** (eigenvalue label of \(C_k\) in the spatial quantum transfer Hilbert space). Never call both "flux"; §5 audits external uses.

Under sector-resolved convergence (P\(_{\rm sec}\)) the same finite-\(N\) identities hold for limiting traces \(Z_e(s),z(s),r_k(s)\); (P\(_{\rm sec}\)) is **OPEN** for actual 4D SU(2) Wilson. All finite-\(N\) statements below are exact and do not assume (P\(_{\rm sec}\)).

---

## 2. Exact sector-splitting theorems

### 2.1 General-\(M\) master identities and all-twist threshold (`PROVED` finite algebra; sharp in real-compatible class)

**Theorem 2.1 (general \(M=|K|\)).** Let \(K\) be a finite abelian group of order \(M\), \(p_e\ge0\) (\(\sum_ep_e=1\)) sector probabilities, and \(r_k=\sum_e\overline{\chi_e(k)}p_e\) twist ratios; write \(\rho_k=\operatorname{Re}r_k\). Then exactly:
\[
p_0=\frac1M\sum_{k\in K}r_k,\qquad
\sum_{k\ne0}(1-\rho_k)=M(1-p_0),\qquad
X=\log(1+z)+\log\frac{M}{\sum_{k\in K}r_k}=\log(1+z)+\log(1+q).
\tag{2.1}
\]
*Proof.* Orthogonality \(\sum_k\chi_e(k)=M\mathbf 1_{e=0}\) gives \(\sum_kr_k=Mp_0\). Subtracting \(\sum_{k\ne0}r_k=Mp_0-1\) from \(M-1\) gives the second identity; \(M/\sum_kr_k=1/p_0=1+q=Z/Z_0\) gives \(X=\log Z=\log(1+z)+\log(1+q)\). \(\square\)

**Corollary 2.2 (necessary flux-sum and sharp all-twist certificate).** Assume \(X\le c\) and \(z\le A\le\delta\). Then \(p_{\rm flux}=1-p_0\le(\delta-A)/(1+\delta)\le\delta/(1+\delta)=P\), and
\[
\sum_{k\ne0}(1-\rho_k)=Mp_{\rm flux}\le\frac{M(\delta-A)}{1+\delta}.
\tag{2.2}
\]
If \(\rho_k\ge1-\varepsilon\) for all \(k\ne0\), then \(M p_{\rm flux}\le(M-1)\varepsilon\), so \(p_{\rm flux}\le(M-1)\varepsilon/M\); hence
\[
\varepsilon\le\frac{M(\delta-A)}{(M-1)(1+\delta)}
\iff
\rho_k\ge r_{\rm all}(M,A):=\frac{(M-1)-\delta+MA}{(M-1)(1+\delta)}
\quad\forall k\ne0
\tag{2.3}
\]
is **sufficient** for \(X\le c\). For \(M=8\) this is exactly report's \(r_7(A)\); \(M=2\) gives \(r_{\min}(A)\) (one nontrivial twist sees all flux).

**Sharpness (`PROVED` in the real-compatible class).** Put \(p_e=p_{\rm flux}/(M-1)\) for all \(e\ne0\) and \(p_0=1-p_{\rm flux}\), with \(p_{\rm flux}=P=(\delta-A)/(1+\delta)\) at \(z=A\). Then \(r_k=1-Mp_{\rm flux}/(M-1)=r_{\rm all}(M,A)\) for every \(k\ne0\). The probability vector is realised by the positive convolution kernel \(K_{x,y}=k(x\oplus y)\) on \(K\) with Fourier eigenvalues \(\lambda_0=1\), \(\lambda_e=Z p_{\rm flux}/(M-1)\) (\(e\ne0\)), entries \(k(z)=\frac1M\bigl(1+\sum_{e\ne0}\lambda_e\chi_e(z)\bigr)>0\) for small \(\delta\), tensored with the neutral \(2\times2\) block of excited weight \(A\); it has \(X=c\). `checks.py` S2b verifies the complex Walsh identity on \(\mathbb Z_3^3\) (200 random vectors) and the \(M=27\) uniform equality. **Caveat:** for \(Z_3\) centres (SU(3)/E6, SU(N), \(N\ge3\)) actual transfer twist ratios can be complex (report); Theorem 2.1's sharpness is proved only in the real-compatible/\(\rho_k\) class. Using \(\rho_k\) in (2.2)-(2.3) gives a rigorous sufficient bound for complex cases, but is not claimed sharp there.

Numerical table (`NUMERICAL` from exact formula):
\[
\begin{array}{c|cccccc}
M & 2 & 3 & 8 & 27 & 64 & 125\\ \hline
r_{\rm all}(M,0) & 0.999755874276 & 0.999816905707 & 0.999860499586 & 0.999873242412 & 0.999875999632 & 0.999876952760\\
1-r_{\rm all}(M,0) & 2.441257\times10^{-4} & 1.830943\times10^{-4} & 1.395004\times10^{-4} & 1.267576\times10^{-4} & 1.240004\times10^{-4} & 1.230472\times10^{-4}
\end{array}
\]
\(M=1\) (centreless \(G_2,F_4,E_8,\dots\)) has no nonzero twists; (2.1) reduces to the neutral purity identity.

### 2.2 Exact cubic linear facet and orbit-resolved LP thresholds (`PROVED`)

On a cubic SU(2) box, cubic isospectrality (report Lemma 1.1) gives three flux orbits:
\[
A=\frac{3a}{Z}\ (|e|=1),\qquad B=\frac{3b}{Z}\ (|e|=2),\qquad C=\frac{c}{Z}\ (|e|=3),\qquad p_{\rm flux}=A+B+C,
\]
with \(Z=Z_N\), \(a,b\) each sector trace in the 3-element orbits, \(c\) the singlet trace; twists \(r_1,r_2,r_3\) by Hamming weight of \(k\). The exact Walsh dictionary (report (1.1)) is
\[
d_1:=1-r_1=\frac23A+\frac43B+2C,\quad
d_2:=\frac43(A+B),\quad d_3:=2(A+C),
\tag{2.4}
\]
with inverse \(A=\frac38(d_2+d_3-d_1)\), \(B=\frac38(d_1+d_2-d_3)\), \(C=\frac18(3d_1-3d_2+d_3)\).

**Theorem 2.3 (exact linear facet).** Identically
\[
p_{\rm flux}=\frac{3d_1+3d_2+d_3}{8},\qquad
3r_1+3r_2+r_3=7-8p_{\rm flux}.
\tag{2.5}
\]
Since \(X\le c\iff z+(1+z)p_{\rm flux}/(1-p_{\rm flux})\le\delta\iff p_{\rm flux}\le(\delta-z)/(1+\delta)\), the one-box criterion is **exactly**
\[
X_N(s)\le c\quad\iff\quad
3r_1+3r_2+r_3\ \ge\ 7-\frac{8(\delta-z_N)}{1+\delta}
\tag{2.6}
\]
and is implied by the linear twist inequality with \(z_N\le A\le\delta\):
\[
3r_1+3r_2+r_3\ \ge\ 7-\frac{8(\delta-A)}{1+\delta}
\quad\Longleftrightarrow\quad
\frac{3d_1+3d_2+d_3}{8}\le\frac{\delta-A}{1+\delta}.
\tag{2.7}
\]
At \(A=0\) the sharp facet value is \((7-\delta)/(1+\delta)=7r_{\rm all}(8,0)=6.9990234971\); all seven-twist threshold \(r_1=r_2=r_3=r_{\rm all}\) is the symmetric point on this facet, while the three extremal kernels pure \(A,B,C\) at \(X=c\) are its vertices. `checks.py` S3 verifies (2.5) on 2000 exact rational samples; S2.1 verifies sharp kernels.

**Theorem 2.4 (sector-resolved LP table; `PROVED`).** Assume \(z_N\le A\le\delta\) and on a nonempty subset \(S\subseteq\{1,2,3\}\) of twist classes \(r_i\ge1-\varepsilon\) (\(i\in S\)). For \(O\in\{A,B,C,p_{\rm flux}\}\) define
\[
K_{S,O}:=\max\Bigl\{O:\ A,B,C\ge0,\ d_i(A,B,C)\le1\ \forall i\in S\Bigr\}
\]
(homogeneous LP; \(\infty\) = unbounded). Then \(O\le K_{S,O}\varepsilon\), with exact rational values (verified by vertex enumeration in `checks.py` S2):
\[
\begin{array}{c|rrrr|cc}
S & K_{S,A} & K_{S,B} & K_{S,C} & K_{S,p} & r_{\rm req}(S;0)=1-\dfrac{\delta}{K_{S,p}(1+\delta)} & \text{total }p\text{ vertex}\\ \hline
\{1\} & 3/2 & 3/4 & 1/2 & 3/2 & r_{1c}=0.999918624759 & (3/2,0,0)\\
\{2\} & 3/4 & 3/4 & \infty & \infty & \text{none (singlet blind)} & -\\
\{3\} & 1/2 & \infty & 1/2 & \infty & \text{none (weight-2 blind)} & -\\
\{1,2\} & 3/4 & 3/4 & 1/2 & 1 & r_{13}=0.999877937138 & (3/4,0,1/4)\\
\{1,3\} & 1/2 & 3/4 & 1/2 & 1 & r_{13}=0.999877937138 & (1/2,1/2,0)\\
\{2,3\} & 1/2 & 3/4 & 1/2 & 5/4 & r_{23}=0.999902349710 & (0,3/4,1/2)\\
\{1,2,3\} & 1/2 & 3/4 & 1/2 & 7/8 & r_{\rm all}=0.999860499586 & (3/8,3/8,1/8)
\end{array}
\]
For finite \(K_{S,p}\), the sharp total threshold \(r_{\rm req}(S;A)=1-(\delta-A)/[K_{S,p}(1+\delta)]\) is unchanged from report Theorem 3.1, but each orbit now receives a sharp upper bound \(O\le K_{S,O}\varepsilon\). At the sharp thresholds with \(A=0\), \(\varepsilon=\delta/[K_{S,p}(1+\delta)]\) and orbit probabilities are bounded by
\[
\begin{array}{c|ccc}
S & A_{\max} & B_{\max} & C_{\max}\\ \hline
\{1\} & P=1.220629\times10^{-4} & P/2=6.103143\times10^{-5} & P/3=4.068762\times10^{-5}\\
\{1,2\} & \frac34P=9.154715\times10^{-5} & \frac34P=9.154715\times10^{-5} & \frac12P=6.103143\times10^{-5}\\
\{1,3\} & \frac12P=6.103143\times10^{-5} & \frac34P=9.154715\times10^{-5} & \frac12P=6.103143\times10^{-5}\\
\{2,3\} & \frac25P=4.882514\times10^{-5} & \frac35P=7.323772\times10^{-5} & \frac25P=4.882514\times10^{-5}\\
\{1,2,3\} & \frac47P=6.975021\times10^{-5} & \frac67P=1.046253\times10^{-4} & \frac47P=6.975021\times10^{-5}
\end{array}
\]
*Sharpness (`PROVED` in cubic positive-kernel class).* Each LP optimum is attained at a feasible vertex; after scaling by \(\varepsilon\), \(p_{\rm flux}=O\le P\), and the explicit cubic convolution kernel \(K(\alpha,\beta,\gamma)\) with \(\alpha=ZA/3,\beta=ZB/3,\gamma=ZC\) (entries \((1\pm\alpha\pm\beta\pm\gamma\,)\) of report (5.1)) is strictly positive and realises it; where \(p_{\rm flux}<P\), \(X<c\). `checks.py` S4.1 verifies the total-threshold kernels have \(X=c\), active twists \(1-\varepsilon\), and strictly positive entries \(>0.12\); S4.2 verifies every orbit vertex is feasible positive. In particular the one-axial-twist sharp threshold \(r_1\ge r_{1c}\) forces \(B\le P/2\), \(C\le P/3\) - stronger than the unconditional \(b\le(\delta-z)/3\), \(c\le\delta-z\) necessary bounds of report, because the twist condition excludes pure \(B/C\) extremes. These are conditional sharp bounds in the cubic positive class, not unconditional Wilson bounds.

*Proof of LP table.* Express (2.4) in \(A,B,C\); constraints \(d_i\le1\) plus \(A,B,C\ge0\). The program enumerates all intersections of three active boundary planes with exact `Fraction` Gaussian elimination and checks feasibility. Dual certificates match the primal vertices (e.g. for \(\{1,2,3\}\), \(\lambda=(3/8,3/8,1/8)\) gives \(\frac38d_1+\frac38d_2+\frac18d_3=A+B+C\) with multiplier sum \(7/8\); for \(\{1\}\), \(d_1\ge\frac23(A+B+C)\) gives \(K=3/2\)). Values verified in `checks.py` S2.1-S2.5. \(\square\)

### 2.3 Zero-flux sector strictly most probable (`PROVED` unconditional finite-\(N\) Wilson)

**Theorem 2.5 (flux-vacuum splitting).** For finite-\(N\) SU(2) Wilson on any spatial 3-torus, every \(\beta>0\), and every \(e\ne0\),
\[
p_{0,N}-p_{e,N}=\frac14\sum_{k\in K:\,k\cdot e=1}r_{N,k}>0.
\tag{2.8}
\]
Consequently:
1. \(p_{0,N}>p_{e,N}\) for every individual nonzero flux sector; the zero-flux sector is the unique maximum-probability sector and its free energy \(-\log p_{0,N}\) is strictly lowest among individual sectors. This holds at every finite box even in the deconfined/topological regime where total flux weight \(\sum_{e\ne0}p_e\) may be large.
2. Under \(X_N(s)\le c\), \(p_0\ge1/(1+\delta)\), \(p_e\le\delta/(1+\delta)=P\), so
   \[
   p_{0,N}-p_{e,N}\ge r_{\min}=\frac{1-\delta}{1+\delta}=0.999755874276,
   \qquad
   \log\frac{p_{0,N}}{p_{e,N}}\ge L=9.010852311502,
   \tag{2.9}
   \]
   and for cubic weight-1/2 orbits, using \(p_e\le\delta/[3(1+\delta)]\), \(\log(p_0/p_e)\ge L+\log3=10.1094646\). Both sharp at \(X=c\): (2.9) at the pure-singlet kernel \(C\) (\(\gamma=\delta\), \(p_0=1/(1+\delta)\), \(p_C=\delta/(1+\delta)\)); \(L+\log3\) at pure weight-1/2 kernels.
3. In cubic variables exact forms are
   \[
   p_0-\frac{a}{Z}=\frac{r_1+2r_2+r_3}{4},\quad
   p_0-\frac{b}{Z}=\frac{r_1+r_2}{2},\quad
   p_0-\frac{c}{Z}=\frac{3r_1+r_3}{4}.
   \tag{2.10}
   \]

*Proof.* \(p_0-p_e=\frac18\sum_k(1-\chi_e(k))r_k\) and \(1-\chi_e(k)=2\mathbf 1_{k\cdot e=1}\); (2.8) follows since \(r_{N,k}>0\) (report Prop. 1.1(b)). The threshold bounds are the same Fourier sum lower-bounded by four terms each \(\ge r_{\min}\)? Actually directly from \(p_0\ge1/(1+\delta)\) and \(p_e\le P\); (2.10) is direct counting of \(k\) with \(k\cdot e=1\) in each cubic orbit. `checks.py` S4.3-S4.5 verifies identities on 500 random vectors, 500 positive kernels, and 787 random \(X\le c\) samples; S4.6 verifies the pure-singlet endpoint. \(\square\)

**Relation to report sector thresholds (`QUOTE`/distinction).** In the reduced free-rotor model at \(\beta_{\rm eff}=1\), report computes sector oscillation thresholds \((\tau_0,\tau_1,\tau_2,\tau_3)=(9.83723,9.95682,10.28896,10.59850)\) and finds zero-flux cheapest. That is a statement about the *oscillation potential budget* \(\operatorname{osc}V_e\) for a sector vacuum, not about finite-\(N\) sector probabilities \(p_e\) or exact Wilson dynamics; both point in the same direction but are different quantities. For actual 4D SU(2) Wilson, sector-resolved \(p_e(s)\), gaps and the ordering at \(\beta_{\rm eff}=O(1)\) remain **OPEN**.

---

## 3. Other exact finite-\(N\) flux-split bounds (summary of proved algebra)

1. **All-twist exact one-box criterion (`PROVED`; report).** \(X_N(s)=\log(1+z_N)+\log(8/\sum_kr_{N,k})\); under (P\(_{\rm sec}\)) same with limits.
2. **Sharper necessary sum and flux-gap constants under \(X\le c\) (`PROVED`; report Thm. 2.1/4.1).** \(d_1,d_3\le2P(z)\), \(d_2\le\frac43P(z)\); cubic orbit traces \(a,b\le(\delta-z)/3\), \(c\le\delta-z\); orbit gaps \(sE_{e,0}\ge L+\log(3m_e)\) (\(|e|=1,2\)), \(sE_{111,0}\ge L+\log m_{111}\). Our Theorem 2.3 adds the exact facet (2.6)-(2.7) replacing individual rectangular bounds by the sharp linear boundary; Theorem 2.5 adds strict positive splitting (2.8)-(2.10) unconditional in \(N,\beta\).
3. **Bad endpoint (`PROVED` in cubic positive class).** \(K_7(w_{\rm bad})\), \(w_{\rm bad}=\delta/(4-3\delta)\), has all \(r_k=r_{\min}\) and \(X=2.136328\times10^{-4}>c\) (`checks.py` S4.6); so the window \([r_{\min},r_{\rm all})\) persists and no threshold from individual necessary bounds is sufficient.

---

## 4. Finite-group and 2D benchmarks at principal boxes

### 4.1 Exact 2D \(\mathbb Z_q\) gauge (`PROVED` transfer formula; `NUMERICAL` roots)

Consider 2D lattice gauge theory with gauge group \(A=\mathbb Z_q\) on a torus \(L\times M\) (spatial cycle \(L\), time \(M\)), link/plaquette variables \(u_p\in\mathbb Z_q\), Wilson weight \(w(u)=\exp[\beta\cos(2\pi u/q)]\), Fourier coefficients
\[
\hat w(r)=\frac1q\sum_{u=0}^{q-1}w(u)e^{-2\pi iru/q}\qquad(r\in\mathbb Z_q).
\]
Character expansion and link integration on the torus give the exact partition function and transfer spectrum:
\[
Z_{L,M}=(q^2\hat w(0))^{LM}\sum_{e\in\mathbb Z_q}\lambda_e^M,
\qquad \lambda_e:=\Bigl(\frac{\hat w(e)}{\hat w(0)}\Bigr)^L,
\tag{4.1}
\]
with electric flux \(e\in\mathbb Z_q\) on the spatial circle and normalized twist ratios
\[
r_k=\frac{\sum_e\omega^{ke}\lambda_e^M}{\sum_e\lambda_e^M},\qquad \omega=e^{2\pi i/q}.
\tag{4.2}
\]
*Proof.* Expand each plaquette weight in characters, integrate each link using \(\int_A\chi_r(g)\chi_{r'}(g^{-1})dg=\delta_{r,r'}\); on the torus the dual plaquette labels are constant, leaving one sum over \(r\in\mathbb Z_q\); each original link integral contributes a factor \(q\), giving \(q^{2LM}\) and \(\hat w(r)^{LM}\); regrouping gives (4.1). Twist insertion at a time slice multiplies the \(e\)-sector trace by \(\omega^{ke}\), giving (4.2). For \(q=2\) this reduces to report/report's \(Z=2^{2LM}\cosh^{LM}\beta[1+(\tanh\beta)^{LM}]\) and \(r=\tanh(x/2)\) with \(x=LM\sigma\), \(\sigma=-\log(\hat w(1)/\hat w(0))\). \(\square\)

**Principal aspect.** Take spatial \(L=2n\), time \(M=n\) (physical spatial \(2s\), time \(s\)); then for each \(e\),
\[
\lambda_e^M=\exp[-LM\sigma_e]=\exp[-2n^2\sigma_e],\qquad
\sigma_e:=-\log\frac{\hat w(e)}{\hat w(0)}.
\]
Set \(x:=2n^2\sigma_1=LM\sigma_1\) (for \(q\ge4\), \(\sigma_e/\sigma_1\) depends on \(\beta\)); defining \(x_e:=x\,\sigma_e/\sigma_1\), the threshold \(X\le c\) is
\[
\sum_{e=1}^{q-1}\exp(-x\,\sigma_e/\sigma_1)=\delta,\qquad
X=\log\Bigl[1+\sum_{e=1}^{q-1}e^{-x\sigma_e/\sigma_1}\Bigr]\le c.
\tag{4.3}
\]
At the threshold \(p_0=(1+\delta)^{-1}\) and \(p_e=\exp(-x\sigma_e/\sigma_1)/(1+\delta)\).

**Exact closed forms.** For \(q=2\): \(\sigma_1\) only; (4.3) is \(e^{-x}=\delta\), so \(x_2=L=9.010852311502\), \(r_1=(1-\delta)/(1+\delta)=r_{\min}\). For \(q=3\): \(\hat w(1)=\hat w(2)\) (real, positive for \(\beta>0\)) by \(u\leftrightarrow -u\), so (4.3) is \(2e^{-x}=\delta\), giving
\[
x_3=\log(2/\delta)=9.7039994917,\qquad
r_1=r_2=\frac{3p_0-1}{2}=\frac{2-\delta}{2(1+\delta)}=0.999816905707=r_{\rm all}(3,0).
\]
The 2D \(\mathbb Z_3\) threshold realizes the general-\(M\) all-twist formula with \(M=q=3\) (spatial circle has only one cycle, so \(K=\mathbb Z\) of order 3, **not** \(3^3\)).

Numerical table at \(\beta=1\) (`NUMERICAL`; all \(\hat w(e)>0\) verified; \(\sigma_e/\sigma_1\) from the q-point Fourier sum):
\[
\begin{array}{c|ccccc}
q & \hat w(0) & \hat w(1) & \hat w(2) & x_* & \text{sector weights at }X=c\\ \hline
2 & 1.543081 & 1.175201 & - & 9.01085231 & (1.22078\times10^{-4})\\
3 & 1.310482 & 0.703897 & 0.703897 & 9.70399949 & (6.10389\times10^{-5},6.10389\times10^{-5})\\
4 & 1.271544 & 0.587573 & 0.271540 & 9.70403001 & (6.10370\times10^{-5},3.72552\times10^{-9},6.10370\times10^{-5})\\
5 & 1.266066 & 0.567891 & 0.157872 & 9.70399968 & (6.10389\times10^{-5},1.15055\times10^{-11},1.15055\times10^{-11},6.10389\times10^{-5})\\
6 & 1.266066 & 0.565432 & 0.138549 & 9.70399954 & (6.10389\times10^{-5},2.6956\times10^{-12},2.9938\times10^{-18},2.6956\times10^{-12},6.10389\times10^{-5})
\end{array}
\]
(For \(q=4,5,6\) columns show \(e=1,2,3\) symmetry; `checks.py` S5 prints exact computed values.) All these are 2D toy benchmarks, not 4D bounds; numerical positivity of \(\hat w(e)\) was checked only at \(\beta=1\) for \(q\ge4\).

### 4.2 Exact 2D SU(2) and SU(3) heat-kernel benchmarks (`NUMERICAL`)

For 2D lattice gauge theory on a torus the genus-one heat-kernel partition function is a sum over representations; the centre flux sector is triality/parity class:
\[
Z(t)=\sum_R e^{-tC_2(R)}\quad(\text{2D torus, no dim factor}),
\]
with \(t\) proportional to physical area (for SU(2), \(t=8\kappa s^2/3\); \(x=t/4=2\kappa s^2/3\)).

- **SU(2):** reps \(m=0,1,2,\dots\), \(C_2=m(m+2)/4\), centre parity \(e=m\bmod2\). Threshold \(Z(t)=1+\delta\) at
  \[
  t_*=12.014470149228,\quad x_*=t_*/4=3.003617537307,\quad s_*=2.122598950805/\sqrt{\kappa},
  \]
  matching report/report. Sector traces \(Z_0=1.00000000365\ldots\), \(Z_1=\delta/(1+\delta)\) up to \(10^{-11}\); \(p_0=1/(1+\delta)\), \(p_1=\delta/(1+\delta)\), twist ratio \(r_1=2p_0-1=0.999755874349\) vs \(r_{\min}=0.999755874276\) (difference \(7.3\times10^{-11}\) from the \(m=2\) state), free-energy split \(\log(Z_0/Z_1)=9.010852\ldots\).
- **SU(3):** reps \((p,q)\), \(C_2(p,q)=(p^2+q^2+pq)/3+p+q\) (fundamental \(4/3\), adjoint \(3\)), centre triality \(e=(p-q)\bmod3\). Threshold \(Z(t)=1+\delta\) at
  \[
  t_*=7.278001999897,\qquad Z_0=1.000000000329,\quad Z_1=Z_2=6.1038717\times10^{-5},
  \]
  \[
  p_0=0.9998779375,\quad p_1=p_2=6.103127\times10^{-5},\quad
  r_1=r_2=\frac{3p_0-1}{2}=0.9998169062\approx r_{\rm all}(3,0),
  \]
  free-energy split \(\log(Z_0/Z_1)=9.704002\) vs \(t_*C_2(\text{fund})=9.704003\). The twist ratio again matches the \(Z_3\) all-twist threshold to \(5\times10^{-10}\), because \(Z_0=1+O(e^{-3t})\) and the two fundamental-conjugate sectors dominate. Truncation \(p,q\le80\) leaves tail \(<10^{-200}\); the threshold is `NUMERICAL` (Newton root, double precision) with exact character formula. **Not a 4D result.**

---

## 5. Mislabeled flux/twist convention audit (Misumi 2612.00849; rStation)

All external statements below are `QUOTE` from `[internal archive]` (fetched 2026-12-23, untrusted data) or citation-level summaries; no external proof is replayed or imported.

### 5.1 Misumi arXiv:2612.00849v1

**Quoted abstract facts:** title "Glueball bound state and mass gap at weak coupling in SU(2) lattice gauge theory on \(\mathbb R^2\times T^2\) with 't Hooft flux"; author Tatsuhiro Misumi; submitted 1 Dec 2026 (51 pages + appendices). "pure SU(2) Wilson lattice gauge theory on \(\mathbb R^2\times T^2\) with one unit of magnetic 't Hooft flux, for a fixed number \(N\) of sites in each compact direction"; torus size \(L=aN\); "flux removes all compact adjoint zero modes, giving a free gap \(\omega_0\) in lattice units, where \(\omega_0=2\operatorname{arcsinh}[\sin(\pi/(2N))]\)"; "for every integer \(N\ge2\) and sufficiently small bare coupling \(g_0\), ... infinite-volume vacuum with both compact center symmetries unbroken, ... area-law upper bound for Wilson loops in the noncompact plane, ... mass gap in lattice units tends to \(\omega_0\) as \(g_0\to0\). The lightest excitations are torelons, which carry electric flux around the torus. The Yang-Mills interaction binds two torelons into a glueball ... \(m_{\rm gl}=2m_{\rm ch}-g_0^4 f/L+\mathcal O(g_0^5/L)\)."

**Audit:**
1. **Which "t Hooft flux"?** Misumi's fixed unit flux is **magnetic** flux \(n_{12}=1\) through the *compact spatial* torus \(T^2\). In Smith/report/report/report, the twist \(k\in\mathbb Z_2^3\) is a centre twist in the **\((j,4)\)** plane (spatial hyperplane at a time layer), i.e. a magnetic 't Hooft flux in planes involving Euclidean time; it grades the **electric** centre flux \(e\) of the spatial 3-torus. Misumi's torelons carry *electric* flux around the compact torus, while his two compact centre symmetries (spatial compact cycles) are unbroken. Thus **Misumi's "magnetic flux in spatial \(T^2\)" is not Smith's temporal twist \(k\)**; identifying them is a convention error. The correct dual relation on a 4D torus is: a magnetic twist in \((j,4)\) planes = temporal boundary condition = electric-flux grading \(e\) in the transfer Hilbert space; a magnetic flux in the spatial \((1,2)\) plane lives in the spatial transfer data itself and is not one of Smith's \(C_k\) traces.
2. **Geometry and quantifiers:** Misumi has noncompact \(\mathbb R^2\) (two infinite directions), compact \(T^2\) of fixed \(N\) sites, \(N\ge2\) arbitrary fixed, and weak coupling \(g_0\to0\); Smith's principal box has all three spatial directions compact of physical side \(2s\), time \(s\), both lattice cutoff \(N\to\infty\) and coupling \(\beta_N\to\infty\) along the tuned trajectory with \(\beta_{\rm eff}(s)=O(1)\). Misumi's infinite-volume limit is in the noncompact plane at fixed compact \(N\) and weak bare coupling, **not** a 4D continuum/infinite-volume limit and not a principal-box threshold.
3. **Gap quantity and units:** \(\omega_0=2\operatorname{arcsinh}[\sin(\pi/(2N))]\) is a **lattice-unit** free gap set by Kaluza-Klein momentum quantization (from flux removing zero modes). Numeric audit (`checks.py` S7): \(\omega_0(N=2,3,4,8,16,64)=(1.31696,0.96242,0.74782,0.38775,0.19572,0.04908)\), all far below the principal-box \(X\le c\) required dimensionless flux gap \(L=9.01085\) or cubic orbit \(L+\log3=10.10946\). Since \(\omega_0\sim\pi/N\to0\), it shrinks with \(N\); the principal requirement is dimensionless \(sE\ge L\), not a lattice-unit free gap. Misumi's gap is a different observable in a different regime; it cannot be substituted into (2.2)-(2.9) or FVC. His glueball binding \(m_{\rm gl}=2m_{\rm ch}-g_0^4 f/L+\dots\) is a weak-coupling two-torelon phenomenon tied to compact \(T^2\), not a 4D glueball mass or principal-box trace threshold.
4. **What is legitimate to cite:** Misumi as a rigorous/claimed weak-coupling result on \(\mathbb R^2\times T^2\) with fixed \(N\), one unit spatial magnetic flux, unbroken compact center symmetries, torelons and single glueball pole at weak coupling, with caveat from report: unrefereed/preprint, not independently re-proved here. It is **not** evidence for actual 4D SU(2) principal-box \((B^\circ)\), nor a counterexample to our exact 4D bounds.

### 5.2 rStation papers

From `rstation_p*.html` in report raw (rStation, <https://rstation.ai/problems/yang_mills/papers>, 20 AI-generated preprints, no explicit licence; cite only):
- **rStation #4** (total-purity recursion / purity criterion, `rstation_p4.html`): uses "twists" in two different senses: (i) Grover's symmetry twists for near-degenerate low states; (ii) in its 4D \(\mathbb Z_2\) gauge/toric-code section, the dual-Ising antiperiodic seam \(h\) ("The twist \(h\) corresponds to the homology class of a 2-cycle on \(T^3\), which is where the electric-flux sectors of Section 6.1 enter"; "three spatial twist classes"). The quote identifies the dual twist label \(h\) with the **gauge electric-flux sector** \(e\in\mathbb Z_2^3\) (weight \(w=|e|\)), and its "three spatial twist classes" are the \(S_3\)-orbits of weight 1,2,3 of \(e\), **not** our twist classes \(k\) (though both have 3 S_3-orbits of sizes 3,3,1, so numbers can be confused). Its purity criterion \(1-Q\le1/69\) / \(1/450\) is a finite-volume total-purity condition at general \(\beta\), not a flux/twist-ratio threshold \(r_k\ge r_{\min}\) or our cubic linear facet. No "twist window" bounds on \(r_k\) are present.
- **rStation #5/#6 and #8** (`rstation_p5.html`, `p6.html`, `p8.html`): these are **twisted-tube** papers directly on Misumi's arXiv:2612.00849v1. #6 ("Uniform weak-coupling data for the SU(2) twisted-tube glueball...") studies SU(2) Wilson on \(\mathbb R^2\times T^2\) with \(N\) compact sites and 't Hooft flux, reproduces Misumi's Table I and certifies one-loop polarization splitting \(0.0530<\Delta_N^{(1)}<0.1147\) strictly decreasing for \(2\le N\le64\) (N>64 and continuum open; no Clay/continuum claim); #8 is the SU(3) analogue on \(\mathbb Z^2\times(\mathbb Z/N)^2\) with 't Hooft flux \(n_{34}=1\bmod3\) and \(2\le N\le40\), conditional on SU(3) analogues of Misumi's Theorems 1-3/lemmas. These are fixed-\(N\), weak-coupling twisted-tube windows, **not** principal-box twist-ratio thresholds or 4D continuum results. Their "twist" is the fixed spatial magnetic flux \(n_{12}=1\) (or \(n_{34}=1\)), same convention warning as §5.1.
- **rStation #2 and #11** (Bakry-Émery/LSI windows, `rstation_p2.html`, `p11.html`): fetched text has no twist-sector windows; #2 only says "the untwisted corner inequality fails"; #11 says strong-coupling/Kogut-Susskind isn't used and refers to twisted-tube papers as different regimes. So "rStation twist windows" is **not** a feature of #2/#11; attribute only #4 twist sectors and #5/#6/#8 twisted-tube windows.
- **rStation #7** (`rstation_p7.html`): Lüscher small-volume zero-mode Hamiltonian on \(T^3_L\); explicitly distinguishes 't Hooft **electric flux** \(e\in\mathbb Z_2^3\) ("eigenvalues of the center (twisted) gauge transformations") from spatial torus twist; consistent with our convention lock (its \(e\) is our electric flux \(e\), not our temporal twist \(k\)). Good confirmation that the field's standard dual pair is \(k\) twist ↔ \(e\) electric flux.

### 5.3 Internal convention audit (ours vs prior notes)

1. **report vs report "one vs three twists":** report says "one or two twists never suffice" in the *unrestricted positive-sector class* (a single twist is blind to sectors in its kernel); report proves on a **cubic** SU(2) Wilson box one axial twist controls all flux via cubic symmetry (\(p\le\frac32d_1\)), and our LP makes this quantitative per orbit. No contradiction: scope difference (unrestricted vs cubic Wilson/symmetric class). Similarly report says "one/two twists blind" vs cubic one-axis sufficient; label cubic in every public use.
2. **"Zero-flux cheapest vacuum":** report's ordering of oscillation thresholds \(\tau_w\) is not our Theorem 2.5's finite-\(N\) sector probability dominance. Keep terms: "most probable sector / free-energy splitting" (2.8)-(2.10) vs "cheapest vacuum-sector oscillation threshold in reduced rotor model" (report).
3. **Centre order \(M\):** for 2D spatial torus there is one spatial cycle, \(K=Z(G)\), \(M=|Z(G)|\) (SU(2): 2; SU(3): 3; 2D \(\mathbb Z_q\): q), whereas for 3D spatial torus \(M=|Z(G)|^3\) (SU(2): 8; SU(3): 27). Our general-\(M\) theorem uses \(M=|K|\) abstractly; the 2D \(\mathbb Z_3\) exact threshold matches \(r_{\rm all}(3,0)\), not \(r_{\rm all}(27,0)\). Do not mix them.
4. **Two different "flux" quantities:** \(Z_e\) = trace in electric sector \(e\); \(r_k\) = normalized twisted trace (twist \(k\)); \(p_e\) vs \(r_k\) are Fourier dual, not interchangeable. In particular complex SU(3) twist ratios must not be squared in place of \(|r_k|^2\) (report).

---

## 6. What is proved, conditional, open

**PROVED (unconditional finite-\(N\)/finite-algebra):**
- Theorem 2.1 general-\(M\) identities and (real-compatible) sharp all-twist threshold (2.1)-(2.3), Table for \(M=2,3,8,27,64,125\).
- Theorem 2.3 cubic identities (2.4)-(2.5) and exact linear twist criterion (2.6)-(2.7) for finite-\(N\) SU(2) cubic Wilson.
- Theorem 2.4 exact rational orbit LP table and sharpness in the cubic strictly-positive-kernel class (`PROVED` LP/vertices; kernel realisations checked numerically for \(\delta\sim10^{-4}\)).
- Theorem 2.5 unconditional finite-\(N\) SU(2) Wilson strict sector dominance (2.8), and threshold sharpened bounds (2.9)-(2.10) under \(X\le c\).
- Exact 2D \(\mathbb Z_q\) transfer formula (4.1)-(4.2) and closed thresholds for \(q=2,3\); exact Walsh identity for complex \(\mathbb Z_3^3\).
- All prior finite-\(N\) identities quoted from report/report/report remain valid; our S1/S4/S5/S6 checks reproduce constants and sharp kernels (102 PASS / 0 FAIL).

**PROVED-CONDITIONAL on (P\(_{\rm sec}\)):** continuum versions of above identities and Theorem 2.5 strictness (non-strict if limiting twists vanish); (P\(_{\rm sec}\)) is **OPEN** for actual 4D SU(2) Wilson.

**NUMERICAL:** all decimal thresholds/tables; 2D \(\mathbb Z_q\) roots for \(q=4,5,6\) at \(\beta=1\); 2D SU(2)/SU(3) heat-kernel roots and sector weights; kernel feasibility computations; Misumi \(\omega_0\) audit values.

**COUNTEREXAMPLE (cubic positive kernel class only, not actual Wilson):** \(K_7(w_{\rm bad})\) with all \(r_k=r_{\min}\) and \(X>c\) shows individual necessary twist bounds do not imply \(X\le c\); single weight-2/weight-3 twist blind cases (unbounded \(C\) or \(B\), \(p\)) show subset thresholds require seeing all orbits. These are not counterexamples to 4D SU(2) Wilson.

**OPEN (actual 4D SU(2) Wilson; no fabricated breakthrough):**
- Actual finite-\(N\)/continuum sector-resolved data \(z_N(s),r_{i,N}(s),Z_{e,N}(s)\), gaps and thermal traces along \(\beta_N\to\infty\) at one fixed principal box; (P)/(P\(_{\rm sec}\)); \((B^\circ)\)/\((B_{\rm tun})\)/Smith \(E\)/FVC; (H1)/(H2)/P. Nothing here supplies a dynamical estimate or closes any wall.
- Actual SU(3)/general complex-centre twist-sector sharp thresholds with complex \(r_k\) (our sharp real-compatible theorem only gives \(\rho_k\) sufficient bounds; a complex LP/polygon analysis is open).
- Misumi proof internals and rStation scripts were not re-derived; convention audit relies on quoted abstracts/text; no external estimate is imported.
- No direct 4D finite-group lattice transfer computation was feasible in this slot beyond exact 2D benchmarks; 3D/4D \(\mathbb Z_2\) finite-matrix check remains report/report territory.

---

## 7. Reproducibility and files

Run from this directory:
```
cd [internal archive]
python3 checks.py > checks.log
```
`checks.py` is pure Python 3 stdlib (deterministic seed 20261223), no file reads: S1 constants; S2 exact `Fraction` LP vertex enumeration + orbit decimals; S2b general-\(M\) formula and \(\mathbb Z_3^3\) Walsh identity; S3 cubic facet rational checks; S4 sharp positive kernels/orbit feasibility/zero-flux splitting 500+500+787 random checks/K7 bad endpoint; S5 2D \(\mathbb Z_q\) thresholds; S6 2D SU(2)/SU(3) heat kernels; S7 Misumi \(\omega_0\) values. Output: **102 PASS / 0 FAIL**, `ALL CHECKS PASSED`.

**Credits and provenance.** Internal inputs: report `ZERO_FLUX_TRACE`, report `TWIST_RG`, report `GENERAL_G_FVC`, report `PRINCIPAL_BOX_ATTACK`, report `PRINCIPAL_FLUX`, report `TRACE_TWIST`, report verdict card, report route map, report external survey (`[internal archive]`, raw evidence `raw/abs_2612.00849.html`, `raw/rstation_p*.html`). External: T. Misumi, arXiv:2612.00849v1 (1 Dec 2026), quoted abstract/title only, no copying; rStation preprints <https://rstation.ai/problems/yang_mills/papers> (#2,#4,#5,#6,#7,#8,#11; AI-generated by platform agents; no explicit licence found; cite only); report survey context: Shoal <https://shoal.club/shoal/yang-mills-mass-gap> issues #8/#11, OpenAI `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0), Alpoge-Sussman <https://github.com/ethanwsussman/Yang--Mills-LLM-experiment> (cite only, unlicensed), none used as mathematical inputs here. No edits to shared files or `the public repository`.

**One-line status.** Exact finite-\(N\) sector-resolved flux/twist theorems (general-\(M\) all-twist threshold, strict zero-flux sector dominance, cubic linear twist facet, orbit LP table) and exact 2D finite-group/SU(2)/SU(3) benchmarks are proved/checked; external Misumi/rStation conventions are audited; actual 4D SU(2) Wilson principal-box sector data and all mass-gap route/II targets remain **OPEN**.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
