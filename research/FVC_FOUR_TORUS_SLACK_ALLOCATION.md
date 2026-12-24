# Integrator card

- **Exact claims / labels:**
  1. `PROVED` (finite-\(N\) algebra, all positive centre-graded transfer data; sharp in the positive centre-graded class): **sector-split FVC four-torus allocation theorem with neutral purity**. With \(w=(8,4,2,1)\), \(b_i:=2\log Z_i(n)-\log Z_i(2n)\), \(b_{i,0}:=2\log Z_{i,0}(n)-\log Z_{i,0}(2n)\), \(q_i(n):=Z_{i,f}(n)/Z_{i,0}(n)\),
     \[
     D_N=\sum_{i=0}^3w_i b_i,\qquad b_i\le b_{i,0}+2\log(1+q_i(n)).
     \]
     Hence the sufficient FVC criterion is \(\sum_iw_i[B_i+2\log(1+q_i^*)]\le 2/137\) when \(b_{i,0}\le B_i\) and \(q_i(n)\le q_i^*\). If the neutral block has \(r\) excited modes and trace \(z_i\), Cauchy-Schwarz gives \(b_{i,0}\le 2\log(1+z_i)-\log(1+z_i^2/r)\); \(r=1\) gives \(f(z)=2\log(1+z)-\log(1+z^2)\), \(r\to\infty\) recovers the old spread-spectrum bound \(2\log(1+z)\).
  2. `PROVED` (exact finite-\(N\) algebra + exhaustive certified computation): **FVC four-torus twist-package allocation / measurement-budget hierarchy**. Independent exact LP certifies all 127 twist subsets: \(K=3/2\) (28), \(5/4\) (28), \(1\) (35), \(7/8\) (1), blind (35). On the four Smith tori (cubic \(T_0,T_3\); tetragonal \(T_1,T_2\)), all \(47{,}089=7\cdot31\cdot31\cdot7\) orbit-union package profiles are enumerated (10,000 spanning). With \(c_0:=1-e^{-1/2055}=4.8649962552746792\ldots\times10^{-4}\):
     \[
     \delta_3=\frac23c_0=3.2433308368\ldots\times10^{-4},\qquad
     \delta_4=\delta_5=\delta_6=c_0=4.8649962553\ldots\times10^{-4},\qquad
     \delta_7=\frac87c_0=5.5599957203\ldots\times10^{-4}.
     \]
     The unique optimal uniform-defect profile is **all seven twists on all four tori** (\(K=7/8\) each). Best non-all-seven profile (sacrifice only the lowest-weight cubic torus to \(K=1\)) gives \(\delta_{\rm nonall}=5.5075412604\ldots\times10^{-4}\) (only \(0.9434\%\) below \(\delta_7\)). Best inclusion-minimal orbit-union profile (cubic axial \(K=3/2\), tetragonal \(A+D\) pair \(K=1\)) gives \(\delta_{\min}=3.7422724785\ldots\times10^{-4}\) (strictly suboptimal by factor \(1.4857\)). Exact ordering \(\delta_3<\delta_{\min}<\delta_4<\delta_{\rm nonall}<\delta_7\). At the equal-\(X\) budget \(\chi_*=\eta_*=e^{1/2055}-1\), the per-\(K\) caps are \(r_K=1-c_0/K\), reproducing the prior shape-adapted table \(r_{3/2}=0.999675666916315\), \(r_{5/4}=0.999610800299578\), \(r_1=0.999513500374473\), \(r_{7/8}=0.999444000427969\).
  3. `COUNTEREXAMPLE` / `ERRATUM` (finite algebra): (a) the naive per-torus twist slack \(\delta_i=D_*/w_i\) with all-seven thresholds violates the weighted budget by the certified factor \(7.0210843533\ldots\) (weighted sum \(=7.0210843533\,D_*\)); (b) the prior-wave prism polytope text printing \(p_{\rm flux}=(2d_A+2d_B+d_C+2d_D+d_E)/8\) is erroneous: the correct identity from orbit sizes \((2,1,1,2,1)\) and from its own inverse matrix is
     \[
     p_{\rm flux}=(2d_A+d_B+d_C+2d_D+d_E)/8
     \]
     (pure-\(B\) flux \(P_B=1\): \(d=(0,2,0,2,2)\), true \(p_{\rm flux}=1\) but printed formula gives \(5/4\)). The inverse formulas and the individual-twist sum \(8p_{\rm flux}=\sum_{k\ne0}d_k\) in that report are correct.
  4. `PROVED` (certified rational-interval computation): pure-stdlib `Fraction` Taylor bounds certify \(\delta\), \(c_0\), \(\eta_*\) to width \(<10^{-40}\), isolate the mixed-profile roots \(\delta_{\min},\delta_{\rm nonall}\) by monotone bisection, and reproduce all rounded constants. `checks.py` logs **50 PASS / 0 FAIL** plus negative/corruption controls.
