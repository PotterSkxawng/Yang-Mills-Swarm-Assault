# earlier report REPORT - Exact F=12/14/16/18 multi-sheet cap census, profile-gap counterexample, and finite testbeds

## Integrator card

- **Exact claims / labels:** `PROVED` (exact finite enumeration + `Fraction` arithmetic) for (A) the complete `F=12,14,16,18` one-doubled-plaquette cap census on the deduplicated support census: `36` (`F=12`), `0` (`F=14`), `888` (`F=16`), `4056` (`F=18`, `3864` cache + `192` k5); `F<=16` weights all `(260/27,12)`, 32 states; `F=18` aggregate connected coefficient `11491264/27` in six weight groups reproducing earlier report; (B) exact profile-gap theorem: the `24` anomalous embedded `F=18` caps have the same base/support/cap-link degree profiles and the same 32 states / 16 link-pairing count as the `768` normal embedded caps, yet connected weight `3` vs `260/27` (ratio `260/81`) and total weight `3` vs `12` (ratio `4`); (C) new exhaustive `k_p in {1,2}` doubled-plaquette sectors through `F=18` over the `n=10,12,14,16` support census: `F=14` has zero; `F=16` has `888` single-cap + `96` new self-supporting two-cap configurations (`984` total); `F=18` has `4056` single-cap + `444` individual-cap pairs + `96` self-supporting pairs + `160` self-supporting triples (`4756` total); every new profile group has uniform exact weight, exact aggregate `F=18` connected coefficient `1182320096/2187`, and new low-weight terms (table below); (D) cube-support entropy/amplitude testbed at `F=14,16,18`: `F=14,16` empty (`F=6k`), `F=18` `N_3=1671768834048 < 3*5^17=2288818359375` (exact ratio `557256278016/762939453125 = 0.7304069487`), weighted cube bound at `beta=0.539` `<=5.0798e-15`; `3*5^{F-1}` first fails at `k=4,F=24` (ratio `5.717e5`); (E) `COUNTEREXAMPLE` to any link-degree-profile-only weight formula at `F=18` and toy-to-Wilson scope flags (finite-group `Z_2` testbed shows parity collapse hides doubled-cap anomalies).
- **Scope:** fixed-coupling finite 4D lattice strong-coupling sheet/polymer combinatorics only; all counts/weights are finite exact finite-support statements conditional on the earlier report/earlier report deduplicated support census from cube fillings of <=5 cubes (the `(FC<=16)` >=6-cube caveat and all-order weighted seam/mixed-k tails remain `OPEN`). **No actual 4D SU(2) Wilson mass-gap, crossover, continuum, or Clay theorem is claimed.**
- **Key constants:** `F=18` single-cap total `11491264/27`; anomalous vs normal `3` vs `260/27` (conn), `3` vs `12` (tot); two-cap individual pairs `444` (7 isometry orbits; `336` at `7580/243, 124/3, 2560` states; `108` at `16900/729, 36, 1024` states; aggregate `7362320/81`); deficient 2-cap `F=16` `96` at `2788/243,12,512` (agg `557600/81`); deficient 2-cap `F=18` `96` at `2788/243,12,512` (agg `646816/81`); 3-cap `F=18` `32` at `64690/2187,98/3,32768` (agg `12938000/2187`) and `128` at `8620/729,12,4096` (agg `275840/27`); `F=18` k-in-{1,2} total aggregate `1182320096/2187`.
- **Files:** `CLAIM.md`, `REPORT.md`, `sheet.py`, `canon.py`, `probe.py`, `probe3.py`, `general_counts.py`, `check_f14_16.py`, `single_cap_eval.py`, `extra_eval.py`, `two_cap_orbits_eval.py`, `cube_f18.py`, `toy_z2.py`, plus logs/JSON in this directory.
- **One-line public summary:** Exact finite enumeration of F=12/14/16/18 multi-sheet caps and new two/three-doubled sectors, with a sharp same-link-profile weight-gap counterexample and cube/finite-group scope testbeds; no actual-Wilson claim.
- **Opening exploited:** earlier report/116/118/119/472 (deduplicated `N_p=(4,60,80,1092,2728)`, complete `F=14/16` caps, `F=18` one-doubled caps and 24 anomalous embedded caps; `F=18` other multi-sheet sectors listed `OPEN`).
- **Ledger item moved:** **C09-L3** (exact multi-sheet entropy/amplitude enumeration, link-matching, F=14/16/18 caps and anomalies) from OPEN toward closed for the displayed finite census; secondary **C09-L7** (profile-only vs full-support gap) with exact ratio `260/81`; **C09-L1** low-weight input updated by new exact cap-shell terms.

---

## 1. Definitions and exact evaluator

