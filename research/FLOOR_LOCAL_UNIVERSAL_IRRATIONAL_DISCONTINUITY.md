# Universal irrational floor-local discontinuity and 2D floor-bias asymptotic erratum

## Integrator card

- **Exact claims / labels.**
  1. **PROVED (exact arithmetic and Diophantine gap; abstract positive trace-class family).** For the floor-local diagonal family with cells of the first `g(N) = floor(sqrt(N))` rationals (denominator order) marked bad, the eventual-bad set is exactly the rationals: `liminf_N B_N = Q cap [0,1)`. Consequently, for every `t > 0`: every rational scale `r` has `lim_N L_N^{(r)}(t) = 0`, while every irrational scale `s` has `limsup_N L_N^{(s)}(t) = exp(-t) > 0`. This upgrades the prior conull-irrational failure to **every** irrational, answers the prior-wave open question ("universal pointwise failure") positively using the same family, and keeps it floor-local, uniformly tight (`0 < L_N^{(s)}(t) <= exp(-t)`), with simple top eigenvalue `1` in a positive trace-class diagonal transfer family. It is an abstract spectrum family, **not** actual 4D Wilson.
  2. **PROVED (growth extension).** For `g(N) = floor(N^gamma)` with `0 < gamma < 3/4`, the same elementary denominator bound `q_J <= 3 J^(2/3)` and the same continued-fraction best-approximation gap give `liminf_N B_N = Q cap [0,1)` and the same universal irrational limsup `exp(-t)`. (A sharper standard count `sum_{q<=Q} phi(q) ~ 3 Q^2 / pi^2` extends the proof range to every `gamma < 1`; not needed for the main result.)
  3. **PROVED / ERRATUM (2D `Z_2` floor-bias asymptotic wording).** For `X_N^floor(s) = log(1 + exp(-2 sigma s_N^2))`, `X_cont(s) = log(1 + exp(-2 sigma s^2))`, `s_N = T_N(s)/N`, `theta_N = {N s}`, the sharp first-order statement is
     `N (X_N^floor - X_cont) = theta_N K(s) + O(1/N)`, `K(s) = 4 sigma s exp(-2 sigma s^2) / (1 + exp(-2 sigma s^2))`.
     Hence for irrational `s` (Weyl), `N (X_N^floor - X_cont)` has no limit: its subsequential limits fill `[0, K(s)]`; for rational `s = p/q` its cluster set is the finite set `{ (k/q) K(s) : k = 0, ..., q-1 }`, so there is no full-sequence limit when `q >= 2`. The prior `O(1/N)` bound (4.4) and derivative estimate survive; only the arrow-to-fixed-`theta` reading (and the dropped subscript in the summary card) is erroneous/ambiguous.
  4. **Survival audit.** Inherited `L`-smooth eventual-exactness criterion, variable-block eventual exactness iff `N_K s in Z`, endpoint jumps, and the all-time floor-time continuity lemma survive re-checking unchanged. Actual 4D `SU(2)` Wilson `(CTL)_s`, `(P)_s`, `(FV-LIM)`, `(RG-LIM)`, Wilson floor smoothing, `(B_tun)`, Smith `E`, and the mass gap remain **OPEN**; no abstract/2D result is promoted to 4D Wilson.
