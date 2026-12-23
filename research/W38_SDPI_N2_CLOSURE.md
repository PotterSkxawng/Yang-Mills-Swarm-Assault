# report (C12 P4) - Sharp \(n^{-2}\) SDPI Gram closure, Cor. 102 chain, and product-Gaussian cross-\(A\) audit

**Slot:** report (Campaign C12, Proof/Breach 4, synthesis thread) · **Date:** 2026-12-23
**Labels (one statement):** all actual 4D SU(2) Wilson/continuum inputs remain `OPEN`; the algebraic closure, exact Gram formula and finite identities are `PROVED`; decimal product tables are `NUMERICAL`; the product-Gaussian \(A\)-seam orthogonality claim is refuted (`COUNTEREXAMPLE`); the full-space product-Gaussian \(C=1\) proof is `PROOF SKETCH WITH GAPS`/`OPEN` as written.

---

## 0. Verdict at a glance

1. **New sharp \(n^{-2}\)-leakage Gram closure (`PROVED`, Hilbert algebra).** At a dyadic step (coarse side \(n\), fine cube \(n'=2n\)) assume
   \[
   \alpha\le u-m\ (m>0),\qquad \beta_0\le1+\frac{K_0}{n},\qquad \kappa\le\frac{K_1}{n^2}\quad(n^2>K_1),
   \]
   with \(u=1+a+m>1,\ r:=u/m>1\). Then the split inequality \(S(n',n;u,C_B^*(n))\) holds with
   \[
   \boxed{\ C_B^*(n)=\Bigl(1+\frac{K_0}{n}\Bigr)\Bigl(1+\frac{rK_1}{n^2-K_1}\Bigr).\ }
   \tag{0.1}
   \]
   This is strictly sharper than the \(n^{-1}\) closure of report in the natural \((W)\Rightarrow\kappa=O(n^{-2})\) regime: its first-order exponent is \(K_\infty=K_0\), **independent of \(K_1\) and of the margin \(r\)**, because \(n(C_B^*(n)-1)=K_0+O(1/n)\). The leakage now costs only a finite-\(n_0\) correction.

2. **Exact dyadic product and full Cor. 102 chain (`PROVED` algebra; `PROVED-CONDITIONAL` on Wilson inputs).** If \(n_j=2^j n_0\) and \(n_0^2\ge2K_1\), then (using \(\log C_B^*(n)\le K_0/n+2rK_1/n^2\))
   \[
   \log\prod_{j=1}^k C_B^*(n_{j-1})
   \le \frac{2K_0}{n_0}+\frac{8rK_1}{3n_0^2}=:\Gamma_{\rm bd}.
   \tag{0.2}
   \]
   Therefore Cor. 102 gives \(BP(n_k,\varpi)\) with \(\varpi=\min(1/2,1/u)e^{-\Gamma_{\rm bd}}\), gap \(m_*^{\rm Cor102}=16\varpi/(625e^2\ell)\), repaired \(m_*^{\rm imp}=\varpi/(16e^2\ell)\), \(\ell=n_0a_0\). For \(0\le a<1\) one chooses \(u=2,m=1-a,r=2/(1-a)\), obtaining leading \(\varpi_{\max}=\tfrac12 e^{-2K_0/n_0}\) with only an \(O(K_1/n_0^2)\) finite-size loss. No leakage threshold \(K_1^*\) exists in this regime. Key row \(K_0=0,K_1=1,n_0=2,a=0\): exact \(C_B^*(2)=5/3\), \(C_B^*(4)=17/15\), decimal certified bound \(\log\Gamma\le0.677658\), \(\varpi\ge0.253902\) - a \(9.86\times\) improvement over report's certified \(0.02575\). (`NUMERICAL` decimals from exact rational products plus analytic tail.)

3. **Shortest rigorous consumer chain for C12 (`PROVED-CONDITIONAL`).** The weighted-coherence/fibre-factor theorem of report gives, from \((W)_{K_W}\) and \(\alpha_D\le\alpha_0\),
   \[
   \kappa\le\alpha_D W\le\frac{\alpha_0K_W}{n^{\prime2}}=\frac{\alpha_0K_W}{4n^2},
   \tag{0.3}
   \]
   i.e. \(K_1=\alpha_0K_W/4\) in (0.1). Thus \((M1)\) (\(\beta_0\le1+K_0/n\)), a fixed margin \(\alpha\le u-m\), and the weighted coherence input \((W)_{K_W}\) plus fibre margin \(\alpha_D\le\alpha_0\) close the full analytic SDPI chain to Cor. 102 with the explicit constants (0.1)-(0.2). The intermediate-law uniformity \((M4)\) and every actual-Wilson instance of these inputs remain `OPEN`.

4. **Residual product-Gaussian proof gap isolated and exact Gram matrix supplied (`COUNTEREXAMPLE` to A-orthogonality).** report/117/360/376/432 claim \(A\ne A'\Rightarrow\langle W_{A,\sigma},W_{A',\sigma'}\rangle=0\). This is **false**. For \(\alpha=(1,1)\), \(A=\{e\}\), \(A'=\{e,f\}\), the exact inner product is \(1/8\ne0\). The exact general formula is
   \[
   \boxed{\ \langle W_{A,\sigma},W_{A',\sigma'}\rangle
   =\alpha!\,\rho_{A\cup A'}\bigl(\mathbf 1\{\sigma=\sigma'\text{ on }A\cap A'\}-\rho_{A\cap A'}\bigr),\quad
   \rho_A:=\prod_{e\in A}2^{-\alpha_e}.\ }
   \tag{0.4}
   \]
   The same-\(A\) sign Gram of report is correct (diagonal \(D_T-D_C\), off-diagonal \(-D_C\)); only cross-\(A\) orthogonality fails. Exact enumeration at \(n'=2,4\) over pair/triple supports up to degrees \(3\) finds no \(R_{\rm coh}>n'^3\), so \(C=1\) remains plausible but its published proof has a genuine gap (`OPEN`/`PROOF SKETCH WITH GAPS`). Also, report's product-Gaussian benchmark \(K=1/4\) is not optimal: the collinear first-chaos pair at \(n'=4\) (tori \(L=5,6\)) has \(R_{\rm coh}=n'^3\) exactly, \(L=1/12\), hence \(n'^2W=1/3>1/4\) (`PROVED` exact finite-torus computation).

5. **Erratum to report.** report §2 states "\(\beta=\beta_0/(1-\kappa)\) (exact Schur identity)"; in general only the inequality \(\beta\le\beta_0/(1-\kappa)\) holds (scalar blocks attain equality only on the top generalized eigenvector). All results using the inequality are unaffected. Also report's leading optimization ignores the available \(n^{-2}\) branch; (0.1)-(0.2) supersede it there.

---

## 1. Theorem A: sharp \(n^{-2}\) closure and proof

Use the block decomposition \(T=\begin{pmatrix}A&C\\ C^*&D\end{pmatrix}\succ0\), \(S=A-CD^{-1}C^*\), \(T_A=P_v\), \(T_B\) supported on \(H_c\), and
\[
\alpha=\|T^{-1/2}T_AT^{-1/2}\|,\quad
\beta=\|T^{-1/2}T_BT^{-1/2}\|,\quad
\beta_0=\|A^{-1/2}B_cA^{-1/2}\|,\quad
\kappa=\|A^{-1/2}CD^{-1}C^*A^{-1/2}\|,\quad
\delta^2=\|T_AT^{-1}T_B^{1/2}\|^2 .
\]
We use two exact block facts (report, report; the second is the sharp embedding):
\[
\beta=\|B_c^{1/2}S^{-1}B_c^{1/2}\|\le\frac{\beta_0}{1-\kappa},
\qquad
\delta^2\le\alpha\beta\kappa .
\]
*Proof of the first:* \(S=A^{1/2}(I-K)A^{1/2}\) with \(K=A^{-1/2}CD^{-1}C^*A^{-1/2}\), \(0\le K\le\kappa I\); so \(B_c^{1/2}S^{-1}B_c^{1/2}= (B_c^{1/2}A^{-1/2})(I-K)^{-1}(A^{-1/2}B_c^{1/2})\preceq(1-\kappa)^{-1}(B_c^{1/2}A^{-1/2})(A^{-1/2}B_c^{1/2})\), whose norm is \(\beta_0\). *Sharp embedding:* with \(M=D^{-1/2}K_AD^{-1/2}\), \(K_A=C^*A^{-1}C\), \(0\le M\le\kappa I\), \(D^{-1}C^*S^{-1}CD^{-1}=D^{-1/2}M(I-M)^{-1}D^{-1/2}\le\kappa D_A^{-1}\le\kappa\alpha I\); factoring \(\delta^2=\|D^{-1}C^*S^{-1}B_c^{1/2}\|^2\le\kappa\alpha\,\beta\) gives it.

Now assume \(\alpha\le u-m\) (\(m>0\), \(r=u/m>1\)). Then
\[
\frac{\delta^2}{u-\alpha}\le\frac{\alpha\beta\kappa}{u-\alpha}\le\frac{u-m}{m}\beta\kappa=(r-1)\beta\kappa .
\]
Hence the scalar Gram frontier satisfies
\[
\beta+\frac{\delta^2}{u-\alpha}\le\beta\bigl(1+(r-1)\kappa\bigr)
\le\frac{\beta_0}{1-\kappa}\bigl(1+(r-1)\kappa\bigr)
=\beta_0\Bigl(1+\frac{r\kappa}{1-\kappa}\Bigr).
\]
Inserting \(\beta_0\le1+K_0/n\) and \(\kappa\le K_1/n^2\) (monotone in \(\kappa\), \(n^2>K_1\)) gives (0.1). \(\square\)

**Remarks.** (i) For \(\kappa\le K_1/n^p\), the exponent \(p=2\) is the unique critical value making the first-order coefficient \(K_\infty=K_0\): for \(p<2\), \(n(C_B^*-1)\to\infty\) or \(K_0+rK_1\); for \(p>2\), still \(K_0\). (ii) Equality in (0.1) is approached by scalar blocks with \(B_c=a\) aligned to the top mode and exact \(\delta^2=\alpha\beta\kappa\); `checks.py §1` verifies the inequality on 3746 random admissible scalar blocks (0 failures). (iii) The same proof with \(\kappa\le K_1/n\) recovers report's \(C_B^*=(1+K_0/n)(1+rK_1/(n-K_1))\).

---

## 2. Dyadic product, Cor. 102, and certified table

For \(n_j=2^j n_0\) and \(n_0^2\ge2K_1\),
\[
\log C_B^*(n)\le\frac{K_0}{n}+\frac{rK_1}{n^2-K_1}
\le\frac{K_0}{n}+\frac{2rK_1}{n^2}.
\]
Summing over \(n=n_0,2n_0,\dots\) uses \(\sum2^{-j}=2\) and \(\sum4^{-j}=4/3\), giving (0.2). The product over any finite prefix is bounded by the same exponential. Cor. 102 then yields the stated \(\varpi\) and gap constants. Numerically (`checks.py §2`, 80 exact levels plus analytic tail):
\[
\begin{array}{c|c|c|c}
K_0&K_1&n_0,\,a&\log\Gamma\le\ ;\ \varpi\ge \\ \hline
0&0&2,0&0;\ 0.500000\\
0&1/4&2,0&0.166832;\ 0.423171\\
0&1/2&2,0&0.334668;\ 0.357788\\
0&1&2,0&0.677658;\ 0.253902\\
0&1&2,0\ (\text{report }n^{-1}\text{ branch})&3.66;\ 0.02575
\end{array}
\]
At \(K_1=0.25\) exact \(C_B^*(2)=17/15\); at \(K_1=0.5\), \(9/7\); at \(K_1=1\), \(5/3\). For \(K_1\ge n_0^2\) one starts at the first level with \(n^2>K_1\) (or uses the \(n^{-1}\) branch), absorbing finitely many early split factors into \((C_A,\Gamma)\) exactly as in report §4.3.

---

## 3. Product-Gaussian cross-\(A\) Gram: exact formula and audit

In the product-Gaussian straight-path model of report, for a monomial \(He_\alpha\), \(S=\operatorname{supp}\alpha\),
\[
W_{A,\sigma}=\Bigl(\prod_{e\in A}\lambda_e He_{\alpha_e}(u_{e,\sigma_e})-\prod_{e\in A}\lambda_e^2He_{\alpha_e}(c_e)\Bigr)
\prod_{f\in S\setminus A}He_{\alpha_f}(c_f),\qquad \lambda_e=2^{-\alpha_e/2},
\]
with \(u_{e,\pm}=(c_e\pm d_e)/\sqrt2\), \(c_e,d_e\) iid standard normal. Write \(\rho_e=\lambda_e^2=2^{-\alpha_e}\), \(\rho_A=\prod_{e\in A}\rho_e\), \(\alpha!=\prod_e\alpha_e!\). Per-edge Wick identities are \(\langle He_m(u_\pm),He_m(c)\rangle=\lambda m!\), \(\langle He_m(c),He_m(c)\rangle=m!\), \(\langle He_m(u_+),He_m(u_-)\rangle=0\). Splitting each \(W\) into its two terms (the first with all \(T_e=\lambda_eHe(u)\), the second with all \(Q_e=\rho_eHe(c)\)) gives
\[
\langle T_A,T_{A'}\rangle=\alpha!\,\rho_{A\cup A'}\,\mathbf 1\{\sigma=\sigma'\text{ on }A\cap A'\},\quad
\langle T_A,Q_{A'}\rangle=\langle Q_A,T_{A'}\rangle=\langle Q_A,Q_{A'}\rangle=\alpha!\,\rho_A\rho_{A'}=\alpha!\,\rho_{A\cup A'}\rho_{A\cap A'},
\]
hence (0.4). Consequences:
- \(A=A'\): diagonal \(\alpha!\rho_A(1-\rho_A)=D_T-D_C\), off-diagonal \(-\alpha!\rho_A^2=-D_C\), confirming report §1.2.
- \(A\ne A'\): generally **nonzero**. For \(\alpha=(1,1)\), \(S=\{e,f\}\), \(A=\{e\}\), \(A'=\{e,f\}\): \(\rho=1/2\) per edge, \(A\cup A'=\{e,f\}\) \(\rho=1/4\), \(A\cap A'=\{e\}\) \(\rho=1/2\), and signs agreeing on \(e\) give \(\langle W_{e,\sigma},W_{ef,\sigma,\tau}\rangle=1\cdot\frac14(1-\frac12)=\frac18\). Directly \(W_{e,\sigma}=(\sigma/2)d_ec_f\), \(W_{ef,\sigma,\tau}=\frac14(\tau c_ed_f+\sigma d_ec_f+\sigma\tau d_ed_f)\), inner product \(1/8\). Thus the passage from (1.2) to an all-\(A\) bound in report/117/360/376/432 is invalid as written.
- Exact enumeration (`prototype` `explore_coh.py`, `fast_coh.py`; `checks.py §4`) over all single-edge monomials \(He_m, m\le16\), all pair supports from a 7-edge pool (degrees \(\le3\)) and triple supports (degrees \(\le2\)) at \(n'=2,4\), with small tori \(L=4,5,6\), finds \(\max R_{\rm coh}/n'^3\le1\) (e.g. \(0.966632\) at \(n'=2\); \(1.000000\) attained by collinear pairs). No counterexample to \(C=1\) is found, but these finite checks do not replace the missing uniform cross-\(A\) estimate.

**Weighted benchmark correction.** For the collinear first-chaos pair \(He_1(c_e)He_1(c_{e+\mu})\) at \(n'=4\) and coarse tori \(L=5,6\), exact enumeration gives \(R_{\rm coh}=n'^3=64\), \(L=D/(\sum\|R_x\|^2)=1/12\), and hence \(W=R_{\rm coh}L/n'^4=1/48\), \(n'^2W=1/3\). This exceeds report's trial benchmark \(1/4\) and shows that constant is not the product-Gaussian supremum (`PROVED` finite exact; actual-Wilson status unaffected).

---

## 4. Scope, consumer bridge, non-claims

The conditional chain is now: \((M1)\) at each level + fixed margin \(\alpha\le u-m\) + either \(n^{-2}\) leakage \(\kappa\le K_1/n^2\) (equivalently \((W)_{K_W}\) with \(\alpha_D\le\alpha_0\), \(K_1=\alpha_0K_W/4\)) gives (0.1), (0.2), and Cor. 102 with explicit \(\varpi,m_*,m_*^{\rm imp}\). No actual 4D SU(2) Wilson estimate of \((M1)\), \((W)\), \(\alpha_D\), or uniform margin on intermediate laws is proved; all remain `OPEN`. External literature was not re-fetched here; credits follow earlier working reports (Shoal, an external public claim/YM Apache-2.0, bharathsrivats Apache-2.0; cite-only unlicensed items). Pure Python 3 stdlib; `checks.py` output in `checks.log`.

**Label ledger:** Theorem A, product bound (0.2), formula (0.4), and exact finite-torus \(1/8\), \(1/3\), \(5/3\), \(17/15\): `PROVED` (finite/algebraic). Decimal \(\log\Gamma,\varpi\) table: `NUMERICAL` evaluation of rigorous rational/analytic bounds. Product-Gaussian \(A\)-seam orthogonality: `COUNTEREXAMPLE` (and full-space \(C=1\) proof `OPEN` as written). Actual 4D SU(2) Wilson/continuum mass gap: `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
