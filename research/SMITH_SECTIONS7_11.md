# Smith §§7-11 audit - hidden quantitative estimates for E, H1, H2 and a prize-eligible existence proof

**Auditor:** report (auditor) · **Date:** 2026-12-21
**Target:** A. T. Smith, *Construction of four-dimensional quantum Yang-Mills theory, with a conditional mass gap, and a formal companion in Lean* (2026-11-09), TeX in `[internal archive]`.

**Labels:** `QUOTE` = verbatim TeX; `PROVED` = deterministic algebra/statement-level logic rechecked here; `PROOF SKETCH WITH GAPS` = consumer proved only conditional on an unproved/named input or a scope assumption; `OPEN` = not proved; `RED FLAG` = disqualifying or materially misleading for the requested use. Locators are file:line.

---

## 0. Bottom line

1. **No hidden quantitative bound for E was found in §§7-11.** The only E material is §10's fixed-box seed chain, which is already extracted in `SMITH_AUDIT.md`/`E_ROUTES.md`; §10 says explicitly **“This paper does not prove it.”** (`sec09.tex:4362`). Nothing in §§7-9, or in §11, supplies a uniform gap, a thermal trace bound, a uniform free-energy defect bound, or an estimate on \(Z_N(\ell_0),Z_N(2\ell_0)\) usable to discharge E.
2. **No usable H1 estimate at the weak-coupling terminal scale.** §10 contains a genuine block Dobrushin condition (D) and its gauge-aligned variant (D\(_{\rm ga}\)), with explicit covariance constants (Lemma 10.56: prefactor \(4|\mathfrak Q_1|/(1-\bar\alpha)\), exponential rate \(\mu_{\rm D}\); \(C_{\rm CL}=16/(1-\bar\alpha)\)). But Smith proves both fail at small terminal coupling (Remarks 10.57, 10.62), and the Gaussian block-Jacobi benchmark has spectral radius 1 and row sums \(1.6667,2.3049,2.8697\) (Remark 10.63). This is a direct negative result for single-scale terminal Dobrushin / disagreement-percolation H1 routes.
3. **No H2 proof, only reductions/tools.** §10's evolved-form floor R4 and current certificate (Lemma 10.73) are exact deterministic reductions, but the uniform lower bound along evolved orbits remains open (`sec09.tex:4127-4134`). No conditional-expectation/Dirichlet-form inequality of H2 type, and no LSI/Poincaré/tensorization estimate for the Wilson block law, is proved in §§7-11.
4. **Uniform-in-volume constants exist, but are not uniform in the data E needs to vary, and are not quantitative enough.** §§7-8 repeatedly give constants independent of cutoff \(N\), volume, and probes for **fixed** \(G,\rho,L,h\), dictionary and test data (`sec06.tex:131-135`, `sec06.tex:2584-2587`, `sec07.tex:258`, `sec07.tex:506-508`, `sec07.tex:1909`). They can be repurposed as existence-side estimates, but they are unspecified, depend on \(h\) and on the dictionary/SP constants, and say nothing about a transfer-matrix gap or partition-function ratio.
5. **Prize-eligibility: RED FLAG.** Existence is subsequential and conditional on the paper's Bałaban input, the RG trajectory theorem, and (SP); OPE additionally on unproved **(I1)**; stress tensor on unproved **(I2)**; \(O(4)\) covariance on the scalar sector, clustering, Wightman reconstruction, and spectral gap all require unproved **Hypothesis 10.16** (equivalently the mass gap/E). OS axioms E0′, E2, E3, translations/B\(_4\) and the OS semigroup are the only unconditional conclusions, and 4D Wightman/Clay requirements (E1, E4, full covariance, sharp-time fields) are not reached unconditionally.
6. **Generic tools worth banking (conditional use only):** cross-ratio TV contraction \(\tanh(\Delta/4)\) and maximal-correlation tensorization \(\sqrt{uv}\) independent of factor count (Lemmas 10.5-10.6); whole-colour column contraction with no volume factor (Theorem 10.12, explicit \(\tau_\beta,\gamma,\Gamma,\rho_N\)); path-influence/log-density bounds uniform in \(N,k,V\) (but conditional on BR1/BR3 readings); the averaged UV bound with \(m_{\rm h}\) independent of \(N,t\), profiles (conditional on BR1/BR3, plaquette marks only); exact current certificate (Lemma 10.73).

---

## 1. Exact claims and statement-level audit, by section

### 1.1 §7 - Short-distance behaviour and OPE (`sec06.tex`)

**QUOTE - main theorem (`sec06.tex:68-121`, labels `thm:short-distance`; PDF Theorem 7.1):**
> “Part~(i) uses the averaged localization of Theorem~\ref{s06:thm:averaged-UVL} and no further input. Parts~(ii)--(iv) assume the input (I1) of Theorem~\ref{thm:main}: the joining-scale local-norm form of Remark~\ref{s06:rem:UVL}; the global-spectator form is Lemma~\ref{s06:lem:spectator}.”

Scalar law (`sec06.tex:81-95`):
> “\(S(\cO_{\rm s}(f_{1,r});\cO_{\rm s}(f_{2,r}))=\bar g(r)^4r^{-8}\bigl[\frac{3\dim\g}{\pi^4}\iint f_1(x)f_2(y)|x-y|^{-8}dx\,dy+o(1)\bigr]\)”
> “The same holds at every cutoff \(a\le a_0(r)\) for the marks \eqref{s06:eq:mark}, uniformly in the volume, with \(\bar g(r)\) replaced by \(g(r)\).”

OPE remainder and coefficients (`sec06.tex:104-119`):
> “\(\bigl|S(A\otimes B\,;\Psi_r)-\sum_{d_C\le D}S(C^C_{AB}(r)C;\Psi)\bigr|\le C_{n,\Psi}\bar g(r)^n r^{-d_A-d_B}\).”
> “\(\abs{C^C_{AB}(r)}\le C\,r^{d_C-d_A-d_B}(1+\abs{\log\mu r})^{P_{AB,D}}\).”
> “\(\abs{C^C_{AB}(r)-C^{C,[k]}_{AB}(r)}\le C_k\,g(r)^{k+1}r^{d_C-d_A-d_B}(1+\abs{\log\mu r})^{P_k}\).”

**QUOTE - averaged UV localization (`sec06.tex:2573-2606`, label `s06:thm:averaged-UVL`; PDF Theorem 7.21):**
> “\(\nu_{k+1}\bigl(\mathbf 1_{\Omega^{\rm loc}_{k+1}}|h_k^{\rm lf}|+\mathbf 1_{(\Omega^{\rm loc}_{k+1})^c}|h_k|\bigr)\le C\varpi(2g_k)^{1/2}n_1n_2a_1a_2e^{-\delta_0d_\Xi/s_k}\).”
> “The constants are independent of depth and volume.”
> “These are averaged bounds; no joining-scale conditional insertion norm is asserted here.”

**QUOTE - scalar cutoff theorem (`sec06.tex:2909-2921`, label `s06:thm:scalar`; PDF Theorem 7.25):**
> “For \(r\le r_0\) and \(a\le a_0(r)\), uniformly in the volume,
> \(\Cov_{\mu_N}(F_1,F_2)=g(r)^4r^{-8}\bigl[\frac{3\dim\g}{\pi^4}\iint f_1(x)f_2(y)|x-y|^{-8}dx\,dy+\eta(r,a)\bigr]\),
> where \(|\eta(r,a)|\le C\varepsilon(g(r))+|r^8\mathcal W_a-\frac{3\dim\g}{\pi^4}\iint f_1f_2|x-y|^{-8}|\), which tends to zero as \(r\to0\) and \(a/r\to0\).”

