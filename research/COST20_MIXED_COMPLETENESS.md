# earlier report - Cost-20 mixed-spin completeness, exact new cost-20 families, and partial β²⁰ / Borel t=2 ledger

**Slot:** earlier report (Exploitation Reserve: UV-wing/Borel/series, C09/C21) · **Wave:** report · **Date:** 2026-12-23
**Labels (stated once at end):** all finite algebraic/enumeration statements below are `PROVED` (exact computer-assisted where noted); conditional statements are `PROVED-CONDITIONAL`; area-20 support enumeration, full β²⁰, exact all-order Borel cancellation, and all actual 4D SU(2) Wilson `(H2)`/existence/mass-gap claims are `OPEN`.

---

## 0. Verdict at a glance

1. **New theorem (`PROVED`, exact exhaustive classification): cost-20 mixed-spin completeness.** Through total activity cost 20, the only mixed-spin monomials in the one-step `b=2` coarse activity `E_{c1}(β)` are the two known cost-16 families A, B and **two new cost-20 families C, D**:
   \[
   \begin{aligned}
   A&=\frac{10}{81}\rho_{1/2}^{4}\rho_{1}^{6} &&(\text{area }10,\;80\text{ supports}),\\
   B&=\frac{3}{256}\rho_{1/2}^{13}\rho_{3/2} &&(\text{area }14,\;24\text{ supports}),\\
   C&=\frac{35}{216}\rho_{1/2}^{8}\rho_{1}^{6} &&(\text{area }14,\;1632\text{ supports}),\\
   D&=\frac{27}{1024}\rho_{1/2}^{17}\rho_{3/2} &&(\text{area }18,\;864\text{ supports}).
   \end{aligned}
   \]
   There is **no** mixed-spin term of total cost 17, 18, or 19, and no other term at cost 20. This closes the cost-20 mixed-spin classification posed as Attack A in earlier report.
2. **New exact amplitudes (`PROVED`, exact spin-network evaluation).** Every cost-20 mixed assignment was evaluated exactly: family C has distribution `1584 × 1/10368 + 48 × 1/5184 = 35/216`; family D has `864 × 1/32768 = 27/1024`. Families A, B reproduce the inherited `80 × 1/648 = 10/81`, `24 × 1/2048 = 3/256`. An independent exact C evaluator (`fast_fund`) matches all 7 completed mixed orbit checks (3 A, 2 B, 2 C orbits) with 0 mismatches.
3. **Exact partial β²⁰ coefficient and decomposition (`PROVED` conditional on the missing area-20 all-half sum `A20`).**
   \[
   E_{c1}(\beta)\big|_{\beta^{20}}
   =\frac{57\,453\,578\,057}{21\,917\,218\,111\,488\,000}+\frac{A_{20}}{2^{20}},
   \qquad
   \frac{57\,453\,578\,057}{21\,917\,218\,111\,488\,000}
   =2.621390076274574\times10^{-6}.
   \]
   The known part decomposes exactly as
   `area≤18 all-half Bessel corrections 57060613457/21917218111488000` + `mixed A 641/130459631616` + `mixed B 413/64424509440` + `new mixed C 35/14495514624` + `new mixed D 9/2147483648`.
   Only the area-20 all-fundamental leading term `A20/2^20` remains missing; enumerating area-20 supports was started but is not certified here and remains `OPEN`.
4. **Borel `t=2` leading-log ledger through cost 20 (`PROVED` finite algebra; cumulative sign conditional on `A20`).** New families C and D both have positive amplitudes and negative leading-log numerators:
   \[
   C_{\log}^{C}=-\frac{483\,840}{\pi},\qquad
   C_{\log}^{D}=-\frac{497\,664}{\pi},\qquad
   C_{\log}^{(\le20,\;\text{known})}=-\frac{33\,016\,720}{\pi}.
   \]
   Adding the missing area-20 all-half contribution `-\frac{40\cdot 2^{20} A_{20}}{\pi}=-\frac{41\,943\,040 A_{20}}{\pi}` preserves strict negativity iff `A20 > -33016720/41943040 = -412709/524288 ≈ -0.78718`. Thus the termwise no-cancellation conclusion through cost 20 is now a sharp, quantitative `PROVED-CONDITIONAL` statement with the area-20 coefficient as the single load-bearing input; if `A20 > 0`, earlier report's positive-aggregate-coefficient theorem also extends through cost 20.

---

## 1. Cost-20 mixed-spin completeness theorem

