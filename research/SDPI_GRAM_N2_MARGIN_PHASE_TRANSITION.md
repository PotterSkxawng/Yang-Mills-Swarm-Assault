# Sharp margin thresholds and the exact product optimizer for the n^{-2} SDPI Gram branch

## Integrator card

| Field | Content |
|---|---|
| **One-line public summary** | Exact sharp Gram envelope as a function of the available margin at level `n`, a phase transition at the critical margin scale `delta_n ~ c/n` with effective constant `K_0 + u K_1/c`, and the exact product optimizer / boundary threshold for the `n^{-2}` leakage branch with certified rational brackets. |
| **Ledger item moved** | `n^{-2}` branch, fixed margin `(M3)`, and boundary thresholds with exact constants: moved from `OPEN` to resolved algebra/analysis with exact scalar-block sharpness and certified rational tables (conditional consumer); actual 4D SU(2) Wilson inputs remain `OPEN`. |
| **Opening exploited** | Prior-wave sharp SDPI Gram chain: general-block cross-leakage `delta^2 <= alpha beta kappa`, exact Gram frontier, sharp closure `C_B*(n)`, exact product optimizer, the `n^{-2}` leakage closure `C_B**(n)` and its boundary threshold, the sharp no-margin `alpha <= 1-c/n` closure and scalar attainers, and the kernel-checked finite-rational cores. |
| **Scope** | Exact Hilbert-block / scalar-block algebra and rational certificates; conditional Cor. 102 propagation under named hypotheses. No actual 4D SU(2) Wilson estimate, existence theorem, mass-gap theorem, or Clay claim. |
| **New claims and labels** | **Theorem 1** (exact `n^{-2}` margin envelope `C_B^env(n,delta)` and scalar attainers): `PROVED`. **Theorem 2** (critical-margin phase transition, sharp uniform-closure threshold `delta_n ~ c/n`, exact critical product `Gamma_crit` and conditional Cor. 102 rate): `PROVED` algebra, `PROVED-CONDITIONAL` consumer; subcritical failure by explicit scalar blocks: `COUNTEREXAMPLE`. **Theorem 3** (exact `n^{-2}` product optimizer `q_2`, boundary threshold `K_1**(a,n_0)`, `n_0^2` scaling, strict dominance over the leading surrogate, certified brackets, target budgets): `PROVED` algebra/analysis plus exact rational certificates; decimals in tables are `NUMERICAL`. Inherited constants: checked, no erratum. Actual Wilson `(M1)-(M4)`, `(H1)`, regularity: `OPEN`. |
| **Key exact constants** | `C_B^env(n,delta) = (1+K_0/n)(1+(u/delta)K_1/(n^2-K_1))`; `n(C_B^env-1) = K_0 + A_n(1+K_0/n)`, `A_n = u K_1/(n delta (1-K_1/n^2))`; critical effective constant `K_0+uK_1/c`; certified `K_1**(0,2) in (2.083448863983, 2.083448864365)`, ratio to leading threshold in `(1.388965909, 1.388965910)`; benchmark `Phi(1) in (0.25390235,0.25390245)`; interior `K_1=5/2` maximizer rounds to `1.115642`, `Phi` to `0.0761577`; target budget `Phi>=1/10` iff `K_1 < K_1^{0.1} in (2.20517,2.20518)`. |
| **Files** | `REPORT.md`, `checks.py`, `checks.log` (147 PASS / 0 FAIL), exploratory float scripts `dev.py`, `dev2.py`, `dev3.py` (reproducibility only; no certified claim relies on them). |

---

## 1. Setup and inherited exact facts

Let `H = H_c + H_v` be a Hilbert space and let `T = [[A,C],[C*,D]] > 0` be a positive bounded block operator with `A,D > 0`. Put
\[
S := A - C D^{-1} C^* > 0,\qquad D_A := D - C^* A^{-1} C > 0,
\]
and let `T_A = diag(0, I_v)`, `T_B = diag(B_c, 0)` with `B_c >= 0`. Define
\[
\alpha := \|T^{-1/2} T_A T^{-1/2}\| = \|D_A^{-1}\|,\qquad
\beta := \|T^{-1/2} T_B T^{-1/2}\| = \|B_c^{1/2} S^{-1} B_c^{1/2}\|,
\]
\[
\beta_0 := \|A^{-1/2} B_c A^{-1/2}\|,\qquad
\kappa := \|A^{-1/2} C D^{-1} C^* A^{-1/2}\|,\qquad
\delta^2 := \|T_A T^{-1} T_B^{1/2}\|^2 .
\]
The Gram/split criterion at a dyadic step `n -> 2n` is: for `C_A > alpha`,
\[
C_B \ge \beta + \frac{\delta^2}{C_A - \alpha}
\tag{1.1}
\]
is sufficient; equivalently it is the exact worst-case threshold over the scalar invariants (prior-wave exact Gram-threshold theorem).

