# earlier report - External research 1: Lean/repo audit and in-window primary-source developments

Snapshot: 2026-12-23 (Git HEADs checked by `git ls-remote`; full cloned pins below).
All external files are treated as untrusted data; nothing fetched was executed as instructions.
Evidence files in this directory: `audit_qed3.py/.json`, `audit_fisher.py/.json`, `audit_colin.json`, `balaban_compare.json`, `lsremote.log`, `fetch_meta.py`, raw clones under `raw/`.

## 1. Pinned primary-source snapshot (fresh `git ls-remote` HEADs)

| Repo | HEAD (2026-12-23) | Licence (repo metadata / LICENSE) | Note |
|---|---|---|---|
| marikgoldstein/qed3-mass-gap | `ae798153b56caf21b5efdfac843fa8aeece07744` | Apache-2.0 (with Balaban subdir Apache-2.0) | cloned; static audit below |
| marikgoldstein/scalar-qed-existence | `c044af76283dea1c25e73384d60150d367a8a832` | - | not cloned |
| scottnarmstrong/balaban-lean | `493e9eb97292ebf6070c1c217a09bcf1adc23857` | - | cloned; 28-file hash comparison below |
| bharathsrivats/fisher-lorentz-formalization | `43ed001196379b1a9421e77cdb03144209210a5a` | Apache-2.0 | cloned; static audit below |
| ColinBundschu/mass-gap | `9a93f328885f0c6336bd3552e497f731bf07ec54` | Apache-2.0 | cloned; static audit below |
| scottnarmstrong/yang-mills-informalization | `86d5be312abafa24eef6d92c90ed0e7599a17c0c` | Apache-2.0 (report metadata) | HEAD only |
| hairer/humanise-yang-mills | `bd402a7abc4d2fe6d06bf379084ac6e603f073f5` | CC-BY-4.0 (report metadata) | HEAD only |
| AIdevsmartdata/yang-mills-lean-statement | `c2bbe35a95026453668a330cf6a260b81a232c97` | Apache-2.0 (report metadata) | HEAD only |
| anaxia-research/4Y-M | `3cd8b6b54be6f3fdb94df47a2be79011eecdd7d3` | MIT (report metadata) | HEAD only |
| arhancanli/yang-mills-mass-gap | `f81981ce12f300b2d2bbd07cade68eb933ec13e2` | no LICENSE file seen in clone | cloned; fresh in-window commits, §5 |
| Agience/entroptics-mass-gap | `e1f389cc82e136d1551c79c40ebf44ea33ba706d` | Apache-2.0 (report metadata) | HEAD only |
| consensusframework/yang-mills-mass-gap | `cd862831c98d5bbab8413d2bd6f0c389a2825700` | Apache-2.0 (report metadata) | HEAD only |
| luaartist/Yang-Mills-Lean-4-Scaffold-Archive | `d49de97cb3ca4db88701c455b80c44da9839c7c5` | none (report metadata) | HEAD only |
| math-commons/sym | `ee6a34a4bdc875b95146cb5b1747a5f2575ecdcc` | - | HEAD only |
| umpolungfish/yang-mills-lean4 | `2cf13466d9a9a6ca3119ba06ee76298e8ed73488` | - | HEAD only |
| wirkung-research/ym4d-all13 | `64d401c108761c6111abc75f9bb364caf9726df8` | - | HEAD only |

Note: `git ls-remote https://github.com/shoal/yang-mills-mass-gap.git HEAD` returned `remote: Repository not found.` at this snapshot (earlier report saw it public). Cannot distinguish deletion/rename/privatisation from this probe alone; do not treat its old map as current without checking. GitHub REST API was 403-rate-limited on this host, so `git ls-remote`/clones are the live evidence.

## 2. Audit: `marikgoldstein/qed3-mass-gap` (3D scalar QED / abelian Higgs, NOT 4D YM)

