# report - Opening 8 (R4): Adaptive certified character truncation (B1 Breach-Direct)

**Slot:** report · **Role:** B1 Breach-Direct · **Wave:** report · **Date:** 2026-12-23

---

## 0. Verdict at a glance

1. **Linear positivity law rigorized (`PROVED` asymptotic theorem; `CERTIFIED` finite thresholds).** For the hard SU(2) single-plaquette character truncation
   \[
   q_N(\theta;\beta)=\sum_{n=0}^N (n+1)r_n(\beta)\chi_n(\theta),\qquad
   r_n=\frac{I_{n+1}(\beta)}{I_1(\beta)},\quad
   \chi_n(\theta)=\frac{\sin((n+1)\theta)}{\sin\theta},\quad
   \int\chi_m\chi_n\,dg=\delta_{mn},
   \]
   with \(N_{\rm pos}(\beta)=\min\{N\ge1:\ q_N\ge0\ \forall\theta\}\), we prove
   \[
   \boxed{\ N_{\rm pos}(\beta)=\alpha_*\beta+c_*\log\beta+O(1)\ =\ N_{\rm tail}(\beta)+O(1),\qquad
   c_*=\frac{1}{2\,\mathrm{arsinh}(\alpha_*)}=0.323959114514801\ldots\ }
   \]
   where \(\alpha_*=2.2334230637464415951699481613006358899614\ldots\) is the unique positive root of
   \(g(\alpha)=\sqrt{1+\alpha^2}-\alpha\,\mathrm{arsinh}\,\alpha=-1\), and \(N_{\rm tail}(\beta)=\min\{N:\delta_N(\beta)<1\}\) for the relative \(L^\infty\) tail \(\delta_N=e^\beta\sum_{n>N}(n+1)^2c_n\). In particular \(N_{\rm pos}(\beta)/\beta\to\alpha_*\) and \(N_{\rm tail}-N_{\rm pos}=O(1)\). The proof chain (§2) is: continued-fraction ratio bound (B1) + Debye-Laplace Bessel asymptotics via the strictly concave Poisson-integral exponent (B2) + explicit tail majorant \(\delta_N^{(1)}\) (B3, upper bound) + explicit parity-dependent negative-dip witness at \(\theta=\pi-c\pi/(N+1)\), \(c\in\{1/2,3/2\}\) (B5, lower bound).
2. **Additive truncation Lemma T proved (`PROVED`).** For probability densities \(q,q_N\) on a probability space with \(q\ge q_{\min}>0\), \(\rho=q_N-q\) and any bounded \(f\),
   \[
   |E_{q_N}(f)-E_q(f)|\le 2\|f\|_\infty\,q_{\min}^{-1/2}\,\sqrt{E_q(f)}\;\|\rho\|_{L^2(dg)},
   \qquad E_q(f)=\inf_{g\ \sigma\text{-meas}}E_q[(f-g)^2],
   \]
   and for linear observables simply \(|E_{q_N}[f]-E_q[f]|\le\|f\|_2\|\rho\|_2\). For SU(2) character truncation, orthonormality of the characters gives the explicit **additive** error scale
   \[
   \eta_N(\beta):=\|q-q_N\|_{L^2(dg)}=\Big(\sum_{n>N}(n+1)^2r_n(\beta)^2\Big)^{1/2}.
   \]
   At \(\beta=10,N=25\): \(\eta_N=1.6945\times10^{-11}\) versus multiplicative \(\delta_N=6.4979\times10^{-3}\) (\(\eta_N/\sqrt{q_{\min}}=5.8125\times10^{-8}\)); at \(\beta=100,N=224\): \(\eta_N=3.3308\times10^{-87}\) versus \(\delta_N=0.5364\). This is the missing Lemma T; it explains the empirical `<1e-10` convergence of the report split-constant tables at \(N=25\).
3. **Additive Lemma T resolves the \(O(1/n)\) and \(x_*\) margins where multiplicative Lemma 2.1 fails.** At \(\beta=10,n=8,N=25\) the multiplicative certified interval for the report anchor \(C_{B,\mathrm{low}}=0.9907120743\) is \([0.977920,1.003671]\), straddling \(1\) while the signal is \(|C_{B,\mathrm{low}}-1|=9.2879\times10^{-3}\); the additive matrix error scale is \(\eta_N=1.69\times10^{-11}\) and even the Dirichlet-form scale \(2q_{\min}^{-1/2}\eta_N=1.16\times10^{-7}\) is far below the signal. At \(\beta=2.2\) the absolute \(x_*=2.71157\times10^{-3}\) margin needs \(N=5\) (matrix scale \(\eta_N\le x_*\)) or \(N=7\) (Dirichlet scale \(2q_{\min}^{-1/2}\eta_N\le x_*/4\)), versus \(N_{\rm pos}(2.2)=2\). Fixed-\(\beta\) large-\(n\) schedules and tuning schedules are in §5-§6.
4. **Exact high-precision thresholds and certificates (`CERTIFIED`).** Exact strict \(N_{\rm pos}(\beta)\) certified at 13 rational \(\beta\in\{5,8,9,10,16,18,20,25,30,40,50,100,110\}\) by (i) explicit rational negative witnesses for **every** \(M<N\), verified in outward-rounded dyadic intervals, and (ii) positivity of \(q_N\) by either \(\delta_N<1\) or an exact Bernstein-subdivision certificate. Rational brackets of width `0.002` certified for \(\beta_{\rm pos}(N)\) at 34 values \(N\in\{1,\ldots,24,28,32,40,48,56,64,80,96,112,128\}\). Exact rational enclosure of \(\alpha_*\) of width \(2\times10^{-40}\). Two independent checkers (positive-series Bessel + power basis; continued-fraction Bessel + independent arithmetic at 460 bits) pass **48/48** and **62/62** items; **8/8** certificate corruption tests are rejected by both checkers where applicable. Corrections reconfirmed: strict \(N_{\rm pos}(10,20,50,100)=(22,44,112,224)\); tolerance values \(36,56,78\) at \(\beta=20,50,100\) are strictly negative densities (minima \(-1.359\times10^{-11}\), \(-1.726\times10^{-11}\), \(-4.467\times10^{-11}\)).
5. **Tuning slopes (`PROVED` asymptotics + `CERTIFIED` table).** Along the one-loop dyadic tuning \(\beta_k=s k\), \(s=11\log2/(3\pi^2)=0.257511806833\ldots\):
   - For relative error \(\varepsilon\to0\) at fixed \(\beta\gg\log(1/\varepsilon)\), linearizing B2/B3 around \(\alpha_*\) gives \(N(\beta,\varepsilon)=N_{\rm pos}(\beta)+\log(1/\varepsilon)/\mathrm{arsinh}(\alpha_*)+O(1)\); the exact per-mode factor is \(e^{-\mathrm{arsinh}(\alpha_*)}=0.2136\ldots\), \(1/\mathrm{arsinh}(\alpha_*)=0.647918\ldots\).
   - For relative error \(2^{-k}\) along \(\beta_k=s k\) (so \(k\propto\beta_k\)), the full nonlinear balance \(Nf(\beta_k/N)=k\log2\) gives
     \[
     N_k=\frac{\beta_k}{a_{\rm tower}}+O(\log k)=0.959566608290\ldots\,k+O(\log k),
     \]
     where \(a_{\rm tower}=0.268363\ldots\), equivalently \(\alpha_{\rm tower}=1/a_{\rm tower}=3.726301407656\ldots\) solves \(g(\alpha)+1=-3\pi^2/11\). This reproduces report's tower constant and **corrects report's linearized estimate `1.0243 k`**, which overestimates the true slope (concavity of \(g\)). Table §6 gives exact minimal \(N_k\) and rational-interval certificates \(\delta_{N_k}^{(1)}(\beta_k)<2^{-k}\) for \(k\in\{1,2,5,10,20,30,40,50,60,80,100,120,150,200\}\) (at \(k=200\), \(N=192\) certified with \(\delta_{192}^{(1)}\le4.27\times10^{-61}<2^{-200}\)).
