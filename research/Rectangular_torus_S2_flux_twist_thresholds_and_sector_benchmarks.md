# report - Reserve 5: Rectangular-torus (S₂) flux/twist sector calculus, sharp orbit-resolved thresholds, and E-necessary sector benchmarks

**Slot:** report (Reserve 5: Flux/twist exploitation) · **Wave:** report · **Date:** 2026-12-23
**Labels (strict):** `PROVED` = exact finite-\(N\)/finite-algebra statement under displayed hypotheses (NOT an actual 4D SU(2) Wilson theorem unless explicitly stated); `PROVED-CONDITIONAL` = conditional on the named unproved convergence hypothesis; `PROOF SKETCH WITH GAPS`; `NUMERICAL`; `COUNTEREXAMPLE` (in the stated finite/symmetry class only); `QUOTE`; `OPEN`.

---

## 0. Verdict at a glance

1. **Actual 4D SU(2) Wilson status unchanged: `OPEN`.** Nothing here proves or refutes \((B^\circ)\), \((B_{\rm tun})\), Smith \(E\), FVC, \((H1)\), \((H2)\), or \(P\) for actual 4D SU(2) Wilson along the principal tuning \(\beta_N\to\infty\). The new content is exact finite-\(N\) flux/twist algebra valid for actual Wilson on the two **rectangular** transverse tori \(\mathbb T_1,\mathbb T_2\) of Smith's four-torus family, sharp LP thresholds, E-necessary sector-resolved benchmarks, exact S₂-symmetric kernel sharpness/no-go examples, and one exact S₂-invariant toy benchmark. No top-tier/a candidate result continuation claim is made.

2. **Gap filled relative to report/044/045:** those reports treat the **cubic** principal box (full \(S_3\) coordinate-permutation symmetry) or the unrestricted generic class. In Smith's four-torus telescoping family, \(\mathbb T_i(\ell_0)\) has \(i\) sides \(2\ell_0\) and \(3-i\) sides \(\ell_0\), with weights \(w_i=2^{3-i}\). Thus \(\mathbb T_0,\mathbb T_3\) are cubic (\(S_3\)), while **\(\mathbb T_1=(2\ell_0,\ell_0,\ell_0)\) and \(\mathbb T_2=(2\ell_0,2\ell_0,\ell_0)\) have only \(S_2\) symmetry** (swap the two equal directions; coordinate 3 is the distinguished unique-length direction). The exact \(S_2\) orbit calculus below is the sharp symmetry reduction for \(\mathbb T_1,\mathbb T_2\) and contains the cubic cases as a sub-polytope.

3. **Exact \(S_2\) orbit/Walsh dictionary (`PROVED` finite \(N\); `PROVED-CONDITIONAL` continuum under (P_user-defined sector-resolved convergence (P\(_{\rm sec}\)))).** Under the swap of coordinates 1 and 2, the eight electric-flux sectors \(e\in\mathbb Z_2^3\) split into six orbits with sizes \((1,2,1,1,2,1)\):
   \[
   O_0=\{000\},\quad O_a=\{100,010\},\quad O_b=\{001\},\quad O_c=\{110\},\quad O_d=\{101,011\},\quad O_e=\{111\},
   \]
   and the seven nonzero twists \(k\in\mathbb Z_2^3\) split into five orbits with sizes \((2,1,1,2,1)\): \(T_a=\{100,010\}\), \(T_b=\{001\}\), \(T_c=\{110\}\), \(T_d=\{101,011\}\), \(T_e=\{111\}\). Let \(P_0,P_a,P_b,P_c,P_d,P_e\) be the orbit **total** probabilities (\(p_{000}=\alpha\), \(P_a=2\alpha\); \(p_{110}=\gamma\), \(P_c=\gamma\), etc.), and \(r_x=\operatorname{Tr}(C_kA)/\operatorname{Tr}A\) for any \(k\in T_x\). Then exactly:
   \[
   \begin{aligned}
   r_a&=p_0+P_b-P_c-P_e,\\
   r_b&=p_0+P_a-P_b+P_c-P_d-P_e,\\
   r_c&=p_0-P_a+P_b+P_c-P_d+P_e,\\
   r_d&=p_0-P_b-P_c+P_e,\\
   r_e&=p_0-P_a-P_b+P_c+P_d-P_e,
   \end{aligned}
   \qquad p_0=1-\sum_{y\ne0}P_y,
   \tag{0.1}
   \]
   with inverse
   \[
   \begin{aligned}
   p_0&=\tfrac18(1+2r_a+r_b+r_c+2r_d+r_e),&
   P_a&=\tfrac14(1+r_b-r_c-r_e),\\
   P_b&=\tfrac18(1+2r_a-r_b+r_c-2r_d-r_e),&
   P_c&=\tfrac18(1-2r_a+r_b+r_c-2r_d+r_e),\\
   P_d&=\tfrac14(1-r_b-r_c+r_e),&
   P_e&=\tfrac18(1-2r_a-r_b+r_c+2r_d-r_e).
   \end{aligned}
   \tag{0.2}
   \]
   Hence \(P_y\ge0\) is exactly a six-facet \(S_2\) twist polytope in \(\mathbb R^5\), and the exact Fourier identity
   \[
   2r_a+r_b+r_c+2r_d+r_e=8p_0-1
   \tag{0.3}
   \]
   holds. All formulas are verified on random exact rational simplex points (`checks.py` §1-2, `PROVED`).

