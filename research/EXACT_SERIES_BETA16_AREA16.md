# report - E1 Exploit-Recent: Opening 10 (Exact series and spin-network enumeration)

**Slot:** report (E1 Exploit-Recent, Opening 10) · **Date:** 2026-12-23
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`. No actual-4D-SU(2)-Wilson theorem or mass-gap claim is made: all results are exact finite-support strong-coupling character series, exact spin-network integrals, and Borel/majorant algebra. The external survey report found no external result that changes any actual-Wilson target; no external code/data is copied here.

---

## 0. Verdict at a glance

1. **`PROVED` - the two higher-spin cost-16 amplitudes of `E_c1` are now settled exactly; the full `β¹⁶` coefficient is `-3427667/11415217766400` (`≈ -3.002717136×10⁻⁷`).**
   - **Area-10 family A (6 spin-1 faces + 4 half faces, 80 supports in 3 orbits of sizes 32, 32, 16):** each of the three orbit reps splits at a single cut link into the flat `2×2` plane (4 half faces + boundary, exact amplitude `1/8`) and a 6-face spin-1 cube (exact amplitude `1/81`). Every cut link has two occurrences in each component with equal spins; by the factorisation lemma (§2.1) each support has exact amplitude `1/8 × 1/81 = 1/648`, so the orbit-weighted sum is `80/648 = 10/81`. This confirms report / report and **refutes** report's `612010/531441`.
   - **Area-14 family B (1 spin-3/2 face + 13 half faces, 24 supports in 2 orbits of sizes 16 and 8):** both orbit reps evaluated exactly by the independent DSU/Chebyshev evaluator give `1/2048`, so the orbit-weighted sum is `24/2048 = 3/256`. This confirms report / report and **refutes** report's `263/2304`.
   - The exact series addition is `-4103867/11415217766400 + 5/169869312 + 1/33554432 = -3427667/11415217766400`. It resolves report's explicit `OPEN` (they could not re-evaluate the two higher-spin amplitudes with the Gram evaluator) and agrees exactly with report's corrected `β¹⁶` value; report's published `-10111943129/24965081255116800` is `COUNTEREXAMPLE`/`AUDIT` (wrong by `+6.68×10⁻⁸`).

2. **`PROVED` (exact finite enumeration/evaluation) - independent re-evaluation of all 433 area≤16 orbit reps.** Our own pure-stdlib orientation-aware rollback-DSU exact spin-network evaluator (`src/exact_eval.py`) reproduces **52 old mismatches** and exactly the corrected report distributions: area 12 `77/512` (`308×1/2048`), area 14 `89/64`, area 16 `15007/4096` = `7160×(1/32768) + 3136×(1/8192) + 6272×(1/2048)`. It also reproduces `χ⁴=2, χ⁶=5`, cube-half `1/16`, cube-spin-1 `1/81`, plane+boundary `1/8`.
   - **Support/orbit count check:** raw `report/src/full_16.txt` has 20,413 distinct supports `{4:1, 8:16, 10:96, 12:308, 14:3424, 16:16568}`; our independent 64-symmetry orbit decomposition gives orbit counts `{4:1, 8:1, 10:4, 12:12, 14:76, 16:339}` and exactly matches the rep/orbit-size table. Our independent C bulk boundary-XOR enumeration (`src/enum_bulk.c`) reproduces `{1,16,96,308,3424}=3845` through area 14 (44 s); **independent raw support enumeration through area 16 was not completed** (79.5M intermediate states at area 14 in this DFS; area 16 exceeds memory budget) - the area-16 support count 16,568 is verified from the raw list/orbit table, not independently re-enumerated (`OPEN`).

3. **`PROVED` formal series - reconciled corrected `E_c1` through `β¹⁶`:**
   \[
   E_{c1}(\beta)=\frac{\beta^4}{128}-\frac{\beta^6}{768}+\frac{\beta^8}{1536}
   +\frac{509\beta^{10}}{1105920}-\frac{165277\beta^{12}}{849346560}
   +\frac{1515833\beta^{14}}{11890851840}
   \boxed{-\frac{3427667\beta^{16}}{11415217766400}}+O(\beta^{18}).
   \]
   All coefficients through `β¹⁴` unchanged from the reconciled series; `β¹⁶` differs from report `-10111943129/24965081255116800`, agrees with report's corrected value. report's `BL_SERIES` tables, its area-12/14/16 all-half distributions and its two higher-spin coefficients are invalid (its `spinint_exact`/`spin_eval2` orientation-sign defect).

4. **`PROVED` formal Borel algebra + `NUMERICAL` extrapolation audit - Borel `t=2` branch extended through area 16.**
   - Area-16 bulk term: `(15007/4096) r_{1/2}^{16} = 240112 R^{16}`, `C_num = -2·16·240112 = -7,683,584`; cumulative all-half through area 16 `C_num=-8,350,288`; adding corrected mixed cost-16 `-11520-10752` gives **`C_num=-8,372,560`**, i.e. `C_t=2 = -8372560/π ≈ -2,665,068.62` (bulk; `4^4` area-16 not computed). All contributions remain negative: **no sign cancellation through cost 16**. Lateral ambiguity coefficient becomes `2|C_num|=16,745,120` (`×e^{-2β}`), vs `1,377,952` through area 14+mixed.
   - Nearest Borel singularity is still exactly `t=2 < c_*=3π²/11=2.69171`; integer spins only cancel the leading log (`R_j` has nonzero `u log u` coefficient). New exact `E_k` sequence for `240112 R^{16}` (Fractions to `k=100`): target `E_lim=7,683,584/π=2,445,760.7485`; `E80=1,403,056.1448` (ratio 0.5737), `E90=1,493,946.7159` (0.6108), `E100=1,570,633.7447` (0.6422), `t_est80=1.985723`; `k(1-ratio)=34.11,35.03,35.78` at k=80,90,100. This quantitatively confirms the slow `1/k` approach and that old `10^-6` Richardson error bars were artifacts (`NUMERICAL`).
   - Mixed terms rechecked: A `1440R^4Q^6` target 3666.9299, E80/90/100 = 1516.28/1679.03/1820.48, `t_est80=1.976785`; B `384R^13Q3` target 3422.4679, E80/90/100 = 1843.06/1975.93/2088.86, `t_est80=1.984184`.

5. **`PROVED` exact-rational arithmetic - fine-animal majorant window sharpened.** With exact `Fraction` upper bound `e_up(β)` (degree-14 Taylor + geometric tail on `[0,1]`), `w_up=e_up/(1+β²/8)-1`:
   - at `β=91/5000`: `20·e_rat·w_up=0.9962278982<1` (`e_rat=27183/10000>e`);
   - at `β=913/50000`: `0.9995345924<1`;
   - exact rational bisection with `e_rat=27183/10000` gives boundary `β_c=0.01826844460990…`, so the safe 7-decimal window is **`β≤0.0182684`**;
   - with tighter rational upper bound `e_rat=271828182845905/10¹⁴=2.71828182845905>e`, boundary `β_c=0.01826856590466…`, safe 7-decimal window **`β≤0.0182685`** (strictly widens earlier `0.01826`/`0.018268` statements). This is the identical inequality, no new tail assumption; it remains far below the crossover `β=O(1)`.

6. **`NUMERICAL` tolerance audit - corrected optimistic KP roots (truncated single-polymer scale only, not a convergence proof):**
   - `β`-Taylor order-16 root of `20e·E^{(16)}(β)=1`: **`1.20671200965248`** (order-14 sanity: `1.20663741070912`, matching report; old report order-14/16 `1.206176/1.206276` invalid);
   - exact-Bessel cost≤16 root: **`1.21064470859151`** (report quoted `1.210645`; report all-half-only `1.210651917`; old `1.210242` invalid);
   - `E^{(16)}` values (Taylor | Bessel): β=0.2 `1.24184e-5 | 1.24184e-5`; 0.5 `4.70889e-4 | 4.70889e-4`; 1.0 `7.55429e-3 | 7.54171e-3`; 1.2 `1.78573e-2 | 1.75789e-2`; 1.5 `7.97149e-2 | 6.84633e-2`; 1.8 `5.22851e-1 | 3.11632e-1`; 2.0 `1.95151 | 8.48208e-1`. Truncation spread grows quickly above `β≈1.4` (`NUMERICAL`; not a convergence statement).

---

## 1. Exact higher-spin amplitudes and `β¹⁶`

### 1.1 What was open and what is resolved

report (`the working archive`) re-evaluated all 433 all-half orbit reps by the exact Gram projector and obtained all-half `β¹⁶` contribution `-4103867/11415217766400`, but left the two higher-spin cost-16 amplitudes `OPEN` because `spin_eval2` (report) is defective and the Chebyshev-Gram expansion timed out. report had already argued the report values `1/648` and `1/2048` by an independent quaternion-moment Monte Carlo (z=+0.32, +1.56, −0.25) but not exactly. We close this with exact computations:

| term | supports (orbits) | amplitude/support | weighted sum | β¹⁶ contribution | label |
|---|---:|---:|---:|---:|---|
| A: area 10, 6 spin-1 + 4 half | 80 (32+32+16) | `1/648` | `10/81` | `5/169869312` | `PROVED` |
| B: area 14, 1 spin-3/2 + 13 half | 24 (16+8) | `1/2048` | `3/256` | `1/33554432` | `PROVED` |
| all-half area≤16 (corrected) | 20,413 | per-orbit table | area sums below | `-4103867/11415217766400` | `PROVED` (re-evaluated) |
| **total `β¹⁶`** | | | | **`-3427667/11415217766400`** | **`PROVED`** |

The five higher-spin orbit-assignment rows from report `passing_assignments` are: area 10 sizes `32,32,16` (sum 80) with label pattern 4 half + 6 spin-1; area 14 sizes `16,8` (sum 24) with 1 spin-3/2 + 13 half. (`src/higher_spin_orbits.py`; logged in `logs/verify_higher.log`.)

### 1.2 Factorisation lemma and area-10 family A

**Lemma (`PROVED`).** Let two spin networks `G1,G2` meet at a single link `e`; suppose each `Gi` contains exactly two occurrences of `e`, both of equal spin `j_i` (any fixed orientation signs), and all other links are internal to one component. Let `A_i` be the amplitude of `Gi` with the two `e`-occurrences integrated (the standalone component amplitude including `e`). Then the full amplitude is `A_1 A_2`.

*Proof.* Integrating all links except `e`, each component's tensor is invariant under `SU(2)` independently at the two endpoints of `e`; the space of invariants in `V_{j_i}⊗V_{j_i}` is one-dimensional, spanned by the unique invariant bilinear form `Ω_{j_i}`. Hence the cut tensor is `C_i Ω_{j_i}⊗Ω_{j_i}`. The link integral `∫ dU X_{j_1}^{s}(U) X_{j_2}^{t}(U)` factorises because `X_j(U)=Σ Ω_{r1r2}Ω_{c1c2}D^{j}_{r1c1}(U^{s_1})D^{j}_{r2c2}(U^{s_2})` is constant in `U` (equal to `±||Ω_j||²`; for `D U D^{-1}` insert the invariant form; sign is absorbed in `A_i`). Therefore `A_full=C_1C_2||Ω_{j_1}||²||Ω_{j_2}||²=A_1A_2.` ∎ (Sign-independence was also checked explicitly on a synthetic cut-link network: full/(A1 A2)=1 for all four sign patterns.)

For each of the three area-10 reps, graph analysis finds exactly one separating link (`((0,0,0,0),0)` for A1,A2; `((0,1,0,0),0)` for A3). Components are a 5-node plane+boundary with spins all half and a 6-node component with spins all 1 (spin-1 cube). The exact DSU evaluator gives plane+boundary `1/8` and spin-1 cube `1/81` (and validates `χ²=1, χ⁴=2, χ⁶=5`, cube-half `1/16`). Hence `1/8·1/81=1/648`; three orbit sums: `32/648+32/648+16/648=80/648=10/81`.

### 1.3 Area-14 family B

No one-link split (four degree-4 corner links of the spin-3/2 face). Evaluate exactly with `src/exact_eval.py`: expand every character in fundamentals by Chebyshev (`χ_{1/2}=x`, `χ_1=x²-1`, `χ_{3/2}=x³-2x`, ...), then evaluate each fundamental trace-loop collection by an orientation-aware rollback DSU with `Z_4` potentials (`PotDSU`) and exact `Fraction` arithmetic. Results: B1 (orbit 16) = `1/2048` (2.93 s), B2 (orbit 8) = `1/2048` (3.29 s); `24/2048=3/256`. This is an independent exact evaluator (not earlier working reports/report code); it also re-evaluated all 433 all-half orbit reps in 1.19 s with zero deviations from the corrected report distribution. **Second independent exact check (`PROVED`):** the independent Gram-projector evaluator (`the working archive`, `src/crosscheck_gram.py` → `logs/crosscheck_gram.log`) gives for B1 the two fundamental Chebyshev terms `∫χ_{1/2}^{14+boundary...}` with face-0 multiplicity m=1: `1/1024` (0.33 s) and m=3: `5/2048` (811.68 s); hence `χ_{3/2}` amplitude `=5/2048-2·1/1024=1/2048`. Exact agreement between two independent exact evaluators.

### 1.4 All-half area sums (independent re-evaluation)

| area | supports | corrected amplitude distribution | corrected sum | old report (invalid) |
|---:|---:|---|---:|---:|
| 4 | 1 | `1/8 ×1` | `1/8` | same |
| 8 | 16 | `1/128 ×16` | `1/8` | same |
| 10 | 96 | `1/512 ×16, 1/128 ×80` | `21/32` | same |
| 12 | 308 | `1/2048 ×308` | `77/512` | `235/1536` (`300×1/2048 + 8×5/6144`) |
| 14 | 3424 | `1/8192 ×800, 1/2048 ×2600, 1/1024 ×24` | `89/64` | `1651/1152` |
| 16 | 16568 | `1/32768 ×7160, 1/8192 ×3136, 1/2048 ×6272` | `15007/4096` | `137023/36864` |

`src/eval_all_orbits.py` → `logs/eval_all_orbits.log` (433 rows, 52 mismatches against the old report `orbit_amps_16_py.csv`, distributions match report exactly). `src/verify_orbits.py` → `logs/verify_orbits.log` checks `full_16.txt` has 20,413 supports and the 64-symmetry orbit decomposition gives 339 area-16 orbits matching the orbit table.

---

## 2. Errata / reconciliation ledger (through `β¹⁶`)

- **report `BL_SERIES` (`research/BL_SERIES.md`):** all-half area-12/14/16 distributions and sums wrong (see table); `β¹²`: `-164737/849346560` → **`-165277/849346560`**; `β¹⁴`: `1542923/11890851840` → **`1515833/11890851840`**; `β¹⁶`: `-10111943129/24965081255116800` → **`-3427667/11415217766400`**. Higher-spin cost-16 terms `612010/531441`, `263/2304` → **`10/81`**, **`3/256`**. Cause: orientation-sign defect in `spinint_exact`/`spin_eval2` (`∫χ⁴=86/27` vs 2). report's BL trial coefficients (`23/48`, `19/432`, etc.) are separately superseded by report and are not touched here.
- **report:** all-half distribution/`β¹⁶` all-half coefficient correct; its higher-spin `OPEN` is now closed: add `+5/169869312 + 1/33554432` to `-4103867/11415217766400` → `-3427667/11415217766400`. Its `β`-Taylor order-14 root `1.206637411` is reproduced (`1.20663741070912`); its Bessel all-half-only root `1.210651917` is superseded by the full cost≤16 Bessel root `1.21064470859151` once the corrected higher-spin terms are included.
- **report:** its corrected `E_c1` `β¹⁶=-3427667/11415217766400`, KP roots (`1.210645`, `1.206712`), and report amplitude match are confirmed exactly; its quaternion-MC support for `1/648`, `1/2048` is now upgraded to exact proof. Its majorant `β≤0.018268` is sharpened to exact-rational certified `β≤0.0182684` (or `0.0182685` with tighter `e` bound).
- **report `4D_SERIES_HIGHER`:** its corrected amplitudes `1/648` (×80) and `1/2048` (×24) are confirmed; its Borel table is extended to area 16 here (`C_num=-8,372,560` with mixed cost-16). report's cumulative `-688976/π` is the area≤14+mixed value, not the full cost≤16 value once area-16 all-half is added.
- **report external survey:** no external result in the survey supplies or invalidates these internal series; all external conditional/3D/2D items remain context only (no actual-Wilson estimate).
- **Errata still valid from earlier slots (not re-litigated):** report support count 36→96 and `β_eff` corrections; report `λ` corrections; report orientation-defect audit; report BL trial corrections (`Q2=5/16 n'^2+1/2 n'`, `Q4lead=1/64`, staircase `C_∂→β²/8`).

---

## 3. Borel singularity radius, `E_k` asymptotics, and tolerance audits

### 3.1 Exact `t=2` coefficients through area 16

For `c_R R^A` with `r_{1/2}=2R`, `c_R=2^A A_sum`; `C_A=-2A c_R/π`; each higher-spin monomial `c∏r_j^{m_j}` has `C=-(2/π)(∏(2j+1)^{m_j})·(#half-integer factors)·c` (report closure theorem, re-used):

| bulk area | supports | amplitude sum | `c_R` | `C_num` | cumulative |
|---:|---:|---:|---:|---:|---:|
| 4 | 1 | `1/8` | 2 | `-16` | `-16` |
| 8 | 16 | `1/8` | 32 | `-512` | `-528` |
| 10 | 96 | `21/32` | 672 | `-13440` | `-13968` |
| 12 | 308 | `77/512` | 616 | `-14784` | `-28752` |
| 14 | 3424 | `89/64` | 22784 | `-637952` | `-666704` |
| 16 | 16568 | `15007/4096` | 240112 | `-7683584` | `-8350288` |
| mixed A | 80 | `10/81` | - | `-11520` | - |
| mixed B | 24 | `3/256` | - | `-10752` | - |
| **total cost≤16** | | | | **`-8372560`** | **`C=-8372560/π≈-2665068.62`** |

All `C_num` negative: no sign cancellation through area 16/cost 16. Nearest Borel singularity remains exactly `t=2` (each `R_j=I_{2j+1}/I_1` has radius 2; products/ratios/convolutions cannot create singularities inside `|t|<2`; integer-spin leading logs cancel but `E_u` remains nonzero), still strictly below `c_*=3π²/11=2.69171…` (`PROVED` formal Borel algebra; `NUMERICAL` sequence check). Lateral jump magnitude becomes `2|C_num|e^{-2β}=16,745,120 e^{-2β}` up to `1+O(β^{-1})` (bulk). The full 4D H2 cancellation/persistence remains `OPEN` exactly as in report (finite-support data only; all-area tail sign not proved; complex saddles/convolution coincidences open).

### 3.2 `E_k` tolerance audit

Exact `Fraction` power series through `k=100` (`src/extended_checks.py` → `logs/extended_checks.log`):

| term | target `E_lim` | `E80` (ratio) | `E90` (ratio) | `E100` (ratio) | `t_est80` | `k(1-ratio)` k=80,90,100 |
|---|---:|---:|---:|---:|---:|---|
| `240112 R^16` (area 16) | `7,683,584/π=2,445,760.7485` | 1,403,056.14 (0.5737) | 1,493,946.72 (0.6108) | 1,570,633.74 (0.6422) | 1.985723 | 34.11, 35.03, 35.78 |
| `1440 R^4 Q^6` (mixed A) | `11520/π=3666.9299` | 1516.28 (0.4135) | 1679.03 (0.4579) | 1820.48 (0.4965) | 1.976785 | 46.92, 48.79, 50.35 |
| `384 R^13 Q3` (mixed B) | `10752/π=3422.4679` | 1843.06 (0.5385) | 1975.93 (0.5773) | 2088.86 (0.6103) | 1.984184 | 36.92, 38.04, 38.97 |

`t_est80≈1.976-1.986` approaching 2 from below; raw `E_k` is still 36-59% below target at k=100 and `k(1-E_k/E_lim)` approaches a nonzero O(1) constant, confirming the `1/k` approach. Any quoted `1e-6` Richardson error at low k (earlier working reports) is a tolerance artifact (`NUMERICAL`); exact algebra fixes the limits. No sign flip or failure of `t=2` singularity appears.

### 3.3 Exact-rational majorant window

`e_up(β)` = degree-14 Taylor of `e^β` + geometric tail `β¹⁵/15!/(1-β/16)`; `w_up=e_up/(1+β²/8)-1`; exact `Fraction` evaluation of `20·e_rat·w_up`:

- `e_rat=27183/10000` (>e): β=91/5000 → `0.9962278982<1`; β=913/50000 → `0.9995345924<1`; exact boundary `β_c=0.018268444609902915…`; safe 7-decimal window **`β≤0.0182684`**.
- `e_rat=271828182845905/10¹⁴` (>e): β=913/50000 → `0.9995279106<1`, β=4567/250000 → `0.9999688114<1`; exact boundary `β_c=0.018268565904662627…`; safe 7-decimal window **`β≤0.0182685`**.

This sharpens the previously stated `β≤0.018268`/`0.01826` under the identical inequality (`PROVED` arithmetic). It does not rely on truncated `E_c1` and remains orders of magnitude below the crossover.

### 3.4 KP roots / truncation tolerance audit

`E^{(16)}` Taylor and exact-Bessel roots (Decimal 60-digit bisection); these are optimistic single-plaquette KP scales with cost≥18 omitted, **not** rigorous convergence thresholds:

| object | value | note |
|---|---:|---|
| `β`-Taylor order-16 root | `1.20671200965248` | corrected series |
| exact-Bessel cost≤16 root | `1.21064470859151` | corrected series |
| order-14 Taylor root (sanity) | `1.20663741070912` | matches report |
| all-half-only Bessel cost≤16 (report) | `1.210651917` | omits higher-spin terms; superseded |
| old report order-16 Taylor / Bessel | `1.206276` / `1.210242` | invalid (old series) |

Values `E^{(16)}(β)` (Taylor | Bessel): β=0.2 `1.24183797e-5 | 1.24183797e-5`; 0.5 `4.70889061e-4 | 4.70888993e-4`; 1.0 `7.55429415e-3 | 7.54170766e-3`; 1.2 `1.78572705e-2 | 1.75789303e-2`; 1.5 `7.97149272e-2 | 6.84632776e-2`; 1.8 `5.22851274e-1 | 3.11632251e-1`; 2.0 `1.95151228 | 8.48208106e-1`. `NUMERICAL` tolerance audit: Taylor-vs-Bessel discrepancy is 0.17% at β=1, 1.6% at 1.2, 14% at 1.5, 40% at 1.8 and 57% at 2.0; the β-Taylor truncation is unreliable at β≳1.4 and the Bessel-evaluated truncated series remains optimistic (cost≥18 omitted).

---

## 4. Files and reproducibility

All paths under `[redacted]/yang-mills/the working archive`:
- `REPORT.md` - this report.
- `src/exact_eval.py` - independent exact `SU(2)` character integral evaluator: orientation-aware rollback-DSU `FundEval` for fundamental trace loops + Chebyshev higher-spin expansion; pure stdlib `Fraction`.
- `src/verify_higher.py` → `logs/verify_higher.log` - evaluator validation, all 5 higher-spin orbit reps (factorisation for area-10, exact DSU for area-14), full corrected `β¹⁶` series (run ~10 s; includes `χ⁶` check ~2.5 s).
- `src/eval_all_orbits.py` → `logs/eval_all_orbits.log` - all 433 area≤16 orbit reps re-evaluated (1.19 s); distributions and 52 old mismatches.
- `src/higher_spin_orbits.py` - extracts the 5 higher-spin orbit-assignment rows and weighted support counts 80/24.
- `src/verify_orbits.py` → `logs/verify_orbits.log` - raw `full_16.txt` count 20,413, 64-symmetry orbits 339 at area 16, exact rep/orbit-size match.
- `src/series16.py` - exact series decomposition and old-vs-new `β¹⁶` checks.
- `src/extended_checks.py` → `logs/extended_checks.log` - Borel extension through area 16, exact `E_k` sequences to k=100, exact-rational majorant boundary, corrected KP roots/values (4 s).
- `src/enum_bulk.c`, `enum_bulk` (compiled), `data/bulk12_check.txt`, `data/bulk14_check.txt` - independent bulk boundary-XOR DFS enumeration through area 12/14: area 12 supports 421 `{4:1,8:16,10:96,12:308}`, 0.81M states, 2.7 s; area 14 supports 3845 `{4:1,8:16,10:96,12:308,14:3424}`, 7.95M states, 44 s. `cores` mode also available (not used for final claims).
- `src/sign_test.py` - synthetic sign-pattern check of the factorisation lemma.
- `src/crosscheck_gram.py` → `logs/crosscheck_gram.log` - exact Gram-projector cross-check of the two Chebyshev terms of Case B: m=1 term `1/1024` (0.33 s), m=3 term `5/2048` (811.68 s), giving `5/2048-2/1024=1/2048`; agrees with `src/exact_eval.py`.
- `data/bulk14_check.txt` (3845 lines), `data/bulk12_check.txt` (421 lines).

**Reproduce:** from this directory run `python3 src/verify_higher.py`, `python3 src/eval_all_orbits.py`, `python3 src/verify_orbits.py`, `python3 src/extended_checks.py`. No external Python packages; all arithmetic is `fractions.Fraction`/`decimal.Decimal`.

---

## 5. Credits and scope

Internal provenance: report `4D_SERIES_HIGHER` (corrected amplitudes and Borel tables), report `BL_SERIES` (raw support/orbit data `full_16.txt` and `orbit_amps_16_py.csv`, whose evaluator is audited here), report `LANDING_RG`, report `BOREL_WORLDSHEET` (Borel closure theorem), report (corrected-series audit, quaternion evaluator, MC), report (Gram-corrected all-half series and errata), report (orientation-defect audit and evaluator convention), report/294/320/001 (triage/survey context). No external code, Lean files, or unlicensed material were copied; no external result is claimed as a 4D Wilson proof. report's survey is credited as context only (it finds no external input closing `E/H1/H2/P`).

**Bottom line.** The exact coarse-activity `β¹⁶` coefficient is now `PROVED` as `-3427667/11415217766400` via exact resolution of both higher-spin cost-16 amplitudes (`10/81` and `3/256`), all all-half amplitudes are independently re-evaluated, the Borel `t=2` branch and lateral ambiguity are extended through area 16 (`C_num=-8,372,560`), the exact-rational rigorous window is sharpened to `β≤0.0182685`, and the corrected optimistic KP roots are `1.206712`/`1.210645`. Independent raw support enumeration through area 16 remains `OPEN`; actual 4D SU(2) Wilson `(BL)`/H2/`E`/mass gap remain `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
