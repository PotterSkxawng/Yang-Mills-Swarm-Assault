# General-leakage finite-horizon convergence laws for the SDPI Gram optimizer

## Integrator card

| Field | Content |
|---|---|
| **Exact claims / labels** | `PROVED` algebra/analysis: for every geometric leakage profile `M=2^p>1` (`p>0`) on the dyadic tower `n_l=2^l n_0`, every `a in [0,1)`, every finite horizon `k>=1`, the finite-horizon boundary threshold `kappa_k(a,M)` and interior optimizer `m_k(a,M;kappa)` converge to their infinite-horizon limits with exact exponent `r^k` (`r=1/M=2^{-p}`) and explicit leading constants `C_M(a)`, `C_{m,M}(a,kappa)`, plus a proved second-order boundary constant `D_M(a)` and exact two-sided finite-`k` sandwich. `PROVED` rate-gap phase law: `Phi_k^*/Phi_inf^*-1` has exact leading term `C_rate(M) r^k` for `K_0=0`, a `K_0`-dominated `(2K_0/n_0)2^{-k}` law for `M>2,K_0>0`, an additive `2[K_0/n_0+(1+s_*)kappa]2^{-k}` law at `M=2`, and a leakage-dominated `C_rate(M)r^k` law for `M<2` even when `K_0>0`. `PROVED` exact closed forms `kappa_1(0)=1`, `kappa_2(0)=(sqrt(33)-3)/6` (`p=1`), `kappa_2(0)=(sqrt(73)-5)/6` (`p=2`). `NUMERICAL` displays of exact rational enclosures: threshold tables `p=1,2,3` to `k=12` (recovering and certifying inherited brackets), constants `C_M(a)` on an `a,M` grid, interior constants and rate-gap ratios. `ERRATUM` (non-load-bearing display bracket): the inherited `p=2, a=0, kappa=5/8` statement `m_inf in (1.1156424729,1.1156424730)` is not an enclosure; exact evaluation gives `q_inf(1.1156424729)<1`, hence `m_inf<1.1156424729`; certified corrected enclosure `(1.11564247286,1.11564247287)`. `PROVED-CONDITIONAL` finite-horizon consumer corollary under the named Gram inputs. `COUNTEREXAMPLE`/scope guards against pure `2^{-2k}`, pure `2^{-k}`, leakage-only, or `K_0`-only rate-gap readings outside their phases. `OPEN`: actual 4D SU(2) Wilson `(M1)-(M4)`, all-tori `(H1)`, diagonal-limit/regularity/nontriviality. |
| **Scope** | Exact scalar-frontier Hilbert-block/product algebra, one-dimensional real analysis, exact rational computation, and conditional propagation. No actual 4D SU(2) Wilson estimate, existence theorem, mass-gap theorem, or continuum claim is proved. |
| **Constants** | At `a=0`: `M=2 (p=1)`: `kappa_inf=0.297086897282...`, `C_M=0.416023703783...`, second-order `D_M=0.584114260...`; `M=4 (p=2)`: `kappa_inf=0.520862215998...`, `C_M=0.981971633937...`, `D_M=1.893907941...`; `M=8 (p=3)`: `kappa_inf=0.690231819959...`, `C_M=1.666025618463...`, `D_M=4.286013920...`; `M=4/3 (p=log_2(4/3)<1)`: `kappa_inf=0.134375356395...`, `C_M=0.155030281856...`, `D_M=0.178880223...`. Thresholds at `n_0=2` (`K_1=n_0^p kappa`): `p=1`: `2, 0.9148542155, 0.7203295959, 0.6511801435, 0.6213685899, 0.6074661579, 0.6007462603, 0.5974419040, ..., 0.5943770008` (`k=1..12`); `p=2`: `4, 2.3626691635, 2.1467300286, 2.0989086572, 2.0872919292, 2.0844082724, 2.0836886314, 2.0835088005, ..., 2.0834490981`; `p=3`: `8, 5.7388462609, 5.5480176989, 5.5251105610, ...`. Interior samples: `(M=4,a=0,kappa=5/8)`: `m_inf=1.115642472866...`, `C_m=1.319942228519...`; `(M=2,a=0,kappa=1/2)`: `m_inf=1.400063625031...`, `C_m=1.379287948969...`. Rate-gap constants: `p=1` interior benchmark `C_rate=1.71425325401...` (`K_0=0`) and additive total `2.71425325401...` (`K_0=1`); `p=2` boundary `K_0=0` gives `2/3` exactly and `K_0=1` gives `2^{-k}` coefficient `1`; `M=4/3` leakage coefficient `2.79426404786...` for both `K_0=0,1`. |
| **Files** | `CLAIM.md`, `REPORT.md`, `checks.py` (pure Python 3 standard library, deterministic, reads no files), `checks.log` (`SUMMARY PASS=175 FAIL=0`), `explore.py` (exploratory Decimal bisection only; no certified claim depends on it). |
| **One-line public summary** | Exact finite-horizon convergence laws and sharp constants for every leakage power `p>0` in the SDPI Gram optimizer, including the `K_0`-versus-leakage phase competition, certified rational tables, and one corrected inherited display bracket; actual Wilson inputs remain open. |
| **Opening exploited** | The prior-wave `p=2` finite-horizon convergence theorem proved `Theta(4^{-k})` threshold/interior laws and the `2^{-k}` vs `4^{-k}` rate-gap split only for `p=2`; the general-`p` infinite-horizon phase diagram existed only at infinity, and the finite-horizon `p=1` table was displayed only as decimal brackets `k<=8`. No general-`p` finite-horizon convergence law, `p=1` additive rate constant, or `p<1` leakage-dominance phase had been proved or certified. |
| **Result / ledger item moved** | Opening -> general-profile finite-horizon theorem (thresholds, interior optimizer, two-sided sandwich, second-order constant, rate-gap phase diagram) with exact rational certificates and erratum E1 -> C07-L3 moves from "`n^{-2}` finite-horizon asymptotics only" to "complete `p>0` finite-horizon asymptotics with exact constants and phase boundaries"; C07-L2 gains general-geometric-profile finite-horizon optimizer stability; C07-L7 gains scope-guard counterexamples; actual-Wilson leaves remain `OPEN`. |

