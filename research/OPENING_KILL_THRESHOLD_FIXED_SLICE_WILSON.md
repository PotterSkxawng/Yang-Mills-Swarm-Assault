# opening kill threshold: the fixed-slice Wilson ceiling mechanism dies at beta_* = (ln 114688)/6, with a sign-flip countermodel in the two-sided multiplier class

## Integrator card

| Field | Entry |
|---|---|
| **Claims / labels** | **Theorem A (`PROVED`, exact rational + Taylor-certified constants):** for every `beta >= beta_* := (14 ln 2 + ln 7)/6 = (1/6) ln(114688) = 1.94166177948...`, the two-sided-multiplier bound that proves the accepted `beta=1`, `T=1`, one-site actual-Wilson ceiling is strictly below `c = 1/8192`: `log(1 + e^{-6 beta}(Q(beta)-1)) <= log(1 + 14 e^{-6 beta}) < 14 e^{-6 beta} <= c`. Exact bracket `1.94166 < beta_* < 1.94167`; exact truncated-`Q` crossing checks `bound(1.6) in (1.17c, 1.18c)`, `bound(1.7) in (0.69c, 0.71c)`, `bound(2) < 0.15c`. **Theorem B (`COUNTEREXAMPLE` in the finite-dimensional two-sided multiplier class, `NO-GO` for monotone beta transfer):** on `D = I_15` with the class extremizer `K_*(beta) = e^{-3 beta} I + (e^{3 beta}-e^{-3 beta})P_0`, `X_1(1) = log(1+14e^{-6}) > 279c > c` while `X_1(2) = log(1+14e^{-12}) in (0.704c, 0.705c) < c`; the sign of the best two-sided-class certificate flips between `beta=1` and `beta=2`. **report opening slice (`PROVED` ledger artifact, 6 kill-tested campaigns `report-O1..O6`):** concrete targets, exact constants, first decisive deliverables and falsifiable kill tests. **Final actual-Wilson status (`OPEN`):** 4D SU(2) Wilson mass gap, continuum existence and uniqueness remain `OPEN`; all scoped/model/finite/external results in this report are non-Wilson. |
| **Scope** | Theorems A and B concern the two-sided multiplier class `mI <= K <= MI` (`m = e^{-3 beta}`, `M = e^{3 beta}`) and the explicit truncated 15-state trace on the one-site spatial torus `(1,1,1)`. They are exact statements about the proof mechanism behind the accepted fixed `beta=1, T=1` actual-Wilson ceiling, and a finite-dimensional countermodel. They do **not** assert any actual-Wilson theorem at `beta=2`, at any finite spatial volume, or at the moving weak-coupling principal box; actual 4D SU(2) Wilson remains `OPEN`. |
| **Exact constants** | `c = 1/8192 = 1.220703125e-4`; `beta_* = (14 ln 2 + ln 7)/6 = (1/6) ln(114688) = 1.9416617794824245...`, `beta_* in (1.94166, 1.94167)`; `14*8192 = 114688 = 7*2^14`; `14 e^{-6 beta_*}=c`; `14 e^{-6} = 0.034702530473329... = 284.2831... c`; `log(1+14e^{-6}) = 0.0341139752364... in (279c, 285c)`; `14 e^{-12} = 8.601897294659...e-5 = 0.704667... c`; `log(1+14e^{-12}) = 8.601527352686...e-5 = 0.704637... c`; `Q(1) = 1+3r+6r^2+5r^3 in (2.13602683409403, 2.13602683409405)` with `r = I_2(1)/I_1(1) in (0.24019, 0.24020)`; `Q(1.6) in (3.12, 3.13)`, `Q(1.7) in (3.29, 3.30)`, `Q(2) in (3.83, 3.84)`; cited pinning constants `q = 2^34/63^8 = (32/63)^8/64 = 6.92301793876...e-5 < c`, factor `16` minimal for exponent `>= 8`, factor `15` minimal for a ceiling `< c`. |
| **Files** | `REPORT.md`, `W41_OPENING_SLICE.md`, `checks.py` (pure Python 3 stdlib, exact `fractions.Fraction` Taylor and Bessel-series enclosures, deterministic), `checks.log` (42 PASS / 0 FAIL), `CLAIM.md`. |
| **Public one-line summary** | The accepted `beta=1` fixed-slice Wilson ceiling mechanism is proved to fall below `1/8192` for every `beta >= (ln 114688)/6 = 1.9416617...`, a finite-dimensional sign-flip countermodel kills monotone beta lifting inside the two-sided multiplier class, and six concrete report openings are published with exact falsifiable kill tests while 4D SU(2) Wilson remains open. |
| **Opening exploited** | The accepted fixed `(1,1,1)`, `beta=1`, `T=1` actual-Wilson ceiling `X_1 > 0.002811964... = 23.0356...c` and its two-sided multiplier proof `e^{-3 beta}I <= K <= e^{3 beta}I` with the 15-state truncated trace `Q(1)`, together with the qualitative observation that the factor `e^{-6 beta}` degenerates at weak coupling; and the absence of any machine-checkable report opening ledger with kill tests. |
| **Ledger item moved** | Campaign 24 item **L6** (report opening ledger with concrete high-aim campaigns and kill tests): moves from "no report opening ledger" to a kill-first 6-campaign opening slice with a certified kill theorem for the flagship fixed-slice-to-moving-box opening. Item **L7** (final actual-Wilson status statement): concise no-overclaim status delivered. |

