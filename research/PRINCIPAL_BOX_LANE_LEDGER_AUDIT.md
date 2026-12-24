# Principal-box lane and ledger audit: line-locked verdicts, errata, and lane concentration

## Integrator card

| Field | Entry |
|---|---|
| **Exact claims / labels** | (1) **Live lane and ledger reconciliation (exact bookkeeping, snapshot 2026-12-23T18:56Z):** 20/20 campaign roles have `CLAIM.md`; 8/20 have landed `REPORT.md`; 0 missing claims; 0 primary lane claims outside the lane board; the ledger owner column disagrees with the lane board on 8/8 item rows; 3 items (C02-L6, C02-L7, C02-L8) have no explicit item owner in the lane board; 10 live-status rows are stale; automated scope scan finds 0 unflagged overclaim lines. (2) **Line-locked seed verdict for C02-L1..C02-L8 (`PROVED` audit):** each item's seed theorem credit, true scope, open leaf, and next decisive test are pinned to exact seed statement and line; all actual 4D SU(2) Wilson targets remain `OPEN`. (3) **Errata and live contradiction register (`PROVED` exact arithmetic):** floor-criterion typo `{Ns/L}<1/L` vs `{Ns}<1/L` (12,600/12,600 exact cases, explicit counterexample); undefined Z_q exponent placeholder; distinct 2D Z2 and SU(2) thresholds (gap 3.538337e-8); printed-step errors and the extra analytic-tube hypothesis `(ANL)` in the `(ALIM-mod-C)+(SCH_p)` route; report-text rational inequalities and kernel normalization repairs; prime-obstruction sign convention; and a live contradiction in which Proposition 1.3's "power of L" eventual floor-ray criterion is refuted by `L=6, s=1/2, N_0=1` (correct criterion: `L`-smooth denominator). (4) **Inherited constant audit:** 19/19 deterministic checks pass. |
| **Scope** | Lane/ledger/source audit only. No new analytic theorem is claimed. The only `PROVED` items are elementary exact arithmetic identities, exhaustive finite checks, and bookkeeping facts; all lower-dimensional, finite-group, testbed, and abstract results keep their stated scope; actual 4D SU(2) Wilson `(CTL)_s`, `(P)_s`, `(FV-LIM)`, `(RG-LIM)`, `(B_tun)`, Smith `E` and the mass gap remain `OPEN`. |
| **Constants** | `c=1/8192=2^-13=1.220703125e-4`; `delta=e^c-1=1.220777633837710765e-4`; `a*=log(1/delta)=9.010852311502157306`; `log(3/delta)=10.1094646001709`; `2/137=0.0145985401459854`; `log(3425/3416)=0.002631195787865`; `log 2 > c`; `s*_Z2=sqrt(a*/2)=2.122598915422101`; `s*_SU2=sqrt(x_B/2)=2.122598950805474`, `x_B=9.010852611921`; gap `3.538337e-8`; `X_inf(2D SU(2), sigma=s=1)=0.131211355967372`; `C_X=0.004360188981882`; `s*_U1(gamma=1)=3.115124314062`; floor witness `T_6=4 != 3T_2=3`. |
| **Files** | `REPORT.md`; `lane_audit.py` -> `lane_audit.log`, `LANE_AUDIT.md`, `lane_audit.json`; `seed_constants.py` -> `seed_constants.log` (19 PASS / 0 FAIL); `LANE_CONFLICTS.md`; `PROPOSED_DIRECTIVES.md`; `CLAIM.md`. |
| **One-line public summary** | A live reconciliation of the twenty principal-box campaign roles with line-locked seed verdicts for all eight ledger targets, a seven-item erratum register, and explicit flags for ledger bookkeeping defects and lane concentration, without closing any actual-Wilson target. |
| **Opening exploited** | The seed campaign dossiers and synthesis reports (all-ray obstruction, tightness propagation, exact finite-group limit, Schatten-tail obstruction, consumer chain, all-`L` block invariance, equality counterexample); 20 live role claims; 8 landed role reports; live lane board and directives. |
| **Ledger item moved** | C02-L1..C02-L8 accounting: from unadjudicated seeded `OPEN` to line-locked verdict with named claimant roster, exact seed credits, errata, and next decisive test per item. No actual-Wilson item is closed; C02-L5's exact floor arithmetic and C02-L7's 2D benchmarks move only as sub-results inside their stated model scope. |

