# Machine-Checkable Finite and Rational Core for the Canonical Shortest Yang-Mills Proof Chain

**Scope.** This note certifies only a finite AND-OR graph algebra statement and a set of exact rational inequalities supporting the canonical shortest proof-chain bookkeeping for the 4D SU(2) Yang-Mills existence-and-mass-gap program. It proves no analytic estimate about lattice gauge theory and closes no actual-Wilson leaf. Every actual-Wilson target (existence seed, terminal clustering, `H1`, diagonal `(H2)`, Def.-44 limit, regularity, the `R47` reading, the Balaban/Smith reading leaves, `I2`, the frame/sharp-time inputs) remains **OPEN**. No Clay theorem is proved or claimed.

## 1. Typed-role node census

The canonical proof graph has **41 unique names**:

| Role | Count | Notes |
|---|---:|---|
| Pure open leaves | 28 | leaf tokens that are never rule outputs |
| Hybrid leaf/output | 1 | `E_HYP`: may be assumed as a leaf or derived one-way from `E_PLUS` |
| Base (non-open) nodes | 2 | `BAL_PRINT` (imported printed input), `UV_FEAS_ETA` (constructible parameter node) |
| Other derived names | 10 | `BAL_FULL, OS_BASE, E_PLUS, GAP_SEED, GAP_H2, BRIDGE_H2, E1_SCALAR, WIGHTMAN_SCALAR, E1_FRAME, WIGHTMAN_ALL` |
| **Total unique names** | **41** | `28 + 1 + 2 + 10 = 41` |
| Open-leaf tokens | 29 | 28 pure + hybrid `E_HYP` |
| Rule-output names | 11 | 10 derived + `E_HYP` |

The graph has **16 rules**. The hybrid typing of `E_HYP` does not change any shortest bundle: `GAP_SEED` remains 6 leaves, `WIGHTMAN_ALL` 11, `GAP_H2` 4, `BRIDGE_H2` 11, `WIGHTMAN_SCALAR` 7, `OS_BASE` 5, and `E_PLUS` 1.

## 2. Exact bundle and cut tables

For each target, the **minimal sufficient open-leaf bundles** and the **minimal blocking cuts** are exact:

| Target | Bundles | Bundle sizes | Minimal cuts | Cut sizes | Shortest |
|---|---:|---|---:|---|---:|
| `OS_BASE` | 1 | `[5]` | 5 | 5×1 | 5 |
| `E_PLUS` | 6 | `[1,1,1,1,3,5]` | 15 | 15×6 | 1 |
| `GAP_SEED` | 6 | `[6,6,6,6,8,10]` | 20 | 5×1 + 15×6 | 6 |
| `GAP_H2` | 1 | `[4]` | 4 | 4×1 | 4 |
| `BRIDGE_H2` | 1 | `[11]` | 11 | 11×1 | 11 |
| `WIGHTMAN_SCALAR` | 7 | `[7,7,7,7,7,9,11]` | 21 | 6×1 + 15×7 | 7 |
| `WIGHTMAN_ALL` | 7 | `[11,11,11,11,11,13,15]` | 25 | 10×1 + 15×7 | 11 |
| **Total** | **29** | | **101** | | |

Exact witnesses:
- The unique 6-leaf `GAP_SEED` bundle is `{B5_READING, B6_READING, SMITH_4_5, SMITH_5_11, R47, E_SEED}`.
- The five 11-leaf `WIGHTMAN_ALL` bundles include `{B5_READING, B6_READING, SMITH_4_5, SMITH_5_11, R47, E_SEED, I2, AN_FRAME, SD_FRAME, WARD_FRAME, SHARP_TIME}`.
- The unique 4-leaf `GAP_H2` bundle is `{H1, H2_DIAG, DEF44_DIAG, REG_Z_AC}`.
- The 11-leaf `BRIDGE_H2` bundle is `{B5_READING, B6_READING, SMITH_4_5, SMITH_5_11, R47, H1, H2_DIAG, DEF44_DIAG, REG_Z_AC, FB, RB}`.

The cut families are the exact minimal hitting sets of the bundle families; hitting-set duality `MHS(MHS(F)) = F` is checked for every target.

## 3. Structure, acyclicity and scope

- **Acyclicity:** an explicit level ranking (`level : Atom → Nat`, maximum 5, with `E_HYP = 2`) satisfies `level(input) < level(output)` for all 16 rules, so the graph is acyclic; an independent topological sweep visits 41/41 names.
- **Derivability decision procedure:** forward chaining in at most 6 rounds is sound and complete for the inductive rule closure (a theorem in the Lean 4 core).
- **Dual-certificate exactness:** a listed bundle family is sufficient and deletion-minimal, the listed cut family blocks and deletion-unblocks, every cut hits every bundle, and every hitting set contains a listed cut; hence every sufficient bundle contains a listed bundle and every minimal blocking set equals a listed cut.
- **Scope / non-circularity:** no `I1` node exists in the graph; no forward path leads from the Wall-I side `{E_SEED, E_PLUS, E_HYP}` to any Wall-II/H2 node; no forward path leads from the H2 side to any Wightman or gap-seed node (`GAP_H2` only feeds `BRIDGE_H2`); the rule `E_HYP → E_PLUS` is absent (`E_PLUS → E_HYP` is one-way); `GAP_H2` bundles contain no Wall-I/E leaf and `WIGHTMAN_ALL` bundles contain no H2 leaf; every one of the 29 open-leaf tokens appears in at least one target bundle.

