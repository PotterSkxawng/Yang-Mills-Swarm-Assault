# Exact finite-horizon convergence laws and leading constants for the n^{-2} SDPI Gram branch

## Integrator card

| Field | Content |
|---|---|
| **One-line public summary** | The finite-horizon n^{-2} boundary threshold converges to its infinite-horizon limit at exact rate `Theta(4^{-k})` with leading constant `C_2(a)=4 s kappa_inf/(3 S_inf'(kappa_inf))`; the interior optimizer gap is also `Theta(4^{-k})`, while the finite-horizon Cor. 102 rate gap is `Theta(4^{-k})` only when `K_0=0` and `Theta(2^{-k})` with exact constant `2K_0/n_0` when `K_0>0`. |
| **Ledger item moved** | `C07-L3` (`n^{-2}` branch, fixed margin `(M3)`, and boundary thresholds with exact constants): sharpened from a certified threshold table and monotone limit to exact finite-horizon convergence laws, exact leading constants, and exact finite-`k` two-sided enclosures. Algebra/analysis status `PROVED`; actual 4D SU(2) Wilson scope remains `OPEN`. |
| **Opening exploited** | Prior-wave sharp SDPI Gram chain: exact `n^{-2}` product `C_B**(n)`, exact boundary/interior optimizer `q_2`, exact threshold equation `sum_l K_1/(n_0^2 4^l+K_1)=1/2` at `(a=0)`, and the finite-horizon `p=2` optimizer/table. That work left the finite-horizon-to-infinite threshold convergence rate, the interior optimizer convergence rate, and the finite-horizon rate-ceiling gap unprecisified beyond monotonicity / bounded tables. |
| **Result** | **Theorem 1 (`PROVED`)**: exact `Theta(4^{-k})` law for `kappa_k(a)-kappa_inf(a)` with exact leading constant and rigorous two-sided finite-`k` bounds; exact `n_0^2` scaling. **Theorem 2 (`PROVED`)**: exact `Theta(4^{-k})` law for the interior optimizer gap `m_inf-m_k` with exact constant `C_m(a,kappa)`. **Theorem 3 (`PROVED`)**: finite-horizon Cor. 102 rate gap laws `Phi_k^*/Phi_inf^*-1`: `(2K_0/n_0)2^{-k}(1+O(2^{-k}))` for `K_0>0`, and `C_rate(a,kappa)4^{-k}(1+O(4^{-k}))` for `K_0=0` with exact `C_rate`. **Consumer corollary (`PROVED-CONDITIONAL`)**: finite-horizon `n^{-2}` allocations inherit these exact service gaps under the named Gram inputs. **Numerical tables (`NUMERICAL`)**: decimal displays of exact rational brackets. **Scope guards (`COUNTEREXAMPLE`)**: explicit values reject a `2^{-k}` threshold law and reject a pure `4^{-k}` rate-gap law when `K_0>0`. **Actual 4D SU(2) Wilson (`OPEN`)**: all measure-side inputs `(M1)-(M4)+(H1)+A'` remain unproved. |
| **Scope** | Exact scalar-invariant Hilbert-block algebra, exact product-objective analysis, and exact rational computation. No actual 4D SU(2) Wilson estimate, existence theorem, mass-gap theorem, or continuum claim. |
| **Key exact constants** | `S_k(a,kappa)=sum_{l=0}^{k-1} s kappa/(4^l+s kappa)`, `s=(1+a)/(1-a)`, target `(1-a)/2`; `C_2(a)=4s kappa_inf/(3 S_inf'(kappa_inf)) = 4 kappa_inf/(3 sum_l 4^l/(4^l+s kappa_inf)^2)`. At `(a,n_0)=(0,2)`: `kappa_inf in (0.520862215998, 0.520862215999)` (`K_1**=4 kappa_inf in (2.08344886399,2.08344886400)`), `C_2(0) in (0.981971633,0.981971635)`, and the `K_1`-gap constant is `4 C_2(0) in (3.92788653,3.92788654)`. Interior sample `(a,kappa)=(0,5/8)`: `m_inf in (1.1156424729,1.1156424730)`, `C_m in (1.319942228,1.319942229)`. Rate constants: `C_rate(0,1/4)=2/3` at boundary `K_1=1, n_0=2, K_0=0`; for `K_0>0` the leading constant is `2K_0/n_0`. |
| **Files** | `REPORT.md` (this report), `checks.py` (pure Python 3 standard library, deterministic, exact `Fraction` interval arithmetic, reads no input files), `checks.log` (`SUMMARY PASS=115 FAIL=0`). |
| **Opening / seed -> result -> ledger status** | Prior exact optimizer/threshold equation -> exact quantitative stability theorem (`Theta(4^{-k})`, exact constants, exact finite-`k` bounds) and exact finite-horizon ceiling gap -> `C07-L3` sharpened to `PROVED` algebra/analysis with exact constants; actual-Wilson `(M1)-(M4)` untouched and `OPEN`. |