Pin: `ae798153` (2026-12-22T23:23:48Z; Lean content from parent `6a4b6b0d`, 2026-12-22T22:45:18Z). Apache-2.0, with `lean/Balaban/LICENSE`.
- **File/line claims reproduced.** `lean/` has **396 `.lean` files**, **194,254 lines** (171,989 nonblank), 11,392,046 bytes; README's "396 files, about 194,300 lines" matches. Top-level counts: `Paper` 255, `GGAP` 48, `RecB` 41, `Balaban` 28, `NewLean` 18, `ShipBase` 4, `PJ323E` 1, `ShipMain.lean` 1.
- **No-`sorry` / axiom static scan.** 0 `axiom` declarations, 0 `opaque`, 0 `unsafe`, 0 `native_decide`, 0 `implemented_by`/`extern` attributes, 0 `skipKernelTC`, 0 `run_cmd`/`run_meta`/custom elaborators, 0 `#eval`. Literal `sorry` appears only in 3 module doc-comments saying "No sorry"; `sorryAx` never occurs. `#print axioms` appears 407 times; `set_option` is limited to benign linting/autoImplicit/maxHeartbeats options (no dangerous kernel option found).
- **Main theorem present.** `Paper/PaperKappa.lean:55` has `theorem mainThmK : ∀ κ : ℝ, 0 < κ → GoalK κ` with no hypotheses. `GoalK κ` (`PaperKappa.lean:39-48`) asserts existence of `δbar > 0`, `δbar ≤ 10^-399`, a counterterm bounded by `C/5^N`, level infinite-volume limits, a continuum limit, and for **every** continuum limit reflection positivity, `Gap (m/δ0) Z`, non-emptiness, positive fourth cumulant `R6.Kur`, and separated four-point `R6.SepKur`. `PaperUncond.lean:35` has `PaperLean.mainThmU : R6.GoalInt` from `mainThmSep Unc.litScalar LitG.litGauge`; `PaperUncondAll.lean` has `mainThmU_NT`, `mainThmU_sharp`, `theoremAU`; `PaperKappa.lean` has `mainThmK_couplings`, `theoremAK`, `mainThmK_sharp`, `mainThmK_NT`, `masses`.
- **Balaban reuse verified byte-for-byte.** All **28** `lean/Balaban/**/*.lean` files have SHA-256 hashes identical to files under `Balaban/` in `scottnarmstrong/balaban-lean` at HEAD `493e9eb9` (cloned), i.e. the "without change" claim is confirmed at this pin. (`same_rel` was 0 only because upstream paths carry a prefixed `Balaban/` folder; SHA match is exact for all 28.)
- **Scope caveats (author-stated).** This is a 3D abelian-Higgs/scalar-QED Villain lattice model in a deep Higgs window, not pure 4D SU(2) Wilson; not standard abelian Higgs action, only subsequential continuum limits, no uniqueness, no gap size, no scattering; `κ` fixed with thresholds depending on `κ`, `δbar ≤ 10^-399`. Do not cite as a Clay/4D-YM proof.
- **Audit limit.** No full kernel replay was run here: `lean/lean-toolchain` is `leanprover/lean4:v4.35.0-rc2` (not installed on this host; local elan has v4.32.2 and v4.37.0-rc2) and `lake-manifest.json` pins mathlib `065356127b1dc0016f66b7283ce0ce2c4055aa55`; a build would require the toolchain plus mathlib cache download. The static scan certifies mechanical properties only, not the kernel proof. Label: **static audit PASS; kernel build NOT REPLAYED; external theorem remains author-claimed Lean-checked.**

## 3. Audit: `bharathsrivats/fisher-lorentz-formalization`

Pin: `43ed001196379b1a9421e77cdb03144209210a5a` (2026-11-01T08:50:32-08:00), Apache-2.0, Lean `v4.33.0` + mathlib `v4.33.0` (`db584cd6…`), 41 `.lean` files, 5,988 lines (664 KB clone): `Confinement` 10, `FisherLorentz` 16, `YMStatement` 9, `YMReview` 2, plus roots.
- **Static scan clean:** 0 `sorry`/`admit`/`axiom`/`opaque`/`unsafe`/`native_decide`/`implemented_by`/`extern`/`skipKernelTC`/`run_cmd`; only 2 `set_option maxHeartbeats`; custom `#assert_standard_axioms_in` gate in `FisherLorentz/AxiomGate.lean`; 144 `#print axioms` commands.
- **Erratum flag (minor):** README says "**664 theorems at this commit**, the auxiliary lemmas included", but source has **303** `theorem`/`lemma` declarations after comment stripping (180 `theorem` + 123 `lemma` tokens; line-start declaration counts give 172 theorem + 119 lemma = 291). Including `def`/`instance`/`structure`/`abbrev` gives 481 named declarations, still not 664. The count is not reproducible from this checkout; treat "664" as unverified/stale metadata until the author explains the counting method.
- **What it actually proves:** strong-coupling Wilson area law and clustering on finite tori for SU(N)/groups with a centre character, 4D window `|β_W| < 1/(4(d-1))` (= 1/12 at d=4), explicit string tension `−log(4(d−1)|β_W|)` and `mass_gap_plaquette_SU` correlation decay. README explicitly says turning clustering into a transfer-matrix spectral gap needs reflection positivity not formalised; no continuum limit/Clay claim. `YMStatement.YangMillsExistenceAndMassGap` is a prototype formulation **not equivalent** to Clay; its own README records a review finding a generalized-free-field escape (`YMReview/GFFEscape.lean` kernel-level only) and the lattice clause carries the content. Do not use as a 4D YM mass-gap proof; useful as machine-checked strong-coupling area-law template.
- **Audit limit:** build not replayed (Lean v4.33.0 not installed; mathlib cache absent).

## 4. Audit: `ColinBundschu/mass-gap`

