# Dilation-defect campaign: independent replication and referee audit

## Integrator card

- **Exact claims and labels.**
  1. **Independent clean-room replication (`PROVED` exact computation).** A new pure-stdlib check script, written from the mathematical statements rather than copied from seed code, reproduces all core exact claims of the previous-wave C20 seed corpus and the current-wave sibling theory, bridge, and erratum reports: envelope inversion `H(epsilon)/q^4`; finite-horizon amplification `(J+1)/q^4`; power constants `1/(q^4-q^p)` and forward `q^4+q^p` (`1/15,1/14,1/12,1/8` at `q=2`; `1/80,1/78,1/72,1/54` at `q=3`); round trip `17/15`; logarithmic threshold `b>1` with `zeta(b)/16`; `H_{2^n} >= 1+n/2`; positive non-uniformity tower identities with residual ratio `1/16`; `(R_0)` does not imply `E` and `E` does not imply `(R_0)`; two-box constant `17`; two-state sharp `(R_4^D)` constant `C_D^* = 11.324910344148...` and growth exponent `1-p/4`; `J_exact = J + log(1+e^{-32})`; coexistence constants; prime-coordinate `(CB0)` separation; `(CB1)` budgets `1/16781312` and `4093/274945015808`; and the exact `1027 < q < 1028` phase boundary with `D(1027) > 2/137 > D(1028)`. Result: **362 PASS / 0 FAIL**.
  2. **Independent referee verdicts on the strongest current-wave results.** The all-subexponential Smith constant obstruction and admissible-weight ceiling (`PROVED`, with a positivity qualification on the sharpness witness) are accepted after statement audit and exact arithmetic, with quote fidelity checked against the audited Smith Proposition 4.32 extract. The envelope-as-cross-weight theorem and the diagonal-weight `K(w)` erratum are accepted (`PROVED` / `COUNTEREXAMPLE` to the seed diagonal identification). The two-sided `E` cutoff correction is accepted and independently witnessed. The seed all-weight defeat claim for the coexistence tower is **refuted** (`COUNTEREXAMPLE`) by an explicit admissibility weight with `K(w)=1/8`.
  3. **Concrete errata issued.**
     - A literal single-residual statement in the seed envelope theorem is impossible as written (`H(epsilon)=infinity` cannot have a single canonical `o(S^4)` solution with unbounded normalized ratio); the finite-horizon/family version is correct.
     - The seed positive-tower identity `rho_{N,K}=rho_K` holds only for `N>K`, not `N>=K` (at `N=K` it is zero).
     - A seed block-tower prose sum should be `1`, not `J/(J+1)` (the latter uses one fewer term); the qualitative conclusion is unchanged.
     - The seed one-sided `E` cutoff hypothesis `D_infinity(l_0) < 2/137` is insufficient for `|D_N(l_0)| <= 2/137`; it needs `|D_infinity(l_0)| < 2/137`. Exact witness: `log Z_r = -3/2055` gives `D_infinity = -3/137 < 2/137` and zero residual/defect constants, yet `|D_N| = 3/137 > 2/137`.
     - The seed claim that no admissible `K(w)<infinity` weight can uniformize the coexistence tower is false: the explicit weight `w(2^j 3^k) = 3^{4k} 8^j` has `K(w)=1/8` and tower ratio exactly `1`.
     - Minor notation clash and positivity scope qualifications are recorded below; no primary inequality or actual-Wilson conclusion changes.
  4. **Scope.** Every statement above is exact operator/sequence algebra, exact rational arithmetic, high-precision numerical bracketing of an explicit one-variable maximum, or an abstract positive-partition-family statement. **No actual 4D SU(2) Wilson estimate** (`(R_p)` with `p<4`, log-defect `b>1`, `(R_0)`, `(UPT)`, `(CB0)/(CB1)`, `(UCA)`, fixed-box seed `E`, mass gap) is proved; all such targets remain **`OPEN`**. No Clay claim is made.