---

## 0. Opening exploited -> result -> ledger status change

**Opening.** In the sharp SDPI Gram product chain the dyadic leakage bound is `kappa_l <= K_1/n_l^p = kappa/M^l` with `M=2^p`, `n_l=2^l n_0`, `kappa=K_1/n_0^p`, and the per-level closure is `C_{B,l}(m)=(1+K_0/n_l)(1+s x_l)/(1-x_l)`, `x_l=kappa/M^l`, `s=(1+a)/m`, `u_0=1+a`. The prior `p=2` report analyzed `M=4` finite-horizon convergence at infinite horizon and finite horizon, while the general-`p` phase diagram was proved only for the infinite-horizon product optimizer; the `p=1` finite-horizon threshold values were known only as decimal brackets for `k<=8`. Thus three genuinely open computational/analytic targets existed: (i) the exact `Theta(2^{-pk})` finite-horizon threshold and interior-optimizer laws for general `p>0` (including the exact leading constants and finite-`k` enclosures); (ii) the `p=1` tie where the `K_0` tail and leakage tail have the same `2^{-k}` order and add, and the `p<1` regime where leakage dominates even when `K_0>0`; (iii) an independent certified recheck of the inherited `p=1` and `p=2` finite tables and constants.

**Result.**

1. **Theorem 1 (`PROVED`)** gives the general-profile boundary-threshold law
   `kappa_k(a,M) = kappa_inf(a,M) + a_1 r^k + a_2 r^{2k} + O(r^{3k})`, `r=1/M=2^{-p}`,
   with exact `a_1=C_M(a)` and exact second-order `a_2=D_M(a)` (Section 2), plus the two-sided finite-`k` sandwich (Section 2.3). In particular the convergence exponent is exactly `2^{-pk}`, with `p=2` recovering `Theta(4^{-k})` and `p=1` giving `Theta(2^{-k})` with a different constant.
