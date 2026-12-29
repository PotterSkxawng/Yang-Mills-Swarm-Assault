# Reproducible Certificate and Errata Verdict: Finite Replay Theorem, Sharpness Witnesses, and Live Statement-Fidelity Audit

**One-line summary:** A finite theorem delimits when hash-pinned deterministic certificate replay is invariant across clean rooms, sharpness witnesses show where it fails (unpinned derived artifacts, byte drift between equivalent certificates, deleted snapshot bundles), and an independent audit of the public archive at commit `9763f3a8` finds clean numerical replay on a 6-core subset but several live statement-fidelity defects.

## 1. Reproducible Verdict Theorem (finite exact class)

Let a finite certified core be `K = (C, S, h, V, P)`: a finite claim `C`; a finite closure `S` of byte strings; a SHA-256 pin map `h`; a total deterministic checker `V` with acceptance bit and transcript; and a fixed runtime pin `P` (interpreter semantics, minimal environment, no network or ambient input). A clean-room replay stages `S` into a fresh directory, verifies every `h(s)`, and evaluates `V` under `P` with only that directory visible.

**Theorem.** If two clean-room replays of `K` both pass the hash check, then they produce the same acceptance bit and the same transcript up to declared timing-token normalization.

**Proof chain.** (1) `h` is verified on every staged input; (2) by induction over the finite closure list, both staged trees are byte-identical; (3) `P` is fixed and clean-room root rewrites are a uniform deterministic bijection; (4) `V` is total and deterministic, so machine-step induction on its finite evaluation yields identical outputs; (5) therefore acceptance and normalized transcript coincide; (6) finiteness of `S` makes the statement uniform over all machines and wall-clock times. The theorem concerns finite exact cores only and transfers no analytic claim about continuum Yang-Mills theory.

**Sharpness.**
- *Closure pinning is necessary:* a checker that consumes a derived certificate not persisted in its source closure cannot run standalone until the generating step is included.
- *Byte identity is stronger than semantic reproducibility:* regenerating the replication certificate in fresh clean rooms gave SHA-256 `3d1428115a0f313cc1016496a792f47433a09cd52c93fddaab1b5c1922536de9` (2,015,984 bytes, identical across two runs) whereas the shipped reference is `81f0931e89373ee214fa996738dfef33896e26c5c93ee8b66a6f31e69107b483`; the independent verifier reports 34 exact claims and `ALL CERTIFICATE CHECKS PASS (fails=0)` on the regenerated certificate. The right invariant is verdict plus normalized transcript, not raw artifact bytes.
- *A manifest without bytes is not a snapshot:* at the audit time the 137-file snapshot directory of the clean-room bundle was absent from disk, although its manifest and SHA-256 list remained mutually consistent (137/137 entries) and original source slots still verified 136/137 staged files plus 29/29 companion logs (sole drift: one external research handoff Markdown file). Replay succeeded only by hash-verified re-staging from original sources.

## 2. Live statement-fidelity and errata audit

Deterministic, read-only, pure-standard-library scan of the public repository snapshot at commit `9763f3a8` (2026-12-24T09:19:46Z): 1,381 files, 26,029,813 bytes; 1,130 Markdown files (1,106 under `research/`); 177 Lean files; 74 module groups under `lean/YM/`. All 21 checks passed.

