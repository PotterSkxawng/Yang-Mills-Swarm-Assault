# report REPORT - Opening 10 (B3 breach-constructive/adversarial): Exact β¹⁶ / area-¹⁶ series, independent spin-network enumeration, Borel radius and tolerance audits

**Slot:** report (B3 Breach-Constructive/Adversarial, Opening 10) · **Date:** 2026-12-23
**Labels:** `PROVED` (exact computer-assisted finite enumeration/arithmetic, reproducible code included), `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`. **All results below concern finite-support character series, finite spin-network integrals with boundary fixed to the coarse 2×2 loop, and tolerance audits. No actual 4D SU(2) Wilson theorem, mass gap, continuum limit, or blowout claim is made.**

---

## 0. Verdict at a glance

1. **`PROVED` (independent exact enumeration) - area-16 support count, symmetry orbits, and new link multiplicity structure.** Independent C boundary-XOR DFS (`enumb.c`) enumerates all connected bulk plaquette supports with boundary equal to the 2×2 coarse-block boundary through area 16. Counts are
   \[
   A=4,8,10,12,14,16:\qquad 1,\ 16,\ 96,\ 308,\ 3424,\ 16568\quad(\text{total }20413).
   \]
   Two independent 128-bit fingerprint seeds give identical visited-state count `62,428,082`, identical node count `63,346,518`, identical counts, and identical 20,413-support dumps. Under the 64-element lattice symmetry group preserving the boundary loop, the supports decompose into `1,1,4,12,76,339` orbits (`433` total) whose orbit-size multisets match the report table exactly:
   - area 16: `339 orbits = 198×64 + 104×32 + 34×16 + 3×8 = 16568` supports.
   - **New structural fact:** area 16 is the first area containing degree-6 link multiplicities (with the boundary loop included): `88` supports have one degree-6 link and `33` degree-2 links (`6424` max mult 2, `10056` max mult 4, `88` max mult 6). Area ≤14 profiles reproduce report §2.1 exactly (`0/1/2/4` deg-4-link distributions `1;16;16+80;300+8;800+2336+264+24`).

2. **`PROVED` (independent exact evaluator) - all area ≤16 fundamental amplitudes and both mixed-spin cost-16 families.** A new exact evaluator (`qmoment_eval.py`) computes every link Haar integral directly from polynomial matrix elements of Sym^{2j}(C²) over unit quaternions S³, using exact rational S³ monomial moments (no Weingarten/Gram projector, no oriented-epsilon pairing, no C Chebyshev code). It passes independent character/integral tests (`∫χ²=1, ∫χ⁴=2, ∫χ⁶=5, ∫χ_1²=1, ∫χ_{3/2}²=1, cube=1/16, uniform spin-1 cube=1/81, ∫χ_1⁴=3`) and reproduces:
   - all 433 orbit representatives (both report orbit reps and independently enumerated orbit reps), including the 6-occurrence links at area 16, with **0 mismatches** against the corrected evaluator values;
   - area-16 distribution `7160×(1/32768) + 3136×(1/8192) + 6272×(1/2048) = 15007/4096`;
   - area ≤14 distributions `1/8×1; 1/128×16; 1/512×16 + 1/128×80; 1/2048×308; 1/8192×800 + 1/2048×2600 + 1/1024×24`;
   - **mixed cost-16 amplitudes exactly:** all 80 case-A supports split into 3 symmetry orbits (sizes 32,32,16), each with exact amplitude `1/648`, total `80/648 = 10/81`; all 24 case-B supports split into 2 orbits (sizes 16,8), each with exact amplitude `1/2048`, total `24/2048 = 3/256`. This closes the higher-spin cost-16 certification left `OPEN` by report (which had only old `spin_eval2` values and an independent MC check).

