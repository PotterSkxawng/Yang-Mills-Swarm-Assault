# report - E2 Exploit-Bridge, Opening 10: exact series and spin-network enumeration through `β¹⁶ / area 16`

**Slot:** report (E2 Exploit-Bridge) · **Date:** 2026-12-23

**Labels:** `PROVED` = exact finite rational arithmetic / exact enumeration or algebra verified here (computer-assisted; caveats stated); `NUMERICAL`; `AUDIT`; `OPEN`. No actual-Wilson theorem, mass-gap proof, or top-tier/a breakthrough claim is made.

---

## 0. Verdict at a glance

1. **`PROVED` - the full `β¹⁶` coarse-activity coefficient is closed exactly:**
   \[
   \boxed{\ E_{c1}(\beta)\big|_{\beta^{16}}=-\frac{3427667}{11415217766400}
   \approx-3.00271714\times10^{-7}\ }
   \]
   (previously published `-10111943129/24965081255116800 ≈ -4.05043×10⁻⁷` is **wrong**; corrected is `+1868311/17832200896512` higher). The report "β¹⁶ OPEN" caveat is resolved: the two cost-16 higher-spin families were evaluated **exactly** here by a new independent evaluator (`src/hs_eval.py`, exact quaternion `S³` moments + symmetric-power matrices):
   - Case A (area 10, 4 half + 6 spin-1 bubble faces): all three branched symmetry orbits (sizes 32, 32, 16 of the 80 supports) give exact **`1/648`**, so sum `10/81` (old report `612010/531441`/per-support `61201/4251528` rejected).
   - Case B (area 14, 13 half + 1 spin-3/2 face): both symmetry orbits (sizes 16 and 8 of the 24 supports) give exact **`1/2048`**, so sum `3/256` (old `263/2304`/per-support `263/55296` rejected).
   - All-half `β¹⁶` is `-4103867/11415217766400`; adding the exact higher-spin contribution `676200/11415217766400 = 161/2717908992` gives the boxed value. All `β⁴…β¹⁴` coefficients reproduce earlier working reports exactly (`src/series_beta16.py`, `logs_series_beta16.log`).
2. **`PROVED` (computer-assisted exact; area-16 list audited, not independently regenerated) - area-16 support/amplitude table and orbit decomposition pass a full independent list audit, and all 433 orbit amplitudes pass a third independent exact evaluator.** `src/audit_supports.py` verifies every one of the 20,413 lines of `full_16.txt` (counts `1,16,96,308,3424,16568`): distinct, link-connected, boundary exactly the 8-link coarse loop, orbit group size 64, 433 orbit reps with stated sizes disjoint and covering all 20,413 supports (`logs_support_audit.log`). `src/verify_orbits.py` re-evaluates all 433 orbit representatives with the independent quaternion-moment evaluator: **433/433 exact matches, 0 mismatches** (`logs_hs_orbits.log`), giving corrected area sums `1/8, 1/8, 21/32, 77/512, 89/64, 15007/4096`. Area-16 distribution `7160×(1/32768)+3136×(1/8192)+6272×(1/2048)` confirmed.
3. **`PROVED` - Borel `t=2` singularity coefficient sharpened through area/cost 16, no cancellation.** All graph terms remain singular first at `t=2 < c_*=3π²/11=2.69171`; the area-16 all-half coefficient in `R= I_2/I_1` is `c_R=240112`, contributing `E_lim=+7683584/π≈2,445,760.75` (vs area-14 `22784`, `637952/π`). Corrected cumulative leading log coefficient (all-half areas `4…16` + mixed cost-16 A,B):
   \[
   \boxed{\ C_{\log}(t=2)=-\frac{8372560}{\pi}\ }\qquad
   (E_{\rm cum}=8372560/\pi\approx2,665,068.62),
   \]
   vs report's `-688976/π≈-219,308` through area 14/cost 16 - a **12.15×** strengthening with every term of the same (negative) sign. `NUMERICAL` `R^16` sequence: `E_80=1,403,056.1` (ratio `0.574` of limit), `t_est(80)=1.985723`, `t_est(90)=1.988765→2` (`src/borel16.py`, `logs_borel16.log`); `R^14` reproduces report (`E_80=125743.0`, `t_est80=1.987668`). The termwise `c_r>c_*` obstruction (O-B1) therefore only strengthens; full-resummation cancellation remains `OPEN`.
