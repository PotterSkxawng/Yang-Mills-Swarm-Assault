# Sharp scope boundary for covariance-lower-bound no-go: quantitative CD-to-resampling-Poincare threshold for finite-range lattice gauge measures, and exact Gaussian/bounded-density counterexamples outside that class

## Integrator card

- **Exact claims / labels.**
  1. **Theorem A (`PROVED-CONDITIONAL` on quoted finite-range covariance-decay theorem, Thm 64).** For a finite-range plaquette-product lattice gauge measure and bounded gauge-invariant observables with supports at link distance `d >= 3n-2`, a covariance lower bound `|Cov(f,g)| >= c` forces the resampling-Poincare constant to satisfy
     `lambda_n <= (e^2 q_n / kappa) log((e + kappa s^2/(64 e^2)) M^2 / c)`, `kappa = floor((d+2)/n) - 2`, `q_n = (2+1/n)^4`.
     For the Wilson block observable `O_p = 1 - (1/2) Re Tr U_p` (`s=4`, `M=2`), `(CD-poly-W)` forces `lambda_{n_k} = O(k 2^{-k/4})`; `(CD-subexp-subseq-W)` forces `lambda_{n_{k_m}} -> 0` with explicit rate. Any lower bound exceeding that threshold refutes the CD sequence.
  2. **Theorem B1 (`PROVED` model theorem / `COUNTEREXAMPLE` to a class-level extension).** Centered Gaussian `X` on `N` coordinates with `C = I + eps u u^T`, `u=(1,...,1)/sqrt(N)`, has `m=1`, `M=1+eps`, so `lambda_n >= 1/(1+eps)` for every cube family (bounded-spectrum all-chaos barrier), yet `Cov(X_i,X_j)=eps/N` for all `i != j` and the bounded observables `sign X_i, sign X_j` have `Cov >= 2 eps/(pi(1+eps)N)`. Uniform `lambda_n >= c0 > 0` therefore does NOT imply covariance decay outside the finite-range Gibbs class.
  3. **Theorem B2 (`PROVED` model theorem / `COUNTEREXAMPLE` to a class-level extension).** A gauge-invariant bounded-density tilt of product `Z2` lattice gauge measure (`rho = 1 + eps h_A h_B`, `rho in [1-eps,1+eps]`) satisfies `lambda_n >= (1-eps)/(1+eps)` for every cube family, yet local plaquette observables have covariance `eps/P_A P_B = Theta(L^{-8}) = Theta(r^{-8})` at half-torus separation (exact 2x2 torus enumeration: `Cov(p00,p11)=eps`, 32 gauge-invariant modes certified). Bounded density alone therefore does NOT imply covariance decay or a CD no-go; the finite-range dependence hypothesis of Thm 64 is essential.
  4. **Corollary C (`PROVED` for the method class).** Any certification of `(SVG-W)` through a measure satisfying `lambda_{n_k} >= (a_k/b_k)(m_k/M_k)` (bounded-density tilt of a bounded-spectrum Gaussian) requires `(a_k/b_k)(m_k/M_k) <= C (n_k/L_k)^gamma`. In particular uniformly bounded condition number and density ratio cannot prove `(SVG-W)`; free-Maxwell scaling `m/M asymp L^{-2}` is compatible only with `gamma <= 6`. This uses only the `lambda_n` lower bounds, not covariance decay.
  5. **Actual 4D SU(2) Wilson `(CD-poly-W)`, `(CD-subexp-subseq-W)`, `(SVG-W)` remain `OPEN`.** No actual-Wilson covariance lower bound or actual-Wilson no-go is proved here; no model result is claimed for actual Wilson.