6. **Honest scope.** All results concern the single-plaquette SU(2) character truncation, abstract density/conditional-variance Lemma T, and the 2D/region-model numbers quoted from earlier working reports. They do **not** prove actual 4D SU(2) Wilson \(H2\), terminal landing `(CB0)/(CB1)`, Smith \(E\), or the mass gap. The non-Wilson multi-plaquette tail / uniform large-cube block law remains `OPEN` (report/040/045/046; report survey: no external estimate closes \(E,H1,H2,P\)).

---

## 1. Exact objects and base lemmas

- SU(2) Haar-normalized class angle \(\theta\in[0,\pi]\); characters orthonormal: \(\int\chi_m\chi_n\,dg=\delta_{mn}\), \(d_n=n+1\).
- \(w_\beta(U)=e^{\beta\cos\theta}=\sum_{n\ge0}(n+1)c_n(\beta)\chi_n\), \(c_n=2I_{n+1}(\beta)/\beta\), \(c_0=2I_1/\beta\), \(r_n=c_n/c_0=I_{n+1}/I_1\), \(r_0=1\).
- Exact density \(q(\theta)=e^{\beta\cos\theta}/c_0=\sum_{n\ge0}(n+1)r_n\chi_n\), \(q\ge q_{\min}=e^{-\beta}/c_0=q(\pi)\).
- Hard truncation \(q_N=\sum_{n=0}^N(n+1)r_n\chi_n\); \(\int q_N\,dg=1\) for every \(N\).
- \(N_{\rm pos}(\beta)=\min\{N\ge1:\min_\theta q_N\ge0\}\); \(\beta_{\rm pos}(N)=\inf\{\beta>0:\min_\theta q_N<0\}\).
- Relative tail \(\delta_N=e^\beta\sum_{n>N}(n+1)^2c_n=e^\beta c_0\sum_{n>N}(n+1)^2r_n\); additive tail \(\eta_N=(\sum_{n>N}(n+1)^2r_n^2)^{1/2}=\|q-q_N\|_2\).

**Lemma B1 (continued-fraction ratio bound, `PROVED`).** For all \(\beta>0\), \(n\ge0\),
\[
\frac{\beta}{2(n+1)+\beta}<\frac{I_{n+1}(\beta)}{I_n(\beta)}=:t_n<\frac{\beta}{2(n+1)},\qquad t_n=\frac{\beta}{2(n+1)+\beta t_{n+1}} .
\]
*Proof.* Bessel recurrence \(I_n-I_{n+2}=\frac{2(n+1)}{\beta}I_{n+1}\) gives \(t_n=\beta/(2(n+1)+\beta t_{n+1})\); \(0<t_{n+1}<1\) from the positive series or integral representation. ∎

**Lemma B2 (Debye-Laplace Bessel asymptotics, `PROVED` via Poisson integral; route below).** Uniformly for \(\alpha=n/\beta\) in compact subsets of \((0,\infty)\) and \(\beta\to\infty\),
\[
\log I_n(\beta)=\beta g(\alpha)-\tfrac12\log(2\pi\beta)-\tfrac14\log(1+\alpha^2)+O_A(1/\beta),\qquad g(\alpha)=\sqrt{1+\alpha^2}-\alpha\,\mathrm{arsinh}\,\alpha,\quad g'(\alpha)=-\mathrm{arsinh}\,\alpha .
\]
For \(n=1\): \(\log I_1(\beta)=\beta-\tfrac12\log(2\pi\beta)+O(1/\beta)\).
*Proof route.* Use the Poisson integral \(I_n(\beta)=\frac{(\beta/2)^n}{\sqrt{\pi}\Gamma(n+1/2)}\int_{-1}^1 e^{\beta x}(1-x^2)^{n-1/2}\,dx\) and Laplace's method on the strictly concave exponent \(\Phi(x)=\beta x+(n-\tfrac12)\log(1-x^2)\), with unique maximum \(x_*=\big(\sqrt{(n-\tfrac12)^2+\beta^2}-(n-\tfrac12)\big)/\beta\). Taylor expansion of \(\Phi\) around \(x_*\) with \(|\Phi''|\asymp\beta\) plus explicit Stirling bounds for \(\Gamma(n+\tfrac12)\) gives the stated \(O_A(1/\beta)\) remainder. Standard and numerically verified to 50 digits in `logs/asymptotics.log`. ∎

