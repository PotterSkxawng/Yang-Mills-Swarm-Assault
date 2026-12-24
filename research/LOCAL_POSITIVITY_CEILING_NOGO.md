# Strong-coupling local positivity ceiling: exact local-method no-go and certified zero-tail profile ceilings

## Integrator card

- **Exact claims / labels.**
  1. `PROVED` (exact finite enumeration + exact rational Sturm/Bessel arithmetic) / `CEILING` (method-scoped): the 78-neighbour unit-cube compatibility graph `G_78` has 78 vertices, 1062 edges, degrees `{22:12, 24:48, 34:6, 42:12}`, 18 face-sharing and 60 link-sharing neighbours, 12 root link-cliques `K_11`, 356 maximal cliques, 16,374 triangles, exact independence polynomial `P_78(w)=1+78w+1941w^2+19624w^3+88479w^4+183258w^5+170107w^6+62136w^7+7332w^8` (532,956 independent sets, `alpha=8`), 8 simple negative roots, nearest modulus `r_min in [0.024190252493099, 0.024190252493554]`. Certifying all eight local criteria gives exact rational brackets `beta_KP=1.40259554009425`, `beta_Shearer=1.40434814743778`, `beta_FP=1.45408614378835`, `beta_Dobrushin=1.71788964660619`, `beta_clique-surrogate=1.94881523229236`, `beta_local-zero in [1.96162046037614, 1.96162046059966]`, `beta_biregular-clique-tree=1.99202768460079`, `beta_tree=2.14494024922831`. Every one is strictly below crossover `beta=2.2`; the largest (`regular-tree uniqueness`, `w_tree=77^77/76^78=0.0360019181644`) stops `0.05505975` below `2.2`. At `beta=2.2`, `w_cube=4u^6=0.040165819655187 > w_tree` (ratio `1.1156578`), `> r_min` (ratio `1.6604134`), and `P_78(w_cube)=8.786124232388>0`. This is a **sharp local/method no-go at crossover** for the full local ladder.
  2. `PROVED` / `COUNTEREXAMPLE`: even the optimistic (and invalid) replacement of the 78-neighbour graph by its 12 link-cliques of size 12 still fails at `2.2`: Shearer with `d=12` has `w=11^11/12^12=0.0319996025467`, `beta in [2.0879919,2.0879920]`; KP with `d=12` has `w=1/(12e)`, `beta in [2.0678444,2.0678445]`; the biregular `(12,12)` clique-tree threshold is `lambda_*=(1/110)(11/10)^11=0.025937424601` (exact instability `|phi'|=1` at `x=1/110`), `beta=1.9920276846`. The clique-12 reduction is also invalid on the actual graph: 456 of 1062 induced edges are not in the 12 root link-cliques, the 18 face-sharing neighbours lie in 4 root cliques each, and `c0` plus the 11 neighbours through one link is a connected `K_12` cluster; hence a Mayer/KP incompatibility neighbourhood has 78 polymers, not 12.
  3. `PROVED` (exact rational interval-subdivision certificates): zero-tail finite-low entropy profiles of the campaign type, with corrected embedded counts `N_p(12,16)=(80,2728)` and quoted `N_p(18,20,22)`, have exact ceiling brackets `[1.096590,1.096630]` (embedded terms only), `[1.093240,1.093280]` (`+` exact `F<=18` cap shells), `[1.083410,1.083440]` (`+` the remaining non-embedded low terms and exact caps12/16/18). At `beta=1.1`, exact zero-tail infeasibility is certified in `33` cells (full low set), `61` (plus caps), `89` (embedded only). **Consequence:** no formal entropy profile of this functional form with any nonnegative tail can reach crossover `2.2` (ceiling at most `1.08344`, a factor `>=2.03` below `2.2`). The first-strip endpoint `0.600203` lies below this ceiling and is *not* ruled out; it remains conditional on a valid weighted multi-sheet tail.