---

## 1. Method and reproducibility

Two pure-stdlib, deterministic, read-only scripts produce the audit:

1. `lane_audit.py` parses the campaign lane board (two tables: lane assignment and live status), the ledger owner/status table, all 20 role `CLAIM.md` files, and the presence of `STATUS.md`, `REPORT.md`, `submission.log`, and any role log files inside campaign role directories. It extracts each role's declared primary item from the ledger-item bullet, separates primary from supporting/cross-link mentions, compares the live lane-status table against disk, and scans for unflagged claims that actual 4D Wilson is proved, closed, refuted, or decided. Outputs: `LANE_AUDIT.md` (human table), `lane_audit.json` (full machine record), `lane_audit.log` (summary).
2. `seed_constants.py` recomputes every inherited constant from its definition (60-digit `Decimal` for `delta` and `a*`, `Fraction` for floor criteria, `math` for thresholds), checks the floor witness, exhaustively verifies the single-step floor criterion over rational `s` and checks the dossier transcription against it, checks the 2D Z2/SU(2) threshold separation, and checks the `L`-smooth counterexample to "power of L". Output: `seed_constants.log` (19 PASS / 0 FAIL, exit 0).

Run: `python3 lane_audit.py` and `python3 seed_constants.py` in the role directory. Both scripts read only campaign and role artifacts and write only their own outputs.

## 2. Snapshot board at 2026-12-23T18:56Z

Role names avoid internal identifiers. "Board item" is the item named in the lane board's assignment cell; "primary" is the item declared first/primary in the role claim; "report" is presence of a landed final report.

| Role | Board item | Declared primary | Report landed |
|---|---|---|---|
| Chief (C00) | C02-L5 | C02-L5 (direct proof lane) | no |
| Deputy / Ledger (D1) | none | all C02-L1..L8 (ledger audit) | this report |
| L1 exploitation, theory | C02-L1, L4, L5 | C02-L1 | no |
| L2 exploitation, computation | none | C02-L7 | no |
| P1 proof | C02-L1 | C02-L1 | no |
| P2 proof | C02-L2 | C02-L2 | yes |
| P3 proof | C02-L3 | C02-L3 | no |
| P4 proof | C02-L4 | C02-L4 | yes |
| E1 computation | C02-L5 | C02-L5 | yes |
| E2 computation | C02-L2 | C02-L2 | no |
| E3 computation | C02-L3 | C02-L3 | no |
| X1 red-team | C02-L1, L4 | C02-L1, L4 | yes |
| X2 red-team | none | C02-L7 | no |
| X3 red-team | C02-L5 | C02-L5 | yes |
| B1 bridge | none | C02-L8 | yes |
| B2 bridge | none | C02-L8 | no |
| F1 formalization | none | C02-L1, L3 | no |
| F2 reproducibility | none | C02-L7 | no |
| S1 scout | none | C02-L3 | yes |
| H1 wildcard | none | C02-L1 | yes |

Totals: 20/20 claims present, 8/20 reports landed, 0 submissions recorded at snapshot, 0 primary lane claims outside the lane board, 9 roles whose lane-board row names no ledger item.

## 3. Bookkeeping defects (Chief ruling requested)

### 3.1 Ledger owner column offset

The ledger lists one worker per item in the fixed order `P1,P2,P3,P4,E1,E2,E3,X1` for `L1..L8`. The lane board and live claims differ on every row:

| Item | Ledger owner cell (worker) | Lane board assignments | Live primary claimants |
|---|---|---|---|
| L1 | P1 | L1, P1, X1 | D1, L1, P1, X1, F1, H1 |
| L2 | P2 | P2, E2 | D1, P2, E2 |
| L3 | P3 | P3, E3 | D1, P3, E3, F1, S1 |
| L4 | P4 | L1, P4, X1 | D1, P4, X1 |
| L5 | E1 | Chief, L1, E1, X3 | Chief, D1, E1, X3 |
| L6 | E2 | none | D1 only |
| L7 | E3 | none | D1, L2, X2, F2 |
| L8 | X1 | none | D1, B1, B2 |

A prior chief ruling already makes X1's L4+L1 mission authoritative and states that L8 bridge work stays with B1/B2; the ledger table itself has not been corrected. The E1 mapping to L5 is now correct on the updated lane board (chief ruling split abstract theorem/counterexample from exact enumeration/tables). Required fix: rewrite the ledger owner cells for L5..L8 and record the offset as an erratum.

### 3.2 Lane concentration and orphan item

- **C02-L6 is an orphan.** No worker declares L6 primary; only E2 and L2 mention it as related/supporting. The scout report confirms the lane gap (its section 1.3 table and attack A-2). Either assign an explicit owner or mark L6 "not moved this wave".
- **C02-L7 has four primary claimants** including the ledger officer: L2 computation claims exact Z_q/Bessel asymptotics and exponent repair; X2 claims independent replication/referee; F2 claims clean rerun packaging; D1 is ledger-wide. Recommended ruling: L2 is sole substantive L7 theorem owner, X2 independent verifier (PASS/ERRATUM), F2 reproducibility support only (not a theorem move).
- **C02-L3 has five primary claimants:** P3 analytic blocking/2D classification and squarefree separation; E3 exact D4 testbeds; S1 source adjudication and top-five attacks; F1 Lean rational core; D1 ledger-wide. Only P3 should be counted for a new analytic L3 theorem; the others certify, adjudicate, or formalize.
- **C02-L8 has a complementary pair:** B1 bridge graph, minimal cut sets, three bridge lemmas; B2 consumer contract, constant arbitration, overclaim register. Recommended ruling: allow the pair, designate B2's constant table authoritative, require B1 to cite/reconcile.
- **C02-L1 has six primary claimants:** P1 direct proof chain and failing lemma; L1 abstract Muntz-Blaschke converse; H1 reflection-positive PSD realization; X1 hostile audit; F1 Lean rational core; D1 ledger-wide. Methods are distinct; only P1 should be counted for a proof-chain move on actual-Wilson L1, and L1/H1 stay abstract/model-class.
- **C02-L2 is complementary:** P2 atom dichotomy, 2D no-partial-escape, tensor-product witness, finite-time non-identifiability; E2 certified interval/Sturm certificates and corruption tests. Neither closes actual-Wilson L2.
- **C02-L5 is scoped by chief ruling:** Chief owns the abstract floor-scale equicontinuity theorem, rational/irrational exact-ray dichotomy, and sharp jump counterexample; E1 owns exact Fraction/isqrt enumeration, cumulative defect, and floor-bias tables; X3 owns boundary/counterexample red-team; L1 has secondary floor arithmetic. Methods are split, no duplicate theorem family.

### 3.3 Stale live-status rows

The lane board's live status table (updated by the chief at an earlier snapshot) marks ten roles "not yet" whose `CLAIM.md` is present on disk: L2 computation, P1, P2, P3, X2, X3, B2, F1, S1, H1. The table also lists eight reports as not yet/absent at the earlier snapshot, while eight reports have now landed (P2, P4, E1, X1, X3, B1, S1, H1). Refresh needed before final synthesis.

### 3.4 Historical conflicts already resolved

