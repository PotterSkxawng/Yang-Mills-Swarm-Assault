# All-Groups Lift Consumer Bridge: Quantifiers, Exact Constants, and Missing Hypotheses

## Summary

The all-groups lift in the shortest consumer proof chain for the Yang-Mills mass gap and Clay target is an **open per-group bundle**, not a single scalar lemma. This note gives its exact consumer-DAG placement, its decomposition into nine components, a 14-group exact constant table, the exact Smith-E / BP_loc / (H2) / mass-gap constants, the list of analytic steps that are genuinely SU(2)-only and therefore do not lift, and a named missing-hypothesis register. Finite graph logic, exact rational arithmetic, and conditional all-groups implications are proved or quoted at exact scope; every actual-Wilson target remains **OPEN**.

**Scope labels:** `PROVED` (finite graph logic, exact arithmetic, group-independent algebraic core); `PROVED-CONDITIONAL` (consumer implications with named open premises); `OPEN` (every actual 4D Wilson input, including the all-groups lift, the SU(2) Clay target and the all-groups Clay target). No toy, finite-model, SU(2)-only, conditional or adjacent-dimension result is presented as an actual all-groups Wilson theorem.

---

## 1. Target and quantifier audit

The official problem asks: for any compact simple gauge group `G`, a non-trivial quantum Yang-Mills theory exists on `R^4` and has a mass gap `Δ > 0`, with axiomatic properties at least as strong as Streater-Wightman and Osterwalder-Schrader. In quantifier form:

> `∀ compact simple G, ∃ theory T_G` with Wightman/OS axioms, non-triviality and `Δ_G > 0`.

Consequences for the lift:

1. **Per-group constants suffice.** `G`-dependent constants (through `D = dim ρ`, `h^∨`, `ℓ_ρ`, `κ_G = h^∨/(2ℓ_ρ)`, `|Z(G)|`, `d_G = dim G`) are allowed. A single `G`-uniform gap or constant is **not** required by the Clay statement; `CLAY_SU2` (restriction to `G = SU(2)` in the fundamental representation) is strictly weaker than the full all-groups `CLAY_ALL_G`.
2. **Uniformity must be stated in the right variable.** In `β_W = D²β = 2D/g²` units, the all-groups strong-coupling radii scale with `Dκ_G`: curvature `(2/29)Dκ_G`, BP `Dκ_G/24` and `Dκ_G/21`, ungauged `Dκ_G/16`. They are unbounded along `SU(N)` and `Sp(n)`. Only in `r = β_W/(Dκ_G)` is the threshold `G`-independent (`2/29`, `1/24`, `1/21`). The one-link operator-norm parameter is `r = 6|β_W|/D`; the Bakry-Émery window is `r < κ_G`, i.e. `β_W < Dκ_G/6`, which fails along any weak-coupling tuning for every fixed `G`.
3. **A faithful unitary representation `ρ: G → U(D)` is part of the per-`G` data.** `ℓ_ρ`, `D` and `κ_G` depend on it.
4. The standard normalized Wilson weight is `exp(Dβ Σ_p Re Tr ρ(U_p))`, with `κ_G` the least Ricci curvature for `<X,Y> = −Tr(ρ(X)ρ(Y))`.

---

## 2. Consumer-DAG placement and repaired bundle counts

In the repaired shortest-chain consumer graph, the all-groups leaf sits only at the final Clay edge:

```
CLAY_SU2  ← {EXIST_AXIOMATIC_SU2, GAP_TARGET}
CLAY_ALL_G ← {CLAY_SU2, ALL_G_LIFT}
```

It has **no edge into** Smith `E`, `(H2)`, `(H1)` or `BP_loc` for SU(2): it is the post-SU(2) extension. Bridging it to `E`/mass gap/`(H2)`/`BP_loc` goes through its per-`G` decomposition (§4), not through a graph edge into the SU(2) nodes.

