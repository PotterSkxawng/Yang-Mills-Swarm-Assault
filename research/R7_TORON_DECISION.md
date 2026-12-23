# R7 toron near-threshold decision (K up to 23 Ritz, scaling, V_nz extension)

**Slot:** report (B1 Breach-Direct, Opening 1) · **Wave:** report · **Date:** 2026-12-23
**Work dir (all writes):** `[redacted]/yang-mills/[internal archive]`
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE` (reduced model only), `OPEN`. No breakthrough claim is made; actual 4D SU(2) Wilson remains **OPEN**.

---

## 0. Verdict at a glance

1. **Exact real-Wishart/LOE Ritz engine (`PROVED` algebra + `NUMERICAL` eigenvalues).** I reduced the constant-mode Gaussian moments to the real-Wishart/Laguerre-orthogonal eigenvalue problem: for \(G=VV^T\) with nine i.i.d. Gaussian entries of variance \(\sigma^2=1/(4a)\), the eigenvalue density is \(\propto |\Delta(\lambda)|\prod_i\lambda_i^{-1/2}e^{-2a\sum\lambda_i}\) (Vandermonde power **1**, not 2). Expectations of Schur polynomials are evaluated by the 4×4 de Bruijn Pfaffian, and elementary symmetric e-monomials are converted to Schur coordinates by exact integer Littlewood-Richardson matrices. This reproduces report K=2, K=4, K=7 eigenvalues to all printed digits and makes exact rational (at rational \(a\)) Ritz matrices up to K=23 fast.

2. **Ritz push K=11,16,20,23 and optimized shape parameter `a` (`NUMERICAL` with `PROVED` min-max).** At \(\beta=1\), \(a=1\):
   \[
   \begin{array}{c|ccccc}
   K & 4 & 7 & 11 & 16 & 20 & 23\\ \hline
   B_K/\delta & 45.8788 & 52.8717 & 64.5041 & 67.4082 & 71.4028 & 71.6563\\
   \Omega_{\rm allow}=\log(B_K/\delta) & 3.8260 & 3.9679 & 4.1667 & 4.2108 & 4.2683 & 4.2719\\
   \lambda_1 & 5.3439 & 5.2658 & 5.1170 & 5.1041 & 5.0785 & 5.0777
   \end{array}
   \]
   Optimizing \(a\) at \(\beta=1\) gives \(a_{\rm opt}=(0.9400,1.1033,0.9821,1.0366,0.9700)\) for K=4,7,11,16,23 and allowances \(3.8359,3.9782,4.1671,4.2111,4.2722\) (K=4 a=1.2 reference: 3.7281; K=7 a=1.2 reference: 3.9682). Higher K and optimized \(a\) strictly enlarge the obstruction; the report a=1.2 values are not tuned or special. Eigenvalues are robust to the S-matrix condition number \(\approx1.4\times10^5\) (rational dyadic entries at \(a=1\), perturbations ≪ quoted margins).

3. **Exact scaling resolves all \(\beta\ge0.21\) independent of \(V_{nz}\) (`PROVED` in the constant-mode model).** Because \(W(cV)=c^4W(V)\), with \(V=\beta^{-1/3}U\),
   \[
   \widehat H_{\rm cl}(\beta)=-\frac{1}{4\beta}\Delta_V+\beta W(V)=\beta^{-1/3}\left[-\frac14\Delta_U+W(U)\right]=\beta^{-1/3}\widehat H_{\rm cl}(1).
   \tag{0.1}
   \]
   Hence \(E_j(\beta)=\beta^{-1/3}E_j(1)\) and \(\theta_{\rm cl}(\beta)\) is strictly increasing in \(\beta\) for fixed trial subspace. With K=23, \(a=1\): \(B_{23}/\delta=1.7990\) at \(\beta=0.21\), and the exact root \(B_{23}(\beta_c)=\delta\) is \(\beta_c=0.173046\). Thus \(\widehat H_{\rm cl}\) alone fails \((B^\circ)\) for every \(\beta\ge0.21\) (yes), and in fact for every \(\beta\ge0.173046\) (local-chart certificate). Even K=4 at \(a=1\) gives \(\beta_c=0.205544<0.21\). The compact-domain cutoff is the report `PROOF SKETCH WITH GAPS` step; with K=23 at \(\beta=0.21\) the trace margin is 80% (vs 10% for K=4 at report's \(\beta=0.21\) point), so the cutoff is materially safer, but I do not claim a new rigorous cutoff estimate.

4. **`V_nz` chart oscillation vs allowances resolved (`PROVED-CONDITIONAL` on the constant-mode reduction).** On the Weyl cell \(d=\alpha/\pi\in[0,\tfrac12]^3\),
   \[
   V_{nz}(d)=U_{1\ell}(d)-2\pi|d|,
   \]
   where \(2\pi|d|=2|\alpha|\) is the \(n=0\) harmonic transverse zero-point piece. Ewald evaluation confirms range \([-3.374903942,\,0]\): maximum 0 at \(d=0\), minimum at the Weyl corner \(d=(\tfrac12,\tfrac12,\tfrac12)\) equal to \(2.066494151-\pi\sqrt3=-3.374903942\). Oscillation \(\Omega_{nz}=3.374903942\). There is an explicit SO(3)-invariant extension on the compact constant-mode chart \(|v_i|\le\pi\):
   \[
   \widetilde V_{nz}(V)=V_{nz}\bigl(d(V)\bigr),\qquad
   d_i(V)=\frac{\min(|v_i|,\pi-|v_i|)}{\pi}\in[0,\tfrac12].
   \tag{0.2}
   \]
   It is continuous, SO(3)-invariant (depends only on \(|v_i|=G_{ii}^{1/2}\)), agrees with \(V_{nz}\) on the commuting Weyl stratum, and has exactly the same range/oscillation as the Weyl-cell function. Then the min-max added-potential bound gives
   \[
   \theta(\widehat H_{\rm cl}+\widetilde V_{nz})\ge e^{-\Omega_{nz}}B_K,
   \qquad\text{so failure holds if }\Omega_{nz}<\log(B_K/\delta).
   \tag{0.3}
   \]
   Margins \(B_Ke^{-\Omega_{nz}}/\delta\): **1.4237** (K=4,a=1.2), **1.5857** (K=4 opt), **1.8100** (K=7,a=1.2), **1.8281** (K=7 opt), **2.2074** (K=11), **2.3068** (K=16), **2.4435** (K=20), **2.4522** (K=23). Thus the near-threshold question is decisively **not** near-threshold: the K=4 certificate already absorbs \(V_{nz}\) by 42% at report's own \(a=1.2\), K=7 by 81%, and K=23 shows any bounded SO(3)-invariant potential with oscillation \(<4.2719\) fails \((B^\circ)\) at \(\beta=1\). `V_nz` cannot lift at \(\beta=1\).

5. **Adjudications reconciled (`NUMERICAL`/`PROVED` algebra; labels as in §5).** report/036/321 are upheld against report: the adjoint/Weyl periodic cell has radius \(\sqrt3\pi/2\), corrected harmonic oscillation \(\sqrt3\pi=5.441398\), crossings \(0.053345\) (all) and \(0.213381\) (zero-flux); \(2\sqrt3\pi=10.882796\) and \(0.462289/1.849156\) are chart artifacts. \(U_{1\ell}\) is \(\pi\)-periodic in \(\alpha\) and commutes with centre twists (report §1.3 caveat false). report's rotor roots \(0.02472895/0.09891581\) solve \(\theta=c\), not \(\theta=\delta\); correct roots are \(0.0247291026/0.0989164105\). report §§3-4 variational certificates are unaffected by the cell erratum and are what my scaling proof uses.

6. **Actual 4D SU(2) Wilson (`OPEN`).** All Ritz/`V_nz` statements are reduced constant-mode/holonomy-model statements; transfer to Wilson is conditional on the principal holonomy reduction \((P_{\rm hol})\) with bounded SO(3)-invariant effective potential. The actual nonperturbative \(V_{\rm eff}^{(s)}\), its oscillation, and the compact-domain cutoff at \(\beta\in[0.21,0.25)\) remain `OPEN`/`PROOF SKETCH WITH GAPS`. No external result closes 4D YM (§6).

---

## 1. Method: exact real-Wishart/LOE expectation engine

Let \(V\in\mathbb R^{3\times3}\), \(G=VV^T\). For trial functions \(F_i(V)=P_i(G)e^{-a\operatorname{Tr}G}\), the weight is \(|F|^2\propto e^{-2a\operatorname{Tr}G}\), i.e. nine i.i.d. Gaussian entries of variance \(\sigma^2=1/(4a)\). Then \(G\sim\) real Wishart \(W_3(3,\sigma^2 I_3)\), density \(\propto \det(G)^{-1/2}e^{-2a\operatorname{Tr}G}\). Passing to eigenvalues \(\lambda_1,\lambda_2,\lambda_3>0\) gives (real symmetric Jacobian \(|\Delta|\), not \(|\Delta|^2\))
\[
\operatorname E[P]=\frac{\int_{\mathbb R_+^3} P(\lambda)\,|\Delta(\lambda)|\,\prod_i\lambda_i^{-1/2}e^{-2a\sum_i\lambda_i}\,d\lambda}{\int_{\mathbb R_+^3}|\Delta(\lambda)|\,\prod_i\lambda_i^{-1/2}e^{-2a\sum_i\lambda_i}\,d\lambda}.
\tag{1.1}
\]
For a Schur polynomial \(s_\kappa\) (\(\kappa\) a partition of length \(\le3\)),
\[
\int_{\mathbb R_+^3}s_\kappa(\lambda)|\Delta|\prod_i w(\lambda_i)d\lambda
=6\,\mathrm{Pf}(A),\qquad w(\lambda)=\lambda^{-1/2}e^{-2a\lambda},
\tag{1.2}
\]
with \(4\times4\) skew matrix \(A_{ij}=B_{p_i,p_j}\) (\(i,j=1,2,3\)), \(A_{i4}=b_{p_i}\), \(p=(\kappa_1+2,\kappa_2+1,\kappa_3)\), \(b_p=\mu_p=(2a)^{-(p+1/2)}\Gamma(p+1/2)\), and
\[
B_{p,q}=\int_{0<x<y<\infty}(x^py^q-x^qy^p)w(x)w(y)\,dx\,dy
=(2a)^{-(p+q+1)}B^0_{p,q},
\]
\[
B^0_{p,q}=2\,\Gamma(p+q+1)\int_0^1\frac{t^{2p}-t^{2q}}{(1+t^2)^{p+q+1}}\,dt .
\tag{1.3}
\]
The constants \(B^0_{p,q}\) are evaluated once by Simpson quadrature on \([0,1]\); `checks.py` validates the engine against closed Gamma/chi-square moments \(E[e_1]=9/(4a)\), \(E[e_1^2]=99/(16a^2)\), and \(E[e_2^W]=\tfrac{2}{11}E[e_1^2]\) for \(W=\sum_{i<j}|v_i\times v_j|^2=e_2(G)\).

Elementary symmetric monomials \(e_1^a e_2^b e_3^c\) are converted to Schur coordinates per exact weighted degree by inverting the integer Jacobi-Trudi matrix (Littlewood-Richardson coefficients); the conversion is exact rational and small (max degree 14, dimension ≤24). The Hamiltonian matrix elements use
\[
S_{ij}=E[P_iP_j],\quad \mathrm{Pot}_{ij}=E[P_iP_j\,e_2],\quad
K_{ij}=4\,E\!\left[\sum_{k=1}^3\lambda_k(\partial_kP_i-aP_i)(\partial_kP_j-aP_j)\right],
\tag{1.4}
\]
\[
H_{ij}=\frac{1}{4\beta}K_{ij}+\beta\,\mathrm{Pot}_{ij}.
\tag{1.5}
\]
Here \(e_2=e_2(\lambda)=\tfrac12[(\operatorname{Tr}G)^2-\operatorname{Tr}G^2]\) is the Wilson commutator potential \(W\). For \(\partial_k P_i\) I use \(\partial_k e_1=1\), \(\partial_k e_2=e_1-\lambda_k\), \(\partial_k e_3=e_2-e_1\lambda_k+\lambda_k^2\), expand in powers of \(\lambda_k\), and sum over \(k\) with Newton power sums \(P_r=\sum_k\lambda_k^r\).

**Validation (`PROVED` algebra; `NUMERICAL` values).** Reproduced report values:
- K=2, \(a=1.1\), \(\beta=1\): \((3.369307,5.779866)\) (report table at a=1.10235: \(3.36908,5.77982\)).
- K=4, \(a=1.2\), \(\beta=1\): eigenvalues \((3.280924,5.454987,7.361494,8.688705)\), \(B_4/\delta=41.6018\), \(\Omega_{\rm allow}=3.72814\).
- K=7, \(a=1.2\), \(\beta=1\): eigenvalues \((3.274074,5.252477,7.054356,8.158947,9.766849,11.383056,12.511630)\), \(B_7/\delta=52.8903\), \(\Omega_{\rm allow}=3.96822\).

The discarded prototype `proto_ritz.py` used \(|\Delta|^2\) (complex/LUE Vandermonde) and failed the K=2 check; the correct real-Wishart engine in `checks.py` matches all reference values. The exact expectation values are rational functions of \(a\); at \(a=1\) the computed \(S,H\) entries match dyadic rationals to \(10^{-10}\) (e.g. \(S_{00}=1,S_{01}=9/4,S_{11}=99/16\)), and the S-matrix Cholesky pivot ratio for K=23 is \(1.40\times10^5\).

---

## 2. High-K Ritz and optimized `a`

`B_K(\beta)=\sum_{j=1}^{K-1}e^{-\lambda_j}\), \(\Omega_{\rm allow}=\log(B_K/\delta)\), \(\delta=e^{1/8192}-1=1.2207776338\times10^{-4}\), \(\log(1/\delta)=9.0108523115\). Ritz eigenvalues satisfy \(E_j\le\lambda_j\) (Courant-Fischer on the K-dimensional subspace) and \(\widehat H_{\rm cl}\ge0\), hence \(\theta\ge B_K\) (`PROVED` min-max; eigenvalues `NUMERICAL`).

