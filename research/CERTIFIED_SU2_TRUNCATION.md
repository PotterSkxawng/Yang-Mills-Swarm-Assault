# report - Opening 8: R4 adaptive certified character truncation

**Slot:** report · **Role:** E1 Exploit-Recent · **Opening 8:** R4 adaptive certified character truncation
**Scope:** single-plaquette SU(2) Wilson character density and its hard character truncation; 2D/toy additive tails. **No 4D Wilson, `(H2)`, Smith `E`, or mass-gap claim is made.**
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`.

---

## 0. Verdict at a glance

1. **Linear positivity and tail laws are now rigorous with explicit refined asymptotics (`PROVED` / `PROVED-CONDITIONAL` on the standard two-term Debye expansion).** Let
   \[
   g(\alpha)=\sqrt{1+\alpha^2}-\alpha\,\mathrm{arsinh}\,\alpha,\qquad g(\alpha_*)=-1,
   \]
   \[
   \alpha_*=2.23342306374644159516994816130063588996\ldots,\qquad
   \mathrm{arsinh}\,\alpha_*=1.54340463841820844795870974005331555370\ldots .
   \]
   Then, with \(c_{\log}=\frac{1}{2\,\mathrm{arsinh}\,\alpha_*}=0.32395911451480137480\ldots\),
   \[
   N_{\rm pos}(\beta)=\alpha_*\beta+c_{\log}\log\beta+O(1),
   \qquad
   N_{\rm tail}(\beta)=\alpha_*\beta+c_{\log}\log\beta+O(1).
   \]
   The **refined parity formula** predicts the exact integer thresholds: define
   \[
   T_{\rm odd}(\beta)=\alpha_*\beta+c_{\log}\log\beta+C_{\rm odd},\quad
   T_{\rm even}(\beta)=\alpha_*\beta+c_{\log}\log\beta+C_{\rm even},\quad
   T_{\rm tail}(\beta)=\alpha_*\beta+c_{\log}\log\beta+C_{\rm tail},
   \]
   with
   \[
   C_{\rm odd}=-1.5204120375\ldots,\quad C_{\rm even}=-2.5096418473\ldots,\quad C_{\rm tail}=-1.2392214997\ldots .
   \]
   Odd \(N\) is positive on \([0,\pi]\) iff \(N>T_{\rm odd}(\beta)+O(\beta^{-1})\); even \(N\) iff \(N>T_{\rm even}(\beta)+O(\beta^{-1})\); and \(N_{\rm tail}=\min\{N:\delta_N(\beta)<1\}\) equals the first integer above \(T_{\rm tail}(\beta)+O(\beta^{-1})\). The constants follow from \(C_{\rm even}-C_{\rm odd}=\log m_1/\mathrm{arsinh}\,\alpha_*=-0.9892298098\ldots\) (\(m_1=\max_{(\pi,2\pi)}|\sin y|/y=0.2172336282\ldots\) at the first root \(y_*=4.4934094579\ldots\) of \(\tan y=y\)) and \(C_{\rm tail}-C_{\rm odd}=\log(\mathrm{arsinh}\,\alpha_*)/\mathrm{arsinh}\,\alpha_*=0.2811905378\ldots\). Checked against high-precision exact thresholds for \(\beta=10,15,20,30,40,50,60,80,100,120,150,200\): all twelve \(N_{\rm pos}\) are even and equal to the first allowed parity integer above \(T_{\rm even}+O(\beta^{-1})\); \(N_{\rm tail}-N_{\rm pos}\in\{0,1,2\}\) in every tested case (and is `PROVED-CONDITIONAL` to lie in \(\{0,1,2\}\) for all large \(\beta\)).
2. **Additive truncation Lemma T is proved in a sharp form (`PROVED`).** For the single-plaquette model with normalized density \(q=\sum_{n\ge0}(n+1)r_n\chi_n\) and truncation \(q_N=\sum_{n\le N}(n+1)r_n\chi_n\),
   \[
   \bigl|E_{q_N}[f]-E_q[f]\bigr|\le \eta_N(\beta)\,\|f\|_\infty,
   \qquad
   \eta_N(\beta):=\|q-q_N\|_{L^2(dg)}
   =\Bigl(\sum_{n>N}(n+1)r_n^2\Bigr)^{1/2}.
   \]
   This is additive in \(f\) with **no** factor \(q(\pi)^{-1}\); it is exponentially smaller than the multiplicative pointwise certificate \(\delta_N\). At \(N=N_{\rm pos}(\beta)\): \(\eta_{22}(10)=4.796\times10^{-10}\) versus \(\delta_{22}(10)=0.8206\) (ratio \(1.71\times10^9\)), and \(\eta_{112}(50)=6.969\times10^{-45}\) versus \(\delta_{112}(50)=0.6332\) (ratio \(9.09\times10^{43}\)). It resolves the \(x_*=2.71157\times10^{-3}\) margin by factors \(5.65\times10^6\) at \(\beta=10\) and \(3.89\times10^{41}\) at \(\beta=50\), and resolves \(O(1/n)\) excess margins with no extra modes up to \(n\approx1/(4\eta_N)\) and with a much cheaper adaptive schedule beyond (Tables §2; full minimality certificate at \(\beta=50\)).
3. **Exact-rational certificates (Yi Yu-style workflow).** For \(\beta=50\) an exact-`Fraction` certificate proves \(N_{\rm pos}(50)=N_{\rm tail}(50)=112\): \(\delta_{112}(50)<0.64129<1\), plus 111 explicit rational points \(x_M\in[-1,1]\) with interval-certified \(q_M(x_M)<0\) for every \(M=1,\dots,111\). Two independent checkers pass (exact rational recomputation; directed-rounding Decimal interval arithmetic); 5/5 tampered certificates are rejected by both. Lightweight exact certificates also prove \(N_{\rm tail}=22,45,67,90,135\) and \(q_{N_{\rm pos}-1}(\pi)<0\) at \(\beta=10,20,30,40,60\). High-precision (260-digit) thresholds \(\beta_{\rm fail}(N)\) reproduce report to the printed digits for \(N\le128\) (`NUMERICAL`).
4. **What is still open.** The genuine 4D Wilson target behind Opening 8 - a **volume-uniform** additive truncation lemma for actual intermediate non-Wilson 4D coarse laws, and a proof that the coarse action fits a positive adaptive character class uniformly in torus volume and along the tuning - remains `OPEN`. The additive lemma proved here is for the single-plaquette SU(2) character density; it makes the single-plaquette/tuned-single-plaquette schedule rigorous but is not a 4D Wilson estimate, does not prove `(H2)`, Smith `E`, or any mass gap.

---

## 1. External survey integration and credit

Per report (`the working archive`, checks 97/97 PASS):

- **Yi Yu, Zenodo 25530047** (created 2026-12-22T19:17:53Z; no licence; cite only): exact rational certificates for SU(3) plaquette bounds at \(\beta=6\), with two independent checkers and corruption tests. We adapted only this **verification-package architecture** (rational Taylor/continued-fraction intervals, independent checker, corruption tests, stored exact numerators/denominators). No file was copied; no SU(3) or 4D result is used.
- **rStation papers #2 and #11** (<https://rstation.ai/problems/yang_mills/papers>; AI-generated, unrefereed, no explicit licence; cite only): interval/Bakry-Émery/forced-Hessian claims (`β_W<1/8`, `9/56`) are fixed-spacing strong-coupling statements. They are **not** used as inputs or verified here; our interval checks are self-contained.
- **Shoal** <https://shoal.club/shoal/yang-mills-mass-gap>, issues #8 (V-2) and #11 (V-5); **an external public claim October package**, `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0); **Alpöge-Sussman**, `ethanwsussman/Yang--Mills-LLM-experiment` (no licence; cite only, do not copy); KITP statements 3/4; Goldstein-Guevara `marikgoldstein/qed3-mass-gap` (Apache-2.0), Armstrong `balaban-lean` / `yang-mills-informalization` (Apache-2.0), Hairer humanise (CC-BY-4.0), Francescato Hexagon `2612.00919v3`/`2612.03348v2` (CC-BY-4.0), Smith Zenodo 24094979 (CC-BY-4.0), da Silva Jr Zenodo 25508176 (MIT), One Cube Hexagon `2610.00341v7` (CC-BY-4.0), George Zenodo 23227070 (CC-BY-4.0), Rémondière Zenodo 24287758 (CC-BY-4.0), Maloney Zenodo 24628312 (CC-BY-4.0), arhancanli/yang-mills-mass-gap (no licence; cite only), Nissim arXiv:2510.22788, Misumi arXiv:2612.00849, Shen arXiv:2611.39042, Piazza-Shen arXiv:2610.35286, Meurice arXiv:2612.06189, Pei Zenodo 24122261, bharathsrivats/fisher-lorentz-formalization (Apache-2.0), ColinBundschu/mass-gap (Apache-2.0): all surveyed in report. **No external item supplies a 4D weak-coupling estimate, an additive truncation lemma, or a mass gap.** The single-plaquette positivity asymptotic and the additive L² bound below are proved here from first principles.
- Internal inputs: report, report, report, report, report, report, report, report, report §R4, `research/CHAR_RG_PROOF.md`, `research/R4_TO_BPLOC.md`.

