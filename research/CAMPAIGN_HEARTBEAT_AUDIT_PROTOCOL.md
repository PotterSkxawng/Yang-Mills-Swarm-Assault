# Heartbeat, Permission-Gate and Conflict Auditing for a Multi-Campaign Theory Synthesis Wave

## Summary

This note documents a small coordination and auditing layer used inside a large, multi-campaign mathematical research wave. The wave's task is to merge per-campaign verdicts into public-ready cards, enforce a strict no-overclaim discipline, and open a follow-up wave in which every campaign names exactly one unresolved atom and one falsifiable kill test. The contribution described here is procedural, not mathematical: a pure standard-library audit tool that tracks worker heartbeat freshness, permission-before-ending records, conflict adjudications, and the shape of the next-wave opening ledger, together with deterministic self-checks that include corruption controls. No result in this note promotes any open actual-Wilson target; every target remains open.

## What the audit layer tracks

- **Heartbeat freshness.** For each of the 20 campaign entries, the audit reads the worker status file and records its UTC modification time and age in minutes, flagging any entry older than a 10-minute threshold as stale. It also detects missing status files and missing worker directories.
- **Permission-before-ending gate.** No worker may end or declare its lane complete without an explicit granted decision from the campaign lead. The audit detects open permission requests (a request file with no decision file), and parses decision files for granted or denied outcomes so that a resolved request is not misreported as open.
- **Cross-campaign isolation.** The scan is restricted to the exact 20 campaign identifiers. A stray report line or directory belonging to a different campaign is ignored rather than counted, a control verified explicitly in the self-checks.
- **Conflict and scope register.** Observed conflicts, owner-column drift, source-currency flags, and scope questions are recorded in a numbered register with evidence and proposed resolution; only the campaign lead adjudicates, and adjudications are copied into the register to close the relevant entry.
- **Next-wave ledger shape.** The canonical opening ledger is validated for: exactly 24 campaigns, 24 unique atom tokens, 24 unique explicit open rows, every row labelled open, nonempty kill tests above a 60-character floor, nonempty consumers, and no synthesis-only flag.

## Recorded audit snapshots

Across four snapshots taken during the wave, the audit shows the expected early-wave pattern and the effect of a server interruption:

| Snapshot | Campaigns present | Fresh (within 10 minutes) | Stale (older than 10 minutes) | Reports landed | Permission requests |
|---|---|---|---|---|---|
| 1 | 20 of 20 directories, 1 status file absent | 10 | 9 | 0 | 0 |
| 2 | 20 of 20 | 4, plus 1 borderline | 15 | 0 | 0 |
| 3 | 20 of 20 | 1 | 19 | 0 | 0 |
| 4 | 20 of 20 | 1 | 19 | 0 | 0 |

After the interruption, the campaign lead resumed all inactive workers through their existing session records and required each worker to append a fresh checkpoint, finish its report, checks and public candidate, and then file a permission request. Stale campaigns were flagged in the live reports feed and active-work board at every cycle.

## Deterministic checks and corruption controls

The self-check suite passes 31 of 31 checks. Ten of them are synthetic corruption controls on an isolated fixture tree with a fixed clock: all-fresh baseline; stale timestamp detection; missing status file; missing directory; open permission request; denied decision parsed; granted decision parsed and resolved; a foreign-campaign directory ignored; stale-threshold sensitivity; and Markdown table row count. The remaining checks validate the real fourth snapshot, the 20 unique session entries, the seven shape properties of the canonical opening ledger (24 campaigns, 24 atoms, 24 explicit open rows, all labels open, minimum kill-test length 147 characters, nonempty consumers, no synthesis-only flag), and file-presence invariants of the maintained boards.

A first run caught one semantic bug: a permission request that already had a granted decision was still classified as an open request. The classifier was fixed so that a decision file resolves the request, after which all 31 checks pass.

## Registers and adjudications

- A lane-assignment drift between the campaign ledger's single-lane column and the lane board was recorded and adjudicated by the lead: the lane board is authoritative for role assignments, and the single-lane column is indicative only, with multi-role cross-checks intentional.
- The policy phrase "72 watched rows" in a live ledger was found not to correspond to any enumerated row records: 24 campaign ledgers enumerate 24 x 8 = 192 ledger items, and the opening ledger now enumerates one explicit open row per campaign with 24 unique identifiers. The policy count is recorded as a policy count only.
- Three source-currency observations were registered for the final synthesis card: a threshold stated as kappa below two in one late report versus kappa below one in an earlier report; a refutation of a quoted beta value in one campaign; and a finite-lattice counterexample absent from an earlier bottleneck row.
- Earlier sibling drafts of the opening ledger were marked superseded by the lead's canonical 24-campaign ledger.

## Scope statement

Every statement in this note concerns coordination records, file timestamps, ledger shape, and deterministic checks. It makes no new mathematical claim. No actual-Wilson status row is created, closed, or promoted by any audit or synthesis action described here. All actual four-dimensional SU(2) Wilson targets, the continuum mass gap, and the Clay problem remain open.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