| K | subspace | \(a\) | \(\lambda_1\) | \(B_K/\delta\) | \(\Omega_{\rm allow}\) |
|---:|---|---:|---:|---:|---:|
| 2 | \(|\kappa|\le1\) | 1.1 | 5.77987 | 25.3 | 3.23 |
| 4 | \(|\kappa|\le2\) | 1.2 (report) | 5.45499 | 41.6018 | 3.72814 |
| 4 | \(|\kappa|\le2\) | 1.0 | 5.34395 | 45.8788 | 3.82600 |
| 4 | \(|\kappa|\le2\) | 0.94002 | 5.31923 | 46.3365 | 3.83593 |
| 7 | \(|\kappa|\le3\) | 1.2 (report) | 5.25248 | 52.8903 | 3.96822 |
| 7 | \(|\kappa|\le3\) | 1.0 | 5.26576 | 52.8717 | 3.96787 |
| 7 | \(|\kappa|\le3\) | 1.10330 | 5.25068 | 53.4203 | 3.97819 |
| 11 | \(|\kappa|\le4\) | 1.0 | 5.11696 | 64.5041 | 4.16673 |
| 11 | \(|\kappa|\le4\) | 0.98208 | 5.11746 | 64.5247 | 4.16705 |
| 16 | \(|\kappa|\le5\) | 1.0 | 5.10414 | 67.4082 | 4.21077 |
| 16 | \(|\kappa|\le5\) | 1.03661 | 5.10380 | 67.4300 | 4.21109 |
| 20 | \(|\kappa|\le5\) + 4 deg-6 Schurs | 1.0 | 5.07847 | 71.4028 | 4.26834 |
| 23 | \(|\kappa|\le6\) | 1.0 | 5.07766 | 71.6563 | 4.27188 |
| 23 | \(|\kappa|\le6\) | 0.97004 | 5.07840 | 71.6788 | 4.27219 |

