# Campaign C01 lead ledger and lane integrity audit

## Integrator card

- **Exact claims / labels:**
  1. **Ledger/lane reconciliation for C01-L1..L8 (`PROVED`, line-locked live-board check).** All 20 campaign roles filed a claim, all eight ledger items have at least one claimed owner whose lane-board row names it, and the only binding ownership defect - the launch ledger attaching the certified-computation lane as sole owner of the purity/multiplicity item instead of its lane-board assignment - is resolved by the Chief's ruling (seeding defect; C01-L6 shared support). At snapshot 18/20 reports had landed; only the E3 testbed lane and this audit were pending. All 18 canonical child check logs pass with 0 FAIL.
  2. **Critical retraction propagated (`COUNTEREXAMPLE` to the claimed exact block-class supremum; obstruction survives as `PROVED`).** The exact full-class supremum `sup_{0<=K<=e^{3 beta}I} X_T = log dim H_N`, its attainment, and `M_eff=dim H_N-1` are **retracted**: a scope audit gives an explicit 18-state span at beta=1, N=1 with `X_T=log 18>log 15` (stronger `X_1>=log 34.11236`), and an independent red-team report strengthens the true full-class supremum to `+infinity` (`log 65>log 15`, `log 4641>log 1359`); a clean-room replication independently refutes the literal statement. The exact `log dim H_N` theorem survives only for the supported/compressed class `K=P_N K P_N` (equivalently `P_N R P_N`). The retraction is recorded in the campaign ledger, dossier, directives, and lane board.
  3. **Retraction/erratum propagation gaps (`CONTRADICTION`/`ERRATUM` findings).** The Chief's synthesis report still presents the retracted full-class supremum as `PROVED` and omits the counterexample reports; the scout report still cites the old exact-supremum phrase; the consumer-DAG v2 report, claim, and DAG still import the exact `log dim H_N`/`M_eff=dim_H_N-1` node without the retraction. These three must be corrected before public integration. The red-team reports also record minor errata: the PSD-index log footer should report largest failing `T=15` and `T=26`; `T_cert(2)=27` has only a 3.7% margin and flips under +0.1374% relative perturbation (remains `PROVED-CONDITIONAL`); `a_star_lo=-log(delta.lo).hi` is an upper endpoint, not a lower bound.
  4. **Unintegrated stronger fixed-slice ceiling (`PROVED / CERTIFIED`, actual 4D SU(2) Wilson fixed slice).** A newly landed report proves on the actual untruncated spatial `(1,1,1)` slice at pinned beta=1: `L_lo=11.836057684... <= Tr T`, `lambda_max(T) <= U_hi=9.508011197...`, `X(1) > 0.219015881... = 1794.18c > 1/5 > c=1/8192`, for the fixed slice only (not the moving principal box). This is much stronger than the earlier class-sharp fixed-slice bound `X_1 > 23.0356c`; both are true and consistent, and the Chief's report/ledger does not yet cite `1794c`.
  5. **Shared constants and seed provenance (`PROVED`, exact rational arithmetic).** `c=1/8192`; `delta=e^c-1=1.220777633837710765...e-4`; `a_*=log(1/delta)=9.010852311502157306...` (stale `...839` rejected, offset `6.817e-13`); `186/2821=0.065934...`; `log(60/31)=0.660357...>2/137>c`; `Phi_*(c)=2.7942523523224948e-5<Phi_vol(c)=2.301490971685e-4<2/137`; `512c=1/16>2/137`, floor-safe `R=18` fails and `R=19` holds `8(32/63)^(19/2)<2/137` (ratio `0.878962`); pinning `q16=2^34/63^8=6.923018e-5<c`, `q15=9.713835e-5<c`, `q14=1.362969e-4>c` (16 minimal for exponent>=8, 15 minimal for `<c`); `O(864)`/word-boundary 864 has zero occurrences across the ten seed artifacts.
  6. **Actual-Wilson open status (`OPEN`).** Moving principal tuned box `(B_tun)/(FL_princ)`, sequence form `(B°)`, `(P)`, `(P)_s`, Smith `E`, mass gap, and `(H2)` remain OPEN. Only the fixed `(1,1,1)` beta=1,T=1 actual-Wilson ceiling is proved; block-class, finite-slice, abstract-spectrum, 2D, 3D, finite-group, rotor, free-field, and external SU(3) results remain comparators/obstructions only.