---

## 2. Additive truncation Lemma T (`PROVED`)

### 2.1 Statement and proof

Let \(dg\) be normalized Haar measure on SU(2) and \(\chi_n(\theta)=\sin((n+1)\theta)/\sin\theta\) the character of spin \(n/2\), with \(\int\chi_n\chi_m\,dg=\delta_{nm}/(n+1)\), \(|\chi_n|\le n+1\). Let \(r_n=I_{n+1}(\beta)/I_1(\beta)>0\),
\[
q(\theta)=\frac{e^{\beta\cos\theta}}{c_0(\beta)}=\sum_{n\ge0}(n+1)r_n\chi_n(\theta),
\qquad q_N(\theta)=\sum_{n=0}^N(n+1)r_n\chi_n(\theta).
\]

**Lemma T (additive L² tail).** For every \(N\ge0\), every \(\beta>0\), and every bounded class function \(f\) on SU(2),
\[
\bigl|E_{q_N}[f]-E_q[f]\bigr|
=\Bigl|\int f\,(q_N-q)\,dg\Bigr|
\le \|f\|_\infty\,\eta_N(\beta),
\qquad
\eta_N(\beta):=\Bigl(\sum_{n>N}(n+1)r_n^2\Bigr)^{1/2}.
\tag{T1}
\]
*Proof.* Orthogonality gives
\(\int|q-q_N|^2dg=\sum_{n>N}(n+1)^2r_n^2\int\chi_n^2dg=\sum_{n>N}(n+1)r_n^2=\eta_N^2\).
Since \(dg\) is a probability measure, Cauchy-Schwarz yields
\(|\int f(q_N-q)dg|\le\|f\|_\infty\|q_N-q\|_{L^1}\le\|f\|_\infty\|q_N-q\|_{L^2}\). ∎