- **Scope.** Theorems B1/B2 and Corollary C are model/class statements (Gaussian `R^N`; product `Z2` gauge measure; bounded-density/Gaussian comparison classes). Theorem A is a conditional theorem in the finite-range plaquette-product class, which contains actual SU(2) Wilson, using quoted Thm 64 / Cor. 166 / Cor. 102. All claims carry explicit class labels.
- **Constants.** `q_n=(2+1/n)^4` (`16<q_n<=625/16` for `n>=2`); threshold `A = 4e + kappa/e^2` for `s=4,M=2`; `lambda_{n_k} <= O(k 2^{-k/4})` under `(CD-poly-W)`; Gaussian bound `2 eps/(pi(1+eps)N)`; Z2 density `[1-eps,1+eps]` and `lambda_n >= (1-eps)/(1+eps)`; 4D Z2 `P_A=P_B=(L/2-1)L^3`, `Cov=eps/P_A P_B ~ 4 eps/L^8`; free-Maxwell exponent ceiling `gamma<=6`.
- **Files.** `REPORT.md`, `checks.py` (pure Python 3 stdlib, deterministic exact `Fraction` arithmetic; writes `checks.log`), `checks.log`.
- **One-line public summary.** A sharp scope boundary for covariance-lower-bound no-go: the finite-range Wilson class obeys a quantitative CD-to-lambda upper-bound threshold, while explicit Gaussian and gauge-invariant bounded-density counterexamples show uniform resampling-Poincare constants do not imply covariance decay outside that class.
- **Opening exploited.** The seed bounded-spectrum Gaussian all-chaos barrier and bounded-density barrier give `lambda_n >= c0` on natural model classes; the tempting route combines them with the covariance-decay theorem (Thm 64) to obtain a class-level no-go for CD covariance lower bounds. We test that route, prove the exact quantitative threshold in the class where it is valid, and refute its extension outside the finite-range Gibbs class by explicit exact counterexamples.
- **Ledger item moved.** `(CD-poly-W)/(CD-subexp-subseq-W)/(SVG-W)` covariance lower bound or no-go: proved quantitative CD-to-`lambda` threshold for the actual Wilson class; closed/obstructed the Gaussian and bounded-density class extensions with exact counterexamples; left actual-Wilson CD/`(SVG-W)` marked `OPEN` with sharper sufficient no-go target `lambda_{n_k} >> k 2^{-k/4}`.

---

## 1. Pinned setting and quoted inputs

We work in the finite-range plaquette-product lattice gauge class of the quoted covariance-decay theorem (v7 setting, as re-derived and audited in the corpus). Let `G subset U(N)` be compact, `phi` a positive continuous class function, `Lambda_L=(Z/LZ)^4` an even torus, and

\[
\mu(dU)=\frac1Z\prod_{p\in P}\varphi(U_p)\prod_{e\in E}dU_e .
\]

Actual SU(2) Wilson measure is the instance `phi(U)=exp(beta_W Re Tr U)` (absorbing constants into `Z`). For cube side `n>=2`, anchor `x`, cube `V_x` of links with base in `x+[0,n)^4`, and `P_x = E_mu[ . | links outside V_x ]`,

\[
E_n(f)=\frac1{n^4}\sum_{x\in X}\mu\bigl((f-P_xf)^2\bigr),\qquad
\lambda_n(\mu)=\inf_{\substack{f\in\mathcal A\\ \mathrm{nonconstant}}}\frac{E_n(f)}{\mathrm{Var}_\mu(f)} .
\]

`BP(n,varpi)` is `lambda_n(mu) >= varpi`.

**Quoted inputs (`QUOTE` / corpus-conditional).**

- **Covariance decay, Thm 64.** Suppose `BP(n,varpi)` holds for `mu` in the plaquette-product class above. Then `varpi<=4`, and for bounded `f,g in A` depending only on links of finite sets `S_f,S_g` with link-set distance `d=d(S_f,S_g)>=3n-2`,
  \[
  |\mathrm{Cov}_\mu(f,g)|\le
  \Bigl(e+\frac{\kappa\,|S_f||S_g|}{64e^2}\Bigr)\|f\|_\infty\|g\|_\infty
  e^{-\varpi\kappa/(e^2 q_n)},\qquad
  \kappa=\Bigl\lfloor\frac{d+2}{n}\Bigr\rfloor-2,\quad q_n=\Bigl(2+\frac1n\Bigr)^4 .
  \tag{1.1}
  \]
  The finite-range dependence of the density is used in the finite-speed step (`P_x h` depends only on `(W\setminus V_x) union partial V_x`). It is satisfied by actual Wilson but not by general bounded-density or nonlocal Gaussian measures.
