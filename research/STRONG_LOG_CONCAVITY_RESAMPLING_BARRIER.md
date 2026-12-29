# A dimension-free resampling-Poincare barrier for uniformly strongly log-concave measures, with sharp constant ceiling

## Integrator card

- **Exact claims / labels.**
  1. **Quoted external input (`PROVED-CONDITIONAL` on this input).** For a probability measure `pi` on `R^d` with `C^2` density `exp(-U)` satisfying `lambda*I <= Hess U <= Lambda*I` with `0<lambda<=Lambda<infty` (`lambda`-strong convexity, `Lambda`-smoothness), any partition of the coordinates into blocks `B_1,...,B_M` obeys, for every `f in L^2(pi)`,
     `sum_{m=1}^M E_pi Var_pi(f(X) | X_{B_m^c}) >= (lambda/Lambda) Var_pi(f)`.
     This is Corollary 3.7 (equivalently Theorem 3.1 by linearisation) of F. Ascolani, H. Lavenant, G. Zanella, *Entropy contraction of the Gibbs sampler under log-concavity*, arXiv:2410.00858v2 (20 Jan 2026), https://arxiv.org/abs/2410.00858 (arXiv perpetual non-exclusive licence; cite-only; no text copied). We verify only that its Assumption A/B applies to our class with coordinate-wise condition number `kappa* = Lambda/lambda`.
  2. **Main theorem - all-chaos strong-log-concavity resampling barrier (`PROVED-CONDITIONAL` on claim 1; elementary partition averaging).** Let `mu` be a probability measure on `R^{Lambda_L}` (`Lambda_L = (Z/LZ)^4`, `L>=1`) with `C^2` density `exp(-V)` (relative to Lebesgue) and global Hessian bounds `lambda I <= Hess V(x) <= Lambda I` for all `x`, `0<lambda<=Lambda<infty`. Then for every cube side `1<=n<=L` and every real `f in L^2(mu)` (all chaos, nonlinear, oscillatory, block/fibre functions),
     `E_n(f) >= (lambda/(16 Lambda)) Var_mu(f)`.
     Moreover, if `n | L` the sharpened bound
     `E_n(f) >= (lambda/Lambda) Var_mu(f)`
     holds. In particular `lambda_n(mu) >= lambda/(16 Lambda) > 0` with a constant independent of dimension `L`, cube side `n`, and the measure's non-Gaussianity. This is a barrier beyond bounded-density ratio: strong log-concavity does not imply a two-sided bounded density ratio to a product/Gaussian reference.
  3. **Sharp constant ceiling (`PROVED`, exact rational algebra).** The constant `lambda/Lambda` cannot be improved as a dimension-uniform constant even inside the quadratic/Gaussian subclass: for `C = I_N + (epsilon/N) 1 1^T` (`epsilon>0`, precision `H=C^{-1}` with eigenvalues `1/(1+epsilon)=lambda` and `1=Lambda`) and singleton cubes, the linear statistic `X_u = N^{-1/2} sum_i X_i` satisfies exactly
     `E_1(X_u)/Var(X_u) = 1/(1+epsilon-epsilon/N) -> 1/(1+epsilon) = lambda/Lambda` as `N->infty`.
     Thus for `n|L` (in particular `n=1` and the UV-wing sides `n_k | L_k` at `n_0=2`, even `k>=12`) `lambda/Lambda` is the exact dimension-uniform constant.
  4. **Class boundary / consistency (`PROVED` exact local curvature computation).** The smooth full-support hidden-mode family `X=Y+Z` (`Y` uniform on the even-parity four-point set `E_3`, `Z~N(0,epsilon^2 I_3)`) is **not** log-concave: at `x=0`, `Hess log p_epsilon(0) = (epsilon^{-4}-epsilon^{-2}) I_3`, which is positive definite for `0<epsilon<1`; hence `Hess(-log p_epsilon)` has a negative eigenvalue and the measure fails every `lambda>0` strong-convexity hypothesis. Its exact ratio `E_1/Var <= (3 epsilon^2+epsilon^4)/(1+epsilon^2) -> 0` is therefore outside the new barrier class and does not contradict it.
  5. **Class-level covariance-target consequence (`PROVED-CONDITIONAL` on claim 2 plus the quoted covariance estimate of the prior uniform-Poincare no-go).** Along the UV-wing sequence, if `lambda_k/Lambda_k >= varpi_0 > 0` uniformly, then `lambda_{n_k}(mu_k) >= varpi_0/16` (and `>= varpi_0` when `n_k | L_k`), so the uniformly strongly log-concave class is a uniform-Poincare class and cannot satisfy the covariance-decay targets `(CD-poly-W)/(CD-subexp-subseq-W)/(SVG-W)` under the same quoted covariance estimate. This is a class-level obstruction, not an actual-Wilson statement.
  6. **Actual 4D SU(2) Wilson `(GC*_1)`, `(CD-poly-W)`, `(CD-subexp-subseq-W)`, `(SVG-W)` remains `OPEN`.** Strong log-concavity is a Euclidean density hypothesis; actual finite-volume Wilson on compact `SU(2)` links is not a globally `lambda`-strongly log-concave Euclidean Gibbs density with uniform `lambda,Lambda`, and no toy/model result here is promoted to Wilson.
