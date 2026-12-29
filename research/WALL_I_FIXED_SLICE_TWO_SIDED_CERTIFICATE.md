# Certified interval/PSD/Sturm certificate for the Wall-I fixed-slice leaf: actual-Wilson ceilings at T=1,2 and sharp T>=3 no-go for the two-sided class

## Integrator card

| Field | Entry |
|---|---|
| **Exact claims / labels** | **(1) `PROVED` (exact rational interval computation; actual 4D SU(2) Wilson `(1,1,1)` slice).** At `beta=19/100`, `T=1`, the two-sided Wilson ceiling gives `x_1(beta) in [0.051775247888999412, 0.051775247889001445] > delta=e^c-1`, hence `X_1 > c` and explicitly `X_1 >= log(1+x_1) > x_1/(1+x_1) > 0.04922653199 > 403.26 c` (versus the inherited `23.036 c` at `beta=1,T=1`). **(2) `PROVED` (actual Wilson fixed slice).** At `beta=1/6`, `T=2`, `x_2(beta) in [0.00070622908600631454, 0.00070622908600631454] > delta`, hence `X_2 > 0.000705730678 > 5.781 c > c`. **(3) `PROVED` (sharp certificate-class obstruction, all `beta>0`, all `T>=3`).** For every `beta>0` and every integer `T>=3`, the two-sided lower bound obeys `x_T(beta) <= x_3(beta) < delta = e^c-1`; certified analytic split bounds are `x_3 < 2.3148e-5` for `beta<=13/25`, `x_3 < 8.786e-5` for `13/25<=beta<=2`, and `x_3 < 9.51e-13` for `beta>=2`. Thus the two-sided fixed-slice theorem can **never** certify a ceiling `X_T>c` for `T>=3`; `T=2` is the exact maximal time extent at which its certificate class is nonempty. **(4) `PROVED` (exact rational PSD/Sylvester + spectral witness).** The two-sided bound is attained exactly by `m=1, M=3, D=diag(1,1/2,1/4), K=diag(3,1,1)` (`K-mI>=0`, `MI-K>=0`, `Tr T/lambda_max(T)=5/4=1+(m/M)(Tr D/d_0-1)`, roots `{1/4,1/2,3}`); Bessel/multiplicity tables at `beta=1` reproduce `Q=1+3r+6r^2+5r^3 in (2.13602683409404,2.13602683409405)` and `n_i<=1` multiplicities `1,3,6,5`, total `15`. **(5) `OPEN` (unchanged):** the moving weak-coupling principal tuned-box leaf `E_WILSON` / `(FL_princ)` (`X_N(s)<=1/8192` along `beta_N->infinity`) is not proved or refuted. |
| **Scope** | Actual 4D SU(2) Wilson on the fixed `(1,1,1)` spatial slice, fixed coupling `beta`, fixed time extent `T`. Claim (1)-(2) are unconditional actual-Wilson finite-slice ceilings; (3) is a sharp no-go for the two-sided spectral certificate class (class contains `K=mI`, which has `X_T=0`, so it can never refute the actual operator). No statement about the moving principal box, thermodynamic limit, continuum, mass gap, or Clay problem is made. |
| **Constants** | `c=1/8192=1.220703125e-4`; `delta=e^c-1` bracketed at `1.2207776338377108e-4` (exact rational interval width `<1e-39`); `x_1(19/100)=0.051775247888999412..0.051775247889001445`; `x_1/c=424.142831`; `X_1/c>403.263750` (using `log(1+x)>x/(1+x)`); `x_2(1/6)=0.00070622908600631454`; `x_2/c=5.785429`; `X_2/c>5.781346`; `U=A_3(2)^upper<1.265`, `U=1.264181150389162`; small/middle/large-beta no-go bounds `2.3148e-5`, `8.785e-5`, `9.50e-13` all `< delta_lo=1.2207776338377108e-4`. |
| **Files** | `CLAIM.md`; `REPORT.md`; `certify.py`; `certify.log` (`SUMMARY PASS=21 FAIL=0 TOTAL=21`); `corruption_tests.py`; `corruption.log` (`SUMMARY PASS=12 FAIL=0 TOTAL=12`). |
| **One-line public summary** | Exact rational interval/PSD/spectral certificates prove strong actual-Wilson fixed-slice trace ceilings at `T=1` (`>403 c`, `beta=19/100`) and `T=2` (`>5.78 c`, `beta=1/6`), and prove the two-sided spectral certificate class is empty for every `T>=3`. |
| **Opening exploited** | Prior-wave Theorem 1 of the two-sided fixed-slice Wilson ceiling (sharp bound `X_T >= log(1+e^{-6 beta T} S_T(beta))`), exact rational Bessel bounds and `(1,1,1)` diagonal spectrum, two-sided compression class results, and Wall-I consumer contracts (`E_WILSON` single-leaf bundle). |
| **Ledger item moved** | `C22-L2` (smallest open leaf of the Wall-I/Existence chain): opening = fixed-slice two-sided certificate had only one `23.04 c` point at `(beta=1,T=1)`; result = certified actual-Wilson ceilings `>403 c` at `(beta=19/100,T=1)` and `>5.78 c` at `(beta=1/6,T=2)`, plus sharp exact obstruction that the two-sided class can certify no ceiling for `T>=3` and hence never for a principal tuned box with `T_N>=3`. Status change: finite-slice leaf ceiling sharpened/extended and its two-sided spectral route closed; `E_WILSON` / `(FL_princ)` remains `OPEN`. |

