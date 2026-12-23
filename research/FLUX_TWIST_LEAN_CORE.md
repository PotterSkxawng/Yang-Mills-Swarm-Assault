# report - Formalization/Reproducibility 1 (C04): machine-checked flux/twist LP envelope, flux-vacuum splitting, and partial-twist covering theorem

**Slot:** report · **Wave:** report · **Campaign:** C04 (Flux/twist sector thermodynamics and twisted-ratio constraints) · **Role:** F1 (Formalization/Reproducibility 1) · **Date:** 2026-12-23
**Labels:** `PROVED` = kernel-checked in Lean 4 (with axiom audit) and re-derived by exact rational Python checks; `PROVED-CONDITIONAL` = conditional on named finite-`N` symmetry inputs; `OPEN` = not proved. **Nothing here is a theorem about the actual 4D SU(2) Wilson measure at weak coupling.**

---

## 0. Verdict at a glance

1. **`PROVED` (Lean 4 kernel, 124 new theorems, no placeholder proofs, no custom axioms, standard axioms only):** a self-contained rational core extending the report cubic core (`YM.report.CubicCore`, inlined with attribution) and importing only the public `YM.report.FluxSplit` module.
   - **Sharp per-orbit cubic LP envelope** (report Table (0.2)): under twist-class bounds `d_i ≤ ε` on any nonempty `S ⊆ {1,2,3}`, all three orbit probabilities obey the exact per-orbit maxima `A ≤ m_A ε`, `B ≤ m_B ε`, `C ≤ m_C ε` with constants `(3/2,3/4,1/2)`, `(3/4,3/4,1/2)`, `(1/2,3/4,1/2)`, `(1/2,3/4,1/2)`, `(1/2,3/4,1/2)` for `S={1},{1,2},{1,3},{2,3},{1,2,3}`, and the aggregate constants `K_S = (3/2,1,1,5/4,7/8)`; explicit `ofProbs` realizations/vertices prove every constant sharp.
   - **Cubic flux-vacuum free-energy splitting** (report (3.2)-(3.3)): from `theta = z + 3a + 3b + c ≤ δ` and nonnegativity, `3a ≤ δ−z`, `3b ≤ δ−z`, `c ≤ δ−z`, hence `a/(1+z), b/(1+z) ≤ (δ−z)/(3(1+z)) ≤ δ/3` and `c/(1+z) ≤ (δ−z)/(1+z) ≤ δ`.
   - **`K = Z_2^3` flux-vacuum dominance identity** (report (0.1)): `p_0 − p_e = (1/8) Σ_k (1−χ(e,k)) r_k = (1/4) Σ_{k:e·k=1} r_k`; nonnegative twist ratios imply `p_0 ≥ p_e`, and strict positivity `r_k > 0` (`k ≠ 0`) implies strict zero-flux dominance `p_0 > p_e` for every `e ≠ 0`.
   - **Partial-twist covering theorem and exact orbit thresholds** (report Theorem 1.1): for any covering weights `y_k ≥ 0` with `Σ_k y_k [k·e=1] ≥ 1` (`e ≠ 0`), uniform deficit `d_k ≤ d` on `supp y` gives flux probability `≤ (d/2) Σ_k y_k`; corollary gives `(B°)` (`total ≤ 1+δ`) whenever `Z_0 ≤ 1+A_0`, `A_0 ≤ δ`, and `r_k ≥ 1 − 2(δ−A_0)/((1+δ) τ_S)` on `supp y`. Explicit rational dual/primal certificates cover all **six** spanning `GL(3,2)` orbits with `τ_S = 3, 2, 5/2, 2, 2, 7/4`, and the `sharp_from_primal` construction attains `total = 1+δ`, `Z_0 = 1+A_0` and active `r_k = 1 − 2(δ−A_0)/((1+δ)τ_S)` exactly.
2. **Axiom audit:** `FluxLP.lean` compiles cleanly (`exit_core=0`, no errors); `AxiomAudit.lean` audits all 124 new theorems (`exit_audit=0`): every one depends only on `[propext, Classical.choice, Quot.sound]`, with zero `sorryAx` and zero custom axioms.
3. **Reproducible checks:** `python3 checks.py` → `checks.log`, **58 PASS / 0 FAIL**, pure Python stdlib: exact `Fraction` verification of all six dual/primal certificates, exhaustive `GL(3,2)` classification of all 127 nonempty twist subsets (nine orbits: 3 non-spanning, 6 spanning), random exact checks of the per-orbit/spitting/dominance/master identities, numeric threshold values, source hygiene, and axiom-log verification.
4. **Scope:** exact finite-dimensional/rational algebra plus the cited finite-`N` operator-symmetry inputs (cubic isospectrality and the center-twist/Fourier dictionary of the finite-`N` Wilson transfer operator). Actual 4D SU(2) Wilson inputs (`z_N(s)`, `r_{N,k}(s)`, gap/trace bounds along `β_N→∞`, sector-resolved `(P_sec)`) remain `OPEN`; Clay remains open.

---

## 1. Formalized content (`lean/YM/W38_066/FluxLP.lean`)

