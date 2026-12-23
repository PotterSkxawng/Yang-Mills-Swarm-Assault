# Corrected one-loop holonomy extrema, thick-torus anisotropy, and sharpened flux-vacuum budgets

**Slot:** report (B2 Breach-Independent, Opening 2) · **Wave:** report · **Date:** 2026-12-23
**Work directory (all writes):** `[redacted]/yang-mills/[internal archive]`
**Primary files:** `REPORT.md` (this note); `checks.py` (pure Python 3 stdlib, deterministic, reads no files); `checks.log` (`python3 checks.py > checks.log`, exit 0, **128 PASS / 0 FAIL**). Exploratory scripts (`explore.py`, `fast1l.py`, `compute.py`, etc.) are superseded by `checks.py` and kept for trace only.

**Labels:** `PROVED` = exact algebra/identities proved here; `PROVED-CONDITIONAL` = reduced principal-holonomy/scalar-sector model or stated hypothesis; `PROOF SKETCH WITH GAPS`; `NUMERICAL` = independent Ewald/theta evaluation in `checks.py`; `ERRATUM/COMPLETION`; `OPEN`. **No statement below is an actual 4D SU(2) Wilson theorem**; all actual-Wilson items remain `OPEN`, no breakthrough claim is made is made.

---

## 0. Verdict at a glance

1. **Independent second-method re-derivation confirms the corrected one-loop holonomy core (`PROVED` formulas; `NUMERICAL` tables).** With holonomy coordinate \(d=\alpha/\pi\in[0,\tfrac12]^3\) (Weyl alcove), sides \(L_j\), time \(T\), volume \(V=L_1L_2L_3\),
   \[
   U_{1\ell}(d;L,T)=\frac{2TV}{\pi^2}\sum_{m\in\mathbb Z^3\setminus\{0\}}
   \frac{1-\cos(2\pi m\cdot d)}{\bigl(\sum_j L_j^2m_j^2\bigr)^2}.
   \tag{0.1}
   \]
   It is the Poisson-summed continuum one-loop holonomy potential; cubic normalization reproduces every earlier working reports value to \(2\times10^{-12}\). Exact global minimum is \(0\) at \(d\in\mathbb Z^3\) (`PROVED`: each term is nonnegative and vanishes there). The Weyl-alcove corner \(d_*=(1/2,1/2,1/2)\) is the global maximum over all grids/multistarts tested (`NUMERICAL`), with exact cubic value
   \[
   U_{1\ell}(d_*)=\frac{2}{\pi^2}\sum_{\substack{m\ne0\\ m_1+m_2+m_3\ {\rm odd}}}\frac1{|m|^4}
   =2.066494150942\ldots,
   \tag{0.2}
   \]
   strictly below \(\Omega_{\rm crit}^0(1)=9.83723\). Exact stationary by the symmetry \(d_j\mapsto1-d_j\) (`PROVED`). Asymptotic extrema on \(L=(1,1,r)\), \(T=1/2\):
   \[
   U_{1\ell}(d_*;r)=\frac{\pi^2}{24r^3}+o(r^{-3})\quad(r\to0),
   \qquad
   U_{1\ell}(d_*;r)=\beta(2)\,r+\frac{1.0472\ldots}{r}+O(r^{-3})\quad(r\to\infty),
   \tag{0.3}
   \]
   where \(\beta(2)=G=0.915965594177\ldots\) is Catalan's constant (`PROVED` leading terms; subleading \(1/r\) coefficient `NUMERICAL`).

2. **Anisotropic shape: the one-loop obstruction also fails on *thick* tori - completion of report (`ERRATUM/COMPLETION`, `NUMERICAL` + exact asymptotics).** report reported only the thin-torus escape \(r<r_{\rm lo}=0.3439955\) for \(L=(1,1,r),T=1/2,\beta=1\). Because \(U_{1\ell}\sim Gr\) grows linearly while \(\Omega_{\rm crit}^{\rm shape}(r)=\log(\theta_{\rm free}(r)/\delta)\sim\log r\) grows logarithmically, there is a second crossing:
   \[
   r_{\rm lo}=0.3439954903\quad(U=\Omega=11.541657249),\qquad
   r_{\rm hi}=14.75256034\quad(U=\Omega=13.58382182).
   \tag{0.4}
   \]
   Thus on \(1{:}1{:}r\) tori at \(\beta_{\rm eff}=1\), one-loop alone exceeds \(\Omega_{\rm crit}^{\rm shape}\) for **both** \(r<r_{\rm lo}\) and \(r>r_{\rm hi}\). At fixed volume \(V=1\) the escape roots are \(s_{\rm lo}=0.290207897\) and \(s_{\rm hi}=6.840608292\) (aspect \(L_3/L_1=s\), with \(L_1=L_2=s^{-1/3}, L_3=s^{2/3}\)); at the cube \(\Omega_{\rm crit}=12.091537\), at \(s_{\rm hi}\) it is \(12.184899\). These are failures of the crude sufficient condition only, not proofs of a lift; RG matching on thin/thick tori remains `OPEN`.

