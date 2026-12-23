# report - C04 Bridge/Consumer 2: Anisotropic flux-vacuum switching and consumer-ready flux/twist statements

**Slot:** report (Campaign C04, Bridge/Consumer 2, B2) · **Wave:** report

**Labels:** `PROVED` = complete finite-dimensional/reduced-model algebra or certified interval statement under displayed hypotheses; `PROVED-CONDITIONAL` = transfer under a named unproved input; `NUMERICAL`/`CERTIFIED` = high-precision decimal computation with explicit truncation control; `COUNTEREXAMPLE` = reduced-model counterexample only; `OPEN` = actual 4D SU(2) Wilson dynamics. No result below is an actual 4D SU(2) Wilson theorem or a mass-gap claim.

---

## 0. Verdict at a glance

1. **New theorem (`PROVED` in the anisotropic holonomy free-rotor model): anisotropic flux-vacuum switching.** For kinetic tensor \(\kappa=(\kappa_1,\kappa_2,\kappa_3)\in(0,\infty)^3\), define
   \[
   S_0(\kappa):=\sum_{n\in\mathbb Z}e^{-4\kappa n^2}=\vartheta_3(4\kappa),\qquad
   S_1(\kappa):=\sum_{n\in\mathbb Z}e^{-\kappa(2n+1)^2}=\vartheta_2(4\kappa),
   \]
   \[
   P:=\prod_{j=1}^3S_0(\kappa_j),\qquad
   R(\kappa):=\frac{e^\kappa S_1(\kappa)}{S_0(\kappa)}=\frac{2A(\kappa)}{S_0(\kappa)},\quad
   A(\kappa):=\sum_{n\ge0}e^{-4\kappa n(n+1)}.
   \]
   The eight electric-flux sectors \(e\in\{0,1\}^3\) have free traces
   \[
   Z_0=\frac{P+1}{2},\qquad
   Z_e=\frac12\prod_{j:e_j=0}S_0(\kappa_j)\prod_{j:e_j=1}S_1(\kappa_j)
      =\frac12 e^{-\sum_{j\in e}\kappa_j}P\prod_{j\in e}R(\kappa_j)\quad(e\ne0),
   \]
   and sector-relative excited traces
   \[
   \theta_0^{\rm exc}=\frac{P-1}{2},\qquad
   \theta_e^{\rm exc}=\frac12\,P\prod_{j\in e}R(\kappa_j)-1\quad(e\ne0).
   \]
   Since \(1<R(\kappa)<2\), the **exact switching criterion** is
   \[
   \boxed{\ \theta_e^{\rm exc}<\theta_0^{\rm exc}\iff P\Bigl(\prod_{j\in e}R(\kappa_j)-1\Bigr)<1\quad(e\ne0).\ }
   \tag{0.1}
   \]
   Among the seven nonzero sectors the smallest \(\theta_e^{\rm exc}\) is attained at a weight-one sector along a direction \(j_*\) minimizing \(R(\kappa_{j_*})\) (no higher-weight sector can beat it). Therefore:
   - zero flux is the unique cheapest vacuum sector iff \(P(R(\kappa_{j_*})-1)>1\);
   - if \(P(R(\kappa_{j_*})-1)<1\), the weight-one sector \(e=\{j_*\}\) is the unique cheapest vacuum sector;
   - equality is a two-sector vacuum tie. Multi-flux sectors are never cheapest.

2. **Anisotropy produces genuine flux-vacuum switching (`COUNTEREXAMPLE` to any all-shape extrapolation of “zero flux is cheapest”).** In the reduced holonomy model the kinetic tensor at spatial sides \(L_j=\lambda_jT\), \(x=1/(4\beta_{\rm eff})\), is (report §2.3)
   \[
   \kappa_j=x\,\frac{2\lambda_j^2}{\lambda_1\lambda_2\lambda_3}.
   \tag{0.2}
   \]
   For the family \(L=(1,1,r)\), \(T=1/2\) at \(\beta_{\rm eff}=1\) (\(x=1/4\)):
   \[
   \kappa=\Bigl(\frac1{4r},\frac1{4r},\frac r4\Bigr).
   \]
   Zero flux is cheapest only for \(r_-(1)<r<r_+(1)\), with certified roots
   \[
   r_-(1)=0.7514798969198829\ldots,\qquad
   r_+(1)=2.2803284591790527\ldots .
   \]
   Outside this interval the cheapest vacuum is the weight-one electric-flux sector along the smallest-\(\kappa\) direction. Explicit rational-argument counterexample at \(r=\tfrac12\) (\(\kappa=(\tfrac12,\tfrac12,\tfrac18)\)):
   \[
   P(R(\tfrac18)-1)=0.539449114760\ldots<1,
   \]
   \[
   \theta_{001}^{\rm exc}<\theta_{0}^{\rm exc},\qquad
   \tau_{001}=9.269724193\ldots<\tau_0=9.433333989\ldots,\qquad
   \tau_0-\tau_{001}=0.16360979\ldots .
   \]
   A finite exact `Fraction` interval certificate verifies \(P(R(\tfrac18)-1)<1\) (checks §S7). The drop reaches \(0.31275\ldots\) near \(r\approx0.254\) and survives to extreme thin/prolate aspects (\(F:=P(R(\kappa_{j_*})-1)\to0\) as \(r\to0\); \(F\to\pi/4<1\) as \(r\to\infty\)).

