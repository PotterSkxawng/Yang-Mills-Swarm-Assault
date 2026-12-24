# Toron threshold versus (B°), (B_tun), and Smith E: exact control matrix, non-control theorem, and minimal missing escape-window lemma

## Integrator card

| Field | Content |
|---|---|
| **Wave / campaign / role** | Wave 40 · Campaign C03 · Proof/Breach 4 (P4) |
| **Ledger item moved** | C03-L4 (actual-Wilson relevance: determine rigorously whether the toron/effective-potential threshold controls `(B°)`, `(B_tun)`, and Smith `E`). Proposed change: from `OPEN` to **answered at control-matrix and obstruction level** - conditional single-box `(B°)` control, exact `(B_tun)`/`E` witness-escape necessity only, sharp non-control countermodels showing toron-sector data alone decides neither `(B_tun)` nor `E`, and the minimal missing escape-window lemma isolated with exact constants. Actual 4D SU(2) Wilson targets remain `OPEN`. |
| **Exact claims / labels** | (1) `PROVED` (certified exact computation, reduced constant-mode local-chart model, K=238, a=21/20): `B_238(1)/delta > 694` (`694.443767`); `(B°)` failure for every `beta >= 441/5000 = 0.0882` when `Omega = 0` (ratio `1.000682334`), and for every `beta >= 127/500 = 0.254` when `Omega <= 27/8 = 3.375` (ratio `1.000936791`), tightening the prior `51/200 = 0.255`; gap violation at `beta = 1` (`lambda_1 + Omega = 8.1795939 < 9.01085231`, allowance `a_* - lambda_1 > 4.2062`); gap thresholds `beta >= 19/125 = 0.152` (`Omega=0`) and `beta >= 31/50 = 0.62` (`Omega <= 27/8`). (2) `PROVED-CONDITIONAL` on named `(P) + (P_hol) + (SCAL)` with bounded SO(3)-invariant `U` of dimensionless oscillation `Omega`: any `(B_tun)` witness box must satisfy `beta_eff(s) < 441/5000` with `s > 0.788668 e^{C(h)}` (`Omega=0`), or `beta_eff(s) < 127/500` with `s > 0.504748 e^{C(h)}` (`Omega <= 27/8`); Smith `E` forces the dyadic box `2048 l_0` into the same escape window, i.e. `2048 l_0 > 0.788668 e^{C(h)}` or `> 0.504748 e^{C(h)}`. (3) `PROVED` quantifier lemma: under local transfer convergence at one fixed box, a strict single-box trace pass implies `(B_tun)`; a single-box failure implies nothing for `(B_tun)`. This corrects the prior-wave Family-B claim that a box-level pass in the small-`s` window is compatible with `(B_tun)` failure. (4) `COUNTEREXAMPLE` (abstract positive trace-class transfer class): two completions with identical constant-mode toron sector and identical toron Ritz/threshold data, one satisfying `(B_tun)` and (under the inherited positive consumer bridge) Smith `E`, the other failing `(B_tun)` at every box and violating the proved necessary `E => (B°)` dyadic-box condition; hence no function of reduced toron data alone decides `(B_tun)` or `E`. Also a genuine 2D SU(2) Wilson benchmark (`g^2 = 8/3`, `sigma = 1`): `(B°)` fails at `s = 1` (`theta >= e^{-2} > delta`) yet passes at `s = 11/5` (`theta <= 6.2522e-5 < delta`), so `(B_tun)` holds despite a small-box failure. (5) Minimal missing lemma `L_esc` (escape-window control) isolated and proved sufficient and necessary relative to the established package. |
| **Scope** | Certified Ritz inequalities and thresholds hold in the reduced constant-mode SO(3)-invariant local-chart Hamiltonian `H_cl(beta)` plus bounded SO(3)-invariant `U`. The non-control completions are abstract positive-spectrum transfer families, not 4D Wilson models. The 2D SU(2) benchmark is an exact 2D Wilson heat-kernel statement, not 4D. Compact-quotient analytic transfer is `PROOF SKETCH WITH GAPS`; actual 4D SU(2) Wilson `(B°)`, `(B_tun)`, Smith `E`, mass gap and Clay remain `OPEN`. |
| **Constants** | `c = 1/8192`; `delta = exp(c) - 1` with `122077/1e9 < delta < 122078/1e9` (exact bracket width `1.22e-36`); `a_* = log(1/delta) in (9.01085231, 9.01085232)`; `c_1 = 11/(3 pi^2) in (0.371511005172, 0.371511007538)`; `Omega_nz = 3.3749039418 < 27/8 = 3.375`; `lambda_1 < 4.8045939`; thresholds `441/5000`, `127/500`, `19/125`, `31/50`; escape factors `0.7886687759..0.7886687771` and `0.5047487911..0.5047487933`; dyadic `l_0` factors `3.8509218e-4` and `2.4645937e-4`; non-control gaps `e^{-9.00} > delta`, `e^{-9.02} < delta`; 2D benchmark values `e^{-2} > delta`, `6.2522e-5 < delta`. |
| **Files** | `REPORT.md` (this report), `checks.py` (pure Python 3 standard library, deterministic), `checks.log` (`PASS=30 FAIL=0`), `cert238_a21_20.json` (read-only certified K=238 a=21/20 cluster brackets), exploratory `explore.py`/`explore2.py`. |
| **One-line public summary** | Exact control matrix and sharp non-control theorem for the toron threshold against `(B°)`, `(B_tun)`, and Smith `E`, with sharpened certified thresholds, exact escape-window constants, and the minimal missing escape-window lemma isolated. |
| **Opening exploited** | Prior-wave K=238 two-sided Ritz interval certificate at `a=21/20` (`B_238(1)/delta in (694.443767, 694.444114)`, failure halfline `beta >= 441/5000`, Ritz upper sheet `beta <= 1763/20000`); min-max added-potential trace/gap bounds; scaling `V = beta^{-1/3} X`; prior escape-window bridge and consumer chain for Smith `E`; prior extension/lift/conical/`E_harm`/`cW` obstructions; prior consumer DAG and scope verdicts. |
| **Opening -> result -> ledger** | Certified K=238 thresholds + quantifier audit + exact non-control constructions -> exact control matrix with sharpened `Omega <= 27/8` threshold `0.254`, escape factors, corrected Family-B quantifier, indistinguishability countermodels, and minimal missing lemma `L_esc` -> C03-L4 answered at model/obstruction/conditional level; actual 4D Wilson `OPEN`. |