3. **`PROVED` (exact series from scratch) - full corrected `E_c1(β)` through β¹⁶.**
   \[
   \boxed{\ E_{c1}(\beta)=\frac{\beta^4}{128}-\frac{\beta^6}{768}+\frac{\beta^8}{1536}
   +\frac{509\beta^{10}}{1105920}-\frac{165277\,\beta^{12}}{849346560}
   +\frac{1515833\,\beta^{14}}{11890851840}-\frac{3427667\,\beta^{16}}{11415217766400}+O(\beta^{18})\ }
   \]
   The β¹⁶ coefficient decomposes as all-half `-4103867/11415217766400` plus corrected mixed `+161/2717908992` (`5/169869312` case A + `1/33554432` case B) `= -3427667/11415217766400`. This matches report's full coefficient and independently validates it.

4. **`PROVED` Borel radius and exact-rational tolerance audit.**
   - Every graph term through cost 16 has exact nearest Borel singularity at `t=2` (`t/c_*=2/(3π²/11)=0.743022<1`), with a **negative** leading-log coefficient in every term (all same sign). Cumulative through cost 16:
     `C_log = -8372560/π` (was `-688976/π` through cost 16 before the area-16 term; `-666704/π` through area 14). Exact new term: area-16 `240112 R^16` has `C_log·π = -7683584`.
   - Numerical high-order extraction (exact `E_k` to k=100) confirms the per-term targets and slow `1/k` convergence; area-16 `t_est(80)=1.985723`, `t_est(90)=1.988765`; corrected mixed A/B reproduce report values `t_est(80)=1.976785, 1.984184`. Total through cost 16 approaches target with ratios `0.1067,0.3282,0.4787,0.5773,0.6142,0.6454` at `k=20,40,60,80,90,100`.
   - KP roots with full corrected β¹⁶: Bessel-resummed `1.210644709` (matches report `1.210645`; report all-half-only `1.210651917`; old-hs `1.210583298`); β-Taylor order 16 `1.206712010`; β-Taylor order 14 `1.206637411` (matches report `1.206637411`). `E_poly16(1)=7.55429415e-3`, `E_bessel(1)=7.54170766e-3`; `E_poly16(2)=1.9515` vs `E_bessel(2)=0.8482` - Taylor truncation remains uncontrolled near β≈1.2-2.
   - Majorant exact rational audit: `20 e_rat w_up(91/5000)=0.996227898179<1` reproduces report's exact fraction; `20 e_rat w_up(913/50000)=0.999534592428<1`; `457/25000` fails (`1.000636857`). Exact bisection edges: with `e_rat=27183/10000`, edge `0.018268444609903` (width `8.7e-22`); with tighter `e=271828182845905/10^14`, edge `0.018268565904663`. **Tolerance correction:** report's printed decimal `0.018268566` lies slightly above the true edge and fails the strict inequality (`1.000000005` with tight `e`); safe clean threshold `β≤45671/2500000=0.0182684` passes both bounds (`0.99999754`/`0.99999086`). `β≤0.018268` remains safe.
   - Independent exact-rational Rouché re-certification (r=`10^-12`) reads report exact data read-only and reproduces report's tolerance table exactly: M14 nearest complex |β| for `Z_0,Z_1,Z_3,Z_7` = `1.605327161, 1.635806055, 1.638267734, 1.632768175`; negative-real `1.749314470, 1.555253020, 1.495707398`; M12 complex `1.606059, 1.642056, 1.651165, 1.645245`; `[2/2]` Padé poles `2.024976263, 2.158979802, 2.244387080, 2.213081659`, all certified and matching report.
   - Padé poles of corrected `E_c1` in `x=β²` through β¹⁶ (`NUMERICAL`, Durand-Kerner): `[2/2]` complex `|β|=1.3185`; `[3/2]` `1.2799,3.1515`; `[2/3]` `1.4678×2,1.5683`; `[2/4]` `1.4673×2,1.5669,4.3105`; `[3/3]` `1.4672×2,1.5671`; `[4/2]` includes a positive real `0.7772` plus `1.4586`. Adding β¹⁶ leaves the complex-pole scale ~1.32-1.57 and creates an unstable positive-real artifact in `[4/2]`; no stable positive-real singularity is established.

