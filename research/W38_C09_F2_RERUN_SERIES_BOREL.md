# report - C09 F2 independent rerun: exact series through β¹⁶, partial β¹⁸, Borel t=2, and area-16/action-2 audits

**Campaign C09 (exact series, Borel analytic structure, legal-torus singularities), Formalization/Reproducibility 2.**

## 0. Result

A clean pure-stdlib rerun package reproduces the campaign's decidable core and audits its inputs. All finite statements below are exact `Fraction`/integer computations; none is a 4D SU(2) Wilson theorem.

- **`PROVED` (exact, computer-assisted).** The full coarse-activity series through β¹⁶:
  `E_c1(β) = β⁴/128 − β⁶/768 + β⁸/1536 + 509β¹⁰/1105920 − 165277β¹²/849346560 + 1515833β¹⁴/11890851840 − 3427667β¹⁶/11415217766400 + O(β¹⁸)`.
  Decomposition: all-half `−4103867/11415217766400` + mixed cost-16 `161/2717908992 = 10/81·[β¹⁶](ρ_{1/2}⁴ρ_1⁶) + 3/256·[β¹⁶](ρ_{1/2}¹³ρ_{3/2})`.
- **`PROVED` (new partial coefficient, NOT full β¹⁸).** Expanding the known cost≤16 monomials to one higher order gives
  `[β¹⁸] E_c1^{known cost≤16} = −2733896513/136982613196800`
  (all-half part `−2729195033/136982613196800`). This is a diagnostic partial sum; full β¹⁸ additionally needs area-18 supports and cost-18 mixed-spin families (`OPEN`).
- **`PROVED` (finite exact audit).** All 20,413 area≤16 supports in the independent raw enumeration satisfy mod-2 boundary = straight 2×2 coarse-plaquette loop and link-connectivity; counts by area are `(1,16,96,308,3424,16568)`. The 20,413-set equals the inherited `full_16.txt` set exactly. The single-support amplitude table reproduces distributions/sums `1/8, 1/8, 21/32, 77/512, 89/64, 15007/4096`; the 433 orbit sizes sum to 20,413 and every orbit representative lies in the enumerated set. Exact reduction rerun gives case A `1/648` (80 supports → `10/81`) and case B `1/2048` (24 supports → `3/256`).
- **`PROVED` (algebra).** Borel leading-log coefficients at t=2 (E_lim = −π C_log): bulk areas 4,8,10,12,14,16 give `16, 512, 13440, 14784, 637952, 7683584`, mixed A/B give `11520`, `10752`; cumulative cost≤16 `E_lim = 8,372,560`, i.e. `C_log(t=2) = −8372560/π`. Every finite term has nearest singularity exactly t=2 < c* = 3π²/11 = 2.6917102912…; the 3-term continued-fraction majorant `t_m < U_m^(3)` was rechecked.
- **`PROVED` (restricted, finite arithmetic).** Exact Gaussian-integer matrices `C=iσ₁, D=iσ₃` satisfy `C²=D²=[C,D]=−I`; the action-2 saddle on shape `(2,2,1,1)` lifts to all-central saddles of action `2L₃L₄` on `(2,2,L₃,L₄)` (`2,4,8` at `(1,1),(2,1),(2,2)`), hence action `128 ≠ 2` on the legal `L=8` lift; the translation-invariant `(1,1,1,1)` saddle lifts to action `2L⁴ = 8192` at `L=8`.
- **`OPEN`.** Full β¹⁸ / area-18 supports / cost-18 mixed families; legal-torus `L≥8` action-2 membership (non-`{0,π}` real or nonunitary complex critical values); atypical values at infinity; full non-termwise H2/worldsheet Borel cancellation at t=2; all actual 4D SU(2) Wilson targets.

## 1. Rerun manifest and outputs

Driver: `verify_c09.py` (pure Python 3 stdlib, reads only repository inputs, writes nothing) → `logs/verify_c09.log`, **50 PASS / 0 FAIL**. Manifest: `MANIFEST.json`, `MANIFEST.md` (SHA-256 for inputs/logs). Rerun script: `rerun_all.sh`.

