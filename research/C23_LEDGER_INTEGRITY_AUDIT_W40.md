# Campaign C23 ledger-integrity audit: owner-map conflicts, lane coverage, and live public Lean errata

**Snapshot:** 2026-12-24T00:27:40Z. **Role:** Deputy Chief / Ledger Officer (D1). **Scope:** campaign ledger integrity, lane/slot coverage, cited-artifact existence, and static public-Lean tree / earlier report errata recheck. No proof lane claimed; no Lean build; no the public repository edits; no actual 4D SU(2) Wilson claim made or changed.

## Integrator card

- **Exact claims / labels:**
  - `PROVED` (line-locked deterministic ledger audit): four C23 LEDGER-row/lane-board owner conflicts at `campaigns/report/C23/LEDGER.md:15-18` versus canonical `campaigns/report/C23/LANES.md:15-18` (L5→lane earlier report, L6→earlier report, L7→earlier report, L8→earlier report, each lane actually assigned to L1/L2/L3/L4 respectively). Cited seed `campaigns/report/C23/DOSSIER.md` is missing; report campaigns exist only for C01-C20. At snapshot, 6 of 20 C23 slots had no `CLAIM.md`, 20/20 had no `STATUS.md`, 18/20 had no `REPORT.md`; report coverage was 447 CLAIM files / 447 directories but only 10 `STATUS.md` files (2.2%) and 0 report CLAIM/STATUS files mention C23.
  - `PROVED` (snapshot static tree audit): current `the public repository/lean` contains **134 `.lean` files, 41,363 lines, 1,724,598 bytes, 51 module directories under `YM/` plus 1 root file `earlier report.lean`**; docs `FORMALIZATION.md:7` claims 125 files / 46 module groups, i.e. stale by 9 files and 5 module directories at snapshot. Comment/string-aware code-token scan: 3 `sorry` at `ChallengeV02/YMChallengeV02.lean:625` and `report/Target.lean:57,75`; 0 `admit`, 0 declaration-level `axiom`, 0 `unsafe`, 0 `opaque`; 3 `native_decide` at root `earlier report.lean:20,25,31`.
  - `COUNTEREXAMPLE` (public policy/document contradiction; line-locked): docs `FORMALIZATION.md:27` states "The source files avoid `sorry`, custom `axiom` declarations, and `native_decide`", contradicted by 3 placeholder `sorry`s and by 3 `native_decide` proofs in public root file `earlier report.lean` (64 lines, 2,643 bytes, sha256 `6704c7bddbd3dda1b7f80a6b1f75fe7bd1c4b97206b76c81ea0f42df153962a0`). The two reported `earlier report` defects were: non-standard local native axioms (earlier report) and banned-token use; the candidate is now present in the public tree and has no `ERRATA.md` entry.
  - `PROVED` (persisting earlier report F1-F6/F8 errata at snapshot): F1 docs line 27 wording unchanged; F2 module map omits 18 actual `YM/` directories (`C09CORE, report, report, W37R430, earlier report, W38C16, W38E100, earlier report, earlier report, earlier report, earlier report, earlier report, earlier report, earlier report, earlier report, earlier report, earlier report, earlier report`) and duplicates an earlier working report, an earlier working report; F3 126 stale `lean/YM/report/...` references (45 unique paths, 26 files; 122 non-Lean references in 23 files + 4 Lean-doc references in 3 files); F4 `earlier report/Core.lean:359` still defines `K1star` with `/(16*(1+a))` and `:681` proves `K1star 2 0 = 1/8` (sharp `/4` gives `1/2`); F5 `report/AxiomAudit.lean:1-2` still has bare `import FluxSplit` / `import PinnedCore`; F6 workspace `TARGET.md:122` still says "No Lean challenge exists yet"; F8 root `earlier report.lean:20,25,31` `native_decide`.
  - `OPEN`: all C23-L1..L8 ledger rows remained at seed status `OPEN` with the seed verdict card at snapshot; no Chief ledger repair was yet present in `campaigns/report/C23/{LEDGER,DIRECTIVES,DOSSIER}.md` when scanned. All actual 4D SU(2) Wilson targets remain `OPEN`; sibling proof/certification results are not adjudicated here.