- **Scope.** Class-level barrier theorem for Euclidean densities with uniform global Hessian bounds; the external Gibbs entropy-contraction theorem is a quoted input; finite arithmetic certificates; no actual-Wilson proof or counterexample.
- **Constants.** `lambda/Lambda`; `lambda/(16 Lambda)` for general `n`; partition factor `q^4 n^4/L^4 <= 16` with `q=ceil(L/n)`; sharpness ratio `1/(1+epsilon-epsilon/N)` and at `epsilon=1`: `4/7, 16/31, 64/127, 256/511` (`N=4,16,64,256`); non-Gaussian test potential `V=lambda/2(x^2+y^2)+gamma(1-cos(x-y))`, `a=3, gamma=1/2` gives `lambda=2, Lambda=4`; boundary curvature `(epsilon^{-4}-epsilon^{-2})`.
- **Files.** `CLAIM.md`, `REPORT.md`, `checks.py`, `checks.log`. Reproduce: `python3 checks.py` (pure Python 3 stdlib, deterministic, no file reads; expected exit 0, `TOTAL PASS=127 FAIL=0`). (`explore.py` is exploratory scratch, not part of the certificate.)
- **One-line public summary.** A quoted dimension-free entropy-contraction theorem for the random-scan Gibbs sampler plus an exact torus-cube partition average proves that uniformly strongly log-concave measures obey a dimension-free all-chaos resampling-Poincare barrier `lambda_n >= lambda/Lambda` when `n|L` (and `>= lambda/(16 Lambda)` in general), with `lambda/Lambda` sharp even for Gaussians and with the known smooth hidden-mode counterexamples sharply located outside the class.
- **Opening exploited -> result -> ledger change.** Opening: the previous-wave scout's surviving hypothesis "uniform strong log-concavity / curvature dichotomy beyond bounded density" (Attack 3) and the dossier open item "non-Gaussian barrier beyond bounded density ratio (log-concavity/curvature with quantified constants)". Result: quoted Gibbs entropy contraction gives a block-partition conditional-variance inequality; averaging exact partitions of the 4D torus converts it to a dimension-free cube resampling barrier with sharp constant ceiling and explicit non-log-concave boundary check. Ledger change: `C16-L3` moves from "strong-log-concavity barrier open" to a proved-conditional class barrier with sharp `lambda/Lambda` ceiling and exact scope separation; actual-Wilson part remains `OPEN`.

---

## 1. Setting and notation

For a probability measure `mu` on `R^{Lambda_L}` (or a finite product coordinate family), cube side `1<=n<=L`, and anchor `x in Lambda_L`, let `V_x` be the cyclic cube `x+{0,...,n-1}^4` and define
\[
E_n^\mu(f) := \frac1{n^4}\sum_{x\in\Lambda_L}\mathbb E_\mu\!\left[\operatorname{Var}_\mu(f(X)\mid X_{V_x^c})\right],
\qquad
\lambda_n(\mu):=\inf_{f\ \text{nonconstant},\,f\in L^2(\mu)}
\frac{E_n^\mu(f)}{\operatorname{Var}_\mu(f)}.
\]
This is the normalisation of the prior bounded-spectrum Gaussian and bounded-density barriers (`E_n` is the Dirichlet form of the cube heat-bath sampler with each site occurring in `n^4` anchored cubes). For `n=1`, `E_1(f)=sum_{i in Lambda_L} E Var(f|X_{-i})`.

