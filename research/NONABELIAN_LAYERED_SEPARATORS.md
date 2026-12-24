# report - Certified nonabelian layered separators, optimal class-function constants, and nonabelian BP_loc

**Slot:** report (Campaign C22, Computation/Certification E2)
**Artifacts:** `REPORT.md`, `checks.py`, `checks.log` (**227 PASS / 0 FAIL**, pure Python 3 stdlib, deterministic, no file reads).
**Scope:** exact finite-group algebra, constrained pure-link layered/flat separators, and bridge-constant certificates. No 4D SU(2) Wilson estimate is closed; all separators are constrained pure-link classes, not finite-β Wilson Gibbs measures.

## 1. Main results

### Theorem A - optimal class-function layered separator (`PROVED`; `COUNTEREXAMPLE` in the constrained full-support pure-link class)

Let \(G\) be a finite group with \(|G|>1\). Define
\[
\lambda(G):=\max\Bigl\{\frac{\mathbb E_{\mathrm{Haar}}g^2}{\|g\|_\infty^2}:\ g:G\to\mathbb R\ \text{class function},\ \mathbb E g=0,\ g\not\equiv0\Bigr\}.
\]
Fix \(b=2^k\), \(n_0\ge2\), even \(L_0\ge2n_0+4\), \(M=bL_0\), \(|S|=M^2-L_0^2=(1-b^{-2})M^2\), and a mean-zero class function \(g\) with \(G_{\max}=\|g\|_\infty\). For \(0<m<1/G_{\max}\), let \(\mu\) be the 4D layered pure-link measure of report Theorem 1: independent time slices; on each slice latent \(\tau=\pm1\) uniform, line holonomies \(\sigma_y\in G\) independent with density \((1+\tau m g(h))/|G|\) on non-path lines \(y\in S\), fine links on each line Haar-conditioned on \(\prod_{\ell_y}U=\sigma_y\), all other links Haar, temporal links Haar. Let \(f(U)=\frac1{|S|}\sum_{y\in S}g(\sigma_y)\) on slice \(t=0\) and \(f_4(U)=f(U_{\upharpoonright t=0})\) for an odd time slice.

1. **(Full support and density.**) \(d\mu/dU_{\rm Haar}=\tfrac12[\prod_{y\in S}(1+mg(\sigma_y))+\prod_{y\in S}(1-mg(\sigma_y))]\), so
   \[
   (1-mG_{\max})^{|S|}\le \frac{d\mu}{dU_{\rm Haar}}\le(1+mG_{\max})^{|S|}.
   \]
2. **(Coarse `(H1)` and rank-one `E`.**) Coarse pushforward is product Haar (hence `BP(n_0,1)`); time transfer is rank one, so `E`/FVC hold exactly with \(D=0\).
3. **(Variance and cube average.**) \(\mathbb E f=0\),
   \[
   \operatorname{Var}_\mu(f)=\frac{v}{|S|}+\Bigl(1-\frac1{|S|}\Bigr)m^2v^2,\qquad v:=\mathbb E_{\rm Haar}g^2,
   \qquad E'_{n'}(f)\le\frac{16}{9}\frac{n_0}{L_0}\,v .
   \]
