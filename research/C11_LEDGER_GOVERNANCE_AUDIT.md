# Integrator card

- **Exact claims and labels:**
  1. **Reproducible Campaign C11 ledger snapshot (`PROVED` as exact file-state/log audit; snapshot 2026-12-23T19:09:55Z):** 20/20 C11 slots have `CLAIM.md`; 12 C11 `REPORT.md` files have landed (Chief, Deputy, L1, P1, E1, E2, E3, X1, X3, B1, B2, S1); all 12 carry an Integrator card and an explicit opening-exploited line. Wave-wide snapshot: 400/400 campaign slots have `CLAIM.md`, 5/400 have `STATUS.md`, and 206 `REPORT.md` files have landed; 206/206 carry Integrator cards and 8 non-C11 reports lack the explicit opening-exploited line. This is a file-state audit only, not a mathematical proof or a proof of any lane's theorem.
  2. **Lane-board discrepancies (`PROVED` as file-state discrepancies; no mathematical status changed):** (a) The rev1 claim registry and unclaimed list in `LANES.md` and `DIRECTIVES.md` still list 11 C11 slots as unclaimed, but all 11 have filed `CLAIM.md` (20/20 claimed; registry omits all 11). (b) LANES assigns the E2 computation lane to C11-L2, but the E2 CLAIM primary item is C11-L6 (C11-L2 is claimed by P2); E2's REPORT is now filed. (c) The C11-L5 ledger owner entry names X1, whose CLAIM primary items are C11-L1 and C11-L4 only; the L5 primary claimants are L1 and X3. (d) At snapshot the C11-L7 ledger owner entry named E3, whose CLAIM primary item is C11-L3 (the owner entry was changed after the snapshot, but no non-governance slot has C11-L7 as a primary claim item). (e) The ledger owner column omits active primary claimants on C11-L3, L4, L6 and L8.
  3. **Overlap and stall register (`PROVED` as CLAIM-field overlap; governance disposition `OPEN`):** six slots claim C11-L6 as primary (L2, E2, X2, F2, S1, H1), and E2's filed report now supplies a pinned one-plaquette rational certificate; S1 (scout) is performing a primary pinned-determinant computation in addition to its top-five opening list (role drift). B1 and B2 both claim C11-L8; X2 and F2 both claim C11-L3 and C11-L6 replication; E1, E3 and P3 share Wick/tree/constant territory. DIRECTIVES D2 assigns the log-exponent ruling (`M=20` row-sum versus `M=32` polydisc) to E1, but the E1 CLAIM does not mention `M=20`, `M=32` or the log exponent. C11-L7 has no non-governance primary claimant. These are governance flags for the Chief, not proof-lane conclusions.
  4. **Line-locked seed contradiction register (`PROVED` as exact line citations; mathematical conflicts tracked by owning lanes):** torus-split exponent and inside-ball polynomial differ between seed reports; the log-exponent accounting has a row-sum `20` versus polydisc `32` interpretation around `N_b^3` versus `N_b^1`; the uniform Cauchy-min constant on the inner polydisc is stated sharp in one seed and left open in `[1/R, 4/(3R)]` in another; complex-B holomorphy is OCR-conditional in two seeds and "printed" without caveat in one. E1's filed REPORT (38 PASS) claims a sharper conditional adjudication of the torus rate (kernel rate `delta_0`, torus rate `min(kappa_0, delta_0/4)` on `(LOC2*)`), superseding both seed values; the Chief ledger rev2 entry still carries `min(kappa_0/2, 3 delta_0/16)` subject to E1 line-lock, so Chief reconciliation is pending. The Deputy does not resolve mathematical conflicts.
  5. **Seed check-log counts (`PROVED` as exact log-text check, not a rerun):** committed logs contain PASS/FAIL totals 41/0, 43/0 plus 4/0, 44/0, 62/0 and 38/0 for the five seed reports. Independent reruns are owned by X2/F2, not by this audit.
  6. **Scope and errata-token audit (`PROVED` as file scan):** C11 files contain no unresolved actual-Wilson overclaim flagged by the scan (0 scope hits). The 20 scanned stale-token hits are 16 negated/errata-context lines and 4 benign numeric/classification contexts (`N_b^3`/`N_b^{3/2}` class distinction, Sylvester minor `63/16`, route constant `32/63`, plus this report's own register lines); no stale constant is asserted as current.
- **Scope:** Campaign C11 ledger and lane governance plus a wave-level sibling CLAIM snapshot. No new mathematical proof, no new constant evaluation, no actual-Wilson closure. Actual 4D SU(2) Wilson targets remain `OPEN` or `PROVED-CONDITIONAL` on named readings exactly as recorded in the accepted campaign verdict and seed reports.
- **Constants (inherited, protected in the audit):** `c_G = 11/(3 pi^2)`, `c_* = 17/(3 pi^4)`, `gamma_2 = 51/121`, `B_L/A_L = 17/(11 pi^2) = 0.156587283811...`, `149/1000 < B_L(13) < 3/20`, `p0 = 24` (fixed rate; `p0 = 6` false), row-sum `15 A_0^5 D`, `C_5^(2)` grouping as in the seed ledger, and `M(a) = 4a + 2 + 6 = 4a + 8` (`a=3` gives `M=20`; `a=6` gives `M=32`). No new constant is claimed.
- **Files (artifacts):** `REPORT.md`; `ledger_audit.py` (pure Python 3 stdlib, deterministic); `ledger_audit.json`; `LEDGER_AUDIT.log`; `DIRECTIVES_PROPOSAL.md`; live lane-board update in the campaign `LANES.md`.
- **One-line public summary:** A deterministic ledger and lane audit of the O4c/LOC2, complex-B, Wick-pairing, c2-infinity and B_eff campaign: complete claim inventory, stale-registry and lane-ownership flags, overlap and stall register, and line-locked seed contradiction table, with all actual-Wilson targets left open.
- **Opening exploited -> result -> ledger status change:** The C11 live ledger/lane board, all 20 C11 CLAIM files, wave sibling CLAIM/REPORT files, and the five seed reports plus their check logs are audited line-by-line at snapshot 2026-12-23T19:09:55Z. Result: 20/20 C11 slots claimed; 12 C11 reports filed; four concrete lane-board contradictions (stale rev1 unclaimed list, E2 assignment mismatch, L5/L7 owner mismatches, L6 six-slot cluster plus S1 role drift), one ruling-gap stall risk (`M=20/32`), and a line-locked seed contradiction table. Ledger item moved: C11-L1..L8 governance accounting updated from the launch board to a live, reproducible audit board; mathematical ledger statuses are not promoted by this slot.

---

## 1. Snapshot summary

Snapshot command: `python3 ledger_audit.py` (pure Python 3 stdlib; reads the wave manifest, campaign lane boards and ledgers, and every sibling `CLAIM.md`, `STATUS.md`, `REPORT.md`). Snapshot time: 2026-12-23T19:09:55Z.

| Metric | Value |
|---|---:|
| Campaign slots in manifest | 400 |
| Campaign slots with `CLAIM.md` | 400 |
| Campaign slots without `CLAIM.md` | 0 |
| Campaign slots with `STATUS.md` | 5 |
| Campaign slots with `REPORT.md` | 206 |
| C11 slots with `CLAIM.md` | 20 / 20 |
| C11 slots with `REPORT.md` | 12 / 20 |
| C11 reports with Integrator card and opening-exploited line | 12 / 12 |
| Wave reports with Integrator card | 206 / 206 |
| Wave reports missing explicit opening-exploited line | 8 (all non-C11) |

All 400 campaign slots now have a CLAIM file. Snapshot is inherently time-sensitive: the deterministic script and JSON log record file hashes and line numbers so any later rerun can be diffed.

## 2. Campaign C11 claim and ledger board (role-level, public-safe)

Each slot's primary ledger item(s) are parsed from the Ledger-item field of its `CLAIM.md`; secondary mentions (scope, cross-feed, constants) are separated. Full hashes, line counts and artifact names are in `LEDGER_AUDIT.log`.

| Role | Primary ledger claim(s) | Secondary items | State at snapshot | Governance note |
|---|---|---|---|---|
| Chief (C00) | C11-L1..L8 | none | REPORT filed | verdict card + checks |
| Deputy / Ledger Officer (D1) | C11-L1..L8 governance | none | working + this report | no proof threads |
| L1 Exploitation Theory | C11-L4, C11-L5 | C11-L8 | REPORT filed | distinct weighted-harmonic/sandwich method |
| L2 Exploitation Computation | C11-L6 | C11-L4 | working artifacts | L6 cluster |
| P1 Proof | C11-L1 | none | REPORT filed | in lane |
| P2 Proof | C11-L2 | none | working artifacts | in lane |
| P3 Proof | C11-L3 | none | working artifacts | in lane |
| P4 Proof | C11-L4 | none | working artifacts | in lane |
| E1 Computation | C11-L1 | C11-L5 constants | REPORT filed | owns torus-split/C5/histogram ruling; E1 CLAIM does not mention M=20/32 |
| E2 Computation | C11-L6 | C11-L4 | REPORT filed | LANES row says C11-L2; mismatch |
| E3 Computation | C11-L3 | none | REPORT filed | accepted finite refinement |
| X1 Red-team | C11-L4, C11-L1 | none | REPORT filed | filed CE-1 erratum, CE-2 survival, (SI+) attribution erratum |
| X2 Red-team | C11-L3, C11-L4, C11-L6 | C11-L1, L2, L5, L7 scope | working artifacts | replication overlap with F2 |
| X3 Red-team | C11-L5 | none | REPORT filed | in lane; STATUS filed |
| B1 Bridge | C11-L8 | C11-L1..L7 scope only | REPORT filed | bridge overlap with B2 |
| B2 Bridge | C11-L8 | C11-L1..L7 scope only | REPORT filed | bridge overlap with B1 |
| F1 Formalization | C11-L3, C11-L4 | C11-L1 audit | working artifacts | Lean/formal lane |
| F2 Reproducibility | C11-L3, C11-L6 | C11-L1..L8 coverage | working artifacts | rerun overlap with X2 |
| S1 Scout | C11-L8, C11-L6, C11-L4 | none | REPORT filed | scout role drift into primary L6 computation; top-five attack list present |
| H1 Wildcard | C11-L6, C11-L4 | none | working artifacts | L6 cluster |

**Ledger coverage by item (primary claimants, non-governance):**

| Ledger item | Primary non-governance claimants | Governance status |
|---|---|---|
| C11-L1 | P1, E1, X1 | active; κ_V constant remains open under E1 ruling |
| C11-L2 | P2 | active; OCR-conditional |
| C11-L3 | P3, E3, X2, F2, F1 | active; E3 report filed |
| C11-L4 | L1, P4, X1, X2, F1, S1, H1 | active; actual Wilson OPEN |
| C11-L5 | L1, X3 | active; X3 report filed |
| C11-L6 | L2, E2, X2, F2, S1, H1 | six-slot cluster, coordination required |
| C11-L7 | none | **no primary non-governance claimant**; secondary scope mentions only |
| C11-L8 | B1, B2, S1 | active; bridge cluster B1/B2 |

## 3. Lane-board and owner-column discrepancies

These are exact file-state findings from the audit log; all are governance flags, not mathematical refutations.

1. **Stale rev1 "UNCLAIMED" registry.** `LANES.md` line 43 and `DIRECTIVES.md` line 28 list the same 11 C11 slots as unclaimed at rev 1. Every one now has `CLAIM.md` (claim=yes in the log), so the live board must replace that row. The automated registry check reports all 11 claimed C11 slots absent from the rev1 claim-registry rows (only nine slots appear in the old registry rows).
2. **E2 lane assignment mismatch.** `LANES.md` line 16 assigns E2 to `C11-L2`; E2's Ledger-item field names C11-L6 primary (C11-L4 secondary) and explicitly disclaims C11-L2 because P2 owns it. This is the sole C11 out-of-lane primary claim in the automated check (one other occurs in a non-C11 campaign). E2's REPORT is now filed and is still listed under C11-L6 primary.
3. **C11-L5 owner mismatch.** `LEDGER.md` line 21 lists X1 as owner; X1's primary claims are C11-L1 and C11-L4 only. X1's CE-1/CE-2 audit supports L5 indirectly, but the primary L5 claimants are L1 and X3. The audit flags the X1 entry as "does not claim item primary".
4. **C11-L7 owner and orphan item.** At snapshot `LEDGER.md` line 23 listed E3 as owner; E3's primary claim is C11-L3 only. No non-governance CLAIM names C11-L7 as primary; eight slots mention it only in secondary scope lines. This is the only C11 ledger item without a primary non-governance claimant. Later ledger edits during the snapshot window changed the L7 owner entry, but the invariant finding remains: no non-governance slot claims C11-L7 as its primary item.
5. **Owner-column omissions.** The audit finds 67 wave-wide cases where a slot's LANES assignment is not listed in the ledger owner column, and 47 cases where a ledger owner slot does not claim that item as primary. For C11 the active omissions at snapshot are: P3 on L3; P4 and L1 on L4; L2, E2, F2, S1, H1 on L6; B1 and S1 on L8. The Chief should reconcile the canonical map before the final verdict card.
6. **Stale "(unclaimed)" tag.** `LEDGER.md` line 17 still tags P1 as unclaimed at snapshot, while P1 has a filed REPORT and artifacts.

## 4. Overlap, cluster and stall register

1. **C11-L6 pinned-determinant cluster (6 primary claimants).** L2 (two-plaquette ladder), E2 (pinned one-plaquette determinant cascade certificate), X2 (clean-room replication), F2 (hash-pinned rerun manifest), S1 (pinned 2x2 affine cascade straddle plus top-five list), H1 (multi-field Gaussian-determinant tail theorem). The methods are not identical, but the shared target risks duplicate `B_eff` values and inconsistent model definitions. Proposed coordination is in `DIRECTIVES_PROPOSAL.md` P3.
2. **S1 role drift.** The S1 mission is external scouting/top-five attacks. Its CLAIM and REPORT add a primary pinned `B_eff` computation (C11-L4/L6) with a 25-PASS check log and keep the top-five list in section 2. The Chief should either ratify an expanded S1 scope or require S1 to cross-cite the L2/E2/H1 canonical computation.
3. **B1/B2 bridge overlap.** Both B1 and B2 claim C11-L8 primary and both produce consumer DAG/no-edge material. Proposed split: B1 owns quantitative mass-gap-route interface constants; B2 owns scope-typed consumer statements and overclaim audit; one canonical DAG/table or explicit cross-reference.
4. **X2/F2 replication overlap.** Both claim C11-L3 and C11-L6 primary, and both touch C11-L1..L8 reproducibility. Proposed split: F2 owns runnable hash-pinned rerun manifest and corruption controls; X2 owns adversarial clean-room reimplementation and scope/constant verdicts, citing the canonical logs.
5. **E1/E3/P3 Wick/tree cluster.** E1 owns the C11-L1 constant/histogram/torus-split ruling, E3 owns the exact finite-poset/Wick testbeds (already filed), and P3 owns the analytic Cauchy-min extremal. Other lanes should cite these rulings rather than regenerate the 23-pairing table.
6. **Ruling-gap stall risk.** `DIRECTIVES.md` line 17 (D2) assigns the `log exponent 20 (row-sum) vs 32 (polydisc)` ruling to E1, but the E1 CLAIM does not mention `M=20`, `M=32` or the log exponent. Until this is assigned explicitly, bridge statements using `M=20` should mark it conditional on the row-sum hypothesis and cite the `M(a)=4a+8` derivation.
7. **CE-1 erratum and E1 torus-rate update (snapshot-window changes).** The CE-1 erratum is ACCEPTED in `LEDGER.md` line 43 and `DOSSIER.md` line 32, with X1's REPORT (7 PASS), repaired CE-1, CE-2 survival and `(SI+)` attribution erratum accepted; the audit's former "provisional" flag cleared by the 19:09:55 snapshot. During the snapshot window E1's REPORT was also filed (38 PASS): it claims conditional sharp rates `delta_0` (kernel) and `min(kappa_0, delta_0/4)` (torus) on `(LOC2*)`, superseding both seed values `min(kappa_0/2, delta_0/16)` and `min(kappa_0/2, 3 delta_0/16)`. The Chief rev2 ledger/dossier entries reviewed after the snapshot carry `min(kappa_0/2, 3 delta_0/16)` subject to E1 line-lock, so the Chief should reconcile E1's sharper conditional rate into the verdict card and directives. X1 also records the consumer-safe weaker `kappa_V^(2) = (1/2) min(kappa_0, delta_0/8)`.

## 5. Line-locked seed contradiction register

Seed files are referenced by their public report identifiers (`earlier report`, `earlier report`, `earlier report`, `earlier report`, `earlier report`). Line numbers are from the snapshot; the script fails loudly if any cited token disappears.

| Topic | Side A (file:line) | Side B (file:line) | Status / owner |
|---|---|---|---|
| Torus-split exponent | `earlier report` L55: `kappa_V^(2) = (1/2) min(kappa_0, delta_0/8) = min(kappa_0/2, delta_0/16)`, using `l^24` absorption | `earlier report` L76: `kappa_V^(2) = min(kappa_0/2, 3 delta_0/16)`, inside-ball polynomial `O(l^8)` with histogram `0:1524,1:622,2:37` | E1 REPORT filed (38 PASS) claims conditional sharp rates `delta_0` / `min(kappa_0, delta_0/4)` on `(LOC2*)`, superseding both seeds; Chief rev2 ledger line 44/line 17 carries `3 delta_0/16` subject to E1 line-lock; reconcile |
| Log exponent accounting | `earlier report` L17, L106: `12+2+6=20` (`N_b^3` route, row-sum) and `24+2+6=32` (`N_b^6` route); `earlier report` L19, L49, L110: row-sum improves `32 -> 20`; `earlier report` L11, L33: `M(a)=4a+2+6=4a+8`, `a=3 -> 20` | `earlier report` L32: `N_b^3` is a pointwise-extremal artifact, expectation is `O(N_b)`; L41: `M=32` inherited | OPEN interpretation/ruling gap; D2 names E1 but E1 CLAIM silent on M=20/32 |
| Uniform Cauchy-min constant | `earlier report` L41, L112: sharp `M/(2r)` at the center; `earlier report` L226: Cauchy-min sharp constant `4/r_0` on `D_{r_0/4}` | `earlier report` L23: on `D_{R/2}` Schwarz-Pick gives `<= 4/(3R)`; exact uniform value remains OPEN in `[1/R, 4/(3R)]` | OPEN analytical question; P3 owns two-variable extremal; center constant used conditionally |
| Complex-B holomorphy label | `earlier report` L33, L107 and `earlier report` L21: PROVED-CONDITIONAL on OCR reading, strict print-only OPEN at `(A1-C)`; `earlier report` L21: OCR-level reading, page-image fidelity remains a reading | `earlier report` L32: "Printed RG2 Lemmas 1-2 support complex-B holomorphy" without OCR caveat on that line | OPEN primary-source lock; P2 owns page-image/line-level audit |
| p0 fixed-rate exponent | `earlier report` L21, L40, L108: `p0=24`; `(1+|x|)^6` attachment claim false; `earlier report` L12: `p0=24` sharp at fixed rate | (no opposing seed claim; legacy `p0=6` is false; rate drop absorbs polynomial) | resolved in seeds; E3 filed sharper lower witness; no C11 file asserts stale p0=6 except in negated/errata context |
| Row-sum 15D versus 31/2 | `earlier report` L8: sharp row-sum `K_exp=15` at `A0=Gamma0=1`, saturating all channels; `earlier report` L19, L48: `15 A_0^5 D` | `earlier report` L8 notes older `31/2` kept an `aaC` 1/2 slack; `earlier report` L51 rejects stale half-value `17/(22 pi^2)` | resolved; E3 report contains explicit simultaneous 15D saturation witness |
| Scheme covariance | `earlier report` L25, L97; `earlier report` L32: `A'=A`, `B'=B`, `C'=C+B c0-A c1` | older displayed C' formula superseded | resolved; all C11 files checked consistent |

Additional audit facts: all 24 line-lock entries in the script were found (`found=yes` for every row); hashes of the five seed reports are recorded in `LEDGER_AUDIT.log` so later drift is detectable.

## 6. Seed check-log verification

| Seed report | Log file | Expected PASS | Found PASS | Found FAIL | Verdict |
|---|---|---:|---:|---:|---|
| `earlier report` | `checks.log` | 41 | 41 | 0 | match |
| `earlier report` | `run.log` | 43 | 43 | 0 | match |
| `earlier report` | `plaquette_exact_output.txt` | 4 | 4 | 0 | match |
| `earlier report` | `checks_output.txt` | 44 | 44 | 0 | match |
| `earlier report` | `checks_output.txt` | 62 | 62 | 0 | match |
| `earlier report` | `checks.log` | 38 | 38 | 0 | match |

This verifies only that the committed logs match the counts claimed in the seed reports. It does not rerun the seed scripts; full independent reruns are assigned to X2/F2.

## 7. Scope, errata-token and delivery checks

- **Errata-token scan:** twenty pattern hits across C11 CLAIM/REPORT files; sixteen are in negated or errata context (for example "false at fixed rate", "polydisc bound true", undercount/histogram context, and this report's own register lines); four are benign numeric/classification contexts (the `N_b^3`/`N_b^{3/2}` class distinction, Sylvester minor `63/16`, route constant `32/63`, and a non-stale classification sentence). No stale constant is asserted as current.
- **Scope-language scan:** zero unresolved overclaim hits after excluding lines that quote the ledger target's own wording and lines with explicit OPEN/conditional/negative qualifiers. All twelve filed C11 reports state actual-Wilson OPEN or conditional scope; no toy/model result is promoted.
- **Delivery format:** all twelve C11 reports include an Integrator card and an opening-exploited line. Wave-wide, eight non-C11 reports (roles P3, E1, X3, B1, X3, P1, X3 and B1 across campaigns C05, C09, C10, C15 and C18) lack the explicit opening-exploited line; the Live Ledger Coordinator/integrator should return those for format repair. Only 5/400 campaign slots have `STATUS.md`; C11 lanes should file STATUS or have the Chief waive it in favor of CLAIM plus REPORT.
- **Limitations:** this report does not certify any theorem, does not rerun any seed checker, does not edit the campaign ledger, directives or dossier (Chief-owned), and does not claim actual-Wilson closure. It is a reproducible governance snapshot; rerunning the script after further sibling writes will change the counts and hashes by design.

## 8. Reproducibility

From the repository root:

```sh
python3 <audit script path>/ledger_audit.py
```

The script writes `ledger_audit.json` (canonical sorted JSON with all slot, hash, line and contradiction records) and `LEDGER_AUDIT.log` (human-readable line-stable log). It uses only the Python 3 standard library, performs no network access, writes only its own output files and never modifies sibling slots, campaign files or public files.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
