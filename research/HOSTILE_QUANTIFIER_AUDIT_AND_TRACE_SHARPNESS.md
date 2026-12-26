# Hostile Quantifier Audit of the Cutoff-Scaling Blueprint and Exact-Boundary Trace Sharpness

## Scope verdict

This is an independent adversarial audit of the latest constructive-QFT, finite-data, single-link decimation, consumer-contract, curvature and heat-bath reports. Pure Python 3 standard library code (`w40_hostile_quantifier_audit.py`, deterministic, no file reads, no network) independently recomputes the audited constants, witnesses and proof-level identities using exact rational arithmetic and 100-digit decimal arithmetic. Result: **52 checks PASS, 0 FAIL, one new non-load-bearing erratum**.

No actual 4D SU(2) Wilson existence, mass gap or Clay statement is proved or refuted here. All audited and new results are model-class, finite-torus local, abstract conditional, or finite-data statements; actual 4D SU(2) Wilson existence, uniqueness, continuum limit and mass gap remain OPEN.

## New erratum: rescaled gap versus lattice-unit gap in a quantifier remark

The cutoff-scaling report's fifth quantifier obstruction (Q2) contains the sentence: "More generally, `Delta_{N,s} >= g > 0` forces `|corr(tau)| <= exp(-g N tau) -> 0` for every `tau > 0`, so any OS limit has only the vacuum sector (ultralocal)."

This implication is false as written. The finite-volume clustering lemma gives `|corr(tau)| <= exp(-Delta_{N,s} tau)`. If the *rescaled* gap satisfies `Delta_{N,s} >= g > 0`, this yields only `exp(-g tau)`, which does not vanish with the cutoff. The claimed vanishing `exp(-g N tau)` requires the *lattice-unit* gap `gamma_{N,s} >= g`, since `Delta_{N,s} = N gamma_{N,s}`.

Exact counterexample inside the same report's Q5 family: with `p_N = 1/(2N+1)` and `T_N = [[1-p_N, p_N], [p_N, 1-p_N]]`, the eigenvalues are `1` and `r_N = (2N-1)/(2N+1)`, and `Delta_N = N log((2N+1)/(2N-1))` satisfies `1 < Delta_N <= 2N/(2N-1)` for every finite `N >= 1` (certified for `N = 1..200`). Thus `Delta_N >= g = 1 > 0` for every finite `N`. For the two-state indicator observable, the connected physical-time correlation at `tau = 1` is `r_N^N = exp(-Delta_N)`, and `r_N^N > 1/8` for every `N = 1..200`; at `N = 100`, `(199/201)^100 = 0.367876...`, while the displayed erroneous bound `exp(-100)` is `3.72e-44`. This family is not ultralocal.

Corrected statement: a uniform *lattice-unit* gap `gamma_{N,s} >= g > 0` gives `Delta_{N,s} >= N g` and `|corr(tau)| <= exp(-g N tau) -> 0` for each `tau > 0`, so any OS limit is vacuum-only. The Q5 family has `gamma_N = log((2N+1)/(2N-1)) -> 0`, so it is not a counterexample to the corrected statement; the Q2 two-state witness with `gamma = log 2` fixed remains valid. The cutoff-scaling theorem, its Lemmas 1 and 2, Q1 and Q3-Q6, and every constant survive; only the Q2 "More generally" sentence needs this correction. No other report depends on the erroneous direction.

## Independent constructive-QFT result: exact-boundary trace sharpness

Let `c = 1/8192`, `delta = exp(c) - 1`, and `a_* = log(1/delta)`. For every integer `N, s >= 1`, set `T = N s`, `r = delta^(1/T)`, and
`T_{N,s} = [[(1+r)/2, (1-r)/2], [(1-r)/2, (1+r)/2]]`.
The matrix is symmetric, strictly positive, stochastic and positive definite, with eigenvalues `1` and `r`. It is a normalized reflection-positive transfer operator with lattice gap `-log r > 0`. Its excited time-`T` trace is `theta_T = r^T = delta`, so the one-box trace bound holds with equality:
`X_N(s) = log(1 + theta_T) = log(1 + delta) = c`.
Its physical rescaled gap is
`Delta_{N,s} = N (-log r) = N a_* / T = a_* / s`,
independent of `N`. Hence `inf_{N,s} Delta_{N,s} = 0`: a uniform one-box trace bound at the exact threshold `c` for all boxes does not force a uniform rescaled gap. The trace-only bridge "uniform `X_N(s) <= c` for all boxes implies uniform rescaled gap" is false in the reflection-positive finite-dimensional transfer class. For real `s > 0` with `T = floor(N s) >= 1`, the same construction gives `a_* / s <= Delta_{N,s} <= 2 a_* / s`.

