# Lean Statement Fidelity: WP0, Public Docs, and External Formalizations

**Snapshot:** 2026-12-23 (live-tree snapshot; public showcase was being updated during the audit).
**Scope:** statement-fidelity audit of the public Lean tree, public documentation, the draft WP0 challenge, and external Yang-Mills Lean statements against the Clay/Jaffe-Witten target. No public repository file was edited.
**Labels:** `PROVED` (finite static/text/rational facts and counterexamples stated below), `PROVED-CONDITIONAL` (inherited conditional chains), `QUOTE`/`FACT` for external source statements. No actual 4D SU(2) Wilson theorem is proved or claimed here; Clay remains `OPEN`.

## 0. Verdict

1. **Certified audit:** pure-stdlib read-only script run: **41 PASS / 0 FAIL**. Snapshot census of the public Lean tree: **101 files, 30,441 lines, 1,287,940 bytes**, 33 module directories plus two root Lean modules. Declarations (top-level textual scan): **907 theorem, 792 lemma, 464 def, 62 structure, 54 abbrev, 2 class, 2 inductive, 1 instance**.
2. **Token/axiom gate (static):** **3 code `sorry` occurrences in 2 files** - `lean/YM/ChallengeV02/YMChallengeV02.lean:625` (the draft target) and `lean/YM/report/Target.lean:57,75` (isolated placeholders). **0** code-level `axiom`, `admit`, `native_decide`, `implemented_by`, `extern`, or `unsafe`; **0** absolute-path or session-ID hits in Lean sources. Static checks are not a kernel replay; only the inherited report kernel logs are cited, not rerun here.
3. **No public Lean theorem proves or implies WP0/Clay.** The only declarations naming the target are the draft `ChallengeV02` target (one `sorry`) and definitions/interfaces; every clean theorem is rational, finite-algebra, abstract-semigroup, or explicitly conditional. External packages still fail at least one WP0 clause: the report statement-fidelity matrix **M1-M12** (WP0 vs an external public claim Oct/Nov, Alpöge-Sussman, Shoal, rStation, Cohen) and **C1-C6** (consumer-chain mismatches) remain in force; no external statement matches WP0.
4. **report statement census (point-in-time):** 275 report report files were present at the final audit snapshot. A positive-claim grep for "Clay solved/resolved" or "proof of the mass gap" (excluding lines carrying `OPEN`/`unsolved`/`not`/`no`/`remains`/`without`) returned **0 hits** over those reports (44 raw matches were all negation-qualified disclaimers). All actual 4D Wilson targets remain `OPEN`.
5. **Unresolved public-doc mismatches D1-D6** and **Lean interface/statement defects P1-P11** are listed below with exact locators and patches. The README report count was updated from 148 to 183 while this audit ran; the final snapshot count matches (183 reports, 184 markdown files including `INDEX.md`/`README.md`, 0 missing index links), so it is not an open mismatch.
6. **Primary new statement-fidelity mismatch:** `lean/YM/earlier report/Core.lean` and its report state the **legacy report** optimizer threshold `K₁* = n₀(1−a)²/[16(1+a)]` (38 theorems, axiom-audit file covers all 38 theorem names). The sharp `/4` threshold `K₁* = n₀(1−a)²/[4(1+a)]` supersedes it (an earlier working report, an earlier working report). Exact check at `n₀=2,a=0`: legacy `1/8`, sharp `1/2` (factor 4). The Lean file is algebraically correct for the legacy objective but must not be cited as the sharp closure.

## 1. Certified computation

The audit script strips nested Lean comments and strings while preserving line numbers, hashes every public Lean file (SHA-256 manifest, 101 entries), scans declarations/tokens/docs anchors, checks exact rational identities with `fractions.Fraction`, and scans the live report reports. It reads the repository only and is deterministic. Reproduce from the repository root:

```sh
python3 agents-or-campaign-audit/audit.py > audit.log   # script retained in campaign workspace; 41 PASS / 0 FAIL
```