- **Scope:** all exact statements are finite-\(N\) centre-graded transfer algebra valid for every finite rectangular spatial torus and every \(\beta>0\); sharpness witnesses are strictly positive centre-graded convolution/direct-sum kernels, not actual 4D SU(2) Wilson transfer matrices. Continuum transfer is `PROVED-CONDITIONAL` on the FVC/sector-resolved inputs. No actual-Wilson dynamical theorem, no breakthrough claim is made, no mass-gap claim.
- **Constants:** \(c=1/8192\); \(D_*=2/137\); \(c_0=1-e^{-1/2055}=4.8649962552746792\ldots\times10^{-4}\); \(\eta_*=\chi_*=e^{1/2055}-1=4.8673642261480060\ldots\times10^{-4}\); \(\delta_3=3.2433308368\ldots\times10^{-4}\); \(\delta_4=4.8649962553\ldots\times10^{-4}\); \(\delta_7=5.5599957203\ldots\times10^{-4}\); \(\delta_{\min}=3.7422724785\ldots\times10^{-4}\); \(\delta_{\rm nonall}=5.5075412604\ldots\times10^{-4}\); neutral-purity cap \(B_{\max}=2/2055=9.7323600973\ldots\times10^{-4}\); rank-one neutral allowance at \(z=\eta_*\): \(1.353785\times10^{-7}\); naive slack ratio \(7.0210843533\).
- **Files:** `REPORT.md`, `checks.py`, `checks.log` (pure Python 3 stdlib; deterministic; reads no files).
- **One-line public summary:** Exact sector-split FVC four-torus allocation with neutral-sector purity, exhaustive proof that all seven twists on all four tori uniquely maximize the uniform twist-defect threshold, certified rational-interval constants, and a prism \(p_{\rm flux}\) erratum.
- **Opening exploited:** shape-resolved Walsh/twist LP tables (\(K_S\) for all 127 subsets), the anisotropic four-torus shape assignment, the prior-wave FVC twist-slack audit showing \(\delta_i=D_*/w_i\) fails, and the single-time FVC envelope \(\sum_iw_i2\log(1+X_i)\le2/137\).
- **Ledger item moved:** C04-L6 (sector-resolved FVC four-torus slack allocation with exact weighted constants) moved to finite-\(N\) `PROVED` with exact allocation optimum, measurement-budget hierarchy, sharpness witnesses and erratum; C04-L4 supporting neutral-purity split and sharp witnesses; actual-Wilson part remains `OPEN`.

---

# Exact FVC four-torus slack allocation, measurement-budget hierarchy, and neutral-purity sector split

## 1. Setting and inherited exact identities

Let \(K=\mathbb F_2^3\setminus\{0\}=\{1,\dots,7\}\) with pairing \(k\cdot e=\sum_jk_je_j\bmod2\). On a finite rectangular spatial torus at inverse coupling \(\beta>0\) and Euclidean time \(n\), let \(R\) be the normalized positive transfer operator, \(\Pi_e\) the centre-flux projectors, \(Z_e=\operatorname{Tr}(\Pi_eR^n)\ge0\), \(Z=\sum_eZ_e\), \(p_e=Z_e/Z\), \(z=Z_0-1\), \(\varphi=\sum_{e\ne0}Z_e\), \(q=\varphi/Z_0\), \(r_k=\operatorname{Tr}(C_kR^n)/Z\), and \(d_k=1-r_k\). The exact Walsh dictionary is
\[
p_e=\frac18\sum_k(-1)^{e\cdot k}r_k,\qquad
p_{\rm flux}=\frac18\sum_{k\ne0}d_k=\frac{q}{1+q},\qquad
X=\log Z=\log(1+z)+\log(1+q).
\tag{1.1}
\]
The key unconditionally exact all-seven identity used below is \(p_{\rm flux}=\frac18\sum_{k\ne0}d_k\); it is valid on every shape and at every \(\beta,N\). Under a residual shape group \(G\le S_3\) (cubic \(S_3\), tetragonal \(S_2\), generic trivial), twist ratios and flux traces are constant on \(G\)-orbits; for cubic \(S_3\) and tetragonal \(S_2\) the exact orbit identities are
\[
\text{cubic: } p_{\rm flux}=\frac{3d_1+3d_2+d_3}{8},\qquad
\text{tetragonal: } p_{\rm flux}=\frac{2d_A+d_B+d_C+2d_D+d_E}{8},
\tag{1.2}
\]
with orbit sizes \((3,3,1)\) and \((2,1,1,2,1)\).