A `C^2` density `exp(-V)` is called uniformly strongly log-concave with constants `0<lambda<=Lambda<infty` if
\[
\lambda I \preceq \nabla^2 V(x) \preceq \Lambda I \qquad \text{for all }x\in\mathbb R^{\Lambda_L}.
\]
The condition is global in `x` and in all coordinates; it is the Euclidean class left open after covariance/smoothness/full-support/conditional-density counterexamples.

## 2. Quoted Gibbs entropy-contraction theorem and its specialisation

**Quoted theorem (Ascolani-Lavenant-Zanella, arXiv:2410.00858v2, Theorem 3.1 / Corollary 3.7).** Let `pi(dx)=exp(-U(x))dx` on `R^d` satisfy the `lambda`-strong convexity and `L`-smoothness assumptions of that paper (Hessian `lambda I <= Hess U <= L I`), and let the coordinates be grouped into arbitrary blocks `B_1,...,B_M`. Then for every `f in L^2(pi)`,
\[
\sum_{m=1}^M \mathbb E_\pi\!\left[\operatorname{Var}_\pi(f(X)\mid X_{B_m^c})\right]
\ge \frac1{\kappa^*}\,\operatorname{Var}_\pi(f),
\qquad \kappa^* \le \frac{L}{\lambda},
\]
where `kappa*` is the coordinate-wise condition number of the paper's Assumption B. (The paper states the spectral-gap form as Corollary 3.7 and obtains it by linearising Theorem 3.1; the left side is exactly the Dirichlet form of the random-scan block heat-bath kernel.)

**Specialisation to arbitrary block partitions (`PROVED` direct from quoted theorem).** Set `U_0=U`, `U_m=0` for an arbitrary partition into blocks `B_m`, and `L_m=Lambda` for every block. Because `lambda I <= Hess V <= Lambda I`:
- each block map `x_{B_m} -> grad_{B_m} U` is `Lambda`-Lipschitz (diagonal Hessian block is `<= Lambda I`);
- `D = Lambda I_d`, so `lambda*`-convexity with respect to `||x||_L^2 = Lambda ||x||^2` holds with `lambda* = lambda/Lambda` (since `Hess U >= lambda I = (lambda/Lambda) Lambda I`).

Hence `kappa* = Lambda/lambda` (equal to `kappa`), and the quoted theorem gives
\[
\sum_{m=1}^M \mathbb E_\mu\!\left[\operatorname{Var}_\mu(f(X)\mid X_{B_m^c})\right]
\ge \frac{\lambda}{\Lambda}\,\operatorname{Var}_\mu(f)
\tag{2.1}
\]
for every partition `{B_m}` of the coordinate set and every `f in L^2(mu)`. Notice that no bounded density ratio to a product/Gaussian reference and no spectral/covariance bound alone is used: only global strong convexity and smoothness.

## 3. Main theorem: torus cube averaging

**Theorem 3.1 (`PROVED-CONDITIONAL` on the quoted theorem).** Under the hypotheses above, for every `1<=n<=L` and every `f in L^2(mu)`,
\[
E_n^\mu(f)\ \ge\ \frac{\lambda}{16\Lambda}\,\operatorname{Var}_\mu(f).
\tag{3.1}
\]
If additionally `n | L`, then
\[
E_n^\mu(f)\ \ge\ \frac{\lambda}{\Lambda}\,\operatorname{Var}_\mu(f).
\tag{3.2}
\]
In particular `lambda_n(mu) >= lambda/(16 Lambda)` for every cube side, independent of `L`, `n` and all non-Gaussianity of `mu`.

### 3.1 Proof of the divisible case `n|L`

For each shift `s in {0,...,n-1}^4`, let `P_s` be the partition of `Lambda_L` into the `M=(L/n)^4` cubes
\[
B_{s,z} = s+nz+\{0,\ldots,n-1\}^4, \qquad z\in(\mathbb Z/(L/n)\mathbb Z)^4.
\]
Each `B_{s,z}` is an anchored cube `V_x`. Apply (2.1) to `P_s` and sum over all `n^4` shifts `s`. As `s` ranges over `{0,...,n-1}^4` and `z` ranges over `(Z/(L/n)Z)^4`, the anchors `x=s+nz` cover each element of `Lambda_L` exactly once (Chinese remainder / division by `n` when `n|L`). Therefore
\[
n^4\frac{\lambda}{\Lambda}\operatorname{Var}_\mu(f)
\le \sum_{s}\sum_{z} \mathbb E_\mu\!\left[\operatorname{Var}_\mu(f\mid X_{B_{s,z}^c})\right]
= \sum_{x\in\Lambda_L}\mathbb E_\mu\!\left[\operatorname{Var}_\mu(f\mid X_{V_x^c})\right]
= n^4 E_n^\mu(f),
\]
which proves (3.2).