2. **Theorem 2 (`PROVED`)** gives the interior optimizer law `m_inf(a,M;kappa)-m_k(a,M;kappa)=C_{m,M}(a,kappa)r^k(1+O(r^k))` for every `kappa>kappa_inf(a,M)` (Section 3).
3. **Theorem 3 (`PROVED`)** gives the complete finite-horizon rate-gap phase diagram: leakage `r^k` dominates for `p<1` even with `K_0>0`; `K_0` and leakage add at `p=1`; `K_0`-`2^{-k}` dominates for `p>1,K_0>0`; and `K_0=0` is always leakage `r^k` dominated. Exact coefficients are displayed in Section 4.
4. **Certified computation (Sections 5-6).** `checks.py` produces 175 exact-rational checks with 0 failures: k=1/k=2 closed-form sign checks; finite threshold tables `p=1` (`k=1..12`), `p=2` (`k=1..12`), `p=3` (`k=1..10`), with strict monotonicity and containment of every inherited finite table bracket; a grid of `kappa_inf`, `C_M(a)`, and second-order `D_M(a)` brackets; finite-`k` two-sided sandwich certificates; interior `m_inf`/`C_m` brackets and finite-`k` gap ratios; rate-gap convergence checks in all four phases; and corruption/guard tests.
5. **Erratum E1 (non-load-bearing display bracket).** The inherited `p=2,a=0,kappa=5/8` printed claim `m_inf in (1.1156424729,1.1156424730)` is not an exact rational enclosure: exact evaluation gives `q_inf(1.1156424729)<1`, and since `q_inf` is strictly decreasing with unique root `m_inf`, the true root satisfies `m_inf<1.1156424729`. Our certified corrected enclosure is `(1.11564247286,1.11564247287)`. The inherited `C_m in (1.319942228,1.319942229)` bracket is confirmed. All theorems and constants are unaffected; the inherited report's own coarse `m_k` ratio rows are consistent with our tighter certified ratios.

**Ledger change.** `C07-L3` moves from `p=2`-only finite-horizon asymptotics to complete `p>0` finite-horizon threshold/interior convergence laws with exact constants and phase boundaries; `C07-L2` gains finite-horizon stability of the general-geometric-profile optimizer; `C07-L7` gains explicit phase-competition counterexamples; actual 4D SU(2) Wilson `(M1)-(M4)+(H1)+A'` remains `OPEN` with the same failing leaves.

---

## 1. Setup and exact equations

Fix a dyadic tower `n_l=2^l n_0`, `l>=0`, a leakage exponent `p>0`, and put

`M := 2^p > 1`, `r := 1/M = 2^{-p}`, `kappa := K_1/n_0^p in (0,1)`, `x_l := kappa/M^l = kappa r^l`.

Fix `a in [0,1)`, `u_0=1+a`, `m>0`, `u=u_0+m`, `s=u_0/m`. Under the level-uniform scalar bounds `alpha<=1+a`, `beta_0<=1+K_0/n_l`, `kappa_l<=K_1/n_l^p`, the sharp level closure is

`C_{B,l}(m)=(1+K_0/n_l)(1+s x_l)/(1-x_l)`,

and the finite-horizon product and Cor. 102 objective are

`Gamma_k(m)=prod_{l=0}^{k-1} C_{B,l}(m)`, `Phi_k(m)=min(1/2,1/(u_0+m))/Gamma_k(m)`.

The stationarity function is

`q_k(m)=((u_0+m)/m) sum_{l=0}^{k-1} u_0 kappa/(m M^l+u_0 kappa)`,

with `q_inf` obtained by summing `l>=0`. At the boundary `m_b=1-a`, `u=2`, `s_b=(1+a)/(1-a)`, and `q_k(m_b)=1` is equivalent to the exact threshold equation

`S_{k,M}(a,kappa) := sum_{l=0}^{k-1} s_b kappa/(M^l+s_b kappa) = T(a) := (1-a)/2`.

Let `kappa_k(a,M)` and `kappa_inf(a,M)` be the unique positive solutions of `S_{k,M}=T` and `S_{inf,M}=T` respectively, where `S_{inf,M}=sum_{l>=0}`. For `p=2` (`M=4`), `p=1` (`M=2`) this is exactly the prior threshold equation; for general `M=2^p` it is the same product with `x_l=kappa/M^l`. The physical threshold is

`K_1^{(k),**}(a,n_0,p)=n_0^p kappa_k(a,2^p)`, `K_1^{**}(a,n_0,p)=n_0^p kappa_inf(a,2^p)`.

The infinite-horizon optimizer has boundary `m_b` for `kappa<=kappa_inf(a,M)` and unique interior root `m_inf=m_inf(a,M;kappa)>m_b` of `q_inf(m)=1` for `kappa>kappa_inf(a,M)`. For finite `k`, `m_k` is boundary or the unique root of `q_k(m)=1`, with `m_k<m_inf` and `m_k -> m_inf`.

---

## 2. Theorem 1: general-profile threshold law (`PROVED`)

Let `s=s_b=(1+a)/(1-a)`, `kappa_inf=kappa_inf(a,M)`, and define

`S_inf'(kappa)=sum_{l>=0} s M^l/(M^l+s kappa)^2 > 0`, `S_inf''(kappa)=sum_{l>=0} -2 s^2 M^l/(M^l+s kappa)^3 < 0`.

Set `A := S_inf'(kappa_inf)`, `S'' := S_inf''(kappa_inf)`, and