- **Scope:** Campaign C01 ledger/lane integrity, shared-constant verification, retraction/erratum propagation audit, and live sibling classification. Deputy/ledger-officer lane only; no proof-thread duplication.
- **Constants:** `c=1/8192`; `delta` interval width `1.52e-71` containing `1.220777633837710765e-4`; `a_*` interval width `1.04e-42` containing `9.010852311502157306090797...`; `186/2821=0.065934...`; `a_*-186/2821>8.9449`; `log(60/31)=0.660357...`; `Phi_*(c)=2.7942523523224948e-5`; `Phi_vol(c)=2.301490971685e-4`; `2/137=0.01459854...`; `8(32/63)^(19/2)/(2/137)=0.878962...`; `q16=6.923018e-5`; `log15=2.708050`; `log18=2.890372`; `log1359=7.214504`; `X(1)_{lower}=0.219015881=1794.18c`; `R_*=5.17079056`; `C_*=1708/25`.
- **Files:** `REPORT.md` (this report), `LANE_AUDIT.md`, `audit_checks.py`, `audit_checks.log` (38 PASS / 0 FAIL), `lane_snapshot.json`; provisional audit note appended to the campaign lane board.
- **One-line public summary:** Line-locked audit of the tuned-box Wilson campaign ledger: verified shared constants, confirmed the full-class block-supremum retraction and its propagation gaps, ordered the fixed-slice ceilings (`>23.0356c` and `>1794.18c`), and flagged stale board rows, pending lanes, and red-team errata for Chief action.
- **Opening/seed exploited:** Prior-wave adjudicated baseline and audit; the campaign's ten seed artifacts; the live campaign ledger, lane board, directives, dossier, and all 20 sibling claims/reports/check logs; the scope-audit counterexample, independent red-team refutations, clean-room replication, and newly landed computation/theory/bridge/formal reports.
- **Ledger item(s) moved:** C01-L1/L5 exact block-class supremum restated as retracted for the full class (`+infinity`) and proved only for the supported class, with errata propagated/flagged; C01-L1 fixed beta=1 actual-Wilson ceiling ordered (`>23.0356c` and stronger `>1794.18c`); C01-L1..L8 evidence, ownership, labels, and open gaps reconciled with the live lane board; five-item Chief action register delivered.

---

## 1. Opening -> result -> ledger status change

The campaign launched with eight OPEN ledger items seeded from the prior-wave adjudicated state and a lane board covering the Chief, Deputy, four proof/breach roles, three computation roles, three red-team roles, two bridge/consumer roles, two formal/repro roles, a scout, and a wildcard. A major late-breaking result - a counterexample to the claimed exact block-class supremum - arrived while the campaign was live and split the record: the live ledger, dossier, and directives were amended, but the Chief's synthesis report and two consumer-facing reports still carried the retracted theorem.

This audit resolves or flags each item with exact rational checks and line-locked text extraction. Result: all 20 claims are present, all 8 ledger items have claimed owners, all 18 landed canonical child logs have zero failing checks, the retraction is confirmed and strengthened to an unbounded full-class supremum, and the remaining propagation gaps, stale board rows, pending lanes, and red-team errata are recorded for the Chief. Ledger status change: C01-L1/L5 retraction confirmed and propagated in the four Chief-owned files; C01-L1 fixed-slice ordering and the newly landed `>1794.18c` certificate integration flagged; C01-L1..L8 status/scope reconciled in `LANE_AUDIT.md`; Chief action register delivered.

---

## 2. Ledger and lane findings

