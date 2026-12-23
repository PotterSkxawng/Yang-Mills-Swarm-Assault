# report - E3 Exploit-Computation: Opening 11 (R12 non-KP polymer frontier)

**Slot:** report · **Role:** E3 Exploit-Computation · **Opening 11:** R12 non-KP polymer frontier (non-KP cube/polymer refinements, Shearer/clique independence, support search through area 14-16, `(G2-rest)` frontier beyond 0.539 and local ceiling).
**Labels:** `PROVED` (self-contained exact finite arithmetic/computation here), `PROVED-CONDITIONAL` (explicit named inputs), `COUNTEREXAMPLE`/`ERRATUM`, `NUMERICAL`, `OPEN`. No actual 4D SU(2) Wilson theorem or Clay claim is made.

---

## 0. Verdict at a glance

1. **Exact cube graph and independence polynomial independently reproduced (`PROVED`, finite exact).** The 78 link-sharing unit-cube neighbours have 1062 edges, degree distribution `{22:12, 24:48, 34:6, 42:12}`, 12 link-cliques of size 11 (clique counts by size `1,78,1062,5458,14160,21240,19488,11160,3996,900,132,12`; maximum clique among neighbours 11), independence number 8, and exact independence polynomial
   `P_N(w)=1+78w+1941w²+19624w³+88479w⁴+183258w⁵+170107w⁶+62136w⁷+7332w⁸`
   (532,956 independent sets). All eight roots are simple and real negative (exact Sturm isolation); the nearest zero modulus is `0.024190252493511…`, bracketed exactly. At `β_W=2.2`, `w_cube=0.040165819655…` exceeds it by factor `1.660`; `Z_N(w_cube(2.2))=8.786124232388…`.
