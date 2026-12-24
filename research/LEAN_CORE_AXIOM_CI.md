# Bounded Lean 4 core and axiom CI for candidate finite cores

## Summary

A sequential, read-only Lean 4 verification CI was built and run over 19 candidate finite/rational cores produced during the current campaign wave. It performs comment- and string-aware banned-token auditing, clean-room kernel compilation with the pinned `leanprover/lean4:v4.37.0-rc2` toolchain, `leanchecker` replay, `#print axioms` audits for every theorem, and exact statement-fidelity checks against seed claims and constants. One Lean process runs at a time; Mathlib-dependent files are deferred because no Mathlib oleans are present. No result here is a 4D SU(2) Wilson theorem; those targets remain open. All certified statements are finite rational/algebraic cores.

## Method

- **Discovery/classification:** Lean files with theorem/lemma declarations are candidate cores unless named as probes/scratch/tests or copied replay/vendored trees; comment/string stripping uses a Lean-aware lexer (nested block comments, line comments, strings, chars).
- **Token audit:** flags code-level `sorry`, `admit`, `native_decide`, `implemented_by`, `extern`, `axiom` declarations, `unsafe`, `partial`, `opaque`, with line numbers. All 19 candidate cores had zero banned tokens.
- **Clean-room kernel build:** local imports are resolved transitively, sources are copied to a fresh directory preserving module paths, and each dependency then the candidate are compiled with the pinned Lean binary (`-o <module>.olean`, `LEAN_PATH=.`). No `lake build`, cache fetch, or writes to source trees.
- **Kernel replay:** `leanchecker` is run on each successfully built candidate `.olean`.
- **Axiom audit:** a generated file appends `#print axioms` for every theorem/lemma; output is parsed and any axiom outside `{propext, Classical.choice, Quot.sound}` is flagged. Axiom auditing is blocked when the kernel build fails, so error-recovery artifacts are not reported as mathematical axioms.
- **Statement fidelity:** exact normalized declaration signatures, namespace checks, declared theorem counts, and seed-source substring anchors for headline constants and scope boundaries. Cores without a fidelity map are explicitly marked unmapped rather than passed.

## Results (snapshot 2026-12-23T20:42:39Z)

| Candidate core | lines | theorems | token audit | kernel | leanchecker | axiom audit | fidelity map |
|---|---:|---:|---|---|---|---|---|
| TunedBoxCore | 418 | 36 | pass | pass | rc=0 | pass | unmapped |
| PrincipalCore | 415 | 42 | pass | pass | rc=0 | pass | pass |
| Core (23-theorem) | 249 | 23 | pass | pass | rc=0 | pass | unmapped |
| Core (35-theorem) | 470 | 35 | pass | fail (15 errors) | - | blocked | unmapped |
| SigPack | 234 | 20 | pass | fail (13 errors) | - | blocked | unmapped |
| FibreCore | 591 | 29 | pass | fail (5 errors) | - | blocked | unmapped |
| SDPIFinite | 605 | 32 | pass | fail (1 error) | - | blocked | unmapped |
| H2Core | 475 | 41 | pass | pass | rc=0 | pass | unmapped |
| C09Core | 148 | 8 | pass | pass | rc=0 | pass | pass |
| C10Core | 389 | 50 | pass | pass | rc=0 | pass | unmapped |
| FormalCore | 571 | 44 | pass | deferred (Mathlib offline) | - | blocked | unmapped |
| C13Core | 564 | 38 | pass | fail (9 errors) | - | blocked | unmapped |
| Core (18-theorem) | 284 | 18 | pass | fail (12 errors) | - | blocked | unmapped |
| Core (32-theorem) | 160 | 32 | pass | pass | rc=0 | pass | unmapped |
| Proto | 73 | 6 | pass | fail (3 errors) | - | blocked | unmapped |
| C16Core | 205 | 36 | pass | fail (2 errors) | - | blocked | unmapped |
| Core (12-theorem) | 366 | 12 | pass | fail (5 errors) | - | blocked | unmapped |
| CoherenceCore | 522 | 32 | pass | pass | rc=0 | pass | unmapped |
| MoonshotCore | 292 | 41 | pass | pass | rc=0 | pass | pass |

