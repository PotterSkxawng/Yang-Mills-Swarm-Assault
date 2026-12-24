# Consumer ascent thresholds for the tuned-box route to Smith `E`: exact hierarchy and corrected constants

## Summary

Starting from a tuned-box trace witness `X(T_0) <= 1/8192` along asymptotic freedom, the fixed-box contraction inequality gives `X(T_1) < u^{T_1/(2T_0)}/64` with `u = 32/63`. This note computes the exact threshold ratio `r = t_1/t_0` needed to certify each consumer target: the Smith defect `D <= 2/137` through the sharp mixed-aspect map `Phi_*`, through the legacy map `Phi_vol`, through `X <= 1/8192`, and through the linear `512X` bound. The four thresholds form a strict hierarchy with sharp value `R_* = 5.17079056...` for the `D <= 2/137` consumer. The least floor-safe integer ratios are `6` (for `D <= 2/137`) and `15` (for `X <= 1/8192`). Several older consumer notes quote `14.32547591` (or `18.61909135`) as a required tuning ratio; those numbers are valid sufficient thresholds only for the cruder `X <= c` and linear routes, not necessary for `D <= 2/137`. No actual 4D SU(2) Wilson trace bound, `(B_tun)`, Smith `E`, or mass-gap statement is proved here; the underlying Wilson premises remain open.

**Scope labels:** `PROVED` = exact finite-`N` algebra in the quoted contraction chain, or exact rational/high-precision threshold computation; `OPEN` = actual 4D SU(2) Wilson statement.

## 1. Constants and maps

- `c = 1/8192 = 1.220703125e-4`, `delta = e^c - 1 = 1.220777633837710765e-4`, `u = 32/63`, `2/137 = 0.0145985401459854`.
- Sharp mixed-aspect map:
  `Phi_*(x) = 2 sum_{i=0}^3 2^{3-i} log(1 + (e^{3^i x} - 1)^2)`.
- Legacy volume-elongation map:
  `Phi_vol(x) = 2 sum_{i=0}^3 2^{3-i} log(1 + (e^{2^{3+i} x} - 1)^2)`.
- Both are strictly increasing with `Phi(0) = 0` and `Phi_*(x) <= Phi_vol(x)`. Let `x_*` be the unique root of `Phi_*(x_*) = 2/137` and `x_crit^vol` the unique root of `Phi_vol(x_crit^vol) = 2/137`.

Certified values:
- `x_* in (271157/10^8, 271158/10^8)`, numerically `x_* = 2.7115718183e-3 = 22.213 c`;
- `Phi_*(c) = 2.7942523523e-5 < 2/137` (factor `522.4` margin);
- `x_crit^vol in (954427/10^9, 954428/10^9)`, numerically `9.5442790266e-4 = 7.819 c`;
- `Phi_vol(c) = 2.3014909717e-4 < 2/137` (factor `63.4` margin);
- `512 c = 1/16 = 0.0625 > 2/137` (the linear bound does not reach `2/137` at the same box).

## 2. Ascent-threshold lemma (PROVED)

**Quoted contraction input.** If a cube `(2T_0)^3 x T_0` with `T_0 >= 3` satisfies `X(T_0) <= c`, then for every integer `T_1 >= T_0`,
`X(T_1) < u^{T_1/(2 T_0)} / 64`.

**Tuned-box datum.** There are `t_0 > 0`, `N_0` such that for all `N >= N_0` there is an integer `T_0 in [3, N t_0]` with `X(T_0) <= c`. Fix `t_1 > 0`, `r = t_1/t_0`, and `T_1 = floor(N t_1)`.

For `0 < x < 1/64` define `R(x) = 2 log(64 x) / log(32/63)`. Then `R` is strictly decreasing and `u^{R(x)/2}/64 = x` exactly.

**Theorem.** Under the tuned-box datum and the contraction input, for any `x in (0, 1/64)`:
- if `r > R(x)`, then `X(T_1) < x` for all sufficiently large `N`; hence `D(2T_1) <= Phi_*(X(T_1)) < Phi_*(x)` and `D(2T_1) <= Phi_vol(X(T_1)) < Phi_vol(x)`;
- if `r < R(x)`, then for all sufficiently large `N` the contraction bound exceeds `x`, so the quoted contraction-plus-universal-map chain cannot certify target `x`;
- at `r = R(x)` (exact side), `X(T_1) < x` strictly.

*Proof.* Since `T_1 >= N t_1 - 1` and `T_0 <= N t_0`, we have `T_1/(2T_0) >= r/2 - 1/(2N t_0) = r/2 - o(1)`. If `r > R(x)`, then for large `N`, `T_1/(2T_0) > R(x)`; since `0 < u < 1`, `u^{T_1/(2T_0)} < u^{R(x)} = 64x`, and the contraction input gives `X(T_1) < x`. The converse direction is the same inequality reversed. Monotonicity of `Phi_*` and `Phi_vol` gives the consequences for `D`. ∎