- **Constants certified.** `17, 18, 20, 24, 32`; `1/15, 1/14, 1/12, 1/8`; `1/80, 1/78, 1/72, 1/54`; `17/15`; `(J+1)/16` and `(J+1)/81`; `zeta(2)/16` in `(0.10280,0.10282)`, `zeta(3)/16` in `(0.0751,0.0752)`, `zeta(4)/16` in `(0.06764,0.06765)`; `Delta = 1-log cosh(1) = 0.5662191695...`; `R = Delta`; `g(16)=log(1+e^{-32})=1.2664165549...e-14`; `J = 8.366359531711619...`; `J_exact = 8.366359531711632...`; `C_D^* = 11.324910344148...` at `y_* = 0.300818152089899...`; `2/137 = 0.0145985401...`; `2/2055`; `2/2329`; `1/4097`; `1/8192`; `1/16781312`; `4093/274945015808`; `1027 < q < 1028`, `q = 1027.00008110...`; `D(1027)-2/137 = 1.1522974029...e-9`; `2/137-D(1028) = 1.4192861897...e-5`; `Delta/(1/4097) = 2319.7999...`; `K(w)=1/8` for the refuting weight.
- **Files.** `REPORT.md`; `checks.py`; `checks.log`; `CLAIM.md`.
- **One-line public summary.** An independent clean-room replication confirms the dilation-defect operator, tower, two-state, and phase-boundary arithmetic, accepts the Smith all-subexponential obstruction and the envelope-versus-diagonal correction, and certifies specific errata including the two-sided `E` cutoff and the false all-weight coexistence-tower defeat claim.
- **Opening exploited.** The previous-wave C20 exact-check corpus (chief, P1, P3, E1, B1, and reserve reports) plus the earliest current-wave C15 theory, bridge, and computation reports; every seed check script was rerun, and the mathematical statements were re-derived independently rather than trusting the recorded logs.
- **Ledger item moved.** Campaign C15 items L1, L2, L3, L4, L5: cross-cutting independent PASS/ERRATUM/REFUTED verdicts with exact witnesses; L8: scope enforcement (no actual-Wilson instantiation in the audited corpus). Actual-Wilson leaves remain `OPEN`.

## 1. Method

Two independent passes were performed.

1. **Seed and sibling script reruns.** Every seed exact-check script and the completed current-wave theory and computation scripts were executed from their own directories with Python 3 stdlib only. The current-wave bridge contract script exceeded the rerun timeout; its recorded log (`246 PASS / 0 FAIL`) was inspected and all relevant constants were rechecked in the clean-room script. Recorded counts are in Section 5. This pass verifies determinism of the authors' suites but is not treated as an independent mathematical check.
2. **Clean-room reimplementation.** `checks.py` was written from the displayed mathematical definitions and statements (not by importing or copying seed code). It uses exact `Fraction` arithmetic for every algebraic claim, exact alternating-series rational brackets for zeta values, exact Taylor/rational bounds for the `1027/1028` exponential and logarithm inequalities, and 60-digit decimal arithmetic only for the non-rational two-state extremum `C_D^*` (explicitly bracketed `11.3249 < C_D^* < 11.3250` and separately checked against `11.324910344148` to `1e-9`). It contains 362 checks in nine sections: finite-horizon operator algebra and power constants; log/zeta/harmonic thresholds; positive tower identities and abuse probes; bridge counterexamples, two-box margins, prime-coordinate `(CB0)` separation and the `p_0=0` tower; two-state sharp constants; the exact `1027/1028` boundary and `(CB1)` budgets; precision errata witnesses; independent checks of the current-wave Smith obstruction, ceiling theorem, and positive `b=2` witness; and independent checks of the envelope-diagonal erratum and all-weight defeat counterexample.

## 2. Verdict table

