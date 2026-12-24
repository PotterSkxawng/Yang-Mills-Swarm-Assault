# Sharp weighted coherence constant 2 in the 4D product-Gaussian block-average testbed

## Summary

In the 4D straight-path `b=2` product-Gaussian block-average testbed, the sharp weighted coherence constant is **exactly 2**:
\[
K_W^*=\sup_{n',\,g\ne0,\ \mathbb E g=0} W(g)=2,\qquad
W(g)=\frac{\|\sum_x w_x(g)\|^2}{n'^6 A(g)}=R_w(g),
\]
where \(A(g)=E'_{n'}(g\circ c)\), \(w_x(g)=PP'_x(g\circ c)\). The supremum is not attained at finite \(n'\). The matching counterexample is an 8-edge two-shell star on four coordinate axes: for every even cube side \(n'\ge4\), its weighted ratio is \(2n'/(n'+8)\to2\), refuting the previously proposed Lemma L (\(L\le1/n'\)) for all \(n'>8\) and the conditional constant \(K_W=1\) (at \(n'=10\), \(W=10/9>1\)). The sharp proof is an elementary upper bound \(W(g)\le 2n'/(n'+3)<2\) for every monomial and every mean-zero coarse function. Exact seam spectra and a dense reflection-positive common-mode counterexample are also certified. All statements are for the non-gauge product-Gaussian testbed only; actual 4D SU(2) Wilson weighted coherence, common-mode elimination, and seam inputs remain open.

## 1. Testbed and exact weighted formulas

Each coarse path \(e=(z,\mu)\) has two independent half-link sites at fine positions \(2z\) and \(2z+e_\mu\) and iid standard Gaussian variables; coarse variables \(c_e\) and Hermite monomials \(\mathrm{He}_\alpha(c)=\prod_e \mathrm{He}_{m_e}(c_e)\) have \(p_e=2^{-m_e}\le1/2\), \(p_A=\prod_{e\in A}p_e\), \(\alpha!=\prod_e m_e!\). For a cube anchor \(x\) on a no-wrap legal torus, let \(N_I\) be the number of anchors with an edge of the support \(S\) fully inside; for nonempty \(A\), let \(c_{A,\sigma}=N_{A,\sigma}\) count anchors with cut set exactly \(A\), signs \(\sigma\), and no edge fully inside, \(N_A=\sum_\sigma c_{A,\sigma}\), \(C=\sum_{A\ne\emptyset}N_A\). Anchors cutting no edge and containing no edge contribute zero.