- **Scope:** exact floor arithmetic, real analysis, Diophantine approximation, an abstract floor-local positive trace-class diagonal family, and the exact reduced 2D `Z_2` benchmark. Not an actual 4D `SU(2)` Wilson theorem or counterexample.
- **Constants:** `c = 1/8192 = 2^{-13} = 1.220703125e-4`; `delta = e^c - 1` in rational bracket `(1/8192, 1/8191)`; `phi(q)^2 >= q/2` for `q >= 1`; `q_J <= 3 J^{2/3}`; elementary count `#{fractions in [0,1) of reduced denominator <= Q} >= (sqrt(2)/3) Q^{3/2}`; witness threshold `Q >= 500` with `Q^3 > 432 (Q+1)^2`; exact witness levels `N = 35,287,552` and `496,793,088` (`sqrt(2)-1`), `6,859,000` and `17,373,979` (`sqrt(3)-1`), `8,365,427` and `35,287,552` (`phi-1 = (sqrt(5)-1)/2`); `K(1/2) = 0.755081`, `K(1/2)/2 = 0.377541`; `K(sqrt(2)-1) = 0.687670`, `K(sqrt(3)-1) = 0.746872`, `K(phi-1) = 0.785628` at `sigma = 1`; `exp(-t) = 0.606531, 0.367879, 0.135335` at `t = 0.5, 1, 2`.
- **Files:** `REPORT.md`, `checks.py`, `checks.log` (pure Python 3 standard library; deterministic; reads no files; no network). `checks.log` final line: `SUMMARY: PASS=85141 FAIL=0`.
- **One-line public summary:** The floor-local cell-blocking family that sends every rational scale to `0` has `limsup = exp(-t)` at every irrational scale (not merely almost every one), because converging-denominator gaps put every irrational outside the bad cells infinitely often; the 2D `Z_2` floor-bias first-order term is `theta_N K(s) + O(1/N)`, not a convergent limit in `N`.
- **Opening exploited -> result -> ledger status change:** prior floor-local conull-irrational counterexample and its explicit universal-pointwise-failure open question, plus the 2D `Z_2` floor-bias asymptotic -> exact denominator-count/continued-fraction-gap proof of `liminf_N B_N = Q cap [0,1)`, universal-irrational limsup theorem, and corrected 2D asymptotic with full cluster classification -> the floor-compatible/floor-correction-continuity lane's abstract counterexample component is sharpened from "conull" to "all irrationals" (all-`gamma<3/4` extension included), and the 2D benchmark's first-order statement is corrected; actual-Wilson floor smoothing remains OPEN.

---

## 0. Setup and verdict at a glance

For `s > 0` and integer `N >= 1`, let
`T_N(s) = floor(N s)`, `theta_N(s) = {N s} = N s - T_N(s)`, `s_N = T_N(s)/N -> s`.

The prior-wave floor-local counterexample fixes the rationals `r_1, r_2, ...` in `[0,1)` ordered by increasing reduced denominator (`r_1 = 0/1, r_2 = 1/2, r_3 = 1/3, r_4 = 2/3, r_5 = 1/4, ...`), sets `g(N) = floor(sqrt(N))`, `F_N = {r_1, ..., r_{g(N)}}`, and
`B_N = union_{j <= g(N)} I_{N, floor(N r_j)}`, `I_{N,m} = [m/N, (m+1)/N) subset [0,1)`,
so `|B_N| <= g(N)/N <= N^{-1/2}`. For `s in [0,1)` define
`E_N^{(s)} = 1` if `s notin B_N`, `E_N^{(s)} = 1 + log N` if `s in B_N`,
`R_N^{(s)} = diag(1, exp(-E_N^{(s)}))`, `L_N^{(s)}(t) = exp(-t E_N^{(s)})`.
The family is floor-local (it depends on `s` only through `T_N(s) mod N`) and uniformly tight (`0 < L_N^{(s)}(t) <= exp(-t)`). The prior wave proved that every rational scale has limit `0` and every scale outside a Lebesgue-null set (a.e. irrational) has `limsup = exp(-t)`; it left open whether every irrational can differ from the rational limit simultaneously.

**Main results proved here.**

