# report - E3 Certification: exact area-18 enumeration, all-half β¹⁸ coefficient, and Borel t=2 coefficient

**Slot:** report (Campaign C09, E3 Computation/Certification 3) · **Date:** 2026-12-23
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`. All results below are exact finite strong-coupling graph/spin-network and formal-Borel statements. No actual 4D SU(2) Wilson existence, `(H2)`, legal-torus singularity, or mass-gap theorem is claimed; those remain `OPEN`.

## 0. Verdict at a glance

1. **`PROVED` (computer-assisted exact) - area-18 support set and count.** Independent boundary-XOR boundary-core enumeration (`src/enum_supports.c`, Fmax=18, `(Z/8Z)^4`: `finals=115949`, `nodes=729658400`, 9m23s real / 2m03s user) followed by closed-cube closure (`src/cube_closure.c`, Fmax=18, 50.6s real): raw closure output 126,859 lines. After exact mod-2 boundary check against the target coarse-loop `B0` and connectivity closure filter: **122,029** valid connected supports with
   `area 4,8,10,12,14,16,18 counts = 1,16,96,308,3424,16568,101616`.
   The lower-area subset (≤16, 20,413 supports) equals the report `supports_cont_16.txt` set exactly (0 differences), independently confirming the inherited counts. The new exact area-18 count is **101,616**.
2. **`AUDIT` / enumeration pitfall (`COUNTEREXAMPLE` to "cube closure preserves boundary automatically").** Raw closure contained 4,830 wrong-boundary supports (8/57/535/4,230 at areas 12/14/16/18), all descended from one corrupted boundary-core seed (line 73,179: area-14 support not having boundary `B0`). Exact boundary filtering removes all 4,830 and restores the certified lower-area set equality. Any area-18 computation must boundary-filter closure outputs; raw counts 316/3481/17103/105846 are invalid.
3. **`PROVED` (exact Fraction evaluation of all 122,029 supports) - all-half support-amplitude sums through area 18.**
   Exact oriented-epsilon DSU evaluation (`src/eval18_mp.py`, 6 workers, 86s) of every valid support gives:
   | area | supports | exact amplitude sum | exact amplitude distribution |
   |---:|---:|---:|---|
   | 4 | 1 | `1/8` | `1/8 ×1` |
   | 8 | 16 | `1/8` | `1/128 ×16` |
   | 10 | 96 | `21/32` | `1/512 ×16 + 1/128 ×80` |
   | 12 | 308 | `77/512` | `1/2048 ×308` |
   | 14 | 3424 | `89/64` | `1/8192 ×800 + 1/2048 ×2600 + 1/1024 ×24` |
   | 16 | 16568 | `15007/4096` | `1/32768 ×7160 + 1/8192 ×3136 + 1/2048 ×6272` |
   | **18** | **101616** | **`41081/16384`** | **`1/524288 ×32 + 1/131072 ×26880 + 1/32768 ×73696 + 1/16384 ×880 − 1/262144 ×128`** |
   Area 18 is the **first area with negative spin-network amplitudes** (`−1/262144`, 128 supports); the total sum remains positive. This is a new structural/numerical fact relevant to any positivity assumption on graph amplitudes.
4. **`PROVED` - exact all-half β¹⁸ coefficient.** Pure-Fraction Bessel-ratio series (`src/beta18.py`) reproduces every corrected coefficient β⁴..β¹⁶ and gives the new all-half coefficient:
   \[
   [\beta^{18}]E_{c1}^{\rm all\text{-}half}=-\frac{5675871557}{547930452787200}\approx -1.035874448687\times10^{-5}.
   \]
   Adding the two known cost-16 mixed families (`10/81 ρ_{1/2}^4ρ_1^6`, `3/256 ρ_{1/2}^{13}ρ_{3/2}`) changes the coefficient to `−5694677477/547930452787200`; **cost-18 mixed-spin families are not enumerated here** (their exact contribution remains `OPEN`; this value is the all-half + known cost-16 coefficient, not a full β¹⁸ Wilson coarse-activity coefficient).
5. **`PROVED` - exact Borel t=2 leading-log coefficient extension.** All-half area-18 term is `(41081/16384)ρ_{1/2}^{18}=657296 R^{18}` (`R=I_2/I_1=ρ_{1/2}/2`). Using the earlier working reports zero-balanced hypergeometric rule `C_log=-2A c_R/π`:
   `C_log(area18)=-23662656/π`, `E_lim=23662656` (dimensionless `E_lim` per π? exact `E:= -π C_log=23662656`). Cumulative all-half areas 4..18: `E=32012944` (i.e. `C_log=-32012944/π`); adding the two known mixed cost-16 terms (`11520+10752`) gives `E=32035216` (`C_log=-32035216/π`). All known terms remain same-sign; nearest singularity stays exactly `t=2 < c_*=3π²/11=2.6917102912`; cost-18 mixed terms cannot cancel the accumulated leading log unless their total `E` is negative `−32035216`, which is not suggested by any computed family. No cancellation of the full resummed Borel branch is proved (`OPEN`).
6. **Legal-torus `t=2` membership/atypical values: unchanged `OPEN`.** The exact reductions remain: for compact finite tori, a positive-`t` Borel singularity at `t=2` requires a physical critical value `A_C=2` (finite algebraic set; test `2∈V_crit(Λ_L)`, report Prop. 1.1), an atypical value at infinity, or a nonlinear convolution/H2 zero at 2. Certified exclusions remain the real `{0,π}` cube-parity sector (minimal nonzero action 12 via single-link star; wrapping planes `2L²≥128` on `L≥8`), constant abelian fluxes (`≈2π²n²>19.48`), and 2D U(1) lifts; all non-`{0,π}` real and complex non-unitary critical points at `A_C=2` on legal `L^4,L≥8`, atypical values at infinity, and legal-torus H2 convolution coincidences remain unclassified. No new legal-torus `t=2` membership theorem or counterexample is proved here.
7. **Consumer bridge.** The certified β¹⁸ all-half coefficient and `t=2` coefficient supply the next exact input for: (i) C09 full cost-18 β-series completion once cost-18 mixed families are enumerated; (ii) Borel remainder/`c_r>c_*` obstructions (the known `t=2` branch strengthens to `E=32012944` all-half); (iii) graph-amplitude positivity audits (first negative amplitudes at area 18). Actual Wilson `(H2)/(BL)/(X_avg)` and Clay mass gap remain `OPEN`.

## 1. Files and reproducibility (`the working archive`)

- `REPORT.md` - this report.
- `src/enum_supports.c` - boundary-XOR core enumerator (copied from report; `Enum` output `data/cores_18.txt`, `logs/enum18_cores.log`).
- `src/cube_closure.c` - cube-closure pass (copied from report; raw closure `data/full_18.txt`, `logs/cube18.log`).
- `src/analyze_supports.py`, `src/clean18.py` - exact mod-2 boundary/connectivity checks; produces `data/full_18_clean.txt`, `logs/clean18.log`. Clean counts: `4:1, 8:16, 10:96, 12:308, 14:3424, 16:16568, 18:101616`; total 122,029; lower-area set equals report set exactly.
- `src/exact_eval.py` - exact oriented-epsilon DSU SU(2) spin-network evaluator (copied from report).
- `src/eval18_mp.py` - parallel exact evaluation of all valid supports → `data/allhalf18.csv`, `logs/eval18.log` (86s).
- `src/beta18.py` → `tables/beta18_allhalf.csv`, `logs/beta18.log` - exact Bessel-ratio series, β¹⁸ coefficient, Borel `E` values.
- `src/check_allhalf.py`, `src/supports_cont_16.txt` - retained independent check script / report area≤16 reference data.
- `data/full_18_clean.txt` - certified 122,029-support area≤18 list: format `k p1 ... pk` with `p = site*6 + pair_index` on `(Z/8Z)^4`.

## 2. Proof / certification notes

- **Boundary and closure.** Target loop `B0` is the 8-link boundary of the straight `2×2` block in plane (0,1). Boundary-core enumeration imposes `∂S=B0 mod 2` at closure; cube closure toggles elementary 3-cube boundaries (6 faces each), preserving `∂S` in exact arithmetic. The raw closure output was nevertheless filtered by exact `support_boundary(S)==B0`, which identified the single bad seed and its 4,830 descendants. The clean area≤16 set equals report (`supports_cont_16.txt`) as sets, verifying lower-area support generation and boundary conventions.
- **Spin-network evaluation.** `fund_integral_dsu` computes exact `Fraction` integrals of products of fundamental characters using oriented-epsilon rollback DSU with mod-4 link potentials and `1/(n+1)!` weights, validated by `∫χ²=1, ∫χ⁴=2, ∫χ⁶=5` and reproducing all earlier working reports/report distributions through area 16. Every valid support (not orbit-weighted) is evaluated. Area-18 sum `41081/16384` follows exactly from the distribution above (`32/524288 + 26880/131072 + 73696/32768 + 880/16384 − 128/262144 = 41081/16384`).
- **β-series.** With `ρ_j=(2j+1)I_{2j+1}/I_1`, `ρ_{1/2}=2I_2/I_1=t_1`, exact Bessel series up to β²⁰ and formal Fraction arithmetic give `[β¹⁸]E^{all-half}` as stated; all β⁴..β¹⁶ coefficients match earlier working reports exactly (e.g. all-half β¹⁶ `−4103867/11415217766400`).
- **Borel rule.** For `R=I_2/I_1`, `𝓑R(t)=−(2/π)log(1−t/2)+analytic`; for `c_A R^A`, `C_log=−2A c_A/π`. Area-18 `c_R = (41081/16384)·2¹⁸ = 657296`; `2·18·657296=23662656`. Cumulative all-half `E=16+512+13440+14784+637952+7683584+23662656=32012944`; plus mixed cost-16 `11520+10752=22272` gives `32035216`. These are exact integers; the leading-log coefficient in each known term is nonzero and same sign. Whether cost-18 mixed families or the unenumerated all-area/spin tail can/cannot produce a legal-torus full-resummation cancellation remains `PROOF SKETCH WITH GAPS`/`OPEN` as in earlier working reports.

## 3. Exact status

| Item | Result | Label |
|---|---|---|
| Area-18 valid support count | 101,616 (total 122,029; lower counts `1,16,96,308,3424,16568` confirmed; 4,830 raw wrong-boundary supports removed) | `PROVED` computer-assisted exact |
| Area-18 all-half amplitude sum/distribution | `41081/16384`; `32,26880,73696,880,128` amplitudes incl. first 128 negative amplitudes `−1/262144` | `PROVED` exact Fraction evaluation |
| All-half β¹⁸ coefficient | `−5675871557/547930452787200`; + known mixed cost16 `−5694677477/547930452787200` | `PROVED` formal series (full cost-18 mixed `OPEN`) |
| Borel t=2 area-18 / cumulative | `E=23662656` area18; `32012944` all-half ≤18; `32035216` incl. known mixed cost16; branch at `t=2<c_*`; no cancellation in known terms | `PROVED` exact algebra |
| Legal-torus `t=2` membership/atypical values | no new exclusion/presence; existing real-sector exclusions; non-`{0,π}`/complex legal-torus critical value 2, atypical infinity values, H2 convolution zeros all `OPEN` | `OPEN` |
| Actual 4D SU(2) Wilson `(H2)`/mass gap | unaffected by this finite-series computation | `OPEN` |

**Credits:** report (support enumerator/data, exact evaluator, area-16 baseline); report (independent enum/cube_closure tools); earlier working reports/report (β¹⁶ and cost-16 mixed tables); earlier working reports/report (Borel `t=2` product rule and legal-torus critical-value reduction). External survey credit unchanged (no external material used in this slot). No unlicensed external material copied.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