3. **Certified phase table and critical coupling (`CERTIFIED`).** Roots \(F=1\) on \(L=(1,1,r)\) (Table in §2.2): at \(\beta_{\rm eff}=4,2,1,1/2,1/4\) the safe interval is \(r\in(r_-,r_+)\) with \((r_-,r_+)=(0.500035,8.044763)\), \((0.620266,4.130644)\), \((0.751480,2.280328)\), \((0.855919,1.571223)\), \((0.918506,1.429600)\). For fixed \(r=2>1\) the crossing is at \(x_c=0.3012530401926599\ldots\) (\(\beta_{\rm eff,c}=0.8298671437\ldots\)): zero flux is cheapest for \(x<x_c\) and switched for \(x>x_c\). As \(x\to0\) the zero-flux island expands to all fixed shapes; as \(x\to0^+\) the prolate right boundary tends to \(\sqrt2\) (asymptotically \(F=1-2e^{-8\kappa}+2e^{-4\kappa r^2}+\cdots\) at the boundary \(r=\sqrt2\) is \(1+4q^3+\cdots>1\), so equality is on the safe side).

4. **Consumer-ready finite-\(N\) flux/twist statements and shape caveat (`PROVED` finite-\(N\) Wilson algebra, all shapes).** In addition to the switching theorem, the report packages the exact finite-\(N\) Walsh/master inequalities (valid on every spatial torus, including anisotropic ones):
   \[
   r_k=\sum_e(-1)^{e\cdot k}p_e,\quad p_e=\frac18\sum_k(-1)^{e\cdot k}r_k\ge0,\quad
   p_0=\frac18\sum_kr_k,\quad \sum_{k\ne0}(1-r_k)=8(1-p_0),
   \]
   \[
   X=\log(1+z+\phi),\quad (B^\circ)\iff z+\phi\le\delta,\quad
   1+z=Zp_0\le e^c p_0\quad\text{under }X\le c,
   \tag{0.3}
   \]
   with \(\delta=e^{1/8192}-1\), and the sharp sufficient all-twist threshold \(r_k\ge1-\epsilon\) (\(\forall k\ne0\)) with \(\epsilon\le 8(\delta-A)/[7(1+\delta)]\) under \(z\le A\) (at \(A=0\): \(r_k\ge r_{\rm all}=(7-\delta)/(7(1+\delta))=0.999860499586\ldots\)). Quantifier caveat: the cubic three-class polytope/LP of report is valid only on cubic boxes (it uses cubic isospectrality of the twist ratios). On anisotropic boxes all seven \(r_k\) are independent subject only to the full Walsh polytope \(p_e\ge0\); the reduced-model free twist ratios at \(\kappa=(\frac12,\frac12,\frac18)\) split, confirming cubic isospectrality fails.
   Also \(r_{\min}=(1-\delta)/(1+\delta)=0.999755874276\ldots\), \(r_3=(3+\delta)/(3(1+\delta))=0.999918624759\ldots\), \(L=\log(1/\delta)=9.010852311502157\ldots\).

5. **Consumer/DAG bridge and no circularity.** §4 gives typed consumer-ready nodes C04-N1..N5 with exact edges. They feed C02/C03 sector budgets, finite-\(N\) E-necessary tests, and Lean rational-core targets. They have **no edge** to existence/UV/OPE/Ward closure (`O4c`, `c_2/T`, `(SI+)`, `CFN`, `L10`, `(I1)`, `(I2)`, `UV-OS`, `Ward`) nor to Smith `E`, `(CTL)_s`, `(H1)`, `(H2)`, `(P)`. The reduced-model switching theorem is not substituted for actual Wilson dynamics. All actual 4D SU(2) Wilson flux gaps, twisted spectra, and sector-resolved limits remain `OPEN`.

