# report REPORT - Opening 29: `c2^inf = B_L`, history, and tail attractor (B2 Breach-Independent)

**Slot:** report · **Role:** B2 Breach-Independent (independent second method) · **Snapshot:** 2026-12-23
**Deliverables:** this report, `w37_257_checks.py` (pure Python 3 stdlib, independent implementation), `w37_257_checks_output.txt` (**SUMMARY PASS=46 FAIL=0**), `table_scheme.csv`, `table_cascade.csv`, `table_spectral.csv`, `table_finite_jet.csv`, `table_forcing_frontier.csv`.
**Public submission:** `the release process/submit_public.py --wave report --slot report --theme existence` created inbox `integration/inbox/W37__W37-257__20261223T062711907314Z__spectral-neutral-mode-classification-dini-forcing-frontier-a` (dest `research/report.md` plus checks/table extras). Integrator `ses_d61cdc912ffefxY4f4L6SYnedJ` owns review/commit/push; `the public repository` was not edited.
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`. (`QUOTE`/`CONJECTURE` used only where predecessor text is quoted.)

---

## 0. Bottom line / verdict card

Independent second method: **finite-dimensional spectral/Abel-Dirichlet classification of the tail cascade** (instead of a contraction-ball norm estimate), plus a **Dini-integral forcing frontier** and new exact finite-jet counterexamples. No actual 4D SU(2) Wilson step is closed; the opening's actual-Wilson targets remain `OPEN`.

| Opening-29 target | report verdict | Basis (independent) |
|---|---|---|
| Contraction `||M_0^a||<=C L^{-alpha a}` needed for cascade `c2^inf=c2^loc((I-M_0)^{-1}R_G)` | **Weakened (`PROVED` finite-dim)**: not needed; only absence of visible eigenvalue `1` (and of visible `|lambda|>1`, and Jordan blocks on the unit circle) is needed | Theorem A, §2; exact rotation/Jordan checks |
| Neutral modes: all non-contractions equally bad? | **Refined (`PROVED` + `NUMERICAL`)**: semisimple eigenvalues on the unit circle with `lambda != 1` are **harmless for the log coefficient** (bounded `O(1)` oscillation, can even leave `c2(j)` non-convergent); eigenvalue `1` is the sharp obstruction (history-dependent `log N` / `N log N` growth); Jordan block of size `r>=2` on the unit circle gives `N^{r-1}` growth; `|lambda|>1` gives exponential growth | Theorem A, §2; exact `J_2(-1)` linear, `J_3(-1)` quadratic; exact shooting tables |
| Scheme covariance `C'` at order `u^{-2}` | **`PROVED` erratum in `C2_UNIFORM` §2 display**: exact is `C'=C+B c0-A c1` (matches `C2_ATTRACTOR` (2.2)); `C2_UNIFORM`'s displayed `C+c1 A+c0 c1-c2+2c0B-c0^2 c1` fails 4/4 tuples and witness `phi=u+1/u^2` leaves `C` unchanged while formula gives `C-1`. `A'=A,B'=B` (the load-bearing part) is correct | §3, exact rational Laurent conjugation |
| `c2^inf = B_L` for actual 4D Wilson | **`OPEN`** (as in predecessors); continuum matching `CONJECTURE`/`PROOF SKETCH WITH GAPS`; new spectral formula does not evaluate Balaban `R_G,M_0` | §2, §6 |
| History independence / tail attractor | **`OPEN` for actual Wilson**; contraction-triggered uniform `B_eff` is sufficient, not necessary; tuning constant can be history-independent without pointwise `c2(j)` convergence (§2) | Theorem A; `COUNTEREXAMPLE` classes §4 |
| Exact cascade / determinant shift | **`PROVED` exact rational**: independent 0D determinant toy reproduces `c2^inf-c2^0=5/4`; exact rational matrix cascade with order-6 rotation block matches `c2^loc(V_inf)` formula | §5 |
| Finite-jet obstruction | **`PROVED` analytic/`C^inf` counterexamples strengthened**: certified rational `T_theta` shifts `dR_*/dtheta|_0=R0*^{M+1}/(1-lambda)` at every `M`; polynomial hidden-attractor map with **both `0` and `R_*` linearly attracting** (`F'(0)=F'(R_*)=lambda<1`) matches the `M`-jet of the linear map at `0` and shifts `B_eff` by `ell R_*` | §4; exact rational checks |
| Non-Wilson tails | **Algebra verified**: exact independent rational Wick check of 23-pairing formula, `dz2`, `d2z2`, quadratic tail law (`z2(tV)` degree `<=2`); any linearized non-Wilson direction is classified by Theorem A; positive feedback in local Wilson plaquette already shown in `C2_RG`/`C2_ATTRACTOR` (not re-run here beyond Wick algebra) | §5 |
| Log divergence vs frontier / forcing | **`PROVED` scalar Dini criterion + `NUMERICAL`**: `int^inf F(u)du<inf` iff forcing is integrable; any Laurent tail `O(u^{-2}log^M u)` is summable (`O_h(1)`); `c/u` shifts `B_eff` (log slope); the first non-Laurent term `F=c/(u log u)` is the exact frontier and produces `~(c/A)log log N` divergence, invisible to every finite Laurent jet; `1/(u log u (log log u)^{1+eps})` converges | Theorem B, §3; numerical tables |
| Tuning sign / `B_eff<=B_L` | **`OPEN` independent dynamical condition** for actual Wilson; scheme-invariant `B_eff-B_L`; no structural sign theorem (predecessor local positive feedback + our hidden-attractor classes) | §2, §6 |
| Mass gap / a candidate result | **Not claimed** | - |

---

## 1. Target and predecessor state (what is being tested)

- `C2_UNIFORM` (report) proved, conditional on Smith `(S)`, `(L)`, `(LIN)`: `c2^{(N)}(j)=c2^loc(V_j)` with `V_j` driven by linear map `M_0` plus Gaussian-determinant source `R_G` and `O(g_j^2)` nonlinearity; under `||M_0^{a}||<=C L^{-alpha a}`, `c2^inf=c2^loc((I-M_0)^{-1}R_G)` and `e_N-c_G gamma2 log N = [(c2^inf-B_L)/A_L]log N+O_h(1)`.
- `C2_ATTRACTOR` (report) proved scheme covariance, a conditional nonlinear contracted-tail attractor theorem `(A-RG)`, and `COUNTEREXAMPLE`s: `B_eff<=B_L` is independent; neutral tail `R'=R` breaks history independence; local gauge-invariant `S_W,S_W^2` tails realize both feedback signs.
- an earlier working report (R2) replicated 42/42 checks and fixed the residual map: actual 4D contraction/invariant ball, `B_eff<=B_L`, complex-B print readings, `(B5')` remain `OPEN`.
- This slot's independent angles: (A) linear-tail **spectral classification** without contraction; (B) **Dini forcing frontier**; (C) **hidden-attractor finite-jet obstruction**; (D) independent exact rational checks.

