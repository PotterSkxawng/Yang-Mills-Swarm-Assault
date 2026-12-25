# Exact obstructions to type-resolved and shortcut local-positivity breach routes at the 78-cube conflict graph

## Integrator card

- **Exact claims / labels.**
  1. `PROVED` (exact finite enumeration, pure integer/rational arithmetic): the Z^4 unit-cube conflict graph Gamma (vertices are unit 3-cubes; adjacent iff they share at least one lattice link) is 78-regular. The induced graph G_78 on the 78 neighbours of a fixed cube c0 has 78 vertices, 1062 edges, degrees `{22:12, 24:48, 34:6, 42:12}`. For every cube c in G_78 the full degree is 78; the number of its neighbours outside `G_78 union {c0}` is `77 - deg_G78(c)` with distribution `{55:12, 53:48, 43:6, 35:12}`. Explicit witness: `c = ((-1,-1,0,0),3)` has induced degree 22 in G_78 and 55 neighbours outside `G_78 union {c0}` (e.g. `((-2,-2,0,0),3)`).
  2. `PROVED` / `COUNTEREXAMPLE` to a claw-free breach route: Gamma has exactly **19,624** induced claws `K_{1,3}` centered at every cube (`i_3(G_78)=19624`; by vertex transitivity of Gamma the count is independent of the cube). Explicit witness centered at cube index 0 of G_78: cubes `((-1,-1,0,0),3)`, `((-1,0,-1,0),3)`, `((-1,0,1,-1),2)`, `((0,-1,0,-1),2)`. Hence Gamma is not claw-free, not a line graph, and not quasi-line; matching-polynomial / Heilmann-Lieb / claw-free real-rootedness arguments cannot be applied to the cube-packing hard-core gas at crossover.
  3. `PROVED` / `OBSTRUCTION` (type-resolved branching and tree-graph route): for a directed edge `u -> v` in Gamma, classify the edge by the number `t` of shared lattice links (`t=1` link-sharing or `t=4` face-sharing). The exact two-type nonbacktracking transition matrix is
     `M = [[59, 18], [60, 17]]`
     (rows incoming type 1/4; columns outgoing type 1/4). Both row sums are 77; `trace M=76`, `det M=-77`, so the eigenvalues are exactly `77` and `-1`, and the Perron root is `77 = 78 - 1`. Therefore any type-lumped or stabilizer-orbit-lumped nonbacktracking / universal-cover branching majorant has Perron root 77, identical to the scalar 78-regular tree, and cannot beat the Delta=78 tree-uniqueness activity `w_U = 77^77/76^78`: certified bracket `beta_U in [2.144940, 2.144941] < 2.2`. This closes the type-resolved branching/tree-graph lift as a no-go.
  4. `PROVED` / `COUNTEREXAMPLE` (max-degree-42 shortcut): applying the regular-tree uniqueness formula to the induced graph G_78 (max degree 42) would give `w_42 = 41^41/40^42 = 0.0688047608587...`, certified bracket `beta_42 in [2.506556, 2.506557] > 2.2`; at `beta=2.2`, `w_cube in [0.0401658196551868, 0.0401658196551868]` satisfies `w_42 > w_cube` and `w_cube > w_U` (ratio `> 1.115658`). The shortcut is invalid: every cube has 78 neighbours, not 42; G_78 is only the radius-1 induced neighbourhood and misses 35-55 neighbours per vertex.
  5. `PROVED` (self-intersection deficit): the radius-2 ball around c0 contains exactly 831 cubes: c0, 78 at distance 1, and 752 distinct cubes at distance 2, versus 6006 nonbacktracking length-2 paths (`78*77`), a collision ratio `6006/752 = 7.9867...`. Thus nonbacktracking/universal-cover data overcounts distinct distance-2 cubes by about 8x; any genuine improvement over the tree threshold must use self-intersection (true self-avoiding-walk) information, not only edge types or the universal cover.
