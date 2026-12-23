# report - Independent spin-channel and S³-moment audit for Opening 25 (nonlocal spin-network / loop gas and global sign)

**Slot:** report (B2 Breach-Independent) · **Date:** 2026-12-23
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`. All positive mathematical claims below are finite exact algebra or finite-torus statements unless explicitly marked `OPEN`; no actual 4D SU(2) Wilson mass-gap theorem is claimed.

---

## 0. Verdict at a glance

1. **`PROVED` (spin-channel seam positivity for all 16 sign patterns).** For the SU(2) Haar link tensor with four fundamental slots of arbitrary orientation signs `s∈{+,-}^4` (`+`=U, `-`=U⁻¹),
   `T_s = (1/6)Σ_{matchings} = I_0(L_s)I_0(R_s) + I_1(L_s)I_1(R_s) = id_{2×2}` in the orthonormal CG spin-channel basis `{I_0,I_1}` of `Inv((1/2)^⊗4)` (dual legs converted by `ε`; L=rows of + and cols of −, R=cols of + and rows of −). All 16 sign patterns reconstruct with **0 errors over all 256 binary index entries** (`code/spin_channel.py`). There is no orientation sign and no negative eigenvalue in the local degree-4 Haar tensor in this orthonormal channel basis.
   In the pairing basis `P12,P13,P14`: `P12=[[4,0],[0,0]]`, `P13=[[1,√3],[√3,3]]`, `P14=[[1,-√3],[-√3,3]]` (exact over `Q(√2,√3)`), so `(1/6)(P12+P13+P14)=I`. This confirms report's positive pairing decomposition and explains report's `(1/3,1/3,-1/6,-1/6)` four-structure coefficients as a non-channel basis artifact. (In unnormalized channels `P1=√3 I1`, the same identity is `P0⊗P0+(1/3)P1⊗P1`, both positive, matching sibling report.) Individual channel components may have negative pairing coefficients: e.g. `I1 I1=(1/6)(P13+P14)-(1/12)P12`.

2. **`PROVED` (exact 6j convention separation).** Exact Racah values (`code/sixj.py`):
   - `−1/3`: e.g. `{1/2 1/2 1; 1 3/2 1}={1/2 1/2 1; 1 1 1/2}=−1/3` (twice-spin `{1 1 2;1 3 2}`, `{1 1 2;2 2 1}`); 22 symbols with `−1/3` for twice-spin ≤4 (16 with all labels nonzero).
   - `−1/2`: among twice-spin ≤4 there are 7 symbols equal to `−1/2`, **all containing a zero (trivial) label**, e.g. `{0 1/2 1/2; 0 1/2 1/2}`; none with all labels nonzero in twice-spin 1..4 (sibling report scans 1..6: none).
   - The 12 negative abstract `F=2` seam amplitudes (`8×−1/2`, `4×−1/3`) are closed contractions of multiple link tensors / 6j sums, not single nondegenerate 6j entries.

3. **`PROVED` finite exact (independent evaluator).** A second method - exact quaternion `S³` Haar moments for local link tensors (`m=2,4` verified equal to the spin-channel/pairing tensor) plus **exact binary variable elimination** over plaquette corner indices (no matching enumeration, no loop walk, no union-find, no explicit 2×2 cycle product) - gives:
   - All `2^4` torus supports of weight ≤10 reduce to **29 orbits** under the 384-element torus automorphism group (16 translations × 24 axis permutations). All 29/29 orbit representatives match report's corrected `sn_v3` exactly; 4888 supports total. Exact amplitude census:
     - weight 4: `1/16` (24); weight 6: `1/16` (64);
     - weight 8: `1/256` (768), `1/128` (96, seam orbit); weight 9: `0` (576, odd-degree);
     - weight 10: `0` (1248), `1/256` (1152), `1/1024` (768), `1/4096` (192).
     No negative fundamental amplitude.
   - All 238 abstract `F=2` seam supports independently reproduce report's distribution `{0:16, 1/4:96, 1/2:16, 1:88, 4/3:4, 4:6, −1/2:8, −1/3:4}`. The 8 `−1/2` supports have one degree-4 link of sign type `(1+,3−)` plus two degree-2 links; the 4 `−1/3` supports have two degree-4 links `(3+,1−)` and `(1+,3−)`. These abstract graphs share 3 links between two plaquettes; distinct lattice plaquettes share at most 2 links on `2^4` (1 for `L≥3`), so they are not lattice-realizable.
   - Mixed-spin leading amplitudes independently verified via Chebyshev expansion + variable elimination: `F(1,2,1)=1/256`, `F(1,1,2)=F(2,1,1)=1/1296`, `F(1,4,1)=0` (exact m=6-link evaluation); all 192 weight-9 `(1,8)` supports `F(2,1)=1/256`; weight-10 leading `1/256, 1/2304, 1/2304` for `(1,1,4,4)`, `(2,2,6)`, `(2,4,4)`.

4. **`PROVED` / `AUDIT` (orientation conventions).** Single plaquette `m=2,4,6` gives `1,2,5` (independent `m=2,4` S³/VE = `1,2`; `m=6` = Catalan `C_3=5` by invariant dimension); legacy pairing-loop gives `86/27,145/9`, impossible. Four-plaquette plane with one spin-3/2 plaquette gives `0` independently (Schur orthogonality), legacy `2/27`. Weight-14 cycle `(0,12,13,37,48,52,60,61,63,64,65,69,85,89)` gives independent = `sn_v3` = `1/2048`, legacy `43/55296`. Root cause: `J_{ba}=−J_{ab}`, so a backward traversal of a J-edge contributes `−1` to the loop exponent `q`; the true signed closure is `tr(J^q)=2(−1)^{q/2}` for even `q`, `0` for odd `q`. Legacy counts undirected `|q|`.

5. **`NUMERICAL` / `OPEN` (global `I(A)≥0`).** Exhaustive `2^4` through weight 10 has no negative amplitude. Additional random closed-support search with the independent evaluator (`code/search_tori.py`): 116 supports on `2^4`, 541 on `2×2×2×3`, 661 on `2×2×3×3` (weights ≤16, profiles with degree-6 links included): **0 negatives** (1318 evaluated). Sibling report reports >11k larger-torus samples with 0 negatives; sibling report reports all 575 fundamental orbits at weight ≤14 strictly positive and 243 mixed orbits (193 pos, 50 zero, 0 neg) using orientation-aware report data. We cite those weight-12/14 results as sibling finite exact data, not re-proved here. Whether `I(A)≥0` for every lattice-realizable support (or `I_β(A)<0` exists) remains **`OPEN`**. A positive nonlocal connected-support gas exists iff all `I(A)≥0` (report); even then it has no local FK/FKG structure and does not by itself move the actual 4D SU(2) Wilson walls.

---

## 1. Files / reproduce

- `code/spin_channel.py` - Q(√2,√3) CG channel basis, all 16 sign-pattern degree-4 tensors (0/256 errors each).
- `code/sixj.py` - pure-stdlib exact Racah 6j table.
- `code/channel_contract.py` - independent evaluator: exact S³ quaternion moments + spin-channel consistency + binary variable elimination (`contract_copies`, `contract_fundamental`).
- `code/orbits.py`, `code/eval_orbits.py` - torus automorphism orbits; all 29 orbit reps compared to `sn_v3` (`data/orbit_values.json`).
- `code/f2_independent.py` - 238 abstract `F=2` supports re-evaluation (`tables/f2_negative_supports.csv`).
- `code/mixed_verify.py`, `code/f141_check.py`, `code/audit_orient.py` - mixed-spin and orientation audit checks.
- `code/search_tori.py` - random larger-torus search (0 negatives in 1318 samples).
- `code/checks.py` - master exact checks (all PASS, ~13 s); `code/gen_tables_logs.py` regenerates `logs/` and `tables/`.
- Logs: `logs/checks.log`, `logs/spin_channel.log`, `logs/sixj.log`, `logs/f2_independent.log`, `logs/audit_orient.log`, `logs/f141_check.log`, `logs/mixed_verify.log`, `logs/eval_orbits.log`.
- Tables: `tables/amplitude_census_2_4.csv`, `tables/orbit_values.csv`, `tables/f2_negative_supports.csv`, `tables/search_summary.csv`.

**Reproduce:** `python3 the working archive` → `ALL report CHECKS PASSED`; `python3 the working archive` → all logs/tables.

---

## 2. Credits

Internal: report (corrected orientation evaluator `sn_v3`, local seam audit, abstract `F=2` re-evaluation), report (`RANDOM_CLUSTER.md`, four-structure seam coefficients, 6j checks), earlier working reports seam enumerations, report graph enumeration and weight-≤14 orbit data, report lattice indexing, sibling report (B3) and report (E2) Opening-25 reports (cross-checked where overlapping; weight 12/14 census and block-gluing lemmas cited as sibling results). External context from survey report: Clay problem remains open; no external 4D weak-coupling estimate closes `E/H1/H2/P`. Required external credit lines for related context: Shoal, `shoal/yang-mills-mass-gap`, <https://shoal.club/shoal/yang-mills-mass-gap>, issues #8 (V-2) and #11 (V-5); an external public claim 2026 Yang-Mills Lean construction package, `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0); L. Alpöge and E. Sussman, `Yang--Mills-LLM-experiment`, <https://github.com/ethanwsussman/Yang--Mills-LLM-experiment> (cite only; no licence, no files copied). No external code or data was copied into this slot's work.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
