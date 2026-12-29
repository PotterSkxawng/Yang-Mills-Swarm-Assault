# Cross-campaign synthesis: unified report proof and obstruction map, currency reconciliation, and circularity audit

## Integrator card

- **Exact claims and labels.**
  1. **`PROVED` (exact arithmetic; conditional currency reconciliation).** The Smith-E conditional gap floor carried by the C11, C12 and C15 ledgers is the non-optimized seed `C_*=1708/25=68.32`, `q=3416/3425`, floor `log(3425/3416)/ell0 = 0.002631195787865.../ell0`. The optimized constant already accepted in C13 and the C14 consumer contract gives `C_opt in (68.1822091741,68.1822091742)`, `q_opt in (0.995360717870137,0.995360717870138)`, hence `-log(q_opt) in (0.004650076999105,0.004650076999106) > 93/20000 = 0.00465` (factor `1.767287` above the seed floor). The exponential-envelope optimum accepted in C13 gives the displayed 13-digit bracket `C_exp=68.004180688439...`, `q_exp=2C_exp/137`, `-log(q_exp) > 0.007264561269434 > 363/50000 = 0.00726` (factor `2.760935` above the seed floor, `1.562245` above the optimized floor). The C22 unified-bridge rational constant `C_new=426149/6250`, `q_new=426149/428125`, `1-q_new=1976/428125`, `-log(q_new)=0.004626158642512... > 23/5000` sits between the seed and `C_opt`. Exact rational/inch-close bracket ordering: `C_exp < C_opt < C_new < C_seed` and `0.002631195787865 < 0.0046 < 0.00465 < 0.00726`. The C13 ledger (lines 19, 49), C14 ledger (line 38) and C22 final ledger (line 14) carry the sharper levels; C11 (line 24), C12 (line 52) and C15 (line 20) still print only the seed floor, and C01's generic boundary rate (C01 dossier line 67) still prints only `log(3425/3416)/l0 = 0.002631195788/l0`. Scope: conditional on the same open Smith-E inputs; actual 4D SU(2) Wilson E remains `OPEN`.
  2. **`ERRATUM` / line-locked cross-campaign conflict (finite consumer graph).** C13 ledger line 20 records the accepted cut-set correction: `OS_BASE` has 5 open leaves `{B5_reading,B6_reading,SMITH_4.5,SMITH_5-11,R47}`, not `{R47}`, propagating to 7 conclusion sets on the corrected 49-node/65-edge graph. The C22 unified-bridge report (report 435, lines 10, 73, 134) still verifies the old 37-node graph with `OS_BASE {R47}` and "every open cut contains R47", and its repaired 8-leaf existence bundle lacks the four reading leaves. The C22 final ledger already carries the canonical 5-leaf `OS_BASE` cut (line 11); the conflict is between that ledger/canonical graph and the C22 bridge report. Recommended resolution: supersede the report's graph crosswalk on the C13 corrected graph; no actual-Wilson status changes.
  3. **`ERRATUM` / stale carry.** The C22 final ledger still states `FLOOR(kappa<1)` and `sigma_worst=1+kappa-n` at lines 17 and 28. C14 ledger lines 14, 34 and 50 (the C14 Taylor-order erratum) supersede `kappa<1`/`sigma=1+kappa` by the full-source threshold `kappa<2` (`sigma_fixed(kappa)=max(1,kappa)`). This is the only positive cross-campaign carry of the superseded C14 expression in the 24 ledgers; C14's correction did not leak elsewhere.
  4. **`PROVED` (coverage, graph and circularity audit; 100 PASS / 0 FAIL).** All 24 campaign ledgers parsed at snapshot (192 ledger items, 284 verdict rows, 219 accepted-label verdict rows; 480 claims, 462 landed reports). All 24 global live-ledger rows G1-G24 are `OPEN`. The 34 consumer-cell edges and 78 item/verdict reference edges produce three nontrivial strongly connected components, each adjudicated as an administrative/consumer-interface cycle, not a proof cycle (Section 2). The corruption control (deleting one C13 ledger item changes 8 to 7) passes.