---

## 0. Verdict at a glance

1. **`(B°)` at one box is conditionally controlled (`PROVED` in the reduced model; `PROVED-CONDITIONAL` on `(P_hol)` for one box).** At a box `s` with `beta = beta_eff(s)`, assume `(P_hol)`: in dimensionless units `\widehat H_hol = \widehat H_cl(beta) + U`, `U` bounded measurable SO(3)-invariant, `Omega = sup U - inf U`. Then `theta(s) >= e^{-Omega} B_K(beta)` and `s(E_1 - E_0) <= beta^{-1/3} lambda_1(1) + Omega`. From the certified K=238 `a=21/20` cluster bounds:
   - `Omega = 0`: `(B°)` fails for every `beta >= 441/5000 = 0.0882` (exact ratio `1.000682334 > 1`).
   - `Omega <= 27/8 = 3.375` (covering `Omega_nz = 3.3749039418`): `(B°)` fails for every `beta >= 127/500 = 0.254` (exact ratio `1.000936791 > 1`), improving the prior `51/200 = 0.255`.
   - Gap form: `lambda_1 < 4.8045939`, so at `beta = 1` and `Omega <= 27/8`, `lambda_1 + Omega = 8.1795939 < 9.01085231 = a_*`; allowance `a_* - lambda_1 > 4.2062`. Gap failure for all `beta >= 19/125 = 0.152` (`Omega=0`) and `beta >= 31/50 = 0.62` (`Omega <= 27/8`).
