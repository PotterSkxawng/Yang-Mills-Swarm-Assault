# report: R1 Red-Team - Opening 25 (Nonlocal spin-network/loop gas and global sign)

**Slot:** report · **Role:** R1 Red-Team (Opening 25 / report Opening 21) · **Date:** 2026-12-23
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `AUDIT` (erratum/repair), `OPEN`. Actual-Wilson statements are separated from finite/abstract statements throughout. **No top-tier/a candidate result/Clay claim.**

---

## 0. Verdict at a glance

1. **Local seam algebra and orientation convention (`PROVED` exact, independent quaternion S³ moments).** Two barred-index conventions coexist in the corpus and must never be mixed:
   - `Tdag` (inverse / loop-gas convention, `\bar U=U^\dagger=U^{-1}`): with slots `(0,1,2,3)=((a,b),(c,d),(e,f),(g,h))`, signs `(+,+,-,-)` and pairing tensors `P12,P13,P14` (same-sign pair → `ε` on row and col; opposite-sign pair → crossed `δ(row1,col2)δ(col1,row2)`),
     \[
     T^{\rm dag}_{ab,cd}{}^{ef,gh}=\int U_{ab}U_{cd}(U^\dagger)_{ef}(U^\dagger)_{gh}\,dU=\tfrac16(P_{12}+P_{13}+P_{14})
     \]
     verified 256/256 (entry histogram `{-1/6:8, 0:220, 1/6:16, 1/3:12}`); `rank(P12,P13,P14)=3`, `P12∉span(P13,P14)` (`PROVED`).
   - `Tconj` (entry-conjugate convention of report eq. (7) and `check_links.py`, `\bar U_{ef}=\overline{U_{ef}}`):
     \[
     T^{\rm conj}_{ab,cd}{}^{ef,gh}=\tfrac13 S_1+\tfrac13 S_2-\tfrac16 S_3-\tfrac16 S_4
     \]
     verified 256/256; and `Tconj = P0⊗P0 + (1/3) P1⊗P1` (positive spin-channel coefficients `+1,+1/3`), verified 256/256; `Tdag` has the same positive spin-channel decomposition after swapping barred slots `(e,f,g,h)→(f,e,h,g)` (`PROVED` exact).
   - **`AUDIT` (report literal relation repaired):** report's claim `P14 = S1+S2−S3−S4` **fails on 24/256 entries** when `P14=cone.pair_tensor(((0,3),(1,2)))` and `S1..S4` are `check_links.py`'s functions on the same 8-tuple. It holds only after the barred-slot swap `(e,f,g,h)→(f,e,h,g)` (equivalently `Q14=S1+S2−S3−S4` in the `Tconj` pairing basis, where `Q12=S2`, `Q13=S1`, `Tconj=(Q12+Q13+Q14)/6`). The substantive conclusion (positive 3-pairing decomposition in the loop-gas convention, negative `−1/6` four-structure coefficients are a basis artifact, and no positive pure-δ/positive-loop pairing gas represents `T`) stands (`PROVED`).
