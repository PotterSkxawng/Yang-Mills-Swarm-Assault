# Independent Referee Replication of the Strongest Campaign Results

## Integrator card

- **Claims and labels:** Independent replication/referee audit `PROVED` (deterministic black-box reruns, clean-room pure-stdlib reimplementation, exact rational interval bounds, corruption tests). The post-snapshot consumer contract is independently replicated `PASS` with two non-load-bearing console display defects and one one-sided-check robustness note. The local finite-torus single-link no-go is `PASS` (actual finite-torus Wilson local theorem, not continuum). The finite-data boundary reports are `PASS` model-class results. The seed moonshot is `PASS` model-class with the known dimension erratum (`2^K`, not `2^(K+1)`). The newest current-wave reports audited here all `PASS` within their stated scopes: one-box trace sharpness, star-kernel series, repaired cutoff-scaling chain, Clebsch-Gordan counterexamples, curvature/heat-bath ceilings, explicit coupling window, raw-link curvature plus finite-group testbeds, post-snapshot audit, quantifier audit, and even-cutoff range. Actual 4D SU(2) Wilson existence, uniqueness, continuum limit, mass gap and Clay remain `OPEN`.
- **Scope:** exact rational/interval algebra, finite-dimensional/model-class counterexamples, finite-torus local actual-Wilson statements, abstract conditional interfaces and reproducibility checks only. No audited report proves actual 4D SU(2) Wilson continuum existence or mass gap; this report issues no actual-Wilson theorem.
- **Constants (independently recomputed):** `D_*=2/137`; `C_*=1708/25`; `q_max=3416/3425`; `delta_10=9.892662648327e-4`; `delta_11=6.686121378372e-5`; `x_*=0.002711571818314...` (tight bracket width `2.384e-15`); `s_*=0.002715251454291...`; `Phi_*(13/5000)=0.013389842534680...`, rational upper `4510755686051960411795948830/315434892055266535668205698961=0.014300116441...`; `log(3425/3416)=0.002631195787865...`; flux `q_*=0.000913242517134...` with `log(1/q_*) in (6.998,6.999)`, orbit-3 in `(8.097,8.098)`, sevenfold in `(8.944,8.945)`; `D(S1_5)=0.014596763304... < 2/137`, `eta_*=4.867364226148e-4`, `s5=0.78791240...`, ratio `2^(31/32)>1.9`; `eps_c=1.490298020173458819628...e-8`; `x_M in (1.220479662134011e-4,1.220479662151774e-4)`; `log(6/5)=0.182321556794...`, `log(7/4)=0.559615787935...`; `K_0-a_* in (0,1e-17)`; `(199/201)^100=0.367876375476... > 1/8`.
- **Files:** `PUBLIC_REPORT.md`; companion scripts and outputs in the same submission: `c20_independent_referee.py`, `c20_independent_referee_output.txt`, `c20_consumer_contract_tamper_output.txt`.
- **One-line public summary:** Independent clean-room replication and tamper testing confirm the post-snapshot consumer contract, the finite-torus local no-go, the finite-data certificates and the newest current-wave results, find two minor console display defects in the consumer contract output and one one-sided-check robustness gap, independently confirm two new errata, and confirm that all actual 4D SU(2) Wilson continuum and mass-gap claims remain open.
- **Opening exploited:** the scope-typed consumer contract (45 checks) and its exact constants, brackets, counterexamples and dependency graph, which no prior referee had independently reimplemented; the single-link 4D no-go; the finite-data boundaries; the cutoff-scaling blueprint; the seed moonshot; and the current-wave reports that landed during this lane.
- **Ledger item moved:** final moonshot verdict (dated independent referee pass/fail and scope verdict table, two minor display errata, one check-hardening note, independent confirmation of two new errata and one quantifier erratum) primary; consumer-contract verification and adversarial statement/constant audit secondary. No actual-Wilson continuum or mass-gap step is closed.

---

## 1. Method, snapshot and totals