### 3.2 Proof of the general case

Put `q := ceil(L/n)`. Partition the cyclic coordinate cycle `Z_L` into `q` consecutive cyclic intervals of lengths `n,...,n,r`, where `r=L-(q-1)n` satisfies `1<=r<=n` (all lengths `<=n`). Translating this 1D partition by `s_j in Z_L` in each coordinate gives a partition `P_s` of `Lambda_L` into `M=q^4` rectangular boxes `B`, each with all four side lengths `<=n`.

Each such box `B` is contained in some anchored `n`-cube `V_{x(B,s)}`: extend each coordinate interval to the right to length `n` (possible since `n<=L`). The extension is translation-equivariant: `x(B,s)=s+c_j` depends only on the base block index `j` and `s`. Because `B subset V_{x(B,s)}`, we have `sigma(X_{B^c}) supset sigma(X_{V_{x(B,s)}^c})`, hence
\[
\mathbb E_\mu\!\left[\operatorname{Var}_\mu(f\mid X_{B^c})\right]
\le \mathbb E_\mu\!\left[\operatorname{Var}_\mu(f\mid X_{V_{x(B,s)}^c})\right].
\]
Apply (2.1) to `P_s` and average over all `L^4` shifts `s in Z_L^4`:
\[
\frac{\lambda}{\Lambda}\operatorname{Var}_\mu(f)
\le \frac1{L^4}\sum_{s\in\Lambda_L}\sum_{B\in P_s}\mathbb E_\mu\!\left[\operatorname{Var}_\mu(f\mid X_{V_{x(B,s)}^c})\right].
\]
By translation equivariance, each anchor `x in Lambda_L` occurs exactly `q^4=M` times in the multiset `{x(B,s) : s, B}`: for each of the `q^4` base blocks `B` there is exactly one shift `s` giving anchor `x`. Hence the right side equals
\[
\frac{q^4}{L^4}\sum_{x\in\Lambda_L}\mathbb E_\mu\!\left[\operatorname{Var}_\mu(f\mid X_{V_x^c})\right]
= \frac{q^4 n^4}{L^4}\,E_n^\mu(f).
\]
Therefore
\[
E_n^\mu(f)\ \ge\ \frac{\lambda}{\Lambda}\frac{L^4}{q^4 n^4}\,\operatorname{Var}_\mu(f).
\tag{3.3}
\]
Finally `q=ceil(L/n) < L/n+1 <= 2L/n` (since `L/n>=1`), so `q n/L < 2` and `L^4/(q^4 n^4) > 1/16`; (3.1) follows (indeed the strict inequality before rounding gives the stated non-strict bound). This proves Theorem 3.1. `q.e.d.`

## 4. Sharp constant ceiling `lambda/Lambda`

The factor `1/16` in Theorem 3.1 is a tiling artefact, while the constant `lambda/Lambda` in the divisible case is optimal and cannot be improved by any dimension-uniform statement in the strong-log-concavity class, even for Gaussian quadratic potentials.

**Theorem 4.1 (`PROVED`, exact algebra).** Fix `epsilon>0`. On `R^N` with `N>=2` coordinates, let `C = I_N + (epsilon/N) 1 1^T` (so `u=1/sqrt(N)`, `C=I_N+epsilon u u^T`), and let `X~N(0,C)`. The precision matrix is
\[
H:=C^{-1}=I_N-\frac{\epsilon}{(1+\epsilon)N}11^T,
\]
whose eigenvalues are `1/(1+epsilon)` on `span(1)` and `1` on `1^\perp`. Thus `V(x)=\frac12 x^T H x` satisfies `lambda I <= Hess V <= Lambda I` with `lambda=1/(1+epsilon)` and `Lambda=1`, and `lambda/Lambda=1/(1+epsilon)`.