| Target | Claim audited | Independent result | Verdict / label |
|---|---|---|---|
| Envelope inversion | `|rho_j| <= (C/q^4) H(epsilon) S_j^4`; sharp constant; finite-horizon `(J+1)/q^4` | Exact matrix inverse entries `q^{-4(l-j+1)}`, normalized formula, worst-case profile, `J=0..8`, `q=2,3`; exact `H` for power weights | PASS (`PROVED`) with precision erratum E1 |
| Envelope versus diagonal `K(w)` | Envelope is `K(q^{4j}, q^{4j} epsilon_j)`; diagonal `w_j=q^{4j}/epsilon_j` is disjoint | Log envelope `epsilon_j=(j+1)^{-2}`: `H/16 < 0.103` while diagonal `K_J >= 285/16`; factorial envelopes both directions; exact proof audit | PASS (`PROVED`; diagonal identification `COUNTEREXAMPLE`) |
| Power constants | `1/(q^4-q^p)`; `q^4+q^p`; round trip `17/15` | Exact fractions for `p=0..3`, `q=2,3`; geometric `H` bracket; `17/15` exact | PASS (`PROVED`) |
| Log threshold and tower dichotomy | `b>1` iff `H<infinity`; `zeta(b)/16`; `b=1` harmonic divergence; `sup_r H(epsilon^{(r)})<infinity` criterion | Alternating eta-series rational brackets for `zeta(2..4)`; `H_{2^n} >= 1+n/2` for `n=1..8`; monotonicity and upper bounds for `h_b(n)`; block sum and tower argument audit | PASS (`PROVED`); block-sum prose erratum E2; single-residual wording erratum E1 |
| Positive non-uniformity tower | `T rho = delta`, positivity, `rho_0/S^4=1/16`, ratio `1/16` maximum, defect ratio `1/(J+1)`, violations of all `(R_p)` `p<4` | Exact identities for `K=1..6`; max ratio exact; `N=K` vs `N>K` probe | PASS (`PROVED` algebra / `COUNTEREXAMPLE` abstract) with indexing erratum E2 |
| `(R_0)` does not imply `E` | Constant family `Z=exp(c)`, `D=15c`, zero residual; `E` does not imply `(R_0)` | Exact rational boundary `15*(2/2055)=2/137`; `c=1/2` fails `E`; disjoint `3^K` profile fails `(R_0)` for `C_0=1,10,100,10^6` | PASS (`COUNTEREXAMPLE` abstract) |
| Positive `b>1` witness | `b=2`, `delta_j=16^j/(j+1)^2`, positive canonical `rho`, `(R_4)` constant `zeta(2)/16`, fails all `p<4` | Exact finite-horizon `T rho=delta`, positivity, `rho_0` partial zeta, ratio upper bound, exact divergence formula `2^{j(4-p)-4}/(j+1)^2` | PASS (`PROVED` identity / `COUNTEREXAMPLE` abstract) |
| Two-box seed bridge and `E` cutoff | `|D_N| <= |D_{K_0}|+17 epsilon`; sharp `17`; threshold `2/2329`; quantitative `E` cutoff | Exact margins, `17/4097`, `2/137-17/4097>0`, `2/2329`; exact `K_0=4` certificate `2^{57}<137^{10}<2^{76}` | Two-box PASS (`PROVED-CONDITIONAL`); one-sided `E` cutoff `COUNTEREXAMPLE` (E3), repaired two-sided form PASS |
| Two-state sharp constants | `(R_4)` constant `1`; growth exponent `1-p/4`; `C_D^* = 11.324910344148...`; `J_exact` erratum | Independent 60-digit bisection of `yN'(y)-N(y)`, bracket `11.3249<C_D^*<11.3250`, `y_*` bracket, `Delta`, `g(16)`, `J_exact`; exact rational `R_4` and `R_4^D` checks | PASS (`PROVED` formula; `C_D^*` bracket `NUMERICAL`) |
| Coexistence tower | `R=1-log cosh1`; `C_p^{min}=3^{(4-p)K}`; `(UPT)` ratio `3^{4K}`; all-weight defeat `C_w^{min}=infinity` | Constants and ratios reproduced from statements; explicit weight `w(2^j3^k)=3^{4k}8^j` gives `K=1/8` and ratio `1` | Constants PASS; all-weight defeat **REFUTED** (`COUNTEREXAMPLE`, E4) |
| `(CB0)` and `(CB1)` | Finite-box `(CB0)` separation; budgets `2/8192-1/4097`, second exact fraction; `Delta/(1/4097)` | Prime-coordinate model with `B` and `q=5`; exact fractions; ratio `2319.7999...` | PASS (`PROVED` abstract) |
| Phase boundary | `1027<q<1028`; `D(1027)>2/137>D(1028)`; exact margins | Exact rational Taylor upper/lower bounds; exact rational logarithm alternating bounds; margins `1.152297...e-9` and `1.419286...e-5`; `q` bracket | PASS (`PROVED` exact arithmetic) |
| Smith all-subexponential obstruction | `C_B >= C(A_0+2)(1+16S^4)e^{32E_*S^4}` beats every `log w=o(S^4)` on growing boxes; sharp exponential cut | Located matching eq. (2.3) in the audited Smith extract; proof audit of logarithm growth exact; arithmetic instance at `S_K=3^K`; superexponential `K(w_c)=infinity` check | PASS (`PROVED` estimate-level obstruction); actual Wilson `OPEN` |
| Weight ceiling | `K(w)<infinity` implies `a_{j+m}/a_j <= max(1,16K(w)-1)`; sharp | All tested sequences; positive perturbation; sharp `[1,r,0]`; geometric exact `K`; absolute-log lower bound | PASS (`PROVED`) with positivity qualification E5 |
| Envelope-diagonal erratum | Envelope and diagonal finite sets disjoint; pure powers hide the error | Exact log/factorial witnesses; proof audit | PASS (`PROVED`; erratum to seed identification) |