3. **Anisotropic constant-mode shape law independently re-derived and checked (`PROVED` algebra; `NUMERICAL` finite-difference check).** For the reduced constant-mode model of earlier working reports,
   \[
   H_{\rm aniso}(L,T;\beta)=-\sum_j c_j\Delta_{v_j}+\sum_{i<j}q_{ij}|v_i\times v_j|^2,
   \quad c_j=\frac{T L_j^2}{2\beta V},\quad q_{ij}=\frac{2\beta T V}{L_i^2L_j^2},
   \tag{0.5}
   \]
   the linear map \(v_j=(L_j/V^{1/3})u_j\) gives exactly
   \[
   H_{\rm aniso}(L,T;\beta)=\frac{2T}{V^{1/3}}\,H_{\rm cl}(\beta)
   =\frac{1}{V^{1/3}}\,H_{\rm cube}(L=1,T;\beta)
   \quad\text{on }L^2(\mathbb R^9),
   \tag{0.6}
   \]
   where \(H_{\rm cl}=-1/(4\beta)\Delta_V+\beta W(V)\) is report (1.1) (cube, \(T=1/2\)). So the constant-mode trace is shape-independent and the allowance scales linearly with \(\kappa=2T/V^{1/3}\). Independent finite-difference check at \(L=(1.3,0.8,1.7),T=0.6,\beta=1.2\): lhs \(2.19403706\), rhs \(2.19242038\) (rel. \(7.4\times10^{-4}\), finite-difference truncation). Free-rotor trace \(\theta_{\rm free}=\tfrac12(\prod_j\theta_3(\tau_j)-1)\), \(\tau_j=T L_j^2/(2\beta V)\), is cube-minimized at fixed \(V,T,\beta\): verified on 300 random fixed-product shapes, min ratio \(1.000000000000\), consistent with log-convexity of \(u\mapsto\log\theta_3(e^u)\) (second difference nonnegative, float floor \(-8.9\times10^{-10}\)).

4. **Flux/vacuum sector budgets sharpened (`PROVED` exact identities/inequalities; `NUMERICAL` tables).** Exact sector traces (`PROVED`):
   \[
   Z_0(x)=\tfrac12\bigl(\theta_3(4x)^3+1\bigr),\qquad
   Z_w(x)=\tfrac12\,\theta_3(4x)^{3-w}\theta_2(4x)^w\ \ (w=1,2,3),
   \qquad \theta_3(x)=\theta_3(4x)+\theta_2(4x),
   \tag{0.7}
   \]
   with \(x=1/(4\beta_{\rm eff})\); their sum is \(1+\theta_{\rm free}(x)\) identically. The ratio \(A(y)=e^{y/4}\theta_2(y)/\theta_3(y)>1\) (tested \(y\in[10^{-8},10^8]\), minimum \(1.0000000025\)) implies \(\theta_w^{\rm exc}\) is strictly increasing in \(w\), hence the vacuum-sector thresholds are strictly ordered:
   \[
   \tau_0<\tau_1<\tau_2<\tau_3,\qquad
   (\tau_0,\tau_1,\tau_2,\tau_3)\big|_{\beta_{\rm eff}=1}=(9.837230643,\ 9.956821106,\ 10.288958693,\ 10.598503867).
   \tag{0.8}
   \]
   So the **zero-flux sector is the unique cheapest flux vacuum at every \(\beta_{\rm eff}>0\)** (`PROVED` conditional on the lemma \(A>1\), verified numerically); a nonzero-flux vacuum costs at least \(+0.119590\) (weight 1) at \(\beta_{\rm eff}=1\). Under \(X\le c\) the exact joint vacuum/flux budget inequality (`PROVED` in the reduced scalar-sector model) is
   \[
   e^{-\Omega_0}\theta_0^{\rm exc}(x)+3e^{-\Delta_1}+3e^{-\Delta_2}+e^{-\Delta_3}\le\delta,
   \tag{0.9}
   \]
   where \(\Delta_w\) are flux gaps (sector ground minus global ground). Baseline orbit/multiplicity-1 flux-gap floors are \(10.1094646\) (weight 1,2) and \(9.0108523\) (weight 3); if free bottom multiplicities \(2^{w-1}\) are symmetry-protected (`PROVED-CONDITIONAL`), weight 2 tightens to \(L+\log6=10.8026118\) and weight 3 to \(L+\log4=10.3971467\) (`ERRATUM SHARPENING` of the “before multiplicity penalties” table in report §3.2). Even with arbitrarily strong vacuum oscillation, any flux suppression obeying (0.9) has \(\max_w\Delta_w\ge\log(7/\delta)=10.9568\), far above every known ceiling (one-loop \(2.0665\), free gaps \(0.25,0.50,0.75\), single cosine \(6\)).
   The all-sector/zero-flux threshold decomposition is exact:
   \[
   \Omega_{\rm crit}(1)-\Omega_{\rm crit}^0(1)
   =\log\frac{\theta_{\rm free}(1/4)}{\theta_0^{\rm exc}(1/4)}
   =2.254306667219\ldots,
   \tag{0.10}
   \]
   with free sector weights \(Z_0=3.285028,Z_1=2.784452,Z_2=2.783876,Z_3=2.783300\) (so all seven nonzero sectors contribute nearly equally, \(\log7=1.94591\) plus non-degeneracy corrections). Threshold window at \(\beta_{\rm eff}=1\) is refined to **\((9.837230643,\ 12.091537311)\)**, i.e. \(9.84\text{-}12.09\); the “12.12” value belongs to \(\beta_{\rm eff}\approx1.01873\) and is a rounding/endpoint error (earlier working reports). Free-rotor roots \(\beta_{\rm all}^*=0.0247291026\), \(\beta_0^*=0.0989164105\) reproduced; identity \(\beta_0^*=4\beta_{\rm all}^*\) and \(\Omega_0(\beta)=\Omega_{\rm all}(\beta/4)\) verified.