2. **`(B_tun)` and `E` are not controlled by the threshold in the negative direction; only an exact witness-escape necessity follows (`PROVED-CONDITIONAL`).** Under `(P)`, `(P_hol)` at every box with `Omega <= 27/8`, and `(SCAL)`, any `(B_tun)` witness box must satisfy `beta_eff(s) < 127/500`, i.e. `s > 0.504748 e^{C(h)}`; for `Omega = 0`, `beta_eff(s) < 441/5000`, i.e. `s > 0.788668 e^{C(h)}`. Smith `E`, via the proved `E => (B°)` dyadic-box step, forces `2048 l_0 > 0.504748 e^{C(h)}` (or `> 0.788668 e^{C(h)}` when `Omega = 0`); if a proposed `l_0` has `beta_eff(2048 l_0)` at or above the threshold, `E` is refuted under the named hypotheses. No sufficiency for `E` or `(B_tun)` follows from the threshold.
3. **Quantifier audit corrects the prior-wave Family-B reading (`PROVED` under local transfer convergence).** Since `(B_tun)` is `exists t_0 > 0` such that for all large `N` a witness `T_0 in [3, N t_0]` exists, a strict single-box pass `theta(s_0) < delta` at one fixed box `s_0` with local transfer convergence proves `(B_tun)` by taking `t_0 > s_0`. Thus the prior Family-B statement ("passes on `s <= s_0`, yet `(B_tun)` fails") is incorrect: that family has a witness at `t_0 = s_0` and satisfies `(B_tun)`. What fails to prove `(B_tun)` is a box pass without convergence/uniformity, or a pass only on a sequence escaping as `N -> infinity`.
4. **Sharp non-control theorem (`COUNTEREXAMPLE`, abstract positive trace-class spectra).** Construct completions `A/P` and `C` sharing the *same* constant-mode toron sector at every `s` (hence identical Ritz bounds, identical threshold halfline, identical toron effective-potential data): common sector has one excitation with gap `g_cm(s) = 9.00` for `s <= 1`, rising to `9.02` for `s >= 2`. Completion `P` adds only high modes (gap `>= 20`): at `s = 2`, `theta_P(2) = e^{-9.02} < delta`, so `(B°)` passes and `(B_tun)` holds. Completion `C` adds a persistent nonconstant-sector excitation of gap `9.00` at every `s`: `theta_C(s) >= e^{-9.00} > delta` for every box, so `(B°)` fails everywhere and `(B_tun)` fails. The same pair separates Smith `E` under the inherited positive consumer bridge and its proved converse `E => (B°)` at the dyadic box. Hence the map from toron-sector data to `(B_tun)` or `E` is not a function: nonconstant-sector input is logically indispensable.
5. **Genuine 2D Wilson benchmark (`PROVED`, exact 2D heat-kernel spectrum).** For 2D SU(2) Wilson at `g^2 = 8/3` (`sigma = 1`), `theta(s) = sum_{j in N + 1/2} exp(-(8/3) s^2 j(j+1))`. At `s = 1`, `theta(1) >= e^{-2} > delta`, so `(B°)` fails; at `s = 11/5`, exact rational Taylor bounds give `theta(11/5) <= 6.2522e-5 < delta`, so `(B°)` passes and `(B_tun)` holds. Thus even in a genuine Wilson gauge theory (2D, not 4D), box-level toron failure at small `s` does not refute `(B_tun)`.
6. **Minimal missing lemma `L_esc` (escape-window control).** Relative to `(P) + (P_hol) + (SCAL)` + compact-quotient transfer + `Omega <= 27/8`, deciding actual-Wilson `(B_tun)` and `E` from the toron threshold is *equivalent* to controlling the full transfer trace on the escape window `W_h = {s : 0 < beta_eff(s) < 127/500}` (or `< 441/5000` for `Omega = 0`). The missing input is a single dichotomy: either (pass side) there exists one fixed `s_* in W_h` with `theta_full(s_*) < delta` and local convergence, which proves `(B_tun)` and (with the inherited positive bridge) `E`; or (fail side) `theta_full(s) >= delta` for every `s in W_h`, which combined with the reduced failure on `beta_eff >= 127/500` proves `not (B_tun)` and `not E`. Neither side follows from toron data (Theorem 4); actual 4D SU(2) Wilson `(B°)`, `(B_tun)`, `E` remain `OPEN`.

---

## 1. Setting, definitions, and named hypotheses

Use the conventions of the principal-box transfer framework. For normalized Wilson transfer eigenvalues `1 = r_0 >= r_1 >= ... >= 0` on the spatial torus `(2T_0)^3` with temporal extent `T_0`,
\[
X_{T_0} := \log \operatorname{Tr} R^{T_0} = \log\Bigl(1 + \sum_{j\ge1} r_j^{T_0}\Bigr), \qquad
(B^\circ):\ X_{T_0} \le c := \frac1{8192}.
\]
With `delta := e^c - 1`, `a_* := log(1/delta)`, and `theta(s) := sum_{j>=1} e^{-s(E_j-E_0)}`, the box criterion is `(B°) <=> theta(s) <= delta <=> X(s) <= c`.

- **`(P)`**: spectral convergence of finite-`N` transfer spectra to a self-adjoint renormalized principal-box Hamiltonian. `OPEN` for actual 4D Wilson.
- **`(P_hol)`**: on the constant-holonomy sector in dimensionless units `\widehat H = s H`, the Hamiltonian is
  \[
  \widehat H_{\rm hol} = \widehat H_{\rm cl}(\beta) + U,\qquad
  \widehat H_{\rm cl}(\beta) = -\frac{1}{4\beta}\Delta_V + \beta W(V),\quad W(V) = \sum_{i<j} |v_i \times v_j|^2,
  \]
  acting on SO(3)-invariant functions of the constant-link matrix `V in R^{3x3}`, with `U` bounded measurable SO(3)-invariant and dimensionless oscillation `Omega := sup U - inf U`. Transfer from actual Wilson is `PROOF SKETCH WITH GAPS` / `OPEN`.
