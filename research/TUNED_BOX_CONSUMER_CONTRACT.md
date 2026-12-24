# Tuned-box Wilson consumer contract: exact mixed-aspect map, constants, and scope corrections

## Summary

This note gives a machine-checked consumer contract for the finite-volume Wilson tuned-box criterion on the mass-gap route: starting from a single cubic-torus excited-trace bound, it fixes the sharp mixed-aspect map to Smith's defect `D`, records the exact constants and dilations needed for `E`, and states which hypotheses are still missing for actual 4D SU(2) Wilson. It also separates the independent block-averaging route `(H2)`/`BP_loc`, and corrects several stale or misstated constants in prior notes. No proof of the actual Wilson tuned-box trace bound, `E`, `(H2)`, or the mass gap is claimed; those remain open.

**Scope labels:** `PROVED` = finite PSTS algebra or exact rational/interval computation; `PROVED-CONDITIONAL` = proved implication with named open Wilson hypotheses; `OPEN` = actual 4D SU(2) Wilson statement.

## 1. Exact constants

- `c = 1/8192 = 1.220703125e-4`
- `delta = e^c - 1 = 1.220777633837710765035...e-4`
- `a_* = log(1/delta) = 9.010852311502157306091...`
- `2/137 = 0.014598540145985401`
- `C_* = 1708/25`, `q_max = C_*(2/137) = 3416/3425 = 0.997372262774 < 1`
- `log(3425/3416) = 0.00263119578786518...`

## 2. Single-box map `X -> D` (PROVED)

Let `R_s` be a normalized positive self-adjoint torus transfer operator (PSTS; actual Wilson transfer at `beta > 0` is a PSTS), `S >= 3` an integer, and

`X := X_{(2S)^3}(S) = log Tr R_{(2S)^3}^S`.

For the four mixed spatial tori `s_i(2S) = ((4S)^i, (2S)^{3-i})`, define
`b_i(2S) = 2 X_{s_i(2S)}(2S) - X_{s_i(2S)}(4S)` and `D(2S) = sum_{i=0}^3 2^{3-i} b_i(2S)`.

**Theorem (sharp convex mixed-aspect map).**
`D(2S) <= Phi_*(X)`, where
`Phi_*(x) = 2 sum_{i=0}^3 2^{3-i} log(1 + (e^{3^i x} - 1)^2)`.

*Proof sketch.* Convex spatial elongation in each doubled direction gives `X_{s_i(2S)}(S) <= 3^i X`. Positivity and time-squaring give `theta_{s_i(2S)}(2S) <= (e^{3^i X}-1)^2`; dropping the nonnegative `-X(4S)` term yields the bound.

`Phi_*` is strictly increasing with `Phi_*(0)=0`. Its unique root of `Phi_*(x_*)=2/137` satisfies
`271157/10^8 < x_* < 271158/10^8`, numerically `x_* = 2.7115718183142349e-3 = 22.213 c`.
At `X <= c`, `D(2S) <= Phi_*(c) = 2.7942523523224948e-5 < 2/137`, a factor `522.4` below `2/137`.

**Do not conflate the two mixed-aspect functions.**
- The older volume-elongation bound `Phi_vol(x) = 2 sum_{i=0}^3 2^{3-i} log(1 + (e^{2^{3+i}x}-1)^2)` gives `Phi_vol(c) = 2.3014909716850123e-4 < 2/137` and root `x_crit_vol = 9.5442790265896e-4 = 7.819 c`. It is valid but more than `8x` weaker than `Phi_*` at `c`.
- The linear bound `D(2S) <= 512 X` gives `512 c = 1/16 = 0.0625 > 2/137` at the same box, so the quadratic mixed-aspect map is essential for the `2/137` conclusion.

## 3. Smith `E` and the single-cubic equivalence (PROVED-CONDITIONAL)

On the exact-shooting SU(2) sequence with odd block factor `L >= 13`, modulus `M_B`, spacing `a_N = L^{-N}`, and fixed admissible physical side `s in 2 M_B N`, let `S_N = s L^N` and `X_N^cub(s) = X_{(2S_N)^3}(S_N)`.