2. **Shearer/clique degree refinements remain below crossover (`PROVED` algebra + exact brackets).** Sharp rational brackets: cube KP root `β_KP,cube ∈ [1.402595540,1.402595541]`; Shearer root `β_S ∈ [1.404348147,1.404348148]`; 78-regular-tree uniqueness root `β_U ∈ [2.144940249,2.144940250]`; 12-clique-tree surrogate `β_* ∈ [1.948815232,1.948815233]`. Degree-only/clique refinements do not reach `2.2`. For the local graph, `Z_N(w) ≤ (1+13w/2)^12` (clique-partition bound; `16.177` at `w_cube(2.2)`) is valid but weaker than the exact polynomial; it does not itself raise the KP ceiling.
3. **New erratum/correction: report's `(FC≤16)` list misses 26 closed 11-plaquette non-mod-2 supports (`COUNTEREXAMPLE` to the stated completeness; `PROVED` finite enumeration).** Corrected exhaustive search reproduces report's 17 rooted classes and the 26 translation classes at `n=11` (profile `16×deg2 + 4×deg3`, minimal admissible sheet weight `F=12` with pieces `(5,5,1)` and `k=(1,1,2)`). Such odd-link supports are not mod-2 boundaries of cube fillings, so they are absent from report's mod-2 table and from the report hybrid `F=12` rows. By report Lemma 1 (`w_0(K)≤4u^F`) their total contribution is bounded by `T_11=576 u^12 q_eff^11 Ψ^20` (at most 144 rootings through a fixed axis-0/3 link times `4u^12`). At `β=0.539` this is `3.110×10^-8`, reducing the margin only from `4.29354×10^-4` to `4.2932×10^-4` (robust factor `≈1.38×10^4`); the 0.539 certificate survives after correction.
4. **Support search correction extended to area 12 (`PROVED` finite BFS, fixed-root convention):** corrected BFS gives `n=6:2`, `n=10:26`, `n=11:17` rooted classes, `n=12:82` closed classes (40 all-degree-2, 42 one-degree-4 seam; all `min_F=12`), none non-mod-2 at `n=12`. For `n=13-16` exhaustive non-mod-2 classification remains `OPEN` (report's `k≥6`-cube filling caveat also remains `OPEN`).
5. **`(G2-rest)` pushed from 0.539 to 0.5398 and local profile ceiling proved (`PROVED-CONDITIONAL` / `PROVED` profile arithmetic):** with the corrected `n=11` term included, exact rational certificate at `β_W=2699/5000=0.5398`, `F_s=149/10000`, `q_s=1001/1000` gives `x≈0.14031618`, `S_emb+R_non=0.0148993839 ≤ 0.0149` (margin `6.161×10^-7`), `T_0=11606`, `gap ≥ log(63/32)/11606 = 5.8366×10^-5`. The tuple `(β=0.5399, F_s=149/10000, q_s=1001/1000)` fails (margin `-5.32×10^-5`, not a no-go). Exact adaptive rational subdivision proves the whole hybrid profile is infeasible at `β_W=0.5404` (and at `0.541`, `0.542`) for every `F_s∈(0,1)`, `q_s>1`; numerically the `q_s→1` profile maximum is `≈0.54035`. Thus the hybrid profile's exact bracket is `(0.5398, 0.5404)` (method ceiling, not a no-go for non-KP resummations or the crossover `2.2`).
6. **External comparison (from report survey, no new input):** `bharathsrivats/fisher-lorentz-formalization` (Apache-2.0) has Lean 4 machine-checked strong-coupling Wilson area law/exponential clustering for SU(N), d≥2, `4n|β_W|<1`, 664 theorems, zero sorry, axiom gate; its `YMStatement` prototype is explicitly not Clay. No random-cluster/Higman paper gives a 4D weak-coupling input (Potts/plaquette random-cluster analogies only: arXiv:2607.02434, 2507.13503). Published strong-coupling windows (SZZ β_W<1/12, rStation β_W<9/56≈0.161, etc.) are far below our conditional 0.5398 and fixed-spacing only. None changes this opening.

---

## 1. Exact 78-neighbour cube compatibility graph (`PROVED`)

Script: `src/cube_graph.py` → `logs/cube_graph.log`, `tables/cube_graph.json`.

Conventions: a unit 3-cube is `(base∈Z⁴, missing axis a)`; a link is `(vertex, direction)`. A cube has 12 links; a link lies in 12 cubes; two cubes are incompatible iff they share a link. Starting from `C0=((0,0,0,0),0)`:

- **78 distinct neighbours**; intersection sizes with `C0`: `60` specialists sharing 1 link, `18` face-sharing cubes sharing 4 links (`60·1+18·4=132=12·11`).
- **1062 edges** among neighbours; degree distribution `22:12, 24:48, 34:6, 42:12`.
- The 12 link-cliques through the links of `C0` each have 11 neighbours (`12` cliques of size 11); maximum clique among neighbours is 11 (12 including `C0`). Clique counts by size `k=0..11`: `1, 78, 1062, 5458, 14160, 21240, 19488, 11160, 3996, 900, 132, 12`.
- **Independence polynomial** (deletion-contraction with exact integer coefficients, 52,391 memo states; independently reproduced by a second lowest-bit recursion):
  `P_N(w) = 1 + 78w + 1941w² + 19624w³ + 88479w⁴ + 183258w⁵ + 170107w⁶ + 62136w⁷ + 7332w⁸`.
  `α=8`, total independent sets `532,956`.
- This exactly matches report's published coefficients. The clique counts and maximal-clique data are additional exact invariants.

### 1.1 Roots and physical activity (`PROVED` Sturm/interval, `NUMERICAL` display)

Script: `src/thresholds.py` → `logs/thresholds.log`, `tables/thresholds.json`.

Exact rational Sturm sequence isolates all 8 roots; all are distinct, real, negative, simple. Root brackets (70 bisections, width `<3×10^-22`):

```
-4.250917545946, -2.539749778106, -0.761361339748, -0.495271478973,
-0.236287481279, -0.116575467321, -0.050278407361, -0.024190252494
```

Nearest zero modulus `r_min ∈ [0.02419025249351126, 0.02419025249351126]` (rational bracket in `tables/thresholds.json`). At rational `β` with exact Fraction Bessel enclosures:

| `β_W` | `w_cube=4(I_2/I_1)^6` | `Z_N(w_cube)` | `log Z_N` | clique bound `(1+13w/2)^12` |
|---:|---:|---:|---:|---:|
| `7/5=1.4` | `0.0046715613` | `1.4087843803` | `0.34272719` | `1.43183814` |
| `71/50=1.42` | `0.0050254997` | `1.4435579395` | `0.36711086` | `1.47067690` |
| `11/5=2.2` | `0.0401658197` | `8.7861242324` | `2.17317369` | `16.17717487` |

At `2.2`, `w_cube/r_min ≈ 1.660`. `P_N` has all positive coefficients and no positive zero, so positivity of `Z_N` is trivial; the local zero at `-0.02419` is not a lattice singularity theorem but records how far the dilute KP regime is from the physical cube activity at `2.2`.

---

## 2. Shearer / clique independence refinements (`PROVED` brackets)

Script `src/thresholds.py`, exact positive-term Fraction Bessel series + geometric tail; root brackets `[k/10^9,(k+1)/10^9]` verified by exact interval signs.

| threshold | activity | `β_W` bracket | `w/w_KP` |
|---|---:|---:|---:|
| KP cube `78 e w=1` | `w_KP=1/(78e)` | `[1.402595540, 1.402595541]` | `1` |
| Shearer/Scott-Sokal `w_S=77^77/78^78` | `0.004746864429` | `[1.404348147, 1.404348148]` | `1.006458595` |
| 78-reg tree uniqueness `w_U=77^77/76^78` | `0.036001918164` | `[2.144940249, 2.144940250]` | `7.633342075` |
| 12-clique-tree surrogate `w_*=(12/11)^12/121` | `0.023478879146` | `[1.948815232, 1.948815233]` | `4.978132422` |

All four activities lie below `w_cube(2.2)=0.04016582`; only the optimistic tree-uniqueness surrogate comes close (`β_U=2.145<2.2`), and it is not a proved lattice theorem. Shearer changes the cube ceiling by only `+0.00175`. The clique-partition bound `P_N(w) ≤ (1+13w/2)^12` follows because the 12 link-cliques of size 11 cover the 78 neighbours; assigning each neighbour to one clique containing it gives a partition into ≤12 cliques with total size 78, and for any clique-partition sizes `s_i`, `Z ≤ ∏(1+s_i w) ≤ (1+6.5w)^12` by concavity. This is valid for every `w>0`, but at `2.2` it is `16.18` vs exact `8.79`, so it does not sharpen the KP threshold. The exact local graph genuinely gives a much smaller local independent-set partition function than the tree; converting this into a lattice pressure/analyticity gain remains `OPEN` (not done here).

---

## 3. Corrected support search through area 11-12 and missed `F=12` term

Scripts: `src/support_search.py` → `logs/support_search_11.log`, `logs/support_search_12.log`, `logs/closed_n*.json`; `src/n11_classes.py` → `logs/n11_classes.log`, `logs/nonprime_n11.json`; `src/analyze_supports.py` → `logs/analyze_supports.log`.

### 3.1 Search through n=12 (`PROVED` finite BFS)

Corrected pruning `n + ceil(exposed/4) <= N` (removing report's unsound extra `+1`), root plaquette fixed orientation `(0,1)`, translation canonicalization:

| `n` | states | closed | note |
|---:|---:|---:|---|
| 2-5 | 5,25,123,606 | 0 | - |
| 6 | 3000 | 2 | unit cube embeddings |
| 7-9 | 14820,2992*,318* | 0 | *under `N=11` pruning; see logs |
| 10 | 45* (N=11) | 26 | two-cube box |
| 11 | 17* (N=11) | 17 | non-mod-2, 16 deg-2 + 4 deg-3 links, `min_F=12` |
| 12 (N=12 run) | 82 | 82 | 40 all-deg-2 + 42 one-deg-4 seam; all `min_F=12`; 0 non-mod-2 |

(This reproduces report's `N=11` counts `n=10:26, n=11:17` exactly.) For `n=11`, exhaustive cube/box-superset branching recovers **26 translation classes** containing a cube/box (the 17 BFS classes plus 9 other orientations); all have profile 16 deg-2 + 4 deg-3 links, 20 links, `min_F=12` with degree-2 pieces `(5,5,1)` and sheet numbers `(k_A,k_B,k_C)=(1,1,2)`. Axis link totals across the 26 classes are `{axis0:144, axis1:116, axis2:116, axis3:144}` (sum 520 = 26·20). Every `F≤11` assignment forces all `k_p=1` and fails parity at degree-3 links, so no weight `<12` exists.

### 3.2 New `F=12` term absent from earlier working reports (`ERRATUM`/`COUNTEREXAMPLE` to completeness)

report's `z4_mod2_final.json` enumerates mod-2 fillings by ≤5 cubes; those supports have all link degrees even (`2` or `4`). The 26 `n=11` supports have four degree-3 links, are not mod-2 boundaries, and are not in report's rows; report's `(FC≤16)` list explicitly contains only doubled cubes and `n=12,16` mod-2 seams, so it omits them. These are genuine closed connected sheet components at total sheet weight `F=12` (n=11, |L|=20). By report Lemma 1 (`w_0(K)≤4u^F`, valid at these β since `R=β/(4u)≈1.01` and `h_kR^k<1`), the total through-link contribution is bounded by
`T_11 = (#rootings) · 4 u^12 q_eff^11 Ψ^20 ≤ 576 u^12 q_eff^11 Ψ^20`
using max rootings `144` over the four link axes. At `β=0.539`, `F_s=61/4000, q_s=1001/1000`: `T_11=3.11025×10^-8`; the corrected total is `0.01482067672` vs `F_s=0.01525`, margin `4.2932×10^-4` (ratio `≈1.38×10^4`). At `β=0.5398`, the near-threshold certificate has margin `6.16×10^-7` only `≈20×T_11`, so any further missing non-mod-2 low-weight classes would matter there; the robust statement is the corrected `β=0.539` certificate (or `0.534`, margin `4.737×10^-4`).

Independent re-aggregation of all 4,810 report rows (`src/recheck_w21.py`) reproduces their class counts, link sums, `B_exact`/`B_pos_conn` sums, and the audit-flagged embedded counts `N_p(6,10,12,14,16)=(4,60,90,1092,2772)` (vs v4 `80,2728` at 12,16). The `(FC≤16)` input remains conditional on report's finite classification **plus** these 26 classes; exhaustive non-mod-2 exclusion for `n=13-16` and report's `k≥6`-cube filling caveat remain `OPEN`.

---

## 4. `(G2-rest)` beyond 0.539 and exact local ceiling

Scripts: `src/certify.py` → `logs/certify_cert.log`, `logs/ceiling.log`; `src/ceiling.py` → `logs/ceiling_proof.log`; `src/float_scan.py` → `logs/float_scan.log`. All `u=I_2/I_1`, `a_1=I_3/I_1` enclosed by positive-term rational Bessel series + geometric tail; `κ,μ` are the verified Round-2 constants; every pass/fail decision is an exact `Fraction` comparison.

### 4.1 Corrected certificates (`PROVED` arithmetic, `PROVED-CONDITIONAL` on v4 tree identities + revised FC≤16)

Reproducing report's benchmarks without the corrected term matches its numbers (`0.45`, `0.534` margin `4.737e-4`, `0.539` margin `4.2935e-4`, `T_0=11613`). Adding `T_11` (with n11=True):

| `β_W` | `F_s` | `q_s` | total (corrected) | margin | `T_0` | gap lower | status |
|---:|---:|---:|---:|---:|---:|---:|---|
| `267/500=0.534` | `61/4000` | `101/100` | `0.0147762879` | `4.7371e-4` | 911 | `7.4358e-4` | `PROVED-CONDITIONAL`, PASS |
| `539/1000=0.539` | `61/4000` | `1001/1000` | `0.0148206767` | `4.2932e-4` | 11613 | `5.8331e-5` | `PROVED-CONDITIONAL`, PASS |
| `539/1000=0.539` | `3/200` | `1001/1000` | `0.0145735648` | `4.264e-4` | 11608 | `5.8356e-5` | PASS |
| `1079/2000=0.5395` | `3/200` | `1001/1000` | `0.0148386563` | `1.613e-4` | 11608 | `5.8356e-5` | PASS |
| **`2699/5000=0.5398`** | **`149/10000`** | **`1001/1000`** | **`0.0148993839`** | **`6.161e-7`** | **11606** | **`5.8366e-5`** | **PASS (new frontier)** |
| `5399/10000=0.5399` | `149/10000` | `1001/1000` | `0.0149531598` | `-5.316e-5` | 11606 | - | FAIL for this tuple only |

At `β=0.5398`, `x≈0.14031618`, `S_lo≈0.00126008`, `R_lo≈0.01363930` (`T_11=3.125e-8`). For every passing row exact checks hold: `total_hi ≤ F_s`, `q_s>1`, `5x<1`, `μx<1`, and `128·4097·F_s·T^4·q_s^{-4T} ≤ 1` at `T_0` and fails at `T_0-1`.

The 0.5398 certificate rests on the revised `(FC≤16)` input (report mod-2 ≤5-cube table + 26 `n=11` classes + doubled cubes from report), with its small margin; the robust upgraded statement is 0.539 (margin ratio `1.38×10^4`) or 0.5395.

### 4.2 Exact local profile ceiling (`PROVED` for the profile family; `NUMERICAL` maximum)

All terms of the hybrid bound are increasing in `q_s>1` and in `u(β)`; in `F_s` the bound increases too, so for fixed `β` the infimum over `q_s>1` is at `q_s→1`. `src/ceiling.py` proves infeasibility for every `F_s∈(0,1)` by adaptive rational subdivision: on each interval `[a,b]`, check the exact lower bound `total(a)>b` (since `total` is increasing in `F_s`); if not, subdivide by 10 until passed. Because `q_s>1` only increases the bound, this covers all `q_s>1`. Results from `logs/ceiling_proof.log`:

- `β=5403/10000=0.5403`: subdivision does **not** certify (`infeasible=False`), consistent with feasibility near the boundary.
- `β=5404/10000=0.5404`: `infeasible=True` (1390 cells tested).
- `β=541/1000=0.541`: `infeasible=True` (1090 cells).
- `β=271/500=0.542`: `infeasible=True` (1030 cells).

Float scan at `q_s=1` (`logs/float_scan.log`): minimum of `total-F_s` is `-2.90×10^-5` at `β=0.5403` (`F_s≈0.01490`) and `+2.45×10^-5` at `β=0.5404` (`F_s≈0.01484`), placing the numerical boundary at `β≈0.54035` (`NUMERICAL`). Hence the hybrid profile's exact bracket is **`0.5398 < β_profile^* < 0.5404`** (`PROVED` lower by explicit certificate, upper by exact infeasibility at 0.5404), with numerical value `≈0.54036`. This is a hard local ceiling for this entropy profile including the corrected `n=11` term; it is still `0.060` below the first-strip endpoint `0.600203` and factor `≈4.07` below the crossover `2.2`. Pushing further requires exact `F=18,20,22` counts or a sharper all-order growth bound (observed `μ_growth≈2.43`), not constant optimization; `OPEN`.

---

## 5. External context (credit; no new input)

From `the working archive` (snapshot 2026-12-23 04:20Z):

- **bharathsrivats/fisher-lorentz-formalization** (Apache-2.0): Lean 4 machine-checked strong-coupling Wilson area law and exponential clustering for SU(N), every `d≥2`, `4n|β_W|<1`; README reports 664 theorems, zero `sorry`, axiom gate; its `YMStatement`/`YMReview` prototype states it is not the Clay problem. Reusable strong-coupling/area-law Lean template only; no weak-coupling input.
- **Random-cluster / loop gas / Higman**: classical Osterwalder-Seiler (1978) strong-coupling cluster expansion; no Yang-Mills mass-gap theorem from random-cluster or Higman found; only statistical-mechanics analogies (Potts lattice gauge correlations arXiv:2607.02434, generalized cluster algorithms arXiv:2507.13503, plaquette random-cluster model). No input to R12 or `(G2-rest)`.
- **External strong-coupling windows** (Shen-Zhu-Zhu `β_W<1/12`, rStation `#2/#11` `β_W<1/8`, `<9/56`, `#10` `<1/9`, etc.) are fixed-spacing strong-coupling/lsi results far below our conditional 0.5398 and not 4D weak-coupling proofs; no external estimate closes `E/H1/H2/P` or R12. All cited external work remains `CLAIMED`/unverified here; no unlicensed material copied.

---

## 6. Files, reproduction, and OPEN items

**Files in `the working archive`**
- `REPORT.md` (this report)
- `src/cube_graph.py` → `logs/cube_graph.log`, `tables/cube_graph.json`
- `src/thresholds.py` → `logs/thresholds.log`, `tables/thresholds.json`
- `src/support_search.py` → `logs/support_search_11.log`, `logs/support_search_12.log`, `logs/closed_n{6,10,11,12}.json`
- `src/n11_classes.py` → `logs/n11_classes.log`, `logs/nonprime_n11.json`
- `src/analyze_supports.py` → `logs/analyze_supports.log`
- `src/certify.py` → `logs/certify_cert.log`; `src/ceiling.py` → `logs/ceiling.log`, `logs/ceiling_proof.log`; `src/float_scan.py` → `logs/float_scan.log`
- `src/recheck_w21.py` → `logs/recheck_w21.log`

**Reproduction:** from `[redacted]/yang-mills/the working archive` run `python3 src/cube_graph.py`, `python3 src/thresholds.py`, `python3 src/support_search.py 11`, `python3 src/n11_classes.py`, `python3 src/analyze_supports.py`, `python3 src/recheck_w21.py`, `python3 src/certify.py cert`, `python3 src/ceiling.py cert`, `python3 src/ceiling.py ceil`. Pure Python 3 stdlib (`fractions`, `decimal`, `math`, `json`, `collections`, `itertools`); no third-party imports.

**OPEN / blockers**
1. Exhaustive classification of non-mod-2 closed supports at `n=13-16` (and exclusion of `k≥6` cube fillings for mod-2 supports `≤16`) is not complete; `(FC≤16)` remains conditional. The `n=11` 26-class term is now included; the 0.5398 margin is only `≈20×T_11`, so further missing low-weight classes could invalidate 0.5398 while 0.539 remains robust.
2. No proof/refutation of the all-order non-embedded sheet bound beyond the hybrid profile; exact `F=18,20,22` counts and `μ_growth≤3` are open.
3. Local ceiling 0.5404 is for the hybrid entropy profile only; arbitrary non-KP/resummed polymer methods and the crossover `2.2` remain open; quantifier barrier (`β_N→` tuning) unchanged.
4. No actual 4D SU(2) Wilson mass-gap or continuum claim; Clay problem remains `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