The K=20 basis adds the four degree-6 partitions \((3,3,0),(4,2,0),(3,2,1),(5,1,0)\) to all \(|\kappa|\le5\); K=23 is all partitions of size ≤6 with ≤3 parts. Optimized \(a\) was found by deterministic log-grid + golden-section search in `opt_a.py`; it only changes \(\Omega_{\rm allow}\) by ≤0.02 beyond K=11. Convergence is monotone in K and the K=20/23 values agree to \(3\times10^{-3}\) in \(\Omega_{\rm allow}\). All `B_K>1` and \(\lambda_1\ll L=9.01\).

**Label:** `PROVED` min-max implication and exact rational matrix entries; `NUMERICAL` eigenvalues/Ritz tables; no actual-Wilson theorem.

---

## 3. Exact \(\beta\)-scaling and constant-mode exclusion for all \(\beta\ge0.21\)

The constant-mode Hamiltonian in report (0.2) is
\[
\widehat H_{\rm cl}(\beta)=-\frac{1}{4\beta}\Delta_V+\beta W(V),\qquad
W(V)=\sum_{1\le i<j\le3}|v_i\times v_j|^2=\tfrac12[(\operatorname{Tr}G)^2-\operatorname{Tr}G^2].
\tag{3.1}
\]
\(W\) is homogeneous of degree 4 in \(V\). Put \(V=\beta^{-1/3}U\). Since \(\Delta_V=\beta^{2/3}\Delta_U\) and \(W(V)=\beta^{-4/3}W(U)\),
\[
\widehat H_{\rm cl}(\beta)\ \stackrel{\text{dilation}}{=}\ \beta^{-1/3}\widehat H_{\rm cl}(1),
\qquad E_j(\beta)=\beta^{-1/3}E_j(1).
\tag{3.2}
\]
Equivalently, a trial subspace \(\{P_\kappa(\beta^{2/3}G_U)e^{-\beta^{2/3}\operatorname{Tr}G_U}\}\) at \(\beta=1\) maps to parameter \(a_\beta=a_1\beta^{2/3}\) at general \(\beta\), with Ritz eigenvalues \(\lambda_j(\beta)=\beta^{-1/3}\lambda_j(1)\). Therefore
\[
B_K(\beta)=\sum_{j=1}^{K-1}\exp\!\bigl(-\beta^{-1/3}\lambda_j(1)\bigr)
\tag{3.3}
\]
is strictly increasing in \(\beta>0\). A single certificate at any \(\beta_c\) proves failure for all \(\beta\ge\beta_c\). This closes the continuum-\(\beta\) gap in report (“every \(\beta\ge0.21\)” was stated from discrete table points).