**Lemma T' (geometric majorant, `PROVED`).** Since \(c_{n+1}/c_n\le\beta/[2(n+2)]\) (ratio of positive Taylor terms; earlier working reports), one has \(r_{n+1}/r_n\le\beta/[2(n+2)]\le q:=\beta/[2(N+3)]\) for \(n\ge N+1\). If \(q<1\),
\[
\eta_N(\beta)\le \eta_N^{\rm geom}(\beta):=
r_{N+1}\Bigl(\frac{N+2}{1-q^2}+\frac{q^2}{(1-q^2)^2}\Bigr)^{1/2}.
\tag{T2}
\]
Similarly the pointwise/multiplicative tail certificate
\[
\delta_N(\beta):=e^\beta\sum_{n>N}(n+1)^2c_n(\beta)
\le \delta_N^{\rm geom}(\beta):=
e^\beta c_{N+1}\frac{(N+2)^2}{1-q}+\frac{2(N+2)q}{(1-q)^2}+\frac{q(1+q)}{(1-q)^3},
\tag{T3}
\]
with \(q=\beta/[2(N+3)]<1\). (Check indexing: \(c_{N+1+j}\le c_{N+1}q^j\).)

**Lemma T'' (polynomial exactness, `PROVED`).** If \(f=\sum_{n=0}^M f_n\chi_n\) is a character polynomial of degree \(M\le N\), then
\[
E_{q_N}[f]=E_q[f]=\sum_{n=0}^N r_n f_n
\]
exactly. More generally, for any two character polynomials \(\phi,\psi\) with \(\deg(\phi\psi)\le N\),
\(\int\phi\psi\,q_N\,dg=\int\phi\psi\,q\,dg\) exactly. In particular \(E_{q_N}[\chi_1]=E_q[\chi_1]\) for \(N\ge1\) and the \(x_*\)-observable \(E_q[\chi_2]\) (and all Gram entries of characters of degree \(\le N/2\)) is **exactly** independent of truncation for \(N\ge2\).

**Sharpness / no-go for arbitrary bounded functions (`PROVED` counterexample to stronger formulations).** For every \(N,\beta\), equality in the first inequality of (T1) is attained (up to sign) by \(f=\operatorname{sign}(q-q_N)\), which is bounded by 1; hence no bound of the form \(|\int f(q_N-q)|\le\eta\|f\|_\infty\) can beat the \(L^1\) tail uniformly. The pointwise bound \(|\int f(q_N-q)|\le\delta_N\|f\|_\infty\) is much weaker than the additive \(L^1/L^2\) bound: at \(\beta=10,N=22\), \(\delta_N=0.8206\) while \(\eta_N=4.796\times10^{-10}\). The improvement comes from averaging the boundary-layer tail against bounded test functions; it is not available as a pointwise density-ratio improvement.

### 2.2 Quantitative comparison and margins (`NUMERICAL` from `checks_main.py`)

At \(N=N_{\rm pos}(\beta)\), from `tables/lemmaT_eta_vs_delta.csv` (300-digit Decimal, no interval claim except where marked in §3):

