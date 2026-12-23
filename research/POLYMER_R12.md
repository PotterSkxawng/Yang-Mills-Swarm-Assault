# earlier report - Cavalry Polymer R12: exact 78-neighbour independence polynomial, Shearer refinements, and the (G2-rest) profile ceiling

**Slot:** earlier report (Cavalry Polymer R12, support) · **Wave:** report · **Workdir:** `[redacted]/yang-mills/the working archive/earlier report/`
**Mission:** rapid exploitation of R12 (earlier report): non-KP polymer independence polynomial and `(G2-rest)` threshold; exact enumerations and Shearer refinements.
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`, `QUOTE`. Nothing here is an actual 4D SU(2) Wilson mass-gap proof or a new continuum/uniqueness theorem.

---

## 0. Verdict at a glance

1. **Independent exact recomputation of the R12 local graph (`PROVED`).** A fixed unit 3-cube in `Z^4` has **78** link-sharing cube neighbours (60 sharing 1 link, 18 sharing 4 links), **1062** edges, degree distribution `{22:12, 24:48, 34:6, 42:12}`, **12** link-cliques of size 11 (each maximal), clique number 11 among neighbours, independence number 8, and independence polynomial
   `1 + 78w + 1941w^2 + 19624w^3 + 88479w^4 + 183258w^5 + 170107w^6 + 62136w^7 + 7332w^8`
   (total 532,956 independent sets). This independently confirms earlier report and adds exact maximal-clique counts: **356 maximal cliques** with sizes `{3:8, 7:96, 9:240, 11:12}`.
2. **Exact Sturm certificate for the local polynomial (`PROVED`).** Using exact rational Sturm sequences, the degree-8 independence polynomial has **8 distinct negative real roots and no positive roots**; exactly one root lies in `(-0.0242, -0.0241)` and none in `(-0.0241,0)`, so its smallest zero modulus is bracketed by `(0.0241, 0.0242)` (not merely Durand-Kerner). Solving `w_cube(β)=0.0241` and `=0.0242` in exact rational Bessel arithmetic brackets the local-zero crossing at **`β ∈ [1.960010, 1.961795]`**; at `β_W=2.2`, `w_cube = 4u^6 ∈ [0.040165819655, …] > 0.0242`, a factor at least `0.04/0.0242 = 1.6529` beyond the nearest local zero modulus.
3. **Shearer / clique refinements, exact rational brackets (`PROVED` ceilings of stated method classes).**
   - KP cube ceiling `78 e w_cube = 1`: **β ∈ [1.4025955, 1.4025956]**;
   - refined cube+low-support KP ceiling `78 e w_cube exp(O_low)=1`: **β ∈ [1.3990385, 1.3990386]**;
   - **Shearer zero-free ceiling** `w_cube = w_S = 77^77/78^78`: **β ∈ [1.4043481, 1.4043482]** (`w_S = 0.0047468644293…`, only `+0.00175` over KP);
   - hard-core Δ-regular-tree uniqueness surrogate `w_U = 77^77/76^78`: **β ∈ [2.1449402, 2.1449403] < 2.2**;
   - crude 12-clique surrogate `w_* = (12/11)^12/121`: **β ∈ [1.9488152, 1.9488153] < 2.2**.
   All are method ceilings/surrogates, **not** bounds for exact non-KP/resummed lattice gases; none reaches crossover `2.2`.
4. **New exact `(G2-rest)` hybrid-profile certificates beyond `0.539` (`PROVED` arithmetic; consequence `PROVED-CONDITIONAL` on the same inputs as earlier report).** Reproducing earlier report at `β=0.539` (`F_s=61/4000`, `q_s=1001/1000`, `T0=11613`), the same hybrid bound now certifies
   - **`β_W = 54/100 = 0.54`**, `F_s=1491/100000`, `q_s=2001/2000`: total `0.014868458 < F_s`, margin `4.154e-5`, exact first `T0=24719`, gap `≥2.740e-5`;
   - **`β_W = 2701/5000 = 0.5402`**, `F_s=1489/100000`, `q_s=5001/5000`: total `0.014866705 < F_s`, margin `2.330e-5`, exact first `T0=66755`, gap `≥1.015e-5`.
   Conditional inputs inherited unchanged: v4 tree/sheet identities and the earlier report finite classification `(FC≤16)`, and the earlier report `PROOF SKETCH WITH GAPS` on the Lemma-3 component count used in the `F≥18` tail. Not unconditional.
5. **Exact hybrid-profile ceiling at `β_0 = 1351/2500 = 0.5404` (`PROVED` arithmetic for the stated hybrid profile).** For every `F_s∈(0,1)` and `q_s>1` the necessary lower-bound profile (all positive terms with `u ≥ u_lo(0.5404)`, `x = u/g(F_s)^2`) exceeds `F_s`, or `5x ≥ 1` makes the geometric tail diverge. Proof uses convexity of `L(F)`, a tangent lower bound at `F_0=0.01484` (`H(F_0)=2.428e-5`, `H'(F_0)=-1.744e-4`, minimum tangent lower bound `1.815e-5>0` on `(0,0.05]`), and exact checks `L(0.05)=0.1806>0.1`, `L(0.1)=16.652>1`. Thus this earlier report hybrid entropy profile **cannot certify `(G2-rest)` at `β=0.5404`** (float profile maximum `≈0.54035`, `NUMERICAL`). It remains `≈0.060` below the first-strip endpoint `0.600203` and far below crossover `2.2`.
6. **No actual-Wilson endpoint moves.** All 4D SU(2) Wilson walls remain `OPEN`; the coupling gap `β_N ≥ e^{20}/2 ≈ 2.4×10^8` versus `β≈2.2` is untouched. The R12 exploit confirms the local/non-KP ceiling picture rather than producing a crossover continuation.

