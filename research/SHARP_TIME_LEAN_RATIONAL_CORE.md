# Machine-checked finite/rational core for the sharp-time reflection/OS leaf

**Scope.** This report records a core-Lean-4 formalization and an independent exact-arithmetic certificate for the strongest finite statements associated with the `SHARP_TIME` (sharp-time / spatial-coincidence fields) leaf of the all-field Wightman reconstruction frontier in the 4D SU(2) Wilson programme. Everything formalized is finite proof-graph logic or exact natural-number/rational-polynomial algebra. It proves **no** actual 4D SU(2) Wilson theorem and refutes no actual-Wilson input: actual-Wilson existence, Wightman reconstruction, sharp-time/contact regularity, mass gap and the Clay problem remain **OPEN**.

## 1. Bottom line

- **Canonical consumer graph (kernel-checked).** In the 41-node / 16-rule canonical shortest-chain graph, `SHARP_TIME` belongs to all 7 minimal `WIGHTMAN_ALL` bundles (sizes `[11,11,11,11,11,13,15]`), every bundle with `SHARP_TIME` removed fails to derive `WIGHTMAN_ALL`, and closing all 29 open leaves except `SHARP_TIME` blocks `WIGHTMAN_ALL` while every other canonical target remains derivable. Thus `SHARP_TIME` is a singleton minimal cut for `WIGHTMAN_ALL` and is not a cut for any other canonical target. It is not derivable from the other 28 leaves, no rule outputs it, and it alone derives nothing.
- **Repaired existence graph (kernel-checked).** In the repaired 35-node / 18-rule consumer graph, the unique 8-leaf existence bundle `B_ex = {BALABAN_B1_B3, R47, I2_STRESS, E_WILSON, AN_FRAME, SD_FRAME, WARD_FRAME, SHARP_TIME}` derives `WIGHTMAN_ALL`, `EXIST_AXIOMATIC_SU2` and `CLAY_SU2` (and with `ALL_G_LIFT`, `CLAY_ALL_G`); deleting any single leaf blocks `EXIST_AXIOMATIC_SU2` and `CLAY_SU2` (8 singleton cuts); deleting `SHARP_TIME` blocks `WIGHTMAN_ALL`, `EXIST_AXIOMATIC_SU2`, `CLAY_SU2` and `CLAY_ALL_G` while `E1_SCALAR`, `E1_FRAME`, `STRESS` remain derivable; re-adding it restores all four.
- **Finite rational core of the sharp-time obstruction (kernel-checked).** For the massive free 4D scalar `:phi²:` sharp-time Fock-norm analysis, the elementary divergence inequality is machine-checked in exact Nat/rational algebra: `R (R + c)² ≤ 4 R³` for `c ≤ R`, its cross-multiplied rational form, exact finite tables at `m = 1, 0, 1/4`, and the exact value `(4/3)·4³/(1+4+1/4)² = 4096/1323 ≥ 4/3`. Together with `c = m + 1/4` this is the exact algebraic core of `∫_{|K|≤R} d³K/(ω_p ω_q) ≥ (4π/3)R³/(m+R+1/4)² ≥ (π/3)R → ∞`.
- **Audit.** Core Lean 4 compiles with 0 errors and 0 warnings; 61/61 theorems are `#print axioms`-audited: 9 use no axioms, 24 use `{propext, Classical.choice}`, 28 use `{propext, Classical.choice, Quot.sound}`; **0 use `sorryAx`**; no `sorry`, `admit`, `axiom`, `unsafe` or `opaque` appears in code; the only import is `Init.Data.Rat.Lemmas` (no Mathlib). An independent pure-stdlib Python certificate passes **69 / 0** checks, including 9 corruption controls and 12 dependency sha256 pins.
- **Scope limit.** The rational core is algebra only, not an analytic formalization of Fock space or reconstruction. Smith's reconstruction theorem explicitly states that it proves "neither a restriction across spatial coincidences nor the existence of individual sharp-time operator fields" (`sec10.tex:560-583`). `SHARP_TIME` remains an **OPEN** actual-Wilson input.

## 2. Canonical 41-node graph: `SHARP_TIME` leaf theorems

Graph data: 41 nodes = 29 open leaves + 2 closed base nodes (`BAL_PRINT`, `UV_FEAS_ETA`) + 10 derived heads (`E_HYP` is simultaneously an open leaf and a rule head); 16 AND-rules; topological ranks 0-4; a monotone Boolean evaluator with inductive soundness and completeness. Theorems proved by the Lean kernel (finite `decide` computations plus inductive derivability):

