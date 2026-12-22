# TRACE_POSITIVITY - Sharp pure-positivity/multiplicity inequalities for the principal trace \(X(s)\), extremal spectra, gap/flux thresholds, and the exact Wilson input

**Labels:** `QUOTE`, `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `CONJECTURE`; unresolved dynamics marked **OPEN**.

---

## 0. Verdict at a glance

1. **Exact principal-trace dictionary (`QUOTE`/`PROVED-CONDITIONAL` on (P)).** In the principal fixed-physical-box setup of `PRINCIPAL_BOX_ATTACK` (spatial torus side \(2s\), time extent \(s\), pinned aspect \(2:2:2:1\)),
   \[
   X(s)=\log\bigl(1+\theta(s)\bigr),\qquad
   \theta(s)=\sum_{j\ge1}e^{-sE_j}=z(s)+\varphi(s),
   \]
   with \(z\) the zero-flux excited trace and \(\varphi\) the trace over all seven nonzero \(\mathbb Z_2^3\)-centre flux sectors. Put
   \[
   c:=\frac1{8192},\qquad \delta:=e^c-1=1.2207776338377108\times10^{-4},\qquad
   L:=\log\frac1\delta=9.010852311502\ldots
   \]
   Then **exactly** \(X(s)\le c\iff\theta(s)\le\delta\). With \(q:=\varphi/(1+z)\) and \(p_e:=Z_e/(1+\theta)\), one has the exact identities
   \[
   1+\theta=(1+z)(1+q),\quad p_0=\frac1{1+q},\quad
   r_k:=p_0+\sum_{e\ne0}(-1)^{k\cdot e}p_e=1-2\!\!\sum_{e:\,k\cdot e=1}\!\!p_e\quad(k\ne0),
   \]
   \[
   p_0=\frac18\sum_k r_k,\qquad
   S:=\sum_{k\ne0}(1-r_k)=8(1-p_0)=\frac{8q}{1+q},\qquad
   q=\frac{S}{8-S}.
   \]

2. **Sharp pure-positivity simplex under \(X\le c\) (`PROVED`).** If \(\theta\le\delta\), then all of the following are sharp:
   \[
   0\le z,\varphi\le\delta,\quad z+\varphi\le\delta,\quad
   0\le q\le\delta,\quad \frac1{1+\delta}\le p_0\le1,\quad
   0\le p_e\le\frac{\delta}{1+\delta}\ (e\ne0),
   \]
   \[
   Z_0\in[1,1+\delta],\quad Z_e\in[0,\delta],\quad
   r_k\ge r_{\min}:=\frac{1-\delta}{1+\delta}=0.9997558742755549\ldots\quad(k\ne0),
   \]
   \[
   S=\sum_{k\ne0}(1-r_k)\le\frac{8\delta}{1+\delta},\qquad
   \sum_{k\ne0}(1-r_k)\ \text{is exact for }q=\frac{S}{8-S}.
   \]
   These bounds use only positivity of the eight centre blocks (plus trace class/simple Perron vacuum).

3. **Sharp twist-vs-neutral trade-off and the strict \(r_{\min}/r_{\rm all}\) window (`PROVED`).** If \(z\le Z\) and all seven twist ratios satisfy \(r_k\ge1-\varepsilon\) (with \(0\le Z\le\delta\)), then
   \[
   q\le q^*(\varepsilon):=\frac{7\varepsilon}{8-7\varepsilon},\qquad
   \theta\le\frac{8Z+7\varepsilon}{8-7\varepsilon},\qquad
   X\le c\ \Longleftarrow\ Z+\frac{7(1+\delta)}{8}\varepsilon\le\delta. \tag{0.1}
   \]
   The condition is necessary and sufficient for the implication in the scalar data class \((z\le Z,\ r_k\ge1-\varepsilon)\) and is sharp (seven equal flux sectors; strictly positive kernel). At \(Z=0\),
   \[
   r_{\rm all}:=1-\frac{8\delta}{7(1+\delta)}=\frac{7-\delta}{7(1+\delta)}=0.9998604995860314\ldots .
   \]
   Thus \(r_{\min}=0.9997558743\ldots<r_{\rm all}=0.9998604996\ldots\) is a strict window. Every value \(r\in[r_{\min},r_{\rm all})\) is compatible with \(X>c\): the seven-equal convolution spectrum with \(w=(1-r)/(1+7r)\) has all twists \(=r\) and
   \[
   \theta=q=7w=\frac{7(1-r)}{1+7r}>\delta\quad(r<r_{\rm all}).
   \]
   At the lower endpoint \(r=r_{\min}\), \(\theta=7\delta/(4-3\delta)=2.136556\times10^{-4}>\delta\). Hence “all twists \(\ge r_{\min}\)” is necessary but **not sufficient**; \(r_{\rm all}\) (plus neutral control) is the sharp sufficient all-twist threshold. Conversely \(q\le q_0\) implies \(r_k\ge(1-q_0)/(1+q_0)\) for every \(k\ne0\), sharp at one flux sector.

4. **Sharp time-power / multiplicity inequalities (`PROVED`).** Let \(\theta(t)=\sum_{j\ge1}e^{-tE_j}\) have excited multiplicity (rank) \(R\in\mathbb N\cup\{\infty\}\). For \(t,s>0\):
   \[
   0<\alpha:=\frac ts\le1:\qquad
   \theta(s)^\alpha\le\theta(\alpha s)\le R^{1-\alpha}\theta(s)^\alpha\quad(R<\infty),
   \]
   \[
   p:=\frac ts\ge1:\qquad
   R^{1-p}\theta(s)^p\le\theta(ps)\le\theta(s)^p\quad(R<\infty).
   \]
   Both sides are sharp: equal weights for the upper/alpha and lower/p bounds, rank one for the lower/alpha and upper/p bounds. Under \(X(s)\le c\) (\(\theta(s)\le\delta\)):
   \[
   \theta(\alpha s)\le R^{1-\alpha}\delta^\alpha,\qquad
   \theta(ps)\le\delta^p,\qquad
   R_{\rm eff}(s):=\frac{\theta(s)^2}{\theta(2s)}\le R\ \ (\text{and }R_{\rm eff}\ge1).
   \]
   If in addition \(\theta(s)=\delta\), then \(R^{1-p}\delta^p\le\theta(ps)\le\delta^p\).

5. **Sharp counting/multiplicity and profile thresholds (`PROVED`).** Let \(N_s(E):=\#\{j\ge1:E_j\le E\}\). Then
   \[
   \theta(s)=s\int_0^\infty e^{-sE}N_s(E)\,dE,\qquad
   X(s)\le c\ \Longleftrightarrow\ \theta(s)\le\delta
   \]
   implies the sharp pointwise counting bound
   \[
   N_s(E)\le\lfloor\delta\,e^{sE}\rfloor,\qquad\text{equivalently}\qquad
   sE_{(j)}\ge L+\log j
   \]
   for the ordered energies \(E_{(1)}\le E_{(2)}\le\cdots\) (counted with multiplicity). Each \(j\)-bound is attained by the rank-\(j\) positive kernel below; no single spectrum can saturate two distinct thresholds simultaneously. If \(N_s(E)\le F(E)\) for a nondecreasing integer step function with jumps \(m_l\) at \(\alpha_l\), then
   \[
   \theta(s)\le\sum_l m_l e^{-s\alpha_l}=s\int_0^\infty e^{-sE}F(E)\,dE,
   \]
   with equality by placing \(m_l\) states at each \(\alpha_l\). Consequences:
   - **Gap + finite rank \(R\):** \(\theta(s)\le R e^{-s\gamma}\) if all energies \(\ge\gamma\); sufficient and sharp condition \(s\gamma\ge L+\log R\).
   - **Power-law multiplicity:** if \(E_{(j)}\ge\gamma+(\alpha/s)\log j\) with \(\alpha>1\), then \(\theta(s)\le e^{-s\gamma}\zeta(\alpha)\); sharp sufficient condition \(s\gamma\ge L+\log\zeta(\alpha)\).
   - **Subexponential density:** if \(E_j\ge\gamma\) and \(N_s(E)\le A e^{\beta sE}\) for \(E\ge\gamma\), \(0\le\beta<1\), then
     \[
     \theta(s)\le\frac{A}{1-\beta}e^{-(1-\beta)s\gamma},
     \qquad\text{sufficient: }(1-\beta)s\gamma\ge L+\log\frac{A}{1-\beta};
     \]
     the constant is sharp as a supremum over fine staircases.
   - **Why the pointwise bound cannot be integrated back:** substituting \(N_s(E)\le\delta e^{sE}\) into the Laplace identity gives \(s\int e^{-sE}\delta e^{sE}dE=+\infty\), so the pointwise sharp bound alone does not prove a trace bound; one needs a finite profile or \(\beta<1\).
   - **Short-time trace + gap LP:** if \(t_0<s\), all excited energies \(\ge\gamma\), and \(\theta(t_0)\le\Theta\), then with \(u=e^{-\gamma t_0}\), \(k=s/t_0>1\), \(M=\lfloor\Theta/u\rfloor\), \(r=\Theta-Mu\),
     \[
     \theta(s)\le A^*(\Theta,u,k):=M u^k+r^k\le\Theta e^{-\gamma(s-t_0)},
     \]
     sharp at \(M\) modes at the gap cap \(u\) plus one residual \(r\). With \(m\) modes known at the cap and remaining shorter-time trace \(\Theta'\), replace \(A^*\) by \(m u^k+A^*(\Theta',u,k)\).

6. **Sharp gap/flux thresholds under \(X(s)\le c\) (`PROVED`; sharpness `PROVED`/`COUNTEREXAMPLE`).** Put \(\Delta=\min_{j\ge1}E_j\), \(\Delta_0=\min_{j\ge1}E_{0,j}\), \(\Delta_{\rm flux}=\min_{e\ne0,j}E_{e,j}\). Under \(X\le c\):
   \[
   s\Delta\ge L,\qquad s\Delta_0\ge L,\qquad s\Delta_{\rm flux}\ge L.
   \]
   With multiplicity \(m\) at the relevant minimum:
   \[
   s\Delta\ge L+\log m,\quad s\Delta_0\ge L+\log m_0,\quad s\Delta_{\rm flux}\ge L+\log m_{\rm flux}.
   \]
   Numerically \(L=9.010852\), \(L+\log2=9.703999\), \(L+\log3=10.109465\), \(L+\log7=10.956762\). All are sharp. The factor \(7\) for the flux gap is **not** a consequence of \(\Delta_{\rm flux}=\min_e E_{e,0}\) alone: it requires \(m_{\rm flux}\ge7\) (e.g. all seven nonzero sectors have a bottom state at the common minimum). One flux state at \(sE=10>L\) with all other flux sectors high has \(X=4.54\times10^{-5}<c\) and \(s\Delta_{\rm flux}=10<L+\log7\); seven equal flux states at \(10\) have \(X=3.18\times10^{-4}>c\). This matches the correction in `ZERO_FLUX_TRACE` Remark 1.3a / `RESULTS.md` errata. Sector by sector, every nonempty flux sector has bottom energy \(\ge L/s\), but the minimum over sectors can be attained in one sector only.

7. **Extremal spectra and explicit positive kernels (`PROVED`; finite matrices).** Sharpness is witnessed by strictly positive stochastic kernels with simple Perron eigenvalue \(1\):
   - Neutral degenerate rank \(R\): \(T_R(\rho)=\frac{1-\rho}{R+1}J_{R+1}+\rho I_{R+1}\) has eigenvalues \(1,\rho,\dots,\rho\), all entries positive for \(0<\rho<1\), and realizes \(\theta=R\rho\) (gap \(\gamma=-\frac1s\log\rho\)), all twists \(=1\). Choosing \(\rho=\delta/R\) attains \(X=c\); choosing \(\gamma>L/s\) with \(R>\delta e^{s\gamma}\) violates \(X\le c\).
   - Single flux sector: on \(\mathbb Z_2^3\), \(K_{\rm single}(w)_{x,y}=\frac18(1+w\chi_{e_0}(x-y))\) is strictly positive for \(0<w<1\), eigenvalues \(1\) and \(w\) in one nonzero sector (zeros elsewhere). At \(w=\delta\) it attains \(X=c\), \(q=\delta\), and twists \(r_{\min}\) on four \(k\)'s and \(1\) on three.
   - Seven equal flux sectors: \(K_7(w)_{x,y}=k(x-y)\) with \(k(0)=\frac{1+7w}{8}\), \(k(x\ne0)=\frac{1-w}{8}\) is strictly positive, eigenvalues \(1\) and \(w\) with multiplicity seven. It realizes \(q=7w\), all twists equal to \((1-w)/(1+7w)\). At \(w=\delta/7\) it gives \(X=c\) and \(r_k=r_{\rm all}\); at \(w=\delta/(4-3\delta)\) it gives \(r_k=r_{\min}\) and \(X>c\).
   - Mixed neutral/flux trade-off: tensor \(T_1(u)\otimes K_7(w)\) (or \(T_1(u)\otimes K_{\rm single}(w)\)) is strictly positive with simple Perron \(1\), realizes exact neutral trace \(z=Z\) and the boundary of (0.1) at equality.
   - Staircases/infinite profiles are realized by positive trace-class diagonal operators with simple Perron vacuum and approximated by strictly positive kernels by small positivity-improving perturbation (Weyl continuity); sharpness of profile/density bounds is as a supremum.

8. **What positivity alone cannot do (`COUNTEREXAMPLE`) and exact Wilson input.** At \(s=1\):
   - Gap alone (even \(\gamma=10>L=9.010852\)): \(M=3\) neutral modes at \(E=10\) give \(\theta=3e^{-10}=1.3620\times10^{-4}>\delta\), \(X=1.362\times10^{-4}>c\), all twists \(=1\); \(M=2\) passes (\(M^*=\delta e^{10}=2.68894\ldots\)).
   - Multiplicity at the gap alone: one state at \(E=10\) plus two states at \(E=10.1\) gives \(M_{\rm at\,gap}=1\) and \(\theta=1.2756\times10^{-4}>\delta\), \(X>c\).
   - Twists alone / twists + gap: ten neutral modes at \(E=1\) have all twists \(=1\) and \(X=1.543>c\); three neutral modes at \(E=10\) have gap \(>L\) and all twists \(=1\) yet fail. Even all twists at \(r_{\min}\) can fail (`C4`).
   - Flux gap alone: one flux state at \(E=10\) passes while \(\Delta_{\rm flux}=10<L+\log7\); factor 7 requires multiplicity/occupancy input.
   - Reflection positivity/positivity identities give no uniform upper bound on \(\theta\) or lower bound on gaps.
   The exact Wilson input needed is therefore a **cutoff-uniform dynamical heat-trace/density input at one fixed physical box \(s\)** (pinned aspect \(2:2:2:1\)), e.g. \(\theta_N(s)\le\delta\) for all large \(N\), or a sharp profile/certificate of §5. Under (P), this is equivalent to a certified continuum bound \(X_{\rm cont}(s)<c\). None of these is supplied by positivity, reflection positivity, strong-coupling expansions, or UV Balaban/Smith estimates; for actual 4D SU(2) along \(\beta_N(h)\to\infty\) this remains **OPEN**.

---

## 1. Principal trace, centre decomposition, and pure-positivity simplex

### 1.1 Setting and exact identities

Use the principal scaling of `PRINCIPAL_BOX_ATTACK` (`QUOTE`/`PROVED-CONDITIONAL` on (P)): fix \(s>0\), \(a_N=1/N\), spatial lattice side \(2Ns\) (physical \((2s)^3\)), time extent \(T_N=Ns\) (physical \(s\)), and tune \(\beta_N\to\infty\) along the asymptotic-freedom trajectory. Let \(R_{N,s}=T_{(2T_N)^3}(\beta_N)/\|T_{(2T_N)^3}(\beta_N)\|\) have eigenvalues \(1=r_0\ge r_1\ge\cdots\ge0\), and set \(E_j^{(N,s)}=-N\log r_j\) (vacuum subtracted). Then with \(s_N=T_N/N=s+O(1/N)\),
\[
X_N(s)=\log\operatorname{Tr}R_{N,s}^{T_N}
=\log\Bigl(1+\sum_{j\ge1}e^{-s_NE_j^{(N,s)}}\Bigr)
=\log\bigl(1+\theta_N(s)\bigr). \tag{1.1}
\]
Absorb floors into \(s_N\) below and write \(s\); all algebra holds verbatim at finite \(N\) with \(s_N\). For fixed \(s\), under the continuum spectral convergence (P) of `PRINCIPAL_BOX_ATTACK`, \(X_N(s)\to X_{\rm cont}(s)=\log(1+\sum_{j\ge1}e^{-sE_j(s)})\) (`PROVED-CONDITIONAL` on (P)).

Put
\[
c:=\frac1{8192},\qquad \delta:=e^c-1,\qquad L:=\log(1/\delta). \tag{1.2}
\]
Numerically (`NUMERICAL`):
\[
c=0.0001220703125,\qquad
\delta=0.000122077763383771\ldots,\qquad
L=9.010852311502\ldots .
\]
Because \(t\mapsto\log(1+t)\) is strictly increasing,
\[
X(s)\le c\iff \theta(s)\le\delta. \tag{1.3}
\]

The centre group is \(Z(G)=\mathbb Z_2\) (SU(2)), \(K=(\mathbb Z_2)^3\), \(M=8\). On the spatial torus, the commuting twist unitaries \(\mathsf C_k\) decompose the gauge-invariant Hilbert space into eight electric-flux sectors \(e\in K\) with spectral traces
\[
Z_e(s):=\sum_{j\ge0}e^{-sE_{e,j}(s)}\ge0,\qquad
Z_0(s)=1+z(s),\qquad \theta(s)=\sum_{e\ne0}Z_e(s)+z(s)=z(s)+\varphi(s).
\]
Here \(E_{0,0}(s)=0\) is the simple vacuum and \(E_{e,j}>0\) for \((e,j)\ne(0,0)\). Set
\[
p_e(s):=\frac{Z_e(s)}{1+\theta(s)},\quad p_0=\frac{1+z}{1+z+\varphi},\quad
q(s):=\frac{\varphi(s)}{1+z(s)}\ge0,\quad
Q=1+q,
\]
\[
r_k(s):=\frac{\operatorname{Tr}(\mathsf C_k e^{-sH})}{\operatorname{Tr}(e^{-sH})}
=\sum_{e\in K}(-1)^{k\cdot e}p_e\qquad(k\in K),
\]
with \(r_0=1\). Then the following identities are exact (`PROVED`; same Walsh-Hadamard algebra as `ZERO_FLUX_TRACE` Proposition 1.1):
\[
\sum_{e\in K}p_e=1,\qquad p_0=\frac18\sum_{k\in K}r_k=\frac1{1+q},\qquad
1+\theta=(1+z)(1+q),\qquad X=\log(1+z)+\log(1+q), \tag{1.4}
\]
\[
r_k=1-2\sum_{e:\,k\cdot e=1}p_e\quad(k\ne0),\qquad
S:=\sum_{k\ne0}(1-r_k)=8(1-p_0)=\frac{8q}{1+q},\qquad q=\frac{S}{8-S}. \tag{1.5}
\]
Also the inverse Fourier formula gives
\[
p_e=\frac18\sum_{k\in K}(-1)^{k\cdot e}r_k. \tag{1.6}
\]

### 1.2 Theorem 1.1 - Sharp pure-positivity simplex under \(\theta\le\delta\) (`PROVED`)

Suppose \(z,\varphi\ge0\), \(z+\varphi\le\delta\), and \(p_e\ge0\), \(\sum_ep_e=1\) with \(p_0=1/(1+q)\), \(q=\varphi/(1+z)\) (equivalently any positive centre-graded trace data with \(\theta\le\delta\)). Then:

1. **Neutral/flux simplex.**
   \[
   0\le z\le\delta,\qquad 0\le\varphi\le\delta,\qquad z+\varphi\le\delta,\qquad
   0\le q\le\delta, \tag{1.7}
   \]
   \[
   \frac1{1+\delta}\le p_0\le1,\qquad
   0\le p_e\le p_{\rm flux}:=\frac{\varphi}{1+\theta}\le\frac{\delta}{1+\delta}\quad(e\ne0), \tag{1.8}
   \]
   \[
   Z_0=1+z\in[1,1+\delta],\qquad 0\le Z_e\le\delta\quad(e\ne0). \tag{1.9}
   \]
   All bounds are sharp on the simplex \(z,\varphi\ge0,\ z+\varphi\le\delta\); the vertices are \((z,\varphi)=(\delta,0),(0,\delta),(0,0)\).

2. **Twist identities and individual bound.** For every \(k\ne0\),
   \[
   r_k=1-2\sum_{e:\,k\cdot e=1}p_e\ge1-2p_{\rm flux}\ge\frac{1-\delta}{1+\delta}=:r_{\min}, \tag{1.10}
   \]
   and
   \[
   0\le S=\sum_{k\ne0}(1-r_k)=\frac{8q}{1+q}=\frac{8\varphi}{1+\theta}\le\frac{8\delta}{1+\delta}. \tag{1.11}
   \]
   Both are sharp: one flux sector carrying total excited weight \(\delta\) (and no neutral excitations) gives \(q=\delta\), \(S=8\delta/(1+\delta)\), and \(r_k=r_{\min}\) for the four \(k\) with \(k\cdot e=1\), \(r_k=1\) for the three with \(k\cdot e=0\).

3. **Twists from \(q\).** If \(q\le q_0\), then for every \(k\ne0\),
   \[
   r_k\ge\frac{1-q_0}{1+q_0},\qquad S\le\frac{8q_0}{1+q_0}, \tag{1.12}
   \]
   sharp (one flux sector, equality \(q=q_0\) for the bound on \(r_k\); for \(S\) any distribution with total \(q_0\) saturates \(S=8q_0/(1+q_0)\)).

4. **Flux/twist bounds from all twists.** If \(r_k\ge1-\varepsilon\) for all \(k\ne0\) (with \(0\le\varepsilon<1\)), then
   \[
   p_0\ge1-\frac{7\varepsilon}{8},\qquad
   q\le q^*(\varepsilon):=\frac{7\varepsilon}{8-7\varepsilon},\qquad
   p_e\le\frac{\varepsilon}{2}\quad(e\ne0). \tag{1.13}
   \]
   If moreover \(z\le Z\) (with \(0\le Z\le\delta\)), then
   \[
   \theta=z+(1+z)q\le Z+(1+Z)q^*(\varepsilon)
   =\frac{8Z+7\varepsilon}{8-7\varepsilon}. \tag{1.14}
   \]
   Consequently
   \[
   X\le c\quad\Longleftarrow\quad
   Z+\frac{7(1+\delta)}{8}\varepsilon\le\delta,\qquad
   Z\le\delta. \tag{1.15}
   \]
   In particular, for \(Z=0\),
   \[
   r_k\ge1-\varepsilon_{\rm all}:=\frac{7-\delta}{7(1+\delta)}=r_{\rm all}
   \quad\Longleftarrow\quad \varepsilon_{\rm all}=\frac{8\delta}{7(1+\delta)} \tag{1.16}
   \]
   gives \(X\le c\) when there are no neutral excitations. Conversely, if one takes \(z=Z\) and seven equal flux weights (so \(q=7w\)) with \(Z+7(1+\delta)\varepsilon/8>\delta\) and twists \(r_k=1-\varepsilon\), then \(\theta> \delta\) and \(X>c\). Thus (1.15) is the exact threshold for the implication in the data class \((z\le Z,\ r_k\ge1-\varepsilon)\).

5. **Sector weights under all twists and \(X\le c\).** Under \(r_k\ge1-\varepsilon\) all \(k\ne0\) and \(\theta\le\delta\),
   \[
   Z_e=(1+\theta)p_e\le(1+\delta)\min\Bigl\{\frac{\varepsilon}{2},\frac{\delta}{1+\delta}\Bigr\}
   =\min\Bigl\{\frac{(1+\delta)\varepsilon}{2},\ \delta\Bigr\}\quad(e\ne0), \tag{1.17}
   \]
   sharp (single flux sector when \(\varepsilon\le2\delta/(1+\delta)\), and the endpoint \(\varepsilon=2\delta/(1+\delta)\)).

**Proof.** (1.7) is immediate from \(z+\varphi=\theta\le\delta\) and \(q=\varphi/(1+z)\le\varphi\le\delta\). (1.8)-(1.9) follow from \(p_0=1/(1+q)\ge1/(1+\delta)\), \(p_{\rm flux}=1-p_0=q/(1+q)=\varphi/(1+\theta)\le\delta/(1+\delta)\), and \(p_e\le p_{\rm flux}\), \(Z_e=(1+\theta)p_e\le(1+\delta)p_{\rm flux}=\varphi\le\delta\). For (2), \(k\cdot e=1\) selects four of the seven nonzero \(e\)'s, so \(r_k=1-2\sum_{k\cdot e=1}p_e\ge1-2\sum_{e\ne0}p_e=1-2p_{\rm flux}\); insert \(p_{\rm flux}\le\delta/(1+\delta)\). For \(S\), each \(e\ne0\) appears in exactly four of the seven sets \(\{k\ne0:k\cdot e=1\}\), so \(2\sum_{k\ne0}\sum_{k\cdot e=1}p_e=8\sum_{e\ne0}p_e=8p_{\rm flux}\). (3) is \(p_{\rm flux}=q/(1+q)\le q_0/(1+q_0)\) and \(r_k\ge1-2p_{\rm flux}\). For (4), \(p_0=\frac18(1+\sum_{k\ne0}r_k)\ge\frac18[1+7(1-\varepsilon)]=1-7\varepsilon/8\), giving \(q=(1-p_0)/p_0\le(7\varepsilon/8)/(1-7\varepsilon/8)=7\varepsilon/(8-7\varepsilon)\); then \(\theta=z+(1+z)q\le Z+(1+Z)q^*=(8Z+7\varepsilon)/(8-7\varepsilon)\). Inequality (1.15) is algebra:
\[
\frac{8Z+7\varepsilon}{8-7\varepsilon}\le\delta
\iff 8Z+7\varepsilon\le 8\delta-7\delta\varepsilon
\iff Z+\frac{7(1+\delta)}8\varepsilon\le\delta.
\]
For \(p_e\le\varepsilon/2\), use (1.6): for \(e\ne0\), among \(k\ne0\) there are three with \(k\cdot e=0\) (\(\chi=+1\)) and four with \(k\cdot e=1\) (\(\chi=-1\)), so \(p_e=\frac18[1+\sum_{k\cdot e=0}r_k-\sum_{k\cdot e=1}r_k]\le\frac18[1+3-4(1-\varepsilon)]=\varepsilon/2\). Sharpness is supplied by the kernels in §4. \(\square\)

**Remark 1.1a (why the twist window is strict).** From \(X\le c\), \(q\le\delta\) gives the individual lower bound \(r_k\ge(1-\delta)/(1+\delta)=r_{\min}\), and \(S\le8\delta/(1+\delta)\). But the all-twist converse \(r_k\ge r\ \forall k\Rightarrow q\le7(1-r)/(1+7r)\) is lossy because the Fourier polygon permits concentrating weight in one sector (which minimizes one/four twists, not all seven). The worst configuration for the all-twist bound is seven equal sectors, giving \(r\approx r_{\min}\) while \(q\approx\frac74\delta>\delta\). Hence \(r_{\min}\) is sharp as a necessary individual bound but strictly weaker than the sufficient all-twist threshold \(r_{\rm all}\) even when \(z=0\).

---

## 2. Pure-positivity and multiplicity inequalities for spectral traces

Throughout this section \(E_j>0\) are the excited physical energies (vacuum subtracted), weights \(a_j:=e^{-sE_j}\in(0,1]\), \(\theta(t):=\sum_j e^{-tE_j}\), and \(R:=\#\{j:a_j>0\}\in\mathbb N\cup\{\infty\}\) is the excited multiplicity/rank at time \(s\) (the number is independent of \(t>0\) unless infinite).

### 2.1 Theorem 2.1 - Sharp time-power interpolation and effective rank (`PROVED`)

For any \(t>0\), \(s>0\):

1. **Decay time \(0<\alpha:=t/s\le1\):**
   \[
   \theta(s)^\alpha\le\theta(\alpha s)\le R^{1-\alpha}\theta(s)^\alpha \quad(R<\infty). \tag{2.1}
   \]
   The lower bound uses subadditivity of \(x\mapsto x^\alpha\) (concavity) and is attained iff at most one excited mode is nonzero. The upper bound is Hölder:
   \[
   \sum_j a_j^\alpha\le\Bigl(\sum_j1\Bigr)^{1-\alpha}\Bigl(\sum_j a_j\Bigr)^\alpha
   =R^{1-\alpha}\theta(s)^\alpha,
   \]
   and is attained iff all \(R\) weights are equal, \(a_j=\theta(s)/R\).

2. **Later time \(p:=t/s\ge1\):**
   \[
   R^{1-p}\theta(s)^p\le\theta(ps)\le\theta(s)^p\quad(R<\infty). \tag{2.2}
   \]
   The right inequality is \(\ell^1\subset\ell^p\) (equality iff rank one), the left is the power-mean/Hölder inequality (equality iff all \(R\) weights equal).

3. **Effective rank and log-convexity.** Define
   \[
   R_{\rm eff}(s):=\frac{\theta(s)^2}{\theta(2s)}.
   \]
   Then \(1\le R_{\rm eff}(s)\le R\) (with \(R=\infty\) allowed), with left equality iff rank one and right equality iff all \(R\) weights are equal. Also \(\log\theta(t)\) is convex in \(t\): for \(0<t_1<t<t_2\),
   \[
   \log\theta(t)\le\frac{t_2-t}{t_2-t_1}\log\theta(t_1)+\frac{t-t_1}{t_2-t_1}\log\theta(t_2), \tag{2.3}
   \]
   and if the rank is \(\le R\), \(\theta(t)\le R^{1-t/t_2}\theta(t_2)^{t/t_2}\) for \(0<t\le t_2\).

4. **Under \(X(s)\le c\)** (\(\theta(s)\le\delta\)):
   \[
   \theta(\alpha s)\le R^{1-\alpha}\delta^\alpha\quad(0<\alpha\le1),\qquad
   \theta(ps)\le\delta^p\quad(p\ge1), \tag{2.4}
   \]
   and if \(\theta(s)=\delta\), also \(R^{1-p}\delta^p\le\theta(ps)\le\delta^p\). In particular \(\theta(2s)\le\delta^2\) always; if \(\theta(s)=\delta\) then \(R_{\rm eff}(s)=\delta^2/\theta(2s)\ge1\), while if \(\theta(s)<\delta\) then \(R_{\rm eff}\ge1\) is the only universal lower bound and \(R_{\rm eff}\) can be arbitrarily large when many tiny modes make \(\theta(2s)\) small.

**Proof.** All are standard Hölder/Jensen inequalities applied to the positive sequence \(a_j\); equality conditions are the standard equality conditions. Convexity of \(\log\theta\) follows from Hölder (or direct differentiation: \((\log\theta)''=\operatorname{Var}_{a/\theta}(E)\ge0\)). \(\square\)

**Remark 2.1a (time arrow).** Because \(a_j\in[0,1]\), \(\theta(t)\) is nonincreasing in \(t\), but (2.1) is the sharp quantitative statement with rank. A bound at a later time \(s\) does **not** bound an earlier time \(t<s\) without a multiplicity/entropy input: for finite rank \(R\), (2.1) gives the sharp upper bound \(R^{1-t/s}\delta^{t/s}\), which grows with \(R\) and is infinite in the unbounded-rank case. Example: \(R\) equal neutral modes with total box-time weight \(\delta\) at time \(s\) have \(\theta(s/2)=\sqrt{R\delta}\to\infty\). This mirrors the arrow-of-time obstruction in `THETA_S5_ATTACK` §4.4.

### 2.2 Theorem 2.2 - Counting function, staircase profiles, and density thresholds (`PROVED`)

Let \(N_s(E):=\#\{j\ge1:E_j\le E\}\) for \(E\ge0\). Then
\[
\theta(s)=\int_0^\infty e^{-sE}\,dN_s(E)
=s\int_0^\infty e^{-sE}N_s(E)\,dE. \tag{2.5}
\]

1. **Sharp pointwise counting bound.** For every \(E>0\),
   \[
   N_s(E)e^{-sE}\le\theta(s).
   \]
   Under \(X(s)\le c\),
   \[
   N_s(E)\le\delta e^{sE},\qquad N_s(E)\le\lfloor\delta e^{sE}\rfloor, \tag{2.6}
   \]
   equivalently, for the ordered excited energies \(E_{(1)}\le E_{(2)}\le\cdots\) (with multiplicity),
   \[
   sE_{(j)}\ge L+\log j\qquad(j=1,2,\ldots). \tag{2.7}
   \]
   For each fixed \(j\), (2.7) is sharp: the positive kernel \(T_j(\delta/j)\) of §4 has \(j\) degenerate excited modes at \(E=(L+\log j)/s\) and \(\theta(s)=\delta\), \(X=c\). Two distinct thresholds cannot be attained simultaneously: equality in (2.6) at some \(E\) forces all states with \(E_j\le E\) to sit exactly at \(E\), leaving no lower states and making equality impossible at any other energy.

2. **Staircase profile domination.** Let \(F:[0,\infty)\to\mathbb N_0\) be a nondecreasing integer step function with jumps of size \(m_l\ge1\) at \(0<\alpha_1<\alpha_2<\cdots\) (finite or countable, with the integral/sum finite). If \(N_s(E)\le F(E)\) for all \(E\), then
   \[
   \theta(s)\le \sum_l m_l e^{-s\alpha_l}=s\int_0^\infty e^{-sE}F(E)\,dE. \tag{2.8}
   \]
   Equality is attained by the spectrum placing \(m_l\) degenerate states at energy \(\alpha_l\) for every \(l\). Hence on the data class \(\{N_s\le F\}\), the sharp sufficient condition for \(X(s)\le c\) is \(\sum_l m_l e^{-s\alpha_l}\le\delta\).

   Important special cases:
   - **Finite rank \(R\) and gap \(\gamma\):** \(F(E)=R\,\mathbf 1_{E\ge\gamma}\). Then \(\theta(s)\le R e^{-s\gamma}\), and \(X(s)\le c\) is implied (and in the class sharp) iff
     \[
     s\gamma\ge L+\log R. \tag{2.9}
     \]
     Equality at \(T_R(\delta/R)\).
   - **Ordered energy lower bounds \(E_{(j)}\ge\gamma_j\):** take \(F(E)=\#\{j:\gamma_j\le E\}\); then
     \[
     \theta(s)\le\sum_{j\ge1}e^{-s\gamma_j}. \tag{2.10}
     \]
     In particular, if \(\gamma_j=\gamma+(\alpha/s)\log j\) with \(\alpha>1\), then
     \[
     \theta(s)\le e^{-s\gamma}\zeta(\alpha),\qquad
     X(s)\le c\ \Longleftarrow\ s\gamma\ge L+\log\zeta(\alpha). \tag{2.11}
     \]
     Equality by states at energies \(\gamma+(\alpha/s)\log j\) (trace class since \(\alpha>1\)).
   - **No finite rank uniform:** \(R\) can be arbitrarily large in (2.9), so (2.9) requires a uniform multiplicity bound; without one, any gap can be defeated by choosing \(R\) large.

3. **Subexponential density profile.** Suppose \(E_j\ge\gamma>0\) and
   \[
   N_s(E)\le A e^{\beta sE}\qquad(E\ge\gamma),\qquad 0\le\beta<1,\ A>0,\ N_s(E)=0\ (E<\gamma). \tag{2.12}
   \]
   Then, using (2.5) on \(E\ge\gamma\),
   \[
   \theta(s)\le s\int_\gamma^\infty e^{-sE}A e^{\beta sE}\,dE
   =\frac{A}{1-\beta}e^{-(1-\beta)s\gamma}. \tag{2.13}
   \]
   Hence \(X(s)\le c\) is implied by
   \[
   (1-\beta)s\gamma\ge L+\log\frac{A}{1-\beta}. \tag{2.14}
   \]
   The constant \(A/(1-\beta)\) is sharp as a supremum over spectra satisfying (2.12): approximate the continuous \(F(E)=A e^{\beta sE}\) by integer staircases \(N_k(E)=\lfloor F(E_{\rm left})\rfloor\le F(E)\) on a fine mesh; then \(s\int_\gamma^\infty e^{-sE}N_k(E)dE\to A/(1-\beta)e^{-(1-\beta)s\gamma}\) by dominated convergence. (The supremum is not attained by a discrete spectrum when \(F\) is strictly increasing, but approach is arbitrarily close.)

4. **Non-integrability of the pointwise bound.** The pointwise bound (2.6), which is sharp at each \(E\), has the form \(A=\delta,\ \beta=1\) and gives
   \[
   s\int_0^\infty e^{-sE}\,\delta e^{sE}\,dE=+\infty.
   \]
   Thus no argument that merely inserts the pointwise counting bound into the Laplace identity can control \(\theta(s)\); one needs either a finite/staircase profile with convergent sum (2.8) or a strictly subexponential density with \(\beta<1\) in (2.12). This is the trace-positivity analogue of the multiplicity/thermal obstruction in `ZERO_FLUX_TRACE` §2.5 and `THETA_S5_ATTACK` §4.4.

**Proof.** (2.5) is Stieltjes integration by parts for the step counting function (for finite sums directly; monotone convergence for nonnegative sums). (2.6) follows because \(N_s(E)\) states of energy \(\le E\) each contribute \(\ge e^{-sE}\). (2.8): if \(N_s(E)\le F(E)=\sum_l m_l\mathbf 1_{E\ge\alpha_l}\), then \(s\int e^{-sE}N_s\le s\int e^{-sE}F=\sum_l m_l s\int_{\alpha_l}^\infty e^{-sE}dE=\sum_l m_l e^{-s\alpha_l}\); equality is immediate for \(m_l\) states at \(\alpha_l\). (2.10) is \(F(E)=\#\{j:\gamma_j\le E\}\), and (2.11) is the Riemann zeta sum. (2.13) is direct integration; sharpness is the staircase approximation described. \(\square\)

### 2.3 Theorem 2.3 - Sharp convex LP with gap and shorter-time trace (`PROVED`)

Fix \(0<t_0<s\) with \(s/t_0=:k>1\). Suppose all excited energies satisfy \(E_j\ge\gamma>0\) and the shorter-time trace satisfies \(\theta(t_0)\le\Theta<\infty\). Set \(u:=e^{-\gamma t_0}\in(0,1]\) and
\[
M:=\Bigl\lfloor\frac{\Theta}{u}\Bigr\rfloor,\qquad r:=\Theta-Mu\in[0,u). \tag{2.15}
\]
Then
\[
\theta(s)=\sum_j \bigl(e^{-t_0E_j}\bigr)^k\le A^*(\Theta,u,k):=M u^k+r^k
\le\Theta u^{k-1}=\Theta e^{-\gamma(s-t_0)}. \tag{2.16}
\]
The first inequality is exact (convex-extreme-point lemma: \(x\mapsto x^k\) is convex on the compact convex set \(0\le x_j\le u,\ \sum_jx_j\le\Theta\); maximum at \(M\) entries \(u\) and one residual \(r\)) and is attained by the staircase spectrum with \(M\) modes at the gap cap and one residual. Consequently \(A^*(\Theta,u,k)\le\delta\) is a sharp sufficient condition for \(X(s)\le c\). This is exactly the principle of `ZERO_FLUX_TRACE` Lemma 2.1/Theorem 2.3 and `THETA_S5_ATTACK` Theorem 3.2, specialized to the single principal trace. The linearized bound \(\Theta e^{-\gamma(s-t_0)}\) is strictly weaker unless \(\Theta/u\in\mathbb N\) or \(u\) is negligible; the integer rounding term \(r^k\) (or replacement of \(\Theta u^{k-1}\) by \(\Theta^k\) when \(\Theta<u\)) is the sharp multiplicity correction.

If \(m\) excited modes are known to sit at the gap (weight \(u\) at time \(t_0\)) and the remaining modes have shorter-time trace \(\le\Theta'\), then
\[
\theta(s)\le m u^k+A^*(\Theta',u,k)
\le m u^k+\min\{(\Theta')^k,\ \Theta' u^{k-1}\}, \tag{2.17}
\]
with the first bound sharp and the second the simple linear/power upper envelope.

**Proof.** Apply the convex extremal lemma in `ZERO_FLUX_TRACE` Lemma 2.1 with \(z_j=e^{-t_0E_j}\le u\), \(\sum_jz_j=\theta(t_0)\le\Theta\), and exponent \(k=s/t_0\); then \(z_j^k=e^{-sE_j}\). The equality construction is the staircase spectrum. \(\square\)

---

## 3. Sharp gap, flux, and twist thresholds under \(X(s)\le c\)

All statements in this section are at a fixed finite \(N\) with physical time \(s\) (or \(s_N\)); under uniform hypotheses they hold for every \(N\ge K\), and under (P) pass to the continuum. `PROVED` labels mean exact algebra/inequalities in the positive centre-graded transfer spectral class.

### 3.1 Theorem 3.1 - Full, zero-flux, and flux gap thresholds (`PROVED`; sharp)

Assume \(X(s)\le c\) (\(\theta(s)\le\delta\)) and let energies be counted with multiplicity. Define
\[
\Delta:=\min_{j\ge1}E_j,\qquad
\Delta_0:=\min_{j\ge1}E_{0,j},\qquad
\Delta_{\rm flux}:=\min_{e\ne0,\ j\ge0}E_{e,j}.
\]
Let \(m_{\rm full}:=\#\{j\ge1:E_j=\Delta\}\), \(m_0:=\#\{j\ge1:E_{0,j}=\Delta_0\}\), and \(m_{\rm flux}:=\#\{(e,j):e\ne0,E_{e,j}=\Delta_{\rm flux}\}\). Then:

1. **Full gap and multiplicity.**
   \[
   s\Delta\ge L,\qquad s\Delta\ge L+\log m_{\rm full}. \tag{3.1} \]
   Conversely, if all excited energies are \(\ge\gamma\) and the excited rank is at most \(R\), then \(X(s)\le c\) holds whenever
   \[
   s\gamma\ge L+\log R. \tag{3.2} \]
   Both directions are sharp at \(T_R(\rho)\) with \(R=m_{\rm full}\), \(\rho=e^{-s\gamma}=\delta/R\).

2. **Ordered levels.** For every \(j\ge1\),
   \[
   sE_{(j)}\ge L+\log j, \tag{3.3}
   \]
   sharp for each fixed \(j\) at \(T_j(\delta/j)\) (energies \(E_1=\cdots=E_j=(L+\log j)/s\)); not simultaneously attainable for distinct \(j\)'s.

3. **Zero-flux gap and multiplicity.**
   \[
   s\Delta_0\ge L,\qquad s\Delta_0\ge L+\log m_0, \tag{3.4}
   \]
   sharp at the neutral kernel \(T_{m_0}(\delta/m_0)\) with no flux states (all twists \(=1\)). Similarly, for the ordered zero-flux levels \(E_{0,(j)}\), \(sE_{0,(j)}\ge L+\log j\).

4. **Flux gap and multiplicity.**
   \[
   s\Delta_{\rm flux}\ge L,\qquad s\Delta_{\rm flux}\ge L+\log m_{\rm flux}. \tag{3.5}
   \]
   Sharp: \(m_{\rm flux}\) degenerate flux states at \(\Delta_{\rm flux}=(L+\log m_{\rm flux})/s\) and vacuum \(1\) give \(\theta=\delta\), \(X=c\). For \(m_{\rm flux}=1\) a single flux sector with one state at \(\Delta_{\rm flux}=L/s\) is a strictly positive kernel (single-sector convolution) with \(X=c\) and all twists \(>0\).

5. **Factor-7 correction (no universal 7).** From \(\Delta_{\rm flux}=\min_{e\ne0}E_{e,0}\) alone, \(m_{\rm flux}\ge1\) only, so (3.5) gives \(s\Delta_{\rm flux}\ge L\), **not** \(L+\log7\). The factor \(7\) is valid only under the additional occupancy/multiplicity hypothesis \(m_{\rm flux}\ge7\) (for example, if each of the seven nonzero sectors has a lowest state at the common minimum). Counterexample: one flux state at \(sE=10>L\) and all other flux states much higher gives \(\theta=e^{-10}=4.54\times10^{-5}<\delta\) and \(X=4.54\times10^{-5}<c\) while \(10<L+\log7=10.956762\). Seven equal flux states at \(E=10\) give \(\theta=7e^{-10}=3.178\times10^{-4}>\delta\), confirming that only actual degeneracy (not the number seven of sectors) yields the \(\log7\) shift.

6. **Sectorwise gap.** For each individual nonempty flux sector \(e\ne0\), with bottom energy \(E_{e,0}\) (multiplicity \(m_e\) at the bottom),
   \[
   sE_{e,0}\ge L+\log m_e. \tag{3.6}
   \]
   This is weaker than the global flux gap bound when the minimum can be in one sector; it is sharp with a single-sector kernel.

### 3.2 Theorem 3.2 - Flux weights, twists, and neutral-flux trade-offs (`PROVED`; sharp)

Assume \(X(s)\le c\), write \(z=z(s)\), \(\varphi=\varphi(s)\), \(q=\varphi/(1+z)\), \(S=\sum_{k\ne0}(1-r_k)\). Then:

1. **Exact `actual-z' trade-off.** For every \(k\ne0\),
   \[
   0\le\varphi\le\delta-z,\qquad
   0\le q=\frac{\varphi}{1+z}\le\frac{\delta-z}{1+z}, \tag{3.7}
   \]
   \[
   0\le S=\frac{8\varphi}{1+\delta}\le\frac{8(\delta-z)}{1+\delta},\qquad
   1-r_k=2\sum_{e:\,k\cdot e=1}p_e\le\frac{2(\delta-z)}{1+\delta}, \tag{3.8}
   \]
   hence
   \[
   r_k\ge1-\frac{2(\delta-z)}{1+\delta}=\frac{1-2\delta+2z}{1+\delta}. \tag{3.9}
   \]
   All are sharp at fixed actual \(z\): take \(\varphi=\delta-z\) in a single flux sector (one excited flux state of weight \(\delta-z\) and a neutral state of weight \(z\)); then equality holds for the four \(k\)'s with \(k\cdot e=1\), while the three other twists are \(1\).

