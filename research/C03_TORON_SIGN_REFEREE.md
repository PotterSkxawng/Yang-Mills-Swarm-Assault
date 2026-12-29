# Independent replication and referee audit of the C03 toron effective-potential chain: a reversed master inequality, a Case II region gap, and a surviving certified concavity theorem

## Integrator card

| Field | Content |
|---|---|
| **Campaign / role** | Toron and principal-box effective potential · Adversarial/Red-Team 2 (independent replication/referee) |
| **Ledger item moved** | **C03-L2** (global `V_nz` sign on the fundamental Voronoi cell, compact-quotient analytic transfer, boundary chart gluing). Adversarial pass/fail verdicts on the strongest report C03 claims: the scalar master reduction is **refuted as a proof** (reversed inequality), its small-`beta` Case II proof has a **region gap**, the spherical-majorant step is **proved** by convexity, the compact-quotient transfer at `beta >= 0.0882` **survives**, and the certified Hessian-concavity proof of `V_nz < 0` on `F \ {0}` **survives structural, code and independent float audit** (with scope notes). Actual 4D SU(2) Wilson results remain `OPEN`. |
| **Exact claims / labels** | (1) `COUNTEREXAMPLE` / `ERRATUM`: the report C03 reduction's Lemma 3 (`1-P <= 1-e^{-C sigma}`) is false; its own proof yields the reverse `1-P >= 1-e^{-C sigma}`. Explicit values: `beta=1, x=(0.1,0.1,0.1)`, `1-P=2.556620210e-1 > 1-e^{-C sigma}=2.486544419e-1`; `beta=0.5, x=(0.25,0.25,0.25)`, `9.752998633e-1 > 9.502129001e-1`; `beta=2, x=(0.5,0.5,0.5)`, `8.106861131e-1 > 7.247501506e-1`. (2) `COUNTEREXAMPLE` / `ERRATUM`: the reduction's eq. (3.0) `D_alpha(x) >= G(x)` is false; the correct direction is `D_alpha(x) <= G(x)`. At `beta=1, x=(0.1,0.1,0.1)`, `D=5.367495e-4 < G=7.546503e-3`; at `beta=0.5, x=(0.25,0.25,0.25)`, `D=3.816261e-6 < G=2.509078e-2`; at `beta=2, x=(0.5,0.5,0.5)`, `D=1.291298e-1 < G=2.188276e-1`. Consequence: the reported "exact reduction of global `V_nz<=0` to the scalar master inequality `(S): G>=0`" is invalid; proving `(S)` does not imply `D_alpha>=0` (and the so-called small-`t` proved region also proves only `G>=0`, not `D_alpha>=0`). (3) `PROVED` (referee repair): `f(s)=arcsin^2 sqrt(s)` is strictly convex (`phi(u)=u sqrt(1-u^2)-(1-2u^2)arcsin u` has `phi'(u)=4u arcsin u>0`), so `sigma(x) <= psi(t)=3 sin^2(pi sqrt(t/3))` for fixed `t=|x|^2` follows by Jensen; this removes the "checked numerically" caveat on the spherical majorant, but does not repair (2). (4) `ERRATUM` / gap: the reduction's Lemma 4 Case II asserts `gamma=pi^2/beta > b0 := pi^2/2` for all `0<beta<b0`; actually `gamma > pi^2/b0 = 2` and `q=e^{-gamma}<e^{-2}=0.135335`, not `q<=q0=0.0073`. The claimed bounds `delta<=0.04446`, `eps>=13.65 q`, `eps>2.15 delta` fail in the gap `beta in (2, pi^2/2)`: at `beta=2.5`, `gamma=3.94784 < b0=4.93480`, `q=0.01930 > q0`, `delta=0.120304 > 0.04446`, `eps=0.208394 < 2.15 delta=0.258654`. Referee repair `PROVED`: on the whole Case II (`gamma>2`, `q<=e^{-2}<0.1379`), `A(beta) <= (1+2q/(1-q))^2 (1+2q/(1-q)-8q) <= (1+2.32q)^2(1-5.68q) = 1 - 1.04q - 20.97q^2 - 30.57q^3 < 1`, re-proving `A(beta)<1`. The remaining Lemma 5 branch `A>e^{-1}` in the gap needs `eps>(e-2)delta`; verified numerically (`min eps/delta = 0.79820 > e-2 = 0.71828` on a 61-point grid, `max A = 0.897699` at `beta=2`) but not proved there by the source report. (5) `PROVED` / `SURVIVES`: Lemma 4 Case I bound `C1=0.296396 <= 0.3009`, exact rational margins (`2 pi^2 > 19.73863`, margin `5.8e-4`; `e^{-b0}<q0`; `13.65/6.09=2.24138>2.15`; `6.09 q0=0.044457<0.04446`; `e-2=0.71828<2.15`), identity (2.1) matching a direct lattice sum to `1e-89`, and `C=sum_k c_k=2D/theta`. (6) `PROVED-CONDITIONAL` / `SURVIVES` (compact transfer): the report compact-quotient transfer theorem for every `beta>=441/5000=0.0882` (`a=21/20`) and `beta>=353/4000=0.08825` (`a=1`) is independent of the refuted Theorem 1; its quoted certified K=238 ratios (`1.000637414>1`, `1.001623745>1`; upper-sheet `0.998607192<1`, `0.999542056<1`), threshold order `0.08815<0.0882<0.08825`, and scaling `H_cl(beta)=beta^{-1/3}H_cl(1)` check out against the report K=238 certificate; the cutoff-transfer lemma and the sharp cutoff-method obstruction for `beta<=0.08815` survive (with the monotonicity `B_flat<=B_238<delta` making the obstruction argument explicit). (7) `PROVED-CERTIFIED` / `SURVIVES` (with scope notes): the report Hessian-concavity certificate proves `V_nz(d)<0` on `F \ {0}` and range `[-Omega_nz,0]`: `1742` dyadic leaf boxes at depths `{3:8, 4:55, 5:359, 6:1320}`, `R_T1=N_IMG=1`, 35-digit outward Decimal intervals, build/verify logs `leaves=1742 fails=0` and `VERIFY PASS`, certified minimum diagonal-dominance margin `0.004129656282791474819862673854 > 0`, 12/12 corruption tests rejected; an independent recursive cover check gives `visited=leaf=1742`; an independent float Hessian (separate code, truncation `R=2`) is negative definite on a 286-point alcove grid, all `1742` leaf-box centers (minimum row margin `5.117096`), and 80 corners of the 10 least-margin boxes. Scope notes: the source `verify` routine reuses the same interval engine (`cert_engine.check_box_dd`) and so is a certificate re-check, not a second independent engine; the present referee did not rerun the full 1742-box interval build; a latent code defect in the interval library (`g` interval endpoint pair reversed in `g_gp_gpp_iv`) is harmless because the Hessian discards `g` and uses only `g',g''`. (8) Minor errata: the reduction's claim "next smallest `G=9.4e-14` at `beta=0.1`" omits its own `beta=0.05` corner where exact `G ~ 8.7565e-27` (double-precision `1-exp(-x)` cancellation); and "minimum `0` at `t=0`" lies outside the stated domain `[t1,3/4]`. (9) `NUMERICAL`: the true sign criterion `D_alpha(x)>0` (product formula, high precision) is positive on diagonal and random samples (`min D=5.62e-44` at `beta=0.0882, t=t1`), and the scalar `G>=0` scan gives no negative value; these are consistency checks, not proofs. |
| **Scope** | All verdicts concern the reduced constant-mode / continuum one-loop torus model `V_nz(d)=U_1l(d)-2pi|d|` on the fundamental Voronoi cube and the compact adjoint holonomy quotient `SU(2)^3/Ad(SU(2))`, plus the certified reduced flat-chart Ritz inputs. They are not actual 4D SU(2) Wilson lattice claims. Actual Wilson `(B°)`, `(B_tun)`, Smith `E`, flux/twist gaps and the mass gap remain `OPEN`. |
| **Constants** | `pi in (3.1415926535897931, 3.1415926535897934)`; `b0=pi^2/2=4.934802200544679`; `q0=73/10000=0.0073`; `e^{-b0}=0.007192<q0`; `2pi^2=19.7392088 > 19.73863`; `C1=0.296396<0.3009`; `13.65/6.09=2.24138>2.15`; `6.09 q0=0.044457<0.04446`; `e-2=0.7182818`; `delta=e^{1/8192}-1=1.2207776338e-4`; K=238 ratios `1.001623745`, `1.000637414`, `0.999542056`, `0.998607192`; thresholds `1763/20000=0.08815 < 441/5000=0.0882 < 353/4000=0.08825`; certified Hessian margin `0.004129656282791474819862673854`; `Omega_nz=3.374903941761...`; `64/pi^6=0.066570334`; radial drift `-4/pi=-1.273239544`. |
| **Files** | `REPORT.md` (this note); `referee.py` (pure Python 3 standard library, deterministic, reads the report certificate JSON read-only); `referee.log` (full PASS/FAIL lines); exploratory `explore_s.py`, `explore_direction.py`, `explore_clog.py`, `explore_gap.py`, `check_hess.py`. |
| **One-line public summary** | Independent replication finds a reversed inequality and a small-`beta` region gap in the claimed reduction of the global `V_nz` sign to a scalar inequality, repairs the convexity and `A<1` steps, confirms the compact-transfer constants, and structurally plus numerically corroborates the certified Hessian-concavity proof while keeping actual 4D Wilson open. |
| **Opening exploited** | report C03 reduction note (theta product, `A(beta)<1`, scalar master inequality `(S)`, compact-quotient transfer); report lattice-Gaussian Lemma T and chart-gluing/drift report; report K=238 two-sided Ritz certificate report; report certified Ewald-Hessian concavity report and its `vnz_hessian_cert.json`; prior Weyl-cell range numerics. |
| **Opening -> result -> ledger** | report reduction + report Lemma T + report K=238 + report Hessian certificate -> exact counterexample to Lemma 3/eq. (3.0), convexity proof of `sigma<=psi(t)`, Case II region erratum and `A<1` repair, compact-transfer survival, and certificate structural/float audit -> C03-L2 moves to: **global sign `V_nz<0` on `F\{0}`: `PROVED-CERTIFIED` via the independent Hessian-concavity certificate (not via the refuted scalar reduction); report scalar reduction: `REFUTED/ERRATUM`; spherical majorant: `PROVED`; compact transfer `beta>=0.0882`: `PROVED-CONDITIONAL` (survives); analytic proof of lattice-Gaussian Lemma T / `(S)`: `OPEN`; actual 4D Wilson: `OPEN`.** |

---

## 1. Audit of the report scalar master reduction (C03-L2)

### 1.1 Definitions and exact identities

With `D_alpha(x) := sum_{n in Z^3\{0}} (e^{-alpha|n+x|^2}-e^{-alpha|n|^2})`, the theta product gives the exact identity (verified in `referee.py` against a direct lattice sum to `1e-89` at `beta=1, x=(0.1,0.2,0.3)`)

`D_alpha(x) = 1 - e^{-alpha t} - N(alpha)(1-P(x))`, `P(x)=prod_j prod_k (1-c_k sin^2 pi x_j)`,

with `beta=pi^2/alpha`, `q=e^{-beta}`, `c_k=sech^2((2k-1)beta/2)`, `C(beta)=sum_k c_k=2D(beta)/theta(beta)`, `N=theta(alpha)^3`. The identity (2.1), the Jacobi product (2.2), the relation `C=2D/theta` (2.3), and the case-I bound `A(beta)=N C beta < 1` in the proof of Lemma 4 are confirmed numerically to high precision and algebraically (see `referee.log` Section A1).

### 1.2 Counterexample to Lemma 3 and eq. (3.0)

The source reduction's Lemma 3 (line 69) states `1-P(x) <= 1-e^{-C sigma(x)}`. Its proof (line 71) gives `-log P >= C sigma`, which implies `P <= e^{-C sigma}`, hence

`1 - P(x) >= 1 - e^{-C sigma(x)}`,

the reverse of the displayed statement. Consequently, with `G(x):=1-e^{-alpha t}-N(1-e^{-C sigma})`,

`D_alpha(x) = 1-e^{-alpha t} - N(1-P(x)) <= 1-e^{-alpha t} - N(1-e^{-C sigma(x)}) = G(x)`,

so the claimed eq. (3.0) `D_alpha(x) >= G(x)` is false: the correct direction is `D_alpha <= G`. Proving `G>=0` (the scalar inequality `(S)`) therefore does not imply `D_alpha>=0` or `V_nz<=0`; likewise the "small-`t` region `t<=t1`" item of Theorem 1 proves only `G>=0`, not `D_alpha>=0`.

Explicit high-precision witnesses (`referee.log` A3):

| `beta` | `x` | `1-P` | `1-e^{-C sigma}` | `D_alpha` | `G` |
|---|---|---|---|---|---|
| 1 | (0.1,0.1,0.1) | 2.556620210e-1 | 2.486544419e-1 | 5.367495e-4 | 7.546503e-3 |
| 0.5 | (0.25,0.25,0.25) | 9.752998633e-1 | 9.502129001e-1 | 3.816261e-6 | 2.509078e-2 |
| 2 | (0.5,0.5,0.5) | 8.106861131e-1 | 7.247501506e-1 | 1.291298e-1 | 2.188276e-1 |

In every row `1-P > 1-e^{-C sigma}` and `D_alpha < G`, with `D_alpha > 0` (consistent with the true sign). **Verdict: report reduction Theorem 1 (sign claim) and Lemma 3: FAIL; `COUNTEREXAMPLE/ERRATUM`. The reduction cannot be accepted as a proof of `V_nz<=0` in any region, and any later proof of `(S)` for the stated `G` would be insufficient.** This is independent of, and does not affect, the report Hessian-concavity certificate audited in §3.

### 1.3 Referee repair: the spherical majorant `sigma(x) <= psi(t)` is proved, not numerical

The source reduction leaves `sigma(x)<=psi(t)=3 sin^2(pi sqrt(t/3))` at fixed `t=|x|^2` as "checked numerically (equivalently `t>=t_min(sigma)` if `f(s)=arcsin^2 sqrt(s)` is convex)". The convexity is elementary and unconditional. Put `u=sqrt(s)`, `f(s)=arcsin^2 u`. Then

`f'(s)=arcsin u / (u sqrt(1-u^2))`,

