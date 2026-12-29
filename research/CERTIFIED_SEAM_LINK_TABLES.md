# Certified Seam-Link Matching Tables and Exact Single-Sheet Seam-Shell Weights through n=16 (C09-L1)

## Integrator card

- **Exact claims / labels:**
  1. **`PROVED` (exact integer/rational arithmetic, exhaustive finite table).** For link degrees r=2,3,4,6, every nondecreasing sheet profile `(k_1,...,k_r)` with total sheets `2m <= 14` (167 profiles: 28/45/55/39 by degree) has been evaluated for `nadm(k_1,...,k_r)` and `L(k_1,...,k_r) = 2^m/(m+1)! * nadm` by three independent algorithms (inclusion-exclusion, recursive pair-matching DP, explicit brute-force matching on all 57 profiles with `2m <= 10`), with exact agreement in every case; the degree-3 closed form agrees on all 45 degree-3 profiles. All inherited values checked reproduce exactly (`L(2,2,2)=8/3`, `L(4,4,4)=768/35`, `L(1^4)=2`, `L(2^4)=8`, `L(3^4)=1488/35`, `L(1^6)=5`, `L(2^6)=4832/63`, etc.). Exact maxima of `L` and of the normalized ratio squared `R^2 = L(kvec)^2 / prod_i L(k_i,k_i)` are tabulated for every (r,2m).
  2. **`PROVED` finite certificates / `NUMERICAL` trend beyond.** For the equal profiles `(2t)^r`, exact rational values up to t=8 certify `R_r(t+1)^2 > 4 R_r(t)^2` for all t=1..7 at both r=4 (minimum exact ratio 28.63) and r=6 (minimum exact ratio 656.65), i.e. `R_r(t+1) > 2 R_r(t)`; inherited r=4/6 table values are reproduced to the printed digits. The all-t divergence at r=3 is inherited proved; no all-t proof is claimed here for r=4/6.
  3. **`PROVED` (exact exhaustive single-sheet seam-shell enumeration through n=16).** Over all 3,927 cached boundary classes at n=6,10,12,14,16 plus the 192 k=5 embedded n=16 classes, the exact `k0`-weighted connected single-sheet (`k_p=1`) weights through a fixed link are: n=6: 48; n=10: 720; n=12: 960 embedded + 3680 seam; n=14: 13104; n=16: 32664 embedded (cached 26520 + k5 6144) + 119040 [profile `{2:30,4:1}`, L=31] + 17920 [`{2:28,4:2}`, L=30] + 62720/9 [`{2:24,4:4}`, L=28]. The n=12 and n=16 seam coefficients match the inherited low-weight seam terms 3680, 119040, 17920, 62720/9 exactly.
  4. **`PROVED` certified tightening / no erratum in inequality.** The inherited embedded `S_emb` coefficient at n=16 is `12*N_p(16)=12*2728=32736`; the exact `2^chi`-weighted embedded connected weight is **32664**, lower by exactly **72** because exactly 3 embedded n=16 classes have `chi=0` (`k0=8` each, weight `2^0=1` instead of the uniform `2^2=4`). The inherited value is a valid conservative upper bound; replacing 32736 by 32664 reduces the total n=16 single-sheet weight from `1589984/9` to `1589336/9` (excess 72). At the fixed-coupling profile below, `72 x^16 <= 2.6043e-12`, negligible against the `8.28e-6` margin.
  5. **`PROVED` exact Bessel enclosures.** Outward rational Bessel enclosures at `beta=539/1000` and `55615/100000` reproduce `u(0.539)=0.133147900848764`, `u(0.55615)=0.137279577500801`, `rho(2)/u^2 <= 0.75476 < 0.755` at both couplings, and the profile value `x=0.144509753818636` at `F_s=3/200, q_s=1001/1000`.
