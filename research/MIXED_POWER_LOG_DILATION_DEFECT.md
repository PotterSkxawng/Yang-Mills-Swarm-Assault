# Mixed power-log two-weight theorem for the dilation defect: no logarithm is lost below p=4, and one is lost at p=4

## Integrator card

- **Ledger item moved:** C15-L1, "Actual-Wilson `(R_p)` `p < 4` or log-defect `b > 1`; prove or refute" (exact rational computation and certified-table lane; operator/target-reduction core).
- **Exact claims and labels:**
  1. **PROVED (exact operator theory on doubling-closed side classes).** For the mixed power-log weights `w_{p,b}(S)=S^p/[log_2(2S)]^b`, set `alpha=2^{p-4}` and
     \[
     K_p(c,b):=\sup_{L\ge 1}\frac1{16}\sum_{m\ge0}\alpha^m\frac{L^c}{(L+m)^b}.
     \]
     For every `0<=p<4` and `b>0`: `K_p(c,b)<infinity` iff `c<=b`; for `c<=b`, `K_p(c,b)<=1/(16-2^p)`; for `c=b`, `K_p(b,b)=1/(16-2^p)` exactly (supremum approached as `L->infinity`, not attained when `b>0`). At `p=4`: `K_4(c,b)<infinity` iff `b>1` and `c<=b-1`, with exact norm `zeta(b)/16` (attained at `L=1`). Thus **no logarithm is lost below `p=4`**, while **exactly one logarithm is lost at `p=4`**.
  2. **PROVED (exact formula and threshold interpolation).** At `c=0`, `K_p(0,b)=Li_b(alpha)/(16 alpha)` for `alpha=2^{p-4} in (0,1)` and `b>0`; in particular `K_p(0,1)=-log(1-alpha)/(16 alpha)`. As `p->4` (`alpha->1`), `K_p(0,b)` tends to `zeta(b)/16` for `b>1` and diverges for `0<b<=1`, recovering the `p=4` threshold.
  3. **PROVED (converse mixed norm and round trip).** For the forward mixed weight comparison residual-to-defect, the exact cross-weight operator norm is `M(b,c)=sup_{L>=1}[16 L^{b-c}+2^p L^b/(L+1)^c]`. For `b,c>=0` it is finite iff `c>=b`; at `c=b` it equals `16+2^p` (supremum at `L->infinity`). Hence for `0<=p<4`, `b>=0`, same-log defect and residual bounds round-trip with exact constant `(16+2^p)/(16-2^p)`, i.e. `17/15, 9/7, 5/3, 3` at `p=0,1,2,3`, independent of `b`.
  4. **PROVED-CONDITIONAL (target-reduction constants, certified table).** The prior reduction `(R_p) => (L_b^D)` with sharp constant `(16+2^p) c_p^*(b)` is extended to fractional exponents (`p=7/2, 15/4`) with certified rational enclosures; all inherited exact values are reproduced (0 mismatches).
  5. **PROVED (certified rational computation).** Pure-stdlib exact rational check suite: **561 PASS / 0 FAIL** (exit 0), including exact `Fraction` interval arithmetic, integer-root bracketing for rational powers, Euler-transformed `eta`/`zeta` enclosures, and 11 corruption/negative controls.
  6. **ERRATUM (last-digit display precision only).** The prior displayed sample brackets `c_0^*(3) in [1.009122626436235,1.009122626436236]` and `c_3^*(1) in [1.061475690846086,1.061475690846087]` round their lower endpoints slightly above the true values `1.009122626436234899...` and `1.061475690846085977...`; widened certified brackets are `[1.009122626436234,1.009122626436235]` and `[1.061475690846085,1.061475690846086]`. Formula and constants are unchanged.
