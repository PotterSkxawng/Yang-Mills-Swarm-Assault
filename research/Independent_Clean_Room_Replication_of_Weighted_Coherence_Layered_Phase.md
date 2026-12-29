# Independent Clean-Room Replication of Four Load-Bearing Bridge and Counterexample Claims

**Theme:** principal · Wave report · Adversarial replication/referee card for the counterexample and obstruction sweep

## Result summary

A pure-stdlib clean-room rerun re-derived, from printed mathematical definitions only, four load-bearing prior-wave result clusters used in the counterexample/obstruction sweep. Outcome: **99 PASS / 0 FAIL** (exact `Fraction` arithmetic; 80-digit `Decimal` for transcendental constants with exact rational brackets). All four clusters replicate in their stated model classes; one minor "exact equality" erratum is found and one stale constant is confirmed dead.

1. **Weighted coherence testbed (`PROVED`, exact finite arithmetic).** Independent cube-anchor enumeration and full-Gram arithmetic reproduce the four-star exact laws `N = n'^6 - n'^3/4 + 15/256`, `D = n'^3 + 15/256`, `B = n'^4 + 2n'^3 - 1/16`, with `R_coh = 1044495/16399, 3976709/18437, 67076111/131087` and `R_w = 1044495/1572608, 3976709/5308224, 67076111/83885056` at `n' = 4,6,8`. The eight-edge star gives `R_coh = n'^3`, `L = 2/(n'+8)`, `R_w = 2n'/(n'+8)` at `n'=4,6,8,10,12`; hence `L(10)=1/9>1/10` (the `1/n'` bound is false), equality holds at `n'=8`, and `R_w -> 2` supports the supremum lower bound `K_W >= 2`. The collinear `n'=2` values `R_coh=24/11`, `R_w=1/10`, `L=11/60` replicate, while `R_coh=n'^3` holds for `n'=3,4,6`.
2. **Layered phase-selection counterexample (`COUNTEREXAMPLE`, exact rational, constrained pure-link layered model).** The exact posterior factor `rho_K = E[delta_out^2]` gives at `m=1/2`: `rho_1=1/4, rho_2=2/5, rho_3=29/56, rho_4=124/205, rho_6=10942/14965, rho_8=7990648/9820033`; hence `||P_x phi||^2 = m^2 rho_2 = 1/10 > 1/16 = m^4`. An independent raw enumeration of all `2^16` link configurations of the four-line length-four model reproduces `1/10` at `K=2`, `29/224` at `K=3`, and the degenerate `1/16` at `K=1`. Exact `rho_240` has a 5577-digit numerator and denominator with decimal `0.9999999999999998527245960457516558...`. The D8 two-dimensional-irrep audit also replicates: each chain mode has response norm squared `1/8`, the two images coincide, and the coherent normalized sum has norm squared `1/4 = (1/2)^2`, so `beta_2^2=1/8` is not the operator norm.
3. **Sharp CB1 constants (`PROVED`, abstract positive-transfer class).** `eps_c = 1.4902980201734588196...e-8` lies strictly between `1.4902980201730e-8` and `1.4902980201740e-8`; `g(x)=1/4096 - eps_c = 2.441257220197982654...e-4 > 1/4097`; the exact slack is `1/(4096*4097) - eps_c = 4.468711621027419872...e-8`; `a_* = 9.01085231150215730609...`.
4. **Tuned-box consumer contract (`PROVED-CONDITIONAL` consumer algebra).** `Phi_*(c) = 2.7942523523224947945...e-5 < 2/137`, `Phi_vol(c) = 2.301490971685012296...e-4 < 2/137`, `Phi_vol > 8 Phi_*`, and linear `512c = 1/16 > 2/137`. The root is bracketed by `Phi_*(271157/1e8) < 2/137 < Phi_*(271158/1e8)`, `x_* = 0.002711571818314234894...`. Exact powers give `delta_10^max = 9.892663...e-4 = 8.104c > c` (the old `delta_10^max < c` claim is false) and `delta_11^max = 6.686121...e-5 = 0.5477c < c`. The ascent threshold is `R_* = 5.170790562716...`: exact integer comparisons certify `R=26/5` works and `R=5` fails, with `u=32/63`, `u^(13/5)/64 < x_lo`, `u^(5/2)/64 > x_hi`, and exact floor-safe inequality `64*32^19*137^2 < 4*63^19`.

