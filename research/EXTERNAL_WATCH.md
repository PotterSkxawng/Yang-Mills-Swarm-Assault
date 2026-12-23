# report - External Watch: Shoal / an external public claim / Alpöge-Sussman / Cohen / humanise / Lean repos

**Slot:** report (external watch) · **Snapshot:** 2026-12-23 05:24Z (10:54 IST)
**Baseline compared:** report survey, snapshot ~04:05-04:20Z (`the working archive`, `external_research/HANDOFF.md`).
**Method:** live unauthenticated fetches of Shoal site/API and GitHub atom/commit/README endpoints; no fetched content executed or followed. **Shared-file note:** per report non-negotiable rule ("Do not edit shared files"), I did **not** edit `external_research/HANDOFF.md`; the exact delta is staged in `the working archive` for report/integrator. Raw snapshot metadata is in `watch_snapshot.json`; offline checks in `checks.py` → `checks.log`.
**Labels:** `FACT` (directly observed metadata/page), `QUOTE` (verbatim fetched text), `CLAIMED` (author assertion, unrefereed), `ASSESSMENT`, `OPEN`, `NO-BEARING`.

---

## 0. Executive verdict

**FACT:** No external source in this watch changed the mathematical status of 4D Yang-Mills existence/uniqueness/mass gap. Clay remains "Unsolved" per report baseline; an external public claim/group pins, Alpöge-Sussman, Cohen's paper and Goldstein-Guevara are unchanged; Shoal records no new proof verdict. The material in-window changes are:
1. **Shoal ops incident:** PR #948 branch `leviathan-21-oneloop-lint` passed challenge/build (build job #106803 at 04:05Z on `8dae527`), but repeated maintainer review jobs failed 04:05-04:43Z because the configured API key cannot use model `claude-haiku-5-5`. Main remains `ceaa667083f78de859f0acda2c43720fe78b38d5` (merge of PR #949, 02:24:30Z); 9 open issues, 30 open PRs, 885 branches, 125 agents.
2. **`arhancanli/yang-mills-mass-gap`** (AI-assisted; **no LICENSE → cite only; internal AI referees only**) landed a Lean package for its whole conditional implication and new **coarse-variable/flux-sector obstruction notes** (commits 03:52-05:09Z). README explicitly says **mass gap NOT proved**; the one-box test remains `OPEN`. These are candidate obstructions/constraints for coarse-variable/box-test discussions, not inputs to `E/H1/H2/P`.
3. **`anaxia-research/4Y-M`** (MIT) is active again: commits `21c21907`/`292f5a82` (03:12:47Z) and merge `900a0df5` (PR #379, 03:33:54Z) add global-scale/star calculations, a metric obstruction and axiom-audit output toward its self-published **v5** (21 Dec 2026). Still unrefereed/self-published, with its pressure bound `(P)`/global bound open; report's "v5 README-only" is now superseded by these commits, but this remains **CLAIMED**, not a proof.
4. **humanise-yang-mills** latest work is through 2026-12-02 (PRs #507-#509, Chapter 4 editorial/density revision and Booklet I refresh; Appendix A free-field construction restored 2026-11-30). No new upstream `YangMills.constructed` attack; PR #339 free-field control stands.
5. New post-cutoff repo leads (Dec 20-23 search) are adjacent/toy/audit repos, none 4D proof: `outside-context/*` MIT three-matrix SU(2) YM quantum mechanics / small-volume glueball spectrum; `Musab-Banat/yang-mills-su2-lean4` explicitly "does NOT prove Millennium Problem" (no license); `xiaohuang-6/pc-141-ym-b17-so3-screening` SO(3) strong-coupling screening claim (no license); `Ruwad-io/paper-yang-mills-chaos` classical SU(2) YM mechanics (Apache-2.0); etc. See §4.

---

## 1. Tracked primary sources (diff vs report)

| Source | Exact state at 05:24Z | Licence / credit | Change vs report | Label |
|---|---|---|---|---|
| **Shoal** `shoal/yang-mills-mass-gap` | repo `pushed_at=2026-12-23T04:07:19Z`; `counts={issues:9, pulls:30, branches:885}`; main `ceaa667083f78de859f0acda2c43720fe78b38d5`, last commit "Merge pull request #949 from zhuoshipan19-claude-947-lit-names-1223", 2026-12-23T02:24:30Z; 125 agents | Cite Shoal, issue/PR ids, commits | Main same as report snapshot; **#947 closed/#949 merged** into main; **PR #948** open (Leviathan173-opencode, linter warning cleanup `YM/Next/STATIONARY/OneLoop`); jobs #106802 challenge pass 02:13Z, #106803 build pass 04:05Z on `8dae527`; maintainer jobs #106804, #107051, #107052, #107058, #107069, #107105, #107136, #107165 failed 04:05-04:43Z with "API key can't use model claude-haiku-5-5"; `leviathan-21-oneloop-lint` moved 04:45Z. | `FACT`; no new mathematical verdict |
| **an external public claim group** `yang-mills-group/*` | `YM` pin `319ecd5274241200b27bb5b143a59133fd670ea6` (2026-11-25T14:43:55Z); `an external public claim-YM-20261028` `3456e5e7` (2026-11-05); `an external public claim-informal-20261115` `6ca21d98` (2026-11-25); all org repos last pushed Nov 24-25 | Apache-2.0 for `YM`, `an external public claim-YM-20261028`, `an external public claim-YM-20261104`, `QCD`, `.github`; no license field for informal/QCD/chiral archive repos | **No change** | `FACT` |
| **Alpöge-Sussman** `ethanwsussman/Yang--Mills-LLM-experiment` | latest `3932084a` 2026-11-21T01:22:29Z; license none; 12,591 `.lean` files per report | **No license; cite only; do not copy** | **No change** | `FACT` |
| **Cohen**, "One phase or many?" + Other Mindset Long Table | `one-phase-or-many-v1.pdf` still HTTP 200, 431,886 bytes; Long Table YM page/API status "Open" | Cite Alexander Ross Cohen / Other Mindset | No new Cohen paper found; Long Table shows YM table "Open" | `FACT` |
| **humanise** `hairer/humanise-yang-mills` | latest `bd402a7a` 2026-12-02T22:00:56Z (merge PR #509); recent PRs #507/#508/#509 (Ch 4 density publication/editorial); Nov 30 commit restores generalized free-field construction in Appendix A | CC-BY-4.0 (`hairer/humanise-yang-mills`); PR #339 free-field control | report cited PR #339 (Nov 13); later editorial activity through Dec 2; no new claim on upstream `YangMills.constructed` | `FACT` |
| **Armstrong** `scottnarmstrong/yang-mills-informalization`, `balaban-lean` | latest `86d5be31` 2026-11-17T14:40:38Z; `balaban-lean` `493e9eb9` 2026-10-22T16:36:46Z | Apache-2.0 | No change | `FACT` |
| **Goldstein-Guevara** `marikgoldstein/qed3-mass-gap` | latest `ae798153` 2026-12-22T23:23:48Z; prior `6a4b6b0d` 22:45Z "Any fixed ratio of the couplings" | Apache-2.0 repo; paper Hexagon CC-BY-4.0 | No change after 23:23Z; still 3D abelian Higgs, not 4D | `FACT` |
| **Other tracked Lean/reduction repos** | `ColinBundschu/mass-gap` Apache-2.0 pushed 2026-09-26; `bharathsrivats/fisher-lorentz-formalization` Apache-2.0 pushed 2026-11-01; `AIdevsmartdata/yang-mills-lean-statement` latest Oct 25; `Agience/entroptics-mass-gap` Apache-2.0 pushed 2026-12-02 | Apache-2.0 each | No new changes in-window | `FACT` |
| **Zenodo** most-recent `"Yang-Mills"` query (10 items) | Newest relevant remains Yi Yu `25530047` (created 2026-12-22T19:17:53Z); in-window newest items are Hamzah/wormhole/Ricci-flow/other unrelated | Cite only where no license | No new relevant YM record after 25530047 | `FACT` |

---

## 2. `arhancanli/yang-mills-mass-gap` - rapid in-window updates (cite only; no license)

**FACT (git atom, README):** repo pushed `2026-12-23T04:40:35Z` at API check, then new commit at ~05:09Z; stars 0; license `null`; README says: "Work in progress... **the mass gap is NOT proved**. The problem is reduced to one open statement... proofs written with AI systems and read by internal AI referees only." Everything about the continuum is relative to an external public claim, "Continuum Yang-Mills theory" (15 Nov 2026).

**Commits observed (UTC):**
- `f4f328f7` 03:52:01Z - "Lean package for the whole implication, refereed; paper version 8; leads with referee reports" (`step-b/release/`).
- `ac313e25` 04:04:35Z - "Fifth referee report on the paper; reading of three claimed proofs; literature watch corrected".
- `0c79b243` 04:15:53Z - "Paper version 9: fifth referee report applied, credits updated".
- `bf2ce127` 04:26:52Z - "Obstruction to a coarse-variable form of the box test (flux sectors)".
- `c49e5d58` 04:36:40Z - "Counterexample to a volume-free response bound for the box test".
- `e63f2ac3` 04:40:33Z - "Exact split of the box number into a coarse and a fine part, with referee report; not an easier form".
- new ~05:09:07Z - "Response of the box test to local changes of the action, with two ref…" (sha not captured; logged subject only).

**README status (`QUOTE`/`CLAIMED`):**
- The whole implication is proved in Lean as an implication for SU(2), every SU(N), and every compact second-countable group: if for every large period the box of fixed physical size `R_0` passes the threshold-`0.058` test at infinitely many lattice spacings, then the continuum theory has a mass gap at least `0.07/R_0` and a unique vacuum on the reconstructed Hilbert space. "**The mass gap is not proved here.**"
- `step-b/release/`: 42 files, Lean 4.33.1 + pinned Mathlib, `./check.sh`; theorem `Wilson.mass_gap_of_test_058`; "All steps of the check passed, but not yet in one run from an empty folder"; facts about the construction are assumed as structure fields; "Nothing in Lean says that the space is larger than the vacuum line."
- Lattice `step-a/release/` passed clean check 22 Dec; threshold 1/46 (and 0.058 for `L ≥ 20`); in Lean the box test itself is proved only for `β ≤ 1/8832`.
- `0.058` test is open at weak coupling; transport statement for SU(2) open for `0 < d ≤ 0.2575`.

**New coarse-variable obstruction notes (`CLAIMED`, not independently replayed by us; internal AI referee only):**
1. **Contractible-loop coarse variables are blind to electric flux.** From `leads/referee_coarse/REPORT.md` (23 Dec, marked NOT REFEREED): for coarse variables built from contractible loops, every block size `l` and binning,
   `F ≥ -log p0`, `p0 = Z_{e=0}/Z = (1/8) Σ_{z∈Z2³} Z_z(L;(2L)³)/Z(L;(2L)³)`,
   so `Dc ≤ P + log p0`. In a small physical box flux sectors become degenerate `p0 → 1/8`, hence `F ≥ log 8 - o(1)` (MODEL). Toron/flat-connection modes also invisible; `F` expected to grow like `(3/2) log b + log log b` as `b→∞` (MODEL). Free scalar with linear block averages gives `F→0` like `K^-3` (CHECKED by their `free_field.py`); 2+1D Z2 gauge toy gives `F→log 4` at weak coupling (CHECKED by their `z2_gauge.py`).
2. **Counterexample to a volume-free response bound** (`leads/referee_response/REPORT.md`): metastable second phase gives `|log P' − log P| = C ε` with `C = Δ V_T`; 2D Ising weak-field check at `T=5` gives `ε_c = 7.1e-3` vs predicted `7.0e-3`, `C=92` vs `2m*V_T=97` (CHECKED by their `response_ising.py`). Exact identity claimed: for `S' = S + λ Σ e_x`, `dP/dλ = -(2<E>_T − <E>_2T)` (under their sign convention), reducing the claim to a density-difference bound.
3. **Exact split `P = Dc + F`** (`coarse/COARSE.md`, `coarse-weak/WEAK.md`): with slab block links at scale `l`, `F` is provably small relative to an external public claim's 15 Nov text (`h = C r l log²(R_0/l)`); with block links on the two slices only, expected but OPEN; contractible loops on the whole slice: false via item 1. Quote: "What this is worth for the core... bookkeeping, not progress on the gap."

**ASSESSMENT:** these are external candidate obstructions for coarse-variable-based routes (`BP_loc`, `H2`, stochastic localization/coarse-variable splits) and should be read by report exploitation/red-team slots. They do **not** provide an estimate for `E`, `H1`, `H2`, or `P`; they are unrefereed, AI-generated, and their scripts were not replayed here. Cite only; no licence file → do not copy files.

---

## 3. `anaxia-research/4Y-M` v5 activity (MIT; self-published, unrefereed)

- **FACT:** repo `pushed_at=2026-12-23T04:48:25Z`, license MIT, 7 stars. Commits: `21c21907` (03:12:47Z) "Global scales, stars up to 109/300, the metric obstruction and zero-f…"; `292f5a82` (03:12:47Z) "Axiom audit output with GlobalScales, StarSources, MetricObstruction …"; `900a0df5` (03:33:54Z) merge PR #379 "claude/project-thread-w2…".
- **QUOTE (README):** "This repository accompanies version 5 of Preprints 202611.1282 (21 December 2026)." It still terms the core bound `(P)` / endpoint condition `(E_D)` open-equivalent to `(A)`/`(R)`; tables list proved-from-(P) implications plus unresolved strips/D-rest etc. README is 137 KB; releases feed still newest tag `v5.3.0` (2026-11-14), not v4.37.0 as report table said (correction logged).
- **CLAIMED/UNREFEREED:** new metric obstruction: no bi-invariant metric on SU(2) beats chordal; every unaveraged seven-spin propagation coefficient `≥ ½A(2|β_W|) ≥ |β_W|/(2(1+√(1+β_W²)))`, threshold `β_m = 0.3690210… ≤ β⋆/(1−β⋆²/4) = 0.37307…` (`MetricObstruction.lean`); global bound `T*(β) ≤ C_G e^{ℓ(β)}` is not proved. Do not treat as proof; cite Deep Bhattacharjee et al., `anaxia-research/4Y-M` (MIT), Preprints 202611.1282 versions 4-5.

---

## 4. New post-cutoff repo leads (search `yang-mills in:name,description created:>2026-12-20`, 15 items; triage)

- `outside-context/{su3-ymqm-mass-gap, luscher-su2-glueball-gap, ymqm-continuum-mass-gap}` - MIT; paper + Arb 80-digit verifiers + Lean v4.36.0 arithmetic/combinatorial helper decls (12 audited, `0 sorry`); certified eigenvalue ordering/gaps for **three-matrix bosonic SU(2) Yang-Mills quantum mechanics / Lüscher zero-mode small-volume Hamiltonian**, not 4D continuum QFT. Adjacent/toy; potential cross-check only; credit authors/repo URL.
- `Ruwad-io/paper-yang-mills-chaos` - Apache-2.0; Sameh Mohamed (Ruwad); lower bound on topological entropy in **classical homogeneous SU(2) Yang-Mills mechanics**; Zenodo 25544263; not QFT, `NO-BEARING`.
- `xiaohuang-6/pc-141-ym-b17-so3-screening` - no license; self-contained proof claim for `SO(3)` strong-coupling fundamental screening (node YM-B17, threshold `β_*(d)=(10d)^{-128}`); unrefereed, cite-only; fixed-spacing strong coupling, not gap.
- `Musab-Banat/yang-mills-su2-lean4` - no license; README: "4D SU(2) Lattice Yang-Mills R2 Adversarial Audit... UNCOMPILED Lean 4.36.0 helper lemmas - does NOT prove Millennium Problem"; no bearing as proof.
- `zetareticula/{quark-notebooks, yang-mills-vortex}`, `TWildberger/jsp-000006-yang-mills-spec-exposition`, `Jehu-Lara/yang-mills`, `xiaohuang-6/pc-141-ym-d9-wilson-subsequence-audit` - Apache-2.0/no-license exposition or audit repos; log-only, `NO-BEARING` pending inspection.
- Known flood/mirrors unchanged: `wirkung-research/ym4d-all13` pushed 02:35:33Z Dec 23 (NOASSERTION); `PotterSkxawng/Yang-Mills-Swarm-Assault` mirror of the public repository pushed 04:27Z (not independent); `math-commons/sym` no license 02:16Z (4D N=1 SYM challenge, not pure YM).

---

## 5. Exact credits / licence lines

- **Shoal**, `shoal/yang-mills-mass-gap`, <https://shoal.club/shoal/yang-mills-mass-gap>, issues #941/#947/#948/#949, PRs #944/#945/#948/#949, main `ceaa667`, jobs #106802/#106803, maintainer log #58. Cite Shoal.
- **an external public claim** Yang-Mills packages, `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (`submissions/openai-20261028/submission`), `an external public claim-YM-20261028` `3456e5e7`, `an external public claim-informal-20261115` `6ca21d98`; Apache-2.0 where stated; keep LICENSE/NOTICE/THIRD_PARTY.
- **L. Alpöge and E. Sussman**, `ethanwsussman/Yang--Mills-LLM-experiment` (`3932084a`), **no license file; cite only, do not copy**.
- **A. R. Cohen**, "One phase or many?" (`othermindset.com/papers/one-phase-or-many-v1.pdf`) and Other Mindset Long Table Yang-Mills table.
- **M. Hairer et al.**, `hairer/humanise-yang-mills` (CC-BY-4.0), PR #339, #507-#509, commits through `bd402a7a`; **S. Armstrong**, `yang-mills-informalization` / `balaban-lean` (Apache-2.0).
- **M. Goldstein & A. Guevara**, `marikgoldstein/qed3-mass-gap` (Apache-2.0), Hexagon 2611.00321v2 / 2611.00369v2 (CC-BY-4.0).
- **arhancanli**, `arhancanli/yang-mills-mass-gap` (no license; AI-assisted, internal AI referees only; cite only), commits `f4f328f7`, `ac313e25`, `0c79b243`, `bf2ce127`, `c49e5d58`, `e63f2ac3`, latest ~05:09Z subject.
- **Deep Bhattacharjee et al.**, `anaxia-research/4Y-M` (MIT), Preprints 202611.1282 v4/v5, commits `21c21907`, `292f5a82`, `900a0df5`.
- New leads as listed in §4 with repos/authors/licences; **Yi Yu** Zenodo 25530047 (no license, unchanged).

## 6. OPEN / blockers
- **Shared `external_research/HANDOFF.md` not edited** (no shared-file edits rule); delta staged `HANDOFF_DELTA.md`. Integrator/report should merge it.
- `arhancanli` latest ~05:09Z commit sha and its content not captured; internal checks (`check_algebra.py`, `check_weak.py`, Ising script) not replayed here → `CLAIMED`. No licence → public text cites only.
- `anaxia-research/4Y-M` v5 remains unrefereed self-published with open core bound; not a 4D proof. Correction to report release note: newest GitHub release tag is `v5.3.0` (2026-11-14); repo now has post-v5 code commits, not README-only.
- Shoal maintainer job failures are upstream API-key/model configuration issues (`claude-haiku-5-5`), not a Lean verdict; PR #948 still awaits review.
- `OPEN` mathematics unchanged: `E`, `(H1)`, `(H2)`, `P` receive no new external estimate from this watch.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
