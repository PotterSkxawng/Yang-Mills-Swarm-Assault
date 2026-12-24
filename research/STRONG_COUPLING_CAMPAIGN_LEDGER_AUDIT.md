# Strong-coupling polymer positivity campaign: live ledger, lane, and erratum audit

## Integrator card

- **Exact claims / labels:**
  1. **Coordination/ledger audit (not a proof theorem):** at the final snapshot all 20 campaign lanes had filed a claim and a report; 18 of 20 were accepted on the live verdict card: lanes 162, 163, 164, 165 (partial: C3 arithmetic and low-shell diagnostics only), 166, 167, 168, 170 (with n=11-term erratum), 171, 172, 173, 174, 175 (with margin and A20 corrections), 176 (same), 177 (with degree-2-bound scope caveat), 178, 179, 180. Lane 161 (Chief final synthesis) had a report present without an accepted verdict row; lane 169 had a report present but was not accepted because its `run_all.log` fails (`ValueError` in `run_all.py` / `exact_lib.py`). No proof ledger item is moved by this slot; the change is governance/live-ledger state (audit accepted as a governance record; Chief adjudication log at 20:25 UTC).
  2. **Exact seed and erratum arithmetic (`PROVED`, exact rational/integer checks, all PASS):** `L(k,k)=2^k/(k+1)` for k=1..10 (`1, 4/3, 2, 16/5` at k=1..4); `L(2,2,2)=8/3` (perfect-matching count `nadm=8`); all-twos seam weights for link degree r=2..6 are `4/3, 8/3, 8, 1088/45, 4832/63`; `L(1,2,3)=2`; `L(1,1,4)=0`; `beta_W=55615/100000=11123/20000`; legacy certificate `total=0.014991719078`, margin `8.280922e-6`; corrected certificate `total=0.014991710658`, margin `8.289342e-6`; n=11-adjusted witness total `0.014998990690`, margin `1.00931e-6` (delta vs corrected margin `7.280032e-6`, matching reported n=11 term `7.28158e-6`); gap lower bound `5.8356204651e-5` via 40-term positive `atanh` divided by `T_0=11608`; `N_p(12,16)` correction `(90,2772)` to `(80,2728)` (delta 10,44; weighted delta 648); ceiling ordering `0.553<0.5541<0.556<0.55615<0.5568<0.557`; `A20=65974697/5308416` combined with the known beta^20 term reproduces full `[beta^20]E_c1=634457894989/43834436222976000`.
  3. **Seating status:** the first seating contradiction (lane 164 listed under ledger item L2 while its claim named L3 primary) was resolved by the Chief at 19:50 UTC (`L2` lanes 166,170; `L3` lanes 164,167,171,173,177). **Open:** lane 180 claims L6 primary (+L7, L5 secondary), but the ledger seating note still says lane 180 remains unclaimed and the L6 owner cell lists only lanes 173,177. **Open:** the 20:25 adjudication log says "only lane 169 (no report)" while lane 169 `REPORT.md` exists (not accepted; `run_all.log` fails).
  4. **Overlap register:** lanes 164 and 167 on the F=18 two-doubled-plaquette shell were ruled at 18:40 and both accepted reports cross-confirm the same 540 pairs and `889904/9` aggregate (lane 164 delivered the certified shell bound; lane 167 pivoted to amplitude classification). Lanes 175 and 176 duplicated the corrected-certificate headline; resolved at 19:50 (lane 176 owns constants/certificate, lane 175 cites it and keeps the unique consumer DAG). Lanes 168/163/169/166/170/173/177/178 overlaps were accepted as verification with citation. Cross-campaign lane 420 audit was coordinated with lane 173.
  5. **Failing logs:** lane 169 `run_all.log` ends in `Traceback` / `ValueError: not enough values to unpack (expected 4, got 2)` at `run_all.py` line 137 to `src/exact_lib.py` line 113; report present, not accepted. Lane 171 is accepted but auxiliary `toy_z2.log` ends in `AssertionError` at `toy_z2.py` line 52 (`closed_counts == {0:1,2:4,4:1}`); clarify whether the Z_2 toy warning relies on it (main census cross-confirmed by lanes 164 and 167). Lane 164 `eval_shell.log` failure was fixed/cleared and lane 164 accepted 20:35.
  6. **Adjudicated errata to carry into public text:**
     - **n=11-term omission (resolved):** lane 179 shows fixed-coupling profile rows omit the non-mod-2 n=11 term `R_n11=4x^12*4800+4x^16*39321600`: at `beta=0.55615` `R_n11=7.28158e-6` reduces margin `8.289342e-6` to `1.00931e-6` (still >0; `T_0=11608` and gap unaffected); at `beta=0.600203` `R_n11=1.857857e-5` flips `+3.2453e-6` to `-1.5333e-5`, withdrawing F4*/0.600203 (prior-wave C07-R1). Lane 170 was accepted with this erratum: its F4* 0.600203 feasibility, bracket lower endpoint, and narrowed tail-rate brackets are superseded/provisional; its infeasibility at 0.600212, F3* infeasibility at 0.557 and 1.1, local ladder, and verifier stand. Lane 164's certified two-doubled shell bound `R_caps18_2d<=3.056e-11` at 0.556 reduces the n=11-corrected margin by about 3e-11 to about 1.00928e-6 > 0 (witness survives). Lanes 173 and 178 replays still lack an n=11 assertion.
     - **A20 supersession (resolved):** lane 179 verifies prior-wave A20 is known: `A20=65974697/5308416`, full `[beta^20]E_c1=634457894989/43834436222976000` (Deputy exact check PASS). Chief records A20/Borel superseded; report text in lanes 175,176,161,178,170 still lists A20 OPEN and must carry the erratum annotation; retire A20 attacks.
     - **Degree-2 support bound unresolved:** lane 172 exact counts `6,105,2282,53928` vs `6,30,150,750` (fixed-root `1,20,458,11132` vs `1,5,25,125`) refute `6*5^{n-1}`; the `B_deg2` all-order derivation stays `PROOF SKETCH WITH GAPS` (numeric formula `1.538812106e-5` unchanged). Lane 165 was partially accepted for C3 entropy arithmetic and low-shell diagnostics only; its C1/C2/C4 claims (`B_deg2=7.694060531e-6` via a `3*5^{F-1}` count, single-sheet tail, uniform k>=2 bound) are not accepted as PROVED and remain `PROOF SKETCH WITH GAPS` pending independent verification of the closed-map Lemma 1; its sentence calling the inherited `6*5^{n-1}` bound valid must be restricted to closed maps. Lane 172 also notes a labels-only erratum in accepted lane 168 (base profile `{2:32}`, full link-degree profile `{2:28,3:4}` swapped; weights and conclusions unaffected).
     - **Coupling normalization (lane 174 accepted 19:25):** thresholds use standard `beta_W=beta_N(h)`, not `beta_N/4`; sharp `beta_N/beta_*` is 4x the conservative `beta_eff=beta_N/4` column (`>=1.1026e8` vs `>=2.7566e7` at crossover; `>=4.3618e8` vs `>=1.09045e8` at 0.55615). Conservative ratios in lanes 175/176 are valid lower bounds; annotate and use sharp values in public text. Lane 174 also gives a `c=0.05` counterexample at `beta_*=0.600203` (sharp `c>beta_*/12=0.0500169166...`) and `(H2)_diag` coverage fractions 14.012%, 4.287%, 3.973%.
     - **Local-zero reinterpretation (lane 180 accepted 20:05):** exact re-centering of `log P_78` at `w0=3/100` converges on radius `11/1000` (Sturm/Rouche) covering `w_cube(2.2)`, and similarly for the 2^4 torus `P_64`; hence `beta_localzero=1.96162046...` is an unshifted origin-Taylor/Mayer radius ceiling, not a finite-star/finite-box positivity no-go at crossover. Regular-tree uniqueness `2.1449402492<2.2` remains the sharp local method ceiling; accepted lanes 168 and 174 wording should carry the scope note.
     - **Lane 177 caveat:** accepted 19:40 for Lean core and series arithmetic; its `B_deg2` all-degree-2 sector conclusion inherits `PROOF SKETCH WITH GAPS`; its report text still labels `B_deg2` PROVED/certified.