---

## 2. Independent method A - spectral/Abel-Dirichlet classification of neutral modes

### 2.1 Theorem A (linear tail; `PROVED` finite-dimensional algebra)

Let `M` be a linear map on a finite-dimensional real/complex vector space `E`, `R_G in E`, `ell in E^*`, and
`R_j = M^j delta + sum_{a=0}^{j-1} M^a R_G`, `c2(j) = c2^0 + ell(R_j)` (so `c2^loc(V)=c2^0+ell(V)` is linear; the quadratic tail term `Q(V)` is treated in §2.3). Fix `h>0`, `A>0` and weights `w_j=1/(h+A(N-j))` (the exact-shooting harmonic weight of `C2_RG`/`C2_UNIFORM` (1.4) up to the tautological `O_h(1)` reduction). Let `E = E_< ⊕ E_1 ⊕ E_osc ⊕ E_>` be the generalized eigenspace decomposition of `M` for `|lambda|<1`, `lambda=1`, `|lambda|=1 (lambda!=1)`, `|lambda|>1`.

1. **Harmless part (contracting + semisimple oscillatory) (`PROVED`).** Suppose `1` is not an eigenvalue of `M`, `M` is semisimple on `E_osc` (no Jordan blocks for `|lambda|=1, lambda!=1`), and either `E_>={0}` or `ell` vanishes on `E_>` and `R_G` has no `E_>` component. Then
   \[
   \sum_{j=0}^{N-1}\frac{c2(j)}{h+A(N-j)}
   =\frac{B_{\rm eff}}{A}\log N+O_h(1)\quad\text{uniformly bounded as }N\to\infty,
   \qquad
   B_{\rm eff}=c2^0+\ell\big((I-M)^{-1}R_G\big).
   \tag{A1}
   \]
   More precisely, writing `V_<=(I-M_<)^{-1}R_G^<` and `V_osc=(I-M_osc)^{-1}R_G^osc`:
   - the contracting part contributes `(c2^0+ell(V_<))/A log N + O_h(1/N)` (initial `delta^<` term `O_h(1/N)`);
   - the semisimple oscillatory part contributes `ell(V_osc)/A log N` plus a **bounded oscillatory constant** `O(1)` (no decay in `N`; its sign/phase depends on `lambda^N` and on `delta^osc`; initial-`delta` difference is `O(1)` bounded, not `O(1/N)`).
   - **Cascade formula survives without contraction**: `c2^inf=c2^loc((I-M)^{-1}R_G)` is exactly the log coefficient whenever (A1) applies, even if `R_j` and `c2(j)` do not converge.
   - **Proof sketch.** Jordan-normal-form on `E_< ⊕ E_osc`: `|lambda|<1` gives geometric decay; for `|lambda|=1, lambda!=1` the weighted sum `sum_{j<N} lambda^j/(h+A(N-j)) = lambda^N sum_{m=1}^N lambda^{-m}/(h+Am)` converges as `N->inf` (Dirichlet) to `lambda^N C_lambda + O(1/N)`, and constant terms `sum_j 1/(h+A(N-j))=(1/A)log N+O_h(1)`. `I-M` is invertible because `1` is not an eigenvalue. ∎

