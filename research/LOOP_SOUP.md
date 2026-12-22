# LOOP_SOUP - Loop-soup / random-walk / potential-theoretic representation of the SU(2) block-average covariance, explicit `C_∂` in the Gaussian/zero-range cases, and a volume-delocalization no-go for the absolute uniform-in-`L` `(BL)`

**Squad/agent:** report (`24h a candidate result swarm`, task report). **Date:** 2026-12-22 (work window from 10:10 IST).
**Work dir (all writes):** `[internal archive]`.
**Labels:** `QUOTE`, `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `CONJECTURE`.

---

## 0. Verdict at a glance

1. **Exact Gaussian loop-soup/potential representation of the first-chaos leakage operator - `PROVED`.** For a centred Gaussian fine field with precision \(A=m^2+\Delta\) (an M-matrix / random-walk generator), covariance \(G=A^{-1}\) is the random-walk occupation (loop-soup two-point) kernel; the killed covariance on a fine cube \(V'\) is the Dirichlet Green function \(G^{V'}=(A_{V'V'})^{-1}\). For the linear block-average map \(c=B\varphi\) and cube \(x\),
   \[
   (D_x)_{\rm lin}=\mathrm{ImP}_x^{\,T}\,\big[C_{B,E_x}C_{E_xE_x}^{-1}C_{E_x,B}\big]\,\mathrm{ImP}_x
   =\mathrm{ImP}_x^{\,T}\left(G_c-\text{(fine conditional covariance embedded)}\right)\mathrm{ImP}_x,
   \tag{0.1}
   \]
   where \(E_x=V_x'^c\), \(G_c=B^TGB\), \(\mathrm{ImP}_x=I-P_{T(x)^c}G_{T(x)^c,T(x)^c}^{-1}G_{T(x)^c,:}\) is the coefficient map \(h\mapsto h-P_T h\), and \(C_{B,E}\) is the coarse-fine-exterior covariance. Both forms agree to \(2.6\times10^{-15}\), reproduce the report reference Fourier values to 8 digits, and the summed matrix is circulant (`checks`, §7). Thus in the Gaussian random-walk class the BL quadratic form is literally a **boundary Poisson/exterior-prediction covariance of the loop-soup Green function**.

2. **Explicit `C_∂` in the zero-range/iid loop soup and sharp full-`L²` lower bounds - `PROVED`.** For iid fine Gaussian sites (zero-range walk), block average over \(2^d\) sites, cube \(n'\):
   \[
   \|S\|_{\rm lin}=(n'+1)^d-n'^d,\qquad
   C_\partial^{\rm lin}(n',d)=\frac{(n'+1)^d-n'^d}{n'^{d-1}}\xrightarrow[n'\to\infty]{}d,
   \qquad d=1,2,3,4;
   \tag{0.2}
   \]
   exact values are in `tables/iid_linear_Cpartial.csv` (`5.765625, 4.814453, … → 4` in `d=4`). In full `L²`, a Hermite configuration with one degree-1 excitation on each of \(m\) blocks at cyclic spacing \(\ge n+2\) has \(S\)-eigenvalue \(\ge m[(n'+1)^d-n'^d]\). On the standard torus `L=2n+4` this gives \(m=2^d\), hence
   \[
   \|S\|_{\rm full}\ge 2^d\big[(n'+1)^d-n'^d\big],\qquad
   C_\partial^{\rm full}\ge\frac{2^d[(n'+1)^d-n'^d]}{n'^{d-1}}\xrightarrow[n\to\infty]{}2^d d
   \tag{0.3}
   \]
   (`d=1`: exact `2` for `n=3..6`; `d=4`: `92.25` at `n=2`, `64.75` at `n=64`, limit `64`; `tables/delocalization_bounds.csv`). For the 1D massive local walk, `C_∂(m²)` is finite and computable by (0.1); our values match report to all printed digits (`1.01970491, 1.17423360, 1.83663283, 2.48845651` at `m²=100,10,1,0.1`, `n=8`; `NUMERICAL`).

3. **Volume-delocalization no-go for absolute `(BL)` uniform in torus side `L` - `PROVED` under an explicit clustering hypothesis (CL), and `PROVED-CONDITIONAL` for actual SU(2) Wilson in the strong-coupling window.** For any translation-invariant local fine law with \(D_{x_0}\neq0\) and exponential/stretched clustering (CL), choose a local gauge-invariant \(\phi\in L^2_0(\sigma(c_{T(x_0)}))\ominus L^2(\sigma(c_{\text{ext}}))\) with \(d_0:=\langle\phi,D_{x_0}\phi\rangle>0\). On \(m\) well-separated translates,
   \[
   F=\prod_{j=1}^m \phi_{x_j},\qquad
   \langle F,SF\rangle\ge m(d_0-o(1)),\qquad
   \|S\|\ge c\,\Big\lfloor\frac{L}{C n}\Big\rfloor^4\to\infty\quad(L\to\infty,\ n\ \text{fixed}).
   \tag{0.4}
   \]
   Hence **no `C_∂<∞` independent of `L`** can satisfy \(\|S\|\le C_\partial n'^3\) on all legal tori at any fixed \(\beta_W>0\) where clustering holds. For SU(2) Wilson, \(D_x\neq0\) for \(\beta_W\neq0\) (`QUOTE` v7 Prop. 112) and exponential clustering/coupling holds in the strong-coupling range (`QUOTE` v7 Cor. 74 / Lemma 117), so (0.4) is a `COUNTEREXAMPLE` to the literal uniform-in-`L` absolute `(BL)` used in XAVG_RP/BL_BOUND (`PROVED-CONDITIONAL` on that quoted clustering input). It does **not** contradict `(X_avg)`, whose ratio stays bounded on such product states (the denominator `A=Σ_x(I-P_T)` grows with the same `m`), and it does not refute H2. Exact full-`L²` 1D Ising enumeration (`b=2`, `c_y=s_{2y}s_{2y+1}`, `D_x\neq0` for `β>0`) verifies the growth: at fixed `n=1`, `β=0.5`, `‖S‖=0.9177, 1.1581, 1.3926, 1.6254, 1.8578` for `L=4,5,6,7,8`; product-state Rayleigh quotients are exactly additive (`0.085447, 0.170894, 0.256341` for `m=1,2,3`) (`NUMERICAL`, `tables/ising1d_normS.csv`, `tables/ising1d_product_rayleigh.csv`).

4. **Why the SU(2) loop soup does not supply a positive potential kernel - `QUOTE`/`PROVED` algebra, `PROOF SKETCH WITH GAPS` for the all-order statement.** The SU(2) Wilson character expansion is a signed spin-network/loop gas, not a positive random-cluster/loop soup: at a 4-valent seam the local singlet space has dimension 2 and the 6j recoupling is signed (exact check `{1/2 1/2 1; 1/2 3/2 1}=-1/3`, square `1/9`; link seam integral \(1+\chi_1(V)/3\); `QUOTE` SEAM_AVOIDANCE §3.2-3.4). Gauge-covariant Balaban random-walk expansions are likewise signed (`QUOTE` GC_STAR_PROOF §0.2, §4). Leading strong-coupling coarse activity/covariance are positive (`t_{1/2}=\beta/2-\beta^3/48+\cdots`, area-4 activity \(\beta^4/128-\beta^6/768+\cdots\), adjacent covariance \(\beta^8/73728+\cdots\); exact checks in `src/su2_loop_signs.py`), so a **short-range walk/cluster series** exists order by order, but the all-order seam tail/sign and its coupling to the nonlinear coarse Hilbert space are not controlled. Even if a positive local loop-soup majorant were proved, §0.3 shows absolute uniform-in-`L` `(BL)` cannot follow; only a **relative** `(X_avg)` bound \(S\le\varepsilon_X A\) is a viable target.

5. **No Tier-1/a candidate result claim.** What is new here: exact loop-soup/potential formulas and explicit `C_∂` for Gaussian random-walk testbeds; a rigorous delocalization mechanism showing the uniform-in-`L` absolute `(BL)` (`||S||≤C_∂ n'^3` independent of torus side, the form used to derive uniform `(X_avg)`) is false for SU(2) Wilson at every `β_W>0` in strong coupling; and a clear statement that the SU(2) loop gas is signed, so the positive loop-soup/potential-theoretic proof of `(BL)` does not close. Actual-Wilson `(BL)` on bounded-aspect-ratio tori, and `(X_avg)` uniformly in `L`, remain unproved (`PROOF SKETCH WITH GAPS`).