- **Scope:** exact finite graph/combinatorics of the Z^4 unit-cube conflict graph and method-scoped obstructions for named local/type-resolved/shortcut routes. These results are NOT a proof about actual 4D SU(2) Wilson, not a positive breach of the 0.539-0.60 profile ceiling, and not a crossover/mass-gap/continuum/Clay theorem. Actual Wilson through crossover and all positive breaches remain `OPEN`.
- **Constants:** 78-regular; G_78 edges 1062, degrees `{22:12,24:48,34:6,42:12}`; outside-neighbour distribution `{55:12,53:48,43:6,35:12}`; induced claws per cube 19,624; transition matrix `[[59,18],[60,17]]`, eigenvalues `77,-1`; `w_U=77^77/76^78=0.0360019181644313`, `beta_U in [2.144940,2.144941]`; invalid `w_42=41^41/40^42=0.0688047608587431`, `beta_42 in [2.506556,2.506557]`; radius-2 ball 831 (752 distance-2), 6006 nonbacktracking paths.
- **Artifacts:** `src/obstructions.py` (reproducible pure stdlib exact checker), `tables/obstructions.json`, `logs/obstructions.log` (`ALL OBSTRUCTION ASSERTIONS PASS`).
- **One-line public summary:** Exact finite-graph certificates show the cube conflict graph has 19,624 induced claws per cube (killing claw-free/matching routes), that its two-type nonbacktracking matrix has Perron root 77 (so type-resolved branching cannot beat the tree threshold 2.14494 < 2.2), and that the tempting degree-42 shortcut is invalid because the lattice graph is 78-regular.
- **Opening exploited:** the prior exact local-method ladder on the 78-neighbour cube graph (regular-tree uniqueness threshold `77^77/76^78`, `beta=2.144940249...<2.2`), the unfinished type-resolved branching/tree-graph lift recorded in the previous campaign, the `local-zero` re-centering clarification (origin Taylor radius versus positive-axis analyticity), and the explicit open item asking whether an overlap-aware hard-core/cluster criterion can certify positivity at `w_cube(2.2)=0.0401658...`.
- **Ledger item moved:** C09-L2 (sharp local/method no-go). The standard seven-criterion local ladder was already certified below 2.2; this report closes the remaining type-resolved branching and local-graph-degree shortcut routes by exact obstruction/counterexample and quantifies the self-intersection deficit. Status: method no-go strengthened (`PROVED` finite exact obstructions); a positive breach of the ceiling or crossover remains `OPEN`.

---

## 1. Setting and exact objects

Let Gamma be the graph whose vertices are unit 3-cubes `(base, missing-axis)` in Z^4 (a cube is the 3-dimensional cell spanned by the three axes other than `missing-axis`), with two cubes adjacent iff their sets of 12 lattice links intersect (equivalently, the cubes share a lattice link). Two cube polymers are incompatible in the hard-core majorant precisely when they share a link. Gamma is vertex-transitive under lattice isometries, so every cube has the same degree; the computation below verifies this degree is 78.

For a fixed cube `c0 = ((0,0,0,0),3)`, the induced graph on its 78 neighbours is denoted G_78. A cube `c` sharing a link with c0 shares either 4 links with c0 (18 face-sharing cubes) or 1 link (60 link-sharing cubes). The induced graph G_78 has 1062 edges and degree histogram `{22:12, 24:48, 34:6, 42:12}`.

The local hard-core ladder evaluates `w_cube(beta) = 4 u(beta)^6`, `u = I_2(beta)/I_1(beta)`, against activity thresholds of criteria applied to the cube conflict graph. The best standard local threshold is the Delta=78 regular-tree uniqueness activity `w_U = 77^77/76^78`, at coupling `beta_U = 2.144940249... < 2.2`. The question addressed here is whether remaining structural/local routes can lift this ceiling past the crossover `beta=2.2` (`w_cube(2.2)=0.040165819655...`).

## 2. Exact certificates

All decisions below use exact `int`/`Fraction` arithmetic. Bessel values are enclosed by truncating the positive series `I_n(x)=sum_m (x/2)^{n+2m}/(m!(m+n)!)` after `M=26` terms with a geometric tail bound; `w_cube^lo=4(u^lo)^6`, `w_cube^hi=4(u^hi)^6`.

