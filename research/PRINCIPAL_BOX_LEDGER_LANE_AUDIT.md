# Principal-box campaign ledger and lane audit: report reconciliation, errata, and line-locked verdict

## Integrator card

| Field | Entry |
|---|---|
| **Exact claims / labels** | (1) Live lane and ledger reconciliation (exact bookkeeping, snapshot 2026-12-24 ~21:10Z): 20/20 campaign roles have `CLAIM.md`; 13/20 have landed `REPORT.md`; 12/20 have inbox submissions; 0 missing claims; 0 primary-lane scope overclaim flags; 21/21 inherited constants PASS. Residual bookkeeping: the ledger owner roster omits two primary claimants (one on C02-L1, one on C02-L3); the lane table assignment row for the E2 role still lists C02-L2 although the claim, ledger and live board give it primary C02-L6; seven role rows lack explicit C02-Lx tokens; the dossier still says two late roles have no claim although their claims landed (one already reported and submitted). (2) Line-locked verdict for C02-L1..C02-L8 (`PROVED` audit/bookkeeping): each item's report move, true scope and open leaf pinned to claims/reports; all actual 4D SU(2) Wilson targets remain `OPEN`. (3) In-wave erratum register E1-E8: float-path last digits and checker tolerances (3 FAIL in one audit log), checker defects in two other logs (3 FAIL and 2 FAIL), one sign typo in a proof-lane check, the `L`-smooth floor criterion repair, the coarse spatial-link operator erratum, the owner-roster correction, and the O10-O14 consumer overclaim corrections; all affected check logs now report 0 FAIL. (4) Constant audit: 21/21 exact checks PASS, including high-precision `delta`, `a*`, `log(3/delta)` and the documented 6.82e-13 float-path loss. |
| **Scope** | Ledger, lane and source audit only. No new analytic theorem is claimed. `PROVED` is used only for elementary exact arithmetic, finite bookkeeping counts and line-locked source facts; lower-dimensional, finite-group, abstract and conditional results keep their stated scope. Actual 4D SU(2) Wilson `(CTL)_s`, `(P)_s`, `(FV-LIM)`, `(RG-LIM)`, `(B_tun)`, Smith `E`, the mass gap and Clay remain `OPEN`. |
| **Constants** | `c=1/8192=2^-13=1.220703125e-4`; high-precision `delta=e^c-1=1.22077763383771076503e-4`; `a*=log(1/delta)=9.01085231150215730609`; `log(3/delta)=10.10946460017026699748` (float path prints 10.109464600170949; float `a*` prints 9.010852311502839, loss 6.82e-13); `2/137=0.0145985401459854`; `log(3425/3416)=0.002631195787865`; `log 2 > c`; `s*_Z2=sqrt(a*/2)=2.122598915422101`; `s*_SU2=2.122598950805474` (gap 3.538337e-8); `s*_U1(gamma=1)=3.115124314062`; `X_inf(2D SU(2))=0.131211355967372`; `C_X=0.004360188981882`; `1-e^{-2c}=2.441108226776e-4 in (1/4097,1/4096)`; floor witness `T_6=4 != 3 T_2=3`. |
| **Files** | `REPORT.md`; `lane_audit.py` -> `lane_audit.log`, `LANE_AUDIT.md`, `lane_audit.json`; `seed_constants.py` -> `seed_constants.log` (21 PASS / 0 FAIL); `LANE_CONFLICTS.md`; `PROPOSED_DIRECTIVES.md`; `STATUS.md`; `CLAIM.md`. |
| **One-line public summary** | A live reconciliation of the twenty principal-box campaign roles with line-locked verdicts for all eight ledger targets, eight in-wave errata, and explicit residual bookkeeping flags, without closing any actual-Wilson target. |
| **Opening exploited** | The inherited principal-box dossier/ledger (accepted claims C1-C14 and errata E1-E9), the prior-wave lane audit, the live campaign ledger/lane board/directives/dossier, and all 20 sibling claims plus 13 landed reports and 10 check logs. |
| **Ledger item moved** | C02-L1..C02-L8 accounting and governance: from launch-seed unadjudicated status with an offset owner column and partial claims to a complete 20/20 claim board, 13/20 reports, 21/21 verified constants, eight adjudicated errata and a line-locked open/closed verdict per item. No actual-Wilson item is closed; C02-L5 floor arithmetic and C02-L7 2D benchmarks move only inside their stated model scope. |

