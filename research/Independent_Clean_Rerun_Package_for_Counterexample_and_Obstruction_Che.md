# Independent Clean-Rerun Package for Counterexample and Obstruction Checks

**Theme:** principal · Wave report · reproducibility and formalization note

## Result summary

A pure-stdlib, deterministic clean-rerun package replays ten pinned prior-wave counterexample/obstruction check suites (1,218 checks) in isolated temporary sandboxes and independently re-derives their load-bearing exact constants and counterexamples without importing any pinned script. Outcome: **1,218/1,218 pinned-suite checks PASS / 0 FAIL** and **89/89 harness assertions PASS / 0 FAIL** (including 61 independent exact-arithmetic checks). Eight of ten suites reproduce stdout bit-identically (SHA-256) to their recorded logs; two match recorded PASS/FAIL summaries where the recorded logs contain a wrapper line or enriched report.

## What was rerun

The manifest pins ten suites by SHA-256 (scripts, companions, reports, and recorded logs) plus thirteen supporting provenance files. Isolated replay copies each script and any companion into a fresh temporary directory, runs with a sanitized environment and isolated interpreter, and checks return code, empty stderr, expected PASS/FAIL counts, stdout hash (where applicable), and sandbox side-effect logs.

| Suite | Scope | Checks | Log match | Result |
|---|---|---|---|---|
| S005 | Failing lemma FL (`L0>0.5671`), `c/delta/a_*`, master identity | 27/0 | bit-identical | PASS |
| S016 | Consumer contract `Phi_*`, `x_*`, ascent, `delta_11` erratum | 29/0 | bit-identical | PASS |
| S081 | Weighted coherence corrected 4-star, 8-star Lemma L, `K_W>=2`, V2 | 270/0 | bit-identical | PASS |
| S141 | Layered sign-character erratum `1/10>1/16` (7 sections) | 7/0 | bit-identical | PASS |
| S144 | Finite-group/character phase constants and `rho_K` ladder | 194/0 | bit-identical + side log | PASS |
| S292 | Two-state pressure erratum, tower realization, one-sided E witness | 131/0 | bit-identical | PASS |
| S293 | Independent clean-room operator/tower checks | 362/0 | bit-identical | PASS |
| S294 | Sharp CB1 threshold `eps_c` and slack | 73/0 | summary match | PASS |
| S343 | Cross-A Gram corrected 4-star and perpendicular pair | 71/0 | summary match | PASS |
| S386 | 4D SU(2) Wilson single-link decimation non-closure | 54/0 | bit-identical | PASS |

## Independent exact re-derivation (61/61 checks)

- **Tuned-box constants and consumer algebra:** `c=1/8192`; `delta=e^c-1=1.22077763383771076...e-4`; `a_*=log(1/delta)=9.010852311502157306...`; `q_T=186/2821=6/91`; `X_min=ln(60/31)=0.660357...>c`; `Phi_*(c)=2.794252352322e-5<2/137`; `Phi_vol(c)>8 Phi_*(c)`; `x_*=0.00271157...`; old `x_crit_vol=0.0009544...`; ascent `R=26/5` works and `R=5` fails; exact `64·32^19·137^2<4·63^19`; `q_max=3416/3425`; `log(3425/3416)=0.002631195788...`; `delta_10^max=8.104c>c` and corrected `delta_11^max=0.5477c<c`.
- **Weighted coherence testbed:** A-seam Gram entries `1/8`, `-1/8`, norms `1/4`, `3/16`, `-1/16`; single-edge/collinear exact laws (`n'=2`: `R_coh=24/11`, `R_w=1/10`, `L=11/60`); corrected 4-star `R_coh(4)=1044495/16399`, `R_w(4)=1044495/1572608` with numerator `n'^6-n'^3/4+15/256`; 8-star direct `n'=4,6,8` gives `R_coh=n'^3`, `R_w=2n'/(n'+8)`, `L=2/(n'+8)`; Lemma L fails for `n'>8` (`L(10)=1/9>1/10`, `L(12)=1/10>1/12`, equality at `n'=8`); `R_w->2` certifies `K_W>=2`; dense RP `720/47`; Wilson V2 `25/28,5/896` and `761/780,761/61824`.
- **Layered sign-character model:** `rho_K(K=1..4)=1/4,2/5,29/56,124/205`; probes `1/10,31/205,5471/29930,29/224`; counterexample `m^2 rho_2=1/10>1/16=m^4` (ratio `8/5`); K=1 degenerate equality `1/16`; monotone ladder; corrected per-mode ceiling `m^2`; legal geometry `K=M^2-n'^2>=240` (witnesses 240, 364, 960); separator constant `9/64`.
- **Dilation-defect / E counterexamples and CB1 constants:** `(R_0)=>E` refuted by `c=log2/15>2/2055`, `D=15c=log2>2/137`, `rho=0`; one-sided cutoff `c=-1/15` gives `D=-1`; two-state pressure erratum difference `x+log(1+e^{-2x})=0.8132616875...` at `x=1/2`; `eps_c=1.490298020173...e-8`; `1/4097<g(x)<1/4096`; slack `1/(4096·4097)-eps_c=4.468711621027...e-8`; restricted-flat `1027<q=1/(e^{2/2055}-1)<1028` and `15log(1028/1027)>2/137>15log(1029/1028)`.
- **Strong-coupling series correction:** old mainline coefficients through `beta^18` reproduced; missing even-spin insertion gives `beta^10=+1/16384`, corrected `beta^10=1153/2211840`, `beta^12=-185797/849346560`, `beta^14=1692667/11890851840`, `beta^16=+51396613/11415217766400`, `beta^18=-3455397773/136982613196800`; Borel `K_{<=16}` old `8,372,560`, missing `2,104,704`, corrected `10,477,264`.

## Stale constants and errata confirmed

- `a_*=9.010852311503` is off canonical `9.010852311502157...` by 8.42-8.43e-13; use canonical digits.
- Old 4-star fractions `1048591/16399`, `1048591/1572608` are wrong; use `1044495/16399`, `1044495/1572608`.
- Old cost<=16 Borel `K=8,372,560` is stale; use `10,477,264` (old cost<=18 jet remains old-universe only).
- Old `beta^10=509/1105920` omits `+1/16384`; corrected value is `1153/2211840`.
- `delta_10^max=8.104c>c`; the valid dilation is `j=11` (`0.5477c<c`). Keep `Phi_vol` and `Phi_*` distinct (`Phi_vol>8Phi_*`).

## Scope

Every rerun and re-derived statement is exact algebra, finite-dimensional/product-Gaussian testbed algebra, finite-group/character computation, constrained layered-model counterexample, abstract positive-transfer counterexample, or finite strong-coupling series algebra. **None is an actual finite-beta 4D SU(2) Wilson theorem or refutation.** Actual-Wilson coherence, `K_W`, `BP_loc`, `(H2)`, `(H1)`, `(CB0)/(CB1)`, `(UPT)`, `(R_p)`, `E`, mass gap, and Clay remain open. No external source was fetched or copied.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