4. **Exact \(S_2\) criterion and sharp uniform orbit-subset thresholds (`PROVED`; exact LP vertex enumeration in rational arithmetic).** With \(z=Z_0-1\) as in earlier working reports/044, the principal-box criterion \(X=\log(1+z+\phi)\le c:=1/8192\) is **exactly**
   \[
   2r_a+r_b+r_c+2r_d+r_e\ \ge\ 7-\frac{8(\delta-z)}{1+\delta},
   \qquad \delta:=e^{c}-1.
   \tag{0.4}
   \]
   If \(z\le A_0\le\delta\) and one has uniform lower bounds \(r_x\ge r=1-\varepsilon\) on a subset \(S\subseteq\{a,b,c,d,e\}\) of twist-orbit classes, the sharp sufficient threshold is
   \[
   r\ \ge\ r_{\rm req}(S;A_0):=1-\frac{\delta-A_0}{K_S(1+\delta)},
   \tag{0.5}
   \]
   where \(K_S=\max\{\sum_{y\ne0}P_y:\ d_x:=1-r_x\le1\ \forall x\in S,\ P_y\ge0\}\) is computed exactly. Of the \(2^5-1=31\) nonempty subsets, **11 are blind** (no implication at any \(r\le1\); even exact \(r_x=1\) on \(S\) permits arbitrary flux in an orbit on which all characters in \(S\) are \(+1\)), and the 20 spanning subsets fall into exactly four \(K_S\) values:
   \[
   \begin{array}{c|c|l}
   K_S & r_{\rm req}(S;0)=1-\frac{\delta}{K_S(1+\delta)} & \text{subsets }S\ \text{(concatenated orbit labels)}\\ \hline
   \frac32 & \frac{3+\delta}{3(1+\delta)}=0.999918624759 & ab,\ ae,\ bd,\ de\\
   \frac54 & \frac{5+\delta}{5(1+\delta)}=0.999902349710 & abc,\ ace,\ bcd,\ cde\\
   1 & \frac{1}{1+\delta}=0.999877937138 & ad,\ abd,\ abe,\ acd,\ ade,\ bde,\ abcd,\ abce,\ abde,\ acde,\ bcde\\
   \frac78 & \frac{7-\delta}{7(1+\delta)}=0.999860499586 & abcde\\
   \text{blind} & \text{none} & a,b,c,d,e,\ ac,bc,be,cd,ce,\ bce
   \end{array}
   \tag{0.6}
   \]
   The five **spanning pairs** are \(ab,ad,ae,bd,de\). In particular on a rectangular torus **no single twist-orbit class suffices**; one needs at least a spanning pair (e.g. \(\{a,b\}\): the two equal-direction axial twists plus the distinguished-direction axial twist; or \(\{a,d\}\)). The all-five bound recovers the generic all-seven \(r_{\rm all}(A_0)\); the pair/other values coincide with the cubic values of earlier working reports, but attach to different orbit subsets-a sharp symmetry-class distinction. All threshold formulas and LP values are exact `Fraction` computations and checked closed forms (`checks.py` §3, §6).

5. **Sharpness and compensated-twist example in the \(S_2\)-positive kernel class (`PROVED` finite kernels; `COUNTEREXAMPLE` to necessity of uniform subset thresholds, not actual Wilson).** Every LP vertex is realised by an \(S_2\)-invariant symmetric 8×8 convolution kernel \(K_{x,y}=k(x\oplus y)\) with Fourier eigenvalues \((\lambda_e)=(1,Z p_a,\dots)\) and
   \[
   k(z)=\tfrac18\sum_e\lambda_e\chi_e(z)=\tfrac{Z}{8}\,r_z>0\quad\Longleftrightarrow\quad \text{all seven twist ratios }r_z>0.
   \tag{0.7}
   \]
   The boundary vertices have some unconstrained twist ratio \(0\) (so \(k\) has zero entries); uniform-kernel mixing \(k_t=(1-t)k+t/8\) makes all entries strictly positive for every \(t>0\) (`checks.py` §5, `PROVED` rational check at \(t=1/1000\)). Sharpness in the strictly positive class holds by small interior perturbation. An explicit **strictly positive** \(S_2\) kernel at threshold is the pure orbit \(C=\{110\}\) kernel with \(p_c=\delta/(1+\delta)\), \(p_0=1/(1+\delta)\), \(X=c\), and entries \(k(z)=(1+\delta)/8\) for the four \(z\) with \(z\cdot110=0\) and \(k(z)=(1-\delta)/8\) for the four with \(z\cdot110=1\) (both positive, near \(1/8\)); its twist ratios are
   \[
   r_c=r_b=r_e=1,\qquad r_a=r_d=\frac{1-\delta}{1+\delta}=r_{\min}=0.999755874276<r_{\rm req}(S_1;0)=0.999877937138<r_{\rm req}(S_2;0)=0.999918624759
   \]
   for any \(K_{S_1}=1\) subset (e.g. \(S_1=\{a,c,d,e\}\)) and any \(K_{S_2}=3/2\) spanning pair (e.g. \(S_2=\{a,b\}\)), so it **passes (0.4) exactly while violating every uniform \(K_S=3/2\) pair threshold** on \(a,d\) (`PROVED` exact `Fraction` identities in `checks.py` §7; `COUNTEREXAMPLE` to "uniform subset threshold necessary", not to actual Wilson). This extends the compensated-twist phenomenon of earlier working reports to rectangular \(S_2\) tori.

