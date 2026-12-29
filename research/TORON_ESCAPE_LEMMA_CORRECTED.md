# Toron threshold vs actual Wilson: corrected escape-window lemma, boundary and strong-region counterexamples, and sharpened certified thresholds

## Integrator card

| Field | Content |
|---|---|
| **Campaign / role** | Toron and principal-box effective potential · proof/breach and cross-thread synthesis |
| **Ledger item moved** | **Actual-Wilson relevance of the toron/effective-potential threshold** (determine rigorously whether the threshold controls `(B°)`/`(B_tun)`/Smith `E`). Proposed status: **model/conditional level CORRECTED AND SHARPENED; actual 4D SU(2) Wilson remains `OPEN`**. The prior "minimal missing escape lemma `L_esc`" is not sufficient as stated; the exact exhaustive replacement `L_esc*` is proved equivalent to the actual-Wilson `(B_tun)` decision under pointwise trace convergence, with sharpened certified thresholds and exact boundary/strong-region clauses. |
| **Exact claims / labels** | (1) `PROVED` (certified exact computation, reduced K=238 `a=21/20` model): sharpened failure halflines `Omega=0: beta >= 881838/10^7 = 0.0881838` (exact ratio `1.000000303 > 1`) and `Omega <= 27/8: beta >= 2539132/10^7 = 0.2539132` (exact ratio `1.000000544 > 1`), one 1e-7 grid step below each crossing gives ratio `<1`; sharpened gap thresholds `beta >= 1515907/10^7 = 0.1515907` (`Omega=0`) and `beta >= 1239143/2000000 = 0.6195715` (`Omega <= 27/8`), with exact margins `8.05e-7` and `8.07e-7` below `a_*`; sharpened escape factors `f_0 in (0.7887031671,0.7887031683)`, `f_U in (0.5048667347,0.5048667369)`, dyadic `l_0` factors `> 3.85108968e-4 e^{C(h)}` and `> 2.46516960e-4 e^{C(h)}`. (2) `COUNTEREXAMPLE` / `ERRATUM` (abstract positive trace-class spectra, not 4D Wilson): the prior fail side "`theta_full(s) >= delta` for all `s in W_h` implies `not (B_tun)`" is false at boundary equality; the explicit family `theta_N(s)=delta e^{-1/N}<delta`, `theta_inf(s)=delta` satisfies `(CTL)_s+(P)_s` at every `s>0`, satisfies the fail-side premise with equality, yet has `X_N(s)<c` for every finite `N` and all fixed `s`, so `(B_tun)` holds. (3) `COUNTEREXAMPLE` / `ERRATUM` (abstract): `W_h={0<beta_eff<beta_c}` omits the strong region `R_strong={beta_eff<=0}=[e^{C(h)},infty)`, where `H_cl(beta)` has no positive kinetic coefficient and the toron bound has no content; a family with `theta=2delta` on `W_h` and `theta=delta/2` on `R_strong` satisfies the fail premise on `W_h` yet passes `(B_tun)` at a large box. (4) `PROVED` logic/quantifier erratum: the prior moving-witness definition of `(B_tun)` is strictly weaker than the official fixed-box definition; an explicit scalar trace separates them. (5) `PROVED-CONDITIONAL` on pointwise trace convergence + `(P_hol)` with bounded oscillation `Omega` + exact scaling `(SCAL)`: exact equivalence theorem for `(B_tun)` and corrected minimal lemma `L_esc*` with exhaustive strict-pass / boundary-equality / strict-fail clauses on `W_h ∪ R_strong`; strict pass transfers to `(B_tun)`, Smith `E` and the exact margin-rate consumer table; strict fail on both regions gives `not (B_tun)`, `not E`. (6) `PROVED` cross-thread erratum: the displayed weights/energies of the equality counterexample in the principal-box consumer contract sum to `delta^2/24`, not `delta`; the qualitative equality family is repaired by the family in (2). (7) Actual 4D SU(2) Wilson `(P_hol)` with uniform `Omega`, pointwise trace convergence, `L_esc*`, `(B°)`, `(B_tun)`, Smith `E` and the mass gap remain `OPEN`; the actual-Wilson fixed `beta=1,T=1` slice ceiling and the Laplace-time propagation theorems do not close them. |
| **Scope** | Ritz inequalities, thresholds, gap forms and escape factors concern the reduced flat-chart constant-mode Hamiltonian `H_cl(beta)` plus bounded SO(3)-invariant `U`, `beta>0`, and named conditional bridge hypotheses. Boundary/strong-region/moving-witness counterexamples are abstract positive trace-class spectra. The 2D SU(2) benchmark cited from prior work is 2D only. No toy, abstract, finite-slice or conditional statement is presented as an actual 4D SU(2) Wilson theorem. |
| **Constants** | `c=1/8192`; `delta=e^c-1 in (122077/1e9,122078/1e9)`; `a_* in (9.01085231,9.01085232)`; `c_1=11/(3 pi^2) in (0.371510,0.371512)`; `Omega_nz=3.374903941761<27/8=3.375`; `lambda_1<4.8045939`; `B_238(1)/delta>694.443767`; new thresholds `0.0881838`, `0.2539132`, gap `0.1515907`, `0.6195715`; escape factors `0.7887031671..0.7887031683`, `0.5048667347..0.5048667369`; dyadic `3.85108968e-4`, `2.46516960e-4`; numerical crossings `0.088183793...`, `0.25391315...`. |
| **Files** | `REPORT.md` (this note); `checks.py` (pure Python 3 standard library, deterministic, reads the accepted K=238 `a=21/20` cluster certificate read-only); `checks.log` (`PASS=44 FAIL=0`); exploratory `explore.py`. |
| **One-line public summary** | Exact boundary and strong-region counterexamples correct the minimal escape-window lemma for toron-threshold relevance, producing an exhaustive corrected criterion and sharper certified thresholds while actual 4D Wilson `(B_tun)` and Smith `E` remain open. |
| **Opening exploited** | Accepted two-sided K=238 `a=21/20` cluster certificate (`B/delta in (694.443767,694.444115)`, `Omega in (6.543111,6.543112)`); prior control-matrix report and its minimal `L_esc`; its adversarial audit (8 errata, core survives); independent consumer recertification and DAG (refined `0.08819`/`0.254`, gap `0.1516`/`0.6196`); principal-box strict-margin/equality/limsup consumer cards; Laplace-time propagation theorems; actual-Wilson fixed-slice ceiling; sibling coverage across the tuned-box, principal-box and toron campaigns. |
| **Opening -> result -> ledger** | Certified clusters + prior control matrix + strict-margin/equality cards + actual-Wilson ceiling -> exact audit of `L_esc` revealing boundary-equality, strong-region and moving-witness defects; exact counterexamples; corrected exhaustive lemma `L_esc*`; sharpened thresholds/factors -> the actual-Wilson relevance item moves from "conditional control matrix with `L_esc`" to "**corrected exact conditional reduction**: `L_esc*` plus `(P_hol)`/`Omega` is the precise minimal missing input; actual 4D Wilson `OPEN`". |