- Chief split C02-L5 into Chief abstract theorem/counterexample vs E1 exact enumeration/tables (directive D-01); E1 report uses the correct single-step criterion `{ms}<1/L` in its theorem body even though its opening card repeats the seed typo.
- X1 bookkeeping: mission/lane assignment L4+L1 is authoritative; L8 stays with B1/B2 (directive D-02).
- Seed `(FV-LIM)` split into trace-only `_tr` (equals `(CTL)` on the cubic box) vs infinite-atom `_inf` (equals `(CTL) and (P)`), and boundary time `t=s` exclusion, remain binding.

## 4. Line-locked seed source verdict for C02-L1..L8

Every actual 4D SU(2) Wilson target is `OPEN` in all seed sources and all landed campaign reports. The seed map has exact status entries for `(CTL)_s`, `(P)_s`, `(FV-LIM)_tr/_inf`, `(RG-LIM)_s`, `(B_tun)`, and Smith `E`; constants are checked in the seed synthesis dossier. The table below records the exact seed credits and next test.

| Item | Seed status and exact credit | True scope | Next decisive test / campaign move |
|---|---|---|---|
| C02-L1 actual-Wilson `(CTL)_s` | Seed reductions: `(CTL) <=> (U)+(V) <=> (U)+(I)` (seed dossier C2; red-team Thm 1; integer-time report Thm 1); real-variable Muntz-Laplace propagation `(U)+(integer times) -> full (CTL)` with sharp endpoint `t_0=3/4` (seed synthesis Thm 2); all-ray common-limit prime obstruction (seed synthesis Thm 1); finite-time sharpness and Blaschke criteria (consumer-chain report T1; consumer-package Thm AP); dense-time convergence (dense-time report Thm B); Schatten-tail repair and tightness exponent (sharp-UV-tail report Lemma 2.1, Thm 3.1). | Abstract positive spectra, finite-group geometry, and conditional implications only; actual Wilson `OPEN`. | P1 proof chain reduces L1 to `(I)+(U)_{t<1}`; L1 abstract Muntz-Blaschke converse; H1 reflection-positive realization keeps all-ray obstruction in a positive PSD gapped class; X1 audit; F1 Lean core. The remaining Wilson input is uniform small-time tightness on non-ray cutoffs plus integer-time convergence. |
| C02-L2 actual-Wilson `(P)_s` / no-escape | Atom dichotomy under `(CTL)` and `(P) <=> infinite atoms` (seed dossier C1); counting criterion `lim_M lim_N n_{e,N}(M)=inf` with growing window warning (consumer-chain report T3); finite-group `Z_q` finite-atom limit with exactly `q-1` atoms and `(P)` failure (seed synthesis Thm 3); 2D SU(2) infinite-atom benchmark (seed dossier C8); 2D U(1)/SU(2) UV-tail families satisfying `(P)` but failing `(CTL)` (sharp-UV-tail report Thms 4.1-4.2). | 2D gauge, finite-group, and abstract spectra; actual Wilson `OPEN`. | P2 proves atom dichotomy, 2D positive-gauge no-partial-escape (`k_e in {0,inf}`), tensor-product finite-k witness, and finite-time non-identifiability; E2 supplies certified interval/Sturm certificates. Missing 4D input: infinite-atom density-of-states lower bound or finite-k escape exclusion. |
| C02-L3 `(FV-LIM)/(RG-LIM)` and all-`L` blocking | Also includes: all-`L>=2` straight-path sectorwise block-spin spectra and Schatten/block identity (seed dossier C4); aligned-plane twist intertwining for all `L>=2` and D4 verification (consumer-chain T4); floor compatibility exact step and all-`K` iff `N_0 s in Z` (seed dossier C5). | Seed C4 as printed is overbroad for coarse spatial-link operators: scout R1 records the 4D Z2 `L=2,S=1` 131072-vs-8 counterexample and 2+1D recurrence order 11-vs-4; only partition-function/fibre-OS or Markov-order-1 pushforwards keep the identity. Even-`L` caveat retired. Actual Wilson `OPEN`. | P3 analytic blocking semigroup plus exact 2D U(1)/SU(2) `(RG-LIM)` classification and squarefree all-ray separation; E3 exact D4 operator testbeds; S1 source adjudication. Must use the fibre/OS or partition-function coarse trace definition. |
| C02-L4 `(ALIM-mod-C)+(SCH_p)` | Lemma 2.1 / Cor 2.2 repairs the Schatten step: uniform kernel convergence plus a uniform Schatten-`p` bound for some `p<t` gives trace convergence for `t>p` (sharp-UV-tail report); Schatten hypothesis is indispensable: exact 2D U(1)/SU(2) counterexamples with `t_U=c in (0,1)` under uniform `C^r` action convergence (sharp-UV-tail report); route gives `(CTL)` along a floor-compatible ray conditional on `(ALIM-mod-C)+(SCH_p)` (seed dossier C7). | Abstract/2D gauge; actual Wilson hypotheses `OPEN`. | P4 proves exact equivalence `(SCH_p) <=> ray uniform tightness (U)_ray` and analytic-kernel sufficiency given a uniform fixed complex tube `(ANL)`; X1 confirms survival after repairs: printed step-(iv) tail inference false as written (repaired by monotonicity Lemma S), printed step-(v) "strict positivity => injectivity" false, `(ANL)` is an extra hypothesis beyond real-domain `(ALIM-mod-C)`, and float `N_0 s in Z`. |
| C02-L5 floor sequences and floor-correction continuity | Exact floor criteria: single step `T_{LN}=L T_N` iff `{Ns}<1/L`; all-`K` ray iff `N_0 s in Z`; witness `L=3,m=2,s=7/10: T_6=4 != 3T_2=3` (seed dossier C5 and errata); generic `s` full-sequence equivalence not established by blocking alone. | Exact arithmetic plus abstract/testbed counterexamples; actual Wilson `OPEN`. | Chief abstract scale-equicontinuity propagation theorem and sharp floor-scale jump counterexample; E1 exact 12k/8k case census, cumulative defect `D_K=floor(L^K theta)` with limit `theta/(N_0 s)`, floor-bias tables; X3 variable-block classification, eventual rays, endpoints, analytic-in-`s` ray-only counterexample. See live contradiction on eventual criterion (Section 5, E7). |
| C02-L6 single-time `X_cont(s)<=c` | Strict-margin criterion: `(CTL)_s` plus `X_cont(s)<c` gives `(B_tun)`; equality `X_cont(s)=c` is undecided even with all-`s` `(CTL)+(P)` via the 8-sector borderline family (consumer-chain report T5); two-time log-convexity certificate and grid Cauchy bound (T2); zero-energy excited atom forces `X_cont>=log 2>c` (consumer-package C1). | Conditional/abstract; actual Wilson `OPEN`. | **Lane gap:** no primary owner. E2 and L2 mention certified 2D threshold brackets only; S1 attack A-2 proposes a single-time `s>1` route using uniform `C^0` coarse-action convergence (which yields trace convergence for `t>1` without `(P)` or Schatten bounds). Assign an owner or mark L6 not moved. |
| C02-L7 exact 2D limits and UV-tightness exponents | 2D Z_q finite-atom theorem (seed synthesis Thm 3) with an undefined exponent placeholder (Section 5, E2); 2D SU(2) `(CTL)+(P)`, threshold `2.122598950805/sqrt(sigma)`, exact `N^-4` coefficient `C_X=0.004360188981882`, Bessel tail majorant (seed synthesis item 4); 2D U(1) theta heat kernel `X_cont(s)=log theta_3(0,e^{-gamma s^2})` and `s*=3.1151243141` at `gamma=1` (sharp-UV-tail report Thm 5.1); tightness exponent `t_U`, counting-rate `h_+`, `t_U=0 <=> h_+=0`, sharp ceilings 1 (uniform action) and 2 (Hilbert-Schmidt) (sharp-UV-tail Thm 3.1). | 2D benchmarks PROVED/NUMERICAL; actual-Wilson separator `OPEN`. | L2 exact large-beta asymptotics for all `(q,m)`, Bessel-ratio coefficients, repairs undefined `delta_q`, sharpens thresholds; X2 independent referee; F2 clean rerun; E2 interval brackets. S1 R2 certifies `s*_Z2` vs `s*_SU2` separation and repairs the threshold mislabel. |
| C02-L8 bridge to `(B_tun)`, Smith `E`, `(H2)`, mass gap | Consumer-chain theorem: `(CTL)_s` gives finite-box Hamiltonian and `X_cont(s)`; `(CTL)+(P) <=> (FV-LIM)`; strict margin gives `(B_tun)` and quoted Smith `E`; `(B_tun) <=> Smith E` finite-`N`; strong borderline counterexample kills `<=` at equality; zero-mode floor; acyclic consumer DAG; sector budgets/shape hierarchy from twist-sector campaign (no factor 7; orbit sizes 1,2,3). | Conditional/abstract and finite-group geometry; actual `(B_tun)`, `E`, `(H2)`, mass gap `OPEN`. | B1 bridge graph, minimal cut sets, gap floor `E_(k)>=log(k/delta)/s`, Schatten exponent conversion `p<sN_0`, exact rate constants; B2 consumer contract, independent constant arbitration, strict-margin/overclaim register. Neither implies `(H2)` or a mass gap; four-shape `(FV-LIM)_tr` is needed for literal Smith `E`, not cubic `(CTL)` alone. |

