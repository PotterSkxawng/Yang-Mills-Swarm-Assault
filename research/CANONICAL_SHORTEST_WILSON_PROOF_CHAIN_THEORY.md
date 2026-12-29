# Canonical shortest actual-Wilson proof chain: primal-dual shortest-proof theorem, node-census adjudication, exact leaf status, and smallest-leaf obstruction

## Integrator card

- **Exact claims and labels.**
  1. **`PROVED` (finite graph and tropical duality; 88 deterministic checks pass, 0 fail; pure standard-library certificate).** The canonical actual-Wilson proof graph has **41 unique names, 16 AND-rules, 43 support edges, acyclicity**, and the following exact shortest proof lengths in open leaves: **OS_BASE = 5, E_PLUS = 1, GAP_SEED = 6, GAP_H2 = 4, BRIDGE_H2 = 11, WIGHTMAN_SCALAR = 7, WIGHTMAN_ALL = 11** (also E1_SCALAR = 7, E1_FRAME = 10, BAL_FULL = 4). Each length is certified primally by exact minimal bundles and dually by an explicit feasible potential `w` (`w(open leaf)=1`, `w(base)=0`, `w(head) ≤ Σ w(premises)` on every rule, tight on 14 of 16 rules, strict only on the two longer E routes), proving no shorter proof exists.
  2. **`PROVED` (exact bundle and cut-family theorem).** Minimal bundles: `OS_BASE` 1 of size 5; `E_PLUS` 6 of sizes `[1,1,1,1,3,5]`; `GAP_SEED` 6 of sizes `[6,6,6,6,8,10]`; `GAP_H2` 1 of size 4; `BRIDGE_H2` 1 of size 11; `WIGHTMAN_SCALAR` 7 of sizes `[7,7,7,7,7,9,11]`; `WIGHTMAN_ALL` 7 of sizes `[11,11,11,11,11,13,15]`. Exact minimal cut families: `OS_BASE` 5 singletons; `E_PLUS` 15 size-6 cuts `{E_SEED,CB0,CB1,UPT,x,y}` with `x ∈ {CF_SN,REF_KP,L7_TAIL_TRUNC}`, `y ∈ {O4a,O4bplus,O4c,UNIF_C2,V4_P}`; `GAP_SEED` 20 = 5 OS5 singletons ∪ 15 E-cuts; `GAP_H2` 4 singletons; `BRIDGE_H2` 11 singletons; `WIGHTMAN_SCALAR` 21 = 6 singletons ∪ 15 size-7 E-cuts; `WIGHTMAN_ALL` 25 = 10 singletons ∪ 15 size-7 E-cuts. Every bundle is sufficient and deletion-minimal; every cut blocks and is inclusion-minimal; blocker duality `b(b(B))=B` holds.
  3. **`PROVED` (shortest-chain non-uniqueness; `COUNTEREXAMPLE` finite-graph only to uniqueness readings).** `GAP_SEED` has **4** shortest 6-leaf bundles `OS5 ∪ {e}`, `e ∈ {E_SEED,CB0,CB1,UPT}`; `WIGHTMAN_SCALAR` and `WIGHTMAN_ALL` have **5** shortest bundles (`e ∈ {E_HYP,E_SEED,CB0,CB1,UPT}`); `E_PLUS` has 4 shortest size-1 bundles. `E_SEED` is the source-faithful canonical representative, not a unique shortest proof.
  4. **`PROVED` (node-census adjudication; notation erratum E-CENSUS).** **41 unique names = 28 pure open leaves + 1 hybrid `E_HYP` (open leaf OR rule head `E_HYP ← E_PLUS`) + 2 base (`BAL_PRINT` imported printed input, `UV_FEAS_ETA` constructible) + 10 other derived.** Typed-role counts are **29 open-leaf tokens (28 pure + 1 hybrid) + 11 rule-head tokens (10 other + 1 hybrid) + 2 base = 42 role assignments**, overlapping exactly in the hybrid `E_HYP` (42 − 1 = 41 unique names). The prose phrase “41 nodes = 29 open leaves + 2 base + 10 derived” conflates roles with names; no rule, bundle, or cut changes. Shortest lengths and bundles `GAP_SEED = 6`, `WIGHTMAN_ALL = 11`, `GAP_H2 = 4` are unchanged. Hybrid mis-handling changes only non-shortest structure: WIGHTMAN_ALL is 7 bundles/25 cuts correctly, 1 bundle/11 cuts if `E_HYP` is open-only, and 6 bundles/25 cuts if derived-only; minimum length remains 11.
  5. **`PROVED` (exact leaf-status census).** 29 open-leaf tokens = **28 `OPEN` + 1 `PROOF SKETCH WITH GAPS` (`R47`)**, with 0 closed leaves; 1 imported printed input and 1 constructible base node. **16 mandatory leaves** (singleton cut of at least one target: OS5, `I2`, `SD_FRAME`, `WARD_FRAME`, `AN_FRAME`, `SHARP_TIME`, `H1`, `H2_DIAG`, `DEF44_DIAG`, `REG_Z_AC`, `FB`, `RB`) vs **13 E-supply alternative leaves** (`E_HYP` plus 4 singleton routes, 3 polymer leaves, 5 O4 leaves; none is a singleton cut). `E_HYP` is the unique dual-role leaf; no `E_HYP → E_PLUS` edge exists. Every leaf occurs in at least one minimal bundle and one minimal cut.
  6. **`PROVED` (presentation-invariance theorem).** An explicit support map sending all 12 E-route leaves to `E_HYP` maps every canonical bundle onto the unique minimal bundle of the 17-leaf statement-locked quotient. Minimum proof lengths agree on 8 matched targets (5, 6, 4, 11, 7, 7, 10, 11), while bundle/cut counts are presentation-dependent: GAP_SEED 6/20 → 1/6; E1_SCALAR and WIGHTMAN_SCALAR 7/21 → 1/7; E1_FRAME 7/24 → 1/10; WIGHTMAN_ALL 7/25 → 1/11. `OS_BASE` 1/5, `GAP_H2` 1/4, `BRIDGE_H2` 1/11 are invariant.
  7. **`PROVED` (exact arithmetic) + `COUNTEREXAMPLE` (abstract/model class only) - smallest-leaf obstruction.** On the shortest 6-leaf OS+gap chain the source-faithful missing lemma is `E_SEED` (one-sided `E+`: `∃` admissible `ℓ0`, `∃K≥1`, `∀N≥K`: `D_N(h;ℓ0)=16 log Z_N(ℓ0)−log Z_N(2ℓ0) ≤ 2/137`). Abstract OS + mass-gap axioms do not force it: low-temperature 2D Ising is OS/gapped but has `D_inf^(2) → 3 ln 2 > 2/137`; a reflection-positive two-sector model has `D_N = 15 ln 2 > 2/137` (ratio to `2/137` in `(712,713)`); a flat-cyclic pure-link model has `45 ln 2 > 30 > 2/137`. These witnesses do not refute actual 4D SU(2) Wilson. The exact minimal cut set of the shortest chain has 20 sets (5 OS5 singletons + 15 size-6 E-side cuts); no singleton cut isolates only `E_SEED`.
  8. **`OPEN` (actual Wilson).** Every actual 4D SU(2) Wilson leaf and top target - `B5_READING`, `B6_READING`, `SMITH_4.5`, `SMITH_5-11`, `R47`, `E_SEED`, `E_HYP`, `I2`, `H1`, `H2_DIAG`, `DEF44_DIAG`, `REG_Z_AC`, `FB`, `RB`, frame/sharp-time leaves, and all E-route leaves - remains `OPEN`. No actual 4D SU(2) Wilson existence, Wightman, mass-gap, or Clay theorem is proved or refuted.
