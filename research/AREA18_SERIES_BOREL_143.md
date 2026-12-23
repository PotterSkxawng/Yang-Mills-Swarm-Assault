# report - Corrected exact coarse activity through `β¹⁸`/area 18, oriented-epsilon evaluator audit, and `t=2` Borel cumulative through cost 18

**Slot:** report (Campaign C09, Computation/Certification 2, E2) · **Workdir:** `the working archive`
**Labels used strictly:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`.

---

## 0. Verdict at a glance

1. **Exact corrected coarse one-step activity through `β¹⁸` (`PROVED`, exact Fractions, computer-assisted enumeration + exact spin networks).** Extending the `b=2` straight-path linked-cluster computation from area 16 to area 18 gives the complete corrected series
   \[
   \begin{aligned}
   E_{c1}(\beta)
   &=\frac{\beta^4}{128}-\frac{\beta^6}{768}+\frac{\beta^8}{1536}
     +\frac{509\beta^{10}}{1105920}
     -\frac{165277\beta^{12}}{849346560}
     +\frac{1515833\beta^{14}}{11890851840}\\
   &\quad-\frac{3427667\beta^{16}}{11415217766400}
     \boxed{\,-\frac{5694677477\,\beta^{18}}{547930452787200}\,}+O(\beta^{20}),
   \end{aligned}
   \tag{0.1}
   \]
   with `β¹⁸` all-half part `-5675871557/547930452787200` and mixed-spin part `-5597/163074539520`. All coefficients `β⁴…β¹⁶` reproduce the corrected report values (`-3427667/11415217766400` at `β¹⁶`) exactly. New support/amplitude data: area-18 supports `101616` in `1764` new orbits (total `2197` orbits through area 18), area-18 all-half amplitude sum `41081/16384`; area-16 corrected amplitude sum `15007/4096`.

2. **Evaluator audit - inherited report/initial-report evaluator is wrong beyond area 10 (`PROVED` exact discrepancy).** The unoriented report `eval_fund_multi` / `coarse_integral` / `spin_eval2` evaluator omits the oriented-epsilon pair sign `pair_orient=v→−1`; it returns `∫χ_{1/2}^4=86/27` instead of `2` and disagrees with the corrected report `spinint_fixed` evaluator on **348 of 2197 orbit representatives** (area 12: `1`, area 14: `11`, area 16: `40`, area 18: `296`). Its area sums `235/1536,1651/1152,137023/36864,3537305/1327104` at areas `12,14,16,18` are all wrong; the old `β¹⁸=-12151231803239/1198323900245606400` and old `β¹⁶=-10111943129/24965081255116800` are rejected. A second independent oriented-epsilon implementation agrees with `spinint_fixed` on **2197/2197** orbits (`0` mismatches). The five higher-spin jobs were independently re-evaluated with report `spin_eval` C (oriented epsilon), giving exactly `10/81` and `3/256` for the two cost-16 mixed monomials (independent exact confirmation of the earlier working reports/report values).

3. **`t=2` Borel leading-log cumulative extended through cost 18 (`PROVED` exact algebra from the corrected data).** Using `C(R_j)=-2/π` for half-integer spins and `0` for integer spins, and `ρ_j=(2j+1)R_j`, the corrected higher-area all-fundamental coefficients are `c_R=240112` at area 16 (`C_num=-7683584`) and `c_R=657296` at area 18 (`C_num=-23662656`), where `C=C_num/π`. Thus
   \[
   C_{\rm all\text{-}half,\le18}=-\frac{32012944}{\pi},\qquad
   C_{\rm mixed,cost16}=-\frac{22272}{\pi},\qquad
   C_{\rm cost\le18}=-\frac{32035216}{\pi}.
   \tag{0.2}
   \]
   The basis of comparison is fixed: through cost 16, `-8372560/π` matches the inherited README value. Every corrected contribution through area 18/cost 18 has the **same negative sign**; the lateral jump coefficient is `64070432 e^{-2β}`. No finite-support worldsheet cancellation appears through cost 18.

4. **Legal-torus `t=2` membership/atypical values: exact status unchanged; no overclaim (`OPEN` core, `PROVED` partial exclusions).** The new exact data strengthen the finite-support persistence side only and do not decide exact 4D legal-torus cancellation: the all-area/spin character sum is nonuniform at weak coupling (O-C1, `QUOTE`/`PROVED` report), so finite-support `C_num` signs cannot be summed to the exact Borel transform. On a legal `L≥8` torus the known real exclusions remain: `{0,π}` cube parity minimum action `12`; constant abelian flux `>19.7`; constant-link real spectrum `{0,2,4,9/2,6,8,10,21/2,32/3}` scales to `≥2L^4≥32`; the explicit action-2 saddle exists only on non-legal `(2,2,1,1)` (legal lift `128`). A legal-torus complex/non-`{0,π}` critical value at `A_C=2`, atypical values at infinity, and H2-specific convolution/zero coincidences remain `OPEN`; exact cancellation remains `PROVED-CONDITIONAL` on `(C1)+(C2)+(B0)`.

---

## 1. Exact area-18 enumeration and certified amplitudes

### 1.1 Supports and orbits

On the periodic `8⁴` fine torus, the boundary-support DFS (`src/enum_supports.c`, `Fmax=18`) plus cube-bubble closure (`src/cube_closure.c`) produced `122029` distinct link-connected supports with boundary equal to the 8-link `2×2` coarse plaquette loop:

| area | 4 | 8 | 10 | 12 | 14 | 16 | 18 |
|---:|---:|---:|---:|---:|---:|---:|---:|
| supports | 1 | 16 | 96 | 308 | 3424 | 16568 | 101616 |
| orbits (64-sym) | 1 | 1 | 4 | 12 | 76 | 339 | 1764 |
| amplitude sum | 1/8 | 1/8 | 21/32 | 77/512 | 89/64 | 15007/4096 | 41081/16384 |

Checks (`check_supports.py`, `logs/check_supports.log`): `0` bad boundaries of `122029`; `0` duplicates; the area-≤16 subset equals the previously verified report `full_16` set (`20413 = 20413`, `0` missing, `0` extra); orbit sizes sum to `122029`; raw enumeration had `115949` lines / `64064` unique cores (duplicate DFS paths deduplicated before closure).

### 1.2 Corrected amplitude distributions

Using `spinint_fixed.py` (oriented epsilon, `∫χ^2=1`, `∫χ^4=2`, manifold formula checked in report and rechecked here):
- area 12: `1/2048 ×308`;
- area 14: `1/8192 ×800`, `1/2048 ×2600`, `1/1024 ×24`;
- area 16: `1/32768 ×7160`, `1/8192 ×3136`, `1/2048 ×6272` (sum `15007/4096`);
- area 18: `-1/262144 ×128`, `1/524288 ×32`, `1/131072 ×26880`, `1/32768 ×73696`, `1/16384 ×880` (sum `41081/16384`).

Negative area-18 amplitudes (`−1/262144`, 128 supports) are a genuine non-manifold spin-network sign; they are retained exactly.

### 1.3 Higher-spin terms through cost 18

Fusion pruning with total spin sum `Σ two_j ≤ 18` leaves exactly five non-all-half orbit assignments across all `2197` orbits: three area-10 orbits with multiset `{1:4, 2:6}` (orbit sizes `32,32,16`, each amplitude `1/648`; sum `10/81`) and two area-14 orbits with `{1:13, 3:1}` (sizes `16,8`, each `1/2048`; sum `3/256`). No new area-16 or area-18 higher-spin family passes fusion at cost ≤18. Their exact `β`-series contributions give `161/2717908992` at `β¹⁶` and `-5597/163074539520` at `β¹⁸`.

### 1.4 Series and Borel table

`tables/series_fixed_18.csv` gives all even coefficients `β⁴…β¹⁸`. `logs/certify_18.py` output (`logs/certify_18.log`): **24 PASS / 0 FAIL**, including corruption tests (`+1` in `β¹⁸` or `+1/16384` in area-18 amplitude detected; old buggy sums rejected) and exact reference matches at `β⁴…β¹⁶`.

Corrected Borel `t=2` table (`tables/orbit_amps_fixed_18.csv`; `logs/borel_cost18_fixed.log`):
| area | supports | amp sum | `c_R` (`R` coefficient) | `C_num=-2A c_R` | cumulative |
|---:|---:|---:|---:|---:|---:|
| 4 | 1 | 1/8 | 2 | −16 | −16 |
| 8 | 16 | 1/8 | 32 | −512 | −528 |
| 10 | 96 | 21/32 | 672 | −13440 | −13968 |
| 12 | 308 | 77/512 | 616 | −14784 | −28752 |
| 14 | 3424 | 89/64 | 22784 | −637952 | −666704 |
| 16 | 16568 | 15007/4096 | 240112 | −7683584 | −8350288 |
| 18 | 101616 | 41081/16384 | 657296 | −23662656 | −32012944 |

Adding mixed cost-16 `−22272` gives total `−32035216/π`; through cost 16 the cumulative is `−8372560/π` (matches README).

---

## 2. Legal-torus `t=2` / atypical-value obstruction (exact status and consumer bridge)

- **What is proved:** finite complex critical value set (`QUOTE`/`PROVED` report); real `{0,π}` cube-parity minimum action `12` on legal `L≥8`; constant abelian flux `L^4(1−cos(2π/L^2))>19.7`; constant-link real spectrum complete and `≥2L^4` on `L^4`; `2D U(1)` classification excludes `2/L²`; exact action-2 critical point on `(2,2,1,1)` only, lift `2L_3L_4`. Our certified data add: finite-support `t=2` log through area 18/cost 18 remains strictly negative (no termwise cancellation).
- **What remains open:** legal-torus (`L≥8`) complex or non-`{0,π}` real critical value `A_C=2`; atypical values at infinity; H2 convolution/zero coincidences at 2; zero-mode/log separation `(B0)`; uniform Stokes/all-chaos/large-cube inputs. The affine toy `f=2+x+x²y` shows finiteness does not exclude atypical infinity values, but is not a Wilson claim. Exact 4D H2 cancellation remains `PROVED-CONDITIONAL` on `(C1)+(C2)+(B0)`; no unconditional 4D Wilson or Clay claim is made.

---

## 3. Files and reproduction

All under `the working archive`; pure Python stdlib + C.
- `src/enum_supports.c`, `src/cube_closure.c`, compiled binaries: area-18 enumeration/closure (`work/full_18.txt`).
- `check_supports.py`, `logs/check_supports.log`: 122029 support/boundary/subset validation.
- `orbit18.py`, `logs/orbit18.log`, `tables/orbits_18.csv`: 64-symmetry orbit reduction.
- `src/spinint_fixed.py` (report corrected evaluator, read-only import), `eval_fixed2.py` (independent directed-epsilon implementation), `eval_spin.py` test; `fixed_amps18.py`, `verify_fixed18.py`, `logs/fixed_amps18.log`, `logs/verify_fixed18.log`: corrected all-half amplitudes, 2197/2197 cross-check, 348 mismatches vs old buggy evaluator.
- `higher_spin_c.py`, `logs/higher_spin_c.log`, `tables/higher_spin_fixed_18.csv`: five higher-spin jobs and exact mixed sums.
- `series_fixed_18.py`, `logs/series_fixed_18.log`, `tables/series_fixed_18.csv`: corrected series through `β¹⁸`.
- `borel_cost18_fixed.py`, `logs/borel_cost18_fixed.log`: exact `t=2` Borel table.
- `certify_18.py`, `logs/certify_18.log`: 24 PASS / 0 FAIL machine-checkable certificate and corruption tests.
- `tables/orbit_amps_fixed_18.csv`, `tables/amp_summary_fixed_18.csv`: full area-18 orbit amplitude data.
- Initial buggy-evaluator artifacts retained for audit: `logs/eval_orbit_amps18.log`, `logs/series_full_18_c.log`.

**Labels:** `PROVED` - corrected exact area-18 support/orbit/amplitude enumeration, fixed-evaluator cross-check, exact `β⁴…β¹⁸` series coefficients, and exact cost-≤18 `t=2` Borel cumulative; evaluator-mismatch counts; exact higher-spin `10/81` and `3/256` confirmation. `PROVED-CONDITIONAL` - exact 4D legal-torus H2 `t=2` cancellation under `(C1)+(C2)+(B0)` (`QUOTE` earlier working reports/report). `OPEN` - legal-torus complex/non-`{0,π}` `A_C=2` membership, atypical values at infinity, H2 convolution/zero coincidences, and actual 4D Wilson H2/Clay.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
