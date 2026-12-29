# Consumer theorem cards for flux/twist sector data and scope audit (v3)

**Public candidate - principal theme.** This note packages consumer-ready theorem cards for E, the mass gap, and H2 from finite-volume flux/twist sector algebra, with exact constants, named missing actual-Wilson inputs, and a scope/erratum audit of the post-snapshot finite-volume results. All finite-volume algebra is exact; all consumer implications are conditional on the named actual 4D SU(2) Wilson dynamical inputs. No actual principal-box value, sector gap, twisted ratio, sector-resolved convergence, FVC input, or mass-gap theorem is proved; those remain open. The accompanying pure-stdlib exact-arithmetic audit passes 133 checks with 0 failures.

## 1. Exact finite-volume dictionary

On a rectangular spatial 3-torus at finite \(N,\beta>0\) and Euclidean time depth \(T\), let \(R\) be the normalized positive reflection-positive Wilson transfer operator, \(C_k\) (\(k\in\mathbb Z_2^3\setminus\{0\}\)) the commuting centre twists, and
\[
Z_e=\operatorname{Tr}(\Pi_e R^T),\quad Z=\sum_e Z_e,\quad p_e=\frac{Z_e}{Z},\quad
z=Z_0-1,\quad p_{\rm flux}=1-p_0,
\]
\[
r_k=\frac{\operatorname{Tr}(C_kR^T)}{Z},\quad d_k=1-r_k,\quad X=\log Z.
\]
Then exactly
\[
p_e=\frac18\sum_k\chi_e(k)r_k,\qquad p_{\rm flux}=\frac18\sum_{k\ne0}d_k=\frac{q}{1+q},\qquad
X=\log\frac{1+z}{1-p_{\rm flux}},
\]
with \(q=p_{\rm flux}/(1-p_{\rm flux})\). For a spanning twist set \(S\subseteq\mathbb Z_2^3\setminus\{0\}\), define the 64-vertex fractional Fano cover polytope
\[
W_S=\Bigl\{w\ge0\text{ on }S:\ 2\sum_{k\in S:\,k\cdot e=1}w_k\ge1\ \ \forall e\ne0\Bigr\},\qquad
\tau_S(\varepsilon)=\min_{w\in W_S}\sum_{k\in S}w_k\varepsilon_k .
\]
The polytope has exactly 64 vertices in four orbits: one uniform all-seven vector \((1/8,\dots,1/8)\) (weight sum \(7/8\)); seven four-caps \((1/4)\) (sum \(1\)); 28 line-plus-point vectors \((1/4\) on a line, \(1/2\) at a point; sum \(5/4\)); and 28 basis vectors \((1/2\) on three independent twists; sum \(3/2\)). For uniform defects \(\varepsilon_k=\varepsilon\), \(\tau_S=K_S\varepsilon\) with \(K_S\in\{3/2,5/4,1,7/8\}\) on the 92 spanning subsets and \(K_S=\infty\) on the 35 blind subsets (blind iff \(\operatorname{rank}_{\mathbb F_2}S<3\)). Shape slices: on cubic boxes the five bounded \(S_3\)-orbit unions have constants \(3/2,1,1,5/4,7/8\) and two are blind; on rectangular \(S_2\) boxes the 20 bounded orbit unions distribute as \(3/2:4\), \(5/4:4\), \(1:11\), \(7/8:1\), with 11 blind.

## 2. Consumer theorem cards (v3)

### Card E-1M - multi-defect, interval-robust single-box criterion

**Input.** Certified bounds \(z\le z_{\rm hi}\) and \(r_k\ge r_k^{\rm lo}\) for \(k\in S\), with \(\varepsilon_k=1-r_k^{\rm lo}\), and a threshold \(x>0\), \(\delta(x)=e^x-1\).