| Result | Statement |
|---|---|
| Acyclicity | every rule premise has strictly smaller rank than its head (max rank 4) |
| Evaluator exactness | `derives closed n = true ↔ Derivable closed n` |
| Bundle spectra | `OS_BASE [5]`, `GAP_H2 [4]`, `GAP_SEED [6,6,6,6,8,10]`, `BRIDGE_H2 [11]`, `WIGHTMAN_SCALAR [7,7,7,7,7,9,11]`, `WIGHTMAN_ALL [11,11,11,11,11,13,15]` |
| `SHARP_TIME` membership | `SHARP_TIME` lies in all 7 minimal `WIGHTMAN_ALL` bundles; exactly 7 bundles contain it |
| Bundle minimality at `SHARP_TIME` | deleting `SHARP_TIME` from each of the 7 bundles gives `[false×7]` for `WIGHTMAN_ALL`; all leaves of every bundle are deletion-minimal |
| `E1_FRAME` bundles | the 7 bundles with `SHARP_TIME` removed (sizes `[10,10,10,10,10,12,14]`) derive `E1_FRAME`, none derives `WIGHTMAN_ALL`, adjoining `SHARP_TIME` derives `WIGHTMAN_ALL` |
| Singleton cut | all 29 leaves derive `WIGHTMAN_ALL`; all leaves except `SHARP_TIME` do not |
| Locality | removing `SHARP_TIME` only preserves all 10 other canonical targets |
| Non-derivability | `SHARP_TIME` is not derivable from the other 28 leaves; no rule outputs it; it alone derives nothing |

Independent recomputation: `WIGHTMAN_ALL` has exactly 25 minimal cuts, of which 10 are singletons (five OS-base leaves, `I2`, `SD_FRAME`, `WARD_FRAME`, `AN_FRAME`, `SHARP_TIME`) and 15 hit the six E-supply routes; every cut blocks and is deletion-minimal.

## 3. Repaired 35-node graph: `B_ex` and `SHARP_TIME` load-bearing

Graph data: 35 nodes = 23 open leaves + 1 accepted constructible parameter `UV_FEAS` + 11 derived nodes; 18 AND-rules; ranks 0-7; exact evaluator fixed point at iteration 8.

- `B_ex = {BALABAN_B1_B3, R47, I2_STRESS, E_WILSON, AN_FRAME, SD_FRAME, WARD_FRAME, SHARP_TIME}` (8 leaves).
- **Sufficiency:** `B_ex` derives `WIGHTMAN_ALL`, `E1_FRAME`, `E1_SCALAR`, `STRESS`, `EXIST_AXIOMATIC_SU2`, `CLAY_SU2`; `B_ex ∪ {ALL_G_LIFT}` derives `CLAY_ALL_G`; `B_ex` alone does not derive `CLAY_ALL_G`.
- **Deletion minimality:** deleting any of the 8 leaves blocks `EXIST_AXIOMATIC_SU2` and `CLAY_SU2` (8 singleton cuts); independently, `EXIST_AXIOMATIC_SU2` and `CLAY_SU2` each have the unique minimal bundle `B_ex`, `CLAY_ALL_G` has the unique bundle of size 9, and `GAP_TARGET` keeps 7 bundles / 18 cuts. Moving `BALABAN_B1_B3` to accepted gives bundle sizes 7 (7 cuts) and 8 (8 cuts).
- **`SHARP_TIME` is load-bearing:** `B_ex − {SHARP_TIME}` does not derive `WIGHTMAN_ALL`, `EXIST_AXIOMATIC_SU2`, `CLAY_SU2` or `CLAY_ALL_G` (with `ALL_G_LIFT`), while it still derives `E1_SCALAR`, `E1_FRAME`, `STRESS`; re-adding `SHARP_TIME` restores all four blocked targets; `SHARP_TIME` with `UV_FEAS` alone derives none of `WIGHTMAN_ALL`, `OS_BASE`, `GAP_TARGET`, `CLAY_SU2`.
- **Data fidelity:** the independent checker parses the Lean hard-coded rules and node lists and confirms exact equality with independently encoded data (16 canonical rules, 18 repaired rules, 41 and 35 nodes, the 8-leaf `Bex`).

## 4. Finite rational core of the sharp-time obstruction

For `m ≥ 0` and momentum cutoff `R ≥ m + 1/4 =: c`:
`ω_p, ω_q ≤ m + 1/4 + R` on `|P| ≤ 1/2`, `|K| ≤ R`, so each mode contributes at least `1/(m+R+1/4)²`; the ball `|K| ≤ R` has volume `(4π/3)R³`. The key inequality is `4R³ − R(R+c)² = R(R−c)(3R+c) ≥ 0` for `R ≥ c > 0`, giving `(4π/3)R³/(m+R+1/4)² ≥ (π/3)R → ∞` and hence no vector `:phi²:(0,g)Ω` in Fock space.

Machine-checked exact statements (no analysis):

