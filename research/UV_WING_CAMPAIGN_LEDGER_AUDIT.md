# UV-wing resampling campaign: ledger, lane-board, and scope audit

## Integrator card

- **Exact claims / labels.** `PROVED` (exact deterministic scripted ledger audit, pure Python 3 standard library): full claim coverage across the campaign's 20 lanes (20/20 claim files on final scan), seven reports on file with Integrator cards and reproducible logs, and 20/20 claims and 20/20 reports in the predecessor C16 sibling record. Eight canonical inherited constants and the accepted tilted-parity correction (`lambda_1=1-eps` with non-sharp `a/b=(1-eps)/(1+eps)`) verified verbatim. Zero unqualified uses of the superseded tilted-parity formula; zero heuristic actual-Wilson scope-leak candidates across sibling claims and reports. `OPEN` (adjudication items for the Chief): five erratum-watch items, three ledger-to-lane-board owner-pointer mismatches, a redirection not yet recorded in a redirected lane's claim, stale allocation/dossier fields in the live ledger, one lane-target relabel, six method-distinct primary-overlap items, 13 claims without a report at scan, and two ledger items with no dedicated primary owner. Actual 4D SU(2) Wilson targets and all eight mathematical ledger items remain `OPEN`; the audit moves no proof claim.
- **Scope.** Governance and ledger integrity only: campaign lane claims, reports, status, inherited constants, scope discipline, and lane-board status. No theorem is proved or refuted here; no proof thread is duplicated.
- **Constants.** Verified canonical forms: Gaussian bound `E_n >= (m/M) Var`; bounded-density bound `a/b`; smooth counterexample ratio `(3 eps^2 + eps^4)/(1+eps^2)`; tilted-parity exact `lambda_1=1-eps` and `a/b=(1-eps)/(1+eps)`; finite `Z2` `a/b=1/81`; volume density-ratio decay `((1-t)/(1+t))^{L^2}`; exponent ceiling `gamma <= 6`; bridge endpoint `varpi=min(1/2,1/C_A)/Gamma`; 4D Wilson density gate `exp(-beta S_max)`. 47 bounded-density/parity mentions and 20 covariance-condition-number mentions matched expected forms with 0 contradictions.
- **Files.** `PUBLIC_REPORT.md`; companion reproducible audit script and logs archived with the submission package.
- **One-line public summary:** A pure-stdlib ledger-officer audit of all campaign lanes finds full claim coverage, verifies inherited constants and scope discipline, flags stale ledger pointers and erratum-watch items, and updates only the lane-board status column; actual Wilson targets remain OPEN.
- **Opening exploited:** the predecessor campaign's Chief adjudication and accepted errata, plus the launch ledger/lane board where all eight items were re-opened `OPEN` with no status, overlap, constant, or scope audit. One lane independently reported an owner-pointer typo in the launch ledger; this audit generalizes the pointer check and reconciles predecessor and current coverage.
- **Ledger item moved:** bridge/governance audit delivered (governance integrity status only); no mathematical item status changed; no actual-Wilson proof status changed (`OPEN`).

## 1. What was checked

A pure-stdlib Python audit script scanned every current campaign lane's claim, status, and report files plus the predecessor C16 sibling lanes, parsed claimed primary and secondary ledger items, separated cross-cutting/governance lanes from dedicated proof/computation lanes, verified accepted seed constants in their source reports, scanned for forbidden old constants and unqualified actual-Wilson proof statements, checked Chief files for staleness or contradictions, checked the lane-board status table against actual claims, and ran positive and negative detector controls. Output is deterministic apart from the UTC scan timestamp and live filesystem state.

## 2. Coverage snapshot (final scan 2026-12-24 01:06:44 UTC)

- **Current campaign claims:** 20/20 present.
- **Current campaign reports:** 7/20 on file at final scan (including this audit); each has an Integrator card in the first 25 lines and a reproducible log. Thirteen claims were reportless at scan (in-progress).
- **Status files:** none; status is carried in claim status fields and the lane board.
- **Predecessor C16 sibling record:** 20/20 claims and 20/20 reports.
- **Checks:** 27 PASS / 0 FAIL, comprising 8 seed-constant checks, 5 detector controls, and 2 (Integrator card + reproducible log) checks for each of 7 landed reports.
- **Dedicated primary coverage:** six ledger items have dedicated primary lanes; two items (the finite-volume testbed item and the gauge-variant/physical separator item) had no dedicated primary owner at scan (only cross-cutting formalization, reproducibility, or secondary mentions).

## 3. Findings register (54 flags at final scan)