- **Bounded-spectrum Gaussian all-chaos barrier.** For centered Gaussian `X` with `mI <= C <= MI`, `0<m<=M<infty`, every real `f in L^2` and every cube family obeys `E_n(f) >= (m/M) Var(f)`, i.e. `lambda_n >= m/M`.
- **Bounded-density barrier.** For a product probability `nu` on a finite product space and `mu << nu` with density `rho=dmu/dnu in [a,b]`, `0<a<=b<infty`, every coordinate-block family where each coordinate lies in `m` blocks obeys `E_n^mu(f) >= (a/b) Var_mu(f)`, i.e. `lambda_n(mu) >= a/b`. (Proof: `E_n^mu >= a E_n^nu >= a Var_nu >= (a/b) Var_mu`.)
- **Cor. 166 / Cor. 102** are quoted in the same class as before: coarse `BP(n_0,1/2)` on the straight-path block law at `beta_k=k+2`; full-range `(H2)_diag` would transfer it to fine `BP(n_k,varpi_0)`. These are used only for the downstream `(CD)=>no-go` scope statement, not in Theorems B1/B2/C.

---

## 2. Theorem A: exact quantitative CD-to-lambda upper bound in the finite-range class

**Theorem A (`PROVED-CONDITIONAL` on (1.1)).** Let `mu` be in the finite-range plaquette-product gauge class on a torus, `n>=2`, and let `f,g in A` be bounded gauge-invariant observables depending on finite link sets `S_f,S_g` at link-set distance `d>=3n-2`. Put `s=max(|S_f|,|S_g|)`, `M=max(||f||_infty,||g||_infty)`, `kappa=floor((d+2)/n)-2`, `q_n=(2+1/n)^4`. If `|Cov_mu(f,g)| >= c > 0`, then

\[
\boxed{\ \lambda_n(\mu)\ \le\ \frac{e^2 q_n}{\kappa}\,
\log\frac{(e+\kappa s^2/(64e^2))\,M^2}{c}\ } .
\tag{2.1}
\]

In particular, if `lambda_n >= varpi` (`BP(n,varpi)`), then necessarily

\[
c\ \le\ \bigl(e+\kappa s^2/(64e^2)\bigr) M^2\, e^{-\varpi\kappa/(e^2 q_n)}.
\tag{2.2}
\]

*Proof.* By definition of `lambda_n`, `BP(n,varpi)` holds for every `varpi<lambda_n` (and `varpi=lambda_n` by limit). Applying (1.1) to this `varpi` gives `c <= A exp(-varpi kappa/(e^2 q_n))` with `A=(e+kappa s^2/(64e^2))M^2`. Rearranging, `varpi <= (e^2 q_n/kappa) log(A/c)`. Letting `varpi -> lambda_n` yields (2.1). Conversely if `lambda_n >= varpi`, (2.2) follows from (1.1). ∎

**Corollary A1 (`(CD-subexp-subseq-W)` explicit rate).** If along a subsequence `k_m` and distances `r_m` with `3n_m-2 <= r_m <= L_m/4`, `r_m/n_m -> infty`, a fixed bounded local gauge-invariant `O` (support diameter `R_0`, `s=|S_O|`, `||O||_infty<=M`) has `|Cov(O_0,O_{r_m e_0})| >= c_m > 0`, then for `d_m >= r_m - R_0 >= 3n_m-2` (in particular `r_m >= 3n_m-2+R_0`; for a plaquette `R_0=1`), `kappa_m=(1+o(1))r_m/n_m`, and

\[
\lambda_{n_m}(\mu)\ \le\ (1+o(1))\,e^2 q_{n_m}\,\frac{n_m}{r_m}
\Bigl[\log\frac1{c_m}+\log r_m+O(1)\Bigr].
\tag{2.3}
\]

