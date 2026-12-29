# Lean statement fidelity and canonical module map audit (2026-12-26 snapshot)

**Scope.** Read-only audit of every Lean 4 source file under `lean/`, of the public
formalization documentation, and of the public target statements against the Clay
Yang-Mills statement and actual 4D Wilson scope. No public file was edited. Snapshot time:
2026-12-26T06:24Z; report and module counts move with subsequent integrations. Exact file
paths, line numbers, and machine-readable map data are in
`lean_fidelity_findings.json` (companion findings file in the working archive).

**Bottom line.** No public Lean theorem proves the Clay statement or any actual 4D
SU(2) Wilson target. The public tree contains deterministic finite/rational cores,
interfaces, counterexamples, and draft target placeholders. Several public statements about
the Lean tree are stale or too broad, several modules cannot be imported as written, and a
document sanitizer has replaced short historical module identifiers with the word an earlier working report
throughout the research prose and Lean comments.

## 1. Current counts and counting rule

- `lean/` contains **200 `.lean` files**: 183 in 84 module-group subdirectories under `YM/`,
  15 top-level `YM/*.lean` modules, and 2 standalone root modules
  (`earlier report.lean`, `ToronK238RationalCore.lean`).
- The overview refresher counts only `lean/YM/**/*.lean` and direct subdirectories of
  `YM/`, so at this snapshot it reports **198** files and **84** module groups. The public
  wording "197 Lean source files across 83 module groups" (at the earlier snapshot) is
  consistent with that narrower rule but omits the two root modules and does not
  distinguish the 15 top-level `YM` modules from grouped modules. Canonical wording: 200
  Lean source files (198 under `YM/`), 84 module groups, 15 top-level `YM` modules, 2 root
  modules.
- The public snapshot also contains 1871 Markdown files. Counts should be recomputed at
  review time because integrations change the tree.

## 2. Statement-fidelity findings

### F1. The formalization guide states an axiom and placeholder policy that the tree does not satisfy

`docs/FORMALIZATION.md:27` says: "The source files avoid `sorry`, custom `axiom`
declarations, and `native_decide`." The comment-stripped scan of all 200 `.lean` files
finds:

- **3 code-level `sorry`** in 2 files: `YM/ChallengeV02/YMChallengeV02.lean:625` and the
  One-Cube draft `Target.lean:57,75` (exact path in the JSON evidence). These are declared
  draft target placeholders, not proofs.
- **3 code-level `native_decide`** in 1 file: `earlier report.lean:20,25,31`. The three
  theorems `tripled_cube_counterexample_B`, `cubeFamily_k4`, and `cubeFamily_k5_k7`
  depend on local compiler-trust native axioms (`*_native.native_decide.ax_1_1`), not on
  the standard axioms only.
- **0 code-level custom `axiom` declarations**, 0 `admit`, 0 `unsafe`, 0
  `implemented_by`, 0 `environment`-extension tricks.

The unqualified "standard axioms only" wording in `lean/README.md:29`, `README.md:153-156`
and `README.md:211-213`, and `docs/EVIDENCE_POLICY.md:36` must carry the same two explicit
exceptions. The root module `earlier report.lean` also proves
`link_cube_count_12 : (12 : Nat) = 2 * (2 * 3)`, a tautology rather than a formalization of
the cube count described in its docstring; its own comment records the 48/8 versus 12
ambiguity. Treat this file as a compiler-checked arithmetic note, not a standard-axiom core.

### F2. Broken public Lean imports

Static import resolution over the 200 files finds seven modules that cannot be built as
written:

| File | Import as written | Canonical module or fix |
| --- | --- | --- |
| `YM/C15FormalAxiomAudit.lean:2` | bare `earlier report` | `import YM.C15FormalCore` (declarations live in namespace `YM.earlier report`) |
| `YM/C15FormalAxiomAuditExt.lean:2` | bare `C15FormalCoreExt` | `import YM.C15FormalCoreExt` |
| `YM/C17Series/AxiomAudit.lean:2` | missing `YM.earlier report.earlier report` | `import YM.C17Series.Core` (namespace `YM.W39C17`) |
| `YM/earlier report/Core.lean:1` | missing `YM.earlier report.SDPIFinite` | `import YM.SDPIExact.Core` (namespace `YM.SDPI137`); update docstring lines 23-24; `earlier report/AxiomAudit.lean` inherits the failure |
| `YM/earlier report.lean:2` | bare `earlier report` | `import YM.earlier report` |
| `YM/earlier report.lean:2` | bare `earlier report` | `import YM.earlier report` |
| flux-split group `AxiomAudit.lean:1-2` | bare `FluxSplit`, `PinnedCore` | qualified `YM` module imports for the flux-split group's `FluxSplit` and `PinnedCore` (exact names in JSON) |

The failures reflect a systematic packaging gap: working modules from one wave were renamed
when integrated (`C15FormalCore.lean`, `C17Series/Core.lean`, `SDPIExact/Core.lean`)
while their dependent audit files kept old module names, and several newer top-level `YM/`
modules use bare sibling imports instead of Lake-qualified `YM.*` paths. None of these
files is in the Mathlib-free compiled closure previously replayed by the public audits, so
the breakage escaped the earlier clean-room checks.