---

## 1. Opening exploited -> result -> ledger status change

The only accepted actual-4D-SU(2)-Wilson theorem on the tuned-box/trace bottleneck is a fixed-slice statement: on the one-site spatial torus `(1,1,1)` at pinned coupling `beta=1`, `T=1`, every character cutoff and the full trace-class space satisfy `X_1 > 0.002811964... = 23.0356...c > c = 1/8192`. Its proof uses only the two-sided range of the Wilson plaquette multiplier, `e^{-3 beta} I <= K <= e^{3 beta} I`, and the exact trace of the `n_i <= 1` subspace, `Q(beta) = 1+3r+6r^2+5r^3` with `r = I_2/I_1`. The source report notes qualitatively that `e^{-6 beta}` degenerates at weak coupling. No report opening ledger with falsifiable kill tests existed, and the leading candidate report internal opening - lift this fixed-slice mechanism along the weak-coupling tuning to the moving principal box - had no exact threshold.

**Result.** Theorem A pins the exact threshold `beta_* = (1/6) ln(114688) = 1.94166177948...`: at and beyond `beta_*` the two-sided mechanism's bound is strictly below `c`. Exact Bessel-series enclosures bracket the true crossing of the truncated-`Q` mechanism inside `(1.6, 1.7)`. Theorem B constructs an explicit 15-dimensional member of the same two-sided multiplier class whose certificate `X_1` flips from `> 279c` at `beta=1` to `0.7046c < c` at `beta=2`, proving that no monotonicity or fixed-slice-to-moving-box transfer argument exists inside the class. The accompanying six-campaign report opening slice records exact constants, first deliverables and kill tests, and the final status statement records `OPEN` for actual 4D SU(2) Wilson.

**Ledger status change.** Item L6 gains a concrete, kill-tested report opening slice plus a certified no-go kill predicate for its flagship candidate (status: evidence delivered for Chief acceptance; no ledger file edited by this report). Item L7 gains the final no-overclaim actual-Wilson status statement below. Items L1/L2/L3/L4 are not moved; the exact constants used here re-verify the cited `beta=1` ceiling and pinning-chain values independently.

---

## 2. Setup and the two-sided mechanism

Fix `c = 1/8192` and `delta = e^c - 1 = 1.2207776338377108...e-4`, so `a_* = log(1/delta) = 9.010852311502157...`. On the one-site spatial torus `(1,1,1)`, the normalized actual Wilson transfer operator at inverse coupling `beta > 0` is