---

## 1. Opening exploited -> result -> ledger status change

The shortest Wall-I route consumes the single leaf `E_WILSON` (equivalently `(FL_princ)` / `(B_*)`): a uniform actual-Wilson bound `X_N(s)<=c=1/8192` at one pinned weak-coupling tuned box. The prior-wave two-sided fixed-slice theorem proved a rigorous finite-slice actual-Wilson ceiling using only the two-sided range `mI<=K<=MI` of the Wilson multiplier `K=omega([U,V])omega([V,W])omega([W,U])`, with `m=e^{-3 beta}`, `M=e^{3 beta}`:

\[
X_T(\beta):=\log\frac{\operatorname{Tr}T_D^T}{\lambda_{\max}(T_D)^T}
\ge \log\left(1+x_T(\beta)\right),\qquad
x_T(\beta):=e^{-6\beta T}S_T(\beta),\quad
S_T(\beta):=\sum_{i\ge1}\left(\frac{d_i}{d_0}\right)^T,
\tag{1}
\]

where `D=diag(prod_i c_{n_i}(beta))`, `c_n(beta)=2 I_{n+1}(beta)/beta`, and
`S_T(beta)=sum_{n!=0} dim_3(n) (r_{n1}r_{n2}r_{n3})^T`, `r_n=I_{n+1}(beta)/I_1(beta)`.

The prior-wave exact Bessel/diagonal-spectrum work certified a single point `beta=1, T=1` giving `X_1 >= 0.002811964... = 23.0356 c`. The present work turns this into a certified optimization/obstruction over `(beta,T)`:

1. **Stronger actual-Wilson ceilings at two rational couplings.** At `beta=19/100, T=1`, `x_1 > 0.0517752478`, so `X_1 > 0.0492265 > 403.26 c` (17.5x the inherited `23.04 c` constant); at `beta=1/6, T=2`, `x_2 > 0.0007062`, so `X_2 > 0.0007057 > 5.781 c`.
2. **Sharp `T>=3` no-go for the two-sided certificate class.** For every `beta>0` and every `T>=3`, `x_T(beta) <= x_3(beta) < delta=e^c-1`; the two-sided theorem's guaranteed lower bound never reaches `c`. Consequently `T=2` is the exact maximal time extent of the class and no principal tuned box with `T_N>=3` can be certified by this route. (The actual operator may of course still satisfy `X_T>c`; the class also contains `K=mI`, giving `X_T=0`, so the no-go is about certificate power, not an actual-Wilson upper bound.)
3. **Exact PSD/Sylvester and spectral checks** confirm the two-sided class bound is sharp and the Bessel/multiplicity constants are reproduced without floating-point assumptions.

**Ledger change.** `C22-L2` finite-slice ceiling sub-status is sharpened and extended; the two-sided spectral route to the moving principal leaf is sharply obstructed at `T=2`; the actual leaf `E_WILSON`/`(FL_princ)` remains `OPEN`.