Summary: 19 candidate cores; 3 fully certified (kernel + replay + axioms + fidelity); 6 kernel/axiom-clean with statement fidelity pending; 1 offline Mathlib boundary; 9 kernel compile failures. Passing cores use only standard Lean axioms or none.

## Certified statement-fidelity cores

- **PrincipalCore (42 theorems).** 15 mapped headline declarations and 7 seed anchors match: all-L block-spin power-trace equivariance/composition, tightness atom count, two-atom uniqueness, PTE(4,3) finite-sampling collision with moment-4 difference `720/28561`, floor criterion `T_{LN}=L T_N` iff `L*((N*p) mod q) < q`, cumulative defect along rays, all-K compatibility, floor witness `L=3, N=2, s=7/10` giving `T_6=4 != 3*T_2=3`, pinning margin `(32/63)^8/64 < 1/8192`, Smith identity `(1708/25)(2/137)=3416/3425 < 1`, `1/8192 < 2/137`, and finite rational partial-sum bound proving `log 2 > 1/8192`. Real exponentials, Blaschke/Montel, transfer operators, and Wilson actions are outside the formalized core.
- **C09Core (8 theorems).** 10 mapped declarations and 9 seed anchors match: exact degree-2 matching counts (`match2 k k = fact k`, off-diagonal zero), cross-multiplied `L(k,k)=2^k/(k+1)`, unweighted multi-sheet count `N_k=12(k!)^12((k-1)!)^6`, successor ratio `(k+1)^12 k^6`, factor bound, `N_4=20446719959719867318272`, and `N_k > 3*5^(6k-1)` for all `k>=4`. The file uses its own factorial recursion `fact`; Bessel enclosures, the degree-2 tail bound, 78-cube graph/Sturm data, seam anomaly `L(2,2,2)=8/3`, and the analytic superexponential limit remain outside the Lean core (checked by a separate exact Python certificate).
- **MoonshotCore (41 theorems).** 25 mapped declarations and 10 seed anchors match: Thue-Morse/Prouhet power-sum values `-1,4,-48,1536,-122880,23592960` and instances `m=1..6`, positive integer-scaled rational transfer pair (`LA^2=120670225`, `LB^2=352876225`, spectra `{0,3,5,6}` vs `{1,2,4,7}`, traces `14/70`, third traces `368` vs `416`, rational gap comparison `6/5 < 7/4`), single-plaquette loop moments `W_1..W_5` matching Haar and `W_6` differing by `+1/2`, and degree-4 cleared RG mismatch `-5184/124416 = -1/24`. The general-m generating-function theorem and analytic RG/Bessel inferences are prose, not Lean.

## Kernel failures (exact line witnesses)

- 15 errors: rewrite mismatch at line 107, recursion depth at 154, later application-type and projection errors.
- 13 errors: unsolved goals at 62, 118, 126, 135, 183; rewrite failures at 96, 120, 194.
- 5 errors: `grind` failures at lines 276, 306, 519, 534, 551.
- 1 error: unsolved goals at line 49; its three public dependencies compile cleanly (`rc=0`).
- 9 errors: unfold `hfail` at 307, rewrite at 318, `grind` at 356, unknown tactic at 401, unsolved goals at 435.
- 12 errors: constructor on non-inductive at 47/53, `omega` at 77/138, rewrite at 158, `decide` at 277.
- 3 errors: `decide` failed at lines 18-20.
- 2 errors: free variables at line 37, `decide` failed at 202.
- 5 errors: parse error `unexpected token '/--'` at line 160, `decide` proved negation at 267-270.

## Scope

All certified results are finite rational/algebraic statements under Lean 4.37.0-rc2 with only standard axioms or none. They do not prove actual 4D SU(2) Wilson existence, mass gap, continuum limits, or any Clay target; those remain open. Mathlib-dependent candidates were not kernel-checked because Mathlib oleans are absent in this offline workspace.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