4. **`PROVED`/`NUMERICAL` - KP roots and tolerance scales updated with certified `β¹⁶`.** With the exact series: Bessel-evaluated cost≤14 root **`1.217070194003`**; Bessel cost≤16 all-half **`1.210651916718`**; **Bessel cost≤16 full corrected `1.210644708592`**; β-Taylor order-14 **`1.206637410709`**; **β-Taylor order-16 (now certified) `1.206712009652`**. These are optimistic single-polymer truncations, not convergence proofs. The rigorous fine-animal majorant window is unchanged: `β ≤ 913/50000 = 0.01826` (`PROVED` arithmetic in earlier working reports). Gap to crossover remains ≈66× (`OPEN`).
5. **`AUDIT` - reconciliation of report / report / report table and one erratum in report.**
   - report's full `β¹⁶ = -3427667/11415217766400` and `ec1_series_corrected.csv` are **confirmed exactly** (report had used report exact values `1/648, 1/2048` plus MC; exactness is now independently proved).
   - report's "β¹⁶ OPEN / two higher-spin terms Gram-unaudited" is now **closed**.
   - **Erratum (minor):** report line 12 says "52/433 orbit mismatches: 8 supports at area 12, 288 at area 14, and 8 at area 16". Actual counts from report `audit_series16.csv` (`logs_reconcile.log`): **52 orbit reps = 1 at area 12 + 11 at area 14 + 40 at area 16**; weighted supports = **8 at area 12 + 288 at area 14 + 1680 at area 16 = 1976**. report's orbit breakdown (1/11/40) is correct. (52 orbit mismatches: 1×`5/6144→1/2048`; area-14 11 reps `11/18432→1/2048` or `43/27648→1/1024`; area-16 40 reps `5/98304→1/32768`, `11/73728→1/8192`, `43/221184→1/8192`, `29/55296→1/2048`.)
   - **Partial-series warning:** `logs_series_beta16.log` also prints `β¹⁸,β²⁰` coefficients obtained by expanding only the cost≤16 monomials; these are **not** full `E_{c1}` coefficients (cost 18/20 terms absent) and must not be quoted. Only `β ≤ 16` is complete here.
   - report support-count/β_eff errata (`36→96`, corrected `β_eff`), BL-trial `Q2=5/16 n'^2+1/2n'`, `Q4lead=1/64`, staircase `β²/8` from report remain as stated there and are consistent with our corrected series; not re-derived here beyond the inputs above.

---

## 1. Evidence: exact evaluation of the cost-16 higher-spin amplitudes

`src/hs_eval.py` is self-contained stdlib code. Each `U∈SU(2)` is a unit quaternion `q=(q0,q1,q2,q3)`; `D^n(U)=Sym^n(U_fund)` (`n=1,2,3` for spins `1/2,1,3/2`) is built as a polynomial matrix in `q` in the unnormalised monomial basis, with inverse link signs handled by `q→(q0,-q1,-q2,-q3)`. At each link the product of incident matrix elements is integrated over `S³` using the exact moment
`E[q0^{e0}…q3^{e3}] = ∏(e_i-1)!! / (2^N (N+1)!)` (`N=Σe_i/2`, zero if any `e_i` odd), giving exact `Fraction` link tensors (all real; imaginary parts asserted zero). Face indices are contracted by sparse min-fill elimination; link tensors are cached by `(spin,sign)` pattern.

Validation (`logs_hs_tests.log`, `logs_hs_mixed.log`): `∫χ_{1/2}²=1`, `∫χ_{1/2}⁴=2`, `∫χ_1²=∫χ_{3/2}²=1`, `∫χ_1χ_{1/2}²=1`, cube half `1/16`, cube spin-1 `1/81`, area-4 `1/8`, area-10 branched `1/128`, area-12 underestimated `1/2048`.

| case | rep (face order) | labels (spins) | exact result | report old | time |
|---|---|---|---|---|---:|
| A orbit 32 | `0 1 2 5 7 50 384 3072 3077 3456` | `1,2,2,2,2,2,1,1,2,1` (+bd 1) | **1/648** | `61201/4251528` rejected | 4.1 s |
| A orbit 32 | `0 1 384 2688 2689 2691 2736 3072 3456 5763` | cube faces auto-detected spin-1 | **1/648** | rejected | 8.7 s |
| A orbit 16 | `0 384 385 386 389 391 434 3072 3456 3461` | cube faces auto-detected spin-1 | **1/648** | rejected | 8.2 s |
| B orbit 16 | `0 1 2 3 4 6 48 384 385 386 3072 3075 3076 3456` | spin-3/2 on face 0 | **1/2048** | `263/55296` rejected | 12.7 s |
| B orbit 8 | `0 1 3 48 336 337 339 384 385 721 3072 3075 3411 3456` | spin-3/2 on face 0 | **1/2048** | rejected | 13.3 s |

