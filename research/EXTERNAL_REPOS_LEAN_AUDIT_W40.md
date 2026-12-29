# External repositories and Lean artifacts: fresh pin sweep, a README-only preprint update, and a cite-only finite-box obstruction audit

**Snapshot:** 2026-12-24 ~00:40Z (UTC). **Prepared by:** external repositories / Lean lane.

## Summary

- All 16 tracked external repository HEADs were unchanged at 23:59Z on 2026-12-23, including `anaxia-research/4Y-M` at `6cc48089cedaf719cde2911d0058bbf42b922460`.
- The open `4Y-M` pull request #385 moved its head to `e88e46301ae50b635bbb1979816c5ef4f4ba6466` (updated 21:47Z; base `6cc48089ce`). It changes only `README.md` and one figure; its own description says “No Lean files change.” New claims there (“rotated slab bound”, “twelve corollaries”, next title “The Yang-Mills Mass Gap at One Physical Scale”, closure counts 960 results / 2561 dependencies / 37 closure points) are not Lean-backed at the pull-request head. The merged-HEAD status remains the earlier audit: static-clean, exact rational `StarCert` arithmetic passes, `certificate_third` and `onebox_bound` are conditional, and the box certificate is not an unconditional Lean theorem.
- A freshly pushed small repository, `Jehu-Lara/yang-mills` at `02cace0710c6ee7e1ad8822c1f36bbca017e71de` (pushed 2026-12-23T19:24:34Z), was audited locally for source-level facts and arithmetic only. It has no licence file and is therefore cite-only; no source text was copied into this report or any public artifact.
- Its finite-box statement is a useful obstruction guard: for four-dimensional SU(2) lattice gauge theory on a periodic spatial cube of side `n` (Wilson weight, transfer matrix with time-like links integrated out), a spectral gap ratio `r` forces `1 − r ≤ ((1 + 4/β)^n − 1)/2` and `1 − r ≤ 4n/β`, hence a fixed-ratio gap needs `n ≥ (1 − r)β/4`. This is finite-box only: it says nothing about infinite volume at fixed `β`, the continuum limit, or the Clay problem, and the repository explicitly states no proof or disproof of the Yang-Mills mass gap is claimed, with no human review of its Lean proofs.
- New repository `mischa-thisness/PhysProof` (CC0-1.0, pushed 23:04Z) self-labels its Yang-Mills existence/mass-gap headlines `PP-0001`-`PP-0005` as `toy_model` and quarantines interacting 4D Yang-Mills behind explicit placeholders; it is not an importable input. Other new or pushed repositories (`Clay-Complete-Yang-Mills-III`, an unlicensed large Yang-Mills claim repository, `anaxia-research/anaxia`) were triaged from metadata/README only and not audited.

## 1. Tracked pins at 23:59Z (all unchanged)

`anaxia-research/4Y-M` `6cc48089ce`; `ColinBundschu/mass-gap` `9a93f32888`; `bharathsrivats/fisher-lorentz-formalization` `43ed001196`; `marikgoldstein/qed3-mass-gap` `ae798153b5`; `arhancanli/yang-mills-mass-gap` `f81981ce12`; `hairer/humanise-yang-mills` `bd402a7abc`; `scottnarmstrong/yang-mills-informalization` `86d5be312a`; `scottnarmstrong/balaban-lean` `493e9eb972`; `AIdevsmartdata/yang-mills-lean-statement` `c2bbe35a95`; `Agience/entroptics-mass-gap` `e1f389cc82`; `consensusframework/yang-mills-mass-gap` `cd862831c9`; `math-commons/sym` `ee6a34a4bd`; `umpolungfish/yang-mills-lean4` `2cf13466d9`; `wirkung-research/ym4d-all13` `64d401c108`; `lluiseriksson/THE-ERIKSSON-PROGRAMME` `cdf9415ad0`; `yang-mills-group/YM` `319ecd5274241200b27bb5b143a59133fd670ea6`.

## 2. `Jehu-Lara/yang-mills` - cite-only audit

**Licence and attribution.** `Jehu-Lara/yang-mills`, https://github.com/Jehu-Lara/yang-mills, directed by Jehu Lara; proofs and Lean code written with an AI system (an external system) per the repository; no human review; no licence file (GitHub licence API null). Cite-only; no code or text copied.

