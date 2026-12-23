# report - R2 Referee/Replication: Opening 25 (Nonlocal spin-network/loop gas and global sign)

**Slot:** report · **Role:** R2 Referee/Replication · **Wave:** report · **Date:** 2026-12-23

**Outputs in this slot:** `REPORT.md` (this verdict card), `referee_core.py` (independent pure-stdlib exact checks), `check_f2_negatives.py`, `full_census.py`, `logs/core_checks.log` (18 PASS / 0 FAIL), `logs/s8_checks.log` (2 PASS / 0 FAIL), `logs/f2_negatives.log` (10/10 listed negatives reproduced), `logs/full_census.log` (independent full 4888-support census: 0 negatives).

---

## 0. Verdict card (one screen)

1. **The report orientation-aware evaluator and the core Opening-25 algebra are independently confirmed (`PROVED`).** Using an independent implementation - exact quaternion `S^3` moments for the local link tensor and a direct edge-ID cycle walk (not the report rollback-DSU algorithm) for fundamental spin-network integrals - we reproduce:
   - `T_{ab,cd}^{ef,gh} = ∫ U_ab U_cd (U^{-1})_ef (U^{-1})_gh dU` has entry histogram `{-1/6: 8, 0: 220, 1/6: 16, 1/3: 12}` and is exactly `T = (1/6)(P12 + P13 + P14)` in the three local pairings (`P12` same-sign/same-sign, `P13,P14` crossed `δ` pairings); `P12 ∉ span(P13,P14)`, and the spin-channel expansion has both coefficients positive (`+1, +1/3`) with the appropriate anti-fundamental index pairing.
   - Exact Racah 6j: `{1/2 1/2 1; 1/2 3/2 1} = {1/2 1/2 1; 1 1 1/2} = -1/3`, positive control `{1/2 1/2 1; 1/2 1/2 1} = 1/6`; scan over twice-spins `1..4` gives **363 nonzero / 180 negative** (negative rational values in that scan: `-1/3, -1/6, -1/12, -1/10, -11/60, -3/70`). **Clarification:** `-1/2` is **not** a 6j value in our twice-spin `1..5` scan (no occurrence); the exact `-1/2` entries are **abstract `F=2` spin-network amplitudes** (8 copies in report's corrected scan).
   - Independent evaluator values: single plaquette `∫χ_{1/2}^2 = 1`, `∫χ_{1/2}^4 = 2`; `2^4` coordinate plane weight-4 `= 1/16`; sampled weight-8 seams `= 1/128`, embedded weight-8 `= 1/256`, sampled weight-10 embedded/one-seam positive (`1/256`).
2. **The corrected orientation evaluator's abstract counterexamples reproduce exactly (`PROVED`):** abstract `F=2` support `((0,4),(1,6),(2,3,5,7))` gives `-1/2`; report's four-plaquette abstract support gives `-1/8` (leading activity `-β^4/128 < 0`); all 10 listed negative abstract `F=2` supports in `report/logs/f2_reeval.log` reproduce exactly (`7× -1/2`, `3× -1/3`; full log distribution `8× -1/2`, `4× -1/3`, 12 negatives, 16 zeros among 238 supports). The report orientation audit stands.
3. **Weight-8 seam `S_8` at `(j1,j2)=(1,1/2)` is independently proved to be `1/648`, not `98/6561` (`PROVED` exact).** Our 16-subset Chebyshev expansion (using the corrected fundamental evaluator) gives `E(S)=1/16` for every proper subset `S ⊊ P01` (all 15 subsets: sizes 0,1,2,3) and `E(P01)=83/1296`; hence
   `Amp_{S_8}(1,1/2) = E(∅) - 4·(1/16) + 6·(1/16) - 4·(1/16) + 83/1296 = -1/16 + 83/1296 = 2/1296 = 1/648`.
   Thus the report `98/6561` refutation and its intermediate values `97/1296` and `10721/104976` are **erroneous** (legacy orientation-bug evaluator); the report/187/190 value `1/648` stands, and the general weight-8 all-spin formula remains supported by the Gram/structural arguments and checked points (label `PROVED-CONDITIONAL` for arbitrary spins).
4. **report's "all-fundamental positivity theorem" `E(m) ≥ 0` is false in the abstract class (`COUNTEREXAMPLE`).** The exact `-1/2` and `-1/8` supports above refute it; the parity argument fails because the loop factor `2(-1)^{q/2}` can be `-2` for `q ≡ 2 (mod 4)` even when the number of same-sign edges is even. On the actual `2^4` lattice, our independent full census of all 4888 stored connected closed supports of weight `≤10` (`logs/full_census.log`, 16.12 s) confirms **0 negatives**: weight 4: 24×`1/16`; weight 6: 64×`1/16`; weight 8: 768×`1/256` + 96×`1/128`; weight 9: 576 zeros; weight 10: 1152×`1/256`, 768×`1/1024`, 192×`1/4096`, 1248 zeros. The global test `I(A)≥0` for all connected supports, all spins and all `β` remains **`OPEN`**.
5. **Weight-8/10 lattice status (`PROVED` finite):** stored `2^4` counts by weight `4,6,8,9,10` are `24,64,864,576,3360`; weight-8 splits `768` embedded + `96` seam; weight-10 degree profiles are `{(2^18,4^1):1536, (2^8,3^8):96, (2^20):576, (2^14,3^4):1152}` (so `576` embedded, `1536` single-degree-4 seam, `1248` odd-incidence zero-block supports). The full census reproduces the exact amplitude distribution above. The weight-10 all-spin formulas `(4,6): (a+1)^-4 (b+1)^-4` and `(10,): (a+1)^-10` were checked on a `3×3` grid (report) and fit the single-seam fusion-multiplicity argument (report, `PROOF SKETCH WITH GAPS` for arbitrary spins); **no lattice-realizable negative activity was found**; first untested multi-seam weight-12 sector remains `OPEN`.
6. **Scope and non-consequences (`PROVED` ceiling):** all exact sign/spin-network results concern the **fine** Wilson character/fugacity expansion. No positive local `δ/ε`-pairing/loop gas represents the spin-1/2 seam tensor; no theorem transfers fine-gas positivity to the coarse push-forward boundary kernels `D_x` or proves `(BL)/(X_avg)/(H2)` for actual 4D SU(2) Wilson. Uniform-in-`L` absolute `(BL)` is obstructed for clustered local Wilson by the report volume-delocalization argument; no a candidate result / Clay claim.
7. **External comparator:** the report survey found no external 4D weak-coupling loop-gas/random-cluster/spin-network theorem that closes Opening 25; external Potts/random-cluster and loop-gas work are statistical analogies only (`report/REPORT.md`, `external_research/HANDOFF.md`). All `E/H1/H2/P` and mass-gap targets remain `OPEN`.

---

## 1. Independent replication table

| # | Check | Independent method here | Result | Label |
|---|---|---|---|---|
| R1 | Local link tensor `T` from quaternion `S^3` moments | symbolic `a,b,c,d` monomials + exact `S^3` moments | histogram `{-1/6:8, 0:220, 1/6:16, 1/3:12}`; four-structure and spin-channel identities 256/256 | `PROVED` |
| R2 | Three local pairings `P12,P13,P14` | explicit `ε/δ` pair tensors on 8 indices | `T=(1/6)(P12+P13+P14)` 256/256; `P12 ∉ span(P13,P14)` exact linear algebra | `PROVED` |
| R3 | Exact 6j values and scan | Racah formula with doubled labels, exact `Fraction` | `-1/3,-1/3,+1/6`; twice-spins `1..4`: `363` nonzero / `180` negative; no `-1/2` in twice-spins `1..5` (`1121` nonzero / `580` negative) | `PROVED` |
| R4 | Orientation-aware fundamental evaluator | direct edge-ID cycle traversal with `Z_4` signed `J` edges | single plaquette `m=2,4`: `1,2`; plane weight-4 `1/16`; sampled weight-8 seam `1/128`, embedded `1/256`; sampled weight-10 positive | `PROVED` finite |
| R5 | Abstract negative supports | same evaluator on given abstract plaquette/link/sign data | `((0,4),(1,6),(2,3,5,7)) = -1/2`; report 4-plaquette `= -1/8`; 10/10 listed negative `F=2` supports reproduced (`7× -1/2, 3× -1/3`) | `PROVED` |
| R6 | Weight-8 `S_8` `(j1,j2)=(1,1/2)` | 16-subset Chebyshev expansion over `χ_1=χ_{1/2}^2-1` | `E(S)=1/16` (all 15 proper subsets), `E(P01)=83/1296`; total `-1/16+83/1296=1/648`; excludes `98/6561` | `PROVED` |
| R7 | Stored `2^4` support census | read `supports_2_4_k10.json`; degree-profile classification | counts `(4:24, 6:64, 8:864, 9:576, 10:3360)`; weight-8 `768+96`; weight-10 profiles as in §0.5 | `PROVED` finite |
| R8 | Full 4888-supports corrected evaluation | independent `full_census.py` with our direct cycle evaluator | **0 negatives**; exact distribution: w4 24×`1/16`; w6 64×`1/16`; w8 768×`1/256`+96×`1/128`; w9 576 zeros; w10 1152×`1/256`+768×`1/1024`+192×`1/4096`+1248 zeros; runtime 16.12 s (`logs/full_census.log`) | `PROVED` finite |

**Runtime note:** `referee_core.py` core sections (R1-R5, R7) run in `<1 s` idle (`logs/core_checks.log`, 18 PASS / 0 FAIL); the `S_8` 16-subset section took `90 s` under heavy shared load (`logs/s8_checks.log`, 2 PASS / 0 FAIL); `check_f2_negatives.py` logs 10/10 in `logs/f2_negatives.log`.

---

## 2. Errata and statement-fidelity ledger

| ID | Target | Finding | Required action / status |
|---|---|---|---|
| E1 | report §0.5, §3 | `S_8` all-spin value at `(1,1/2)` claimed `98/6561` (ratio `784/81` vs `1/648`); claimed intermediate `E=97/1296, 10721/104976`. Our corrected Chebyshev sum gives `1/648`; see R6. | **Retract** the `98/6561` refutation and intermediate legacy values; report/187/190 formula value `1/648` stands. This agrees with report prior referee flag and is independently proved here. |
| E2 | report §0.3, §1 R10 | Claimed theorem `E(m) ≥ 0` for every closed support and all multiplicities; claimed all 238 abstract `F=2` seam supports positive (min `1/3`). | **False in abstract class:** exact `-1/2` and `-1/8` supports; parity proof flaw (`2(-1)^{q/2}` negative when `q≡2 mod 4`). Restrict to the actual checked lattice sector (weight ≤10 on `2^4`); do not export the all-fundamental all-order theorem. |
| E3 | report §0.4 / R7-R8 | `238` abstract `F=2` supports "0 negatives, min 1/3"; `F=3` `106544` supports "0 negatives". | Corrected evaluator gives `12` negatives (`8× -1/2`, `4× -1/3`), `16` zeros, `153` changed values among 238; `F=3` scan based on legacy evaluator is suspect and should be recomputed before any public use. |
| E4 | report §1 / report §0.2 / report §2.3 / report §0.2 | Displayed four-structure/spin-channel formulas match an entrywise-conjugate `\bar U` convention; with the standard anti-fundamental `\bar U = U^{-1} = U^\dagger` (as in report `link_check.py`), the index pairings are `(a,c)↔(f,h)` and `(b,d)↔(e,g)` for the spin-channel formula (and the four-structure formula has `e↔f, g↔h`). | Numeric histogram, positive spin-channel coefficients and three-pairing positivity are unchanged; state `\bar U=U^{-1}=U^\dagger` and index ordering explicitly. |
| E5 | report / report §0.3 | "238 abstract `F=2` seam supports positive" and `S_8` closed-form `1/648` attack propagated in synthesis. | Reconcile with E1-E3; keep only the verified formula at checked points and the verified lattice positivity through weight 10. |
| E6 | report §6 / report §3 | Weight-10 all-spin formulas are exact-grid verified in report and structurally nonnegative by single-seam fusion multiplicities in report; arbitrary-spin proof not fully written. | Keep label `PROOF SKETCH WITH GAPS` for all-spin weight-10 closed formulas (grid `PROVED` finite); do not upgrade to all-order theorem. No defect found in the lattice data through weight 10. |

---

## 3. OPEN items

1. **Global sign test `I(A)≥0`**: all connected closed supports, all spins, all `β>0`; no negative lattice-realizable support found through weight 10. First candidate multi-seam higher-spin sector: weight `12` `(6,6)` classes on `2^4` and weight `≥16` meeting seams (`(1,5,5,5)`), where recoupling 6j signs could survive the spin sum. `OPEN`.
2. **Weight-10 all-spin closed forms** beyond the verified `3×3` grid; weight-12/14 lattice census and all-spin amplitudes. `OPEN` / `PROOF SKETCH WITH GAPS`.
3. **Positive connected-support nonlocal gas** with convergent weights `w_B=I_β(B)≥0`: equivalence to all-`A` positivity is `PROVED` algebraically (report); existence as a convergent gas and any FK/FKG/domain-Markov structure remain `OPEN` (and no transfer to coarse kernels).
4. **Coarse/fine bridge**: `PBC`/`(B-dom)`/`(SLAB)` for actual blocked Wilson law; fine-gas positivity does not imply coarse kernel positivity. `OPEN`.
5. **Actual 4D SU(2) Wilson**: `(BL)` (fixed-`L`/bounded aspect or relative), `(X_avg)`, uniform `(H2)`, mass gap, continuum - all `OPEN`. No top-tier/a candidate result/Clay claim.

---

## 4. Credits and external context

- **Internal predecessors replicated/audited:** report (orientation-aware evaluator `sn_v3`, corrected weight-14/abstract negatives, canonical gas equivalence), report (spin-channel decomposition, abstract `-1/8` testbed, weight-8/10 tables), report/186/187/188/190, report (hostile referee; first flagged report errors), report (referee region synthesis), report (external survey), and `external_research/HANDOFF.md`.
- **External context (from report survey/handoff; no external theorem used as a 4D Wilson input here):** Shoal `<https://shoal.club/shoal/yang-mills-mass-gap>` issues #8/#11; an external public claim October package `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0); Alpöge-Sussman `ethanwsussman/Yang--Mills-LLM-experiment` (cite only; unlicensed); Goldstein-Guevara `marikgoldstein/qed3-mass-gap` (Apache-2.0, 3D abelian Higgs, not 4D pure YM); rStation AI preprints (unrefereed; cite only); Potts/random-cluster and loop-gas literature listed in report/REPORT.md are statistical analogies only.

---

## 5. Files and reproduction

From `the working archive`:
```sh
python3 -u -c "import referee_core as rc; rc.section_local(); rc.section_eval(); rc.section_census(); rc.section_6j(); print(rc.PASS, rc.FAIL)"  # core: 18 PASS / 0 FAIL
python3 -u -c "import referee_core as rc; rc.section_s8(); print(rc.PASS, rc.FAIL)"                                      # S8: 2 PASS / 0 FAIL (slower)
python3 -u check_f2_negatives.py                                                                                         # 10/10 listed negatives
# optional full 4888-support census (may take longer under load):
python3 -u full_census.py
```
- `referee_core.py` - independent exact checks (quaternion moments, 6j, orientation-aware cycle evaluator, Chebyshev `S_8`, stored census).
- `check_f2_negatives.py` - re-evaluation of listed negative abstract `F=2` supports.
- `full_census.py` - independent full `2^4` weight-≤10 census driver.
- `logs/core_checks.log` (18 PASS / 0 FAIL), `logs/s8_checks.log` (2 PASS / 0 FAIL), `logs/f2_negatives.log` (10/10), `logs/full_census.log` (independent full 4888-supports census, 0 negatives, 16.12 s).

**Bottom line:** accept the report orientation-aware local tensor/evaluator, exact 6j scan, `S_8` `1/648` value, and abstract negative counterexamples (`-1/2`, `-1/8`); reject the report `98/6561` refutation and its all-fundamental positivity theorem; accept the independent full lattice weight-≤10 census (4888 supports, 0 negatives, exact amplitude counts); global `I(A)≥0`, weight-12+ multi-seam all-spin sign, nonlocal positive gas, coarse PBC transfer, and all actual-Wilson mass-gap targets `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
