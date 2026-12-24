# report - Complete β²⁰ coarse activity, area-20 support/amplitude census, complete cost-20 mixed-spin terms, and Borel `t=2` ledger through cost 20

**Slot:** report (Exploitation Reserve: UV-wing/Borel/series; C09)
**Labels:** `PROVED` = exact finite algebra / computer-assisted exact enumeration with audited inputs; `PROVED-CONDITIONAL` = from named hypotheses; `NUMERICAL` = float illustration only; `COUNTEREXAMPLE` = explicit refutation; `OPEN` = unresolved. No actual 4D SU(2) Wilson, H2, continuum, or mass-gap theorem is claimed.

---

## 0. Verdict at a glance

1. **`PROVED` (exact finite computation) - first complete β²⁰ coefficient of the coarse activity.**
   \[
   E_{c1}(\beta)=\frac{\beta^4}{128}-\frac{\beta^6}{768}+\frac{\beta^8}{1536}
   +\frac{509\beta^{10}}{1105920}-\frac{165277\beta^{12}}{849346560}
   +\frac{1515833\beta^{14}}{11890851840}-\frac{3427667\beta^{16}}{11415217766400}
   -\frac{5694677477\beta^{18}}{547930452787200}
   +\frac{634457894989\,\beta^{20}}{43834436222976000}+O(\beta^{22}).
   \]
   The β²⁰ coefficient is `634457894989/43834436222976000 = 1.4473960421474436e-05`. Decomposition: known cost≤18 Bessel tails plus cost-16 mixed tails plus new cost-20 mixed leading terms give `E_known[β²⁰] = 57453578057/21917218111488000`; the area-20 all-half leading term contributes `A₂₀/2²⁰ = 65974697/5566277615616` with `A₂₀ = 65974697/5308416`. All eight inherited coefficients β⁴…β¹⁸ are reproduced exactly (`8/8`).

2. **`PROVED` (computer-assisted exact, audited) - complete area-20 support, orbit, and amplitude census.**
   - Connected supports with boundary the straight `b=2` coarse plaquette loop, area ≤20 on `8⁴`: **825,933** total, area counts `{4:1, 8:16, 10:96, 12:308, 14:3424, 16:16568, 18:101616, 20:703904}`. New area-20 count is **703,904** supports in **11,754** symmetry orbits (64-element boundary-preserving group).
   - Area≤18 set is exactly equal to certified report `data18.txt` (122,029 supports); every area-20 support passes the mod-2 boundary audit (`0` bad of 703,904).
   - Exact all-half weighted amplitude sum:
     \[
     A_{20}=\sum_{|S|=20,\partial S=B_0}\mathrm{Amp}(S)=\frac{65974697}{5308416}=12.4283208023\ldots
     \]
     with 26 distinct positive amplitudes, **zero negative or zero amplitudes** (area-18 negative orbits do not persist at area 20); 2,296 orbits (131,572 supports) have non-dyadic denominators. Full distribution in §3. Two independent exact evaluators agree on the 26 amplitude-class representatives (`eval_fundamental_loops` pure Python vs `spin_eval2` C, 0 mismatches); a 2,312/11,754 disagreement of the old report `spin_eval` binary is a tool bug documented in §5.

3. **`PROVED` (exact finite enumeration + two evaluators) - complete mixed-spin inventory through total activity cost 20.**
   With label convention `n_f = 2 j_f` and cost `Σ_f n_f`:
   - cost 16: `(10/81) ρ_{1/2}⁴ ρ_1⁶` (area 10, 80 assignments, 3 orbits, all amplitude `1/648`) and `(3/256) ρ_{1/2}¹³ ρ_{3/2}` (area 14, 24 assignments, 2 orbits, all `1/2048`) - inherited, confirmed.
   - cost 18: **none**.
   - **new cost 20**:
     \[
     \frac{35}{216}\,\rho_{1/2}^{8}\rho_1^{6}\quad(1632\ \text{assignments, 32 orbits; }1584\times\tfrac1{10368}+48\times\tfrac1{5184}),
     \]
     \[
     \frac{27}{1024}\,\rho_{1/2}^{17}\rho_{3/2}\quad(864\ \text{assignments, 22 orbits, all }\tfrac1{32768}).
     \]
   No other spin assignment has total cost ≤20. The cost-20 mixed leading contribution to β²⁰ is `383/57982058496` (both families combined), included above.

