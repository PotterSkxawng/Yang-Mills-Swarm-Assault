# Multi-defect twist frontier on actual finite Wilson boxes: exact strong-coupling efficiencies beyond uniform LP facets

## Integrator card

- **Exact claims and labels.**
  1. **Actual-Wilson strong-coupling rays (`PROVED`; fixed finite rectangular spatial torus `L=(L1,L2,L3)`, fixed integer time depth `T>=1`, `beta -> 0+`).** Building on the representation-basis transfer lemma and minimal-electric-string asymptotics for actual 4D SU(2) lattice Wilson boxes, Perron-normalized flux probabilities concentrate on the unit centre-flux vectors along the shortest spatial axes. Writing `delta_k := lim_{beta->0} d_k/p_flux`, the four shape/aspect rays are:
     - cubic `L=(q,q,q)`: `delta_k = 2|k|/3`, i.e. `(2/3,4/3,2)` on Hamming weights `1,2,3`;
     - `S2` unique axis shortest: `delta_k = 2` if the unique-axis bit is set, else `0`;
     - `S2` two equal shortest axes (`y,z`) and unique axis `x` longest: the limiting flux is `1/2` on `e_y` and `e_z`, so `delta_k=0` if `k` has neither `y` nor `z`, `1` if exactly one, `2` if both;
     - generic scalene box: the shortest axis is unique, so the ray is the same single-axis ray as `S2` unique-short.
  2. **Main theorem: full multi-defect frontier applied to actual finite Wilson boxes (`PROVED` in the same strong-coupling limit).** Let `tau_S(eps)=min{sum_{k in S} w_k eps_k : w>=0, sum_{k in S:e.k=1} w_k >= 1/2 for all e!=0}` be the sharp fractional-Fano-cover frontier (64 vertices: 1 uniform, 7 four-caps, 28 line-plus-point, 28 bases). For every spanning twist subset `S`, define the asymptotic efficiency `eta_S(L) := lim_{beta->0} tau_S(d(beta))/p_flux(beta)`. Then `eta_S(L)=tau_S(delta^(L))` is exact rational, `eta_S>=1`, and:
     - `eta_S=1` means the full multi-defect frontier is **asymptotically tight on actual finite Wilson boxes** along that shape ray;
     - `eta_S>1` means it is **strictly slack with exact factor `eta_S`**: every fractional cover supported on `S` overestimates `p_flux` by at least `eta_S` asymptotically.
     Exact enumerations over all 92 spanning subsets:
     - cubic: `eta in {1,4/3,5/3,2,7/3}` with multiplicities `28,33,21,7,3`; tight `28/92` (sizes `{3:1,4:7,5:12,6:7,7:1}`);
     - generic or `S2` unique-axis-short: `eta in {1,2,3}` with multiplicities `60,28,4`; tight `60/92` (sizes `{3:12,4:22,5:18,6:7,7:1}`);
     - `S2` equal-short: `eta in {1,3/2,2,5/2}` with multiplicities `40,36,12,4`; tight `40/92` (sizes `{3:4,4:13,5:15,6:7,7:1}`).
     For the 20 bounded `S2` orbit-unions, tight counts are `14/20` (unique-short; slack six with `eta=2` or `3`) and `16/20` (equal-short; slack four, all `eta=2`).
  3. **Uniform-facet cross-check and new asymptotic sharp ceilings (`PROVED`).** With `R_S=lim p_flux/max_{k in S}d_k` and the sharp uniform constants `K_S`:
     - cubic: `R=3/2` (`1` subset), `3/4` (`37`), `1/2` (`54`); `R=K_S` only for the axial basis `{1,2,4}` (`K=3/2`);
     - generic and `S2` unique-short: `R=1/2` on all 92 subsets, all strictly below `K_S>=7/8`;
     - `S2` equal-short: `R=1` on `14` subsets and `1/2` on `78`; equality `R=K_S` exactly for `S={y,z,xy,xz}` (the size-4 cap, `K=1`) and `S={x,y,z,xy,xz}` (`K=1`), i.e. the two orbit-unions `O2+O3` and `O1+O2+O3`. Thus `K=1` is an actual-Wilson asymptotically attained constant in addition to the cubic `K=3/2`.
     - `S2` has five inclusion-minimal bounded orbit-pairs: `O1+O2`, `O1+O3`, `O2+O3`, `O2+O5`, `O3+O5`; the four size-3 pairs omit the size-4 `O2+O3`, which on the equal-short box has `R=K=1` and `eta=1`. This completes the four-size-3 analysis.
  4. **Key consequence: strict uniform facet does not mean a loose frontier.** Examples: cubic all-seven has `R=1/2 < K=7/8` yet `eta=1`; cubic class-unions `K1+K2` and `K1+K3` also have `R<K` but `eta=1`; generic has all 92 uniform facets strict (`R=1/2<K_S`) yet `60/92` subsets have `eta=1`. The multi-defect frontier, not the uniform-defect slice, is the correct sharp asymptotic LP threshold for actual strong-coupling Wilson data.