| K (a=1) | \(\beta_c\): \(B_K(\beta_c)=\delta\) | \(B_K(0.21)/\delta\) | \(B_K(0.25)/\delta\) | \(B_K(1)/\delta\) |
|---:|---:|---:|---:|---:|
| 4 | 0.205544 | 1.0677 | 1.7891 | 45.8788 |
| 7 | 0.195879 | 1.2365 | 2.0634 | 52.8717 |
| 11 | 0.178625 | 1.6310 | 2.6904 | 64.5041 |
| 16 | 0.176671 | 1.6881 | 2.7857 | 67.4082 |
| 20 | 0.173178 | 1.7946 | 2.9592 | 71.4028 |
| 23 | 0.173046 | 1.7990 | 2.9665 | 71.6563 |

**Verdict for the assignment's question:** *Yes*: the full non-adiabatic constant-mode Hamiltonian \(\widehat H_{\rm cl}(\beta)\) itself fails \((B^\circ)\) for every \(\beta\ge0.21\), independent of \(V_{nz}\) and of any added potential; indeed with K=23, \(a=1\) it fails for every \(\beta\ge0.173046\). At \(\beta=0.21\), K=4 with \(a=1\) already gives \(B_4/\delta=1.068\), K=23 gives 1.799. This is a `PROVED` local-flat-chart model theorem (min-max + exact scaling). The compact-domain cutoff/transfer on \(|v_i|\le\pi\) remains `PROOF SKETCH WITH GAPS` (report §3.4); the K=23 margin at \(\beta=0.21\) is 80%, and at \(a_1=1.4\) (\(a_\beta=0.495\)) still \(B_{23}/\delta=1.740\), which substantially relaxes the Gaussian-tail/cutoff cost (weight variance \(1/(4a_\beta)=0.505\) vs report's 0.714 at \(\beta=0.25,a=0.35\)). No actual-Wilson counterexample is claimed.