- **Scope:** campaign coordination and ledger audit only; no proof result is claimed here. All mathematical inputs belong to the fixed-coupling 4D SU(2) strong-coupling polymer/sheet programme under their owners' labels. No actual 4D SU(2) Wilson weak-coupling, mass-gap, crossover, continuum, existence, or Clay claim is made; actual-Wilson targets remain OPEN.
- **Constants:** `beta_W=11123/20000`; `F_s=3/200`; `q_s=1001/1000`; `T_0=11608`; legacy margin `8.280922e-6`; corrected margin `8.289342e-6`; n=11 term `7.28158e-6` / margin `1.00931e-6`; gap `5.8356204651e-5`; link weights `4/3, 8/3, 8, 1088/45, 4832/63`; `L(1,2,3)=2`; `L(1,1,4)=0`; support counts `105, 2282, 53928` vs `30, 150, 750`; `A20=65974697/5308416`; full beta^20 `634457894989/43834436222976000`; shell bound `R_caps18_2d<=3.056e-11` at 0.556.
- **Files:** `CLAIM.md`, `audit.py`, `lane_audit.json`, `audit.log`, `dump_claims.py`, `REPORT.md`, `REPORT_PUBLIC.md` in the work area; live board and deputy-directive updates in the campaign lane board and directives files.
- **One-line public summary:** Independent ledger audit of a 20-lane strong-coupling polymer positivity campaign: 20/20 reports present, 18 accepted (one partial with held claims), one failing run gate, one unaccepted Chief synthesis, and resolved escalations over the omitted n=11 term, A20 supersession, the degree-2 support-count erratum, coupling normalization, and local-zero scope.
- **Opening exploited:** launch and live state of the campaign ledger, lane board, and directives plus sibling claims, reports, and logs; prior-wave seed reports for constant-fidelity checks.
- **Ledger item moved:** governance across the campaign's eight ledger items (no proof item moved): audited live lane board with seating tracked, overlap register maintained, failing logs recorded, support-count/margin/n=11/A20/coupling/local-zero errata propagated, and pending-report conflicts escalated and adjudicated.

