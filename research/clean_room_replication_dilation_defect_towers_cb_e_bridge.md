# Independent replication and referee audit: dilation defect, positive towers, CB0/CB1 boundaries, and the E bridge

## Integrator card

- **Exact claims and labels.**
  1. **Independent clean-room replication (`PROVED`, exact computation/rational-interval arithmetic).** A fresh pure-stdlib check suite, written from the mathematical definitions rather than copied from campaign code, reproduces the campaign's load-bearing exact constants and the headline results of the strongest current-wave reports: defect envelope `H(eps)/q^4`, finite-horizon `(J+1)/q^4`, power constants `1/(q^4-q^p)` and `q^4+q^p` (`q=2,3`), log threshold `b>1` with `zeta(b)/16`, positive non-uniformity tower `1/16`, constant-family `(R_0)=/>E` witness, disjoint-orbit `E=/> (R_0)` witness, sparse-subsequence witness, coexistence constant `R=1-log cosh 1` and admissible refuting weight `K(w)=1/8`, two-state pressure and `C_D^*=11.3249103441...`, CB1 constants `eps_c, g(x), 1/4097, 1/16781312`, and the exact `1027/1028` phase margin. **Result: 3166 PASS / 0 FAIL.**
  2. **Sharp direct-`E` cutoff and envelope-class optimality (`PASS`, `PROVED`/`CERTIFIED` in the KP-envelope class).** Independent root finding reproduces all 12 certified `x_E(lambda)` values and margins against the inherited sufficient cutoff, the critical values `x_m`, `psi_max`, `lambda_c`, `lambda_4`, the exact coefficient erratum `16(1+e^{-x})<=17 iff x>=log 16`, the sharpness family attaining `D=4096 lambda psi(x)`, the exact response supremum, and the integer cutoffs `7,6,3` versus inherited `8,7,4`. The 28 certificates verify (28/28 PASS) and all 44 corruption mutations are rejected.
  3. **Gaussian-model separator (`PASS`, `PROVED` in the Gaussian class).** Independent exact determinant recurrences, canonical identities, monotonicity of `A(beta,S)`, the universal bound `D<=1/2 log(1+2y)`, explicit `(R_p)` constants for `p>0`, and the endpoint `(R_0)` failure at `S_K=3^{ceil(K^2/4)}` (computed `D_K>0.4` for `K=1..8`, limiting values `0.4192803192...` for even `K` and `1.9944920232...` for odd `K`) are all confirmed. The model is a one-dimensional chain with `S^4` sites and is not a four-dimensional gauge or Wilson measure.
  4. **Mixed power-log two-weight theorem (`PASS`, `PROVED` operator theory).** For `w_{p,b}(S)=S^p/[log_2(2S)]^b`, `alpha=2^{p-4}`, independent checks confirm: for `0<=p<4`, `K_p(c,b)<infinity` iff `c<=b`, `K_p(c,b)<=1/(16-2^p)`, and `K_p(b,b)=1/(16-2^p)` approached as `L->infinity`; for `p=4`, `K_4(c,b)<infinity` iff `b>1` and `c<=b-1`, with exact norm `zeta(b)/16`; the `c=0` polylog row decreases in `L` and stays below the boundary constant; `p>4` diverges; the converse norm at `c=b` is `16+2^p` with exact round-trip constants `17/15, 9/7, 5/3, 3`.
  5. **Sharp endpoint towers and monotone defect bound (`PASS`, `PROVED`, abstract positive-partition class).** The two-parameter anchor-bump tower `S_K=3^K`, `x_K=3^{-gamma K}`, `A_K=C S_K^{p_*} x_K`, `u_K(2^j S_K)=A_K 2^{4j}` (`j<=0`), `0` (`j>=1`), satisfies `T u_K=16 A_K 1_{S=S_K}` exactly for sampled integer `gamma in {1,2,4}`, `p_* in {0,1,2,3,4}`, `C in {1/4,1,2}`, `K=1,2,4`; anchor ratios equal `C 3^{(p_*-p)K}`; quartic ratios decay as `C 3^{(p_*-4-gamma)K}`; the horizon extremizer ratio is `1/16` with a full simplex of extremizers and strict saturation lowers it; the monotone bound `|D_N-D_K|<=16 C_4 S^4 x_K` and its sharpness `16` are confirmed, as is `15 log 2>2/137` for the two-state endpoint separation.
  6. **CB0 support criterion, gap-multiplicity purity, and mixed budget (`PASS`, `PROVED` in the abstract positive-partition/positive-transfer class).** Independent checks confirm the zero-action criterion `B union 2B != N` with the cofinite witness `B={n>=2}` (`D_N(S)=0` on `B`, `D_N(1)` alternating `0,1`, `(R_0)` failing for every finite constant), the protected case `B union 2B=N`, the `D`-only ancestor chain for `B=N\{2}`, `Psi_M(y)=2log(1+My)-log(1+My^2)` with `Psi_2(e^{-10})`, `Psi_3(e^{-10})`, failure of the sharp CB1 condition at `M=2`, rank-one witness `y_f=1/8190`, mixed budget `C_max=2 delta-eps_c+log(1+eta)` with `C_max(S=x,eta=0)<0` and `C_max(S=x,eta=10^{-8})` in `(9.996e-9,9.998e-9)`, and the literal `(UCA)` counterexample `256 log(1.01)>2/137` with common-activity `D=0`.
  7. **Log-defect-to-`E` bridge, CB1 margin allocation, and route separations (`PASS`, `PROVED-CONDITIONAL`/`PROVED` algebra).** The bridge proof, sharpness family, cutoff certificate `2^57<137^10<=2^76`, subsumption `S^p<=c_p^*(b) w_b(S)`, CB1 minimum reserve `eps_c/2` at `C=0`, old-budget failure witness `eps_*=C=10^{-9}`, alternating `TRS_2` model, constant-shift `AR0_2BOX=/>REF` model, and gap-only counterexample are all reproduced. The consumer hypergraph's own 143 checks pass; independent replication here covers the theorem/constants and the named countermodels, not a full re-enumeration of all 68 nodes and 45 hyperedges.
