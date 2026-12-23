# report - E1 Exploit-Recent: Opening 11 (R12 non-KP polymer frontier)

**Role:** E1 Exploit-Recent · **Opening 11:** R12 non-KP polymer frontier
**Status:** complete audit/exploit report; pure-stdlib reproducible checks in this slot.

## 0. Verdict at a glance

1. **Exact 78-neighbour cube compatibility polynomial: independently re-derived and strengthened (`PROVED` finite combinatorics + exact rational algebra).** A unit 3-cube in `Z^4` has 78 link-sharing unit-cube neighbours (18 face-sharing with 4 shared links, 60 sharing 1 link). The induced compatibility graph has 1062 edges, degree distribution `{22:12, 24:48, 34:6, 42:12}`, clique number 11 among neighbours (12 with the central cube), independence number 8, and independence polynomial
   \[
   P(w)=1+78w+1941w^2+19624w^3+88479w^4+183258w^5+170107w^6+62136w^7+7332w^8 .
   \]
   New here: an **exact Sturm certificate** proves all 8 roots of `P` are real negative, isolates the nearest zero at `0.024190252493511...`, and an exact `Fraction` Bessel enclosure proves `w_cube(beta=2.2) > 0.04 >` nearest zero (`ratio 1.6604`). The Shearer/clique refinements are re-derived with 80-digit arithmetic: `w_KP=1/(78e)`, `w_S=77^77/78^78=1.006459 w_KP` (`beta=1.404348`), clique surrogate `beta=1.948815`, tree-uniqueness `beta=2.144940 < 2.2`; an exact rational certificate proves `w_S > w_KP`. Scope: these are local/method ceilings, not 4D SU(2) gap bounds.
2. **Corrected support search and adjudication of the n=11 dispute (`PROVED` up to area 12 exhaustive; area 14-16 deduplicated filling audit).** report's 17 rooted (26 total) "closed" 11-plaquette states are **not mod-2 closed**: all have profile `{2:16, 3:4}` (four odd degree-3 links). Our parity-guided exhaustive search (which expands closed partial supports, unlike the usual exposed-link BFS) finds **zero mod-2 closed supports at n=11**, and unique rooted classes `2/26/132` at `n=6/10/12` with `plaq01` counts `4/60/320` (embedded `4/60/80`, seam `0/0/240`). report's n=11 conclusion is right, although its search code also contains the unsound parent prune `n+1+ceil(exposed/4)>N`; report's repaired prune is right but its "closed" terminology is wrong. report's Lemma-2 conclusion `F>=12` nevertheless survives with a short parity proof.
3. **report data had translation duplicates; the v4 `N_p(12)=80, N_p(16)=2728` values were correct.** Deduplicating boundary supports by translation in the cube-animal filling enumeration gives embedded classes `40` at n=12 and `1023` at n=16 (not `45/1041`), with `N_p(12)=80` (not `90`) and `N_p(16)=2728` (not `2772`); seam rows (`120` at n=12, `3096` at n=16) match exactly. Thus the claimed report erratum against v4's `80,2728` was an artifact of normalising fillings rather than boundary supports.
4. **G2-rest at `beta_W=0.539` remains unproved; the `~0.5403` profile ceiling and `0.600203` first-strip endpoint local ceiling stand.** With corrected `N_p`, report's exact hybrid arithmetic improves slightly (margin `4.293614e-4` instead of `4.293544e-4`; `T0=11613` unchanged), but its `F>=18` tail still uses the false `3*5^{F-1}` multi-sheet count. The report counterexamples are re-verified in exact integers: doubled cube `12*4096=49152 > 3*5^5=9375`; tripled cube `15,045,919,506,432 > 3*5^17=2,288,818,359,375`. The hybrid 5-choice entropy profile is exactly proved unable to certify `(G2-rest)` at the first-strip endpoint `beta_0=600203/1000000` for any `F_s in (0,1)`, `q_s>1`. Corrected refined cube-KP ceilings move only from `1.3990385` to `1.3990835` (exp form) and `1.3931672` to `1.3932830` (sharp form), far below crossover `~2.2`. No push beyond 0.539 was achieved because the multi-sheet count/support-growth obstruction is genuine (`OPEN`).

