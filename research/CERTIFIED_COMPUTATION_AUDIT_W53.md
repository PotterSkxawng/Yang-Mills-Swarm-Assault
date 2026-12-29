# earlier report - Independent Rerun Pass/Fail Table (C01-C05 strongest computations)

Audit snapshot: report wave support, scripts executed read-only via `python3 <script>` from repo root
with stdout captured; no worker-owned logs overwritten. Because checkers are live files, reruns may
differ from an owner's own earlier log when the owner fixed a checker mid-run; such differences are
called out in `ERRATA_earlier report.md`.

## 1. Independent from-scratch audit (earlier report)

`python3 the working archive/earlier report/independent_audit.py` → **PASS=90 FAIL=0 TOTAL=90**
(8.0 s, pure stdlib; full log `the working archive/earlier report/independent_audit.log`).

Covers:
- **Source pins/anchors:** sec03/sec01/sec04/sec09/companion_sec03/sec08 sha256, line counts,
  (B1)-(B6) key lines L250-251/L269, lem:added label and ≥2 prop:marked uses, companion L30
  contradiction vs sec01 L81-84, sec08 `(AN)` liminf block.
- **C01 exact rationals:** R1(1/7)=15/49, R2(1/7)=15/64, witness γ²=15/343 inequalities,
  D'=19/8 erratum at A_L=1/4,E=1: D'γ²=15/49 equality and 2Eγ²=240/931>15/64 with surplus
  1395/59584; repair γ²=15/128 satisfies both (min of 15/(49D') and 15/(128E)); added-family growth 4>1.
- **C02 exact threshold:** n0=⌈8E/A_L⌉ values 0,8,3,4 and sharpness; exists-γ η>0 iff E<3A_L/8
  (m=1 binding); earlier report chain slip 3A/4−2E=1/5<A/4 at A=4,E=7/5; boundary/large-scale witnesses.
- **C03 B4 characters, independently re-implemented from definitions** (384 signed-permutation
  matrices, Adams-operation exterior/symmetric traces, rank-15 Bianchi relation space over Q):
  dim V6=500 = 20+270+210; dim J4=45; dim V6big=780; dim V6bos=590;
  Hom_B4(S1,V6)=**889 = 36+473+380**; Hom_B4(S1,V6big)=**1373**;
  Hom_B4(S1,V6bos)=**1048**; relation rank 15.
- **C04 E_WILSON constants (70-digit Decimal/Fraction):** r1≈0.240199; Q2≈0.19404; Q3≈0.042738;
  Q1≈1.1360; log(1+Q2)/c≈1452.6; log(1+Q3)/c≈342.8; e^-12 G2/δ≈0.01006093;
  e^-18 G3/δ≈5.3558e-6; class inf T=2<δ<T=1; old S480 A2/δ≈0.14033, full≈0.0468,
  tight≈0.0204; C*=1708/25, s*=2/137, q=3416/3425, 1−q=9/3425;
  log(3425/3416)≈0.0026312 in (93/20000,363/50000)? order loggap<93/20000<363/50000;
  dyadic q^1024/C*>c>q^2048/C*; β=1/6,T=2 class bound≈5.78δ>1.
- **C05 annulus shell counts:** N(1)=6577, N(2)=49624, N(3)=188864, N(40)=3216246384 via Jacobi
  r4 sum over (2R−2)²≤n≤(4R+2)²; c0=4096 elementary bound valid; actual N(R)≤2048(1+R)^4 at R=2
  (N(2)=49624≤2048·3⁴=165888, while (8·2+5)⁴=194481>165888); 128π²<1264; N(40)/41⁴ between
  320π and 120π²; transfer 16 for r≥2; 81·4096=331776; e⁴∈(54,56).
- **Candidate errata checks:** see `ERRATA_earlier report.md`.

## 2. Independent reruns of worker checkers (selected strongest finalized)

Rows below from `the working archive/earlier report/rerun_final_stdout.log` (+ heavy C04 reruns). "Rerun" = our run;
"Owner log at audit" = worker's log entry at snapshot.

| Camp | Slot | Script | Rerun result | Owner log at audit | Verdict |
|---|---|---|---|---|---|
| C01 | earlier report | locator_checks.py | PASS=137 FAIL=0 | 137/0 | REPRODUCED |
| C01 | earlier report | w53_004_checks.py | PASS=140 FAIL=0 | 140/0 | REPRODUCED |
| C01 | earlier report | c01_l1_attack.py | PASS=142 FAIL=0 | 142/0 | REPRODUCED |
| C01 | earlier report | w53_007_l3_killtest.py | PASS=132 FAIL=0 | 132/0 | REPRODUCED |
| C01 | earlier report | w53_007_rg2_obligations.py | PASS=40 FAIL=0 | 40/0 | REPRODUCED |
| C01 | earlier report | bridge_cert.py | PASS=154 FAIL=0 | 154/0 | REPRODUCED |
| C01 | earlier report | hostile_audit_c01_l5.py | PASS=81 ERRATUM=12 FAIL=0 | 81+12/0 | REPRODUCED |
| C01 | earlier report | audit_c01_l5.py | PASS=129 FAIL=0 | 129/0 | REPRODUCED |
| C01 | earlier report | c01l6_checks.py | PASS=197 FAIL=0 | 197/0 | REPRODUCED |
| C01 | earlier report | wildcard_checks.py | PASS=118 FAIL=0 | 118/0 | REPRODUCED |
| C02 | earlier report | r47_deputy_check.py | passed=1105 failed=0 | 1105/0 | REPRODUCED |
| C02 | earlier report | checks.py | PASS=228 FAIL=0 | 228/0 | REPRODUCED |
| C02 | earlier report | checks.py | 186 PASS / 0 FAIL | 186/0 | REPRODUCED |
| C02 | earlier report | checks.py | PASS=84 FAIL=0 | 84/0 | REPRODUCED |
| C02 | earlier report | checks.py | PASS=81 FAIL=0 | 81/0 | REPRODUCED |
| C02 | earlier report | checks.py | PASS=404 FAIL=0 | 404/0 | REPRODUCED |
| C02 | earlier report | checks.py | PASS=64 FAIL=0 | 64/0 | REPRODUCED |
| C02 | earlier report | r47_l4_cert.py | **TIMEOUT @120 s** | 74/0 | NOT RERUN-COMPLETE (heavy enumeration; log-only) |
| C03 | earlier report | lead_checks.py | PASS=318 FAIL=0 | 318/0 | REPRODUCED |
| C03 | earlier report | deputy_backup_checks.py | PASS=92 FAIL=0 | 92/0 | REPRODUCED |
| C03 | earlier report | checks.py | PASS=83 FAIL=0 | 83/0 | REPRODUCED |
| C03 | earlier report | certificate.py | PASS=107 FAIL=0 | 107/0 | REPRODUCED |
| C03 | earlier report | audit_c03_l5.py | PASS=83 FAIL=0 | 83/0 | REPRODUCED |
| C03 | earlier report | w53_051_weight6.py | completed elapsed≈1.7 s | elapsed 3.24/1.67 | REPRODUCED (no summary line; JSON/payload written) |
| C03 | earlier report | w53_051_boundary.py | PASS=11 FAIL=0 | 11/0 | REPRODUCED |
| C03 | earlier report | redteam_checks.py | PASS=81 FAIL=0 CORRUPTION=13/13 | 81/0 13/13 | REPRODUCED |
| C03 | earlier report | checks.py | PASS=89 FAIL=0 | 89/0 | REPRODUCED |
| C04 | earlier report | lead_checks.py | PASS=44 FAIL=0 | 44/0 | REPRODUCED |
| C04 | earlier report | checks.py | PASS=50 FAIL=0 | 50/0 | REPRODUCED |
| C04 | earlier report | c04_l3_kill_checks.py | PASS=58 FAIL=0 | 58/0 | REPRODUCED |
| C04 | earlier report | cert.py | PASS=97 FAIL=0 | 97/0 | REPRODUCED |
| C04 | earlier report | ewilson_l4_cert.py | PASS=103 FAIL=0 | 103/0 | REPRODUCED |
| C04 | earlier report | redteam_checks.py | PASS=80 FAIL=0 | 80/0 | REPRODUCED |
| C04 | earlier report | l6_redteam_checks.py | PASS=73 FAIL=0 | 73/0 | REPRODUCED |
| C04 | earlier report | audit_checks.py | PASS=34 FAIL=0 | 34/0 | REPRODUCED |
| C04 | earlier report | audit_checks.py | **PASS=105 FAIL=1** (live revision) | 101/0 (earlier rev) | SEE ERRATA (live check) |
| C04 | earlier report | ewilson_core_repro.py | PASS=81 FAIL=0 | 81/0 | REPRODUCED |
| C04 | earlier report | class_range_checks.py | PASS=39 FAIL=0 | 39/0 | REPRODUCED |
| C05 | earlier report | annulus_theory_checks.py | PASS=70 FAIL=0 | 70/0 | REPRODUCED |
| C05 | earlier report | checks.py | PASS=105 FAIL=0 | 105/0 | REPRODUCED |
| C05 | earlier report | checks.py | PASS=95 FAIL=0 | 95/0 | REPRODUCED (H4 clause fixed) |
| C05 | earlier report | checks.py | PASS=59 FAIL=0 | 59/0 | REPRODUCED |
| C05 | earlier report | checks.py | PASS=86 FAIL=0 | 86/0 | REPRODUCED |
| C05 | earlier report | an_frame_l4_cert.py | PASS=101 FAIL=0 | 101/0 | REPRODUCED |
| C05 | earlier report | an_frame_cert.py | PASS=117 FAIL=0 | 117/0 | REPRODUCED |
| C05 | earlier report | l5_certify.py | **PASS=89 FAIL=1** | 90/0 (earlier rev) | SEE ERRATA (stale A18 phrase check) |
| C05 | earlier report | audit.py | PASS=92 FAIL=0 | 92/0 | REPRODUCED |
| C05 | earlier report | audit_x2.py | PASS=71 FAIL=0 | 71/0 | REPRODUCED |
| C05 | earlier report | x3_audit.py | PASS=121 FAIL=0 | 121/0 | REPRODUCED |
| C05 | earlier report | consumer_bridge.py | PASS=93 FAIL=0 | 93/0 | REPRODUCED |
| C05 | earlier report | checks_v2.py | PASS=208 FAIL=0 | 208/0 | REPRODUCED |
| C05 | earlier report | checks.py | PASS=70 FAIL=0 | 70/0 | REPRODUCED |

## 3. Snapshot log scan: draft/in-progress logs still showing FAIL (not accepted evidence yet)

At audit snapshot the following C01-C05 logs contained FAIL/Traceback; they were not used as
accepted evidence and owners should fix the checker/expectation or archive them as drafts:
`earlier report/c01_l4_checks.log` (49/4 at first scan; later 53/0), `earlier report` (184/2),
`earlier report` (121/3), `earlier report` (174/10), `earlier report` locator_fail=1,
`earlier report` (152/15 → later 152/0), `earlier report` (79/8), `earlier report` (70/7),
`earlier report` Traceback, `earlier report` 64/0, `earlier report` (route_check 48/1), `earlier report` (53/6),
`earlier report/bridge_certificate` (79/6), `earlier report` (75/3), `earlier report` Traceback (later 71/0),
`earlier report` (100/0), `earlier report` (872/133), `earlier report` (76/5), `earlier report` (64/0 after 25 min),
`earlier report` Traceback, `earlier report/cleanroom_rerun` (46/2), `earlier report` (99/1).
Because many logs were being rewritten live during the audit, re-check timestamps before citing.

## 4. Summary verdict

- Independent from-scratch audit: **90/90 PASS**.
- 52 selected finalized checker rows rerun: **49 reproduced exactly**, 2 live-revision mismatches
  (earlier report 105/1 expecting stale earlier report log string `204/0` while current is `209/0`; earlier report 89/1
  expecting stale earlier report phrase `` `2048` fails at `R=2` `` already corrected) - both checker/stale-text
  issues, not mathematical failures (see ERRATA). 1 heavy checker (earlier report) did not complete within
  the 120 s rerun budget.
- No mathematical refutation of the core exact numbers (C01 R47/UV_FEAS constants, C02 threshold
  algebra, C03 500/889=36+473+380/1373/1048, C04 E10 gauge constants, C05 shell counts/c0) found.
- G53-01..G53-05 stay OPEN `actual_wilson_leaf`; this audit promotes no ledger row.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
