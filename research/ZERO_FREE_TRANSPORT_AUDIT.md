# report - R1 Red-Team, Opening 7: zero-free strip, Herglotz source bounds, transport effectivity

**Slot:** report · **Wave:** report · **Role:** R1 Red-Team · **Opening 7** · **Snapshot:** 2026-12-23
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`.
**Scope statement.** All positive statements below are finite-torus algebra, exact special-function analysis, or explicit finite-dimensional models. No actual 4D SU(2) Wilson weak-coupling estimate, zero-free strip across the crossover, `(BL)`, `(H2)`, `(B°)`, `E`, or mass gap is proved or refuted here. All actual-Wilson targets remain `OPEN`. External claims are cited as unverified `CLAIMED` comparators only.

---

## 0. Verdict at a glance

1. **Major red-team finding (`COUNTEREXAMPLE`, `PROVED`): the 2D SU(2) "exact zero wall" theorem of `ZEROS.md` §2 and its propagation through Opening 9 / report Opening 7 is based on a wrong partition-function normalization and is false.** `ZEROS.md` (report) and earlier working reports/earlier working reports use
   \[
   Z_{2,n}^{\rm wrong}(\beta)=\sum_{m\ge1}\Big(\frac{2m I_m(\beta)}{\beta}\Big)^{n^2},
   \]
   whereas the exact 2D SU(2) Wilson torus with action \(E=\sum_p\cos\theta_p\) is
   \[
   Z_{2,n}^{\rm exact}(\beta)=\sum_{k\ge1}\Big(\frac{2 I_k(\beta)}{\beta}\Big)^{n^2}
   \qquad(n\ge1),
   \]
   matching the corrected formulas already derived in earlier working reports/report. The missing factor is \(d_k^{-n^2}=k^{-n^2}\) (the character expansion coefficient is \(d_k c_k=2kI_k/\beta\), not \(c_k=2I_k/\beta\)). Exact refutation at \(n=1\): \(Z_{2,1}'(0)=\frac14\) (`PROVED` by Weingarten), while the wrong formula gives \(\frac12\). Deterministic Monte Carlo at \(\beta=1\): \(n=1\): MC \(1.45264\pm0.00193\) vs exact formula \(1.45222\) vs wrong \(1.83122\); \(n=2\): MC \(1.6230\pm0.0069\) vs exact \(1.63775\) vs wrong \(1.71955\). The claimed pinch constants \(\beta_t=2.446918\ldots\) (`I_1=2I_2`), \(g'(\beta_t)=0.273968\ldots\), \(\pi/g'=11.467003\ldots\), "pinch zeros", and the "certified" 2D intervals of report §3.4 are constants of the wrong equation; the claimed 2D no-uniform-strip theorem is withdrawn (`COUNTEREXAMPLE`). The exact formula has \(c_1=2I_1/\beta>c_2=2I_2/\beta>\cdots\) for real \(\beta>0\), hence no real level crossing at \(\beta_t\); numerical nearest roots of the exact formula sit at \(|\mathrm{Im}\,\beta|\approx2.64\text{-}2.89\) for \(n=2,3,4\), with no evidence of \(n^{-2}\) pinching. The 2D defect formula of report (`D_n=4\log S_n-\log S_{2n}`, \(S_n=\sum b_m^{n^2}, b_m=I_{m+1}/I_1\)) is unaffected and its \(1.5\log\beta\) growth survives.
2. **Zero-free strip/disc (`PROVED`; no error found).** For finite tori with \(P\) plaquettes and \(E\in[-P,P]\), positivity gives the full horizontal strip \(|\mathrm{Im}\,\beta|<\pi/(2P)\) and hence disc \(\pi/(2P)\), improving the older \(\log2/(2P)\) disc by \(\pi/\log2=4.532360\). Sharp in the symmetric-probability-measure class by \(\cosh(P\beta)\); one-plaquette Wilson nearest zero \(j_{1,1}=3.831706>\pi/2\). All earlier working reports width ratios and the \(\delta^*\) comparison table reproduce.
3. **Herglotz/Carathéodory source bounds (`PROVED` lemma + scope repair).** The multi-index bound \(|\partial^\alpha F(0)|\le 2M\alpha!/r^\alpha\) (mixed \(2M/(r_jr_k)\), diagonal \(4M/r_j^2\)) is correct for holomorphic \(F\) with \(\mathrm{Re}(F-F(0))\le M\) on a polydisc, and the extremals \(F_\alpha=-2M z^\alpha/(1-z^\alpha)\) are sharp in that abstract holomorphic class. **Scope repair:** these extremals are not real probability log-MGFs (`h_pos` is non-convex on \(\mathbb R\), \(h_\pm\) have negative curvature); for real log-MGFs the sharp constant lies in \([2.682088,4]\) (symmetric two-point boundary \(2.682088\); `NUMERICAL`/`OPEN`), so the public wording "sharp source-covariance bounds" must remain class-qualified. Zero-free source analyticity still cannot imply `(BL)`; the Gaussian counterexamples are untouched.
4. **Transport effectivity (`NUMERICAL`/`PROVED` algebra; repaired quantifier).** The critical width \(\delta^*=\pi c_G/2=11/(6\pi)=0.583568124670\ldots\) and report's central-scale numbers (\(N_{\rm closure}\approx2.5519\times10^9\) at \(\delta=0.7\), \(7.1349\times10^8\) at \(\delta=1\)) reproduce. However, report's value uses the *central shooting scale* \(\beta_N=h+A_LN\), not the proved lower bound \(\beta_N\ge\frac12(h+A_LN)\) of `E_ANALYTIC`/Smith Thm 4.8(iii). Under the proved lower-bound tuning the leading threshold is
   \[
   N_{\rm closure}^{\rm lower}(\delta)=\frac{\pi h}{2\log L\,(2\delta-\delta^*)},
   \]
   giving \(2.0977\times10^8\) (\(\delta=1\)), \(3.6392\times10^8\) (\(\delta=0.7\)), \(4.8200\times10^8\) (\(\delta=0.6\)), \(8.6968\times10^7\) (\(\delta=2\)) - ratios to the central value \((\delta-\delta^*)/(2\delta-\delta^*)=0.294,0.143,0.0267,0.415\). Moreover Smith's additive error \(R(h,N)=O((1+\log(1+N))^{21})\) has no explicit constant and is uncontrolled at \(N\sim10^8\text{-}10^9\), so **no finite-\(N\) closure can be certified from Smith Thm 4.8 alone**; these are order-of-magnitude/asymptotic figures. Exact \(\rho\)-optimization of the transport prefactor (report/077) changes \(N_{\rm closure}\) by \(<10^{-3}\) (it is an exponential factor in \(m(1-\omega)\), but at closure \(m(1-\omega)\approx\pi\beta/(2\delta)\sim10^9\) and the change is only a shift in \(\log N\)).
5. **rStation comparators (`CLAIMED`, no proof input).** rStation #2/#11/#10 Bakry-Émery/Dobrushin windows (\(\beta_W<1/8\), \(9/56\), \(1/9\)) are fixed-spacing strong-coupling LSI/dissipation estimates; they are not complex-\(\beta\) zero-free strips, do not enter \(\delta^*\), and supply no actual-Wilson weak-coupling input. External survey report found no usable external `E/H1/H2/P` input.

---

## 1. Red-team finding 1: the 2D "exact zero wall" is an artifact of a wrong normalization (`COUNTEREXAMPLE`)

### 1.1 Claim audited (`QUOTE`)

`research/ZEROS.md` §2.1 asserts:
> "On the \(n\times n\) periodic torus, characters \(\chi_j\) are orthonormal under Haar measure; each link belongs to exactly two plaquettes, so the link integrals force all plaquette characters to carry the same index \(m\ge1\). Hence
> \[
> Z_{2,n}(\beta)=\sum_{m\ge1}c_m(\beta)^{n^2},\qquad c_m(\beta)=\frac{2m I_m(\beta)}{\beta}.
> \tag{2.1}
> \]"

This formula was then used for Theorem 2.1 ("pinching zeros", \(\beta_t=2.446918\ldots\), \(n^2\mathrm{Im}\,\zeta\to\pi/g'=11.467003\ldots\)), and propagated into report §3.4 (certified intervals for \(\beta_t,g',\pi/g'\)), report §4 S2 ("2D exact zero wall SURVIVES"), report §0 items 3-4 and §2.2, report §2.2, and report's citations of the 2D obstruction. It is also the sole "actual-Wilson 2D no-go" used to argue that no positivity/reflection-positive argument can give a volume-uniform positive zero-free strip.

### 1.2 Exact formula (`PROVED`)

Let \(f(g)=e^{\beta\cos\theta(g)}\) on SU(2), with Haar measure normalized to total mass 1, characters \(\chi_j\) normalized by \(\chi_j(1)=d_j=2j+1=:k\in\{1,2,3,\ldots\}\), and expansion
\[
f(g)=\sum_{j\ge0} d_j c_j\,\chi_j(g),\qquad
c_j=\int_{SU(2)} f(g)\chi_j(g)\,dg=\frac{2I_k(\beta)}{\beta}
\]
(the last identity is the standard SU(2) Bessel integral; equivalently \(d_jc_j=I_{k-1}(\beta)-I_{k+1}(\beta)=2kI_k(\beta)/\beta\)). The coefficient of \(\chi_j\) in \(f\) is \(A_j=d_jc_j\), **not** \(c_j\).

On an \(n\times n\) 2D torus (\(n\ge1\)), gauge-fixing a maximal tree leaves two holonomies \(U,V\) and \(n^2-1\) independent plaquette variables whose product equals the commutator \([U,V]\). Integrating the \(n^2-1\) independent plaquette variables is the \((n^2-1)\)-fold convolution of the class function \(f\), and the remaining integral imposes the constraint. Equivalently, using character orthogonality and the identity \(\int_{SU(2)}\chi_j([U,V])\,dU\,dV=1/d_j\) (`PROVED` for SU(2); checked for \(j=0,\tfrac12,1\) by explicit Weingarten/Monte Carlo):
\[
Z_{2,n}(\beta)
=\int dU\,dV\, f^{*(n^2)}([U,V])
=\sum_{j\ge0} d_j c_j^{n^2}\int\chi_j([U,V])\,dU\,dV
=\sum_{j\ge0} c_j^{n^2}
=\sum_{k\ge1}\Big(\frac{2I_k(\beta)}{\beta}\Big)^{n^2}.
\tag{1.1}
\]
The same result follows by counting the \(E=2n^2\) link integrals: each link integral produces a factor \(d_j^{-1}\) and merges two faces; the \(F=n^2\) plaquette coefficients contribute \((d_jc_j)^{n^2}\), and the genus-1 final boundary contributes a factor \(d_j\) (or equivalently the commutator integral \(d_j^{-1}\)), yielding \(d_j^{n^2-2n^2+1}c_j^{n^2}=c_j^{n^2}\). The formula matches the corrected derivation in report §2.1 (`a_0^{n^2}S_n` with \(a_0=2I_1/\beta\), \(b_m=I_{m+1}/I_1\)), report §3.1 and report §2. The erroneous formula in `ZEROS.md`/report uses the unnormalized coefficient \(A_k=d_kc_k=2kI_k/\beta\) in place of \(c_k\), i.e. it overcounts by \(k^{n^2}\) per term.

### 1.3 Exact and numerical refutations (`PROVED`, `NUMERICAL`)

- **Exact \(n=1\) derivative (`PROVED`).** For \(n=1\), \(U_p=UVU^{-1}V^{-1}\) and
  \[
  Z_{2,1}(\beta)=E_{U,V}\,e^{\beta\operatorname{Tr}(UVU^{-1}V^{-1})/2}
  =1+\frac{\beta}{2}E[\operatorname{Tr}(UVU^{-1}V^{-1})]+O(\beta^2).
  \]
  By Weingarten for SU(2) fundamental,
  \[
  E[\operatorname{Tr}(UVU^{-1}V^{-1})]
  =\sum_{a,b,c,d}\delta_{ac}\delta_{bd}\delta_{ba}\delta_{cd}/2^2\cdot\#\{a=b=c=d\}=\frac{2}{4}=\frac12,
  \]
  so \(Z_{2,1}'(0)=\frac14\). In (1.1), \(c_1=2I_1/\beta=1+\frac{\beta^2}{8}+\cdots\) and \(c_2=2I_2/\beta=\frac{\beta}{4}+\cdots\), giving \(Z_{2,1}'(0)=\frac14\). The erroneous formula has \(m=2\) term \(4I_2/\beta=\beta/2+\cdots\), giving derivative \(\frac12\). **Exact contradiction.**
- **Deterministic seeded Monte Carlo (`NUMERICAL`, `checks.py` A3-A4).** At \(\beta=1\), \(n=1\): MC \(1.45264\pm0.00193\), exact formula \(1.4522159507\), wrong formula \(1.8312249817\); \(n=2\): MC \(1.6230\pm0.0069\), exact formula \(1.6377479391\), wrong formula \(1.7195541450\) (the exact n=2 value differs from MC by 2.1 SE; wrong formula is excluded by \(>14\) SE).
- **Claimed zeros are not zeros (`NUMERICAL`, `checks.py` A5).** Evaluating the exact formula at the reported roots of the wrong formula: for \(n=3\), at \(-0.228295+1.727397i\), \(|Z^{\rm exact}|=2.99\times10^{-2}\neq0\) while \(|Z^{\rm wrong}|=1.0\times10^{-7}\); for \(n=4\), at \(0.257214+1.725830i\), \(|Z^{\rm exact}|=2.07\times10^{-3}\) while \(|Z^{\rm wrong}|=1.1\times10^{-8}\).
- **Actual zeros of the exact formula (`NUMERICAL`, `checks.py` A6).** Newton search gives nearest roots \(n=2\): \(0.936562+2.894165i\); \(n=3\): \(-0.203667+2.640719i\), \(0.630735+2.734577i\); \(n=4\): \(0.229646+2.643258i\) (residuals \(\le7\times10^{-14}\)), i.e. \(|\mathrm{Im}\,\beta|\approx2.6\text{-}2.9\) with no sign of the claimed \(11.467/n^2\to0\) pinching.
- **No real level crossing (`PROVED`/`NUMERICAL`).** For real \(\beta>0\), \(c_k=2I_k(\beta)/\beta\) satisfies \(c_1>c_2>c_3>\cdots>0\) (standard monotonicity of \(I_k\) in \(k\ge1\); checked numerically across \(\beta\)), so the exact \(Z_{2,n}\) has no real level crossing and \(I_1=2I_2\) (\(\beta_t=2.446918\ldots\)) has no role in the exact 2D model. The wrong formula instead puts \(2kI_k/\beta\) in the base, producing the crossing \(I_1=2I_2\) and the "pinch" constants.

### 1.4 Consequences / errata

| Source statement | Verdict |
|---|---|
| `ZEROS.md` §2.1 (2.1) \(Z_{2,n}=\sum(2mI_m/\beta)^{n^2}\); Thm 2.1 pinch constants; "no volume-uniform positive strip in 2D" | `COUNTEREXAMPLE` (formula false); 2D no-go is **withdrawn**, not proved. Actual 2D uniform-strip question is `OPEN` again (our exact-formula roots show no pinch at \(n\le4\)). |
| report §3.4 "certified intervals \(\beta_t,g',\pi/g'\)" | These are certified intervals for roots of the wrong equation \(I_1=2I_2\); must be relabelled, not cited as 2D Wilson constants. |
| report §4 S2 "2D exact zero wall SURVIVES" | `COUNTEREXAMPLE`; S2's check only verified the wrong formula against its own Bessel equation, not the Wilson integral. |
| report §0 item 3, §0 item 4, §2.2 (2D pinch) | `COUNTEREXAMPLE`; delete "2D exact zero wall" as an obstruction to positivity strips. Other report items (Jacobian, transport \(\delta^*\), strips, source counterexamples) are unaffected. |
| report §2.2 (2D pinch/4D zeros) | `COUNTEREXAMPLE` for the 2D pinch portion; transport threshold \(\delta^*\) and \(N_{\rm closure}\) algebra are independent of the 2D formula. |
| report corrected 2D formula \(Z_n=e^{-\beta n^2}\sum a_m^{n^2}\), \(A_n=\sum a_m^{n^2}\) | Also missing the \(d_m^{-n^2}\) factor (as flagged in report); report/062/064 have the exact formula (1.1). |
| earlier working reports/report exact 2D formula \(\sum(a_m/(m+1))^{n^2}\), \(D_n=4\log S_n-\log S_{2n}\), \(1.5\log\beta\) growth | `PROVED`; unaffected and consistent with (1.1). |

---

## 2. Zero-free strip/disc audit (`PROVED`; no error found)

For a finite 4D torus with \(P=P_\Lambda\) plaquettes and Wilson energy \(E(U)=\sum_p\cos\theta_p\in[-P,P]\), write \(Z_\Lambda(\beta)=\int e^{\beta E(U)}dU\). For \(\beta=x+iy\), \(\operatorname{Re}Z_\Lambda(x+iy)=\int e^{xE}\cos(yE)\,dU>0\) when \(|y|P<\pi/2\). Hence:
- full horizontal zero-free strip \(|\mathrm{Im}\,\beta|<\pi/(2P)\) and disc \(|\beta|<\pi/(2P)\) (`PROVED`); the older elementary disc \(\log2/(2P)\) is strictly contained, improvement factor \(\pi/\log2=4.532360141827\) (`checks.py` B1-B3);
- sharpness in the symmetric-probability-measure class via \(\mu=\frac12(\delta_P+\delta_{-P})\), \(Z=\cosh(P\beta)\), zeros on \(\pm i\pi/(2P)\) (`checks.py` B2). Not sharp for Wilson: one plaquette has nearest zero \(j_{1,1}=3.8317059702>\pi/2\) (`checks.py` B4-B5);
- for \(Z_{2S}\) with \(P_{2S}=96n^4\), strip/disc \(=\pi/(192n^4)\); \(\delta^*=\pi c_G/2=11/(6\pi)=0.583568124670283\); \(\delta^*/\text{strip}=(352/\pi^2)n^4\), i.e. \(570.641,2888.87,9130.25,2.33735\times10^6,3.7408\times10^{13}\) for \(n=2,3,4,16,1012\) (`checks.py` B6; reproduces report/077/082).
- **Caution:** the \(\pi/(2P)\) strip is a statement at arbitrary real part for a fixed volume; it is volume-dependent and does not provide the uniform-in-volume strong-coupling disc (v4 \(0.09\) is a separate `QUOTE`/conditional input). The earlier claim that 2D forbids any uniform positivity strip is withdrawn (§1); actual 4D uniform strip \(>\delta^*\) remains `OPEN`.

---

## 3. Herglotz / Carathéodory source bounds and MGF extremals

### 3.1 Herglotz coefficient bound (`PROVED`)

Let \(H\) be holomorphic on the unit polydisc \(\mathbb D^d\) with \(\operatorname{Re}H\ge0\), \(H(z)=\sum_{\alpha\ge0}H_\alpha z^\alpha\). For \(0<r<1\), \(u_r(t)=\operatorname{Re}H(r_1e^{it_1},\ldots,r_de^{it_d})\ge0\) has mean \(\operatorname{Re}H(0)\) and Fourier coefficient \(\frac12H_\alpha r^\alpha\) at \(\alpha\ge0,|\alpha|\ge1\) (the conjugate contributes only negative multi-indices). Hence \(\frac12|H_\alpha|r^\alpha\le\operatorname{Re}H(0)\), and \(r\uparrow1\) yields
\[
|H_\alpha|\le2\operatorname{Re}H(0)\qquad(|\alpha|\ge1).
\]
Applying this to \(H=M-G\) with \(F(0)\) real, \(G=F-F(0)\), \(\operatorname{Re}G\le M\) on \(|h_j|<r_j\), gives
\[
|\partial^\alpha F(0)|\le\frac{2M\,\alpha!}{r^\alpha}\quad(\alpha\ne0),\qquad
|\partial_jF(0)|\le\frac{2M}{r_j},\quad
|\partial_j\partial_kF(0)|\le\frac{2M}{r_jr_k}\ (j\ne k),\quad
|\partial_j^2F(0)|\le\frac{4M}{r_j^2}.
\]
This proves report §2 / report §2.1 and the mixed-constant halving from `ZEROS` §5.3's \(4M/(r_jr_k)\) to \(2M/(r_jr_k)\). Exact extremals \(F_\alpha=-2Mz^\alpha/(1-z^\alpha)\) have \(\operatorname{Re}F_\alpha<M\) (\(\operatorname{Re}[(1+w)/(1-w)]>0\) for \(|w|<1\)) and \(\partial^\alpha F_\alpha(0)=-2M\alpha!\), so the constants are sharp in the abstract holomorphic class. The diagonal extremal \(h_{\rm pos}=2Mz^2/(1+z^2)\) satisfies \(\operatorname{Re}h_{\rm pos}\le M\) on the open disk (`checks.py` C4: \(\max_{|z|\le0.99}\operatorname{Re}h_{\rm pos}=0.98995\le1\)) and \(h_{\rm pos}''(0)=4M\), while \(h_{\rm pos}''(0.9)<0\) (`checks.py` C4b).

### 3.2 Scope repair: real log-MGFs (`NUMERICAL`/`OPEN`)

The extremals \(F_\alpha\) are zero-free holomorphic source functions, **not** real probability log-MGFs:
- \(h_\pm=\pm2Mz/(1\mp z)\) have \(F''(0)=-4M<0\), impossible for \(F(h)=\log E e^{hX}\) (which has \(F''(0)=\mathrm{Var}(X)\ge0\));
- \(h_{\rm pos}\) is not convex on \(\mathbb R\) (`checks.py` C4b), while a log-MGF is convex on \(\mathbb R\).

For real probability laws with zero-free MGF on \(|h|<r\) and \(M=\max_{|h|\le r}\operatorname{Re}(F(h)-F(0))\), the sharp diagonal constant is not settled. The symmetric two-point law \(X=\pm a\) has \(F(h)=\log\cosh(ah)\), nearest zeros at \(h=\pm i\pi/(2a)\), and at \(r=\pi/(2a)\):
\[
\frac{\mathrm{Var}(X)\,r^2}{M(r)}
=\frac{\pi^2}{4\log\cosh(\pi/2)}=2.6820877399\ldots<4
\qquad(\texttt{checks.py C2-C3}).
\]
report's numerical scan over two-/three-point real laws found no ratio above \(2.68209\); our exploratory random search likewise did not beat it. Thus `2.682088` is a lower bound on the sharp real-MGF constant, which lies in \([2.682088,4]\), and is `OPEN`. Public text must not call \(2M/(r_jr_k)\) or \(4M/r_j^2\) "sharp source-covariance bounds" without the "holomorphic class" qualifier.

### 3.3 Source analyticity and `(BL)` (`PROVED` model-level obstruction survives)

Both exact Gaussian block/fibre models of `ZEROS` §5.1 / `BL_BOUND` have \(Z(h)=\exp(\frac12h^TCh)\), entire and zero-free in every complex source, yet exact Fraction Schur-complement calculations give \(\|\sum D_y\|\gtrsim c\,(n')^4\) and \(\varepsilon_X\to15/1472\) (RP), \(15/271\) (product) from below. The finite-\(m\) wording erratum (`ε_X` only limit, not unqualified finite-\(m\) lower bound) remains as corrected in report; the qualitative conclusion (source zero-freeness alone cannot prove `(BL)`) survives. The bounded-source zero-free tube \(\sum_jB_j|\operatorname{Im}h_j|<\pi/2\) gives only trivial covariance bounds at the radii allowed by \(|Z|\le e^{P r}\) (`PROVED` elementary; report §2.3, report §2.4). Actual Wilson source-polydisc/BL remains `OPEN`.

---

## 4. Transport effectivity: audit and repairs (`PROVED` algebra, `NUMERICAL` thresholds)

### 4.1 Critical width and reproduced central numbers (`PROVED` algebra)

`E_ANALYTIC` Lemma 3.1 gives for zero-free simply connected \(\Omega\ni0,\beta_1\) and \(D=O(\beta^m)\):
\[
|D(\beta_1)|\le8s|P_{2S}|\,\frac{\rho}{1-\rho}\Big(\frac{\omega}{\rho}\Big)^m,\qquad
\rho\in[\omega,1).
\]
For the half-strip \(H_{s,\delta}\), \(1-\omega\asymp e^{-\pi\beta/(2\delta)}\); along Smith tuning \(\beta_N\sim c_GN\log L+h\), \(m\ge n=S L^N\), closure requires \(\delta>\delta^*=\pi c_G/2=11/(6\pi)=0.583568124670283\ldots\) (`PROVED` algebra; report/077/078 agree). report's central-scale computation with \(L=13\), \(h=e^{20}=4.851651954\times10^8\), \(S=1\), \(m=n=L^N\), \(\beta_N=h+A_LN\) reproduces:
\[
N_{\rm closure}(\delta=0.7)=2.551872\times10^9,\qquad
N_{\rm closure}(\delta=1)=7.134882\times10^8
\]
(`checks.py` D1/D4; matches quoted \(2.5519\times10^9\), \(7.1349\times10^8\)). Leading formula:
\[
N_{\rm closure}^{\rm central}(\delta)=\frac{\pi h}{2\log L\,(\delta-\delta^*)}+O(\log h)
\quad(\text{leading-order}),
\]
confirmed numerically to relative \(3\times10^{-8}\) (`checks.py` D1). Exact optimization of \(\rho\) (report §3.2 / report §3.1) lowers the prefactor only; \(N_{\rm closure}\) changes by \(<10^{-3}\) (`checks.py` D3) because the gain is in \(\log m\), a shift of order \(1/(\log L(1-\delta^*/\delta))\) in \(N\).

### 4.2 Quantifier repair: central vs proved-lower tuning (`NUMERICAL`/`PROVED` algebra)

report uses \(\beta_N=h+A_LN\), describing Smith (1.1) as allowing additive \(O(1+R(h,N))\). But the proved inequality in `E_ANALYTIC` §2 / Smith Thm 4.8(iii) gives two-sided
\[
|R_N-h-A_LN|\le2E+R(h,N),\qquad R_N\ge\tfrac12(h+A_LN),\qquad R(h,N)=O((1+\log(1+N))^{21}).
\]
The central value \(h+A_LN\) is therefore an assumption, not a theorem, at the relevant \(N\): \(R(h,N)\) has no explicit constant, and \((\log N)^{21}\) can exceed \(h\) at \(N\sim10^9\) unless its implicit constant is tiny. Replacing \(h+A_LN\) by the proven lower bound \(\frac12(h+A_LN)\) changes both the \(h\)-offset and the effective slope \(A_L/2\); the threshold becomes
\[
N_{\rm closure}^{\rm lower}(\delta)
=\frac{\pi h}{2\log L\,(2\delta-\delta^*)}
=\frac{\delta-\delta^*}{2\delta-\delta^*}\,
N_{\rm closure}^{\rm central}(\delta)
\tag{4.1}
\]
(plus \(O(\log h)\)). Numerically (`checks.py` D1-D2):

| \(\delta\) | central \(N_{\rm closure}\) | lower-bound \(N_{\rm closure}\) | ratio |
|---:|---:|---:|---:|
| 0.60 | \(1.808188\times10^{10}\) | \(4.819985\times10^{8}\) | \(0.02666\) |
| 0.70 | \(2.551872\times10^{9}\) | \(3.639241\times10^{8}\) | \(0.14261\) |
| 1.00 | \(7.134882\times10^{8}\) | \(2.097660\times10^{8}\) | \(0.29400\) |
| 2.00 | \(2.097660\times10^{8}\) | \(8.696770\times10^{7}\) | \(0.41459\) |

All remain `NUMERICAL` order-of-magnitude figures: without an explicit bound on \(R(h,N)\), no finite-\(N\) closure from the strip \(S\)-\(Z^*\) is certified. Also `E_ANALYTIC` Cor. 3.2 is asymptotic in \(N\) (\(K=K(h)\)); the table shows why finite-\(N\) content is vacuous at feasible \(N\). **Effectivity wall:** inverting the leading formula, obtaining \(N_{\rm closure}\le100\) would require \(\delta\approx\delta^*+\pi h/(2\log L\cdot100)\approx2.97\times10^6\), i.e. a zero-free strip astronomically wider than any known or plausible strip. Thus the effectivity obstruction is not repaired by the \(\rho\)-optimization or lower-bound tuning; the route remains `PROVED-CONDITIONAL` (on S-\(Z^*\)) and physically obstructed by quoted 4D Fisher zeros near \(\mathrm{Im}\approx0.1\text{-}0.16<\delta^*\), with actual 4D \(S\)-\(Z^*\) `OPEN`.

### 4.3 Transfer counterexamples (`COUNTEREXAMPLE` in toy class; unaffected)

- \(T(\beta)=\begin{pmatrix}(1+r)/2&(1-r)/2\\(1-r)/2&(1+r)/2\end{pmatrix}\), \(r=e^{-ae^{-\beta}}\), has \(Z_N=1+e^{-aNe^{-\beta}}\), exact zeros on \(\operatorname{Im}\beta=\pm\pi/2\), maximal uniform strip, but along \(\beta_N=\log N\), \(X_N=\log(1+e^{-a})>1/8192\) for \(a<a^*=9.0108523115\ldots\) (`PROVED` toy; report §3). Confirms a quantitative complex-gap/volume estimate is needed beyond a zero-free strip.
- The normalized family \(T_N=\operatorname{diag}(1,e^{-c/N})\) with \(\tilde Z_N\equiv1\), \(D\equiv0\), violates `(B_tun)` for every \(t_0>0\) (`COUNTEREXAMPLE`, abstract PSTS; report §2.3; report §3). The fixed-\(r\) toy `diag(1,r)` only refutes fixed-\(N\) smallness; report's scope fix stands.
- report §3.4's \(T_c(\beta)=[[1,a],[a,1]]\), \(a=e^{2\beta}/3\), has real PF gap \(\rho\le1/2\) and zero-free strip width \(\pi/4>\delta^*\), yet \(X_{12}(0)=\log(1+2^{-12})>1/8192\); this is a valid toy counterexample, not a Wilson statement. (The claim "real-axis gap alone does not give a complex strip" via `ZERO_FREE_GAP_LEMMA` C8 remains valid.)

---

## 5. External comparators (claimed only; no proof input)

Per report (`the working archive`) and `external_research/HANDOFF.md`:
- **rStation** papers #2, #11, #10 (AI-generated, no explicit licence, unrefereed `CLAIMED`): Bakry-Émery/LSI and Dobrushin windows for 4D SU(2) at fixed spacing, \(\beta_W<1/8\) (#2), \(\beta_W<9/56\approx0.161\) (#11), \(\beta_W<1/9\) (#10). These are real-axis strong-coupling dissipation/LSI estimates at small \(\beta_W\), not complex-\(\beta\) zero-free strips or covariances along Wilson's weak-coupling tuning; they cannot be inserted into the Herglotz/Carathéodory bound or into \(\delta^*\). Use only as calibration/testable inequalities.
- **Shoal** `shoal/yang-mills-mass-gap` (issues #8/#11) and an external public claim `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0): existence/verification baseline, no mass gap/strip estimate. Alpöge-Sussman (`ethanwsussman/Yang--Mills-LLM-experiment`, no licence; cite only, no copy): existence only.
- Other external sources credited in report (Goldstein-Guevara 3D abelian Higgs; Francescato 3D SU(2); etc.) are lower-dimensional or conditional; none supplies a 4D SU(2) uniform zero-free strip or source polydisc. **No external estimate changes any `OPEN` status here.**

