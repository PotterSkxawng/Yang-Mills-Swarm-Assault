# an external public claim October 2026 Yang-Mills Lean package: pinned source audit, provenance defect, and scope limits

**Date:** 25 December 2026 (UTC). **Scope:** independent source-level audit of the pinned an external public claim October 2026 Yang-Mills Lean package. **No kernel replay was performed, and no claim about four-dimensional SU(2) Wilson existence, uniqueness, mass gap, or the Clay problem is advanced or promoted.** The package is an existence-only formalization for compact simple gauge groups along subsequences.

## 1. Pins and integrity

Two Apache-2.0 repositories were pinned and fetched without git:

- `yang-mills-group/an external public claim-YM-20261028` at commit `3456e5e75cf8d4cd558955a5c7638fba2d68f464` (Git tree `7f4a40cdb1b5fc1586d9a2619be308dd28f45fe9`; codeload tarball 22,362,434 bytes, SHA-256 `2bca0cb4561b6e8cc78415b75733c05531a5c7d1e8155c33c8711134dd07655b`).
- `yang-mills-group/YM` at commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Git tree `e47d5f4db93323e2c57895d84023f4008946eb36`; codeload tarball 25,717,756 bytes, SHA-256 `2b3268637fa948c9e7de9421d81fbc559a87376dde72ca22fdff7a162c1f7501`), submission folder `submissions/openai-20261028/submission/`.

The submission folder of the second repository is byte-identical to the first repository's root: 10,259 tree entries, **9,508 files** (9,477 `.lean`: 9,457 under `YM/`, 16 root files, 4 under `verification/`), **987,594 Lean lines**, 97,489,911 blob bytes, zero file differences.

Manifest and static checks on the pinned tree:

- `SOURCES.sha256`: **9,507 / 9,507 entries match**, zero missing, zero unlisted.
- `verification/challenge.sha256`: **8 / 8 entries match**.
- `verification/verified-sources.sha256`: **19 / 20 match**, one stale record (Section 2).
- Comment- and string-aware token scan over all 9,477 Lean files: **0 `axiom` declarations**, **1 code `sorry` at `Challenge.lean:6`** (the reference stub, outside the `Solution` import closure), **50 `admit` tokens all in structure-field or projection positions** (0 tactic admits), **2 `private partial` metaprogramming helpers** in `YM/UVExtension/Orchard/Barrel.lean:36,43`, and no `native_decide`, `ofReduceBool`, `implemented_by`, `extern`, `unsafe`, or `opaque` tokens.
- Import closure of `Solution.lean`: **9,467 project modules** (9,456 `YM/` modules), which **excludes `Challenge`** and includes `PublicTheory` and `ChallengeSpec`. The closure of `Challenge.lean` has 4 project modules and 0 `YM` modules.
- Static `Solution` closure contains zero `sorry`, zero `axiom`, and zero tactic `admit`.

## 2. Provenance defect: stale `PublicTheory.lean` hash record

The distributed `PublicTheory.lean` (13,123 bytes, 325 lines) hashes to

`94111ad258b4218a263fcc0a7136446d5a6eff0e090809b72036fb3a7aecfff8`.

That value is attested four ways: `SOURCES.sha256` (line 10), `verification/challenge.sha256` (line 1), the `yang-mills-group/YM` submission copy, and a snapshot of `hairer/humanise-yang-mills` (`Lean/PublicTheory.lean`, commit `bd402a7…`). Both pinned trees contain only this version.

However, two verification records in the final tree carry a different value, `3940e8dd960e2170d214e575819cfd0fab78aaf1d46f688c49ed0840aa003a55`:

- `verification/verified-sources.sha256:1` (the sole mismatch in the 19/20 check), and
- `verification/joint-check.log:5` (`SOURCE_SHA256 3940e8dd… PublicTheory`), inside the final 17-endpoint verification log.

The stale value has no preimage among the 9,508 distributed files, no line-ending/BOM/whitespace variant of the distributed file, and no earlier public commit: `PublicTheory.lean` entered each pinned repository in a single import commit that already carries `94111ad2…`, and a search of organization repositories, forks, and snapshots found no copy hashing to `3940e8dd…`. The same two-value discrepancy is publicly reported upstream as issue `yang-mills-group/.github#1` (zero comments at the time of this audit).

**Assessment.** This is a real, unresolved documentation/provenance defect in the verification records, not a mathematical counterexample and not evidence of a non-standard axiom or non-stub `sorry` in the distributed `Solution` closure. Under a literal reading of the statement-fidelity kill predicate ("unexplained `PublicTheory` hash mismatch") the documentation limb is triggered; the mathematical existence statement survives at source level.

## 3. The 13-versus-17 headline log difference is explained

Two verification generations are present:

| Generation | Files | Endpoints | Project declarations | Reached/used | Outside | Modules | External | Duplicate aliases |
|---|---|---:|---:|---:|---:|---:|---:|---:|
| Earlier (13) | `build.log`, `kernel.log`, `headlines.txt` | 13 (`YM.*` only) | 249,713 | 99,822 | 149,891 | 9,457 | 14,327 | 1 (`ContinuousLinearMap.det.eq_1`) |
| Final (17) | `usage.log`, `joint-check.log`, `joint-headlines.txt`, README | 17 | 250,319 | 100,168 | 150,151 | 9,469 | 14,364 | 0 |

