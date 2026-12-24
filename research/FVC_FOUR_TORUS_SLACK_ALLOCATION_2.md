# Four-torus FVC weighted slack allocation: exact sector-split theorem, measurement-budget frontier, and neutral-purity allowances

**Public candidate - principal theme.** This note solves the finite-volume four-torus weighted slack-allocation problem for flux/twist sector data in 4D SU(2) lattice gauge theory. It gives an exact sector-split criterion with neutral-sector purity, sharp shape-saturated twist-package costs, certified constants, the complete total-measurement-budget frontier, exact rank-\(r\) neutral-purity twist allowances, a corrected prism identity, and reproducible exact-arithmetic checks (`79 PASS / 0 FAIL`). All statements in this note are exact finite-volume algebra or certified rational-interval computation on centre-graded positive kernels. Actual 4D SU(2) Wilson principal-box values \(z_N\), \(r_{k,N}\), sector gaps, sector-resolved convergence, Smith \(E\), and the mass gap remain open.

## 1. Exact finite-volume dictionary

On a rectangular spatial 3-torus, finite \(N,\beta>0\), time depth \(n\), let \(R\) be the normalized positive reflection-positive Wilson transfer matrix, \(C_k\) the commuting centre-twist unitaries for \(K=\mathbb Z_2^3\), and let \(Z_e=\operatorname{Tr}(\Pi_e R^n)\), \(Z=\sum_eZ_e\), \(p_e=Z_e/Z\), \(z=Z_0-1\), \(\varphi=Z-Z_0\), \(q=\varphi/(1+z)\), \(r_k=\operatorname{Tr}(C_kR^n)/Z\), \(d_k=1-r_k\). Then exactly
\[
p_e=\frac18\sum_k\chi_e(k)r_k,\qquad
p_{\rm flux}=\frac18\sum_{k\ne0}d_k=\frac{q}{1+q},\qquad
X:=\log Z=\log(1+z)+\log(1+q).
\]
For spanning twist sets \(S\), uniform defects \(d_k\le\delta\) on \(S\) imply \(p_{\rm flux}\le K_S\delta\) with sharp \(K_S\in\{3/2,5/4,1,7/8\}\); \(K_S=\infty\) for non-spanning \(S\). Hence \(q\le K_S\delta/(1-K_S\delta)\) and \(2\log(1+q)\le-2\log(1-K_S\delta)\).

## 2. Sector-split four-torus criterion with neutral purity

With the four transverse tori \(T_i(\ell_0)\), weights \(w=(8,4,2,1)\), time depth \(n=\ell_0/a_N\), \(Z_i(n)=1+\theta_i(n)\), \(Z_{0,i}(n)=1+z_i(n)\), put
\[
b_i:=2\log(1+\theta_i(n))-\log(1+\theta_i(2n)),\qquad
b_{i,0}:=2\log(1+z_i(n))-\log(1+z_i(2n)).
\]
Then \(D_N(h;\ell_0)=\sum_iw_ib_i\) and exactly
\[
b_i=b_{i,0}+2\log(1+q_i(n))-\log(1+q_i(2n))\le b_{i,0}+2\log(1+q_i(n)).
\]
If on torus \(i\) the twists satisfy \(d_{i,k}\le\delta_i\) on a spanning package with constant \(K_i\), then \(E\) on \(\ell_0\) holds whenever
\[
\sum_{i=0}^3 w_i\Bigl[b_{i,0}+2\bigl(-\log(1-K_i\delta_i)\bigr)\Bigr]\le\frac{2}{137},
\]
equivalently \(\sum_iw_i[-\log(1-K_i\delta_i)]\le\frac1{137}-\frac12\sum_iw_ib_{i,0}\). Since \(b_{i,0}\le2\log(1+z_i)\), this recovers the uniform single-time trace envelope \(\sum_iw_i2\log(1+X_i)\le2/137\) as the spread-spectrum worst case. If the neutral excited trace has at most \(r\) nonzero modes, Cauchy-Schwarz gives \(z_i(2n)\ge z_i(n)^2/r\) and
\[
b_{i,0}\le f_r(z_i):=2\log(1+z_i)-\log\!\bigl(1+z_i^2/r\bigr).
\]

## 3. Shape-saturated twist packages and exact costs