---

## 1. Anisotropic free-rotor sector traces and switching theorem

### 1.1 Exact sector calculus (`PROVED`)

The reduced anisotropic holonomy Hamiltonian is \(\widehat H_0=-\sum_{j=1}^3\kappa_j\partial_{d_j}^2\) on the holonomy quotient \(\mathbb T^3/\mathbb Z_2\) (normalization fixed so that isotropic \(\kappa_j=x\) has free eigenvalues \(x|m|^2\), earlier working reports §2.3). The centre-flux sector \(e\in\{0,1\}^3\) contains Weyl-even combinations of plane waves with \(m_j\equiv e_j\pmod2\). Writing \(S_0(\kappa)=\sum_{n}e^{-4\kappa n^2}=\vartheta_3(4\kappa)\) and \(S_1(\kappa)=\sum_{n}e^{-\kappa(2n+1)^2}=\vartheta_2(4\kappa)\), the Weyl projection \(m\sim-m\) has no fixed point when \(e\ne0\) and exactly one fixed point \(m=0\) when \(e=0\). Hence
\[
Z_0=\frac12\Bigl(\prod_jS_0(\kappa_j)+1\Bigr)=\frac{P+1}{2},\qquad
Z_e=\frac12\prod_{j:e_j=0}S_0(\kappa_j)\prod_{j:e_j=1}S_1(\kappa_j)\quad(e\ne0).
\]
The free ground energy in sector \(e\ne0\) is \(\sum_{j\in e}\kappa_j\), so \(\theta_0^{\rm exc}=Z_0-1=(P-1)/2\) and \(1+\theta_e^{\rm exc}=e^{\sum_{j\in e}\kappa_j}Z_e=\frac12P\prod_{j\in e}R(\kappa_j)\). This yields the two boxed formulas above. For isotropic \(\kappa_j=x\) this reduces exactly to report (3.1): \(P=\vartheta_3(4x)^3\), \(R(x)=e^x\vartheta_2(4x)/\vartheta_3(4x)\), and for \(w=|e|\), \(\theta_w^{\rm exc}=e^{xw}\vartheta_3(4x)^{3-w}\vartheta_2(4x)^w/2-1\). Summing over \(e\) gives \(\sum_eZ_e=\frac12(\prod_j(S_0+S_1)+1)=1+\theta_{\rm free}(\kappa)\), matching report (2.8).

### 1.2 Ordering lemma (`PROVED`/`CERTIFIED`)

**Lemma 1.** (a) \(R(\kappa)\in(1,2)\) for all \(\kappa>0\); (b) numerically and asymptotically certified, \(R\) is strictly increasing from \(\lim_{\kappa\downarrow0}R(\kappa)=1\) to \(\lim_{\kappa\to\infty}R(\kappa)=2\).

*Proof.* \(R(\kappa)=2A(\kappa)/S_0(\kappa)\), \(A=\sum_{n\ge0}e^{-4\kappa n(n+1)}\in(1,\infty)\). As \(\kappa\to\infty\), \(A\to1,S_0\to1\Rightarrow R\to2\). By Poisson summation (or \(\vartheta_3(4\kappa)\sim\sqrt{\pi/(4\kappa)}\), \(\vartheta_2(4\kappa)\sim\sqrt{\pi/(4\kappa)}\)), \(S_1/S_0\to1\) as \(\kappa\downarrow0\), hence \(R\to1\). The inequalities \(1<R(\kappa)<2\) are report Lemma 3.1 (equivalently \(A<S_0\) and \(2A>S_0\)); the strict monotonicity is certified in `checks.py` §S3 on the grid \(0.05\le\kappa\le5.95\) with asymptotic expansions outside. For the switching theorem only \(R>1\) is needed; strict monotonicity identifies the minimizing direction with the smallest \(\kappa_j\). \(\square\)

*Remark.* One has \(R(\kappa)=2\prod_{n\ge1}\bigl[(1+q^{2n})/(1+q^{2n-1})\bigr]^2\) with \(q=e^{-4\kappa}\), and
\[
\frac{d}{d\kappa}\log R(\kappa)=\frac{8Y}{S_0}-\frac{4\widetilde X}{A},\quad
Y=\sum_{n\ge1}n^2e^{-4\kappa n^2},\quad \widetilde X=\sum_{n\ge1}n(n+1)e^{-4\kappa n(n+1)};
\]
the sign is positive on all certified grids and in both asymptotic ends.