- **Scope.** Finite AND-OR graph algebra, tropical shortest-hyperpath duality, exact rational/interval arithmetic, quantified theorem cards, and abstract/model-class non-derivability. Actual-Wilson theorem cards are conditional on their named open leaves.
- **Constants.** `2/137`; `C*=1708/25`; `q=3416/3425`; `1−q=9/3425`; `3/274+1/274=2/137`; `log(3425/3416) ∈ (0.002631195,0.002631196)`; `363/50000=0.00726`; `C_exp=68.004180688439...`; `q_exp=0.992761761875...`; `1/4097`; `15·(128/137)−14=2/137`; `5/2 < exp(128/137)=2.545447754... < 3`; `3 ln 2 > 2/137`; `15 ln 2/(2/137) ∈ (712,713)`; `45 ln 2 > 30 > 2/137`; `R47` DS1 thresholds at `A=4`, `bar_e_*=1999/1000`: fixed `1001/2000=0.5005`, LIT `2001/2000=1.0005`, witness `E=101/100` exceeds both; `R1(1/7)=15/49`; `R2(1/7)=15/64`; `varpi=min(1/2,1/C_A)/Γ ≤ 1/2`; `m*_imp=varpi/(16 e²ℓ)`; `625/256=2.44140625`; `log(63/32) ∈ (0.6773988,0.6773989)`.
- **Artifacts.** Deterministic pure-standard-library certificate with 88 checks, 0 failures, covering graph census, Boolean normal forms, exact bundles/cuts, primal-dual shortest lengths, leaf-status/incidence, presentation invariance, exact rational/exp/log witness inequalities, and consumer-card exactness.
- **One-line public summary.** The canonical shortest 4D SU(2) Wilson proof chain is certified primally and dually (6 open leaves for OS+gap, 11 for full Wightman+gap, 4 for the independent Wall-II gap), the node census and leaf status are adjudicated exactly, and the smallest missing analytic lemma on the shortest chain is isolated as the one-sided finite-box seed `E+`; every actual-Wilson leaf remains open.
- **Opening exploited.** Accepted canonical shortest-chain certificate, exact-envelope gap constant, consumer errata, and seed-split results; this report adds a tropical dual lower-bound certificate, exact leaf-status/incidence theorem, shortest-chain non-uniqueness, presentation-invariance theorem, and an explicit non-derivability obstruction for `E_SEED`.
- **Ledger effect.** Theory deliverable complete for the shortest actual-Wilson proof chain; all actual-Wilson leaves remain `OPEN`; no Clay claim.

