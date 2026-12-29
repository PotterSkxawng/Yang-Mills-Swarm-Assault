# Joint four-torus FVC frontier in neutral trace, neutral rank purity, twist-measurement budget and spanning twist defects

**Public candidate - principal theme.** This note solves the finite-volume four-torus weighted slack-allocation problem for flux/twist sector data in 4D SU(2) lattice gauge theory jointly in four parameters: the neutral trace bound \(z\), the neutral-sector rank cap \(r\), the total individual-twist-measurement budget \(M\), and a common spanning twist-defect bound \(\delta\). It proves an exact joint sector-split criterion, derives closed-form specializations, gives the exact maximal admissible neutral trace under rank-\(r\) purity, and reports a complete certified frontier table for \(M=12,\ldots,28\). All statements are exact finite-volume reflection-positive transfer algebra or exact rational-interval computation on centre-graded positive kernels. Actual 4D SU(2) Wilson principal-box values \(z_N,r_{k,N}\), sector gaps, sector-resolved convergence \((P_{\rm sec})\), \((B_{\rm tun})\), Smith \(E\), and the mass gap remain open.

## 1. Finite-volume dictionary

On a rectangular spatial 3-torus, finite \(N,\beta>0\), time depth \(n\), let \(R\) be the normalized positive reflection-positive Wilson transfer matrix, \(C_k\) the commuting centre-twist unitaries for \(K=\mathbb Z_2^3\), and define flux-sector traces \(Z_e=\operatorname{Tr}(\Pi_e R^n)\), \(Z=\sum_e Z_e\), \(p_e=Z_e/Z\), \(z=Z_0-1\), \(\varphi=Z-Z_0\), \(q=\varphi/(1+z)\), twist ratios \(r_k=\operatorname{Tr}(C_kR^n)/Z\), and defects \(d_k=1-r_k\). Then exactly
\[
p_e=\frac18\sum_k\chi_e(k)r_k,\qquad
p_{\mathrm{flux}}=\frac18\sum_{k\ne0}d_k=\frac{q}{1+q},\qquad
X:=\log Z=\log(1+z)+\log(1+q).
\]
For a spanning twist set \(S\), uniform defects \(d_k\le\delta\) (\(k\in S\)) imply \(p_{\mathrm{flux}}\le K_S\delta\) with sharp \(K_S\in\{3/2,5/4,1,7/8\}\); \(K_S=\infty\) for non-spanning \(S\). Hence \(q\le K_S\delta/(1-K_S\delta)\) and
\[
2\log(1+q)\le -2\log(1-K_S\delta). \tag{1.1}
\]

## 2. Four-torus sector-split criterion

Adopt the four transverse tori \(T_i(\ell_0)\), \(i=0,1,2,3\), with shapes cubic, \(S_2\), \(S_2\), cubic and weights \(w=(8,4,2,1)\), \(\sum_iw_i=15\). At time depth \(n=\ell_0/a_N\), write \(Z_i(n)=1+\theta_i(n)\) for the total trace, \(Z_{0,i}(n)=1+z_i(n)\) for the neutral trace, \(\varphi_i(n)=Z_i(n)-Z_{0,i}(n)\), \(q_i(n)=\varphi_i(n)/(1+z_i(n))\), so \(Z_i(n)=(1+z_i(n))(1+q_i(n))\) and \(p_{\mathrm{flux},i}(n)=q_i(n)/(1+q_i(n))\). Put
\[
b_i:=2\log(1+\theta_i(n))-\log(1+\theta_i(2n)),\qquad
b_{i,0}:=2\log(1+z_i(n))-\log(1+z_i(2n)).
\]
The Smith telescoping identity gives \(D_N(h;\ell_0)=\sum_iw_ib_i\), and exactly
\[
b_i=b_{i,0}+2\log(1+q_i(n))-\log(1+q_i(2n))\le b_{i,0}+2\log(1+q_i(n)). \tag{2.1}
\]