2. **Eigenvalue `1` is the sharp stationary-neutral obstruction (`PROVED`).**
   - If `ell` does not vanish on the generalized eigenspace `E_1` and an initial history has `delta` with `ell(delta_1)!=0`, the `lambda=1` component adds a constant `ell(delta_1)` to `c2(j)` for all `j`, hence `+(ell(delta_1)/A)log N` divergence (history-dependent tuning slope; recovers the neutral-tail `COUNTEREXAMPLE` `C2_ATTRACTOR` Prop. 2).
   - If `R_G` has a nonzero `E_1` component visible to `ell`, then `sum_{a<j}M^aR_G` grows polynomially/linearly in `j` (`M=I` gives `j R_G`), producing `~N log N` or worse growth of the weighted sum. Eigenvalue `1` is therefore the exact mode that must be excluded or centered (`ell`-invisible).
   - If `ell` annihilates `E_1`, then all `E_1` dynamics (including `R_G^1` and `delta_1`) are invisible to `c2`; the conclusion (A1) holds on the quotient `E/E_1` (even though `I-M` is not invertible globally).

3. **Jordan blocks on the unit circle (`PROVED` asymptotic + exact checks).** Let `lambda` be a unit-circle eigenvalue `!=1` and let a visible Jordan chain have size `r>=2` with `ell(M^j w) ~ lambda^j j^{r-1}`. Substituting `j=N-m` gives
   \[
   \sum_{j<N}\frac{\ell(M^j w)}{h+A(N-j)}
   =\lambda^N \sum_{k=0}^{r-1} c_k N^k \sum_{m=1}^N\frac{\lambda^{-m}(1-m/N)^k}{h+Am}
   \sim C_\lambda\, c_{r-1}\, N^{r-1}\quad (C_\lambda=\sum_{m\ge1}\lambda^{-m}/(h+Am)\ne0\ \text{generically}),
   \tag{A2}
   \]
   so any visible Jordan block (`r>=2`) destroys boundedness polynomially with exponent `r-1`. Exact rational checks: `J_2(-1)` has `W_{10}=0.04980385`, `W_{50}=0.24908335` (`W_{50}/W_{10}=5.001`, linear); `J_3(-1)` has `W_{50}=-5.9877`, `W_{100}=-24.4499`, `W_{200}=-98.7975` (`W_{200}/W_{100}=4.04`, quadratic). In contrast a **semisimple** `lambda=-1` mode (or order-6 rotation) is bounded: exact alternating harmonic sums `N=20,50` are `-0.00036894`, `-0.00083028` (`<1/(h+A)`); exact shooting with `c2(j)=B_L+0.02(-1)^j` gives `dev_N-dev_N^{base} = -9.97e-5` at even `N=5e4..2e5` (constant, no growth) and `+1.02e-4` at odd `N=9999,10001` (sign flip, bounded oscillation); ratio even-N difference `N=1e4` to `N=1e5` is `0.978`.