5. **`COUNTEREXAMPLE`/erratum reconciliation (exact).** All 52 mismatching report orbit reps are at area 12 (1 rep, 8 supports), area 14 (11 reps, 288 supports), area 16 (40 reps, 1680 supports); report's printed mismatch counts `8/36/8` are neither orbit nor weighted-support counts. report's `-4103867/11415217766400` is the correct **all-half** β¹⁶ coefficient; its opposite-sign illustration adds the old wrong `spin_eval2` mixed values (`612010/531441`, `263/2304`, weight `10072709/17832200896512`) rather than the certified `1/648`, `1/2048`. report's full `-3427667/11415217766400` is right; its log's mismatch label `{12:1,14:11,16:40}` counts orbit representatives, not supports. report's β¹², β¹⁴, β¹⁶, area distributions and mixed amplitudes are invalid; earlier working reports corrected amplitudes and report mixed amplitudes `1/648,1/2048` stand. `research/4D_BOREL_REMAINDER.md` still quotes the stale area≤10 `-5008/π` (pre area-10 correction; authoritative cumulative through cost 16 is `-8372560/π`; through area 10 alone is `-13968/π`).

---

## 1. Independent enumeration and support structure (`enumb.c`, `sym_orbit.py`, `structure16.py`)

`enumb.c` represents plaquettes and links as packed 32-bit keys in a 6-bit-per-coordinate offset box, maintains the boundary `B = B0 XOR ∂S` by toggling the four links of each added plaquette, branches on the boundary link with the fewest unused incident plaquettes, prunes with `n + ceil(|B|/4) > K`, records at `B=∅` when the support is link-connected, and seeds unused plaquettes sharing a link with S at closures. Memoisation keys each sorted support with two independent 64-bit hashes (128-bit); the hash only changes state deduplication collision risk (negligible) and is cross-checked by two seeds with identical state counts and identical support dumps.

| K | nodes | visited states | supports | counts by area | wall time |
|---:|---:|---:|---:|---|---:|
| 12 | 673,746 | 654,888 | 421 | 1,16,96,308 | 0.29 s |
| 14 | 6,612,716 | 6,519,713 | 3845 | 1,16,96,308,3424 | 3.31 s |
| 16 seed 1 | 63,346,518 | 62,428,082 | 20413 | 1,16,96,308,3424,16568 | 47.50 s |
| 16 seed 2 | 63,346,518 | 62,428,082 | 20413 | identical | 46.55 s |

Symmetry analysis (`sym_orbit.py`; 64 maps = D4 about the square center on `(0,1)` × signed permutations of `(2,3)`) gives orbit-size multisets identical to report's 433-orbit table for every area:

| area | supports | orbits | orbit-size multiset | max-link-mult distribution (incl. boundary) |
|---:|---:|---:|---|---|
| 4 | 1 | 1 | `1×1` | `2:1` |
| 8 | 16 | 1 | `16×1` | `2:16` |
| 10 | 96 | 4 | `32×2,16×2` | `2:16, 4:80` |
| 12 | 308 | 12 | `32×3,64×2,16×4,8×2,4×1` | `2:300, 4:8` |
| 14 | 3424 | 76 | `32×28,16×9,64×37,8×2` | `2:800, 4:2624` |
| 16 | 16568 | 339 | `32×104,64×198,16×34,8×3` | `2:6424, 4:10056, 6:88` |

Area-16 deg-4-link structure: `0` deg-4 links: 6424; `1`: 3360; `2`: 6072; `3`: 624; one degree-6 link (and no deg-4): **88** supports with profile `33×deg2 + 1×deg6`. This degree-6 phenomenon is absent through area 14 and invalidates any patch-parity analysis that assumes only degree-2/4 links beyond area 14 (for cost-16 all-fundamental terms our quaternion evaluator handles all even slot multiplicities directly).

## 2. Independent exact quaternion S³-moment evaluator (`qmoment_eval.py`)