---

## 0. Verdict at a glance

1. **Sharpened certified constants (`PROVED`, reduced model).** From the accepted K=238 `a=21/20` cluster brackets:
   - `Omega=0`: `(B°)` fails for every `beta >= 881838/10^7 = 0.0881838` (exact lower ratio `1.000000303`); the adjacent grid point `0.0881837` gives `0.999996094 < 1`.
   - `Omega <= 27/8`: `(B°)` fails for every `beta >= 2539132/10^7 = 0.2539132` (exact product ratio `1.000000544`); `0.2539131` gives `0.999999466 < 1`.
   - Gap form: failure for every `beta >= 1515907/10^7 = 0.1515907` (`Omega=0`, `X lambda_1 = 9.010851505 < a_*`) and every `beta >= 1239143/2000000 = 0.6195715` (`Omega <= 27/8`, `X lambda_1 + 27/8 = 9.010851503 < a_*`).
   - Escape factors: `f_0 in (0.7887031671,0.7887031683)` and `f_U in (0.5048667347,0.5048667369)`; dyadic `l_0 > 3.85108968e-4 e^{C(h)}` (`Omega=0`) or `> 2.46516960e-4 e^{C(h)}` (`Omega <= 27/8`).
   These strictly improve the prior `0.0882`, `0.254`, `0.1516`, `0.62` and `0.788668`, `0.504748` factors.