Sum check: `80×1/648=10/81`; `24×1/2048=3/256`; leading `β¹⁶` contributions `5/169869312 + 1/33554432 = 161/2717908992 = 5.9233×10⁻⁸`. Full series reconstruction: exact `t_j` series `t_{1/2}=2I_2/I_1`, `t_1=3I_3/I_1`, `t_{3/2}=4I_4/I_1` through order 16; `E_c1` coefficients `β⁴…β¹⁶` in `src/series_beta16.py`. Full β¹⁶ = all-half `-4103867/11415217766400` + higher-spin `161/2717908992` = **`-3427667/11415217766400`**.

## 2. Area-16 supports / all-433-orbit third-evaluator check

`src/audit_supports.py` output (`logs_support_audit.log`): 20,413 lines, 0 bad/dup; counts `{4:1, 8:16, 10:96, 12:308, 14:3424, 16:16568}`; all connected and boundary `B0`; symmetry group size 64; all 433 orbit rows `orbit_size` match, disjoint, and cover the full set (`all covered == full set? True`). `src/verify_orbits.py` (`logs_hs_orbits.log`): all 433 orbit reps evaluated with `hs_eval.py` equal `amp_fixed` in report `audit_series16.csv` - **0 mismatches**, weighted sums equal `1/8, 1/8, 21/32, 77/512, 89/64, 15007/4096`. Caveat: the 16,568 area-16 supports come from the report list; their geometric validity/orbit structure is verified here, but independent regeneration of the area-16 list (failed budget in report for 4⁴; not attempted here for bulk) remains `OPEN` as a separate enumeration check. The 4⁴-torus area-16 wrapping enumeration also remains `OPEN`.

## 3. Borel-radius sharpening (transferable numbers)

For each fixed graph term `C∏_f ρ_{n_f/2}` with `ρ_{n/2}=(n+1)I_{n+1}/I_1`, the nearest Borel singularity is exactly `t=2` and leading log coefficient is `-(2N_odd/π) C ∏(n_f+1)` (earlier working reports). Corrected values (all negative, no cancellation):

| term | `c_R` / `C` | `E_lim=-C_log` (`÷π`) |
|---|---:|---:|
| all-half area 4,8,10,12,14,16 | `2, 32, 672, 616, 22784, 240112` | `16, 512, 13440, 14784, 637952, 7683584` |
| mixed A (area10, `ρ_{1/2}⁴ρ_1⁶`) | `10/81` | `11520` |
| mixed B (area14, `ρ_{1/2}¹³ρ_{3/2}`) | `3/256` | `10752` |
| **cumulative area/cost ≤16** | - | **`8372560`** |

`R^16` numerical check (`logs_borel16.log`): `E_20=253604.1`, `E_40=791992.8`, `E_60=1160908.9`, `E_80=1403056.1`, `E_90=1493946.7` → `7683584/π`; `t_est(60/80/90)=1.974370/1.985723/1.988765`. Budget: `t=2<c_*`; `2/c_*=22/(3π²)=0.743022`; remainder/target ratio at `k=10,40` stays `5.94, 1242.6` (unchanged channel rate) while the singular log coefficient is 12.15× larger than previously tabulated through area 14. Any claimed full-series cancellation of the `t=2` branch must cancel `-8372560/π` at leading log (and further higher-area terms beyond 16) - stronger test for Opening 36; cancellation remains `OPEN`.

## 4. Bridge: what this moves downstream