- **Scope.** Actual finite 4D SU(2) Wilson transfer data on fixed rectangular spatial tori at fixed integer time depth `T>=1` in the strong-coupling limit `beta -> 0+` only. No claim at finite `beta>0`, at the threshold boundary `X=c`, in the weak-coupling/principal-box regime, or for continuum `(P_sec)`, `(B_tun)`, sector gaps, or the mass gap. The LP inequalities themselves hold for every finite `beta>0`; this work classifies their strong-coupling asymptotic tightness.
- **Constants.** `c=1/8192`; `delta=e^c-1=1.220777633837710765e-4`; `L=log(1/delta)=9.010852311502157`; `K_S in {3/2,5/4,1,7/8}` on the 92 spanning subsets and `infinity` on the 35 blind subsets; `r_1c=0.999918624759`, `r_23=0.999902349710`, `r_13=0.999877937138`, `r_all=0.999860499586`, `r_min=0.999755874276`.
- **Files.** `REPORT.md`, `CLAIM.md`, `checks.py`, `checks.log` (pure Python 3 standard library, deterministic, reads no files; `SUMMARY PASS=52 FAIL=0`).
- **One-line public summary.** The complete 64-cover multi-defect twist frontier is applied to actual finite strong-coupling SU(2) Wilson boxes of every rectangular shape and aspect, giving exact rational frontier efficiencies, tightness counts for all spanning subsets, and new asymptotic `K=1` and `K=3/2` ceilings beyond the uniform LP facets.
- **Opening exploited -> result -> ledger change.** The exact 64-vertex multi-defect frontier theorem (previously finite-volume algebra/positive-class only) plus the actual-Wilson strong-coupling shape-face theorem (which analyzed only the uniform `K_S` slice) -> apply the full frontier to all four actual strong-coupling rays, compute exact rational efficiencies for every spanning subset and `S2` orbit-union, and separate uniform-facet slackness from multi-defect tightness -> **C04-L3** moves from "uniform shape LP faces decided at strong coupling, multi-defect frontier algebraic only" to "full uniform and multi-defect LP thresholds classified on actual finite Wilson boxes at strong coupling (cubic `K=3/2`, `S2` equal-short `K=1` ceilings; exact `eta_S` tight/slack table)". Finite-`beta` principal-box/continuum thresholds remain `OPEN`.

---

## 1. Walsh dictionary and actual strong-coupling rays

Let `K=Z_2^3` with bits `1=001`, `2=010`, `4=100`, dot product `k.e mod 2`, centre flux `e`, and twist `k`. For every finite rectangular spatial torus `Lambda_L` with `L=(L1,L2,L3)`, inverse coupling `beta>0`, and time depth `T>=1`, the exact Walsh dictionary for the finite Wilson transfer operator is
\[
p_e=\frac18\sum_{k\in K}\chi_e(k)r_k,\qquad
p_{\rm flux}:=\sum_{e\neq0}p_e=\frac18\sum_{k\neq0}d_k,\qquad
d_k:=1-r_k=2\sum_{e:k.e=1}p_e,
\tag{1.1}
\]
where `p_e>=0` are the normalized centre-sector traces and `sum_e p_e=1`. If `z:=Z_0-1` and `q:=p_flux/(1-p_flux)`, then `X=log Z=log(1+z)+log(1+q)`; with `delta=e^{1/8192}-1`, the condition `X<=1/8192` is equivalent to `z+(1+z)q<=delta`.