| ID | Class | Finding | Action |
|---|---|---|---|
| R-1 | **CONTRADICTION** (Chief report vs live ledger) | The Chief's `REPORT.md` still states `sup_{0<=K<=e^{3 beta}I} X_T = log dim H_N` as `PROVED` in its Integrator card, opening, verdict card, ruling, and next-action sections, and never mentions the scope-audit counterexample or independent refutations; the live ledger/dossier/directives/lane board are corrected and record full-class `+infty`. | Regenerate the Chief report/public candidate under the retraction (or issue an explicit erratum) so it matches the live verdict card before integration. |
| R-2 | Erratum propagation | The scout report still describes the computation report as "block-class exact supremum `log dim H_N`" and lacks the erratum tag, despite its own scope-audit request to append the correction. | Append the counterexample correction; keep the delta map/attacks as accepted mapping only. |
| R-2b/c | Erratum propagation | The consumer-DAG v2 report, claim, and DAG still import the exact `log dim H_N` / `M_eff=dim_H_N-1` node without the retraction; the scope-audit report had already warned the DAG must import the correction. | Relabel the node obstruction-only; full class unbounded `+infty`; restricted `K=P_NKP_N` gives `log dim H_N`; withdraw exact `M_eff`; regenerate DAG/report. |
| R-3 | Stale board snapshot | The lane board, ledger, dossier, and directives still say the wildcard slot has no claim/is absent; its claim, report, and 22 PASS/0 FAIL checks landed after the Chief's 20:56 UTC snapshot. | Refresh all four files to 20/20 claims and list the wildcard report as landed/pending review. |
| R-4 | Stale claim status | The Chief's and scope-audit role claims still say `IN PROGRESS` despite landed reports/checks (the formalization claim also lacks a status line). | Update those claim statuses to COMPLETE/DONE; add status line to the formalization claim. |
| R-5 | New result not integrated | The newly landed fixed-slice certificate proves actual-Wilson fixed `(1,1,1)` beta=1 `X(1)>0.219015881=1794.18c>1/5>c` (6 PASS/0 FAIL), far stronger than the earlier class-sharp `>23.0356c`; the Chief report/ledger cites only the latter. | Integrate as the strongest fixed-slice actual-Wilson lower bound; keep the class-sharp theorem; explicitly note non-contradiction and fixed-slice-only scope. |
| R-6 | Pending/unaccepted lanes | E3 testbed lane (C01-L3/L7) has no report/checks yet; the P3 lane's intermediate live log had 136 PASS/6 FAIL but was superseded by final 143 PASS/0 FAIL + report; the certified-computation report landed with 66 PASS/0 FAIL + 19/19 corruption rejections. | Chief reviews the newly landed theory/computation/red-team/bridge/formal/wildcard reports; monitor E3 until report lands; treat final logs, not intermediate live logs, as evidence. |
| R-7 | Red-team errata to register | PSD-index log footer "(largest failing T<T_cert: 1)" should read 15 (beta=3/2) and 26 (beta=2); `T_cert(2)=27` gap 3.7% flips under +0.1374% relative perturbation; `a_star_lo=-log(delta.lo).hi` is the upper endpoint not lower; an earlier printed agreement holds only to 10 significant digits; exact two-sided optimum independently confirmed with strict ordering `U_C<U_Shift<U_Phi<delta_N^sharp`. | Add to campaign errata register; keep conditional labels; no change to core constants. |

---

## 3. Exact constant and identity audit

`audit_checks.py` uses only Python 3 standard library (`fractions`, `decimal`, `math`) with outward rational intervals and exact integer comparisons. All 38 checks pass in `audit_checks.log`.