- **Scope:** every positive theorem is exact weighted-sequence operator algebra or exact rational arithmetic (locally convex weighted sup spaces on doubling-closed side classes `S subset [1,infinity)`). The target-reduction table is operator-theory comparison arithmetic. Nothing here proves or refutes actual 4D SU(2) Wilson `(R_p)` (`p<4`), `(L_b^D)` (`b>1`), `(UPT)`, `(R_0)`, `E`, or a mass gap: these remain **OPEN**. No finite-model or toy statement is presented as an actual-Wilson theorem.
- **Constants certified:** `1/(16-2^p) = 1/15,1/14,1/12,1/8` and `16+2^p = 17,18,20,24`; `(16+2^p)/(16-2^p)=17/15,9/7,5/3,3`; `zeta(b)/16` for `b=3/2,2,5/2,3,7/2,4,5,6` (for example `0.163273459292843, 0.102808379178014, 0.0838429535781823, 0.0751285564474746, 0.070420866707316, 0.0676452021069461, 0.0648079846964606, 0.0635839413740281`); `K_p(0,b)` rational enclosures for `p=0,1,2,3` and `b=1,3/2,2,5/2,3,4` plus `p=7/2`; `c_p^*(b)` enclosures for `p in {0,1,2,3,7/2,15/4}`, `b=1..6`.
- **Files:** `REPORT.md` (this file), `checks.py`, `checks.log`, `CLAIM.md`.
- **One-line public summary:** The mixed power-log two-weight inversion theorem shows that subquartic power weights invert the dilation defect with no logarithmic loss and exact constant `1/(16-2^p)`, whereas at the critical exponent `p=4` exactly one logarithm is lost with exact norm `zeta(b)/16`, certified by a 561-check exact rational suite.
- **Opening exploited:** the prior C15 target-reduction theorem (`(R_p) => (L_b^D)` with sharp constant `(16+2^p) c_p^*(b)`) and its complete absolute-log two-weight theorem at `p=4` (`K(w_c,w_b)<infinity` iff `b>1, c<=b-1`, exact norm `zeta(b)/16`, one-log loss); the exact weighted dilation-operator theorem (`||T||=16+R(w)`, `||T^{-1}||=K(w)`); the earlier power/log constants and errata.
- **Ledger status change:** C15-L1 moves from "pointwise defect vs summability dichotomy and absolute-log threshold at `p=4`" to a complete mixed power-log two-weight phase diagram: lossless subquartic inversion with exact norm `1/(16-2^p)` for `c<=b`, one-log loss at `p=4` with `zeta(b)/16` for `b>1, c<=b-1`, exact `c=0` polylog formula, exact converse/round-trip constants, and certified rational tables for fractional target-reduction constants. Actual-Wilson C15-L1 stays **OPEN**.
- **Reproducibility:** `python3 checks.py > checks.log` (pure Python 3 standard library only, deterministic, reads no files); `checks.log` records `SUMMARY: PASS=561 FAIL=0` and exit code 0.

---

## 1. Setting and targets

Let `S` be a side class contained in `[1,infinity)` and closed under `S -> 2S` (for example `[1,infinity)` or the positive integers). For `r` and `S in S`, let `Z_r(S)>0`, assume the pressure `F_r:=lim_{S->infinity} S^{-4} log Z_r(S)` exists, and put

    G_r(S) := log Z_r(S) - F_r S^4 = o(S^4),
    rho_{N,K}(S) := G_N(S) - G_K(S),
    D_r(S) := 16 log Z_r(S) - log Z_r(2S),        (T rho)(S) := 16 rho(S) - rho(2S).

Because `16 F_r S^4 - F_r (2S)^4 = 0`, the exact dilation-defect identity is

    D_N(S) - D_K(S) = 16 rho_{N,K}(S) - rho_{N,K}(2S) = (T rho_{N,K})(S).    (1.1)

For `0<=p<=4` and real `b`, define the mixed power-log weight

    L(S) := log_2(2S) >= 1,        w_{p,b}(S) := S^p / L(S)^b.              (1.2)

For a rate sequence `x_K>0` (the applications use `x_K=L_0^{-gamma K}` with fixed constants; only positivity is needed here), consider the weighted bounds, uniform in `N>=K` and `S in S`:

- `(R_p^{[c]})`: there is `C_R<infinity` with `|rho_{N,K}(S)| <= C_R w_{p,c}(S) x_K`;
- `(D_p^{[b]})`: there is `C_D<infinity` with `|D_N(S)-D_K(S)| <= C_D w_{p,b}(S) x_K`.

The pure power target `(R_p)` is `(R_p^{[0]})`; the absolute-log defect target `(L_b^D)` is `(D_4^{[b]})`; the mixed target `(D_p^{[b]})` with `0<=p<4` and `b>0` lies between the two arms of the campaign disjunction.