All checks are pure Python 3 standard library, deterministic, no network. The clean-room script performs **no file reads**: positive Taylor series with explicit geometric remainder for `exp`, positive `atanh` series for `log(1+v)`, outward rounding on a 40-digit rational grid, exact `Fraction` matrices and formal power series. An independent tamper script copies the prior consumer-contract script to a temporary directory, applies one load-bearing mutation at a time and reruns it; a mutation is CAUGHT iff the mutated script exits nonzero with at least one FAIL line.

Black-box clean reruns from the workspace root:

| Suite | Result |
|---|---|
| consumer contract | `SUMMARY PASS=45 FAIL=0` |
| single-link decimation | `SUMMARY PASS=54 FAIL=0` |
| finite-data boundaries | `SUMMARY PASS=116 FAIL=0` |
| cutoff-scaling blueprint | `SUMMARY PASS=26 FAIL=0` |
| seed moonshot certification | `SUMMARY PASS=141 FAIL=0` |
| one-box trace sharpness | `SUMMARY PASS=9 FAIL=0` |
| star-kernel certification | `SUMMARY PASS=45 FAIL=0` (certificate SHA-256 `4d3a91ac...70c8e` matches) |
| repaired cutoff-scaling chain | `SUMMARY PASS=49 FAIL=0` |
| Clebsch-Gordan bridge refutation | `SUMMARY PASS=40 FAIL=0` (11/11 corruptions rejected) |
| curvature/heat-bath ceilings | `SUMMARY PASS=60 FAIL=0` |
| explicit coupling window | `SUMMARY PASS=34 FAIL=0` |
| raw-link curvature and Z2 testbeds | `SUMMARY PASS=412 FAIL=0` |
| post-snapshot adversarial audit | `SUMMARY PASS=67 FAIL=0` |
| quantifier audit | `SUMMARY PASS=52 FAIL=0` |
| even-cutoff range | `SUMMARY PASS=137 FAIL=0` |

Clean-room script output: **`SUMMARY PASS=86 FAIL=0`**. Tamper output: **`SUMMARY MUTATIONS=13 CAUGHT=13 MISSED=0`**. The extended-closure lane had no report at this snapshot (only a claim and working scripts), so this slot issues no verdict on it. Support bookkeeping reports are not proof results and were not re-refereed beyond their published checks.

---

## 2. Clean-room replication of the consumer contract

Every load-bearing constant, inequality, counterexample and graph property was re-derived independently (86 checks):

1. **E contract exact constants.** `D_*=2/137`, `C_*=1708/25`, `q_max=C_*D_*=3416/3425<1`; `delta_j=(25/1708)(3416/3425)^(2^j)`: `delta_9=3.805245410632e-3 > x_U`, `delta_10=9.892662648327e-4 < 13/5000 < x_*`, `delta_11=6.686121378372e-5 < 1/8192 < 1/4097 < delta_10`, so `j=10` is the first level below `x_*` and `j=11` the first below both cubic seeds.
2. **Rational certificate and root.** The degenerate rational upper bound at `x0=13/5000` re-derives to exactly `4510755686051960411795948830/315434892055266535668205698961 = 0.014300116441340... < 2/137`; independent actual-value interval `Phi_*(13/5000) in (0.013389842534680, 0.013389842534680) < 2/137`. Independent interval evaluation confirms `Phi_*(x_L) < 2/137 < Phi_*(x_U)`; positive bisection (22 steps, using strict monotonicity of every summand for `x>0`) gives `x_* in (0.002711571818314, 0.002711571818316)`, width `2.384e-15`.
3. **Derived constants.** `s_*=e^{x_*}-1 in (0.002715251454291, 0.002715251454293)`; `s0=e^{13/5000}-1 in (0.00260338, 0.00260339)`; `log(3425/3416) in (0.002631195787865, 0.002631195787865)`.
4. **H2 constants.** `(16/625)/(1/16)=256/625=0.4096`, improved/baseline `=625/256=2.44140625`; `varpi=min(1/2,1/C_A)/Gamma` checked for five rational pairs.
5. **Flux correction.** Independent `f(t)=2log(1+t)-log(1+t^2)`, `q_*` root bracket `(9132425/1e10, 9132426/1e10)` around `f(q_*)=1/548`; independent log brackets for `log(1/q_*)`, orbit-3 and sevenfold gaps are `(6.998,6.999)`, `(8.097,8.098)` and `(8.944,8.945)`. A universal factor-7 bound `8.9435/8.9444` is incompatible with the generic `6.998...` gap; only actual minimum degeneracy counts.
6. **Strict-strength model witness.** `eta_* in (4.867364226148e-4, 4.867364226148e-4)`; `D=15[2log(1+eta_*)-log(1+eta_*^2/2)] in (0.014596763304, 0.014596763304) < 2/137`; `s5=eta_*^(1/32) in (0.787,0.789)` and reported `0.78791240` matches; `2^31>1.9^32`, so the ratio is `2^(31/32)>1.9>1`; in the positive two-mode neutral transfer model the finite-volume target holds while the stronger single-time target fails. The witness is model-class only.
7. **Monotonicity and thresholds.** `g'(X)=2(2-e^X)/(1+(e^X-1)^2)<0` at `X=1`, positive iff `X<ln 2`; `eps_c=1.490298020173458819628...e-8`; independent bisection for `g(x_M)=1/4097` gives `x_M in (1.220479662134011e-4,1.220479662151774e-4)`; `2c=1/4096>1/4097`, margin `1/16781312`.
8. **Extended label and model pair.** `e^13<10^6-1`, `e^14>10^6`, so the lower bound is `178>>2/137` for `M=10^6`; spectra `{0,3,5,6}` vs `{1,2,4,7}` have traces `14,14`, squares `70,70`, cubes `368` vs `416`; tight gaps `log(6/5)=0.182321556794...`, `log(7/4)=0.559615787935...`.
9. **Dependency graph.** Independently re-encoded 16 nodes; topological sort is acyclic; target not derivable from base/quoted nodes; the six named open leaves block every path; assuming all six makes the blueprint complete; model pair and extended-label counterexample are isolated with no reverse path to the target.