## 1. Method and reproducibility

Two deterministic pure-stdlib scripts produce the audit:

1. `lane_audit.py` parses the campaign ledger item table, the live lane board and assignment table,
   the directives and dossier, all 20 role `CLAIM.md` files, report/submission presence, inbox
   submissions, the whole report corpus census and the whole report claim census. It extracts declared
   primary/attacked items, separates referee/support mentions, compares ledger owner rosters with
   live lane-plus-claim owners, checks stale live-board cells and dossier claims, and runs a strict
   scope-overclaim regex scan over C02 claims. Outputs `LANE_AUDIT.md`, `lane_audit.json`,
   `lane_audit.log`.
2. `seed_constants.py` recomputes every inherited constant from its definition (60-digit `Decimal`
   for `delta`, `a*`, `log(3/delta)`; `Fraction` for floor criteria; float theta root), checks the
   floor witness and 12,600 exact single-step cases against the retired typo, checks the `L`-smooth
   witness `L=6, s=1/2, N_0=1`, and records the float-path precision loss. Output: `seed_constants.log`
   (21 PASS / 0 FAIL).

Run in the role directory: `python3 lane_audit.py` and `python3 seed_constants.py`.

## 2. Snapshot board at 2026-12-24 ~21:10Z

Totals: 20/20 claims, 13/20 reports (roles 023, 025, 027, 028, 029, 030, 032, 034, 035, 036, 037,
039, 040), 12/20 inbox submissions (same minus 037), 0 missing claims. Pending reports at snapshot:
021 (Chief), 022 (this audit), 024, 026, 031, 033, 038.

All ten landed C02 check logs report 0 FAIL: 122/0, 57/0, 43/0, 82/0, 1569/0, 35/0, 84413/0, 41/0,
109/0, 72/0, 34/0 (roles 023, 025, 027, 028, 029, 032, 034, 035, 036, 039, 040 respectively; 11 logs
listed, 0 FAIL each).

The report corpus census (daily sibling read, machine count): 445 report role directories, 444 claims,
10 STATUS files, 407 reports; report C02 had 20/20 claims and 20 reports. The report global claim census
at snapshot: 371 role directories, 369 claims, 2 directories without a claim (outside C02).

## 3. Residual bookkeeping flags (Chief action requested)

1. **Ledger owner roster omissions.** The ledger owner cells omit one primary claimant on C02-L1
   and one on C02-L3. All other ledger "extra" slots on those and other rows are referee/support
   roles whose claims mention the item, so no wrong-slot entry remains. Fix: add the two primary
   claimants.
2. **Lane assignment row for the primary C02-L6 role.** The assignment table still lists C02-L2,
   while the claim, ledger row L6 and live lane board assign primary C02-L6 (secondary C02-L2).
   Update the assignment text to clear the last off-lane flag.
3. **Assignment rows missing item tokens.** Seven role rows name no C02-Lx token although their
   claims name items (roles 023 on L1; 024 on L7; 035 and 036 on L8; 037 on L3/L5; 038 on L5/L7;
   040 on L3/L4).
4. **Dossier late-claim note.** The dossier still states that two roles have no claim/report
   (roles 026 and 028); both have claims, and role 028 has a report and submission. Refresh before
   freeze.
5. **Lane concentration ruling (already adopted).** Three roles (034, 037, 038) touch the closed
   C02-L5 floor-arithmetic component via adversarial, formal and reproducibility methods; they
   count as one floor-arithmetic component plus cross-checks, not three actual-Wilson moves.

## 4. Line-locked verdict for C02-L1..C02-L8

All actual 4D SU(2) Wilson targets remain `OPEN`. report results are exact arithmetic, abstract
positive-spectrum theorems/counterexamples, finite-group/2D testbeds, operator errata or conditional
consumer bridges.