---

## 1. Setting and exact operator identities (restatement)

With the notation of XAVG_RP and BL_BOUND: \(\mu'\) is a fine gauge-invariant probability law on the fine torus, \(c\) the block map to coarse links, \(\mu^c=c_*\mu'\), \(U F=F\circ c\), \(P'_x\) the fine conditional expectation given fine links outside the cube \(V'_x\), \(P_T=P^{\mu^c}_{T(x)}\) the coarse conditional expectation given coarse links outside \(T(x)\), and
\[
M_x=U^*P'_xU,\qquad D_x:=M_x-P_T=(I-P_T)M_x(I-P_T)\ge0,\qquad
S:=\sum_{x\in X'}D_x,\qquad A:=\sum_{x\in X'}(I-P_T).
\tag{1.1}
\]
The identities \(\langle F,D_xF\rangle=\|P'_x((I-P_T)F\circ c)\|^2_{\mu'}\) and \(\langle F,AF\rangle=\sum_x\|(I-P_T)F\|^2_{\mu^c}\) are `PROVED` (XAVG_RP Prop. 1). The absolute boundary-layer bound under study is
\[
{\rm (BL_{abs})}\qquad \|S\|_{L^2(\mu^c)\to L^2(\mu^c)}\le C_\partial\, n'^{3}\quad(d=4)
\tag{1.2}
\]
and `(X_avg)` is \(S\le\varepsilon_X A\) on mean-zero functions. XAVG_RP Thm. 2.1 (`PROVED`) shows `(BL_abs)` with a constant \(C_\partial\) **independent of the torus side `L`** and `(BP_f)` with constant \(\varpi\) imply `(X_avg)` with \(\varepsilon_X\le C_\partial/(\varpi n')\). We will distinguish (1.2) from its volume-normalized relative form \(S\le\varepsilon_X A\) throughout.

---

## 2. Gaussian loop-soup / random-walk representation

### 2.1 Green function = random-walk occupation kernel (`PROVED`/standard)

Let \(A\) be a symmetric positive-definite operator on \(\mathbb R^{\Lambda_f}\) with non-positive off-diagonal entries (a local M-matrix; e.g. \(A=m^2+\Delta_{\text{graph}}\)). Then \(G=A^{-1}\) is a nonnegative kernel and, for the continuous-time random walk with generator \(A\) (`loop soup` two-point function),
\[
G(i,j)=\int_0^\infty p_t(i,j)\,dt
\]
is the expected occupation density at \(j\) starting from \(i\). For a subset \(V'\subset\Lambda_f\), the killed Green function is the Schur complement
\[
G^{V'}(i,j)=\big(G_{V'V'}-G_{V'V'^c}G_{V'^cV'^c}^{-1}G_{V'^cV'}\big)_{ij}
=\big((A_{V'V'})^{-1}\big)_{ij},\qquad i,j\in V',
\tag{2.1}
\]
the occupation kernel of the walk killed at \(\partial V'\). For the scalar block-average map \(c=B\varphi\) with \(B\) block averaging, the coarse covariance is
\[
G_c=B^TGB,\qquad (G_c)_{yz}=|b|^{-2}\sum_{i\in y,\,j\in z}G(i,j),
\tag{2.2}
\]
which is the loop-soup covariance of block averages. In `d=1` with \(b=2\) and \(G(r)=q^{|r|}/(2\sinh\alpha)\), \(q=e^{-\alpha}\), \(\cosh\alpha=1+m^2/2\), one gets the exact geometric coarse kernel
\[
(G_c)(d)=\frac{1+q}{4\sinh\alpha}\,q^{2|d|}=G_c(0)\rho^{|d|},\qquad \rho=q^2
\tag{2.3}
\]
(checked in `src/gauss1d_potential.py potential`). Thus in 1D the coarse loop soup is again a nearest-neighbour massive walk with parameter \(\rho=q^2\).

### 2.2 Exact exterior-prediction form of \(D_x\) on first chaos (`PROVED`)

Let \(F=h^T c\), \(T=T(x)\), \(T^c=\{1,\dots,L\}\setminus T\), and \(E=V'^c\). Then
\[
P_TF=h^TG_{c,:,T^c}G_{c,T^cT^c}^{-1}c_{T^c},
\qquad g_x:=F-P_TF=w^Tc,
\]
where
\[
w=\mathrm{ImP}_T h,\qquad
\mathrm{ImP}_T:=I-P_{T^c}G_{c,T^cT^c}^{-1}G_{c,T^c,:}.
\tag{2.4}
\]
On first chaos \(P'_x(g_x\circ c)\) is the Gaussian projection of \(w^T\varphi=c\)-functional onto the fine exterior \(\varphi_E\). Its conditional-covariance (explained-variance) matrix is
\[
\boxed{\ (D_x)_{\rm lin}=\mathrm{ImP}_T^{\,T}\,
C_{B,E}\,C_{EE}^{-1}\,C_{E,B}\,\mathrm{ImP}_T\ }
\tag{2.5}
\]
with \(C_{B,E}=\operatorname{Cov}(c,\varphi_E)\); equivalently, using the Gaussian identity \(C_{B,E}C_{EE}^{-1}C_{E,B}=G_c-\operatorname{Cov}(c\mid\varphi_E)\) and restricting the conditional covariance to blocks meeting \(V'\) (the blocks in \(T\), with conditional covariance \((B_{\rm in})(A_{V'V'})^{-1}B_{\rm in}^T\)),
\[
(D_x)_{\rm lin}=\mathrm{ImP}_T^{\,T}\Big(G_c-\big[B_{\rm in}(A_{V'V'})^{-1}B_{\rm in}^T\big]_{\rm emb}\Big)\mathrm{ImP}_T.
\tag{2.6}
\]
The first term on the right is the coarse Schur/residual covariance; the subtracted term is the Dirichlet Green function of the killed random walk on the cube projected to coarse blocks. Thus (2.6) is literally the **potential-theoretic difference** between the coarse loop-soup covariance and the killed-walk Green function: the block-average fibre leaks information about the cube interior precisely through the boundary values of the random walk (the exterior harmonic/Poisson prediction). Both forms (2.5) and (2.6) were checked to agree to \(2.6\times10^{-15}\) in exact dense arithmetic (`src/gauss1d_potential.py check`, `logs/gauss1d_validate.log`).

For the summed operator \(S=\sum_x D_x\): by translation invariance, \(S\) is circulant on the coarse torus and its eigenvalue on the coarse Fourier mode \(K\) is
\[
\sigma_K=\frac{N_K}{C_K},\qquad
N_K=\sum_{x}\sum_{i,j\in T(x)}(D_x)_{ij}\,e^{iK(i-j)},\qquad
C_K=\sum_{d}(G_c)_{0d}e^{iKd}.
\tag{2.7}
\]
In `d=1` the maximizer for all tested masses is the staggered mode \(K=\pi\) (`NUMERICAL`; cf. `BL_SCALING` §3.1); the code computes \(\|S\|=\max_K\sigma_K\) directly.

### 2.3 Explicit constants and checks

**(a) Zero-range/iid loop soup (`PROVED`).** For \(G=I\) (fine sites iid), only cubes cutting a block contribute; a block is cut by \((n'+1)^d-n'^d\) cube translates and retains the fraction of its fine sites outside, giving BL_SCALING's exact first-chaos formula
\[
\|S\|_{\rm lin}=(n'+1)^d-n'^d,\qquad \varepsilon_X^{\rm lin}=1-\Big(\frac{n'}{n'+1}\Big)^d.
\tag{2.8}
\]
Our independent dense implementation reproduces `d=1,n=2`: `||S||=1`, `eps=0.2=1/(n'+1)` exactly (`logs/gauss1d_verify.log`), and the `d=1..4` constants table (`tables/iid_linear_Cpartial.csv`): in `d=4`, \(C_\partial^{\rm lin}=5.765625,4.814453,4.390869,4.191437,4.094730,4.047120\) at \(n'=4,8,16,32,64,128\), decreasing to `4`.

**(b) Full-`L²` product Gaussian lower bound (`PROVED`).** The block-product Hermite state with degree-1 occupation on a set \(A\) of coarse blocks gives
\[
\langle F,SF\rangle/\|F\|^2=\sum_{y\in A}\sum_{\substack{x:\,\text{cube }x\\\text{cuts only block }y}}
\frac{\langle c_y,D_xc_y\rangle}{\|c_y\|^2}
\]
whenever no cube cuts two blocks of \(A\). Each block is cut by \((n'+1)^d-n'^d\) cube translates, so for \(m\) blocks at cyclic spacing \(\ge n+2\),
\[
\|S\|_{\rm full}\ge m\big[(n'+1)^d-n'^d\big].
\tag{2.9}
\]
On the standard torus `L=2n+4` one packs \(m=2^d\) such blocks (`0` and `n+2` in each coordinate). In `d=1` this gives the matching lower bound `2` for all `n≥3`, equal to the exact value verified by BL_SCALING (`n=3..6`); in `d=4` it gives `||S||_full ≥ 16[(n'+1)^4-n'^4]`, i.e. \(C_\partial^{\rm full}\ge 92.25\) at `n=2` and \(\to64\) as `n→∞` (`tables/delocalization_bounds.csv`). This already shows the full-space product-Gaussian constant is not `4` (first chaos) and grows with `L` if `L` is not tied to `n` (BL_SCALING `d=1`; (0.3)).

**(c) Massive 1D random walk (`NUMERICAL`, exact dense linear algebra).** With \(m^2+\Delta\) and \(n'=2n\), \(L=2n+4\), our code gives (matching report's Fourier code to 8 digits; `logs/gauss1d_validate.log`):
| `m²` | `q=e^{-α}` | `‖S‖` (`n=8`) | `eps_X` (`n=8`) | `n' eps_X` (`n=8`) |
|---:|---:|---:|---:|---:|
| 100 | 0.009805 | 1.01970491 | 0.05991252 | 0.9586 |
| 10 | 0.083920 | 1.17423360 | 0.06831618 | 1.0931 |
| 1 | 0.381966 | 1.83663283 | 0.10152035 | 1.6243 |
| 0.1 | 0.729844 | 2.48845651 | 0.12971837 | 2.0755 |
Scan `n=2..8` (`logs/gauss1d_scan.log`, `tables/gauss1d_m2_*.csv`) shows \(||S||\) is already constant in `n` for `m²≥1` and decreasing toward a finite `C_∂(m²)` for `m²=0.1`; `n' eps_X` grows with `n` (the denominator `BP` constant is not uniform when the correlation length exceeds the torus), consistent with BL_SCALING's larger-`n` scan (`C_∂(0.1)=2.48964`, `n'eps_X=2.449` at `n=96`).

---

## 3. Delocalization no-go for the absolute uniform-in-`L` `(BL)`

### 3.1 Abstract product-state theorem

**Hypotheses.**
- (T) The fine law \(\mu'\), block map \(c\), and cubes are translation-invariant on the torus with coarse side \(L\), and \(S=\sum_xD_x\).
- (D0) For a cube position \(x_0\), \(D_{x_0}\neq0\) on the gauge-invariant coarse space.
- (CL) **Clustering / coupling decay:** there is a function \(\eta(R)\to0\) (exponentially or summable) such that for every bounded gauge-invariant function \(f\) supported in a set \(A\) and every bounded \(g\) supported at coarse/fine distance \(\ge R\) from \(A\),
  \[
  \big|\mu'(fg)-\mu'(f)\mu'(g)\big|\le \eta(R)\,\|f\|_\infty\|g\|_\infty,
  \]
  and the fine-exterior conditional expectation of a bounded local gauge-invariant cylinder function has oscillation \(\le\eta(R)\) under changes of exterior configurations at distance \(\ge R\) from its support.

**Theorem 3.1 (product-state delocalization) - `PROVED` under (T),(D0),(CL).** There exist \(c_0>0\) (depending on \(\beta,n\)) and \(C=C(n)\) such that for all large \(L\),
\[
\|S\|\ge c_0\Big\lfloor\frac{L}{C n}\Big\rfloor^4,
\tag{3.1}
\]
and in particular \(\|S\|\) is unbounded in \(L\) at fixed \(n\). Hence (1.2) with a constant \(C_\partial\) independent of `L` fails on the family of all legal tori.

*Proof.* Since \(D_{x_0}\neq0\) and \(D_{x_0}\) is supported on the innovation space \(L^2(\sigma(c_{T(x_0)}))\ominus L^2(\sigma(c_{T(x_0)^c}))\), choose the restriction of \(D_{x_0}\) to a local gauge-invariant sector: there exists a bounded local gauge-invariant \(\phi\), supported in a fixed neighborhood of \(x_0\), with \(P_T\phi=0\) and
\[
d_0:=\langle\phi,D_{x_0}\phi\rangle=\|P'_{x_0}(\phi\circ c)\|^2_{\mu'}>0.
\]
Let \(x_1,\dots,x_m\) be translates of \(x_0\) separated so that the supports of \(\phi_{x_j}=\phi\circ T_{x_j}\) and their fine cubes are mutually at distance \(\ge R\), and \(\eta(R)\le d_0/8\). Set \(F=\prod_{j=1}^m\phi_{x_j}\). By (CL), \(\|F\|_2^2=1+O(m\eta(R))\). For cube \(x_j\), all other \(\phi_{x_i}\) are \(\sigma(c_{E\setminus T(x_j)})\)-measurable and \(P_T\phi_{x_j}=0\), so \(g_{x_j}=F\). Moreover \(F_{\neq j}\circ c=\prod_{i\neq j}\phi_{x_i}\circ c\) is measurable with respect to the fine exterior \(\mathcal F'_{x_j}\), hence
\[
P'_{x_j}(F\circ c)=(F_{\neq j}\circ c)\,h_j,\qquad h_j:=P'_{x_j}(\phi_{x_j}\circ c).
\]
The function \(h_j\) depends on fine exterior variables, but by the oscillation/coupling part of (CL) it is within \(\eta(R')\) of a function of a fixed neighborhood of \(x_j\). Choosing separations larger than \(R'\) and applying (CL) twice gives
\[
\|P'_{x_j}(F\circ c)\|^2_{\mu'}
\ge (d_0-\eta(R'))\big(\|F_{\neq j}\|^2_2-\eta(R')\big)\ge d_0/2
\]
for \(R'\) large. Since \(D_x\ge0\),
\[
\langle F,SF\rangle_{\mu^c}=\sum_x\|P'_x(g_x\circ c)\|^2
\ge\sum_{j=1}^m\|P'_{x_j}(F\circ c)\|^2\ge \frac{m d_0}{2},
\]
while \(\|F\|^2\le 1+m\eta(R)\le2\). Hence \(\|S\|\ge m d_0/4\). Packing \(m=\lfloor L/(C n)\rfloor^4\) translates of a box of size \(O(n)\) gives (3.1). ∎

*Remark 3.2.* The theorem is a **potential-theoretic capacity additivity**: each cube translates a localized nonnegative "scatterer" \(D_{x_0}\); for a measure with clustering, the capacity (Rayleigh quotient) of \(m\) disjoint translates adds up, so the norm of the sum grows with the number of translates (volume), not with the boundary count \(n'^3\). In loop-soup language, a positive-density gas of local leakage modes has total intensity proportional to the volume; only a **relative** bound normalized by \(A=\sum_x(I-P_T)\) can remain uniform in \(L\).

### 3.2 Application to SU(2) Wilson (`PROVED-CONDITIONAL` on quoted strong-coupling inputs)

- (D0) For SU(2) Wilson at \(\beta_W\neq0\), v7 Prop. 112 (`QUOTE`; `PROOF`/audit in XAVG_RP Remark 1.1 and H2_RP_SPECTRAL §2.3) states Wilson is not a Haar refinement, i.e. \(D_x\neq0\) on the coarse gauge-invariant space. By translation invariance, all cube positions have \(D_x\neq0\).
- (CL) For \(|\beta_W|<2/9\) (SU(2)), v7 Cor. 74 (`QUOTE` H1_RP_CHESSBOARD §4.3) gives a convergent strong-coupling/high-temperature expansion and exponential clustering uniform in \(L\); v7 Lemma 117 (`QUOTE` XAVG_RP §3.3, H2_LINKED_CLUSTER §1.3) gives the single-link coupling estimate with \(\xi=9|\beta_W|/2<1\), which yields the oscillation decay of conditional expectations needed in (CL).
- Therefore Theorem 3.1 applies for every \(0<\beta_W<2/9\) (in particular the `|β_W|<64/357` window of XAVG_RP Thm. 2.1): for fixed cube `n'` and coarse side `L→∞`,
  \[
  \|S\|_{SU(2),\beta_W}\ \ge\ c(\beta_W,n)\Big\lfloor\frac{L}{C n}\Big\rfloor^4\longrightarrow\infty,
  \tag{3.2}
  \]
  so no `L`-independent \(C_\partial\) can make \(\|S\|\le C_\partial n'^3\) hold for all legal tori. This upgrades the product-Gaussian d=1 caveat of BL_SCALING §2.2 to the **actual SU(2) Wilson measure at every strong-coupling \(\beta_W>0\)**; it is a `COUNTEREXAMPLE` to the literal uniform-in-`L` absolute `(BL)` (1.2) as used to derive a uniform `(X_avg)` in XAVG_RP Thm. 2.1.
- *Scope.* (i) It does **not** contradict v7's `(X)`, `(F)`, `(D)`, or H2: the sum \(A=\sum_x(I-P_T)\) also grows like \(m\) on the product state, so the ratio \(\langle F,SF\rangle/\langle F,AF\rangle\) can stay bounded; X_avg is not refuted. (ii) It does **not** refute `\|S\|\le C_\partial(L,n)n'^3` on standard/ratio-bounded tori `L=2n+4` (there `m=O(1)` and BL_SCALING's numerical constants apply). (iii) It does show that the BL-based proof of uniform H2 on the infinite family of tori required by Cor. 102/Thm. 66 (`QUOTE` M3_PROBE: \(2n_0+4\le L_0\le e^{2^k/(17k)}\), an infinite set of `L_0`) cannot work as stated: one must prove the relative `(X_avg)` bound directly.

### 3.3 Exact full-`L²` 1D Ising verification (`NUMERICAL`)

To test the mechanism beyond product Gaussian, we computed \(S=\sum_xD_x\) exactly on the full \(L^2(\mu^c)\) for the 1D periodic Ising ring \(M=2L\) spins, block map \(c_y=s_{2y}s_{2y+1}\) (the \(Z_2\) straight-path product analogue of SU(2) holonomy, `b=2`), cube \(n'=2n\), using the exact ring measure and translation reduction (`src/ising1d_bl.py`). At `β=0`, `D_x=0` identically (product Haar refinement), `||S||=0` to machine zero; for `β>0`, `||S||` grows linearly in `L` at fixed `n`:

| `β` | `n` | `L=4` | `L=5` | `L=6` | `L=7` | `L=8` |
|---:|---:|---:|---:|---:|---:|---:|
| 0.2 | 1 | 0.161063 | 0.201349 | 0.241620 | 0.281890 | 0.322160 |
| 0.5 | 1 | 0.917736 | 1.158086 | 1.392583 | 1.625412 | 1.857793 |
| 1.0 | 1 | 1.957138 | 2.564053 | 3.178440 | 3.777340 | 4.356312 |
| 0.2 | 2 | - | - | 0.009459 | 0.011035 | 0.012612 |
| 0.5 | 2 | - | - | 0.322220 | 0.376884 | 0.430960 |
| 1.0 | 2 | - | - | 2.074535 | 2.527246 | 2.960556 |

(Each row is `L^2(mu^c)`-norm of `S`, power iteration, `logs/ising1d_scan.log`, `tables/ising1d_normS.csv`.) Product states \(F(c)=\prod_{y\in A}s_y(c)\) with \(s_y=c_y\in\{\pm1\}\) give exactly additive Rayleigh quotients at `L=8,n=1`: for `β=0.5`, `m=1,2,3` at blocks `{0},{0,3},{0,3,6}` give `0.08544694, 0.17089388, 0.25634081` (exact multiples; `logs/ising1d_product.log`, `tables/ising1d_product_rayleigh.csv`); similar exact additivity at `β=0.2,1.0`. This is direct numerical confirmation of (3.1) (`NUMERICAL`; the Ising ring is a toy, not SU(2) Wilson).

---

## 4. SU(2) loop gas and why potential theory does not transfer

### 4.1 Character/spin-network expansion is a signed loop gas (`QUOTE`/`PROVED` algebra)

With \(w_\beta(U)=e^{(\beta/2)\operatorname{ReTr}U}=c_0(\beta)(1+\sum_{j>0}t_j\chi_j(U))\), \(t_j=(2j+1)I_{2j+1}/I_1>0\), the fine SU(2) Wilson partition function is a gas of closed fine plaquette supports with spin labels; the coarse law covariance is a ratio of two such signed spin-network sums. Exact checks (`src/su2_loop_signs.py`, `logs/su2_loop_signs.log`):
- \(t_{1/2}(\beta)=2I_2/I_1=\beta/2-\beta^3/48+\beta^5/768-\beta^7/11520+13\beta^9/2211840+\cdots\);
- the leading area-4 planar coarse activity is \(\frac18t_{1/2}^4=\beta^4/128-\beta^6/768+\beta^8/6144+\cdots\) (the total coarse `E_{c1}` adds area-8 supports; `QUOTE` BL_SCALING/H2_LINKED_CLUSTER for the full corrected series);
- at a seam link with four incident fundamental plaquettes, \(\int_{SU(2)}\chi_{1/2}(U)^2\chi_{1/2}(VU)^2dU=1+\chi_1(V)/3\) has local singlet space of dimension 2 (not a product of pairwise link integrals);
- the recoupling 6j symbol `{1/2 1/2 1; 1/2 3/2 1}` equals `-1/3` (square exactly `1/9`): the loop/surface gas is **signed**.

`QUOTE` SEAM_AVOIDANCE §3.3-3.4: no negative fundamental pairing terms were found through weight 10 on `2^4`, but 6j symbols are signed in general, and no positive SU(2) random-cluster/loop representation is known or constructed. `QUOTE` GC_STAR_PROOF §0.2/§4: Balaban's random-walk expansions of gauge-covariant Gaussian kernels \(G',G,(C')^{-1}\) are resolvent/Neumann **upper bounds with SU(2) parallel transports**, individual walks cancel, and there is no termwise-positive random-walk lower bound. A positive loop-soup/Green-function majorant for the SU(2) block-average covariance is therefore not available, and potential theory (which uses positivity/M-matrix monotonicity) cannot be applied to SU(2) Wilson merely by analogy with the abelian/Gaussian case.

### 4.2 What the positive short-range series does give

At very small `β_W` (strong-coupling), the leading coarse activities/cumulants are positive (`E_{c1}>0`, adjacent pair covariance `β^8/73728+O(β^{10})`) and a convergent cluster expansion of the coarse law can be organized as a **short-range random-walk/loop series** with exponentially decaying kernel (rate \(\sim|\log \beta|\)). `PROOF SKETCH WITH GAPS`: this controls the leading coarse covariance kernel, but (i) the all-order tail includes seam/recoupling terms with signs not dominated by the positive fundamental series, (ii) the nonlinear coarse Hilbert space (all gauge-invariant functions, not only linear/character modes) requires an all-order weighted martingale/Schur inequality like XAVG_RP (3.2), and (iii) by §3, even a positive local loop soup cannot prove absolute `(BL)` uniformly in `L`; it could at most prove the **relative** bound `S≤(B/n')A` (X_avg), for which the current all-order tail and martingale cross-cube orthogonality remain open.

### 4.3 A conditional potential-kernel criterion (what would suffice for X_avg)

A positive loop-soup/potential argument could prove `(X_avg)` if one had a weighted martingale decomposition \(g_x=\sum_{e\in T(x)}\Delta^x_eF\) with \(\sum_e\|\Delta^x_eF\|^2=\|g_x\|^2\) and a nonnegative kernel \(w_x(e)\ge0\) satisfying (XAVG_RP (3.2))
\[
\sum_x\langle F,D_xF\rangle\le C_0\sum_x\sum_{e\in T_{bd}(x)}w_x(e)\|\Delta^x_eF\|^2,\qquad
\sum_x w_x(e)\le C_\partial n'^3\quad\text{for every coarse link }e,
\tag{4.3}
\]
then integrating the second bound over `e` gives `(X_avg)` with \(\varepsilon_X=C_0C_\partial n'^3/\#E_{\rm coarse}\) up to the boundary-count fraction, i.e. \(p=1\) (`PROVED` algebra, same as XAVG_RP Thm. 2.1; the Green function \(w_x(e)=\gamma\cdot G_{\rm bd}(x,e)\) of a random walk hitting the boundary layer is the potential-theoretic candidate). No such \((w_x(e),\Delta^x_e)\) with all-order control is proved for SU(2) Wilson; the Gaussian random-walk testbed (2.5)-(2.6) shows the exact kernel a positive loop soup would have to dominate (`PROOF SKETCH WITH GAPS`).

---

## 5. Status table

| Item | Result | Label |
|---|---|---|
| Gaussian loop-soup/random-walk identity \(G=A^{-1}=\int p_t\,dt\), killed Green \(G^{V'}=(A_{V'V'})^{-1}\) | standard/rederived | `PROVED` |
| Exact first-chaos leakage \((D_x)_{\rm lin}=\mathrm{ImP}_T^T C_{B,E}C_{EE}^{-1}C_{E,B}\mathrm{ImP}_T\) and Schur equivalent (2.5)-(2.6) | checked to `2.6e-15`; matches reference to 8 digits | `PROVED` (algebra) + `NUMERICAL` (verification) |
| iid/zero-range block-average Gaussian `||S||_lin=(n'+1)^d-n'^d`, `C_∂^lin→d` (`d=1..4`) | `tables/iid_linear_Cpartial.csv`, `logs/gauss1d_verify.log` | `PROVED` |
| Full-`L²` product Gaussian isolated-block lower bound (2.9); `d=4`: `C_∂^full≥92.25→64` on standard tori; unbounded in `L` generally | `tables/delocalization_bounds.csv`; `d=1` matches BL_SCALING exact | `PROVED` |
| Massive 1D random-walk Gaussian `C_∂(m²)` finite, `n' eps_X` grows, `n'² eps` not finite | matches report values to 8 digits; scan `n=2..8` | `NUMERICAL` |
| Product-state delocalization Theorem 3.1 under (T),(D0),(CL): `||S||≥c⌊L/(Cn)⌋^4` | proof above | `PROVED-CONDITIONAL` on (CL) |
| Application to actual SU(2) Wilson, `0<β_W<2/9`: absolute uniform-in-`L` `(BL)` `||S||≤C_∂ n'^3` false | (D0) v7 Prop. 112; (CL) v7 Cor. 74/Lemma 117 (`QUOTE`) | `COUNTEREXAMPLE` (conditional on quoted strong-coupling inputs) |
| Same on standard/ratio-bounded tori `L=2n+4` | not contradicted; `C_∂(L,n)` may depend on aspect ratio | `PROVED` scope |
| Exact full-`L²` 1D Ising (`c_y=s_{2y}s_{2y+1}`, `β>0`): `||S||` grows linearly in `L` at fixed `n`; product-state Rayleigh additive | `logs/ising1d_scan.log`, `logs/ising1d_product.log`, CSV tables | `NUMERICAL` |
| SU(2) character/loop gas signed; 6j `{1/2 1/2 1;1/2 3/2 1}=-1/3`; seam rank 2; no positive loop soup | `src/su2_loop_signs.py`, `QUOTE` SEAM_AVOIDANCE, GC_STAR_PROOF | `PROVED` algebra / `QUOTE` (no positive representation: `PROOF SKETCH WITH GAPS`) |
| Positive loop-soup/potential proof of `(BL)` or explicit `C_∂` for actual SU(2) Wilson | not obtained; absolute uniform-`L` form false; relative `(X_avg)` would need (4.3) all-order | `PROOF SKETCH WITH GAPS` |
| `(X_avg)`, H2, and `BL` for SU(2) Wilson on fixed-ratio tori | not proved; not refuted here | `PROOF SKETCH WITH GAPS` |
| Tier-1/a candidate result claim | none | - |

---

## 6. Files and reproducibility

- `src/gauss1d_potential.py` - exact dense first-chaos 1D periodic massive Gaussian construction of `D_x`/`A_x`, both potential forms (2.5)/(2.6), Fourier norm, scan, and iid exact checks. Modes: `check` (matches report reference to 8 digits and checks (2.5)=(2.6) to `2.6e-15`), `verify` (circulant/PSD/iid exact), `scan` (table for `m²=100,10,1,0.1`, `n=2..8`), `potential` (Green function/coarse geometric kernel).
- `src/delocalization_bounds.py` - exact integer lower bounds (2.9) for `d=1,4`, standard torus `L=2n+4`.
- `src/ising1d_bl.py` - exact full-`L²` 1D Ising ring `S` operator (translation-reduced over even/odd base cubes); modes `test` (β=0 gives 0; β>0 positive), `scan` (`||S||` vs `L` at fixed `n`), `product` (exact additive product-state Rayleigh quotients).
- `src/su2_loop_signs.py` - exact Fraction checks of the signed 6j, Bessel series `t_{1/2}`, leading area-4 activity, and seam integral value.
- `logs/` - `gauss1d_verify.log`, `gauss1d_validate.log`, `gauss1d_scan.log`, `delocalization_bounds.log`, `ising1d_test.log`, `ising1d_scan.log`, `ising1d_product.log`, `su2_loop_signs.log`.
- `tables/` - `iid_linear_Cpartial.csv`, `gauss1d_validate.csv`, `gauss1d_m2_*.csv`, `delocalization_bounds.csv`, `ising1d_normS.csv`, `ising1d_product_rayleigh.csv`.

Run:
```
cd [internal archive]
python3 src/gauss1d_potential.py verify
python3 src/gauss1d_potential.py check
python3 src/delocalization_bounds.py
python3 src/ising1d_bl.py test
python3 src/ising1d_bl.py scan      # ~1 min
python3 src/ising1d_bl.py product   # ~1 min
python3 src/su2_loop_signs.py
```
All assertions in `verify`, `check`, `test`, `product`, and `su2_loop_signs` pass on the captured logs.

---

## 7. Bottom line

- **Loop-soup/potential theory works cleanly in the Gaussian random-walk testbed:** the first-chaos leakage is the boundary/exterior-prediction covariance of the random-walk Green function (2.5)-(2.6), with explicit `C_∂` in the zero-range case (`→d`, `d=4` first chaos `4`, full `L²` standard torus at least `64`) and finite numerical `C_∂(m²)` in the 1D massive walk.
- **But the absolute uniform-in-torus-side `(BL)` used to derive a uniform `(X_avg)` is false for actual SU(2) Wilson at every strong-coupling `β_W>0`:** product-state delocalization gives `||S||≳c(β,n)(L/n)^4→∞` as `L→∞` whenever `D_x≠0` and clustering holds (both quoted v7 strong-coupling facts). The same growth is verified exactly in full-`L²` 1D Ising (`NUMERICAL`). This is not a refutation of `(X_avg)` or H2; the BL route must be replaced by the relative operator inequality `S≤ε_X A` on the unbounded family of tori, or restricted to bounded aspect ratio where constants may depend on `L/n`.
- **For SU(2) Wilson itself no explicit `C_∂` is proved:** the nonabelian loop gas is signed at seams (exact 6j `-1/3`, rank-2 seam), so there is no positive loop-soup/random-walk Green-function representation to feed potential theory; only order-by-order positive leading strong-coupling activities exist, and the all-order tail/martingale bound (4.3) remains a `PROOF SKETCH WITH GAPS`. No a candidate result claim.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
