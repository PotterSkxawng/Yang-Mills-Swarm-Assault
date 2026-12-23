# Principal-box trace tightness, finite-sampling barriers, and all-L block-spin equivariance

**Date:** 2026-12-23
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`; external claims are `CLAIMED`/`QUOTE` and are never used as inputs to our theorems.

---

## 0. Verdict at a glance

1. **Actual 4D SU(2) Wilson status is unchanged: `OPEN`.** Nothing here proves or disproves principal-tuned 4D SU(2) Wilson `(CTL)_s`, `(P)`, `(FV-LIM)`, `(RG-LIM)_s`, `(B_tun)`, or Smith `E`. No a candidate result or Clay claim is made. The new results are exact theorems about the trace/spectrum relation, finite-sampling obstructions, and block-spin equivariance, plus audited external compatibility.

2. **Finite-sampling barrier (`PROVED`; exact rational/PTE certificates).** The all-$t$ hypothesis in `(CTL)_s` cannot be weakened to finitely many trace times without a rank bound. For every $M\ge1$ there exist two distinct positive rational spectra of size $2^M$ (Thue-Morse, denominator $2^{M+1}+1$) with **identical traces at $t=1,\dots,M$ and different trace at $t=M+1$**; the classic PTE(4,3) pair gives a 4-particle example with identical traces at $t=1,2,3$:
   \[
   r_A=\{1,5,8,12\}/13,\qquad r_B=\{2,3,10,11\}/13,
   \]
   $\operatorname{Tr}_A(1)=\operatorname{Tr}_B(1)=2$, $\operatorname{Tr}(2)=18/13$, $\operatorname{Tr}(3)=14/13$, while $\operatorname{Tr}_A(4)-\operatorname{Tr}_B(4)=720/28561\ne0$. So three time samples do not distinguish even two 4-level spectra; finite-sample agreement is not spectral tightness.

3. **Sharp rank-$K$ tightness (`PROVED`).** Conversely, if a sector has at most $K$ excited levels uniformly in $N$ (counting multiplicity, with zero eigenvalues allowed for escaped $E=+\infty$), then convergence of the **$K$ integer-time traces** $t=1,\dots,K$ suffices for full ordered extended-real spectral convergence and all-$t$ trace convergence. Proof: Newton identities recover the characteristic polynomial exactly; roots in $[0,1]$ depend continuously on coefficients. Sharp at $K=4$: $K$ samples suffice but $K-1=3$ fail by PTE(4,3).

4. **Escape dichotomy for `(CTL)_s` and relation to `(P)`/`(FV-LIM)` (`PROVED`; sharpens the reading of report).** Under all-$t$ sector trace convergence, the limit is automatically a discrete atomic measure with finite integer multiplicities (no non-atomic or fractional limit is possible). For each sector exactly one of two cases holds:
   - **infinite atom limit:** every ordered level converges finitely ($E_{e,j}^{(N)}\to E_{e,j}^{(\infty)}<\infty$ for all $j$); this is `(P)`-no-escape in that sector;
   - **finite $k$-atom limit:** $E_{e,j}^{(N)}\to E_{e,j}^{(\infty)}$ for $j\le k$ and $E_{e,j}^{(N)}\to+\infty$ for every $j>k$ (the whole tail escapes).
   Hence under `(CTL)_s`, `(P)` at $s$ is equivalent to every sector limit having infinitely many finite atoms; `(FV-LIM)`'s Laplace-transform discreteness clause is automatic from trace convergence, while its possible finite-atom reading still permits escape. `(CTL)_s` alone is compatible with total escape (vacuum-only limit, as in fixed-strong-coupling Wilson) and with partial escape, and it does not assert infinite-volume one-phase/clustering.

5. **All-$L$ block-spin sector equivariance for the straight-path map (`PROVED`; corrects an over-restriction).** The odd-$L$ restriction in `CTL_RG`/`CTL_LIMIT` is unnecessary for the straight-path block map: a coarse Polyakov loop equals its fine lift as a group element (every refined link traversed once, no factor $L$), so centre characters agree for **every** integer $L\ge2$. Total and sectorwise spectral equivariance and `(CTL)_s ⇔ (RG-LIM)_s` hold for all $L\ge2$. Exact 2D $\mathbb Z_2$ and $\mathbb Z_3$ checks in `checks.py` §5 confirm even and odd $L=2,\dots,6$.

6. **External survey integration and licence/statement audit (`CLAIMED` comparators only).** Verified report findings change no input to Opening 4: an external public claim Oct package pin `319ecd5…` (Apache-2.0, 9,477 Lean files) has no uniqueness/gap; Cohen's one-phase Lean equivalences (not replayed) are infinite-volume/statement-fidelity vocabulary, not `(CTL)_s`/`(P)` and not a gap; arhancanli's WIP conditional reduction (no licence, cite only) has printed threshold `0.058`, which is neither Smith `2/137 ≈ 0.0145985` nor exactly `8/137 ≈ 0.0583942` (ratio `3.973` is a numerical coincidence only), and uses a different functional/quantifier. None closes or directly bounds `(CTL)_s`, `(P)`, `(FV-LIM)`, or `E`.

---

## 1. Setting, inherited definitions, and what was missing

Fix $s>0$, $N\ge1$, $T_N=\lfloor Ns\rfloor$, $s_N=T_N/N\to s$. For the periodic Wilson transfer operator $T_{(2T_N)^3}(\beta_N)$ on the spatial torus of side $2T_N$, put $R_{N,s}=T/\|T\|=e^{-H_{N,s}/N}$ with
\[
H_{N,s}=\bigoplus_{e\in\mathbb Z_2^3}H_{N,s,e}\ge0,\qquad
0\le E_{e,j}^{(N,s)}\ \text{(increasing, finite multiplicity)},\qquad j_e=\begin{cases}1,&e=0,\\0,&e\ne0,\end{cases}
\]
and excited sector traces
\[
L_{e,N}^{(s)}(t)=\sum_{j\ge j_e}e^{-tE_{e,j}^{(N,s)}},\qquad \theta_N(t)=\sum_e L_{e,N}^{(s)}(t),\qquad
\operatorname{Tr}R_{N,s}^{T_N}=1+\theta_N(s_N),\qquad X_N(s)=\log\!\bigl(1+\theta_N(s_N)\bigr).
\]
All of these are exact finite-$N$ identities (`PROVED`, `CONTINUUM_HAM` §1; re-quoted here, not new).

**Definitions (inherited, `QUOTE`):**
- `(CTL)_s`: for every centre sector $e$ and every $t>0$, $L_{e,N}^{(s)}(t)$ converges to a finite limit as $N\to\infty$ (`CONTINUUM_HAM` Def. 2.2).
- `(P)` at $s$: there is a self-adjoint renormalized Hamiltonian $H^{(s)}$ on $(2s)^3$ with compact resolvent to which the finite-$N$ spectra converge (`PRINCIPAL_BOX_ATTACK`; in the trace-limit setting, the infinite-atom/no-escape case of `CONTINUUM_HAM` Thm. 2.2(3)).
- `(FV-LIM)(\ell)`: sector-resolved convergence of finite-volume traces at every fixed physical torus $\ell$ and $t>0$ to Laplace transforms of discrete spectra (`RENORMALIZED_SPECTRUM` Def. 2.1).
- `(RG-LIM)_s`: convergence along $N_K=L^K N_0$ of the excited traces of the exact coarse actions $A_K^{(N_0)}=\mathcal B_L^K A_{W,\beta_{N_K}}$ at fixed coarse spacing $1/N_0$ and fixed box (`CTL_RG` Cor. 1.2).
- `(B_tun)`, Smith `E`, and the thresholds $c=1/8192$, $\delta=e^c-1$: as in `CONTINUUM_HAM` §4, an earlier working report.

Inherited theorem (report Thm. 2.1/2.2, `PROVED`): under `(CTL)_s`, the limits are Laplace transforms of unique locally finite atomic measures with integer multiplicities and ordered extended-real convergence holds. The present note adds: (i) sharp finite-sample obstructions/rank-$K$ tightness; (ii) an explicit dichotomy and its consequences for `(P)`/`(FV-LIM)`; (iii) an exact all-$L$ sector-equivariance proof and checks; (iv) an audit of inherited constants and external comparators.

---

## 2. New exact results

### 2.1 Finite-sampling barrier: Prouhet-Tarry-Escott and Thue-Morse (`PROVED`)

Write a sector spectrum as $\lambda_j=e^{-E_j}\in(0,1]$ (units $s=1$; for general $s$, use $t$ in place of integer samples and $\lambda=e^{-sE}$, or rescale $t$). The trace is $L(t)=\sum_j \lambda_j^t$; at integer $t=m$, $L(m)=\sum_j\lambda_j^m$ is the $m$-th power sum.

**Theorem 2.1 (Thue-Morse finite-sampling barrier; `PROVED`).** For $m\ge1$ let
\[
A_m=\{0\le n<2^m:\ s_2(n)\equiv0\pmod2\},\qquad B_m=\{0\le n<2^m:\ s_2(n)\equiv1\pmod2\},
\]
where $s_2(n)$ is the binary digit sum. Then $|A_m|=|B_m|=2^{m-1}$ and
\[
\sum_{n\in A_m} n^k=\sum_{n\in B_m} n^k\quad(0\le k\le m-1),\qquad
\sum_{n\in A_m} n^m\ne\sum_{n\in B_m} n^m.
\]
Consequently, for any $M\ge1$, taking $m=M+1$ and mapping $r=(n+1)/(2^m+1)\in(0,1)$ gives two distinct positive rational $2^M$-particle spectra with
\[
L_{A}(t)=L_{B}(t)\quad(t=1,\dots,M),\qquad L_A(M+1)\ne L_B(M+1).
\]

*Proof.* The generating polynomial identity
\[
\prod_{i=0}^{m-1}(1-z^{2^i})=\sum_{n=0}^{2^m-1}(-1)^{s_2(n)}z^n=(1-z)^m\prod_{i=0}^{m-1}\bigl(1+z+\cdots+z^{2^i-1}\bigr)
\]
has a zero of order exactly $m$ at $z=1$ (the last product equals $2^{m(m-1)/2}\ne0$ at $z=1$). Hence $\sum_n(-1)^{s_2(n)}n^{\underline{k}}=0$ for $k<m$ and $\ne0$ for $k=m$; since falling factorials span polynomials of degree $\le k$ with unit leading coefficient, power sums agree for $k\le m-1$ and differ at $k=m$. The affine map $n\mapsto(n+1)/(2^m+1)$ preserves equal cardinality and equality of all moments of order $\le m-1$ (binomial expansion), and the leading term at order $m$ is multiplied by $(2^m+1)^{-m}\ne0$, so the order-$m$ difference stays nonzero. $\square$

**Exact certificates (`checks.py` §2, all exact integers/Fractions).**
- Thue-Morse for $m=1,\dots,6$: sizes $1,2,4,8,16,32$; exact differences of $p_m$ are $-1,4,-48,1536,-122880,23592960$ (nonzero), while $p_0,\dots,p_{m-1}$ agree.
- Affine Thue-Morse $m=4$ (size 8, denominator $17$): traces agree for $t=1,2,3$ and differ at $t=4$ by $1536/83521$; $m=5$ (size 16, denominator $33$): agree for $t=1,\dots,4$ and differ at $t=5$ by $-40960/13045131$.
- Classic PTE(4,3): $A_0=\{0,4,7,11\}$, $B_0=\{1,2,9,10\}$ have $p_1=22$, $p_2=186$, $p_3=1738$ equal and $p_4=17298$ vs $16578$ different. Mapping $r=(x+1)/13$:
  \[
  r_A=\{1/13,5/13,8/13,12/13\},\quad r_B=\{2/13,3/13,10/13,11/13\},
  \]
  energies $E_A\approx\{2.564949,0.955511,0.485508,0.080043\}$, $E_B\approx\{1.871802,1.466337,0.262364,0.167054\}$, traces
  \[
  \begin{array}{c|cccc}
  t&1&2&3&4\\ \hline
  L_A(t)&2&18/13&14/13&25458/28561\\
  L_B(t)&2&18/13&14/13&24738/28561
  \end{array}
  \]
  with exact $t=4$ difference $720/28561\ne0$.

**Consequence (`COUNTEREXAMPLE` in the abstract positive-spectrum class, not Wilson).** Any fixed finite set of integer time samples (in particular any finite computation of trace limits) is compatible with two distinct finite positive spectra. Without a uniform rank bound, finite-sample trace convergence cannot certify a unique `(CTL)_s` limit or rule out an $O(1)$ spectral change invisible at those samples. This complements the escape counterexamples of earlier working reports (which are invisible at **all** $t>0$ when the tail escapes).

### 2.2 Rank-$K$ tightness from $K$ integer-time traces (`PROVED`)

**Theorem 2.2 (Newton tightness).** Suppose that for each $N$ a sector spectrum has at most $K$ particles counted with multiplicity; write it as $\lambda_{N,1},\dots,\lambda_{N,K}\in[0,1]$ (padding with $0$ to length $K$; $\lambda=0$ represents $E=+\infty$/escape). If the traces $p_m^{(N)}=\sum_{j=1}^K\lambda_{N,j}^m$ converge as $N\to\infty$ for $m=1,\dots,K$, then:
1. the elementary symmetric functions $e_k^{(N)}$ converge for $k=1,\dots,K$ (Newton identities $k e_k=\sum_{i=1}^k(-1)^{i-1}e_{k-i}p_i$, $e_0=1$);
2. the monic polynomials $P_N(X)=\prod_{j=1}^K(X-\lambda_{N,j})$ converge coefficientwise to a monic real-rooted polynomial $P$ with roots in $[0,1]$;
3. ordered roots $\lambda_{N,j}$ converge to the ordered roots $\lambda_j^\infty$ of $P$, and hence $E_{N,j}=-\log\lambda_{N,j}\to-\log\lambda_j^\infty\in[0,\infty]$ (extended reals) for every $j$, and $L_N(t)\to\sum_j(\lambda_j^\infty)^t$ for every real $t>0$.

*Proof.* Newton identities are polynomial with rational coefficients, giving (1). Coefficients of $P_N$ are $(-1)^k e_k^{(N)}$, giving (2). Since all roots stay in the compact interval $[0,1]$, ordered roots are continuous functions of the coefficients (e.g. by Weyl/spectral perturbation or compactness plus uniqueness of the monic polynomial with given multiset), giving (3). $\square$

**Sharpness.** At $K=4$, $K$ samples $t=1,2,3,4$ suffice by Theorem 2.2, while $K-1=3$ do **not** (PTE(4,3) above has two distinct 4-particle spectra with equal traces at $t=1,2,3$). Exact Newton reconstruction in `checks.py` §3:
- $K=5$ rational spectrum $\{1/2,1/2,2/3,3/5,3/5\}$: Newton recovers $P(X)=X^5-\frac{43}{15}X^4+\frac{983}{300}X^3-\frac{28}{15}X^2+\frac{53}{100}X-\frac{3}{50}$ exactly, matching direct multiplication.
- PTE pair: Newton gives $e_A=e_B=(1,2,17/13,4/13)$ for the first four entries and $e_4=480/28561$ vs $660/28561$; characteristic polynomials differ only in the constant term.
- Zero-padded escape $[1/2,1/3,0,0]$ recovers $P(X)=X^4-\frac56X^3+\frac16X^2$ with $e_4=0$.

**Scope note (`OPEN` for Wilson).** The finite-rank hypothesis is a genuine restriction: finite-$N$ Wilson transfer operators on a compact gauge group have infinitely many nonzero eigenvalues, and at weak coupling the spin/character rank needed grows with $\beta_N$ (fixed-spin truncation mass decays like $\beta^{-3/2}$; report). No uniform-in-$N$ rank bound for principal-tuned 4D Wilson is known; Theorem 2.2 is therefore a sharp structural criterion, not an actual-Wilson input.

### 2.3 Trace-limit dichotomy, escape classification, and `(P)`/`(FV-LIM)` (`PROVED`)

Fix $s>0$ and one centre sector $e$; drop $e,s$ from the notation. Let $\mu_N=\sum_{j\ge j_e}\delta_{E_{N,j}}$ be the counting measure of excited levels.

**Theorem 2.3 (Dichotomy).** Assume $L_N(t)\to L(t)\in[0,\infty)$ for every $t>0$. Then:
1. $\nu=\lim_N\mu_N$ exists vaguely on $[0,\infty)$ and is purely atomic with finite integer multiplicities, no finite accumulation points, and $L(t)=\int e^{-tx}\,d\nu(x)$ for all $t>0$.
2. There is a unique ordered extended-real sequence $0\le E_1^\infty\le E_2^\infty\le\cdots$, $E_j^\infty\in[0,\infty]$, $E_j^\infty\to\infty$, with $E_{N,j}\to E_j^\infty$ for every fixed $j$, and $L(t)=\sum_{j:E_j^\infty<\infty}e^{-tE_j^\infty}$.
3. **Exclusive dichotomy:** either (i) $\nu$ has infinitely many atoms (then $E_j^\infty<\infty$ for all $j$; no fixed level escapes and the ordered spectrum is finite-term convergent), or (ii) $\nu$ has exactly $k<\infty$ atoms at energies $a_1\le\dots\le a_k$ (then $E_{N,j}\to a_j$ for $1\le j\le k$ and $E_{N,j}\to+\infty$ for every $j>k$). In particular there is no "partial escape with infinitely many surviving finite atoms", and no non-atomic/fractional-multiplicity limit is possible.

*Proof.* (1)-(2) are report Thm. 2.1 (`PROVED` there; briefly: fix $t_0>0$, $M_0=\sup_NL_N(t_0)<\infty$ gives $\#\{j:E_{N,j}\le R\}\le M_0e^{t_0R}$, hence uniform local counting bounds; vague compactness plus Laplace-transform uniqueness gives a unique locally finite atomic limit with integer multiplicities and no accumulation; portmanteau gives ordered convergence). (3) follows immediately: if $\nu$ has infinitely many atoms, every fixed index lies below some atom, so $E_j^\infty<\infty$; if $\nu$ has $k$ atoms, portmanteau on $[0,R]$ for $R>\max a_j$ shows $\limsup_N\mu_N([0,R])\le k$, so every $j>k$ has $E_{N,j}>R$ eventually, and $R$ was arbitrary. $\square$

**Consequences for `(P)` and `(FV-LIM)` (`PROVED` conditional on the trace convergence itself).** Under `(CTL)_s` (all sectors, all $t>0$):
- Each sector limit is automatically a discrete Laplace transform of the form required by `(FV-LIM)`'s spectral clause; trace convergence at all $t$ **does not** need a separate non-atomicity assumption.
- `(P)` at $s$ (ordered finite convergence with no escaping tail in every sector) is equivalent to: every sector limit has infinitely many finite atoms.
- `(FV-LIM)` is a convergence statement at fixed boxes; if read to allow finitely many atoms plus the theorem's $E_j=\infty$ padding, it is weaker than `(P)`. It never supplies escape-freeness or one-phase/uniqueness by itself.

**Compatibility with one-phase/clustering (`COUNTEREXAMPLE` in the positive reflection-positive class; not 4D Wilson).** Finite-volume spectral convergence at fixed boxes is not equivalent to an infinite-volume one-phase statement. In the 2D Ising model at low temperature, finite-volume transfer traces/eigenvalues converge as volume grows (Onsager exact solution), while the infinite-volume theory has two extremal Gibbs phases and clustering fails in the full Gibbs simplex. Thus a result of `(CTL)_s`/`(P)` type at finite volume would not imply Cohen's one-phase/clustering alternative, and conversely one-phase equivalences do not yield `(CTL)_s` or a mass gap. We do **not** claim such an Ising statement as a Wilson counterexample; it only fixes the logical non-implication in the positive RP class.

### 2.4 All-$L$ block-spin sector equivariance for the straight-path map (`PROVED`)

`CTL_RG` Theorem 1.1 and `CTL_LIMIT` §2.1 prove, for odd block factor $L\ge3$,
\[
\operatorname{spec}_{\ne0}\bigl(T_A(LS)^L\bigr)=\operatorname{spec}_{\ne0}\bigl(T_{\mathcal B_L A}(S)\bigr),\qquad
E_{e,j}^{(N/L,s)}(\mathcal B_L A)=E_{e,j}^{(N,s)}(A),\qquad
L_{e,N/L}^{(s)}(t;\mathcal B_L A)=L_{e,N}^{(s)}(t;A),
\]
and both texts restrict the **sector** matching to odd $L$, arguing that pulling a coarse centre twist around a spatial cycle "multiplies the holonomy by $L$" (trivial on $\mathbb Z_2$ only for odd $L$).

**Proposition 2.4 (`PROVED` for straight-path isotropic blocking).** For the map $V_{y,\mu}=\prod_{j=0}^{L-1}U_{Ly+j e_\mu,\mu}$ with **any** integer $L\ge2$, a coarse Polyakov loop along direction $\mu$ lifts to exactly the fine Polyakov loop:
\[
\prod_{y=0}^{S-1}V_{y,\mu}
=\prod_{y=0}^{S-1}\prod_{j=0}^{L-1}U_{Ly+j e_\mu,\mu}
=\prod_{n=0}^{LS-1}U_{n e_\mu,\mu},
\]
because the indices $Ly+j$ ($y=0,\dots,S-1$, $j=0,\dots,L-1$) run through $0,\dots,LS-1$ exactly once. Hence for every centre character $\chi_k$ of $\mathbb Z_2^3$ (or of the centre of any compact group) evaluated on the three spatial Polyakov loops, $\chi_k(P^{\rm coarse})=\chi_k(P^{\rm fine})$. Thus the fine and coarse centre gradings agree under the straight-path pushforward for every integer $L\ge2$, not only odd $L$. Consequently `CTL_RG` Theorem 1.1(3), Corollary 1.2 and `(CTL)_s ⇔ (RG-LIM)_s` hold for all $L\ge2$ along $N_K=L^K N_0$ (for $L=1$ trivial). The odd-$L$ condition in the earlier reports is an over-restriction; the factor-$L$ sentence in their proof is not correct for the straight-path loop, because each refined link is traversed once. (If a different twist lift is used, the odd-$L$ argument remains sufficient.)

**Exact checks (`checks.py` §5; exact Fractions).**
- 2D $\mathbb Z_2$ normalized gauge transfer spectrum in sectors $e=0,1$ is $\{1,(\tanh\beta)^n\}$; with $t=\tanh\beta_f=4/5$, $n_c=3$, $t_c=t^{L^2}$, we verify exactly $r_c=t^{L^2n_c}=r_f^L$ and the normalized twisted trace identity $\operatorname{Tr}(C_1R_c^M)=\operatorname{Tr}(C_1R_f^{LM})$ for $L=2,3,4,5,6$ and $M=1,2,3$, including even $L$.
- 2D $\mathbb Z_3$ gauge with single-plaquette weight $f=(4,\tfrac12,\tfrac12)$ on $g=0,1,2$: Fourier ratios are $\hat f(0)=5$, $\hat f(1)=\hat f(2)=7/2$, ratio $7/10$. Exact cyclic convolution to power $L^2$ gives Fourier ratio $(7/10)^{L^2}$ and sector ratios $r_c=(7/10)^{L^2n_c}=r_f^L$ for $L=2,\dots,6$, $n_c=2,3$; all exact checks pass.
- Note the $L^2$ (not $L$) area scaling in 2D isotropic blocking: the coarse plaquette integrates $L^2$ fine plaquettes, consistent with `CTL_RG`'s $\tanh\beta_c=(\tanh\beta_f)^{L^2}$ for the normalized transfer ratio.

---

## 3. Audited inherited arithmetic and escape tables (`PROVED`/`NUMERICAL`; `checks.py` §1, §4)

| Quantity | Value computed/audited | Status |
|---|---:|---|
| $c=1/8192$ | $1.220703125\times10^{-4}$ exact Fraction | `PROVED` |
| $\delta=e^c-1$ | $1.2207776338377108\times10^{-4}$ (report/32 reports print $1.220777633836878\times10^{-4}$; difference $8.3\times10^{-17}$, relative $6.8\times10^{-13}$, rounding only) | `NUMERICAL` audit |
| $L=\log(1/\delta)$ | $9.010852311502$ | `NUMERICAL` audit |
| $\log(3/\delta)$, $\log(7/\delta)$ | $10.109464600170$, $10.956762460557$ | `NUMERICAL` audit |
| $u_0^{15/2}/64$, $u_0=32/63$ | $9.713835453504\times10^{-5}<c$; $c/\text{margin}=1.256664$ | `NUMERICAL` audit |
| Total escape $E_{N,j}=\log N+j-1$ at $t=1$: $X_N(1)\le c$ | crossing $N\ge12958.762$; $N=12958$ fails ($1.2207749\times10^{-4}>c$), $N=12959$ passes ($1.2206807\times10^{-4}\le c$) | exact formula + `NUMERICAL` |
| 8-sector escape $\theta_N(s)=8N^{-s}$ | thresholds $N>65532.0$ at $s=1$, $N>255.99$ at $s=2$ | exact formula |
| One-atom + escaping tower | $L_N(t)\to e^{-t}$; $e^{-0.5}=0.606530660$, $e^{-1}=0.367879441$, $e^{-2}=0.135335283$ | exact limit + `NUMERICAL` |

These tables only verify inherited/abstract sequences and threshold algebra; they are not actual-Wilson data.

---

## 4. External survey integration, statement/licence audit (from report, snapshot 2026-12-23 04:20Z; `CLAIMED`/`QUOTE`, not replayed here)

report (`the working archive`, 97 PASS checks) is the verified external survey. Its bottom line for Opening 4: **no external development proves or supplies `(CTL)_s`, `(P)`, `(FV-LIM)`, `(B_tun)`, `E`, or a 4D weak-coupling spectral estimate; Clay status remains Unsolved.** Specific comparators relevant to this opening:

| External item (credit/licence) | What is verified/claimed | Opening-4 audit (mismatch/use) |
|---|---|---|
| **an external public claim Oct package**, `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0; 9,477 Lean files / 9,508 blobs; KITP 3rd/4th statements; Shoal issues #8/#11 closed) | Wightman QFT from 4D Wilson lattice for every simple compact $G$ per committee; README says **no unique infinite-volume limit and no mass gap**; Shoal #11 Alpöge-Sussman replay subsequential, one observable | Composer/consumer-chain architecture and statement-fidelity comparator only. Does not assert `(CTL)_s` or `(P)` at fixed principal boxes, nor any spectral limit rate. Do not cite the Lean existence theorem as a mass-gap or uniqueness input. |
| **Alpöge-Sussman**, `ethanwsussman/Yang--Mills-LLM-experiment` (no licence file; cite only, do not copy) | SU(2), subsequential, one observable, standard axioms via Shoal #11; authors' README promises stronger results later, not in commit | Same as above: existence/subsequence comparator only; no `(CTL)_s`/`(P)`/gap. No licence → no file copying. |
| **Cohen, "One phase or many?"** (2026-11-27, othermindset.com; `CLAIMED`, not replayed; ~130 lemmas in 8 files) | In an external public claim's public hierarchy, Lean proves equivalences: one phase ↔ lattice limit clusters ↔ unique heat-invariant vector ↔ character space ≤1 point; phase differences only via condensates; does not settle uniqueness or gap | Infinite-volume/statement-fidelity vocabulary, not a finite-volume trace theorem. Neither implies nor is implied by `(CTL)_s`/`(P)`; finite-volume trace convergence is compatible with multi-phase infinite-volume limits (2D Ising low-$T$ analog in §2.3). Cohen does not supply `(FV-LIM)` or a gap. Cite only; do not treat as proved input. |
| **arhancanli/yang-mills-mass-gap** (WIP, commits through 2026-12-23 02:16Z; **no LICENSE file → cite only, do not copy**; internal AI referees only; README "mass gap NOT proved") | Conditional reduction relative to an external public claim 15 Nov; printed threshold `0.058`; Lean `step-a` threshold `1/46`; small box $2\times4^3$ SU(2) up to $b\le0.91$ (threshold `0.0445`); transport $\sigma<4.03$ open; claimed obstructions $D(n)\ge0.35n^2$, Higgs $D\ge2.30$, $\theta=\pi$ $D\ge4\log(4/3)$, odd topological charge probability $\ge0.34$ | `CLAIMED`, unrefereed, no input. Its functional $D_{\rm ret}(L)=2\log Z(L\times(2L)^3)-\log Z((2L)^4)$ and quantifier (`∃` even $L\ge256$) differ from Smith's $D_N(h;\ell_0)=16\log Z(\ell_0)-\log Z(2\ell_0)\le2/137$. Printed `0.058` is not Smith `2/137≈0.0145985` and not exactly `8/137≈0.0583942` (ratio `3.973`; near-$4\times$ coincidence only). Its thresholds `1/46,0.0445,0.035` are distinct approximate constants; ordering `1/48<1/46<0.035<0.0445<0.058<8/137` verified only as arithmetic. No estimate for actual `(CTL)_s`/`(P)`. |
| **da Silva Jr** Zenodo `25508176` (MIT), SYLforge, Rémondière, Maloney, George, One Cube v7, v4 six-author, Smith Zenodo `24094979` | Conditional one-box/purity/doubling reductions with thresholds `0.058` (da Silva), `1/48`, `1/4096`, `1/69`, etc.; all open weak-coupling inputs | None proves/estimates actual Wilson `(CTL)_s`, `(P)`, `(FV-LIM)`. Candidate cross-checks/lineage only; each conditional reduction leaves its seed `OPEN`. |
| **rStation** papers #2/#4/#10/#11 (AI-generated, no explicit licence found; cite only), **Francescato 3D SU(2)** Hexagon `2612.00919v3`/`2612.03348v2` (CC-BY-4.0), **Grover** arXiv:2611.07400, an external public claim Haldane gap | Fixed-spacing strong-coupling LSI/purity windows, 3D SU(2) transfer gap, purity bootstrap | Adjacent lower-dimensional/strong-coupling calibrations; not 4D principal-tuned weak-coupling limits; `CLAIMED`, unrefereed. No `(CTL)_s` input. |
| **Goldstein-Guevara** scalar QED3 / 3D abelian Higgs (`marikgoldstein/qed3-mass-gap`, Apache-2.0; Hexagon `2611.00321v2`/`2611.00369v2` CC-BY-4.0; `balaban-lean` Apache-2.0) | Rigorous + Lean 3D abelian-Higgs subsequential limit with gap and non-free 4-point | Not 4D pure YM; methodological/infrastructure comparator only. |
| **Shoal** `shoal/yang-mills-mass-gap` issues #8 (V-2), #11 (V-5); **humanise** PR #339 (CC-BY-4.0); Armstrong informalization (Apache-2.0); bharathsrivats (Apache-2.0); Yi Yu Zenodo `25530047` (no licence, cite only); ai.vixra/Eriksson/Wirkung/umpolungfish full-claim flood | Verification protocol, free-field control, existence reading map, strong-coupling area law, rational-certificate packaging; flood has no independent verification | Protocol/statement-fidelity and certificate-form templates only. The free-field control shows the public existence statement is satisfied by a free field and is not a gap/spectral-limit statement. Flood and unrefereed full claims are `NO-BEARING`. |

