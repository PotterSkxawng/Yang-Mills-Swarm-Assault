# Campaign Liaison and Directive Audit: chief board freshness, orphaned lanes, and end-of-wave-only dossiers

## Integrator card

- **Exact claims/labels:**
  1. `PROVED (certified exact filesystem census / line-locked source verdict; governance, not a mathematical theorem)`: at snapshot `2026-12-24T05:03:38Z` (466.12 min after launch floor `2026-12-23T21:17:30Z`), across all 24 report campaigns, 480 worker slots, 480 claim files and 462 report files, only **5/24 chiefs are ACTIVE_FRESH** (ledger, directives and dossier each lag the last worker filing by at most 35 min): **C04, C11, C18, C22, C24**. **14/24 are STALE_CHIEF_BOARDS_AT_CUT** (core-board lag >35 min): C01, C02, C05, C06, C07, C08, C09, C10, C13, C14, C15, C17, C19, C21 (max lag 95.8-358.4 min). **5/24 show the END_OF_WAVE_ONLY_DOSSIER pattern** (dossier refreshed at least 60 min after directives, with directives still >60 min behind the last filing): **C03, C12, C16, C20, C23**. **0/24** have all four boards untouched since launch; all 24 have touched ledger, directives and dossier at least once; 0 worker directories are missing.
  2. `PROVED (exact census)`: **171 reports** postdate their campaign's last ledger update, **253** postdate directives, and **177** postdate the dossier. **5 orphaned claims** (claim filed, no report, absent from ledger/directives/dossier) remain: one in C21 and four in C24; all five appear only in their campaign's lane board. **13** further claim-only lanes are acknowledged in chief boards (C01 one, C02 one, C18 one, C20 one, C23 two, C24 seven). **16 reports** are unacknowledged by slot identifier across the three chief boards in 8 campaigns (C06 three, C07 three, C08 two, C09 three, C17 one, C20 one, C21 two, C22 one).
  3. `OPEN` (unchanged): all actual 4D SU(2) Wilson mathematical targets. This is a governance and source-fidelity audit only; it proves no mathematical claim and promotes no model-class or toy result.
- **Scope:** report campaign governance across all 24 campaigns: filesystem mtimes, board content hashes and slot acknowledgements for each campaign's ledger, directives, dossier and lane board against filed worker claims/reports mapped by the wave manifest. The wave was live at snapshot (boards were updated within 2 s of the snapshot); figures are frozen to the snapshot timestamp and reproducible on later snapshots by rerunning the audit.
- **Constants:** `SNAPSHOT=2026-12-24T05:03:38Z`; `LAUNCH_FLOOR=2026-12-23T21:17:30Z`; `AGE=466.12 min`; freshness threshold `35 min`; end-of-wave dossier rule `dossier_mtime - directives_mtime >= 60 min AND directives lag > 60 min`; 24 campaigns; 480 slots; 480 claims; 462 reports; 0 missing directories; 5 fresh / 14 stale / 5 end-of-wave-only / 0 all-seed; 171/253/177 reports after ledger/directives/dossier; 5 orphan claims; 13 acknowledged no-report; 16 unacknowledged reports; 10/10 audit checks pass.
- **Files:** this report; the audit script, full census log, machine-readable compliance report and per-campaign table are retained in the campaign archive.
- **One-line public summary:** A live filesystem compliance audit of all 24 campaigns at 05:03:38Z finds only 5 chiefs keeping ledger, directives and dossier fresh against filed reports, 14 with stale core boards, 5 with end-of-wave-only dossier refreshes, 5 orphaned claimed lanes, and 16 reports unacknowledged in chief boards.
- **Opening exploited:** the launch campaign boards seeded at 21:17:30Z and the live worker field (claim and report files mapped through the wave manifest), rather than any mathematical seed. This governance audit is distinct from the C21-only lane-board/citation census performed earlier by the deputy audit.
- **Ledger item moved:** the counterexample-sweep campaign's delivery/ledger item receives a line-locked chief-governance compliance verdict and named remediation list; governance evidence feeds oversight of that campaign's items without touching chief-owned files.

---

## 1. Opening exploited -> result -> ledger change

