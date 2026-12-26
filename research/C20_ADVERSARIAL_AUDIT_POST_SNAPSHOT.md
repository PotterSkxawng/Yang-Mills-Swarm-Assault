# Independent Adversarial Audit of Post-Snapshot Hostile-Phoenix Claims

## Scope verdict

This report is an independent adversarial audit of the constants, explicit witnesses, inequalities and proof-level identities in the latest constructive-QFT and consumer-contract reports. Pure Python 3 standard library code (`w40_c20_adversarial_audit.py`, deterministic, reads no files) recomputes every audited quantity from scratch using exact rational arithmetic and 90-digit decimal arithmetic. Result: **67 checks PASS, 0 FAIL, 2 new non-load-bearing errata**.

No actual 4D SU(2) Wilson existence, mass gap or Clay statement is proved or refuted here. The audited material consists of model-class, finite-torus local and conditional results; actual 4D SU(2) Wilson existence and the Clay mass gap remain OPEN.

## New errata

### E1: miscopied epsilon_c in an independent referee report

- A referee report quotes `epsilon_c = 1.49029802017345892899e-8` in its constants card and body text.
- Exact value: `epsilon_c = log(1 + (exp(1/8192) - 1)^2) = 1.490298020173458819628105273943...e-8`. The correct 16-digit rounding is `1.4902980201734588e-8`.
- The quoted 20-digit string is the binary-double round-trip produced by printing `float` with `%.20e` after the value had been computed with default-precision `Decimal(1)`. The absolute error is `1.094e-24`, twelve orders of magnitude below the check tolerance `1e-17`, so the referee suite passed.
- Impact: non-load-bearing. Every inequality based on epsilon_c remains true with margin, and all referee verdicts survive. Consumers should quote `1.4902980201734588e-8`.

### E2: false display equalities conflating the root x_* with 2/137

- A consumer-contract report displays `x_* := unique positive root of Phi_*(x_*) = 2/137 = 0.002711571818314...`; a bridge certificate displays `Phi_*(x_*) = Phi_*(x0 upper) = 2/137`.
- Exact values: `2/137 = 0.014598540145985401...`; `x_* = 0.002711571818314234894...`; `Phi_*(13/5000) = 0.013389842534680054...`; and the all-rational upper bound is `4510755686051960411795948830 / 315434892055266535668205698961 = 0.014300116441340428... < 2/137`.
- Correct wording: `x_*` is the unique positive root of `Phi_*(x) = 2/137`, with `x_* = 0.002711571818314...`; and `Phi_*(13/5000) <= 4510.../3154... = 0.014300116441... < 2/137`. The fraction is a certified upper bound obtained from `exp(u)-1 <= u/(1-u)` and `log(1+v) <= v`, not an equality for `Phi_*(13/5000)`.
- Impact: non-load-bearing. The consumer-contract script uses the correct `<=` inequality and its root bracket is reproduced independently: `Phi(271157/1e8) = 0.01459851999909885688 < 2/137 < Phi(271158/1e8) = 0.01459863079908662579`.

### Known inherited erratum still present in text

The trace-boundary report still repeats the seed trace-theorem dimension as `2^(K+1)` = 4, 8, 16 for K = 1, 2, 3. The seed construction has `|A_m| = |B_m| = 2^(m-1) = 2^K`, so the correct dimensions are `2^K` = 2, 4, 8. Theorem A's sharp minimal dimension `K+1` and all explicit matrices are unaffected. This was already recorded by two earlier audits.

## Confirmed survivals

