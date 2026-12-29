# Structural obstructions to claw-free/matching positivity and sharp degree-only ceiling for the 4D cube polymer gas

## Integrator card

- **Exact claims / labels.**
  1. `PROVED` (exact finite enumeration/arithmetic). The 4D unit-cube link-incidence model has 12 links per cube and 12 cubes per link; a fixed cube `c0` has 78 conflicting neighbours: 60 sharing one link (L) and 18 sharing four links (F). The induced graph `G_78` has 78 vertices, 1062 edges, degree histogram `{22:12, 24:48, 34:6, 42:12}`, edge classes `LL=480, LF=456, FF=126`, shared-link counts `{1:708, 4:354}`, 12 root link-cliques `K_11`, 356 maximal cliques with sizes `{3:8, 7:96, 9:240, 11:12}`, **5,458 unordered triangles**, exact independence polynomial `P_78(w)=1+78w+1941w^2+19624w^3+88479w^4+183258w^5+170107w^6+62136w^7+7332w^8` (532,956 independent sets, `alpha=8`).
  2. `PROVED` / `COUNTEREXAMPLE` (explicit induced obstructions). `G_78` - and therefore the full cube compatibility graph - contains induced `K_{1,3}`, `C_4`, `C_5` and `P_4` on respectively 4, 4, 5 and 4 cubes. Hence the cube incompatibility graph is **not claw-free, not quasi-line, not a line graph, not chordal, not perfect, not a cograph, not bipartite/triangle-free, and not hereditarily real-rooted**. The induced claw's independence polynomial is `1+4w+3w^2+w^3` (`w^3+3w^2+4w+1`), whose discriminant is exactly `-31<0`, so it has one real root in `[-0.317672196279,-0.317672196155]` and a non-real conjugate pair with `|z|^2 in [3.147899035,3.147899036]`. Four cubes is minimal: every connected intersection graph on at most three cubes (`K_1,K_2,P_3,K_3`) has a real-rooted independence polynomial. The structural positivity-class shortcut (claw-free / line-graph / matching / hereditary-real-rooted route) is therefore closed by explicit finite counterexamples, not by absence of a theorem.
  3. `PROVED` (exact finite symmetry computation). The full cube compatibility graph is vertex-transitive (lattice translations and axis permutations), so there is no multi-orbit refinement for the full single-activity gas. The stabilizer of `c0` has order 96 and acts on `G_78` with exactly four orbits, of sizes `6,12,12,48`, which are precisely the degree classes `34,22,42,24` respectively.
  4. `PROVED` / `CEILING` (degree-only method class; imports the standard Weitz max-degree theorem and regular-tree sharpness). For `Delta=78`, the exact regular-tree threshold is `w_tree = (Delta-1)^{Delta-1}/(Delta-2)^Delta = 77^77/76^78 = 0.036001918164431...`, and `w_tree` is the optimal threshold valid for every graph of maximum degree `<=78`. Exact rational Bessel enclosures give `u(2.2) in [0.464479025270,0.464479025270]`, `w_cube(2.2)=4u(2.2)^6 in [0.040165819655187,0.040165819655187]`, hence `w_cube(2.2)/w_tree > 1.115657768`. The exact threshold `beta_tree` (where `w_cube(beta)=w_tree`) lies in a certified rational bracket printing as `[2.144940249228,2.144940249228]`, with exact `2.2-beta_tree > 0.055059751`. Therefore **no criterion whose only graph hypothesis is maximum degree `<=78` can reach crossover `beta=2.2`**; the regular-tree bound is optimal in this entire degree-only class, not merely the largest item in a ladder.
  5. `ERRATUM` (non-load-bearing inherited constant). The `triangles=16,374` printed in earlier report is the edge-common-neighbour incidence count `sum_{uv in E}|N(u) cap N(v)| = 3T`; the number of unordered triangles is `T=5,458`, verified both by direct triple enumeration and by `16374/3`. No earlier report threshold or ceiling depends on this count.