**Reading lock.** The 8/8 and 9/9 bundle counts use the **residual/lift reading**: `ALL_G_LIFT` is the per-`G` extension for every compact simple `G ≠ SU(2)` beyond the SU(2)-fundamental case already covered by `CLAY_SU2`, and the graph rule `{CLAY_SU2, ALL_G_LIFT} → CLAY_ALL_G` is one-way (sufficiency). Under the **literal reading** "`∀` compact simple `G` including SU(2), prove existence+gap", `ALL_G_LIFT` itself implies `CLAY_SU2`, so the minimal bundle of `CLAY_ALL_G` is `{ALL_G_LIFT}` alone (1 leaf, 1 cut) and the 9/9 bundle is non-minimal. Consumers must state the reading. `ALL_G_LIFT` is optional only for the SU(2)-only sub-target; it is mandatory for the official all-compact-simple-groups target. "No numerical constant" means no single universal constant: per-`G` constants `D, h^∨, ℓ_ρ, κ_G, |Z|, d_G` are essential.

Independent finite hypergraph recomputation (35 nodes, 18 rules):

| Quantity | Result |
|---|---|
| Repaired existence bundle | `B_ex = {BALABAN_B1_B3, R47, I2_STRESS, E_WILSON, AN_FRAME, SD_FRAME, WARD_FRAME, SHARP_TIME}` |
| `EXIST_AXIOMATIC_SU2` | unique minimal bundle `B_ex` (8 open leaves) |
| `CLAY_SU2` | unique minimal bundle `B_ex`; 8 singleton cuts |
| `CLAY_ALL_G` | unique minimal bundle `B_ex ∪ {ALL_G_LIFT}`; 9 leaves; 9 singleton cuts |
| `GAP_TARGET` | 7 minimal bundles (`{E_WILSON}`, five Wall-II bundles, `{H2_DIAG_IR, FT_W}`); 18 minimal cuts, every one containing `E_WILSON` |
| `I1_OPE` | in no existence or Clay bundle (OPE only) |
| Deleting any `B_ex` leaf | blocks `CLAY_SU2` (deletion-minimal) |
| Removing `ALL_G_LIFT` | keeps `CLAY_SU2` at `B_ex`; blocks `CLAY_ALL_G` |

Under the coarser repaired convention the counts are 8 and 9; under the finer statement-locked convention the analogous existence bundle has 11 leaves and `CLAY_ALL_G` has 12 leaves / 12 cuts (8 existence leaves / 7 cuts if the printed Balaban package is treated as accepted). Both conventions agree that every leaf is `OPEN`.

A 29-node, 28-edge all-groups bridge graph is acyclic. After removing all `OPEN` hypothesis and `PROVED-CONDITIONAL` nodes, **no support path exists from any `PROVED` all-groups core node to `CLAY_ALL_G`, `CLAY_SU2` or `ALL_G_LIFT`** (zero leaks).

---

## 3. Exact group table and constants

Family formulas: `κ_G = h^∨/(2ℓ_ρ)`; curvature range `β_W < (2D/29)κ_G = D h^∨/(29ℓ_ρ)`; BP `β_W < Dκ_G/24` (Cor. 74) and `< Dκ_G/21` (Thm 6(i)); ungauged `β_W < Dκ_G/16`; `g²_min = 58ℓ_ρ/h^∨`; `λ_min = 58Dℓ_ρ/h^∨`.

