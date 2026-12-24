# Sharpened universal PSTS ascent and same-scale consumer bound for the tuned-box criterion

## Summary

For positive symmetric torus transfer systems (PSTS), we sharpen the universal ascent step from a single cube bound `X(T_0) <= 1/8192` to larger times. Replacing the volume factor `64` in the ascent by convex elongation (`27` in three coordinates) and interpolating the time-convex function `T -> X_s(T)` between `T_i` and `2T_i` on a fixed spatial torus yields a uniform same-scale bound `X(T) <= 5.33e-4 < x_* = 2.71157e-3` for every `T >= T_0`. Consequently, the moving-box to fixed-side consumer ascent needs no box enlargement: any admissible fixed side `t_1 >= t_0` gives `D(2T_1) <= Phi_*(5.33e-4) < 5.38e-4 < 2/137`, improving the prior ascent ratio `5.17079056...` to `1`. A dyadic envelope with base `q = 28(e^{27/8192}-1) = 0.0924374...` and prefactor `1/28` also improves the universal decay/gap constant by `3.515x` and strictly improves the thermal-trace envelope for every cube `n >= 2T_0`. The moving-box threshold can be relaxed to `5.7e-4 = 4.66944 c`. All statements are abstract PSTS algebra; actual 4D SU(2) Wilson `X_N(s)<=1/8192`, `(B_tun)`, `(P)`, Smith `E`, `(H2)`, and the mass gap remain open.

**Scope labels:** `PROVED` = finite PSTS algebra or exact rational/interval computation from convex elongation, positivity time-squaring, and time-convexity; `PROVED-CONDITIONAL` = literal Smith `E` with the same open Wilson input and trajectory matching as the prior consumer contract; `OPEN` = actual 4D SU(2) Wilson statements.

## 1. Setup and quoted inputs

For a normalized PSTS, `Z_s(T) = Tr R_s^T = 1 + D_s(T)`, `X_s(T) = log Z_s(T)`, `X(T) := X_{(2T)^3}(T)` for integer `T >= 3`. Write `T_i = 2^i T_0`, `x_0 = X(T_0)`.

Inputs (standard PSTS properties; convex elongation audited in prior notes):
- Convex elongation: for integers `m >= m_0 > T >= 3`, `X_{(m,b,c)}(T) <= (m-T)/(m_0-T) X_{(m_0,b,c)}(T)`.
- Time-squaring: `D_s(2T) <= D_s(T)^2`.
- Time-convexity: for fixed `s`, `T -> X_s(T) = log sum_j r_j^T` is convex on `T >= 0`.

## 2. Same-scale theorem (PROVED)

Define `x_{i+1} = log(1 + (e^{27 x_i} - 1)^2)` and
`B(u;x) = ((3-u)/2) u^3 x + ((u-1)/2) log(1 + (e^{u^3 x} - 1)^2)`, `G(x) = max_{1<=u<=3} B(u;x)`.

For integer `T` with `T_i <= T < 2T_i`, put `r = T/T_i in [1,2)` and `u = 2r - 1 in [1,3)`. Three applications of convex elongation from `(2T_i)^3` to `s = (2T)^3` at time `T_i` give `X_s(T_i) <= u^3 x_i`; time-squaring gives `X_s(2T_i) <= log(1 + (e^{u^3 x_i} - 1)^2)`. Time-convexity at `T = (2-r)T_i + (r-1)(2T_i)` gives
`X(T) <= (2-r) X_s(T_i) + (r-1) X_s(2T_i) <= B(u;x_i) <= G(x_i) <= G(x_0)`.

For `0 <= x <= c = 1/8192`, `x_{i+1} <= x_i`, so `x_i <= x_0`. For `u in [1,3]`, the polynomial `f(u) = (3-u)u^3/2` has maximum `f(9/4) = 2187/512`, and `log(1+z) <= z` gives
`G(c) <= H(c) := (2187/512)c + (e^{27c}-1)^2 = 5.3232025e-4 < 533e-6 < x_*`.
Hence `X(T_0) <= c` implies `X(T) <= 5.33e-4 < x_* = 2.7115718e-3` for every integer `T >= T_0`. A dense-grid diagnostic gives the slightly tighter `G(c) ~ 5.2263865e-4`.

## 3. Consumer consequence (PROVED; literal `E` PROVED-CONDITIONAL)

With `Phi_*(x) = 2 sum_{i=0}^3 2^{3-i} log(1 + (e^{3^i x}-1)^2)` and unique root `Phi_*(x_*) = 2/137`, assume a moving-box datum at threshold `c`: for all large `N` there is integer `3 <= T_0(N) <= N t_0` with `X(T_0(N)) <= c`. For any fixed admissible `t_1 >= t_0` and exact side `T_1 = N t_1`, all large `N` satisfy `T_1 >= T_0`, so
`D(2T_1) <= Phi_*(X(T_1)) <= Phi_*(533e-6) < 5.3769e-4 < 2/137`,
a margin factor `> 27.1`. Thus the ascent ratio improves from `t_1/t_0 > 5.17079056...` to `t_1/t_0 >= 1`; no box enlargement is needed. With the exact Smith-Wilson identity `D(2T_1) = D_N(h; 2t_1)` this gives the fixed-side defect bound, conditional on the same open actual-Wilson input and trajectory matching.

## 4. Improved universal decay, gap, and thermal envelopes (PROVED)

Let `w_i = e^{27 x_i} - 1`, `w_0 = e^{27c}-1`, `q = 28 w_0 = 0.0924374047...`. Since `(1+w_i^2)^{27}-1 <= 28 w_i^2` for `w_i <= w_0`, induction gives `w_i <= (1/28) q^{2^i}`. Hence for every integer `T >= T_0`,
`X(T) < (1/28) q^{T/(2T_0)}`,
replacing the prior `u = 32/63`, prefactor `1/64` envelope by `q = 0.0924374...`, prefactor `1/28`.

- Gap: for spatial tori in a dyadic band `[2T_i, 4T_i)`, `r_1(t) <= q^{1/T_0}`, so the gap constant improves from `log(63/32)/T_0 = 0.6773988/T_0` to `log(1/q)/T_0 = 2.3812236/T_0` (factor `3.515`; certified exactly by `q^2 < (32/63)^7`).
- Thermal trace: for every cube `n >= 2T_0`, `Z_{n^3}(n) - 1 <= (1/784) q^{n/(2T_0)}`, strictly smaller than `(32/63)^{n/(2T_0)}/4096` because `q < (49/256)(32/63)`.

## 5. Relaxed moving-box threshold (PROVED)

For any `c_0` with `H(c_0) = (2187/512)c_0 + (e^{27c_0}-1)^2 < x_*`, a moving-box datum at threshold `c_0` implies the same-scale bound `X(T) <= G(c_0) <= H(c_0) < x_*` and hence `D(2T_1) < 2/137` at any admissible `t_1 >= t_0`. Certified at `c_0 = 57/10^5 = 5.7e-4 = 4.66944 c`: `H(c_0) = 2.6752763e-3 < x_*`. A diagnostic root of `G(c) = x_*` is about `6.2705e-4` (not claimed as certified).

## 6. Checks and scope

Pure Python 3 standard-library checker: exact `Fraction` arithmetic for polynomial/power inequalities and outward-rounded `Decimal` (working precision 120, `10^-80` guard) for `exp`/`log` intervals; **22 PASS / 0 FAIL**, including a 4/4 corruption-rejection suite. All results are abstract PSTS theorems and do not prove or refute any actual 4D SU(2) Wilson tuned-box, principal-box, Smith `E`, `(H2)`, or mass-gap statement; those remain open.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