- **Scope:** fixed-coupling 4D SU(2) strong-coupling cube-polymer / hard-core local-graph combinatorics and method ceilings only. No actual 4D SU(2) Wilson weak-coupling theorem, continuum limit, mass gap, or Clay claim. `PROVED`/`COUNTEREXAMPLE` statements are exact finite arithmetic; `CEILING` is scoped to the named degree-only method class. A positive breach by graph-specific/nonlocal methods remains `OPEN`.
- **Key constants:** cube incidence `12 links/cube, 12 cubes/link`; `G_78` degrees `{22:12,24:48,34:6,42:12}`, `T=5,458`; claw discriminant `-31`; stabilizer order `96`, orbit sizes `[6,12,12,48]`; `w_tree=77^77/76^78=0.036001918164431`; `w_cube(2.2) in [0.040165819655187,0.040165819655187]`; ratio `>1.115657768`; `beta_tree` bracket `[2.144940249228,2.144940249228]`; gap `2.2-beta_tree>0.055059751`.
- **Files:** `CLAIM.md`, `REPORT.md`, `src/certify.py` (canonical pure-stdlib exact certificate), `logs/certify.log`, `tables/certificate.json`; diagnostic cross-checks `src/explore.py`, `src/orbits.py`.
- **One-line public summary:** Explicit induced-claw/cycle obstructions kill every claw-free, line-graph, matching-real-rooted, chordal, perfect and cograph positivity shortcut for the 4D cube polymer gas, and exact Bessel arithmetic proves the regular-tree threshold is the optimal sharp ceiling for all degree-78 local methods, stopping `0.05506` below the `beta=2.2` crossover.
- **Opening exploited:** earlier report unfinished structural opening (test whether the 4D cube gas lies in a better hard-core positivity class - claw-free, quasi-line, line graph, matching-type, chordal/perfect, clique/block, multi-orbit - able to bypass the degree-78 local ladder ceiling `2.1449402492<2.2`); plus earlier report/earlier report/earlier report accepted exact local ladder and local-zero reinterpretation.
- **Ledger item moved:** **C09-L2**. Opening -> result -> ledger status change: earlier report structural-class opening (`G_78` polynomial/edge data known; class membership untested) -> exact finite obstruction theorem (induced claw/C4/C5/P4, discriminant `-31`; non-quasi-line; four orbits) + sharp degree-only optimality theorem (`w_tree=77^77/76^78` exact optimal; `w_cube(2.2)>w_tree` by `11.5658%`) + triangle-count erratum -> **C09-L2 structural positivity-class route closed (`COUNTEREXAMPLE`/`PROVED`); local/method no-go sharpened from a numeric ladder maximum to an optimal degree-only ceiling; positive breach of the 0.539-0.60 / crossover region remains OPEN.**

---

## 1. Setting and exact objects

A 3-dimensional unit cube in `Z^4` is a product of three unit intervals and one singleton coordinate, encoded as `(base, missing_axis)`. Two cubes conflict in the strong-coupling cube-polymer gas when they share at least one lattice link (unit edge). The root cube is `c0 = ((0,0,0,0),3)`; `G_78` is the induced conflict graph on the cubes conflicting with `c0`.

`src/certify.py` constructs cubes directly from their 12 links and `cubes_through_link` from all choices of missing axis and interval corners; it does not import any prior code. All comparisons are exact integers or `fractions.Fraction`.

The hard-core cube activity used throughout the C09 local ladder is `w_cube(beta)=4u(beta)^6`, `u=I_2/I_1`. The degree-78 tree threshold is `w_tree=77^77/76^78`. Bessel values are enclosed by rational partial sums with geometric tails (`I_n(x)=sum_m (x/2)^{n+2m}/(m!(m+n)!)`); `u_lo=I_2^lo/I_1^hi`, `u_hi=I_2^hi/I_1^lo`; `w_lo=4u_lo^6`, `w_hi=4u_hi^6`.