The four Smith/FVC transverse tori are
\[
T_0=(S,S,S)\ (S_3,w_0=8),\quad T_1=(2S,S,S)\ (S_2,w_1=4),\quad
T_2=(2S,2S,S)\ (S_2,w_2=2),\quad T_3=(2S,2S,2S)\ (S_3,w_3=1).
\tag{1.3}
\]
The FVC purity functional is exactly \(D_N(h;\ell_0)=\sum_iw_ib_i\) with \(b_i:=2\log Z_i(n)-\log Z_i(2n)\), and the exact single-time envelope (quoted FVC theorem) is
\[
\sum_{i=0}^3w_i\,2\log(1+X_i)\le\frac2{137},\qquad X_i\ge\theta_i(\ell_0),
\tag{1.4}
\]
with \(D_*:=2/137\) and weights summing to \(15\).

## 2. Sector-split FVC theorem with neutral purity

Write \(Z_{i,0}(n)\) for the neutral sector trace on torus \(i\), \(Z_{i,f}(n)=\sum_{e\ne0}Z_{i,e}(n)\), \(z_i(n)=Z_{i,0}(n)-1\), and \(q_i(n)=Z_{i,f}(n)/Z_{i,0}(n)\), so \(Z_i(n)=Z_{i,0}(n)(1+q_i(n))\). Define the **neutral purity bracket**
\[
b_{i,0}:=2\log Z_{i,0}(n)-\log Z_{i,0}(2n),\qquad 0\le b_{i,0}\le \log Z_{i,0}(n).
\tag{2.1}
\]
Since \(R\) is positive, all eigenvalues are nonnegative, so \(Z_i(2n)\ge Z_{i,0}(2n)\). Hence
\[
b_i=2\log\bigl[Z_{i,0}(n)(1+q_i(n))\bigr]-\log Z_i(2n)
\le b_{i,0}+2\log(1+q_i(n)).
\tag{2.2}
\]

**Theorem 2.1 (sector-split FVC allocation; `PROVED` finite-\(N\) algebra).**
Let \(n=\ell_0/a_N\). Suppose the twist data at time \(n\) on torus \(i\) imply \(q_i(n)\le q_i^*\) (for instance via a twist subset with constant \(K_{S_i}\) and defect bound \(\delta_i\): \(q_i^*=K_{S_i}\delta_i/(1-K_{S_i}\delta_i)\)), and suppose \(b_{i,0}\le B_i\). Then
\[
\sum_{i=0}^3w_i\bigl[B_i+2\log(1+q_i^*)\bigr]\le\frac2{137}
\quad\Longrightarrow\quad
D_N(h;\ell_0)\le\frac2{137}.
\tag{2.3}
\]
Equivalently, when \(b_{i,0}\le2\log(1+z_i^*)\) for bounds \(z_i^*\ge0\), inequality (2.3) becomes precisely the prior twist-version FVC budget
\[
\sum_{i=0}^3w_i\,2\log\bigl[(1+z_i^*)(1+q_i^*)\bigr]\le\frac2{137},
\]
because \(2\log(1+z_i^*)\) is replaced by the sharper two-time neutral purity bracket \(b_{i,0}\). The criterion is sharp in the positive centre-graded class of transfer data (unbounded rank): for any \(B_i,q_i^*\) at the boundary one can choose neutral spectra with the prescribed \(b_{i,0}\) and flux spectra with \(q_i(n)=q_i^*\) while the flux contribution at time \(2n\) tends to zero (many tiny positive eigenvalues).