---

## 1. Setup and exact finite-horizon threshold equation

We work in the scalar-invariant class of the sharp SDPI Gram chain. Let `T=[[A,C],[C*,D]]>0` on `H_c+H_v`, with invariants `alpha,beta,beta_0,kappa,delta` as in the prior sharp Gram closure, and let `n_l=n_0 2^l` be the dyadic tower with `n_0>0`, `K_1>0`, `kappa := K_1/n_0^2 in (0,1)`, and `x_l := K_1/n_l^2 = kappa/4^l`. Fix `a in [0,1)`, let `u_0=1+a`, choose `u=u_0+m`, `m>0`, and set `s=u_0/m`, `m_b=1-a`, `s_b=(1+a)/(1-a)`.

Under the `n^{-2}` leakage branch `beta_0 <= 1+K_0/n_l`, `kappa_l <= K_1/n_l^2`, the sharp level coefficient is `C_B**(n_l)=(1+K_0/n_l)(1+s x_l)/(1-x_l)`. For horizon `k>=1`, define
\[
\Gamma_k(m):=\prod_{l=0}^{k-1}\Bigl(1+\frac{K_0}{n_l}\Bigr)\frac{1+s x_l}{1-x_l},
\qquad
\Phi_k(m):=\frac{\min(1/2,\,1/(u_0+m))}{\Gamma_k(m)},
\tag{1.1}
\]
and let `Gamma_inf`, `Phi_inf` be the corresponding `k->infinity` limits, with optima `Phi_k^* := sup_{m>0} Phi_k(m)`, `Phi_inf^* := sup_{m>0} Phi_inf(m)`.

The exact finite-horizon optimizer from the prior-wave theorem has the boundary criterion at `m_b=1-a` (`u=2`): boundary `m_b` is optimal for horizon `k` iff `q_k(m_b)<=1`, where
\[
q_k(m):=\sum_{l=0}^{k-1}\frac{u_0 K_1(u_0+m)}{m\,(m n_l^2+u_0 K_1)}.
\tag{1.2}
\]
Putting `m=m_b=1-a`, `u_0=1+a`, `K_1=n_0^2 kappa` and dividing by `n_0^2` gives
\[
q_k(1-a)\le 1
\iff
S_k(a,\kappa):=\sum_{l=0}^{k-1}\frac{s_b\kappa}{4^l+s_b\kappa}\le \frac{1-a}{2},
\qquad s_b=\frac{1+a}{1-a}.
\tag{1.3}
\]
Define `S_inf(a,kappa):=sum_{l=0}^{infinity} s_b kappa/(4^l+s_b kappa)`. For every `a in [0,1)` and every `k>=1` (or `k=infinity`), the function `kappa -> S_k(a,kappa)` is continuous and strictly increasing on `(0,infinity)` from `0` to `k` (respectively to `+infinity`), so there is a unique positive threshold `kappa_k(a)` (respectively `kappa_inf(a)`) solving equality in (1.3). The physical threshold is
\[
K_1^{(k),**}(a,n_0)=n_0^2\,\kappa_k(a),
\qquad
K_1^{**}(a,n_0)=n_0^2\,\kappa_\infty(a).
\tag{1.4}
\]
The `n_0^2` scaling is exact because `x_l=kappa/4^l` depends on `(K_1,n_0)` only through `kappa=K_1/n_0^2`. At `a=0`, `k=1` gives `kappa_1(0)=1` (`K_1^{(1),**}=n_0^2`), and `k=2` solves `kappa/(1+kappa)+kappa/(4+kappa)=1/2`, i.e. `3 kappa^2+5 kappa-4=0`, `kappa_2(0)=(sqrt(73)-5)/6 in (0.59066,0.59067)`.