- **Scope.** Campaign-ledger text/graph parsing plus exact rational and 60-plus-digit Decimal arithmetic only. No actual 4D SU(2) Wilson theorem, continuum existence, or mass-gap result is proved or refuted; every actual-Wilson input cited remains `OPEN`, and the finite graph/currency results are `PROVED` only in their stated conditional scope.
- **Constants.** `C_seed=1708/25=68.32`, `s_seed=2/137`, `q_seed=3416/3425`, `1-q_seed=9/3425`; `C_new=426149/6250`, `q_new=426149/428125`, `1-q_new=1976/428125`; `C_opt in (68.1822091741,68.1822091742)`, `q_opt in (0.995360717870137,0.995360717870138)`, `-log q_opt in (0.004650076999105,0.004650076999106)`; `C_exp=68.004180688439...`, `-log q_exp > 0.007264561269434`; floors `log(3425/3416)=0.002631195787865...`, `23/5000=0.0046`, `93/20000=0.00465`, `29/6250=0.00464`, `363/50000=0.00726`.
- **Files.** `REPORT.md`, `cross_campaign_map.py` (pure Python 3 standard library, deterministic, read-only outside its directory), `map.json` (hashes, line locks, graph, arithmetic), `checks.log` (`SUMMARY PASS=100 FAIL=0`).
- **One-line public summary.** A unified map of all 24 report campaign ledgers finds three administrative reference cycles (all resolved as non-proof cycles), one stale C14 channel carry, one UV-OS cut-set conflict in a bridge report, and a four-level Smith-E gap-floor ladder whose sharpest accepted constant improves three campaign ledgers by up to 2.76x.
- **Opening exploited.** The 24 report campaign ledgers, the C13/C14/C22 Smith-E consumer constants, and the C13 UV-OS cut-set correction versus the C22 bridge report expose cross-campaign currency drift that no single-campaign audit can see. Result: 100-check unified map with exact gap-floor reconciliation and line-locked conflict register. Ledger status change: C21-L8/C21-L3/C21-L1 receive the cross-campaign currency and conflict addendum; C24-L4 receives two line-locked erratum inputs; actual-Wilson statuses unchanged.
- **Ledger item moved.** C21-L8 (cross-campaign obstruction/currency addendum), with direct input to C21-L3 and C21-L1; C24-L4 erratum-register input.

---

## 1. Opening exploited -> result -> ledger status change

**Opening.** Campaign ledgers record local verdict cards and local acyclic DAGs, but no lane had reconciled shared consumer constants or campaign-level references across all 24 ledgers. Four specific openings were present: (a) C11-L8, C12-L8 and C15-L8 quote `C_*=1708/25` and floor `log(3425/3416)/ell0`, while C13-L7, C14-L8 and the C22 final ledger already carry sharper `C_opt`/`C_exp` values; (b) C13-L8 line 20 corrects the `OS_BASE` open-leaf cut-set to 5 leaves, while the C22 unified-bridge report still uses the old 37-node `{R47}` cut; (c) the C22 ledger carries `FLOOR(kappa<1)` after the C14 Taylor-order erratum correction to `kappa<2`; (d) the reference projection has three strongly connected components that needed cycle-versus-proof adjudication.

**Result.**

1. **Currency ladder (`PROVED`, exact arithmetic).** `cross_campaign_map.py` checks with exact `Fraction` arithmetic and 80-digit `Decimal` logarithms:
   - `q_seed = (1708/25)(2/137) = 3416/3425`; `1-q_seed = 9/3425`; `-log(q_seed) = 0.002631195787865... > 37/14000` and matches `log(3425/3416)`.
   - `q_new = 2(426149/6250)/137 = 426149/428125`; `1-q_new = 1976/428125`; `-log(q_new) = 0.004626158642512... > 23/5000`.
   - `q_opt in (0.995360717870137,0.995360717870138)` gives `0.004650076999105 < -log(q_opt) < 0.004650076999106`; the lower endpoint exceeds `93/20000 = 0.00465` by at least `7.7e-8`, far above the 60-digit Decimal evaluation margin. `1-q_opt = 0.004639282... < 93/20000` shows why using `1-q` instead of `-log q` loses the certified threshold, exactly as recorded in C13's dossier.
   - The C13 13-digit prefix bracket `C_exp in (68.00418068843,68.00418068845)` gives `q_exp=2C_exp/137` and `-log(q_exp) > 0.007264561269434 > 363/50000 = 0.00726`.
   - Rational ordering: `C_exp < C_opt < C_new < C_seed` and floor ordering `0.002631195787865 < 0.0046 < 0.00465 < 0.00726`.
   - Propagation recommendation: C11 (line 24), C12 (line 52) and C15 (line 20) should replace their seed E-gate/mass-gap floor with the sharpest C13/C22 currency: `q <= q_exp`, `m >= 0.00726456/ell0` (or the rational-threshold floor `363/50000/ell0`), and their `q` bound with `q_opt`/`q_exp` as appropriate. C01's generic boundary rate (C01 dossier line 67) can likewise move from `0.002631195788/l0` to the optimized floor; its finite-R `Phi_*` rates are unaffected. C13 line 19/49, C14 line 38 and C22 line 14 are already consistent with the sharper ladder.