- **Concrete errata issued.**
  - **Confirmed inherited display-formula erratum.** The closed form `c_p^*(b)=max(1, 2^q e^{-b}[b/(q ln2)]^b)` is false for `b<q ln2`; at `(p,b)=(0,1)` it returns `2.12295...` while the true supremum is `1`. Correct piecewise form: `1` for `b<=q ln2`, and `2^q e^{-b}[b/(q ln2)]^b` for `b>q ln2`. The later current-wave reports already use the correct piecewise branch.
  - **Confirmed precision-only erratum.** `c_0^*(3)=1.009122626436234899...` and `c_3^*(1)=1.061475690846085977...`; the previously printed brackets had lower endpoints above the true values at the 15th decimal. Widened brackets are `[1.009122626436234,1.009122626436235]` and `[1.061475690846085,1.061475690846086]`.
  - **Minor display note on the disjoint-profile paragraph of the cutoff report.** The sentence "(R_0^D) would require `1<=17 C_0 3^{-k}`" conflates the new report's own constant `C_0^D` with the round-trip constant `17 C_0` induced from `(R_0)`. The direct requirement for `(R_0^D)` with constant `C_0^D` is `1<=C_0^D 3^{-k}`; it fails for every finite `C_0^D` since `3^k->infinity`. The certified witnesses `3^k>17C_0` still refute the induced constant, and all conclusions are unchanged.
  - **Notation note on the CB1 mixed-budget corollary.** In the integrator-card phrase "`delta` at `S=x`", `S=x` denotes the terminal trace-sum bound `S=e^{x-delta}-1`, not the X-form margin `delta=x`. The report body correctly evaluates `C_max` at `S=x` (where `delta=x-log(1+x)`); independent computation confirms the stated `C_max(S=x,0)<0` and `C_max(S=x,10^{-8})` values. No mathematical conclusion changes.