### 2.1 Full 78-regularity versus the degree-42 shortcut (`PROVED`, `COUNTEREXAMPLE`)

Enumerating all cubes through each of the 12 links of a cube gives exactly 78 distinct neighbours (`12*11` incidences corrected for the 18 cubes sharing 4 links each: `4*18 + 1*60 = 132 = 12*11`). For every one of the 78 neighbours `c` of c0, direct enumeration of all cubes through the 12 links of `c` gives exactly 78 distinct neighbours. Since c0 is one of them and `deg_G78(c)` are the others inside G_78, the number of neighbours outside `G_78 union {c0}` is `78 - 1 - deg_G78(c) = 77 - deg_G78(c)`. The exact distribution is `{55:12, 53:48, 43:6, 35:12}`.

The induced graph G_78 has maximum degree 42, and a naive application of the Delta-regular tree activity formula with Delta=42 would give
`w_42 = (42-1)^{42-1}/(42-2)^{42} = 41^41/40^42 = 0.0688047608587431...`,
whose exact Bessel bracket is `beta_42 in [2.506556, 2.506557] > 2.2`. Since `w_cube(2.2) in [0.0401658196551868, 0.0401658196551868] < w_42`, this shortcut would falsely "certify" the cube gas past crossover. It is invalid because the theorem's hypothesis is a bound on the maximum degree of the whole graph Gamma, where every cube has 78 neighbours, including the 35-55 missing neighbours per vertex of G_78. Explicit witness: `c=((-1,-1,0,0),3)` has degree 22 in G_78 (23 including c0) and 55 further neighbours, e.g. `((-2,-2,0,0),3)`.

By contrast, the valid Delta=78 threshold is `w_U=77^77/76^78=0.0360019181644313...` with exact bracket
`beta_U in [2.144940, 2.144941] < 2.2`, and at `beta=2.2`, `w_cube/w_U > 1.115658`.

### 2.2 Non-claw-free structure (`PROVED`, `COUNTEREXAMPLE`)

In G_78 the number of independent triples equals the coefficient of `w^3` in its independence polynomial, `i_3(G_78)=19624`. An independent triple `{a,b,c}` in G_78 together with the center c0 is an induced claw in Gamma (c0 is adjacent to a,b,c; a,b,c are pairwise nonadjacent). Since Gamma is vertex-transitive, every cube is the center of exactly 19,624 induced claws. An explicit witness (indices in the sorted G_78) is `(0; 1, 7, 15)` with cubes
`((-1,-1,0,0),3)`, `((-1,0,-1,0),3)`, `((-1,0,1,-1),2)`, `((0,-1,0,-1),2)`.

Consequences: Gamma is not claw-free, hence not a line graph and not quasi-line. The Heilmann-Lieb matching-polynomial theorem (real negative zeros for line graphs / matching polynomials) and claw-free real-rooted independence-polynomial results therefore do not apply. This blocks the route of proving positive-axis analyticity of the hard-core pressure at `w_cube(2.2)` via real-rootedness of the full cube conflict graph. (Independently, the finite 2^4-torus cube graph has a non-real conjugate pair of independence-polynomial roots, corroborating that no global real-rootedness holds.)

### 2.3 Type-resolved branching obstruction (`PROVED`, `OBSTRUCTION`)

For a directed edge `u -> v` in Gamma, let its type be the number of lattice links shared by u and v: type 1 (link-sharing) or type 4 (face-sharing). Starting from c0 and its 78 neighbours, direct enumeration of all continuations `v -> w` with `w != c0` gives:

- incoming type 1: 59 outgoing type-1 and 18 outgoing type-4 edges;
- incoming type 4: 60 outgoing type-1 and 17 outgoing type-4 edges.

Thus the lumped nonbacktracking transition matrix is `M = [[59,18],[60,17]]`. Both rows sum to 77. Its trace is 76 and determinant `59*17 - 18*60 = 1003 - 1080 = -77`; its characteristic polynomial is `lambda^2 - 76 lambda - 77 = (lambda-77)(lambda+1)`, so the eigenvalues are exactly `77` and `-1`. Equivalently, the full nonbacktracking matrix on Gamma has the constant vector on directed edges as eigenvector with eigenvalue `78-1=77`.