For spin `j=twoj/2`, each link occurrence is represented by `D^j(U^{±1})` in the monomial basis of Sym^{2j}(C²) (integer Gaussian-rational polynomials in quaternion coordinates after substituting the fundamental SU(2) matrix). A link factor is the exact product polynomial integrated over S³ with
\[
\int_{S^3} q_0^{e_0}\cdots q_3^{e_3}\,d\mu
=\mathbf 1_{\text{all }e_i\text{ even}}\ \frac{\prod_i (2a_i-1)!!}{2^{|a|}(|a|+1)!},\qquad a_i=e_i/2,
\]
using exact `Fraction` arithmetic; factors are contracted by sparse variable elimination. Self-tests (`python3 qmoment_eval.py`) all pass, including `χ⁴=2, χ⁶=5, χ_1²=1, χ_{3/2}²=1, cube=1/16, cube spin-1=1/81, area4=1/8, disputed area12=1/2048, caseA=1/648, caseB=1/2048`.

Per-area orbit evaluation (`eval_all_orbits.py` with 7 workers, 24.0 s; `eval_own_orbits.py`, 46.6 s) evaluates all 433 report orbit representatives and all 433 independently-enumerated orbit representatives (plus the 5 mixed orbits). Results: 0 mismatches vs corrected report values; 52 mismatches vs report (1/11/40 orbit reps = 8/288/1680 supports); area-16 distribution `1/32768:7160, 1/8192:3136, 1/2048:6272`, sum `15007/4096`; mixed A `3 orbits (32,32,16) × 1/648 = 10/81`; mixed B `2 orbits (16,8) × 1/2048 = 3/256`. The mixed-spin evaluations are new independent exact certifications (report had exact all-half quaternion checks and MC for mixed terms; report timed out on Chebyshev exact mixed evaluation).

## 3. Exact series and errata ledger (`series_check.py`, `consistency_checks.py`)

From our independently evaluated area sums and exact Bessel-ratio series `t_{1/2}=2I_2/I_1`, `t_1=3I_3/I_1`, `t_{3/2}=4I_4/I_1` (computed from scratch in `series_check.py`):
`E_c1(β)` coefficients β⁴-β¹⁶ are `1/128, -1/768, 1/1536, 509/1105920, -165277/849346560, 1515833/11890851840, -3427667/11415217766400`. All match report's corrected table; β⁴-β¹⁰ unchanged from report; β¹² differs by `-1/1572864`, β¹⁴ by `-43/18874368`, β¹⁶ from report by `+1868311/17832200896512`.

| item | status / exact value |
|---|---|
| report `BL_SERIES` β¹² / β¹⁴ / β¹⁶ | invalid; corrected `−165277/849346560`, `1515833/11890851840`, `−3427667/11415217766400` |
| report mismatches | 52/433 orbit reps; weighted supports 8 (area12) + 288 (area14) + 1680 (area16) = 1976 |
| report mixed amplitudes | wrong `612010/531441` (A) and `263/2304` (B); corrected exact `1/648` (×80) and `1/2048` (×24) |
| report full β¹⁶ | `−3427667/11415217766400` correct; full series matches ours exactly |
| report log mismatch count `{12:1,14:11,16:40}` | orbit reps (not supports); support weights `8/288/1680` |
| report majorant edge decimals | exact e_rat edge `0.018268444609903…` (printed `0.018268445` rounds up); tight-e edge `0.018268565904663…`; safe clean threshold `β≤0.0182684` |
| report all-half β¹⁶ | `−4103867/11415217766400` correct as **all-half only**; full = all-half + `161/2717908992` |
| report old-hs illustration | adds old wrong mixed values (`10072709/17832200896512`), giving `5126635471/24965081255116800`; not the corrected full value |
| report mismatch counts `8/36/8` | refuted; exact orbit counts `1/11/40`, support counts `8/288/1680` |
| report amplitudes ≤14 & mixed `1/648,1/2048` | independently confirmed exactly; log cumulative through cost16 updated to `−8372560/π` (report printed `−688976/π` before area16) |
| `research/4D_BOREL_REMAINDER.md` `−5008/π` | stale pre-area-10 correction; area≤10 alone is `−13968/π`; through cost16 `−8372560/π` |