Exact rational checks include: `K1star_legacy(n₀=2,a=0) = 2·1/(16) = 1/8`, `K1star_sharp = 2·1/(4) = 1/2`, and `sharp = 4 × legacy`. Text anchors checked include every locator in §2-§3 below. Earlier inherited constants checked: `C_* = 1708/25`, `s_* = 2/137`, `q_max = 3416/3425`, `log(3425/3416) ≈ 0.0026312` (`PROVED` rational identities, consistent with `report/351/377/417`).

**Limit:** static audit only; it does not re-elaborate Mathlib-dependent Lean files or re-run `#print axioms`. The inherited kernel results (report rational core 63 theorems standard axioms; earlier report 38 theorems with `AxiomAudit.lean` covering all 38 names, no missing/extra entries) are file-level verified, not recompiled here.

## 2. Public Lean tree and WP0/Clay statement fidelity

| Item | Certified state | Label |
| --- | --- | --- |
| Public Lean file/line/byte count | 101 / 30,441 / 1,287,940; 33 module dirs + `Test.lean`, `W36Cavalry.lean` | `PROVED` finite scan |
| Banned code tokens | 3 `sorry` in 2 files (`ChallengeV02:625`, `report/Target:57,75`); 0 `axiom`/`admit`/`native_decide`/`implemented_by`/`extern` | `PROVED` finite scan |
| Code `unsafe` / absolute path or session ID in Lean | 0 / 0 | `PROVED` finite scan |
| earlier report core | 38 theorems; imports `YM.report.SDPIGramUpgrades`; `AxiomAudit.lean` covers all 38 names, 0 missing, 0 extra | `PROVED` static; kernel inherited |
| Draft WP0 `ChallengeV02` | one target `sorry` at line 625; `YangMillsTarget` conjoins `HasMassGap`, `IsNontrivial`, `StressTensorData`; Omits OS-Wightman bridge, AF/OPE/trace anomaly, full OS conjunction, group (only Lie algebra) and `su(2)`/`su(3)` instances | `PROVED` textual |
| External statements vs WP0 | report M1-M12 / C1-C6: no external statement matches WP0; an external public claim Oct/Nov no gap/uniqueness; Alpöge-Sussman SU(2), subsequential, one observable, no gap, no licence (cite only); Shoal not a proof; rStation fixed-spacing strong coupling, no continuum; Cohen one-phase not a gap proof | `QUOTE`/`FACT` |
| report reports (275 at snapshot) | 0 positive Clay/mass-gap overclaim grep hits; all actual 4D Wilson targets labelled `OPEN` | `PROVED` grep snapshot |

### Internal Lean statement defects (inherited, still present in public tree)

- **I1 `report/Definitions.lean:98-111` (`CompactSimpleGroup`):** class combines group/topology/measure/compact/T2/Borel/second-countable and a faithful unitary representation, but contains no `ConnectedSpace`, Lie, or simple-algebra field (audit source check). Counterexample `PROVED`: `G = U(1)` with `N=1`, `rep(z)=z` satisfies every field, as do finite abelian groups in a faithful regular unitary representation. Theorems under this class are not Clay-scope. Also `HasMassGapWitness` omits `v ∈ Ω⊥` from its type (inherited L-1).
- **I2 `report/SpectralCertificate.lean:173-175` (`DeltaPerp`):** `sSup {m | SpectralGapAt S m}` has no `BddAbove`/`WithTop`; for `E=ℝ`, `S.U t = id`, `Ω=1`, every `m>0` satisfies `SpectralGapAt`, the set is unbounded, Mathlib `sSup` returns `0`, so `Theorem_10_18_statement` `(d) ↔ (e)` is false as stated. (`PROVED` counterexample from inherited audited H-2; source anchor re-checked.)
- **I3 `report/Target.lean:29-30` + `Endgame.lean:41-72` (`HasLimitBridge`):** `HasLimitBridge T := ∃ D : TuningLimitData, D.tuning = T`; `lat`/`latLim` are unconstrained, so `H=ℂ`, `evolve=1`, `lat=latLim=0` inhabits it for every `T` (inherited machine-checked H-1). It is not a substantive Wilson-limit bridge.
- **I4 `earlier report/Core.lean:27,358,418,477`:** legacy `/16` threshold as in item 6 of §0; header lines 7-8 cite non-public paths `lean/YM/report/SDPIGram.lean` and `lean/YM/report/SDPIGramUpgrades.lean` instead of public `report/SDPIGram.lean` and `report/SDPIGramUpgrades.lean`; line 13 has literal `earlier working reports`.
- **I5 `ChallengeV02/YMChallengeV02.lean`:** draft target has one `sorry`; `OSAxioms` is not conjoined with `YangMillsTarget`; short-distance AF/OPE/trace anomaly absent (deferred); Lie-algebra-only group encoding; fidelity matrix not frozen.