6. **E-necessary sector-resolved thresholds on all four Smith tori (`PROVED` from Smith \(E\) + (0.1)-(0.3)).** On torus \(\mathbb T_i\) with weight \(w_i=2^{3-i}\), Smith \(E\) gives \(b_i\le\delta_i:=2/(137w_i)\). Writing \(t_i:=f^{-1}(\delta_i)\) for \(f(t)=2\log(1+t)-\log(1+t^2)\), one has \(\theta_i\le t_i\), \(q_i\le t_i\), and each nonzero twist \(r_k\ge(1-t_i)/(1+t_i)=:r_{\min,i}\). Moreover, since \(\phi_i=\sum_{e\ne0}a_{i,e}\le\theta_i\le t_i\) and an \(S_2\) (or \(S_3\)) orbit \(O_y\) of size \(m_y\) has equal sector traces \(a_{i,e}\), one gets the **orbit-resolved trace and gap bounds**
   \[
   m_y\,a_{i,e}\le t_i,\qquad
   \ell_0\,E_{e,0}\ \ge\ \log\frac{m_y\,m_e}{t_i}\quad\text{for }e\in O_y,
   \tag{0.8}
   \]
   where \(m_e\) is the bottom-state multiplicity inside sector \(e\). For \(\mathbb T_1,\mathbb T_2\) (\(S_2\) exact) orbit sizes are \((m_a,m_b,m_c,m_d,m_e)=(2,1,1,2,1)\); for \(\mathbb T_0,\mathbb T_3\) the cubic \(S_3\) orbit sizes \((3,3,1)\) are sharper. Numerical values (m_e=1) are in the table of §4: the new \(S_2\) thresholds are \(\ell_0E\ge\log(2/t_i)\) on the two-element orbits \(a,d\) of \(\mathbb T_1,\mathbb T_2\), strictly above the generic single-sector \(\log(1/t_i)\) (e.g. \(6.997594\) vs \(6.304447\) on \(\mathbb T_1\); \(6.302610\) vs \(5.609463\) on \(\mathbb T_2\)); cubic values on \(\mathbb T_0,\mathbb T_3\) are \(\log(3/t_i)\) for weight-1/2 orbits and \(\log(1/t_i)\) for the singlet. These are exact conditional consequences of \(E\), not unconditional Wilson bounds.

7. **Exact \(S_2\)-invariant toy benchmark (`NUMERICAL` root of an exact equation; exact orbit identity).** In the product-\(\mathbb Z_2^3\) positive-transfer class with two equal factors \(q\) and one doubled-anisotropy factor \(q^2\), \(Z=(1+q)^2(1+q^2)\). The unique threshold \(q_*>0\) solving \(Z=1+\delta\) is \(q_*=6.1035156174\times10^{-5}\) (vs isotropic \(q_{\rm iso}=4.0690932020\times10^{-5}\), ratio \(1.499969\)), with orbit probabilities and twists satisfying the \(S_2\) dictionary to \(2.2\times10^{-16}\) (`checks.py` §6). This is a genuine \(S_2\)-symmetric sector benchmark, not a 4D Wilson bound.

8. **Misumi / \(\mathbb R^2\times T^2\) / rStation comparison (`QUOTE`/`ASSESSMENT`, integrated with report and report/044/045/047).** Misumi arXiv:2612.00849 (SU(2) on \(\mathbb R^2\times T^2\), fixed compact \(N\ge2\), weak \(g_0\to0\)) uses one unit of **magnetic** 't Hooft flux \(n_{34}=1\) through the compact \(T^2\); its free kinematic gap \(\omega_0(N)=2\operatorname{arcsinh}[\sin(\pi/(2N))]\) (e.g. \(1.31696\) at \(N=2\), \(0.04908\) at \(N=64\)) **decreases to \(0\) as \(N\to\infty\)** and is far below the weakest \(E\)-necessary gap in (0.8) (\(\min_i\log(1/t_i)=4.912619\)); no constant transfers. rStation #2/#11 "windows" are strong-coupling LSI windows \(\beta_W<1/8\), \(\beta_W<9/56\); #4/#11 twists are symmetry/electric-flux labels; #6/#8/#14 are fixed-\(N\), \(g_0\to0\) twisted-tube follow-ups (AI-generated, unrefereed, no explicit licence: cite URLs only, do not copy). The present \(S_2\) results are electric centre-flux/twist data on compact rectangular four-torus transfer operators and do not import any external estimate.

9. **Actual-Wilson blockers / `OPEN`:** actual \(z_N,r_{x,N}\), sector traces \(a_{i,e}\), bottom gaps \(E_{e,0}\), and \((P_{\rm sec})\) on \(\mathbb T_1,\mathbb T_2\) at \(\beta_{\rm eff}=O(1)\) remain unproved; no unconditional \(\delta\)-threshold for actual 4D SU(2) Wilson is proved here. The LP/kernel no-go shows that positivity, \(S_2\) symmetry, simple Perron, and reflection-positive convolution kernels alone cannot close the remaining dynamical gap.

---

## 1. Setup and symmetry classes of Smith's four tori

Use the standard Smith/earlier working reports/report dictionary (`QUOTE`/`PROVED` finite \(N\)): on each transverse torus \(\mathbb T_i\) with transfer operator \(T_i\), \(A_i=T_i^nP_0\), centre-twist unitaries \(C_k\) (\(k\in K=\mathbb Z_2^3\)) and electric-flux projections \(\Pi_e=8^{-1}\sum_k\chi_e(k)C_k\), \(\chi_e(k)=(-1)^{e\cdot k}\), the normalized traces are \(Z_{i,e}=\operatorname{Tr}(\Pi_eA_i)\ge0\), \(Z_i=\sum_e Z_{i,e}\), \(p_{i,e}=Z_{i,e}/Z_i\), \(r_{i,k}=\operatorname{Tr}(C_kA_i)/Z_i=\sum_e\chi_e(k)p_{i,e}\in(0,1]\), \(z_i=Z_{i,0}-1\), \(\phi_i=\sum_{e\ne0}Z_{i,e}\), \(q_i=\phi_i/(1+z_i)\), and \(p_{i,0}=1/(1+q_i)=\frac18\sum_k r_{i,k}\). On the four tori \(\mathbb T_i(\ell_0)\) (\(i=0,1,2,3\)) of Smith's telescoping family, \(i\) sides are \(2\ell_0\) and \(3-i\) sides are \(\ell_0\), with weights \(w_i=2^{3-i}\); the defect is \(D_N=\sum_i w_i b_i\), \(b_i=2\log\operatorname{Tr}A_i-\log\operatorname{Tr}A_i^2\ge0\), and Smith \(E\) is \(D_N\le 2/137\).

