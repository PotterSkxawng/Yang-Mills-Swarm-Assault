# External Research Synthesis: Yang-Mills Existence and Mass Gap

Snapshot: 2026-12-23 ~18:30 UTC. Scope: external repos, Lean artifacts, papers, preprints, community trackers and datasets relevant to the 4D SU(2) Wilson Yang-Mills programme. Every item below is classified by what was actually checked: **independently replayed**, **source-level audit**, or **Cite only (not verified)**.

## 1. Bottom line

- No external artifact examined proves the 4D SU(2) Wilson mass gap, continuum existence, or uniqueness. The strongest external formal artifact (the an external public claim October Lean package) explicitly excludes mass gap and uniqueness and is subsequential only.
- Two external results have substantial, independently checked certificate layers: the SU(3) plaquette interval at fixed coupling (Yi Yu, 2026) and a 4D SU(3) disproof of non-Abelian Griffiths inequalities (Tanaka, 2026). Neither is a 4D SU(2) result.
- Licensed Lean libraries for 3D abelian Higgs (subsequential), strong-coupling area law/clustering, and a partial SU(2) spectral/representation library are real and reusable as templates, but none establishes the 4D continuum gap.
- A widely mirrored full-claim Lean repository ("mass gap from finite tori") is conditionally structured: its own README states the first coupling strip beyond β = 0.3626 is not proved and that one orbit bound is the single unresolved input to its main corollary. Treat the headline claim as unsupported.
- New in-wave items are 3D SU(2) lattice gauge preprints (Yates, CC-BY-4.0) and restricted, all-rights-reserved deposits with no accessible files (Masic). Neither changes the 4D SU(2) verdict.

## 2. Verified external artifacts