Hence `(CD-subexp-subseq-W)`, whose hypothesis is `log(1/c_m)+log(1+r_m)=o(r_m/n_m)`, forces `lambda_{n_{k_m}}(mu_k) -> 0`. Moreover it gives the explicit upper bound (2.3): the CD hypothesis cannot hold if `lambda_{n_{k_m}}` stays above that explicit `o(1)` threshold. **Label: `PROVED-CONDITIONAL` on (1.1).**

**Corollary A2 (`(CD-poly-W)` precise threshold).** Take SU(2) Wilson, `O=O_p=1-(1/2)ReTr U_p`, so `s=4`, `M=2`; then `(e+kappa*16/(64e^2))M^2 = 4e+kappa/e^2` and (2.1) reads

\[
\lambda_n(\mu)\le \frac{e^2 q_n}{\kappa}\log\frac{4e+\kappa/e^2}{c}.
\tag{2.4}
\]

For the UV-wing sequence `n_k=2^k n_0`, `L_k=2^{3k/2}`, `d_k=floor(sqrt(n_kL_k))`, using link distance `d_k'=d_k-2`, `kappa_k=floor(d_k/n_k)-2=(1+o(1))d_k/n_k`, `q_{n_k}->16`, and `c_k=c_0 k^{-A} d_k^{-B}`:

\[
\lambda_{n_k}(\mu_k)\ \le\ (1+o(1))\,e^2 q_{n_k}\frac{n_k}{d_k}
\Bigl[\Bigl(B\frac54\log2\Bigr)k+A\log k+\log\frac1{c_0}+O(1)\Bigr]
\ =\ O\!\bigl(k\,2^{-k/4}\bigr)
\tag{2.5}
\]

(using `n_k/d_k = sqrt(n_0)\,2^{-k/4}(1+o(1))`). Numerically, for `n_0=2`, `A=2`, `B=8`, `c_0=1`, the exact right side of (2.4) equals `3.679e3` at `k=12`, `8.867e2` at `k=20`, `47.83` at `k=40`, `3.588e-3` at `k=100`, `2.126e-10` at `k=200`; the ratio to `k 2^{-k/4}` decreases toward the constant `16 e^2 sqrt(2) (B(5/4)log2) = 1159.2...` (values `2452.9, 1418.7, 1224.4, 1204.0, 1197.1`; see `checks.log` §0).

**Sharpened no-go target for actual Wilson (`PROVED-CONDITIONAL`).** Any proof for actual Wilson of a lower bound

\[
\lambda_{n_k}(\mu_k)\ \ge\ \omega_k \quad\text{with}\quad
\omega_k\ \Big/\!\Bigl[\frac{n_k}{d_k}\bigl(\log(1/c_k)+\log d_k\bigr)\Bigr]\to\infty
\tag{2.6}
\]

(for example `omega_k = C k 2^{-k/4}` with `C>1159.2` for `A=2,B=8`) refutes `(CD-poly-W)` at scale `d_k`. This is far weaker than a uniform BP constant `varpi_0>0`: a decaying `lambda_{n_k}` still suffices to kill the polynomial covariance lower bound. None of the audited tools proves even (2.6) for actual Wilson.

---

## 3. Theorem B1: bounded-spectrum Gaussian with uniform `lambda_n` and non-decaying covariance

**Theorem B1 (`PROVED` finite-dimensional Gaussian theorem; `COUNTEREXAMPLE` to a class-level CD no-go outside finite-range Gibbs).** Let `N>=2`, `eps>0`, `u=(1,...,1)/sqrt(N)`, `C=I_N+eps u u^T`, and `X~N(0,C)` on `R^N`. Then:

1. `mI <= C <= M I` with `m=1`, `M=1+eps` (eigenvalues: `1` with multiplicity `N-1`, `1+eps` along `u`).
2. For every cube family (any collection of coordinate subsets with equal per-site multiplicity), the Gaussian all-chaos barrier gives
   `lambda_n(X) >= 1/(1+eps)` for all `n`.