`a_1 = C_M(a) := [s kappa_inf/(1-r)]/A`,

`A_2 := -s^2 kappa_inf^2/(1-r^2)`, `H_1 := s/(1-r)`,

`a_2 = D_M(a) := [A_2 + H_1 a_1 - (1/2) S'' a_1^2]/A`.

**Theorem 1.** For every `a in [0,1)`, every `M>1`, and every finite `k>=1`,

`kappa_k(a,M)-kappa_inf(a,M) = a_1 r^k + a_2 r^{2k} + O(r^{3k})` as `k->infinity`.

Consequently `K_1^{(k),**}(a,n_0,p)-K_1^{**}(a,n_0,p) = n_0^p a_1 r^k(1+O(r^k))`, with exact exponent `2^{-pk}`.

**Proof.** Write `R_k(kappa)=S_{inf,M}(kappa)-S_{k,M}(kappa)=sum_{l>=k} s kappa/(M^l+s kappa)`. With `j=l-k`, `r=1/M`, `t=s kappa r^k`, the tail terms are `t r^j/(1+t r^j)`. Since `t<1` on the threshold sequence (`s kappa_inf<1` and `s kappa_k<1` by the same first-term argument as in the `p=2` case),

`t r^j/(1+t r^j) = t r^j - t^2 r^{2j} + t^3 r^{3j}/(1+t r^j)`,

so summing over `j>=0` gives

`R_k(kappa_inf)= t/(1-r) - t^2/(1-r^2) + O(t^3) = A_1 r^k + A_2 r^{2k} + O(r^{3k})`,

where `A_1=s kappa_inf/(1-r)` and `A_2=-s^2 kappa_inf^2/(1-r^2)`. Also

`H_k := S_inf'(kappa_inf)-S_k'(kappa_inf) = sum_{l>=k} s r^l/(1+s kappa_inf r^l)^2 = H_1 r^k + O(r^{2k})`.

Substituting `kappa_k=kappa_inf+delta` into `S_k(kappa_k)=S_inf(kappa_inf)` gives `S_inf(kappa_inf+delta)-R_k(kappa_inf+delta)=S_inf(kappa_inf)`. Expand to order `r^{2k}`:

`A delta + (1/2) S'' delta^2 - R_k(kappa_inf) - H_k delta = O(r^{3k})`.

Writing `delta=a_1 r^k+a_2 r^{2k}+O(r^{3k})`, the order-`r^k` coefficient is `A a_1=A_1`, and the order-`r^{2k}` coefficient is `A a_2 - H_1 a_1 + (1/2) S'' a_1^2=A_2`, giving the stated `a_1,a_2`. The strict monotonicity and uniqueness of `kappa_k,kappa_inf` follow from termwise strict increase of `S_{k,M},S_{inf,M}` in `kappa`; `kappa_k downarrow kappa_inf` follows from `S_{k,M}<S_{k+1,M}<S_{inf,M}`. `square`

### 2.1 Two-sided finite-`k` sandwich (`PROVED`)

Put `t_k := s kappa_inf r^k` and

`R_k^- := t_k/(1-r) - t_k^2/(1-r^2)`, `R_k^+ := t_k/(1-r)`.

Then for every finite `k`,

`R_k^-/S_k'(kappa_inf) <= kappa_k-kappa_inf <= R_k^+/S_k'(kappa_k)`.

Proof: `R_k^-(kappa)<=R_k(kappa)<=R_k^+(kappa)` from the alternating expansion (or the elementary `t/(A+t)` bound in the `p=2` case), and the mean-value theorem gives `S_k'(xi_k)(kappa_k-kappa_inf)=R_k(kappa_inf)` with `xi_k` between `kappa_inf` and `kappa_k`; `S_k'` is decreasing in `kappa`, so the stated bounds follow. `checks.py` S3 certifies these exact inequalities for `p=1,2` at `k=2,4,8,12`.

### 2.2 Closed forms

At `k=1`, `S_{1,M}(a,kappa)=s kappa/(1+s kappa)=T=(1-a)/2` gives `s kappa=T/(1-T)=(1-a)/(1+a)=1/s`, hence

`kappa_1(a,M)=1/s^2=((1-a)/(1+a))^2` for every `M>1`; at `a=0`, `kappa_1=1` (`K_1^{(1),**}=n_0^p`).

At `k=2`:

- `M=2` (`p=1`): `kappa/(1+kappa)+kappa/(2+kappa)=1/2` gives `3 kappa^2+3 kappa-2=0`, `kappa_2(0)=(sqrt(33)-3)/6=0.457427107756...`;
- `M=4` (`p=2`): `kappa/(1+kappa)+kappa/(4+kappa)=1/2` gives `3 kappa^2+5 kappa-4=0`, `kappa_2(0)=(sqrt(73)-5)/6=0.590667290886...`.

Both algebraic formulas are verified by exact rational bracket signs in `checks.py` S1.

---

## 3. Theorem 2: interior optimizer law (`PROVED`)

Let `a in [0,1)`, `M>1`, `kappa in (kappa_inf(a,M),1)`, and let `m_inf=m_inf(a,M;kappa)` be the unique root of `q_inf(m)=1`. Put `u_0=1+a`; for `q_k` as in Section 1,

`q_inf'(m) = - sum_{l>=0} u_0 kappa [M^l(m^2+2u_0 m)+u_0^2 kappa]/[m^2(m M^l+u_0 kappa)^2] < 0`.

Define

`C_{m,M}(a,kappa) := u_0 kappa(u_0+m_inf)/[m_inf^2(1-r)|q_inf'(m_inf)|]`.

**Theorem 2.** For every `a in [0,1)`, every `M>1`, and every `kappa in (kappa_inf(a,M),1)`, the finite optimizer is interior for all sufficiently large `k`, and

`m_inf(a,M;kappa)-m_k(a,M;kappa) = C_{m,M}(a,kappa) r^k (1+O(r^k))`.

**Proof.** The tail `Q_k(m)=q_inf(m)-q_k(m)` equals `sum_{l>=k} A_0/(m M^l+u_0 kappa)` with `A_0=u_0 kappa(u_0+m)/m`. Factor the denominator as `m M^k M^j(1+y M^{-j})`, `y=u_0 kappa/(m M^k)=O(r^k)`; then

`Q_k(m)=A_0/(m M^k) sum_{j>=0} M^{-j}(1+y M^{-j})^{-1} = [u_0 kappa(u_0+m)/(m^2(1-r))] r^k (1+O(r^k))`

uniformly for `m` in a compact neighbourhood of `m_inf`. Since `q_k(m_k)=1=q_inf(m_inf)` and `q_k(m_inf)=q_inf(m_inf)-Q_k(m_inf)`, the mean-value theorem gives `m_inf-m_k=Q_k(m_inf)/|q_k'(xi_k)|` with `xi_k` between `m_k,m_inf`. The derivative series converges locally uniformly (terms are `O(M^{-l})` and the second term is `O(M^{-2l})`), so `q_k'(xi_k)->q_inf'(m_inf)<0`; combining gives the exact constant. `square`

Interior constants certified in `checks.py` S4 (exact rational enclosures):

| `(a,M,kappa)` | `m_inf` | `C_{m,M}` |
|---|---|---|
| `(0,4,5/8)` (`p=2` inherited sample) | `1.115642472866...` | `1.319942228519...` |
| `(0,2,1/2)` (`p=1` benchmark `K_1=1,n_0=2`) | `1.400063625031...` | `1.379287948969...` |
| `(0,8,3/4)` (`p=3`) | `1.048317576673...` | `1.475653096269...` |
| `(0,4/3,1/2)` (`p<1`) | `2.518054298692...` | `2.351121119027...` |
| `(1/4,4,5/8)` | `1.394553091083...` | `1.649927785648...` |

**Erratum E1.** For the first row, the inherited printed statement `m_inf in (1.1156424729,1.1156424730)` is not a valid rational enclosure: `checks.py` S4 proves exact `q_inf(1.1156424729)<1` by rational interval evaluation; since `q_inf` is strictly decreasing and `q_inf(m_inf)=1`, `m_inf<1.1156424729`. The inherited lower endpoint is the rounded-up display, not a valid lower bound. A certified corrected enclosure is `1.11564247286 < m_inf < 1.11564247287`. The inherited `C_m` bracket `(1.319942228,1.319942229)` is valid and independently confirmed.

---

## 4. Theorem 3: rate-gap phase diagram (`PROVED`)

Let `Phi_k^*=max_m Phi_k(m)` and `Phi_inf^*=max_m Phi_inf(m)`. For any optimizer `m` define

`D_k(m) := log(Gamma_inf(m)/Gamma_k(m)) = sum_{l>=k} [log(1+K_0/(n_0 2^l)) + log(1+s x_l) - log(1-x_l)]`, `s=u_0/m`.