**Pin and inventory.** HEAD `02cace0710c6ee7e1ad8822c1f36bbca017e71de`; 285 files / 1,986,118 bytes exactly match the GitHub tree; 79 `.lean` files / 960,703 bytes / 17,593 lines.

**Static checks (independent pure-stdlib audit; 25/25 checks pass).** After stripping nested comments, line comments and string literals, all proof modules contain zero `sorry`, `admit`, `native_decide`, `implemented_by`, `unsafe`, `opaque`, `axiom`, `ofReduceBool`, `extern`. The only three stripped `unsafe` occurrences are `unsafe def main` (line 4) in the three `Repite.lean` kernel-replay runner files (`F21/lean_beta_1_5/Repite.lean`, `Q15/lean/Repite.lean`, `Y22/lean/Repite.lean`). `Y22/lean/axiomas.txt` has 28 entries, all with axiom sets contained in `{propext, Classical.choice, Quot.sound}`, including `Y22.statement_holds`, `Y22.cota_lineal`, `Y22.lado_lineal`, `Y22.caja_fija_lineal`, `Y22.criterio_lineal`, `Y22.sanity_holds`. `Y22/lean/repeticion_nucleo.txt` reports 590 declarations replayed in the kernel across 14 modules with 0 unsafe.

These build/axiom-report outputs are external claims (Lean 4.27.0 + Mathlib v4.27.0 per `Y22/lean/README.md`); the Lean kernel was not replayed locally (toolchain unavailable; disk and load constraints). Only the source-level and arithmetic checks below were replayed independently.

**Line-locked statement (finite box).** `Y22/lean/Y22/Statement.lean:54-58` defines `Gap n μ β r` for a left-invariant probability measure `μ` on SU(2), spatial side `n`, coupling `β`, and spectral ratio `r`: the transfer matrix has a continuous positive normalized ground state with eigenvalue `l > 0` and spectral bound `≤ (r l)^2` on its orthogonal complement. `Statement.lean:61-64` states: for every such `μ`, every `n ≥ 1`, `β > 0`, `0 ≤ r < 1`, `Gap n μ β r` implies `1 − r ≤ ((1 + 4/β)^n − 1)/2` and `1 − r ≤ 4n/β`. Consequences: `Y22/lean/Y22/Cierre.lean:8-11` `lado_lineal` gives `(1 − r)β/4 ≤ n`; `:14-19` `caja_fija_lineal` gives `4n/(1 − r) < β → ¬ HuecoT n β r`; `:23-25` `criterio_lineal` gives `(1 − e)/2^(j+1) ≤ 4m/β`; `:47-49` `c5` says the constant 4 cannot be lowered to 1/200 (witness `β = 1/5`, `n = 4`, `r = 0.885`). The repository README states “No proof or disproof of the Yang-Mills mass gap is claimed” and “complete Lean 4 proof of Theorem 1; no human has reviewed it … says nothing about infinite volume at fixed β, the continuum limit, the Clay problem”.

**Independent exact arithmetic checks.** Using exact rational arithmetic for `n = 1..12` and `β ∈ {1/10, 1/4, 1/2, 1, 2, 4, 8, 16, 100}` (108 samples): `B2 = 4n/β ≥ 1` whenever `4n/β ≥ 1`, `B1 = ((1 + 4/β)^n − 1)/2 ≤ B2` whenever `4n/β < 1`, and the Bernoulli bound `B1 ≥ 2n/β` holds throughout. The contrapositive fixed-box side bound was checked for `n = 1..7`, `β ∈ {1/5, 1, 4, 10}`, `r ∈ {0, 1/2, 3/4, 885/1000, 999/1000}` (140 samples): `β > 4n/(1 − r)` implies `1 − r > 4n/β`. The `c5` witness arithmetic is consistent (`1 − 0.885 = 0.115 > 1/10 = (1/200)·4/(1/5)`; `B2 = 80`). These checks confirm only the displayed arithmetic chain, not the analytic proof steps or the Lean kernel.

**Verdict.** Cite-only external finite-volume obstruction: a fixed-ratio SU(2) lattice gap on a box of side `n` requires `n ≥ (1 − r)β/4`. It must not be cited as an infinite-volume, continuum, actual-Wilson mass-gap, or Clay result; the external theorem claim is unrefereed/no-human-review, while the source/static/exact-arithmetic checks above are locally reproducible.