| Item | Identifier / pin | Licence | Verification depth | What it does and does not support |
|---|---|---|---|---|
| an external public claim October Lean development | `yang-mills-group/an external public claim-YM-20261028` @ `3456e5e75cf8d4cd558955a5c7638fba2d68f464` (package also in `yang-mills-group/YM` @ `319ecd5…`) | Apache-2.0 | Source-level audit: 9,507/9,507 manifest hashes match; 9,477 Lean files, 987,594 lines, zero `axiom`, sole `sorry` at reference stub `Challenge.lean:6`, 50 non-tactic `admit` fields, import closures separate `Solution` from `Challenge`; kernel build not replayed locally | Every closed matrix subgroup with nonabelian simple Lie algebra along increasing volume sequences has a subsequence continuum hierarchy with Wilson origin, Wightman reconstruction, all-orders OPE and trace non-freeness test. **No positive mass gap, no uniqueness, no full continuum limit.** Two documentation defects: stale hash for `PublicTheory.lean` in `verified-sources.sha256`/`joint-check.log`, and mixed log generations (13 vs 17 headlines). |
| 3D scalar QED / abelian Higgs mass gap | `marikgoldstein/qed3-mass-gap` @ `ae798153b56caf21b5efdfac843fa8aeece07744`; companion Hexagon papers `2611.00321v2`, `2611.00369v2` (CC-BY-4.0) | Apache-2.0 | Source-level audit: 396 Lean files, 194,254 lines, zero prohibited tokens, `mainThmK` present with no hypotheses; 28 reused Balaban files hash-identical to `scottnarmstrong/balaban-lean` @ `493e9eb9`; kernel build not replayed | Deep-Higgs-phase **3D** scalar-QED subsequential mass gap. Not pure Yang-Mills, not 4D, no gap size, not unique. |
| Strong-coupling area law / clustering | `bharathsrivats/fisher-lorentz-formalization` @ `43ed001196379b1a9421e77cdb03144209210a5a` | Apache-2.0 | Source-level audit: 41 Lean files, 5,988 lines, zero prohibited tokens, standard-axiom gate | Fixed-lattice Wilson area law and exponential clustering for strong coupling `4(d−1)|β_W| < 1` (1/12 in 4D). Not a transfer-matrix gap, not continuum. README "664 theorems" is wrong; source has ~303 theorem/lemma tokens. |
| Partial SU(2) spectral/representation Lean library | `ColinBundschu/mass-gap` @ `9a93f328885f0c6336bd3552e497f731bf07ec54`; DOI `10.5281/zenodo.22018060` | Apache-2.0 | Source-level audit: 289 files, 493,190 lines, zero prohibited tokens; partial kernel replay: `MassGap.Weylchar` closure built from source, four theorems printed with no axioms; full 493k-line build and `AxiomCheck` open (12/146 jobs before host load stop) | Author states uniform volume/representation gap and weak-coupling continuum are **not complete**; not publication-ready. |
| 4D SU(3) plaquette interval at β=6 | Yi Yu, Zenodo `10.5281/zenodo.25530047` | package deposited; check licence in record before reuse | Independently audited: 244 PASS / 0 FAIL on archive, 16 certificates, manifests, exact interval nesting; 10/10 non-conditional checker jobs replayed (6 cubic, 2 baseline, 2 skew); conditional jobs not replayed | Unconditional interval `[0.262983…, 0.721948…]` for all translation-invariant infinite-volume SU(3) Wilson Gibbs states at fixed β=6, λ=3/2; narrower `[0.189877…, 0.725239…]` with link positivity; conditional theorem `[0.428520…, 0.638572…]` with state-class nonemptiness not established. **Not SU(2), not continuum, not mass gap.** Checkers verify rational dual arithmetic only; hand proofs of loop equations/reflection positivity and β-Lipschitz transfer are outside the certificate layer. |
| 4D SU(3) disproof of non-Abelian Griffiths inequalities | T. Tanaka, Hexagon `2612.04204v1`; Lean source `tomato414941/truth-mines` @ `cb35aea8a2a25887671714e399bb1ad3704d13ca` | CC-BY-4.0 paper; repo licence per repository | Geometry replay PASS (simple closed 62-link loop, 56 plaquettes, boundary check); source-level Lean audit, 8 files, 6,672 lines, zero axiom/sorry, kernel not rebuilt | Explicit periodic-torus loop with leading `⟨u(U_γ)⟩ = −β^56/(9·18^56) + O_M(β^57)` for M ≥ 63. Finite-volume SU(3); red-team guard against any use of nonabelian Griffiths inequalities. |
| 4D Z₂ heat-bath Knabe bounds | Whetstone Math, Hexagon `2612.05612v1`; repo `outside-context/z2-4d-heatbath-knabe` @ `569e2bb6` | CC-BY-4.0 paper; MIT repo | Independent replay: 24/24 checksums OK; `scripts/verify.py` 6/6 PASS under Python 3.12 + python-flint 0.9.0; erratum: `python-flint>=0.6.0` too low, 0.6.0 crashes on `left_shift` | 4D Z₂ heat-bath spectral gap bounds (`Δ_HB ≥ 167/5000` on `[0,1/5]`, etc.) and obstructions (`K_rect<0` on `[1/4,1)`). Heat-bath gap only; not physical/SU(2) mass gap. |
| 4D SU(N) weak-coupling axial correlation length | T. Tanaka, Hexagon `2612.05597v1`; Lean at `truth-mines` @ `f491d4c0…` | CC-BY-4.0 | Source-level only, not rebuilt | Divergence `M_μ ≤ K_N β^(−1/384)(log β)^(35/32)`, supremum → 0; periodic weak-coupling axial real-trace plaquette correlator. Not mass gap or full continuum. |
| 2D LSI for all compact groups | Y. R. Pei, Hexagon `2612.05159v1`; DOI `10.5281/zenodo.24122261` | CC-BY-4.0 | Primary abstract/title; no independent replay | 2D torus log-Sobolev inequality for all compact connected G and positive C¹ class weights; 2D only. |
| 3D SU(2) Wilson all-coupling results | Francescato, Hexagon `2612.00919v3`, `2612.03348v2` | CC-BY-4.0 | Cite only (self-described arithmetic/implementation hypotheses) | 3D transfer-matrix gap, unique periodic limit in dyadic windows, area law for `0<β≤1.80`; not 4D. |
| 3D + anisotropic / twisted / mixed results | Misumi `2612.00849`; Shen `2611.39042`; Piazza-Shen `2610.35286`; Nissim `2510.22788`; Grover `2611.07400`; Shabir-Gunara-Faizal `2612.30552` | per arXiv record | Cite only | Adjacent dimensions, conditional theorems, or method lineage (purity bootstrap, LSI, transfer). Not 4D SU(2) mass gap. |
| "Proof of the Yang-Mills mass gap from finite tori" | `anaxia-research/4Y-M` @ `6cc48089cedaf719cde2911d0058bbf42b922460`; paper DOI `10.20944/preprints202611.1282.v5` (v4 DOI registered, CC-BY-4.0; v5 DOI unconfirmed) | MIT (repo); paper CC-BY-4.0 | Source-level partial check of README and key files: zero `axiom`/`sorry`/`admit` tokens under `YangMills/`; headline theorem `OneBox.gap_of_pressure` is abstract and conditional on pressure hypotheses; kernel build not replayed | README itself states: "the first strip beyond β = 0.3626 is not proved" and the orbit bound is "the one input of the main corollary"; `D^rest` is "not bounded". Therefore no unconditional 4D SU(2) continuum gap theorem is established. |
| 3D SU(2) weak-field/Hessian preprints (new in wave) | B. Yates, Zenodo `25556498/25556499`, `25558084/25558085`, `25562169/25562170`, `25565710/25565711` | CC-BY-4.0 | Files downloaded with matching MD5 manifest; full line-locked review pending | 3D SU(2) lattice fields: second Hessian eigenvalue controls curvature up to sharp log; cost of unstable directions for heat bath; curvature non-concentration under weak force. Adjacent 3D analysis, not 4D mass gap. |
| an external public claim Haldane gap / purity lineage | an external public claim Haldane gap (Sept 24, 2026); Grover `2611.07400` | per source | Cite only | Purity bootstrap methodology; not Yang-Mills. |