---

## 4. \(V_{nz}\), SO(3)-invariant extension, and the near-threshold decision

### 4.1 Weyl-cell oscillation (`NUMERICAL` Ewald, `PROVED` identities)

With \(d=\alpha/\pi\in[0,\tfrac12]^3\) on the Weyl fundamental cell, \(U_{1\ell}(d)\) is given by the convergent Ewald sum of earlier working reports. `checks.py` reproduces the seven report table values to \(10^{-8}\), \(U_{1\ell}(d+e_i)=U_{1\ell}(d)\), and the corner value
\[
U_{1\ell}(\tfrac12,\tfrac12,\tfrac12)=2.066494151\ldots,\qquad
2\pi|d|=\pi\sqrt3=5.441398093\ldots
\]
Define
\[
V_{nz}(d):=U_{1\ell}(d)-2\pi|d|.
\tag{4.1}
\]
A full \(11^3\) grid on \([0,\tfrac12]^3\) gives range \([-3.374903942,0]\), minimum at \((\tfrac12,\tfrac12,\tfrac12)\), maximum 0 at the origin (where \(V_{nz}=0\)); `checks.py` asserts these to \(10^{-6}\). Hence
\[
\Omega_{nz}=\operatorname{osc}_{[0,1/2]^3}V_{nz}=3.374903942=\pi\sqrt3-2.066494151.
\tag{4.2}
\]
This is the chart-level remainder cited in report F5/report R8. `V_nz` is negative inside the Weyl cell and must not be added to the full periodic \(U_{1\ell}\); \(2\pi|d|=2|\alpha|\) is the local harmonic transverse zero-point piece on the Weyl cell. The old chart value \(2\sqrt3\pi=10.882796\) belongs to the non-periodic chart function \(2|\alpha|\) at \(\alpha=(\pi,\pi,\pi)\), not to the Weyl cell; see §5.