For a nonempty `S subset K\{0}`, the sharp uniform LP constant is
\[
K_S=\max\Bigl\{\sum_{e\ne0}p_e:\ p_e\ge0,\ 2\sum_{e:k.e=1}p_e\le1\ \forall k\in S\Bigr\}
=\min\Bigl\{\sum_{k\in S}y_k:\ y_k\ge0,\ 2\sum_{k\in S:k.e=1}y_k\ge1\ \forall e\ne0\Bigr\}.
\tag{1.2}
\]
It is finite iff `rank_{F_2} S=3` (92 spanning subsets), with exact values `3/2` (28 bases), `5/4` (28 line-containing 4-sets), `1` (7 four-caps + 21 five-sets + 7 six-sets), `7/8` (all seven), and `infinity` for the 35 non-spanning subsets. The 64 vertices of the dual cover polytope give the full multi-defect frontier
\[
W_S=\Bigl\{w\in\mathbb R_{\ge0}^S:\ \sum_{k\in S:k.e=1}w_k\ge\frac12\ \ \forall e\ne0\Bigr\},\qquad
\tau_S(\varepsilon)=\min_{w\in W_S}\sum_{k\in S}w_k\varepsilon_k.
\tag{1.3}
\]
At the uniform point `varepsilon_k=varepsilon`, `tau_S=K_S varepsilon`. The uniform slice therefore sees only one scalar face of the piecewise-linear frontier; Section 2 exploits all 64 cover vertices.

The actual strong-coupling input is the transfer representation `T_beta=D_beta^{1/2}K_beta D_beta^{1/2}` on fixed finite rectangular tori: `D_beta` has link eigenvalue product `prod_l c_{n_l}(beta)`, `c_n=2I_{n+1}(beta)/beta ~ (beta/2)^n/(n+1)!`, and `K_beta=I+O_L(beta)` on the gauge-invariant subspace. The centre flux of a link configuration is the mod-2 homology class of its odd-label subgraph; the minimum total label sum in sector `e` is `ell_L(e)=sum_i L_i e_i`. Consequently, with fixed `T>=1`,
\[
p_e(T;beta)=N_e(L)x(beta)^{T\ell_L(e)}(1+o(1)),\qquad x=\frac{c_1}{c_0}\sim\frac{\beta}{4},
\tag{1.4}
\]
where `N_e(L)>0` is the sum of vertex-singlet multiplicities over minimum-length subgraphs and is invariant on symmetry orbits. Thus only the set `A_min(L)=argmin_i L_i` of shortest axes contributes at leading order; those sectors have equal `N_e=N(L)` by coordinate-permutation symmetry. Dividing by the total probability and writing `p_flux -> 0`, the limiting defect ratios `delta_k:=lim d_k/p_flux` are exactly:

| box shape/aspect | shortest sectors `A_min` | `delta_k` for `k` | `(delta_1,delta_2,delta_4,delta_3,delta_5,delta_6,delta_7)` |
|---|---|---|---|
| cubic `S3` | `{x,y,z}` | `2|k|/3` | `(2/3,2/3,2/3,4/3,4/3,4/3,2)` |
| `S2`, unique axis `x` shortest | `{x}` | `2` if `k_x=1`, else `0` | `(2,0,0,2,2,0,2)` |
| `S2`, equal shortest `y,z` (`x` longest) | `{y,z}` | `0,1,2` if `k` has `0,1,2` of bits `y,z` | `(0,1,1,1,1,2,2)` |
| generic scalene, shortest axis `x` | `{x}` | `2` if `k_x=1`, else `0` | `(2,0,0,2,2,0,2)` |

Here `p_flux=(1/8)sum_k delta_k=1` in each normalized ray, verified exactly in `checks.py` S1. The underlying strong-coupling uniform faces were established in the preceding shape-face theorem; the new content here is applying the full frontier (1.3), not repeating the uniform `K_S` analysis.