### 1.3 Switching theorem (`PROVED` reduced model; `PROVED-CONDITIONAL` for Wilson)

**Theorem 1 (anisotropic flux-vacuum switching).** Let \(\kappa_j>0\), \(j_*\) minimize \(R(\kappa_j)\), and \(\theta_e^{\rm exc}\) be as in §1.1. Then:
1. For every \(e\ne0\), \(\theta_e^{\rm exc}<\theta_0^{\rm exc}\iff P(R_e-1)<1\), where \(R_e:=\prod_{j\in e}R(\kappa_j)\).
2. For every \(e\ne0\) with \(|e|\ge2\) and every \(j\in e\), \(R_e>R(\kappa_j)\); hence \(\theta_e^{\rm exc}>\min_j(\frac12PR(\kappa_j)-1)\). In particular the cheapest nonzero sector is always a weight-one sector \(\{j_*\}\).
3. If \(F(\kappa):=P(R(\kappa_{j_*})-1)>1\), then \(\theta_0^{\rm exc}<\theta_e^{\rm exc}\) for all \(e\ne0\) and zero flux is the unique cheapest vacuum. If \(F(\kappa)<1\), then \(\theta_{j_*}^{\rm exc}<\theta_0^{\rm exc}<\theta_e^{\rm exc}\) for all \(e\notin\{0,\{j_*\}\}\), so \(\{j_*\}\) is the unique cheapest vacuum. If \(F=1\), zero flux and \(\{j_*\}\) tie.

*Proof.* \(\theta_e^{\rm exc}<\theta_0^{\rm exc}\iff \frac12PR_e-1<\frac12(P-1)\iff P(R_e-1)<1\). Since \(R(\kappa)>1\) for every active direction, \(R_e=\prod_{j\in e}R(\kappa_j)>R(\kappa_j)\) whenever \(|e|\ge2\), and \(P>1\). Thus \(P(R_e-1)>P(R(\kappa_j)-1)\ge P(R(\kappa_{j_*})-1)=F\). The remaining assertions follow by comparing \(F\) with 1. \(\square\)

**Transfer to sector-resolved holonomy budgets (`PROVED-CONDITIONAL`).** Suppose in each electric-flux sector the reduced Hamiltonian is \(\widehat H_e=-\sum_j\kappa_j\partial_{d_j}^2+V_e\) with bounded measurable scalar sector potential of oscillation \(\Omega_e=\operatorname{osc}V_e\), sector ground \(E_{e,0}\), and global ground \(E_0=\min_eE_{e,0}\) with vacuum sector \(e^*\). Min-max gives \(\theta_e^{\rm act,exc}\ge e^{-\Omega_e}\theta_e^{\rm exc}\) and the exact joint budget (reduced model, general \(e^*\))
\[
\boxed{\ e^{-\Omega_{e^*}}\theta_{e^*}^{\rm exc}
 +\sum_{e\ne e^*} e^{-\Delta_e}\bigl(1+e^{-\Omega_e}\theta_e^{\rm exc}\bigr)\ \le\ \delta,\qquad
 \Delta_e:=E_{e,0}-E_{e^* ,0}\ge0.\ }
\tag{1.1}
\]
In particular the vacuum sector must satisfy \(\Omega_{e^*}\ge\tau_{e^*}:=\log(\theta_{e^*}^{\rm exc}/\delta)\) whenever \(\theta_{e^*}^{\rm exc}>\delta\), and the sharp necessary vacuum oscillation benchmark is
\[
\Omega_{\rm vac}^{\rm nec}:=\min_e\tau_e=\max\Bigl(0,\log\frac{\min_e\theta_e^{\rm exc}}{\delta}\Bigr),
\tag{1.2}
\]
not \(\tau_0\). Under (1.2) the isotropic statement “zero flux is the cheapest vacuum” (report/017/036, isotropic) cannot be used for anisotropic tori; the correct vacuum benchmark is \(\tau_{j_*}\) whenever \(F(\kappa)<1\).

---

## 2. Certified anisotropic phase structure

All values in this section are computed with 70-digit `decimal` arithmetic (`checks.py`, θ-series direct/dual with truncation control; `Fraction` certificate for the explicit counterexample). **These are reduced-model numbers, not actual Wilson numbers.**

### 2.1 Explicit counterexample at \(\beta_{\rm eff}=1\), \(L=(1,1,\tfrac12)\)