3. For all `i != j`, `Cov(X_i,X_j)=C_{ij}=eps/N` exactly, `Var(X_i)=1+eps/N`, and `Corr(X_i,X_j)=eps/(N+eps)`.
4. For the bounded local observables `f_i=sign(X_i)`, `||f_i||_infty=1`, Sheppard's identity gives
   \[
   \mathrm{Cov}(f_i,f_j)=\frac2\pi\arcsin\frac{\eps}{N+\eps}
   \ \ge\ \frac{2\eps}{\pi(N+\eps)}
   \ \ge\ \frac{2\eps}{\pi(1+\eps)N}\ >\ 0 .
   \tag{3.1}
   \]
   In particular on a 1D chain of `N` coordinates, endpoints at distance `r=N-1` have covariance `>= 2eps/(pi(1+eps)(r+1))` (polynomial in `r`); on a 4D torus of `L^4` coordinates, any two distinct sites have covariance `>= c_eps L^{-4}`.

*Proof.* Item 1 is immediate from `C=I+eps uu^T` and `||u||=1`. Item 2 is the quoted Gaussian all-chaos barrier. Item 3 is direct matrix entry `C_{ij}=eps/N` for `i!=j`, `C_{ii}=1+eps/N`. Item 4: for centered jointly Gaussian variables with correlation `rho in [-1,1]`, `E[sign X sign Y]=(2/pi)arcsin rho` (equivalently `4 P(X>0,Y>0)-1`); means vanish, so covariance equals this. Since `arcsin rho >= rho` for `0<=rho<=1` and `N+eps <= N(1+eps)`, (3.1) follows. ∎

**Why this does not contradict Thm 64.** The two-sided barrier `E_n(f)>=1/(1+eps) Var(f)` is a resampling-Poincare inequality with uniform constant; Thm 64's conclusion fails because the Gaussian density has precision matrix `C^{-1}=I - (eps/(1+eps))uu^T`, which is a dense rank-one perturbation (nonlocal), so the conditional law of a cube `V_x` given the complement depends on all exterior coordinates and the finite-speed step is false. This shows precisely that "uniform `lambda_n` lower bound" alone cannot be used to rule out covariance lower bounds, and any class-level CD no-go covering bounded-spectrum Gaussians is false.

---

## 4. Theorem B2: gauge-invariant bounded-density tilt with uniform `lambda_n` and polynomial covariance

**Theorem B2 (`PROVED` model theorem; `COUNTEREXAMPLE` to a class-level CD no-go for bounded-density measures).** Let `nu` be product Haar / product Rademacher lattice gauge measure on a finite torus (e.g. `Z2` gauge theory at `beta=0`), and let `h_A,h_B` be bounded gauge-invariant functions with `|h_A|,|h_B|<=1`, `E_nu h_A=E_nu h_B=0`, `E_nu[h_A h_B]=0`, supported on disjoint link sets `A,B`. For `0<eps<1`, put `rho=1+eps h_A h_B`, `mu=rho nu`. Then:

1. `μ << ν` with density ratio `rho in [1-eps,1+eps]` (`a=1-eps`, `b=1+eps`), `Z=E_nu rho=1`.
2. For every cube family, the bounded-density barrier gives `lambda_n(mu) >= a/b = (1-eps)/(1+eps) >0` uniformly in torus size and `n`.
3. If `O_A,O_B` are bounded gauge-invariant observables supported in `A,B` respectively with `E_nu[O_A h_A]=:c_A`, `E_nu[O_B h_B]=:c_B`, then `E_mu O_A=E_mu O_B=0` and
   \[
   \mathrm{Cov}_\mu(O_A,O_B)=\eps\,c_A c_B.
   \tag{4.1}
   \]