- **Scope.** Every replicated statement is exact weighted-sequence operator algebra, exact rational-interval computation, explicit abstract positive-partition/positive-transfer countermodel, or an exact one-dimensional Gaussian partition family. **No actual 4D SU(2) Wilson estimate** (`(R_p)` with `p<4`, log-defect `b>1`, `(UPT)`, `(R_0)`, `(CB0)/(CB1)`, `(UCA)`, the fixed-box seed `E`, or the mass gap) is proved or refuted; all such targets remain **`OPEN`**. No Clay-level claim is made.
- **Constants certified.** `H(eps)/q^4`; `(J+1)/q^4`; `1/(q^4-q^p)` and `q^4+q^p` (`1/15,1/14,1/12,1/8` and `17,18,20,24` at `q=2`; `1/80,1/78,1/72,1/54` and `82,84,90,108` at `q=3`); `17/15,9/7,5/3,3`; `zeta(2)/16, zeta(3)/16, zeta(4)/16`; `2/137`, `2/2055`, `2/2329`; `R=1-log cosh 1 in (0.566219,0.566220)`; `K(w)=1/8`; `C_D^*=11.3249103441...`; `1/4097`, `1/8192`, `1/16781312`, `4093/274945015808`; `eps_c=1.4902980201734588...e-8`, `g(x)=2x-eps_c`, slack `4.46871162...e-8`; `x_m in (3.92395,3.92396)`, `psi_max in [4.7779678725,4.7780165784]`, `lambda_c`, `lambda_4`, and 12 `x_E(lambda)` roots; `x_E(1)=25.499186038...`, `x_safe(1)>35.133058`; cutoff samples `7,6,3` vs `8,7,4`; `2^57<137^10<=2^76`; `1027<q<1028`, margins `1.152297e-9` and `1.419286e-5`; `15 log 2=10.3972...>2/137`; `256 log(1.01)=2.5472847...>2/137`; `Psi_2(e^{-10})=1.8158735263e-4`, `Psi_3(e^{-10})=2.7237484642e-4`.
- **Files.** `REPORT.md` (this file); `checks.py` (pure Python 3 standard library, deterministic, reads only campaign artifacts for the optional certificate count and sibling log-tail audit); `checks.log`.
- **One-line public summary.** A clean-room replication confirms the campaign's operator, tower, Gaussian-separator, CB1/CB0, sharp-cutoff, and log-defect-to-E bridge results, certifies 3166 independent checks with zero failures, and records only display-level errata with all actual four-dimensional Wilson targets still open.
- **Opening exploited.** The completed current-wave reports on the sharp direct-E cutoff, the Gaussian separator, the mixed power-log two-weight theorem, the sharp endpoint-tower family, the exact CB0/CB1 boundary theorems, and the log-defect-to-E bridge, together with the inherited seed operator constants they consume.
- **Ledger item moved.** Cross-cutting independent PASS/ERRATUM/scope verdicts across the dilation-defect, positive-tower, CB0/CB1, and E-bridge ledger rows; no ledger row's actual-Wilson status changes (all remain `OPEN`).

---

## 1. Method

Two independent passes were made.

1. **Clean-room reimplementation from definitions.** The check script was written from the displayed definitions and theorem statements without copying or importing any campaign code. All algebraic identities use exact `Fraction` arithmetic; transcendental inequalities use outward rational bounds for `exp` and `log` (Taylor/atanh series with explicit geometric or alternating remainders), and `Decimal` at 100-digit precision only for non-rational roots and extremal brackets with margins far above the precision. The script has nine sections and **3166 PASS / 0 FAIL**.
2. **Artifact replay.** Each available current-wave check suite was executed from its own directory and its verdict line compared with its recorded log: sharp-cutoff certificate verifier **28/28 PASS**, its corruption suite **44/44 rejected**, mixed power-log suite **561 PASS / 0 FAIL**, Gaussian separator suite **432 PASS / 0 FAIL**, endpoint-tower suite **32132 PASS / 0 FAIL**, CB0/CB1 boundary suite **64 PASS / 0 FAIL**, and log-defect/bridge suite **143 PASS / 0 FAIL**. These replays establish determinism of the authors' suites; the independent verdicts rest on the clean-room script and the statement audits below.

## 2. Verdict table