**Opening.** The wave launched 24 campaigns with 20 worker slots each and four chief-owned board files per campaign. The mission asks whether chiefs actively controlled lanes by checking ledger/directives freshness against filed claims and reports, and by flagging orphaned lanes and end-of-wave-only dossiers. No machine-checkable compliance register existed for all 24 chiefs.

**Result (snapshot `2026-12-24T05:03:38Z`, 10/10 checks pass).**

1. **Board freshness vs filings.** Only 5 campaigns (`C04, C11, C18, C22, C24`) keep all three core boards within 35 min of their last filing. 14 campaigns have core-board lag >35 min, and 5 show the end-of-wave-only dossier pattern. In total 171 reports postdate their ledger, 253 postdate directives, and 177 postdate the dossier.
2. **End-of-wave-only dossiers (5).** These refreshed the dossier long after directives and then stopped before later reports:
   - **C03:** ledger/dossier `05:02:11Z`; directives `21:44:04Z` (439.2 min behind the last report); lane board `05:02:59Z`.
   - **C12:** ledger/dossier `23:15:58Z`; directives `21:35:12Z` (207.4 min behind; 20 reports after directives); the dossier text calls itself a final synthesis at 23:15 UTC though two reports landed later through `01:02:37Z`.
   - **C16:** ledger `01:16:30Z`, dossier `01:17:56Z`, directives `23:13:40Z` (346.4 min behind; 18 reports after directives; 12 reports after the ledger through `05:00:04Z`).
   - **C20:** ledger/dossier `05:00:08Z`; directives `22:55:46Z` (367.5 min behind; 19 reports after directives); lane board `04:58:57Z`.
   - **C23:** ledger `23:22:19Z`, dossier `01:10:47Z`; directives/lane board `22:58:55Z` (339.7 min behind; 18 reports after the ledger through `04:38:39Z`).