## 3. Errata and qualifications

### E1. Single-residual wording in the seed envelope theorem (precision; `PROVED` impossibility)

The seed envelope theorem says that if `H(epsilon)=infinity`, then `delta_j = epsilon_j S_j^4` has a canonical solution with `rho_j/S_j^4 = (1/q^4) sum_{m>=0} epsilon_{j+m}` unbounded along a sequence. A single canonical sequence satisfies `rho_j = o(S_j^4)`, i.e. `rho_j/S_j^4 -> 0`, which forces `sup_j |rho_j|/S_j^4 < infinity`; such a sequence cannot be unbounded. Concretely, for `epsilon_j=1` the equation `T_q rho = delta` on the infinite ray forces `A_j - A_{j+1} = q^{-4}` for `A_j = rho_j/S_j^4`, hence `A_j = A_0 - j/q^4 -> -infinity`, so no canonical solution exists. The correct statements are: (i) the kernel-subtracted formal series has unbounded normalized ratio and therefore is not canonical; (ii) **finite-horizon truncations** `delta^{(J)}_j = epsilon_j S_j^4 1_{j<=J}` are canonical (finite support) and have normalized ratio reaching `(J+1)/q^4` for `epsilon=1`; (iii) the family dichotomy is valid as stated for canonical towers and finite-horizon blocks. The exact finite-horizon and family theorems used by consumers are unaffected.

### E2. Positive tower indexing and block-sum arithmetic (precision; `PROVED`)

- The tower identity `rho_{N,K}=rho_K` on orbit `O_K` requires `N>K`; at `N=K` both sides are zero on the left but `rho_K` is positive on the right. Exact probe at `K=1` passes `rho_{1,1}=0 != rho_1`. All tower bounds use `N>K` (or `N>=K+1`) and are unaffected.
- The block-tower prose in the seed log-threshold theorem writes `sum_{m=0}^{J_K} 1/(J_K+1) = J_K/(J_K+1)`. With the stated inclusive range `0..J_K` there are `J_K+1` terms, so the sum is exactly `1`; `J_K/(J_K+1)` is the sum over `0..J_K-1`. The tower's own `H(epsilon^{(K)})=1` and all qualitative conclusions (`->1`, not summable) are unchanged.