- **Lean policy contradiction (live).** A comment/string-aware lexer finds 3 code-level `native_decide` tokens, all in the root Lean file (lines 20, 25, 31), and 3 code-level `sorry` placeholders (two in the draft target file, one in the legacy target module). `docs/FORMALIZATION.md` lines 27 and 83 still state that source files avoid `sorry` and `native_decide`. Zero custom `axiom` declarations, `admit`, `unsafe` or `opaque` tokens were found.
- **Stale module map and imports (live).** The formalization guide's module table lists 32 of the 74 actual groups (42 missing; an earlier working report and an earlier working report appear twice). Two bare unresolved imports (`FluxSplit`, `PinnedCore`) remain in `lean/YM/report/AxiomAudit.lean`.
- **Scrubbed provenance (live).** 3,240 placeholder hits were counted (2,331 `report/<n>` spans in 509 files; 288 `the working archive`; 247 `[redacted]`; 195 `report report`; 175 `lean/YM/report/`; 4 `{report,...}`) plus 219 broken inline artifact references (117 unique targets) under `research/` by the declared scan.
- **Threshold symbol collision (live).** `x_crit = 2.71157e-3` is still used in `README.md`, `STATUS.md`, `RESULTS.md` and `docs/GLOSSARY.md`, while the errata file distinguishes `x_crit* = 2.711571818e-3` from `x_crit = 9.544279e-4`. Exact rational sign certificates (Fraction Taylor bounds) confirm the two functions have distinct roots and bracket them on opposite sides at rational test points.
- **Finite-group arithmetic erratum (live).** The separator table at `research/WALL_BRIDGES_BUDGETS_SEPARATORS.md:155` still prints `45\log 5 = 72.412725`; exact rational atanh bounds give `45 ln 5 ∈ [72.424706059535, 72.424706059535]`, excluding the printed value. The correction is noted in two research audits but is absent from `ERRATA.md` and the table is unpatched.
- **Stale weighted-coherence constants (live in three candidate notes).** Pattern counts of stale touch-count/coefficient forms remain in the three candidate packages (52, 12 and 16 matches). Exact identities: the stale touch count `n'^2(n'+2)^2` exceeds the corrected `n'^2(n'+1)(n'+3)` by exactly `n'^2` (corrected values 60, 216, 560, 1200, 2268 for `n'=2..6`); corrected fractions `L/beta_W^2(4)=1/80`, `W/beta_W^2(4)=3/224`, `W(6)=65/9072` differ from the stale `7/576`, `5/384`, `65/9216`.
- **No completed-solution overclaim.** Across 1,208 strong target-sentence hits, the high-precision assertion screen produced 12 candidates; all were manually adjudicated as finite-matrix, 2D, scalar/free-field, product-Gaussian, external-quote or table-splitting artifacts, leaving zero unadjudicated claims that the Clay problem or the actual 4D Wilson mass gap is solved. Actual four-dimensional SU(2) Wilson existence, continuum limit and mass gap remain open.

## 3. Independent clean-room replay subset

A resumable replay harness staged six targets (of a 16-target selected subset of the 31-target accepted-core manifest) twice each in fresh temporary rooms under a minimal environment with `python3 -E -s -B`, re-staging only hash-verified source files: four exact check suites passed 51/0, 41/0, 126/0 and 102/0; a certificate audit passed 138/0 and regenerated its certificate with pinned SHA-256 `9c76c02d754044339f8933718829434fe44c14e55cfe1e4b253666783c2a578f`; the replication engine passed 34 exact claims plus all certificate checks with the byte-drift behaviour recorded above. Every completed target was deterministic across two runs (identical normalized stdout and output hashes) and matched its companion log. The remaining targets and tamper controls were not executed before the freeze order.

## 4. Verdict

Reproducibility of numerical certificates is clean on every core re-executed here, and the finite Replay Invariance Theorem explains exactly why and under which hypotheses. Two reproducibility obstructions are concrete: the deleted 137-file snapshot directory (a registry without bytes is not a replayable certificate) and one source drift outside the pinned copy. Statement fidelity and errata propagation fail at the pinned public snapshot (Lean policy contradiction, stale finite-group value, threshold symbol collision, stale module map and imports, scrubbed provenance, stale weighted-coherence constants). The corrected path is to patch those live surface locations and rerun the deterministic audit.

*Evidence files accompanying the working record: the independent audit script and its JSON/log output, the replay harness and its progress logs, and the full report.*

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