`T_D = D^{1/2} K D^{1/2}`, with diagonal weights `D_n = c_{n_1}(beta) c_{n_2}(beta) c_{n_3}(beta)`, `c_n(beta) = 2 I_{n+1}(beta)/beta`, and plaquette multiplier `K = omega([U,V]) omega([V,W]) omega([W,U])`, `omega(g) = e^{beta cos theta_g}`.

Since `cos theta_g in [-1,1]`, `mI <= K <= MI` with `m = e^{-3 beta}`, `M = e^{3 beta}`, so `m/M = e^{-6 beta}`. For any positive diagonal trace-class `D` with top eigenvalue `d_0` and any self-adjoint `K` with `mI <= K <= MI`, the accepted slab-ceiling theorem gives at `T=1`

`X_1 = log(Tr(T_D)/lambda_max(T_D)) >= log(1 + (m/M)(Tr D/d_0 - 1))`.   (1)

For the actual Wilson one-site slice, the `n_i <= 1` subspace has 15 states and trace ratio `Q(beta) = 1 + 3r + 6r^2 + 5r^3`, `r = I_2/I_1 in (0,1)`, hence `Tr D/d_0 >= Q(beta)`. Since `r in (0,1)`, `Q(beta) < 15`. Therefore the explicit guarantee of mechanism (1) at any `beta > 0` is

`B(beta) := log(1 + e^{-6 beta}(Q(beta)-1)) <= log(1 + 14 e^{-6 beta}) < 14 e^{-6 beta}`.   (2)

At `beta=1`, exact rational Bessel enclosures give `r in (0.24019, 0.24020)`, `Q in (2.13602683409403, 2.13602683409405)`, `e^{-6} in (0.00247875, 0.00247876)`, `x = e^{-6}(Q-1) > 0.00281592898776`, and `B(1) > x - x^2/2 > 0.00281196425972 > c`; this reproduces the cited `23.0356c` actual-Wilson ceiling independently.

---

## 3. Theorem A: exact beta threshold killing the two-sided mechanism

**Theorem A (`PROVED`).** Let `beta_* = (1/6) ln(14*8192) = (14 ln 2 + ln 7)/6 = (1/6) ln(114688)`. Then:

1. `beta_* in (1.94166, 1.94167)` (exact rational bracket via certified Taylor bounds on `exp`).
2. For every `beta >= beta_*`, the two-sided-class guarantee of the fixed-slice mechanism is strictly below `c`:
   `B(beta) <= log(1 + 14 e^{-6 beta}) < 14 e^{-6 beta} <= 14 e^{-6 beta_*} = c`.
   In particular at `beta = beta_*` the envelope equals `c` but `log(1+c) < c`, so the inequality is strict everywhere on `[beta_*, infinity)`.
3. The truncated-`Q` mechanism crosses `c` between `beta=1.6` and `beta=1.7`:
   `B(1.6) in (1.17c, 1.18c)` and `B(1.7) in (0.69c, 0.71c)`; at `beta=2`, `B(2) < 0.15c`.

*Proof.* Part 1: `exp(6*1.94166) = exp(11.64996) < 114688 < exp(11.65002) = exp(6*1.94167)`, certified by exact Fraction Taylor sums `sum_{k=0}^{80} x^k/k!` with geometric remainder bound `term_{81}/(1 - x/82)` where `term_{81} = x^{81}/81!`; `x = 11.64996, 11.65002 < 82`. Also `114688 = 7*2^14 = 14*8192`, so `6 beta_* = ln(114688)`. Part 2: `r(beta) in (0,1)` gives `Q(beta) <= 1+3+6+5 = 15`; `Q(beta)-1 <= 14`; `log(1+t) < t` for `t > 0`; and `beta >= beta_*` gives `14 e^{-6 beta} <= 14/114688 = 1/8192 = c`. Part 3: exact Fraction Bessel series `I_k(beta) = sum_{m>=0} (beta/2)^{2m+k}/(m!(m+k)!)` with positive-term tail bound `t_N rho/(1-rho)`, `rho = (beta/2)^2/((N+1)(N+1+k))`, at rational `beta = 8/5, 17/10, 2` gives `Q(1.6) in (3.12, 3.13)`, `Q(1.7) in (3.29, 3.30)`, `Q(2) in (3.83, 3.84)`; combining with exact `e^{-6 beta}` Taylor enclosures and `x - x^2/2 <= log(1+x) <= x` yields the stated brackets. All comparisons are exact Fraction inequalities logged in `checks.log` (42 PASS / 0 FAIL). `square`