2. **Necessary aggregate bounds.** In particular (dropping \(z\ge0\)):
   \[
   0\le z,\varphi\le\delta,\quad q\le\delta,\quad
   \frac1{1+\delta}\le p_0\le1,\quad
   r_k\ge r_{\min}=\frac{1-\delta}{1+\delta},\quad
   S\le\frac{8\delta}{1+\delta}. \tag{3.10}
   \]
   These are sharp as in Theorem 1.1.

3. **Sufficient all-twist + neutral trade-off.** If \(z\le Z\le\delta\) and \(r_k\ge1-\varepsilon\) for all \(k\ne0\), then
   \[
   \theta\le\frac{8Z+7\varepsilon}{8-7\varepsilon},\qquad
   X\le c\ \Longleftarrow\ Z+\frac{7(1+\delta)}8\varepsilon\le\delta. \tag{3.11}
   \]
   For \(Z=0\) this is \(r_k\ge r_{\rm all}=1-\frac{8\delta}{7(1+\delta)}=\frac{7-\delta}{7(1+\delta)}\). The threshold is sharp in the class \((z\le Z,\ r_k\ge1-\varepsilon)\): when \(Z+\frac{7(1+\delta)}8\varepsilon>\delta\), take seven equal flux weights with twists exactly \(1-\varepsilon\) (so \(q=7\varepsilon/(8-7\varepsilon)\)) and neutral trace \(Z\); then \(\theta=(8Z+7\varepsilon)/(8-7\varepsilon)>\delta\).
   Numerical boundary values (`NUMERICAL`):
   \[
   \begin{array}{c|cccc}
   Z/\delta & 0 & 0.25 & 0.50 & 0.90\\ \hline
   \varepsilon_{\max}=1-r & 1.39500414\times10^{-4} & 1.04625310\times10^{-4} & 6.97502070\times10^{-5} & 1.39500414\times10^{-5}\\
   r_{\rm req} & 0.9998604996 & 0.9998953747 & 0.9999302498 & 0.99998604996
   \end{array}
   \]
   (Formulas: \(\varepsilon_{\max}=8(\delta-Z)/[7(1+\delta)]=1.39500414\times10^{-4}(1-Z/\delta)\).)