---

## 1. Exact quantified theorem cards (conditional on named open leaves)

### 1.1 Existence-OS core (`OS_BASE`)

Along the exact-shooting Wilson family `(Λ_N, a_N=L^{−N}, β_N(h))` on finite 4D tori with admissible dyadic sides `ℓ_N=2^{j_N}ℓ_0`, `ℓ_0 ∈ 2M_Bℕ`, `N2^{−j_N}→0`:

> If `BAL_FULL ∧ R47 ∧ UV_FEAS_ETA`, then there exist a common extraction and a limiting hierarchy `S_n` for the gauge-invariant scalar dictionary containing the curvature density, satisfying `E0'` tempered linear growth, `E2` reflection positivity, `E3` symmetry, translation invariance, `B4` covariance, derivative/contact extension, renormalized gauge-invariant local fields of all dimensions, the scalar short-distance law, nontriviality, and a separable Hilbert space `H ≥ 0` with vacuum `Ω` and Hamiltonian/translation semigroup. `I1`, `I2`, `E_HYP`, `E_SEED`, `H1`, `H2`, `FB`, `RB` are not used.

`BAL_FULL = BAL_PRINT ∧ B5_READING ∧ B6_READING ∧ SMITH_4.5 ∧ SMITH_5-11`; `BAL_PRINT` is imported printed input (not an open analytic leaf); `UV_FEAS_ETA` is constructible (`β_B=1/7`, then `γ` small with `η=C_1φ(γ) ≤ A_L/2`, `D_η/(h−ρ_η) ≤ R1`, `D_ηG_η ≤ R1`, `R1(1/7)=15/49`, `R2(1/7)=15/64`).

### 1.2 Gap cards (`GAP`, `GAP_SEED`)

> **Terminal clustering (`E_HYP`).** Under `OS_BASE ∧ E_HYP` (or an `E_PLUS` route via the one-way implication `E_PLUS ⇒ E_HYP`), `ker H = ℂΩ` and `spec H ⊂ {0} ∪ [m,∞)` for every rate `0 < m ≤ Δ_⊥`; equivalently `Δ_⊥ > 0` (conditional on existence).