| `G` | `D` | `h^∨` | `ℓ_ρ` | `κ_G` | curvature `β_W` | BP24 `β_W` | BP21 `β_W` | `|Z(G)|` |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| SU(2) | 2 | 2 | 1 | 1 | 4/29 | 1/12 | 2/21 | 2 |
| SU(3) | 3 | 3 | 1 | 3/2 | 9/29 | 3/16 | 3/14 | 3 |
| SU(4) | 4 | 4 | 1 | 2 | 16/29 | 1/3 | 8/21 | 4 |
| SU(10) | 10 | 10 | 1 | 5 | 100/29 | 25/12 | 50/21 | 10 |
| SO(3) | 3 | 2 | 4 | 1/4 | 3/58 | 1/32 | 1/28 | 1 |
| SO(5) | 5 | 3 | 2 | 3/4 | 15/58 | 5/32 | 5/28 | 1 |
| SO(10) | 10 | 8 | 2 | 2 | 40/29 | 5/6 | 20/21 | 2 |
| Sp(2) | 4 | 3 | 1 | 3/2 | 12/29 | 1/4 | 2/7 | 2 |
| Sp(3) | 6 | 4 | 1 | 2 | 24/29 | 1/2 | 4/7 | 2 |
| G2 | 7 | 4 | 2 | 1 | 14/29 | 7/24 | 1/3 | 1 |
| F4 | 26 | 9 | 6 | 3/4 | 39/29 | 13/16 | 13/14 | 1 |
| E6 | 27 | 12 | 6 | 1 | 54/29 | 9/8 | 9/7 | 3 |
| E7 | 56 | 18 | 12 | 3/4 | 84/29 | 7/4 | 2 | 2 |
| E8 | 248 | 30 | 60 | 1/4 | 124/29 | 31/12 | 62/21 | 1 |

Structural identities verified in exact arithmetic: `Dℓ_ρ ≥ h^∨`, `λ_min ≥ 58`, equality on the `SU(N)` rows; coefficient ordering `1/24 < 1/21 < 1/16 < 2/29` with `(2/29)/(1/16) = 32/29`. SU(3) special windows: `0.52 = 13/25`, certified `0.5176 = 647/1250` (gap `≥ 7·10^{-6}`), `0.515 = 103/200`, `0.45 = 9/20`, `9/29`; no improved general-group range exists for `Sp(n) n≥2`, `SO(N)` or exceptional groups.

### Exact Smith-E / gap constants

- Source-faithful one-sided seed `E+(G)`: `∃` admissible `ℓ_0 ∈ 2M_B N`, `K ≥ 1`, `∀N ≥ K: D_N(h; ℓ_0) ≤ 2/137`. The two-sided `|D_N(ℓ_0)| ≤ 2/137` is strictly stronger (`E+- ⇒ E+`, not conversely; witness `G_r = −1/15, D_r = −1`).
- Deterministic all-groups transfer: `δ_{j+1} ≤ C_opt δ_j²`, `q_opt = (2/137) C_opt`,
  `C_opt ∈ (681822091741/10^{10}, 681822091742/10^{10})`,
  `q_opt ∈ (995360717870137/10^{15}, 995360717870138/10^{15})`,
  `465007/10^8 < −log q_opt < 465008/10^8`.
- Sharp conditional lower bound under `E+`: `gap ≥ ℓ_0^{-1} log(1/q_opt) > 93/(20000 ℓ_0) = 0.00465/ℓ_0`.
- Inherited non-sharp constant: `C_* = 1708/25`, `q = 3416/3425`, `1−q = 9/3425`, `δ_1 ≤ 6832/469225 < 2/137`, `gap ≥ log(3425/3416)/ℓ_0 = 0.002631195787865…/ℓ_0`.
- Ordering: `93/20000 > 29/6250 > 23/5000 > 465007/10^8 > log(3425/3416) > 0.002631`.
- Purity/ascent: `ψ` threshold `1/4097`, `X` threshold `1/8192`, `1/4097 ≤ 2x−3x²` at `x=1/8192`, `u = 32/63`, `30/2055 = 2/137`, `L = ½log(63/32) = 0.338699411795903…`.

### Exact Wall-II / BP_loc / (H2) constants

