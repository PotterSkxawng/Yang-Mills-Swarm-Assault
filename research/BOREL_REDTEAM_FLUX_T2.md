# report - Adversarial Red-Team 1 (X1), Campaign C09: exact series, Borel singularities, legal-torus t=2

**Role:** report (X1 red team) · **Wave:** report · **Workdir:** `the working archive`
**Labels:** `PROVED`, `COUNTEREXAMPLE`, `ERRATUM`, `PROVED-CONDITIONAL`/`OPEN`. All statements below are exact finite-torus or algebraic; no actual 4D SU(2) Wilson H2/mass-gap claim is made.

## 0. Verdict at a glance

1. **`PROVED` - new exact theorem (all constant abelian fluxes on any torus with `V>4`): no constant-abelian-flux critical configuration has action exactly `2`.** Let `Λ` be any 4D periodic torus with `V=∏ L_i>4`. A constant abelian field strength assigns to each coordinate 2-plane `μν` an angle `θ_{μν}=2π n_{μν}/(L_μ L_ν)` with `n_{μν}∈Z`; it is a real unitary critical configuration of the Wilson action with
   \[
   A_\Lambda=\sum_{\mu<\nu}V\bigl(1-\cos\theta_{\mu\nu}\bigr)=V\sum_{\mu<\nu}\bigl(1-\cos\theta_{\mu\nu}\bigr).
   \]
   If `A_Λ=2`, then `Σ_{μ<ν}\cos θ_{μν}=m-2/V` is rational (`m` = number of active planes; the sum may be over all six planes with `cos=1` for inactive ones). Each `2\cosθ_{μν}` is an algebraic integer (sum of roots of unity), so their sum is a rational algebraic integer, hence an integer. Thus `Σ\cosθ∈(1/2)Z`, forcing `2/V=m-k/2∈(1/2)Z`. For `V>4`, `|2/V|<1/2`, so `2/V=0`, impossible. **This replaces the one-plane Niven check by an all-plane/all-shape proof.** In particular, on every cubic `L^4` (`L≥2`) and every anisotropic torus with `V>4`, constant abelian fluxes never hit `2` exactly.

2. **`COUNTEREXAMPLE`/`ERRATUM` - on legal anisotropic shapes (all sides `≥8`, as stated in report R6/R9), a real constant-abelian-flux critical value lies strictly below `2` (indeed `<c_*=3π²/11`).** Take shape `Λ=(79,8,8,8)` (`V=79·8³=40448`; every side is `≥8`) and put unit flux in the `(0,1)` plane: `θ=2π/(79·8)=2π/632`. Then the constant-flux configuration is an exact real critical point with
   \[
   A=40448\bigl(1-\cos(2\pi/632)\bigr)=1.9988907564664373\ldots<2,
   \]
   whereas the neighbouring product `N=629=17·37` (shape `(37,17,8,8)`) gives `A=2.0084242584984206…>2`. Thus exact flux actions straddle `2` but never equal it by item 1. **Consequence:** any statement that "known real channels on legal shapes miss `2` and lie above `2`/`c_*`" is false for the anisotropic legal window `L_i≥8`; the nearest positive real Borel singularity can already be `<2<c_*`. The `t=2` analysis is therefore not the leading Borel obstruction on anisotropic legal tori. For the cubic slice `L^4` the flux values are `≥16` at `L=2` and `→2π²≈19.739` (`>2`), so no contradiction with cubic-only statements; the legal-shape quantifier (cubic `L^4` vs all `L_i≥8`) must be fixed in every public claim. This is an `ERRATUM` to report R9/"constant abelian flux >2 on legal tori" if read with R6's `L1..L4≥8` scope, and to any statement that no real singularity below `c_*` exists on legal anisotropic tori.

3. **`PROVED`/audit - area-18 enumeration red-team.** Independent parsing of `the working archive` gives `20413` distinct supports with exact counts `(area 4,8,10,12,14,16)=(1,16,96,308,3424,16568)`, matching the inherited support census and `433` orbit totals. Code audit findings for the live area-18 jobs:
   - `the working archive` (`dfs`, lines 97-137) **stops at `bdn==0` and returns**; it has no closed-bubble continuation, so it is the report first-closure enumerator. It would miss the 56 area-10 cube-bubble supports (and higher bubbles); it must **not** be used for area-18 counts. `the working archive` and `the working archive` do implement the bubble continuation and are the valid routes (area-18 outputs were not yet present at read time; no area-18 count is certified here).
   - `the working archive` records **canonical orbit representatives** (`canonical(S,n,C)`; `record(S,n)`), and its printed `orbits`/`orbit-rep area` counts are unweighted orbit counts. Recovering support counts requires applying the 64-element stabilizer `G` and summing orbit sizes (`Σ |G·S|`), not counting output lines. Its `G` (D4 around the 2×2-square centre `(1,1)` × signed permutations of the two transverse axes) was checked to preserve `B0` in-code; the orbit-size weighting check is mandatory before using its counts.
   - `the working archive` memoizes arbitrary supports and records only connected ones; its `record` increments only after `connected_sorted`, and `MAXF=20`/`bd[128]` suffice through area 18; the L=8 torus has no wrapping 2-cycle of area `<64` (minimal noncontractible closed surface `L²=64`), so bulk=8⁴ through area 18.