We use the following inherited facts, all `PROVED` in the prior-wave chain and re-verified on exact rational blocks in `checks.py`:

- **(I1) Cross-leakage inequality:** `delta^2 <= alpha beta kappa`.
- **(I2) Schur bound:** `beta <= beta_0/(1-kappa)` (equality holds on scalar blocks; it can be strict on general blocks).
- **(I3) Scalar identities:** for a scalar `2 x 2` block, writing `A=1`, `D=1/[alpha(1-kappa)]`, `C^2 = kappa D`, `B_c = beta_0`, one has `S = 1-kappa`, `D_A = 1/alpha`, `beta = beta_0/(1-kappa)`, `delta^2 = alpha beta kappa`, and the Gram frontier is exactly
  \[
  C_B^{\min}(\alpha,\beta_0,\kappa;u) = \beta + \frac{\delta^2}{u-\alpha}
  = \frac{\beta_0}{1-\kappa}\Bigl(1+\frac{\alpha\kappa}{u-\alpha}\Bigr).
  \tag{1.2}
  \]
  All quantities are rational whenever the parameters are rational.

Two specializations of the `n^{-2}` branch from the prior wave are our reference points. Under `alpha <= u-m`, `beta_0 <= 1+K_0/n`, `kappa <= K_1/n^2`, `n^2 > K_1`:
\[
C_B^{**}(n) = \Bigl(1+\frac{K_0}{n}\Bigr)\Bigl(1+\frac{r K_1}{n^2-K_1}\Bigr),\qquad r = \frac{u}{m},
\tag{1.3}
\]
with dyadic product `Gamma(m)=prod_l C_B**(n_l)` and optimizer `Phi(m)=min(1/2,1/u)/Gamma(m)`. Under `u=1`, `alpha <= 1-c/n`, `c < 1`, the sharp no-margin constant is `C_B = 1+K_no(n)/n` with (prior-wave Theorem 3)
\[
K_{\rm no}(n)=\frac{K_0+\dfrac{K_1}{n}+\Bigl(1+\dfrac{K_0}{n}\Bigr)\Bigl(1-\dfrac{c}{n}\Bigr)\dfrac{K_1}{c}}{1-\dfrac{K_1}{n^2}}
\ \xrightarrow[n\to\infty]{}\ K_0+\frac{K_1}{c}.
\tag{1.4}
\]