---

## 6. Status ledger

| Item | Label | Evidence |
|---|---|---|
| Exact 2D SU(2) Wilson torus formula \(Z_{2,n}=\sum_{k\ge1}(2I_k/\beta)^{n^2}\); \(Z_{2,1}'(0)=\frac14\) | `PROVED` | §1.2-1.3; `checks.py` A1-A4 |
| `ZEROS.md` Thm 2.1 formula/pinch theorem (\(2mI_m/\beta\)) and 2D no-uniform-strip obstruction | `COUNTEREXAMPLE` / withdrawn | §1.1-1.4; `checks.py` A2, A5-A6 |
| report §3.4 certified \(\beta_t,g',\pi/g'\) as 2D Wilson constants | relabel (wrong equation) | §1.4 |
| Correct 2D formula/defect \(D_n=4\log S_n-\log S_{2n}\), \(1.5\log\beta\) growth (report/062/064) | `PROVED`/`NUMERICAL` | §1.4; report/062/064 |
| Zero-free strip \(\pi/(2P)\), disc \(\pi/(2P)\), sharpness \(\cosh(P\beta)\), factor \(\pi/\log2\), one-plaquette \(j_{1,1}\) | `PROVED` | §2; `checks.py` B1-B5 |
| Transport \(\delta^*=11/(6\pi)\), width ratios \(570.641\ldots3.7408\times10^{13}\) | `PROVED` algebra/`NUMERICAL` | §2, §4.1; `checks.py` B6 |
| Herglotz multi-index bound \(2M\alpha!/r^\alpha\); mixed \(2M/(r_jr_k)\), diagonal \(4M/r_j^2\); abstract sharpness | `PROVED` | §3.1; `checks.py` C1-C4b |
| Sharp real-MGF constant in \([2.682088,4]\) | `NUMERICAL`/`OPEN` | §3.2; `checks.py` C2-C3 |
| Source analyticity \(\not\Rightarrow(BL)\); Gaussian obstructions; \(\varepsilon_X\) limits | `PROVED`/`COUNTEREXAMPLE` (model) | §3.3; report/078/080 |
| Central \(N_{\rm closure}\) reproduced (\(\delta=0.7:2.5519e9\), \(\delta=1:7.1349e8\)) | `NUMERICAL` algebra | §4.1; `checks.py` D1/D4 |
| Proved-lower-tuning \(N_{\rm closure}\) formula/table; \(R(h,N)\) constant uncontrolled; no finite-\(N\) certification | `PROVED` algebra + `NUMERICAL` + `OPEN` certification | §4.2; `checks.py` D2 |
| \(\rho\)-optimization effect on \(N_{\rm closure}\) negligible | `PROVED` algebra/`NUMERICAL` | §4.1; `checks.py` D3 |
| Zero-free-only/B° transfer toys; `(B_tun)` normalized PSTS toy | `COUNTEREXAMPLE` (toy class) | §4.3 |
| Actual 4D Wilson uniform strip \(S\)-\(Z^*\), `(BL)`, `(B°)`, `E`, `(H2)`, mass gap | **`OPEN`** | no actual-Wilson input |

---

## 7. Reproduce

From `the working archive`:

```sh
python3 checks.py          # ~10 s, pure Python stdlib; writes checks.log; 41 PASS / 0 FAIL
```

`checks.py` sections: A 2D exact-vs-wrong formula (analytic n=1 derivative, Bessel values, deterministic MC n=1/n=2, residuals at claimed roots, exact-formula Newton roots); B strip/disc/sharpness/width constants; C Herglotz/Carathéodory extremals and real-MGF ratio; D transport \(N_{\rm closure}\) central/lower/optimized tables. All numeric values in this report match `checks.log`.

---

## 8. Public submission note

See submission status in final reply / inbox; this report is proposed via `submit_public.py --wave report --slot report --theme block --src the working archive --dest research/report.md` (integrator owns review/commit/push). No edits to `the public repository`, shared files, or other slots were made by this session.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