**Conclusion.** If \(S\) spans and either some cover \(w\in W_S\) satisfies \(\sum_k w_k\varepsilon_k\le(\delta(x)-z_{\rm hi})/(1+\delta(x))\), or in the uniform slice \(\varepsilon_k\le(\delta(x)-z_{\rm hi})/(K_S(1+\delta(x)))\), then \(X\le x\). Equivalently, for certified interval data the sharp data-box supremum is
\[
\sup X=\log\frac{1+z_{\rm hi}}{1-\tau_S(\varepsilon)},\qquad
X\le x\Longleftrightarrow z_{\rm hi}+(1+\delta(x))\tau_S(\varepsilon)\le\delta(x).
\]
The criterion is exact in the positive centre-graded finite-N transfer class; the minimizing cover vertex is the consumer certificate. Sharpness kernels are positive centre-graded group-circulant kernels, not actual Wilson transfer matrices. For non-spanning \(S\), \(\sup X=+\infty\).

**Uniform thresholds at \(z_{\rm hi}=0\)** (\(r_S=1-(e^x-1)/(K_Se^x)\)):

| \(x\) | \(\delta(x)\) | \(r_{3/2}\) | \(r_{5/4}\) | \(r_1\) | \(r_{7/8}\) | \(r_{\min}\) |
|---:|---:|---:|---:|---:|---:|---:|
| \(c=1/8192\) | \(1.2207776338\times10^{-4}\) | 0.999918624759 | 0.999902349710 | 0.999877937138 | 0.999860499586 | 0.999755874276 |
| \(1/2055\) | \(4.8673642261\times10^{-4}\) | 0.999675666916 | 0.999610800300 | 0.999513500374 | 0.999444000428 | - |
| \(x_*=2.7115718183\times10^{-3}\) | \(2.7152514543\times10^{-3}\) | 0.998194734115 | 0.997833680938 | 0.997292101172 | 0.996905258482 | 0.994584202344 |

Minimal sufficient sets: a generic box needs any basis of three twists (\(K=3/2\)); a cubic box needs one axial symmetry class (all three axial twists equal, \(K=3/2\)); an \(S_2\) box needs one of the four size-3 saturated class unions (\(K=3/2\)). A single axial twist on \(S_2\) or generic boxes is blind. Non-uniform data strictly beat the uniform rule: with one loose bound \(10^{-2}\) and six tight bounds \(10^{-5}\), \(\tau_S(\varepsilon)=10^{-5}\) versus the all-seven uniform value \(8.75\times10^{-3}\), a factor \(875\).

**Missing dynamical input.** Actual Wilson certified bounds \(z_N\le z_{\rm hi}\), \(r_{k,N}\ge r_k^{\rm lo}\) on a spanning witness set (or cubic axial class) on the witnessing box.

### Card E-2M - calibrated single-box data to Smith \(E\)

**Named actual-Wilson inputs.** (i) The witness box satisfies Card E-1M at some \(x\in\{c,x_*\}\) or the four-torus multi-defect budget below; (ii) quantifier/trajectory alignment to the fixed physical side (moving-box statements need the moving-box quantifier); (iii) for the continuum reading, sector-resolved convergence plus the trajectory match. All remain open for actual Wilson.

**Route A (\(x_*\) card).** If \(X_{\rm box}\le x_*\), the universal MAC(2) transfer bound gives \(D\le\Phi_*(x_*)=2/137\), aligned with the exact single-cubic equivalence grain \(E\Leftrightarrow(B_*(x))\) for \(x\in[\delta_{10}^{\max},x_*]\), where \(\delta_{10}^{\max}=9.8926626483\times10^{-4}\). This is a sufficient single-box Wall-I criterion, not a principal-box \(X\le c\) statement: e.g. a basis with \(z=0\), \(r_k\ge0.9999\) has \(X_{\max}=1.500113\times10^{-4}\), passing \(x_*\) while failing \(c\).

**Route B (principal \(c\) card).** \(X_{\rm box}\le c\) gives \(D\le\Phi_*(c)=2.7942523523\times10^{-5}<2/137\) (or the weaker \(\Phi_{\rm vol}(c)=2.3014909717\times10^{-4}<2/137\)); with the moving-box ascent \(t_1/t_0\ge R_*=5.1707905627\) (\(\ell_0/t_0\ge10.3415811\)); \(R_*=\) exact root expression from \(x_*\), integer 6 works and 5 fails.