Throughout, labels are used once and exactly: `PROVED`, `PROVED-CONDITIONAL`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`.

---

## 2. Theorem 1 - exact `n^{-2}` margin envelope and sharp scalar attainers

The fixed-margin hypothesis `alpha <= u-m` is stronger than necessary; the sharp object is the following one-level envelope in terms of the actual available margin.

**Theorem 1 (`PROVED`).** *Fix `u>0`, `0<delta<u`, `K_0,K_1 >= 0`, and `n>0` with `n^2 > K_1`. Assume at a level with coarse side `n`:*
\[
\alpha \le u-\delta,\qquad \beta_0 \le 1+\frac{K_0}{n},\qquad \kappa \le \frac{K_1}{n^2}.
\tag{2.1}
\]
*Then the Gram criterion (1.1) holds with `C_A = u` and*
\[
\boxed{\ C_B^{\rm env}(n,\delta) := \Bigl(1+\frac{K_0}{n}\Bigr)\Bigl(1+\frac{u}{\delta}\,\frac{K_1}{n^2-K_1}\Bigr).\ }
\tag{2.2}
\]
*Moreover `C_B^{\rm env}(n,\delta)` is the exact least constant in the scalar-invariant class: if `alpha=u-delta`, `beta_0=1+K_0/n`, `kappa=K_1/n^2`, the scalar block of (I3) attains equality in (2.2), and every `C_B < C_B^{\rm env}(n,\delta)` fails Gram for that block.*

*Proof.* By (I1), `delta^2 <= alpha beta kappa`, so
\[
\beta+\frac{\delta^2}{u-\alpha}\le \beta\Bigl(1+\frac{\alpha\kappa}{u-\alpha}\Bigr).
\]
Since `alpha <= u-delta`, `alpha/(u-alpha) <= (u-delta)/delta = u/delta - 1`. Using (I2),
\[
\beta\Bigl(1+\frac{\alpha\kappa}{u-\alpha}\Bigr)
\le \frac{\beta_0}{1-\kappa}\Bigl(1+\Bigl(\frac{u}{\delta}-1\Bigr)\kappa\Bigr)
= \beta_0\Bigl(1+\frac{(u/\delta)\kappa}{1-\kappa}\Bigr)
\le \Bigl(1+\frac{K_0}{n}\Bigr)\Bigl(1+\frac{u}{\delta}\frac{K_1}{n^2-K_1}\Bigr),
\]
using the identity `[1+(r-1)kappa]/(1-kappa) = 1+r kappa/(1-kappa)` with `r=u/delta`, then `kappa <= K_1/n^2` and monotonicity of `x -> x/(1-x)` on `[0,1)`. Sharpness follows from (I3): at `alpha=u-delta`, `kappa=K_1/n^2`, `beta_0=1+K_0/n` the scalar frontier equals `beta_0[1+(u/delta)kappa/(1-kappa)] = C_B^{\rm env}(n,delta)`. `square`

**Exact algebraic form (`PROVED`).** Put `d_n := n delta` and `A_n := u K_1/(d_n(1-K_1/n^2))`. Then
\[
C_B^{\rm env}(n,\delta) = \Bigl(1+\frac{K_0}{n}\Bigr)\Bigl(1+\frac{A_n}{n}\Bigr),
\tag{2.3}
\]
\[
\boxed{\ n\bigl(C_B^{\rm env}(n,\delta)-1\bigr) = K_0 + A_n\Bigl(1+\frac{K_0}{n}\Bigr),\qquad A_n=\frac{u K_1}{n\delta\,(1-K_1/n^2)}.\ }
\tag{2.4}
\]
Also `C_B^{\rm env}(n,delta)` is strictly decreasing in `delta` and nondecreasing in `K_0,K_1`.

**Specializations (`PROVED`).**
1. *(Fixed margin.)* If `delta=m` is fixed and `u=u_0+m`, then `A_n = r K_1/(n(1-K_1/n^2))` with `r=u/m`, and (2.2) is exactly `C_B**(n)` in (1.3). Its dyadic product is the prior-wave exact product.
2. *(Critical margin.)* If `delta=c/n` with `c>0`, then `d_n=c`, `A_n=(uK_1/c)/(1-K_1/n^2)` and
   \[
   C_B^{\rm crit}(n;u,c)=\Bigl(1+\frac{K_0}{n}\Bigr)\Bigl(1+\frac{uK_1/c}{n(1-K_1/n^2)}\Bigr).
   \tag{2.5}
   \]
   For `u=1` this equals `1+K_no(n)/n` with `K_no(n)` from (1.4); the identity was checked exactly in `Fraction` for rational `(K_0,K_1,c,n)` (including `K_0 != 0`), so (2.2) is a strict generalization of the prior-wave no-margin theorem.
3. *(Vanishing faster than `1/n`.)* If `delta_n = c/n^2` then `C_B^{\rm env}(n,delta_n)-1 -> uK_1/c > 0`, recovering the prior-wave vanishing-margin obstruction as a slice.

---

## 3. Theorem 2 - critical-margin phase transition and sharp threshold exponent

Theorem 1 shows that the `n^{-2}` leakage enters the `1/n` coefficient of `C_B` through the single dimensionless quantity `d_n = n delta_n`. This yields a sharp trichotomy.

**Theorem 2 (`PROVED`; algebra).** *Let `u>0`, `K_0,K_1 >= 0` be fixed, let `n -> infinity` along any sequence with `n^2 > K_1`, and let `delta_n in (0,u)` be any positive margin with `delta_n = c n^{-theta}` (or any schedule with `d_n := n delta_n` having the indicated limit). Then the sharp one-level envelope (2.2)-(2.4) obeys:*

1. *(Supercritical margin: `d_n -> infinity`; in particular fixed margin `theta=0` or any `theta<1`.)*
   \[
   A_n\to 0,\qquad n\bigl(C_B^{\rm env}(n,\delta_n)-1\bigr)\to K_0.
   \]
   More precisely, for `delta_n = c n^{-theta}` with `theta<1`,
   \[
   C_B^{\rm env}(n,\delta_n)-1 = \frac{K_0}{n}+O\bigl(n^{-(2-\theta)}\bigr),
   \]
   so the leakage is `o(1/n)` and the leading constant is exactly `K_0`.
2. *(Critical margin: `d_n -> c in (0,infinity)`; in particular `delta_n=c/n`, `theta=1`.)*
   \[
   A_n\to \frac{uK_1}{c},\qquad
   n\bigl(C_B^{\rm env}(n,\delta_n)-1\bigr)\to K_0+\frac{uK_1}{c}.
   \]
   For the exact schedule `delta_n=c/n`, the finite-`n` value is `K_0+A_n(1+K_0/n)` with `A_n=(uK_1/c)/(1-K_1/n^2) > uK_1/c`, so it approaches `K_0+uK_1/c` from above.
3. *(Subcritical margin: `d_n -> 0`; in particular `delta_n=c n^{-theta}` with `theta>1`.)*
   \[
   A_n\to\infty,\qquad n\bigl(C_B^{\rm env}(n,\delta_n)-1\bigr)\to\infty.
   \]
   For `delta_n=c n^{-theta}`, `theta>1`,
   \[
   C_B^{\rm env}(n,\delta_n)-1 = \frac{uK_1}{c}\,n^{\theta-2}\bigl(1+o(1)\bigr)+\frac{K_0}{n},
   \]
   so `(C_B^{\rm env}-1)/(1/n) -> infinity`; for `theta=2` the gap tends to `uK_1/c>0`.

*Proof.* Immediate from (2.3)-(2.4): `d_n = n delta_n` and `A_n = uK_1/(d_n(1-K_1/n^2))`. For `theta<1`, `d_n=c n^{1-theta}->infinity` and `A_n/n = (uK_1/c)n^{theta-2}(1+O(n^{-2}))`; for `theta=1`, `d_n=c`; for `theta>1`, `A_n=(uK_1/c)n^{theta-1}(1+O(n^{-2}))->infinity`. `square`

**Corollary 2A (sharp uniform-closure threshold; `PROVED`/`COUNTEREXAMPLE`).** *A level-uniform closure `C_B(n) <= 1+K/n` can hold for all sufficiently large `n` only if `n delta_n` is bounded away from `0`. Quantitatively:*
- *If `liminf n delta_n = c_* > 0`, then for every `K > K_0 + uK_1/c_*` (and every `K > K_0` if `c_* = infinity`, i.e. `n delta_n -> infinity`) one has `C_B^{\rm env}(n,delta_n) <= 1+K/n` for all sufficiently large `n`.*
- *If `n delta_n -> 0`, then for every `K in R` there are arbitrarily large `n` with `C_B^{\rm env}(n,delta_n) > 1+K/n`. Since the explicit scalar block of Theorem 1 attains `C_B^env` at every `n`, no level-uniform `1+K/n` closure can hold eventually.*
- *If `n delta_n -> c in (0,infinity)`, the least possible asymptotic constant is `K_0+uK_1/c`; any `1+K/n` closure with `K < K_0+uK_1/c` fails for all large `n`, and `K > K_0+uK_1/c` works.*

Thus the critical margin exponent is exactly `1`: a margin decaying slower than `1/n` keeps the `1/n` constant at `K_0`; a margin of order `c/n` promotes the `n^{-2}` leakage into the `1/n` constant `K_0+uK_1/c`; a margin decaying faster than `1/n` destroys every level-uniform `1+K/n` closure. The subcritical scalar family (with rational `u,c,K_0,K_1,n` and explicit block `A=1`, `B_c=1+K_0/n`, `D=1/[(u-cn^{-theta})(1-K_1/n^2)]`, `C^2=(K_1/n^2)D`) is an explicit `COUNTEREXAMPLE` to any closure that assumes only strict `alpha<u` without a quantitative margin; this strictly generalizes the prior-wave `theta=2` vanishing-margin family.

**Corollary 2B (critical product and conditional Cor. 102; `PROVED` algebra, `PROVED-CONDITIONAL` consumer).** Along a dyadic tower `n_l = n_0 2^l`, with constant critical schedule `delta_n=c/n` (`c>0`), define
\[
\Gamma_{\rm crit}(c) := \prod_{l\ge 0}\Bigl(1+\frac{K_0}{n_l}\Bigr)\Bigl(1+\frac{A}{n_l(1-K_1/n_l^2)}\Bigr),\qquad A:=\frac{uK_1}{c}.
\tag{3.1}
\]
The product converges absolutely because its factors are `1+O(2^{-l})`. Its logarithm satisfies
\[
\log\Gamma_{\rm crit}(c)=\frac{2(K_0+A)}{n_0}+O(n_0^{-2}),
\tag{3.2}
\]
whereas the fixed-margin product (1.3) satisfies `log Gamma(m) = 2K_0/n_0 + O(n_0^{-2})` (the leakage contributes only at order `n_0^{-2}`). Hence at the critical scale the `n^{-2}` leakage shifts the leading Cor. 102 rate constant (the `1/n_0` coefficient) from `K_0` to `K_0+uK_1/c`.

Consequently, if the named conditional inputs of the prior-wave Cor. 102 propagation theorem hold on every dyadic rung - coarse `BP(n_0,1/2)` (or `BP(n_0,varpi_0)`), level-uniform `beta_0 <= 1+K_0/n`, `kappa <= K_1/n^2`, critical margin `alpha <= u-c/n`, uniformity `(M4)` on intermediate laws and the separate diagonal-limit/regularity package - then with `C_A=u`, `C_B(n_l)=C_B^crit(n_l;u,c)`,
\[
BP(n_k,\varpi_{\rm crit}),\qquad \varpi_{\rm crit}=\frac{\min(1/2,1/u)}{\Gamma_{\rm crit}(c)},\qquad
m_*=\frac{16\varpi_{\rm crit}}{625e^2\ell},\qquad m_*^{\rm imp}=\frac{\varpi_{\rm crit}}{16e^2\ell}=\frac{625}{256}m_*,
\tag{3.3}
\]
with `ell=n_0 a_0`. This is `PROVED-CONDITIONAL`; no actual-Wilson input is supplied.

**Certified critical examples (`PROVED` rational brackets; decimals `NUMERICAL`).** At `K_0=0, K_1=1, n_0=2`:
- `u=1, c=1` (ideal no-margin slice): `log Gamma_crit in (0.989509,0.989510)`, `Gamma_crit in (2.6899135,2.6899145)` (rounds to `2.689914`), `varpi_crit in (0.1858795,0.1858805)` (rounds to `0.185880`), matching the prior-wave no-margin benchmark.
- `u=1, c=1/2`: `Gamma_crit in (5.7077,5.7078)`, `varpi_crit in (0.087600,0.087601)`.
- `u=2, c=2` gives `A=1` and the same `Gamma_crit, varpi_crit` as `u=1,c=1` because `min(1/2,1/u)=1/2`; `u=2,c=1` (`A=2`) gives `varpi_crit in (0.087600,0.087601)`.

---

## 4. Theorem 3 - exact `n^{-2}` product optimizer and boundary threshold

Fix `K_0 >= 0`, `K_1 > 0`, `n_0 > 0` with `K_1 < n_0^2`, `a >= 0`, and put `u_0=1+a`, `u=u_0+m`, `n_l=n_0 2^l`, `x_l=K_1/n_l^2 = K_1/(n_0^2 4^l) in (0,1)`, `s=u_0/m`. The exact dyadic product and Cor. 102 objective of (1.3) are
\[
\Gamma(m)=\prod_{l\ge0}\Bigl(1+\frac{K_0}{n_l}\Bigr)\frac{1+s x_l}{1-x_l},\qquad
\Phi(m)=\frac{\min(1/2,\,1/(u_0+m))}{\Gamma(m)}.
\tag{4.1}
\]
Define, for `m>0`,
\[
T(m):=\sum_{l\ge0}\frac{s x_l}{1+s x_l}=\sum_{l\ge0}\frac{u_0 K_1}{m n_l^2+u_0K_1},
\tag{4.2}
\]
\[
\boxed{\ q_2(m):=\frac{u_0+m}{m}\,T(m)=u_0K_1\,\frac{u_0+m}{m}\sum_{l\ge0}\frac{1}{m n_l^2+u_0K_1}.\ }
\tag{4.3}
\]

**Theorem 3 (`PROVED`).**
1. *(Strict monotonicity and unique optimizer.)* For every `l`, the summand `f_l(m)=u_0K_1(u_0+m)/[m(m n_l^2+u_0K_1)]` is strictly decreasing in `m>0`, with derivative numerator `-[m^2 n_l^2+2u_0 m n_l^2+u_0^2K_1]<0`; the series converges locally uniformly since `f_l=O(n_l^{-2})`. Hence `q_2` is strictly decreasing, `q_2(0+)=+infinity`, `q_2(infinity)=0`, and there is a unique root `m_*` of `q_2(m_*)=1`. For `u>=2` (`m>=1-a` if `a<1`),
   \[
   \frac{d}{dm}\log\Phi(m)=\frac{q_2(m)-1}{u_0+m},
   \]
   so `Phi` increases on `(0,m_*)` and decreases on `(m_*,infinity)`. On `m<=1-a` (only if `a<1`, where `u<=2`), `Phi` is increasing (constant if `K_1=0`).
2. *(Boundary/interior dichotomy.)* If `0<=a<1`, boundary `m=1-a` (`u=2`) is the global maximizer iff `q_2(1-a) <= 1`, equivalently
   \[
   \boxed{\ \sum_{l\ge0}\frac{u_0K_1}{(1-a)n_0^2 4^l+u_0K_1}\le \frac{1-a}{2}.\ }
   \tag{4.4}
   \]
   Otherwise (and always for `a>=1`) the unique global maximizer is the interior root `m_*` of `q_2(m_*)=1`, with `u_* = u_0(1+1/s_*)` and `s_*` depending only on `K_1/n_0^2` (not on `a` or `K_0`). For `K_1=0`, `Gamma=G_0=prod_l(1+K_0/n_l)` is independent of `m`; the supremum is `1/(2G_0)` if `a<1` (any `m<=1-a`) and `1/(u_0G_0)` as `m->0+` if `a>=1`.
3. *(Exact boundary threshold.)* For `0<=a<1`, the left side of (4.4) is continuous and strictly increasing in `K_1` on `(0,n_0^2)`, from `0` to a value `>(1-a)/2`; hence there is a unique `K_1^{**}(a,n_0) in (0,n_0^2)` solving equality in (4.4). Boundary is optimal iff `K_1 <= K_1^{**}(a,n_0)`; for `K_1 > K_1^{**}(a,n_0)` the optimizer is interior.
4. *(Exact `n_0^2` scaling.)* Since `x_l` depends on `(K_1,n_0)` only through `K_1/n_0^2`,
   \[
   K_1^{**}(a,n_0)=n_0^2\,\kappa_*(a),\qquad \kappa_*(a):=K_1^{**}(a,1).
   \tag{4.5}
   \]
5. *(Strict dominance over the leading-exponent surrogate.)* The leading-exponent surrogate boundary threshold is
   \[
   K_1^*(a,n_0)=\frac{3n_0^2(1-a)^2}{8(1+a)}.
   \tag{4.6}
   \]
   For all `0<=a<1`, `n_0>0`, `K_1^{**}(a,n_0) > K_1^*(a,n_0)`. Proof: at `K_1=K_1^*`, the `l`-th term of (4.4) equals
   \[
   \frac{u_0K_1^*}{(1-a)n_0^2 4^l+u_0K_1^*}
   =\frac{3(1-a)}{8\cdot 4^l+3(1-a)}
   =(1-a)\,\frac{3}{8\cdot 4^l+3(1-a)}
   <(1-a)\,\frac{3}{8\cdot 4^l},
   \]
   so the sum is strictly less than `(1-a)(3/8) sum_l 4^{-l}=(1-a)/2`, which is exactly the right side of (4.4). Since the left side of (4.4) is strictly increasing in `K_1`, the exact threshold is strictly larger.
6. *(Target budgets.)* `Phi_max(K_1):=sup_m Phi(m;K_1)` is continuous and strictly decreasing in `K_1 in (0,n_0^2)` (each factor increases strictly in `K_1`). Therefore for every target `tau in (0,1/2)` there is a unique budget threshold `K_1^{tau}` with `Phi_max(K_1) >= tau` iff `K_1 <= K_1^{tau}`.

### 4.1 Certified thresholds and ratios (`n_0=2`; exact `Fraction` brackets)

| `a` | `K_1**(a,2)` certified bracket | leading `K_1*(a,2)` | ratio `K_1**/K_1*` certified bracket |
|---:|---|---:|---|
| `0` | `(2.083448863983, 2.083448864365)` | `1.5` | `(1.388965909, 1.388965910)` |
| `1/4` | `(0.858966148376, 0.858966156006)` | `0.675` | `(1.272542442, 1.272542453)` |
| `1/2` | `(0.292522682190, 0.292522686005)` | `0.25` | `(1.170090729, 1.170090744)` |
| `3/4` | `(0.057845357513, 0.057845357895)` | `0.053571428571...` | `(1.079780007, 1.079780014)` |
| `9/10` | `(0.008137442818, 0.008137442856)` | `0.007894736842...` | `(1.030742757, 1.030742762)` |

All brackets are certified by exact rational signs of `T(1-a)-(1-a)/2` (170-bit-scale bisection with exact geometric tails); the ratio bounds and strict `q_2(K_1^*)<1` are checked for every row. Scaling checks: the `n_0=4` bracket is exactly `4` times the `n_0=2` bracket at `a=0` and lies in `(8.3337,8.3339)`; for `a=1/2`, multiplying the `n_0=2` bracket by `9/4` gives a valid `n_0=3` bracket. Decimal threshold values (`NUMERICAL`): `2.08344886399`, `0.85896615082`, `0.29252268443`, `0.05784535766`, `0.00813744285`.

### 4.2 Certified benchmark and interior values (`n_0=2, a=0`)

- **Boundary benchmark `K_0=0, K_1=1`:** `q_2(1)<1`, so `m^*=1`, `u^*=2`. Certified `log Gamma(1) in (0.677658015,0.677658025)` (rounds to `0.67765802`) and `Phi(1) in (0.25390235,0.25390245)` (rounds to `0.2539024`); this independently confirms the prior-wave value.
- **Interior example `K_0=0, K_1=5/2`:** `q_2(1)>1`, so the optimizer is interior. Certified `m^* in (1.115642472267, 1.115642473221)` (rounds to `1.115642`), and at `m=1.115642`, `Phi(m) in (0.07615765, 0.07615775)` (rounds to `0.0761577`), independently confirming the prior-wave interior value.
- **Target budgets:** `Phi_max >= 1/4` iff `K_1 in (1.02208,1.02209)` (boundary regime; certified `Phi(lo)>1/4` and `Phi(hi)<1/4`, using boundary optimality at `hi`); `Phi_max >= 1/10` iff `K_1 in (2.20517,2.20518)` (interior regime; certified lower bound at `2.20517` via a simple rational `m` near `m^*`, and rigorous global upper bound `<1/10` at `2.20518` via a certified root bracket `(1.0344896,1.0344898)` and the unimodal rectangle bound). Thus a target rate `varpi>=1/10` allows `K_1` about `5.8%` above the exact boundary threshold `2.08345`, while `varpi>=1/4` requires `K_1 <= 1.02208`.

At the boundary threshold itself, `Phi_max(K_1^{**})` is (`NUMERICAL`) `0.111142` at `a=0`, `0.239486` at `a=0.25`, `0.345218` at `a=0.5`, `0.430686` at `a=0.75`, `0.473965` at `a=0.9`.

---

## 5. Audit of inherited constants

All inherited `n^{-2}` / no-margin constants quoted in the seeds were re-derived and checked with exact rational brackets (`checks.py`):

1. Prior-wave `n^{-2}` threshold `2.0834488640...` at `(a=0,n_0=2)`: confirmed, with tighter certified bracket `(2.083448863983, 2.083448864365)`.
2. Scaling `n_0=4`: `8.3337954...`: confirmed (`n_0^2` law and bracket `(8.3337,8.3339)`).
3. Benchmark at `K_1=1,n_0=2`: `log Gamma=0.67765802...`, `Phi=0.2539024...`: confirmed.
4. Interior `K_1=2.5`: `m^*=1.115642...`, `Phi=0.0761577...`: confirmed (using `min(1/2,1/u^*)=1/u^*` for `u^*=2.115642...>2`).
5. Leading-surrogate threshold formula `K_1^*=3n_0^2(1-a)^2/[8(1+a)]`: confirmed algebraically; the exact threshold is strictly larger for every `0<=a<1` (proof in Theorem 3(5)).
6. Prior-wave no-margin identity: `C_B^crit(n;1,c)` equals `1+K_no(n)/n` with `K_no(n)` of (1.4) exactly for all rational `(K_0,K_1,c,n)` tested; the ideal `c=1` value `Gamma_no=2.689914...`, `varpi_no=0.185880...` is confirmed (`Gamma in (2.6899135,2.6899145)`, `varpi in (0.1858795,0.1858805)`).
7. Prior-wave operator/Schur error wording (`beta <= beta_0/(1-kappa)`, not equality in general) is respected; all uses here are inequalities, and equality is asserted only on scalar blocks.
8. No erratum was found in the inherited constants listed above.

---

## 6. Scope for actual 4D SU(2) Wilson and the `(M3)` hypothesis

Every statement in Sections 2-4 is exact Hilbert-block algebra, scalar-block sharpness, or certified rational computation. Nothing here proves an actual 4D SU(2) Wilson estimate.

In the Wilson Cor. 102 chain, the measure-side inputs are `(M1)` `beta_0 <= 1+K_0/n`, `(M2)` `kappa <= K_1/n^2` (or `K_1/n`), `(M3)` a uniform margin bound on `alpha`, `(M4)` level/torus/tuning uniformity on intermediate non-Wilson laws, plus `(H1)` coarse `BP` on all tori and the separate diagonal-limit/regularity package; all remain `OPEN` for actual Wilson.

What Theorem 1-2 sharpen about `(M3)`:

- The fixed-margin hypothesis `alpha <= 1+a` (with `u=u_0+m`, `u_0=1+a`, `m>0` fixed) guarantees `delta_n >= m`, i.e. `d_n = n delta_n >= mn -> infinity`: it is **supercritical**, so the leakage enters at order `n^{-2}` and the closure is exactly the prior-wave `C_B**(n)` with exact product of Theorem 3. The Cor. 102 rate is then governed by the optimizer `Phi_max`.
- The sharp weakest algebraic margin for a level-uniform `1+K/n` closure is `delta_n ~ c/n` (**critical**), not merely `alpha<u`. At `delta_n=c/n` the effective constant is exactly `K_0+uK_1/c` and the exact product is `Gamma_crit(c)`. Any `delta_n = o(1/n)` fails every `1+K/n` closure by the explicit scalar blocks of Corollary 2A.
- For actual 4D SU(2) Wilson, the product-Haar/single-plaquette lower bound quoted in the prior wave, `alpha >= n/(n+1)+O(beta_W^2) > 1-1/n` at `beta_W=0`, implies that with `u=1` any bound `alpha <= 1-c/n` requires `c < n/(n+1) < 1`; in particular `c>=1` is impossible at `beta_W=0`. The critical regime `0<c<1` (or a fixed margin) requires new all-`f`, level-uniform Wilson operator bounds on `alpha`, `beta_0`, `kappa` and uniformity on intermediate laws; none is proved here. The exact constants `K_0+uK_1/c`, `K_1^{**}(a,n_0)`, and `K_1^{tau}` quantify precisely what different `(M1)-(M3)` budgets would buy once supplied.

---

## 7. Reproducibility and verification inventory

`checks.py` is pure Python 3 standard library, deterministic, reads no files, and uses exact `fractions.Fraction` arithmetic for every inequality:

- **S1 (56 checks):** exact scalar-block invariants, exact equality `C_B^min = C_B^env`, Gram frontier equality and strict failure below `C_B^env`, exact identity (2.3)-(2.4) on rational rows spanning fixed, critical and arbitrary margins; fixed-margin slice equals `C_B**(n)`; critical `u=1` slice equals `1+K_no(n)/n`.
- **S2 (25 checks):** phase-transition formulas for `theta=0,1/2,1,3/2,2`, exact excess formula, sharp ceiling inequalities at `n=10000`, critical-product brackets for `c=1,1/2`, and exact identity of critical product factors with prior-wave no-margin constants.
- **S3 (53 checks):** `q_2` term monotonicity, `T`-bracket consistency, certified threshold brackets for five `a` values, exact `n_0^2` scaling, strict dominance `K_1^{**}>K_1^*` for all five rows, boundary benchmark, interior `K_1=5/2`, and both target-budget brackets (`1/4` boundary, `1/10` interior with rigorous global upper bound).
- **S4 (13 checks):** seven re-checks of inherited prior-wave thresholds/benchmarks, four exact leading-threshold term identities, and two corruption tests (wrong `n^3` power formula, tampered `K_no`).

Exact enclosure methods: `log(1+t)` and `-log(1-x)` via the positive `atanh` series with explicit geometric remainder; `exp` via its Taylor series with explicit geometric remainder; infinite dyadic sums/products via exact geometric tails from level `L`; sign decisions by comparing exact rational interval endpoints. Run:

```sh
python3 checks.py > checks.log 2>&1
```

Result: **SUMMARY PASS=147 FAIL=0**. Exploratory float scripts `dev.py`, `dev2.py`, `dev3.py` were used only to locate brackets; all reported brackets and signs are re-proved in exact rational arithmetic by `checks.py`.

---

## 8. Credit and provenance

Read-only internal mathematical inputs: prior-wave SDPI Gram closure, optimizer, no-margin, exact-threshold, kernel-checked SharpGram core and statement-audit reports and dossiers. External credit state is as recorded in the prior-wave reports (no external 4D weak-coupling estimate was used; no unlicensed material was copied). All new proofs, code and certificates here are original and self-contained.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