1. **Universal pointwise separation (Section 2, `PROVED`).** `liminf_N B_N = union_M intersection_{N>=M} B_N = Q cap [0,1)`. Thus every rational is eventually bad (limit `0`) and every irrational is infinitely often good (`limsup = exp(-t) > 0`). The failure set is not merely conull: it is the entire set of irrationals (under the limsup criterion), and the set of scales with limit `0` is exactly the rationals.
2. **Why (Section 1).** The `J`-th rational in denominator order satisfies `q_J <= 3 J^{2/3}` (elementary proof via `phi(q) >= sqrt(q/2)`). For an irrational `alpha`, at `Q = q_{n+1} - 1` from its continued-fraction convergents and `N = floor(Q/3)^3`, all rationals with denominator `<= Q` are farther than `1/N` from `alpha` (best-approximation gap `>= 1/(2 q_{n+1}^2) > 216/Q^3 >= 1/N` for `Q >= 500`), so `alpha notin B_N`. This produces explicit good levels `N -> infinity` for every irrational, verified exactly at `N` up to `4.97e8` for quadratic irrationals in `checks.py`.
3. **Growth extension (Section 2.3, `PROVED`).** With `g(N) = floor(N^gamma)`, `0 < gamma < 3/4`, the same argument still puts every irrational outside `B_N` infinitely often; rationals remain eventually bad. So universal irrational limsup `exp(-t)` persists throughout this range.
4. **2D `Z_2` floor-bias correction (Section 4, `PROVED` / `ERRATUM`).** The exact expansion is `N (X_N^floor - X_cont) = theta_N K(s) + O(1/N)`. For irrational `s`, `theta_N = {N s}` is dense in `[0,1]` (Weyl), so `N (X_N^floor - X_cont)` does not converge and its subsequential limits fill `[0, K(s)]`; for rational `s = p/q` its cluster set is `{0, K(s)/q, ..., (q-1)K(s)/q}`. The inherited `O(1/N)` envelope `0 <= X_N^floor - X_cont <= 2 sqrt(sigma) e^{-1/2}/N` remains valid and uniform for all real `s > 0`.
5. **Actual 4D `SU(2)` Wilson status unchanged: `OPEN`.** None of the families is an actual Wilson transfer operator; no Wilson floor-smoothing, `(CTL)_s`, `(P)_s`, `(FV-LIM)`, or `(RG-LIM)` claim is made.

---

## 1. Denominator counting and the convergent-gap lemma

### 1.1 Denominator counting (`PROVED`)

**Lemma 1.1.** For every integer `q >= 1`, `2 phi(q)^2 >= q`, hence `phi(q) >= sqrt(q/2)`.

*Proof.* Write `q = prod_p p^{a_p}` with `a_p >= 1`; then `phi(q) = prod_p p^{a_p - 1}(p - 1)`, so
`2 phi(q)^2 / q = 2 prod_p p^{a_p - 2}(p - 1)^2`.
For a prime power factor with `a_p >= 2`, `p^{a_p - 2}(p-1)^2 >= 1`. For `a_p = 1`, the factor is `(p-1)^2/p`, which equals `1/2` for `p = 2` and is `>= 4/3 > 1` for every odd prime `p >= 3` (the function `(p-1)^2/p = p - 2 + 1/p` is increasing for `p >= 1`). Thus the product over prime powers is at least `1/2` (the minimum occurs only when `2 || q`), and multiplying by `2` gives `2 phi(q)^2 / q >= 1`. QED.

For `Q >= 1`, let `R(Q)` be the number of rationals in `[0,1)` with reduced denominator `<= Q`. Since `R(Q) = 1 + sum_{q=2}^Q phi(q) = sum_{q=1}^Q phi(q)` (with `phi(1) = 1`),
`R(Q) >= (1/sqrt(2)) sum_{q=1}^Q sqrt(q) >= (1/sqrt(2)) integral_0^Q sqrt(x) dx = (sqrt(2)/3) Q^{3/2}`.

**Corollary 1.2.** Let `r_J` be the `J`-th rational in increasing-denominator order and `q_J` its reduced denominator. Then `q_J <= 2 J^{2/3} + 1 <= 3 J^{2/3}` for every `J >= 1`.

*Proof.* Take `Q_J = ceil(2 J^{2/3})`. Then `R(Q_J) >= (sqrt(2)/3)(2 J^{2/3})^{3/2} = (4/3) J >= J`, so the first `J` rationals all have denominator `<= Q_J`; hence `q_J <= 2 J^{2/3} + 1 <= 3 J^{2/3}`. QED.

### 1.2 Convergent best-approximation gap (`PROVED`, standard CF facts)

