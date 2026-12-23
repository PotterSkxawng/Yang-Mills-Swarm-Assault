# report - P2 independent second method, Campaign C09: first negative area-18 amplitudes, exact β¹⁸ coefficient, and t=2 Borel log

**Slot:** report (P2, independent second method) · **Campaign:** C09 (series β¹⁸/area 18, Borel singularities, legal-torus t=2)
**Labels (used once):** `PROVED`, `PROVED-CONDITIONAL`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`.

---

## 0. Verdict at a glance

1. **First negative all-fundamental connected-surface amplitudes appear at area 18 (`PROVED` exact, two independent evaluators).** The area-18 support set has **101,616** supports in **1,764** symmetry orbits. Its exact all-half distribution is
   \[
   880\times\tfrac1{16384}\;+\;73696\times\tfrac1{32768}\;+\;26880\times\tfrac1{131072}
   \;+\;32\times\tfrac1{524288}\;+\;\mathbf{128\times(-\tfrac1{262144})},
   \]
   with weighted amplitude sum `41081/16384 > 0`. The negative amplitude belongs to **4 orbits of size 32** (reps in `src/check_negative.py`) and is independently reproduced by the C matching evaluator of report (`fast_fund` output `-4194304/1099511627776 = -1/262144` on all four). This is a `COUNTEREXAMPLE` to coefficient-wise positivity of all connected graph amplitudes (positivity held through area 16 only accidentally); positivity of the *weighted sum* survives at area 18.

2. **Exact β¹⁸ coefficient (all-half + known cost-16 mixed A/B; `PROVED-CONDITIONAL` on no new cost-18 mixed families - see item 4).** Composing the corrected sums and the exact Bessel-ratio series `t_n(β)=(n+1)I_{n+1}(β)/I_1(β)` through β¹⁸ gives
   \[
   E_{c1}(\beta)=\cdots-\frac{3427667\,\beta^{16}}{11415217766400}
   \boxed{\,-\frac{5694677477\,\beta^{18}}{547930452787200}\,}+O(\beta^{20}),
   \qquad
   \beta^{18}_{\text{all-half}}=-\frac{5675871557}{547930452787200}.
   \]
   β¹⁶, β⁴-β¹⁴ and all inherited area sums reproduce exactly (`-3427667/11415217766400`, `15007/4096`, etc.). Decomposition: area-18 leading `41081/4294967296`; area≤16 all-half corrections `-2729195033/136982613196800`; cost-16 mixed corrections `-65/4076863488` (A) and `-37/2013265920` (B).

3. **Borel `t=2` leading-log cumulative remains strictly negative (`PROVED` formal algebra / exact Fractions).** Exact leading-log numerators `C_log=C_num/π`: area-18 all-half `-23662656`; cost≤18 cumulative `C_num=-32035216` (`C_log=-32035216/π`), versus `-8372560` through cost 16. The negative amplitude does not overturn the sign-definite leading `t=2` log of the truncated graph polynomial (net coefficient still positive), but the report positivity theorem is not coefficient-wise; its hypothesis must be checked on the summed coefficient. All finite graph terms still have their nearest Borel singularity exactly at `t=2<c_*=3π²/11`.

4. **Audit / scope and legal-torus t=2.**
   - **New cost-18 mixed-spin families (e.g. area-16 single spin-3/2 insertions, higher-area bubbles) are not audited here; the full β¹⁸ including any such families is `OPEN`.** E1's `series18.py` and our independent reassembly include only the certified cost-16 A/B terms as subleading β¹⁸ corrections. No claim of "full β¹⁸" beyond this scope is made.
   - In the diagonal `SL(2,C)` sector (link angles complex U(1)), criticality reduces to `δ(sinh θ)=0` (coclosed `sinh` curvature). The escaping action-2 family of report is **atypical at infinity but not critical** for `a=2`: variation at the defect link gives staple residual `3(λ-λ^{-1})≠0` (`λ=e^{±iθ}, cosθ=2/3`). Legal-torus finite `A_C=2` remains `OPEN`; our negative-amplitude result does not resolve it.

---

## 1. Exact area-18 data and independent negative-amplitude check

Support/orbit data (read-only report `logs/orbit_eval18.log`; independently checked against our own sum script): counts `{4:1,8:16,10:96,12:308,14:3424,16:16568,18:101616}`; orbit sizes at area 18 `{16:29,32:309,64:1426}`, total 1764 orbits, sum 101616. All-half weighted sums `A_4..A_18 = 1/8, 1/8, 21/32, 77/512, 89/64, 15007/4096, 41081/16384`.

`src/check_negative.py` builds the plaquette loops in the mod-8 convention and feeds the four area-18 minus-amplitude orbit reps to the independent C evaluator `the working archive`; all four return exact Fraction `-1/262144`, matching report's `exact_eval` DSU values (`logs/check_negative.log` if captured; console output reproduced in transcript: four lines `-4194304/1099511627776`). The four reps all have orbit size 32; weighted negative mass `128×(-1/262144)=-1/2048`.

**Why it matters.** The coarse-activity expansion `Σ_S A_S(G) ∏_f ρ_{j_f}` has positive manifold amplitudes `2^{V-E}` but non-manifold branched supports at link degree ≥4 can be negative. At area 18, 128 supports are negative; the net area-18 all-half coefficient and the cumulative `t=2` log numerator remain positive/negative respectively, so neither Borel sign-definiteness at leading log nor the `c_*>2` obstruction changes for the truncated series. Any claim that "all connected spin-network amplitudes in this expansion are positive" is false from area 18 onward.

## 2. Exact β¹⁸ reassembly and Borel table

`src/series18_independent.py` (pure stdlib `Fraction`) reproduces exactly:
```
beta^16: -3427667/11415217766400  (PASS)
beta^18: -5694677477/547930452787200   (-1.039306621494105e-05)
beta^18 all-half-only: -5675871557/547930452787200
beta^18 area-18 leading: 41081/4294967296
beta^18 area<=16 all-half corrections: -2729195033/136982613196800
beta^18 mixed A correction: -65/4076863488
beta^18 mixed B correction: -37/2013265920
```
Borel leading-log numerators (`C_log=C_num/pi`): area 4/8/10/12/14/16/18 = `-16,-512,-13440,-14784,-637952,-7683584,-23662656`; mixed A/B `-11520,-10752`; **cumulative cost≤18 `C_num=-32035216`**, i.e. `C_log=-32035216/pi≈-1.0197126e7`. All terms add in the same sign; no leading-log cancellation. (This extends report's table one cost order and corrects nothing in the earlier values.)

## 3. Legal-torus diagonal audit (short)

For diagonal links `U_e=diag(e^{x_e},e^{-x_e})` the plaquette angle is `θ_p=curl x` and `A=Σ(1-cosh θ_p)`; criticality is `Σ_{p∋e}±sinh θ_p=0`, i.e. `s=sinh θ` is coclosed, with `θ` exact/closed. In report's one-defect diagonal family (`U_0=diag(e^t,e^{-t})`, one defect `λ` in direction 1, `6` defect plaquettes), the defect-link residual is `3λ-3λ^{-1}` (three forward `λ` and three reverse `λ^{-1}`), nonzero for `a=2` (`λ≠λ^{-1}`). Thus all complex `a` are atypical at infinity on legal tori (report Theorem 1 confirmed), while finite critical `A_C=2` is not produced by that family and remains `OPEN`; the non-diagonal complex and physical-stokes conditions also remain `OPEN`.

## 4. Status table

| Item | Result | Label |
|---|---|---|
| Area-18 supports/orbits/amplitude distribution | 101616 supports, 1764 orbits, distribution as §0.1 | `PROVED` exact (supplied list + independent sum) |
| First negative all-half amplitude | `-1/262144` on 4 orbits×32=128 supports; confirmed by report C evaluator | `PROVED` exact / `COUNTEREXAMPLE` to coefficient-wise positivity |
| β¹⁸ (all-half + known cost-16 mixed A/B) | `-5694677477/547930452787200` | `PROVED-CONDITIONAL` (new cost-18 mixed audit absent) |
| Borel `t=2` cumulative leading-log numerator | `-32035216` (`-32035216/pi`) | `PROVED` formal algebra |
| Full β¹⁸ incl. potential new cost-18 mixed families | not audited | `OPEN` |
| Legal-torus finite critical `A_C=2`; physical t=2 Stokes | not resolved; diagonal family not critical | `OPEN` |
| Actual 4D SU(2) Wilson `(H2)`/mass gap | unchanged | `OPEN` |

## 5. Files and reproduction

All under `the working archive`: `REPORT.md`; `src/check_negative.py` (independent `fast_fund` check of 4 negative reps); `src/series18_independent.py` → `logs/series18_independent.log` (exact β¹⁸ + Borel table); `src/enum_supports.c`, `src/cube_closure.c` (copied exploration helpers; area-18 enumeration actually supplied by report/142/143 read-only); `NOTES.md`.
Reproduce: `cd the working archive && python3 src/check_negative.py && python3 src/series18_independent.py`. Public submission via `submit_public.py --wave report --slot report --theme block`.
**Credits:** report (E1) for `allhalf_amplitudes18.csv`, `orbit_eval18.log`, `series18.py`; report/143 for area-18 support list; report for `fast_fund.c`; report Gram/area-16 corrections; report for sign-definite `t=2` log theorem and atypical-at-infinity family; report series_16/area-16 tables; report higher-area machinery. No external unlicensed material copied.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