**Statement-fidelity conclusions (`ASSESSMENT`).**
- `(CTL)_s`/`(P)`/`(FV-LIM)` are finite-volume renormalized spectral statements at fixed physical box $s$; one-phase/clustering/uniqueness statements are infinite-volume statements. None of the external sources supplies the missing 4D dynamics connecting them.
- The Lean existence packages (an external public claim Oct/Apache-2.0; Alpöge-Sussman cite-only) concern existence/subsequence, not a unique continuum Hamiltonian or mass gap; they cannot repair `(CTL)_s` or `(P)`.
- Conditional reductions (Smith/an external public claim-Nov/arhancanli/da Silva/George/etc.) all have open inputs; comparing printed threshold numbers without matching the functionals/quantifiers is invalid. No external estimate closes `E`, `(CTL)_s`, `(P)`, or `(FV-LIM)`.
- Credit/licence compliance: an external public claim Oct pin `319ecd5…` Apache-2.0; Goldstein-Guevara/`balaban-lean`/Armstrong/bharathsrivats Apache-2.0; humanise/Hexagon CC-BY-4.0; da Silva MIT; Alpöge-Sussman and arhancanli and Yi Yu and rStation cite-only (no licence/explicit licence not found); do not copy unlicensed files.

---

## 5. Ledger and OPEN blockers

