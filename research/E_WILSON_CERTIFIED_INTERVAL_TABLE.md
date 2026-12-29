# Exact certified computation and finite testbed for the Wilson defect seed

## Summary

We give an independent directed-rational interval certificate for the exact seed statement
`D_N(S) = 16 log Z_N(S) - log Z_N(2S)` with `∃ ell_0, ∃ K, ∀ N >= K : D_N(ell_0) <= 2/137`
(one-sided, all `N`), together with every exact constant in its shortest conditional chain, the Wall-I transfer-map constants, a `beta=1` class-envelope no-go table, and an exact finite quantifier/boundary testbed. All checks use exact integer/Fraction decisions with outward rounding on a `2^{-220}` grid; the deterministic transcript is **88 PASS / 0 FAIL**, with **12/12** corruption mutations rejected. No actual four-dimensional SU(2) Wilson statement is promoted: the seed, mass-gap, continuum and Clay targets remain open.

## Certified exact statement and constants

- **Seed statement.** The seed is `∃ admissible ell_0 in 2 M_B N, ∃ K >= 1, ∀ N >= K : D_N(h;ell_0) <= 2/137` (no absolute value; no subsequence). It is the fixed-box defect seed, not the transfer-trace criterion `X_T <= c`; the proved sufficient bridge is `X_{(2S)^3}(S) <= c = 1/8192 => D(2S) <= Phi_*(c) < 2/137`.
- **Smith deterministic core.** `C_* = 1708/25`, `C_*(2/137) = 3416/3425 < 1`, `1 - 3416/3425 = 9/3425`, and `0.002631195 < log(3425/3416) < 0.002631196`.
- **Exact-envelope optimum at the seed `s_* = 2/137`.** With `Phi(u) = -log(1 - (e^u - 1)^2/2)` and the greedy four-step tuple, `68.0041 < C_exp(2/137) < 68.00419` (central value `68.004180688439417...`), `0.99276176 < q_exp = s_* C_exp < 0.99276177`, `0.007264 < -log(q_exp) < 0.007265 > 363/50000 = 0.00726 > 93/20000`, exact gain factor `242/155`. The unique threshold `s_opt_exp = 0.014692268124327772...` is bracketed at the `10^{-17}` grid with `q(s_lo) < 1 < q(s_hi)`. Thus the conditional gap rate improves to `> 0.00726 / ell_0`.
- **Transfer-map bridge constants.** `Phi_*(x) = 2 sum_{i=0}^3 2^{3-i} log(1 + (e^{3^i x} - 1)^2)`. At `c = 1/8192`: `2.79425235e-5 < Phi_*(c) < 2.79425236e-5 < 2/137`; `Phi_vol(c) = 2.3014909716850e-4 > 8 Phi_*(c)`; `512 c = 1/16 > 2/137`; `Phi_*(271157/1e8) < 2/137 < Phi_*(271158/1e8)`; `Phi_*(13/5000) = 0.013389842534680054... < 2/137`; `delta_10^max = 25/1708 (3416/3425)^1024 = 8.104069242 c > c`; `delta_11^max = 0.547727063 c < c`; `R_* = 2 log(1/(64 x_*))/log(63/32) = 5.170781654175...` to `5.170792542572...`, with exact integer certificates for `R = 26/5` sufficient and `R = 5` failing.
- **Beta=1 class-envelope table and finite testbed.** `r_1 in (0.24019,0.24020)`, `r_2 in (0.03922,0.03923)`, `r_3 in (0.00484,0.00485)`; `delta = e^c - 1 = 1.2207776338377e-4`; `A_1 = 0.2121344670813175...`, `A_2 = 1.713115040596423e-5 < 0.141 delta`, `A_3 = 6.52620805857e-9 < 6e-5 delta` (the `T >= 2` no-go also holds under an alternate per-link multiplicity convention), while the exact low-sector multiplicities `1,3,6,5` give `e^{-6} Q_1 = 0.002815928987761993 > delta` (ratio `23.066682`) and `log(1 + e^{-6} Q_1) = 0.00281197168697459 = 23.035672 c`. Every finite boundary reading is pinned: the all-`N` quantifier is necessary; `D_N <= 2/137` implies `D_inf <= 2/137` but not `< 2/137`; the constant family `log Z = -1/15` satisfies the one-sided seed while failing the two-sided variant and making `q = C_* sup D_N < 0` (so the unguarded `log(1/q)` bridge needs `sup D_N > 0`); positive constant and spectator families fail the seed; the one-cutoff split is `3/274 + 1/274 = 2/137`.
- **Quote-check.** Printed fixed-slice constants `L_lo = 12.643831475`, `U_hi = 6.279606331` give `log(L_lo/U_hi) = 0.69986217343961... > 5733 c`, internally consistent with the quoted ceiling (not an independent re-derivation of the operator estimates).

## Scope

All positive results are exact finite-dimensional arithmetic, exact interval enclosures, exact sequence algebra, or statements about the relaxed two-sided operator class. The class-envelope no-go at `T >= 2` concerns only the envelope method, not actual Wilson `X_T`. No actual four-dimensional SU(2) Wilson defect bound, continuum limit, mass gap, or Clay theorem is proved or refuted. Credits: internal campaign seed derivations and A. T. Smith's preprint (Zenodo 24094979, CC-BY-4.0) for the seed statement and printed constants; pure Python standard library, no external code, no network.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
