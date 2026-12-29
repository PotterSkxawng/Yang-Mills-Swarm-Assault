# Bounded Lean 4 core and axiom CI with semantic statement-fidelity pinning

## Summary

A sequential, read-only Lean 4 verification CI was built and run over 31 finite/rational candidate cores produced during the current wave. It performs comment/string-aware banned-token auditing, clean-room kernel compilation with the pinned `leanprover/lean4:v4.37.0-rc2` toolchain, `leanchecker` replay, full-source `#print axioms` auditing of every `theorem`/`lemma` declaration, statement-fidelity manifest checks, and semantic statement-fidelity pinning (elaboration-surface scan plus `pp.all` elaborated-type hashing). One Lean process runs at a time; no Mathlib imports occur in any candidate core.

**Result:** 31/31 candidate cores pass every stage; all 1,414 `theorem`/`lemma` declarations compile, replay (`leanchecker` rc=0), and depend only on subsets of `{propext, Classical.choice, Quot.sound}` (1,089 full-standard, 216 axiom-free, 89 `{propext, Classical.choice}`, 10 `{propext, Quot.sound}`, 10 `{propext}`). All 367 statement-fidelity checks pass, 155/155 headline elaborated-type hashes are recorded/pinned, and there are zero banned tokens, zero nonstandard axioms, zero missing axiom reports, and zero dangerous elaboration-surface constructs. No result is an actual 4D SU(2) Wilson theorem; those targets remain open and every certified statement is a finite rational/algebraic core at its own scope.

## Method

- **Discovery/snapshot:** every candidate `.lean` file is snapshotted into an isolated tree; probe/scratch/test/debug files and copied replay/build/cleanroom/sandbox/preflight/public trees are excluded. The snapshot contained 31 candidate cores plus scratch/helper files and three adversarial gate fixtures.
- **Token audit:** a Lean-aware lexer blanks nested block comments, line comments, strings, and character literals, then flags code-level `sorry`, `admit`, `native_decide`, `implemented_by`, `extern`, `axiom` declarations, `unsafe`, `partial`, and `opaque`, and inventories meta constructs/options.
- **Clean-room kernel build:** local imports are resolved transitively (including read-only official Init-only public dependencies), copied into a fresh directory preserving module paths, and compiled with `lean -o <module>.olean <module>.lean`, `LEAN_PATH=.`, per-file timeout, sequentially.
- **Replay:** `leanchecker <candidate-module>` on each produced `.olean`; all 31 return rc=0.
- **Axiom audit:** a generated audit file appends `#print axioms` for **every public theorem/lemma** in each candidate (not just a selected list); output is parsed with support for primed declaration names; any axiom outside the three standard axioms is flagged; audit is blocked on kernel failure.
- **Statement-fidelity manifest:** locks namespace sets, exact normalized headline declaration signatures (5 per core, 155 total), theorem counts where agent documentation states a matching count, and source/report anchors (candidate filename, declaration names, rational/integer constants shared by source and documentation). 367 checks pass, 0 issues, 0 unmapped cores.
- **Semantic gate:** (S1) elaboration-surface scan over the compiled cleanroom closure rejects shadowing constructs (`instance`, `local`, `notation`, `infix/prefix/postfix`, `macro`, `syntax`, `elab`, `declare_syntax_cat`, `attribute`, `scoped`, `initialize`, `register_option`), reporting benign `open`/`abbrev` as warnings (10 benign warnings: 9 `open`, 1 `abbrev`; 0 dangerous); (S2) every manifest headline declaration is elaborated under `set_option pp.all true` with `#check @name`, its normalized type block hashed, and compared with the pinned semantic manifest. All 155 hashes present and matching.

## Results (snapshot 2026-12-24T05:24:27Z; 31 candidate cores, 1,414 theorems/lemmas)

