# Lean Core and Axiom CI - Clean-Room Re-Verification of Candidate Lean Cores

## Integrator card

- **Exact claims / labels:**
  - **PROVED (Lean kernel, fresh clean-room compile + full axiom audit + statement fidelity) - CERTIFIED (6 cores, 171 theorems):** two core formalizations with 36 and 42 theorems (rational tuned-box compression and principal-box arithmetic); two copies (canonical and public namespace rename) of a 23-theorem toron Ritz rational core; a 29-theorem fibre-margin rational core; a 41-theorem composite-split/capacity rational core. Every declared theorem has an explicit `#print axioms` line: only `propext`, `Classical.choice`, `Quot.sound` or no axioms; zero `sorryAx`, zero `native_decide`, zero custom axioms.
  - **PROVED (carried from the seed run at identical sha256; not recompiled here) - CARRIED_CERTIFIED (4 cores, 131 theorems):** 8-, 50-, 32- and 41-theorem rational/finite cores whose current source hash equals the seed PASS snapshot (unweighted multi-sheet count; Q8 character/wrapping; product-Gaussian coherence; finite moonshot trace/loop-moment).
  - **FAIL (statement fidelity; kernel and axioms PASS 36/36) - 1 core:** a 36-theorem coherence core kernel-checks `star4Rw 4 = 1048591/1572608` using the retracted old numerator `n'^6 + 15/256`; the corrected full-Gram 4-star law (negative cross term `-n'^3/4`) gives `R_w(4) = 1044495/1572608`. The report/CLAIM count "32 theorems" is also stale (current core declares 36).
  - **INCONCLUSIVE_TIMEOUT - 2 cores:** 53- and 34-theorem cores changed since the seed snapshot; single-file compiles hit the 240 s cap under host load 100-265 on 8 cores. No verdict claimed.
  - **NOT_RUN_HOST_BUDGET - 7 cores (changed or new since seed; NOT verified here):** 21-, 38-, 18-, 32-, 36-, 12- and 50-theorem cores; token audit PASS only (offline statement-fidelity manifests evaluate PASS for the 21-, 32- and 50-theorem cores but are not kernel certification).
  - **CARRIED_SEED_FAIL - 1 core:** a 6-theorem prototype, seed hash unchanged, kernel FAIL.
- **Scope:** finite rational/algebraic/combinatorial Lean cores only (product-Gaussian/model-class/testbed statements). No actual 4D SU(2) Wilson or Clay statement is proved or claimed; all actual-Wilson targets remain OPEN.
- **Constants / thresholds:** allowed axiom set `{propext, Classical.choice, Quot.sound}`; compile timeout 240 s; strictly one Lean process at a time, no lake build/cache/network; snapshot 21 candidate cores (plus 30 scratch probes and 1 support module); hash drift vs seed: 8 same, 10 modified, 3 new (13/21 non-identical); retracted vs corrected 4-star weighted value `1048591/1572608` vs `1044495/1572608`.
- **Files:** `CLAIM.md`, `REPORT.md`, `lean_core_ci.py`, `assemble_final.py`, `build_fidelity_manifest.py`, `fidelity_manifest.json`, `final_results.json`, `ci.log`, `CI_TABLE.md`.
- **One-line public summary:** A bounded, strictly sequential clean-room Lean 4 verification CI over 21 candidate cores re-certifies six cores (171 theorems) with full axiom coverage, exposes 13/21 hash drift from the stale seed run and a retracted 4-star constant still kernel-checked in one core, and records two host-budget timeouts plus seven un-rerun cores without overclaiming.
- **Opening exploited:** the previous wave's runnable Lean verification CI seed (19 candidate cores, snapshot 2026-12-23T20:42:39Z, no final report) whose verdicts are now stale: 10 seed candidates were modified, 1 was replaced by a new 29-theorem core, and 1 new 50-theorem core plus 1 public rename copy appeared.
- **Ledger item moved:** Lean-core verification sub-lane of the counterexample/obstruction sweep (stale-constant and scope-leak audit) with supporting constants/scope audit and delivery: stale seed snapshot -> fresh clean-room re-verification + drift table + concrete stale-constant erratum -> 6 freshly certified cores, 4 seed-carried certified cores, 1 fidelity kill, and an explicit unverified list (no silent pass).

## 1. Method

For each candidate core (`lean_core_ci.py`, pure Python 3 stdlib):