### E3. One-sided `E` cutoff in the seed propagation theorem (proof error; `COUNTEREXAMPLE` + repaired theorem)

The seed propagation theorem claims that `(R_p^D)` with rate `x_N`, `D_infinity(l_0) < 2/137`, and `epsilon = 2/137 - D_infinity(l_0)` yield `E`, defined by `|D_N(l_0)| <= 2/137` for all `N>=K_0`. The displayed proof only yields `D_N(l_0) <= 2/137`. Exact counterexample: `log Z_r(S) = -3/2055` for all `r,S` gives `F_r=0`, `G_r=-3/2055`, `rho_{N,K}=0`, all `(R_p)` and `(R_p^D)` with constant `0`, and `D_infinity = 15*(-3/2055) = -3/137 < 2/137`, yet `|D_N| = 3/137 > 2/137` for all `N`, so `E` fails at every box. Repaired theorem (`PROVED-CONDITIONAL`): assume `|D_infinity(l_0)| < 2/137`, put `epsilon = 2/137 - |D_infinity(l_0)| > 0`; then `|D_N(l_0)| <= |D_infinity(l_0)| + C_p^D l_0^p x_N <= 2/137` for all `N>=K_0` once `C_p^D l_0^p x_{K_0} <= epsilon`. The same defect was independently identified in current-wave sibling bridge reports; this audit verifies it with an independent negative-shift witness and confirms the repaired `K_0=4` certificate `2^{57} < 137^{10} < 2^{76}`. The same one-sided wording appears in the current-wave propagation-card summary and must be read two-sided.

### E4. False all-weight defeat of the coexistence tower (`COUNTEREXAMPLE`; scope correction for C15-L4)

The seed wave claims that its coexistence tower defeats every admissible weight with `K(w)<infinity` because `K(w)<infinity` implies `w(S)/S^4 -> 0` along every orbit, concluding `C_w^{min} = sup_K S_K^4/w(S_K) = infinity`. That inference confuses a limit on each fixed orbit with a uniform limit across the disjoint base sides `S_k=3^k`. Define, for `j>=0, k>=1`,
`w(2^j 3^k) := 3^{4k} 8^j`, and `w:=1` elsewhere. On the ray `S_j=2^j 3^k`, `a_j = w(2^j3^k)/16^j = 3^{4k} 2^{-j}`, so
`K_j(w) = (1/16) sum_{m>=0} a_{j+m}/a_j = (1/16) sum_{m>=0} 2^{-m} = 1/8` uniformly in `j,k`, hence `K(w)=1/8 < infinity`. At the tower peak `A_k=R` with budget `x_k=R 3^{-4k}`, `w(3^k)x_k = 3^{4k} * R 3^{-4k} = R`, so `A_k/(w(3^k)x_k) = 1` for every `k` and `C_w^{min}=1`, not infinity. The coexistence tower still defeats every power weight and every weight with `w(S)/S^4 -> 0` **uniformly in the base side**, and all its displayed constants `R`, `C_p^{min}=3^{(4-p)K}`, and `(UPT)` ratio `3^{4K}` are confirmed; only the "no fixed admissible weight" strengthening is refuted. A sibling ledger audit reports the same counterexample.

### E5. Positivity scope in the weight-ceiling sharpness witness (qualification; `PROVED`)

The ceiling theorem assumes strictly positive coefficients `a_j>0`, but its sharpness witness `a_0=1, a_1=r, a_2=0, ...` has a zero entry. The inequality proof and the constant are correct; the sharpness is a supremum over strictly positive sequences (not attained), or equivalently the statement holds for nonnegative sequences. Positive perturbations `a_2=epsilon>0` preserve the inequality and approach the constant; the independent checks include this perturbation.

### E6. Notation clash in the absolute-log cross-weight corollary (minor; `PROVED` conclusion)