Interpretation: a type-resolved or stabilizer-orbit-resolved branching / tree-graph criterion majorizes clusters by the growth of nonbacktracking walks (the universal cover) with type-dependent weights. Because the Perron root is still 77, the optimal such majorant has exactly the same branching factor as the scalar 78-regular tree and yields the same activity threshold `w_U=77^77/76^78`, hence at most `beta_U < 2.2`. Edge types and orbit lumping alone cannot lift the local ceiling; an improvement must use genuine vertex self-intersections (information beyond the universal cover).

### 2.4 Self-intersection deficit at radius 2 (`PROVED`)

Let B_2(c0) be the set of cubes at graph distance at most 2 from c0. Enumerating c0, its 78 neighbours, and all neighbours of those 78 cubes gives `|B_2(c0)| = 831`. Subtracting c0 and its 78 neighbours leaves exactly `752` distinct cubes at distance 2. The nonbacktracking walk count of length 2 from c0 is `78*77 = 6006`, so the nonbacktracking tree overcounts distinct distance-2 cubes by `6006/752 = 7.9867...`.

This quantifies both why the universal-cover bound is loose and what a successful overlap-aware criterion must capture: the 7.99x collision deficit from cubes reachable by many distinct link/face paths. Proving a positive criterion at `beta=2.2` therefore requires controlling self-avoiding cube trees/clusters, not merely nonbacktracking growth or edge types.

## 3. Relation to C09-L2 and remaining open items

- **What is now closed (method no-go):** the standard local ladder was already certified to stop at `beta_U=2.144940249... < 2.2`; additionally, (i) type-resolved / orbit-lumped branching and tree-graph criteria cannot exceed the same 77-branching threshold (exact Perron root 77), (ii) the tempting degree-42 shortcut from G_78 is a certified invalid inference (full graph is 78-regular), (iii) the claw-free / matching-polynomial / line-graph real-rootedness route is refuted by 19,624 induced claws per cube.
- **What remains `OPEN`:** a positive breach of the local positivity ceiling and the 0.539-0.60 profile ceiling; a self-avoidance/overlap-aware hard-core criterion using the exact 752-vs-6006 collision structure; a valid weighted all-order seam/multi-sheet tail; finite-shell completeness beyond the computed sectors; and every actual 4D SU(2) Wilson weak-coupling, crossover, continuum, mass-gap or Clay statement.
- **Scope discipline:** None of the finite graph facts above is an actual-Wilson theorem. The finite 78-regular graph and G_78 are local compatibility graphs for the cube-packing hard-core majorant; crossing `beta=2.2` in this model would still not automatically prove actual-Wilson crossover or mass gap.

## 4. Reproduction

From the artifact directory:

```
python3 src/obstructions.py
```

It rebuilds Gamma and G_78 from lattice definitions (no imported sibling code), verifies 78-regularity, the outside-neighbour distribution, the explicit claw and `i_3=19624`, the edge-type transition matrix and eigenvalues, the radius-2 ball and collision ratio, and certifies the exact Bessel brackets for `w_U` and `w_42`. Output is written to `logs/obstructions.log` and `tables/obstructions.json`; the run ends with `ALL OBSTRUCTION ASSERTIONS PASS` (pure Python 3 stdlib, exact `Fraction`/integer decisions; floats only for display and bracketing seeds, with exact rational endpoint verification).

**Final labels:** exact finite graph counts, claw count, type-transition matrix/eigenvalues, radius-2 counts, and rational Bessel brackets are `PROVED`; the invalidity of the degree-42 shortcut and of claw-free/matching-root routes is `COUNTEREXAMPLE` / `OBSTRUCTION`; type-resolved branching and nonbacktracking universal-cover lifts are `CEILING` (method-scoped no-go) below 2.2; a positive breach, profile/shell/tail closure, and all actual 4D SU(2) Wilson targets are `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