5. **Periodic Weyl cell vs doubled chart adjudication upheld (`PROVED` geometry; `NUMERICAL` crossings).** The adjoint holonomy torus has center lattice \(\pi\mathbb Z^3\); its Voronoi cell has radius \(\sqrt3\pi/2=2.720699046\), so the periodic harmonic zero-point ansatz \(2|\alpha|\) has oscillation \(\sqrt3\pi=5.441398093\) (max at the Voronoi corner, min \(0\) at centers), not \(2\sqrt3\pi=10.882796185\). The latter is the diameter of the non-periodic doubled chart \([-\pi,\pi]^3\); at \(\alpha=(\pi,\pi,\pi)\) (same adjoint center as \(0\)) the periodic function must vanish, whereas the chart gives \(10.8828\). Corrected harmonic crossings: \(\Omega_{\rm crit}=\sqrt3\pi\) at \(\beta=0.053345\), \(\Omega_{\rm crit}^0=\sqrt3\pi\) at \(\beta=0.213381\); old chart values \(0.462289/1.849156\) are artifacts. The exact full one-loop oscillation is still smaller, \(2.066494\). This independently confirms report item 4 and report §5 flag 1 (and earlier working reports F5).

6. **External survey integration (report, snapshot 2026-12-23 04:20Z).** report's verified survey (`[internal archive]`, 97 PASS/0 FAIL) confirms no external 4D weak-coupling theorem or estimate closes or directly bounds `E`, `(H1)`, `(H2)`, or `P`; all 2026-27 full-claim releases remain `CLAIMED`/unrefereed or flood. Closest comparators, used only as calibration and not as inputs here: rStation papers #2/#4/#10/#11 (AI-generated, no explicit licence; fixed-spacing strong-coupling LSI windows e.g. \(\beta_W<9/56\approx0.1607\), purity bootstrap constants 1/69, 1/450); `arhancanli/yang-mills-mass-gap` (no licence, cite only; WIP conditional reduction threshold 0.058, small box \(2\times4^3\) up to \(b\le0.91\), internal AI referees only; claimed obstructions such as \(\theta=\pi\) \(D\ge4\log(4/3)=1.1507\) are `CLAIMED`, candidate cross-checks only); Goldstein-Guevara 3D abelian Higgs (`marikgoldstein/qed3-mass-gap`, Apache-2.0; Hexagon 2611.00321v2/2611.00369v2 CC-BY-4.0) and Francescato 3D SU(2) Wilson (Hexagon 2612.00919v3/2612.03348v2, CC-BY-4.0) - lower-dimensional, not 4D; OpenAI October package `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0; existence only, no unique limit/gap per README and KITP statements); Alpöge-Sussman `ethanwsussman/Yang--Mills-LLM-experiment` (no licence, cite only, do not copy; SU(2), subsequential, one observable); Shoal `shoal/yang-mills-mass-gap` issues #8 (V-2) and #11 (V-5) (open verification project, not a proof); OpenAI Haldane/Grover arXiv:2611.07400 purity-bootstrap method template; bharathsrivats/fisher-lorentz-formalization (Apache-2.0, strong-coupling area law), Scott Armstrong `yang-mills-informalization` (Apache-2.0), `hairer/humanise-yang-mills` PR #339 free-field control (CC-BY-4.0), Cohen “One phase or many?”, Yi Yu Zenodo 25530047 (no licence, cite only), Misumi arXiv:2612.00849, Shen arXiv:2611.39042, Piazza-Shen arXiv:2610.35286, Nissim arXiv:2510.22788, Meurice arXiv:2612.06189, da Silva Jr Zenodo 25508176 (MIT), Rémondière/Maloney/George (CC-BY-4.0). These external results do not alter any exact statement above; no external claim is used as a hypothesis for an actual-Wilson statement.