2. **Boundary-equality erratum (`COUNTEREXAMPLE`, abstract positive trace-class).** The prior lemma's fail alternative `theta(s) >= delta` for all `s in W_h` is not sufficient for `not (B_tun)`. At `theta(s) = delta` the limiting trace has `X_cont = c`; finite-`N` may approach `c` from below and pass `(B_tun)`. Explicit family `F_eq`: one excited level with `s_N E_N(s) = a_* + 1/N` so `theta_N(s) = delta e^{-1/N} < delta` and `theta_inf(s) = delta` for every fixed `s>0`; it satisfies `(CTL)_s+(P)_s` for all `s`, satisfies the fail premise with equality, and has `X_N(s)<c` for every finite `N`, so `(B_tun)` holds. Equality must be separated into strict fail `theta>delta` and a finite-`N` boundary clause.
3. **Strong-region gap (`COUNTEREXAMPLE` / `ERRATUM`, abstract).** `W_h = {0 < beta_eff < beta_c}` is the bounded interval `(f e^{C(h)}, e^{C(h)})`. Its complement in `(0,infty)` also contains `R_strong = [e^{C(h)}, infty)` where `beta_eff(s) <= 0`; there `H_cl(beta)` has no positive kinetic coefficient and the toron bound has no content. A constant-in-`N` abstract trace with `theta = 2delta` on `W_h` and `theta = delta/2` on `R_strong` satisfies the old fail premise on `W_h` yet passes `(B_tun)` at `s = 2e^{C(h)}`. The old "entire remaining content is `L_esc` on `W_h`" misses this region.
4. **Quantifier erratum (`PROVED` logic).** The prior report's displayed moving-witness definition (`exists t_0 forall large N exists T_0 in [3,N t_0]`) is strictly weaker than the official fixed-box definition (`exists fixed s>0, N_0: X_N(s)<=c` for all `N>=N_0`). Explicit trace `X_N(s)=c-1` on `(2/N,4/N)` and `c+1` otherwise satisfies the moving definition with `T_0=3` (`s_N=3/N -> 0`) while failing the fixed-box definition at every `s>0`.
5. **Corrected minimal lemma `L_esc*` (`PROVED-CONDITIONAL` + exact equivalence).** Under pointwise trace convergence `(C_box)`, `(P_hol)` with bounded SO(3)-invariant `U`, oscillation bound `Omega`, and exact `(SCAL)`, the exact actual-Wilson criterion is a strict-pass / boundary-equality / strict-fail trichotomy on `W_h ∪ R_strong`. On the weak region `R_fail = (0, f e^{C(h)}]` every fixed box fails strictly (`theta>delta`, `X_N>c` eventually). Strict pass at one fixed box in `W_h ∪ R_strong` proves `(B_tun)` and (via the inherited positive consumer bridge) Smith `E`; strict fail on `W_h ∪ R_strong` proves `not (B_tun)`, `not E`. Boundary equality is undecided by the limit alone and is decided only by the sign of finite-`N` `X_N(s) <= c` eventually.
6. **Cross-thread consumer-contract erratum (`PROVED` arithmetic).** The displayed 8-sector weights `(delta/8)2^{-(j+1)}` and energies `(log(16/delta)+j log 2)/s` of the prior equality counterexample give `theta_inf = delta^2/24`, not `delta`. Its qualitative conclusion is preserved but repaired by the exact family `F_eq` above.
7. **Actual-Wilson verdict (`OPEN`).** Actual 4D SU(2) Wilson `(P_hol)` with uniform oscillation bound, pointwise trace convergence at all fixed boxes, and `L_esc*` remain `OPEN`. The actual-Wilson fixed `beta=1,T=1` slice ceiling `X_1>23.0356c` is a fixed-slice statement, not a principal fixed-`s` box; the Laplace-time unbounded-propagation theorems act on one fixed transfer operator and do not couple the varying spatial volume/coupling of boxes `s`. Neither closes the actual-Wilson relevance decision. Smith `E` keeps only the dyadic-box placement exclusion with the sharpened constants and remains `OPEN` for actual Wilson.

---

## 1. Definitions and quantifier correction

For fixed box size `s>0`, `T_N=floor(N s)`, `s_N=T_N/N -> s`, normalized positive trace-class Wilson transfer spectrum `1=r_0 >= r_1 >= ...`, `E_j^{(N,s)}=-N log r_j^{(N,s)}`, define

\[
\theta_N(s)=\sum_{j\ge1} e^{-s_N E_j^{(N,s)}},\qquad X_N(s)=\log(1+\theta_N(s)),\qquad
c=\frac1{8192},\quad \delta=e^c-1,\quad a_*=\log\frac1\delta .
\]

- **`(B°)` at one box**: `X_N(s) <= c` (equivalently `theta_N(s) <= delta`).
- **Official `(B_tun)`**: `exists s>0, N_0, forall N>=N_0: X_N(s) <= c` (a fixed physical box `s`).
- **Pointwise trace convergence `(C_box)`**: for every fixed `s>0`, `X_N(s) -> X_cont(s) := log(1+theta_inf(s))` as `N -> infty`. This is weaker than full `(CTL)` and is the minimal convergence needed pointwise; `(CTL)+(P)` or one-box trace convergence implies it at that box.
- **`(P_hol)` at a box with `beta = beta_eff(s)>0`**: in dimensionless units the constant-holonomy Hamiltonian is `H_hat = H_hat_cl(beta) + U`, `H_hat_cl(beta) = -(4 beta)^{-1} Delta_V + beta W(V)`, with `U` bounded measurable SO(3)-invariant and dimensionless oscillation `Omega := sup U - inf U`. Transfer from actual Wilson is `PROOF SKETCH WITH GAPS`/`OPEN`.
- **`(SCAL)`**: `beta_eff(s) = c_1(C(h) - log s)` exactly (or asymptotically with `o(1)`), `c_1 = 11/(3 pi^2)`. Since `H_cl(beta)` requires `beta>0`, the scaling formula lies in its weak-coupling domain only for `s < e^{C(h)}`; at `s = e^{C(h)}` one has `beta_eff = 0`; for `s > e^{C(h)}` it is formally negative (strong-box end, outside the reduced perturbation domain).

**Quantifier correction.** The prior control-matrix report displayed `(B_tun)` as `exists t_0>0` such that for all large `N` there exists `T_0 in [3,N t_0]` with `(B°)`. That is a moving-witness condition: `T_0/N` may vary with `N`. The official definition has one fixed box `s`. The two differ. Explicit scalar trace: on the box interval `(2/N,4/N)` set `X_N(s)=c-1`, elsewhere `X_N(s)=c+1`. For every `N`, `T_0=3` gives `s_N=3/N in (2/N,4/N)` and `T_0 in [3,4N]`, so the moving condition holds with `t_0=4`; yet for any fixed `s>0`, `4/N<s` for all `N>4/s`, so `X_N(s)=c+1>c` eventually and the official `(B_tun)` fails. The prior control-matrix Theorem 2 conclusion (a strict fixed-box pass implies official `(B_tun)`) is nevertheless correct and is proved directly by the fixed box `s_0` itself under pointwise convergence; its displayed proof using an arbitrary larger `t_0` and floor boxes should be read with local convergence in `s` around `s_0`.