In the absolute-log corollary, the symbol `h(j+c)` in the same-weight expression `K_j(w_abs) = (1/16)(j+c)^b sum_m (j+c+m)^{-b}` denotes `n^b sum (n+m)^{-b}`, whereas the cross-weight norm from exponent `b` to exponent `b-1` uses `n^{b-1} sum (n+m)^{-b}`. The two functions are different, and the second is the decreasing one with supremum `zeta(b)`. The conclusion `K(w_abs^{(b)}, w_abs^{(b-1)}) = zeta(b)/16` is correct; only the reused symbol `h` should be disambiguated. The same-weight `K(w_abs^{(b)})` is indeed infinite for every `b>0` for the separate reason that `n^b sum (n+m)^{-b} >= n/(b-1) -> infinity`, and the exact check includes this lower bound.

### E7. Confirmed inherited erratum and non-erratum checks

The two-state fixed-lag erratum `J_exact = J + log(1+e^{-32})` is confirmed independently: `g(16)=log(1+e^{-32}) = 1.2664165549...e-14`, so `J_exact = 8.366359531711632...` while `J = 16*Delta - log 2 = 8.366359531711619...`; no inequality or tower conclusion changes. The sharp two-state `(R_4^D)` constant is confirmed at `C_D^* = 11.324910344148...` (independent 60-digit root bracket `y_* in (0.300818152, 0.300818153)` and value bracket `(11.3249,11.3250)`). The exact `(CB1)` fractions and the `1027/1028` margins are confirmed.

## 4. Independent replication of the strongest current-wave results

- **Smith all-subexponential obstruction (C15-L1)**: statement audit finds the proof valid given the displayed lower bound on the Smith proof constant: for `log w = o(S^4)`, `log(1/x_K)=O(K)`, and growing `S_K=L^{(s-1)K}`, the logarithm of the quotient has unique leading term `32 E_* S_K^4 -> infinity`; all other terms are `o(S_K^4)`. The quoted bound matches the audited Smith extract eq. (2.3) (`C_B(S,h) >= C(A_0+2)(1+16S^4)e^{32E_*S^4}`). Independent exact arithmetic verifies the domination at `S_K=3^K` for `K=2,3,4`. The superexponential boundary `w_c=S^4 e^{cS^4}` has `K(w_c)=infinity` by exact ratio growth and cancels the exponential at `c=32E_*` leaving polynomial `C(A_0+2)(1+16S^4)`. This is an obstruction to deriving the bound from those displayed proof constants, not a statement about the actual Wilson defect; actual Wilson remains `OPEN`.
- **Weight ceiling (C15-L3)**: proof audit confirms `K(w)>=1/16`, `a_{j+m}/a_j <= max(1,16K(w)-1)`, the ray ceiling `w(S)/S^4 <= max(1,16K(w)-1) a_0/S_0^4`, and `a_m -> 0`; exact probes all pass. The sharpness positivity caveat is E5.
- **Envelope versus diagonal (C15-L3)**: proof audit confirms `K(w_res,w_def)=H(epsilon)/q^4` with `w_res,j=q^{4j}`, `w_def,j=q^{4j} epsilon_j`, and the disjointness theorem for `w^{[epsilon]}_j=q^{4j}/epsilon_j`; exact log and factorial witnesses verify the diagonal mismatch. This is an erratum to the seed sentence that appeared to identify the envelope constant with the diagonal weight criterion.
- **Positive `b>1` witness (C15-L1/L3)**: exact finite-horizon checks confirm `T rho = delta`, positivity, `rho_0 = (1/16) sum_{n=1}^{J+1} n^{-2}`, ratio bounded by `zeta(2)/16`, and exact divergence `rho_j/2^{pj} >= 2^{j(4-p)-4}/(j+1)^2` for `p=0,1,2,3`.
- **Two-sided `E` card (C15-L2/C15-L8)**: independent witness and repaired cutoff agree with the current-wave bridge card; the two-box constant `17` and threshold `2/2329` are exact. No actual-Wilson hypothesis is supplied.

## 5. Reproducibility and recorded counts

Run in the report's work directory:

```sh
python3 checks.py > checks.log
tail -1 checks.log   # SUMMARY: PASS=362 FAIL=0
```

