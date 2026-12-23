# report - Opening 6: Zero-free to B° criterion - analytic Perron-Frobenius classification, sharp threshold, and Wilson-tuning evaluation

**Slot:** report (B1 Breach-Direct, Opening 6) · **Date:** 2026-12-23
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN` (with `QUOTE` as an ancillary flag for prior reports).
**Scope:** finite-dimensional/analytic transfer-matrix theorems, exact sharp counterexamples, and the reduction/evaluation along actual 4D SU(2) Wilson tuning. Every actual-Wilson statement below is either a logical consequence of quoted v4/Smith inputs, a quoted obstruction, or explicitly `OPEN`. Nothing here proves or refutes actual 4D SU(2) Wilson `B°`, `E`, `(H2)`, a mass gap, or any Clay statement; no breakthrough claim is made is made.

---

## 0. Verdict at a glance

Let $c:=1/8192$, $\delta:=e^c-1=1.2207776338377108\ldots\times10^{-4}$, and

$$a_*:=\log(1/\delta)=9.010852311502157306\ldots$$

(`PROVED` algebra; `NUMERICAL` high-precision values in `checks.log` §0; also $a_*<13\log2=9.010913347\ldots$ with gap $6.1036\times10^{-5}$). Define the **B-degree** of a normalized transfer spectrum $1=r_0\ge r_1\ge r_2\ge\cdots\ge0$ by $d_B(N):=-\log\sum_{j\ge1}r_j^N$ (so $B^\circ\Leftrightarrow d_B(N)\ge a_*$), and the **edge degree** by $d_{\rm edge}(N):=-N\log r_1$. Then:

1. **Exact finite-state identity (`PROVED`).** For every normalized positive spectrum (finite $d$, or trace-class infinite-dimensional with $r_1>0$),
   $$d_B(N)=d_{\rm edge}(N)-\log(1+R_N),\qquad R_N:=\sum_{j\ge2}(r_j/r_1)^N\ge0,$$
   hence
   $$\boxed{\ B^\circ\ \Longleftrightarrow\ d_{\rm edge}(N)\ge a_*+\log(1+R_N)\ }$$
   and the proposed criterion $d_{\rm edge}(N)\ge a_*+\varepsilon$ implies $B^\circ$ **if and only if** $1+R_N\le e^\varepsilon$ (in particular $B^\circ\Rightarrow d_{\rm edge}\ge a_*$ always, with $\varepsilon\ge0$ sharp in the two-state case $R_N=0$).

2. **Two-state analytic PF classification (`PROVED`, complete).** For a $2\times2$ primitive nonnegative family at a real point, eigenvalues are real with $\lambda_0>|\lambda_1|$, $\rho=|\lambda_1|/\lambda_0\in[0,1)$, $X_N=\log(1+(\pm\rho)^N)$:
   - if $\lambda_1\ge0$ (equivalently $\det T\ge0$, in particular self-adjoint/reflection-positive positive): $B^\circ\Leftrightarrow-N\log(\lambda_1/\lambda_0)\ge a_*$, **exactly**, with equality at the boundary $X_N=c$;
   - if $\lambda_1<0$ ($\det T<0$): for odd $N$, $X_N=\log(1-\rho^N)<0<c$ so $B^\circ$ holds automatically; for even $N$, $B^\circ\Leftrightarrow-N\log(|\lambda_1|/\lambda_0)\ge a_*$. Example $T=[[1/10,1],[2,1/10]]$ has $X_1=-2.024<0$ but $X_2=0.561>c$;
   - $a_*$ is the **exact infimum and minimum** of $\{-N\log\rho:B^\circ\}$; the "$a_*+\varepsilon$" form is sufficient but **not necessary** for every $\varepsilon>0$, and no constant $<a_*$ works.

3. **Multi-state classification; sharp threshold; refutation of a uniform $a_*+\varepsilon$ (`PROVED`/`COUNTEREXAMPLE`).** For a $d$-state positive spectrum $\rho_1\ge\cdots\ge\rho_{d-1}\ge0$:
   - the **optimal** criterion depending only on the edge $d_{\rm edge}=-N\log\rho_1$ and $d$ is
     $$B^\circ\text{ for all such }d\text{-state spectra}\ \Longleftrightarrow\ d_{\rm edge}\ge a_*+\log(d-1);$$
   - proof: $\log(1+R_N)\le\log(d-1)$, sharp at $\rho_1=\cdots=\rho_{d-1}$. Explicit strictly positive primitive stochastic realization: $M_d(r)=rI_d+(1-r)\frac{J_d}{d}$, eigenvalues $1,r,\ldots,r$, $\operatorname{Tr}M_d(r)^N=1+(d-1)r^N$;
   - **the proposed criterion $d_{\rm edge}\ge a_*+\varepsilon$ with any fixed $\varepsilon>0$ is REFUTED as a state-count-uniform sufficient condition.** For $d=3$ it fails for every $0<\varepsilon<\log2=0.693147\ldots$: take $r^N=e^{-(a_*+\varepsilon)}$, then $d_{\rm edge}=a_*+\varepsilon$ but $X_N=\log(1+2\delta e^{-\varepsilon})>c$; at $\varepsilon=\log2$ equality $X_N=c$; for $\varepsilon>\log2$ it passes. For arbitrary fixed $\varepsilon>0$ choose $d-1>e^\varepsilon$ (explicitly $d=\lfloor e^\varepsilon\rfloor+2$ in `checks.py`) and $M_d(r)$ with $r^N=e^{-(a_*+\varepsilon)}$: the criterion holds and $B^\circ$ fails. The repaired uniform criterion is the tail/exact one $d_B(N)\ge a_*$, or the fixed-$d$ edge bound with $\log(d-1)$ included.
   - Complex/negative spectra: the triangle bound $\sum_j|\rho_j|^N\le\delta$ remains sufficient, but the modulus edge criterion is not necessary at a single $N$: the strictly positive stochastic $P_{\rm mix}=\frac12P+\frac12\frac{J_3}{3}$ (eigenvalues $1,0.5\omega,0.5\omega^2$) has $X_1=\log(1/2)<c$ while $d_{\rm edge}=\log2<a_*$; the cyclic $P$ (eigenvalues $1,\omega,\omega^2$) has $X_N=-\infty$ for $3\nmid N$ and $X_N=\log3>c$ for $3\mid N$ with $d_{\rm edge}=0$. This connects to and sharpens report Thm 4.1 and report's flux-limited threshold $\tau^*\ge\log(m/\delta)/\Delta$.

4. **Analytic two-state zero-free classification (`PROVED`).** Every symmetric stochastic two-state analytic family is $T_g(\beta)=\frac12[[1+e^{-g(\beta)},1-e^{-g(\beta)}],[1-e^{-g(\beta)},1+e^{-g(\beta)}]]$ with $g$ holomorphic and $g(x)>0$ on the real interval; $Z_N=1+e^{-Ng}$, $X_N=\log(1+e^{-Ng})$. On connected $\Omega$ containing the real anchor:
   $$Z_N\text{ zero-free on }\Omega\text{ for all large }N\ \Longleftrightarrow\ Z_N\text{ zero-free for all }N\ \Longleftrightarrow\ g(\Omega)\cap i\mathbb R=\varnothing\ \Longleftrightarrow\ \operatorname{Re}g>0\text{ on }\Omega.$$
   This is the symmetric specialization of the Joukowski $q=(\operatorname{tr}T)^2/\det T-2=2\cosh g$ theorem of `ZERO_FREE_GAP_LEMMA` (report), with a direct argument.

5. **Zero-free strip width is logically independent of B° (`PROVED` for the explicit toy family $T_{a,\kappa}$).** For every $a>0$, $\kappa>0$, let $r(\beta)=\exp(-ae^{-\kappa\beta})$. Then $T_{a,\kappa}$ is entire, strictly positive symmetric stochastic for real $\beta$, has exact zeros at $\beta=\frac1\kappa\log\frac{aN}{(2m+1)\pi}\mp i\frac{\pi}{2\kappa}$, and its **maximal uniform zero-free strip has half-width $\pi/(2\kappa)$ independent of $a$ and $N$**. Yet along $\beta_N=\frac1\kappa\log N$, $X_N=\log(1+e^{-a})$ for every $N$, so $B^\circ\Leftrightarrow a\ge a_*$. Thus for each fixed strip width both $B^\circ$-success and $B^\circ$-failure families exist: **no hypothesis using only the zero-free strip width, reflection positivity/Perron-Frobenius and compact-substrip spectral separation can imply $B^\circ$** (refines report/333's single $a=1$ toy).
   More generally for tuning $\beta_N=c\log N$ ($c>0$) and $g(x)\sim ae^{-\kappa x}$ ($a,\kappa>0$): $B^\circ$ eventually holds iff $\kappa c<1$, or $\kappa c=1$ and $a\ge a_*$ (exact equality case); fails eventually iff $\kappa c>1$, or $\kappa c=1$ and $a<a_*$. For the one-loop Wilson tuning coefficient $c_1=11/(3\pi^2)=0.371511\ldots$ the critical decay rate is $\kappa_*=3\pi^2/11=2.691710\ldots$; including the two-loop $\gamma_2\log(1+\beta/4)$ shift ($\gamma_2=51/121$) makes the critical $\kappa c_1=1$ case fail eventually like $(\log N)^{-51/121}$ for every $a>0$ (`PROVED` for the toy asymptotic class; actual Wilson gap exponent is unknown).

6. **Evaluation along actual Wilson tuning (`PROVED-CONDITIONAL` / `QUOTE` / `OPEN`).**
   - The actual SU(2) Wilson transfer operator is positive self-adjoint on the gauge-invariant spatial torus with normalized eigenvalues $1=r_0\ge r_1\ge r_2\ge\cdots\ge0$ (v4/Smith convention, `QUOTE`). Exactly $X_T=\log(1+\sum_{j\ge1}r_j^T)$ and $B^\circ\Leftrightarrow\sum_{j\ge1}r_j^T\le\delta$. Under pinned scaling $T_N=\lfloor Ns\rfloor$ with $a_N=1/N$, $E_j^{(N,s)}=-N\log r_j$ (`QUOTE` PRINCIPAL_BOX_ATTACK): $B^\circ$ at the pinned box $s$ is equivalent to $sE_1^{(N,s)}\ge a_*+\log(1+R_N^{(s)})$, with $R_N^{(s)}=\sum_{j\ge2}e^{-s(E_j-E_1)}$. Thus the proposed criterion $sE_1\ge a_*+\varepsilon$ is **necessary at $\varepsilon=0$**, exact only when the effective tail degeneracy $1+R_N^{(s)}\le e^\varepsilon$, and **not a stand-alone sufficient condition** for Wilson (any fixed $\varepsilon$ is defeated in principle by unbounded low-lying multiplicity/tail; report Thm 4.1/4.2; report).
   - **Strong coupling (`QUOTE` v4 + `PROVED` arithmetic):** in the star range $\beta_W\le1/3$ at $T^*=1012$, $X\le B(1/3)=3.3547058586\times10^{-5}$ (v4 Thm 57/C), so $E_{\rm edge}\ge\log(1/(e^x-1))=10.3025446>a_*+1.29169$ (criterion holds with margin); at $\beta_2=0.3626$, $T_9=1{,}036{,}288$ v4 Prop. 107/113 gives $B^\circ$ and hence $E_{\rm edge}\ge a_*$. This is a fixed-box bound only and gives zero asymptotic input along the tuning (`QUOTE` B_ALONG_TUNING §3).
   - **Weak-coupling fixed box (`QUOTE` v4 Thm 10 + `PROVED` arithmetic):** with $c=\beta_W/2$, $\varepsilon(c)=12(\log c+5.42)/c$, if $T^4\varepsilon(c)<3$ then $0\le1-r_1\le32T^2\varepsilon(c)/(1-T^4\varepsilon(c)/3)$. Hence $-T\log r_1\le T(1-r_1)/r_1\le T\Delta/(1-\Delta)\to0$ as $\beta_W\to\infty$ at every fixed $T$. Table verified: at $\beta_W=10^{20}$, even $T=10{,}000$ gives $-T\log r_1<4.07\times10^{-4}\ll a_*$ (valid up to $T\approx22274$); at $\beta_W=10^{6}$ only $T\le9$ is in range and $T=3$ gives $<0.447$. Thus **the criterion fails at every fixed box for all sufficiently large $\beta_W$** (quantitative strengthening of v4 Prop. 108). Any proof along tuning needs $T_0\to\infty$.
   - **Moving box under pinned/principal scaling (`PROVED-CONDITIONAL` on (P); free/rotor formulas `PROVED` in reduced models):** the criterion becomes $sE_1^{(N,s)}\ge a_*+\varepsilon$, requiring the lowest excitation in **all** sectors to satisfy $sE_{\min}\ge a_*$ (plus tail). The weak-box perturbative branch fails both $B^\circ$ and the criterion: free transverse gluons give $sE_1=\pi=3.14159\ldots<a_*$ (factor $a_*/\pi=2.868243$) and $X_{\rm free}=2.9541078015>c$ (v4 report), and the holonomy rotor has $sE_{\rm rot}=x(s)|m|^2\to0$ with $X_{\rm tor}\sim\frac32\log\beta_{\rm eff}+3.1034\to+\infty$. At the opposite end, if (P) holds and the continuum is gapped/confining, the lowest glueball has $sE\simeq s\,m_g$, the seven flux-sector bottoms satisfy $s\Delta_e\simeq2s^2\sigma|v_e|$ (smallest $|v_e|=1$), so the **edge** criterion needs $s\,m_g\ge a_*$ and $s\sqrt\sigma\ge\sqrt{a_*/2}=2.1225989$; multiplicity/momentum towers raise the true threshold substantially - e.g. a free scalar gas on the same torus needs $ms=12.23745\ldots$ rather than $a_*=9.01085\ldots$ (excess $3.2266$, factor $1.3581$; `NUMERICAL`, reproduced in `checks.py`; PRINCIPAL_BOX_ATTACK quotes $12.237$), and a glueball-gas estimate raises $z$ from $4.74$ to $6.44$ (`QUOTE` report). Thus in the gapped-confining picture the criterion holds for sufficiently large $s$ only together with the thermal/multiplicity tail; proving this for actual Wilson is the open crossover/mass-gap problem.
   - **Verdict along actual Wilson tuning: `OPEN`. No proof, no counterexample.** The proposed edge criterion $d_{\rm edge}\ge a_*+\varepsilon$ is **necessary at $\varepsilon=0$**, **strictly weaker than $B^\circ$** unless $\varepsilon$ dominates $\log(1+R_N^{(s)})$ (genuinely false in the $d$-state positive class for every fixed $\varepsilon>0$), **false at every fixed box at weak coupling**, **true at fixed strong coupling boxes**, and at the required moving box it is a nonperturbative finite-volume gap+degeneracy statement equivalent to $B^\circ$ up to the explicit tail deficit $\log(1+R_N^{(s)})$.

7. **External survey integration (an earlier working report, snapshot 2026-12-23).** The verified external survey finds no external theorem closing or directly bounding `E`, `(H1)`, `(H2)`, `P`, or a 4D Wilson zero-free→gap route. an external public claim October (`yang-mills-group/YM` commit `319ecd5...`, Apache-2.0) and Alpöge-Sussman (`ethanwsussman/Yang--Mills-LLM-experiment`, cite only, no licence) prove existence-form results only (no uniqueness, no gap); rStation #2/#4/#10/#11 (`rstation.ai`, AI-generated, unrefereed, no explicit licence), Francescato Hexagon 2612.00919v3/2612.03348v2 (CC-BY-4.0, 3D), Goldstein-Guevara `marikgoldstein/qed3-mass-gap` (Apache-2.0, 3D abelian Higgs), Smith, One Cube, v4, da Silva, arhancanli, etc. all have open inputs and none supplies 4D weak-coupling input; Yi Yu Zenodo 25530047 is finite-$\beta$ SU(3) plaquette bounds; no external zero-free/gap theorem exists (Clay still "Unsolved"). Our classification uses no external input beyond internal/quoted v4/Smith facts.

---

## 1. Setup, definitions, constants, provenance

We consider a transfer family $T(\beta)$ acting on a finite-dimensional Hilbert space (dimension $d$) or, for actual Wilson, a positive trace-class self-adjoint operator on the gauge-invariant spatial-torus Hilbert space. At a real coupling $x$ with $T(x)$ primitive entrywise nonnegative (or $T(x)$ positive self-adjoint with simple top eigenvector), let $\lambda_0(x)>0$ be the Perron eigenvalue, $\lambda_j(x)$ the remaining eigenvalues counted with algebraic multiplicity, $\rho_j=\lambda_j/\lambda_0$, and $|\lambda_1|=\max_{j\ge1}|\lambda_j|$. With $R=T/\lambda_0$ (for self-adjoint/positive $T$, $\|T\|=\lambda_0$), define

$$Z_N(x):=\operatorname{Tr}T(x)^N=\lambda_0^N\Big(1+\sum_{j\ge1}\rho_j(x)^N\Big),\qquad X_N(x):=\log\Big(1+\sum_{j\ge1}\rho_j(x)^N\Big),$$

$$B^\circ(x,N):\quad X_N(x)\le c:=\frac1{8192}.$$

Put $\delta:=e^{c}-1=1.2207776338377107650\ldots\times10^{-4}$ and $a_*:=\log(1/\delta)=9.010852311502157306\ldots$. Then identically (for spectra with $1+\sum\rho_j^N>0$)

$$B^\circ(x,N)\ \Longleftrightarrow\ \sum_{j\ge1}\rho_j(x)^N\le\delta\ \Longleftrightarrow\ -\log\sum_{j\ge1}\rho_j(x)^N\ge a_*.$$

The **proposed edge criterion** is, for $\varepsilon\ge0$,

$$C(x,N;\varepsilon):\quad -N\log\frac{|\lambda_1(x)|}{\lambda_0(x)}\ge a_*+\varepsilon\qquad(\text{convention }-\log0=+\infty).$$

**Provenance.** The constants $\delta=e^{1/8192}-1$, $a_*=\log(1/\delta)=9.0108523115\ldots$ and the normalization $X_N=\log\operatorname{Tr}R_{N,s}^{T_N}=\log(1+\sum_j e^{-s_NE_j})$ are from earlier working reports (`PRINCIPAL_BOX_ATTACK`, `W26_11_INDEPENDENT_E`) and report (an earlier working report); the candidate criterion $-N\log(\lambda_1(\beta_N)/\lambda_0(\beta_N))\ge a_*+\varepsilon$ is R5 of report §3 (`report.md`), with the $\beta$-dependent toy $Z_N=1+e^{-aNe^{-\beta}}$ of report/333. The 2-state Joukowski theorem is report `ZERO_FREE_GAP_LEMMA`. The finite-spectrum multiplicity threshold $\tau^*\ge\log(m/\delta)/\Delta$ is report. The v4 strong/weak-coupling facts (`Thm 57/C`, `Prop 107/113`, `Thm 10`, `Prop 108`) are `QUOTE` via `B_ALONG_TUNING` and `V4_CORE_AUDIT`; they are not re-proved here. Our new content is the exact deficit identity, the sharp fixed-$d$ threshold $a_*+\log(d-1)$ and its optimality, the explicit counterexample refuting fixed-$\varepsilon$ uniformly in state count with strictly positive stochastic matrices, the parity/complex edge cases, the analytic zero-free classification via $g=\log(\lambda_0/\lambda_1)$ with the independence family $T_{a,\kappa}$ and tuning phase diagram, and the quantitative Wilson fixed-box/moving-box evaluation.

**Constants verified (`checks.py` §0, `NUMERICAL` 70-digit `Decimal`):**

| quantity | value |
|---|---|
| $c=1/8192$ | $1.220703125\times10^{-4}$ |
| $\delta=e^c-1$ | $1.2207776338377107650\ldots\times10^{-4}$ |
| $a_*=\log(1/\delta)$ | $9.010852311502157306\ldots$ |
| $13\log2-a_*$ | $6.103577713\times10^{-5}>0$ |
| $a_*/\pi$ | $2.868243373693\ldots$ |
| $a_*/\log3$ | $8.202031239270\ldots$ |
| $\log(2/\delta)$ | $9.703999492062\ldots$ |
| $\log(7/\delta)$ | $10.956762460557\ldots$ |
| $\sqrt{a_*/2}$ | $2.122598915422\ldots$ |

---

## 2. Two-state analytic Perron-Frobenius classification (`PROVED`)

### 2.1 Complete classification on the real axis

**Theorem 1 (two-state exact criterion).** Let $T(x)=\begin{pmatrix}a&b\\c&d\end{pmatrix}$ be a $2\times2$ real entrywise nonnegative primitive matrix at a real point $x$ (all entries $\ge0$, some power entrywise $>0$), with eigenvalues $\lambda_0>|\lambda_1|$ (real, since the discriminant $(a-d)^2+4bc\ge0$), $\rho:=|\lambda_1|/\lambda_0\in[0,1)$. Then for every integer $N\ge1$:

1. If $\lambda_1\ge0$ (equivalently $\det T\ge0$):
   $$X_N=\log(1+\rho^N),\qquad B^\circ(x,N)\ \Longleftrightarrow\ -N\log\frac{\lambda_1(x)}{\lambda_0(x)}\ge a_*.$$
   At equality $-N\log(\lambda_1/\lambda_0)=a_*$ one has $\rho^N=\delta$ and $X_N=\log(1+\delta)=c$ exactly.
2. If $\lambda_1<0$ (equivalently $\det T<0$): for even $N$, $X_N=\log(1+\rho^N)$ and $B^\circ\Leftrightarrow -N\log(|\lambda_1|/\lambda_0)\ge a_*$; for odd $N$, $X_N=\log(1-\rho^N)<0<c$, so $B^\circ$ holds **automatically**, regardless of how close $\rho$ is to $1$. If $\lambda_1=0$, then $X_N=0<c$ for all $N\ge1$ (with $-\log0=+\infty$).
3. **Sharpness and infimum.** For every $\theta\in(0,1)$, there is a $2\times2$ primitive nonnegative family with $-N\log\rho=\theta a_*<a_*$ yet $B^\circ$ fails ($\rho=e^{-\theta a_*/N}\Rightarrow\rho^N=e^{-\theta a_*}>e^{-a_*}=\delta\Rightarrow X_N>c$). At $\theta=1$, equality holds. Hence
   $$\inf\{-N\log\rho:\ B^\circ\text{ holds}\}=\min\{-N\log\rho:\ B^\circ\text{ holds}\}=a_*.$$
   The "$a_*+\varepsilon$" condition is sufficient for every $\varepsilon>0$ (in case 1 and even $N$ in case 2), is **not necessary** (boundary families with $-N\log\rho=a_*$ satisfy $B^\circ$ and violate it), and no threshold larger than $a_*$ can be necessary; no threshold smaller than $a_*$ is sufficient.
4. **Canonical realization.** Every symmetric stochastic primitive two-state family is $T_g(\beta)$ of §4 with $g(x)=-\log\rho(x)>0$; in particular every positive real-analytic $\rho(\beta)\in(0,1)$ is realized.

**Proof.** For $2\times2$ diagonalizable matrices ($\lambda_0\ne\lambda_1$ because $\lambda_0>|\lambda_1|$), $\operatorname{Tr}T^N=\lambda_0^N+\lambda_1^N$ with algebraic multiplicity. Divide by $\lambda_0^N$: if $\lambda_1\ge0$, $1+\rho^N$; if $\lambda_1<0$, $1+(-\rho)^N$. Item 1 follows from $1+\rho^N\le e^c\Leftrightarrow\rho^N\le\delta=e^c-1\Leftrightarrow-N\log\rho\ge\log(1/\delta)=a_*$. Item 2 is immediate for even $N$ and $1-\rho^N\in(0,1)$ for odd $N$. Item 3 uses the realization $T_g$ with $g\equiv-N^{-1}\log\rho$ (or constant diagonal plus rank-one positive matrix in the stochastic symmetric class). $\square$

**Remark 1.1 (negative subleading example, `COUNTEREXAMPLE` for odd-$N$ necessity).** $T=\begin{pmatrix}1/10&1\\2&1/10\end{pmatrix}$ has $T^2=\begin{pmatrix}2.01&0.2\\0.4&2.01\end{pmatrix}$ entrywise positive (primitive), $\lambda_\pm=0.1\pm\sqrt2$, so $\lambda_1<0$ and $\rho=(\sqrt2-0.1)/(\sqrt2+0.1)=0.867918\ldots$. Exact Fraction powers: $X_1=\log(0.2/(0.1+\sqrt2))=-2.0243<0$ ($B^\circ$ holds trivially despite $d_{\rm edge}=0.142<a_*$); $X_2=\log(4.02/\lambda_0^2)=0.5615>c$ (fails); the first even $N$ with $B^\circ$ is $N=64$ ($X=1.155\times10^{-4}<c$, $d_{\rm edge}=9.066>a_*$). A claim of the form "$d_{\rm edge}\ge a_*$ is necessary at every single $N$" is therefore false for general nonnegative PF families with negative subleading eigenvalue; along all large $N$ the even subsequence restores the threshold.

**Remark 1.2 (complex spectra of 2×2 nonnegative matrices).** None exist: the discriminant is nonnegative for entrywise nonnegative $2\times2$ matrices. Thus Theorem 1 is exhaustive for the $2\times2$ real class. For complex-$\beta$ holomorphic families the trace is complex and the zero-free theory of §4 applies.

---

## 3. Multi-state classification, sharp $a_*+\log(d-1)$ threshold, and refutation of fixed-$\varepsilon$

### 3.1 Exact deficit identity (`PROVED`)

**Lemma 2 (deficit identity).** Let $1=r_0\ge r_1\ge r_2\ge\cdots\ge0$ be a finite positive spectrum (or an absolutely summable trace-class spectrum with $r_1>0$), and for $N\ge1$ put $R_N:=\sum_{j\ge2}(r_j/r_1)^N\in[0,\infty]$. Then with $d_{\rm edge}:=-N\log r_1$ and $d_B:=-\log\sum_{j\ge1}r_j^N$,
$$d_B=d_{\rm edge}-\log(1+R_N),\qquad B^\circ\ \Longleftrightarrow\ d_B\ge a_*\ \Longleftrightarrow\ d_{\rm edge}\ge a_*+\log(1+R_N).$$
Consequently:
- ($\Rightarrow$) $B^\circ\Rightarrow d_{\rm edge}\ge a_*$ (take $R_N\ge0$);
- ($\Leftarrow$) $d_{\rm edge}\ge a_*+\varepsilon$ implies $B^\circ$ iff $1+R_N\le e^\varepsilon$;
- for a $d$-state positive spectrum ($R_N\le d-2$), $d_{\rm edge}\ge a_*+\log(d-1)$ implies $B^\circ$; for $\sum_{j\ge1}|\rho_j|^N\le\delta$ the triangle inequality gives $B^\circ$ without positivity of individual eigenvalues.

**Proof.** $S_N:=\sum_{j\ge1}r_j^N=r_1^N(1+R_N)$, so $\log S_N=N\log r_1+\log(1+R_N)=-d_{\rm edge}+\log(1+R_N)$; negate. $B^\circ\Leftrightarrow\log(1+S_N)\le c\Leftrightarrow S_N\le e^c-1=\delta\Leftrightarrow-\log S_N\ge\log(1/\delta)=a_*$. $\square$

### 3.2 Sharp fixed-state-count threshold and its optimality (`PROVED`)

**Theorem 2 (optimal finite-$d$ edge threshold).** Fix an integer $d\ge2$ and let $\mathcal P_d$ be the class of $d\times d$ real symmetric stochastic (or more generally primitive nonnegative with nonnegative real spectrum) matrices with eigenvalues $1=\lambda_0>\lambda_1\ge\cdots\ge\lambda_{d-1}\ge0$. Let $\rho_1\in(0,1)$ be the edge and $E:=-N\log\rho_1\ge0$. Then
$$\sup_{T\in\mathcal P_d,\ -N\log\rho_1\ge E}X_N(T)\ \text{is}\ \log\big(1+(d-1)e^{-E}\big),$$
attained by every matrix in $\mathcal P_d$ with spectrum $(1,e^{-E/N},\ldots,e^{-E/N})$, in particular by $M_d(r)$ below. Equivalently,
$$\Big(\forall T\in\mathcal P_d:\ -N\log\rho_1\ge E\ \Rightarrow\ B^\circ(T,N)\Big)\ \Longleftrightarrow\ E\ge a_*+\log(d-1).$$
The bound is attained with equality at $E=a_*+\log(d-1)$ and $T=M_d(r):=rI_d+(1-r)\frac{J_d}{d}$, $r=e^{-E/N}$ (strictly positive, symmetric, stochastic, eigenvalues $1,r,\ldots,r$, $\operatorname{Tr}M_d(r)^N=1+(d-1)r^N$).

**Proof.** Since $0\le\rho_j\le\rho_1$ for all $j$, $S_N=\sum_{j=1}^{d-1}\rho_j^N\le(d-1)\rho_1^N=(d-1)e^{-E}$, so $X_N\le\log(1+(d-1)e^{-E})$; equality is attained when all $\rho_j=\rho_1$. Hence $X_N\le c$ for all such $T$ iff $(d-1)e^{-E}\le\delta=e^{-a_*}\Leftrightarrow E\ge a_*+\log(d-1)$. For $M_d(r)$: let $u=(1,\ldots,1)/\sqrt d$, $P=uu^T=J_d/d$; then $M_d(r)=r(I-P)+P$, so $M_d(r)^N=r^N(I-P)+P$, $\operatorname{Tr}=r^N(d-1)+1$; $r^N=e^{-E}$. At $E=a_*+\log(d-1)$, $S_N=(d-1)e^{-a_*-\log(d-1)}=e^{-a_*}=\delta$, $X_N=\log(1+\delta)=c$. $\square$

### 3.3 Refutation of the state-count-uniform "$a_*+\varepsilon$" criterion (`COUNTEREXAMPLE`)

**Corollary 3 (fixed-$\varepsilon$ refutation).** For every $\varepsilon>0$ there exists a finite integer $d$ and a strictly positive symmetric stochastic $d\times d$ matrix $T$ such that
$$-N\log\frac{\lambda_1}{\lambda_0}=a_*+\varepsilon\qquad\text{and}\qquad X_N=\log\big(1+(d-1)\delta e^{-\varepsilon}\big)>c.$$
Explicitly $d:=\lfloor e^\varepsilon\rfloor+2$ satisfies $d-1>e^\varepsilon$, so $(d-1)e^{-\varepsilon}>1$; take $T=M_d(r)$ with $r^N=e^{-(a_*+\varepsilon)}$. For $d=3$ this happens for every $0<\varepsilon<\log2=0.693147\ldots$; at $\varepsilon=\log2$ one has $X_N=c$ exactly; for $\varepsilon>\log2$ this particular $d=3$ family passes.
**Conclusion.** The criterion `$ -N\log(\lambda_1/\lambda_0)\ge a_*+\varepsilon $ with fixed $\varepsilon>0$` is **not** a valid sufficient criterion for $B^\circ$ uniformly over multi-state PF families. For fixed $d$, the correct sharp edge threshold is $a_*+\log(d-1)$ (or any $\varepsilon\ge\log(d-1)$); for arbitrary/unbounded $d$ (in particular infinite-dimensional transfer operators), no function of the single edge ratio $\rho_1$ alone can replace the exact tail-sum threshold $d_B\ge a_*$ of Lemma 2.

### 3.4 Complex and negative subleading spectra (`PROVED` / `COUNTEREXAMPLE`)

For a general real matrix with complex or negative subleading eigenvalues, $\operatorname{Tr}R^N=1+\sum_j\rho_j^N$ is real but the summands need not be nonnegative. Then:
- **sufficient (`PROVED`):** $\sum_{j\ge1}|\rho_j|^N\le\delta\Rightarrow B^\circ$ (triangle inequality); sharper exact condition for $d$-state modulus edge: $\sum_j|\rho_j|^N\le(d-1)\rho_1^N\le\delta$ is sufficient and sharp among modulus data.
- **not necessary at a single $N$ (`COUNTEREXAMPLE`):** (i) $P_{\rm mix}=\frac12P+\frac12\frac{J_3}{3}$ (strictly positive, primitive, stochastic; $P$ the $3$-cycle) has eigenvalues $1,\frac12\omega,\frac12\omega^2$; at $N=1$, $\operatorname{Tr}P_{\rm mix}=1-\frac12=\frac12$, $X_1=\log\frac12<0<c$, while $d_{\rm edge}=\log2=0.693<a_*$. At $N=3$, $\operatorname{Tr}=1+2(\frac12)^3=\frac54$, $X_3=\log\frac54=0.223>c$. (ii) The imprimitive permutation $P$ itself has eigenvalues $1,\omega,\omega^2$: $X_N=-\infty$ ($\operatorname{Tr}=0$) for $3\nmid N$ and $X_N=\log3>c$ for $3\mid N$, with zero modulus gap. (iii) Negative real eigenvalues: §2 Remark 1.1. Thus an iff statement for general spectra needs the phase-sensitive real sum $\log(1+\sum_j\rho_j^N)\le c$, not moduli; the positive-spectrum Wilson transfer operator avoids this issue (eigenvalues $\ge0$), while general non-Wilson analytic families need not.

**Link to prior no-go results.** report Theorem 4.1 (`PROVED`, abstract PSTS class) states no uniform-gap bound $\Delta$ implies $B^\circ$ when the state count is unbounded; our Theorem 2/Corollary 3 identifies the exact critical constant $a_*+\log(d-1)$ for each finite $d$ and gives the minimal strictly positive $3\times3$ counterexample for every $0<\varepsilon<\log2$. report (`PROVED` finite spectrum) records the bound $\tau^*\ge\log(m/\delta)/\Delta=(a_*+\log m)/\Delta$ when the lightest excited level has multiplicity $m$ and gap $\Delta$; this is the time-threshold form of Theorem 2 with $m=d-1$ and $\Delta$ the energy gap.

---

## 4. Analytic two-state families, zero-free strips, and the edge exponent

### 4.1 General 2×2 holomorphic families and the Joukowski criterion (`PROVED`; integrates report)

Let $\Omega\subset\mathbb C$ be connected open, $T:\Omega\to M_2(\mathbb C)$ holomorphic with $\det T$ not identically zero and with a strict-modulus anchor at some point (in particular a real PF primitive point). report `ZERO_FREE_GAP_LEMMA` Theorem C/Corollary C1 (which we have read and spot-checked; derivatives in `checks.py` §6) proves that the following dichotomy holds:
- $q(\beta):=(\operatorname{tr}T(\beta))^2/\det T(\beta)-2=\rho(\beta)+\rho(\beta)^{-1}$ omits $[-2,2]$ on $\Omega$;
- if a zero of $Z_N=\operatorname{Tr}T^N$ existed at some $\beta_0$, then since $q(\beta_0)=\rho+\rho^{-1}\in[-2,2]$ and $q$ is nonconstant holomorphic, $q(\Omega)$ contains a real interval in $[-2,2]$ and for **every sufficiently large $N$** there is $\beta_N\in\Omega$ with $\rho(\beta_N)^N=-1$, hence $Z_N(\beta_N)=0$;
- hence (zero-free on $\Omega$ for all large $N$) $\Leftrightarrow$ ($q(\Omega)\cap[-2,2]=\emptyset$) $\Leftrightarrow$ ($|\rho(\beta)|\ne1$ on $\Omega$) $\Leftrightarrow$ (holomorphic simple spectral branch with $|\rho|<1$ on $\Omega$ and uniform gap on compacts); and then $Z_N$ is zero-free on $\Omega$ for **all** $N\ge1$.

### 4.2 Symmetric stochastic canonical form $T_g$ (`PROVED`)

Consider the two-state symmetric stochastic family parametrized by a holomorphic function $g$ on a connected domain $\Omega$ containing a real interval $I$, with $g(x)>0$ on $I$:
$$T_g(\beta):=\frac12\begin{pmatrix}1+e^{-g(\beta)}&1-e^{-g(\beta)}\\1-e^{-g(\beta)}&1+e^{-g(\beta)}\end{pmatrix}.$$
For real $x\in I$, $0<e^{-g(x)}<1$ so $T_g(x)$ is entrywise strictly positive, symmetric, stochastic, with Perron eigenvalues $1$ and $\rho(x)=e^{-g(x)}\in(0,1)$. Its Joukowski function is $q=2\cosh g$; and
$$Z_N(\beta)=1+e^{-Ng(\beta)}.$$
Conversely every $2\times2$ symmetric stochastic primitive analytic family has this form with $g=-\log\rho$; every two-state PF family reduces to this for its trace data (normalization by $\lambda_0$).

**Theorem 4 (zero-free classification for $T_g$).** On connected $\Omega$ containing $I$:
$$Z_N\text{ is zero-free on }\Omega\text{ for all sufficiently large }N\ \Longleftrightarrow\ Z_N\text{ zero-free on }\Omega\text{ for all }N\ge1\ \Longleftrightarrow\ g(\Omega)\cap i\mathbb R=\varnothing\ \Longleftrightarrow\ \operatorname{Re}g>0\text{ on }\Omega.$$
Consequently, for a horizontal strip $S=\{\operatorname{Re}\beta\in(A,B),|\operatorname{Im}\beta|<W\}$, $Z_N$ is zero-free on $S$ for all large $N$ iff $\operatorname{Re}g>0$ on $S$; the maximal $W$ is determined by the zero set of $\operatorname{Re}g$ (the phase boundary of the gap exponent), not by its real-axis magnitude.

**Proof.** ($\Leftarrow$) If $g(\Omega)\cap i\mathbb R=\varnothing$ then $-Ng(\beta)\notin i\pi(2\mathbb Z+1)$, so $e^{-Ng(\beta)}\ne-1$ and $Z_N\ne0$ for every $N$. Since $g(x)>0$ on the real interval and $g(\Omega)$ is connected in $\mathbb C\setminus i\mathbb R=\{\operatorname{Re}>0\}\sqcup\{\operatorname{Re}<0\}$, $g(\Omega)\subset\{\operatorname{Re}>0\}$.
($\Rightarrow$) Suppose $g(\beta_0)=iy_0\in i\mathbb R$. For large $N$ pick an odd integer $k_N$ with $\theta_N:=\pi k_N/N\to y_0$ as $N\to\infty$ (e.g. $k_N$ nearest to $Ny_0/\pi$ among odd integers; distance $O(1/N)$). Set $t_N:=i\theta_N\to iy_0=g(\beta_0)$. Since $g$ is nonconstant, near $\beta_0$ it has the local form $g(\beta)-g(\beta_0)=c(\beta-\beta_0)^m(1+O(\beta-\beta_0))$ with $m\ge1$, $c\ne0$. For all large $N$, $t_N-g(\beta_0)=O(1/N)$ admits an $m$-th root $w_N=O(N^{-1/m})$ with $c\,w_N^m=t_N-g(\beta_0)$; the local normal form (Rouché/argument principle) gives $\beta_N\to\beta_0$ with $g(\beta_N)=t_N$. Then $Z_N(\beta_N)=1+e^{-N i\theta_N}=1+e^{-i\pi k_N}=0$. Thus zeros exist for every large $N$ and accumulate at every point of $g^{-1}(i\mathbb R)$. $\square$

**Remark 4.1 (exception at $g(\beta_0)=0$).** The proof covers $y_0=0$ ($\theta_N=\pi/N\to0$): zeros accumulate at every zero of $g$ for all large $N$; they are not zeros of $Z_N$ at $\beta_0$ itself for that $N$ unless $Ng(\beta_0)=i\pi k_N$, but accumulate nearby. For the toy $g=a e^{-\kappa\beta}$, $\operatorname{Re}g=ae^{-\kappa x}\cos(\kappa y)$, so the zero-free strip is $|y|<\pi/(2\kappa)$ with zeros on the boundary lines (see §4.3).

### 4.3 Zero-free strip width vs B°: the family $T_{a,\kappa}$ and tuning phase diagram

**Theorem 5 (independence of strip width and B°; `PROVED` for explicit entire family).** For every $a>0$, $\kappa>0$, set
$$g_{a,\kappa}(\beta):=a e^{-\kappa\beta},\qquad T_{a,\kappa}(\beta):=T_{g_{a,\kappa}}(\beta).$$
Then:
1. $T_{a,\kappa}$ is entire in $\beta$, symmetric stochastic, strictly positive for every real $\beta$; for real $x$, $\rho(x)=e^{-a e^{-\kappa x}}\in(0,1)$, and $Z_N(x)=1+e^{-aNe^{-\kappa x}}$.
2. The zeros of $Z_N$ are exactly
   $$\beta=\frac1\kappa\log\frac{aN}{(2m+1)\pi}\mp i\frac{\pi}{2\kappa},\qquad m=0,1,2,\ldots$$
   (plus repetitions at $\operatorname{Im}\beta=\pm(2j+1)\pi/(2\kappa)$, $j\ge1$); every zero is simple. The maximal uniform zero-free horizontal strip is $|\operatorname{Im}\beta|<\pi/(2\kappa)$, **independent of $a$ and $N$**, with zeros on both boundary lines for every $N$.
3. Along the log tuning $\beta_N:=\frac1\kappa\log N$,
   $$X_N(\beta_N)=\log\big(1+e^{-aNe^{-\kappa\beta_N}}\big)=\log(1+e^{-a})\quad\text{for every }N\ge1.$$
   Hence $B^\circ$ holds for all $N$ iff $a\ge a_*$ (equality $X_N=c$); fails for all $N$ iff $a<a_*$ (at $a=1$, $X_N=\log(1+e^{-1})=0.3132616875=2566.24/8192$ for every $N$).
4. **More generally, for tuning $\beta_N=c\log N$ ($c>0$):** $Ne^{-\kappa\beta_N}=N^{1-\kappa c}$ and
   $$X_N(\beta_N)=\log\big(1+\exp(-aN^{1-\kappa c})\big).$$
   Therefore:
   - $\kappa c<1$: $X_N\to0$, so $B^\circ$ and $C(\varepsilon)$ hold eventually for every $a,\varepsilon>0$;
   - $\kappa c>1$: $X_N\to\log2>c$, so $B^\circ$ and $C(\varepsilon)$ fail eventually for every $a,\varepsilon>0$;
   - $\kappa c=1$: $X_N=\log(1+e^{-a})$ is constant in $N$, and $B^\circ$ holds iff $a\ge a_*$ (exact threshold).
5. **Conclusion:** for every fixed strip width $W=\pi/(2\kappa)$ there are both $B^\circ$-satisfying ($a\ge a_*$) and $B^\circ$-failing ($a<a_*$) analytic PF families with identical strip width, identical PF positivity, and identical compact-substrip spectral gap structure. Hence **zero-free strip width alone cannot imply $B^\circ$**; the quantitative edge coefficient $N g(\beta_N)$ is an independent analytic invariant.

**Proof.** Zeros: $Z_N=0\Leftrightarrow e^{-aNe^{-\kappa\beta}}=-1\Leftrightarrow aNe^{-\kappa\beta}=i\pi(2m+1)$ for some $m\in\mathbb Z$. Writing $\beta=x+iy$, modulus gives $aNe^{-\kappa x}=\pi|2m+1|$, so $x=\frac1\kappa\log\frac{aN}{\pi|2m+1|}$, and argument gives $-\kappa y\equiv\pm\pi/2\pmod{2\pi}$, i.e. $y$ is an odd multiple of $\pi/(2\kappa)$; this yields the displayed zeros with $m\ge0$ and both signs. Inside $|\operatorname{Im}\beta|<\pi/(2\kappa)$ one has $\cos(\kappa y)>0$, hence $\operatorname{Re}g=ae^{-\kappa x}\cos(\kappa y)>0$ and $Z_N\ne0$ (Theorem 4). On the boundary lines $y=\pm\pi/(2\kappa)$ there are simple zeros at the displayed $x$ for every $m\ge0$, so the maximal uniform strip half-width is exactly $\pi/(2\kappa)$, independent of $a,N$. Item 3: at $\beta_N=\frac1\kappa\log N$, $e^{-\kappa\beta_N}=N^{-1}$, so $Ne^{-\kappa\beta_N}=1$ and $X_N=\log(1+e^{-a})$. Item 4: $e^{-\kappa c\log N}=N^{-\kappa c}$, so $Ne^{-\kappa\beta_N}=N^{1-\kappa c}$; the limits of $\log(1+e^{-aN^{1-\kappa c}})$ follow. $\square$

**Remark 5.1 (two-loop tuning correction; `PROVED` asymptotic algebra for the toy class).** The actual asymptotic-freedom tuning is not exactly one-loop: with $c_1=11/(3\pi^2)=0.3715110067\ldots$ and $\gamma_2=51/121=0.4214876\ldots$,
$$\ell(\beta)=\frac{\beta}{c_1}-\gamma_2\log\!\Big(1+\frac{\beta}{4}\Big)=\log N+C+o(1).$$
Along this tuning, $\beta_N=c_1\log N+c_1C+c_1\gamma_2\log(1+\beta_N/4)+o(1)$, so for $g\sim ae^{-\kappa\beta}$,
$$N g(\beta_N)=a e^{-\kappa c_1 C}N^{1-\kappa c_1}\Big(1+\frac{\beta_N}{4}\Big)^{-\kappa c_1\gamma_2}(1+o(1)).$$
Hence for $\kappa c_1<1$, $Ng\to\infty$ (success); for $\kappa c_1>1$, $Ng\to0$ (failure); at the critical rate $\kappa c_1=1$, $Ng\asymp(\log N)^{-\gamma_2}\to0$, so $B^\circ$ fails eventually for **every** $a>0$ (though extremely slowly: $(\log N)^{-51/121}$). This is a property of the toy exponential-gap class under two-loop tuning, not a claim about actual Wilson. The critical rate is $\kappa_*=1/c_1=3\pi^2/11=2.691710\ldots$.

**Corollary 5.2 (classification along log tuning for exponential gaps).** Let $g$ be holomorphic on a strip, positive on the real tail, with $g(x)\sim \ell e^{-\kappa x}$ ($\ell>0$) as $x\to+\infty$. Along $\beta_N=c\log N$, the criterion value $Ng(\beta_N)$ has limit $\infty$, $0$, or $\ell$ according as $\kappa c<1$, $>1$, or $=1$; $B^\circ$ eventually holds in the first case, fails in the second, and in the critical case eventually holds iff $\ell>a_*$, fails iff $\ell<a_*$ (with $\ell=a_*$ decided by subleading asymptotics; for pure $g=\ell e^{-\kappa\beta}$ it holds with constant equality $X_N=c$). This is the exact "edge-exponent" classification requested by R5 of report.

---

## 5. Evaluation along the actual 4D SU(2) Wilson tuning

### 5.1 Exact spectral translation (`QUOTE`/`PROVED` algebra)

For actual SU(2) Wilson theory on spatial torus $(2T)^3$ and time extent $T$ (`B_ALONG_TUNING`, `PRINCIPAL_BOX_ATTACK`, `W26_11_INDEPENDENT_E`), the transfer matrix $T_{(2T)^3}(\beta_W)$ is positive self-adjoint; put $R=T/\|T\|$ with eigenvalues $1=r_0\ge r_1\ge r_2\ge\cdots\ge0$ (`QUOTE` v4/Smith convention). Then exactly for every finite $T$,
$$Z(T)=\operatorname{Tr}T^T,\qquad X(T)=\log\operatorname{Tr}R^T=\log\Big(1+\sum_{j\ge1}r_j^T\Big)=\log\Big(1+\int e^{-TE}\,d\nu(E)\Big),$$
where $E_j:=-\log r_j\in[0,\infty)$ are the finite-volume (lattice-unit) excitation energies above the vacuum. Thus:
$$B^\circ(T;\beta_W)\ \Longleftrightarrow\ \sum_{j\ge1}r_j^T\le\delta\ \Longleftrightarrow\ \sum_{j\ge1}e^{-TE_j}\le\delta.$$
This is exactly Lemma 2 with $N=T$, $\rho_j=r_j$. Hence, writing $E_1:=-\log r_1$,
$$B^\circ\ \Longleftrightarrow\ T E_1\ \ge\ a_*+\log(1+R_T),\qquad R_T:=\sum_{j\ge2}e^{-T(E_j-E_1)}\ge0.$$
In particular:
- **Necessity (`PROVED` algebra):** $B^\circ\Rightarrow T E_1\ge a_*$, i.e. $-T\log(\lambda_1/\lambda_0)\ge a_*$ in the normalized convention. Equivalently, in pinned principal scaling $T_N=\lfloor Ns\rfloor$ with $a_N=1/N$, $E_j^{(N,s)}:=-N\log r_j$, $B^\circ$ implies $s E_1^{(N,s)}\ge a_*$ (equivalently $E_{0,1}^{(N,s)}\ge a_*/s$ and $E_{e,0}^{(N,s)}\ge a_*/s$ for all seven flux sectors; this matches `W26_11_INDEPENDENT_E` Theorem 3.1 and `PRINCIPAL_BOX_ATTACK` (1.16), `QUOTE`/re-derived).
- **Non-sufficiency of the edge criterion alone (`PROVED` abstract; actual-Wilson multiplicity `OPEN`):** the edge criterion $TE_1\ge a_*+\varepsilon$ controls only $R_T\le(\text{number of excited states within factor }e^{\varepsilon/T}\text{ of }r_1)$; by Corollary 3, any fixed $\varepsilon$ is insufficient once the state count is unbounded. For actual Wilson the transfer Hilbert space is infinite-dimensional and the number of low-lying spatial-momentum/parity/flux/multi-particle states grows with the box; no uniform bound on $1+R_T$ is known (`OPEN`). report Theorem 4.1/4.2 (`PROVED` abstract PSTS class) proves that gap-uniformity alone cannot imply $B^\circ$; Theorem 3.3 (`PROVED`) shows what replaces it: a gap $E_j\ge m$ plus subexponential density $\nu(m+u)\le Ae^{\gamma u}$, $\gamma<s$, giving $B^\circ$ when $A(1-\gamma/s)^{-1}e^{-(1-\gamma/s)sm}\le\delta$. Thus the correct sufficient input is "gap + density/tail", not the edge criterion alone.
- **Pinned-box quantifier (`QUOTE` v4 Thm 13(a)):** the moving-box `(B_tun)` ($\exists T_0\le Nt_0$) is equivalent, up to fixed rescaling of $t_0$ and integer rounding, to a pinned sequence $T_N=\lfloor Ns\rfloor$ with threshold $1/8192$ (`PRINCIPAL_BOX_ATTACK` §1; `B_ALONG_TUNING` §1); our criterion statements are formulated for both.

### 5.2 Strong-coupling range (`QUOTE` v4 + `PROVED` arithmetic)

From §3 of `B_ALONG_TUNING` (`QUOTE` v4): at fixed $T^*=1012$, for $0\le\beta_W\le1/3$, $X(1012;\beta_W)\le B(1/3)=3.3547058586\times10^{-5}<1/8192$ (v4 Thm 57/(C), `QUOTE`), and for $0\le\beta_W\le\beta_2=0.3626$, $B^\circ$/`(M°)` hold at the explicit fixed box $T_9=1{,}036{,}288$ (v4 Prop. 107/113). By the necessity in Lemma 2:
- at $T^*=1012$, $\beta_W\le1/3$: $\sum_j r_j^{1012}\le e^{3.3547058586\times10^{-5}}-1=3.354762\times10^{-5}$, so
  $$-1012\log r_1\ge\log\frac1{e^{3.3547058586\times10^{-5}}-1}=10.3025445974\ldots > a_*+1.291692,$$
  verified in `checks.py` §5. Thus the edge criterion holds with a positive $\varepsilon$ margin up to $1.2916$ at this fixed strong-coupling box;
- at $T_9$, $\beta_W\le0.3626$: $B^\circ$ holds, hence $-T_9\log r_1\ge a_*$ (no larger explicit margin recorded here).
Both are **fixed-box** bounds at strong coupling; along the actual weak-coupling tuning $\beta_W(N)\sim c_1\log N$ they cross $\beta_2$ at $N_{\rm exit}=2.65\ldots$ (`QUOTE` B_ALONG_TUNING §3), so they provide zero asymptotic input. In particular they do not evaluate the criterion at the tuned boxes.

### 5.3 Weak-coupling fixed boxes fail the criterion (`QUOTE` v4 Thm 10 + `PROVED` arithmetic)

For actual SU(2) Wilson at fixed box $T$, v4 Theorem 10 (`QUOTE` via `B_ALONG_TUNING` §5.3) gives, with $c=\beta_W/2\ge132$ and $\varepsilon(c)=12(\log c+5.42)/c$, if $T^4\varepsilon(c)<3$ then
$$0\le1-r_1\le\frac{32T^2\varepsilon(c)}{1-T^4\varepsilon(c)/3},\qquad X(T;\beta_W)\ge\log(1+r_1^T).$$
Writing $\Delta:=32T^2\varepsilon(c)/(1-T^4\varepsilon(c)/3)\in(0,1)$, we have $1-r_1\le\Delta$, hence
$$-T\log r_1\le\frac{T(1-r_1)}{r_1}\le\frac{T\Delta}{1-\Delta}.$$
Since $\varepsilon(c)\to0$ as $\beta_W\to\infty$, for every fixed $T$ the right side tends to $0$. Therefore **for every fixed box $T$, the proposed criterion $C(T,0)$ fails for all sufficiently large $\beta_W$** (quantitatively strengthening v4 Prop. 108, which says $X(T;\beta_W)\ge\log2$ eventually). Table from `checks.py` §5 (valid rows where $T^4\varepsilon(c)<3$):

| $\beta_W$ | $T$ | $\varepsilon(c)$ | $T^4\varepsilon$ | upper bound on $1-r_1$ | upper bound on $-T\log r_1$ |
|---:|---:|---:|---:|---:|---:|
| $10^6$ | 3 | $4.45\times10^{-4}$ | $3.60\times10^{-2}$ | $0.1297$ | $0.4472$ |
| $10^{10}$ | 3 | $6.66\times10^{-8}$ | $5.40\times10^{-6}$ | $1.918\times10^{-5}$ | $5.755\times10^{-5}$ |
| $10^{10}$ | 10 | $6.66\times10^{-8}$ | $6.66\times10^{-4}$ | $2.132\times10^{-4}$ | $2.132\times10^{-3}$ |
| $10^{20}$ | 3 | $1.219\times10^{-17}$ | $9.87\times10^{-16}$ | $3.510\times10^{-15}$ | $1.053\times10^{-14}$ |
| $10^{20}$ | 100 | $1.219\times10^{-17}$ | $1.22\times10^{-9}$ | $3.900\times10^{-12}$ | $3.900\times10^{-10}$ |
| $10^{20}$ | 2024 | $1.219\times10^{-17}$ | $2.05\times10^{-4}$ | $1.598\times10^{-9}$ | $3.234\times10^{-6}$ |
| $10^{20}$ | 10000 | $1.219\times10^{-17}$ | $0.1219$ | $4.065\times10^{-8}$ | $4.065\times10^{-4}$ |

All valid upper bounds are far below $a_*=9.01085$ (at $\beta_W=10^{20}$ the range of validity extends to $T\approx22274$). Thus any proof of the criterion along the tuning must let the box size $T_0\to\infty$ with $N$; no fixed box (including the star/fixed boxes $T^*$, $T_9$) can work asymptotically.

### 5.4 Moving/pinned boxes: perturbative failure, confining success, and the open crossover

Fix $s>0$, put $a_N=1/N$, spatial side $2Ns$ (physical $(2s)^3$), time $T_N=\lfloor Ns\rfloor$ (physical time $s$) with $\beta_N\to\infty$ along the asymptotic-freedom tuning (`PRINCIPAL_BOX_ATTACK` (1.1)-(1.3)). The criterion at this pinned box reads
$$C_{\rm tun}(s,\varepsilon):\quad s\,E_1^{(N,s)}\ge a_*+\varepsilon\ \text{eventually},\qquad E_1^{(N,s)}=-\log r_{1,\rm pins}\cdot N=-N\log r_1.$$
By §5.1, $B^\circ$ at the pinned box is equivalent to $sE_1^{(N,s)}\ge a_*+\log(1+R_N^{(s)})$ with $R_N^{(s)}=\sum_{j\ge2}e^{-s_N(E_j^{(N,s)}-E_1^{(N,s)})}$.

**(a) Weak-box/perturbative branch fails (`PROVED` reduced models + `QUOTE`).** On the weak box-coupling branch ($s\to0$, $\beta_{\rm eff}(s)\to\infty$) of `PRINCIPAL_BOX_ATTACK` §2.1:
- free transverse gluons have dimensionless energies $sE=\pi|n|$, so the lowest nonzero excitation has $sE_1=\pi=3.14159265\ldots<a_*$ (failure factor $a_*/\pi=2.868243$); full free trace $X_{\rm free}=6\sum_{n\in\mathbb Z^3\setminus0}-\log(1-e^{-\pi|n|})=2.9541078015\ldots>c$ (by $2.4200\times10^4$), verified to $5\times10^{-11}$ in `checks.py`; moreover $X_{\rm Maxwell}\ge12[-\log(1-e^{-\pi})]=0.5301053109\ldots>c$;
- the holonomy rotor has $sE_{\rm rot}=x(s)|m|^2$ with $x(s)=1/(4\beta_{\rm eff}(s))\to0$, so the edge criterion fails (lowest positive rotor mode $x\to0$), while $X_{\rm tor}=\log\frac{\theta_3(x)^3+1}{2}=\frac32\log\beta_{\rm eff}+3.1034\ldots\to+\infty$; rotor alone would cross $c$ only at $x^*=10.1095$ ($\beta_{\rm eff}=0.02473$), far outside the rotor EFT (`QUOTE` PRINCIPAL_BOX_ATTACK).
So both the criterion and $B^\circ$ fail on the weak-coupling branch; actual tuning cannot be decided there.

**(b) Gapped confining branch (`PROOF SKETCH WITH GAPS` for actual Wilson; exact reduced-model formulas).** If the principal spectral limit (P) holds at some $s>0$ and the continuum theory is gapped/confining (`PRINCIPAL_BOX_ATTACK` §2.2), the lowest zero-flux glueball has $sE_{\rm glueball}\simeq s\,m_g$ (momentum modes $\sqrt{(s m_g)^2+\pi^2|n|^2}$), and the seven nonzero-flux sectors have bottoms $s\Delta_e(s)\simeq \frac12 z^2|v_e|=2s^2\sigma|v_e|$, $|v_e|\in\{1,\sqrt2,\sqrt3\}$ with $z=2s\sqrt\sigma$. Thus the **edge** criterion requires at least
$$s\,m_g\ge a_*\quad\text{and}\quad 2s^2\sigma\ge a_*\ \Big(\Leftrightarrow s\sqrt\sigma\ge\sqrt{a_*/2}=2.1225989\ldots\Big).$$
The second threshold coincides with the exact 2D $Z_2$/SU(2) threshold $s\ge2.122599/\sqrt\kappa$ quoted in `PRINCIPAL_BOX_ATTACK` §6. But the **tail/multiplicity** deficit pushes the true threshold further:
- a free scalar gas on the same aspect box (all momenta $n\in\mathbb Z^3$ and all bosonic occupations) satisfies $\sum_{n\in\mathbb Z^3}-\log(1-e^{-\sqrt{(ms)^2+\pi^2|n|^2}})\le c$ first at
  $$ms=12.2374523\ldots\quad\text{vs}\quad a_*=9.0108523\ldots$$
  (excess $3.22660$, factor $1.3581$; `NUMERICAL` reproduction in `checks.py` §5 via momentum sum $|n_i|\le7$; `PRINCIPAL_BOX_ATTACK` quotes $12.237$); at $ms=a_*$ the sum is $2.043\times10^{-3}\approx16.73\,c$;
- a glueball-gas + flux estimate with $m_{0^{++}}/\sqrt\sigma=3.8$ needs $z_{\rm req}=6.44$ versus the naive one-state estimate $z_1=4.74$ (factor $1.358$, `QUOTE` PRINCIPAL_BOX_ATTACK §0.4/§4); including five $2^{++}$ states gives $z_{\rm req}=6.59$.

Thus even in the gapped-confining regime, the edge criterion $sE_1\ge a_*$ is necessary but quantitatively insufficient; the full threshold is the tail sum $\sum_j e^{-sE_j}\le\delta$ (Theorem 2/ Lemma 2). Conversely, `PROOF SKETCH WITH GAPS` (`PRINCIPAL_BOX_ATTACK` §2.2): if (P) plus a gapped confining continuum limit with density control exist, then choosing $s$ large enough makes $X_{\rm cont}(s)\le c$, hence `(B_tun)` holds and the criterion holds for all large $N$ (after an $\varepsilon$ adjusted to the tail; on the level of the exact criterion, $sE_1\ge a_*+\log(1+R_N)$).

**(c) Actual Wilson evaluation (`OPEN`).** Neither (a) nor (b) is a theorem about actual 4D SU(2) Wilson at the crossover: (a) is a reduced weak-coupling model (free gluons + holonomy rotor; identification with Wilson is `PROOF SKETCH WITH GAPS` outside the perturbative regime), and (b) assumes (P), a mass gap, and confinement. The exact statement to decide for actual Wilson is: does there exist $s>0$ such that eventually along the tuning
$$\sum_{j\ge1}r_j(\beta_N)^{T_N}\le\delta\iff s\,E_1^{(N,s)}\ge a_*+\log\big(1+R_N^{(s)}\big)?$$
This is exactly the pinned finite-volume one-box thermal-trace bound `(B_tun)`; it is **OPEN**. No counterexample for actual Wilson is known; no proof exists in the cited corpus. The edge criterion with fixed $\varepsilon$ is not a valid substitute for this exact statement (Corollary 3, report Thm 4.1); with $\varepsilon=0$ it is a necessary consequence, and with $\varepsilon$ above the tail deficit it is sufficient.

### 5.5 Verdict table for the proposed criterion

| Class / setting | Statement of $-N\log(\lambda_1/\lambda_0)\ge a_*+\varepsilon$ | Label |
|---|---|---|
| $2\times2$ primitive nonnegative, $\det\ge0$ (or self-adjoint positive), real $\beta$ | $\varepsilon=0$ is **equivalent** to $B^\circ$; equality at $a_*$ attains $X_N=c$; $\varepsilon>0$ sufficient, not necessary | `PROVED` |
| $2\times2$ primitive nonnegative, $\det<0$ (negative $\lambda_1$) | odd $N$: $B^\circ$ automatic ($X_N<0$); even $N$: threshold $a_*$ on $|\lambda_1|$; single-odd-$N$ necessity false | `PROVED` / `COUNTEREXAMPLE` |
| $d$-state positive spectrum, fixed $d$, only edge $\rho_1$ known | exact iff requires tail: $E_{\rm edge}\ge a_*+\log(1+R_N)$; optimal uniform threshold $a_*+\log(d-1)$ | `PROVED` |
| $d$-state positive spectrum, $d$ unbounded, fixed $\varepsilon>0$ | **refuted**: for $0<\varepsilon<\log2$, $M_3(r)$ satisfies criterion and fails $B^\circ$; for any $\varepsilon>0$, $d=\lfloor e^\varepsilon\rfloor+2$ gives counterexample | `COUNTEREXAMPLE` |
| general real/complex spectra, single $N$ | modulus criterion sufficient via $\sum|\rho_j|^N\le\delta$, not necessary ($P_{\rm mix}$ at $N=1$; cyclic $P$); signed sum required | `PROVED` / `COUNTEREXAMPLE` |
| analytic $2\times2$ zero-free strip + PF on any width | cannot imply $B^\circ$: $T_{a,\kappa}$ has fixed maximal strip $\pi/(2\kappa)$ independent of $a$, while $B^\circ\Leftrightarrow a\ge a_*$; tuning phase diagram exact | `PROVED` / `COUNTEREXAMPLE` (abstract family) |
| actual Wilson strong coupling (v4 star range) | holds with explicit margin $1.29169$ at $T^*=1012,\beta_W\le1/3$; holds at $T_9,\beta_W\le0.3626$ | `QUOTE` + `PROVED` arithmetic |
| actual Wilson weak coupling, any fixed box $T$ | **false** for all sufficiently large $\beta_W$: v4 Thm 10 gives $-T\log r_1\to0<a_*$ | `QUOTE` + `PROVED` arithmetic |
| actual Wilson tuned moving/pinned box | edge criterion necessary ($\varepsilon=0$); exact iff is tail-sum/`(B_tun)`; perturbative branch fails; confining picture succeeds for large $s$ with tail cost; actual Wilson | `OPEN` |

---

## 6. Reproducibility and checks

From `the working archive`:

```sh
python3 checks.py        # writes checks.log; exits 0 with TOTAL PASS=145 FAIL=0
```

`checks.py` is pure stdlib (`decimal`, `fractions`, `math`, `cmath`), deterministic, and reads no files. `checks.log` contains all PASS lines. Coverage:
- §0 constants: 70-digit `Decimal` check of $\delta$, $a_*$, $\log(1+\delta)=c$, $9<a_*<13\log2$, ratios;
- §1 two-state boundary/sides for $N=1,3,7,12,100$ to $10^{-60}$, and failure for $a_*-\{0.1,0.01,0.001\}$;
- §2 boundary $d=2,3,5,10,100$ at $a_*+\log(d-1)$; fixed-$\varepsilon$ counterexamples $d=3,\varepsilon\in\{0.01,0.1,0.3,0.5\}$ (all fail), passes at $\varepsilon=0.7,1.0$, exact equality at $\ln2$; unbounded-$d$ instances $\varepsilon=0.5,1,2$; exact Fraction deficit identity for three spectra;
- §3 exact Fraction matrix powers for the negative-$\lambda_1$ matrix ($T^2>0$, $X_1=-2.024<0$, $X_2=0.561>c$, first passing even $N=64$), cyclic permutation ($\operatorname{Tr}=0$ or $3$), strictly positive $P_{\rm mix}$ ($X_1=\log\frac12<c$ with $d_{\rm edge}=\log2<a_*$; $X_3=\log\frac54>c$), and $M_d(r)$ ($d=3,4,5$, symmetric positive stochastic, $\operatorname{Tr}M_d(r)^N=1+(d-1)r^N$);
- §4 toy $T_{a,\kappa}$: exact $Ng=a$ at tuning for $N=10,10^2,10^3,10^6$, $\kappa\in\{0.5,1,2,3\}$, $a=1,9.5,a_*$; exact boundary $X=c$; zero residuals $|Z_N|<10^{-11}$ at closed-form zeros; phase-boundary cases;
- §5 Wilson arithmetic: v4 strength margin, v4 Thm 10 table, Maxwell $T\omega_{\min}<T$ and $X_{\rm free}$, free scalar gas threshold $12.23745$ and $X_{\rm scalar}(a_*)=2.04\times10^{-3}>c$, rotor values;
- §6 Joukowski $q=2\cosh g$ and complex-$g=iy$ consistency.

Exact rational/Fraction checks are `PROVED` arithmetic; high-precision `Decimal` checks are `NUMERICAL` corroboration of exact analytic statements (all comparisons have margins far above rounding; boundary equalities hold to $10^{-60}$).

---

## 7. Integration, credit, and relation to external survey

- **Internal inputs (read-only):** `ZERO_FREE_GAP_LEMMA` (report; Joukowski 2×2 theorem and counterexamples); `B_ALONG_TUNING` (report; `(B_tun)`, v4 quote audit, obstructions); `PRINCIPAL_BOX_ATTACK` (report; exact pinned spectral form, free/rotor/glued formulas, thresholds `a_*/s`, `sqrt(a_*/2)`, scalar gas 12.237, glueball gas 6.44); `W26_11_INDEPENDENT_E` (spectral equivalence, gap+density theorem 3.3, multiplicity/PSTS no-go Thm 4.1/4.2); report/078/080/082/333 (zero-free strip, sharp Herglotz, β-dependent toy, errata); report (R5 target/card); report (flux-limited trace-threshold bound $\tau^*\ge\log(m/\delta)/\Delta$); report (Lean formalization boundary; analytic strip/Herglotz not formalized due to absent Mathlib build - our report is analytic text + stdlib checks, no Lean claim).
- **External survey (an earlier working report, snapshot 2026-12-23 04:20Z):** no new external result closes or bounds the 4D Wilson zero-free→gap/`B°` route. Verified external items relevant only as context/credit: Clay Mathematics Institute Yang-Mills page (still Unsolved); KITP 3rd/4th statements (Nov 9/25, 2026; no endorsement, no gap); an external public claim October package `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0; existence from lattice, no unique infinite-volume limit and no mass gap); Alpöge-Sussman `ethanwsussman/Yang--Mills-LLM-experiment` (no licence, cite only; SU(2), subsequential, one observable, no gap); Shoal `shoal/yang-mills-mass-gap` issues #8/#11 (verification/statement fidelity, not a proof; "never say half solved"); rStation AI preprints #2/#4/#10/#11/#20 (<https://rstation.ai/problems/yang_mills/papers>, AI-generated, unrefereed, no explicit licence; strong-coupling fixed-spacing `β_W<9/56` LSI/purity claims only, not weak-coupling input); Francescato Hexagon `2612.00919v3`/`2612.03348v2` (CC-BY-4.0; 3D SU(2)); Goldstein-Guevara `marikgoldstein/qed3-mass-gap` (Apache-2.0; 3D abelian Higgs), `balaban-lean` (Apache-2.0); Smith Zenodo 24094979; One Cube `2610.00341v7`; v4 six-author Preprints `202611.1282.v4`; da Silva Jr Zenodo 25508176 (MIT); Rémondière Zenodo 24287758; Maloney Zenodo 24628312; George Zenodo 23227070; Yi Yu Zenodo 25530047 (no licence; finite-β SU(3) plaquette bounds); arhancanli/yang-mills-mass-gap (no licence, WIP conditional reduction, no mass gap); bharathsrivats `fisher-lorentz-formalization` (Apache-2.0; strong-coupling area law); `hairer/humanise-yang-mills` (CC-BY-4.0) and Armstrong `yang-mills-informalization` (Apache-2.0). None is used as a theorem for actual Wilson `B°`, `E`, `(H2)`, or the gap; no external claim is overridden or promoted.
- **What is genuinely new here relative to prior reports:** (i) exact deficit identity $d_B=d_{\rm edge}-\log(1+R_N)$ and the $\log(d-1)$ sharp fixed-state threshold with proof of optimality; (ii) explicit strictly positive stochastic $3\times3$ (and arbitrary-$d$) counterexample refuting fixed-$\varepsilon$ $a_*+\varepsilon$ for every $\varepsilon>0$; (iii) exhaustive parity/complex edge classification; (iv) analytic zero-free classification via $g$ and the strip-width independence theorem $T_{a,\kappa}$ with full tuning phase diagram including critical rate and two-loop correction; (v) quantitative fixed-box failure table from v4 Thm 10 and strong-coupling margin computation; (vi) free-scalar-gas tail threshold $12.23745$ vs $a_*=9.01085$ as an explicit quantitative witness that the edge criterion undercounts the true threshold by $\log(1+R_N)$.
- **No overclaim:** all finite-matrix/toy statements are abstract/model-level; quotes from v4 (`Thm 10`, `Thm 57/C`, `Prop 107/113`, `Prop 108`) are `QUOTE`/`PROVED-CONDITIONAL` on the v4/Smith trust base and were not independently re-derived analytically here. Actual 4D SU(2) Wilson `B°` along tuning, `E`, `(H2)`, `(P)`, and the mass gap remain `OPEN`.