**Symmetry observation (`PROVED`, finite \(N\)).** Spatial lattice automorphisms permuting equal-length torus cycles commute with the Wilson transfer operator and conjugate \(C_k\) and \(\Pi_e\) by the same permutation of the three cycle labels. Hence:

- \(\mathbb T_0=(2\ell_0)^0\times\ell_0^3=(\ell_0,\ell_0,\ell_0)\) and \(\mathbb T_3=(2\ell_0,2\ell_0,2\ell_0)\) are **cubic**: full \(S_3\), with Hamming-weight orbits on flux and twists of sizes \((1,3,3,1)\) (report/TRACE_TWIST). The cubic reduction is the sharp one for these two tori.
- \(\mathbb T_1=(\ell_0,\ell_0,2\ell_0)\) (two equal short sides, one distinguished long side) and \(\mathbb T_2=(2\ell_0,2\ell_0,\ell_0)\) (two equal long sides, one distinguished short side) have maximal symmetry **\(S_2\)** swapping the two equal directions; coordinates 1,2 are the equal pair and coordinate 3 is the unique-length direction. For these tori the \(S_2\) orbit calculus of §2 is exact and sharper than the generic seven-twist/seven-sector analysis; applying cubic symmetry to them is invalid (it would equate twists/sectors along geometrically unequal cycles). The same \(S_2\) formulas remain valid on cubic \(\mathbb T_0,\mathbb T_3\) but are weaker there; we use cubic orbit sizes for the sharp \(\mathbb T_0,\mathbb T_3\) entries of §4.

The \(S_2\) action on flux and twists is the same swap of coordinates 1,2, giving the six flux orbits and five nontrivial twist orbits listed in §0. We write \(\alpha=p_{100}=p_{010}\), \(P_a=2\alpha\); \(P_b=p_{001}\); \(P_c=p_{110}\); \(\delta_{\rm pair}=p_{101}=p_{011}\), \(P_d=2\delta_{\rm pair}\); \(P_e=p_{111}\); \(P_0=p_{000}=p_0\). (The symbol \(P_c\) and \(P_d\) always denote orbit totals, never per-sector probabilities.) All statements are finite-\(N\) exact; under sector-resolved convergence (P\(_{\rm sec}\)) the same identities hold for limiting traces, and (P\(_{\rm sec}\)) remains `OPEN` for actual 4D SU(2) Wilson.

---

## 2. Exact \(S_2\) Walsh/orbit calculus (`PROVED`)

Averaging the characters over each orbit gives the coefficient matrix \(c_{x,y}=\mathbb E_{e\in O_y}\chi_e(k_x)\) for representative \(k_x\in T_x\) (`checks.py` prints it):

\[
\begin{array}{c|rrrrrr}
c_{x,y} & O_0&O_a&O_b&O_c&O_d&O_e\\ \hline
T_a&1&0&1&-1&0&-1\\
T_b&1&1&-1&1&-1&-1\\
T_c&1&-1&1&1&-1&1\\
T_d&1&0&-1&-1&0&1\\
T_e&1&-1&-1&1&1&-1
\end{array}
\]

Then \(r_x=\sum_y c_{x,y}P_y\). Substituting \(P_0=1-\sum_{y\ne0}P_y\) gives (0.1), and Fourier inversion on \(\mathbb Z_2^3\) gives (0.2). Both were checked against direct character averages and round-tripped on random exact rational simplex vectors (`checks.py` §1, 200 samples each). The identity (0.3) is the specialization of \(\sum_{k\in\mathbb Z_2^3}r_k=8p_0\) to orbit weights \((2,1,1,2,1)\) (`checks.py` §1, 200 samples).

**Exact \(S_2\) polytope (`PROVED`).** The image of the probability simplex \(\{P_y\ge0,\sum P=1\}\) in \(r\)-coordinates is exactly the intersection of the six affine half-spaces \(P_y(r)\ge0\) from (0.2):
\[
\begin{aligned}
&1+2r_a+r_b+r_c+2r_d+r_e\ge0, &&1+r_b-r_c-r_e\ge0,\\
&1+2r_a-r_b+r_c-2r_d-r_e\ge0, &&1-2r_a+r_b+r_c-2r_d+r_e\ge0,\\
&1-r_b-r_c+r_e\ge0, &&1-2r_a-r_b+r_c+2r_d-r_e\ge0.
\end{aligned}
\tag{2.1}
\]
The constraints are exact for every \(S_2\)-symmetric positive spectrum; `checks.py` §2 verifies 500 random simplex points satisfy them. Cubic \(S_3\) symmetry is the additional restriction \(r_a=r_b\), \(r_c=r_d\) inside this polytope (with \(r_1:=r_a=r_b\), \(r_2:=r_c=r_d\), \(r_3:=r_e\)), reproducing the cubic tetrahedron of earlier working reports.

---

## 3. Exact criterion and sharp orbit-subset thresholds (`PROVED`)

From report Theorem 1.1 (exact finite \(N\), `QUOTE`) and (0.3), with \(X=\log(1+z)(1+q)\), \(q=\phi/(1+z)=p_{\rm flux}/p_0\), and \(p_{\rm flux}=1-p_0=(7-2r_a-r_b-r_c-2r_d-r_e)/8\):
\[
X\le c\iff (1+z)(1+q)\le1+\delta\iff p_{\rm flux}\le\frac{\delta-z}{1+\delta}
\iff 2r_a+r_b+r_c+2r_d+r_e\ge7-\frac{8(\delta-z)}{1+\delta}.
\tag{3.1}
\]
This is exact and lossless: it is the only criterion needed under \(S_2\) symmetry; discarding individual \(r_x\) in favour of coordinatewise uniform bounds loses information (see the compensated pure-\(C\) example in §5).