- **Scope:** fixed-coupling 4D SU(2) strong-coupling polymer/sheet combinatorics and local-graph / entropy-profile method ceilings. No actual 4D SU(2) Wilson weak-coupling theorem, continuum limit, mass-gap, or Clay claim. `PROVED`/`COUNTEREXAMPLE` statements below are exact finite arithmetic; `CEILING` statements are scoped to the named method families, not universal no-gos for nonlocal/resummed lattice methods or Wilson.
- **Key constants:** `w_cube(beta)=4u(beta)^6`, `u=I_2/I_1`; `r_min` above; `w_tree=0.0360019181644`; `w_cube(2.2)=0.040165819655187`; `lambda_*=0.025937424601`; ceilings `[1.096590,1.096630]`, `[1.093240,1.093280]`, `[1.083410,1.083440]`; crossover/ceiling `>=2.2/1.08344=2.0306`.
- **Files:** `CLAIM.md`, `REPORT.md`; `src/core_local.py`, `src/clique_tree_local.py`, `src/profile_ceiling.py`; `tables/core_local.json`, `tables/clique_tree.json`, `tables/profile_ceiling.json`; `logs/core_local.log`, `logs/clique_tree.log`, `logs/profile_ceiling.log`.
- **One-line public summary:** Exact local-graph and profile-method ceilings for the 78-neighbour unit-cube polymer gas: every standard local criterion and the zero-tail entropy profile stay strictly below the `beta=2.2` crossover, with certified rational brackets.
- **Opening exploited:** prior C07 campaign's exact 78-neighbour cube-compatibility graph/polynomial and local threshold ladder, parity-profile ceiling machinery, corrected support/cap census, and biregular clique-tree bound.
- **Ledger item moved:** campaign ledger item L2 (local positivity ceiling / sharp local-method no-go). Opening -> result -> ledger status change: prior ladder and finite-low no-go -> exact local ladder no-go at `2.2` + exact zero-tail profile ceiling brackets `<=1.08344` -> **method no-go branch delivered (C09-L2 method ceiling closed; positive breach of the `0.539-0.60` region / crossover remains OPEN)**.

---

## 1. Setting and exact objects

For the 4D SU(2) strong-coupling surface-polymer expansion, a single unit cube (six plaquettes, 12 links) has activity majorant `w_cube(beta)=4u(beta)^6` with `u(beta)=I_2(beta)/I_1(beta)`. The unit-cube compatibility graph is vertex-transitive of degree 78; the neighbourhood of a fixed cube `c0` is the 78-vertex induced graph `G_78` on the cubes sharing at least one link with `c0`. Two cubes are incompatible if they share a link. Local cluster-expansion / hard-core / polymer criteria reduce to conditions on `G_78` and `w_cube`.

All Bessel values are enclosed in exact rational arithmetic: `I_n(x)=sum_{m>=0} (x/2)^{n+2m}/(m!(m+n)!)` is truncated after `M` positive terms with the remaining geometric tail bounded using `q=(x/2)^2/((M+1)(M+n+1))<1`. For `u` we use `[I_2^lo/I_1^hi, I_2^hi/I_1^lo]` and `w_cube^lo=4(u^lo)^6`, `w_cube^hi=4(u^hi)^6`. Since `w_cube(beta)` is strictly increasing (monotone likelihood ratio of `I_2/I_1`), exact bisection produces rational brackets `beta_lo<beta_*<beta_hi` with `w_hi(beta_lo)<w_*<w_lo(beta_hi)`. Every comparison is between exact `Fraction`/integers; floats appear only for display.

## 2. Independent exact re-enumeration of `G_78`

Fresh pure-stdlib enumeration (`src/core_local.py`) from lattice cubes `(base, missing-axis)` in `Z^4` gives:

| Quantity | Certified value |
|---|---|
| neighbours through a fixed cube | 78 (60 share 1 link, 18 face-sharing share 4 links) |
| induced edges in `G_78` | 1062 |
| degree histogram | `{22:12, 24:48, 34:6, 42:12}` |
| edge types (F=18 face-sharing, L=60 link-sharing) | `LL=480, FL=456, FF=126` |
| root link-cliques | 12 cliques `K_11` (one per link of `c0`) |
| maximal cliques | 356; sizes `{3:8, 7:96, 9:240, 11:12}` |
| triangles | 16,374 |
| independence polynomial | `1+78w+1941w^2+19624w^3+88479w^4+183258w^5+170107w^6+62136w^7+7332w^8` |
| independent sets / `alpha` | 532,956 / 8 |
| roots of `P_78` (Sturm, squarefree) | 8 simple negative real roots; moduli `0.0241902524933, 0.0502784073612, 0.116575467321, 0.236287481280, 0.495271478974, 0.761361339744, 2.53974977810, 4.25091754595` |
| nearest modulus `r_min` | `[0.024190252493099, 0.024190252493554]` (rational Sturm bracket, width `4.55e-13`) |

These agree with the inherited values to all displayed digits. The Sturm chain has degrees `[8,7,6,5,4,3,2,1,0]`, proving squarefreeness and that all eight roots are simple and negative (no complex root can be nearer than `r_min`).

## 3. Sharp local / method no-go ladder

Exact activity thresholds and certified `beta` brackets (`src/core_local.py`, `src/clique_tree_local.py`):

| Local criterion | activity threshold `w_*` | certified `beta` bracket | at `beta=2.2` |
|---|---:|---:|---|
| cube KP (`78 e w=1`) | `1/(78e)=0.0047164030919` | `1.40259554009425` | `w/w_*=8.516` |
| Shearer (`d=78`) | `77^77/78^78=0.0047468644293` | `1.40434814743778` | `8.462` |
| Fernandez-Procacci neighbourhood | `R_FP=0.00567454524698` | `1.45408614378835` | `7.078` |
| Dobrushin (`1/77`) | `0.0129870129870` | `1.71788964660619` | `3.093` |
| clique-tree surrogate `(12/11)^12/121` | `0.0234788791456` | `1.94881523229236` | `1.711` |
| exact local-zero (`r_min`) | `[0.024190252493099, 0.024190252493554]` | `[1.96162046037614, 1.96162046059966]` | `1.660` |
| biregular `(12,12)` clique-tree `(1/110)(11/10)^11` | `0.025937424601` | `1.99202768460079` | `1.549` |
| regular-tree uniqueness `77^77/76^78` | `0.0360019181644` | `2.14494024922831` | `1.116` |

The biregular clique-tree value is derived from the universal cover of the cube-link incidence hypergraph: cavity map `phi(x)=lambda/(1+11x)^11`; at `x=1/110`, `lambda=x(1+11x)^11=(1/110)(11/10)^11`, and `|phi'(x)|=121 lambda/(1+11x)^12=1` exactly (exact rational identity checked). Note the prior local ladder quoted in the C07 dossier listed the crude `1.948815` clique surrogate; the sharper biregular value `1.9920276846` belongs in the ladder and is still `<2.2`.

**Crossover failure (`PROVED`, exact).** At rational `beta=22/10`, exact Bessel intervals give
`w_cube(2.2) in [0.040165819655187, 0.040165819655187]`, hence
`w_cube(2.2) > w_tree` with ratio `>=1.11565777`, `w_cube(2.2) > r_min` with ratio `>=1.66041341`, `w_cube(2.2) > lambda_*` with ratio `>=1.54856622`, and `P_78(w_cube(2.2)) in [8.786124232388, 8.786124232388] > 0`. Therefore **all eight local criteria fail at crossover**: the best of them stops at `beta <= 2.14494024922831 < 2.2`, a strict gap `0.05505975`. This sharpens the method no-go with exact rational comparisons and the corrected ladder maximum.

**Optimistic clique-12 repair still fails (`PROVED`).** Even if one grants the invalid replacement of degree `78` by the 12 root link-cliques (one cube per link), the resulting thresholds are `beta_Shearer12 in [2.0879919,2.0879920]` (`w=11^11/12^12=0.0319996025467`) and `beta_KP12 in [2.0678444,2.0678445]` (`w≈1/(12e)=0.03065662`); both are `<2.2`, and at `2.2` `w_cube/w_Shearer12 >= 1.25519745`. So no clique-12 local positivity repair reaches crossover even under its most optimistic reading.