For singleton cubes (`n=1`) and the linear statistic `f(X)=X_u=sum_i u_i X_i`, `Var(f)=u^T C u=1+epsilon`, and each coordinate conditional variance is `K_i=(H_{ii})^{-1}=1/(1+epsilon-epsilon/N)`. Hence `E_1(f)=sum_i u_i^2 K_i=K_i` and
\[
\frac{E_1(f)}{\operatorname{Var}(f)}
=\frac{1}{1+\epsilon-\epsilon/N}
=\frac{\lambda}{\Lambda}+\frac{\epsilon/N}{(1+\epsilon)(1+\epsilon-\epsilon/N)}
\longrightarrow \frac{\lambda}{\Lambda}\qquad (N\to\infty).
\tag{4.1}
\]
At `epsilon=1` the exact ratios for `N=4,16,64,256` are `4/7, 16/31, 64/127, 256/511`, with exact excess `1/[2(2N-1)]` over `1/2`. Therefore any dimension-uniform bound `E_1(f) >= C(lambda,Lambda) Var(f)` valid for all Gaussian (hence all strongly log-concave) measures would require `C(lambda,Lambda) <= lambda/Lambda`; in particular `lambda/Lambda` is sharp when `n|L` (including `n=1` on any torus and the UV-wing sides `n_k | L_k` for `n_0=2`, even `k>=12`, where `L_k/n_k=2^{k/2-1}` is an integer). Whether `lambda/Lambda` holds for every cube side with `n not | L` is left `OPEN`; Theorem 3.1 gives the explicit dimension-free constant `lambda/(16 Lambda)` there.

## 5. The smooth hidden-mode counterexamples are outside the new class

The existing smooth isotropic hidden-mode construction (`X=Y+Z`, `Y` uniform on `E_3={y in {+1,-1}^3: y_1y_2y_3=1}`, `Z~N(0,epsilon^2 I_3)`) has full-support `C^infty` density
\[
p_\epsilon(x)=\frac1{4(2\pi\epsilon^2)^{3/2}}\sum_{y\in E_3}e^{-|x-y|^2/(2\epsilon^2)}.
\]
At `x=0`, symmetry gives posterior mean `E[Y|0]=0` and posterior covariance `E[YY^T]=I_3`. Since `grad log p_epsilon(x)=(1/epsilon^2)(E[Y|x]-x)`, differentiating gives
\[
\nabla^2\log p_\epsilon(0)=\frac{1}{\epsilon^4}\operatorname{Cov}(Y|0)-\frac{1}{\epsilon^2}I_3
=\left(\frac{1}{\epsilon^4}-\frac{1}{\epsilon^2}\right)I_3.
\tag{5.1}
\]
For every `0<epsilon<1` this is positive definite (`1/epsilon^4-1/epsilon^2>0`), so `Hess(-log p_epsilon)` has a negative eigenvalue at `0`: the measure is not log-concave, hence not strongly log-concave for any `lambda>0`. It therefore cannot contradict Theorem 3.1. Its inherited bound `E_1/Var <= (3 epsilon^2+epsilon^4)/(1+epsilon^2) -> 0` (exact values `13/20, 301/10100, 30001/100010000` at `epsilon=1/2,1/10,1/100`) remains a sharp counterexample to covariance/smoothness/full-support/fixed-order-independence barriers only, and it pinpoints the exact curvature escape: negative curvature/no uniform `lambda>0`. Likewise one-site conditional-density counterexamples have exponentially growing joint density ratio and no uniform global Hessian bounds; they too are outside the theorem's class.

## 6. Reproducible exact checks

`checks.py` (pure Python 3 stdlib, deterministic, no file reads) `->` `checks.log`: **127 PASS / 0 FAIL**, exit 0.