**Consequence for report.** Any report campaign whose proposed route to the tuned-box/trace bottleneck uses only (i) the two-sided multiplier range `e^{-3 beta}I <= K <= e^{3 beta}I` and (ii) the truncated one-site trace `Q(beta)` is provably incapable of producing a ceiling `> c` for any `beta >= beta_*`, in particular throughout the weak-coupling regime where the moving principal box lives. The kill test is a single exact inequality: `beta >= beta_*` implies `B(beta) < c`.

---

## 4. Theorem B: sign-flip countermodel in the two-sided multiplier class

**Theorem B (`COUNTEREXAMPLE`, finite-dimensional two-sided class).** Let `D = I_15` on `C^15`, let `P_0` be a rank-one orthogonal projection, and for `beta > 0` put

`K_*(beta) = e^{-3 beta} I + (e^{3 beta} - e^{-3 beta}) P_0`.

Then `e^{-3 beta} I <= K_*(beta) <= e^{3 beta} I`, `T = D^{1/2} K_*(beta) D^{1/2} = K_*(beta)` has eigenvalues `M = e^{3 beta}` (once) and `m = e^{-3 beta}` (fourteen times), and

`X_1(beta) = log(Tr T / lambda_max T) = log(1 + 14 e^{-6 beta})`.

Exact rational certificates give:

- at `beta=1`: `X_1(1) = log(1+14e^{-6}) > 279c > c` (numeric `0.0341139752...`; `279.35c < X_1(1) < 284.29c`);
- at `beta=2`: `X_1(2) = log(1+14e^{-12}) in (0.704c, 0.705c)` (numeric `8.601527e-5`), strictly below `c`.

Thus the two-sided multiplier class contains members with `X_1 > c` at `beta=1` and members with `X_1 < c` at `beta=2`; the sign of the sharp class certificate is **not monotone in beta**, and the class contains no inequality forcing the `beta=1` ceiling to persist as `beta` increases. For the actual infinite-dimensional Wilson diagonal `D(beta)` at `beta=2`, the truncated-trace guarantee is only the lower bound `X_1 >= B(2)` with `B(2) < 0.15c`; it supplies no upper bound on the actual Wilson `X_1`.

*Proof.* Direct diagonalization: `Tr K_* = M + 14m`, `lambda_max K_* = M`, so the ratio is `1 + 14 m/M = 1 + 14 e^{-6 beta}`. The `beta=1` lower bound uses `14 e^{-6} > 0.0347` and `log(1+x) >= x - x^2/2`; the `beta=2` upper bound uses `e^{12} > 114688` (certified both by the exact rational witness `(271/100)^12 > 114688` and by Taylor lower bound `e^{12} > sum_{k=0}^{80} 12^k/k! > 114688`), giving `14e^{-12} < 14/114688 = c` and `log(1+t) < t`. `square`

**Scope warning.** Theorem B is a countermodel in the finite-dimensional two-sided multiplier class and a no-go for class-level monotone-beta arguments. It is **not** an actual 4D SU(2) Wilson result at `beta=2`; whether actual Wilson at `beta=2` satisfies `X_1 <= c` or `X_1 > c` remains `OPEN` (see campaign `report-O6`).

---

## 5. report opening ledger slice (C24-L6)

Each entry carries an exact target, exact constants, a first decisive deliverable, and a falsifiable kill test. Full table is also in `W41_OPENING_SLICE.md`. No entry promotes a model/finite/conditional/external result to actual 4D SU(2) Wilson.