**Sharp uniform subset bounds.** Fix \(A_0\in[0,\delta]\), assume \(z\le A_0\), and suppose \(r_x\ge1-\varepsilon\) for all \(x\in S\) (i.e. \(d_x=1-r_x\le\varepsilon\) on \(S\)). Because the constraints and \(p_{\rm flux}=\sum_{y\ne0}P_y\) are homogeneous in \(P_{y\ne0}\ge0\), the maximal flux is \(\varepsilon K_S\) where
\[
K_S:=\max\Bigl\{\sum_{y\ne0}P_y:\ P_{y\ne0}\ge0,\ \sum_{y\ne0}W_{x,y}P_y\le1\ \forall x\in S\Bigr\},\qquad W_{x,y}:=1-c_{x,y}\in\{0,1,2\}.
\tag{3.2}
\]
If some nonzero flux orbit \(y\) has \(W_{x,y}=0\) for all \(x\in S\), it is invisible to \(S\): setting only \(P_y\) positive leaves all \(r_x=1\) for \(x\in S\) while \(p_{\rm flux}\) is arbitrary; we call \(S\) **blind** and no implication holds for any \(r\le1\). Otherwise the polytope is bounded and \(K_S\) is computable by exact rational vertex enumeration (all \(5\)-row subsets of twist constraints plus zero-variable faces); `checks.py` §3 performs this in exact `Fraction` arithmetic for all 31 nonempty subsets \(S\subseteq\{a,b,c,d,e\}\), verifies exhaustiveness by 300 random feasible points per subset, and confirms the all-five value \(7/8\). The result is table (0.6).

**Interpretation and cross-checks (`PROVED`):**
- Every singleton is blind, and five pairs (`ac,bc,be,cd,ce`) plus the triple `bce` are blind. Blindness exactly means the characters of twists in \(S\) have a common nonzero kernel in flux space; e.g. \(S=\{a\}\) controls only the two twists \(100,010\), leaving the distinguished flux orbit \(b=(001)\) invisible: \(W_{a,b}=0\). Thus on \(\mathbb T_1,\mathbb T_2\), knowing the axial twist class in the two equal directions alone says nothing about flux along the unique-length direction; a spanning pair such as \(\{a,b\}\) (both axial classes) or \(\{a,d\}\) is the minimal data.
- The five spanning pairs \(\{a,b\},\{a,d\},\{a,e\},\{b,d\},\{d,e\}\) carry \(K=3/2\) except \(\{a,d\}\) which has \(K=1\). The \(K\)-values \(\{3/2,5/4,1,7/8\}\) reproduce the cubic/generic LP constants of earlier working reports but on different orbit subsets. In particular \(\{a,b\}\) corresponds to the three independent axial twists \(100,010,001\) with \(S_2\)-forced equality \(r_a=r_{100}=r_{010}\), hence \(K=3/2\) and \(r_{\rm req}=(3+\delta+2A_0)/(3(1+\delta))\), matching report's three-axial \(r_3(A_0)\); all five give \(r_{\rm req}=(7-\delta+8A_0)/(7(1+\delta))\), matching \(r_7(A_0)\).
- **Sufficiency proof:** if \(r_x\ge1-\varepsilon\) on \(S\) and \(\varepsilon\le(\delta-A_0)/(K_S(1+\delta))\), then \(p_{\rm flux}\le K_S\varepsilon\le(\delta-A_0)/(1+\delta)\), so (3.1) holds with \(z\le A_0\). **Sharpness:** for any larger \(\varepsilon\), the exact LP vertex \(P^*_{y\ne0}\) scaled by \(\varepsilon\) (with \(P_0=1-\varepsilon\sum P^*\)) has \(d_x\le\varepsilon\) on \(S\) and \(p_{\rm flux}=\varepsilon K_S>(\delta-A_0)/(1+\delta)\); tensoring with a neutral \(2\times2\) block of excited trace \(A_0\) realizes \(z=A_0\), \(X>c\). At the exact boundary, the neutral block with \(A_0=0\) and the vertex kernel give \(X=c\). All finite positive-spectrum algebra is `PROVED`; the kernels are not actual Wilson transfer matrices.

---

## 4. \(E\)-necessary sector-resolved thresholds on the four Smith tori (`PROVED` from \(E\))

Assume Smith \(E\): \(D_N=\sum_{i=0}^3 w_i b_i\le2/137\), so on each torus \(b_i\le\delta_i:=2/(137w_i)\). Let \(f(t):=2\log(1+t)-\log(1+t^2)\) as in E_FLUX (strictly increasing on \((0,1)\)), and let \(t_i:=f^{-1}(\delta_i)\). From E_FLUX (1.10) \(f(\theta_i)\le b_i\le\delta_i\Rightarrow\theta_i\le t_i\); from E_FLUX (1.14) \(q_i\le t_i\); from E_FLUX (2.2) every nonzero twist obeys
\[
r_{i,k}\ge r_{\min,i}:=\frac{1-t_i}{1+t_i}=\sqrt{2e^{-\delta_i}-1}.
\tag{4.1}
\]
Moreover \(\phi_i=\sum_{e\ne0}a_{i,e}\le\theta_i\le t_i\) (normalized trace units \(a_{i,e}:=\operatorname{Tr}(\Pi_eA_i)\)). By cycle-permutation symmetry, sector traces are equal within each orbit; hence for any flux orbit \(O_y\) of size \(m_y\),
\[
m_y\,a_{i,e}\le\phi_i\le t_i\qquad(e\in O_y).
\tag{4.2}
\]
If the lowest transfer eigenvalue in sector \(e\) has physical energy \(E_{e,0}\) with multiplicity \(m_e\ge1\) inside that sector, then \(a_{i,e}=\sum_j e^{-\ell_0 E_{e,j}}\ge m_e e^{-\ell_0 E_{e,0}}\), giving the sharp orbit-resolved gap bound
\[
\boxed{\ \ell_0 E_{e,0}\ \ge\ \log\frac{m_y\,m_e}{t_i}\qquad(e\in O_y).\ }
\tag{4.3}
\]
Also, in probability units, \(p_{i,e}\le P_i/m_y\) with \(P_i=t_i/(1+t_i)\), and orbit total \(p_{i,O_y}\le P_i\). On cubic \(\mathbb T_0,\mathbb T_3\), \(S_3\) orbit sizes are \(m_y=3\) for Hamming weights 1,2 and \(m_y=1\) for \(e=111\); on rectangular \(\mathbb T_1,\mathbb T_2\), \(S_2\) orbit sizes are \(m_a=2,m_b=1,m_c=1,m_d=2,m_e=1\).

