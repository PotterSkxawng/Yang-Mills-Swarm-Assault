# Principal-box tightness red-team: minimal finite-sampling collisions, propagation boundary, floor compatibility, and sector-label assumption breaks

**Campaign C03 (principal-box limit), adversarial/red-team role · 2026-12-23**

**Deliverables:** this report; `checks.py` (pure Python 3 stdlib, deterministic, reads no files) with log output (**81 PASS / 0 FAIL**).
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`; inherited external/prior claims are `QUOTE`/`CLAIMED`. Every `PROVED` item below is finite algebra, abstract positive-transfer spectral theory, or a finite-group lattice identity; **none is an actual 4D SU(2) Wilson theorem.**

---

## 0. Verdict at a glance

1. **Actual 4D SU(2) Wilson principal-tuned `(CTL)_s`, `(P)`, `(FV-LIM)`, `(RG-LIM)_s`, `(B_tun)`, Smith `E` and Clay remain `OPEN`.** No actual-Wilson counterexample and no resolution-level or mass-gap claim is made here. The results below are exact structural sharpenings, finite-model counters, and adjudications for Campaign C03.

2. **Theorem 1 (minimal finite-sampling collisions; `PROVED`, exact certificates).** For each $M=1,\dots,5$ there exist two distinct positive rational spectra of **exactly $M+1$ levels** with identical traces at $t=1,\dots,M$ and different trace at $t=M+1$:
   - $M=1$: $\{1,4\}/5$ vs $\{2,3\}/5$;
   - $M=2$: $\{1,5,6\}/8$ vs $\{2,3,7\}/8$;
   - $M=3$: $\{1,5,8,12\}/13$ vs $\{2,3,10,11\}/13$ (classic PTE(4,3));
   - $M=4$ (**new**): $\{1,5,9,17,18\}/20$ vs $\{2,3,11,15,19\}/20$;
   - $M=5$ (**new**): $\{1,6,7,17,18,23\}/24$ vs $\{2,3,11,13,21,22\}/24$.

   The lower bound $M+1$ is exact: $M$ integer moments determine every spectrum with at most $M$ levels by Newton's identities/Vandermonde. Hence for $M=1,\dots,5$ the minimal collision size is $M+1$. Consequence: rank-$K$ Newton tightness is sharp with $K-1$ samples failing for every $K=2,3,4,5,6$ (the prior tightness report established this only at $K=4$), and the prior Thue-Morse barrier sizes $16,32$ at $M=4,5$ are not minimal ($5,6$ suffice).

3. **Theorem 2 (propagation boundary and `(P)+(B_tun)` does not imply `(CTL)_s`; `PROVED`/`COUNTEREXAMPLE` in abstract positive trace-class spectra).** Work in the ordered-level sense of `(P)` (every fixed ordered level converges finitely; UV multiplicity not controlled).
   - **(a) Open convergence set with boundedness at the endpoint:** with $E_{N,j}=10+j$ for $j\le N$, a cloud of multiplicity $M_N=2^{N+10}$ (even $N$) or $2^{N+9}$ (odd $N$) at $E=N+11$, and tail $E=N+12+k$, `(P)` holds with limit levels $E_j=10+j$; $L_N(t)$ converges for every $t>\ln 2$ to $e^{-10t}/(e^t-1)$, is uniformly bounded at $t_0=\ln 2$ by $2^{-10}+1/2$, but has two distinct limit points $2^{-10}+1/2$ and $2^{-10}+1/4$ at $t_0$ and diverges for $t<\ln 2$. Thus the convergence set is $(\ln 2,\infty)$, not closed: `(U)` at $t_0$ plus `(P)` gives `(CTL)` only for $t>t_0$; the endpoint convergence assumption in the prior tightness-escape report Cor. 3.2 is sharp.
   - **(b) `(P)` + `(B_tun)` at $s=1$ + convergence on $[1/2,\infty)$ yet `(CTL)_s` fails:** take $\Delta=10$, $E_{N,j}=10+j$ for $j\le N$, cloud multiplicity $M_N=\lfloor e^{N/2}\rfloor$ at $E=N+11$, tail $E=N+12+k$. Then `(P)` holds; $L_N(1)\le 3.62\times 10^{-5}<c=1/8192$, so $X_N(1)<c$ (`(B_tun)` holds); $T_e=[1/2,\infty)$; but $L_N(1/4)\ge(e^{N/2}-1)e^{-(N+11)/4}\to\infty$ (already $>4.6\times 10^9$ at $N=100$). So no fixed-time trace bound (`(B_tun)` or any finite set of times) can upgrade ordered spectral convergence to `(CTL)_s`.

4. **Theorem 3 (erratum to the prior block-spin/escape classification report §2.2 item 4; `ADJUDICATION`/`COUNTEREXAMPLE`).** The boxed display `(P)(s) ⇔ (CTL)_s ∧ lim_{t↓0}L_{e,∞}(t)=∞` is valid only under the standing `(CTL)_s` assumption of that subsection; read unconditionally it is false, as Theorem 2(b) (and the prior independence note and tightness-escape report) shows. The corrected display is
   \[
   (P)(s)\wedge(CTL)_s \iff (CTL)_s\wedge(k_e=\infty\ \forall e)\iff (FV\text{-}LIM)_s,
   \]
   where $k_e$ is the number of finite atoms in the limit sector measure. The prior tightness-escape report Thm. 3.1, Cor. 3.2 and the prior dense-time note's criterion were re-audited and stand (the latter gets a short Hölder/log-convexity proof below).

5. **Theorem 4 (principal-floor compatibility; `PROVED`, exact arithmetic).** For $N=Lm$ with $T_N=\lfloor Ns\rfloor$, the exact block-spin step $T_N=L\,T_{N/L}$ holds iff $\{ms\}<1/L$. Among $L$-multiples this has conditional density $1$ for $s\in\mathbb Z$, $1/L$ for irrational $s$ (Weyl), and $\lceil q/L\rceil/q$ for $s=p/q$ reduced; overall density among all $N$ is $1/L$, $1/L^2$, and $\lceil q/L\rceil/(Lq)$ respectively. Failure example: $L=3,m=2,s=7/10$ gives $T_6=4\ne 3T_2=3$. Thus `(RG-LIM)` along $L^K N_0$ captures full `(CTL)_s` only on the compatible subsequence (e.g. $sN_0\in\mathbb Z$); generic principal floors are incompatible with density $1-1/L^2$.

6. **Theorem 5 (assumption break for all-$L$ sector equivariance; `COUNTEREXAMPLE` + exact enumeration).** Straight-path aligned blocking preserves the spatial holonomy/sector label for every $L\ge2$ and every compact centre; our enumeration extends this to non-prime/composite centre orders $Z_4$ ($L=2,4$; all $256$ and $65\,536$ spatial-cycle configurations) and $Z_6$ ($L=2$; $1\,296$ configurations), where the naive $k\mapsto Lk$ rule fails ($k=1\mapsto2\ne1$ for $Z_4,L=2$). However, a **non-straight** gauge-covariant block map-adding a function of the fine holonomy to each coarse link-need not preserve sectors: in 2D $Z_5$ with $L=2,S=2$, $h_y\mapsto h_y+W$ sends holonomy $W\mapsto(S+1)W=3W$, hence $k=1\mapsto3$ (verified on all $625$ configurations). So the straight-path qualification in the prior tightness-escape report Prop. 2.1 is essential.

---

## 1. Minimal finite-sampling collisions (`PROVED`; `checks.py` §A)

Write the trace of a finite spectrum as $L(t)=\sum_{j=1}^K\lambda_j^t$ with $\lambda_j=e^{-E_j}\in(0,1]$. At integer $t=m$, $L(m)=p_m:=\sum_j\lambda_j^m$.

**Theorem 1.1 (explicit $M+1$-level collisions).** The pairs in §0(2) are distinct multisets in $(0,1)$ of size $M+1$ and satisfy $p_1=\cdots=p_M$ and $p_{M+1}^A\ne p_{M+1}^B$ for $M=1,\dots,5$. Exact differences at the first differing moment:
\[
\begin{array}{c|c|c}
M&\text{size}&\Delta p_{M+1}=p^A_{M+1}-p^B_{M+1}\\ \hline
1&2&4/25\\
2&3&-9/128\\
3&4&720/28561\\
4&5&-63/8000\\
5&6&175/55296
\end{array}
\]
All are verified in `checks.py` §A with `Fraction` arithmetic. The $M=4,5$ pairs come from integer ideal Prouhet-Tarry-Escott relations $\{1,5,9,17,18\}\sim\{2,3,11,15,19\}$ for powers $1,\dots,4$ and $\{1,6,7,17,18,23\}\sim\{2,3,11,13,21,22\}$ for powers $1,\dots,5$, scaled by $1/20$ and $1/24$. They were located by deterministic exhaustive search and are certified here directly.

**Theorem 1.2 (minimality and rank-$K$ sharpness).** Two distinct multisets of size $K\le M$ cannot agree at $p_1,\dots,p_M$: the first $K$ power sums determine $e_1,\dots,e_K$ by Newton's identities $k e_k=\sum_{i=1}^k(-1)^{i-1}e_{k-i}p_i$, hence determine the characteristic polynomial and the multiset. Therefore the minimal collision size for $M$ integer traces is exactly $M+1$ for $1\le M\le5$, with general lower bound $M+1$ and the prior tightness report's Thue-Morse upper bound $2^M$. In particular the prior rank-$K$ Newton tightness theorem is sharp at $K=2,3,4,5,6$: $K$ integer traces suffice, and $K-1$ traces fail on two distinct $K$-level spectra.

**Consumer consequence.** Any proposed finite-sample proof of `(CTL)_s` must either prove a uniform bound on the number of excited levels (known false/unbounded at weak coupling; report) or use genuinely all-$t$/analytic data. The five pairs above are exact regression certificates for any adaptive truncation or finite-moment solver.

---

## 2. Tightness/propagation boundary and `(B_tun)+(P)` counterexample (`checks.py` §B)

Let $\mu_N=\sum_j\delta_{E_{N,j}}$, $L_N(t)=\int e^{-tE}d\mu_N$, `(U)`: $\forall a>0\ \sup_N L_N(a)<\infty$; `(V)`: vague convergence; `(CTL)`: $\forall t>0$ convergence of $L_N(t)$; `(P)`: ordered levels converge finitely in $[0,\infty)$ for every fixed $j$ (without UV trace control). Recall the prior tightness-escape report Thm. 3.1: `(CTL) ⇔ (U) ∧ (V)`; the prior block-spin/escape classification report C4 already showed `(P)` does not imply `(CTL)` when the UV cloud diverges at all $t>0$.

### 2.1 Theorem 2(a): endpoint oscillation (`PROVED`/`COUNTEREXAMPLE`)

Fix $\Delta=10$. Define for each $N\ge1$ the finite-multiplicity spectrum
\[
E_{N,j}=\begin{cases}
10+j, & 1\le j\le N,\\
N+11, & N<j\le N+M_N,\\
N+12+(j-N-M_N-1), & j>N+M_N,
\end{cases}
\qquad
M_N=\begin{cases}2^{N+10},&N\ \text{even},\\2^{N+9},&N\ \text{odd}.\end{cases}
\]
For fixed $j$ and $N\ge j$, $E_{N,j}=10+j$, so `(P)` holds with limit levels $E_j=10+j$; all levels remain nonnegative and finite for each $N$. At $t_0=\ln 2$:
- the local part tends to $\sum_{j\ge1}2^{-(10+j)}=2^{-10}$;
- the cloud contributes exactly $M_N2^{-(N+11)}=1/2$ for even $N$ and $1/4$ for odd $N$;
- the tail contributes $O(2^{-N})\to0$.
Hence $L_N(t_0)$ is bounded ($\sup_N L_N(t_0)\le 2^{-10}+1/2$) but has two limit points $2^{-10}+1/2$ and $2^{-10}+1/4$, so fails `(CTL)` at $t_0$.
For $t>\ln2$, the cloud contribution is $M_Ne^{-t(N+11)}=O(e^{-(t-\ln2)N})\to0$, while the local sum converges to $\sum_{j\ge1}e^{-t(10+j)}=e^{-10t}/(e^t-1)$, so $L_N(t)$ converges; for $t<\ln2$ the cloud grows as $e^{(\ln2-t)N}\to\infty$. Thus $T_e=\{t>0:L_N(t)\text{ converges}\}=(\ln2,\infty)$ is open, and the bound `(U)` at $t_0$ plus `(P)` gives convergence only above $t_0$, not at $t_0$. This confirms the sharpness of the "if $L_N(a)$ converges separately" and accumulation-point $t_*>a$ hypotheses in the prior tightness-escape report Cor. 3.2 and rules out a closed-interval strengthening.

### 2.2 Theorem 2(b): `(P)+(B_tun)` does not imply `(CTL)_s` (`COUNTEREXAMPLE`)

In the same setup take
\[
E_{N,j}=10+j\ (1\le j\le N),\qquad E_{N,j}=N+11\ (N<j\le N+M_N),\qquad E_{N,j}=N+12+(j-N-M_N-1)\ (j>N+M_N),
\]
with $M_N=\lfloor e^{N/2}\rfloor$. Again `(P)` holds with limit spectrum $E_j=10+j$. For $t=1$:
\[
L_N(1)\le \sum_{j\ge1}e^{-(10+j)} + M_Ne^{-(N+11)} + e^{-(N+12)}/(1-e^{-1})
\le 3.62\times10^{-5}<c=1/8192
\]
for all $N\ge1$ (`checks.py` B.1-B.3); hence $X_N(1)=\log(1+L_N(1))<c$, so `(B_tun)` holds at $s=1$ (indeed with wide margin). At $t=1/2$ the cloud contribution converges to $e^{-11/2}$ and the local part to $(e^{1/2}-1)^{-1}e^{-5}$, so $L_N(1/2)$ converges; for every $t>1/2$ the cloud decays as $e^{-(t-1/2)N}\to0$. Hence $T_e=[1/2,\infty)$. But at $t=1/4$,
\[
L_N(1/4)\ge M_Ne^{-(N+11)/4}\ge (e^{N/2}-1)e^{-(N+11)/4}=e^{N/4-11/4}-e^{-(N+11)/4}\to\infty,
\]
with value $>4.6\times10^9$ at $N=100$ (`checks.py` B.4). Thus `(CTL)_{s=1}` fails even though `(P)`, `(B_tun)` at $s=1$, and convergence at every $t\ge1/2$ all hold. The missing small-$t$ UV bound `(U)` at arbitrarily small $a$ is logically independent of every fixed-time threshold such as $c=1/8192$.

**Erratum (Theorem 3).** The prior block-spin/escape classification report §2.2 item 4 writes the boxed equivalence `(P)(s) ⇔ (CTL)_s ∧ lim_{t↓0}L_{e,∞}(t)=∞ ∀e`. The proof there begins "the forward direction is the extended-real convergence theorem", which assumes `(CTL)_s`; without that standing assumption the display is false by Theorem 2(b) (and the prior independence report's `(P) ⇏ (CTL)_s` counterexample, and the prior tightness-escape report Thm. 3.1(c)). Corrected statement: under `(CTL)_s`, `(P)(s) ⇔ k_e=∞ ∀e ⇔ (FV-LIM)_s`; unconditionally `(P)(s) ∧ (CTL)_s ⇔ (CTL)_s ∧ (k_e=∞ ∀e)`. (Minor notation slip in that report's §2.3 item 2: limits $E_{e,j}\in[0,\infty]$ are extended reals, not $[0,\infty)$.)

---

## 3. Audit of dense-time criterion and tightness lemma (`PROVED`)

**Dense-time lemma (prior dense-time note; independent proof via Hölder).** Let $L_N(t)=\int e^{-tE}d\mu_N$ be Laplace transforms of positive locally finite measures on $[0,\infty)$, finite for all $t>0$. If $L_N(t)$ converges to a finite limit for every $t$ in a dense subset $D\subset(0,\infty)$, then it converges for every $t>0$.
*Proof.* Each $L_N$ is positive, decreasing and log-convex: by Hölder, for $t_1<t_0<t_2$ and $\theta=(t_2-t_0)/(t_2-t_1)$,
$L_N(t_0)=\int(e^{-t_1E})^\theta(e^{-t_2E})^{1-\theta}d\mu_N\le L_N(t_1)^\theta L_N(t_2)^{1-\theta}$.
On $D$ the limit $L$ is finite; $\log L$ is convex on the dense set $D$, hence extends (standard convexity extension) to a continuous convex function on $(0,\infty)$; call the extension $L$. For $t_1<t_0<t_2$ in $D$, $\limsup_NL_N(t_0)\le L(t_1)^\theta L(t_2)^{1-\theta}\to L(t_0)$ as $t_1,t_2\to t_0$. For the lower bound, choose $t_2\in D$ with $t_2\downarrow t_0$; monotonicity gives $L_N(t_0)\ge L_N(t_2)\to L(t_2)\to L(t_0)$. Hence $L_N(t_0)\to L(t_0)$. $\square$

This confirms that rational/dense time testing is legitimate for positive spectra; the acute failure in Theorem 2 is not density of times but absence of uniform bounds below the convergence interval. The prior tightness-escape report Thm. 3.1(a,b) (`(CTL) ⇔ (U) ∧ (V)`) was also checked line by line: `(U)` at $t/2$ yields the uniform tail bound $\int_{E>R}e^{-tE}d\mu_N\le e^{-(t/2)R}\sup_NL_N(t/2)$; Helly plus Laplace uniqueness then gives `(V)`, and the same tail bound makes `(V)+(U)⇒(CTL)`.

---

## 4. Principal-floor compatibility of exact block-spin steps (`PROVED`; `checks.py` §C)

The exact sector identity `E_{e,j}^{(N/L,s)}(\mathcal B_L A)=E_{e,j}^{(N,s)}(A)` requires the spatial lattice side `T_N=⌊Ns⌋` to satisfy `T_N=L T_{N/L}` (the prior floor-compatibility note recorded a single failure; here is the exact criterion and density).

**Proposition 4.1.** Let $N=Lm$ with $L,m\in\mathbb Z_{\ge1}$ and $s>0$. Then
\[
\lfloor Lms\rfloor=L\lfloor ms\rfloor \iff \{ms\}<\frac1L.
\]
*Proof.* Write $ms=q+u$ with $q\in\mathbb Z_{\ge0}$, $u\in[0,1)$. Then $\lfloor Lms\rfloor=Lq+\lfloor Lu\rfloor$, so equality iff $\lfloor Lu\rfloor=0$ iff $u<1/L$. $\square$

**Density.** Among $L$-multiples $N=Lm$, the compatible proportion is:
- $1$ if $s\in\mathbb Z$ (always $u=0$);
- $1/L$ if $s$ is irrational ({ms} equidistributed mod 1 by Weyl);
- $\lceil q/L\rceil/q$ if $s=p/q$ in lowest terms ({mp/q} cycles uniformly over $j/q$, $j=0,\dots,q-1$; $j/q<1/L$ has $\lceil q/L\rceil$ solutions).

Since $L$-multiples have density $1/L$ among all $N$, the overall densities are $1/L$, $1/L^2$, and $\lceil q/L\rceil/(Lq)$ respectively. Exact checks (`checks.py` C.1-C.6) verify the criterion for several rational $s$ and the density formulas. Example failure: $L=3,m=2,s=7/10$ gives $T_6=\lfloor4.2\rfloor=4$ while $3T_2=3\lfloor1.4\rfloor=3$, so the coarse torus at $N'=2$ has side $T_2=1$ and its 3-block partition would have side $3\ne4$; the exact step identity does not hold at $N=6$.

**Consequence for `(CTL)_s ⇔ (RG-LIM)_s`.** Along a sequence $N_K=L^K N_0$ with $sN_0\in\mathbb Z$ (or any $N_0$ for which every step is compatible) all steps are exact and the equivalence is valid for all $L\ge2$. For generic $s$ (irrational) only a density-$1/L^2$ subset of all $N$ admits the exact single-step comparison at that $L$; proving full `(CTL)_s` therefore needs either a compatible cofinal sequence covering a full set of boxes plus an independent smoothness/floor-smoothing argument for incompatible $N$, or a modified coarse lattice carrying the residual $T_N-LT_{N/L}\in\{0,\dots,L-1\}$ slices. No such incompatible-$N$ control is presently written for 4D Wilson (`OPEN`).

---

## 5. Sector-equivariance assumption break and composite-centre checks (`checks.py` §D)

### 5.1 Straight-path aligned twists beyond prime centre order (`PROVED` finite enumeration)

The prior tightness-escape report Prop. 2.1 proved that for the aligned straight-path block map $Q_b$, the fine plane twist at coordinate $Lc$ maps to the coarse plane twist at $c$ for every $L\ge2$ and compact centre order (no coprimality with $L$). We verified the exact configuration intertwining $Q_b\circ C_z^{f}(Lc)=C_z^{c}\circ Q_b$ for:
- $Z_4$, $L=2$, spatial cycle length $4$: all $4^4=256$ link configurations, all $z\in Z_4$;
- $Z_4$, $L=4$, spatial cycle length $8$: all $4^8=65\,536$ configurations;
- $Z_6$, $L=2$, spatial cycle length $4$: all $6^4=1\,296$ configurations.
In particular for $Z_4,L=2$ the same-label matching holds although the naive holonomy-scaling rule $k\mapsto Lk=2k\bmod4$ would send $k=1$ to $2\ne1$. This checks the non-prime/composite-centre case not covered by the earlier $Z_2,Z_3$ enumeration.

### 5.2 Non-straight gauge-covariant block map changes the sector label (`COUNTEREXAMPLE`)

Let $G=Z_q$ on a 2D periodic spatial cycle of length $T=LS$, with spatial links $g_x\in Z_q$ and holonomy $W(g)=\sum_{x=0}^{T-1}g_x\bmod q$. The straight-path block links $h_y=\sum_{i=0}^{L-1}g_{Ly+i}$ satisfy $\sum_yh_y=W$, so the sector label is preserved for every $L,q$. Now define the holonomy-dependent gauge-covariant block map
\[
h'_y:=h_y+W(g)\pmod q.
\]
Because $W$ is gauge-invariant, $h'$ transforms covariantly under the coarse gauge group, but its coarse holonomy is $W'=\sum_yh'_y=W+S\,W=(S+1)W\bmod q$. For $q=5,L=2,S=2$ this is $W\mapsto3W$: $k=1\mapsto3\ne1$. Exhaustive enumeration over all $5^4=625$ configurations confirms both the straight-path identity and the holonomy-shift law (`checks.py` D.1-D.3). For $q=4,L=2,S=1$, the shift gives $W\mapsto2W\bmod4$, which is non-injective ($1\mapsto2$, $3\mapsto2$) and merges sectors. Hence all-$L$ same-label sector equivariance is a property of the straight-path aligned block map, not of gauge covariance alone; any non-straight gauge-covariant RG map must carry an explicit sector-action law.

---

## 6. Ledger, boundaries, and consumer bridge

| Item | Label | Where |
|---|---|---|
| Minimal finite-sampling collision size $M+1$ for $M=1,\dots,5$; explicit positive rational pairs; lower bound by Newton | `PROVED` + exact certification | §1, `checks.py` §A |
| Rank-$K$ Newton tightness sharp at $K=2,3,4,5,6$; Thue-Morse sizes non-minimal at $M=4,5$ | `PROVED` | §1; sharpens the prior tightness report |
| Endpoint oscillation: `(P)+(U)` at $T_0$ gives convergence only on $(T_0,\infty)$; $T_e=(\ln2,\infty)$ | `PROVED`/`COUNTEREXAMPLE` | §2.1, `checks.py` §B |
| `(P)+(B_tun)` at $s=1$ plus convergence on $[1/2,\infty)$ yet `(CTL)_s` fails at $t=1/4$ | `COUNTEREXAMPLE` (abstract positive spectrum) | §2.2, `checks.py` §B |
| Erratum to the prior block-spin/escape classification §2.2 item 4 unconditional `(P)⇔(CTL)∧...` | `ADJUDICATION`/`COUNTEREXAMPLE` | §2.2 |
| Independent proof of the prior dense-time criterion; audit of the prior tightness-escape theorem/corollary | `PROVED` (audit) | §3, `checks.py` §E |
| Principal-floor compatibility criterion, exact densities, failure example | `PROVED` | §4, `checks.py` §C |
| Straight-path aligned twist intertwining for $Z_4$ ($L=2,4$) and $Z_6$ ($L=2$) | `PROVED` finite enumeration | §5.1, `checks.py` §D |
| Non-straight holonomy-shift gauge-covariant map changes/merges sector labels | `COUNTEREXAMPLE` | §5.2, `checks.py` §D |
| Actual 4D SU(2) Wilson `(CTL)_s`, `(P)`, `(FV-LIM)`, `(RG-LIM)_s`, `(B_tun)`, `E` | **`OPEN`** | §0, §4 |

**Consumer bridge (C02/C04/C05/C06/C24).**
- *Sampling/threshold teams:* Theorem 1 gives the exact minimal finite-sample collision table and cannot be beaten by any $M$-sample/$(M+1)$-level test; use these five pairs as mandatory regression cases for any claimed `(CTL)_s` truncation/tail certificate. The missing actual-Wilson input remains an all-$t$ UV-tail bound `(U)` at arbitrarily small $a$ plus convergence (Vitali) or a uniform rank bound (false at weak coupling).
- *Fixed-box/thermodynamic teams:* Theorem 2(b) forbids upgrading a single-time trace bound ($X_N(s)\le1/8192$) or even all-$t\ge1/2$ convergence plus `(P)` to `(CTL)_s`; any `(CTL)` proof must control $t\downarrow0$. Theorem 2(a) pinpoints the exact endpoint condition in Vitali propagation.
- *RG teams:* Proposition 4.1 says fixed-coarse `L=2` limits act on exact fine tori only along the compatible subsequence; floor residuals must be treated separately. Section 5 fixes the valid sector-equivariance hypothesis (straight path, aligned plane, any $L\ge2$ any compact centre) and gives the counterexample for non-straight maps.
- *No continuity/Clay claim:* none of these results supplies an actual 4D SU(2) Wilson `(CTL)_s`, `(P)`, `(FV-LIM)` or gap proof; all actual-Wilson entries remain `OPEN`.

**Credits/internal antecedents.** Read-only antecedents: the prior wave's principal-box line on equivariance, tightness, finite sampling, dense-time testing and floor compatibility, plus its synthesis/ledger. No new external work was used as a mathematical input; no unlicensed material was copied. External comparators audited earlier remain `CLAIMED` comparators only and none closes actual 4D SU(2) Wilson `(CTL)_s`/`(P)`/`(FV-LIM)`: the October 2026 Lean existence package (`yang-mills-group/YM`, commit `319ecd5274241200b27bb5b143a59133fd670ea6`, Apache-2.0; existence only, no unique infinite-volume limit and no mass gap); 'One phase or many?' (2026-11-27, `othermindset.com/papers/one-phase-or-many-v1.pdf`; no licence found, cite only); the WIP reduction `arhancanli/yang-mills-mass-gap` (no licence, cite only; mass gap explicitly not proved); Shoal `shoal/yang-mills-mass-gap` issues #8/#11 (verification protocol only).

**Reproducibility.** `python3 checks.py > checks.log` (pure stdlib; no file reads; no writes) ends `SUMMARY CHECKS=81 FAIL=0; ALL CHECKS PASSED`.

**Final labels.** Finite-sample minimality, rank-$K$ sharpness, dense-time proof, floor criterion/densities, and straight-path finite enumerations: `PROVED` (finite/abstract/finite-group, exact arithmetic). Propagation-boundary and `(P)+(B_tun)` examples, non-straight sector-label map: `COUNTEREXAMPLE` (abstract positive spectrum/finite group; not actual 4D Wilson). the prior block-spin/escape classification's boxed equivalence: `ADJUDICATION` (erratum, with repair). Actual 4D SU(2) Wilson principal-box `(CTL)_s`, `(P)`, `(FV-LIM)`, `(RG-LIM)_s`, `(B_tun)`, Smith `E`, mass gap: `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