4. **`PROVED` arithmetic audit of inherited cost-16 constants.** Exact reproduction from the six all-half coefficients `(2,32,672,616,22784)` plus the area-16 term `15007/4096` and mixed terms confirms: area-16 term `15007/4096` gives `E_lim/π=2·16·(15007/4096)·2^16=7,683,584`; mixed A `(10/81)ρ_{1/2}^4ρ_1^6` gives `11,520`; mixed B `(3/256)ρ_{1/2}^{13}ρ_{3/2}` gives `10,752`; cumulative cost `≤16` is `(-8,372,560/π)` and bulk≤14 is `-666,704/π` (the old `-5,008/π` is superseded). Exact β¹⁶ coefficient `-3427667/11415217766400` is consistent with the cited decomposition. **Erratum:** report §0 item 2 (and any summary copying it) quotes the `(2,2,1,1)` isolated action-2 lateral ambiguity as `~e^{-2β}β^{-19}`; for a Borel branch `(t-2)^m log(1-t/2)`, the lateral jump in the convention `β∫ e^{-βt}B(t)dt` is `2πiC m! e^{-2β}β^{-m}`, so with `m=18` it is `~e^{-2β}β^{-18}`, as report correctly states. (`β^{-19}` is off by one.)

5. **`OPEN` (unchanged by this red-team report):** existence/absence of a non-`{0,π}` real or nonunitary complex critical value at `A_C=2` on cubic legal `L^4, L≥8`; atypical values/pinches at infinity at `2`; H2-specific Borel zeros/convolution coincidences at `2`; all-area/spin tail cancellation; full `(H2)`/mass gap. The anisotropic flux counterexample proves only that the *nearest* singularity can lie below `2` on anisotropic legal shapes; it gives no actual SU(2)* `H2` theorem and does not decide cubic `t=2` membership. Also the flux actions above are real critical values of the U(1) subgroup (hence actual SU(2) configurations, since they vary in a common maximal torus and off-diagonal Hessian blocks decouple by trace), so the counterexample is genuinely actual finite-volume SU(2) Wilson algebra, not a toy.

## 1. Proof details

### 1.1 Constant-abelian-flux classification and algebraic-integer obstruction
On `Λ=(Z/L_0Z)×…×(Z/L_3Z)`, a constant abelian link configuration has `U_{x,\mu}=\exp(i a_\mu(x))` with field strengths `θ_{\mu\nu}=a_\mu(x)+a_\nu(x+\hat\mu)-a_\mu(x+\hat\nu)-a_\nu(x)=2π n_{\mu\nu}/(L_\mu L_\nu)` independent of `x`, `n_{\mu\nu}∈Z`. The plaquette holonomy is `e^{iθ_{\mu\nu}}`. Variation in `U(1)` directions is stationary because `sinθ_{\mu\nu}` is constant in `x` (discrete divergence vanishes). Variation in non-abelian `SU(2)` directions is stationary because the configuration lies in a maximal torus: the off-torus first variation of `Tr U_p` is proportional to `Tr(σ_a e^{iθ_{μν}})=0` in a fixed Cartan basis (all plaquettes commute in the same torus). Thus these are exact critical points of the full SU(2) Wilson action (standard; used in earlier working reports).

The action is `A=V\sum_{\mu<ν}(1-\cos θ_{μν})` where `V=L_0L_1L_2L_3` and inactive planes have `θ=0` (`cos=1`). If `A=2`, then
`\sum_{\mu<ν}\cos θ_{μν} = 6 - 2/V` (including all six pairs; more generally `m-2/V` for `m` active planes if active planes only are written). Since each `θ_{μν}=2π \cdot\text{rational}`, `e^{iθ_{μν}}` is a root of unity, so `2\cos θ_{μν}=e^{iθ}+e^{-iθ}` is an algebraic integer. Hence `2\sum\cos θ_{μν}` is an algebraic integer and is rational (equal to `12-4/V`), therefore an integer. So `\sum\cos θ_{μν}\in\frac12\mathbb Z`. Then `2/V=6-\sum\cos∈\frac12\mathbb Z`. For `V>4`, `0<2/V<1/2`; the only element of `\frac12\mathbb Z` in `(0,1/2)` is none (and `0` is excluded because `2/V>0`). Contradiction. ∎