- **Opening 36 (Borel `t=2` / worldsheet cancellation) and Opening 28:** supplies the exact cost-≤16 term-by-term obstruction with strengthened coefficient `-8372560/π` and exact area-16 `c_R=240112`; rules out termwise cancellation through 16; defines a concrete leading-log target that any resummation theorem must cancel.
- **Opening 3/5/6/9 (coarse-action membership / character RG / strong-to-crossover):** closed exact `β¹⁶` coefficient `-3427667/11415217766400`; all downstream truncation/KP/two-coupling/earlier working reports/earlier working reports tables must use the corrected `β¹²,β¹⁴,β¹⁶` and mixed sums. Provided exact `t_j` and `E_c1` series through 16; nothing in `β≤14` changes.
- **Opening 6 / KP frontier:** certified Taylor-16 root `1.206712009652` and Bessel-16 full root `1.210644708592`; rigorous window unchanged `0.01826` - the strong-coupling gap remains `OPEN`.
- **Opening 10 tolerance/enumeration consumers (report GRAPH_ENUM, report):** third independent exact evaluator confirms all 433 orbit amplitudes (0 mismatches), full support-list geometric/orbit audit, and corrected area-16 amplitude distribution. `4⁴` area-16 wrapping and independent area-16 regeneration remain `OPEN`.
- **Adjacent sign-positivity consumer (report):** all 433 all-half orbit amplitudes for areas 4-16 are positive (`1/32768, 1/8192, 1/2048` at area 16), and all five cost-16 mixed orbit amplitudes are positive; no negative coarse-boundary support activity found through area 16 (`OPEN` for actual-Wilson negative activity remains).
- **Transferable lemma/algorithm:** sparse exact `S³`-moment higher-spin spin-network evaluator (`hs_eval.py`) evaluates mixed-spin closed networks (including spin-1 cube and spin-3/2 intersection) with integer/`Fraction` exactness and caching; can be reused by any slot needing exact mixed-spin amplitudes beyond the binary Gram evaluator.
- **External Lean adaptation audit (report):** `bharathsrivats/fisher-lorentz-formalization` is Apache-2.0 and proves only strong-coupling SU(N), d≥2 area-law/clustering with `4n|β_W|<1` (its `YMStatement/YMReview` explicitly not Clay); no 4D weak-coupling/gap input; no Lean files copied or added here. All report external leads remain non-inputs to `E/H1/H2/P`; Shoal issues #8/#11, an external public claim pin `319ecd5…` Apache-2.0, Alpöge-Sussman (no licence, cite only) accurately credited as in report.

## 5. Status table

| Item | Result | Label |
|---|---|---|
| All 433 orbit amplitudes re-evaluated by third independent exact evaluator | 433/433 match; sums `1/8,1/8,21/32,77/512,89/64,15007/4096` | `PROVED` |
| Area-16 support list geometry/orbit audit (20,413 supports, 64-sym, 433 orbits) | 0 bad, full coverage | `PROVED` given list; regeneration `OPEN` |
| Mixed cost-16 amplitudes Case A / Case B exact | `1/648` (3 orbits), `1/2048` (2 orbits); old report rejected | `PROVED` |
| Full `E_c1` `β¹⁶` | `-3427667/11415217766400`; matches report; closes report OPEN | `PROVED` |
| Borel `t=2` cumulative through area/cost 16 | `-8372560/π`; area16 `c_R=240112, E_lim=7683584/π`; `R^16` E_k/t_est consistent | `PROVED` algebra + `NUMERICAL` |
| KP roots (Bessel16 full / Taylor16) | `1.210644708592` / `1.206712009652`; window `β≤0.01826` unchanged | `PROVED` formal + `NUMERICAL` roots / rigorous majorant |
| report mismatch breakdown sentence | weighted area16 is 1680 supports / 40 reps (not 8); total 1976 / 52 reps | `AUDIT` |
| Actual-Wilson membership, overall `(H2)`, c_r cancellation, negative activity | unchanged | `OPEN` |

## 6. Files and reproduction

All under `the working archive`: `REPORT.md`;
`src/hs_eval.py` (self-contained exact higher-spin evaluator + validation tests, `logs_hs_tests.log`);
`src/verify_hs.py` (`logs_hs_mixed.log`); `src/verify_orbits.py` (`logs_hs_orbits.log`, ~5.5 min);
`src/audit_supports.py` (`logs_support_audit.log`, ~1 min); `src/series_beta16.py` (`logs_series_beta16.log`);
`src/borel16.py` (`logs_borel16.log`); `src/reconcile_checks.py` (`logs_reconcile.log`);
`src/shape.py`, `src/check_real.py`, `src/dbg_contract.py` diagnostics.
Reproduce from `[redacted]/yang-mills`: `python3 the working archive`; `python3 the working archive`; `python3 the working archive`; `python3 the working archive`; `python3 the working archive`.

**Bottom line.** The exact coarse-activity series is now complete and certified through `β¹⁶` with corrected higher-spin amplitudes (`1/648`, `1/2048`), area-16 support/amplitude distribution independently audited and re-evaluated, and the Borel `t=2` obstruction sharpened to `-8372560/π`; actual-Wilson membership, H2, Borel cancellation, and the mass gap remain `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