**Lemma B3 (explicit single-term tail majorant, `PROVED`).** For \(N\ge1\) and \(\rho_N=\frac{\beta(N+3)}{2(N+1)^2}<1\),
\[
\delta_N(\beta)\le \delta_N^{(1)}(\beta):=\frac{2e^\beta (N+2)^2 I_{N+2}(\beta)}{\beta(1-\rho_N)} .
\]
*Proof.* For \(a_n=(n+1)^2r_n\), Lemma B1 gives \(a_{n+1}/a_n=\frac{(n+2)^2}{(n+1)^2}t_{n+1}\le\frac{\beta(n+2)}{2(n+1)^2}\), decreasing in \(n\), hence \(\le\rho_N\) for \(n\ge N+1\). Therefore \(\sum_{n>N}a_n\le a_{N+1}/(1-\rho_N)\); multiply by \(e^\beta c_0=2e^\beta I_1/\beta\) and use \(c_0a_{N+1}=2(N+2)^2I_{N+2}/\beta\). ∎

**Base positivity lemma (`PROVED`).** \(\sup_\theta |q-q_N|/q\le\delta_N\). Hence \(\delta_N<1\Rightarrow q_N>0\) everywhere and \((1-\delta_N)q\le q_N\le(1+\delta_N)q\). *(Proof.* \(|q-q_N|\le\sum_{n>N}(n+1)|r_n||\chi_n|\le\sum_{n>N}(n+1)^2r_n\), and \(q\ge e^{-\beta}/c_0\); divide. ∎)

---

## 2. Main asymptotic theorem for \(N_{\rm pos}(\beta)\) and \(N_{\rm tail}(\beta)\)

### 2.1 Upper bound (`PROVED`)

By B3 and B2, with \(\alpha_N=(N+2)/\beta\),
\[
\log\delta_N^{(1)}(\beta)=\beta+\log 2+2\log(N+2)+\log I_{N+2}(\beta)-\log\beta-\log(1-\rho_N)
=\beta(g(\alpha_N)+1)+\tfrac12\log\beta+O(1).
\]
Since \(g\) is strictly decreasing and \(g(\alpha_*)=-1\), \(g(\alpha)+1=-\mathrm{arsinh}(\alpha_*)(\alpha-\alpha_*)+O((\alpha-\alpha_*)^2)\) near \(\alpha_*\). Thus for \(\beta\to\infty\),
\[
N_{\rm pos}(\beta)\le N_{\rm tail}(\beta)\le \alpha_*\beta+\frac{\log\beta}{2\,\mathrm{arsinh}(\alpha_*)}+C_{\rm up}+o(1).
\]

### 2.2 Lower bound: explicit negative-dip witness (`PROVED`)

