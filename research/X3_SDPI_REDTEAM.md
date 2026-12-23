# report - X3 Adversarial Red-Team: exact Cor. 102 propagation, full-margin optimization, coherence-margin tangency, and boundary counterexamples

**Slot:** report (Campaign C12, Adversarial/Red-Team 3) · **Date:** 2026-12-23
**Scope:** pure algebra/operator audit, exact rational certificates, and finite-model counterexamples. **No actual 4D SU(2) Wilson input is proved.** Labels are stated once at the end.

---

## 0. Verdict at a glance

1. **New Theorem 1 (`PROVED`, abstract propagation).** Under Cor. 102's hypotheses, the sharper Theorem 101 propagation formula gives
   \[
   \varpi_k^{101}=\frac1{\Gamma_2^{(k)}}\min\!\Big(\frac{\varpi_0}{C_{B,1}},\,\frac1{C_A}\Big),
   \qquad
   \varpi_k^{102}=\frac1{\Gamma_1^{(k)}}\min(\varpi_0,1/C_A),
   \]
   with \(\Gamma_j^{(k)}=\prod_{i=j}^k C_{B,i}\). For constant \(C_A=u\ge2\), \(\varpi_0=1/2\), \(C_{B,j}\ge1\),
   \(\varpi_k^{101}/\varpi_k^{102}=\min(u/2,C_{B,1})\ge1\) exactly. Cor. 102 is unchanged at the boundary branch \(u=2\), and strictly improvable in the interior branch \(u>2\).
2. **New Theorem 2 (`PROVED`, full-propagation margin optimizer).** For \(0\le a\le1\) (i.e. \(u_0=1+a\le2\)), \(K_0\ge0\), \(K_1\in(0,n_0)\), the exact Theorem-101 objective
   \[
   V(m)=\min\!\Big(\frac1{2C_{B,1}(m)},\frac1{u(m)}\Big)\frac1{\Gamma_2(m)},\qquad u=u_0+m,\quad
   C_{B,n}(m)=(1+K_0/n)\big(1+r(m)K_1/(n-K_1)\big),\ r=1+u_0/m,
   \]
   is maximized at the unique kink \(u_*=2C_{B,n_0}(m_*)\), which satisfies the quadratic
   \[
   u_*^2-[u_0+2b_0(1+d)]u_*+2b_0u_0=0,\qquad b_0=1+K_0/n_0,\ d=\frac{K_1}{n_0-K_1}.
   \]
   Rational exact kink examples: \((K_0,K_1,a,n_0)=(0,\tfrac12,0,2)\) and \((0,1,0,4)\) give \(u_*=3,m_*=2,C_{B,1}=3/2\) (exact `Fraction` certificates). For \(a>1\) the kink is generally not optimal (explicit \(a=2\) counterexample below); the exact stationary criterion is given in §2.3.