Define `s_* := u_0/m_*` where `m_*` is the infinite-horizon optimizer (boundary `m_b` if `kappa<=kappa_inf(a,M)`, interior `m_inf` if `kappa>kappa_inf(a,M)`), and

`C_rate(M) := (1+s_*) kappa/(1-r) > 0`.

**Theorem 3.** Fix `a in [0,1)`, `M>1`, `kappa in (0,1)`, `K_0>=0`. Then `Phi_k^* -> Phi_inf^*` and the exact leading term of `alpha_k := Phi_k^*/Phi_inf^*-1` is:

1. **`K_0=0` (all `M>1`):** `alpha_k = C_rate(M) r^k (1+O(r^k))`.
2. **`K_0>0`, `M>2` (`p>1`):** `alpha_k = (2K_0/n_0) 2^{-k} (1 + O(2^{-k}) + O((2/M)^k))`; the `K_0` tail dominates the leakage `r^k` term.
3. **`K_0>0`, `M=2` (`p=1`, exact tie):** `alpha_k = [2K_0/n_0 + C_rate(2)] 2^{-k} + O(4^{-k}) = 2[K_0/n_0+(1+s_*)kappa]2^{-k}+O(4^{-k})`.
4. **`K_0>0`, `1<M<2` (`0<p<1`, leakage dominates):** `alpha_k = C_rate(M) r^k (1+O(r^k)+O((M/2)^k))`; even for `K_0>0` the slower leakage `r^k=2^{-pk}` dominates the `K_0` `2^{-k}` tail.

**Proof.** With `x_l=kappa r^l`, the `K_0` part of `D_k(m)` is `sum_{l>=k}[K_0/(n_0 2^l)+O(4^{-l})] = (2K_0/n_0)2^{-k}+O(4^{-k})`, independent of `m`. For the leakage part, `log(1+s x_l)-log(1-x_l)=(1+s)x_l+O(x_l^2)`, so summing gives

`sum_{l>=k}[log(1+s x_l)-log(1-x_l)] = (1+s)kappa r^k/(1-r)+O(r^{2k})`.

If `kappa<=kappa_inf(a,M)`, then for every finite `k`, `kappa<kappa_k(a,M)` (or equal at the limiting boundary), so both finite and infinite optimizers are at `m_b` and `Phi_k^*/Phi_inf^*=exp(D_k(m_b))`. If `kappa>kappa_inf(a,M)`, then for large `k` both are interior, `m_k->m_inf`, and `d/dm log Phi_inf(m_inf)=0`. Since `log Phi_k(m)=log Phi_inf(m)+D_k(m)`, `D_k'(m)=O(r^k)` near `m_inf` (`K_0` terms are `m`-independent), and `m_k-m_inf=O(r^k)`, the value gain from shifting from `m_k` to `m_inf` is `O(r^{2k})`: `log(Phi_k^*/Phi_inf^*)=D_k(m_inf)+O(r^{2k})`. Substituting `m=m_inf` and `s=s_*` gives the leakage term, and adding/ comparing the `K_0` term yields the four cases (for `M<2`, `2^{-k}/r^k=(M/2)^k->0`; for `M>2`, `r^k/2^{-k}=(2/M)^k->0`; for `M=2`, both equal `2^{-k}` and add). `square`

**Certified rate-gap checks (`checks.py` S5).** Exact rational enclosures of `D_k(m_*)/scale`:

| Case | `C_*` | `k=8` | `k=10` | `k=12` (or `k=12,16,20` for `M=4/3`) |
|---|---:|---:|---:|---:|
| `p=1` interior `K_0=0`, scale `2^{-k}` | `1.71425325401` | `1.714572...` | `1.714333...` | `1.714273...` |
| `p=1` interior `K_0=1`, scale `2^{-k}` | `2.71425325401` | `2.713921...` | `2.714170...` | `2.714232...` |
| `p=2` boundary `K_0=0`, scale `4^{-k}` | `2/3` | `0.666666...` | `0.666666...` | `0.666666...` |
| `p=2` boundary `K_0=1`, scale `2^{-k}` | `1` | `1.001953...` | `1.000488...` | `1.000122...` |
| `M=4/3` interior `K_0=0`, scale `(3/4)^k` | `2.79426404786` | - | - | `2.801887, 2.796676, 2.795027` (`k=12,16,20`) |
| `M=4/3` interior `K_0=1`, scale `(3/4)^k` | `2.79426404786` | - | - | `2.809594, 2.798198, 2.795327` (`k=12,16,20`) |
| `p=3` boundary `K_0=1`, scale `2^{-k}` | `1` | `0.999366...` | `0.999838...` | `0.999959...` |

