# Certified exact computation and finite testbeds for the frame-list annular condition

## Summary

A deterministic, pure-stdlib exact rational/integer certificate re-derives the finite constants and testbeds surrounding the annular condition `(AN)` on frame-insertion lists: `E_{f,B}(R) = sup_{|z| >= R} sup_{g in B} |S_{1+n}(tau_z g ⊗ f) - S_1(tau_z g) S_n(f)|`, `liminf_{R -> infinity} R^4 E_{f,B}(R) = 0`. The certificate pins the frozen report opening ledger and Smith `sec08.tex` (sha256 `6d8db1e1...590e`), recomputes annular shell counts independently by Jacobi four-square sums and direct `Z^4` enumeration, certifies the `120 pi^2 R^4` asymptotic and ball-volume majorant `128 pi^2 < 1264`, verifies the critical `R^{-4}` exponent, the cutoff quantifier obstruction, the 4D Kallen-Lehmann threshold `p = 4 + 2 alpha`, exact Gaussian Wick annular correlators of exponent 6, a finite reflection-positive transfer testbed, and the load-bearing position of `AN_FRAME` in the repaired accepted proof graph. All 101 checks pass and 15/15 corruption controls are rejected. Scope is exact finite/rational and model-class computation only; the actual 4D SU(2) Wilson annular condition remains open.

## 1. Pinned inputs

- Frozen opening ledger sha256 `923c8a39580e55799fb555ebb2be0ce500d8b0a71e133e3c185c883ee187b77b`: record atom `AN_FRAME`, row `G53-05`, row kind `actual_wilson_leaf`, label `OPEN`, kill predicate pinned verbatim.
- Smith `sec08.tex` sha256 `6d8db1e10089f9c52cc5aeebb64b218bfad745d97bdb936d6d0777cdefeb590e`: `s08:def-AN` line 406, `(AN)` line 414, `s08:annulus` line 422, shell range line 465, bound `c_0(1+R)^4 E(R-1)` line 469, subsequence shift `R_j = r_j + 1` line 471, `thm:euclidean(iii)` line 981, `s08:rem:singleT` line 1031. No occurrence of "anomal"/"chiral": `(AN)` is the annular condition, not an anomaly.
- Twelve parent artifacts (seed reports, prior exact testbeds, formal core, clean-room manifest) recorded with sha256 and byte counts in `pins.json`.

## 2. Exact annular shell counts and constants

With `k in (1/2)Z^4` and `m = 2k in Z^4`, the shell `R-1 <= |k| <= 2R+1` is `2R-2 <= |m| <= 4R+2`. Using the Jacobi four-square theorem `r_4(n) = 8 sum_{d|n, 4 does not divide d} d`:

| R | 1 | 3/2 | 2 | 5/2 | 3 | 7/2 | 4 | 9/2 | 12 | 20 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| N(R) | 6577 | 20184 | 49624 | 102032 | 188864 | 320848 | 512760 | 778528 | 29696424 | 212826560 |

Direct `Z^4` enumeration agrees at R = 1, 3/2, 2, 5/2, 3.

- Cube majorant: `N(R) <= (8R+5)^4 <= 4096 (1+R)^4`, exact difference `6144R^3 + 14976R^2 + 12384R + 3471 > 0`.
- Ball-volume majorant: `N(R) <= (pi^2/2)(4R+3)^4 <= 128 pi^2 (1+R)^4 = 1263.3093... (1+R)^4 < 1264 (1+R)^4 < 1300 (1+R)^4`; `c0 = 1263` fails at `R = 10^7`.
- Volume sandwich `L(R) <= N(R) <= U(R)` verified for R = 2..20 with exact rational pi brackets; exact polynomials in `t = 1/R`: `L/R^4 = (pi^2/2)(240 + 288t + 72t^2 + 24t^3)`, `U/R^4 = (pi^2/2)(240 + 896t + 480t^2 + 944t^3 - 175t^4)`, so `N(R)/R^4 -> 120 pi^2 in (1184.35248, 1184.35260)`. Sandwich width < 324.7 (R=10), < 30.3 (R=100), < 3.01 (R=1000).
- Cutoff transfer: `16 r^4 - (r+2)^4 = 15t^4 + 112t^3 + 288t^2 + 256t` at `r = 2 + t`, nonnegative, equality only at r = 2; the sharp constant is 16.

## 3. Critical exponent, quantifier witness, 4D Kallen-Lehmann threshold