4. **Exact gap between necessary and sufficient all-twist bounds.** With \(X\le c\) and \(z=0\):
   \[
   r_{\min}=0.9997558743\ldots\ \text{is necessary},\qquad
   r_{\rm all}=0.9998604996\ldots\ \text{is sufficient}.
   \]
   For every \(r\in[r_{\min},r_{\rm all})\), the seven-equal convolution kernel with one-step weight parameter chosen so that \((1-w)/(1+7w)=r\) has all twists \(=r\) and
   \[
   q=7w=\frac{7(1-r)}{1+7r}>\delta,\qquad X=\log(1+q)>c. \tag{3.12}
   \]
   At \(r=r_{\min}\), \(w=\delta/(4-3\delta)\) and \(X=2.13633\times10^{-4}>c=1.22070\times10^{-4}\). Hence no improvement from \(r_{\min}\) to \(r_{\rm all}\) is possible in the around-the-clock all-twist data class (without an additional neutral/trace/multiplicity assumption).

5. **Twists imply sector bounds.** If \(r_k\ge1-\varepsilon\) all \(k\ne0\) and \(X\le c\), then
   \[
   p_e\le\frac{\varepsilon}{2},\qquad
   Z_e\le\min\Bigl\{\frac{(1+\delta)\varepsilon}{2},\ \delta\Bigr\}\quad(e\ne0), \tag{3.13}
   \]
   sharp as in Theorem 1.1(5). Thus under \(r_k\ge r_{\rm all}\), each flux sector trace is at most \(\frac{(1+\delta)}{2}\frac{8\delta}{7(1+\delta)}=\frac{4\delta}{7}\), with sum \(\varphi\le\delta\); the factor \(4/7\) per sector is the seven-equal extremal fraction.