**Scope-guard counterexamples (`COUNTEREXAMPLE`, certified).** The same exact `D_k` enclosures certify: at `p=1,K_0=0,k=10`, `D_k` exceeds `50` times the wrong `4^{-k}` scaling; at `p=2,K_0=1,k=10`, `D_k` exceeds `50` times the leakage-only `4^{-k}` term; at `M=4/3,K_0=1,k=10`, `D_k` exceeds `10` times `2^{-k}`; at `p=1,K_0=1,k=10`, `D_k` exceeds `2` times the `K_0`-only `2^{-k}` term. Thus no single unqualified `2^{-2k}` or `2^{-k}` or `K_0`-only formula is valid across `p>0`.

---

## 5. Certified tables

All following decimals are `NUMERICAL` displays of exact rational enclosures; the exact endpoints and PASS/FAIL checks are in `checks.log`.

### 5.1 Finite threshold tables at `a=0`, `n_0=2` (`K_1=n_0^p kappa_k`)

| `k` | `p=1` (`M=2`) `K_1^{(k),**}` | `p=2` (`M=4`) `K_1^{(k),**}` | `p=3` (`M=8`) `K_1^{(k),**}` |
|---:|---:|---:|---:|
| 1 | `2` exact | `4` exact | `8` exact |
| 2 | `0.9148542155` | `2.3626691635` | `5.7388462609` |
| 3 | `0.7203295959` | `2.1467300286` | `5.5480176989` |
| 4 | `0.6511801435` | `2.0989086572` | `5.5251105610` |
| 5 | `0.6213685899` | `2.0872919292` | `5.5222613361` |
| 6 | `0.6074661579` | `2.0844082724` | `5.5219054032` |
| 7 | `0.6007462603` | `2.0836886314` | `5.5218609151` |
| 8 | `0.5974419040` | `2.0835088005` | `5.5218553541` |
| 9 | `0.5958033559` | `2.0834638478` | `5.5218546590` |
| 10 | `0.5949874565` | `2.0834526099` | `5.5218545721` |
| 11 | `0.5945803464` | `2.0834498005` | - |
| 12 | `0.5943770008` | `2.0834490981` | - |
| `infinity` | `0.594173794564...` (κ_inf `0.297086897282...`) | `2.083448863991...` (κ_inf `0.520862215998...`) | `5.521854563...` (κ_inf `0.690231819959...`) |

Every row is strictly decreasing in `k` and strictly above the corresponding infinite-horizon threshold (exact checks S1). All inherited `p=1` brackets for `k=2..8` and inherited `p=2` brackets for `k=2..10` contain our certified values; the inherited `p=2` infinite bracket `(2.08344886,2.08344887)` contains our certified `K_1^{**}`.

### 5.2 Infinite constants on the `(M,a)` grid (`NUMERICAL` displays)

| `M` (`p`) | `a` | `kappa_inf(a,M)` | `C_M(a)` | `D_M(a)` (second-order) |
|---:|---:|---:|---:|---:|
| `2` (`1`) | `0` | `0.297086897282` | `0.416023703783` | `0.584114260` |
| `2` | `1/4` | `0.127903900096` | `0.164557662339` | `0.212063824` |
| `2` | `1/2` | `0.045354827932` | `0.053629543926` | `0.063465317` |
| `2` | `3/4` | `0.009311911268` | `0.010123568089` | `0.011008440` |
| `4` (`2`) | `0` | `0.520862215998` | `0.981971633937` | `1.893907941` |
| `4` | `1/4` | `0.214741537705` | `0.343561066680` | `0.557895701` |
| `4` | `1/2` | `0.073130671107` | `0.099624519650` | `0.136751404` |
| `4` | `3/4` | `0.014461339415` | `0.016841306197` | `0.019655245` |
| `8` (`3`) | `0` | `0.690231819959` | `1.666025618463` | `4.286013920` |
| `8` | `1/4` | `0.273395791916` | `0.519492043020` | `1.029228037` |
| `8` | `1/2` | `0.089977928487` | `0.136243974712` | `0.210695672` |
| `8` | `3/4` | `0.017286314428` | `0.021132207656` | `0.025985197` |
| `4/3` (`log_2(4/3)<1`) | `0` | `0.134375356395` | `0.155030281856` | `0.178880223` |
| `4/3` | `1/2` | `0.021595661585` | `0.023195400149` | `0.024914418` |