## 2. Exact finite graph data and inherited-constant audit

`python3 src/certify.py` (`logs/certify.log`, `tables/certificate.json`) checks:

| Quantity | Certified value |
|---|---|
| links per cube / cubes per link | `12 / 12` |
| neighbours of `c0` | 78 = 60 link-sharing + 18 face-sharing |
| `G_78` edges / shared-link counts | 1062; pairs sharing `{1:708, 4:354}` links |
| neighbour-type edge classes | `LL=480, LF=456, FF=126` |
| degree histogram | `{22:12, 24:48, 34:6, 42:12}` |
| root link-cliques / maximal cliques | 12 `K_11`; 356 maximal cliques, sizes `{3:8, 7:96, 9:240, 11:12}` |
| **unordered triangles** | **5,458** (`16374 = 3*5458` edge-common-neighbour incidences) |
| independence polynomial `P_78` | `1+78w+1941w^2+19624w^3+88479w^4+183258w^5+170107w^6+62136w^7+7332w^8` |
| independent sets / `alpha` | 532,956 / 8 |

**Erratum (earlier report).** earlier report `src/core_local.py` accumulates `tri += popcount(adj[i] & adj[j])` over each unordered edge `i<j` and prints the total as `triangles=16374`. Every unordered triangle is counted once per edge, i.e. three times. Direct enumeration of all `C(78,3)` triples gives `5,458`, and `3*5,458=16,374`. The corrected count is `5,458`; the earlier report thresholds, roots, ceilings and labels are unchanged.

All other inherited `G_78` constants above are independently reproduced.

## 3. Structural obstruction theorem: the better-positivity-class route fails

### Theorem 3.1 (explicit induced obstructions; `PROVED`/`COUNTEREXAMPLE`)

The full cube conflict graph contains `G_78` as the neighbourhood of `c0`; `G_78` contains the following induced subgraphs, with explicit cube witnesses (coordinates `(base; missing_axis)`):

| Obstruction | Cubes (all in `G_78`, hence in the full cube graph) | Killed class(es) |
|---|---|---|
| induced claw `K_{1,3}` | center `((-1,-1,0,0);3)`; leaves `((-1,0,-1,0);3)`, `((-1,0,1,-1);2)`, `((0,-1,0,-1);2)` | claw-free, quasi-line, line graph, matching/Heilmann-Lieb, hereditary real-rooted |
| induced `C_4` | `((-1,-1,0,0);3)`, `((-1,0,-1,0);3)`, `((-1,0,1,-1);2)`, `((-1,1,0,-1);1)` | chordal, block graph, interval graph, strongly chordal |
| induced `C_5` (odd hole) | `((-1,-1,0,0);3)`, `((-1,0,-1,0);3)`, `((-1,0,1,-1);2)`, `((0,0,-1,-1);0)`, `((0,1,0,-1);0)` | perfect graphs |
| induced `P_4` | `((-1,-1,0,0);3)`, `((-1,0,-1,0);3)`, `((-1,0,1,-1);2)`, `((0,0,-1,-1);0)` | cographs |
| triangles / `K_11`/`K_12` | every link-clique; `G_78` has 5,458 triangles | bipartite, triangle-free |

For the full graph itself, the claw also appears directly as center `c0=((0,0,0,0);3)` with leaves `((-1,-1,0,0);3)`, `((-1,1,0,-1);1)`, `((0,0,-1,-1);1)` (the centre conflicts with each leaf; the three leaves are pairwise non-conflicting).