## 5. Errata and live contradiction register (exact checks)

All items below were surfaced by landed role claims/reports; exact arithmetic checks are in `seed_constants.py` (19 PASS / 0 FAIL). Chief is asked to fold accepted items into the campaign dossier.

- **E1. Floor-criterion typo `{Ns/L}<1/L`.** The seed synthesis dossier section 3 records `T_{LN}=L T_N` iff `{Ns/L}<1/L`; the correct criterion is `{Ns}<1/L` (`Ns=m+f`, `T_{LN}=Lm+floor(Lf)`). The E1 report's opening card repeats the typo while its Theorem 1 proves the correct `{ms}<1/L`; P1 flags it. Exact check: over 12,600 rational `(s,L,N)` cases the true criterion matches 12,600/12,600; the typo agrees only 6,832/12,600, with witness `s=1/2, L=2, N=1` (`T_2=1 != 2T_1=0`, typo predicts exact). Repair: correct all quotes and record erratum.
- **E2. Undefined `Z_q` exponent placeholder.** The seed synthesis report's Theorem 3 writes error `O(N^{-2 delta_q})` with a literal `delta_q = min_{g>1}(a_g/a_1 - 1/2?)` question mark. L2 computation flags the placeholder and claims a full exact-asymptotic/exponent classification; X2 should independently verify. Do not cite `delta_q` as defined until repaired.
- **E3. Distinct 2D thresholds `s*_Z2` and `s*_SU2`.** Scout R2 certifies `s*_Z2=sqrt(a*/2)=2.1225989154221008` and `s*_SU2=2.1225989508054869`, gap `3.538338608e-8`; it flags a seed E4 report that calls `sqrt(a*/2)` the 2D SU(2) threshold and says `2.122598951` is off by `3.56e-8`. Check: both roots recomputed, separation PASS; the seed `s_B=2.122598915422` is the Z2 value, not a drift. Repair: name the model with every threshold.
- **E4. Printed proof errors in the `(ALIM-mod-C)+(SCH_p)` route.** X1 audit confirms: step-(iv) uniform tail inference false as printed (`r_{K,j}=1/K` for `j<=K` has total 1 but tail `(K-2)/K -> 1`; repaired by monotonicity Lemma S `sum_{j>J} r^t <= C_p (C_p/J)^{(t-p)/p}`); step-(v) "strictly positive kernel => injective" false (`J_n/n`; analytic `1+(1/2)cos(x-y)` has rank at most 3); real-domain `(ALIM-mod-C)` does not imply `(SCH_p)` without the uniform fixed-tube holomorphic bound `(ANL)`; fixed-torus exact blocking requires `N_0 s in Z`. The conditional route survives after these repairs.
- **E5. L2 report-text inequality/normalization erratum.** X1 audit records that the P4 report's Theorem 3 text quotes reversed rational inequalities `(6/5)^4>2`, `(11/10)^8>2`, `(26/25)^20>2` and false lower constants `2^{1/4}-1>1/5`, `2^{1/8}-1>1/10`, `2^{1/20}-1>1/25`; its own check script uses correct witnesses `(7/6)^4<2`, `(13/12)^8<2`, `(31/30)^20<2` giving constants `1/6,1/12,1/30` and scaled `1/3,1/6,1/15`, so the qualitative threshold survives. It also omits the additive constant `c_K` in the kernel bound and inserts a spurious `e^{|c_K|}` in a kernel-difference estimate; shifting actions repairs both.
- **E6. Prime-obstruction sign convention.** The seed synthesis dossier gives `E_{N,1}=1/2` prime/composite with ray limit `e^{-2t}`; the seed synthesis report uses `1+1_{N prime}`; the B1 report records the corrected convention `E_{N,1}=2-1_{N prime}` (prime 1, composite 2, all-ray common limit `4^{-t}=e^{-2t}`, distinct prime/composite limits). The obstruction is unchanged.
- **E7. Live contradiction on eventual floor-ray compatibility.** The X3 report's Proposition 1.3 states eventual incremental exactness along `N_k=L^k N_0` iff the reduced denominator of `{N_0 s}` is a power of `L`, and its proof infers `denominator | L^{K_0} => power of L`. That inference is false: divisors of `L^{K_0}` are exactly `L`-smooth integers (all prime factors divide `L`). The S1 report (section E6 advisory) gives the counterexample `L=6, s=1/2, N_0=1`: `theta=1/2`, denominator 2 is not a power of 6, yet `T_{6^{k+1}}=6 T_{6^k}` for every `k>=1` (step 0 fails degenerately because `T_1=0`; `N_0=3` also fails step 0 and is exact for all `k>=1`). Exact check PASS. Repair X3 Proposition 1.3 to "reduced denominator is `L`-smooth", with `K_0` the least `j` with `L^j theta` integral; S1's "for all `K`" wording should read "for all `K>=1`".
- **E8. Scope corrections already established.** The literal coarse spatial-link transfer-spectrum identity is false for arbitrary positive actions in dimension >=2 (S1 R1, 4D Z2 dimension 131072 vs 8 and 2+1D recurrence order 11 vs 4); only partition-function/fibre-OS or Markov-order-1 pushforwards keep the all-`L` identity. The even-`L` sectorwise OPEN caveat is retired for the straight-path aligned-plane twist; only non-straight block maps keep a sector-break caveat (`Z_5`, `L=2`, label `1 -> 3`). X1 also clarifies that the Hilbert-Schmidt distance `1/K` in the sharp matrix family is to a `K`-dependent projection, not a fixed operator.