1. `E <=> (B_*(x_*))`, where `(B_*(x_*))` asserts `exists s in 2 M_B N, K: forall N >= K, X_N^cub(s) <= x_*`. The forward direction uses convex mixed-aspect `Phi_*(x_*) = 2/137`; the reverse direction uses Smith dyadic doubling at `j=10`.
2. At the standard threshold `c = 1/8192`, the existential statement `E <=> (B_*(c))` holds, but the forward dilation is `j=11`, not `j=10`:
   `delta_10^max = (25/1708)(3416/3425)^1024 = 9.892663e-4 = 8.104 c > c`,
   `delta_11^max = (25/1708)(3416/3425)^2048 = 6.686121e-5 = 0.5477 c < c`.
   So `E => (B_*(c))` uses `j=11` (`X <= delta_11^max < c`), while `(B_*(c)) => E` uses `c < x_*` and `Phi_*(c) < 2/137`. No same-box equivalence is claimed.
3. **Along-tuning route.** Assume for the tuned sequence: `exists t0 > 0, N0, forall N >= N0 exists T0 in [3, N t0]` with `X(T0) <= c`. Choose a fixed integer/admissible `t1` with `T1 = N t1` exact and `t1/t0 >= R_* = 5.170790562716...`; then for all large `N`,
   `X(T1) < u^{t1/(2 t0)}/64 <= u^{R_*/2}/64 = x_*`, with `u = 32/63`,
   hence `D(2T1) < Phi_*(x_*) = 2/137`, i.e. `D_N(h; 2t1) < 2/137`.
   Certified surrounding ratios: `t1/t0 = 26/5` works and `t1/t0 = 5` fails; `6` works.
   At the older ratio `t1/t0 = 20`: exact-side `T1 = 20 N t0` gives `X < u^10/64 = 1.786135e-5` and `D < 5.968244e-7`; floor-safe exponent `>= 19/2` gives `X < 2.5073e-5` and `D <= 1.176191e-6`, both far below `2/137`. The linear bound gives `8u^10 = 0.0091450119 < 2/137` (floor-safe `<= 0.0128370247 < 2/137`), verified by the exact squared inequality `64*32^19*137^2 < 4*63^19`.
   Literal `E` at fixed side `l0 = 2t1` needs the exact side `T1 = N t1`; with floors one only gets `D` at moving sides `2 floor(N t1)` with limiting side `2t1`.

## 4. Consequences of `E` (PROVED-CONDITIONAL)

Assume `E` at admissible `l0`: `D_N(h; l0) <= 2/137` for all `N >= K`. With `q_N = C_* D_N(h; l0)`:

- `0 < q_N <= q_max = 3416/3425 < 1`.
- Dyadic doubling: `D_N(h; 2^j l0) <= C_*^{-1} q_N^{2^j} <= (25/1708)(3416/3425)^{2^j}` for every `j >= 0`.
- Uniform gap/thermal bounds on dyadic boxes with quantitative gap scale
  `m_{l0} = l0^{-1} log(1/q) >= l0^{-1} log(3425/3416) = 0.00263119578786518... / l0`.
  Under the quoted Smith chain this yields Hypothesis 10.16 and `ker H = C Omega`, `spec H subset {0} union [m, infinity)`, plus clustering; full continuum existence/Wightman/stress inputs remain open.
- `E` is equivalent to the finite-volume criterion (FVC) package up to dyadic dilation (`j >= 12` for `E => FVC`), and gives zero-flux/twist/flux gap inequalities at the stated scales.

## 5. `(H2)` / block-averaging separation (PROVED separations; actual Wilson link OPEN)

The two mass-gap routes are independent; the slash in a combined consumer map is not an implication to both.

- `X <= c` is a single-box transfer-trace statement on an aspect-`2:1` torus. It does not imply `(H2)`, `(H2)_diag`, `BP_loc`, `(H1)`, the Def.-44 diagonal limit/nontriviality, or AC regularity.
- **Separations in constrained/abstract classes:** a pure-link gauge flat-refinement model satisfies `(H2)` with constants `1` and `BP_loc(n,1)`, yet has `X = 3 log 2 = 2.0794415... >> c`; an i.i.d. time-slice massless scalar has `X = 0` exactly, yet `BP_loc(n,varpi)` fails for every fixed `n >= 2, varpi > 0` on large `L`. Thus `X <= c` does not imply `(H2)/BP_loc`, and `(H2)` does not imply `X <= c` or `E`.
- **Conditional block-averaging consumer chain:** `(H1) + (H2)_diag` gives diagonal `BP(n_k, varpi)` with `varpi = min(1/2, 1/C_A)/Gamma`; `BP_loc` forces covariance decay and continuum gap `m_*^imp = min(1/2, 1/C_A)/(16 e^2 Gamma l)`. Def.-44 existence/nontriviality and uniform regularity are separate inputs, all open for actual Wilson.
- No implication is known in either direction between the finite-box trace route and the block-averaging route for actual 4D Wilson.