### New minor findings from this replication

- **Display defect D1 (consumer-contract console line 14, non-load-bearing):** the line prints `s_* = e^{x_*}-1 in (0.0027152496, 0.0027152496)`. Both endpoints come from the lower root bracket, so this is a rounded lower-bound value, not a containing interval; the true value is `s_*=0.002715251454291...`, about `1.85e-9` above the printed decimal. The check itself only asserts a weaker positive lower bound and passes; the report prose quotes the correct value. Fix by evaluating `exp` at both root bounds.
- **Display defect D2 (consumer-contract console line 39, non-load-bearing):** the line prints `log(7/4)=0.559598`, which is a truncated alternating-series lower bound from 24 terms, while exact `log(7/4)=0.559615787935...` and the report prose correctly prints `0.559616`. The inequality check is valid; only the detail string is misleading.
- **Check-robustness note R1 (non-mathematical):** several bracket checks are one-sided and do not assert `lo<=hi` or both-side containment. A single-line tamper changing only the lower `eta` bound exponent from `1/2055` to `1/2000` was MISSED (both original inequalities still held); mutating both bounds was CAUGHT. Outward interval construction makes this harmless in the published script, but adding `lo<=hi` and two-sided bracket assertions would harden future corruption tests.

---

## 3. Independent checks on strong results

