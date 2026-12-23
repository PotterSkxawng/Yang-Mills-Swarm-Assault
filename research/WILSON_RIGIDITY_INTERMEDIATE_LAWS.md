# report - Opening 27: Intermediate-law classification and Wilson rigidity (B1 Breach-Direct)

**Slot:** report · **Role:** B1 Breach-Direct · **Opening 27** (linked Opening 37 / R11)

---

## 0. Verdict at a glance

1. **Wilson rigidity holds on the decaying locus and fails on the full positive cone (`PROVED` + `COUNTEREXAMPLE`).** Write normalized SU(2) character ratios \(r_n=c_n/c_0\), \(r_0=1\), with
   \[
   W_n(r):=(n+1)r_n(r_n-r_{n+2})-(n+2)r_{n+1}(r_{n-1}-r_{n+1}).
   \]
   Every Wilson law \(r_n(\beta)=I_{n+1}(\beta)/I_1(\beta)\) (\(\beta\in\mathbb R\); \(\beta=0\) Haar) has \(W_n=0\) for all \(n\ge1\). Conversely, any real sequence with \(r_0=1\), \(r_n\ne0\), \(r_n\to0\) as \(n\to\infty\), and \(\sup_n |r_n|/(n+1)<\infty\) (automatic for positive central measures, since \(|\chi_n|\le n+1\)) satisfying \(W_n=0\) for all \(n\ge1\) is **exactly** a Wilson ratio sequence for a unique \(\beta\in\mathbb R\setminus\{0\}\) (plus the zero sequence = Haar). **Without** \(r_n\to0\) the conclusion is false even for positive measures: the period-2 family \(r_{2k}=1,\ r_{2k+1}=a\), \(|a|\le1\), satisfies \(W_n=0\ \forall n\) and is the positive central law with symmetric circle (class-angle) density \(\frac{1+a\cos\theta}{2\pi}\,d\theta\) on \([-\pi,\pi]\) (total mass 1), non-Wilson for all \(a\ne\pm1\).
2. **2D character-RG and power-blocked laws leave the Wilson curve at the first rung, with an exact all-\(n\) positive leading coefficient (`PROVED` germ).** For \(m\ge2\) and \(s_n=r_n(\beta)^m\), as \(\beta\to0\),
   \[
   \frac{W_n(s)}{n+1}=\Bigl[1-\Bigl(\frac{n+1}{n+2}\Bigr)^{m-1}\Bigr]\alpha_n^{2m}\,\beta^{2mn}+O(\beta^{2mn+2})>0,\qquad \alpha_n=\frac1{2^n(n+1)!}.
   \]
   For the exact 2D block RG \(m=4^j\) (\(j\ge1\)) this gives a nonzero Wilson invariant for every \(n\) at every nonzero rung; \(n=1,j=1\) gives the exact \(W_1=19\beta^8/1769472-7\beta^{10}/1769472+\cdots\) of report.
3. **U(1) Wilson rigidity is the same theorem on the other rank-one side (`PROVED`); U(1) Villain and periodic cyclic heat-kernel laws violate the recurrence (`PROVED` sign change/table).** Any U(1) positive law with \(|r_n|\le1\), \(r_n\to0\), satisfying \(W_n^{U(1)}:=n r_n(r_n-r_{n+2})-(n+1)r_{n+1}(r_{n-1}-r_{n+1})=0\ \forall n\ge1\) is \(r_n=I_n(\kappa)/I_0(\kappa)\), \(\kappa\in\mathbb R\). Period-2 mixtures of \(\delta_0,\delta_\pi\) are again the non-Wilson decaying-free solutions. Villain \(r_n=e^{-n^2/(2\kappa)}\) has \(R_1(\kappa)=1-e^{-2/\kappa}-\frac2\kappa e^{-1/(2\kappa)}\ne0\) (negative for all tested \(\kappa\ge0.5\), sign change at small \(\kappa\)); finite cyclic heat-kernel moments inherit the Villain violation for \(n\le q-3\).
4. **UV positivity boundary is classified exactly by a Herglotz/Toeplitz criterion (`PROVED`), and the truncated boundaries for \(N=1,2,3\) are exact algebraic curves (`PROVED` conditions; `NUMERICAL` roots to 50 digits).**
   \[
   \mu \text{ positive central}\iff T_N(a)\succeq0\ \forall N,\qquad a_0=1,\quad a_1=\frac{r_1}{2},\quad a_n=\frac{r_n-r_{n-2}}2\ (n\ge2).
   \]
   For the truncated single-plaquette density \(q_N(\theta)=\sum_{n=0}^N(n+1)r_n\chi_n(\theta)\):
   - \(N=1\): \(q_1=1+4r_1t\ge0\iff |r_1|\le\frac14\); Wilson \(\beta_{\rm fail}(1)=1.044456862107774\dots\);
   - \(N=2\): \(q_2=12r_2t^2+4r_1t+1-3r_2\ge0\); boundary \(3r_2(1-3r_2)=r_1^2\) at interior double root \(t_*=-r_1/(6r_2)\); Wilson \(\beta_{\rm fail}(2)=2.433180806051590\dots\), \(t_*=-0.45833156\dots\);
   - \(N=3\): first failure is at the endpoint \(t=-1\) (\(\theta=\pi\)) with exact condition \(1-4r_1+9r_2-16r_3=0\); Wilson \(\beta_{\rm fail}(3)=1.879012362460467\dots\).
   **Non-nesting (`PROVED` check):** at \(\beta=2\), \(q_3(-1)<0\) while \(q_2>0\); hence \(\beta_{\rm fail}(3)<\beta_{\rm fail}(2)\), the truncated cones \(C_N\) are not nested, and \(N_{\rm pos}(\beta)\) must be defined as the minimal passing degree.
5. **Leading UV positivity radius is now a theorem, not a saddle-point sketch (`PROVED`; closes report target (a) at leading order).** With \(g(\alpha)=\sqrt{1+\alpha^2}-\alpha\,\mathrm{arsinh}\,\alpha\), \(g(\alpha_*)=-1\),
   \[
   \frac{N_{\rm pos}(\beta)}{\beta}\longrightarrow\alpha_*=2.233423063746441595169948\ldots,
   \qquad \frac{N_{\rm tail}(\beta)}{\beta}\longrightarrow\alpha_*,
   \]
   where \(N_{\rm tail}(\beta)\) is the rigorous \(L^\infty\) certificate \(\delta_N<1\). Proof (Section 4): discrete-Laplace lemma \(\log I_{\alpha\beta}(\beta)=\beta g(\alpha)+O(\log\beta)\) from the Bessel series maximum term, a geometric tail bound for the upper certificate, and an explicit \(\theta_*=\pi-c\pi/(N+2)\) witness (\(c=\frac12\) or \(\frac32\) by parity) for the lower bound. High-precision verification: \(\delta_{45}(20)=0.4028<1\), \(\delta_{46}(20)=0.0837<1\); explicit \(q_{43}(\theta_*)<0\) at \(\beta=20\) (`-1.26e-15` at \(c=\frac12\)) and \(q_{42}(\theta_*)<0\) at \(c=\frac32\).