1. Inventory imports, namespace, declarations; sha256; compare with the seed snapshot.
2. Comment/string-aware token audit: `sorry`, `admit`, `native_decide`, `unsafe`, `partial`, `axiom` declaration, `opaque` declaration, `implemented_by`, `extern`.
3. Fresh clean-room copy under a per-core work directory (transitive local imports compiled first; only the pinned Lean 4.37.0-rc2 binary; no lake build). The candidate source is compiled once with an appended generated `#print axioms <full.name>` tail for every theorem/lemma, emitting its `.olean` in the same pass; compile exit 0 + olean presence = kernel PASS.
4. Axiom audit parsed from that compile: any axiom outside `{propext, Classical.choice, Quot.sound}` fails (catches `sorryAx`, `Lean.ofReduceBool`, `Lean.trustCompiler`).
5. Statement fidelity: manifest with literal normalized-signature regexes for headline theorems, namespace, theorem count, CLAIM/REPORT anchors, plus a retracted-constant check; automatic name-anchor citation ratio from origin CLAIM/REPORT.
6. Host budget: one Lean process at a time; two server restarts lost one in-flight checkpoint, so fresh results from the raw run log (one PASS pair and one timeout pair) were preserved and the completed cores were re-verified into the checkpoint; the run was then stopped under sustained host load >140 and unfinished changed/new cores are explicitly labelled, not assumed.

## 2. Results (21 current candidate cores)

| Candidate (topic / namespace tag) | sha256 (12) | Thms | Kernel | Axioms | Token | Fidelity | Seed drift | Verdict |
|---|---|---|---|---|---|---|---|---|
| tuned-box rational core (tuned-box namespace) | `eebbd2570b23` | 36 | PASS 106.86 s | PASS 36/36 | PASS | PASS | SAME | CERTIFIED |
| principal-box rational core (principal namespace) | `59b5eda237f5` | 42 | PASS 116.28 s | PASS 42/42 | PASS | PASS | SAME | CERTIFIED |
| toron Ritz core canonical | `930bfa9ff029` | 23 | PASS 51.18 s | PASS 23/23 | PASS | PASS | MODIFIED | CERTIFIED |
| toron Ritz core public rename | `e0709b6b074f` | 23 | PASS 87.22 s | PASS 23/23 | PASS | PASS | NEW | CERTIFIED |
| fibre-margin rational core | `81326ddd16ae` | 29 | PASS 135.33 s | PASS 29/29 | PASS | PASS | NEW | CERTIFIED |
| composite-split/capacity rational core | `6a83248aab14` | 41 | PASS 68.56 s | PASS 41/41 | PASS | PASS | SAME | CERTIFIED |
| unweighted multi-sheet count core | `c5dff50c48fb` | 8 | SEED PASS | PASS 8/8 | PASS | PASS | SAME | CARRIED_CERTIFIED |
| Q8 character/wrapping core | `1b2c3c90f4a6` | 50 | SEED PASS | PASS 50/50 | PASS | PASS | SAME | CARRIED_CERTIFIED |
| product-Gaussian coherence core | `d75cad4061fb` | 32 | SEED PASS | PASS 32/32 | PASS | PASS | SAME | CARRIED_CERTIFIED |
| moonshot finite trace/loop core | `878d21572279` | 41 | SEED PASS | PASS 41/41 | PASS | PASS | SAME | CARRIED_CERTIFIED |
| coherence SIG-PACK core | `954353a49cee` | 36 | PASS 127.62 s | PASS 36/36 | PASS | **FAIL** | MODIFIED | **FAIL [FIDELITY]** |
| rational transfer core (53 thms) | `93a4f4f3d73b` | 53 | TIMEOUT 240 s | blocked | PASS | UNMAPPED | MODIFIED | INCONCLUSIVE_TIMEOUT |
| finite SDPI core (34 thms) | `b0093a09bb50` | 34 | TIMEOUT 240 s | blocked | PASS | UNMAPPED | MODIFIED | INCONCLUSIVE_TIMEOUT |
| rational scheme/Wick/affine core (21 thms) | `7c58e0e41038` | 21 | NOT RUN | - | PASS | PASS offline | MODIFIED | NOT_RUN_HOST_BUDGET |
| finite core (38 thms) | `47ef073b7989` | 38 | NOT RUN | - | PASS | UNMAPPED | MODIFIED | NOT_RUN_HOST_BUDGET |
| finite core (18 thms) | `0c45e30a1b90` | 18 | NOT RUN | - | PASS | UNMAPPED | MODIFIED | NOT_RUN_HOST_BUDGET |
| rational boundary/CB1 core (32 thms) | `bdf219fc9ce6` | 32 | NOT RUN | - | PASS | PASS offline | MODIFIED | NOT_RUN_HOST_BUDGET |
| finite core (36 thms, principal namespace) | `9149900ae85c` | 36 | NOT RUN | - | PASS | UNMAPPED | MODIFIED | NOT_RUN_HOST_BUDGET |
| rational core (12 thms) | `fdfd0b2d5675` | 12 | NOT RUN | - | PASS | UNMAPPED | MODIFIED | NOT_RUN_HOST_BUDGET |
| hostile-seed moonshot core (50 thms) | `4ba61a4486a7` | 50 | NOT RUN | - | PASS | PASS offline | NEW | NOT_RUN_HOST_BUDGET |
| prototype (6 thms) | `718fe52d7f38` | 6 | SEED FAIL | blocked | PASS | UNMAPPED | SAME | CARRIED_SEED_FAIL |

