# Certified consumer bridge for the one-sided Wilson defect seed

## Summary

This report gives a machine-checked exact rational/interval and graph-enumeration certificate for the consumer bridge from Smith's one-sided defect seed `E^+` to the Smith mass-gap chain, the independent H2/H1/BP_loc route, and the shortest proof frontiers for existence, scalar Wightman, all-field Wightman, and quoted block-averaging gap inputs.

All pass/fail decisions use exact fractions, directed `10^-50` integer intervals, or exact integers. The certificate has 138 checks, all passing, and reads no files or network. It is a finite arithmetic and proof-graph certificate only: the actual four-dimensional SU(2) Wilson target `E^+`, every named analytic hypothesis, the mass gap, and the Clay problem remain open.

## Exact statement of the seed

Let `L >= 13` be odd, `M_B` an odd cube side, `h >= h_F >= h_1 >= e^20`, `beta_N(h)` the exact-shooting bare coupling at spacing `a_N = L^{-N}`, and `Z_N(S)` the periodic torus Wilson partition function at physical side `S`. Define

`D_N(h;S) = 16 log Z_N(S) - log Z_N(2S)`.

The seed is one-sided:

`E^+ : exists admissible ell_0 in 2 M_B N, exists K >= 1, for all N >= K: D_N(h;ell_0) <= 2/137`.

The stronger campaign target `E^{+-}` uses `|D_N(h;ell_0)| <= 2/137`. Then `E^{+-}` implies `E^+`, and the implication is strict: the positive canonical family `log Z_r(S) = -1/15` has `F_r = 0` and `D_r = -1`, so it satisfies `E^+` but fails `E^{+-}` since `|-1| = 1 > 2/137`. For a positive constant family `G_r = c`, `D = 15c` exceeds `2/137` exactly when `c > 2/2055`; indeed `15*(2/2055) = 2/137`.

The seed is not tuned-box `X_T <= 1/8192`; those are different objects. Equivalent sufficient forms are `D_infinity(h;ell_0) < 2/137` (strict, not necessary at the boundary) and the one-cutoff split `D_K <= 3/274` with `C_B e^{-dK} <= 1/274`, since `3/274 + 1/274 = 2/137`.

## Certified constants

### Printed Smith constants

`C_* = 1708/25`, `s_* = 2/137`, `q_* = C_* s_* = 3416/3425 < 1`, and `1 - q_* = 9/3425`. Exact alternating-series arithmetic gives `log(3425/3416) in (0.002631195, 0.002631196)`. Further exact identities: `17*(1/4658) = 1/274`, `(2/137)/17 = 2/2329`, `2/137 - 17/4097 = 5865/561289 > 0`, `512/35072 = 2/137`, `1/35072 < 1/8192`, `15*(128/137) - 14 = 2/137`; `45 ln 2 > 30 > 2/137`; `15 ln 2 > 2/137`; `ln 2 in (0.693147, 0.693148)`; `e in (2.718, 2.719)`; `5/2 < exp(128/137) < 3`.

### Exact-envelope dyadic constant

With `Phi(u) = -log(1 - (e^u - 1)^2/2)` on `0 <= u <= 1/4`, and the four-step greedy recursion `b_0 = 1`, `c_k = Phi(b_k s)/s^2`, `b_{k+1} = 2 b_k + c_k s`, `C_exp = 8 c_0 + 4 c_1 + 2 c_2 + c_3`, directed integer interval arithmetic at scale `10^-50` certifies at `s_* = 2/137`:

- `680041/10000 < C_exp < 6800419/100000`, width `< 10^-30` (central `68.00418068843942...`);
- `C_exp < C_opt_rat = 681822091741/10^10 < C_new = 426149/6250 < C_* = 1708/25`;
- `q_exp = (2/137) C_exp < 1 - 7237/10^6`;
- with `x = 7237/10^6`, `x + x^2/2 > 363/50000 = 0.00726`, improving the fallback clean constant `93/20000 = 0.00465` by exact factor `242/155` and exceeding the printed `log(3425/3416)`.

