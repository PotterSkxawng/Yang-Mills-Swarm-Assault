# Consumer-DAG v2 for the exact series, Borel/Stokes and legal-torus results to actual-Wilson H2, O4c and Wall-I/II

## Integrator card

- **Exact claims / labels:**
  1. `PROVED` (finite graph/DAG theorem; pure-stdlib exact audit, 48 PASS / 0 FAIL, 11/11 corruption mutations rejected): the consumer support DAG v2 on **39 nodes** (11 finite/model sources, 12 open hypotheses, 5 conditional algebra nodes, 11 actual-Wilson/consumer targets) with **29 support edges + 13 obstruction/constraint edges** is acyclic both on support edges and on the full graph. After deleting all `OPEN_HYP` and `CONDITIONAL` nodes, **no support path from any finite/model source reaches any actual-Wilson target**. The minimal open-hypothesis frontier separating all finite/model results from all actual-Wilson targets is
     `{H_B0_B3, H_BR, H_C1, H_C2, H_SCW, H_H1, H_EXIST, H_FTW, H_O4C, H_HIST, H_EXO, H_WI_OTHER}`;
     every frontier node reaches at least one target, and the general legal-torus membership target receives only a `PARTIAL ONLY` edge.
  2. `PROVED` (exact finite arithmetic independently recomputed from raw orbit tables): the **full corrected cost≤18** one-step activity series and Borel-Stokes jet:
     `beta^18 = -7,963,164,917/547,930,452,787,200`; `Q0=-38,000,400`, `Q1=-1,831,151,992`, `Q2=-21,234,143,413`, `Q3=-629,276,828,575/6`; `G0=1,124,746`, `G1=-29,498,956`; cumulative leading-log numerator `K=38,000,400`; Stokes ratio `E_u/(2 C_log)=228,893,999/9,500,100`; leading lateral-jump magnitude `76,000,800`. Inventory: **397 cost-18 orbits / 20,672 supports** = 393 connected-odd orbits (20,528 supports) + 4 cube-bubble disconnected-odd orbits (144 supports); the separately searched remaining disconnected class has 132 nonconnected outputs and 0 new orbits. Cost-18 combined amplitude sums: `((1,8),(2,5)):10/243`, `((1,10),(2,4)):29/1296`, `((1,12),(2,3)):7/1152`, `((1,14),(2,2)):3/32`, `((1,16),(2,1)):275/512`.
  3. `ERRATUM` (supersession of the previous consumer-DAG constants): every v1 "corrected-partial cost≤18" bridge constant is superseded by the full cost≤18 values: `Q0 -34,139,920 -> -38,000,400`; `Q1 -1,628,460,408 -> -1,831,151,992`; `Q2 -18,677,772,597 -> -21,234,143,413`; `G0 1,000,234 -> 1,124,746`; `G1 -25,981,644 -> -29,498,956`; `K 34,139,920 -> 38,000,400`; Stokes magnitude `68,279,840 -> 76,000,800`; ratio `203,557,551/8,534,980 -> 228,893,999/9,500,100`; `beta^18 -8,580,682,517/547,930,452,787,200 -> -7,963,164,917/547,930,452,787,200`. The intermediate 393-orbit value `-7,963,769,717/547,930,452,787,200` omits the disconnected-odd `+1/216` term (`604,800/547,930,452,787,200`) and is retracted.
  4. `PROVED` finite obstructions (no actual-Wilson conclusion): (i) the termwise graph/character Borel series has nearest singularity `t=2 < c_*=3*pi^2/11=2.691710291206...` with `K=38,000,400>0`, so it cannot by itself supply the dyadic `c_r>c_*` remainder; (ii) closed-support positivity is refuted at area 32 by 128 closed lattice-embeddable supports of exact amplitude `-2^{-31}` (leading activity term `-2^{-31} rho_{1/2}^{32}<0`), while all-area sign classification remains `OPEN`; (iii) scalar analytic composition preserves the `t=2` Borel log singularity at shifted order with nonzero coefficient; (iv) legal-torus action-2 exclusion holds in the projective-flat/central-plaquette sector on all-side-`>=2` tori (floor 12; nonzero `H^2` class floor `2L^2=128` at `L=8`; explicit noncentral-link real critical action 12) and for finite subgroups `Q8,2T,2O,2I` on all-side-`>=3` tori even with noncentral plaquette curvature.
  5. `OPEN`: every actual 4D SU(2) Wilson target - general legal-torus `2 in V_crit(L)` (noncentral-curvature, non-projective-flat complex saddles), `(H2)_diag`/`BP_loc`, Wall-II, Wall-I `E/FVC/(B*)` and principal-box inputs, `(O4c)`, `c2^infty=B_L`/`B_eff`, constructive existence and mass gap. No Clay statement is proved or refuted.