## 3. New in-wave deltas (December 23)

- arXiv fresh sweep (math-ph, Yang-Mills title, lattice Yang-Mills, mass gap): no new pure 4D Yang-Mills mass-gap or existence paper after `2612.30552v1` (Dec 18, conditional) through 18:18 UTC Dec 23.
- Zenodo: four new Brandon Yates 3D SU(2) lattice preprints (CC-BY-4.0, 07:17-12:11 UTC, MD5s match); three restricted Paul Masic deposits on a D4-lattice SU(2) construction (`25568007/25568008`, `25572772/25572773`, 13:32 and 15:38 UTC) have **no files, no licence, all rights reserved** - not verifiable, log-only; Andrei Ursachi deposits (`25573538`, `25574929`, `25575246`, CC-BY-4.0) are self-described as leaving the positive estimate and continuum identification open - not evidence.
- rStation still 20 AI-generated preprints, no new entry; Clay page still "Unsolved"; KITP statement still "November 25, 2026 Update".
- Community/verifier delta: Shoal map unchanged (construction 17/21, statement 15/16, ladder 3/4, conditional 1/1, claims 2/3); no new proof verdict.

## 4. Credits and licences

- **an external public claim**, `yang-mills-group/an external public claim-YM-20261028` and `yang-mills-group/YM` - Apache-2.0, pins above. Credit only; no unlicensed material copied.
- **Marik Goldstein, Alfredo Guevara, Scott Armstrong**, `marikgoldstein/qed3-mass-gap` and `scottnarmstrong/balaban-lean` - Apache-2.0; Hexagon `2611.00321v2`, `2611.00369v2` - CC-BY-4.0.
- **Bharath G. Srivats**, `bharathsrivats/fisher-lorentz-formalization` - Apache-2.0.
- **Colin Bundschu**, `ColinBundschu/mass-gap` - Apache-2.0; Zenodo DOI `10.5281/zenodo.22018060`.
- **Martin Hairer and contributors**, `hairer/humanise-yang-mills` - CC-BY-4.0 original; imported Lean retains upstream licence.
- **Scott Armstrong / contributors**, `scottnarmstrong/yang-mills-informalization` - Apache-2.0 (outline only, nonclaiming).
- **Yi Yu**, Zenodo `10.5281/zenodo.25530047` - package; verify record licence before reuse.
- **Toru Tanaka**, Hexagon `2612.04204v1`, `2612.05597v1` - CC-BY-4.0; Lean repo `tomato414941/truth-mines`.
- **Whetstone Math**, Hexagon `2612.05612v1`; repo `outside-context/z2-4d-heatbath-knabe` - CC-BY-4.0 paper, MIT repo.
- **Yan Ru Pei**, Hexagon `2612.05159v1`; Zenodo `10.5281/zenodo.24122261` - CC-BY-4.0.
- **Brandon Yates**, Zenodo records above - CC-BY-4.0.
- **Deep Bhattacharjee et al.**, `anaxia-research/4Y-M` - MIT repo; paper CC-BY-4.0 (v4 registered).
- **Unlicensed / restricted - cite only, never copy**: `Alpoge-Sussman` `ethanwsussman/Yang--Mills-LLM-experiment` (no licence), `arhancanli/yang-mills-mass-gap` (no licence), an external public claim informal November repos (no licence), `math-commons/sym` (no licence), `wirkung-research/ym4d-all13` (PolyForm-NC-1.0.0 with No-an external system addendum), Masic restricted deposits (all rights reserved, no files).
- **Shoal tracker**, **rStation**, **Other Mindset**, **Hexagon**: secondary/AI-generated sources; cite as trackers or self-claimed preprints, not as established results.