2. **Cross-campaign UV-OS cut-set conflict (`ERRATUM`).** C13 ledger line 20: "`OS_BASE` true open-leaf cut-set has 5 leaves `{B5_reading,B6_reading,SMITH_4.5,SMITH_5-11,R47}` (not `{R47}`); 7 conclusion sets inherit; corrected 49-node/65-edge graph". C13 line 17 records the same correction. The C22 bridge report (report 435) says at line 10 "`OS_BASE {R47}`", at line 73 "Open cut sets: `OS_BASE {R47}`" and "Every open cut contains `R47`", and at line 134 lists the old 37-node UV-OS graph. Its existence bundle `B_ex` (8 leaves) therefore omits `B5_reading`, `B6_reading`, `SMITH_4.5` and `SMITH_5-11` that the corrected 5-leaf `OS_BASE` cut requires. The C22 final ledger line 11 already uses the 5-leaf cut (canonical 41-node/16-rule DAG), so this is an internal C22 report-versus-ledger conflict surfaced by the cross-campaign map, not an open actual-Wilson gap. Resolution: the C13 accepted correction is binding; the bridge report's graph crosswalk should be rebuilt on the 49-node/65-edge graph before reuse; no theorem label changes.

3. **Stale C14 channel threshold (`ERRATUM`).** C22 ledger line 17 ("`FLOOR(kappa<1)`", `sigma_worst=1+kappa-n`) and line 28 ("`FLOOR(kappa<1)` staircase") still use the pre-correction C14 channel expression. C14 ledger lines 14, 34 and 50 record the C14 Taylor-order erratum: the Taylor-order-corrected full-source exponent is `sigma_fixed(kappa)=max(1,kappa)`, threshold `kappa<2` (first-order channels at every even `d>=6`; the old `1+kappa`/`kappa<1` lines are superseded). The scan finds this stale expression only in those two C22 ledger cells; the other 23 ledgers have no positive carry. Recommended correction: rewrite C22-L5/C22 verdict row 17 to `kappa<2`; retain the `kappa=1` sharp-boundary obstruction where independently proved.

4. **Erratum propagation clean checks (`PROVED` negative results).** No positive cross-campaign carry outside the owning campaign was found for: C14 `kappa<1`/`1+kappa` other than the two C22 cells above; C08 E-report-C08-1 stale constants `(1+1/n)^2` and `(n'/(n'-1))^3` (the only non-C08 occurrences are C21 kill/erratum rows line 14 and line 39, explicitly labelled KILL/ERRATUM/false); C06 cubic ordered-phase constants `(2n0/(2n0-1))^3`, `64/27`, `512/343`; C05 suspect fractions `15/11`, `7/576`, `5/384`, `1048591/1572608` (any non-C05 occurrence is a kill/erratum row or a substring of an unrelated source identifier). C15's E-target split `E^+`/`E^{+-}` is carried only by C15's ledger; C22 ledger line 14 also mentions the `E+`/`E+-` split, while C13 line 19 states that actual-Wilson positivity `D_N>0` collapses one- and two-sided; consumers C01/C11/C12/C14 still use a single E label, so the split should be labelled explicitly in those cards if `D_N>0` is not assumed.

**Ledger status change.** The campaign C21 counterexample/obstruction ledger and C24 errata register receive: (i) the exact four-level Smith-E floor ladder and propagation recommendation to C11/C12/C15/C01; (ii) the line-locked C13-versus-C22 bridge-report UV-OS cut-set conflict; (iii) the C22 `kappa<1` stale-carry erratum; and (iv) the verified negative propagation register. No actual 4D SU(2) Wilson G-row changes status.

---

## 2. Unified proof and obstruction map

### 2.1 Coverage snapshot

`cross_campaign_map.py` hashes all 24 `campaigns/report/C*/LEDGER.md` files and the global live ledger in `map.json`. At snapshot: 24/24 campaign ledgers parsed, 192/192 ledger-item rows (8 per campaign), 284 verdict-card data rows, 219 rows carrying at least one accepted/quantified label, 480 claims filed and 462 reports landed across the 20 campaign slots. All 24 global live-ledger rows (G1 to G24) are `OPEN`. Each ledger item carries its exact line number, status-cell labels, consumer cell and cross-campaign references in `map.json`.

### 2.2 Cross-campaign reference graph and circularity adjudication

The consumer-cell graph has 34 directed edges. The broader item-row plus verdict-row mention graph has 78 directed edges and 16 strongly connected components, of which three are nontrivial:

| Component | Edges inside component | Adjudication |
|---|---|---|
| `{C03, C15}` | C03-L7 consumer cell line 18 mentions C15; C15-L2 line 14 and C15-L8 line 20 mention C03 | Not a proof cycle. C15-L8 line 20 records "C03 no edge" for Card E-4; C03-L7 is restricted-flat abelian 1027/1028 benchmark only, with "no Wilson phase-transition implication" (C03 line 18). The cycle is administrative mention only. |
| `{C06, C07, C08}` | C06-L7 line 17 consumers C07/C08; C07-L4 line 16 and C07-L8 line 20 consumers C05/C06/C08/E; C08-L8 mentions C07 | Interface cycle only. C07's certified 39-node DAG is acyclic (`PROVED`, 67 checks; C07 ledger lines 16, 20); its interface node has ancestors exactly the four open C05/C06 roots and its pure algebra nodes have no open ancestor, while C06 and C08 bridge reports consume C07 downstream. No path from a C07 output back to a C06 proof theorem. |
| `{C09, C10, C11, C12, C13, C14}` | Broad item-row mentions across the constructive chain | No certified proof cycle. Each local graph is acyclic: C09-L8 line 18 (64 nodes), C10-L8 line 26 (45 nodes, 21 rules), C11-L8 line 24 (41 nodes/40 edges), C12-L8 line 18 (58 nodes and 31-node B2), C13-L8 line 20 (49 nodes/65 edges; dossier line 21: 62-node/80-edge), C14-L8 line 19 (61-node three-layer DAG). All local certificates state zero accepted-result paths to E, H2, existence or mass gap; the SCC is an artefact of mutual consumer/interface mentions. |

No campaign-level proof circularity survives; the three nontrivial components are administrative/interface projections. Every campaign's local cut-set statement remains consistent with all actual-Wilson leaves being `OPEN`.

### 2.3 Obstruction map at campaign level

The unified obstruction map has one certified terminal state: every accepted campaign result is conditional on at least one named `OPEN` actual-Wilson leaf, and every local DAG excludes an accepted-node path to the global targets. Key cut-set summaries reconciled across ledgers are:

- C22 final ledger line 11: canonical 41-node/16-rule DAG acyclic; `OS_BASE` 5-leaf cut; shortest OS-plus-mass-gap chain is 6 open leaves `{B5_READING,B6_READING,SMITH_4.5,SMITH_5-11,R47,E_SEED}` (line 12); full Wightman-plus-gap 11 leaves; `GAP_H2` 4 leaves `{H1,H2_DIAG,DEF44_DIAG,REG_Z_AC}` (line 15).
- C09-L8 line 18: minimal cuts for the two main targets are `{(B_tun)}` / `{CTL_s,X_cont<1/8192}` / `{M1_uniform_KP}` and `{BL,BP_f}` / `{M1,M2}` / `{BorelRem}`; no C09 node derives any target.
- C13-L5 line 17 and C13-L8 line 20: true `OS_BASE` cut is the 5-leaf set above on the corrected 49-node/65-edge graph.
- C14-L8 line 19/38: 61-node DAG acyclic; refinement `{I1_EXT,OPE_EXT,SUB,FLOOR}` replaces `I2`, adding 3 open leaves; C_opt bracket conservatively checked in contract v3.
- C10-L8 line 26: 45 typed nodes, 21 AND-rules, 30 facts, acyclic; mass-gap minimum cut `{EXIST_BASE}`; E minimum blocking cut size 5; 14 guarded direct edges certified absent.
- C20 ledger line 41: repaired subsequential cutoff-scaling theorem `(E-OS)_sub + (UG-W)_sub(c) + (NT) => nontrivial OS theory, unique vacuum, mass gap >= c`; abstract `PROVED`, actual-Wilson conditional, all three premises `OPEN`.

The map's obstruction theorem is therefore: any future claim closing an actual-Wilson G-row must contradict at least one line-locked local cut-set above, or supply the named open leaf; no ledger currently does so. The cross-campaign currency correction changes only conditional constants, not this obstruction frontier.

---

## 3. Reproducibility and checks

- `cross_campaign_map.py` uses only Python standard library (`hashlib`, `json`, `re`, `datetime`, `decimal`, `fractions`), reads only the 24 campaign ledgers, the global live ledger, agent report headers and the listed report lines, and writes only `map.json` and `checks.log` beside itself.
- `checks.log`: `SUMMARY PASS=100 FAIL=0`. Checks cover 24-ledger coverage and per-campaign 8-item integrity, per-ledger hashes, 24 OPEN global rows, exact seed and rational identities, bracket containment/inequality margins, the four-level constant ordering, the corruption test, erratum propagation scans, the UV-OS conflict line locks, and the C22 stale-carry confinement.
- `map.json` records the exact snapshot timestamp, every ledger SHA-256 and line count, every item row and verdict row with line numbers, graph edges, SCCs, locks and arithmetic outputs.

## 4. Labels and scope statement

`PROVED` applies to the exact arithmetic ladder, the coverage/graph audit, and the negative propagation scan in their stated finite/conditional scope. `ERRATUM` applies to the two line-locked conflict findings (C13 corrected UV-OS cut versus C22 bridge report 435; C22 `kappa<1` stale carry). `OPEN` applies to every actual 4D SU(2) Wilson target and every Smith-E premise. No toy, finite-model, conditional or adjacent-dimension result is presented as an actual 4D SU(2) Wilson proof.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