**Lemma 2.1 (neutral rank bound).** If the neutral excited trace at time \(n\) is a sum of at most \(r_i\) positive modes, \(z_i(n)=\sum_{j=1}^{r_i}a_j\), \(a_j\ge0\), then \(z_i(2n)=\sum_ja_j^2\ge z_i(n)^2/r_i\), and for \(z_i(n)\le z_i\),
\[
b_{i,0}\le 2\log(1+z_i)-\log\!\Bigl(1+\frac{z_i^2}{r_i}\Bigr), \tag{2.2}
\]
with the last term omitted for \(r_i=\infty\). Equality in both inequalities is attained by a diagonal neutral block with \(r_i\) equal eigenvalues \(a_j=(z_i/r_i)^{1/n}\).

**Theorem 2.2 (joint sector-split criterion; exact finite-\(N\) algebra).** If on each torus \(i\), \(z_i(n)\le z_i\), the neutral excited trace has at most \(r_i\) nonzero modes, and \(d_{i,k}(n)\le\delta_i\) on a spanning package with sharp constant \(K_i\) (\(K_i\delta_i<1\)), then \(D_N(h;\ell_0)\le2/137\) - hence the FVC twist alternative holds - whenever
\[
\sum_{i=0}^3w_i\Bigl[2\log(1+z_i)-\log\!\Bigl(1+\frac{z_i^2}{r_i}\Bigr)-2\log(1-K_i\delta_i)\Bigr]\le\frac{2}{137}. \tag{2.3}
\]
Equivalently, in product form,
\[
\prod_{i=0}^3\Bigl[(1-K_i\delta_i)^2\Bigl(1+\frac{z_i^2}{r_i}\Bigr)\Bigr]^{w_i}
\ge \frac{\prod_{i=0}^3(1+z_i)^{2w_i}}{(1+\eta_*)^{30}},
\qquad 1+\eta_*:=e^{1/2055}. \tag{2.4}
\]
*Proof.* By (2.1), (1.1), and (2.2), \(b_i\le 2\log(1+z_i)-\log(1+z_i^2/r_i)-2\log(1-K_i\delta_i)\). Summing with weights \(w_i\) and using (2.3) gives \(\sum_iw_ib_i\le2/137\). Exponentiating (2.3), using \(\sum_iw_i=15\) and \(2/137=30/2055=30\log(1+\eta_*)\), yields (2.4). \(\square\)

**Corollary 2.3 (uniform trace and rank cap).** Set \(z_i=z\), \(r_i=r\), \(\delta_i=\delta\). Then (2.3) is equivalent to
\[
\prod_{i=0}^3(1-K_i\delta)^{w_i}\ \ge\ R^{15},
\qquad R:=\frac{1+z}{(1+\eta_*)\sqrt{1+z^2/r}},
\tag{2.5}
\]
with the square-root factor equal to \(1\) for \(r=\infty\). For uniform \(K_i=K\),
\[
0\le\delta\le\frac{1-R}{K}. \tag{2.6}
\]
For a general profile \(K=(K_0,K_1,K_2,K_3)\), the left side of (2.5) is strictly decreasing in \(\delta\in[0,1/\max_iK_i)\), so there is a unique root \(\delta^*(K;z,r)\), equal to \(0\) iff \(R=1\), and the admissible region is \(0\le\delta\le\delta^*(K;z,r)\).

## 3. Closed-form specializations

- **Zero neutral trace, no rank cap \((z=0,r=\infty)\).** \(R=e^{-1/2055}\) and (2.5) becomes \(\prod_i(1-K_i\delta)^{w_i}=e^{-1/137}\). For uniform \(K\), \(\delta=(1-e^{-1/2055})/K\). At \(K=7/8,1,5/4,3/2\) these are \(5.559995720313919\times10^{-4}\), \(4.864996255274679\times10^{-4}\), \(3.891997004219743\times10^{-4}\), \(3.243330836849786\times10^{-4}\).
- **Exact-log maximin trace point \((z=\eta_*,r=\infty)\).** \(R=1\), so \(\delta^*=0\): the trace bound \(\eta_*=e^{1/2055}-1\) saturates the weighted budget with zero twist allowance.
- **Rank-\(r\) purity at \(z=\eta_*\).** \(R=1/\sqrt{1+\eta_*^2/r}\). For \(K=7/8\),
  \[
  \delta_1=\frac87\Bigl(1-\frac1{\sqrt{1+\eta_*^2}}\Bigr)=1.353784588595815\times10^{-7},
  \]
  and \(r=2,3,5,10,50,1000\) give \(6.7689235443\times10^{-8}\), \(4.5126158299\times10^{-8}\), \(2.7075695621\times10^{-8}\), \(1.3537848051\times10^{-8}\), \(2.7075696487\times10^{-9}\), \(1.3537848289\times10^{-10}\).