## 3. Exact public-doc mismatch ledger and patches

| ID | File / locator (snapshot) | Current text/fact | Exact mismatch | Proposed patch | Label |
| --- | --- | --- | --- | --- | --- |
| **D1** | `OPEN_PROBLEMS.md` item 8, lines 39-41 | asks `R_coh ≤ C n'^2` | raw `n'^2` coherence is dead; exact product-Gaussian `R_coh=(2/3)n'^3`; STATUS/RESULTS use `n'^3` + weighted `(W)`/`M2` | replace with `R_coh ≤ C n'^3` plus uniform fibre margin `α_D ≤ a_0` (weighted `(W)`/`M2`); keep `β ≤ 1+K₀/n` | `PROVED` textual |
| **D2** | `docs/GLOSSARY.md` line 67 | "diagonal coherence `R_coh <= C n'^2`" | same stale target as D1 | `R_coh <= C n'^3` plus fibre margin `alpha_D <= a_0`; mark raw `n'^2` dead | `PROVED` textual |
| **D3** | `OPEN_PROBLEMS.md` item 19, lines 72-74 | windows "stop near `0.36`"; "G2-rest remains unproved at `β_W = 0.4` or `0.5`" | STATUS: conditional star/flow reaches `0.3637`, hybrid `(G2-rest)` reaches `0.539` with brackets; ERRATA: G2-rest at 0.4/0.5 not unconditional, Round-3 conditional residual caps `0.009446`/`0.009578`; full FVC `<0.001837` | use current STATUS/ERRATA numbers and distinguish conditional hybrid 0.539 from unconditional 0.4/0.5 | `PROVED` textual |
| **D4** | `docs/FORMALIZATION.md` line 27 (and line 83) | "The source files avoid `sorry`, custom `axiom` declarations, and `native_decide`." | public tree has 3 code `sorry`s in 2 files (`ChallengeV02:625`, `report/Target:57,75`) | qualify: all proved modules avoid them; list the three intentional placeholders and state none is a proof | `PROVED` finite scan |
| **D5** | `docs/FORMALIZATION.md` line 7 and module map lines 63-72 | says 101 files "across 33 module groups"; table omits `earlier report` | actual 101 files, 33 module directories + 2 root modules; `earlier report` is a public module group absent from table | state 33 dirs + 2 root modules; add `earlier report` row labelled legacy report `/16` scale, superseded by sharp `/4` (not a Wilson estimate) | `PROVED` textual |
| **D6** | `TARGET.md` line 122 (private campaign root) | "No Lean challenge exists yet" | draft `ChallengeV02` exists, `DRAFT, NOT FROZEN`, one target `sorry` | "WP0 v0.1 checklist open; v0.2 draft exists, not frozen/signed-off, one target sorry" | `PROVED` textual |

### Exact patch blocks

**D1 - `OPEN_PROBLEMS.md` item 8:**
```
8. **SDPI `(M1)/(M2)`.** Prove the all-`f` bound `β ≤ 1 + K₀ / n` and the sharp coherence target
   `R_coh ≤ C n'^3` together with a uniform fibre margin `α_D = ‖D_block^{-1}‖ ≤ a_0`
   (equivalently weighted `(W)` / `M2` with sharp fibre factors) for Wilson and for every
   intermediate non-Wilson tower law. Raw `R_coh ≤ C n'^2` is dead: the exact product-Gaussian
   value is `(2/3) n'^3`.
