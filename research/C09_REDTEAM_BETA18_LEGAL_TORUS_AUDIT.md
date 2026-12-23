# report - C09 Adversarial/Red-Team 2: independent certification of full β¹⁸, area-18 amplitudes/negative support weights, Borel t=2 cost≤18, and legal-torus t=2 audit

**Slot:** report (C09 X2) · **Wave:** report · **Date:** 2026-12-23
**Labels:** `PROVED` (finite exact algebra/computer-assisted enumeration), `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`. Every result below is a finite exact series/enumeration/arithmetic statement or an audit; **no actual 4D SU(2) Wilson theorem, `(H2)` proof, or mass-gap claim is made**.

---

## 0. Verdict at a glance

1. **`PROVED` (computer-assisted exact) - first complete β¹⁸ coefficient of the coarse activity.**
   \[
   \mathbb E_{\mu'}[\chi_{1/2}(V_P)]
   =\frac{\beta^4}{128}-\frac{\beta^6}{768}+\frac{\beta^8}{1536}
   +\frac{509\beta^{10}}{1105920}-\frac{165277\beta^{12}}{849346560}
   +\frac{1515833\beta^{14}}{11890851840}-\frac{3427667\beta^{16}}{11415217766400}
   -\frac{5694677477\,\beta^{18}}{547930452787200}+O(\beta^{20}).
   \]
   Decomposition: known cost≤16 monomials at β¹⁸ give `-2733896513/136982613196800` (confirms report partial), and the area-18 all-half leading term gives `(41081/16384)(1/2)^18 = 41081/4294967296`; sum = `-5694677477/547930452787200` (`-1.0393066214941049e-5`). Exact Bessel-ratio expansion in `redteam_series.py` reproduces β⁴…β¹⁶ and the report partial independently.
2. **`PROVED` (exact) - area-18 support/orbit/amplitude census with a new positivity failure.**
   - Complete area≤18 support set: **122,029** supports, by area `{4:1, 8:16, 10:96, 12:308, 14:3424, 16:16568, 18:101616}`; two independent enumerations (report `data18.txt`, report `full_18.txt`) are set-equal; independent audit of all 122,029 supports gives **0 boundary defects, 0 connectivity defects**.
   - Area 18 splits into **1764 symmetry orbits** with orbit sizes summing to 101,616; orbit expansion is disjoint and equals the enumerated area-18 set exactly.
   - All 1764 area-18 orbit representatives were independently re-evaluated with the report oriented-epsilon evaluator (`verify_orbits18.py`): **0 mismatches**; weighted all-half amplitude sum **41081/16384**.
   - **New exact distribution at area 18** (support counts): `73696 × 1/32768`, `26880 × 1/131072`, `880 × 1/16384`, **`128 × (-1/262144)`**, **`32 × 1/524288`**. Thus higher-area amplitudes are not all positive/dyadic powers of `1/2` (all five anomalous orbits independently re-checked with three evaluators: report DSU, report Gram, report spinint_fixed; all agree). The area≤16 positivity/dyadic pattern does **not** extend to area 18.
3. **`PROVED` (exact exhaustive local fusion classification) - no cost-18 mixed-spin term.**
   Rerunning the area≤16 classifier over all 20,413 supports with total cost≤18 yields only the known cost-16 families (area 10: `10/81 ρ_{1/2}⁴ρ_1⁶`, 80 supports; area 14: `3/256 ρ_{1/2}¹³ρ_{3/2}`, 24 supports). Area-18 supports already saturate cost 18 with all-half spins (`n_f=1` per face), so no mixed spin assignment has cost 18. Hence β¹⁸ above is complete; no cost-18 mixed contribution exists.
4. **`PROVED` (exact Borel algebra) - cost≤18 cumulative leading logarithm at `t=2`.**
   Area-18 all-half coefficient `c_18=41081/16384` has 18 odd faces and product of dimensions `2^18`, so `E_lim/π = 2·18·c_18·2^18 = 23,662,656`. Cumulative cost≤18: `8,372,560 + 23,662,656 = 32,035,216`, i.e.
   \[
   C_{\log}^{(\le18)}(t=2)=-\frac{32,035,216}{\pi}.
   \]
   Every aggregate coefficient through cost 18 is positive (`c_18>0`), no leading cancellation; nearest finite-term Borel singularity remains exactly `t=2<c_*=3π²/11=2.691710…` (individual negative area-18 supports cancel inside the positive aggregate `c_18`).
5. **`PROVED`/`OPEN` legal-torus `t=2` audit.** The finite-critical-value theorem is sound (`PROVED`, algebraic); `{0,π}` real critical values on legal `L≥3` have minimum 12; complete 2D U(1) classification excludes `A_2D=2/L²` for every `L≥2` (`legal_audit.py` exact checks L=2..8); the explicit action-2 real saddles live on non-legal shapes `(2,2,1,1)` (lift `128` on `L=8`) and constant-link one-site `(1,1,1,1)` with `(C,D,I,I)` (lift `8192` on `L=8`, newly verified; missing from the older BOREL_SADDLES toy list). **Legal-torus `L≥8` action-2 membership (non-`{0,π}` real, nonunitary complex, atypical at infinity) remains `OPEN`; no unconditional persistence or absence is proved.**
6. **Statement/errata audit.**
   - report's `-2733896513/136982613196800` is correct as the cost≤16 partial β¹⁸; its “no area-18 data” blocker is now superseded by the certified full β¹⁸ above.
   - report's classifier covers area≤16 supports only; it is sufficient for β¹⁸ (area 18 cannot have cost-18 mixed terms) but must not be quoted as classifying mixed terms on area-18 supports at higher order.
   - report's `amps_orbit18.csv` includes four negative orbits (`-1/262144`) and one `1/524288` orbit; they are genuine, not evaluator errors.
   - earlier working reports/report β¹⁶ values are confirmed unchanged; report's Borel cumulative cost≤16 `-8372560/π` confirmed.
   - BOREL_SADDLES §2.5 one-site complex toy list omitted the real SU(2) action-2 constant-link saddle `(C,D,I,I)` (all plaquettes central); its legal `L⁴` lift is `2L⁴=8192`, not 2.

---

## 1. Exact β¹⁸ derivation (independent)

Using `rho_j = (2j+1) I_{2j+1}/I_1` as exact `Fraction` series in β:
- all-half amplitudes through area 18: `(1/8,1/8,21/32,77/512,89/64,15007/4096,41081/16384)` for `ρ_{1/2}^{4,8,10,12,14,16,18}`;
- mixed cost-16: `(10/81)ρ_{1/2}^4ρ_1^6 + (3/256)ρ_{1/2}^{13}ρ_{3/2}`.

`redteam_series.py` gives:
- all-half area 18 leading term: `41081/4294967296`;
- partial cost≤16 β¹⁸: `-2733896513/136982613196800` (matches report);
- full β¹⁸: `-5694677477/547930452787200`; full β¹⁶ assertion `-3427667/11415217766400` passes.

## 2. Support/orbit/amplitude audit

- `audit_supports18.py`: `S141 == S143`, size 122,029, area counts as above, boundary `B0` and link-connectivity verified for all 122,029 with 0 failures.
- Orbit audit (using report's 64-element symmetry group): all 1764 area-18 rows satisfy `canonical(rep)=rep`, `|orbit|=orbit_size`, orbits are disjoint and their union is exactly the 101,616 area-18 supports.
- `verify_orbits18.py`: re-evaluation of all 1764 area-18 orbit reps by report `spinint_fixed.eval_loops` through report loop construction gives 0 mismatches and weighted sum `41081/16384`.
- Anomalous negative/non-dyadic reps were additionally evaluated with report `exact_eval` DSU and Gram methods and report `spinint_fixed`; all agree (`-1/262144` for the four negative orbits; `1/524288` for the one non-dyadic orbit).

## 3. Legal-torus `t=2` audit (`legal_audit.py`)

- `PROVED` algebraic: finite critical values of complexified `A_C` on `SL_2(C)^E` form a finite set; no finite critical-value continuum at `a=2`.
- `PROVED`: real `{0,π}` critical values on legal `L≥3` have minimum 12 (cube parity); constant abelian flux `>19`; 2D U(1) complex critical actions cannot lift to 4D action 2.
- `PROVED` finite: action-2 real saddles exist on `(2,2,1,1)` and `(1,1,1,1)` (constant-link `(C,D,I,I)`); legal `L=8` lifts are 128 and 8192 respectively, not 2.
- `OPEN`: legal `L≥8` non-`{0,π}`/complex critical value at 2; atypical values/pinches at infinity; H2-specific convolution/zero at 2; all full H2/worldsheet cancellation and actual 4D SU(2) Wilson targets.

## 4. Files and reproducibility

- `REPORT.md` - this report.
- `redteam_series.py` → `redteam_series.log` - independent exact Fraction Bessel series through β¹⁸, decomposition assertions, Borel `E_lim`.
- `verify_orbits18.py` → `verify_orbits18.log` - independent re-evaluation of all 1764 area-18 orbit reps (0 mismatches, sum `41081/16384`).
- `audit_supports18.py` → `audit_supports18.log` - set equality, area counts, boundary/connectivity audit (0 bad).
- `legal_audit.py` → `legal_audit.log` - exact SU(2) matrix action-2 saddles/lifts and 2D U(1) exclusion checks.
- `classify18_rerun.log` - rerun of report local-fusion classifier (only cost-16 mixed families).

## 5. Credits / scope

Internal inputs audited/reused read-only: report area-18 orbit table and support list; report area-18 enumeration; report cost≤18 classifier; report partial β¹⁸ and action-2 audit; report exact evaluator/support tables; report `spinint_fixed`; report loop evaluator; report exact ledger; earlier working reports β¹⁶ results. No external sources were used for these finite computations. **Final labels:** `PROVED` finite exact β¹⁸ coefficient, area-18 support/orbit/amplitude census and Borel cost≤18 leading logarithm; `PROVED` finite exclusion checks for non-legal action-2 saddles and 2D U(1); `OPEN` legal-torus `L≥8` action-2 membership, atypical values, full H2 Borel cancellation, and all actual 4D SU(2) Wilson / mass-gap statements.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