---

## 2. Sharpened certified thresholds (`PROVED`, reduced model)

Let `lambda_j` be the certified Ritz upper bounds at `beta=1` from the 44 accepted clusters (36 even clusters over the 9 SO(2)-weight blocks, 210 states; 8 odd clusters, 28 states; denominator `10^7`), and `B_238(beta) := sum_{j=1}^{237} exp(-beta^{-1/3} lambda_j)`. The seed audit gives `lambda_0<3.2683719`, `lambda_1<4.8045939`, `B_238(1)/delta>694.443767`. With `V=beta^{-1/3}X`, `H_hat_cl(beta)=beta^{-1/3}H_hat_cl(1)` and min-max gives for bounded SO(3)-invariant `U` of oscillation `Omega`

\[
\theta(s) \ge e^{-\Omega} B_{238}(\beta),\qquad
s(E_1-E_0) \le \beta^{-1/3}\lambda_1 + \Omega .
\]

For rational `beta` and rational `X` with `X^3 >= 1/beta`, monotonicity gives `B_238(beta') >= sum_j exp(-X lambda_j)` for all `beta' >= beta`. Exact rational fixed-point Taylor bounds (`Q=10^50`) yield:

| Quantity | Prior certified | New certified (this report) | Exact witness `X` | Exact ratio / margin |
|---|---|---:|---|---|
| `Omega=0` failure `beta >=` | `0.0882` (`441/5000`), later `0.08819` (`8819/100000`) | **`0.0881838`** = `881838/10^7` | `2246658501951/10^12` | `B_lb/delta_ub = 1.000000303 > 1`; `0.0881837` gives `0.999996094 < 1` |
| `Omega <= 27/8` failure `beta >=` | `0.254` (`127/500`), later `0.25392` (`3174/12500`) | **`0.2539132`** = `2539132/10^7` | `1579204018311/10^12` | `e^{-27/8}B_lb/delta_ub = 1.000000544 > 1`; `0.2539131` gives `0.999999466 < 1` |
| `Omega=0` gap failure `beta >=` | `0.152` (`19/125`), later `0.1516` (`379/2500`) | **`0.1515907`** = `1515907/10^7` | `468866448061/250000000000` | `X lambda_1 = 9.010851505 < 9.01085231`; `0.1515906` gives `9.010853486 > a_*` |
| `Omega <= 27/8` gap failure `beta >=` | `0.62` (`31/50`), later `0.6196` (`1549/2500`) | **`0.6195715`** = `1239143/2000000` | `234602616579/200000000000` | `X lambda_1 + 27/8 = 9.010851503 < 9.01085231`; `0.6195700` gives `9.010856051 > a_*` |
| `Omega=0` escape factor `f_0` | `(0.7886687759,0.7886687772)` | **`(0.7887031671, 0.7887031683)`** | `exp(-0.0881838/c_1)` | coarse bracket `0.788703 < f_0 < 0.788704`; dyadic `l_0 > 3.85108968e-4 e^{C(h)}` |
| `Omega <= 27/8` escape factor `f_U` | `(0.5047487911,0.5047487934)` | **`(0.5048667347, 0.5048667369)`** | `exp(-0.2539132/c_1)` | coarse bracket `0.504866 < f_U < 0.504867`; dyadic `l_0 > 2.46516960e-4 e^{C(h)}` |

The exact ratios at the new thresholds are `1.000000303289` and `1.000000544424`, within `3.1e-7` and `5.5e-7` of `1`; the numerical crossings are approximately `0.088183793` and `0.25391315`. Hence the new rational thresholds sit one `1e-7` grid step above the true crossing of the certified lower-bound ratio. **Strictness:** because `B_lb/delta_ub > 1` and `delta < delta_ub`, one has `theta >= e^{-Omega}B_lb > delta_ub > delta` on the failure halfline (strict, not merely `>=`). This strictness is what makes the boundary erratum below precise: the failure region gives `theta>delta`, while the escape lemma's old fail side had only `>=`.

**Consequence for `(B_tun)` and Smith `E` (`PROVED-CONDITIONAL` on `(P)+(P_hol)+(SCAL)` plus `Omega` bound).** Any official `(B_tun)` witness box must satisfy `beta_eff(s) < beta_c` with `beta_c=2539132/10^7` (`Omega<=27/8`) or `881838/10^7` (`Omega=0`), equivalently `s > f e^{C(h)}` with the new factors. Since `E => (B°)` at the dyadic box `T_1=2048 l_0`, Smith `E` forces `2048 l_0 > f e^{C(h)}`, i.e. `l_0 > 3.85108968e-4 e^{C(h)}` (`Omega=0`) or `> 2.46516960e-4 e^{C(h)}` (`Omega<=27/8`). Violation refutes `E` under the named hypotheses. This remains necessity only: it excludes dyadic boxes in `R_fail`; it does not prove `(B_tun)` or `E`, and the excluded region is the larger weak-coupling halfline `R_fail`, not only `W_h`.