| \(\beta\) | \(N_{\rm pos}\) | \(\eta_N\) (additive) | \(\eta_N^{\rm geom}/\eta_N\) | \(\delta_N\) (multiplicative) | \(\delta_N^{\rm geom}/\delta_N\) | \(\delta_N/\eta_N\) | \(x_*/\eta_N\) | \(1/(4\eta_N)\) |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 5 | 10 | 2.897e−5 | 1.00142 | 2.172 | 1.01414 | 7.50e+4 | 9.36e+1 | 8.63e+3 |
| 8 | 16 | 2.657e−7 | 1.00197 | 7.605 | 1.01563 | 2.86e+7 | 1.02e+4 | 9.41e+5 |
| 10 | 22 | 4.796e−10 | 1.00159 | 0.8206 | 1.01234 | 1.71e+9 | 5.65e+6 | 5.21e+8 |
| 15 | 32 | 1.677e−13 | 1.00205 | 5.932 | 1.01402 | 3.54e+13 | 1.62e+10 | 1.49e+12 |
| 20 | 44 | 2.382e−18 | 1.00198 | 1.901 | 1.01305 | 7.98e+17 | 1.14e+15 | 1.05e+17 |
| 30 | 66 | 1.012e−26 | 1.00213 | 3.862 | 1.01329 | 3.82e+26 | 2.68e+23 | 2.47e+25 |
| 50 | 112 | 6.969e−45 | 1.00212 | 0.6332 | 1.01277 | 9.09e+43 | 3.89e+41 | 3.59e+43 |
| 100 | 224 | 2.215e−88 | 1.00222 | 0.5364 | 1.01291 | 2.42e+87 | 1.22e+85 | 1.13e+87 |

Small-\(\beta\) values at \(N=\max(N_{\rm pos},N_{\rm tail})\): \(\beta=1,N=2\): \(\eta=9.746\times10^{-3}\); \(\beta=2,N=4\): \(2.493\times10^{-3}\); \(\beta=3,N=6\): \(5.910\times10^{-4}\); \(\beta=8,N=18\): \(1.089\times10^{-8}\) (`tables/small_beta_eta.csv`; geometric majorant within 0.1% in all rows).

### 2.3 Adaptive schedules and O(1/n) margins (`NUMERICAL`; all inequalities are instances of `PROVED` T1/T2)

**Fixed \(\beta=10\).** Minimal \(N\ge22\) with \(\eta_N\le1/(4n)\) versus \(\delta_N\le1/(4n)\) (`tables/schedule_fixed_beta10.csv`):

| \(n\) | \(N_{\rm additive}\) | extra over \(N_{\rm pos}\) | \(N_{\rm multiplicative}\) | extra over \(N_{\rm pos}\) | modes saved |
|---:|---:|---:|---:|---:|---:|
| 2 | 22 | 0 | 24 | 2 | 2 |
| 8 | 22 | 0 | 25 | 3 | 3 |
| 256 | 22 | 0 | 27 | 5 | 5 |
| 4096 | 22 | 0 | 28 | 6 | 6 |
| 65536 | 22 | 0 | 30 | 8 | 8 |
| 1048576 | 22 | 0 | 31 | 9 | 9 |

**Tuned dyadic tower \(\beta_s=4+(4A)s\), \(A=11\log2/(12\pi^2)\), \(n_s=2^{s+1}\)** (`tables/schedule_tuned_tower.csv`):

| \(s\) | \(\beta_s\) | \(N_{\rm pos}\) | \(N_{\rm additive}\) (extra) | \(N_{\rm mult}\) | saved |
|---:|---:|---:|---:|---:|---:|
| 0 | 4.000 | 8 | 8 (0) | 10 | 2 |
| 10 | 6.575 | 14 | 14 (0) | 20 | 6 |
| 40 | 14.300 | 32 | 32 (0) | 49 | 17 |
| 80 | 24.601 | 54 | 60 (6) | 88 | 28 |
| 120 | 34.901 | 78 | 87 (9) | 126 | 39 |
| 200 | 55.502 | 124 | 142 (18) | 203 | 61 |

asymptotically \(N_{\rm additive}/s\to\alpha_*4A+(\log2-8A)/\mathrm{arsinh}\,\alpha_*=0.6905\ldots\) versus \(N_{\rm mult}/s\sim1.02\ldots\). This strengthens the model-level conclusion of report: with the adaptive additive certificate, \(O(1/n)\) excesses are resolvable with a strictly smaller linear schedule, and no fixed-\(N\) obstruction occurs for this single-plaquette model.

**Scope limit (`PROVED` observation).** T1 is for inserting into the single-plaquette class-functional integral (or a bounded trial Gram matrix). It does not eliminate the \(1/q_A\) denominators in the region-projection conditional forms, where a volume-uniform additive comparison for actual 4D block laws is still missing (`OPEN`; §5).

---

## 3. Rigorous asymptotic theorems for \(N_{\rm pos}\) and \(N_{\rm tail}\)

### 3.1 Debye input and proof status

