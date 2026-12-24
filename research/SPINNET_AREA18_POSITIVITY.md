# earlier report - Exhaustive fundamental spin-network positivity through area 18, adjacent-seam cut-tensor repair, and C07 census reconciliation

**Scope:** exploitation reserve on Campaign C07/C08: finite spin-network sign positivity, exact enumeration, and consumer-ledger reconciliation. All code is pure Python 3 stdlib (`fractions.Fraction`) plus a small C++ enumerator; no external unlicensed material was used. Reproducible local files: `checks.py` → `checks.log` (**23 PASS / 0 FAIL**, deterministic); `dump_boundaries18.cpp`, `boundaries18.txt`; `evaluate_all.py` → `evaluate_all18.log`; `amp_dist.py` → `amp_dist.log`; `adjacent_nf18_mixed.py` → `mixed_adjacent.log`; `cube_pairs.py`.

**Labels:** `PROVED` = exact finite computation/algebra with complete proof or exact enumeration here; `ERRATUM`/`REPAIR` = audit finding on a prior report report; `OPEN` = unresolved actual-Wilson/global statement. No actual 4D SU(2) Wilson theorem is claimed: `(CF)_SN`, `(UCA*)`, `(CB0)/(CB1)`, `E`, `(H2)`, and the mass gap remain `OPEN`; Clay remains `OPEN`.

---

## 0. Result card

1. **Exhaustive finite theorem (`PROVED`, exact computation): all lattice-embeddable fundamental spin-network supports through area 18 in the cube-boundary class are strictly positive, with exact amplitude classification.** Independently generating canonical boundaries of all unit-cube animals of `<=4` cubes on `Z^4` (plus the prior earlier report 5-cube face-completion pass) and keeping all supports of `<=18` faces gives **20,135** canonical supports: **8,047 embedded** (all links degree 2; positive by the exact degree-2 theorem earlier report/128) and **12,088 seam** supports (at least one link degree 4 or 6). Exact `Fraction` Weingarten/Temperley-Lieb evaluation of every seam support (earlier report `eval_fund`) yields **0 negative amplitudes**, with only five exact values: `1/256, 1/2048, 1/4096, 1/16384, 1/65536` (minimum `1/65536`, maximum `1/256`). This is exhaustive for the listed finite class, not a proof for arbitrary area or arbitrary spins; global lattice-embeddable sign `I(A;beta)>=0` remains `OPEN`.
2. **Sharp block-partition amplitude law on the seam census (`PROVED` finite exact).** On all 12,088 seam supports, the fundamental amplitude depends only on the partition into degree-2 face blocks (connected components of faces linked by degree-2 links):

   | block partition | fundamental amplitude | count |
   |---|---|---:|
   | `(6,6)` | `2^{-8}=1/256` | 120 |
   | `(1,5,5,5)` | `2^{-11}=1/2048` | 24 |
   | `(6,6,6)` | `2^{-12}=1/4096` | 5,608 |
   | `(6,10)` | `2^{-12}=1/4096` | 3,072 |
   | `(6,12)` | `2^{-14}=1/16384` | 3,072 |
   | `(18)` | `2^{-16}=1/65536` | 192 |

   Sum `12,088`. Degree-6 seam links occur in 32 weight-18 supports, profile `{2:33,6:1}`, blocks `(6,6,6)`, all with exact amplitude `1/4096`; no negative non-cube-boundary effect appears in this class.
3. **Audit/repair of earlier report Lemma 1.1 (`ERRATUM`/`REPAIR`, exact finite).** earlier report Theorem 1.3 claims that cutting a cube along any two seam edges always gives 8 corner chains of size 3 with four seam chains separate, no chain joining the two seams. Exhaustive union-find over all **66** edge pairs of a cube shows this is false for exactly the **24 adjacent edge pairs** (edges sharing a vertex): their components have sizes `[1,2,3,3,3,3,3,3]` and a component contains corners from both seams; the 42 non-adjacent pairs have `[3]*8` with separate seam chains. The printed proof therefore does not cover adjacent seams and needs repair: either restrict the theorem's seam-edge pairs to non-adjacent pairs, or add a separate adjacent-pair gluing lemma. The theorem's statement survives the test: on the minimal adjacent-seam tree (3 cubes, 18 faces, blocks `(6,6,6)`, two seam links) exact evaluation gives `Amp(1,1,1)=1/4096` and, with the general-spin exact evaluator, `Amp(2,1,1)=Amp(1,2,1)=Amp(1,1,2)=1/20736`, `Amp(2,2,1)=1/104976`, all equal to `prod_i (a_i+1)^{-4}>0` (`PROVED` finite exact for this representative; general adjacent-seam all-spin product proof remains `OPEN`).
4. **C07 census conflict closed (`REPAIR`, exact enumeration).** The independent dump reproduces earlier report's anchored counts exactly: through fixed plaquette, embedded `N_p(6,10,12,14,16)=(4,60,80,1092,2728)` (classes `4,36,40,468,1023`) and seam classes `120` at `n=12` (profile `{2:22,4:1}`), `3096` at `n=16` (profiles `{2:30,4:1}x2880, {2:28,4:2}x192, {2:24,4:4}x24`). The earlier report `k<=4` count `3927` is exactly `831 embedded +3096 seam`; adding the **192** 5-cube embedded completions gives the final `4119=1023+3096` anchored `n=16` classes (and `4787` total through `n=16`). No remaining earlier report/earlier report discrepancy; both are inputs to the `(FC<=16)` completeness ledger, not actual-Wilson closures.