*Proof.* Equation (2.2) and monotonicity of \(\log\) give \(b_i\le B_i+2\log(1+q_i^*)\); multiplying by \(w_i\), summing, and using \(D_N=\sum_iw_ib_i\) gives (2.3). Sharpness follows by taking flux eigenvalues \(\lambda_j\) with \(\sum_j\lambda_j^n=q_i^*Z_{i,0}(n)\) spread over \(m\to\infty\) equal modes: \(\sum_j\lambda_j^{2n}=(q_i^*Z_{i,0}(n))^2/m\to0\), while the neutral block realizes \(Z_{i,0}(n)=1+z_i\), \(Z_{i,0}(2n)=1+z_i^2/r\). \(\square\)

**Neutral spectral refinement (`PROVED`).** If the neutral sector has ground state \(1\) and \(r\) excited eigenvalues \(\lambda_j\) (time-\(n\) weights \(a_j=\lambda_j^n\ge0\), \(z=\sum_{j=1}^r a_j\)), Cauchy-Schwarz gives \(\sum_{j=1}^r a_j^2\ge z^2/r\), hence
\[
b_{i,0}\le 2\log(1+z_i)-\log\!\left(1+\frac{z_i^2}{r}\right).
\tag{2.4}
\]
For \(r=1\) this is \(f(z)=2\log(1+z)-\log(1+z^2)\); as \(r\to\infty\) it recovers the worst-case spread bound \(2\log(1+z)\) implicit in the old trace formulation. Both endpoints are attained by equal weights \(a_j=z/r\) (strict positivity by arbitrarily small positive perturbation).

**Corollary 2.2 (explicit neutral-purity/twist trade-off; `PROVED`).** Under all-seven twists on all four tori with uniform defect \(\delta\) (\(q_i^*=7\delta/(8-7\delta)\)), uniform purity bound \(b_{i,0}\le B\), the exact budget is
\[
15B+30\Bigl[-\log\Bigl(1-\frac78\delta\Bigr)\Bigr]\le\frac2{137}
\quad\Longleftrightarrow\quad
0\le B\le\frac2{2055},\quad
\delta\le\frac87\Bigl(1-e^{B/2-1/2055}\Bigr).
\tag{2.5}
\]
At \(B=0\) this gives \(\delta_7=(8/7)(1-e^{-1/2055})\); at \(\delta=0\) it gives the neutral-purity cap \(B_{\max}=2/2055\). With a neutral trace bound \(z\le Z\) in the worst-case spread case \(B=2\log(1+Z)\), the allowed defect is
\[
\delta\le\frac87\Bigl(1-(1+Z)e^{-1/2055}\Bigr)\qquad(Z<\eta_*:=e^{1/2055}-1),
\tag{2.6}
\]
which vanishes at \(Z=\eta_*\). For a rank-one neutral excitation at \(Z=\eta_*\), (2.4) replaces \(B\) by \(f(\eta_*)=2/2055-\log(1+\eta_*^2)\) and leaves the strictly positive allowance
\[
\delta\le\frac87\Bigl(1-\frac{1}{\sqrt{1+\eta_*^2}}\Bigr)=1.353785\ldots\times10^{-7}.
\tag{2.7}
\]
The last digit is certified by the rational lower bound \(\frac87\eta_{*,\rm lo}^2/3>8\times10^{-8}\) (since \(1-1/\sqrt{1+u}>u/3\) for \(0<u<1\)).

## 3. Shape-resolved twist LP tables and exhaustive package enumeration

For a nonempty \(S\subseteq K\setminus\{0\}\), define
\[
K_S:=\max\Bigl\{\sum_{e\ne0}x_e:\ x_e\ge0,\ 2\sum_{e:k\cdot e=1}x_e\le1\ \ (k\in S)\Bigr\}.
\tag{3.1}
\]
If \(\operatorname{rank}_{\mathbb F_2}S<3\), \(K_S=\infty\) (blind); otherwise the dual is
\(K_S=\min\{\sum_{k\in S}y_k:\ y_k\ge0,\ 2\sum_{k\in S:k\cdot e=1}y_k\ge1\ \forall e\ne0\}\).
An independent exact-`Fraction` simplex verification over all 127 nonempty subsets gives the orbit distribution
\[
\boxed{\ K_S:\quad \text{blind }35,\quad 3/2\ (28),\quad 5/4\ (28),\quad 1\ (35),\quad 7/8\ (1)\ }
\tag{3.2}
\]
and exact primal/dual certificates. Restricting to shape-orbit unions gives:

- **Cubic \(S_3\)** (3 twist orbits \(\{1,2,4\},\{3,5,6\},\{7\}\), sizes \(3,3,1\)): 7 orbit-unions; 5 spanning with \(K=(3/2,1,1,5/4,7/8)\); the two blind singles are weight-2 and weight-3.
- **Tetragonal \(S_2\)** (5 twist orbits \(A=\{1,2\},B=\{4\},C=\{3\},D=\{5,6\},E=\{7\}\), sizes \(2,1,1,2,1\)): 31 orbit-unions; 20 spanning with distribution \(K=3/2:4\), \(5/4:4\), \(1:11\), \(7/8:1\); all five single orbits are blind. The inclusion-minimal spanning orbit-unions are exactly five pairs: \(AB,AE,BD,DE\) with \(K=3/2\) and \(AD\) with \(K=1\) (four individual twists).

A \emph{package profile} assigns to each of the four tori a nonempty union of its shape twist-orbits. There are \(7^2\cdot31^2=47{,}089\) profiles, \(5^2\cdot20^2=10{,}000\) spanning profiles. For a spanning profile with constants \(K_i\) and uniform defect \(\delta\) on each package (i.e. \(d_k\le\delta\) for all \(k\in S_i\)), exact all-subset LP gives \(p_{\rm flux,i}\le K_i\delta\), hence \(q_i\le K_i\delta/(1-K_i\delta)\) and the FVC budget (1.4) becomes
\[
G_{\boldsymbol K}(\delta):=\sum_{i=0}^3w_i\Bigl[-\log(1-K_i\delta)\Bigr]\le\frac1{137},\qquad 0\le\delta<\frac1{\max_iK_i}.
\tag{3.3}
\]
\(G_{\boldsymbol K}\) is strictly increasing, so each profile has a unique root \(\delta(\boldsymbol K)\).

**Theorem 3.1 (all-profile optimization; `PROVED` finite-\(N\) algebra + exhaustive certified enumeration).**
1. Every spanning \(K_S\ge7/8\), with equality only for all seven twists. Hence \(G_{\boldsymbol K}(\delta)\ge G_{(7/8,\dots,7/8)}(\delta)\) pointwise, and the unique profile maximizing \(\delta(\boldsymbol K)\) is **all-seven twists on every torus**, with
   \[
   \delta_7=\frac87\Bigl(1-e^{-1/2055}\Bigr)=\frac87c_0=5.55999572031392\ldots\times10^{-4}.
   \tag{3.4}
   \]
2. Among non-all-seven profiles, the largest root is obtained by keeping all-seven on the three heaviest tori (weights \(8,4,2\)) and choosing the best proper package on the lightest torus \(T_3\) (weight \(1\)), namely a cubic \(K=1\) four-twist package \(\{w_1,w_3\}\). Its exact root \(\delta_{\rm nonall}\) solves
   \[
   14\Bigl[-\log\Bigl(1-\frac78\delta\Bigr)\Bigr]+\Bigl[-\log(1-\delta)\Bigr]=\frac1{137},
   \qquad \delta_{\rm nonall}=5.50754126035122\ldots\times10^{-4},
   \tag{3.5}
   \]
   only \(0.9434\%\) below \(\delta_7\) (ratio \(0.9905657373\ldots\)).
3. If each torus is restricted to an individual-twist budget of \(m\) measured ratios, the exact max-min roots are
   \[
   \delta_3=\frac23c_0,\qquad \delta_4=\delta_5=\delta_6=c_0,\qquad \delta_7=\frac87c_0,
   \tag{3.6}
   \]
   with \(\delta_3=3.24333083684979\ldots\times10^{-4}\), \(\delta_4=4.86499625527468\ldots\times10^{-4}\). The optimal profiles are: \(m=3\): cubic axial orbit \(K=3/2\) on \(T_0,T_3\) and tetragonal 3-twist spanning pairs \(K=3/2\) on \(T_1,T_2\) (16 profiles); \(m=4\): cubic \(\{w_1,w_3\}\) and tetragonal \(AD\), all \(K=1\) (9 profiles); \(m=5\): \(K=1\) optimal (64 profiles); \(m=6\): \(K=1\) optimal (484 profiles); \(m=7\): unique all-seven profile.