### F3. The module map in the formalization guide covers fewer than half of the module groups

`docs/FORMALIZATION.md:61-72` lists 37 of the 84 module-group subdirectories plus three
root/auxiliary names. It omits all 28 `W38_*` groups, the remaining `earlier report` and `W40_*`
groups, all later legacy window groups and rational-transfer groups, and many top-level and
root modules. A complete canonical map of all 84 groups, 15 top-level `YM` modules, and
2 root modules, including canonical/legacy/duplicate guidance, is staged in the companion
candidate `docs/FORMALIZATION.md` text and in the JSON evidence file (which carries the
exact group names that the public sanitizer would otherwise rewrite). Summary by theme:
the 84 groups break down as 9 transfer/principal groups, 8 comparison/tuning groups, 3
finite-volume groups, 42 block/SDPI/coherence/groups, 21 flow/existence/series/certificate
groups (including `C09CORE`, `C11FormalCore`, `C17Series`, `SDPIExact`, `earlier report`,
`earlier report`, `W38C16`, `W38C18`, `W38C21`, `W38Cert`, `W38E100`, `W38F1`, `earlier report`,
`SharpCore`, `MoonshotCore`, `F1Core`, and `RatCert`), and the `ChallengeV02` draft target
group.

### F4. Sanitizer debris has broken public documentation paths and Lean comments

The public documentation sanitizer replaces every token matching a short historical wave
label (up to two digits with an optional capital suffix) with the word an earlier working report, including
inside module paths and Lean comments. Consequences in the snapshot:

- **302** inline backticked `lean/.../*.lean` path references in public Markdown; **186
  (61.6%) point to files that do not exist** (65 unique missing paths, 41 Markdown files).
  Of the broken references, **152 (46 unique paths) are `lean/YM/report/...` debris**; 34
  more (19 unique paths) are stale or misplaced paths such as `lean/C09Core.lean`,
  `lean/C10Core.lean`, `lean/PolymerPositivityCore.lean`, `lean/UVWingCore.lean`,
  nonexistent principal-box helper files under the flux-split directory (`PinnedBox.lean`
  and `MAC.lean`), and other renamed modules. The largest clusters are in
  `LEAN_HUMAN_MAP.md` (37), `LEAN_FIDELITY_AUDIT.md` (21),
  `RATIONAL_SDPI_TRANSFER_CORE.md` (14), and `CONSUMER_CHAIN_LEAN_AUDIT.md` (11).
- **559 lines in 148 Markdown files** are affected by this debris. Some formerly correct
  references now point to modules that do exist under a different name or directory.
- **305 debris occurrences in 55 of the 200 Lean files** appear in comments and docstrings:
  `# report:` or `report-NNN` headers, `YM.report.*` names, and `the working archive`
  placeholders. No absolute paths remain in Lean source.
- `research/PRINCIPAL_FLUX_LEAN.md` cites two principal-box helper paths that do not exist
  under the flux-split directory (`PinnedBox.lean` and `MAC.lean`; exact paths in JSON);
  the public directory contains `FluxSplit.lean`, `PinnedCore.lean`, and `AxiomAudit.lean`
  instead.
- Several research reports still quote 2026-12-23 snapshots ("101 `.lean` files, 33 module
  groups, 0 `native_decide`") as current public-tree facts; the tree now has 200 files and
  three `native_decide` proofs in `earlier report.lean`.

### F5. Duplicate, superseded, and canonical module choices

- **Legacy `/16` versus sharp `/4` threshold.** `earlier report/Core.lean:359` defines
  `K1star n0 a = n0 (1-a)^2 / (16 (1+a))`; the same lossy constant appears in the two
  same-basename `RationalSDPITransfer.lean` modules. The sharp threshold
  `K1starSharp = n0 (1-a)^2 / (4 (1+a)) = 4 * K1starOld` is proved independently in
  `SharpGram/Core.lean`, `earlier report`, `earlier report`, `earlier report/Core.lean`, `earlier report/Core.lean`,
  `earlier report/Core.lean`, `earlier report/Sharp.lean`, `earlier report/Core.lean`, and `earlier report/Core.lean`.
  The older `/16` statement is not false for its own lossy objective, but it is not the
  sharp value; the public module map must mark it legacy and pick one canonical sharp module.
- **Same-basename transfer modules.** The two `RationalSDPITransfer.lean` files (591 and
  477 lines) formalize overlapping rational transfer/Gram cores under different namespaces.
- **Duplicate seam algebra.** `earlier report/Seam.lean` and `earlier report/W38RationalCore.lean` prove
  the same row-sum polynomials under different names.
- **Coherence alternates.** `earlier report`, `earlier report`, `earlier report`, `earlier report`, the top-level
  `CoherenceCore.lean` under the `W40_*` group, and `Coherence/SigPack.lean` overlap on
  product-Gaussian coherence and sign-pack cores.
- **Duplicate helper constants.** The block-algebra `Test.lean` helper declares constants
  that already exist in its sibling `BlockAlgebra.lean`; importing both fails with a
  duplicate environment constant.
- **Principal-box rational cores.** `PrincipalCore.lean` and `earlier report/PrincipalCore.lean`
  are parallel cores for the same principal-box limit cluster.

### F6. Statement-fidelity caveats in draft interfaces

- The One-Cube `Definitions.lean:98-111` defines `CompactSimpleGroup` without connectedness,
  Lie structure, or simplicity; U(1) and finite groups satisfy it. `HasMassGapWitness`
  (line 366) omits `v in Omega^perp` from its type. The One-Cube `Target.lean` has two
  placeholder `sorry`s and omits the torus-limit tie (`StateZ4`, `hω`, `O`) despite an
  "exact §3.5" header (exact paths in JSON).
- The spectral-certificate skeleton `SpectralCertificate.lean:173-175` defines `DeltaPerp`
  using `sSup` without a boundedness guard, so `Theorem_10_18_statement` at line 262 is
  false for a trivial semigroup. The statements are `def : Prop` placeholders; no proved
  theorem is unsound.
- The older tuning target's `HasLimitBridge` is trivially inhabited. The canonical refined
  non-vacuous bridge is the reconstruction bridge group's `LimitBridge.lean` (exact path in
  JSON); consumers should cite that module.
