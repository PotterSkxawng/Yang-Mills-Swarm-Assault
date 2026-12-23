# Anisotropic holonomy extrema, shape scaling, and sector budgets

**Slot:** report (B3 Breach-Constructive/Adversarial) · **Wave:** report · **Date:** 2026-12-23
**Work dir (all writes):** `[internal archive]`
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`. Actual 4D SU(2) Wilson remains **OPEN**; no breakthrough claim is made is made.

---

## 0. Verdict at a glance

1. **Actual 4D SU(2) Wilson status unchanged: `OPEN`.** Everything new below is (i) exact continuum one-loop determinant algebra/analysis and (ii) exact reduced holonomy-rotor/principal-box statements. Transfer to Wilson remains conditional on the open continuum spectral limit `(P)` and principal holonomy reduction `(P_hol)` (`PROOF SKETCH WITH GAPS`). No unconditional counterexample or proof of `(B°)`, `(B_tun)`, `E`, FVC, or a mass gap is claimed.

2. **`PROVED` - exact anisotropic one-loop holonomy extrema (Theorem A).** For a spatial torus with sides \(L_i=2s r_i\), \(r_i>0\), \(R=r_1r_2r_3\), \(d=\alpha/\pi\in\mathbb R^3/\mathbb Z^3\),
   \[
   U_{1\ell}(d;r):=sV_{1\ell}(\alpha;r)-sV_{1\ell}(0;r)
   =\frac{R}{\pi^2}\sum_{m\in\mathbb Z^3\setminus\{0\}}\frac{1-\cos(2\pi m\cdot d)}{Q_r(m)^2},
   \qquad Q_r(m):=r_1^2m_1^2+r_2^2m_2^2+r_3^2m_3^2 .
   \tag{A.1}
   \]
   For **every** shape \(r\), \(0\le U_{1\ell}(d;r)\le U_{1\ell}(\tfrac12,\tfrac12,\tfrac12;r)\), with equality only at \(d\in\mathbb Z^3\) (minimum) and \(d\in(\tfrac12,\tfrac12,\tfrac12)+\mathbb Z^3\) (maximum). Anisotropy does **not** move the extrema. The oscillation is
   \[
   \Omega_{1\ell}(r)=U_{1\ell}(\tfrac12,\tfrac12,\tfrac12;r)
   =\frac{2R}{\pi^2}\sum_{\substack{m\in\mathbb Z^3\\m_1+m_2+m_3\ \mathrm{odd}}}\frac{1}{Q_r(m)^2}.
   \tag{A.2}
   \]
   At \(r=(1,1,1)\), \(\Omega_{1\ell}=2.0664941509416\ldots\), reproducing earlier working reports/report; our independent theta-integral evaluator agrees to \(<10^{-11}\) (`checks.log`). This upgrades the isotropic theorem of report to arbitrary aspect ratio.

3. **`PROVED` - exact volume scaling and two anisotropic asymptotic laws.** \(U_{1\ell}(d;\lambda r)=\lambda^{-1}U_{1\ell}(d;r)\) for \(\lambda>0\). At fixed volume \(R=1\):
   - *Needle* \(r_-(t)=(t,t^{-1/2},t^{-1/2})\) (one stretched axis): as \(t\to\infty\),
     \[
     \Omega_{1\ell}(r_-(t))=G\,t^2+\frac{\pi}{3}\,t^{-1}+O(t^{-4}),\qquad
     G=\sum_{n=0}^\infty\frac{(-1)^n}{(2n+1)^2}=0.915965594177\ldots\ \text{(Catalan)}.
     \tag{A.3}
     \]
     The leading \(Gt^2\) follows from the exact 2D identity \(\sum_{m+n\ \mathrm{odd}}(m^2+n^2)^{-2}=\frac{\pi^2}{2}G\) (`checks.log` verifies it directly); the \(\pi/(3t)\) term is the 2D lattice-to-integral first correction and is verified numerically at \(t=3,4,5\) to \(<10^{-6}\) in `t*(Omega-Gt^2)`.
   - *Pancake* \(r_+(t)=(t,t,t^{-2})\) (two stretched axes, one very short): as \(t\to\infty\),
     \[
     \Omega_{1\ell}(r_+(t))=\frac{\pi^2}{24}\,t^8+O(t^{-1}),
     \tag{A.4}
     \]
     from the odd \(m_3\) modes \(m=(0,0,\pm(2k+1))\): \(\frac{2}{\pi^2}t^8\sum_{m_3\ \mathrm{odd}}m_3^{-4}=\frac{2}{\pi^2}t^8\frac{\pi^4}{48}=\frac{\pi^2}{24}t^8\) (`checks.log` verifies \(\Omega/t^8\to\pi^2/24\) at \(t=3,4,5\) to \(<2\times10^{-4}\), improving to \(<10^{-5}\) at \(t=5\)).
   - Numerically \(\Omega_{1\ell}(r)\ge\Omega_{1\ell}(1,1,1)\) on a volume-one log-shape grid, with isotropic a strict local minimum (`NUMERICAL`; global proof left `OPEN`).

4. **`PROVED` (reduced model) - anisotropic free rotor, flux/vacuum sector traces, and a sharpened sector budget.** For shape \(r\) the free holonomy-rotor Hamiltonian is \(\widehat H_{\rm free}=-x\sum_i r_i^2\partial_{\alpha_i}^2\) with \(x=1/(4\beta_{\rm eff})\); its exact free traces are
   \[
   Z_{\rm all}(x;r)=\tfrac12\Bigl(\prod_{i=1}^3\theta_3(xr_i^2)+1\Bigr),\qquad
   Z_0(x;r)=\tfrac12\Bigl(\prod_{i=1}^3\theta_3(4xr_i^2)+1\Bigr)=Z_{\rm all}(4x;r).
   \tag{A.5}
   \]
   The eight centre-flux sectors \(e\in\{0,1\}^3\) have \(Z_e(x;r)=\tfrac12\bigl(\prod_i S_{e_i}(xr_i^2)+\delta_{e,0}\bigr)\), \(S_0(u)=\theta_3(4u)\), \(S_1(u)=\theta_2(4u)\), and \(\sum_e Z_e=Z_{\rm all}\). Relative to the lowest level \(\mu_e=x\sum_{j:e_j=1}r_j^2\) in sector \(e\), the vacuum-sector threshold is \(\tau_e(x;r)=\log(\theta_e^{\rm exc}/\delta)\) with \(\theta_e^{\rm exc}=e^{\mu_e}Z_e-1\). At \(r=(1,1,1),\beta=1\) this reproduces report's \(\tau_0=9.8372306<\tau_1=9.9568211<\tau_2=10.2889587<\tau_3=10.5985039\) (zero-flux cheapest). **New sharpening:** under anisotropy the ordering flips - the cheapest vacuum sector is a nonzero-flux sector:
   - pancake \(t=1.5\): \(\tau_{(0,0,1)}=9.7396180<\tau_{(0,0,0)}=9.8964682\);
   - needle \(t=4\): \(\tau_{(0,0,1)}=10.7492844<\tau_{(0,0,0)}=10.7658072\).
   Moreover, for any bounded centre-periodic potential with common sector oscillation \(\Omega\) (the class containing \(U_{1\ell}\)), `(B°)` requires the exact budget inequality
   \[
   e^{-\Omega}\Bigl(\theta_{e^*}^{\rm exc}+\sum_{e\ne e^*}e^{-\Delta_e}\theta_e^{\rm exc}\Bigr)
   +\sum_{e\ne e^*}e^{-\Delta_e}\ \le\ \delta ,
   \tag{A.6}
   \]
   where \(e^*\) is the vacuum sector and \(\Delta_e\ge0\) are flux gaps. In particular vacuum \(e^*\) needs \(\Omega\ge\tau_{e^*}\), and every other sector needs \(\Delta_e\ge L+\log(1+e^{-\Omega}\theta_e^{\rm exc})\), \(L=\log(1/\delta)=9.0108523115\). This sharpens the report sector theorem in budget form and quantifies the anisotropy-induced sector reordering.

5. **Adversarial breach test (`NUMERICAL`, reduced model): anisotropy defeats the one-loop *oscillation* obstruction at finite \(t\), but does not establish a trace breach.** At \(\beta_{\rm eff}=1\), the one-loop oscillation exceeds both anisotropic thresholds at:
   - needle: zero-flux at \(t=3.3464214\), all-sector at \(t=3.6035439\) (e.g. \(t=4\): \(\Omega_{1\ell}=14.917249>\Omega_{\rm crit}=12.251622\), \(\Omega_{\rm crit}^0=10.765807\));
   - pancake: zero-flux at \(t=1.4687764\), all-sector at \(t=1.5104172\) (e.g. \(t=2\): \(\Omega_{1\ell}=105.994653\gg\Omega_{\rm crit}=12.091749\), \(\Omega_{\rm crit}^0=10.207612\)).
   So \(\Omega_{1\ell}<\Omega_{\rm crit}\) is **shape-dependent and can be beaten by pure anisotropy**. This is *not* a proof of `(B°)`: oscillation is only necessary, and \(U_{1\ell}\) remains \(\pi\)-periodic with multiple centre wells plus soft-direction excitations; the true anisotropic spectrum/trace of \(U_{1\ell}\) is **OPEN**. No actual-Wilson breach is claimed. Conversely, pancake anisotropy strengthens the isotropic obstruction (large \(\Omega_{\rm crit}\), small \(\Omega_{1\ell}\) at moderate \(t\)).

6. **Corrected threshold window and Weyl-cell check confirmed.** At \(\beta_{\rm eff}=1\): \(\Omega_{\rm crit}(1)=12.0915373106\), \(\Omega_{\rm crit}^0(1)=9.8372306433\), so the correct window is **9.84-12.09**; \(12.12\) is attained at \(\beta_{\rm eff}=1.0187283\), not \(1\). Residuals after the exact one-loop value are \(10.02504316\) (all) / \(7.77073649\) (zero-flux). The periodic Weyl cell of \(\pi\mathbb Z^3\) has radius \(\sqrt3\pi/2\) and zero-mode harmonic oscillation \(\sqrt3\pi=5.4413981\), crossing at \(0.0533453/0.2133812\); the chart value \(2\sqrt3\pi=10.8827962\) (crossings \(0.4622890/1.8491560\)) is a domain double-count and excluded (`PROVED` geometry/arithmetic, `NUMERICAL` crossings; agrees with earlier working reports/report).

7. **report external survey integration.** The verified report survey finds **no external theorem supplying a 4D weak-coupling holonomy/toron estimate or a gap proof**; all external 4D claims are conditional/unverified and all rigorous gauge-theory gap results found are 3D abelian Higgs or 3D SU(2), not 4D pure Yang-Mills. No external input changes any constant or implication in this slot. Relevant survey pointers retained only as context: Shoal issues #8/#11 (verification protocol; no gap), OpenAI October package commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0; existence only, no mass gap), Alpöge-Sussman (cite only, unlicensed, subsequential existence only), rStation #2/#4/#10/#11/#20 and arhancanli (4D claims conditional/unrefereed, no licence/cite only), Goldstein-Guevara 3D abelian Higgs and Francescato 3D SU(2) (adjacent-dimension only, not 4D), Piazza-Shen/Shen-Zhu-Zhu/Nissim strong-coupling context. See `[internal archive]` for full locators and licence constraints.

---

## 1. Exact anisotropic one-loop formula and extrema theorem

### 1.1 Derivation (`PROVED` continuum one-loop algebra)

Take spatial torus sides \(L_i=2s r_i\), constant holonomy \(A_i=\operatorname{diag}(\alpha_i/L_i,-\alpha_i/L_i)\), \(U_i=\operatorname{diag}(e^{i\alpha_i},e^{-i\alpha_i})\), and \(\theta_i=2\alpha_i\), \(x=\theta/(2\pi)\), \(d=\alpha/\pi\in\mathbb R^3/\mathbb Z^3\). Charged adjoint momenta are \(k_n=((2\pi n_i+\theta_i)/L_i)_{i=1}^3\). The real-scalar zero-point energy is \((1/2)\sum_{n\in\mathbb Z^3}|k_n|\), and four real charged modes give \(V_{1\ell}^{\rm ch}=4E_{\rm scalar}(2\alpha)\). Anisotropic Poisson summation gives
\[
\sum_{n\in\mathbb Z^3}\Bigl|\sum_i\frac{2\pi(n_i+x_i)}{L_i}e_i\Bigr|
=-\frac{V}{\pi^2}\sum_{m\in\mathbb Z^3\setminus\{0\}}\frac{\cos(2\pi m\cdot x)}{\left(\sum_i L_i^2m_i^2\right)^2},
\qquad V=\prod_i L_i=8s^3R .
\tag{1.1}
\]
Multiplying by \(4\cdot\tfrac12\cdot s\), with \(L_i^2m_i^2=4s^2r_i^2m_i^2\), gives \(sV_{1\ell}^{\rm ch}(\alpha;r)=-\frac{R}{\pi^2}\sum_{m\ne0}\cos(2\pi m\cdot d)/Q_r(m)^2\). Subtracting the \(\alpha\)-independent minimum at \(d=0\) yields (A.1). For \(r=(1,1,1)\) this is report (1.4)/report (2.1).

### 1.2 Theorem A (`PROVED`)

**Statement.** For every \(r\in(0,\infty)^3\), \(U_{1\ell}(\cdot;r)\) on \(d\in\mathbb R^3/\mathbb Z^3\) satisfies
\[
0=U_{1\ell}(0;r)\le U_{1\ell}(d;r)\le U_{1\ell}(\tfrac12,\tfrac12,\tfrac12;r),
\]
with equality in the left inequality iff \(d\in\mathbb Z^3\), and in the right iff \(d\in(\tfrac12,\tfrac12,\tfrac12)+\mathbb Z^3\). Modulo independent sign changes and coordinate permutations in the chart \([-1/2,1/2]^3\), these are the stated orbits.

**Proof.** Write \(1/Q^2=\int_0^\infty t\,e^{-tQ}\,dt\) and set
\[
K_t(d;r):=\sum_{m\in\mathbb Z^3}e^{-tQ_r(m)}e^{2\pi i m\cdot d}
=\prod_{j=1}^3 k_{t r_j^2}(d_j),\qquad
k_T(x):=\sum_{n\in\mathbb Z}e^{-Tn^2}e^{2\pi inx}.
\]
Then \(U_{1\ell}(d;r)=\frac{R}{\pi^2}\int_0^\infty t[K_t(0;r)-K_t(d;r)]\,dt\). By Poisson summation and the Jacobi triple product (with \(q=e^{-T}\in(0,1)\)),
\[
k_T(x)=\theta_3(\pi x\mid iT/\pi)=\prod_{n=1}^\infty(1-q^{2n})
\bigl(1+2q^{2n-1}\cos 2\pi x+q^{4n-2}\bigr).
\]
Every factor \(1+2q^{2n-1}\cos2\pi x+q^{4n-2}\) is \(\ge(1-q^{2n-1})^2>0\) and strictly decreasing in \(x\in(0,\tfrac12)\) (derivative \(-4\pi q^{2n-1}\sin2\pi x<0\)). Hence \(k_T(0)>k_T(x)\ge k_T(1/2)\) for \(x\notin\mathbb Z\) and \(k_T\) is strictly decreasing on \([0,1/2]\). Because all three factors in \(K_t=\prod_j k_{t r_j^2}(d_j)\) are positive, reducing each \(d_j\) into \([0,1/2]\) gives \(K_t(0;r)\ge K_t(d;r)\ge K_t(1/2,1/2,1/2;r)\) for every \(t>0\) and every \(r\), with strict inequalities unless all coordinates are at \(0\) or \(1/2\) mod 1. Integrating against \(t>0\) yields the theorem. \(\square\)

**Remarks.** (i) The proof is independent of the aspect ratios; anisotropy only changes the *value* of the maximum, not its location. (ii) The derivative at \(d=0\) of the zero-mode piece gives the anisotropic cusp \(2\pi\sqrt{\sum d_i^2/r_i^2}\); the global maximum value (A.2) is controlled by the full lattice sum. (iii) Under the rescaling \(r\to\lambda r\), \(R\to\lambda^3R\), \(Q\to\lambda^2Q\), so \(U_{1\ell}(d;\lambda r)=\lambda^{-1}U_{1\ell}(d;r)\); at fixed volume \(R=1\) only shape ratios matter.

### 1.3 Independent numerical verification

`checks.py` §1 verifies: (a) the heat-kernel product inequalities \(K_t(0)\ge K_t(d)\ge K_t(1/2)\) on a grid for isotropic, needle, pancake and random shapes; (b) scaling \(U_{\lambda r}=\lambda^{-1}U_r\) at \(\lambda=0.5,2\); (c) the theta-integral formula
\[
\Omega_{1\ell}(r)=\frac{R}{\pi^2}\int_0^\infty t\Bigl[\prod_j\theta_3(tr_j^2)-\prod_j\theta_4(tr_j^2)\Bigr]dt
\tag{1.2}
\]
(with \(\theta_4(T)=k_T(1/2)\)), using adaptive modular theta sums and Simpson quadrature in \(t\); at \(r=(1,1,1)\) it gives \(2.0664941509417\) vs the certified \(2.06649415094156\). The prefactor \(R\) is essential: omitting it changes the scaling law to \(\lambda^{-2}\) and is caught by the scaling check.

---

## 2. Anisotropic shape scaling

### 2.1 Needle and pancake asymptotics

Fixing volume \(R=1\):

- **Needle** \(r_-(t)=(t,t^{-1/2},t^{-1/2})\). For \(m_1=0\),
  \[
  \Omega_{1\ell}\big|_{m_1=0}=\frac{2}{\pi^2}t^2\sum_{(m_2,m_3)\ne0,\ m_2+m_3\ \mathrm{odd}}\frac{1}{(m_2^2+m_3^2)^2}
  =\frac{2}{\pi^2}t^2\cdot\frac{\pi^2}{2}G=Gt^2 .
  \]
  For each \(m_1\ne0\), \(Q=t^2m_1^2+t^{-1}(m_2^2+m_3^2)\); scaling \(\rho\sim t^{3/2}\) turns the 2D odd-parity sum into half the plane integral \(\frac12\cdot\frac{\pi}{\lambda A}=\frac{\pi}{2tm_1^2}\), whose sum over \(m_1\ne0\) gives \(\frac{\pi^2}{6t}\cdot\pi=\frac{\pi^3}{6t}\); multiplying by \(2/\pi^2\) gives \(\pi/(3t)\). Lattice-to-integral corrections decay super-polynomially in \(t^{3/2}\) at fixed \(m_1\), giving \(O(t^{-4})\) from the \(m_1\)-summable remainder; numerically \(t(\Omega-Gt^2)\to1.04719755=\pi/3\) at \(t=4,5\) to \(<10^{-6}\).
- **Pancake** \(r_+(t)=(t,t,t^{-2})\). The dominant modes are \(m_1=m_2=0\), \(m_3\) odd:
  \[
  \frac{2}{\pi^2}\sum_{m_3\ \mathrm{odd}}\frac{1}{(t^{-4}m_3^2)^2}
  =\frac{2}{\pi^2}t^8\sum_{k\in\mathbb Z}\frac{1}{(2k+1)^4}
  =\frac{2}{\pi^2}t^8\cdot\frac{\pi^4}{48}=\frac{\pi^2}{24}t^8 .
  \]
  Modes with \((m_1,m_2)\ne0\) and \(m_3=0\) contribute \(G t^{-4}\); mixed modes \((m_1,m_2)\ne0,m_3\ne0\) contribute \(O(t^{-1})\) (dominated by \(m_3\sim t^3\)). `checks.py` §1 confirms the exact constants and convergence.

### 2.2 Numeric shape table (\(R=1\), \(\beta_{\rm eff}=1\))

`tables_anisotropy.csv` (and `checks.log` §1-§2) records:

| shape | \(\Omega_{1\ell}\) | \(\Omega_{\rm crit}\) (all) | \(\Omega_{\rm crit}^0\) (zero) | \(\Omega_{1\ell}/\Omega_{\rm crit}\) |
|---|---:|---:|---:|---:|
| isotropic \(r=(1,1,1)\) | 2.066494 | 12.091537 | 9.837231 | 0.171 |
| needle \(t=1.5\) | 2.760938 | 12.091537 | 9.866740 | 0.228 |
| needle \(t=3\) | 8.592756 | 12.116679 | 10.449158 | 0.709 |
| needle \(t=4\) | 14.917249 | 12.251622 | 10.765807 | 1.218 |
| needle \(t=5\) | 23.108579 | 12.446039 | 11.006094 | 1.857 |
| pancake \(t=1.1\) | 2.275019 | 12.091537 | 9.8383 | 0.188 |
| pancake \(t=1.5\) | 11.498205 | 12.091537 | 9.896468 | 0.951 |
| pancake \(t=2\) | 105.994653 | 12.091749 | 10.207612 | 8.766 |
| pancake \(t=3\) | 2698.582351 | 12.141807 | 11.023082 | 222.26 |

(`checks.log` is authoritative; needle \(t=5\) \(\Omega_{\rm crit}^0=11.006094\).)

**Isotropic minimum.** On a volume-one log-shape grid (`checks.py` §1) the minimum sampled value is \(2.066494151\) at \(r=(1,1,1)\); both needle and pancake families increase away from \(t=1\). A global proof that \(\Omega_{1\ell}(r)\ge\Omega_{1\ell}(1)\) for all \(R=1\), \(r>0\) is left `OPEN` (numerically supported; local positivity follows from the shape table and small-\(t\) expansion).

**Anisotropic free thresholds.** With (A.5), the threshold couplings solve \(\prod_i\theta_3(xr_i^2)=1+2\delta\) (all) or \(\prod_i\theta_3(4xr_i^2)=1+2\delta\) (zero). As \(t\to\infty\) in either family, \(\Omega_{\rm crit}\) and \(\Omega_{\rm crit}^0\) grow only logarithmically (needle: \(\theta_{\rm free}\sim\pi t/(2x)\), \(\Omega_{\rm crit}\sim\log t\); pancake: \(\theta_{\rm free}\sim O(t^2)\), \(\Omega_{\rm crit}\sim2\log t\)), while \(\Omega_{1\ell}\) grows as \(t^2\) (needle) or \(t^8\) (pancake). This is the mechanism behind the finite anisotropic crossing points above.

---

## 3. Flux/vacuum sector budgets and corrected threshold window

### 3.1 Anisotropic sector decomposition (`PROVED` reduced model)

Let \(\alpha\in\mathbb R^3/(2\pi\mathbb Z^3)\), \(d=\alpha/\pi\in\mathbb R^3/(2\mathbb Z^3)\), and \(x=1/(4\beta_{\rm eff})\). The centre twists \(T_k:\alpha\mapsto\alpha+\pi k\) (\(k\in(\mathbb Z_2)^3\)) act on \(\cos(m\cdot\alpha)\) by \((-1)^{k\cdot m}\) and commute with \(U_{1\ell}\) (which is \(\pi\)-periodic; report erratum/adjudication). Sectors \(e\in\{0,1\}^3\) are labelled by \(m\equiv e\pmod 2\). On the anisotropic free rotor \(-x\sum_i r_i^2\partial_{\alpha_i}^2\), momenta \(m=e+2n\) give
\[
Z_e(x;r)=\tfrac12\left(\prod_{i=1}^3 S_{e_i}(xr_i^2)+\delta_{e,0}\right),\qquad
S_0(u)=\sum_{n\in\mathbb Z}e^{-4un^2}=\theta_3(4u),\quad
S_1(u)=\sum_{n\in\mathbb Z}e^{-u(2n+1)^2}=\theta_2(4u).
\tag{3.1}
\]
The \(+1\) in \(Z_0\) is the Weyl-orbit zero mode. The identity \(\sum_e Z_e=Z_{\rm all}\) follows from \(S_0+S_1=\theta_3\). The lowest energy in sector \(e\) is \(\mu_e=x\sum_{j:e_j=1}r_j^2\) (attained at \(m_j=\pm1\) if \(e_j=1\), \(0\) if \(e_j=0\)); define
\[
\theta_e^{\rm exc}(x;r):=e^{\mu_e}Z_e(x;r)-1,\qquad
\tau_e(x;r):=\log\frac{\theta_e^{\rm exc}(x;r)}{\delta}.
\tag{3.2}
\]
For \(e=0\), \(\mu_0=0\) and \(\theta_0^{\rm exc}=Z_0-1=\theta_{\rm free}^0\), so \(\tau_0=\Omega_{\rm crit}^0\) (if positive). At \(x=1/4,r=(1,1,1)\): \(Z_0=3.285028123\), \(Z_{w=1}=2.784451980\) (3 sectors), \(Z_{w=2}=2.783875957\) (3), \(Z_{w=3}=2.783300053\) (1), sum \(22.773311987=Z_{\rm all}\); \(\tau_0=9.837230643\), \(\tau_1=9.956821106\), \(\tau_2=10.288958693\), \(\tau_3=10.598503867\), matching report to all digits.

### 3.2 Sector ordering flips under anisotropy (`NUMERICAL`)

Using (3.1)-(3.2) (`tables_sectors.csv`):

- Isotropic: zero-flux cheapest (\(\tau_0=9.83723<\tau_1=9.95682<\tau_2=10.28896<\tau_3=10.59850\)).
- Pancake \(t=1.5\): here \(r=(1.5,1.5,0.444)\), so the short axis is coordinate 3; \(e=(0,0,1)\) has \(\mu=xr_3^2=0.04938\) and \(\tau=9.7396180\), lowest; next zero-flux \((0,0,0)\) \(\tau=9.8964682\); then \((1,0,0),(0,1,0)\) \(\tau=10.3675463\); then mixed sectors \(10.4292603/10.9785604\); \((1,1,1)\) \(\tau=11.0346554\).
- Needle \(t=4\) (\(r=(4,0.5,0.5)\)): \(\tau_{(0,0,1)}=\tau_{(0,1,0)}=10.7492844\), then zero-flux \(10.7658072\), then \((0,1,1)\) \(10.8223790\), then sectors with \(e_1=1\) \(11.4590\)-\(11.5941\).
- Needle \(t=3.6\): \(\tau_{(0,0,1)}=\tau_{(0,1,0)}=10.6325253<\tau_{(0,0,0)}=10.6507987\).

Thus the report conclusion "zero-flux vacuum is the cheapest sector at every crossover coupling" is **isotropic-specific**; under anisotropy a nonzero-flux vacuum can be cheaper (by up to 0.157 at pancake \(t=1.5\)). The shift is small in absolute terms and does not by itself create a lift, but the budget must use \(\tau_{\min}(r):=\min_e\tau_e(x;r)\), not automatically \(\tau_0\).

### 3.3 Sharpened sector budget (`PROVED` reduced model)

Assume the potential is centre-periodic (so the eight sectors decouple; this includes \(U_{1\ell}\) and any pure-adjoint one-loop/topological potential) and bounded measurable, with sector restrictions having common oscillation \(\Omega_e=\Omega\) (for a multiplication potential, \(\operatorname{osc}U\) is the same on every sector). Let \(e^*\) be a vacuum sector (lowest sector ground energy) and \(\Delta_e:=\varepsilon_{e,0}-\varepsilon_{e^*,0}\ge0\). Min-max in each sector gives \(\varepsilon_{e,k}\ge\varepsilon_{e,0}+\text{free excitation}_k-\Omega\); summing,
\[
\theta(s)=\sum_{e}\sum_{k\ge0}e^{-(\varepsilon_{e,k}-\varepsilon_{e^*,0})}
\ \ge\ e^{-\Omega}\theta_{e^*}^{\rm exc}+\sum_{e\ne e^*}e^{-\Delta_e}\bigl(1+e^{-\Omega}\theta_e^{\rm exc}\bigr).
\tag{3.3}
\]
Under `(B°)`, \(\theta(s)\le\delta\), hence (A.6) and in particular
\[
\Omega\ge\tau_{e^*},\qquad
\Delta_e\ge L+\log(1+e^{-\Omega}\theta_e^{\rm exc})\quad(e\ne e^*).
\tag{3.4}
\]
When \(\Omega\ge\max_e\tau_e\), the gap requirement is essentially \(\Delta_e\ge L=9.0108523\) (up to \(\log(1+\delta)\approx\delta\)); when \(\Omega\) is below some \(\tau_e\), that sector needs an additional flux gap of at least \(\tau_e-\Omega\) asymptotically. This is the exact form that sharpens report (2.3) into a single budget inequality and shows why an all-sector pass needs either centre-symmetry breaking (flux gaps \(\gtrsim L\)) or a very large sector-asymmetric potential; pure-adjoint (π-periodic) potentials with eight near-degenerate centre wells cannot pass because the seven non-vacuum ground states contribute \(\approx7>\delta\).

### 3.4 Adversarial anisotropic one-loop crossing (`NUMERICAL`, reduced model; trace `OPEN`)

`checks.py` §2 bisects \(\Omega_{1\ell}(r(t))=\Omega_{\rm crit}^{(\rm all,0)}(\beta=1;r(t))\):
\[
\begin{array}{c|cc}
 & \text{zero-flux threshold} & \text{all-sector threshold}\\ \hline
\text{needle } r=(t,t^{-1/2},t^{-1/2}) & t=3.3464214 & t=3.6035439\\
\text{pancake } r=(t,t,t^{-2}) & t=1.4687764 & t=1.5104172
\end{array}
\]
At pancake \(t=1.5\), \(\Omega_{1\ell}=11.498205\) exceeds every single vacuum-sector threshold \(\tau_e\) at that shape (min \(\tau=9.739618\)); at pancake \(t=2\), \(\Omega_{1\ell}=105.994653\) exceeds all by an order of magnitude; similarly needle \(t=4\) has \(\Omega_{1\ell}=14.917249> \max_e\tau_e=11.594\). This is a genuine breach of the *oscillation necessary condition* in the anisotropic reduced model, but **not** of `(B°)`: the bound (3.3) is one-sided, and \(U_{1\ell}\) remains \(\pi\)-periodic with nonzero-flux/soft-direction spectrum not computed here. Status of the \(U_{1\ell}\) anisotropic trace and of any anisotropic Wilson \(V_{\rm eff}\): **OPEN**. No actual-Wilson breach or counterexample is claimed.

### 3.5 Corrected threshold window and Weyl cell (`PROVED` arithmetic / `NUMERICAL` replication)

From `checks.log` §0:
- \(\delta=e^{1/8192}-1=1.220777633836878\times10^{-4}\), \(L=9.010852311503\).
- \(\Omega_{\rm crit}(1)=12.091537310563\), \(\Omega_{\rm crit}^0(1)=9.837230643343\); identity \(\Omega_{\rm crit}^0(\beta)=\Omega_{\rm crit}(\beta/4)\) verified; \(x^*=10.109545977619\), \(\beta_{\rm all}^*=0.024729102628\), \(\beta_0^*=0.098916410511\).
- \(12.12=\Omega_{\rm crit}(\beta)\) at \(\beta=1.018728252\); correct window at \(\beta=1\) is **9.84-12.09**.
- \(\Omega_{1\ell}=2.0664941509417\); residuals \(\Omega_{\rm crit}-\Omega_{1\ell}=10.0250431596\) (all), \(\Omega_{\rm crit}^0-\Omega_{1\ell}=7.7707364924\) (zero).
- One-loop crossings: \(\beta=0.031080562\) (all), \(0.124322247\) (zero).
- Weyl cell: radius \(\sqrt3\pi/2=2.7206990464\); local \(n=0\) oscillation \(\sqrt3\pi=5.4413980927\), crossings \(0.053345290\) (all) and \(0.213381159\) (zero); chart value \(2\sqrt3\pi=10.8827961854\), crossings \(0.462289009/1.849156035\) (ratio 4). The chart value is not the oscillation of a periodic holonomy potential; at \(\alpha=(\pi,\pi,\pi)\) the true one-loop potential is 0. Agrees with earlier working reports/earlier working reports.

### 3.6 Twist dictionary cross-check (`PROVED` algebra, `NUMERICAL` values)

With \(Z_{\rm tw}(k;x)=\tfrac12(\theta_3(x)^{3-k}\theta_4(x)^k+1)\) on the isotropic free torus, at \(\beta=1\): \(Z_{\rm all}=22.773311987\), \(p_0=0.144249028\), \(r_{(100)}=0.022056699\), \(r_{(110)}=0.021955535\), \(r_{(111)}=0.021955524\), matching earlier working reports; \(r_{\min}=(1-\delta)/(1+\delta)=0.999755874276\), allowed deficit \(2.4413\times10^{-4}\), actual free deficit \(0.978044\); Walsh identity \(8(1-p_0)=3(1-r_{100})+3(1-r_{110})+(1-r_{111})\) verified to \(<10^{-10}\). Anisotropic generalization: \(Z_{\rm tw}(k;x,r)=\tfrac12\bigl(\prod_{j\le k}\theta_4(xr_j^2)\prod_{j>k}\theta_3(xr_j^2)+1\bigr)\). No change to the twist thresholds \(r_{\min},r_{\rm all},r_3\).

---

## 4. Adversarial audit, edge cases, and integration of earlier working reports adjudications

1. **Normalization/adversarial check (found and fixed in code):** the anisotropic one-loop formula requires the volume factor \(R=r_1r_2r_3\), not \(1\). Omitting it leaves the isotropic value at \(r=(1,1,1)\) unchanged (earlier working reports unaffected) but gives wrong scaling (\(\lambda^{-2}\) instead of \(\lambda^{-1}\)) and wrong quadratic coefficient in the theta integral. `checks.py` scaling test catches this; all reported anisotropic values use \(R\).
2. **Extrema robustness:** Theorem A's proof is pointwise in \(r>0\) and uses positivity/monotonicity of each 1D Jacobi factor; no sign cancellations enter, so the extrema are stable under arbitrary volume-preserving deformations. The \(r_i\to0\) or \(r_i\to\infty\) boundary is not included as a theorem point: along \(R=1\) both needle and pancake diverge (A.3)-(A.4), so there is no uniform bound on \(\Omega_{1\ell}\) over shapes; only the isotropic point is numerically minimal.
3. **Shape dependence of thresholds:** \(\Omega_{\rm crit}\) moves only logarithmically with extreme anisotropy while \(\Omega_{1\ell}\) moves polynomially; therefore "\(\Omega_{1\ell}<\Omega_{\rm crit}\)" is not a shape-uniform no-go. The adversarial crossings in §3.4 are real reduced-model phenomena, not numerical artifacts (ascertained with independent `beta`/shape formulas and convergence in quadrature).
4. **Sector ordering:** the report statement that zero-flux is the cheapest vacuum sector is not shape-uniform; §3.2 gives counterexamples in the anisotropic reduced model. This does not alter the isotropic report numbers, which are reproduced exactly. The corrected budget should use \(\tau_{\min}(r)\) and (A.6).
5. **report/036/321 adjudications integrated:** (i) \(U_{1\ell}\) commutes with all centre twists and is \(\pi\)-periodic; the report §1.3 caveat is a coordinate-mixing artifact (no flux-grading issue). (ii) The Weyl cell is \(\pi\mathbb Z^3\) with radius \(\sqrt3\pi/2\); \(2\sqrt3\pi\) is the chart artifact. (iii) The sector oscillation theorem (report (2.3)) is used and sharpened into (A.6); its isotropic tables equal our values. (iv) report's consumer-contract corrections (FVC branch vs one-box \(X\le c\), factor-7 gap error, \(j=11\) dyadic pinning, `(UCA*)`) do not depend on anisotropy and remain in force; no consumer chain is promoted to actual Wilson here. (v) Glueball/budget arithmetic is unchanged from report/036 (corrected glue term \(2.352\) at \(\beta=1\), budget sum \(4.4187<9.8595<12.0915\)); we add no new nonperturbative estimate.
6. **Actual-Wilson blockers (all `OPEN`):** continuum spectral limit `(P)`; principal holonomy reduction `(P_hol)` for anisotropic shapes (common running coupling, matching of kinetic coefficients \(x r_i^2\), controlled nonperturbative \(V_{\rm eff}^{(s)}\)); the anisotropic nonperturbative holonomy potential and its flux-sector splitting; the true anisotropic spectrum/trace of the one-loop potential at the crossing shapes; a proof or counterexample for `(B°)`/`(B_tun)`/`E` in actual 4D SU(2) Wilson.

---

## 5. External-source credits (from report survey; see that report for exact locators)

- **Shoal**, `shoal/yang-mills-mass-gap`, <https://shoal.club/shoal/yang-mills-mass-gap>, issues #8 (V-2) and #11 (V-5): verification protocol, statement-fidelity and free-field control; no mass gap. Cite only per repository terms.
- **OpenAI October package**, `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0), folder `submissions/openai-20261028/submission`: Lean existence construction, no unique infinite-volume limit and no mass gap; related `OpenAI-YM-20261028` at `3456e5e`.
- **L. Alpöge and E. Sussman**, `ethanwsussman/Yang--Mills-LLM-experiment`: cite only; no licence file; do not copy files; SU(2), subsequential existence, no gap.
- **KITP Yang-Mills Working Group** statements 3 (2026-11-09) and 4 (2026-11-25); **Clay Mathematics Institute** Yang-Mills page (status Unsolved).
- **M. Goldstein and A. Guevara**, `marikgoldstein/qed3-mass-gap` (Apache-2.0), Hexagon `2611.00321v2`, `2611.00369v2` (CC-BY-4.0): 3D abelian Higgs/scalar QED3, not 4D pure YM.
- **A. Francescato**, Hexagon `2612.00919v3`, `2612.03348v2` (CC-BY-4.0); **P. M. Aronow & P. Lopatto**, Hexagon `2610.00512v1` (CC-BY-4.0): 3D SU(2), not 4D.
- **rStation** <https://rstation.ai/problems/yang_mills/papers> papers #2/#4/#10/#11/#20 (AI-generated, no explicit licence; cite only): fixed-spacing/strong-coupling claims, not used as inputs.
- **arhancanli/yang-mills-mass-gap** (no licence; AI-assisted; unrefereed), **Yi Yu** Zenodo 25530047 (no licence; cite only), **da Silva Jr** Zenodo 25508176 (MIT), **SYLforge**, **Rémondière** Zenodo 24287758 (CC-BY-4.0), **Maloney** Zenodo 24628312 (CC-BY-4.0), **George** Zenodo 23227070 (CC-BY-4.0), **Smith** Zenodo 24094979 (CC-BY-4.0), **One Cube** Hexagon `2610.00341v7` (CC-BY-4.0), **v4 six-author** Preprints `202611.1282.v4`, **Agience/entroptics-mass-gap** (code Apache-2.0/paper CC-BY-4.0): conditional reductions only, no usable gap input.
- **Constructive/background:** J. Piazza & H. Shen arXiv:2610.35286; Shen arXiv:2611.39042; Shen-Zhu-Zhu (CMP 2023); Nissim arXiv:2510.22788; Misumi arXiv:2612.00849; Meurice arXiv:2612.06189; T. Grover arXiv:2611.07400; OpenAI Haldane-gap preprint; bharathsrivats/fisher-lorentz-formalization (Apache-2.0); ColinBundschu/mass-gap (Apache-2.0); scottnarmstrong/yang-mills-informalization (Apache-2.0); hairer/humanise-yang-mills (CC-BY-4.0). None supplies a 4D weak-coupling holonomy/toron estimate.
- No unlicensed files were copied. All numerical/mathematical content in this report is original to this slot except quoted background constants/theorems credited to earlier working reports/earlier working reports/report.

---

## 6. Reproducibility

```bash
cd [redacted]/yang-mills/[internal archive]
python3 checks.py > checks.log     # pure Python stdlib, reads no files; PASS=68 FAIL=0, exit 0
python3 gen_tables.py              # writes tables_anisotropy.csv, tables_sectors.csv
```

`checks.py` sections: 0 constants/thresholds/window/Weyl cell; 1 anisotropic one-loop theta integral, scaling, heat-kernel monotonicity, 2D Catalan identity, shape table, grid minimum, needle/pancake asymptotics; 2 isotropic/anisotropic sector tables, ordering flip, anisotropic crossings, budget inequality; 3 twist dictionary/Walsh identities and \(r_{\min}\). All assertions are numerically bracketed; exact rational/interval certification of the isotropic constants remains in report (`tables/constants.csv`), and our independent values match it to \(\le10^{-11}\).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