**Lemma 1.3.** Let `alpha` be irrational with simple continued-fraction convergents `p_n/q_n`. For `n >= 1`, every rational `p/q` with `1 <= q < q_{n+1}` satisfies
`|alpha - p/q| >= 1/(2 q_{n+1} q) >= 1/(2 q_{n+1}^2)`.

*Proof.* By the best-approximation property of convergents (second kind), `|q alpha - p| >= |q_n alpha - p_n|` for all `1 <= q < q_{n+1}`. The standard error bound for convergents gives `|alpha - p_n/q_n| > 1/(q_n (q_n + q_{n+1}))`, hence `|q_n alpha - p_n| > 1/(q_n + q_{n+1}) >= 1/(2 q_{n+1})`. Therefore `|alpha - p/q| = |q alpha - p|/q >= |q_n alpha - p_n|/q > 1/(2 q_{n+1} q)`. QED.

---

## 2. Universal pointwise separation theorem

### 2.1 Statement and proof (`PROVED`, abstract positive trace-class family)

**Theorem 2.1.** For the family of Section 0 with `g(N) = floor(sqrt(N))`:
1. `liminf_N B_N := union_{M>=1} intersection_{N>=M} B_N = Q cap [0,1)`.
2. For every rational `r in [0,1)` and every `t > 0`, `L_N^{(r)}(t) = N^{-t} exp(-t) -> 0`.
3. For every irrational `s in [0,1)` and every `t > 0`, `limsup_N L_N^{(s)}(t) = exp(-t)`.
4. The family is floor-local, uniformly tight (`0 < L_N^{(s)}(t) <= exp(-t)`), and consists of positive trace-class diagonal operators with simple top eigenvalue `1`. In particular, convergence at every rational scale (to the continuous limit `0`) plus uniform tightness plus floor-locality does not control any irrational scale: the rational-limit/irrational-limsup mismatch holds at **every** irrational, not just almost every one.

*Proof.* (1) If `r = r_j` is rational, then for every `N >= j^2` one has `g(N) = floor(sqrt(N)) >= j`, so `r_j in F_N` and `floor(N r_j)/N` is the cell containing `r_j`; hence `r_j in B_N` for all `N >= j^2`. Thus `Q cap [0,1) subset liminf_N B_N`.

Conversely, let `alpha in [0,1)` be irrational. Fix a convergent index `n` large enough that `q_{n+1} >= 501`, set `Q = q_{n+1} - 1`, and `N = floor(Q/3)^3`. Since `Q >= 500`, `floor(Q/3) >= Q/6` and `N >= Q^3 / 216`; hence `1/N <= 216/Q^3`. Also `Q^3 > 432 (Q+1)^2` holds for `Q >= 500` (indeed `Q^3/(Q+1)^2 = Q (Q/(Q+1))^2 >= 500 (500/501)^2 > 497 > 432`), so
`1/(2 q_{n+1}^2) = 1/(2 (Q+1)^2) > 216/Q^3 >= 1/N`.

Now by Corollary 1.2 every rational among `F_N` has denominator `<= q_{g(N)} <= 3 g(N)^{2/3} <= 3 N^{1/3} = 3 floor(Q/3) <= Q < q_{n+1}`. By Lemma 1.3, every such rational `p/q` satisfies `|alpha - p/q| >= 1/(2 q_{n+1}^2) > 1/N`. Therefore no rational in `F_N` lies in the same `N`-cell as `alpha`, so `alpha notin B_N`.

Since `q_n -> infinity`, this produces arbitrarily large levels `N` with `alpha notin B_N`. Hence no irrational lies in `liminf_N B_N`, proving (1).

(2) For rational `r = r_j` and `N >= j^2`, `r in B_N`, so `E_N^{(r)} = 1 + log N` and `L_N^{(r)}(t) = exp(-t(1 + log N)) = N^{-t} exp(-t) -> 0` for every `t > 0`.

(3) For irrational `alpha`, for infinitely many `N` (those constructed above with `alpha notin B_N`) we have `E_N^{(alpha)} = 1` and `L_N^{(alpha)}(t) = exp(-t)`. For all `N`, `E_N^{(alpha)} >= 1`, so `0 < L_N^{(alpha)}(t) <= exp(-t)`. Hence `limsup_N L_N^{(alpha)}(t) = exp(-t) > 0`.