2. **`AUDIT` - canonical gas equivalence and the word “closed”.** The exact canonical expansion of `Z_Λ(β,{u})` runs over **all nonempty link-connected plaquette sets** `B` (including single plaquettes and supports with degree-1/dangling links), with weights `I_β(B)=∫∏_{p∈B}(e^{βχ_p}−1)dU`. report's 4888-support census enumerates only distinct supports with every touched link of degree `≥2` (“closed”); it does **not** test single plaquettes, dangling supports, or multiplicity patterns `m_p≥2`. If the gas is restricted to min-degree-`≥2` distinct supports, the claimed exact identity with `Z_Λ` is false (single-plaquette monomials are missing). Repair: define the support class as all nonempty link-connected sets and the sign test as `I_β(B)≥0` (full all-spin/full-multiplicity activity), not just the all-fundamental amplitude. Probes of omitted non-closed/multiplicity supports are all positive (`PROVED` finite / `NUMERICAL`): single plaquette `m=1..4`: `0,1,0,2`; perpendicular pair `A,D` `(2,2)=1,(2,4)=(4,2)=2`; triple `A,D,F` `(2,2,2)=1`; cube-corner triad `(2,2,2)=1,(2,2,4)=(4,2,2)=2,(2,4,4)=4`; parallel pair on `2^4` `(2,2)=1,(2,4)=2,(4,4)=4`. No negative activity found.
3. **Abstract negative-amplitude class reproduced independently (`PROVED` finite; `COUNTEREXAMPLE` abstract only).** Own partition enumeration and own 256-row-bit evaluator over exact pairing link tensors reproduces all **238** abstract `F=2` seam supports: `12` negative (`8×−1/2`, `4×−1/3`), `16` zeros, distribution `{0:16, 1/4:96, 1/2:16, 1:88, 4/3:4, 4:6, −1/2:8, −1/3:4}`; canonical example `((0,4),(1,6),(2,3,5,7)) = −1/2`, independent quaternion Monte Carlo `−0.4963 ± 0.0073 (20k samples)`. This independently confirms report `f2_reeval` and the retraction of report check D's legacy “0 negatives, min 1/3”. **These 12 supports are not lattice-embeddable** (a plaquette's two distinct links are glued to one link).
4. **Exact 6j reconciliation (`PROVED`).** In an exact Racah scan over twice-spins `0..4`: `−1/3` occurs 22 times (including `{1/2 1/2 1; 1/2 3/2 1}` and `{1/2 1/2 1; 1 1 1/2}`, both `−1/3`); `−1/2` occurs 7 times and only with a spin-0 label present, e.g. `{0 1/2 1/2; 0 1/2 1/2}=−1/2`, `{0 0 0; 3/2 3/2 3/2}=−1/2`. Thus the abstract F=2 `−1/3` values match genuine nonzero-spin recoupling; `−1/2` is a zero-spin/trivial recoupling (and a spin-network contraction value), not a nonzero-spin 6j sign. This agrees with sibling earlier working reports.
5. **Weight-8/9/10 amplitudes and spin tables (`PROVED` finite / pattern).** Independent `reduced_eval` (report's sl2-projector evaluator, read-only import) confirms:
   - weight-8 seam: `(1,1)=1/128`, `(1,2)=1/648`;
   - weight-9 `(1,3,5)` support: closed form `F(n1,n2,n3)=1/[(n1+1)^4(n3+1)^4]` if `(|n1−n3|≤n2≤n1+n3` and parity even`)` else `0`, with report's naming `n1` on the 5-plaquette block, `n2` on the 1-plaquette block, `n3` on the 3-plaquette block; **32/32 tested triples up to labels 4 match, 0 mismatches**; e.g. `F(1,2,1)=1/256`, `F(1,1,2)=1/1296`, `F(2,2,2)=1/6561`, `F(1,4,3)=1/160000`, non-triangle/odd-parity entries `0`;
   - weight-9 `(1,8)` support: on tested `n1,n2≤3` (`n1` on 1-plaquette block, `n2` on 8-plaquette block), amplitude `=1/(n2+1)^8` if `n1=2`, else `0` (`9/9` entries); in particular leading `F(2,1)=1/256`; all nonnegative;
   - weight-10 odd families tested: `(1,1,4,4)` entries with labels `≤3`: all tested nonzero values positive (`(1,1,1,2)=1/1296`, `(1,1,2,3)=1/20736`, `(2,2,1,1)=1/256`, ...); `(2,2,6)`: `(1,1,1)=0`, `(1,1,2)=1/11664>0`, `(1,1,3)=0`; plus report leading mixed values `(1,1,4,4):1/256`, `(2,2,6):1/2304`, `(2,4,4):1/2304`; no negative spin amplitude found in any tested grid.
6. **`AUDIT` - weight-9 activity series is not the full polymer activity.** The series quoted in report (`I_β(A)=(1/524288)β^{10}−…`) is the sum over all-spin assignments with every plaquette spin label `n_p≥1` (`twoj≥1`), i.e. the normalized character-ratio spin sum (`t_series(n)= (n+1)I_{n+1}(β)/I_1(β)`). The full normalized-activity coefficient includes also the spin-0 (constant `a_0−1`) term at the single plaquette `B2`: `F(B1=1,B2=0,B3=1)=1/256` (`sn_v3`), contributing an equal `1/524288`, so the full normalized activity coefficient is `2/524288=1/262144` (`PROVED` arithmetic). In the unnormalized trace convention, direct multiplicity expansion gives `β^{10}` coefficient `= (1/2!)\operatorname{Amp}_{\rm fund}(m_{B2}=2)=1/2\cdot1/128=1/256` (only the `B2`-doubled multiplicity contributes at order 10). Positivity is unaffected at leading order here (all pieces positive), but the quoted coefficient/definition must be repaired before public use; do not treat the printed series as the full `I_β(A)`.
7. **Extended global sign search (`NUMERICAL` finite exact values; not exhaustive/proof).** No negative all-fundamental amplitude found on `2^4` at weights 11-16: exact `sn_v3` evaluation of **20,610 distinct connected mod-2 2-cycles** (cube-boundary/coordinate-plane XORs plus 267,905 random 3-chain combinations; weights 12: 2,378; 14: 4,531; 16: 13,701) gives **0 negatives** (all strictly positive rationals, e.g. `1/256, 1/4096, 1/65536, 1/1048576, 1/12288, 1/8192`), including profiles with up to 8 degree-4 links `((2,16),(4,8))` and degree-6 links `((2,25),(4,2),(6,1))`. Combined with report's 4,888 supports `≤10` (re-run PASS, `w36_182_checks_rerun.log`) and report's independent census, no negative lattice-realizable support is known. A counterexample to `I_β(A)≥0` on actual `Z^4`/torus remains **`OPEN`**; only abstract non-embeddable negatives exist (`−1/2`, `−1/3`, report `−1/8`).
8. **Actual-Wilson ceiling (`OPEN`).** Nothing here proves a positive local/FK gas, a positive nonlocal gas with FKG/BL gain, `(BL)`, `(X_avg)`, `(H2)`, a transfer-matrix gap, or 4D SU(2) Wilson mass gap. No external 4D weak-coupling loop-gas/spin-network theorem exists in the report survey snapshot; external Potts/random-cluster and loop-gas work are analogies only. `E/H1/H2/P` and Clay problem remain **`OPEN`**.

---

## 1. Orientation conventions resolved (`PROVED` finite)

Rules in the corrected loop-gas (`Tdag`) convention:
- A plaquette slot at position `j∈{0,1,2,3}` carries sign `+` (`U`) for `j=0,1` and sign `−` (`U†=(U^{-1})`, entry `\overline{U_{fe}}` at indices `(e,f)`) for `j=2,3`; reversing a plaquette maps `U→U†`, and `χ_{1/2}(U†)=χ_{1/2}(U)` (same integral), but mixing conventions changes index pairings.
- Link perfect matching weight `1/(k+1)!` for `2k` slots. Same-sign pair → `ε_{row1,row2} ε_{col1,col2}`; opposite-sign pair → `δ_{row1,col2} δ_{col1,row2}`.
- Loop closure: `tr(J^q)=2(-1)^{q/2}` for even directed `J`-edge count `q`, `0` for odd `q` (`J^2=−I`). The legacy pairing evaluator counted undirected `ε` edges; its single-plaquette `m=4` gives `86/27` instead of `2`, `m=6` gives `145/9` instead of `5`, plane spin-3/2 gives `2/27` instead of `0`, and abstract F=2 gives `+1/2` instead of `−1/2`.
- At `m=6` slots, the naive pairing formula was independently compared with exact quaternion S³ moments on 1,000 sampled entries across five sign patterns (all signs, 3+/3−, 5+/1−, 2+/4−, alternating): **0 mismatches** (`linkformula_test.log`). This closes a gap in report, which only tested `m=2,4`; the evaluator is not defective at degree-6 links (relevant to weights 12-16 with degree-6 links).

Convention check for report §0.2/§2: `Tdag=(1/6)(P12+P13+P14)` and `Tconj=(1/3)S1+(1/3)S2−(1/6)S3−(1/6)S4` both hold, but the same-symbol relation `P14=S1+S2−S3−S4` is off by barred-index transpose: it fails 24/256 entries as written and holds after `(e,f,g,h)→(f,e,h,g)`. `rank(S1..S4)=4`, `rank(P12,P13,P14)=3`, `rank(all)=6`.

---

## 2. Repro-check table

| Check | Method / evidence | Result | Label |
|---|---|---|---|
| `Tdag=(1/6)(P12+P13+P14)` 256/256; `Tconj=(1/3)S1+...` 256/256 | independent quaternion S³ moments (`logs/seam_audit.log`) | 0 mismatches | `PROVED` |
| `Tconj=P0⊗P0+(1/3)P1⊗P1`; `Tdag` barred-swapped same | same | 0 mismatches | `PROVED` |
| `P14 = S1+S2−S3−S4` literal | same | **24/256 mismatches**; repaired by barred swap | `AUDIT` |
| `P12∉span(P13,P14)`, ranks | exact Q linear algebra | rank 3 vs 2; independent | `PROVED` |
| Pairing formula at m=6 | 1,000 random entries vs exact moments, 5 sign patterns | 0 mismatches | `NUMERICAL` |
| Abstract F=2, 238 supports | own partition + 256-row-bit evaluator (`logs/abstract_audit.log`) | 12 negatives (`8×−1/2, 4×−1/3`), 16 zeros, distribution exact | `PROVED` finite |
| Abstract F=2 canonical support `((0,4),(1,6),(2,3,5,7))` | own quaternion MC, 20k | `−0.4963 ± 0.0073` vs exact `−1/2` | `NUMERICAL` |
| 6j scan twice-spins 0..4 | exact Racah (`logs/abstract_audit.log`) | 22×`−1/3`; 7×`−1/2` all with spin-0 label | `PROVED` |
| Weight-9 `(1,3,5)` spin formula | `reduced_eval` 32 triples + mapping verification | 32/32 match report formula | `PROVED` finite |
| Weight-9 `(1,8)` spin table | `reduced_eval` 9 entries | `1/(n2+1)^8` if `n1=2`, else 0 | `PROVED` finite |
| Weight-10 `(1,1,4,4)`/`(2,2,6)` spin tables | `reduced_eval` partial grids (`spin_tables.log`) | all values ≥0; leading values match | `PROVED` finite |
| Weight-9 `I_β(A)` `β^{10}` coefficient | direct `sn_v3` multiplicity sum (`logs/w9_series_check.log`) + spin-0 check (`logs/spin0_check.log`) | quoted `1/524288` is all-`n≥1` spin sum; full normalized activity `1/262144` (trace convention `1/256`) | `AUDIT` |
| report master checks re-run | `python3 the working archive` | PASS (28.9 s-102.9 s under load), 4888-support census unchanged | `PROVED` finite (replication) |
| Multiplicity / dangling supports | `sn_v3` (`logs/mult_probe.log`, `cube_probe`) | all positive probes; omitted from 4888 census | `PROVED` finite / `NUMERICAL` |
| Weight 12-16 cycles on `2^4` | 20,610 distinct connected cycles exact; 267,905 sampled 3-chains (`logs/search_cycles_summary.log`) | 0 negative, 0 zero; all positive rationals | `NUMERICAL` exact-values |
| Global `I_β(A)≥0` for all lattice `A,β` | - | still `OPEN` | `OPEN` |
| Actual 4D SU(2) Wilson `(BL)/(X_avg)/(H2)`/gap | - | unchanged `OPEN` | `OPEN` |

---

## 3. What changed vs report / report (errata ledger)

| ID | Target | Finding | Repair/status |
|---|---|---|---|
| E1 | report §0.2/§2 | Literal `P14=S1+S2−S3−S4` mixes the `Tdag` pairing convention (`P14`) with the `Tconj` four-structure convention (`S1..S4`): 24/256 mismatches. | State barred-slot transpose `(e,f,g,h)→(f,e,h,g)` or use `Q14`; substantive positivity/no-go unchanged. Agrees in substance with report E4. |
| E2 | report §0.4 canonical gas / “closed” | Exact gas expansion includes all nonempty link-connected supports (single plaquettes, dangling supports, multiplicities); census covers only distinct min-degree-`≥2` supports. Claimed identity over “closed” supports is incomplete as written. | Redefine support class and sign test on full `I_β(B)`; probes of omitted classes positive so far. |
| E3 | report §0.3 / `w9_formula.py` | Quoted `I_β(A)=(1/524288)β^{10}−…` is the all-spin label `n_p≥1` normalized spin sum, omitting the spin-0/constant term at the single plaquette `B2`; full normalized activity coefficient is `1/262144` (=2/524288), trace convention `1/256`. | Repair series definition/value; positivity at leading order unaffected (`F0=1/256>0`), but do not cite as full activity. |
| E4 | report check D | Legacy pairing evaluator finds 0 negatives among 238 abstract F=2 supports (min `1/3`); corrected orientation gives 12 negatives (`8×−1/2, 4×−1/3`). | Retracted; report audit confirmed independently here. |
| E5 | report §0.2 phrase “no positive pairing-weight tensor” | Corrected already by report: link tensor has positive pairing weights `+1/6` and positive spin-channel weights `+1,+1/3`; sign sits in signed loop closures `2(−1)^{q/2}` / negative 6j. | Keep basis-qualified statement only. |
| E6 | earlier working reports weight-10 all-spin formulas | Verified only on finite grids (`≤3` labels) in report; arbitrary-spin proof not written. | Keep `PROOF SKETCH WITH GAPS` for all-spin closed forms; lattice grid values `PROVED` finite. |

---

## 4. Search detail (weight 12-16, `2^4` torus)

`search_cycles.py` builds mod-2 2-cycles on the `2^4` torus from XORs of the 64 unit 3-cube boundaries, 24 coordinate planes and random 3-chains; even-degree connected supports of weight 11-16 are evaluated exactly with `sn_v3` (cached). 24,707 unique supports reached the evaluator: 20,610 connected (all positive) and 4,097 disconnected (skipped). No odd-degree supports occur because these generators are cycles. Parsed summary in `logs/search_cycles_summary.log`:
- weight 12: 2,378 supports, values `{1/256:864, 1/1024:297, 1/2048:7, 1/4096:1198, 1/65536:12}`;
- weight 14: 4,531 supports, values `{1/2048:208, 1/4096:3267, 1/16384:512, 1/32768:55, 1/65536:489}`;
- weight 16: 13,701 supports, values `{1/4096:6657, 1/8192:1, 1/12288:1, 1/16384:823, 1/32768:733, 1/65536:5234, 1/262144:179, 1/524288:6, 1/1048576:67}`;
- profiles include single-seam `((2,20),(4,2))`, multi-seam up to 8 degree-4 links `((2,16),(4,8))` (`val=1/32768`/`1/16384`), degree-6 `((2,25),(4,2),(6,1))` (`val=1/32768`), and 3- and 4-degree-4-link families; **no negative, no zero**.

Caveat: generated by cube/plane/3-chain combinations, not an exhaustive enumeration of all weight-12+ 2-cycles (cycle space over `F2` has dimension 36); results are exact finite statements for the evaluated supports only. First unexhausted multi-seam all-spin sector remains `OPEN`.

---

## 5. Files and reproduction

All pure Python stdlib, from `[redacted]/yang-mills`:
```sh
python3 the working archive            # logs/seam_audit.log
python3 the working archive        # logs/abstract_audit.log (~8-20 s)
python3 the working archive      # logs/linkformula_test.log
python3 the working archive            # logs/mult_probe.log
python3 the working archive       # logs/w9_series_check.log
python3 the working archive           # logs/spin0_check.log
python3 the working archive       # logs/verify_spin_log.log (32/32 + 9/9)
python3 the working archive      # logs/search_cycles_summary.log
python3 the working archive 150 3   # long search (150 s cap); raw output in logs not committed
python3 the working archive                # report re-run, w36_182_checks_rerun.log
```
- `REPORT.md` (this file); `spin_tables.log`, `w36_182_checks_rerun.log`, `rerun_w36_182_checks.log`.
- `code/`: `seam_audit.py`, `linkformula_test.py`, `abstract_audit.py`, `redteam1.py`, `explore_weights.py`, `weight_audit.py`, `spin_tables.py`, `mult_probe.py`, `cube_probe.py`, `w9_series_check.py`, `spin0_check.py`, `verify_spin_log.py`, `search_cycles.py`, `parse_search_log.py`.
- `logs/`: `seam_audit.log`, `abstract_audit.log`, `linkformula_test.log`, `mult_probe.log`, `w9_series_check.log`, `spin0_check.log`, `verify_spin_log.log`, `search_cycles_summary.log`.

---

## 6. OPEN items / blockers

1. **Global sign `I_β(A)≥0` on all lattice-realizable connected supports, all spins, all multiplicities, all `β>0`**: `OPEN`; no negative found through weight 10 exhaustively (earlier working reports), plus 20,610 weight-12-16 cycles and limited multiplicity probes here; abstract non-embeddable negatives are not lattice-realizable.
2. **Exhaustive weight-12+ all-spin / multi-seam census**: `OPEN` (first multi-seam `(6,6)` / meeting-seam sectors; spin amplitudes beyond tested grids).
3. **Full activity series / positivity of `I_β(B)` as a function of `β`** (not only leading coefficient): `OPEN`; series repair E3 required.
4. **Existence of a convergent positive nonlocal gas with FKG/BL gain and transfer to coarse boundary kernels (`PBC`, `(BL)`, `(X_avg)`, `(H2)`)**: `OPEN`; no fine-to-coarse bridge; report ceilings stand.
5. **Actual 4D SU(2) Wilson mass gap / continuum**: `OPEN`; no breakthrough claim is made.

---

## 7. Credits

- Internal predecessors replicated/audited: report (orientation-aware `sn_v3`, abstract negatives, canonical gas), report (`seam_tensor`, `reduced_eval`, `spin_integral_v185`, weight-8/10 tables), report `research/RANDOM_CLUSTER.md` (local seam tensor theorem and claims audited), report/186/187/188/190, report/294/320 (referee/synthesis), report (exploit sibling) and report (referee sibling) for cross-confirmation, report external survey.
- External context (no external theorem used as a 4D Wilson input): Shoal `<https://shoal.club/shoal/yang-mills-mass-gap>` issues #8/#11; an external public claim October package `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0); Alpöge-Sussman `ethanwsussman/Yang--Mills-LLM-experiment` (cite only; unlicensed, no files copied); Goldstein-Guevara `marikgoldstein/qed3-mass-gap` (Apache-2.0, 3D abelian Higgs, not 4D pure YM); rStation AI preprints (unrefereed, cite only); Potts/random-cluster/loop-gas literature in report/REPORT.md is analogy only.

**Bottom line:** Opening 25's exact local algebra and finite lattice sign census survive independent red-team audit (with convention, support-class, and activity-series repairs); no lattice-realizable negative amplitude was found through weight 10 exhaustively or in 20,610 weight-12-16 cycles; global positivity, a positive nonlocal gas with usable structure, all coarse/fine bridges, and every actual-Wilson target remain `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
