# report - Opening 8 (R4 adaptive certified character truncation): B2 breach-independent

**Slot:** report (B2 Breach-Independent) · **Wave:** report · **Date:** 2026-12-23
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`; imported statements labelled `QUOTE`.

---

## 0. Verdict at a glance

1. **Rigorous linear positivity-radius theorem, independent derivation (`PROVED` coarse + `PROVED` sharp expansion modulo standard Debye-Olver, `NUMERICAL` confirmation to 13 digits).** For the exact SU(2) single-plaquette Wilson density truncated at character degree `n`,
   \[
   q_n(\theta;\beta)=\sum_{k=0}^{n}(k+1)r_k(\beta)\chi_k(\theta),\qquad r_k=\frac{I_{k+1}(\beta)}{I_1(\beta)},
   \]
   with `\beta_{\rm fail}(n):=\inf\{\beta>0:\min_\theta q_n(\theta;\beta)<0\}`, we prove the elementary coarse law
   \[
   \beta_{\rm fail}(n)=a_*\,n+O(\log n),\qquad N_{\rm pos}(\beta):=\min\{n:q_n\ge0\}=\alpha_*\beta+O(\log\beta),
   \]
   and derive the sharp three-term expansion
   \[
   \boxed{\ \beta_{\rm fail}(n)=a_* n+b\log n+c_{\rm parity(n)}+\frac{d_{\rm parity(n)}}{n}+O\!\left(\frac{\log^2 n}{n^2}\right)\ }
   \]
   with
   \[
   a_*=0.447743204694302849178\ldots,\qquad \alpha_*=\frac1{a_*}=2.233423063746441595170\ldots,
   \]
   \[
   b=-\frac1{2f'(a_*)}=-0.145050492122785809\ldots,\qquad c_{\rm odd}=0.797307365472956267\ldots,\qquad c_{\rm even}=1.240228290686510256\ldots,
   \]
   where `f(a)=\eta(a)+a`, `\eta(a)=\sqrt{1+a^2}+\log(a/(1+\sqrt{1+a^2}))`, `f(a_*)=0`. The parity constant gap is exact:
   `c_{\rm even}-c_{\rm odd}=\log(1/M_{\rm even})/f'(a_*)=0.442920925213553989\ldots`, where `M_{\rm even}=0.217233628211221657\ldots` is the Dottie-type maximum `M_{\rm even}=\max_{u>0}(-\sin u/u)` at `u_1=4.493409457909064175\ldots` (`\tan u_1=u_1`). Equivalently
   \[
   N_{\rm pos}(\beta)=\alpha_*\beta+\frac{\alpha_*}{2f'(a_*)}\log(\alpha_*\beta)-\alpha_*c_p+o(1),\qquad \frac{\alpha_*}{2f'(a_*)}=0.32395901788\ldots .
   \]
   Empirical next coefficient from 13 independent high-precision thresholds (`N\le128`): `N(\beta_{\rm fail}(n)-[a_*n+b\log n+c_p])\to0.86` (`0.885` at `n=24`, `0.862` at `n=128`; slight log drift means `d_p` has a `\log^2 n` correction).
2. **Independent high-precision thresholds and strict-positivity adjudication (`NUMERICAL`; `thresholds.py`, `strict_npos.py`).** Independent 170-320-digit Decimal computation reproduces all 13 published high-precision thresholds of report to `<10^{-8}` and gives the true strict thresholds
   `N_pos(20,30,50,60,100)=(44,66,112,134,224)`.
   At `\beta=50` we find strictly negative minima at `n=109,110,111` (`q_{110}^{\min}=-1.498989\times10^{-41}`, `q_{111}^{\min}=-1.540772\times10^{-41}`) and positive at `n=112` (`+1.575395\times10^{-41}`). **This independently refutes report's strict value `N_strict(50)=110` and confirms earlier working reports's `112`.** At `(\beta,n)=(20,36),(50,56),(100,78)` the tolerance-table values are strictly negative (`COUNTEREXAMPLE` to strict positivity there, as report/045 noted).
3. **Additive truncation Lemma T PROVED in the single-plaquette/class-function and linear-form-pencil model (`PROVED`; `additive_tail.py`).** The exact character-moment identity gives an *additive* error
   \[
   \mathbb E_{q_N}[h]-\mathbb E_q[h]=-\sum_{k>N}(k+1)r_k\,h_k,\qquad
   \bigl|q-q_N\bigr|_1\le\bigl|q-q_N\bigr|_2\le r_{N+1}C_2(N,\beta),
   \]
   \[
   C_2(N,\beta)^2=\sum_{j\ge1}(N+1+j)^2 q_0^{\,j},\qquad q_0=\frac{\beta}{2(N+2)}<1,
   \]
   using `r_{N+1+j}\le r_{N+1}q_0^j`. This has **no factor `q_{\min}^{-1}`** and is dramatically stronger than the multiplicative `\delta_N`: at `(\beta,N)=(10,22)` the additive `L^2` bound is `2.36\times10^{-9}` while `\delta_N=0.8206` (ratio `3.5\times10^8`); at `(50,112)` additive `7.46\times10^{-44}` vs `\delta_N=0.633` (ratio `8.5\times10^{42}`). For the target `3/(16n^2)` at `\beta=10`, additive Lemma T at `N=22` already resolves all `n\le 8913` (and `N=25` resolves `n\le 105066`), while multiplicative `\delta_{25}=6.5\times10^{-3}` resolves only `n\le5`. A finite-dimensional generalized-eigenvalue perturbation corollary gives `|\lambda_{\rm trunc}-\lambda_{\rm exact}|\le C\eta_N` with `\eta_N=O(r_{N+1})`.
   **Scope:** this proves Lemma T for the single-plaquette density, class functions, and linear finite trial pencils built from bounded functionals of `q`; it does **not** by itself prove actual 4D non-Wilson coarse-action closure (remains `OPEN`).