- **Scope:** exact finite strong-coupling graph/spin-network algebra, formal `1/beta` Borel-Stokes algebra, finite 4D lattice torus/finite-group exclusions, constrained pure-link separators, 2D SU(2) strip testbeds, and a finite implication-graph theorem. None is an actual finite-`beta` 4D SU(2) Wilson theorem.
- **Key constants:** full corrected cost≤18 jet `Q0..Q3=(-38,000,400, -1,831,151,992, -21,234,143,413, -629,276,828,575/6)`, `G0=1,124,746`, `G1=-29,498,956`, `K=38,000,400`, Stokes ratio `228,893,999/9,500,100`; `beta^18=-7,963,164,917/547,930,452,787,200`; area-18 `A18=41081/16384`; closed negative amplitude `-2^{-31}`; `c_*=3*pi^2/11`; legal floors `12`, `128`, `8192`, abelian flux `>19.7`.
- **Files:** `REPORT.md`; `checks.py` -> `checks.log` (**48 PASS / 0 FAIL**); `bridge_constants.csv` (old-support / corrected-cost≤16 / v1-partial / full-cost≤18 errata table); `bridge_public_audit.csv` (public token snapshot).
- **One-line public summary:** The full corrected cost≤18 series and Borel-Stokes jet sit behind a certified 12-hypothesis open frontier from every actual-Wilson Wall-I/II, H2, O4c and existence target, with exact constants and explicit errata replacing the earlier partial-card values.
- **Opening exploited:** the completed corrected cost≤18 census (393 connected + 4 cube-bubble + zero other disconnected orbits) and its exact Borel-Stokes jet, the independent replications and consumer card, the finite projective-flat/finite-subgroup legal-torus exclusions, the area-32 closed-support counterexample, the scalar-composition no-cancellation theorem and the 2D strip nonclosure series, combined into one refreshed consumer DAG with every missing hypothesis named.
- **Ledger item moved:** Borel/legal-torus consequences for actual-Wilson H2/O4c/Wall-II moved from the partial-cost≤18 v1 bridge to a full-cost≤18 consumer-DAG cut theorem with exact constants, superseded-v1 errata and public audit; all actual-Wilson targets remain `OPEN`.

---

## 1. Consumer verdict at a glance

