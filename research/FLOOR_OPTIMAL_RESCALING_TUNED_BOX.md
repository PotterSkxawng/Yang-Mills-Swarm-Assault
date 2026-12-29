# Floor-Optimal Rescaling for the Pinned Tuned-Box Failing Lemma

## Integrator card

- **Exact claims / labels.**
  1. **Floor lemma (`PROVED`, exact real algebra).** For every integer `r >= 1` and every real `x >= 0`, `floor(r x) >= r floor(x)`. Writing `x = n + theta` with `n = floor(x) in Z_{>=0}`, `theta in [0,1)`, one has `floor(r x) = r n + floor(r theta) >= r n`, with exact limit exponent `floor(r x)/(2 floor x) = r/2 + floor(r theta)/(2n) -> r/2` as `n -> infinity` for every fixed `r`.
  2. **Sharp minimal rescaler (`PROVED`).** Let `c = 1/8192`, `u0 = 32/63`, and let `(CI)` be the inherited fixed-box contraction inequality: if a box `(2T0)^3 x T0` with integer `T0 >= 3` has `X(T0) <= c`, then for every integer `T1 >= T0`, `X(T1) < u0^{T1/(2T0)}/64`. Define the critical exponent
     `r_* := log(64c)/log(u0) = log(128)/log(63/32) = 7.16273795427109...` (certified `7.16 < r_* < 7.17`). Then `u0^{r/2}/64 < c` iff `r/2 > r_*`. The least integer rescale factor `r >= 1` for which `(CI)` yields a ceiling strictly below `c` uniformly in `N` at every `s > 0` is **`r = 15`**; `r = 14` is impossible for every fixed `s > 0` (exact obstruction below).
  3. **Corrected optimal ceiling equivalence (`PROVED` modulo `(CI)`).** For every integer `r >= 15`, put `q_r := u0^{r/2}/64`, `delta := e^c - 1 = e^{1/8192} - 1`, `rho_r := 1 - (e^{q_r} - 1)/delta`, `L_r := -log(1 - rho_r) > 0`, and `a_* := log(1/delta)`. Then the four existential statements are equivalent:
     `(T) exists s>0, N0 forall N>=N0: X_N(s) <= c`;
     `(2_r) exists s>0, N0 forall N>=N0: X_N(s) <= q_r`;
     `(3_r) exists s>0, N0 forall N>=N0: theta_N(s) <= (1-rho_r) delta`;
     `(4_r) exists s>0, N0 forall N>=N0: q_{T,N}(s) - log M_eff,N(s) >= a_* + L_r`.
     In particular `(T)` is equivalent to the single uniform scalar inequality `(FL_r)` at `r = 15` and at every `r >= 15`, with the best margin at the largest available `r`; the inherited report's `r = 17` ceiling `q_16 = u0^8/64` is valid but not sharp.
  4. **Exact constants (`PROVED` by exact rational/integer certificates; decimals are bracketed displays).**
     `q_14 = u0^7/64 = 32^7/(63^7*64) = 1.36296915669414e-4 > c = 1.220703125e-4` (`q_14/c = 1.116544... > 1`);
     `q_15 = u0^{15/2}/64 = 9.713835453...e-5 < c` (`q_15/c = 0.795757...`);
     `q_16 = u0^8/64 = 2^34/63^8 = 6.9230179387639...e-5` (inherited `q`), `rho_16 > 0.4328`, `L_16 > 0.5671`;
     `q_17 = u0^{17/2}/64 = 4.934011659...e-5 < q_16` (`q_17/q_16 = sqrt(32/63)`), with `rho_17 > 0.59` (display `0.595820...`) and `L_17 > 0.90` (display `0.905896...`);
     `r = 15` has `rho_15 in (0.20,0.21)` and `L_15 > 0.22` (display `L_15 = 0.228473...`). The rational intervals and exact comparisons are in `checks.log` (46 PASS / 0 FAIL).
  5. **Errata to the inherited failing-lemma report (`COUNTEREXAMPLE` to its minimality/floor-uniformity wording; its theorem remains TRUE).**
     (a) The claim that factor `17` is floor-uniform and factor `15` is only asymptotic is superseded: `floor(15x) >= 15 floor(x)` for every real `x >= 0`, so factor `15` is floor-uniform for all `N` and already gives `q_15 < c`. The least integer factor is `15`, not `17`.
     (b) The inherited bound `q = u0^8/64` for factor `17` is valid but loses half an exponent; the exact factor-17 ceiling is `q_17 = u0^{17/2}/64`, strictly smaller, with `rho_17 > 0.59`, `L_17 > 0.90` (improving the inherited `rho_0 > 0.4328`, `L_0 > 0.5671`).
     (c) "`R_min = 8` minimal" is true only for integer exponents `R`; the real critical exponent is `r_* = 7.1627...`, and integer factor `15` supplies the non-integer exponent `7.5 > r_*`. No statement in the inherited theorem is false; the optimal constants and minimal rescale factor are corrected.
  6. **Factor-14 sharp obstruction (`PROVED`, certificate-class no-go).** For every fixed `s > 0`, let `n = floor(Ns) -> infinity` and `theta = Ns - n in [0,1)`. The factor-14 exponent from `(CI)` is `7 + floor(14 theta)/(2n)`, which lies in `[7, 7 + 13/(2n)]` and tends to `7 < r_*`. Hence for all `n > 13/(2(r_* - 7))` (certified threshold `< 45`, display `39.94`; i.e. all sufficiently large `N`), the exponent is `< r_*`, so `u0^{exponent}/64 > u0^{r_*}/64 = c`: the guaranteed contraction ceiling exceeds `c`. Thus no `s > 0` can certify `(T)` by factor-14 rescaling. At integer `Ns = n`, the exponent equals `7` exactly and the ceiling is `q_14 > c`.