- **Local single-link no-go:** independently corrected torus enumerator confirms for `d=2,3,4` at `L=4`: total `C(d,2)L^d`, incident `2(d-1)`, all pair-loop B-path unions have 6 distinct links and pairwise distinct edge sets; `d=4`: 1536 plaquettes, 6 incident, 1530 remaining, 15 loops, maximum remaining-plaquette intersection with a loop is 2 (misses at least 4). Formal series rederive `c0=1+x^2/2+x^4/12+...`, `c_{1/2}=x+x^3/3+...`, fusion through degree 8, `(1/2)(c_{1/2}/c0)^2=x^2/2-x^4/6+...`; with `x=beta/2` the leading coefficient is `beta^2/8`. Verdict `PROVED` local finite-torus actual-Wilson no-go / `COUNTEREXAMPLE` to single-plaquette Wilson closure; not continuum or mass gap.
- **Finite-data boundaries:** independently rebuilt exact rational matrices: K=1 positive definite symmetric pair `Tr=3`, `Tr^2=5` vs `13/2`; K=2 `H^T H=I_3`, both conjugated matrices strictly positive by Sylvester minors, traces `6,14` both and cubic trace `36` vs `11988/343` (absolute difference `360/343`); K=3 `H^T H=I_4`, both matrices strictly positive, traces `26,234,2366` both and fourth trace `25458` vs `24738` (difference `720`). Chebyshev `P_6(t)=t^6-6t^4+9t^2-2`, Haar windings `0,-1,0,0,0,0`, 4-atom seed sixth-winding difference `+1/2`, 3-atom measure moments `1,1,2,4` and sixth winding `-1`. Verdict `PASS` model-class; inherited text erratum persists (`2^(K+1)` should be `2^K`).
- **Even-cutoff range:** independent rational check of `(1/5)delta_2+(4/5)delta_{-1/2}` confirms `W_1=0`, `W_2=-1`, `W_3=3/2>1`; model-class verdict `PASS`.
- **New errata independently confirmed:** exact `eps_c=1.490298020173458819628...e-8` versus quoted `...892899e-8` differs by `1.094e-24`, a non-load-bearing string/float artifact; `x_*=0.002711571818314... != 2/137=0.01459854...`, `Phi_*(13/5000)=0.013389842534680...` and rational upper `0.014300116441...<2/137`, confirming the display-equality erratum; `(199/201)^100=0.367876375476>1/8` while `Delta_100 in (1.000008333458,1.000008333458)`, with `gamma_100=0.010000083335 -> 0`, confirming the rescaled-gap versus lattice-unit-gap quantifier erratum as a model-class counterexample.
- **One-box trace sharpness:** independent `0<K_0-a_*<1e-17` (about `1.85e-18`), `c=1/8192`, `L_0=c+c^2/2+c^3/6+c^4/24`; model-class transfer counterexample to the trace-only bridge; actual uniform-gap input remains `OPEN`.
- **Star-kernel certificates:** independently recomputed `G(y)=log(I1(2y)/y)=1/2 y^2-1/24 y^4+1/144 y^6-1/720 y^8+...` and leading connected cumulants `C2=4x^2-100/3 x^4+...`, `C4=-16x^4+640/3 x^6+...`, `C6=320x^6+...`; finite-torus local star kernel at finite canonical coupling, no continuum claim.
- **Repaired cutoff-scaling chain:** independent `1<Delta_N=N log((2N+1)/(2N-1))<=2N/(2N-1)` for `N=1..30`; abstract rational transfer theorem/counterexamples only; actual scaling limit, subsequential gap and nonzero variance inputs remain `OPEN`.
- **Clebsch-Gordan bridge refutation:** independent CG and U(1) marginal variances for all published witnesses: delta n=1 `1` vs `0`; delta n=2 `8/3` vs `0`; `p=(0,1,1)` `140/81` vs `1/2`; `p=(1,1)` `14/25` vs `1/2`; geometric `p_n=2^{-n}` `6093493/2265483` vs `1252/441` (sign flip). Verdict `PASS` one-plaquette spin model class; nonlocal intertwiner lemma remains `OPEN`.
- **Curvature and heat-bath ceilings:** rerun `60/0`; scope is actual finite-volume 4D SU(2) Wilson local curvature at the fully frustrated background and conditional single-link heat bath, not a global spectral gap; no independent reimplementation of the 64-dimensional scalar spectrum beyond the rerun.
- **Explicit coupling window:** rerun `34/0`; explicit finite-torus window `0<|beta|<=2/25` for the single-link closure no-go, with 10 corruption tests; no independent interval reimplementation beyond rerun.
- **Raw-link curvature and finite-group testbeds:** independent `lambda_min(beta)=2-6 beta`, `beta_c=1/3`, witnesses `-1` at `beta=1/2` and `-5/2` at `beta=3/4`, and Z2 count arrays sum to `2^17=131072` with flat sectors `4` and `8` and missing `k=22`; finite-torus local/2D-3D model-class verdict `PASS`.

---

## 4. Referee verdict table