- **`(SCAL)`**: exact principal scaling `beta_eff(s) = c_1 (C(h) - log s)` with `c_1 = 11/(3 pi^2)`, up to `o(1)` in the asymptotic form.
- **`(P_loc)`**: local convergence of the finite-`N` normalized trace at one fixed box `s_0` in a neighborhood of `s_0`, with the tail control needed to pass `theta_finite < delta` to the limit.
- **`(B_tun)`**: `exists t_0 > 0` such that for all sufficiently large `N` there exists `T_0 in [3, N t_0]` with `(B°)` at the tuned coupling; equivalently a witness box of fixed physical size `s = T_0/N <= t_0`.
- **Smith `E`**: the Smith defect condition used in the prior consumer chain. Two inherited facts are cited, not reproved here: `E => (B°)` at the dyadic box `T_1 = 2048 l_0`, and the positive route `(B°)` at a pinned box `=> D(2T_0) <= Phi(1/8192) < 2/137` and, along tuning with `MAC`, `M2`, admissible boxes, and ratio `t_1/t_0 >= 14.32547591`, `E`.

All certified inequalities below use exact rational arithmetic in `checks.py`: fixed-point Taylor bounds `L/Q <= exp(-y) <= U/Q` with `Q = 10^50`, exact rational `delta` bracket from the certified seed, exact rational cube-root ceilings `X^3 >= 1/beta`, and exact `Fraction` comparisons. Floating point appears only in displayed decimal summaries and in an initial cube-root estimate that is then corrected by exact integer comparisons.

---

## 2. Exact `(B°)` control in the reduced constant-mode model

### Theorem 1 (certified single-box control; `PROVED` reduced model, `PROVED-CONDITIONAL` on `(P_hol)` for the transfer)

Let `K = 238` and `a = 21/20`. Let `lambda_j` be the certified Ritz upper bounds at `beta = 1` from the 44 exact rational cluster brackets (36 even blocks, 210 states; 8 odd blocks, 28 states) with denominator `10^7`, and let `B_238(beta) := sum_{j=1}^{237} exp(-beta^{-1/3} lambda_j)`.

1. **Scaling and min-max.** Under `V = beta^{-1/3} X`, `W(cV) = c^4 W(V)` gives `\widehat H_cl(beta) = beta^{-1/3} \widehat H_cl(1)` with scaled trial parameter `a beta^{2/3}`. For bounded SO(3)-invariant `U` of dimensionless oscillation `Omega`, min-max gives
   \[
   s(E_j - E_0) \le \beta^{-1/3} \lambda_j + \Omega,\qquad
   \theta(s) \ge e^{-\Omega} B_K(\beta).
   \]
2. **Certified bounds.** From the exact cluster brackets: `lambda_0 < 3.2683719`, `lambda_1 < 4.8045939`, `B_238(1)/delta > 694` (`694.443767` actual lower bound with the exact `delta` bracket).
3. **All-beta failure halfline.** For any rational `X` with `X^3 >= 1/beta`, monotonicity in `beta` gives `B_238(beta') >= sum_j exp(-X lambda_j)` for all `beta' >= beta`. Exact evaluation yields:
   - `Omega = 0`: at `beta_0 = 441/5000 = 0.0882`, `X = 70203779469/31250000000`, lower ratio `B_lb/delta_ub = 1.000682334 > 1`. Hence `(B°)` fails for every `beta >= 0.0882`.
   - `Omega <= 27/8 = 3.375`: at `beta_U = 127/500 = 0.254`, `X = 315804821897/200000000000`, lower ratio `e^{-27/8} B_lb/delta_ub = 1.000936791 > 1`. Hence `(B°)` fails for every `beta >= 0.254`, improving the prior `51/200 = 0.255` (consistency: ratio `1.011756902` at `0.255`).
4. **Gap form.** With `lambda_1 < 4.8045939` and `Omega <= 27/8`, at `beta = 1`:
   `lambda_1 + Omega = 8.1795939 < 9.01085231 < a_*`, margin `0.8312584`; allowance `a_* - lambda_1 > 4.2062` (exact lower bound `4.20625841`). For all `beta >= beta_g` with rational `X^3 >= 1/beta_g`, `X lambda_1 + Omega < a_*` implies `s(E_1 - E_0) < a_*`, violating the necessary gap `s(E_1 - E_0) >= a_*`. Certified rational gap thresholds:
   - `Omega = 0`: `beta_g = 19/125 = 0.152`, `X = 936890441961/500000000000`, `X lambda_1 = 9.0027562 < 9.01085231`.
   - `Omega <= 27/8`: `beta_g = 31/50 = 0.62`, `X = 23454855723/20000000000`, `X lambda_1 + 27/8 = 9.0095528 < 9.01085231`.

**Scope.** Theorem 1 is a theorem about the reduced constant-mode Hamiltonian with added bounded `U`. It transfers to a single actual box only under `(P_hol)`; compact-quotient transfer is not used for a single box but remains needed for uniform statements. The `Omega <= 27/8` branch covers bounded SO(3)-invariant extensions of `V_nz` whose oscillation is `Omega_nz`; it does not cover unbounded, singular, or non-periodic zero-point pieces. The prior X3 observations (`E_harm(alpha) = 2|alpha|` has Weyl-alcove oscillation `2 sqrt(3) pi = 10.8828`, and `cW` shifts `beta' = sqrt(beta(beta+c))`) are therefore load-bearing caveats: any actual nonzero-mode potential must be shown to lie in the stated `Omega` budget and at the same renormalized `beta`.