**Why the clique-12 reduction is invalid (`COUNTEREXAMPLE`).** (i) The 12 root link-cliques cover only part of `G_78`: the edge-type counts show 480 `LL` + 126 `FF` = 606 cliques-covered edges and 456 `FL` edges coming from links outside the 12 links of `c0`. (ii) Each of the 18 face-sharing neighbours shares 4 root links and therefore lies in 4 of the 12 cliques; at most one occupied cube per link does not cap the number of occupied neighbours at 12 in the way a degree-12 Shearer argument needs. (iii) The set `{c0}` union the 11 neighbours through a single link of `c0` is a connected `K_12` in the infinite compatibility graph (`c0` and all 11 share that link; the 11 pairwise share it). Mayer/KP clusters are connected sets of polymers, not independent configurations; all 78 neighbours remain incompatible polymers in the cluster expansion. Thus the clique-12 analogy is a heuristic, not a valid criterion, and even its optimistic thresholds stop below `2.2`.

## 4. Exact zero-tail finite-low profile ceilings

The formal entropy profile of the campaign is
`S(x)+R_low(x) <= F_s`, with `F_s in (0,1)`, `q_s>1`,
`q_eff=q_s(1-F_s)^{-2}`, `Psi=(1-(2/3)F_s)^{-1}`, `x=u q_eff Psi^2 = u q_s/g(F_s)^2`,
`g(F)=(1-F)(1-(2/3)F)` decreasing, and `S(x)=12 sum_{n in {6,10,12,14,16,18,20,22}} N_p(n) x^n` using corrected `N_p(12,16)=(80,2728)` and quoted `N_p(18,20,22)=(23508,80480,551408)`. `R_low` adds the exact cap shells `R_caps12=(5200/3)a_1 u^10 q_eff^11 Psi^20`, `R_caps16=(538720/9)a_1 u^14 q_eff^15 Psi^28`, `R_caps18=a_1 u^16 q_eff^17[(670784/9)Psi^32+(8467712/27)Psi^31+(1011200/27)Psi^30]`, and (for the full low set) the remaining non-embedded terms `108 a_1^6 q_eff^6 Psi^12 + 3680 u^12 q_eff^12 Psi^23 + u^16 q_eff^16(119040 Psi^31 + 17920 Psi^30 + (62720/9) Psi^28)`. Setting every tail term to zero is the most optimistic case for the profile method: any nonzero nonnegative multi-sheet tail only increases the left side.

Exact interval proof (`src/profile_ceiling.py`): on an interval `[a,b]` for `F_s`, `F_s>=a`, `q_s>1`, `u>=u_lo`, `a_1>=a1_lo`, monotonicity gives the lower bound evaluated at `F=a`, `q_s=1` with lower Bessel ends (since `x>=u_lo/g(a)^2`, `Psi>=1/(1-2a/3)`, `q_eff>=1/(1-a)^2`). If this lower bound exceeds `b`, no `F_s in [a,b]` is feasible. Bisection terminates with exact rational certificates. Feasibility below the ceiling is certified by a rational witness `(beta,F_s,q_s)` with the upper bound using `u_hi,a1_hi`.

| zero-tail finite-low variant | exact feasible witness (below) | exact infeasible at (above) | certified ceiling bracket |
|---|---|---|---|
| embedded terms only (`S`, F<=22) | `beta=1.096590`, `F_s=429/10000`, `q_s=100001/100000`, total/F_s `=0.999945030` | `beta=1.096630`, 1159 cells | **`[1.096590, 1.096630]`** |
| `+` exact caps12/16/18 | `beta=1.093240`, `F_s=53/1250`, `q_s=100001/100000`, total/F_s `=0.999943928` | `beta=1.093280`, 1143 cells | **`[1.093240, 1.093280]`** |
| `+` full low part (caps + non-embedded `R_low`) | `beta=1.083410`, `F_s=511/12500`, `q_s=100001/100000`, total/F_s `=0.999998375` | `beta=1.083440`, 1119 cells | **`[1.083410, 1.083440]`** |

