# Clean-room reproducibility core for the frame-list annular leaf

## Summary

This report documents a pinned, deterministic clean-room replay of four inherited
finite-graph certificates that place the `AN_FRAME` leaf in the shortest actual-Wilson
consumer proof chain, an independent re-implementation that certifies the leaf's exact
dependency structure, and a 20-control mutation suite. Three historic checkers reproduce
their committed logs byte-for-byte in hermetic jails under varied hash seeds, locales and
time zones. A fourth checker reads live workspace files and shows a format-only drift:
its committed log reports 70 passes and 0 failures, while clean-room replay of the current
snapshot reports 68 passes and 2 failures at two live-ledger row-count checks. The drift
is localized to 24 ledger status cells that changed from `| OPEN |` to `| **OPEN** |`
while remaining semantically open; a format-only patch of those 24 cells restores the
committed 70/0 output byte-for-byte. All 20 corruption controls are detected. The
`AN_FRAME` hypothesis itself remains an open actual-Wilson input; no analytic theorem is
claimed or refuted, and no finite or conditional result is promoted to a 4D SU(2) Wilson
theorem.

## Pinned manifest and clean-room replay

The manifest pins 27 files by SHA-256 (four checker scripts, four committed logs, twelve
explicit data inputs, six dependency-locator sources) plus an aggregate pin over 520
historical report files totalling 11,591,781 bytes, and it verifies 32 source locators
line-by-line. Each replay reconstructs a fresh temporary directory containing only the
pinned files at their original relative paths and executes the checker with Python 3.9.6
using `-S -B`, an environment built from an empty dictionary, and `PYTHONHASHSEED` set to
`0`, `123456789` and `random`. An environment probe confirms that site-packages are
disabled, bytecode writing is off, and string hash randomization changes between seeds.

| Seed checker | Nodes / rules certified | Result | Golden comparison | Determinism |
|---|---|---|---:|---|
| Coarse repaired consumer graph | 23 open leaves, 1 constructible node, 18 rules | 42 pass / 0 fail | stdout byte-exact | identical across 3 environments |
| Canonical shortest-chain graph | 41 nodes, 16 rules, 29 open leaves, 2 base nodes | 60 pass / 0 fail | written log byte-exact | identical across 3 environments |
| Chief proof-chain certificate | fine, canonical and legacy graphs + exact constants | 115 pass / 0 fail | written log byte-exact | identical across 3 environments |
| Atom-direct opening ledger | 8 primary campaigns + finite closure algebra | committed 70/0; live replay 68/2 | mismatch detected and localized | identical across 3 environments |

Static import and input/output audits show that the first three scripts import only a
small standard-library subset and perform zero file reads; the fourth reads live
workspace data and performs no writes. One reproducibility finding: the chief
proof-chain script returns exit code 0 even when its summary reports failures, so gating
must parse the summary and `FAIL` lines rather than trust the exit status.

## Exact dependency certificate for AN_FRAME

An independent implementation (37 checks, all passing, deterministic) re-derives minimal
proof bundles and minimal blocking cuts from scratch using the rule tables in the coarse,
canonical and fine (with four-root refinement) presentations. It establishes:

- `AN_FRAME` is an open leaf with in-degree zero. Its only direct dependent is
  `E1_FRAME`; transitive descendants are `{E1_FRAME, WIGHTMAN_ALL,
  EXIST_AXIOMATIC_SU2, CLAY_SU2, CLAY_ALL_G}` in the coarse and fine presentations and
  `{E1_FRAME, WIGHTMAN_ALL}` in the canonical 41-node graph.
- `AN_FRAME` is not an ancestor of `OS_BASE`, `STRESS`, `OPE_WORD`, `E1_SCALAR`,
  `WIGHTMAN_SCALAR`, `GAP_TARGET`, `GAP_H2`, `GAP_SEED`, `BRIDGE_H2`, `WALL_II_GAP`,
  `E_PLUS`, `E_HYP` or `BAL_FULL`. The shortest OS-plus-mass-gap chain (6 leaves) and
  the scalar Wightman chain (7 leaves) do not depend on it.
- Coarse graph: the unique 8-leaf existence bundle `B_ex` (7 leaves under the
  printed-accepted Balaban convention) contains `AN_FRAME`; the unique minimal cut
  containing it is `{AN_FRAME}`; the 8 singleton cuts include it and `CLAY_ALL_G` has 9
  cuts.