- `four_R3_ge`: for all `R,c : Nat`, `c ≤ R → R(R+c)² ≤ 4R³`.
- `four_R3_ge_rat_cross`: for `mn, rn, d : Nat`, `0 < d`, `4mn+d ≤ 4rn → rn(4rn+4mn+d)² ≤ 64rn³` (rational form for `m = mn/d`, `R = rn/d`, `m+1/4 ≤ R`).
- Exact tables `tableRow mn rn d := (4mn+d ≤ 4rn) ∧ (rn(4rn+4mn+d)² ≤ 64rn³)`:
  - `m=1`, `R ∈ {2,3,4,5,6,8,10,12,16}`: all true;
  - `m=0`, `R ∈ {1,2,3,4,5,6,8,10,12,16}`: all true;
  - `m=1/4`, `R ∈ {1/2,1,3/2,2,4,8}`: all true;
  - corruption row `m=1, R=1/2`: false (`R < m+1/4`).
- Exact value `(4/3)·4³/(1+4+1/4)² = 4096/1323 ≥ 4/3` in cross-multiplied Nat form.

Exact rational lower-bound table from the independent checker (`T(R) = (4/3)R³/(1+R+1/4)²`, `T(R) ≥ R/3`):

| `R` | `T(R)` exact | decimal |
|---:|---|---:|
| 2 | `512/507` | 1.009862 |
| 4 | `4096/1323` | 3.095994 |
| 8 | `32768/4107` | 7.976626 |
| 16 | `262144/14283` | 18.353567 |
| 32 | `2097152/53067` | 39.518815 |
| 64 | `16777216/204363` | 82.095596 |
| 128 | `134217728/801867` | 167.38157 |

The table is strictly increasing and unbounded linearly; with the rational bracket `333/106 < π < 355/113`, the truncation lower bound grows as `(π/3)R`.

## 5. Machine-checking, axiom audit, pins, reproducibility

- **Toolchain and imports:** `leanprover/lean4:v4.37.0-rc2`; the single file `SharpTimeCore.lean` imports only `Init.Data.Rat.Lemmas` (no Mathlib).
- **Compile log:** exit 0, 0 `error` lines, 0 `warning` lines; the axiom audit is the exact 61 axiom lines of the compile log.
- **`#print axioms`:** 61 theorem declarations = 61 audited names; 9 axiom-free, 24 on `{propext, Classical.choice}`, 28 on `{propext, Classical.choice, Quot.sound}`; 0 `sorryAx`; no other axiom. Comment-stripped source contains no `sorry`, `admit`, `axiom`, `unsafe`, or `opaque`.
- **Independent checker (`checks.py`):** pure Python 3 standard library, deterministic, exact `Fraction`/integer arithmetic, no network; **69 PASS / 0 FAIL / 69 TOTAL**. Sections: independent graph/bundle/cut recomputation for both graphs; Lean data-fidelity parse; source/import/axiom-log audit; exact rational obstruction table; 12 sha256 dependency pins (prior graph certificates, source audit and reconstruction TeX excerpt, toolchain, and the Lean source itself); corruption controls (injected `sorry`, Mathlib import, `sorryAx` entry, dropped `SHARP_TIME` from either graph, out-of-threshold table rows).
- **Reproduce:** from the repository's `lean/` directory run `lean <path>/SharpTimeCore.lean`; the companion `checks.py` regenerates the 69-check certificate and prints `SUMMARY PASS=69 FAIL=0 TOTAL=69`.

## 6. What is and is not formalized

- **Kernel-checked:** finite-graph counts, acyclicity, evaluator soundness/completeness, bundle sufficiency and deletion-minimality, the `SHARP_TIME` membership/singleton-cut/load-bearing facts on both graphs, and the exact Nat/rational divergence algebra and tables.
- **Certified only in Python:** completeness of canonical bundle/cut families for the non-`WIGHTMAN_ALL` targets, exhaustive uniqueness of the repaired graph's minimal bundles (Lean proves the listed `B_ex` sufficient and deletion-minimal), source/data parse checks, rational values `T(R)` for `R=2..128`, π bracket, and dependency pins.
- **Not formalized (remain `OPEN` or model-class):** every actual 4D SU(2) Wilson analytic input and conclusion; the analytic Fock-space derivation (integrals, inner product, normalizations); the reconstruction theorem and its hypotheses; the actual-Wilson status of the sharp-time/contact leaf; existence, mass gap and Clay. No finite-model or conditional statement here is promoted to an actual-Wilson theorem.

## Final labels

- **PROVED** (Lean 4 kernel, core only, 61 audited theorems, zero `sorry`, standard axioms only): canonical and repaired consumer-graph certificates for `SHARP_TIME`; exact finite Nat/rational core of the sharp-time divergence inequality and tables.
- **PROVED** (independent Python certificate, 69 PASS / 0 FAIL): graph/bundle/cut recomputation, Lean data fidelity, axiom/sorry audit, rational table, dependency pins, corruption controls.
- **OPEN** (actual 4D SU(2) Wilson): `SHARP_TIME` analytic content, all other actual-Wilson leaves, existence, Wightman reconstruction, mass gap, and the Clay problem.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