> **Quantitative seed gap (`GAP_SEED`).** Under `OS_BASE ∧ E_SEED`, with `s_seed=2/137`, `D_N(h;ℓ_0)=16 log Z_N(ℓ_0)−log Z_N(2ℓ_0)`, `Q=C sup_{M≥K} D_M(h;ℓ_0)` and `C=C_exp`: `q_exp=C_exp·(2/137)=0.992761761875...<1`, and for every `N ≥ K`, `j ≥ 0`: `δ_{j+1} ≤ C_exp δ_j²`, `0<δ_j ≤ C_exp^{−1} q_N^{2^j}`, `gap(H_{T^(j)}) ≥ ℓ_0^{−1} log(1/q_N) ≥ ℓ_0^{−1} log(1/Q) ≥ ℓ_0^{−1} log(1/q_exp) > 363/(50000ℓ_0)`, with excited trace `θ(2^{j−1}ℓ_0/a_N) ≤ (2/C_exp) q_N^{2^{j−1}}`. The rate `m_{ℓ_0}=ℓ_0^{−1}log(1/Q)` is uniform in `N≥K` and satisfies `Δ_⊥ ≥ m_{ℓ_0}`.

`E_SEED` is one-sided (`D_N ≤ 2/137`), source-faithful `E+`; the two-sided `E±` (`|D_N| ≤ 2/137`) is strictly stronger and separated by `log Z_r ≡ −1/15` (`D ≡ −1 ≤ 2/137` while `|D| = 1 > 2/137`).

### 1.3 Wightman and Wall-II cards

> **Scalar Wightman with gap (`WIGHTMAN_SCALAR`).** Under `OS_BASE ∧ E_HYP ∧ I2` (or the same with an `E_PLUS` route): scalar-sector `O(4)` covariance on tests vanishing on coincidence diagonals, Poincaré representation, and scalar Wightman axioms with gap on `H_0`; `I1` is excluded (OPE only).

> **All-field Wightman with gap (`WIGHTMAN_ALL`).** Add `SD_FRAME`, `WARD_FRAME`, `AN_FRAME`, `SHARP_TIME` (and the one-way `E_PLUS ⇒ E_HYP` route if used).

> **Independent Wall-II gap (`GAP_H2`).** Assuming the quoted One-Cube implication, under `H1 ∧ H2_DIAG ∧ DEF44_DIAG ∧ REG_Z_AC` with uniform `C_A<∞`, product `Γ<∞`, `varpi=min(1/2,1/C_A)/Γ ≤ 1/2`, nontrivial diagonal Def.-44 limit and uniform `Z`/AC regularity, every Def.-44 limit has continuum spectral gap `m*_imp = varpi/(16e²ℓ) ≤ 1/(32e²ℓ)=0.004229228.../ℓ`. Improved rate `m*_imp` uses `n_k → ∞`; old constant `m* = 16varpi/(625e²ℓ)`, ratio `625/256`. This route supplies neither `E` nor existence; `H1` is open outside the quoted Cor.166 tower range (`k≥12`, `0≤β_k≤k+2`, `2n_0+4≤L_{0,k}≤exp(2^k/(17k))`, `varpi_0=1/2`).

> **OS + Wall-II bridge (`BRIDGE_H2`).** Under `OS_BASE ∧ GAP_H2 ∧ FB ∧ RB` (unique 11-leaf bundle).

### 1.4 Open-leaf quantifier/uniformity ledger