## 2. Main theorem: multi-defect frontier efficiency on actual Wilson boxes

**Theorem 2.1 (multi-defect efficiency; `PROVED` actual finite SU(2) Wilson, strong-coupling limit).** Fix `L=(L1,L2,L3)` and fixed integer `T>=1`. Let `S subset K\{0}` span `K`, and let `d_k(beta)` and `p_flux(beta)` be the actual finite-Wilson twist defects and flux probability. Then
\[
\eta_S(L):=\lim_{\beta\downarrow0}\frac{\tau_S(d(\beta))}{p_{\rm flux}(\beta)}=\tau_S\bigl(\delta^{(L)}\bigr)\in\mathbb Q_{\ge1},
\tag{2.1}
\]
where `delta^(L)` is the normalized ray in Section 1. Moreover:
1. If `eta_S(L)=1`, then for every `epsilon>0` there is `beta_0>0` such that `tau_S(d(beta))/p_flux(beta)<1+epsilon` for all `0<beta<beta_0`; the exact frontier bound `p_flux <= tau_S(d)` is asymptotically attained on actual finite Wilson boxes (no fractional cover supported on `S` can give asymptotic factor `<1`).
2. If `eta_S(L)>1`, then every fractional cover `w in W_S` satisfies `sum_k w_k d_k(beta) >= (eta_S(L)-o(1))p_flux(beta)`; the frontier is asymptotically slack by the exact rational factor `eta_S(L)` on this actual-Wilson ray.

*Proof.* By (1.4), every `d_k=2 sum_{e:k.e=1}p_e` has leading term proportional to `p_flux`, and `d_k(beta)/p_flux(beta) -> delta_k` for all `k` (including the entries where `delta_k=0`, which are `o(p_flux)`). Since `tau_S` is, by (1.3), the minimum of finitely many linear functions on the compact effective vertex set supported in `S` (and is positively homogeneous of degree one), continuity gives
`tau_S(d(beta))/p_flux(beta) = tau_S(d(beta)/p_flux(beta)) -> tau_S(delta)`.
The primal-dual theorem for (1.3) gives `p_flux <= sum_k w_k d_k` for every `w in W_S`, hence `p_flux <= tau_S(d)`; dividing by `p_flux` yields `eta_S(L)>=1`. If `eta_S=1`, the definition of the limit gives the `<1+epsilon` statement; if `eta_S>1`, the limit gives the strict factor. Square.

*Sharpness interpretation.* `eta_S=1` is exact asymptotic tightness of the full frontier restricted to `S`; `eta_S>1` is the best possible universal cover loss for that `S` along the shape ray. The same proof applies to symmetry-orbit unions by restricting `W_S` to orbit-invariant covers (or evaluating on their support), and all values below are exact rationals obtained from the 64-vertex catalogue, cross-checked by exact primal simplex on every spanning `S`.

## 3. Exact tables

### 3.1 Uniform facets: `R_S = lim p_flux / max_{k in S} d_k`

| actual shape/aspect | spanning subsets | `R_S` distribution | uniform sharp subsets `R_S=K_S` | orbit-union summary |
|---|---:|---|---|---|
| cubic `S3` | 92 | `3/2:1, 3/4:37, 1/2:54` | unique `{1,2,4}` (`K=3/2`) | 7 unions: 2 blind, 5 bounded, 1 sharp |
| generic scalene | 92 | `1/2:92` | none | - |
| `S2` unique axis shortest | 92 | `1/2:92` | none | 31 unions: 11 blind, 20 bounded, 0 sharp |
| `S2` equal shortest axes | 92 | `1:14, 1/2:78` | exactly `{2,3,4,5}` and `{1,2,3,4,5}` (`K=1`) | 20 bounded: `O2+O3`, `O1+O2+O3` sharp (`K=1`), 18 strict |