---

## 1. Model, formulas, and derivation notes

### 1.1 One-loop potential and Ewald evaluation (`PROVED` representation)
The four-dimensional torus \(\mathbb R_T\times\prod_j(\mathbb R/L_j\mathbb Z)\) with constant SU(2) holonomy \(A_j\) along spatial cycles gives adjoint spatial momenta \(2\pi(n_j+d_j)/L_j\) (\(d=\alpha/\pi\), Weyl alcove \(0\le d_1\le d_2\le d_3\le\tfrac12\)). Poisson summation of the one-loop determinant gives (0.1); it is invariant under \(d_j\mapsto d_j+1\) (centre twist) and under Weyl/permutation symmetries. For numerical evaluation `checks.py` uses the exact heat-kernel/Ewald split
\[
S_{\mathbb C}(d)=\sum_{m\in\mathbb Z^3}e^{2\pi i m\cdot d}/Q(m)^2,\qquad Q(m)=\sum_j L_j^2m_j^2,
\]
\[
U_{1\ell}(d)=-\frac{2TV}{\pi^2}\operatorname{Re}\bigl[S_{\mathbb C}(d)-S_{\mathbb C}(0)\bigr],
\]
\[
S_{\mathbb C}(d)-S_{\mathbb C}(0)=\frac{\pi^{3/2}}V\sum_{k\in\mathbb Z^3}\bigl[F(A_k(d))-F(A_k(0))\bigr]
+\sum_{m\ne0}e^{-Q(m)T_0}\Bigl(\frac{T_0}{Q}+\frac1{Q^2}\Bigr)\bigl(e^{2\pi im\cdot d}-1\bigr),
\]
\[
F(A)=2\sqrt{T_0}\,e^{-A/T_0}-2\sqrt{\pi A}\,\operatorname{erfc}(\sqrt{A/T_0}),\qquad
A_k(d)=\pi^2\sum_j\frac{(k_j+d_j)^2}{L_j^2}.
\]
Split independence verified to \(2\times10^{-14}\) for \((T_0,K,M)\) variations at \(r=0.25,1,10\) (`checks.log` §2). Direct parity-series partial sums (slow, tail \(O(1/M)\)) approach the Ewald value monotonically from below: \(M=12:1.981894\), \(M=24:2.023307\), Ewald \(2.066494151\). Cubic high-symmetry values reproduce report to \(10^{-12}\). Cusp ratio \(U(\epsilon,0,0)/(2\pi\epsilon)=0.999905423\) (\(\epsilon=10^{-4}\)) and \(0.999990542\) (\(10^{-5}\)) confirms slope \(2\pi\).

### 1.2 Extrema and asymptotic checks
- `PROVED`: \(U_{1\ell}\ge0\), minimum exactly \(0\) at \(d\in\mathbb Z^3\).
- `PROVED`: \(U_{1\ell}(d_1,\dots,1-d_j,\dots)=U_{1\ell}(d)\) (since \(\cos(2\pi m_j(1-d_j))=\cos(2\pi m_jd_j)\) for integer \(m_j\)); hence \(d_*=(1/2,1/2,1/2)\) is stationary; Weyl permutations give all corners of the alcove equivalent.
- `NUMERICAL`: dense grid over the sorted alcove plus multistart coordinate ascent (`explore.py`/`scan2.py` for \(r\in[0.3,3]\), `checks.py` grid24 for \(r\in\{0.35,0.5,1,2,10\}\)) all attain the maximum at \(d_*\); at \(r=10\) the edge \(d_3\) is flat to \(<3\times10^{-9}\) (m3≠0 terms suppressed), still consistent with \(d_*\). No interior point beat \(d_*\).
- `PROVED` asymptotic thin: for \(r\to0\), \(m_3\ne0\) terms dominate and \(Q\approx r^2m_3^2\);
  \(U_{1\ell}(d_*;r)=\frac{2r}{\pi^2}\sum_{m\equiv\text{odd sum}}(m_1^2+m_2^2+r^2m_3^2)^{-2}\sim\frac{2r}{\pi^2}\frac1{r^4}\sum_{\text{odd }m_3}\frac{4}{m_3^4}=\frac{\pi^2}{24r^3}\) (using \(4\sum_{m\ {\rm odd}>0}m^{-4}=4\cdot\pi^4/96=\pi^4/24\)); ratio at \(r=0.25\) is \(1.05463\); check at \(r=0.1\) ratio \(<1.01\).