**Lemma D (two-term uniform Debye; standard Laplace, `PROVED`/outline).** Uniformly for \(\alpha\) in a compact subset of \((0,\infty)\), as \(\beta\to\infty\) with \(\nu=\alpha\beta+O(1)\),
\[
\log I_\nu(\beta)=\beta g(\nu/\beta)-\tfrac12\log(2\pi\beta)-\tfrac14\log\!\bigl(1+(\nu/\beta)^2\bigr)+O(\beta^{-1}).
\tag{D}
\]
This follows from \(I_\nu(\beta)=\frac{(\beta/2)^\nu}{\sqrt\pi\,\Gamma(\nu+1/2)}\int_{-1}^1 e^{\beta t}(1-t^2)^{\nu-1/2}dt\) (real Laplace method with saddle \(t=\alpha/\sqrt{1+\alpha^2}\); the \(O(\beta^{-1})\) term is the usual Watson expansion; or from Olver's uniform asymptotic expansion for \(I_\nu(\nu z)\)). A weaker \(O(\log\beta)\) version is elementary from the positive Taylor series for \(I_\nu\) plus Stirling; that suffices for Theorem A0 below. The refined constants \(C_{\rm odd},C_{\rm even},C_{\rm tail}\) below use (D) and the \(O(\beta^{-1})\) tail approximation; we label them **PROVED-CONDITIONAL on Lemma D**.

**Theorem A0 (leading law, `PROVED` from the elementary \(O(\log\beta)\) rate bound).** There exist explicit constants \(B_0,C,C_2<\infty\) such that for \(\beta\ge B_0\),
\[
\alpha_*\beta-C\log\beta-C_2\le N_{\rm pos}(\beta)\le N_{\rm tail}(\beta)\le \alpha_*\beta+C\log\beta+C_2.
\tag{A0}
\]
*Proof outline.* Upper bound: \(\delta_N(\beta)=e^\beta\sum_{n>N}(n+1)^2c_n\). Ratio bound \(c_{n+1}/c_n\le\beta/[2(n+2)]\) gives geometric control, and the series/Stirling bound \(\log I_{n+1}(\beta)=\beta g(n/\beta)+O(\log\beta)\) (uniform for \(n/\beta\in[1.5,3]\)) gives \(\log\delta_N=\beta(1+g(N/\beta))+O(\log\beta)\). Since \(g(\alpha_*)=-1\) and \(g'(\alpha_*)=-\mathrm{arsinh}\,\alpha_*<0\), choosing \(N=\alpha_*\beta+C\log\beta\) with \(C\) large enough makes \(\delta_N<1\), hence \(q_N>0\) everywhere and \(N_{\rm pos}\le N_{\rm tail}\le N\). Lower bound: let \(N\le\alpha_*\beta-C'\log\beta\). At \(\theta=\pi-y/N\) with \(y\in(\pi,2\pi)\) for even \(N\) (or at \(\theta=\pi\) for odd \(N\)), the boundary-layer representation
\[
q_N(\theta)=q(\theta)-\sum_{k\ge1}a_{N+k}\chi_{N+k}(\theta),
\qquad a_n=(n+1)r_n,
\]
plus the continued-fraction ratio bounds \(t_n=[0;2(n+1)/\beta,2(n+2)/\beta,\ldots]\le\beta/[2(n+1)]\) controls the geometric (alternating) tail. For even \(N\), at \(y\) with \(\sin y<0\), \(\mathrm{Tail}_N= (-1)^{N+1}\frac{N^2r_N}{y}\frac{t}{1+t}\sin y\,(1+o(1))>0\); for odd \(N\), at \(\theta=\pi\), \(\mathrm{Tail}_N=(-1)^{N+1}\frac{N^2r_N t}{1+t}(1+o(1))>0\). In both cases the tail is positive of size \(\exp(\beta(1+g(N/\beta))+O(\log\beta))\gg q(\pi)\sim e^{-2\beta}\beta^{3/2}\), so \(q_N<0\). ∎

**Theorem A1 (refined parity thresholds; `PROVED-CONDITIONAL` on Lemma D).** With \(t=I_{N+2}/I_{N+1}=e^{-\mathrm{arsinh}\,\alpha_*}(1+O(\beta^{-1}))\), \(m_1=|\sin y_*|/y_*=0.2172336282\ldots\), the following equivalences hold as \(\beta\to\infty\):
\[
\begin{aligned}
N\text{ odd:}\quad & q_N>0\ \forall\theta\in[0,\pi] \iff N>T_{\rm odd}(\beta)+O(\beta^{-1}),\\
N\text{ even:}\quad & q_N>0\ \forall\theta\in[0,\pi] \iff N>T_{\rm even}(\beta)+O(\beta^{-1}),\\
& N_{\rm tail}(\beta)=\min\{N\in\mathbb Z_{\ge0}:N>T_{\rm tail}(\beta)+O(\beta^{-1})\},
\end{aligned}
\tag{A1}
\]
where \(T_{\rm odd},T_{\rm even},T_{\rm tail}\) are defined in §0 with constants above. Consequently
\[
N_{\rm pos}(\beta)=\min\bigl\{\text{next odd}>T_{\rm odd}(\beta)+O(\beta^{-1}),\ \text{next even}>T_{\rm even}(\beta)+O(\beta^{-1})\bigr\},
\]
and since \(T_{\rm tail}-T_{\rm even}=(C_{\rm tail}-C_{\rm even})+O(\beta^{-1})=1.2704203476\ldots+O(\beta^{-1})\in(1,2)\) for large \(\beta\), one gets \(N_{\rm tail}(\beta)-N_{\rm pos}(\beta)\in\{0,1,2\}\) for all sufficiently large \(\beta\).

*Derivation of constants.* With \(\nu=N+1\), (D) and \(I_1(\beta)\sim e^\beta/\sqrt{2\pi\beta}\) give
\[
\log r_N=\beta(g(\alpha)-1)-\mathrm{arsinh}\,\alpha-\tfrac14\log(1+\alpha^2)+O(\beta^{-1}),
\quad \alpha=N/\beta,
\]
and (D) for consecutive orders gives \(\log t=-\mathrm{arsinh}\,\alpha+O(\beta^{-1})\). For odd \(N\) at \(\theta=\pi\),
\[
\mathrm{Tail}_N(\pi)=\frac{N^2r_N t}{1+t}(1+O(\beta^{-1})),
\]
so the balance \(\mathrm{Tail}_N(\pi)=q(\pi)\sim\sqrt{\pi/2}\,\beta^{3/2}e^{-2\beta}\) is
\[
\beta(g(\alpha)+1)+2\log N-\tfrac32\log\beta+K_{\rm odd}+O(\beta^{-1})=0,
\]
where \(K_{\rm odd}=-2\mathrm{arsinh}\,\alpha_*-\frac14\log(1+\alpha_*^2)-\log(1+t)-\frac12\log(\pi/2)=K_0\). Linearising \(g(\alpha_*)=-1\), \(g'(\alpha_*)=-\mathrm{arsinh}\,\alpha_*\), and \(2\log N=2\log\beta+2\log\alpha_*+o(1)\) gives \(T_{\rm odd}\). For even \(N\) the worst point is \(y=y_*\) where \(|\sin y|/y\) is maximal, adding \(\log m_1\), giving \(T_{\rm even}=T_{\rm odd}+\log m_1/\mathrm{arsinh}\,\alpha_*\). For \(N_{\rm tail}\) the tail sum is \(\approx N^2r_N\,t/(1-t)\) replacing \(N^2r_N t/(1+t)\), adding \(\log[(1+t)/(1-t)]/\mathrm{arsinh}\,\alpha_*=\log(\mathrm{arsinh}\,\alpha_*)/\mathrm{arsinh}\,\alpha_*\) (identity \((1+t)/(1-t)=\mathrm{arsinh}\,\alpha_*\) at \(t=1/\lambda\), \(\lambda=e^{\mathrm{arsinh}\,\alpha_*}\)), giving \(T_{\rm tail}\). ∎ (Remarks: the \(O(\beta^{-1})\) error is small in the tested range: at \(\beta=40\) the predicted \(T_{\rm even}=88.0223\) versus actual first even passing \(88\), a shift \(-0.0223\); all other tested points lie within \(O(1/\beta)\) of a parity integer. The even/odd threshold difference \(0.98923<1\) implies even \(N\) wins except in a window of fractional width \(1-0.98923=0.01077\) where an odd \(N\) can be smaller; none of the tested \(\beta\ge2\) falls in that window.)

### 3.2 High-precision threshold verification (`NUMERICAL`, 300-digit Decimal)

From `tables/thresholds_asymptotic.csv` (exact \(N_{\rm pos},N_{\rm tail}\) found by parity checks Newton/continued-fraction ratios at 300 digits; values match report/039/043/044/045):

| \(\beta\) | \(T_{\rm even}\) | \(N_{\rm pos}\) | parity | \(T_{\rm tail}\) | \(N_{\rm tail}\) | \(N_{\rm tail}-N_{\rm pos}\) |
|---:|---:|---:|:---:|---:|---:|---:|
| 10 | 20.5705 | 22 | even | 21.8410 | 22 | 0 |
| 15 | 31.8690 | 32 | even | 33.1394 | 34 | 2 |
| 20 | 43.1293 | 44 | even | 44.3997 | 45 | 1 |
| 30 | 65.5949 | 66 | even | 66.8653 | 67 | 1 |
| 40 | 88.0223 | 88 | even | 89.2927 | 90 | 2 |
| 50 | 110.4288 | 112 | even | 111.6993 | 112 | 0 |
| 60 | 132.8221 | 134 | even | 134.0926 | 135 | 1 |
| 80 | 177.5838 | 178 | even | 178.8542 | 179 | 1 |
| 100 | 222.3246 | 224 | even | 223.5950 | 224 | 0 |
| 120 | 267.0521 | 268 | even | 268.3225 | 269 | 1 |
| 150 | 334.1271 | 336 | even | 335.3975 | 336 | 0 |
| 200 | 445.8914 | 446 | even | 447.1618 | 448 | 2 |

**High-precision \(\beta_{\rm fail}(N)\)** (`tables/beta_fail.csv`; 260-digit Decimal, bisection width \(2^{-60}\), values rounded to 15 digits; independent recomputation reproduces report values at every shared \(N\)):
\[
\begin{array}{c|rrrrrrrr}
N & 2 & 4 & 8 & 12 & 16 & 24 & 32 & 48\\\hline
\beta_{\rm fail}(N)&2.43318080605159&3.03813093875579&4.62843453506736&6.32570100707079&8.05706122337208&11.5619674694404&15.0929442329571&22.1887193925702
\end{array}
\]
\[
\begin{array}{c|rrrrrrrr}
N & 64 & 96 & 128 & 1 & 31 & 63 & 127\\\hline
\beta_{\rm fail}(N)&29.3062240164935&43.5705522331305&57.8543023047850&1.04445686210777&14.1650349722831&28.3971400794130&56.9546719886210
\end{array}
\]
Ratios: \(\beta_{\rm fail}(128)/128=0.4519867368\), \(\beta_{\rm fail}(127)/127=0.4484619842\), approaching \(1/\alpha_*=0.4477432047\ldots\); odd \(N\) has minimum at \(\theta=\pi\), even \(N\) at \(\cos\theta\approx-0.9994\) (\(y=N(\pi-\theta)\approx4.3\)). The exact rational certificates of §4 independently pin the threshold pairs at \(\beta=10,20,30,40,50,60\).

---

## 4. Exact-rational certificates (`PROVED` finite claims)

All code is pure Python 3 `fractions.Fraction`; see `certificates.py`, `gen_certs.py`, `quick_certs.py`, `verify_certs.py`.

### 4.1 Full minimality certificate at \(\beta=50\): \(N_{\rm pos}(50)=N_{\rm tail}(50)=112\)

- **Positivity (exact):** Taylor interval for \(c_{113}(50)\) with relative width \(<10^{-45}\), \(e^{50}\) interval, and the geometric majorant (T3) give
  \(\delta_{112}(50)\le 0.6412889\ldots<1\), hence \(q_{112}>0\) on \([0,\pi]\).
- **Negativity of every lower truncation (exact):** for each \(M=1,\dots,111\), an explicit rational point \(x_M\in[-1,1]\) (odd \(M\): \(x_M=-1\); even \(M\): rational near the negative lobe minimum, denominator \(10^4\)) and exact rational intervals for \(c_0,\dots,c_M\) certify the numerator \(N_M(x_M)=\sum_{n\le M}(n+1)c_n U_n(x_M)<0\), so \(q_M(x_M)<0\). 111/111 witnesses verified.
- **Tail certificate minimality:** first tail term at \(N=111\) gives \(\delta_{111}(50)\ge 2.3397>1\).
- Files: `tables/certificate_beta50_N112.json` (108 kB, includes stored exact numerators/denominators); log `logs/verify_certs.log`: Checker A PASS, Checker B PASS, corruption tests 5/5 rejected by A and 5/5 by B. `certificate_beta50_N112.json` has 111 witness entries plus positivity and tail bounds.

### 4.2 Lightweight exact certificates at several \(\beta\)

`tables/quick_certificates.json` (exact `Fraction` intervals; `logs/verify_certs.log` Checker A PASS for all):
\[
\begin{array}{c|rrrrr}
\beta & 10 & 20 & 30 & 40 & 60\\\hline
N_{\rm pos} & 22 & 44 & 66 & 88 & 134\\
N_{\rm tail} & 22 & 45 & 67 & 90 & 135\\
\delta_{N_{\rm tail}}^+ <1 & 0.83070 & 0.40769 & 0.83505 & 0.34171 & 0.24972\\
\delta_{N_{\rm tail}-1}^- >1 & 2.9832 & 1.4979 & 3.0378 & 1.2537 & 1.1105\\
S_{N_{\rm pos}-1}(\pi)<0 & -6.56e{-5} & -9.59e{-9} & -9.81e{-13} & -8.95e{-17} & -2.21e{-26}
\end{array}
\]
where \(S_M(\pi)=\sum_{n=0}^M(-1)^n(n+1)^2c_n(\beta)\) and \(q_M(\pi)=S_M(\pi)/c_0(\beta)\). At \(\beta=20,30,40,60\) the exact positivity certificate is at \(N_{\rm tail}>N_{\rm pos}\); \(q_{N_{\rm pos}}\) positivity there is `NUMERICAL` (high precision), not claimed as exact rational. All listed negative \(S\) bounds are exact rational upper bounds.

---

## 5. What remains OPEN / status ledger

| Item | Status here | Evidence / scope |
|---|---|---|
| \(N_{\rm pos}(\beta)=\alpha_*\beta+c_{\log}\log\beta+O(1)\) with explicit constants and parity rule | `PROVED-CONDITIONAL` on Lemma D (D is standard Laplace; leading O(log β) version `PROVED`) | §3; matches exact high-precision scan \(\beta=10\ldots200\) and rational certificates |
| \(N_{\rm tail}=\alpha_*\beta+c_{\log}\log\beta+C_{\rm tail}+O(\beta^{-1})\), \(N_{\rm tail}-N_{\rm pos}\in\{0,1,2\}\) large β | `PROVED-CONDITIONAL` on D + concentrated tail expansion | §3.1; numerical all \(\beta\in[10,200]\) |
| Additive truncation Lemma T (`T1`,`T2`,`T3`,`T''`) for single-plaquette density | `PROVED` | §2.1; quantitative tables §2.2 |
| Sharpness of \(L^1/L^2\) additive error; failure of pointwise bound to be additive-optimal | `PROVED` counterexample/observation | §2.1; \(\delta_N/\eta_N\sim10^9\) at \(\beta=10\) |
| Adaptive schedules resolving \(O(1/n)\) and \(x_*\) margins in single-plaquette model | `PROVED` inequalities + `NUMERICAL` tables | §2.3; \(N_{\rm add}=22\) for \(n\le2^{20}\) at \(\beta=10\) |
| Exact rational certificates \(\beta=50\) full; \(\beta=10,20,30,40,60\) partial | `PROVED` finite claims; two checkers; corruption tests | §4; `verify_certs.log` |
| High-precision \(\beta_{\rm fail}(N)\), \(N_{\rm pos},N_{\rm tail}\) | `NUMERICAL` (260-300 digit Decimal) | §3.2; `tables/beta_fail.csv`, `thresholds_asymptotic.csv` |
| **Volume-uniform additive truncation Lemma T for actual 4D intermediate non-Wilson block laws; resolution of `(H2)` `O(1/n)` excess and \(x_*\) margin on actual Wilson torus** | **`OPEN`** | T1 is a single-plaquette integral bound; 4D forms contain non-Wilson multi-plaquette tails and \(1/q_A\) conditional denominators; no 4D estimate claimed |
| Actual 4D SU(2) mass gap / Smith `E` / `(H2)` / `BP_loc` | **`OPEN`** | Unchanged; report survey finds no external proof; see `research/R4_TO_BPLOC.md` |
| Put an exact rational positivity certificate at \(\beta=100,N=224\) (beyond quick partial certificates) | `OPEN` (numerical positivity verified; \(\delta_{224}<1\) in high-precision Decimal; fraction Taylor for all \(c_n\) would be larger but feasible) | `thresholds_asymptotic.csv` shows \(N_{\rm pos}=N_{\rm tail}=224\); exact \(\delta^+\) certificate possible by same script with larger rel_digits |

---

## 6. Files and reproduction

All in `the working archive` (pure Python 3 stdlib, no external reads in scripts):
- `su2lib.py` - Decimal \(\pi\), Bessel ratio continued fraction, \(q_N\) evaluation/Newton minimum, exact tail sums, constants.
- `checks_main.py` → `logs/checks_main.log`, `tables/constants.csv`, `tables/thresholds_asymptotic.csv`, `tables/lemmaT_eta_vs_delta.csv`, `tables/schedule_fixed_beta10.csv`, `tables/schedule_tuned_tower.csv`, `tables/small_beta_eta.csv`. Runtime ~35-60 s in this environment (300-digit setting).
- `checks_betafail.py` → `logs/checks_betafail.log`, `tables/beta_fail.csv`. Runtime ~430 s (small-\(N\) full-grid bisections dominate; can be shortened by narrowing brackets).
- `certificates.py` - exact rational Taylor intervals for \(c_n(\beta)\), \(e^\beta\), geometric majorants, exact interval evaluation of \(\sum(n+1)c_nU_n(x)\).
- `gen_certs.py 50` → `tables/certificate_beta50_N112.json` (~68 s).
- `quick_certs.py` → `tables/quick_certificates.json` (~9 s).
- `verify_certs.py` → `logs/verify_certs.log` (~35 s): Checker A (exact Fraction), Checker B (directed-rounding Decimal interval), corruption tests, quick cert checks.
- Exploration/scratch scripts (`explore*.py`, `test_*.py`, `bench_frac.py`, etc.) are kept for audit; not needed for reproduction.

Commands:
```bash
cd the working archive
python3 checks_main.py
python3 quick_certs.py
python3 verify_certs.py
# full certificate was generated by: python3 gen_certs.py 50
# beta_fail table was generated by: python3 checks_betafail.py
```

---

## 7. Public submission status

Submission to the private inbox via `submit_public.py --wave report --slot report` is recorded below after execution (no direct edits to `the public repository`; integrator `ses_d61cdc912ffefxY4f4L6SYnedJ` owns review/commit/push).

- Title: **TBD after submission**
- Dest: `research/report.md`
- Result note: **TBD**

*End of REPORT.md (report).*

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
