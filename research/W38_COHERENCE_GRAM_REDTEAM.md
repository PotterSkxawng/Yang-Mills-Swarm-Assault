# Product-Gaussian coherence Gram: cross-\(A\) audit, exact constants, and weighted/seam transport

**Scope and labels.** `PROVED` = complete elementary proof or exact certified identity; `PROOF SKETCH WITH GAPS`; `COUNTEREXAMPLE`; `OPEN`. All statements below concern the finite-dimensional/infinite-chaos 4D product-Gaussian straight-path block-average model or exact algebra for coarse blocks. They are **not** actual 4D SU(2) Wilson theorems; actual-Wilson coherence, fibre margin, weighted coherence and M2 remain `OPEN`.

## 1. Full product-Gaussian Gram formula (`PROVED`)

Per coarse path \(e\), let \(\phi_{e,0},\phi_{e,1}\) be iid \(N(0,1)\) and \(c_e=(\phi_{e,0}+\phi_{e,1})/\sqrt2\), \(d_e=(\phi_{e,1}-\phi_{e,0})/\sqrt2\). For a Hermite multi-index \(\alpha=(m_e)_{e\in S}\), \(\|He_\alpha\|^2=\alpha!=\prod m_e!\), set \(p_e=2^{-m_e}\), \(\lambda_e=2^{-m_e/2}\). For cube anchor \(x\), \(A\) is the set of cut edges (exactly one half-link site inside), \(I\) the inside edges, \(O=S\setminus(A\cup I)\); \(w_x(He_\alpha)=0\) if \(I\ne\emptyset\). With \(u_{e,\pm}=\phi_{e,1},\phi_{e,0}\),
\[
W_{A,\sigma}=w_x(He_\alpha)
=\Big(\prod_{e\in A}\lambda_e He_{m_e}(u_{e,\sigma_e})\Big)\prod_{f\in O}He_{m_f}(c_f)
-\Big(\prod_{e\in A}\lambda_e^2\Big)He_\alpha(c),\qquad W_{A,\sigma}=T_{A,\sigma}-C_A .
\]
This has **two** product terms (global coarse projection \(P=I-Q\)); it is not the per-edge tensor product \(\prod_{e\in A}(\lambda_eHe_{m_e}(u_e)-\lambda_e^2He_{m_e}(c_e))\). For \(\alpha=(1,1)\), \(A=\{e,f\}\), the true polynomial is \(\frac14(\sigma d_ec_f+\tau c_ed_f+\sigma\tau d_ed_f)\) with norm\(^2\) \(3/16\) and cross-sign inner product \(-1/16\); the per-edge tensor product is \(\frac{\sigma\tau}{4}d_ed_f\) with norm\(^2\) \(1/16\).

For nonempty \(A,B\subseteq S\) and signs \(\sigma,\tau\),
\[
\boxed{\ \langle W_{A,\sigma},W_{B,\tau}\rangle
=\alpha!\Big(\prod_{e\in A\cup B}p_e\Big)
\Big[\mathbf 1_{\{\sigma=\tau\ \mathrm{on}\ A\cap B\}}-\prod_{e\in A\cap B}p_e\Big].\ }
\tag{1}
\]
*Proof.* Expand into \(\langle T_A,T_B\rangle-\langle T_A,C_B\rangle-\langle C_A,T_B\rangle+\langle C_A,C_B\rangle\). Per edge, \(\|He_m(u_\pm)\|^2=m!\), \(\langle He_m(u_\sigma),He_m(c)\rangle=\lambda_em!\), and \(\langle He_m(u_+),He_m(u_-)\rangle=0\) give \(\langle T_A,T_B\rangle=\alpha!P(A\cup B)\mathbf1_{\rm compat}\), while each of the other three terms equals \(\alpha!P(A\cup B)\). QED.