- **Scope:** fixed-coupling 4D SU(2) strong-coupling sheet/polymer combinatorics only, finite single-sheet (`k_p=1`) supports through n=16 and exact link-matching tables through total sheets 14. No all-order weighted seam/mixed-`k` tail theorem, no crossover bound, and no actual 4D SU(2) Wilson mass-gap/continuum/Clay claim is made; those remain `OPEN`.
- **Constants:** profile counts 28/45/55/39=167 (zeros 21/22/14/3); `nadm`/`L` exact in `seam_link_table.json`; n=16 exact embedded 32664 vs inherited 32736 (excess 72 = 3*8*(4-1)); exact n=16 total 1589336/9 vs inherited 1589984/9; seam coefficients 3680, 119040, 17920, 62720/9; `u(0.55615)`, `x`, `72 x^16 <= 2.604276e-12`.
- **Files:** `CLAIM.md`, `checks.py`, `checks.log`, `checks.json`, `seam_link_table.json`, `REPORT.md`.
- **One-line public summary:** Exhaustive exact seam-link matching tables for degrees 3/4/6 and exact single-sheet seam-shell weights through n=16 reconcile all inherited low-weight seam coefficients and tighten the n=16 embedded shell term by exactly 72.
- **Opening exploited:** earlier report (same computation lane) left only prototypes and no REPORT; earlier report left uncertified tables and no REPORT; earlier report supplied the degree-3 normalized-factorization obstruction and partial link values; earlier report supplied the infinite-rank seam flattening obstruction; earlier report repaired only the closed all-degree-2 support count through n=6; earlier report supplied the boundary-class cache and deduplicated counts; earlier report supplied the 192 k5 embedded classes; earlier report/earlier report supplied the `S_emb` and `R_low` shell coefficients; earlier report refuted the unrestricted `6*5^{n-1}` count.
- **Ledger item moved:** C09-L1 (weighted multi-sheet tail beyond profile heuristics; seam/degree-3/4/6 links) moves from no certified seam link table / no exact weighted seam-shell table to: (i) certified exhaustive link table (degrees 2/3/4/6, `2m<=14`, 3-way verified), (ii) exact seam-shell weights through n=16 with exact reconciliation of all inherited seam coefficients, (iii) exact tightening `32736 -> 32664` (excess 72). The all-order weighted seam/mixed-`k` tail and actual-Wilson targets remain `OPEN`.

---

## 1. Definitions and method

At a link incident to r plaquettes with sheet numbers `k_1,...,k_r` (`2m=sum k_i`), `nadm(k_1,...,k_r)` is the number of perfect matchings of `2m` labelled corners with no same-colour pair, and the exact SU(2) Wilson link weight is `L(kvec) = 2^m/(m+1)! * nadm(kvec)` (earlier report Theorem 2, earlier report Theorem 1). The exact formulas used:

```
nadm(k_1,...,k_r) = sum_{j_i=0}^{floor(k_i/2)} (-1)^J prod_i k_i! / ((k_i-2j_i)! 2^{j_i} j_i!) * (2m-2J-1)!!,  J=sum j_i
L(a,b,c) = 2^m/(m+1)! * a!b!c!/(x!y!z!),  x=(b+c-a)/2, y=(a+c-b)/2, z=(a+b-c)/2  (degree 3)
```

`checks.py` implements three independent `nadm` evaluators (inclusion-exclusion; recursive pairing of the first remaining colour with a different colour; explicit recursive matching enumeration for `2m<=10`) and verifies exact equality for all 167 profiles in the table, plus the degree-3 closed form on all 45 degree-3 profiles. For `k_p=1` supports, the component weight summed over link pairings is `sum_pi 2^{chi(pi)} prod_l 2^{m_l}/(m_l+1)!`; the surface traversal is the standard permutation-cycle construction (V cycles / 2; E = sum m_l; F = n plaquettes; components from pairing adjacency). Through-fixed-link totals are obtained from translation-class sums as `sum_classes k0(S) * w(S)`, where `k0` is the number of links in the fixed lattice direction (equivalently total links / 4 by axis symmetry).

All arithmetic decisions in `checks.py` are exact `int` / `fractions.Fraction`; floats are display only.

## 2. Section A - exact seam-link matching table (degrees 2,3,4,6; `2m <= 14`)

| degree r | profiles | zero profiles | nonzero | max L by total sheets 2m |
|---:|---:|---:|---:|---|
| 2 | 28 | 21 | 7 | `1, 4/3, 2, 16/5, 16/3, 64/7, 16` at `(1,1)...(7,7)` |
| 3 | 45 | 22 | 23 | 4: `4/3`; 6: `8/3`; 8: `24/5`; 10: `48/5`; 12: `768/35`; 14: `320/7` |
| 4 | 55 | 14 | 41 | 4: `2`; 6: `10/3`; 8: `8`; 10: `248/15`; 12: `1488/35`; 14: `3408/35` |
| 6 | 39 | 3 | 36 | 6: `5`; 8: `52/5`; 10: `1208/45`; 12: `4832/63`; 14: `6792/35` |