- `ϖ = min(1/2, 1/C_A)/Γ ≤ 1/2`.
- `m_* = 16ϖ/(625 e² ℓ)` (the constant in the quoted all-groups conditional theorem); the improved `m_*^{imp} = ϖ/(16 e² ℓ)`, ratio `m_*^{imp}/m_* = 625/256 = 2.44140625`, is the project-repaired Theorem A′/B2 constant, not a conclusion of that theorem.
- `q_n = (2+1/n)^4 ∈ (16, 625/16]` for `n ≥ 2`; `q_2 = 625/16`; `q_1 = 81` outside.
- Upper bounds: `m_*^{imp} ≤ 1/(32 e² ℓ)`, `m_* ≤ 8/(625 e² ℓ)`.
- Cross-route constant comparison at common `ℓ_0 = ℓ`, `0 < ϖ ≤ 1/2`: `93/(20000 ℓ) > 1/(32 e² ℓ) ≥ m_*^{imp} > m_*` (using `e² > 7`; constant comparison only - Route A from `E+` and Route B from `BP_loc` are logically separate).
- Transfer gap on torus: `≥ 16ϖ/(625 e² n_k)`; continuum spectrum `σ(H) ⊂ {0} ∪ [m_*, ∞)`, zero simple.

### One-link, twist, and exterior constants

- SU(2) sharp quarter: `Λ_SU2(r) = 1/2` for every `r ≥ 0`. General `G`: `1/(2D) ≤ Λ_G(0) ≤ 1/√d`, `Λ_G(r) ≤ 1/(κ_G−r)` for `0 ≤ r < κ_G`.
- SU(3): `Λ_SU3(0) ≤ 1/4`; rank-one six-staple configuration `S = 2β_W E_{11}` gives slow mode `m(r) = I_3(r)/I_2(r) = 1 − 5/(2r) + O(r^{-2})` and `liminf_{r→∞} Λ_SU3(r) ≥ 1/2`; hence `C ≥ 2` in `Λ_SU3(r) ≤ CΛ_SU3(0)` and `C ≥ 3/2` in `Λ_SU3(r) ≤ C/D`. For adjoint representations `C_G ≥ √d_G/2` (`√2 ≈ 1.414` for SU(3) adjoint; `√62 ≈ 7.874` for E8). No universal constant exists.
- Exterior route `w_ρ c_G < 1`: holds for SU(2) fundamental; fails for SU(3) fundamental since `w_ρ c_G = 99/(8π²) > 1` (certified by `π < 22/7`, `99 > 3872/49`).
- Twist: exponent `(2/137)/8 = 1/548`; `exp(1/548) = 1.00182648…`, `exp(−1/548) = 0.99817685…`; `Q_n ≤ exp(1/548)` and `p_0 ≥ exp(−1/548)`; the 2-sector pair bound is `√(2exp(−1/548)−1) = 0.99817518…`; the full 8-sector worst-case positivity bound is `√(8exp(−1/548)−7) = 0.99268…` (see errata). Flux-gap constant `−log(exp(1/548)−1) = 6.3053627…`; SU(2) `8.25127 + log m_deg`, SU(3) `9.56346 + log m_deg`; the bound is **empty for trivial centre** (`G2, F4, E8, SO(2m+1)`); flux defect scales as `45 log|Z(G)|`.

---

## 4. The nine-component all-groups lift