and with `phi(u):=u sqrt(1-u^2) - (1-2u^2) arcsin u`,

`phi(0)=0`, `phi'(u)=4u arcsin u > 0` for `u in (0,1)`,

so `phi>0`, hence `f''(s)>0`: `f` is strictly convex on `[0,1]`. Since `sigma(x)=sum_j f(x_j^2)` and `sum_j x_j^2=t`, Jensen gives `sigma(x) <= 3 f(t/3) = 3 sin^2(pi sqrt(t/3)) = psi(t)` for all `x in F`. **Label: `PROVED`.** This repairs the "numerical" caveat but cannot repair §1.2.

### 1.4 Case II region gap in Lemma 4 and its repair

The source Lemma 4, Case II (line 83) says: "`0<beta<b0`. Put `gamma:=pi^2/beta > b0`, `q:=e^{-gamma}<=q0`". With `b0=pi^2/2`, the hypothesis `beta<b0` gives only `gamma = pi^2/beta > pi^2/b0 = 2`, not `gamma>b0`. Thus `q=e^{-gamma}` ranges up to `e^{-2}=0.135335`, not `q0=0.0073`, and the derived bounds (lines 95-98) apply only for `beta<pi^2/b0=2`; the gap `beta in (2, b0)` is uncovered.

Explicit failure of the quoted Case II bounds (`referee.log` A4b; high precision):