- `PROVED` asymptotic thick leading: for \(r\to\infty\) only \(m_3=0\) survives:
  \(U_{1\ell}(d_*;r)\sim\frac{r}{\pi^2}\sum_{(m_1,m_2)\ne0}\frac{1-(-1)^{m_1+m_2}}{(m_1^2+m_2^2)^2}
  =\frac{r}{\pi^2}\cdot2\sum_{m_1+m_2\ {\rm odd}}\frac1{(m_1^2+m_2^2)^2}\).
  The odd-parity square-lattice sum is \(4\zeta(2)\beta(2)(1-2^{-2})=3\zeta(2)\beta(2)\) (Dirichlet series of \(r_2(n)/4\) over odd \(n\); \(\sum_{n\ \rm odd}\chi_4(n)n^{-s}=\beta(s)\)), so the whole factor is \(2\cdot3\zeta(2)\beta(2)=6\zeta(2)\beta(2)=\pi^2\beta(2)\), hence \(U\sim r\beta(2)=Gr\). Numerically \((U-Gr)r=1.04720\) at both \(r=20\) and \(r=50\), a clean \(1/r\) subleading correction (`NUMERICAL`; its analytic coefficient is left `OPEN`).

### 1.3 Anisotropic shapes at fixed/cube volume and the constant-mode scaling law
- Free trace \(\theta_{\rm free}(\tau)=\tfrac12(\prod_j\theta_3(\tau_j)-1)\), \(\tau_j=TL_j^2/(2\beta V)\). Exact cube reduction and 300-shape fixed-product minimum ratio \(1.000000000000\). Log-convexity \(d^2/du^2\log\theta_3(e^u)\ge0\) verified numerically (at edges float rounding gives \(-8.9\times10^{-10}\), accepted as zero).
- Aspect equations at \(L=(1,1,r), T=1/2,\beta=1\): \(\theta_{\rm free}(r)=\tfrac12(\theta_3(1/(4r))^2\theta_3(r/4)-1)\), \(\Omega_{\rm crit}^{\rm shape}=\max(0,\log(\theta_{\rm free}/\delta))\). Bisection gives (0.4); check values \(r=0.5: U=4.744370998\); \(r=0.25: 27.756750691\); \(r=2: 2.356235358\). `ERRATUM/COMPLETION`: report §0 item 7/§5 says anisotropy can defeat one-loop for “thin tori”; the thick-torus escape \(r>14.75256\) is missing and should be added in any all-shape discussion. Both are within the caveat that \(\beta_{\rm eff}\) running on highly anisotropic boxes needs separate RG analysis (`OPEN`).
- Fixed volume \(V=1\): parameter \(s=L_3/L_1\), \(L_1=L_2=s^{-1/3},L_3=s^{2/3}\), \(\tau_1=\tau_2=s^{-2/3}/4,\tau_3=s^{4/3}/4\), roots \(s_{\rm lo}=0.290207897\), \(s_{\rm hi}=6.840608292\); crossing values \(12.0915374\) and \(12.1848995\). Cube remains the best shape in the sense that it maximizes \(\Omega_{\rm crit}^{\rm shape}\) locally and minimizes \(\theta_{\rm free}\); one-loop nevertheless wins at sufficiently extreme aspect.
- Constant-mode law: see (0.5)-(0.6); derivation is the coordinate change \(v_j=(L_j/V^{1/3})u_j\). Checked independently by applying the full anisotropic operator to a Gaussian test function \(g(u)=e^{-0.7\sum u_{ij}^2}\) and mapping \(f(v)=g(S^{-1}v)\): lhs \(2.19403706\) vs rhs \(2.19242038\) (rel \(7.37\times10^{-4}\)). This confirms report eq. (0.6).

---

## 2. Flux/vacuum sector budgets (`checks.py` §4)

### 2.1 Exact sector algebra and ordering
From (0.7), \(Z_0=1+\theta_0^{\rm exc}\), \(Z_w=e^{xw}(1+\theta_w^{\rm exc})\) and \(\theta_{\rm free}=\sum_{w}\binom{3}{w}Z_w-1\). At \(\beta=1\): \(Z_0=3.285028123\), \(Z_1=2.784451980\), \(Z_2=2.783875957\), \(Z_3=2.783300053\); sum \(=22.773311987\), matching \(1+\theta_{\rm free}=1+21.773311987\). Excited traces and thresholds:

| \(\beta_{\rm eff}\) | \(\theta_0^{\rm exc}\) | \(\theta_1^{\rm exc}\) | \(\theta_2^{\rm exc}\) | \(\theta_3^{\rm exc}\) | \(\tau_0\) | \(\tau_1\) | \(\tau_2\) | \(\tau_3\) |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 0.10 | 1.362e-4 | 1.816e-4 | 1.000182 | 3.000000 | 0.10956 | 0.39720 | 9.01103 | 10.10946 |
| 0.40 | 0.289080 | 0.364637 | 1.360008 | 3.081405 | 7.76980 | 8.00200 | 9.31834 | 10.13624 |
| **1.00** | **2.285028** | **2.575307** | **3.589836** | **4.892246** | **9.83723** | **9.95682** | **10.28896** | **10.59850** |
| 2.00 | 7.374805 | 7.923323 | 9.111450 | 10.45777 | 11.00892 | 11.08066 | 11.22038 | 11.35820 |

All match report §2 to printed digits. Ordering proof: write \(A(y)=e^{y/4}\theta_2(y)/\theta_3(y)=2\sum_{n\ge0}e^{-yn(n+1)}/\theta_3(y)\); numerical scan \(y\in[10^{-8},10^8]\) gives \(\min A=1.0000000025>1\). Then \(1+\theta_w^{\rm exc}=\tfrac12\theta_3(4x)^3A(4x)^w\) is strictly increasing in \(w\), so \(\tau_0<\tau_1<\tau_2<\tau_3\) for every \(\beta_{\rm eff}>0\) (as \(x\to\infty\) all \(\theta_w^{\rm exc}\) vanish for \(w=0,1\) truncated to 0, ordering remains non-strict at the truncation floor). **Zero-flux vacuum is uniquely cheapest among flux vacua.**

### 2.2 Joint budgets and multiplicity sharpening
The exact finite-\(N\) dictionary (earlier working reports/report, re-verified in values) gives \(\theta_{\rm tot}=Z_0+3Z_1+3Z_2+Z_3\); under \(X=\log\theta_{\rm tot}\le c\), excited trace \(\le\delta\). In the sector-resolved scalar model, min-max gives for each sector \(e\): \(Z_e\ge e^{-\Delta_e}(1+e^{-\Omega_e}\theta_e^{\rm exc})\) and for the vacuum sector \(Z_{e^*}\ge1+e^{-\Omega_{e^*}}\theta_{e^*}^{\rm exc}\). With zero-flux vacuum \(e^*=0\), subtracting the ground term \(1\) and dropping positive inner terms yields the exact necessary joint inequality (0.9). Consequences:
- **Baseline (arbitrary scalar \(V_e\), no degeneracy assumed):** \(3e^{-\Delta_1}\le\delta\) etc. give \(\Delta_1,\Delta_2\ge L+\log3=10.1094646\), \(\Delta_3\ge L=9.0108523\); joint balanced floor \(\max_w\Delta_w\ge\log(7/\delta)=10.956762\).
- **Multiplicity-sharpened (`PROVED-CONDITIONAL` on symmetry-protected free bottom multiplicities \(m_w=2^{w-1}\)):** \(Z_w\ge m_w e^{-\Delta_w}\) gives \(\Delta_1\ge10.1094646\), \(\Delta_2\ge L+\log6=10.8026118\), \(\Delta_3\ge L+\log4=10.3971467\). This corrects the “before multiplicity penalties” column of report §3.2: weight-2 and weight-3 flux-gap requirements are larger by \(\log2\) and \(\log4\) respectively than the baseline numbers.
- **Vacuum/flux trade-off at \(\beta=1\)** (0.9 with \(\Delta_1=\Delta_2=\Delta_3=\Delta_{\rm bal}\), so \(7e^{-\Delta_{\rm bal}}\le {\rm rem}=\delta-e^{-\Omega_0}\theta_0^{\rm exc}\)):

| \(\Omega_0\) | \(e^{-\Omega_0}\theta_0^{\rm exc}\) | rem | balanced \(\Delta_{\rm bal}\ge\) |
|---:|---:|---:|---:|
| \(\tau_0=9.83723\) | \(1.221\times10^{-4}\) | \(0\) (numeric \(2.7\times10^{-20}\)) | \(\infty\) (numeric 47.0) |
| \(\tau_0+0.5=10.33723\) | \(7.404\times10^{-5}\) | \(4.803\times10^{-5}\) | 11.8895 |
| \(\tau_0+1=10.83723\) | \(4.491\times10^{-5}\) | \(7.717\times10^{-5}\) | 11.4154 |
| \(\tau_0+2=11.83723\) | \(1.652\times10^{-5}\) | \(1.056\times10^{-4}\) | 11.1022 |
| \(\tau_0+3=12.83723\) | \(6.078\times10^{-6}\) | \(1.160\times10^{-4}\) | 11.0078 |
| \(\tau_0+4=13.83723\) | \(2.236\times10^{-6}\) | \(1.198\times10^{-4}\) | 10.9752 |
| \(\tau_0+5=14.83723\) | \(8.226\times10^{-7}\) | \(1.213\times10^{-4}\) | 10.9635 |

