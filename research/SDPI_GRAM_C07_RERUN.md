# Campaign C07 clean-room reproducibility rerun: SDPI Gram, optimized margins, and the Corollary 102 DAG

## Integrator card

| Field | Content |
|---|---|
| Exact claims / labels | **`PROVED` (independent exact rerun; 152 PASS / 0 FAIL):** all load-bearing Campaign C07 algebra/optimizer/DAG computations of the accepted prior-wave state are reproduced by a clean-room pure-stdlib implementation from the displayed formulas, not by importing author check modules: scalar extremizer and `C_B*=77/60`, non-scalar gap `6/245`, infinite thresholds `K_1^{*,ex,(1)} in (0.59417,0.59418)`, `K_1^{**,(2)} in (2.08344886,2.08344887)`, ratio in `(3.506,3.507)`, finite `p=1` thresholds `k=1..8` and `p=2` thresholds `k=1..10`, exact closed forms `K_1^{(2,2)}=2(sqrt73-5)/3` and `K_1^{(2,1)}=(sqrt33-3)/3`, benchmark rates `Phi_1=3/10, Phi_2=9/34, Phi_3=567/2210, Phi_4=1701/6682`, `Phi_inf in (0.253902435535564,0.253902435535574)`, conditional `K_1=1/16` calibrations (`63/130`, `3213/6682`, `255/514`, `52173/105370`), sharpened `Phi_max in (0.06324573184,0.06324573190)`, arbitrary-rate threshold `varpi0_* in (0.41665562094,0.41665562095)`, `h=1` exact rate law and `3-2sqrt2`, `h=2` cubic/threshold/universal rate, finite-vs-infinite counterexample at `K_1=11/5,k=2`, gap constants and ceiling, and the corrected 19-node acyclic DAG with open-leaf antichain and unique sink. **`NUMERICAL`:** 90-digit Decimal bisection independently recovers every reported bracket. **`ERRATUM` (new, non-load-bearing):** (i) the `h=2` subclaim of prior erratum X0-E1 is **refuted/withdrawn** (true `h=2 varpi0_*` is `0.4867253734..0.4867253758`, below the original upper bound `0.4867269559`, so the original `h=2` bracket is valid; the quoted `0.486726955912` is `1/(1+1.05454)` from a coarse endpoint); the infinite-horizon half of X0-E1 is confirmed; (ii) printed bracket `kappa_inf(0) in (0.520862215998,0.520862215999)` in the asymptotics report excludes the true `0.520862215997826...` (repaired outward: `(0.5208622159978,0.5208622159979)`); (iii) four printed 14-decimal benchmark gap upper endpoints and one printed `m_inf(0,5/8)` lower endpoint are rounded/truncated by `1.7e-15..3.4e-13` past the true values; repaired outward brackets certified. **`HYGIENE NOTE` (non-load-bearing):** two proof-text slips in the closing verdict's `Phi_max` bracket routine (a gamma tail bound understating the tail by `O(2^{-2L})` and a midpoint `eps` denominator `1+mid` instead of `1+a`) are repaired by a valid endpoint-interval method that confirms the same bracket. **`OPEN`:** actual 4D SU(2) Wilson `(M1)-(M4)`, all-tori `(H1)`, A' diagonal-limit/regularity/nontriviality package, and mass gap remain untouched. |
| Scope | Reproducibility/formalization of the Campaign C07 computation chain only: exact scalar-frontier algebra, exact rational/interval certification, 90-digit Decimal cross-check, DAG graph certificates, negative/corruption controls, and a runnable manifest with exact input hashes. No actual 4D SU(2) Wilson estimate, continuum mass-gap theorem, or existence claim is proved; no toy, finite-model, conditional, or scalar-frontier result is promoted to Wilson. |
| Constants | Clean-room certified intervals (exact Fraction, unless noted): `Phi_max in (0.06324573187179,0.06324573187184)`; `varpi0_* in (0.41665562094699,0.41665562094717)`; `K_1^{**,(2)} in (2.083448863991,2.083448863992)` (repaired `kappa_inf in (0.5208622159978,0.5208622159979)`); `K_1^{*,ex,(1)}=0.594173794563751903877...`; `Phi_inf^{(2)}(K_1=1) in (0.253902435535564130,0.253902435535564131)`; `K_1=1/16` calibrations `Phi_inf(0.47959348934495...), Phi_inf(0.49481867948289...)`; `h=2 true varpi0_* in (0.48672537340451,0.48672537577353)`; `h=2 universal rate in (0.1000883382,0.1000883392)`; `C_2(0)=0.981971633937...`, `4C_2=3.92788653575...`, `C_m(0,5/8)=1.319942228519...`; finite-benchmark gap values `m_*^{Cor102}: 0.0005196874876286 (k=1), 0.0004585477832017 (k=2)` and `m_*^{imp}: 0.0012687682803432 (k=1), 0.0011195014238323 (k=2)`; ceiling `8/(625e^2) < 61407/23338112 < log(3425/3416)`. |
| Files | `REPORT.md` (this report), `MANIFEST.json` (19 hashed input dependencies, 10 computations, computation dependency DAG, 6 findings, 4 hashed package artifacts), `rerun.py` (clean-room 152-check script), `verify_manifest.py` (manifest/hash/DAG verifier, 10 PASS / 0 FAIL), `build_manifest.py` (manifest builder), `run_all.sh` (single runnable entrypoint; verifies manifest, runs checks twice, compares byte-for-byte), `checks.log` (`SUMMARY PASS=152 FAIL=0`; identical on two consecutive runs). |
| One-line public summary | An independent clean-room rerun with a hashed runnable manifest confirms all 152 load-bearing Campaign C07 SDPI Gram/Cor. 102 computations, withdraws one false `h=2` erratum subclaim, records three last-digit display errata with repaired brackets, and leaves every actual-Wilson input open. |
| Opening exploited | Accepted prior-wave closing state for Campaign C07: the 109-check closing verdict certificate, the 126-check finite-horizon `n^{-2}` optimizer certificate, the 73-check corrected-DAG/arbitrary-coarse-rate certificate, the 115-check finite-horizon `Theta(4^{-k})` asymptotics report, and the seed sharp-SDPI chain reports/constants. Sibling campaign claims cover proof (L1), synthesis (L4), adversarial audit (L1/L4), bridge (L8), and external scouting; none packaged an independent clean rerun with a runnable manifest and exact dependency list. |
| Result / ledger item moved | Cross-cut formalization/reproducibility lane, moving C07-L2 (`K_0,K_1`/finite-horizon optimizer), C07-L3 (`n^{-2}` thresholds/fixed margin constants), and C07-L4 (Cor. 102 chain constants and DAG): all accepted algebraic/optimizer/DAG computations are independently re-certified `PROVED` with 152 PASS / 0 FAIL and packaged as a runnable, hash-locked rerun; erratum ledger is corrected (X0-E1 `h=2` subclaim withdrawn; display errata E-2, E-3a, E-3b recorded and repaired); all actual-Wilson leaves remain `OPEN`. |