Normalized factorization ratio squared `R^2 = L(kvec)^2 / prod_i L(k_i,k_i)` (so `R = L / prod_i sqrt(L(k_i,k_i))`):

| r | max R^2 by total sheets 2m (witness profile) |
|---:|---|
| 3 | 4: `4/3` (1,1,2); 6: `3` (2,2,2); 8: `108/25` (2,3,3); 10: `36/5` (3,3,4); 12: `720/49` (4,4,4); 14: `1125/49` (4,5,5) |
| 4 | 4: `4` (1^4); 6: `25/4` (1,1,2,2); 8: `81/4` (2^4); 10: `961/25` (2,2,3,3); 12: `138384/1225` (3^4); 14: `45369/196` (3,3,4,4) |
| 6 | 6: `25` (1^6); 8: `1521/25` (1^4,2,2); 10: `22801/100` (1,1,2^4); 12: `205209/196` (2^6); 14: `58384881/19600` (2^4,3,3) |

The full exact 167-row table (with `nadm`, exact `L` fraction, floats) is in `seam_link_table.json`. Every inherited degree-3/4/6 value in earlier report/earlier report that lies in this range is reproduced exactly.

## 3. Section B - exact degree-4/6 equal-profile ratio certificates

Exact `R_r(t) = L((2t)^r) / L(2t,2t)^{r/2}` (stored squared as exact rationals):

| t | r=4 `R_4(t)` | exact squared growth `R_4(t+1)^2/R_4(t)^2` (t -> t+1) | r=6 `R_6(t)` | squared growth `R_6(t+1)^2/R_6(t)^2` |
|---:|---:|---:|---:|---:|
| 1 | 4.500000 | 31.752331 | 32.357143 | 1466.108838 |
| 2 | 25.357143 | 32.009649 | 1238.948551 | 1089.659422 |
| 3 | 143.463287 | 31.005549 | 40897.678962 | 903.229705 |
| 4 | 798.841259 | 30.158178 | 1229129.854449 | 799.057815 |
| 5 | 4386.953569 | 29.513536 | 34744564.230592 | 733.605444 |
| 6 | 23832.722598 | 29.019760 | 941061793.839016 | 688.954766 |
| 7 | 128386.857333 | 28.633183 | 24700940887.468420 | 656.649882 |
| 8 | 686997.856606 | - | 632966071969.856600 | - |

Every ratio in the table is exact and `> 4`, hence `R_r(t+1) > 2 R_r(t)` for t=1..7 at both r=4 and r=6 (finite certified statement). The inherited earlier report table values (r=4 k=2,4,6,8 -> 4.5, 25.357143, 143.463287, 798.841259; r=6 -> 32.357143, 1238.948551, 40897.678962, 1229129.854449) are reproduced to all printed digits. The r=3 replay also confirms `R(1)^2=3` and `R(t+1)^2 > 4 R(t)^2` for t=1..8. No all-t proof is claimed here for r=4/6; the observed trend is `NUMERICAL` only.

## 4. Section C - exact single-sheet seam-shell weights through n=16

Exact through-fixed-link `k0`-weighted connected weights (`k_p=1`) over the earlier report cache (n=6..16) and the 192 k=5 n=16 classes (earlier report):

| n | profile (link degrees) | classes | k0 sum (through-link supports) | states | connected states | exact k0-weighted connected weight | chi stats (connected) |
|---:|---|---:|---:|---:|---:|---:|---|
| 6 | `{2:12}` | 4 | 12 | 4 | 4 | 48 | (1,2):4 |
| 10 | `{2:20}` | 36 | 180 | 36 | 36 | 720 | (1,2):36 |
| 12 | `{2:24}` embedded | 40 | 240 | 40 | 40 | 960 | (1,2):40 |
| 12 | `{2:22,4:1}` seam | 120 | 690 | 360 | 240 | 3680 | (1,2):240 |
| 14 | `{2:28}` | 468 | 3276 | 468 | 468 | 13104 | (1,2):468 |
| 16 cache | `{2:32}` embedded | 831 | 6648 | 831 | 831 | 26520 | (1,2):828, (1,0):3 |
| 16 k5 | `{2:32}` embedded | 192 | 1536 | 192 | 192 | 6144 | (1,2):192 |
| 16 | `{2:30,4:1}` seam | 2880 | 22320 | 8640 | 5760 | 119040 | (1,2):5760 |
| 16 | `{2:28,4:2}` seam | 192 | 1440 | 1728 | 1536 | 17920 | (1,1):384; (1,2):1152 |
| 16 | `{2:24,4:4}` seam | 24 | 168 | 1944 | 1872 | 62720/9 | (1,0):432; (1,1):576; (1,2):864 |