(4) Floor-locality and the trace-class/tightness properties are immediate from the definition: `R_N^{(s)} = diag(1, exp(-E_N^{(s)}))` is positive self-adjoint trace class with simple top eigenvalue `1`; `E_N^{(s)}` depends on `s` only through the integer `T_N(s) mod N`; and `E_N^{(s)} >= 1` gives `0 < L_N^{(s)}(t) <= exp(-t)`. QED.

**Remark 2.2 (convergence set and badly approximable scales).** Since `B_N` is a union of `N`-grid cells, `liminf_N B_N = Q` means the set of scales with `L_N^{(s)}(t) -> 0` is exactly the rationals. For a badly approximable irrational `alpha` (`|alpha - p/q| >= c(alpha)/q^2` for all `p/q`), every rational among `F_N` has denominator `<= 3 N^{1/3}` and therefore `|alpha - p/q| >= c(alpha)/(9 N^{2/3}) > 1/N` for all large `N`; hence `alpha notin B_N` eventually, so `L_N^{(alpha)}(t) = exp(-t)` eventually: the sequence converges to the wrong (irrational) limit `exp(-t) != 0`. For irrationals in `limsup_N B_N \ Q`, both good and bad levels occur infinitely often and `L_N^{(s)}(t)` oscillates between `exp(-t)` and values tending to `0`. In both cases `limsup = exp(-t)`. This also shows that "differ at every irrational" holds in the sharp limsup sense and that the pointwise behavior at a given irrational is governed by its Diophantine approximation type (badly approximable scales converge to `exp(-t)`; very well approximable scales in `limsup B_N` oscillate).

**Remark 2.3 (relation to the prior proof).** The prior proof used the measure bound `|B_N| <= N^{-1/2}` to show `mu(liminf_N B_N) = 0`, which only controls Lebesgue-a.e. scales. The convergent-gap argument above replaces the measure estimate by exact Diophantine information and shows the null exceptional set `liminf_N B_N` is exactly `Q cap [0,1)`. Both arguments are consistent: `Q` has Lebesgue measure zero.

### 2.2 Certified witnesses (`checks.py` S1)

`checks.py` verifies:
- `2 phi(q)^2 >= q` exactly for all `q <= 6000`, and `q_J^3 <= 27 J^2` for all `J <= 4000` in the denominator-ordered rational list.
- The convergent error `< 1/q_n^2` for 4 quadratic irrationals (`sqrt(2)-1`, `sqrt(3)-1`, `phi-1`, `sqrt(5)-2`).
- The constructive outside-`B_N` witnesses exactly at `N = (floor(Q/3))^3`:
  - `sqrt(2)-1`: `(Q, N) = (984, 35,287,552)` and `(2377, 496,793,088)`;
  - `sqrt(3)-1`: `(570, 6,859,000)` and `(779, 17,373,979)`;
  - `phi-1`: `(609, 8,365,427)` and `(986, 35,287,552)`,
  where membership in `B_N` is checked by exact integer arithmetic over all `J = floor(sqrt(N))` rationals and exact quadratic-surd floor `floor(N alpha)`.

### 2.3 Growth boundary `g(N) = floor(N^gamma)` (`PROVED` for `gamma < 3/4`)

**Proposition 2.4.** Let `0 < gamma < 3/4` and replace `g(N)` by `floor(N^gamma)` (same denominator-ordered rational list). Then `liminf_N B_N = Q cap [0,1)`; every rational has limit `0` and every irrational has `limsup = exp(-t)` for all `t > 0`.

*Proof.* The rational argument is unchanged because `g(N) -> infinity`. For irrational `alpha`, fix `Q = q_{n+1} - 1` large and set `N = floor((Q/3)^{3/(2 gamma)})`. By Corollary 1.2, every rational among `F_N` has denominator `<= 3 g(N)^{2/3} <= 3 N^{2 gamma/3} <= Q < q_{n+1}`. Also, for large `Q`, `N >= (1/2)(Q/3)^{3/(2 gamma)}`, so `1/N <= 2 * 3^{3/(2 gamma)} Q^{-3/(2 gamma)}`. Since `gamma < 3/4` gives `3/(2 gamma) > 2`, the convergent gap `>= 1/(2(Q+1)^2)` exceeds `1/N` for all large `Q`. Thus `alpha notin B_N` for arbitrarily large `N`. QED.