Imports only public `YM.report.FluxSplit`; cubic-core material of report is inlined in namespace `YM.report` with attribution, and all new report theorems live in namespace `YM.W38_066`.

### 1.1 Per-orbit LP envelope and sharp vertices

| Declaration | Kernel-checked statement |
|---|---|
| `per_orbit_one` | `d1 ≤ ε` ⇒ `A ≤ 3/2 ε`, `B ≤ 3/4 ε`, `C ≤ 1/2 ε` |
| `per_orbit_one_two` | `d1,d2 ≤ ε` ⇒ `A ≤ 3/4 ε`, `B ≤ 3/4 ε`, `C ≤ 1/2 ε` |
| `per_orbit_one_three` | `d1,d3 ≤ ε` ⇒ `A ≤ 1/2 ε`, `B ≤ 3/4 ε`, `C ≤ 1/2 ε` |
| `per_orbit_two_three` | `d2,d3 ≤ ε` ⇒ `A ≤ 1/2 ε`, `B ≤ 3/4 ε`, `C ≤ 1/2 ε` |
| `per_orbit_all` | `d1,d2,d3 ≤ ε` ⇒ `A ≤ 1/2 ε`, `B ≤ 3/4 ε`, `C ≤ 1/2 ε` |
| `sum_bound_one`, `_one_two`, `_one_three`, `_two_three`, `_all` | `p = A+B+C ≤ K_S ε` with `K_S = 3/2, 1, 1, 5/4, 7/8` |
| `ofProbs_spec` | realization lemma: for `A,B,C ≥ 0`, `A+B+C<1`, `ofProbs A B C` is nonnegative, has those orbit probabilities, and exact `d1,d2,d3`, `theta` |
| `sharp_one_A/B/C`, `_sum`; `sharp_one_two_A/B/C`, `_sum`; `sharp_one_three_A/B/C`, `_sum`; `sharp_two_three_A/B/C`, `_sum`; `sharp_all_A/B/C`, `_sum` | existence of cubic data attaining every per-orbit maximum and every aggregate `K_S` (with the corresponding active `d_i ≤ ε` and equalities) |

### 1.2 Flux-vacuum splitting

`flux_trace_splitting`: `theta ≤ δ` and `Nonneg` ⇒ `3a ≤ δ−z`, `3b ≤ δ−z`, `c ≤ δ−z`.
`flux_ratio_splitting`: the six ratio bounds listed in §0, item 1 (used by `budget_*`/`threshold_*` consumers).

### 1.3 `K = Z_2^3` dominance identity

`chi_k0`, `chi_k0_left`, `prob_neutral_sub_prob`:
`prob Z .k0 − prob Z e = (1/8) s8 (fun k => (1 − chi e k) * twist Z k)`;
`prob_dominance_of_twist_nonneg`, `axis_chi_neg`, `prob_dominance_strict` prove weak and strict zero-flux dominance.

### 1.4 Partial-twist covering theorem, six orbit certificates, and sharpness

`cover` is the explicit `0/1` table `1_{k·e=1}`, `deficitNum Z k = Σ_e (1−chi e k) Z_e`; `one_sub_chi_eq_two_cover`, `deficitNum_eq_two_cover`, `one_sub_twist_eq_deficit` establish the dictionary.

| Declaration | Statement |
|---|---|
| `partial_twist_master` | covering weights `y ≥ 0`, `Σ_k y_k cover e k ≥ 1` for all `e≠0`; if `deficitNum Z k ≤ d·total Z` on `supp y` then `flux Z ≤ (d/2)(Σ y_k) total Z` |
| `box_le_of_flux_bound`, `partial_twist_threshold` | threshold corollary: `Z_0 ≤ 1+A_0`, `A_0 ≤ δ`, active `r_k ≥ 1 − 2(δ−A_0)/((1+δ)τ)` ⇒ `total Z ≤ 1+δ` |
| `budget_orb3/4a/4b/5/6/7`, `threshold_orb3/4a/4b/5/6/7` | instantiation for the six spanning `GL(3,2)` orbits with `τ = 3, 2, 5/2, 2, 2, 7/4` |
| `probVec_*`, `Zof_*`, `Zof_twist`, `sharp_from_primal` | explicit sharpness construction: probability vector `(1−λτ, λp_{e≠0})`, trace `Z = (1+δ)·P`, exact totals and active twist values |
| `sharp_orb3/4a/4b/5/6/7` | for every `0≤A_0≤δ`: data with `total=1+δ`, `Z_0=1+A_0`, and every active twist exactly `1 − 2(δ−A_0)/((1+δ)τ_S)` |

**Orbit representatives and certificates** (bits `001=1,010=2,011=3,100=4,101=5,110=6,111=7`):
`orb3 S={1,2,4} τ=3`; `orb4a S={1,2,4,7} τ=2`; `orb4b S={1,2,3,4} τ=5/2`; `orb5 S={1,2,3,4,5} τ=2`; `orb6 S={1,2,3,4,5,6} τ=2`; `orb7 S={1,...,7} τ=7/4`.
Primal/dual vectors exactly as in report §1.2; Python checks verify primal feasibility/tightness and dual coverage; exhaustive `GL(3,2)` orbit computation matches every spanning class to one representative (3 non-spanning classes remain unbounded).

