# NOGO_REPAIRED - Repaired report proofs and clean valid subset

**Inputs (read-only):** `research/NOGO_REFEREE.md` (report), `research/U1_FAILURE_THEOREM.md` (report), `research/NOGO_THEOREM.md` and `research/NOGO_ROUND2.md` (report), `RESULTS.md` (repo root). Cross-check only: `[internal archive]`.
**Companions:** `repair_checks.py` (pure Python stdlib), `repair_checks.log`.

**Labels (strict):** `QUOTE`, `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `COUNTEREXAMPLE`. Finite numerical checks below are confirmations of explicit formulas, not substitutes for proofs.

**Scope.** Nothing here is a new theorem about 4D SU(2) Wilson Yang-Mills. The report statements are about compact U(1) Villain / Gaussian Maxwell; report Theorem A is conditional on `(H1)-(H3)`, `(C1)-(C3)`, `(N1)-(N2)`; Theorems B/C concern abstract transfer systems, Curie-Weiss, and free scalars. All actual 4D Yang-Mills inputs remain open (unproved).

---

## 0. Repair verdict table

| report item | report finding (quoted audit word; not a report label) | Repaired status (report label) |
|---|---|---|
| report Lemma 1 Fourier contraction | VERIFIED | **PROVED**, unchanged. |
| report Remark 1 aligned equality / table | ERROR | **COUNTEREXAMPLE** to the old equality claim; corrected statement **PROVED**: aligned equality iff \(6\mid n\); \(n=1\) aligned is strictly below the bound at every finite \(\beta\). Worst-case aligned is numerical only. |
| report Cor. 1, Theorem 1 | VERIFIED | **PROVED**, constants unchanged (\(c_0=(864\pi^2)^{-1/4}\)). |
| report Theorem 2 Gaussian Maxwell | VERIFIED | **PROVED**; all nine CG values reproduced in `repair_checks.log`. |
| report Lemma 3 Villain-Gaussian TV | ERROR (repairable) | **PROVED after repair**: quotient four flat modes / pseudodeterminant; direct \(dd^*\le24\) on exact \(q\); harmonic contribution \(O(e^{-24a\beta})\); TV \(\le C M^4e^{-a\beta}\), \(a=\pi^2/12\). |
| report Lemma 4 nonlinear transfer | GAP (minor) | **PROVED-CONDITIONAL** on the standard covariance-decay estimate `(CG)`; first-chaos lower bound \(\mathrm{Var}(f)\gtrsim\beta^{-1}\) supplied; \(\sin F_p\) and support count repaired. |
| report Proposition 5 Case 1 | ERROR (repairable) | **PROVED-CONDITIONAL**: \(E_n\) TV error is \(C M^{12}n^{-4}e^{-a\beta}\), not \(C M^8e^{-a\beta}\); conclusion survives on \(L_0\le M\le R\). |
| report Proposition 5 Case 2 / Remark 2 | GAP | Withdrawn as stated; **PROOF SKETCH WITH GAPS** only. All-\(M\) claim and old Cor. 6 narrowed to \(L_0\le M\le R\) / diagonal. |
| report "\(C_1\) explicit; \(c=50\) ample" | GAP | \(C_1,C_{\rm test}\) finite but untracked. Theorem 3 **PROVED-CONDITIONAL** on \(c\) sufficiently large (\(c>C_1\log2\), \(c>288\ln2/\pi^2\approx20.226\)); literal \(c=50\) needs \(C_1<72.13\). |
| report diagonal \(\log_{10}L_{\max}\) / \(q_{\rm aligned}\) table | ERROR | Corrected: for \(c=50\): \(17.99188\) (\(k=20\)), \(12952.35\) (\(k=30\)); old values were for \(c=20\). \(q_{\rm aligned}e^{1/(12\beta)}\) entries \(0.001442,0.09294,0.6615\) at \(\beta=0.05,0.1,0.2\). |
| report Theorem A1/A2/A3/(A5)-(A6) | VERIFIED conditional | **PROVED-CONDITIONAL**, same hypotheses; \(X_{\min}\) fraction corrected. |
| report \(X_{\min}=2B/A\) | ERROR typo | \(X_{\min}=17/(22\pi^2)=0.0782936419\), not \(17/(44\pi^2)\). |
| report old A7 "any \(x\le\beta_{\rm sc}/4\)" | ERROR | **COUNTEREXAMPLE** (1D toy, §2.1). Old A7 withdrawn. Endpoint-only \(x=\beta_{\rm sc}/4\) version **PROVED-CONDITIONAL** using both \(\pm R\) and a convexity lemma. |
| report exec-summary \(C_x\le6.22\times10^{-4}\) | ERROR | Withdrawn; proved A6 value at \(L=2\) is \(7.1394\times10^{-4}\). "Corollary A4" mislabel fixed by naming the endpoint bound Cor. A4. |
| report Theorem B1 | arithmetic VERIFIED; PSTS scope ERROR | Arithmetic **PROVED**. Old "PSTS/spectral counterexample" **dissolved**. Surviving **COUNTEREXAMPLE** only for four independent positive trace-class operator tuples without permutation symmetry. |
| report Theorem B2 Curie-Weiss | VERIFIED; ledger minor | **PROVED**. Ratio \(\le6/(5N)\) as written; additionally \(\le1/N\) is **PROVED** by monotonicity \(\mathrm{Var}(S)\ge N\), so ledger line 492 can be retained with that proof. |
| report Theorem B3 | QUOTE | **QUOTE** only (One Cube Prop. 133(ii)); not re-proved. |
| report Theorem C1/C2/C3 | VERIFIED after definition fix | **PROVED** with \(A_{L,m}:=T_{L,m}^n\) (or \(\theta=\mathrm{Tr}(T_{L,m}^n)-1\)); \(T^nP_0\) gives \(\theta\equiv0\). |
| report Theorem C4 | Part 1 VERIFIED; Part 2 GAP/QUOTE | Part 1 **PROVED** (mass-uniform fixed-box no-go). Part 2 **PROOF SKETCH WITH GAPS**: massless zero-mode convention and U(1) Coulomb phase are external/`QUOTE`. "Must prove quantitative mass gap" weakened to "must use non-positivity/non-Gaussian input". |

---

## 1. report repaired end-to-end

### 1.1 Lemma 1 and corrected Remark 1 (`PROVED`; old equality `COUNTEREXAMPLE`)

For \(h_\beta(\theta)=\sum_{m\in\mathbb Z}e^{-\beta(\theta+2\pi m)^2/2}\), Poisson summation gives
\[
h_\beta(\theta)=\frac1{\sqrt{2\pi\beta}}\sum_{r\in\mathbb Z}e^{-r^2/(2\beta)}e^{ir\theta}.
\]
For six staples \(\alpha_1,\dots,\alpha_6\), grouping the resulting series by \(r_1+\cdots+r_6=n\) and completing the square gives
\[
\widehat p(n\mid\alpha)=e^{-n^2/(12\beta)}
\frac{\sum_{d\in\mathbb Z^5}w_d(\alpha)e^{in\bar\beta_d}}
     {\sum_{d\in\mathbb Z^5}w_d(\alpha)},\qquad
w_d(\alpha)>0,\quad \bar\beta_d=\frac16\sum_{i=1}^6(\alpha_i+2\pi d_i),\ d_6=0.
\tag{1.1}
\]
Hence \(|\widehat p(n\mid\alpha)|\le e^{-n^2/(12\beta)}\) for all \(n,\alpha,\beta>0\), **PROVED**.

**Corrected Remark 1.** Equality in (1.1) requires all phases \(e^{in\bar\beta_d}\) to coincide over the positive-weight difference classes. For aligned \(\alpha_i=\alpha\), the relative phase is \(e^{in\frac{2\pi}{6}\sum d_i}=e^{i\pi n\sum d_i/3}\); this is identically \(1\) over \(d\in\mathbb Z^5\) iff \(6\mid n\). Thus:

- aligned equality holds for \(6\mid n\) (numerically \(q_6=e^{-3/\beta}\) to \(10^{-15}\) at \(\beta=0.2,0.5,1\));
- for \(n=1\), aligned phases give strict inequality at every finite \(\beta\); e.g. at \(\beta=0.8\), \(q_{\rm aligned}/e^{-1/(12\beta)}-1=-1.16\times10^{-5}\), and \(10^{-8}\) accuracy needs \(\beta\gtrsim1.2\);
- the numerical search in `repair_checks.log` never exceeds aligned, but "aligned is the global maximizer" is **not proved**.

Correct values of \(q_{\rm aligned}e^{1/(12\beta)}\) at \(\beta=0.05,0.1,0.2\) are \(0.001442,0.09294,0.6615\) (old \(1.06,0.93,1.29\) were wrong).

### 1.2 Corollary 1 and Theorem 1 finite-range `(H1)` (`PROVED`)

Let \(b\ge4\), \(A=(b-2)/(12\beta)\). Given the off-path links, a coarse link is a sum of \(b-2\) independent interior links, so
\[
|\widehat p_e(n\mid W)|\le e^{-An^2},\qquad
\|p_e-1\|_\infty\le2\sum_{n\ge1}e^{-An^2}\le3e^{-A},\qquad
\|\partial_vp_e\|_\infty\le2\sum_{n\ge1}n e^{-An^2}\le3e^{-A}
\tag{1.2}
\]
for \(A\ge1\). For \(A\ge3\), \(p_e\ge1-3e^{-A}\), \(|a_e|=|\partial_{V_e}\log p_e|\le K_b:=3e^{-A}/(1-3e^{-A})\le6e^{-A}\). Differentiating the representation of the coarse law through independent conditionals gives \(|\partial_{V_e}\partial_{V_j}H^c|\le K_b^2\le36e^{-2A}<1/8\). The circle Kantorovich estimate (with chordal metric) gives \(C^{\mu^c}_{ej}\le2\pi^2J\le72\pi^2e^{-2A}\). Summing over \(4L^4\) coarse links,
\[
c_{\mu^c}\le288\pi^2L^4e^{-2A}\le\frac13
\quad\Longleftarrow\quad
L\le c_0e^{A/2},\qquad c_0=(864\pi^2)^{-1/4}=0.1040630686\ldots
\tag{1.3}
\]
v7 Cor. 165 then yields \(BP_{\mu^c}(n,1/2)\) for all \(n\ge2\) and even \(L\ge2n+4\) within (1.3). This is **PROVED** (tail constants checked at \(A=1,2,3,5\)). It is finite-range `(H1)`, not all-tori `(H1)` at fixed \(\beta\).

### 1.3 Theorem 2 Gaussian Maxwell obstruction (`PROVED`)

For the normalized plane-wave 2-form \(a_p=e^{ik_{\min}x_0}\), \(\|a\|_2=1\), \(k_{\min}=2\pi/M\), \(f=\sum a_pF_p\), \(h=d^Ta\) satisfies \(\|h_V\|_2^2\le n^4(2\pi/M)^2\). The 4D cube Dirichlet 1-form Poincaré inequality \(\|x\|_2^2\le C_P'n^2\langle x,A_Vx\rangle\) gives
\[
\frac{E_n(f)}{\mathrm{Var}(f)}=R_n(k_{\min})
=\frac{M^4}{n^4}\frac{h_V^*A_V^{-1}h_V}{\|a\|_2^2}
\le C_P'(2\pi)^2\frac{n^2}{M^2}.
\tag{1.4}
\]
Thus for every \(n\ge2,\beta>0\), \(BP(n,\varpi)\) fails for all sufficiently large \(M\). Independent sparse CG reproduces the nine values, e.g. \(R_nM^2/n^2=3.65204,2.58565,2.07441\) at \(M=24\), \(n=2,3,4\) (residuals \(\le10^{-12}\)).

### 1.4 Lemma 3 repaired TV comparison (`PROVED`)

**Geometry and flat modes.** On \(\Lambda_M^4\) with a maximal-tree gauge fixing, there are \(N=3M^4+1\) free links, \(P=6M^4\) plaquettes, and \(D:\mathbb R^N\to\mathbb R^P\) is the free-link curl. Its kernel is the four-dimensional space of harmonic 1-forms (flat connections): \(\dim\ker D=4\), so
\[
r:=\operatorname{rank}D=N-4=3M^4-3,\qquad \det(D^TD)=0.
\tag{1.5}
\]
Put \(H=(\ker D)^\perp\) and \(E=\operatorname{im}D\). Then \(D|_H:H\to E\) is an isomorphism. Fix/quotient the four flat modes (their volume factor is identical in numerator and denominator and cancels in TV). Define the pseudodeterminant and proper Gaussian normalization
\[
\det{}'(D^TD):=\det\big((D^TD)|_H\big),\qquad
Z_G':=\frac{(2\pi/\beta)^{r/2}}{\sqrt{\det'(D^TD)}}.
\tag{1.6}
\]
This replaces the undefined \(Z_G=(2\pi/\beta)^{N/2}/\sqrt{\det(D^TD)}\); the old determinant formula is withdrawn.

**Coset unfolding.** The graph curl is totally unimodular, so integer 2-forms in \(E\) are exactly \(D\mathbb Z^N\). Grouping \(m\in\mathbb Z^P\) modulo \(D\mathbb Z^N\) and unfolding the torus by summing over \(k\in\mathbb Z^N\) (after quotienting the flat directions) gives, for a representative \(m_0\),
\[
\int_H e^{-\frac\beta2\|DA+2\pi m_0\|^2}\,dA
=Z_G'\,e^{-2\pi^2\beta\|P_{E^\perp}m_0\|^2},
\tag{1.7}
\]
because \(D:H\to E\) has Jacobian \(\sqrt{\det'(D^TD)}\) and \(2\pi m_0\) splits orthogonally into \(P_E\) and \(P_{E^\perp}\) parts. Hence
\[
\frac{Z_{\rm Vill}}{Z_G'}
=\sum_{[m]\in\mathbb Z^P/D\mathbb Z^N}e^{-2\pi^2\beta\|P_{E^\perp}m\|^2}
=:1+S.
\tag{1.8}
\]
The zero coset is the zero-coset Gaussian probability \(\nu_G'\). Writing \(\rho_{\rm mon}\ge0\) for the nonzero-coset positive measure rescaled by \(Z_G'\), \(\mu_{\rm Vill}=(1+S)^{-1}\nu_G'+(1+S)^{-1}\rho_{\rm mon}\) with \(\rho_{\rm mon}\) total mass \(S\); therefore
\[
\mathrm{TV}(\mu_{\rm Vill},\nu_G')\le \frac{S}{1+S}\le S.
\tag{1.9}
\]

**Hodge split and Gershgorin bound.** Let \(\delta_k\) be the cubical coboundary from \(k\)-cochains to \((k+1)\)-cochains, so \(D=\delta_1\), and let \(q=\delta_2m\in\mathbb Z^{C_3}\), where \(C_3=4M^4\) is the number of 3-cubes (the old "\(M^4\) cubes" count was off by the factor 4; \(4M^4=8M^4/2\) by double-counting facets). On 2-forms,
\[
E^\perp=\ker D^T=P_{\rm coex}(\mathbb R^P)\oplus\mathcal H^2,\qquad \dim\mathcal H^2=6,
\]
and
\[
P_{\rm coex}m=\delta_2^*(\delta_2\delta_2^*)^{-1}q,\qquad
\|P_{\rm coex}m\|^2=\langle q,T^{-1}q\rangle,\quad T:=\delta_2\delta_2^*,
\tag{1.10}
\]
where \(T^{-1}\) is on \(\operatorname{im}\delta_2\). Since \(q=\delta_2m\) is exact, \(\delta_3q=0\) and \(\Delta_3q=Tq\). We do not need any bound on the full \(\Delta_3\) (the old \(\lambda_{\max}(\Delta_3)\le24\) assertion was wrong). Directly for \(T\): each 3-cube has \(6\) faces and each face lies in \(4\) cubes (one is the given cube and \(3\) others); hence each row of \(T\) has diagonal \(6\) and at most \(6\cdot3=18\) unit off-diagonals, so
\[
\lambda_{\max}(T)\le6+18=24,\qquad
\langle q,T^{-1}q\rangle\ge\frac{\|q\|^2}{24}
\quad(q\ne0).
\tag{1.11}
\]

**Summing cosets.** Split the cosets by \(q=\delta_2m\).

- If \(q\ne0\): \(\|P_{E^\perp}m\|^2=\|P_{\rm coex}m\|^2+\|P_{\rm harm}m\|^2\ge\|q\|^2/24\). With \(a=\pi^2/12\) (so \(2\pi^2/24=a\)),
  \[
  \sum_{q\ne0}e^{-2\pi^2\beta\|P_{E^\perp}m\|^2}
  \le\sum_{q\in\mathbb Z^{4M^4}\setminus\{0\}}e^{-a\beta\|q\|^2}
  \le(1+4e^{-a\beta})^{4M^4}-1
  \tag{1.12}
  \]
  for \(a\beta\ge1\) (since \(1+2\sum_{k\ge1}e^{-a\beta k^2}\le1+4e^{-a\beta}\)).
- If \(q=0\): \(m\) is a closed integer 2-form. Its cohomology class \(K\in H^2(\Lambda_M^4;\mathbb Z)\cong\mathbb Z^6\) is well defined modulo \(D\mathbb Z^N\) (torsion-free), and \([m]\ne0\iff K\ne0\). Then \(P_{\rm coex}m=0\), and \(P_{\rm harm}m\) is the constant 2-form with coefficient \(K_{ij}/M^2\) on the \(M^4\) plaquettes of plane \((i,j)\). Thus
  \[
  \|P_{\rm harm}m\|^2=M^4\sum_{i<j}(K_{ij}/M^2)^2=\|K\|^2\ge1,
  \qquad
  \sum_{K\ne0}e^{-2\pi^2\beta\|K\|^2}\le C_he^{-24a\beta}.
  \tag{1.13}
  \]
  (This replaces the old \(O(M^6e^{-c\beta M^4})\) term; the harmonic-only contribution has no \(M\)-growth.)

Combining (1.12)-(1.13), for \(a\beta\ge1\),
\[
S\le\big[(1+4e^{-a\beta})^{4M^4}-1\big]+C_he^{-24a\beta}
\le C_0M^4e^{-a\beta}
\tag{1.14}
\]
once \(C_0M^4e^{-a\beta}\le1/2\) (absolute \(C_0\), e.g. via \(e^{16M^4e^{-a\beta}}-1\)). Therefore
\[
\boxed{\ \mathrm{TV}(\mu_{\rm Vill},\nu_G')\le C\,M^4e^{-a\beta},\qquad a=\frac{\pi^2}{12}\ }
\tag{1.15}
\]
under \(a\beta\ge1\) and \(CM^4e^{-a\beta}\le1/2\). The exponent \(a=\pi^2/12\) is retained; what changed is the justification (pseudodeterminant, \(T\) not \(\Delta_3\), harmonic norm and 3-cell count).

### 1.5 Lemma 4 repaired nonlinear transfer (`PROVED-CONDITIONAL` on `(CG)`)

Let \(f=\sum_pa_p\sin F_p\), \(f_{\rm lin}=\sum_pa_pF_p\), \(\|a\|_2=1\), \(|a_p|=M^{-2}\), \(f=\sum_pa_p\sin F_p\) (not \(\sin\theta_p\); gauge invariance requires the plaquette curl \(F_p\)). Let \(\delta=f-f_{\rm lin}\).

**First-chaos lower bound (supplies the missing step).** Under the Gaussian Maxwell measure, \(F_p\) are centered jointly Gaussian. By translation invariance, all plaquettes \(p\) in the fixed plane \(\{0,1\}\) (the only plaquettes with \(a_p\ne0\)) have the same variance \(\sigma^2:=\mathrm{Var}(F_p)\le\beta^{-1}\) (it is the diagonal of an orthogonal projection times \(\beta^{-1}\)). By Stein's lemma, for \(X\sim N(0,\sigma^2)\),
\[
\frac{\mathbb E[\sin(X)X]}{\sigma^2}=\mathbb E[\cos X]=e^{-\sigma^2/2}.
\]
Thus every \(\sin F_p\) has first Wiener-chaos projection \(e^{-\sigma^2/2}F_p\), with the *same* constant, so the first-chaos projection of \(f\) is \(e^{-\sigma^2/2}f_{\rm lin}\). Chaos components are orthogonal, so for \(\beta\ge1\),
\[
\mathrm{Var}(f)\ge e^{-\sigma^2}\mathrm{Var}(f_{\rm lin})
=e^{-\sigma^2}\beta^{-1}\ge e^{-1/\beta}\beta^{-1}\ge e^{-1}\beta^{-1},
\tag{1.16}
\]
using that the plane-wave \(a\) is exact so \(\mathrm{Var}(f_{\rm lin})=\beta^{-1}\). This proves the needed lower bound \(\mathrm{Var}(f)\gtrsim\beta^{-1}\).

**Estimate `(CG)`.** For the massless 4D Gaussian Maxwell field on the torus, at local distances \(\le M/2\),
\[
\big|\mathrm{Cov}(\delta_p,\delta_q)\big|
\le C\beta^{-3}(1+|p-q|)^{-4}.
\tag{CG}
\]
This follows from \(|\sin x-x|\le C|x|^3\), Wick's formula (leading \(3\)-\(3\) terms give \(\mathrm{Var}(F_p)\mathrm{Var}(F_q)\mathrm{Cov}(F_p,F_q)\) plus \(\mathrm{Cov}^3\)), \(\mathrm{Var}(F_p)\le\beta^{-1}\), and the standard 4D massless lattice Green decay \(|\mathrm{Cov}(F_p,F_q)|\le C\beta^{-1}(1+|p-q|)^{-4}\). We label `(CG)` as a standard Gaussian input, not reproved in full here.

**Support bookkeeping.** If \(P_x\) is the v7 cube conditional expectation given links outside \(V_x\), then a plaquette-local term with plaquette disjoint from \(V_x\) is measurable outside \(V_x\) and cancels in \(\delta-P_x\delta\). The number of plaquettes touching a cube \(V_x\) of side \(n\) is \(O(n^4)\) (6 per vertex, boundary \(O(n^3)\)); the \(n^{-4}\) in \(E_n\) cancels this count after summing over \(x\), and \(|a_p|^2=M^{-4}\) cancels the \(M^4\) translation sum. Summing the 4D kernel over the local box gives
\[
E_n(\delta)\le C\beta^{-3}(1+\log n).
\tag{1.17}
\]
By Theorem 2, \(E_n(f_{\rm lin})\le C_P\beta^{-1}n^2/M^2\). Minkowski in the cube-difference seminorm gives \(E_n(f)^{1/2}\le E_n(f_{\rm lin})^{1/2}+E_n(\delta)^{1/2}\), hence
\[
\frac{E_n(f)}{\mathrm{Var}(f)}
\le C\left(\frac{n^2}{M^2}+\frac{1+\log n}{\beta^2}\right)
\tag{1.18}
\]
for absolute \(C\), uniformly in \(M\ge2n+4\), \(\beta\ge1\), using (1.16). Thus Lemma 4 is **PROVED-CONDITIONAL on `(CG)`** (the originally printed \(\sin\theta_p\) is corrected to \(\sin F_p\)).

### 1.6 Proposition 5 repaired: finite TV range (`PROVED-CONDITIONAL` on Lemma 4 and large \(C_1\))

**Proposition 5'.** There is an absolute \(C_1<\infty\) (finite, not numerically tracked) such that for \(n\ge2,\varpi\in(0,1]\), \(\beta\ge1\) with
\[
\beta\ge C_1\log\!\Big(\frac n\varpi\Big)+C_1,
\tag{1.19}
\]
there is an even \(L_0=L_0(\beta,n,\varpi)<\infty\) such that for every even \(M\) with
\[
L_0\le M\le R:=e^{a\beta/16},
\tag{1.20}
\]
\(BP_{\mu_{\rm Vill}(\beta,\Lambda_M)}(n,\varpi)\) fails. **Proof.** Choose \(L_0\ge\max\{C_{\rm test}n/\sqrt\varpi,2n+4\}\) even so that \(R\ge L_0\) and under \(\nu_G'\), (1.18) gives \(E_n(f)/\mathrm{Var}(f)\le\varpi/2\). Let \(\varepsilon=CM^4e^{-a\beta}\) be the TV bound (1.15). Since \(\|f\|_\infty\le\sum|a_p|=M^2\),
\[
|\mathrm{Var}_{\mu}(f)-\mathrm{Var}_{\nu}(f)|\le C_2\varepsilon\|f\|_\infty^2\le C_2M^8e^{-a\beta}\le C_2R^8e^{-a\beta}=C_2e^{-a\beta/2},
\tag{1.21}
\]
\[
E_n^\mu(f)\le E_n^\nu(f)+C_2\frac{M^4}{n^4}\|f\|_\infty^2\varepsilon
\le E_n^\nu(f)+C_2\frac{M^{12}}{n^4}e^{-a\beta}
\le E_n^\nu(f)+C_2\frac{R^{12}}{n^4}e^{-a\beta}
=E_n^\nu(f)+C_2\frac{e^{-a\beta/4}}{n^4}.
\tag{1.22}
\]
The old \(C M^8e^{-a\beta}\) bound for \(E_n\) is **withdrawn**; the correct dimensionless \(E_n\) perturbation is (1.22). By (1.16), \(\mathrm{Var}_\nu(f)\ge e^{-1}\beta^{-1}\). Choosing \(C_1\) larger absorbs \(C_2e^{-a\beta/2}\le e^{-1}\beta^{-1}/2\) and \(C_2e^{-a\beta/4}n^{-4}\le c_0\varpi\beta^{-1}\) (using \(\beta\ge C_1\log(n/\varpi)\); \(\log\beta=o(\log(n/\varpi))\)). Then \(\mathrm{Var}_\mu(f)\ge(e^{-1}/2)\beta^{-1}\) and \(\mathrm{Var}_\nu(f)\le(1+o(1))\mathrm{Var}_\mu(f)\), so
\[
E_n^\mu(f)\le\frac{3\varpi}{4}\mathrm{Var}_\mu(f)+o(\varpi\beta^{-1})<\varpi\mathrm{Var}_\mu(f),
\]
contradicting \(BP(n,\varpi)\). \(\square\)

**Withdrawn clauses.** The old Case 2 (\(M>R\)) and Remark 2 are not proved. Boundary plaquettes add arbitrary real affine shifts \(b\) to \(D\theta+2\pi m\); real \(b\) cannot be absorbed into integer \(m\), and a boundary twist can change which coset dominates. Also a box of side \(R\) in a torus with \(M\) only barely \(>R\) can wrap/overlap; one would need \(M\ge3R+O(n)\). Hence the all-\(M\) assertion and old Corollary 6 ("every sufficiently large even torus") are **PROOF SKETCH WITH GAPS**; only (1.20) and the diagonal application below are proved.

### 1.7 Diagonal theorem (`PROVED-CONDITIONAL` on large \(c\) / repaired Lemma 3)

Fix \(n_0\ge2\), \(b_k=2^k\), \(n_k=2^kn_0\), \(\beta_k=ck\), and \(L_{0,k}=\) largest even integer \(\le2^{k/2}\), \(M_k=2^kL_{0,k}\asymp2^{3k/2}\). Assume
\[
c>C_1\log2,\qquad c>\frac{288\ln2}{\pi^2}=20.226382\ldots,
\tag{1.23}
\]
and \(c\) large enough that \(\beta_k\ge1\) and the threshold in (1.19) holds for all large \(k\). Then eventually:

1. **Diagonal `(H1)` holds (`PROVED` from Theorem 1):** with \(A_k=(2^k-2)/(12ck)\to\infty\), \(L_{0,k}\le2^{k/2}\le c_0e^{A_k/2}\) and \(2n_0+4\le L_{0,k}\), so the coarsest block law on \(\Lambda_{L_{0,k}}\) satisfies \(BP(n_0,1/2)\).
2. **Fine `BP` fails:** \(M_k\le R_k=e^{a\beta_k/16}\) by the second inequality in (1.23), and \(M_k\ge L_0(\beta_k,n_k,\varpi)\) because \(L_{0,k}=2^{k/2}\gg C_{\rm test}n_0/\sqrt\varpi\). Proposition 5' gives failure of \(BP_{\mu_{\rm Vill}(\beta_k,\Lambda_{M_k})}(n_k,\varpi)\) for every fixed \(\varpi>0\) eventually.
3. **Diagonal `(H2)` fails (`PROVED` from v7 Thm. 101/Cor. 102):** no \(C_A,\Gamma\) independent of \(k\) can satisfy \(C_{A,j}\le C_A\), \(\prod_{i=j}^kC_{B,i}\le\Gamma\) on the diagonal tower, since otherwise induction gives \(BP(n_k,\varpi)\) on the fine torus with \(\varpi=\min(1/2,1/C_A)/\Gamma>0\), contradiction.

**Literal \(c=50\).** It works if the untracked constant satisfies \(C_1<50/\ln2=72.1348\); since \(50>20.226\), the other condition holds. Thus "\(c=50\) ample" is **PROVED-CONDITIONAL** on \(C_1<72.13\), not unconditional. Correct values:
\[
\log_{10}L_{\max}(20)=17.99188,\qquad \log_{10}L_{\max}(30)=12952.35
\qquad(c=50),
\tag{1.24}
\]
(old \(46.45,3.238\times10^4\) were for \(c=20\)).

**U(1) caveats.** This is compact U(1) Villain only; full all-tori `(H1)` at fixed \(\beta\), fixed-\(\beta\) `(H2)`, and `(PT)` for \(\beta_k=o(k)\) remain open. No SU(2) Yang-Mills claim is made.

---

## 2. report repaired end-to-end

### 2.1 Theorem A (`PROVED-CONDITIONAL`; old A7 `COUNTEREXAMPLE`, endpoint repaired)

Keep the hypotheses `(H1)-(H3)`, `(C1)-(C3)`, `(N1)-(N2)` of `NOGO_THEOREM.md` §1. Correct the arithmetic:
\[
\frac BA=\frac{17}{44\pi^2},\qquad
X_{\min}:=\frac{2B}{A}=\frac{17}{22\pi^2}=0.0782936419\ldots
\tag{2.1}
\]
(the printed \(17/(44\pi^2)\) was a factor-2 typo).

**Theorem A1/A2 (`PROVED-CONDITIONAL`).** If an exit state \((x_\tau,R_\tau)\) lands in \(\mathcal K_{\rm land}\),
\[
\big(4x_\tau-\beta_{\rm sc}\big)_+s_W\le\eta_*+C_{\rm emb}\eta x_\tau^{-q},
\tag{A1}
\]
and therefore if \(X_*>\frac32A\) and
\[
\big(4(X_*-\tfrac32A)-\beta_{\rm sc}\big)_+s_W
>\eta_*+C_{\rm emb}r_0\Big(\frac{X_*}{X_*-\frac32A}\Big)^q,
\tag{A2}
\]
no exit lands. Proof: choose \(\beta_*\in[0,\beta_{\rm sc}]\) with \(\|A_\tau-\beta_*S_W\|_{\mathcal L}\le\eta_*\); use \(\|R_\tau\|_{\mathcal L}\le C_{\rm emb}\eta x_\tau^{-q}\), \(\eta\le r_0X_*^q\), \(x_\tau>X_*-\frac32A\).

**Corollary A2/A3 (`PROVED-CONDITIONAL`).** If \(X_*\ge3A\), then \(X_*/(X_*-\frac32A)\le2\) and \((X_*/(X_*-\frac32A))^q\le2^q\le4\); hence
\[
4(X_*-\tfrac32A)-\beta_{\rm sc}>\frac{\eta_*+4C_{\rm emb}r_0}{s_W}
\tag{A3}
\]
excludes landing. With \(\beta_{\rm sc}=0.348,s_W=C_{\rm emb}=1\), at \(X_*=1\), \(L=2\): left side \(=3.265732\); at \(L=3\): \(3.039780\).

**Corollary A4 (window and \(C_x\) squeeze; `PROVED-CONDITIONAL`).** Let \(R_*:=(\eta_*+4C_{\rm emb}r_0)/s_W\). If an exit lands, then
\[
X_*\le X_{\max}:=\max\Big\{3A,\ \frac{\beta_{\rm sc}}4+\frac32A+\frac{R_*}{4}\Big\},
\tag{A5}
\]
hence \(X_{\min}\le X_{\max}\) and
\[
C_x\le X_{\max}^{\,p}\Big(\frac A2-\frac{B}{X_{\max}}\Big).
\tag{A6}
\]
For \(p=2,\beta_{\rm sc}=0.348,R_*=0\), \(s_W=C_{\rm emb}=1\):
\[
\begin{array}{c|cccc}
L&2&3&4&5\\\hline
X_{\max}&0.1931339&0.3061099&0.3862677&0.4484429\\
C_x^{\rm upper}&7.1394\times10^{-4}&3.5579\times10^{-3}&7.6584\times10^{-3}&1.2406\times10^{-2}
\end{array}
\tag{2.2}
\]
The old executive-summary \(6.22\times10^{-4}\) is **withdrawn**: it dropped \(\max\{3A,\cdot\}\); at \(L=2\), \(\beta_{\rm sc}/4+\frac32A=0.183567<3A=0.193134\), so it is not an admissible \(X_*\). No-undershoot \(X_*\le\beta_{\rm sc}/4=0.087\) gives (p=2) \(2.4382,3.8644,4.8763,5.6612\times10^{-5}\) for \(L=2,3,4,5\).

**Old A7 is a `COUNTEREXAMPLE` as stated.** Take 1D \(\mathcal E=\mathcal L=\mathbb R\), \(S_W=s_W=C_{\rm emb}=1\), \(q=0,\rho=0,C_x=\kappa=C_2=0,\eta=0.02=3Q\) (so \(Q=0.006667\)), \(\eta_*=0.01,r_0=0.02,\beta_{\rm sc}=0.348\), \(X_*=0.079\), and \(L\) with \(A=11\ln(10^9)/(12\pi^2)=1.92473,\ B=17\ln(10^9)/(48\pi^4)=0.075347\); then \(B/X_*=0.953760<A/2=0.962365\), (C1) \(\eta\le r_0\), (C3) holds. At the available interior coupling \(x=0.08<\beta_{\rm sc}/4=0.087\), the entire tube \(4xS_W+[-\eta,\eta]=[0.30,0.34]\) lies in \([0,\beta_{\rm sc}]\subset\mathcal K_{\rm land}\) (in 1D \(\mathcal K_{\rm land}\supset[-\eta_*,\beta_{\rm sc}+\eta_*]\), so even with \(\eta_*=0\) it lands). Yet old A7 demanded
\[
Q\le\frac{(1-\rho)\eta_*}{3C_{\rm emb}}\Big(\frac{\beta_{\rm sc}}4\Big)^q=0.003333<0.006667=Q,
\]
a contradiction. Thus "any \(x\le\beta_{\rm sc}/4\)" is false.

**Corrected endpoint-only Corollary A4' (`PROVED-CONDITIONAL`).** Let \(Q>0\), \(\eta=3Q/(1-\rho)\), \(X_*\le\beta_{\rm sc}/4\), and set \(x:=\beta_{\rm sc}/4\) (available in the tube). If the whole tube \(B(x):=\{4xS_W+R:\|R\|_{\mathcal E}\le\eta x^{-q}\}\) is contained in \(\mathcal K_{\rm land}\), then
\[
Q\le\frac{(1-\rho)\eta_*}{3C_{\rm emb}}\Big(\frac{\beta_{\rm sc}}4\Big)^q.
\tag{A7'}
\]
**Proof.** Fix \(R\) with \(\|R\|_{\mathcal E}\le r:=\eta x^{-q}\). Since \(4x=\beta_{\rm sc}\), landing of both \(4xS_W+R\) and \(4xS_W-R\) gives, for some \(\beta_\pm\in[0,\beta_{\rm sc}]\) and \(t_\pm:=\beta_{\rm sc}-\beta_\pm\ge0\),
\[
\|R+t_+S_W\|_{\mathcal L}\le\eta_*,\qquad \|-R+t_-S_W\|_{\mathcal L}=\|R-t_-S_W\|_{\mathcal L}\le\eta_*.
\]
We use the **sign lemma**: for any vectors \(R,S\) in a normed space, at least one sign \(\sigma\in\{+1,-1\}\) satisfies \(\|\sigma R+tS\|\ge\|R\|\) for all \(t\ge0\). Indeed if both failed, there would exist \(t_+,t_->0\) with \(\|R+t_+S\|<\|R\|\) and \(\|R-t_-S\|<\|R\|\); both points lie in the open ball \(B(0,\|R\|)\), and their convex combination with weights \(t_-/(t_++t_-)\) and \(t_+/(t_++t_-)\) is \(R\), contradicting \(\|R\|\notin B(0,\|R\|)\). Applying the lemma to \(S=S_W\), if \(\|R\|_{\mathcal L}>\eta_*\), one of \(4xS_W\pm R\) cannot satisfy the necessary landing inequality for any \(\beta_*\in[0,\beta_{\rm sc}]\), contradicting tube containment. Hence \(\|R\|_{\mathcal L}\le\eta_*\) for all \(\|R\|_{\mathcal E}\le r\), i.e. \(C_{\rm emb}\eta x^{-q}\le\eta_*\). Substitute \(\eta=3Q/(1-\rho)\) and \(x=\beta_{\rm sc}/4\). \(\square\)

At the toy endpoint \(x=0.087\), the tube \([0.328,0.368]\) is not contained in the landing interval \([-\eta_*,\beta_{\rm sc}+\eta_*]=[-0.010,0.358]\), consistent with (A7'). The convexity/sign lemma is numerically sampled in `repair_checks.log` (no failures).

### 2.2 Theorem B: repaired statements (`PROVED`; B1 PSTS claim dissolved)

**B1 arithmetic (`PROVED`).** Fix \(j\), \(n\ge1\), \(M=2^n\); \(A_j\) rank one, and for \(i\ne j\), \(A_i\) has eigenvalues \(1\) and \(1/2\) with multiplicity \(M\). Then \(b_j(n)=0\) and
\[
b_i(n)=2\log2-\log(1+2^{-n})\ge b_i(1)=\log(8/3)=0.980829\ldots,
\]
so
\[
D=\sum_i2^{3-i}b_i(n)\ge(15-w_j)\log(8/3)\ge7\log(8/3)=6.8658048\ldots>\frac2{137}.
\tag{2.3}
\]
Limits: \(7\cdot2\ln2=9.70406\) (\(j=0\)), \(14\cdot2\ln2=19.40812\) (\(j=3\)). This arithmetic is **PROVED**.

**B1 PSTS scope (`COUNTEREXAMPLE` to the old claim).** At \(n=1\), \(M=2\), \(j=0\), the four transfer operators sit on \(s_0=(1,1,1),s_1=(2,1,1),\dots\). With \(Z(s_1,s_2,s_3,S)=\mathrm{Tr}(T_{s_1,s_2,s_3}^S)\) at the four aspect points:
\[
Z(1,1,1,1)=\mathrm{Tr}A_0=1,\quad Z(1,1,1,2)=\mathrm{Tr}A_0^2=1,
\]
\[
Z(2,1,1,1)=\mathrm{Tr}A_1=1+2\cdot\tfrac12=2,\quad
Z(2,1,1,2)=\mathrm{Tr}A_1^2=1+2\cdot\tfrac14=1.5.
\]
PSTS permutation symmetry requires \(Z(2,1,1,1)=Z(1,1,1,2)\), but \(2\ne1\). Hence this tuple is **not** a PSTS (nor reflection-positive torus system). The old "PSTS/spectral counterexample" statement is **dissolved** and the sentence calling each \(A_i\) a "positive reflection-positive finite-dimensional transfer matrix" must be read only as "positive self-adjoint finite-dimensional matrix \(e^{-H_i}\)" individually, not as a common PSTS. What survives (**PROVED/COUNTEREXAMPLE**): no argument using only the four numbers \(b_i\), the weights \((8,4,2,1)\), and positivity of four *independent* trace-class operators can force \(E\). Genuine PSTS/Wilson single-torus implications remain open (unproved).

*Context (not a proof here).* report Round 2 (`QUOTE`/audited `VERIFIED` in report) supplies a genuine simple permutation-symmetric PSTS family with \(b_3(3)=1.2288\times10^{-5}<1/4097\), \(X_3<1/8192\), and \(D(3)=3.2226>2/137\), refuting same-box four-bracket forcing. It also has \(D(6)=6.04\times10^{-10}\), so it does not address along-tuning \(E\).

**B2 Curie-Weiss (`PROVED`).** For \(\mu_{N,\beta}(\sigma)\propto e^{\beta S^2/(4N)}\):
\[
\frac{d\mu(\sigma_i=\cdot\mid\sigma_{-i})}{d\mathrm{Unif}}=1\pm\tanh\!\Big(\frac{\beta S_{-i}}{N}\Big)\in[1-\tanh\beta,1+\tanh\beta].
\tag{2.4}
\]
The heat-bath Dirichlet form at \(S\) is \(E(S)=\frac1N\sum_i\mathbb E[1-\tanh^2(\beta S_{-i}/N)]\le1\). Hubbard-Stratonovich gives \(\mathbb E[S^2]\ge\frac56N\), hence
\[
\mathrm{gap}(P_N)\le\frac{E(S)}{\mathrm{Var}(S)}\le\frac{6}{5N}\to0.
\tag{2.5}
\]
Moreover \(\mathrm{Var}(S)=\mathbb E[S^2]\ge N\): by \(\mathbb E_\beta[S^2]=4N\frac{d}{d\beta}\log Z_{N,\beta}\), its derivative is \((4N)^{-1}\mathrm{Var}_\beta(S^2)\ge0\), and at \(\beta=0\) it equals \(N\). Combined with \(E(S)\le1\), this proves the sharper
\[
\frac{E(S)}{\mathrm{Var}(S)}\le\frac1N,
\tag{2.6}
\]
so ledger line 492 can be retained with this added justification (otherwise (2.5) suffices). The same representation gives \(Z_{N,\beta}/2^N\to(1-\beta/2)^{-1/2}\), hence
\[
D_N=16\log Z_{N,\beta}-\log Z_{16N,\beta}\longrightarrow15c(\beta),\qquad
c(\beta)=-\frac12\log(1-\beta/2).
\tag{2.7}
\]
At \(\beta=0.04\): \(15c=0.1515203>2/137\); \(\beta_c=2(1-e^{-4/2055})=0.0038891577\). Finite enumeration \(N=2,4,6,8\) in `repair_checks.log` confirms (2.5)-(2.6). B2 is a mean-field nonlocal counterexample, not a gauge model.

**B3 (`QUOTE` only).** The gauge-invariant single-link separation is One Cube Prop. 133(ii) as quoted in `NOGO_THEOREM.md` §3.2; it is not re-proved here.

### 2.3 Theorem C: repaired definitions and scope

**C0-C3 (`PROVED`).** Lemma C0's factorization is
\[
Z_{L,m}=\prod_{k\in[0,L)^3}\big[2\sinh(\tfrac L2\omega_k(m))\big]^{-1},\qquad
\omega_k(m)=2\operatorname{arsinh}\sqrt{\frac{m^2}{4}+\sum_{j=1}^3\sin^2\frac{\pi k_j}{L}}.
\tag{2.8}
\]
The zero mode gives \(\log Z_{L,m}=\log(1/m)+\log Z_0^{\rm excl}(L)+o(1)\), hence
\[
D_{L,m}=15\log\frac1m+D_0^{\rm excl}(L)+o(1)\to+\infty\qquad(m\downarrow0)
\tag{2.9}
\]
at fixed \(L\ge2\) (Theorem C1). Numerics reproduce \(\log Z_0^{\rm excl}(8)=-4096.6022984126\), \(D_0^{\rm excl}(8)=-17.3009731420\), and \(D_{8,m}\) table; a direct \(16\times16\) real-space determinant at \(L=2,m=0.7\) matches (2.8) to \(1.8\times10^{-15}\).

**C2 definition fix (`PROVED`).** Define \(A_{L,m}:=T_{L,m}^n\) (not \(T_{L,m}^nP_0\)) and \(\vartheta_{L,m}(n):=\mathrm{Tr}(T_{L,m}^n)-1\). With \(P_0\) the top-eigenvector projection, \(\mathrm{Tr}(T^nP_0)=1\) identically, so the old definition made \(\theta\equiv0\). With the fix, Fock factorization gives
\[
\vartheta_{L,m}(n)+1=\prod_k(1-e^{-n\omega_k(m)})^{-1}
\ge(1-e^{-n\omega_0(m)})^{-1},
\]
so
\[
\vartheta_{L,m}(n)\ge\frac{e^{-n\omega_0(m)}}{1-e^{-n\omega_0(m)}}\sim\frac1{nm}\to+\infty
\qquad(m\downarrow0)
\tag{2.10}
\]
for fixed \(n\ge1\). C3 (massless gap zero) is immediate; the U(1) Coulomb phase is `QUOTE`.

**C4 corrected scope.** **Part 1 (`PROVED`):** for every fixed box \(L\ge2\), the massive free scalar family satisfies reflection positivity, positive transfer matrix, Gaussian domination/chessboard, hypercubic symmetry, yet \(D_{L,m}\to+\infty\) and \(\vartheta_{L,m}(n)\to+\infty\) as \(m\downarrow0\). This refutes any bound \(D\le2/137\) or \(\vartheta\le1/2055\) at fixed box with constants **uniform in \(m\)** from those axioms alone; it does not refute a statement where the box is allowed to depend on the mass (each fixed \(m>0\) is gapped and can use a larger box). **Part 2 (`PROOF SKETCH WITH GAPS` / `QUOTE`):** the massless periodic scalar at \(m=0\) has a non-normalizable constant zero mode unless a zero-mode prescription/fixing is stated; the 4D compact U(1) Coulomb-phase masslessness is a literature `QUOTE` (Guth 1980; Fröhlich-Spencer 1982), not proved here. The sentence "a proof of E must use a quantitative lower bound on the mass gap (equivalently non-Gaussian input)" is replaced by the weaker correct statement: **a proof of E must use some non-positivity/non-Gaussian input (e.g. locality/asymptotic freedom or a quantitative gap), not reflection positivity/Gaussian domination alone; it need not prove a quantitative gap as an intermediate step.**

---

## 3. Route audit: what still kills a principal route, what dissolves

| Principal route | Status after repair | Reason |
|---|---|---|
| **Direct R1-L1 → R4 landing without middle bridge** | **Still blocked/narrowed** (`PROVED-CONDITIONAL`) | Corrected Theorem A1/A2/A3/A5/A6 survive unchanged in logic; at natural \(X_*\ge1,L=2,3\), (A3) excludes landing for modest \(\eta_*,r_0\), else \(C_x\le O(10^{-4})\)-\(10^{-5}\). The old interior whole-tube A7 is withdrawn, but the endpoint A4' remains. All depends on unproved `(N1)-(N2)` and untracked 4D constants. |
| **Single-transverse-torus bound ⇒ E for genuine PSTS/Wilson** | **B1 as PSTS no-go DISSOLVES**; same-box PSTS forcing still killed by report Round 2; along-tuning/larger-box implication open (unproved) | B1 tuple violates permutation symmetry \(Z(2,1,1,1)\ne Z(1,1,1,2)\); it only kills an implication from four independent operator spectra. report's valid PSTS has \(b_3\) tiny and \(D(3)=3.22\) at the same box, but \(D(6)\approx6\times10^{-10}\); no PSTS along-tuning counterexample or `C\ge2` proof is known. |
| **Single-link/local conditional bound ⇒ BP/E/uniform gap** | **Still blocked, narrowed** | B2 (`PROVED`, Curie-Weiss, non-gauge) shows conditional density \(1\pm\tanh\beta\) is compatible with gap \(\le1/N\to0\), no spatial decay, and \(D\to15c(\beta)>2/137\). B3 is only a `QUOTE` (gauge-invariant One Cube), not re-proved; actual 4D Wilson single-link-only routes remain blocked heuristically/open. |
| **Pure reflection positivity / Gaussian domination / chessboard ⇒ E or gap** | **Still blocked in corrected scope** | C1/C2/C4 Part 1 `PROVED` for massive free scalar uniformly in mass at fixed box; no uniform-in-\(m\) bound follows. Part 2 (massless/U(1) gapless) rests on a zero-mode convention plus `QUOTE` of the U(1) Coulomb phase; do not cite it as an internal proof. "Must prove quantitative gap" weakened to "must use non-Gaussian/non-positivity input". |
| **U(1) Villain diagonal `(H1)` holds while diagonal `(H2)` fails** | **Conditional theorem stands** (`PROVED-CONDITIONAL`) | Repaired Lemma 3/Proposition 5' + Theorem 1 give diagonal `(H1)` and fine `BP` failure on \(L_0\le M\le R\); v7 induction gives diagonal `(H2)` failure for any sufficiently large \(c>C_1\log2\), \(c>20.226\); literal \(c=50\) conditional on \(C_1<72.13\). This is a compact U(1) toy/testbed, not an SU(2) Yang-Mills route; full all-tori `(H1)`, fixed-\(\beta\) `(H2)`, and sublinear tunings remain open (unproved). |

**Alleged no-gos/claims that dissolve or narrow:**

- **report B1 as a PSTS/spectral no-go:** dissolves; only the independent-operator-tuple arithmetic obstruction survives.
- **report old A7 ("any \(x\le\beta_{\rm sc}/4\)"):** false by the 1D toy `COUNTEREXAMPLE`; only the endpoint \(x=\beta_{\rm sc}/4\) version (A7') is proved, using both \(\pm R\) and convexity.
- **report Proposition 5 Case 2 / Remark 2 / all-\(M\) Cor. 6:** withdrawn/`PROOF SKETCH WITH GAPS`: no uniform-in-boundary local TV bound is proved, and boxes can wrap. Only \(L_0\le M\le R\) and the diagonal tower survive.
- **"\(C_1\) explicit, \(c=50\) ample":** \(C_1\) is existential; literal \(c=50\) becomes conditional on \(C_1<72.13\).
- **report Lemma 3 old proof details:** \(\det(D^TD)=0\), full \(\Delta_3\le24\), harmonic norm \(\ge cM^4\), \(O(M^6e^{-c\beta M^4})\), "\(M^4\) cubes" all withdrawn; TV bound (1.15) with \(a=\pi^2/12\) survives after repair.
- **report Remark 1 aligned equality / old table:** equality only for \(6\mid n\); old small-\(\beta\) entries and \(L_{\max}\) values corrected; worst-case aligned is numerical.
- **report old \(M^8\) TV error on \(E_n\):** corrected to \(M^{12}n^{-4}e^{-a\beta}\); conclusion survives.
- **report \(X_{\min}\) fraction, \(C_x\le6.22\times10^{-4}\), "Corollary A4" label, C2 \(T^nP_0\), C4 Part 2/mass-gap wording:** corrected as above.
- **report B2 ledger \(1/N\):** not false; proved in (2.6) via \(\mathrm{Var}(S)\ge N\); theorem's \(6/(5N)\) is weaker and already proved.

---

## 4. Files and reproducibility

- `NOGO_REPAIRED.md` - this report.
  - Fourier aligned \(n=1,n=6\) table, corrected \(q e^{1/(12\beta)}\) entries, random search;
  - Cor. 1 tails, \(c_0,K_b,J\);
  - 4D Gaussian Maxwell \(R_n\) for \(n=2,3,4\), \(M=12,20,24\) (matching (1.4) table);
  - diagonal constants/\(\log_{10}L_{\max}\), thresholds \(c>20.226\), \(C_1<72.13\);
  - 4D torus cell counts, rank \(D_{\rm free}=45=3M^4-3\) (nullity 4 at \(M=2\)), \(\operatorname{rank}D_2=45\), \(dd^*\) row sum 24, exactness, harmonic \(K=1\) norm 1 and period 1, exponent arithmetic;
  - Theorem A tables, corrected \(X_{\min}\), A7 1D toy, endpoint tube, convexity/sign lemma sampling;
  - B1 arithmetic and PSTS symmetry violation, report Round-2 numbers; B2 constants and small-\(N\) enumeration; C free-scalar tables, direct determinant check, C2 definition check.
- `repair_checks.log` - output of `python3 repair_checks.py`.

All shared research files and other working directories were read-only; all new files are in `[internal archive]`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