### 4.2 Explicit SO(3)-invariant extension (`PROVED` structural; `NUMERICAL` range)

On the compact constant-mode chart \(|v_i|\le\pi\) (\(i=1,2,3\)), \(G=VV^T\) with \(G_{ii}=|v_i|^2\), define
\[
\delta_i:=\min(|v_i|,\pi-|v_i|)\in[0,\pi/2],\qquad d_i(V):=\frac{\delta_i}{\pi}\in[0,\tfrac12],
\tag{4.3}
\]
\[
\widetilde V_{nz}(V):=U_{1\ell}(d(V))-2\pi|d(V)|=V_{nz}(d(V)).
\tag{4.4}
\]
Properties:
- depends only on \((|v_1|,|v_2|,|v_3|)\), hence SO(3)-invariant; even in each \(v_i\);
- continuous in \(V\) on the compact chart (periodic even \(U_{1\ell}\), continuous \(\delta_i\)), though only Lipschitz at \(v_i=0,\pi\);
- on any commuting triple \(v_i=\alpha_i e\) with \(\alpha_i\in[0,\pi]\), \(d_i=\min(\alpha_i,\pi-\alpha_i)/\pi\) and \(U_{1\ell}(d)=U_{1\ell}(\alpha/\pi)\) by periodicity/evenness; near the origin in the fundamental cell \(d=\alpha/\pi\), \(\widetilde V_{nz}=V_{nz}\);
- the map \(V\mapsto d(V)\) is onto \([0,\tfrac12]^3\) (choose \(|v_i|=\pi d_i\) and any directions), so the range of \(\widetilde V_{nz}\) equals the Weyl-cell range of \(V_{nz}\): \([-3.374904,0]\), oscillation \(3.374904\).

Thus \(\widetilde V_{nz}\) is a concrete bounded SO(3)-invariant potential on the nine-dimensional constant-mode space with exactly the small chart oscillation; the extension ambiguity noted in report F5 is resolved by this canonical periodic-distance extension. Other extensions are not needed: the same argument works for any bounded extension whose oscillation is \(<4.2719\) at \(\beta=1\), by the K=23 Ritz certificate.

### 4.3 Added-potential min-max and near-threshold verdict (`PROVED` model)

For bounded SO(3)-invariant \(U\) with \(\Omega=s(\sup U-\inf U)\) in \(\widehat H\)-units, on the same K-dimensional trial subspace,
\[
E_j(\widehat H_{\rm cl}+U)-E_0(\widehat H_{\rm cl}+U)\le \lambda_j+\Omega
\quad\Longrightarrow\quad
\theta(\widehat H_{\rm cl}+U)\ge e^{-\Omega}B_K
\tag{4.5}
\]
(report (0.13); re-derived here for completeness and used only with \(B_K\) from §2). Hence \((B^\circ)\) fails whenever \(\Omega<\log(B_K/\delta)\). With \(\Omega_{nz}=3.374903942\):

| certificate at \(\beta=1\) | \(\Omega_{\rm allow}\) | margin \(B_Ke^{-\Omega_{nz}}/\delta\) |
|---|---:|---:|
| K=4, \(a=1.2\) (report) | 3.72814 | 1.4237 |
| K=4, \(a=0.94002\) | 3.83593 | 1.5857 |
| K=7, \(a=1.2\) (report) | 3.96822 | 1.8100 |
| K=7, \(a=1.10330\) | 3.97819 | 1.8281 |
| K=11, \(a=1\) | 4.16673 | 2.2074 |
| K=16, \(a=1\) | 4.21077 | 2.3068 |
| K=20, \(a=1\) | 4.26834 | 2.4435 |
| K=23, \(a=1\) | 4.27188 | 2.4522 |