---

## 2. Certified interval machinery (pure stdlib, exact `Fraction`)

Every enclosure below is an exact rational interval `[lo,hi]` with outward rounded `Fraction` endpoints; no floating point enters any certificate. Floats appear only in printed diagnostics.

- **Positive Bessel series.** `I_nu(beta)=sum_{k>=0}(beta/2)^{nu+2k}/(k!(nu+k)!)` has positive terms. For an interval `beta in [a,b]`, each term is evaluated at `a` for the lower endpoint and at `b` for the upper; after `k` terms the upper tail is bounded by `term_k(b)*r/(1-r)` with `r=(b/2)^2/((k+1)(nu+k+1))<1`. Truncation is at relative tail `<10^{-40}`.
- **Ratios.** `r_0=1` exactly and `r_n=I_{n+1}/I_1` is enclosed by `[num_lo/den_hi, num_hi/den_lo]`.
- **Elementary upper bound.** Termwise comparison in the positive Bessel series gives
  `I_{k+1}(beta)/I_k(beta) < beta/(2(k+1))` for every `k>=0`, `beta>0`; multiplying `k=1..n` gives
  \[
  0<r_n(\beta)<\frac{(\beta/2)^n}{(n+1)!}\qquad(n\ge1),\qquad
  \frac{r_{n+1}(\beta)}{r_n(\beta)}<\frac{\beta}{2(n+2)}.
  \tag{2}
  \]
- **Finite sum plus certified tail for `S_T`.** With `dim_3(n1,n2,n3)<=prod_i(n_i+1)` and the exact multiplicities `dim_3` through `n_i<=N=8`, we compute the exact finite part and bound the tail by `A_T^3 - A_{T,\mathrm{fin}}^3`, where `A_T=sum_{n>=0}(n+1)r_n^T` and the omitted tail of `A_T` beyond `N` is bounded by the geometric ratio `q=beta/(2(N+2))` from (2):
  `sum_{n>N}(n+1)r_n^T <= r_N^T Q((N+2)-(N+1)Q)/(1-Q)^2`, `Q=q^T`.
- **Exponential.** `e^{y}` uses the positive Taylor series with geometric tail for `y>=0`; `e^{-y}` is enclosed by `[1/exp_hi, 1/exp_lo]`.
- **Threshold.** `delta=e^c-1` with `c=1/8192` is enclosed directly by `exp_iv([c,c])-1`.
- **Log-free threshold test.** Since `log(1+x)` is strictly increasing, `x_T(beta)>delta` implies `X_T(beta)>c`; for quantitative reporting we use the elementary inequality `log(1+x)>x/(1+x)`.

The truncated/analytic upper bounds used in the global no-go are also exact rational inequalities checked in `certify.py`.

---

## 3. Certified actual-Wilson ceilings at `T=1` and `T=2`

**(A) `T=1`, `beta=19/100`.** Exact interval evaluation gives

\[
S_1(19/100)\in\text{a tight certified enclosure},\qquad
x_1(19/100)\in[0.051775247888999412,\ 0.051775247889001445]>1/20>\delta.
\]

Hence `X_1 >= log(1+x_1) > 0.049226531992 > 403.26 c > c`. In the two-sided class `K` may be replaced by the actual Wilson multiplier; thus this is an unconditional actual 4D SU(2) Wilson ceiling on the fixed `(1,1,1)` slice at `beta=19/100, T=1`, valid for every character cutoff and the full trace-class operator.

**(B) `T=2`, `beta=1/6`.** Exact interval evaluation gives

\[
x_2(1/6)\in[0.00070622908600631454,\ 0.00070622908600631454] > 7/10000 > \delta,
\]

hence `X_2 > log(1+x_2) > 0.000705730678 > 5.781 c > c`. This is the first certified `T=2` actual-Wilson ceiling in the two-sided class.

---

## 4. Sharp obstruction: no two-sided ceiling certificate for `T>=3`

**Theorem (certified no-go).** For every real `beta>0` and every integer `T>=3`,

\[
x_T(\beta)\le x_3(\beta)<\delta=e^c-1.
\]