For `gamma = 2/3`, `N = floor((Q/3)^{9/4})` gives exact witnesses around `N = 4.58e5` and larger; `checks.py` S3 verifies `alpha = sqrt(2)-1` outside `B_N` there with `J = floor(N^{2/3})`. (With the standard asymptotic `sum_{q<=Q} phi(q) = 3 Q^2/pi^2 + O(Q log Q)`, the same proof extends to all `0 < gamma < 1`; the elementary bound above is kept self-contained.)

---

## 3. Survival audit of inherited floor claims

The adversarial re-check finds no defect in the following inherited statements; they survive as stated.

1. **Fixed-`L` eventual exactness (prior correction).** For `theta = {N_0 s}`, there exists `K_0` with `T_{L^{k+1} N_0} = L T_{L^k N_0}` for all `k >= K_0` iff `theta` is rational with reduced denominator `L`-smooth (not necessarily a power of `L`); `L = 6, s = 1/2, N_0 = 1` remains the sharp composite-`L` witness. `checks.py` S0 reconfirms the single-step criterion `{N s} < 1/L` and the defect identity `T_{L N} - L T_N = floor(L theta)`.
2. **Variable-block eventual exactness.** For arbitrary `L_k >= 2`, `N_{k+1} = L_k N_k`, eventual exactness holds iff `N_K s in Z` for some `K`; free block factors make this possible iff `s` is rational; irrational scales never have an eventually exact ray and have no infinite exact chain.
3. **Endpoint jumps.** The compatible set is a union of left-closed/right-open intervals `[m/N_0, (m+L^{-K})/N_0)` with defect exactly `1` at the right endpoint; `s = 7/10` is the endpoint for `(N_0, L, K) = (5,2,1)`.
4. **Floor-time continuity.** If `L_N(t) -> L(t)` for all fixed `t > 0` with `L(t) < infinity`, then `L` is continuous on `(0, infinity)` (Bernstein) and `L_N(s_N) -> L(s)`; the boundary-layer counterexample without a left neighborhood (and with `(U)` failing below `s`) remains sharp.
5. **2D `Z_2` envelope.** `0 <= X_N^floor(s) - X_cont(s) <= 2 sqrt(sigma) e^{-1/2}/N` for every real `s > 0`, uniformly in rational/irrational `s`; the first-order refinement needs the correction in Section 4.

---

## 4. 2D `Z_2` floor-bias asymptotic: correction and cluster classification

For the tuned 2D `Z_2` principal floor box, `X_N^floor(s) = log(1 + exp(-2 sigma s_N^2)) = f_sigma(s_N)` with `f_sigma(x) = log(1 + exp(-2 sigma x^2))` and `s_N = s - theta_N/N`, `theta_N = {N s} in [0,1)`. The derivative computation is
`f_sigma'(x) = -4 sigma x exp(-2 sigma x^2)/(1 + exp(-2 sigma x^2)) =: -K(x)`,
`|f_sigma'(x)| <= 2 sqrt(sigma) e^{-1/2}`, giving the inherited bound `0 <= f_sigma(s_N) - f_sigma(s) <= 2 sqrt(sigma) e^{-1/2}/N`.

Taylor's theorem at `s` gives, for each fixed `s > 0` and all large `N`,
`f_sigma(s_N) - f_sigma(s) = -K(s)(s_N - s) + (1/2) f_sigma''(xi_N)(s_N - s)^2 = K(s) theta_N / N + O(1/N^2)`,
with a uniform constant depending only on `sigma` and a compact neighborhood of `s`. Multiplying by `N`:
`N (X_N^floor - X_cont) = theta_N K(s) + O(1/N)`. (4.1)