---

## 1. Certified exhaustive computation (`PROVED` finite exact)

### 1.1 Enumeration scope and reproductions

`dump_boundaries18.cpp` is a minimal output adaptation of earlier report `animal_check.cpp` (same cube-animal link-neighbour growth, canonical translation key, and 5-cube face-completion pass, with boundary filter raised from `<=16` to `<=18`). It emits every unique canonical cube-boundary support of `<=18` faces reachable from `<=4`-cube animals plus the face-completion pass. Profile counts from `boundaries18.txt`:

```
(6,{2:12}) 4; (10,{2:20}) 36; (12,{2:24}) 40; (12,{2:22,4:1}) 120;
(14,{2:28}) 468; (16,{2:32}) 1023; (16,{2:30,4:1}) 2880;
(16,{2:28,4:2}) 192; (16,{2:24,4:4}) 24;
(18,{2:36}) 6476; (18,{2:34,4:1}) 2688; (18,{2:32,4:2}) 5544;
(18,{2:30,4:3}) 608; (18,{2:33,6:1}) 32.
```

All profiles have even link degrees (closed mod-2 2-cycles). The 8,047 degree-2 supports are already strictly positive by earlier report/128's exact degree-2 theorem `I(A)=2^{L-E}` and are not recomputed. The 12,088 seam supports are evaluated exactly by `evaluate_all.py` (earlier report `eval_fund`, exact `Fraction`, pure stdlib); `amp_dist.py` produces the amplitude distribution and block-partition table. Representative supports from every partition class are recomputed in `checks.py`.

### 1.2 Independent cross-check and amplitude table

`amp_dist.log` reports `seam total 12088 distinct amps 5 neg 0 min 1/65536 max 1/256`. Exact values by block partition are in §0 item 2. Cross-checks: earlier report's `M1555`/`M610` values `1/2048`, `1/4096` appear in the matching `(1,5,5,5)` and `(6,10)` classes; the adjacent-seam nf18 fundamental and mixed evaluations in `mixed_adjacent.log` were obtained with earlier report's independent general-spin evaluator. This extends the earlier report random censuses (425 `2^4` supports, 3,779 3-chain boundaries weight `<=24`) and earlier report/131/136 spot checks to an exhaustive exact table through area 18 in the cube-boundary class. It does **not** settle arbitrary-area/all-spin sign positivity (`OPEN`).

---

## 2. earlier report adjacent-seam cut-tensor repair (`ERRATUM`/`REPAIR`)

earlier report Lemma 1.1 states that cutting a cube along two seam edges with no shared link always yields 8 chains of size 3 with four separate seam chains. `cube_pairs.py` enumerates all `C(12,2)=66` pairs of cube edges with the exact corner union-find of earlier report `cube_components.py`: 42 pairs (non-adjacent edges) give sizes `[3]*8` with separate seam chains; **24 pairs (adjacent edges, sharing a cube vertex) give sizes `[1,2,3,3,3,3,3,3]` with a component joining the two seams**. Hence the printed Lemma 1.1 proof is valid only for non-adjacent seam pairs; its statement as printed is false. Repair options: (i) strengthen Theorem 1.3's hypothesis to "every cube is incident to at most two seam links, and if two then they are non-adjacent", or (ii) add a direct adjacent-pair contraction lemma.

For (ii), the minimal adjacent-seam tree has 3 cubes, 18 faces, degree profile `{2:32,4:2}`, blocks `(6,6,6)`, and exact fundamental amplitude `1/4096`. With general-spin labels `a_i` on the three degree-2 blocks (twice-spins), exact evaluations in `mixed_adjacent.log` match `prod_i (a_i+1)^{-4}` for `(1,1,1), (2,1,1), (1,2,1), (1,1,2), (2,2,1)`, all positive (`PROVED` finite exact). This is evidence the product-form statement extends to adjacent seams, but the full all-spin adjacent-seam proof is `OPEN`; the proof repair is not assumed elsewhere.

---

## 3. C07/C08 consumer bridge

- **C08:** the sign-positivity frontier for all-fundamental lattice-embeddable supports now has an exhaustive certified base through area 18 (20,135 supports; 12,088 seam exact amplitudes; zero negatives; minimum `1/65536`), and the earlier report all-spin theorem's adjacent-seam proof gap is isolated with an explicit finite repair test. Global arbitrary-area/all-spin sign positivity, all-order `(CF)_SN`/`(UCA*)` for actual Wilson, terminal landing `(CB0)/(CB1)`, and actual Wilson `E` and mass gap remain `OPEN`.
- **C07/C24:** the census tables in §0 item 4 confirm earlier report's corrected counts and reconcile earlier report; no actual-Wilson implication is claimed from finite `(FC<=16)` data.

**Reproduce:** `python3 checks.py > checks.log` (`23 PASS / 0 FAIL`); `python3 evaluate_all.py boundaries18.txt > evaluate_all18.log`; `python3 amp_dist.py boundaries18.txt > amp_dist.log`. The C++ generator is built with `g++ -O2 -std=c++17 dump_boundaries18.cpp -o dump_boundaries18 && ./dump_boundaries18 4 > boundaries18.txt`. All code is pure stdlib; `boundaries18.txt` is generated internal data. No external unlicensed material was copied; external context is unused for proofs.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