- **Scope.** Exact algebra and certified rational/integer arithmetic about the reduction of the pinned tuned-box target `X_N(s) <= 1/8192` to `(FL_r)` via the inherited contraction inequality `(CI)`. This is a theorem about the rescaling/margin layer only. It does not prove or refute `(CI)`, `(T)`, or `(FL_r)` for actual 4D SU(2) Wilson, and does not touch mass gap, continuum existence, or Clay. Actual 4D SU(2) Wilson `X_N(s) <= 1/8192`, the failing lemma, and all actual-Wilson ledger rows remain `OPEN`; no toy/finite/model/conditional result is promoted.
- **Constants.** `c = 1/8192 = 1.220703125e-4`; `u0 = 32/63`; `delta = e^c - 1 in [1.2207776338377107e-4, 1.2207776338377109e-4]`; `a_* = log(1/delta) = 9.010852311502157...`; `r_* in (7.16, 7.17)` (`7.16273795427109...`); `q_14 = 32^7/(63^7*64)`; `q_15 in (9.70e-5, 9.72e-5)`; `q_16 = 2^34/63^8`; `q_17 in (4.93e-5, 4.96e-5)`; `rho_15 in (0.20,0.21)`, `L_15 > 0.22`; `rho_17 > 0.59`, `L_17 > 0.90`.
- **Files.** `REPORT.md` (this report), `CLAIM.md`, `checks.py` (pure Python 3 standard library, deterministic, reads no files, exact `Fraction`/integer certificates), `checks.log` (`SUMMARY 46 PASS / 0 FAIL`, `ALL CHECKS PASS`).
- **One-line public summary.** The fixed-box contraction inequality becomes sharpest at integer rescale factor 15, not 17: `floor(r x) >= r floor(x)` gives the exact optimal ceiling `u0^{r/2}/64`, factor 14 is obstructed, and factor 17 yields a strictly stronger margin `L_17 > 0.90`.
- **Opening exploited.** The inherited failing-lemma opening for the pinned tuned-box trace bound (`X_N(s) <= 1/8192` reduced to a single scalar multiplicity-gap inequality with strict margin `L0 > 0.5671`, using a factor-17 rescaling and a factor-15 ceiling dismissed as asymptotic).
- **Ledger item(s) moved.** `C24-L4` (report errata register: three exact errata correcting the inherited factor-minimality and optimal-ceiling statements while preserving its theorem); `C24-L6` (report opening ledger: the `(FL)` target is sharpened to the floor-optimal minimal rescale factor `15`, optimal factor-17 constants `rho_17 > 0.59`, `L_17 > 0.90`, and the exact factor-14 obstruction threshold); feeds `C24-L1` (exact constants in the merged verdict table) and `C24-L7` (status statement: actual-Wilson target remains `OPEN`).