## 6. Constant audit (19/19 PASS)

`seed_constants.py` verifies: `c=2^-13`; 60-digit `delta=e^c-1=1.22077763383771076503e-4`; 60-digit `a*=9.01085231150215730609`; float agreement; `log(3/delta)=10.109464600170949`; `2/137=0.0145985401459854`; `log(3425/3416)=0.002631195787865`; `log 2 > c`; `s*_SU2=sqrt(9.010852611921/2)=2.122598950805474`; `s*_Z2=sqrt(a*/2)=2.122598915422101`; strict gap `3.538337e-8`; `X_inf=0.131211355967372`; `C_X=0.004360188981882`; 2D U(1) theta root at `gamma=1`, `s*=3.115124314062`, residual `<1e-12`; floor witness `T_6=4 != 3T_2=3`; true floor criterion 12,600/12,600; typo counterexample; `L`-smooth counterexample `L=6, s=1/2, N_0=1`.

## 7. Scope audit

- Automated scan of all 20 role claims for unflagged statements that actual 4D Wilson is proved/closed/refuted found 0. All read reports keep actual Wilson `(CTL)_s`, `(P)_s`, `(FV-LIM)`, `(RG-LIM)`, `(B_tun)`, Smith `E`, `(H2)`, and the mass gap `OPEN`.
- Explicit scope traps that must stay separated in the final card: 2D benchmark results (Z_q, U(1), SU(2)); finite-group D4/twist geometry; abstract positive trace-class spectra (Muntz-Blaschke converse, 8-sector equality family, finite-time non-identifiability); reflection-positive finite-dimensional 1D chain realizations; conditional bridge/consumer implications; and actual 4D SU(2) Wilson targets. None of the first six is an actual-Wilson proof.
- The strict-margin boundary must be written `< c` (and `< 2/137`) everywhere; the equality case is undecided by continuum limits alone (8-sector borderline family with identical limit traces at every box, one passing and one failing `(B_tun)`).