---

## 0. Opening -> result -> ledger change

**Opening.** The accepted prior-wave Campaign C07 state rests on four modular in-house certificates plus seed chain reports: a closing verdict certificate (`S0`-`S6`, 109 PASS), a finite-horizon `n^{-2}` optimizer certificate (126 PASS), a corrected-DAG/arbitrary-coarse-rate certificate (73 PASS), and a `Theta(4^{-k})` asymptotics certificate (115 PASS). Each certificate was written by its own author and checked only by cross-rerunning author code or Chief spot checks; no single package offered a clean-room reimplementation from stated formulas, with a locked dependency list, hashed inputs, deterministic rerun, and negative controls.

**Result.** (1) A clean-room pure-stdlib implementation (`rerun.py`) written from the displayed theorem formulas and reported values reproduces 152 checks with 0 FAIL: exact algebra witnesses, infinite and finite thresholds, exact closed forms, benchmark tables and calibrations, sharpened `Phi_max`, arbitrary-`varpi0` optimizer, `h=1`/`h=2` laws, counterexample, gap/ceiling constants, the corrected 19-node DAG (with recomputed longest-path ranks), 90-digit Decimal bisection cross-checks, 8 corruption controls, and 2 certificate-hygiene checks. (2) A hashed manifest (`MANIFEST.json`) records 19 input files with exact byte counts and SHA-256, 10 computation modules and their input-level dependency references, an acyclic computation dependency graph, 4 package artifacts, and the 6 findings; `verify_manifest.py` passes 10/10. (3) The clean rerun produced three new numerical-display errata and one substantive erratum correction: **the `h=2` half of prior erratum X0-E1 is false and is withdrawn** (its quoted value came from the coarse root-bracket endpoint `m=1.05454`), while the infinite-horizon half of X0-E1 is confirmed; printed decimal brackets in the asymptotics report (`kappa_inf`, `m_inf`) and finite-benchmark gap brackets in the optimizer report are last-digit rounded/truncated and fail as strict rational enclosures, but their repaired outward brackets contain the certified intervals and no inequality, constant, or ledger conclusion changes.