**Proof.** (3.7)-(3.9): \(\varphi=\delta-z\) at fixed \(z\) maximizes all flux observables; \(q=\varphi/(1+z)\), \(p_{\rm flux}=\varphi/(1+\delta)\), \(1-r_k=2\sum_{k\cdot e=1}p_e\le2p_{\rm flux}\). For (3.11), use Theorem 1.1(4) with \(\theta=z+(1+z)q\le Z+(1+Z)q^*(\varepsilon)=(8Z+7\varepsilon)/(8-7\varepsilon)\); algebra as in (1.15). Sharpness via the kernels of §4. (3.12) follows from solving \(r=(1-w)/(1+7w)\) for \(w=(1-r)/(1+7r)\) and \(q=7w\); monotonicity in \(r\) shows \(q>\delta\iff r<r_{\rm all}\). \(\square\)

### 3.3 Constant card (`NUMERICAL` decimals; algebra `PROVED`)

\[
\begin{array}{c|c}
\text{quantity} & \text{value}\\ \hline
c=1/8192 & 0.0001220703125\\
\delta=e^c-1 & 0.000122077763383771\\
L=\log(1/\delta) & 9.010852311502\\
L+\log2 & 9.703999492062\\
L+\log3 & 10.109464600170\\
L+\log7 & 10.956762460557\\
r_{\min}=(1-\delta)/(1+\delta) & 0.9997558742755549\\
r_{\rm all}=(7-\delta)/(7(1+\delta)) & 0.9998604995860314\\
r_{\rm all}-r_{\min} & 1.046253104765\times10^{-4}\\
q^*(r_{\min}\text{-error}=2\delta/(1+\delta))=7\delta/(4-3\delta) & 0.0002136556478743\\
X\text{ at that seven-equal point} & 0.0002136328267569\ (>c)\\
\text{trade-off slope }d\varepsilon_{\max}/dZ & -8/[7(1+\delta)]=-1.141579\ldots\\
\text{power-law }\zeta(2)\text{ threshold }L+\log(\pi^2/6) & 9.50855\ldots
\end{array}
\]