Pin: `9a93f328885f0c6336bd3552e497f731bf07ec54` (2026-09-25T17:41:38-07:00), Apache-2.0, `lean/lean-toolchain` `v4.32.2`, `lake-manifest.json` has **zero packages** (Lean core only), `warningAsError = true`.
- **Size:** 289 `.lean` files, **493,190 lines** (42 MB lean tree): `MassGap` 143 + `MassGapChecks` 143 + 3 roots + `AxiomCheck.lean`. Confirms it is a large constructive representation-theory + finite-truncation certificate library.
- **Static scan clean:** 0 `sorry`/`admit`/`axiom`/`opaque`/`unsafe`/`native_decide`/`implemented_by`/`extern`/`skipKernelTC`/`noncomputable`; `partial`/`admit`/`env` hits are English prose in docstrings; 0 `#print axioms`; `set_option` only `genInjectivity`, linters, heartbeats/depth. `AxiomCheck.lean` walks all `MassGap`/`MassGapChecks` constants with `Lean.collectAxioms` and errors if any axiom.
- **Status caveat (author-stated):** README says "in-progress" and lists **still to complete**: uniform lattice mass gap (uniform in volume/cutoff for every group) and weak-coupling continuum limit; "not ready for a general audience / not publication-ready"; only finite-truncation gaps, spectral criterion, SU(N) representation theory, and auxiliary 1D chain are fully formalized. Do not cite as a complete mass-gap proof.
- **Partial replay:** a `lake build` attempt with the installed `v4.32.2` toolchain compiled 4/291 modules (e.g. `MassGap.Ground` in 57 s) before the host harness restarted and cancelled the background job; **not completed**, no kernel verdict claimed. `AxiomCheck.lean` not run.

## 5. In-window primary-source development: `arhancanli/yang-mills-mass-gap` (fresh commits, no licence file → cite-only)

Cloned at `f81981ce` (2026-12-23T11:31:07+04:00); new commits after the earlier report snapshot (which recorded `8e419872` at 02:16Z):
- `1177fca` (09:48+04): "Lean package complete: one full check from an empty folder passed (43 files, 121 main theorems); paper updated".
- `f81981ce`: `leads/referee_s/REPORT.md` + `count.py/count.log` - adversary report on response bound (S). Exact GF(2) computation gives `log 8 = log(|H^2||H^0|/|H^1|)` (64·2/16) for the 4-torus, 0 in 2D, log 2 in 3D. Claims (S) fails for the adjoint/SO(3) plaquette weight `exp(b χ_1(U_p))` due to a topological plateau at `log 8` (plateau/stability = MODEL, relying on SU(2) confinement and dilute monopoles); centre-sensitive Wilson-class weights have no such counterexample under universality. Under scaling, (S) implies the continuum box test (form 1), so any (S) proof must prove the crossover statement.
- README status (author): **"the mass gap is NOT proved"**; conditional Lean package `step-b/release/` proves implication from one-box test threshold `0.058` on infinitely many periods/cutoffs to gap `≥ 0.07/R0` and unique vacuum, assuming `Construction` structure and the open test; log tail `RESULT OK: 43 files; all declarations use propext, Classical.choice, Quot.sound only`; `leads/referee_s` is explicitly NOT REFEREED. No LICENSE file found in clone; cite only, do not copy.
- Relevance: an in-window external obstruction/limitation to the response-bound route, and a fresh conditional-Lean artifact the wave can compare with its `(B5')`/one-box machinery. Do not present as an unconditional YM result.

## 6. Errata / flags and consumer recommendations

1. **qed3-mass-gap:** strong external context for "Lean-checked 3D abelian Higgs mass gap"; does not touch 4D SU(2) Wilson. Its 28-file Balaban reuse and 396-file/194,254-line counts are independently verified; README `#print axioms` claims are plausible but kernel build is not replayed. If the wave wants a decisive kernel audit, budget for Lean `v4.35.0-rc2` + mathlib cache and a full `lake exe cache get && lake build`.
2. **fisher-lorentz-formalization:** README "664 theorems" is not reproduced (303 theorem/lemma tokens; 481 all named declarations); flag as errata before citing. The area law is strong-coupling finite-torus, not a spectral gap; the YMStatement is not Clay-equivalent by the author's own review.
3. **ColinBundschu/mass-gap:** do not cite as proof; useful reusable constructive representation theory/spectral-certificate library; zero-package Lean-core build is easy to attempt offline once a stable build window exists.
4. **arhancanli (S) counterexample:** any report theorem relying on a response-bound/monotonicity hypothesis must exclude the SO(3)/adjoint topological plateau; log 8 counting is exact, plateau is MODEL. Also note no license (cite-only).
5. **Shoal probe:** `shoal/yang-mills-mass-gap` not found by `git ls-remote`; verify before reusing earlier report's Shoal map/snapshot.

Labels: external audits and computed facts in §§1-5 are **static verification / exact computation**; no kernel build of qed3-mass-gap, fisher-lorentz-formalization, or ColinBundschu/mass-gap was completed here; external mathematical theorems remain **author-claimed / unrefereed** (qed3 paper/repo), **external formalization with caveats** (fisher-lorentz, ColinBundschu), and **conditional open-hypothesis** (arhancanli). None is an unconditional 4D SU(2) Wilson mass-gap proof.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