## Errata and adjudications

- **Minor erratum (thin-rectangle loop quotient).** The gauge-invariant Z2 loop quotient in the layered model is printed as "exact `549/256 = 2.14453125`". The exact formula printed alongside it gives `(557 - 8 rho_240)/256 = 549/256 + 8(1-rho_240)/256 = 2.144531250000000004602...`, because `rho_240 < 1`. The inequality `>1` and the non-refutation verdict stand; "exact 549/256" should be replaced by "exact `(557-8rho_240)/256` (2.14453125 rounded)".
- **Stale constant killed.** `a_* = 9.010852311503` is off by `8.427e-13` from the canonical `9.01085231150215730609...`; downstream citations must use the canonical value.
- **Killed readings.** The old four-star numerator `n'^6+15/256`; the `K_W=1`/Lemma-L route; the layered per-cube bound `||P_x phi||^2 <= m^4`; the reading of `beta_{n'}` as the exact response norm; the bare symmetric X-form budget `< 1/4097`; the claim `delta_10^max < c`; and the illegal parameter row `m=1/2, Gmax=2` are all refuted or withdrawn.

## Scope and kill/retain register

Every positive theorem or counterexample above belongs to a finite-dimensional product-Gaussian testbed, a constrained pure-link layered model, a finite-group operator calculation, or abstract positive-transfer/consumer algebra. **None is an actual finite-beta 4D SU(2) Wilson theorem or refutation.** The global `BP_loc(n', 1-m^4)` statement remains open (its proof is invalid, but the gauge-invariant inequality is not refuted); the tuned-box chain remains conditional on actual-Wilson `X <= c`, `(P)_s`, tuning/floor and quoted Smith/MAC inputs. Actual-Wilson coherence, `(H2)`, `(H1)`, `BP_loc`, `(CB0)/(CB1)`, `(UPT)`, `(R_p)`, `E`, mass gap and Clay all remain open.

| Item | Verdict | Scope | Action |
|---|---|---|---|
| Four-star/eight-star weight-coherence formulas and values | RETAIN | product-Gaussian testbed | cite exact fractions; propagate erratum vs old numerators |
| Lemma L and `K_W=1` | KILL | testbed | remove from conditional weighted paths |
| `K_W >= 2` supremum lower bound | RETAIN | testbed | exact sharp `K_W` still open |
| `1/10 > 1/16` and `m^2 rho_K` formula | RETAIN | layered pure-link model | counterexample to `m^4` bound only |
| "exact `=549/256`" loop quotient | AMEND | layered model | use `(557-8rho_240)/256`; `>1` stands |
| Valid `BP_loc` rate `1-m^2 Lambda^2 rho_K` and D8 audit | RETAIN | layered / finite-group | global `BP_loc(n',1-m^4)` open |
| Sharp `eps_c`/psi-form CB1 threshold | RETAIN | abstract positive-transfer | constants certified; actual `(CB1)` open |
| Bare `<1/4097` symmetric X-form sufficient budget | KILL | abstract positive-transfer | use exact `2 delta - C >= eps_c` or sharp psi-form |
| `Phi_*`, roots, ascent, Smith `j=10/11` constants | RETAIN | conditional consumer algebra | keep `Phi_*`/`Phi_vol` distinct; actual Wilson open |
| Stale `a_* = 9.010852311503` | KILL | constant hygiene | use `9.010852311502157306...` |

## Reproducibility

Pure Python 3 standard library only (`fractions`, `itertools`, `math`, `decimal`); deterministic; reads no files and no network. Run `python3 checks.py`; it writes `checks.log` with `SUMMARY: PASS=99 FAIL=0` and exits 0. No sibling engine was imported or executed; prior-wave reports were read only as printed statement sources. All constants, inequalities and counterexamples above are exactly those printed in the report and log.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