| Claim | Scope | Independent audit result |
|---|---|---|
| Positive-transfer constants and heat-bath gaps | model class, single plaquette | 90-digit recomputation gives `epsilon_c = 1.4902980201734588196281e-8`, `delta = 1.2207776338377108e-4`, `g'(1) = -0.363457660702 < 0`, `x_M = 1.2204796621382701105e-4` with `g(x_M) = 1/4097`, `gap(1) = 0.56687257327768824168`, `gap(1/2) = 0.75980627612991025889`; all match the earlier audit. |
| Trace-dimension boundary and minimal loop-moment witnesses | finite PSD matrices; single-plaquette zero-coupling measure | Exact rational verification: K=1 matrices have traces 3 and second traces 5 vs 13/2; K=2 and K=3 rational orthogonal conjugations are orthogonal with strictly positive entries; power traces are 6, 14, 36 vs 6, 14, 11988/343 (difference 360/343) and 26, 234, 2366, 25458 vs 26, 234, 2366, 24738 (difference 720). `P6(t) = t^6 - 6t^4 + 9t^2 - 2`; Haar report..report = 0, -1, 0, 0, 0, 0; the 3-atom measure has moments 1, 1, 2, 4 and matches report..report while report = -1 (difference -1). |
| Cutoff-scaling gap theorem constants and quantifier counterexamples | abstract transfer operators; free scalar and 2x2 rational matrices | `Delta_N = N log((2N+1)/(2N-1))` satisfies `1 < Delta_N <= 2N/(2N-1)` exactly for N = 1..120; `Delta_100 = 1.000008333458`; `a_* = 9.010852311502157264`; `2*(1/8192) - 1/4097 = 1/16781312`; eigenvalue identities verified. The actual-Wilson `(UG-W)` estimate remains OPEN. |
| Single-link decimation no-go | actual 4D SU(2) Wilson finite torus, local, small nonzero beta | Character series `c0 = 1 + x^2/2 + x^4/12 + ...`, `c_{1/2} = x + x^3/3 + x^5/24 + ...`, `c_1 = x^2/2 + x^4/8 + ...`; pair coefficient `x^2/2 - x^4/6` gives `beta^2/8`. On the 4D torus at L=4 there are 1536 plaquettes, 6 incident to a fixed link, 1530 remaining, 15 distinct six-link loops avoiding the link, and every remaining plaquette overlaps any loop in at most 2 links. Scope is local finite-torus only, not continuum or mass gap. |
| Consumer contract E / H2 / mass-gap cut-set | conditional on quoted inputs; actual-Wilson leaves OPEN | All constants independently reproduced: `D_* = 2/137`, `C_* = 1708/25`, `q_max = 3416/3425`, `delta_10 = 9.892662648327e-4`, `delta_11 = 6.686121378372e-5`, `delta_9 = 3.805245410632e-3`, `x_* = 0.002711571818314234894`, `s_* = 0.002715251454291249045`, `log(3425/3416) = 0.002631195787865`. The rational upper certificate equals the reported 28-digit/30-digit fraction and is below 2/137. Flux root `q_* = 0.000913242517134021`; logs `log(1/q_*) = 6.998509086`, `log(3/q_*) = 8.097121375`, `log(7/q_*) = 8.944419235`. The S1_5 counterexample has `30 log(1+eta_*) = 2/137` exactly, `D = 0.014596763303502 < 2/137`, `s5 = 0.7879123951`, `theta(l0/32) = 1.5420581145`, ratio `1.9571441241754003 = 2^(31/32)`, so E holds and S1_5 fails. |
| Clean-rerun reproducibility manifest | pinned finite/model check suites | All four target script hashes match the manifest; pass totals 141 + 946 + 54 + 136 = 1277, fail totals all 0; current companion logs end 26/0, 54/0 and 116/0. |

## Statement fidelity

Every audited result keeps its true scope: abstract transfer/OS theorems keep `(UG-W)` explicit and OPEN; the single-link no-go is a local finite-torus actual-Wilson theorem at small nonzero beta and is not a continuum, thermodynamic-limit, mass-gap or Clay result; finite trace-moment and loop-moment results are model-class only; the consumer contract labels `E <=> B_*` conditional on quoted inputs and explicitly denies `mass gap <=> B_*`; the clean-rerun certificate certifies reruns only. No audited claim promotes a toy, model, local or conditional statement to actual 4D SU(2) Wilson continuum existence or mass gap. Actual 4D SU(2) Wilson existence, mass gap and Clay remain OPEN.

## Reproducibility

The companion script `w40_c20_adversarial_audit.py` is pure Python 3 standard library, deterministic, reads no files, uses no network, and prints `SUMMARY PASS=67 FAIL=0`. Its output is in `w40_c20_adversarial_audit_output.txt`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