On a doubling orbit `S_j=2^j S_0`, set `rho_j=rho_{N,K}(S_j)` and `delta_j=(D_N-D_K)(S_j)`. Iterating `rho_j=delta_j/16+rho_{j+1}/16` gives, for every integer `M>=1`,

    rho_j = sum_{m=0}^{M-1} 16^{-(m+1)} delta_{j+m} + 16^{-M} rho_{j+M}.     (1.3)

The canonical condition `rho_{j+M}=o(S_{j+M}^4)=o(16^M S_j^4)` kills the last term as `M->infinity` for fixed `S_j`. Hence the canonical inverse series is

    rho_{N,K}(S) = sum_{m>=0} 16^{-(m+1)} (D_N-D_K)(2^m S).                 (1.4)

## 2. Main theorem: mixed power-log two-weight classification

Put `alpha := 2^{p-4}`, so `0<alpha<1` for `0<=p<4` and `alpha=1` for `p=4`. For `L>=1` define the row ratio and transfer constant

    R_{p,c,b}(L) := (1/16) sum_{m>=0} alpha^m L^c/(L+m)^b,
    K_p(c,b) := sup_{L>=1} R_{p,c,b}(L).                                    (2.1)

Because `L(2^m S)=L(S)+m` and `(2^m S)^p=2^{mp} S^p`, the canonical series (1.4) gives, whenever `K_p(c,b)<infinity`,

    (D_p^{[b]}) with constant C_D  ==>  (R_p^{[c]}) with exact constant C_D K_p(c,b).   (2.2)

Moreover `L(S)` ranges over all of `[1,infinity)` on `S=[1,infinity)`, so the supremum over `S` is exactly (2.1), and `K_p(c,b)` is the exact cross-weight norm of `T^{-1}: X_{w_{p,b}} -> X_{w_{p,c}}`. For `0<=p<4` every `w_{p,c}(S)=S^p/L(S)^c` satisfies `w_{p,c}=o(S^4)`, so the extremal data `delta(S)=w_{p,b}(S)x_K` produce a canonical solution and the norm is sharp in the canonical class. At `p=4` the same holds for `c>0`; for `c<=0` the weight `w_{4,c}` exceeds `S^4` and the bound is weaker than the canonical `o(S^4)` condition, while the weighted-space norm remains `zeta(b)/16`.

> **Theorem 1 (mixed power-log two-weight theorem; PROVED in the operator class above).**
>
> **(A) Subquartic region `0<=p<4` (lossless logs).** Let `b>0` and `c in R`. Then
> \[
> K_p(c,b)<\infty \iff c\le b.
> \]
> If `c<=b`, then `K_p(c,b) <= 1/(16-2^p)`. If `c=b`, then
> \[
> K_p(b,b)=\frac{1}{16-2^p},
> \]
> the supremum being approached as `L->infinity` (not attained when `b>0`). If `c>b`, then `K_p(c,b)=infinity`.
>
> **(B) Critical region `p=4` (one-log loss).** Let `b>0` and `c in R`. Then
> \[
> K_4(c,b)<\infty \iff b>1 \text{ and } c\le b-1,
> \]
> and in that case `K_4(c,b)=zeta(b)/16`, attained at `L=1`.
>
> **(C) Axis `c=0` and interpolation to `p=4`.** For `0<=p<4`, `b>0`,
> \[
> K_p(0,b)=\frac{Li_b(\alpha)}{16\alpha},\qquad \alpha=2^{p-4},
> \]
> where `Li_b(z)=sum_{k>=1} z^k/k^b` is the polylogarithm; in particular `K_p(0,1)=-log(1-\alpha)/(16\alpha)`. As `p->4` (`alpha->1`),
> \[
> \lim_{p\to 4} K_p(0,b)=\begin{cases}\zeta(b)/16,& b>1,\\ +\infty,& 0<b\le 1,\end{cases}
> \]
> so the `p=4` logarithmic threshold `b>1` is exactly the convergence threshold of the `c=0` mixed formula.
>
> **(D) Converse mixed norm and round trip.** For `b,c>=0` and `0<=p<=4`, the exact norm of `T: X_{w_{p,c}} -> X_{w_{p,b}}` is
> \[
> M_p(b,c):=\sup_{L\ge1}\left[16 L^{b-c}+\frac{2^p L^b}{(L+1)^c}\right].
> \]
> It is finite iff `c>=b`; at `c=b` it equals `16+2^p` (supremum as `L->infinity`, attained when `b=0`). Consequently, for `0<=p<4`, `b>=0`, same-log defect and residual bounds are equivalent with exact round-trip constant
> \[
> \frac{16+2^p}{16-2^p}\in\left\{\frac{17}{15},\frac{9}{7},\frac{5}{3},3\right\}\quad(p=0,1,2,3),
> \]
> independent of `b`.

