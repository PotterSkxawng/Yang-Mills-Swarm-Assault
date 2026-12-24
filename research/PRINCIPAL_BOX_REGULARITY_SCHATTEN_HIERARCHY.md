# Principal-box route `(ALIM-mod-C)+(SCH_p)`: sharp regularity-Schatten hierarchy, finite-order barrier families, and minimal missing lemma

## Integrator card

- **Exact claims / labels:**
  1. **Uniform `C^m` Sylvester-Schatten theorem (`PROVED`, abstract kernel analysis).** On a compact smooth `D`-dimensional torus `X`, if transfer kernels `K_K in C^m(X x X)` satisfy `sup_K ||K_K||_{C^m(X x X)} <= C_m < infinity` for some integer `m >= 1`, then the associated integral operators obey `sup_K ||T_K||_{S_p}^p <= C(D,m,p,X) C_m^p < infinity` for every `p > D/m`. Consequently **uniform `C^infinity` bounds `(F3')`** (`sup_K ||K_K||_{C^m} <= C_m < infinity` for every `m >= 1`) imply `(SCH_p)` for every `p > 0` with an explicit `C_p` (Theorem R, Corollary R1).
  2. **Fixed-tube analyticity is sufficient but not necessary (`PROVED`).** Fixed-tube holomorphy `(F3)` implies `(F3')` by Cauchy estimates, giving `(F3) => (F3') => (SCH_p)`; an explicit positive-definite non-analytic `C^infinity` convolution kernel on the circle satisfies `(F3')` and `(SCH_p)` for all `p > 0` but admits no fixed complex tube (`Proposition R2`).
  3. **Sharp finite-order barrier for every `m >= 1` (`PROVED` / `COUNTEREXAMPLE`, 2D U(1) gauge-action class).** For each integer `m >= 1`, explicit positive even real-analytic one-plaquette actions `f_t = f_inf + 2 a_t sum_{j=1}^{M_t} cos(j theta)` (`q = 1/2`, `a_t = 2^{-(m+1)t}`, `M_t = 2^{t-2}`) have a uniform `C^m` bound, converge in `C^q` for every `q < m` to an analytic limit, yet have the exact Schatten threshold `t_U = 1/(m+1)`: `sup_t ||R_t||_p < infinity` iff `p >= 1/(m+1)`, with exact rational one-sided bounds (Theorem B). Thus no finite regularity order `m` can replace all-order bounds or `(F2)`; the prior `t_U = 1/4` example is the member `m = 3`.
  4. **Cross-thread synthesis on the repaired coarse operator (`PROVED-CONDITIONAL` / `PROVED` reductions).** Using the fibre/OS blocked transfer operator (valid only after the coarse-operator erratum in `d >= 2`), the exact identity `||R^{fib}_{K,e}||_p^p = delta_{e,0} + L_{e,N_K}^{(s)}(p/N_0)` and `(SCH_p)^{fib} <=> (U)_ray` survive. The corrected route has the strict hierarchy
     \[
     (F3)^{fib}\Rightarrow (F3')^{fib}\Rightarrow (SCH_p)^{fib}\iff (U)_{\rm ray},\qquad
     (F0)^{fib}+(U)_{\rm ray}+(F4)\Rightarrow \text{ray }((CTL)_s+(P)),
     \]
     where `(F0)^{fib}` is uniform convergence of the shifted fibre/OS kernels (pointwise ordered fibre eigenvalue convergence); `(ALIM-mod-C)` on coarse actions alone is not known to imply it. Sparse-time determination gives: `(U)_ray` plus convergence at every time in any unbounded set (or set with positive accumulation point) gives full ray `(CTL)_s` (Theorem S).
  5. **Minimal missing lemma / actual-Wilson verdict (`OPEN`).** For actual 4D SU(2) Wilson exact coarse actions, `(F1)=(ALIM-mod-C)`, fibre-kernel convergence `(F0)^{fib}`, the tail input `(F2)=(U)_ray` (equivalently `(SCH_p)` for the fibre/OS operator), the sufficient regularity inputs `(F3)^{fib}`, `(F3')^{fib}`, injectivity `(F4)` for `(P)`, and cross-ray/full-sequence uniformity remain **OPEN**. The minimal tail-side missing lemma is still `(F2)` itself; the analytic/regularity side is not reducible to any finite derivative order (Theorem B).
- **Scope:** abstract kernel/Schatten analysis on compact tori, exact `C^infinity`/analytic examples on the circle, and explicit 2D U(1) gauge-action-class counterexamples. **No actual 4D SU(2) Wilson `(CTL)_s`, `(P)`, `(FV-LIM)`, `(RG-LIM)`, `(B_tun)` or Smith `E` theorem or counterexample is claimed; all remain `OPEN`.**
- **Constants:** `c = 1/8192 = 2^{-13}`; `delta = e^c - 1 = 1.220777633837710765...e-4`; `a* = log(1/delta) = 9.010852311502157...`; `2/137 > c`; `C_* D_* = 3416/3425 < 1`; pinning `(32/63)^8/64 < c`; regularity thresholds `D/m` and barrier thresholds `t_U = 1/(m+1)` (`m = 1,2,3,4,5` checked; `m = 3` gives `1/4`); inherited fibre/OS identity constants unchanged; exact Z2 dimensions `131072` vs `8` (4D) and `32` vs `4` (2+1D) independently rechecked.
- **Files:** `REPORT.md`, `checks.py`, `checks.log` (pure Python 3 standard library, deterministic, no file reads; **82 PASS / 0 FAIL**).
- **One-line public summary:** Uniform `C^m` kernel bounds on a `D`-dimensional torus imply Schatten-`p` bounds for all `p > D/m` (so uniform `C^infinity` replaces fixed-tube analyticity), sharp finite-order gauge-action families have exact threshold `1/(m+1)`, and the corrected coarse-operator route keeps the same minimal missing tail lemma `(U)_ray` for actual Wilson.
- **Opening exploited:** the route report's exact Schatten-tightness equivalence and analytic-kernel lemma; the adversarial audit's fibre/OS coarse-operator erratum and normalization repairs; the dense/sparse time-set determination theorem; the sharp 2D Poisson-character construction and exact rational witness style; the floor-compatibility/principal-ray framework.
- **Ledger item moved:** **C02-L4** - analytic/Schatten bounds on the fixed coarse torus sharpened from a fixed complex tube `(F3)` to a strict regularity hierarchy with exact threshold `p > D/m` (`D`-torus) and uniform `C^infinity` sufficiency; sharp finite-order barrier family for every `m >= 1` proves no finite derivative order can substitute; the repaired route on the fibre/OS operator and sparse-time synthesis are stated; minimal missing actual-Wilson inputs remain `(F1)`, `(F0)^{fib}`, `(F2)`, `(F3)^{fib}`/`(F3')^{fib}`, `(F4)`, cross-ray uniformity, all `OPEN`.

---

## 0. Verdict at a glance

1. **Regularity hierarchy (`PROVED`, Theorem R).** For kernels on a compact `D`-dimensional torus, `C^m` bounds with `m >= 1` give uniform Schatten-`p` bounds for `p > D/m`; hence uniform `C^infinity` bounds (all `m`) give `(SCH_p)` for every `p > 0`. This is strictly weaker than a fixed complex analytic tube `(F3)`: by Cauchy estimates `(F3) => (F3')`, and a positive `C^infinity` convolution kernel with Fourier coefficients `e^{-sqrt(n)}` has all moments finite and all-p Schatten sum finite but zero analyticity radius (Proposition R2).
2. **Sharp finite-order barriers (`PROVED`/`COUNTEREXAMPLE`, Theorem B).** For every `m >= 1`, an explicit positive real-analytic 2D U(1) one-plaquette family with a uniform `C^m` bound and `C^q` convergence for every `q < m` has Schatten threshold exactly `t_U = 1/(m+1)`: `(SCH_p)` fails for every `p < 1/(m+1)` with exact rational lower bounds and holds for every `p >= 1/(m+1)` with exact rational upper bounds. Thus no fixed finite regularity order suffices for all-`p` Schatten bounds; the previously reported `t_U = 1/4` is the `m = 3` member.
3. **Corrected route (`PROVED-CONDITIONAL`).** On the fibre/OS coarse operator, `(SCH_p)^{fib} <=> (U)_ray` remains exact; the sufficient regularity input is `(F3')^{fib}` (uniform `C^m` kernel bounds for all `m`) or `(F3)^{fib}` (fixed tube), and `(F0)^{fib}+(U)_ray+(F4)` gives ray `(CTL)_s+(P)`, where `(F0)^{fib}` is uniform convergence of the shifted fibre/OS kernels. Combining with sparse-time determination: `(U)_ray` plus convergence on any unbounded/positive-accumulation time set gives ray `(CTL)_s` (no dense set needed). In particular the route's time-set caveat is weakened.
4. **Actual-Wilson minimal missing lemma (`OPEN`).** For actual 4D SU(2) Wilson coarse actions, `(F1)=(ALIM-mod-C)`, `(F2)=(U)_ray` (equivalently `(SCH_p)` on the fibre/OS operator), `(F3)^{fib}`/`(F3')^{fib}`, `(F4)` injectivity for `(P)`, and cross-ray uniformity are all `OPEN`. The minimal tail-side missing lemma remains `(F2)` itself; the regularity side cannot be closed by any finite derivative order.

---

## 1. Setting and inherited repaired state

Fix a coarse block ray `N_K = L^K N_0` with `N_0 s in Z` (so `T_{L^K N_0} = L^K T_{N_0}` for all `K >= 1`; for irrational `s` no positive `N_0` works, and for rational `s = p/q` in lowest terms exactly `q | N_0`). The exact Wilson dictionary defines `L_{e,N}^{(s)}(t) = sum_{j >= j_e} e^{-t E_{e,j}^{(N,s)}}`, `(U)_ray : forall t > 0 sup_K L_{e,N_K}^{(s)}(t) < infinity`, and `(CTL)_s`, `(P)` as in the campaign state map.

The route report's Theorem 1 identity and the coarse spatial-link reading require a repair. The adversarial audit and the coarse-operator counterexample report establish (`COUNTEREXAMPLE`/`ERRATUM` in `d >= 2`): the literal transfer operator `T_{A_K}` on the coarse spatial-link Hilbert space `X = G^{3(2T_0)^3}` does not carry the pushed-forward spectrum. Exact witnesses: 4D Z2 `L = 2, S = 1` has fine gauge-invariant dimension `2^{24-7} = 131072` and coarse dimension `2^3 = 8`; the exact rational 2+1D Z2 testbed has blocked trace recurrence order `11` versus coarse dimension `4`. The correct object is the **fibre/OS transfer operator** `T^{fib}_{A_K}` on the enlarged boundary-memory Hilbert space `H^{fib}`, with sector operator `R^{fib}_{K,e} = Pi_e T^{fib}_{A_K} Pi_e / lambda_1(A_K)`, or equivalently the coarse traces defined from twisted torus partition functions. On that object (`PROVED-CONDITIONAL` on the standard fibre/OS construction, exact given the operator),
\[
r^{{\rm coarse},{\rm fib}}_{K,e,j} = (r^{{\rm fine}}_{N_K,e,j})^{L^K} = e^{-E_{e,j}^{(N_K,s)}/N_0},
\qquad
\|R^{fib}_{K,e}\|_p^p = \delta_{e,0} + L_{e,N_K}^{(s)}(p/N_0),
\tag{1.1}
\]
and
\[
(SCH_p)^{fib}\ \bigl[\forall p>0\ \sup_K\|R^{fib}_{K,e}\|_p<\infty\bigr]
\iff (U)_{\rm ray}.
\tag{1.2}
\]
Also inherited (`PROVED` repairs): the Schatten-tail lemma S gives, for `0 <= r_{K,j} <= 1` nonincreasing, `r_{K,j} -> r_{infty,j}` pointwise and `sup_K sum_j r_{K,j}^p <= C_p`, the uniform tail bound `sum_{j>J} r_{K,j}^t <= C_p (C_p/J)^{(t-p)/p}` for `t > p`; and pointwise convergence plus Lemma S gives trace convergence at all `t > 0`. Shifted actions `A_K - c_K` (or normalized kernels) must be used; the unshifted kernel bound and spurious `e^{|c_K|}` are repaired by working with `K_{A_K-c_K} = int exp(-(A_K-c_K)) dV` and `|e^{-(A_K-c_K)} - e^{-A_infty}| <= e^{\|A_infty\|_\infty+\epsilon_K}\epsilon_K`.

**Scope warning.** For the fibre/OS operator the kernels live on `H^{fib} x H^{fib}` with its own boundary-memory dimension `D^{fib}`, not on the coarse spatial-link space `X` with `D = 9(2T_0)^3`. The fixed-`X` single-slab kernel formula in the route report is not the fibre kernel; all statements below are abstract kernel theorems on a fixed compact manifold and are applied to the fibre/OS kernel only under hypotheses explicitly imposed on that kernel.

**Independent corroboration of the operator erratum (inherited, not claimed as new).** `checks.py` S1 independently recomputes by exact GF(2) Gaussian elimination: 4D fine `2^3` has `24` links, gauge-generator rank `7`, dimension `2^{17} = 131072`; coarse `1^3` has `3` links, rank `0`, dimension `8`; 2+1D fine `2^2` has `8` links, rank `3`, dimension `32`; coarse `1^2` has `2` links, rank `0`, dimension `4`. Ratio `131072/8 = 16384 = 2^{14}`. At `p -> 0`, `sum_j s_j^p -> rank` for positive compact operators; the fine transfer operator is positive definite (`exp(-aH)`) on the full `131072`-dimensional space, so the right side of (1.1) tends to `1 + 131071 = 131072` whereas any operator on the `8`-dimensional coarse space has `p -> 0` limit at most `8`. Equivalently, equality of all power traces forces the nonzero spectrum multiplicity of the fine power (`131072`) to fit into an `8`-dimensional matrix, impossible. This corroborates the audit's exact certificates.

---

## 2. Theorem R - uniform `C^m` kernels imply Schatten-`p` bounds for `p > D/m`

**Theorem R (`PROVED`).** Let `X` be a compact smooth `D`-dimensional torus (or compact smooth `D`-manifold with a finite smooth atlas), equipped with a smooth positive measure of finite total volume. Let `m >= 1` be an integer. There exists a constant `C(D,m,X) < infinity` such that for every continuous integral kernel `K in C^m(X x X)` and every `p > D/m`,
\[
\|T_K\|_{S_p}^p = \sum_j s_j(T_K)^p \le C(D,m,p,X)\,\|K\|_{C^m(X x X)}^p,
\tag{2.1}
\]
where `(T_K f)(x) = int_X K(x,y) f(y) dy` and `s_j(T_K)` are the ordered singular values.

*Proof (torus case; compact-manifold case follows by a finite smooth atlas and partition of unity).* Let `||K||_{C^m} = max_{|alpha| <= m} sup_{x,y} |partial_x^alpha K(x,y)|`. For `N >= 1`, partition the `D`-torus into `N^D` equal cubes `Q` of side `h = 2pi/N` with centres `x_Q`. Define the piecewise Taylor kernel of degree `m-1` in `x`:
\[
P_N(x,y) := \sum_Q {\bf 1}_Q(x) \sum_{|\alpha| \le m-1} \frac{\partial_x^\alpha K(x_Q,y)}{\alpha!}(x-x_Q)^\alpha .
\]
By the multivariate Taylor theorem with integral remainder, for every `(x,y) in Q x X`,
\[
|K(x,y) - P_N(x,y)|
\le m \sum_{|\alpha|=m}\frac{|(x-x_Q)^\alpha|}{\alpha!} \sup_{x',y} |\partial_x^\alpha K(x',y)|
\le C_m' \|K\|_{C^m} h^m,
\tag{2.2}
\]
with `C_m' = D^m/(m-1)!` (using `sum_{|alpha|=m} 1/alpha! = D^m/m!` and `sum_i |x_i-(x_Q)_i| <= D h`, constants absorbed). The kernel `P_N` is a finite sum of separated products:
\[
P_N(x,y) = \sum_Q \sum_{|\alpha|\le m-1} \phi_{Q,\alpha}(x)\, c_{Q,\alpha}(y),
\quad
\phi_{Q,\alpha}(x) = {\bf 1}_Q(x)(x-x_Q)^\alpha/\alpha!,
\quad
c_{Q,\alpha}(y) = \partial_x^\alpha K(x_Q,y),
\]
so its integral operator has rank at most
\[
r_N \le N^D \binom{m-1+D}{D} =: B_m N^D .
\]
Since the Schatten/operator norm is dominated by the kernel sup norm, `||T_K - T_{P_N}||_{op} <= sup_{x,y}|K - P_N| <= C_m'' ||K||_{C^m} N^{-m} =: epsilon_N`. By the Eckart-Young/Mirsky singular-value inequality, `s_{r_N+1}(T_K) <= epsilon_N`. Taking dyadic `N_k = 2^k` (`k >= 1`) and blocking indices `r_{N_{k-1}} < j <= r_{N_k}`,
\[
\sum_j s_j(T_K)^p
\le s_1(T_K)^p + \sum_{k\ge1} r_{N_k}\,\epsilon_{N_{k-1}}^p
\le C\,\|K\|_{C^m}^p \left(1 + \sum_{k\ge1} 2^{kD} 2^{-(k-1)mp}\right)
\le C(D,m,p,X)\,\|K\|_{C^m}^p,
\tag{2.3}
\]
provided `mp > D`; the geometric ratio is `2^{D-mp} < 1` and the sum is finite. This is (2.1). For a compact manifold, cover `X` by finitely many charts, use a smooth partition of unity `{chi_j}` in `x`, apply the above to `chi_j K` on each chart, and absorb the chart-overlap constants into `C(D,m,p,X)`. ∎

**Corollary R1 (`PROVED`, uniform `C^infinity` sufficiency).** If a family of kernels `{K_K}` on `X x X` satisfies
\[
(F3'):\qquad \forall m \ge 1\quad \sup_K \|K_K\|_{C^m(X x X)} \le C_m < \infty,
\tag{2.4}
\]
then for every `p > 0` there is `C_p < infinity` with `sup_K ||T_{K_K}||_{S_p} <= C_p`. Indeed, for each `p > 0` choose an integer `m > D/p`; Theorem R gives `sup_K ||T_{K_K}||_{S_p}^p <= C(D,m,p,X) C_m^p`. In particular, if `(F3')^{fib}` holds for the fibre/OS sector kernels of the blocked Wilson actions, then `(SCH_p)^{fib}` holds for every `p > 0`, and by (1.2) `(U)_ray` follows. Combined with Lemma S and pointwise convergence (or with Theorem S below), this gives `(CTL)_s` along the ray; injectivity/infinitely many limit eigenvalues gives `(P)` along the ray.

**Corollary R1b (`(F3) => (F3')`).** If instead of real `C^m` bounds one has uniform fixed-tube holomorphy `(F3)^{fib}`: each shifted kernel `K_K` extends holomorphically to a fixed complex tube of radius `rho > 0` around `X_C` with `sup_K sup_{tube}|K_K| <= M < infinity`, then Cauchy's integral formula gives, for every multi-index `alpha` with `|alpha| <= m`,
\[
\sup_{x,y} |\partial^alpha K_K(x,y)| \le M\,\alpha!\,\rho^{-|\alpha|}
\le M\, m!\,\max(1,\rho^{-m}),
\]
and summing over the `binom(m+2D,2D)` multi-indices gives `sup_K ||K_K||_{C^m} <= M_m < infinity` for every `m`, i.e. `(F3)^{fib} => (F3')^{fib}`. Hence the sufficient-hypothesis chain is
\[
(F3)^{fib}\ \Longrightarrow\ (F3')^{fib}\ \Longrightarrow\ (SCH_p)^{fib}\ \Longleftrightarrow\ (U)_{\rm ray}.
\tag{2.5}
\]

**Proposition R2 (`PROVED`, fixed-tube analyticity is not necessary).** On the circle `T = R/2pi Z` with normalized Haar measure, define the positive-definite convolution kernel
\[
K(x,y) = \sum_{n=1}^{\infty} e^{-\sqrt{n}}\cos(n(x-y)).
\tag{2.6}
\]
Then `K in C^infinity(T x T)` with `||K||_{C^m} <= sum_{n >= 1} n^m e^{-sqrt(n)} < infinity` for every `m >= 1` (uniform family: take the constant sequence `K_K = K`); its convolution operator has eigenvalues `e^{-sqrt(n)}` (multiplicity `2`) and `||T_K||_{S_p}^p = sum_{n >= 1} 2 e^{-p sqrt(n)} < infinity` for every `p > 0`. Thus `(F3')` and `(SCH_p)` hold for all `p`, but `K` has zero analyticity radius: `limsup_{n -> infinity} (e^{-sqrt(n)})^{1/n} = 1`, so there is no fixed complex strip `|Im theta| < rho` into which `K` extends holomorphically. Hence `(F3)` is strictly stronger than the minimal real-regularity/regularity hierarchy and cannot be necessary for `(SCH_p)`. (`checks.py` S2 verifies finite moments up to order `8` and the log-decay `sqrt(n)/n -> 0` numerically; the moment and eigenvalue-sum convergence are exact standard series.) Scope: abstract positive convolution kernel on the one-link circle; not an actual Wilson coarse action and not a claim about `(F3)` for actual 4D Wilson.

**Remark (relationship to the route report).** The route report's analytic-kernel Theorem 2 uses a fixed complex tube around the spatial-link configuration space and obtains stretched-exponential singular-value decay. Corollary R1 replaces holomorphic extension by the strictly weaker all-orders real `C^m` bound `(F3')` (one fixed `m > D/p` suffices for each `p`), and Proposition R2 shows the replacement is genuine. Theorem B below shows that `(F3')` cannot be weakened to any fixed finite `m` if all-`p` Schatten bounds are required.

---

## 3. Theorem B - sharp finite-order barrier family for every `m >= 1`

**Theorem B (`PROVED` / `COUNTEREXAMPLE` in the 2D U(1) gauge-action class).** Fix an integer `m >= 1`. For integers `t >= 6`, set
\[
q = \frac12,\qquad K = (m+1)t,\qquad a_t = 2^{-(m+1)t},\qquad M_t = 2^{t-2},
\]
\[
f_\infty(\theta) = \frac{1-q^2}{1-2q\cos\theta+q^2} = 1 + 2\sum_{j\ge1} q^j \cos(j\theta) > 0,
\qquad
f_t(\theta) = f_\infty(\theta) + 2 a_t \sum_{j=1}^{M_t} \cos(j\theta),
\]
\[
A_t(\theta) = -\log\frac{f_t(\theta)}{\|f_t\|_\infty}.
\tag{3.1}
\]
Let `R_t` be the normalized one-link transfer operator of `A_t` (convolution by `f_t/\|f_t\|_\infty` on `U(1)`), with `L_t(t') = sum_{j >= 1} e^{-t' E_j^{(t)}} = Tr_exc R_t^{t'}`, `L_\infty(t')` the same for `A_\infty`, and `D_t(t') := L_t(t') - L_\infty(t')`. Then:

1. **Positivity and regularity.** `f_t > 0` and `f_t, f_\infty` are real-analytic. `2 a_t M_t = 2^{-1-mt} <= 1/8`, so `f_t >= 1/3 - 1/8 = 5/24 > 0`. The derivative bounds are
   \[
   \|f_t^{(q)}\|_\infty \le 2 a_t \sum_{j=1}^{M_t} j^q \le 2 a_t M_t^{q+1}
   = 2^{-t(m-q)-2q-1}\qquad (0 \le q \le m),
   \tag{3.2}
   \]
   so the family is uniformly bounded in `C^m` (`q = m`: bound `2^{-2m-1} <= 1/2`), converges to `f_\infty` (hence `A_t -> A_\infty`) uniformly in `C^q` for every `q < m`, and `C^{m+1}` blows up. Thus `(ALIM-mod-C)` holds with uniform `C^q` convergence for every `q < m` and an analytic limit action.
2. **Exact spectrum.** `spec(R_t) = {1} union {q^j + a_t : 1 <= j <= M_t, multiplicity 2} union {q^j : j > M_t, multiplicity 2}` and similarly `spec(R_\infty) = {1} union {q^j, multiplicity 2, j >= 1}`.
3. **Exact threshold.** For every `t' > 0`,
   \[
   \sup_{t \ge 6} D_t(t') < \infty \iff t' \ge \frac{1}{m+1},
   \qquad\text{hence}\qquad
   \sup_{t\ge6}\|R_t\|_{S_p} < \infty \iff p \ge \frac{1}{m+1}.
   \tag{3.3}
   \]
   In particular `(SCH_p)` fails for every `p < 1/(m+1)`, with exact rational one-sided bounds:
   - *Below threshold:* for `t' = 1/(2(m+1))` and `K = 2(m+1)j` (`M = 4^{j-1}`, `a_t^{t'} = 2^{-j}`), using `c_low = 1/(4(m+1))` with `(1+c_low)^{2(m+1)} < 2` (verified exact for `m = 1..5`),
     \[
     D_t(t') \ge 2(M_t-K)(2^{t'}-1) a_t^{t'} > 2(M_t-K)c_{\rm low} 2^{-j} \to \infty .
     \tag{3.4}
     \]
   - *At threshold `t' = 1/(m+1)`:* subadditivity gives `D_t(1/(m+1)) <= 2 M_t a_t^{1/(m+1)} = 2(2^{t-2})2^{-t} = 1/2`; and with `c_0 = 1/(4(m+1))`, `(1+c_0)^{m+1} < 2`, the lower bound is
     \[
     D_t(1/(m+1)) \ge 2(M_t-K)c_0 a_t^{1/(m+1)}
     = 2c_0\left(\tfrac14 - K 2^{-t}\right) \to \tfrac{c_0}{2} > 0 .
     \tag{3.5}
     \]
   - *Above threshold:* for `t' > 1/(m+1)`, subadditivity (for `t' <= 1`) or the mean-value bound `(x+y)^{t'} - x^{t'} <= t' y` (for `t' >= 1`, `x+y <= 1`) gives `D_t(t') <= 2 M_t a_t^{t'}` -> 0; at `t' = 2/(m+1)`, `D_t <= 2 M_t 2^{-2t} = 2^{-(t+1)} -> 0`.

*Proof.* Positivity and derivative bounds are immediate from `||f_t - f_\infty||_\infty <= 2 a_t M_t`, `min f_\infty = (1-q)/(1+q) = 1/3`, `sum_{j=1}^M j^q <= M^{q+1}`, and the displayed exact powers. `A_t` is smooth because `f_t` is uniformly bounded below; the `C^q` convergence of `A_t` follows from `A_t - A_\infty = -log(f_t/f_\infty) + log(\|f_t\|_\infty/\|f_\infty\|_\infty)` and the chain rule with uniform lower bound `5/24`. The exact spectrum follows from the Fourier expansion: `f_\infty` has constant coefficient `1` and coefficients `q^j` at modes `+-j`, while the perturbation adds `a_t` to each mode `+-j` for `1 <= j <= M_t`, leaving all higher modes `q^j` and the vacuum `1` unchanged. For `D_t(t') = 2 sum_{j=1}^{M_t}[(q^j+a_t)^{t'} - q^{j t'}]`: for `j >= K = (m+1)t`, `q^j = 2^{-j} <= a_t = 2^{-K}`, so `x = q^j/a_t in [0,1]`; for `0 < t' < 1` the function `x -> (1+x)^{t'} - x^{t'}` is decreasing on `[0,1]`, so each summand is `>= a_t^{t'}(2^{t'}-1)`; counting `M_t - K` indices `j in [K, M_t]` gives the lower bounds (3.4)-(3.5). Upper bounds use subadditivity `(x+y)^{t'} <= x^{t'} + y^{t'}` for `0 < t' <= 1` and the mean-value inequality for `t' > 1`, summing over `M_t` terms with multiplicity `2`. Since `sum_j (q^j)^{t'} < infinity` for every `t' > 0`, boundedness of `D_t` is equivalent to boundedness of `L_t`; and `||R_t||_{S_p}^p = 1 + L_t(p)` (N_0 = 1). ∎

**Remarks.** (i) For `m = 3`, `1/(m+1) = 1/4` recovers the exact threshold of the route report's U(1) Poisson+cosine family; our normalization `M_t = 2^{t-2}` is smaller by a factor `4` and the rational lower constants (`c_0 = 1/16`, `c_0/2 = 1/32`) differ, but the threshold and divergence conclusion are identical. (ii) The family proves that for every fixed finite `m` there is a positive 2D U(1) gauge-action-class family satisfying `(ALIM-mod-C)` with uniform `C^m` bounds and `C^q` convergence for all `q < m` (hence satisfying `(F3')` truncated at order `m`) that still fails `(SCH_p)` for `p < 1/(m+1)`. Since `1/(m+1) -> 0`, only all-orders `(F3')` (or `(F3)` or directly `(F2)`) can imply all-`p` Schatten bounds. (iii) This is a 2D U(1) gauge-action-class obstruction, **not** an actual 4D SU(2) Wilson counterexample; actual-Wilson `(ALIM-mod-C)`/`(SCH_p)` remain `OPEN`.

---

## 4. Theorem S - corrected route synthesis on the fibre/OS operator

**Theorem S (`PROVED-CONDITIONAL` on the fibre/OS construction; exact reductions).** Fix a floor-compatible ray `N_K = L^K N_0` (`N_0 s in Z`), and let `R^{fib}_{K,e}` be the blocked fibre/OS sector transfer operators with kernels `K^{fib}_{K,e}` on their boundary-memory space `X^{fib}` (`D^{fib} = dim X^{fib}`). Consider:

- **(F1)** `(ALIM-mod-C)_{s,L,N_0}`: shifted exact coarse actions converge to `A_infty` mod constants uniformly on compact local cylinders including twisted boundary conditions, with uniform range.
- **(F0)^{fib}** fibre-kernel/spectral convergence: the shifted fibre/OS kernels converge uniformly on `X^{fib} x X^{fib}` (hence in Hilbert-Schmidt norm on `H^{fib}`), so the blocked fibre eigenvalues converge pointwise in ordered order. (The coarse-action `(F1)` alone is not known to imply `(F0)^{fib}`; the adversarial audit explicitly leaves the fibre-kernel convergence an extra input.)
- **(F2)** `(U)_ray`: `forall t > 0`, `sup_K L_{e,N_K}^{(s)}(t) < infinity`.
- **(F3)^{fib}** / **(F3')^{fib}**: uniform fixed-tube holomorphy / all-orders real `C^m` kernel bounds for `K^{fib}_{K,e}` on `X^{fib} x X^{fib}`.
- **(F4)**: injectivity of the limiting normalized fibre operator on every sector (or infinitely many positive limit eigenvalues).

Then the following implications hold:
\[
(F3)^{fib}\Rightarrow(F3')^{fib}\Rightarrow(SCH_p)^{fib}\iff(F2),
\tag{4.1}
\]
\[
(F0)^{fib}+(F2)+(F4)\ \Longrightarrow\ \text{ray }((CTL)_s+(P)),
\tag{4.2}
\]
and, using the sparse-time determination theorem (abstract finite-multiplicity class),
\[
(F2)\ +\ \bigl[\exists\,Z\subset(0,\infty)\text{ unbounded or with an accumulation point in }(0,\infty)\text{ such that }L_{e,N_K}^{(s)}(z)\text{ converges for all }z\in Z\bigr]
\Longrightarrow\ \text{ray }(CTL)_s.
\tag{4.3}
\]
If moreover `(F4)` holds, (4.3) upgrades to ray `((CTL)_s+(P))`.

*Proof.* (4.1): Corollaries R1/R1b and the exact identity (1.2). (4.2): `(F0)^{fib}` gives pointwise ordered convergence of the blocked fibre eigenvalues; `(F2) <=> (SCH_p)^{fib}` gives `C_p` bounds; Lemma S converts `(F2)` + pointwise eigenvalue convergence into `Tr` convergence at every `t > 0`, i.e. ray `(CTL)_s`; `(F4)` turns infinitely many positive limit eigenvalues into `(P)`. More abstractly, if only `(F2)` and time-set convergence at `Z` are known (for instance from `(F0)^{fib}`, which gives convergence at all `t`), (4.3) follows because for each sector the fine measures `mu_K = sum_j delta_{E_{e,j}^{(N_K,s)}}` are finite integer counting measures with uniform exponential tightness `(U)_ray`; the sparse-time determination theorem states that convergence of `L_{e,N_K}(z)` on any unbounded `Z` or any `Z` with positive accumulation point implies convergence of `L_{e,N_K}(t)` for every `t > 0`. ∎

**Minimal missing lemma and actual-Wilson scope.** For actual 4D SU(2) Wilson exact coarse actions with the repaired fibre/OS operator:
- `(F1)` (`(ALIM-mod-C)`), `(F0)^{fib}`, `(F2)/(U)_ray`, `(F3)^{fib}`, `(F3')^{fib}`, `(F4)`, and cross-ray/full-sequence uniformity are **OPEN**;
- the minimal tail-side missing lemma is `(F2)` itself (equivalently `(SCH_p)` on the fibre/OS operator); the sufficient regularity hypothesis `(F3')^{fib}` is strictly weaker than fixed-tube `(F3)^{fib}` but still unproved for actual Wilson;
- no finite derivative order `m` can replace all-orders regularity (Theorem B, 2D gauge class);
- `(F0)^{fib}+(F2)+(F4)` proves only ray `(CTL)_s+(P)` conditionally; full-sequence `(CTL)_s` for all `s,e,t` needs a separate cross-ray/uniformity theorem (prime/squarefree obstructions show ray-wise convergence alone is insufficient), and the floor correction for `N_0 s not in Z` is a separate input.

Thus C02-L4 is **not closed for actual 4D SU(2) Wilson**; the analytic/Schatten side is now sharpened to the exact regularity hierarchy above, and the remaining obstruction is isolated as the tail input `(F2)` together with the action-side `(F1)`/fibre-kernel convergence `(F0)^{fib}` and injectivity `(F4)`.

---

## 5. Certified computation (`checks.py` -> `checks.log`)

Pure Python 3 standard library (`fractions`, `decimal`, `math`, `sys`), deterministic, no file reads, no randomness; **82 PASS / 0 FAIL**. Reproduce from this directory: `python3 checks.py > checks.log`.

- **S0 inherited constants:** `c = 1/8192 = 2^{-13}`; rational lower bound `log 2 > 693/1000 > c` from the arctanh series; `delta = e^c - 1 > c + c^2/2`; tight bracket `delta_ub - delta_lb = c^3 = 2^{-39}`; `2/137 > c`; `3416/3425 < 1`; `log2/c in (5670,5680)`; pinning `(32/63)^8/64 < c` exact.
- **S1 coarse-operator erratum corroboration:** exact GF(2) ranks and gauge-invariant dimensions for 4D `2^3` fine (`links=24, rank=7, dim=131072`) vs `1^3` coarse (`links=3, rank=0, dim=8`) and 2+1D `2^2` fine (`8,3,32`) vs `1^2` coarse (`2,0,4`); exact dimension ratio `16384 = 2^{14}`; rank/`p -> 0` multiplicity mismatch `131072 != 8`; excited count `131071 + 1 = 131072`.
- **S2 regularity hierarchy:** rank factor `binom(m-1+D,D) <= (m+D)^D` for `D=1..5, m=1..6`; dyadic block series convergence `mp > D` on exact sample pairs including boundary-failing samples `(D=1,m=3,p=1/4)`; exact value `1/(1-2^{-1/2}) = 3.414213...` for `(D=1,m=3,p=1/2)` (float sanity); Cauchy factorial bound `m! <= m^m` (`m=1..12`) and multi-index polynomial bounds; exact block exponent identity `(r^{L^K})^p = r^{L^K p}` and finite-spectrum checks `sum (r^L)^p = sum r^{Lp}` (`L=2..4, p=1..3`); non-analytic `C^infinity` kernel `e^{-sqrt(n)}` finite moments and `log-decay/n -> 0` (float sanity).
- **S3 barrier families (`m=1..5`):** exact rational witnesses `(1+1/(4(m+1)))^{m+1} < 2` and `(1+1/(4(m+1)))^{2(m+1)} < 2`; positivity `1/3 - 2 a_t M_t > 0` and `C^m` bound `2 a_t M_t^{m+1} <= 1/2` for `j=4..8`; `t_low` lower bound strictly grows and exceeds `5`; threshold `t_0` upper bound exactly `1/2` and lower bound positive for `t=10,12,16,20`; `t_high = 2/(m+1)` upper bound exactly `2^{-(t+1)}`; `C^q` derivative bound exactly `2^{-t(m-q)-2q-1}` for `q<m`; exact spectral difference `2M a` at `p=1` and bounded positive difference at `p=2` for sample `(m,j)`.
- **S4 route hierarchy:** truth-table implication schema `(F0)+(F2)+(F4) => ray (CTL)_s+(P)` and `(F3) => (F2)`; explicit `OPEN` scope check for all actual-Wilson inputs.

Selected certified values: for `m=3`, threshold `t_0 = 1/4`; positivity `2 a_t M_t = 2^{-1-3t} <= 1/128` for `t>=6`; `C^3` bound `<= 2^{-7} = 1/128`; at `t'=1/4` the upper bound `D_t <= 1/2` and lower bound `>= 2c_0(1/4 - K 2^{-t})` with `c_0 = 1/16`; at `t'=1/8` the lower bound grows like `2^{t/2}`. For `m=1..5` all exact checks pass.

---

## 6. Credits, labels, reproducibility

**Internal credits (quoted/proved where cited).** Exact principal-box dictionary, floor compatibility `N_0 s in Z`, and the straight-path all-`L` block-spin pushforward; the coarse-operator counterexample (4D Z2 `131072` vs `8`, exact 2+1D rational transfer/Hankel order `11`) and its fibre/OS repair; the route report's exact Schatten-tightness identity `||R_{K,e}||_p^p = delta_{e,0} + L_{e,N_K}(p/N_0)`, `(SCH_p) <=> (U)_ray`, analytic-kernel Taylor argument, and 2D U(1)/SU(2) `t_U = c` counterexamples; the adversarial audit's operator-mismatch erratum, normalization repairs, floor-factor corrections and `(CTL)_s <=> (U)_s AND (I)_s` scope audit; the sparse-time determination theorem in the finite-multiplicity `(U)` class; the Schatten-tail lemma S; the floor arithmetic/scale-equicontinuity results; consumer constants. External comparators supply no 4D Wilson estimate and are not used as proofs. All checks are exact rational/integer arithmetic except explicitly marked float sanity lines; `checks.log` records every PASS.

**Labels.**
- `PROVED`: Theorem R (uniform `C^m` kernels imply Schatten-`p` for `p > D/m`); Corollaries R1/R1b (`(F3')` and `(F3) => (F3')`; uniform `C^infinity` implies all-`p` Schatten bounds; `(F3) => (F3') => (SCH_p)`); Proposition R2 (non-necessity of fixed-tube analyticity; positive `C^infinity` non-analytic kernel); exact arithmetic in checks S0-S2.
- `PROVED` / `COUNTEREXAMPLE` (2D U(1) gauge-action class only): Theorem B finite-order barrier family and exact threshold `t_U = 1/(m+1)` for every `m >= 1`.
- `PROVED-CONDITIONAL` / exact reductions: Theorem S route synthesis `(F3) => (F3') => (SCH_p) <=> (U)_ray` and `(F0)^{fib}+(F2)+(F4) => ray ((CTL)_s+(P))`; sparse-time upgrade (4.3).
- `ERRATUM` inherited/corroborated: naive coarse spatial-link `T_{A_K}` identity invalid in `d >= 2`; fibre/OS operator or twisted partition functions required; fixed-`X` single-slab analytic-kernel proof not a proof for the fibre operator.
- `OPEN`: actual 4D SU(2) Wilson `(ALIM-mod-C)`, `(SCH_p)`/`(U)_ray`, `(F3)^{fib}`, `(F3')^{fib}`, `(F4)` injectivity, `(CTL)_s`, `(P)`, `(FV-LIM)`, `(RG-LIM)`, `(B_tun)`, Smith `E`, mass gap.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