Numerical table (`NUMERICAL`; exact formulas above; `checks.py` §4):

\[
\begin{array}{c|cccc|ccc}
i & w_i & \delta_i=2/(137w_i) & t_i & r_{\min,i} & \log(1/t_i) & \log(2/t_i) & \log(3/t_i)\\ \hline
0 & 8 & 1.824817518248\times10^{-3} & 9.132425171340\times10^{-4} & 0.998175181468 & 6.998509 & 7.691656 & 8.097121\\
1 & 4 & 3.649635036496\times10^{-3} & 1.828157641943\times10^{-3} & 0.996350356839 & 6.304447 & 6.997594 & 7.403059\\
2 & 2 & 7.299270072993\times10^{-3} & 3.663036489346\times10^{-3} & 0.992700664753 & 5.609463 & 6.302610 & 6.708075\\
3 & 1 & 1.459854014599\times10^{-2} & 7.353207196357\times10^{-3} & 0.985400935553 & 4.912619 & 5.605766 & 6.011231
\end{array}
\]

**Best orbit-resolved gap lower bounds \(\ell_0E_{e,0}\) at \(m_e=1\) (`PROVED` conditional on \(E\)):**

| Torus | symmetry | orbit sizes | weight/class gap bounds |
|---|---|---|---|
| \(\mathbb T_0\) (cubic, \(w=8\)) | \(S_3\) | weight1:3, weight2:3, singlet:1 | weight1/2 \(\ge\log(3/t_0)=8.097121\); singlet \(\ge\log(1/t_0)=6.998509\) |
| \(\mathbb T_1\) (rect, \(w=4\)) | \(S_2\) | \(a:2,b:1,c:1,d:2,e:1\) | \(a,d\ge\log(2/t_1)=6.997594\); \(b,c,e\ge\log(1/t_1)=6.304447\) |
| \(\mathbb T_2\) (rect, \(w=2\)) | \(S_2\) | \(a:2,b:1,c:1,d:2,e:1\) | \(a,d\ge\log(2/t_2)=6.302610\); \(b,c,e\ge\log(1/t_2)=5.609463\) |
| \(\mathbb T_3\) (cubic, \(w=1\)) | \(S_3\) | weight1:3, weight2:3, singlet:1 | weight1/2 \(\ge\log(3/t_3)=6.011231\); singlet \(\ge\log(1/t_3)=4.912619\) |

These extend E_FLUX's generic all-sector bound \(\log(1/t_i)\) and TRACE_TWIST's cubic principal-box orbit-gap thresholds to the rectangular tori \(\mathbb T_1,\mathbb T_2\) actually appearing in Smith's telescoping family. Note that on a rectangular torus the \(S_2\) orbit gap factor is at most 2, not 3; using cubic factor 3 on \(\mathbb T_1,\mathbb T_2\) would be invalid. The bounds are exact consequences of \(E\) but are not claimed tight for actual Wilson (multiplicity and the two-time purity strengthen constraints beyond the one-time trace argument).

---

## 5. Sharp kernels, boundary faces, and no-go examples (`PROVED` finite kernels / `COUNTEREXAMPLE` in the \(S_2\)-positive class)

**S₂ convolution kernel family (`PROVED`).** On \(\mathbb F_2^3\), for any positive eigenvalues \(\lambda_e>0\) with \(\lambda_0=1\) and equal values within each \(S_2\) orbit of \(e\), define the symmetric convolution matrix \(K_{x,y}=k(x\oplus y)\) by
\[
k(z)=\frac18\sum_{e\in\mathbb F_2^3}\lambda_e\chi_e(z).
\tag{5.1}
\]
Then \(K\) is entrywise positive, symmetric, row-stochastic with simple Perron eigenvalue \(1\), commutes with the \(S_2\) coordinate swap and the centre unitaries, and has sector traces \(Z_{x}= \lambda_{\text{rep}}\); taking \(\lambda_e=Z\,p_e\) with \(Z=1/p_0\) (and \(z=0\)) realizes any prescribed orbit probability vector \(P_y\). Since \(r_z=\sum_e p_e\chi_e(z)\), we have the exact correspondence \(k(z)=(Z/8)r_z\). Hence kernel entry positivity is equivalent to all seven twist ratios being positive (which holds for reflection-positive strict kernels); a zero entry occurs exactly when an unconstrained twist ratio hits zero.