---

## 3. Three defects in the prior minimal lemma `L_esc`

The prior report defined `W_h := {s>0 : 0 < beta_eff(s) < 127/500}` and claimed that, under `(P)+(P_hol)+(SCAL)` plus the oscillation bound, the entire remaining content of the actual-Wilson relevance question is the dichotomy:

- pass side: `exists s_* in W_h` with `theta_full(s_*)<delta` (or boundary with strict margin and local convergence); or
- fail side: `theta_full(s)>=delta` for every `s in W_h`.

and that the fail side, combined with the toron failure halfline, proves `(B°)` fails at every box and `not (B_tun)`. Three distinct defects occur.

### 3.1 Boundary equality does not imply `not (B_tun)` (`COUNTEREXAMPLE`, abstract positive trace-class)

Since `theta <= delta <=> X <= c` with non-strict inequality, `theta(s)=delta` is a pass at the limiting trace (`X_cont(s)=c`). The fail side `theta>=delta` includes equality. The finite-`N` side decides.

**Family `F_eq`.** Fix any tuning `C(h)` and let `s>0` be a fixed box, `s_N=T_N/N -> s`. Define the abstract positive transfer spectrum with one excited level

\[
E_{N,1}^{(s)} = \frac{a_* + 1/N}{s_N},\qquad E_{\infty,1}^{(s)} = \frac{a_*}{s},
\]

vacuum `0`, and normalized transfer eigenvalues `r_{N,1}=e^{-E_{N,1}/N} in (0,1)`, `r_0=1` (positive trace-class rank two). Then:

\[
\theta_N(s)=e^{-s_N E_{N,1}}=e^{-(a_*+1/N)}=\delta e^{-1/N}<\delta,
\qquad \theta_{\infty}(s)=\delta,
\]
\[
X_N(s)=\log(1+\delta e^{-1/N})<c,\qquad X_{\rm cont}(s)=c .
\]

For every fixed `s>0`, `E_{N,1}^{(s)} -> a_*/s` finite, so ordered spectral convergence `(P)_s` holds; for every `t>0`, the `t`-trace converges to `e^{-t a_*/s}`, so `(CTL)_s` holds; in fact the family satisfies `(P)` and `(CTL)` at every `s>0`. On `W_h`, `theta_inf(s)=delta >= delta`, so the old fail side holds (with equality), yet `X_N(s)<c` for every finite `N` and all fixed `s`, so the official `(B_tun)` holds. Hence **`L_esc^-` (with `>=`) does not imply `not (B_tun)`**, even under all-`s` `(CTL)+(P)`. The exact fix is to separate strict fail `theta>delta` from a boundary equality clause that records whether `X_N(s)<=c` eventually at an equality point.

### 3.2 The strong region `beta_eff <= 0` is not covered (`COUNTEREXAMPLE`, abstract)

`W_h = (f e^{C(h)}, e^{C(h)})` is a bounded interval. Its complement in `(0,infty)` is

\[
R_{\rm fail} \cup R_{\rm strong},\qquad
R_{\rm fail}:=\{s: beta_eff(s)>=beta_c\}=(0, f e^{C(h)}],\qquad
R_{\rm strong}:=[e^{C(h)},infty).
\]

The toron bound applies only for `beta>0`; at `beta=0` the coefficient of `-(4 beta)^{-1} Delta_V` diverges and at `beta<0` the reduced kinetic operator is not positive, so `H_cl(beta)` is not a bounded-below Schr&ouml;dinger operator and no min-max inequality is available. Abstract constant-in-`N` rank-two family: `theta(s)=2delta` for `s<e^{C(h)}` and `theta(s)=delta/2` for `s>=e^{C(h)}` (`X_cont=log(1+theta)`). On `W_h` (and on `R_fail`) `theta>delta`; the old fail premise holds on `W_h`, yet at `s=2e^{C(h)} in R_strong`, `theta=delta/2<delta` and `X_cont<c`, so `X_N=X_cont<=c` gives a `(B_tun)` witness. This is an abstract counterexample to the logical deduction "fail on `W_h` plus toron failure on `R_fail` gives fail everywhere"; physically the `R_strong` large-box region is the strong-coupling/confining side where a `(B_tun)` witness is in fact expected. Any exhaustive reduction must include `R_strong` explicitly as a separate clause.

### 3.3 Moving-witness definition is weaker than official fixed-box `(B_tun)` (`PROVED` logic)

As shown in Section 1, `exists t_0 forall N exists T_0 in [3,N t_0]` allows `s_N=T_0/N` to drift (e.g. `3/N -> 0`); it is not equivalent to a fixed box `s>0`. The prior Theorem 3 ("`(B_tun)` lets one fix a witness box `s`") is valid only under the official fixed-box definition, not under the displayed moving one. The counterexample `X_N(s)=c-1` on `(2/N,4/N)`, `c+1` otherwise, separates them exactly.