---

## 1. Exact 78-neighbour compatibility polynomial and refinements

### 1.1 Enumeration (`PROVED`, exact integers)

A unit 3-cube is represented by `(axis, base)`: it spans the three coordinate directions different from `axis`. Direct enumeration in `Z^4` gives `12` lattice links per cube and `12` cubes per link; fixing `C=(3,(0,0,0,0))` yields:

- 78 distinct link-sharing cube neighbours: 60 share 1 link with `C`, 18 (the face-sharing cubes) share 4 links;
- 12 link-cliques through `C`, each of size 12 (11 neighbours + `C`), covering all 78 neighbours with multiplicity 1 on the 60 single-link cubes and 4 on the 18 face-sharing cubes;
- induced neighbour graph: 1062 edges, degree distribution `{22:12, 24:48, 34:6, 42:12}`, maximum clique 11, independence number 8;
- exact independence-polynomial coefficients
  `(1, 78, 1941, 19624, 88479, 183258, 170107, 62136, 7332)`,
  total independent subsets `532,956`.

These reproduce report independently (same integers; separate implementation).

### 1.2 Exact root certificate (`PROVED` rational algebra; was numerical before)

`P(w)` has integer coefficients. Applying the exact Sturm sequence to `Q(x)=P(-x)` (rational polynomial remainder sequence, squarefree check `gcd(Q,Q')=1`, total positive roots `sgn(0)-sgn(+inf)=8`) proves **all eight roots of `P` are real and negative**. Exact rational brackets isolate them in `(0,10)`; refined with homogenised integer evaluation (no floating-point decisions):

| root modulus | exact bracket (float display) |
|---|---:|
| nearest | `0.024190252493511...` |
| 2nd | `0.050278407361...` |
| 3rd | `0.116575467321...` |
| 4th | `0.236287481279...` |
| 5th | `0.495271478973...` |
| 6th | `0.761361339748...` |
| 7th | `2.539749778106...` |
| 8th | `4.250917545946...` |

Exact `Fraction` Bessel enclosures (`M=30` positive-term series + geometric tail) give at `beta_W=11/5`:
`w_cube(11/5) > 4 u_lo^6 = 0.040165819655... > nearest-zero upper bound 0.024190252494...`.
Thus the local hard-core polynomial has a zero below the physical activity (ratio `1.6604`); at `beta_W=2.2`, `Z_N(w_cube)=8.786124232388...`, `log Z_N=2.173173685...` (`NUMERICAL` value, rigorous bracket certified).

### 1.3 Shearer/clique thresholds (`PROVED` exact rational inequality + high-precision brackets)

Let `w_KP=1/(78e)`. The threshold chain is
`w_KP < w_S=77^77/78^78 < w_clique=(12/11)^12/121 < w_U=77^77/76^78`,
where `w_S` is the Shearer zero-free threshold, `w_clique` is the crude 12-clique-tree surrogate, and `w_U` is the `78`-regular-tree uniqueness threshold. Exact `Fraction` check: `(78/77)^77 < sum_{k<40} 1/k! < e` (and `< 2718281828459/10^12`), so `w_S > w_KP` is proved without floating point. Solving `w_cube(beta)=w_*` with 80-digit Decimal enclosure:

| threshold | activity | `beta_W` root | status |
|---|---:|---:|---|
| KP | `0.00471640309...` | `1.402595540094249...` | `PROVED` ceiling for the positive KP class |
| Shearer | `0.00474686443...` | `1.404348147437776...` | `PROVED` local zero-free threshold |
| clique-tree surrogate | `0.02347887915...` | `1.948815232292359...` | `NUMERICAL` local surrogate ceiling |
| tree uniqueness | `0.03600191816...` | `2.144940249228308...` | `NUMERICAL` surrogate ceiling |