4. **`PROVED` (exact finite Borel algebra) - leading `t=2` logarithm through cost 20, no cancellation.**
   For every monomial `C∏ρ_{j_f}`, `C_log(t=2)=-(2/π) C ∏(2j_f+1) N_odd`, where `N_odd` counts half-integer-spin faces. Adding area 20 and the two cost-20 mixed families to the cost≤18 ledger:
   \[
   C_{\log}^{(\le 20)}(t=2)=-\frac{44\,898\,160\,400}{81\,\pi}
   =-176\,438\,621.318\ldots
   \]
   (exact `π C_log = -44,898,160,400/81 = -554,298,276.543…`). Components: cost≤18 `-32,035,216/π`; new mixed cost-20 `-981,504/π`; area-20 all-half `-42,223,806,080/(81π)`. Every term and every cumulative sum through cost 20 has the same negative sign. Borel coefficients stay consistent with nearest singularity exactly `t=2` (`t_est(80)=1.981857` for the area-20 bulk series; `E80/E_lim=0.492482`, rising slowly as expected for `t=2`); `t=2<c_*=3π²/11=2.6917102912`.

5. **Consequence for H2 / block-averaging route.** The termwise connected-graph Borel transform has nearest singularity `t=2<c_*` and a strictly negative leading-log numerator that grows from cost≤16 `-8,372,560/π` to cost≤20 `-44,898,160,400/(81π)`; no finite-order cancellation occurs through cost 20. Therefore any actual 4D resummed block-map/H2 transform must cancel the full all-area/all-spin `t=2` log; the termwise graph transform cannot satisfy the dyadic `c_r>c_*` disk requirement. Actual 4D SU(2) Wilson H2/mass gap/continuum remain `OPEN`; legal-torus physical `2∈V_crit(L)` remains `OPEN`.

---

## 1. Exact β²⁰ synthesis

Using `ρ_j=(2j+1)I_{2j+1}/I_1` and exact `Fraction` truncated power-series arithmetic through β²⁰ (`src/series20.py`):

| contribution to β²⁰ | exact value |
|---|---:|
| area≤18 all-half Bessel corrections | `57060613457/21917218111488000` |
| cost-16 mixed tails | `59093/5218385264640` |
| cost-20 mixed leading terms (A+B) | `383/57982058496` |
| area-20 all-half leading `A₂₀/2²⁰` | `65974697/5566277615616` |
| **full β²⁰** | **`634457894989/43834436222976000`** |

Checks: exact reproduction of β⁴…β¹⁸ against report/147 (`8/8`); mixed cost-20 leading decomposes as `35/14495514624` (A) + `27/6442450944` (B) = `383/57982058496`; `A₂₀` weighted-sum consistency in §3.

---

## 2. Mixed-spin classification and exact amplitudes through cost 20

**Method (complete finite classification).** Merge faces connected at degree-2 links into patches; at every degree-4/degree-6 link impose SU(2) fusion (parity and polygon inequality) and constant label on each patch. Total cost is `Σ_faces n_f`, where `n_f=2j_f` (`n=1` all-half). The exhaustive census (`src/mixed_census20.py` over the certified 122,029 area≤18 supports; area-20 budget 0) yields only:

| area | cost | monomial (`2j` multiplicities) | labelled configurations | symmetry orbits | weighted amplitude sum |
|---:|---:|---|---:|---:|---:|
| 10 | 16 | `1⁴2⁶` (`ρ_{1/2}⁴ρ_1⁶`) | 80 | 3 | `10/81` (all 80 at `1/648`) |
| 14 | 16 | `1¹³3¹` (`ρ_{1/2}¹³ρ_{3/2}`) | 24 | 2 | `3/256` (all 24 at `1/2048`) |
| 14 | 20 | `1⁸2⁶` (`ρ_{1/2}⁸ρ_1⁶`) | 1632 | 32 | `35/216` (`1584×1/10368 + 48×1/5184`) |
| 18 | 20 | `1¹⁷3¹` (`ρ_{1/2}¹⁷ρ_{3/2}`) | 864 | 22 | `27/1024` (all 864 at `1/32768`) |