---

## 1. Exact local cube-polymer graph and independence polynomial (`PROVED`)

Model: unit 3-cubes in `Z^4` indexed by `(m, b)` (missing axis `m∈{0,1,2,3}`, base `b∈Z^4`); each cube has 12 links (edges of the cube), each link lies in 12 cubes; two cubes are incompatible iff they share a link. `src/local_polymer.py` enumerates the fixed cube `C0=(3,(0,0,0,0))`, all 12 links, all 12 cubes through each link, and builds the induced conflict graph on the 78 neighbours.

| invariant | exact value | evidence |
|---|---:|---|
| distinct link-sharing neighbours | **78** | `logs/local_polymer.log` |
| neighbours sharing 1 link / 4 links | **60 / 18** | " |
| edges among neighbours | **1062** | " |
| degree distribution | `22:12, 24:48, 34:6, 42:12` | " |
| link-cliques through C0 (size 11 among neighbours) | **12**, all maximal | " |
| maximal cliques in neighbour graph | **356** sizes `{3:8, 7:96, 9:240, 11:12}` | **new refinement** |
| clique number among neighbours | **11** | " |
| independence number / max independent sets | **8 / 7332** | " |
| independence polynomial coefficients `k=0..8` | `1, 78, 1941, 19624, 88479, 183258, 170107, 62136, 7332` | " |
| total independent sets | **532,956** | " |

The 1062 edges decompose as `12·C(11,2)=660` intra-link-clique edges plus `402` extra edges between different link cliques (a new structural count derived from the exact edge/clique data). These are exact integer enumerations; no floating point enters.