Therefore the bound (1) never proves `X_T>c` for `T>=3`; `T=2` is the maximal time extent at which the two-sided certificate class is nonempty.

**Proof.** Since `0<r_n<1` for `n>=1` and every non-vacuum triple has at least one `n_i>=1`, `S_T<=S_3` for `T>=3`, hence `x_T<=x_3`. Put `A_3(beta)=sum_{n>=0}(n+1)r_n(beta)^3`. By `dim_3(n)<=prod_i(n_i+1)`,

\[
S_3(\beta)\le A_3(\beta)^3-1,\qquad x_3(\beta)\le e^{-18\beta}\bigl(A_3(\beta)^3-1\bigr).
\tag{3}
\]

Split `beta>0` into three ranges.

**Range I: `0<beta<=13/25`.** By (2), for `n>=1`, `r_n < (beta/2)^n/(n+1)! <= (beta/4)^n` (because `(n+1)! >= 2^n`). Setting `t=(beta/4)^3 <= t_0=(13/100)^3=0.002197`, we have
`A_3 <= 1+sum_{n>=1}(n+1)t^n = 1+t(2-t)/(1-t)^2`. Since `(2-t)/(1-t)^2` is increasing on `(0,2)` and equals `<=21/10` at `t_0` (exact check `C2a`), `A_3 <= 1+(21/10)t`. With `u=(21/10)t <= u_0=(21/10)t_0`, exact rational arithmetic gives `((1+u_0)^3-1)/t_0 = 6.3291... < 64/10` (`C2b`), so `A_3^3-1 <= (64/10)t = beta^3/10`. Therefore
`x_3 <= e^{-18 beta} beta^3/10`. The function `beta^3 e^{-18 beta}` has its maximum at `beta=1/6` (derivative `3 beta^2 e^{-18 beta}(1-6 beta)`), equal to `1/(216 e^3)`. Since `e^3>20` (`C1`, exact Taylor lower bound), `x_3 < 1/(43200)=2.31481e-5 < delta_lo` (`C2c`). This is the certified line `C2`.

**Range II: `13/25<=beta<=2`.** By (2), `r_n <= (beta/2)^n/(n+1)! <= 1/(n+1)!`, so
`A_3(beta) <= A_3(2) <= sum_{n=0}^{20}(n+1)/((n+1)!)^3 + tail = U = 1.264181150389162 < 1265/1000` (exact rational tail bound, `C3a`). Hence
`x_3 <= e^{-18(13/25)}(U^3-1) = 8.785276422e-5 < delta_lo` (`C3b`, exact exponential interval at `936/100`). This is `C3`.

**Range III: `beta>=2`.** Let `m=floor(beta/2)+1`; then `beta/2<=m<=beta`. For `n<=m`, `r_n<1` gives `sum_{n=0}^m(n+1) <= (m+1)(m+2)/2 <= (beta+1)(beta+2)/2 <= (3/2)beta^2`. For `n>=m+1`, by (2) with `q=beta/(2(m+2))<=beta/(beta+4)` and `1-q^3>=1-q>=4/(beta+4)`,
\[
\sum_{n=m+1}^{\infty}(n+1)r_n^3
\le \frac{q^3(m+2)}{1-q^3}+\frac{q^6}{(1-q^3)^2}
\le \frac{\beta(\beta+4)}{2}+\frac{(\beta+4)^2}{16}
\le \frac{3}{2}\beta^2+\frac{9}{16}\beta^2.
\]
Thus `A_3 <= (3/2+33/16)beta^2 = 57/16 beta^2 < 4 beta^2`. Therefore
`x_3 <= e^{-18 beta}(4 beta^2)^3 = 64 beta^6 e^{-18 beta}`. For `beta>=2`, `beta^6 e^{-18 beta}` is decreasing (log-derivative `6/beta-18 <= -15 < 0`), so
`x_3 <= 64*64*e^{-36} = 9.50077e-13 < delta_lo` (`C4`, exact Taylor lower bound for `e^{36}`). This is `C4`.

All three ranges give `x_3<delta`; since `x_T<=x_3` for `T>=3`, the theorem follows. `QED`.

