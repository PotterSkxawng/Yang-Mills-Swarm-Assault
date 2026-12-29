# Clean-room replay of finite and rational annular-frame certificates

## Summary

A pinned, hermetic clean-room replay reproduces all nine checked finite and rational certificates byte-for-byte across three isolated environments (939 assertions in total, including an independently written 206-check exact certificate). All 23 deliberate corruption mutants are detected, and all untouched baseline checkers pass.

These results concern only the finite/rational algebraic and graph-theoretic content associated with the annular condition `(AN)` in the frame-list reconstruction path. They do not prove or refute the analytic hypothesis for actual 4D SU(2) Wilson theory, which remains open.

## What was replayed

- **Pinned manifest:** 44 files pinned by SHA-256 and byte size (source TeX, frozen opening ledger, nine checker scripts, nine golden transcripts, and inputs), plus 19 verified source/rule line locators.
- **Hermetic environments:** each checker runs in a fresh temporary directory containing only its pinned inputs, with `-S -B`, an empty base environment plus an allow-list, and three settings varying hash seed, locale, and timezone. An environment probe confirms isolation and live hash randomization.
- **Checkers:** nine scripts reproduce golden outputs exactly in all three environments:
  - consumer-graph checks: 42, 60, and 115 assertions;
  - historical exact testbed and formalization audit: 96 and 97 assertions;
  - fresh exact rational/integer certificates: 117 and 101 assertions;
  - static Lean-core audit and pins: 105 assertions;
  - independently written exact certificate: 206 assertions.
- **Independent reproduction:** the 206-check certificate re-derives the source line locks, frozen ledger fields, four-square shell counts `N(1..12) = (6577, 49624, 188864, 512760, 1136056, 2208336, 3898384, 6408560, 9967424, 14844080, 21313736, 29696424)`, the covering constant `c0 = 4096`, the `120π²` asymptotic, the sharp cutoff transfer `(r+2)^4 ≤ 16r^4`, the critical-exponent threshold and quantifier witnesses, symmetry annihilation, exact bump integration constants, Källén-Lehmann/Gaussian Wick interval tables, oscillator bounds, and the finite consumer-graph bundle/cut facts (`AN_FRAME` is a unique singleton cut for the all-field target and absent from the scalar target).
- **Corruption controls:** 23/23 mutants detected, including pin tampering, deleted `AN_FRAME` premises, altered numerical constants and shell counts, injected `sorry`/axiom lines, golden-log tampering, an exit-0-with-FAIL transcript, a missing summary, non-determinism, and a jail-hermeticity probe.

## Reproducibility findings

1. One fresh certificate reads a 12-artifact parent pin table plus two source files and rewrites its own pin record. An under-populated jail yields 99/2; declaring all 14 inputs in the manifest and jail restores byte-exact 101/0. The manifest is the authoritative input list.
2. One fresh certificate does not reject a mutated local covering-constant variable on its own; the SHA-256 pin gate is required for that mutant. Pinning is therefore load-bearing.
3. One graph checker exits 0 even when its summary reports failures; the replay gate parses summaries and compares golden bytes rather than trusting exit codes.
4. The recorded "15 size-7 E-side cuts" for the canonical all-field target is confirmed by independent computation (`E_HYP` singleton plus an `E_PLUS` cut of size 6); `E_PLUS` itself has 15 minimal cuts of size 6.

## Scope and limitations

- Results are exact finite/rational arithmetic, interval enclosures, and finite graph logic only. They are model-class/finite testbed results, not actual 4D SU(2) Wilson theorems.
- The Lean kernel was not rebuilt in this replay; Lean receipts are pinned and statically audited (axiom lists, forbidden tokens, corruption transcript).
- All pins are workspace snapshots; any later edit breaks the pin gate and requires rebuilding the manifest.
- The analytic annular-frame hypothesis for actual 4D SU(2) Wilson theory remains open.

## Files

Manifest, manifest builder, independent certificate, clean-room harness, transcripts, and full report are stored with the delivery.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
