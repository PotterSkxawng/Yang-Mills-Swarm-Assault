# Boundary-canonical closed-support census and exact endpoint certificate audit

**Scope:** independent certified enumeration of closed mod-2 plaquette supports arising as boundaries of small link-connected 3-cube animals, exact audit of the parity hybrid-profile endpoint at beta_0 = 600203/1000000, and exact replication of selected rational constants. All arithmetic is exact (integer/Fraction) or outward-rounded rational interval arithmetic; enumeration code is pure C++17/Python standard library.

## 0. Results at a glance

1. **Boundary-canonical census (PROVED within the inherited <=5-cube filling scope).** Re-enumerating all 653,581 translation classes of link-connected 3-cube animals with <=4 cubes plus all 2,200 admissible one-cube (5-cube) completions gives, under boundary-translation canonicalization, embedded-support counts through a fixed (0,1) plaquette
   `N_p(6,10,12,14,16) = (4, 60, 80, 1092, 2728)`,
   with translation classes `(4, 36, 40, 468, 1023)`. Non-embedded (seam) classes are `120` at n=12 (through-plaquette count `240`) and `3096` at n=16 (`8256`).
2. **Resolution of the (80/2728 vs 90/2772) discrepancy (ERRATUM).** Using the earlier cube-normalization convention, where the boundary key inherits the translation of the cube filling rather than being re-canonicalized as a boundary, our same animal database reproduces exactly `N_p(12,16) = (90, 2772)` (keyB class counts `165` at n=12 and `4137` at n=16 versus boundary-canonical `160` and `4119`). The excess is entirely translation-duplicate copies of the same boundary supports: `5` duplicate classes (+10 through-plaquette count) at n=12 and `18` duplicate classes (+44) at n=16, all embedded. We exhibit all `23` boundary/translation witness pairs in the local JSON table; each pair consists of two cube fillings with identical canonical boundary (keyA) but different cube-normalized boundary shifts (keyB). The counts `(80, 2728)` are the correct deduplicated values; `(90, 2772)` must be retired.
3. **Repaired n=18 <=4-cube slice and 5-cube additions.** The n=18 boundary-canonical and cube-normalized counts coincide: `15348 = 6476 embedded + 8872 seam` classes, through-plaquette count `46044`. Thus the earlier n=18 <=4-cube count has no normalization duplication. At n=12 the five reported 5-cube "new" classes are all translation duplicates of existing supports (genuine new boundary-canonical classes: `0`); at n=16 the genuine new count is `192` (not `210`; the extra `18` are the duplicate transitions above). We also correct a supporting statement: the minimum boundary size of a link-connected 4-cube animal is `12`, not `14`. The face-candidate 5-cube pass remains complete for boundary size `<=16` within the <=5-cube filling scope because a fifth cube sharing no face adds 6 boundary faces and would give at least `12+6 = 18 > 16`.
4. **Endpoint profile certificate audit (ERRATUM / OPEN).** Our independent exact Bessel-interval engine reproduces the listed parity-profile endpoint margin at `beta_0 = 600203/1000000`, `F_s = 1157/100000`, `q_s = 1000001/1000000`: exact upper-bound margin `+3.2453050596022065e-6`. However, that listed model omits the n=11 multi-double sheet sector. Adding the documented universal upper bound for the F=12 and F=16 n=11 structures (`4 x^12 * 4800` and `4 x^16 * 39321600`) changes the margin to `-1.533326943069e-5` (F=16 alone: `-1.199825541785e-5`); scaling the F=16 count to the corrected 36-class rooting total `47185920` gives `-1.838198152618e-5`. We also reproduce the earlier erratum arithmetic (`F_s=0.011565`, `q_s=1`) exactly at `-1.485634777149e-5`.
5. **Logical adjudication of the endpoint dispute.** An upper bound that exceeds the budget does not prove that the true profile fails to cross; it proves only that the crude upper-bound certificate fails. Conversely, a feasible certificate that omits a positive sector does not prove crossing. Hence the true status of the complete parity-profile at `beta_0` is `OPEN` until the exact weighted n=11 F=16 contribution (or a tight bound below the repaired margin) is computed. The earlier claims that the crossing is "killed" and that the endpoint is "certified" are both overstated on the stated formulas.
6. **Exact constant replication.** All 32 assertions in the independent checker pass, including: delta = e^(1/8192)-1 leading digits `1.220777633837710765e-4`; a_* = `9.010852311502157306...`; the area-18 weighted amplitude identity `41081/16384` and `c_R = 657296`; beta^18 exact decomposition `-5694677477/547930452787200`; beta^16 `-3427667/11415217766400`; Borel numerators `-8372560` through cost 16 and `-32035216` through cost 18; cap aggregate `36*(260/27)*5 = 5200/3`; cap16 aggregate `888*(260/27)*7 = 538720/9`; sharp band thresholds `R1=15/49`, `R2=15/64` at beta_B=1/7 and `C_*(2/137)=3416/3425<1`; and the doubled-cube counterexample `49152 > 9375`.

## 1. Exact census table

Boundary-canonical counts from the full <=5-cube pass:

| n | embedded classes | embedded through-plaquette | seam classes | seam through-plaquette | keyB classes (earlier convention) | keyB through-plaquette |
|---:|---:|---:|---:|---:|---:|---:|
| 6 | 4 | 4 | 0 | 0 | 4 | 4 |
| 10 | 36 | 60 | 0 | 0 | 36 | 60 |
| 12 | 40 | 80 | 120 | 240 | 165 | 330 |
| 14 | 468 | 1092 | 0 | 0 | 468 | 1092 |
| 16 | 1023 | 2728 | 3096 | 8256 | 4137 | 11028 |
| 18 (<=4 cubes) | 6476 | 20376 | 8872 | 25668 | 15348 | 46044 |

At n=18, `20376+25668 = 46044`; the embedded/seam split of through-plaquette counts is recovered from the canonical faces. The n=12 and n=16 keyB rows reproduce the inherited `(90, 2772)` table exactly (`330-240=90`, `11028-8256=2772`).

## 2. Witness structure and verification

Each of the 23 witness records contains a canonical boundary face list, the set of distinct cube-normalization shifts (`delta`), and two explicit cube fillings. The pure-Python verifier recomputes both mod-2 boundaries from the cube fillings, confirms both canonicalize to the same boundary (keyA), and confirms their cube-normalized keys (keyB) differ. Example n=12 witness: the four cubes `[[0,0,0,0],m]` for `m=0,1,2,3` and the four cubes `[[1,0,0,0],0], [[0,1,0,0],1], [[0,0,1,0],2], [[0,0,0,1],3]` have the same 12-face boundary support (through-plaquette count 2) but cube-normalization shifts `[0,0,0,0]` and `[0,0,0,-1]`. Summing `plaq01*(number of distinct shifts - 1)` over all 23 witnesses gives exactly `54 = 10 + 44`, matching the observed overcount.

## 3. Endpoint arithmetic details

The exact engine encloses `I_n(beta)` by a positive-term partial sum through M=30 plus a geometric tail, then bounds `u=I2/I1` and `a1=I3/I1` by monotone quotients. The profile functional is the listed parity hybrid functional with embedded counts through 22, embedded tail from 24, exact low-weight seam/cap terms, the F=12 cap term, the F=16 cap shell, and the parity 5-choice tail from 24. All decisions are exact `Fraction` comparisons; no floating-point decision is used.

The omitted n=11 F=16 upper term is `1.524356047745e-5` at the endpoint point (using the documented 30-class count) and `1.829227257294e-5` at the corrected 36-class count. The listed endpoint margin `+3.245305059602e-6` is smaller than either term by a factor of at least 4.7. The earlier erratum model at `F_s=0.011565, q_s=1` reproduces `-1.485634777149e-5`.

## 4. Consumer impact

1. Update the inherited embedded-support table to `N_p(6,10,12,14,16)=(4,60,80,1092,2728)` and replace the n=12/n=16 "5-cube new" numbers by `0` and `192`; keep n=12 seam `120/240` and n=16 seam `3096/8256`; keep n=18 <=4-cube `6476+8872=15348`.
2. Do not use cube-filling translation as a substitute for boundary translation in any inherited enumeration or dedup key. This error class inflates class and through-plaquette counts without changing any support geometry.
3. The complete parity-profile crossing at `beta_0` is not decided by the existing formulas. The named missing computation is the exact weighted sum (or a sufficiently tight upper bound below the repaired margin) of all n=11 F=12/F=16 sheet structures, including disconnected pairings; the crude universal `4 x^F` bound is too loose to certify feasibility.
4. The corrected counts change the endpoint profile only at order `2e-8`, so they do not repair the omitted F=16 sector; they do repair all inherited low-weight tables and the 0.539/0.5402/0.556 ledger entries that used the old counts.

## 5. Reproducibility and scope

The C++17 enumerator generates all link-connected 3-cube animals with <=4 cubes by link-neighbor expansion, canonicalizes cube sets by translation, computes mod-2 face boundaries, and performs the 5-cube face-candidate completion pass. It records both canonicalizations, all profile/link statistics, and all duplicate witnesses. The Python checker reads the local JSON tables and runs 32 independent assertions (all PASS): census consistency, witness re-derivation from cube geometry, endpoint arithmetic, counterexample arithmetic, and rational constant replication. Timing: 50.3 s wall on one CPU for the enumeration (levels 2 to 4: 156, 9180, 644240 states; 2,200 5-cube candidates tested).

**Limitations:** completeness against cube fillings with >=6 cubes for n<=16 remains open; the exact weighted n=11 F=16 contribution is not computed here; and none of these fixed-coupling polymer or formal-series computations is a 4D SU(2) Wilson mass-gap, continuum-limit, or Clay-problem theorem.

**Labels:** boundary-canonical <=5-cube census, duplicate-witness classification, n=18 <=4-cube count, min-boundary-12 correction, exact rational replication identities, and exact endpoint arithmetic: `PROVED`. Earlier `(90,2772)` support table, the min-boundary-14 statement, and the overstated endpoint crossing/killing claims: `ERRATUM`/`COUNTEREXAMPLE` to those proof claims. Complete parity-profile crossing at beta_0, >=6-cube filling completeness, exact n=11 F=16 weighted sum, and all actual 4D SU(2) Wilson mass-gap/continuum targets: `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