### 1.1 Setup and grading

Write `ρ_{n/2}(β)=(n+1)I_{n+1}(β)/I_1(β)`, so `ρ_{n/2}(β)=β^n(1+O(β²))` with `n=2j`. A support `S` is a connected set of plaquettes with mod-2 boundary equal to the straight 2×2 coarse loop `B0`; `|S|=area`. In the exact SU(2) spin-network expansion,
\[
E_{c1}(\beta)=\sum_{S:\partial S=B_0}\sum_{\{n_f\ge1\}}A_S(\{n_f\})\prod_{f\in S}\rho_{n_f/2}(\beta),
\qquad \text{cost}(S,\{n_f\})=\sum_{f\in S}n_f.
\]
At every link of degree 2 the two incident faces (or face and boundary) fuse to equal spin, forming a **patch**; the patch touching the boundary is **fixed** to `n=1`. Links of degree ≥3 impose the SU(2) fusion constraint: the multiset of `twoj=n` labels (boundary contributes copies of `1`) must have even sum and largest entry no greater than the sum of the others. Hence
\[
\text{cost}=\text{area}+\sum_{p\text{ free patch}} |p|\,(n_p-1).
\]
Every support area is even (closed 2-cycles on `8^4` below area 24 are sums of cube boundaries of area 6), and `n=1` on every fixed patch.

### 1.2 Theorem (cost-20 mixed-spin completeness)

**Theorem 1.1.** *For the one-step `b=2` coarse activity `E_{c1}` on the `8^4` torus:*
1. *The only mixed-spin configurations (`n_f>1` for at least one face) of total activity cost ≤20 are the four families A, B, C, D in §0, with support counts 80, 24, 1632, 864 respectively.*
2. *There is no mixed-spin configuration of total cost 17, 18, or 19, and no cost-20 mixed configuration other than C and D.*
3. *No mixed configuration can occur on a support of area 20 because `20 + extra > 20`.*

**Proof / exhaustive exact certification.**
- *Support universe.* The certified area≤18 support list has 122,029 entries with per-area counts `(4:1, 8:16, 10:96, 12:308, 14:3424, 16:16568, 18:101616)`. The independent enumerations of earlier report (`data18.txt`) and earlier report (`full_18_clean.txt`) are set-equal (audited here: 122,029 entries, 0 differences); both are certified boundary/connectivity-clean in the parent campaigns. Area-20 supports have `extra=0`, so cannot be mixed.
- *Exact enumeration over all supports.* For every one of the 122,029 supports, `cost20_census.py` performs the degree-2 patch decomposition, records all degree≥3 fusion constraints (handles degrees 2,4,6,8), and recursively enumerates **every** free-patch spin assignment with total cost ≤20, testing the exact parity and polygon fusion constraints. The output is the complete mixed-assignment inventory: only area 10 cost 16 (80 supports), area 14 cost 16 (24 supports), area 14 cost 20 (1632 supports), area 18 cost 20 (864 supports); no assignment exists at cost 17, 18, or 19. The 84 distinct support patch-structure types across areas ≤18 are reduced to the candidate rows; every candidate row was re-audited to have labels constant on patches, fixed patches `n=1`, exact signature/cost equation, valid constraints, and boundary `B0`.
- *Structure decomposition of the new families.* Family C splits as 48 supports of patch structure `((1,free),(3,fixed),(5,free),(5,free))` (one spin-1 block on the size-1 and one size-5 patch, the other size-5 and fixed patch half-integer) plus 1584 supports of structure `((6,free),(8,fixed))` with one or two degree-4 fusion links (96 + 64 two-constraint subtypes and 832 + 592 one-constraint subtypes; exact subtypes logged in `logs/mixed_structures.log`). Family D splits into five structural subtypes of the free size-1 patch with additional free size-5 patches carrying `n=1`; all have the single `n=3` face on the size-1 patch (`496+144+48+96+80=864`).
- *Exact amplitudes.* Evaluating every assignment: family C gives `1584 × 1/10368 + 48 × 1/5184 = 35/216`; family D gives `864 × 1/32768 = 27/1024`. Families A/B reproduce `10/81` and `3/256`. ∎

**Remark 1.2 (why C is new relative to earlier report).** earlier report's cost-18 proof bounded the area-14 size-6 free patch as costing `14+6=20`, beyond its budget 18. At budget 20 it contributes exactly family C. Area-18 supports additionally contain free size-1 patches; the unique admissible `n=3` assignment (extra 2) is family D. No `n=5` or larger assignment survives the fusion polygon.

