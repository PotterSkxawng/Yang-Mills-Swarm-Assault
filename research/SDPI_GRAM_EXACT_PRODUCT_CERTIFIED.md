# report - Certified exact-product Gram optimizer, exact finite-\(n\) thresholds, and Cor. 102 gap intervals

**Slot:** report (Campaign C12, role E2 - Computation/Certification 2) · **Date:** 2026-12-23
**Scope:** exact block algebra, rigorous outward-rounded interval certificates, and conditional consumer constants for the SDPI Gram chain. All certificates are pure Python 3 stdlib and deterministic. **No actual 4D SU(2) Wilson theorem, a Clay-level result/a candidate result closure, or Clay claim is made.**

---

## 0. Verdict at a glance

1. **Actual 4D SU(2) Wilson status remains `OPEN`.** The all-\(f\) Gram inputs \((M1)\)-\((M4)\) of the SDPI chain (`SDPI_GRAM_CLOSE` §4), `(H1)` on all legal tori, `(H2)_diag`, `BP`, and the continuum gap are unchanged; every consumer statement below is `PROVED-CONDITIONAL` on those inputs.

2. **Exact algebra recertified (`PROVED`, machine-checked `Fraction`).** The sharp master inequality \(\delta^2\le \alpha\beta\kappa\), the sharp conditional closure
   \[
   C_B^\ast(n)=\Bigl(1+\frac{K_0}{n}\Bigr)\Bigl(1+\frac{rK_1}{n-K_1}\Bigr)
   =\frac{1+K_0/n}{1-K_1/n}\Bigl(1+\frac{u_0K_1}{mn}\Bigr),\qquad r=\frac u m=1+\frac{u_0}{m},
   \]
   with \(n>K_1\), and its sharpness are recertified independently. For **every** admissible rational \((K_0,K_1,n,C_A^0,m)\), the report rational `Block2` extremizer attains \(\alpha=C_A^0-m\), \(\beta_0=1+K_0/n\), \(\kappa=K_1/n\), has exact frontier \(C_B^{\min}(C_A^0)=C_B^\ast(n)\), passes exact Gram PSD at \(C_B^\ast(n)\), and **fails** at any \(C_B<C_B^\ast(n)\). Also verified: RP-Gaussian \(\rho=1/16\) invariants/frontier, and the clean 4×4 direct-sum strict-gap witness \(\alpha=40/27,\ \beta=8/5,\ \kappa=5/32,\ \delta^2=25/108<10/27=\alpha\beta\kappa\), \(C_B^{\min}(2)=8/5<2<573/280=\beta+\delta^2/(2-\alpha)\).

3. **Exact finite-\(n\) optimizer solved and certified (new; `PROVED` characterization + certified intervals).** For the **exact** dyadic product
   \[
   P_\infty(u)=\prod_{j\ge0}\Bigl(1+\frac{K_0}{n_0 2^j}\Bigr)\Bigl(1+\frac{rK_1}{n_0 2^j-K_1}\Bigr),\qquad
   \varpi(u)=\frac{\min(1/2,1/u)}{P_\infty(u)},\quad u=u_0+m,
   \]
   the exact finite-\(n\) objective is strictly unimodal: on \(u\ge2\), \(d\log\varpi/dm=\frac1m[T(m)-m/(u_0+m)]\) with \(T(m)=\sum_{j\ge0}u_0K_1/(m n_0 2^j+K_1u_0)\) strictly decreasing; the optimum is the boundary \(m=1-a,u=2\) iff
   \[
   S_{\rm sharp}(K_1):=\sum_{j\ge0}\frac{u_0K_1}{(1-a)n_0 2^j+u_0K_1}\le\frac{1-a}{2},
   \]
   and otherwise the unique interior root of \(T(m)=m/(u_0+m)\). The exact finite-\(n\) boundary threshold \(K_1^{**}(a;n_0)\) is the unique positive root of equality in \(S_{\rm sharp}\), and scales linearly in \(n_0\).