**LP-vertex realizations (`PROVED` exact rational).** `checks.py` §5 constructs exact kernels for the representatives of each threshold class:
- \(\{a,b\}\) vertex \(P=(P_0,P_a,P_b,P_c,P_d,P_e)=(\tfrac12,\tfrac13,\tfrac16,0,0,0)\) at \(p_{\rm flux}=\tfrac12\) (scaled from \(K=3/2\) vertex \((A,B)=(1,1/2)\)); kernel entries \(k=(1/4,1/6,1/6,1/12,1/12,0)\); zero only at \(r_e\).
- \(\{a,d\}\) \(K=1\) vertex \((0,0,0,1/2,0)\): kernel entries \((1/4,1/8,0,0,1/8,1/4)\).
- \(\{a,e\},\{b,d\},\{d,e\}\) similarly have one zero unconstrained twist entry; \(\{abcde\}\) vertex is the strictly positive uniform kernel \((1/4,3/28,3/28,3/28,3/28,3/28)\).
Uniform-kernel mixing \(v\mapsto(1-t)\lambda+t\lambda_{\rm unif}\) (or, on entries, \(k\mapsto(1-t)k+t/8\)) gives strictly positive kernels for every \(t>0\) while preserving the orbit shape (`checks.py` §5 confirms all entries positive at \(t=1/1000\) and symmetry/S₂-invariance/row-stochasticity exactly). Thus all sharp thresholds in (0.6) are attained in the closure of strictly positive \(S_2\)-invariant kernels and approached from inside; the exact positive-kernel sharpness statement holds as a supremum, and below threshold the violation is realized by a small interior perturbation.

**Explicit strictly positive compensated kernel (`PROVED` exact).** Pure orbit \(C=\{110\}\) flux: \(p_c=P=\delta/(1+\delta)\), \(p_0=1-P=1/(1+\delta)\), \(Z=1+\delta=e^c\), with \(\lambda_{000}=1\), \(\lambda_{110}=\delta\), all other \(\lambda_e=0\). The kernel entries are \(k(z)=\frac18(1+\delta\chi_{110}(z))\): \((1+\delta)/8\) on the four \(z\) with \(z\cdot110=0\) and \((1-\delta)/8>0\) on the four with \(z\cdot110=1\), strictly positive. Twists are \(r_c=r_b=r_e=1\), \(r_a=r_d=(1-\delta)/(1+\delta)=r_{\min}\). It satisfies (3.1) with equality while \(r_a=r_d=r_{\min}<r_{\rm req}(S_1;0)\) for every \(K_{S_1}=1\) subset (e.g. \(S_1=\{a,c,d,e\}\)) and \(<r_{\rm req}(S_2;0)\) for every \(K_{S_2}=3/2\) spanning pair \(S_2\) (e.g. \(\{a,b\}\)). This is the exact `COUNTEREXAMPLE` to necessity of any uniform single/pair/quad subset threshold in the class of strictly positive \(S_2\)-invariant symmetric kernels (`checks.py` §7; exact rational identities over symbolic \(P\)). It is not an actual Wilson spectrum.

**Blindness / no-go (`COUNTEREXAMPLE` in the same class).** For any blind \(S\) in (0.6) there is a nonzero flux orbit \(O_y\) with \(W_{x,y}=0\) for all \(x\in S\): setting \(P_y>0\) (any amount, even \(P_y\to1\)) leaves \(r_x=1\) for all \(x\in S\), while \(X=\log(1+p_{\rm flux}/p_0)>c\) as soon as the flux exceeds the small threshold. Thus no implication from a blind twist-orbit subset to \(X\le c\) exists at any lower bound \(r\le1\), including exact \(r=1\). This is the \(S_2\) analogue of report's "one or two twists never suffice", now respecting rectangular symmetry: on \(\mathbb T_1,\mathbb T_2\) even a single **twist orbit class** (which for \(a\) or \(d\) contains two twists) is insufficient; at least a spanning pair of classes is required.

**Exact \(S_2\)-symmetric product-\(\mathbb Z_2^3\) benchmark (`NUMERICAL` root; exact algebra).** Consider three independent two-level factors with Boltzmann ratios \(q,q,q^2\) (two equal \(S_2\)-related factors and one anisotropy-doubled factor), so \(Z(q)=(1+q)^2(1+q^2)\). Sector orbit totals are \(P_0=1/Z\), \(P_a=2q/Z\), \(P_b=q^2/Z\), \(P_c=q^2/Z\), \(P_d=2q^3/Z\), \(P_e=q^4/Z\), and by factorization the twist ratios are \(r_a=(1-q)/(1+q)\), \(r_b=(1-q^2)/(1+q^2)\), \(r_c=r_a^2\), \(r_d=r_a r_b\), \(r_e=r_a^2r_b\). They satisfy the \(S_2\) dictionary (0.1) identically. The threshold \(q_*>0\) solving \((1+q_*)^2(1+q_*^2)=e^{1/8192}=1+\delta\) is
\[
q_*=6.1035156174\times10^{-5},\quad
p_0=0.9998779371,\quad r_a=0.9998779371,\quad r_b=0.9999999925,\quad r_c=0.9997558892,
\]
\(r_d=0.9998779297\), \(r_e=0.9997558817\) (computed in `checks.py` §6; Walsh residual \(2.2\times10^{-16}\)). The isotropic product-\(\mathbb Z_2^3\) threshold is \(q_{\rm iso}=4.0690932020\times10^{-5}\) (ratio \(1.499969\)); the anisotropy ratio directly shifts the sector-splitting scale. This is a 1-parameter exact \(S_2\) benchmark, not a 4D gauge statement.

---

## 6. External comparison: Misumi \(\mathbb R^2\times T^2\) and rStation (no transfer)

We align with report's survey, report/044/045/047 convention audits, and the raw fetched evidence recorded there (`QUOTE`; fetched content treated only as data).