- **Stale live dossier (1):** dossier still reads `Seeded only`; no campaign verdict card or proof chains populated.
- **Stale ledger allocation list (1):** the live ledger still lists 10 lanes as unclaimed reserved lanes although their claim files have landed; its verdict card has only two rows and no current claims accepted yet.
- **Stale redirect conflict (1):** the live ledger's redirect note for one theory lane contradicts the Chief's current directives and that lane's claim.
- **Directive redirection not recorded (1):** one redirected proof lane's claim still advertises the original bounded-density extremal computation, creating duplicate-work risk with the lane that owns the sharp constant; the lane must record its redirection.
- **Erratum-watch items (5):** see §4.
- **Ledger-to-lane-board pointer mismatches (3):** the launch ledger's owner-pointer columns for the last three ledger items point to lanes whose lane-board assignment is a different item; one lane independently flagged the first of these typos.
- **Primary overlap (6):** six ledger items have multiple dedicated primary claimants; all are method-distinct on current claims (proof vs red-team, analytic vs certified computation, distinct sub-targets, or distinct bridge deliverables), except the unresolved redirection risk above.
- **Reportless claims (13):** remaining claimed lanes had not yet filed reports at final scan.
- **Status files missing (20):** no separate status files; status fields and lane board only.
- **Lane-target relabel (1):** one computation lane claims a different ledger item than its original lane-board focus; Chief directives explicitly accepted this relabel.
- **Unclaimed dedicated lanes (2):** the finite-volume testbed item and the gauge-variant/physical separator item lacked a dedicated primary owner at scan.

Resolved between scans: one late-arriving red-team claim resolved the only missing-claim/stalled-lane flag; a first audit sweep flagged six stale lane-board status cells, which were corrected by this audit's status-only update (now 0 stale cells).

## 4. Red-team and erratum watchlist (5)

1. **Finite `2x2` periodic `Z2` gauge-sector wording:** one computation lane argues the accepted gauge-invariant sector is incomplete: cycle-space dimension `E-V+1=5`, `32` gauge orbits, `31` nonconstant characters (3 plaquette + 2 winding loops), not a 7-dimensional sector or 8 physical states. The enumerated `a/b=1/81` is not disputed. Needs referee/Chief adjudication before an erratum is logged.
2. **Nonabelian matrix-equality constraint:** one red-team lane argues `W_{C1}=W_{C2}` at distinct basepoints is not gauge-invariant for nonabelian holonomy; another report uses matrix equality (`Var=1`) as a constrained hidden-mode testbed alongside trace equality (`Var=4/5, 4/19, 68/83`). Scope/label adjudication needed; trace-equality results unaffected.
3. **Gauge-invariant operator identity:** one proof lane argues that equating a full mean-zero `L^2` resampling infimum with the bounded gauge-invariant infimum is unjustified because raw-link conditional expectation does not preserve the gauge-invariant subspace. This potentially affects the operator-rate chain for the fine/fibre target; needs exact finite-testbed decision and referee/Chief disposition.
4. **Bridge errata:** a landed bridge report issues two errata to the predecessor bridge: (a) a Gram-parameter mislabel in an evaluation at zero (all sample numbers survive); (b) an undefined exponent constant, with the quoted theorem giving a sharper exponent by factor 2 without changing the no-go conclusion. Chief to record or reject.
5. **Upper-density-bound sharpness:** one theory claim targets whether the finite upper density bound is essential to the bounded-density barrier via an `a>0, b=infty` subspace/mixture with `lambda_n -> 0`; claim only at scan (no report), so watchlist pending proof/certificate. If confirmed it sharpens predecessor scope without contradicting the `a/b` theorem.

## 5. Scope and constant audit

- **Seed checks:** 8/8 PASS.
- **Forbidden old formula:** 0 unqualified occurrences in campaign sibling documents; qualified supersession mentions are allowed by detector controls.
- **Actual-Wilson scope leak heuristic** (actual/4D SU(2) Wilson paired with an unqualified proof label): 0 candidates across all sibling claims and landed reports; landed reports explicitly keep actual Wilson `OPEN`.
- **Detector controls:** 5/5 PASS (bad old formula detected; qualified supersession allowed; unqualified Wilson leak detected; scoped OPEN statement ignored; ledger-item range parser expands correctly).
- **Report integrity:** 7/7 landed reports have an Integrator card and reproducible log.

## 6. Lane-board action taken

Only the lane-board status column was updated (19 rows) to reflect audited claim and report presence; no assigned-lane text and no Chief-owned ledger, directives, or dossier file was edited. After the update the audit reports zero stale lane-board status cells. One stale assigned-lane text (a row still saying a lane is unclaimed/redirected while directives assign it a specific ledger item) remains a Chief text edit flagged in §3.

## 7. Ledger status change and next actions for Chief

- **Bridge/governance audit:** moved from `no campaign board/overlap/scope audit` to **audit delivered**; actual-Wilson bridge edges `OPEN`; no new mathematical theorem.
- **Mathematical ledger items and actual Wilson targets:** unchanged (`OPEN`). Watchlist challenges are flagged for adjudication, not accepted or refuted by this audit.
- **Priority Chief edits:** (1) record the redirected lane's redirection in its claim/report or close it; (2) refresh the live ledger allocation list and verdict card and remove the redirect conflict; (3) correct the three last-item lane pointers; (4) populate or mark the dossier live; (5) assign or close dedicated ownership for the two unowned ledger items and refresh report coverage as outstanding reports land; (6) log or reject bridge errata and watchlist items after referee input; (7) adjudicate the six primary-overlap items with current evidence.

## 8. Limits and credits

- Snapshot at the final scan timestamp while the wave is active; later claims/reports can change counts and resolve findings. Claim-field parsing and scope-leak detection are heuristic with manual adjudication; report status is presence-based. The audit checks seed-constant presence and reported pass counts, not full proof correctness, which belongs to the independent referee and the Chief.
- Credits: predecessor Chief adjudication and errata; one current computation lane for independently noticing the first ledger pointer typo; sibling claims and reports as read-only evidence. No external material copied.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
