# report - Certified 2D SU(2) finite-cutoff asymptotics, uniform exponential tightness, and exact finite-group principal-box spectra

**Slot:** report (Campaign C03, E4 Computation/Certification) · **Wave:** report
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`. Every theorem below concerns 2D SU(2) or 2D finite-group gauge (or is abstract); **no actual 4D SU(2) Wilson statement is proved or disproved**.

---

## 0. Verdict at a glance

1. **Actual 4D SU(2) Wilson status unchanged: `OPEN`.** This slot does not prove or refute principal-tuned 4D SU(2) `(CTL)_s`, `(P)`, `(FV-LIM)`, `(RG-LIM)`, `(B_tun)`, or Smith `E`. It delivers new exact/certified lower-dimensional theorems and an erratum, not a 4D proof or 4D counterexample.

2. **New sharp asymptotic theorem for the 2D SU(2) principal-box `(CTL)_s` benchmark (`PROVED`, with certified finite-`N` enclosures).** Let $\beta_N$ be the exact tuning $N^2[-\log(I_2(\beta_N)/I_1(\beta_N))]=\sigma$, $y=j(j+1)$, and $E_j^{(N,s)}=-2N^2s\log(I_{2j+1}(\beta_N)/I_1(\beta_N))$. Then
   \[
   \beta_N=\frac{3}{2\sigma}N^2+\frac12-\frac{\sigma}{12N^2}-\frac{5\sigma^2}{36N^4}-\frac{317\sigma^3}{2160N^6}+O(N^{-8}),
   \]
   \[
   E_j^{(N,s)}=\frac{8\sigma s}{3}y+\frac{8s\sigma^3}{81N^4}\,y(3-4y)+\frac{16s\sigma^5}{1215N^6}\,y(27-48y+16y^2)+O\!\left(\frac{y^{4}}{N^8}\right).
   \]
   The $N^{-2}$ correction to every fixed level **vanishes identically** ($r_{n,2}=r_{n,3}$ in the formal series; equivalently $E_j^{(N,s)}-E_j^{(\infty,s)}=O(N^{-4})$, not $O(N^{-2})$). For every sector $e\in\{0,1\}$ and $t>0$,
   \[
   L_{e,N}^{(s)}(t)=L_{e,\infty}^{(s)}(t)+\frac{C_e(t;\sigma,s)}{N^4}+O(N^{-6}),
   \qquad
   C_e(t;\sigma,s)=\frac{8ts\sigma^3}{81}\sum_{j\in\Lambda_e} y(4y-3)\,e^{-(8\sigma s t/3)y},
   \]
   with $\Lambda_0=\mathbb N_{\ge1}$, $\Lambda_1=\mathbb N_0+\frac12$. Certified interval enclosures at $\sigma=s=t=1$ (Section 3) give $L_{0,\infty}=0.0048280625290188\ldots$, $L_{1,\infty}=0.1353806832399\ldots$, $C_0=0.004769746111\ldots$, $C_1=0.000201779499\ldots$, and $N^4(L_{e,N}-L_{e,\infty})$ converges to $C_e$ (e.g. at $N=32$: sector 0 in $[0.00477265,0.00477616]$, sector 1 in $[0.00020195,0.00020201]$).

3. **Uniform exponential tightness with explicit majorant (`PROVED`).** For every $\sigma,s,t>0$ there is an explicit convergent series majorant $C(t,\sigma,s)<\infty$ (Section 4, (4.4)) such that for every $N\ge1$ and sector $e$,
   \[
   L_{e,N}^{(s)}(t)\le C(t,\sigma,s),\qquad
   \sum_{j:\,E_{e,j}^{(N,s)}\ge R} e^{-tE_{e,j}^{(N,s)}}\le e^{-tR/2}C(t/2,\sigma,s).
   \]
   Thus the tightness hypothesis `(U)` $\sup_N L_{e,N}(t)<\infty$ holds explicitly in 2D SU(2), and combined with Theorem 1 yields all-$t$ `(CTL)_s` and the infinite-atom no-escape `(P)` for every $\sigma,s>0$. This is a 2D reduced-model theorem only.

4. **Exact finite-group principal-box classification and rates (`PROVED` + certified table).** For any finite group $G$ with a real faithful class function $\phi$ and 2D Wilson weight $e^{\beta\phi(g)}$, the transfer eigenvalues on a spatial cycle of $L_x=2Ns$ links are $(c_\rho/d_\rho)^{L_x}$, $c_\rho=|G|^{-1}\sum_g e^{\beta\phi(g)}\overline{\chi_\rho(g)}$, normalized ratio $r_\rho=c_\rho/(d_\rho c_{\mathrm{triv}})$. Principal tuning $N^2[-\log r_{\rho_*}]=\sigma$ is tuned to the lightest irrep $\rho_*$; as $\beta\to\infty$, $r_\rho=1-A_\rho u^{m}+O(u^{m'})$, where $c_\rho$ is dominated by the first non-identity shell. For fixed finite $G$ the limit spectrum has finitely many atoms (so **`(CTL)_s` holds and `(P)` fails by finite rank**), and we obtain exact limits and convergence rates:
   - $\mathbb Z_2$: $L_N(t)=e^{-2t\sigma s}$ **exactly** for all $N$; rate none.
   - $\mathbb Z_3$: $L_N(t)=2e^{-2t\sigma s}$ **exactly**; rate none.
   - $\mathbb Z_4$: $L_N(t)=2e^{-2t\sigma s}+e^{-4t\sigma s}$ **exactly**; rate none.
   - $S_3$ ($u=e^{-\beta/2}$): energies $2s\sigma$ (std) and $4s\sigma$ (sign), with $E_{\rm sign}=4s\sigma-4s\sigma\sqrt{\sigma/3}\,N^{-1}+O(N^{-2})$; rate $N^{-1}$.
   - $D_4$ and $Q_8$ ($u=e^{-\beta}$, identical character algebras): std $2s\sigma$, three 1D irreps $(8/3)s\sigma$ with $E_{1D}=(8/3)s\sigma+(8s\sigma^2)/(27N^2)+O(N^{-4})$; rate $N^{-2}$.
   - $A_4$ ($u=e^{-\beta/3}$): std $2s\sigma$, two conjugate 1D irreps $3s\sigma$ with $E_{1'}=3s\sigma-\tfrac32 s\sigma(\sigma/8)^{1/3}N^{-2/3}+O(N^{-2})$; rate $N^{-2/3}$.
   The rates differ by shell arithmetic ($1/N$, $1/N^2$, $1/N^{2/3}$) and contrast with the SU(2) $1/N^4$ cancellation; this refutes any idea that principal-box convergence rates are universal across gauge groups.

5. **Certified threshold erratum.** The 2D SU(2) threshold is $s_*=\sqrt{\log(1/\delta)/2}=2.122598915422100832\ldots$ (with $\delta=e^{1/8192}-1$); our interval is $[2.122598915422100832673,2.122598915422100832682]$. The value `2.122598951` printed in earlier working reports is off by $3.56\times10^{-8}$; report's check value `2.122598915422` is correct. Also all-$L\ge2$ straight-path sector equivariance (report Proposition 2.4) supersedes the odd-$L$ restriction of earlier working reports and is used throughout.

6. **Bottom line.** New certified 2D SU(2) sharp asymptotics, explicit uniform exponential tightness, exact finite-group principal-box tables/rates, and one inherited constant erratum; actual 4D SU(2) Wilson `(CTL)_s`/`(P)`/`(FV-LIM)`/`(RG-LIM)` remain `OPEN`.

---

## 1. Setting and inherited exact formulas

In 2D SU(2) Wilson theory on a torus with spatial cycle of $L_x=2Ns$ links and renormalized inverse lattice spacing $N$, the gauge-invariant spatial Hilbert space has orthonormal basis $\{\chi_j\}_{j\in\frac12\mathbb N_0}$ and transfer eigenvalues $(e_j(\beta))^{L_x}$, where $e_j(\beta)=2I_{2j+1}(\beta)/\beta$ (report §3.1; multiplicity **one** per irrep; the $d_j^2$ overcount was corrected in report §4 and report). Thus the normalized ratio is $(I_{2j+1}/I_1)^{2Ns}$, and
\[
E_j^{(N,s)}=-N\log\Bigl(\frac{I_{2j+1}(\beta_N)}{I_1(\beta_N)}\Bigr)^{2Ns}
=-2N^2s\log\frac{I_{2j+1}(\beta_N)}{I_1(\beta_N)},\qquad
L_{e,N}^{(s)}(t)=\sum_{j\in\Lambda_e}\Bigl(\frac{I_{2j+1}(\beta_N)}{I_1(\beta_N)}\Bigr)^{2tN^2s}.
\]
The tuning is $N^2[-\log(I_2/I_1)]=\sigma$, where $j=\frac12$ is the half-integer (flux) excited state; the integer $j\ge1$ neutral excited sector is $\Lambda_0$, and $\Lambda_1=\frac12\mathbb N_0$ (excluding $j=0$ vacuum). All of this is exact finite-$N$ algebra (`PROVED`, report).

---

## 2. Theorem 1 - exact 2D SU(2) principal-box asymptotic expansion

**Theorem 1 (`PROVED`).** Fix $\sigma,s>0$, $y=j(j+1)$, $\beta_N$ the unique positive solution of $N^2[-\log(I_2/I_1)]=\sigma$. Then as $N\to\infty$:
\[
\beta_N=\frac{3}{2\sigma}N^2+\frac12-\frac{\sigma}{12N^2}-\frac{5\sigma^2}{36N^4}-\frac{317\sigma^3}{2160N^6}+O(N^{-8}), \tag{2.1}
\]
\[
E_j^{(N,s)}=\frac{8\sigma s}{3}y+\frac{8s\sigma^3}{81N^4}y(3-4y)+\frac{16s\sigma^5}{1215N^6}y(27-48y+16y^2)+O_{s,\sigma}\!\left(\frac{j^{8}}{N^8}\right) \tag{2.2}
\]
uniformly for $j\le N^{1/8}$ (in particular for each fixed $j$); and for $e\in\{0,1\}$, $t>0$,
\[
L_{e,N}^{(s)}(t)=L_{e,\infty}^{(s)}(t)+\frac{C_e(t;\sigma,s)}{N^4}+O_{s,\sigma,t}(N^{-6}), \tag{2.3}
\]
with $L_{e,\infty}^{(s)}(t)=\sum_{j\in\Lambda_e}e^{-(8\sigma s t/3)j(j+1)}$ and $C_e$ as in §0.(2). The $N^{-2}$ correction to every fixed level is exactly zero; for $j=\frac12$ (the tuned level) every correction vanishes identically and $E_{1/2}^{(N,s)}=2\sigma s$ for all $N$.

### 2.1 Proof of the exact formal expansion

Use the classical asymptotic expansion $I_\nu(\beta)\sim \frac{e^\beta}{\sqrt{2\pi\beta}}\sum_{k\ge0}(-1)^k a_k(\nu)\beta^{-k}$ with $a_k(\nu)=\prod_{m=1}^k(4\nu^2-(2m-1)^2)/(k!\,8^k)$ (DLMF 10.40.1; standard fixed-order Laplace expansion with remainder bounded by a constant times the first omitted term for $\beta\ge C\nu^2$, see also Olver's error bounds). Writing $u=1/\beta$, $P_\nu(u)=\sum_k (-1)^k a_k(\nu)u^k$, and $h_n(u)=-\log(I_n/I_1)=\log P_1(u)-\log P_n(u)$, exact formal-series arithmetic gives
\[
h_n(u)=\frac{n^2-1}{2}u+\frac{n^2-1}{4}u^2+\bigl[\ldots\bigr]u^3+\cdots.
\]
For the tuned ratio $g(u)=h_2(u)$ one has $g(u)=\frac32u+\frac34u^2+\frac{3}{16}u^3-\frac{9}{16}u^4-\frac{2331}{1280}u^5+\cdots$. Inverting $v=g(u)$ with $v=\sigma/N^2$ gives $u=G(v)=\frac23v-\frac29v^2+\frac19v^3+\frac1{81}v^4+\frac{227}{4860}v^5+\cdots$, hence $\beta=(1/u)=(N^2/\sigma)H(\sigma/N^2)$ with
\[
H(v)=\frac32+\frac12v-\frac1{12}v^2-\frac5{36}v^3-\frac{317}{2160}v^4-\frac{265}{1296}v^5+\cdots,
\]
which gives (2.1). For energies,
\[
\frac{E_j^{(N,s)}}{2s\sigma}=\frac{h_n(u_N)}{g(u_N)}=R_n(u_N),\qquad
R_n(u)=\frac{h_n(u)/u}{g(u)/u}.
\]
Exact series computation gives $R_n(u)=\frac{n^2-1}{3}+r_{n,2}u^2+r_{n,3}u^3+r_{n,4}u^4+\cdots$ with
\[
r_{n,2}=r_{n,3}=-\frac{(n^2-1)(n^2-4)}{81}=\frac{4}{81}y(3-4y),
\quad
r_{n,4}=\frac{8}{1215}y(27-48y+16y^2).
\]
(The equality $r_{n,2}=r_{n,3}$ follows from $h_{n,2}/h_{n,1}=1/2=g_2/g_1$ for every $n$, which cancels the linear term in $R_n(u)$; the coefficient of $u^2$ in $R_n(G(v))$ equals the coefficient of $u^3$ in $R_n(u)$ because $G(v)=\frac23v-\frac29v^2+\cdots$ and one checks the cross terms cancel in $u$-degree.) Composing with $u_N=G(\sigma/N^2)$ and multiplying by $2s\sigma$ gives (2.2). The remainder is controlled by truncating $j\le J_N=\lfloor N^{1/8}\rfloor$ and bounding $j>J_N$ by the elementary Bessel ratio inequality of §4; the resulting tail is $O(e^{-cJ_N^2})=o(N^{-K})$ for every $K$. This proves (2.2)-(2.3) with uniform constants. `PROVED` (using the quoted classical Bessel expansion remainder). ∎

### 2.2 Finite-$N$ certified enclosures (`ctl_cert.py` §3)

The code implements exact formal series (checks all four rational coefficient identities, the tuning series, and $r_{n,k}(n=2)=0$ for $k=1,\dots,4$), plus rigorous interval arithmetic: `I_n(x)` is evaluated by its positive power series with directed rounding and a geometric tail majorant; $\beta_N$ is bracketed by sign-change using exact interval ratio $I_2/I_1$ around the series center; the tuned $j=\frac12$ term is replaced by its exact identity $e^{-2t\sigma s}$. At $\sigma=s=t=1$:
\[
\begin{array}{c|r|r|r|r}
N & L_{0,N}\ \text{interval} & N^4(L_{0,N}-L_{0,\infty}) & L_{1,N}\ \text{interval} & N^4(L_{1,N}-L_{1,\infty})\\ \hline
4 & [0.0048477954,0.0048480103] & [0.0050516,0.0051066] & [0.1353815232,0.1353815271] & [0.00021504,0.00021602]\\
8 & [0.0048292451,0.0048292457] & [0.0048439,0.0048461] & [0.13538073328,0.13538073330] & [0.00020498,0.00020502]\\
16 & [0.00482813559,0.00482813560] & [0.00478798,0.00478886] & [0.1353806863308,0.1353806863310] & [0.00020256,0.00020258]\\
32 & [0.004828067081,0.004828067084] & [0.00477265,0.00477616] & [0.135380683432,0.135380683433] & [0.00020195,0.00020201]
\end{array}
\]
with limits $L_{0,\infty}=0.004828062529\ldots$, $L_{1,\infty}=0.135380683240\ldots$ and $C_0=0.004769746111\ldots$, $C_1=0.000201779499\ldots$. The $N^4$ differences converge monotonically toward $C_e$ at rate $O(N^{-2})$, matching (2.3). The threshold computation gives $s_*\in[2.122598915422100832673,2.122598915422100832682]$; the inherited printed value `2.122598951` is off by $3.56\times10^{-8}$ (`ERRATUM`, earlier working reports; report prints the correct `2.122598915422`). All other inherited constants $c=1/8192$, $\delta=1.2207776338377108\times10^{-4}$, $\log(1/\delta)=9.010852311502$ are confirmed.

---

## 3. Theorem 2 - uniform exponential tightness and all-$t$ control

**Lemma 2 (`PROVED`/quoted standard Bessel bounds).** For $x\ge1$ and $n\ge1$,
\[
\frac{I_n(x)}{I_0(x)}\le e^{-n^2/[2(x+n)]},\qquad \frac{I_0(x)}{I_1(x)}\le e^{1/x}.
\]
(These are the standard Bessel ratio inequalities used in report (3.9); their consequence is checked numerically on a grid there and re-checked in `ctl_cert.log`.) Consequently
\[
E_{e,j}^{(N,s)}=-2N^2s\log\frac{I_n(\beta_N)}{I_1(\beta_N)}
\ge 2N^2s\left[\frac{n^2}{2(\beta_N+n)}-\frac1{\beta_N}\right],\qquad n=2j+1. \tag{3.1}
\]

**Theorem 2 (`PROVED`).** For every $\sigma,s,t>0$ there is an explicit constant $C(t,\sigma,s)<\infty$ such that for all $N\ge1$, $e\in\{0,1\}$,
\[
L_{e,N}^{(s)}(t)\le C(t,\sigma,s),\qquad
\sum_{j:\,E_{e,j}^{(N,s)}\ge R}e^{-tE_{e,j}^{(N,s)}}\le e^{-tR/2}C(t/2,\sigma,s)\quad(\forall R\ge0). \tag{3.2}
\]
In particular `(U)` holds uniformly in $N$, and Theorem 1 gives `(CTL)_s` for every $t>0$ and the no-escape/infinite-atom property `(P)` in this 2D model.

**Proof.** By (2.1), for every fixed $\sigma$ there is $N_0(\sigma)$ such that for $N\ge N_0$,
\[
\frac1\sigma\le\frac{\beta_N}{N^2}\le\frac4\sigma. \tag{3.3}
\]
Fix $N\ge N_0$ and write $n=2j+1$. If $n\le\beta_N$, then $2(\beta_N+n)\le4\beta_N$ and (3.1) gives
\[
E\ge 2N^2s\Bigl[\frac{n^2}{4\beta_N}-\frac1{\beta_N}\Bigr]
\ge 2N^2s\Bigl[\frac{\sigma n^2}{16N^2}-\frac{\sigma}{N^2}\Bigr]
=\frac{\sigma s n^2}{8}-2\sigma s.
\]
If $n>\beta_N$, then $2(\beta_N+n)\le4n$, so (3.1) gives
\[
E\ge 2N^2s\Bigl[\frac n4-\frac1{\beta_N}\Bigr]\ge \frac{s n}{2}-2\sigma s
\quad(N^2\ge1).
\]
Thus for all $j\ge1$ and $N\ge N_0$, with $n=2j+1$,
\[
E_{e,j}^{(N,s)}\ge \min\Bigl(\frac{\sigma s n^2}{8},\,\frac{s n}{2}\Bigr)-2\sigma s. \tag{3.4}
\]
Summing over the relevant parity subset of $n$ gives the bound with
\[
C(t,\sigma,s)=e^{2t\sigma s}\sum_{n\ge1}e^{-t\min(\sigma s n^2/8,\,s n/2)}<\infty. \tag{3.5}
\]
For $N<N_0$ each $L_{e,N}(t)$ is finite (finite $N$, trace-class transfer operator); taking the maximum over the finite set $1\le N<N_0$ and (3.5) proves the first inequality of (3.2). The second follows from $e^{-tE}=e^{-(t/2)E}e^{-(t/2)E}\le e^{-tR/2}e^{-(t/2)E}$ whenever $E\ge R$, then summing and applying the first bound at $t/2$. ∎

The majorant (3.5) is explicit and Bessel-free: at $\sigma=s=t=1$ its value is $2.9595\ldots$, and the certified interval code verifies the bound's tail terms are negligible. This makes the tightness/tail machinery of `(CTL)_s ⇔ (U)+(V)` (earlier working reports) fully explicit in the 2D SU(2) benchmark, with $O(N^{-4})$ finite-cutoff error from Theorem 1.

---

## 4. Theorem 3 - exact 2D finite-group principal-box spectra and rates

For a finite group $G$ with a real central class function $\phi:G\to[-1,1]$ (e.g. $\phi=\operatorname{Re}\chi_f/d_f$ for a faithful real representation), put $w_\beta(g)=e^{\beta\phi(g)}$ and character coefficients
\[
c_\rho(\beta)=\frac1{|G|}\sum_{g\in G}w_\beta(g)\,\overline{\chi_\rho(g)},\qquad
\lambda_\rho(\beta)=\frac{c_\rho(\beta)}{d_\rho}.
\]
On a spatial cycle of $L_x=2Ns$ links the normalized transfer eigenvalues are $(c_\rho/d_\rho)^{L_x}$, one per irrep (class-function space), so with $r_\rho=\lambda_\rho/\lambda_{\mathrm{triv}}$ and $g_\rho(u)=-\log r_\rho$,
\[
E_\rho^{(N,s)}=2N^2s\,g_\rho(u_N).
\]
Principal tuning fixes a lightest nontrivial irrep $\rho_*$ by $N^2g_{\rho_*}(u_N)=\sigma$, hence $E_{\rho_*}^{(N,s)}=2\sigma s$ exactly for all $N$. If the maximum of $\phi$ is attained only at $e$, write $\Delta(g)=1-\phi(g)$, $u=e^{-\beta/q}$ with $q\Delta(g)\in\mathbb Z_{\ge0}$; the first non-identity shell $S_1=\{g\ne e:\Delta(g)=\Delta_1\}$ gives
\[
g_\rho(u)=A_\rho u^{m}+O(u^{m'}),\qquad
A_\rho=\sum_{g\in S_1}\Bigl(1-\frac{\operatorname{Re}\chi_\rho(g)}{d_\rho}\Bigr)\ge0,
\quad m=q\Delta_1. \tag{4.1}
\]
Thus $u_N\sim(\sigma/(A_{\rho_*}N^2))^{1/m}$, and the rate of approach to the finite limit spectrum is governed by the next shell/order.

**Theorem 3 (`PROVED`; finite groups).** For every fixed finite group $G$ and $\phi$ as above, the principal-tuned trace $L_N(t)=\sum_{\rho\ne\mathrm{triv}}e^{-tE_\rho^{(N,s)}}$ converges for every $t>0$ to a finite sum over at most $|\operatorname{Irr}(G)|-1$ atoms (so `(CTL)_s` holds, while `(P)` fails by finite rank, and all finite cuts are exact rational/algebraic functions of $u$). The exact limits, expansions and rates for the tested nonabelian groups are:
- **$S_3$** ($\phi=\chi_{\rm std}/2$, $q=2$, $u=e^{-\beta/2}$): $r_{\rm std}=(1-u^3)/(1+3u^2+2u^3)$, $r_{\rm sign}=(1-3u^2+2u^3)/(1+3u^2+2u^3)$; $g_{\rm std}=3u^2+3u^3-\frac92u^4+\cdots$, $g_{\rm sign}=6u^2+O(u^5)$. Hence $E_{\rm std}=2s\sigma$ exactly and $E_{\rm sign}=4s\sigma-4s\sigma\sqrt{\sigma/3}\,N^{-1}+O(N^{-2})$, i.e. trace rate $N^{-1}$.
- **$D_4$ and $Q_8$** (faithful 2D rep, $q=1$, $u=e^{-\beta}$; their class data/character tables give identical series): $D=1+6u+u^2$; $r_{\rm std}=(1-u^2)/D$, $r_{1D}=(1-2u+u^2)/D$ (three 1D irreps), $g_{\rm std}=6u-16u^2+\cdots$, $g_{1D}=8u-16u^2+\cdots$. Hence $E_{\rm std}=2s\sigma$ and $E_{1D}=\frac83s\sigma+\frac{8s\sigma^2}{27N^2}+O(N^{-4})$, trace rate $N^{-2}$.
- **$A_4$** ($\phi=\chi_3/3$, $q=3$, $u=e^{-\beta/3}$): $D=1+8u^3+3u^4$; $r_3=(1-u^4)/D$, $r_{1'}=r_{1''}=(1-4u^3+3u^4)/D$; $g_3=8u^3+4u^4+\cdots$, $g_{1'}=12u^3+O(u^6)$. Hence $E_3=2s\sigma$ and $E_{1'}=3s\sigma-\frac32s\sigma(\sigma/8)^{1/3}N^{-2/3}+O(N^{-2})$, trace rate $N^{-2/3}$.
- **Abelian exact cases:** $\mathbb Z_2$: $r=\tanh\beta$, tuning fixes $E=2s\sigma$ for all $N$; $\mathbb Z_3$: $r=(1-v)/(1+2v)$ with $v=e^{-3\beta/2}$ and both nontrivial irreps equal, so $L_N(t)=2e^{-2t\sigma s}$; $\mathbb Z_4$: $r_1=(1-u)/(1+u)$, $r_2=r_1^2$, so $L_N(t)=2e^{-2t\sigma s}+e^{-4t\sigma s}$. All three are **$N$-independent after tuning** (rate none).
The code verifies the rational series, limits and rate constants: at $\sigma=s=1$, $(4s\sigma-E_{\rm sign})N/(4s\sigma\sqrt{\sigma/3})\to1$ ($0.99827$ at $N=1000$), $(E_{1D}-8/3)N^2/(8/27)\to1$ ($1.0000002$ at $N=1000$), and $(3-E_{1'})N^{2/3}/(3/4)\to1$ ($0.99658$ at $N=1000$).

**Proof.** The character Fourier expansion and transfer formula are finite algebra (`PROVED`). The function $\phi$ has strict maximum at $e$ for each listed faithful rep, so $c_\rho(\beta)/c_{\rm triv}(\beta)=[1+\sum_{g\ne e}e^{-\beta\Delta(g)}\bar\chi_\rho(g)/d_\rho]/[1+\sum_{g\ne e}e^{-\beta\Delta(g)}]$, and the first shell expansion (4.1) follows by expanding the denominator and taking $-\log$. Substituting the tuning solution $u_N$ yields the displayed limits and rates. Exact rational series and high-precision checks are in `ctl_cert.py` §2. ∎

**Consequence for C03 lemmas.** Fixed finite groups give exact examples where principal tuning has $\beta_N\to\infty$ and `(CTL)_s` holds with all finite-rank obstructions: `(P)` fails; `(FV-LIM)` spectral discreteness is automatic; and UV-tail convergence is absent (finite rank). The rate table shows sub-leading shell arithmetic can slow convergence to $N^{-2/3}$ ($A_4$) or $N^{-1}$ ($S_3$) even though the leading gap is $O(u)$, and the SU(2) continuous group has an exact $N^{-2}$ cancellation to $N^{-4}$. These are reduced 2D models, not 4D Wilson models.

---

## 5. 3D / red-team / audit notes

- **3D/2+1D systems:** exact finite-matrix/KS models (report `CTL_TOYS`; 2+1D $\mathbb Z_2$ exact transfer matrices, 3D spatial $\mathbb Z_2$ Kasteleyn-Susskind on $2^3$ with dimension $131072$) realize all mechanisms: confined total escape, critical infinite-atom convergence, and deconfined finite-atom limits ($X\to\log4$ in 2+1D $\mathbb Z_2$, $X\to\log8$ in 3D spatial $\mathbb Z_2$). Their data are `NUMERICAL`/`QUOTE`, not re-certified here; they complement Theorems 1-3 and show no 4D obstruction follows from these testbeds.
- **Red-team:** (i) Theorem 1's remainder relies on the classical fixed-order Bessel asymptotic with uniform error; finite-$N$ intervals independently certify $N=4,8,16,32$ and do not assume the asymptotic. (ii) `(CTL)_s` alone does not imply `(P)` (escape examples earlier working reports); the 2D SU(2) $N^{-4}$ expansion plus infinite-atom tail establishes the stronger 2D no-escape statement, while all finite groups fail `(P)`. (iii) Finite trace samples at finitely many $t$ cannot certify a limit without rank control (PTE(4,3)/Thue-Morse barrier, report); our exact analytic theorem is not inferred from the finite table. (iv) True $s_*$ erratum above; no 4D claim. (v) Decimal transcendentals in interval code use guarded precision plus inflation; Bessel series use directed rounding directly.
- **Consumer bridge:** Theorem 1 supplies exact convergence rates and certified finite-torus/principal-box constants for the 2D SU(2) benchmark used by C03/earlier working reports; Theorem 2 supplies explicit `(U)`-tightness constants for the `(CTL)_s ⇔ (U)+(V)` architecture; Theorem 3 supplies exact finite-group principal-box testbeds for C03/C04/C22, with exact rational spectra and rate classification. All actual 4D inputs remain `OPEN`.

---

## 6. Reproducibility

From the slot directory, `python3 ctl_cert.py > ctl_cert.log` runs in pure Python 3 stdlib (deterministic; reads no files; Decimal guarded interval arithmetic + Fraction formal series). It prints PASS/FAIL lines for: formal SU(2) series identities, finite-group rational series/limits/rates, interval Bessel enclosures, `s*` interval, trace intervals at $N=4,8,16,32$, exact $\mathbb Z_2,\mathbb Z_3,\mathbb Z_4$ traces, and the uniform majorant. **Status: 36 PASS / 0 FAIL** after the final check (see `ctl_cert.log`).

**Ledger.**

| Item | Label | Where |
|---|---|---|
| 2D SU(2) tuning/energy/trace expansion (2.1)-(2.3), $N^{-2}$ cancellation, exact tuned level | `PROVED` (classical Bessel expansion + formal series) | §2; `ctl_cert.py` §1 |
| Certified finite-$N$ enclosures $N=4,8,16,32$, $L_\infty$, $C_e$, $s_*$ interval | `PROVED` finite interval certificates | §2.2; `ctl_cert.py` §3 |
| Uniform exponential tightness majorant (3.2), explicit $C(t,\sigma,s)$ | `PROVED` (standard Bessel ratio bounds) | §3 |
| Exact 2D finite-group spectra/rates for $S_3,D_4,Q_8,A_4,\mathbb Z_2,\mathbb Z_3,\mathbb Z_4$ | `PROVED` + exact rational/numerical checks | §4; `ctl_cert.py` §2 |
| Erratum: printed $s_*=2.122598951$ vs true $2.1225989154221008\ldots$ | `ERRATUM`/certified interval | §2.2; `ctl_cert.log` |
| 3D/2+1D testbed mechanisms (confined/critical/deconfined) | `QUOTE`/`NUMERICAL` (report) | §5 |
| Actual 4D SU(2) Wilson `(CTL)_s`, `(P)`, `(FV-LIM)`, `(RG-LIM)`, `(B_tun)`, `E` | **`OPEN`** | no 4D proof/counterexample |

**Final one-line status.** Certified sharp 2D SU(2) principal-box asymptotics with exact $N^{-4}$ cancellation, explicit uniform exponential tightness, and exact finite-group principal-box spectra with rates $N^{-1},N^{-2},N^{-2/3}$ (plus exact $\mathbb Z_2,\mathbb Z_3,\mathbb Z_4$) are proved and interval-checked, with one inherited $s_*$ erratum; actual 4D SU(2) Wilson target statements remain `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