**Route C (four-torus multi-defect FVC).** On tori \(T_0\) (cubic, weight 8), \(T_1,T_2\) (\(S_2\), weights 4, 2), \(T_3\) (cubic, weight 1), with per-torus neutral bounds \(A_i\) and spanning defect bounds \(\varepsilon_i\),
\[
R_i=\log\frac{1+A_i}{1-\tau_{S_i}(\varepsilon_i)},\qquad
\sum_{i=0}^3 2w_iR_i\le\frac{2}{137}\Longrightarrow E
\]
with the other Smith quantifiers. Exact specialisations: \(R_i\le c\) gives \(30c=15/4096=0.003662109375<2/137\), ratio \(30c/D_*=4110/16384=0.2508544922\), slack \(0.01093643\); \(R_i\le1/2055\) gives \(30/2055=2/137\) exactly (\(X_i\le\eta_*=e^{1/2055}-1=4.8673642261\times10^{-4}\)); linear allocation \(R_i=e^{1/(548w_i)}-1\) gives \((2.28128207\times10^{-4},4.56308457\times10^{-4},9.12825131\times10^{-4},1.82648351\times10^{-3})\) and saturates the budget. At \(x=1/2055\) with \(z_i=0\), the shape-adapted \(K=3/2\) threshold is \(0.999675666916\) on every torus. Per-torus defects \(D_*/w_i\) must not be inserted; allocate in \(x_i\) or \(\log(1+q_i^*)\).

**Refinement - neutral purity.** If the neutral excited trace at time \(n\) has at most \(r\) nonzero modes, Cauchy-Schwarz gives \(z(2n)\ge z(n)^2/r\), so \(b_0=2\log(1+z(n))-\log(1+z(2n))\le f_r(z)=2\log(1+z)-\log(1+z^2/r)\). At \(z=\eta_*\) with all-seven \(K=7/8\), the old trace envelope leaves zero twist allowance, while rank-\(r\) purity frees exactly
\[
\delta_r=\frac87\left(1-\frac{1}{\sqrt{1+\eta_*^2/r}}\right),\qquad
\delta_1=1.3537845886\times10^{-7},\ \delta_2=6.768924\times10^{-8},\ \delta_3=4.512616\times10^{-8}.
\]
This is a conditional rank-input refinement, not an actual-Wilson bound.

**Sharpened input from full-time twist identifiability.** All-time all-seven twisted ratios determine every flux-sector ground gap and multiplicity via \(E_{e,0}=\lim_{T\to\infty}-(1/T)\log(p_e(T)/p_0(T))\). They are completely blind to a trivial-centre spectator block \(R\mapsto R\otimes S\): all \(r_k(T)\) stay fixed while \(X_T\) shifts by \(\log\operatorname{Tr}(S^T)\). Twists alone give only the sharp lower bound \(X_T\ge-\log p_0(T)\), no finite upper bound at any fixed \(T\) without a neutral-rank cap, and no positive lower bound on the total spectral gap. Hence every route to \(X_T\le c\) needs an independent neutral-sector input.

**Consistency check.** Smith \(E\) forces only the necessary twist bound \(r\ge r_E=\sqrt{2e^{-1/548}-1}=0.9981751815\), which is \(0.0016853\) below the all-seven sufficient threshold \(r_{\rm all}(c)=0.9998604996\). Sufficient single-box thresholds and necessary per-torus FVC bounds are different logical types.

### Card MG - mass gap (conditional only)

**Input.** Existence/OS interface \((I)\): a nontrivial continuum limit along the chosen tuning with the Def.-44/OS axioms. No finite-box estimate supplies \((I)\).