## 8. Limitations and handoff

- Snapshot is live: 8 of 20 reports had landed at 18:56Z; the remaining roles were working and the final card must re-run `lane_audit.py` after all reports land.
- No actual-Wilson item is closed by this audit; the highest-value open Wilson leaves remain uniform small-time tightness and integer-time convergence for L1, an infinite-atom density-of-states or escape exclusion for L2, the fiber/OS coarse-operator theorem for L3, the Wilson `(ALIM-mod-C)+(ANL)` or `(U)_ray` for L4, floor-smoothing for L5, a single-time box decision for L6, and actual-Wilson separators/consumer inputs for L7/L8.
- Handoff requests to the Chief: correct the ledger owner column (E1 table), rule on L7/L3/L8/L1/L2 claimant roles, assign or retire L6, refresh the stale live-status rows, and fold errata E1-E8 into the dossier, including the X3 Proposition 1.3 repair to `L`-smooth.

## 9. Post-snapshot adoption by the Chief (2026-12-24 ~00:10Z)

After the 18:56Z snapshot the Chief adopted the main reconciliation items in the live ledger and lane board: the ledger owner column was rewritten to the authoritative owner roster (the 8-row offset is closed); the live lane-status table was refreshed for all 20 roles; L7 was ruled as L2 substantive theorem owner, X2 independent verifier, F2 reproducibility support only; L8 pair B1/B2 allowed with B2 authoritative for constants; L6 recorded as an open lane gap with no primary owner; L5 marked closed at floor-arithmetic/abstract level with actual-Wilson floor smoothing OPEN; L3 adjudicated with the fibre/OS operator qualifier; and errata E1-E6 accepted (floor typo, `delta_q` placeholder pending L2 report, Z2/SU2 threshold split, route step-(iv)/(v)/(ANL)/floor quantifier repairs, P4 report repairs, even-L retirement, coarse-operator counterexample, prime sign convention). Outstanding at the time of writing: the X3 Proposition 1.3 `L`-smooth repair (E7), the L2 `delta_q` repair when its report lands, and the B2 authoritative constant reconciliation.

Final audit refresh at 2026-12-23T19:15Z: 20/20 claims, 15/20 reports landed (Deputy, L2, P1, P2, P4, E1, E2, E3, X1, X3, B1, B2, F2, S1, H1), 2 submissions recorded (E3 and B1), 0 stale live-status rows, 0 primary claims off assignment, 0 overclaim flags, 19/19 constant checks PASS. The owner-cell comparison against live lane claims shows only three residual rows: L4 differs by a secondary cross-link (L1 theory's time-set input, not a duplicate lane); L7 lists one related threshold role in addition to the three primary owners; L6 is the genuine no-primary-owner gap already recorded. Pending reports: Chief, L1 theory, P3, X2, F1.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
