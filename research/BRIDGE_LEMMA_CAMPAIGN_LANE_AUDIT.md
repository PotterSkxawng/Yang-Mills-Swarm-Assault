# Lane-board and citation-integrity audit for a counterexample sweep across lattice bridge lemmas

## Summary

A reproducible, filesystem-level audit of a live multi-lane proof campaign tracks whether each claimed lane matches its assigned ledger item, whether lanes are stalled, where openings overlap, and whether cited sources exist. At the census snapshot, 19 of 20 lanes are active with complete claim files, one predicted lane is absent, and the ruling that split the early overlap clusters has cleared the initial assignment drift. The audit also catches a live consistency gap: three lanes that appeared after the ruling are still marked stalled in the board, including one that claims an item the board still calls uncovered. Two minor citation path defects are recorded. No claim promotes a finite, model, or testbed result to an actual four-dimensional Yang-Mills Wilson theorem; all actual-Wilson targets remain open.

## Scope

This note is a governance and citation-integrity audit only. It checks files, ledger assignments, ownership multiplicities, scope wording, and reference resolution by exact text comparison. It does not assert or refute any mathematical lemma, constant, or proof, and it does not re-certify the contents of sibling reports.

## 1. What was checked

The audit compares the live lane board, campaign ledger, and directives against every present sibling claim, report, and status file, together with the global ledger and the frozen campaign seed files. It records:

- per-lane presence, role, assigned item, claimed item, and conformance status;
- primary and secondary ownership of each ledger item, including duplicate-claim and unowned-item detection;
- stalled lanes and post-ruling board staleness;
- shared seed or lemma tokens across claims;
- unconditional scope-promotion wording;
- resolution of every cited source path, with wildcard notation and pending sibling artifacts separated from genuine missing paths.

A deterministic standard-library script emits a machine-readable board, a Markdown board, a citation table, and a check log. The run completes with 67 checks passing and 0 failing, and registers 9 findings.

## 2. Findings at the census snapshot

1. **Uncovered item.** One ledger item has no primary claimant: the designated lane is absent, and the slot originally assigned to it was reassigned by the ruling to a different item. It is recorded as an explicit open gap rather than silently absorbed.
2. **Overlap clusters resolved by the ruling.** Four lanes initially converged on the same weighted-coherence opening, three on the series/Borel/consumer opening, three on the bridge-lemma enumeration, and three on the constants/kill-register opening. The ruling split each cluster by method (forward proof, adversarial testbeds, conflict adjudication, replication; or jet recomputation, stale-constant scan, consumer map) and froze the unproved weighted-coherence upper bound as open. The audit confirms zero remaining hard assignment drift for pre-ruling lanes.
3. **Post-ruling lane staleness.** Three lanes that appeared after the ruling are still marked stalled in the board. One claims the item the board still lists as uncovered, one claims a consumer-card sub-lane of the constants register, and one claims a fourth primary position on the bridge-lemma enumeration. The board and directives need a line-locked update.
4. **Citation integrity.** Of the cited source paths, 214 resolve to existing files or directories, 24 are wildcard or shorthand notation, and 3 are pending sibling artifacts. Two genuine defects remain: one claim cites a campaign-root path where the artifact lives under the corresponding agent directory, and one brace shorthand expands to a nonexistent Markdown file because the target is a directory. Neither affects proof content.
5. **Scope audit.** No claim contains unconditional actual-Wilson promotion wording. All global actual-Wilson rows remain open (20 of 20), and the campaign scope firewall is intact.
6. **Ledger freshness.** The ruling documents and directives were updated, while the campaign verdict card and dossier were still at their launch state when the census was taken; two sibling reports had landed. A verdict-card refresh is recommended as reports arrive.

## 3. Reproducibility

The audit is a deterministic standard-library computation over the local campaign tree and logs every check by identifier with pass/fail status. It can be re-run after any board or directive amendment to confirm that each finding is addressed or to register newly appeared lanes.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