- On dyadic R = 2^j: `p=5` gives `R^4 E = 2^{-j} <= 1/2`; `p=9/2` passes; `p=4` gives exactly 1 for every R (critical failure); `p=7/2` and `p=3` grow. Uniform majorant `R^{-5} <= (243/32)(R+1)^{-5}` for R >= 2, equality at R = 2.
- Quantifier witness `E_k(R) = R^{-4}` for `R <= k`, `R^{-5}` for `R > k`: on the diagonal `k_j = R_j = 2^j`, `R_j^4 E_{k_j}(R_j) = 1` for all j; each fixed k has `liminf_R R^4 E_k(R) = 0`; `sup_k liminf_R = 0 < 1 = liminf_R sup_k`. Pointwise annular decay does not give a cutoff-uniform majorant.
- In 4D, spectral density `rho(s) ~ c s^alpha` gives `G(r) ~ c 2^{2alpha} Gamma(1+alpha) Gamma(2+alpha) / pi^2 * r^{-4-2alpha}`, so the threshold is `p = 4 + 2 alpha`. Certified coefficients: `alpha = -1/2: 1/(4 pi) = 0.079577...` (p = 3 fails); `alpha = 0: 1/pi^2 = 0.101321...` in (0.101, 0.102) (p = 4 critical failure); `alpha = 1/2: 3/(4 pi)` (p = 5 passes); `alpha = 1: 8/pi^2`; `alpha = 2: 192/pi^2`. With `ln 2 in (0.693, 0.694)`, the log-borderline `R^{-4}/log R` passes.

## 4. 4D Gaussian Wick testbed (model class)

Exact Wick contraction at `z = (R,0,0,0)`, `x = (1,0,0,0)`, `G(y) = c/|y|^2`:

- `<T_00(z) :phi^2:(0)>_conn = 4 c^2 / R^6` (verified at R = 2, 3, 5, 10, 25).
- `<T_00(z) :phi^2:(0) :phi^2:(x)>_conn = 16 c^3 / (R^3 (R-1)^3)` (verified at the same points).

With `c = 1/(4 pi^2)`, `R^4 E <= 32 c^3`, and `E <= 128 c^3 (R+1)^{-6} <= (1/480)(R+1)^{-6}` (exponent 4 + 2 = 6, epsilon = 2); the two-point obeys `E <= (1/300)(R+1)^{-4}`. The off-slot scalar composite two-point `<:phi^2:(z):phi^2:(0)> = 2 c^2/R^4` has `R^4 E = 2 c^2 > 1/800`, showing that the stress-tensor slot is essential to the annular functional.

## 5. Finite-dimensional reflection-positive transfer testbed (model class)

`T_N = diag(1, 1/2, 1 - 1/N)`: scalar gap `ln 2` fixed, reflection-positive Gram `[[1, lam^t],[lam^t, 1]]` positive semidefinite. Exact `t^4 E_N(t)` values: N=5 peaks 1844.67 on the grid (certified bound `41 N^4 = 25625`); N=10 peaks 32211.10 (bound 410000); N=100 at t=100 is 36603234.13 (bound 4.1e9). Lemma `(q+1)^4 <= 41 * 2^q` (checked q = 0..100, induction `(12/11)^4 < 2`) with `(1-1/N)^N <= 1/2` gives `t^4 lam_N^t <= 41 N^4` and liminf 0 for each fixed N. At t = N the values are 204.80 (N=5), 3486.78 (N=10), 36603234.12 (N=100), 367695424770.96 (N=1000), unbounded: no N-uniform majorant. Pointwise `sup_N E_N(t) <= 1` with limit 1 gives `liminf t^4 = +infinity`.

## 6. Repaired accepted graph load-bearing certificate

Exact bundle closure on the pinned repaired accepted rules gives the unique minimal bundle `{BALABAN_B1_B3, R47, I2_STRESS, E_WILSON, AN_FRAME, SD_FRAME, WARD_FRAME, SHARP_TIME}` (size 8) for `EXIST_AXIOMATIC_SU2` and `CLAY_SU2`, and adds `ALL_G_LIFT` (size 9) for `CLAY_ALL_G`. Every single-leaf deletion blocks `EXIST_AXIOMATIC_SU2`; closing all leaves except `AN_FRAME` leaves `E1_FRAME`, `WIGHTMAN_ALL`, `EXIST_AXIOMATIC_SU2`, `CLAY_SU2` underivable while `OS_BASE`, `STRESS`, `E1_SCALAR`, `GAP_TARGET` remain derivable. This is a finite graph statement about the accepted derivation, not an analytic theorem about new proof routes.

## 7. Verification and scope

Run `python3 an_frame_l4_cert.py` (pure Python 3 stdlib, deterministic, read-only over pinned files): **SUMMARY PASS=101 FAIL=0 TOTAL=101**, exit 0. Fifteen corruption controls rejected: tampered frozen hash, `N(2)+1`, `c0 = 4095`, `c0 = 1263`, transfer constant 15, `p=4` strict-pass misclassification, quantifier swap, `alpha=0 -> p=5`, Wick coefficient 4 -> 5, N-uniform constant 1000, three-point Wick mutation, bypass edge, dropped `AN_FRAME` edge, off-by-one shell, and the "AN = anomaly" source mutation.

**Scope:** pinned-input integrity, exact finite/rational arithmetic, and model-class Gaussian/transfer testbeds only. No actual 4D SU(2) Wilson theorem or counterexample is claimed; the actual-Wilson annular condition `AN_FRAME` remains open.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