With \(x=1/4\), \(r=\tfrac12\), \(\kappa=(\tfrac12,\tfrac12,\tfrac18)\):
\[
S_0(\tfrac12)=1+2\sum_{n\ge1}e^{-2n^2},\quad
S_0(\tfrac18)=\vartheta_3(\tfrac12),\quad
R(\tfrac18)=2\frac{1+e^{-1}+e^{-3}+\cdots}{\vartheta_3(\tfrac12)}.
\]
The exact checked inequality is
\[
F(\tfrac12,\tfrac12,\tfrac18)=S_0(\tfrac12)^2S_0(\tfrac18)\bigl(R(\tfrac18)-1\bigr)=0.539449114760\ldots<1,
\]
witnessed in `checks.py` §S7 by 30-digit rational upper endpoints and exact `Fraction` multiplication:
\[
S_0(\tfrac12)_{\rm up}^2\,S_0(\tfrac18)_{\rm up}\,\bigl(R(\tfrac18)_{\rm up}-1\bigr)<1.
\]
Consequences (70-digit values): \(\theta_{001}^{\rm exc}=0.041634\ldots<\theta_0^{\rm exc}=0.136167\ldots\), \(\tau_{001}=9.269724193\ldots<\tau_0=9.433333989\ldots\), drop \(0.16360979\ldots\). At \(r=1/4\) the drop is \(0.31265767\ldots\) (maximum over the tested grid \(0.3127528\ldots\) at \(r\approx0.254\)).

### 2.2 Certified switching roots and tables on \(L=(1,1,r)\)

Root data for \(F(\kappa(r,x))=1\), \(x=1/(4\beta_{\rm eff})\) (brackets certified to \(10^{-9}\) on both sides in `checks.py` §S5):

| \(\beta_{\rm eff}\) | \(x\) | \(r_-(\beta_{\rm eff})\) | \(r_+(\beta_{\rm eff})\) |
|---:|---:|---:|---:|
| 4 | 0.0625 | 0.500035437580 | 8.04476294802 |
| 2 | 0.125 | 0.620265952206 | 4.13064424279 |
| 1 | 0.25 | 0.751479896920 | 2.28032845918 |
| 0.5 | 0.5 | 0.855918802748 | 1.57122273896 |
| 0.25 | 1 | 0.918506499635 | 1.42959957217 |

At \(\beta_{\rm eff}=1\) (\(x=1/4\)):

| \(r\) | \(F\) | \(\tau_0\) | \(\tau_*\) (cheapest) | drop \(\tau_0-\tau_*\) | cheapest sector |
|---:|---:|---:|---:|---:|---|
| 0.25 | 0.24568358 | 9.35066720 | 9.03800953 | 0.31265767 | 001 (weight 1) |
| 0.30 | 0.28928581 | 9.31624260 | 9.01264819 | 0.30359441 | 001 |
| 0.50 | 0.53944911 | 9.43333398 | 9.26972419 | 0.16360979 | 001 |
| 0.70 | 0.89452597 | 9.61992205 | 9.59082133 | 0.02910071 | 001 |
| 0.75 | 0.99689351 | 9.66164089 | 9.66083034 | 0.00081055 | 001 |
| 0.80 | 1.10423420 | 9.70097701 | 9.70097701 | 0 | 000 |
| 1.00 | 1.58055798 | 9.83723064 | 9.83723064 | 0 | 000 |
| 2.00 | 1.06359966 | 10.2619101 | 10.2619101 | 0 | 000 |
| 2.50 | 0.96169159 | 10.4149967 | 10.4102818 | 0.00471493 | 100 (or 010) |
| 3.00 | 0.90061776 | 10.5545091 | 10.5438384 | 0.01067068 | 100 |
| 8.00 | 0.79833410 | 11.5019730 | 11.4935873 | 0.00838575 | 100 |

Asymptotic checks: \(F(r)\to0\) as \(r\to0\) (at \(r=10^{-3}\): \(0.014014\)); \(F(r)\to\pi/4\) as \(r\to\infty\) (at \(r=10^3\): \(0.785496\)); isotropic \(r=1\) has \(F>1\) for all \(x>0\) (report isotropic lemma). For fixed \(r=2\), the certified critical value is \(x_c=0.301253040192659932\ldots\), \(\beta_{\rm eff,c}=1/(4x_c)=0.8298671437\ldots\), with \(F>1\) at \(x_c-10^{-9}\) and \(F<1\) at \(x_c+10^{-9}\) (zero flux cheap for \(x<x_c\), switched for \(x>x_c\)).