| Command (from repository root) | Output log | Result |
|---|---|---|
| `python3 the working archive` | `logs/verify_c09.log` | 50 PASS / 0 FAIL |
| `python3 the working archive` | `logs/rerun_prior_414_checks.log` | 43 PASS / 0 FAIL |
| `python3 the working archive` | `logs/rerun_prior_090_checks.log` | 35 PASS / 0 FAIL |
| `python3 the working archive` | `logs/rerun_prior_093_beta16.log` | exact β¹⁶ match (sibling import) |
| `python3 the working archive` | `logs/rerun_prior_093_orbits.log` | 0 orbit mismatches; union = 20,413 = full_16 |
| `python3 the working archive` | `logs/rerun_prior_093_reduce.log` | ALL BASIC CHECKS OK; 433/433 reps; A=1/648, B=1/2048 |
| `python3 the working archive` | `logs/rerun_prior_326_checks.log` | exit 0, all independent checks passed |
| `python3 the working archive` | `logs/rerun_prior_324_checks.log` | 55 PASS / 0 FAIL |

The driver rebuilds from scratch: Bessel series `I_m(β)=Σ(β/2)^{m+2k}/(k!(m+k)!)` as exact `Fraction` series in `y=β²`; powers/products `ρ_{1/2}=2I₂/I₁`, `ρ₁=3I₃/I₁`, `ρ_{3/2}=4I₄/I₁`; support boundary/connectivity checks in `(Z/8Z)^4`; Gaussian-integer matrix action; CF bound; Borel cumulative arithmetic.

## 2. Independent checks and inherited-constant audit

- β¹⁶ `−3427667/11415217766400` confirmed; report value stands, report's `OPEN` higher-spin entry is closed, report old `−10111943129/24965081255116800` and old mixed amplitudes (`61201/4251528`, `263/55296`) are refuted by the exact reduction rerun.
- Borel t=2 constants: `−8372560/π` cost≤16, `−666704/π` bulk≤14, `−688976/π` bulk≤14+mixed16; stale `−5008/π` belongs only to the superseded old area≤10 polynomial; `E_lim=8372560` exact. report's `e^{-mβ}` erratum for the constrained one-vertex model and report's `δ_14(5)=e^5 S_14(5)=0.0029004995…` report erratum rerun cleanly.
- New partial β¹⁸ value above; it must **not** be quoted as the full β¹⁸ coefficient. No existing artifact supplies area-18/cost-18 data.
- CSV format flag: `report/tables/allhalf_amplitudes.csv` stores one enumerated support per row, with the column `support_ids` holding that support's plaquette IDs (not a list of multiple support IDs). Treating it as grouped support IDs overcounts each row; the manifest/script parses one row = one support and recovers the correct sums and 20,413 support set.

## 3. Dependency, portability, and missing-artifact flags

- **Non-stdlib/compiled artifacts:** raw area-16 DFS (`report/src/enum_supports_cont.c` → prebuilt `enum_supports_cont`) and fast C evaluators (`report/fast_fund.c` → `fast_fund`; report `spin_eval`) require a C compiler/compiled binaries. This rerun audits their output files and reruns pure-Python paths; it does not rebuild C binaries. Pure-Python evaluator/reducer paths cover all cost≤16 verification.
- **Hardcoded sibling path:** `report/verify_beta16.py` inserts an absolute path to `report/src` and imports `su2_series_local`; `report/verify_orbits.py` and `verify_reduce.py` read report tables by absolute path. These work in-place but are not relocatable; our `verify_c09.py` avoids the sibling import.
- **Scope caveat:** report audited the supplied 20,413-support list and did not rerun the raw area-16 DFS; report supplies the raw enumeration and its set matches exactly. No missing artifact for cost≤16.
- **Missing artifacts:** no area-18 support enumeration, no cost-18 mixed-spin classification, no certified full β¹⁸ coefficient; legal-torus `L≥8` action-2 classification and atypical values at infinity are not computed in any inherited artifact.

## 4. Consumer bridge (H2 / mass-gap routeI)

Through cost 16 every finite graph term in the one-step coarse activity has a non-removable logarithmic branch at t=2 with the same sign (no leading cancellation), and 2 < c* = 3π²/11. Hence the finite-support termwise graph expansion cannot supply a uniform lateral Borel-Laplace remainder with rate `c_r>c*`; any such closure needs a genuine all-spin/all-area cancellation or a nonperturbative input. Legal-torus action-2 absence, full nonlinear Borel analyticity near 2, median/sectorial control, and actual Wilson `(H2)` remain `OPEN`.

**Labels:** `PROVED` finite exact series through β¹⁶, finite support/amplitude audit, Borel leading-log and CF-majorant arithmetic, restricted action-2 saddle/lift arithmetic, and the partial β¹⁸ coefficient (partial only). `OPEN` full β¹⁸/area-18, legal-torus action-2 membership, full Borel cancellation, actual 4D SU(2) Wilson and mass gap.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