| Target | Claim audited | Independent result | Verdict / label |
|---|---|---|---|
| Core envelope and power/log constants | `H(eps)/q^4`; `(J+1)/q^4`; `1/(q^4-q^p)`; `q^4+q^p`; `zeta(b)/16`; `b>1`; harmonic bound; `b=2` witness | Exact finite-horizon inverse identities, extremal horizon gain, exact power tails, exact eta brackets for `zeta(2,3,4)/16`, harmonic block grouping, positive `b=2` identity and divergence | PASS (`PROVED` operator algebra) |
| Positive non-uniformity tower and bridge witnesses | `1/16` residual ratio; defect ratio `1/(K+2)`; all `(R_p)`, `p<4`, and log bounds fail; `(R_0)=/>E`; `E=/> (R_0)`; sparse subsequence | Exact tower identities `K=1..6`, ratio formulas, constant-family `D=15c`, disjoint `3^k` and sparse `2^j` profiles, exact fraction checks | PASS (`PROVED` algebra / `COUNTEREXAMPLE` abstract) |
| Coexistence and two-state towers | `R=1-log cosh 1`; refuting weight `K=1/8`; two-state pressure `F_0+2x`; `C_D^*` | High-precision bracket `0.566219<R<0.566220`; exact geometric weight ratios and partial sums to `1/8`; exact pressure/canonical-excess identity; independent maximizer bracket `11.3249<C_D^*<11.3250` at `y_*` | PASS; `C_D^*` bracket `NUMERICAL` |
| CB1 budgets and phase boundary | `eps_c`; `g(x)`; budgets; `1027<q<1028`; `D(1027)>2/137>D(1028)` | Independent rational intervals for `eps_c`, `g(x)`, slack; exact budget fractions; rational `exp`/`log` bounds for `q` and both margins | PASS (`PROVED` exact arithmetic) |
| Sharp direct-`E` cutoff and optimality | `psi` derivative/shape; 12 roots `x_E(lambda)`; `x_m`, `psi_max`, `lambda_c`, `lambda_4`; coefficient erratum; optimality family; response supremum; cutoff samples | Independent bisection reproduces all 12 roots within `2e-9`, critical brackets and all response values; exact optimality identity `D=4096 lambda psi(x)`; independent `x_safe` margins and integer cutoffs; 28 certificates and 44 corruptions replayed | PASS (`PROVED`/`CERTIFIED` KP-envelope class); minor display note E3 |
| Gaussian separator | Exact determinant; pressure; canonical excess; `(R_p)` for all `p>0`; `(R_0)` fails with `p_*=0` | Exact determinant recurrence and closed form; canonical identity to 100 digits; monotonicity and universal bound; explicit constants and sample ratios; endpoint values `K=1..8`, limits and defect increments | PASS (`PROVED` Gaussian class); scope: 1D chain of `S^4` sites, not 4D Wilson |
| Mixed power-log two-weight theorem | `K_p(c,b)` classification; `c=0` polylog; `p=4` one-log loss; converse norm and round trip; `c_p^*` table | Exact boundary rows, approach as `n->infinity`, decreasing `c=0` rows, divergence `c>b` and `p>4`, exact `zeta(b)/16` scale, converse `16+2^p` and round-trip constants; `c_p^*` erratum confirmed | PASS (`PROVED` operator theory); errata E1/E2 |
| Sharp endpoint towers and monotone bound | Two-parameter anchor tower; sharp constants `C`, `16C`; vanishing quartic ratios; horizon extremizers; `16 C_4` bound and `C_D^*<16`; `E` separation | Exact `T u_K=16 A_K 1_{S_K}` and ratio formulas for gridded `gamma,p_*,C,K`; horizon simplex and strict-saturation checks; monotone defect sample; `15 log 2>2/137` | PASS (`PROVED`/`COUNTEREXAMPLE` abstract positive-partition class) |
| CB0 support, gap-multiplicity purity, mixed budget, UCA | Zero-action criterion `B union 2B!=N`; cofinite witness; `D`-only ancestor chain; `Psi_M(y)`; CB1 failure at `M=2`; `C_max`; UCA | Exact alternating cofinite witness and `(R_0)` failure; protected `B=N\{2}` and ancestor chain; `Psi_2`, `Psi_3`, old-criterion pass, sharp failure, rank-one witness; exact `C_max` brackets; exact UCA lower bound and common-activity cancellation | PASS (`PROVED`/`COUNTEREXAMPLE` abstract); notation note E4 |
| Log-defect-to-`E` bridge and route separations | Bridge theorem; cutoff `K0=4`; CB1 margin allocation; old-budget witness; alternating `TRS_2` model; shift model; gap-only counterexample | Exact sharpness-family algebra, `2^57<137^10<=2^76`, subsumption sample, minimum reserve `eps_c/2`, rational `eps_*=10^{-9}`, alternating/constant/gap models; key reachability edges cited in report checked; full hypergraph replay counted in authors' 143 checks | PASS (`PROVED-CONDITIONAL`/`PROVED` algebra; graph enumeration not fully re-derived here) |
| Actual 4D SU(2) Wilson targets | `(R_p)` p<4, log-defect b>1, `(UPT)`, `(R_0)`, `(CB0)/(CB1)/(UCA)`, `E`, mass gap | No actual-Wilson input exists in any audited artifact | `OPEN` (unchanged) |