**Consequences (`PROVED`).**
- **Irrational `s`:** by Weyl's equidistribution theorem, `theta_N = {N s}` is dense in `[0,1]`. Since `O(1/N) -> 0` and `theta -> theta K(s)` is increasing with `K(s) > 0`, the subsequential limits of `N (X_N^floor - X_cont)` are exactly `[0, K(s)]`. In particular `N (X_N^floor - X_cont)` does **not** converge for any irrational `s > 0`.
- **Rational `s = p/q`:** `theta_N` is periodic modulo `q`, with values `{r p/q mod 1} = {0, 1/q, ..., (q-1)/q}`. Hence `N (X_N^floor - X_cont)` converges along every residue class `N == r (mod q)` to `{r p/q} K(s)`, and its full cluster set is `{ (k/q) K(s) : k = 0, ..., q-1 }`. For `q >= 2` there is no full-sequence limit; the liminf is `0` and the limsup is `((q-1)/q) K(s)`.
- **Correct statement:** if one wants a first-order "asymptotic", it is the `O(1/N)` expansion (4.1) with the sequence `theta_N` on the right, or the ratio statement `N (X_N^floor - X_cont)/(theta_N K(s)) -> 1` along subsequences with `theta_N` bounded away from `0`. The arrow statement `N (X_N^floor - X_cont) -> theta K(s)` with a fixed `theta` (as printed in the prior summary card) is not a valid full-sequence limit; it must carry the subscript `theta_N` and be read as an error term, not as convergence.

**Numerical certification (`checks.py` S4).** For `sigma = 1, 2`:
- `f_sigma' = -K` is confirmed by finite differences; the residual `|N (X_N^floor - X_cont) - theta_N K(s)| <= 4/N` is verified for `N in {64, 128, 256, 512, 1024}` on `sqrt(2)-1`, `sqrt(3)-1`, `phi-1`.
- `s = 1/2`, `sigma = 1`: even `N` gives `N (X_N^floor - X_cont) -> 0`, odd `N` gives `-> K(1/2)/2 = 0.377541` (two distinct cluster limits); the `O(1/N)` residual is `< 2/N`.
- `s = 7/10` and `3/7`: the predicted residue-class limits `{r p/q mod 1} K(s)` are verified at `N = r + 2000 q` within `3/N`.
- `sqrt(2)-1`, `sqrt(3)-1`, `phi-1`: explicit `N` with `theta_N` near `0` and near `1` are found (`N = 1562, 1393`; `1351, 1560`; `1220, 1364` respectively) and `N (X_N^floor - X_cont)` is verified near `0` and near `K(s)` (`K = 0.687670, 0.746872, 0.785628`), confirming nonconvergence.
- The prior check at `N = 512` for `s = 3/7` (ratio `N*bias/(theta_N K(s)) ~ 1`) is reproduced and is consistent with (4.1); it did not test the full-sequence limit.

---

## 5. Ledger movement, consumers, and remaining OPEN items

| Component | Before | After | Evidence | Scope |
|---|---|---|---|---|
| Floor-local irrational failure set | conull (`limsup = exp(-t)` a.e. irrational); universal pointwise failure explicitly left open | `PROVED`: `liminf_N B_N = Q cap [0,1)`; every rational limit `0`; every irrational `limsup = exp(-t)` for all `t > 0`; universal pointwise separation resolved positively | Section 2.1; `checks.py` S1-S2 | abstract positive trace-class floor-local family; not 4D Wilson |
| Growth boundary of the cell-blocking construction | not analyzed | `PROVED` for `g(N) = floor(N^gamma)`, `0 < gamma < 3/4` (same universal separation); witnesses at `gamma = 2/3` | Section 2.3; `checks.py` S3 | exact arithmetic/Diophantine; abstract |
| 2D `Z_2` first-order floor bias | `N(X_N^floor-X_cont) -> theta K(s)` (summary card; `theta_N` in text) | `PROVED`/`ERRATUM`: `N(X_N^floor-X_cont) = theta_N K(s) + O(1/N)`; irrational subsequential limits `[0,K(s)]`; rational cluster set `{k K(s)/q}` | Section 4; `checks.py` S4 | exact reduced 2D `Z_2` benchmark |
| Inherited `L`-smooth/variable-block/endpoint/floor-time claims | closed (abstract/exact) | survive audit unchanged | Section 3; `checks.py` S0 | exact floor arithmetic/real analysis |
| Actual 4D `SU(2)` Wilson `(CTL)_s`, `(P)_s`, `(FV-LIM)`, `(RG-LIM)`, floor smoothing, `(B_tun)`, Smith `E`, mass gap | `OPEN` | `OPEN` (unchanged) | throughout | actual 4D Wilson |