---

## 1. Opening exploited -> result -> ledger status change

**Opening.** The inherited C01 pinned tuned-box report reduced the target `(T)`: `exists s>0, N0 forall N>=N0, X_N(s) <= c = 1/8192` to a single uniform scalar inequality `(FL)`: `q_{T,N}(s) - log M_{eff,N}(s) >= a_* + L0`, using a quoted fixed-box contraction inequality `(CI)` and integer rescaling. It chose factor `17` because `(17x - 1)/(2x) >= 8` for `x = Ns >= 1`, yielding `q = (32/63)^8/64 = 2^34/63^8 < c`, and stated that factor `15` works only asymptotically while factor `17` is floor-uniform and `R_min = 8` is minimal. That left three exact-constant questions open: what is the true minimal rescale factor, what is the optimal ceiling for a given integer factor, and how sharp is the resulting strict-margin constant.

**Result.** Four exact facts, all elementary and machine-checked:

1. `floor(r x) >= r floor(x)` for every integer `r >= 1` and `x >= 0`; therefore `(CI)` at `T0 = floor(Ns)`, `T1 = floor(Nrs)` yields the uniform exponent bound `T1/(2T0) >= r/2` for all `N` with `T0 >= 3` (no floor loss, no `Ns >= 1` threshold beyond `T0 >= 3`).
2. Consequently the optimal ceiling for factor `r` is exactly `q_r = u0^{r/2}/64`, and `q_r < c` iff `r/2 > r_* = log(128)/log(63/32) in (7.16,7.17)`. The least integer factor is `15` (exponent `7.5`), giving `q_15 = 9.7138...e-5 < c`; factor `14` (limit exponent `7`) cannot certify `(T)` for any `s > 0` because its contraction ceiling tends to `q_14 = 1.36297...e-4 > c` along `N -> infinity`.
3. For each `r >= 15`, `(T)` is equivalent to `(FL_r)` with `rho_r = 1 - (e^{q_r}-1)/delta` and `L_r = -log(1-rho_r)`. The inherited `r=17` value `q_16 = u0^8/64` is valid but not optimal: the exact factor-17 ceiling is `q_17 = u0^{17/2}/64 = 4.9340...e-5`, giving `rho_17 > 0.59` (`0.595820...`) and `L_17 > 0.90` (`0.905896...`), strictly improving the inherited `rho_0 > 0.4328`, `L_0 > 0.5671`. Factor `15` gives `rho_15 in (0.20,0.21)`, `L_15 > 0.22` (`0.228473...`).
4. The inherited integer-exponent statement `R_min = 8` (`u0^7/64 > c > u0^8/64`) remains true for integer `R`, but it is not the relevant sharp threshold: the real threshold is `r_* = 7.1627...`, and integer factor `15` produces the non-integer exponent `7.5 > r_*`.

**Ledger change.** This moves `C24-L4` by registering three exact errata (factor-minimality/floor-uniformity wording, optimal factor-17 ceiling, and integer-vs-real exponent clarification) while confirming the inherited theorem's equivalence and its closing constants are valid (not sharp); it moves `C24-L6` by sharpening the report opening card for `(FL)` to the floor-optimal minimal rescale factor `15`, the optimal factor-17 constants, and the exact factor-14 obstruction. `C24-L1` receives corrected exact constants for the merged verdict table; `C24-L7` records that the actual 4D SU(2) Wilson target `(T)` and `(FL_r)` remain `OPEN`. No campaign ledger file is edited from this lane.

---

## 2. Definitions and inherited inputs

Fix `c = 1/8192`, `delta = e^c - 1`, `a_* = log(1/delta)`, `u0 = 32/63`, and the finite-box objects (as in the inherited report)
`X_N(s) = log Tr R_{N,s}^{T_N} = log(1 + theta_N(s))`, `T_N = floor(Ns)`,
`theta_N(s) = sum_{j>=1} r_j(N,s)^{T_N}`,
`q_{T,N}(s) = -T_N log r_1(N,s)`, `M_{eff,N}(s) = sum_{j>=1} (r_j(N,s)/r_1(N,s))^{T_N} >= 1`,
so that the exact identity `theta_N(s) = r_1(N,s)^{T_N} M_{eff,N}(s) = e^{-q_{T,N}(s)} M_{eff,N}(s)` holds, i.e.
`-log theta_N(s) = q_{T,N}(s) - log M_{eff,N}(s)`.

