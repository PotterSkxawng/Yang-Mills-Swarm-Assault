# Kernel-checked rational core and exact certificate for the principal-box trace bound

**Scope:** finite rational/algebraic statements, exact rational interval enclosures, finite principal-box geometry, class-level constraints, and the rational cores of two finite-box actual 4D SU(2) Wilson statements. No moving-box, continuum, thermodynamic-limit, mass-gap or Clay claim is made.

## Summary

We give a standalone `Init`-only Lean 4 kernel file (49 audited theorems, compiled with Lean 4.37.0-rc2, 46 on the standard axioms `propext`, `Classical.choice`, `Quot.sound` and 3 on no axioms, with no `sorry`, `admit`, `native_decide` or added axioms) and an independent deterministic exact-rational certificate (56 checks, all in arbitrary-precision `Fraction` arithmetic, 10 corruption controls). Together they formalize the strongest finite/rational statements surrounding the moving principal-box trace question `exists s>0 exists N0 forall N>=N0: X_N(s) <= 1/8192`, where `X_N(s) = log(Tr R_{N,s}^{T_N})`, `T_N = floor(N s)`, spatial side `L=2T`, and `R_{N,s}` is the normalized actual Wilson transfer operator on gauge-invariant wavefunctions.

## Kernel-checked finite statements

1. **Principal-box geometry.** `L = 2T` gives `P = 3L^3 = 24T^3` spatial plaquettes and `P*T = 24T^4`.
2. **Master identity and log-free criterion.** For a finite positive excited spectrum with leading ratio `r1>0`, `theta_T = r1^T * M_eff`, and for `delta = e^c - 1`, `c = 1/8192`,
   `theta_T <= delta  <->  M_eff <= delta / r1^T`.
   This is the exact rational form of `X_T <= c <-> theta_T <= delta <-> q_T - log M_eff >= log(1/delta)`.
3. **Finite-dimensional diagonal two-sided class.** For `mI <= K <= MI`, the termwise lower bound `(m d_i/(M d0))^T <= (k_i d_i/(k0 d0))^T` for `m <= k_i <= M` and `0 < k0 <= M`, its summed form, and exact attainment at `K_*` (`k0 = M`, `k_i = m`).
4. **Class-extremum rational witnesses at `beta=1, L=1` with corrected `(n+1)^2` link weights.**
   - `c < delta = e^c - 1 < 1/8191 < 1/8000`;
   - `A2 <= 6e-6 < 1/8192` and `A3 <= 3e-9 < 1/8192`, so the two-sided class infimum is below `c` at `T=2,3` (certified values `A2 = 5.7127925e-6`, `A3 = 2.7033211e-9`, both far below `delta = 1.2207776e-4`); any class-only proof of `X_T > c` at `T>=2` is refuted;
   - at `T=2,3`, admissible `K = mI` gives `X_T >= log(1 + Q_T)` with `Q2 = 0.194010... > 1/8000 > delta` and `Q3 = 0.042738... > 1/8000 > delta`; more generally a class-straddle upper witness (`K' = mP_0 + M(I-P_0)`) gives `X_T >= log 3 > c` for every `T>=1`, so class-only `X_T <= c` is refuted at every `T>=1`;
   - `T=1` low-sector rational chain `Q1(24019/100000) > 1136/1000` and `1136/(1000*404) > 1/8000`, with `e^{-6} > 1/404`, giving `e^{-6}Q1 = 23.0667 delta > delta`.
5. **Principal-box method no-go critical inequalities.** For every principal box `T>=2` (`L=2T`), the inherited two-sided-range lower bound is below `c` for every coupling: kernel-checked rational margins `195.84(2/1516)^2/4 = 0.698018 delta < 1/8192` (at `L=4,T=2`), `3^{-114} < 1/8192`, `3^{-667} < 1/8192`, plus `84/68^3/4 = 0.547086 delta < 1/8192` and `2^{-230} < 1/8192` for `T>=3`. This is a no-go for the method, not an actual-Wilson upper bound.
6. **Weak-coupling actual-Wilson principal-box pass rational core.** At super-weak coupling `beta_T = 2^{-T^2}` (off the asymptotic-freedom tuning `beta_N -> infinity`), the rational upper bound
   `24 T^4 / 2^{T^2} + 24 T^3 * 5 / 2^{T^3}`
   is `< 1/8192` for every integer `T >= 10` (natural-number ratio steps `(T+1)^4 <= T^4 2^{2T+1}` and `(T+1)^3 <= T^3 2^{3T^2+3T+1}`, exact `T=10` base `<= 1/20000 + 1/20000`, bound `1.893266e-25`). The excluded analytic input is the exact series bound `C_0 = sum_{m>=0}(m+2)^2 1024^{-m} = 4.0088043446 < 5` and Bessel envelopes, both certified in the rational harness.
7. **Fixed principal-aspect `T=1` ceiling-violation witness.** `12(999/100000)^2(1/7) > 1/8000`, with certified `r1(1/25) > 999/100000` and `e^{-48/25} > 1/7`, giving `12 r1(1/25)^2 e^{-48/25} = 1.440925 delta > delta` (an actual-Wilson fixed box `L=2,T=1` at `beta=1/25`, outside the moving sequence).

## Exact certificate and controls

The rational harness independently recomputes: the bracket `delta in (1.2207776338377107e-4, 1.2207776338377108e-4)`; positive-series Bessel enclosures with exact geometric tails yielding `S_1 = 2.4048819255...`, `S_2 = 1.2450006941...`, `S_3 = 1.0559749992...`; exact Taylor enclosures for `e^{-6}, e^{-12}, e^{-18}, e^{-48/25}, e^{1/8}`; `r_1(1) in (0.24019, 0.24020)`; the class and principal no-go margins; the exact rational `C_0 = 4.0088043446`; the `T=10..79` monotone weak-coupling bounds; and the `T=1` witness. Ten corruption controls reject inflated bounds, shrunken `delta`, corrupted thresholds, a wrong `r` surrogate, a doubled no-go bound, injected `sorry`, a synthetic `sorryAx`, a wrong pin hash, and the retracted `(2n+1)^2` weight table (which gives `S_2 = 1.558870650`, outside the certified interval). Static and axiom audits confirm `import Init` only, no forbidden tokens, 49 declarations, and 49 audited axiom lines (46 standard, 3 none).

## What remains open

The moving principal-box bound along `beta_N -> infinity` (the actual asymptotic-freedom tuning at growing time and volume) is not proved or refuted by this finite core; the missing input is a Wilson-specific uniform-in-`N` estimate beyond the two-sided-range class. Continuum existence, UV/OS, uniqueness, mass gap and Clay remain open. The fixed-slice ceiling `X(1) > 0.699862173` is fixed-slice only and is not a uniform-in-`N` bound.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