| Result | Claimed label | Clean rerun | Independent check | Referee verdict and scope |
|---|---|---|---|---|
| Consumer contract | `PROVED` conditional + `COUNTEREXAMPLE` model + `OPEN` leaves | 45/0 | 86/0 clean-room; all constants, graph, counterexamples | **PASS** with display defects D1/D2 and robustness note R1; conditional consumer blueprint only |
| Single-link no-go | `PROVED` local + `COUNTEREXAMPLE` | 54/0 | incidence + series rederived | **PASS**; actual finite-torus `0<|beta|<eps`, not continuum |
| Finite-data boundaries | `PROVED` + `COUNTEREXAMPLE` model | 116/0 | K=1,2,3 matrices and moments rebuilt | **PASS**; inherited `2^(K+1)` text erratum |
| Cutoff-scaling blueprint | `PROVED` abstract + `COUNTEREXAMPLE` | 26/0 | shared constants only | **PASS** on rerun/scope; Q2 erratum confirmed; actual inputs `OPEN` |
| Seed moonshot | `PROVED`/`COUNTEREXAMPLE` model | 141/0 | Thue-Morse counts, moments, pair traces | **PASS**; dimension `2^K` erratum |
| One-box trace sharpness | `PROVED` model + `COUNTEREXAMPLE` | 9/0 | `K_0-a_*` bound | **PASS** model-class; does not touch actual Wilson |
| Star kernel | `PROVED` finite-torus local | 45/0 | `G` and `C2/C4/C6` series | **PASS** rerun/series; finite coupling/local only |
| Repaired chain | `PROVED` abstract + `COUNTEREXAMPLE` | 49/0 | `Delta_N` bounds `N<=30` | **PASS** model-class; actual inputs `OPEN` |
| CG bridge refutation | `COUNTEREXAMPLE` + `PROVED` obstruction | 40/0 | all variance witnesses exact | **PASS** one-plaquette model; not actual Wilson |
| Curvature/heat bath | `PROVED` local finite-volume | 60/0 | rerun only; scope audit | **PASS** rerun/scope; no global gap claim |
| Post-snapshot audit | `PASS-WITH-ERRATUM` audit | 67/0 | both errata confirmed exactly | **PASS**; two new non-load-bearing errata confirmed |
| Explicit coupling window | `PROVED` certified + `COUNTEREXAMPLE` | 34/0 | rerun only | **PASS** rerun/scope; local finite-torus `0<|beta|<=2/25` |
| Raw-link curvature/Z2 | `PROVED` local + certified model | 412/0 | threshold/witness/counts checked | **PASS** local/model-class; no continuum |
| Quantifier audit | `PROVED` audit + `ERRATUM` + model theorem | 52/0 | Q2 counterexample checked | **PASS**; erratum confirmed; abstract/model scope |
| Even-cutoff range | `PROVED` + `COUNTEREXAMPLE` model | 137/0 | r=2 witness checked | **PASS** model-class |
| Extended closure | no report at snapshot | - | not refereed | **NO VERDICT** |

---

## 5. Scope verdict and actual-Wilson status

No audited report promotes a toy, finite-dimensional, single-plaquette, 2D/3D, finite-torus-local or conditional result to an actual 4D SU(2) Wilson continuum existence, uniqueness, mass-gap or Clay theorem. The strongest actual-Wilson-facing results remain local finite-torus statements (single-link decimation, star kernel, curvature/conditional heat bath, raw-link curvature, explicit coupling window), while the one-box trace, repaired-chain, Clebsch-Gordan, quantifier and seed/finite-data results are model-class or abstract. The consumer contract keeps all six actual-Wilson leaves explicitly `OPEN`. **Actual 4D SU(2) Wilson existence, uniqueness, continuum limit, mass gap and Clay remain `OPEN`.**

---

## 6. Reproduce

The companion script is self-contained and reads no files. Run:

```
python3 c20_independent_referee.py > c20_independent_referee_output.txt
```

The output must end with `SUMMARY PASS=86 FAIL=0`. The tamper output file records `SUMMARY MUTATIONS=13 CAUGHT=13 MISSED=0`.

**Final status line:** all strongest audited results `PASS` within their stated scopes; the consumer contract independently replicated (86/0) with two minor console display defects and one robustness note; 13/13 tamper mutations caught when both bounds are mutated; the newest post-snapshot and quantifier errata independently confirmed; actual 4D SU(2) Wilson existence, mass gap and Clay remain `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