**Inherited contraction inequality `(CI)`.** If a box `(2T0)^3 x T0` with integer `T0 >= 3` satisfies `X(T0) <= c`, then for every integer `T1 >= T0`,
`X(T1) < u0^{T1/(2T0)}/64`.
This is the quoted input; the present report does not reprove `(CI)`.

**Definitions.** For integer `r >= 1`,
`q_r := u0^{r/2}/64 = (32/63)^{r/2}/64`,
`r_* := log(64c)/log(u0) = log(1/128)/log(32/63) = log(128)/log(63/32) > 0`
(note `u0 in (0,1)`, `64c = 1/128 in (0,1)`, so both logarithms are negative in the first form and the quotient is positive; equivalently the second form has both logarithms positive). For `q < c` put
`rho(q) := 1 - (e^q - 1)/delta`, `L(q) := -log(1 - rho(q)) = -log((e^q - 1)/delta) > 0`.
Since `x -> e^x - 1` is strictly increasing, `0 < q < c <=> 0 < e^q - 1 < delta <=> 0 < (e^q-1)/delta < 1 <=> rho(q) in (0,1)` and `L(q) > 0`.

---

## 3. Floor lemma and optimal rescale ceiling

**Lemma 1 (floor identity and inequality).** Let `r >= 1` be an integer and `x >= 0` real. Write `x = n + theta`, `n = floor(x) in Z_{>=0}`, `theta = x - n in [0,1)`. Then
`floor(r x) = r n + floor(r theta)`, and hence `floor(r x) >= r floor(x)`, with `0 <= floor(r theta) <= r - 1`.
Moreover, for fixed `r` and `x = Ns` with `n = floor(Ns) -> infinity`, `theta = Ns - n` is bounded in `[0,1)`, so
`floor(r x)/(2 floor x) = r/2 + floor(r theta)/(2n) -> r/2` uniformly in `theta`; in particular it lies in `[r/2, r/2 + (r-1)/(2n)]`.

**Proof.** `r x = r n + r theta` with `r n in Z`, `0 <= r theta < r`, so `floor(r x) = r n + floor(r theta)`. Since `floor(r theta) >= 0`, `floor(r x) >= r n = r floor(x)`. Since `r theta < r`, `floor(r theta) <= r-1`. The asymptotic formula is immediate and uniform in `theta in [0,1)`. `square`

Verified in `checks.py` §S3 on an exact rational grid (`r in {2,3,14,15,16,17}`, `x = k/d`, `k<120`, `d in {1,2,3,5,7,11}`) and by the exact upper-floor witness `theta=99/100`.

**Theorem 1 (optimal ceiling for integer factor `r`; `PROVED` modulo `(CI)`).** Fix an integer `r >= 1`, `s > 0`, and suppose `(CI)`. For every `N` with `T0 := floor(Ns) >= 3`, putting `T1 := floor(N r s) = floor(r N s)` and `x := N s`, we have `T1 >= T0` and
`X_N(r s) = X(T1) < u0^{T1/(2T0)}/64 <= u0^{r/2}/64 = q_r`.
Consequently `(T)` at `s` implies `X_N(r s) < q_r` eventually, i.e. `(2_r)` holds with rescaled parameter `r s`. Conversely, if `q_r <= c` then `(2_r)` at any `s'` trivially implies `(T)` at `s'`, because `X_N(s') <= q_r <= c` is the same predicate.

**Proof.** By Lemma 1 with `x = Ns = T0 + theta`, `T1 = floor(r(T0 + theta)) = r T0 + floor(r theta) >= r T0`, so `T1/(2T0) >= r/2`. Since `u0 in (0,1)`, `u0^{T1/(2T0)} <= u0^{r/2}`. Apply `(CI)` and the definition `q_r`. The converse is immediate. `square`