| Component | Label | Content / why open |
|---|---|---|
| 1. Quantifier layer | `OPEN` | `∀` compact simple `G` (nine families), fixed faithful `ρ`, per-`G` constants. |
| 2. Existence | `OPEN` | Per-`(G,ρ)` constructive existence/UV-OS: Balaban `(B1)-(B6)`, Remark 4.7 reading, coincidence/Ward input, Wall-I `E`, frame/sharp-time inputs. Balaban RG is fixed-`(G,ρ)`; no all-groups RG. |
| 3. Smith `E+` | `OPEN` | Per-`G` one-sided seed `D_N(h;ℓ_0) ≤ 2/137` for all large `N`; analytic inputs fixed-`(G,ρ,L,h)` are unproved. |
| 4. Centre twist | `PROVED` only with finite centre; alternative missing for trivial centre | `D_N ≥ 8 log Q_n` uses `|Z|^3` sectors; vacuous for `G2, F4, E8, SO(2m+1)`. |
| 5. `(H1)` | `OPEN` for every `G≠SU(2)`; SU(2) partial | Coarsest-scale `BP(n_0,ϖ_0)` block law; SU(2) partial proof only in the restricted Cor. 166 window; no `G≠SU(2)` analogue of the Bessel-smoothing machinery. |
| 6. `(H2)` tower | `OPEN` for every `G` (including SU(2)) | Uniform split inequalities on every intermediate non-Wilson law with `C_{A,j} ≤ C_A`, `∏ C_{B,i} ≤ Γ`. Only top-step Wilson (small curvature range) and Haar refinement are proved. |
| 7. `BP^G_loc` | `OPEN` for every `G` | `BP_loc(n_k,ϖ)` for all `k` and all tori `L ∈ L_k`, `n_k a_k ≤ ℓ`; implied by `BP`/`BP^0`/`(H1)+(H2)`. |
| 8. OS inputs | `OPEN` for every `G` | `(Gs), (Ws), (Us)` in the all-groups conditional theorem (plus `(Ms)` in the reconstructed-field section): moment bounds, Gaussian-domination rate, rotations, uniqueness/temperedness. |
| 9. Gap | `PROVED-CONDITIONAL` on 1-8 | Per-`G` gap from `E+` (`> 93/(20000ℓ_0)`) or `BP^G_loc` (`m_*`, improved `m_*^{imp}`). |

### Named missing hypotheses

- **GR (general-`G` one-link response):** `Λ_G(r) ≤ c_G Λ_G(0)` up to the tuning coupling (or `≤ C_G/D`). No universal constant (adjoint lower bound); Bakry-Émery covers only `r < κ_G`.
- **GS1 (general-`G` one-link smoothing):** contraction `q_G(r) < 1` on mean-zero `L²`, product density/derivative bounds, and `C_G(r_k) q_G(r_k)^{b_k−2} → 0` faster than every `2^{-k}` along `b_k = 2^k, β_k = O(k)`. Necessary condition `b_k/β_k → ∞` (SU(3) rank-one slow mode).
- **GS2/(M1) (posterior tail):** `sup Σ_{e≠j} |Cov(a_e^X, a_j^Y)| ≤ (1−h_{G,b−2})/3`, or polynomial decay with `p > 4` uniform in torus; single-link smallness cannot imply it.
- **M2/GS3 (general-`G` H2 split):** uniform `C_A`, `Γ` on all intermediate laws (target `C_A ≈ 1`, `C_{B,j} ≈ 16` at `b=2`); needs fibre Poincaré, exterior-information bound and almost-orthogonality.
- **OS inputs** `(Ms),(Gs),(Ws),(Us)`; **constructive existence/UV-OS** per `(G,ρ)`; **Smith `E+` and trivial-centre mechanism**; **Def.-44 diagonal limit / nontriviality / regularity**; **quantifier/normalization discipline**.

**Additional open general-`G` items (register is a consumer frontier, not claimed exhaustive).** (i) **SC-G:** strong-coupling `(M°)`/sharp-range analogues beyond the curvature/Bakry-Émery window for `G ≠ SU(2), SU(3)` (no `Sp(n)`, `SO(N)` or exceptional improvements; no star/zeros `(M°)` analogue). (ii) **CP-G:** the `(CP)` condition (holds `SU(N)`; fails `Sp(n')` even; vacuous for trivial centre; unknown for `Sp` odd, `SO(2m)`, `E6`, `E7`) and fixed-small-torus obstructions for trivial-centre groups. (iii) **EA-G:** single- and multiscale effective-action control across scales (only partial/SU(2) bad-plaquette clustering in the audited corpus). (iv) **M3-G:** uniform intermediate-law fibre margin and all-`f` SDPI Gram bounds with fixed margin (only SU(2) partial strong coupling exists). All are `OPEN`.

### What is proved for all groups (algebraic core)