4. **Strict separation from the leading threshold (`PROVED`).** For \(0\le a<1\) and \(K_1^\ast=\frac{n_0(1-a)^2}{4(1+a)}>0\),
   \[
   K_1^{**}_{\rm sharp}(a;n_0)\;>\;K_1^\ast .
   \]
   Proof: termwise \(\frac{x}{1+x}<x\) for \(x>0\) gives \(S_{\rm sharp}(K)\le \sum_j \frac{u_0K}{(1-a)n_0 2^j}=\frac{2u_0K}{(1-a)n_0}\), with equality bound \(=(1-a)/2\) at \(K=K_1^\ast\); strict monotonicity of \(S_{\rm sharp}\) forces the root above \(K_1^\ast\). **Counterexample to using \(K_1^\ast\) as an exact-product threshold:** at \(n_0=2,a=0\), \(K_1=0.55>n_0/4=K_1^\ast\) still satisfies \(S_{\rm sharp}(0.55)<1/2\) (certified), so the boundary \(m=1\) is exact-product optimal; the true threshold is \(K_1^{**}=0.594173794563\ldots\).

5. **Certified exact-product optima for all 8 benchmark rows of report** (12-digit display brackets below; exact rational endpoints and certificate widths \(\le2.5\times10^{-24}\) in `certificates.json`; scale \(10^{50}\) outward rounding):

| \(K_0\) | \(K_1\) | \(n_0\) | \(a\) | branch | \(m^\ast\) | \(u^\ast\) | certified \(\varpi^\ast\) | report certified lower | ratio |
|---:|---:|---:|---:|---|---:|---:|---:|---:|---:|
| 0 | 0 | 2 | 0 | boundary (K1=0) | 1 | 2 | 0.500000000000 | 5.000e-1 | 1.000 |
| 0 | 1/4 | 2 | 0 | boundary | 1 | 2 | 0.302810520006-007 | 2.790e-1 | 1.085 |
| 0 | 1/2 | 2 | 0 | boundary | 1 | 2 | 0.181686312003-004 | 1.318e-1 | 1.379 |
| 0 | 1 | 2 | 0 | interior | 1.400063625031-032 | 2.400063625031-032 | 0.063245731871-872 | 2.575e-2 | 2.456 |
| 1 | 1 | 2 | 0 | interior | 1.400063625031-032 | 2.400063625031-032 | 0.026526679294-295 | 9.475e-3 | 2.800 |
| 0 | 1 | 4 | 0 | boundary | 1 | 2 | 0.181686312003-004 | 1.318e-1 | 1.379 |
| 0 | 2 | 4 | 0 | interior | 1.400063625031-032 | 2.400063625031-032 | 0.063245731871-872 | 2.575e-2 | 2.456 |
| 0 | 1/2 | 2 | 1/2 | interior | 1.346858808044-045 | 2.846858808044-845 | 0.121577509373-374 | 8.787e-2 | 1.384 |

   The report table values are valid but were evaluated at the **leading** optimizer \(m_{\rm opt},u_{\rm opt}\) with the rigorous tail bound (4.6); the exact-product optimizer strictly improves every nontrivial row while keeping fully rigorous certificates. Benchmark \(0.063245731871812\) matches the independent referee value \(0.06324573\); boundary \(K_1=1/2\) gives \(0.181686312\) matching report's sharp 2×2 benchmark.

6. **Exact finite-\(n\) threshold table at \(n_0=2\)** (certified brackets; robust column solves the report robust-\(B\) boundary equation, evaluated for comparison):