**QUOTE - OPE theorem (`sec06.tex:4763-4789`, label `s06:thm:ope`; PDF Theorem 7.43):**
> “Assume the input (I1) of Theorem~\ref{thm:main}, the joining-scale local-norm assertion of Remark~\ref{s06:rem:UVL}, for the sources and words used in this theorem; the global-spectator form is Lemma~\ref{s06:lem:spectator}.”
> “Then, uniformly in \(a\le a_0(r)\) and in the volume: … \(\abs{\E_\mu[\mathcal R_{AB,D}(r);\Psi]}\le C_{n,\Psi}g(r)^n r^{-d_A-d_B}\); \(\abs{C^C_{AB}(r)}\le C r^{d_C-d_A-d_B}(1+|\log\mu r|)^{P_{AB,D}}\).”

**QUOTE - finite-order matching (`sec06.tex:5005-5013`, label `s06:prop:matching`):**
> “For every \(k\ge0\), uniformly in \(a\le a_0(r)\) and in the volume,
> \(\abs{C^C_{AB}(r)-C^{C,[k]}_{AB}(r)}\le C_k g(r)^{k+1}r^{d_C-d_A-d_B}(1+|\log\mu r|)^{P_k}\).”

**Quantitative running-coupling arithmetic (`sec06.tex:168-185`, Lemma 7.2 / `s06:lem:arith`) - PROVED at algebra level:**
- \(\sum_{i\le k}g_i^\nu\le C_\nu g_k^{\nu-2}\) (\(\nu>2\));
- \(\sum_{i<j}g_k^2\le\kappa_1\log(1+a_-(j-i)/C_0)\), \(\kappa_1=(1+a_-/C_0)/a_-\);
- \(|g(r)^{-2}-\bar g(r)^{-2}|\le C(1+\log(1+\log(1/r)))^{21}\);
- \(\sum_{i<k}g_i^4(1+\log(1/g_i))^q\le C_qg_k^2(1+\log(1/g_k))^q\).
These are running-coupling estimates only; no volume/box-size physical spectral consequence.

**Audit / gaps.**
- **PROOF SKETCH WITH GAPS (scope):** parts (ii)-(iv) explicitly depend on unproved **(I1)**. The averaged localization theorem proves only an averaged bound; it says it asserts **no** joining-scale conditional insertion norm, which is exactly what the OPE proof needs off the small-field/large-field split (`sec06.tex:2602-2604`, `sec06.tex:4802-4806`). Lemma 7.22 gives the global-spectator companion only.
- **Constants:** §7 declares constants \(C,c,\kappa,\delta>0\) depend only on \(G,\rho,L,h\), fixed RG data, the finite dictionary and fixed test data; never on \(N\), volume or \(r\) (`sec06.tex:131-135`). They are **not uniform in \(h\), in the dictionary size, or over \(G,\rho\)**; the error functions \(\varepsilon(g),r_0,r_1,a_0(r)\) are not given numerically. Thus cannot instantiate a quantitative bound for E.
- **No E/H1/H2 content:** §7 estimates only cut-off Schwinger/source cumulants and short-distance Gaussian asymptotics. No partition function, transfer-matrix gap, trace, or Dirichlet-form/covariance-decay estimate. Uniform-in-volume constants here are for local test insertions at fixed \(h\).

---

### 1.2 §8 - Ward identity and stress tensor (`sec07.tex`)

**QUOTE - source condition (SD) (`sec07.tex:213-232`, `s07:def:SD`):**
> “the cutoff cumulants of its smeared fields satisfy the uniform signed cumulant bound with a continuous seminorm on \(\cS(\R^4)\), without any condition on the supports of the tests; the mixed moments satisfy the joint Schwartz bounds, uniformly in the cutoff and in the volume; every fixed-test pairing … converges … and the limits are invariant under translations, covariant under \(B_4\) … and satisfy \(S[\cdots\partial_\mu\cO\cdots]=\partial_{x_\mu}S[\cdots\cO\cdots]\).”