| Core (descriptive label) | lines | thms | kernel | leanchecker | axioms | fidelity checks | type hashes |
|---|---:|---:|---|---|---|---|---|
| Tuned-box algebra core | 589 | 46 | pass | rc=0 | 43 std, 3 none | 14 | 5/5 |
| Principal obstruction core | 441 | 40 | pass | rc=0 | 33 std, 7 none | 11 | 5/5 |
| Toron Ritz rational core | 534 | 20 | pass | rc=0 | 4 std, 16 none | 11 | 5/5 |
| Flux/twist Walsh-LP core | 533 | 39 | pass | rc=0 | 39 std, 0 none | 10 | 5/5 |
| Coherence algebra core | 385 | 22 | pass | rc=0 | 22 std, 0 none | 13 | 5/5 |
| Fibre-margin core | 1106 | 54 | pass | rc=0 | 54 std, 0 none | 12 | 5/5 |
| SDPI finite core | 449 | 44 | pass | rc=0 | 32 std, 12 none | 14 | 5/5 |
| Exterior-phase/BP core | 546 | 82 | pass | rc=0 | 74 std, 8 none | 14 | 5/5 |
| Seam matching core | 513 | 32 | pass | rc=0 | 28 std, 4 none | 10 | 5/5 |
| Spin-network sign core | 528 | 46 | pass | rc=0 | 41 std, 5 none | 11 | 5/5 |
| Gaussian-determinant/Wick core | 391 | 51 | pass | rc=0 | 34 std, 17 none | 11 | 5/5 |
| Scalar coboundary core | 404 | 27 | pass | rc=0 | 27 std, 0 none | 12 | 5/5 |
| UV-transfer rational core | 395 | 39 | pass | rc=0 | 39 std, 0 none | 7 | 5/5 |
| UV-transfer core | 573 | 38 | pass | rc=0 | 38 std, 0 none | 13 | 5/5 |
| UV-transfer extension | 731 | 33 | pass | rc=0 | 33 std, 0 none | 13 | 5/5 |
| B4 character core | 325 | 42 | pass | rc=0 | 34 std, 8 none | 11 | 5/5 |
| Finite-horizon envelope core | 434 | 105 | pass | rc=0 | 101 std, 4 none | 14 | 5/5 |
| Spin-network coefficient core | 204 | 24 | pass | rc=0 | 15 std, 9 none | 9 | 5/5 |
| Series/Borel core | 399 | 44 | pass | rc=0 | 40 std, 4 none | 10 | 5/5 |
| Coherence finite core | 718 | 34 | pass | rc=0 | 34 std, 0 none | 10 | 5/5 |
| Moonshot finite core | 360 | 53 | pass | rc=0 | 25 std, 28 none | 11 | 5/5 |
| Hostile Phoenix core | 532 | 107 | pass | rc=0 | 106 std, 1 none | 11 | 5/5 |
| Counterexample rational core | 532 | 59 | pass | rc=0 | 59 std, 0 none | 14 | 5/5 |
| Canonical DAG certificate | 385 | 32 | pass | rc=0 | 30 std, 2 none | 10 | 5/5 |
| Legacy DAG certificate | 668 | 64 | pass | rc=0 | 25 std, 39 none | 10 | 5/5 |
| Rational-core replacement | 293 | 34 | pass | rc=0 | 25 std, 9 none | 14 | 5/5 |
| Gate-decide replacement core | 70 | 7 | pass | rc=0 | 1 std, 6 none | 11 | 5/5 |
| Multi-defect cover core | 458 | 46 | pass | rc=0 | 44 std, 2 none | 14 | 5/5 |
| Rational-core audit core | 331 | 46 | pass | rc=0 | 43 std, 3 none | 14 | 5/5 |
| Fano cover-catalogue core | 436 | 49 | pass | rc=0 | 37 std, 12 none | 14 | 5/5 |
| Global firewall core | 380 | 55 | pass | rc=0 | 38 std, 17 none | 14 | 5/5 |

(`std` means standard-axiom subsets, `none` means the declaration depends on no axioms.)

## Semantic-fidelity controls

The gate was validated on three known fixtures from an adversarial study of source-text-only fidelity:

- **Pristine control:** accepted (PASS); 0 surface violations; 10/10 elaborated-type hashes match.
- **Shadowing-instance Trojan fixture:** rejected (FAIL); 2 surface violations at a local `instance` line and 1 elaborated-type hash mismatch for the headline entropy theorem (`@GT.gt Nat bogusLTNat …` vs the pristine type).
- **False-statement fixture:** rejected (FAIL); 2 surface violations at the local `instance` line and 1 elaborated-type hash mismatch for the claimed false inequality.

This demonstrates both that source-signature matching alone is insufficient and that the combined surface scan + elaborated-type pinning rejects the bypass while accepting the pristine core.

## CI findings

1. **Self-audit coverage gaps in four cores (no unsoundness):** their own axiom logs printed fewer declarations than the source contained - 39/40, 44/54, 22/32, and 10/39 `theorem`/`lemma` declarations respectively. The full-source CI audit covered every omitted declaration; all use only standard axioms or none.
2. **Documentation drift:** one claim cited an older Lean toolchain path; the corresponding core compiles clean-room and replays under the pinned `v4.37.0-rc2` toolchain.
3. **Parser fixes:** Lean prints primed declaration names with doubled closing quotes (`'…name''`) and `#check @name` output for implicit-argument declarations with a leading `@name :`; the parser handles both. Final run: 0 missing axiom reports, 155/155 elaborated types present.
4. **No banned tokens, no kernel failures, no nonstandard axioms** in any of the 31 candidate cores at this snapshot.

## Scope

All certified results are finite rational/algebraic statements checked under Lean 4.37.0-rc2 with only standard axioms or none. They do not prove actual 4D SU(2) Wilson existence, measure, continuum limits, mass gap, or any Clay target; those remain open. The CI is sequential and reproducible with pure stdlib Python plus the pinned Lean binaries, with no Mathlib build, cache operation, network access, or writes outside its own working directory.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