---

## 2. Exact β²⁰ decomposition and Borel t=2 ledger

### 2.1 Exact series (partial β²⁰)

Using exact `Fraction` Bessel-ratio series through order β²⁰ (`src/series20.py`), all coefficients β⁴…β¹⁸ reproduce the inherited exact values (β¹⁶ `−3427667/11415217766400`, β¹⁸ `−5694677477/547930452787200`). The β²⁰ coefficient, with the two new cost-20 mixed families included, is
\[
\boxed{\ [\beta^{20}]E_{c1}=\frac{57\,453\,578\,057}{21\,917\,218\,111\,488\,000}+\frac{A_{20}}{2^{20}}\ },
\]
where `A20` is the (uncomputed) exact area-20 all-fundamental amplitude sum. Decomposition of the known part:

| contribution to β²⁰ | exact value |
|---|---:|
| area≤18 all-half Bessel corrections | `57060613457/21917218111488000` |
| mixed A correction | `641/130459631616` |
| mixed B correction | `413/64424509440` |
| **new** mixed C leading (`(35/216)(1/2)^8(1/8)^6`) | `35/14495514624` |
| **new** mixed D leading (`(27/1024)(1/2)^17(1/48)`) | `9/2147483648` |
| **known sum** | `57453578057/21917218111488000` |
| area-20 all-half leading | `A20 / 2^20` (OPEN) |

The known partial value is positive `2.621390076274574e-6`; full β²⁰ is positive iff `A20 > -57453578057/20901888000 ≈ -2.7487`. (This is a genuine O(1) threshold, not a vacuous bound: actual `A20` is expected of order unity, so the sign of `A20` is genuinely load-bearing until area-20 is enumerated.)

### 2.2 Borel `t=2` leading-log table

For a monomial `C ∏_f ρ_{n_f/2}^{m_f}` the exact leading logarithmic coefficient at `t=2` is
\[
C_{\log}(t=2)=-\frac{2}{\pi}\,C\,\Big(\prod_f(n_f+1)^{m_f}\Big)\,N_{\rm odd},
\qquad N_{\rm odd}=\sum_{n_f\ \mathrm{odd}}m_f .
\]
Through cost 20 (available terms):

| term | cost | `C_num := π C_log` | cumulative `C_num` |
|---|---:|---:|---:|
| area 4-18 all-half (sum) | 4-18 | `−32012944` | `−32012944` |
| mixed A | 16 | `−11520` | `−32024464` |
| mixed B | 16 | `−10752` | `−32035216` |
| **new mixed C** | 20 | `−483840` | `−32519056` |
| **new mixed D** | 20 | `−497664` | `−33016720` |
| **area-20 all-half (missing)** | 20 | `−41943040 A20` | `−33016720 − 41943040 A20` |

Thus, conditional on `A20 > -412709/524288 ≈ -0.78718`, the leading logarithmic coefficient through cost 20 remains strictly negative, extending the termwise no-cancellation ledger of earlier report/153/earlier report by one order. This is a genuine improvement over the inherited negative ledger: the new mixed families are both sign-aligned (`C_num<0`), while the only unknown term is the area-20 all-half aggregate. The individual-support amplitude negativity first seen at area 18 does not create sign cancellations in the new mixed aggregate coefficients.

---

## 3. Red-team audit and reproducibility

**Audit driver:** `python3 the working archive report/src/audit_cost20.py` → `logs/audit_cost20.log`, **23 PASS / 0 FAIL** (~7 s, pure stdlib `Fraction`). Checks: support-list equality and counts; all 2,600 candidate rows label/patch/constraint/cost validity; all candidate boundaries `B0`; exact family distributions and sums; exact β²⁰ partial fraction and C/D leading coefficients; exact Borel numerators; `A20` sign threshold; and fast_fund independent-evaluator matches.