## 5. What may not be cited as support

- Do not cite an external public claim October/November Lean packages as a mass-gap proof or as a unique infinite-volume continuum limit.
- Do not cite the 3D scalar-QED, 3D SU(2), 2D LSI, 4D Z₂ or 4D SU(3) results as 4D SU(2) Wilson theorems.
- Do not cite Yi Yu as SU(2), existence, uniqueness, continuum or mass-gap evidence; do not cite the conditional interval as unconditional.
- Do not quote "664 theorems" for the area-law Lean repo; use ~303 theorem/lemma tokens unless the author corrects it.
- Do not cite the finite-tori Lean repository as an unconditional 4D mass-gap proof; its own README leaves the strip beyond β = 0.3626 unproved.
- Do not cite rStation's 20 preprints, the restricted D4 deposits, or the Ursachi notes as verified results.
- Do not cite non-Abelian Griffiths inequalities as valid for 4D SU(3) (and check any SU(2) use separately); Tanaka's counterexample is finite-volume SU(3).

## 6. Recommendations for the next wave

1. **Kernel-replay queue, highest value first.** (a) Build `anaxia-research/4Y-M` at `6cc48089` with Lean v4.33.0 (MIT) and run `Axioms.lean`; independently test whether any theorem instantiates the unproved orbit bound or the `D^rest` bound - kill test: one unmet hypothesis or one axiom/sorry in a headline theorem. (b) Finish `ColinBundschu/mass-gap` full build + `AxiomCheck.lean` (Lean v4.32.2 installed locally, zero external packages; ~493k lines; requires a quiet host or bounded CI). (c) Add Lean v4.33.0 / v4.35.0-rc2 caches to replay the area-law repo and the 3D scalar-QED repo and check their `#print axioms`. (d) an external public claim replay needs Lean 4.32.0 + Mathlib rev `81a5d257…` + 9 external repos; treat as a separate, budgeted job, and first fix/explain the stale `PublicTheory.lean` hash record.
2. **Red-team the full-claim 4Y-M paper.** Line-lock the orbit bound (A), the first-strip range β ∈ (0.3626, 0.600203], and the "one input" claim; check whether the paper proves the orbit bound outside Lean. If not, label the paper as an explicit conditional reduction, not a proof. Track v5 DOI registration and any new version.
3. **Yates 3D preprints (CC-BY-4.0).** Extract and line-lock the four constants/exponents; run the supplied scripts; test whether any argument extends from 3D ℤ³ to 4D ℤ⁴ (the Hessian/force structure is dimension-sensitive). Kill test: any step using d=3-specific Sobolev/compactness constants.
4. **Yi Yu SU(3) transfer template.** Finish conditional verify jobs 26-33 and hand-audit Lemmas 10/11 (L0 extents, K constant). If a genuine SU(2) moment certificate ever appears, reuse the certificate format; do not promote the current SU(3) interval beyond its scope.
5. **Finish the missing external tracks.** Monitor/credit/continuity, deep source verification and cross-wave opening scouting produced no deliverable at snapshot; fold them into the three active tracks or reassign in the next wave. Require a line-locked verdict with URL/commit/DOI/licence before counting any of them.
6. **Watchlist, low priority.** Shoal needs authenticated access for its census rerun; rStation 20 preprints remain self-claimed; arXiv/Zenodo sweep once per wave is sufficient. Ignore restricted/no-file deposits until accessible with a clear licence.

## 7. Evidence limits

- This synthesis integrates primary evidence recorded in the shared external research handoff through 2026-12-23 ~18:30 UTC plus in-wave source fetches; it does not re-run Lean kernel builds or network fetches itself.
- Source-level audits establish token counts, statement shapes, pins and manifest consistency, not mathematical truth.
- Independent replays were performed for: Yi Yu certificate layer (non-conditional), Tanaka loop geometry, Z₂ heat-bath scripts, and the GF(2) torus count. Everything else is source-level audit or cite-only as labelled.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