---

## 4. Extremal spectra, sharpness constructions, and counterexample ledger

### 4.1 Five strictly positive kernel families (`PROVED` finite matrices)

All matrices below are symmetric, entrywise strictly positive for parameters in \((0,1)\), row-stochastic, so Perron eigenvalue \(1\) is simple and the transfer operator is positivity improving on the finite-dimensional block. To realize physical time \(s\), choose the one-step eigenvalues as the appropriate positive \(T_N\)-th roots (equivalently work directly with the time-\(s\) positive kernels of the same form; both give the same traces and twist ratios). All except the staircase family are genuine strictly positive kernels; staircases are spectral limits.

**(A) Neutral degenerate rank \(R\).** For \(R\in\mathbb N\), \(0<\rho<1\),
\[
T_R(\rho):=\frac{1-\rho}{R+1}J_{R+1}+\rho I_{R+1},\qquad J=\mathbf 1\mathbf 1^\top. \tag{4.1}
\]
Entries: diagonal \(\rho+(1-\rho)/(R+1)>0\), off-diagonal \((1-\rho)/(R+1)>0\). Row sum \(1\); \(T_R\mathbf 1=\mathbf 1\); \(T_R(e_i-e_j)=\rho(e_i-e_j)\), so eigenvalues are \(1\) and \(\rho\) with multiplicity \(R\). For \(T_N\) time steps, the physical-time excited weight is \(w:=\rho^{T_N}\). Center acts trivially (all states in zero-flux sector), so all twists \(=1\), \(z=Rw\), \(\varphi=0\). Choosing \(w=\delta/R\) gives \(\theta=z=\delta\), \(X=c\); choosing \(w>\delta/R\) gives \(X>c\). This kernel saturates Theorem 3.1(1)-(3), the staircase case \(F=R\mathbf 1_{E\ge\gamma}\), and the gap counterexample C1.

