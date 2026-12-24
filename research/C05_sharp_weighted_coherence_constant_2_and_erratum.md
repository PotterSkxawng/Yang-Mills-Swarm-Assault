# Sharp weighted coherence constant 2 in the 4D product-Gaussian block-average testbed: repaired proof and erratum

## Summary

In the 4D straight-path `b=2` product-Gaussian block-average testbed, the sharp weighted coherence constant is exactly
\[
K_W^*=\sup_{n',\,g\ne0,\ \mathbb E g=0} W(g)=2,\qquad
W(g)=\frac{\|\sum_x w_x(g)\|^2}{n'^6 A(g)},
\]
where \(A(g)=E'_{n'}(g\circ c)\) and \(w_x(g)=PP'_x(g\circ c)\). The supremum is not attained at finite \(n'\). The matching lower bound is an 8-edge two-shell star on four coordinate axes: for every legal even \(n'\ge4\), \(W=2n'/(n'+8)\to2\), which also refutes the previously proposed geometric bound \(L\le1/n'\) for all \(n'>8\) and the conditional constant \(K_W=1\).

This report adjudicates a conflict between two earlier preprints/research reports on the same testbed. One proved \(2\le K_W\le12/5\) using the full cross-\(A\) Gram numerator; another claimed the sharp \(W\le2n'/(n'+3)<2\) but evaluated the weighted numerator with a diagonal-only formula that omits cross-\(A\) Gram terms (and checked the superseded 4-star value \(1048591/1572608\) in place of the correct \(1044495/1572608\)). Its printed proof is therefore invalid as written, although its constant is correct. We give a short repaired proof that avoids the numerator: combining \(D\le C/4\), \(T_0\ge N_I+C/2\) and the incidence bound \(C(n'-1)\le8N_I\) yields \(L\le2/(n'+3)\); paired with the already-proved sharp full-Gram bound \(R_{\rm coh}(g)\le n'^3\) and the exact identity \(W=R_{\rm coh}L/n'^2\), this gives \(W(g)\le2n'/(n'+3)<2\) for every mean-zero coarse \(g\). Thus \(K_W^*=2\), sharp as a supremum, and the weaker \(12/5\) bound is superseded.

All statements are for the non-gauge 4D straight-path product-Gaussian testbed only. Actual 4D SU(2) Wilson coherence, weighted coherence, common-mode elimination, seam inputs, M2 transport and mass gap remain open; the exact non-lift obstruction and the missing Wilson inputs are recalled.

## 1. Testbed and exact full-Gram weighted identities

Each coarse path \(e\) has two independent standard normal half-link variables; coarse variables \(c_e\) and Hermite monomials \(\mathrm{He}_\alpha(c)=\prod_e \mathrm{He}_{m_e}(c_e)\) have \(p_e=2^{-m_e}\le1/2\), \(p_A=\prod_{e\in A}p_e\), \(\alpha!=\prod_e m_e!\). For a cube anchor \(x\) on a legal no-wrap torus, let \(N_I\) count anchors containing an edge of the support \(S\) fully inside; for nonempty cut sets \(A\), let \(c_{A,\sigma}=N(A,\sigma)\) count anchors cutting exactly \(A\) with signs \(\sigma\) and no edge inside, \(N_A=\sum_\sigma c_{A,\sigma}\), and \(C=\sum_{A\ne\emptyset}N_A\).

The exact cross-\(A\) Gram identity (full Gram, no orthogonality assumed) is
\[
\frac{\langle W_{A,\sigma},W_{B,\tau}\rangle}{\alpha!}
=p_{A\cup B}\,\mathbf 1\{\sigma=\tau\text{ on }A\cap B\}-p_Ap_B .
\]
Hence the full-Gram numerator, diagonal denominator, denominator scale and weighted functional are
\[
\frac{N}{\alpha!}=\sum_{(A,\sigma),(B,\tau)}c_{A,\sigma}c_{B,\tau}\big[p_{A\cup B}\mathbf 1_{\rm agree}-p_Ap_B\big],
\]
\[
\frac{D}{\alpha!}=\sum_{A\ne\emptyset}p_A(1-p_A)N_A,\qquad
T_0=N_I+\sum_{A\ne\emptyset}(1-p_A)N_A,
\]
\[
R_{\rm coh}=\frac{N}{D},\qquad L=\frac{D}{T_0},\qquad W=\frac{N}{n'^2 T_0}=\frac{R_{\rm coh}L}{n'^2}.
\]
Distinct Hermite multi-indices are orthogonal in numerator, \(D\) and \(T_0\), so \(R_{\rm coh}\), \(L\) and \(W\) are weighted averages over monomials; it suffices to prove bounds for monomials.

## 2. Erratum: the diagonal-only numerator and the old 4-star value

The earlier certificate computed only
\[
S_{\rm diag}=\sum_{A\ne\emptyset}\Big(p_A\sum_\sigma c_{A,\sigma}^2-p_A^2N_A^2\Big),
\]
omitting cross-\(A\) terms whenever cut sets overlap. For the 4-star at \(n'=4\) the four singleton states of count \(64\) and the all-four state of count \(1\) have incompatible signs on shared edges, producing the exact cross-\(A\) contribution \(-n'^3/4=-16\). Thus
\[
\frac{N}{\alpha!}=n'^6-\frac{n'^3}{4}+\frac{15}{256},\qquad
\frac{D}{\alpha!}=n'^3+\frac{15}{256},\qquad
T_0=n'^4+2n'^3-\frac{1}{16},
\]
and
\[
R_{\rm coh}=\frac{n'^6-n'^3/4+15/256}{n'^3+15/256},\qquad
W=\frac{n'^6-n'^3/4+15/256}{n'^6+2n'^5-n'^2/16}.
\]
At \(n'=4\) the correct values are \(R_{\rm coh}=1044495/16399\) and \(W=1044495/1572608\); the diagonal-only formula returns \(1048591/1572608\). At \(n'=6,8\) the correct \(W\) values are \(3976709/5308224\) and \(67076111/83885056\), versus the diagonal-only \(3981317/5308224\) and \(67108879/83885056\). The earlier claim \(S\le(n'^3/4)C\) was proved only for \(S_{\rm diag}\); positive compatible cross-\(A\) terms are not controlled by that termwise argument, so the printed proof of \(W\le2n'/(n'+3)\) is invalid. The star8 computations are unaffected because its eight single-cut states are pairwise disjoint.

## 3. Repaired proof of the sharp upper bound

**Theorem.** For every finite support \(S\), every Hermite multi-index \(m_e\ge1\), every legal even \(n'\ge2\) and every mean-zero coarse \(g\),
\[
W(g)\le\frac{2n'}{n'+3}<2.
\]

**Proof.** Let \(C=\sum_A N_A\).

1. Since \(p_A=\prod_{e\in A}2^{-m_e}\le1/2\), we have \(p_A(1-p_A)\le1/4\), so \(D/\alpha!\le C/4\).
2. Since \(1-p_A\ge1/2\), we have \(T_0\ge N_I+C/2\).
3. **Incidence \(C(n'-1)\le8N_I\).** For each admissible cut anchor \(x\) choose one cut edge \(e\in A_x\), with axis \(\mu\) and sign \(\sigma_e\). Moving the cube anchor inward along \(\mu\) by \(k=1,\dots,n'-1\) unit steps produces \(n'-1\) distinct anchors each containing both half-sites of \(e\), hence inside anchors counted by \(N_I\). This yields \(C(n'-1)\) ordered pairs \((x,y)\). Fix an inside anchor \(y\) and one of the eight signed axis directions. At most one admissible cut anchor can charge \(y\) along that direction: if \(x_s=y-s e_\mu\) and \(x_t=y-t e_\mu\) with \(1\le s<t\le n'-1\) both cut edges along that axis with the matching orientation, the cut edge of \(x_t\) has its inside interval starting at \(x_t+e_\mu\) of longitudinal length \(n'-1\); since \(s<t\), \(x_s\) lies strictly between \(x_t+e_\mu\) and \(y\), so cube \(x_s\) contains that edge fully, contradicting admissibility. Thus each \(y\in N_I\) receives at most \(8\) pairs and \(C(n'-1)\le8N_I\).

Therefore
\[
L=\frac{D}{T_0}\le\frac{C/4}{N_I+C/2}=\frac{C}{4N_I+2C}
\le\frac{8N_I/(n'-1)}{4N_I+16N_I/(n'-1)}=\frac{2}{n'+3}.
\]
Using the already-proved full-Gram bound \(R_{\rm coh}(g)\le n'^3\) for every mean-zero coarse \(g\) and every order,
\[
W(g)=\frac{R_{\rm coh}(g)L(g)}{n'^2}\le\frac{n'^3}{n'^2}\cdot\frac{2}{n'+3}=\frac{2n'}{n'+3}<2.
\]
\(\square\)

## 4. Sharpness and finite-\(n'\) boundary

Take the 8-edge two-shell star \(S=\{(0,\mu):\mu=0,1,2,3\}\cup\{(-e_\mu,\mu):\mu=0,1,2,3\}\) with all \(m_e=1\). For every legal even \(n'\ge4\), its only admissible cut states are eight single-edge cuts of count \(n'^3\) with pairwise disjoint cut sets, and \(N_I=n'^3(n'+4)\). Hence
\[
R_{\rm coh}=n'^3,\qquad L=\frac{2}{n'+8},\qquad W=\frac{2n'}{n'+8}\xrightarrow[n'\to\infty]{}2,
\]
with values \(2/3,6/7,1,10/9,6/5\) at \(n'=4,6,8,10,12\). Thus \(L>1/n'\) and \(W>1\) for every \(n'>8\) (at \(n'=10\), \(L=1/9>1/10\) and \(W=10/9\)), refuting the geometric bound \(L\le1/n'\) and the conditional constant \(K_W=1\). Together with the upper bound \(W<2\), this proves \(K_W^*=2\), not attained at finite \(n'\).

For the adjacent collinear pair at \(n'=2\), exact enumeration gives \(R_{\rm coh}=24/11=(3/11)n'^3\), \(W=1/10\), \(L=11/60\); for \(n'=4,6\), \(R_{\rm coh}=n'^3\). Thus sharpness \(R_{\rm coh}=n'^3\) requires \(n'\ge3\) (for even cube side, \(n'\ge4\)).

## 5. Remaining scope: actual 4D SU(2) Wilson

For actual 4D SU(2) Wilson block averages, all-\(g\)/all-order \(R_{\rm coh}\le Cn'^3\), weighted \((W)\), seam/common-mode elimination and uniform fibre margins remain **open**. The product-Gaussian mechanism does not lift as written: pathwise product coordinates, exact Hermite scaling and cut-state sufficiency fail for shared Haar links and plaquettes; the old A-seam orthogonality is already false in the testbed (\(\langle W_{e,+},W_{ef,++}\rangle=1/8\)); and a dense reflection-positive common-mode Gaussian family has exact \(R_{\rm coh}=3N(N-V)/(3N-V)\) (\(720/47\) at \(N=16,V=1\)), growing as \(\Theta(n'^4)\), so positivity, reflection positivity and bounded covariance alone cannot yield \(Cn'^3\). The leading Wilson \(V_2\) channel has exact ratio \(R_{\rm coh}^{(2)}/n'^3=1-(n'-1)/[n'(2n'-1)]\to1\) and weighted quotient \(q_2=(2n'^2-2n'+1)/[128(n'+1)(n'+3)]\to1/64\), forcing \(C\ge1\) but not bounding all \(g\). No actual-Wilson counterexample is claimed.

## 6. Verification

All exact checks are pure Python 3 standard-library `fractions.Fraction`, deterministic, on the cube-anchor geometry. The audit script logs 49 PASS / 0 FAIL: full-Gram versus diagonal-only 4-star at \(n'=4,6,8\); star8 laws and Lemma L violation at \(n'=10\); collinear boundary; single-edge sharpness; \(V_2\) arithmetic; seam row sums \(T_{\rm full}(n')=64n'^3-216n'^2+248n'-97\), \(R_w(n')=4n'^3-18n'^2+28n'-15\) and \(16R_w<T_{\rm full}\); dense reflection-positive value \(720/47\); cross-\(A\) Gram \(1/8\); and the repaired \(K_W=2\) chain on 106 exact configurations at \(n'=4,6\) (zero violations of \(D\le C/4\), \(T_0\ge N_I+C/2\), incidence, \(L\le2/(n'+3)\), \(W=R_{\rm coh}L/n'^2\), \(W\le2n'/(n'+3)\)). Read-only cross-checks confirm that the early certificate engine returns \(1048591/1572608\) on the 4-star while the full-Gram engine returns \(1044495/1572608\).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
