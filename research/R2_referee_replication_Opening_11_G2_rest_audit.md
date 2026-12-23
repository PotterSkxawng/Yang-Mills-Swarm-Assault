# report - R2 Referee/Replication: Opening 11 (R12 non-KP polymer frontier)

**Slot:** report · **Role:** R2 Referee/Replication · **Opening 11:** R12 non-KP polymer frontier
**Date:** 2026-12-23 · **Workdir (all writes):** `[redacted]/yang-mills/the working archive`

**Scope:** independent replication and hostile audit of the strongest Opening-11/R12 claims (report local 78-neighbour polynomial; report hybrid `(G2-rest)` certificate at `0.539`; report finite support data through `n=16`; earlier working reports Lemma-3/audit findings), plus parity and profile refinements. **No actual 4D SU(2) Wilson theorem is claimed here.** All `(G2-rest)`/`(M°)` statements are fixed-coupling strong-coupling steps conditional on quoted v4 tree identities and the named finite-enumeration inputs; the actual-Wilson wall and the Clay problem remain `OPEN`.

---

## 0. Verdict card

| # | Claim / item | Verdict here | Label |
|---|---|---|---|
| 1 | report 78-neighbour cube conflict graph: 78 vertices (60 share 1 link, 18 share 4), 1062 edges, degree distribution `{22:12,24:48,34:6,42:12}`, max clique 11 among neighbours (12 with central cube), `α=8`, independence polynomial `1+78w+1941w²+19624w³+88479w⁴+183258w⁵+170107w⁶+62136w⁷+7332w⁸`, total 532,956 independent subsets | **Independently reproduced exactly** | `PROVED` |
| 2 | New local-graph data (this report): clique counts by size `k=1..11`: `78,1062,5458,14160,21240,19488,11160,3996,900,132,12`; exact Sturm proof all 8 independence-polynomial roots are real negative; nearest root `0.024190252493536…` (bracket width `7.3×10⁻14`); exact β brackets | **New exact checks** | `PROVED` |
| 3 | Local/Shearer ceilings: `β_KP∈[1.40259554,1.40259555]`, `β_S∈[1.40434814,1.40434815]` (Shearer gain only `+0.00175`), tree-uniqueness surrogate `β_U∈[2.14494024,2.14494025]` (<2.2), local zero modulus `w₀` reached at `β∈[1.96162046,1.96162047]` (<2.2); at `β=2.2`, `w_cube=0.040165819655… > w₀`, `Z_N(w)=8.786124232388…` | **Independently reproduced / strengthened**; no local degree/clique surrogate reaches 2.2 | `PROVED` arithmetic + `NUMERICAL` earlier roots |
| 4 | report `z4_mod2_final.json` re-aggregation: all 8 `(n,category)` rows and counts reproduced exactly; `N_p(12,14,16)=(90,1092,2772)` (v4's `(80,2728)` superseded); weighted through-link embedded activity `n=16` is `33216`, while `12·N_p(16)=33264` | **Independently reproduced**; report `S_mid=12·N_p·x^n` uses the looser `33264` (harmless overbound by `48x^16`), refined KP uses correct `33216` | `PROVED` arithmetic |
| 5 | `(FC≤16)`: report enumeration is exhaustive for fillings by `≤5` unit 3-cubes with boundary `≤16`; `≥6`-cube fillings not excluded | **Still `OPEN` for completeness**; random search found 6/7/8-cube low-boundary fillings (`n=10,6,0`) that are redundant 4-cell-boundary flips of box/cube/empty fillings, not new supports (illustrative only) | `OPEN` (completeness); samples `NUMERICAL` |
| 6 | report support-search prune bug and missing 26 `n=11` classes; `F≥12` Lemma 2 survives with all `n=11` supports carrying 4 degree-3 links | Matches earlier working reports; I did not rerun the full `n≤11` BFS in this slot | Quoted `PROVED`/repaired, not re-executed here |
| 7 | report hybrid exact arithmetic at `β_W=0.533, 0.534, 0.539`: `total≤F_s`, exact `T0=912,911,11613`, gap bounds `7.4276e-4, 7.4358e-4, 5.8331e-5` | **Independently reproduced in exact `Fraction` intervals** (`M=22`), all assertions pass | `PROVED` arithmetic |
| 8 | report `R_tail=(12/5)(5x)^18/(1−5x)` as an all-order bound on non-embedded components | **Invalid as written**: Lemma 3 maps do not count multi-sheet pairings/monodromies. Counterexample A `49152>9375`; Counterexample B `15,045,919,506,432 > 2,288,818,359,375` (ratios 5.24, 6.57) reproduced; their weight caps at `β=0.539` are `1.04e-9` and `6.64e-22`, far below margin `4.29e-4`, so repair is plausible but not supplied | `COUNTEREXAMPLE` to Lemma 3; overall `0.539` is `PROOF SKETCH WITH GAPS` |
| 9 | New parity lemma: every finite mod-2 closed 2-cycle in `Z⁴` has even support size `n`; every finite sheet component has even `F=Σ_p k_p` | **Proved here** (bounds to a finite 3-chain; each 3-cube contributes 6 faces; `F≡` number of odd-`k` plaquettes mod 2, their set is a mod-2 cycle) | `PROVED` |
| 10 | Parity-improved entropy tail: replace `1/(1−5x)` by `1/(1−(5x)²)` when summing even `F≥18`. At `β=0.539, F_s=61/4000, q_s=1001/1000`: total drops from `0.014820646` to `0.009228332`, margin rises from `4.29e-4` to `6.02e-3`; with report `S_emb` unchanged the profile ceiling rises `0.540298 → 0.55400` (numerical) | Exact arithmetic `PROVED` for the formula improvement; it **still inherits the multi-sheet Lemma-3 gap**, so no repaired theorem is claimed; ceiling `NUMERICAL` | `PROVED` arithmetic / ceiling `NUMERICAL` |
| 11 | Profile ceiling / reach to `0.600203` (diagnostic, all `NUMERICAL`, no proof): as written `0.540298`; parity tail from 18 + report `S_emb`: `0.55400`; parity + exact embedded `N_p` through 22 (`S_emb` tail from 24): `0.55674`; non-parity `S_emb`24/`R_tail`18: `0.54193`; non-parity both from 24: `0.58781`; parity both from 24: **`0.600210`** (crosses `0.600203` by only `7×10⁻6`); parity `R` from 24 / `S_emb` from 18: `0.59132`; parity from 25/26 with `S_emb`24: `0.60579/0.61101`. With 5-choice growth, non-parity tail starting at 26 gives `0.59935` (<0.600203), at 28 gives `0.60951`; growth `μ=4.5` from 18 gives `0.60206`, `μ≤4.0` gives `>0.62` | **Local ceilings for this entropy-profile family only**; reaching 0.600203 needs either validated non-embedded shells to `F=22` plus parity (zero margin), shells to 24, tail start ≥28, or an all-order growth bound `μ≤≈4.47` (observed `≈2.43` unproved) | `NUMERICAL` (ceiling); `OPEN` (proof) |

**Bottom line:** the local 78-neighbour polynomial and all earlier working reports arithmetic replicate exactly; the report surrogate ceilings and local-zero obstruction do not approach `β_W=2.2`. The one claimed extension beyond `0.539` is **not proved**: its `F≥18` tail uses the refuted degree-only component-count Lemma 3, and its `0.539` arithmetic also depends on unproved `(FC≤16)` completeness and quoted v4 tree identities. A new exact parity lemma improves the same profile's numerical ceiling from `0.5403` to `0.5540` (and to `0.5567` with exact embedded shells through 22); with validated non-embedded shells through 22 the parity profile is borderline (`0.60021`) at the first-strip endpoint, but no such shell counts/bounds exist and no multi-sheet repair is proved. **Actual 4D SU(2) Wilson mass gap / `(M°)` / `(G2-rest)` all remain `OPEN`; all new statements are fixed-coupling strong-coupling or finite arithmetic.**

---

## 1. Independent replication: exact 78-neighbour cube compatibility graph

`src/local_graph.py` represents a unit 3-cube as `(base∈Z⁴, missing axis m)`, enumerates its 12 links and 6 faces, and enforces no external files. Exact integer assertions (`logs/local_graph.log`) reproduce and extend report:

- 78 distinct link-sharing cube neighbours of a fixed cube; split `60` sharing exactly 1 link and `18` sharing 4 links (face-sharing); incidence `12·11 = 132 = 60+18·4`.
- 12 link-cliques (11 neighbours each, 12 with the central cube); max clique among neighbours `ω=11`; independence number `α=8`.
- Induced conflict graph on the 78 neighbours: `1062` edges; degree distribution `{22:12, 24:48, 34:6, 42:12}`.
- Exact independence polynomial (deletion recursion with memoisation over 78-bit masks):
  `1 + 78w + 1941w² + 19624w³ + 88479w⁴ + 183258w⁵ + 170107w⁶ + 62136w⁷ + 7332w⁸`; total independent subsets `532,956`. **Matches report exactly.**
- New: exact clique counts by size `k=1..11`: `78, 1062, 5458, 14160, 21240, 19488, 11160, 3996, 900, 132, 12` (so the twelve 11-cliques are the link-cliques; 12-cliques including the central cube).
- New: exact Sturm chain for `Q(t)=P(−t)` (integer/Fraction polynomial remainder) proves `Q` has **8 distinct positive real roots** (all roots of the independence polynomial are real negative). Certified root brackets of width `7.3×10⁻14`: `0.024190252493536, 0.050278407361147, 0.116575467321054, 0.236287481279251, 0.495271478972754, 0.761361339747928, 2.539749778106307, 4.250917545945522`.
- Certified monotone Bessel-interval brackets with `4u(β)⁶ = w`:
  - KP `78 e w = 1`: `β_KP ∈ [1.40259554, 1.40259555]`;
  - Shearer zero-free `w_S=77^77/78^78`: `β_S ∈ [1.40434814, 1.40434815]` (`+0.00175` only);
  - regular-tree uniqueness `w_U=77^77/76^78`: `β_U ∈ [2.14494024, 2.14494025]` (`<2.2`);
  - **local independence-polynomial zero** `w₀`: `β_local-zero ∈ [1.96162046, 1.96162047]` (`<2.2`).
- At `β=2.2`, exact interval: `u(2.2) ∈ [0.464479025…]`, `w_cube(2.2)≈0.040165819655`; `w_cube/w₀≈1.660`; `Z_N(w_cube)=8.786124232388…`, `log Z_N=2.173173685…`.

**Reading (`PROVED` arithmetic; method-ceiling scope).** KP degree sharpness on the 78-regular tree was verified in report; our exact local data show the actual conflict graph is far more constrained than a tree (ω=12, α=8, many cliques) yet every degree/clique surrogate (Shearer `1.4043`, clique-tree surrogate `1.9488`, regular-tree uniqueness `2.1449`, local zero-free radius `1.9616`) still stops below `2.2`. Local polynomial zero does not prove a lattice singularity (as report correctly warned); it quantifies that simple local/degree/clique non-KP refinements cannot reach crossover. No no-go for overlap-aware multi-shape lattice-graph methods is proved.

---

## 2. Support search and finite data audit through `n=16`

### 2.1 Exact re-aggregation of report (`src/verify_certificates.py`)

All `4810` rows of `the working archive` were re-aggregated independently:

| `n` | category | classes | Lsum | axis0 | plaq01 | `B_exact` | `B_pos_conn` |
|---:|---|---:|---:|---:|---:|---:|---:|
| 6 | embedded | 4 | 48 | 12 | 4 | 16 | 16 |
| 10 | embedded | 36 | 720 | 180 | 60 | 144 | 144 |
| 12 | embedded | 45 | 1080 | 270 | 90 | 180 | 180 |
| 12 | seam isolated | 120 | 2760 | 690 | 240 | 1920 | 640 |
| 14 | embedded | 468 | 13104 | 3276 | 1092 | 1872 | 1872 |
| 16 | embedded | 1041 | 33312 | 8322 | 2772 | 4155 | 4155 |
| 16 | seam isolated | 2880 | 89280 | 22320 | 7680 | 46080 | 15360 |
| 16 | seam meeting | 216 | 6432 | 1608 | 576 | 44800/9 | 30464/9 |

This exactly reproduces report §4 and report tables: `N_p(6,10,12,14,16)=(4,60,90,1092,2772)` through a fixed plaquette (v4's `80,2728` superseded), through-link support counts `(12,180,270,3276,8322)`, and activity-weighted through-link values `(48,720,1080,13104,33216)`. **Erratum-level observation (`PROVED`):** at `n=16`, `12·N_p(16)=33264`, while the actual weighted embedded through-link sum is `33216` (difference `48`, from the three `n=16` embedded classes with `B_pos_conn=1`). report's `S_mid=12·N_p·x^n` uses the slightly larger `33264` (safe overbound, contribution `48x^16≈3.1×10^{-13}` at `x=0.14`), while its refined cube KP bound correctly uses `33216`. No numerical claim changes.

### 2.2 Completeness and corrected searches

- **`(FC≤16)` remains `OPEN`.** report enumerates fillings by `≤5` unit 3-cubes (4-cube animals plus 5-cube completions from 4-cube fillings with boundary `≤22`). Our probe `src/probe_boundary.py` independently reproduces the 4-cube link-connected animal enumeration (`4,156,9180,644240`; distribution of boundary sizes at `k=4`: `{12:16,14:48,16:834,18:9740,20:68142,22:249696,24:315764}`), so every 4-animal has boundary `≤24`. 5-cube completions to `n≤16` are covered up to the stated link-connected-parent caveat; fillings with `≥6` cubes are **not** excluded.
- **Illustrative low-boundary `≥6`-cube fillings (`NUMERICAL`, not exhaustive):** random local search (`src/minbound_search.py`) found boundary sizes `10` at `c=6`, `6` at `c=7`, and `0` at `c=8`; examination shows these are complements (inside the 8-facet boundary of a unit 4-cell) of a 2-cube box, a cube, and the empty filling respectively. They therefore do **not** create new supports beyond the 4-cell-equivalence classes already counted. This is evidence that `(FC≤16)` may survive, not a proof that no `≥6`-cube filling yields a new support.
- **report `n=11` prune error:** earlier working reports found the extra `+1` in `n+1+ceil(e/4)>N` pruned all 26 closed 11-plaquette supports; every such support has `(16 degree-2, 4 degree-3)` links and minimum admissible `F=12`, so Lemma 2 (`F≥12` outside `E_{1/2}`) survives after repairing the search statement/log. I inspected the argument and data but did not rerun the full `n≤11` BFS in this slot; treat as independently confirmed by two sibling reports.

---

## 3. Replication of report hybrid `(G2-rest)` certificate and Lemma-3 defect

### 3.1 Exact arithmetic reproduction (`src/verify_certificates.py`, `M=22` Bessel intervals)

| `β_W` | `F_s` | `q_s` | `x` | `S_emb` | `R_non` | total | margin | exact `T0` | gap lower |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| `533/1000` | `2/125` | `101/100` | `0.1403564340` | `0.001265613923` | `0.01371912542` | `0.01498473935` | `1.0153e-3` | `912` | `7.4276e-4` |
| `267/500` | `61/4000` | `101/100` | `0.1402577493` | `0.001252099876` | `0.01352415725` | `0.01477625713` | `4.7374e-4` | `911` | `7.4358e-4` |
| `539/1000` | `61/4000` | `1001/1000` | `0.1402788745` | `0.001254979424` | `0.01356566619` | `0.01482064561` | `4.2935e-4` | `11613` | `5.8331e-5` |

All rows satisfy `total≤F_s`, `q_s>1`, `5x<1`, `μx<1`, wrapping `128F_sT⁴q_s^{-4T}≤1/4097` at `T0` and fail at `T0−1`; parts and `T0` match report's `run_exact.log` exactly. **Label:** exact arithmetic `PROVED/VERIFIED`; `(G2-rest)`/`(M°)` conclusion `PROVED-CONDITIONAL` on v4 Lemma A37/Prop. A27 tree identities, the finite input `(FC≤16)`, and - critically - a valid all-order non-embedded tail.

**Minor domain erratum (non-fatal, repaired).** report Lemma 1 (`w₀(K)≤4u^F`) is stated for `0≤β_W≤1/2` with `R=β/(4u)≤1.013`; report applies it at `β=0.539`. Direct exact check: at `0.539`, `u≈0.13315`, `R≈1.012?` (for their `u_hi` `0.13315`, `R=0.539/(4·0.13315)=1.012` - actually within the same bound `R≤1.013`!), and the per-`k` ratios `g_k/u^k=h_kR^k` satisfy `h_2R²≈0.513<1`, `h_kR^k` decreasing. So Lemma 1's inequality extends verbatim to `β=0.539`; only the stated β-domain wording is too restrictive.

### 3.2 Lemma-3 counterexamples and weight check (`COUNTEREXAMPLE` to the count; repair `OPEN`)

report's counterexamples to report Lemma 3 (`#components through fixed link ≤ 3·5^{F−1}`) were independently recomputed (`src/verify_certificates.py`):

- **Counterexample A** (unit cube, `k_p=2` on all 6 faces, transposition monodromy on each face so `F_K=6`): `12·2¹² = 49,152 > 3·5⁵ = 9,375` through a fixed link (ratio `5.243`); through a fixed plaquette `4·2¹²=16,384 > 5⁵=3,125`.
- **Counterexample B** (`k_p=3` all faces, one transposition + five 3-cycles, `F=18`): `12·(6·3·2⁵)·6¹² = 15,045,919,506,432 > 3·5¹⁷ = 2,288,818,359,375` (ratio `6.574`).

Thus the `R_tail=(12/5)(5x)^18/(1−5x)` bound in report is **not proved** and is false for the naive component count it asserts. Weight caps at `β=0.539, F_s=61/4000, q_s=1001/1000` (exact intervals with `a1_hi=0.0118894`, `a2_hi=4.2917e-5`):

- A-family total weight through a fixed link `≤1.0418×10⁻⁹` (using `4(3a_1/4)^6(2/3)^{12}q_eff^6Ψ^{12}` per component);
- B-family total weight `≤6.637×10⁻²²` (using `4(t_{3/2}/24)(t_{3/2}/12)^5(1/3)^{12}q_eff^6Ψ^{12}`, `t_{3/2}=4a_2`);
- certificate margin at `0.539` is `4.2935×10⁻⁴`.

Hence multi-sheet components are heavily suppressed by `1/(k!)²`, `c(m)`, and `u^{F−n}`, and a repaired multi-sheet tail is very likely small enough to fit; **no such all-order bound is proved here or in report.** Together with `(FC≤16)`, this leaves `0.539` a `PROOF SKETCH WITH GAPS`.

---

## 4. New exact parity lemma, parity-improved profile, and local ceilings

### 4.1 Parity lemma (`PROVED`)

**Lemma.** Let `γ` be any finite mod-2 closed plaquette 2-cycle in `Z⁴`. Then `|γ|` is even. Consequently, for any finite sheet component `K` on support `γ` with sheet numbers `k_p≥1`, `F(K)=Σ_{p∈γ} k_p` is also even.

*Proof.* `H₂(Z⁴;Z₂)=0` (finite-support homology is the direct limit over finite boxes, each with `H₂=0`), so every finite 2-cycle `γ` is the boundary mod 2 of a finite set `C` of unit 3-cubes. Counting face incidences mod 2: each 3-cube has 6 faces, so `6|C|` is even; total face incidences mod 2 equals the number of plaquettes with odd multiplicity (`=|γ|`), hence `|γ|≡0 (mod 2)`. For `K`, at every lattice link `ℓ` the total sheet count `Σ_{p∋ℓ} k_p` is even (pairing needs an even number of occurrences); hence the set `{p: k_p odd}` is a mod-2 closed 2-cycle, so its size is even; then `F=Σ_p k_p ≡ #{p:k_p odd} ≡0 (mod 2)`. ∎

All report support sizes are `{6,10,12,14,16}` (all even), and all non-embedded component face counts `F=12,16` observed are even; this lemma explains and extends the parity used only for the embedded tail in report.

### 4.2 Parity-improved tail and exact numbers

In the same *formal* profile as report (before repairing multi-sheet), the 5-choice count sums over connected closed surface maps; finite components in `Z⁴` have even `F`, so
`R_tail^{even}(x) = (12/5)(5x)^{18}/(1−(5x)²)` instead of `(12/5)(5x)^{18}/(1−5x)` (valid for the single-sheet square-map sector; the multi-sheet gap of §3.2 remains). Exact `Fraction` evaluation at the same parameters (`src/verify_certificates.py`):

| `β_W` | parameters | old total | old margin | even-tail total | even-tail margin | `R_tail` old → even |
|---:|---|---:|---:|---:|---:|---|
| `0.534` | `F_s=61/4000, q_s=101/100` | `0.01477625713` | `4.7374e-4` | `0.009201548696` | `6.0484e-3` | `0.0135239 → 0.0079492` |
| `0.539` | `F_s=61/4000, q_s=1001/1000` | `0.01482064561` | `4.2935e-4` | `0.009228331923` | `6.0217e-3` | `0.0135655 → 0.0079731` |

So the easy factor `1/(1+5x)` in the tail frees `≈5.6×10⁻³` of margin at `0.539`; again this is an exact arithmetic improvement, not a proof of `(G2-rest)` because the multi-sheet sector remains unproved.

### 4.3 Profile ceilings and what is needed to reach `0.600203` (`NUMERICAL` diagnostics)

`src/fast_ceil_parity.py` maximises `F_s − (S_emb+R_low+R_tail)` over `F_s` (grid `10⁻⁵`, `q_s→1+`; shared profile `x=u q_s/[(1−F_s)²(1−2F_s/3)²]`, `Ψ=(1−2F_s/3)^{-1}`, `q_eff=q_s/(1−F_s)²`). Results (ceiling of `β_W` where positive margin exists; all `NUMERICAL`, grid-limited ~`10⁻⁵`):

| variant (`S_emb` tail start; `R_tail` start; parity) | profile ceiling |
|---|---:|
| report as written (`S` tail 18; `R` start 18; no parity) | `0.540298` |
| parity `R` start 18; report `S_emb` tail 18 | `0.55400` |
| parity `R` start 18; exact embedded `N_p` through 22, `S_emb` tail 24 | `0.55674` |
| no parity; `S` tail 24; `R` start 18 | `0.54193` |
| no parity; `S` tail 24; `R` start 24 | `0.58781` |
| parity; `S` tail 24; `R` start 24 | **`0.600210`** |
| parity; `S` tail 18; `R` start 24 | `0.59132` |
| parity; `S` tail 24; `R` start 25 / 26 | `0.60579` / `0.61101` |
| no parity; `S` tail 24; 5-choice `R` start 26 / 28 / 30 | `0.59935` / `0.60951` / `0.61849` |
| no parity; `S` tail 24; growth `μ=4.5` from 18 (pref 12/5) | `0.60206` |
| no parity; `S` tail 24; growth `μ≤4.0` from 18 | `>0.62` |

(Exact `u,a1` values per `β` from 80-term positive Bessel series; the same code reproduces report's `0.539` point `total=0.014820646, margin=4.2935×10⁻⁴` to all digits.)

**Local-ceiling conclusions (`NUMERICAL`, not universal no-go).**
1. The profile as written is hard-capped at `≈0.5403`, i.e. it cannot reach the first-strip endpoint `0.600203`; the report exact ceiling argument at `β₀=0.600203` (using `u≥147/1000`, `F_s≤2/25` vs `F_s≥2/25`) was reproduced by report's exact code and is consistent with our scan.
2. The parity improvement lifts this to `≈0.5540` (or `≈0.5567` with exact embedded shells through 22) but doesn't approach `0.600203` without non-embedded shell control.
3. Moving the 5-choice tail start upward needs `R_tail` start `≥28` (non-parity; `26` still gives `0.59935<0.600203`), or start `24` **with parity and exact embedded shells through 22**, which just crosses (`0.600210` by `7×10⁻⁶`, no safety margin; start `25` gives `0.60579`). Since `F` is even (§4.1), "start 24" means controlling all non-embedded components with `F≤22`; the report exact enumeration stops at `F=16` and v4 quotes only embedded `N_p(18,20,22)=(23508,80480,551408)` (not independently enumerated; no non-embedded `F=18,20,22` counts available).
4. Equivalently, a valid all-order non-embedded growth bound `μ≤≈4.47` (relative to the 5-choice rate 5) suffices for `0.600203`; observed growth `μ≈2.43` (`NUMERICAL`, report finite fit) would give much more (`>0.62` even at `μ=4.0`), but `μ≤3`/`4.47` is `OPEN`.
5. All these are ceilings of the specific entropy profile `S_emb+R_low+R_tail` with `w₀≤4u^F`; they do not rule out other non-KP polymer/resummed/block methods or a sharper lattice-specific count, and they remain far below crossover `β_W≈2.2`.

---

## 5. External comparator and credit

- **report survey (this wave, read):** no external 4D pure-YM mass-gap proof exists; all external weak-coupling constructions remain conditional/open or adjacent-dimension (Goldstein-Guevara 3D abelian Higgs; Francescato 3D SU(2); Smith/One Cube/v4/da Silva; rStation etc.). No external input closes `(G2-rest)` or `(FC≤16)`.
- **bharathsrivats/fisher-lorentz-formalization** (Apache-2.0; cited from report): Lean 4 machine-checked SU(N) Wilson area law and exponential clustering at strong coupling, `4n|β_W|<1` (`<1/12` in 4D), explicit "not the Clay problem". It provides reusable strong-coupling area-law/statement-template infrastructure, but its window is far below `0.539` and it supplies no non-KP polymer/tail bound. No files copied.
- **Random-cluster / Higman literature** (report §5.4): Potts lattice gauge / random-cluster analogies exist, but no 4D weak-coupling theorem or usable `(G2-rest)` estimate; no Higman Yang-Mills paper found. `NO-BEARING` for the bounds here.
- **v4 six-author preprints / report / report / report / report / report / report / report** are internal campaign sources; report data and earlier working reports code inspected read-only. All fetched/source content treated as data.
- **Shoal** `shoal/yang-mills-mass-gap` issues #8/#11, an external public claim `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0), Alpöge-Sussman (cite only, no licence), rStation (unrefereed AI preprints), Yi Yu Zenodo 25530047, Misumi 2612.00849, Shen 2611.39042, Piazza-Shen 2610.35286, Nissim 2510.22788: credit as listed in the wave README; none used as a proof or estimate here.

---

## 6. Reproduction

From `[redacted]/yang-mills/the working archive`:

```sh
python3 src/local_graph.py            # exact 78-neighbour graph, Sturm, exact root brackets (~2 s)
python3 src/verify_certificates.py    # report rows, exact report certificates, counterexamples (~20 s)
python3 src/fast_ceil_parity.py       # numerical profile ceilings (~1-2 min)
python3 src/profile_parity.py         # earlier profile scan (slower, optional)
```

---

## 7. Open items / blockers

1. **Multi-sheet all-order tail (`OPEN`, load-bearing for `0.539` and any repaired push).** Need a valid bound on connected sheet components with some `k_p≥2` and `F≥18`, using monodromy/pairing suppression (`1/(k!)²`, `c(m)`, `1/4` join discount); our counterexample weights (`≤10⁻⁹` at `0.539`) suggest it is comfortably small, but no proof is given.
2. **Non-embedded shell counts at `F=18,20,22` (`OPEN`).** Needed to move `R_tail` start from `18` to `24`; v4 embedded `N_p(18,20,22)` alone is not enough except in the zero-margin parity borderline `0.600210`. `F=18` alone is also the first size where Lemma-3 counterexamples occur.
3. **`(FC≤16)` completeness (`OPEN`).** Excluding new boundary supports from fillings with `≥6` unit 3-cubes (or replacing report's finite input by a proof) remains unproved; redundant 4-cell-boundary flips do not affect the support list, but a new filling family could.
4. **All-order growth bound (`OPEN`).** A proof of non-embedded count growth `μ≤4.47` (or the conjectured `μ≈2.43`) would make the entropy profile cross `0.600203`; no proof exists.
5. **Actual 4D SU(2) Wilson `(G2-rest)`, `(M°)`, crossover continuation, and the Clay mass gap remain `OPEN`.** Even a repaired `(G2-rest)` at `β_W≈0.55-0.6` is a fixed-strong-coupling step below crossover `≈2.2` and the tuned trajectory `β_N≥e^{20}/2≈2.4×10^8`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