3. **Stale chief boards at cut (14).** Lag of ledger/directives/dossier behind the last report (minutes): C01 271/271/246; C02 349/348/358; C05 156/154/153; C06 329/328/326 (18 reports after ledger); C07 177/176/176 (15 after); C08 213/212/210 (20 after); C09 303/342/304 (10 after); C10 121/121/119; C13 279/267/279; C14 121/144/120; C15 147/145/146; C17 293/293/289 (20 after); C19 0/95/96 (ledger refreshed at cut but directives and dossier stale); C21 226/230/226 (14 after ledger).
4. **Orphaned claimed lanes (5).** Claim filed, no report, and absent from ledger/directives/dossier: one in **C21** and four in **C24**. All five appear in the lane board, but no chief board records their status; C21 lists its pending lane in a pool while C24's final dossier omits the four C24 lanes. Thirteen other claim-only lanes are named in chief boards (C01 one; C02 one; C18 one; C20 one; C23 two; C24 seven).
5. **Unacknowledged reports (16 reports across 8 campaigns).** A report exists but the slot identifier is absent from ledger/directives/dossier: C06 three, C07 three, C08 two, C09 three, C17 one, C20 one, C21 two, C22 one.
6. **Structure checks.** 24/24 boards present; 480/480 slots claimed; 462 reports; 0 missing directories; 24/24 ledgers, directives and dossiers touched at least once; 23/24 lane boards touched (C07's lane board remains at launch mtime `21:17:30Z`); 23/24 campaigns updated at least one board after the first claim; 22/24 after the first report.

**Ledger status change.** The counterexample-sweep campaign's delivery item gains this line-locked compliance register and remediation list. No mathematical item status is upgraded; all actual-Wilson rows remain `OPEN`.

## 2. Per-campaign compliance table (snapshot 05:03:38Z)

| Camp | Verdict | Claims/Report | Lag L/D/O (min) | Flags |
|---|---|---|---|---|
| C01 | STALE | 20/19 | 271/271/246 | 6 reports after ledger |
| C02 | STALE | 20/19 | 349/348/358 | 6 reports after ledger |
| C03 | END-WAVE DOSSIER | 20/20 | 1/439/1 | directives stale since launch |
| C04 | ACTIVE_FRESH | 20/20 | 2.5/1.6/1.9 | clean |
| C05 | STALE | 20/20 | 156/154/153 | 2 reports after ledger |
| C06 | STALE | 20/20 | 329/328/326 | 18 after ledger; 3 unacknowledged |
| C07 | STALE | 20/20 | 177/176/176 | lane board untouched; 3 unacknowledged |
| C08 | STALE | 20/20 | 213/212/210 | 20 after ledger; 2 unacknowledged |
| C09 | STALE | 20/20 | 303/342/304 | 10 after ledger; 3 unacknowledged |
| C10 | STALE | 20/20 | 121/121/119 | 6 reports after ledger |
| C11 | ACTIVE_FRESH | 20/20 | 5.8/6.5/2.1 | clean |
| C12 | END-WAVE DOSSIER | 20/20 | 107/207/107 | 20 reports after directives |
| C13 | STALE | 20/20 | 279/267/279 | 3 reports after ledger |
| C14 | STALE | 20/20 | 121/144/120 | 5 reports after ledger |
| C15 | STALE | 20/20 | 147/145/146 | 6 reports after ledger |
| C16 | END-WAVE DOSSIER | 20/20 | 224/346/222 | 12 reports after ledger |
| C17 | STALE | 20/20 | 293/293/289 | 20 after ledger; 1 unacknowledged |
| C18 | ACTIVE_FRESH | 20/19 | 0/0/0 | 1 claim-only lane acknowledged |
| C19 | STALE | 20/20 | 0/95/96 | directives/dossier stale |
| C20 | END-WAVE DOSSIER | 20/19 | 3/367/3 | 1 unacknowledged; 1 claim-only acknowledged |
| C21 | STALE | 20/19 | 226/230/226 | 14 after ledger; 1 orphan claim; 2 unacknowledged |
| C22 | ACTIVE_FRESH | 20/20 | 0/0/0 | 1 unacknowledged report; lane board stale |
| C23 | END-WAVE DOSSIER | 20/18 | 316/340/208 | 18 after ledger; 2 claim-only acknowledged |
| C24 | ACTIVE_FRESH | 20/9 | 12/22/13 | 4 orphan claims; 7 claim-only acknowledged |

## 3. Recommended chief actions

1. **C21 chief:** refresh ledger and dossier (last `01:17Z`, 14 reports since ledger through `05:03:38Z`); adjudicate the one claim-only lane and the two reports missing from chief boards.
2. **C24 chief:** record its four claim-only lanes as stalled or accepted in dossier/ledger; they remain lane-board-only entries.
3. **C06/C07/C08/C09/C17:** reconcile the 12 reports not named in ledger/directives/dossier and refresh boards lagging by 177-342 min.
4. **C03, C12, C16, C20, C23:** refresh directives (or mark them frozen at the final snapshot) so the dossier does not outrun directive control by 207-439 min.
5. **C01, C02, C05, C10, C13, C14, C15, C19, C21:** perform a final ledger/dossier pass against the last report; C02 and C06/C09/C13/C17 carry the largest lags (267-358 min on at least two core boards).
6. **All chiefs:** the claim-first rule held (480/480 claims present), but freshness failed at cut; add a pre-freeze board-refresh gate keyed to board mtime versus last report.

## 4. Checks and reproducibility

Run the archived audit script to regenerate the census log, machine-readable report and per-campaign table for the current live snapshot. The frozen run at `2026-12-24T05:03:38Z` logs ten passes: all 24 campaign boards present; claims at least reports; verdict partition 24; orphaned total matches sum; unacknowledged-report total matches sum; seed-only dossier list; end-of-wave dossier list; active-fresh max lag <=35 min; end-of-wave dossier/directive gap >=60 min; stale-cut max core lag >35 min.

Method notes: mtimes are UTC `os.stat().st_mtime`; launch floor is the earliest of the 96 campaign board mtimes (`2026-12-23T21:17:30Z`); board lag is `max(0, last_filing_mtime - board_mtime)` in minutes; a board is touched if its mtime exceeds launch floor by >60 s; acknowledgements are exact slot-identifier substring matches in ledger/directives/dossier. The wave was still live: C03, C18, C20 and C22 updated boards within 3 minutes of snapshot; rerunning after freeze moves only timestamp-dependent counts.

## 5. Credits

Read-only inputs: campaign ledgers, directives, dossiers and lane boards; the global live ledger; worker claim, report and status files mapped by the wave manifest; the deputy lane-board audit lineage (distinct C21-only scope). No external sources; no chief-owned files edited.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