At `beta_W=2.2`, `w_cube=0.040165819655...`, so `w_cube/w_KP=8.516`, `w_cube/w_S=8.462`, `w_cube/w_clique=1.711`, `w_cube/w_U=1.116`. **Assessment:** Shearer improves the KP cube ceiling by only `0.00175` (`1.40260 -> 1.40435`); clique/tree surrogates remain `<2.2`. No non-KP local refinement based on this graph reaches crossover 2.2. This confirms and sharpens report's local ceiling; it is not a no-go for arbitrary overlap-aware lattice hard-core methods.

---

## 2. Corrected support search through area 14-16 and n=11 adjudication

### 2.1 Adjudication of the n=11 "closed support" dispute (`PROVED`)

- **report's error:** its corrected BFS changes the closed condition to no exposed links (`all c>=2`), not mod-2 closed (`all c even`). At `n=11` it finds 17 translation classes rooted at plane `(0,1)` (26 in its cube/box superset), each with degree profile `{2:16, 3:4}`: 16 links of degree 2 and **4 links of odd degree 3**. Such a support is not a mod-2 2-cycle and cannot carry a single-sheet closed surface. Calling these "closed supports" and saying v4's table `n=11: 0` is an error is itself an error in terminology.
- **report's conclusion is correct:** no connected mod-2 closed support exists at `n=11` (or at odd `n=7,9`). However, its `support_search.py` line 65 retains the unsound parent prune `n+1+ceil(exposed/4)>N` (it would drop states completable by one plaquette covering 4 exposed links); this does not change the mod-2 conclusion at `n<=11` because none of the 26 pruned no-exposed states is mod-2 closed.
- **report's Lemma-2 conclusion (`F>=12` outside `E_{1/2}`) survives** with a simpler proof: every support link has degree `>=2`. If a sheet component has `F=sum_p k_p <= 11`, then its support `S` has `n<=F<=11` and every support link has degree `>=2`. Our corrected search shows the only such supports are `n=6` cube, `n=10` box (both all degree 2) and the `n=11` no-exposed states `{2:16,3:4}`. For `n=6,10` admissibility forces all `k_p` equal on the connected degree-2 support, so either all `k_p=1` (in `E_{1/2}`) or `F>=2n>=12`. For `n=11`, `F<=11` forces all `k_p=1`, but a degree-3 link has odd occurrence count 3 and is unpairable. Contradiction. Hence `F>=12`. (`PROVED` finite search + parity argument.)

### 2.2 Exhaustive mod-2 search up to n=12 (`PROVED` finite enumeration)

Unlike the standard exposed-link BFS, `src/support_search_mod2.py` uses parity-guided branching and also expands already-closed partial supports, so closed supports containing a proper closed sub-support (e.g. two cubes sharing a link at `n=12`) are not lost. Through a fixed root plaquette plane `(0,1)`:

| `n` | rooted mod-2 classes | `plaq01` through fixed `p0` | breakdown |
|---:|---:|---:|---|
| 6 | 2 | 4 | `{2:12}` embedded |
| 10 | 26 | 60 | `{2:20}` embedded |
| 12 | 132 | 320 | embedded 40 classes / 80 `plaq01`; seam 92 / 240 |

All-orientation unique boundary classes at `n=12` are `160` (`40` embedded + `120` one-seam `{2:22,4:1}`), in exact agreement with translation-deduplicated boundaries of cube animals of `<=4` cubes. This independently validates the `n=12` counts.

### 2.3 Translation-deduplicated animal filling audit through n=16 (`dedup PROVED`; completeness conditional)

Running all `<=4`-cube animals (`4, 156, 9180, 644240` states by `k=1..4`) plus one-cube 5-cube completions, and canonicalising the **boundary support** by translation (the earlier pipeline canonicalised cube fillings and compared literal boundaries):

| `n` | category | unique classes | `plaq01` (through fixed p0) | `links_axis0` (through fixed l0) | report reported classes / plaq01 |
|---:|---|---:|---:|---:|---|
| 6 | embedded | 4 | 4 | 12 | 4 / 4 |
| 10 | embedded | 36 | 60 | 180 | 36 / 60 |
| 12 | embedded | **40** | **80** | **240** | 45 / 90 |
| 12 | seam isolated | 120 | 240 | 690 | 120 / 240 |
| 14 | embedded | 468 | 1092 | 3276 | 468 / 1092 |
| 16 | embedded | **1023** | **2728** | **8184** | 1041 / 2772 |
| 16 | seam (total) | 3096 | 8256 | 23928 | 3096 / 8256 |