- Canonical graph: `E1_FRAME` has 7 bundles of sizes `[10,10,10,10,10,12,14]` and
  `WIGHTMAN_ALL` has 7 bundles of sizes `[11,11,11,11,11,13,15]`; every bundle contains
  `AN_FRAME`. `WIGHTMAN_ALL` has 25 minimal cuts: 10 singletons (five reading leaves,
  `I2`, `SD_FRAME`, `WARD_FRAME`, `AN_FRAME`, `SHARP_TIME`) and 15 size-7 cuts from the
  alternate mass-gap routes. The unique minimal cut containing `AN_FRAME` is
  `{AN_FRAME}`. `WIGHTMAN_SCALAR` has 7 bundles of sizes `[7,7,7,7,7,9,11]` and 21 cuts,
  none containing `AN_FRAME`.
- Fine graph with the four-root refinement: `EXIST` and `CLAY_SU2` have two bundles of
  sizes `[7,10]`, both containing `AN_FRAME`; `CLAY_SU2` has 10 minimal cuts (6
  singletons and 4 pairs pairing `I2_STRESS` with a refinement root); `CLAY_ALL_G` has
  bundles `[8,11]` and 11 cuts.
- Closing every open leaf except `AN_FRAME` leaves all descendants underivable in every
  presentation; removing `AN_FRAME` from `B_ex` blocks `CLAY_SU2`; no single substitute
  leaf outside the bundle compensates (15 coarse and 18 canonical candidates tested).
  No numerical constant is attached to `AN_FRAME` in the accepted corpus.

## Inherited reproducibility erratum and localization

The opening-ledger checker is non-hermetic: it reads twelve live workspace files and
globs 520 historical reports. Its committed log ends `SUMMARY PASS=70 FAIL=0`; replaying
the pinned script against the pinned current snapshot ends `SUMMARY PASS=68 FAIL=2`,
failing exactly the two checks that test literal `| OPEN |` status cells on 24 rows of
the refreshed live ledger. Diagnostics on the pinned ledger: 24 G-rows, 24 rows
containing `OPEN`, 0 rows containing literal `| OPEN |`, 24 rows containing
`| **OPEN** |`. Replacing only those 24 cells with `| OPEN |` inside a jail copy
reproduces the committed log byte-for-byte at 70/0 with exit code 0. The delta is
therefore a status-cell formatting refresh after the log snapshot, not a mathematical or
logical regression. Recommended handling: snapshot-pin the checker or accept both status
spellings in the two affected checks.

## Corruption controls

Twenty deterministic mutations were applied to disposable jail copies; all 20 were
detected:

- A no-op byte append to a checker script is caught by the SHA-256 pin although the
  checker still reports 42/0; a flipped manifest hash is caught by the pin gate.
- Leaf deletion (making `AN_FRAME` non-open), edge deletion from the `E1_FRAME` rule,
  constant tampering (`1708/25` changed), and inequality flips in the dyadic erratum
  check each make the coarse, canonical or chief certificate fail or crash.
- Removing `AN_FRAME` from the canonical singleton-cut family or from the bundle makes
  the corresponding graph checks fail.
- Tampering with a ledger campaign atom, the opening-ledger bundle, a report bundle
  anchor, or deleting a live-ledger row produces new named failures in the fourth
  checker; single-token edits to each committed golden log are caught by exact output
  comparison.
- Untouched negative controls pass: 42/0, 60/0, 115/0, independent certificate 37/0,
  and the format-localized fourth checker 70/0.

## Scope and consumer implications

All facts here are deterministic reruns of finite monotone-graph logic under explicitly
named rule tables plus mutation controls. They do not evaluate the analytic content of
the frame-list annular condition. In the consumer graph, any route through the
frame-inclusive Wightman reconstruction step must discharge `AN_FRAME` together with its
co-inputs (`SD_FRAME`, `WARD_FRAME`, the scalar reconstruction chain and, for all-field
Wightman fields, `SHARP_TIME`); there is no graph bypass and no attached numerical
constant. The scalar Wightman route and the OS-plus-mass-gap route do not require this
leaf. All actual-Wilson leaves, including `AN_FRAME`, remain open.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