**(B) Single flux sector.** On \(\mathbb Z_2^3\) (group elements \(x\in\{0,1\}^3\), characters \(\chi_e(x)=(-1)^{e\cdot x}\)), fix \(e_0\ne0\) and \(0<w<1\):
\[
K_{\rm single}(w)_{x,y}:=\frac18\bigl(1+w\,\chi_{e_0}(x-y)\bigr). \tag{4.2}
\]
Since \(|w\chi|<1\), all entries are strictly positive; row sum \(1\). For any character vector \(v_e(x)=\chi_e(x)\),
\[
(K_{\rm single}(w)v_e)(x)=\chi_e(x)\Bigl[\frac18\Bigl(1\cdot\sum_z1+w\sum_z\chi_{e_0}(z)\chi_e(z)\Bigr)\Bigr]
=\begin{cases}1,&e=0,\\ w,&e=e_0,\\0,&e\ne0,e_0.\end{cases}
\]
(Using \(\sum_z\chi_f(z)=8\delta_{f,0}\).) Thus there is one excited state of weight \(w\) at one transfer step in flux sector \(e_0\); at physical time \(s\) with \(T\) steps it has weight \(w^T\), \(\theta=w^T\), \(q=w^T\), \(Z_{e_0}=w^T\), \(p_0=1/(1+w^T)\), \(p_{e_0}=w^T/(1+w^T)\); twists \(r_k=(1-w^T)/(1+w^T)\) for the four \(k\) with \(k\cdot e_0=1\) and \(r_k=1\) for the three with \(k\cdot e_0=0\). At \(w^T=\delta\): \(X=c\), \(q=\delta\), and four twists equal \(r_{\min}\). This saturates single-sector sector bounds, the individual twist bound, and the flux-gap \(m_{\rm flux}=1\) boundary.

**(C) Seven equal flux sectors.** For \(0<w<1\),
\[
K_7(w)_{x,y}:=k(x-y),\qquad k(0)=\frac{1+7w}{8},\quad
k(z\ne0)=\frac{1-w}{8}. \tag{4.3}
\]
All entries positive; row sum \(1\). Fourier eigenvalues: \(1\) on \(e=0\), and \(w\) on every \(e\ne0\) (since \(k(0)+\sum_{z\ne0}k(z)\chi_e(z)=w\) for \(e\ne0\)). At physical time \(s\) each of the seven nonzero sectors has weight \(w^T\), total \(\theta=\varphi=7w^T\), \(q=7w^T\), \(p_0=1/(1+7w^T)\), \(p_e=w^T/(1+7w^T)\). For every \(k\ne0\), exactly four of seven nonzero \(e\)'s have \(k\cdot e=1\), so
\[
r_k=1-\frac{8w^T}{1+7w^T}=\frac{1-w^T}{1+7w^T}\quad(\text{all }k\ne0). \tag{4.4}
\]
At \(w^T=\delta/7\): \(\theta=\delta\), \(X=c\), and \(r_k=r_{\rm all}\). At \(w^T=\delta/(4-3\delta)\): \(\theta=7\delta/(4-3\delta)>\delta\), \(X>c\), and \(r_k=r_{\min}\) (the bad endpoint). For any \(r\in[r_{\min},r_{\rm all}]\), \(w^T=(1-r)/(1+7r)\) gives \(r_k=r\) and \(\theta=q=7(1-r)/(1+7r)\).

**(D) Mixed neutral+flux tensor kernel.** Let \(T_{\rm neut}=T_1(u)\) on a 2-dimensional neutral block (eigenvalues \(1,u\), strictly positive \(u\in(0,1)\)) and \(K=K_7(w)\) or \(K_{\rm single}(w)\) (eigenvalues \(1,w,\dots\)). Then \(T_{\rm neut}\otimes K\) is strictly positive, row-stochastic, with simple Perron \(1\). Its centre action is the tensor action (nontrivial on \(K\), trivial on the neutral factor). Let \(T=T_N\) be the number of lattice time steps in physical time \(s\), set \(u_s:=u^T=Z\) and \(w_s:=w^T\). At physical time \(s\):
- For \(K_7\): neutral sector has trace \(1+Z\); each of seven flux sectors has trace \(w_s(1+Z)\); total \(\theta=Z+7w_s(1+Z)\), so \(q=7w_s\), all twists \(r=(1-w_s)/(1+7w_s)\). This realizes exactly the boundary in (3.11) with \(Z=\text{neutral trace}\) and \(\varepsilon=1-r\): choose \(w_s=(\delta-Z)/[7(1+Z)]\) (at boundary) etc.; strictly positive matrix exists for all \(0<Z<\delta\) and \(0<w_s<1\).
- For \(K_{\rm single}\): neutral trace \(Z\), single flux sector trace \(w_s(1+Z)\) so \(q=w_s\), twists for four \(k\): \(r=(1-w_s)/(1+w_s)\), other three \(1\); total \(\theta=Z+w_s(1+Z)\). This realizes the actual-\(z\) trade-off sharp examples.