No cost-18 mixed configurations exist. At cost 20: area 10 can only raise its size-6 free patch to `n=2` (cost16; `n=3` is cost22); area 14 produces the two structures `((1,F),(3,T),(5,F),(5,F))` (48 configs at `1/5184`) and `((6,F),(8,T))` (1584 at `1/10368`); area 16 free patches have size ≥6 so extra cost ≥6>4; area 18 gives `1¹⁷3¹` from size-1 patch spin `n=3`; area 20 saturates budget 0. All 59 labelled orbit representatives were evaluated exactly by report `spin_reduce` (`0` failures, 0.1 s), reproducing cost-16 A/B and the two new sums; report oriented-epsilon `spin_eval` independently confirmed 57/59 orbits (the two exceptional `1/5184` orbits were slow in that binary; exact spin-reduce and the orbit census confirm both). The `1/5184` vs `1/10368` split is genuine: the exceptional two orbits (48 configs) are exactly the `size-1` patch structure family.

---

## 3. Area-20 enumeration, orbits, and exact amplitudes

**Enumerator (`src/enum_par.c` → `src/enum_par3`).** Same unique-path boundary-XOR + least-included banning + closed-bubble continuation as certified report `enum_unique.c`, with O(1) link-boundary toggle and three-level fork partition (`root → ns=1 → ns=2 → leaf dfs(3)`, 130 leaf parts). Raw records `930,419` deduplicate to `825,933` supports; area≤18 set equality with report is exact (`122,029/122,029`), and all 703,904 area-20 supports pass a full mod-2 boundary check (`bad=0`). Orbit reduction (`src/orbit20.py`) closes every orbit in the support set; orbit weights sum to 703,904 (`11,754` area-20 orbits; total orbits 13,951 through area 20).

**Area-20 amplitude census (`src/eval_orbits20.py`, `tables/orbit_amps20.csv`, `tables/amp_summary20.csv`).** Exact `spin_eval2` evaluation of all 11,754 orbit reps (3.32 s):
`A₂₀ = 65974697/5308416 = 12.42832080229…`, supports 703,904, orbits 11,754, **0 nonpositive supports**, 2,296 non-dyadic orbits (131,572 supports). Distribution (multiplicity = supports):
`1/2097152:64; 1/1048576:992; 5/3145728:256; 1/524288:152572; 5/1572864:28360; 7/1572864:2532; 25/4718592:1248; 43/7077888:16; 1/131072:155616; 11/1179648:28704; 43/3538944:9344; 5/393216:96; 19/1179648:896; 181/10616832:64; 43/1769472:1056; 1/32768:263088; 29/884736:15568; 11/294912:34272; 109/2654208:3520; 37/884736:928; 683/15925248:88; 121/2654208:912; 41/884736:32; 43/442368:3056; 1331/11943936:528; 557/3981312:96`.

**Independent amplitude audit.** `src/verify_amps_py.py` re-evaluated one orbit representative of **each of the 26 distinct amplitude classes** with pure-Python `eval_fundamental_loops` (oriented-epsilon perfect-matching): `0` mismatches, 8.3 s. On the first report mismatch orbit (`ids 0 1 2 3 4 5 6 48 384 385 386 2691 2692 2693 2697 2740 3072 3075 3076 3456`), Python returns `1331/11943936`, matching `spin_eval2` and refuting the `1/16384` output of report `spin_eval`.

---

## 4. Borel `t=2` ledger through cost 20

Exact Borel series (`src/borel20.py`, K=100; `tables/borel_terms_cost20.csv`) adds:
- area-20 all-half: `c_R = A₂₀·2²⁰ = 1055595152/81`; `π C_log = -42223806080/81`; `t_est80=1.981857`, `E80/E_lim=0.492482`;
- mixed cost-20 A: `ρ_{1/2}⁸ρ_1⁶ = 2⁸3⁶ R⁸Q⁶ = 186624 R⁸Q⁶`, coefficient `(35/216)·186624 = 30240`, `π C_log = -483840`;
- mixed cost-20 B: `ρ_{1/2}^{17}ρ_{3/2} = 2¹⁹ R^{17}Q3`, coefficient `(27/1024)·2¹⁹ = 13824`, `π C_log = -497664`.