---

## 4. Corrected exact escape criterion `L_esc*` (`PROVED-CONDITIONAL` equivalence)

Assume:

- `(C_box)`: pointwise trace convergence `X_N(s) -> X_cont(s)=log(1+theta(s))` at every fixed `s>0`;
- `(P_hol)` at every box with `beta_eff(s)>0`, bounded SO(3)-invariant `U`, and oscillation bound `Omega <= Omega_0` (`Omega_0=27/8` or `0`);
- exact `(SCAL)` `beta_eff(s)=c_1(C(h)-log s)`;
- let `beta_c := 2539132/10^7` for `Omega_0=27/8` (or `881838/10^7` for `Omega_0=0`), `f := exp(-beta_c/c_1)`.

Define the three regions:

\[
R_{\rm fail}=(0, f e^{C(h)}],\qquad
W_h=(f e^{C(h)}, e^{C(h)}),\qquad
R_{\rm strong}=[e^{C(h)}, infty).
\]

**Theorem `L_esc*` (exact criterion).**
1. *(Forced strict failure.)* For every fixed `s in R_fail`, `theta(s)>delta` and `X_N(s)>c` for all sufficiently large `N`. No `(B_tun)` witness lies in `R_fail`.
2. *(Pointwise trichotomy on `W_h ∪ R_strong`.)* For each fixed `s in W_h ∪ R_strong`, exactly one of:
   - **strict pass**: `theta(s)<delta` (equivalently `X_cont(s)<c`) and `X_N(s)<c` for all large `N`; `s` is a `(B_tun)` witness;
   - **strict fail**: `theta(s)>delta` (equivalently `X_cont(s)>c`) and `X_N(s)>c` for all large `N`; `s` is not a witness;
   - **boundary equality**: `theta(s)=delta` (equivalently `X_cont(s)=c`); `s` is a witness iff `X_N(s)<=c` eventually. Both eventual signs occur in abstract positive families (`theta_N=delta e^{-1/N}<delta` passes, `theta_N=delta e^{1/N}>delta` fails).
3. *(Global equivalence under `(C_box)`.)*
   \[
   (B_{\rm tun}) \iff
   \Bigl[\exists s\in W_h\cup R_{\rm strong}:\ \theta(s)<\delta\Bigr]
   \ \lor\
   \Bigl[\exists s\in W_h\cup R_{\rm strong}:\ \theta(s)=\delta\ \text{and}\ X_N(s)\le c\ \text{eventually}\Bigr].
   \]
   Dually, `not (B_tun)` iff no strict-pass point exists and, at every equality point of `W_h ∪ R_strong`, `X_N(s)>c` infinitely often.
4. *(Consumer transfer.)* Under the inherited positive consumer bridge (MAC/pinning/Smith-Wilson match), a strict pass at `s_* in W_h ∪ R_strong` proves `(B_tun)` and Smith `E`; if `x:=X_cont(s_*)<c`, the exact margin-rate inversion gives every dyadic gap rate `m < R(x)/ell_0`, `R(x)=log(1/(C_* Phi_*(x)))`. A boundary equality point `x=c` has no strict margin, so these rate conclusions need separate boundary control. Strict fail on all of `W_h ∪ R_strong` (with no equality-pass point) proves `not (B_tun)` and, via `E => (B°)` at `2048 ell_0`, `not E`.

**Minimal missing lemma.** `L_esc*` is the exhaustive dichotomy:

> **`L_esc*^+`**: there exists a fixed `s_* in W_h ∪ R_strong` with `theta(s_*)<delta`, or with `theta(s_*)=delta` and `X_N(s_*)<=c` eventually; or
> **`L_esc*^-`**: `theta(s)>delta` for every `s in W_h ∪ R_strong`, or `theta(s)=delta` at equality points with `X_N(s)>c` infinitely often, and no strict-pass point.

Relative to `(C_box)+(P_hol)+(SCAL)` plus the oscillation bound, `L_esc*^+` proves `(B_tun)` and `E`; `L_esc*^-` proves their negations. The minimal actual-Wilson inputs are now exactly: `(P_hol)` with a uniform oscillation bound, pointwise trace convergence `(C_box)`, and the `L_esc*` decision on `W_h ∪ R_strong`. None is proved for actual 4D SU(2) Wilson.

---

## 5. Cross-thread exploitation and non-applicability

