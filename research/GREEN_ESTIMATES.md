# Sharp 4D torus Green estimates, cube forms, and BL/X_avg obstructions

**Labels:** `QUOTE`, `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `CONJECTURE`.

---

## 0. Verdict at a glance

1. **Sharp torus Green estimates in 4D (`PROVED`).** For the zero-mean lattice Green function on \(\Lambda_L^4\),
   \[
   G_L(x)=\frac1{L^4}\sum_{k\in\Lambda_L^{4*}\setminus\{0\}}\frac{e^{ik\cdot x}}{\lambda(k)},\qquad
   \lambda(k)=4\sum_{\mu=1}^4\sin^2(k_\mu/2),
   \tag{0.1}
   \]
   with \(x^*\in[-L/2,L/2]^4\) the nearest torus representative, one has
   \[
   |G_L(x)|\le \frac{C}{1+|x^*|^2},\qquad
   |\nabla G_L(x)|\le \frac{C}{(1+|x^*|)^3},
   \tag{0.2}
   \]
   and at the critical gradient exponent
   \[
   \boxed{\ \sum_{x\in\Lambda_L^4}|\nabla G_L(x)|^{4/3}\le C\log L.\ }
   \tag{0.3}
   \]
   The exponent \(4/3\) is sharp: dyadic shells \(r\sim2^j\) contribute \(r^3(r^{-3})^{4/3}\asymp1\), and the numerical sums grow linearly in \(\log L\) (`NUMERICAL`, §2.2). For every \(q>4/3\) the sum is bounded; for every \(q<4/3\) it grows like \(L^{3-3q}\).

2. **Potential-theoretic dipole layer: a real 4D logarithm (`PROVED` upper / sharp `NUMERICAL`).** A boundary layer whose kernel is a normal derivative of \(G\) has absolute Schur/row sum
   \[
   \sum_{z\in\partial Q_n}|\nabla G(x-z)|\asymp \log n
   \tag{0.4}
   \]
   at bounded depth from a face centre. Thus any estimate that bounds \(D_x\) entrywise or by absolute boundary summability loses a logarithm in 4D. The actual BL operator has signed cancellations; this log is **not** asserted to survive in \(\|S\|\). It explains why naive Green/Schur bounds cannot prove the sharp \(n'^3\) constant.

3. **Exact 4D local full-product counterexample to uniform-in-\(L\) `(BL)` (`PROVED` / `COUNTEREXAMPLE`).** For the 4D iid product Gaussian with \(b=2\) block averages and cube side \(n'=2n\), an isolated-block product Hermite state supported on \(M=\lfloor L/(n+1)\rfloor^4\) blocks gives
   \[
   \boxed{\ \|S\|_{\rm full}\ge M\big[(n'+1)^4-n'^4\big],\qquad
   \varepsilon_X^{\rm on\ state}=\frac{(n'+1)^4-n'^4}{(n'+1)^4}
   =1-\Big(\frac{n'}{n'+1}\Big)^4.\ }
   \tag{0.5}
   \]
   Hence \(\|S\|_{\rm full}\gtrsim4M(n')^3\) grows like \((L/n')^4(n')^3\) for \(L\gg n'\): literal uniform-in-\(L\) `(BL)` is **false even for a finite-range local product measure** in 4D. On the standard torus \(L=2n+4\), \(M=16\), so the full-space lower bound is exactly \(16\times\) the first-chaos constant \((n'+1)^4-n'^4\) (`BL_SCALING`). The same state gives \(\varepsilon_X\sim4/n'\): p=1 is attained, p=2 is excluded; no p=1 failure is produced.

4. **Critical local 4D massless scalar GFF (`NUMERICAL` + `PROOF SKETCH WITH GAPS`).** The exact first-chaos finite-torus formula (§5) gives:
   - at lowest axial momentum, \(\|S_{\rm lin}\|/n'^3=0.921,0.883,0.874,0.873\) for \(n'=4,6,8,10\) - bounded, consistent with `(BL)` with an \(n'\)-uniform constant;
   - at corner momentum the sampled ratios decrease \(8.59,7.23,6.62\) for \(n'=4,6,8\);
   - \(n'\varepsilon_X\) at lowest axial momentum grows slowly \(2.925,3.685,4.237,4.661\) for \(n'=4,6,8,10\). This finite-size sequence is consistent with a finite limit (extrapolation with \(1/n,1/n^2\) gives \(\approx7.2\)) or a slow log; the leading boundary-layer calculation \(D\asymp n^5,\ B\asymp n^6\) predicts \(\varepsilon_X\asymp1/n\), hence p=1. No Green counterexample to p=1 is obtained (`CONJECTURE`: p=1 holds for this testbed).

5. **Universal p=1 is already ruled out, but not by locality (`QUOTE`, `COUNTEREXAMPLE` from `BL_BOUND`).** The reflection-positive all-to-all Gaussian model of `BL_BOUND` has \(\|S\|\gtrsim(15/45632)(n')^4\) and \(\varepsilon_X\ge15/1472>0\). Together with (0.5) this separates the mechanisms: reflection positivity/coarse-law hypotheses alone do not give p=1, while local finite-range/product boundary layers do have the \(n'^3\) scaling. A Wilson proof must establish the Wilson-specific local boundary-layer/cancellation estimate, not a generic Green or RP bound.

6. **1-form Maxwell cube form (`QUOTE` + `PROOF SKETCH`).** The same 4D Green scaling applies to the transverse Hodge Green \(P(k)/\lambda(k)\) and the cycle-space cube form \(q_m(k)\) of `MAXWELL_ALIAS_TWOLOOP`. The observed low-momentum coefficient \(C_m\) scales like \(m^4\) (\(C_2=0.15498\), \(C_4/C_2=17.36\) vs \(16\)); a Hodge Dirichlet/Poincare argument gives \(C_m\asymp m^4\) (`PROOF SKETCH WITH GAPS`). This feeds the already-proved straight-path \(L^2\) no-go \(C_A^{\min}\sim29L^2/(24\pi^2C_n)\); it does not by itself bound Wilson `(BL)` or `(X_avg)`.

7. **Actual SU(2) Wilson status unchanged.** No proof of Wilson `(BL)` or p=1 `(X_avg)` at any \(\beta_W>0\) is obtained. The Green estimates here are Gaussian/precision-form statements; they do not control the non-Gaussian compact Wilson measure. The conditional constants of `BL_BOUND` remain those available if Wilson `(BL)` is ever proved.

---

## 1. Setup and exact Green-function definition

Let \(\Lambda_L^d=(\mathbb Z/L\mathbb Z)^d\), \(d=4\), and let \(-\Delta_L\) be the positive discrete Laplacian with Fourier symbol
\[
\lambda(k)=4\sum_{\mu=1}^4\sin^2(k_\mu/2),\qquad k_\mu=\frac{2\pi n_\mu}{L}.
\tag{1.1}
\]
The zero-mean Green function is (0.1); equivalently
\[
(-\Delta_L)G_L=\delta_0-\frac1{L^4},\qquad \sum_{x\in\Lambda_L^4}G_L(x)=0.
\tag{1.2}
\]
On an infinite cube we write \(G_\infty\) for the same Fourier integral over \([-\pi,\pi]^4\); the massive Dirichlet Green on a cube \(Q\) is \(G_{D,Q}=(-\Delta_Q+m^2)^{-1}\) with zero exterior boundary values.

For coarse objects (`b=2`, coarse side \(n\), fine cube side \(n'=2n\)) we use the exact notation of `XAVG_RP` and `BL_BOUND`:
\[
M_x=U^*P'_xU,\quad D_x=(I-P_{T(x)})M_x(I-P_{T(x)})\ge0,\quad
S=\sum_xD_x,\quad A=\sum_x(I-P_{T(x)}).
\tag{1.3}
\]
`(BL)` is \(\|S\|\le C_\partial n'^3\); `(X_avg)` is \(S\le\varepsilon_X A\).

For the Gaussian calculations below, take a fine real scalar field with precision \(P_f=-\Delta_{2L}+m^2\) (zero mode removed at \(m=0\)) and coarse block average
\[
c_y=\frac1{16}\sum_{\rho\in\{0,1\}^4}\phi_{2y+\rho}.
\tag{1.4}
\]
The coarse Fourier covariance is exactly
\[
C_c(K)=\frac1{16}\sum_{\nu\in\{0,1\}^4}
\frac{\prod_{\mu=1}^4\cos^2(k_{\nu,\mu}/2)}
{\lambda(k_\nu)+m^2},\qquad k_\nu=\frac{K+2\pi\nu}{2},
\tag{1.5}
\]
with any zero denominator omitted. At \(K\ne0\) this is the covariance eigenvalue of the coarse Fourier mode; at \(m=0,K=0\) it is zero (the fine zero mode is absent).

---

## 2. Sharp 4D torus Green and gradient estimates

### 2.1 Pointwise Green and gradient bounds - `PROVED`

**Lemma G1.** There is an absolute \(C<\infty\) such that for every \(L\ge4\) and every \(x\in\Lambda_L^4\), with \(r=1+|x^*|\),
\[
|G_L(x)|\le Cr^{-2},\qquad
|\nabla G_L(x)|:=\Big(\sum_{\mu=1}^4|G_L(x+e_\mu)-G_L(x)|^2\Big)^{1/2}\le Cr^{-3}.
\tag{2.1}
\]

*Proof (Fourier/heat-kernel splitting).* Let \(K_t^L(x)\) be the continuous-time lattice heat kernel with Fourier multiplier \(e^{-t\lambda(k)}\). Then
\[
G_L(x)=\int_0^\infty\big(K_t^L(x)-L^{-4}\big)\,dt.
\tag{2.2}
\]
For \(t\ge cL^2\) the spectral gap \(\min_{k\ne0}\lambda(k)\asymp L^{-2}\) gives
\(|K_t^L(x)-L^{-4}|\le CL^{-4}e^{-c't/L^2}\); its integral is \(O(L^{-2})\le Cr^{-2}\).
For \(t\le cL^2\), the standard local CLT on \(\mathbb Z^4\) (summed over the nearest torus images; for \(|x^*|\le L/2\) all other images are at distance \(\ge L/2\ge |x^*|\)) gives
\[
K_t^L(x)\le C\min(1,t^{-2})e^{-c|x^*|^2/t}\quad(t\ge1),\qquad
K_t^L(x)\le Ce^{-c|x^*|^2/t}\quad(t\le1).
\]
Integrating \(t\in[0,cL^2]\) gives \(O(r^{-2})\) (the \(t\le1\) part is \(O(1)\); for \(r\ge1\) the \(t\sim r^2\) Gaussian tail contributes \(r^{-2}\), and for \(r\lesssim1\) the integral is bounded). The same splitting applied to \(K_t^L(x+e_\mu)-K_t^L(x)\) gives \(O(r^{-3})\). ∎

*Remark.* \(G_L(x)\) is not positive everywhere on the torus (it can be slightly negative at far distances); the absolute-value bound is the correct statement.

### 2.2 Critical gradient exponent `4/3` - upper `PROVED`, sharpness `NUMERICAL` + `PROOF SKETCH`

Split \(\Lambda_L^4\) into \(O(\log L)\) dyadic shells \(2^j\le |x^*|<2^{j+1}\), \(0\le j\lesssim\log_2L\), plus the ball \(|x^*|<2\). On shell \(j\), (2.1) gives \(|\nabla G_L(x)|\le C2^{-3j}\), while the shell has \(O(2^{4j})\) sites. Therefore
\[
\sum_x|\nabla G_L(x)|^{4/3}
\le C\sum_{j=0}^{\log L}2^{4j}\,2^{-4j}+O(1)
\le C\log L.
\tag{2.3}
\]
This proves (0.3). For \(q>4/3\) the geometric series converges; for \(q<4/3\) the last shell dominates as \(L^{3-3q}\). Sharpness at \(q=4/3\) requires a lower bound on a positive proportion of the shell; the Green gradient is comparable to \(r^{-3}\) away from coordinate hyperplanes (standard Fourier asymptotics; `PROOF SKETCH` for a uniform lower bound), and the exact finite-\(L\) sums below confirm the slope.

**Numerical check (`src/green_torus_check.py`, `logs/green_torus_check.log`).**

| \(L\) | \(G_L(0)\) | \(\max |G_L(x)|\,|x^*|^2\) | \(\max|\nabla G_L|\) | \(\max|\nabla G_L|\,|x^*|^3\) | \(\sum|\nabla G_L|^{4/3}\) | \(\log L\) |
|---:|---:|---:|---:|---:|---:|---:|
| 4 | 0.147072638 | 0.02256 | 0.249023 | 0.15485 | 0.741320 | 1.3863 |
| 6 | 0.151169733 | 0.02627 | 0.249807 | 0.17425 | 0.878621 | 1.7918 |
| 8 | 0.152777707 | 0.02781 | 0.249939 | 0.17681 | 0.980503 | 2.0794 |
| 12 | 0.153965158 | 0.02921 | 0.249988 | 0.17758 | 1.127378 | 2.4849 |
| 16 | 0.154386940 | 0.03083 | 0.249996 | 0.17770 | 1.232758 | 2.7726 |

The finite differences of the \(4/3\)-sums divided by \(\Delta\log L\) are \(0.339,0.354,0.352,0.366\), confirming linear growth in \(\log L\). Parseval gives the exact check
\[
\sum_{x\in\Lambda_L^4}|\nabla G_L(x)|^2=G_L(0)
\tag{2.4}
\]
(verified to \(10^{-12}\) for \(L=4,6,8,12,16\)); thus the \(\ell^2\) norm is \(O(1)\) while the critical \(\ell^{4/3}\) norm is \(\Theta(\log L)\).

### 2.3 Potential-theoretic dipole log - `PROVED` upper

Take a face \(F_n\) of the cube \(Q_n\) and \(x\) at distance \(1\) from its centre. For dyadic tangential distance \(r\sim2^j\), the 3-dimensional face contains
\[
\#\{z\in F_n:\ |z-x|\sim2^j\}\asymp (2^{j+1})^3-(2^j)^3\asymp 2^{3j}
\]
points. Combining this count with (0.2) gives
\[
\sum_{z\in F_n}|\nabla G(x-z)|
\lesssim\sum_{2^j\le n}2^{3j}\,2^{-3j}
\lesssim\log n.
\tag{2.5}
\]
The matching lower bound follows from the standard lower bound \(|\nabla G(z)|\gtrsim|z|^{-3}\) on a positive proportion of the shell (`PROOF SKETCH`); hence
\[
\sum_{z\in F_n}|\nabla G(x-z)|\asymp\log n.
\tag{2.6}
\]
This is exactly the critical 4D boundary logarithm; the same shell count is the reason the \(4/3\) gradient norm diverges logarithmically on the torus. It appears in **absolute** double-layer bounds (replace the signed kernel \(\partial_nG(x-z)\) by its absolute value). In the shape derivative of a Dirichlet Green form, the signed kernel is
\[
K_{\partial Q}(x,y)=\int_{\partial Q}\partial_nG(x-z)\,\partial_nG(z-y)\,d\sigma(z);
\tag{2.7}
\]
absolute estimation gives a \(\log n\) loss, whereas the PDE calculation of §5 uses the signed quadratic form and yields the leading \(n^5\) without this log.

---

## 3. Cube forms and 1-form Hodge Green

For the Maxwell testbed of `MAXWELL_ALIAS_TWOLOOP`, the transverse free-Maxwell covariance has Fourier symbol
\[
\widehat C(k)=\frac{P(k)}{\lambda(k)},\qquad P(k)=I-\frac{s(k)s(k)^*}{|s(k)|^2},\quad s_\mu(k)=e^{ik_\mu}-1,
\tag{3.1}
\]
and the cube cycle-space covariance is
\[
L_{\rm cube}=Q(Q^TA_0Q)^{-1}Q^T,\qquad
q_m(k)_{\mu\nu}=\sum_\delta e^{-ik\cdot\delta}G_m^{\mu\nu}(\delta).
\tag{3.2}
\]
Here \(0\le P(k)\le I\); in Fourier space the Hodge Green has the same \(k^{-2}\) scaling as the scalar Green. Its Dirichlet form on the cycle space obeys the same 4D boundary-layer scaling as (2.1). We record:

- `QUOTE` (`MAXWELL_ALIAS_TWOLOOP` §3.1): \(q_{n'}(k)\big|_{P_\perp}=C_{n'}k^2I_3+O(k^3)\) with \(C_{n'}>0\), and \(C_2=0.1549810484\).
- `NUMERICAL` (from the same document): \(C_4/C_2=17.36\), close to \(2^4=16\), and \(C_{n'}\asymp(n')^4\).
- `PROOF SKETCH WITH GAPS`: the 4D discrete 1-form Dirichlet principle on \(Q_n\) (`-Δ_1` on cycle space) gives \(c(n')^4\le C_{n'}\le C(n')^4\). The lower bound follows from the Poincare inequality on the cube, the upper from the Green trace bound \(\sum_{z\in Q_n}L_{\rm cube}(z,z)\lesssim(n')^4\); matching constants require the lattice-to-continuum boundary-layer comparison.

**Consequence already `PROVED` in `MAXWELL_ALIAS_TWOLOOP`:** for the straight-path Maxwell block at lowest momentum \(K_L=(0,0,0,2\pi/L)\),
\[
C_A^{\min}(K_L)=\frac{29}{24\pi^2C_n}L^2+o(L^2),
\tag{3.3}
\]
so no \(L\)-uniform first-chaos \(C_A\) exists for massless straight-path Maxwell. For the cube-average map the high-alias covariance vanishes to order \(k^2\), removing the \(k^{-2}\) divergence along the axis; global 4D \(L\)-independence remains a `CONJECTURE` quoted from that document. These are Gaussian `(H2)`/cube-form facts, not a proof of Wilson `(BL)` or `(X_avg)`.

---

## 4. Exact 4D product-Gaussian test: local `(BL)` and its \(L\)-dependence

### 4.1 The isolated-block state - `PROVED`

Consider fine iid \(\phi_s\sim N(0,1)\) on \(\Lambda_{2L}^4\), coarse blocks \(B_y=\{2y+\rho:\rho\in\{0,1\}^4\}\), and coarse variables \(c_y=(1/16)\sum_{\rho\in B_y}\phi_{2y+\rho}\). Let \(H_k\) be the probabilists' Hermite polynomials in the standardized block average; \(H_1(u_y)\) is a normalized block variable and product monomials over distinct blocks are orthonormal.

Take a set \(Y\) of \(M\) coarse blocks spaced at least \(n+1\) in every coordinate on the coarse torus \(\Lambda_L^4\), and put
\[
F_Y=\prod_{y\in Y}H_1(u_y).
\tag{4.1}
\]
Because the sets of fine-cube starts touching distinct blocks of \(Y\) are disjoint, each cube meets at most one block of \(Y\). For a cube \(x\) meeting block \(y\in Y\) in \(m=m_{x,y}\) fine sites (\(0\le m\le16\)):
- if \(m=0\), the block is exterior and \(D_x\) kills this factor;
- if \(m=16\), the whole block is inside the cube, so the fine exterior knows nothing about its mean and \(M_x\) kills the factor;
- if \(1\le m\le15\), the conditional variance fraction retained by the fine exterior is \((16-m)/16\), so \(D_xF_Y=\frac{16-m}{16}F_Y\).

For fixed \(y\), let \(\mathcal T_y=\{x:1\le m_{x,y}\le16\}\) be the cube starts touching the block. Each of the 16 fine sites of the block belongs to \((n')^4\) cube starts, so
\[
\sum_{x\in\Lambda_L^4}m_{x,y}=16(n')^4,\qquad
\sum_{x\in\mathcal T_y}m_{x,y}=16(n')^4,\qquad
|\mathcal T_y|=(n'+1)^4.
\tag{4.2}
\]
The retained exterior fraction is \((16-m)/16\), which vanishes at \(m=16\). Summing over \(x\in\mathcal T_y\) gives
\[
\sum_{x\in\mathcal T_y}\frac{16-m_{x,y}}{16}
=(n'+1)^4-(n')^4.
\tag{4.3a}
\]
Consequently
\[
S F_Y=\sum_{y\in Y}\big[(n'+1)^4-n'^4\big]F_Y
=M\big[(n'+1)^4-n'^4\big]F_Y.
\tag{4.3}
\]
The maximum admissible \(M\) is
\[
M=\Big\lfloor\frac{L}{n+1}\Big\rfloor^4.
\tag{4.4}
\]
This proves (0.5). For the denominator in `(X_avg)`, a cube touching exactly one occupied block has \(P_TF_Y=0\) and \(\|g_x\|^2=1\); a cube touching none has \(g_x=0\). Hence
\[
\sum_x\|g_x\|^2=M(n'+1)^4,
\tag{4.5}
\]
and the Rayleigh quotient is exactly
\[
\varepsilon_X(F_Y)=\frac{(n'+1)^4-n'^4}{(n'+1)^4}
=1-\Big(\frac{n'}{n'+1}\Big)^4\sim\frac4{n'}.
\tag{4.6}
\]
`src/iid4d_check.py` verifies (4.3)-(4.6) in exact rational arithmetic for \(n=2,\dots,12\).

### 4.2 Consequences - `COUNTEREXAMPLE` / p=1 sharpness

1. **Uniform-in-\(L\) `(BL)` is false for a local product measure in 4D.** At fixed \(n'\), choosing \(L=K(n+1)\) gives \(M\sim K^4\) and \(\|S\|_{\rm full}\gtrsim4K^4(n')^3\), unbounded in \(K\). This is a local finite-range analogue of the all-to-all RP obstruction in `BL_BOUND`; it does not use any long-range covariance.
2. **On the standard torus \(L=2n+4\), \(M=16\).** The full-space lower bound is
   \[
   \|S\|_{\rm full}\ge16\big[(n'+1)^4-n'^4\big]
   \quad\text{and}\quad
   \|S\|_{\rm full}/(n')^3\to64,
   \tag{4.7}
   \]
   while the first-chaos constant is \((n'+1)^4-n'^4\sim4(n')^3\) (`BL_SCALING`). Thus the linear/first-chaos constant is not the full-space constant even in a local product model; nonlinear Hermite degrees cost at most a fixed factor at \(L=O(n')\).
3. **p=2 is excluded; p=1 is sharp at the lower-bound level.** (4.6) gives \(\varepsilon_X\ge4/n'+O(n'^{-2})\), so \(\varepsilon_X=O(n'^{-(1+\delta)})\) is impossible for \(\delta>0\) in this local product model, while it is consistent with p=1. We do **not** claim an all-chaos upper bound `ε_X≤C/n'` from this calculation.
4. **Not a Wilson counterexample.** The iid product measure is the \(\beta_W=0\) scalar Gaussian analogue, not the SU(2) Wilson measure; no conclusion about actual Wilson `(BL)` follows.