- **Calibrated trace point \(z=1/2055\), no rank cap, all-seven \(K=7/8\) (new closed form).**
  \[
  \delta_{\mathrm{all7}}(1/2055,\infty)
  =\frac87\Bigl[1-\Bigl(1+\frac1{2055}\Bigr)e^{-1/2055}\Bigr]
  =1.352687296345081\times10^{-7}>0. \tag{3.1}
  \]
  Thus the modest neutral trace bound \(z=1/2055\) leaves a strictly positive all-seven twist allowance even without rank control.

## 4. Maximal admissible neutral trace under rank purity

**Theorem 4.1.** With zero twist defect (\(\delta=0\)) and uniform neutral rank cap \(r\in[1,\infty]\), (2.3) holds iff \((1+z)^2\le(1+\eta_*)^2(1+z^2/r)\). The maximal admissible uniform trace bound is
\[
z_{\max}(r)=
\begin{cases}
\eta_*=e^{1/2055}-1, & r=\infty,\\[1mm]
\dfrac{r\bigl[A\sqrt{1-(A^2-1)/r}-1\bigr]}{r-A^2}, & 1\le r<\infty,
\end{cases}
\qquad A:=e^{1/2055}=1+\eta_*.
\tag{4.1}
\]
For \(r=1\), with \(B=A^2-1=2\eta_*+\eta_*^2\), this simplifies to \(z_{\max}(1)=B/(1+\sqrt{1-B^2})\). For every finite \(r\ge1\), \(z_{\max}(r)>\eta_*\) strictly, and \(z_{\max}(r)\downarrow\eta_*\) as \(r\to\infty\).

*Proof.* At \(\delta=0\), (2.5) is \(R\le1\), i.e. \(1+z\le A\sqrt{1+z^2/r}\). The left ratio is strictly increasing on \([0,1)\) for \(r\ge1\) (derivative numerator \(1-z/r>0\)), so equality gives the unique maximum. Solving the quadratic \((r-A^2)z^2+2rz+r(1-A^2)=0\) gives (4.1). At \(z=\eta_*\), \(R=1/\sqrt{1+\eta_*^2/r}<1\) for finite \(r\), so the root is strictly larger; as \(r\to\infty\) it tends to \(\eta_*\). \(\square\)

Certified values (decimal midpoints of exact rational sign brackets; see §6):

| \(r\) | \(z_{\max}(r)\) | \(z_{\max}(r)-\eta_*\) |
|---:|---:|---:|
| 1 | \(4.868549941854842\times10^{-4}\) | \(1.185715707\times10^{-7}\) |
| 2 | \(4.867956939604478\times10^{-4}\) | \(5.927134564\times10^{-8}\) |
| 3 | \(4.867759336377135\times10^{-4}\) | \(3.949102291\times10^{-8}\) |
| 5 | \(4.867601276892205\times10^{-4}\) | \(2.368507440\times10^{-8}\) |
| 10 | \(4.867482745748446\times10^{-4}\) | \(1.183196004\times10^{-8}\) |
| 50 | \(4.867387929144730\times10^{-4}\) | \(2.370299672\times10^{-9}\) |
| 1000 | \(4.867365411286878\times10^{-4}\) | \(1.185138872\times10^{-9}\) |
| \(\infty\) | \(4.867364226148006\times10^{-4}\) | \(0\) |

Neutral rank purity therefore enlarges the maximal admissible neutral trace itself: rank-one purity improves \(\eta_*\) by \(2.436\times10^{-4}\) relative, with the exact closed form \(B/(1+\sqrt{1-B^2})\).

## 5. Certified twist-defect frontier

For a total constraint \(M=\sum_im_i\) on the number of individual twist measurements over the four tori, the per-torus optimal package constant is \(k(m)=3/2\) for \(m=3\), \(k(m)=1\) for \(4\le m\le6\), and \(k(m)=7/8\) for \(m=7\); \(m\le2\) is blind. Exhaustive enumeration of all \(3^4=81\) profiles \(K\in\{3/2,1,7/8\}^4\), with minimal cost \(m_{\min}(3/2)=3\), \(m_{\min}(1)=4\), \(m_{\min}(7/8)=7\), selects the following optimal profiles for \(M=12,\ldots,28\):