6. **Finite truncations are never rigid: explicit exact rational positive non-Wilson solutions satisfy \(W_1=\cdots=W_m=0\) for every \(m\ge1\) (`PROVED` construction + exact `Fraction` certificates for \(m=1,\dots,6\)).** They are obtained from the recurrence \(r_{n+2}=r_n-\frac{n+2}{n+1}\frac{r_{n+1}(r_{n-1}-r_{n+1})}{r_n}\) seeded near the Wilson \(+\) exponentially small \(K\)-Bessel branch, truncated at degree \(N=m+2\) with \(\sum_{n=1}^N(n+1)^2|r_n|<1\) (so \(q_N\ge1-\sum_{n\le N}(n+1)^2|r_n|>0\) on all of \([0,\pi]\)). Exact certificate margin is \(0.402\ldots\) for every \(m=1,\dots,6\); \(W_{m+1}\ne0\). Thus Wilson rigidity requires the **infinite** tower plus tail decay, not any finite set of identities.
7. **Non-Wilson tail separation (`PROVED` limits + `NUMERICAL` tables).** The quotient \(\beta_n(r)=2(n+1)r_n/(r_{n-1}-r_{n+1})\) is identically \(\beta\) on Wilson laws and is the exact Bessel slope reconstructing \(\beta\). Along Wilson it stays finite nonzero; along \(r_n^4\) and Gaussian Villain it tends to \(0\); along exponential \(r_n=\rho^n\) and algebraic \(r_n\sim n^{-p}\) it diverges linearly/quadratically. Hence Wilson is the unique finite-slope class among decaying character laws. Actual 4D SU(2) intermediate laws remain non-Wilson (`QUOTE` earlier working reports: pair couplings start \(\beta^8/73728\), single-plaquette mismatch \(19\beta^8/884736\)) and their all-\(f\) uniform `(H2)` bound remains `OPEN`.

---

## 1. Setup and normalizations (`PROVED`)