## 6. Fixed and sub-principal box guard (quoted PROVED)

For actual Wilson at `beta_W >= 264`, `c0 = beta_W/2`, `eps = 12(log c0 + 5.42)/c0`, `T >= 3`, and `16 T^4 eps <= 3/32`, one has
`q_T <= 186/2821 = 0.065934... < a_*` and `X_T >= log(60/31) = 0.660357... > c`.
Along asymptotic-freedom tuning the excluded window is `T <= Theta((log N/log log N)^{1/4}) = o(Ns)` for every fixed `s > 0`. Fixed or slow boxes cannot supply the tuned-box bound; the principal box lies outside this no-go region and is not decided by it.

## 7. Corrections to prior consumer constants and claims

1. **Dilation at `c = 1/8192`.** A prior minimal-equivalence note stated that `E <=> B_*(x)` for `x in [delta_10^max, x_*]` covers `1/8192` because `delta_10^max < 1/8192 < x_*`. This inequality is reversed: `delta_10^max = 9.892663e-4 = 8.104 c > c`. The statement `E <=> B_*(c)` still holds existentially, but `E => B_*(c)` needs `j=11` (`delta_11^max = 6.686121e-5 < c`); the main equivalence at `x_*` is unaffected.
2. **Floor-side wording.** A prior synthesis called `D(2 floor(N t1)) <= 2/137` the Smith `E` condition at fixed physical side `2t1`. With floors the side moves as `2t1 - O(1/N)`; literal `E` needs exact `T1 = N t1` with an integer/admissible `t1`. At `t1/t0=20` exact, the sharp `Phi_*` bound is `5.9682e-7`, far tighter than the linear `0.009145`.
3. **Stale constants.** Several prior reports cite `Phi(c)=2.30149e-4` and `x_crit=9.544279e-4`; these belong to the older `Phi_vol` bound. Keep `Phi_vol` and `Phi_*` distinct; the sharper consumer constants are `Phi_*(c)=2.79425235e-5` and `x_*=2.7115718183e-3`.
4. **Fixed-box lower bound.** Replace the rounded `X >= 0.659` with the exact `log(60/31) = 0.660357...` and `q_T <= 186/2821`.
5. **Label discipline.** The tuned-box-to-`E` implication is `PROVED-CONDITIONAL` on the open tuned-box trace bound, trajectory/side matching, and admissible exact side, not an unconditional actual-Wilson theorem.
6. **No conflict between local and global truncation bounds.** The volume-uniform local additive bound `2|S| eta_N ||f||_inf` for a fixed plaquette set `S` is compatible with the failure of fixed-`N` global volume-uniformity (`TV -> 1` for product measures as the number of plaquettes grows). A single-plaquette `eta_N` is not a four-dimensional transfer norm.

## 8. Exact checks and open hypotheses

All constants and inequalities above are verified by a pure standard-library deterministic checker (`checks.py`, fixed-point outward-rounded `exp`/`log1p` plus exact rational/integer comparisons; `29 PASS / 0 FAIL` in about 3.5 s). It certifies the `delta` and `a_*` brackets, `Phi_*(c)`, `Phi_vol(c)`, the root brackets for `x_*` and `x_crit_vol`, the linear failure `512c > 2/137`, the along-tuning ratio tests (`26/5` works, `5` fails, `6` works), the exact-side and floor-safe `Phi_*` bounds at ratio `20`, the squared floor inequality, `q_max`, `delta_10^max > c > delta_11^max`, the gap constant `log(3425/3416)`, and `3 log 2 > 2 > c`.

**Missing actual-Wilson hypotheses (all OPEN):** (i) the tuned-box trace bound `(B_*(x_*))` (equivalently `(B_*(c))` or `E`) for actual 4D SU(2) Wilson; (ii) trajectory/side matching between the exact-shooting sequence and the tuned sequence, or a pinned-box datum; (iii) principal spectral convergence `(P)_s` if the continuum criterion is used; (iv) quoted Smith Lemma 10.75 / Prop. 10.76 / Hypothesis 10.16 and the existence/OS chain for continuum gap and Wightman/stress conclusions; (v) for the independent block-averaging route, `(H1)`, `(H2)_diag` / `(H2)-W`, Def.-44 existence/nontriviality, and uniform AC regularity. No one of (i)-(v) follows from another in the present state of knowledge.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