**Decision:** the report F5 chart-level comparison \(3.3749<3.7281/3.9682\) is not merely a heuristic consistency check; with the explicit extension (4.4), it is a rigorous reduced-model failure certificate at \(\beta=1\) already for K=4 (report's own basis, margin 1.42), and becomes margin 1.81 (K=7), 2.21 (K=11), 2.45 (K=23). Any bounded SO(3)-invariant potential of oscillation \(<4.2719\) cannot lift \((B^\circ)\) at \(\beta=1\). The near-threshold bracket is therefore closed on the failure side; no fine-tuning of `a` or extension is needed. No claim about actual-Wilson \(V_{\rm eff}\) beyond the conditional reduction.

**Labels:** `PROVED` (min-max bound (4.5), extension properties, identity range); `NUMERICAL` (Ewald/grid range, Ritz margins); `PROVED-CONDITIONAL` (transfer to principal reduced Wilson with \(U=\widetilde V_{nz}\)); `PROOF SKETCH WITH GAPS` (compact cutoff, actual nonzero-mode derivation of \(\widetilde V_{nz}\)).

---

## 5. Reconciliation of report / report / report and prior errata

| Item | Adjudication / value | Evidence in `checks.py` |
|---|---|---|
| report vs earlier working reports on report cell | **earlier working reports upheld.** Periodic adjoint/Weyl cell radius \(\sqrt3\pi/2\); corrected harmonic oscillation \(2(\sqrt3\pi/2)=\sqrt3\pi=5.441398\); crossings \(\Omega_{\rm crit}=5.441398\) at \(\beta=0.053345\) (all), \(\Omega_{\rm crit}^0=5.441398\) at \(0.213381\) (zero-flux). \(2\sqrt3\pi=10.882796\) and crossings \(0.462289/1.849156\) are chart artifacts of the non-periodic \(2|\alpha|\) on the doubled cell. | `sqrt3*pi`, `2sqrt3*pi`, crossings PASS |
| report global harmonic claim | Withdrawn/qualified per report R2: full periodic one-loop oscillation is \(2.066494151\); local \(n=0\) harmonic on Weyl cell is \(\sqrt3\pi=5.441398\); \(2\sqrt3\pi\) is not a holonomy potential. report §§3-4 variational certificates are independent of this and remain valid (reproduced K=2/4/7). | `Omega_1l`, `Ocorner`, K=4/K=7 reproduce PASS |
| \(U_{1\ell}\) centre-twist compatibility | earlier working reports correct; report §1.3 caveat false. In \(d=\alpha/\pi\), \(U_{1\ell}(d+e_i)=U_{1\ell}(d)\), so \(U_{1\ell}\) is centre-periodic and preserves flux grading. | `U_1l(d+e_i)=U_1l(d)` PASS |
| report rotor roots | report F5 correct: printed \(0.02472895/0.09891581\) solve \(\theta=c=1/8192\), not \(\theta=\delta\). Correct roots: \(0.0247291026\) (all), \(0.0989164105\) (zero-flux). | root checks PASS |
| Sector/vacuum theorem (report (2.3)) | Zero-flux has smallest excited free trace at \(\beta=1\): \(Z_{000}-1=2.285028\), min nonzero sector \(Z=2.783300\); zero-flux threshold \(\Omega_{\rm crit}^0\) is the cheapest single-sector requirement. Flux/twist dictionary and report's F1/F3/F4/F6 consumer errata are untouched by this slot. | zero-flux check PASS |
| report F5 / report R8 \(V_{nz}\) | \(V_{nz}=U_{1\ell}-2\pi|d|\) has Weyl-cell oscillation \(3.374904=5.441398-2.066494\), negative on the cell; not additive with full \(U_{1\ell}\). Resolved rigorously via extension (4.4) and K=4-23 margins (§4.3). | Ewald/grid/margins PASS |

No contradiction remains among report, report, report, report, report and this slot's numbers. report's L3 lead (“extend Ritz to K=10/11 and optimise a”) and the reopening of higher K are now completed to K=23; L2 (exact extremal potential \(\inf_{\operatorname{osc}V\le\Omega}\theta\)) is **not** solved here and remains `OPEN` (not needed for the R7 decision).

---

## 6. External adaptation (report survey)

I read `[internal archive]` (snapshot 2026-12-23 04:20Z; checks 97 PASS/0 FAIL) and adopt its verified scoping:
- **No external result closes 4D pure SU(2) Yang-Mills existence or mass gap**; Clay still unsolved. Shoal (`shoal/yang-mills-mass-gap`, <https://shoal.club/shoal/yang-mills-mass-gap>, issues #8/#11), OpenAI October package (`yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6`, Apache-2.0) and Alpöge-Sussman (`ethanwsussman/Yang--Mills-LLM-experiment`, cite only, no licence) provide existence-side Lean and statement-fidelity controls only.
- **Goldstein-Guevara `marikgoldstein/qed3-mass-gap` (Apache-2.0; Hexagon 2611.00321v2, 2611.00369v2, CC-BY-4.0; 3D abelian Higgs/scalar QED3)** is an adjacent-dimension formalized mass-gap result only, not 4D pure YM and not used as an input here.
- **rStation papers (<https://rstation.ai/problems/yang_mills/papers>, AI-generated, no explicit licence, cite only), arhancanli/yang-mills-mass-gap (no licence; cite only), Yi Yu Zenodo 25530047 (no licence; cite only)** and the purity/one-box lineage (OpenAI Haldane, Sept 24 2026; T. Grover arXiv:2611.07400) are cited leads/comparators only, not verified inputs; rStation/arhancanli claims remain unrefereed. No external estimate is used in any arithmetic in this report.
- Credit for other external sources belongs to report/`external_research/HANDOFF.md`; this slot uses no external files or code.

---

## 7. Labels, files, reproducibility, and OPEN items

**Reproduce:**
```sh
cd [redacted]/yang-mills/[internal archive]
python3 checks.py > checks.log    # PASS=48 FAIL=0, exit 0 (~10 s)
```
Auxiliary exploratory scripts (not load-bearing): `opt_a.py` (a optimization), `beta_scan.py`, `a1_scan.py`, `k20_diag.py`, `beta021_a.py`, `vnz_check.py`, `ritz_high.py`, `ritz_k23.py`, `proto_loe.py`, `proto_ritz.py` (discarded wrong-Vandermonde prototype), `rational_diag.py`.

**Label summary.**
- `PROVED` (model/algebra): real-Wishart LOE expectation reduction and Pfaffian formula; exact Schur/e conversion; reproduction of report K=2/4/7; Courant-Fischer Ritz implication; exact scaling equivalence \(\widehat H_{\rm cl}(\beta)=\beta^{-1/3}\widehat H_{\rm cl}(1)\); monotonicity of \(B_K(\beta)\); added-potential bound (4.5); properties of extension (4.4) and equality of its range with Weyl-cell range; Ewald periodicities and adjoint cell constants; rotor roots/crossings algebra; U_1l centre-twist periodicity.
- `NUMERICAL`: all eigenvalues/B_K/\(\Omega_{\rm allow}\)/\(\beta_c\) tables (K up to 23, a scans); Ewald table and grid range of \(V_{nz}\); margins; condition-number diagnostic.
- `PROVED-CONDITIONAL`: transfer of reduced-model failure and \(V_{nz}\) obstruction to principal-box SU(2) Wilson under the standard principal holonomy reduction with bounded SO(3)-invariant effective potential.
- `PROOF SKETCH WITH GAPS`: compact-domain cutoff/compactification at \(\beta=0.21\) (improved margin but no new cutoff estimate); derivation of the renormalized constant-mode EFT from actual 4D Wilson; extension choice matching dynamical nonzero-mode potential.
- `COUNTEREXAMPLE` (reduced model only): full non-adiabatic constant-mode model (and its \(+\widetilde V_{nz}\) variant) violates \((B^\circ)\) for all \(\beta\ge0.21\) (indeed \(\ge0.173046\) with K=23,a=1) at \(\beta_{\rm eff}=O(1)\).
- `OPEN`: actual 4D SU(2) Wilson \((B^\circ)\), \((B_{\rm tun})\), \(E\), FVC, mass gap; nonperturbative \(V_{\rm eff}^{(s)}\) and its oscillation; exact extremal-potential threshold problem L2; whether the full compact constant-mode quotient at \(\beta=0.21\) admits a fully rigorous cutoff at the quoted margins (believed yes, not proved).

**Scope warning.** Everything in §§1-5 is constant-mode/holonomy reduced-model mathematics (plus conditional principal reduction). It does not prove or disprove actual 4D SU(2) Wilson, does not close the Clay problem, and makes no breakthrough claim is made. External work is credited per report and README; no unlicensed files copied.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