## 3. Proof

### 3.1 Reduction to the row ratio (equation 2.1)

Insert (1.4): for `delta=(D_N-D_K)` bounded by `C_D w_{p,b} x_K`,

    |rho_{N,K}(S)| <= C_D x_K sum_{m>=0}16^{-(m+1)} w_{p,b}(2^m S).

Now `w_{p,b}(2^m S)=(2^m S)^p/(L+m)^b = alpha^m 16^m? ` directly:

    16^{-(m+1)} w_{p,b}(2^m S)
      = 16^{-(m+1)} 2^{mp} S^p (L+m)^{-b}
      = w_{p,c}(S) * (1/16) alpha^m L^c/(L+m)^b,

with `alpha=2^{p-4}`. Summing gives `|rho_{N,K}(S)| <= C_D x_K w_{p,c}(S) R_{p,c,b}(L(S)) <= C_D K_p(c,b) x_K w_{p,c}(S)`, proving (2.2). Sharpness in the weighted spaces follows by taking `delta(S)=w_{p,b}(S)x_K`: then `rho(S)=x_K sum_m 16^{-(m+1)}w_{p,b}(2^m S)` gives the row ratio exactly at every `L(S)`, and for `p<4` this `rho` is `o(S^4)` because `w_{p,c}=o(S^4)` whenever `K_p(c,b)<infinity`.

### 3.2 Proof of (A): `0<=p<4`

Here `0<alpha<1` and `b>0`. For every `L>=1`, `m>=0`, and `c<=b`:

- if `0<=c<=b`, then `L^c <= L^b <= (L+m)^b`, so `L^c/(L+m)^b <= 1`;
- if `c<0`, then `L^c < 1` and `(L+m)^b >= 1`, so again `L^c/(L+m)^b <= 1`.

Therefore `R_{p,c,b}(L) <= (1/16) sum_{m>=0} alpha^m = 1/(16-2^p)`, proving the uniform upper bound and `K_p(c,b)<=1/(16-2^p)`.

For `c=b`, `R_{p,b,b}(L)=(1/16)sum_{m>=0} alpha^m (L/(L+m))^b`. Since `b>0`, each factor `(L/(L+m))^b` is strictly increasing in `L` and tends to `1` as `L->infinity`; dominated convergence (dominated by `alpha^m`) gives

    lim_{L->infinity} R_{p,b,b}(L) = (1/16) sum_{m>=0} alpha^m = 1/(16-2^p).

The supremum equals the limit and is not attained at finite `L` because every term with `m>=1` is strictly below `alpha^m`.

For `c>b`, the `m=0` term alone gives `R_{p,c,b}(L) >= (1/16) L^{c-b} -> infinity` as `L->infinity`; hence `K_p(c,b)=infinity`. This proves (A).

### 3.3 Proof of (B): `p=4`

Now `alpha=1` and `R_{4,c,b}(L)=(1/16) L^c sum_{m>=0}(L+m)^{-b}`.

If `b<=1`, the series `sum_{m>=0}(L+m)^{-b}` diverges for every `L>=1` (integral test), so `K_4(c,b)=infinity` for every `c`.

Assume `b>1`. Define `h_b(L):=L^{b-1} sum_{m>=0}(L+m)^{-b}` for `L>=1`.

**Monotonicity lemma (prior C15 absolute-log report; proof rechecked).** `h_b` is strictly decreasing on `[1,infinity)`, `h_b(1)=zeta(b)`, and `lim_{L->infinity}h_b(L)=1/(b-1)`.