3. **New Theorem 3 (`PROVED` algebra + `COUNTEREXAMPLE` in product Gaussian).** Combining the sharp coherence theorem \(R_{\rm coh}\le n'^3\) (`C=1`, report/117/376/368) with the leakage bound \(\kappa\le\alpha R_{\rm coh}/n'^4\) (report) and \(\alpha\le1+a\) gives \(K_1=(1+a)/2\) in \(\kappa\le K_1/n\) (since \(n'=2n\)). This meets report's optimized margin threshold \(K_1^*=n_0(1-a)^2/[4(1+a)]\) iff
   \[
   n_0\ge n_0^{\rm crit}(a):=\frac{2(1+a)^2}{(1-a)^2}.
   \]
   There is exact **tangency** at \((n_0,a)=(2,0)\): \(K_1=K_1^*=1/2\), boundary optimum \(\varpi=e^{-1}/2\) (leading). Yet in the exact product-Gaussian testbed the two sharp constants are not jointly attained: \(R_{\rm coh}/n'^3\to1\) while \(\kappa(g)=1/(2n'+1)^2=O(1/n'^2)\), so the coherence bound has relative slack \(1/(4n')\to0\). A separate rational block shows \(C_A^0=1\) fails whenever \(\alpha=1\) and \(\kappa>0\).
4. **New exact finite-\(n\) optimizer / erratum to the leading optimizer.** For the exact Cor. 102 objective with the exact infinite product, the boundary→interior switch at \(a=0,n_0=2,K_0=0\) occurs at \(K_1^{\rm exact}=0.594173795\ldots\), not the leading-order \(K_1^*=1/2\); at \(K_1=1\) the exact optimizer is \(m=1.40006\ldots\) (leading \(m=\varphi=1.61803\ldots\)) with certified \(\varpi\in[0.063245732,0.063245733]\). Using Theorem 101 and optimizing over \(m\) raises the same row to \(\varpi=0.110382131\ldots\) (versus report leading \(0.0757393\)).
5. **Errata / quantifier counterexamples.** (E1) If \(K_0<0\), report's use of the full product \(\Gamma_k=\prod_{j=1}^k C_{B,j}\) does not bound tail products \(\prod_{i=j}^k C_{B,i}\): exact counterexample \(K_0=-1,K_1=11/20,a=0,m=1,n_0=2\) has all full products \(<0.883<1\) while the level-\(2\) tail tends to \(1.00309>1\). Replace \(K_0\) by \(K_0^+=\max(K_0,0)\) or take \(\Gamma=\sup_{j\le k}\prod_{i=j}^kC_{B,i}\). (E2) report's Smith comparison "required \(\varpi\ge1.52\)" is off by a factor 2: at \(\ell=2\) the actual required value is \(0.759456\) for Cor. 102 (and \(0.311073\) for the improved gap); the conclusion \(>1/2\) survives. (E3) The closed-form product bound (4.6) needs \(n_0\ge2K_1\); interior rows with \(n_0<2K_1\) are not covered by it. (E4) Cor. 102's \(C_A\) and \(\Gamma\) are uniform over all tower tails and quantifiers; report's leading-optimum labels must remain "leading-order".
6. **Consumer bridge.** Exact flagship constants under explicit small hypotheses: if along a dyadic tower \(n_0=2\) one has \(a=K_0=0\) and \(\kappa_j\le1/(2n_{j-1})\) (equivalently the sharp composition \(R_{\rm coh}\le n'^3,\alpha\le1\)), then at \(m=2,u=3,C_{B,1}=3/2\) the exact rational kink Theorem-101 constant is certified in \(\varpi\in[0.2271078899,0.2271078901]\); hence \(m_*^{Cor102}\in[3.93424\times10^{-4},3.93425\times10^{-4}]\) and \(m_*^{imp}\in[9.60535\times10^{-4},9.60536\times10^{-4}]\) at \(\ell=2\). At \(K_1=1/2\) with Cor. 102 (\(u=2\)) the exact product gives \(\varpi=0.181686312\ldots\).

---

## 1. Exact propagation: Theorem 101 vs Corollary 102 (`PROVED`)

Let \(k\ge1\), \(C_{A,j}>0\), \(C_{B,j}\ge1\), \(\varpi_0>0\), and set
\[
\Gamma_j^{(k)}:=\prod_{i=j}^kC_{B,i}\quad(1\le j\le k),\qquad \Gamma_{k+1}^{(k)}:=1.
\]

**Lemma 1.1 (Theorem 101 iterated).** Under the hypotheses and notation of One Cube Theorem 100/101 (quoted in `CUBE_AUDIT` §2.8; internally `THEOREM_A_TO_SMITH` §2.1), if \(BP_{\mu_0}(n_0,\varpi_0)\) and the split inequalities \(S(n_j,n_{j-1};C_{A,j},C_{B,j})\) hold for \(1\le j\le k\), then \(BP_{\mu_k}(n_k,\varpi_k^{101})\) holds with
\[
\varpi_k^{101}=\min\!\Big(\frac{\varpi_0}{\Gamma_1^{(k)}},\ \min_{1\le j\le k}\frac1{C_{A,j}\Gamma_{j+1}^{(k)}}\Big).
\]
*Proof.* Induct on \(k\). For \(k=1\), Theorem 100 gives \(\varpi_1=\min(1/C_{A,1},\varpi_0/C_{B,1})\), which is the displayed formula since \(\Gamma_1=C_{B,1}\), \(\Gamma_2=1\). For the induction step apply Theorem 100 to the scale-\(k\) law with coarse constant \(\varpi_{k-1}^{101}\) and the \(k\)-th split: \(BP_{\mu_k}(n_k,\min(1/C_{A,k},\varpi_{k-1}^{101}/C_{B,k}))\). Substituting \(\varpi_{k-1}^{101}\) and multiplying the second term by \(C_{B,k}\) yields the formula. ∎

**Corollary 1.2 (Cor. 102 comparison).** Assume \(C_{A,j}=C_A=:u\) for all \(j\) and \(C_{B,j}\ge1\). Then \(\Gamma_{j+1}^{(k)}\) is nonincreasing in \(j\), so the inner minimum is attained at \(j=1\):
\[
\varpi_k^{101}=\frac1{\Gamma_2^{(k)}}\min\!\Big(\frac{\varpi_0}{C_{B,1}},\frac1u\Big).
\]
Corollary 102's constant is \(\varpi_k^{102}=(\Gamma_1^{(k)})^{-1}\min(\varpi_0,1/u)=\frac1{C_{B,1}\Gamma_2^{(k)}}\min(\varpi_0,1/u)\), so
\[
\frac{\varpi_k^{101}}{\varpi_k^{102}}
=C_{B,1}\,\frac{\min(\varpi_0/C_{B,1},1/u)}{\min(\varpi_0,1/u)}
\ge1.
\]
For \(\varpi_0=1/2\) and \(u\ge2\), \(\min(\varpi_0,1/u)=1/u\) and the ratio is exactly \(\min(u/2,C_{B,1})\): it equals \(1\) iff \(u=2\), and exceeds \(1\) in the interior branch \(u>2\) (with \(C_{B,1}>1\)).

*Numerical check.* At report's leading row \((K_0,K_1,n_0,a)=(0,1,2,0)\), \(u=\varphi^2\), \(C_{B,1}=\varphi^2\), exact ratio \(\min(u/2,C_{B,1})=u/2=\varphi^2/2=1.30901699\dots\); at the exact Cor. 102 optimizer \(m=1.400\), \(u=2.4,C_{B,1}=19/7=2.7142857\), exact same-\(m\) ratio \(1.2\). All identities were verified in exact `Fraction` arithmetic (`checks.py` §A).

---

## 2. Full-propagation margin optimization (`PROVED` for \(0\le a\le1\))

### 2.1 Exact objective

Take constant \(C_{A,j}=u=u_0+m\) (\(u_0=1+a\), \(m>0\)) and per-level closure \(C_{B,j}=C_B^*(n_{j-1})\) of report (2.2):
\[
C_{B,n}(m)=\Big(1+\frac{K_0}{n}\Big)\Big(1+\frac{r(m)K_1}{n-K_1}\Big),\qquad r(m)=\frac{u}{m}=1+\frac{u_0}{m},
\]
for \(n>K_1\). With \(\varpi_0=1/2\), \(u\ge2\) (boundary branch or interior), Theorem 101 gives
\[
V(m)=\frac{1}{\Gamma_2^{(k)}(m)}\min\!\Big(\frac{1}{2C_{B,n_0}(m)},\frac1{u(m)}\Big),\qquad
\Gamma_2^{(k)}(m)=\prod_{j=2}^{k}C_{B,2^{j-1}n_0}(m).
\]
Let \(k\to\infty\). Each \(C_{B,n}(m)\) is strictly decreasing in \(m\) (as \(r\) decreases) and \(u\) is strictly increasing, so \(\phi(m):=2C_{B,n_0}(m)-u(m)\) is strictly decreasing; if \(K_1>0\), \(\phi(0^+)=+\infty\) and \(\phi(\infty)<0\), giving a unique kink \(m_\kappa\) with \(u=2C_{B,n_0}\).

### 2.2 Theorem (kink optimizer for \(0\le a\le1\))

Assume \(0\le a\le1\) (so \(u_0\in[1,2]\)), \(K_0\ge0\), \(K_1\in(0,n_0)\). Then
\[
m_*=m_\kappa,\qquad u_*=\frac{A+\sqrt{A^2-8b_0u_0}}2,\qquad
A=u_0+2b_0(1+d),\quad b_0=1+\frac{K_0}{n_0},\quad d=\frac{K_1}{n_0-K_1},
\]
and \(V(m)\le V(m_*)\) for every \(m>0\); the supremum is attained. At \(m_*\) one has \(C_{B,n_0}(m_*)=u_*/2\), i.e. \(1/(2C_{B,n_0}(m_*))=1/u_*\).

*Proof.*
1. **Existence/uniqueness of kink.** As above \(\phi\) is strictly decreasing with \(\phi(0^+)=+\infty,\phi(\infty)<0\). The equation \(2C_{B,n_0}(m)=u\) with \(r=u/(u-u_0)\) is
   \[
   u=2b_0\Big(1+\frac{d\,u}{u-u_0}\Big)
   \iff u^2-[u_0+2b_0(1+d)]u+2b_0u_0=0.
   \]
   The larger root \(u_*\) satisfies \(u_*>u_0\) (for \(K_1>0\)).
2. **Branch I** (\(m<m_\kappa\), i.e. \(u<2C_{B,n_0}\)): \(V(m)=[2C_{B,n_0}(m)\Gamma_2^{(k)}(m)]^{-1}\). Every factor in the denominator is decreasing in \(m\), so \(V\) is strictly increasing on \((0,m_\kappa]\).
3. **Branch II** (\(m>m_\kappa\), i.e. \(u>2C_{B,n_0}\)): \(V(m)=[u(m)\Gamma_2^{(k)}(m)]^{-1}\). Differentiating \(\log V\):
   \[
   \frac{d}{dm}\log V=-\frac1u+\frac{u_0}{m^2}\sum_{j=1}^\infty
   \frac{K_1}{2^jn_0-K_1+rK_1}.
   \]
   Since \(r>1\), the denominator is \(\ge2^jn_0\), so the sum is \(\le K_1\sum_{j\ge1}(2^jn_0)^{-1}=K_1/n_0\). Thus it suffices to prove \(u_0K_1u\le m^2n_0\) at \(m=m_\kappa\); for \(m\ge m_\kappa\) the ratio \(m^2/u=(u-u_0)^2/u=u-2u_0+u_0^2/u\) is increasing in \(u>u_0\), so the inequality persists.
   At the kink write \(q=K_1/n_0\in(0,1)\), \(t=m/u=1-u_0/u\in(0,1)\). Then \(d=q/(1-q)\) and the kink equation gives
   \[
   \frac{q}{(1-q)t}=\frac{d}{t}=\frac{u}{2b_0}-1
   \le\frac{u_0}{2(1-t)}-1
   =\frac{u_0-2+2t}{2(1-t)}
   \le\frac{t}{1-t}\quad(u_0\le2).
   \]
   Hence \(q(1-t)\le(1-q)t^2\), i.e. \(q\le t^2/(1-t+t^2)\le t^2/(1-t)\), which rearranges to \(u_0q\le t^2u\) and then to \(u_0K_1u\le m^2n_0\). Therefore \(\frac{d}{dm}\log V\le0\) for all \(m\ge m_\kappa\), and \(V\) is nonincreasing on \([m_\kappa,\infty)\). Combined with Branch I, \(m_\kappa\) is a global maximizer. ∎

**Exact rational kink certificates (`Fraction`).**
- \((K_0,K_1,a,n_0)=(0,\tfrac12,0,2)\): \(b_0=1,d=\tfrac13,u_0=1\), quadratic \(u^2-\tfrac{11}{3}u+2=0\), root \(u_*=3\), \(m_*=2\), \(C_{B,1}=3/2=u_*/2\).
- \((0,1,0,4)\): \(d=1/3\), same quadratic and \(u_*=3,m_*=2\).
- General \(a=0,K_0=0\): \(u_*=(3+2d+\sqrt{1+12d+4d^2})/2\); e.g. \(K_1=1,n_0=2\): \(u_*=(5+\sqrt{17})/2=4.5615528128\), \(m_*=(3+\sqrt{17})/2=3.5615528128\).

**Certified intervals.** For \((K_0,K_1,n_0,a)=(0,\tfrac12,2,0)\), \(m_*=2\): exact rational log-interval arithmetic gives
\[
\log\Gamma_2\in[0.383717799379\ldots,0.383717799380\ldots],\qquad
\varpi^{101}\in[0.2271078899,0.2271078901],
\]
with \(\Gamma_2=\prod_{j\ge1}C_{B,\,2^{j+1}}(2)=\prod_{j\ge1}(1+\tfrac34/(2^{j+1}-\tfrac12))\). For the same \(m\), Cor. 102 gives exactly \(2/3\) of this value, \(\varpi^{102}=0.1514052600\ldots\). For \((K_0,K_1,n_0,a)=(0,1,4,0),m_*=2\), scaling \(n\mapsto2n\) gives the identical certified interval \([0.2271078899,0.2271078901]\).

### 2.3 Boundary case \(a>1\) (kink fails; sharp neighboring counterexample)

For \(a>1\) the inequality \(u_0\le2\) in the proof fails and the kink is not generally optimal. At \(m=m_\kappa\) the right Branch-II derivative is \(\partial_m\log V=-1/u+(u_0/m^2)S\) with \(S=\sum_{j\ge1}K_1/(2^jn_0-K_1+rK_1)\); if it is \(>0\), the optimum lies at a solution of \(-1/u+(u_0/m^2)S(m)=0\). Example: \(K_0=0,K_1=0.05,a=2,n_0=2\) has kink \(m_\kappa=0.141159\), \(V=0.190139\), while \(m=0.500181\) gives \(V=0.240684\) (+26.6%): the naive kink rule loses a factor \(1.266\). The exact general criterion is: \(m_*=m_\kappa\) if the Branch-II derivative at \(m_\kappa+\) is \(\le0\); otherwise the maximizer lies in the interior solving the displayed equation. report's leading formula (3.6) for \(a\ge1\) optimizes the leading exponent only and remains valid as a leading-order statement.

### 2.4 Exact finite-\(n\) optimization of Cor. 102

For the Cor. 102 objective \(V_{102}(m)=(\min(1/2,1/u))/[C_{B,n_0}(m)\Gamma_2(m)]\):
- On the boundary piece \(u\le2\) (which requires \(a<1\)) the prefactor is \(1/2\) and \(V_{102}\) increases in \(m\) because every \(C_{B,n}(m)\) decreases, so the optimum is at \(m=1-a\) if the right derivative at \(u=2\) is \(\le0\), otherwise in the interior.
- For \(u\ge2\), \(\frac{d}{dm}\log V_{102}=-1/u+\frac{u_0}{m^2}\sum_{j\ge0}\frac{K_1}{2^jn_0-K_1+rK_1}\). At \(a=0,n_0=2,K_0=0,m=1,u=2,r=2\) this right derivative equals \(-1/2+K_1\sum_{j\ge0}1/(2^{j+1}+K_1)\). Its zero is
  \[
  K_1^{\rm exact}=0.59417379456\ldots
  \]
  versus the leading threshold \(K_1^*=1/2\) of report. Thus for \(1/2<K_1\le0.59417\ldots\) the exact Cor. 102 optimum is still the boundary \(m=1\), contrary to the leading optimizer; for \(K_1=1\) the exact optimum is \(m=1.40006\ldots\) (not \(\varphi=1.61803\ldots\)), with certified interval \(\varpi^{102}\in[0.063245732,0.063245733]\). report labels its optimization "leading exponent"; our computation supplies the exact finite-\(n\) correction and the threshold shift \(+0.09417\).

---

## 3. Coherence-margin tangency and non-simultaneity (`PROVED`/`COUNTEREXAMPLE`)

### 3.1 Tangency theorem

Let \(n'=2n\) be the fine cube side. The product-Gaussian all-chaos theorem (report/117; adjudicated report/368) gives
\[
R_{\rm coh}(g):=\frac{\|\sum_x w_x(g)\|^2}{\sum_x\|w_x(g)\|^2}\le n'^3
\]
with sharp constant \(1\) (single-edge Hermite modes satisfy \(R_{\rm coh}(He_m)/n'^3=(2^m-2)/(2^m-1)\nearrow1\); quadratic \(g=c^2-1\) attains \(2/3\)). report's exact leakage bound is
\[
\kappa=\|A^{-1/2}CD^{-1}C^*A^{-1/2}\|\le \alpha\|A^{-1/2}CC^*A^{-1/2}\|\le \frac{\alpha R_{\rm coh}}{n'^4},
\]
so under \(R_{\rm coh}\le n'^3\) and fixed margin \(\alpha\le1+a\),
\[
\kappa\le\frac{(1+a)n'^3}{n'^4}=\frac{1+a}{2n}=:\frac{K_1}{n},\qquad K_1=\frac{1+a}{2}.
\]
Compare with report's optimized threshold \(K_1^*=n_0(1-a)^2/[4(1+a)]\): for \(0\le a<1\),
\[
K_1\le K_1^*\iff n_0\ge\frac{2(1+a)^2}{(1-a)^2}.
\]
At \((n_0,a)=(2,0)\) equality holds exactly: \(K_1=K_1^*=1/2\), and the boundary-branch optimum gives \(\varpi_{\max}=e^{-1}/2\) (leading; exact product \(=0.181686\ldots\)). Thus the sharp coherence route is **exactly tangent** to the optimized margin threshold at the minimal legal coarse size; any \(a>0\) at \(n_0=2\), or any \(n_0<2\), fails the boundary regime (still valid, but strictly lower interior constant), and any coherence constant \(C>1\) also breaks the boundary inequality at \(n_0=2,a=0\).

### 3.2 Non-simultaneity counterexample in the exact product-Gaussian model

The same sharp model has far smaller leakage than the coherence bound predicts. For \(g(c)=c^2-1\) (report §3.B exact rational algebra; report):
\[
R_{\rm coh}(g)=\tfrac23 n'^3,\qquad
W(g)=\frac{\|\sum_xw_x(g)\|^2}{n'^8A(g)}=\frac{1}{2n'(2n'+1)},\qquad
\kappa(g)=\frac{1}{(2n'+1)^2}.
\]
Thus \(\kappa(g)\sim\frac1{4n'^2}\), while the coherence composition only yields \(\kappa\le R_{\rm coh}/n'^4\le1/n'\). The relative slack is \(n'/(2n'+1)^2\sim1/(4n')\to0\). Consequences:
(i) sharp \(C=1\) alone does **not** imply either \(K_1=1/2\) or \(K_1=O(1)\) is necessary: actual \(\kappa\) can be \(O(n'^{-2})\);
(ii) the coherence-to-leakage composition cannot be used to infer failure of M2 from sharpness of \(C=1\);
(iii) conversely, the class counterexample earlier working reports (reflection-positive all-to-all Gaussian) has \(\kappa=675/3619\) constant independent of \(n'\) while \(R_{\rm coh}\sim(45/47)L^4=\Theta(n'^4)\) on bounded-aspect tori; positivity/RP alone controls neither bound.
The exact identities \(\kappa=1/(2n'+1)^2\), \(W=1/(2n'(2n'+1))\) for \(n'=4,8,16\) and \(\alpha=47/2,\kappa=675/3619,\beta=77/62\) for the RP block are rechecked in exact `Fraction` arithmetic (`checks.py` §A).

### 3.3 Zero-margin obstruction with rational block

report's Proposition 4 (no fixed margin) needs \(\kappa\le K_1/n^2\); the sharp coherence composition gives only \(\kappa\le K_1/n\). This is structural, not an artifact: for \(C_A^0=1\) the condition \(T-T_A>0\) requires \(1>\alpha\) strictly (`SDPI_H2` (1.5)/`SDPI_GRAM_VERDICT` C4). Explicit rational block with \(\alpha=1,\beta_0=1,\kappa=1/(2n)\) at \(n=5\):
\[
A=1,\quad C=\tfrac13,\quad D=\tfrac{10}9,\quad B_c=1,\quad
S=\tfrac9{10},\quad \alpha=\frac{A}{DS}=1,\quad \beta_0=1,\quad \kappa=\frac{C^2}{AD}=\frac1{10},
\]
and \(T-T_A=\begin{pmatrix}1&1/3\\1/3&1/9\end{pmatrix}\) is singular rank-one; for every finite \(C_B\), the Gram matrix \(\begin{pmatrix}1-1/C_B&1/3\\1/3&1/9\end{pmatrix}\) has negative determinant, so \(S(1,C_B)\) fails for all \(C_B\). In contrast, sharp coherence plus weighted \((W)\) (which gives \(\kappa\le\alpha K/n'^2=O(1/n^2)\)) would remove this obstruction, but still needs the independent margin \(C_A^0>1\) or \(\alpha\le1-c/n\).

---

## 4. Adversarial audit of Cor. 102 hypotheses and inherited constants

1. **Tail-product counterexample for \(K_0<0\) (`COUNTEREXAMPLE` to the product-only \(\Gamma\) reading).** report §4.2 says \(C_{B,j}=C_B^*(n_{j-1})\) and uses \(\Gamma_k=\prod_{j=1}^kC_{B,j}\). Cor. 102 requires \(\prod_{i=j}^kC_{B,i}\le\Gamma\) for every \(j\le k\), not just \(j=1\). With \(K_0=-1,K_1=11/20,a=0,m=1,n_0=2\):
   \[
   C_B^*(2)=\frac{51}{58}<1,\quad C_B^*(4)=\frac{91}{92}<1,\quad C_B^*(8)=\frac{1197}{1192}=1.0041946\ldots>1,
   \]
   all full products \(\prod_{j=1}^kC_B^*(n_{j-1})\) lie in \((0,0.8821)\) (exact first four all \(<1\)), while the tail starting at \(j=2\) converges to \(1.00309107\ldots>1\). Taking \(\Gamma=\sup_k\prod_{j=1}^kC_{B,j}<1\) fails the tail condition. Fix: replace \(K_0\) by \(K_0^+=\max(K_0,0)\) (the hypothesis \(\beta_0\le1+K_0/n\) then holds a fortiori), or define \(\Gamma:=\sup_{j\le k}\prod_{i=j}^k C_{B,i}\ge1\). In report's actual tables \(K_0\ge0\), so the numerical table is unaffected; the general theorem statement needs this patch.
2. **Smith gap comparison factor-2 erratum (`ERRATUM`).** report §5 states that reaching Smith's direct-chain constant \(0.0026312/\ell\) through Cor. 102 at \(\ell=2\) requires \(\varpi\ge1.52>1/2\). Exact arithmetic at the same \(\ell=2\):
   \[
   m_*^{Cor102}=\frac{16\varpi}{625e^2\ell}=\varpi\cdot1.7322916\times10^{-3},\qquad
   m_{\rm Smith}=\frac{0.0026312}{2}=1.3156\times10^{-3},
   \]
   so the required \(\varpi=0.759456\ldots\) (not \(1.52\)). For the improved rate \(m_*^{imp}=\varpi/(16e^2\ell)\) the requirement is \(\varpi=0.311073\ldots\). Both still exceed the ceiling \(1/2\), so the qualitative conclusion stands, but the displayed number is a factor-2 error (the value \(1.52\) compares Smith's constant at \(\ell=1\) with Cor. 102 at \(\ell=2\)). At the maximum \(\varpi=1/2\), \(m_*^{Cor102}\le8.66\times10^{-4}\) (as stated) and \(m_*^{imp}\le2.11\times10^{-3}\).
3. **Validity range of the closed-form product bound.** report's rigorous bound \(\log\Gamma_k\le2K_\infty/n_0+8rK_1^2/(3n_0^2)\) uses \(1/(n-K_1)\le1/n+2K_1/n^2\), valid for \(n\ge2K_1\), hence needs \(n_0\ge2K_1\), not merely \(n_0>K_1\). The boundary branch \(K_1\le K_1^*\le n_0/4\) automatically satisfies it; interior rows must start at \(n_{\rm start}\ge2K_1\) (absorbing finitely many early levels into \(C_A,\Gamma\), with the cost \(2^{j_{\rm start}}\) in \(\ell\)). report says this in prose; our audit flags that its small table happens to have \(n_0=2K_1\) at \(K_1=1,n_0=2\) and \(K_1=2,n_0=4\) (equality allowed), while rows with \(n_0<2K_1\) are not covered.
4. **Quantifier mismatch in the consumer application (`PROVED` audit).** Cor. 102's (H1) is required for every depth \(k\) and every torus \(L\in\mathcal L_k\); Cor. 166 supplies BP\((n_0,1/2)\) only for \(k\ge12\), \(0\le\beta_k\le k+2\), even \(L_{0,k}\) with \(2n_0+4\le L_{0,k}\le e^{2^k/(17k)}\), and on the diagonal family. report's "available on the diagonal SU(2) tori in Cor. 166's window" is correct only in the repaired diagonal formulation of `THEOREM_A_TO_SMITH` §2.1; for \(k<12\) or outside the \(\beta_k,L_k\) window there is no (H1). The exact missing analytic input remains `(H2)_diag`, not a consequence of our algebra.
5. **Sharp closure boundary check (`PROVED` repair).** report's operator lemma \(\delta^2\le\alpha\beta\kappa\) and \(C_B^*(n)\) formula were rechecked exactly on five extremizers including the \(K_1=0\) case (where the original parametrization \(A=\alpha_0\kappa_0(1-\kappa_0)\) degenerates to \(A=0\) and must be replaced by \(A=1,C=0,D=1/(C_A^0-m),B_c=(1+K_0/n)A\); the original report only says "use \(C=0,A=1,\dots\) for \(K_1=0\)" in report, not in report). At \(K_1=0\) the frontier is \(C_B^{\min}=1+K_0/n=C_B^*\). The check `checks.py` §A confirms all cases. No correction to the closure theorem itself was found.
6. **Stale checks in report.** report's `checks.log` was already flagged stale (earlier working reports: ends 39 PASS/2 FAIL); its current `checks.py` fixes the two constants. Our independent `checks.py` finds 52 PASS / 0 FAIL on the exact algebra, the finite-\(n\) optimizer, tangency, tail counterexample, and certified intervals; no reliance on the stale log.

---

## 5. Consumer bridge, comparison with competing openings, and non-claims

- **Exact constants for the C12 chain.** Given the four open inputs `(M1)`-`(M4)` of `SDPI_GRAM_CLOSE`, the sharp conditional closure of report, our Theorem 1 replacement for Cor. 102, and Theorem 2/§2.4 optimizers give the exact propagation and gap constants:
  \[
  \varpi_k^{101}=\frac{1}{\Gamma_2^{(k)}}\min\!\Big(\frac{1}{2C_{B,1}},\frac1u\Big),\quad
  m_*^{Cor102}=\frac{16\varpi}{625e^2\ell},\quad
  m_*^{imp}=\frac{\varpi}{16e^2\ell}=\frac{625}{256}m_*^{Cor102}.
  \]
  At the exact rational flagship \((K_0,K_1,n_0,a)=(0,\tfrac12,2,0),m=2,u=3,\ell=2\): certified \(\varpi\in[0.2271078899,0.2271078901]\); hence \(m_*^{Cor102}\in[3.93424\times10^{-4},3.93425\times10^{-4}]\), \(m_*^{imp}\in[9.60535\times10^{-4},9.60536\times10^{-4}]\). At report's leading row \((0,1,2,0)\), exact-optimized Theorem 101 gives \(\varpi\approx0.110382131\), improving the leading Cor. 102 value \(0.0757393\) by exact factor \(1.4574\). All are conditional constants, not Wilson estimates.
- **Comparison with weighted \((W)\) opening.** `(W)_K` gives \(\kappa\le\alpha K/n'^2=O(n'^{-2})\) directly (report), one full power stronger than the sharp coherence composition \(O(n'^{-1})\); it is not refuted by product-Gaussian/Wilson tests, but is open for all-\(g\)/all-order and intermediate laws. The coherence route's exact tangency at \(C=1,n_0=2,a=0\) shows it has zero slack there; (W) is the better sufficient target if the extra power is ever proved.
- **Comparison with Smith's route.** Our Theorem 1/2 sharpens the One-Cube/Cor. 102 conditional branch only; Smith's \(E\) is a different input and no implication either way is proved. The corrected comparison is in §4.2.
- **Actual Wilson status.** Every analytic input `(M1)`-`(M4)` (all-\(f\) \(\beta_0\le1+K_0/n\), \(\kappa\le K_1/n\), \(\alpha\le1+a\), intermediate-law uniformity), \(R_{\rm coh}\le n'^3\) for all-\(g\)/all-order Wilson, weighted \((W)\), and `(H2)_diag` remain OPEN. No actual 4D SU(2) Wilson mass-gap result is claimed.

---

## 6. Files and reproduction

All files are in `the working archive`; pure Python 3 stdlib (`fractions`, `math`), deterministic:
- `REPORT.md` - this report.
- `checks.py` → `logs/checks.log` - 52 PASS / 0 FAIL exact `Fraction` checks: sharp closure/extremizers (including \(K_1=0\)), tangency inequalities, zero-margin block, negative-\(K_0\) tail counterexample, Cor. 101/102 ratio identities, kink quadratic certificates, certified rational log-interval bounds and thresholds.
- `src/explore*.py` - exploratory optimizer scripts (not used as certificates).
- `tables/rows.json` - numerical optimizer table (NUMERICAL labels).

**Exact labels.** New algebra/propagation/optimization/tangency/erratum theorems: `PROVED` (abstract/finite/model-class); coherence→margin application and exact constants: `PROVED-CONDITIONAL` on `(M1)`-`(M4)` (equivalently sharp coherence + closure inputs); negative-\(K_0\) tail phenomenon and product-Gaussian non-simultaneity: `COUNTEREXAMPLE` (abstract block / exact non-gauge Gaussian testbed); Smith number and leading-optimizer shifts: `ERRATUM`/`NUMERICAL` with certified intervals as stated; actual 4D SU(2) Wilson: `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