| Leaf / group | Exact quantifier / uniformity clause | Status |
|---|---|---|
| `B5_READING`, `B6_READING`, `SMITH_4.5`, `SMITH_5-11` | Balaban (B5)/(B6) and Smith §4.5/§5-11 source-reading sub-premises | `OPEN` |
| `R47` | Smith Remark 4.7 reading of (B4): comparisons (2.6), summation (2.46) `κ_*≥7`, upper half (0.31), lower-half windows `m ≥ n0 = ceil(8E/A_L)` and envelope; DS1 thresholds `E < A/2 − e_*/2` (LIT) and `E ≤ 3A/8 − e_*/2` (fixed `A/4`), `v=γ^{−2}≥e^{20}`, `η=C_1φ(γ)≤A/2` | `PROOF SKETCH WITH GAPS` |
| `E_SEED` | `∃` admissible `ℓ0 ∈ 2M_Bℕ`, `∃K≥1`, `∀N≥K`: `D_N(h;ℓ0) ≤ 2/137` one-sided along the Smith tuning; equivalently `D_∞ < 2/137`, or one-cutoff `D_K ≤ 3/274` and `C_B e^{−dK} ≤ 1/274` | `OPEN` |
| `E_HYP` | `∃m>0` terminal clustering (Hyp. 10.16) on `A_+`; equivalent to `Δ_⊥>0` conditional on existence; `E+ ⇒ E_HYP` one-way only | `OPEN` |
| `I2` | increment-birth / stress-Ward input; C14 alternative `{I1_EXT,OPE_EXT,SUB,FLOOR}` is sufficient only and not on the shortest chain | `OPEN` |
| `H1`, `H2_DIAG`, `DEF44_DIAG`, `REG_Z_AC` | `H1`: coarse `BP(n0,1/2)` along tuning, open outside quoted range; `H2_DIAG`: uniform `C_A`, product `Γ`; `DEF44_DIAG`: nontrivial diagonal Def.-44 limit; `REG_Z_AC`: uniform `Z`/AC regularity | `OPEN` |
| `FB`, `RB` | fine-block / coarse-block boundary inputs | `OPEN` |
| `SD_FRAME`, `WARD_FRAME`, `AN_FRAME`, `SHARP_TIME` | frame Schwinger-Dyson/list control; frame Ward identity; two-frame annulus/analyticity; sharp-time fields and contacts | `OPEN` |
| `CB0`, `CB1`, `UPT` | exact block pushforward `X≤1/8192` or gap `≥b`; rank-aware terminal budget `δ≥δ_min(m,E)` with `K=e^{τ−E}`, or `X_fine≤1/8194`, or `m_eff≤m_*(X)`, `X≤x_*`; uniform polymer transfer/all-torus KP bound, direct wrapping | `OPEN` |
| `CF_SN`, `REF_KP`, `L7_TAIL_TRUNC` | weighted spin-network cumulant KP norm; fixed terminal-scale reference independent of `N`; L7 polymer tail truncation | `OPEN` |
| `O4a`, `O4bplus`, `O4c`, `UNIF_C2`, `V4_P` | O4/pinning gate premises; uniform `c_2`; `v_4` pressure/pinning | `OPEN` |

---

## 2. Node-census adjudication

| Quantity | Count |
|---|---:|
| Unique names | **41** |
| Pure open leaves (not rule heads) | 28 |
| Hybrid `E_HYP` (open leaf AND rule head) | 1 |
| Base (`BAL_PRINT`, `UV_FEAS_ETA`) | 2 |
| Other derived nodes | 10 (`BAL_FULL, OS_BASE, E_PLUS, GAP_SEED, GAP_H2, BRIDGE_H2, E1_SCALAR, WIGHTMAN_SCALAR, E1_FRAME, WIGHTMAN_ALL`) |
| Distinct rule heads | 11 (10 other + hybrid `E_HYP`) |
| Open-leaf role tokens | 29 (28 pure + hybrid) |
| Rule-head role tokens | 11 (10 other + hybrid) |
| Base role tokens | 2 |
| Typed-role sum | 42; minus 1 hybrid overlap = 41 unique names |

`E_HYP` supports both `{E_HYP}` and `E_PLUS → E_HYP`; the rule is one-way. Shortest lengths 6/11/4 and all shortest bundle families are unaffected. Hybrid handling affects only non-shortest structure: WIGHTMAN_ALL 7 bundles/25 cuts (correct), 1/11 (open-only), 6/25 (derived-only), minimum 11 in all cases.

---

## 3. Exact bundles, cuts, and tropical shortest-proof theorem

Let `OS5={B5_READING,B6_READING,SMITH_4.5,SMITH_5-11,R47}`, `X3={CF_SN,REF_KP,L7_TAIL_TRUNC}`, `Y5={O4a,O4bplus,O4c,UNIF_C2,V4_P}`, `F4={SD_FRAME,WARD_FRAME,AN_FRAME,SHARP_TIME}`.

