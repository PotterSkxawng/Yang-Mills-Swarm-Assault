# THRESHOLDS - sharp implications, extremal spectra, and quantifier audit for \(E,\mathrm{FVC},U1^*,S1_5,(B_{\rm tun})\)

**Work dir:** `[internal archive]` only.
**Labels:** `QUOTE`, `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `CONJECTURE`; unresolved items marked **OPEN**.

---

## 0. Verdict at a glance

1. **Clean exact backbone (`PROVED`):**
   \[
   \boxed{\ S1_5(s_5)\Longrightarrow U1^*(\eta_*)\Longrightarrow E
   \iff (B_{\rm tun})\ }
   \qquad\text{and}\qquad
   \boxed{\ S1_5(s_5)\Longrightarrow \mathrm{FVC}_{\rm full}(m_*,\ell_0/32,s_5)\Longrightarrow E. \ }
   \]
   Every arrow is strict in the positive-transfer spectral class (explicit counterexamples below). The exact short-time \(S1_5\) threshold for implying \(E\) is slightly larger:
   \[
   \boxed{\ S1_5(s)\Longrightarrow E\iff s\le s_5^\sharp:=H_*^{1/32}
   =0.787918392532\ldots,\quad
   H_*=f^{-1}(D_*/15)=4.8685499419\times10^{-4},\ }
   \]
   with \(s_5=\eta_*^{1/32}=0.787912395126\ldots<s_5^\sharp\), \(s_5^\sharp-s_5=5.9974\times10^{-6}\). At \(s_5^\sharp\), \(E\) holds but \(U1^*(\eta_*)\) and the standard full-gap FVC certificate at reference time \(\ell_0/32\) fail (`PROVED`/`COUNTEREXAMPLE`).

2. **FVC is not a single unqualified equivalent.** The exact two-time purity identity is iff for \(E\); the sufficient FVC package of `FVC_THEOREM` Theorem 2.2 is same-box sufficient but **not** same-box necessary. With an existential box size, \(E\) implies such a package on the dyadic dilation \(S_j=2^j\ell_0\), \(j\ge12\) (`PROVED`), so \(E\iff\exists\text{directed box FVC}\). Degenerate reference time \(t_0=t_f=\ell_0\) already suffices for the implication \(U1^*(\eta_*)\Rightarrow\mathrm{FVC}\); a strictly shorter reference time is not implied by \(U1^*\) (counterexample C4).

3. **Principal \((B_{\rm tun})\) is exactly equivalent to \(E\) (`PROVED` from quoted v4 Theorem 13(a) and MAC(2)/\(\Phi_*\)).** Forward: \((B_{\rm tun})\) at \(c=1/8192\) pins to a box with \(X\le u_0^{15/2}/64=9.713835\times10^{-5}<c\), then MAC gives \(D\le2/137\). Backward: from \(E\), the \(j=11\) dyadic bound \(\delta_{11}^{\max}=6.686121\times10^{-5}<c=1.220703\times10^{-4}\) gives a pinned one-box bound, hence \((B_{\rm tun})\). The weakest proved pinned single-cubic amplitude is \(x_*=2.711571818\times10^{-3}=22.2132\,c\), with \(\Phi_*(x_*)=2/137\); \((B_{\rm tun})\) at \(1/8192\) is stronger than \(B_*(x_*)\) at the same box but still equivalent to \(E\) because \(E\) supplies extra dyadic decay.

4. **No collapse in the hierarchy.** None of \(E\Rightarrow U1^*\), \(E\Rightarrow S1_5\), \(U1^*\Rightarrow S1_5\), \(\mathrm{FVC}\Rightarrow U1^*\), \(\mathrm{FVC}\Rightarrow S1_5\), same-box \(E\Rightarrow\mathrm{FVC}\) holds. The short-time threshold \(s_5^\sharp\) is exact even for strictly positive \(2\times2\) kernels; arbitrary degeneracy makes \(U1^*\)-satisfying spectra exceed \(s_5\) by factors \(1.96,9.31,86.6,7499\) for \(N=2,10,100,10^4\) (C1).

5. **Constants/audit corrections.** (i) `FVC_THEOREM`'s factor-7 flux-gap consequence \(\ell_0\Delta_{\rm flux}\ge\log(7/t_i)\) is **withdrawn** (C5: one occupied flux sector gives \(7.0086<8.9444\) while \(E\) holds strictly); valid is \(\log(1/t_i)\) or \(\log(m_f/t_i)\) with known multiplicity \(m_f\). (ii) `MINIMAL_EQUIVALENT_STATEMENT` line 166's "\(\delta_{10}^{\max}<1/8192\)" is numerically reversed: \(\delta_{10}^{\max}=9.892663\times10^{-4}>1/8192=1.220703\times10^{-4}>\delta_{11}^{\max}=6.686121\times10^{-5}\). The \(1/8192\) forward bound needs \(j=11\), not \(j=10\). (iii) report's logical wording on \(S1_5\) vs FVC/\(S1_m\) was already corrected in `THETA_S5_ATTACK` §2.2: larger \(m\) in \(S1_m\) is stronger, and \(S1_5\) is stronger than full-gap FVC and \(E\).

6. **Actual 4D SU(2) status:** every named target-\(E\), \(U1^*\), \(S1_5\), FVC inputs, \((B_{\rm tun})\)-remains **OPEN** along Smith's weak-coupling SU(2) tuning. All equivalences/implications here are deterministic algebraic/logical reductions, not proofs of the dynamical inequality. `No priority claim`.

---

## 1. Definitions and exact quantifiers

Unless stated otherwise, all statements are on the actual SU(2) Wilson transfer matrices along Smith's exact-shooting sequence \(\beta_N(h)\), on the four transverse tori
\[
\mathbb T_i(\ell_0)=((2\ell_0)^i,\ell_0^{3-i}),\qquad
w_i=2^{3-i}=(8,4,2,1),\qquad \sum_iw_i=15,
\]
with \(\theta_i(t)=\operatorname{Tr}(T_i^{\,t/a_N}P_{0,i})-1=\sum_{(e,j)\ne(0,0)}e^{-tE^{(i)}_{e,j}}\), \(z_i(t)\) neutral, \(\varphi_i(t)\) flux, \(\theta_i=z_i+\varphi_i\), and
\[
f(x):=2\log(1+x)-\log(1+x^2),\qquad
D_*:=\frac{2}{137}.
\]

| Symbol | Exact statement and quantifier order | Role |
|---|---|---|
| \(E\) | \(\exists\,\ell_0\in2M_{\rm B}\mathbb N\,\exists K\,\forall N\ge K:\ \sum_{i=0}^3w_i[2\log(1+\theta_i^{(N)}(\ell_0))-\log(1+\theta_i^{(N)}(2\ell_0))]\le D_*\) | Smith target; exact two-time iff (`QUOTE`/`PROVED`) |
| \(U1^*(\eta_*)\) | \(\exists\,\ell_0\,\exists K\,\forall N\ge K\,\forall i=0,\dots,3:\ \theta_i^{(N)}(\ell_0)\le\eta_*:=e^{1/2055}-1=4.867364226\times10^{-4}\) | Single-time sufficient |
| \(U1^{*\sharp}(H_*)\) | same with \(\eta_*\mapsto H_*:=f^{-1}(D_*/15)=4.868549942\times10^{-4}\) | Sharp uniform-purity necessary/sufficient envelope |
| \(S1_5(s)\) | \(\exists\,\ell_0\,\exists K\,\forall N\ge K\,\forall i:\ \theta_i^{(N)}(\ell_0/32)\le s\); named \(S1_5:=S1_5(s_5)\), \(s_5=\eta_*^{1/32}\) | Short-time sufficient |
| \(\mathrm{FVC}_{\rm exact}\) | same-box package (G0),(T0),(F0)/(Tw) of `FVC_THEOREM` Thm. 2.2 and \(\sum_iw_i2\log(1+X_i)\le D_*\) for all \(N\ge K\) | Sufficient, same-box; degenerate \(t_0=t_f=\ell_0\) allowed |
| \(\mathrm{FVC}_{\rm full}\) | same-box Cor. 2.3: \(\exists m>0,\Theta_i,\ell_{\rm ref}<\ell_0\) with \(\Delta_i\ge m\), \(\theta_i(\ell_{\rm ref})\le\Theta_i\), \(\sum_iw_i2\log(1+\Theta_ie^{-m(\ell_0-\ell_{\rm ref})})\le D_*\) | Sufficient; usually nondegenerate reference time |
| \(B_*(x)\) | \(\exists s\in2M_{\rm B}\mathbb N\,\exists K\,\forall N\ge K:\ X_{(2S_N)^3}(S_N)\le x\), \(S_N=sL^N\), \(X=\log(1+\theta^{\rm cub})\) | Pinned single-cubic torus; equivalent to \(E\) for fixed \(0<x\le x_*\) |
| \((B_{\rm tun})\) | \(\exists t_0>0\,\exists N_0\,\forall N\ge N_0\,\exists T_0\in\mathbb Z\) with \(3\le T_0\le Nt_0\) and \(X_{(2T_0)^3}(T_0;\beta_N)\le c:=1/8192\) | Principal moving box; here \(a_N=1/N\) notation as in `PRINCIPAL_BOX_ATTACK` |

**Quantifier notes (`PROVED`/`QUOTE`).**

1. \(E\) is **four tori and two times** for the **same** \(\ell_0\), uniformly over all \(N\ge K\). Replacing \(D_N\) by \(D(2S)\) etc. is exact algebra (Smith Prop. 4.36; `FVC_THEOREM` §1).
2. \(S1_5\) quantifies over a single time \(\ell_0/32\), not over \(2\ell_0\); it is a finite-temperature free-energy bound \(\gamma_i(t_*)\ge m_*:=\ell_0^{-1}\log(1/\eta_*)=7.627787808/\ell_0\), not a zero-temperature gap-only statement. \(\ell_0\) must satisfy \(\ell_0/a_N\in32\mathbb N\) and be uniform in \(N\).
3. \((B_{\rm tun})\) is **not** same-box \(S1_5\): it concerns the largest cubic torus at time \(T_0/N\), with one scalar threshold \(c=1/8192\), and allows \(T_0\le Nt_0\) (moving box). Pinned replacement (`ONEBOX_TRACE_ATTACK` §2.5, from v4 Thm.13(a)) at \(T_1=\lceil15Nt_0\rceil\) gives
   \[
   X_{(2T_1)^3}(T_1)<\frac{u_0^{T_1/(2T_0)}}{64}\le \frac{u_0^{15/2}}{64}=9.713835\times10^{-5}<c,\qquad u_0=\frac{32}{63}.
   \]
   Conversely a pinned bound with \(T_N=\lfloor Nt_1\rfloor\) is \((B_{\rm tun})\) with \(t_0=t_1\). Thus existentially over positive parameters, moving and pinned \((B_{\rm tun})\) are equivalent up to \(t_0\mapsto15t_0\) and integer rounding, with the same threshold \(c\) (`PROVED`, using v4 Thm.13(a), whose hypothesis is \(X\le1/8192\)).
4. If \((B_{\rm tun})\) is written for a v4 tuning distinct from Smith's exact-shooting sequence, identifying the two tunings is the extra trajectory-matching input \(M2\) (`QUOTE`/`OPEN` in `MINIMAL_EQUIVALENT_STATEMENT` §5). In this note we use the same sequence in the principal scaling coordinates of `PRINCIPAL_BOX_ATTACK`; no extra dynamical assumption is used in the deterministic equivalences.

---

## 2. Sharpest implications and non-implications (`PROVED`/`COUNTEREXAMPLE`)

### 2.1 Main diagram

\[
\begin{array}{ccccccccc}
S1_6&\Rightarrow&S1_5=S1_5(s_5)&\Rightarrow&U1^*(\eta_*)&\Rightarrow&E&\iff&(B_{\rm tun})\\
&&&&&\searrow&&&\\
S1_5(s_5)&\Rightarrow&\mathrm{FVC}_{\rm full}(m_*,\ell_0/32,s_5)&\Rightarrow&E&\iff&\exists\text{ dyadic-box }\mathrm{FVC}_{\rm exact}\\
\\
S1_5(s_5^\sharp)&\Rightarrow&E\iff(B_{\rm tun}),&
S1_5(s_5^\sharp)&\not\Rightarrow&U1^*(\eta_*)\ \&\ \mathrm{FVC}_{\rm full}(m_*,\ell_0/32,\cdot)\text{ at crude threshold}.&&
\end{array}
\]

All arrows are strict. `S1_m` uses threshold \(s_m=\eta_*^{2^{-m}}\) at time \(\ell_0/2^m\); power monotonicity gives \(S1_{m+1}\Rightarrow S1_m\), and counterexamples in `THETA_S5_ATTACK` §2.2 prove strictness. For \(m=5\) the exact \(E\)-threshold is \(s_5^\sharp=H_*^{1/32}\) (Theorem 2.1 below), so \(S1_5(s_5^\sharp)\) is a narrow strictly weaker-than-\(S1_6\), slightly stronger-than-\(S1_5\) sufficient condition.

### 2.2 Exact equivalence classes

1. **\(E\iff(B_{\rm tun})\) (`PROVED`).**
   - \((B_{\rm tun})\Rightarrow E\): pinning gives \(X(T_1)\le9.713835\times10^{-5}\); universal MAC(2)/\(\Phi_*\) gives
     \(D(2T_1)\le\Phi_*(X(T_1))\le\Phi_*(9.713835\times10^{-5})<2/137\) since \(X(T_1)<x_*=2.711572\times10^{-3}\) and \(\Phi_*\) is increasing. The Smith-Wilson identity turns \(D(2T_1)\) into \(D_N(h;\ell_0)\) at the fixed admissible side \(\ell_0\approx30t_0\) after the usual \(O(1/N)\) rounding, absorbed by the strict margin.
   - \(E\Rightarrow(B_{\rm tun})\): `FVC_THEOREM` Thm.2.5 / Smith Lemma 10.75 gives, for every \(j\ge0\) and \(N\ge K\),
     \[
     D_N(h;2^j\ell_0)\le C_*^{-1}q_{\max}^{2^j},\qquad C_*=\frac{1708}{25},\quad q_{\max}=\frac{3416}{3425}.
     \]
     At \(j=11\), \(\delta_{11}^{\max}=6.686121\times10^{-5}<c=1.220703\times10^{-4}\). On the corner torus \(i=3\) at box time \(S=2^{11}\ell_0\),
     \(X_{(2S)^3}(S)\le b_3(S)\le D_N(h;S)\le\delta_{11}^{\max}<c\), which is a pinned \((B_{\rm tun})\) witness with \(t_0=S\), \(T_0=N S\).
2. **\(E\iff B_*(x)\) for every fixed \(0<x\le x_*\) (`PROVED`, from quoted Smith/v4 inputs).** The forward direction uses the least dyadic \(j(x)\ge10\) with \(\delta_{j(x)}^{\max}\le x\) (for \(x=c\), \(j=11\); for \(x\ge\delta_{10}^{\max}\), \(j=10\)); the reverse uses MAC \(\Phi_*\). The largest proved threshold is
   \[
   x_*=2.711571818314\ldots\times10^{-3},\qquad
   \Phi_*(x_*)=2/137,\quad \Phi_*(x):=2\sum_{i=0}^3w_i\log\!\bigl(1+(e^{3^ix}-1)^2\bigr),
   \]
   so \(s_*=e^{x_*}-1=2.715251454\times10^{-3}\). This is \(22.2132\times c\); \((B_{\rm tun})\) uses the stronger amplitude \(c\) but is still an equivalent existential statement because \(E\)'s dyadic tower supplies \(x\le c\) at \(j=11\).
3. **Exact two-time criterion** \(E\iff\) the displayed \(D_N\le2/137\) equality is tautologically iff and requires the full four-torus pair \((\theta_i(\ell_0),\theta_i(2\ell_0))\). No single-time four-torus bound can be iff: the sufficient envelope uses \(2\log(1+X_i)\), the necessary envelope uses \(f(\theta_i)\), and the gap between them is \(O(\theta^2)\), attained at \(X=(0,0,0,t_3)\) with \(t_3=f^{-1}(D_*)=7.353207196\times10^{-3}\) (`FVC_THEOREM` Thm.2.1; checks §1-3). The exact slack at that vertex is \(2\log(1+t_3)-D_*=5.406819\times10^{-5}\) (\(0.3704\%\) of \(D_*\)).
4. **FVC equivalence is existential, not same-box.** \(\mathrm{FVC}_{\rm exact}\Rightarrow E\) on the same box (`FVC_THEOREM` Thm.2.2). \(E\) at \(\ell_0\) implies \(\mathrm{FVC}_{\rm exact}\) (and full-gap data) at the dilated box \(S_j=2^j\ell_0\) for \(j\ge12\), with explicit \(q_{\max}^{4096}=2.0866\times10^{-5}<\eta_*/(2b_3^{\rm S}/C_*)=2.0222\times10^{-3}\) (`FVC_THEOREM` Thm.2.5, checks §4). It is **not** implied on the same box: C3 at \(x=t_3\) has \(E\) equality yet \(2\log(1+x)-D_*=5.4068\times10^{-5}>0\), so the FVC single-time bound fails.

### 2.3 Sharp thresholds of the sufficient conditions

Let
\[
d_*:=e^{2/2055}-1,\quad
H_*:=f^{-1}\!\Bigl(\frac{2}{2055}\Bigr)=\frac{d_*}{1+\sqrt{1-d_*^2}}
=4.868549941855\times10^{-4},\quad
\eta_*=e^{1/2055}-1=4.867364226148\times10^{-4}.
\]
Then (checks §0):

| Condition (uniform over four tori, all \(N\ge K\)) | Sharp threshold for \(\Rightarrow E\) in the positive-transfer class | Proof / sharp spectrum |
|---|---:|---|
| \(\theta_i(t)\le s\) at \(t=\ell_0/32\) | \(s\le s_5^\sharp=H_*^{1/32}=0.7879183925323\) | `THETA_S5_ATTACK` Thm.2.1; sharp at equal single mode \(s^{32}=H_*\), realized by strictly positive \(T_s=[[1+s,1-s],[1-s,1+s]]/2\), 32 steps |
| Same, named \(S1_5\) threshold | \(s_5=\eta_*^{1/32}=0.7879123951264\) | Slightly conservative by \(5.9974\times10^{-6}\); \(15f(s_5^{32})=D_*-3.5537\times10^{-6}\) |
| \(\theta_i(\ell_0)\le X\) (uniform \(U1^*\)) | \(X\le X_{U1}:=\eta_*=e^{D_*/30}-1=4.867364226\times10^{-4}\) (by crude \(b\le2\log(1+X)\)); the exact-purity uniform sufficient threshold is \(X\le H_*=4.868549942\times10^{-4}\) when using \(f(X)\) | \(\eta_*\): exact for the crude exponential majorant and single-time FVC; \(H_*\): sharp for rank-one equality \(15f(H_*)=D_*\) |
| Full-gap FVC: \(\Delta_i\ge m,\theta_i(\ell_{\rm ref})\le\Theta\) uniform | \(\Theta e^{-m(\ell_0-\ell_{\rm ref})}\le\eta_*\), i.e. \(C_{\rm opt}=1/\eta_*=2054.50004055\) | `FVC_THEOREM` Cor.2.3; exact single-time boundary |
| Full-gap FVC with reference time tied to \(\ell_0/32\): \(\Theta=s,m=32\log(1/s)/\ell_0\) | \(s\le s_5\) | Needs \(s^{32}\le\eta_*\); at \(s_5^\sharp\), \(s^{32}=H_*>\eta_*\) so the crude FVC inequality fails (even though \(E\) holds) |
| \(S1_5(s)\Rightarrow U1^*(\eta_*)\) | \(s\le s_5\) | power monotonicity \(s^{32}\le\eta_*\) |
| \(S1_5(s)\Rightarrow E\) | \(s\le s_5^\sharp\) | exact Theorem 2.1 |
| Single-mode \(E\) per-torus necessary bound (asymmetric allowed) | \(\theta_i(\ell_0)\le t_i=f^{-1}(D_*/w_i)\) | \(t=(9.132425171,1.828157642,3.663036489,7.353207196)\times10^{-3}\) for weights \((8,4,2,1)\); checks §1 |
| Zero-flux/full gap necessary under \(E\) | \(\ell_0\Delta_{0,i}\ge\log(1/t_i)=(6.998509086,6.304446572,5.609462834,4.912618708)\); \(\ell_0\Delta_i\) same | sharp rank-one state at weight \(t_i\) |
| Flux gap necessary under \(E\) | only \(\ell_0\Delta_{{\rm flux},i}\ge\log(1/t_i)\), or \(\log(m_f/t_i)\) if \(m_f\) top flux states; **not** \(\log(7/t_i)\) | C5; factor-7 withdrawn (`RENORMALIZED_SPECTRUM` §1.3; `RESULTS.md` errata) |

The two uniform constants differ by
\[
H_*-\eta_*=1.185716\times10^{-7}\quad(2.436\times10^{-4}\text{ relative}),
\]
and the two short-time thresholds by
\[
s_5^\sharp-s_5=5.997406\times10^{-6}\quad(7.612\times10^{-6}\text{ relative}).
\]
This is the precise sense in which \(s_5\) and \(\eta_*\) are slightly conservative while \(s_5^\sharp,H_*\) are sharp for exact two-time purity.

### 2.4 Exact logical audit of FVC variants

1. **Exact package with nondegenerate/shorter reference (`PROVED`).** If \(0\le t_{0,i},t_{f,i}\le\ell_0\), the package of `FVC_THEOREM` Thm.2.2 is sufficient. Taking reference time equal to \(\ell_0\) gives a degenerate single-time version: \(U1^*(\eta_*)\Rightarrow\mathrm{FVC}_{\rm exact}\) (choose \(t_0=t_f=\ell_0\), \(m_i\) any positive lower bound for the actual gap, e.g. \(m_*\), and bounds \(z_i,\varphi_i\le\eta_*\); then \(X_i\le\eta_*\) and \(30\log(1+\eta_*)=D_*\)). It does not imply a strictly shorter-reference package: C4 satisfies \(U1^*(\eta_*)\) and \(E\), but for every \(\ell_{\rm ref}=(1-u)\ell_0\), \(u>0\), any gap \(m\le E_{\min}\) gives \(X\ge a_0+a_1(a_0/a_1)^u>\eta_*\), so the full-gap FVC single-time inequality fails at all shorter reference times.
2. **Full-gap FVC with \(\ell_{\rm ref}<\ell_0\) vs \(S1_5\).** \(S1_5(s_5)\) gives \(m=m_*,\ell_{\rm ref}=\ell_0/32,\Theta=s_5\), with \(\Theta e^{-m_*(\ell_0-\ell_{\rm ref})}=s_5^{32}=\eta_*\) exactly, so it implies full-gap FVC. Converse is false: C1b (two neutral modes, total \(\ell_0\)-trace \(\eta_*/2\)) satisfies full-gap FVC with \(X=\eta_*/2<\eta_*\), \(U1^*\), strict \(E\) (\(D=D_*-0.007299\)), yet \(\theta(\ell_0/32)=1.5090=1.9152\,s_5>s_5\). C2 (asymmetric single torus-3 mode at FVC boundary) also fails \(U1^*\) and \(S1_5\) while satisfying FVC and strict \(E\).
3. **Same-box \(E\not\Rightarrow\mathrm{FVC}_{\rm exact}\).** C3: single neutral mode on \(\mathbb T_3\) with box-time weight \(x=t_3=0.998\,t_3\); for \(x=t_3\), \(D=D_*\) and \(E\) holds equality, but every FVC datum has \(X_i\ge t_3\), so \(2\log(1+X_i)-D_*\ge5.4068\times10^{-5}>0\); for \(0.998\,t_3\), \(D=D_*-2.898\times10^{-5}<D_*\) yet \(2\log(1+x)-D_*=2.487\times10^{-5}>0\). Thus even strict \(E\) on a box does not imply the same-box single-time FVC bound. Only dyadic dilation repairs necessity.
4. **FVC \(\not\Rightarrow U1^*,S1_5\).** C2 has FVC equality and strict \(E\), but \(\theta_3(\ell_0)=7.325975\times10^{-3}>\eta_*\) and \(\theta_3(\ell_0/32)=0.8576>s_5\). C1b additionally satisfies full-gap FVC with shorter reference and still fails \(S1_5\).
5. **\(E\not\Rightarrow U1^*,S1_5\).** C0 (single neutral \(\mathbb T_3\) mode with \(x=0.99t_3\)) has \(D=D_*-1.449\times10^{-4}<D_*\), yet \(x>\eta_*\) and \(\theta_3(\ell_0/32)=0.85734=1.0882\,s_5>s_5\). C1 gives arbitrary polynomial-in-\(N\) violation under \(U1^*\) and strict \(E\): total trace \(\eta_*\) spread over \(N\) equal neutral modes gives \(D=D_*-3.5537\times10^{-6}/N\to D_*\) from below while \(\theta(t_*)/s_5=N^{31/32}\).
6. **\(U1^*\not\Rightarrow S1_5\), already at strict \(E\).** C1b/C1 above. Also \(S1_5\not\Rightarrow S1_6\) etc. by two-mode spectra in `THETA_S5_ATTACK` §2.2; `S1_m` increases in logical strength with \(m\) because its time is shorter.
7. **Same-box \(S1_5(s)\) intermediate window.** For \(s_5<s\le s_5^\sharp\), the equal rank-two positive spectrum with excited weight \(s\) at \(t_*\) yields \(E\) (with \(D\le D_*\)), but \(\theta_i(\ell_0)=s^{32}>\eta_*\) and the full-gap FVC certificate at reference \(t_*\) needs \(s^{32}\le\eta_*\), which fails. Hence \(E\) and \(S1_5(s)\) hold while \(U1^*(\eta_*)\) and that FVC certificate fail. This window is nonempty of width \(5.9974\times10^{-6}\).

---

## 3. Extremal spectra and counterexamples (all checked in `checks.out`)

Every spectrum below is specified by excited weights \(a_j=e^{-\ell_0 E_j}\in(0,1]\) at time \(\ell_0\); then \(\theta(\ell_0)=\sum a_j\), \(\theta(2\ell_0)=\sum a_j^2\), \(\theta(\ell_0/32)=\sum a_j^{1/32}\). The finite lists are positive self-adjoint transfer spectral data; the rank-two cases are realized explicitly by strictly positive symmetric kernels \(T_s\) with simple Perron eigenvalue \(1\) and row sums \(1\).

| ID | Spectrum (tori \(i=0,1,2,3\)) | Exact/numerical values | What it proves |
|---|---|---|---|
| **X1** | All four tori: one excited weight \(a=s\) at \(t_*=\ell_0/32\); realized by 32 steps of \(T_s=\frac12\begin{pmatrix}1+s&1-s\\1-s&1+s\end{pmatrix}\), eigen \(1,s>0\) | At \(s_5^\sharp\): \(D=D_*+1.2\times10^{-17}\) (machine zero), at \(s_5\): \(D=D_*-3.553685\times10^{-6}\), at \(1.00001s_5^\sharp\): \(D-D_*=+4.669981\times10^{-6}\) | Sharpness of \(s_5^\sharp\) even among strictly positive kernels; \(s_5\) slightly suboptimal |
| **C0** | Torus 3: one neutral mode \(a=x=0.99t_3=7.279675\times10^{-3}\); others vacuum | \(D-D_*=-1.449200\times10^{-4}\); \(\theta_3(\ell_0)-\eta_*=+6.793\times10^{-3}\); \(\theta_3(t_*)/s_5=1.0882\) | \(E\) (strict) does not imply \(U1^*\) or \(S1_5\) |
| **C1b** | All four tori: two equal neutral modes, total trace \(x=\eta_*/2=2.433682\times10^{-4}\) (each \(x/2\)) | \(D-D_*=-7.298826\times10^{-3}\); gap \(\ell_0E=\log(4/\eta_*)=9.014082\); \(\theta(t_*)=1.509015=1.915207\,s_5\); full-gap FVC \(X=\eta_*/2<\eta_*\) | \(U1^*\) and strict full-gap FVC do not imply \(S1_5\) |
| **C1** | All four tori: \(N\) equal neutral modes each \(\eta_*/N\), total trace \(\eta_*\) | \(D-D_*=-3.553685\times10^{-6}/N<0\); \(\theta(t_*)/s_5=N^{31/32}=1.957,9.306,86.60,7498.9\) for \(N=2,10,100,10^4\) | \(U1^*\) and strict \(E\) allow arbitrarily large \(S1_5\) violations; no effective-rank bound |
| **C2** | Torus 3: one neutral mode \(a=x_{\rm FVC}:=e^{D_*/2}-1=7.325974680\times10^{-3}\); others vacuum | \(2\log(1+x_{\rm FVC})-D_*=0\); exact \(D-D_*=-5.366846\times10^{-5}<0\); \(\theta(\ell_0)-\eta_*=+6.839\times10^{-3}\); \(\theta(t_*)/s_5=1.0884\) | Full-gap FVC bound at reference \(t_*\) and strict \(E\) hold, while \(U1^*\) and \(S1_5\) fail |
| **C3** | Torus 3: one neutral mode \(a=t_3=7.353207196\times10^{-3}\) (or \(0.998t_3\)) | At \(t_3\): \(D-D_*\approx0\), \(2\log(1+t_3)-D_*=+5.406819\times10^{-5}\); at \(0.998t_3\): \(D-D_*=-2.898229\times10^{-5}\), \(2\log(1+x)-D_*=+2.486985\times10^{-5}\) | Same-box \(E\) (even strict) does not imply same-box FVC single-time certificate; slack is exact |
| **C4** | All four tori: two neutral modes with \(\ell_0\)-weights \(a_0=3\eta_*/4\), \(a_1=\eta_*/4\) (distinct energies \(E_0<E_1\), \(E_1-E_0=\log3/\ell_0\)) | \(\theta(\ell_0)=\eta_*\) (\(U1^*\) equality); \(D-D_*=-2.221053\times10^{-6}<0\); for every \(u>0\), \(\ell_{\rm ref}=(1-u)\ell_0\) gives \(X_{\min}=a_0+a_1 3^u>\eta_*\); e.g. \(u=1/32\): \(X=4.909866\times10^{-4}\), excess \(+4.250\times10^{-6}\); \(\theta(t_*)/s_5=1.9487\) | \(U1^*\not\Rightarrow\) any strictly shorter-reference full-gap FVC; also fails \(S1_5\) |
| **C5** | Torus 0: one flux mode \(a=0.99t_0=9.041101\times10^{-4}\); other tori vacuum | \(D-D_*=-1.458534\times10^{-4}<0\); flux gap \(\ell_0\Delta_{\rm flux}=7.008559<8.944419=\log(7/t_0)\), while \(>6.998509=\log(1/t_0)\) | `COUNTEREXAMPLE` to withdrawn factor-7 flux-gap consequence of \(E\); confirms valid \(\log(1/t_i)\) with one occupied sector |
| **C6** | Torus 3: \(N\) equal tiny modes \(x_{\rm FVC}/N\) | \(D=D_*-\dfrac{x_{\rm FVC}^2}{N}+O(N^{-2})\uparrow D_*\): \(N=1,10,1000,10^5\) gives \(D-D_*=-5.3668\times10^{-5},-5.3670\times10^{-6},-5.3670\times10^{-8},-5.3672\times10^{-10}\) | Shows the single-time/FVC sufficient boundary \(2\log(1+x_{\rm FVC})=D_*\) is exact as a bound over all positive spectra; no upper bound using only single-time traces can exceed it |
| **C7** | Constant audit for \((B_{\rm tun})\): \(\delta_j^{\max}=C_*^{-1}q_{\max}^{2^j}\) | \(\delta_{10}^{\max}=9.892663\times10^{-4}\), \(\delta_{11}^{\max}=6.686121\times10^{-5}<c=1.220703\times10^{-4}<x_*=2.711572\times10^{-3}\); pin constant \(u_0^{15/2}/64=9.713835\times10^{-5}<c,x_*\) | Proves exact \(E\leftrightarrow(B_{\rm tun})\) constants; catches the reversed inequality in `MINIMAL_EQUIVALENT_STATEMENT` line 166 and shows \(j=11\) is required for \(c=1/8192\) |

**Realization/scope caveat.** `X1` is explicitly a strictly positive \(2\times2\) kernel. The other spectra are positive trace-class spectral data with the SU(2) centre decomposition indicated by neutral/flux labels; as in `THETA_S5_ATTACK`/`FVC_THEOREM` counterexamples, small strictly positive perturbations preserve strict inequalities, and equality cases are understood as limits. They are not claimed to be actual 4D Wilson transfer operators at Smith's weak-coupling tuning. They prove sharpness of the scalar-data implications only.

---

## 4. Constants, quantifiers, and source audit (`PROVED` unless marked)

1. **Exact equality of the two small constants.**
   \[
   30\log(1+\eta_*)=\frac{30}{2055}=\frac2{137},\qquad
   15f(H_*)=\frac{30}{2055}=\frac2{137},
   \]
   so \(H_*\) is the exact rank-one purity threshold while \(\eta_*\) is the exact exponential-majorant threshold. `checks.out` gives both identity residuals \(<2\times10^{-18}\).
2. **Why \(S1_5\) uses \(s_5\) and not \(s_5^\sharp\).** The direct power bound plus convexity (`THETA_S5_ATTACK` Theorem 2.1) gives \(b_i\le f(s^{32})\), not merely \(2\log(1+s^{32})\); hence the sharp implication threshold is \(f(s^{32})\le D_*/15\), i.e. \(s\le s_5^\sharp\). The named report threshold \(s_5=\eta_*^{1/32}\) solves the cruder \(30\log(1+s^{32})\le D_*\) and is valid but loses \(3.5537\times10^{-6}\) in \(D\). In the other direction, \(S1_5(s_5)\Rightarrow U1^*(\eta_*)\) and the full-gap FVC datum exactly because \(s_5^{32}=\eta_*\). At \(s_5^\sharp\), \(s_5^{\sharp\,32}=H_*>\eta_*\), so those two statements fail while \(E\) still holds. This distinction is invisible if one equates “S1_5” with “\(\theta(t_*)\le\) any \(s\)”.
3. **FVC withdrawal of factor 7 (`COUNTEREXAMPLE` C5).** `FVC_THEOREM` §2.3 states \(\ell_0\Delta_{\rm flux}\ge\log(7/t_i)\); `RENORMALIZED_SPECTRUM` §1.3 and `RESULTS.md` errata withdraw it: \(E\Rightarrow\varphi_i(\ell_0)\le t_i\) only bounds the sum over sectors; if one sector carries all the flux weight, its gap is only \(\ge\log(1/t_i)\), not \(\log(7/t_i)\). C5 satisfies strict \(E\) and has flux gap \(7.0086<8.9444\). If the lowest flux level has multiplicity \(m_f\) (number of comparable top flux states/sectors), the valid replacement is \(\log(m_f/t_i)\); with no multiplicity input only \(\log(1/t_i)\) is necessary. In the sufficient FVC criterion, use the actual flux gap \(\gamma_f\) and trace/multiplicity bound; no factor-7 constant is needed in the theorem's proof of (2.8).
4. **FVC necessary constants.** Per-torus \(t_i=f^{-1}(D_*/w_i)\) and zero-flux/full gaps \(\log(1/t_i)\) are proved. The twist necessary bound \(r_i(k)\ge(1-t_i)/(1+t_i)=\sqrt{2e^{-D_*/w_i}-1}\) is valid; for \(i=0\), \(r_{\min}=0.9981751815\) (checks §1). These are necessary under \(E\), not sufficient without neutral trace/multiplicity control.
5. **Dyadic necessity \(j\ge12\).** `FVC_THEOREM` Theorem 2.5 uses \(b_i^{\rm S}\le b_3^{\rm S}=4111/500\); at \(j=12\),
   \[
   q_{\max}^{4096}=2.0866\times10^{-5}<\frac{\eta_*}{2b_3^{\rm S}/C_*}=2.0222\times10^{-3},
   \]
   giving factor-2 margin even for the split form; at \(j=11\) the uniform test fails (\(2^{11}\log(1/q_{\max})=5.3887<6.2035\)). This is a sufficient uniform \(j\); anisotropic tori are the reason \(j=11\) is not used for the full four-torus FVC statement.
6. **\((B_{\rm tun})\) constants.** At \(c=1/8192\), \(\delta=e^c-1=1.2207776338\times10^{-4}\). Pinning uses \(u_0=32/63\) and \(T_1/T_0\ge15\), yielding \(u_0^{15/2}/64=9.713835\times10^{-5}<c<x_*\). The \(j=11\) bound \(\delta_{11}^{\max}=6.686121\times10^{-5}<c\) is what proves \(E\Rightarrow(B_{\rm tun})\) at the exact principal threshold. At \(j=10\), \(\delta_{10}^{\max}=9.892663\times10^{-4}>c\), so the claim in `MINIMAL_EQUIVALENT_STATEMENT` line 166 that \(\delta_{10}^{\max}<1/8192\) is a numerical inversion; the proof of the \(1/8192\) seed must use \(j=11\) (as that note itself remarks in §2.2a). None of this changes the equivalence \(E\iff(B_{\rm tun})\); it only fixes which dyadic level witnesses the forward direction.
7. **Principal-limit conditional statement.** Under the renormalized continuum-limit hypothesis (P), `PRINCIPAL_BOX_ATTACK` proves \((B^\circ)\iff X_{\rm cont}(s)\le1/8192\iff z(s)+\varphi(s)\le\delta\). This is `PROVED-CONDITIONAL` on (P), which is OPEN for actual 4D SU(2) Wilson. Without (P), \((B_{\rm tun})\) remains the deterministic finite-lattice statement above; no continuum spectrum is needed for its equivalence with \(E\).
8. **No spurious equivalences.** \(E\not\iff\) zero-temperature gap alone; gaps/multiplicity/twist-only counterexamples in `FVC_THEOREM` §2.6 and `RENORMALIZED_SPECTRUM` §5 remain. \(S1_5\) is not implied by any same-time/later-time box bound; C2/C4 and `THETA_S5_ATTACK` C2 show box-time twist/trace data do not upper-bound \(\theta(t_*)\). The only established equivalences are the exact two-time purity identity and the existential one-scalar statements \(E\iff(B_{\rm tun})\iff B_*(x\le x_*)\) and \(E\iff\exists\) dyadic FVC datum.

---

## 5. Bottom line

- **Sharpest proved chain:** \(S1_6\Rightarrow S1_5(0.7879124)\Rightarrow U1^*(\eta_*)\Rightarrow E\iff(B_{\rm tun})\); also \(S1_5\Rightarrow\mathrm{FVC}_{\rm full}(m_*,\ell_0/32,s_5)\Rightarrow E\), and \(E\iff B_*(x)\) for every fixed \(0<x\le x_*=2.7115718\times10^{-3}\) (strongest known amplitude; \(B_{\rm tun}\) corresponds to \(x=c=1/8192\)).
- **Sharpest short-time numeric threshold:** \(S1_5(s)\Rightarrow E\iff s\le s_5^\sharp=0.7879183925\) (strictly positive kernels attain equality); \(s_5=0.7879123951\) is slightly conservative.
- **Sharpest single-time/FVC constants:** \(\eta_*=4.867364226\times10^{-4}\), \(H_*=4.868549942\times10^{-4}\), \(C_{\rm opt}=2054.50004055\); the \(O(\theta^2)\) single-time slack is \(5.4068\times10^{-5}\) in \(D\)-units.
- **Non-implications:** same-box \(E\nRightarrow U1^*,S1_5,\mathrm{FVC}\); \(U1^*\nRightarrow S1_5\) or shorter-reference full-gap FVC; FVC\(\nRightarrow U1^*,S1_5\); \(S1_5\nRightarrow S1_6\); all witnessed by the explicit spectra C0-C6 and X1 in `checks.py`/`checks.out`.
- **Status:** deterministic algebra is `PROVED`; all actual 4D SU(2) weak-coupling targets remain **OPEN**.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