**Corollary 1 (least certifying integer factor).** `q_r < c` iff `r/2 > r_*`. Since `7.16 < r_* < 7.17` (certified in `checks.py` §S0 by rational `atanh` enclosures for `ln 2` and `ln(63/32)`), `q_14 > c > q_15`, so the least integer `r` with `q_r < c` is `r = 15`. Factor `15` yields the uniform equivalence `(T) <=> (2_15)`; factor `16` yields `q_16 = 2^34/63^8`; factor `17` yields `q_17 = u0^{17/2}/64`. Because `u0 in (0,1)`, `q_14 > q_15 > q_16 > q_17`, and all three `q_15, q_16, q_17` are `< c`.

**Proof.** `q_r < c <=> u0^{r/2} < 64c <=> (r/2) log u0 < log(64c)`. Since `log u0 < 0`, dividing reverses the inequality to `r/2 > log(64c)/log u0 = r_*`. Exact rational/integer comparisons `32^15 * 8192^2 < 63^15 * 64^2` and `32^7/(63^7*64) > 1/8192` certify `q_15 < c < q_14`; `q_16 = 2^34/63^8 < c` mirrors the inherited check; `q_17^2 < q_16^2` is immediate from `u0 < 1`. `square`

**Remark (no floor loss for integer factors).** The inherited report used the weaker bound `floor(17x) >= 17x - 1`, giving `T1/(2T0) >= 8.5 - 1/(2x) >= 8` for `x >= 1`. Lemma 1 replaces this by `floor(17x) >= 17 floor(x)`, giving `T1/(2T0) >= 8.5` with no `x >= 1` restriction; likewise factor `15` gives `7.5` uniformly, with no asymptotic caveat.

---

## 4. Factor-14 exact obstruction

**Theorem 2 (factor 14 cannot certify `(T)` via `(CI)`; `PROVED`).** Fix any `s > 0`. For every `N` with `n := floor(Ns) >= 1`, let `theta := Ns - n in [0,1)`. The exponent supplied by `(CI)` at factor `14` is
`E_N := floor(14 N s)/(2 floor(N s)) = 7 + floor(14 theta)/(2n) in [7, 7 + 13/(2n)]`.
Let `n_0` be any integer with `n_0 > 13/(2(r_* - 7))` (certified `n_0 <= 45`, exact bracket display `39.94`). Then for all `N` with `floor(Ns) >= n_0` (in particular all sufficiently large `N`, since `n -> infinity`), `E_N <= 7 + 13/(2n_0) < r_*`, hence
`u0^{E_N}/64 > u0^{r_*}/64 = c`.
Thus for every `s > 0` there are arbitrarily large `N` (indeed all sufficiently large `N`) for which the contraction-inequality ceiling at factor `14` exceeds `c`; factor `14` cannot imply `(T)` along the rescaling route. In particular if `Ns = n` is an integer, `E_N = 7` exactly and the ceiling is `q_14 = u0^7/64 > c`.

**Proof.** `floor(14 N s) = 14 n + floor(14 theta)` by Lemma 1; `floor(14 theta) in {0,...,13}`. Since `n = floor(Ns) <= Ns < n+1`, as `N -> infinity` along any sequence with `Ns -> infinity` (true for fixed `s > 0`), `n -> infinity`. The bound `E_N <= 7 + 13/(2n) < r_*` holds for `n > 13/(2(r_*-7))`. Since `u0 in (0,1)`, `u0^{E_N} > u0^{r_*}`, and `u0^{r_*} = 64 c` by definition of `r_*`; divide by `64`. `square`

**Consequence.** The integer-factor threshold is sharp: `r = 14` fails this certificate route for every `s`; `r = 15` succeeds uniformly. This is a certificate-class obstruction (about what `(CI)` yields), not a counterexample to `(T)` for actual Wilson; `(T)` remains `OPEN`.

---

## 5. Corrected optimal equivalence and strict margins

**Theorem 3 (corrected strict-margin equivalence; `PROVED` modulo `(CI)`).** Let `r >= 15` be an integer, `q_r = u0^{r/2}/64`, `rho_r = 1 - (e^{q_r}-1)/delta`, `L_r = -log(1-rho_r) > 0`. The following four statements are equivalent:
1. `(T)`: `exists s>0, N0 forall N>=N0: X_N(s) <= c`.
2. `(2_r)`: `exists s>0, N0 forall N>=N0: X_N(s) <= q_r`.
3. `(3_r)`: `exists s>0, N0 forall N>=N0: theta_N(s) <= (1-rho_r) delta`.
4. `(4_r)`: `exists s>0, N0 forall N>=N0: q_{T,N}(s) - log M_{eff,N}(s) >= a_* + L_r`.