| Accepted finite/model result | Exact constant / statement | Label | Consumer target | Missing hypothesis / verdict |
|---|---|---|---|---|
| Full corrected cost≤18 series | `beta^4=1/128`, `beta^6=-1/768`, `beta^8=1/1536`, `beta^10=1153/2211840`, `beta^12=-185797/849346560`, `beta^14=1692667/11890851840`, `beta^16=51396613/11415217766400`, `beta^18=-7963164917/547930452787200` | `PROVED` finite exact algebra (inherited census independently re-summed) | finite strong-coupling graph data only | No Wall-I/II edge; all-order and continuum sums missing |
| Full cost≤18 Borel-Stokes jet | `Q0=-38,000,400`, `Q1=-1,831,151,992`, `Q2=-21,234,143,413`, `Q3=-629,276,828,575/6`; `G0=1,124,746`, `G1=-29,498,956`; `K=38,000,400`; ratio `228,893,999/9,500,100`; Stokes magnitude `76,000,800` | `PROVED` finite formal algebra; all-order cancellation `OPEN` | Borel route to tuned-line `(H2)` tail | Higher-order replay reports `Q0..Q14<0` but `Q15>0`, `Q16<0`; no all-order sign theorem |
| Cost-18 inventory | 397 orbits / 20,672 supports: 393 connected (20,528) + 4 cube-bubble (144); `((1,10),(2,4))` combined sum `29/1296`; other disconnected class 132 outputs, 0 new | `PROVED` finite exact audit | series/jet datasets | None below cost 18; cost-20 corrected-priority `OPEN` |
| Termwise Borel obstruction | nearest graph singularity `t=2<c_*=3*pi^2/11`; leading-log K positive; character/planar tower `t=2,1/2,2/4^j->0` | `PROVED` finite obstruction | Borel tail route | Termwise route cannot supply `c_r>c_*`; non-termwise resummation `OPEN` |
| Nonlinear scalar composition | every nonconstant analytic scalar `Phi` preserves the `t=2` log singularity at shifted order `r+m-1` with nonzero exact coefficient | `PROVED` formal scalar algebra | Borel `(H2)` tail | Multivariable/operator-valued convolution and zero accumulation remain under `H_C2` `OPEN` |
| Area-16/18 refined census and signs | area-16 `15007/4096` (16,568 supports); area-18 `41081/16384` (101,616 supports); 128 Möbius supports `-1/262144` (total `-1/2048`); edge-manifold `576=572+ / 4-` | `PROVED` finite | sign/positivity tests | Closed-support positivity refuted at area 32; all-area classification `OPEN` |
| Closed-support counterexample | 128 closed area-32 lattice supports, amplitude `-2^{-31}`, leading `-2^{-31} rho_{1/2}^{32}<0` | `COUNTEREXAMPLE` finite spin networks | sign/positivity route to all orders | Area 32 > cost 18: no conflict with jet; all-order sign `OPEN` |
| Legal-torus finite exclusions | projective-flat sector all-side-`>=2` (real and complex): `2 not in V_crit`, floor 12, `H^2`-class floor 128 at `L=8`, noncentral-link critical action 12; finite subgroups `Q8,2T,2O,2I` all-side-`>=3` exclude action 2 with noncentral plaquette curvature | `PROVED` finite/model | legal-torus `2 in V_crit(L)` | General SU(2) noncentral-curvature and non-projective-flat complex membership `OPEN` (partial-only edge) |
| 2D SU(2) strip transfer/character series | exact `lambda_k=I_{k+1}(2x)/x`, torus/strip series, all-spin tower, multi-loop hierarchy, nonclosure | `PROVED` 2D/model | none (constraint only) | 2D testbed does not supply 4D `SC-W*` |
| Constrained pure-link separators | `D(1027)>2/137>D(1028)`, repaired nonflat separator, tower erratum | `PROVED` finite-group/model class | bridge constraints only | Not actual Wilson; `SC-W*`, `FT-W*`, physical `BP_loc`/RP/thermal inputs `OPEN` |
| Consumer-DAG cut theorem v2 | 39 nodes, 29 support + 13 obstruction edges, acyclic; 12-node minimal `OPEN` frontier; 11/11 mutations rejected | `PROVED` finite graph theorem | consumer map | Every actual target `OPEN`; frontier exact |

---

## 2. Consumer-DAG v2

### 2.1 Nodes and labels

The v2 consumer graph has **39 nodes**:

- **11 finite/model sources (`PROVED_FINITE`):** full corrected cost≤18 series+jet (`C17_FULL18`); area-16/18 refined census (`C17_AREA18`); closed-support negativity counterexample (`C17_CLOSED_NEG`); old-support cost-20 baseline (`C17_COST20_OLD`, isolated - corrected-series priority not recomputed); full formal Borel jet (`C17_BOREL`); termwise graph-series obstruction (`C17_OBS_TERM`); legal-torus finite exclusions (`C17_LEGAL`); 2D SU(2) strip/torus testbed (`C17_L5_2D`); scalar-composition no-cancellation (`C17_NONLIN`); character/planar tower (`C21_TOWER`); constrained pure-link separators (`BRIDGE_SEP`).
- **12 open hypothesis nodes (`OPEN_HYP`):** `H_B0_B3`, `H_BR`, `H_C1`, `H_C2`, `H_SCW`, `H_H1`, `H_EXIST`, `H_FTW`, `H_O4C`, `H_HIST`, `H_EXO`, `H_WI_OTHER`.
- **5 conditional-algebra nodes (`CONDITIONAL`):** `COND_BOREL`, `COND_SCW`, `COND_GAP`, `COND_FTW`, `COND_O4C`.
- **11 actual-Wilson/consumer target nodes (`OPEN_TARGET`):** `T_H2_TAIL`, `T_WII_H2`, `T_WII_BP`, `T_GAP`, `T_WI_E`, `T_WI_OTHER`, `T_O4C`, `T_C2BEFF`, `T_EXO`, `T_CLAY`, `T_LEGAL`.