**Claw certificate (`PROVED`).** The induced claw `K_{1,3}` has independence polynomial
`p(w)=1+4w+3w^2+w^3 = w^3+3w^2+4w+1`.
Its cubic discriminant is `a^2b^2-4b^3-4a^3c-27c^2+18abc = 144-256-108-27+216 = -31 < 0`. Hence `p` has one real root `r in [-0.317672196279,-0.317672196155]` and a non-real complex-conjugate pair. Since the product of the roots is `-1`, the pair satisfies `|z|^2 = -1/r in [3.147899035,3.147899036]`. Thus the induced 4-cube block is not real-rooted.

**Minimality (`PROVED`, elementary).** A connected graph on at most 3 vertices is one of `K_1, K_2, P_3, K_3`; their independence polynomials `1+w`, `1+2w`, `1+3w+w^2`, `1+3w` are all real-rooted. Hence four cubes is the minimum support of a non-real-rooted induced cube block.

**Why this closes the opening.** The earlier report structural route asked whether the cube gas could be placed in a sharper positivity class to lift the local criterion past `2.2`. Claw-free graphs are real-rooted by Chudnovsky-Seymour [J. Combin. Theory Ser. B 97 (2007) 350-357, https://doi.org/10.1016/j.jctb.2006.06.001], line graphs give matching polynomials with real negative zeros (Heilmann-Lieb), and chordal/perfect/cograph classes carry their own structural decompositions. Each requires heredity under induced subgraphs (or at least absence of the displayed induced obstruction). The 4-cube claw is an exact finite counterexample already inside the one-cube neighbourhood of the gas; the obstruction is not a proof-artifact.

**Non-quasi-line (`PROVED`).** In a quasi-line graph every vertex neighbourhood is a union of two cliques and therefore has independence number `<=2`. At the claw centre in `G_78`, its three leaves are an independent triple in its neighbourhood (and the same triple lies in `N_full(c0)=G_78`). Hence `G_78` and the full graph are not quasi-line.

## 4. Symmetry and orbit collapse

The full cube graph is vertex-transitive: for any cube `(base,miss)`, translation by `-base` followed by an axis permutation sending `miss` to `3` maps it to `c0`; both operations preserve link intersection. Therefore a single-activity vertex-transitive hard-core gas has no multi-orbit refinement.

For `G_78`, the stabilizer of `c0` consists of the 96 symmetries generated by permutations of the three spanned axes `{0,1,2}` (6 choices), independent sign flips on those axes with unit translation corrections (8 choices), and the sign flip of axis 3 (2 choices). `src/certify.py` verifies all 96 maps preserve `c0` and `G_78`; the orbits on the 78 neighbours are exactly four:

| orbit size | degree in `G_78` | sample cube |
|---:|---:|---|
| 6 | 34 | `((0,-1,0,0);3)` |
| 12 | 22 | `((1,0,1,0);3)` |
| 12 | 42 | `((1,0,0,-1);0)` |
| 48 | 24 | `((-1,1,0,0);1)` |

Thus any type-resolved local profile on the one-cube neighbourhood has at most these four exact types, and the full gas has none. This is a symmetry obstruction to the "multi-orbit rescue" branch of the structural opening; it is not a claim that four-type optimization cannot be numerically useful (that is a separate computational lane).

## 5. Sharp degree-only method no-go

### Theorem 5.1 (optimality of the regular-tree threshold; `PROVED` / `CEILING`)

Let `Delta >= 3` and `lambda_c(Delta) = (Delta-1)^{Delta-1}/(Delta-2)^Delta`.

1. (Weitz, STOC 2006, pp. 140-149, https://doi.org/10.1145/1132516.1132538.) Every graph of maximum degree at most `Delta` has a unique hard-core Gibbs measure for `0 <= lambda < lambda_c(Delta)`.
2. `lambda_c(Delta)` is sharp for the class of all graphs of maximum degree `<=Delta`: on the infinite `Delta`-regular tree the hard-core cavity map `f(x)=lambda/(1+x)^{Delta-1}` satisfies `|f'(x_*)|=1` exactly at `x_*=1/(Delta-2)` and `lambda=x_*(1+x_*)^{Delta-1}=lambda_c(Delta)`; for `lambda>lambda_c(Delta)` the recursion is unstable and the tree has multiple Gibbs measures (standard hard-core phase transition on regular trees).
3. Consequently, any uniqueness criterion whose only graph hypothesis is `max degree <=Delta` cannot guarantee uniqueness beyond `lambda_c(Delta)`.

For the cube gas `Delta=78`, so `lambda_c(78)=77^77/76^78`. Exact rational Bessel enclosures at `beta=2.2` give:

| quantity | exact certified value |
|---|---|
| `u(2.2)=I_2/I_1` | `[0.464479025270, 0.464479025270]` (display) |
| `w_cube(2.2)=4u^6` | `[0.040165819655187, 0.040165819655187]` |
| `w_tree=77^77/76^78` | `0.036001918164431` (exact rational) |
| `w_cube(2.2)/w_tree` | `> 1.115657768` (exact rational in `tables/certificate.json`) |
| `beta_tree` solving `w_cube(beta)=w_tree` | certified rational bracket `[2.144940249228, 2.144940249228]` |
| `2.2 - beta_tree` | `> 0.055059751` |

Hence `w_cube(2.2) > w_tree` and `beta_tree < 2.2` are exact, not numerical impressions. The degree-only method class stops at `beta <= 2.144940249228...`, at least `0.05506` below crossover. This upgrades the earlier report statement "the regular-tree bound is the largest of eight ladders" to: **no degree-only strengthening can remove this gap**. It is not a no-go for graph-specific methods: the cube graph has 5,458 triangles and clique number 11, so it is far from tree-like and a structure-aware criterion may in principle beat `w_tree`; constructing such a criterion or proving a broader graph-specific ceiling remains `OPEN`.

## 6. Consumer bridge and remaining OPEN items

- **Closed / moved items.** C09-L2 structural positivity-class branch: exact induced-claw/C4/C5/P4 obstructions, non-real-rooted 4-cube block, non-quasi-line proof, orbit classification; degree-only local method ceiling sharpened to the exact optimal threshold `77^77/76^78`. Inherited constant erratum: unordered triangles `5,458`, not `16,374`.
- **Not claimed.** No positive breach of the `0.539-0.60` profile window or of `beta=2.2`; no weighted all-order seam/multi-sheet tail (C09-L1); no actual 4D SU(2) Wilson weak-coupling, tuning, continuum, or mass-gap theorem. Those remain `OPEN`.
- **Consumer use.** earlier report/173 can independently replay `src/certify.py`; earlier report/176 may cite the structural obstructions and degree-only sharpness as method-scoped no-gos with the exact scope wall above; the report C09 ledger can replace any "structural class untested" note by the explicit counterexample theorem.

## 7. Reproduction

From the slot directory `the working archive/earlier report/`:

```
python3 src/certify.py
```

Pure Python 3 standard library (`fractions`, `itertools`, `json`, `os`, `math`, `time`); no third-party packages, network, or external data. `logs/certify.log` ends `ALL CERTIFY ASSERTIONS PASS` (runtime about 4.4 s); `tables/certificate.json` stores the machine-readable exact rational brackets and witness coordinates. `src/explore.py` and `src/orbits.py` are earlier diagnostic cross-checks of the same clean-room constructions.

**Final labels.** `PROVED` - exact cube-link/G_78 enumeration, polynomial, edge classes, symmetry orbit computation, triangle erratum, Bessel enclosures; `COUNTEREXAMPLE` - explicit induced claw/C4/C5/P4 obstructions, claw discriminant `-31`, non-quasi-line witness; `PROVED`/`CEILING` - sharp degree-only method no-go (conditional only on the cited standard Weitz/regular-tree theorem); `OPEN` - positive graph-specific breach, weighted multi-sheet tail, actual 4D SU(2) Wilson crossover/mass gap/Clay.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