**Routes.** (1) From Card E-2M Route A, B, or C: \(E\) gives via Smith Lemma 10.75 a uniform dyadic gap, with \(C_*=1708/25\), \(q=C_*\delta_0\le3416/3425=0.997372262<1\), \(\log(1/q)\approx0.002631\), \(\operatorname{gap}(H_{T^{(j)}})\ge\ell_0^{-1}\log(1/q)>0\), plus the thermal bound, and Hypothesis 10.16/Smith Theorem 10.18 gives the gap. The \(x_*\) card lowers the single-box trace requirement by a factor \(22.2\). (2) From the moving-box trace bound along a tuning: lattice transfer gap \(\ge T_0^{-1}\log(63/32)\approx0.677399T_0^{-1}\), passed to every Def.-44/OS limit under the stated \((W)/(W_{\rm lim})\) and \((I)\). (3) Block-averaging route independent of \(E\): \((H1)\) (quoted Cor. 166) plus \((H2)_{\rm diag}\) with uniform \(C_A<\infty\), \(\Gamma<\infty\) gives \(\mathrm{BP}\) with \(\varpi=\min(1/2,1/C_A)/\Gamma\), hence \(\mathrm{BP}_{\rm loc}\) and gap \(m_*^{\rm imp}=\varpi/(16e^2\ell)\), conditional on a separate diagonal Def.-44 limit, nontriviality, and observable AC regularity. All dynamical inputs remain open; no unconditional mass-gap claim.

### Card H2 - block-averaging \((H2)_{\rm diag}\)

**Exact target.** For all \(k\ge12\), \(0\le\beta_k\le k+2\), diagonal even \(L_{0,k}\) in the Cor.-166 range, the straight-path dyadic tower (including intermediate non-Wilson laws) satisfies the split inequality \(S(n_j,n_{j-1};C_{A,j},C_{B,j})\) for every \(j\), with \(C_{A,j}\le C_A<\infty\) and \(\prod C_{B,i}\le\Gamma<\infty\).

**What single-box flux/twist data supply.** None: the split inequality is a cross-scale conditional-variance/energy comparison on the cube-resampling chain on \(\Lambda_L^4\), \(L\ge2n+4\); the cube chain does not commute with the time transfer \(R_{N,s}\). Separations: the pure-link flat-refinement model has \((H2)\) with \(C_A=C_B=\Gamma=1\) and \(\mathrm{BP}_{\rm loc}(n_k,1)\), yet every compatible box has \(X=3\log2=2.07944>c,x_*\) and \(D=45\log2=31.19>2/137\); the rank-one i.i.d. time-slice massless scalar has \(X_T=0\) for every \(T\) yet \(\mathrm{BP}_{\rm loc}\) fails for every fixed \(n\ge2,\varpi>0\) on large \(L\). Missing: \((H2)_{\rm diag}\) for all intermediate laws with uniform constants, plus diagonal Def.-44 existence/nontriviality/AC regularity.

## 3. Scope and erratum audit (v3)

1. **Time-depth factor in the rank-\(d\) single-snapshot interval.** One post-snapshot report stated the attainable gap interval at general time \(T\) as \([-\log Z_e,-\log(Z_e/d)]\). The proof itself gives \((Z_e/d)^{1/T}\le\mu_{\max}\le Z_e^{1/T}\); the correct interval is
   \[
   I_d(Z_e)=\frac1T\bigl[-\log Z_e,\ -\log(Z_e/d)\bigr].
   \]
   Counterexample to the printed form: \(T=2\), \(\mu=1/2\), \(d=1\), \(Z_e=1/4\) gives true gap \(\log2\approx0.693\), while the printed interval is the point \(\log4\approx1.386\). The reversal criterion \(d>a/b\) and the phase table \(d=1,2,3,4\mapsto1,2,3,6\) are independent of \(T\) and remain correct, as do all uses at \(T=1\).
