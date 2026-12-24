# Campaign C18: UV-OS Transfer, Constructive Continuum, and Balaban/Smith Print Locks

**Campaign:** C18 (UV-OS transfer / constructive existence chain) · **Role:** Campaign Chief
**Snapshot:** 2026-12-23 · **Public labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`, `QUOTE`, `ERRATUM`
**Reproduction (pure stdlib, deterministic):** `python3 checks.py` → **73 PASS / 0 FAIL**; `python3 source_audit.py` → **40 PASS / 0 FAIL**.

**Bottom line.** Clay Yang-Mills remains **`OPEN`**; no actual 4D SU(2) Wilson existence + mass-gap theorem is proved here or in any audited external artifact. This campaign delivers: (i) a **sharper UV-stability transfer theorem** for Smith's Proposition 4.30 that replaces Smith's two comparison conditions (4.28) by the single **sharp** condition \(D'\gamma^2\le(1+\beta_{\rm B})^2-1\), with exact necessity/sufficiency on the band class, an exact order-lock repair for fixing \(\gamma\) before \(\beta_{\rm B}\), and the sharp critical exponent for the power-sum inequality; (ii) **exact obstructions** (the \(E_\pm\) extensive bound cannot yield the seed; the last-\(n_0\) lower window is not derivable from the band; model-class counterexamples separate E1/E4/sharp-time/contact claims); (iii) the **complete conditional existence/UV-OS dependency chain**, every Balaban/Smith/B4/\(\beta_B\)/\(E_\pm\) input, an exact patch list for textual/formal print locks, and integration of all C18 sibling certificates (including the conditional step-invariance closure of the lower-window defect and the sharpened dyadic gap constant \(C_{\rm new}=426149/6250\)). No breakthrough actual-Wilson claim is made.

---

## 1. New exact theorem: sharp UV-stability transfer in the band class

**Setting (Smith, `sec03.tex`, Lemmas 4.15-4.16 and Proposition 4.30).** Let \(A_L=c_G\log L>0\), \(E\ge0\), \(D'=\tfrac32A_L+2E\), \(0<\gamma\le1\), \(\beta_{\rm B}\in(0,1/7]\), and let \(u_j=g_j^{-2}>0\) for \(0\le j\le N\) be an **admitted band history**: \(u_N=h\), \(u_j\ge\gamma^{-2}\), and for all \(0\le m<n\le N\),
\[
\tfrac12A_L(n-m)-2E\le u_m-u_n\le\tfrac32A_L(n-m)+2E. \tag{B}
\]
Put \(E_*:=\max(0,\,2E-\tfrac12A_L)\) and \(R_1(\beta):=(1+\beta)^2-1=\beta(2+\beta)\), \(R_2(\beta):=1-(1+\beta)^{-2}=R_1(\beta)/(1+\beta)^2\).

### Theorem A (sharp comparison criterion; `PROVED`)
Let \(0<\beta\le\infty\) be any fixed comparison parameter.
1. **Sufficiency.** If
   \[
   D'\gamma^2\le R_1(\beta) \tag{A1}
   \]
   then for every band history and every \(0\le m<n\le N\),
   \[
   g_m\le(1+\beta)g_n,\qquad g_n\le(1+\beta)(n-m)^{1/2}g_m. \tag{A2}
   \]
2. **Necessity/sharpness on the band class.** If \(D'\gamma^2>R_1(\beta)\), the first inequality in (A2) fails for the admissible one-step history \(u_1=\gamma^{-2}\), \(u_0=\gamma^{-2}+D'\) (with \(h\ge h_1\) reached by admissible \(+\tfrac12A_L\) steps thereafter): \(g_0^2/g_1^2=u_1/u_0=1+D'\gamma^2>(1+\beta)^2\). Thus (A1) is **necessary and sufficient** for (A2) to hold for all band histories.
3. **Second comparison is redundant.** The second inequality in (A2) alone holds whenever \(E_*\gamma^2\le R_1(\beta)\); since \(0\le E_*\le2E<D'\), (A1) implies this. In particular Smith's second condition \(2E\gamma^2\le R_2(\beta)\) is **strictly stronger than needed and not necessary**.
4. **Exact witness that Smith's (4.28) is not necessary.** Take \(A_L=1\), \(E=2\), \(D'=11/2\), \(\beta=3/10\), \(\gamma=1/3\) (so \(R_1=69/100\), \(R_2=69/169\)). Then Smith's second condition fails: \(2E\gamma^2=4/9>69/169\); (A1) holds: \(D'\gamma^2=11/18\le69/100\); and the admissible history \(u=(21/2,21/2,23/2,13)\) satisfies both comparisons for every pair. (Exact rationals checked.)
5. **Exact feasible \((\beta_{\rm B},\gamma)\) region and order-lock repair.** The two comparison conclusions hold on the band class iff
   \[
   0<\gamma\le \sqrt{R_1(\beta_{\rm B})/D'},\qquad \beta_{\rm B}\in(0,1/7]. \tag{A3}
   \]
   \(\beta_{\rm B}=0\) is impossible for any \(\gamma>0\) because (A1) becomes \(D'\gamma^2\le0\). Since \(R_1\) is strictly increasing on \((0,\infty)\), one may **set \(\beta_{\rm B}=1/7\) without loss of generality first** (consistent with CRE p.255 / LF2 p.389) and then choose any \(0<\gamma\le\sqrt{15/(49D')}\); this maximizes the admissible \(\gamma\) interval. Smith's TeX order (`s03:eq:gamma` before the definition of \(\beta_{\rm B}\) at `sec03.tex:2673`) is harmless with this convention; if instead an arbitrary \(\gamma\) is fixed first, feasibility requires \(D'\gamma^2\le15/49\) and then \(\beta_{\rm B}\) must be chosen in \([\sqrt{1+D'\gamma^2}-1,\,1/7]\), not arbitrarily in \((0,1/7]\). Example: \(\gamma^2=15/343\) works at \(\beta_{\rm B}=1/7\) and \(1/10\) but fails at \(\beta_{\rm B}=1/100\). The exact improvement region over Smith's (4.28): the old threshold is \(\min\{R_1(\beta)/D',\,R_2(\beta)/(2E)\}\); the second term binds and is strictly weaker exactly when \(D'<2E(1+\beta)^2\iff A/E<\tfrac43\beta(2+\beta)\) (at \(\beta=1/7\): \(A/E<20/49\)), where the sharp \(\gamma^2\) threshold is enlarged by the factor \(2E(1+\beta)^2/D'\) (at most \((1+\beta)^2=64/49\), with \(\gamma\) enlarged by at most \(8/7\)).
6. **Third (summation) condition unchanged:** \((\gamma^2+C_\nu)\gamma^4\le\theta_{\rm B}\) depends only on \(\gamma,\nu\), as in Smith (4.28). With \(C_\nu=2^{\nu/2+1}/(A_L(\nu-2))\).
7. **Sibling adjudications.** Independent C18 threads reached the same single-condition theorem and the redundancy of (U2); the earlier \(g_*^2=1/h_1\) "sharpening" W_2 is **refuted uniformly** by the admissible band history \((u_0,u_1,u_2)=(31,51/2,29)\) at \(A_L=1,E=2,\beta=1/10,\gamma=1/5,h=29\): it satisfies \(D'/h_1=11/58\le R_1=21/100\) yet \(u_0/u_1=62/51>121/100=(1+\beta)^2\). The W_1 witness is valid but not sharp (\(R_2<R_1\); at its parameters both \(7/18\) and \(4/9\) are below \(R_1=69/100\)). Our exact checks reproduce both adjudications.

**Proof.** First comparison: by (B), \(u_m-u_n\le \tfrac32A_Lt+2E\le D't\) for integer \(t=n-m\ge1\). Hence
\[
\frac{g_n^2}{g_m^2}=\frac{u_m}{u_n}=1+\frac{u_m-u_n}{u_n}\le1+D'tg_n^2\le1+D'\gamma^2t\le1+R_1(\beta)t\le(1+\beta)^2t,
\]
where the last step is \(1+( (1+\beta)^2-1)t\le(1+\beta)^2t\iff t\ge1\). Second comparison: by (B) for \(t=1\) or any \(t\), \(u_n-u_m\le E_*\) (since \(u_m-u_n\ge\tfrac12A_L-2E=-E_*\)); actually for all \(t\), \(\tfrac12A_Lt-2E\ge\tfrac12A_L-2E\) for \(t\ge1\), so \(u_n-u_m\le E_*\). Therefore
\[
\frac{g_m^2}{g_n^2}=\frac{u_n}{u_m}=1+\frac{u_n-u_m}{u_m}\le1+E_*g_m^2\le1+E_*\gamma^2\le1+D'\gamma^2\le(1+\beta)^2.
\]
Sharpness: the one-step history \(u_0=\gamma^{-2}+D'\), \(u_1=\gamma^{-2}\) has \(u_0-u_1=D'\), satisfies \(u_0-u_1\le\tfrac32A_L+2E=D'\) and \(\ge\tfrac12A_L-2E\); extending from \(u_1\) upward with step \(\tfrac12A_L\) and one final adjustment inside the allowed interval \([\tfrac12A_L-2E,D']\) hits any \(h\ge h_1\). Then \(g_1^2/g_0^2=u_0/u_1=1+D'\gamma^2>(1+\beta)^2\), so the first comparison fails. The \(\beta=0\) and order-lock claims are immediate from (A1) and monotonicity of \(R_1\). ∎

### Theorem B (critical power-sum exponent; `PROVED`)
For every \(\nu>2\) and every band history,
\[
\sum_{j=0}^n g_j^\nu\le g_n^\nu+\frac{2^{\nu/2+1}}{A_L(\nu-2)}\,g_n^{\nu-2},\qquad
\sum_{j=0}^n g_j^\nu\le\bigl(\gamma^2+C_\nu\bigr)\gamma^4 g_n^{\nu-6}. \tag{B1}
\]
The second display is algebraically valid for **all** \(\nu>2\) (since \(g_n^{\nu-2}=g_n^{\nu-6}g_n^4\le\gamma^4g_n^{\nu-6}\)); it is uniformly bounded in \(h\) (hence usable as (2.46) with allowance \(\theta_{\rm B}\)) for every \(\nu\ge6\), in particular \(\kappa_*=6\) suffices algebraically. Smith's \(\kappa_*>6\) / CRE's \(\kappa_0\ge7\) are sufficient integer choices, **not sharp** for this algebra (sibling threads conservatively retain \(\kappa_*>6\) or \(\kappa_*\ge7\) as sufficient; no conflict): the only critical threshold is \(\nu=2\). At \(\nu=2\) the first bound fails: for a lower-band history \(u_{N-m}=h+\tfrac12A_Lm-2E\) (admissible, e.g. \(A_L=1,E=1/8,h=10,\gamma=1/3\)), \(\sum_{j=0}^{N-1}g_j^2\sim (2/A_L)\log N\) diverges. For \(\nu<2\) it diverges as a power. Proof: \(g_j^\nu\le(\tfrac12u_n+\tfrac12A_L(n-j))^{-\nu/2}\) is decreasing in \(i=n-j\), bounded by its integral \(\int_0^\infty(\tfrac12u_n+\tfrac12A_Ly)^{-\nu/2}dy=(2/A_L)(\nu/2-1)^{-1}2^{\nu/2-1}u_n^{1-\nu/2}=C_\nu g_n^{\nu-2}\); the \(\nu=2\) integral is logarithmic. ∎

### Theorem C (sharp window threshold \(n_0\); `PROVED`)
For \(n_0=\lceil8E/A_L\rceil\), the lower-bound construction \(u_{N-m}=h+\tfrac12A_Lm-2E\) (\(1\le m\le n_0\)) satisfies (B) and violates Smith's third window inequality \(u_k\ge h+\tfrac14A_Lm\) for every \(1\le m<n_0\), with equality at \(m=n_0\) (provided \(h\ge\gamma^{-2}+2E\), \(4E\gamma^2\le1\)). Exact witness \(A_L=E=1\), \(\gamma=1/2\), \(N=10\), \(h=6\): \(u=(9,17/2,8,15/2,7,13/2,6,11/2,5,9/2,6)\), \(u_{N-1}=9/2<h=6\) (negative final increment), third bound fails for \(m=1,\dots,7\) and is an equality at \(m=8\). Thus the last-\(n_0\) lower half of (0.31) is **not** a consequence of the band; the sharp threshold cannot be lowered from the band alone. ∎

**Scope and conditional closure (campaign reconciliation).** Theorem C is a band-only statement. A sibling thread proves conditionally (`PROVED-CONDITIONAL`) that if the one-loop increment coefficients \(b_j\) are step-independent - \(b_j\equiv b\), so Smith's cumulative bound \(|B_n-nA_L|\le E\) forces \(b=A_L\) - then the per-step deviation bound gives \(\tfrac12A_L\le\mathcal B_{j+1}\le\tfrac32A_L\) and hence \(u_k-u_n\ge\tfrac12A_L(n-k)\) on every window, removing the last-\(n_0\) lower-window defect along the exact-shooting trajectory. The step-invariance identification from `(B3)(c)`/`lem:secondmoment` is the load-bearing conditional premise; the alternative is an independent lower bound/terminal-increment positivity. The negative-increment band history and the admissible \((31,51/2,29)\) witness satisfy the loose band but violate the per-step increment interval, so there is no contradiction. The CRE/LF source reading of (0.31) remains a separate `PROOF SKETCH WITH GAPS`.

---

## 2. Exact obstructions/counterexamples

### 2.1 \(E_\pm\) extensive bound cannot yield the finite-box seed (`PROVED` no-go in model class)
Smith's B4 bound has the form \(\chi_k e^{-g_k^{-2}\mathcal A(U_k)-E_-|T|}\le\rho_k\le e^{E_+|T|}\) with \(E_\pm\) independent of step, torus and configuration (LF2 CMP 122 p.356: "with the constants \(E_-,E_+\) independent of \(k,T_\eta,U_k\)"). From a two-sided extensive bound \( -E_-|T|\le\log Z(T)\le E_+|T|\) alone, the defect \(D_N(S)=16\log Z_N(S)-\log Z_N(2S)\) can take any value in the exact interval
\[
-16(E_++E_-)S^4\le D_N(S)\le16(E_++E_-)S^4, \tag{C1}
\]
because \(\log Z(S)\in[-E_-S^4,E_+S^4]\) and \(\log Z(2S)\in[-16E_-S^4,16E_+S^4]\); both endpoints are attained (e.g. \(Z(S)=e^{E_+S^4}\), \(Z(2S)=e^{-16E_-S^4}\) for the upper endpoint). At \(S=2,E_+=E_-=1\) this is \(\pm512\), while the seed target is \(2/137\approx0.01459854\): ratio \(512/(2/137)=35072\). With Smith's displayed constants and \(S=2,h=e^{20},c_A=1\), the endpoint difference bound is \(\approx1.70\times10^{13}\) times \(1/(1096S^4)\). **Hence B4's extensive bound, even with \(E_\pm\) independence, cannot imply a finite-size defect or seed; it is only an extensive-density statement.** (Labels: exact arithmetic `PROVED`; no claim that actual Wilson saturates the interval.)

### 2.2 Last-window lower half of (0.31) is not derivable (`COUNTEREXAMPLE`, Theorem C)
The witness \(u_{N-1}=9/2<h=6\) above satisfies the complete band and has a negative final increment \(B_N=-1/2\). Since the band uses no sign of increments, no proof from the band alone can supply the lower half of (0.31) on the last \(n_0\) steps. This is the exact obstruction recorded by Smith's Remark 4.7; the CRE/LF proof reading remains `PROOF SKETCH WITH GAPS` at source level (not a printed theorem).

### 2.3 UV-OS model-class independence counterexamples (`PROVED`; no claim about actual YM)
- **E1 is not implied by E0,E2,E3 + translation + \(B_4\) + mass gap + coordinate E4:** anisotropic massive Gaussian with \(\omega_\lambda(p)^2=m^2+|p|^2+\lambda\sum_{i=1}^3p_i^4\) satisfies all listed axioms and exponential coordinate clustering, but its covariance is not \(O(4)\)-invariant. On the \(4^4\) torus with \(m^2=1,t=(2,1,1,1)\) the exact momentum sum gives \(C(e_0)>C(e_1)\) (checked numerically; difference \(>10^{-3}\)).
- **E4 is not implied by E0-E3 + E1 + translation:** massless free 4D scalar has \(C(t,x)=1/(4\pi^2(t^2+|x|^2))\), O(4)-invariant, but \(t^2C(t,0)=1/(4\pi^2)\) is constant (E4 fails).
- **Sharp-time operator fields are not implied by OS/Wightman + E1 + E4 + unique vacuum:** for the 4D massive free scalar the normal-ordered composite \(:\!\varphi^2\!:\) has sharp-time Fock norm divergence \(\int^\infty |\hat\rho(2K)|^2\,dK=\infty\) for every localized spatial profile (while every Schwartz time profile is finite). Smith's Lemma 11.4/Theorem 11.5 give equal-time Wightman **values** away from spatial coincidences only and explicitly disclaim sharp-time fields (`sec10.tex:560-583`).
- **Zero-diagonal tests cannot determine contact extensions:** \(T_h(F)=\int_{\mathbb R^4}F(y,y)h(y)\,dy\) is nonzero, supported on \(x_1=x_2\), and annihilates every flat (zero-diagonal) test; hence contact extensions stay unconstrained by zero-diagonal OS bridges.

### 2.4 Conditional chain for E1/E4/Wightman (exact Smith dependency, `PROVED-CONDITIONAL`)
- \(E\Rightarrow E4_{\rm coord}(\text{rate }m)\) via `sec10.tex:200-211` → Theorem 10.88(iii); `sec09.tex:4803-4845` says coordinate directions use only translation invariance and \(B_4\) covariance beyond Hypothesis 10.16.
- \(E+(I2)\Rightarrow E1_{\rm scalar}(D_0,S_{n,\ne})\): \(E\) gives scalar-sector clustering/`(AN)` (`sec08.tex:1070-1094`), \((I2)\)/`(IB)` gives \(F_3\)/Theorem 8.46 Ward identity (`sec07.tex:2690-2721`), then `K=0=dD` on the scalar sector and `spin-form` give \(SO(4)\) covariance (`sec08.tex:1096-1105`).
- Nonscalar/frame E1 needs additional unproved `(SD)` on two-frame lists, Ward identity on frame lists, and `(AN)` on frame lists (`sec08.tex:998-1015`); `OPEN`.
- Scalar Wightman reconstruction (`Thm 11.5`) holds on \(H_0\) for \(D_0\) only under \(E+(I2)\); all-field Wightman, sharp-time fields, spatial-coincidence restriction and contact extensions are `OPEN`.
- \((I1)\): averaged \(L^1\) + tower does not imply a history-weighted local/conditional bound (abstract finite-probability obstruction \(X=M1_{B_1}\), \(E|X|=\varepsilon\), \(\|E[X|\mathcal F_0]\|_\infty=1\)). \((I2)\) reduces to residual-\(R_\nu\) OPE + coincident subtraction with \(\sigma<2\) (Theorem 7.43 dictionary is closed under lower mixing but does not contain \(R_\nu\)).
- **Full-B4 E1-independence separator (`PROVEN` model class; sibling round):** the OS/RP/translation/full-\(B_4\)/mass-gap/\(E4_{\rm coord}\) Gaussian \(C_m(t,x)=e^{-m(|t|+|x|_1)}\) fails \(O(4)\) covariance by exact exponent mismatch: \(S_1(1,0,0,0)=1\ne2=S_1(\tfrac12,\tfrac12,\tfrac12,\tfrac12)\) at equal Euclidean norm 1; its rotational Ward factor also fails exactly. So even full \(B_4\) symmetry plus coordinate clustering does not imply E1.
- **Sharpened dyadic seed rate (`PROVED`, sibling certificate, independently re-certified in our checks):** replacing Smith's rounded constants in Lemma 10.75 by \(C_{\rm new}=426149/6250<1708/25\) and \(q_{\rm new}=2C_{\rm new}/137=426149/428125\) gives, under \(E\) (\(\delta_0=D_N(h;\ell_0)\le2/137\)), \(\delta_{j+1}\le C_{\rm new}\delta_j^2\), \(\delta_j\le C_{\rm new}^{-1}q_{\rm new}^{2^j}\), and
  \[
  \operatorname{gap}(H_{\mathbb T^{(j)}})\ge \ell_0^{-1}\log(1/q_{\rm new})>\frac{23}{5000\,\ell_0}>\ell_0^{-1}\log(3425/3416),
  \]
  since \(1-q_{\rm new}=1976/428125>23/5000\) and \(-\log q_{\rm new}>1-q_{\rm new}\). This improves the conditional physical gap constant by \(>1.75\times\) while leaving \(E\) `OPEN`. (The earlier printed docstring value \(68.18344\) for \(C_{\rm new}\) is an erratum; exact value \(68.18384\).)

---

## 3. Complete conditional existence/UV-OS chain and external integration

### 3.1 Balaban/printed inputs (source-verified at OCR/TeX level; see `source_audit.log`)
| Input | Printed source/locator | Status / exact residual |
|---|---|---|
| (B1) background minimizers | RG1 CMP 109 p.260 (1.1),(2.2)-(2.3); VAR CMP 102 Thm 1 p.279 & §G pp.305-308 | `QUOTE`+`PROVED-CONDITIONAL`; **citation fix:** add `Bal85v` (CMP 102), `Bal85b` is not the uniqueness/minimality source |
| (B2) propagators \(G',G,(C')^{-1}\) | PBG CMP 99 Thms 3.1-3.4, 3.9-3.11, Cor 3.5-3.6, Thm 3.12 p.423 with explicit covariant-Laplacian exception | printed proof; narrow "3.1-3.12"/"Cor 3.7" citation overreach |
| (B2) \(C^{-1}\), (3.132) | PBG p.422: printed after "We will not repeat these considerations here, let us write only bounds"; no proof printed | `CLAIMED`; **bypass:** Smith Lemma 4.22(O1) derives kernel decay of \(C,C'\) and inverses from weighted coercivity; no occurrence of `3.132` in Smith TeX; delete unprinted "\(C^{-1}\) walk expansion" or cite Sussman reconstruction (unrefereed, `CLAIMED`) |
| (B3)(a) small-field actions | RG1 CMP 109 Thm 3 p.264 + RG2 CMP 116 completion (Lemma 3 (2.38)/(2.41), p.22) | `QUOTE`+printed proof; no math gap |
| (B3)(b) fluctuation integral/packaging | RG1 (2.12)-(2.14) pp.268-269; RG2 Lemmas 1-2, (1.33)-(1.43), (2.18)-(2.24); PBG Thm 3.15 (3.187) p.432 | `QUOTE`+`PROVED-CONDITIONAL` reconstructed packaging (\(V_U,W_U\), margin); not verbatim; record constant order |
| (B3)(c) Gaussian factor (63) | UV3 CMP 102 p.272 eq. (63) "expand it into generalized random walks"; RG2 p.21 cites [16] (63) and fixes \(\tfrac12E_0\) to absolute constant | `QUOTE`+`PROVED`; no gap |
| (B3)(d) vacuum polarization/\(\beta\) | RG1 (1.20)-(1.22) p.264; (5.1)-(5.10) pp.292-293; (5.37)-(5.43) pp.297-298 | `QUOTE`+`PROVED`; no gap |
| Bal85c (3.116)-(3.117), \(HD=0\) | PBG pp.418-419 | `QUOTE`+`PROVED` at zero-current critical backgrounds; sharpen wording (not general constrained stationary points) |
| Remark 4.7 coupling reading | CRE 119 p.255 \(\beta_0>0\) "can be chosen arbitrarily small"; (2.6) p.255, (2.7)-(2.9) p.256, (2.44)-(2.46) p.263; full-text `0.33` count=2 (pp.246,262), `0.31` count=0; LF2 122 p.355 `0.31` count=1 and "has not been published yet"; LF2 p.389 "take \(\beta_0=1/7\)" | `PROOF SKETCH WITH GAPS` / source reading; **not a printed theorem**; OCR only, no page-image audit |
| (B4) \(E_\pm\) independence | LF2 CMP 122 p.356 "with the constants \(E_-,E_+\) independent of \(k,T_\eta,U_k\)" | `QUOTE`; extensive density bound only; cannot yield finite-size defect (§2.1) |
| (B5)/(B6) insertions/large-field histories | RG2 CMP 116 (B5); LF2 (B6) | readings; not line-audited; `OPEN` at line-audit level |
| Literal L10 / Balaban Theorem 2 | LF2 p.355 says proof of Theorem 2 "has not been published yet" | `OPEN` |

### 3.2 Conditional existence proof chain (theorem statement)
**Conditional Existence/UV-OS Theorem (`PROVED-CONDITIONAL`).** Assume: (1) Balaban (B1)-(B3) as printed (with the citation/wording patches of §4 and the non-load-bearing (3.132) bypassed); (2) the Remark 4.7 reading of the proofs of CRE/LF1/LF2, the printed \(\beta_{\rm B}>0\) (CRE p.255), and \(\beta_{\rm B}\in(0,1/7]\) satisfying (A3) (order per Theorem A5); (3) Smith's finite-dimensional/complex analysis and §4.5 one-loop chain (Lemmas 4.18-4.21, Prop 4.23, Thm 4.24; Lean `HeadInput.lh7` identification only partial); (4) the (B5)/(B6) readings and Sections 5-11 estimates. Then:
1. Smith's trajectory Theorem 4.8(i)-(iv) holds; with Theorem A, Proposition 4.30 (UV stability) holds at every step \(k\le N\) of the Wilson weight at \(\beta_N(h)\), on every admissible periodic box, and Theorem 4.8(v) follows.
2. Smith Theorem 1.1 (Existence) holds: temperedness/linear growth \(E0'\), reflection positivity \(E2\), symmetry \(E3\), all translations, \(B_4\) covariance, derivatives/contacts, local fields, short-distance OPE (using \((I1)\)), stress tensor/Ward (using \((I2)\)), Hilbert space \(H\ge0,P_i\), nontriviality. **It does not state E1 or E4.**
3. Adding the mass-gap hypothesis \(E=\)Hypothesis 10.16 with rate \(m>0\) gives \(E4_{\rm coord}\); adding \((I2)\) as well gives \(E1_{\rm scalar}(D_0,S_{n,\ne})\) and scalar Wightman reconstruction on \(H_0\) (Theorem 11.5).
4. Unconditional actual 4D SU(2) Wilson existence plus OS E1/E4/Wightman/mass gap remains **`OPEN`**: missing inputs are \(E\), \((I1)\), \((I2)\), full Remark 4.7 line-by-line reading, (B5)/(B6) line audit, full §4.5 verification, nonscalar/frame E1 extras, all-field Wightman, sharp-time fields and contacts, uniqueness.

**Explicit premise frontiers (campaign consumer certificate; sibling 36-node AND-DAG, acyclic, independent):**
| Consumer statement | Exact source premises |
|---|---|
| `OS_BASE` (Thm 1.1(a)(b)(e)(f) + scalar short-distance law) | `BAL`, `R47` |
| `OPE` (Thm 1.1(c)) | `BAL`, `R47`, `I1` |
| `STRESS`/Ward (Thm 1.1(d)) | `BAL`, `R47`, `I2` |
| `GAP`, `E4_COORD` | `BAL`, `R47`, `E` (no `I1`,`I2`) |
| `E1_SCALAR`, `WIGHTMAN_SCALAR`, `CLUSTER_SCALAR` | `BAL`, `R47`, `E`, `I2` (no `I1`) |
| `E1_FRAME` | above + `SD_FRAME`, `WARD_FRAME`, `AN_FRAME` (all `OPEN`) |
| `WIGHTMAN_ALL` | above + `SHARP_TIME`/contact reconstruction (all `OPEN`) |
| `F14`/\(E_\pm\) extensive bound | `Epm` only; no path to `GAP`, E1, E4, Wightman, OPE |
Here `BAL` = Bałaban's printed package (with citations/wording patches), `R47` = Remark 4.7 reading (`PROOF SKETCH WITH GAPS`), `I1`, `I2`, `E` = open inputs; `STEP_INV` (step-invariance of \(b_j\)) is an additional `PROVED-CONDITIONAL` trajectory strengthening, not a substitute for any of `R47,I1,I2,E`. No external formal package or model-class counterexample has a path to a Wilson conclusion.

### 3.3 External construction integration (credits; none closes the 4D gap)
- **the external public October package**, `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6`, Apache-2.0, submission `openai-20261028` (9,477 Lean files / 9,508 blobs / 97.5 MB; README): formal Wightman QFT construction from 4D Wilson lattice for every simple compact group; explicitly **no unique infinite-volume limit and no mass gap**; no Smith `β_N(h)`, `R_ν`, `D_N`, `(I1)/(I2)`, Remark 4.7 or B4 theorem. Usage: statement-fidelity/consistency only.
- **Alpöge-Sussman**, `ethanwsussman/Yang--Mills-LLM-experiment` (no licence; cite only, not copied): SU(2), subsequential, one renormalized Lagrangian-density observable; no gap.
- **Goldstein-Guevara 3D abelian Higgs**, `marikgoldstein/qed3-mass-gap` commit `ae798153...`, Apache-2.0; Hexagon `2611.00321v2`, `2611.00369v2`, CC-BY-4.0; 396 Lean files/194,254 lines; 28/28 `lean/Balaban` files byte-identical to `scottnarmstrong/balaban-lean` commit `493e9eb9...` (Apache-2.0; 3,715 Lean files; two registered `by sorry` frozen roots; O(N) spin model). Not 4D pure Yang-Mills; build/axioms not replayed here (prior static audits reported 0 syntactic sorry/axiom; `CLAIMED`).
- **Other audited artifacts (context only):** `bharathsrivats/fisher-lorentz-formalization` commit `43ed0011...` Apache-2.0 (strong-coupling area law, not gap/continuum); Francescato 3D SU(2) Hexagon `2612.00919v3`/`2612.03348v2` CC-BY-4.0 (unrefereed, 3D, computer-certificate conditional); Aronow-Lopatto `2610.00512v1` (3D); Cohen one-phase CC-BY-4.0; Shoal `shoal/yang-mills-mass-gap` map 38/45, issues #8/#11 closed (subsequential, one observable, no gap), open #941 (Balaban p.355 page-image reading); KITP statements 3 (Nov 9) / 4 (Nov 25); Clay page "Unsolved". No audited external artifact supplies \(E/(I1)/(I2)\), Remark 4.7, or a 4D weak-coupling seed.

---

## 4. Print-lock patch list (exact; textual/formal, no shared files edited)

1. **B1** (`sec03.tex:137`): add `\cite{Bal85v}` (VAR CMP 102 Thm 1, §G pp.305-308); keep RG1 (1.1),(2.2)-(2.3).
2. **B2** (`sec03.tex:146-154`): narrow "Theorems 3.1-3.12 and Corollaries 3.5-3.8" to Theorems 3.1-3.4, 3.9-3.11 (3.12 only with its covariant-Laplacian exception), Corollaries 3.5, 3.6, 3.8 (no Cor 3.7); delete the unprinted "\(C^{-1}\) admits random-walk expansions" clause (or cite Sussman's `BP_PBG_3132.md` reconstruction as `CLAIMED`); reroute the B3(b) margin through Smith Lemma 4.22(O1) and PBG Thm 3.15 (3.187).
3. **B4 statement** (`sec03.tex:213-228`): replace the literal two-sided `\cite[(0.31)]{Bal87}` hypothesis by the Remark 4.7 properties: comparisons (2.6) for all pairs, summation for \(\kappa_*\), upper half (0.31) every step, lower half on windows \(m\ge n_0\); cite LF2 p.356 for \(E_\pm\) independence; add \(\beta_{\rm B}\in(0,1/7]\) with CRE p.255 / LF2 p.389 locators. Keep Remark 4.7 explicitly as a reading.
4. **Order/\(\beta_{\rm B}\) lock** (`sec03.tex:607` vs `2673`): choose \(\beta_{\rm B}\in(0,1/7]\) first and then \(\gamma\); or if \(\gamma\) is fixed first, impose \(D'\gamma^2\le R_1(1/7)=15/49\) and choose \(\beta_{\rm B}\in[\sqrt{1+D'\gamma^2}-1,\,1/7]\). The present TeX's unconstrained "\(\beta_{\rm B}\in(0,1/7]\)" after \(\gamma\) is not sufficient for arbitrarily small \(\beta_{\rm B}\) (Theorem A5).
5. **Proposition 4.30 sharpening**: replace (4.28) by the single sharp condition \(D'\gamma^2\le(1+\beta_{\rm B})^2-1\) plus the third summation condition; record that \(2E\gamma^2\le1-(1+\beta_{\rm B})^{-2}\) is redundant/non-sharp. Record \(\kappa_*>6\) as a convenient integer (any \(\nu>2\) works algebraically; \(\kappa=6\) suffices for the uniform \(g_n^{\kappa-6}\) form; CRE \(\kappa_0\ge7\) is sufficient, not sharp).
6. **Lean statement locks** (`the working archive`, 1,077 files / 312,511 lines): **13 sites in 11 files** have `0 ≤ βB` and **no** Lean file states `βB ≤ 1/7` in the snapshot: `Admission2.lean:369`, `BalabanB4.lean:80`, `Extensive1.lean:339`, `GEOx_5.lean:136`, `GEOx_6.lean:117`, `GEOx_8.lean:47`, `GEOy_3.lean:61`, `RUNx_1.lean:361`, `TLw_2.lean:186`, `TrajectoryVI.lean:517`, `UVStability.lean:71,179,262`. Replace each by `0 < βB ∧ βB ≤ 1/7` (or expose positivity/upper bound as separate bundle fields); top-level `Main10_1.exists_rgflow:238`, `MGw_8.RGIn:123` already demand `0<βB`. `B6` uses a separate \(\beta_0\) (do not conflate). `BalabanB4.lean:80` already has `7 ≤ κs`, while TeX `sec03.tex:2674` says `κ_*>6`; align to \(\kappa_*\ge7\) (e.g. 8).
7. **Wording/trajectory patch:** Bal85c \(HD=0\) only at zero-current critical backgrounds; B3(b) margin via O1; add the conditional step-invariance corollary \(b_j\equiv b=A_L\Rightarrow \tfrac12A_L\le\mathcal B_{j+1}\le\tfrac32A_L\) and all-window lower bound (removes the last-\(n_0\) lower-window caveat if the canonical unit-lattice identification is accepted); keep `β_B` fixed before `γ` (or set \(\beta_{\rm B}=1/7\) first).
8. **Source/OCR residual**: all Balaban page brackets are publisher-PDF OCR, not human page-image; displays (2.6), (2.7)-(2.9), (0.31)/(0.33), PBG (3.132) are partly garbled; RG2/AVG page brackets not independently recoverable. Shoal issue #941 is independently reading Balaban Theorem 1 on printed p.355. Keep `PROOF SKETCH WITH GAPS` for Remark 4.7 full proof-line sweep.

---

## 5. Repro, files, and final labels

- `checks.py` → `checks.log`: **73 PASS / 0 FAIL** (pure stdlib, deterministic, no file reads). Sections: (1) \(\beta_{\rm B}\) feasibility/order-lock; (2) sharp band comparison theorem + sharp/slack witnesses + W_2 refutation witness + \(C_{\rm new}\) constants; (3) critical power-sum exponent + sharp window witness; (4) \(E_\pm\) defect interval no-go; (5) UV-OS model counterexamples; (6) seed/split rational constants.
- `source_audit.py` → `source_audit.log`: **40 PASS / 0 FAIL** (read-only file checks of Balaban OCR locators, Smith TeX statement locks, dependency edges, targeted Lean `0 ≤ βB` sites).
- `REPORT.md`: this public campaign synthesis. Internal dossier kept at `campaign notes` (chief-owned). Campaign sibling suites (certified independently in their own slots; totals at snapshot): 17 report-bearing C18 threads with pure-stdlib suites 28, 62, 99, 110, 48, 42, 17, 117, 91, 135, 64… PASS / 0 FAIL, plus a 114-check reproducibility harness and rational Lean core; the 36-node consumer DAG (135 checks) and 47-anchor TeX audit are acyclic and consistent with the frontiers above. All sources credited here are openly licensed or cited-only as noted (Smith Zenodo 24094979 CC-BY-4.0; Bałaban CMP papers publisher-OCR text, no page images).

**Exact final labels.**
- **`PROVED`:** Theorems A, B, C (exact algebra/sharpness on the band class); exact \(E_\pm\) defect-interval no-go; model-class counterexamples (anisotropic Gaussian E1 independence, full-\(B_4\) \(C_m\) E1/rotational-Ward mismatch, massless E4 independence, sharp-time \(:\!\varphi^2\!:\) divergence, zero-diagonal contact blindness); sharpened dyadic gap constant \(C_{\rm new}=426149/6250\) and \(23/(5000\ell_0)\); finite exact arithmetic in `checks.py` and sibling certificates.
- **`PROVED-CONDITIONAL`:** Smith Theorem 4.8/Prop 4.30/Theorem 1.1 chain under printed Balaban inputs + Remark 4.7 reading + \(\beta_{\rm B}\) order/positivity fix + §4.5 one-loop chain; \(E\Rightarrow E4_{\rm coord}\), \(E+(I2)\Rightarrow E1_{\rm scalar}\), scalar Wightman on \(H_0\); step-invariance closure \(b_j\equiv b=A_L\Rightarrow\tfrac12A_L\le\mathcal B_{j+1}\le\tfrac32A_L\) and all-window lower bound (removes the last-\(n_0\) lower-window defect if the canonical unit-lattice identification is accepted).
- **`PROOF SKETCH WITH GAPS`:** Remark 4.7 source reading at line-by-line level; (B5)/(B6) readings; (3.132) if read literally; B3(b) verbatim packing (reconstructed from printed bounds).
- **`OPEN`:** actual 4D SU(2) Wilson existence, uniqueness, E1/E4 all-field, Wightman reconstruction, sharp-time fields, contacts, mass gap; \((I1)\), \((I2)\), \(E\) (Hypothesis 10.16), literal L10 / Balaban Theorem 2 proof unpublished; full §4.5 verification and all-field/frame E1 extras. Clay Yang-Mills **`OPEN`**.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