Wilson partition functions are simple PSTS for every closed subgroup; purity conversion constants `1/4097`, `1/8192`, `u = 32/63`, `log(63/32)`; abstract gauge-covariant block-spin descent, upward step, tower bootstrap and Cor. 102 (Prop. G6); Haar-refinement split `S(n',n; 1, (n'/(bn))^4)` exact for every compact group (Wilson at `β ≠ 0` is not a Haar refinement); top-step Wilson H2 in the curvature range `24D|β| < κ_G` with `C_A = 1/((1−η)(1−α_{n'}))`, `C_B = (n'/(bn))^4/(1−q²−η)`, `q²+η < 1`; Smith deterministic purity/twist algebra with `2/137` and `1708/25`; curvature strong-coupling windows `β_W < (2/29)Dκ_G`, `Dκ_G/24`, `Dκ_G/21`; Cor. 322 `D|β| ≤ κ_G/48` gives `BP(2, 21/32)` and torus-limit gap `≥ 21/(2500 e²) > 1.13·10^{-3}`. **None of these discharges any per-`G` analytic leaf.**

---

## 5. SU(2)-only steps and the kill test

A claimed lift must pass this test: **exhibit one compact simple `G` and one proof step that uses a non-uniform constant or SU(2)-only identity.** The known non-lifting steps:

1. Scalar six-staple sum (`Σ staples = sW`), central one-link law, Bessel-ratio convolution eigenvalues `a_d = I_d/I_1`; Lemmas 158, Theorems 160-161/164, Corollaries 165-166, Proposition 168 are SU(2)-only. For SU(3), `Sp(n) n≥2` and exceptional groups a sum of six unitaries is not scalar × unitary; convolution acts as a matrix on isotypic multiplicities.
2. Sharp quarter `Λ_SU2(r) = 1/2` for all `r`; fails for `G≠SU(2)` (SU(3) `C ≥ 2`; adjoint `C_G ≥ √d_G/2`).
3. `X² = −I/2`; not scalar for `G≠SU(2)`.
4. `D = 2`, `κ_G = 1`, `|Z| = 2` twist numerics; general centre size differs, trivial centre empty.
5. Exterior route `w_ρ c_G < 1`; fails SU(3) fundamental (`99/(8π²) > 1`).
6. Cor. 166 window `k ≥ 12`, `0 ≤ β_W ≤ k+2`, `2n+4 ≤ L ≤ exp(2^k/(17k))`; SU(2)-only partial `BP(n,1/2)`.
7. Fixed-torus actual-Wilson `(H2)` results (zero-coupling margin `1+2/n`, small-coupling `A'` `(H2)` at `C_A' = (n'+1)/(n'+2) < 1`, `C_B' = 3/2`, four-block Schur `K_g` floor `C_A ≥ 1/λ_min(L_KK)`); restricted SU(2) actual-Wilson, not uniform, not all-groups.

No claimed all-groups proof in the accepted corpus passes this test; the lift remains `OPEN`.

---

## 6. Errata

