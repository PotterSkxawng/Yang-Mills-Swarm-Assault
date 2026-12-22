# RENORMALIZED_SPECTRUM - exact finite-volume spectrum in principal \(T_N=Ns\) scaling, emergence of the continuum/OS gap, and finite-size obstructions

**Companions:** `checks.py` (pure Python stdlib, deterministic), `checks.out`.
**Labels:** `QUOTE`, `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `CONJECTURE`; unresolved dynamical statements marked **OPEN**.

---

## 0. Verdict at a glance

1. **The exact finite-volume object in principal scaling is the normalized Wilson transfer operator \(T_{N,\ell}\) on a fixed physical torus \(\ell\)** (lattice sides \(L_j=\ell_j/a_N\), \(a_N=1/N\); for the cubic box time/spatial side \(s\), lattice box \(T_N=Ns\)). Its spectrum is pure point, \(1=\lambda_0>\lambda_1\ge\cdots\to0\), finite multiplicities, with the exact centre-sector decomposition \(T=\oplus_{e\in\mathbb Z_2^3}T_e\); the renormalized Hamiltonian is \(H_{N,\ell}:=-a_N^{-1}\log T_{N,\ell}\ge0\) with ground energy shifted to \(0\) by normalizing \(\|T\|=1\). No closed form for the full 4D Wilson spectrum is known or claimed; the exact statements are the spectral representation, the trace identities, and the conditional continuum spectral limit (§1, §2).

2. **Cutoff-uniform gap equivalence at a fixed physical box (`PROVED-CONDITIONAL on FV-LIM`).** Define `(FV-LIM)` (Def. 2.1): sector-resolved convergence of all renormalized finite-volume traces \(Z_{e,N}(\ell;t)=\operatorname{Tr}_{\mathcal H_e}e^{-tH_{N,\ell}}\) for every \(t>0\) to a discrete-spectrum finite-volume continuum transfer operator \(H_\ell^\infty\). Under `(FV-LIM)`:
   - the gap in each sector satisfies \(\gamma_{e,N}(\ell)\to\gamma_{e,\infty}(\ell)\) (`PROVED` in Lemma 2.2 from Laplace traces alone);
   - for every \(m<\gamma_{e,\infty}\) the finite-volume bound \(\gamma_{e,N}(\ell)\ge m\) holds for all \(N\ge N_0\); for every \(m>\gamma_{e,\infty}\) it fails eventually. At \(m=\gamma_{e,\infty}\) the sign of finite-\(N\) corrections is not determined, so the exact-threshold statement is only an \(\varepsilon\)-equivalence;
   - Smith's defect converges, \(D_N(h;\ell_0)\to D_\infty(\ell_0)=\sum_{i=0}^3w_i[2\log Z_{i,\infty}(\ell_0)-\log Z_{i,\infty}(2\ell_0)]\). Hence `(FV-LIM)` gives
     \[
     E\ \text{at }\ell_0\ (\forall N\ge K)\quad\Longleftrightarrow\quad D_\infty(\ell_0)\le\frac{2}{137}
     \]
     up to the borderline \(D_\infty=2/137\); if \(D_\infty<2/137\) then \(E\) holds at \(\ell_0\) for all \(N\ge K\), and every Smith dyadic rate \(m<\ell_0^{-1}\log(1/(C_*D_\infty))\) is available. Conversely \(E\) forces \(D_\infty\le2/137\). `(FV-LIM)` itself is **OPEN** for actual 4D Wilson theory.

3. **How a continuum/OS gap emerges (`PROVED-CONDITIONAL` on the existence of the limit state).** The exact one-sided uniform-gap theorem is Theorem 3.2: if there are cutoffs \(N_k\to\infty\) and physical box sizes \(s_k\to\infty\) with neutral finite-volume gaps \(\gamma_{0,N_k}(s_k)\ge m\), then every Def.-44 continuum limit of the finite-torus states has
   \[
   \sigma(H)\subset\{0\}\cup[m,\infty),\qquad 0\ \text{simple}
   \]
   (and gap \(\ge m\) if nontrivial). The proof is the covariance bound \(C_F(t)\le\|\phi_F\|^2e^{-mt}\) from the neutral gap, followed by the spectral-measure argument of Smith Prop. 669 / One Cube Thm. 46. Smith's dyadic consequence of \(E\), \(\gamma_{\mathrm{all},N}(2^j\ell_0)\ge m_{\ell_0}\) for all \(N\ge K,j\ge0\) with \(m_{\ell_0}\ge\ell_0^{-1}\log(3425/3416)=0.0026312/\ell_0\), supplies exactly such a growing-box diagonal \(j_k\to\infty\), provided a Def.-44 limit of those finite-torus states exists.

4. **Finite-size obstructions to naive equivalences (all explicit in §4, §5).**
   - **Fixed-box gap alone does not imply an OS gap** (`COUNTEREXAMPLE`): massless/critical finite-volume gap \(c/s>0\) for every \(s\), while \(m_{\rm OS}=0\).
   - **All-sector gap is not equivalent to neutral/OS gap** (`COUNTEREXAMPLE`): exact 8-sector positive transfer model has \(\gamma_0=20\), \(\gamma_f=0.01\), \(D=31.19\gg2/137\), \(D_{\rm zero}=4.1\times10^{-9}\); the exact 2+1D \(\mathbb Z_2\) deconfined transfer matrices give the same mechanism.
   - **OS gap does not force finite-volume gap \(\ge m_{\rm OS}\) uniformly** (`COUNTEREXAMPLE` in reflection-positive class): periodic transverse-field Ising chain below criticality has thermodynamic gap \(2(J-h)=1\) and finite-volume tunnelling gap \(3.55\times10^{-2}\) at \(L=4\) decaying to \(1.7\times10^{-10}\) at \(L=30\). Pure Wilson has no known tunnelling obstruction (expected unique vacuum), but no theorem gives \(\gamma_0(N,s)\ge m_{\rm OS}\) for all large \(s\); that is **OPEN**.
   - **Two scalar traces do not determine the spectrum or the exact gap** (`PROVED` moment lemma + exact pair): given \(\theta(t)=p_1\), \(\theta(2t)=p_2\), the extreme excited eigenvalue obeys \(p_2/p_1\le M\le\sqrt{p_2}\); two spectra with identical \(p_1,p_2\) (hence identical \(b_i,D\)) have gaps differing by \(\log(1.2)/t\).
   - **Gap alone does not control the thermal trace / multiplicity at the gap** (`COUNTEREXAMPLE`): \(M=1600\) states at gap \(3\), box time \(5\), give \(D=0.0146797>2/137\) (threshold \(M^*=1591.15\)), while gap and twist bounds hold.
   - **Dimensionless principal weak-coupling rotor obstruction (`PROOF SKETCH WITH GAPS` for Wilson; exact in reduced rotor):** on the weak-coupling branch \(\beta_{\rm eff}(s)\gg1\), the exact constant-mode rotor spectrum gives \(S\Delta_0=1/\beta_{\rm eff}\) (shape \(T_3\); \(2/\beta_{\rm eff}\) for \(T_0\)) \(\to0\) and \(\theta\sim\frac12(\pi\beta_{\rm eff})^{3/2}/\sqrt{c_1c_2c_3}\to\infty\), even though the physical gap is \(\sim1/(s\beta_{\rm eff})\to\infty\). E cannot hold on the weak-coupling principal branch; it requires \(\beta_{\rm eff}\lesssim0.1\)-\(0.3\), outside the rotor EFT.
   - **Quantifier obstruction** (`COUNTEREXAMPLE` abstract): pointwise `(FV-LIM)` at every fixed \(s\) plus continuum gap \(1\) does not prevent a sparse diagonal \((N_j,s_j)\) with gaps \(\to0\); however, a *diagonal selection* lemma (Lemma 3.5) shows pointwise convergence + continuum gaps \(\ge m\) does yield some good diagonal for every \(m'<m\).

5. **Bottom line.** There is no unconditional two-sided equivalence between the continuum OS gap and a uniform principal finite-volume gap. The exact theorem is one-sided: a uniform neutral lower bound along a growing-box cutoff diagonal implies the OS/continuum gap. Under `(FV-LIM)` at fixed boxes, cutoff-uniform finite-box gap statements and \(E\) are equivalent to continuum finite-box spectral statements. Every converse/native strengthening fails in explicit positivity-preserving or reflection-positive examples; for actual pure SU(2) Wilson theory the large-box converse and `(FV-LIM)` remain **OPEN**, and no unconditional result mass-gap advance is claimed.

---

## 1. Principal scaling and the exact finite-volume transfer data

### 1.1 Conventions and the principal trajectory

Fix compact connected simple \(G\) with centre \(Z(G)\) (for \(SU(2)\), \(Z(G)=\{\pm1\}\), \(K:=Z(G)^3\cong\mathbb Z_2^3\), \(M:=|K|=8\)). Use the FIXEDBOX convention
\[
a_N=\frac1N\downarrow0,\qquad \beta_N=\beta_N(h)\ \text{along asymptotic freedom},\qquad
\ell(\beta_N)=\log N+C(h)+o(1),
\]
where \(\ell(\beta)=\beta/c_1-\frac{51}{121}\log(1+\beta/4)\), \(c_1=11/(3\pi^2)\). (If Smith's cutoff \(a_N=L^{-N}\) is used, replace \(N\) by \(L^N\) in the physical-box parametrization; all spectral lemmas below only use \(a_N\downarrow0\) with \(\ell_j/a_N\in\mathbb N\).)

A **principal \(T_N=Ns\) box** has physical spatial torus
\[
\mathbb T(\ell)=(\mathbb R/\ell_1\mathbb Z)\times(\mathbb R/\ell_2\mathbb Z)\times(\mathbb R/\ell_3\mathbb Z),
\qquad \ell=(\ell_1,\ell_2,\ell_3)\ \text{fixed},
\]
lattice spatial sides \(L_j=\ell_j/a_N=N\ell_j\), and time extent \(\ell_0\) with \(M_0=\ell_0/a_N=N\ell_0\) lattice steps. The cubic box with \(\ell_1=\ell_2=\ell_3=\ell_0=s\) has lattice time/spatial side \(T_N=Ns\). For Smith's box pair \((\ell_0,2\ell_0)\) the four transverse spatial tori \(\mathbb T_i\) have \(i\) sides \(2\ell_0\) and \(3-i\) sides \(\ell_0\) (\(i=0,1,2,3\)), weights \(w_i=2^{3-i}\); in principal scaling their lattice sides are \(N\ell_0\) or \(2N\ell_0\) and their lattice time extent is \(N\ell_0\) (or \(2N\ell_0\) for the doubled trace). All four have fixed physical shape as \(N\to\infty\).

The bare-coupling law is needed only for the weak-coupling rotor evaluation (§4.5); the exact finite-\(N\) spectral identities in §1.2-§1.3 hold for every \(\beta_N>0\).

### 1.2 Transfer operator, sectors, renormalized Hamiltonian

Let \(T_{N,\ell}\) be the **normalized** Wilson transfer operator on the spatial torus \(T_{N,\ell}\), acting on the gauge-invariant Hilbert space
\[
\mathcal H_\ell=P_0L^2\bigl(G^{E(T_{N,\ell})}\bigr),\qquad P_0=\text{orthogonal projection onto gauge-invariant functions}.
\]
In temporal gauge (p over spatial plaquettes, e over spatial links) its kernel is
\[
(T_{N,\ell}f)(U')=\int\prod_e dU_e\,
\Bigl[\prod_p w_\beta(U'_p)w_\beta(U_p)\Bigr]^{1/2}
\prod_e w_\beta(U'_eU_e^{-1})\,f(U),
\qquad w_\beta(g)=e^{(\beta/2)\operatorname{Tr}g},
\]
with \(T_{N,\ell}\) normalized so that its top eigenvalue is \(1\). We use Smith Prop. 3.5 (`QUOTE`; see also `FVC_THEOREM` §1.1):

- \(T_{N,\ell}\) is positive, injective, compact, self-adjoint, trace class and positivity improving on \(\mathcal H_\ell\);
- its spectrum is \(1=\lambda_0>\lambda_1\ge\lambda_2\ge\cdots>0\), \(\lambda_j\to0\), every eigenvalue of finite multiplicity, with a simple strictly positive Perron vacuum \(\Omega\);
- the centre-twist unitaries \(\mathsf C_k\) (\(k\in K=Z(G)^3\)) are unitary, commute with \(T_{N,\ell}\) and \(P_0\), and yield the orthogonal decomposition
  \[
  \mathcal H_\ell=\bigoplus_{e\in K}\mathcal H_e,\qquad
  \Pi_e=\frac1M\sum_{k\in K}\overline{\chi_e(k)}\,\mathsf C_k,\qquad
  T_{N,\ell}=\bigoplus_e T_{N,\ell,e},
  \]
  where \(\chi_e(k)\) are the characters of \(K\) (\((-1)^{e\cdot k}\) for \(SU(2)\)). \(\mathcal H_0=\Pi_0\mathcal H_\ell\) is the neutral (zero-electric-flux) sector; by uniqueness of the positive Perron vector \(\Omega\in\mathcal H_0\), and \(\lambda_{0,0}=1>\lambda_{e,0}\) for \(e\ne0\) (at finite \(N,S,\beta>0\); see `OS_TRANSFER_GAP` §1.1).

Let \(\lambda_{e,j}^{(N,\ell)}\) (\(j\ge0\), decreasing) be the eigenvalues of \(T_{N,\ell,e}\). Define the **renormalized finite-volume Hamiltonian**
\[
H_{N,\ell}:=-a_N^{-1}\log T_{N,\ell}\ge0,\qquad
\mathcal H_\ell=\bigoplus_e\mathcal H_e,\qquad
0\le E_{e,0}^{(N,\ell)}\le E_{e,1}^{(N,\ell)}\le\cdots,
\]
with \(E_{e,j}^{(N,\ell)}=-a_N^{-1}\log\lambda_{e,j}^{(N,\ell)}\in[0,\infty)\), \(E_{0,0}^{(N,\ell)}=0\). Its spectrum is pure point, each eigenvalue has finite multiplicity, and \(E_{e,j}\to\infty\) as \(j\to\infty\). The normalization \(\|T\|=1\) is the vacuum-energy subtraction: if \(\widetilde T\) is the unnormalized transfer operator with top eigenvalue \(\rho_{\max}\), then
\[
H_{N,\ell}=-a_N^{-1}\log\widetilde T_{N,\ell}+\bigl(a_N^{-1}\log\rho_{\max}\bigr)I,
\]
a constant shift; its gaps and relative traces are unaffected. All traces below are traces of the normalized operator, which are the bulk-free quantities in Smith's \(D_N\).

Define the sector gaps
\[
\gamma_{0,N}(\ell):=E_{0,1}^{(N,\ell)}=\min_{j\ge1}E_{0,j}^{(N,\ell)},\qquad
\gamma_{f,N}(\ell):=\min_{e\ne0,j\ge0}E_{e,j}^{(N,\ell)},\qquad
\gamma_{{\rm all},N}(\ell):=\min(\gamma_{0,N},\gamma_{f,N}),
\]
and the sector traces at physical inverse time \(t>0\)
\[
Z_{e,N}(\ell;t):=\operatorname{Tr}_{\mathcal H_e}e^{-tH_{N,\ell}}
=\sum_{j\ge0}e^{-tE_{e,j}^{(N,\ell)}}\quad(e\ne0),\qquad
Z_{0,N}(\ell;t):=1+\sum_{j\ge1}e^{-tE_{0,j}^{(N,\ell)}},
\]
and the full trace \(Z_N(\ell;t):=\sum_{e\in K}Z_{e,N}(\ell;t)=\operatorname{Tr}_{\mathcal H_\ell}e^{-tH_{N,\ell}}\).
At lattice time \(M=t/a_N\in\mathbb N\), \(e^{-tH_{N,\ell}}=T_{N,\ell}^{M}\) on each sector separately (the powers are the lattice transfer powers).

### 1.3 Exact trace identities and Smith's defect (`QUOTE`/`PROVED`; FVC §1.2)

For the four shapes \(\mathbb T_i(\ell_0)\), put
\[
Z_{i,N}(t):=Z_N(\mathbb T_i(\ell_0);t)\ \text{(full trace over all sectors)},\qquad
\theta_{i,N}(t):=Z_{i,N}(t)-1,
\]
\[
z_{i,N}(t):=Z_{0,N}(\mathbb T_i(\ell_0);t)-1=\sum_{j\ge1}e^{-tE_{0,j}^{(i,N)}},\qquad
\varphi_{i,N}(t):=\sum_{e\ne0}Z_{e,N}(\mathbb T_i(\ell_0);t)
=\sum_{e\ne0}\sum_{j\ge0}e^{-tE_{e,j}^{(i,N)}}.
\]
Then \(Z_{i,N}(t)=1+\theta_{i,N}(t)=1+z_{i,N}(t)+\varphi_{i,N}(t)\) and, with \(A_i=T_{N,\mathbb T_i}^{N\ell_0}\),
\[
\operatorname{Tr}A_i=1+\theta_{i,N}(\ell_0),\qquad \operatorname{Tr}A_i^2=1+\theta_{i,N}(2\ell_0).
\]
Smith's telescoping/purity identity is
\[
D_N(h;\ell_0)=16\log Z_N(\ell_0)-\log Z_N(2\ell_0)
=\sum_{i=0}^3w_i\,b_{i,N},\qquad
b_{i,N}:=2\log\bigl(1+\theta_{i,N}(\ell_0)\bigr)-\log\bigl(1+\theta_{i,N}(2\ell_0)\bigr)\ge0, \tag{1.1}
\]
with \(Z_N(\ell_0)\) the full Wilson partition function (all sectors). The sharp single-time sandwich is
\[
f(\theta_{i,N}(\ell_0))\le b_{i,N}\le2\log(1+\theta_{i,N}(\ell_0)),
\qquad f(t):=2\log(1+t)-\log(1+t^2). \tag{1.2}
\]
Consequences (`QUOTE` FVC Thm 2.1/2.4; numbers reproduced in `checks.out` §1):
- if \(E\) holds at \(\ell_0\) (\(D_N\le2/137\) for all \(N\ge K\)), then on each \(\mathbb T_i\)
  \[
  \theta_{i,N}(\ell_0)\le t_i:=f^{-1}(2/(137w_i)),\quad
  \ell_0\Delta_{0,i}^{(N)}\ge\log(1/t_i),\quad
  \ell_0\gamma_{f,i}^{(N)}\ge\log(1/t_i),
  \]
  with \(t_i=(0.000913242517,0.001828157642,0.003663036489,0.007353207196)\);
  the sharp zero-flux values are \(\ell_0\Delta_0^{(i)}\ge(6.998509,6.304447,5.609463,4.912619)\). For the flux gap the valid consequence is only \(\ell_0\gamma_f^{(i)}\ge\log(1/t_i)\) (from \(\max_{e\ne0,j}\lambda_{e,j}^n\le\varphi_i(\ell_0)\le\theta_i(\ell_0)\le t_i\)). The factor-7 values \(\log(7/t_i)=(8.944419,8.250357,7.555373,6.858529)\) printed in `FVC_THEOREM`/`OS_TRANSFER_GAP` are **withdrawn** (`RESULTS.md` errata): they require seven flux sectors of comparable top eigenvalue and do not follow from the sum bound. (If a rank/multiplicity \(m_f\) of flux states at the top is separately known, the corresponding bound is \(\log(m_f/t_i)\); no such lower bound on \(m_f\) is part of \(E\).)
- \(E\Rightarrow\) simple ground state, small flux weights \(q_i\le t_i\), and twist ratios \(r_i(k)\ge\sqrt{2e^{-D_*/w_i}-1}\), e.g. \(0.99817518\) for \(i=0\);
- the converse FVC criterion (`QUOTE` FVC Thm 2.2, with the flux-gap constant read as \(\gamma_f\) and not the withdrawn factor 7) is: zero-flux gap + short-time neutral trace + flux gap/trace-multiplicity (or twist bound) through explicit inequality (2.8) of FVC; on a dyadic box \(2^j\ell_0,\ j\ge12\), \(E\) is equivalent to this FVC package.

These are exact finite-\(N\) trace statements, independent of `(FV-LIM)`.

---

## 2. Renormalized finite-volume spectrum: convergence and exact relation to \(E\)

### 2.1 The finite-volume limit hypothesis `(FV-LIM)`

**Definition 2.1 (`FV-LIM`, `PROVED` definition; existence OPEN for Wilson).** Fix a physical spatial torus shape \(\ell=(\ell_1,\ell_2,\ell_3)\). Say `(FV-LIM)(\ell)` holds along the principal sequence \(a_N=1/N\) if for every centre sector \(e\in K\) and every \(t>0\),
\[
\lim_{N\to\infty}Z_{e,N}(\ell;t)=Z_{e,\infty}(\ell;t)<\infty, \tag{2.1}
\]
where the limits are the Laplace transforms of discrete spectra
\[
Z_{e,\infty}(\ell;t)=\delta_{e,0}+\sum_{j\ge1}e^{-tE_{e,j}^{(\infty)}(\ell)},\qquad
0\le\gamma_{e,\infty}(\ell)\le E_{e,1}^{(\infty)}\le E_{e,2}^{(\infty)}\le\cdots,
\]
with \(E_{e,j}^{(\infty)}\to\infty\) and every eigenvalue of finite multiplicity. Equivalently, there is a continuum finite-volume transfer operator (self-adjoint Hamiltonian \(H_\ell^\infty\) with compact resolvent and trace-class Gibbs semigroup \(e^{-tH_\ell^\infty}\)) whose sector traces are the limits. For `(FV-LIM)` on Smith's box we require it on the four shapes \(\mathbb T_i(\ell_0)\) (at all \(t>0\), in particular \(t=\ell_0,2\ell_0\)).

**Remark 2.1.** `(FV-LIM)` is a spectral/transfer convergence assumption on fixed physical tori. It is **not** implied by a Def.-44 continuum limit on \(\mathbb R^4\) (which is an infinite-volume vacuum-sector statement), nor by Smith's \(E\), and it is not proved for actual 4D Wilson theory at weak coupling. It is the precise additional input under which cutoff-uniform statements become continuum finite-box statements.

### 2.2 Lemma 2.2 - gaps from Laplace traces (`PROVED`)

Let \(E_j^{(N)}\ge0\) (\(j\ge1\)) be excited levels with finite multiplicities and \(L_N(t):=\sum_{j\ge1}e^{-tE_j^{(N)}}\to L(t):=\sum_{j\ge1}e^{-tE_j^\infty}\) for every \(t>0\), where \(0<E_1^\infty\le E_2^\infty\le\cdots\), \(E_j^\infty\to\infty\), every eigenvalue of finite multiplicity, and the series converges for every \(t>0\). Put \(g_N:=\inf_jE_j^{(N)}\) and \(g:=\inf_jE_j^\infty\). Then \(g_N\to g\).

*Proof.* (i) Suppose \(g_N\le g-\eta\) along a subsequence, \(\eta>0\). Then \(L_N(t)\ge e^{-t(g-\eta)}\) for every \(t>0\); passing to the limit gives \(L(t)\ge e^{-t(g-\eta)}\) for all \(t>0\). On the other hand, every limit level satisfies \(E_j^\infty\ge g\), so for \(t\ge1\),
\[
L(t)=\sum_{j\ge1}e^{-(t-1)E_j^\infty}e^{-E_j^\infty}
\le e^{-(t-1)g}L(1).
\]
Thus \(e^{-(t-1)g}L(1)\ge e^{-t(g-\eta)}\), i.e. \(e^{t\eta}L(1)\ge e^g\) for all \(t\ge1\), impossible as \(t\to\infty\) because \(L(1)<\infty\).
(ii) Suppose \(g_N\ge g+\eta\) along a subsequence. Fix \(0<t_0<t\). Since every \(E_j^{(N)}\ge g+\eta\),
\[
L_N(t)=\sum_j e^{-(t-t_0)E_j^{(N)}}e^{-t_0E_j^{(N)}}
\le e^{-(t-t_0)(g+\eta)}L_N(t_0).
\]
Passing to the limit yields \(L(t)\le e^{-(t-t_0)(g+\eta)}L(t_0)\) for all \(t>t_0\). But the limit has a level at \(g\), so \(L(t)\ge e^{-tg}\); hence \(e^{-tg}\le e^{-(t-t_0)(g+\eta)}L(t_0)\), impossible for large \(t\). Therefore \(g_N\to g\). \(\square\)

Applying Lemma 2.2 sectorwise to \(L_N(t)=Z_{e,N}(\ell;t)-\delta_{e,0}\) gives:

**Corollary 2.3 (fixed-box cutoff equivalence; `PROVED-CONDITIONAL on (FV-LIM)(\ell)`).** Under `(FV-LIM)(\ell)`, for every sector \(e\),
\[
\lim_{N\to\infty}\gamma_{e,N}(\ell)=\gamma_{e,\infty}(\ell).
\]
Consequently:
- for every \(m<\gamma_{e,\infty}(\ell)\) there exists \(N_0\) such that \(\gamma_{e,N}(\ell)\ge m\) for all \(N\ge N_0\);
- for every \(m>\gamma_{e,\infty}(\ell)\), \(\gamma_{e,N}(\ell)<m\) for all sufficiently large \(N\);
- at \(m=\gamma_{e,\infty}(\ell)\), the sign of the finite-\(N\) correction decides whether \(\gamma_{e,N}\ge m\) eventually; the exact threshold is not decided by `(FV-LIM)` alone.

In particular cutoff-uniform positivity of the finite-box gap is equivalent to positivity of the continuum finite-box gap, and for \(m_{\rm all}:=\min(\gamma_{0,\infty},\gamma_{f,\infty})\), \(\gamma_{{\rm all},N}\to m_{\rm all}\).

### 2.3 Proposition 2.4 - \(D_N\) convergence and \(E\) as a continuum finite-box condition (`PROVED-CONDITIONAL on (FV-LIM)`)

Assume `(FV-LIM)` on the four spatial tori \(\mathbb T_i(\ell_0)\). Write \(Z_{i,\infty}(t):=Z_{i,\infty}(\mathbb T_i(\ell_0);t)\) for the limit full trace at physical inverse time \(t\). Then
\[
D_N(h;\ell_0)\longrightarrow
D_\infty(\ell_0):=\sum_{i=0}^3w_i\Bigl[2\log Z_{i,\infty}(\ell_0)-\log Z_{i,\infty}(2\ell_0)\Bigr].
\]
Then:

1. If \(D_\infty(\ell_0)<2/137\), there exists \(K\) such that \(D_N(h;\ell_0)<2/137\) for all \(N\ge K\); i.e. Smith's \(E\) holds at \(\ell_0\). Moreover, for every \(\varepsilon>0\) with \(D_\infty+\varepsilon<2/137\) one may take \(K\) so that \(\sup_{N\ge K}D_N\le D_\infty+\varepsilon\), hence Smith's uniform dyadic gap constant satisfies
   \[
   m_{\ell_0}=\frac1{\ell_0}\log\frac1{C_*\sup_{N\ge K}D_N}
   \ge \frac1{\ell_0}\log\frac1{C_*(D_\infty+\varepsilon)}
   \quad\xrightarrow[\varepsilon\downarrow0]{}\quad
   \frac1{\ell_0}\log\frac1{C_*D_\infty},
   \]
   with \(C_*=1708/25\).
2. If \(E\) holds at \(\ell_0\) (i.e. \(D_N(h;\ell_0)\le2/137\) for all \(N\ge K\)), then \(D_\infty(\ell_0)\le2/137\). If \(D_\infty(\ell_0)>2/137\), \(E\) fails at \(\ell_0\).
3. At the borderline \(D_\infty(\ell_0)=2/137\), \(E\) depends on the sign of finite-\(N\) corrections and is not decided by `(FV-LIM)`.

*Proof.* By `(FV-LIM)`, each \(Z_{i,N}(\ell_0)\to Z_{i,\infty}(\ell_0)\in(1,\infty)\) and \(Z_{i,N}(2\ell_0)\to Z_{i,\infty}(2\ell_0)\in(1,\infty)\) (the ground state contributes \(1\); all traces finite). Hence each \(b_{i,N}=2\log Z_{i,N}(\ell_0)-\log Z_{i,N}(2\ell_0)\) converges to \(b_{i,\infty}\), so \(D_N\to D_\infty\). Since \(b_{i,N}\ge0\) (from \(\operatorname{Tr}A^2\le(\operatorname{Tr}A)^2\) for \(0\le A\le I\): \(1+\sum_j\lambda_j^{2n}\le1+2\sum_j\lambda_j^n+(\sum_j\lambda_j^n)^2\)), \(D_\infty\ge0\). If \(D_\infty<2/137\), choose \(\varepsilon>0\) with \(D_\infty+\varepsilon<2/137\); convergence gives \(|D_N-D_\infty|<\varepsilon\) for \(N\ge K\), so \(D_N<2/137\). The bound on \(\sup_{N\ge K}D_N\) follows by taking \(K\) large enough that \(|D_N-D_\infty|<\varepsilon\) for all \(N\ge K\), hence \(\sup_{N\ge K}D_N\le D_\infty+\varepsilon\). For (2), \(D_N\le2/137\) along all \(N\ge K\) and convergence give \(D_\infty\le2/137\). (3) is immediate from convergence (e.g. \(D_N=2/137\pm1/N\)). \(\square\)

**Remark 2.4a.** Thus, *conditional on `(FV-LIM)`*, Smith's \(E\) is not an essential "cutoff-uniform" mystery at a fixed box: it is exactly the strict inequality \(D_\infty(\ell_0)<2/137\) plus convergence (or \(\le\) with sign control). The entire open dynamical content is the existence of `(FV-LIM)` at weak coupling and the evaluation of the continuum finite-box defect \(D_\infty(\ell_0)\). Nothing in §2 proves either for actual Wilson theory.

### 2.4 Lemma 2.5 - what the two traces \(\theta(t),\theta(2t)\) determine about the spectrum (`PROVED`)

Let \(A\) be a positive trace-class operator with simple top eigenvalue \(1\) and excited eigenvalues \(\mu_j=\lambda_j^{M}\in[0,1)\), \(j\ge1\), finite sum \(p_1:=\sum_j\mu_j=\theta(t)\) and \(p_2:=\sum_j\mu_j^2=\theta(2t)\) at physical time \(t\). Let \(M_{\max}:=\max_j\mu_j\) (assume \(p_1>0\)), so the smallest excited physical energy is \(E_{\min}=-t^{-1}\log M_{\max}\). Then
\[
\frac{p_2}{p_1}\ \le\ M_{\max}\ \le\ \min\bigl(p_1,\sqrt{p_2}\bigr), \tag{2.2}
\]
hence
\[
-\frac1{2t}\log p_2\ \le\ E_{\min}\ \le\ \frac1t\log\frac{p_1}{p_2}. \tag{2.3}
\]
(Using \(M_{\max}\le p_1\) gives the weaker lower bound \(E_{\min}\ge-t^{-1}\log p_1\); since \(p_2\le p_1^2\), \(\sqrt{p_2}\le p_1\), so (2.3) is sharper when both moments are known.) Both endpoints of the admissible interval for \(M_{\max}\) are approached by finite spectra with the fixed moments \(p_1,p_2\):
- \(M_{\max}=p_2/p_1\) is attained exactly whenever \(p_1^2/p_2=n\in\mathbb N\) by \(n\) equal eigenvalues \(p_1/n\);
- \(M_{\max}\to\sqrt{p_2}\) from below is approached by one eigenvalue \(\sqrt{p_2-\eta}\) (\(\eta\downarrow0\)) plus many tiny eigenvalues summing to \(p_1-\sqrt{p_2-\eta}\) with sum of squares \(\le\eta\), tuned so the total sum of squares equals \(p_2\); as \(\eta\downarrow0\) the maximum tends to \(\sqrt{p_2}\) (not attained when \(p_1>\sqrt{p_2}\)).

In particular the two moments do not determine the exact spectrum or the exact gap. For a concrete pair with \(p_1=10^{-3}\), \(p_2=5\times10^{-7}\) (`checks.out` §2):
\[
\begin{aligned}
\text{A: }&\mu=(5\times10^{-4},\,5\times10^{-4}), &&M_{\max}=5\times10^{-4},\quad E_{\min}=\log 2=7.60090246;\\
\text{B: }&\mu=(6\times10^{-4},\,3.7320508\times10^{-4},\,2.6794919\times10^{-5}), &&M_{\max}=6\times10^{-4},\quad E_{\min}=7.41858090.
\end{aligned}
\]
Both have \(\theta(t)=10^{-3}\), \(\theta(2t)=5\times10^{-7}\), and hence the same \(b=2\log(1+p_1)-\log(1+p_2)=1.998500666\times10^{-3}\) and the same \(D\) for a single torus, yet their gaps differ by \(\log(1.2)=0.18232156\) in units \(1/t\). All bounds in (2.2)-(2.3) are attained only in the limit of many tiny eigenvalues for the upper endpoint; equality \(M_{\max}=\sqrt{p_2}\) for \(p_1>\sqrt{p_2}\) is impossible in finite dimension, hence "approached".

*Proof.* \(p_2=\sum_j\mu_j^2\le M_{\max}\sum_j\mu_j=M_{\max}p_1\) gives the lower bound. \(M_{\max}^2\le\sum_j\mu_j^2=p_2\) gives \(M_{\max}\le\sqrt{p_2}\); also \(M_{\max}\le p_1\). For the equal-eigenvalue attainment, if \(n=p_1^2/p_2\in\mathbb N\), set \(\mu_j=p_1/n\), then \(\sum\mu_j=p_1\), \(\sum\mu_j^2=p_1^2/n=p_2\). For the upper-endpoint construction, fix small \(\eta>0\), put \(\mu_1=\sqrt{p_2-\eta}\) and split the remaining mass \(p_1-\mu_1>0\) among \(N-1\) equal eigenvalues; taking \(N\) large makes their sum of squares \((p_1-\mu_1)^2/(N-1)<\eta\), so the total is \(<p_2\); then increase \(\mu_1\) slightly toward \(\sqrt{p_2}\) (and, if needed, adjust the remaining split) to restore total squares exactly \(p_2\). As \(\eta\to0,N\to\infty\), \(M_{\max}\to\sqrt{p_2}\) from below. \(\square\)

**Remark 2.5a.** FVC's sharp per-torus threshold \(t_i=f^{-1}(D_*/w_i)\) is consistent with (2.3): on the boundary \(b_i=D_*/w_i=\delta_i\), the relation \(2\log(1+p_1)-\log(1+p_2)=\delta_i\) admits \(p_2\le p_1^2\) with equality only at a single excited eigenvalue; the pair \((p_1,p_2)=(t_i,t_i^2)\) gives \(b_i=f(t_i)=\delta_i\) and gap \(-t^{-1}\log t_i=\log(1/t_i)/\ell_0\), exactly FVC's sharp bound. If more excited eigenvalues are present, \(p_2<p_1^2\) and the gap can be larger but the moment bound (2.3) still holds. The full exact spectrum requires all traces \(Z(t)\) for \(t>0\) (or all matrix elements), not the two values entering \(D_N\).

---

## 3. Emergence of a continuum / OS gap; the exact uniform-gap theorem

### 3.1 Finite-volume gap ⇒ covariance decay (`PROVED`; Smith Prop. 3.5/669; `OS_TRANSFER_GAP` Prop. 2.1)

Fix \(N\) and a spatial torus \(\mathbb T\). Let \(\Omega\) be the Perron vacuum of \(T=T_{N,\ell}\), \(H=-a_N^{-1}\log T\), and \(\omega(\cdot)=\langle\Omega,A_\cdot\Omega\rangle\) the gauge-invariant cylinder state. For a gauge-invariant \(F\) depending only on links in a contractible spatial region of one time slice, \(A_F\) is multiplication by \(F\) and preserves every centre sector; in particular \(v_F:=A_F\Omega\in\mathcal H_0\). Put \(\phi_F:=v_F-\omega(F)\Omega\in\mathcal H_0\cap\Omega^\perp\). For \(t=ka_N\in a_N\mathbb Z_{\ge0}\),
\[
\omega(\theta\overline F\cdot\tau_t F)-|\omega(F)|^2=\langle\phi_F,T^k\phi_F\rangle
\le e^{-m k a_N}\|\phi_F\|^2=e^{-mt}\|\phi_F\|^2, \tag{3.1}
\]
provided \(\gamma_{0,N}(\mathbb T)\ge m\). (If only \(\gamma_{{\rm all},N}\ge m\), then \(\gamma_{0,N}\ge m\) and (3.1) holds.) For bounded \(F\), \(\|\phi_F\|^2\le\operatorname{Var}(F)\le\|F\|_\infty^2\). Conversely, decay at rate \(m\) for all local gauge-invariant \(F\) implies \(\gamma_{0,N}\ge m\) on the cyclic subspace generated by local functions, hence on the whole neutral sector in the torus limit \(S\to\infty\) (Prop. 2.1 of `OS_TRANSFER_GAP`); at finite \(S\) the local cyclic subspace can be smaller than \(\mathcal H_0\), so the converse is one-sided in general.

### 3.2 Theorem 3.1 - uniform neutral gap on a growing-box diagonal ⇒ OS/continuum gap (`PROVED-CONDITIONAL on existence of the limit state`)

Let \(N_k\to\infty\) (so \(a_k:=a_{N_k}\to0\)) and physical spatial boxes \(\mathbb T_{s_k}\) with \(s_k\to\infty\) (any shapes with all sides \(\to\infty\); in particular principal boxes \(s_k=2^{j_k}\ell_0\)). Let \(\omega_k\) be the finite-torus cylinder states at cutoffs \(N_k\) with transfer matrices \(T_{k}\), and suppose
\[
\gamma_{0,N_k}(\mathbb T_{s_k})\ge m>0\qquad\text{for all }k. \tag{3.2}
\]
Suppose a continuum limit \((\mathcal H,\Omega,H,\psi)\) in the sense of One Cube Def. 44 exists along \(k\to\infty\) for the local gauge-invariant observables \(O_k(f)\) supported in fixed physical test regions (or, at fixed cutoff, a weak-* limit state \(\omega_N\) on local cylinder functions exists; compactness supplies subsequences). Then
\[
\sigma(H)\subset\{0\}\cup[m,\infty),
\]
and \(0\) is a simple eigenvalue; if \(\mathcal H\ne\mathbb C\Omega\), \(H\) has a mass gap of at least \(m\). In the fixed-cutoff version, every torus-limit state \(\omega_N\) has OS Hamiltonian \(H_N\) with \(\sigma(H_N)\subset\{0\}\cup[m,\infty)\) and simple vacuum.

*Proof.* For fixed \(f\in T\), the support of \(O_k(f)\) has a fixed finite physical diameter (test functions have compact support). For \(k\) large enough, its lattice support lies in a contractible box inside \(\mathbb T_{s_k}\), hence \(O_k(f)\) is centre-neutral. Let \(\phi_k(f):=A_{O_k(f)}\Omega_k-\omega_k(O_k(f))\Omega_k\in\mathcal H_{0,k}\cap\Omega_k^\perp\). By (3.1) with \(F=O_k(f)\),
\[
C_k^f(\tau):=\omega_k\bigl(\theta(\overline{O_k(f)})\tau_{\tau/a_k}O_k(f)\bigr)-|\omega_k(O_k(f))|^2
=\langle\phi_k(f),e^{-\tau H_{N_k,s_k}}\phi_k(f)\rangle
\le e^{-m\tau}\|\phi_k(f)\|^2
\]
for every dyadic \(\tau=t/a_k\ge0\). At \(\tau=0\), Def. 44 gives \(\|\phi_k(f)\|^2=\omega_k(|O_k(f)|^2)-|\omega_k(O_k(f))|^2\to\|\phi(f)\|^2\), where \(\phi(f)=\psi(f)-\langle\Omega,\psi(f)\rangle\Omega\). At general dyadic \(\tau\ge0\), Def. 44 gives
\[
\langle\phi(f),e^{-\tau H}\phi(f)\rangle
=\lim_k C_k^f(\tau)\le e^{-m\tau}\|\phi(f)\|^2.
\]
By strong continuity of \(e^{-\tau H}\) this holds for all \(\tau\ge0\). The linear span of \(\{\phi(f):f\in T\}\) is dense in \(\Omega^\perp\) (since \(\psi(T)\) is dense in \(\mathcal H\)). For any \(\phi\in\Omega^\perp\), the spectral measure \(\mu_\phi\) of \(H\) at \(\phi\) satisfies \(\int_{[0,\infty)}e^{-\tau E}d\mu_\phi(E)\le e^{-m\tau}\mu_\phi([0,\infty))\) for all \(\tau\ge0\). If \(\mu_\phi([0,m-\eta])>0\) for some \(\eta>0\), the left side is at least \(\mu_\phi([0,m-\eta])e^{-(m-\eta)\tau}\), which exceeds \(e^{-m\tau}\mu_\phi([0,\infty))\) for large \(\tau\) because \(e^{\eta\tau}>\mu_\phi([0,\infty))/\mu_\phi([0,m-\eta])\). Hence \(\mu_\phi([0,m))=0\) for all \(\phi\in\Omega^\perp\): \(\sigma(H)\cap[0,m)=\emptyset\) on \(\Omega^\perp\). Thus \(0\) is simple (a zero eigenvector in \(\Omega^\perp\) would give equality \(1\le e^{-m\tau}\) for all \(\tau\), impossible) and \(\sigma(H)\subset\{0\}\cup[m,\infty)\). If nontrivial, \(\Omega^\perp\ne\{0\}\) and the self-adjoint restriction \(H|_{\Omega^\perp}\) has nonempty spectrum, so there is spectrum in \([m,\infty)\). The fixed-cutoff torus-limit version is the same argument with \(S\to\infty\) and Smith Prop. 669 in place of Def. 44 (see `OS_TRANSFER_GAP` Prop. 2.4). \(\square\)

**Remark 3.1a (what is used).** Only (i) neutrality of local contractible observables (centre symmetry), (ii) the finite-volume neutral gap, and (iii) the existence of the limit state. No thermal trace bound is used in Theorem 3.1 itself. In Smith's route the thermal bound is used separately to produce the torus-limit state/continuum extraction on periodic tori (Lemma 10.70/Prop. 10.71); see `OS_TRANSFER_GAP` §2-§3.

### 3.3 Corollary 3.2 - Smith \(E\) ⇒ dyadic uniform gap ⇒ OS gap (`QUOTE`/`PROVED-CONDITIONAL`)

Assume Smith's \(E\) at admissible \(\ell_0\): \(D_N(h;\ell_0)\le2/137\) for all \(N\ge K\). Put \(C_*=1708/25\), \(q:=C_*\sup_{N\ge K}D_N(h;\ell_0)\le3416/3425<1\), and
\[
m_{\ell_0}:=\frac1{\ell_0}\log\frac1q\ \ge\ \frac1{\ell_0}\log\frac{3425}{3416}=0.0026311958/\ell_0.
\]
Smith Lemma 10.75 / FVC Thm 2.5 gives for every \(N\ge K\) and every \(j\ge0\) (with \(S_j=2^j\ell_0\); on the cubic torus \(T^{(j)}\) and on the four tori of the box):
\[
\gamma_{{\rm all},N}(2^j\ell_0)\ge m_{\ell_0},\qquad
\gamma_{0,N}(2^j\ell_0)\ge\gamma_f\text{ etc.};
\]
the base box \(j=0\) even satisfies the sharper \(c_i/\ell_0\) bounds of §1.3. In particular, for any sequence \(j_k\to\infty\) and \(N_k\to\infty\), (3.2) holds with \(m=m_{\ell_0}\). If a Def.-44 continuum limit of these finite-torus states exists along a subsequence (the Smith/One Cube extraction hypothesis; `PROVED-CONDITIONAL` on existence and OS reconstruction), Theorem 3.1 yields
\[
\sigma(H)\subset\{0\}\cup[m_{\ell_0},\infty),\qquad 0\text{ simple},
\]
and the continuum limit has mass gap at least \(m_{\ell_0}\) if nontrivial. If additionally `(FV-LIM)` holds at \(\ell_0\) and \(D_\infty(\ell_0)<2/137\), Proposition 2.4 gives \(E\) at \(\ell_0\) for all large \(N\) and every rate \(m<\ell_0^{-1}\log(1/(C_*D_\infty(\ell_0)))\) is available.

**Remark 3.2a (where the principal scaling enters).** For each fixed \(j\), taking \(N\to\infty\) at physical box \(2^j\ell_0\) is exactly the principal \(T_N=Ns\) cutoff sequence at that box. \(E\) gives a bound uniform in \(N\) for all \(j\) simultaneously; choosing \(j_k\to\infty\) sends the physical box to infinity and activates Theorem 3.1. Without uniformity in \(N\) at each \(j\), pointwise limits alone would not give the diagonal lower bound (though see Lemma 3.5 and the sparse-dip example §5).

### 3.4 One Cube conditions: what they supply and do not (`QUOTE`; `CORE_REDERIVATION`, `OS_TRANSFER_GAP`)

- \(D(n,\alpha)\) (forest gauge, free-boundary \(\mathbb Z^4\)) gives a \(\mathbb Z^4\) transfer Hilbert space with gap \(\ge\log(1/\alpha)/(2n)\) in lattice units (Prop. 11/Thm. 43); along \(n_ka_k\le\ell\) every Def.-44 limit satisfies \(\sigma(H)\subset\{0\}\cup[\log(1/\alpha)/(2\ell),\infty)\). It is an infinite-spatial-volume/free-boundary statement; it gives no finite-torus all-sector gap, no flux gap, no thermal trace at fixed physical time, and no Smith defect bound. Nontriviality is separate (Prop. 192).
- \(BP_{\rm loc}(n,\varpi)\) gives local covariance decay and, after the torus limit, a **neutral** transfer gap \(m_n\ge16\varpi/(625e^2n)\); along a tuning every Def.-44 limit has gap \(\ge16\varpi/(625e^2\ell)\) (Cor. 65, Thm. 66/84). Local gauge-invariant functions are centre-neutral (Prop. 82(iv)), so \(BP_{\rm loc}\) supplies no finite-volume charged/flux gap \(\gamma_f\), no all-sector finite-box gap, and no thermal trace; \(BP_{\rm loc}\) along the weak-coupling tuning is **OPEN**.
- Neither route provides the finite-volume `(FV-LIM)` or the uniform diagonal conditions for the *actual* Wilson finite-torus spectra without separate inputs; our Theorem 3.1 is compatible with both once the corresponding finite-volume/limit hypotheses are supplied.

### 3.5 Lemma 3.3 - diagonal selection under pointwise convergence (`PROVED`)

Suppose for each \(j\in\mathbb N\) the cutoff sequence at a fixed box \(s_j\to\infty\) satisfies \(\gamma_{0,N}(s_j)\to\Delta_j\ge m>0\) as \(N\to\infty\). Then for every \(m'<m\) there exists a strictly increasing sequence \(N_j\to\infty\) such that \(\gamma_{0,N_j}(s_j)\ge m'\) for all \(j\).

*Proof.* For each \(j\), choose \(N_j\ge\max(j,N_{j-1}+1)\) so large that \(|\gamma_{0,N}(s_j)-\Delta_j|<m-m'\) for all \(N\ge N_j\). Then \(\gamma_{0,N_j}(s_j)\ge\Delta_j-(m-m')\ge m'\). \(\square\)

Thus, under pointwise `(FV-LIM)` at every physical box \(s_j\to\infty\) with continuum gaps \(\Delta_j\ge m\), one can select a cutoff diagonal satisfying the hypothesis of Theorem 3.1 (for every \(m'<m\)) without uniformity in \(s\) of the convergence rate. What fails without uniform control is only the assertion that *every* diagonal or *all* pairs \((N,s)\) obey the bound; see the sparse-dip counterexample §5.

### 3.6 What is and is not equivalent (summary table)

| Statement | Status |
|---|---|
| Fixed box \(s\): \(\gamma_{0,N}(s)\ge m\) for all \(N\ge N_0\) ⇔ continuum finite-box gap \(\gamma_{0,\infty}(s)>m\) (up to \(\varepsilon\)) | `PROVED-CONDITIONAL` on `(FV-LIM)(s)` (Cor. 2.3) |
| Fixed box gap \(\gamma_{0,N}(s)>0\) alone ⇒ OS gap \(m_{\rm OS}>0\) | **FALSE** (`COUNTEREXAMPLE`: massless free scalar/Ising finite-size gap \(c/s>0\), \(m_{\rm OS}=0\)) |
| \(E\) at \(\ell_0\) ⇒ dyadic \(\gamma_{{\rm all},N}(2^j\ell_0)\ge m_{\ell_0}\ \forall j\) ⇒ continuum OS gap \(\ge m_{\ell_0}\) | `QUOTE`/`PROVED`; final continuum step `PROVED-CONDITIONAL` on existence of Def.-44 limit |
| Under `(FV-LIM)` at the four tori: \(E\) at \(\ell_0\) ⇔ \(D_\infty(\ell_0)\le2/137\) (strict < ⇒ \(E\)) | `PROVED-CONDITIONAL` (Prop. 2.4) |
| Uniform neutral gap on *some* growing-box cutoff diagonal ⇒ continuum OS gap \(\ge m\) | `PROVED-CONDITIONAL` on Def.-44 limit (Theorem 3.1) |
| Continuum OS gap \(m_{\rm OS}>0\) ⇒ uniform neutral gap \(\ge m_{\rm OS}\) on all principal boxes (or all diagonals) | **FALSE** in RP/general class (tunnelling §5.2; sparse-dip §5.5); actual Wilson large-\(s\) version **OPEN**/expected only up to finite-size corrections |
| Neutral gap bound ⇒ all-sector bound | **FALSE** (flux sectors; §5.1); \(E\) gives both via extra flux control |
| Partial trace data \(\{\theta(\ell_0),\theta(2\ell_0)\}\) determine exact spectrum/gap | **FALSE** (Lemma 2.5) |
| Gap alone (even both gaps) ⇒ Smith \(E\) | **FALSE** (multiplicity/thermal trace §5.3; `OS_TRANSFER_GAP` §3-§6) |

---

## 4. Exact principal-scaling spectrum of the constant-mode (toron) rotor

This section records the only component whose finite-volume spectrum is exactly computable in closed form in the weak-coupling principal regime. For actual Wilson theory the reduction to free gluons + rotor is a `PROOF SKETCH WITH GAPS` (FIXEDBOX §3.1); the rotor quantum mechanics itself is exact (`PROVED` for the reduced model), and the formulas are checked numerically in `checks.out` §3.

### 4.1 Rotor transfer operator and exact spectrum (`PROVED` in reduced model; `QUOTE` FIXEDBOX §3.2/§3.4)

On spatial torus with physical sides \(s_1,s_2,s_3\) and Euclidean time extent \(s_0\), the constant holonomy modes live on \(T^3/\text{Weyl}\) (simultaneous inversion in \(SU(2)\)). In the weak-coupling reduction the rotor transfer operator over time \(s_0\) is the heat kernel at times
\[
x_j(s)=\frac{s_0\,s_j^2}{2\beta_{\rm eff}(s_0)\,V},\qquad V=s_1s_2s_3,\qquad
\beta_{\rm eff}(s_0):=c_1\bigl(C(h)-\log s_0\bigr), \tag{4.1}
\]
where \(c_1=11/(3\pi^2)\); this is FIXEDBOX's replacement of the bare lattice \(\beta\) by the renormalized coupling at the box scale \(s_0\). Equivalently define shape constants \(c_j:=s_0s_j^2/(2V)\) (dimensionless), so \(x_j=c_j/\beta_{\rm eff}(s_0)\). For Smith's four shapes at box time \(s_0=\ell_0=S\):
\[
\begin{array}{c|c}
i & (c_{i,1},c_{i,2},c_{i,3})\\ \hline
0\ (S,S,S) & (1/2,1/2,1/2)\\
1\ (2S,S,S) & (1,1/4,1/4)\\
2\ (2S,2S,S) & (1/2,1/2,1/8)\\
3\ (2S,2S,2S) & (1/4,1/4,1/4).
\end{array}
\]
The Hilbert space of Weyl-even functions on \(T^3\) has orthonormal basis indexed by Weyl orbits \(\{\pm m\}\), \(m\in\mathbb Z^3\), with \(m=0\) the vacuum. The transfer eigenvalues and centre sectors are
\[
\lambda_m^{(i)}=\exp\Bigl(-\sum_{j=1}^3x_{i,j}m_j^2\Bigr),\qquad
e\equiv m\pmod2\in\mathbb Z_2^3, \tag{4.2}
\]
with \(m\) and \(-m\) identified (one state per orbit), \(m=0\) in \(e=0\). Equivalently the sector trace generating functions are
\[
Z_{i,e}(\beta_{\rm eff};\tau)=\frac12\Bigl[\sum_{m\in\mathbb Z^3,\ m\equiv e(2)}
e^{-\tau\sum_j c_{i,j}m_j^2/\beta_{\rm eff}}+\delta_{e,0}\Bigr],\qquad
Z_{i,0}=\frac12\Bigl[\prod_{j=1}^3\theta_3(x_{i,j})+1\Bigr],
\]
and the twisted traces are (\(k\in\{0,1\}^3\), \(\theta_0:=\theta_3,\theta_1:=\theta_4\))
\[
\operatorname{Tr}\bigl(\mathsf C_k e^{-s_0H_{\rm rot}}\bigr)
=\frac12\Bigl[\prod_{j=1}^3\theta_{k_j}(x_{i,j})+1\Bigr],
\qquad
r_{i,k}=\frac{1+\prod_j\theta_{k_j}(x_{i,j})}{1+\prod_j\theta_3(x_{i,j})}. \tag{4.3}
\]
The exact physical gaps in sector \(e\) are the minimal \(\sum_j c_{i,j}m_j^2/(s_0\beta_{\rm eff})\) over \(m\equiv e\pmod2\), \(m\ne0\) for \(e=0\):
\[
\Delta_{0,i}^{\rm rot}=\frac{4\min_j c_{i,j}}{s_0\beta_{\rm eff}},\qquad
\Delta_{f,i}^{\rm rot}=\frac{\min_j c_{i,j}}{s_0\beta_{\rm eff}},\qquad
\Delta_{{\rm all},i}^{\rm rot}=\Delta_{f,i}^{\rm rot}. \tag{4.4}
\]
(For \(e\ne0\), the minimum is \(m_j=1\) on coordinates with \(e_j=1\), hence \(\sum_{j:e_j=1}c_{i,j}\); the smallest over nonzero \(e\) is \(\min_j c_{i,j}\). For \(e=0\), the smallest nonzero even vector has one entry \(\pm2\), cost \(4\min_jc_{i,j}\).) In particular
\[
s_0\Delta_{0}^{\rm rot}:\quad i=0:2/\beta_{\rm eff},\ i=1:1/\beta_{\rm eff},\ i=2:1/(2\beta_{\rm eff}),\ i=3:1/\beta_{\rm eff},
\]
\[
s_0\Delta_{{\rm all}}^{\rm rot}:\quad i=0:1/(2\beta_{\rm eff}),\ i=1:1/(4\beta_{\rm eff}),\ i=2:1/(8\beta_{\rm eff}),\ i=3:1/(4\beta_{\rm eff}).
\]
These reproduce FIXEDBOX §3.2 for fixed lattice box upon replacing \(\beta_{\rm eff}\to\beta_N\); along principal scaling the replacement is by \(\beta_{\rm eff}(s_0)\).

### 4.2 Principal weak-coupling spectrum: numerical table and E obstruction (`NUMERICAL` reduced rotor; `PROOF SKETCH WITH GAPS` for Wilson)

At fixed physical box \(s_0=1\) (so dimensionless and physical gaps coincide in the table), `checks.out` §3 gives for shape \(i=3\) (\(T_3\)) and various \(\beta_{\rm eff}\) (for general \(s_0\), multiply the dimensionless gap by \(1/s_0\)):
\[
\begin{array}{c|cccccc}
\beta_{\rm eff} & \theta(\ell_0) & p_0 & r_{100} & s_0\Delta_0 & s_0\Delta_{\rm all} & \Delta_0^{(\rm phys)}\\ \hline
100 & 2.227\times10^4 & 0.1250 & 2.245\times10^{-5} & 0.0100 & 0.0025 & 0.0100\\
10 & 7.038\times10^2 & 0.1256 & 7.094\times10^{-4} & 0.1000 & 0.0250 & 0.100\\
3 & 1.152\times10^2 & 0.1288 & 4.302\times10^{-3} & 0.3333 & 0.0833 & 0.333\\
1 & 2.177\times10^1 & 0.1442 & 2.206\times10^{-2} & 1.000 & 0.250 & 1.000\\
0.5 & 7.375 & 0.1824 & 7.323\times10^{-2} & 2.000 & 0.500 & 2.000\\
0.2 & 1.497 & 0.4087 & 0.4223 & 5.000 & 1.250 & 5.000\\
0.1 & 0.2891 & 0.7759 & 0.8274 & 10.000 & 2.500 & 10.000\\
0.05 & 0.02049 & 0.9799 & 0.9864 & 20.000 & 5.000 & 20.000
\end{array}
\]
(For \(T_0\) the dimensionless gap is \(2/\beta_{\rm eff}\); the table in `checks.out` §3 shows \(\theta\le t_0\) and \(s_0\Delta_0\ge6.9985\) simultaneously only for \(\beta_{\rm eff}\lesssim0.05\)-\(0.06\), while the gap threshold alone is \(\beta_{\rm eff}\le0.2858\).) Two features are important:

- In the weak-coupling principal regime \(\beta_{\rm eff}(s_0)\gg1\) (small physical box \(s_0\) since \(\beta_{\rm eff}=c_1(C-\log s_0)\)), the **dimensionless** box-time gaps \(s_0\Delta_0\sim1/\beta_{\rm eff}\to0\), \(s_0\Delta_{\rm all}\sim1/(4\beta_{\rm eff})\to0\), and the excited trace \(\theta\sim\frac12(\pi\beta_{\rm eff})^{3/2}/\sqrt{c_{1}c_{2}c_{3}}\to\infty\). Therefore Smith's necessary E bounds \(s_0\Delta_0\ge\log(1/t_i)\) and \(\theta\le t_i\) fail parametrically on the weak-coupling branch. This is the finite-size obstruction to applying \(E\) at weakly coupled principal boxes.
- The **physical** gap \(\Delta_0^{(\rm phys)}\sim1/(s_0\beta_{\rm eff})\) in the table (with \(s_0=1\)) is not small at small \(s_0\): along a tuning \(s_0=e^{-\beta_{\rm eff}/c_1}\) (for \(C=0\)) it grows like \(e^{\beta_{\rm eff}/c_1}/\beta_{\rm eff}\). Hence the weak-coupling obstruction is to E's dimensionless gap/thermal thresholds, not to an IR mass gap. Any E-satisfying box must lie at strong effective coupling \(\beta_{\rm eff}\lesssim0.1\)-\(0.3\), where the rotor EFT is outside its domain; this is the same reduction as FIXEDBOX §3.4/§4.

**Status.** The spectrum (4.2)-(4.4) is exact for the constant-mode rotor quantum mechanics (`PROVED`), and its formulas are verified directly against theta functions/Fourier sector projections in `checks.out` §3 (max error \(9.8\times10^{-13}\) at \(\beta_{\rm eff}=1\)). Identification of the actual Wilson transfer matrix with free nonconstant gluons + rotor in the principal weak-coupling regime is `PROOF SKETCH WITH GAPS` (standard adiabatic/zero-mode reduction; uniform error not proved). At large \(s_0\) (\(\beta_{\rm eff}\lesssim O(1)\)) the rotor formula is not a controlled approximation and no E/OS conclusion is drawn from it.

---

## 5. Finite-size obstructions and explicit counterexamples

All counterexamples in §5.1-§5.5 are exact finite-dimensional/positive transfer-operator or reflection-positive toy models, not claims about the actual 4D \(SU(2)\) Wilson transfer matrices at weak coupling; they show that no argument using only positivity, trace identities, gaps, or `(FV-LIM)` pointwise can establish the missing equivalences. Actual-Wilson status is stated in each item.

### 5.1 All-sector vs neutral/OS gap (`COUNTEREXAMPLE`, exact finite-rank/positive model; 2+1D \(\mathbb Z_2\) exact matrices)

Take the same positive self-adjoint transfer operator \(T\) on each of the four shape tori (box-time \(A=T^n\) at time \(s=1\)) with 8 centre sectors: on the neutral sector \(e=0\), eigenvalues \(1,e^{-20}\); on each of the seven nonzero sectors, one eigenvalue \(e^{-\varepsilon}\) with \(\varepsilon=0.01\) (and rest \(0\)); add a tiny strictly positive rank-one perturbation to make the kernel positivity improving without changing the numbers materially. Then at \(s=1\) on every torus:
\[
Z(1)=1+e^{-20}+7e^{-0.01}=7.930348838,\quad
Z(2)=1+e^{-40}+7e^{-0.02}=7.861390713,
\]
\[
b_{\rm full}=2\log Z(1)-\log Z(2)=2.079430522,\quad
D=15\,b_{\rm full}=31.191457837\ (2136.6\times 2/137),
\]
while \(b_{\rm zero}=2\log(1+e^{-20})-\log(1+e^{-40})=4.1223\times10^{-9}\), \(\gamma_0=20\), \(\gamma_f=\gamma_{\rm all}=0.01\). As \(\varepsilon\to0\) (deconfined/topological limit) \(\gamma_{{\rm all}}\to0\) and \(D\to15\log8=31.1916\), whereas the neutral sector remains gapped and \(b_{\rm zero}\to0\). The exact 2+1D \(\mathbb Z_2\) gauge transfer matrices of `FVC_THEOREM` §4.3 realize the same mechanism at \(\beta=1.5\): the neutral gap is \(O(5)\) while flux excitations are small/vanish, \(b_{\rm full}=1.385\gg2/137\), and \(b_{\rm zero}=5.15\times10^{-10}\). This disproves any claim that a neutral/OS gap implies a finite-volume all-sector gap or controls \(D\); \(E\) needs the separate flux/twist input.

### 5.2 Finitely many boxes and finite-volume tunnelling below the OS gap (`COUNTEREXAMPLE` in RP class; `NUMERICAL` exact JW)

A positive single finite-volume gap does not determine an infinite-volume gap. For a free massless scalar on \(T^3_s\), the finite-volume gap is the lowest nonzero momentum \(\sim2\pi/s>0\) for every \(s\), while the infinite-volume OS gap is \(0\). For a reflection-positive interacting example with a genuine positive OS gap but finite-volume total gap smaller than it, consider the periodic transverse-field Ising chain
\[
H=-J\sum_{i=1}^L\sigma_i^x\sigma_{i+1}^x-h\sum_{i=1}^L\sigma_i^z,\qquad J=1,\ h=0.5,
\]
in the ferromagnetic phase \(h<J\). Its infinite-volume quasiparticle gap is \(2(J-h)=1\). Jordan-Wigner gives exact finite-size ground energies in the NS (even parity) and R (odd parity) sectors,
\[
E_{\rm NS}=-\frac12\sum_{n=0}^{L-1}\varepsilon_{(2n+1)\pi/L},\qquad
E_{\rm R}=-\frac12\sum_{n=0}^{L-1}\varepsilon_{2\pi n/L},\qquad
\varepsilon_k=2\sqrt{J^2+h^2-2Jh\cos k}.
\]
The exact table (`checks.out` §4d; L=4 checked against dense diagonalization to \(3\times10^{-15}\)) is:
\[
\begin{array}{c|ccccccc}
L & 4 & 6 & 8 & 10 & 12 & 20 & 30\\ \hline
|E_{\rm NS}-E_{\rm R}| & 3.55\times10^{-2} & 6.89\times10^{-3} & 1.46\times10^{-3} & 3.21\times10^{-4} & 7.25\times10^{-5} & 2.15\times10^{-7} & 1.70\times10^{-10}
\end{array}
\]
This is a genuine reflection-positive (Euclidean) model whose periodic finite-volume gap tends to \(0\) while its thermodynamic/OS gap stays \(1\). This is a general obstruction to "OS gap \(m_{\rm OS}\) ⇒ finite-volume gap \(\ge m_{\rm OS}\)" in the reflection-positive class. Actual pure 4D \(SU(2)\) Wilson theory is expected to have a unique vacuum and no such tunnelling degeneracy, but no proof of \(\gamma_{0,N}(s)\ge m_{\rm OS}\) for all large \(s\) exists; that is **OPEN** (and would follow from strong large-volume spectral convergence, not from positivity alone).

### 5.3 Two traces do not determine the exact gap (`PROVED`; see Lemma 2.5)

The pair in §2.4 has identical \(p_1=\theta(t)=10^{-3}\) and \(p_2=\theta(2t)=5\times10^{-7}\), hence identical \(b_i\) and \(D\), but smallest excited energies \(7.60090246/t\) and \(7.41858090/t\), differing by \(\log(1.2)/t\). Thus the exact finite-volume spectrum cannot be reconstructed from the two-time data \(Z(t),Z(2t)\) entering \(D_N\); full traces for all \(t>0\) (equivalently the operator) are needed. The sharp FVC bound \(\ell_0\Delta_0\ge\log(1/t_i)\) still holds because it is an extremal inequality over all spectra consistent with \(D\); see §2.4.

### 5.4 Thermal/multiplicity obstruction at a fixed gap (`COUNTEREXAMPLE`; `checks.out` §4b)

Take a positive transfer operator with simple vacuum \(1\) and \(M\) degenerate excited states at physical gap \(\Delta=3\), box time \(S=5\), identical on all four tori. Then
\[
b(M)=2\log\bigl(1+Me^{-S\Delta}\bigr)-\log\bigl(1+Me^{-2S\Delta}\bigr),\qquad D(M)=15\,b(M).
\]
Solving \(D(M^*)=2/137\) gives \(M^*=1591.150065\); \(M=1600\) gives \(D=0.014679717>2/137\), and \(M=10^6\) gives \(D=8.006826\). All gaps (neutral and flux) are \(3\) and all twists equal to \(1\); the only failure is the thermal multiplicity at the gap. Hence neither a gap nor twist control implies \(E\); a short-time trace/multiplicity bound is independent input (FVC §2.6; `OS_TRANSFER_GAP` §3.3).

### 5.5 Sparse-dip quantifier obstruction (`COUNTEREXAMPLE` abstract positive spectra)

Let physical boxes \(s_j=2^{2^j}\) and cutoffs \(N_j\) grow so fast that \(N_j\ge s_j\) and \(N_j\gg 1\). For each pair \((N,s)\), define a normalized positive transfer operator on the same abstract Hilbert space with renormalized excited spectrum \(\{0,1,2,\ldots\}\) (gap \(1\)) if \(N\ne N_j\) or \(s\ne s_j\), and replace the first excited level \(1\) by \(\varepsilon_j=1/(1+\log_{10}N_j)\to0\) at the single sparse pair \((N_j,s_j)\). Then:
- for every fixed \(s\), at most one \(N\) is modified (\(\varepsilon_j\to0\) along a subsequence but only once per \(s\)); hence traces \(Z_N(s;t)\to Z_{\infty}(s;t)\) for every \(t>0\) at fixed \(s\): pointwise `(FV-LIM)` holds at every box with continuum gap \(1\);
- along the sparse diagonal \((N_j,s_j)\), the gap tends to \(0\).
Thus pointwise `(FV-LIM)` plus continuum gap \(1\) does **not** imply a uniform bound over all pairs \((N,s)\) or over every diagonal. It does not obstruct existence of a good diagonal (Lemma 3.3 selects one by choosing \(N_j\) large at each \(s_j\)). Actual-Wilson counterpart: uniform-in-\(N\) bounds at all boxes are extra information not furnished by pointwise continuum limits.

### 5.6 Dimensionless weak-coupling principal obstruction (`PROOF SKETCH WITH GAPS` for Wilson; exact rotor in §4)

As shown in §4.2, on the weak-coupling branch \(\beta_{\rm eff}(s_0)\gg1\), the rotor gives \(s_0\Delta_0=1/\beta_{\rm eff}\) (or \(2/\beta_{\rm eff}\) for cube) \(\to0\), \(s_0\Delta_{\rm all}=1/(4\beta_{\rm eff})\) (or \(1/(2\beta_{\rm eff})\)) \(\to0\), and \(\theta\sim(\pi\beta_{\rm eff})^{3/2}/\sqrt{c_1c_2c_3}\to\infty\). Smith's E necessary gap thresholds \(s_0\Delta_0\ge(6.9985,6.3044,5.6095,4.9126)\) on the four shapes therefore force \(\beta_{\rm eff}\le2/\log(1/t_0)=0.2858\) for \(T_0\) (and \(\le1/\log(1/t_3)=0.2035\) for \(T_3\)), while the trace threshold forces \(\beta_{\rm eff}\) even smaller (\(\lesssim0.05\)-\(0.06\)). This is far below the rotor's weak-coupling regime; the only E-capable principal boxes sit at strong effective coupling near the confinement crossover, exactly as FIXEDBOX §4 concluded. This is a finite-size obstruction to extending E/gap arguments from the perturbative principal branch; it is not a proof of failure of E at strong coupling (the principal trajectory remains **OPEN**).

### 5.7 What is not proved

- `(FV-LIM)` at fixed physical boxes for actual 4D Wilson theory is **OPEN**; no continuum finite-volume spectral limit along the weak-coupling tuning is constructed here.
- The existence of a Def.-44 continuum limit of finite-torus states along a growing-box diagonal (needed for the final step of Corollary 3.2) is **OPEN** (Smith supplies existence only conditionally on the Balaban/RG inputs).
- The large-volume converse for actual pure \(SU(2)\): whether \(\gamma_{0,N}(s)\to m_{\rm OS}\) from above or below, whether large-\(s\) finite-volume gaps are uniformly bounded below by \(m_{\rm OS}-o(1)\), and whether \(D_\infty(\ell_0)<2/137\) at any \(\ell_0\), are all **OPEN**.
- No counterexample in the actual 4D Wilson class is known to \(E\), to the principal-trajectory no-go, or to `(FV-LIM)`.

---

## 6. Checks performed (`checks.py` → `checks.out`, pure stdlib, deterministic)

1. **§1 FVC/Smith constants** (`checks.out` §1): \(D_*=2/137\), \(C_*=1708/25\), \(C_*D_*=3416/3425\), \(m_{\ell_0}\ge\log(3425/3416)=0.0026311958\); table of \(t_i=(9.132425171\times10^{-4},1.828157642\times10^{-3},3.663036489\times10^{-3},7.353207196\times10^{-3})\), \(\ell_0\Delta_0^{(i)}\) (and the valid flux bound \(\ell_0\gamma_f^{(i)}\ge\log(1/t_i)\); the withdrawn factor-7 values are printed only for bookkeeping), \(r_{\min}^{(i)}\); verifies \(f(t_i)=\delta_i\), \(e^{-f(t_i)}=(1+t_i^2)/(1+t_i)^2\), the purity sandwich on 1999 grid points, and the \(j=12\) dyadic threshold (\(q_{\max}^{4096}=2.0866\times10^{-5}<2.0222\times10^{-3}\); \(j=11\) uniform test \(5.3887<6.2035\) fails).
2. **§2 Trace-moment indeterminacy** (`checks.out` §2): explicit two spectra A and B with identical \(p_1=10^{-3},p_2=5\times10^{-7}\), identical \(b=1.998500666\times10^{-3}\), gaps \(7.60090246\) vs \(7.41858090\) (difference \(\log1.2=0.18232156\)); moment-bound consistency checked over a \((p_1,p_2)\) grid.
3. **§3 Toron rotor** (`checks.out` §3): theta-sum truncation; Fourier sector traces vs direct lattice sums for four shapes and eight sectors at \(\beta_{\rm eff}=1\) (max error \(9.8\times10^{-13}\)); tables of \(\theta\), \(p_0\), \(r_{100}\), \(S\Delta_0\), \(S\Delta_{\rm all}\), and physical gaps vs \(\beta_{\rm eff}=(100,\dots,0.02)\); along tuning \(C=0\), \(s=e^{-\beta_{\rm eff}/c_1}\) table showing \(S\Delta_0\to0\) while \(\Delta_0^{(\rm phys)}\to\infty\); gap threshold \(\beta_{\rm eff}\le0.285775\) and trace/gap window for cube.
4. **§4 Counterexamples** (`checks.out` §4): 8-sector model \(D=31.1914578\), \(b_{\rm zero}=4.1223\times10^{-9}\); thermal multiplicity threshold \(M^*=1591.150065\), \(D(1600)=0.014679717\), \(D(10^6)=8.006826\); sparse-dip table; periodic TFIM JW finite-size tunnelling table \(L=4,\dots,30\) with dense-diagonalization L=4 validation (\(3\times10^{-15}\)).
5. **§5 Positivity remark** (`checks.out` §5): strictly positive 4×4 matrix \(\operatorname{diag}(1,2\times10^{-6},10^{-8},10^{-8})+10^{-12}J\) has all entries positive, simple Perron \(1\), and small positive excited eigenvalues; illustrates that positivity/positivity-improvement does not restrict the arbitrary-spectrum counterexamples beyond simple top eigenvalue.

---

## 7. Bottom line for the team

- **Exact finite-volume spectrum in principal scaling:** the normalized Wilson transfer operator \(T_{N,\ell}\) on fixed physical torus \(\ell\) with \(H_{N,\ell}=-a_N^{-1}\log T_{N,\ell}\); pure point spectrum with exact centre-sector decomposition and trace identities (1.1)-(1.2). Under `(FV-LIM)` its low-lying spectrum converges to a continuum finite-box spectrum, gaps converge, and Smith's \(E\) becomes the continuum finite-box inequality \(D_\infty(\ell_0)<2/137\).
- **Continuum/OS gap:** emerges through the uniform-gap theorem (Theorem 3.1): a neutral gap \(\ge m\) uniform along a growing-box cutoff diagonal forces \(\sigma(H)\subset\{0\}\cup[m,\infty)\) in any Def.-44 continuum limit. Smith's \(E\) supplies such a diagonal via the dyadic tower with explicit rate \(m_{\ell_0}\ge0.0026312/\ell_0\) (`PROVED-CONDITIONAL` on the continuum limit/existence chain).
- **No two-sided uniform gap equivalence:** exact two-sided equivalence requires spectral convergence `(FV-LIM)` plus large-volume control and (for exact thresholds) sign information; finite-volume tunnelling, flux-sector degeneracy, trace-moment indeterminacy, thermal multiplicity, and the weak-coupling rotor all give explicit obstructions to native converses. For actual pure \(SU(2)\) Wilson theory the weak-coupling `(FV-LIM)`, the large-box gap limit, and \(E\) remain **OPEN**; no unconditional advance is claimed.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