Exact rational primal-dual certificates over all 127 twist subsets give: blind 35 (7 singles, 21 pairs, 7 lines); \(K=3/2\): 28; \(K=5/4\): 28; \(K=1\): 35; \(K=7/8\): 1. On cubic tori the five spanning orbit-unions have constants \(3/2,1,1,5/4,7/8\); on tetragonal tori the 20 spanning orbit-unions distribute as \(3/2\):4, \(5/4\):4, \(1\):11, \(7/8\):1, with inclusion-minimal spanning pairs \(AB,AE,BD,DE\) (three twists, \(K=3/2\)) and \(AD\) (four twists, \(K=1\)). On both shapes the best available constant with at most \(m\) measured twists per torus is
\[
k(3)=3/2,\qquad k(m)=1\ \ (4\le m\le6),\qquad k(7)=7/8,
\]
and no finite constant exists for \(m\le2\). The four-torus orbit-union catalogue has \(7\cdot31^2\cdot7=47{,}089\) profiles (10,000 spanning), a unique all-\(7/8\) profile (all seven twists on all four tori), 484 all-\(K=1\) profiles, and 16 all-\(K=3/2\) profiles.

## 4. Root equation and exact constants

Put \(\tau=1/137\), \(w=(8,4,2,1)\), and \(G_K(\delta)=\sum_iw_i[-\log(1-K_i\delta)]\) for \(K=(K_0,K_1,K_2,K_3)\). On its domain \(G_K\) is strictly increasing and convex, so \(G_K(\delta)=\tau\) has a unique root \(\delta(K)\), equivalently
\[
\prod_{i=0}^3(1-K_i\delta)^{w_i}=e^{-1/137}.
\]
For uniform \(K_i=K\), \(\delta(K)=c_0/K\) with \(c_0=1-e^{-1/2055}\):
\[
\delta_3=\tfrac23c_0=3.243330836849786\times10^{-4},\quad
\delta_4=c_0=4.864996255274679\times10^{-4},\quad
\delta_5=\tfrac45c_0=3.891997004219743\times10^{-4},\quad
\delta_7=\tfrac87c_0=5.559995720313919\times10^{-4}.
\]
Here \(c_0/(1-c_0)=\eta_*=e^{1/2055}-1=4.867364226148006\times10^{-4}\) is the old uniform trace threshold, and \(30/2055=2/137\) exactly. The naive per-torus choice \(\delta_i=D_*/w_i\) with \(D_*=2/137\) violates the weighted budget by a factor \(7.021084353306\). Certified rational brackets for all roots have width below \(10^{-35}\).

## 5. Complete total-measurement-budget frontier

If \(M=\sum_i m_i\) is the total number of individual twist measurements allocated over the four tori, with torus \(i\) using its optimal constant \(k(m_i)\), the exact maximum common defect \(\delta^*(M)\) is given by the following unique profiles and certified roots:

| \(M\) | minimal \(m^*\) | \(K^*(M)\) | \(\delta^*(M)\) |
|---:|---|---|---:|
| 12 | (3,3,3,3) | (3/2,3/2,3/2,3/2) | 3.243330836849786e-4 |
| 13 | (4,3,3,3) | (1,3/2,3/2,3/2) | 3.944552289711589e-4 |
| 14 | (4,4,3,3) | (1,1,3/2,3/2) | 4.422688284023717e-4 |
| 15 | (4,4,4,3) | (1,1,1,3/2) | 4.708044197963663e-4 |
| 16,17 | (4,4,4,4) | (1,1,1,1) | 4.864996255274679e-4 |
| 18 | (7,4,4,3) | (7/8,1,1,3/2) | 5.032723430857443e-4 |
| 19,20,21 | (7,4,4,4) | (7/8,1,1,1) | 5.212490324594551e-4 |
| 22,23,24 | (7,7,4,4) | (7/8,7/8,1,1) | 5.405547334339237e-4 |
| 25,26,27 | (7,7,7,4) | (7/8,7/8,7/8,1) | 5.507541260351218e-4 |
| 28 | (7,7,7,7) | (7/8,7/8,7/8,7/8) | 5.559995720313919e-4 |