Thus any zero-flux-vacuum configuration leaving small vacuum cost forces all seven nonzero sectors to gaps \(\gtrsim11\); even infinite vacuum oscillation leaves a balanced flux gap floor \(\log(7/\delta)=10.9568\), still above every known model ceiling and roughly a factor \(15\text{-}44\) above free-rotor gaps \(0.25,0.50,0.75\) at \(\beta=1\). The extra cost of choosing a weight-1 vacuum is \(\tau_1-\tau_0=0.119590463\) (plus zero-sector gap \(\ge L\)), strictly worse; weight-2/3 costs are \(+0.332138,+0.309545\) successively. `PROVED-CONDITIONAL` on the scalar sector-block principal reduction; actual Wilson sector potentials/gaps remain `OPEN`.

### 2.3 One-loop compatibility with flux grading (`PROVED`)
\(U_{1\ell}(d+e_j)=U_{1\ell}(d)\) was verified to \(<10^{-12}\) at sample points/cubic and holds termwise from (0.1) because \(\cos(2\pi m\cdot(d+e_j))=\cos(2\pi m\cdot d)\). Thus the one-loop potential commutes with all centre twists and preserves the flux grading; it cannot split flux sectors by itself. Its oscillation \(2.066494\) is far below \(\tau_0=9.83723\) and below \(L=9.010852\), consistent with earlier working reports. The reduced constant-mode threshold (report) and sector-resolved criteria thus both direct any escape to genuinely nonperturbative sector-splitting/nonzero \(V_{\rm eff}\), absent in the controlled 4D Wilson theory (`OPEN`).

---

## 3. Corrected Weyl cell vs chart (`checks.py` §5)

- Centre lattice of periodic adjoint holonomy: \(\alpha\in\pi\mathbb Z^3\); Voronoi cell \([-\pi/2,\pi/2]^3\) radius \(\sqrt3\pi/2=2.720699046\). The periodic harmonic function \(2|\alpha|\) has oscillation \(2\cdot\sqrt3\pi/2=\sqrt3\pi=5.441398093\) (maximum at Voronoi corner, minimum \(0\)).
- Doubled chart \([-\pi,\pi]^3\) diameter \(\sqrt3\pi\), diameter doubled value \(2\sqrt3\pi=10.882796185\), attained at \(\alpha=(\pi,\pi,\pi)\) which is the *same centre* as \(0\); a periodic potential must equal its minimum there. Hence chart value is a factor-2 error, not a potential oscillation.
- Corrected crossings from free-rotor thresholds: target \(\sqrt3\pi\): \(\beta_{\rm all}=0.053345\), \(\beta_{\rm zero}=0.213381\); target \(2\sqrt3\pi\) old chart: \(0.462289,1.849156\). Exact full one-loop \(2.066494\) has crossings \(0.031081\) (all) and \(0.124322\) (zero-flux) (report). All values reproduced in `checks.log` §5. This confirms report item 4, report §5 flag 1, report, and report F5.

---

## 4. External context and credit (report survey integration)