| Item | report claims and reports | Label and true scope | Open actual-Wilson leaf / next test |
|---|---|---|---|
| C02-L1 actual-Wilson `(CTL)_s` | 023 time-set determination + weighted counterexample (122/0); 025 repaired shortest chain + nontrivial RG-limit model-class no-go (57/0); 029 unbounded-time propagation theorem (1569/0); 032 X1 audit (35/0); 037 F1 support; 039 scout; 033 referee | `PROVED` abstract/positive trace-class + `COUNTEREXAMPLE` weighted class/model class; actual Wilson `OPEN` | Actual-Wilson `(U)` on small times plus convergence on any unbounded time set (or an explicit obstruction); both missing |
| C02-L2 actual-Wilson `(P)_s` / no-escape | 026 P2 claimed (Hankel-Prony criterion, variational window, 4D finite-group toric-code finite-k escape, free-Maxwell benchmark; report pending); 030 secondary E2; 033 referee; 023/025 weighted and finite-multiplicity context | Claimed/in progress; model/testbed only; actual Wilson `OPEN` | Density-of-states lower bound in every sector or explicit finite-k/total escape; actual `(P)_s` |
| C02-L3 `(FV-LIM)/(RG-LIM)` and coarse actions | 027 P3 fibre/OS reconstruction + dimension-memory ceiling + 2+1D Z2 certificate (43/0); 031 E3 exact rational 2+1D Z2 minimal-dimension/positive coarse kernel; 037 F1 Lean all-L core; 040 H1 foundational refutation/remediation (34/0); 033 referee; 039 support | `PROVED` finite-group/operator scope + `COUNTEREXAMPLE` naive spatial-link identity; actual Wilson `OPEN` | Fibre/OS analytic theorem for actual 4D Wilson; actual `(RG-LIM)` |
| C02-L4 route `(ALIM-mod-C)+(SCH_p)` | 028 P4 regularity-Schatten hierarchy + finite-order barrier family (82/0); 032 X1 erratum/repair audit (35/0); 040 H1 coarse spatial-link refutation + fibre/OS repair; 033 referee; 039 scout | `COUNTEREXAMPLE/ERRATUM` operator-level + `PROVED-CONDITIONAL` repaired route; actual Wilson `OPEN` | Actual-Wilson `(ALIM-mod-C)`, fibre-kernel `(ANL)/(SCH_p)`, injectivity, cross-ray uniformity |
| C02-L5 floor sequences | 034 X3 `L`-smooth repair + variable-block eventual exactness + conull floor-local abstract counterexample (84413/0); 037 F1 Lean core; 038 F2 rerun (claimed); 033 referee | `PROVED` exact arithmetic + `COUNTEREXAMPLE` abstract positive trace-class; actual Wilson `OPEN` | Actual-Wilson floor-smoothing / uniform derivative or Schatten bound |
| C02-L6 single-time `X_cont(s) <= c` | 030 E2 primary (certified 2D thresholds/equality boundary + 4D Z3/Z4 testbeds; 109/0 on B2 log; report pending? submitted); 033 scope referee | Certified 2D/finite-group evidence; actual Wilson `OPEN` | Actual-Wilson single-time decision `X_cont(s) <= c` or all-`s` disproof |
| C02-L7 2D limits / UV exponents | 024 L2 claimed (4D Z2 2x1x1 exact transfer; report pending); 038 F2 rerun; 033 referee; 039 scout | `PROVED/NUMERICAL` 2D/testbed inherited; actual Wilson `OPEN` | Actual-Wilson UV-tightness exponent/separator |
| C02-L8 bridge to `(B_tun)`, Smith `E`, `(H2)`, gap | 035 B1 margin-rate inversion + sensitivity + bridge DAG v2 (41/0); 036 B2 consumer contract v2, 15 cards, O1-O14 (109/0); 033 referee | `PROVED` algebra/order + `PROVED-CONDITIONAL` consumer bridge; actual Wilson `OPEN` | Actual-Wilson inputs for `(CTL)/(B_tun)/Smith E`; no edge to `(H2)` or mass gap |

## 5. Errata and constant audit

