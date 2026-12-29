# Conditional reduction audit of the 4Y-M Yang-Mills Lean package at commit 3c9668e2

## Scope and pin

This note audits the public Lean repository `anaxia-research/4Y-M` (MIT licence, Copyright (c) 2026 Deep Bhattacharjee; authors Deep Bhattacharjee, Ushashi Bhattacharya, James Montgomery Lockwood, Tristan Romanov, Ikailo John Sessford and Sanjeevan Singha Roy) at the pinned commit **`3c9668e2b7a743976b38163b7157b1806f4549d8`** (merge of pull request #385, 2026-12-24T01:41:53Z). The pinned toolchain is **Lean `v4.33.0`** (`leanprover/lean4:v4.33.0`) with Mathlib revision **`db584cd6d46c92f209a44c0f1c829460d327499d`** (`v4.33.0`). Pull request #385 changed only `README.md` (+8/−6) and `figures/closure_map_repo.png`; no `.lean` file changed.

The audit is source-level and exact-arithmetic only. No local Lean kernel build was performed; two GitHub Actions runs (on the pull-request head and on the merge commit) are recorded externally as successful but were not independently replayed here.

## Inventory and static census at the pinned tree

- 106 `.lean` files, 104 modules under `YangMills/`, 23,086 total lines (22,258 lines under `YangMills/`).
- `Axioms.lean` contains 693 `#print axioms` commands whose names and order match the 693 entries of `axioms.txt`: 629 declared constants use the full standard set `{propext, Classical.choice, Quot.sound}`, 41 use `propext` only, 7 use `propext` and `Quot.sound`, 16 are axiom-free, and 0 are nonstandard.
- The axiom audit header reports 3,036 theorems in the `YangMills` namespace checked against the three standard axioms.
- A comment- and string-stripped scan of all 106 files finds zero occurrences of `sorry`, `admit`, `native_decide`, `implemented_by`, `unsafe`, `opaque`, `axiom`, `ofReduceBool` and `extern`.
- The repository README still states stale statistics (Modules 100, Theorems and lemmas 1591, Lines about 20,200, Theorems audited 2,749) against the actual counts above.

## Exact rational replay

The finite rational certificate in `YangMills/StarCert.lean` was re-evaluated independently in exact arithmetic:

- `starBound(1/3, 1012, 575769/500000) = 3855517133398885537833564700672 / 15003 / (575769/500000)^504 ≈ 3.354705859e-5 ≤ 1/28684 ≈ 3.486264119e-5`, with an exact cleared-denominator witness of 2,908 digits and a 3.77 % margin.
- `6·gam(1/3)·q = 2494999/2500000 < 1` and `gam(1/3) = 13/90`; the boundary count is `nBd(504) = 24,641,633,064`.
- `starBound(7/20, 2860, 1057293/1000000) = 1576096491333154058138101621598208000 / 1325689 / (1057293/1000000)^1428 ≈ 3.343270445e-5 ≤ 1/28684`.
- `x* = log(2/(1 + exp(-1/14341))) ≈ 3.486446438407078e-5 > 1/28684`; the elementary identity `1 − (2(1+η)/(2+η))^{-1} = 1/28684` at `η = 1/14341` is exact.
- `log(63/32) ≈ 0.677398823591806`; `log(1/(exp(x*) − 1)) ≈ 10.2640250276943`.
- Threshold order: `1/3 < 0.3626 < 109/300 < 0.3695 < 0.37 < 0.37307 < 0.39 < 0.4507 < 0.4735 < 0.47385 < 0.600203 < 2/3`; `0.37 − 0.3626 = 37/5000 > 0`; `0.3626·3π²/11 < 0.98 < 0.86 + log 2`; `11 log 2/(3π²) < 1/3`; the fixed-coupling doubling chain `200 → 169 → 120 → 60 → 15` (units of 10⁻⁶) stays below `1/28684`.

## Conditional structure and the failing lemma

The headline mass-gap claim is stated in the repository README as a paper-level conditional: “Mass gap Δ = t₀⁻¹ log(63/32) for four-dimensional SU(2) Yang-Mills theory in every Wightman continuum limit along the asymptotic-freedom tuning …, given one bound (P) on the pressure of one box of fixed physical size, uniform in the lattice spacing”, marked “proved from (P)”, with the remark that constructions on symmetric tori are “proved in the paper; the datum along the tuning enters as an input”. No Lean theorem in the 106 files states a Wightman continuum limit, uniqueness or a mass gap for actual Wilson theory: the word “Wightman” occurs zero times in the Lean tree, and no lattice-spacing uniformity variable exists in the certificate files.

The Lean library proves the following abstract implications instead:

- `StarCert.certificate_third`: for arbitrary functions `X ψ : ℝ → ℝ`, if `X b ≤ ψ b` and `ψ b ≤ starBound(1/3,1012,575769/500000)` on `[0, 1/3]`, then `X b ≤ log(2/(1+exp(-1/14341)))` there. Both hypotheses (`hE3`, `hstar`) are abstract and are never instantiated in the library; only the arithmetic bound `starBound_third` and the lower bound `xstar_lower` are unconditional.
- `OneBox.onebox_bound` and `onebox_gap`: for an arbitrary family `X : ℕ → ℝ → ℝ`, continuity, a box certificate `X 0 b ≤ x` on `[0, β_top]`, a nonempty matched-coupling set and `sInf ≤ β_top` imply `X n β ≤ x` and the excitation-energy bound `log(1/(exp(x) − 1)) ≤ t`. All four hypotheses are abstract and never discharged for a Wilson pressure.
- `OrbitBound.orbit_pressure`: for arbitrary sequences `Y X : ℕ → ℝ`, a base bound `Y 0 ≤ 3.36e-5` and orbit rise `Σ (Y(i+1) − Y i)_+ ≤ 1.664e-4` imply the four-doubling bound `X 4 ≤ 1.5e-5 < 1/28684`; again abstract.
- Cross-file checks show that `certificate_third`, `certificate_of_star`, `onebox_bound`, `onebox_gap` and `orbit_pressure` occur only in their declaring files and the axiom-audit list - no chained instantiation exists.

**Failing lemma (orbit bound beyond `β_W = 0.3626`).** The orbit bound (A), called “the one input of the main corollary”, is claimed in the README only up to `β_W ≤ 0.3484` on base box `T_* = 1012`, and up to `β_W ≤ 0.3626` with base box `2⁹·1012`. Beyond that the README states: “D^rest is not bounded, so the first strip beyond β = 0.3626 is not proved”; “0.37 is not reached”; and the closure conjecture beyond `β_W = 0.3626` is listed as “conjectured”. The Lean module `BaseBox.lean` proves only nine arithmetic facts (including `4·2⁹ = 2048` and `0.3626·3π²/11 < 0.98`); no Lean theorem asserts the orbit bound (A_9), and `ShorterStrip.lean` contains no bound on `D^rest`. Analytic inputs for the star/flow/variance bounds and the closure step with its level condition `(L_κ)` are explicitly recorded in the README and source headers as “proved in the paper, not in Lean”.

**Verdict.** At the pinned commit and Lean version the library is clean at source and exact-arithmetic level, but it establishes only conditional abstract reductions. The unconditional mass-gap reading fails on two counts: the analytic hypotheses `hE3`, `hstar`, `hC`, `hne`, `hE` are unmet in Lean, and the orbit bound underlying the pressure input is unproved for `β_W > 0.3626`. Any unconditional four-dimensional SU(2) Wilson mass-gap claim from this package is therefore not supported; the surviving content is a conditional reduction with explicit hypotheses and a paper-level gap above `β_W = 0.3626`.

## Reproduction and credits

The audit is reproducible with a deterministic pure-standard-library Python script (58 checks, 0 failures) that reads the pinned tree read-only and evaluates exact rational and decimal enclosures plus corruption controls. Credit: `anaxia-research/4Y-M`, MIT licence, commit `3c9668e2b7a743976b38163b7157b1806f4549d8`; linked unrefereed preprint *The Yang-Mills Mass Gap at One Physical Scale* (next revision after Preprints 202611.1282 v5). No repository or paper text is copied; attribution does not imply endorsement.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