| Claim | Label | Location |
|---|---:|---|
| Thue-Morse PTE finite-sampling barrier for every $M$; explicit rational certificates | `PROVED` + exact checks | §2.1; `checks.py` §2 |
| PTE(4,3) mapped 4-particle equal traces at $t=1,2,3$, differ at $t=4$ | `PROVED` + exact Fractions | §2.1; `checks.py` §2 |
| Rank-$K$ Newton tightness from $K$ integer-time traces; sharp at $K=4$ | `PROVED` | §2.2; `checks.py` §3 |
| Escape dichotomy under `(CTL)_s`; `(P)` ⇔ every sector infinite-atom; `(FV-LIM)` discreteness automatic | `PROVED` (relying on report Thm 2.1 for limit existence/uniqueness) | §2.3 |
| Finite-volume spectral convergence does not imply infinite-volume one-phase (Ising low-$T$ analog) | `COUNTEREXAMPLE` (positive RP Ising class, not 4D Wilson) | §2.3 |
| All-$L$ straight-path block-spin sector equivariance; odd-$L$ restriction unnecessary; `(CTL)_s ⇔ (RG-LIM)_s` for all $L\ge2$ | `PROVED`; exact 2D Z2/Z3 checks | §2.4; `checks.py` §5 |
| Inherited threshold arithmetic ($c,\delta,L,\log3,\log7$, pinning margin, escape tables) | `NUMERICAL` audit / exact formulas | §3; `checks.py` §1, §4 |
| External survey integration/licence audit; arhancanli `0.058` vs Smith `2/137` mismatch | `CLAIMED`/`QUOTE` audit; arithmetic exact | §4; `checks.py` §1, §6 |
| Actual principal-tuned 4D SU(2) Wilson `(CTL)_s` at any fixed $s$ | **`OPEN`** | no proof or counterexample |
| Actual principal-tuned `(P)` / no-escape; `(FV-LIM)`; `(RG-LIM)_s` | **`OPEN`** | no proof or counterexample |
| Actual `(B_tun)`, Smith `E`, FVC, continuum Hamiltonian `H^{(s)}` and mass gap | **`OPEN`** | no new Wilson estimate |
| Uniform finite rank bound for principal-tuned Wilson excited spectra | **`OPEN`** (and likely false/unbounded at weak coupling) | §2.2 scope note |
| Continuum compatibility of `H^{(s)}` across different $s$ | **`OPEN`** | inherited, not addressed |