`n=16` seam degree profiles: `2880` of `{2:30,4:1}`, `192` of `{2:28,4:2}`, `24` of `{2:24,4:4}`. New 5-cube boundaries after dedup: only `n=16` (`192` seam classes); none at `n=12,14`. **Conclusion:** the corrected through-plaquette counts are `N_p(6,10,12,14,16)=(4,60,80,1092,2728)`, restoring the original v4 printed values `80,2728`; the report claim that report "supersedes" them with `90,2772` was caused by duplicate translation-normalised embedded boundaries. Completeness of the `<=16` enumeration against fillings with `>=6` cubes remains `OPEN` (the named input `(FC<=16)` still needs a proof; our exhaustive parity search covers `n<=12` unconditionally).

---

## 3. G2-rest at 0.539, repaired counts, multi-sheet gap, and local ceiling

### 3.1 Exact hybrid arithmetic with corrected counts (`PROVED` arithmetic conditional on `(FC<=16)` + v4 tree identities)

Re-running report's exact `Fraction` certificate formulas with `(NP12,NP16)=(80,2728)` instead of `(90,2772)` (same `kappa, mu`, exact Bessel enclosures):

| `beta_W` | `F_s` | `q_s` | total (corrected) | margin | exact `T0` | gap lower |
|---:|---:|---:|---:|---:|---:|---:|
| 0.45 | 3/125 | 101/100 | `1.08951736e-3` | `2.291048e-2` | 924 | `7.331156e-4` |
| 0.50 | 1/50 | 101/100 | `5.73501503e-3` | `1.426498e-2` | 919 | `7.371043e-4` |
| 0.533 | 2/125 | 101/100 | `1.49847323e-2` | `1.015268e-3` | 912 | `7.427619e-4` |
| 0.534 | 61/4000 | 101/100 | `1.47762502e-2` | `4.737498e-4` | 911 | `7.435772e-4` |
| **0.539** | 61/4000 | 1001/1000 | `1.48206386e-2` | **`4.293614e-4`** | **11613** | `5.833108e-5` |

All exact `Fraction` inequalities and wrapping tests pass; corrected `S_mid` is lower by `6.98e-9` at 0.539. However this remains `PROOF SKETCH WITH GAPS` overall: the `R_tail` term `(12/5)(5x)^18/(1-5x)` uses the false `3*5^{F-1}` count for multi-sheet components.

### 3.2 Multi-sheet count defect (`COUNTEREXAMPLE`, re-verified exact)

The `3*5^{F-1}` map count only counts lattice face-image maps; distinct components sharing the same images (different admissible pairings/monodromies at seam links) are not counted. Exact arithmetic re-check:

- doubled unit cube (`k_p=2`, all 6 faces; `F=12` sheets, `F_K=6` faces): `12*2^{12}=49,152 > 3*5^5=9,375` (ratio `5.2429`);
- tripled cube construction (`F=18`): `12*(6*3*2^5)*6^12 = 15,045,919,506,432 > 3*5^17 = 2,288,818,359,375` (ratio `6.5737`).

Hence report's `F>=18` tail is not a valid upper bound for all components; report 0.539 is not `PROVED-CONDITIONAL` as written. Repaired weighted-count idea (`OPEN`): sum over pairings/monodromies per support gives
\[
\sum_{\pi,\mu\text{ on fixed support }S} w(K)q_{\rm eff}^{\,n}\Psi^{|L|}
\le 4\prod_{p\in S}\alpha_{k_p},\qquad
\alpha_k=16^{k-1}\rho(k)q_{\rm eff}\Psi^2,\quad
\rho(k)=t_{k/2}\frac{\binom{2k}{k}}{4^k},
\]
using `Cat_M <= 4^{M-1}` and `|L|<=2n`; here `alpha_1=x=0.1403` (correct) while `max_{k>=2} alpha_k^{1/k}` is around `0.35` at `k=4,5` at `beta=0.539`, and the 5-choice support count `3*5^{n-1}` cannot sum this (indeed `5*0.35>1`). A valid repair therefore needs a sharper support-growth bound (observed `~2.43`, proof `OPEN`) or explicit low-weight enumerations far beyond F=16.