**Auxiliary files and logs.**
- `src/cost20_census.py` → `tables/mixed_candidates_16_20.csv` (2,600 rows), `logs/cost20_census.log`, `logs/cost20_census.out` (inventory and family summary).
- `src/classify_mixed_candidates.py` → `logs/mixed_structures.log` (structural subtypes).
- `src/eval_sr_all.py` → `logs/sr_all.out`: exact earlier report `spin_reduce.evaluate` on all 2,600 candidate rows in 19 s; A `{1/648:80}`, B `{1/2048:24}`, C `{1/10368:1584, 1/5184:48}`, D `{1/32768:852}` with 12 multiple-word failures.
- `src/eval_D_failures.py` → `logs/D_failures.out`: the 12 failed D supports (all area 18, 18 faces) evaluated independently by earlier report exact oriented-epsilon DSU `eval_support(..., method='dsu')`, each returning `1/32768`, giving D total `864 × 1/32768 = 27/1024`.
- `src/eval_mixed_fast.py`, `src/prep_mixed_jobs.py`, `src/fast_fund.c` (copied read-only from earlier report) and `work/mixed_vals.txt`: independent C evaluator cross-check; completed orbits 0-6 (3 A, 2 B, 2 C) match spin_reduce exactly (`logs/mixed_orbit_eval.out`, partial).
- `src/orbit_reduce_labeled.py` → `logs/mixed_orbits.log` (59 labeled orbits: A 3, B 2, C 32, D 22; orbit images all lie in candidate set).
- `src/series20.py` → `logs/series20_exact.log`: exact β²⁰ decomposition and Borel ledger.
- `src/orbit20.py`, `src/eval20.py`, `src/enum_unique20.c` and `work/` are the in-progress area-20 enumeration scaffolding; it did not produce a certified area-20 support list in this slot (launchd background job under heavy host load), so `A20` is explicitly **not** claimed and remains `OPEN`.

**Inherited-constant checks.** β⁴…β¹⁸ full coefficients, cost≤18 Borel cumulative `−32035216/π`, family A/B counts and amplitudes `10/81`, `3/256`, and the earlier report absence of cost-18 mixed terms are all reproduced exactly. No inherited constant required correction. The new cost-20 families C/D do not alter any coefficient below β²⁰.

**Scope caveats.** All `PROVED` statements are finite exact strong-coupling graph/spin-network/series statements on `8^4` with explicit enumeration or exact rational evaluation; they are not continuum, all-order, or actual 4D SU(2) Wilson theorems. The area-20 all-half enumeration (`A20`) is the only missing arithmetic input for full β²⁰ and is `OPEN`; no numerical approximation enters any claimed value.

---

## 4. Consumer bridge (H2 / mass-gap routeI / Borel remainder)

1. **Next exact series input.** The partial β²⁰ fraction is a certified exact diagnostic; any future area-20 computation need only supply `A20`, after which the full β²⁰ coefficient is `57453578057/21917218111488000 + A20/2^20` and its Borel numerator is `−33016720 − 41943040 A20`. The cost-20 mixed classification is closed and cannot require revisiting lower supports.
2. **Kill test / sign-definite theorem scope.** For earlier report's positive-aggregate-coefficient leading-log theorem to extend through cost 20, one needs `A20>0` (equivalently `c_R20=2^20 A20>0`); for mere no-leading-cancellation one needs the much weaker `A20 > -412709/524288`. If a future certified enumeration found `A20 < -0.78719`, the cost≤20 leading log could flip sign or cancel; thus the area-20 aggregate sign is a sharp single-number test, not an open-ended function-space issue.
3. **Termwise Borel obstruction.** With `A20` above threshold, the nearest singularity remains exactly `t=2<c_*=3π²/11=2.691710…` through cost 20, and the cumulative leading-log numerator is strictly negative (at least `−33016720` before area 20; `≲-105M` if `A20≈2.5`). Hence a uniform lateral Borel-Laplace remainder with rate `c_r>c_*` still cannot be obtained from the finite-support termwise graph expansion; full nonlinear/all-spin cancellation, non-termwise H2 convolution, legal-torus unitary critical `A_C=2`, and actual Wilson `(H2)`/mass gap remain `OPEN`.

---

## 5. Final labels

- `PROVED` (exact finite computer-assisted): cost-20 mixed-spin completeness and family counts/amplitudes A-D; exact partial β²⁰ decomposition and Borel ledger through the known terms; all audit pass statements.
- `PROVED-CONDITIONAL`: cumulative leading-log negativity through cost 20 on `A20 > -412709/524288`; positive-coefficient leading-log theorem extension on `A20>0`; full β²⁰ value on supplying `A20`.
- `OPEN`: area-20 support/amplitude sum `A20` and hence full β²⁰; all-area/spin nonlinear Borel cancellation and sectorial bounds; legal-torus finite action-2 membership; actual 4D SU(2) Wilson existence, `(H2)`, and mass gap.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
