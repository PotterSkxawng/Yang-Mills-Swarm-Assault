# earlier report - R11 Bessel-recurrence Wilson-curve rigidity: classification, singular counterexamples, finite truncations, and blocking action

**Slot:** earlier report · **Opening 37 / R11** · **Role:** B3 Breach-Constructive/Adversarial
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `QUOTE`, `COUNTEREXAMPLE`, `CLAIMED`, `OPEN`.
**Checks:** `checks.py` (pure Python 3 stdlib, exact `Fraction` + float); `logs/checks.log`; **SUMMARY PASS=145 FAIL=0**.

---

## 0. Verdict at a glance

1. **Unconditional rigidity `W_n=0 ∀n ⇒ Wilson` is `COUNTEREXAMPLE` for positive class measures on SU(2).** The one-parameter family
   \[
   \mu_a=\frac{1+a}{2}\,\delta_I+\frac{1-a}{2}\,\delta_{-I},\qquad a\in[-1,1],
   \]
   has character moments \(M_n=\int\chi_n\,d\mu_a=\frac{1+a}{2}(n+1)+\frac{1-a}{2}(-1)^n(n+1)\), hence ratios
   \[
   r_{2k}=1,\qquad r_{2k+1}=a,\qquad k\ge0,
   \]
   and satisfies **`W_n(r)=0` for every `n≥1` and every `a`** (`PROVED` algebraically + exact checks `n≤20`, `a∈{-1,-1/2,0,1/3,1,2}`). The cleanest case is \(a=0\): \(\mu=\frac12(\delta_I+\delta_{-I})\), \(r=(1,0,1,0,\dots)\). For finite \(\beta\), no \(a\) gives a Wilson law; \(a=1\) is only the \(\beta=+\infty\) pointwise limit of Wilson coefficients, \(a=-1\) is \(\delta_{-I}\).

2. **Rigidity IS true in the generic/no-zero branch, and hence for (non-atomic) Wilson-type single-plaquette laws (`PROVED` under `r_n≠0 ∀n`).** Let \(\mu\) be a conjugation-invariant positive probability measure on SU(2), \(M_n=\int\chi_n\,d\mu\), \(r_n=M_n/(n+1)\), \(r_0=1\). If \(r_n\ne0\) for all \(n\ge1\) and \(W_n(r)=0\) for all \(n\ge1\), then either
   - **Wilson curve:** \(r_n=I_{n+1}(\beta)/I_1(\beta)\) for some real \(\beta\ne0\) (with Haar \(r_n=0\), \(n\ge1\), at \(\beta=0\)), or
   - **exceptional two-centre segment:** \(r_{2k}=1,\ r_{2k+1}=a\) with \(0<|a|\le1\), i.e. \(\mu_a\).
   The proof is a two-line recurrence: \(q_n=(r_{n-1}-r_{n+1})/r_n\) obeys \(q_{n+1}=\frac{n+2}{n+1}q_n\), so \(q_n=2(n+1)/\beta\); the general solution is \(r_n=A I_{n+1}(\beta)+B(-1)^nK_{n+1}(\beta)\), positivity gives \(|r_n|\le1\), and \(K_{n+1}(\beta)\to\infty\) forces \(B=0\). The case \(q_1=0\) gives \(r_{2k}=1,r_{2k+1}=a\), and saturation of \(|U_2(x)|\le3\) forces support on \(\{\pm1\}\).

3. **Consequence: absolute-continuity/genericity repair.** For a single-plaquette law with an \(L^1\) class density (in particular any bounded-action Wilson/blocked-weight law with density), atoms are excluded and \(M_n\to0\) (Riemann-Lebesgue); the exceptional family has \(r_{2k}=1\not\to0\), so it is excluded. Hence under `r_n≠0 ∀n`, \(W_n=0\ \forall n\) forces the single-plaquette law to be Wilson (parameter \(\beta\in\mathbb R\); \(\beta\ge0\) in the ferromagnetic convention). **Residual gap (`OPEN`, bounded impact):** classification of possible interior zeros \(r_k=0\) for \(k\ge2\) is not fully proved; see §2.4 (the only bounded explicit candidate is the alternating pattern, which fails positivity unless \(a=0\)).