**(E) Staircase/dense infinite spectra.** For a nondecreasing sequence \(0<\rho_1\le\rho_2\le\cdots<1\) with \(\sum\rho_j<\infty\) (equivalently energies \(E_j=-\frac1s\log\rho_j\) with \(\gamma_j\to\infty\)), the diagonal positive trace-class operator
\[
D=\operatorname{diag}(1,\rho_1,\rho_2,\dots)
\]
is positive self-adjoint with simple Perron eigenvalue \(1\), all centre twists trivial, and realizes \(\theta(s)=\sum\rho_j\) exactly. It is not strictly positivity improving because it is diagonal, but for \(\varepsilon>0\) small,
\[
T_\varepsilon=(1-\varepsilon)\tilde D+\varepsilon\, vv^\top,\qquad v>0,\quad \|v\|=1,
\]
(after normalizing its Perron eigenvalue to \(1\) by a scalar factor) is strictly positive with simple Perron eigenvalue and spectrum converging to that of \(D\) as \(\varepsilon\downarrow0\) (the top eigenvalues are isolated because \(\rho_1\le\rho_2\le\cdots<1\) and \(\sum\rho_j<\infty\), so \(1\) is isolated from the rest; Weyl's inequality applies). Thus all staircase/profile bounds (2.8)-(2.13) are sharp as suprema over strictly positive kernels.

### 4.2 Sharpness ledger

\[
\begin{array}{p{0.27\linewidth}|p{0.27\linewidth}|p{0.36\linewidth}}
\text{inequality / threshold} & \text{extremal spectrum} & \text{what is attained / sharp}\\ \hline
\theta\le\delta\Rightarrow r_k\ge r_{\min} & K_{\rm single}(w^T=\delta) & X=c,\ r_k=r_{\min}\text{ on four }k,\ 1\text{ on three};\\
\multicolumn{3}{p{0.94\linewidth}}{\text{individual bound sharp; }r_{\rm all}>r_{\min}\text{ not forceable from }X\le c}\\[2pt]
S\le 8\delta/(1+\delta) & K_{\rm single}(w^T=\delta)\text{ or }K_7(\delta/7) & S=8\delta/(1+\delta)\text{ (independent of sector distribution for fixed }q)\\
a_j\ge1-\varepsilon\ \forall k,\ z=0\Rightarrow X\le c & K_7(w^T=\delta/7) & X=c,\ r_k=r_{\rm all}\ \forall k;\text{ sharp}\\
r_{\min}\le r_k\ \forall k\not\Rightarrow X\le c & K_7(w^T=\delta/(4-3\delta)) & X=2.1363\times10^{-4}>c,\ r_k=r_{\min}\ \forall k\\
Z+\frac{7(1+\delta)}8\varepsilon\le\delta & T_1(Z)\otimes K_7(w_s),\ \text{boundary} & X=c,\ z=Z,\ r_k=1-\varepsilon\ \forall k;\text{ sharp}\\
s\Delta\ge L+\log m & T_m(\delta/m) & \theta=\delta,\ X=c,\ \Delta=(L+\log m)/s,\ m\text{-fold}\\
sE_{(j)}\ge L+\log j & T_j(\delta/j) & \theta=\delta,\ X=c,\ j\text{ equal states};\\
\multicolumn{3}{p{0.94\linewidth}}{\text{sharp for each }j\text{ separately, not simultaneously}}\\[2pt]
s\Delta_0\ge L+\log m_0 & T_{m_0}(\delta/m_0)\ \text{(neutral)} & \theta=z=\delta,\ \varphi=0,\ \text{all twists}=1\\
s\Delta_{\rm flux}\ge L+\log m_f & m_f\text{ flux states at min (single sector if }m_f=1) & \theta=\delta,\ X=c,\ \Delta_{\rm flux}=(L+\log m_f)/s\\
\text{factor }7\text{ not implied by min} & \text{one flux state at }sE=10\ (L<10<L+\log7) & X=4.54\times10^{-5}<c,\ \text{twists positive};\\
\multicolumn{3}{p{0.94\linewidth}}{\text{seven equal at }10\text{ gives }X=3.18\times10^{-4}>c}\\[2pt]
N_s(E)\le\lfloor\delta e^{sE}\rfloor & T_j(\delta/j)\text{ at }E=(L+\log j)/s & \text{pointwise sharp; non-integrable as global trace bound}\\
N_s\le A e^{\beta sE}\Rightarrow\theta\le\frac{A}{1-\beta}e^{-(1-\beta)s\gamma} & \text{dense staircase under }A e^{\beta sE} & \text{sharp as supremum over profiles; }0\le\beta<1\\
\theta(s)\le R e^{-s\gamma} & T_R(\delta/R) & \theta=\delta,\ X=c,\text{ rank }R\text{ all at gap}\\
\theta(s)\le A^*(\Theta,u,k) & M\text{ modes at cap }u\text{ + residual }r & \text{equality in (2.16), all twists }1\\
\text{positivity alone} & T_R(\rho)\text{ with }R>\delta e^{s\gamma} & \theta>\delta\text{ for any }\gamma;\ \text{no uniform bound}
\end{array}
\]

### 4.3 Explicit counterexample ledger (`COUNTEREXAMPLE`; `NUMERICAL` at \(s=1\))

All entries are exact spectra of finite strictly positive stochastic kernels (or their limits) as above; none is claimed to be the actual Wilson transfer matrix at Smith's tuning. They refute implications in the positive centre-graded transfer class.

- **C1 (gap alone + multiplicity).** At \(s=1\), \(\gamma=10>L=9.010852\). \(T_R(e^{-10})\) with \(R=3\) neutral modes gives \(\theta=3e^{-10}=1.3620\times10^{-4}>\delta=1.2208\times10^{-4}\), \(X=1.362\times10^{-4}>c=1.2207\times10^{-4}\), all twists \(=1\). \(R=2\) gives \(\theta=9.080\times10^{-5}<\delta\) and passes. The exact rank threshold at gap \(10\) is \(M^*=\delta e^{10}=2.688941679\ldots\).
- **C2 (multiplicity at the gap alone).** One neutral state at \(E=10\) plus two at \(E=10.1\): \(M_{\rm at\,gap}=1\), gap \(=10>L\), but \(\theta=e^{-10}+2e^{-10.1}=1.2755904\times10^{-4}>\delta\), \(X=1.275509\times10^{-4}>c\). Hence even a large gap and exact multiplicity one at the gap does not control states just above the gap; one needs thermal trace/profile control.
- **C3 (flux gap factor 7).** Single flux state at \(E=10\): \(\theta=4.539993\times10^{-5}<\delta\), \(X=4.53989\times10^{-5}<c\), all twists positive, while \(s\Delta_{\rm flux}=10<L+\log7=10.956762\). Seven equal flux states at \(E=10\): \(\theta=3.177995\times10^{-4}>\delta\), \(X=3.17749\times10^{-4}>c\). Thus \(s\Delta_{\rm flux}\ge L\) is sharp without occupancy; \(L+\log7\) requires seven states at the minimum.
- **C4 (all twists at \(r_{\min}\) not sufficient).** \(K_7(w)\) at \(w=\delta/(4-3\delta)=3.052224\times10^{-5}\) (physical-time weight; choose one-step root accordingly): all seven twists \(=r_{\min}=0.9997558743\), but \(q=7w=2.136556\times10^{-4}>\delta\) and \(X=2.136328\times10^{-4}>c\). Together with \(K_7(\delta/7)\) where all twists \(=r_{\rm all}\) and \(X=c\), this proves the strict window \((r_{\min},r_{\rm all})\).
- **C5 (twists only / twists + gap).** Ten neutral modes at \(E=1\) have all twists \(=1\), zero-flux gap \(1\) (small) and \(X=\log(1+10e^{-1})=1.543>c\); \(T_3(e^{-10})\) has gap \(10>L\), all twists \(=1\), yet \(X=1.362\times10^{-4}>c\). Hence neither twists alone nor gap + twists + zero-flux data suffice without thermal/multiplicity control.
- **C6 (transport of earlier-time/finite-rank bounds).** At time \(s/2\), \(R=10\) neutral modes with total time-\(s\) trace \(\delta\) give \(\theta(s/2)=\sqrt{R\delta}=0.03494\gg\delta\) (rank-factor loss). For arbitrary \(R\), \(\theta(s/2)\) is unbounded. This is the explicit arrow-of-time obstruction; later-time smallness does not bound earlier trace without rank/entropy.
- **C7 (positivity alone).** For any \(s>0\) and any desired \(X>c\), take \(T_R(\rho)\) with \(R=1\) and \(\rho\) close to \(1\): \(\theta\to1\), \(X\to\log2>c\), gap \(-\frac1s\log\rho\to0\). For any fixed gap \(\gamma>0\), choosing \(R>\delta e^{s\gamma}\) (integer) gives \(\theta=R e^{-s\gamma}>\delta\), \(X>c\) with gap \(\gamma\) and all twists \(=1\). Thus positivity, simple Perron vacuum, trace class, and reflection positivity (these are positive kernels) alone give no trace or gap threshold.

---

## 5. Exact Wilson input needed

### 5.1 What is exact at finite \(N\), and what must be assumed uniformly

At fixed \(s>0\), finite \(N\), the exact criterion (1.3) is (`PROVED`):
\[
X_N(s)\le c=\frac1{8192}
\quad\Longleftrightarrow\quad
\theta_N(s)=\sum_{j\ge1}e^{-s_NE_j^{(N,s)}}\le\delta=e^c-1. \tag{5.1}
\]
Define the pinned-box trace statement
\[
\text{(W-trace)}(s):\qquad \exists K\ \forall N\ge K:\quad \theta_N(s)\le\delta
\quad(\Longleftrightarrow X_N(s)\le c). \tag{5.2}
\]
By the pinned-box replacement in `PRINCIPAL_BOX_ATTACK` (`QUOTE` v4 Thm. 13(a)/`PROVED` there), the moving-box statement \((B_{\rm tun})\) of the campaign is equivalent (up to integer rounding and fixed rescaling, and using the strict margin from Thm. 13(a)) to
\[
(B_{\rm tun})\iff \exists s>0:\ \text{(W-trace)}(s). \tag{5.3}
\]
Under the continuum spectral convergence (P) at \(s\), \(X_N(s)\to X_{\rm cont}(s)\); consequently (`PROVED-CONDITIONAL` on (P))
\[
(B_{\rm tun})\iff \exists s>0:\ X_{\rm cont}(s)<\frac1{8192}
\iff \exists s>0:\ z(s)+\varphi(s)<\delta. \tag{5.4}
\]
(The strict \(<\) is absorbed into the finite-\(N\) pinned statement by convergence/pinned replacement; see `PRINCIPAL_BOX_ATTACK` §1.2.)

Thus the **minimal exact Wilson input** for this route is either:

- **(W-trace) directly:** a cutoff-uniform bound on the first-excited heat trace at one fixed physical box \(s\), i.e. \(\theta_N(s)\le\delta\) for all \(N\ge K\) along the tuning \(\beta_N(h)\); or
- **(P) + certified continuum trace:** the renormalized continuum limit (P) at some fixed \(s\) together with a rigorous certified computation/bound \(X_{\rm cont}(s)<c\) (equivalently \(\theta_N(s)+\varepsilon_N\le\delta\) with certified error \(\varepsilon_N\to0\), `PROVED-CONDITIONAL` on the error bounds).

These are not consequences of positivity or of the identities in §§1-4; they are genuinely dynamical infrared inputs.

### 5.2 Sharp sufficient certificates from the inequalities of this note

Because all inequalities in §§1-3 are sharp, any of the following uniform-in-\(N\) data packages is an exact certificate for (W-trace)(\(s\)) and hence for \((B^\circ)\) at \(s\) / \((B_{\rm tun})\). Each is stated as a sufficient condition on the actual Wilson transfer data for all \(N\ge K\):

1. **Direct trace:** \(\theta_N(s)\le\delta\) (this is exact; no loss).
2. **Staircase/counting profile:** a deterministic nondecreasing integer profile \(F\) with \(N_{N,s}(E)\le F(E)\) for all \(E\) and
   \[
   \sum_l m_l e^{-s\alpha_l}\le\delta
   \quad\Bigl(=s\int_0^\infty e^{-sE}F(E)\,dE\Bigr).
   \tag{5.5}
   \]
   Examples: full gap \(\gamma\) plus uniform rank \(R\) with \(s\gamma\ge L+\log R\); ordered bounds \(E_{(j)}^{(N,s)}\ge\gamma_j\) with \(\sum e^{-s\gamma_j}\le\delta\); power-law \(\gamma_j=\gamma+(\alpha/s)\log j\) with \(s\gamma\ge L+\log\zeta(\alpha)\).
3. **Subexponential density:** full gap \(\gamma\) and uniform counting bound \(N_{N,s}(E)\le A e^{\beta sE}\) for \(E\ge\gamma\), \(0\le\beta<1\), with
   \[
   (1-\beta)s\gamma\ge L+\log\frac{A}{1-\beta}. \tag{5.6}
   \]
4. **Gap + shorter-time thermal trace + multiplicity:** full gap \(\gamma\), shorter time \(t_0<s\), \(\theta_N(t_0)\le\Theta\), and
   \[
   A^*(\Theta,e^{-\gamma t_0},s/t_0)\le\delta \tag{5.7}
   \]
   (or \(m\) modes at the gap and remainder trace \(\Theta'\) with \(m u^k+A^*(\Theta',u,k)\le\delta\)). This is the sharp principal-box specialization of the FVC/ZERO_FLUX convex LP certificate.