**Consequences.**
- \(A\cap B=\emptyset\Rightarrow\langle W_{A,\sigma},W_{B,\tau}\rangle=0\). However, \(A\ne B\) with \(A\cap B\ne\emptyset\) is **not** orthogonal: for \(\alpha=(1,1)\), \(\langle W_{e,+},W_{ef,++}\rangle=+1/8\), \(\langle W_{e,+},W_{ef,--}\rangle=-1/8\). Thus the claim \(A\ne A'\Rightarrow\) orthogonal blocks is false; the "sign-Gram" upper bound obtained by dropping cross-\(A\) terms is not a valid proof as written.
- Exact \(\mathbb Q(\sqrt2)\) Wick-polynomial arithmetic confirms (1) for single-edge \(m=1..4\) and two-edge \((m_1,m_2)=(1,1),(2,1)\) across all sign/cut states.

## 2. Product-Gaussian coherence: proven bounds and exact subclasses

Define \(R_{\rm coh}(g)=\|\sum_xw_x(g)\|^2/\sum_x\|w_x(g)\|^2\).

- **Upper bound (`PROVED`, all chaos):** \(R_{\rm coh}(g)\le2n'^3\) for every mean-zero coarse \(g\). In the fine Wick basis, any monomial containing a fibre factor \(d_e^{b_e}\) (\(b_e>0\)) has cube support contained in the \(2n'^3\) cut anchors of \(e\); orthogonality plus Cauchy-Schwarz gives the bound. The Hermite multi-index sectors \(\alpha\ne\beta\) are orthogonal, so the bound covers all chaos and superpositions.
- **Lower bound:** single-edge \(He_m(c_e)\) gives \(R_{\rm coh}/n'^3=(2^m-2)/(2^m-1)\nearrow1\) (`PROVED`, all \(m\)); any single-path function has \(R_{\rm coh}\le n'^3\) with supremum \(n'^3\) (`PROVED`).
- **Collinear adjacent pair (`PROVED`):** \(R_{\rm coh}=n'^3\) exactly for all Hermite degrees \(m_1,m_2\ge1\): only one outer cut face of each path survives (the other face contains the neighboring path inside), and the surviving cut sets are disjoint.
- **Aligned transverse pair (`PROVED` formula):** with \(p=2^{-m_1},q=2^{-m_2},t=(n'-2)n'^2,x=2n'^2\),
  \[
  Q=2x^2[p(1-2p)+q(1-2q)]+2t^2pq(1-2pq)+4xtpq[(1-2p)+(1-2q)],\quad
  D=2x[p(1-p)+q(1-q)]+2tpq(1-pq),
  \]
  \(R_{\rm coh}=Q/D\). For \((1,1)\): \(R_{\rm coh}/n'^3=2(n'-2)^2/[n'(3n'+10)]\), giving \(1/11,4/21,9/34\) at \(n'=4,6,8\) and limit \(2/3\); at \(n'=32\) it is \(225/424<1\). The claimed \(C=2\) formula \(2(1-2/n')^2/(1+14/n')\) and the \(n'=32\) value \(225/184>1\) are arithmetic errors (`COUNTEREXAMPLE`). The closed formula is verified against enumeration at \(n'=6\) and stays \(\le n'^3\) for \(n'=4..64,m_i\le20\) (worst \(0.808266\)).
- **Exact screens (`PROVED` finite certificates):** exhaustive \(n'=4\) pair geometries and 27-81 degree tuples on 58 local triple/quad supports, plus 150 random 3-6-edge supports, give maximum exactly \(n'^3\) only on collinear saturations; best non-saturating value \(0.951754\) (three collinear edges plus one perpendicular, \(m=(2,2,2,2)\)). No counterexample to \(C=1\) found.
- **Status of sharp \(C_*\):** \(1\le C_*\le2\); the inherited proof of \(C_*=1\) relies on the false cross-\(A\) orthogonality, so full-space \(C_*\) is `OPEN` in \([1,2]\) (repaired reduction supplied in the private report; all exact evidence is consistent with \(C_*=1\)).

## 3. Weighted coherence, seam offsets, common-mode, and M2 transport

- **Fibre-factor sandwich (`PROVED`):** for positive block \(T=\begin{pmatrix}A&C\\C^*&D\end{pmatrix}\), \(\Lambda=\|C^*A^{-1/2}\|^2\), \(W=n'^2\Lambda\), \(\kappa=\|A^{-1/2}CD^{-1}C^*A^{-1/2}\|\), \(\tau=\lambda_{\max}(D)\), \(\alpha_D=\lambda_{\min}(D)^{-1}\),
  \[
  W/\tau\le W/c_0^{\rm vol}\le n'^2\kappa\le\alpha_D W\le\alpha W,\qquad c_0^{\rm vol}=(L/n)^4.
  \]
  Scalar blocks saturate; \(S_1\) (\(A=1,C=1/n',D=1/n'^2\)) and \(S_2\) (\(A=1,C=1,D=n'^2\)) show none of the factors can be dropped. Thus \((W)\) plus uniform \(\alpha_D\) implies M2, and M2 implies \((W)\) with \(K_W\le c_0^{\rm vol}K_{M2}\).
- **Consumer transport (`PROVED-CONDITIONAL`):** uniform \(R_{\rm coh}\le Cn'^3\) plus \(\alpha_D\le(1-\delta)C_A^0\) gives \(\kappa_j\le C(1-\delta)C_A^0/(2n_{j-1})\), \(K_2=C(1-\delta)C_A^0/2\). Actual Wilson inputs remain `OPEN`.
- **Seams (`PROVED`):** cut anchors per fixed path \(2n'^3\) (\(n'^3\) per sign); same-offset overlap row \(R_w=(n'-1)^4-(n'-2)^4=4n'^3-18n'^2+28n'-15\); fixed-cube cross-offset row sum \(W_{\rm actual}=64n'^3-216n'^2+248n'-97\) (\(47,1535,7439,20831\) at \(n'=2,4,6,8\)); raw union \((2n'-1)^4-(2n'-4)^4\) gives \(2145\ne1535\) at \(n'=4\) and is not the fixed-cube row sum.
- **Wilson \(V_2\) (`PROVED` arithmetic):** \(R^{(2)}=n'^2(2n'^2-2n'+1)/(2n'-1)<n'^3\) with ratio \(25/28,113/120,481/496\) at \(n'=4,8,16\); \(q_2=(2n'^2-2n'+1)/[128(n'+1)(n'+3)]\to1/64\) (\(5/896\) at \(n'=4\)). Wilson leading channel thus forces only \(C\ge1\).
- **Common-mode counterexample (`PROVED` exact, non-Wilson class):** for dense reflection-positive Gaussian \(G=I_{2N}+N^{-1}J_{2N}\) with constant coarse mode and balanced \(M\) cubes of \(V\) blocks, \(R_{\rm coh}=3M(N-V)/(3N-V)\); on bounded-aspect 4D block cubes \(R_{\rm coh}/n'^4\to180/47\) and \(R_{\rm coh}/n'^3\to\infty\). Common-mode elimination/seam Gram control is the missing hypothesis.

**Credits/context.** External comparator context only (no 4D weak-coupling input): 2D SU(N) LSI (Piazza-Shen), 3D SU(2) transfer/purity results (Francescato, unrefereed), Shoal verification protocol, October 2026 existence-only Lean package, and cite-only unlicensed repositories; no external files copied. Actual 4D SU(2) Wilson existence/mass-gap remains open.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