4. **`|lambda|>1` visible** gives exponential growth (`lambda=2` exact powers; `2^{30}>10^9`).

### 2.2 Interpretation for neutrality, history, and the cascade

- **Contraction is sufficient, not necessary.** `C2_UNIFORM`'s `(LIN)` norm contraction `||M_0^a||<=C L^{-alpha a}` can be weakened (finite-dim) to: no visible eigenvalue `1`, no visible unstable spectrum, semisimple on `|lambda|=1, lambda!=1`. Then the same cascade formula `c2^inf=c2^loc((I-M_0)^{-1}R_G)` gives the log coefficient.
- **Pointwise history independence is not needed even without contraction.** A semisimple oscillatory non-Wilson tail gives a non-convergent `c2(j)` whose weighted average still has the same `B_eff` for every initial history; the initial-history effect is bounded `O(1)` (not `O(1/N)`). If the question is uniform `O_h(1)` in `N` for the tuning deviation, this suffices; if one requires the `O_h(1)` constant itself to be uniform in `delta`, oscillatory visible modes need `ell(M_osc^j delta)=O(1/N)` or should be projected out.
- **Neutral modes are not monolithic:** harmless `E_osc` semisimple vs fatal `E_1` stationary (log/`N log N`) vs Jordan `E_osc` (`N^{r-1}`) vs hyperbolic `E_>` (exponential).
- **Infinite-dimensional caveat (`OPEN`):** the actual Balaban/Smith tail space is infinite-dimensional; extending Theorem A requires Riesz decomposition and uniform control of spectral projections/weights. The exact cascade formula for the actual map and exclusion of a visible `lambda=1` tail mode remain unproved. No 4D claim is made. `PROVED` = finite-dim algebra; `PROVED-CONDITIONAL` for any actual Wilson application.

---

## 3. Scheme covariance - exact Laurent formula and `C2_UNIFORM` erratum

