# report - Opening 10 (B1 Breach-Direct): exact β¹⁶ series, area-16 counts and exact spin-network checks

**Slot:** report · **Wave:** report · **Opening:** 10 (Exact series and spin-network enumeration) · **Role:** B1 Breach-Direct
**Snapshot:** 2026-12-23 · **Workdir:** `the working archive` (all writes; other slot files read-only)
**Labels used strictly:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`.
All positive results below are finite-support strong-coupling character-series algebra, exact SU(2) integrals, or formal power-series coefficients. **No actual 4D SU(2) Wilson mass-gap theorem, existence theorem, `(H2)` theorem, `(BL)` bound, or continuum claim is made.**

---

## 0. Verdict at a glance

1. **β¹⁶ coefficient closed as `PROVED` exact (`PROVED` formal + exact SU(2) character integrals).** The two remaining higher-spin cost-16 families of report are evaluated exactly by a new character-fusion method:
   - area 10, monomial ρ_{1/2}⁴ ρ₁⁶: 80 supports, **1/648** each, weighted **10/81** (old report `612010/531441` wrong);
   - area 14, monomial ρ_{1/2}¹³ ρ_{3/2}: 24 supports, **1/2048** each, weighted **3/256** (old report `263/2304` wrong).
   Hence
   \[
   E_{c1}(\beta)=\frac{\beta^4}{128}-\frac{\beta^6}{768}+\frac{\beta^8}{1536}
   +\frac{509\beta^{10}}{1105920}-\frac{165277\beta^{12}}{849346560}
   +\frac{1515833\beta^{14}}{11890851840}
   \boxed{-\frac{3427667\,\beta^{16}}{11415217766400}}+O(\beta^{18}),
   \]
   with β¹⁶ = all-half `−4103867/11415217766400` + mixed `161/2717908992`. This **closes the report `OPEN` β¹⁶ item** and **confirms report's `−3427667/11415217766400`**.
2. **Area-16 bulk support/amplitude table independently re-verified with two exact evaluators:** 433 orbit representatives (339 at area 16), 16,568 area-16 supports with distribution `7160×(1/32768)+3136×(1/8192)+6272×(1/2048)`, amplitude sum `15007/4096`; all 433 all-half orbits agree between the Gram-projector evaluator and the oriented-epsilon pairing evaluator.
3. **Errata reconciled:** report's table and arithmetic are correct for all 433 orbits and for β¹⁶; its log label “mismatch support count by area {12:1,14:11,16:40}” is actually the **orbit** count. report's “8 supports at area 12, 288 at area 14, and 8 at area 16” has the **area-16 support count wrong: 1,680 supports (40 orbits), not 8**; total mismatching supports are `8 + 288 + 1680 = 1976` (52 orbits). report's β¹⁶ `−4103867/11415217766400` is confirmed as the all-half part.
4. **Orientation/evaluator audit reconciled:** the legacy `86/27` (∫χ_{1/2}⁴) defect of report `spin_eval2`/`spinint_exact` and the earlier working reports/report pairing-loop defect audited by report are the same orientation-sign failure class; the corrected evaluators (Gram projector, report `spinint_fixed`, report `sn_v3` on 4-link loops) give `∫χ_{1/2}⁴=2`, `∫χ_{1/2}⁶=5`; all computations here use exact `Fraction` arithmetic and independent evaluators.
5. **Derived series through β¹⁶ (`PROVED` formal):**
   - `m1(t) = 1/8 t⁴ + 1/8 t⁸ + 21/32 t¹⁰ + 77/512 t¹² + 89/64 t¹⁴ + 1216855/331776 t¹⁶ + …`
   - `β_eff` through β¹⁶, including `β¹⁶ = −3125267/5707608883200`;
   - Wilson matching `E[χ₂]=t₂(β_eff)` through β¹⁶, including `β¹⁶ = −1658977/869730877440`.
6. **Borel singularity radius / table extended through area 16 (`PROVED` exact algebra):** every finite graph term has nearest Borel singularity exactly at **t = 2** (no singularity in `|t| < 2`) with exact leading log coefficient `C_log = −2 N_odd c ∏_f(n_f+1)/π`. New area-16 bulk term: `R¹⁶` coefficient `240112`, `C_log = −7683584/π`, target `E_lim = 7683584/π`, `E₈₀/target = 0.5737`, `E₉₀/target = 0.6108`, `t_est(80)=1.985723` (consistent with 2 from below). Cumulative all-fundamental bulk through area 16 = `−8350288/π`; adding mixed cost-16 (`−11520/π` and `−10752/π`) gives **−8372560/π** for cost ≤16 (all terms same sign; no cancellation in this truncation). All-order cancellation remains `OPEN`.
7. **Tolerance/window audit:** exact rational fine-animal majorant `20 e_rat w_up < 1` certified at β = 913/50000 = 0.01826 (`0.9995346…`), widening the certified window from 0.0182; corrected KP optimistic roots: Bessel full cost≤16 **1.210644709**, β-Taylor order-16 **1.206712010**, β-Taylor order-14 **1.206637411**; Padé poles remain non-certified diagnostics. No convergence radius of the full coarse activity is claimed.

---

## 1. Area-16 all-half enumeration and evaluator reconciliation

### 1.1 Independent re-evaluation (`PROVED` exact Fractions)

`checks.py` §A re-evaluates all **433** bulk all-half orbit representatives of report `orbit_amps_16_py.csv` (spanning the 2×2 coarse boundary loop plus plaquettes on the L=8 lattice) with two exact evaluators:

- **Gram-projector** evaluator (`gram_eval.py`, copied from earlier working reports): exact invariant Gram inverse at every link;
- **oriented-epsilon pairing** evaluator (`spinint_fixed_ref.py`, copied from report `spinint_fixed.py`): arbitrary-length loops, oriented ε edges.

They agree on **all 433 orbits**. Both agree with report `tables/audit_series16.csv` (`amp_fixed`) on every row.

| area | orbits | supports | corrected distribution (amplitude × count) | corrected sum | old report sum |
|---:|---:|---:|---|---:|---:|
| 4 | 1 | 1 | 1/8 × 1 | 1/8 | 1/8 |
| 8 | 1 | 16 | 1/128 × 16 | 1/8 | 1/8 |
| 10 | 4 | 96 | 1/512 × 16, 1/128 × 80 | 21/32 | 21/32 |
| 12 | 12 | 308 | 1/2048 × 308 | 77/512 | 235/1536 |
| 14 | 76 | 3424 | 1/8192 × 800, 1/2048 × 2600, 1/1024 × 24 | 89/64 | 1651/1152 |
| 16 | 339 | 16568 | 1/32768 × 7160, 1/8192 × 3136, 1/2048 × 6272 | 15007/4096 | 137023/36864 |

Mismatches against report: **52 orbit representatives / 1976 supports**:
- area 12: **1 orbit / 8 supports** (`5/6144 → 1/2048`);
- area 14: **11 orbits / 288 supports** (`11/18432 → 1/2048`, `43/27648 → 1/1024`);
- area 16: **40 orbits / 1680 supports** (five old amplitudes collapse to `1/8192` or `1/2048` or `1/32768`).

**Errata:** report §0.1 says “8 supports at area 12, 288 at area 14, and 8 at area 16” and §1 says “52 orbit reps (8 at area 12, 36 at area 14, 8 at area 16)”; both area-16 entries are slips for **1680 supports / 40 orbits**, and the §1 orbit counts should be **1 / 11 / 40**. report `logs/audit_series16.log` prints `mismatch support count by area {12:1,14:11,16:40}`; those are **orbit** counts, while the support counts are `{12:8,14:288,16:1680}`.

### 1.2 Evaluator-orientation reconciliation (`AUDIT` / `PROVED`)

- `gram_eval.eval_fund_paths` and report `spinint_fixed.eval_loops` both return `∫χ_{1/2}²=1`, `∫χ_{1/2}⁴=2`, `∫χ_{1/2}⁶=5` (checks §E).
- The legacy report `spin_eval2`/`spinint_exact` value `86/27` (and `145/9` for sixth moment) is the orientation-sign defect class audited independently by report (legacy undirected loop walk) and report; it is **not** used here.
- report's `sn_v3` fixes the same class of defect via rollback `Z₄` potentials; its corrected abstract F=2 values (12 negatives `−1/2, −1/3`) and its retraction of report check D stand unchanged. report's two-cube/weight-≤10 invariance range is compatible with the corrections (which first occur in the boundary-supported coarse-orbit amplitudes at area 12, not in the 2⁴ weight-≤10 census).
- New cross-check: a third exact method (`fusion_check.py`, §2) agrees with both evaluators on the first orbit of every area 4-16.

---

## 2. Higher-spin cost-16 terms: exact evaluation by character fusion (`PROVED`)

### 2.1 Which terms exist

Enumerating all passing spin assignments with total cost `Σ 2j_f ≤ 16` over the 433 orbit reps (the same local parity + triangle condition used in report `series_full_16.py`) finds **exactly two** higher-spin monomial families:

| family | area | labels / monomial | orbit jobs | supports |
|---|---:|---|---:|---:|
| A | 10 | 4×ρ_{1/2}, 6×ρ₁ (`ρ_{1/2}⁴ ρ₁⁶`) | 3 (orbit sizes 32,32,16) | 80 |
| B | 14 | 13×ρ_{1/2}, 1×ρ_{3/2} (`ρ_{1/2}¹³ ρ_{3/2}`) | 2 (orbit sizes 16,8) | 24 |

### 2.2 Exact fusion identities (`PROVED`)

For any SU(2) irrep of dimension `d_j=2j+1` and matrices `A,B,C,D` in that irrep:

\[
\int \operatorname{Tr}(A U B)\,\operatorname{Tr}(C U^{-1} D)\,dU=\frac1{d_j}\operatorname{Tr}(A D C B)\quad\text{(cyclic)},
\]
\[
\int \operatorname{Tr}(A U B U^{-1})\,dU=\frac1{d_j}\operatorname{Tr}(A)\operatorname{Tr}(B)
\]
(the second splits one trace into two; trivial empty words contribute `Tr(I)=d_j`).

Every degree-2 link in all five jobs connects two loops of the **same spin**; choosing loop orientations (reversing a loop leaves `χ_j(g)=χ_j(g^{-1})` invariant) makes every degree-2 link oppositely traversed - solved and asserted by `orient_words` in `fuse_words.py` for all five jobs. Fusing all 22 (case A) or 24 (case B) degree-2 links is therefore exact and leaves only the special degree-4 link(s):

- **Case A (all three orbit jobs):** prefactor `1/3888`; residual two words are `V V^{-1}` in spins 1/2 and 1, giving `Tr(I₂)·Tr(I₃)=2·3=6`; amplitude `6/3888 = 1/648`. Weighted sum `80/648 = 10/81`.
- **Case B (both orbit jobs):** prefactor `1/2048`; residual four length-4 words in the four special links `a,b,c,d`: one spin-3/2 word and three spin-1/2 words. The spin-3/2 word and all three half words are conjugate in the free group to `g=Y^{-1}X` or `g^{-1}` (verified by cyclic-reduction conjugacy tests; `X=ab`, `Y=dc`), and every link appears once in `g`, so `g` is Haar-distributed. The residual integral equals
  \[
  \int_{SU(2)}\chi_{3/2}(g)\,\chi_{1/2}(g)^3\,dg
  =\int\chi_{3/2}(\chi_{3/2}+2\chi_{1/2})\,dg=1
  \]
  because `χ_{1/2}³ = χ_{3/2}+2χ_{1/2}` and characters are orthonormal. Amplitude `1/2048`; weighted sum `24/2048 = 3/256`.
- **Independent corroboration:** report's quaternion S³-moment evaluator and 20M-sample Monte Carlo give per-support `0.00161587 ± 2.29e-4` (z=+0.32 vs 1/648) and `0.000858 ± 2.36e-4` (z=+1.56 vs 1/2048), excluding the old report values by 55.9σ and 16-20σ. The fusion proof here is exact rational arithmetic.

### 2.3 Exact β¹⁶ recombination (`PROVED`)

With `t_{1/2}=2I₂/I₁`, `t₁=3I₃/I₁`, `t_{3/2}=4I₄/I₁` (exact series to β¹⁶):
- all-half contribution to β¹⁶ = **−4103867/11415217766400**;
- mixed A = `(10/81)[β¹⁶] t₁⁴ t₁₂⁶ = 5/169869312`; mixed B = `(3/256)[β¹⁶] t_{1/2}¹³ t_{3/2} = 1/33554432`; sum **161/2717908992**;
- total β¹⁶ = **−3427667/11415217766400**, matching report. Using the old report higher-spin values would give `+5126635471/24965081255116800` (opposite sign).

---

## 3. Corrected series and derived coefficients through β¹⁶ (`PROVED` formal fractions)

| quantity | coefficients |
|---|---|
| `E_c1(β)` | β⁴ `1/128`, β⁶ `−1/768`, β⁸ `1/1536`, β¹⁰ `509/1105920`, β¹² `−165277/849346560`, β¹⁴ `1515833/11890851840`, **β¹⁶ `−3427667/11415217766400`** |
| β¹⁶ by area (all-half) | 4: `91589/5707608883200`; 8: `2753/3397386240`; 10: `−217/16777216`; 12: `539/100663296`; 14: `−623/12582912`; 16: `15007/268435456` |
| `m1(t)` | t⁴ `1/8`, t⁸ `1/8`, t¹⁰ `21/32`, t¹² `77/512`, t¹⁴ `89/64`, **t¹⁶ `1216855/331776`** |
| `β_eff` | β⁴ `1/64`, β⁶ `−1/384`, β⁸ `1/768`, β¹⁰ `509/552960`, β¹² `−330419/849346560`, β¹⁴ `3030721/11890851840`, **β¹⁶ `−3125267/5707608883200`** |
| `E[χ₂]=t₂(β_eff)` | β⁸ `1/32768`, β¹⁰ `−1/98304`, β¹² `7/1179648`, β¹⁴ `389/141557760`, **β¹⁶ `−1658977/869730877440`** |

Checks reproduce report's β≤14 values exactly and extend them to β¹⁶.
- **KP optimistic scales (`NUMERICAL`, non-rigorous truncations):** Bessel full cost≤16 root **1.210644709**; β-Taylor order-16 root **1.206712010**; β-Taylor order-14 root **1.206637411**; at β=1.8/2.0 Bessel cost≤16 sums are `0.311632`/`0.848208` vs Taylor16 `0.522851`/`1.951512` (truncation divergence persists).
- **Padé poles (`NUMERICAL`, non-certified):** `[2/2] 1.3185`; `[3/2] 1.2799, 3.1515`; `[2/3] 1.4678, 1.5683`; `[3/3] 1.4672, 1.5671`.
- **Rigorous fine-animal window (`PROVED` arithmetic):** `20 e_rat w_up < 1` at β=913/50000=0.01826 (`0.9995346…`); no convergence radius beyond this majorant is proved for the full coarse activity.

---

## 4. Borel singularity radius and tolerance audit

### 4.1 Exact nearest singularity at t=2 through area 16 (`PROVED` algebra; NUMERICAL asymptotics)

For `R=I₂/I₁`, `Q=I₃/I₁`, `Q₃=I₄/I₁`, the report zero-balanced hypergeometric rule gives every finite product/ratio term Borel transform analytic in `|t|<2` with a logarithmic singularity at **t=2**; for `c ∏_f ρ_{n_f/2}`:

\[
C_{\log}(t=2)=-\frac{2 N_{\rm odd}}{\pi}\,c\prod_f (n_f+1).
\]

Extended table (bulk lattice; all terms positive amplitude so all `C_log<0`):

| area | supports | amplitude sum | coeff of R^A | C_log | E₈₀/target | E₉₀/target | t_est(80) |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 4 | 1 | 1/8 | 2 | −16/π | 0.9084 | 0.9182 | 1.997509 |
| 8 | 16 | 1/8 | 32 | −512/π | 0.7791 | 0.8014 | 1.993548 |
| 10 | 96 | 21/32 | 672 | −13440/π | 0.7216 | 0.7489 | 1.991580 |
| 12 | 308 | 77/512 | 616 | −14784/π | 0.6684 | 0.6996 | 1.989620 |
| 14 | 3424 | 89/64 | 22784 | −637952/π | 0.6192 | 0.6536 | 1.987668 |
| **16** | **16568** | **15007/4096** | **240112** | **−7683584/π** | **0.5737** | **0.6108** | **1.985723** |

Targets `E_lim = 2A·c_R/π` for area 16: `7683584/π = 2445760.7485…`. Mixed cost-16 terms (unchanged corrected values): A `1440 R⁴Q⁶`, target `11520/π`, `t_est(80)=1.976785`; B `384 R¹³Q₃`, target `10752/π`, `t_est(80)=1.984184`.

- **Cumulative all-fundamental bulk C_log:** through area 14 `−666704/π`; **through area 16 `−8350288/π`**.
- **Adding mixed cost-16** `−11520/π −10752/π = −22272/π` gives **−8372560/π** for bulk cost ≤16. (report's `−688976/π` omitted the area-16 all-half term; it remains correct only for the area≤14 + mixed-cost-16 truncation.)
- **Radius statement:** every included term has Borel radius **exactly 2** (log singularity at 2, analytic in `|t|<2`), so truncated cost-16 bulk series has a non-removable `−8372560/π·log(1−t/2)` branch at t=2; t=2 lies below `c_*=3π²/11=2.691710`. Cancellation in the full all-spin/all-area sum remains `OPEN` (requires all-area resummation and positivity/control of higher supports; not claimed).

### 4.2 Tolerance audit summary

- Exact rational arithmetic throughout `checks.py` (66 PASS), `fusion_check.py` (all 10 PASS-like asserts), `borel16.py`.
- report `E_k`, `t_est`, majorant values reproduce; new area-16 row and cumulative sums added.
- **Errata:** report mismatch-support count at area 16 (`8 → 1680`); report log field mislabels orbit counts as support counts; report β¹⁶ `OPEN` now closed; report `spin_eval2` old β¹²/β¹⁴/β¹⁶ and mixed amplitudes invalid; old report higher-spin path gives `+5126635471/24965081255116800`; all report β≤14, BL-trial and `β_eff` corrections stand.

---

## 5. Claim status table

| Item | Result | Label |
|---|---|---|
| 433-orbit all-half re-evaluation by Gram + oriented-epsilon | identical; area-16 dist `7160/3136/6272`, sum `15007/4096` | `PROVED` exact finite |
| Mismatch totals vs report | 52 orbits; supports 8 (area12) + 288 (area14) + 1680 (area16) = 1976 | `PROVED` exact |
| report area-16 mismatch-support count | `8` is a typo; correct `1680` (40 orbits) | `COUNTEREXAMPLE` to stated count |
| Higher-spin cost-16 amplitudes | case A `1/648` (80 supports → `10/81`), case B `1/2048` (24 → `3/256`) | `PROVED` exact fusion + character algebra; corroborated by report quaternion/MC |
| β¹⁶ coarse-activity coefficient | `−3427667/11415217766400` = all-half `−4103867/…` + mixed `161/2717908992` | `PROVED` formal |
| `m1(t)`, `β_eff`, Wilson matching through β¹⁶ | table §3; `m1` t¹⁶ `1216855/331776`; `β_eff` β¹⁶ `−3125267/5707608883200`; `E[χ₂]` β¹⁶ `−1658977/869730877440` | `PROVED` formal |
| Borel radius / leading log through area 16 | every finite term nearest singularity t=2; area16 `C_log=−7683584/π`; cumulative bulk cost≤16 `−8372560/π`; `t_est80=1.985723` | `PROVED` algebra + `NUMERICAL` |
| Full all-area/all-spin t=2 cancellation | not proved/refuted | `OPEN` |
| Actual 4D SU(2) Wilson mass gap / `(H2)` / `(E)` | unchanged | `OPEN` |

---

## 6. Files (all under `the working archive`)

- `REPORT.md` - this report.
- `checks.py` → `checks.log` (**66 PASS / 0 FAIL**, exact Fractions; ~15 s): orbit re-evaluation, fusion mixed amplitudes, β¹⁶ series/derived, Borel table, evaluator identities.
- `fusion_check.py` → `fusion_check.log` (all five higher-spin orbit jobs; free-group conjugacy + fusion exact outputs); `fusion_results.json`.
- `find_mixed_jobs.py` → `mixed_jobs.json` (passing assignments enumeration); `fuse_words.py`; `eval_fusion.py`; `eval_mixed.py` (alternative/Direct Chebyshev evaluator; log only).
- `audit_orbits.py` → `audit_orbits.log`, `orbit_reeval.csv`; `borel16.py` (area-16 E_k/t_est extension); `derive_series.py`; `inspect_geometry.py`, `check_orientability.py`, `print_caseB_words.py` (diagnostics).
- `gram_eval.py` (Gram projector, copied from earlier working reports) and `spinint_fixed_ref.py` (oriented-epsilon, copied from report) for independent cross-checks; `orbit_amps_16.csv` (report input snapshot), `audit_series16_W36_307.csv` (report table snapshot), `reference_w36_339_series.py` (read-only reference copy), `sn_v3.py` (report evaluator, read-only reference copy).

Reproduce: `cd the working archive && python3 checks.py && python3 fusion_check.py && python3 borel16.py`.

---

## 7. Scope, credits, and external-input statement

- **Internal credit:** builds on report `BL_SERIES` (orbit table/series to extend), report `4D_SERIES_HIGHER` (corrected evaluator/Borel table), report/024/028 (series corrections), report (orientation audit/sn_v3), report (series/tolerance audit), report (Gram audit/BL trial errata), report/276 and earlier working reports/report (Borel hypergeometric/log rules and finite-support context), and report external survey (context only).
- **External work:** no external result is used as a mathematical input in this slot's proofs. Context credits remain: Shoal `shoal/yang-mills-mass-gap` issues #8/#11; an external public claim October package `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0); Alpöge-Sussman `ethanwsussman/Yang--Mills-LLM-experiment` (cite only; unlicensed, no files copied); `bharathsrivats/fisher-lorentz-formalization` (Apache-2.0; strong-coupling area-law Lean templates inspected only at README/title level, not adapted: our exact arithmetic was independently coded in pure stdlib); Goldstein-Guevara `qed3-mass-gap` and Armstrong `balaban-lean` (Apache-2.0, existence/adjacent 3D context only); report report and `external_research/HANDOFF.md` for the survey snapshot. No external data/files were copied into this slot beyond the internal campaign files listed above.
- **Limits:** finite-support formal series and finite exact SU(2) integrals only; no claim about convergence of the full coarse activity beyond the certified majorant window, no all-order Borel cancellation, no actual-Wilson theorem.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