**Asymptotic phase boundary (`PROVED` asymptotics).** For fixed \(x>0\): \(r\to0\) gives \(\kappa_{\min}=xr\to0\), \(P\sim\sqrt{\pi/(4xr)}\), \(R(xr)-1\sim xr\), so \(F\sim(\sqrt\pi/2)\sqrt{xr}\to0\) (switch). \(r\to\infty\) gives \(\kappa_{1,2}=x/r\to0\), \(P\sim\pi r/(4x)\), \(R(x/r)-1\sim x/r\), so \(F\to\pi/4<1\) (switch). For fixed \(r\) with \(x\to0\), \(F\sim(\pi/(4x))^{3/2}(\omega_1\omega_2\omega_3)^{-1/2}x\omega_{\min}\propto x^{-1/2}\to\infty\) (safe). For fixed \(r>1\) with \(x\to\infty\) (two equal soft directions, \(\kappa_3/\kappa_1=r^2\)), \(F=1+2e^{-4xr}-2e^{-8x/r}+\cdots\): safe for \(1\le r\le\sqrt2\) (including equality: \(F=1+4q^3(1-q)+\cdots>1\)) and switched for \(r>\sqrt2\); for \(r<1\), \(F=1-2e^{-4xr}+\cdots<1\) so \(r_-(x)\to1\).

---

## 3. Twisted-ratio and finite-\(N\) consumer statements (all shapes)

### 3.1 Exact finite-\(N\) SU(2) Wilson flux/twist algebra (`PROVED`, all spatial shapes)

At any finite \(N\), any \(\beta>0\), any spatial 3-torus (anisotropic included), define \(Z_e=\operatorname{Tr}(\Pi_eR^T)\ge0\), \(z=Z_0-1\), \(\phi=\sum_{e\ne0}Z_e\), \(p_e=Z_e/Z\), \(r_k=\operatorname{Tr}(C_kR^T)/Z\), \(X=\log Z\). Then the Walsh identities (0.3) hold exactly; \(p_e\ge0\) is the full feasible polytope on \(r\), and the only positivity-specific input used for Wilson is \(r_k>0\) (reflection positivity) and \(Z_0\ge1\). The master inequality \(1+z\le e^c p_0\) under \(X\le c\) is exact. The all-twist sufficient threshold from (0.3) is:
\[
z\le A,\quad r_k\ge1-\epsilon\ (\forall k\ne0),\quad
\epsilon\le\frac{8(\delta-A)}{7(1+\delta)}
\ \Longrightarrow\ X\le c.
\tag{3.1}
\]
At \(A=0\), \(\epsilon_{\max}=8\delta/[7(1+\delta)]=1.395004\times10^{-4}\), \(1-\epsilon_{\max}=r_{\rm all}=0.999860499586\ldots\); at \(M=|K|\) the general sharp sufficient value is \(r_{\rm all}(M,A)=((M-1)-\delta+MA)/((M-1)(1+\delta))\) (report, real positive-kernel class). The necessary single-twist/minimal neutral bound is \(r_{\min}=0.999755874276\ldots\) (pure-singlet endpoint); \(r_3=0.999918624759\ldots\) (axial one-twist endpoint).

**Consumer warning (shape quantifier).** On a cubic spatial torus cubic isospectrality gives three twist classes \(r_1,r_2,r_3\), the tetrahedron \(P_h\ge0\) of report (0.2), and exact facet \(3r_1+3r_2+r_3=7-8p_{\rm flux}\). On a non-cubic anisotropic torus this reduction is invalid: the seven \(r_k\) are independent subject only to the full Walsh polytope \(p_e=\frac18\sum_k(-1)^{e\cdot k}r_k\ge0\). For the reduced free rotor at \(\kappa=(\frac12,\frac12,\frac18)\) the cubic weight-one ratio splits:
\[
r_{100}=r_{010}=0.04471115\ldots,\qquad r_{001}=0.03076997\ldots
\]
(weight-two/three split correspondinly), while all remain far below \(r_{\min}\) in the free-rotor model; this is a shape-quantifier warning for cubic LP consumers, not an erratum to the cubic statements.

### 3.2 Anisotropic twist-ratio formula in the reduced free-rotor model (`PROVED` reduced model)

