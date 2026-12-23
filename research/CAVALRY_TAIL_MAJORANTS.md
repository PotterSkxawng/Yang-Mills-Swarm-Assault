# report - Cavalry Tail Majorants: exact β¹⁶/Borel/tail audits and errata

**Slot:** report (cavalry rapid exploitation; tail majorants, high-order polynomials, β¹⁶/area-16 series, Borel radius)
**Date:** 2026-12-23
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`. Every result here is finite exact algebra/arithmetic, a formal series, a numerical table, or an internal erratum; **no actual 4D SU(2) Wilson theorem, mass-gap statement, or top-tier/a breakthrough claim is made**. Actual Wilson `(M)`, `(H2)`, terminal landing, and the mass gap remain `OPEN`.

## 0. Verdict at a glance

1. **`PROVED` - full β¹⁶ coarse-activity coefficient resolved and independently checked.**
   \[
   E_{c1}(\beta)=\frac{\beta^4}{128}-\frac{\beta^6}{768}+\frac{\beta^8}{1536}
   +\frac{509\beta^{10}}{1105920}-\frac{165277\beta^{12}}{849346560}
   +\frac{1515833\beta^{14}}{11890851840}
   -\frac{3427667\beta^{16}}{11415217766400}+O(\beta^{18}).
   \]
   Decomposition: all-half areas 4-16 give `-4103867/11415217766400`; the two exact mixed-spin cost-16 families (`10/81` for `ρ_{1/2}^4 ρ_1^6`, `3/256` for `ρ_{1/2}^{13}ρ_{3/2}`) give `+161/(81·2^25)=+161/2717908992`. We independently re-evaluated representatives of both mixed families with our own oriented-epsilon exact `SU(2)` evaluator (and report `spin_eval`), obtaining per-support `1/648` (case A) and `1/2048` (case B); the report `spin_eval2` values `61201/4251528`, `263/55296` come from the missing oriented-epsilon sign, verified by `∫χ_{1/2}^4`: report gives `2`, report gives `86/27`. This confirms earlier working reports/earlier working reports and closes report's `OPEN` higher-spin entry. (report §0/§8 still lists full β¹⁶ as pending because its own result does not need it; it is now resolved.)
2. **`PROVED` - new Borel log coefficients at `t=2` and cumulative cost-16 coefficient.** Using the earlier working reports product rule `E_lim := -π C_log = 2 N_odd C ∏_f(n_f+1)`:
   - new area-16 all-half term `(15007/4096)ρ_{1/2}^{16}`: `E_lim/π = 7,683,584/π`;
   - mixed A/B unchanged: `11,520/π`, `10,752/π`;
   - cumulative bulk≤14 `666,704/π`; + mixed `688,976/π` (matches report); **full cost≤16 cumulative `8,372,560/π`**, i.e. `C_log^{≤16}(t=2) = -8,372,560/π`.
   Every term has `N_odd≥1`; no leading cancellation, and no higher-spin/area term introduces a Borel singularity inside `|t|<2` (nearest singularity remains `t=2 < c_*=3π²/11=2.69171`). Whether the full resummed 4D block-map/H2 Borel transform cancels the `t=2` branch remains `OPEN`/`CONJECTURE`.
3. **`PROVED` - sharper tail majorant via 3-term continued fraction; new report erratum/fix.**
   - Bessel recurrence gives `t_m=I_{m+1}/I_m=1/(a_m+t_{m+1})`, `a_m=2(m+1)/β`; hence the strictly sharper rational upper bound
     \[
     t_m < U_m^{(3)}(\beta):=\frac{1}{a_m+\dfrac{1}{a_{m+1}+1/a_{m+2}}}<\frac{1}{a_m}.
     \]
     This improves every geometric tail ratio `A_{n+1}/A_n`, `A_n=(n+1)^2 c_n`, over report/039's one-term bound; at β=50,N=118 the relative-tail majorant drops by `1.08%` (β=10,N=28: `0.62%`; β=5,N=16: `0.42%`; β=2.2,N=10: `0.17%`), with no change to integer `N_cert` grid at tested thresholds. The proof is a two-step positive continued-fraction inequality; code in `checks.py` §D.
   - **`ERRATUM` (report, inherited by report §1.1):** `su2_core.py:frac_delta_upper` computes `e^β` interval `(elo,ehi)` but returns `total_lo,total_hi` **without multiplying by `e^β`**. Thus the reported rational certificate `[1.95357771e-5,1.95490232e-5]` is for `S_14(5)=Σ_{n>14}(n+1)^2 c_n(5)` (our high-precision `S_14(5)=1.954341201e-5`), **not** `δ_14(5)=e^5 S_14(5)`. True value is `δ_14(5)=2.900499516e-3`; multiplying their interval by their `e^5` interval gives corrected rigorous interval `[2.899366e-3,2.901332e-3] < 1e-2`. The conclusion `δ_14(5)<1e-2` survives, but the displayed formula/value/rational certificate must be corrected. report's Num`[B]` N_cert table (computed with `log_c` + `beta`) uses the true `e^β`-weighted δ and is unaffected.
4. **`PROVED` (clarification) - two tail quantities in report vs report.** report/045 `N_cert` columns refer to the unweighted tail `T_N=Σ_{n>N}(n+1)^2 r_n = δ_N/(e^β c_0)` (at β=2.2: `6,8,10`), while report `δ_N≤10^{-2}` table is relative `δ_N=e^β Σ_{n>N}(n+1)^2 c_n` (at β=2.2: `7,9,11`; β=5: `14,16,19`; β=10: `25,28,31`). Both are consistent; the difference is the `e^β c_0` normalization, not an error.
5. **`NUMERICAL` - KP roots and low-N positivity polynomials confirmed.** Corrected roots: Bessel cost≤14 `1.217070194`; Bessel cost≤16 full (with exact mixed terms) `1.210644709`; β-Taylor order14 `1.206637411`; β-Taylor order16 full `1.206712010`. Low-N thresholds: N=1 `β=1.044456862` (`r_1=1/4`), N=2 `β=2.433180806` (`3r_2(1-3r_2)=r_1²`), N=3 `β=1.879012362` (`1-4r_1+9r_2-16r_3=0`).

## 1. Exact β¹⁶ and evaluator reconciliation (`PROVED` + exact evaluation)

- Exact rational recomputation from Bessel series in `y=β²` (`checks.py` §A, 43 PASS / 0 FAIL) reproduces `β⁴…β¹⁶` and the decomposition
  `[β¹⁶]E_c1 = -4103867/11415217766400 + 161/2717908992 = -3427667/11415217766400`.
- `check_w29_spin_eval.py` (`logs/w29_vs_w31.log`) executes the two exact `<Q>` binaries read-only on representatives (no sibling code edited):
  - report `spin_eval` (oriented epsilon): `∫χ⁴=2`, area-4 `1/8`, case A `1/648`, case B `1/2048` on both orbit reps;
  - report `spin_eval2` (missing `pair_orient` sign): `∫χ⁴=86/27`, case A `61201/4251528`, case B `263/55296`.
- Our own independent exact evaluator (Chebyshev `χ_1=χ_{1/2}²-1`, `χ_{3/2}=χ_{1/2}³-2χ_{1/2}`; oriented-epsilon matchings, exact rational arithmetic) also returned case A `1/648` and case B `1/2048`; case-A runtime is expensive (~10³ s) but case B is ~8 s. report MC (20M samples) and earlier working reports/report independent exact evaluators agree.
- Consequence: the report illustrative `+5126635471/24965081255116800` adds the invalid old `spin_eval2` mixed amplitudes; it is not a valid β¹⁶ alternative. report `BL_SERIES` β¹²/β¹⁴/β¹⁶ coefficients remain invalid (`ERROR`); earlier working reports/report corrected all-half distribution stands.

## 2. Borel radius / log coefficients at `t=2` (`PROVED` algebra + cited report hypergeometric closure)

Table (`E_lim = -π C_log`, exact rationals/integers):

| term/block | coefficient in `E_c1` | `N_odd` | `∏ dims` | `E_lim/π` |
|---|---:|---:|---:|---:|
| area 4 all-half | `1/8` | 4 | `2^4` | `16` |
| area 8 all-half | `1/8` | 8 | `2^8` | `512` |
| area 10 all-half | `21/32` | 10 | `2^10` | `13,440` |
| area 12 all-half | `77/512` | 12 | `2^12` | `14,784` |
| area 14 all-half | `89/64` | 14 | `2^14` | `637,952` |
| **area 16 all-half** | `15007/4096` | 16 | `2^16` | **`7,683,584`** |
| mixed A `ρ_{1/2}^4ρ_1^6` | `10/81` | 4 | `2^4 3^6` | `11,520` |
| mixed B `ρ_{1/2}^{13}ρ_{3/2}` | `3/256` | 14 | `2^13·4` | `10,752` |

Cumulative: bulk≤14 `666,704`; +mixed `688,976`; **+area16 all-half `8,372,560`** (per `π`). No factor/table entry in earlier working reports is contradicted; this simply extends the exact cumulative value to cost 16 after resolution of β¹⁶. The nearest Borel singularity of each finite Bessel-ratio term is `t=2`; products/ratios do not create singularities inside `|t|<2`, and integer-spin factors only cancel leading log while keeping the branch at `t=2`. Full nonperturbative cancellation along the 4D tower remains `OPEN`.

## 3. Tail majorants (`PROVED` lemma; `NUMERICAL` tables)

For `t_m=I_{m+1}/I_m`, `a_m=2(m+1)/β`:
`t_m=1/(a_m+t_{m+1})`. Since `t_{m+1}<1/a_{m+1}` gives a lower bound, and `t_{m+2}<1/a_{m+2}` gives `t_{m+1}>1/(a_{m+1}+1/a_{m+2})`, we obtain
\[
U_m^{(3)}:=\frac{1}{a_m+1/(a_{m+1}+1/a_{m+2})}<\frac{1}{a_m},\qquad
\frac{A_{n+1}}{A_n}=\Bigl(\frac{n+2}{n+1}\Bigr)^2t_{n+1}<\Bigl(\frac{n+2}{n+1}\Bigr)^2U_{n+1}^{(3)},
\]
where `A_n=(n+1)^2 c_n` and `c_{n+1}/c_n=t_{n+1}`. The finite CF-sum majorant (per-step CF ratios for 400 steps, then the proven elementary ratio tail) gives relative-tail reductions `0.17%,0.42%,0.62%,1.08%` at `(β,N)=(2.2,10),(5,16),(10,28),(50,118)`; the old constant-`q` bound is recovered as the first CF truncation. `N_cert` integer thresholds (`δ_N<10^{-2},10^{-4},10^{-6}`) for β=2.2,5,10 are `(7,9,11)`, `(14,16,19)`, `(25,28,31)` under both bounds at tested values.

**Erratum details (report / report):** `frac_delta_upper(Fraction(5),14,34)` returns `S_14(5)∈[1.95357771e-5,1.95490232e-5]`; its docstring says `δ_N=e^β...` but code never multiplies by `ehi`. Correct rigorous fix: multiply both endpoints by `frac_e_interval(5)` (`[148.4131591025766,148.4131591025766]` rounded) → `[0.0028993663880483786,0.002901332288998623]`; true `δ_14(5)=0.002900499515974...<0.01`. report's `run_checks.log` line 24 printed `1.95357771e-5` under the label `delta_14(5)`; report §1.1 repeats the mislabeled interval. Labels/formula only; conclusion `<1e-2` remains valid, but public copies of the certificate must say `S_14(5)` or multiply by `e^5`.

**Clarification (no erratum):** report `N_cert` tables use `T_N=Σ_{n>N}(n+1)^2 r_n` (unweighted); report `δ_N` is relative `e^β c_0 T_N`. E.g. at β=2.2 `N_cert(10^{-2})=6` (unweighted) vs `N(δ≤10^{-2})=7` (relative). Both follow the same ratio bound.

## 4. Low-N high-order positivity checks and KP roots (`NUMERICAL`)

For `q_N(θ)=Σ_{n=0}^N(n+1)r_n U_n(cosθ)`:
- N=1: `1+4r_1 cosθ≥0 ∀θ ⇔ r_1≤1/4`, threshold β=1.044456862;
- N=2: `(1-3r_2)+4r_1x+12r_2x²`, interior minimum at `x=-r_1/(6r_2)`, condition `3r_2(1-3r_2)≥r_1²`, threshold β=2.433180806 (`r_1≈0.49811304`, `r_2≈0.18113271`);
- N=3: endpoint minimum at x=-1, `1-4r_1+9r_2-16r_3=0`, threshold β=1.879012362.
All match report within quoted digits (`checks.py` §E).

KP roots from corrected coefficients (`checks.py` §C; double): Bessel cost≤14 `1.217070194`; Bessel cost≤16 full `1.210644709`; β-Taylor order14 `1.206637411`; β-Taylor order16 full `1.206712010`. (All-half-only cost≤16 Bessel `1.210651917` and Taylor `1.206726740` are report's intermediate values.)

## 5. Files and reproducibility

All in `[redacted]/yang-mills/the working archive`:
- `REPORT.md` - this report.
- `checks.py` → `logs/checks.log` - pure stdlib `fractions`/`decimal`/`math`; **43 PASS / 0 FAIL**: exact β-series, Borel `E_lim/π`, KP roots, CF tail majorant, report erratum (true `δ_14(5)`), low-N thresholds.
- `check_w29_spin_eval.py` → `logs/w29_vs_w31.log` - read-only exact comparison of report `spin_eval` vs report `spin_eval2` on `χ⁴`, area4, case A, case B-16, case B-8.
- `probe.py` - initial geometry probe (kept for transparency).

## 6. Credit / scope / OPEN

Campaign credits: report `4D_SERIES_HIGHER`/`spin_eval` (correct oriented exact evaluator and mixed-spin cost-16 values); report `BOREL_H2_REMAINDER` (hypergeometric closure and `t=2`); report `BL_SERIES`/`spin_eval2` (source of the sign-bug values; must not be quoted for β¹²-β¹⁶ or mixed terms); earlier working reports/report (tail bounds, positivity, report erratum to fix); earlier working reports (series/evaluator audit and all-half β¹⁶); report/087/090/091 (independent β¹⁶ resolution, orbit/enumeration, N=3 closure, Borel pending). No new external sources were used for these finite computations; external survey credit belongs to report/`external_research/HANDOFF.md`.

**Explicit OPEN:** actual 4D SU(2) Wilson coarse-action membership at crossover, `(H2)`/`(BL)`/`(X_avg)`, H2 uniform tail/remainder, full 4D Borel cancellation beyond termwise `t=2`, and the mass gap. No public statement should cite these finite series/tail/erratum results as a Wilson proof.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