The `p=2` column `C_4(a)` agrees with the inherited certified decimal values `0.981971634`, `0.343561067`, `0.099624520`, `0.016841306` within `1e-9` (exact checks S2). Convergence checks at `a=0` verify `(kappa_k-kappa_inf)/r^k` approaches `C_M(0)` and the residual `|kappa_k-kappa_inf-a_1 r^k-a_2 r^{2k}|` is `<20 r^{3k}` for `k=8,10,12` (`M=2,4/3`; `k=8,10` for `M=4`; `k=4,6,8` for `M=8`). The certified residual ratios are `~0.82` (`M=2`), `~3.71` (`M=4`), `~11.5` (`M=8`), `~0.21` (`M=4/3`), confirming the second-order term removes the leading `r^{2k}` error.

---

## 6. Reproducibility, corruption tests, scope, and consumer corollary

### 6.1 Reproducibility

`checks.py` uses only Python 3 standard library (`fractions.Fraction`, `decimal.Decimal` for display only), is deterministic, reads no files, and exits 0 with `SUMMARY PASS=175 FAIL=0`. Sections:

- **S1:** exact `k=1` identity for four profiles; exact quadratic-sign brackets at `k=2` for `p=1,2`; strict monotonicity and infinite-threshold separation for the `p=1,2,3` tables; exact containment checks of all inherited finite brackets and the inherited `p=2` infinite bracket.
- **S2:** certified `kappa_inf(a,M)`, `C_M(a)`, `D_M(a)` intervals on the grid; inherited `C_4(a)` agreement; convergence-ratio and second-order residual bounds.
- **S3:** exact two-sided finite-`k` sandwiches for `p=1,2` at `k=2,4,8,12`.
- **S4:** interior `m_inf` and `C_m` brackets; inherited benchmark containment; erratum E1 exact certificate `q_inf(1.1156424729)<1`; finite-`k` gap ratios converging to `C_m`; corrected safe enclosure `(1.11564247286,1.11564247287)`.
- **S5:** exact rate-gap `D_k` enclosures and convergence ratios in all four phases; explicit wrong-power/wrong-phase guards.
- **S6:** corruption tests (halved constant, wrong `k=1` threshold, wrong quadratic, interval orientation/monotonicity).

No external material was used; all proofs and rational certificates are original. Internal mathematical inputs credited through the campaign ledger to prior-wave reports: sharp SDPI Gram closure and cross-leakage algebra, general-`p` infinite-horizon phase diagram, finite-horizon `p=1`/`p=2` optimizer and convergence reports, arbitrary-`varpi_0` optimizer and dependency DAG.

### 6.2 Consumer corollary (`PROVED-CONDITIONAL`)

Assume along a dyadic tower `n_l=2^l n_0`, `a_0>0`, `ell=n_0 a_0`: `(H1)` coarse `BP(n_0,varpi_0)`; `(M1)-(M3)` at every split level `l<k` with `alpha_l<=1+a`, `beta_{0,l}<=1+K_0/n_l`, `kappa_l<=K_1/n_l^p` (`p>0`), and `(M4)` the same constants on every intermediate non-Wilson tower law; plus the separate diagonal-limit/nontriviality/regularity package. Let `m_k^*` be the finite-horizon optimizer and `u_k^*=u_0+m_k^*`. Then Corollary 102 gives `BP(n_k,Phi_k^*)` with `Phi_k^*=min(1/2,1/u_k^*)/Gamma_k(m_k^*)` and conditional gap constants `m_*^{Cor102}=16 Phi_k^*/(625e^2 ell)`, `m_*^{imp}=Phi_k^*/(16e^2 ell)=(625/256)m_*^{Cor102}`. The excess of the finite-horizon rate over the uniform infinite-horizon rate is exactly `alpha_k` of Theorem 3, so the general-`p` excess service rate is `r^k=2^{-pk}` (`K_0=0` or `p<=1`) or `2^{-k}` (`p>1,K_0>0`). These are conditional consumer statements, not actual-Wilson bounds.

### 6.3 Open actual-Wilson leaves (`OPEN`)

All actual 4D SU(2) Wilson inputs remain open: all-`f` level-uniform `(M1)` `beta_0<=1+K_0/n`, `(M2)` `kappa<=K_1/n^p` (for any `p>0`), fixed-margin `(M3)` `alpha<=1+a` with `a>=0`, intermediate non-Wilson law uniformity `(M4)`, all-tori coarse `(H1)`, and A' diagonal-limit existence, nontriviality, uniform `Z`/AC regularity. No scalar-block, finite-model, or conditional result here is an actual 4D SU(2) Wilson estimate; mass gap and continuum existence are not claimed.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