---

## 3. Escape-window necessity for `(B_tun)` and Smith `E`

### Theorem 2 (box-pass quantifier lemma; `PROVED` under `(P_loc)` at one fixed box)

Assume `(P_loc)` at one fixed box `s_0 > 0`.

1. **Strict pass implies `(B_tun)`.** If `theta(s_0) < delta` (strict, or `<= delta` with a uniform finite-`N` margin in a neighborhood), choose any `t_0 > s_0`. Then for all sufficiently large `N`, `T_0 = floor(N s_0)` satisfies `T_0 in [3, N t_0]` and `X_{T_0}(beta_N) <= c`; hence `(B_tun)` holds.
2. **Single-box failure is not a refutation.** If `theta(s_1) > delta` at a single box `s_1`, no conclusion about `(B_tun)` follows, because a witness may exist at another scale `s_0`.
3. **Correction of the prior Family-B statement.** A family with `theta(s) < delta` on `s <= s_0` (as in the prior abstract Family B: gap `a_* + epsilon` for `s <= s_0`) satisfies `(B_tun)` by taking `t_0 = s_0`; it is not a counterexample to "box pass implies `(B_tun)`". What can fail to prove `(B_tun)` is a pass only at boxes whose physical size tends to `0` or `infinity` as `N` grows, or a pass at the boundary `theta = delta` without margin and without convergence.

**Proof.** Immediate from the definitions and `(P_loc)`; the witness `T_0 = floor(N s_0)` has `T_0/N -> s_0`, `T_0 <= N t_0`, `T_0 >= 3` for large `N`, and the tuned coupling converges to `beta_eff(s_0)`. Parts 2 and 3 follow by direct negation and substitution.

### Theorem 3 (escape-window witness exclusion; `PROVED-CONDITIONAL` on `(P) + (P_hol) + (SCAL)` plus an `Omega` bound)

Assume `(P)` at every box, `(P_hol)` with bounded SO(3)-invariant `U` and the same dimensionless bound `Omega`, and exact `(SCAL)`. If `(B_tun)` holds, there is a fixed witness box `s` with `theta(s) <= delta`; at that box Theorem 1 forbids `beta_eff(s)` in the certified failure halfline. Hence:

- **`Omega = 0` branch.** Any witness satisfies `beta_eff(s) < 441/5000 = 0.0882`. With `c_1 in (0.371511005172, 0.371511007538)`, this is
  \[
  s > \exp\Bigl(C(h) - \frac{0.0882}{c_1}\Bigr) = f_0\, e^{C(h)},\qquad
  f_0 \in (0.7886687759,\ 0.7886687771).
  \]
  Exact rational bracket: `788668/10^6 < f_0 < 788669/10^6`.
- **`Omega <= 27/8` branch.** Any witness satisfies `beta_eff(s) < 127/500 = 0.254`, i.e.
  \[
  s > \exp\Bigl(C(h) - \frac{0.254}{c_1}\Bigr) = f_U\, e^{C(h)},\qquad
  f_U \in (0.5047487911,\ 0.5047487933).
  \]
  Exact rational bracket: `504748/10^6 < f_U < 504749/10^6`.
- **Smith `E` dyadic-box consequence.** Combining the inherited `E => (B°)` at `T_1 = 2048 l_0` with Theorem 1: under the same hypotheses, `E` forces `beta_eff(2048 l_0) < 441/5000` (or `< 127/500` for `Omega <= 27/8`), equivalently
  \[
  2048 l_0 > f_0 e^{C(h)}\quad\text{or}\quad 2048 l_0 > f_U e^{C(h)}.
  \]
  The certified rational brackets give `l_0 > 3.85e-4 e^{C(h)}` (`Omega=0`) and `l_0 > 2.46e-4 e^{C(h)}` (`Omega <= 27/8`). If a proposed `l_0` violates this inequality, `E` is refuted under the named hypotheses. This is a necessary condition only: no positive `(B_tun)` or `E` conclusion follows, and the positive `E` route remains the inherited pinned-`(B°)` `Phi`/`MAC` chain.

**Sharpness of the certified constants.** The failure ratios at the rational thresholds are `1.000682334` (`0.0882`) and `1.000936791` (`0.254`); the numerical roots are approximately `0.08818` and `0.25391`, so `441/5000` and `127/500` are within about `2.4e-4` and `9e-5` of the K=238 `a=21/20` Ritz crossing. Gap thresholds `19/125 = 0.152` and `31/50 = 0.62` lie within `4.1e-4` and `4.3e-4` of the numerical roots `0.15159` and `0.61957`. `checks.py` certifies every quoted inequality with exact rational arithmetic.

---

## 4. Sharp non-control theorem and Wilson/2D benchmarks