**QUOTE - frame two-point bound (`sec07.tex:249-259`, `s07:thm:S2`):**
> “\(\bigl|\Cov_{\mu_a}(J_C(f_1),J_{C'}(f_2))\bigr|\le C(d_0)\norm{f_1}_{C^1}\norm{f_2}_{C^1}\), uniformly in \(a=a_N\), in the volume and in the member of the family.”

**QUOTE - verification of SD (`sec07.tex:349-370`, `s07:prop:SD`):**
> “Let \(\Phi_1,\dots,\Phi_n\) be fields of the scalar sector, with a test \(f\in\cS(\R^{4n})\), and let \(\Psi\) be a component of the renormalized frame, one of its Ward words or one of its derivative fields. Let \(\Psi\) be inserted at a point which … is at distance at least \(d_0>0\) from the points of \(\Phi_1,\dots,\Phi_n\). Then: (a) the mixed moments … obey the joint Schwartz bounds, uniformly in \(a\), the volume and the member; … In this form, condition (SD) … holds for every list used below.”

Proof bound (`sec07.tex:506-508`):
> “\(\abs{S_a(u_0\otimes\cdots\otimes u_n)}\le K\prod_{j=0}^nw(u_j)\) with \(K\) depending only on \(n\), \(d_0\), \(\ell\) and the list, and not on \(a\), the volume, the member or the positions of the cubes.”

**QUOTE - scope paragraph (`sec07.tex:540-544`):**
> “From here on, in this section and in Section~\ref{sec:euclidean}, a probe of a frame list is a probe whose list consists of fields of the scalar sector. The stress candidates and the Ward words then enter only as single insertions, in the form covered by Proposition~\ref{s07:prop:SD}.”

**QUOTE - conditions CAL, LF, FT (`sec07.tex:1094-1100`, `1766-1774`, `1984-2027`):**
- CAL: “there are three probes \(\pi_1,\pi_2,\pi_3\) of frame lists whose limiting calibration matrix \(\mathbf M=(M_A(\pi_i))_{i,A}\) is invertible.”
- LF: “\(\norm{I_j}_j\le C_6q_jL^{-2j}\norm{I_0}_0\), with \(C_6\) independent of \(N\), of the volume and of \(\chi\).”
- FT1: remainder bound with \(\sum_m|\tau^{(m)}_j|\le C_\varepsilon a^{-\varepsilon}\norm{K_j}_{j+1}/\norm\chi_\infty\), and \(|R_a(\pi)|\le C_{\pi,\eta,\varepsilon}\norm\chi_{C^3}a^{-\varepsilon}[\sum_j L^{(1+\eta)(j+1-N)}\cdots]\).
- FT2: convergence of Ward-word pairings to frame fields and derivative limits.

**QUOTE - verification of FT (`sec07.tex:2098-2108`, `s07:prop:FT`; PDF Prop 8.35):**
> “Assume also the following increment-birth bound on the marked law, the input (I2) of Theorem~\ref{thm:main}:
> \(|\Cov_{\mu_a}(F_\pi,D_j)|\le C_{\pi,\eta}\norm{\chi_{C^3}}L^{(1+\eta)(j-N)}\norm{I_j}_j/\norm\chi_\infty,\quad 0\le j<N\).
> We write it (IB); at \(\chi=0\) read it by linearity. Then Condition (FT) … holds.”

**QUOTE - what (IB) still needs (`sec07.tex:2466-2468`, Remark `s07:rem:IB`):**
> “This is not proved here: the dictionary of Theorem~\ref{s06:thm:ope} is closed under lower mixing with admissible components and does not contain \(\mathcal R_\nu\), and that theorem itself takes the input (I1).”

**QUOTE - high-coefficient producer (`sec07.tex:1888-1910`, `s07:thm:producer`):**
> “\(\norm{I_j}_j\le C_\sharp q_jL^{-2j}\frac{\beta_N}{a}\norm\chi_\infty\), \(C_\sharp=(1+C_P)C_6C_A\); … \(\norm{I_N}_N\le C_\sharp q_N\beta_N a\norm\chi_\infty\), and for every \(\omega<1\) there is \(C_\omega\) with \(\norm{I_N}_N\le C_\omega a^\omega\norm\chi_\infty\) for all \(N\). The constants are independent of \(N\), of the volume and of the probe.”

**QUOTE - Ward theorem (`sec07.tex:2690-2737`, `thm:ward`; PDF Theorem 8.46):**
> “Under the hypotheses of Theorem~\ref{thm:local-fields}(ii) and the input (I2) of Theorem~\ref{thm:main}, that is, the increment-birth bound (IB) assumed in Proposition~\ref{s07:prop:FT} (whence (SD), (CAL), (LF) and (FT) hold …), … there are real numbers \(x,y,z\), equal to the limits of the calibrated coefficients … such that \(T_{\mu\nu}=x A_{\mu\nu}+y\delta_{\mu\nu}A_{\mu\mu}+z\delta_{\mu\nu}S\) …”
Properties: Ward identity on every probe of every **scalar-sector** list; conservation away from insertions; canonical normalization; nontriviality via nonvanishing flux pairing; lattice approximation.

**Audit / gaps.**
- **PROOF SKETCH WITH GAPS:** Theorem 8.46 is explicitly conditional on **(I2)**. Prop FT proves only conditional on (IB); Remark `s07:rem:IB` says the needed OPE for the residual \(\mathcal R_\nu\) is not proved and invokes (I1). No unconditional stress tensor / Ward identity.
- **Scope mismatch / RED FLAG:** (SD) as defined quantifies over all lists of \(\mathfrak D_W\) “without any condition on the supports,” while Prop SD verifies only scalar spectators plus one separated non-scalar/frame/word/derivative insertion, and two reflected frame insertions. The text itself narrows the scope to scalar-sector probes (`sec07.tex:540-544`). So frame-list Ward/covariance claims require extra hypotheses, exactly as Theorem 9.21(iii) later records.
- **Quantitative quality:** calibration matrix invertibility is existence of some \(r_0>0\); its inverse norm \(C_0\) is unspecified (`s07:prop:I20` only \(\norm{\mathbf M_a^{-1}}\le2C_0\)). FT1 is only an \(a^{-\varepsilon}\to0\) statement with unspecified \(C_{\pi,\eta,\varepsilon}\); no rate, no explicit constant, no uniform-in-\(h\)/dictionary estimate. \(C_6\) in LF and \(C(d_0)\) in S2 are unspecified.
- **What is genuinely usable:** the uniform-in-cutoff/volume two-point and mixed-moment bounds (S2, SD, LF) are clean existence-side estimates at fixed \(G,\rho,L,h\), dictionary and tests. They give no gap free energy, no transfer-matrix estimate, no E/H1/H2 improvement.

---

### 1.3 §9 - Euclidean covariance (`sec08.tex`)

**QUOTE - clustering from spectral gap (`sec08.tex:300-317`, `s08:clustering`; PDF Prop 9.13):**
> “Let \(S\) be a translation invariant, \(B_4\)-covariant …, reflection positive Schwinger family … with \(\norm{e^{-tH}(1-P_\Omega)}\le e^{-mt}\), \(m>0\). … (a) There is \(C\) with \(|c(z,g,f)|\le Ce^{-m|z|/2}\) … (b) If \(S\) is moreover \(SO(4)\)-covariant on \(\cS_{\ne}\), … there is \(C\) with \(|c(z,g,f)|\le Ce^{-m|z|}\).”

**QUOTE - main covariance theorem (`sec08.tex:981-1029`, `thm:euclidean`; PDF Theorem 9.21):**
> “(i) For every finite list … every admissible test \(f\), every \(y\in\R^4\) and every \(b\in B_4\): \(S_n(\tau_y(b\cdot f))=S_n(f)\).
> Assume Hypothesis~\ref{hyp:terminal} for (ii)--(iv); it enters only through [F4], and \(m>0\) is the rate there.”
> “(ii) For every finite list of fields of the scalar sector, every \(f\in\cS_{n,\ne}\), every \(y\in\R^4\) and every \(R\in O(4)\), \(S_n(\tau_y(R\cdot f))=S_n(f)\).”
> “(iii) Assume in addition (SD) for lists with two frame insertions and scalar spectators, and that the Ward identity … and condition (AN) hold on the lists consisting of one frame insertion and copies of \(S\). …”
> “(iv) … there is \(C\) with \(|S_{k+n}(\tau_zg\otimes f)-S_k(\tau_zg)S_n(f)|\le Ce^{-m|z|/2}\) … in particular (AN) holds on the lists of the scalar sector. For lists of the scalar sector, … \(|S_{k+n}(\tau_zg\otimes f)-S_k(\tau_zg)S_n(f)|\le Ce^{-m|z|}\) …”

**Audit / gaps.**
- **PROOF SKETCH WITH GAPS:** (ii) scalar-sector \(O(4)\)-covariance, (iv) clustering, and all gap-dependent bounds require **Hypothesis 10.16** (unproved E/mass gap). Nonscalar frame covariance (iii) additionally requires (SD) on two-frame lists, the Ward identity on one-frame+scalar lists, and (AN) - these are not consequences of Theorem 8.46 as stated (which is scalar-sector probes only).
- Only (i) (translations and \(B_4\)) is unconditional (given the existence chain).
- **Constants:** \(C\) in clustering depends on the fixed test/dictionary; no explicit dependence on \(m\) beyond the exponent; no uniform-in-\(h\)/dictionary/box-size estimate. If \(m=m_{\ell_0}\) from E, only qualitative exponential clustering follows.
- **E/H1/H2:** no new estimate for E; no block-law Dobrushin/H1 statement; no Dirichlet/conditional-norm H2 statement.

---

### 1.4 §10 - The mass gap (`sec09.tex`)

#### 1.4.1 Already-known seed/E architecture (quotes for completeness)

**QUOTE - seed open (`sec09.tex:4352-4367`, `s09:rem:seed-input`):**
> “the bound \(D_N(h;\ell_0)\le2/137\) for every \(N\ge K\), or … \(D_\infty(h;\ell_0)<2/137\) … or the one-cutoff bound \(D_K(h;\ell_0)\le3/274\) with \(C_B(\ell_0,h)e^{-dK}\le1/274\) … **This paper does not prove it.**”

**QUOTE - dyadic doubling (`sec09.tex:4157-4169`, `s09:lem:doubling`; PDF Lemma 10.75):**
> “If \(\delta_0=D_N(h;\ell_0)\le s_*\), then, with \(q=C_*\delta_0\), for every \(j\ge0\): (a) \(\delta_{j+1}\le C_*\delta_{j}^2\) and \(0<\delta_j\le C_*^{-1}q^{2^j}\); (b) on the spatial torus \(\mathbb T^{(j)}=(a_N\Z/2^j\ell_0\Z)^3\) … \(\vartheta(2^j\ell_0/a_N)\le\delta_j/4\) and \(\operatorname{gap}(H_{\mathbb T^{(j)}})\ge\ell_0^{-1}\log(1/q)\); (c) if \(j\ge1\), then \(\vartheta(2^{j-1}\ell_0/a_N)\le2\delta_{j-1}\) on \(\mathbb T^{(j)}\).”
Here \(C_*=1708/25\), \(s_*=2/137\), \(C_*s_*=3416/3425<1\).

**QUOTE - seed to hypothesis (`sec09.tex:4304-4329`, `s09:prop:seed`; PDF Prop 10.76):**
> “Put \(q=C_*\sup_{N\ge K}D_N(h;\ell_0)\) and \(m_{\ell_0}=\ell_0^{-1}\log(1/q)\), so that \(m_{\ell_0}\ge\ell_0^{-1}\log(3425/3416)>0\). … (b) … if its sides are \(\ell_N=2^{j_N}\ell_0\) with \(N2^{-j_N}\to0\), then the gap condition … with \(m=m_{\ell_0}\) and the thermal condition … hold. Consequently \(\ker H=\C\Omega\), \(\Delta_\perp\ge m_{\ell_0}\), and Hypothesis~\ref{hyp:terminal} holds.”

**QUOTE - torus equivalence (`sec09.tex:4473-4492`, `s09:lem:seed-torus`; PDF Lemma 10.80):**
> “(a) If \(D_N(h;\ell_0)\le2/137\) for all \(N\ge K\), then … \(\vartheta^{(i)}_N(n)\le4/137\) and \(\operatorname{gap}(H_{\mathbb T_i(\ell_0)})\ge\ell_0^{-1}\log(137/4)\).
> (b) Conversely, suppose … \(\operatorname{gap}(H_{\mathbb T_i(\ell_0)})\ge m\) and \(\vartheta^{(i)}_N(\ell_{\rm ref}/a_N)\le\Theta\). Then \(D_N(h;\ell_0)\le30\Theta e^{-m(\ell_0-\ell_{\rm ref})}\) … as soon as \(\ell_0\ge\ell_{\rm ref}+m^{-1}\log(2055\Theta)\).”

**QUOTE - flux-energy sufficient threshold (`sec09.tex:4527-4542`, `s09:lem:flux-energy`; PDF Lemma 10.82):**
> “If \(\sum_{e\ne0}Z_e(n')/Z_0(n')\le\eta\) for \(n'=n,2n\) on each of the four tori, then \(\mathsf F\le30\eta\); in particular \(\mathsf F\le1/548\) as soon as \(\eta\le1/16440\). If every state of nonzero electric centre flux … has energy at least \(\Delta E\) … this holds when \(\ell_0\Delta E\ge\log(16440(|Z(G)|^3-1)m)\), which for \(G=SU(2)\) is \(\ell_0\Delta E\ge11.65+\log m\).”
(Conservative sufficient statement; `E_ROUTES.md` derives the sharper \(Q_n\le e^{D/8}\) consequence from the corrected twist inequality, with \(6.305+\log\). These are not contradictory; Smith's printed \(\eta\le1/16440\) route is stronger than needed.)

**QUOTE - strong-coupling seed is not proved/used (`sec09.tex:4405-4419`, `s09:rem:seedall`):**
> “one proves, by a strong-coupling comparison whose proof is not included here and on which nothing in this paper depends, that if \(g_0^4\ge64vd_GrD^3/(3c_*)\), then … \(\operatorname{gap}(H_{g_0})\ge\frac{g_0^2}{2}\frac{11}{12}e^{-1/6}c_*\). … This paper does not carry the strong-coupling statement along the trajectory to that coupling; the step between the two is the crossover.”
Status: **OPEN / RED FLAG** if used as input: different model, unproved; Remark 10.79 (`sec09.tex:4452-4470`) says the exact identity \(\widetilde T=MKM\) transfers no cutoff-scale inequality and the low-energy comparison is “not proved here.”

#### 1.4.2 Hidden quantitative estimates in §10 - extracted, with status

**(a) Whole-colour contraction - explicit constants, no volume/colour-class factor.**
**QUOTE (`sec09.tex:618-648`, `s09:thm:torus-color`; PDF Theorem 10.12):**
> “\(\tau_\beta=\tanh(\beta w_\rho/2)\in(0,1)\), \(\gamma_{a,\beta}=-a^{-1}\log\tau_\beta>0\), \(\Gamma_{a,\beta}=(1-\tau_\beta)/a>0\).”
> “\(\rho_N(k,k')=\tanh\bigl(\frac14(e^{2\beta w_\rho}-1)(\tau_\beta^{k-1}+\tau_\beta^{k'-1})\bigr)\le\frac14(e^{2\beta w_\rho}-1)(\tau_\beta^{k-1}+\tau_\beta^{k'-1})\), with no factor depending on \(|C|\) or on the spatial volume of \(\mathbb T_N\).”

**QUOTE - fibre rate floor (`sec09.tex:724-740`, `s09:prop:af-rate`; PDF Prop 10.13):**
> “\(\gamma_N\ge\Gamma_N\ge e^{-w_\rho(h+2E+\mathcal R(h,N))}L^{(1-w_\rho c_G)N}\), where \(E\) and \(\mathcal R(h,N)=O_h((1+\log(1+N))^{21})\) … If \(w_\rho c_G<1\), then \(\gamma_N\ge\Gamma_N\to\infty\) exponentially in \(N\), uniformly in the volume of \(\Lambda_N\) … For \(G=SU(2)\) in the fundamental representation, \(w_\rho=2\) and \(c_G=11/(3\pi^2)\), so \(w_\rho c_G=22/(3\pi^2)<1\); for \(G=SU(3)\) … \(w_\rho c_G=99/(8\pi^2)>1\).”

**QUOTE - fibre term bound (`sec09.tex:778-813`, `s09:prop:fast-vanishes`; PDF Prop 10.14, eq. after (10.17)):**
> “\(e^{mt_N}|B_{N,C}(P,Q;t_N)|\le\frac12\tau_{\beta_N}^{-1}e^{2\beta_Nw_\rho}e^{-(\gamma_N-m)t_N}C_PC_Qa_N^{-4(k_P+k_Q)}\).”

**Status/usability.** `PROVED` statement-level algebra from transfer-matrix/cross-ratio, conditional on the Wilson lattice setup; explicit volume-independent constants. **RED FLAG for E/prize:** it only controls the *fibre* term \(B_{N,C}\); the exterior-projected correlation \(R_{N,C}\) is not proved to decay (Theorem 10.18(f) makes its decay equivalent to Hypothesis 10.16). \(w_\rho c_G<1\) fails for SU(3) fundamental. The floor has prefactor \(e^{-w_\rho h}\) with \(h\ge h_1\ge e^{20}\), so it is not numerically usable. No uniform physical gap statement follows.

**(b) Cross-ratio and maximal-correlation tools - exact, generic.**
**QUOTE (`sec09.tex:527-599`, Lemmas 10.5-10.6):**
> Cross-ratio TV: “\(\sup_{x,x'}\norm{p_x-p_{x'}}_{\mathrm{TV}}\le\tanh(\Delta/4)\).”
> Maximal correlation: “\(\abs{\E[f(X)g(Y)]}\le\sqrt{uv}\norm f_{L^2(\mu_0)}\norm g_{L^2(\mu_1)}\).”
> Product law: “the maximal \(L^2\) correlation of the product law is at most \(\max_{1\le\alpha\le J}\rho_\alpha\), independent of the number of factors \(J\).”
**Status:** `PROVED` deterministic probability lemmas. These are the cleanest reusable H1/H2-adjacent tools (TV contraction from bounded log cross-ratio; tensorization with no dimension loss), though they are not Wilson-specific and do not by themselves give a block-law constant at weak coupling.

**(c) Path influence and log-density across a buffer - explicit exponential decay, constants independent of \(N,k,V\).**
**QUOTE (`sec09.tex:2656-2668`, `s09:lem:path-influence`; PDF Lemma 10.46):**
> “Assume (BR1). There are \(C,\delta>0\), independent of \(N\), \(k\) and \(V_{k+1}\), such that …
> \(\abs{\E[Z_1\mid\mathcal F_2]-\E[Z_1\mid V_{k+1}]}\le C\,n_{R_1}\sup\abs{Z_1}\sum_{\rm chains}\prod_{s=1}^j(Cb_{i_s})e^{-\delta\ell/s_k}\), uniformly in the variables in \(R_2\).”
**QUOTE (`sec09.tex:2808-2817`, `s09:lem:logdensity`; PDF Lemma 10.47):**
> “Assume (BR1) and (BR3). …
> \(\abs{\log P(f_1\mid V_k)-\log P(f_1\mid V'_k)}\le C\bigl(1+\abs{\partial W_1}s_k^{-3}\bigr)e^{-cw/s_{k-1}}\).”
**QUOTE (`sec09.tex:2844-2862`, Lemma 10.48):** (MSI\(_k\)) holds for every \(k\le N\) with constants independent of \(N,k\), conditional on (BR1),(BR3).
**Status:** `PROOF SKETCH WITH GAPS`: (BR1),(BR3) are explicitly readings of Bałaban's text, not printed theorems (`sec09.tex:2560-2581`, “none is stated there as a separate lemma”; `sec09.tex:2619` “Bałaban does not state the addition of (BR3)”). \(C,c,\delta\) are unspecified. The decay is in buffer width measured in \(s_k\); at the finest scales it is very strong, but this is a fine-RG-step influence statement, not a statement about the terminal Wilson block law at small coupling. Potentially exploitable for an H1 spatial-decay input if the readings are proved, but not presently usable as a named theorem.

**(d) Averaged ultraviolet covariance bound - explicit \(m_{\rm h}\) independent of \(N,t\), profiles.**
**QUOTE (`sec09.tex:2864-2876`, `s09:prop:UV`; PDF Prop 10.48):**
> “Assume (BR1), (BR3) and the hypotheses of Lemma~\ref{s06:lem:branch-value}(c). Let \(W=\{i,j\}\) be a bridging pair whose lattice sources … are plaquette marks \(F_a(f_i),F_a(f_j)\) … There are \(m_{\rm h}>0\), independent of \(N\), \(t\) and the profiles, and \(C<\infty\), depending only on the profiles, such that
> \(\bigl|\sum_{k=0}^{N-1}\E_{\mu_N}[h^{F,G}_k]\bigr|=\bigl|\E_{\pi_N}[\Cov_{\mu_N}(F,G\mid V)]\bigr|\le Ce^{-m_{\rm h}d_N(t)}\).”
**Status:** `PROOF SKETCH WITH GAPS` (BR1/BR3 + branch-value hypotheses; plaquette marks with \(C^1\) profiles only; Remark `s09:rem:UV-scope` says other words need the same second-moment bounds and that this gives neither the terminal covariance nor (CL)). It bounds an **averaged conditional covariance**, not the terminal-law covariance/TV influence. Useful if one can discharge BR1/BR3 and extend to marks; not a shortcut to E/H1/H2 as stated.

**(e) Block Dobrushin / gauge-aligned Dobrushin - exact prefactors, explicit failure at weak coupling.**
**QUOTE (`sec09.tex:3087-3112`, Def `s09:def:D`; Lemma `s09:lem:dobrushin`, `sec09.tex:3115-3126`):**
> “\(\sup_{\sNineQ}\sum_{\sNineQ'\ne\sNineQ}e^{\mu_{\rm D}|\sNineQ-\sNineQ'|}C_{\sNineQ\sNineQ'}\le\bar\alpha\).”
> “\(\abs{\Cov_{\pi_N}(g_1,g_2)}\le\frac{4|\mathfrak Q_1|}{1-\bar\alpha}\norm{g_1}_\infty\norm{g_2}_\infty e^{-\mu_{\rm D}\operatorname{dist}(\mathfrak Q_1,\mathfrak Q_2)}\).”
**QUOTE (`sec09.tex:3214-3222`, Theorem 10.56):**
> “Then (CL) holds with \(m_{\rm CL}=\mu_{\rm D}\) and \(C_{\rm CL}=16/(1-\bar\alpha)\). Consequently … Hypothesis~\ref{hyp:terminal} holds, \(\ker H=\C\Omega\) and \(\spec H\subset\{0\}\cup[\min(m_{\rm ms},\mu_{\rm D}),\infty)\).”
**QUOTE - failure of (D) (`sec09.tex:3239-3274`, Remark 10.57):**
> “\(C_{\sNineQ\sNineQ'}\ge1-2\delta\). This holds for each of the four cells … so \eqref{s09:eq:dobrushin-hyp} fails as soon as \(\delta<\frac38\). … Thus (D) does not hold at a small terminal coupling …”
**QUOTE - failure of gauge-aligned (D\(_{\rm ga}\)) (`sec09.tex:3425-3477`, Remark 10.62):**
> “\(C^{\rm ga}_{\sNineQ\sNineQ'}\ge1-\delta(g)-Ce^{-p(g)^2/1700}\), and … \eqref{s09:eq:dobrushin-hyp} fails for \(C^{\rm ga}\) at every terminal coupling below a fixed threshold.”
**QUOTE - Gaussian block-Jacobi benchmark (`sec09.tex:3480-3504`, Remark 10.63):**
> “Exact linear algebra gives the row sums \(8c_{\sNineQ\sNineQ'}=1.6667\), \(2.3049\), \(2.8697\) for \(M=2,3,4\). For every \(M\) the block-Jacobi operator \(K=D^{-1/2}OD^{-1/2}\) satisfies \(1-K=D^{-1/2}(-\Delta)D^{-1/2}\); the spectrum of \(-\Delta\) reaches \(0\) and \(D\) is bounded above and below, so the spectral radius of \(K\) is \(1\) and no block side, weight \(e^{\mu|\sNineQ-\sNineQ'|}\) or gauge choice makes the weighted row sums smaller than \(1\). … A single-scale contraction of the law of the terminal block variables at a small terminal coupling … is therefore excluded at leading order.”
**Status:** `PROVED` algebra/consumer conditional on (T) (open); **RED FLAG for H1**: Smith's own terminal-scale Dobrushin conditions fail at weak coupling, and the free-field leading-order block-Jacobi operator has spectral radius 1. The route would require a strong-coupling terminal scale or the E seed, not the weak-coupling terminal law.

**(f) Thermal comparison and gap-alone obstruction - explicit constants.**
**QUOTE (`sec09.tex:3902-3909`, `s09:lem:thermal-comparison`; PDF Lemma 10.70):**
> “\(\bigl|\E_{\mu_N}[\Theta F\cdot\tau_1^kF]-|\E_{\mu_N}[F]|^2-\ip{\psi_F}{T_N^k\psi_F}\bigr|\le(5\vartheta+4\vartheta^2)\norm F_\infty^2\).”
**QUOTE - uniform gap consumer (`sec09.tex:3941-3962`, Prop 10.71):** if thermal condition \(a_N^{-p}\vartheta_N(\lfloor M_N/2\rfloor)\to0\) for all \(p\ge0\), and \(\operatorname{gap}(H_N)\ge m\), then condition (b) of Theorem 10.18 holds with rate \(m\), hence \(\ker H=\C\Omega\), \(m\le\Delta_\perp\), Hypothesis 10.16.
**QUOTE - gap alone insufficient (`sec09.tex:4007-4025`, Remark 10.72):**
> “Since \(\vartheta_N(n')\le r_{N,1}^{n'-2}\vartheta_N(2)\), it suffices that \((N+\log^+\vartheta_N(2))/\ell_N\to0\). Since \(\log\vartheta_N(2)\) is expected to grow with the number of spatial lattice sites, this sufficient condition is not expected to hold for the boxes \(\Lambda_N\).”
**Status:** `PROVED` deterministic inequalities; **RED FLAG** for any attempt to derive thermal condition from gap alone. The thermal condition is independent and open unless E/seed (or equivalent) is proved.

**(g) Evolved-form / current certificate - exact reductions, floor OPEN.**
**QUOTE (`sec09.tex:3531-3600` remarks; Prop 10.64):** if \(q=-\partial_tC\ge\kappa C-\varepsilon\) on the time interval, then \(C(t)\le e^{-\kappa t}C(0)+(1-e^{-\kappa t})\varepsilon/\kappa\), giving spectral gap \([\kappa,\infty)\).
**QUOTE (`sec09.tex:4042-4060`, Lemma 10.73):**
> “\(a^{-1}\mathcal E[f]\ge\Gamma\,q(f)^*F_w^+q(f)\)” for currents \(w_i\); and “\(a^{-1}\mathcal E[f]\ge2a^{-1}p(f)^*F_w^+p(f)\).”
**QUOTE - remaining input (`sec09.tex:4127-4134`, Remark 10.74):**
> “The remaining input of the route is a family of currents, or of spaces as in (iii), for which the condition of (i) holds along the evolved orbits of a total centred family, with \(\kappa\) independent of \(N\) and \(T\), together with the thermal condition (10.55); or (EF) itself on the periodic boxes.”
**Status:** `PROVED` deterministic certificate; **OPEN** uniform floor. No H2 (conditional-expectation/Dirichlet-form) inequality proved; the current certificate is the closest operator-level inequality but needs a \(O(a_N)\)-dense finite-dimensional capture with constants independent of \(N,T\), which is not proved.

**(h) Signed-prefix route and misc.**
- **QUOTE (`sec09.tex:4675-4702`, Remark 10.86):** if \(m_r\ge\sigma_0\) at resets and \(\sum\log\mathfrak b_n\le K_0\), then \(m_N\ge\sigma_0e^{-K_0}\). **OPEN:** maps \(B_N\) not constructed; both uniformity bounds unproved; only gap, still needs thermal condition.
- **QUOTE (`sec09.tex:4527-4573`, Lemma 10.82 / Remark 10.83):** flux/energy interpretation; “on one box of side \(\ell_0\), electric centre flux costs \(\ell_0\Delta E\gtrsim12\) and the zero-flux sector has a gap, uniformly in the cutoff; … This paper proves the growth inside Bałaban's regime and does not prove it beyond.”
- **Remark `s09:rem:clock` (`sec09.tex:4422-4471`):** exact \(\widetilde T=MKM\) identity; small-angle expansion \(\Lambda_\beta(C_\pi)=\kappa_GC_\pi\beta^{-1}(1+O(C_\pi/\beta))\); but “Neither replacement is small at the cutoff scale … no inequality between such expectations transfers from one model to the other through this identity.” Not a quantitative bridge to E.

---

### 1.5 §11 - Reconstruction and proofs of main theorems (`sec10.tex`)

**QUOTE - OS axioms (`sec10.tex:103-151`, `s10:os-axioms`):**
> “(E0) … for every finite subdictionary there are \(B<\infty\) and \(s\in\N\) such that, for all \(n\ge1\), all lists of \(n\) fields of the subdictionary and all \(F\in\cS(\R^{4n})\), \(\abs{S_n(F)}\le e^B(n!)^{11}Q_{sn}(F)\) … with \(s=31\) for lists of marks.”
> “(E2) Reflection positivity … (E3) Symmetry … (i) Translations and hypercubic covariance … (ii) Derivatives and contacts …”
> “Assume Hypothesis~\ref{hyp:terminal} … Then in addition: (E1) Euclidean covariance. For every list of fields of \(\mathfrak D_0\), every \(F\in\cS_{n,\ne}\), every \(y\in\R^4\) and every \(R\in O(4)\), \(S_n(\tau_y(R\cdot F))=S_n(F)\). (E4) Cluster property. For all words \(A,B\in\cA_+\) and every spatial coordinate direction \(e=\pm e_i\), \(S(A\cdot\tau_{\lambda e}B)\to S(A)S(B)\) … and the difference is \(O(e^{-m\lambda})\).”

**QUOTE - Hilbert space (`sec10.tex:221-242`, `s10:os-space`; PDF Prop 11.3):**
> “On \(\cA_+\) the form \(\ip PQ=S(\Theta P\cdot Q)\) is positive semidefinite. … \(\cH\) is a separable Hilbert space, \(\norm\Omega=1\) … For \(t\ge0\) … extends to a strongly continuous semigroup \(e^{-tH}\) of self-adjoint contractions on \(\cH\) with \(H\ge0\) and \(H\Omega=0\). … spatial translations … unitary … generators \(P_1,P_2,P_3\) are commuting self-adjoint operators, each commuting with \(H\) and annihilating \(\Omega\).”

**QUOTE - reconstruction (`sec10.tex:446-471`, `s10:reconstruction-thm`; PDF Theorem 11.5):**
> “Assume Hypothesis~\ref{hyp:terminal} … There are a strongly continuous unitary representation \(U\) of the universal covering group of the restricted Poincaré group on \(\cH_0\) and, for each \(\cO\in\mathfrak D_0\), an operator-valued tempered distribution \(\cO(x)\) on \(\cH_0\), defined on a common dense invariant domain \(\mathcal D\ni\Omega\), such that the Wightman axioms hold … The Wightman functions are the analytically continued Schwinger distributions of the fields of \(\mathfrak D_0\); the time translations of \(U\) are generated by \(H|_{\cH_0}\)…”
Limitations (`sec10.tex:582-583`):
> “This proves neither a restriction across spatial coincidences nor the existence of individual sharp-time operator fields.”

**QUOTE - nontriviality (`sec10.tex:619-657`, `thm:nontrivial`; PDF Theorem 11.7):**
> “(i) … scalar short-distance law … (ii) \(\Omega^\perp\ne\{0\}\) … (iii) The theory is not the free (Gaussian) gauge theory … carries the logarithmic factor \((c_G\log1/r)^{-2}\) with the nonabelian one-loop coefficient \(c_G\propto C_A\ne0\) … (iv) Assume Hypothesis~\ref{hyp:terminal} … \(0<m\le\Delta=\Delta_\perp<\infty\), and likewise \(m\le\Delta_0:=\inf(\spec H|_{\cH_0}\setminus\{0\})<\infty\).”

**QUOTE - standing-data uniformity (`sec10.tex:66-71`, `s10:conv`):**
> “All constants may depend on \(G\), \(\rho\), \(L\), \(h\), \(\mathfrak F\) and the constants of Condition (SP) for its finite subsets, and on the fixed parameters of the trajectory; none depends on the cutoff or on the volume.”

**QUOTE - proof of main theorems (`sec10.tex:716-836`):**
- Theorem 1.1 proof explicitly: “The input (I1) is used for the OPE conclusions; (I2) supplies the increment estimate in transport. The channel-normalization step in the proof of Theorem~\ref{s07:thm:3PT} supplies the continuum calibration factors.” (`sec10.tex:721-726`).
- All of (a)-(f) assembled from Theorems 7.1, 7.25/7.43, Ward, OS space, nontriviality; no new quantitative estimate.

**Audit / gaps / disqualifiers.**
- **Only conditional E1/E4/Wightman:** E1 (continuous \(O(4)\) covariance) is stated only for the **scalar sector** and tests in \(\cS_{n,\ne}\) (vanishing to all orders on diagonals), under Hypothesis 10.16; E4 only coordinate spatial directions, under Hypothesis; Wightman reconstruction only under Hypothesis on the scalar-sector subspace \(\cH_0\). Thus no unconditional OS E1/E4 or Wightman theory. The paper's abstract/Theorem 1.1 confirms this.
- **No full frame/stress covariance:** covariance of all frame fields needs extra assumptions in Theorem 9.21(iii); Theorem 8.46 Ward is only scalar-sector probes; the full nonscalar covariance claim is conditional on (SD)/Ward on frame lists/(AN).
- **E0′ constant \(B\) depends on the finite subdictionary, and no uniform estimate over the countable \(\mathfrak F\)**; only existence of \(B\) for each finite subdictionary. No explicit rate in \(N\) for convergence of Schwinger functions or extraction; "common extraction" is a diagonal subsequence.
- **Subsequential existence:** Theorem 1.1 holds along a subsequence for each side sequence, not a unique/constructed limit; no explicit bound on the extracted subsequence, no quantitative mass gap (Hypothesis 10.16 is unproved). Constants depend on \(h,\mathfrak F,\mathrm{SP}\), not uniform in \(h\) or over groups/dictionaries.
- **Nontriviality** (Thm 11.7(ii)-(iii)) does not require (I1)/(I2), only the scalar short-distance law (Theorem 7.25), which itself uses averaged UV localization and the paper's existence chain. It is not a mass-gap proof.
- **No E/H1/H2 new quantitative estimate in §11.**

---

## 2. Exploitable vs. disqualifying summary table

| Item (locator) | Relevant to | What it gives (exact) | Status / blocker |
|---|---|---|---|
| §7 averaged UV localization (`sec06.tex:2573-2606`) | existence | \(\nu_{k+1}(\cdots)\le C\varpi(2g_k)^{1/2}n_1n_2a_1a_2e^{-\delta_0d_\Xi/s_k}\); constants independent of depth/volume | Conditional on paper's Balaban/SP chain; averaged, no joining-scale insertion norm; no E/gap. |
| §7 scalar law / RG window (`sec06.tex:1596-1654`, `2909-2921`) | existence | cutoff-uniform scalar two-point law; explicit gap/error structure \(C g_j^4r^{-8}\varepsilon(g_j)\); \(\eta(r,a)\to0\) | Constants depend on \(h\), dictionary, tests; no free-energy/transfer-matrix content. |
| §7 OPE / matching (`sec06.tex:4763-4789`, `5005-5013`) | existence | remainder \(C_{n,\Psi}\bar g(r)^n r^{-d_A-d_B}\); coefficient singularity; matching \(C_kg(r)^{k+1}\cdots\) | Explicitly conditional on unproved **(I1)**; constants unspecified; no E/H1/H2. |
| §8 S2/SD/LF/producer (`sec07.tex:249-259`, `349-370`, `506-508`, `1888-1910`) | existence | uniform-in-\(a\),volume,member bounds for frame 2pt/mixed moments; \(K(n,d_0,\ell,\text{list})\); \(I_N\) bound \(C_\omega a^\omega\|\chi\|_\infty\) | Constants unspecified; Ward/F stress uses unproved **(I2)**; scope scalar probes; no gap/free energy. |
| §8 calibration/CAL/I20/FT (`sec07.tex:1094-1100`, `1521-1580`, `2098-2108`) | existence | invertibility of some calibration matrix; \(\|M_a^{-1}\|_\infty\le2C_0\); FT remainder \(a^{-\varepsilon}\) | \(r_0,C_0\) unspecified; FT conditional on **(IB)=(I2)**; not quantitative. |
| §9 clustering (`sec08.tex:300-317`, `981-1029`) | conditional mass gap | \(|c|\le Ce^{-m|z|/2}\) (B4) and \(Ce^{-m|z|}\) (SO(4) on scalar sector) | Needs unproved Hypothesis 10.16 for \(m>0\); frame covariance needs extra SD/Ward/AN. |
| §10 whole-colour contraction (`sec09.tex:527-648`, `724-813`) | spectral / E-adjacent | exact \(\tau_\beta,\gamma,\Gamma,\rho_N\), no \(|C|\)/volume factor; Prop 10.14 bound; \(\gamma_N\ge e^{-w_\rho h}(...)\) | \(w_\rho c_G<1\) fails SU(3) fund.; only fibre term, exterior decay open; prefactor \(e^{-w_\rho h}\), \(h\ge e^{20}\); not physical gap. |
| §10 path influence / log-density / MSI (`sec09.tex:2656-2862`) | H1 / spatial decay | explicit \(C,\delta\) chain sum; \(|Δ\log P|\le C(1+|\partial W_1|s_k^{-3})e^{-cw/s_{k-1}}\); constants independent of \(N,k,V\) | Conditional on Bałaban readings **(BR1),(BR3)**; constants unspecified; fine-RG-step, not terminal block law. |
| §10 UV bound `s09:prop:UV` (`sec09.tex:2864-2876`) | H1/H2 / covariance | \(|\E_{\pi_N}[\Cov_{\mu_N}(F,G|V)]|\le Ce^{-m_{\rm h}d_N(t)}\), \(m_{\rm h}>0\) indep. of \(N,t\), profiles | Conditional on BR1/BR3 + branch hypotheses; plaquette marks only; not terminal law covariance/(CL). |
| §10 block Dobrushin (D)/(D_ga) (`sec09.tex:3087-3222`, `3284-3477`) | H1 | covariance \(\le\frac{4|\mathfrak Q_1|}{1-\bar\alpha}\|g_1\|_\infty\|g_2\|_\infty e^{-\mu_{\rm D}\operatorname{dist}}\); \(C_{\rm CL}=16/(1-\bar\alpha)\) | Explicit failure at weak terminal coupling (Remarks 10.57, 10.62); Gaussian block-Jacobi radius 1, row sums 1.6667/2.3049/2.8697 (Remark 10.63). **H1 blocker.** |
| §10 thermal comparison / gap-alone (`sec09.tex:3902-4026`) | E / spectral | error \((5\vartheta+4\vartheta^2)\|F\|_\infty^2\); Prop 10.71 consumer; Remark 10.72 sufficient \((N+\log^+\vartheta_N(2))/\ell_N\to0\) | Thermal condition open; gap alone insufficient; \(\log\vartheta_N(2)\) expected extensive. |
| §10 evolved-form/current certificate (`sec09.tex:3531-3600`, `4042-4134`) | H2 / spectral | \(a^{-1}\mathcal E[f]\ge2a^{-1}p(f)^*F_w^+p(f)\); finite matrix reduction | Uniform floor OPEN; no H2 conditional-expectation inequality; no current family with \(\kappa>0\) uniform. |
| §10 dyadic/seed/flux (`sec09.tex:4157-4367`, `4473-4573`) | E | \(C_*=1708/25\), \(s_*=2/137\), \(q\), \(m_{\ell_0}\); \(D_N\le30\Theta e^{-m(\ell_0-\ell_{\rm ref})}\); threshold 2055\(\Theta\); flux \(\ell_0\Delta E\ge11.65+\log m\) (SU(2)) | E **OPEN** (“This paper does not prove it”); strong-coupling seed unproved/different model; flux threshold sufficient not equivalent. |
| §10 signed prefix (`sec09.tex:4675-4702`) | gap route | \(m_N\ge\sigma_0e^{-K_0}\) deterministic from resets/sums | Both uniform inputs OPEN; maps \(B_N\) not constructed; still needs thermal condition. |
| §11 OS/Reconstruction (`sec10.tex:103-151`, `221-296`, `446-471`, `619-657`) | existence / mass gap | E0′ \((n!)^{11}Q_{31n}\); E2, E3, translations/B4; semigroup \(H\ge0\), \(P_i\); Wightman on \(\mathcal H_0\) under Hyp; nontriviality | E1/E4/Wightman conditional on unproved Hyp 10.16; E1 scalar sector/noncoincident tests only; no sharp-time fields/restriction across spatial coincidences; subsequential; constants depend on \(h,\mathfrak F,\mathrm{SP}\). |

---

## 3. Verdict for each target

### E
**OPEN.** No estimate in §§7-11 improves or supplies E. §10 only re-derives deterministic consumers and repeats the unproved seed. The only quantitative refinements are conservative thresholds (Lemma 10.80 \(30\Theta e^{-m(\ell_0-\ell_{\rm ref})}\), Lemma 10.82 \(\eta\le1/16440\)), and the explicit dyadic constants \(C_*=1708/25,s_*=2/137\) whose rational inequalities were already rechecked in `SMITH_AUDIT.md`/`E_ROUTES.md`. No hidden partition-function bound, no uniform source/free-energy comparison, and no uniform spectral gap in a physical box is proved.

### H1 (all-tori block Dobrushin / spatial decay)
**No usable constant; negative evidence at weak coupling.** §10's (D) and (D\(_{\rm ga}\)) are exactly block-Dobrushin criteria with explicit prefactors, but Smith proves they fail at the small terminal coupling; the free-field leading-order block-Jacobi operator has spectral radius 1 and row sums above 1 for \(M=2,3,4\). The only positive quantitative decay statements are conditional on unproved Bałaban readings (BR1),(BR3) and concern fine RG-step influences (exponential in buffer/s\(_k\)) or an averaged conditional covariance, not the terminal block law. Generic tools (cross-ratio TV contraction \(\tanh(\Delta/4)\), max-correlation tensorization \(\sqrt{uv}\)) are reusable but do not produce the missing block estimate.

### H2 (conditional-expectation / Dirichlet-form inequality)
**Not proved; only reductions.** No H2-type two-parameter inequality appears. The closest is the exact current certificate \(a^{-1}\mathcal E[f]\ge2a^{-1}p(f)^*F_w^+p(f)\) and the evolved-form criterion, with the uniform floor explicitly left open. §11 supplies only \(H\ge0\) and semigroup properties; no quantitative Dirichlet/Poincaré/log-Sobolev bound. No hidden constant for H2.

### Prize-eligible existence proof
**RED FLAG - not prize-eligible as it stands.** The §11 reconstruction gives OS E0′, E2, E3, translations/B4 and a semigroup \(e^{-tH}\) with \(H\ge0\), plus nontriviality, but:
- existence is subsequential, finite-box, with no explicit rate or uniqueness of continuum limit;
- OPE uses unproved (I1); stress tensor/Ward uses unproved (I2);
- E1 (continuous \(O(4)\) covariance) is only scalar-sector and only for tests vanishing to all orders on diagonals, and only under unproved Hypothesis 10.16;
- E4 clustering, Wightman reconstruction, unique vacuum and spectral gap all require Hypothesis 10.16 (equivalent to the mass gap, unproved);
- nonscalar frame/stress covariance needs extra unproved hypotheses (SD on two-frame lists, Ward on frame lists, AN);
- constants depend on \(G,\rho,L,h,\mathfrak F,\mathrm{SP}\), not uniform over \(h\)/dictionary; no sharp-time fields or restriction across spatial coincidences (`sec10.tex:582-583`).

**What can be banked for WP2/existence formalization:** the uniform-in-\(N\)/volume source estimates of §§7-8 at fixed data (as conditional existence-side lemmas), the deterministic OS semigroup/reconstruction assembly, the deterministic cross-ratio/max-correlation lemmas, the exact current-certificate identity, and the deterministic seed/dyadic/flux reductions - all with their named gaps kept explicit. Nothing from §§7-11 closes E, H1, or H2.

---

## 4. Local checks run (pure Python stdlib)

Confirmed arithmetic in §10: \(C_*=1708/25\), \(s_*=2/137\), \(C_*s_*=3416/3425\approx0.997372<1\); \(50/1708=2/C_*\); \(30/2055=2/137\); \(\log(3425/3416)\approx0.002631\); \(\log(137/4)\approx3.5337\); \(e^{1/548}-1\approx0.0018265\); \(w_\rho c_G=22/(3\pi^2)\approx0.7430\) (SU(2) fund.), \(99/(8\pi^2)\approx1.2538\) (SU(3) fund.); \(\log(16440\cdot7)\approx11.653\); \(45\log2\approx31.192\). These confirm the printed rational/constant claims, not E itself.

**Inputs consulted:** `research/SMITH_AUDIT.md`, `SMITH_LEAN_AUDIT.md`, `E_ROUTES.md`, `RESULTS.md`; Smith TeX `sec06.tex`-`sec10.tex` (line locators above). No other working directories or shared files were changed.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