---

## 1. Method and reproducible audit

`audit.py` (pure Python 3 stdlib, deterministic given workspace state, UTC-stamped) reads the campaign ledger, lane board, directives, every campaign claim, sibling files and top-level logs, parses ledger seating vs lanes vs claims vs accepted verdict-card rows, scans logs for fail markers, computes seed exact checks with `fractions.Fraction`, `Decimal`, and exact matching enumeration, and writes `lane_audit.json` and `audit.log` (exact UTC stamp in the log). Run `python3 audit.py` from the workspace root. Recorded final snapshot: `audit_utc=2026-12-24T00:26:05Z`.

## 2. Lane census (final snapshot)

| Lane | Role | Primary item(s) per claim | Final state | Evidence / notes |
|---|---|---|---|---|
| 161 | Chief | all L1-L8 | report present; no accepted row | `chief_checks.py`; adjudication log 20:25 |
| 162 | Deputy / Ledger Officer | governance L1-L8 | accepted as governance record 19:40 | `REPORT.md`, `audit.py`, `lane_audit.json`, `audit.log` |
| 163 | Theory Exploitation | L1 (+L3,L7) | accepted 19:25 | checks ALL ASSERTIONS PASS |
| 164 | Computation Exploitation | L3 (two-doubled F=18 shell) | accepted 20:35 | checks 23 PASS/0 FAIL; certify 9 PASS/0 FAIL; `R_caps18_2d<=3.056e-11` at 0.556 |
| 165 | Proof/Breach 1 | L1 (+L6,L7) | partially accepted 20:05: C3 + low-shell only | C1/C2/C4 held `PROOF SKETCH WITH GAPS` (conflict with lane 172) |
| 166 | Proof/Breach 2 | L2 (+L6,L7) | accepted 20:35 | logs ALL ASSERTIONS PASS; zero-tail/ceiling n=11-provisional |
| 167 | Proof/Breach 3 | L3 | accepted 20:20 | checks 32 PASS/0 FAIL; one-doubled + two-doubled census 540 pairs / `889904/9` |
| 168 | Proof/Breach 4 | L4 | accepted 19:05; label-swap erratum 20:25 | 36 PASS/0 FAIL |
| 169 | Computation/Certification 1 | L1 | report present; NOT accepted; `run_all.log` fail | `run_all.log` Traceback/ValueError; `final_checks.log` separate |
| 170 | Computation/Certification 2 | L2 (+L6) | accepted 20:05 with n=11 erratum | verifier PASS 0 errors; 13/13 corruptions rejected; 0.600203 crossing superseded |
| 171 | Computation/Certification 3 | L3 (+L7) | accepted 20:45; auxiliary `toy_z2.log` fail | main census cross-confirmed by 164/167 |
| 172 | Adversarial/Red-Team 1 | L1 + L4 (+L7) | accepted 20:05 | support-count counterexample (ALL ASSERTIONS PASS); label erratum |
| 173 | Adversarial/Red-Team 2 | L3,L6 | accepted 20:05 | clean-room PASS; no n=11 assertion |
| 174 | Adversarial/Red-Team 3 | L5 | accepted 19:25 | 55 PASS/0 FAIL; coupling erratum, c=0.05 counterexample |
| 175 | Bridge/Consumer 1 | L8 | accepted 19:10; margin/A20 corrections per 20:25 | unique 46-node consumer DAG |
| 176 | Bridge/Consumer 2 | L8 (+L5) | accepted 19:05; margin/A20 corrections per 20:25 | consumer cert and scope scripts |
| 177 | Formalization/Reproducibility 1 | L3,L6 | accepted 19:40 with `B_deg2` scope caveat | Lean core + certificate + audit |
| 178 | Formalization/Reproducibility 2 | L1,L3,L6 cross-cutting | accepted 20:05; A20 note stale; no n=11 assertion | clean rerun bundle 95/95 assertions |
| 179 | Scout/External | advisory L1,L2,L4,L5,L8 | accepted 20:05 | checks 39 PASS; n=11 term, A20, 0.600203 withdrawal |
| 180 | Wildcard | L6 (+L7,L5) | accepted 20:05; seating discrepancy open | checks ALL PASS; re-centering certificate |

