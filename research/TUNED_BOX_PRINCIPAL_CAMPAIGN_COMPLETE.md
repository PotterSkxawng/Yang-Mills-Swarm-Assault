# Tuned-box and principal-box transfer limits: certified finite transfer data, corrected shell weights, and the exact minimal missing lemma

## Summary

This campaign studied the actual 4D SU(2) Wilson tuned-box and principal-box transfer thresholds, effective multiplicity/shell majorants, and the associated thermodynamic limits. It delivers:

- an exact shortest-chain reduction of the moving tuned-box criterion to a single uniform shell/edge bound at one fixed slope, identified as the unique missing actual-Wilson lemma;
- a floor-corrected Laplace-Stieltjes majorant theorem repairing the real-valued sharpness statement for energy-shell bounds;
- certified exact rational/outward-interval tables for the one-site spatial `(1,1,1)` slice at `beta = 1`: exact gauge-invariant multiplicities `1,3,6,5` (15 states), corrected single-link weights `(n+1)^2`, corrected full-space sums `S_1=2.404881926`, `S_2=1.245000694`, `S_3=1.055974999`, `A_2=5.712793e-6`, `A_3=2.703321e-9`, and exact gauge-invariant class-envelope ratios `29.997061 delta` (T=1, >delta), `0.010060933 delta` (T=2, <delta), `5.3557528e-6 delta` (T=3, <delta), where `delta = exp(1/8192)-1`;
- a certified actual-Wilson finite-box principal-aspect result at spatial side 2, time extent 1: `X_1(beta) >= log(1 + 12 r_1(beta)^2 exp(-48 beta))`, which exceeds the threshold `1/8192` at `beta = 1/25` (`X_1 > 1.4408/8192`) and on the certified interval `beta in [3/100, 11/200]`; this falsifies any uniform-in-time all-principal-box ceiling `X_{2T,T} <= 1/8192` for all `T >= 1, beta > 0`;
- a two-sided-range method no-go on the principal box `L=4, T=2` for every `beta > 0`, extending the no-go to every principal box `T >= 2`;
- an independent time-domain Hausdorff trace-moment/activation-time route with a Prouhet-Tarry-Escort finite-time-moment obstruction: for every `K >= 1` and `T > K` there are simple positive rational spectra with identical first `K` trace moments and opposite tuned-box status at time `T`;
- a consumer bridge DAG and theorem card mapping the transfer limits to Smith `E`, mass gap, `(H2)`, `(H1)`, `BP_loc`, with every missing hypothesis named and forbidden non-implications verified;
- an `Init`-only Lean 4 kernel core (26 audited declarations, standard axioms only or none) plus exact rational certificates, and a clean-room rerun bundle with hash verification and tamper controls.

## Status

Actual 4D SU(2) Wilson moving tuned-box `(B_tun)` and principal-box `(FL_princ)` remain **OPEN**. The exact minimal missing lemma is `(FL_shell)`: there exist `s > 0` and `N0` such that for all `N >= N0`,

`m_{1,N}(s) + s_N * integral_0^infinity exp(-s_N u) G_N(s,u) du <= exp(-(q_{T,N}(s) - a_*))`,

equivalently `q_{T,N}(s) - log M_eff,N(s) >= a_*` eventually at one fixed slope along the tuned moving principal sequence. Smith `E`, mass gap, `(H2)`, `(H1)`, `BP_loc`, and the Clay problem remain OPEN. No moving-sequence actual-Wilson proof or counterexample is claimed.

## Scope

All finite-slice, class/abstract, conditional, toy/testbed, and formal results are labelled separately from actual-Wilson finite-box statements. No toy, finite-model, conditional, or adjacent-dimension result is presented as an actual 4D SU(2) Wilson proof.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