Independent exact rational formal-Laurent conjugation (`w37_257_checks.py` §S2) of `T(u)=u-A-B/u-C/u^2-D/u^3-E/u^4` under `v=phi(u)=u+c0+c1/u+c2/u^2+c3/u^3`, solving the reversion `phi^{-1}` triangularly in `Q[[s]]` (`s=1/v`), gives on four independent rational tuples:
\[
\phi\circ T\circ\phi^{-1}(v)=v-A-\frac{B}{v}-\frac{C'}{v^2}-\frac{D'}{v^3}-\frac{E'}{v^4}+O(v^{-5}),\qquad
A'=A,\quad B'=B,\quad C'=C+B c_0-A c_1.
\tag{3.1}
\]
- `A'=A, B'=B` passed 4/4; `C'=C+B c0-A c1` passed 4/4 and agrees with `C2_ATTRACTOR` (2.2).
- `C2_UNIFORM` §2 line 84 displays `C'=C+c1A+c0c1-c2+2c0B-c0^2 c1`, which disagrees on 4/4 tuples. Minimal witness: `A=2/5, B=C=0, c0=c1=0, c2=1` (i.e. `phi(u)=u+1/u^2`): exact conjugation leaves `C'=0`, while their formula gives `C'-C=-c2=-1` (indeed `phi=u+c2/u^2` first changes `C` at order `u^{-3}`, not `u^{-2}`). This is a **display/computation erratum in a non-load-bearing subclaim**: `A,B` invariance (used everywhere) is correct; `C2_UNIFORM`'s statements about `c2^inf`, threshold/weights do not use the explicit `C'` expression. Fix line 84 to (3.1).
- Decimal 70-digit check of logarithmic change `v=u+a log u`: `B_emp=0.080000000000000000001912...` vs `B+aA=0.08` (PASS). Thus scheme invariance of `B_eff-B_L` (under transported target) stands.

---

## 4. Independent method B - Dini forcing frontier and log-log divergence

### 4.1 Theorem B (scalar exact-shooting forcing; `PROVED`)

Consider the exact-shooting recursion `u_{j+1}=u_j-A-B_0/u_j-F(u_j)`, `u_j>=U_*>0`, `A>0`, starting at terminal `u_N=h`, with continuous `F>=0`, `F(u)->0`, and step decrements in `[A/2,3A/2]` eventually. Then
\[
e_N:=u_0-h-AN=\sum_{j=0}^{N-1}\frac{B_0}{u_j}+\sum_{j=0}^{N-1}F(u_j)
=\frac{B_0}{A}\log N+O_h(1)+\sum_{j=0}^{N-1}F(u_j).
\tag{B1}
\]
Since `F` is decreasing (for large `u`) and `u_j-u_{j+1} in [A/2,3A/2]`, the exact integral sandwich holds:
\[
\frac{2}{3A}\int_{u_N}^{u_0}F(u)\,du\ \le\ \sum_{j=0}^{N-1}F(u_j)\ \le\ \frac{2}{A}\int_{u_N}^{u_0}F(u)\,du
\quad\text{(and tighter }\frac{1}{1.5A},\frac{1}{A}\text{ for step in }[A,1.5A]\text{)}.
\tag{B2}
\]
Consequences:
1. **Integrable forcing (`PROVED`):** if `int_{U_*}^inf F(u)du<inf`, then the forcing contributes only a bounded `O_h(1)` constant; `e_N=(B_0/A)log N+O_h(1)`. Every Laurent remainder `F(u)=O(u^{-2}(log u)^M)` (in particular any finite-order Taylor jet beyond `1/u`) is integrable, so it cannot change the tuning sign.
2. **`1/u` term (`PROVED`):** `F(u)=c/u+O(u^{-2}log^M u)` is absorbed into `B_eff=B_0+c`; it shifts the log slope by `c/A` (no new divergence class). Verified: `F=0.01/u` decade increment `0.0558735` vs `(c/A)ln10=0.0564156` (1.0% finite-h difference).
3. **Dini frontier (`PROVED` if `int F=inf`):** if `int_{U_*}^inf F(u)du=inf`, then `sum F(u_j)->inf`; for `F(u)=c/(u log u)` the integral is `c log log u`, so
   \[
   e_N-\frac{B_0}{A}\log N=\frac{c}{A}\log\log N+O_h(1)
   \tag{B3}
   \]
   (slope `c/A=0.024501`; numerical regression over `N=1e4,1e5` gives `0.026544`, +8.3% finite-`h`/finite-`N`; values `0.00739,0.01452,0.02045` at `N=1e3,1e4,1e5`; integral sandwich `sumF=0.0204523 in [0.0136469,0.0204704]`).
4. **Sharpness below frontier:** `F(u)=c/(u log u (log log u)^{1+eps})` is integrable for every `eps>0` (`int = c/(eps (log log u)^eps)`); at `eps=1` it grows like `c log log log u`. Verified for `(loglog)^2`: `sumF` `0.002645,0.004482,0.005664` at `N=1e3,1e4,1e5` and remainder bounded by the integral tail `c/(A log log u_0)`; `c/u^2`: shift `0.0002383 -> 0.0002435` (decade change `5.3e-6`); `c/u^{1.5}` bounded; non-integrable `c/sqrt u`: `sumF=9.418` at `N=1e5`, matching `(2c/sqrt A)sqrt N` to 5%.
5. **Finite-jet interpretation (`PROVED` in scalar class):** the classes "bounded `e_N`", "`log N`", "`log log N`" are decided by whether `F` has a `1/u` term and whether its remainder is at the exact non-Laurent frontier `1/(u log u)`. A function with a Laurent expansion through order `u^{-2}` is automatically integrable and can never produce `log log N`; divergence beyond `log N` requires failure of Laurent expandability (a transseries tail like `1/(u log u)`), which is invisible to every finite jet and even to any fixed finite number of Laurent coefficients. This is an independent, linear-forcing sharpening of the finite-jet obstruction; it does not assert anything about actual 4D Wilson forcing.

---

## 5. Independent method C - finite-jet obstruction and hidden attractors

### 5.1 Certified `T_theta` family (`PROVED` rational brackets; `COUNTEREXAMPLE` in analytic RG class)

For `F_theta(R)=lambda R+mu+theta R^{M+1}` with `lambda=1/2, mu=1/100, theta=1`, the `M`-jet at `R=0` is identical to `theta=0`, but the attracting fixed point shifts from `R0*=mu/(1-lambda)=1/50`. Exact rational bisection (45 steps from `[0,1/10]`) certifies a small attracting root in dyadic intervals with `F'(R)<1` at the upper endpoint and `g(R0*)<0<g(hi)` (so root `>R0*`):

| `M` | certified shift `lo-R0* > 0` (160-step rational bisection; exact fractions in `table_finite_jet.csv`) | exact `dR_*/dtheta|_0=R0*^{M+1}/(1-lambda)` | `F'(hi)<1` |
|---:|---:|---:|---:|
| 1 | `+8.71215252e-4` | `1/1250 = 8e-4` | `0.54174243` |
| 2 | `+1.60385233e-5` | `1/62500 = 1.6e-5` | `0.50120193` |
| 3 | `+3.20020482e-7` | `1/3125000 = 3.2e-7` | `0.50003200` |
| 5 | `+1.28000295e-10` | `1/7812500000 = 1.28e-10` | `0.5000000192` |
| 10 | `+4.0958e-19` (dyadic `lo` now strictly above `1/50`) | `1/2441406250000000000 = 4.096e-19` | `0.5000000000000001` |

All brackets have `g(lo)<0<g(hi)`, `lo>1/50`, `F'(hi)<1`, and `F` is convex on the interval (small root linearly attracting; the other positive root is repelling). No finite `M` determines `R_*` or `B_eff=B_0+ell R_*`; the effect is `O(theta R_*^{M})` and invisible to any finite-order computation at the pure-Wilson point.

### 5.2 Hidden coexisting attractor matching the `M`-jet (`PROVED` exact rational; `COUNTEREXAMPLE` to finite-jet + local contraction)

For `lambda in (0,1)`, `R_*>0`, define `h(t)=t^{M+1}(M+2-(M+1)t)` (so `h(0)=0, h(1)=1, h'(1)=0`) and
\[
F(R)=lambda R+(1-lambda)R_*\, h(R/R_*).
\tag{C1}
\]
Then `F(0)=0`, `F(R_*)=R_*`, `F'(0)=F'(R_*)=lambda<1`; the perturbation vanishes to order `M+1` at `0`, so the `M`-jet of `F` at `0` equals that of the linear map `R->lambda R`. Yet `0` and `R_*` are **both linearly attracting**, separated by an interior repelling fixed point. Verified exactly with `lambda=1/2, R_*=1, M=1,2,3`: fixed points `0,1`; `F'(0)=F'(1)=1/2`; for `M=1`, `F(R)=R/2+(3R^2-2R^3)/2` has additional fixed point `1/2` with `F'(1/2)=5/4>1`; for `M=2,3` interior repelling brackets `(0.76,0.77)`, `(0.86,0.87)`. Starting at `R_0 in (0.9,1)` converges to `R_*=1` (e.g. `M=1`: `0.9 -> 0.936 -> 0.9621 -> 0.9790 -> ... -> 1`), while `R_0=0` stays at `0`; for `c2=C_0+ell R` the two histories have `B_eff` differing by `ell R_*` (arbitrary by choice of `ell`, `R_*`), while no finite jet at `0` distinguishes them.

**Remark (`C^inf` non-analytic version, `PROOF SKETCH`).** Replacing the polynomial perturbation by a `C^inf` bump flat to all orders at `0` (e.g. `exp(-1/(t(1-t)))` on `(0,1)`) produces a smooth map whose **entire Taylor series** at `0` equals that of the linear map yet has a second attracting fixed point and history-dependent `B_eff`. Thus analyticity (not merely finiteness of jet order) is essential for any pure-Wilson Taylor determination of `B_eff`; all constructions are analytic-class `COUNTEREXAMPLE`s, not actual 4D Wilson.

---

## 6. Independent exact rational checks and cascade testbed

All checks run from this directory: `python3 w37_257_checks.py` (pure stdlib, no network; ~15 s; **46 PASS / 0 FAIL**; output `w37_257_checks_output.txt`, tables listed in header).

- **S0 constants (`PROVED` arithmetic):** `c_G^2*(51/121)=c_*` exact rationals; `c_*/c_G=17/11`; `gamma2=51/121`, `B_L/A_L=17/(11 pi^2)` to 70 digits; `L=3`: `A_L=0.4081465573235`, `B_L=0.0639105608081`.
- **S1 exact rational 23-pairing Wick (`PROVED`, independent `N=2` rational symmetric tensors, `C=diag(3/5,7/3)`):** direct Gaussian expectation `E[report+1/2 report^2]=776285429/102060000` equals the ordered-sum 23-term formula exactly; pairing count `1+3+1+3+15=23`; tail variation `dz2=dq C+a da C+(1/6)da v K+(1/2)da da C` exact (`3521/7200`); `z2(tV)` quadratic in tail scale `t` exactly (`L=2477/2700`, `Q=51/70`). This verifies the algebraic backbone of history-localization `c2=c2^0+Delta_j` and `c2^loc(V)=c2^loc(0)+L(V)+Q(V)` independently; it does not evaluate the actual SU(2) Balaban covariance.
- **S2 exact rational scheme covariance + 70-digit log shift:** §3 above.
- **S3 exact rational 0D determinant toy (`PROVED`):** `D=1+A0^2+2A1^2+1/2 A0A1`, `C=1/D`, `E1=-1/2 log D`, `F2=1/2 C(E1_00+E1_0^2)` gives `dA0 dA1 F2(0)=5/4` exactly (`5/4` reproduces `C2_UNIFORM` §4.1; confirms `c2^inf != c2^0` in the Gaussian class, more explicitly than the prior double-precision table).
- **S3 rational linear cascade (`PROVED` exact):** `M=[[1/2,0,0],[0,0,-1],[0,1,1]]` (contracting `1/2` plus order-6 rotation `R`, eigenvalues `e^{+-i pi/3}`), `R_G=(1,1,0)`, `V_inf=(I-M)^{-1}R_G=(2,0,1)` exact; `V_j=(I-M^j)V_inf` and `c2(j)-c2^inf` exact for `j=0..12` (`table_cascade.csv`; `c2loc(V)=7/10+ell.V+V^T QV`, `ell=(1/5,1,-1/2)`, `Q=diag(1/2,1/3,1/5)`). The transient does not converge (period-6 rotation block) yet `c2^inf=c2^loc(V_inf)` is the Abel/Cesaro log coefficient - exact testbed for Theorem A's non-contracting case.
- **S4 spectral/Abel checks:** exact alternating harmonic sums, exact `J_2(-1), J_3(-1)` powers, exact rotation order 6 & mean zero; backward exact shooting `u_{j+1}=u_j-A-c2_j/u_j` for `N=1e3..2e5` (`residual < 1.9e-7` abs, `<2.3e-12` relative): baseline `dev=-0.82749 (1e3), -0.85817 (1e4), -0.861223 (5e4), -0.861609 (1e5), -0.861803 (2e5)`; oscillatory `c2=B_L+-0.02(-1)^j` bounded `O(1)` history effect with parity sign flip; stationary `c2=B_L+0.01` decade increment `0.0558735` vs `(0.01/A)ln10=0.0564156`; Jordan `J_2(-1)` exact `W_50/W_10=5.001`, `J_3(-1)` float `W_200/W_100=4.04`.
- **S5 finite-jet:** tables/checks §5.
- **S6 forcing frontier:** numerical table `table_forcing_frontier.csv` (7 forcing types × 3 `N`; step residuals all `< 1e-11` absolute, internal check threshold `1e-9`): all Dini predictions verified; details §4.

**Agreement with predecessors:** exact Wick/tail algebra, determinant `5/4`, `B_eff-B_L` scheme invariance, finite-jet obstruction, neutral-tail counterexample, and actual-Wilson `OPEN` status agree with `C2_RG`, `C2_UNIFORM`, `C2_ATTRACTOR`, an earlier working report. **Disagreement:** `C2_UNIFORM` displayed `C'` formula (§3) is wrong; and the blanket reading "contraction is needed for history-independent cascade" is refined by Theorem A (semisimple oscillatory modes are harmless for the log coefficient; Jordan/stationary modes are the true obstructions).

---

## 7. What remains OPEN for actual 4D SU(2) Wilson

1. **Actual `R_G` and `M_0`:** evaluating Balaban/Smith Gaussian-determinant source and linearized activity-carrying map in a fixed scheme; no computation exists in the audited corpus. `c2^inf=B_L=17/(3pi^4)log L` remains `CONJECTURE`/`PROOF SKETCH WITH GAPS` (two-loop matching constant; scheme-dependent finite-step terms).
2. **Spectral assumptions in infinite dimension:** Riesz decomposition / uniform spectral-gap control of the actual linearized tail map; excluding a visible eigenvalue `1` (stationary neutral mode) or centering it; excluding visible unit-circle Jordan blocks/unstable modes; torus/step uniformity.
3. **`B_eff<=B_L` / `B_eff=B_L`:** independent sign/value condition for actual Wilson; predecessors' local gauge-invariant `S_W,S_W^2` feedback shows no structural sign; our hidden-attractor classes show finite-jet/local-contraction data cannot decide it. Actual sign/equality `OPEN`.
4. **Nonlinearity at finite `u`:** Theorem A is linear-tail (quadratic `Q(V)` can be included once `V_j` is bounded; for `M_0` with no visible eigenvalue 1, `V_j` bounded and `Q(V_j)` bounded with `Q((I-M)^{-1}R_G)` limit; quadratic oscillation analogous). Actual Balaban map's nonlinear `O(g^2)` terms are `O(1/u)` in `c2` and summable conditional on `(S),(L),(LIN)` as in `C2_UNIFORM`; not re-proved here.
5. **Forcing frontier:** scalar toy criterion `PROVED`; no claim that actual 4D Wilson truncation/renormalization has a `1/(u log u)` term or lacks a Laurent expansion. It only shows that finite-jet/Laurent data cannot logically exclude such a frontier term; actual Wilson must establish its own remainder.
6. **All actual 4D Wilson, v4 `(P)`, Smith `E`, mass gap, a candidate result:** remain `OPEN`; nothing claimed.

---

## 8. Reproducibility, credits, limits

```sh
cd [redacted]/yang-mills/the working archive
python3 w37_257_checks.py
```
Output: `w37_257_checks_output.txt` (`FINAL SUMMARY PASS= 46 FAIL= 0`), five CSV tables; all arithmetic exact Fractions except explicitly labelled float/Decimal shooting/declared numeric slope fits. No network, no external packages, no writes outside this slot directory.

**Credits (external context read via report and corpus, not copied):** Shoal `shoal/yang-mills-mass-gap` (<https://shoal.club/shoal/yang-mills-mass-gap>, issues #8 and #11); an external public claim Yang-Mills package `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0); Alpöge-Sussman `ethanwsussman/Yang--Mills-LLM-experiment` (cite only, no licence file, no files copied); KITP Yang-Mills Working Group statements 3-4; Goldstein-Guevara `marikgoldstein/qed3-mass-gap` and Hexagon `2611.00321v2`/`2611.00369v2` (Apache-2.0/CC-BY-4.0; 3D abelian Higgs, not 4D pure YM); Francescato Hexagon `2612.00919v3`/`2612.03348v2` (CC-BY-4.0, 3D SU(2)); Piazza-Shen arXiv:2610.35286; Shen arXiv:2611.39042; Nissim arXiv:2510.22788; Misumi arXiv:2612.00849; an external public claim Haldane gap preprint; Grover arXiv:2611.07400; rStation papers (AI-generated, unrefereed, no explicit licence; cite URLs); `arhancanli/yang-mills-mass-gap` (no licence; WIP conditional reduction, not a proof); Yi Yu Zenodo 25530047 (no licence; certified plaquette bounds, fixed spacing); da Silva Jr Zenodo 25508176 (MIT); Smith Zenodo 24094979 (CC-BY-4.0); Rémondière, Maloney, George; `scottnarmstrong/balaban-lean`, `yang-mills-informalization`, `hairer/humanise-yang-mills` (Apache-2.0/CC-BY-4.0). Internal predecessors: `research/C2_RG.md` (report), `research/C2_UNIFORM.md` (report), `research/C2_ATTRACTOR.md` (report), `research/SHOOTING_ERROR.md`, `research/WILSON_C2.md`, `the working archive`, `the working archive`, `the working archive`, `external_research/HANDOFF.md`.

**Limits.** Everything new in this report is finite-dimensional algebra, exact rational/float exact-shooting toy verification, or an abstract analytic-RG-class counterexample. The determinant toy, cascade matrix, `T_theta` and hidden-attractor polynomials, Jordan/rotation modes, and scalar forcing orbits are **not** 4D SU(2) Wilson, not Balaban block averages, and not lattice/Galilean evidence. No actual-Wilson counterexample, no proof of `c2^inf=B_L`, `B_eff<=B_L`, history independence, `(O4c)`, `(LOC2)`, `(I1)`, `(I2)`, v4 `(P)`, Smith `E`, mass gap, or a candidate result is claimed.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