| \(a\) | leading \(K_1^\ast\) | sharp exact \(K_1^{**}\) | robust exact \(K_1^{**}\) (report closure) |
|---:|---:|---:|---:|
| 0 | 1/2 = 0.5 | 0.594173794563-564 | 1/2 = 0.5 |
| 1/4 | 9/40 = 0.225 | 0.255807800192-193 | 0.236662441615-616 |
| 1/2 | 1/12 = 0.083333333333 | 0.090709655863-864 | 0.088152104249-250 |
| 3/4 | 1/56 = 0.017857142857 | 0.018623822536-537 | 0.018511473670-671 |

   Ordering \(K_1^\ast<K_1^{**}_{\rm robust}<K_1^{**}_{\rm sharp}\) for \(a>0\) is consistent: the sharp closure \(C_B^\ast\le B_{\rm robust}\) has a smaller level product, hence tolerates larger \(K_1\) at the boundary; at \(a=0\) the robust threshold collapses exactly to \(n_0/4=1/2\). The robust values reproduce report's quoted \(0.23666244,0.08815210\) and exact \(n_0/4\).

7. **Cor. 102 gap intervals certified.** Using the verified rational enclosure \(7.389056098930<e^2<7.389056098931\), for every \(\varpi\) bracket we report the dimensionless gaps
   \[
   \ell\,m_\ast^{\rm imp}=\frac{\varpi}{16e^2},\qquad
   \ell\,m_\ast^{\rm Cor102}=\frac{16\varpi}{625e^2},
   \]
   with exact ratio \(625/256=2.44140625\). Benchmark row \((0,1,2,0)\): \(\ell m_\ast^{\rm imp}\in[0.00053496118977,0.00053496118978]\), \(\ell m_\ast^{\rm Cor102}\in[0.0002191201033312,0.0002191201033313]\); at \(\ell=n_0a_0=2a_0\) these are \(m_\ast^{\rm imp}\approx 2.6748\times10^{-4}/a_0\) (vs report certified lower \(1.089\times10^{-4}/a_0\), a 2.456× improvement) and \(m_\ast^{\rm Cor102}\approx1.0956\times10^{-4}/a_0\). Full bracketed columns are in `tables/exact_product_optima.csv`; all remain conditional on the open Wilson inputs.

---

## 1. Exact block conventions and recertified algebra

Let \(T=\begin{pmatrix}A&C\\C^\ast&D\end{pmatrix}\succ0\), \(S=A-CD^{-1}C^\ast\succ0\), \(B_c\succeq0\) on \(H_\parallel\), and
\[
\alpha=\|(T^{-1})_{\perp\perp}\|,\quad \beta_0=\|A^{-1/2}B_cA^{-1/2}\|,\quad
\kappa=\|A^{-1/2}CD^{-1}C^\ast A^{-1/2}\|,\quad
\beta=\|B_c^{1/2}S^{-1}B_c^{1/2}\|,\quad \delta^2=\|D^{-1}C^\ast S^{-1}B_c^{1/2}\|^2 .
\]
For a scalar block (`Block2`) with \(q=C^2/(AD)\), \(S=A-C^2/D\):
\[
\alpha=\frac{1}{D(1-q)}=\frac{A}{DS},\quad \beta_0=\frac{B_c}{A},\quad
\beta=\frac{\beta_0}{1-q}=\frac{B_c}{S},\quad \delta^2=\frac{B_cC^2}{D^2S^2}=\alpha\beta\kappa,
\]
and the Gram inequality \(\frac1{C_A}\operatorname{diag}(0,1)+\frac1{C_B}\operatorname{diag}(B_c,0)\preceq T\) is
\[
\begin{pmatrix}A-B_c/C_B & C\\ C & D-1/C_A\end{pmatrix}\succeq0
\iff C_B\ge C_B^{\min}(C_A):=\frac{B_c}{A-\frac{C^2}{D-1/C_A}}
=\beta+\frac{\delta^2}{C_A-\alpha}.
\]
The general operator proof (`report/167/175`, independently refereed by an earlier working report §3.1) gives the master bound
\[
\delta^2\le\alpha\beta\kappa
\]
via \(D^{-1}C^\ast S^{-1}CD^{-1}=D^{-1/2}M(I-M)^{-1}D^{-1/2}\le \kappa D_A^{-1}\le\kappa\alpha I\), \(M=D^{-1/2}C^\ast A^{-1}CD^{-1/2}\preceq\kappa I\); equality is attained by every scalar/rank-one block. From \(\beta\le\beta_0/(1-\kappa)\), \(\alpha\le u-m\) (\(m>0\)), and \(r=u/m\), the Gram frontier obeys
\[
\beta+\frac{\delta^2}{u-\alpha}\le
\frac{\beta_0}{1-\kappa}\Bigl(1+\frac{\kappa(u-m)}{m}\Bigr)
\le \Bigl(1+\frac{K_0}{n}\Bigr)\Bigl(1+\frac{rK_1}{n-K_1}\Bigr)=C_B^\ast(n)
\]
under \(\beta_0\le1+K_0/n\), \(\kappa\le K_1/n\), \(n>K_1\). Equivalent forms and the exact first-order identity
\[
n(C_B^\ast(n)-1)=K_\infty+\frac{r(K_0+K_1)K_1}{n-K_1},\qquad K_\infty=K_0+rK_1,
\]
are checked exactly for all sample and random parameter sets.