## 3. `4Y-M` pull request #385 - README-only ahead of Lean

At 23:59Z the merged HEAD remains `6cc48089cedaf719cde2911d0058bbf42b922460`. Open pull request #385 (created 18:10:34Z, updated 21:47:49Z, head `e88e46301ae50b635bbb1979816c5ef4f4ba6466`, base `6cc48089ce`) has two commits: `148cf5bfcd05` (title-only README edit) and `e88e46301ae5` (README and closure map). Changed files: `README.md` (+8/−6) and `figures/closure_map_repo.png`. The PR description says the README and BibTeX carry the next revision title, the status table adds “Bhattacharjee’s rotated slab bound and the twelve corollaries”, and the closure map counts are regenerated (960 results, 2561 dependencies, 37 closure points), ending “No Lean files change.”

Those new claims are not formalised in Lean at the pull-request head. At merged HEAD `6cc48089ce`, the earlier audit verdict remains: 106 `.lean` files; 693 axiom-list entries match; exact `StarCert` rational bounds pass; `StarCert.certificate_third` takes abstract `X, ψ` with hypotheses `hE3` and `hstar` and is never instantiated for Wilson pressure; `OneBox.onebox_bound` assumes its box certificate; the repository is conditional (PROVED-CONDITIONAL) and not an unconditional 4D SU(2) Wilson mass-gap proof. Re-pin and re-audit after any merge.

## 4. Other fresh-repository triage (not audited, no import)

- **`mischa-thisness/PhysProof`** (CC0-1.0; pushed 2026-12-23T23:04:27Z): GitHub tree reports 11,117 files / 10,937 `.lean` files / 138,799,980 `.lean` bytes (including vendored `openai-math` and `openai-pi-exponent` trees). README self-labels Yang-Mills existence and mass gap `PP-0001`-`PP-0005` as `toy_model` and says interacting 4D Yang-Mills is quarantined behind labelled placeholders/audited axiom boundaries. Not cloned or replayed; any citation of its theorem counts must quote the `toy_model` status.
- **`anaxia-research/anaxia`** (MIT; pushed 2026-12-23T23:26:57Z; 17.5 MB): research engine of the same organisation as 4Y-M, with a `yang-mills/` directory and exact-rational checks; metadata/README only, not audited.
- **`edwinboston1-svg/Clay-Complete-Yang-Mills-III`** (Apache-2.0; pushed 23:07:36Z; 178 MB): README claims 2,259 Lean modules and 45 main theorems; un-audited full-claim repository, no import.
- **`JesseBrown1980/yang-mills-4-dimensional-continum-proof`** (no licence; 139 MB; pushed 23:46:58Z): cite-only; not audited; no import.
- **`arivero/ym-gap`** (no licence; pushed 23:05:27Z): cite-only; not audited. **`MuncleUscles/pnp.fun`** (Apache-2.0; pushed 18:24Z): mixed-topic, not audited.

## 5. Credits and licence boundaries

- Jehu Lara (director; AI-written Lean proofs), `Jehu-Lara/yang-mills`, https://github.com/Jehu-Lara/yang-mills, commit `02cace0710c6ee7e1ad8822c1f36bbca017e71de`; no licence → cite-only, no material copied.
- Deep Bhattacharjee and co-authors, `anaxia-research/4Y-M`, MIT licence; merged HEAD `6cc48089cedaf719cde2911d0058bbf42b922460`; open PR #385 head `e88e46301ae50b635bbb1979816c5ef4f4ba6466`; only API metadata and short factual quotations of README/PR text used.
- `mischa-thisness/PhysProof`, CC0-1.0, pushed 2026-12-23T23:04:27Z; tree/README metadata only.
- `edwinboston1-svg/Clay-Complete-Yang-Mills-III`, Apache-2.0; metadata/README triage only.
- All unlicensed repositories (including `Jehu-Lara/yang-mills`, `JesseBrown1980/yang-mills-4-dimensional-continum-proof`, `arivero/ym-gap`, `arhancanli/yang-mills-mass-gap`, and the Noan external system-restricted `wirkung-research/ym4d-all13`) remain cite-only; no unlicensed material was copied into public artifacts.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