### Theorem 4 (indistinguishability of toron data; `COUNTEREXAMPLE`, abstract positive trace-class transfer class)

Let `theta_cm(s)` be a common constant-mode (toron) sector trace, taken as a positive sum of exponentials with the same spectrum in both completions. Concretely, let a single common excitation have gap
\[
g_{\rm cm}(s) = \begin{cases} 9.00, & s \le 1,\\ \text{monotone interpolation } \in [9.00, 9.02], & 1 < s < 2,\\ 9.02, & s \ge 2, \end{cases}
\qquad \theta_{\rm cm}(s) = e^{-g_{\rm cm}(s)}.
\]
Define two completions of the full transfer trace:
- **Completion `P`** (passing): `theta_P(s) = theta_cm(s) + theta_high(s)` with all additional modes having gap `>= 20` (so `theta_high(s) <= N e^{-20s}` negligible; at `s = 2`, `theta_P(2) = e^{-9.02} + tiny < delta`).
- **Completion `C`** (failing): `theta_C(s) = theta_cm(s) + e^{-9.00} + theta_high(s)`; the extra persistent nonconstant-sector branch has gap `9.00` at every `s`.

Exact rational checks certify `e^{-9.00} > delta_ub` and `e^{-9.02} < delta_lb` (so the strict margin is uniform around `s = 2` by continuity). Then:

1. **Identical toron data.** Completions `P` and `C` have the identical constant-mode toron sector `theta_cm(s)` for every `s`, hence identical Ritz bounds, identical threshold halfline (both fail the reduced-model criterion for all `beta_eff >= beta_c`, since `g_cm <= 9.00 < a_*` there), and identical toron effective-potential data.
2. **Opposite `(B_tun)` outcomes.** In `P`, `theta_P(2) < delta`, so under the local transfer convergence of Theorem 2, `(B_tun)` holds with witness `t_0 > 2`. In `C`, `theta_C(s) >= e^{-9.00} > delta` at every `s`, so `(B°)` fails at every box and `(B_tun)` fails.
3. **Opposite Smith `E` outcomes under the inherited bridge.** In `C`, `E` fails because the proved necessary condition `E => (B°)` at the dyadic box is violated at every box. In `P`, at any pinned box in the passing region `theta_P < delta` with margin, the inherited positive route gives `D(2T_0) <= Phi(1/8192) < 2/137`, and along tuning with `MAC`, `M2`, admissible boxes and the ratio hypothesis yields `E`. Without the inherited bridge hypotheses, the `(B_tun)` separation (2) alone is unconditional in the abstract positive-spectrum class.
4. **Corollary (non-control).** There is no function of the reduced constant-mode toron spectral data alone that decides `(B_tun)` or Smith `E`: two completions with identical toron data have opposite outcomes. The extra input must concern the nonconstant sectors, i.e. the escape-window behavior of the full transfer trace.

**Not a 4D Wilson counterexample.** These completions are positive trace-class spectra (spectra of positive self-adjoint transfer operators in a diagonal basis) but not reflection-positive 4D SU(2) Wilson transfer operators. The theorem is a logical separation for the bridge chain, not a construction of a 4D gauge theory; actual 4D Wilson remains `OPEN`.

### Theorem 5 (genuine 2D SU(2) Wilson quantifier benchmark; `PROVED`, exact 2D heat-kernel spectrum)

For 2D SU(2) Wilson theory on the principal box at `g^2 = 8/3` (`sigma = 1`), with `x = 2 sigma s^2 = 3 g^2 s^2 / 4 = 2 s^2`, the excited transfer ratios are `e^{-x m(m+2)/3}` for `m >= 1`, so
\[
\theta_{2D}(s) = \sum_{m \ge 1} e^{-x m(m+2)/3} = \sum_{j \in \mathbb{N} + 1/2} e^{-(8/3) s^2 j(j+1)}.
\]
Exact rational Taylor bounds certify:
- `s = 1`: first term `j = 1/2` is `e^{-2} > delta_ub = 1.2207776...e-4`, so `theta_{2D}(1) > delta`; `(B°)` fails.
- `s = 11/5 = 2.2`: the terms are `e^{-242/25}`, `e^{-1936/75}`, `e^{-242/5}`, followed by the tail. The tail from `j = 2` (step `1/2`) satisfies `2 e^{-1936/25} < e^{-242/5}` exactly, so `theta_{2D}(11/5) <= e^{-242/25} + e^{-1936/75} + 2 e^{-242/5} <= 6.2522e-5 < delta_lb`; `(B°)` passes.
Hence in this genuine 2D Wilson gauge theory, `(B°)` fails at `s = 1` yet `(B_tun)` holds by the witness `s = 11/5`. This is a 2D Wilson benchmark only, not a 4D SU(2) claim.

---

## 5. Minimal missing lemma `L_esc`