**Ledger change.** C07-L2/L3/L4 computational evidence moves from "author-certified with cross-checks" to "independent clean-room re-certified (`PROVED` algebra + certified rational brackets) with a runnable hash-locked manifest"; the erratum ledger is corrected: X0-E1 infinite half stands, X0-E1 `h=2` half is withdrawn, display errata E-2/E-3a/E-3b are added with repaired brackets, hygiene note H-1 is recorded. Actual 4D SU(2) Wilson `(M1)-(M4)`, all-tori `(H1)`, A' and mass gap remain `OPEN`.

---

## 1. Runnable manifest and exact dependency list

The package is self-contained and uses only Python 3 standard library (`fractions`, `decimal`, `math`, `hashlib`, `json`, `os`, `sys`; no third-party dependencies, no network, no file reads in the check script).

**Single entrypoint:**

```sh
bash run_all.sh
```

(Run from the package directory; the script locates its own directory automatically.)

`run_all.sh` performs three steps: (i) `verify_manifest.py` verifies `MANIFEST.json` schema, runtime declaration, every input/artifact byte count and SHA-256, computation-to-input reference closure, and acyclicity of the computation dependency graph; (ii) `rerun.py` runs the clean-room checks and writes `checks.log`; (iii) `rerun.py` runs a second time to `checks.second.log` and requires byte-identical output (`cmp`), deleting the second file and printing the summary. On this package: manifest `PASS=10 FAIL=0`; rerun `SUMMARY PASS=152 FAIL=0`; two consecutive reruns byte-identical (size 11429 bytes).

**Exact input dependency list (19 files, each SHA-256-locked in `MANIFEST.json`):**

| Group | Inputs | Role |
|---|---|---|
| Campaign control (2, context) | C07 live ledger, C07 lane board | ledger items, close/refute criteria, reproducibility lane assignment |
| Prior-wave closing state (2) | prior-wave C07 dossier, prior-wave C07 ledger | accepted verdict card, constants, errata X0-E1, open leaves |
| Closing verdict certificate (3) | verdict report, `checks.py`, `checks.log` (109 PASS) | all closed-form claims, DAG S0-S6, repaired brackets, erratum X0-E1 |
| Finite-horizon optimizer (3) | optimizer report, `checks.py`, `checks.log` (126 PASS) | `n^{-2}` optimizer theorem, `k=1..10` table, counterexample, gap brackets |
| Corrected DAG / arbitrary rate (3) | corrected-DAG report, `checks.py`, `checks.log` (73 PASS) | 18-node DAG base, arbitrary-`varpi0` optimizer, `h=1`/`h=2` laws, ceiling |
| Finite-horizon asymptotics (2) | asymptotics report, `checks.log` (115 PASS) | `kappa_inf`, `C_2`, `C_rate`, interior `m_inf`/`C_m` brackets |
| Seed sharp-SDPI chain (4) | seed chain report + `checks.py` (69 PASS), seed finite-level optimizer report, seed hostile-audit report | extremizer, `K_1^{*,ex}`, `K_1^{**}`, `Phi_max`, quantifier repair, sharp-constant classes |