All individual entries and cumulative `π C_log` remain strictly negative:
\[
\pi C_{\log}^{(\le20)}(t=2)
=-32\,035\,216-981\,504-\frac{42\,223\,806\,080}{81}
=-\frac{44\,898\,160\,400}{81}=-554\,298\,276.543\ldots,
\]
so `C_log^{≤20}(t=2)=-44,898,160,400/(81π)=-176,438,621.318…`. Mixed terms remain far smaller than bulk area-20: `981,504` vs `42,223,806,080/81≈521,281,556.5`. The `t=2` singularity remains the nearest one for every finite term (`t_est80` bulk area-20 `1.981857`; mixed-20 A/B `1.975734`/`1.980246`), with `2<c_*`.

---

## 5. Audits, errata, reproducibility, credits

- **Tool audit (report `spin_eval`):** on the 11,754 area-20 orbit jobs it agrees with `spin_eval2` on 9,442 and disagrees on 2,312, including 22 of the 26 amplitude classes (`src/cross_eval20.py`, `logs/cross_eval20.log`). Pure-Python `eval_fundamental_loops` and `spin_eval2` agree on all 26 distinct classes and on the explicit mismatch orbit; report's earlier all-orbit Python check through area 18 also found 0 mismatches for `spin_eval2`. Do not use report `spin_eval` for nonorientable/higher-degree supports (no public repository edit made; this is an internal tool audit). report `spin_eval2` remains the validated C evaluator.
- **Sibling cross-check:** report `sr_all` independently gives the same cost-20 area-14 mixed distribution `1584×1/10368 + 48×1/5184` (sum `35/216`), and its 12 spin-reduce failures on area-18 cost-20 (`ok 852 fail 12`) are resolved here: all 864 configs are `1/32768`, sum `27/1024` (spin_reduce had flagged multi-independent-word topologies; our `spin_eval2` evaluation completes them). report's partial β²⁰ `57308804057/21917218111488000` omitted area-20, cost-20 mixed and/or used incomplete sums; this report's `634457894989/43834436222976000` is complete.
- **Inherited constants:** β⁴…β¹⁸ eight exact values and Borel cost≤18 numerator `-32,035,216` reproduced; cost-16 A/B sums reproduced. No new erratum in inherited β⁴…β¹⁸ coefficients.
- **Reproducibility (pure stdlib C/Python 3):**
  `src/enum_par.c` → `src/enum_par3` → `work/data20.txt` (`logs/enum20par3.err`); `src/audit20.py` → `logs/audit20.log`; `src/orbit20.py` → `tables/orbits20.csv` (`logs/orbits20.log`); `src/eval_orbits20.py` → `tables/orbit_amps20.csv`, `tables/amp_summary20.csv` (`logs/eval_orbits20.log`); `src/verify_amps_py.py` → `logs/verify_amps_py.log`; `src/cross_eval20.py` → `logs/cross_eval20.log`; `src/mixed_census20.py` → `logs/mixed20_data18.log`; `src/mixed20_cases.py` → `tables/mixed20_orbits.csv`, `tables/mixed20_summary.csv`; `src/eval_mixed20_sr.py` → `tables/mixed20_amplitudes_sr.csv` (`logs/eval_mixed20_sr.log`); `src/series20.py 65974697/5308416` → `logs/series20.log`; `src/borel20.py 65974697/5308416` → `tables/borel_terms_cost20.csv`, `logs/borel20.log`. Read-only inputs: report `data18.txt`/`analyze18.py`/`orbit_reduce.py`, report `spin_eval2`/`bl_common.py`/`coarse_integral.py`, report `exact_eval.py`, report `spin_reduce.py`.
- **Credits:** internal inputs read-only as listed; external status/credits unchanged from report (an external public claim `yang-mills-group/YM` Apache-2.0 existence package, Alpöge-Sussman cite-only no-licence, Shoal; none used as proof input here). No external material copied.

**Final labels:** exact β²⁰ coefficient, area-20 support/orbit/amplitude census, cost≤20 mixed classification/amplitudes, and Borel `t=2` ledger through cost 20: `PROVED` (exact finite arithmetic / audited computer-assisted enumeration); report spin_eval mismatch: `COUNTEREXAMPLE` to that tool's general validity (internal tool audit); actual 4D SU(2) Wilson H2/mass gap/existence, full all-order Borel cancellation, and physical legal-torus `2∈V_crit(L)`: `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