**Boolean normal forms.**
- `OS_BASE = OS5`.
- `E_PLUS = E_SEED ∨ CB0 ∨ CB1 ∨ UPT ∨ (⋀X3) ∨ (⋀Y5)`.
- `GAP_SEED = OS5 ∧ E_PLUS`.
- `GAP_H2 = H1 ∧ H2_DIAG ∧ DEF44_DIAG ∧ REG_Z_AC`.
- `BRIDGE_H2 = OS5 ∧ GAP_H2 ∧ FB ∧ RB`.
- `WIGHTMAN_SCALAR = OS5 ∧ (E_HYP ∨ E_PLUS) ∧ I2`.
- `WIGHTMAN_ALL = OS5 ∧ (E_HYP ∨ E_PLUS) ∧ I2 ∧ F4`.

| Target | Bundles / sizes | Minimal cuts | Min length |
|---|---|---|---:|
| `OS_BASE` | 1 / `[5]` | 5 singletons `OS5` | 5 |
| `E_PLUS` | 6 / `[1,1,1,1,3,5]` | 15 size-6 `{E_SEED,CB0,CB1,UPT,x,y}` (`x∈X3,y∈Y5`) | 1 |
| `GAP_SEED` | 6 / `[6,6,6,6,8,10]` | 20 = 5 OS5 singletons ∪ 15 E-cuts | 6 |
| `GAP_H2` | 1 / `[4]` | 4 singletons | 4 |
| `BRIDGE_H2` | 1 / `[11]` | 11 singletons | 11 |
| `WIGHTMAN_SCALAR` | 7 / `[7,7,7,7,7,9,11]` | 21 = 6 singletons (`OS5∪{I2}`) ∪ 15 size-7 E-cuts | 7 |
| `WIGHTMAN_ALL` | 7 / `[11,11,11,11,11,13,15]` | 25 = 10 singletons (`OS5∪{I2}∪F4`) ∪ 15 size-7 E-cuts | 11 |

Internal nodes: `BAL_FULL` size 4; `E1_SCALAR` sizes `[7,7,7,7,7,9,11]`; `E1_FRAME` sizes `[10,10,10,10,10,12,14]`.

**Dual shortest-proof certificate.** Define `w=1` on all open leaves (including hybrid `E_HYP`), `w=0` on base nodes, and
`w(BAL_FULL)=4`, `w(OS_BASE)=5`, `w(E_PLUS)=1`, `w(GAP_SEED)=6`, `w(GAP_H2)=4`, `w(BRIDGE_H2)=11`, `w(E1_SCALAR)=w(WIGHTMAN_SCALAR)=7`, `w(E1_FRAME)=10`, `w(WIGHTMAN_ALL)=11`.
Then `w(head) ≤ Σ w(premises)` on all 16 rules (tight on 14; strict only on the non-shortest alternative routes polymer and O4). By induction on any proof tree, its open-leaf count is `≥ w(root)`; the minimal bundles attain equality for every target. Hence no shorter proof exists.

**Shortest-bundle multiplicity.** `GAP_SEED` has 4 shortest bundles `OS5 ∪ {e}`, `e ∈ {E_SEED,CB0,CB1,UPT}`; `WIGHTMAN_SCALAR` and `WIGHTMAN_ALL` have 5 shortest bundles, `e ∈ {E_HYP,E_SEED,CB0,CB1,UPT}`; `E_PLUS` has 4. This finite-graph counterexample refutes any uniqueness reading.

---

## 4. Leaf-status census and presentation invariance