4. **Finite truncations never suffice (`PROVED` exact for every \(N\)).** For every finite \(N\ge1\) there are positive \(L^1\) class densities that are non-Wilson and satisfy `W_1=…=W_N=0` exactly. Explicit rational family: \(m=\lceil(N+2)/2\rceil\), small rational \(a>0\) (e.g. \(a=1/(2B_m+1)\), \(B_m=\frac23m(m+1)(2m+1)\)), set \(r_{2j-1}=a\) for \(1\le j\le m\) and \(r_n=0\) otherwise. Then the density \(f(U)=1+\sum_{j=1}^m(2j)a\,\chi_{2j-1}(U)\) satisfies \(f\ge\frac12>0\) on SU(2) (exact bound \(|U_n|\le n+1\)), `W_1=…=W_{2m-2}=0` (so `W_1=…=W_N=0`), and `W_{2m-1}=2m\,a^2\ne0`. For \(N=2\): \(r=(1,\frac1{32},0,\frac1{32},0,\dots)\), density \(f(\cos\theta)=1+\cos^3\theta-\frac38\cos\theta\ge\frac38>0\), `W_1=W_2=0`, `W_3=1/256`. Numeric perturbation of the \(\beta=1\) Wilson law for \(N=1,\dots,6\) gives the same conclusion with density minimum \(\approx0.326>0\) (`NUMERICAL`).

5. **Blocking action on `W_n` (`PROVED` exact germs; `NUMERICAL` positivity across \(\beta\)).**
   - **2D SU(2) character/central convolution** \(r_n\mapsto r_n^k\) (block factor \(k=4\) for 4-plaquette convolution): for \(k\ge2\),
     \[
     W_1(r^k)=\bigl(4^{-2k}-\tfrac32\,24^{-k}\bigr)\beta^{2k}+O(\beta^{2k+2}),
     \qquad
     W_n(r^k)=(n+1)c_n^{2k}\Bigl[1-\bigl(\tfrac{n+1}{n+2}\bigr)^{k-1}\Bigr]\beta^{2kn}+O(\beta^{2kn+2}),\quad n\ge2,
     \]
     with \(c_n=1/(2^n(n+1)!)\). Both coefficients are **strictly positive for every \(k\ge2,n\ge1\)**. For \(k=4\): \(W_1=\frac{19}{1769472}\beta^8-\frac{7}{1769472}\beta^{10}+\frac{373}{424673280}\beta^{12}-\frac{155}{1019215872}\beta^{14}+\cdots\) (matches earlier report through \(\beta^{14}\)); \(W_2\) starts at \(\beta^{16}\) with \(37/2348273369088\). So the zero set `{W_n=0}` is **not preserved by blocking**: blocking a Wilson law leaves the Wilson curve at every finite rung with positive \(W_n\).
   - **4D exact one-step blocked law (new exact germ, `PROVED` as formal series):** using the corrected one-step coarse character expectations \(E[\chi_1],E[\chi_2],E[\chi_3]\) of earlier report/earlier report (`QUOTE`/`PROVED` there),
     \[
     W_1^{4D}=\frac{19}{1769472}\beta^8-\frac{7}{1769472}\beta^{10}+\frac{1183}{424673280}\beta^{12}+O(\beta^{14}),
     \]
     while the 2D rung-1 law has \(+\frac{373}{424673280}\beta^{12}\). They agree through \(\beta^{10}\) and first differ at \(\beta^{12}\) by \(\frac{1}{524288}\beta^{12}\). Both leading germs are positive, so the coarse 4D blocked law is non-Wilson already at \(W_1\).
   - **Exceptional segment is invariant:** under convolution, \(r_{2k}=1,r_{2k+1}=a\) maps to \(r_{2k}=1,r_{2k+1}=a^k\in[-1,1]\); \(\mu_a * \mu_b=\mu_{ab}\) on the centre \(\{\pm I\}\). Haar \(r=0\) is fixed; finite-\(\beta\) Wilson maps off `{W=0}`. Fixed points on the segment are \(a=0\), \(a=1\) always, and \(a=-1\) when \(k\) is odd (for the block factor \(k=4\), \(a=-1\mapsto1\) is not fixed).
   - Numeric grid \(\beta\in[0.05,20]\): \(W_n(r^4)>0\) for \(n=1,2,3,4\); dyadic tower rungs \(j\ge1\) at \(\beta_0=1,2,10\) all have \(W_1>0\) (`NUMERICAL`, `logs/checks.log` §6).