**Rational extremizers.** For admissible rational \((C_A^0,m,K_0,K_1,n)\) with \(C_A^0>m>0\), \(0\le K_1<n\), set \(\alpha_0=C_A^0-m\), \(\kappa_0=K_1/n\) and (report (2.2))
\[
A=\alpha_0\kappa_0(1-\kappa_0),\quad C=\kappa_0,\quad
D=\frac{1}{\alpha_0(1-\kappa_0)},\quad B_c=\Bigl(1+\frac{K_0}{n}\Bigr)A
\]
(with \(C=0,A=1,D=1/\alpha_0\) when \(K_1=0\)). Then \(T\succ0\), \((\alpha,\beta_0,\kappa)=(\alpha_0,1+K_0/n,K_1/n)\) exactly, the exact frontier at \(C_A^0\) equals \(C_B^\ast(n)\), exact Gram PSD holds at \(C_B^\ast(n)\), and fails strictly at \(C_B=C_B^\ast(n)(1-10^{-6})\) (a certified corruption test). A deterministic 100-parameter random grid satisfies all identities and failures; 100 random admissible scalar blocks satisfy \(\delta^2=\alpha\beta\kappa\) and exact frontier identities. The robust report constant satisfies
\[
B_{\rm robust}(u;n)-C_B^\ast(n)=\frac{\beta_0\,u_0\,\kappa^2}{m(1-\kappa)^2}>0
\qquad (K_1>0,\ \kappa=K_1/n,\ u_0=C_A^0-m),
\]
verified exactly in samples: the sharp closure is strictly sharper than the robust one.

**Verified exact witnesses.** RP Gaussian \(\rho=1/16\) block \((A,D,C^2,B_c)=(47/1472,77/1472,675/1472^2,1/31)\): \(\alpha=47/2,\beta_0=1472/1457,\kappa=675/3619,\beta=77/62,\delta^2=675/124=\alpha\beta\kappa\), exact \(C_B^{\min}(50)=2378/1643\), loose Lemma-2 bound \(=\delta^2/(1-\kappa)\) strictly larger. Clean 4×4 direct-sum strict-gap example: channels \([[1/2,1/4],[1/4,4/5]]\) with \(B_c=27/64\) and \([[1/2,0],[0,4/5]]\) with \(B_c=4/5\) give \(\alpha=40/27,\beta=8/5,\kappa=5/32,\delta^2=25/108<10/27\), \(C_B^{\min}(2)=8/5\), scalar Gram \(=573/280>2\).

---

## 2. Exact finite-\(n\) sharp optimizer and threshold theorem