**Proof.** `(1) => (2_r)` by Theorem 1 at factor `r`, using `r/2 > r_*` (since `r >= 15` and `2 r_hi < 15` in certified bounds; `r/2 >= 7.5 > r_hi > r_*`). `(2_r) => (1)` since `q_r < c`. For fixed `N,s`, `X_N <= q_r <=> log(1+theta_N) <= q_r <=> theta_N <= e^{q_r}-1 = (1-rho_r) delta` (strictly increasing logarithm; definition of `rho_r`). Also by the exact identity `-log theta_N = q_{T,N} - log M_{eff,N}`, `theta_N <= delta e^{-L_r} <=> -log theta_N >= log(1/delta) + L_r = a_* + L_r`. Hence `(2_r) <=> (3_r) <=> (4_r)` for each `N`, so the existential statements are equivalent. `square`

**Table of certified constants (`NUMERICAL` displays of exact rational enclosures).**

| `r` | ceiling `q_r = u0^{r/2}/64` | `q_r/c` | `rho_r` | `L_r` | status |
|---:|---|---:|---:|---:|---|
| 14 | `32^7/(63^7*64) = 1.36296915669414e-4` | `1.116544... > 1` | `-0.11655...` | `-0.11025...` | fails `q_r < c` (obstruction) |
| 15 | `9.713835453504...e-5` in `(9.70e-5, 9.72e-5)` | `0.795757...` | in `(0.20, 0.21)` | `> 0.22` (`0.228473...`) | minimal certifying integer factor, `PROVED` |
| 16 | `2^34/63^8 = 6.9230179387639...e-5` | `0.567133...` | `> 0.4328` (`0.432881...`) | `> 0.5671` (`0.567186...`) | inherited `q`, valid but not sharp, `PROVED` |
| 17 | `u0^{17/2}/64 = 4.9340116589227...e-5` | `0.404194...` | `> 0.59` (`0.595820...`) | `> 0.90` (`0.905896...`) | optimal factor-17 constants, `PROVED` |

All inequalities in the table are certified with exact `Fraction` arithmetic in `checks.py` §S0-S2: `r_*` via rational `atanh` enclosures for `ln 2` and `ln(63/32)`; `q_r` via exact integer powers/squares and integer square-root rational brackets; `rho_r` via rational Taylor enclosures for `exp`; `L_r` via the exact comparison `ratio_r = (e^{q_r}-1)/delta < e^{-0.9}` (using a rational lower bound for `exp(0.9)`); `q_14 > c`, `q_15 < c` by cleared-integer inequalities.

**Corollary 2 (report opening card).** The sharp minimal missing lemma for the pinned tuned-box target is
`(FL_15)` `exists s>0, N0 forall N>=N0: q_{T,N}(s) - log M_{eff,N}(s) >= a_* + L_15`, with `L_15 = 0.228473...` (or the stronger `(FL_17)` with `L_17 = 0.905896...`, and in general `(FL_r)` for any `r >= 15`). Since all `(FL_r)` are equivalent to `(T)`, a report proof may use the smallest factor `15` for the algebra and keep the optimal factor `17` only for a larger strict margin. Factor `14` or any `r < 15` is dead for this rescaling route by Theorem 2. Actual 4D SU(2) Wilson `(T)` and `(FL_r)` remain `OPEN`.

---

## 6. Errata register (proposed for C24-L4)

| ID | Source statement (inherited failing-lemma report) | Corrected statement | Severity |
|---|---|---|---|
| E-463-1 | Factor `17` is floor-uniform; factor `15` is only asymptotic; `R_min = 8` is minimal. | `floor(15x) >= 15 floor(x)` uniformly; factor `15` gives `q_15 < c` for all `N` with `T0 >= 3`; minimal integer rescale factor is `15`. "R_min=8" holds only for integer exponents; real threshold `r_* = 7.162737...`, and factor `15` realizes `7.5`. | minimality/floor-uniformity wording; theorem survives |
| E-463-2 | Factor-17 ceiling `q = (32/63)^8/64 = 2^34/63^8`, margin `rho_0 > 0.4328`, `L_0 > 0.5671`. | Valid but not sharp: exact factor-17 ceiling is `q_17 = u0^{17/2}/64 < q_16`, with `rho_17 > 0.59`, `L_17 > 0.90`; factor-15 minimal ceiling `q_15 in (9.70e-5, 9.72e-5)` with `L_15 > 0.22`. | constants sharpening; no contradiction |
| E-463-3 | Old factor-15 ceiling `u0^{15/2}/64 = 9.7138e-5 < c` treated as asymptotic only because of floor `(15x-1)/(2x)`. | Floor is exact: `floor(15x) >= 15 floor(x)`; no `x >= 1` or asymptotic restriction is needed (only `T0 = floor(Ns) >= 3`). | proof simplification; theorem survives |