| `beta` | `gamma=pi^2/beta` | `q=e^{-gamma}` | `delta=N-1` | `A` | `eps=1-A` | `2.15 delta` |
|---|---|---|---|---|---|---|
| 2.0 | 4.93480 | 0.00719 | 0.043775 | 0.897699 | 0.102301 | 0.094116 |
| 2.2 | 4.48618 | 0.01126 | 0.069115 | 0.857784 | 0.142216 | 0.148598 |
| 2.5 | 3.94784 | 0.01930 | 0.120304 | 0.791606 | 0.208394 | 0.258654 |
| 3.0 | 3.28987 | 0.03726 | 0.240638 | 0.674416 | 0.325584 | 0.517372 |

At `beta=2.5` (and `2.2`): `gamma<b0`, `q>q0`, `delta>0.04446`, and `eps<2.15 delta`, so the Case II inequalities used in the source proof of `A<1` and of the `A>e^{-1}` branch of Lemma 5 fail there.

**Referee repair of `A<1` (`PROVED`).** For all `beta<b0` we have `gamma=pi^2/beta>2`, hence `q=e^{-gamma}<=e^{-2}=0.135335<0.1379` and `1/(1-q)<=1.16`. Using `theta(gamma)=1+2 sum_{m>=1}q^{m^2} <= 1+2q/(1-q)`, `D(gamma)>=2q`, and `gamma>2`,