| Section | What is certified exactly | Result |
|---|---|---|
| S1 | Non-quadratic coupled potential `V=(3/2)(x^2+y^2)+(1/2)(1-cos(x-y))`: exact Hessian eigenvalues `a, a+2 gamma cos` at `cos=+-1`, rational PSD certificates for `2 I <= Hess V <= 4 I`, nonzero mixed derivative, barrier constant `lambda/Lambda=1/2` | PASS |
| S2 | Gaussian sharpness family `C=I_N+(epsilon/N)11^T`: exact Fraction `H C=I_N`, eigen-vector identities for `N=2,4`, exact excess formula, ratio table at `epsilon=1` (`4/7,16/31,64/127,256/511`), strict ceiling control `C0=1/2+1/1000` beaten at `N=4096` | PASS |
| S3 | Exact 4D cube tiling enumeration for all `L=2,3,4`, `1<=n<=L` and selected `L=5` rows: every block contained in its extended `n`-cube, every anchor hit exactly `q^4` times, factor `q^4 n^4/L^4 <= 16` (equal 1 iff `n|L`), exact weighted-sum identity, `q n/L<2`, UV-wing divisibility `n_k|L_k` for `k=12,14,20,40,100` at `n_0=2`; corruption controls reject `1/32` and confirm worst tiling factor `>1/16` | PASS |
| S4 | Exact boundary curvature `Hess log p_epsilon(0)=(epsilon^{-4}-epsilon^{-2})I>0` at `epsilon=1/2,1/10,3/4`, so not log-concave; inherited hidden-mode ratios `13/20, 301/10100, 30001/100010000` exact and decreasing | PASS |
| S5 | Constant and scope consistency (`lambda=2,Lambda=4,ratio=1/2`; general constant `>=1/16` factor) | PASS |

Negative/corruption controls include: the `1/32` tiling constant is refuted by exact `L=5,n=4` enumeration (`4096/625 > 1/32`), the `0.501` dimension-uniform ceiling is beaten by the exact Gaussian ratio at `N=4096`, and the hidden-mode mixture is verified to have strictly positive `Hess log p(0)`, so it cannot be presented as a strongly log-concave counterexample.

## 7. Consequences, scope, and remaining open items

1. **Barrier beyond bounded density (`PROVED-CONDITIONAL` on quoted external theorem).** Uniform strong log-concavity with `lambda/Lambda>=c_0>0` implies a uniform all-chaos resampling-Poincare lower bound `lambda_n >= c_0/16` (or `>=c_0` when `n|L`), uniformly in dimension and all cube sizes / all observables. This covers non-Gaussian measures whose density ratio to any product or Gaussian reference is unbounded; it is the log-concavity/curvature barrier requested as the surviving non-Gaussian route in the previous-wave dossier.
2. **Class-level covariance-target obstruction (`PROVED-CONDITIONAL`).** Composed with the prior uniform-Poincare class no-go (quoted covariance estimate), any UV-wing sequence with `lambda_k/Lambda_k >= 16 varpi_0` (or `>=varpi_0` with `n_k|L_k`) cannot satisfy `(CD-subexp-subseq-W)/(CD-poly-W)` or `(SVG-W)`. This is a statement about the Euclidean strongly log-concave model class, not actual lattice gauge Wilson.
3. **Actual 4D SU(2) Wilson scope.** The theorem does not apply to actual Wilson: its variables live on compact `SU(2)` links with a non-convex periodic action and gauge orbits; it is not a globally strongly log-convex Euclidean density with uniform `lambda,Lambda`. No Wilson witness or Wilson barrier is claimed; actual `(GC*_1)/(CD-poly-W)/(CD-subexp-subseq-W)/(SVG-W)` remain `OPEN`.
4. **Remaining open items.** (i) Actual 4D SU(2) Wilson UV-wing targets remain `OPEN`; (ii) the exact optimal constant for cube sides `n not | L` (whether `lambda/Lambda` replaces our `lambda/16 Lambda`) is `OPEN`; (iii) strong log-concavity with non-uniform or dimension-degenerate curvature constants is not covered (the explicit smooth hidden-mode counterexamples lie precisely there); (iv) only log-concavity without uniform strong convexity/smoothness is `OPEN`; (v) transfer to non-Euclidean/lattice gauge structure is `OPEN`.

**Explicit labels.** Quoted Gibbs entropy-contraction theorem: external `CLAIMED` input, used as `PROVED-CONDITIONAL`. Block-partition inequality (2.1), torus cube average Theorem 3.1 ((3.1),(3.2)), and class-level consequences: `PROVED-CONDITIONAL` on that quoted theorem (partition/combinatorial steps elementary). Gaussian sharpness ceiling Theorem 4.1 and all exact rational/interval/enumeration checks: `PROVED`. Smooth hidden-mode family as counterexample to covariance/smoothness/full-support barriers: `COUNTEREXAMPLE` (abstract Euclidean model; outside the strongly log-concave class). Actual 4D SU(2) Wilson `(GC*_1)`, `(CD-poly-W)`, `(CD-subexp-subseq-W)`, `(SVG-W)`, mass gap, existence: `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