**Consequence for the Wall-I leaf.** Every principal tuned box has `T_N=floor(Ns)>=3` for all sufficiently large `N`. Hence the two-sided spectral inequality (1) gives no ceiling `X_T>c` anywhere on the principal tuned-box regime; the only actual-Wilson fixed-slice ceilings obtainable from this class occur at `T=1` and `T=2`. Closing `E_WILSON`/`(FL_princ)` requires genuinely Wilson-specific input beyond the two-sided range (as also required by the prior-wave block/PSD no-go). The actual moving-box leaf remains `OPEN`; no counterexample to it is claimed.

---

## 5. PSD/Sylvester, spectral and multiplicity checks

- **Sharpness witness (`D1-D4`).** With `m=1`, `M=3`, `D=diag(1,1/2,1/4)`, `K=diag(3,1,1)=mI+(M-m)P_0`, all diagonal entries of `K-mI` and `MI-K` are nonnegative (all principal minors of diagonal matrices are products of nonnegative entries), and `T=D^{1/2} K D^{1/2}=diag(3,1/2,1/4)`. Its exact spectral roots in increasing order are `{1/4,1/2,3}` with `lambda_max=3`; `Tr T/lambda_max=5/4` equals `1+(m/M)(Tr D/d_0-1)=1+(1/3)(7/4-1)=5/4` exactly. Thus (1) is sharp in the two-sided class.
- **Beta=1 diagonal trace (`E1-E2`).** Exact rational Bessel enclosures give `r=c_1(1)/c_0(1)=I_2(1)/I_1(1)` and
  `Q=1+3r+6r^2+5r^3 in (2.13602683409404, 2.13602683409405)`, matching the prior-wave value; exact enumeration gives multiplicities `1,3,6,5` (total `15`) on `n_i<=1`.

---

## 6. Reproducible checks and corruption tests

`certify.py` (pure Python 3 standard library, exact `Fraction` intervals, deterministic, no network/file reads) prints and writes `certify.log`: **SUMMARY PASS=21 FAIL=0 TOTAL=21**. Contents: constant and threshold brackets; tight Bessel/tail enclosures; point certificates (A) and (B); all Range I/II/III no-go inequalities and consistency checks (`C1`-`C6`); PSD/spectral witness (`D1`-`D4`); beta=1 trace/multiplicity checks (`E1`-`E2`).

`corruption_tests.py` imports the same certificate functions and verifies clean control acceptance plus rejection of eleven injected faults (corrupted threshold `1/16`, corrupted beta `10`, corrupted `T=2` threshold, false `T=3` passing claim, swapped interval endpoints, Bessel truncation without tail, corrupted beta split point, dropped `A_3` tail, corrupted PSD witness `K=diag(4,1,1)`, corrupted spectral roots, corrupted delta threshold): prints and writes `corruption.log`, **SUMMARY PASS=12 FAIL=0 TOTAL=12**.

---

## 7. Scope, labels and open items

- **`PROVED`:** the exact rational interval certificates for `x_1(19/100)`, `x_2(1/6)`, the global `T>=3` no-go theorem, the PSD/Sylvester sharpness witness, and the Bessel/multiplicity identities. Claims (A)-(B) are actual 4D SU(2) Wilson statements on the fixed `(1,1,1)` slice at fixed coupling and time extent (every character cutoff, full trace-class space).
- **Obstruction (not an actual-Wilson counterexample):** the two-sided class cannot certify any ceiling for `T>=3`; it contains `K=mI` with `X_T=0`, so this is a statement about the certificate class only.
- **`OPEN`:** the actual moving principal tuned-box leaf `E_WILSON`/`(FL_princ)` along weak-coupling tuning, the principal-box `(B_tun)`/`(P)_s` inputs, continuum/mass-gap and Clay claims remain `OPEN`. No toy, finite-slice, or class-level statement is promoted to a moving-box theorem.

**Credits (prior read-only openings).** The prior-wave two-sided fixed-slice ceiling theorem (Theorem 1), exact Bessel intervals and diagonal-slice multiplicities, two-sided compression class results, and the Wall-I consumer contracts (`E_WILSON` single-leaf bundle). Standard external mathematics only (positive Bessel series, Cauchy interlacing, Sylvester principal-minor criterion, elementary calculus); no external files or unlicensed material copied.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