A plaquette is `((x0,x1,x2,x3),(u,v))`, `u<v`; `p_links` gives its four lattice links. A configuration assigns `k_p>=1` to each support plaquette; at a link with incident colours `k_1,...,k_r` (total `2m`) the admissible pairings are perfect matchings of the `2m` coloured corners with no same-plaquette pair. For a pairing `pi` and monodromy `mu_p` (identity for `k=1`; identity or transposition for `k=2`), the exact weight is
`w(K)=prod_p (k_p+1)/(k_p! 2^{cyc(mu_p)}) * prod_l 2^{m_l}/(m_l+1)! * 2^{chi(K)}`,
summed over pairings/monodromies; connected weight keeps `ncomp=1` (reimplementation in `sheet.py`; independent of earlier working reports code, reproduces earlier report constants). Aggregate through a fixed lattice link uses `k0(S)=#{direction-0 links in S}` and `sum K = sum_S k0(S) conn_w(S)`.

## 2. Single-doubled-plaquette census F=12/14/16/18 (`PROVED` exact finite)

`check_f14_16.py`/`single_cap_eval.py`:

| F | base n | caps | conn_w | tot_w | states | aggregate conn |
|---:|---:|---:|---:|---:|---:|---:|
| 12 | 10 | 36 | 260/27 | 12 | 32 | 5200/3 |
| 14 | 12 | 0 | - | - | - | 0 |
| 16 | 14 | 888 | 260/27 | 12 | 32 | 538720/9 |
| 18 | 16 | 4056 | six groups | - | 32..288 | 11491264/27 |

The 4056 `F=18` one-cap configurations split exactly into the six earlier report weight subgroups: `984` embedded (`768+192` k5 normal at `260/27,12,32`; `24` anomalous at `3,3,32`) and `3072` seam (`2496` at `1040/81,48,96`; `384` at `592/27,152/3,192`; `192` at `6320/243,464/9,288`); aggregate connected coefficient `11491264/27` matches earlier report.

### 2.1 Anomaly and profile-only gap (`PROVED` / `COUNTEREXAMPLE`)

Both embedded subgroups have identical base-link profile `((2,32),)`, support link-degree profile `((2,28),(3,4))`, cap-link profile `(3,3,3,3)`, `32` states, and exactly `16` admissible link-pairing products x `2` cap monodromies (four special links each with 2 matchings). The only difference is surface topology:
- normal 768: `{(1,2):20,(1,0):10,(2,4):2}` -> `conn_w=260/27`, `tot_w=12`;
- anomalous 24: `{(1,0):20,(1,-2):10,(1,2):2}` -> `conn_w=3`, `tot_w=3` (all 32 states connected).
Thus any weight formula reading only link-degree profiles fails by exact ratio **`260/81`** connected (`≥3.2099x`) and exact factor **`4`** total. The 24 anomalous embedded caps are explicit finite witnesses (`anomaly_class.py`/`single_cap_18.json`); no other `F<=18` single-cap profile split occurs.

## 3. New doubled-plaquette sectors through F=18 (`PROVED` exact finite)

A `k_p in {1,2}` configuration has odd support `S0={p:k_p=1}` a mod-2 cycle and doubled set `D={p:k_p=2}` disjoint from `S0`; admissible matching at each link requires every link incident to `D` either to meet `S0` in `>=2` plaquettes or to be shared by `>=2` members of `D`. Exhaustive search (`general_counts.py`, `probe_general.py`) finds the following complete sectors over base `n=10,12,14,16` (cache plus 192 k5 `n=16`), `|D|<=3` for `n=12` and `|D|<=2` for `n=14` (the only sizes contributing `F<=18` there):

| F | base n | |D| | configs | profile (`(2,a),(3,b),...`) | conn_w | tot_w | states | agg conn |
|---:|---:|---:|---:|---|---:|---:|---:|---:|
| 12 | 10 | 1 | 36 | `(2,16),(3,4)` | 260/27 | 12 | 32 | 5200/3 |
| 14 | 12 | 1 | 0 | - | - | - | - | 0 |
| 16 | 12 | 2 | **96** | `(2,19),(3,6)` | 2788/243 | 12 | 512 | 557600/81 |
| 16 | 14 | 1 | 888 | `(2,24),(3,4)` | 260/27 | 12 | 32 | 538720/9 |
| 18 | 12 | 3 | **32** | `(2,15),(3,10)` | 64690/2187 | 98/3 | 32768 | 12938000/2187 |
| 18 | 12 | 3 | **128** | `(2,21),(3,6)` | 8620/729 | 12 | 4096 | 275840/27 |
| 18 | 14 | 2 | **444** | `(2,21),(3,6),(4,1)` / `(2,20),(3,8)` | 7580/243 / 16900/729 | 124/3 / 36 | 2560 / 1024 | 7362320/81 |
| 18 | 14 | 2 | **96** | `(2,23),(3,6)` | 2788/243 | 12 | 512 | 646816/81 |
| 18 | 16 | 1 | 4056 | six groups | - | - | - | 11491264/27 |