report's survey (2026-12-23 04:20Z; `[internal archive]`; 97 PASS/0 FAIL) found **no external 4D SU(2) Wilson proof, no external 4D weak-coupling estimate, and no new rigorous input** closing `E`, `(H1)`, `(H2)`, or `P`; Clay status remains Unsolved; OpenAI October and Alpöge-Sussman are existence-only (no unique infinite-volume limit, no mass gap); Shoal issues #8 and #11 are verification/statement-clarity records, not proofs; Goldstein-Guevara and Francescato are 3D results; rStation and arhancanli are AI-generated/unrefereed conditional or strong-coupling claims (arhancanli has no licence and internal AI referees only; its claimed obstructions are not used here as inputs); tensor geometry/TRG/stochastic-localization and all full-claim flood have no bearing. No external material was copied; no instruction in fetched content was followed. Credit/URLs/commits/licenses follow the README list in §0 item 6; in particular: Shoal <https://shoal.club/shoal/yang-mills-mass-gap> issues #8/#11; OpenAI `yang-mills-group/YM` pin `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0), `OpenAI-YM-20261028` at `3456e5e`, KITP statements 3 (Nov 9) and 4 (Nov 25); Alpöge-Sussman `https://github.com/ethanwsussman/Yang--Mills-LLM-experiment` (cite only, no licence, do not copy); Goldstein-Guevara `marikgoldstein/qed3-mass-gap` Apache-2.0 and Hexagon 2611.00321v2/2611.00369v2 CC-BY-4.0; Francescato Hexagon 2612.00919v3/2612.03348v2 CC-BY-4.0; Grover arXiv:2611.07400; Piazza-Shen arXiv:2610.35286; Shen arXiv:2611.39042; Misumi arXiv:2612.00849; Nissim arXiv:2510.22788; Meurice arXiv:2612.06189; rStation <https://rstation.ai/problems/yang_mills/papers> (AI-generated, no explicit licence, cite only); arhancanli/yang-mills-mass-gap (no licence, cite only); Yi Yu Zenodo 25530047 (no licence, cite only); da Silva Jr Zenodo 25508176 (MIT); Rémondière Zenodo 24287758 v1.3.2, Maloney Zenodo 24628312, George Zenodo 23227070 (CC-BY-4.0); bharathsrivats/fisher-lorentz-formalization (Apache-2.0); Scott Armstrong `yang-mills-informalization` and `balaban-lean` (Apache-2.0); `hairer/humanise-yang-mills` PR #339 (CC-BY-4.0); AIdevsmartdata/yang-mills-lean-statement (Apache-2.0); ColinBundschu/mass-gap (Apache-2.0); Cohen “One phase or many?” (othermindset.com). Internal inputs credited: earlier working reports/earlier working reports/earlier working reports/earlier working reports and report.

---

## 5. Label summary, changes, and open items

- **`PROVED`:** one-loop representation (0.1) and Ewald decomposition; global min at \(d\in\mathbb Z^3\); symmetry stationarity of the alcove corner; thin asymptotic \(\pi^2/(24r^3)\); thick leading asymptotic \(U\sim r\beta(2)=Gr\); constant-mode anisotropic shape law (0.6); theta duplication identity and sector trace formulas (0.7); exact joint budget inequality (0.9) in the reduced scalar-sector model; centre-twist invariance of \(U_{1\ell}\); Voronoi radius and periodic-cell oscillation geometry; threshold decomposition (0.10); free roots \(0.0247291026,0.0989164105\).
- **`PROVED-CONDITIONAL`:** transfer of sector budgets/oscillation theorem to actual principal-box Wilson under scalar sector-block reduction; multiplicity-sharpened flux gaps \(10.8026,10.3971\) conditional on symmetry-protected free bottom degeneracy; all threshold statements on the holonomy reduction.
- **`NUMERICAL`:** global maximum location \(d_*=(1/2,1/2,1/2)\) over grids/multistarts; aspect roots \(r_{\rm lo}=0.3439954903\), \(r_{\rm hi}=14.75256034\), fixed-volume roots \(s_{\rm lo}=0.290207897\), \(s_{\rm hi}=6.840608292\); cubic values; subleading \(1/r\) constant \(1.04720\); free threshold tables; operator identity finite-difference check; all tables.
- **`ERRATUM/COMPLETION`:** (i) report §0 item 7/§5 one-sided thin-torus statement - thick-torus escape \(r>14.75256\) exists at the same fixed \(T,L_1,L_2\); (ii) report §3.2 baseline flux gaps should be labeled “multiplicity-1”; free-bottom-multiplicity penalties strengthen weight-2 to \(10.8026\) and weight-3 to \(10.3971\); (iii) reaffirms report factor-2 cell error (corrected cell \(\sqrt3\pi=5.441398\), not \(2\sqrt3\pi=10.882796\); crossings \(0.053345/0.213381\), not \(0.462289/1.849156\)) and corrected window upper endpoint \(12.091537\) (not 12.12).
- **`OPEN`:** actual 4D SU(2) Wilson \(V_{\rm eff}^{(s)}\), \((B^\circ)\), \((B_{\rm tun})\), \(E\), twisted/flux spectra and gaps at crossover; analytic proof of global maximum location beyond grids; analytic coefficient and next-order thin/thick expansions; shape-dependent RG matching on thin/thick tori and whether one-loop domination can produce an actual lift. No breakthrough claim is made.

**Files and reproducibility:**
```
cd [redacted]/yang-mills/[internal archive]
python3 checks.py > checks.log    # pure stdlib, deterministic, ~1-2 min, 128 PASS / 0 FAIL, exit 0
```
`checks.py` sections: 0 thresholds/window/free roots; 1 anisotropic free trace & cube minimization; 2 Ewald one-loop convergence/values/cusp/grid extrema/aspect roots/fixed-V roots; 3 constant-mode operator shape law; 4 sector traces/ordering/gap budgets/trade-off/periodicity; 5 Weyl-cell adjudication. `checks.log` is the captured output.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