**Computations and their input dependencies (all listed in `MANIFEST.json`):** `S1_block_algebra` (6 checks), `S2_infinite_thresholds` (10), `S3_finite_thresholds` (32), `S4_benchmark_constants` (28), `S5_counterexample` (9), `S6_arbitrary_varpi0` (24), `S7_dag` (15), `S8_decimal_crosscheck` (18), `S9_corruption_controls` (8), `S10_hygiene_notes` (2). The computation dependency DAG is acyclic, with `S1` a root, numeric families feeding `S4`, `S5`, `S6`, `S8`, `S9`, `S10`, and `S7` feeding the corruption controls.

---

## 2. What was rerun independently

| Section | Independent method | Result |
|---|---|---|
| S1 block algebra | exact `Fraction` from the displayed `(A,C,D,B)` witnesses and closure formulas | scalar extremizer `(S,alpha,beta0,kappa,beta,deltaSq)=(81/1000,1,11/10,1/10,11/9,11/90)`, `C_B*=77/60`, Loewner determinant signs, `beta=2<8/3`, gap `6/245` - PASS |
| S2 infinite thresholds | exact partial sums with independent geometric tails `c*2^{-L}` (`p=1`) and `c/(3*4^L)` (`p=2`), `L=80` | `K_1^{*,ex,(1)} in (0.59417,0.59418)`, `K_1^{**,(2)} in (2.08344886,2.08344887)`, ratio in `(3.506,3.507)`, `n_0^2` scaling, threshold positioning - PASS; repaired `kappa_inf` bracket and display erratum E-2 PASS |
| S3 finite thresholds | exact finite sums `sum_{j<k} c/(p^j+c)` at reported endpoints; algebraic closed-form brackets | `K_1^{(k,1)}` `k=1..8`, `K_1^{(k,2)}` `k=1..10`, exact `k=1` values `2,4`, `2(sqrt73-5)/3`, `(sqrt33-3)/3`, strict monotonicity and termwise separation - PASS |
| S4 benchmark constants | exact rational products for finite `Phi_k`; valid tail bound for infinite product; exact `e` series bracket; gap formulas | `Phi_1=3/10, Phi_2=9/34, Phi_3=567/2210, Phi_4=1701/6682`, `Phi_inf` bracket, calibration fractions, sharpened `Phi_max in (0.06324573184,0.06324573190)` via clean-room interval `(0.06324573187179,0.06324573187184)`, gap/ceiling/Smith thresholds - PASS; repaired gap brackets and display erratum E-3a PASS |
| S5 counterexample | exact rational evaluation and rigorous series tail for `q_inf` | `q_2^{(2)}(1)=2684/2821<1`, `Phi_2(1)=621/5642`, `Phi_2(129/125)<621/5642`, drop `>1.15e-4`, infinite root in `(1.033,1.034)`, p=1/p=2 contrast - PASS |
| S6 arbitrary `varpi0` | exact rational `q` brackets at refined endpoints, cubic sign/derivative check, exact `h=1` rate identities | `m_root in (1.400063625031,1.400063625032)`, `varpi0_* in (0.41665562094,0.41665562095)`, infinite half of X0-E1 confirmed, `h=1` law, `h=2` cubic/threshold/universal rate, boundary rates, `K_1=0` degenerate case - PASS; X0-E1 `h=2` subclaim refuted PASS |
| S7 DAG | independent recomputation of longest-path ranks, Kahn topological sort, sink/reachability/antichain/open-ancestor checks, spurious-edge witness | 19 nodes, rank table recomputed, Kahn visits 19, unique sink, open-leaf antichain, every consumer has open ancestor, finite-`p=2` parent rule, witness `C_B**=661`, legacy 11-node DAG acyclic - PASS |
| S8 Decimal cross-check | second method: 90-digit `Decimal` bisection on independently coded series/derivatives | recovers all thresholds inside reported/repaired brackets, closed forms to `<1e-35`, `m_root`, `varpi0_*`, `Phi_max`, `h=1/h=2`, `C_2`, `m_inf(5/8)`, `C_m` - PASS; confirms E-2/E-3b |
| S9 corruption controls | mutate brackets, shifted finite threshold, Phi upper bound, root bracket, witness factor, truncated upper bound, non-strict Phi table | all 8 mutated claims rejected - PASS |
| S10 hygiene notes | arithmetic checks of the two proof-text slips and valid replacement method | tail-bound and midpoint slips documented; repaired endpoint method confirms `Phi_max` bracket - PASS |