Section coverage: S1 finite-horizon operator algebra and power constants; S2 log/zeta/harmonic thresholds and block sum; S3 positive tower identities and indexing probe; S4 bridge counterexamples, two-box margins, prime-coordinate `(CB0)`, and `p_0=0` tower; S5 two-state constants and brackets; S6 `1027/1028` boundary and `(CB1)` budgets; S7 precision errata witnesses; S8 current-wave Smith obstruction, ceiling, and `b=2` witness; S9 envelope-diagonal erratum, all-weight counterexample, and positivity scope.

Seed and current-wave script reruns (each from its own directory, pure stdlib, no files read):

| Suite | Claimed | Independent rerun | Result |
|---|---:|---:|---|
| C20 chief seed | 229 PASS / 0 FAIL | 229 PASS / 0 FAIL | PASS |
| C20 P1 seed | 176 PASS / 0 FAIL | 176 PASS / 0 FAIL | PASS |
| C20 P3 seed | 72 PASS / 0 FAIL | 72 PASS / 0 FAIL | PASS |
| C20 E1 seed | 566 PASS / 0 FAIL | 566 PASS / 0 FAIL | PASS |
| C20 B1 seed | 322 PASS / 0 FAIL | 322 PASS / 0 FAIL | PASS |
| C20/C22 reserve seed | 51 PASS / 0 FAIL | 51 PASS / 0 FAIL | PASS |
| Current-wave theory exploitation | 88 PASS / 0 FAIL | 88 PASS / 0 FAIL | PASS |
| Current-wave computation/erratum | 309 PASS / 0 FAIL | 309 PASS / 0 FAIL | PASS |
| Current-wave bridge contract | 246 PASS / 0 FAIL | recorded log 246 PASS / 0 FAIL; rerun exceeded timeout, relevant constants rechecked in this audit | partial rerun |
| This independent audit | 362 PASS / 0 FAIL | 362 PASS / 0 FAIL | PASS |
| **Total completed reruns** | | **2175 PASS / 0 FAIL** | |

The reruns confirm determinism of the authors' suites; the independent conclusions rest on the clean-room `checks.py` and the statement audits above. All actual-Wilson targets remain `OPEN`.

## 6. Ledger status change

| Ledger item | Status change from this audit | Evidence | Scope |
|---|---|---|---|
| C15-L1 | Independent PASS for the all-subexponential Smith obstruction and the positive `b>1` witness; quote fidelity to Smith eq. (2.3) checked; actual Wilson unchanged | Sections 2, 4; S8 checks | Estimate-level obstruction only; actual Wilson `OPEN` |
| C15-L2 | Seed bridge/counterexample survival confirmed; repaired two-sided `E` cutoff required and certified; one-sided form refuted | Section 3 E3; S4, S7, S8 checks | Conditional/abstract; actual Wilson `OPEN` |
| C15-L3 | Envelope inversion, power constants, log threshold, tower dichotomy confirmed; envelope-is-cross-weight and diagonal-weight erratum confirmed; precision errata E1/E2/E6 | Sections 2, 3; S1-S3, S9 checks | Operator algebra/abstract; actual Wilson `OPEN` |
| C15-L4 | Coexistence and two-state constants confirmed; all-weight defeat claim refuted by explicit `K(w)=1/8` weight | Sections 2, 3 E4; S5, S9 checks | Abstract positive-partition class; actual Wilson `OPEN` |
| C15-L5 | `(CB0)` finite-box separation, `(CB1)` budgets, and `1027/1028` phase boundary confirmed | Sections 2; S4, S6 checks | Abstract/exact arithmetic; actual Wilson `OPEN` |
| C15-L8 | Scope verdict: no audited result instantiates actual 4D SU(2) Wilson `(R_p)`, `(UPT)`, `(CB0)/(CB1)`, or `E`; only the conditional/two-sided `E` handoff is consumer-ready | Sections 2-4 | All actual-Wilson bridge hypotheses `OPEN` |

*End of report.*

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