Put \(u_0=1+a\), \(u=C_A^0=u_0+m\), \(r=u/m=1+u_0/m\), require \(n_0>K_1\ge0\) (the first dyadic coarse level \(n_0\) must satisfy the closure validity \(n>K_1\)), and
\[
P_\infty(u)=\prod_{j\in\mathbb Z_{\ge0}}\Bigl(1+\frac{K_0}{n_0 2^j}\Bigr)\Bigl(1+\frac{rK_1}{n_0 2^j-K_1}\Bigr),\qquad
\varpi(u)=\frac{\min(1/2,1/u)}{P_\infty(u)}.
\]

**Theorem (exact-product optimizer).** Assume \(K_1>0\).
- On \(u<2\) (only possible if \(a<1\)), \(\min(1/2,1/u)=1/2\) and every factor of \(P_\infty\) is strictly decreasing in \(m\), so \(\varpi\) is strictly increasing in \(m\in(0,1-a]\).
- On \(u\ge2\), with \(m=u-u_0>0\),
  \[
  \frac{d}{dm}\log\varpi(m)
  =-\frac1{u_0+m}-\sum_{j\ge0}\frac{u_0K_1}{m(m n_0 2^j+K_1u_0)}
  =\frac1m\Bigl[T(m)-\frac{m}{u_0+m}\Bigr],
  \qquad
  T(m)=\sum_{j\ge0}\frac{u_0K_1}{m n_0 2^j+K_1u_0}.
  \]
  \(T(m)\) is strictly decreasing in \(m>0\) (each summand is), \(\lim_{m\to0^+}T(m)=+\infty\), \(\lim_{m\to\infty}T(m)=0\), while \(m/(u_0+m)\) is strictly increasing from \(0\) to \(1\). Hence \(f(m):=T(m)-m/(u_0+m)\) has a unique positive root; \(\varpi\) increases up to it and decreases after it.
- Therefore the global optimizer is the boundary \(m=1-a,u=2\) when \(a<1\) and \(f(1-a)\le0\), i.e.
  \[
  S_{\rm sharp}(K_1)=\sum_{j\ge0}\frac{u_0K_1}{(1-a)n_0 2^j+u_0K_1}\le\frac{1-a}{2}.
  \]
  Otherwise the unique global optimizer is the interior root \(m^\ast>\max(0,1-a)\) of \(f(m)=0\), with \(u^\ast=u_0+m^\ast\) and \(\varpi^\ast=(1/u^\ast)/P_\infty(u_0+m^\ast)\). (For \(K_1=0\), \(P_\infty\) is independent of \(m\); the supremum is \(1/[2P_\infty]\) for \(a<1\), and \(1/[u_0P_\infty]\) as \(m\downarrow0\) for \(a\ge1\).)

**Exact finite-\(n\) threshold.** For \(0\le a<1\), the equation \(S_{\rm sharp}(K_1)=(1-a)/2\) depends only on the ratio \(K_1/n_0\), is strictly increasing and continuous in \(K_1\in(0,\infty)\); \(S_{\rm sharp}(0)=0\), and as \(K_1\uparrow\infty\) each summand tends to \(1\) so the infinite sum diverges. Thus a unique root \(K_1^{**}(a;n_0)>0\) exists, is linear in \(n_0\), and the boundary is optimal iff \(K_1\le K_1^{**}\). For every \(K>0\), termwise \(x/(1+x)<x\) gives
\[
S_{\rm sharp}(K)<\sum_{j\ge0}\frac{u_0K}{(1-a)n_0 2^j}=\frac{2u_0K}{(1-a)n_0}.
\]
At \(K=K_1^\ast=n_0(1-a)^2/[4(1+a)]\) the right side is exactly \((1-a)/2\), so \(S_{\rm sharp}(K_1^\ast)<(1-a)/2\) and hence \(K_1^{**}(a;n_0)>K_1^\ast\) (strict whenever \(a<1\)). This proves point 4 above. The robust closure has a different equation \(S_{\rm rob}(K)=\sum_j u_0K/[(1-a)(n_j-K)+u_0K]=(1-a)/2\); at \(a=0\) it collapses to \(\sum_j K/n_j=2K/n_0=1/2\), giving \(K_1^{**,\rm rob}=n_0/4\) exactly; for \(a>0\) it is strictly below the sharp exact threshold (certified table).