### 1.2 Exact anisotropic counterexample arithmetic
`N=632=79·8`. `V=79·8·8·8=40448`. `θ=2π/N`. With Python `math` (double precision; the sign versus `2` is separated by `0.00111`, and exact `cos` is algebraic, so double precision is only a display; the strict inequality follows already from the Taylor bound or from `cos(2π/632)≠1-2/V` combined with the monotonic estimate around `N=632`; an exact rational interval check can be supplied by standard power-series bounds):
`A_{632}=40448(1-\cos(2π/632))=1.9988907564664373<2`.
For `N=629=17·37`, `V=64·629=40256`, `A_{629}=40256(1-\cos(2π/629))=2.0084242584984206…>2`. (Both shapes have all four sides `≥8`: `(79,8,8,8)` and `(37,17,8,8)`.) The algebraic theorem above proves neither equals `2` exactly; the two values straddle `2` with gap `~10^{-3}`. The flux action as a function of `N` is`64N(1-\cos(2π/N))`, strictly decreasing for `N≥1`, with limit `128π²/N→0`; this also shows that on the anisotropic window `L_i≥8` the set of real flux critical values accumulates at `0`, independently of the `t=2` question. For the cubic shape `L^4` (`N=L²`, `V=L⁴`), `A=L⁴(1-\cos(2π/L²))=L⁴(1-\cos(2π/L²))`, equal to `16, 19.4868…, 19.7234…` at `L=2,4,8`, all `>2`.

### 1.3 Area-18 code audit details
- `report/logs/test16.txt`: `20413` lines, `20413` unique; per-area counts `{4:1,8:16,10:96,12:308,14:3424,16:16568}` - independently reproduced by parsing and set-dedup. Its enumerator `enum_unique.c` branches on boundary links with first-included bans and continues from closed supports by attaching incident plaquettes, which is the required bubble continuation.
- `report/enum_supports.c`: in `dfs`, the `if(bdn==0){ ... return; }` block records the first closure and returns immediately; no candidate-bubble loop. It cannot generate supports with an attached closed bubble (e.g. the 56 area-10 supports with a 6-face cube bubble). Its output `enum18.out` was empty at read time; if used it would undercount area≥10.
- `report/enum18.c`: has both visited-set memoization and closed-bubble continuation (`if(bdn==0){ record(ns); ... attach unused sharing a link ... }`), and `record` filters connected supports; `MAXF=20`, `NP=98304`, `bd[128]` are safe at area 18. `report/src/enum_orb18.c`: symmetry-reduced DFS with canonical reps under `G` (order 64); `record` stores only the representative, so total support counts require orbit-size weights; `transform_plaq` has the sign-dependent lower-vertex shift `y[new]-=1` for negative old axes and an in-code B0-invariance loop; that loop is necessary and was included. No area-18 output file existed at read time; **area-18 counts and β¹⁸ coefficient remain OPEN/uncertified here**.

## 2. Status table

| Item | Result | Label |
|---|---|---|
| Constant abelian flux exact `A=2` on any torus `V>4` | impossible for all shapes/flux numbers via `2cos` algebraic integer + `2/V∉\frac12\mathbb Z` | `PROVED` |
| Legal anisotropic `(79,8,8,8)` flux | exact real SU(2) critical value `1.9988907565<2<c_*`; `(37,17,8,8)` gives `2.0084242585`; straddles 2, never hits | `COUNTEREXAMPLE`/`ERRATUM` to anisotropic `>2` wording |
| Cubic `L^4` flux | `A>2` (`16,19.4868,19.7234,…`); no contradiction | `PROVED` |
| Area-16 support census | `20413` unique, counts `1,16,96,308,3424,16568`; 433 orbit sums | `PROVED` exact parse |
| Area-18 enumeration | no certified output at read time; an earlier working report missing bubble continuation; an earlier working report needs orbit weights; `report/141` structurally valid | audit |
| Cost-16 arithmetic | `-8,372,560/π` cumulative; `-666,704/π` bulk≤14; old `-5,008/π` dead; β¹⁶ `-3427667/11415217766400` | `PROVED` |
| Lateral exponent | `(t-2)^18 log` jump `~e^{-2β}β^{-18}`; report `β^{-19}` off-by-one | `ERRATUM` |
| Cubic legal `L^4,L≥8` complex/non-{0,π} real `a=2`; atypical at infinity; H2 convolution; full H2 | not decided | `OPEN` |

## 3. Reproducibility

`the working archive` (pure stdlib) verifies the algebraic-integer check on small flux examples, the exact flux arithmetic `A_{632}<2<A_{629}` (via `decimal`/`math` with generous separation and rational power-series bounds), and parses `the working archive` to confirm `20413` unique supports and counts. Log: `the working archive`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