For cubic this recovers the asymptotically sharp `K=3/2` axial ceiling; for `S2` equal-short it identifies the second actual-Wilson sharp uniform constant `K=1` on the size-4 cap `{y,z,xy,xz}` and its five-set extension. In particular the `S2` inclusion-minimal bounded orbit-pairs are the five pairs `O1+O2`, `O1+O3`, `O2+O3`, `O2+O5`, `O3+O5` (sizes 3,3,4,3,3); the four size-3 pairs are `K=3/2`, while the size-4 `O2+O3` is `K=1` and sharp on the equal-short box. This is a scope completion of the earlier size-3-only statement, not a change to any size-3 value.

### 3.2 Full multi-defect frontier: `eta_S = lim tau_S(d)/p_flux`

**All 92 spanning twist subsets:**

| actual shape/aspect | `eta_S` distribution | tight `eta=1` | tight counts by subset size |
|---|---|---:|---|
| cubic `S3` | `1:28, 4/3:33, 5/3:21, 2:7, 7/3:3` | 28/92 | `{3:1, 4:7, 5:12, 6:7, 7:1}` |
| generic scalene | `1:60, 2:28, 3:4` | 60/92 | `{3:12, 4:22, 5:18, 6:7, 7:1}` |
| `S2` unique axis shortest | `1:60, 2:28, 3:4` | 60/92 | `{3:12, 4:22, 5:18, 6:7, 7:1}` |
| `S2` equal shortest axes | `1:40, 3/2:36, 2:12, 5/2:4` | 40/92 | `{3:4, 4:13, 5:15, 6:7, 7:1}` |

**Cubic `S3` orbit-union table (7 unions, 5 bounded):**

| class union | `K_S` | `R_S` | `eta_S` | uniform sharp? | frontier tight? |
|---|---:|---:|---:|---|---|
| `K1` (`{1,2,4}`) | `3/2` | `3/2` | `1` | yes | yes |
| `K1+K2` | `1` | `3/4` | `1` | no | yes |
| `K1+K3` | `1` | `1/2` | `1` | no | yes |
| `K2+K3` | `5/4` | `1/2` | `2` | no | no |
| all seven | `7/8` | `1/2` | `1` | no | yes |

This table exhibits the central phenomenon: `K1+K2`, `K1+K3` and all-seven are strictly below their uniform constant `K_S`, yet the full multi-defect frontier is asymptotically exact (`eta=1`) on actual Wilson boxes. Only `K2+K3` has genuine multi-defect slack (`eta=2`).

**`S2` 20 bounded orbit-unions (31 unions total, 11 blind):**

- unique axis shortest: `eta` distribution `1:14, 2:4, 3:2`; tight `14/20`.
  The six non-tight unions are `O1+O3` and `O3+O5` (`eta=3`), and `O1+O3+O4`, `O1+O3+O5`, `O3+O4+O5`, `O1+O3+O4+O5` (`eta=2`).
- equal shortest axes: `eta` distribution `1:16, 2:4`; tight `16/20`.
  The four non-tight unions are `O2+O5`, `O3+O5`, `O2+O4+O5`, `O3+O4+O5` (all `eta=2`).

The five minimal orbit-pairs have `(K,R_equal,eta_equal)`:
`O1+O2`: `(3/2,1,1)`;
`O1+O3`: `(3/2,1,1)`;
`O2+O3`: `(1,1,1)`;
`O2+O5`: `(3/2,1/2,2)`;
`O3+O5`: `(3/2,1/2,2)`.
Thus `O1+O2` and `O1+O3` have uniform ratio `R=1<3/2` but are tight at the full frontier, while `O2+O3` is tight for both the uniform `K=1` facet and the frontier.

### 3.3 Threshold constants

For neutral trace `z<=A<=delta`, the full frontier implies `X<=c` whenever
\[
\tau_S(\varepsilon)\le\frac{\delta-A}{1+\delta},
\tag{3.1}
\]
and the uniform slice `varepsilon_k=varepsilon` reduces to `varepsilon <= (delta-A)/(K_S(1+delta))`, equivalently `r_k >= 1-(delta-A)/(K_S(1+delta))`. At `A=0`, `K=3/2,1,7/8` reproduce exactly `r_1c=0.999918624758518`, `r_13=0.999877937137777`, `r_all=0.999860499586031`; the threshold ladder is `r_min<r_all<r_13<r_23<r_1c<1`, with `r_min=(1-delta)/(1+delta)`. At strong coupling `X->0`, so these sufficient thresholds are comfortably satisfied for small `beta`; the exact `eta_S`/uniform results classify the sharpness of the *coefficients* along the actual Wilson rays, not saturation of the `X=c` boundary.