---

## 5. Critical local massless 4D scalar Gaussian: first-chaos BL and `X_avg`

### 5.1 Exact finite-torus formula - `PROVED` algebra

Let \(P_f=-\Delta_{2L}\) (zero mode removed), \(c=B\phi\) the block average (1.4), and \(C_c\) the covariance (1.5). For a coarse linear test function \(F_h=\sum_yh_yc_y\), let \(T\) be the coarse blocks meeting a fine cube and \(h_T\) its restriction. Define:
- \(H_c=(C_c^{-1})_{TT}\), the principal submatrix of the coarse precision in real space; the coarse conditional covariance given \(c_{T^c}\) is \(H_c^{-1}\).
- \(P_Q\), the Dirichlet restriction of \(-\Delta\) to fine sites of the cube \(Q\) (zero exterior boundary).
- \(q\in\mathbb R^{Q}\), the block-average embedding of \(h_T\): \(q_s=h_{\text{block}(s)}/16\) for fine sites \(s\) inside the cube; block parts outside the cube are known under fine exterior conditioning and do not contribute to the covariance.

Then the exact local leakage quadratic form is
\[
D_Q(h)=h_T^*H_c^{-1}h_T-q^*P_Q^{-1}q\ge0,
\tag{5.1}
\]
and for a coarse Fourier mode \(K\ne0\),
\[
\frac{\|S_{\rm lin}\|}{1}\text{ Rayleigh at }K
=\frac{\sum_{r\in\{0,1\}^4}D_{Q_r}(h_K)}{C_c(K)},\qquad
\frac{\langle F_K,SF_K\rangle}{\sum_x\|g_x\|^2}
=\frac{\sum_rD_{Q_r}(h_K)}{\sum_rh_{K,r}^*H_{c,r}^{-1}h_{K,r}},
\tag{5.2}
\]
where \(r\) labels the \(b^4=16\) fine-cube offsets and \(h_K(y)=e^{iK\cdot y}\). Both coarse and fine inverses are evaluated exactly: the coarse precision is inverse Fourier-transformed from \(1/C_c(K)\); the fine Dirichlet inverse is diagonalized by the exact 4D tensor sine basis, with eigenvalues
\[
\sum_{\mu=1}^4\Big(2-2\cos\frac{\pi r_\mu}{n'+1}\Big),\qquad r_\mu=1,\dots,n'.
\tag{5.3}
\]
`src/gff4d.py` implements (5.1)-(5.3). It was validated in two exact limits:
- 1D iid limit: \(\varepsilon_X=1/(2n+1)\) to \(10^{-4}\) at \(m^2=10^6\);
- 4D iid limit at \(n'=4\): BL ratio \(368.9995\) vs exact \(369\), \(\varepsilon_X=0.590400\) vs exact \(369/625\).

### 5.2 Numerical results (`NUMERICAL`) - sampled modes, double precision

`tables/critical_gff4d.csv`, `logs/critical_gff4d_scan.log`:

| \(n\) | \(n'\) | \(L\) | mode \(K\) | \(C_c(K)\) | \(\|S_{\rm lin}\|\) ratio | ratio\(/n'^3\) | \(\varepsilon_X\) | \(n'\varepsilon_X\) |
|---:|---:|---:|---|---:|---:|---:|---:|---:|
| 2 | 4 | 8 | axial \((1,0,0,0)\) | 0.395527 | 58.9411 | 0.92095 | 0.73129 | 2.9252 |
| 3 | 6 | 10 | axial | 0.623258 | 190.709 | 0.88291 | 0.61416 | 3.6850 |
| 4 | 8 | 12 | axial | 0.901763 | 447.498 | 0.87402 | 0.52966 | 4.2373 |
| 5 | 10 | 14 | axial | 1.230979 | 872.837 | 0.87284 | 0.46611 | 4.6611 |
| 2 | 4 | 16 | axial | 1.610884 | 15.6885 | 0.24513 | 0.73614 | 2.9445 |
| 2 | 4 | 8 | corner \((4,4,4,4)\) | 0.0078125 | 549.638 | 8.5881 | 0.67487 | 2.6995 |
| 3 | 6 | 10 | corner \((5,5,5,5)\) | 0.0078125 | 1560.86 | 7.2262 | 0.54088 | 3.2453 |
| 4 | 8 | 12 | corner \((6,6,6,6)\) | 0.0078125 | 3389.23 | 6.6196 | 0.44874 | 3.5899 |

Observations:
- At axial low momentum, \(\|S_{\rm lin}\|/n'^3\) is flat at \(0.87\)-\(0.92\); at fixed \(n=2\), increasing \(L\) from \(8\) to \(16\) decreases the ratio to \(0.245\) (as expected from \(C_c\sim L^2\) for a fixed low-momentum mode). The global maximum in the tested \(n=2\) set is at the corner, where the ratio \(8.59\) decreases to \(6.62\) by \(n'=8\). All sampled values are consistent with a finite \(C_\partial\), i.e. `(BL)` at exponent \(n'^3\).
- The low-momentum \(n'\varepsilon_X\) sequence \(2.925,3.685,4.237,4.661\) is the only quantity that could suggest a logarithm on this small range; however, the leading boundary-layer scaling (§5.3) predicts a finite limit, and fits with \(1/n,1/n^2\) corrections extrapolate to \(\approx7.2\). We record this as an unresolved finite-size question (`NUMERICAL`, `CONJECTURE`: p=1 holds), not as a counterexample.

### 5.3 Potential-theoretic shape-derivative explanation - `PROOF SKETCH WITH GAPS`

Let \(Q_n\) be the coarse cube of side \(n\) (lattice spacing \(2\); the counting powers below are in coarse units) and \(h\) a coarse plane wave with physical momentum \(K\sim L^{-1}\sim n^{-1}\). Let \(u_h\) solve the coarse massless Dirichlet problem
\[
-\Delta_{\rm coarse}u_h=h\quad\text{in }Q_n,\qquad u_h=0\quad\text{on }\partial Q_n.
\tag{5.4}
\]
Then:
- the coarse Dirichlet mass is the energy
  \[
  B_Q(h)=h^*G_{D,Q}^{c}h\asymp\int_{Q_n}|\nabla u_h|^2\asymp n^{d+2}=n^6;
  \tag{5.5}
  \]
  in scaled coordinates \(X=x/n\), \(u_h=n^2U(X)\) and \(B=n^6\int_{Q_1}|\nabla U|^2\).
- The difference between coarse conditional covariance (block averages outside) and fine conditional covariance (fine values outside) is, to first order in the boundary-layer width \(\delta=1\), the Hadamard shape derivative of the Dirichlet Green form:
  \[
  D_Q(h)\approx\int_{\partial Q_n}\delta(z)\,
  \partial_nu_h(z)\,\overline{\partial_nu_h(z)}\,d\sigma(z)
  \asymp n^{d-1}\,n^2=n^5.
  \tag{5.6}
  \]
  The factor \(n^{d-1}=n^3\) is the boundary area, and \(\partial_nu_h\sim n\) is the normal derivative of the \(n^2\)-sized solution. Near edges/corners of the cube the Poisson solution has the usual \(r^2\log r\) corner singularities, whose normal derivatives are square-integrable on the boundary; they do not change the leading \(n^5\) power.
- Since \(C_c(K)\asymp L^2\asymp n^2\),
  \[
  \|S_{\rm lin}\|\asymp\frac{D_Q}{C_c}\asymp n^3\asymp(n')^3,\qquad
  \varepsilon_X\asymp\frac{D_Q}{B_Q}\asymp\frac1n\asymp\frac1{n'},
  \tag{5.7}
  \]
  i.e. `(BL)` at the sharp boundary exponent and `(X_avg)` at p=1. All constants are finite because the scaled normal derivative is bounded in \(L^2(\partial Q_1)\); no leading logarithm survives in the signed quadratic form.
- **Gaps:** a fully rigorous lattice proof must (i) justify the first-order boundary-layer approximation (5.6) with uniform lattice Green gradient bounds (the \(4/3\) log shows absolute-value estimates lose a log); (ii) control the 16 offset cubes and the coarse-vs-fine boundary shift simultaneously; (iii) extend from first chaos to all \(L^2\). The numerics in §5.2 agree with (5.7) but do not replace this proof. Conditional on the signed boundary-layer bounds (5.5)-(5.6), the conclusion (5.7) is `PROVED-CONDITIONAL`; establishing those bounds here is `PROOF SKETCH WITH GAPS`.

### 5.4 Does the Green log rule out p=1?

No. The exact `4/3` gradient log (0.3) is a real 4D phenomenon, and it does force a \(\log n\) loss in absolute Schur/dipole estimates (2.6). But the actual leakage form is a **signed** Dirichlet/Hadamard quadratic form; the leading boundary normal derivative is square-integrable without a log. The finite-\(n\) first-chaos data are consistent with \(n'\varepsilon_X\to\) finite constant. Thus the Green/potential route gives no counterexample to p=1 for the local critical Gaussian; instead it predicts p=1 and identifies precisely which absolute-value estimates are logarithmically lossy.

---

## 6. Relation to `(X_avg)`, p=1, and actual Wilson

1. **Universal p=1 is false (`QUOTE`/`COUNTEREXAMPLE`, `BL_BOUND`).** In the reflection-positive Gaussian block/fibre model with \(C_f=I_{2N}+\frac1NJ_{2N}\), \(N=L^4\), \(V=n^4\),
   \[
   \|S\|\ge\frac{(N-V)V^2}{2(3N-2V)(2N-V)}
   \sim\frac{15}{45632}N\sim\frac{15}{45632}(n')^4,
   \qquad
   \varepsilon_X\ge\frac{q(1-q)}{2(3-2q)}\to\frac{15}{1472}>0.
   \tag{6.1}
   \]
   This is an all-to-all covariance counterexample; it proves no reflection-positivity/coarse-law-only argument can give `(BL)` or p=1. The local product counterexample (0.5) is complementary: it has finite-range product covariance and still violates uniform-in-\(L\) `(BL)`, but at standard aspect ratio it obeys the \(n'^3\) scaling and gives p=1 at the lower-bound level.
2. **What the Green estimates add.** They (i) prove the sharp 4D gradient endpoint and the absolute dipole log; (ii) give a potential-theoretic reason why local boundary layers scale as \(n'^3\) and p=1 at fixed aspect ratio; (iii) exhibit a local product model where the full-space BL constant is \(16\times\) the first-chaos constant at \(L=2n+4\) and grows as \((L/n')^4\) in general. They do **not** prove `(BL)` for non-Gaussian Gibbs/Wilson measures.
3. **What a Wilson proof still needs.** For finite-range Wilson at strong coupling, v7 Lemma 117/coupling gives exponential depth decay \(\xi^d\); `XAVG_RP` §3.3 writes the required boundary-layer weighted Schur bound. The missing step remains an all-order operator inequality over arbitrary correlated coarse functions \(F\), not a scalar Green estimate. At weak coupling/tuning, even the Gaussian comparison is only a heuristic because the massless photon is not the Wilson field.
4. **Conditional constants unchanged (`QUOTE`, `PROVED-CONDITIONAL`).** If actual Wilson `(BL)` holds with constant \(C_\partial\) in \(|\beta_W|<64/357\), then `BL_BOUND` gives `ε_X≤B/n'` with \(B=C_\partial/\varpi\), \(\varpi=1-\alpha_4\), and \(C_B≤1+K/\sqrt{n'}\) with \(K=(2C_\partial+800\sqrt{C_\partial})/\varpi\). No Green estimate here supplies the missing uniform \(C_\partial\) for Wilson.

---

## 7. Files, checks, and reproducibility

The checks use pure Python 3 standard library only.

- `src/gff4d.py` - exact first-chaos 4D scalar block-Gaussian calculator: coarse covariance (1.5), inverse-DFT precision kernel, separable 4D Dirichlet sine solve (5.3), offset orbits, 1D validation.
- `src/sym_axial.py` - permutation-symmetry reduction for axial momentum; used for \(n=4,5\) exact runs.
- `src/green_torus_check.py` - torus Green/gradient tables, Parseval check, \(4/3\)-norm log growth (`logs/green_torus_check.log`).
- `src/iid4d_check.py` - exact-rational isolated-block eigenvalues/ε_X for 4D iid product (`logs/iid4d_check.log`).
- `tables/critical_gff4d.csv` - full-precision numerical table for §5.2.
- `logs/sym_axial_n5.log` - raw \(n=5\), \(L=14\), \(K=(1,0,0,0)\) run.
- `checks.py` - master quick check (1D iid limit, 4D iid limit, Green Parseval, iid exact table, CSV identities, reproduction of \(n=2,L=8\) critical-GFF row).
- `checks.log` - captured output; all assertions pass.

Run:
```
cd the working archive
python3 checks.py
python3 src/green_torus_check.py
```

---

## 8. Bottom line

- **`PROVED`:** sharp 4D torus Green off-diagonal/gradient bounds (0.2), critical \(\sum|\nabla G_L|^{4/3}\le C\log L\) (0.3), and the exact local product isolated-block lower bound (0.5)-(4.6).
- **`COUNTEREXAMPLE`:** uniform-in-\(L\) `(BL)` fails for a finite-range 4D product Gaussian with \(\|S\|_{\rm full}\ge\lfloor L/(n+1)\rfloor^4[(n'+1)^4-n'^4]\sim4(L/n')^4(n')^3\); and p=1 fails for all-to-all RP/coarse laws (`QUOTE` `BL_BOUND`, \(\varepsilon_X\ge15/1472\)).
- **No p=1 failure from local 4D Green/potential theory:** the \(4/3\) gradient log and absolute dipole log are real, but the signed Dirichlet/Hadamard form cancels them at leading order; critical local scalar-GFF numerics are consistent with `(BL)` at \(n'^3\) and p=1. `CONJECTURE`: a fully rigorous first-chaos/all-chaos proof for the local critical scalar Gaussian with \(C_\partial<\infty\) and p=1 is possible via the signed boundary-layer estimate.
- **Actual SU(2) Wilson `(BL)`/p=1 `(X_avg)` remains unproved; no breakthrough claim is made.**

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