Fix the strongest certified branch `Omega <= 27/8` (`Omega = 0` is the same statement with `127/500` replaced by `441/5000` and `f_U` by `f_0`). Define the escape window
\[
W_h := \{ s > 0 : 0 < \beta_{\rm eff}(s) < 127/500 \},\qquad
\beta_{\rm eff}(s) = c_1(C(h) - \log s).
\]
On `{s : beta_eff(s) >= 127/500}`, Theorem 1 already proves `(B°)` failure under `(P_hol)` and `Omega <= 27/8`. Therefore, under `(P) + (P_hol) + (SCAL)` + bounded `U` with `Omega <= 27/8` + local transfer convergence, the entire remaining content of C03-L4 is:

> **Lemma `L_esc` (escape-window trace control).** For the actual Wilson principal-box transfer at each cutoff parameter `h`, the full trace `theta_full(s)` on the escape window `W_h` satisfies one of the two exhaustive alternatives:
> - **(Pass side `L_esc^+`)** there exists one fixed `s_* in W_h` (or at the boundary `s_* = f_U e^{C(h)}` with a strict margin and local convergence) such that `theta_full(s_*) < delta`; or
> - **(Fail side `L_esc^-`)** `theta_full(s) >= delta` for every `s in W_h`.

**Sufficiency (`PROVED-CONDITIONAL`).** `L_esc^+` gives `(B°)` at the fixed witness box `s_*`; Theorem 2 then proves `(B_tun)`, and the inherited positive consumer bridge proves Smith `E`. `L_esc^-`, combined with Theorem 1 on the complementary region `beta_eff >= 127/500`, shows `(B°)` fails at every box, so `(B_tun)` fails; and `E => (B°)` at the dyadic box gives `not E`.

**Necessity / non-derivability from toron data.** Theorem 4 gives two completions with identical constant-mode toron data, one realizing `L_esc^+` and the other `L_esc^-`. Therefore `L_esc` cannot be deduced from the reduced toron spectrum, Ritz bounds, or effective-potential threshold alone: it is a genuine statement about the nonconstant sectors / full transfer trace. The prior observations that the noncommuting adjoint determinant has a conical `2|Z|` term, that `E_harm = 2|alpha|` has oscillation `2 sqrt(3) pi = 10.8828` exceeding the K=238 allowance `6.543111` and the `Omega <= 27/8` branch, and that `cW` shifts `beta` by `beta' = sqrt(beta(beta+c))`, show that `L_esc` cannot be replaced by a formal commuting-torus formula either. Actual 4D SU(2) Wilson `(B°)`, `(B_tun)`, `E` therefore remain `OPEN` until `L_esc` (or an equivalent full-transfer escape-window theorem) is proved for actual Wilson.

---

## 6. Control matrix

| Target | What the toron threshold proves | Exact constants | Required hypotheses | What it does not prove |
|---|---|---|---|---|
| **`(B°)` at a single box `s`** | Failure whenever `beta_eff(s)` is in the certified halfline; gap failure likewise | `beta_eff >= 441/5000 = 0.0882` (`Omega=0`); `beta_eff >= 127/500 = 0.254` (`Omega <= 27/8`); ratio `1.000682334` / `1.000936791`; gap `beta >= 19/125`, `31/50`; allowance `a_* - lambda_1 > 4.2062` | `(P_hol)` at the box, bounded SO(3)-invariant `U`, dimensionless `Omega` bound | No statement below the threshold; no actual-Wilson failure without `(P_hol)`; no control of the small-`beta` upper sheet (`B_238 < delta` is Ritz-criterion non-failure, not `theta < delta`) |
| **`(B_tun)`** | Conditional witness exclusion only: any witness box must lie in the large-`s` escape window | `beta_eff(s) < 0.0882` and `s > 0.788668 e^{C(h)}` (`Omega=0`); `beta_eff(s) < 0.254` and `s > 0.504748 e^{C(h)}` (`Omega <= 27/8`) | `(P)` at every box, `(P_hol)` with uniform `Omega` bound, `(SCAL)`, compact-quotient transfer for uniform statements | No sufficiency; no refutation from any single-box failure; not decided by toron-sector data alone (Theorem 4); requires `L_esc` |
| **Smith `E`** | Necessary dyadic-box placement only: `E` forces `2048 l_0 > f e^{C(h)}`; violation refutes `E` | `2048 l_0 > 0.788668 e^{C(h)}` (`Omega=0`, `l_0 > 3.85e-4 e^{C(h)}`); `2048 l_0 > 0.504748 e^{C(h)}` (`Omega <= 27/8`, `l_0 > 2.46e-4 e^{C(h)}`) | Same as `(B_tun)` plus inherited `E => (B°)` at dyadic box `2048 l_0` | No positive proof of `E`; positive route remains pinned `(B°) => D(2T_0) <= Phi(1/8192) < 2/137` plus `MAC`, `M2`, admissible boxes and ratio hypotheses; not decided by toron data alone |
| **Mass gap / block-averaging route / constructive existence** | No edge and no constant | none | not applicable | No C03 edge to `(H2)_diag`, `BP_loc`, SDPI, UV/OPE/Ward, or continuum mass gap; the reduced gap form is an upper bound used only to contradict a necessary condition |