The exact weighted identities are
\[
D_{\rm coh}=\alpha!\sum_{A\ne\emptyset}p_A(1-p_A)N_A,\qquad
S=\sum_{A\ne\emptyset}\Big(p_A\sum_\sigma c_{A,\sigma}^2-p_A^2N_A^2\Big),
\]
\[
T_0=N_I+\sum_{A\ne\emptyset}(1-p_A)N_A,\qquad
R_{\rm coh}=\frac{S}{\sum_A p_A(1-p_A)N_A},\qquad
L=\frac{D_{\rm coh}/\alpha!}{T_0},\qquad
W=\frac{S}{n'^2T_0}.
\]
Distinct multi-indices \(\alpha\) are orthogonal in numerator and denominator, so \(\sup_g W(g)=\sup_\alpha W(\mathrm{He}_\alpha)\).

## 2. Exact counterexample: the 8-edge two-shell star

Take \(S=\{(0,\mu):\mu=0,1,2,3\}\cup\{(-e_\mu,\mu):\mu=0,1,2,3\}\) with all \(m_e=1\), \(p_e=1/2\). Its fine half-sites along each axis \(\mu\) are \(\{-2e_\mu,-e_\mu\}\) and \(\{0,+e_\mu\}\).

For every even \(n'\ge4\), direct cube-anchor classification gives exactly eight admissible single-edge cut states, each with one sign and \(N_{A,\sigma}=n'^3\) anchors; every opposite-sign cut cube contains the neighbouring edge fully inside. Hence \(C=8n'^3\), \(N_A=n'^3\), \(c_{A,\sigma}=n'^3\), and the inside-anchor count is \(N_I=n'^3(n'+4)=n'^4+4n'^3\). Therefore
\[
D_{\rm coh}/\alpha!=8\cdot\tfrac14 n'^3=2n'^3,\qquad
S=8\cdot\tfrac14 n'^6=2n'^6,\qquad
T_0=n'^3(n'+4)+8\cdot\tfrac12 n'^3=n'^3(n'+8),
\]
\[
R_{\rm coh}=n'^3,\qquad
L=\frac{2}{n'+8},\qquad
W=\frac{2n'}{n'+8}.
\]

**Consequences.** Lemma L (\(L\le1/n'\)) fails for every \(n'>8\) since \(2/(n'+8)>1/n'\). The weighted ratio exceeds \(1\) for every \(n'>8\); at \(n'=10\), \(W=10/9>1\) and \(L=1/9>1/10\). As \(n'\to\infty\), \(W\uparrow2\), so the sharp weighted constant is at least \(2\). At \(n'=8\), \(W=1\) and \(L=1/8\); at \(n'=4,6\), \(W=2/3,6/7\).

## 3. Sharp upper bound and proof of \(K_W^*=2\)

**Theorem.** For every finite support \(S\), every Hermite multi-index \(m_e\ge1\), every legal even \(n'\ge2\), and every mean-zero coarse \(g\),
\[
W(g)\le\frac{2n'}{n'+3}<2.
\]
Together with the star lower bound \(2n'/(n'+8)\to2\), this gives \(K_W^*=2\) in the product-Gaussian testbed, sharp as a supremum.

**Proof (monomial \(\mathrm{He}_\alpha\)).** Put \(M_A=\max_\sigma c_{A,\sigma}\) and \(T_A=p_A\sum_\sigma c_{A,\sigma}^2-p_A^2N_A^2\).

1. *Termwise bound.* For fixed \(e\in A\) and sign \(\sigma_e\), raw cubes cutting \(e\) with that sign form a three-dimensional slice of exactly \(n'^3\) anchors. Admissible cubes are a subset, so \(M_A\le n'^3\). Since \(\sum_\sigma c_{A,\sigma}^2\le M_AN_A\) and \(N_A^2\ge M_AN_A\),
   \[
   T_A\le p_A(1-p_A)M_AN_A\le\frac14M_AN_A\le\frac{n'^3}{4}N_A.
   \]
   Summing gives \(S\le(n'^3/4)C\).

2. *Denominator bound.* Since \(p_A\le1/2\), \(T_0\ge N_I+C/2\).

3. *Incidence lemma.* \(C(n'-1)\le8N_I\). For each admissible cut anchor \(x\), choose a cut edge \(e\in A_x\). Moving the cube inward across the cut boundary by \(k=1,\dots,n'-1\) steps gives \(n'-1\) distinct anchors \(y_k=x\pm k e_\mu\), each containing both half-sites of \(e\) and hence counted in \(N_I\). This yields \(C(n'-1)\) pairs \((x,y)\). Fix an inside anchor \(y\). If \(y\) received pairs from \(x=y+k e_\mu\) and \(x'=y+k'e_\mu\) with \(0<k<k'\le n'-1\), then \(x\) cuts an edge \(e'\) inside \(y\) at the boundary plane \(y_\mu+k\), while the edge \(e''\) cut by \(x'\) lies at the lower plane \(y_\mu+k'<y_\mu+k\) with both half-sites inside \(x\) (because \(k'<n'\)); then \(x\) would contain \(e''\) fully and would not be admissible. The same argument applies to the opposite orientation. Thus at most one \(k\) occurs per signed axis direction; there are \(8\) signed coordinate directions, so each \(y\) receives at most \(8\) pairs. This proves the lemma.

4. *Algebra.*
   \[
   W=\frac{S}{n'^2T_0}\le\frac{n'^3C/4}{n'^2(N_I+C/2)}
   =\frac{n'C}{4N_I+2C}
   \le\frac{n'\cdot8N_I/(n'-1)}{4N_I+16N_I/(n'-1)}
   =\frac{2n'}{n'+3}<2.
   \]
The upper bound holds for every monomial; orthogonal \(\alpha\)-sectors extend it to all mean-zero coarse \(g\). \(\square\)

At finite \(n'\), the testbed bracket is \(2n'/(n'+8)\le W_{n'}(\text{star})\le K_W(n')\le2n'/(n'+3)\).

**Transport consequence (testbed only).** The exact fibre sandwich \(\kappa\le\alpha_D W/n'^2\) with \(W\le2\) and product-Gaussian \(\alpha_D=1\) gives \(\kappa\le2/n'^2\); for \(n'=2n_{j-1}\), \(\kappa\le1/(2n_{j-1}^2)\).

## 4. Common-mode elimination and seam spectra

- **Common-mode obstruction.** The dense reflection-positive Gaussian family has \(R_{\rm coh}=3N(N-V)/(3N-V)\), e.g. \(720/47\) at \(N=16,V=1\), and on fixed-aspect 4D tori \(R_{\rm coh}/n'^3\to\infty\) like \(\Theta(n')\) (i.e. \(R_{\rm coh}=\Theta(n'^4)\)). Hence incidence, reflection positivity and bounded covariance alone cannot yield \(O(1)\) weighted coherence; pathwise product structure or Wilson-specific common-mode/seam control is essential.
- **Seam polynomials.** Closed-link fixed-cube row sum \(W_{\rm actual}(n')=64n'^3-216n'^2+248n'-97\) gives \(47,1535,7439,20831,44783\) at \(n'=2,4,6,8,10\); per-offset \(R_w(n')=(n'-1)^4-(n'-2)^4=4n'^3-18n'^2+28n'-15\) gives \(65\) at \(n'=4\).
- **16-offset shift matrix.** For \(M_{w,w'}=M_{|w\oplus w'|}\) on \((\mathbb Z_2)^4\) with \(M_k=n'^k(n'-1)^{4-k}-(n'-2)^4\), the exact Walsh eigenvalues are
  \[
  \lambda_0=(2n'-1)^4-16(n'-2)^4,\qquad
  \lambda_j=(-1)^j(2n'-1)^{4-j}\quad(1\le j\le4),
  \]
  with multiplicities \(\binom4j\). At \(n'=4\): \((2145,-343,49,-7,1)\). The exact trace \(16M_0\), determinant \(\lambda_0(2n'-1)^{28}\), and inertia \((8\text{ positive},8\text{ negative},0\text{ zero})\) are certified for \(n'=4,6,8,10\). The matrix is symmetric indefinite.

## 5. Certified computation and corruption tests

The self-contained pure-Python standard-library certificate (`certify.py`, exact `Fraction` arithmetic, deterministic, no file reads) verifies inherited weighted formulas, the star closed form, all proof identities on structured and dense supports, seam polynomials and the exact 16-offset Walsh diagonalization, dense-RP arithmetic, and deliberate corruption tests. Output: **234 PASS / 0 FAIL**, **5/5 corruption tests detected** (tampering the \(n'=10\) star value, \(n'=8\) inside count, seam eigenvalue sign, term bound coefficient, and seam polynomial coefficient are all rejected).

## 6. Scope and open inputs

Everything above is an exact theorem or finite exact arithmetic certificate for the 4D straight-path product-Gaussian block-average testbed. It does not prove actual 4D SU(2) Wilson weighted coherence `(W)`, common-mode elimination `(CM)`, seam orthogonality/summability `(SO)`, a uniform fibre margin, or a mass gap; those actual-Wilson targets remain open. Earlier proposed Lemma L and the conditional constant \(K_W=1\) are refuted in the testbed; the corrected sharp testbed constant is \(K_W^*=2\).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