- **Status:** 29 open-leaf tokens = **28 `OPEN` + 1 `PROOF SKETCH WITH GAPS` (`R47`)**; 0 closed. Base: 1 `QUOTED-EXTERNAL` (`BAL_PRINT`), 1 `PROVED-CONSTRUCTIBLE` (`UV_FEAS_ETA`).
- **Mandatory vs alternative:** 16 mandatory leaves (OS5, `I2`, `SD_FRAME`, `WARD_FRAME`, `AN_FRAME`, `SHARP_TIME`, `H1`, `H2_DIAG`, `DEF44_DIAG`, `REG_Z_AC`, `FB`, `RB`) each appear as singleton cuts; 13 E-supply alternative leaves (`E_HYP`, `E_SEED`, `CB0`, `CB1`, `UPT`, `CF_SN`, `REF_KP`, `L7_TAIL_TRUNC`, `O4a`, `O4bplus`, `O4c`, `UNIF_C2`, `V4_P`) never appear as singleton cuts. Every leaf lies in at least one bundle and one cut.
- **Incidence (bundles / shortest bundles / cuts across the 7 targets):** OS5 leaves `22/16/5` each; `E_SEED`, `CB0`, `CB1`, `UPT` `4/4/60` each; `CF_SN`, `REF_KP`, `L7_TAIL_TRUNC` `4/0/20` each; `O4a`, `O4bplus`, `O4c`, `UNIF_C2`, `V4_P` `4/0/12` each; `E_HYP` `2/2/30`; `I2` `14/10/2`; `SD_FRAME`, `WARD_FRAME`, `AN_FRAME`, `SHARP_TIME` `7/5/1` each; `H1`, `H2_DIAG`, `DEF44_DIAG`, `REG_Z_AC` `2/2/2` each; `FB`, `RB` `1/1/1` each.
- **Presentation invariance:** projecting all 12 E-route leaves to `E_HYP` maps every canonical bundle onto the unique minimal bundle of the 17-leaf statement-locked quotient. Minimum lengths agree (OS_BASE 5; OS+gap 6; GAP_H2 4; BRIDGE_H2 11; E1_SCALAR 7; WIGHTMAN_SCALAR 7; E1_FRAME 10; WIGHTMAN_ALL 11). Bundle/cut counts differ: OS+gap 6/20 vs 1/6; E1_SCALAR and WIGHTMAN_SCALAR 7/21 vs 1/7; E1_FRAME 7/24 vs 1/10; WIGHTMAN_ALL 7/25 vs 1/11; OS_BASE 1/5, GAP_H2 1/4, BRIDGE_H2 1/11 agree. Quotation must state which convention is used.

---

## 5. Smallest open leaf and missing-lemma table

| Leaf / target | Exact missing lemma / obstruction | Label | Scope |
|---|---|---|---|
| `R47` | Smith Remark 4.7 reading of (B4): source-use/positive-increment lower-half windows `m≥n0` and envelope. DS1 sharp thresholds: fixed `(A/4)` bound iff `2E+e_* ≤ 3A/4`; LIT iff `2E+e_* < A`. Rational witness `A=4, bar_e_*=1999/1000, E=101/100` exceeds both worst-case thresholds (`1001/2000=0.5005`, `2001/2000=1.0005`). | `PROOF SKETCH WITH GAPS`; DS1-class counterexample only | actual Wilson `OPEN` |
| `E_SEED` (`E+`) | One-sided finite-box defect bound `∃ℓ0 admissible, ∃K≥1, ∀N≥K: D_N(h;ℓ0) ≤ 2/137`. Not implied by abstract OS+gap: 2D low-temperature Ising `D_inf^(2) → 3 ln 2 > 2/137`; reflection-positive spectator `D_N = 15 ln 2 > 2/137`; flat-cyclic pure-link `45 ln 2 > 30 > 2/137`. | `OPEN`; model-class obstruction | actual Wilson `OPEN` |
| `E_HYP` | `∃m>0` terminal clustering (Hyp. 10.16); equivalent to spectral gap conditional on existence; `E+ ⇒ E_HYP` one-way, no converse. Exact Wightman frontier node. | `OPEN` | actual Wilson `OPEN` |
| `GAP_H2` (`H1,H2_DIAG,DEF44_DIAG,REG_Z_AC`) | `H1`: coarse `BP(n0,1/2)` along tuning, open outside quoted Cor.166 range; `H2_DIAG`: uniform `C_A`, product `Γ`; `DEF44_DIAG`: nontrivial diagonal Def.-44 limit; `REG_Z_AC`: uniform `Z`/AC regularity. `m*_imp` additionally uses `n_k→∞`; old `m*` ratio `625/256`. | `OPEN` | actual Wilson `OPEN` |
| OS reading leaves | Balaban (B5)/(B6) and Smith §4.5/§5-11 source-reading premises; `BAL_PRINT` imported; `UV_FEAS_ETA` constructible. | `OPEN` | OS core conditional |
| `I2`, frames, `SHARP_TIME`, E routes | Increment-birth/Ward; frame SD/Ward/annulus; sharp-time fields; `CB0/CB1/UPT/polymer/O4` routes. | `OPEN` | actual Wilson `OPEN` |