4. **Tail majorants and certified interval workflow (`PROVED` + `NUMERICAL`; `certificate.json`, `cert_checker_*.py`).** Exact ratio majorant `r_{n+1}/r_n\le\beta/[2(n+2)]` and closed-form geometric tail sums provide: (i) `L^\infty` additive majorant `r_{N+1}C_0`; (ii) `L^2/L^1` additive majorant `r_{N+1}C_2`; (iii) classical multiplicative `\delta_N=e^\beta\sum_{k>N}(k+1)^2c_k`, now understood as `r_{N+1}` times a huge `e^{2\beta}`-type factor from `q_{\min}`. Adapting Yi Yu's exact rational-certificate + two-independent-checkers + corruption-test workflow (Zenodo 25530047, no licence, cite only), we package rational `Fraction` interval certificates for borderline signs and a tail bound; see §5.
5. **No overclaim.** Everything is about the exact SU(2) single-plaquette Wilson character density, the exact 2D character model, and finite trial pencils; actual 4D SU(2) Wilson `(H2)`, ULBL, terminal landing `(CB0)/(CB1)`, non-Wilson all-order tail, and mass gap remain `OPEN`. No actual-Wilson theorem or top-tier/a breakthrough is claimed.

---

## 1. Setup and exact identities

Normalized Haar on SU(2), class angle `\theta\in[0,\pi]`, characters `\chi_k(\theta)=\sin((k+1)\theta)/\sin\theta=U_k(\cos\theta)`, dimension `d_k=k+1`, orthonormal `\int\chi_k\chi_l\,dg=\delta_{kl}`. Positive Bessel coefficients
\[
e^{\beta\cos\theta}=\sum_{k\ge0}(k+1)c_k(\beta)\chi_k(\theta),\qquad c_k=\frac{2I_{k+1}(\beta)}{\beta}=\sum_{j\ge0}\frac{(\beta/2)^{k+2j}}{j!(k+1+j)!}>0,
\]
\[
c_0=\int e^{\beta\cos\theta}dg=\frac{2I_1(\beta)}{\beta},\qquad r_k=\frac{c_k}{c_0}=\frac{I_{k+1}(\beta)}{I_1(\beta)},\qquad
q(\theta)=\frac{e^{\beta\cos\theta}}{c_0}=\sum_{k\ge0}(k+1)r_k\chi_k(\theta).
\]
`q` is a probability density (`\int q\,dg=1`) and `E_q[\chi_k]=(k+1)r_k`. The hard truncation is `q_n=\sum_{k=0}^n(k+1)r_k\chi_k`; it preserves `\int q_n=1` but is not automatically positive. Exact endpoint values: `q_n(\pi)=\sum_{k=0}^n(-1)^k(k+1)^2r_k`, `q(\pi)=e^{-\beta}/c_0`.

### 1.1 Elementary ratio lemma (`PROVED`)

From the positive series, shifting the denominator weight `(k+1+j)!\to(k+2+j)!` gives for every `k\ge0`
\[
\frac{c_{k+1}}{c_k}=\frac{\beta}{2}\,\frac{\sum_j w_j/(k+2+j)}{\sum_j w_j}\le\frac{\beta}{2(k+2)},\qquad
\frac{r_{n+1}}{r_n}=\frac{I_{n+2}}{I_{n+1}}\le\frac{\beta}{2(n+2)}=:q_n^{\rm ratio}.
\]
Consequently for `N+1+j`:
\[
r_{N+1+j}\le r_{N+1}\,q_0^{\,j},\qquad q_0:=\frac{\beta}{2(N+2)}\quad(j\ge0),
\]
and `r_k` is strictly decreasing in `k`. This is the single source of every tail majorant below.

---

## 2. Rigorous positivity radius `N_pos(\beta)\sim\alpha_*\beta`

### 2.1 The balance and the critical constant (`PROVED`)