## 4. Exact rational constant core

All of the following are certified by exact rational/integer arithmetic (no floating-point decisions):

- `C* = 1708/25`; `q = C*·(2/137) = 3416/3425 < 1`; `1 − q = 9/3425`; `3/274 + 1/274 = 2/137`.
- `C_new = 426149/6250 < C*`; `q_new = 426149/428125`; `1 − q_new = 1976/428125 > 23/5000`.
- `512/35072 = 2/137` and `512/(2/137) = 35072`; `1/35072 < 1/8192`.
- Rigorous rational `atanh`-series bracket `0.002631195 < ln(3425/3416) < 0.002631196` (exact value `0.002631195787865...`), with `9/3425 < ln(3425/3416) < 9/3425 · 1002/1000`.
- `delta_10^max = (25/1708)(3416/3425)^1024 > 1/8192` (≈ `9.8926626483e-4`); `delta_11^max = (25/1708)(3416/3425)^2048 < 1/8192` (≈ `6.6861213784e-5`) - the dyadic repair at `j = 11`.
- The rational bound `4510755686051960411795948830 / 315434892055266535668205698961 < 2/137` (≈ `0.014300116441`); this certifies the rational inequality only (separate numerical probes report a smaller actual value for the `Phi_*` expression, which is an adjudication for the consumer card).
- `R1(1/7) = 15/49`, `R2(1/7) = 15/64`; `45/686 ≤ 15/49`; `45/686 > 201/10000`; `180/637 > 15/64` (the coarse one-bound UV-feasibility recipe is incomplete; the two-bound criterion is unaffected).
- `m*_imp/m* = 625/256`; from rational brackets `2.718281828 < e < 2.718281829`, `0.0017322 < 8/(625 e^2) < 0.0017323` and `0.0042292 < 1/(32 e^2) < 0.0042293`.
- `ln(63/32) ∈ (0.6773988, 0.6773989)`; `15 ln 2 > 2/137` (factor > 700); `45 ln 2 > 2/137`; Machin bracket `3.141592653589793 < π < 3.141592653589794`.
- `142 = 1 + 21 + 120`, `780 = 20 + 360 + 400`, and `6 n^2 (n+1)^2 ≤ 24 n^4` for `n = 1..12`; channel weights `sigma(7,d) = 7,3,2` at `d = 0,4,5` and `1` at `d = 6`; the `kappa ∈ [n, n+1)` staircase yields `m_min = 5 + n`, worst `sigma = 1 + rho ∈ [1,2)`.
- Sharpened exact-envelope check: `q_exp = (2/137) C_exp ∈ (0.9927, 0.9928)` and `−ln(q_exp) > 363/50000 = 0.00726 > ln(3425/3416)`.

## 5. Verification and reproducibility

Two independent implementations were run:

1. **Python 3 standard-library dual certificate** - 81 deterministic checks, **81 PASS / 0 FAIL**: graph census, acyclicity by level potential and topological sweep, bundle/cut exactness via `MHS(MHS(F)) = F`, scope invariants, rational constant core with rigorous rational series brackets, and seven mutation/corruption controls:
   - deleting any single leaf from any of the 29 bundles breaks sufficiency (all 212 deletions);
   - adding a cyclic rule breaks the level potential;
   - weakening a rule's premise makes a bundle non-minimal;
   - mutant constants violate identities;
   - swapping the exponents 1024 and 2048 flips both `delta` inequalities;
   - duplicating an option breaks shape disjointness;
   - removing one element from a blocking cut unblocks the target.
2. **Lean 4 core** (toolchain `leanprover/lean4:v4.37.0-rc2`, imports core `Init` only, no Mathlib, no external dependencies) - **compiled cleanly, exit 0**, with no `sorry` and no `native_decide`. `#print axioms` shows: the census, table count, and big-integer `delta` theorems depend on **no axioms**; the derivability equivalence, acyclicity, and all seven `FamilyCert` certificates depend only on `[propext, Quot.sound]`; the two classical exactness corollaries depend on `[propext, choice, Quot.sound]`. No `sorryAx` and no compiler-trust axiom appear. The kernel `decide` checks of the concrete tables dominate compile time (several minutes on a shared host).

Dependency pins: the Lean toolchain is pinned to `v4.37.0-rc2` in `lean-toolchain`; the Lean source is a single self-contained file importing only `Init`, with pinned options (`exponentiation.threshold 3000`, `maxRecDepth 100000`, `maxHeartbeats 1200000`); the Python certificate uses only the standard library and performs no network or nondeterministic operations.

## 6. Open items (unchanged)

Every actual 4D SU(2) Wilson leaf remains **OPEN**: the one-sided existence seed (`E_SEED`), terminal clustering (`E_HYP`), the diagonal H2 inputs (`H1`, `H2_DIAG`, `DEF44_DIAG`, `REG_Z_AC`), the constructive UV/RG reading leaves (`B5_READING`, `B6_READING`, `SMITH_4.5`, `SMITH_5-11`, `R47`), the stress/Ward input `I2`, the frame inputs (`AN_FRAME`, `SD_FRAME`, `WARD_FRAME`), the sharp-time input `SHARP_TIME`, `FB`, `RB`, and every `E_PLUS` route leaf. The exact minimal cut sets of the finite graph identify precisely which open leaves block each finite target; they do not supply the missing analytic proofs. No mass-gap, existence, or Clay theorem is claimed.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