## 4. Borel singularity radius, KP/Padé diagnostics, majorant and Rouché audits (`borel_audit.py`, `audit_rouche.py`)

**Exact Borel singularity (`PROVED` algebra for finite terms).** Each term is a product of Bessel ratios `R=I_2/I_1` (half-integer spins) and `Q,Q3` (integer spins); every product has nearest singularity `t=2` (report zero-balanced hypergeometric closure), and no singularity in `|t|<2`. Leading log numerator `C_log·π` by area/term:

| term | c_R or coefficient | `C_log·π` | `E_lim` target |
|---|---:|---:|---:|
| area 4-14 bulk | `2,32,672,616,22784` | `−16,−512,−13440,−14784,−637952` | sum `−666704` |
| area 16 bulk | `240112` | `−7683584` | `E_lim=7683584/π=2445760.75` |
| mixed A `1440 R^4 Q^6` | `1440` | `−11520` | `11520/π=3666.93` |
| mixed B `384 R^13 Q3` | `384` | `−10752` | `10752/π=3422.47` |
| **total through cost 16** | | **`−8372560`** | **`8372560/π=2665068.62`** |

All coefficients have the same sign (no cancellation). Since `2<c_*=3π²/11=2.691710`, termwise graph Borel proofs cannot reach any `c_r>c_*`; whether the full sum over all areas/spins cancels the `t=2` branch remains `OPEN` (same O-B1/O-B2 obstruction; no actual Wilson claim).

**Numerical `E_k` audit (exact Fraction series k≤100; `NUMERICAL`):** area-16 target `2445760.7485`, `E80=1403056.145 (ratio 0.5737)`, `E90=1493946.716 (0.6108)`, `E100=1570633.745 (0.6422)`, `t_est80=1.985723`, `t_est90=1.988765`. Mixed A/B reproduced report (`E80` ratios 0.4135/0.5385; `t_est80` 1.976785/1.984184). Total `E80=1538522.894 (0.57729)`, `E90=1636976.745 (0.61423)`, `E100=1719998.749 (0.64539)`. `R,Q,Q3` first coefficients match report; mixed z-series start `1440−43200z+626400z²−5823000z³` and `384−10368z+134784z²−1118160z³` matching report.

**`E_c1` Padé poles `x=β²` through β¹⁶ (`NUMERICAL`):** `[2/2]` complex |β| `1.3185`; `[3/2]` `1.2799,3.1515`; `[2/3]` `1.4678×2,1.5683`; `[2/4]` positive `1.5669` + complex `1.4673×2` + large `4.3105`; `[3/3]` `1.4672×2,1.5671`; `[4/2]` positive `0.7772` + `1.4586`. No stable positive-real singularity; `[4/2]` is an artifact and β¹⁶ does not stabilize a positive pole.

**KP roots (`NUMERICAL`):** Bessel-resummed full cost-16 `1.210644709`; β-Taylor order-16 `1.206712010`; β-Taylor order-14 `1.206637411`; earlier Bessel-14 `1.217070194`. All are optimistic truncated-series scales, not polymer-convergence thresholds; the only rigorous majorant window is `β≤0.0182684`.

**Exact-rational majorant (`PROVED` arithmetic):** reproduces report exact fraction at `91/5000` (`0.996227898179`), checks `913/50000` (`0.999534592428<1`), excludes `457/25000` (`1.000636856662>1`), bracket edge with `e_rat=27183/10000` `[0.018268444609903, …]` width `8.7e-22`; tight `e=271828182845905/10^14` edge `0.018268565904663`; `β=45671/2500000=0.0182684` certified strictly under both.