- **Strict-margin and limsup consumer framework (principal-box bridge).** The consumer cards provide the exact single-box trichotomy (`limsup_N X_N(s)<c` passes; `>c` fails; `=c` undecided) and the equality families. Applying them pointwise to the toron partition yields Theorem `L_esc*`. This is the positive cross-thread combination: the boundary clause in `L_esc*` is not new analysis but the consumer framework applied where the toron report had collapsed `theta<=delta` into `theta<delta` versus `theta>=delta`. On strict pass with margin `x<c`, the exact margin-rate inversion supplies gap rates `R(x)/ell_0`; no margin is available at `x=c`.
- **Laplace-time propagation theorems (principal-box limit).** Those theorems state that for a fixed positive trace-class operator, convergence of Laplace traces on any unbounded (or positive-accumulation) time set forces full time convergence, and they give abstract counterexamples for other time sets. They do **not** apply to `L_esc`: the box index `s` changes the spatial torus `(2s)^3`, the transfer operator, the coupling `beta_eff(s)`, and the Hamiltonian simultaneously. There is no single operator whose Laplace time is `s`. Thus no cross-box version of unbounded-time propagation closes `L_esc*`.
- **Actual-Wilson fixed-slice ceiling (tuned-box campaign).** The exact actual-Wilson result `X_1 >= log(1+e^{-6}(Q-1)) >= 0.002811964... = 23.0356... c > c` on the `(1,1,1)` spatial slice at pinned `beta=1` and `T=1` is valid for every character cutoff and the full trace-class operator. It is a fixed finite slice (`T=1`), not a principal fixed-`s` box `T_N=floor(Ns)` along `beta_N -> infty`; the class factor `e^{-6 beta}` tends to zero at weak coupling and gives no moving-box ceiling. It therefore neither instantiates nor refutes `L_esc*`, `(B_tun)` or `E`, and cannot be combined with the toron threshold to decide actual-Wilson relevance.
- **Independent constant recertification and consumer DAG.** The independent recomputation of the same K=238 clusters produced `0.08819`, `0.254`, gap `0.1516`, `0.6196` and factors `0.788690`/`0.504748`, and certified no path from toron results to Wall-II/mass-gap targets. This report keeps those valid weaker thresholds, sharpens them to `0.0881838`, `0.2539132`, `0.1515907`, `0.6195715` and the larger factors above, and keeps the no-edge firewall unchanged.
- **Adversarial audit errata.** The prior adversarial audit corrected outward rounding (`694.444115`), the 2D benchmark index `j in (1/2)N_{>0}`, and the family-B quantifier; its core survival verdict for the prior control matrix is confirmed on its true scope. The present report adds four further errata missed there: boundary-equality insufficiency, strong-region omission, moving-witness definition mismatch, and the consumer-contract equality-family arithmetic (`delta^2/24`).
- **Cross-thread consumer-contract erratum.** For the displayed 8-sector weights `w_{e,j}=(delta/8)2^{-(j+1)}` and energies `E_{e,j}^{(inf,s)}=(log(16/delta)+j log 2)/s`,
  \[
  \theta_{\rm inf}(s)=8\sum_{j\ge0}\frac{\delta}{8}2^{-(j+1)}\cdot\frac{\delta}{16}2^{-j}
  =\frac{\delta^2}{16}\sum_{j\ge0}2^{-(2j+1)}=\frac{\delta^2}{24}\ne\delta .
  \]
  The qualitative equality-boundary conclusion remains true, but the explicit family must be replaced (e.g. by `F_eq` above, whose limit is `delta` and whose finite-`N` shift is `e^{-1/N}`).
- **Sibling claims/status and campaign ledger.** At filing, the toron campaign had no sibling worker claim yet beyond the Coordinator/Lane board; the tuned-box, principal-box and consumer lanes were seeded/claiming. This lane therefore used the accepted prior-wave reports and cross-campaign cards listed above; no duplicate Ritz computation, no re-certification of the 210/238 clusters from scratch, and no duplicate consumer-DAG construction is claimed.

---

## 6. Actual 4D SU(2) Wilson verdict and minimal missing input

- **Actual-Wilson `(B°)` at principal fixed boxes**: `OPEN`. The toron threshold supplies only the conditional reduced-model failure halfline under `(P_hol)` with `Omega` bound; actual `(P_hol)` and the uniform oscillation bound are unproved.
- **Actual-Wilson `(B_tun)`**: `OPEN`. The exact reduction is Theorem `L_esc*`: witness boxes are forbidden in `R_fail=(0,f e^{C(h)}]`; the decision reduces to a strict-pass / boundary-equality / strict-fail trichotomy on `W_h ∪ R_strong`. Neither strict pass nor strict fail is proved for actual Wilson; the boundary-equality side is undecided by limiting traces.
- **Actual-Wilson Smith `E`**: `OPEN`. Only dyadic-box placement exclusion holds: `E` forces `2048 l_0 > f e^{C(h)}` with the sharpened `f`; violation refutes `E` under the named hypotheses. Positive `E` requires the inherited pinned-`(B°)` MAC/pinning chain plus actual `(B_tun)`.
- **Mass gap / continuum**: unchanged `OPEN`; this lane supplies no toron-campaign edge or constant to `(H2)_diag`, `BP_loc`, SDPI, constructive existence, or the continuum mass gap.
- **Minimal missing lemma for the next wave**: prove either side of `L_esc*` for actual Wilson, i.e. a fixed-box strict margin `X_cont(s)<c` (or `limsup_N X_N(s)<c`) at some `s in W_h ∪ R_strong` (pass side), or a uniform strict bound `theta(s)>delta` for all `s` in both regions plus the boundary finite-`N` exclusion (fail side), together with actual `(P_hol)` with uniform `Omega <= 27/8` (or `0`). Any weaker statement that ignores the equality boundary or the strong region is not equivalent to `(B_tun)`.

---