4. Among inclusion-minimal spanning orbit-unions, the optimal profile is cubic axial \(\{w_1\}\) (\(K=3/2\) on \(T_0,T_3\), total weight 9) and tetragonal \(AD\) (\(K=1\) on \(T_1,T_2\), total weight 6). Its exact root solves
   \[
   9\Bigl[-\log\Bigl(1-\frac32\delta\Bigr)\Bigr]+6\Bigl[-\log(1-\delta)\Bigr]=\frac1{137},
   \qquad \delta_{\min}=3.74227247851106\ldots\times10^{-4}.
   \tag{3.7}
   \]
   Strict certified ordering:
   \[
   \delta_3(3.2433)<\delta_{\min}(3.7423)<\delta_4(4.8650)<\delta_{\rm nonall}(5.5075)<\delta_7(5.5600)\times10^{-4}.
   \tag{3.8}
   \]
   \(\delta_7/\delta_{\min}=1.485727\ldots\); \(\delta_{\min}/\delta_7=0.673071\ldots\); \(\delta_{\rm nonall}/\delta_7=0.990566\ldots\).
5. At the equal-budget value \(X_i=\chi_*=\eta_*=e^{1/2055}-1\), the per-\(K\) defect cap is \(\delta_K=(1/K)(1-e^{-1/2055})=c_0/K\), equivalently \(r_K=1-c_0/K\). This reproduces the four prior shape-adapted thresholds:
   \[
   r_{3/2}=0.999675666916315,\quad r_{5/4}=0.999610800299578,\quad
   r_1=0.999513500374473,\quad r_{7/8}=0.999444000427969.
   \tag{3.9}
   \]

*Proof.* (1) follows from the exact LP distribution (3.2), \(K_S\ge7/8\) with equality iff \(S\) is all seven twists, and monotonicity of \(-\log(1-K\delta)\) in \(K\); \(15[-\log(1-7\delta/8)]=1/137\) is equivalent to \(1-7\delta/8=e^{-1/2055}\). (2) Any non-all-seven profile has some \(K_i\ge1\); the weighted increase over all-\(7/8\) is minimized by placing the smallest increase \(7/8\to1\) on the smallest weight \(w_3=1\); the root then strictly decreases by monotonicity. (3) For at most 3 individual twists on a torus, the only spanning packages are a cubic axial orbit and the four tetragonal 3-twist pairs, all \(K=3/2\); a \(K=3/2\)-everywhere profile exists and pointwise minimizes \(G\) in that class. For 4-6 twists, \(K=1\) is attainable on every torus (\(\{w_1,w_3\}\) and \(AD\)), while every spanning proper subset has \(K\ge1\) because only the full seven-set has \(K=7/8\); hence \(\delta= c_0\). For 7 twists all-seven gives \(K=7/8\). (4) enumerating inclusion-minimal orbit unions gives cubic \(\{w_1\}\) only and the five tetragonal pairs; \(AD\) is the unique minimal pair with \(K=1\), which strictly beats the \(K=3/2\) pairs on weights 6. (5) substituting \(\delta=c_0/K\) into \(30[-\log(1-K\delta)]=2/137\) is exact. The enumeration counts in the proof are reproduced by the exhaustive loop over all 47,089 profiles in `checks.py`. \(\square\)

**Sharpness witness for \(\delta_7\) (`PROVED` rational).** Take the invariant sector distribution \(p_e=\delta_7/8\) for every \(e\ne0\), \(p_0=1-7\delta_7/8\). Then all seven \(d_k=2\sum_{k\cdot e=1}p_e=8p_e=\delta_7\), \(p_{\rm flux}=7\delta_7/8=c_0\), and \(Z=1/p_0=e^{1/2055}\). The corresponding group-circulant convolution kernel
\[
\kappa(x)=\frac18\Bigl(1+\lambda\sum_{e\ne0}(-1)^{e\cdot x}\Bigr),\qquad
\lambda=\frac{\delta_7/8}{1-7\delta_7/8}=6.95338\ldots\times10^{-5}<\frac17,
\tag{3.10}
\]
has strictly positive entries, is symmetric and row-stochastic with Perron eigenvalue 1, and realizes \(d_k=\delta_7\) for all \(k\ne0\) exactly. Per torus \(X=\log Z=1/2055\), so \(30X=30/2055=2/137=D_*\): the weighted FVC budget is saturated. Any \(\delta>\delta_7\) violates the budget, with no smaller uniform twist-only constant possible in the positive centre-graded class. The witness is not an actual 4D Wilson transfer matrix.