### 3.3 Exact local ceiling of the hybrid 5-choice profile at `beta_0=600203/1000000` (`PROVED` arithmetic)

With `beta_0=600203/1000000`, exact Bessel enclosure gives `u_0 in [0.147847987291..., same] > 147/1000`. For any `F_s in (0,1)`, `q_s>1`, `x=u q_s/[(1-F_s)^2(1-(2/3)F_s)^2]`; `R_tail >= (12/5)(5x)^{18}/(1-5x)` when `5x<1`. Let `g(F)=(1-F)(1-(2/3)F)`, decreasing on `(0,1)`:

- `F_s <= 7/200`: `x >= 147/1000`, `R_tail >= 0.035493 > 7/200 = 0.035`;
- `7/200 <= F_s <= 1/10`: `x >= u_0/g(7/200)^2 = 0.166444...`, `R_tail >= 0.524512 > 1/10`;
- `F_s >= 1/10`: `x >= u_0/g(1/10)^2 = 0.209535... > 1/5`, so `5x>1` and the tail bound diverges / cannot close the profile.

All three branches are exact `Fraction` comparisons. Thus no `F_s in (0,1)`, `q_s>1` lets this hybrid profile certify `(G2-rest)` at 0.600203; with corrected counts the profile maximum stays near `0.5403` (`NUMERICAL`; report scan). **Verdict:** local method ceiling below the first-strip endpoint; pushing beyond 0.539 requires the repaired multi-sheet/support-growth bound, not constant tuning.

### 3.4 Corrected refined cube-KP ceilings (`NUMERICAL` roots of conditional necessary conditions)

Using translation-deduplicated embedded through-link upper weights (`B<=4`): `O_low' = 720 u^10 + 960 u^12 + 13104 u^14 + 32736 u^16` (was `720,1080,13104,33216`):

- `78 e w_cube exp(O_low)=1` root: `1.3990385 -> 1.3990835`;
- sharper `e(78 w_cube + O_low)=1` root: `1.3931672 -> 1.3932830`.

Both remain `<< 2.2`; refinement direction is upward because corrected `O_low` is smaller. Conditional on finite counts through n=16 and the minimal-cube KP argument.

---

## 4. External context (from the verified report survey; no external input closes this frontier)

The global survey (`the working archive`, snapshot 2026-12-23) finds **no external 4D weak-coupling LSI/H2/SDPI estimate or mass-gap proof** usable here. Closest items are comparators only: strong-coupling Wilson area-law/exponential-clustering Lean templates (`bharathsrivats/fisher-lorentz-formalization`, Apache-2.0; `SU(N)`, `d>=2`, `4n|beta_W|<1`), not weak coupling; Francescato 3D SU(2) (`Hexagon 2612.00919v3, 2612.03348v2`, CC-BY-4.0) and rStation purity/LSI claims (`beta_W<9/56`, `1/69`, etc., unrefereed, cite only) are fixed-spacing strong-coupling or lower-dimensional; Goldstein-Guevara 3D abelian Higgs (`marikgoldstein/qed3-mass-gap`, Apache-2.0) is 3D; random-cluster/Potts gauge and Higman literature contain no usable 4D YM mass-gap input; Shoal issues #8/#11 confirm existence-only scope (no uniqueness/mass gap). No external constant or lemma changes our audit conclusions.

---

## 5. Claim ledger