**Certified interval method (all inequalities machine-checked).** Endpoints are integers scaled by \(10^{50}\); every operation uses floor/ceil outward rounding. For \(y\ge0\),
\[
\log(1+y)=2\sum_{k\ge0}\frac{w^{2k+1}}{2k+1},\qquad w=\frac{y}{2+y}\in[0,1),
\]
with rigorous tail \(\le 2w^{2N+1}/((2N+1)(1-w^2))\) evaluated in interval arithmetic. Finite sums use \(J=80\) dyadic levels and exact tail bounds: for \(x_j=x_0 2^{-j}\), \(\log(1+x_j)\in[x_j-x_j^2/2,x_j]\), giving tail lower \(2x_0 2^{-J}-\frac23x_0^2 4^{-J}\) and upper \(2x_0 2^{-J}\); for \(y_j=rK_1/(n_0 2^j-K_1)\), \(y_\ast 2^{-j}\le y_j\le y_0 2^{-j}\) with \(y_\ast=rK_1/n_0\), \(y_0=rK_1/(n_0-K_1)\), giving the same geometric tail bounds. \(T(m)=\sum c/(A2^j+B)\) is bracketed by exact finite sums plus \(2c/(A2^{J}+B)\le\text{tail}\le2c/(A2^J)\). For any rational \(m\), \(f(m)\) is bracketed; bisection on \(m\) gives rational brackets \(m^\ast\in[m_-,m_+]\) with certified opposite signs of \(f\), and monotonicity in \(m\) plus log-\(u\) and \(\exp\) alternating-series brackets gives the \(\varpi\) interval. All threshold bisections use the same outward bounds. The \(e^2\) bracket uses \(e=\sum_{k=0}^{N}1/k!+R\), \(0<R<1/(N!N)\) with \(N=70\).

---

## 3. Correlation with Cor. 102 and report benchmarks

For coarse `(H1)` \(\varpi_0=1/2\) (diagonal SU(2) tori, quoted in report) and hypotheses \((M1)\)-\((M4)\) along a dyadic tower \(n_j=2^j n_0\), the sharp closure at every level gives
\[
\varpi=\frac{\min(1/2,1/u)}{P_\infty(u)},\qquad
\ell\,m_\ast^{\rm imp}=\frac{\varpi}{16e^2},\qquad
\ell\,m_\ast^{\rm Cor102}=\frac{16\varpi}{625e^2},\quad \ell=n_0a_0.
\]
All inputs remain open; this is `PROVED-CONDITIONAL`. Full dimensionless gap brackets per row:

| \(K_0,K_1,n_0,a\) | \(\ell m_\ast^{\rm imp}\) bracket | \(\ell m_\ast^{\rm Cor102}\) bracket |
|---|---|---|
| \(0,0,2,0\) | 0.00422922760114-115 | 0.0017322916254286-287 |
| \(0,1/4,2,0\) | 0.00256130921825-826 | 0.0010491122557977-978 |
| \(0,1/2,2,0\) and \(0,1,4,0\) | 0.00153678553095-096 | 0.0006294673534786-787 |
| \(0,1,2,0\) and \(0,2,4,0\) | 0.00053496118977-978 | 0.0002191201033312-313 |
| \(1,1,2,0\) | 0.00022437472848-849 | 0.0000919038887856-857 |
| \(0,1/2,2,1/2\) | 0.00102835791664-665 | 0.0004212154026564-565 |

Ratio \(m_\ast^{\rm imp}/m_\ast^{\rm Cor102}=625/256\) exactly. In report's convention \(\ell=n_0=2\) (i.e. \(a_0=1\)), benchmark \(K_1=1\) has certified \(m_\ast^{\rm imp}=2.6748\times10^{-4}\) vs report certified lower \(1.089\times10^{-4}\) (2.456×), while the non-certified leading-exponent figure was \(3.203\times10^{-4}\).