| Area | Certified result |
|---|---|
| Core constants | `c=1/8192`; `delta` interval width `1.52e-71` contains `1.220777633837710765e-4`; `a_*=log(1/delta)` interval width `1.04e-42` contains `9.010852311502157306090797...`; stale float offset `6.817e-13`; `186/2821=0.065934...`; `a_*-186/2821>8.9449`; `e^c<60/31`; `log(60/31)=0.660357...>2/137>c`. |
| Consumer maps / ascent | `Phi_vol(c)=2.301490971685e-4<2/137`; `Phi_*(c)=2.7942523523224948e-5<Phi_vol(c)<2/137`; `512c=1/16>2/137`; exact integer floor-safe `R=18` fails, `R=19` holds `8(32/63)^(19/2)<2/137` (ratio `0.878962`). |
| Pinning chain | `q16=2^34/63^8=6.923018e-5<c`; `q15=9.713835e-5<c`; `q14=1.362969e-4>c` (16 minimal for exponent>=8, 15 minimal for any `<c`, 14 fails). |
| Sharp compression witness | `K=[[1/5,2/5],[2/5,4/5]]` PSD trace 1 det 0; residual eigenvalues `48/5,-12/5`, norm `48/5=M a^2 b/(2a-b)`; `(2sqrt(r)+r)/(sqrt(r)/(2-sqrt(r)))=4-r` at `r=1/9`. |
| Two-sided optimum sample | `C(2/11,3/4)=1/24`; `w^2=s^2+rho^2(4-s^2)`; branch meet `C=s^2=1` at `mu=0,s=1`. |
| Symmetry blocks / dimension | `N=4` 10 block sizes `64,37,92,100,92,76,58,21,15,30`, `21,842` params vs `924,120` full (`42.31x`); block sums `285`, `96`; `log15=2.708050`, `log18=2.890372>log15`, `log1359=7.214504`; `c_2 c_0^2=0.0566456129>c_1^3=0.0200118453`. |
| Fixed-slice ceilings | Earlier class-sharp `X_1>23.0356c` and newly landed `X(1)>0.219015881=1794.18c>1/5>c`; reported `L_lo=11.836057684>e^c U_hi=9.508011197`; both fixed slice only. |
| Seed text | All ten seed artifacts present; `O(864)`/word-boundary 864 hits `0`; sharp two-block terminology present. |
| Live board | 20/20 claims; 8/8 items with claimed owners; 20/20 lane-board slots; retraction propagated to ledger/dossier/directives/lane board; `+infty`/unbounded recorded; scope-audit counterexample `log 18>log 15`/`34.11236`; all 18 canonical logs 0 FAIL; 172/0 clean-room; Lean compile/axiom exit 0; red-team refutations present; overlap/seed-correction/OPEN-scope checks pass. |

---

## 4. Live sibling classification

All 20 campaign roles filed claims; 18 reports landed at snapshot (only the E3 testbed lane and this audit pending). Reports and checks classify as:

- **Accepted / consistent with ledger:** exact two-sided optimum (two independent methods, both sharp, strict ordering confirmed); Renyi duality and finite-order quantifier obstruction (abstract spectra only); three-function fixed/sub-principal obstruction refinement (`V_T^(3)>V_T` all `T>=3`, principal tuning survives); symmetry-reduced truncation package with conditional PSD-index certificates and exact block tails; certified computation/PSD/Sturm/2D+0+1D benchmarks; clean-room manifest rerun (172/0, 22 hash pins, tamper 14/14); Lean Init-only rational core (50 PASS, 58 theorems, standard kernel axioms/none); scope audit counterexample and consumer theorem card v2 + mass-gap rate schedule; scout delta map; wildcard universal PSTS ascent (`G(c)<x_*`, ascent ratio 1).
- **Requires erratum/retraction propagation:** Chief synthesis report (R-1), scout report (R-2), consumer-DAG v2 report/claim/DAG (R-2b/c).
- **Pending:** E3 testbed lane; the P3 lane's intermediate failing live log is superseded by its final 143 PASS/0 FAIL report (R-6).
- **Overlap verdict:** no duplicate proof lane survives. The two exact two-sided-optimum lanes are an explicitly sanctioned distinct-method adversarial cross-check and agree; the block-class retraction resolves the former four-way overlap; the two consumer lanes are complementary after the DAG erratum; formal/repro lanes hold distinct artifacts; the two fixed-slice ceiling reports are consistent with ordered strengths (`>23.0356c` vs `>1794.18c`).

---

## 5. Reproducibility

Run `python3 audit_checks.py` in the report directory. It reads only the ten seed documents, the live campaign ledger/lane/directive/dossier files, and the 20 sibling claim/report/check-log files; it writes `audit_checks.log` and `lane_snapshot.json`. Output is deterministic except for the UTC snapshot timestamp and the live sibling snapshot. No network, no third-party packages, no Lean, no proof-lane edits. Detailed findings, sibling table, item matrix, overlap audit, and ordered Chief actions are in `LANE_AUDIT.md`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