| \(M\) | minimal \(m^*\) | \(K^*(M)\) |
|---:|---|---|
| 12 | (3,3,3,3) | (3/2,3/2,3/2,3/2) |
| 13 | (4,3,3,3) | (1,3/2,3/2,3/2) |
| 14 | (4,4,3,3) | (1,1,3/2,3/2) |
| 15 | (4,4,4,3) | (1,1,1,3/2) |
| 16,17 | (4,4,4,4) | (1,1,1,1) |
| 18 | (7,4,4,3) | (7/8,1,1,3/2) |
| 19,20,21 | (7,4,4,4) | (7/8,1,1,1) |
| 22,23,24 | (7,7,4,4) | (7/8,7/8,1,1) |
| 25,26,27 | (7,7,7,4) | (7/8,7/8,7/8,1) |
| 28 | (7,7,7,7) | (7/8,7/8,7/8,7/8) |

The joint frontier \(\delta^*(M;z,r)\) is the unique root of (2.5) at \(K=K^*(M)\). Every entry below is the midpoint of an exact rational bracket of width \(<10^{-25}\), with exact sign certification \(H(\delta_{\mathrm{lo}})<0<H(\delta_{\mathrm{hi}})\) where
\[
H(\delta;z,r,K):=30\log(1+z)-15\log\!\Bigl(1+\frac{z^2}{r}\Bigr)+2\sum_iw_i\bigl(-\log(1-K_i\delta)\bigr)-\frac{2}{137}.
\]

| \(M\) | \(z=1/2055, r=\infty\) | \(z=c, r=\infty\) | \(z=\eta_*, r=1\) | \(z=0, r=\infty\) |
|---:|---:|---:|---:|---:|
| 12 | 7.89067589534631e-8 | 2.42992466792525e-4 | 7.89707676680892e-8 | 3.243330836849786e-4 |
| 13 | 9.59676795759467e-8 | 2.95529174605740e-4 | 9.60455280122771e-8 | 3.944552289711589e-4 |
| 14 | 1.07600125635126e-7 | 3.31351366698113e-4 | 1.07687410245638e-7 | 4.422688284023717e-4 |
| 15 | 1.14542069349824e-7 | 3.52730063262413e-4 | 1.14634985225734e-7 | 4.708044197963663e-4 |
| 16,17 | 1.18360138430195e-7 | 3.64488700188787e-4 | 1.18456151502134e-7 | 4.864996255274679e-4 |
| 18 | 1.22441522328749e-7 | 3.77055518528096e-4 | 1.22540846195972e-7 | 5.032723430857443e-4 |
| 19,20,21 | 1.26814433998847e-7 | 3.90523289502674e-4 | 1.26917305147299e-7 | 5.212490324594551e-4 |
| 22,23,24 | 1.31511264898417e-7 | 4.04987216768413e-4 | 1.31617946089422e-7 | 5.405547334339237e-4 |
| 25,26,27 | 1.33992609533736e-7 | 4.12628623460044e-4 | 1.34101303577425e-7 | 5.507541260351218e-4 |
| 28 | 1.35268729634508e-7 | 4.16558514501471e-4 | 1.35378458859582e-7 | 5.559995720313919e-4 |

Here \(c=1/8192\). Three consequences:

1. **Rank-one purity at the exact maximin trace point beats unbounded rank at the calibrated trace point.** For every breakpoint profile, \(\delta^*(M;\eta_*,1)>\delta^*(M;1/2055,\infty)\). Certified lower bounds on the difference are \(6.400871\times10^{-11}\) (M=12), \(7.784844\times10^{-11}\) (13), \(8.728461\times10^{-11}\) (14), \(9.291588\times10^{-11}\) (15), \(9.601307\times10^{-11}\) (16), \(9.932387\times10^{-11}\) (18), \(1.028711\times10^{-10}\) (19), \(1.066812\times10^{-10}\) (22), \(1.086940\times10^{-10}\) (25), \(1.097292\times10^{-10}\) (28).
2. **Principal neutral trace bound \(z=c\).** At \(z=c\), neutral trace consumes \(30\log(1+c)\approx0.003662\) of the total budget \(2/137\approx0.014599\), reducing every frontier allowance to \(2.43\times10^{-4}\)-\(4.17\times10^{-4}\).
3. **Interpolation point \(z=1/2055\).** At this neutral trace without rank control, the allowance ranges from \(7.89\times10^{-8}\) to \(1.35\times10^{-7}\), with the exact all-seven closed form (3.1). This is distinct from setting the neutral trace to zero and using \(1/2055\) only as a log trace-budget target.