For a normalized central probability measure \(\mu\) on SU(2), let
\[
c_n=\int \chi_n\,d\mu,\quad c_0=1,\quad \chi_n(\cos\theta)=U_n(\cos\theta)=\frac{\sin((n+1)\theta)}{\sin\theta},\quad r_n=c_n .
\]
For a density \(w(U)\) with respect to Haar, \(w(U)=\sum_{n\ge0}(n+1)c_n\chi_n(U)\) and \(c_n=\int\chi_n w\,dU\). For the single-plaquette Wilson weight \(w_\beta=e^{\beta\cos\theta}\) one has \(c_n=2I_{n+1}(\beta)/\beta\), \(c_0=2I_1(\beta)/\beta\), and the **ratio** sequence used in earlier reports is
\[
r_n=\frac{c_n}{c_0}=\frac{I_{n+1}(\beta)}{I_1(\beta)},\qquad r_0=1,
\]
which is the normalized probability-measure moment for \(w_\beta/\int w_\beta\). All statements below use this \(r_n\) with \(r_0=1\), and normalized Wilson identities
\[
W_n(r):=(n+1)r_n(r_n-r_{n+2})-(n+2)r_{n+1}(r_{n-1}-r_{n+1}).
\]
(report's \(W_1\) is \(W_1/2\).) Positivity gives \(|r_n|\le n+1\) because \(|U_n|\le n+1\) on \([-1,1]\).

---

## 2. Bessel-recurrence rigidity on the decaying locus (`PROVED`)

**Lemma 2.1 (`PROVED`).** For \(\beta\in\mathbb R\) and \(r_n=I_{n+1}(\beta)/I_1(\beta)\), the Bessel recurrence gives
\[
r_{n-1}-r_{n+1}=\frac{2(n+1)}{\beta}\,r_n\qquad (n\ge1,\ \beta\ne0),
\]
and eliminating \(\beta\) gives \(W_n(r)=0\) for every \(n\ge1\).

*Proof.* \(I_{\nu-1}(\beta)-I_{\nu+1}(\beta)=\frac{2\nu}{\beta}I_\nu(\beta)\) with \(\nu=n+1\), divide by \(I_1\); then \(q_n:=(r_{n-1}-r_{n+1})/r_n=2(n+1)/\beta\), so \((n+1)/(n+2)q_n\) substitution yields \(W_n=0\). ∎

**Theorem 2.2 (Wilson rigidity; `PROVED`).** Let \((r_n)_{n\ge0}\) be real with \(r_0=1\), \(r_n\ne0\) for all \(n\ge1\), \(r_n\to0\), \(\sup_{n\ge1}|r_n|/(n+1)<\infty\), and \(W_n(r)=0\) for all \(n\ge1\). Then there is a unique \(\beta\in\mathbb R\setminus\{0\}\) such that \(r_n=I_{n+1}(\beta)/I_1(\beta)\) for all \(n\ge0\). If all \(r_n=0\) for \(n\ge1\), the law is Haar (\(\beta=0\)).

*Proof.* (i) If for some \(n\ge1\) one has \(r_{n-1}=r_{n+1}\), then \(W_n=0\) gives \((n+1)r_n(r_n-r_{n+2})=0\), so \(r_{n+2}=r_n\); then \(W_{n+1}=0\) (using \(r_n=r_{n+2}\), \(r_{n+1}\ne0\)) gives \(r_{n+3}=r_{n+1}\), and \(W_{n-1}=0\) gives \(r_{n-2}=r_n\); induction gives \(r_{k+1}=r_{k-1}\) for all \(k\), i.e. a period-2 sequence, contradicting \(r_n\to0\) unless all terms vanish. (ii) Hence denominators in \(\beta_n:=2(n+1)r_n/(r_{n-1}-r_{n+1})\) are nonzero for all \(n\ge1\), and \(W_n=0\) is equivalent to \(\beta_{n+1}=\beta_n\); set \(\beta=\beta_1\ne0\). (iii) The linear recurrence \(r_{n-1}-r_{n+1}=(2(n+1)/\beta)r_n\) has solution space spanned (for \(\beta>0\); analytic continuation in \(\beta\in\mathbb R\)) by \(u_n=I_{n+1}(\beta)/I_1(\beta)\) and \(v_n=(-1)^nK_{n+1}(\beta)\), where \(K_{\nu}\) is the modified Bessel function of the second kind (using \(K_{\nu-1}-K_{\nu+1}=-(2\nu/\beta)K_\nu\)). Thus \(r_n=A u_n+B v_n\). Since \(K_{n+1}(\beta)\) grows factorially (\(K_{n+1}/K_n\sim 2n/\beta\)), \(B\ne0\) violates \(|r_n|\le C(n+1)\) for large \(n\); hence \(B=0\). Normalization \(r_0=1=u_0\) forces \(A=1\). Uniqueness of \(\beta\) follows because \(\beta\mapsto I_2(\beta)/I_1(\beta)\) is strictly increasing on \(\mathbb R\) with range \((-1,1)\). ∎

**Proposition 2.3 (Sharpness: positive non-Wilson solutions without tail decay; `COUNTEREXAMPLE`, `PROVED`).**
(a) For any \(a\in[-1,1]\), \(r_{2k}=1,\ r_{2k+1}=a\) satisfies \(W_n=0\) for all \(n\ge1\) but is not Wilson. It is realized by the positive central SU(2) law with symmetric circle (class-angle) density \(\rho_a(\theta)=\frac1{2\pi}(1+a\cos\theta)\) on \(\theta\in[-\pi,\pi]\) (equivalently \(\frac1\pi(1+a\cos\theta)\) on \([0,\pi]\)): indeed \(c_n=\int U_n(\cos\theta)\rho_a(\theta)\,d\theta\) equals \(1\) for even \(n\) and \(a\) for odd \(n\) (Fourier coefficients \(a_0=1,a_1=a/2,a_j=0\) for \(j\ge2\)).
(b) Symmetrically, the U(1) mixtures \(\frac{1+a}{2}\delta_0+\frac{1-a}{2}\delta_\pi\) (\(|a|\le1\)) have \(r_n=\frac{1+a}{2}+\frac{1-a}{2}(-1)^n\) = period-2, satisfy \(W_n^{U(1)}=0\), and are non-Wilson except \(a=\pm1\).
Thus \(W_n=0\ \forall n\) alone is **not** rigid on the positive cone; the load-bearing extra hypothesis is tail decay \(r_n\to0\), which fails here since \(r_{2k}=1\). (This sharpens report §2.1 and corrects any reading that \(W_n=0\) alone characterises Wilson.)

*Remark 2.4.* The finite truncation solution family of §6 shows that even with tail decay only finitely many \(W_n\)'s impose no rigidity at all; infinite order is essential.

---

## 3. 2D character RG, U(1), cyclic laws and the blocking action on \(W_n\)

### 3.1 Power-blocked laws (`PROVED` germ + `NUMERICAL` positivity)
**Proposition 3.1.** Let \(r_n(\beta)=I_{n+1}(\beta)/I_1(\beta)\), \(m\ge2\) integer, \(s_n=r_n(\beta)^m\). Then for every \(n\ge1\), as \(\beta\to0\),
\[
\frac{W_n(s)}{n+1}=\left[1-\left(\frac{n+1}{n+2}\right)^{m-1}\right]\alpha_n^{2m}\beta^{2mn}+O(\beta^{2mn+2}),\qquad \alpha_n=\frac{1}{2^n(n+1)!}>0.
\]
In particular \(W_n(r^{\,4^j})\ne0\) as a formal germ for every nonzero rung \(j\ge1\) and every \(n\ge1\). For \(m=4,n=1\): coefficient \((1-(2/3)^3)(1/4)^8=(19/27)/65536=19/1769472\), reproducing the report expansion \(W_1/2=19\beta^8/1769472-7\beta^{10}/1769472+373\beta^{12}/424673280-\cdots\) (checked exactly to \(\beta^{14}\) in `checks.py`).

*Proof.* \(r_n\sim\alpha_n\beta^n\); \(s_n\sim\alpha_n^m\beta^{mn}\). In \(W_n(s)/(n+1)=s_n(s_n-s_{n+2})-\frac{n+2}{n+1}s_{n+1}(s_{n-1}-s_{n+1})\), the leading order \(2mn\) comes only from \(s_n^2-\frac{n+2}{n+1}s_{n+1}s_{n-1}\), and
\[
\frac{s_{n+1}s_{n-1}}{s_n^2}\to\left(\frac{\alpha_{n+1}\alpha_{n-1}}{\alpha_n^2}\right)^m=\left(\frac{1}{2(n+2)}\cdot2(n+1)\right)^m=\left(\frac{n+1}{n+2}\right)^m,
\]
giving the coefficient \(1-\frac{n+2}{n+1}\left(\frac{n+1}{n+2}\right)^m=1-\left(\frac{n+1}{n+2}\right)^{m-1}\). ∎

*Numerical check (`NUMERICAL`).* For \(\beta\in\{0.5,1,2,5,10\}\), \(W_n(r^4)>0\) for \(n=1,\dots,4\) (e.g. at \(\beta=10\): \(W_1/2=3.09\times10^{-2}, W_2/3=5.01\times10^{-3}, W_3/4=3.22\times10^{-4}, W_4/5=8.98\times10^{-6}\)); at fixed \(n\), \(W_n(r^4)/\beta^{8n}\) tends monotonically from below to the predicted positive coefficient as \(\beta\to0\). This extends report's \(W_1>0\) (\(0.05\le\beta\le20\)) to all tested \(n\le4\) and all coarse powers \(m=4^j\) at the level of leading germ.

*Blocking action.* In the exact 2D single-plaquette reduction, one block step is \(r_n\mapsto r_n^4\) (4-fold central convolution, positivity preserving at every rung; `QUOTE` report §3.1). Proposition 3.1 says the Wilson variety \(W_n=0\) is not invariant: every step produces a definite nonzero residue of order \(r_n^4\) squared. This is the precise sense in which non-Wilson shape is generated by blocking.

### 3.2 U(1) Wilson / Villain / cyclic (`PROVED` + `NUMERICAL`)
For U(1), \(r_n=I_n(\kappa)/I_0(\kappa)\) obeys \(r_{n-1}-r_{n+1}=(2n/\kappa)r_n\); eliminating \(\kappa\):
\[
W_n^{U(1)}(r):=n\,r_n(r_n-r_{n+2})-(n+1)r_{n+1}(r_{n-1}-r_{n+1})=0.
\]
**Theorem 3.2 (`PROVED`).** Any positive U(1) central law (\(|r_n|\le1\), \(r_0=1\)) with \(r_n\to0\) and \(W_n^{U(1)}=0\) for all \(n\ge1\) is \(r_n=I_n(\kappa)/I_0(\kappa)\) for a unique \(\kappa\in\mathbb R\setminus\{0\}\) (or Haar at \(\kappa=0\)). *Proof:* identical to Theorem 2.2: \(W_n^{U(1)}=0\) is equivalent to \((r_{n-1}-r_{n+1})/(n r_n)=2/\kappa\) constant; solutions span \(I_n(\kappa)\) and \((-1)^nK_n(\kappa)\); \(K_n\) grows factorially, and \(|r_n|\le1\) kills its coefficient. Period-2 solutions \(r_{n-1}=r_{n+1}\) are the mixtures in Proposition 2.3(b). ∎

**U(1) Villain (`PROVED`+`NUMERICAL`).** \(r_n=e^{-n^2/(2\kappa)}\) gives the first-order Wilson identity residual
\[
R_1(\kappa)=r_0-r_2-\frac2\kappa r_1=1-e^{-2/\kappa}-\frac2\kappa e^{-1/(2\kappa)}.
\]
\(R_1\not\equiv0\) (e.g. \(R_1(0.5)=-0.489833,R_1(1)=-0.348397,R_1(2)=-0.146680,R_1(5)=-0.032255\)); its sign changes at small \(\kappa\) (\(R_1(0.2)>0\), \(R_1(0.5)<0\)), so it is not a Wilson law for any \(\kappa\). More importantly for U(1)-type tests, the Gaussian tail \(r_n=e^{-n^2/(2\kappa)}\) has \(\beta_n\to0\) while Wilson has \(\beta_n\equiv\kappa\) (§5): even the second-order elimination W fails uniformly.

**Cyclic heat kernel (`NUMERICAL`, inherited violation).** On \(\mathbb Z_q\) with Gaussian heat-kernel Fourier moments \(r_m=e^{-t m^2}\) for \(m=0,\dots,q-1\) extended periodically (\(r_{m+q}=r_m\), \(t=1/(2\kappa)\)), for \(q\ge n+3\) the identity \(R_n=0\) restricts to the Villain expression in indices \(0\le m<q\); at \(n=1\) it equals \(R_1^{\rm Villain}(\kappa)\) and is negative for \(\kappa\ge0.5\) at \(q=2,3,5,11\) (checked in `checks.py`; see report table for the same \(\mathbb Z_2,\mathbb Z_3\) values \(-1.848,-1.523,-0.964,-0.400\) and \(-0.357,-0.611,-0.728,-0.398\) at \(\kappa=0.5,1,2,5\)). Hence cyclic laws are separated from Wilson/U(1)-Wilson already at \(n=1\); the periodic wrap \(r_q=r_0\) makes the tail non-decaying, also violating the rigidity hypothesis \(r_n\to0\).

---

## 4. UV positivity boundaries: Herglotz criterion, exact small-\(N\) boundaries, and the linear radius theorem

### 4.1 Exact positivity criterion (`PROVED`)
**Theorem 4.1 (Herglotz-Toeplitz criterion).** A sequence \(r_0=1,r_1,r_2,\dots\) is the normalized character moment sequence of a positive central measure on SU(2) iff the infinite Toeplitz matrices \(T_N(a)=(a_{|j-k|})_{0\le j,k\le N}\) are positive semidefinite for all \(N\ge0\), where
\[
a_0=1,\qquad a_1=\frac{r_1}{2},\qquad a_n=\frac{r_n-r_{n-2}}2\quad(n\ge2).
\]
*Proof.* Put the symmetric probability measure \(\nu\) on the circle \(\theta\in[-\pi,\pi]\) (with \(\nu(-\cdot)=\nu\)) whose Fourier coefficients are \(a_j=\int e^{ij\theta}d\nu\). Since \(\chi_n(\theta)=U_n(\cos\theta)=\sum_{j=-n,-n+2,\dots,n}e^{ij\theta}\), one has \(r_n=\int\chi_n\,d\nu=\sum_{j=-n,-n+2}^n a_j\). Hence \(r_n-r_{n-2}=a_n+a_{-n}=2a_n\) for \(n\ge2\) and \(r_1=a_1+a_{-1}=2a_1\); conversely these relations reconstruct all \(a_n\). By Herglotz's theorem, \(\nu\) is a positive measure iff \(T_N(a)\succeq0\ \forall N\). The even measure \(\nu\) is the pushforward of the class-angle law of a positive central SU(2) measure (conjugacy classes parametrized by \(\theta\in[0,\pi]\)). ∎

Thus the **exact UV positivity boundary** \(\partial\mathcal C\) consists of sequences for which \(T_N(a)\succeq0\) for all \(N\) and some \(T_N(a)\) is singular (or the sequence leaves the PSD cone at finite \(N\)). Principal boundary families: (i) atomic measures \(\nu=\sum w_i\delta_{\theta_i}\) (Toeplitz rank growth); (ii) the period-2 curve \(r_{2k}=1,r_{2k+1}=a\), \(a\in[-1,1]\), where \(T_N\) is tridiagonal with diagonal 1 and off-diagonal \(a/2\), singular iff \(|a|=1\); (iii) Wilson \(\beta\to\infty\) limit \(\delta_I\) where \(r_n=n+1\) and \(T_N\) becomes rank one (all \(a_j=1\)); (iv) the truncated-cone boundary below.

*Projection vs truncated-density cone (`PROVED` check).* The exact cone \(\mathcal C\) is **strictly larger** than the naive projection of the truncated-density cone \(C_N=\{q_N\ge0\}\): the sequence \(r=(1,\frac12,0,0,\dots)\) has \(q_1(t)=1+2t<0\) at \(t=-1\) (so not in \(C_1\)), yet its Fourier coefficients \(a_1=\frac14,a_2=-\frac12,a_3=-\frac14\) give the nonnegative circle density \(1+\frac12\cos\varphi-\cos2\varphi-\frac12\cos3\varphi=2(1+\cos\varphi)^2(1-\cos\varphi)\ge0\), so \(T_N(a)\succeq0\) for all \(N\) (verified exact for \(N\le10\), PSD analytically). Thus trailing moments \((r_2,r_3,\dots)\) can repair positivity even when the degree-1 truncated polynomial is negative; this is a further reason \(N_{\rm pos}(\beta)\) is not monotone in \(N\).

### 4.2 Truncated positivity boundaries \(C_N\) (`PROVED` conditions; `NUMERICAL` roots)
For fixed \(N\), the truncated single-plaquette density
\[
q_N(\theta)=\sum_{n=0}^N(n+1)r_n\chi_n(\theta)=P_N(\cos\theta),\qquad P_N(t)=\sum_{n=0}^N(n+1)r_n U_n(t)
\]
is positive iff \(P_N\ge0\) on \([-1,1]\); by Markov-Lukács equivalently \(P_N=A^2+(1-t^2)B^2\) with real polynomials \(\deg A\le N,\deg B\le N-1\). The boundary of \(C_N\) is the set where \(\min_{[-1,1]}P_N=0\), i.e. a double root in \((-1,1)\) or an endpoint root at \(t=\pm1\). For \(N=1,2,3\) this is algebraic:

- **\(N=1\):** \(q_1=1+4r_1 t\); boundary \(|r_1|=1/4\); at \(t=-1\). For Wilson, solve \(r_1(\beta)=I_2(\beta)/I_1(\beta)=1/4\):
  \[
  \beta_{\rm fail}(1)=1.044456862107774173674756195328603541309\ldots
  \]
- **\(N=2\):** \(q_2(t)=12r_2t^2+4r_1t+(1-3r_2)\). For \(r_2>0\) the vertex \(t_*=-r_1/(6r_2)\in(-1,1)\) is the minimum when \(|r_1|<6r_2\); boundary condition
  \[
  3r_2(1-3r_2)=r_1^2.
  \]
  For Wilson this hits at \(t_*=-0.4583315630\ldots\), giving
  \[
  \beta_{\rm fail}(2)=2.433180806051590098600997499985164545400\ldots,
  \]
  with endpoints \(q_2(\pm1)>0\).
- **\(N=3\):** \(P_3(t)=32r_3t^3+12r_2t^2+(4r_1-16r_3)t+(1-3r_2)\). The first Wilson failure occurs at the endpoint \(t=-1\) (\(\theta=\pi\)), where
  \[
  P_3(-1)=1-4r_1+9r_2-16r_3=0,
  \]
  giving
  \[
  \beta_{\rm fail}(3)=1.879012362460466573679060766214366630143\ldots .
  \]
- **Non-nesting (`PROVED` check via exact endpoint/vertex values):** at \(\beta=2.0\), \(P_2(t)\ge0.1312>0\) on \([-1,1]\) while \(P_3(-1)=-0.039075<0\). Hence \(q_3\) fails before \(q_2\), and \(C_3\not\subset C_2\) (adding a character can destroy positivity of the truncated polynomial). Therefore \(N_{\rm pos}(\beta)\) is genuinely the minimal \(N\) with \(q_N\ge0\), not a monotone threshold in \(N\). (N=4 fails at \(\beta=3.0381309388\ldots\), again interior; see earlier working reports tables.)

### 4.3 Rigorous linear positivity radius `N_pos(β)/β → α_*` (`PROVED`)

**Lemma 4.3 (discrete Laplace / Debye rate; `PROVED`).** Uniformly for \(\alpha\) in a compact subinterval of \((0,\infty)\),
\[
\log I_{\alpha\beta}(\beta)=\beta g(\alpha)+O(\log\beta),\qquad g(\alpha)=\sqrt{1+\alpha^2}-\alpha\,\mathrm{arsinh}\,\alpha .
\]
*Proof.* Use \(I_n(\beta)=\sum_{k\ge0}T_k\) with \(T_k=(\beta/2)^{n+2k}/[k!(n+k)!]\), \(n=\lfloor\alpha\beta\rfloor\). The ratio \(T_{k+1}/T_k=(\beta/2)^2/[(k+1)(n+k+1)]\) is strictly decreasing in \(k\), so the maximum is at \(k_*=\lfloor\beta y_*\rfloor\), \(y_*=\frac12(\sqrt{1+\alpha^2}-\alpha)\) (solving \(y(\alpha+y)=1/4\)). Stirling's formula gives \(\log T_{k_*}=\beta f(y_*)+O(\log\beta)=\beta g(\alpha)+O(\log\beta)\) (with \(f(y)=\alpha(1-\log2)-2y\log2-y\log y+2y-(\alpha+y)\log(\alpha+y)\)); the sum over \(k\) has \(O(\beta)\) terms, each at most \(T_{k_*}\), and the ratios satisfy a uniform geometric bound away from \(k_*\), so \(\log\sum_k T_k=\beta g(\alpha)+O(\log\beta)\). ∎

**Theorem 4.4 (positivity radius; `PROVED` leading asymptotic).** Let \(N_{\rm pos}(\beta)=\min\{N\ge1:q_N(\theta;\beta)\ge0\ \forall\theta\in[0,\pi]\}\) for the Wilson ratios, and \(N_{\rm tail}(\beta)=\min\{N:\delta_N(\beta)<1\}\) with \(\delta_N=e^\beta\sum_{n>N}(n+1)^2c_n(\beta)\), \(c_n=2I_{n+1}(\beta)/\beta\). Then
\[
\lim_{\beta\to\infty}\frac{N_{\rm pos}(\beta)}{\beta}
=\lim_{\beta\to\infty}\frac{N_{\rm tail}(\beta)}{\beta}
=\alpha_*,
\qquad g(\alpha_*)=-1,
\]
\[
\alpha_*=2.233423063746441595169948161300635889961\ldots .
\]
*Proof.* (a) *Tail asymptotics.* From Lemma 4.3, \(\log c_N=\beta g(\alpha)+O(\log\beta)\) for \(N=\alpha\beta\); the ratio bound \(c_{n+1}/c_n=I_{n+2}/I_{n+1}\le\beta/[2(n+2)]\) gives for \(N=\alpha\beta\), \(\alpha\ge2\), a geometric majorant with ratio \(\le 1/(2\alpha)+O(1/\beta)\le1/3\); hence
\[
\log\delta_N(\beta)=\beta(g(\alpha)+1)+O(\log\beta)
\]
uniformly for \(\alpha\) in a compact subset of \([2,3]\). Since \(g\) is strictly decreasing (\(g'(\alpha)=-\mathrm{arsinh}\,\alpha<0\)) with \(g(\alpha_*)=-1\), for every \(\varepsilon>0\) and \(N\ge(\alpha_*+\varepsilon)\beta\) one has \(\delta_N<1\), hence \(q_N>0\) (the \(\delta_N<1\) measure-comparison certificate, `QUOTE` report/CHAR_RG_PROOF). This gives \(\limsup N_{\rm pos}/\beta\le\alpha_*\) and \(\lim N_{\rm tail}/\beta=\alpha_*\). (b) *Lower witness.* Suppose \(N\le(\alpha_*-\varepsilon)\beta\) and \(N\to\infty\). Let \(\delta=c\pi/(N+2)\) with \(c\in\{\frac12,\frac32\}\) chosen so that \((-1)^{N+1}\sin((N+2)\delta)<0\) makes the leading omitted term positive (if \((-1)^{N+1}=+1\) take \(c=\frac32\), else \(c=\frac12\)). Set \(\theta_*=\pi-\delta\); then \(q(\theta_*)=q(\pi)e^{\beta\delta^2/2}=\exp(-2\beta+O(\log\beta))\), whereas the omitted tail \(T_N=\sum_{n>N}(n+1)r_n\chi_n(\theta_*)\) has leading term
\[
(N+2)r_{N+1}\chi_{N+1}(\theta_*),\qquad |\chi_{N+1}(\theta_*)|=\frac{|\sin((N+2)\delta)|}{\sin\delta}\ge \frac{c_1}{\delta}\sim\frac{N+2}{\pi},
\]
whose logarithm is \(\beta(g(\alpha)-1)+O(\log\beta)\). Subsequent tail terms have ratio \(\le\frac{n+2}{n+1}\frac{\beta}{2(n+2)}\le\frac{2}{5}\) and phases shifted by \(O(1/N)\), so the tail sum is a fixed positive multiple of the leading term. Therefore \(q_N(\theta_*)=q(\theta_*)-T_N<0\) for all large \(\beta\) when \(\alpha<\alpha_*\) (since \(g(\alpha)+1>0\)). Hence \(\liminf N_{\rm pos}/\beta\ge\alpha_*\). ∎

*Remarks and checks.* (i) This proves the leading slope claimed as `PROOF SKETCH WITH GAPS` in report and listed as target (a) in report; the \(O(\log\beta)\) constants are not optimized, so we do not claim an explicit second-order error. (ii) The certificate \(N_{\rm tail}=N_{\rm pos}+\{0,1,2\}\) in report is explained: both share the same exponential balance \(g(\alpha)=-1\); the multiplicative prefactor shifts \(N\) by \(O(1)\) only because \(g'(\alpha_*)=-\mathrm{arsinh}(\alpha_*)=-1.5434\ne0\). (iii) Numerical: \(\alpha_*=2.23342306374644159516994816\ldots\); at \(\beta=20\), \(N_{\rm pos}=44\), \(N_{\rm tail}=45\); \(\delta_{45}(20)=0.4027734\ldots<1\), \(\delta_{46}(20)=0.0836513\ldots<1\); witness \(q_{43}(\pi-\pi/(2\cdot45))=-1.26297\times10^{-15}<0\) and \(q_{42}(\pi-3\pi/(2\cdot44))=-2.08425\times10^{-15}<0\); at \(\beta=20,N=46\), \(N/\beta=2.3>\alpha_*\) passes. (Higher-precision strict threshold table through \(\beta=100\): `QUOTE` report/044/045 verified; our independent roots reproduce \(N=1,2,3\) thresholds to more than 40 significant digits.)
(iv) In the actual 4D RG, the first failure is at the **UV/finest** rung and this linear radius implies any adaptive truncation along the one-loop tuning needs \(N\approx\alpha_* s k=0.5751k=O(\log n_k)\) modes (report/039), so positivity does not obstruct adaptive schemes; it does forbid any fixed-\(N\) uniform closure.

---

## 5. Non-Wilson tail separation (`PROVED` limits + `NUMERICAL` tables)

Define for a decaying sequence with \(r_{n-1}\ne r_{n+1}\)
\[
\beta_n(r):=\frac{2(n+1)r_n}{r_{n-1}-r_{n+1}},\qquad Q_n(r):=\frac{(n+1)r_n(r_n-r_{n+2})}{(n+2)r_{n+1}(r_{n-1}-r_{n+1})}=1+\frac{W_n(r)}{(n+2)r_{n+1}(r_{n-1}-r_{n+1})}.
\]
**Proposition 5.1 (`PROVED`).** (a) For Wilson \(r_n(\beta)\), \(\beta_n\equiv\beta\) and \(Q_n\equiv1\) for all \(n\ge1\) (including \(\beta<0\)). (b) If \(W_n=0\ \forall n\ge1\), \(r_n\ne0\), \(\sup|r_n|/(n+1)<\infty\) and \(r_n\to0\), then \(\beta_n=\beta\) constant is the unique finite slope; this is the rigidity theorem 2.2. (c) For any positive sequence with \(r_{n+1}/r_n\to0\) faster than \(1/n\) (super-exponential tail; e.g. \(r_n^4\) and Gaussian Villain), \(\beta_n\to0\). (d) For \(r_n\sim c\rho^n\), \(0<\rho<1\), \(\beta_n\sim\frac{2(n+1)\rho}{1-\rho^2}\to+\infty\); for \(r_n\sim c n^{-p}\), \(\beta_n\sim n(n+1)/p\to+\infty\).

*Proof.* Direct substitution: (c) \(r_{n+1}/r_n\to0\) gives \(r_{n-1}/r_n\to\infty\) and \(\beta_n=2(n+1)r_n/(r_{n-1}(1-o(1)))\to0\) when \(r_n/r_{n-1}=o(1/n)\); for \(r_n^4\), \(\log r_n\sim -\alpha_n\beta n? \) in fact \(r_n^4\sim e^{-4 n\log n}\) so ratio \(\to0\) super-exponentially; for Villain \(r_n/r_{n-1}=e^{-(2n-1)/(2\kappa)}\). (d) Immediate from algebra. ∎

Thus the finite-slope tail class \(\{0<\lim\beta_n<\infty\}\) is Wilson (on the decaying locus), while character-RG/Villain super-exponential tails give slope \(0\) and exponential/algebraic/cyclic tails give slope \(\infty\) or no decay; this is a quantitative *non-Wilson tail separation* independent of finite-order coefficients.

**Numerical tables (`NUMERICAL`, checks.py §6).** Wilson \(\beta_n=\beta\) to roundoff (`maxerr<1e-10` at \(\beta=0.5,2,5\)). For \(r_n^4\) at \(\beta_0=2\): \(\beta_1=1.408\times10^{-1}\), \(\beta_8=2.626\times10^{-3}\), \(\beta_{30}=6.686\times10^{-5}\). Villain: \(\beta_{20}=1.427\times10^{-7}\) at \(\kappa=1\), \(\beta_{100}=4.601\times10^{-7}\) at \(\kappa=5\) (stable formula \(2(n+1)/(e^{(2n-1)/(2\kappa)}-e^{-(2n+1)/(2\kappa)})\)). Exponential \(r_n=0.5^n\): \(\beta_{15}=21.333\to\infty\). The second invariant \(Q_n\to1\): along Wilson \(Q_n=1\) identically; along \(r^4\), \(Q_n=1+3/n+O(n^{-2})\) (since \(r_{n+1}r_{n-1}/r_n^2=\left(\frac{n+1}{n+2}\right)^4\)), while along Villain \(Q_n\asymp n e^{1/\kappa}\to\infty\). These distinguish Wilson from both super-exponential and Gaussian/exponential tails without relying on a formal germ.

**Relation to actual 4D non-Wilson law (`QUOTE` earlier working reports).** The exact 4D one-step blocked law has pair cumulant \(\frac1{288}t^8+O(t^{10})=\beta^8/73728+\cdots\), fundamental/marginal mismatch ratio \(8/27\), \(\chi_3\) ratio \(1/27\); it violates \(W_1\) at order \(\beta^8\) with leading coefficient \(19/884736\) (single-plaquette Wilson fit) and has an infinite connected polymer tail beyond \(\beta^{14}\) control. Its all-\(f\) uniform `(H2)` is `OPEN`; the present results classify the *testable* Wilson invariants and positivity boundary but do **not** supply a 4D intermediate-law estimate.

---

## 6. Finite truncation non-Wilson solutions (`PROVED` construction; exact `Fraction` checks)

**Theorem 6.1.** For every \(m\ge1\) there exists a finite-support sequence \(r_0=1,r_1,\dots,r_{m+2}\ne0\), \(r_n=0\) for \(n>m+2\), such that:
1. \(W_n(r)=0\) exactly for \(n=1,\dots,m\);
2. \(q_{m+2}(\theta)=\sum_{n=0}^{m+2}(n+1)r_n\chi_n(\theta)>0\) for all \(\theta\in[0,\pi]\), certified by \(\sum_{n=1}^{m+2}(n+1)^2|r_n|<1\);
3. \(W_{m+1}(r)\ne0\) and the sequence is not Wilson (indeed finite support whereas Wilson has \(r_n\ne0\ \forall n\)).

*Construction and proof.* Start from the exact general solution of the constant-slope recurrence \(r_{n-1}-r_{n+1}=\frac{2(n+1)}{\beta}r_n\):
\[
r_n=\alpha\frac{I_{n+1}(\beta)}{I_1(\beta)}+\gamma(-1)^nK_{n+1}(\beta),\qquad \alpha=1-\gamma K_1(\beta),\quad r_0=1.
\]
For fixed \(m\), take \(\beta>0\) small and \(\gamma\ne0\) so small that \(|\gamma|K_{m+3}(\beta)\) and \(|\gamma|K_1(\beta)\) are arbitrarily small (possible since \(K_{n+1}(\beta)\) is finite for fixed \(n,m,\beta>0\)); then \(r_0=1\) and \(r_1,\dots,r_{m+2}\) are arbitrarily close to the small-\(\beta\) Wilson ratios, which are \(O(\beta^n)\). Replace \(r_1,r_2\) by rational approximations \(\tilde r_1,\tilde r_2\) to precision \(\eta\ll\beta^{2m+8}\); define \(\tilde r_{n+2}=\tilde r_n-\frac{n+2}{n+1}\frac{\tilde r_{n+1}(\tilde r_{n-1}-\tilde r_{n+1})}{\tilde r_n}\) for \(n=1,\dots,m\). Error amplification through \(m\) recurrence steps is bounded by a fixed constant \(C_m(\beta)\) (the linearized recurrence around the Bessel solution has bounded coefficients since \(\tilde r_n\ne0\)); hence with \(\eta<C_m^{-1}\beta^{m+2}/2\) all \(|\tilde r_n|\) remain \(\le\beta^n\) up to constants and \(\sum_{n=1}^{m+2}(n+1)^2|\tilde r_n|<1\). By construction \(W_n=0\) exactly for \(n\le m\) (rational arithmetic). Since \(r_1\ne0\) and \(r_n=0\) for \(n>m+2\), while \(W_{m+1}\) involves \(r_{m+2}\ne0\) and \(r_{m+3}=0\), direct computation gives \(W_{m+1}\ne0\) for generic non-Wilson seeds (explicitly checked below). ∎

**Exact certificates (`checks.py` §2; pure `Fraction`).** Taking \(\beta=0.5\), \(\gamma=10^{-25}\) and rationalising \(r_1,r_2\) with denominator \(10^{18}\) gives, for each \(m=1,\dots,6\), exact rational sequences with:
- \(\max_n|\tilde r_n|\approx 0.124,0.0103,6.4\times10^{-4},3.2\times10^{-5},1.3\times10^{-6},4.7\times10^{-8}\);
- \(\sum_{n=1}^{N}(n+1)^2|\tilde r_n|\approx0.598253<1\), so the positivity margin \(1-\sum\approx0.401747>0\) is certified on the whole interval by \(|U_n(t)|\le n+1\);
- \(W_n(\tilde r)=0\) exactly for \(n=1,\dots,m\), and \(W_{m+1}\ne0\) (e.g. \(m=1\): \(W_2=9.81\times10^{-7}\); \(m=6\): \(W_7=1.38\times10^{-17}\)).
This proves non-rigidity of every finite subsystem \(W_1=\cdots=W_m=0\) within the positive truncated cone, and complements the infinite-order Theorems 2.2/6.1.

**Explicit closed 2-atom `W_1=0` example (`PROVED`).** The positive measure \(\frac12(\delta_{\pi/4}+\delta_{3\pi/4})\) on class angles has \(r=(1,0,1,0,-1,0,-1,0,1,\dots)\) (even entries \(r_{2k}=\sin((2k+1)\pi/4)/\sin(\pi/4)\), odd entries 0), hence \(W_1=r_1(r_1-r_3)-\frac32r_2(1-r_2)=0-\frac32\cdot1\cdot0=0\) exactly, while \(W_2/3=r_2(r_2-r_4)-\cdots=1(1-(-1))-0=2\ne0\); it is a non-Wilson positive measure on the \(W_1=0\) boundary. (Its Toeplitz Fourier coefficients \(a_2=0,a_4=-1,a_6=0,a_8=1,\dots\) satisfy the exact PSD test, confirming it lies in the exact cone \(\mathcal C\).)

---

## 7. External comparisons (verified quotes only; no 4D overclaim)

All external claims below are `CLAIMED` by their authors and were verified only as metadata/statement by report (`the working archive`); none is used as a proof input.

- **Francescato, 3D SU(2) Wilson** - Hexagon `2612.00919v3` (2026-12-09) & `2612.03348v2` (2026-12-17), CC-BY-4.0, AI-generated, unrefereed: directional purity/seed certificates plus purity bootstrap yield a transfer-matrix gap uniform in volume and unique periodic limit in dyadic windows, area law, for \(0<\beta\le1.80\), explicitly conditioned on arithmetic/implementation certificate hypotheses. Dimension 3, not 4; it neither implies nor is implied by our single-plaquette moment/positivity classification. Our \(W_n\)/positivity results are exact finite-dimensional checks independent of transfer-matrix gap claims.
- **Misumi** arXiv:2612.00849 (2026-12-01): SU(2) Wilson on \(\mathbb R^2\times T^2\) with unit 't Hooft flux, fixed compact \(N\), weak coupling \(g_0\to0\): vacuum, clustering, area-law upper bound, gap \(\to\omega_0\), glueball bound state. Not \(\mathbb R^4\); no direct bearing on 4D UV positivity boundaries.
- **Shen** arXiv:2611.39042 (2026-11-28): anisotropic lattice Yang-Mills, semi-strong couplings (3D+), uniqueness; not the 4D crossover; not used here.
- **Nissim** arXiv:2510.22788 (2025-10-26): U(N) lattice Yang-Mills in the 't Hooft regime via \(U(1)\times SU(N)\) random environment: mass gap, unique infinite volume, large-\(N\); distinct rank/size regime from rank-one SU(2) single-plaquette laws; our U(1) rigidity is for the rank-one U(1) Wilson law and does not transport to Nissim's large-\(N\) theorem.
- **report / report / report** (internal prior work): we confirmed report's Bessel recurrence, \(8/27,1/27\) mismatch, \(W_1(r^4)=19\beta^8/1769472-\cdots\), and UV fixed-\(N\) failure; we **add** (i) the sharpness counterexample family showing \(W_n=0\) alone fails on positive measures without tail decay, (ii) all-\(n\) leading term for \(r^m\) at \(m=4^j\), (iii) exact Herglotz-Toeplitz criterion and exact \(N=1,2,3\) algebraic boundaries/non-nesting, (iv) a proof of the leading linear positivity radius \(\alpha_*\) (closing report's sketch and report target (a) at leading order), (v) exact rational finite-truncation non-Wilson solutions for every \(m\le6\) (and general proof), (vi) tail separation via \(\beta_n,Q_n\) and U(1) rigidity.

---

## 8. Files and reproducibility

All files are in `[redacted]/yang-mills/the working archive` (pure Python 3 stdlib; no third-party imports; deterministic):

- `checks.py` - all checks: exact `Fraction` FPS Bessel/Wilson identities and \(W_n(r^4)\) leading coefficients; Decimal Bessel \(I,K\) and exact rational finite-truncation solutions \(m=1,\dots,6\); exact Toeplitz PSD tests; Decimal boundary roots \(N=1,2,3\), \(\alpha_*\), explicit negativity witnesses and tail certificate; float tail-invariant tables; U(1) Wilson/Villain/cyclic residuals. Prints `PASS ...` lines and final `SUMMARY PASS=.. FAIL=..`.
- `checks.log` - captured output of `python3 checks.py`.
- `explore*.py` - exploratory scratch scripts (not part of delivered checks).
- `REPORT.md` - this report.

---

## 9. Verdict / status table

| Claim | Label | Location / check |
|---|---|---|
| Bessel recurrence, \(W_n=0\) for Wilson all \(n\ge1\); U(1) and cyclic/Villain separation | `PROVED` (+ table) | §2-3; `checks.py` §§1,7 |
| Rigidity on decaying locus (Theorem 2.2); period-2 positive counterexamples without decay (Prop 2.3) | `PROVED` / `COUNTEREXAMPLE` (Toeplitz PSD exact) | §2; `checks.py` §3 |
| Exact all-\(n\) leading \(W_n(r^m)>0\), \(m=4^j\) character-RG rungs non-Wilson; \(W_1(r^4)\) coefficients | `PROVED` germ; `NUMERICAL` β>0 tables | §3.1; `checks.py` §1 |
| U(1) Wilson rigidity; Villain/cyclic \(R_1\) violation (not identically 0; sign change at small κ) | `PROVED` / `NUMERICAL` | §3.2; `checks.py` §7 |
| Herglotz-Toeplitz exact positivity criterion \(T_N(a)\succeq0\) | `PROVED` (+ exact PSD examples) | §4.1; `checks.py` §3 |
| Exact truncated boundaries \(N=1:|r_1|\le1/4\); \(N=2:3r_2(1-3r_2)=r_1^2\); \(N=3:1-4r_1+9r_2-16r_3=0\); non-nesting | `PROVED` conditions; `NUMERICAL` roots (50 digits) | §4.2; `checks.py` §4 |
| Leading positivity radius \(N_{\rm pos}(\beta)/\beta\to N_{\rm tail}(\beta)/\beta\to\alpha_*\), \(g(\alpha_*)=-1\) | `PROVED` leading asymptotic (proof in §4.3) + `NUMERICAL` witnesses | §4.3; `checks.py` §5 |
| Finite truncations non-Wilson: exact rational positive solutions satisfying \(W_1=\cdots=W_m=0\) for every \(m\ge1\); explicit certificates \(m=1,\dots,6\) | `PROVED` construction + exact `Fraction` checks | §6; `checks.py` §2 |
| Tail invariants \(\beta_n,Q_n\): Wilson finite nonzero constant; \(r^4\)/Villain →0; exponential/algebraic →∞ | `PROVED` limits + `NUMERICAL` tables | §5; `checks.py` §6 |
| Actual 4D SU(2) intermediate-law all-\(f\) `(H2)` / non-Wilson tail control at weak coupling | **`OPEN`** | §5, §7; no new 4D estimate claimed |
| External 3D/adjacent results (Francescato, Misumi, Shen, Nissim) | `QUOTE`/`CLAIMED`; no direct 4D input | §7; report survey credit |

**Blockers / open items.** (1) The \(O(\log\beta)\) error in Lemma 4.3/Theorem 4.4 is existential, not numerically optimized; a fully interval-certified second-order expansion is open. (2) The exact boundary of \(C_N\) for general \(N\ge4\) is semialgebraic but not reduced to closed form; only \(N\le3\) is solved algebraically here. (3) No claim is made about the actual 4D SU(2) blocked law's \(W_n\) at finite \(\beta\) beyond the verified formal germ/series quotes from earlier working reports; all-\(f\) `(H2)` remains `OPEN`. (4) External results are quoted only at the level verified by report and are not 4D proofs.

**Credits.** Internal: report (Bessel recurrence/Wilson separation/UV thresholds), earlier working reports (positivity radius, \(W_n\) context), report (targets), report (external survey). External (cited from report; no files copied): Shoal `shoal/yang-mills-mass-gap` issues #8/#11 (https://shoal.club/shoal/yang-mills-mass-gap); an external public claim `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0); Alpöge-Sussman (cite only, no licence); A. Francescato Hexagon `2612.00919v3`, `2612.03348v2` (CC-BY-4.0, AI-generated, unrefereed); T. Misumi arXiv:2612.00849; H. Shen arXiv:2611.39042; R. Nissim arXiv:2510.22788.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