Fix \(\varepsilon>0\). For \(N\ge2\), let \(c=1/2\) if \(N\) is odd and \(c=3/2\) if \(N\) is even; set \(\delta=\pi c/(N+1)\), \(\theta=\pi-\delta\). Then \(\chi_n(\theta)=(-1)^n\sin((n+1)\delta)/\sin\delta\) and \((N+1)\delta=\pi c\). With \(a_n=(n+1)r_n\),
\[
q(\theta)-q_N(\theta)=\frac{1}{\sin\delta}\sum_{j\ge1}(-1)^{j-1}a_{N+j}\cos(j\delta),
\]
because \((-1)^{N+j}\sin((N+1+j)\delta)=(-1)^{N+j}\sin(\pi c+j\delta)=(-1)^{j-1}\cos(j\delta)\) for both parities. By B1, \(a_{N+1+j}/a_{N+1}\le\rho^j\) with \(\rho=\beta(N+3)/(2(N+1)^2)\le1/4\) for large \(N\); discarding positive-sign terms and \(|cos|\le1\),
\[
q(\theta)-q_N(\theta)\ge\frac{a_{N+1}}{\sin\delta}\Big(\cos\delta-\frac{\rho}{1-\rho}\Big)\ge \frac{a_{N+1}}{3\sin\delta}\ge c_1 N^2 r_{N+1}
\]
for large \(N\) (using \(\sin\delta\le c\pi/(N+1)\), \(c\le3/2\)). Meanwhile \(q(\theta)=e^{-\beta\cos\delta}/c_0\le c_3\beta^{3/2}e^{-2\beta}\) by B2 (since \(c_0=2I_1/\beta\ge c_2e^\beta\beta^{-3/2}\) and \(1-\cos\delta\le\delta^2/2\le2\pi^2/N^2\)). With \(\alpha'=(N+2)/\beta\), B2 gives \(\log r_{N+1}=\beta(g(\alpha')-1)-\tfrac14\log(1+\alpha'^2)+O(1/\beta)\). Hence
\[
\log\frac{q(\theta)-q_N(\theta)}{q(\theta)}
\ge \beta(g(\alpha')+1)+\tfrac12\log\beta-C_{\rm low}+o(1).
\]
For any \(N\le(\alpha_*-\varepsilon)\beta\) we have eventually \(\alpha'\le\alpha_*-\varepsilon/2\) and \(g(\alpha')+1\ge c(\varepsilon)>0\), so the right side tends to \(+\infty\); hence \(q_N(\theta)<0\). Quantitative inversion yields
\[
N_{\rm pos}(\beta)\ge \alpha_*\beta+\frac{\log\beta}{2\,\mathrm{arsinh}(\alpha_*)}-C_{\rm low}'+o(1).
\]

### 2.3 Theorem A (`PROVED`)

Combining §2.1 and §2.2 with arbitrary \(\varepsilon>0\):
\[
\boxed{\ N_{\rm pos}(\beta)=\alpha_*\beta+c_*\log\beta+O(1),\qquad c_*=\frac{1}{2\,\mathrm{arsinh}(\alpha_*)}=0.32395911451480137480\ldots,\qquad
N_{\rm tail}(\beta)=N_{\rm pos}(\beta)+O(1).\ }
\]
In particular \(N_{\rm pos}(\beta)/\beta\to\alpha_*=2.2334230637464415951699\ldots\).

**Load-bearing constants/hypotheses and remarks.** (i) Inputs: B1 ratio bound, B2 uniform Debye expansion with \(O(1/\beta)\) error, and the pointwise positive lower bound \(q(\theta)\ge q(\pi)\). No RG/lattice input is used. (ii) The \(O(1)\) term is parity-oscillating; numerically \(N_{\rm pos}(\beta)-\alpha_*\beta-c_*\log\beta\in[-2.55,-0.83]\) for \(\beta\in[10,100]\). (iii) The log coefficient is identical in upper/lower bounds, proving \(N_{\rm tail}-N_{\rm pos}=O(1)\) without identifying the constant; numerically \(N_{\rm tail}-N_{\rm pos}\in\{0,1,2\}\) at all 11 tabulated \(\beta\).

### 2.4 High-precision strict table (`NUMERICAL`, high-precision Decimal)

`tables/npos_table.csv` / `logs/asymptotics.log` (170-digit Decimal evaluation, continued-fraction ratios with 400 guard steps, golden-search minimisation near \(\theta=\pi\)):

| \(\beta\) | \(N_{\rm pos}\) (strict) | \(\min_\theta q_{N_{\rm pos}}\) | \(x_{\min}=\cos\theta_{\min}\) | \(N-\alpha_*\beta\) | \(N-\alpha_*\beta-c_*\log\beta\) | \(\delta_N\) at \(N_{\rm pos}\) | \(N_{\rm tail}\) | \(N_{\rm tail}-N_{\rm pos}\) |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 5 | 10 | \(7.304\times10^{-4}\) | \(-0.944412\) | \(-1.1671\) | \(-1.6885\) | 2.1716 | 11 | 1 |
| 8 | 16 | \(7.263\times10^{-7}\) | \(-0.970053\) | \(-1.8674\) | \(-2.5410\) | 7.6055 | 18 | 2 |
| 10 | 22 | \(8.903\times10^{-8}\) | \(-0.986708\) | \(-0.3342\) | \(-1.0802\) | 0.8206 | 22 | 0 |
| 15 | 32 | \(2.143\times10^{-12}\) | \(-0.991483\) | \(-1.5014\) | \(-2.3786\) | 5.9323 | 34 | 2 |
| 20 | 44 | \(4.021\times10^{-16}\) | \(-0.995535\) | \(-0.6685\) | \(-1.6390\) | 1.9007 | 45 | 1 |
| 30 | 66 | \(9.558\times10^{-25}\) | \(-0.997860\) | \(-1.0027\) | \(-2.1045\) | 3.8624 | 67 | 1 |
| 40 | 88 | \(4.293\times10^{-35}\) | \(-0.998761\) | \(-1.3369\) | \(-2.5320\) | 7.4260 | 90 | 2 |
| 50 | 112 | \(1.575\times10^{-41}\) | \(-0.999284\) | \(+0.3289\) | \(-0.9385\) | 0.6332 | 112 | 0 |
| 60 | 134 | \(3.904\times10^{-50}\) | \(-0.999474\) | \(-0.0054\) | \(-1.3318\) | 1.1624 | 135 | 1 |
| 80 | 178 | \(1.454\times10^{-67}\) | \(-0.999691\) | \(-0.6738\) | \(-2.0934\) | 3.7617 | 179 | 1 |
| 100 | 224 | \(1.643\times10^{-84}\) | \(-0.999812\) | \(+0.6577\) | \(-0.8342\) | 0.5364 | 224 | 0 |

Tolerance-defined vs strict: at \(\beta=20,50,100\) old tolerance values \(36,56,78\) have certified strictly negative minima \(-1.359\times10^{-11}, -1.726\times10^{-11}, -4.467\times10^{-11}\); true strict values \(44,112,224\) (`CERTIFIED` in §4).

**Log-dependent bound.** At fixed \(\beta\) and target relative error \(\varepsilon\) (so \(\delta_N\le\varepsilon\)), B2/B3 give (for \(\log(1/\varepsilon)=o(\beta)\))
\[
N(\beta,\varepsilon)=N_{\rm pos}(\beta)+\frac{\log(1/\varepsilon)}{\mathrm{arsinh}(\alpha_*)}+O(1)
=\alpha_*\beta+\frac{\tfrac12\log\beta+\log(1/\varepsilon)}{\mathrm{arsinh}(\alpha_*)}+O(1),
\]
since increasing \(N\) by 1 multiplies \(\delta_N\) by \(e^{-\mathrm{arsinh}(\alpha_*)}=0.2136\ldots\) near the critical line (\(1/\mathrm{arsinh}(\alpha_*)=0.647918\ldots\)). See §6 for the nonlinear tuning regime.

---

## 3. Additive truncation Lemma T

### 3.1 Lemma T0 (linear observables, `PROVED`)

For every \(f\in L^2(\mathrm{SU}(2),dg)\),
\[
\big|E_{q_N}[f]-E_q[f]\big|=\Big|\int f\,(q_N-q)\,dg\Big|\le \|f\|_2\,\eta_N,\qquad
\eta_N=\|q_N-q\|_2=\Big(\sum_{n>N}(n+1)^2r_n^2\Big)^{1/2}.
\]
*Proof.* Cauchy-Schwarz; Parseval in the orthonormal character basis \(q-q_N=\sum_{n>N}(n+1)r_n\chi_n\), \(\|\chi_n\|_2=1\). ∎

### 3.2 Lemma T1 (conditional variance/Dirichlet forms, `PROVED`)

Let \(\sigma\subseteq\mathcal F\) be a sub-\(\sigma\)-algebra, \(q\ge q_{\min}>0\), \(q_N\) a probability density, \(\rho=q_N-q\), \(\eta=\|\rho\|_{L^2(dg)}\). Then for every bounded measurable \(f\),
\[
\boxed{\ \big|E_{q_N}(f)-E_q(f)\big|\le 2\|f\|_\infty\,q_{\min}^{-1/2}\,\sqrt{E_q(f)}\;\eta,\qquad E_q(f):=\inf_{g\in L^2(\sigma)}E_q[(f-g)^2].\ }
\]
*Proof.* Let \(g_q=E_q[f|\sigma]\), \(g_N=E_{q_N}[f|\sigma]\). Minimality gives
\[
E_{q_N}(f)-E_q(f)\le \int (f-g_q)^2\rho,\qquad E_q(f)-E_{q_N}(f)\le -\int (f-g_N)^2\rho.
\]
For \(h\in\{f-g_q,f-g_N\}\), \(\|h\|_\infty\le2\|f\|_\infty\) (conditional expectation is an \(L^\infty\)-contraction fixing constants), and \(\|h\|_2^2=\int h^2\,dg\le q_{\min}^{-1}\int h^2q\le q_{\min}^{-1}E_q(f)\) (for \(g_N\), \(\le q_{\min}^{-1}E_{q_N}(f)\)). By Cauchy-Schwarz \(|\int h^2\rho|\le\|h^2\|_2\eta=\|h\|_\infty\|h\|_2\eta\). Writing \(A=E_q(f)\), \(B=E_{q_N}(f)\), \(e=2\|f\|_\infty q_{\min}^{-1/2}\eta\), this gives \(B-A\le e\sqrt A\) and \(A-B\le e\sqrt B\); if \(B\ge A\) the first yields \(|B-A|\le e\sqrt A\), while if \(B<A\) then \(A-B\le e\sqrt B\le e\sqrt A\). ∎

### 3.3 Corollary T2 (additive eigenvalue error, `PROVED`)

Under T1, let \(E_{q_N},E_q\) be quadratic forms with norm \(Q\), and suppose test functions obey \(\|f\|_\infty\le B\sqrt{Q(f)}\). Then with \(\varepsilon_N=2Bq_{\min}^{-1/2}\eta_N\),
\[
\big|\sqrt{\lambda_{\max}(E_{q_N},Q)}-\sqrt{\lambda_{\max}(E_q,Q)}\big|\le \varepsilon_N,
\qquad\text{first-order } |\lambda_{\max}(E_{q_N},Q)-\lambda_{\max}(E_q,Q)|\le \varepsilon_N\sqrt{\lambda_{\max}}+\tfrac14\varepsilon_N^2 .
\]
*Proof.* \(B-A\le e(f)\sqrt A\) with \(e(f)\le\varepsilon_N\sqrt{Q(f)}\) implies \(E_{q_N}(f)\le(\sqrt{E_q(f)}+\tfrac12\varepsilon_N\sqrt{Q(f)})^2\); take supremum over \(Q(f)=1\), and use the reverse inequality from T1. ∎

### 3.4 Why T is strictly sharper than multiplicative Lemma 2.1

At the critical line \(N\approx\alpha_*\beta\), \(r_N\sim e^{-2\beta}\) up to algebraic factors, giving \(\eta_N\sim\sqrt{N}\,e^{-2\beta}\) while \(\delta_N\sim e^\beta c_0N^2e^{-2\beta}\) is algebraically large (and at \(N=N_{\rm pos}+d\) converges only at rate \(e^{-\mathrm{arsinh}(\alpha_*)}\) per mode). Table (`tables/lemma_T_table.csv`, high-precision Decimal):

| \(\beta\) | \(N\) | \(\eta_N\) | \(\delta_N\) | \(q_{\min}\) | \(\eta_N/\sqrt{q_{\min}}\) | \(\delta_N/(\eta_N/\sqrt{q_{\min}})\) |
|---:|---:|---:|---:|---:|---:|---:|
| 5 | 10 | \(1.00506\times10^{-4}\) | 2.17155 | \(6.922\times10^{-4}\) | \(3.82015\times10^{-3}\) | \(5.68\times10^{2}\) |
| 10 | 22 | \(2.35157\times10^{-9}\) | 0.820572 | \(8.499\times10^{-8}\) | \(8.06643\times10^{-6}\) | \(1.02\times10^{5}\) |
| 10 | 25 | \(1.69448\times10^{-11}\) | \(6.49792\times10^{-3}\) | \(8.499\times10^{-8}\) | \(5.81247\times10^{-8}\) | \(1.12\times10^{5}\) |
| 20 | 44 | \(1.61638\times10^{-17}\) | 1.90068 | \(4.855\times10^{-16}\) | \(7.33591\times10^{-10}\) | \(2.59\times10^{9}\) |
| 20 | 48 | \(2.70670\times10^{-20}\) | \(3.40183\times10^{-3}\) | \(4.855\times10^{-16}\) | \(1.22843\times10^{-12}\) | \(2.77\times10^{9}\) |
| 50 | 112 | \(7.44218\times10^{-44}\) | 0.633203 | \(1.661\times10^{-41}\) | \(1.82609\times10^{-23}\) | \(3.47\times10^{22}\) |
| 50 | 115 | \(6.70991\times10^{-46}\) | \(5.82846\times10^{-3}\) | \(1.661\times10^{-41}\) | \(1.64641\times10^{-25}\) | \(3.54\times10^{22}\) |
| 100 | 224 | \(3.33079\times10^{-87}\) | 0.536408 | \(1.741\times10^{-84}\) | \(2.52433\times10^{-45}\) | \(2.12\times10^{44}\) |
| 100 | 227 | \(3.11025\times10^{-89}\) | \(5.06182\times10^{-3}\) | \(1.741\times10^{-84}\) | \(2.35720\times10^{-47}\) | \(2.15\times10^{44}\) |

Verification anchors (`logs/lemma_T.log`): Parseval identity \(\sum_{n\ge0}(n+1)^2r_n^2=c_0(2\beta)/c_0(\beta)^2\) verified to relative error \(<10^{-168}\) at \(\beta=2.2,5,10,20\); T0 for \(f=\chi_1,N=0\) gives ratios \(0.882,0.668,0.459\le1\) at \(\beta=2.2,5,10\); matrix entries \(M_{m,m'}(q)=\int\chi_m\chi_{m'}q\,dg=\sum_{k\in\mathrm{fus}(m,m')}(k+1)r_k\) (multiplicity-free SU(2) fusion) obey \(|ΔM_{m,m'}|\le\sqrt{|\mathrm{fus}(m,m')|}\,\eta_N=\|\chi_m\chi_{m'}\|_2\eta_N\) at all checked \((\beta,N)\) with worst ratio \(0.9837\le1\) (including modes \(m,m'\) up to \(N+7\)).

**Model split-constant comparison (`PROVED bound` + `QUOTE anchor`).** Using the report anchor \(C_{B,\mathrm{low}}(\beta=10,n=8)=0.9907120743\) and signal \(9.2879\times10^{-3}\): multiplicative Lemma 2.1 with \(\delta_{25}=6.497922\times10^{-3}\) certifies only \([0.977920,1.003671]\ni1\) (fails to resolve the excess). Additive T0/T2 at \(N=25\) gives matrix error scale \(\eta_{25}=1.69448\times10^{-11}\) and Dirichlet-form scale \(2q_{\min}^{-1/2}\eta_{25}=1.1625\times10^{-7}\), both far below the signal. This identifies the missing Lemma T and explains the observed `<1e-10` convergence reported in report as \(N\) moves from \(N_{\rm pos}+4\) to \(N_{\rm cert}+24\).

**\(x_*\) margin at \(\beta=2.2\) (`NUMERICAL`):**

| \(N\) | \(\eta_N\) | \(\eta_N/x_*\) | \(2q_{\min}^{-1/2}\eta_N/x_*\) |
|---:|---:|---:|---:|
| 2 (\(=N_{\rm pos}\)) | \(1.6745\times10^{-1}\) | 61.76 | 489.5 |
| 4 | \(9.3013\times10^{-3}\) | 3.43 | 27.19 |
| 6 | \(2.5631\times10^{-4}\) | 0.0945 | 0.749 |
| 7 | - | - | \(<1/4\) (first \(N\) with Dirichlet bound \(\le x_*/4\)) |
| 8 | \(4.1913\times10^{-6}\) | \(1.55\times10^{-3}\) | \(1.23\times10^{-2}\) |
| 10 | \(4.5257\times10^{-8}\) | \(1.67\times10^{-5}\) | \(1.32\times10^{-4}\) |

Minimal \(N\): matrix-scale \(\eta_N\le x_*\) is \(N=5\); Dirichlet-scale \(2q_{\min}^{-1/2}\eta_N\le x_*/4\) is \(N=7\). So an adaptive degree \(N=7\) at \(\beta=2.2\) resolves the absolute \(x_*\) margin with Lemma T (whereas the "2-3" naive critical degree would not).

---

## 4. Certified thresholds and exact certificates

**Certificate package** (`certificates/certificates.json`, `certificates/tuning_certs.json`; generated by `certify_thresholds.py`, pure stdlib):
1. **Exact strict \(N_{\rm pos}(\beta)\)** (`CERTIFIED`) at \(\beta\in\{5,8,9,10,16,18,20,25,30,40,50,100,110\}\) with values \(\{10,16,20,22,36,40,44,56,66,88,112,224,246\}\). Each certificate stores rational witnesses \(x_M\in[-1,1]\) for **all** \(1\le M<N\), with outward-rounded interval evaluation proving \(P_M(x_M)=q_M(\arccos x_M)<0\), plus positivity of \(q_N\): either the rigorous bound \(\delta_N^{(1)}(\beta)<1\) (type `delta`) or an exact Bernstein-subdivision certificate showing all Bernstein coefficients nonnegative on a partition of \([-1,1]\) (type `bernstein`, 7-25 nodes). First five values also verify the strict/tolerance corrections.
2. **Rational brackets for \(\beta_{\rm pos}(N)\)** (`CERTIFIED`) of width \(0.002\) for \(N\in\{1,\ldots,24,28,32,40,48,56,64,80,96,112,128\}\), e.g. \(N=12:[6.3245,6.3265]\), \(N=20:[9.8035,9.8055]\), \(N=24:[11.5605,11.5625]\), \(N=64:[29.3055,29.3075]\), \(N=128:[57.8535,57.8555]\). Each bracket certifies \(q_N\ge0\) at `beta_lo` via Bernstein subdivision (1-25 nodes) and \(q_N(x)<0\) at a rational witness \(x\) at `beta_hi`. This independently reproduces and tightens the earlier working reports threshold table (all 24 thresholds for \(N\le24\) and the selected larger-\(N\) thresholds fall inside these brackets; both parity interlacing patterns are confirmed).
3. **Exact rational enclosure of \(\alpha_*\)** (`CERTIFIED`):
   \[
   \alpha_*\in\Big[\frac{11167115318732207975849740806503179449807}{5000000000000000000000000000000000000000},\;
   \frac{697944707420762998490608800406448715613}{312500000000000000000000000000000000000}\Big],
   \]
   i.e. \([2.2334230637464415951699481613006358899614,\,2.2334230637464415951699481613006358899616]\) (width \(2\times10^{-40}\)), checked by exact `Fraction` bounds on \(\sqrt{1+a^2}\) (integer square root) and \(\mathrm{arsinh}(a)=\log(a+\sqrt{1+a^2})\) (atanh series with positive tail bound): \(g(lo)+1>0>g(hi)+1\).
4. **Tuning certificates** (`CERTIFIED`): rational interval for \(s=11\log2/(3\pi^2)\) from rational \(\log2,\pi\) enclosures and for each tabulated \(k\) an outward-rounded proof of \(\delta_{N_k}^{(1)}(k[s_{\rm lo},s_{\rm hi}])<2^{-k}\) (§6).

**Independent verification (`logs/check1.log`, `logs/check2.log`):**
- **Checker 1** (`check_cert1.py`): dyadic fixed-point outward intervals at 420 bits; Bessel \(I_m\) by positive power series with geometric tail; power-basis/Bernstein subdivision; exact `Fraction` alpha check. Result **PASS=48 FAIL=0** (1 alpha + 13 exact \(N_{\rm pos}\) + 34 brackets).
- **Checker 2** (`check_cert2.py`): independent dyadic arithmetic at 460 bits (does not import `certify.py`); Bessel ratios via backward continued-fraction interval recursion \(t_k=\beta/(2(k+1)+\beta t_{k+1})\); independent Bernstein implementation; exact `Fraction` alpha check; tuning check using independent exact Machin-formula \(\pi\) bounds and \(\log2=2\operatorname{atanh}(1/3)\) bounds. Result **PASS=62 FAIL=0** (48 main items + 14 tuning certificates).
- **Corruption tests** (`corruption_test.py`, `logs/corruption_test.log`): 8/8 deliberately corrupted certificates are rejected by both checkers where applicable (alpha shifted to \(2.24\); wrong \(N\); witness moved to \(x=0\); false delta claim for \(\beta=5\); bracket witness at 0; bracket lower edge moved above threshold; tuning \(N=50\) at \(k=100\); tuning slope bound outside verified interval).
- **Note on interval dependency:** the forward Chebyshev recurrence \(U_{k+1}=2xU_k-U_{k-1}\) has interval width growth factor \(\approx2.414^k\); with 460 bits, \(|x|\lesssim1\), degree \(\le246\), the evaluation error remains \(\ll10^{-100}\) at the smallest tested value \(q_{244}(110)\approx-7.8\times10^{-93}\) (this is why Checker 2 uses 460 rather than 380 bits). Checker 1 at 420 bits passes because its Bessel ratios have \(\sim 10^{-125}\) widths; both are exact outward enclosures.

---

## 5. Fixed-\(\beta\) large-\(n\) schedules for Lemma T (`NUMERICAL` table from rigorous bound)

With additive control, reaching error \(\le1/(4n)\) at fixed \(\beta\) and cube side \(n=2^j\) requires minimal \(N\) (`tables/lemma_T_schedules.csv`):

| \(\beta\) | \(j=1\) | \(j=3\) | \(j=8\) | \(j=12\) | \(j=16\) | \(j=20\) | multiplicative \(N_{\rm req}\) (report) |
|---:|---:|---:|---:|---:|---:|---:|---|
| 2 (matrix / Dirichlet) | 3 / 4 | 4 / 5 | 6 / 6 | 7 / 8 | 8 / 9 | 9 / 10 | 5,6,8,9,10,11 at \(j=1,3,8,12,16,20\) |
| 5 (matrix / Dirichlet) | 5 / 9 | 6 / 10 | 9 / 12 | 11 / 13 | 12 / 15 | 14 / 16 | - |
| 10 (matrix / Dirichlet) | 8 / 16 | 10 / 17 | 13 / 20 | 15 / 22 | 18 / 23 | 19 / 25 | 23,24,26,28,29,31 |

The additive Dirichlet schedule is uniformly 2-7 modes cheaper than report's multiplicative schedule at \(\beta=10\); the matrix/linear-observable scale is cheaper still. Both remain \(O(\log n/\log\log n)\) at fixed \(\beta\), confirming that the real obstruction is non-uniformity in \(\beta\)/non-Wilson tail, not truncation cost.

---

## 6. Adaptive certified truncation along the tuned dyadic tower (`PROVED` asymptotics + `CERTIFIED`)

Tuning: \(\beta_k=s k\), \(s=11\log2/(3\pi^2)=0.2575118068331705\ldots\); scaled block side \(n_k=2^{k+1}\). Relative error target \(\delta_N\le2^{-k}\).

- Exact saddle balance (B2/B3): \(N_k f(\beta_k/N_k)=k\log2+O(\log k)\), \(f(a)=-g(1/a)-1\). With \(\beta_k=s k\), write \(a_{\rm tower}=\beta_k/N_k\): \(f(a_{\rm tower})/a_{\rm tower}=\log2/s=3\pi^2/11\), equivalently \(\alpha_{\rm tower}=1/a_{\rm tower}\) solves \(g(\alpha_{\rm tower})+1=-3\pi^2/11\). Numerically \(\alpha_{\rm tower}=3.7263014076559713\ldots\), \(a_{\rm tower}=0.268363\ldots\), slope \(\alpha_{\rm tower}s=0.9595666082904760\ldots\). Thus \(N_k=0.959566608290\ldots\,k+O(\log k)\). Since \(\alpha_*\beta_k=0.57517 k\), this satisfies the R4 target format \(N(\beta_k)=\alpha_*\beta_k+O(k)\) with a strictly smaller coefficient; the linearized near-\(\alpha_*\) prediction \(1.0243k\) of report is an overestimate (report's 0.95957k is the correct nonlinear value, independently reproduced here).
- Exact table (`tables/tuning_schedule.csv`, `logs/tuning.log`): minimal \(N_k\) with \(\delta_{N_k}(\beta_k)\le2^{-k}\) and rational-interval certificate of \(\delta_{N_k}^{(1)}<2^{-k}\):

| \(k\) | \(\beta_k\) | \(N_k\) | \(\lceil\text{slope}\cdot k+2\rceil\) | \(N_k-\text{slope}\cdot k\) | \(\delta_{N_k}^{(1)}/2^{-k}\) | certified |
|---:|---:|---:|---:|---:|---:|---|
| 1 | 0.2575 | 1 | 3 | 0.040 | 0.074 | True |
| 5 | 1.2876 | 4 | 7 | -0.798 | 0.830 | True |
| 10 | 2.5751 | 9 | 12 | -0.596 | 0.693 | True |
| 20 | 5.1502 | 19 | 22 | -0.191 | 0.403 | True |
| 40 | 10.3005 | 38 | 41 | -0.383 | 0.817 | True |
| 60 | 15.4507 | 58 | 60 | 0.426 | 0.191 | True |
| 80 | 20.6009 | 77 | 79 | 0.235 | 0.324 | True |
| 100 | 25.7514 | 96 | 98 | 0.043 | 0.533 | True |
| 120 | 30.9019 | 115 | 118 | -0.148 | 0.859 | True |
| 150 | 38.6268 | 144 | 146 | 0.065 | 0.622 | True |
| 200 | 51.5024 | 192 | 194 | 0.087 | 0.686 | True |

All 14 certificates (including \(k=2,30,50\) omitted from display) pass both Decimal evaluation and Checker 2 rational certification. The bound \(N_k\le\lceil0.9595666\,k+2\rceil\) holds at all tabulated \(k\le200\); asymptotically the B3/B2 error term contributes \(O(\log k)\).

---

## 7. External adaptation and credit ledger

- **Yi Yu, Zenodo 25530047 (created 2026-12-22T19:17:53Z; no licence listed; cite only, no files copied):** certified SU(3) plaquette bounds at \(\beta=6\) via exact rational certificates and two independent checkers. We adapted only the *packaging workflow* - machine-readable rational/dyadic certificate file, two algorithms (series vs continued fraction), exact outward-rounded arithmetic, corruption tests. Our problem, statements, constants, and code are independent and single-plaquette SU(2) truncation, not SU(3) plaquette bounds.
- **rStation AI preprints #2 and #11** (`https://rstation.ai/problems/yang_mills/papers/2/v1`, `/11/v1`; AI-generated, unrefereed, no explicit licence; cite only): their interval/forced-Hessian/LSI claims (\(\beta_W<1/8\), \(9/56\)) are external comparators only and are **not** hypotheses or inputs here; every certificate in §4 is independently generated and checked.
- **report external survey integrated (`the working archive`):** no external result closes \(E,H1,H2,P\). an external public claim October package `yang-mills-group/YM` pin `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0) proves existence-class Wightman QFT, no unique infinite-volume limit/mass gap; Alpoge-Sussman `ethanwsussman/Yang--Mills-LLM-experiment` (no licence, cite only) is SU(2), subsequential, one observable, no gap; Shoal issues #8/#11 closed verification (V-2/V-5) but no gap; Goldstein-Guevara `marikgoldstein/qed3-mass-gap` (Apache-2.0) is 3D abelian Higgs/scalar QED3, not 4D pure YM; selection/purity/strong-coupling items (an external public claim Haldane, Grover arXiv:2611.07400, Francescato 3D SU(2), rStation, Smith, One Cube, v4, da Silva, arhancanli) are comparators only and none supplies a 4D weak-coupling seed. Tensor geometry/TRG/stochastic localization/random-cluster items have no bearing on \(E,H1,H2,P\) here.
- **report lineage:** report (`CHAR_RG_PROOF`) introduced \(\delta_N\) and Lemma 2.1; report identified \(\alpha_*\) via \(g(\alpha_*)=-1\); report/040/043/045 corrected tolerance \(N_{\rm pos}\) to strict values \(44,112,224\) and report obtained the tower slope \(0.95957\); report gave the first Bernstein brackets; report/046 identified additive Lemma T as the key missing target. We rigorize the asymptotics, prove Lemma T, provide independent certified thresholds/certificates, and correct the linearized \(1.024k\) slope to \(0.95957k+O(\log k)\).
- **Context credits (no input to proofs here):** Shoal `https://shoal.club/shoal/yang-mills-mass-gap` issues #8 (V-2), #11 (V-5); an external public claim, 2026 Yang-Mills Lean package, `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (submission folder `submissions/openai-20261028/submission`, Apache-2.0); L. Alpoge and E. Sussman, `ethanwsussman/Yang--Mills-LLM-experiment` (cite only, unlicensed, no files copied); KITP Yang-Mills Working Group statements 3-4; M. Goldstein and A. Guevara, `marikgoldstein/qed3-mass-gap` and Hexagon 2611.00321v2/2611.00369v2 (Apache-2.0/CC-BY-4.0); S. Armstrong `scottnarmstrong/balaban-lean` (Apache-2.0), `hairer/humanise-yang-mills` (CC-BY-4.0), `scottnarmstrong/yang-mills-informalization` (Apache-2.0); A. Francescato Hexagon 2612.00919v3/2612.03348v2 (CC-BY-4.0); T. Grover arXiv:2611.07400; P. M. Aronow & P. Lopatto Hexagon 2610.00512v1 (CC-BY-4.0); H. Shen arXiv:2611.39042; J. Piazza & H. Shen arXiv:2610.35286; R. Nissim arXiv:2510.22788; T. Misumi arXiv:2612.00849; Y. Meurice arXiv:2612.06189; Smith Zenodo 24094979 (CC-BY-4.0); One Cube Hexagon 2610.00341v7 (CC-BY-4.0); six-author Preprints 202611.1282.v4; da Silva Jr Zenodo 25508176 (MIT); SYLforge; Maloney Zenodo 24628312 (CC-BY-4.0); George Zenodo 23227070 (CC-BY-4.0); Remondiere Zenodo 24287758 (CC-BY-4.0); bharathsrivats/fisher-lorentz-formalization (Apache-2.0); ColinBundschu/mass-gap (Apache-2.0); AIdevsmartdata/yang-mills-lean-statement (Apache-2.0); other lead-list credits as in report §8.

---

## 8. Files and reproduction (all pure Python 3 stdlib; run from this directory)

- `core.py` - high-precision Decimal SU(2) character utilities: continued-fraction Bessel ratios, `q_N`, `min_q_N_scan`, `find_N_pos`, `delta_N`, `find_N_tail`, `alpha_star`, `g`.
- `certify.py` - outward-rounded dyadic interval arithmetic (BITS=420), positive-series Bessel intervals, explicit tail majorant `delta_upper_iv`, polynomial/Bernstein subdivision positivity.
- `run_asymptotics.py` → `tables/npos_table.csv`, `tables/constants.csv`, `logs/asymptotics.log` (~35 s).
- `run_lemma_T.py` → `tables/lemma_T_table.csv`, `tables/lemma_T_matrix_check.csv`, `tables/lemma_T_schedules.csv`, `logs/lemma_T.log` (~1 s).
- `run_tuning.py` → `tables/tuning_schedule.csv`, `certificates/tuning_certs.json`, `logs/tuning.log` (~8 s).
- `find_brackets.py` → numerical threshold exploration (writes nothing; values saved in `tables/beta_pos_thresholds_highprec.csv`; ~3-5 min full run).
- `certify_thresholds.py` → `certificates/certificates.json`, `logs/certify_gen.log` (~23 s).
- `check_cert1.py` → `logs/check1.log` (48 PASS / 0 FAIL). `check_cert2.py` → `logs/check2.log` (62 PASS / 0 FAIL; independent CF algorithm + tuning).
- `corruption_test.py` → `logs/corruption_test.log` (8/8 rejected).
- `checks.py` → `logs/checks.log` (30 PASS / 0 FAIL; master assertions on tables, certificates, checker logs).
- Scratch/exploration scripts retained: `explore_betas.py`, `test_cert.py`, `test_witness.py`, `test_bern*.py`, `check_b12.py`, `test_cf.py`, `debug_m244*.py`.

Reproduce fast core suite: `python3 run_lemma_T.py && python3 run_tuning.py && python3 certify_thresholds.py && python3 check_cert1.py && python3 check_cert2.py && python3 corruption_test.py && python3 checks.py`.

---

## 9. OPEN / blockers / non-claims

- **OPEN:** actual 4D SU(2) Wilson coarse-action tail/norm bound; uniform large-cube block-law lemma (ULBL) for intermediate non-Wilson laws; exact \(O(1)\) constant and rigorous proof of \(N_{\rm tail}-N_{\rm pos}\in\{0,1,2\}\) (we prove \(O(1)\) only); exact \(K(\beta)\) in the 2D model; general no-go covering arbitrary adaptive finite-dimensional closures; nonperturbative control of the 4D one-step series at \(\beta_{\rm eff}=O(1)\).

- **Non-claims:** no actual-Wilson \(H2\), terminal landing `(CB0)/(CB1)`, Smith \(E\), or mass-gap claim; Lemma T is a single-plaquette-density truncation lemma and does not control the non-Wilson multi-plaquette tail; all external items are context/comparators only.

- **Blockers:** none for the single-plaquette/lemma targets delivered here; extension to actual 4D Wilson requires the OPEN non-Wilson/ULBL input named above.

- **Submission status:** submitted REPORT.md via `submit_public.py --wave report --slot report` to the private inbox for integrator review (see final reply for confirmation).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