Edges are of two disjoint kinds. **Support edges** (29) are positive implication/premise edges. **Obstruction/constraint/partial-only edges** (13) are explicitly negative and are never used as derivations.

### 2.2 Theorem (consumer-DAG v2 cut)

*In the support-edge DAG, after deleting all `OPEN_HYP` and `CONDITIONAL` nodes, no `PROVED_FINITE` source can reach any `OPEN_TARGET` node. Every target's set of `OPEN_HYP` ancestors equals the exact frontier listed below; every named frontier node reaches at least one target. The full support+obstruction graph is acyclic. No support edge runs from a finite/model source directly to any actual-Wilson target.*

**Proof (finite enumeration, certified in `checks.py`).**

1. All 29 support + 13 obstruction/constraint edges reference declared nodes; all statuses are valid; every target is labelled `OPEN_TARGET` and no target is labelled finite.
2. Kahn topological sorting visits all 39 nodes on the support graph and on the full graph. ∎
3. Blocking every `OPEN_HYP` and `CONDITIONAL` node, forward reachability from all 11 `PROVED_FINITE` sources to all 11 `OPEN_TARGET` nodes is empty (0 leaks). ∎
4. Backward ancestor sets for all targets:
   - `T_H2_TAIL <- {H_B0_B3,H_BR,H_C1,H_C2}`;
   - `T_WII_H2,T_WII_BP <- {H_SCW,H_H1}`;
   - `T_GAP <- {H_SCW,H_H1,H_EXIST}`;
   - `T_WI_E <- {H_SCW,H_H1,H_FTW}`;
   - `T_O4C <- {H_O4C}`; `T_C2BEFF <- {H_O4C,H_HIST}`;
   - `T_EXO <- {H_EXO}`; `T_CLAY <- {H_EXO,H_SCW,H_H1,H_EXIST}`;
   - `T_WI_OTHER <- {H_WI_OTHER}`;
   - `T_LEGAL` has no support ancestor and only a `PARTIAL ONLY` edge from `C17_LEGAL`. ∎
5. Each of the 12 frontier nodes has a support path to at least one target, so the frontier is not padded. ∎
6. Explicit no-edge verdicts return absent paths: full series/Borel -> `T_O4C`, `T_EXO`, `T_WII_H2`, `T_WI_E`, `T_LEGAL`, `T_CLAY`; Borel/termwise obstruction/tower -> `T_WII_H2`; legal finite exclusions -> `T_LEGAL`; closed-support/2D/nonlinear finite nodes -> all actual targets; constrained separators -> `T_WII_H2`, `T_WI_E`. ∎
7. Eleven corruption mutations (fake support edges to Wall-II/O4c/Wall-I, dropped premise edges, added cycle, dropped partial-only edge, dead frontier node, mislabelled target, added unproved hypothesis) are all rejected with 0 escapes. ∎

### 2.3 Signed bridge edges (what is actually claimed)

- **Positive, finite algebra:** area-18 census -> full corrected cost≤18 series/jet -> termwise `t=2<c_*` obstruction.
- **Positive, conditional only:** `H_B0_B3+H_BR+H_C1+H_C2 ->` tuned-line Borel-transseries `(H2)` tail; `H_SCW+H_H1 -> (H2)_diag`; `+H_EXIST ->` gap; `(H2)+BP_loc+H_FTW ->` Wall-I `E`; `H_O4C -> (O4c) -> (+H_HIST) c2^infty/B_eff`; `H_EXO ->` existence; `existence+gap ->` Clay.
- **Negative/constraint only:** termwise series and planar tower cannot discharge `H_BR/H_C2`; scalar analytic composition cannot remove the `t=2` log; closed-support positivity is refuted at area 32 so finite-order sign does not extend by positivity; 2D strip nonclosure does not supply 4D `SC-W*`; constrained pure-link separators do not replace `SC-W*`/`FT-W*`; finite legal-torus exclusions are partial only (`PARTIAL ONLY`), not membership.
- **No edge:** series/Borel/legal-torus/2D/nonlinear finite sources to `(O4c)`, `c2^infty=B_L`, `B_eff`, constructive existence, Wall-I principal-box inputs, or actual Wall-II `(H2)`/`BP`.