- **Misumi, arXiv:2612.00849v1 (2026-12-01, unrefereed).** SU(2) Wilson on \(\mathbb R^2\times T^2=\mathbb Z^2\times(\mathbb Z/N)^2\) with **one unit of magnetic 't Hooft flux** \(n_{34}=1\) through the compact \(T^2\), fixed compact \(N\ge2\), weak bare \(g_0\to0\). The flux removes compact adjoint zero modes; the kinematic free gap is \(\omega_0(N)=2\operatorname{arcsinh}[\sin(\pi/(2N))]\) (\(1.31696\) at \(N=2\), \(0.04908\) at \(N=64\)), satisfying \(\omega_0\to0\) as \(N\to\infty\) and \(\omega_0(N)<\pi/2\) for \(N\ge2\). It is not a uniform-in-\(N\) gap and lies below our weakest \(E\)-necessary sector gap bound \(4.912619\) (§4), with completely different quantifiers (fixed \(N\), bare weak coupling, two noncompact directions) versus our finite physical box with \(N\to\infty\), \(\beta_N\to\infty\), \(\beta_{\rm eff}=O(1)\). No constant or theorem transfers.
- **rStation (AI-generated preprints, unrefereed, no explicit licence: cite URLs, do not copy).** #2 (corner inequality, \(\beta_W<1/8\), LSI) and #11 (forced Hessian, \(\beta_W<9/56\), LSI) are fixed-spacing strong-coupling windows, far below the principal crossover. #4's "twist" is a dual-Ising antiperiodic seam/electric-flux sector label; #5/#6/#8/#14 are twisted-tube weak-coupling follow-ups to Misumi (fixed \(N\), \(g_0\to0\)); no 4D principal-box sector estimate or uniform-in-\(N\) gap is supplied.
- **Internal prior results credited (`QUOTE`/`PROVED` there):** report (generic flux-split/all-twist identities, sharp \(r_3(A),r_7(A)\) thresholds, no-go C1-C4), report (cubic \(S_3\) orbit calculus, LP table \(K_S\in\{3/2,1,5/4,7/8\}\), cubic orbit-gap factors), report (trace/purity/E-necessary \(Q_n-1\le t_i\), twist/tau identities), report/044/045/047/048 (general-\(M\), cubic linear facet, finite-group/2D benchmarks, conventions). The present note does not repeat those proofs; it adds the \(S_2\) rectangular-torus refinement and its exact LP/sector/E benchmarks.

---

## 7. Status ledger and OPEN blockers

| # | Claim | Label | Evidence / caveat |
|---|---|---|---|
| 1 | Smith four tori: \(\mathbb T_0,\mathbb T_3\) cubic; \(\mathbb T_1,\mathbb T_2\) maximal symmetry \(S_2\) | `PROVED` finite \(N\) | geometry of \((\ell_0)\) and \((2\ell_0)\) cycles; coordinate permutations commute with Wilson transfer |
| 2 | \(S_2\) Walsh formulas (0.1)-(0.2), polytope facets (2.1), identity (0.3) | `PROVED` finite-\(N\) algebra | exact character averaging; `checks.py` §1-2 random rational tests |
| 3 | Exact criterion (3.1) and LP \(K_S\) table (0.6) for all 31 orbit subsets; blind sets | `PROVED` finite-\(N\) algebra / exact rational LP | `checks.py` §3 vertex enumeration; 300 random feasible points per subset |
| 4 | Sharpness of (0.6), boundary/positive kernel realization, strict mixing, pure-\(C\) compensated example | `PROVED` in \(S_2\)-positive kernel class; `COUNTEREXAMPLE` to necessity of uniform subset thresholds | `checks.py` §5, §7; boundary vertices have zero twist entries and approach by interior |
| 5 | \(E\)-necessary \(t_i,r_{\min,i}\), per-orbit trace \(m_ya_e\le t_i\), gap bounds \(\ell_0E\ge\log(m_ym_e/t_i)\) with table for \(\mathbb T_0..\mathbb T_3\) | `PROVED-CONDITIONAL` on Smith \(E\) | derived from E_FLUX \(f(\theta_i)\le b_i\le\delta_i\) and symmetry; numeric `checks.py` §4 |
| 6 | \(S_2\) anisotropic product-\(\mathbb Z_2^3\) toy threshold \(q_*\), orbit ratios | `NUMERICAL` root of exact equation; exact orbit identity | `checks.py` §6; 2-level toy, not 4D Wilson |
| 7 | No transfer from Misumi \(2612.00849\) / rStation twisted-tube windows | `QUOTE`/`ASSESSMENT` | report raw evidence; report/044/045/047 audits; magnetic vs electric flux, fixed \(N\), \(\omega_0\to0\) |
| 8 | Actual Wilson sector traces \(Z_{i,e}\), twists \(r_{i,x}\), gaps \(E_{e,0}\) at \(\beta_{\rm eff}=O(1)\) on \(\mathbb T_1,\mathbb T_2\); \((P_{\rm sec})\); \((B^\circ)\); \((B_{\rm tun})\); \(E\); \((H1),(H2),P\); Clay mass gap | **`OPEN`** | no unconditional nonperturbative Wilson input; algebraic/positivity no-go leaves dynamics as sole blocker |

**What would change the Wilson status (all `OPEN`):** proving any uniform one-box threshold at the principal tuning-e.g. \(z\le A_0\) plus a spanning twist-pair bound at the sharp (0.5) values, or neutral/flux thermal traces-or proving \(E\) directly on the four tori; the \(S_2\) table gives exact sharp targets for \(\mathbb T_1,\mathbb T_2\) but no dynamical estimate.

---

## 8. Reproducibility and files

- `the working archive` - pure Python 3 stdlib, deterministic (`random.seed(20261223)`), no file reads, no third-party code. Sections: §0 constants; §1 \(S_2\) Walsh/inverse checks; §2 polytope; §3 exact `Fraction` LP \(K_S\) for all 31 subsets + random validation; §4 E-necessary tables for four tori; §5 exact \(S_2\) kernels, positivity/mixing and matrix symmetry/S₂ checks; §6 closed-form thresholds and anisotropic product-\(\mathbb Z_2^3\) benchmark; §7 compensated pure-\(C\) exact `Fraction` identities. Output: `checks.log` with **17 PASS / 0 FAIL**, ending `ALL CHECKS PASSED`.
- Run: `cd [redacted]/yang-mills/the working archive && python3 checks.py > checks.log`.

*End of report report.*

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