| Claim | Label | Evidence |
|---|---|---|
| 78 neighbours, 1062 edges, degree dist, clique/independence numbers, independence polynomial `(1,78,1941,19624,88479,183258,170107,62136,7332)` | `PROVED` finite integer enumeration | `src/cube_local.py` |
| All 8 roots of `P` real negative; nearest zero bracket; `w_cube(2.2)>` zero | `PROVED` exact Sturm + exact Fraction Bessel | `src/cube_local.py`, `tables/cube_local.json` |
| `w_S > w_KP`; Shearer/KP/clique/tree-uniqueness roots | `PROVED` rational inequality; `NUMERICAL` high-precision roots | `src/cube_local.py` |
| No mod-2 closed supports at n=11 (and n=7,9); n=11 no-exposed states all `{2:16,3:4}` | `PROVED` exhaustive corrected/parity search | `src/support_search.py`, `src/support_search_mod2.py` |
| report "26 closed n=11 supports" | `COUNTEREXAMPLE` to terminology (not mod-2 closed) | degree profiles in `logs/support_search_N11.json` |
| report Lemma 2 conclusion `F>=12` | `PROVED` (parity proof + search) | §2.1 |
| Exhaustive mod-2 n=12: 132 rooted classes, `plaq01=320` (emb 80 + seam 240) | `PROVED` exhaustive parity search + animal agreement | `logs/mod2_search_N12.json`, `tables/animal_unique.json` |
| Corrected unique n<=16 counts; `N_p(12)=80, N_p(16)=2728`; report `90,2772` duplicates | `PROVED` translation-dedup fixed-count audit; completeness of `<=16` vs `>=6` cube fillings `OPEN` | `tables/animal_unique.json` |
| report 0.539 hybrid arithmetic with corrected counts | `PROVED` arithmetic conditional on `(FC<=16)` + v4 tree identities; overall G2-rest certificate `PROOF SKETCH WITH GAPS` on multi-sheet count | `tables/g2rest_audit.json` |
| Multi-sheet `3*5^{F-1}` count counterexamples | `COUNTEREXAMPLE` exact integers | §3.2 |
| Hybrid 5-choice profile cannot close at `beta_0=0.600203` | `PROVED` exact Fractions | `src/g2rest_audit.py` |
| Corrected refined cube-KP ceilings `1.3990835 / 1.3932830` | `NUMERICAL` roots, conditional on finite counts + KP argument | §3.4 |
| Push of valid `(G2-rest)` above 0.539 toward 0.600203 | `OPEN`; blocked by multi-sheet weighted entropy/support-growth bound (need growth `~<=3`, observed `~2.43`) | §3.2-3.3 |

## 6. Files and reproduction

All writes are confined to this slot; pure Python 3 stdlib (run with `/usr/bin/python3` if the default `python3` shim is unavailable):

- `src/cube_local.py` (~6 s) -> `logs/cube_local.log`, `tables/cube_local.json`
- `src/support_search.py 11|12` (~17 s / 39 s) -> `logs/support_search_N*.json`
- `src/support_search_mod2.py 12` (~62 s) -> `logs/mod2_search_N12.json`
- `src/animal_audit.py 4` (~460 s) -> `logs/animal_audit.log`, `tables/animal_unique.json`
- `src/g2rest_audit.py` (~2 s) -> `logs/g2rest_audit.log`, `tables/g2rest_audit.json`

**Credits (external, per report survey):** Shoal <https://shoal.club/shoal/yang-mills-mass-gap> issues #8 (V-2), #11 (V-5); an external public claim October package `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0); Alpoge-Sussman <https://github.com/ethanwsussman/Yang--Mills-LLM-experiment> (cite only, no licence, no files copied); KITP Yang-Mills Working Group statements 3-4; bharathsrivats/fisher-lorentz-formalization (Apache-2.0); Goldstein-Guevara `marikgoldstein/qed3-mass-gap` (Apache-2.0), Hexagon 2611.00321v2/2611.00369v2 (CC-BY-4.0); Francescato Hexagon 2612.00919v3/2612.03348v2 (CC-BY-4.0); rStation papers (AI-generated, unrefereed, no explicit licence, cite only); Grover arXiv:2611.07400; Piazza-Shen arXiv:2610.35286; Shen arXiv:2611.39042; Nissim arXiv:2510.22788; Misumi arXiv:2612.00849; Yi Yu Zenodo 25530047 (cite only); arhancanli/yang-mills-mass-gap (cite only, no licence); Priors in this campaign: report, report, report, report, report, report.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