Key exact facts:
- **F=14 is empty** in the `k in {1,2}` doubled-plaquette sector over the `n=10,12,14,16` census (`n=12` has zero admissible caps; `n=10` carries only one cap so cannot host a self-supporting pair).
- **F=16 total multi-sheet k-in-{1,2}**: `888+96=984` configurations; aggregate connected coefficient `538720/9+557600/81 = 5406080/81`.
- **F=18 total multi-sheet k-in-{1,2}**: `4056+444+96+160=4756` configurations; aggregate connected coefficient
  `11491264/27 + 7362320/81 + 646816/81 + 12938000/2187 + 275840/27 = 1182320096/2187`.
- The 444 individual-cap pairs split into 7 lattice-isometry orbits (sizes `12,24,48,96,192,...`, sum 444) but only two exact weight groups, so no same-profile weight split in the new sectors: every profile group evaluated has uniform weight across all members (`extra_eval.json`); the unique same-profile split through F=18 remains the 24 anomalous `F=18` single caps of §2.1.
- **New low-weight shell terms** (same `q_eff^n Psi^L` convention as earlier report; `a1` for `k=2` plaquette, `u` for `k=1`):
  - `R_caps16^(2) = (557600/81) a1^2 u^12 q_eff^14 Psi^25` (96 pairs, `n=14`, `L=25`);
  - `R_caps18^(2a) = (7362320/81) a1^2 u^14 q_eff^16 Psi^28` (444 pairs, `n=16`, `L=28`);
  - `R_caps18^(2b) = (646816/81) a1^2 u^14 q_eff^16 Psi^29` (96 pairs, `n=16`, `L=29`);
  - `R_caps18^(3a) = (12938000/2187) a1^3 u^12 q_eff^15 Psi^25` (32 triples, `n=15`, `L=25`);
  - `R_caps18^(3b) = (275840/27) a1^3 u^12 q_eff^15 Psi^27` (128 triples, `n=15`, `L=27`).
  All are far below existing `3.2e-6` profile margins; they are nevertheless required for an exact `F<=18` low-weight census.

## 4. Entropy/amplitude testbed and toy-to-Wilson flags

- **Cube support at F=14/16/18:** on a single unit-cube support every link has degree 2 and the face-adjacency octahedron is connected, forcing all six `k_p` equal; hence `F=6k` and `F=14,16` have zero cube-support multi-sheet components. At `F=18`, `k=3`: `N_3=12*(3!)^12*(2!)^6=1,671,768,834,048`, strictly below `3*5^{17}=2,288,818,359,375` (exact ratio `557256278016/762939453125 = 0.7304069487`); the `3*5^{F-1}` unweighted bound first fails at `F=24` (`k=4`, inherited ratio `5.717e5`). At `beta=0.539` the weighted cube family bound (`k=3`, exact `Fraction`) is `<=5.0798e-15`, confirming the weighted/unweighted split at `F=18` (`cube_f18.py`).
- **Finite-group / low-D check (`toy_z2.py`):** exact enumeration of `Z_2` gauge theory on a `2x2` periodic torus (`8` links, `4` plaquettes, `256` configurations; flux histogram `{0:32,2:192,4:32}`; mod-2 closed plaquette subsets `{0:1,4:1}`, total `2`: only empty and full torus). `Z_2` weights depend only on the odd support: a doubled plaquette (`k_q=2`) is invisible and the anomalous `F=18` cap has the same `Z_2` image as deleting `q`. Therefore parity-only, `Z_2`, or mod-2 count toy models cannot detect or bound the SU(2) doubled-cap anomaly; any transfer of such toy results to actual 4D SU(2) Wilson is invalid.
- **Overclaim flags:** (i) `3*5^{F-1}` is false for multi-sheet counts at and above `F=24`; (ii) link-degree-profile-only weight formulas fail already at `F=18` (`260/81`); (iii) unweighted entropy divergence does not imply weighted divergence (weighted cube family `<=5.1e-15` at `F=18`); (iv) the finite-support census is conditional on the cube-filling support enumeration (`(FC<=16)` >=6-cube completeness and `n=10` `|D|=4`, cube-base `|D|>=4` are not covered here); (v) none of these fixed-coupling finite-sheet statements is an actual 4D SU(2) Wilson mass-gap, crossover, continuum, or Clay proof.

## 5. Reproduction and labels

All scripts are pure Python 3 stdlib with exact integers/`Fraction`; logs and JSON are in this directory. Run order: `check_f14_16.py`; `single_cap_eval.py`; `two_cap_orbits_eval.py`; `extra_eval.py`; `general_counts.py`; `cube_f18.py`; `toy_z2.py`. In `extra_eval.py`, `n=14,k=1` rows duplicate the single-cap control and were excluded from the new-sector totals above.

**Final labels:** `PROVED` for exact finite counts, weights, profile-gap arithmetic, new doubled sectors, cube `F=14/16/18` emptiness/count, and `Z_2` finite-box enumeration; `COUNTEREXAMPLE` for profile-only weight formulas and unweighted `3*5^{F-1}` at `F=24`; `OPEN` for all-order weighted seam/mixed-k tails, `(FC<=16)` >=6-cube completeness, `n<=10`/cube higher-`|D|` sectors, crossover, and actual 4D SU(2) Wilson mass gap/continuum.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
