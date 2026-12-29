# Principal-box uniform trace bound: exact two-sided class supremum, Wilson band-shift tail, loop compression, and the spectral ladder

## Summary

We study the actual 4D SU(2) Wilson transfer operator on moving principal boxes `(2T)^3 x T` and the trace bound `X_T = log Tr R^T <= 1/8192`. A candidate attack using the Wilson-specific multiplication structure `K = prod_p exp(beta cos theta_p)` and loop/parity compression is carried through four independent tests and obstructed at the method level. The actual moving-box bound remains open.

## Exact results

1. **Two-sided class supremum (exact operator algebra).** For every finite spatial torus, among all gauge-invariant operators `mI <= K <= MI` with `m=e^{-beta P}`, `M=e^{beta P}`, the exact maximum of `X_T(K)` is
   `log Z_dag`, `Z_dag = |S| + sum_{i notin S} ((M/m) d_i/d_0)^T`, where `S = {i: d_i/d_0 >= m/M}` and `d_i` are the gauge-invariant eigenvalues of the single-link character operator `D`. It is attained by `K^dag = m d_0 D^{-1}` on `S` and `M` on the complement. The exact minimum is attained by `K_* = mI + (M-m)P_0`. At `beta=1, L=1`, exact rational interval arithmetic gives `|S| = 33`, so the class supremum is at least `log 33`, while the class infimum is `> delta` at `T=1` and `< delta` at `T=2`. Hence class-only arguments cannot decide the trace bound.

2. **Principal-torus Wilson band-shift tail.** Expanding each plaquette weight in SU(2) characters and using `chi_k([U,V])` block shifts shows that the compressed transfer operator satisfies `||T_D - P_N T_D P_N|| <= B_{N,L}^W(beta)` with an explicit positive series. Along moving principal boxes, a certified relative budget requires the character cutoff to grow at least as `(2 c_1 s^3 + o(1)) N^3`, so fixed-cutoff band-shift arguments cannot close the bound.

3. **Loop lower bound on every principal box.** Explicit gauge-invariant straight-winding loop singlets give `X_T(2T,beta) >= log(1 + 12 T^2 r_1(beta)^{2T^2} e^{-48 beta T^4})`. At `T=1` this reproduces a known principal-aspect ceiling violation at `beta=1/25` (ratio `1.4409 delta`). Along any asymptotic-freedom tuning and any fixed slope, this lower bound tends to zero, so the mechanism cannot produce a tuned violation.

4. **Spectral ladder and its sharp non-sufficiency.** A passing box forces the rescaled eigenvalues to obey `liminf_N (-N log r_m) >= (a_* + log m)/s` for every fixed index `m >= 1`. This entire ladder is not sufficient: the explicit abstract positive two-level family with eigenvalues `1, (4 delta/5)^{1/N}, (2 delta/5)^{1/N}` satisfies every ladder inequality with strict margins yet has `X_N(1) > 1/8192` for every `N`. Genuine uniform energy-shell control `(FL_shell)` remains necessary.

## Scope and reproducibility

All exact-arithmetic checks use only the Python 3 standard library and rational interval enclosures. The moving principal-box trace bound for the actual 4D SU(2) Wilson measure is not proved or refuted here; the results are exact operator/class statements, finite-box operator estimates, and method obstructions.

## Credits

Builds on prior internal results on Peter-Weyl band shifts, two-sided range bounds, principal-box loop compression, the shortest shell-bound chain, and the top-rate necessary condition.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