```

**D2 - `docs/GLOSSARY.md` lines 65-68:**
```
- **SDPI and (M1)/(M2).** Strong data processing inequality reductions for the
  block law. Target bounds include the all-function coefficient bound
  `beta <= 1 + K_0 / n`, coherence `R_coh <= C n'^3` plus a uniform fibre margin
  `alpha_D <= a_0` (equivalently weighted `(W)` / `M2` with sharp fibre factors; raw
  `R_coh <= C n'^2` is dead); both remain open for Wilson and intermediate laws.
```

**D3 - `OPEN_PROBLEMS.md` item 19:**
```
19. **Strong-coupling ceiling.** Conditional star/flow bounds reach `β_W ≤ 0.3637` (template
    ceiling near `0.363724`), and a refined conditional hybrid `(G2-rest)` certificate reaches
    `β_W = 0.539` with exact interval brackets; full finite-volume confinement certificates stop
    below `β_W = 0.001837`. Local star/polymer methods cap near `0.38` against a crossover near
    `2.2`. Unconditional `G2-rest` at `β_W = 0.4` or `0.5` remains unproved; the Round-3
    conditional result needs the explicit residual caps `Z_res ≤ 0.009446` (β=0.4) or
    `≤ 0.009578` (β=0.5).
```

**D4 - `docs/FORMALIZATION.md` line 27:**
```
All proved modules avoid `sorry`, custom `axiom` declarations, and `native_decide`. Three
intentional `sorry` placeholders remain in two non-proved files: `lean/YM/ChallengeV02/YMChallengeV02.lean`
line 625 (draft target) and `lean/YM/report/Target.lean` lines 57 and 75 (isolated placeholders); none
is a proof. The
```

**D5 - `docs/FORMALIZATION.md` line 7 and module map:**
```
The workspace currently contains 101 Lean source files in 33 module directories plus two root
modules (`Test.lean`, `W36Cavalry.lean`).
```
Add row:
```
| Rational Gram-margin consumer (legacy report scale) | `earlier report` | 38-theorem rational dyadic-tower and margin-scale optimizer core; `K₁* = n₀(1−a)²/[16(1+a)]` is the report threshold superseded by the sharp `/4` threshold in report; not an actual-Wilson estimate |
```

**D6 - `TARGET.md` line 122:**
```
WP0 v0.1 checklist open; v0.2 draft Lean challenge `lean/YM/ChallengeV02/YMChallengeV02.lean`
exists, is NOT frozen, has one intentional target `sorry`, and is not fidelity-signed-off.
```

**Lean interface patch list (do not apply without a full rebuild):**
- `report/Definitions.lean`: rename `CompactSimpleGroup` to `CompactGroupWithFaithfulRep` or add connected/Lie/simple fields; add representation continuity/measurability; add `v ∈ Ω⊥` to `HasMassGapWitness`.
- `report/SpectralCertificate.lean`: fix `DeltaPerp` with `WithTop`/`ENNReal` or `BddAbove`; restrict `Theorem_10_18_statement` at unbounded endpoint; add `t_j ≤ b_{N_j,P}` to `NativeDecayTest` if claiming Definition 10.15.
- `report/Target.lean` / `Endgame.lean`: tie `lat`/`latLim` to `tuning.Zsys` and add nontriviality, or relabel `HasLimitBridge` as an abstract trivially satisfiable interface.
- `earlier report/Core.lean`: fix header paths to `report/SDPIGram.lean` and `report/SDPIGramUpgrades.lean`; mark `K1star` and its docstrings as the legacy report `/16` threshold, not sharp `/4`; add a separate kernel-checked sharp-`/4` module only if the public Lean tree is to cover report.
- `ChallengeV02/YMChallengeV02.lean`: keep out of the proved build/claim; replace the target `sorry` by a clearly named placeholder or obligation; later v0.4 must conjoin full OS axioms with Wightman target and add AF/OPE/trace anomaly, group instances, clustering bridge.

## 4. Statement-fidelity obstructions (`PROVED` static/text)

1. **Theorem (public-doc `sorry` inconsistency).** The claim "The source files avoid `sorry`" is false for the current public tree. Proof: finite comment/string-aware scan finds code `sorry` exactly at `ChallengeV02/YMChallengeV02.lean:625` and `report/Target.lean:57,75`, and no other code occurrences; these are 3 `sorry`s in 2 of 101 files. `PROVED` finite.
2. **Theorem (legacy vs sharp Gram-margin scale).** The public `earlier report` core solves the report objective with threshold `K₁*(n₀,a) = n₀(1−a)²/[16(1+a)]`, while report's sharp operator closure gives `K₁* = n₀(1−a)²/[4(1+a)]`. At `n₀=2,a=0` these are `1/8` and `1/2`; the sharp value is exactly 4× the legacy value. Proof: exact rational substitution; source anchors `earlier report/Core.lean:359`, `report/REPORT.md` §0 item 3, `report/REPORT.md` line 87. `PROVED` exact.
3. **Theorem (report class does not encode simple group).** `G=U(1)` with faithful `N=1` representation `z↦z` satisfies every field of `CompactSimpleGroup`; so do finite abelian groups in faithful regular unitary reps. The public interface therefore cannot by itself support Clay-scope citations. Proof: field-by-field check of the class declaration (`report/Definitions.lean:98-111`; no connected/Lie/simple field). `PROVED` counterexample.
4. **Counterexample (`DeltaPerp` endpoint).** Take `E=ℝ`, `S.U t = id`, `S.omega=1`. Then `Ω⊥={0}`, so `SpectralGapAt S m` holds for every `m>0`, the defining set is unbounded above, Mathlib `sSup` gives `0`, while `Theorem1018d S m` is true for every `m>0`; thus `(d) ↔ (e)` in `Theorem_10_18_statement` fails. (`PROVED` inherited proof, source anchors rechecked; no kernel rerun.)
5. **Counterexample (`HasLimitBridge` vacuity).** `TuningLimitData` permits `H=ℂ`, trivial semigroup `evolve t = 1`, `Test=ℂ`, `ψ=id`, `lat=latLim=0`; hence `HasLimitBridge T` holds for every `T` and cannot isolate the Wilson continuum-limit bridge. (`PROVED` inherited machine-checked witness; source anchors rechecked.)
6. **WP0 gap theorem (statement level).** Every public Lean declaration without `sorry` has type in rational/finite algebra, abstract Hilbert/semigroup interfaces, or explicit conditional hypotheses; none has type implying the Jaffe-Witten `YangMillsTarget`. The only declaration with that target is the draft `ChallengeV02` theorem containing `sorry`. External statements all fail at least one WP0 clause by report M1-M12. Therefore no public or external Lean artifact currently proves the Clay target. `PROVED` static/text statement-level verdict; actual mathematical `OPEN`.

## 5. Reproducibility, credits, open items

- **Reproduce:** run the pure-stdlib audit script in the campaign workspace; expected `SUMMARY PASS=41 FAIL=0`, exit 0; SHA-256 manifest of all 101 public Lean files is written alongside. No network used.
- **Files retained in campaign slot:** `audit.py`, `audit.log`, `public_lean_manifest.json`, `PATCHES.md`, `REPORT.md`.
- **Credits/licences:** an external public claim 2026 Yang-Mills Lean package `yang-mills-group/YM` pin `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0; no gap/uniqueness); Alpöge-Sussman `ethanwsussman/Yang--Mills-LLM-experiment` commit `3932084a` (no licence file; cite only, no copying); Shoal `shoal/yang-mills-mass-gap` issues #8/#11 and verification protocol; KITP statements 3/4; Goldstein-Guevara `marikgoldstein/qed3-mass-gap` (Apache-2.0; 3D, not 4D YM), `bharathsrivats/fisher-lorentz-formalization` (Apache-2.0; strong-coupling area law), `ColinBundschu/mass-gap` (Apache-2.0; in progress), `scottnarmstrong/yang-mills-informalization` (Apache-2.0), `hairer/humanise-yang-mills` PR #339 (CC-BY-4.0; free-field control), rStation preprints (AI-generated, no explicit licence; cite only, no replay committed), A. R. Cohen "One phase or many?" DOI `10.5281/zenodo.24614275` (CC-BY-4.0; no gap proof).
- **OPEN:** no kernel replay of Mathlib-dependent public Lean files in this audit; all actual 4D Wilson targets remain `OPEN`; Clay `OPEN`. Public docs/Lean patches above require the integrator's manual review and commit.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