## 4. Proof structure and checks

The proof chain is:
1. Walsh dictionary (1.1) and uniform/multi-defect LP duality (1.2)-(1.3) hold exactly for nonnegative centre-graded data.
2. Actual finite Wilson strong-coupling sector asymptotics (1.4) place the normalized flux on the shortest-axis unit sectors with equal symmetry weights; evaluating the Walsh defects gives the four rays in Section 1.
3. Continuity/homogeneity of `tau_S` gives Theorem 2.1; exact rational evaluation of `tau_S(delta)` over the 64-cover catalogue gives every table entry. The catalogue min equals the primal LP value on all 92 spanning subsets for all four rays.
4. The uniform `R_S` values are the `K_S`-catalogue slice evaluated on the same rays; comparing rational numbers gives the exact sharp/strict lists and counts.

`checks.py` (pure Python 3 standard library, deterministic, no file reads) verifies all assertions and produced `checks.log` with `SUMMARY PASS=52 FAIL=0`:
- **S0 (11 checks):** exact rational Taylor bracket of `delta` of width `3.6e-92`, Decimal agreement, `L`, `L+log3`, the five threshold values, and strict ladder.
- **S1 (6 checks):** 200 exact rational Walsh trials; the four ray defect vectors; `p_flux=(1/8)sum delta=1` on each ray.
- **S2 (4 checks):** exact 127-subset LP `K_S` distribution `35 blind, 28x3/2, 28x5/4, 35x1, 1x7/8`; construction and covering validation of all 64 fractional Fano covers; primal-catalogue equality on all 92 spanning subsets × 4 rays.
- **S3 (4 checks):** exhaustive GF(2) cycle-space enumeration on tori `(1,1,1)`, `(2,1,1)`, `(2,2,1)`, `(2,2,2)` confirming minimum cycle weight `sum_i L_i e_i`.
- **S4 (3 checks):** Bessel `c_n` monotonicity and ratio behavior on a `beta` grid; `(1,1,1)` minimal multiplicities `1,1,2,5`; leading cubic ratio approaches `3/2` from below with deficit `~3beta/4`.
- **S5 (18 checks + tables):** all four shape/aspect ray distributions, exact primal-catalogue equality, every uniform sharp/strict count, every `eta` distribution and tight count, all-subset `S2` results.
- **S7 (3 checks):** five minimal bounded `S2` orbit-pairs, the fifth size-4 pair `O2+O3`, its `K=R=eta=1` equal-short behavior, and the four-size-3 scope completion.
- **S8 (3 checks):** `A=0` thresholds from `K=3/2,1,7/8`; exact limit identity `R_S=1/max_k delta_k` for all rays/subsets; cubic small-epsilon convergence from below.

**Labels.** `PROVED`: Theorem 2.1 and all exact rational tables in the stated strong-coupling actual finite-Wilson limit; exact finite-algebra Walsh/LP/cover claims; uniform sharp/strict classifications. `OPEN`: finite-`beta` (`beta~1`) actual-Wilson threshold data, `X=c` boundary saturation, principal-box continuum `(P_sec)`, `(B_tun)`, sector gaps, anisotropic switching, mass gap. No toy, reduced-model, or abstract positive-kernel result is presented as an actual finite-`beta` Wilson theorem.

**Credits.** The Walsh dictionary, 127-subset uniform LP constants, 64-cover multi-defect frontier, shape orbit tables, and actual-Wilson strong-coupling shape-face lemma are inherited internal results and re-derived/re-checked here; the multi-defect strong-coupling efficiency theorem, all `eta_S` tables, all-subset `S2` distributions, and the size-4 `O2+O3` sharp ceiling completion are new here. No external unlicensed material is used.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