---

## 7. Scope and overclaim guard

| Risk | Correct statement |
|---|---|
| Treating the reduced-model `(B°)` failure halfline as an actual Wilson theorem | It is a reduced constant-mode local-chart theorem; transfer requires `(P_hol)` at the box (and `(P)`, compact transfer for uniform statements). Actual Wilson `OPEN`. |
| Treating `beta_eff >= 0.254` as deciding `(B_tun)` or `E` | It only excludes witness boxes in that halfline; witnesses in the escape window remain possible, and `L_esc` is missing. |
| Quoting `Omega <= 27/8` without the hypothesis | `Omega` is the dimensionless oscillation in `\widehat H = sH` units; actual nonzero-mode potentials (`E_harm` oscillation `10.8828`, unbounded/non-periodic pieces, scheme-dependent `cW`) are not covered unless proved inside the bound at the same `beta`. |
| Claiming a single-box pass is insufficient for `(B_tun)` | False under local transfer convergence: one strict fixed-box pass implies `(B_tun)` (Theorem 2). The prior Family-B statement is corrected. |
| Claiming a single-box failure refutes `(B_tun)` | False; witnessed by the abstract Family A/P vs C pair and by the genuine 2D SU(2) Wilson benchmark. |
| Reading `B_238(beta) < delta` as `theta(H_cl) < delta` | It certifies only non-failure of the Ritz lower-bound criterion; it is not an upper bound on the true trace. |
| Presenting Theorem 4 as a 4D Wilson counterexample | It is an abstract positive trace-class spectrum separation only; 2D Wilson benchmark is 2D only; 4D Wilson `OPEN`. |
| Claiming toron data controls `E` | Non-control theorem: identical toron data with opposite `(B_tun)` and (under the inherited bridge) opposite `E`; only dyadic-box exclusion is proved. |
| Mixing `(P_hol)` escape factors with the alternative free-holonomy branch | Quote the hypothesis with the constant; `0.504748`/`0.788668` belong to `(P_hol)` with `Omega <= 27/8`/`Omega=0`; do not mix with the separate `0.21` free-trace branch. |

---

## 8. Reproducibility

```sh
python3 checks.py > checks.log    # pure Python 3 standard library, deterministic, 30 PASS / 0 FAIL
```

`checks.py` reads `cert238_a21_20.json` (certified K=238 a=21/20 cluster brackets; 210 even + 28 odd states, 44 clusters, exact rational `delta` bracket) and runs:
- S0: exact `delta`, `a_*`, `c_1`, `Omega_nz < 27/8` checks.
- S1: cluster multiplicity audit, `lambda_1 < 4.8045939`, `B_238(1)/delta > 694`.
- S2: certified thresholds `441/5000` (`Omega=0`) and `127/500` (`Omega <= 27/8`), gap at `beta=1`, allowance `> 4.2062`, gap thresholds `19/125` and `31/50`.
- S3: exact escape factors `f_0`, `f_U` and dyadic `l_0` factor brackets.
- S4: `e^{-9.00} > delta`, `e^{-9.02} < delta`, Family A/P vs C non-control inequalities, Family-B erratum, and the 2D SU(2) Wilson benchmark bounds.

**Final label ledger.**
- `PROVED`: exact rational `delta`/`a_*`/`c_1` brackets; K=238 a=21/20 cluster audit (`lambda_1 < 4.8045939`, ratio `694.443767`); failure thresholds `441/5000` and `127/500`; gap violation and thresholds `19/125`, `31/50`; escape factor brackets; abstract Family A/P vs C non-control construction; 2D SU(2) Wilson benchmark trace bounds; quantifier lemma under `(P_loc)`.
- `PROVED-CONDITIONAL`: single-box `(B°)` transfer on `(P_hol)`; witness exclusion and dyadic `E` constraint on `(P) + (P_hol) + (SCAL)` plus `Omega` bound; `L_esc` sufficiency on the named hypotheses; inherited positive `E` route.
- `PROOF SKETCH WITH GAPS`: compact-quotient analytic transfer; actual nonperturbative holonomy potential and nonzero-mode oscillation bound; actual principal holonomy reduction.
- `COUNTEREXAMPLE`: abstract positive-spectrum completions with identical toron data and opposite `(B_tun)`/`E` outcomes; correction of the prior Family-B reading.
- `OPEN`: actual 4D SU(2) Wilson `(B°)`, `(B_tun)`, Smith `E`, `L_esc`, compact transfer, nonperturbative `V_eff`, mass gap, Clay.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