- **Float-path last digits and checker tolerances.** True high-precision values are
  `delta=1.220777633837710763e-4`, `a*=9.01085231150215730609`, `log(3/delta)=10.109464600170266997`.
  The inherited float path `math.log(1/(exp(c)-1))` prints `a*=9.010852311502839` and
  `log(3/delta)=10.109464600170949` (loss 6.82e-13). One audit log's three FAILs came from comparing
  full-precision decimals to truncated literals with 1e-25/1e-17/1e-14 tolerances; fixed, log now
  35 PASS / 0 FAIL.
- **Checker defects in two other logs.** A consumer-contract log with 3 FAIL (interval check
  `1-e^{-2c}`, `Phi_*(c)=2.7942523523224948e-5` and a string predicate O10-O14) was re-run to
  109 PASS / 0 FAIL after checker repair; a scout log with 2 FAIL was re-run to 72 PASS / 0 FAIL.
- **Sign typo in a proof-lane check.** One log line evaluated `7 exp(+t log 2)` instead of
  `7 exp(-t log 2)` in the `(U)` check for the prime/composite family; the claimed bound
  `7*2^{-t}` survives and the log now reports 57 PASS / 0 FAIL.
- **`L`-smooth floor criterion.** "Reduced denominator is a power of `L`" is false for composite
  `L`; correct is `L`-smooth (all prime factors divide `L`), witness `L=6, s=1/2, N_0=1`.
  Variable-block eventual exactness holds iff `N_K s` is an integer for some `K`.
- **Coarse-operator erratum.** The literal coarse spatial-link transfer identity is invalid in
  dimension at least 2 (4D Z2 L=2, S=1: fine dimension 131072 versus coarse 8; 2+1D recurrence
  order 11 versus 4); the fibre/OS or twisted partition-function operator is mandatory, and the
  fixed-`X` analytic-kernel proof does not establish the repaired route without a new fibre-kernel
  bound.
- **Owner roster and L6 ruling.** The prior-wave owner-column offset was corrected by the Chief;
  the E2 role is accepted as primary C02-L6 with secondary C02-L2.
- **Consumer overclaim corrections O10-O14.** Floor typo `{Ns/L}<1/L` corrected to `{Ns}<1/L`;
  strict `limsup < c` and strict single-box margin; Schatten route conditional on `(H1)`, `(H2_p)`
  with `p < s N_0`, floor compatibility and `X_inf(s) < c`; `L`-smooth floor exactness; conditional
  labels on all Smith-E/gap-rate cards.
- **Constant audit 21/21 PASS.** Includes `c`, `delta`, `a*`, `log(3/delta)`, `2/137`,
  `log(3425/3416)`, `log 2 > c`, `s*_Z2`, `s*_SU2`, strict gap, `X_inf`, `C_X`, 2D U(1)
  theta root, floor witness, 12,600/12,600 exact single-step criterion, typo counterexample, and the
  `L`-smooth witness.

## 6. Scope audit

All 20 C02 claims keep actual 4D SU(2) Wilson targets explicitly `OPEN`; automated strict regex scan
finds 0 overclaim flags in C02. Scope traps kept separated in the verdict card: exact floor
arithmetic (all models); abstract positive trace-class families; finite-group 2+1D/4D Z2 and
Z3/Z4 testbeds; 2D U(1)/SU(2) benchmarks; operator-level errata; conditional consumer bridges;
and actual 4D SU(2) Wilson. No lower-dimensional, finite-group, abstract or conditional result is
presented as an actual-Wilson proof or obstruction.

## 7. Limitations and handoff

The snapshot is live; reports were still landing (13/20 at snapshot). Pending reports: Chief,
Deputy (this audit), L2 computation, P2, E3, X2, F2. The audit registers the residual bookkeeping
fixes in `PROPOSED_DIRECTIVES.md` and the resolved errata in `LANE_CONFLICTS.md`. No actual-Wilson
item is closed; the highest-value open leaves remain actual-Wilson `(U)` plus unbounded-time
convergence for C02-L1, a density-of-states or escape theorem for C02-L2, the fibre/OS analytic
theorem for C02-L3/L4, floor smoothing for C02-L5, a single-time box decision for C02-L6, and
actual-Wilson separators/consumer inputs for C02-L7/L8.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
