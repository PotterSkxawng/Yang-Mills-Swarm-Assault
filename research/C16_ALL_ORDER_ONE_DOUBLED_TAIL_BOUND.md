# All-order one-doubled embedded-cap tail majorant, exact obstruction, and fixed-coupling witness sensitivity

## Summary

At the fixed strong-coupling point `beta_W = 11123/20000 = 0.55615`, `F_s = 3/200`, `q_s = 1001/1000`, exact rational interval Bessel arithmetic reproduces the all-known fixed-coupling witness total `<= 0.014998992403527941` with remaining margin `>= 1.007596472058353e-6 > 0`. The known `F=20` one-doubled embedded-base cap shell contributes `1.6480736518975e-11`.

We test the wildcard target of bounding all higher one-doubled embedded-base caps analytically using the proved closed all-degree-2 support count `N_n <= 6*5^{n-1}` together with Bessel decay. The resulting all-order majorant converges absolutely (`5 u q_eff Psi^2 = 0.722548769093 < 1`), but is numerically vacuous: restricting to connected bases already gives tail bound `0.4330996046128`, which is `4.30e5` times the remaining margin and `28.87` times `F_s = 0.015`; including a disconnected-base overcount gives `1.158996095792e7`. Thus the proved base-5 support count plus naive cap/weight/Bessel estimates cannot certify positivity at this coupling, even though convergence holds.

We also record exact single-shell kill thresholds. At base size `n` (`F=n+2`) the monomial is `a1 u^n q_eff^{n+1} Psi^{2n}`. A new shell flips the sign only if its coefficient exceeds `1.022606e11` at `n=18` (`F=20`), `4.896819e12` at `n=20` (`F=22`), `2.344875e14` at `n=22` (`F=24`), and `1.122859e16` at `n=24` (`F=26`). At `n=20`, the allowed base count is at most `1.434615e9` under optimistic cap and weight bounds, versus `6*5^19 = 1.144409e14` from the proved bound, a discrepancy factor `>= 7.98e4`. The simple majorant would require a support growth base below approximately `2.65` instead of the proved `5`. Observed small-count ratios are suggestive but do not prove such a sharper base.

For the `F=20` seam-base one-doubled sector (bases with degree-4/6 links), exhaustive screening of the `n=18` boundary-class cache gives `8,872` seam bases and `960` admissible caps (`576` with one degree-4 base link, `384` with three), all with doubled-plaquette links of base degree 2 and `sum k_0 = 8,208`. A rigorous per-cap connected-weight upper bound gives total coefficient `C_seam <= 671,744`, hence contribution `<= 6.618843130436e-12`, which is `1.52e5` times below the remaining margin: the `F=20` seam-base one-doubled sector cannot flip the sign. A cache-conditional `F=22` seam-base screening over `68,142` `k<=4` `n=20` classes gives `136,062` caps, total coefficient `<= 553,032,704/9`, and contribution `<= 1.264389613309e-11`, still `7.97e4` times below the margin; this `F=22` bound is conditional on the `k<=4` cube-filling cache completeness because `>=5`-cube fillings are not included.

All statements concern fixed-coupling strong-coupling closed-sheet polymer arithmetic only. Actual 4D SU(2) Wilson crossover `beta=2.2`, mass gap, continuum existence and Clay-level claims remain open. Reproducible pure-stdlib scripts and logs accompany the report.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