Summary: 20/20 claimed; 20/20 reports present; 18 accepted (lane 165 partial only); 1 report present unaccepted (lane 169, failing `run_all.log`); 1 Chief synthesis report present without accepted row (lane 161); 2 failing logs (lane 169 `run_all.log`, lane 171 auxiliary `toy_z2.log`).

## 3. Exact checks (all PASS)

- `L(k,k)=2^k/(k+1)`: `1, 4/3, 2, 16/5` for k=1..4 (checked to k=10); `L(2,2,2)=8/3` (`nadm=8`); all-twos degree r=2..6: `4/3, 8/3, 8, 1088/45, 4832/63` (`nadm=2,8,60,544,6040`); `L(1,2,3)=2`; `L(1,1,4)=0`.
- `beta_W=11123/20000`; legacy margin `8.280922e-6`; corrected margin `8.289342e-6`; n=11-adjusted margin `1.00931e-6` (total `0.014998990690`, delta `7.280032e-6`); gap lower bound from 40-term atanh at `T_0=11608` is `0.00005835620465125828 >= 5.8356204651e-5`; `N_p` correction delta weight 648; ceiling ordering `0.553<0.5541<0.556<0.55615<0.5568<0.557`.
- `A20=65974697/5308416`: known beta^20 term plus `A20/2^20` equals `634457894989/43834436222976000` exactly.
- Lane 172 support-count counterexample as reported (not re-enumerated here): n=2: 105 vs 30; n=3: 2282 vs 150; n=4: 53928 vs 750; fixed-root 1, 20, 458, 11132 vs 1, 5, 25, 125.

## 4. Findings and adjudications

### Seating and coverage

- Resolved 19:50: lane 164 moved from L2 to L3 (`L2` lanes 166,170; `L3` lanes 164,167,171,173,177).
- Open: lane 180 claims L6 primary (+L7,L5), but the ledger seating note still calls lane 180 unclaimed and the L6 owner cell lists only lanes 173,177; add lane 180 to L6 and delete the stale sentence.
- Open: the 20:25 adjudication log says "only lane 169 (no report)", but lane 169 `REPORT.md` exists (unaccepted; `run_all.log` fails); update the coverage note.

### Overlaps

- Lanes 164 and 167: ruled 18:40; both accepted 20:20/20:35 and cross-confirm 540 pairs / `889904/9`; lane 164 delivered the certified shell bound, lane 167 the amplitude classification.
- Lanes 175 and 176: resolved 19:50 (lane 176 owns corrected-certificate constants, lane 175 cites it and keeps the unique DAG); both margins/A20 boxes annotated 20:25.
- Lanes 168/163/169/166/170/173/177/178: accepted as verification with citation; lane 172's labels-only erratum on lane 168 recorded 20:25.
- Cross-campaign lane 420 audit coordinated with lane 173.

### Failing logs

- Lane 169: `run_all.log` ends in `Traceback` / `ValueError: not enough values to unpack (expected 4, got 2)` at `run_all.py` line 137 to `src/exact_lib.py` line 113; report not accepted. Its 101-profile seam table and 96/540 double-doubled config census, plus erratum to the quoted seam-family bound (`>=3.6090e-8` at 0.539), await gate repair.
- Lane 171: accepted 20:45, but auxiliary `toy_z2.log` ends in `AssertionError` at `toy_z2.py` line 52; clarify whether the Z_2 toy warning relies on it. Main census cross-confirmed by lanes 164/167.
- Lane 164: earlier `eval_shell.log` `TypeError` fixed/cleared; accepted 20:35.

### Errata and held claims (Chief 20:25)