---

## 4. Clarifications, errata audit, and corruption tests

1. **No formula error found in earlier working reports/report.** The sharp \(C_B^\ast(n)\), \(K_\infty=K_0+rK_1\), leading optimizer \(K_1^\ast=n_0(1-a)^2/[4(1+a)]\), and the rigorous tail bound \(\log\Gamma\le2K_\infty/n_0+8rK_1^2/(3n_0^2)\) reproduce exactly. report's robust thresholds \(0.23666244,0.08815210\) and exact \(n_0/4\) at \(a=0\) are reproduced.
2. **Threshold qualification (`COUNTEREXAMPLE` to misuse):** \(K_1^\ast\) is the leading-exponent optimizer, **not** the exact-product boundary threshold of the sharp closure. At \(n_0=2,a=0\), \(K_1=0.55>0.5=K_1^\ast\) still has \(f(1)<0\) (boundary optimal); at \(K_1=0.6\) the certified interior root is \(m^\ast=1.00616\ldots\) and strictly beats the boundary. Exact threshold is \(0.594173794563\ldots\).
3. **report finite table:** its certified column evaluates the valid bound at leading \(m_{\rm opt},u_{\rm opt}\); every row is a true lower bound, and every nontrivial row improves strictly under the exact-product optimizer (table in §0).
4. **report reconciliation:** at \(m=\varphi=1.618033989\), the certified \(\log P_\infty=1.805709640\) and value \(0.062779085\ldots\); at the exact optimizer \(m^\ast=1.400063625\ldots\), \(\log P_\infty=1.885232387\) and value \(0.063245731871\ldots\). The two \(\log\Gamma\) values cited in referee notes belong to different \(m\); both values are reconciled.
5. **Corruption/hostile tests all pass (547 PASS / 0 FAIL):** lowering \(C_B^\ast\) by \(10^{-6}\) fails PSD; inverting any bracket is detected; wrong leading-threshold branch at \(K_1=0.55\) and wrong boundary branch at \(K_1=0.6\) are both detected by certified interval signs; \(\varphi\)-point is certified strictly suboptimal at the benchmark; robust-vs-sharp difference identity and positivity verified; PSD oracle rejects non-PSD and accepts valid boundary-zero-determinant matrices; RP and 4×4 strict-gap identities exact.

---

## 5. Files, reproducibility, labels

Pure-stdlib deterministic files in this slot: `certified_engine.py` (outward-rounded interval engine), `checks.py` → `checks.log` (**547 PASS / 0 FAIL**), `certificates.json` (exact rational endpoints for all brackets and threshold tables), `tables/exact_product_optima.csv`, `tables/thresholds.csv`. Reproduce: run `python3 checks.py` in the slot directory. Interval certificates use exact integer arithmetic at scale \(10^{50}\); decimal displays are readability only.

**Labels.** `PROVED`: master inequality recertification, sharp closure/group identities, rational extremizer/sharpness checks, exact finite-\(n\) optimizer characterization and strict \(K_1^{**}>K_1^\ast\) theorem, exact identities, 4×4 strict-gap witness, certified interval brackets of the stated explicit finite-dimensional formulas. `PROVED-CONDITIONAL`: Cor. 102 gap propagation under open \((M1)\)-\((M4)\)+`(H1)`+regularity. `COUNTEREXAMPLE`: using \(K_1^\ast\) or \(n_0/4\) as the exact-product sharp threshold; any sub-\(C_B^\ast\) Gram bound. `OPEN`: actual 4D SU(2) Wilson all-\(f\) level-uniform Gram inputs, \((H2)\), `BP` for Wilson, continuum mass gap; Clay problem remains open. **No a Clay-level result/a breakthrough claim.**

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