The frontier is flat between breakpoints because \(m=4,5,6\) all realize \(K=1\) (nonproductive padding). Non-uniform allocations strictly beat uniform per-torus caps: at \(M=18\), \((7,4,4,3)\) gives \(5.0327234309\times10^{-4}\) versus \(4.8649962553\times10^{-4}\) for uniform \(4\)-twist caps; at \(M=25\), \((7,7,7,4)\) gives \(5.5075412604\times10^{-4}\). In particular, the profile \(K=(3/2,1,1,3/2)\) with root \(3.7422724785\times10^{-4}\) is not optimal at total budget 14: investing the two extra measurements in the two heaviest tori, \(m=(4,4,3,3)\), attains \(4.4226882840\times10^{-4}\) (18.16% larger). Exact-spend plans without padding are non-monotone; e.g. \(\delta(7/8,7/8,1,3/2)=5.2124599805\times10^{-4}<\delta(7/8,1,1,1)=5.2124903246\times10^{-4}\), a gap of \(3.04\times10^{-9}\) certified by disjoint rational brackets.

## 6. Neutral-purity allowances at the saturated trace threshold

Take \(z_i=\eta_*=e^{1/2055}-1\) on all four tori, so the old trace envelope \(15\cdot2\log(1+\eta_*)=2/137\) is saturated and leaves zero twist allowance. With rank-\(r\) neutral purity and all-seven twists, the criterion reduces exactly to
\[
\Bigl(1+\frac{\eta_*^2}{r}\Bigr)\Bigl(1-\frac78\delta\Bigr)^2\ge1
\quad\Longleftrightarrow\quad
\delta\le\delta_r:=\frac87\left(1-\frac{1}{\sqrt{1+\eta_*^2/r}}\right).
\]
For \(r=1\), \(\delta_1=\frac87(1-1/\sqrt{1+\eta_*^2})=1.353784588595815\times10^{-7}\) (certified rational bracket width below \(10^{-45}\)); further values are \(r=2:6.768924\times10^{-8}\), \(r=3:4.512616\times10^{-8}\), \(r=5:2.707570\times10^{-8}\), \(r=10:1.353785\times10^{-8}\), \(r=50:2.70757\times10^{-9}\), \(r=1000:1.3538\times10^{-10}\), tending to \(0\) as \(r\to\infty\).

## 7. Sharpness, positive kernels, and a corrected prism identity

The extremal profiles are realised by scaled exact primal vertices: basis \(\{1,2,4\}\) with \(x_1=x_2=x_4=1/2\) for \(K=3/2\); 4-cap \(\{1,2,4,7\}\) with \(x_3=x_4=1/2\) for \(K=1\); all-seven \(x_e=1/8\) for \(K=7/8\). Scaling by \(\delta\) gives \(d_k=\delta\) on the package, \(p_{\rm flux}=K\delta\), and strictly positive group-circulant kernel entries \(\ge(1-2K\delta)/(8p_0)\). Across all breakpoint profiles \(K_i\delta_i\le7.5491\times10^{-4}<10^{-3}\); the explicit all-seven kernel at \(\delta_7\) has minimum entry above \(0.124939\). At the boundary the single-time envelope is saturated; just above it, positive spectra with spread modes violate \(D_N\le2/137\). These are positive centre-graded kernels, not actual Wilson transfer matrices.

**Correction to the tetragonal prism identity.** With orbit sizes \((A,B,C,D,E)=(2,1,1,2,1)\), the exact identity is
\[
p_{\rm flux}=\frac{2d_A+d_B+d_C+2d_D+d_E}{8}.
\]
An earlier printed version placed a spurious factor 2 on \(d_B\). Pure-B flux gives \(d=(0,2,0,2,2)\): the corrected formula gives \(p_{\rm flux}=1\), while the spurious formula gives \(5/4\).

## 8. Reproducibility and scope

All constants and root brackets are certified with pure-stdlib exact rational interval arithmetic (`Fraction`; `Decimal` only for display), deterministic and reading no files. The checks cover the 127-subset LP certificates, shape tables and profile counts, root signs and disjointness, total-budget optimality over all 81 profiles for every \(M=12,\dots,28\), rank-\(r\) allowances, positive-kernel bounds, naive-allocation and tampering negative controls, and the prism erratum. Actual 4D SU(2) Wilson values \(z_N\), \(r_{k,N}\), flux-vacuum thermal ordering, sector-resolved convergence, Smith \(E\), and the mass gap remain open; no toy, finite-model, or positive-kernel result is presented as an actual-Wilson theorem.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
