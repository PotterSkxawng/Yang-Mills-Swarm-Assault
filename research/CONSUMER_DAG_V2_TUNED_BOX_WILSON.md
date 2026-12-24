# Consumer DAG v2 for tuned-box Wilson transfer bounds

## Summary

This report maps the accepted results of the tuned-box Wilson campaign onto the Wall-I (transfer/trace to Smith E), Wall-II (block-averaging to continuum gap), and constructive-existence consumer chains. It supplies an acyclic, machine-readable consumer graph (64 nodes, 62 implication edges, 21 registered open hypotheses) together with exact verified constants, explicit missing Wilson hypotheses, errata, and forbidden non-implication guards.

## Main results

1. **Canonical static consumer map.** For any normalized positive self-adjoint torus transfer operator (PSTS), a pinned-box bound `X <= c = 1/8192` implies
   `D(2S) <= Phi_*(c) = 2 sum_{i=0}^3 2^{3-i} log(1 + (e^{3^i c}-1)^2) = 2.7942523523224948e-5 < 2/137`,
   a margin of 522.4 over the threshold. The older volume-elongation bound `Phi_vol(c) = 2.3014909716850123e-4` is valid but more than 8 times weaker; the linear bound `D <= 512 X` gives `1/16 > 2/137` and does not reach the threshold at `c`.
2. **Optimal ascent from tuning to Smith E.** Along tuning, the optimal certified ratio is `R_* = 5.170790562716...`: `t1/t0 = 26/5` proves `X(t1) < (32/63)^{13/5}/64 < x_* = 2.7115718183e-3` and hence `D < 2/137` on the exact side `T1 = N t1`, while `t1/t0 = 5` fails. The legacy floor-safe ratio `t1 = 20 t0` gives exponent at least `19/2` and `8(32/63)^{19/2} < 2/137` (ratio 0.87896), but with floors it yields a moving-side bound, not literal Smith E.
3. **Accepted-result hooks.** The graph incorporates: the floor-free strict-margin equivalence with `rho0 = 0.432881354...` and `L0 = 0.567186745...`; the sectorwise PSD-index trace certificate `T_cert(3/2)=16=T_min`, `T_cert(2)=27`, bottleneck `mu_flux=1.633337788 > mu*=0.507840`, and the nmax=5 pass criterion `0.677061`; the entropic dual obstruction requiring a uniform Poincare gap plus an integrable relative-spectrum entropy tail; the sharp fixed-box threshold `T^4 eps < V_T = (3/16)d_T/(d_T+6/T^2)` with `d_T=1-e^{-a_*/T}` and AF window constant `11/(3 pi^2) = 0.371511`; the Wilson-specific strict non-attainment, centre ceiling ratio `0.491714`, and positivity-shift factor `0.997585`; and the exact block-class supremum `sup_{0<=K<=e^{3 beta}I} X_T = log dim H_N` (`log 15=2.708050201102`, `log 1359=7.214504414151`, `log 280735=12.545166442856`) with exact beta=1 sector trace tails `tau_000(4)=3.1399984365e-4`.
4. **Consequences and errata.** The E-consequence constants are `q_max = 3416/3425` and `log(3425/3416) = 0.00263119578786518`. The threshold error `delta_10^max = 8.104 c > c` is corrected: `E => B_*(c)` uses `j=11` with `delta_11^max = 6.686e-5 < c`. Other retained corrections: `Phi_*` versus `Phi_vol` naming, floor-versus-exact side, `log(60/31)` fixed-box bound, normalized `eta_N`, cubic flux-gap factor 3, and the absence of any `O(864)` norm-only constant in the source artifacts.

## Scope and missing hypotheses

All consumer graph edges, exact constants, and scope separations are proved or proved-conditional as recorded in the machine-readable graph. Every open actual-Wilson premise is named explicitly: the pinned tuned-box bound (strong or strict-margin form), trajectory and exact-side matching to the Smith sequence, uniform effective multiplicity, principal spectral convergence, Wilson-specific tail improvement, certified quadrature and volume-uniform transfer truncation, nmax=5 spectral data, flux-sector data, Wall-II split inequality and diagonal-limit hypotheses, and the separate constructive-existence inputs. No actual 4D SU(2) Wilson proof of the tuned-box bound, Smith E, the Wall-II gap, or the mass gap is claimed. Block-class and finite-slice obstructions apply to their stated proof classes only; 2D, free-gas, and product-model comparators are testbeds only.

## Verification

The accompanying pure-standard-library script performs 65 exact rational/interval and structural checks (65 pass, 0 fail), exports the consumer graph, and verifies acyclicity, label consistency, open-input propagation, ledger-item coverage, and 16 forbidden non-implication edges.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