**report-O1 - Principal tuned-box `(FL_princ)` (bottleneck G1, campaign C01).**
Target: at one pinned `s > 0` along weak-coupling tuning `beta_N -> infinity`, prove `X_N(s) <= c`, equivalently `q_{T,N}(s) - log M_eff,N(s) >= a_* = 9.010852311502...` for all large `N`, or construct an actual-Wilson-compatible moving-box ceiling `> c`.
First deliverable: pin one explicit `s` and either prove the uniform lower bound or exhibit a certifiable moving-box sequence crossing `c`; check every inherited constant (`c = 1/8192`, `delta = e^c-1`, `a_*`, `q = 2^34/63^8 = 6.9230179e-5 < c`, `rho0 = 0.432881...`, `L0 = 0.567186...`).
Kill test: any proof using only the two-sided multiplier bound plus the truncated one-site trace at `beta >= beta_* = 1.941661779...` is killed by Theorem A; any proof relying on a fixed-`L0` rescaled box is killed as tautological; any claimed actual-Wilson conclusion whose only witness is the block/PSD class (`K_*` extremizer) is killed by scope.

**report-O2 - Monotone beta lifting of the fixed-slice ceiling (method opening; killed here).**
Target: infer `X_1 > c` (or a moving-box ceiling) at weak coupling from the accepted `beta=1` fixed-slice theorem by monotonicity in `beta` or by class bounds.
Kill test: the opening is **killed** by Theorem B: inside the exact two-sided multiplier class, `D=I_15` with `K_*` gives `X_1(1) > 279c > c` and `X_1(2) = 0.7046c < c`; Theorem A additionally kills the entire `beta >= beta_*` regime. Do not open this campaign in report.

**report-O3 - Actual-Wilson coherence and weighted `(W)` (bottleneck G5, campaign C05).**
Target: actual-Wilson all-`g`, all-order coherence `R_coh <= C n'^3` with explicit `C`, or actual-Wilson weighted `(W)` bound, or a Wilson-specific obstruction.
First deliverable: an actual-Wilson test distinguishing product-Gaussian structure from the known failures; verify the sharp constants `K_W^* = 2`, `W <= 2n'/(n'+3) < 2`, star8 `W = 2n'/(n'+8) -> 2`, Lemma L counterexample at `n'=10` (`L=1/9 > 1/10`, `W=10/9 > 1`).
Kill test: any proof that reuses the product-Gaussian `C=1` mechanism without a Wilson-specific replacement is killed by the proved non-lift obstructions (product-Gaussian hypotheses fail; dense model `R_coh = Theta(n'^4)`; `V_2` forces `C >= 1`); any use of the refuted `K_W=1` is killed by star8.

**report-O4 - Actual-Wilson `(H2)_diag` / `(H1)` / `BP_loc` at positive coupling (bottleneck G8, campaign C08).**
Target: actual-Wilson `(H2)_diag` all-beta/all-tori, or actual-Wilson `(H1)` / `BP_loc(n', 1-m^2)` margins with explicit constants at `beta_W > 0`.
First deliverable: a Wilson-specific proof or counterexample building on the corrected class sign-character theorem `BP_loc(n', 1-m^2)` and the finite-algebra four-block criterion; re-verify legal `Tr_fund` constants: `m=1/4` rate `63/64`, boundary limit `15/16`, zero-coupling sharp margins `1+2/n` (not `(1+1/n)^2`).
Kill test: any claim using the refuted `1 - m^2 beta_{n'}^2` operator-norm rate, the withdrawn `127/128` or `511/512` SU(2) rates, or `m` values violating `m G_max < 1`, is killed by the exact D8 coherent-sum counterexample and errata.

**report-O5 - SDPI Gram `(M1)-(M4)` and Cor.102 actual-Wilson inputs (bottleneck G7, campaign C07).**
Target: actual-Wilson all-`f` Gram `(M1)-(M4)` or a sharp failure lemma, closing the remaining `PROVED-CONDITIONAL` chain inputs `(H1)` and the Gram level-uniform inequality.
First deliverable: a non-circular proof of the needed actual-Wilson inequalities with exact constants; re-verify the sharp recurrence benchmark `1/U = 0.1166251783...` and the arbitrary-`varpi0` optimizer.
Kill test: any proof assuming `(H1)` to prove the Gram input that itself yields `(H1)` is rejected as circular; any claim that the stale single-`Gamma` seed `0.06324573` is the sharp final Cor.102 constant is killed by the corrected Theorem 101 recurrence `2.08344886...` / `0.1166251783...` constants.