## 3. Errata and qualifications

### E1. Inherited display formula for `c_p^*(b)` (confirmed; `ERRATUM` of formula only)

For `q=4-p`, the maximum of `S^{-q}[log_2(2S)]^b` over `S>=1` is `1` when `b<=q ln 2`, and `2^q e^{-b}[b/(q ln 2)]^b` when `b>q ln 2`. Taking the `max(1, ...)` of the two formulas is incorrect for `b<q ln 2` because the second entry can exceed `1` even though its stationary point lies at `v_*=b/q-ln 2<0` outside the domain. Witness: `(p,b)=(0,1)` gives `2^4 e^{-1}/(4 ln 2)=2.12295...` while the true supremum is `1`. The correct piecewise function is already used in the current-wave mixed-theorem report and the bridge report; no inequality in the chain changes because the `max` form is a valid non-sharp upper bound.

### E2. Precision of the printed sample brackets (confirmed; `ERRATUM` display only)

The exact values are `c_0^*(3)=1.009122626436234899...` and `c_3^*(1)=1.061475690846085977...`. The earlier brackets `[1.009122626436235,1.009122626436236]` and `[1.061475690846086,1.061475690846087]` round the lower endpoints above these values. Use `[1.009122626436234,1.009122626436235]` and `[1.061475690846085,1.061475690846086]`. Formula and constants are unchanged.

### E3. Disjoint-profile paragraph: round-trip constant versus own constant (minor display note; `PROVED` conclusion)

In the disjoint `3^k` profile, `(R_0)` would require `1/16<=C_0 3^{-k}` and `(R_0^D)` with its own constant `C_0^D` would require `1<=C_0^D 3^{-k}`. The printed phrase `1<=17 C_0 3^{-k}` instead uses the induced round-trip constant `17C_0` from `(R_0)`. The certified witnesses `3^k>17C_0` do refute that induced constant, and the stronger direct failure for every finite `C_0^D` follows immediately since `1/(S^0 x_k)=3^k->infinity`. No conclusion or constant in the report changes.

### E4. CB1 mixed-budget notation "`delta` at `S=x`" (notation note; `PROVED` conclusion)

In the integrator card, "`delta` at `S=x`" is shorthand for evaluating the mixed theorem at terminal trace bound `S=x` (equivalently `X_c<=log(1+x)`, i.e. `delta=x-log(1+x)`), not for the X-form boundary `delta=x`. The report body uses `S=e^{x-delta}-1` and evaluates correctly; independent rational-interval checks confirm `C_max(S=x,0) in (-3.04e-12,-3.02e-12)<0` and `C_max(S=x,10^{-8}) in (9.996e-9,9.998e-9)`, and the rank-one boundary `C_max(0,S^2)=0` exactly.

## 4. Scope audit and non-claims

- The sharp cutoff and its sharpness theorem are exact for the inherited KP finite-size envelope with dimensionless `lambda=K(a,theta)/a^4`; they are not optimality statements about actual Wilson partition functions, and `K(a,theta)` is unspecified.
- The Gaussian separator is a solvable one-dimensional Dirichlet Gaussian chain of length `S^4`; it shows Gaussianity, exact pressure, finite range, and per-depth analyticity do not supply the uniform endpoint response bound, but it is not a four-dimensional local gauge measure and does not bear on actual Wilson bounds.
- All endpoint towers, coexistence models, CB0/CB1 witnesses, and route countermodels are abstract positive-partition/positive-transfer families. None is a Wilson measure.
- The consumer hypergraph claims are conditional graph algebra; this audit independently reproduced the theorem, constants, and route countermodels, and replayed the authors' 143-check suite, but did not rebuild the 68-node/45-edge graph from scratch.
- Every actual 4D SU(2) Wilson `(R_p)` `p<4`, `(L_b^D)` `b>1`, `(UPT)`, `(R_0)`, `(CB0)/(CB1)/(UCA)`, fixed-box seed `E`, and mass-gap statement remains `OPEN`.

## 5. Reproducibility and recorded counts

Run in the report's directory:

```sh
python3 checks.py > checks.log
tail -1 checks.log   # SUMMARY: PASS=3166 FAIL=0
```

Clean-room section coverage:

- **S1** envelope, finite-horizon matrix inverse, power/log constants, positive tower, bridge and disjoint-profile witnesses, coexistence weight, two-state bracket.
- **S2** `eps_c`, `g(x)`, budgets, CB1 margin algebra, exact `1027/1028` phase boundary.
- **S3** sharp direct-`E` cutoff roots, critical brackets, coefficient erratum, optimality family, response sup, cutoff samples, certificate count.
- **S4** Gaussian determinant/canonical identities, universal bounds, `(R_p)` constants, endpoint failure and limits.
- **S5** mixed power-log two-weight boundary, `c=0` polylog rows, `p=4` threshold, `p>4` divergence, converse norm and round trip.
- **S6** log-defect-to-`E` sharpness and cutoff certificate, `c_p^*` erratum, CB1 margin witness, route countermodels.
- **S7** recorded sibling-log tails (non-trust-bearing).
- **S8** sharp endpoint-tower identities and ratios, horizon extremizers, monotone defect bound, two-state endpoint separation.
- **S9** CB0 support witnesses, gap-multiplicity purity, mixed budget, UCA counterexample.

Artifact replay:

| Suite | Recorded | Independent rerun | Result |
|---|---:|---:|---|
| Sharp-cutoff certificate verifier | 28/28 PASS | 28/28 PASS | PASS |
| Sharp-cutoff corruption suite | 44/44 rejected | 44/44 rejected | PASS |
| Mixed power-log suite | 561 PASS / 0 FAIL | 561 PASS / 0 FAIL | PASS |
| Gaussian separator suite | 432 PASS / 0 FAIL | 432 PASS / 0 FAIL | PASS |
| Endpoint-tower suite | 32132 PASS / 0 FAIL | 32132 PASS / 0 FAIL | PASS |
| CB0/CB1 boundary suite | 64 PASS / 0 FAIL | 64 PASS / 0 FAIL | PASS |
| Log-defect/bridge suite | 143 PASS / 0 FAIL | 143 PASS / 0 FAIL | PASS |
| This clean-room audit | 3166 PASS / 0 FAIL | 3166 PASS / 0 FAIL | PASS |

## 6. Ledger status change

| Ledger area | Status change from this audit | Evidence | Scope |
|---|---|---|---|
| Mixed power-log defect inversion | Independent PASS for the complete `K_p(c,b)` phase diagram, `c=0` formula, `p=4` one-log loss, converse/round-trip constants; E1/E2 display errata confirmed | S5, S6; section 3 E1-E2 | Exact operator theory; actual Wilson `OPEN` |
| Repaired `(UPT)=>(R_0)=>E` bridge and direct cutoff | Independent PASS for the sharp KP-envelope cutoff, global `lambda_c/lambda_4` classification, envelope-class optimality, response supremum, cutoff samples; minor display note E3 | S3; section 3 E3 | KP-envelope/abstract class; actual Wilson `OPEN` |
| Positive towers and endpoint coexistence | Independent PASS for the two-parameter sharp endpoint tower family, vanishing-strength non-uniformity, horizon extremizer classification, monotone `16 C_4` bound, and endpoint/`E` separation | S1, S8 | Abstract positive-partition class; actual Wilson analogs `OPEN` |
| Gaussian separator | Independent PASS for the exact Gaussian partition family satisfying all `(R_p)` for `p>0` and failing `(R_0)` at endpoint `p_*=0` | S4 | 1D Gaussian chain of `S^4` sites, not 4D Wilson |
| CB0/CB1/UCA boundary | Independent PASS for the `B union 2B` support criterion, cofinite counterexample, `D`-only ancestor chain, gap-multiplicity purity threshold, mixed budget, and UCA re-certification; notation note E4 | S2, S9; section 3 E4 | Abstract positive-transfer/positive-partition class; actual Wilson `OPEN` |
| Bridge to fixed-box `E` | Independent PASS for the log-defect-to-`E` theorem, cutoff certificate, CB1 margin allocation, old-budget witness, and route countermodels; full 68-node/45-edge graph enumeration not re-derived | S6; section 4 | Conditional/abstract algebra; actual Wilson inputs `OPEN` |
| Actual 4D SU(2) Wilson targets | Unchanged `OPEN`; no audited artifact supplies an actual-Wilson estimate | throughout | No top-tier/a candidate result/Clay claim |

*End of report.*

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