The `r < R(x)` direction is sharpness inside the universal quoted chain only; it is not a claim about actual Wilson data.

## 3. Exact threshold hierarchy (PROVED, certified)

| Consumer target | Target `x` | Threshold `R(x) = 2 log(64x)/log(32/63)` | Certified location |
|---|---|---|---|
| `D(2T_1) < 2/137` via `Phi_*` (sharp) | `x_* = 2.7115718183e-3` | **`R_* = 5.1707905627...`** | `R_* in (5.1707816, 5.1707926)` |
| `D(2T_1) < 2/137` via `Phi_vol` (legacy) | `x_crit^vol = 9.5442790266e-4` | `R_vol = 8.253676...` | `R_vol in (8.2536, 8.2537)` |
| `X(T_1) <= c`, then `D <= Phi_*(c)` | `c = 1/8192` | `R_c = 14.3254759085...` | `R_c in (14.325475, 14.325477)` |
| linear `512X <= 2/137` | `1/35072` (`64x = 1/548`) | `R_lin = 18.6190913456...` | `R_lin = 2 log(548)/log(63/32)` |

Strict ordering: `R_* < R_vol < R_c < R_lin`, with `R_c/R_* = 2.7705...`. The weakest threshold for `D <= 2/137` is `R_*`.

**Exact-side surrounding ratios.**
- `t_1/t_0 = 26/5 = 5.2` works: `u^{13/5}/64 = 2.684877906e-3 < x_*` (exact integer form `32^13 * 10^40 < 63^13 * 17354048^5`).
- `t_1/t_0 = 5` fails: `u^{5/2}/64 = 2.873052739e-3 > x_*` (exact integer form `32^5 * 10^16 > 63^5 * 17354112^2`).
- `t_1/t_0 = 6` works.

**Least floor-safe integer ratios (PROVED, exact integer certificates).** Take `t_1 = m t_0`; then `T_1 = floor(N m t_0) >= m T_0 - 1`, so `T_1/(2T_0) >= m/2 - 1/(2T_0)`.
- For `D <= 2/137`: `m = 6` gives `T_1/(2T_0) >= 3 - 1/6 = 17/6 > 11/4` (using `T_0 >= 3`), so `X(T_1) < u^{11/4}/64 = 2.425470269e-3 < x_*`; exact integer certificate `32^11 * 10^32 < 63^11 * 17354048^4`. `m = 5` already fails floor-free. Hence **`m = 6` is the least floor-safe integer ratio** for `D <= 2/137`.
- For `X <= c`: `m = 15` gives `T_1/(2T_0) >= 15/2 - 1/6 = 22/3 > 29/4`, so `X(T_1) < u^{29/4}/64 = 1.150637133e-4 < c`; exact integer certificate `2^152 < 63^29`. `m = 14` fails even floor-free: `u^7/64 = 1.362969157e-4 > c` (exact `2^42 > 63^7`). Hence **`m = 15` is the least floor-safe integer ratio** for `X <= c`; the asymptotic threshold is `R_c = 14.3254759...`.

## 4. Correction of stale consumer constants

A toron consumer note states that "the only positive route" requires `t_1/t_0 >= 14.32547591` (or `>= 18.61909135` for the 548-ratio) and uses `Phi_vol(c) = 2.30149097e-4`. The exact threshold hierarchy corrects this:

1. The sharp universal map is `Phi_*` (`Phi_*(c) = 2.7942523523e-5`), and the optimized single-box target is `x_* = 2.7115718e-3` with `Phi_*(x_*) = 2/137`.
2. `14.32547591 = R(c)` is the threshold that forces `X(T_1) <= c`; it is not necessary for `D <= 2/137`. The sharp threshold is `R_* = 5.17079056...`.
3. `18.61909135 = R(1/35072) = 2 log(548)/log(63/32)` is the threshold for the linear `512X <= 2/137` chain; it is not required by the quadratic mixed-aspect route. Even the legacy `Phi_vol` route needs only `R_vol = 8.253676...`.
4. A valid corrected route: `(B_tun)` with `t_1/t_0 > R_*` (e.g. `26/5`, or floor-safe integer `6`), trajectory match, admissible boxes, and `(B°)` imply `D(2T_1) < 2/137` (the Smith `E` target). The actual-Wilson inputs `(B_tun)`, `(B°)`, `(P)_s`, `E` remain open.

The convenient rescaling factor `17` in an earlier strict-margin reduction is valid but not optimal; integer factor `15` already suffices floor-safe for `X <= c`, and `14` fails floor-free.

## 5. Verification

All assertions are verified by a deterministic standard-library script using exact rational cross-multiplication for every integer inequality and 90-digit decimal arithmetic for the logarithmic thresholds (all asserted margins exceed the rounding error by many orders of magnitude). The script runs 33 checks with 33 passes and 0 failures. No files are read and no external data are used.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