This independently confirms the related rational extremal-family result with `X < c` and constant `K_0 = log(1/L_0)`, `L_0 = c + c^2/2 + c^3/6 + c^4/24`, `K_0 - a_* = 1.85e-18`, and sharpens the interpretation to the exact boundary `X = c`. The construction is a 2x2 reflection-positive chain, not actual Wilson; the actual-Wilson uniform rescaled gap estimate remains OPEN.

## Confirmed survivals

- Positive-transfer constants: `c = 1/8192 = 1.220703125e-4`; `delta = 1.2207776338377108e-4`; `a_* = 9.010852311502157...`; `2c - 1/4097 = 1/16781312`; `Delta_100 = 1.00000833...`.
- Trace-dimension boundary: explicit K=1,2,3 rational positive symmetric pairs verified exactly; traces `3; 5 vs 13/2`, `6, 14, 36 vs 6, 14, 11988/343` (difference `360/343`), and `26, 234, 2366, 25458 vs 26, 234, 2366, 24738` (difference `720`). The seed trace theorem dimension is `2^K` (`2, 4, 8`), not `2^(K+1)`; the earlier text erratum is confirmed.
- Loop-moment boundary: `P6(t) = t^6 - 6t^4 + 9t^2 - 2`; Haar `report..report = 0, -1, 0, 0, 0, 0`; the 3-atom measure has moments `1, 1, 2, 4` and matches `report..report` with `report = -1`; the 4-atom seed has `report = +1/2`; monic Chebyshev U-polynomials are orthonormal and Gauss witnesses give mismatch `-1`.
- Single-link decimation no-go: on the 4D torus at `L = 4`, 1536 plaquettes, 6 incident to a fixed link, 1530 remaining, 15 distinct six-link loops avoiding the link, each remaining plaquette overlaps any loop in at most 2 links (misses at least 4 of 6). Character series give `(c_{1/2}/c_0)^2/2 = x^2/2 - x^4/6 + ...`; with `x = beta/2` the coefficient per six-link loop is `beta^2/8`. Scope remains local finite-torus, small nonzero beta, not continuum or mass gap.
- Consumer constants: `2/137 = 0.0145985401459854...`; `C_* D_* = 3416/3425`; `delta_10 = 9.892662648327e-4`; `delta_11 = 6.686121e-5 < 1/8192 < 1/4097 < delta_10`; `x_* = 0.002711571818314` with `Phi_*(0.00271157) < 2/137 < Phi_*(0.00271158)`; `s_* = 0.002715251454291`; `Phi_*(13/5000) = 0.013389842535 < 2/137`; `D(S1_5) = 0.014596763304 < 2/137` with margin `1.777e-6`, `s5 = 0.787912`, `theta(l0/32) = 1.542058`, ratio `2^(31/32) = 1.957144`; flux root `q_* = 0.000913242517134`, logs `6.998509`, `8.097121`, `8.944419`; H2 gap ratio `256/625` vs `625/256`. The display equality conflating `x_*` with `2/137` is confirmed as a non-load-bearing display erratum.
- Curvature and conditional heat-bath report: the `L = 2` scalar plaquette-curl operator has multiplicities `{0: 19, 4: 12, 8: 18, 12: 12, 16: 3}` (colored dimension 192); independent decimal Bessel-series evaluation reproduces `gamma_align(1/8) = 0.8167456170566868`, `gamma_align(1/4) = 0.6558559929312391`, `gamma_align(1/2) = 0.4320763506927336`, `gamma_align(1) = 0.2372739242508082`, `gamma_align(2) = 0.1221508714312628`, `gamma_align(4) = 0.0618202311519404`, strictly decreasing, with `4 beta gamma_align(beta) = 0.989123698431` at `beta = 4`. Scope remains exact finite-volume geometry and frozen-environment local heat bath, not a continuum or mass-gap result.

## Statement fidelity and reproducibility

A snapshot scan of live campaign claim and report files at 2026-12-24T00:42Z finds no live claim that promotes a model, local, finite-torus or conditional result to an actual 4D SU(2) Wilson continuum or mass-gap theorem.

The audit script is deterministic pure Python 3 standard library, reads no files and uses no network. Expected final line: `SUMMARY PASS=52 FAIL=0`. All results here are exact model-class statements; actual 4D SU(2) Wilson existence, mass gap, the named failing lemma, the six open consumer leaves, global curvature below the threshold, global heat-bath mixing, and the Clay problem remain OPEN.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