| # | Issue | Corrected consumer statement |
|---|---|---|
| E1 | All-groups lift written as one leaf with "no numerical constant". | It is a per-`G` nine-component bundle with group-dependent constants `D, h^∨, ℓ_ρ, κ_G, |Z|, d_G`. |
| E2 | Two bundle conventions (8/9 coarse vs 11/12 statement-locked; 7/8 with printed Balaban package accepted). | Quote both with convention tags; all agree every leaf is `OPEN`. |
| E3 | Inherited `C_* = 1708/25` gap `0.0026312/ℓ_0` quoted as sharp. | Sharpest conditional lower bound is `93/(20000ℓ_0) = 0.00465/ℓ_0`; old constant valid but non-sharp. |
| E4 | Two-sided `E+-` called the source-faithful Smith seed. | Source-faithful seed is one-sided `E+`; `E+-` is strictly stronger and does not follow from `E+`. |
| E5 | Superseded OPE channel margin `σ = 1, κ < 1`. | `σ_fixed(κ) = max(1, κ)`, `< 2` iff `κ < 2`; `κ+η ≤ 2` at `m=1, d=6`. |
| E6 | SU(3) ratio `2D/κ_G` printed as `3/(3/2) = 2`. | `2D/κ_G = 2·3/(3/2) = 4`; non-uniformity conclusion unchanged. |
| E7 | Exponent written `e^{-2/137·8} = e^{-1/548}`. | Correct exponent is `(2/137)/8 = 1/548`; numeric values unchanged. |
| E8 | Wording implying Cor. 166 is a hypothesis of the all-groups conditional theorem. | The theorem's hypotheses are `(BP^G_loc)`/`BP`/`BP^0`/`(H1)+(H2)` plus `(Gs),(Ws),(Us)` and existence inputs; a Cor. 166 analogue is needed only for a smoothing-based proof of `(H1)`. |
| E9 | Twist bound `0.99817518…` quoted as the sector lower bound. | `0.99817518… = √(2e^{-1/548}−1)` is the **2-sector pair** value; the full **8-sector** worst-case positivity bound is `√(8e^{-1/548}−7) = 0.9926800…` (mean-square `0.98541477…`). Total-flux bounds `Q_n ≤ e^{1/548}`, `p_0 ≥ e^{-1/548}` are unaffected. |
| E10 | All-groups lift read literally as `∀G` including SU(2) while the graph counts assume a residual lift. | Lock the reading: residual/lift reading (`G ≠ SU(2)` extension) gives `CLAY_SU2` 8 leaves/8 cuts and `CLAY_ALL_G` 9 leaves/9 cuts; literal reading makes `ALL_G_LIFT ⇒ CLAY_SU2` and gives the 1-leaf/1-cut bundle `{ALL_G_LIFT}`. The edge `{CLAY_SU2, ALL_G_LIFT} → CLAY_ALL_G` is one-way sufficiency, not a biconditional. |
| E11 | The lift described as "optional". | Optional only for the SU(2)-only sub-target; mandatory for the official all-compact-simple-groups target. |
| E12 | Improved gap constant `m_*^{imp} = ϖ/(16e²ℓ)` attributed to the all-groups conditional theorem. | That theorem gives `m_* = 16ϖ/(625e²ℓ)`; `m_*^{imp}` is a separately repaired project constant (`625/256` ratio). |
| E13 | Kill test phrased as "a non-uniform constant". | Per-`G` constants are allowed; a violation is a SU(2)-only identity, representation-specific value, or unproved `G`-uniform step claimed for all `G`. |
| E14 | Missing-hypothesis register read as exhaustive. | It is a consumer frontier; add open general-`G` items SC-G (strong-coupling sharp ranges/`(M°)`), CP-G (`(CP)` and trivial-centre small-torus), EA-G (effective action across scales), M3-G (intermediate-law fibre margin); the register is not claimed exhaustive or minimal. |

---

## 7. Verification and reproducibility

A deterministic pure-standard-library checker recomputes the finite graph bundles/cuts/minimality, all 14 group rows and structural inequalities, the Smith-E/BP_loc/H2 constants with exact fractions and 80-digit decimal brackets for elementary logs/exponentials, the twist/exterior arithmetic, and the bridge-DAG label ceiling and cut theorem; it also injects 12 corruption controls (wrong group endpoint, dropped all-groups-lift premise, injected shortcut edge, wrong `C_*`, wrong gap coefficient, inverted ratio, corrupted `C_opt` bracket, promoted verdict, dropped existence premise, wrong twist factor, single-atom verdict, injected core-to-target leak) and requires each mutated suite to fail. Final status: **191 checks passed, 0 failed** (179 assertions + 12 controls). First-run failures were test-logic defects (exponential sign, log orientation, wrong comparator pair, status-string mismatch, and a cut-index key error on the injected shortcut), diagnosed and fixed without weakening any assertion; no genuine mathematical failure was found. All source computations are exact or outward-bracketed; no numerical evidence is used for any actual-Wilson claim.

**Final verdict:** the all-groups lift is an `OPEN` per-group bundle; the group-independent conditional core and exact constants are certified, the SU(2)-only analytic islands and nine missing hypotheses are named, and every actual 4D Wilson target remains `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