6. **Usage for the campaign (`ASSESSMENT`).** \(W_n\) is a sharp *single-plaquette* diagnostic distinguishing Wilson form from U(1) Villain, cyclic \(Z_q\), 2D character-RG and 4D one-step blocked laws. It is **not** a blocking-invariant pinning/H2 tool: every actual blocked law necessarily leaves the Wilson curve, so imposing \(W_n=0\) fails along the tower. \(W_n=0\) is dimension-blind (3D and 4D SU(2) Wilson single-plaquette laws share \(e^{\beta\cos\theta}\) and the same identities), so it cannot distinguish 3D/large-\(N\) adjacent results from 4D. **Recommendation:** close R11 as a solved/refuted algebraic classification; do not route it to `(H2)`; actual 4D SU(2) `(H2)_diag`, `E`, and mass gap remain `OPEN`.

---

## 1. Setup and notation

For SU(2) characters \(\chi_n(U)=U_n(\cos\theta)=\sin((n+1)\theta)/\sin\theta\) (orthonormal in \(L^2(SU(2))\), dimension \(d_n=n+1\), \(\chi_n(I)=n+1\)). A positive class single-plaquette law is a conjugation-invariant probability measure \(\mu\) on SU(2); it pushes to a positive probability measure \(\rho\) on \([-1,1]\) with
\[
M_n:=\int_{SU(2)}\chi_n(U)\,d\mu(U)=\int_{[-1,1]}U_n(x)\,d\rho(x),\qquad M_0=1,\qquad |M_n|\le n+1.
\]
Define the **dimension-normalized ratio**
\[
r_n:=\frac{M_n}{n+1},\qquad r_0=1.
\]
For the Wilson weight \(w_\beta(U)=e^{\beta\cos\theta}=\sum_{n\ge0}(n+1)c_n\chi_n(U)\), \(c_n=\frac{2I_{n+1}(\beta)}{\beta}\), one has \(M_n=(n+1)c_n/c_0\) and \(r_n=I_{n+1}(\beta)/I_1(\beta)\). **Important positivity fact:** \(|M_n|\le n+1\) gives \(|r_n|\le1\) for every positive law; equivalently the Chebyshev moment matrix \(G_{mn}=\int U_mU_n\,d\rho=\sum_{j=0}^{\min(m,n)}M_{m+n-2j}\) is PSD. (This factor \(n+1\) is the main new bookkeeping point relative to earlier report's \(r_n=c_n/c_0\).)

Define, as in earlier report,
\[
W_1(r):=r_1(r_1-r_3)-\frac32 r_2(1-r_2),\qquad
W_n(r):=(n+1)r_n(r_n-r_{n+2})-(n+2)r_{n+1}(r_{n-1}-r_{n+1})\quad(n\ge2).
\]

## 2. Rigidity classification and counterexample

### 2.1 Bessel recurrence and `W_n` identity (`PROVED`)

For real \(\beta\ne0\), \(I_{n+1}\) satisfies \(I_{n}-I_{n+2}=\frac{2(n+1)}{\beta}I_{n+1}\); dividing by \(I_1\) gives
\[
r_{n-1}-r_{n+1}=\frac{2(n+1)}{\beta}\,r_n,\qquad n\ge1,\qquad q_n:=\frac{r_{n-1}-r_{n+1}}{r_n}=\frac{2(n+1)}{\beta}.
\]
Eliminating \(\beta\) between \(n\) and \(n+1\) gives \(W_n(r)=0\) for every \(n\ge1\). Exact `Fraction` series check: `W_1,…,W_6` vanish through \(\beta^{24}\) (`logs/checks.log` §1).

### 2.2 Counterexample to unconditional rigidity (`COUNTEREXAMPLE`)

Take \(\mu_a=\frac{1+a}{2}\delta_I+\frac{1-a}{2}\delta_{-I}\) on SU(2), \(a\in[-1,1]\). Since \(\chi_n(I)=n+1\) and \(\chi_n(-I)=(-1)^n(n+1)\),
\[
M_n=(-1)^n\text{ mix}=\frac{1+a}{2}(n+1)+\frac{1-a}{2}(-1)^n(n+1)\ \Longrightarrow\ r_n=\begin{cases}1,&n\text{ even}\\ a,&n\text{ odd.}\end{cases}
\]
Then \(W_1=a(a-a)-\frac32\cdot1(1-1)=0\), and for \(n\ge2\), \(r_{n+2}=r_n\) and \(r_{n+1}=r_{n-1}\), so both terms of \(W_n\) vanish. Checked exactly for \(a\in\{-1,-\frac12,0,\frac13,1,2\}\) through \(n=20\). For \(a=0\): \(r=(1,0,1,0,\dots)\) is the nonzero periodic solution. Positivity requires \(|a|\le1\): for \(a=\pm6/5\) the exact Chebyshev moment matrix \(G^{(3)}\) has a negative principal minor (`logs/checks.log` §3). **Hence Wilson-curve rigidity `W_n=0 ∀n ⇒ Wilson` is false on all positive class measures.**

### 2.3 Rigidity in the no-zero branch (`PROVED`)

Assume \(r_n\ne0\) for every \(n\ge1\) and \(W_n(r)=0\) for every \(n\ge1\). Then \(q_n\) is defined for all \(n\ge1\), and \(W_n=0\) is exactly \(q_{n+1}=\frac{n+2}{n+1}q_n\), so
\[
q_n=\frac{n+1}{2}q_1.
\]
- If \(q_1=0\): \(r_{n+1}=r_{n-1}\), so \(r_{2k}=1,\ r_{2k+1}=a:=r_1\) with \(a\ne0\). Positivity gives \(M_{2k}=2k+1=\max_{[-1,1]}U_{2k}\), so \(\rho\) is supported on \(\{x:U_{2k}(x)=2k+1\}=\{\pm1\}\) (already for \(k=1\), \(U_2(x)=4x^2-1\le3\)). Thus \(\rho=\alpha\delta_1+(1-\alpha)\delta_{-1}\), \(a=2\alpha-1\in[-1,1]\), which is the exceptional segment of §2.2.
- If \(q_1\ne0\): put \(\beta=4/q_1\in\mathbb R\setminus\{0\}\). Then \(r_{n-1}-r_{n+1}=\frac{2(n+1)}{\beta}r_n\) for all \(n\ge1\). The general real solution is
  \[
  r_n=A\,I_{n+1}(\beta)+B\,(-1)^nK_{n+1}(\beta),
  \]
  (for \(\beta<0\) one may reduce to \(|\beta|\) by the central sign \(r_n\mapsto(-1)^n r_n\), equivalently \(U\mapsto -U\)). Since \(K_{n+1}(\beta)\sim\frac12\Gamma(n+1)(\beta/2)^{-(n+1)}\to\infty\) for fixed \(\beta\ne0\), positivity \(|r_n|\le1\) forces \(B=0\). Then \(r_0=1\) gives \(A=1/I_1(\beta)\): \(r_n=I_{n+1}(\beta)/I_1(\beta)\).

**Corollary (absolute-continuity rigidity, `PROVED-CONDITIONAL` on `r_n≠0 ∀n`).** If \(\mu\) has an \(L^1\) density w.r.t. Haar, then \(M_n\to0\) (Riemann-Lebesgue), so the exceptional family (which has \(r_{2k}=1\)) is impossible; in the no-zero branch \(W_n=0\ \forall n\) forces the Wilson law \(r_n=I_{n+1}(\beta)/I_1(\beta)\). Haar (\(\beta=0\)) is the all-zero solution.

### 2.4 Zero cases (`PROVED` for \(r_1=0\); interior zeros residual `OPEN`/`PROOF SKETCH WITH GAPS`)

- **\(r_1=0\) (`PROVED`).** \(W_1=0\Rightarrow r_2\in\{0,1\}\). If \(r_2=0\), induction on \(W_m\) with \(r_1=\dots=r_m=0\) gives \(r_{m+1}=0\), so all \(r_n=0\) (Haar). If \(r_2=1\), \(M_2=3\) saturates \(|U_2|\le3\), so \(\rho\) is supported on \(\{\pm1\}\), \(r_1=0\) forces \(\alpha=\frac12\), i.e. \(r_{2k}=1,r_{2k+1}=0\) (the \(a=0\) member of the segment).
- **Interior zero \(k=\min\{n:r_n=0\}\ge2\).** Here \(r_{k-1}\ne0\); \(W_{k-1}=0\) gives \(r_{k+1}=r_{k-1}\) (if \(r_{k+1}=0\), then \(W_{k-1}=k r_{k-1}^2\ne0\)). Thus every interior zero reflects its neighbours. If \(r_{k+2}\ne0\) and no further zero occurs, the tail satisfies the same recurrence with a new parameter and carries a nonzero \(K\)-mode, hence grows unbounded; if \(r_{k+2}=0\), reflection repeats. The explicit alternating pattern \(r_{2k}=0,\ r_{2k+1}=a\) satisfies all \(W_n=0\) algebraically, but its generating function \(F(z)=\sum M_nz^n=1+\frac{2az}{(1-z^2)^2}\) gives Stieltjes transform \(G(w)=2zF(z)=2(w-\sqrt{w^2-1})+\frac{a}{w^2-1}\), with endpoint residues \(+a/2\) at \(w=1\) and \(-a/2\) at \(w=-1\); a positive measure requires both residues \(\ge0\), so \(a=0\) (Haar) only. For general bounded interior-zero branches numerical iteration (e.g. \(r_1=a,r_2=0,r_3=a,r_4=b\)) grows linearly when \(b\ne0\) and exceeds \(|r_n|\le1\); a complete proof excluding all such branches is left `OPEN` (no positive-measure counterexample found; `PROOF SKETCH WITH GAPS`).

## 3. Finite-truncation non-Wilson positive laws (`PROVED` exact; `NUMERICAL` perturbation)

**Theorem (finite truncation non-rigidity).** For every \(N\ge1\) there is a positive \(L^1\) class density \(f\) on SU(2) whose ratios satisfy \(W_1=\dots=W_N=0\) but which is not Wilson.

*Explicit rational family.* Let \(m=\lceil(N+2)/2\rceil\), \(B_m=\frac23m(m+1)(2m+1)\), choose rational \(a\in(0,1/(2B_m)]\) (e.g. \(a=1/(2B_m+1)\) is slightly smaller; checks use \(a=1/(2B_m+1)\) with \(aB_m\le\frac12\)), and set \(r_{2j-1}=a\) for \(1\le j\le m\), all other \(r_n=0\). Define \(f(U)=1+\sum_{n\ge1}(n+1)r_n\chi_n(U)\). Then \(|(n+1)r_n\chi_n|\le(2j)a(2j)=4j^2a\) on every odd \(n=2j-1\le2m-1\), so
\[
f(U)\ge 1-a\sum_{j=1}^m4j^2=1-aB_m\ge\frac12>0.
\]
For even \(n=2j\), \(W_{2j}=(2j+1)r_{2j}(r_{2j}-r_{2j+2})-(2j+2)r_{2j+1}(r_{2j-1}-r_{2j+1})=0\) because \(r_{2j}=0\) and \(r_{2j+1}=r_{2j-1}\). For odd \(n=2j+1\le2m-3\), both \(r_{2j+1}=r_{2j+3}=a\), so \(W_n=0\). Thus \(W_1=\dots=W_{2m-2}=0\), hence \(W_1=\dots=W_N=0\) since \(2m-2\ge N\). At the last odd index,
\[
W_{2m-1}=(2m)\,r_{2m-1}(r_{2m-1}-r_{2m+1})-\dots=2m\,a^2\ne0.
\]
So the law is non-Wilson. `checks.py` verifies the exact rational identities and positivity bound for \(N=1,\dots,10\) (`logs/checks.log` §5). For \(N=2\), explicit density \(f(\cos\theta)=1+\cos^3\theta-\frac38\cos\theta\ge\frac38\) has `W_1=W_2=0`, `W_3=1/256`.

**Local Wilson perturbation (`NUMERICAL`).** At fixed \(\beta=1\), take \(r_n=A I_{n+1}(1)+B(-1)^nK_{n+1}(1)\) for \(1\le n\le N+2\), adjust \(A\) so \(r_0=1\), and set \(r_n=r_n^{\rm Wilson}(1)\) for \(n>N+2\). Then `W_1=…=W_N=0` up to roundoff (\(\le4.2\times10^{-17}\)), `W_{N+1}\ne0`, and the density \(f=f_W+\) finite trig perturbation has min \(\in[0.3256,0.3261]>0\) for \(N=1,\dots,6\). Thus finite truncations admit non-Wilson positive laws arbitrarily close to the Wilson law at fixed \(\beta\).

## 4. Blocking action on `W_n`

### 4.1 k-fold central convolution (`PROVED` exact germs)

For the 2D SU(2) single-plaquette character RG, blocking \(b\) fine plaquettes gives \(c_n\mapsto c_n^b\), so ratios \(r_n\mapsto r_n^k\) with \(k=b\) (for four plaquettes meeting a coarse plaquette, \(k=4\); see earlier report §3). With \(r_n(\beta)=\sum_{j\ge1}c_{n,j}\beta^n\sim c_n\beta^n\), \(c_n=1/(2^n(n+1)!)\):
- \(n=1\): the leading terms \(s_1^2-\frac32 s_2\) give
  \[
  W_1(r^k)=\bigl(4^{-2k}-\tfrac32 24^{-k}\bigr)\beta^{2k}+O(\beta^{2k+2}),
  \]
  positive for every \(k\ge2\) since \(4^{-2k}/(\tfrac32 24^{-k})=\frac23(3/2)^k>1\).
- \(n\ge2\): leading terms \((n+1)s_n^2-(n+2)s_{n+1}s_{n-1}\) give
  \[
  W_n(r^k)=(n+1)c_n^{2k}\Bigl[1-\bigl(\tfrac{n+1}{n+2}\bigr)^{k-1}\Bigr]\beta^{2kn}+O(\beta^{2kn+2})>0.
  \]
Exact checks match these coefficients for \(k=2,\dots,6\), \(n=1,\dots,4\) (`logs/checks.log` §2). For \(k=4\):
\[
W_1(r^4)=\frac{19}{1769472}\beta^8-\frac{7}{1769472}\beta^{10}+\frac{373}{424673280}\beta^{12}-\frac{155}{1019215872}\beta^{14}+\frac{37161251}{1643791358361600}\beta^{16}+\cdots,
\]
\[
W_2(r^4)=\frac{37}{2348273369088}\beta^{16}+\cdots,\quad
W_3(r^4)=\frac{61}{57711166318706688000}\beta^{24}+\cdots.
\]
The earlier report coefficients through \(\beta^{14}\) are independently reproduced. Numerically \(W_n(r^4)>0\) on \(\beta\in[0.05,20]\) for \(n=1,\dots,4\); dyadic tower rungs \(j\ge1\) have \(W_1>0\) at \(\beta_0=1,2,10\) (`NUMERICAL`).

### 4.2 4D exact one-step blocked law (`PROVED` formal germ)

Using earlier report/earlier report corrected one-step coarse character expectations (`QUOTE`/`PROVED` there; \(E[\chi_1]=\beta^4/128-\beta^6/768+\beta^8/1536+11\beta^{10}/4423680-3277\beta^{12}/849346560+\dots\), \(E[\chi_2]=\beta^8/110592-\beta^{10}/442368+77\beta^{12}/212336640+\dots\), \(E[\chi_3]=\beta^{12}/339738624+\dots\)), with \(r_m=E[\chi_m]/(m+1)\),
\[
W_1^{4D}=r_1^2-\frac32 r_2+O(\beta^{16})=
\frac{19}{1769472}\beta^8-\frac{7}{1769472}\beta^{10}+\frac{1183}{424673280}\beta^{12}+O(\beta^{14}).
\]
Here \(r_1r_3=O(\beta^{16})\) and \(r_2^2=O(\beta^{16})\) do not enter through \(\beta^{12}\). Difference from 2D rung-1 at \(\beta^{12}\): \(\frac{1183-373}{424673280}=\frac{1}{524288}\). Exact `Fraction` check PASS (`logs/checks.log` §1).

### 4.3 Action on the zero set and the exceptional segment

- **Exceptional segment invariant:** \(\mu_a*\mu_b=\mu_{ab}\), so \(a\mapsto a^k\) stays in \([-1,1]\); fixed points include \(a=1\) and, for even \(k\), \(a=-1\); \(a=0\) fixed (mixture).
- **Haar** \(r=0\) is fixed by every convolution.
- **Wilson curve** is not invariant: for every finite \(\beta\), \(W_1(r^4)>0\) at leading order and on the tested grid; the \(\beta=\infty\) coefficient pointwise limit \(r_n\equiv1\) (\(=\delta_I\)) is fixed.
Hence `W_n=0 ∀n` is a **non-blocking-invariant** property; a pinning theorem cannot impose it on intermediate laws.

## 5. Adjacent laws and external comparison (earlier report integration)

- **earlier report snapshot (2026-12-23 04:20Z, `the working archive/earlier report/REPORT.md`)** records Clay status **Unsolved**, "no proof of this property is known", Shoal map/issue #8/#11 verification-only, an external public claim October package (`yang-mills-group/YM`, commit `319ecd5274241200b27bb5b143a59133fd670ea6`, Apache-2.0) existence-only (no unique infinite-volume limit, no mass gap), Alpöge-Sussman (`ethanwsussman/Yang--Mills-LLM-experiment`, no licence - cite only, do not copy) existence-only subsequential, and all conditional mass-gap reductions (Smith, One Cube, v4, da Silva, arhancanli, Agience, etc.) with open inputs. **No external estimate closes or bounds our `E`, `(H1)`, `(H2)`, or `P`; all remain `OPEN`.** earlier report lists no 4D pure-YM gap proof.
- **3D/adjacent results are not 4D inputs and are dimension-blind to `W_n`:** 3D SU(2) Wilson single-plaquette weight is the same \(e^{\beta\cos\theta}\), so `W_n=0` holds identically in 3D and 4D; `W_n` cannot distinguish them. Francescato 3D SU(2) all-coupling (Hexagon `2612.00919v3`, `2612.03348v2`, CC-BY-4.0, AI-generated/unrefereed, explicitly conditioned on arithmetic/implementation certificates; 3D only) is `CLAIMED`, not 4D; Misumi `2612.00849` (\(R^2\times T^2\) with 't Hooft flux, fixed compact \(N\), not \(R^4\)); Shen `2611.39042` anisotropic semi-strong couplings; Nissim `2510.22788` U(N) 't Hooft large-\(N\) regime; Piazza-Shen `2610.35286` 2D LSI all couplings. None implies a 4D \(R^4\) weak-coupling theorem or a `W_n` statement.
- **U(1)/cyclic separation (`PROVED`/`NUMERICAL`, reproduces earlier report):** U(1) Wilson satisfies the Bessel recurrence \(r_0-r_2-\frac{2}{\kappa}r_1=0\) numerically (residual \(\le3.3\times10^{-16}\)); U(1) Villain \(r_n=e^{-n^2/(2\kappa)}\) and \(Z_q\) heat kernels violate it; 2D character-RG \(r_n^4\) has \(W_1=\frac{19}{1769472}\beta^8+\cdots>0\); generic single-conjugacy-class delta measures violate \(W_1\). For SU(N)/U(N) higher-rank heat-kernel single-plaquette laws, an analogous scalar `W_n` recurrence is not established (`OPEN`); local Wilson form still satisfies the SU(2)-type identities along any embedded SU(2) block only if the weight is SU(2) Wilson, so this is not claimed for general \(N\).
- **Credit:** earlier report/150/154 (intermediate-law classification, exact series/errata, corrected \(E_{c1}\)), earlier report (one-step coarse character germs), earlier report external survey and its required credits: Shoal <https://shoal.club/shoal/yang-mills-mass-gap> issues #8/#11; an external public claim `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0); Alpöge-Sussman `https://github.com/ethanwsussman/Yang--Mills-LLM-experiment` (cite only, no licence, no files copied); Francescato Hexagon `2612.00919v3`/`2612.03348v2` (CC-BY-4.0); Misumi `2612.00849`; Shen `2611.39042`; Nissim `2510.22788`; Piazza-Shen `2610.35286`; Goldstein-Guevara `qed3-mass-gap` (Apache-2.0) / Hexagon `2611.00321v2`,`2611.00369v2` (CC-BY-4.0); rStation AI preprints (no explicit licence; cite only); Yi Yu Zenodo 25530047 (no licence; cite only); and other earlier report §8 lead credits. No unlicensed files copied.

## 6. Status table and resolution of R11

| Claim | Label | Evidence |
|---|---|---|
| Bessel recurrence, `W_n(Wilson)=0` all `n` | `PROVED` | §2.1, exact series through \(\beta^{24}\) (`checks.py` §1) |
| Unconditional rigidity `W_n=0 ∀n ⇒ Wilson` | `COUNTEREXAMPLE` | \(\mu_{1/2}=\frac12(\delta_I+\delta_{-I})\), \(r=(1,0,1,0,\dots)\); family \(\mu_a\), \(a\in[-1,1]\) |
| No-zero rigidity: \(r_n\ne0\forall n\), positive measure ⇒ Wilson curve or \(\mu_a\) | `PROVED` | §2.3, recurrence + \(K\)-growth + \(|r_n|\le1\) |
| Density/generic rigidity: L¹ class law with \(r_n\ne0\forall n\) ⇒ Wilson (β∈ℝ) | `PROVED-CONDITIONAL` | §2.3 + Riemann-Lebesgue |
| Zero case \(r_1=0\) | `PROVED` | Haar or \(a=0\) segment |
| Interior zero \(k\ge2\) exclusion | `PROOF SKETCH WITH GAPS` / `OPEN` | reflection + alternation excluded by Stieltjes residues; general branch not fully proved |
| Finite truncations: `W_1=…=W_N=0` non-Wilson positive laws for every N | `PROVED` (exact family), `NUMERICAL` (Wilson perturbation) | §3; `checks.py` §5; N=2 rational example |
| 2D k-fold blocking leading `W_n` positive formula; \(W_1(r^4)\) through \(\beta^{16}\) | `PROVED` exact | §4.1; `checks.py` §1-2 |
| 4D one-step `W_1` germ through \(\beta^{12}\): \(19,-7,1183\)/denominators | `PROVED` formal series | §4.2; `QUOTE` earlier report/earlier report coefficients |
| Exceptional segment invariant; Wilson curve not invariant; numeric positivity | `PROVED`/`NUMERICAL` | §4.3 |
| Actual 4D SU(2) `(H2)_diag`, `E`, mass gap | **`OPEN`** | no change; external earlier report confirms no 4D gap proof |

**R11 verdict.** The rigidity question has a clean answer: **`W_n=0 ∀n` does not characterize Wilson laws among all positive class measures (singular two-centre counterexamples), but does among positive laws with \(r_n\ne0\forall n\), in particular L¹-density laws; finite truncations admit non-Wilson positive solutions for every \(N\); and blocking never preserves `W_n=0` (the 2D and 4D blocked laws have explicit positive leading germs).** This closes R11 as an algebraic diagnostic and shows it cannot serve as a pinning/`(H2)` invariant along the blocking tower.

## 7. Files and reproduction

| File | Content |
|---|---|
| `checks.py` | pure-stdlib exact `Fraction` series and numeric checks; 7 sections; 145 assertions |
| `logs/checks.log` | captured output ending `SUMMARY PASS=145 FAIL=0` |
| `REPORT.md` | this report |

Reproduce from any directory: `python3 the working archive/earlier report/checks.py` (runtime ~2 s). All writes in `the working archive/earlier report/`; `the public repository` untouched; public submission only via `the release process/submit_public.py` to the permanent integrator `ses_d61cdc912ffefxY4f4L6SYnedJ`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