**Rouché tolerance re-audit (`PROVED` exact rational inequality, read-only inputs):** report M14 roots all certified in disks `r=10^-12`; nearest complex |β| match report to all printed digits: `Z_0 1.605327161`, `Z_1 1.635806055`, `Z_3 1.638267734`, `Z_7 1.632768175`; negative-real `1.749314470, 1.555253020, 1.495707398`; M12 complex `1.606059, 1.642056, 1.651165, 1.645245`. `[2/2]` Padé positive poles certified with exact Rouché: `2.024976263, 2.158979802, 2.244387080, 2.213081659` (all match report). No discrepancy found in the report tolerance table except the rounded-up majorant edge decimals noted above.

## 5. External-survey integration (report) and scope

No external result is load-bearing for the exact finite enumeration/series above. Per report's survey, the closest machine-checked external assets are strong-coupling Wilson area-law/clustering Lean templates (`bharathsrivats/fisher-lorentz-formalization`, Apache-2.0, SU(N), d≥2, `4n|β_W|<1`), which are not used here because they concern the strong-coupling area-law theorem, not exact β¹⁶ graph coefficients; no external 4D weak-coupling Borel/spectral or uniqueness theorem supplies or contradicts these finite-support computations. No unverified external claim is imported. (Credit: report survey, `the working archive`; bharathsrivats/fisher-lorentz-formalization Apache-2.0, not copied.)

## 6. Open items and limitations

- **`OPEN`:** cancellation of the graph-level `t=2` Borel branch in the full all-area/all-spin weak-coupling series; Borel-Stokes/analytic-continuation bounds for actual 4D Wilson `(H2)`; any actual Wilson mass gap, continuum construction, uniqueness, or β≈2.2 threshold claim.
- **`OPEN`:** β¹⁸ and higher coefficients, area-18+ supports, and mixed-spin terms above cost 16; our patch analysis only extends the verified report cost-16 classification (case A/B) and area-16 degree-6 links are not analyzed for mixed cost-16 because they only occur at area 16 where mixed spin would cost ≥17.
- **`OPEN`:** independent re-audit of report BL trial errata and downstream LC4D numbers (not needed for the graph coefficients here; rely only on report's printed corrections where mentioned, not re-proved here).
- **No Lean formalization** was attempted; the Rouché/arithmetic claims are reproducible pure-stdlib scripts in this slot.

## 7. Files and reproducibility (`the working archive`)

- `enumb.c`, `enumb` → `sup14.bin`, `sup16.bin`, `sup16_seed2.bin`; `sym_orbit.py` → `sup16.bin.orbits.pkl`; `structure16.py` → `logs/structure16.log`.
- `qmoment_eval.py` (self-tests), `eval_all_orbits.py` → `tables/qmoment_orbit_amps.csv`, `eval_own_orbits.py` → `tables/qmoment_own_orbits.json`.
- `series_check.py` → `tables/series_exact.json`, `logs/series_check.log`; `borel_audit.py` → `tables/borel_audit.json`, `logs/borel_audit.log`; `audit_rouche.py` → `logs/audit_rouche.log`.
- `consistency_checks.py` → `logs/consistency_checks.log` (**61 PASS / 0 FAIL**).
- Repro commands (from slot dir): `clang -O3 -o enumb enumb.c && ./enumb 16 1 sup16.bin && ./enumb 16 2 sup16_seed2.bin`; `python3 sym_orbit.py sup16.bin`; `python3 qmoment_eval.py`; `python3 eval_all_orbits.py`; `python3 eval_own_orbits.py`; `python3 series_check.py`; `python3 borel_audit.py`; `python3 audit_rouche.py`; `python3 consistency_checks.py`.

**Bottom line.** The corrected strong-coupling coarse activity through β¹⁶ is now independently enumerated (20,413 supports through area 16) and exactly evaluated with a new quaternion S³-moment algorithm; the area-16 distribution `7160/32768 + 3136/8192 + 6272/2048 = 15007/4096`, the two mixed-spin cost-16 amplitudes `1/648` (×80), `1/2048` (×24), and the full coefficient `−3427667/11415217766400` are proved by exact finite computation, with all prior errata reconciled and the Borel/majorant/Rouché tolerance audits tightened. Actual 4D Wilson `(H2)`/mass gap remains `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