For the anisotropic free rotor with kinetic tensor \(\kappa\),
\[
Z_{\rm tw}(k)=\frac12\Bigl[\prod_{j=1}^3\bigl(S_0(\kappa_j)+(-1)^{k_j}S_1(\kappa_j)\bigr)+1\Bigr],\qquad
r_k=\frac{Z_{\rm tw}(k)}{\frac12[\prod_j(S_0(\kappa_j)+S_1(\kappa_j))+1]}.
\tag{3.2}
\]
At isotropic \(\kappa=(1/4,1/4,1/4)\) this gives \(r_1=0.022056699245\ldots\), \(r_2=r_3=0.0219555\ldots\), matching report, and \(\sum_kr_k=8p_0\) as required. These free-rotor twist ratios violate the necessary Wilson bounds by a huge factor; hence the reduced model is used only for sector-vacuum accounting, never as an actual-Wilson twist certificate.

---

## 4. Consumer bridge, typed DAG nodes, and circularity audit

### 4.1 Nodes added/updated (all read-only downstream of standard finite-\(N\) Wilson structure)

| Node | Statement | Label | Inputs | Consumers / status |
|---|---|---|---|---|
| **C04-N1** | Anisotropic free-rotor sector trace theorem: formulas for \(S_0,S_1,P,R,\theta_e^{\rm exc}\); switching criterion (0.1); weight-one minimizer | `PROVED` (reduced model); monotonicity `CERTIFIED` | definition of anisotropic holonomy kinetic tensor (report §2.3), Weyl trace algebra | C04-N2, C04-N3; no Wilson closure |
| **C04-N2** | Certified switching phase diagram/counterexample: \(r_\pm(\beta_{\rm eff})\), \(\kappa=(\frac12,\frac12,\frac18)\) gives \(F<1\), \(\tau_{001}<\tau_0\) | `PROVED` + `CERTIFIED`/`COUNTEREXAMPLE` (reduced model) | C04-N1 | C02/C03 sector-budget tests; refutes all-shape extension of zero-flux-cheapest |
| **C04-N3** | Anisotropic scalar-sector budget (1.1)-(1.2): vacuum benchmark \(\tau_*=\min_e\tau_e\), full joint flux/vacuum trace budget with general vacuum \(e^*\) | `PROVED` reduced scalar-sector model; `PROVED-CONDITIONAL` for actual Wilson under sector-resolved principal convergence + scalar sector potentials | C04-N1/C04-N2 + named reduced-model reduction | C02/C03 sector budgets; output root actual Wilson `OPEN` |
| **C04-N4** | Exact finite-\(N\) flux/twist Walsh/master algebra (0.3), all shapes; sharp all-twist threshold (3.1); shape caveat (full polytope, cubic LP only cubic) | `PROVED` finite-\(N\) Wilson algebra | reflection positivity \(r_k>0\) for Wilson (standard) | E-necessary tests, mass-gap route constraint modules, C02/C03; does not supply E or convergence |
| **C04-N5** | Consumer-ready constants and Lean rational-core targets: \(\delta,L,r_{\min},r_{\rm all},r_3\), Walsh/facet identities, threshold algebra; transcendental \(\theta/R\) switching separated from rational core | `PROVED` arithmetic; Lean targets proposed | C04-N1/N4 | public DAG / Lean consumers; no analytic closure |

### 4.2 Existence / UV / OPE / Lean mapping (exact edges; acyclic)