At `beta=11/10=1.1`, exact zero-tail infeasibility is certified for all three variants (`33`, `61`, `89` cells respectively). The full-low bracket `[1.083410,1.083440]` turns the earlier numerical value `1.08457` (computed with a different low-term/count set) into an exact rational ceiling for the corrected data; both agree that the ceiling is near `1.083-1.085`.

**Consequence (`PROVED` arithmetic / `CEILING` method).** Any entropy profile of this form, even with the full exact low part through `F<=22`/caps and an arbitrary nonnegative multi-sheet tail, is infeasible for every `beta >= 1.08344 > 1.08341...`. It cannot reach crossover `2.2`: `2.2/1.08344 = 2.0306`. In particular no refinement of this profile functional can break the `0.539-0.60` region all the way to crossover by a tail count alone; at `0.600203` the ceiling is not contradicted, so that endpoint remains conditional on a valid weighted multi-sheet tail (the local/profile method does not supply one).

## 5. Reproduction and checks

From the report directory:
- `python3 src/core_local.py` -> `tables/core_local.json`, `logs/core_local.log` (`ALL CORE ASSERTIONS PASS`; graph, cliques, `P_78`, Sturm roots, all local thresholds, exact crossover inequalities).
- `python3 src/clique_tree_local.py` -> `tables/clique_tree.json`, `logs/clique_tree.log` (`ALL CLIQUE-TREE ASSERTIONS PASS`; exact biregular instability, clique surrogate, optimistic clique-12 bounds).
- `python3 src/profile_ceiling.py` -> `tables/profile_ceiling.json`, `logs/profile_ceiling.log` (`ALL PROFILE ASSERTIONS PASS`; three ceiling brackets, witnesses, cell counts, `beta=1.1` certificates).

All three scripts are pure Python 3 stdlib, deterministic, with exact `Fraction`/integer decisions and outward Bessel enclosures; no external data or network. Inherited constants checked and reproduced: `G_78` edges/degrees/polynomial/roots, `r_min`, KP/Shearer/FP/Dobrushin/local-zero/tree brackets, `w_cube(2.2)`, `P_78(w(2.2))`, and corrected `N_p(12,16)`. The one inherited-ladder omission corrected here is the biregular clique-tree threshold `1.9920276846` (sharper than the `1.948815` surrogate); it still stays below `2.2` and does not change the no-go conclusion.

## 6. Consumer bridge and remaining OPEN items

- **What this closes:** for the named local polynomials/activities on the 78-neighbour cube graph, all standard local positivity criteria (`KP`, `Shearer`, `Fernandez-Procacci`, `Dobrushin`, both clique-tree bounds, exact local zero-free radius, regular-tree uniqueness) fail at crossover `2.2` with exact rational witnesses; the zero-tail finite-low profile family has exact ceiling `<=1.08344`. This is a sharp local/method no-go, not a positive breach of the `0.539-0.60` ceiling.
- **What remains OPEN:** a positive breach of the local positivity ceiling (a valid criterion using additional lattice/correlation structure, e.g. multi-orbit or nonlocal resummation, exceeding `w_cube(2.2)=0.0401658` or another route past the profile ceiling); the weighted all-order seam/multi-sheet tail; `(FC<=16)`/`S24` completeness; and every actual 4D SU(2) Wilson weak-coupling, tuning, continuum, mass-gap, or Clay statement.

**Final labels:** exact graph/Sturm/polynomial data, local threshold brackets, crossover inequalities, biregular clique-tree instability, optimistic clique-12 bounds, clique-12 counterexample, and all zero-tail profile ceiling/witness certificates are `PROVED` (finite exact arithmetic) / `CEILING` (method-scoped); the negative local/ profile conclusions are sharp method no-gos only; a positive breach, weighted multi-sheet tail, first-strip `0.600203` closure, and all actual 4D SU(2) Wilson targets remain `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