2. **Notation collision in the FVC allocation roots.** The uniform root \(\delta(K)=c_0/K\), \(c_0=1-e^{-1/2055}\), was written with \(\delta_5=c_0\) in one summary and \(\delta_5=(4/5)c_0\) in the constants/proof section. The exact value \((4/5)c_0=3.8919970042\times10^{-4}\) is the \(K=5/4\) root; the \(M=5\) uniform measurement budget has root \(c_0\). Consumer tables use the unambiguous \(K\)-indexed form \(\delta(K)=c_0/K\).
3. **Conditional label on the strict-margin cubic reduction.** The exact strict-margin reduction at \(q=2^{34}/63^8\) (constants \(q=6.9230179388\times10^{-5}\), \(\delta_q=6.9232575852\times10^{-5}\), \(\rho_0=0.4328813542\), \(L_0=0.5671867453\), \(P_q=6.9227783034\times10^{-5}\), and the \(q\)-level ladder) depends on a quoted fixed-box contraction inequality inherited from the prior wave. The report discloses this ("modulo the quoted inequality"); for consumer use it is conditional on that inequality, and the actual principal-box values remain open. A later in-progress proof lane proposes to derive the contraction inequality unconditionally; no accepted report was available at this audit snapshot.
4. **Confirmed clean.** The scaled positive-kernel sharpness construction uses trace \((1+A)/(1-\tau)=e^x\) at equality, not naive tensoring; the all-time semigroup constants \(K_1=1.4999389669\), \(K_{12}=0.9924801946\), \(K_{13}=0.9999966090\), \(K_{23}=1.2499633801\) and their strict inequalities are exact; the rank-2 switching witness margins \(1/500,7/500000,29/3125000\) and minimum kernel entry \(233/4000\) are exact; the spectator lower bound \(X_T\ge-\log p_0(T)\) and the rational spectator family are exact. All tested reports and claims keep actual-Wilson quantitative targets open in their operative scope statements.

## 4. One-stop constants

\(c=1/8192=1.220703125\times10^{-4}\); \(\delta=e^c-1=1.220777633837710765\times10^{-4}\); \(L=\log(1/\delta)=9.010852311502157\); \(L+\log2=9.7039994921\); \(L+\log3=10.1094646002\); \(P=\delta/(1+\delta)=1.2206286222\times10^{-4}\); \(x_*=2.711571818314235\times10^{-3}\); \(\delta_*=2.71525145429125\times10^{-3}\); \(\Phi_*(c)=2.7942523523\times10^{-5}\); \(\Phi_{\rm vol}(c)=2.3014909717\times10^{-4}\); \(\Phi_*(x_*)=2/137\); \(x_{\rm crit}(\Phi_{\rm vol})=9.5442790266\times10^{-4}\); \(D_*=2/137=0.0145985401459854\); \(\eta_*=4.867364226148006\times10^{-4}\); \(C_{\rm opt}=2054.50004055\); \(R_*=5.1707905627\); \(2R_*=10.3415811\); \(30c=15/4096=0.003662109375\); \(30c/D_*=4110/16384=0.2508544922\); \(r_{\min}(c)=0.999755874276\); \(r_c(c)=1-4P/3=0.999837249517\); \(r_E=0.9981751815\); FVC necessary \(t_i=(9.132425171\times10^{-4},1.828157642\times10^{-3},3.663036489\times10^{-3},7.353207196\times10^{-3})\), \(r_i^{\rm nec}=(0.9981751815,0.9963503568,0.9927006648,0.9854009356)\); Smith \(q=3416/3425=0.997372262\), \(\log(1/q)\approx0.002631\); \(\log(63/32)\approx0.677399\); H2 separators \(X=3\log2=2.07944\), \(D=45\log2=31.19\), \(X_T=0\le c\).

## 5. Reproducibility and scope

All numerical and algebraic checks are deterministic pure Python 3 stdlib (exact `Fraction` enumeration of the 64 vertices from the 14 defining inequalities; exact-arithmetic \(K_S\) over all 127 subsets; 100-digit `Decimal` for roots and constants; source-text line locks for the scope register): 133 passed, 0 failed. The full audit independently re-derives the vertex catalogue, shape tables, 875-fold gain, all three threshold rows, the new allocation/semigroup/spectator constants, the time-depth correction, and the scope verdicts. Actual 4D SU(2) Wilson values \(z_N\), \(r_{k,N}\), \(E_{e,0}\), thermal flux-vacuum ordering, sector-resolved convergence, Smith \(E\), FVC inputs, \((H2)_{\rm diag}\), the mass gap, and the continuum limit remain open; finite-N algebra, positive centre-graded kernels, and reduced-model results are not presented as actual-Wilson theorems.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