*Proof.* Items 1-2 are the bounded-density barrier proof: `|h_A h_B|<=1`, `E_nu[h_A h_B]=E_nu h_A E_nu h_B=0` by disjoint support so `E_nu rho=1`; `a=1-eps`, `b=1+eps`. For item 3, `E_mu O_A = E_nu[O_A]+eps E_nu[O_A h_A]E_nu[h_B]=c_A*0=0` since `O_A h_A` is supported in `A` and `h_B` in `B` are independent under product `nu`; similarly `E_mu O_B=0`. Next `E_mu[O_A O_B]=E_nu[O_A O_B]+eps E_nu[O_A h_A]E_nu[O_B h_B]=0+eps c_A c_B` (again independence and disjoint support). Hence covariance `=eps c_A c_B`. ∎

**Exact finite gauge instance (`2x2` torus, checks.log §2).** On the 2D `Z2` torus `(Z/2)^2`, there are 8 links (256 configurations), 32 gauge orbits, and opposite plaquettes `p00,p11` have disjoint 4-link supports and are independent uniform `+-1` under product Haar `nu`. Taking `h_A=p00`, `h_B=p11`, `O_A=p00`, `O_B=p11` gives `c_A=c_B=1` and `Cov_mu(p00,p11)=eps` exactly. Exact enumeration at `eps=1/3,1/2,3/4` verifies: density range `[1-eps,1+eps]`, `Z=1`, `E_mu p00=E_mu p11=0`, `E_mu[p00 p11]=eps`, `E_1^mu(p00)=4(1-eps^2)` (with `E_1^nu(p00)=4`), and the exact PSD certificate `Q_mu - ((1-eps)/(1+eps)) V_mu >= 0` on the full 31-dimensional mean-zero gauge-invariant space (32 orbit indicators minus constants). This directly certifies Theorem B2 including the all-function `lambda_1` bound in a genuinely gauge-invariant model.

**Polynomial 4D instance (checks.log §2).** On the 4D `Z2` torus of side `L`, let `q_p=prod_{e in p} x_e in {+-1}` be plaquette characters of product Rademacher links. Partition plaquettes into two halves: `A` = plaquettes with base `x_0 in {0,...,L/2-2}` (and all other coordinates), `B` = plaquettes with base `x_0 in {L/2,...,L-2}`, so link supports are disjoint and `|A|=|B|=(L/2-1)L^3=:P`. Set `h_A=P^{-1}sum_{p in A}q_p`, `h_B=P^{-1}sum_{p in B}q_p`. Characters on product `Z2` links are orthonormal: `E_nu[q_p q_{p'}]=delta_{pp'}` (even when plaquettes share links, the symmetric difference is nonempty), hence `E_nu[h_A]=E_nu[h_B]=0`, `E_nu[h_A h_B]=0`, `h_A,h_B in [-1,1]`. For `O_A=q_{p0}` (`p0 in A`) and `O_B=q_{p'}` (`p' in B`) at half-torus separation `r asymp L/2`, `c_A=c_B=1/P`, so by (4.1)