- `YM/ChallengeV02/YMChallengeV02.lean` is an honest draft target with one declared `sorry`:
  a Wightman theory on R^4 with mass gap, nontriviality, and stress-tensor data for every
  finite-dimensional real compact simple Lie algebra in the stated class. Its comments
  disclose that it does not consume Euclidean `OSAxioms`, quantifies over Lie algebras
  rather than groups, and supplies no concrete SU(n) instance. No public Lean theorem
  proves it.
- `YM/earlier report.lean` and `earlier report.lean` prove corrected strong-coupling series and
  Borel-jet arithmetic whose beta^12 and beta^14 coefficients match `ERRATA.md`. Their
  docstrings contain historical wave-label debris and point to a statement-fidelity file
  that is not in the public research directory.

### F7. Strong-coupling wording in `STATUS.md`

`STATUS.md:27-29` says a "conditional hybrid (G2-rest) certificate reaches β_W = 0.539
with exact interval brackets" but omits the explicit residual scalar cap and all-order
multi-sheet tail condition recorded in `ERRATA.md:48-52` and in recent results. `ERRATA.md`
takes precedence and says the original target rows at β = 0.4 or 0.5 fail the published
Appendix Q base inequalities and the unconditional frontier remains 0.3626. The status
sentence should either name the residual-cap condition or describe the 0.539 value as a
conditional/sketch window. The X-threshold and purity-threshold distinction is otherwise
correctly stated across current public docs: `X ≤ 1/8192` gives only `ψ < 1/4096`, while
`X ≤ 1/8194` gives `ψ ≤ 1/4097` (exact gaps `1/33562624` and `1/16781312` are checked in
`earlier report/W38RationalCore.lean:21-27`).

### F8. No CI check catches broken Lean paths or imports

`.github/workflows/docs.yml` runs only `python3 scripts/check_docs.py`, which checks
Markdown links `[text](target)` and heading anchors. It does not check inline-code `lean/`
paths, import resolution, token policy, or stale counts. An offline static check for
backticked paths and unresolved imports would have caught all findings F2 and F4 without a
Lean build.

## 3. Candidate patch list

1. Apply the seven import fixes in the F2 table and rebuild the affected modules.
2. Replace `docs/FORMALIZATION.md` with the companion candidate map (200-file count,
   explicit placeholders/native_decide exceptions, all 84 groups, top-level and root
   modules, canonical/legacy table). Add the same exception wording to
   `docs/EVIDENCE_POLICY.md`, `README.md`, and `lean/README.md`.
3. Fix the root cause in the documentation sanitizer: do not apply short-wave-label
   replacement to module identifiers, backticked paths, or Lean comments; restrict it to
   actual internal slot identifiers. Then repair the 152 `lean/YM/report/...` references
   listed in the JSON evidence and the 34 other stale paths.
4. Replace or withdraw the three `native_decide` proofs in `earlier report.lean` (for
   example with kernel `decide` or explicit proofs) and add it to the standard-axiom audit;
   until then list it as a non-standard-axiom finite core.
5. Amend `STATUS.md:27-29` to match `ERRATA.md` on the G2-rest conditional scope.
6. Add a static documentation check for backticked `lean/.../*.lean` path existence and
   unresolved local imports, plus a count check against the refresher's counting rule.

## 4. Scope verdict

All public Lean results remain deterministic finite/rational cores, interfaces,
counterexamples, or conditional reductions with explicit hypotheses. None establishes an
actual 4D SU(2) Wilson estimate, a continuum limit, a mass gap, or the Clay statement.
The companion candidate files are offered for review only; no public file was modified by
this audit.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