Totals: CERTIFIED 6 (171 theorems fresh), CARRIED_CERTIFIED 4 (131 theorems, sha-identical), FAIL 1 (fidelity), INCONCLUSIVE_TIMEOUT 2, NOT_RUN_HOST_BUDGET 7, CARRIED_SEED_FAIL 1.

## 3. Findings

- **F1 (kill / erratum): retracted 4-star weighted value still kernel-checked in one core.** `def star4Rw` uses the old numerator `n'^6 + 15/256`; `star4Rw_four : star4Rw 4 = 1048591 / 1572608` compiles and is axiom-clean (36/36), so the arithmetic identity is true for that definition. But the corrected full-Gram 4-star law `R_w = (n'^6 - n'^3/4 + 15/256)/(n'^6 + 2n'^5 - n'^2/16)` recorded in the current campaign's coherence erratum gives `1044495/1572608` at `n'=4`; the old numerator omitted the negative cross term. The core must not be cited for the corrected value without repair; report/CLAIM "32 theorems" is stale (core declares 36, all 36 audited).
- **F2 (drift): seed verdicts stale for 13/21 current candidates.** 8 identical hashes, 10 modified, 3 new (including a renamed/replaced 29-theorem core and a public namespace-rename copy). Example: the replaced core changed from a seed-kernel-FAIL file to a new 29-theorem self-contained core (hash pinned in its report) that passes fresh kernel 29/29, axiom audit 29/29, and fidelity; a 571-line Mathlib-targeted core was reduced to a 183-line self-contained core with 21 theorems.
- **F3 (statement-fidelity errata on un-rerun/modified cores):** the 21-theorem core's report/CLAIM say "17 audited declarations" and its shipped audit log lists 17 names, while the current file declares 21 theorems (all 21 names appear in the report's section 2; manifest maps all 21 -> PASS offline); its CLAIM still says "Mathlib formalization" while the report states the final file imports nothing. A 29-theorem core's CLAIM names a deleted file and 21 axioms; its report is current and hashes match. The 36-theorem coherence core's reports say 32 theorems.
- **F4 (rename fidelity):** the public copy differs from its canonical core only by namespace rename plus the matching `#print axioms` tail; both compile PASS with identical 23-theorem axiom profile (20 axiom-free, 3 using standard axioms), and the public namespace contains no internal slot ID.
- **F5 (scope guard):** every fresh-certified core is finite rational/combinatorial/model-class algebra (exact `Rat`/`Nat`/`Int` identities, finite lists, Q8 character table, rational polynomials). None proves an actual 4D SU(2) Wilson or Clay statement; those targets remain OPEN.
- **F6 (token audit):** zero hits for `sorry`/`admit`/`native_decide`/`unsafe`/`partial`/custom `axiom`/`opaque`/`implemented_by`/`extern` in all 21 current candidate cores.

## 4. Reproduce / next step

Re-run fresh with one sequential Lean process per candidate (`lean_core_ci.py --timeout 240`), then `assemble_final.py`. Under normal host load the seed run compiled and audited 19 cores in ~20 min total; the two timeouts and seven un-rerun cores need one bounded queue slot when host load < 20. The only core-level kill delivered here is the stale-constant erratum (F1), which should be reissued with the corrected numerator/value and updated theorem count before public citation.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