**Naive per-torus slack failure (`COUNTEREXAMPLE`, certified).** If one substitutes \(\delta_i=D_*/w_i=2/(137w_i)\) into the all-seven budget, the weighted sum \(\sum_iw_i[-2\log(1-\frac78\delta_i)]\) exceeds \(D_*\) by the certified factor
\[
\frac{\sum_iw_i[-\log(1-(7/8)D_*/w_i)]}{1/137}
=7.021084353306\ldots;
\tag{3.11}
\]
equivalently \(\sum_iw_i2\log(1+q_i^*)=7.021084353306\,D_*\). The exact rational value is obtained from the series bound in `checks.py` (Section S5); the naive \(\delta_i=D_*/w_i\) can never be used as a sufficient FVC twist budget.

## 4. Erratum in the prior prism \(p_{\rm flux}\) summary formula

The prior-wave prism dictionary report (§2.2) lists the five tetragonal twist orbits \(A=\{100,010\}\), \(B=\{001\}\), \(C=\{110\}\), \(D=\{101,011\}\), \(E=\{111\}\), gives the correct \(5\times5\) direct and inverse orbit maps, and then prints
\[
p_{\rm flux}=P_A+\cdots+P_E=\frac{2d_A+2d_B+d_C+2d_D+d_E}{8}
\quad\text{and}\quad
2d_A+2d_B+d_C+2d_D+d_E\le8.
\tag{4.1}
\]
Both displayed formulas are wrong: the orbit sizes are \((2,1,1,2,1)\), so \(\sum_{k\ne0}d_k=2d_A+d_B+d_C+2d_D+d_E\); summing the report's own inverse formulas
\[
P_A=\frac{-d_B+d_C+d_E}{4},\quad
P_B=\frac{-2d_A+d_B-d_C+2d_D+d_E}{8},\quad
P_C=\frac{2d_A-d_B-d_C+2d_D-d_E}{8},
\]
\[
P_D=\frac{d_B+d_C-d_E}{4},\qquad
P_E=\frac{2d_A+d_B-d_C-2d_D+d_E}{8}
\]
gives the corrected exact identity
\[
\boxed{\ p_{\rm flux}=P_A+\cdots+P_E
=\frac{2d_A+d_B+d_C+2d_D+d_E}{8}
=\frac18\sum_{k\ne0}d_k\ }
\tag{4.2}
\]
and the feasible polytope inequality \(2d_A+d_B+d_C+2d_D+d_E\le8\). **Explicit rational witness:** pure \(B\)-orbit flux \(P_B=1\) gives \(d=(d_A,d_B,d_C,d_D,d_E)=(0,2,0,2,2)\); the true \(p_{\rm flux}=1\), while (4.1) gives \((0+4+0+4+2)/8=5/4>1\). The report's inverse map (and the individual-twist expression \(p_{\rm flux}=\frac18\sum_kd_k\)) are correct; only the summary coefficient on \(d_B\) (and the companion inequality) is an erratum. `checks.py` Section S3 verifies the corrected identity and the pure-\(B\) counterexample exactly. All results in this report use the corrected orbit-size coefficients \((2,1,1,2,1)\), not (4.1).

## 5. Certified computation and independent checks

`checks.py` is pure Python 3 stdlib (`fractions`, `decimal`, `math`, `itertools`), deterministic, reads no files, and exits 0 only on zero failures. Its log `checks.log` records **50 PASS / 0 FAIL**:

- **S0 certified constants.** Rational Taylor bounds for \(e^{\pm1/2055}\) with explicit geometric remainders give interval widths \(<10^{-40}\) for \(c_0=1-e^{-1/2055}\) and \(\eta_*=e^{1/2055}-1\); \(\delta=e^{1/8192}-1\) is certified to width \(1.66\times10^{-41}\). All displayed decimals agree to the printed digits.
- **S1 all-127 subset LP.** Exact rational simplex computes `K_S` with primal/dual feasibility and equality checked for every subset, and recovers the distribution \(\{3/2:28,\,5/4:28,\,1:35,\,7/8:1,\,\text{blind}:35\}\).
- **S2 shape orbit tables.** Cubic 7 orbit-unions (5 spanning, exact table), tetragonal 31 (20 spanning, exact distribution, five inclusion-minimal spanning pairs \(AB,AE,BD,DE\) at \(3/2\) and \(AD\) at \(1\)).
- **S3 exact linear forms and erratum.** Cubic orbit-size form, corrected tetragonal form, failure of the prior \(2d_B\) formula, and the pure-\(B\) rational witness \(1\ne5/4\).
- **S4 exhaustive profiles and roots.** Cold enumeration of all 47,089 profiles / 10,000 spanning profiles, unique all-\(7/8\) count 1, all-\(1\) count 484, all-\(3/2\) count 16, per-budget counts (9, 64, 484), and certified monotone bisection brackets for \(\delta_3,\delta_{\min},\delta_4,\delta_{\rm nonall},\delta_7\); strict ordering verified by disjoint rational brackets; equal-\(X\) table reproduced.
- **S5 naive slack failure.** Certified rational-interval evaluation of the all-seven naive per-torus substitution: ratio \(7.0210843533\ldots\), with per-torus upper thresholds \(t_i^{\rm up}=e^{D_*/(2w_i)}-1=(9.1282513062,18.2648351096,36.5630306393,73.2597467996)\times10^{-4}\).
- **S6 sector split and neutral purity.** Exact rational checks of the exponentiated inequality behind (2.2), rank-\(r\) Cauchy-Schwarz inequality on samples, \(B_{\max}=2/2055\), the certified inequality \(\log(1+\eta_{*,\rm lo})<1/2055<\log(1+\eta_{*,\rm hi})\), and the positive rank-one allowance \(1.353785\times10^{-7}\) with rational lower bound \(>8\times10^{-8}\).
- **S7 sharpness witness.** Uniform nonzero-sector witness has all \(d_k\) equal and \(p_{\rm flux}=7/8\); at \(\delta_7\) the bracket for \(1-7\delta/8=e^{-1/2055}\) overlaps certified \(e^{-1/2055}\); the positive convolution kernel has \(\lambda<1/7\).
- **S8 negative/corruption controls.** Increasing \(\delta_7\) by \(10^{-6}\) violates \(G\le1/137\); replacing \(K=7/8\) by \(K=1\) violates the budget at \(\delta_7\); strict orderings \(\delta_{\rm nonall}<\delta_7\), \(\delta_4<\delta_{\rm nonall}\), \(\delta_3<\delta_4<\delta_7\); the erroneous prism formula is rejected on the pure-\(B\) witness.

Run:
```sh
python3 checks.py    # SUMMARY: PASS=50 FAIL=0
```

## 6. Labels, scope, and what remains OPEN

- **`PROVED` (finite-\(N\) centre-graded transfer algebra):** Theorem 2.1 sector-split FVC allocation with neutral purity and rank-\(r\) bound (2.4); Corollary 2.2 trade-offs; the exact LP distribution (3.2); Theorem 3.1 all-profile optimization, measurement-budget hierarchy (3.6), exact mixed-profile equations (3.5), (3.7), and equal-\(X\) caps (3.9); the positive-sector sharpness witness (3.10).
- **`PROVED` (certified rational-interval arithmetic):** all displayed decimal constants, strict orderings, and the naive-slack factor \(7.0210843533\ldots\).
- **`COUNTEREXAMPLE` (positive centre-graded / finite-algebra class only):** naive per-torus slack \(\delta_i=D_*/w_i\) violation; the prism \(p_{\rm flux}\) erratum witness \(P_B=1\); non-optimality of every profile other than all-seven all-tori for the uniform defect threshold. None is an actual 4D SU(2) Wilson transfer counterexample.
- **`PROVED-CONDITIONAL` (continuum transfer):** the transfer of (2.3) or Theorem 3.1 to the four-torus FVC/Smith \(E\) criterion under the named FVC hypotheses and sector-resolved convergence \((P_{\rm sec})\).
- **`OPEN`:** all actual 4D SU(2) Wilson principal-box sector traces \(Z_{e,N}\), twisted ratios \(r_{k,N}\), neutral trace \(z_N\), sector-resolved convergence \((P_{\rm sec})\), \((B^\circ)/(B_{\rm tun})\), Smith \(E\), and the continuum mass gap. No toy, finite-model, positive-kernel, or conditional result here is presented as an actual-Wilson dynamical theorem.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