*Proof.* Start from `sum_{m>=0}(L+m)^{-b} = Gamma(b)^{-1} int_0^infinity t^{b-1}e^{-Lt}/(1-e^{-t}) dt`. Substituting `u=Lt` and multiplying by `L^{b-1}` gives

    h_b(L) = Gamma(b)^{-1} int_0^infinity u^{b-2} e^{-u} phi(u/L) du,
    phi(x) := x/(1-e^{-x}).

For `x>0`, `phi'(x) = [1-e^{-x}-xe^{-x}]/(1-e^{-x})^2 > 0` (numerator `e^x-1-x>0`), so `phi` is strictly increasing. As `L` increases, `u/L` decreases, so the integrand decreases pointwise; dominated convergence gives strict decrease in `L` and the limit `phi(0)=1`, hence `lim h_b(L)=Gamma(b)^{-1}int_0^infinity u^{b-2}e^{-u}du=1/(b-1)`. At `L=1`, `h_b(1)=zeta(b)`. End proof.

If `c<=b-1`, then `L^c <= L^{b-1}` for `L>=1`, so

    R_{4,c,b}(L) <= (1/16) L^{b-1} sum_{m>=0}(L+m)^{-b} = h_b(L)/16 <= zeta(b)/16,

with equality at `L=1` (since `1^c=1`). Hence `K_4(c,b)=zeta(b)/16`, attained at `L=1`.

If `c>b-1`, put `eta:=c+1-b>0`. Integral comparison for the decreasing function `x -> (L+x)^{-b}` gives

    sum_{m>=0}(L+m)^{-b} >= int_0^infinity (L+x)^{-b} dx = L^{1-b}/(b-1),

so

    R_{4,c,b}(L) >= (1/16) L^c L^{1-b}/(b-1) = L^eta/(16(b-1)) -> infinity,

and `K_4(c,b)=infinity`. This proves (B).

### 3.4 Proof of (C): `c=0` polylog formula and limit

For `c=0`, every term `(L+m)^{-b}` is decreasing in `L>=1`, so `R_{p,0,b}(L)` is maximized at `L=1`:

    K_p(0,b)=R_{p,0,b}(1)=(1/16)sum_{m>=0} alpha^m/(m+1)^b
            =(1/(16 alpha)) sum_{k>=1} alpha^k/k^b
            = Li_b(alpha)/(16 alpha).

For `b=1`, `Li_1(alpha)=-log(1-alpha)`. Since `alpha=2^{p-4}->1^-` as `p->4^-`: if `b>1`, monotone convergence gives `Li_b(alpha)->zeta(b)` and `alpha->1`, so `K_p(0,b)->zeta(b)/16`; if `0<b<=1`, `Li_b(alpha)->infinity` (harmonic divergence for `b=1`, integral comparison for `b<1`). This proves (C).

### 3.5 Proof of (D): converse mixed norm and round trip

For `f in X_{w_{p,c}}` and `L=L(S)>=1`,

    16 w_{p,c}(S) = 16 S^p/L^c,
    w_{p,c}(2S) = (2S)^p/L(2S)^c = 2^p S^p/(L+1)^c.

Hence

    |(Tf)(S)|/w_{p,b}(S) <= ||f||_{w_{p,c}} [16 L^{b-c} + 2^p L^b/(L+1)^c],

giving `||T|| <= M_p(b,c)`. Choosing at each `S` the signs `f(S)=+w_{p,c}(S)`, `f(2S)=-w_{p,c}(2S)` (and zero elsewhere) attains the row value `16 w_{p,c}(S)/w_{p,b}(S)+w_{p,c}(2S)/w_{p,b}(S)`, so the norm equals the displayed supremum.

For `b,c>=0` and `L>=1`: if `c<b`, the first term `16 L^{b-c}->infinity`, so `M_p=infinity`. If `c>=b`, then `L^{b-c}<=1` and `L^b/(L+1)^c = L^{b-c}(L/(L+1))^c <=1`, so `M_p<=16+2^p`. At `c=b`, the expression is `16+2^p(L/(L+1))^b`, which increases to `16+2^p` as `L->infinity` (and equals `16+2^p` at every `L` when `b=0`); hence `M_p(b,b)=16+2^p`.

Combining `M_p(b,b)=16+2^p` with Theorem 1(A) at `c=b` gives the round-trip product `(16+2^p)/(16-2^p)` for `p<4` and `b>=0`. At `p=0,1,2,3` these are `17/15, 18/14=9/7, 20/12=5/3, 24/8=3`. This proves (D).