### 2.4 What changed from v1

- Added finite nodes: full corrected cost≤18 series+jet (replaces the corrected-partial node values), closed-support counterexample, 2D strip transfer/character testbed, scalar-composition no-cancellation, old-support cost-20 baseline isolated with `PARTIAL ONLY`.
- Legal torus updated to the projective-flat sector plus finite-subgroup noncentral-plaquette exclusions; the edge to `H_C1` is demoted from support to `PARTIAL ONLY`.
- Closed-support negativity now has explicit constraint edges into the Borel tail route and the termwise obstruction, preventing any "positive sign to all orders" transfer.
- Counts: 39 nodes / 29 support + 13 obstruction/constraint edges (v1: 36 nodes / 31 support + 6 obstruction/constraint). The 12-hypothesis frontier is unchanged and re-verified essential.

---

## 3. Exact bridge constants and independent recomputation

### 3.1 Cost-18 inventory audit

Raw inventory re-summed without importing seed evaluator code:

- 502 total pair-orbit rows; 393 cost-18 connected-odd orbits (20,528 supports); all have `dE != 0`; 17 `spin_reduce` failures filled by reduced-DSU fallback (support counts 19,664 + 864 = 20,528).
- Four cube-bubble disconnected-odd orbits (144 supports): 48 supports on `((1,10),(2,4))` contributing `+1/216`; 96 supports on `((1,16),(2,1))` contributing 0.
- Separately searched remaining disconnected class: 132 valid outputs, all nonconnected, 0 connected/new orbits.
- Combined: **397 orbits / 20,672 supports**; five monomial amplitude sums exactly:

| monomial | supports | combined amplitude sum |
|---|---:|---:|
| `rho_{1/2}^8 rho_1^5` | 448 | `10/243` |
| `rho_{1/2}^{10} rho_1^4` | 240 | `29/1296` |
| `rho_{1/2}^{12} rho_1^3` | 112 | `7/1152` |
| `rho_{1/2}^{14} rho_1^2` | 2,304 | `3/32` |
| `rho_{1/2}^{16} rho_1` | 17,568 | `275/512` |

The amplitude table has 397 rows: first 393 match the connected source+fallback rows, last 4 match the cube-bubble amplitudes.

### 3.2 Exact beta series

Building `rho_{n/2}=(n+1) I_{n+1}/I_1` from Bessel series and summing old-support + nine missing cost≤16 monomials + five cost≤18 monomials through `beta^20` reproduces:

- `beta^4=1/128`, `beta^6=-1/768`, `beta^8=1/1536`;
- `beta^10=1153/2211840`, `beta^12=-185797/849346560`, `beta^14=1692667/11890851840`, `beta^16=51396613/11415217766400`;
- **`beta^18=-7,963,164,917/547,930,452,787,200`** (full corrected);
- decomposition: old full `-5,694,677,477/547,930,452,787,200` + cost≤16 correction `-12,025,021/2,283,043,553,280` = corrected-partial `-8,580,682,517/547,930,452,787,200`; adding cost≤18 new lead `36,757/32,614,907,904 = +617,517,600/547,930,452,787,200` yields the full value;
- the intermediate 393-orbit log value `-7,963,769,717/547,930,452,787,200` is short by `604,800/547,930,452,787,200 = +1/216 * 1/(2^18 * 2!^4)`.
- Diagnostic only (not bridge input): old-support `beta^20=259582981951/65751654334464000`; `A20` and corrected cost-20 recomputation remain `OPEN`.

### 3.3 Exact Borel-Stokes jet (old -> corrected cost≤16 -> v1 partial -> full)

Own implementation of `S_nu` hypergeometric log coefficients, the all-order product rule and formal series inversion through `u^3 log u` (`NMAX=3`), exact `Fraction` arithmetic:

| quantity | old support cost≤18 | corrected cost≤16 | v1 partial cost≤18 (SUPERSEDED) | full corrected cost≤18 |
|---|---:|---:|---:|---:|
| `beta^18` | `-5694677477/547930452787200` | `-3455397773/136982613196800` | `-8580682517/547930452787200` | **`-7963164917/547930452787200`** |
| `Q0` | -32,035,216 | -10,477,264 | -34,139,920 | **-38,000,400** |
| `Q1` | -1,531,579,704 | -457,158,936 | -1,628,460,408 | **-1,831,151,992** |
| `Q2` | -17,612,915,901 | -4,768,567,617 | -18,677,772,597 | **-21,234,143,413** |
| `Q3` | -172,458,078,429/2 | -42,041,037,681/2 | -182,338,404,021/2 | **-629,276,828,575/6** |
| `G0` | 923,338 | 342,938 | 1,000,234 | **1,124,746** |
| `G1` | -24,063,276 | -8,234,652 | -25,981,644 | **-29,498,956** |
| `K=-Q0` | 32,035,216 | 10,477,264 | 34,139,920 | **38,000,400** |
| Stokes `2K` | 64,070,432 | 20,954,528 | 68,279,840 | **76,000,800** |
| `E_u/(2C_log)` | `191447463/8008804` | `57144867/2619316` | `203557551/8534980` | **`228893999/9500100`** |

Full cost≤18 shift from cost-18 new-even-spin + disconnected sector: `Q0..Q3=(-3,860,480, -202,691,584, -2,556,370,816, -41,130,808,256/3)`, `Delta G0=124,512`, `Delta G1=-3,517,312`; all `Q0..Q3` are strictly negative. Accepted higher-order replay (independent sibling certificate) reports `Q4=-53376077905147/192`, `Q5=-859725939503989/1920`, `Q6=-7265311502233307/15360`, with `Q0..Q14<0`, `Q15>0`, `Q16<0`; therefore **no all-order sign theorem follows** from the jet. The quadratic Stokes truncation still has no positive root; lateral jump magnitude is `76,000,800 exp(-2 beta)` at leading order.

Corruption checks: dropping the disconnected-odd `+1/216` gives the wrong `Q0=-37,992,720`; old-support and v1-partial values differ from full in every row; a 11-mutation DAG corruption suite has 0 escapes.

### 3.4 Area/closed-support and legal-torus constants

- Refined orbit table: 2,197 orbits / 122,029 supports through area 18; area 16: 339 orbits / 16,568 supports / sum `15007/4096`; area 18: 1,764 orbits / 101,616 supports / sum `41081/16384`; negative Möbius contribution `-1/2048`; edge-manifold scan `576 = 572 positive + 4 negative`.
- Closed negative supports: 2 orbits × 64 = 128 distinct closed connected supports, `F=32`, empty boundary, amplitude `-1/2147483648=-2^{-31}<0`; refutes closed-support positivity, with all-area classification `OPEN`.
- Legal torus: `c_*=3*pi^2/11` in `(2.6917102912,2.6917102913)`, so `t=2<c_*`; projective-flat floor `2*6=12`; `H^2` class floor `2*8^2=128`; constant nonflat floor `2*8^4=8192`; nonlegal `(2,2,1,1)` lift `2*8*8=128`; abelian flux lower bound `>19.7` (certified `19.723354...`); finite subgroups exclude action 2 on all-side-`>=3` tori with noncentral plaquette curvature.

### 3.5 Public errata snapshot

A snapshot scan of the public archive for 19 tokens gives: **old-support/stale tokens 229 hits** (`509/1105920`: 26; `5694677477`: 23; `32035216`: 28; `137023/36864`: 20; `-5008`: 61; `8372560`: 71); **corrected cost≤16 tokens 0 hits; v1-partial tokens 0 hits; full-cost≤18 tokens 0 hits**. Thus the old boundary-support constants and dead `-5008`/stale area-16 values still require public propagation/errata pointers, while the complete full cost≤18 constants and corrected cost≤16 constants are not yet present in the public archive. The v1 partial bridge constants never reached the public archive (0 hits), so their supersession is internal-card only. No new toy-to-Wilson leak is introduced: every finite/model source has only support edges inside `PROVED_FINITE` or negative/partial edges to open hypotheses/targets; actual-Wilson targets remain `OPEN`.

---

## 4. Missing hypotheses named for each consumer target