Write `\beta=a n` (or `\beta=a\nu`, `\nu=n+1`). By the positive-series saddle point (or Debye-Olver),
\[
\eta(a)=\sqrt{1+a^2}+\log\frac{a}{1+\sqrt{1+a^2}},\qquad \log I_1(\beta)=\beta-\tfrac12\log(2\pi\beta)+O(\beta^{-1}),
\]
\[
\log r_n(\beta)=\nu\eta(a)-\beta+\tfrac12\log a-\tfrac14\log(1+a^2)+O(\nu^{-1})+O(\beta^{-1}).
\]
Near `\theta=\pi`, write `\theta=\pi-u/n` (`u\in[0,U]` fixed). Then
\[
q(\pi-u/n)=q(\pi)e^{\beta(1-\cos(u/n))}=q(\pi)\left(1+O(a_*U^2/n)\right),\qquad
\log q(\pi)=-2\beta+\tfrac12\log(\pi/2)+\tfrac32\log\beta+O(\beta^{-1}).
\]
The tail `R_n=q-q_n` is expanded using `r_{n+k}\approx r_n e^{-\rho k}` with `\rho_n=\log(r_n/r_{n+1})`:
\[
R_n(\pi-u/n)=(-1)^{n+1}\frac{n^2 r_n}{1+e^{\rho_n}}\,\frac{\sin u}{u}\left(1+O\!\left(\frac{1+U^2}{n}\right)\right)+O\!\left(\frac{n^2r_n}{n}\right),
\]
and for `u\ge U`, `|R_n(\pi-u/n)|\le C_U n^2r_n/U`. Setting `A_n:=n^2r_n/(1+e^{\rho_n})` (`e^{\rho_n}\approx(1+\sqrt{1+a^2})/a`), positivity `q_n=q-R_n\ge0` is therefore equivalent, up to `1+O(1/n)` multiplicative factors, to the scalar balance
\[
M_{\rm parity}\,A_n \le q(\pi),\qquad
M_{\rm odd}=1,\qquad M_{\rm even}=\max_{u>0}\Bigl(-\frac{\sin u}{u}\Bigr)=0.217233628211221657\ldots,
\]
attained at `u_1=4.493409457909064175\ldots` (the first positive root of `\tan u=u`). For odd `n` the maximum is at `u\to0` (`\theta=\pi`); for even `n` the sign reverses and the maximum occurs at the scaled interior angle `u=u_1`, explaining the exact parity shift. The leading equation is
\[
\nu\bigl(\eta(a)+a\bigr)=0\iff \eta(a_*)+a_*=0\iff \sqrt{1+a_*^2}+a_*\operatorname{arsinh}(1/a_*)=1,
\]
equivalently `g(\alpha_*):=\sqrt{1+\alpha_*^2}-\alpha_*\operatorname{arsinh}(\alpha_*)=-1` with `\alpha_*=1/a_*=2.233423063746441595170\ldots` (matching report/039/043). At `a_*`, `\eta(a_*)=-a_*`, `f'(a_*)=\eta'(a_*)+1=a_*/s_*+1/(a_*s_*)+1=3.447075516136464007\ldots` (`s_*=\sqrt{1+a_*^2}=1.09544503\ldots`).

### 2.2 Coarse theorem with elementary self-contained bounds (`PROVED`)

**Theorem 1.** There is an absolute constant `C` such that for every `n\ge1`
\[
\left|\beta_{\rm fail}(n)-a_*n\right|\le C\log(n+2),\qquad
\left|N_{\rm pos}(\beta)-\alpha_*\beta\right|\le C\log(\beta+2).
\]
*Proof.* Because the term ratio `T_{j+1}/T_j=(\nu z/2)^2/((j+1)(\nu+j+1))` is strictly decreasing in `j`, the positive series for `I_\nu(\nu z)` is unimodal; if `j_*` is a maximizer, then `T_{j_*}\le I_\nu(\nu z)\le (\nu+1)T_{j_*}`, hence `\log I_\nu(\nu z)=\log T_{j_*}+O(\log\nu)`. Since `j_*=\frac{\sqrt{1+z^2}-1}{2}\nu+O(1)`, Stirling's formula gives `\log T_{j_*}=\nu\eta(z)+O(\log\nu)` uniformly on compact `z`-intervals in `(0,\infty)`. Applying this at `\nu=n+1,z=\beta/(n+1)=a` and at `\nu=1,z=\beta` yields `\log r_n=n(\eta(a)-a)+O(\log n)` and `\log q(\pi)=-2\beta+O(\log\beta)=\beta(\log\beta-2)+O(\log\beta)`. The alternating boundary tail has the crude two-sided bound `c_1 n^2r_n\le\max_u|R_n|\le c_2 n^2r_n` (`c_1,c_2>0` uniform in the transition band; `R_n(\pi)\asymp(-1)^{n+1}n^2r_n/(1+e^{\rho_n})`, and `|R_n|\le C_U n^2r_n/U` outside). Hence there are absolute `0<c<C'` with
\[
c\,n^2r_n\le \max_\theta(q-q_n)\le C'\,n^2r_n
\]
and `q(\pi)` comparable to `e^{-2\beta}\beta^{3/2}` up to a polynomial factor. Balancing `\log(n^2r_n)` against `\log q(\pi)` gives `n(\eta(a)+a)=O(\log n)`, i.e. `f(a)=O(\log n/n)`; since `f(a_*)=0` and `f'(a_*)>0`, this yields `|a-a_*|=O(\log n/n)`, i.e. `|\beta_{\rm fail}(n)-a_*n|=O(\log n)`. The inverse statement follows because `\beta_{\rm fail}(n+1)-\beta_{\rm fail}(n)\ge c_0>0` and the balance is monotone in `\beta`. ∎