## 4. Relation to the C15-L1 target reduction and certified fractional table

The prior C15 target-reduction theorem proves, for `0<=p<4` and every `b>0`,

    (R_p) => (L_b^D) with sharp constant (16+2^p) c_p^*(b),
    c_p^*(b) := sup_{S>=1} S^{p-4}[log_2(2S)]^b
              = max(1, 2^{4-p} e^{-b} [b/((4-p) log 2)]^b),       (4.1)

and that `(L_b^D)` for some `b>1` does not imply any `(R_p)`, so the actual-Wilson disjunction `(R_p) for some p<4 OR (L_b^D) for some b>1` is equivalent to `(L_b^D)` for some `b>1`. The mixed theorem here adds the exact same-power log bookkeeping behind this asymmetry:

- for every `p<4`, a defect bound with log exponent `b>0` inverts to a residual bound with the **same** log exponent `b` and exact constant `1/(16-2^p)`, independent of `b` (Theorem 1(A));
- at `p=4`, the defect bound `(D_4^{[b]})=(L_b^D)` inverts to residual weight `w_{4,c}` iff `b>1` and `c<=b-1`, so exactly one logarithm is lost, with exact norm `zeta(b)/16` (Theorem 1(B));
- the exact norm `1/(16-2^p)` blows up as `p->4^-` and the `c=0` row converges to `zeta(b)/16` only for `b>1` (Theorem 1(C)), so the critical exponent `p=4` is the unique point where logarithmic summability is load-bearing.

The certified target-reduction table extends (4.1) to fractional `p` with exact rational enclosures (integer-root bracketing for `2^q` and rational powers; the decision comparisons use exact `Fraction` intervals, never floats). Sample certified decimal renderings:

| `p \ b` | 1 | 2 | 3 | 4 | 6 |
|---|---:|---:|---:|---:|---:|
| 0 | 1 (boundary) | 1 (boundary) | 1.00912262643623 | 1.26952194020127 | 4.07331390074226 |
| 1 | 1 (boundary) | 1 (boundary) | 1.19599718688739 | 2.00615812772546 | 11.4432741683404 |
| 2 | 1 (boundary) | 1.12673064225718 | 2.01824525287247 | 5.07808776080507 | 65.1730224118761 |
| 3 | 1.06147569084609 | 2.25346128451435 | 8.07298101148988 | 40.6247020864405 | 2085.53671718004 |
| 7/2 | 1.50115331812389 | 6.37375102168578 | 45.6676769409178 | 459.616037264086 | 94380.6179284182 |
| 15/4 | 2.52462888791319 | 21.4386575434211 | 307.21428666066 | 6183.83165005581 | 5079316.69026799 |

These values display `c_p^*(b)`; the sharp forward constant is `(16+2^p) c_p^*(b)` (for example `16+2^{7/2}` is certified in `(27,28)`). The blow-up along `p=7/2,15/4 -> 4` is visible and matches `c_p^*(b) ~ (4-p)^{-b}` for fixed `b` as `p->4`.

**Precision erratum to prior displayed sample brackets.** The prior C15 target-reduction report listed `c_0^*(3) in [1.009122626436235,1.009122626436236]` and `c_3^*(1) in [1.061475690846086,1.061475690846087]`. The exact certified values are

    c_0^*(3) = 1.009122626436234899549...,
    c_3^*(1) = 1.061475690846085977066...,

so the displayed lower endpoints are roundings above the true values by less than `3e-17`. Correct widened certified brackets are `c_0^*(3) in [1.009122626436234,1.009122626436235]` and `c_3^*(1) in [1.061475690846085,1.061475690846086]`. This is a last-digit display issue only; the exact formula, all inequality thresholds and all other tested sample values are unaffected.

## 5. Certified exact computation and reproducibility

`checks.py` is pure Python 3 stdlib (`fractions`, `math`, `sys`), deterministic, reads no files. Run from its directory:

    python3 checks.py > checks.log
    tail -1 checks.log       # SUMMARY: PASS=561 FAIL=0

Every PASS/FAIL decision uses exact rational arithmetic:

- **Rational powers.** `rpow_pos(x,e,bits)` encloses `x^e` for rational `x>0, e` by exact integer `d`-th root bracketing (fast `isqrt` path for denominator 2); integer exponents are exact `Fraction` powers.
- **Transcendentals.** `ln 2` by the atanh series `2 sum 3^{-(2k+1)}/(2k+1)` with exact geometric tail (`width < 1e-40`); `e` by the factorial series with exact geometric tail (`width < 1e-100`); `zeta(b)` for rational `b>1` by the Euler-transformed alternating eta series `eta(b)=sum_k Delta^k a_0/2^{k+1}` with completely-monotone remainder bound `Delta^{K+1}a_0/2^{K+1}` and exact division by `1-2^{1-b}` (`K=52`, `bits=170`).
- **Mixed row ratios.** `mixed_R_bounds(p,b,c,L)` certifies `R_{p,c,b}(L)` for `p<4` with dynamic geometric tail in `alpha<1`; `mixed_R4_bounds` gives convex integral tail bounds at `p=4`. The strict analytic bounds `R(L)<=1/(16-2^p)` and `h_b(L)<=zeta(b)` are also checked numerically against the certified `zeta(b)` intervals.

Section coverage and verdict counts:

- **S0:** rational-power brackets, `ln 2`, `e`, Euler `zeta(2), zeta(3)`, inherited `zeta(2,3,4)/16` brackets.
- **S1 (p<4):** exact `alpha=2^{p-4}` and `C_p=1/(16-2^p)` for `p=0,1,2,3`; upper bound `R(L)<=C_p` over 13 `(p,b,c)` samples x 5 `L` values; boundary approach `R(2^26)>C_p-1e-6` and strict finite-`L` gap; fractional `p=7/2` bracket `C_{7/2} in (0.2133,0.2135)` and approach at `L=2^40`; `c=0` monotonicity samples and exact series check of `-log(1-alpha)/(16 alpha)`; divergence lower bounds `(1/16)L^{c-b}>1000` for `c>b` including `c=b+1/4` at `p=7/2`.
- **S2 (p=4):** certified `zeta(b)/16` for `b=3/2,2,5/2,3,7/2,4,5,6` (width `<1e-13`); inherited brackets match for `b=2,3,4`; `h_b(L)<=zeta(b)` convex-midpoint bound for `b` in the table and `L=2,4,10`; divergence lower bounds `(1/16)L^{c+1-b}/(b-1)>100` for `c>b-1`; harmonic lower bound `H_{2^n}>=1+n/2` for `n=1..12` and `b=1/2` integral lower bound.
- **S3 (converse):** exact bounds `16+2^p(L/(L+1))^b <= 16+2^p` and approach at `L=2^20` for `p=0..3`, `b=1,2,3/2`; exact round-trip fractions `17/15,9/7,5/3,3`; divergence `16L^{b-c}>1e5` for `c<b`.
- **S4 (target-reduction table):** `c_p^*(b)` certified intervals for `p in {0,1,2,3,7/2,15/4}`, `b=1..6`; boundary/interior regime flags; inherited sample values matched within display precision; the two last-digit display errata certified; `c_0^*(1)=1` and sharp constant `17`; monotone blow-up `c_{15/4}^*>c_{7/2}^*>c_3^*` at `b=2`; forward `16+2^{7/2} in (27,28)`.
- **S5 (certified table):** for `p=0,1,2,3`, `b=1,3/2,2,5/2,3,4`: exact boundary `K_p(b,b)=1/(16-2^p)` and certified `K_p(0,b)=Li_b(alpha)/(16 alpha)` brackets (width `<1e-12`, all strictly below boundary); `p=7/2` `c=0` brackets; `p=4` `zeta(b)/16` table. Sample exact table values:

| `p` | `b` | `K_p(0,b)=Li_b(alpha)/(16 alpha)` | `K_p(b,b)=1/(16-2^p)` |
|---:|---:|---:|---:|
| 0 | 1 | 0.0645385211375712 | 1/15 |
| 0 | 2 | 0.0635046827929383 | 1/15 |
| 0 | 3 | 0.062997569830628 | 1/15 |
| 1 | 1 | 0.0667656963122613 | 1/14 |
| 1 | 2 | 0.0645699300549767 | 1/14 |
| 1 | 3 | 0.0635147704896743 | 1/14 |
| 2 | 1 | 0.0719205181129452 | 1/12 |
| 2 | 2 | 0.0669131597706832 | 1/12 |
| 2 | 3 | 0.0646153489491433 | 1/12 |
| 3 | 1 | 0.0866433975699932 | 1/8 |
| 3 | 2 | 0.0727800658081266 | 1/8 |
| 3 | 3 | 0.067151649201005 | 1/8 |
| 7/2 | 1 | 0.108536222000921 | 0.2133...0.2135 (bracket) |
| 7/2 | 2 | 0.0796962179636097 | 0.2133...0.2135 (bracket) |
| 7/2 | 3 | 0.0697481008627078 | 0.2133...0.2135 (bracket) |

All values are decimal renderings of exact certified `Fraction` intervals from `checks.py`; the full log lists all 24 integer-`p` rows plus the fractional rows and `zeta` brackets.

- **S6 (corruption/negative controls):** each of the following deliberately false assertions is rejected: `K_2(b,b)=zeta(2)/16`; `K_2(b-1,b)=infinity`; finite `L=2^20` attains `C_p`; `p=4, c=b=2` has finite norm above `zeta(2)/16` (it is `zeta(2)/16` at `L=1`, so the check exposes the `L=1`-only trap and verifies blow-up at `L=2^20`); `p=4, c=0, b=3/2` exceeds `1`; harmonic `b=1` bounded by `1/4`; `alpha(p=3)=alpha(p=4)`; `c_0^*(1)>1`; `c_0^*(3)<1`; `K_3(0,1)>=1/8`; converse norm `>17` at `p=0, b=c=1`.

The `checks.py` script is the reproducibility artifact; `checks.log` records every PASS and the final `SUMMARY: PASS=561 FAIL=0`.

## 6. Opening -> result -> ledger status change

- **Opening exploited:** prior C15 target-reduction theorem (`(R_p)=>(L_b^D)` with `(16+2^p)c_p^*(b)`) and absolute-log two-weight theorem at `p=4` (`K(w_c,w_b)` finite iff `b>1, c<=b-1`, norm `zeta(b)/16`); weighted dilation-operator theorem (`||T||=16+R(w)`, `||T^{-1}||=K(w)`); exact power/log constants and prior errata.
- **Result:** mixed power-log two-weight Theorem 1: (A) for `0<=p<4`, `K_p(c,b)<infinity` iff `c<=b`, with exact boundary norm `1/(16-2^p)` and no log loss; (B) for `p=4`, `K_4(c,b)<infinity` iff `b>1, c<=b-1`, norm `zeta(b)/16`; (C) exact `c=0` formula `Li_b(2^{p-4})/(16*2^{p-4})` and limit to the `p=4` threshold; (D) exact converse norm `M_p(b,c)` and log-independent round trip `(16+2^p)/(16-2^p)`; certified rational tables extending `c_p^*(b)` to fractional `p=7/2,15/4` and `zeta(b)/16` to fractional `b`; two last-digit display errata.
- **Ledger status change (C15-L1):** adds the complete mixed power-log two-weight classification and certified exact table to the C15-L1 operator/target-reduction row; `PROVED` in the weighted-sequence operator class, `PROVED-CONDITIONAL` for target-reduction constants, `OPEN` for actual 4D SU(2) Wilson. No actual-Wilson input is created or claimed; the actual-Wilson disjunction remains `OPEN`, and its only available Smith-type terminal estimate remains volume-exponential as audited previously.

## 7. Credits, scope, and limits

No external source was fetched or copied; all inputs are prior C15 internal reports and exact standard identities (`atanh` series, factorial series, Euler alternating-series transform, polylogarithm and zeta definitions). The proofs of (A), (C), (D) and the `p=4` upper/lower arguments are new here; (B) restates the prior absolute-log two-weight theorem with a self-contained monotonicity proof. The mixed theorem is exact operator algebra on weighted side functions; it does not assert anything about actual 4D SU(2) Wilson measures beyond the conditional target-reduction dictionary. Actual-Wilson `(R_p)` (`p<4`), `(L_b^D)` (`b>1`), `(UPT)`, `(R_0)`, `(CB0)/(CB1)`, seed `E`, and the mass gap remain **OPEN**.

*End of report.*

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