**report-O6 - Decide the actual-Wilson one-site slice at `beta=2`, `T=1` (new small exact campaign; G1-adjacent).**
Target: determine whether the actual Wilson `(1,1,1)` slice at `beta=2`, `T=1` satisfies `X_1 <= c` or `X_1 > c`, using the Wilson product structure `K = omega([U,V])omega([V,W])omega([W,U])` rather than only the two-sided class.
First deliverable: certified upper or lower bound for the actual Wilson operator at `beta=2`; the two-sided mechanism gives only the lower bound `X_1 >= B(2)` with `B(2) < 0.15c`, and the 15-dimensional class witness `D=I_15` has `X_1 = 0.7046c < c`, so any proof of `X_1 > c` must use Wilson-specific product/eigenvalue structure and any proof of `X_1 <= c` must beat the two-sided lower bound with an upper bound.
Kill test: if a proposed bound uses only `e^{-3 beta}I <= K <= e^{3 beta}I` and the truncated trace, it is killed by Theorem A (`beta=2 > beta_*`); if any claim promotes the `D=I_15` class witness to an actual Wilson statement, it is killed by scope.

---

## 6. Final actual-Wilson status statement (C24-L7)

For actual 4D SU(2) Wilson lattice gauge theory on `Z^4`, the mass gap, existence of a continuum limit, and uniqueness of the infinite-volume limit remain **OPEN**. The report global bottleneck board remains all-`OPEN` at the time of this report. On the tuned-box/trace bottleneck, the only accepted actual-Wilson theorem is the fixed one-site spatial slice `(1,1,1)` at `beta=1`, `T=1`: `X_1 > 0.002811964... = 23.0356...c > c = 1/8192`, valid for every character cutoff and the full trace-class space. The weak-coupling moving principal box `(B_tun)/(FL_princ)` remains `OPEN`. Theorems A and B are exact statements about the two-sided multiplier mechanism and a finite-dimensional countermodel; they are not actual-Wilson theorems at `beta >= beta_*`. All finite-group, constrained pure-link, reduced-chart, 2D/3D, finite-dimensional, conditional, and external results in the report corpus remain non-actual-Wilson evidence. report must add a genuinely new Wilson-specific input; the fixed-slice two-sided mechanism is provably dead for `beta >= 1.941661779...`.

---

## 7. Reproducibility

Run `python3 checks.py` (Python 3 stdlib only, no file reads, no network). Expected output: `SUMMARY PASS=42 FAIL=0 TOTAL=42`. The script re-derives every rational bracket from exact `Fraction` Taylor/Bessel series with positive-tail remainder bounds, checks the integer power certificates, and prints `checks.log`. No random or platform-dependent input enters.

### Summary of inherited-constant checks

| Constant | Value | Check |
|---|---|---|
| `c` | `1/8192 = 1.220703125e-4` | exact |
| `beta_*` | `(14 ln2 + ln7)/6 = 1.941661779482...` | exact bracket `(1.94166, 1.94167)` |
| `Q(1)` | `1+3r+6r^2+5r^3 in (2.13602683409403, 2.13602683409405)` | Bessel series PASS |
| `B(1)` | `> 0.00281196425972 = 23.0356...c` | PASS |
| `B(1.6)` | `in (1.17c, 1.18c)` | PASS |
| `B(1.7)` | `in (0.69c, 0.71c)` | PASS |
| `B(2)` | `< 0.15c` | PASS |
| `X_1(I_15,beta=1)` | `> 279c` | PASS |
| `X_1(I_15,beta=2)` | `in (0.704c, 0.705c)` | PASS |
| `q = 2^34/63^8` | `6.92301793876...e-5 < c` | exact integer PASS |
| factor `16` / `15` | minimal exponent `>=8` / minimal `<c` | exact PASS |

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