Sensitivity controls confirm `q(1/68) > 1` while `q(1/69) < 1`, so the bracket is not a precision artifact; fake bounds `C_exp <= 68`, `C_exp < 68.001`, and `C_exp > 68.01` are rejected.

### Wall-I dyadic erratum

With `delta_j^max = (25/1708)(3416/3425)^(1024 * 2^(j-10))`, exact integer cross-multiplication gives `delta_10^max > 1/8192 > delta_11^max`, `delta_10^max < 13/5000`, and `delta_9^max > 1/8192`. The repaired coverage level is `j = 11`.

### Wall-II / H2 constants

`varpi = min(1/2, 1/C_A)/Gamma <= 1/2`, with equality exactly when `C_A <= 2` and `Gamma = 1`. Conditional gap rates are `m_* = 16 varpi/(625 e^2 ell)` and `m_*^imp = varpi/(16 e^2 ell)`, with `m_*^imp/m_* = 625/256 = 2.44140625` and `(625/256)(16/625) = 1/16`. `1/(32 e^2) < 1/236` follows from `e > 2.718`.

## Consumer bridge and shortest proof frontiers

### Seed to gap and Wightman axioms

Under the seed plus the existence half, dyadic refining sides `ell_N = 2^{j_N} ell_0` with `N 2^{-j_N} -> 0`, and the thermal condition, the exact-envelope doubling yields for every `j >= 0`:

`delta_{j+1} <= C_exp delta_j^2`, `0 < delta_j <= C_exp^{-1} q_exp^{2^j}`,
`gap(H_{T^(j)}) >= ell_0^{-1} log(1/q_exp) > 363/(50000 ell_0)`,
`theta(2^{j-1} ell_0 / a_N) <= 2 C_exp^{-1} q_exp^{2^{j-1}}`.

The printed bound `gap >= ell_0^{-1} log(3425/3416) > 0.002631195/ell_0` remains valid. On actual Wilson, purity gives `D_N >= 0`, hence `q >= 0`; the logarithm requires `0 < q < 1`, and the degenerate `q = 0` case is rank-one purity, not a gap failure.

The canonical 41-node acyclic graph (16 rules, 43 support edges, 29 open leaves, two non-open bases: the imported printed package and a constructible parameter node) has exact minimal open-leaf bundles:

| Target | Minimal bundles | Sizes | Cuts |
|---|---:|---|---:|
| OS core | 1 | 5 | 5 |
| Quoted H2 gap | 1 | 4 | 4 |
| Seed gap | 6 | 6,6,6,6,8,10 | 20 |
| H2 bridge | 1 | 11 | 11 |
| Scalar Wightman | 7 | 7,7,7,7,7,9,11 | 21 |
| All-field Wightman | 7 | 11,11,11,11,11,13,15 | 25 |

The six seed proof sets have sizes 1,1,1,1,3,5. The four singleton routes are the direct one-sided seed, two interface inputs, and a direct wrapping input; the size-3 and size-5 sets are the polynomial/spin-network and O4/pinning packages. The terminal-clustering hypothesis `E_HYP` is both an open leaf and derivable from the seed; this dual status produces the seven scalar/all-field bundles and makes their 15 seed-supply cuts size 7, while the seed-gap cuts remain size 6.

Ancestry checks certify branch separation: the H2 gap bundle is exactly `{H1, H2_DIAG, DEF44_DIAG, REG_Z_AC}` and has no seed, OS-core, `I2`, or frame ancestor; the all-field Wightman ancestry is disjoint from it; the H2 bridge ancestry is exactly the OS core plus the H2 gap bundle plus `{FB, RB}` (11 leaves). Closure from the two bases alone derives none of the consumer targets.

### Repaired coarse graph and refinement