4. **(Sharpened split obstruction.**) Any composite split \(S(n',n_0;C_A,C_B)\) for the side-\(b\) map satisfies
   \[
   C_A\ \ge\ \frac{9}{16}\frac{L_0}{n_0}\Bigl(m^2v+\frac{v}{|S|}\Bigr)
   \ \ge\ \frac{9}{16}\,m^2\,\frac{v}{G_{\max}^2}\,\frac{L_0}{n_0}.
   \]
   Optimizing over class functions and letting \(m\uparrow1/G_{\max}\) (full support for every \(m<1/G_{\max}\)):
   \[
   \boxed{\ C_A\ \ge\ \frac{9}{16}\,\lambda(G)\,\frac{L_0}{n_0}\ }
   \]
   in the infimum over admissible full-support parameters. Along any legal dyadic tower \(L_{0,k}=2^k\) with \(\lambda(G)>0\), \(C_A\to\infty\); hence `E+FVC+(H1)+RP/rank-one ⇏ (H2)_diag` in this full-support finite-group pure-link class for every nontrivial finite \(G\).

*Exact optimization.* \(\lambda(G)=1\) iff some union of conjugacy classes of \(G\) has size \(|G|/2\) (take \(g/G_{\max}\in\{\pm1\}\) on the two halves; conversely equality forces \(g/G_{\max}\in\{\pm1\}\) a.e. with equal weights). Otherwise the maximum is attained at an extreme point of the polytope \(\{|g_c|\le1,\ \sum_C n_C g_C=0\}\), where at least \(k(G)-1\) coordinates are \(\pm1\); exhaustive exact `Fraction` enumeration gives \(\lambda(G)\) as a rational number. This strictly sharpens the character witnesses of report: e.g. \(Q_8:1/4\to1\) (factor 4), \(2T:1/4\to1\), \(A_4:1/9\to7/9\) (factor 7), \(S_4\) and \(D_8,Q_8,2T,A_4\) table entries are not optimal for the layered construction because class functions need not be characters.

### Theorem B - nonabelian `BP_loc` and flat-constraint separator (`PROVED`)

For every finite group \(G\), \(|G|>1\), the flat-constraint model of earlier working reports (Haar fine links on \(\Lambda_{bL_0}^4\) conditioned on \(c_b(U)\) flat) satisfies:
\[
(H2)\ \text{with }(C_{A,j},C_{B,j},\Gamma)=(1,1,1),\qquad BP_{\rm loc}(n_k,1)\ \text{with }\varepsilon=(n_0/L_0)^4,
\]
full `BP` and `(H1)` fail, and
\[
D=15\log\frac{N_G}{|G|},\qquad N_G=|\operatorname{Hom}(\mathbb Z^4,G)|.
\]
The nonabelian `BP_loc` step, left as `PROOF SKETCH WITH GAPS` in earlier working reports, is **PROVED** by the report Lemma D argument and independently re-certified here:

- The conjugacy class \(Z(U)=[h(c_b(U))]\in\operatorname{Hom}(\mathbb Z^4,G)/G\) of the based holonomies is gauge-invariant and measurable from the complement of every fine cube: a cube of fine side \(bn_0\) meets at most \(n_0+1\) coarse base indices per coordinate, while \(L_0\ge2n_0+4\) leaves \(L_0-(n_0+1)\ge n_0+3\) consecutive values per coordinate, supporting four coordinate loops through one common coarse basepoint outside the cube.
- On \(\mathcal V_0=\{g:\mathbb E[g\mid Z]=0\}\), every projection \(P_x\) and \(K\) preserve \(\mathcal V_0\). Every zero-mean local gauge-invariant \(f\) lies in \(\mathcal V_0\): its coarse projection is contractible (local support side \(\le L_f/2\Rightarrow\) coarse side \(\le L_0/2+1<L_0\)), and any two flat coarse connections there are related by a coarse gauge transformation lifted piecewise-constantly to block boundaries; product-Haar conditional fibres and gauge invariance give \(F_f=\mathbb E[f\mid c_b]\equiv\mathbb E f=0\). Then \(F_g=\mathbb E[g\mid c_b]\) is a function of \(Z\) by gauge invariance, so \(F_g=0\) on \(\mathcal V_0\).
- The exact split \(S(1,1)\) gives \(E'_{n_k}(g)\ge \mu(\operatorname{Var}(g\mid c_b))+E^c_{n_0}(F_g)=\|g\|_2^2\) for \(g\in\mathcal V_0\cap L^2_0\), hence \(\langle g,(I-K)g\rangle\ge(n_k/L_f)^4\|g\|_2^2\) and \(\|K^tf\|_2\le(1-(n_0/L_0)^4)^t\|f-\mu(f)\|_2\) for every local mean-zero gauge-invariant \(f\).
- Exact boundary witness: for the trivial-orbit indicator \(\varphi=\mathbf1\{[h]=[e]\}\), \(\operatorname{Var}(\varphi)=(N_G-1)/N_G^2>0\) and \(E_n(\varphi)=0\), so full `BP(n_k,\varpi)` fails for every \(\varpi>0\).

### Theorem C - exact nonabelian defect table and rational threshold certificate (`PROVED` exhaustive enumeration)

For every listed group, \(N_G\) is computed by the exact centralizer recursion \(n_d(G)=\sum_{[g]}|[g]|\,n_{d-1}(C_G(g))\), cross-checked against brute-force commuting 4-tuples for \(|G|\le27\). The defect comparison \(D>2/137\) is certified by the exact rational inequality
\[
D>2/137 \iff (N_G/|G|)^{2055}>e^2,
\]
checked against a rational upper bound \(E^2_{\rm up}\) (80-term series plus rigorous geometric tail; \(7389/1000<E^2_{\rm up}<7390/1000\)). The universal lower bound \(N_G/|G|\ge3/2\) gives the exact rational certificate \((3/2)^{2055}>E^2_{\rm up}\), proving \(D\ge15\log(3/2)>2/137\) for every finite group of order \(\ge2\).

| \(G\) | \(|G|\) | ab | \(k\) | class sizes | \(N_G\) | \(N_G/|G|\) | \(D\) (12 d.) | \(\lambda(G)\) |
|---|---:|---:|---:|---|---:|---:|---:|---:|
| \(Z_3\) | 3 | 1 | 3 | 1,1,1 | 81 | 27 | 49.437552990065 | 2/3 |
| \(Z_4\) | 4 | 1 | 4 | 1,1,1,1 | 256 | 64 | 62.383246250395 | 1 |
| \(Z_5\) | 5 | 1 | 5 | 1,1,1,1,1 | 625 | 125 | 72.424706059535 | 4/5 |
| \(Z_6\) | 6 | 1 | 6 | 1,1,1,1,1,1 | 1296 | 216 | 80.629176115262 | 1 |
| \(V_4=D_4\) | 4 | 1 | 4 | 1,1,1,1 | 256 | 64 | 62.383246250395 | 1 |
| \(S_3=D_6\) | 6 | 0 | 3 | 1,2,3 | 126 | 21 | 45.667836565851 | 1 |
| \(D_8\) | 8 | 0 | 5 | 1,2,1,2,2 | 736 | 92 | 67.826828655736 | 1 |
| \(D_{10}\) | 10 | 0 | 4 | 1,2,2,5 | 700 | 70 | 63.727428630740 | 1 |
| \(Q_8\) | 8 | 0 | 5 | 1,1,2,2,2 | 736 | 92 | 67.826828655736 | 1 |
| \(2T\subset SU(2)\) | 24 | 0 | 7 | 1,1,6,4,4,4,4 | 5856 | 244 | 82.457523379398 | 1 |
| \(S_4\) | 24 | 0 | 5 | 1,6,8,3,6 | 2016 | 84 | 66.462251982650 | 1 |
| \(A_4\) | 12 | 0 | 4 | 1,3,4,4 | 576 | 48 | 58.068015163618 | 7/9 |
| \(A_5\) | 60 | 0 | 5 | 1,20,15,12,12 | 5820 | 97 | 68.620664677551 | 8/9 |
| \(\mathrm{Heis}_3\) (order 27) | 27 | 0 | 11 | 1,1,1,3×8 | 26001 | 963 | 103.050801176972 | 26/27 |
| \(Z_7\rtimes Z_3\) | 21 | 0 | 5 | 1,3,3,7,7 | 2961 | 141 | 74.231398355673 | 20/21 |
| \(\mathrm{Dic}_3\) | 12 | 0 | 6 | 1,1,2,2,3,3 | 2016 | 168 | 76.859459691049 | 1 |
| \(S_3\times Z_2\) | 12 | 0 | 6 | 1,1,2,2,3,3 | 2016 | 168 | 76.859459691049 | 1 |
| \(S_3\times Z_3\) | 18 | 0 | 9 | 1×3,3×3,2×3 | 10206 | 567 | 95.105389555916 | 1 |
| \(Q_8\times Z_2\) | 16 | 0 | 10 | 1×4,2×6 | 11776 | 736 | 99.018451780933 | 1 |
| \(A_4\times Z_2\) | 24 | 0 | 8 | 1,1,3,3,4×4 | 9216 | 384 | 89.259638288816 | 1 |

Selected optimal-class-function witnesses (values on listed class sizes; all mean-zero and sup-normalized):
- \(Q_8\) (classes 1,1,2,2,2): \(g=(-1,-1,-1,1,1)\), \(v=1\), \(G_{\max}=1\), \(\lambda=1\). This is *not* a character but a conjugacy-class sign function; it improves the report character witness \(2\operatorname{Re}q\) with ratio \(1/4\).
- \(2T\) (1,1,6,4,4,4,4): \((-1,-1,-1,-1,1,1,1)\), \(\lambda=1\).
- \(A_4\) (1,3,4,4): \((-1,-1,1,1/3)\), \(v=7/9\), \(\lambda=7/9\).
- \(S_4\) (1,6,8,3,6): \((1,-1,1,1,-1)\), \(\lambda=1\).
- \(A_5\) (1,20,15,12,12): \((-1,1,-1,2/3,-1)\), \(\lambda=8/9\).
- \(\mathrm{Heis}_3\) (1,1,1,3×8): \((0,-1,1,-1,-1,-1,-1,1,1,1,1)\), \(\lambda=26/27\).
- \(Z_7\rtimes Z_3\) (1,3,3,7,7): \((0,-1,1,-1,1)\), \(\lambda=20/21\).
- All 15 listed groups with \(\lambda=1\) have a balanced conjugacy-class sign function; the four non-\(\lambda=1\) tested groups have the exact rational optima above.

## 2. Certified PSD/Gram and corruption checks

- **Covariance Gram PSD certificate.** For each of \(Q_8,A_4,2T,S_3,\mathrm{Heis}_3\), the exact rational hidden-line covariance matrix \(\Sigma_{yy}=v\), \(\Sigma_{yz}=m^2v^2\) (\(y\ne z\), \(S=12\), \(m=1/2\)) was factored by exact fraction LDL\(^T\); every pivot is strictly positive (`checks.log` S4), and the average variance equals \(v/S+(1-1/S)m^2v^2\) exactly. The line-covariance matrix has eigenvalues \(v\) (multiplicity \(S-1\)) and \(v+m^2v^2(S-1)>0\) (multiplicity 1).
- **Exact geometry/BP_loc certificates.** For legal samples \((L_0,n_0,b)=(8,2,2),(12,4,2),(16,4,2),(14,4,2)\), complement coordinate counts are \(\ge n_0+3\), and \(\varepsilon=(n_0/L_0)^4\) is exact rational. Holonomy boundary variances \((N_G-1)/N_G^2\) are exact for \(S_3,Q_8,A_4,2T,S_4\); single-orbit defects satisfy \((|G|)^{-2055}<e^{-2}\) by the rational \(E^2_{\rm up}\) bound, proving \(D=-15\log|G|<0\) exactly.
- **2D flat-count witnesses.** \(\operatorname{Hom}(\mathbb Z^2,G)\) by brute-force commuting pairs equals \(|G|k(G)\) for \(S_3,Q_8,A_4,2T,\mathrm{Heis}_3\) (18, 40, 48, 168, 297).
- **Corruption tests.** Deliberately corrupt inputs fail as required: non-mean-zero class function (mean \(1/4\)), constant function with variance 0, fake defect \(N_G/|G|=1\) rejected by the exact 2055-power certificate, noncommuting transpositions in \(S_3\) rejected, exponent \((n_0/L_0)^2\) rejected versus the exact fourth power, and a claimed \(\lambda>1\) rejected by the sup-norm bound \(\operatorname{Var}(g)\le\|g\|_\infty^2\).

## 3. Bridge and inherited-constant ledger

- **Improved separator threshold.** report Theorem 1 headline used \(m=1/(2G_{\max})\) and a single character, giving \(C_A\ge(9/64)(v/G_{\max}^2)L_0/n_0\). Theorem A replaces this by the sharp class-function optimum \((9/16)\lambda(G)L_0/n_0\) in the full-support infimum; for 15 of the 21 checked groups, including all major nonabelian binary/quaternion/symmetric examples \(Q_8,2T,S_4,D_8\), the constant jumps to \(9/16\), matching the compact-group scale.
- **Resolved label gap.** earlier working reports's nonabelian `BP_loc` extension is `PROVED` here via report Lemma D plus explicit geometry/gauge-lift verification; the earlier `PROOF SKETCH WITH GAPS` label is stale.
- **Inherited constant audit.** earlier working reports's SC-W optimizer uses the older `/16` Gram closure (\(K_1^*=n_0(1-a)^2/[16(1+a)]\), boundary exponent \(K_0+10K_1\) at \(a=0\)); the sharper earlier working reports `/4` closure gives \(K_1^*=n_0(1-a)^2/[4(1+a)]\) (4× threshold) and \(K=K_0+2K_1\) at \(a=0\) in the leading \(R_n\) algebra. Recompute the report/340 numerical optimizer rows against the sharper closure before export; exact checks S7 confirm both threshold ratios and the \(R_n\) algebra. The repaired FT-W* thresholds were rechecked to 70+ digits: \(30\log(1+\eta_*)=2/137\) for \(\eta_*=e^{1/2055}-1\), and the exact roots of \(g_M(x)=2/(137\cdot15)\) for \(M=1,7,\infty\) satisfy the defining equations to \(<10^{-70}\).
- **Flat family under `(H1)`.** report Theorem 2 remains exact: in the flat-constraint family, coarse `BP(n_0,\varpi_0)` for some \(\varpi_0>0\) holds iff the simultaneous-conjugacy-class holonomy label is a.s. constant, which forces \(D=15\log(|C|/|G|)\le0<2/137\). Thus no member of this flat family refutes `(H1)+(H2)+BP_loc ⇒ E`.
- **Actual 4D SU(2) Wilson.** Both wall bridges (`SC-W*` and `FT-W*`) remain open for actual finite-β Wilson; the present separators are constrained pure-link layered/flat classes and do not touch Wilson dynamics, the Clay problem, or any mass-gap claim.

## 4. Labels

- **PROVED:** Theorems A-C (class-function optimum and layered obstruction constant; nonabelian flat `BP_loc` proof; exact \(N_G\) recursion, rational \(D>2/137\) certificates, optimal \(\lambda(G)\) extreme-point enumeration); PSD Gram/LDL certificates; geometry and corruption checks.
- **COUNTEREXAMPLE (constrained pure-link classes):** `E+FVC+(H1)+RP/rank-one ⇏ (H2)_diag` for every nontrivial finite group in the full-support layered model (Theorem A); `(H2)+BP_loc ⇏ E` and `(H2)+BP_loc ⇏ BP/(H1)` for every nontrivial finite group in the flat-constraint model (Theorem B/C).
- **OPEN:** actual 4D SU(2) Wilson `SC-W*`, `FT-W*`, `E`, `(H1)`, `(H2)_diag`, `BP_loc`, mass gap; `(H1)+(H2)+BP_loc ⇒ E` in general pure-link classes (unrefuted; impossible to refute inside the flat family).

## 5. Reproducibility

Run `python3 working archive/report/checks.py` (pure Python 3 stdlib; deterministic; writes `checks.log`): **227 PASS / 0 FAIL**. The script builds 21 finite groups (abelian, dihedral, quaternion, binary tetrahedral, symmetric/alternating, Heisenberg order 27, semidirect \(Z_7\rtimes Z_3\), dicyclic, direct products), verifies associativity/inverses, enumerates conjugacy classes/centralizers, computes \(N_G\) by the class recursion and brute-force cross-checks, certifies every defect against a rational \(e^2\) upper bound, computes exact \(\lambda(G)\) and witness class functions, performs exact Fraction LDL\(^T\) covariance PSD checks, and runs the corruption suite. Public submission uses the release pipeline only; `public repository` was not edited.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