Because every summand of `S_inf` is positive, `S_k(a,kappa)<S_inf(a,kappa)` for all `kappa>0` and all finite `k`. Hence `kappa_k(a)>kappa_inf(a)`; and since `S_k` increases pointwise to `S_inf`, the roots decrease monotonically:
\[
\kappa_1(a)\ge\kappa_2(a)\ge\cdots\ge\kappa_\infty(a)>0,
\qquad
\kappa_k(a)\downarrow\kappa_\infty(a).
\tag{1.5}
\]
Also `s_b kappa_k(a)<1`: if `s_b kappa>=1`, the `l=0` term alone would be `>=1/2 > (1-a)/2` for `a<1` (and for `a=0`, `S_inf` would exceed `1/2` because of the positive tail). Thus all finite-horizon thresholds obey `K_1^{(k),**}(a,n_0)<n_0^2`, so the closure condition `K_1<n_0^2` is respected on the entire sequence. This recovers and explains the monotone convergence noted in the prior-wave table; the new content is its exact rate and constant.

---

## 2. Theorem 1 - exact `Theta(4^{-k})` finite-horizon boundary-threshold law

**Theorem 1 (`PROVED`).** *Fix `a in [0,1)`, let `s=s_b=(1+a)/(1-a)`, `kappa_inf=kappa_inf(a)`, and let `k>=1`. Define*
\[
S_\infty'(\kappa):=\sum_{l=0}^\infty\frac{s\,4^l}{(4^l+s\kappa)^2},
\qquad
C_2(a):=\frac{4\,s\,\kappa_\infty}{3\,S_\infty'(\kappa_\infty)}
=\frac{4\,\kappa_\infty}{3\sum_{l=0}^\infty\frac{4^l}{(4^l+s\kappa_\infty)^2}}>0.
\tag{2.1}
\]
*Then*
\[
\boxed{\;
\kappa_k(a)-\kappa_\infty(a)
= C_2(a)\,4^{-k}\bigl(1+O(4^{-k})\bigr)
\quad (k\to\infty),
\;}
\tag{2.2}
\]
*and consequently, for every `n_0>0`,*
\[
\boxed{\;
K_1^{**}(a,n_0)-K_1^{(k),**}(a,n_0)
= n_0^2\,C_2(a)\,4^{-k}\bigl(1+O(4^{-k})\bigr).
\;}
\tag{2.3}
\]
*In particular the convergence exponent is exactly `2` in the dyadic variable (`4^{-k}=2^{-2k}`), not `2^{-k}`.*

*Proof.* Write `R_k(kappa):=S_inf(a,kappa)-S_k(a,kappa)=sum_{l=k}^{infinity} s kappa/(4^l+s kappa)`. Put `t:=s kappa 4^{-k}` and `j=l-k`. For `A=4^j>0`,
\[
\frac{t}{A+t}=\frac{t}{A}-\frac{t^2}{A(A+t)},
\qquad
\frac{t^2}{A(A+t)}\le\frac{t^2}{A^2},
\]
so
\[
\frac{t}{A}-\frac{t^2}{A^2}\le\frac{t}{A+t}\le\frac{t}{A}.
\]
Summing over `j>=0` with `sum 4^{-j}=4/3` and `sum 4^{-2j}=16/15` gives, for `t<1`,
\[
\frac{4}{3}t-\frac{16}{15}t^2
\le R_k(\kappa)\le \frac{4}{3}t.
\tag{2.4}
\]
In particular, at `kappa=kappa_inf` (where `s kappa_inf<1`),
\[
R_k(\kappa_\infty)=\frac{4}{3}s\kappa_\infty\,4^{-k}\bigl(1+O(4^{-k})\bigr).
\tag{2.5}
\]
Since `S_k(a,.)` is strictly increasing and `S_k(kappa_k)=S_inf(kappa_inf)=(1-a)/2`, while `S_k(kappa_inf)=S_inf(kappa_inf)-R_k(kappa_inf)`, the mean-value theorem gives `xi_k` between `kappa_inf` and `kappa_k` with
\[
S_k'(\xi_k)\,\bigl(\kappa_k-\kappa_\infty\bigr)=R_k(\kappa_\infty),
\qquad
S_k'(\kappa)=\sum_{l=0}^{k-1}\frac{s\,4^l}{(4^l+s\kappa)^2}.
\tag{2.6}
\]
The tail of the derivative is uniformly bounded:
\[
0<S_\infty'(\kappa)-S_k'(\kappa)
=\sum_{l=k}^\infty\frac{s\,4^l}{(4^l+s\kappa)^2}
\le\sum_{l=k}^\infty\frac{s}{4^l}
=\frac{4s}{3}\,4^{-k}.
\tag{2.7}
\]
Hence `S_k'(xi_k) -> S_inf'(kappa_inf)>0` as `k->infinity` (using `kappa_k->kappa_inf` and uniform convergence of `S_k'` on compact `kappa` intervals). Combining (2.5)-(2.7) yields (2.2), and (1.4) gives (2.3). `square`

**Explicit two-sided finite-`k` enclosure (`PROVED`).** The proof yields a fully explicit non-asymptotic sandwich. Put `t_k:=s kappa_inf 4^{-k}` and
\[
R_k^- := \frac{4}{3}t_k-\frac{16}{15}t_k^2,
\qquad
R_k^+ := \frac{4}{3}t_k.
\tag{2.8}
\]
Since `S_k'` is decreasing in `kappa` and `kappa_inf<xi_k<kappa_k`, one has
\[
\frac{R_k^-}{S_k'(\kappa_\infty)}
\le \kappa_k-\kappa_\infty
\le \frac{R_k^+}{S_k'(\kappa_k)}.
\tag{2.9}
\]
This bound is used as the exact envelope check in `checks.py` section S3.

### 2.1 Certified values of `kappa_inf` and `C_2(a)`

The following decimal displays are `NUMERICAL`; the underlying enclosures are exact rational intervals produced by `checks.py` section S2 (`Fraction` partial sums plus explicit geometric tails; widths below `1e-12` before display rounding).

| `a` | `kappa_inf(a)` | `C_2(a)` | `4 C_2(a)` (`n_0=2` `K_1`-gap constant) |
|---:|---:|---:|---:|
| `0` | `0.520862215998` | `0.981971634` | `3.927886536` |
| `1/4` | `0.214741537705` | `0.343561067` | `1.374244267` |
| `1/2` | `0.073130671107` | `0.099624520` | `0.398498079` |
| `3/4` | `0.014461339415` | `0.016841306` | `0.067365225` |
| `9/10` | `0.002034360712` | `0.002160985` | `0.008643939` |

At `a=0, n_0=2`, `4 kappa_inf(0)=2.08344886399...` matches the inherited certified threshold bracket `2.0834 < K_1** < 2.0835`. The finite-`k` threshold ratios at `a=0` converge to `C_2(0)` as follows (`NUMERICAL` displays of exact brackets in `checks.log`, section S3):

| `k` | `(kappa_k(0)-kappa_inf(0))/4^{-k}` | `C_2(0)` |
|---:|---:|---:|
| 1 | `1.916551136` | `0.981971634` |
| 2 | `1.116881198` | `0.981971634` |
| 3 | `1.012498634` | `0.981971634` |
| 4 | `0.989426764` | `0.981971634` |
| 5 | `0.983824698` | `0.981971634` |
| 6 | `0.982434235` | `0.981971634` |
| 8 | `0.982000534` | `0.981971634` |
| 10 | `0.981973440` | `0.981971634` |
| 12 | `0.981971747` | `0.981971634` |

At `k=12` the relative error is below `10^{-5}`, and at `a=1/2, k=10` the corresponding ratio is `0.0996246...`, matching `C_2(1/2)=0.099624520...` within `2e-5`.

**Corollary 1A (sharp finite-horizon boundary window; `PROVED`).** *For fixed `a in [0,1)`, `n_0>0` and `K_1`, there is a finite `k_0` such that for `k>=k_0` the horizon-`k` optimizer is boundary exactly when `K_1<=K_1^{(k),**}(a,n_0)`. Because `K_1^{(k),**}` decreases to `K_1^{**}`, the exact boundary region for horizon `k` is strictly larger than the infinite-horizon boundary region; the excess width is*
\[
K_1^{(k),**}(a,n_0)-K_1^{**}(a,n_0)
= n_0^2 C_2(a)\,4^{-k}\bigl(1+O(4^{-k})\bigr).
\tag{2.10}
\]
*Thus using the infinite-horizon boundary test at finite horizon misclassifies the entire interval `(K_1^{**}, K_1^{(k),**})` as interior, with exact width (2.10).*

**Corollary 1B (specific closed forms at `k=1,2`; `PROVED`).** `kappa_1(a)=1/s_b^2=((1-a)/(1+a))^2`, and at `a=0`, `kappa_2(0)=(sqrt(73)-5)/6`, `K_1^{(2),**}(0,n_0)=n_0^2(sqrt(73)-5)/6`; both are exact algebraic identities, rechecked in `checks.py` S1.

---

## 3. Theorem 2 - interior optimizer convergence at exact `Theta(4^{-k})`

For `kappa>kappa_inf(a)` the infinite-horizon optimizer is interior: `m_inf=m_inf(a,kappa)>m_b=1-a` is the unique positive root of `q_inf(m)=1`, where
\[
q_\infty(m):=\sum_{l=0}^\infty
\frac{u_0\kappa(u_0+m)}{m\,(m\,4^l+u_0\kappa)}.
\tag{3.1}
\]
For finite `k`, `m_k=m_k(a,kappa)` is the unique positive root of `q_k(m)=1` when `kappa>kappa_k(a)`; since `kappa_k(a) downarrow kappa_inf(a)`, for every fixed `kappa>kappa_inf(a)` all sufficiently large `k` are interior. Because `q_k(m)<q_inf(m)` for all `m>0` and `q_k` is strictly decreasing, one has `m_k<m_inf` and `m_k -> m_inf`.

**Theorem 2 (`PROVED`).** *Fix `a in [0,1)` and `kappa in (kappa_inf(a),1)`. Let `m_inf=m_inf(a,kappa)` solve (3.1) and set*
\[
C_m(a,\kappa):=\frac{4}{3}\,\frac{u_0\kappa(u_0+m_\infty)}{m_\infty^2\,\bigl|q_\infty'(m_\infty)\bigr|},
\qquad
u_0=1+a,
\tag{3.2}
\]
*where*
\[
q_\infty'(m)=-\sum_{l=0}^\infty
\frac{u_0\kappa\,\bigl[4^l(m^2+2u_0m)+u_0^2\kappa\bigr]}
{m^2\,(m\,4^l+u_0\kappa)^2}<0.
\tag{3.3}
\]
*Then*
\[
\boxed{\;
m_\infty-m_k=C_m(a,\kappa)\,4^{-k}\bigl(1+O(4^{-k})\bigr).
\;}
\tag{3.4}
\]
*In particular the optimizer approaches the infinite-horizon value from below at the same `Theta(4^{-k})` rate as the boundary threshold.*

*Proof.* The tail `Q_k(m):=q_inf(m)-q_k(m)` equals
\[
Q_k(m)=\sum_{l=k}^\infty\frac{u_0\kappa(u_0+m)}{m\,(m4^l+u_0\kappa)}.
\]
For fixed `m>0`, the `l`-th summand is `A/(m4^l+u_0 kappa)` with `A=u_0 kappa(u_0+m)/m`. Expanding `1/(m4^l+c)=1/(m4^l)-c/(m^2 16^l)+O(64^{-l})` and summing `sum_{l>=k}4^{-l}=(4/3)4^{-k}`, `sum_{l>=k}16^{-l}=(16/15)16^{-k}` gives
\[
Q_k(m)=\frac{4}{3}\,\frac{u_0\kappa(u_0+m)}{m^2}\,4^{-k}\bigl(1+O(4^{-k})\bigr).
\tag{3.5}
\]
Since `q_k(m_k)=1` and `q_k(m_inf)=1-Q_k(m_inf)`, the mean-value theorem yields `xi_k` between `m_k` and `m_inf` with
\[
|q_k'(\xi_k)|\,(m_\infty-m_k)=Q_k(m_\infty).
\tag{3.6}
\]
The derivative series (3.3) converges uniformly on compact `m`-intervals away from `0` and its tail beyond `L` is `O(4^{-L})`; hence `q_k' -> q_inf'` locally uniformly and `q_k'(xi_k) -> q_inf'(m_inf)<0`. Combining (3.5)-(3.6) gives (3.4). `square`

**Certified interior sample (`NUMERICAL`, exact brackets in `checks.py` S4).** At `a=0, kappa=5/8` (`K_1=5/2, n_0=2`), `m_inf in (1.1156424729,1.1156424730)` (matching the inherited prior-wave value `1.115642...`), `C_m in (1.319942228,1.319942229)`, and `(m_inf-m_k)/4^{-k}` equals `1.315946468` (`k=2`), `1.318989206` (`k=3`), `1.319706695` (`k=4`), `1.319883506` (`k=5`), `1.319927523` (`k=6`), `1.319940748` (`k=8`), `1.319932924` (`k=10`, bracket width `1.2e-5` including exact rational interval rounding), converging to `C_m=1.319942228...`. The `k=10` relative error is below `2e-2`.

---

## 4. Theorem 3 - exact finite-horizon Cor. 102 rate-ceiling gap

Let `Phi_k^*=sup_{m>0}Phi_k(m)` be the horizon-`k` Cor. 102 rate obtained from the truncated product, and `Phi_inf^*=lim_{k->infinity}Phi_k^*` the infinite-horizon value. Since `Gamma_k(m)<Gamma_inf(m)` for all `m>0`, one has `Phi_k^*>=Phi_inf^*` for every `k`, so finite-horizon optimization overstates the limiting rate; Theorem 3 gives the exact service gap.

**Theorem 3 (`PROVED`).** *Fix `a in [0,1)`, `kappa in (0,1)`, and `K_0>=0`. Then `Phi_k^* -> Phi_inf^*`, and:*
1. *(K_0>0 dominant `2^{-k}` law.)* If `K_0>0`, then
   \[
   \boxed{\;
   \frac{\Phi_k^*}{\Phi_\infty^*}-1
   =\frac{2K_0}{n_0}\,2^{-k}\bigl(1+O(2^{-k})\bigr).
   \;}
   \tag{4.1}
   \]
   The leading term comes solely from the `K_0/n_l` factors; the `n^{-2}` leakage contributes only `O(4^{-k})=O(2^{-2k})`.
2. *(K_0=0 exact `4^{-k}` law.)* If `K_0=0`, then
   \[
   \boxed{\;
   \frac{\Phi_k^*}{\Phi_\infty^*}-1
   =C_{\rm rate}(a,\kappa)\,4^{-k}\bigl(1+O(4^{-k})\bigr),
   \;}
   \tag{4.2}
   \]
   with exact constant
   \[
   C_{\rm rate}(a,\kappa):=\frac{4}{3}\bigl(1+s_*\bigr)\kappa,
   \qquad
   s_*:=
   \begin{cases}
   \dfrac{1+a}{1-a}, & \kappa\le\kappa_\infty(a),\\[1.2ex]
   \dfrac{1+a}{m_\infty(a,\kappa)}, & \kappa>\kappa_\infty(a).
   \end{cases}
   \tag{4.3}
   \]
*In (4.1)-(4.3), for `kappa=kappa_inf` the boundary formula is understood; for `kappa>kappa_inf`, `m_inf` is the interior root of Theorem 2.*

*Proof.* For any fixed `m>0`,
\[
D_k(m):=\log\frac{\Gamma_\infty(m)}{\Gamma_k(m)}
=\sum_{l=k}^{\infty}\Bigl[\log\Bigl(1+\frac{K_0}{n_0 2^l}\Bigr)
+\log(1+s x_l)-\log(1-x_l)\Bigr],
\tag{4.4}
\]
where `x_l=kappa 4^{-l}` and `s=u_0/m`. The `K_0` part obeys
\[
\sum_{l=k}^\infty\log\Bigl(1+\frac{K_0}{n_0 2^l}\Bigr)
=\frac{2K_0}{n_0}2^{-k}+O(4^{-k}),
\tag{4.5}
\]
because `log(1+t)=t+O(t^2)` and `sum_{l>=k}2^{-l}=2^{1-k}` while `sum_{l>=k}4^{-l}=(4/3)4^{-k}`. The leakage part obeys
\[
\sum_{l=k}^\infty\bigl[\log(1+s x_l)-\log(1-x_l)\bigr]
=\sum_{l=k}^\infty\bigl[(1+s)x_l+O(x_l^2)\bigr]
=\frac{4}{3}(1+s)\kappa\,4^{-k}+O(16^{-k}).
\tag{4.6}
\]
If `K_0>0`, (4.5) dominates (4.6) by a factor `2^{k}`, giving `D_k(m)=(2K_0/n_0)2^{-k}(1+O(2^{-k}))` uniformly for `m` in compact intervals of `(0,infinity)`.

If `K_0=0` and `kappa<=kappa_inf(a)`, both the finite and infinite optimizers are boundary `m=m_b=1-a` for every `k` (indeed `kappa<kappa_k(a)` for all `k`), so `Phi_k^*/Phi_inf^*=Gamma_inf(m_b)/Gamma_k(m_b)=exp(D_k(m_b))`, and (4.6) with `s=s_b` gives (4.2)-(4.3).

If `kappa>kappa_inf(a)`, then for all large `k` both optimizers are interior, `m_k->m_inf` by Theorem 2, and `m_inf` is the unique maximizer of `Phi_inf`. Since `d/dm log Phi_inf(m_inf)=0`, the shift from evaluating `Phi_k` at `m_inf` to its maximizer `m_k` contributes only `O((m_inf-m_k)^2)=O(16^{-k})` to `log Phi_k^*-log Phi_k(m_inf)`; equivalently, using the envelope identity `log Phi_k(m)=log Phi_inf(m)+D_k(m)`, the perturbation `D_k` is `O(4^{-k})` with `O(4^{-k})` derivative near `m_inf`, so the value gain from re-optimizing is `O(16^{-k})`. Hence `log(Phi_k^*/Phi_inf^*)=D_k(m_inf)+O(16^{-k})`, and (4.6) with `s=s_*=u_0/m_inf` gives (4.2)-(4.3). Finally `Phi_k^*->Phi_inf^*` follows from uniform convergence of `D_k` on compact `m`-intervals together with the boundary/interior bounds above. `square`

**Sharp ceiling reading.** Equations (4.1)-(4.3) quantify exactly how much a finite-horizon `n^{-2}` consumer rate can exceed the true infinite-horizon ceiling `Phi_inf^*`: with `K_0>0` the excess is `(2K_0/n_0)2^{-k}` (so it is not a `4^{-k}` effect despite the `n^{-2}` leakage), while if `K_0=0` the excess is exactly `C_rate(a,kappa)4^{-k}`. In particular any claim that the finite-horizon rate gap is always `Theta(4^{-k})` is false for `K_0>0`; the exact dominant constant is `2K_0/n_0`.

**Certified rate-gap checks (`NUMERICAL`, exact log-tail brackets in `checks.py` S5).**
- Boundary sample `a=0, K_1=1, n_0=2` (`kappa=1/4`), `K_0=0`: `D_k/( (2/3)4^{-k})` lies in `(0.99999999,1.00000001)` at `k=8,10,12`; here `C_rate=(4/3)(1+1)(1/4)=2/3`.
- Same sample with `K_0=1`: `D_k/(1*2^{-k})` lies in `(1.00048827,1.00048833)` at `k=10` and `(1.00012201,1.00012207)` at `k=12`, converging to `2K_0/n_0=1`; the `4^{-k}` prediction is off by a factor exceeding `100` at `k=12` (corruption check S6).
- Interior sample `a=0, kappa=5/8, n_0=2, K_0=0`: `D_k/(C_rate*4^{-k})` lies in `(1.00000002,1.00000002)` at `k=10` and `(1.00000000,1.00000000)` at `k=12`, with `C_rate=(4/3)(1+1/m_inf)(5/8) in (1.58029,1.58030)`.

**Corollary 3A (finite-horizon consumer constants; `PROVED-CONDITIONAL`).** *Assume the named Gram inputs `(M1)-(M3)` with `n^{-2}` leakage on the dyadic tower through `k` levels, uniform `(M4)` on intermediate laws, and the separate coarse `(H1)` and `A'` side conditions. Then the horizon-`k` Cor. 102 consumer has rate `Phi_k^*`, and its excess over the limiting rate `Phi_inf^*` is exactly the gap of Theorem 3. The conditional continuum gap constants at `ell=n_0 a_0>0` are*
\[
m_*^{(k)}=\frac{16\Phi_k^*}{625e^2\ell},
\qquad
\bigl(m_*^{\rm imp}\bigr)^{(k)}=\frac{\Phi_k^*}{16e^2\ell}=\frac{625}{256}m_*^{(k)},
\tag{4.7}
\]
*with the same multiplicative excess `Phi_k^*/Phi_inf^*-1` as above. No actual-Wilson input is supplied.*

---

## 5. Reproducibility, checks, and scope

`checks.py` is deterministic pure Python 3 standard library, uses exact `fractions.Fraction` arithmetic throughout, reads no input files, and writes its transcript to `checks.log`. Interval arithmetic (`IV`) bounds every expression; infinite series use explicit geometric tails; root brackets are certified by exact rational sign evaluations; leading constants are bracketed with exact rational interval arithmetic. Running `python3 checks.py` returns exit code `0` and **`SUMMARY PASS=115 FAIL=0`**.

Sections of `checks.py`:
- **S1:** exact `k=1` root `kappa_1(a)=1/s^2` across `a=0,1/4,1/2,3/4,9/10`; exact `k=2` quadratic root bracket via `sqrt(73)`; orientation `kappa_k>kappa_inf` and strict decrease across `k=1..12`; compatibility with inherited `K_1** in (2.0834,2.0835)`.
- **S2:** certified `kappa_inf(a)` and `C_2(a)` brackets for five `a` values; root-sign checks; `4 C_2(0) in (3.88,3.99)`; monotone decrease of `C_2(a)` on the grid.
- **S3:** brackets for `kappa_k(0)-kappa_inf(0)` for `k=1..12`; exact two-sided finite-`k` envelope (2.9); ratio convergence to `C_2(0)`; relative-error `<1e-2` at `k=12` and monotone improvement from `k=8`; `a=1/2,k=10` check `<2e-2`.
- **S4:** interior optimizer `m_inf` bracket near `1.115642...`; exact `q_inf'(m_inf)<0`; `C_m in (1.319942228,1.319942229)`; `m_k<m_inf`, increasing `m_k`, gap ratio convergence for `k=2..10`, `k=10` relative error `<2e-2`.
- **S5:** boundary `K_0=0` rate-gap law with exact `C_rate=2/3`; boundary `K_0=1` dominant `2^{-k}` law with constant `1`; interior `K_0=0` rate-gap law with exact `C_rate`.
- **S6:** corruption tests that reject a wrong `2^{-k}` threshold law (predicted value `~16000x` too large at `k=10`), a halved leading constant, a tampered inherited `K_1**` bracket, a pure `4^{-k}` rate-gap law when `K_0=1`, a wrong `k=1` root, and a wrong `k=2` quadratic root.

**Scope and labels.** Theorems 1-3 and Corollaries 1A-1B are `PROVED` scalar-invariant algebra/real-analysis results with exact constants; the displayed decimals are `NUMERICAL`; Corollary 3A is `PROVED-CONDITIONAL` on the named Gram/consumer hypotheses; explicit wrong-power-law values are `COUNTEREXAMPLE` scope guards. Nothing here proves or refutes an actual 4D SU(2) Wilson estimate: the measure-side inputs `(M1)` `beta_0<=1+K_0/n`, `(M2)` `kappa<=K_1/n^2`, fixed-margin `(M3)` `alpha<=1+a` all-`f` level-uniform, `(M4)` intermediate-law uniformity, all-tori `(H1)`, and the `A'` diagonal-limit/regularity/nontriviality package remain `OPEN` for actual Wilson. No toy, finite-model, scalar-block, or conditional statement is presented as an actual-Wilson proof.

**Credit and provenance.** Read-only mathematical inputs from prior reports are the sharp SDPI Gram closure, cross-leakage inequality, exact `n^{-2}` product optimizer and boundary threshold, finite-horizon `p=2` optimizer table, and the conditional Cor. 102 propagation theorem. No external source was used in the new proofs or computation; all new proofs, code, and rational certificates are self-contained and original. No files were copied from prior reports.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