In the repaired 8-leaf graph, the unique existence bundle is `{BALABAN_B1_B3, R47, I2_STRESS, E_WILSON, AN_FRAME, SD_FRAME, WARD_FRAME, SHARP_TIME}` with 8 singleton cuts; the all-G bundle adds one leaf (size 9). The gap target has 7 minimal bundles of sizes 1,2,3,3,3,4,5 and 18 cuts, every one containing `E_WILSON`. Treating the printed Balaban package as imported reduces the sizes to 7 (and 8 for all-G). The older 8-leaf claim without `R47` and the frame inputs fails to derive the OS core, existence, or the Clay target; its intersection with the correct bundle has size 2, symmetric difference 12, and Jaccard index `1/7`.

Refining the coarse bundle maps the printed-package leaf to the four open reading leaves, the stress leaf to `I2`, the defect leaf to a seed proof set (shortest: the direct seed) or the direct clustering leaf, and keeps the four frame/sharp leaves. The refined bundle is the 11-leaf shortest all-field Wightman bundle, and every all-field minimal bundle collapses exactly back to the coarse bundle.

### H2 / H1 / BP_loc

The quoted block-averaging route has four open leaves `{H1, H2_DIAG, DEF44_DIAG, REG_Z_AC}` and yields `BP_loc` with `varpi = min(1/2, 1/C_A)/Gamma`; gap rate `m_*^imp = varpi/(16 e^2 ell) <= 1/(32 e^2 ell)`. The source quotes `H1` only inside the diagonal tower range `k >= 12`, `0 <= beta_k <= k+2`, `2 n_0 + 4 <= L_{0,k} <= exp(2^k/(17 k))`, `varpi_0 = 1/2`, and states `H1` along the tuning is not proved; therefore `H1` stays an open leaf for actual Wilson, and only under that range does it drop. No seed or Wall-I leaf reaches H2, H1, or `BP_loc`; the H2 bridge additionally requires `FB` and `RB`.

## Missing hypotheses

Every actual four-dimensional SU(2) Wilson hypothesis is named and remains open: the five OS-core reading leaves `{B5_READING, B6_READING, SMITH_4.5, SMITH_5-11, R47}`; the thirteen seed/clustering supply leaves (direct seed, direct terminal clustering, two interface inputs, direct wrapping, and the polynomial and O4/pinning route leaves); `I2` for scalar reconstruction; the four frame/sharp-time inputs `{SD_FRAME, WARD_FRAME, AN_FRAME, SHARP_TIME}` plus contact reconstruction; the H2/Wall-II leaves `{H1, H2_DIAG, DEF44_DIAG, REG_Z_AC, FB, RB}`; the printed Balaban package is imported with citation patches; one parameter node is constructible. Domain hypotheses: odd `L >= 13`, odd `M_B`, exact-shooting coupling, large terminal `h`, admissible fixed `ell_0`, fixed `K`, existence half, dyadic refining sides with `N 2^{-j_N} -> 0`, thermal condition, purity, the strict `0 < q < 1` logarithm domain, and the quoted Cor.166 tower range for any `H1` drop. Every one of these is open for actual Wilson.

## Scope, verification, and controls

The checker verifies 138 statements: exact rational identities and series brackets; directed interval enclosure of `C_exp`; exact integer dyadic erratum comparisons; Wall-II/H2 constants; the one-sided versus two-sided separation; canonical and coarse graph acyclicity, bundle/cut counts, sufficiency, deletion-minimality, blocking, irredundancy, ancestry, and refinement; statement and missing-hypothesis registers; and tamper controls for fake constant bounds, wrong dyadic levels, invalid `Gamma`, fake two-sided claims, dropped leaves, superset bundles, injected cycles, and the old insufficient bundle.

No actual four-dimensional SU(2) Wilson theorem or counterexample is asserted; no toy, finite-slice, abstract-model, conditional, or adjacent-dimension result is promoted. Smith's preprint (Zenodo 24094979, CC-BY-4.0, unrefereed) supplies the setting and printed constants; Balaban's printed package and the quoted One-Cube constants are cited, not re-proved. All exact identities, interval enclosures, graph enumerations, and corruption controls are deterministic and reproducible from the standard-library checker.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