The inherited theorem's equivalence, `q = 2^34/63^8 < c`, and `rho_0 > 0.4328`, `L_0 > 0.5671` are all confirmed true; only minimality/floor-uniformity wording and optimal constants change. No erratum affects any actual-Wilson claim (none is made there or here).

---

## 7. Checks and reproduction

`checks.py` is pure Python 3 standard library (`fractions`, `math`, `sys`), deterministic, reads no files, uses no floating-point assertions, and exits 0 only if every check passes. Sections:

- **S0:** `u0 = 32/63 in (0,1)`; `delta = e^c - 1` rational Taylor bracket containing `(1.220777e-4, 1.220778e-4)`; rational `atanh` enclosures for `ln 2` and `ln(63/32)`; certified `7.16 < r_* < 7.17`, `7 < r_* < 15/2`, `14 < 2 r_* < 15`.
- **S1:** exact integer/Fraction comparisons `q_14 > c`, `q_15 < c`, `q_16 = 2^34/63^8 < c`, `q_17 < q_16`; integer square-root rational brackets `9.70e-5 < q_15 < 9.72e-5`, `4.93e-5 < q_17 < 4.96e-5`; `q_15_lo > q_16 > q_17_hi`; `c - q_17 > 7.2e-5`.
- **S2:** rational Taylor `exp` enclosures for `rho_15 in (0.20,0.21)`, `ratio_17 < e^{-0.9}` (certifying `L_17 > 0.90`), `rho_17 > 0.59`, strict improvement over inherited `0.5671`.
- **S3:** floor inequality on an exact rational grid for `r in {2,3,14,15,16,17}`; exact `floor(r theta) <= r-1`; factor-14 exponent limit `7 < r_*`; exact threshold `n > 13/(2(r_*-7))` certified `< 45`; factor-15 uniform exponent `7.5 > r_*`; integer `R_min=8` check `u0^7/64 > c > u0^8/64`.
- **S4:** sharpness identities `q_15 > q_16 > q_17`, `q_15 < c < q_14`, and inherited form `q_16 = 2^34/63^8`.

Run:
```
python3 checks.py > checks.log
```
Observed: `SUMMARY 46 PASS / 0 FAIL` and `ALL CHECKS PASS` (exit 0), saved verbatim in `checks.log`.

---

## 8. Scope, limits, credits

- **Labels.** `PROVED`: Lemma 1; Theorem 1 modulo the inherited quoted `(CI)`; Corollary 1; Theorem 2; Theorem 3 modulo `(CI)`; all exact rational/integer certificates in `checks.py`. `COUNTEREXAMPLE`: factor-14 certifying route (Theorem 2) and the inherited minimality/floor-uniformity wording (E-463-1). `NUMERICAL`: decimal displays of bracketed constants. `OPEN`: actual 4D SU(2) Wilson `(T)`, `(FL_r)`, `(CI)` itself, mass gap, continuum existence/uniqueness, Clay.
- **Limits.** This report does not establish any actual-Wilson bound, counterexample, or model transfer; the obstruction of Theorem 2 is about what the quoted contraction-inequality/rescaling certificate class can deliver. The equivalence in Theorem 3 is conditional on the inherited identity `theta_N = e^{-q_{T,N}} M_{eff,N}` and quoted `(CI)`.
- **Credits.** Inherited opening, definitions, contraction inequality, and failing-lemma formulation from the prior C01 pinned tuned-box report and its exact-check suite; all proofs, error analysis, interval code, and checks in this report are original for this work. No external files, third-party packages, network, or unlicensed material were used.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