**Consumers.**
- *Floor-smoothing / rational-to-irrational propagation:* the counterexample shows that even convergence at every rational scale to the constant `0`, uniform tightness, and floor-locality can fail at every irrational scale; uniform scale equicontinuity (or an equivalent uniform derivative/Schatten bound) at the target irrational scale is indispensable at every irrational, not merely a.e. The elementary proof mechanism (denominator counting + convergent gap) is reusable wherever a floor-local family marks cells of a sparse set of rationals.
- *Exact block-spin / RG:* variable-block eventual exactness remains equivalent to `N_K s in Z` (free block factors: rational `s` only), and the `L`-smooth criterion for fixed `L` remains the correct statement.
- *2D benchmarks:* the `O(1/N)` uniform floor-correction bound remains valid for all `s`; first-order expansions must retain `theta_N = {N s}` and cannot be used as full-sequence limits at irrational (or non-integer rational) `s`.

**Remaining OPEN.**
1. Actual 4D `SU(2)` Wilson principal-floor `(CTL)_s`, `(P)_s`, `(FV-LIM)`, `(RG-LIM)`, a Wilson-specific uniform floor-smoothing/derivative or Schatten bound, `(B_tun)`, Smith `E`, and the mass gap. No abstract/2D result here closes an actual-Wilson input.
2. Whether the exact cell-blocking construction admits a growth threshold at `gamma = 1` when `g(N) = floor(N^gamma)` and whether a floor-local family can converge at every rational while failing by **nonconvergence** (not merely a different limit) at every irrational; the present family converges to `exp(-t)` at badly approximable irrationals and fails by limsup elsewhere, and the convergence-to-`0` set is exactly the rationals.

---

## 6. Reproducibility

All checks are in `checks.py` (pure Python 3 standard library: `math`, `decimal`, `fractions`; deterministic; no file reads; no randomness; no network). Run from the report directory:

```
python3 checks.py > checks.log
```

Sections:
- **S0:** inherited constants `c = 1/8192 = 2^{-13}`, rational bracket for `delta`, floor defect and single-step criterion over exact `Fraction` scales.
- **S1:** exact verification of `2 phi(q)^2 >= q` for `q <= 6000`; `q_J^3 <= 27 J^2` for `J <= 4000`; convergent error `< 1/q^2` for four quadratic irrationals; exact outside-`B_N` witnesses at `N` up to `496,793,088` for `sqrt(2)-1`, `17,373,979` for `sqrt(3)-1`, and `35,287,552` for `phi-1`.
- **S2:** `N <= 3000` census of the universal-separation family: rational eventual badness from `N = j^2`; good/bad counts for four quadratic irrationals; measure bound; good levels in every sampled tail window; exact trace identities at `t = 0.5, 1, 2`.
- **S3:** `gamma = 2/3` growth-extension witness for `sqrt(2)-1` with exact `floor(N^{2/3})` and denominator bound `Q(N) <= Q`.
- **S4:** derivative identity, `O(1/N)` residual bound, rational residue-class cluster limits, irrational nonconvergence witnesses, and reproduction of the prior `N = 512`, `s = 3/7` ratio check.

`checks.log` final line: `SUMMARY: PASS=85141 FAIL=0`. No external data or unlicensed material is used; the continued-fraction best-approximation theorem, Bernstein's theorem on completely monotone functions, and Weyl's equidistribution theorem are standard results, and the floor family and prior floor-arithmetic results are credited to the prior-wave records.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
