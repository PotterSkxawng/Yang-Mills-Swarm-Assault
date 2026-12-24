# C09 Red-Team 2: independent clean-room replication of the strong-coupling polymer/sheet arithmetic

## Integrator card

- **Exact claims / labels:**
  1. **Degree-2 link matching and multi-sheet activity - `PROVED` (finite exact arithmetic, independently re-certified).** Clean-room checks recover `L(k,k)=2^k/(k+1)`, `L(2,2,2)=8/3`, `L(1,1,1,1)=2`; with a fresh rational Bessel enclosure (45 Taylor terms instead of the seed truncation) `sum_{k=2}^{24} h_k = 0.0284622410123151`, `5*sum h_k = 0.142311205062 < 1`, and `B_deg2 <= 1.538812106142e-5` at `beta=539/1000`; my independent tail bound is `3.6e-159` (the seed's looser `1.404e-148` is also valid). **PASS.**
  2. **Multi-sheet entropy and weighted cube family - `PROVED` / `COUNTEREXAMPLE` (arithmetic PASS).** Exact integers `N_k=12(k!)^12((k-1)!)^6` reproduce `N_4=20446719959719867318272 > 3*5^23`, `N_7=449099593518491538633099605748860056259002368000000000000000000`, ratios `5.717e5` and `3.292e33`, and root-test divergence. Weighted uniform-cube sum: `8.485432613772e-10` at `beta=0.539`, `8.676287882060e-10` at `beta=0.54`. **Minor display erratum:** the seed headline `<=8.485e-10` rounds down; the exact rational upper sum is `8.48543e-10`, so quote `<=8.486e-10` (or `8.49e-10`). Non-load-bearing.
  3. **Boundary-dedup counterexample - `PROVED` finite counterexample (PASS).** The two distinct 4-cube fillings `C1=[[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,2],[0,0,0,0,3]]` and `C2=[[1,0,0,0,0],[0,1,0,0,1],[0,0,1,0,2],[0,0,0,1,3]]` have identical 12-face boundary supports (even without translation), while the filling-normalised dedup keeps them distinct. The reported overcount correction is confirmed as a genuine duplicate witness.
  4. **Cap census counts/profiles - `PROVED` finite enumeration (counts/profile PASS).** Independent reconstruction from plaquette lists gives: `n=10`: 36 classes with caps, 36 caps, profile `((2,16),(3,4))`; `n=12`: 0 caps on all 160 classes; `n=14`: 444/468 classes with caps, 888 caps, profile `((2,24),(3,4))`; `n=16`: 4,119 classes (3,927 cache + 192 k=5) give 4,056 caps on 4,035 classes (`{1:4032, 8:3}`), with link-degree profiles `((2,28),(3,4)):984`, `((2,26),(3,4),(4,1)):2496`, `((2,24),(3,4),(4,2)):192`, `((2,27),(3,3),(5,1)):384`. These match the published subgroup counts (984 = 960 normal + 24 anomalous embedded caps). **Not re-derived here:** the per-subgroup weight values (`260/27` vs `3` etc.) and the underlying k<=4 animal enumeration; those remain inherited from the seed tables.
  5. **78-cube compatibility graph, independence polynomial, root count - `PROVED` finite graph/Sturm (PASS).** An independent Z^4 construction gives 78 neighbour cubes, 1,062 edges, degree histogram `{22:12, 24:48, 34:6, 42:12}`, twelve `K_11` link-cliques; independence polynomial `(1,78,1941,19624,88479,183258,170107,62136,7332)` with sum 532,956 and `alpha=8`; exact rational Sturm chain gives 8 positive roots of `P(-x)`, with the nearest root bracketed by `(1/42, 1/41)`, containing the reported `0.0241902524935`. **Not rerun here:** the five `beta` threshold brackets (KP/Shearer/FP/local-zero/tree) and the seam-tensor/6j algebra; these remain seed-certified inputs for this audit.
  6. **Consumer fixed-coupling certificate arithmetic - `PROVED-CONDITIONAL` on the profile hypotheses (arithmetic PASS).** Fresh Bessel enclosures (50 terms) reproduce, at `beta=55615/100000, F_s=3/200, q_s=1001/1000` with corrected counts `(80,2728)` and all three cap shells: `total=0.014991710658 < 0.015`, margin `8.289342e-6`, `T_0=11608`, gap lower bound `>=5.8356204651e-5`; legacy row `total=0.014991719078`, margin `8.280922e-6`; at `beta=556/1000`: `total=0.015946653895`, margin `5.334611e-5`, `T_0=11626`. Exact rational `exp` enclosures confirm `U(783)<2/137<U(782)`. Scope remains conditional on the named census/quoted-shell/tail premises; no actual 4D Wilson theorem is created.
- **Scope:** finite exact arithmetic/combinatorics at fixed strong coupling and model/profile certificates only. Actual 4D SU(2) Wilson mass gap, crossover and Clay remain `OPEN`.
- **Constants:** as itemized above; machine-readable in `audit_arithmetic.json`, `audit_census.json`, `audit_graph.json`, `audit_consumer_cert.json`.
- **Files:** `CLAIM.md`, `REPORT.md`, `audit_arithmetic.py/.log/.json`, `audit_census.py/.log/.json`, `audit_duplicate_witness.py/.log`, `audit_graph.py/.log/.json`, `audit_consumer_cert.py/.log/.json`.
- **One-line public summary:** A clean-room reimplementation reproduces the campaign's headline finite arithmetic - degree-2 multi-sheet bound, entropy counterexample, duplicate cube-boundary witness, cap census counts, 78-cube polynomial/Sturm data, and the corrected consumer certificate - with all checks passing, one minor display-rounding erratum, and explicitly named limits.
- **Opening exploited:** the seed degree-2 certificate, parity/entropy theorem, boundary-recount/cap-census tables, 78-cube graph package, and the revised consumer certificate.
- **Ledger item moved:** **C09-L3** (exact multi-sheet enumeration/link-matching) and **C09-L6** (certified tail/graph arithmetic) gain an independent hostile PASS with an erratum and explicit residual limitations; no OPEN item is closed and no actual-Wilson scope is added.

---

## 1. Opening / seed exploited -> result -> ledger status change

- **Opening:** the campaign's strongest audited results are exact finite arithmetic: the embedded degree-2 multi-sheet certificate, the unweighted entropy explosion plus weighted family, the boundary-deduplicated support/cap census, the 78-cube graph/Sturm ladder, and the corrected fixed-coupling consumer certificate.
- **Result:** each was re-derived from its mathematical statement in pure stdlib (no sibling imports, independent Bessel truncation, independent plaquette-to-link reconstruction, independent Z^4 graph build), and all headline numerics PASS; one harmless display rounding discrepancy was found (`8.485e-10` vs exact `8.48543e-10`), plus four explicit limits of this audit (cap weights, animal enumeration, beta-threshold brackets, seam-tensor/6j algebra not independently re-derived).
- **Ledger change:** C09-L3 and C09-L6 may cite this slot as independent replication PASS, with the display erratum applied and the residual scope guard retained. Actual-Wilson `E`/mass gap/crossover remain `OPEN`.

## 2. What was independently recomputed (and how)

| Audit | Independent method | Outcome |
|---|---|---|
| Entropy + weighted family | direct integer/factorial formula, exact `Fraction` sums | PASS (`N_4`, `N_7`, ratios, `8.48543e-10` / `8.67629e-10`) |
| Link matching | brute-force perfect-matching recursion for `(2,2,2)`, `(1,1,1,1)`, `(2,2,2,2)`, `(3,1,2)` | PASS (`8/3`, `2`, `8`, `2`; `L(k,k)=2^k/(k+1)`) |
| Degree-2 certificate | fresh 45-term rational Bessel enclosure; `h_k=(I_{k+1}/I_1) C(2k,k)/(k+1)`; independent geometric tail | PASS (`B_deg2=1.538812106142e-5`, tail `3.6e-159`) |
| Duplicate witness | own cube-face GF(2) boundary routine | PASS (identical 12 faces; report-normalised boundaries differ) |
| Cap census | own link-multiplicity cap detector on the public boundary-class table + k5 list | PASS counts/profiles (4,056 caps at n=16; 36 at n=10; 888 at n=14; 0 at n=12) |
| 78-cube graph | own link-incidence Z^4 vertex generation and bitmask independence recursion; exact Fraction Sturm | PASS (78, 1062, degrees, `K_11`, `P_78`, 532,956, alpha 8, 8 roots) |
| Consumer certificate | own 50-term Bessel enclosures and exact profile evaluation | PASS (total/margin/T0/gap/portal values match) |

## 3. Red-team findings / scope verdicts

1. **Rounding erratum (minor, seed arithmetic report):** replace the printed `<=8.485e-10` for the weighted uniform cube family at `beta=0.539` by `<=8.486e-10` (exact value `8.485432613772e-10`). The exact rational inequality itself is valid at the next digit.
2. **Do not overcite the cap census:** the counts and link-degree profiles replicate, but this audit did not recompute the exact cap weight table (`260/27` vs `3`, `11491264/27`). Any theorem using cap weights should keep that arithmetic as a named seed input until separately replicated.
3. **Do not overcite the graph ladder:** graph, polynomial, independent-set count and root count replicate; the five `beta` threshold brackets and all `6j`/seam-tensor signs were not re-derived in this audit.
4. **Scope verdict:** every replicated claim is fixed-coupling finite arithmetic or a conditional profile certificate. Nothing here is an actual 4D SU(2) Wilson theorem; crossover `2.2`, Smith `E`, `(H2)_diag`, mass gap and Clay remain `OPEN`.
5. **Labels:** independent replication PASS for finite arithmetic/combinatorics; `PROVED-CONDITIONAL` remains the correct label for the consumer certificate and any profile endpoint; no seed claim was refuted.

## 4. Reproduction

Run from the slot directory: `python3 audit_arithmetic.py`, `python3 audit_census.py`, `python3 audit_duplicate_witness.py`, `python3 audit_graph.py`, `python3 audit_consumer_cert.py`. All are pure Python 3 standard library, deterministic, no network or sibling imports; logs/JSON are alongside the scripts.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