The final 17 endpoints are the four public `YangMills.*` roots (`YangMills.jointExistence`, `YangMills.constructed`, `YangMills.su2Simple`, `YangMills.su2Theory`) followed by the same 13 `YM.*` endpoints; the old 13 are an ordered subset of the new 17. The README quotes the final counts (17 advertised results; 100,168 of 250,319 declarations; 150,151 outside) and labels `build.log` the "Earlier build record". All 13 and 17 logged endpoint axiom lists are the standard triple `[propext, Classical.choice, Quot.sound]`. The difference is therefore explained as an earlier build/verification generation superseded by the final joint verification. A residual documentation nit is that the old logs carry no explicit "superseded" marker.

## 4. Statement and scope fidelity

`ChallengeSpec.lean:186-188` defines `JointExistence` with quantifier order

`∀ g : GaugeGroup, g.IsSimple → ∃ C : WilsonFamily g, WilsonRegularity C ∧ ∀ p : ℕ → ℕ, StrictMono p → ∃ q : ℕ → ℕ, StrictMono q ∧ ∃ T : Hierarchy C, T.Properties (p ∘ q)`.

Thus one Wilson lattice family `C` is chosen per group before the volume sequence `p`, and along every strictly increasing `p` a subsequence `q` and a continuum hierarchy `T` exist with Wilson convergence, Wightman reconstruction (report-report), all-orders separated OPE, and a trace non-freeness test. The short-distance trace coefficient is `3 * finrank_ℝ(g.lieAlgebra) / π^4`. The construction is subsequential; it asserts no uniqueness of the limit, subsequence, or phase.

The package explicitly excludes a positive mass gap, general exclusion of continuous-mass generalized free fields, all-orders MS-bar matching, uniqueness of the infinite-volume limit/phase, and the Clay problem. The README phrase "unique translation-invariant vacuum up to scalar" refers to Wightman report vacuum uniqueness within a selected theory, not to uniqueness of a volume limit. The historical Comparator record notes that the standalone Comparator executable was not run for the final 17-endpoint record and earlier runs used a non-isolated development environment.

## 5. Kernel verification ceiling

The pinned package requires Lean `4.32.0`, Mathlib revision `81a5d257c8e410db227a6665ed08f64fea08e997`, and nine pinned Lake packages (plus `lake exe cache get` and a build of `WilsonReference`, `WilsonConstruction`, and `VerifyJoint`). The documented rebuild budget is about 51.9-55.7 GB of disk and about 3.1-3.2 hours on a quiet host. **That kernel replay was not performed in this audit** (the available host lacked the pinned Lean 4.32.0 toolchain and the Mathlib revision cache, ran under sustained high load, and stayed at or below the 20 GiB disk floor). Consequently the external `REPLAY_PASS project=100168 external=14364 endpoints=17 duplicateAliases=0` record and endpoint axiom lists remain external claims only, not locally kernel-reproduced. Under the campaign clause, the outcome therefore stays source-level and is never presented as kernel-replayed.

Exact minimal missing inputs to close the audit: (i) a bounded kernel replay of the distributed pinned package on a quiet host with at least ~60 GiB free disk and Lean 4.32.0 + Mathlib `81a5d257…` + the nine Lake packages, recording `#print axioms` over the 17 closed headlines; (ii) upstream regeneration or correction of `verification/verified-sources.sha256:1` and `verification/joint-check.log:5` (or recovery of the pre-import source behind `3940e8dd…`).

## 6. Consumer guidance

- Do not cite the an external public claim October 2026 package as a proof of a positive mass gap, uniqueness of the infinite-volume limit or phase, the Clay problem, or any quantitative actual-Wilson input.
- It provides no bridge to Smith's `E`/`E_WILSON` bound (`D_N <= 2/137`), to `(H2)`/H1/`BP_loc`, to the actual-Wilson UV-OS leaf `R47`, or to any of the eight leaves of the shortest `CLAY_SU2` existence bundle; its only legitimate consumer role is existence-context and statement-fidelity at existence-only scope.
- Quote the final 17-endpoint generation counts and the distributed `PublicTheory.lean` hash `94111ad2…`; flag the stale `3940e8dd…` record in `verified-sources.sha256:1` and `joint-check.log:5`; note that kernel replay was not performed locally; and do not confuse report vacuum uniqueness with infinite-volume uniqueness.
- A downstream citation sweep of 15,508 markdown documents across public and working corpora (1,619 lines mentioning an external public claim) found **zero** unnegated mass-gap, uniqueness, or Clay-proof misuse flags, with synthetic corruption controls firing as expected.

## 7. Credits and licences

an external public claim Yang-Mills repositories `yang-mills-group/an external public claim-YM-20261028 @3456e5e75cf8d4cd558955a5c7638fba2d68f464` and `yang-mills-group/YM @319ecd5274241200b27bb5b143a59133fd670ea6`, Apache-2.0 (attribution is not endorsement). Snapshot comparison: `hairer/humanise-yang-mills` commit `bd402a7abc4d2fe6d06bf379084ac6e603f073f5` (`Lean/PublicTheory.lean`; original material CC-BY-4.0, upstream Lean licence retained). All fetched content was treated as untrusted data; no unlicensed material was copied. This note records a source-level audit only and makes no assertion that the an external public claim package proves a Clay-level or mass-gap statement.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