5. **Split neutral/flux/twist data:** uniform \(z_N(s)\le Z\), \(\varphi_N(s)\le\Phi\) with \(Z+\Phi\le\delta\); or uniform neutral trace \(z_N(s)\le Z\) and all twists \(r_{k,N}(s)\ge1-\varepsilon\) with \(Z+\frac{7(1+\delta)}8\varepsilon\le\delta\) (sharp trade-off (3.11)); or uniform neutral/flux gaps with multiplicities \(s\Delta_0\ge L+\log m_0\), \(s\Delta_f\ge L+\log m_f\), plus trace tails/profiles satisfying the staircase bound. At the exact endpoints, sharpness requires the seven-equal or single-sector extremals; no weaker scalar combination is sufficient (Theorem 1.1/3.2 and counterexamples).

The corresponding **necessary** consequences of \(X_N(s)\le c\) are the sharp thresholds of §3: \(sE_{(j)}\ge L+\log j\), \(s\Delta_0\ge L+\log m_0\), \(s\Delta_{\rm flux}\ge L+\log m_f\) (not \(L+\log7\) unless \(m_f\ge7\)), \(r_{k,N}(s)\ge r_{\min}\), \(S\le8\delta/(1+\delta)\), etc. Observing a violation of any of these falsifies \(X_N(s)\le c\) at that \(N,s\).

### 5.3 Why weaker inputs fail and what cannot be used

- **Positivity/reflection positivity alone:** every extremal kernel in §4 is a strictly positive stochastic matrix (or limit thereof) with simple Perron vacuum and centre grading, yet satisfies or violates \(X\le c\) in both directions. RP gives the spectral decomposition, positivity of twists, and identities (1.4)-(1.6), but no upper bound on \(\theta_N(s)\) or lower bound on gaps (`COUNTEREXAMPLE` C1-C7).
- **Gap alone:** fails by choosing multiplicity \(R>\delta e^{s\gamma}\) (C1); for flux gap alone, the factor 7 fails without occupancy (C3).
- **Multiplicity at the gap alone:** fails with states just above the gap (C2).
- **Twists alone or twists + gap:** fails by neutral excitations (C5); all-twist sufficient threshold is \(r_{\rm all}\) only with \(z=0\), and \(r_{\min}\) is far from sufficient (C4). Box-time twists do not control shorter-time/earlier traces without additional thermal input.
- **Finite excited rank uniform in \(N\):** on a finite lattice the excited rank is finite, but grows with the lattice Hilbert-space dimension; no uniform \(R\) is supplied by positivity or lattice gauge structure, and the actual continuum Wilson transfer operator has infinite rank. Thus (5.2)/(2.9) with finite \(R\) is only a finite-dimensional truncation/conditional tool unless an effective rank or profile bound is proved.
- **Strong coupling / UV RG:** strong-coupling polymer/character expansions live at small bare Wilson coupling \(\beta_W\lesssim0.36\) (`QUOTE`/`RESULTS.md`), whereas the principal tuning has \(\beta_N\sim c_1\log N\to\infty\) (and Smith's trajectory \(\beta_N(h)\ge e^{20}/2\approx2.43\times10^8\)); no analytic continuation across the crossover is known. Balaban/Smith UV estimates and reflection positivity give no cutoff-uniform IR heat-trace/gap bound (see `PRINCIPAL_BOX_ATTACK` §2-3 and `ZERO_FLUX_TRACE` §4). A spacing-uniform lattice-unit gap would force a trivial continuum; the required gap is \(O(1/s)\) in lattice units, tending to zero as \(N\to\infty\).

### 5.4 Status and relation to Smith \(E\) (`QUOTE`/context)

- For actual 4D SU(2) Wilson theory along the asymptotic-freedom tuning \(\beta_N(h)\to\infty\), neither (W-trace)(\(s\)) for any \(s>0\) nor the continuum statement (5.4) nor (P) is proved. All are **OPEN**; standard confinement expectations suggest they are true at sufficiently large physical box \(s\), but no existing theorem supplies the required uniform IR input.
- `QUOTE` (RESULTS.md errata, citing report and `PRINCIPAL_BOX_ATTACK`): along the tuning, \((B_{\rm tun})\) implies Smith's \(E\) at a larger fixed box via universal MAC(2) and the exact Smith-Wilson identity; hence closing (W-trace) at one fixed \(s\) would close the pinned-\((B^\circ)\) mass-gap route route. Conversely, this note's sharp positivity/multiplicity inequalities show that no further algebraic improvement of the constants can remove the remaining dynamical input: the thresholds \(r_{\min},r_{\rm all},L,L+\log m,m^*,\zeta(\alpha)\) are exact in the positive-transfer spectral class, and every weaker combination has an explicit strictly positive counterexample.
- **What remains to prove for actual Wilson:** a cutoff-uniform spectral trace/density-of-states bound at one fixed physical box \(s\) (pinned aspect \(2:2:2:1\)), equivalently one of the sharp certificates (5.5)-(5.7), or a certified continuum computation under (P). No fabricated proof or a candidate result claim is made here; this note is a deterministic classification of all pure-positivity/multiplicity inequalities and their sharpness.

---

## 6. Reproducibility, files, and checks

All files in `[internal archive]`:

- `TRACE_POSITIVITY.md` - this note.
- `checks.py` - pure Python 3 stdlib, deterministic (`random.seed(20261222)`), checks:
  1. constants \(c,\delta,L,r_{\min},r_{\rm all},q\), gap thresholds \(L+\log M\);
  2. random Fourier/twist identities \(p_0=8^{-1}\sum r_k\), \(S=8(1-p_0)\), \(q=S/(8-S)\); extremal single-sector and seven-equal weights; twist trade-off boundaries at \(Z/\delta\in\{0,0.25,0.5,0.9\}\);
  3. strict positivity, stochasticity, and spectra of \(T_R(\rho)\), convolution kernels \(K_{\rm single},K_7\), tensor trade-off boundary;
  4. random power/rank interpolation inequalities and equality cases; counting/staircase sums; convex extremal \(A^*(\Theta,u,k)\) domination and saturation; density-profile staircase comparison;
  5. counterexamples C1-C7 at \(s=1\) with exact numerical values.
- `checks.out` - output of `python3 checks.py` (all lines `PASS`, ends `ALL CHECKS PASSED`).

Run:
```
cd [internal archive]
python3 checks.py > checks.out
```

**Labels / limitations.**
- `PROVED`: all algebraic identities (1.4)-(1.6), pure-positivity bounds (1.7)-(1.17), time-power/multiplicity inequalities (2.1)-(2.4), counting/profile/density/Laplace-convex bounds (2.5)-(2.17), gap/flux/twist thresholds (3.1)-(3.13), and sharpness of finite kernels (4.1)-(4.4) and staircase limits.
- `PROVED-CONDITIONAL` on (P): continuum statements \(X_{\rm cont}(s)=\log(1+z(s)+\varphi(s))\), \((B_{\rm tun})\iff\exists s\,X_{\rm cont}(s)<c\), and passage of uniform certificates to the continuum limit.
- `NUMERICAL`: decimal evaluations of \(c,\delta,L,r_{\min},r_{\rm all}\), thresholds and counterexample values; analytic formulas are `PROVED`.
- `COUNTEREXAMPLE`: all finite positive kernel spectra and limits in §4.3; they are counterexamples in the positive centre-graded transfer spectral class (and strict positive kernels), not claimed to be the actual 4D SU(2) Wilson operator at Smith's tuning.
- `QUOTE`: principal-box setup, \(c=1/8192\), pinned replacement, (P), MAC(2)/Smith-Wilson implication, strong-coupling window.
- **OPEN:** actual Wilson (W-trace)/(B°)/(B_tun), continuum Hamiltonian (P), mass gap, and the nonperturbative spectral heat-trace bound at one fixed physical box along \(\beta_N(h)\to\infty\).

*End of TRACE_POSITIVITY.md.*

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
