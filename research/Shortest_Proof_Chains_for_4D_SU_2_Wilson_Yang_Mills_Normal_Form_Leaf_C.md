# Shortest Proof Chains for 4D SU(2) Wilson Yang-Mills: Normal Form, Leaf-Completeness Correction, and Failing Lemmas

**Theme:** principal

## 1. Result summary

We give an independent finite proof-system certificate for the shortest known conditional proof chains toward a 4D SU(2) Wilson quantum field theory with mass gap. Every actual-Wilson input on those chains remains open; no existence, mass-gap, or Clay theorem is proved here.

Three results are established by exhaustive finite graph enumeration and exact rational/high-precision arithmetic (95 checks, 0 failures):

1. **Exact shortest bundles and cuts in the 56-node consumer DAG.** The DAG is acyclic; it has exact minimal open-leaf bundle counts `1 / 6 / 7 / 1 / 7 / 7` for the Wall-I gap, Wall-II gap, gap target, axiomatic existence, SU(2) Clay target, and all-group target. The unique smallest gap bundle is the single leaf `E` (Smith's partition-function defect); the unique smallest complete SU(2) bundle is the 8-leaf existence pack plus `E` (cardinality 9; the next smallest has size 10). Minimal cut-set counts are `18`, `26`, and `27`. A singleton `{E}` is not a cut of the gap target because an E-free Wall-II bundle of size 2 bypasses it.
2. **A shortest-chain normal form across all known routes.** Every decomposed route to a complete nontrivial 4D SU(2) Wilson QFT with mass gap has at least one open existence-side and one open mass-gap-side obligation. No route has 0 or 1 decomposed open leaf. The minimum decomposed count is **2**, attained by exactly three two-wall routes: cutoff-scaling `{(E-OS),(UG-W)}`, atomized OS `{UCE-EXIST,UCE-GAP}`, and v4 `{(W),(M°)}`. The unique one-compound-leaf route is the OS/AQFT chain with compound leaf `UCE`. On the Smith side the shortest fully decomposed route has 4 open leaves (scalar-sector QFT content plus gap); all-field Wightman content plus gap needs 8.
3. **Two inherited-claim corrections.** (i) The 56-node consumer DAG's 8-leaf existence bundle omits the Remark 4.7 reading `R47` and the `UV_FEAS` side node later identified in the corrected UV-OS consumer graph. Adding `R47` at that granularity raises the existence bundle to 9 open leaves and the complete SU(2) bundle to 10 (`UV_FEAS` is constructible). (ii) The OS/AQFT reduction proves only the forward implication `L0+L1+L2+L3+UCE ⇒ QFT with mass gap`; an "if and only if UCE" converse is not proved, and one of L0-L3 is a quoted literature blueprint rather than a freshly proved node.

## 2. Exact shortest-chain data

### 2.1 Consumer DAG (56 nodes, 16 rules)

| Target | Minimal bundles | Bundle sizes | Minimal cuts |
|---|---:|---|---:|
| Wall-I gap | 1 | `[1]` | - |
| Wall-II gap | 6 | `[2,3,3,3,4,5]` | - |
| Gap target | 7 | `[1,2,3,3,3,4,5]` | 18 |
| Axiomatic existence | 1 | `[8]` | - |
| SU(2) existence + gap | 7 | `[9,10,11,11,11,12,13]` | 26 |
| All compact simple groups | 7 | `[10,11,12,12,12,13,14]` | 27 |

The unique size-1 gap bundle is `{E}`; the unique size-9 complete bundle is the existence pack `{BALABAN_B1_B3, I1_OPE, I2_STRESS, SP_BRIDGE, E1_O4_COV, E4_CLUSTERING, WIGHTMAN_FIELDS, STRESS_TENSOR}` plus `{E}`. Minimum proof depth to the Gap target is 1 (via the cross-wall rule `{H2_DIAG_IR, FT_W}`), to the Wall-I gap is 1, the Wall-I route to Gap has depth 2, and to SU(2) Clay has depth 3. Closing none of the 26 open leaves derives no target.

### 2.2 Refined UV-OS and OPE frontiers

Removing the non-open premises `UV_FEAS` (constructible) and `H1` (quoted), the corrected source frontiers give open-leaf counts:

| Target | Open leaves, base → OPE-refined |
|---|---:|
| `OS_BASE` | 2 |
| `OPE_WORD` | 3 |
| `STRESS_WARD` | 3 → 6 |
| `GAP_H` | 3 |
| `E1_SCALAR`, scalar QFT content + gap | 4 → 7 |
| `E1_FRAME` | 7 → 10 |
| `WIGHTMAN_ALL` | 8 → 11 |
| `WALL2_GAP` | 3 |
| `CHANNEL_IB` | 4 |

The corrected raw frontier of `OS_BASE` is `{BAL, R47, UV_FEAS}`; `R47` and `UV_FEAS` appear nowhere in the 56-node DAG, which is the leaf-completeness correction above.

### 2.3 Route comparison

| Route | Existence-side open leaves | Gap-side open leaves | Total |
|---|---|---|---:|
| Smith mass-gap route (published DAG) | 8-leaf pack | `{E}` | 9 |
| Smith mass-gap route (with `R47` repair) | 9 open leaves | `{E}` | 10 |
| Smith mass-gap route refined scalar | `{BAL,R47,I2}` | `{E}` | 4 |
| Smith mass-gap route refined all fields | 7 leaves | `{E}` | 8 |
| Smith mass-gap routeI diagonal (+ repair) | 10 leaves incl. limit/regularity | `{H2_DIAG_IR}` | 12 |
| Cutoff-scaling | `{(E-OS)}` | `{(UG-W)}` | **2** |
| OS/AQFT atomized | `{UCE-EXIST}` | `{UCE-GAP}` | **2** |
| v4 one-cube | `{(W)}` | `{(M°)}` | **2** |
| OS/AQFT compound | `{UCE}` | compound | **1** |

The finite theorem is the exhaustive enumeration behind this table; it does not bound proofs outside the accepted corpus.

## 3. Constants re-verified

All constants below were re-derived with exact `Fraction` arithmetic and rational series bounds (logarithms via the atanh series with tail bounds; `e` via factorial series; `J_1` via alternating rational Taylor):

- **mass-gap route:** `C_*=1708/25`, `D*=2/137`, `q=C_*D*=3416/3425`, `1−q=9/3425`; `log(3425/3416)∈(0.002631195,0.002631196)`. Exact integer powers give `δ_10^max=9.892662648327×10⁻⁴ > 1/8192=1.220703125×10⁻⁴ > δ_11^max=6.686121378372×10⁻⁵`. The defining `Φ_*` equation changes sign between `0.0027115718` and `0.0027115719`, bracketing `x_*`; `η*=e^{1/2055}−1=4.867364226148×10⁻⁴`, `δ*=e^{x*}−1=2.715251454291×10⁻³`, ratio in `(5.578,5.579)`. `512/(2/137)=35072`, `x_*/(1/8192)=22.2132`, `log(63/32)∈(0.6773988,0.6773989)`. Sharper sequence `C_new=426149/6250`, `q_new=426149/428125`, `1−q_new=1976/428125 > 23/5000 > log(3425/3416)`.
- **mass-gap routeI:** `ϖ=min(1/2,1/C_A)/Γ ≤ 1/2`, equality iff `C_A≤2, Γ=1`; ceilings `m_*≤8/(625e²ℓ)=0.0017322916/ℓ`, `m_*^{imp}≤1/(32e²ℓ)=0.0042292276/ℓ`; ratio `625/256=2.44140625`; matched-length gain over the Smith-E constant exceeds `1.6`.
- **Parameter feasibility:** the exact failing witness is `45/686 > 201/10000`; it is constructible at `β_B=1/7` since `(3/2)(15/343)=45/686 ≤ 15/49`, admissible at `β_B=1/10`, and fails at `β_B=1/100`.
- **Finite-lattice SU(2) series:** `t_{1/2}=β/2−β³/48+β⁵/768+O(β⁷)`, `t_1=β²/8−β⁴/128+O(β⁶)`, `Var(W_{1×1})=1−β²/8+5β⁴/384+O(β⁶)`; `3.8317059<j_{1,1}<3.8317060`; `(c_{1/2}/c_0)²/2=x²/2−x⁴/6+O(x⁶)=β²/8+O(β⁴)`.
- **Cutoff-scaling family:** `Δ_N=N log((2N+1)/(2N−1))∈(1,2N/(2N−1)]`; `1/4096−1/4097=1/16781312`; `1/4097<2/137`; `1/4097` vs `2/137` ratio `8194/137`; `15 log2=10.3972077 > 2/137` (factor 712.21).
- **Density/counts:** block count `N_P=6n²(n+1)²`, `N_P(1)=24`, `2N_P≤48n⁴`, factor 16 over the older 768 constant; channel exponent `σ(7,d;0,0)=(7,3,2,1)` at `d=0,4,5,6`.

## 4. Precise failing lemmas (open)

1. **`E` (Smith partition-function defect).** `∃ℓ0∈2M_Bℕ, ∃K≥1: D_N(h;ℓ0)=16 log Z_N(ℓ0)−log Z_N(2ℓ0) ≤ 2/137` for all `N≥K`. It is the unique shortest Wall-I input; under it `q≤3416/3425`, `δ_j≤C_*^{-1}q^{2^j}`, and `gap ≥ ℓ0^{-1}log(3425/3416) > 0.002631195/ℓ0`.
2. **Smallest E-free Wall-II bundle.** `{H2_DIAG_IR, DEF44_LIMIT, REG_AC}` (or the `BP_LOC` and One-Cube size-3 variants); the cross-wall shortcut `{H2_DIAG_IR, FT_W}` of size 2 still leaves `FT_W` open. Conditional gap floor `ϖ/(16e²ℓ)≤1/(32e²ℓ)<0.004229228/ℓ`.
3. **`UCE` (Uniform Continuum Estimate).** (1) UV-OS tightness and subsequential nonzero OS limit satisfying (E0)-(E3); (2) uniform physical mass gap `a(β)^{-1}m_Λ(β)≥m_*>0` uniformly in volume with clustering and unique vacuum; (3) nontriviality and Wightman axioms. Forward implication only; status open.
4. **`(UG-W)` and `(E-OS)`.** `(UG-W)`: `∃c>0,N_0,s_0` with `−N log(λ_1/λ_0)(β_N)≥c` for all `N≥N_0,s≥s_0` on boxes of lattice side `T_N=⌊Ns⌋`, lattice spacing `1/N` (equivalently `γ_{N,s}≥c/N`); together with a reflection-positive continuum/thermodynamic limit and OS reconstruction `(E-OS)`, Theorem 1 gives mass gap `≥c`. Both open.
5. **v4 alternative.** `(M°)` (`ψ_T≤1/4097` along tuning with `T0≤Nt0`) plus `(W)` yields gap `≥t0^{-1}log(63/32)>0.677/t0`; both open.

## 5. Scope

All finite graph, shortest-chain, cut-set, and exact-arithmetic statements are proved only about the encoded conditional rule system and the listed constants. Every actual 4D SU(2) Wilson input - `E`, `(H2)_diag`/its IR-restricted form, `DEF44_LIMIT`, regularity, `UCE`, `(UG-W)`, `(E-OS)`, `(W)`, `(M°)`, existence, mass gap - and the Clay problem remain open. Reproducible companion code is a pure Python 3 standard-library script with deterministic exact/rational checks and no external reads or network.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