## 7. Scope and overclaim guard

| Risk | Correct statement |
|---|---|
| Presenting boundary/strong-region counterexamples as 4D Wilson counterexamples | `F_eq`, the strong-region family and the moving-witness scalar trace are abstract positive trace-class spectra; they decide logical sufficiency of the escape-lemma reduction only. Actual 4D Wilson `(B_tun)` remains `OPEN`. |
| Treating `theta_inf(s)=delta` as failure | `(B°)` is `theta_N<=delta`; limiting equality can be approached from below by finite-`N` traces (`F_eq`), so equality is undecided without the finite-`N` sign. |
| Treating `W_h` as the whole complement of `R_fail` | The complement of `R_fail=(0,f e^{C}]` in `(0,infty)` is `W_h ∪ R_strong` with `R_strong=[e^C,infty)` (`beta<=0`), outside the reduced positive-beta Hamiltonian and not covered by Theorem 1. |
| Reading the old moving `(B_tun)` as official fixed-box `(B_tun)` | They are not equivalent; the moving definition is strictly weaker. Use the official fixed-box definition. |
| Quoting new constants without shape/model | All new thresholds/factors are for the K=238 `a=21/20` reduced constant-mode local-chart model under `(P_hol)`/`(SCAL)` and the stated `Omega` branch; do not mix with the compact quotient `7.79` or other shapes. |
| Claiming actual-Wilson fixed-slice ceiling proves `(B_tun)` or refutes it | That result is a fixed `beta=1,T=1` actual-Wilson ceiling; it is not a principal moving box and gives no `(B_tun)`/`E` verdict. |
| Claiming Laplace-time propagation closes `L_esc*` | It fixes one transfer operator; boxes `s` vary the operator, coupling and volume. No transfer. |
| Claiming Smith `E` from dyadic exclusion | Exclusion only refutes `E` on violation; positive `E` is not proved by the toron threshold. |

---

## 8. Reproducibility and label ledger

```sh
python3 checks.py > checks.log    # pure Python 3 standard library, deterministic, PASS=44 FAIL=0
```

`checks.py` reads the accepted K=238 `a=21/20` cluster certificate read-only and performs exact rational checks (`Fraction`; fixed-point alternating Taylor bounds at `Q=10^50`; exact integer cube comparisons):

- **S0** constants `delta`, `a_*`, `c_1` brackets and `Omega_nz<27/8`.
- **S1** cluster audit: 44 clusters, 238=210+28 states, `lambda_1<4.8045939`, `B_238(1)/delta>694`.
- **S2** sharpened failure thresholds `0.0881838`, `0.2539132` with exact cube condition, ratio `>1`, one-step-below `<1`, and gap thresholds `0.1515907`, `0.6195715` with exact margins and one-step-below failure.
- **S3** sharpened escape factors and dyadic-box factors, exact brackets, strict improvement over prior factors.
- **S4** boundary counterexample `F_eq`: exact `e^{-1/N}<1`, `theta_N<delta`, `theta_inf=delta`, pass/fail logic.
- **S5** strong-region counterexample inequalities and non-emptiness of `W_h`.
- **S6** moving-witness separation loop.
- **S7** exact geometric-coefficient erratum `delta^2/24`.
- **S8** actual-Wilson fixed-slice ceiling constant `X_1>23.0356c`; non-applicability notes.

**Final label ledger.**
- `PROVED`: exact rational `delta`/`a_*`/`c_1` brackets; K=238 `a=21/20` cluster audit and sharpened thresholds `0.0881838`, `0.2539132`, gap thresholds `0.1515907`, `0.6195715`, escape factors `0.7887031671..0.7887031683`, `0.5048667347..0.5048667369` and dyadic factors; moving-witness definition separation; consumer-contract `delta^2/24` erratum; actual-Wilson fixed-slice constant check.
- `PROVED-CONDITIONAL`: single-box failure transfer on `(P_hol)` with bounded `U` and `Omega` bound; exact `(B_tun)` equivalence to `L_esc*` on `(C_box)+(P_hol)+(SCAL)`; dyadic-box placement for Smith `E`; consumer transfer of strict pass to `(B_tun)`/`E` and margin-rate inversion; strict-fail transfer to `not (B_tun)`, `not E`.
- `COUNTEREXAMPLE`: abstract positive trace-class `F_eq` (boundary equality with `(B_tun)` pass despite `theta_inf>=delta`); abstract strong-region family; moving-witness scalar trace; prior fail-side implication and consumer-contract displayed equality family (arithmetic erratum).
- `ERRATUM`: prior `L_esc^-` sufficiency at equality; omission of `R_strong`; displayed moving definition; `delta^2/24` vs `delta`.
- `PROOF SKETCH WITH GAPS`: compact-quotient analytic transfer; actual nonperturbative holonomy potential and nonzero-mode oscillation control; actual principal holonomy reduction.
- `OPEN`: actual 4D SU(2) Wilson `(B°)`, `(B_tun)`, Smith `E`, `(P_hol)` with uniform `Omega`, `(C_box)`, `L_esc*`, nonperturbative `V_eff`, flux gaps, mass gap, Clay.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