**What would change the actual-Wilson status.** A proof of `(CTL)_s` requires Wilson-specific uniform control of the exact coarse-action traces (e.g. `(ALIM)_s`/`(UB)_s` of report) at one fixed $s$; a proof of `(P)` additionally requires an infinite-atom/spectral-survival input in every sector (operator injectivity or a lower bound on level density); `(FV-LIM)` requires the same at fixed physical boxes; a disproof would require a certified nonconvergent sector trace or divergent/oscillating coarse action. None is available; positivity, exact block-spin, and finite-time trace data alone do not supply any of them (§2.1-§2.4).

---

## 6. Reproducibility

From `the working archive`:
```sh
python3 checks.py > checks.log
```
Deterministic pure Python 3 stdlib (`fractions`, `math` only); reads no files; 63 PASS / 0 FAIL in `checks.log`. Sections: §1 constants and threshold audit; §2 Thue-Morse/PTE exact certificates; §3 Newton reconstruction; §4 escape tables; §5 exact 2D Z2/Z3 block-spin sector equivariance for $L=2,\dots,6$; §6 external comparator arithmetic audit.

**Final one-line status.** Finite integer-time samples cannot replace the all-$t$ `(CTL)_s` hypothesis (PTE/Thue-Morse), $K$ samples recover and control any rank-$K$ spectrum (sharp at $K=4$), all-$t$ trace limits force an atomic dichotomy between infinite-atom `(P)`-no-escape and finite-atom tail escape, straight-path block-spin sector equivariance holds for all $L\ge2$, and actual 4D SU(2) principal-tuned `(CTL)_s`, `(P)`, `(FV-LIM)`, `(B_tun)`, and `E` remain `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