**Local polynomial zero (`PROVED` via Sturm).** `src/shearer_cert.py` computes an exact rational Sturm sequence for `P(w)=Σ I_k w^k`:
- 8 distinct roots in `(-∞,0)`, 0 roots in `(0,∞)`;
- exactly 1 root in `(-0.0242,-0.0241)`, 0 roots in `(-0.0241,0)`;
- hence smallest zero modulus `r_* ∈ (0.0241,0.0242)` (earlier report's Durand-Kerner `≈0.02419025` is now interval-certified).
- Exact Bessel brackets: `w_cube(1.9600100)=0.0241`, `w_cube(1.9617942)=0.0242`, so the local-zero activity crossing lies at `β ∈ [196001/100000, 19617941/10000000] = [1.9600100, 1.9617942]` (brackets in `tables/shearer_cert.json`).
- At `β_W=2.2`, `u_hi` gives `w_cube ∈ [0.040165819655, 0.040165819655]`; `w_cube/r_* > 0.04/0.0242 = 1.6529`. Also `P(0.04)>0` exactly.

**Interpretation:** the exact local hard-core polynomial is already outside its zero-free disc at `β≈1.96`; at `2.2` the physical activity exceeds the nearest local zero modulus by at least `1.65×`. This is a local testbed (`PROVED` local fact), **not** a proof of an infinite-lattice singularity or divergence; the global lattice hard-core gas at `β=2.2` remains `OPEN`.

---

## 2. Shearer / clique / KP ceilings with certified rational brackets (`PROVED` method ceilings)

`src/shearer_cert.py` encloses `u=I_2(β)/I_1(β)` by positive-term rational Bessel series + geometric tail and brackets each root by exact Fraction sign certification at grid endpoints (`den=10^7`).

| quantity | defining equation | certified rational bracket | decimal |
|---|---|---:|---:|
| `β_KP,cube` | `78 e · 4u^6 = 1` | `[2805191/2000000, 3506489/2500000]` | `[1.4025955, 1.4025956]` |
| `β_KP,cube+low` | `78 e · 4u^6 · exp(O_low)=1`, `O_low=720u^10+1080u^12+13104u^14+33216u^16` | `[2798077/2000000, 6995193/5000000]` | `[1.3990385, 1.3990386]` |
| **`β_Shearer`** | `4u^6 = 77^77/78^78` | `[14043481/10000000, 7021741/5000000]` | `[1.4043481, 1.4043482]` |
| `β_uniqueness` | `4u^6 = 77^77/76^78` | `[10724701/5000000, 21449403/10000000]` | `[2.1449402, 2.1449403]` |
| `β_clique surrogate` | `4u^6 = (12/11)^12/121` | `[2436019/1250000, 19488153/10000000]` | `[1.9488152, 1.9488153]` |

Exact constants: `w_S=77^77/78^78=0.0047468644293175…`, `w_U=77^77/76^78=0.0360019181644…`, `w_*=(12/11)^12/121=0.0234788791456…`. At `β=2.2`: `u∈[0.464479025270,…]`, `w_cube∈[0.040165819655,…]`, `78 e w_cube ≥ 8.51619738 > 1`, `w_cube/w_S ≥ 8.46155 > 1`, `w_cube/w_U ≥ 1.11566 > 1`.

**Scope and labels.**
- The KP-cube ceiling and its low-support refinement are no-go statements for positive link-disjoint closed-surface KP majorants containing unit cubes; the refinement assumes the exact finite embedded-support counts through `n=16` from earlier report (same caveat as earlier report).
- **Shearer's bound:** for any finite graph of maximum degree `Δ=78`, its independence polynomial has no zeros for `|w| < (Δ-1)^{Δ-1}/Δ^Δ = w_S` (Scott-Sokal / Shearer; `QUOTE` standard theorem). Applying to the hard-core cube gas on a torus with side `≥3` gives zero-freeness for `w_cube < w_S`, hence the exact **method ceiling `β_S ∈ [1.4043481,1.4043482]`**; this is only `+0.00175` above the KP ceiling `1.4025955` and still far below `2.2` (at `2.2`, `w_cube/w_S ≥ 8.46`).
- The `Δ`-regular-tree hard-core uniqueness threshold `w_U` and clique-tree surrogate `w_*` are surrogate thresholds, not proved thresholds for the lattice graph; both give ceilings `<2.2`.
- **None of these reaches crossover `β≈2.2`.** Even the local independence-polynomial zero crossing (`≈1.96`) and the `w_U` tree surrogate (`2.14494`) stay below `2.2`. No-go for arbitrary non-KP/resummed expansions or exact blocks at `2.2` is **not** claimed (`OPEN`).

**Practical reading for R12:** non-KP/Shearer/clique refinements move the cube-surface ceiling only from `1.4026` to at most `1.40435` (Shearer) or `1.39904` (refined KP); local-tree surrogates stop at `1.9488-2.1449`; reaching `2.2` needs a genuinely different nonlocal/crossover input, not constant optimization in this lane.

---

## 3. `(G2-rest)` hybrid profile: new exact certificates at `0.54` and `0.5402`, exact ceiling at `0.5404`

### 3.1 Reproduced earlier report formulas (`PROVED` arithmetic)

`src/g2_cert.py` implements the earlier report hybrid upper bound with exact Fraction Bessel enclosures (`M=20`; same closed formulas):
`S_emb = 48x^6 + 720x^10 + 12(90x^12+1092x^14+2772x^16) + 12κ(μx)^18/(1-(μx)^2)`,
`R_non = 108 a_1^6 q_eff^6 Ψ^12 + 3680u^12 q_eff^12 Ψ^23 + u^16 q_eff^16(119040Ψ^31+17920Ψ^30+(62720/9)Ψ^28) + (12/5)(5x)^18/(1-5x)`,
with `q_eff=q_s/(1-F_s)^2`, `Ψ=(1-(2/3)F_s)^-1`, `x=u q_eff Ψ^2`, `κ=123770063698302504051/212480000000000000000`, `μ=20000/4731`, and wrapping `128 F_s T^4 4097 ≤ q_s^{4T}` checked by exact integer arithmetic.

### 3.2 Exact certificates (`tables/g2_certificates.json`, `logs/g2_cert.log`)

| certificate | `β_W` | `F_s` | `q_s` | `x` | total | margin `F_s−total` | exact first `T0` | gap `≥log(63/32)/T0` |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| report crude (reproduced) | `9/20=0.45` | `3/125` | `101/100` | 0.12216599 | 0.001089519 | 2.291e-2 | 924 | 7.331e-4 |
| earlier report `(G2-rest)` row (reproduced) | `539/1000=0.539` | `61/4000` | `1001/1000` | 0.14027887 | 0.014820646 | 4.29354e-4 | 11613 | 5.83311e-5 |
| **NEW** | **`27/50=0.54`** | **`1491/100000`** | **`2001/2000`** | 0.14030156 | **0.014868458** | **4.154e-5** | **24719** | **2.7404e-5** |
| **NEW** | **`2701/5000=0.5402`** | **`1489/100000`** | **`5001/5000`** | 0.14030073 | **0.014866705** | **2.330e-5** | **66755** | **1.0148e-5** |

All exact Fraction comparisons pass: `total ≤ F_s`, `q_s>1`, `5x<1`, `μx<1`, wrapping holds at `T0` and fails at `T0−1`.
**Label:** exact arithmetic and formula evaluation `PROVED` here; the implication `(G2-rest)` at `β_W=0.54, 0.5402` (and hence the earlier report conditional `(M°)` layer for `T≥T0` with lattice gap `T0^{-1}log(63/32)`) is `PROVED-CONDITIONAL` on the same unproved inputs as earlier report: (i) quoted v4 Lemma A37/Prop. A27 tree/sheet identities, (ii) the finite support classification `(FC≤16)` (earlier report enumeration completeness for ≥6-cube fillings is `OPEN`), and (iii) the Lemma-3 map-count gap flagged by earlier report (`PROOF SKETCH WITH GAPS`: `#components K ≤ 3·5^{F−1}` not proved because pairings/monodromies are not counted). It is **not** an unconditional 4D Wilson theorem.
The new rows improve the exact certified endpoint from `0.539` to `0.5402`, essentially approaching the hybrid profile's numerical ceiling `≈0.54035` (previous float max `≈0.5403`; `src/explore_profile.py`, `src/find_push.py`).

### 3.3 Exact hybrid-profile ceiling at `β_0 = 1351/2500 = 0.5404` (`PROVED` arithmetic)

`src/ceiling_proof.py` (`logs/ceiling_proof.log`, `tables/ceiling_5404.json`) proves the following necessary-condition ceiling at `β_0=0.5404`:
Let `u_lo` be the exact Bessel lower endpoint for `u(0.5404)` (`0.1334855339…`), `g(F)=(1-F)(1-(2/3)F)` (positive decreasing on `(0,1)`), `x(F)=u_lo/g(F)^2`, and
`L(F)=48x^6+720x^10+12(90x^12+1092x^14+2772x^16)+12κ(μx)^18/(1-(μx)^2)+(12/5)(5x)^18/(1-5x)`.
For every certificate `F_s∈(0,1)`, `q_s>1`, the hybrid upper bound satisfies `S_emb+R_non ≥ L(F_s)` (positive terms, `x ≥ u_lo/g(F_s)^2`, `a_1≥0` terms dropped). Exact proof:
- `H(F)=L(F)-F` is convex on `(0,1/20]` because every summand of `L` is a positive-coefficient power series in `x` (convex increasing in `x`) and `x(F)=u_lo g(F)^{-2}` is convex increasing (`x''=2u(3g'^2-g g'')g^{-4}>0`; on `(0,1/20]`, `|g'|≥8/5`, so `3g'^2-g g'' ≥ 3(8/5)^2−4/3 = 476/75 > 0`).
- At `F_0=371/25000=0.01484`: exact `H(F_0)=2.428e-5`, `H'(F_0)=-1.744e-4`, so the tangent lower bound `H(F_0)+H'(F_0)(F-F_0)` has minimum over `(0,0.05]` equal to `1.815e-5 > 0` at `F=0.05`; hence `L(F)>F` on `(0,0.05]`.
- `L` is increasing; exact `L(0.05)=0.180597 > 0.1` gives `L(F)>F` on `[0.05,0.10]`; exact `L(0.10)=16.651715 > 1` gives `L(F)>F` on `[0.10, F_max)` where `5x<1`; and exact `g(0.10)^2=0.7056 > 5u_lo=0.66742767` implies for every `F_s ≥ F_max` that `5x(F_s) ≥ 1` so the geometric tail lower bound diverges and the profile cannot certify.

Therefore no `(F_s,q_s)` in the earlier report hybrid profile can pass at `β_0=0.5404` (`PROVED` arithmetic; conditional only on the same earlier report upper-bound formulas). The numeric profile maximum lies in `(0.5402, 0.5404)` (`NUMERICAL`, finer scan suggests `≈0.54035`). The remaining gap to the first-strip endpoint `0.600203` is `≈0.060`, and to crossover `2.2` is a factor `≈4.07`. Reaching further would require exact `F=18,20,22` support counts/activities and/or an all-order growth bound (`μ_growth` observed `≈2.43`, v4 conservative `4.88`; earlier report `CONJECTURE`), or a repaired weighted Lemma-3 count; all `OPEN`.

---

## 4. Relation to report Opening-11 platoon and inherited gaps

At the time of writing, earlier report (S Scout, Opening 11) and platoon slots earlier report are skeleton reports ("IN PROGRESS") in `the working archive/`; no report Opening-11 numbers were available to re-check. This cavalry slot therefore built independent tooling and results from the report baseline (`earlier report`, `earlier report`, `earlier report`, `earlier report`). Items to reconcile when report platoon reports land:
- earlier report/101 plan independent support search through area 14-16 and `(FC≤16)` completeness; our `0.54`/`0.5402` certificates inherit `(FC≤16)` and should be re-labelled unconditionally only if report audit closes it.
- earlier report/101 plan audit of the earlier report Lemma-3 multi-sheet component-count gap; ours inherits that gap; if a repaired weighted tail bound changes the `F≥18` term, the profile ceiling `0.5404` would move.
- earlier report/050 values independently reproduced here: local graph invariants, local polynomial coefficients, KP/refined ceilings, hybrid `0.539` row. earlier report's `β=0.45` row in `g2_cert.log` is the hybrid row (`total=0.001089519`), not the crude earlier report row `0.022002979`; earlier report's crude row is not reproduced in `g2_cert.py` (it is present in earlier report logs). Note our exact `0.539` total/margin/T0 match earlier report printed values.

---

## 5. Claim ledger

| # | Claim | Label | Evidence |
|---:|---|---|---|
| 1 | 78 cube neighbours (60×1, 18×4 links), 1062 edges, degree distribution `{22:12,24:48,34:6,42:12}` | `PROVED` | `logs/local_polymer.log`, `tables/local_graph.json` |
| 2 | Independence polynomial `(1,78,1941,19624,88479,183258,170107,62136,7332)`, total 532,956, α=8, 7332 max sets | `PROVED` | same |
| 3 | 12 maximal link-cliques of size 11; 356 maximal cliques sizes `{3:8,7:96,9:240,11:12}` | `PROVED` | same (new refinement) |
| 4 | Local polynomial has 8 distinct negative real roots, unique smallest root in `(-0.0242,-0.0241)` | `PROVED` (exact Sturm) | `logs/shearer_cert.log`, `tables/shearer_cert.json` |
| 5 | Local-zero crossing `β ∈ [1.9600100, 1.9617942]`; at 2.2 `w_cube/r_* > 1.6529` | `PROVED` (interval Bessel/Sturm) | same |
| 6 | Exact brackets for `β_KP,cube`, `β_KP,cube+low`, `β_Shearer`, `β_uniqueness`, `β_clique surrogate` | `PROVED` exact interval brackets | `logs/shearer_cert.log` |
| 7 | Shearer zero-free cube gas ceiling `β ≤ 1.4043482`; `w_cube(2.2)/w_S ≥ 8.46`; `w_U` ceiling `2.14494 < 2.2` | `PROVED` (Shearer theorem quoted; arithmetic here); tree uniqueness surrogate `QUOTE`/`NUMERICAL` ceiling | `logs/shearer_cert.log` |
| 8 | Refined KP cube ceiling `[1.3990385,1.3990386]` | `PROVED-CONDITIONAL` on finite embedded counts through n=16 (earlier report) | `logs/shearer_cert.log` |
| 9 | earlier report `0.539` row reproduced: total `0.014820646`, margin `4.2935e-4`, `T0=11613`, gap `5.833e-5` | `PROVED` arithmetic (inputs conditional as earlier report) | `logs/g2_cert.log` |
| 10 | New exact `(G2-rest)` hybrid certificates at `β_W=0.54` (`T0=24719`, margin `4.154e-5`) and `β_W=0.5402` (`T0=66755`, margin `2.330e-5`) | exact arithmetic `PROVED`; consequence `PROVED-CONDITIONAL` on v4 tree identities + `(FC≤16)` + Lemma-3 gap | `logs/g2_cert.log`, `tables/g2_certificates.json` |
| 11 | Hybrid profile cannot certify `(G2-rest)` at `β_0=0.5404` for any `F_s∈(0,1)`, `q_s>1` | `PROVED` arithmetic (convexity/tangent certificate) | `logs/ceiling_proof.log`, `tables/ceiling_5404.json` |
| 12 | Numerical hybrid profile max `≈0.54035`; gap to `0.600203` and `2.2` | `NUMERICAL` | `logs`/`src/explore_profile.py`, `src/find_push.py` |
| 13 | `(FC≤16)` completeness for ≥6-cube fillings; Lemma-3 component count `≤3·5^{F−1}`; exact `F=18,20,22` counts; all-order growth `μ_growth≤3`; any actual 4D Wilson improvement | `OPEN` (inherited; earlier report/053) | earlier report §4, earlier report §2 |
| 14 | Crossover `β≈2.2` reached by any local/non-KP/Shearer/clique/hybrid-profile method analyzed here | none; all ceilings `<2.2` (method-scoped) | §§2-3 |

---

## 6. Files, reproducibility, blockers

All paths under `[redacted]/yang-mills/the working archive/earlier report/`:
- `src/local_polymer.py` - exact `Z^4` cube/link graph enumeration, Bron-Kerbosch maximal cliques, bitmask independence polynomial; run `python3 src/local_polymer.py` (~2.5 s). Writes `tables/local_graph.json`.
- `src/shearer_cert.py` - exact Fraction Bessel intervals, root bracketing for KP/refined/Shearer/uniqueness/clique thresholds, exact Sturm sequence for the degree-8 local polynomial, local-zero beta bracket; run `python3 src/shearer_cert.py` (~seconds). Writes `tables/shearer_cert.json`.
- `src/g2_cert.py` - exact earlier report hybrid `(G2-rest)` certificates (`0.45`, `0.539`, new `0.54`, `0.5402`), exact wrapping `T0`; run `python3 src/g2_cert.py` (~25 s). Writes `tables/g2_certificates.json`.
- `src/ceiling_proof.py` - exact convexity/tangent ceiling at `β_0=0.5404`; run `python3 src/ceiling_proof.py` (~0.5 s). Writes `tables/ceiling_5404.json`.
- `src/explore_profile.py`, `src/find_push.py` - float diagnostics for profile ceiling and rational parameter search (`NUMERICAL`).
- `logs/local_polymer.log`, `logs/shearer_cert.log`, `logs/g2_cert.log`, `logs/ceiling_proof.log` - captured passing outputs (`LOCAL GRAPH CHECKS PASS`, `SHEARER CHECKS PASS`, `G2 CERTIFICATES PASS`, `CEILING PROOF PASS`).
- `tables/*.json` - machine-readable exact brackets/certificates.

**Reproduce:** `python3 src/local_polymer.py && python3 src/shearer_cert.py && python3 src/g2_cert.py && python3 src/ceiling_proof.py`.
**Tooling note:** the session's built-in `shell` was intermittently restarted/unavailable; all final logs above were captured after retries and every script exits 0 with the displayed PASS lines. No external network, no raw downloads, no independent workers; all raw fetched material read only as data.
**Open blockers/next steps:** (i) close `(FC≤16)` and Lemma-3 weighted component count to upgrade `PROVED-CONDITIONAL` to unconditional; (ii) compute exact `F=18,20,22` support/activity counts or prove `μ_growth<5` for a better tail; (iii) a nonlocal/non-KP crossover theorem is still required for `β≈2.2`; (iv) earlier report/100/101 platoon reports to reconcile once they land.

## 7. Public submission status

- Curated public candidate submitted via `the release process/submit_public.py --wave report --slot earlier report --theme block` (private inbox only; never edits `the public repository`). See final reply / inbox path for the generated submission directory.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