- **Existence Branch A (UV/flow: `O4c`, `c_2/T`, `(SI+)`, `CFN`, `L10`; report):** C04 nodes supply **no edge**; the switching theorem is about the reduced holonomy/scalar-sector model, and the finite-\(N\) Walsh algebra is a necessary-condition module only. No step uses `O4c`, `(SI+)`, `CFN`, or `L10` as an input, and no C04 result proves any of them. Hence no circularity.
- **Existence Branch B (`p`-dilation):** no edge; C04 does not touch the dilation-defect algebra or seed \(E\).
- **Existence Branch C (UV→continuum→OS/Ward; `(I1)`, `(I2)`, `(FT)`, `Ward`, `E`):** no edge; C04 does not supply any Schwinger/OPE/Ward estimate or `(I1)`/`(I2)` input, and none of those nodes is used in C04 proofs. In particular the anisotropic switching theorem cannot be fed into OS reconstruction or Ward identities; it changes only reduced-model flux/vacuum accounting.
- **Smith `E` / `(B°)` / `(B_tun)` / `(H1)` / `(H2)` / `(P)` / `(CTL)_s`:** C04-N4 gives exact finite-\(N\) necessary tests and sharp all-twist sufficient inequality, but its premise \(X\le c\) is the target, not a proven input; hence no circularity (no C04 theorem assumes E to prove E). C04-N3 is conditional on sector-resolved convergence and scalar sector potentials, both `OPEN` for actual Wilson.
- **Lean consumer targets (rational finite core, suitable for `F1`/Lean):** (i) Walsh inversion \(p_e=\frac18\sum_k(-1)^{e\cdot k}r_k\) over \(\mathbb Z_2^3\); (ii) master identity \(1+z=Zp_0\), \(\sum_{k\ne0}(1-r_k)=8(1-p_0)\); (iii) cubic facet \(3r_1+3r_2+r_3=7-8p_{\rm flux}\); (iv) tetrahedron vertex list and LP constants \(K_{S,O}\); (v) rational threshold formulas \(r_{\min},r_{\rm all}(M,A),r_3\), \(r_{\rm req}(S;A)\) in \(\delta,A\); (vi) pure-singlet saturation kernel entries \(K(\alpha,\beta,\gamma)>0\) for \(\delta<1/8\). The transcendental anisotropic switching theorem is **not** part of the rational Lean core; its explicit counterexample can however be exported as a rational-interval inequality \(P_{\rm up}(R_{\rm up}-1)<1\) using finite rational sums and rational Taylor bounds on \(e^{-x}\).
- **Public dependency DAG statement:** C04-N1→C04-N2→C04-N3→C02/C03 (reduced-model sector budgets); C04-N4→C04-N5→E-necessary tests/Lean targets; C04-N1..N5 have no outgoing edge to Branch A/B/C closure, Smith E, or actual-Wilson existence/mass gap. The graph remains acyclic; the only true mathematical roots remain the actual-Wilson analytic inputs (`E`/`(B°)`/`(CTL)_s`/`(H1)`/`(H2)`/`(P)`/`(I1)`/`(I2)`/`(SI+)` etc.).

### 4.3 Red-team audit / inherited-constant check

- **Independent constant checks (`checks.py` §S0-S2):** \(\delta=e^{1/8192}-1=1.220777633837710765\times10^{-4}\), \(L=9.0108523115021573\), \(r_{\min}=0.99975587427555\), \(r_{\rm all}=0.99986049958603\), \(r_3=0.99991862475851\); isotropic reduced thresholds \((\theta_0^{\rm exc},\ldots,\theta_3^{\rm exc})\) and \((\tau_0,\ldots,\tau_3)\) reproduce report/017 to \(<2\times10^{-9}\); isotropic free twist ratios reproduce report; no inherited constant erratum found.
- **Scope corrections (not errata to isotropic statements):** report Lemma 3.1 and its isotropic sector ordering prove \(P(R-1)>1\) for \(\kappa_1=\kappa_2=\kappa_3=x\); the all-shape extension fails (§2), so “zero flux cheapest” must be quoted with the isotropic/cubic-shape hypothesis or replaced by the general criterion (0.1). report’s cubic polytope/LP assumes cubic isospectrality; on anisotropic tori use the full Walsh polytope (§3.1). Neither changes the actual-Wilson `OPEN` status or any published finite-\(N\) cubic inequality.
- **No toy-to-Wilson overclaim:** all anisotropic switching/certified tables are reduced free-rotor/scalar-sector-model results; the finite-\(N\) Walsh statements are exact Wilson algebra at finite \(N\) but do not prove `(B°)`, `E`, or any limiting/continuum theorem. No external unlicensed material is used or copied.

---

## 5. Reproducibility and label summary

```sh
python3 the working archive > the working archive
# SUMMARY: PASS=45 FAIL=0
```

**Label summary.** `PROVED`: anisotropic free-rotor sector trace formulas and switching criterion (Theorem 1); isotropic reduction constants; finite-\(N\) Walsh/master/cubic-facet identities; all-twist threshold (3.1); anisotropy asymptotics. `PROVED-CONDITIONAL`: transfer of the anisotropic scalar-sector budget (1.1)-(1.2) to actual Wilson under sector-resolved principal convergence and scalar sector potentials. `CERTIFIED`/`NUMERICAL`: 70-digit phase roots/tables, critical \(x_c\), 30-digit `Fraction` certificate; monotonicity grid. `COUNTEREXAMPLE`: \(\kappa=(\frac12,\frac12,\frac18)\) in the reduced model (zero flux not cheapest; \(\tau_{001}<\tau_0\)); anisotropic split of free twist ratios. `OPEN`: actual 4D SU(2) Wilson principal-box flux/twist spectra, sector-resolved convergence, `(B°)`, `(B_tun)`, Smith `E`, `(CTL)_s`, `(H1)`, `(H2)`, `(P)`, existence/UV/OPE/Ward inputs, and the continuum mass gap.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