---

## 3. Findings: errata, erratum-to-erratum, and hygiene notes

### 3.1 X0-E1 infinite-horizon half confirmed; `h=2` half refuted and withdrawn

Prior erratum X0-E1 stated that both printed upper bounds in the corrected-DAG/arbitrary-rate report are truncated: `varpi0_* < 0.4166556209` (infinite horizon `p=1`) and `varpi0_* < 0.4867269559` (`h=2`), quoting true values `0.416655620947...` and `0.486726955912...`.

- **Infinite horizon confirmed.** Exact refined-root brackets give `m_root in (1.400063625031,1.400063625032)` and `varpi0_*=1/(1+m_root) in (0.41665562094699,0.41665562094717)`, which exceeds `0.4166556209`; the printed upper bound fails as an exact rational enclosure. The repaired bracket `(0.41665562094,0.41665562095)` is certified.
- **`h=2` subclaim refuted.** The `h=2` optimizer solves `q_2(m)=1`, equivalently `8m^3-7m-2=0`, with root `m_root in (1.05454667,1.05454668)`; `P(1.05454667)<0<P(1.05454668)` and `P'(m)>0` there. Therefore `varpi0_*=1/(1+m_root)` lies in `(0.48672537340451,0.48672537577353)`, strictly **below** `0.4867269559`. Hence the corrected-DAG report's original `h=2` bracket `(0.4867245868,0.4867269559)` is valid and is **not** refuted. The value `0.486726955912...` cited by X0-E1 equals `1/(1+1.05454)` - i.e. `1/(1+m)` at the coarse root-bracket lower endpoint `m=1.05454` from the earlier report, not at the refined root. The repaired wider bracket `(0.4867245868,0.4867270)` also contains the true interval. **No `h=2` numerical conclusion changes; the `h=2` half of X0-E1 is withdrawn as an erratum-to-erratum.** The checks-log line in the closing verdict only verified membership in the original bracket, not its refutation, so its PASS was correct.

### 3.2 Display erratum E-2: asymptotics `kappa_inf(0)` printed bracket

The asymptotics report prints `kappa_inf(0) in (0.520862215998,0.520862215999)` (and the checks log prints both endpoints as `0.520862215998`). The true root is `0.520862215997826366...`; the lower printed endpoint is above it by `1.7e-13`, so the printed bracket excludes the true value as an exact rational enclosure. This is a 12-decimal display-rounding artifact (internal exact brackets are valid). Repaired outward bracket: `kappa_inf(0) in (0.5208622159978,0.5208622159979)`. The same report's `K_1^{**}=4*kappa_inf` bracket `(2.08344886399,2.08344886400)` and `C_2(0)` bracket `(0.981971633,0.981971635)` are valid; our Decimal cross-check gives `K_1^{**}=2.083448863991305...` and `C_2(0)=0.981971633937...`. The `Theta(4^{-k})` convergence law is unaffected.

### 3.3 Display erratum E-3a: finite-benchmark gap brackets

Using exact `Phi_1=3/10`, `Phi_2=9/34`, exact `e` bracket (`N=40`), and `m_*^{Cor102}=16 Phi/(625e^2 ell)`, `m_*^{imp}=Phi/(16e^2 ell)` with `ell=2`:

| Case | `m_*^{Cor102}` certified | `m_*^{imp}` certified | Printed 14-decimal upper endpoint |
|---|---:|---:|---|
| `k=1` | `0.00051968748762859...` | `0.00126876828034324...` | `0.00051968748762`, `0.00126876828034` |
| `k=2` | `0.000458547783201699...` | `0.00111950142383227...` | `0.00045854778320`, `0.00111950142383` |