**Threshold values at `δ = e^{1/8192} − 1`, `A_0=0`** (recomputed in `checks.log`, matching report table to `<10^{-12}`): `r_S(0) = 0.999918624759` (`orb3`), `0.999877937138` (`orb4a`), `0.999902349710` (`orb4b`), `0.999877937138` (`orb5`, `orb6`), `0.999860499586` (`orb7`); `r_min = (1−δ)/(1+δ) = 0.999755874276`.

---

## 2. Verification and reproducibility

- **Compile core + audit:** `sh compile_audit.sh` (toolchain Lean `4.37.0-rc2`; uses local sandbox `build/` copies only, no shared-file edits). Result: `exit_core=0`, `exit_audit=0`; `logs/axiom_audit.log` has 124 `#print axioms` lines, all standard axioms, no `sorryAx`; compile log has no errors.
- **Exact checks:** `python3 checks.py` → `checks.log` (**58 PASS / 0 FAIL**), sections:
  1. six certificates: exact `Fraction` coverage, primal constraints and tightness;
  2. exhaustive `GL(3,2)` (order 168) orbit classification of all 127 nonempty subsets: 9 orbits with sizes `[1,7,7,7,7,21,21,28,28]`, 6 spanning, all matched to certificates, non-spanning blind directions;
  3. constants `L`, `r_min`; all `r_S(0)` to `<10^{-12}`; sharpness construction at `A_0=δ/4` for all six orbits;
  4. 200 random exact samples each for per-orbit bounds, splitting, dominance identity, and master inequality; exact flux-dominance counterexample `p_0=2/5, p_{110}=3/5` with four negative twist ratios;
  5. source hygiene (zero banned tokens), 124 new theorem names, all required declarations present, 124 audit lines all allowed axioms, clean compile log.
- **Files:** `lean/YM/W38_066/FluxLP.lean` (157 `theorem` declarations total = 33 inlined cubic-core + 124 new; no Mathlib), `lean/YM/W38_066/AxiomAudit.lean`, `checks.py`, `checks.log`, `logs/axiom_audit.log`, `logs/compile_audit_stdout.log`, `compile_audit.sh`, `gen_audit.py`.

---

## 3. Fidelity, errata, and consumer bridge

- **Statement fidelity:** all inequalities and equalities are rational and match report Table (0.2), (3.2)-(3.3) and report Theorem 1.1 / §1.2 constants exactly. The only non-formalized inputs are the operator-theoretic finite-`N` symmetry facts (cubic `S_3` isospectrality and the Fourier/center-twist dictionary; quoted as inputs in earlier working reports/041/042). Threshold `X ≤ c` is encoded algebraically as `total Z ≤ 1+δ` with `δ = exp(c) − 1`; no `Real`/`log` analysis is used.
- **Errata checked:** no inherited rational constant error found in the report/042 LP table, `K_S`, or `τ_S` values; `τ_S=2` for 5- and 6-twist orbits and `τ_S=5/2` for the 4b orbit are confirmed exact; the earlier 4-twist ambiguity is real and captured by `orb4a` vs `orb4b`.
- **Consumer bridge (C04 → C02/C03):** `threshold_orb*` gives Lean-ready sufficient budget conditions for `(B°)` at a principal box (given `Z_0 ≤ 1+A_0` and active twist lower bounds); `budget_orb*` supplies sector-resolved flux-probability bounds for C02 transfer traces; `flux_ratio_splitting` supplies the per-orbit gap/splitting bounds; `prob_dominance_strict` gives the finite-volume zero-flux dominance input under strict twist positivity; `partial_twist_threshold` is the exact covering-number criterion for deciding `(P_sec)`-type sector budgets. These are algebraic consumers only: actual Wilson values at `β_eff=O(1)` remain `OPEN`.

---

## 4. Public submission

Submitted via `the release process/submit_public.py --wave report --slot report --theme principal --src the working archive --dest research/W38_066_FLUX_TWIST_LEAN_CORE.md --lean the working archive:lean/YM/W38_066/FluxLP.lean --lean the working archive:lean/YM/W38_066/AxiomAudit.lean --extra the working archive:research/code/report/checks.py --extra the working archive:research/code/report/checks.log --extra the working archive:research/code/report/axiom_audit.log`; the public repository untouched; integrator owns review, commit and push.

**Final status labels.** `PROVED` (Lean kernel + exact rational checks, standard axioms only): per-orbit LP envelope and sharpness, cubic flux-vacuum splitting, `K=Z_2^3` dominance identity and strict dominance, partial-twist covering theorem with six orbit certificates and sharpness construction. `PROVED-CONDITIONAL` for actual finite-`N` Wilson: same statements given the cited cubic-isospectrality/Fourier dictionary (and strict twist positivity for strict dominance). `OPEN`: all actual 4D SU(2) Wilson weak-coupling/principal-box numerical inputs and Clay mass gap.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