- **Scope:** ledger paperwork, slot/claim/status registry, cited-path existence, and static lexical/tree checks only. Snapshot-dependent counts may drift as the live public tree and lane claims evolve; rerun the deterministic audit script for a fresh snapshot.
- **Constants checked:** C23 rows/conflicts 8/4; C23 slots 20 (14 CLAIM, 0 STATUS, 2 REPORT); report dirs/CLAIM/STATUS/REPORT 447/447/10/440; public Lean files/lines/bytes/module-dirs/root 134/41,363/1,724,598/51/1; code tokens `sorry=3`, `native_decide=3`, `axiom=0`, `admit=0`, `unsafe=0`, `opaque=0`; stale references 126 occurrences / 45 unique paths / 26 files; `earlier report.lean` sha256 `6704c7bd…`; `K1star` lossy `/16` at `n0=2,a=0` gives `1/8` vs sharp `/4` `1/2`.
- **Files:** `REPORT.md`, `CLAIM.md`, `STATUS.md`, `ledger_audit.py`, `lane_audit.log`, `LANE_BOARD_PROPOSAL.md`.
- **One-line public summary:** A line-locked ledger audit finds four C23 owner-map conflicts, a missing seed dossier, sparse status/slot coverage with heavy claim overlap on L1-L3, and live public Lean errata including a public root core with three `native_decide` proofs plus stale docs counts, module map, and paths.
- **Opening exploited:** launch C23 ledger seed and earlier report public-tree errata audit; the opening is a deterministic slot-by-slot ledger-officer cross-check of ledger rows, lane board, claims/status, cited artifacts, and live public-tree claims.
- **Ledger item moved:** C23-L6 and C23-L7 receive a line-locked ledger-integrity/errata verdict with named file:line evidence and proposed corrections; feeds C23-L8 final verdict. Actual-Wilson scope unchanged (all `OPEN`).

## 1. Method and reproducibility

The audit is a pure-stdlib Python script (`ledger_audit.py`) producing `lane_audit.log`; it reads only files under the workspace:
1. Parses `campaigns/report/C23/LEDGER.md` rows and `LANES.md` rows and cross-checks each ledger row's "lane report-xxx" against the lane's assigned target.
2. Walks all 20 C23 slots (earlier report..460), extracts CLAIM status/ledger-item names, and reports missing CLAIM/STATUS/REPORT plus primary-claim overlaps per ledger item.
3. Checks seed and literal repo-relative path citations in C23 ledger/lanes/directives/dossier, campaign mission, and present C23 claims.
4. Summarises all report sibling `CLAIM.md` / `STATUS.md` / `REPORT.md` coverage.
5. Recomputes the current public Lean tree, runs a comment/string-aware Lean lexer token scan, and rechecks earlier report F1-F8 against the live tree.

Snapshot command (from workspace root): `python3 the working archive report/ledger_audit.py`. Output is recorded verbatim in `lane_audit.log`; only the footer timestamp is nondeterministic. No network, no Lean build, no mutation outside the slot.

## 2. Ledger owner-map conflicts (line-locked)

`campaigns/report/C23/LEDGER.md` assigns lanes sequentially to L1..L8, but `LANES.md` assigns the proof and computation lanes to L1..L4 only. Four rows conflict:

| Ledger row (LEDGER.md line) | LEDGER owner lane | Actual LANES.md assignment (line) | Verdict |
|---|---|---|---|
| C23-L5 (`:15`) | earlier report | earlier report = Computation E1 on C23-L1 (`:15`) | CONFLICT |
| C23-L6 (`:16`) | earlier report | earlier report = Computation E2 on C23-L2 (`:16`) | CONFLICT |
| C23-L7 (`:17`) | earlier report | earlier report = Computation E3 on C23-L3 (`:17`) | CONFLICT |
| C23-L8 (`:18`) | earlier report | earlier report = Red-Team X1 on C23-L4 and C23-L1 (`:18`) | CONFLICT |