All four printed upper endpoints are rounded/truncated below the true values by `1.7e-15..8.6e-15`; the optimizer report's card upper bound `1.26876828e-3` for `k=1 m_*^{imp}` is also below the true value by `3.4e-13`. Repaired outward brackets (one unit in the last printed digit) contain the certified intervals; positivity of all gaps and the exact ratio `m_*^{imp}/m_*^{Cor102}=625/256` are unaffected.

### 3.4 Display erratum E-3b: asymptotics interior `m_inf(0,5/8)` bracket

The asymptotics report prints `m_inf(0,5/8) in (1.1156424729,1.1156424730)`. The true root is `1.115642472866056...`; the lower printed endpoint exceeds it by `3.4e-11`, so the printed bracket excludes the true value as an exact enclosure. Repaired outward bracket: `(1.1156424728,1.1156424730)`. The `C_m` bracket `(1.319942228,1.319942229)` is valid; our Decimal computation gives `C_m=1.319942228519...`.

### 3.5 Hygiene note H-1: closing verdict `Phi_max` bracket routine

The closing verdict's `gamma_bench_bracket` used a tail log bound `S = r*2^{-(L+1)}` for a product whose omitted tail starts at denominator `2^{L+2}-1`. Termwise `1/(2^j-1) > 2^{-j}`, so the true tail log strictly exceeds `r*2^{-(L+1)}`; the excess is about `(4/3) r 2^{-2L-4}` (at `L=45`, `~8.6e-29`). The routine's derivative-rounding correction `eps = qmax*(b-a)/(2*(1+mid))` also divides by `1+mid` rather than the valid lower denominator `1+a`, making `eps` smaller by a relative `~1.8e-12` (absolute effect `~1e-24`). Both are non-load-bearing proof-text slips. The clean-room rerun uses the valid bound `S=r*2^{-L}` and the endpoint-interval method `Phi in [1/((1+b)Gamma_hi(a)), 1/((1+a)Gamma_lo(b))]`, obtaining `Phi_max in (0.06324573187179,0.06324573187184)`, inside the reported sharpened bracket `(0.06324573184,0.06324573190)`. No constant or ledger conclusion changes.

---

## 4. Scope, labels, and open Wilson leaves

All checks are exact algebra, exact rational/interval certificates, or independent high-precision numerical cross-checks of scalar-frontier optimizer and DAG statements. No claim here is an actual 4D SU(2) Wilson theorem. The following remain `OPEN` exactly as in the accepted campaign state: all-`f` level-uniform actual-Wilson `(M1)` `beta0<=1+K0/n`, `(M2)` `kappa<=K1/n` or `K1/n^2`, `(M3)` fixed margin `alpha<=1+a` with `a>=0` uniform, `(M4)` uniformity on intermediate non-Wilson laws, all-tori coarse `(H1)`, A' diagonal-limit/nontriviality/regularity, and mass gap / continuum existence. Labels used: `PROVED` for exact algebra, exact rational inequalities, and the verified DAG certificate; `NUMERICAL` for decimal displays and Decimal bisection cross-checks; `ERRATUM` for E-2, E-3a, E-3b and the withdrawn `h=2` subclaim of X0-E1; `HYGIENE NOTE` for H-1; `OPEN` for all actual-Wilson leaves.

---

## 5. Credits and reproducibility

All code in this package is original pure-stdlib work written for this reproducibility task; no author check module is imported or executed by `rerun.py`, and no external or unlicensed material was copied. Inputs credited through the campaign ledger are the seed sharp-SDPI reports and the prior-wave closing verdict, finite-horizon optimizer, corrected-DAG/arbitrary-rate optimizer, and asymptotics reports; their exact paths, byte sizes, and SHA-256 hashes are recorded in `MANIFEST.json`. Reproduce with `bash run_all.sh` (or equivalently `python3 verify_manifest.py && python3 rerun.py`). Expected output: manifest `PASS=10 FAIL=0`, rerun `SUMMARY PASS=152 FAIL=0`, and byte-identical logs on consecutive runs.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