1. **Borel-transseries tail `T_H2_TAIL`:** `(B0)` zero-mode/log separation; `(B1)-(B3)` uniform Stokes/tail bounds giving analyticity of the summed nonlinear Borel expression on `|t|<c_r`, `c_r>c_*`; sectorial Borel-Laplace/transseries remainder lemma `B-R` uniform in volume, cube and gauge-invariant observable, with `O(1/n)` large-cube quadratic-form bound; `(C1*)` no physical singularity/pushforward density at `a=2` in asymptotic-critical/vanishing-cycle sense over all real non-`{0,pi}` and complex sectors; `(C2*)` full nonlinear analyticity near `2` with no convolution/zero accumulation at `2` (scalar analytic composition is excluded as a cancellation route; multivariable/operator-valued convolution remains open). All `OPEN`.
2. **Full `(H2)_diag`:** `SC-W*` (level-uniform `alpha_j<=C_A^0-m`, `beta<=1+K0/n`, `kappa<=K1/n`, `K1<n0`), coarse `BP(n0,varpi0)/(H1)` and all intermediate non-Wilson tower laws; the Borel conditional chain reaches only a tuned-line tail, not full `(H2)_diag`.
3. **Diagonal `BP` and mass gap:** preceding plus `H_H1` and existence/Def.-44 diagonal limit, nontriviality and bounded-Z/AC regularity `H_EXIST`; conditional gap formula `m_*=16 varpi/(625 e^2 ell)` only.
4. **Wall-I `E/FVC/(B*)`:** `FT-W*` (full gap, total trace at `t*<l0`, multiplicity ceiling, sharp budget `<=2/137`) plus `(H2)/BP_loc`; constrained pure-link separators forbid dropping it.
5. **Wall-I principal-box:** `(B_tun)/B^0/(CTL)_s/(P)/(FV-LIM)` inputs remain `OPEN`; no series/Borel/legal edge.
6. **`(O4c)` and `c2^infty=B_L`/`B_eff`:** `(LOC2*)` on named readings `(W),(H),(A),(TL),(B5')`/Lemma 5.19 and complex-B reading; `c2^infty`/history/`B_eff` additionally require uniform tail contraction, history independence and sign/value input.
7. **Constructive existence:** `(SI+)`, literal L10/UV-OS/Balaban inputs remain `OPEN`; no Borel/series transfer.
8. **Legal-torus `2 in V_crit(L)`:** general SU(2) noncentral-curvature real and non-projective-flat complex critical-value membership, atypical/pinch sense and H2-specific convolution/zero coincidences at `2` remain `OPEN`; finite projective-flat and finite-subgroup exclusions do not decide them.

---

## 5. Reproducibility, credits and final labels

- `python3 checks.py > checks.log` (pure Python 3 standard library, exact `Fraction`, deterministic, reads raw tables read-only, imports no seed evaluator code; writes `bridge_constants.csv` and `bridge_public_audit.csv`): **48 PASS / 0 FAIL**, including 11/11 DAG corruption mutations rejected.
- **Opening -> result -> ledger change:** opened from the corrected cost≤18 census and the Borel, legal-torus and sign certificates -> recomputed full bridge constants, 39-node consumer DAG v2 cut theorem, superseded-v1 errata and public snapshot -> Borel/legal-torus consequences for actual-Wilson H2/O4c/Wall-II now have a certified full-cost≤18 consumer cut with exact constants and all missing hypotheses named; actual-Wilson targets stay `OPEN`.
- **Credits:** exact series/cost-18 inventory and Borel-Stokes certificates from the campaign's certified finite computations; independent replication and consumer-card errata from the audit lanes; projective-flat and finite-subgroup legal-torus results; refined orbit and closed-support counterexample certificates; 2D SU(2) strip character results; constrained pure-link separator results. All sources are internal finite-algebra certificates re-checked at the level reported here; no external unlicensed material is copied.
- **Final labels:** `PROVED` finite graph cut theorem, exact full cost≤18 series/jet constants and finite algebraic/legal/counterexample statements; `COUNTEREXAMPLE` closed-support positivity at area 32; `OPEN` all actual 4D SU(2) Wilson targets, all-order sign/cancellation, general legal-torus membership and every frontier hypothesis. No Clay statement is proved or refuted.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