Rows C23-L1..L4 (`LEDGER.md:11-14`, lanes earlier report..448) agree with `LANES.md:11-14`. Sibling claims independently log the same owner-column error (e.g. E1 claim follows `LANES.md`/mission and records the C23-L5 row mismatch as an erratum). Proposed Chief repair is in `LANE_BOARD_PROPOSAL.md` §1; Deputy did not edit the Chief-owned ledger.

## 3. Seed and cited-artifact gaps

- `campaigns/report/C23/DOSSIER.md` is cited in `campaigns/report/C23/LEDGER.md:23`, campaign mission line 23, and the X2 claim, but does not exist: `campaigns/report/` contains only C01-C20. The other four seed artifacts exist: `campaigns/report/C04/DOSSIER.md`, `the working archive report/LEAN_QUEUE.md`, `the working archive report/REPORT.md`, `the working archive report/REPORT.md`.
- Literal path scan across C23 docs and present claims checked 24 cited paths; the only genuine missing cited artifact was the report C23 dossier (a self-reference to the then-unwritten `REPORT.md` resolved on completion).
- `LANES.md` cites `external_research/HANDOFF.md`; the path exists.

## 4. Lane coverage, stalled slots, and claim overlap (snapshot)

**C23 slot registry (20 slots):** 14 CLAIM files present, 6 missing (`earlier report, earlier report, earlier report, earlier report, earlier report, earlier report`); 0 `STATUS.md`; 2 `REPORT.md` (earlier report, earlier report). `earlier report` (Chief) filed a claim and cites this Deputy audit; `campaigns/report/C23/{LEDGER,DIRECTIVES,DOSSIER}.md` were still launch-seeded at snapshot.

**Primary-claim overlap by ledger item (excluding Chief ledger owner and cross-cutting Deputy):**

| Item | Lane count | Slots / methods |
|---|---:|---|
| C23-L1 | 6 | earlier report (P1 replay chain), earlier report (E1 exact tables), earlier report (X1 queue+constants), earlier report (X2 referee), earlier report (F1), earlier report (S1 scout) |
| C23-L2 | 5 | earlier report (P2 kernel gate), earlier report (X2), earlier report (F1), earlier report (S1), earlier report (H1 gate attack) |
| C23-L3 | 6 | earlier report (theory challenge/certlib refutation), earlier report (statement resolver), earlier report (lexical/testbed fidelity), earlier report (consumer DAG), earlier report (F1), earlier report (S1) |
| C23-L4 | 2 | earlier report (queue forensics), earlier report (S1) |
| C23-L5 | 3 | earlier report (E1), earlier report (X2), earlier report (H1) |
| C23-L6 | 0 dedicated lanes | Chief + Deputy only |
| C23-L7 | 3 | earlier report (F1), earlier report (S1), earlier report (H1) |
| C23-L8 | 4 | earlier report (X1), earlier report (X2), earlier report (B1), earlier report (H1) |

Assessment: overlap is concentrated on L1/L2/L3 and mostly method-distinct (constant replay vs gate vs referee vs fidelity vs scout); it should be coordinated by deliverable and cross-reference, not treated as duplicate proof threads. L6 has no dedicated computation lane, while six slots have no claim; proposed redirections are in `LANE_BOARD_PROPOSAL.md` §4. No lane has a live `STATUS.md`; report sibling coverage at snapshot was 447 agent directories with 447 CLAIM files, 440 REPORT files, and only 10 STATUS files (earlier report/066/068/102/177/214/216/288/342/382; 437 claims without STATUS); no report CLAIM/STATUS mentions C23.

## 5. Live public Lean tree errata recheck (earlier report F1-F8)

Snapshot of `the public repository/lean`: **134 files / 41,363 lines / 1,724,598 bytes / 51 `YM/` module dirs + 1 root `.lean` file**. Docs `FORMALIZATION.md:7` says 125 files / 46 groups → stale. The earlier report historical snapshot (101 files / 30,441 lines / 1,287,940 bytes / 33 dirs + 2 root) is superseded by live-tree growth; that drift is not itself an erratum, but live doc counts must be regenerated.