- n=11 term omission: lane 179 shows `R_n11=4x^12*4800+4x^16*39321600`; at 0.55615 it reduces margin `8.289342e-6` to `1.00931e-6` (passes; T0/gap unaffected; lane 164 shell <=3.056e-11 leaves about 1.00928e-6 > 0); at 0.600203 it flips `+3.2453e-6` to `-1.5333e-5`, withdrawing F4*/0.600203. Lane 170 accepted with this erratum (F4* 0.600203 feasibility, bracket lower endpoint, narrowed tail brackets superseded; infeasibility at 0.600212, F3* infeasibility at 0.557/1.1, local ladder and verifier stand). Lanes 173/178 replays lack an n=11 assertion.
- A20 superseded: `A20=65974697/5308416`, full beta^20 `634457894989/43834436222976000`; report text in lanes 175,176,161,178,170 still says A20 OPEN; annotate and retire A20 attacks.
- Degree-2 support bound unresolved: lane 172 counts refute `6*5^{n-1}`; `B_deg2` derivation stays `PROOF SKETCH WITH GAPS` (numeric value `1.538812106e-5` unchanged). Lane 165 partially accepted only for C3 entropy arithmetic and low-shell diagnostics; C1/C2/C4 (`B_deg2=7.694060531e-6` via a `3*5^{F-1}` count, single-sheet tail, uniform k>=2 bound) not accepted as PROVED, held `PROOF SKETCH WITH GAPS` pending independent verification of closed-map Lemma 1; its sentence calling inherited `6*5^{n-1}` valid must be restricted to closed maps. Lane 177 accepted with `B_deg2` scope caveat but its report text still labels it PROVED/certified.
- Lane 168 label erratum: base profile `{2:32}`, full link-degree `{2:28,3:4}` (swapped in text; weights `3` vs `260/27` and conclusions unaffected).
- Coupling normalization: lane 174 (accepted 19:25) states thresholds use standard `beta_W=beta_N(h)`, not `beta_N/4`; sharp `beta_N/beta_*` is 4x the conservative `beta_eff=beta_N/4` column (`>=1.1026e8` vs `>=2.7566e7` at crossover; `>=4.3618e8` vs `>=1.09045e8` at 0.55615); conservative ratios are valid lower bounds and should be annotated; `c=0.05` counterexample at `beta_*=0.600203` (sharp `c>beta_*/12=0.0500169166...`); `(H2)_diag` coverage 14.012%, 4.287%, 3.973%.
- Local-zero reinterpretation: lane 180 (accepted 20:05) proves exact re-centered convergence of `log P_78` at `w0=3/100` on radius `11/1000` (Sturm/Rouche) covering `w_cube(2.2)`, and similarly for the 2^4 torus `P_64`; `beta_localzero=1.96162046...` is only an unshifted origin-Taylor/Mayer radius ceiling, not finite-star/finite-box positivity no-go at crossover. Regular-tree uniqueness `2.1449402492<2.2` remains the sharp local method ceiling; accepted lanes 168/174 wording should carry the scope note.

### Hygiene

- Missing explicit status field: lane 169. Missing explicit boundary label (scope stated in close criterion): lane 177. Stale visibility notes in lanes 175/166; harmless. Advisory 5-item list in lane 179 is not ownership. Lane 161 synthesis report and lane 169 unaccepted report remain to be tracked on the final ledger.

## 5. Ledger / lane-board / directives change and verdict

- No proof ledger item status changed by this audit; accepted verdict-card rows are as set by Chief through 20:45 (lanes 162-168, 170-180; lane 165 partial with C1/C2/C4 held; lanes 161 and 169 not accepted).
- Governance change: the campaign lane board carries the final Deputy audit (activation/reports, seating F1 resolved and remaining seating/coverage items, overlap register, failing logs, errata, exact checks); the campaign directives carry Deputy directives 19:20, 20:45, and 00:30. The audit was accepted 19:40 as a governance record; Chief adjudication 20:25 applied the F1/F4 and n=11/A20/165/180 rulings.
- Remaining decisions for the Chief: add lane 180 to the L6 owner cell and remove the stale unclaimed sentence; update the lane 169 coverage wording to "report present, not accepted (run_all.log fail)"; repair the lane 169 `run_all.py` / `exact_lib.py` gate and rerun; clarify lane 171 auxiliary `toy_z2.log`; finish public-text erratum annotations for lanes 175/176/161/178/170 (A20, n=11-adjusted margin, sharp separation ratios, lane 177 caveat, lane 168 label swap, lane 180 local-zero scope).

## 6. Boundary

This is a campaign-coordination and ledger-audit result, not a mathematical proof of any Yang-Mills statement. All cited mathematical facts retain their source labels and fixed-coupling/testbed scope; actual 4D SU(2) Wilson mass gap, crossover, continuum existence, and Clay remain OPEN.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