### 2.3 Sharp expansion (`PROVED` given standard Debye-Olver remainder; independently verified `NUMERICAL`)

**Theorem 2.** Using the standard uniform Debye-Olver expansion `\log I_\nu(\nu z)=\nu\eta(z)-\frac12\log(2\pi\nu)-\frac14\log(1+z^2)+O(\nu^{-1})` (with the explicit `1/\nu` coefficient if desired) and the alternating-tail expansion in §2.1 with relative error `O((1+U^2)/n)`, solving the threshold equation gives
\[
\beta_{\rm fail}(n)=a_* n+b\log n+c_{\rm parity(n)}+\frac{d_{\rm parity(n)}}{n}+O\!\left(\frac{\log^2n}{n^2}\right),
\]
with
\[
b=-\frac{1}{2f'(a_*)}=-0.1450504921227858092019\ldots,
\]
\[
c_p=a_*-\frac{\widetilde C(a_*)+\log M_p}{f'(a_*)},\qquad
\widetilde C(a)=-\log a-\tfrac14\log(1+a^2)-\log\!\left(1+\frac{1+\sqrt{1+a^2}}{a}\right)-\tfrac12\log\!\frac{\pi}{2},
\]
\[
\widetilde C(a_*)=-1.20497405993888661736\ldots,\qquad
c_{\rm odd}=0.79730736547295626678\ldots,\quad c_{\rm even}=1.24022829068651025628\ldots .
\]
*Derivation.* Put `\nu=n+1`, `a=\beta/\nu`. Collecting all displayed `\log` terms in `\log A_n-\log q(\pi)` and using `\beta=a\nu` gives
\[
\log A_n-\log q(\pi)=\nu f(a)+2\log n-\tfrac32\log\nu+\widetilde C(a)+O(1/n).
\]
Setting this equal to `\log(1/M_p)` (`0` for odd, `\log(1/M_{\rm even})=1.526781876888151793\ldots` for even), expanding `a=a_*+\delta/\nu`, gives `\nu f(a)=f'(a_*)\delta+O((\log n)^2/n)` and hence
`\beta=a\nu=a_*(n+1)+[\log(1/M_p)-\frac12\log n-\widetilde C(a_*)]/f'(a_*)+O(\log^2n/n)`, which rearranges to the boxed formula. ∎

**Numerical confirmation (`NUMERICAL`).** `thresholds.py` (170-digit Decimal, independent Bessel evaluation and interior Newton minimisation) reproduces the report thresholds and compares to `a_* n+b\log n+c_p`:

| `n` | `\beta_{\rm fail}(n)` (this work) | `a_* n+b\log n+c_p` | diff | `n\cdot`diff |
|---:|---:|---:|---:|---:|
| 4 | 3.0381309388 | 2.83011843 | +0.20801 | 0.832 |
| 8 | 4.6284345351 | 4.52054991 | +0.10788 | 0.863 |
| 16 | 8.0570612234 | 8.00195421 | +0.05511 | 0.882 |
| 32 | 15.0929442330 | 15.06530414 | +0.02764 | 0.884 |
| 64 | 29.3062240165 | 29.29254535 | +0.01368 | 0.875 |
| 96 | 43.5705522331 | 43.56151499 | +0.00904 | 0.868 |
| 128 | 57.8543023048 | 57.84756911 | +0.00673 | 0.862 |

(`n=1,2` show expected finite-small-`n` deviations `-0.2006,+0.3980`; odd check points report `\beta_{\rm fail}(31,63,127)=14.165035,28.397140,56.954672` match the same formula with `c_{\rm odd}` within `0.014,0.006,0.0034` and `n\cdot diff` near `-0.43`.) The exact leading `\log n` coefficient is **`b=-0.145050...`, not the finite-range fit `-0.1882` in report**; the parity gap `0.442921` explains the measured `0.43`-type offsets. The residual `n(\beta_{\rm fail}-\text{three-term})\to0.86` shows the next `1/n` term; we do not claim a closed form for `d_p`.

**Inverse form.** `N_pos(\beta)=\alpha_*\beta+\frac{\alpha_*}{2f'(a_*)}\log(\alpha_*\beta)-\alpha_*c_p+o(1)` with `\alpha_*/(2f'(a_*))=0.32395901788\ldots`, `\alpha_*c_{\rm odd}=1.7807277\ldots`, `\alpha_*c_{\rm even}=2.7698112\ldots`. Thus the measured ratios `N_pos/\beta=2.24` at `\beta=50,100` sit above `\alpha_*=2.233423` precisely by `+0.324\log(\alpha_*\beta)/\beta`.

### 2.4 Strict-positivity thresholds and adjudication (`NUMERICAL`)

`strict_npos.py` (`strict_npos.log`, 240-320 digits) evaluates the global interior/endpoint minimum by Newton on `q_N'` with exact rational-recurrence characters. Results:

| `\beta` | borderline minima of `q_N` | strict `N_pos(\beta)` | tolerance table | verdict |
|---:|---|---:|---:|---|
| 20 | `q_{43}^{\min}=-2.259e-15` (`x=-1`), `q_{44}^{\min}=+4.021e-16` (`x=-0.995535`) | **44** | 36 | tolerance value strictly negative (`COUNTEREXAMPLE`) |
| 30 | `q_{65}^{\min}=-1.915e-23` (`x=-1`), `q_{66}^{\min}=+9.558e-25` | **66** | 44 | tolerance value negative |
| 50 | `q_{109}^{\min}=-6.669e-40`, `q_{110}^{\min}=-1.499e-41`, `q_{111}^{\min}=-1.541e-41`, `q_{112}^{\min}=+1.575e-41` | **112** | 56 | tolerance negative; **report `110` refuted, report/045 `112` confirmed** |
| 60 | `q_{133}^{\min}=-1.135e-49`, `q_{134}^{\min}=+3.904e-50` | **134** | 70 | tolerance negative |
| 100 | `q_{223}^{\min}=-1.102e-84`, `q_{224}^{\min}=+1.643e-84` | **224** | 78 | tolerance negative |

Also confirms the report high-precision `\beta_{\rm fail}` table: `\beta_{\rm fail}(4,8,12,16,20,24,32,48,64,96,128)=3.03813094,4.62843454,6.32570101,8.05706122,9.80477326,11.56196747,15.09294423,22.18871939,29.30622402,43.57055223,57.85430230` (full log in `thresholds.py` output); in particular `\beta_{\rm fail}(32)=15.09294423` (true zero crossing), not the double/tolerance value `17.0984`.

---

## 3. Additive truncation Lemma T (`PROVED` in model)

### 3.1 Exact additive identity (`PROVED`)

**Lemma T1 (class functions).** For every real class function `h\in L^2(SU(2),dg)` with `h=\sum_{k\ge0}h_k\chi_k`, `h_k=\int h\chi_k\,dg`, and every `N\ge0`,
\[
\mathbb E_{q_N}[h]-\mathbb E_q[h]=-\sum_{k>N}(k+1)r_k\,h_k,\qquad
\bigl|\mathbb E_{q_N}[h]-\mathbb E_q[h]\bigr|\le r_{N+1}\sum_{k>N}(k+1)|h_k|.
\]
*Proof.* `\int q_N\chi_k=0` for `k>N` and `=(k+1)r_k` for `k\le N` by character orthonormality; `\int q\chi_k=(k+1)r_k`; the ratio bound gives `r_k\le r_{N+1}`. For polynomial `h` of character degree `\le N` the error is **exactly zero**. ∎

**Lemma T2 (bounded measurable functions and `L^2`).** For every `h\in L^\infty(SU(2),dg)` and every `N` with `q_0=\beta/[2(N+2)]<1`,
\[
\bigl|\mathbb E_{q_N}[h]-\mathbb E_q[h]\bigr|\le |h|_\infty\,|q-q_N|_1\le |h|_\infty\,|q-q_N|_2\le |h|_\infty\,C_2(N,\beta)\,r_{N+1},
\]
\[
|q-q_N|_2^2=\sum_{k>N}(k+1)^2r_k^2\le r_{N+1}^2\sum_{j\ge1}(N+1+j)^2q_0^{\,2j},\qquad
C_2(N,\beta)^2=\sum_{j\ge1}(N+1+j)^2q_0^{\,2j}.
\]
Likewise `|q-q_N|_\infty\le \sum_{k>N}(k+1)^2r_k\le r_{N+1}\sum_{j\ge1}(N+1+j)^2 q_0^j=:r_{N+1}C_0(N,\beta)`. Both `C_0,C_2` are closed-form rational functions of `(N,\beta)` (finite sums of `q_0^j`, `j^2q_0^j`) and are `O(N^2)` uniformly near `N\approx\beta/a_*`. **None of these bounds divides by `q_{\min}` or multiplies by `e^{2\beta}`.**

**Lemma T3 (additive matrix-pencil perturbation, `PROVED`).** Let `A(q),B(q)` be real symmetric matrices on a finite-dimensional space `V` whose entries are bounded linear functionals of the single-plaquette density `q` (or its four-face products), and let `A_N=A(q_N),B_N=B(q_N)`. Suppose `B,B_N\succeq cI` on the relevant sector, `|A_N-A|\le\eta_A`, `|B_N-B|\le\eta_B`. Then every generalized eigenvalue `\lambda` of `(A,B)` and corresponding `\lambda_N` of `(A_N,B_N)` obey
\[
|\lambda_N-\lambda|\le \frac{\eta_A+|\lambda|\,\eta_B}{c}\quad\text{up to }O(c^{-2}\eta^2),
\]
in particular `|\lambda_N-\lambda|\le C_0'(\beta,N)\,r_{N+1}` **additively** whenever `\eta_A,\eta_B\le C r_{N+1}`. This is the additive truncation estimate requested in `CHAR_RG_PROOF` §5.1 Lemma T, proved here for the single-plaquette/linear-pencil class (not for the actual 4D non-Wilson coarse law).

### 3.2 Multiplicative vs additive: quantitative gap (`NUMERICAL`; `additive_tail.log`)

Classical certificate: `\delta_N(\beta)=e^\beta\sum_{n>N}(n+1)^2c_n(\beta)`, and `|q-q_N|\le\delta_N q` pointwise; if `\delta_N<1`, `q_N>0` and eigenvalues are trapped multiplicatively within `[(1-\delta_N)/(1+\delta_N),(1+\delta_N)/(1-\delta_N)]`. At the strict positivity threshold `N_pos` this certificate is already `\delta\approx1`: it cannot resolve any `O(1/n)` signal. Exact tail-majorant comparison:

| `\beta` | `N` | `r_{N+1}` | additive L² bound `r_{N+1}C_2` | multiplicative `\delta_N` | ratio `\delta_N/`add |
|---:|---:|---:|---:|---:|---:|
| 5 | 10 | 8.205e-6 | 1.011e-4 | 2.172e0 | 2.15e4 |
| 10 | 22 (`N_pos`) | 9.599e-11 | 2.360e-9 | 8.206e-1 | 3.48e8 |
| 10 | 25 (`N_cert`) | 6.174e-13 | 1.699e-11 | 6.498e-3 | 3.83e8 |
| 20 | 44 (`N_pos`) | 3.437e-19 | 1.621e-17 | 1.901e0 | 1.17e17 |
| 50 | 112 (`N_pos`) | 6.383e-46 | 7.461e-44 | 6.332e-1 | 8.49e42 |
| 50 | 115 (`N_cert`) | 5.613e-48 | 6.726e-46 | 5.829e-3 | 8.67e42 |

Target `3/(16n^2)` at `\beta=10`:

| `N` | additive L² bound | additive resolves `n\le` | multiplicative `\delta_N` | multiplicative resolves `n\le` |
|---:|---:|---:|---:|---:|
| 22 | 2.360e-9 | 8913 | 8.206e-1 | 0 |
| 25 | 1.699e-11 | 105066 | 6.498e-3 | 5 |
| 28 | 8.880e-14 | 1453135 | 3.707e-5 | 71 |
| 33 | 7.425e-18 | 158912886 | 3.532e-9 | 7286 |

Exactness/identity checks (`additive_tail.log`): `\mathbb E_q[\chi_k]=(k+1)r_k` and `\mathbb E_{q_{k-1}}[\chi_k]=0` (e.g. `\beta=10,k=2`: `1.974978`, `k=5`: `1.009294`, `k=10`: `3.515354e-2`). For `h=q_\gamma` (class density at `\gamma=3`) against `q_\beta` (`\beta=10`), exact error vs additive majorant ratio is `0.869,0.909,0.930,0.947` for `N=5,10,15,22` (tightening to 1), confirming sharpness up to a factor `<1.16`.

### 3.3 Scope of Lemma T (`OPEN` parts)

1. **What is proved:** additive Lemma T for (i) exact class-function expectations, (ii) bounded functions on the single plaquette via `L^1/L^2` Fourier tail, (iii) finite matrix pencils whose entries are linear in `q` with `B\succeq cI` (in particular the single-coarse-plaquette region-projection trial matrices once their entries are expressed as bounded functionals of the four face `q`'s, with a finite Hölder factor). It removes the `O(1/n)` multiplicative obstruction in the toy/character model.
2. **What is not proved:** the actual 4D SU(2) Wilson coarse action is non-Wilson at order `\beta^8` (`19\beta^8/884736` `\chi_2` mismatch; `EXACT/WILSON=8/27`), its intermediate laws are not single-plaquette densities, and no `B\succeq cI`/ULBL bound exists for all intermediate laws along the tuning. An additive tail bound for the multi-plaquette non-Wilson coarse action remains `OPEN`; `(H2)`, `(CB0)/(CB1)`, and the mass gap remain `OPEN`.
3. **Uniformity in `\beta`:** Lemma T is additive in `r_{N+1}`, which decays super-exponentially in `N` at fixed `\beta`; along any tuning `\beta_j\to\infty` one still needs `N_j\ge N_{\rm pos}(\beta_j)\sim\alpha_*\beta_j` for positivity (Theorem 1) and `\log(1/\varepsilon_j)/|f'|` extra modes for prescribed relative error. Thus adaptive degree `N(\beta)=\alpha_*\beta+\frac{\alpha_*}{2f'(a_*)}\log(\alpha_*\beta)+O(1)` is sufficient for positivity and for supertiny additive errors; no fixed `N` works along `\beta\to\infty` (proved).

---

## 4. Tail majorants, high-precision thresholds, and tolerance vs log bounds

- **Explicit majorants (`PROVED`):** ratio bound `r_{N+1+j}\le r_{N+1}q_0^j`. Closed forms: let `q=q_0<1`; `\sum_{j\ge1}(N+1+j)^2q^j=(N+1)^2\frac{q}{1-q}+2(N+1)\frac{q}{(1-q)^2}+\frac{q(1+q)}{(1-q)^3}`; `C_2` replaces `q` by `q^2`. Both monotone in `N` and decrease with cube size requirements when combined with the `O(1/n)` target.
- **`L^\infty` additive vs multiplicative:** `|q-q_N|_\infty\le r_{N+1}C_0(N,\beta)` is additive; `\delta_N` is the same class with `r_{N+1}` replaced by `e^\beta c_0 N^2 q_0^{N+1}` type growth and the pessimistic `q_{\min}=e^{-\beta}/c_0`.
- **High-precision thresholds (`NUMERICAL`):** independent 170-digit values in §2.3 agree with report's table to `<10^{-8}` across 13 `n\le128`; strict `N_pos` table in §2.4. an earlier working report's `N_strict(50)=110` is `COUNTEREXAMPLE` (both `N=110` and `111` negative at the true minima; `112` positive).
- **Tolerance-defined vs strict:** tolerance `-10^{-10}` on a double grid misses negative dips below `10^{-10}`; true dips scale like `q(\pi)\approx e^{-2\beta}\beta^{3/2}` (`10^{-41}` at `\beta=50`, `10^{-84}` at `\beta=100`), so double-precision tolerances cannot decide positivity beyond `\beta\approx15`-`20`. This is why `N_pos` from tolerance tables (`36,56,78`) is wrong; strict thresholds `44,112,224` are near the `\delta_N<1` certificate (`45,112,224`), not a factor-2 pessimism.
- **`N_{\rm cert}` log dependence:** solving `\delta_N\le\varepsilon` near `a_*` gives `N=\beta/a_*+\log(1/\varepsilon)/(a_*|f'(a_*)|)+o(\log)=2.2334\beta+0.647918\log(1/\varepsilon)+o(\log)` (report), consistent with `b=-1/(2f')`; additive Lemma T removes the `\log(1/\varepsilon)` cost at the `O(1/n)` level once positivity suffices.

---

## 5. Exact rational-certificate workflow (Yi Yu adaptation)

External model credited: **Yi Yu, Zenodo 25530047** (created 2026-12-22; certified SU(3) plaquette bounds at `\beta=6`, exact rational certificates, two checkers; no licence listed, **cite only**, not copied) and **report survey** §0/§7. External claims **rStation #2/#11** (unrefereed AI preprints, no explicit licence, cite only) were read only as methodology comparators; **no rStation interval/forced-Hessian claim is imported or assumed**, and our interval certificates are independent.

We adapt the *workflow* (not code/files): a JSON claim list `certificate.json` plus two independent pure-stdlib exact-`Fraction` checkers `cert_checker_lib.py` (mode A: positive power-series interval enclosures for every `I_j(\beta)`; mode B: Stieltjes continued-fraction interval recursion for `t_j=I_{j+1}/I_j`), plus corruption tests (`corrupt_test.py`) where flipping a claimed sign or perturbing a bound must turn PASS into FAIL. Claims:
- `\beta=20`: `q_{43}(-1)<0<q_{44}(-1)` (certified signs on the borderline);
- `\beta=50`: `q_{110}(-9992/10000)<0`, `q_{111}(-1)<0`, `q_{112}(-9992/10000)>0` - certifying the `N_pos(50)=112` adjudication at exact rational evaluation points;
- `\delta_{25}(10)<8\times10^{-3}` with rational upper bound `e^{10}<22027` (Taylor/geometric remainder checked by checker).
Status: **completed**. `sh run_certificates.sh` exit 0: both checkers return `ALL PASS` on all 6 claims (`checker_A.log`, `checker_B.log`); checker A certifies `\delta_{25}(10)\le6.824151\times10^{-3}`, checker B `\le6.925162\times10^{-3}`; both certify exact sign intervals `q_{110}(-0.9992;50)\in[-1.50\times10^{-41},-1.50\times10^{-41}]`, `q_{111}(-1;50)\in[-1.54\times10^{-41},-1.54\times10^{-41}]`, `q_{112}(-0.9992;50)\in[+1.58\times10^{-41},+1.58\times10^{-41}]`. All 6 corruption tests (flip sign, tighten tail bound, wrong degree/point, for each checker) are **REJECTED** (`corruption.log`: `CORRUPTION SUITE PASS`). At `N\approx N_{\rm pos}` the additive `L^2` bound needs only `\sim 10^{-40}` relative accuracy to certify signs at `\beta=50`, so rational outward-rounded (`10^{-110}` grid) interval arithmetic is fast (`<3.5 s` for checkers; `<0.3 s` per sign in checker B).

---

## 6. Agreement / disagreement with parallel and prior work

| Item | report / external prior | This work (independent) | Verdict |
|---|---|---|---|
| `a_*`, `\alpha_*` | report/039/043: `a_*=0.447743204694...`, `\alpha_*=2.233423063746...` via Debye balance `g(\alpha_*)=-1` | Same constants from positive-series saddle + alternating tail; 60-digit values in `thresholds.py` | **AGREES** (`PROVED` derivation independent) |
| `\beta_{\rm fail}(n)` high-precision table | report 130-digit values `n\le128` | Independent 170-digit recomputation matches to `<10^{-8}` at 13 values incl. odd points | **AGREES** |
| `\log n` coefficient | report fit `b=-0.1882` (labelled fit) | Exact `b=-1/(2f'(a_*))=-0.14505049...`; parity constants `c_{\rm odd}=0.797307`, `c_{\rm even}=1.240228` | **REFINES/CORRECTS fit** |
| Parity mechanism | report noted odd/even shift empirically | Exact `M_{\rm even}=\max(-\sin u/u)=0.2172336...` at `u_1=4.493409...`; gap `\log(1/M)/f'=0.442921` | **NEW `PROVED` mechanism** |
| Strict `N_pos` table | report/045: `(20,30,50,60,100)=(44,66,112,134,224)`; report claimed `N_strict(50)=110` | Independent high-precision minima: `q_{110},q_{111}<0<q_{112}`; table matches report/045 | **CONFIRMS 112; REFUTES 110** |
| Tolerance `N_pos` values | report/045 flag `36,56,78` negative | Confirmed strict negativity at those points; `\delta_N<1` near strict threshold | **AGREES** |
| Additive Lemma T | report/044/045/report list as `OPEN` | Proved in single-plaquette/class/linear-pencil model via exact Fourier tail; additive L² bound 2e4-1e43 sharper than `\delta_N`; resolves `O(1/n)` target at `N_pos` | **NEW `PROVED` (model); actual-Wilson remains `OPEN`** |
| Actual 4D `(H2)`/gap | report all `OPEN` | Not addressed; non-Wilson `\beta^8` mismatch and ULBL remain `OPEN` | **AGREES `OPEN`** |

---

## 7. Open problems / blockers

1. **Actual-Wilson additive truncation Lemma T** for 4D coarse-action intermediate laws (non-Wilson, multi-plaquette, growing torus/tuning). The single-plaquette lemma does not transport to non-Wilson `\mu^{(j)}` without a new all-orders positive tail bound.
2. **Uniform Large-Cube Block-Law Lemma (ULBL)** and terminal landing `(CB0)/(CB1)`, `(H2)` - all `OPEN`.
3. **Explicit `d_p` `1/n` coefficient** and rigorous `O(\log^2n/n^2)` remainder in Theorem 2: derived form standard Debye-Olver gives existence; closed-form `d_p` not extracted here (`NUMERICAL` scales as `0.86/n`).
4. **Global positivity certification** for `q_N` on the whole circle via rational interval arithmetic: our certificate verifies exact signs at chosen rational points and a tail bound; full interval subdivision positivity of `q_{44}` etc. is not machine-certified (numeric Newton + analytic balance used). This is a finite-computation gap, not a mathematical one: can be closed by interval branch-and-bound (`OPEN` engineering).
5. **Rational certificate suite complete** (6/6 claims pass both independent checkers; 6/6 corruption tests rejected). It certifies selected exact rational points/tail bound, not full-circle positivity of `q_{112}`; global positivity at `N=112` follows from the analytic balance plus the high-precision minimum scan, not from a machine-checked interval cover (`OPEN` engineering).

---

## 8. Files and reproducibility (pure Python 3 stdlib)

All in `the working archive`:
- `REPORT.md` - this report.
- `core.py` - Decimal `\pi,\cos,\sin`, Bessel `I_n` series/Miller recurrence, ratios `r_n`, `q_N` evaluation at `x=\cos\theta`.
- `asym_check.py` - `a_*`, `f'(a_*)`, `\widetilde C(a_*)`, `M_{\rm even},u_1`, parity constants, Newton minimisation and bisection `\beta_{\rm fail}(N)`.
- `thresholds.py` - independent high-precision `\beta_{\rm fail}(n)` values and three-term asymptotic comparison (run ~4 min at 170-280 digits; output table in §2.3).
- `strict_npos.py`, `strict_npos.log` - borderline strict-positivity minima and `N_pos` table (83 s at 240-320 digits).
- `additive_tail.py`, `additive_tail.log` - exact additive identities, additive vs multiplicative tail bounds, target `3/(16n^2)` resolution, class-density check.
- `certificate.json`, `CERT_README.md`, `cert_checker_lib.py`, `cert_checker_A.py`, `cert_checker_B.py`, `corrupt_test.py`, `run_certificates.sh`, logs `checker_A.log`, `checker_B.log`, `corruption.log` - exact rational-certificate package (Yi Yu workflow adaptation), **ALL PASS / corruption PASS**.
- `_benchB.py`, `_testB.py`, `_probe*.py` - scratch probes (not part of core; safe to ignore).
- To reproduce certificate suite: `cd the working archive && sh run_certificates.sh` (~15 s).
- To reproduce strict positivity table: `python3 strict_npos.py > strict_npos.log` (~83 s); additive tail: `python3 additive_tail.py > additive_tail.log`; thresholds/asymptotic: `python3 asym_check.py` (instant constants) and `python3 thresholds.py` (~4 min for full 13-point table).

Sources credited (read-only): internal report..046, report survey; external methodology only: Yi Yu Zenodo 25530047 (no licence, cite only), rStation #2/#11 (AI-generated, unrefereed, no explicit licence, cite only; no claim assumed), Shoal `shoal/yang-mills-mass-gap` issues #8/#11, an external public claim package pin `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0), Alpöge-Sussman (cite only, no licence), Goldstein-Guevara `qed3-mass-gap` (Apache-2.0), bharathsrivats `fisher-lorentz-formalization` (Apache-2.0), Cohen "One phase or many?"; full survey credit list in `the working archive`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