| ID | Status at snapshot | Evidence |
|---|---|---|
| F1 | OPEN | `docs/FORMALIZATION.md:27` still says source files avoid `sorry`/custom `axiom`/`native_decide`; 3 code `sorry` placeholders exist at `ChallengeV02/YMChallengeV02.lean:625` and `report/Target.lean:57,75`. |
| F2 | OPEN / worse | Module map omits 18 actual directories (`C09CORE, report, report, W37R430, earlier report, W38C16, W38E100, earlier report, earlier report, earlier report, earlier report, earlier report, earlier report, earlier report, earlier report, earlier report, earlier report, earlier report`); duplicates an earlier working report, an earlier working report. |
| F3 | OPEN | 126 stale `lean/YM/report/...` strings, 45 unique paths, 26 files: 122 occurrences in 23 non-Lean files + 4 in 3 Lean files. |
| F4 | OPEN | `earlier report/Core.lean:359` `def K1star ... /(16*(1+a))`; `:681` `example_K1star : K1star 2 0 = 1/8`; sharp `/4` gives `1/2` at `(n0,a)=(2,0)`. |
| F5 | OPEN | `report/AxiomAudit.lean:1-2` bare `import FluxSplit` / `import PinnedCore`. |
| F6 | OPEN | workspace `TARGET.md:122` says "Status: open. No Lean challenge exists yet." |
| F7 | historical | earlier report's 101-file/30,441-line snapshot is superseded by live tree growth; current public docs line 7 count is stale as above. |
| F8 | OPEN / live public policy violation | Root `the public repository/lean/earlier report.lean` (64 lines, 2,643 bytes, sha256 `6704c7bddbd3dda1b7f80a6b1f75fe7bd1c4b97206b76c81ea0f42df153962a0`) uses `by native_decide` at lines 20, 25, 31; not mentioned in `ERRATA.md`; contradicts `docs/FORMALIZATION.md:27` and the public policy against `native_decide`. |

Code-token scan details: `sorry=3` (locations above), `admit=0`, declaration-level `axiom=0`, `unsafe=0`, `opaque=0`, `native_decide=3` (all in root `earlier report.lean`). The 3 `native_decide` proofs are exactly the three theorems flagged as non-standard-axiom `earlier report` declarations in earlier report; they should be quarantined or replaced (e.g. kernel `decide`/explicit proof) before public export, and the root file must be added to or excluded explicitly from the module inventory. No the public repository edits were performed by this lane.

## 6. Proposed corrections (for Chief / integrator)

1. Fix `LEDGER.md` lines 15-18 owner lanes (or mark `LANES.md` canonical and add a correction note); exact proposal in `LANE_BOARD_PROPOSAL.md`.
2. Remove or replace missing seed `campaigns/report/C23/DOSSIER.md` citation; note report campaigns end at C20.
3. Require `STATUS.md` at claim time and closure for every lane; record overlap deliverables explicitly for L1/L2/L3.
4. Route stalled slots earlier report/448/450/454/456/458 to concrete artifacts (or absorb as Chief intends).
5. Hand F1-F8 live errata (especially F8 root `earlier report.lean` and stale `FORMALIZATION.md` count/map) to the integrator as hold-or-fix items; do not silently export the root core.

## 7. Labels and scope statement

All results above are deterministic finite audits of files and counts: `PROVED` line-locked verdicts. The document-versus-code contradiction at `FORMALIZATION.md:27` versus `earlier report.lean:20,25,31` is a `COUNTEREXAMPLE` to the literal public claim. C23-L1..L8 ledger statuses and all actual 4D SU(2) Wilson targets remain `OPEN`; no toy, finite, or conditional result is presented as a 4D Wilson proof. Only the audit script's timestamp is non-deterministic; all counts are reproducible from the live tree at rerun time.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