Reconciliation with inherited coefficients (all exact):

- `S_emb` coefficients `12*N_p(n)` with `N_p=(4,60,80,1092,2728)` for n=6,10,12,14,16 match `48, 720, 960, 13104, 32736`. Our exact weighted embedded totals are `48, 720, 960, 13104, 32664`. The only discrepancy is n=16: `32736 - 32664 = 72`.
- The n=12 seam term `3680 u^12 q^12 Psi^23` and n=16 seam terms `119040 u^16 q^16 Psi^31`, `17920 u^16 q^16 Psi^30`, `(62720/9) u^16 q^16 Psi^28` are all confirmed exactly by the table.
- The exact n=16 single-sheet total is `32664 + 119040 + 17920 + 62720/9 = 1589336/9`; the inherited envelope `S_emb(32736) + R_low(seam)` is `1589984/9`; the difference is `72`.
- Excess 72 witness: the three cached `{2:32}` classes with `chi=0` each have `k0=8` and single connected state weight `2^0=1` (instead of the uniform embedded weight `2^2=4`), giving `3 * 8 * (4-1) = 72`. Their exact supports are recorded in `checks.json` (`sections.C.chi0_witnesses`). All other embedded classes through n=16 have `chi=2`.

**Interpretation.** `32736` in `S_emb` is a valid conservative upper bound (it uses `2^chi <= 4` uniformly); if quoted as an exact single-sheet embedded weight it should be replaced by `32664`. This is a certified tightening, not a failure of any inherited inequality, and it does not alter the sign of any fixed-coupling margin: at the profile below, `72 x^16 <= 2.604276e-12` versus the `8.280922e-6` earlier report legacy margin (a relative correction `< 3.2e-7`).

## 5. Section D - exact Bessel enclosures and profile check

Using outward rational Bessel series with geometric tail (M=28, width `< 1e-96` at both couplings): `u(0.539)=0.133147900848764`, `u(0.55615)=0.137279577500801`; `rho(2)/u^2 <= 0.754474370` (0.539) and `<= 0.754759224` (0.55615), both `< 0.755`; `rho(k)>0` for k=1..7 at 0.55615. With `F_s=3/200`, `q_s=1001/1000`, `q_eff=q_s(1-F_s)^{-2}`, `Psi=(1-2F_s/3)^{-1}`, the profile value is `x = u q_eff Psi^2 = 0.144509753818636` and the exact tightening bound `72 x^16 <= 2.604276e-12 < 3e-12` is certified. These checks confirm the inherited Bessel/profile constants used by the low-weight shell terms; no mismatch was found.

## 6. What remains OPEN and consumer bridge

- **Still `OPEN`:** the all-order weighted seam/mixed-`k` multi-sheet tail (the single missing lemma `(T_168)`), finite-shell completeness beyond the quoted/repaired classes, crossover `beta ~ 2.2`, and all actual 4D SU(2) Wilson `(M^o)`/`(G2-rest)`/`(B^o)`/mass-gap/continuum/Clay targets. This report proves no all-order tail bound and no positivity theorem; it supplies certified finite tables and one exact tightening.
- **Consumer use:** the exact link table (`seam_link_table.json`) and seam-shell coefficients can feed earlier report's proof/obstruction chain, earlier report/176 bridge cards, and C09-L3/L6 enumeration/majorant work; the `32736 -> 32664` statement should be used wherever the exact n=16 embedded single-sheet contribution is needed. The inherited `3680, 119040, 17920, 62720/9` seam coefficients need no correction.

## 7. Reproduction

Pure Python 3 stdlib, deterministic, offline. From the repository root:

```
python3 the working archive/earlier report/checks.py
```

reads only `the working archive/earlier report/tables/boundary_classes_k4.json.gz` and `the working archive/earlier report/k5_new_classes.txt` (read-only), writes `checks.log`, `checks.json`, `seam_link_table.json`; current result: **`SUMMARY PASS=427 FAIL=0 time=103.78s`**. `checks.py` exits non-zero on any FAIL. No public repository or sibling files were modified.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