---

## 8. Status ledger and OPEN blockers

| Item | Status | Where |
|---|---|---|
| Constants $\delta=e^{1/8192}-1$, $a_*=\log(1/\delta)=9.0108523115\ldots$; $a_*<13\log2$ | `PROVED` algebra; `NUMERICAL` values | §0, §1; `checks.log` §0 |
| Deficit identity $d_B=d_{\rm edge}-\log(1+R_N)$; exact iff $d_{\rm edge}\ge a_*+\log(1+R_N)$ | `PROVED` | §3.1 Lemma 2 |
| 2×2 PF classification ($\det\ge0$ exact iff; $\det<0$ parity; sharp inf/min $a_*$) | `PROVED` | §2 Theorem 1 |
| Fixed-$d$ optimal edge threshold $a_*+\log(d-1)$ and $M_d(r)$ sharpness | `PROVED` | §3.2 Theorem 2 |
| Refutation of fixed-$\varepsilon>0$ state-count-uniform criterion (explicit positive stochastic $M_d$) | `COUNTEREXAMPLE` | §3.3 Corollary 3 |
| Complex/negative spectrum counterexamples ($P_{\rm mix}$, $P$, negative-$\lambda_1$ 2×2) | `PROVED` / `COUNTEREXAMPLE` | §2 Remark 1.1, §3.4 |
| Analytic 2×2 zero-free classification $Z_N$ zero-free all large $N\Leftrightarrow g(\Omega)\cap i\mathbb R=\emptyset$ ($\Leftrightarrow\operatorname{Re}g>0$) | `PROVED` | §4.2 Theorem 4 |
| Strip-width independence family $T_{a,\kappa}$: width $\pi/(2\kappa)$ independent of $a$; $B^\circ\Leftrightarrow a\ge a_*$; tuning phase diagram; two-loop remark | `PROVED` | §4.3 Theorem 5, Remark 5.1 |
| Pinned Wilson spectral translation; edge criterion necessary; exact tail-sum criterion | `PROVED` algebra / `QUOTE` | §5.1 |
| Wilson strong-coupling margin $10.30254>a_*+1.29169$ at $T^*=1012,\beta_W\le1/3$ | `QUOTE` + `PROVED` arithmetic | §5.2 |
| Wilson weak-coupling fixed-box failure: $-T\log r_1\to0$ via v4 Thm 10; table | `QUOTE` + `PROVED` arithmetic | §5.3 |
| Free Maxwell/gluon, rotor, free-scalar-gas ($12.23745$), glueball-gas thresholds | `PROVED` reduced-model formulas / `NUMERICAL` | §5.4 |
| Actual 4D SU(2) Wilson $B^\circ$/criterion at the tuned moving/pinned box | `OPEN` | §5.4-5.5 |
| Actual-Wilson uniform tail bound $1+R_N^{(s)}\le e^\varepsilon$ (or gap + subexponential density, report Thm 3.3) | `OPEN` | §5.1 |
| `d\ge3` Joukowski converse under only real PF anchor (no distinct-moduli hypothesis) | `OPEN` (report) | `ZERO_FREE_GAP_LEMMA` §4 |
| Lean formalization of analytic strip/Herglotz/classification lemmas | `OPEN` (Mathlib build absent; report) | report; this report stdlib-only |

**Explicit blockers (no fabrication):** the only obstruction to turning this classification into an actual Wilson proof is the nonperturbative input in §5.4(c): a finite-volume gap with tail/multiplicity control at one fixed physical box $s>0$ along the tuning (equivalently `(B_tun)` or gap + subexponential density). None of the cited rigorous strong-coupling, free, rotor, or zero-free-strip results reaches that regime; no counterexample for actual SU(2) Wilson is known. All actual-Wilson claims remain `OPEN`; the Clay problem remains unsolved.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