\[
|\mathrm{Cov}_\mu(q_{p_0},q_{p'})|=\frac{\eps}{P^2}
=\frac{\eps}{(L/2-1)^2 L^6}
=\frac{4\eps}{L^8}\bigl(1-2/L\bigr)^{-2}
=\Theta(r^{-8}),
\tag{4.2}
\]

while `lambda_n(mu) >= (1-eps)/(1+eps)` for every cube size `n`. Thus even in a gauge-invariant product-reference model, uniform `lambda_n >= c0` and polynomial local covariance coexist when the density is nonlocal. Again Thm 64 is not contradicted: `rho=1+eps h_A h_B` is not a plaquette-product density, so the conditional law of a cube depends on the whole exterior and finite speed fails. This exact mechanism is why the bounded-density barrier and the Gaussian barrier cannot be composed with Thm 64 outside the finite-range class.

---

## 5. Corollary C: Gaussian- / bounded-density obstruction to `(SVG-W)`

The `(SVG-W)` condition asks for bounded gauge-invariant test functions `f_k` on `Lambda_{L_k}` with

\[
\mathrm{Var}_{\mu_k}(f_k)\ge c\,\beta_k^{-2},\qquad
E_{n_k}(f_k)\le C\Bigl(\frac{n_k}{L_k}\Bigr)^\gamma\beta_k^{-2}
\quad(\gamma>0,\ C<\infty),
\tag{5.1}
\]

hence in particular `E_{n_k}(f_k)/Var_{\mu_k}(f_k) <= (C/c)(n_k/L_k)^gamma -> 0`, so `lambda_{n_k}(mu_k) <= (C/c)(n_k/L_k)^gamma -> 0`.

**Corollary C (`PROVED` for the stated method class).** Suppose a route to `(SVG-W)` factors through a comparison measure `mu_k` satisfying `lambda_{n_k}(mu_k) >= c_k(a_k/b_k)(m_k/M_k)` - in particular any bounded-density tilt `mu_k << nu_k` with ratio `[a_k,b_k]` of a centered Gaussian `nu_k` with covariance `m_k I <= C_k <= M_k I` (by the bounded-density and Gaussian barriers). Then necessarily

\[
\frac{a_k}{b_k}\,\frac{m_k}{M_k}\ \le\ \frac{C}{c}\Bigl(\frac{n_k}{L_k}\Bigr)^\gamma .
\tag{5.2}
\]

Consequences:
- If `a_k/b_k >= c_1>0` and `m_k/M_k >= c_2>0` uniformly, `(SVG-W)` is impossible (`lambda_{n_k}` bounded below while `(n_k/L_k)^gamma -> 0`). No uniformly conditioned Gaussian comparison can certify `(SVG-W)`.
- For the free 4D Maxwell scaling `m_k/M_k asymp L_k^{-2}` (and bounded ratio), `L_k^{-2} <= C'(n_k/L_k)^gamma` along `n_k/L_k = n_0 2^{-k/2}` reduces asymptotically to `2^{-3k} <= C' 2^{-gamma k/2}`, i.e. `gamma <= 6` (with equality at the critical rate up to constants). This is exact algebra in checks.log §3. It agrees with, and is independent of, the eigenvalue-certificate route.

This corollary does not use Thm 64 or finite-range structure, so it is valid for all measures in the stated comparison class; it is a no-go for the *Gaussian/bounded-density method*, not for actual Wilson `(SVG-W)`.

---

## 6. Scope table: what is valid where

| Statement | Actual Wilson (finite-range plaquette Gibbs) | General bounded-density tilt / nonlocal Gaussian |
|---|---|---|
| Uniform `lambda_n >= c0` implies `(SVG-W)` fails | yes (direct definition; corollary C also) | yes (direct definition; corollary C) |
| Uniform `lambda_n >= c0` implies exponential local covariance decay | yes (quoted Thm 64 applies) | **NO - exact counterexamples B1, B2** |
| Uniform `lambda_n >= c0` refutes `(CD-poly-W)`/`(CD-subexp-subseq-W)` | yes (Thm 64 + Corollary A) | **NO - B1/B2 have uniform `lambda_n>=c0` and polynomial/non-decaying local covariance** |
| Quantitative CD bound implies `lambda_{n_k}` upper bound (2.3)/(2.5) | yes (`PROVED-CONDITIONAL` on Thm 64) | no general version (needs finite-range dependence) |
| Actual-Wilson `(CD-poly-W)/(CD-subexp-subseq-W)/(SVG-W)` | **OPEN** | model class only |

**Scope correction.** Any class-level no-go that combines the bounded-spectrum Gaussian or bounded-density all-chaos barriers with Thm 64 to conclude that `(CD-poly-W)`/`(CD-subexp-subseq-W)` fail on those model classes is invalid as stated: Theorems B1 and B2 provide explicit exact counterexamples. The no-go is valid for the finite-range plaquette-product class (which contains actual Wilson), and there it holds in the sharpened quantitative form of Theorem A/Corollaries A1-A2. The bounded-density and Gaussian barriers control `lambda_n` (and hence `(SVG-W)` smallness), not local covariance decay.

---

## 7. Certified checks and reproducibility

`checks.py` (pure Python 3 stdlib, deterministic exact `Fraction`/integer arithmetic; writes `checks.log`, exit code 0 iff all pass) covers:

- **§0 Theorem A threshold:** UV-wing arithmetic (`n_k,L_k,d_k,kappa`), exact algebra `A=4e+kappa/e^2`, threshold values at `k=12,20,40,100,200` with ratio to `k 2^{-k/4}` tending to `~1159`, and `thresh<1` from `k>=20`.
- **§1 Gaussian B1:** exact `C*1=(1+eps)*1`, `C-I=eps uu^T`, `(I-uu^T)^2=I-uu^T`, `C_01=eps/N`, `rho=eps/(N+eps)`, Sheppard lower bound for `N=2,4,8,16` and `eps=1/2,1/3,3/4`, independent Simpson-quadrature check of Sheppard's identity (`<1e-12`), and first-chaos barrier check `E_1>=Var/(1+eps)`.
- **§2 Z2 gauge B2:** 256-state exact enumeration of the 2D `2x2` torus, 32 gauge orbits, disjoint plaquette supports, density bounds and normalization, exact covariance `eps`, `E_1^mu(p00)=4(1-eps^2)`, and exact PSD Bareiss certificate `Q_mu-((1-eps)/(1+eps))V_mu >= 0` on all 31 mean-zero gauge-invariant modes for `eps=1/3,1/2,3/4`; 4D `Z2` exact `Cov=eps/P^2` and ratio to `4eps/L^8` within factor 2 for `L=8,16,32`.
- **§3 Corollary C:** exact algebra `(n_k/L_k)^6 = n_0^6/L_k^2`, free-Maxwell `m/M=L_k^{-2} <= (n/L)^6`, and failure at `gamma=7` for `k=12,20,40`; uniform `1/2 > (n/L)^6` eventually.

Reproduce: `python3 checks.py` in the submission directory; output ends with `SUMMARY: 164 PASS / 0 FAIL` (see `checks.log`).

---

## 8. Remaining open items and exact obstruction summary

1. **Actual 4D SU(2) Wilson `(CD-poly-W)` / `(CD-subexp-subseq-W)` / `(SVG-W)` remain `OPEN`.** No covariance lower bound and no Wilson no-go is proved here. The finite-range covariance-decay theorem (Thm 64) is conditional/quoted; no fine-scale `lambda_{n_k}` lower bound of the threshold strength (2.6) is available in the audited corpus.
2. **Exact obstruction to the tempting class-level route.** The bounded-spectrum Gaussian and bounded-density barriers give uniform `lambda_n >= c0` on classes where Thm 64's covariance decay is false (B1, B2). Therefore those barriers cannot be composed with Thm 64 to rule out CD covariance lower bounds on those classes; only the finite-range plaquette-product class (actual Wilson) supports the implication, and there it yields the quantitative threshold of Theorem A rather than an unconditional verdict.
3. **Sharp surviving targets.** (i) Prove a fine-scale lower bound on `lambda_{n_k}` exceeding (2.5), e.g. `omega_k >> (n_k/d_k) log(1/c_k)`, which would refute `(CD-poly-W)`; or (ii) prove `(CD-poly-W)`/`(CD-subexp-subseq-W)` for actual Wilson by a genuine weak-coupling two-point lower bound; or (iii) prove `(SVG-W)` while quantifying the required divergence of any Gaussian- condition number/`lambda_n` collapse through (5.2).

**Explicit labels.** Theorem A and Corollaries A1-A2: `PROVED-CONDITIONAL` on quoted Theorem 64 (comparison with actual Wilson class; no actual-Wilson CD proof/no-go). Theorems B1, B2 and exact finite enumeration: `PROVED` model theorems / `COUNTEREXAMPLE` to class-level extensions outside finite-range Gibbs. Corollary C: `PROVED` method-class obstruction. Actual 4D SU(2) Wilson `(CD-poly-W)`, `(CD-subexp-subseq-W)`, `(SVG-W)`: `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