**Shortest-chain cut-set theorem.** `GAP_SEED` has exactly 20 minimal cuts: the 5 OS5 singletons and the 15 size-6 cuts `{E_SEED,CB0,CB1,UPT,x,y}`. Every proof must discharge all five OS leaves and one entire E route. No singleton cut isolates only `E_SEED` (four routes are single-leaf alternatives); the source-faithful missing lemma is `E_SEED` (`E+`). Exact model-class witness arithmetic: `3 ln 2 > 2/137`; `15 ln 2/(2/137) ∈ (712,713)`; `45 ln 2 > 30 > 2/137`; `15·(128/137)−14=2/137`; `5/2 < exp(128/137)=2.545447754... < 3`.

---

## 6. Consumer cards and scope

| Consumer card | Exact shortest frontier | Length | Constant / note | Label |
|---|---|---:|---|---|
| OS+gap (`GAP_SEED`) | `OS5 ∪ {e}`, `e ∈ {E_SEED,CB0,CB1,UPT}` (canonical representative `E_SEED`) | 6 | gap `> 363/(50000ℓ0)=0.00726/ℓ0`; printed baseline `log(3425/3416)/ℓ0`; fallback `23/(5000ℓ0)`; `C_opt` floor `93/(20000ℓ0)` | `PROVED-CONDITIONAL` |
| Full Wightman+gap (`WIGHTMAN_ALL`) | `OS5 ∪ {I2} ∪ F4 ∪ {e}`, `e ∈ {E_HYP,E_SEED,CB0,CB1,UPT}`; statement-locked unique 11-leaf `B_ex^SL` with `E_HYP` | 11 | scalar card adds `I2`; all-field adds `F4` | `PROVED-CONDITIONAL` |
| Wall-II gap (`GAP_H2`) | `{H1,H2_DIAG,DEF44_DIAG,REG_Z_AC}` | 4 | `varpi=min(1/2,1/C_A)/Γ≤1/2`; `m*_imp=varpi/(16e²ℓ)`; old `m*` ratio `625/256` | `PROVED-CONDITIONAL` on quoted One-Cube implication |
| OS+Wall-II bridge (`BRIDGE_H2`) | `OS5 ∪ {H1,H2_DIAG,DEF44_DIAG,REG_Z_AC,FB,RB}` | 11 | - | `PROVED-CONDITIONAL` |
| Scalar Wightman+gap | `OS5 ∪ {I2} ∪ {e}` | 7 | excludes `I1` | `PROVED-CONDITIONAL` |
| OS core (`OS_BASE`) | `OS5` | 5 | OS axioms / UV-OS core | `PROVED-CONDITIONAL` |

No cross-branch edge exists: `GAP_H2` ancestry is disjoint from the E/OS leaves and `E_SEED`/`E_HYP`/`E_PLUS` do not forward-reach any H2 leaf or `GAP_H2`.

**Notation errata.** (E-CENSUS) 41 unique names = 28 pure open + 1 hybrid `E_HYP` + 2 base + 10 other derived; typed roles 29+11+2 = 42 minus 1 overlap = 41. (E-NONUNIQUE) shortest bundles have multiplicity 4 (`GAP_SEED`, `E_PLUS`) or 5 (`WIGHTMAN_SCALAR`, `WIGHTMAN_ALL`), not 1. (E-CONVENTION) bundle/cut multiplicities depend on the 41-name canonical vs 17-leaf statement-locked presentation; minimum lengths agree.

**Final labels.** `PROVED`: finite graph census, Boolean normal forms, exact bundles/cuts, tropical dual shortest lengths, leaf-status census, presentation invariance, exact rational/exp/log inequalities. `PROVED-CONDITIONAL`: the conditional theorem cards above. `COUNTEREXAMPLE` (finite-graph only): shortest-chain non-uniqueness. `COUNTEREXAMPLE` (abstract/model class only): abstract OS+gap does not force `E_SEED`; DS1 threshold witness for `R47`. `OPEN`: every actual 4D SU(2) Wilson leaf and target; no Clay theorem proved or refuted.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
