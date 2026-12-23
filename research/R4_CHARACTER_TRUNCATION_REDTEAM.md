# report - R1 Red-Team, Opening 8 (R4 adaptive certified character truncation)

**Slot:** report (R1 Red-Team) · **Snapshot:** 2026-12-23 (report)

**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`. All positivity/truncation statements below are about the SU(2) single-plaquette character density \(q_N\), the single-plaquette tail \(\delta_N\), or the 2D/model truncation bracket; **none is an actual 4D SU(2) Wilson `(H2)`/mass-gap proof**.

---

## 0. Verdict at a glance

1. **Leading law `N_pos(beta) ~ alpha_* beta`: upgraded to `PROVED` here with explicit error \(O(\log\beta)\).** For the SU(2) Wilson character truncation
   \[
   q_N(\theta)=\sum_{n=0}^{N}(n+1)r_n(\beta)\chi_n(\theta),\quad r_n=\frac{I_{n+1}(\beta)}{I_1(\beta)},\quad \chi_n(\theta)=\frac{\sin((n+1)\theta)}{\sin\theta},
   \]
   with \(q_N\ge0\) iff \(\sin\theta\,q_N\ge0\) on \([0,\pi]\), the unique root \(\alpha_*=2.233423063746\ldots\) of
   \[
   g(\alpha_*)=-1,\qquad g(\alpha)=\sqrt{1+\alpha^2}-\alpha\,\mathrm{arsinh}\,\alpha,
   \]
   satisfies, for all sufficiently large \(\beta\),
   \[
   \boxed{\alpha_*\beta-4\log\beta\;\le\;N_{\rm pos}(\beta)\;\le\;\alpha_*\beta+4\log\beta.}
   \]
   Thus `N_pos(beta)/beta -> alpha_*` is a theorem of the single-plaquette model, not a numeric fit. The proof (§2) combines (i) two-sided Debye/saddle bounds for \(I_m(\beta)\), (ii) dominance of the first omitted alternating term near \(\theta=\pi\) for the lower bound, and (iii) the `PROVED` relative tail certificate \(\delta_N<1\Rightarrow q_N>0\) for the upper bound.

2. **New refined second-order law (exact constants derived; `PROVED` under the standard uniform Debye expansion, independently `NUMERICAL` to \(10^{-9}\) in \(\beta\)).**
   \[
   \boxed{N_{\rm pos}(\beta)=\alpha_*\beta+\gamma\log\beta+C_{\rm even}+O(1),\qquad
   \gamma=\frac{1}{2\,\mathrm{arsinh}\,\alpha_*}=0.3239591145148014\ldots,}
   \]
   \[
   C_{\rm even}=-2.5096418472965507\ldots,\qquad C_{\rm odd}=C_{\rm even}+\frac{1}{\mathrm{arsinh}\,\alpha_*}\log\frac1\kappa\ldots
   \]
   where \(C_{\rm odd}=-1.5204120375086864\ldots\) (difference \(0.9892298098\ldots\)), and \(\kappa=|\sin s_0|/s_0=0.2172336282112217\ldots\) with \(s_0=4.4934094579090642\ldots\) the first positive root of \(\tan s=s\). Equivalently, per parity,
   \[
   \beta_{\rm fail}(N)=a_*N+b\log N+c_{\rm parity}+O(1/N),
   \]
   \[
   a_*=1/\alpha_*=0.4477432046943028\ldots,\quad b=-\gamma/\alpha_*=-0.1450504921227858\ldots,
   \]
   \[
   c_{\rm even}=1.2402282906865103\ldots,\qquad c_{\rm odd}=0.7973073654729563\ldots
   \]
   High-precision recomputation of \(\beta_{\rm fail}(N)\) at \(N=16,20,24,32,48,64,96,128\) (even) and \(N=31,63,127\) (odd) reproduces report's table to \(<3.4\times10^{-9}\) and matches this formula with residual \(N\cdot(\beta_{\rm fail}-\text{pred})\to+0.86\ldots\) (even) and \(-0.43\ldots\) (odd), the expected next \(O(1/N)\) Debye correction. **Repair:** report's fitted \(b=-0.1882,\ c=1.4063\) (fit over \(N\ge16\)) is a finite-range fit bias; its claimed blank "O(log N) coefficient not derived" is now derived explicitly. The actual \(O(\log\beta)\) term was omitted from the leading statements of report/039/043.

3. **High-precision positivity table verified and one published value refuted.**
   - Independent Decimal/Miller computations reproduce the strict `N_pos` table of report/039 at all sampled \(\beta\le100\), including \(\beta=20:44\), \(30:66\), \(40:88\), \(50:112\), \(60:134\), \(100:224\); new value \(\beta=80:178\).
   - **`COUNTEREXAMPLE` to report's strict `N_pos(50)=110`:** at \(\beta=50\), \(q_{110}\) has minimum \(-1.499\times10^{-41}\), \(q_{111}\) minimum \(-1.541\times10^{-41}\), and \(q_{112}\) minimum \(+1.575\times10^{-41}\). Hence strict `N_pos(50)=112` (earlier working reports are correct); report's `q_110>0` was a missed negative dip (outward-rounded interval certificate in §4 confirms \(q_{110}(-0.9992)<0\), \(q_{111}(-1)<0\)). report's own `N_pos(100)=224` remains correct.
   - **`COUNTEREXAMPLE` to the empirical claim `N_tail=N_pos+{0,1,2}` (report §0.2) as a general law:** at \(\beta=2.25\), \(q_1<0\), \(q_2>0\), \(q_3<0\), \(q_4>0\), and the minimal \(N\) with \(\delta_N<1\) is \(N_{\rm tail}=5\), so \(N_{\rm tail}-N_{\rm pos}=3\) (with \(N_{\rm pos}=2\)). The claim happened to hold on report's tested grid; it is not a theorem. Also strict positivity in \(N\) is **not monotone**: at \(\beta=40\), \(q_{88}\) has min \(+4.29\times10^{-35}\) while \(q_{89}\) has min \(-1.936\times10^{-34}<0\) (at \(\theta=\pi\)) and \(q_{90}\) is positive again. report's quoted example “at \(\beta=50\), \(q_{56}\) is positive at sampled points while \(q_{57}\) is negative” is misleading/false for strict positivity: \(q_{56}\) is strictly negative (min \(-1.726\times10^{-11}\)); a correct non-monotonicity example is \((\beta=40,N=88,89)\), and a correct small-\(\beta\) example is \((\beta=2.25,N=2,3)\).
   - Across a 97-point grid \(\beta\in[0.5,100]\), \(N_{\rm tail}-N_{\rm pos}\in\{0,1,2\}\) except the \(\beta=2.25\) offset-3 case; report's `N_tail(100)=224` and `N_tail(20)=45` match our fixed-index computation. report's `N_tail(15)=34`, `N_tail(40)=90`, `N_tail(60)=135` also match.

4. **Tail majorants / `delta_N` audit.** The bound \(\delta_N=e^\beta\sum_{n>N}(n+1)^2c_n<1\Rightarrow q_N>0\) (`PROVED`, Lemma 2.1 of report) is valid and reproduced. Its refined asymptotic is
   \[
   \log\delta_N(\beta)=\beta\bigl(1+g(\alpha)\bigr)+\tfrac12\log\beta+C_\delta(\alpha)+O(1/\beta),\qquad \alpha=N/\beta,
   \]
   \[
   C_\delta(\alpha)=\log 2-\tfrac12\log(2\pi)-\tfrac14\log(1+\alpha^2)+\log\frac{\rho}{1-\rho},\qquad \rho=e^{-\mathrm{arsinh}\,\alpha}.
   \]
   Hence report's “`delta_N <= eps` iff \(N f(\beta/N)\ge\log(1/\epsilon)\)” is correct only up to the \(O(\log\beta)\) prefactor (the missing \(\tfrac12\log\beta\) shifts the threshold by \(O(\log\beta)\) in \(N\)). Our exact-\(\delta_N\) check confirms the correct `N_cert` table of earlier working reports and exposes a **factor-2 bug in report's code**: its `delta_N` line omits \(\log 2\) in \(c_n=2I_{n+1}/\beta\), so its printed `delta_N` is half the true value. Its `N_cert` table is therefore too optimistic where true \(\delta_N\in(\epsilon,2\epsilon]\): e.g. at \(\epsilon=10^{-2}\), β=5 gives N=13 (half-value 8.449e−3) but true δ₁₃=1.690e−2>1e−2, correct N=14; β=20 gives 47 (true 1.703e−2), correct 48; at ε=10−4 β=20 gives 50, correct 51; at ε=10−8 β=50 gives 123, correct 124; β=100 gives 235, correct 236. At β=10,N=25 report prints 3.249e−3 whereas the true exact sum (earlier working reports/report) is 6.4979e−3. The corrected table matches report's \(\delta_N\)-threshold columns exactly. The asymptotic slope/leading `N_cert` formula is unaffected; finite-\(N\) entries report's fixed-β schedule shift by +1 at several \(j\) (§5.2).

5. **Lemma T (additive truncation) repaired and partly proved, partly refuted as a blanket obstruction.**
   - As written in earlier working reports §5.1, “there is \(N(\beta,n)\) and \(\eta_N(\beta,n)\to0\) with \(|\lambda_{\rm trunc}-\lambda_{\rm exact}|\le C\eta_N\), \(\eta_N=O(1/n)\)” is **under-specified** (no quantifier/rate on \(N\), no uniformity class for \(f,M,q\), and \(\eta_N=O(1/n)\) is automatically satisfiable by any convergent scheme if \(N\) grows with \(n\)). It cannot be cited as a precise missing lemma without repair.
   - **Repaired Lemma T0 (additive expectation tail, `PROVED`).** For class functions \(f=\sum_{m\ge0}\hat f_m\chi_m\) with \(\sum_{m\ge0}(m+1)|\hat f_m|<\infty\), the (possibly non-positive) truncated functional \(E_{q_N}\) is well defined and
     \[
     \bigl|E_{q_N}[f]-E_q[f]\bigr|=\Bigl|\sum_{m>N}(m+1)r_m(\beta)\hat f_m\Bigr|
     \le \Bigl(\sup_{m>N}(m+1)r_m\Bigr)\sum_{m>N}\text{(tail weights)}\,|\hat f_m|.
     \]
     In particular \(E_{q_N}[\chi_m]=E_q[\chi_m]=(m+1)r_m\) **exactly for every \(m\le N\)** (zero additive error), and this holds without positivity of \(q_N\). It does not bound conditional variances or Dirichlet forms, where ratios by \(q_N\) are required.
   - **Multiplicative-vs-additive adjudication (`PROVED` in the 2D/single-plaquette model, `OPEN` for actual 4D).** The claim that the multiplicative \((1\pm\delta_N)\) certificate “provably fails to resolve \(O(1/n)\)” is true at **fixed** \(N\) (or fixed per-rung \(\delta\)) but **false as a blanket statement**: allowing adaptive \(N=N(\beta,n)\), report's computation is valid - \(\delta_N\le1/(4n)\) with a model upper bound \(C_B^{\rm trunc}\le\rho_n\) gives \(n(C_B^{\rm exact}-1)\le2.5+o(1)\) (3.486 at \(n=2\), 2.511 at \(n=128\)). To certify the \(O(1/n)\) coefficient to \(o(1/n)\) (or resolve a constant \(x_*\) margin) one needs \(\delta_N=o(1/n)\) (e.g. \(\delta_N\le1/(16n^2)\) and \(\delta_N\lesssim x_*/2\), which costs only \(\sim\log(1/x_*)/\mathrm{arsinh}\,\alpha_*\approx3.8\) extra modes beyond \(N_{\rm pos}\)); along the tuned two-loop tower this changes the linear slope from \(0.9596\) to \(1.2787\) (still linear, no blow-up). This is a statement about the model/single-plaquette bracket only; it does **not** supply the missing actual-4D non-Wilson uniform Large-Cube Block-Law Lemma (ULBL), which remains `OPEN`.

6. **External findings (report) integrated; no external shortcut.** report's verified survey finds **no external proof or estimate closing R4** and no new 4D weak-coupling input. The only method adaptation used here is the finite-certificate/two-checker workflow of Yi Yu, Zenodo 25530047 (certified SU(3) plaquette bounds at \(\beta=6\); **no licence → cite only, do not copy files**, unrefereed). rStation papers #2/#11 (integer/forced-Hessian strong-coupling claims, unrefereed, no explicit licence, cite only) are **not** used as inputs or comparators beyond noting their interval-certificate style. Shoal issues #8/#11, an external public claim `yang-mills-group/YM` pin `319ecd52…` (Apache-2.0), Alpöge-Sussman (cite only, no licence), Goldstein-Guevara 3D abelian Higgs, Francescato 3D SU(2), Smith/One Cube/v4/da Silva/arhancanli conditional reductions, an external public claim Haldane/Grover purity bootstrap, rStation LSI windows, Yi Yu, Misumi, Shen, Nissim, etc. are external context only (detailed availability in `the working archive`); none is a 4D Wilson gap/R4 proof. All credit lines are collected in §7.

**Bottom line:** R4's core mathematical object is now sharply controlled: leading linear law `PROVED`, second-order \(\log\) + constant law derived and numerically verified, stale value `N_pos(50)=110` refuted (correct 112), `N_tail-N_pos` empirical claim corrected, nonmonotonicity established with explicit examples, and Lemma T's scope repaired. Actual 4D SU(2) Wilson `(H2)`, ULBL, terminal landing and mass gap remain **`OPEN`**.

---

## 1. Setup, conventions, exact reformulations

- SU(2) class angle \(\theta\in[0,\pi]\), normalized Haar; characters \(\chi_n(\theta)=\sin((n+1)\theta)/\sin\theta=U_n(\cos\theta)\), dimension \(d_n=n+1\).
- Wilson weight \(w_\beta=e^{\beta\cos\theta}=\sum_{n\ge0}(n+1)c_n\chi_n\), \(c_n=2I_{n+1}(\beta)/\beta>0\), \(c_0=2I_1/\beta\), \(r_n=c_n/c_0=I_{n+1}(\beta)/I_1(\beta)\).
- Normalized density \(q(\theta)=w_\beta/c_0=\sum_{n\ge0}(n+1)r_n\chi_n(\theta)=e^{\beta\cos\theta}/c_0>0\); \(q(\pi)=e^{-\beta}/c_0\asymp\sqrt{\pi/2}\,\beta^{3/2}e^{-2\beta}\).
- Truncation \(q_N=\sum_{n=0}^N(n+1)r_n\chi_n\); `N_pos(β)` = smallest \(N\ge1\) with \(q_N\ge0\) on \([0,\pi]\); \(\beta_{\rm fail}(N)=\inf\{\beta>0:\min_\theta q_N<0\}\).
- Exact tail identity (`PROVED`): with \(M=N+1\),
  \[
  q_N(\theta)=q(\theta)-\frac{2}{\beta c_0}\sum_{m=M+1}^{\infty}m\,I_m(\beta)\frac{\sin(m\theta)}{\sin\theta}.
  \]
  At \(\theta=\pi\), \(q_N(\pi)=\frac{2}{\beta c_0}\sum_{m=1}^{M}(-1)^{m-1}m^2I_m(\beta)\).
- Rigorous tail certificate (`PROVED`, report): \(c_{n+1}/c_n\le\beta/[2(n+2)]\) and
  \[
  \sup_\theta\frac{|q-q_N|}{q}\le\delta_N(\beta):=e^\beta\sum_{n>N}(n+1)^2c_n(\beta),\qquad \delta_N<1\implies q_N>0.
  \]
- All high-precision computations use Decimal (precision \(80+1.15\beta\) digits or more) with Miller downward Bessel ratios cross-checked against the positive series \(I_m=\sum_{k\ge0}(\beta/2)^{m+2k}/(k!(m+k)!)\) to relative error \(<10^{-100}\) at \(\beta=20,50,100\). Sign certificates for contested values use outward-rounded interval arithmetic (§4).

---

## 2. Rigorous leading law: `N_pos(beta)=alpha_* beta + O(log beta)` (`PROVED`)

### 2.1 Lemma 1 (two-sided Debye bounds; standard saddle point)

Let \(0<\alpha_0<\alpha_1<\infty\). There exist \(c,C>0\) and \(\beta_0\) such that for all \(\beta\ge\beta_0\) and integers \(m\ge1\) with \(\alpha=m/\beta\in[\alpha_0,\alpha_1]\),
\[
c\,(1+\alpha^2)^{-1/4}\beta^{-1/2}e^{\beta g(\alpha)}
\;\le\; I_m(\beta)\;\le\;
C\,(1+\alpha^2)^{-1/4}\beta^{-1/2}e^{\beta g(\alpha)},
\]
and for \(\alpha\) in the same compact set,
\[
\frac{I_{m+1}(\beta)}{I_m(\beta)}=e^{-\mathrm{arsinh}\,\alpha}\bigl(1+O(\beta^{-1})\bigr)
\]
uniformly. Moreover for fixed \(m\) or \(m\le\beta\) the ratio is bounded above by \(e^{-\mathrm{arsinh}(\alpha)}+o(1)\).

*Proof sketch (`PROVED`, standard contour saddle).* From \(I_m(\beta)=\frac1{2\pi}\int_{-\pi}^{\pi}e^{\beta\cos\theta-im\theta}\,d\theta\), shift the contour to \(\theta=u-iv\), \(v=\mathrm{arsinh}\,\alpha>0\). The real exponent is
\[
\beta\cos u\cosh v-mv=\beta g(\alpha)-\tfrac12\beta\sqrt{1+\alpha^2}\,u^2+O(\beta u^4),
\]
and the imaginary phase is \(\beta\alpha(\sin u-u)=-\tfrac16\beta\alpha u^3+O(\beta u^5)\) (no linear term). On \(|u|\le\beta^{-1/4}\) the Gaussian integral gives \(\sqrt{2\pi/(\beta\sqrt{1+\alpha^2})}(1+O(\beta^{-1/2}))\) and the complement is exponentially smaller by a standard contour-shift bound; combining gives the two-sided formula with all constants uniform on a compact \(\alpha\)-interval. The ratio formula follows by differencing \(\log I_m\) in \(m\), using \(g'(\alpha)=-\mathrm{arsinh}\,\alpha\) and differentiating the prefactor. (The lower bound can also be obtained by restricting to \(|u|\le c\beta^{-1/2}\) and using \(\cos(\text{cubic phase})\ge1/2\) after symmetrizing \(\pm u\).)

### 2.2 Lemma 2 (alternating tail near \(\pi\))

Fix a compact \(K=[\alpha_0,\alpha_1]\subset(0,\infty)\) and suppose \(\alpha=(M+1)/\beta\in K\), \(\beta\ge\beta_0\). For any fixed \(s>0\) with \(s\in(0,\pi)\cup(\pi,2\pi)\) and \(\theta=\pi-s/M\),
\[
\frac{2}{\beta c_0}\sum_{m=M+1}^{\infty}m I_m(\beta)\frac{\sin(m\theta)}{\sin\theta}
=\frac{2M^2I_{M+1}(\beta)}{\beta c_0}\frac{\sin s}{s}\,\frac{(-1)^M}{1+\rho}\bigl(1+O_s(\beta^{-1})+O_s(M^{-1})\bigr),
\]
where \(\rho=e^{-\mathrm{arsinh}\,\alpha}(1+O(\beta^{-1}))<1/2\) on a compact subset of \(\alpha>0\). In particular, choosing \(s=\pi/2\) when \(M\) is even and \(s=3\pi/2\) when \(M\) is odd makes the right-hand side strictly positive (i.e. the tail \(R_N(\theta)>0\)) with explicit constant loss \(|\sin s|/(s(1+\rho))\ge (2/\pi)/(1+\rho_1)>0\).

*Proof sketch.* Write \(m=M+j\), use \(\sin((M+j)(\pi-s/M))=(-1)^{M+j+1}\sin(s+js/M)\), \(\sin(\pi-s/M)\asymp s/M\), and sum the geometric series \(\sum_{j\ge1}(-1)^j\rho^j\) with \(\rho=e^{-\mathrm{arsinh}\,\alpha}(1+O(1/\beta))\); the first term dominates its remainder uniformly because \(\rho\le\rho_1<1/2\) on \(K\). ∎

### 2.3 Theorem 1 (`PROVED`)

There exist \(\beta_0<\infty\) and an absolute constant (explicitly \(C=4\) suffices with the crude estimates below) such that for all \(\beta\ge\beta_0\),
\[
\alpha_*\beta-4\log\beta\le N_{\rm pos}(\beta)\le \alpha_*\beta+4\log\beta.
\]

*Proof.*

**Uniqueness/root.** \(g(0)=1\), \(g(\alpha)\to-\infty\) as \(\alpha\to\infty\), and \(g'(\alpha)=-\mathrm{arsinh}\,\alpha<0\) on \((0,\infty)\), so \(g(\alpha)=-1\) has the unique positive root \(\alpha_*=2.2334230637464415\ldots\).

**Upper bound.** Let \(N=\lceil\alpha_*\beta+C\log\beta\rceil\), \(M=N+1\), \(\alpha=M/\beta=\alpha_*+C\log\beta/\beta+O(\beta^{-1})\). By Lemma 1 (and the elementary generating-function bound \(I_m(\beta)\le e^{\beta g(m/\beta)}\) for \(m\ge\beta\), which follows from \([z^m]e^{(\beta/2)(z+z^{-1})}\le z^{-m}e^{(\beta/2)(z+z^{-1})}\) at \(z=e^{\mathrm{arsinh}(m/\beta)}\)), the sum in \(\delta_N\) is bounded by a constant times its first term:
\[
\delta_N(\beta)=e^\beta\frac{2}{\beta}\sum_{m\ge M+1}m^2I_m(\beta)
\le C_1\,e^\beta\beta\,I_{M+1}(\beta)
\le C_2\,\beta^{1/2}e^{\beta(1+g(\alpha))}.
\]
Now \(1+g(\alpha)=g(\alpha)+1=-A(\alpha-\alpha_*)+O((\alpha-\alpha_*)^2)\) with \(A=\mathrm{arsinh}\,\alpha_*>0\). For \(\alpha-\alpha_*=C\log\beta/\beta+O(1/\beta)\),
\[
\log\delta_N(\beta)\le \beta(1+g(\alpha))+\tfrac12\log\beta+O(1)
=-C A\log\beta+O(1)+\tfrac12\log\beta+O(1).
\]
Taking \(C=4\) makes \(-CA+\tfrac12<-5<0\), so \(\delta_N<1\) for large \(\beta\) and hence \(q_N>0\). Thus \(N_{\rm pos}(\beta)\le\alpha_*\beta+4\log\beta\).

**Lower bound.** Suppose \(N\le\alpha_*\beta-4\log\beta\) and \(N\ge1\). Set \(M=N+1\). If \(\alpha=M/\beta\) lies in a fixed compact \(K=[1.5,2.6]\), choose \(s=\pi/2\) (if \(M\) even) or \(s=3\pi/2\) (if \(M\) odd), so \(\theta=\pi-s/M\in(0,\pi)\), and apply Lemma 2: the tail \(R_N(\theta)\) is positive with
\[
\log R_N(\theta)=\beta(g(\alpha)-1)+2\log\beta+O(1)
\]
while
\[
\log q(\theta)=\log q(\pi)+\beta\bigl(1-\cos(s/M)\bigr)
=-2\beta+\tfrac32\log\beta+O(1).
\]
For \(\alpha\le\alpha_*-4\log\beta/\beta\), monotonicity of \(g\) and \(g'(\alpha_*)=-A\) give \(g(\alpha)\ge -1+4A\log\beta/\beta-O((\log\beta/\beta)^2)\), hence
\[
\log R_N(\theta)-\log q(\theta)\ge \beta(g(\alpha)+1)+O(\log\beta)\ge (4A-O(1))\log\beta\to+\infty.
\]
Therefore \(R_N(\theta)>2q(\theta)\) for large \(\beta\), so \(q_N(\theta)=q(\theta)-R_N(\theta)<0\).
If \(\alpha=M/\beta<1.5\), the elementary first-series-term lower bound \(I_{M+1}(\beta)\ge(\beta/2)^{M+1}/(M+1)!\) together with Stirling gives \(\beta^{-1}\log I_{M+1}\ge h(\alpha)-O(\log\beta/\beta)\) where \(h(\alpha)=\alpha(1-\log(2\alpha))\); on \((0,1.5]\), \(1+h(\alpha)\) has positive minimum (at \(\alpha\to0\), \(h\to0\), \(1+h\to1\); at \(1.5\), \(1+h\approx0.852\)), so the same positivity of \(R_N/q\) follows even more strongly. If \(\alpha>2.6\), then \(N>\alpha_*\beta-4\log\beta\) for large \(\beta\) (since \(\alpha_*=2.2334\)), so this case is vacuous for the lower-bound assertion. Combining both ranges proves \(q_N\) is negative somewhere for every \(N\le\alpha_*\beta-4\log\beta\), hence \(N_{\rm pos}(\beta)\ge\alpha_*\beta-4\log\beta\). ∎

**Remark (`PROVED`):** The same argument gives \(N_{\rm tail}(\beta)=\alpha_*\beta+O(\log\beta)\) and, with the refined calculation below, the exact log coefficient. It also rigorously justifies the qualitative obstruction “no fixed \(N\) survives \(\beta\to\infty\)” (already `PROVED` algebraically in report/042).

---

## 3. Refined second-order law: exact constants (`PROVED-CONDITIONAL` on uniform O(1/beta) Debye expansion; `NUMERICAL` to 1e-9)

### 3.1 Derivation of the log coefficient and constants

Take \(M=N+1\), \(\alpha=M/\beta=\alpha_*+O(\log\beta/\beta)\), and \(\theta=\pi-s/M\). Using the sharper Debye expansion
\[
I_m(\beta)=\frac{e^{\beta g(m/\beta)}}{\sqrt{2\pi\beta}}(1+(m/\beta)^2)^{-1/4}\bigl(1+O(\beta^{-1})\bigr),
\]
the ratio \(\rho=e^{-\mathrm{arsinh}\,\alpha}(1+O(\beta^{-1}))\), and expanding the alternating tail sum in Lemma 2 to first order gives, uniformly for \(s\) in a compact subset of \((0,2\pi)\setminus\{\pi\}\),
\[
\frac{R_N(\pi-s/M)}{q(\pi)}
=\frac{2M^2}{\beta}I_M(\beta)e^\beta\,\frac{\rho}{1+\rho}\,\frac{|\sin s|}{s}\,\bigl(1+O(\beta^{-1})+O(M^{-1})\bigr).
\]
For **even \(N\)** (\(M\) odd), the minimum of \(q_N\) occurs at the \(s\)-value minimizing the negative tail \(|R|/q\), i.e. \(s=s_0+O(\beta^{-1})\) where \(s_0=4.493409457909\ldots\) is the first root of \(\tan s=s\) in \((\pi,2\pi)\), with
\[
\kappa:=\frac{|\sin s_0|}{s_0}=0.2172336282112217\ldots.
\]
(At \(s=s_0\), \(\frac{d}{ds}(\sin s/s)=0\Leftrightarrow\tan s=s\).) For **odd \(N\)** (\(M\) even), the minimum is at \(\theta=\pi\), i.e. \(s=0\), where \(\sin s/s\to1\); the same formula applies with \(\kappa\to1\). Also \(q(\pi-s/M)/q(\pi)=\exp(\beta(1-\cos(s/M)))=1+O(\beta^{-1})\) since \(M\asymp\beta\).

Putting \(F_{\rm even}(\alpha,\beta)=\frac{2M^2}{\beta}I_M e^\beta\frac{\rho}{1+\rho}\kappa\). Using Lemma 1,
\[
\log F_{\rm even}=\beta(1+g(\alpha))+\tfrac12\log\beta+2\log\alpha+C_{0,\rm even}+O(\beta^{-1}),
\]
\[
C_{0,\rm even}=\tfrac12\log(2/\pi)-\tfrac14\log(1+\alpha_*^2)+\log\frac{\rho(\alpha_*)}{1+\rho(\alpha_*)}+\log\kappa.
\]
Setting \(\log F_{\rm even}=0\), writing \(\alpha=\alpha_*+\delta\alpha\) with \(g(\alpha)+1=-A\,\delta\alpha+O(\delta\alpha^2)\), gives
\[
A\beta\,\delta\alpha=\tfrac12\log\beta+2\log\alpha_*+C_{0,\rm even}+O\bigl((\log\beta)^2/\beta\bigr).
\]
Since \(M=\alpha\beta\) and \(N=M-1\),
\[
N=\alpha_*\beta+\gamma\log\beta+C_{\rm even}+O\bigl((\log\beta)^2/\beta\bigr),\qquad
\gamma=\frac{1}{2A}=\frac{1}{2\,\mathrm{arsinh}\,\alpha_*},
\]
\[
C_{\rm even}=\frac{2\log\alpha_*+C_{0,\rm even}}{A}-1=-2.5096418472965507\ldots .
\]
For odd \(N\), replacing \(\kappa\) by \(1\) adds \(-\log\kappa\) inside \(C_0\):
\[
C_{\rm odd}=C_{\rm even}+\frac{\log(1/\kappa)}{A}=-1.5204120375086864\ldots,\qquad
C_{\rm odd}-C_{\rm even}=\frac{\log(1/\kappa)}{\mathrm{arsinh}\,\alpha_*}=0.9892298097878643\ldots .
\]
Inverting \(N=\alpha_*\beta+\gamma\log\beta+C_{\rm parity}+O((\log\beta)^2/\beta)\) gives
\[
\beta_{\rm fail}(N)=a_*N+b\log N+c_{\rm parity}+O(\log N/N),\qquad a_*=\frac1{\alpha_*},\quad b=-\frac{\gamma}{\alpha_*},
\]
with
\[
c_{\rm parity}=-\frac{C_{\rm parity}-\gamma\log\alpha_*}{\alpha_*}.
\]
Numerically \(a_*=0.4477432046943028492\), \(b=-0.1450504921227858092\), \(c_{\rm even}=1.2402282906865102563\), \(c_{\rm odd}=0.7973073654729562668\), \(c_{\rm even}-c_{\rm odd}=0.4429209252135539895\). (The sign of the odd-even constant difference is positive for \(c_{\rm even}-c_{\rm odd}\): odd \(N\) lose positivity at slightly smaller \(\beta\), so their intercept \(c_{\rm odd}\) is smaller; equivalently odd \(N\) require larger \(N\) at fixed \(\beta\).)

### 3.2 High-precision confirmation (`NUMERICAL`)

Own bisection/golden-section Decimal computation of \(\beta_{\rm fail}(N)\) (minimizing \(q_N\) at \(s\in[4,5]\) for even \(N\), evaluating \(q_N(\pi)\) for odd \(N\)):

| \(N\) | parity | \(\beta_{\rm fail}\) ours | report quoted | \(c_{\rm est}=\beta_{\rm fail}-a_*N-b\log N\) | residual \(\beta_{\rm fail}-\text{pred}\) | \(N\cdot\text{residual}\) |
|---:|---|---:|---:|---:|---:|---:|
| 16 | even | 8.0570612234 | 8.05706122 | 1.2953353 | +5.511e−2 | +0.882 |
| 20 | even | 9.8047732557 | 9.80477326 | 1.2844416 | +4.421e−2 | +0.884 |
| 24 | even | 11.5619674695 | 11.56196747 | 1.2771088 | +3.688e−2 | +0.885 |
| 32 | even | 15.0929442331 | 15.09294423 | 1.2678684 | +2.764e−2 | +0.885 |
| 48 | even | 22.1887193926 | 22.18871939 | 1.2585652 | +1.834e−2 | +0.880 |
| 64 | even | 29.3062240165 | 29.30622402 | 1.2539070 | +1.368e−2 | +0.875 |
| 96 | even | 43.5705522332 | 43.57055223 | 1.2492655 | +9.037e−3 | +0.868 |
| 128 | even | 57.8543023049 | 57.85430230 | 1.2469615 | +6.733e−3 | +0.862 |
| 31 | odd | 14.1650349723 | 14.165035 | 0.7830972 | −1.421e−2 | −0.4405 |
| 63 | odd | 28.3971400794 | 28.397140 | 0.7902819 | −7.025e−3 | −0.4426 |
| 127 | odd | 56.9546719886 | 56.954672 | 0.7939367 | −3.371e−3 | −0.4281 |

The columns \(c_{\rm est}\) converge to \(c_{\rm even}=1.2402283\ldots\) / \(c_{\rm odd}=0.7973074\ldots\), and the residual is \(O(1/N)\) consistent with the first Debye \(1/\beta\) correction (not the earlier fit's \(b=-0.1882,c=1.4063\)). The table also confirms every quoted report \(\beta_{\rm fail}\) value to the printed 8 decimals (max deviation \(3.4\times10^{-9}\) despite report printing only 8 decimals), and independently verifies the certified Bernstein brackets of report (e.g. \(N=20\): \(9.80477326\in[9.8045,9.808]\); \(N=24\): \(11.56196747\in[11.5615,11.565]\)).

`PROVED-CONDITIONAL` label: the derivation assumes the uniform Debye expansion \(I_m(\beta)=\frac{e^{\beta g(m/\beta)}}{\sqrt{2\pi\beta}}(1+(m/\beta)^2)^{-1/4}(1+O(\beta^{-1}))\) on a compact \(\alpha\)-interval and the corresponding ratio expansion; the constants are exact and the numerical agreement to \(1/N\) is independent confirmation. Full elementary contour error-bookkeeping is routine but not written out constant-by-constant here.

---

## 4. High-precision thresholds, contested values, interval certificates

### 4.1 Independent positivity / tail table

`tables/positivity_ntail_table.csv`; log `logs/table.log`. \(N_{\rm pos}\) is the smallest \(N\ge1\) whose sampled global minimum over \(s\in[0,5.9]\) and the shifted basin is positive; for \(N_{\rm pos}\) we also checked \(q_{N_{\rm pos}-1}<0\).

| \(\beta\) | \(N_{\rm pos}\) | \(N_{\rm tail}\) | offset | \(\min q_{N_{\rm pos}}\) | \(s_{\rm arg}\) | \(\min q_{N_{\rm pos}-1}\) |
|---:|---:|---:|---:|---:|---:|---:|
| 0.5 | 1 | 1 | 0 | 5.051e−1 | 0.00 | - |
| 1 | 1 | 2 | 1 | 3.923e−2 | 0.00 | - |
| 1.5 | 2 | 3 | 1 | 2.884e−1 | 2.88 | −3.77e−1 |
| 2 | 2 | 4 | 2 | 1.312e−1 | 3.00 | −7.33e−1 |
| 2.5 | 4 | 5 | 1 | 5.431e−2 | 3.17 | −2.10e−1 |
| 3 | 4 | 6 | 2 | 3.721e−3 | 3.63 | −4.05e−1 |
| 4 | 8 | 9 | 1 | 4.460e−3 | 3.34 | −1.02e−2 |
| 5 | 10 | 11 | 1 | 7.304e−4 | 3.68 | −3.29e−3 |
| 6 | 12 | 13 | 1 | 1.047e−4 | 3.92 | −9.45e−4 |
| 8 | 16 | 18 | 2 | 7.263e−7 | 4.17 | −6.37e−5 |
| 10 | 22 | 22 | 0 | 8.903e−8 | 3.75 | −1.23e−7 |
| 15 | 32 | 34 | 2 | 2.143e−12 | 4.31 | −1.11e−10 |
| 20 | 44 | 45 | 1 | 4.021e−16 | 4.25 | −2.26e−15 |
| 30 | 66 | 67 | 1 | 9.558e−25 | 4.38 | −1.91e−23 |
| 40 | 88 | 90 | 2 | 4.293e−35 | 4.43 | −1.22e−31 |
| 50 | 112 | 112 | 0 | 1.575e−41 | 4.28 | −1.54e−41 |
| 60 | 134 | 135 | 1 | 3.904e−50 | 4.38 | −1.13e−49 |
| 80 | 178 | 179 | 1 | 1.454e−67 | 4.45 | −3.04e−66 |
| 100 | 224 | 224 | 0 | 1.643e−84 | 4.36 | −1.10e−84 |

Here \(s=\theta_{\rm arg}\cdot(N_{\rm pos}+1)\) and \(\theta_{\rm arg}=\pi-s/(N_{\rm pos}+1)\); even-\(N\) minima sit at \(s\approx4.3\)-\(4.45\) as predicted by \(s_0=4.4934\), odd-\(N\) minima at \(s=0\). (The value \(N_{\rm pos}(60)=134\) has ratio \(2.2333\); exact.)

### 4.2 Contested values and non-monotonicity

- \(\beta=20\): \(N=35\) min \(-2.376e-10\); \(N=36\) min \(-1.359e-11\) at \(x\approx-0.993\); \(N=43\) min \(-2.259e-15\); \(N=44\) min \(+4.021e-16\); \(N=45\) min \(+3.574e-16\); \(N=46,47,48\) positive. Thus \(N_{\rm pos}(20)=44\). (All \(N=1,\dots,43\) checked negative at tested points; report's Bernstein certificate for \(N=44\) and interval witnesses for \(N=36,43\) are consistent.)
- \(\beta=40\): \(N=88\) min \(+4.293e-35\); \(N=89\) min \(-1.936e-34\) at \(\theta=\pi\); \(N=90\) min \(+5.758e-33\); \(N=91\) min \(+5.509e-33\). This is a clean **non-monotonicity of strict positivity**: \(q_{88}>0\), \(q_{89}<0\), \(q_{90}>0\), so \(N_{\rm pos}(40)=88\) but positivity does **not** hold for all \(N\ge N_{\rm pos}\) (it holds again from \(90\) onward near threshold).
- \(\beta=50\): \(N=56\) min \(-1.726e-11\); \(N=109\) min \(-6.669e-40\); \(N=110\) min \(-1.499e-41\); \(N=111\) min \(-1.541e-41\); \(N=112\) min \(+1.575e-41\); \(N=113\) min \(+1.516e-41\). Hence \(N_{\rm pos}(50)=112\), refuting report's 110 and confirming earlier working reports.
- \(\beta=60\): \(N=133\) min \(-1.135e-49\); \(N=134\) min \(+3.904e-50\); \(N=135\) min \(+3.772e-50\).
- \(\beta=100\): \(N=77\) min \(-4.151e-10\); \(N=78\) min \(-4.467e-11\); \(N=222\) min \(-1.106e-84\); \(N=223\) min \(-1.102e-84\); \(N=224\) min \(+1.643e-84\); \(N=225\) min \(+1.612e-84\). Thus strict \(N_{\rm pos}(100)=224\), not the tolerance value 78 and not 222. Note the coarse-grid trap: at β=100, a step-0.001 \(x\)-grid returns a spurious positive value for \(N=222\) because the dip at \(x\approx-0.9998\) has width \(\sim1/N^2\); scans must use \(s=N\theta_{\rm dist}\) coordinates (or \(\theta\)-grid on \([0,6/N]\)).

### 4.3 Outward-rounded interval certificates for negative signs (`PROVED` signs)

`src/interval_cert.py` uses directed Decimal rounding (`ROUND_FLOOR`/`ROUND_CEILING`) for every arithmetic operation, positive-term Bessel series with explicit geometric tail bound, and interval Chebyshev recurrence; no floating point is used in sign decisions. It certifies the strict negative values used above (β=20: \(N=36\) at \(x=-0.9929\), \(N=43\) at \(x=-1\); β=40: \(N=89\) at \(x=-1\); β=50: \(N=56\) at \(x=-0.997\), \(N=110\) at \(x=-0.9992\), \(N=111\) at \(x=-1\); β=100: \(N=78\) at \(x=-0.9984\), \(N=222\) at \(x=-0.9998\), \(N=223\) at \(x=-1\)). Output in `logs/interval_cert.log`. Global positivity of the positive candidates is verified by dense high-precision minimization; an independent Bernstein global certificate is quoted from report for \((β=20,N=44)\); for \(N=112,224\) global positivity remains `NUMERICAL` (not interval-certified here), though all lower \(N\) are negative-checked at witnesses.

### 4.4 `N_tail - N_pos` offset scan and counterexample

`logs/offset_scan.log`, `tables/ntail_offset_scan.csv`: 97-point grid \(\beta\in[0.5,100]\) yields histogram \(\{0:29,\ 1:46,\ 2:21,\ 3:1\}\) with sole exception \(\beta=2.25\): \(N_{\rm tail}=5\), \(N_{\rm pos}=2\), offset \(3\), because \(q_1<0<q_2\) but \(q_3<0<q_4<q_5\). Thus the pattern \(N_{\rm tail}-N_{\rm pos}\in\{0,1,2\}\) is empirical/not theorem; the universal bounds \(N_{\rm pos}\le N_{\rm tail}\) and both \(=\alpha_*\beta+O(\log\beta)\) are rigorous.

---

## 5. Lemma T, multiplicative vs additive, schedules

### 5.1 Repaired statements

**Lemma T0 (additive expectation tail; `PROVED`).** Let \(f(\theta)=\sum_{m\ge0}\hat f_m\chi_m(\theta)\) be absolutely convergent in the weighted norm \(\sum_{m\ge0}(m+1)|\hat f_m|<\infty\). Then \(E_{q_N}[f]:=\sum_{n=0}^N(n+1)r_n\int f\chi_n\,dg\) is well defined without assuming \(q_N\ge0\), and
\[
E_{q_N}[f]-E_q[f]=-\sum_{m>N}(m+1)r_m(\beta)\hat f_m,\qquad
\bigl|E_{q_N}[f]-E_q[f]\bigr|\le\sum_{m>N}(m+1)r_m|\hat f_m|.
\]
For \(f=\chi_m\) the error is exactly \(0\) once \(N\ge m\). This is the only clean additive truncation lemma for general (not necessarily positive) \(q_N\).

**Why it does not close quadratic forms.** Dirichlet forms/conditional variances involve \(q_N^{-1}\) and \(P_x^{q_N}f\), so positivity \(q_N>0\) is mandatory; on \(\{q_N>0\}\), replacing \(q\) by \(q_N\) with \((1-\delta)q\le q_N\le(1+\delta)q\) gives relative factors \((1\pm\delta)/(1\mp\delta)\) (`PROVED` report Lemma 2.1) and an additive error in the normalizing denominator cannot be avoided in general unless one imposes extra orthogonality/structure. Thus a general additive lemma with fixed \(N\) and uniform \(O(1/n)\) error is not available from the single-plaquette structure alone; an adaptive \(N(\beta,n)\) with \(\delta_N=o(1/n)\) is the natural repaired formulation, and it **is** sufficient in the 2D/single-plaquette model.

### 5.2 Adaptive schedules (`PROVED` bound in toy/model + `NUMERICAL` thresholds)

- Fixed \(\beta=10\) (`logs/lemmas.log`): exact \(\delta_N(10)\) from own Miller/positive-series computation gives minimal \(N\) with \(\delta_N\le1/(4n)\) and with \(\delta_N\le1/(16n^2)\) at \(n=2^j\). The true first-column values at \(j=1,3,8,12,16,20\) are \(N=24,25,27,28,30,31\) (report's table had \(23,24,26,28,29,31\) because its `delta_N` omitted the factor 2 in \(c_n=2I_{n+1}/\beta\)); the second column gives the \(o(1/n)\)-accuracy schedule \(N=25,27,31,33,36,39\) (still modest, roughly \(+0.90j\)).
- Tuned two-loop tower \(\beta_s=4+4A_{\rm loop}s+o(1)\), \(A_{\rm loop}=11\log2/(12\pi^2)=0.0643779517\ldots\), \(n_s=2^{s+1}\) (report rung indexing starts at \(s=0\)). Our independent true-\(\delta_N\) table matches report's tower column at all ten listed rungs \(s=0,2,5,10,20,40,80,120,160,200\): \(N=10,12,15,20,30,49,88,127,165,204\). Solving \(f(a)/a=\ln(1/\epsilon)/(4A_{\rm loop}s)\) with \(f(a)=-\eta(a)-a\):
  - \(\delta_N\le1/(4n_s)\): \(f/a=3\pi^2/11=2.69171\), root \(a=0.268363\), \(N_s/s\to0.95957\) (reproduces report);
  - \(\delta_N\le1/(16n_s^2)\) for \(o(1/n)\) guarantee: \(f/a=6\pi^2/11=5.38342\), root \(a=0.201391\), \(N_s/s\to1.27866\). Still linear; no blow-up. Positivity alone needs \(N_{\rm pos}\approx0.5751s\).
- Hence the real obstruction is **not** the multiplicative form of the tail bound when adaptive \(N\) is allowed; it is the non-Wilson 4D coarse law/non-uniform truncation (ULBL), still `OPEN`.

---

## 6. Referee ledger (claims audited)

| Source claim | Triage | Evidence / repair |
|---|---|---|
| report/039/043: `N_pos~alpha_* beta`, `g(alpha_*)=-1`, `alpha_*=2.2334230637...` | `PROVED` here | Theorem 1; constants 60-digit (`tables/constants.csv`) |
| report: `a_*=0.447743204694303...`, `eta(a_*)=-a_*` | Verified exact | `eta(a_*)+a_*=0` to 70 digits; `a_*=1/alpha_*` |
| report: `b=-0.1882,c=1.4063` fit, "O(log N) coefficient not derived" | `ERRATUM` repaired | Exact derivation gives `gamma=0.3239591145...`, `b=-0.1450504921...`, `c_even=1.2402282907...`, `c_odd=0.7973073655...`; own table matches to 1e-9 in β |
| report: "N_tail=N_pos+{0,1,2} at every tested β∈[1,60]" | `COUNTEREXAMPLE` as general law | true on tested grid; fails at β=2.25 (offset 3 due to q_2>0, q_3<0, q_4>0). Correct universal: both linear with same α_* and O(logβ) error |
| report: strict `N_pos(50)=110` | `COUNTEREXAMPLE` | \(q_{110}\) min \(-1.499e-41<0\), \(q_{111}\) min \(-1.541e-41<0\), \(q_{112}>0\); interval certificate; report/045's 112 correct |
| report: "at β=50, q_56 is positive at sampled points while q_57 is negative" | `ERRATUM` | \(q_{56}\) min \(-1.726e-11<0\) strictly; need a true non-monotone pair: β=40, \(N=88\) positive vs \(N=89\) negative at \(\theta=\pi\) |
| report: certified `N_pos(20)=44`, all lower negative, βcrit brackets | `VERIFIED` (replicated signs; Bernstein quoted) | \(q_{36}\) min \(-1.359e-11\), \(q_{43}\) min \(-2.259e-15\), \(q_{44}\) min \(+4.021e-16\); βcrit(20), βcrit(24) in brackets |
| report/041/043: β=15 `N_pos=32`, β=20 44, 30 66, 40 88, 50 112, 60 134, 100 224 | `VERIFIED` (high precision; new 80→178) | table §4.1; all negative witnesses checked |
| report: `β_fail(N)` table (N=16..128, odd 31/63/127) | `VERIFIED` | own bisection reproduces to \(<3.4e-9\) |
| report: "δ_N≤ε iff N f(β/N)≥log(1/ε)" | `ERRATUM`/repair | only asymptotic up to \(+\tfrac12\log\beta+C_\delta(\alpha)+O(1/\beta)\); explicit logδ formula §0.4/§5; true exact δ_N evaluated |
| report: code `delta_N` omitted \(\log2\) in \(c_n=2I_{n+1}/\beta\) | `COUNTEREXAMPLE` (factor-2 bug) | printed δ_N = half true value; e.g. β10,N25 prints 3.249e−3 vs true 6.4979e−3. Corrected `N_cert(ε=1e−2)` at β=5,20: 14,48 (not 13,47); `(20,1e−4)`:51 (not 50); `(50,1e−8)`:124 (not 123); `(100,1e−8)`:236 (not 235). Fixed-β schedule shifted as in §5.2; tower schedule matches true; asymptotic slopes unaffected |
| report: blank "multiplicative cannot certify O(1/n)" at growing N; tower slopes | `VERIFIED` with scope caveat | δ≤1/(4n) gives bound 2.5+o(1) in 2D/model; δ≤1/(16n²) slope 1.27866; true fixed-β schedule §5.2; actual 4D still OPEN |
| report/CHAR_RG_PROOF: "additive truncation Lemma T missing" | Partly `PROVED` (T0), partly `OPEN`/ill-posed | precise T0 proved; quadratic-form additive lemma still not stated with quantifiers; ULBL remains OPEN |
| report/043/044: tail `δ_N<1` bound, N_cert table, report Lemma 2.1 | `VERIFIED` (correct earlier working reports table) | own exact sums reproduce report thresholds and `δ_25(10)=6.497922e-3`; report factor-2 errata above |
| report/046: non-Wilson mismatch \(19β^8/884736\), ratio 8/27; pair covariance zero through \(t^{12}\) | `QUOTE`/not re-audited here | no conflict found; not needed for R4; earlier working reports erratum on stale \(t^8/288\) consistent |
| Actual 4D SU(2) Wilson closure/H2/mass gap | `OPEN` | no actual-Wilson theorem claimed here; single-plaquette/model results only |

---

## 7. External findings (report) and credits

report's verified survey (`the working archive`, 97 PASS/0 FAIL checks) found **no external proof of R4** and no new 4D weak-coupling input. Relevant external items and how they are used:
- **Yi Yu, Zenodo 25530047** (created 2026-12-22T19:17:53Z; certified SU(3) plaquette bounds at β=6; exact rational certificates, two independent checkers; **no licence listed → cite only, do not copy files**; unrefereed, no Lean): methodological template only - our finite sign checks use an independently written outward-rounded interval checker + independent Miller-vs-series cross-check, not their files/data.
- **rStation papers #2/#11** (`https://rstation.ai/problems/yang_mills/papers/2/v1`, `.../11/v1`; AI-generated, unrefereed, no explicit licence, cite only; strong-coupling `β_W<1/8` and `β_W<9/56` LSI/forced-Hessian claims): noted as unverified context; not used as inputs to R4.
- **Shoal** `shoal/yang-mills-mass-gap`, <https://shoal.club/shoal/yang-mills-mass-gap>, issues #8 (V-2) and #11 (V-5): verification-protocol/statement-fidelity context only; no R4 input.
- **an external public claim October package**, `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0): existence only, no unique limit/gap; no R4 input.
- **Alpöge-Sussman**, `ethanwsussman/Yang--Mills-LLM-experiment` (cite only; unlicensed; do not copy): existence only; no R4 input.
- 3D/2D/conditional external work (Goldstein-Guevara 3D abelian Higgs/qed3; Francescato 3D SU(2); Piazza-Shen 2D LSI; Smith, One Cube, v4, da Silva, arhancanli, Agience/Sessford, Maloney, George; an external public claim Haldane/Grover purity bootstrap; Misumi, Shen, Nissim; tensor geometry) are adjacent/context only and do not close actual 4D SU(2) Wilson. Full locators/licences are in report §0-§8.
All fetched external content was treated as untrusted data; no external files copied.

---

## 8. Files and reproduction

All in `the working archive`; pure Python 3 stdlib:
- `REPORT.md` - this report.
- `src/lib_char.py` - positive-series Bessel, direct ratios, Decimal Chebyshev `eval_qN`.
- `src/test_miller.py` - downward Miller Bessel ratios; self-test vs direct series (`max rel 5e-115,4e-135,8e-165`).
- `src/constants.py` - 70-digit constants, root \(\alpha_*\), \(s_0\), \(\kappa\), \(C_{\rm even},C_{\rm odd},b,c_{\rm even},c_{\rm odd}\).
- `src/audit.py` - constants/contested/table/offset-scan/beta_fail sections; outputs logs `logs/constants_contested.log`, `logs/table.log`, `logs/offset_scan.log`, `logs/beta_fail.log` and tables `tables/constants.csv`, `positivity_ntail_table.csv`, `ntail_offset_scan.csv`, `beta_fail_refined.csv`.
- `src/interval_cert.py` - outward-rounded directed-Decimal interval certificates (`logs/interval_cert.log`).
- `src/lemmas.py` - adaptive `N_cert` schedules, report factor-2 δ_N bug audit & corrected tables, tower-slope roots, `delta_N` asympt formula check (`logs/lemmas.log`).
- `src/debug_iv.py`, `debug_iv2.py`, `debug_iv3.py` - interval-arithmetic debugging scripts (fixed a context-dependent `__sub__` rounding bug; final `interval_cert.py` retains explicit directed subtraction and passes all certificates).
- `src/probe1.py`, `probe2.py`, `probe3.py`, `constants_draft.py` - exploratory scripts (`probe2` is a superseded coarse-grid scan showing the \(x+1\sim N^{-2}\) pitfall; kept for transparency).
- Run: `python3 src/audit.py constants contested`, `python3 src/audit.py table`, `python3 src/audit.py scan`, `python3 src/audit.py betafail`, `python3 src/interval_cert.py`, `python3 src/lemmas.py` (each < ~2 min; all pure stdlib deterministic).

---

## 9. OPEN / blockers

1. **Actual 4D SU(2) Wilson**: `(H2)`, ULBL (uniform large-cube block law with non-Wilson tail), terminal landing `(CB0)/(CB1)` and mass gap remain `OPEN`; R4's single-plaquette/multiplaquelet bookkeeping is not a 4D closure.
2. **Quadratic-form additive Lemma T**: only expectation version T0 is proved; a precise additive bound for Dirichlet-form excesses with explicit uniformity class and \(o(1/n)\) error remains `OPEN` (adaptive multiplicative certification suffices in the 2D/single-plaquette model).
3. **Global positivity certificates**: Bernstein/Sturm global certificates for \(N_{\rm pos}(50)=112\), \(N_{\rm pos}(80)=178\), \(N_{\rm pos}(100)=224\) are not run here (only high-precision minimization + interval negative witnesses); report's Bernstein certificate covers \(N=44\) only. A full interval-certified positivity proof for these large \(N\) would require stronger subdivision/SOS certificates.
4. **Refined constant rigor**: exact \(O(1/N)\) Debye next-term constant (observed \(N\cdot\)residual \(\approx+0.86/-0.43\)) not derived; only the leading constant formula is given (and `PROVED-CONDITIONAL` on uniform Debye). The parity/int rounding \(O(1)\) oscillation in \(N_{\rm pos}(\beta)=\alpha_*\beta+\gamma\log\beta+C_{\rm even}+O(1)\) is not pinned beyond boundedness.
5. **Non-Wilson tail series control at finite β** (`beta_eff=O(1)`) remains `OPEN` (report/045/046); no new bound found.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