`A(beta)=theta(gamma)^2(theta(gamma)-2 gamma D(gamma)) <= (1+2q/(1-q))^2 (1+2q/(1-q)-8q) <= (1+2.32q)^2 (1-5.68q)`.

Expanding gives `(1+2.32q)^2(1-5.68q) = 1 + (4.64-5.68)q + (5.3824-26.3496)q^2 - 30.571q^3 = 1 - 1.04q - 20.97q^2 - 30.57q^3 < 1` for all `q>0`. The same bound also holds in Case I (indeed the source's Case I constant `0.296396<=0.3009` is verified), so `A(beta)<1` for every `beta>0`.

**Remaining Lemma 5 gap.** In the branch `A>e^{-1}` the source proof uses `eps > 2.15 delta` (lines 96-108), which is false in `beta in (2, b0)` (table above). The inequality actually needed for `h(1)>=0` is the weaker `eps > (e-2) delta` (line 107 algebra, which is correct). On the subregion `{beta in [2,b0]: A>e^{-1}}`, a 61-point canonical scan gives `min eps/delta = 0.798204 > e-2 = 0.718282` at `beta=4.39676`, and `max A=0.897699` at `beta=2`; `h(u)>=0` holds on the sampled grid. **Label: necessary hypothesis `eps>(e-2)delta` on this gap: `NUMERICAL`; a proof replacing the invalid `2.15 delta` bound is required for an unconditional Lemma 5 there.** This erratum is independent of §1.2 (Lemma 5 is used only for the invalid `G` bound).

### 1.5 Minor errata in the reduction report

- The report states that after `0` at `t=0`, the next-smallest `g(t)` is `9.4e-14` at `beta=0.1, t=0.7475`. Its own `beta=0.05` grid point has exact `G(beta,0.75)=e^{-60}-e^{-148} ~ 8.76e-27`, which double-precision `1-exp(-x)` cancels to `0`; the `9.4e-14` figure is a float-cancellation artefact, not the next-smallest value. Our stable-form scan gives the `beta=0.1, t=0.75` value `9.36e-14` correctly.
- "minimum `0` at `t=0`" lies outside the domain `[t1(beta), 3/4]` on which `(S)` is asserted.

## 2. Compact-quotient transfer: constants and survival

The report compact-transfer theorem (Theorem 3, Lemma 6) is logically independent of the refuted Theorem 1. Its inputs are the cutoff-transfer lemma and the report K=238 two-sided Ritz certificate:

- Quoted certified ratios match the report K=238 report lines 28-30: at `a=1`, `B_238(1)/delta in (692.795200,692.795547)`, failure threshold certified for `beta>=353/4000=0.08825` with `B_lb/delta_ub=1.001623745>1`, upper sheet `<1` for `beta<=441/5000=0.0882` with `B_ub/delta_lb=0.999542056<1`; at `a=21/20`, `B_238(1)/delta in (694.443767,694.444114)`, failure for `beta>=441/5000=0.0882` with `1.000637414>1`, upper sheet `<1` for `beta<=1763/20000=0.08815` with `0.998607192<1`.
- Threshold order `0.08815<0.0882<0.08825` verified exactly; the scaling `H_cl(beta)=beta^{-1/3}H_cl(1)` under `V=beta^{-1/3}X` gives `lambda_j(beta)=beta^{-1/3}lambda_j(1)`, so one exact check at the endpoint certifies the halfline.
- The cutoff-transfer lemma's comparison `B_{K,R}(beta) >= e^{-eta}B_K^{flat}(beta)` and the choice `eta < (1/3)log(B_K(beta)/delta)` imply `theta(H_{beta,R}) >= 1+B_{K,R} > delta` (using `U_R>=0`, `E_0>=0` and Courant-Fischer `E_j-E_0 <= lambda_j^{(R)}`); the cutoff loss is `O(e^{-c R0^2})` and the chart error `O(R0^2/R^2)`. No gap found. Minor wording: the obstruction for `beta<=1763/20000` is cleanest via Ritz monotonicity `lambda_j^{flat} >= lambda_j`, giving `sum e^{-lambda_j^{flat}} <= B_238(beta) < delta` for every cutoff `R0`, so no cutoff-transferred Ritz lower bound in this trial space can exceed `delta`.
- **Verdict: compact transfer `beta>=441/5000` (`a=21/20`) and `beta>=353/4000` (`a=1`): `PROVED-CONDITIONAL` on the K=238 certificate and cutoff lemma; `SURVIVES` the red-team audit. The obstruction `beta<=1763/20000` for this family: `PROVED` method obstruction; actual compact `theta` below `0.08815`: `OPEN`.**

## 3. Certified Hessian-concavity proof of `V_nz<0`: referee audit

The report concavity certificate (`vnz_hessian_cert.json`) is a separate, post-reduction proof of the global sign: `Ewald` representation, analytic Hessian, symmetry to the Weyl alcove `T={0<=z<=y<=x<=1/2}`, and strict diagonal dominance of `-Hessian` certified in outward-rounded 35-digit Decimal intervals over `1742` dyadic leaf boxes (`R_T1=N_IMG=1`; tail bounds `BT1=0.0081687621990363`, `BTIMG=0.1162576622824666` per entry).

Referee checks (`referee.log` Section B):

- **Structure:** certificate scheme string ends in `vnz-hessian-v1`, precision 35, `R_T1=N_IMG=1`, `max_depth=8`, `n_boxes=1742`, `build_ok=true`, `n_fails=0`; all boxes parse as exact `Fraction`s, are dyadically aligned inside `[0,1/2]^3`, with depth histogram `{3:8, 4:55, 5:359, 6:1320}`; an independently written recursive cover check of `T` visits exactly the `1742` leaf boxes, with no extra or unreachable boxes.
- **Logs:** `certify.log` reports `BUILD PASS leaves=1742 fails=0` (`278.8 s`, 24 workers); `verify.log` reports `VERIFY PASS cert verified {'n_boxes': 1742, 'min_margin': '0.004129656282791474819862673854'}`, `SUMMARY: PASS=15 FAIL=0` with 12/12 corruption changes rejected.
- **Independent float re-evaluation:** a separately written float Ewald Hessian (truncation `R=2`) is negative definite at all `286` sampled alcove-grid points (minimum `det(-H)=497.55`), at all `1742` leaf-box centers (minimum diagonal-dominance row margin `5.117096`), and at the 80 corners of the 10 least-margin boxes (0 violations). Reference checks: `Hessian(0) ~ -11.884 I` (matching `V_nz=-5.942423|d|^2+O(|d|^3)`); `Hessian(1/2,1/2,1/2)` has diagonal `-8.196`, off-diagonal `2.418`, row margins `3.36,5.78,8.20`.
- **Code audit findings:** (i) `verify.py` imports `cert_engine` and calls `ce.check_box_dd`, so its "independent verification" is a certificate re-check sharing the interval engine, not an independent engine; the referee's float check provides the independent corroboration, but the full 1742-box interval build was not rerun by the referee. (ii) `ivlib.py` line 400 encloses the decreasing function `g` as `(a[0][0], b[0][1])` instead of `(b[0][0], a[0][1])`; this latent endpoint defect is unused because `hessian_iv` discards `g` and uses only `g',g''` (both monotone and correctly enclosed). (iii) Tail bound re-derivation: for `|n_i|>1`, `q_min(n)>=2.25` and `|4pi^2 g'' x_i x_j + 2pi g' delta_ij| <= (4pi+4/q)e^{-pi q} <= (4pi+4/q)e^{-3q}`, matching the engine's shell sum; the `t1` tail `4(pi+1/L^2)e^{-3L^2}(24L^2+2)` likewise matches.
- **Earlier draft caveat:** an intermediate version of the concavity report contained unfilled placeholders and no certificate; the final certificate, `verify.log`, and report (with concrete numbers) were produced afterwards. Only the final artifacts are assessed here.
- **Verdict:** **`PROVED-CERTIFIED` (subject to accepting the interval engine, audited above; independent float corroboration)**: `V_nz(d)<0` for all `d in F\{0}`, `V_nz(0)=0`, `min_F V_nz = Omega_1l - sqrt(3)pi = -3.374903941761...`, `max_F V_nz=0`. This settles the global sign in the reduced constant-mode model independently of the refuted scalar reduction.

## 4. What moves, what survives, what stays open

- **Moved/refuted:** report scalar reduction `D_alpha>=G`/Lemma 3: **REFUTED (counterexample + reversed proof)**; `sigma<=psi(t)`: **PROVED** by convexity (referee repair); `A(beta)<1`: **PROVED** with Case II region repair; Lemma 5's `A>e^{-1}` branch in `beta in (2,b0)`: gap identified, necessary inequality numerically supported (`min eps/delta=0.79820>0.71828`) but not proved there by report; compact-transfer theorem: **SURVIVES** (conditional on K=238 certificate and cutoff lemma); report Hessian-concavity certificate: **SURVIVES** structural/code/independent-float audit.
- **Still open (reduced model):** analytic proof of report's lattice-Gaussian Lemma T / of any valid scalar reduction of `D_alpha>=0`; true small-`beta` compact `theta` below `0.08815`; lower bound `V_nz>=-Omega_nz` follows now from the certified concavity range (given the certificate), but pointwise `|grad U_1l|<=2pi` remains unproved.
- **Actual 4D SU(2) Wilson:** `(B°)`, `(B_tun)`, Smith `E`, flux/twist gaps, principal holonomy reduction, nonzero-mode effective action and the continuum mass gap remain `OPEN`; none of the reduced-model or finite-dimensional claims here is an actual-Wilson theorem.

## 5. Reproducibility

```sh
python3 referee.py > referee.log   # pure stdlib, deterministic
```

`referee.log` contains the full PASS/FAIL/ERRATUM lines: Section A audits the reduction (identities, convexity, counterexample, Case II gap and `A<1` repair, `(S)` and true-`D` scans, K=238 transfer constants); Section B audits the report Hessian certificate (structure, cover, independent float Hessian at grid/centers/corners, code notes). Every structural and arithmetic check reports PASS; the adversarial checks report PASS as successful refutations of the cited source statements; the final verdict block records the labels above.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