## 6. Sharpness witnesses and certified verification

**Boundary and above-boundary witnesses (positive centre-graded transfer class only).** For a profile \(K=(K_i)\), uniform \(z,r\), and certified root bracket \([\delta_{\mathrm{lo}},\delta_{\mathrm{hi}}]\):
- On each torus use the sharp LP primal vertex for \(K_i\): for \(K=3/2\), \(p_e=\delta/2\) on sectors \(e=1,2,4\); for \(K=5/4\), \(p_1=p_2=p_3=\delta/4\), \(p_4=\delta/2\); for \(K=1\), \(p_3=p_4=\delta/2\); for \(K=7/8\), \(p_e=\delta/8\) for all \(e=1,\ldots,7\). Then \(p_0=1-K_i\delta\), \(p_{\mathrm{flux}}=K_i\delta\), and active defect coordinates equal \(\delta\). The symmetric group-circulant kernel \(\kappa(g)=\frac1{8p_0}(p_0+\sum_{e\ne0}p_e\chi_e(g))\) is strictly positive with minimum entry \((1-2K_i\delta)/(8p_0)>0\) (numerically \(\ge0.1249\)).
- On each torus use the diagonal neutral block with \(r\) equal eigenvalues \((z/r)^{1/n}\); it is positive reflection-positive with \(z_i(n)=z\) and \(z_i(2n)=z^2/r\).
- At \(\delta=\delta_{\mathrm{hi}}\), exact rational sign evaluation gives \(H(\delta_{\mathrm{hi}})>0\): the weighted slack strictly exceeds \(2/137\), so no trace bounds certifying these data can satisfy the FVC budget. At \(\delta=\delta_{\mathrm{lo}}\), \(H(\delta_{\mathrm{lo}})<0\). This proves sharpness of the root in the positive centre-graded class, not for actual 4D SU(2) Wilson transfer matrices.

**Exact arithmetic verification.** A self-contained deterministic pure-stdlib Python script (exact `fractions.Fraction` log series with explicit geometric tails, 100-digit `decimal` only to locate root centres, then exact rational sign certification) runs 141 checks with 0 failures. It certifies: all constants and quoted digits; the product-form and closed-form identities; the rank-\(r\) allowances at \(z=\eta_*\); the maximal trace values \(z_{\max}(r)\); the zero-neutral frontier; all 30 new frontier roots at each of three new \((z,r)\) regimes; the closed form (3.1); the 10 strict rank-purity dominance gaps; exhaustive 81-profile optimality for every \(M\); primal vertices, positive kernels and strict sign change of all 40 frontier brackets; and negative/corruption controls (tampered \(\delta\), wrong \(K\), excess \(z\), dropped rank purity, exact \(H_0(\eta_*)=0\)).

## 7. Scope and labels

- **PROVED (finite-\(N\) exact algebra):** Theorem 2.2, Corollary 2.3, closed-form specializations (3.1), Theorem 4.1, product-form identities.
- **PROVED (certified exact computation):** all rational brackets and sign certificates for the frontier table, exhaustive profile optimality, and maximal-trace constants; displayed decimal midpoints are numerical display only.
- **COUNTEREXAMPLE / sharp witnesses (positive centre-graded transfer class only, not actual Wilson):** boundary/above-boundary group-circulant kernels and rank-\(r\) diagonal neutral blocks.
- **OPEN:** actual 4D SU(2) Wilson principal-box values \(z_{i,N},r_{i,k,N},E_{e,0}\), sector-resolved convergence \((P_{\rm sec})\), \((B_{\rm tun})\), FVC inputs, Smith \(E\), mass gap, Clay problem. Consumer use of Theorem 2.2 requires uniform-in-\(N\) actual-Wilson bounds on the neutral traces/ranks and spanning twist defects at one fixed principal box along \(\beta_N\to\infty\), or an equivalent sector-resolved convergence datum.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
