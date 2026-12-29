# Canonical Shortest 4D SU(2) Wilson Proof Chain: Exact Leaf Status, Minimal Cut Sets, and Consumer Contract

**One-line summary.** Independent finite-graph, exact-arithmetic, symbolic-BDD, Lean, and clean-room audits certify the canonical shortest 4D SU(2) Wilson proof DAG, its exact open-leaf frontier (6 OS-plus-gap leaves, 11 full Wightman-plus-gap leaves, 4 leaves for the specific Wall-II gap rule, and in the unified consumer DAG a 1-leaf terminal gap bundle and a 2-leaf smallest OS-independent gap route), exact minimal cut sets and missing-lemma certificates, corrections to the node census and two numerical endpoint statements, and a scope-enforced consumer contract; every actual 4D SU(2) Wilson existence, mass-gap, and Clay target remains open.

## 1. What was certified

### 1.1 Canonical proof DAG and shortest chains
The accepted AND-OR proof DAG has **41 unique node names**:
- **28 pure open leaves**;
- **1 hybrid node `E_HYP`** (usable as an open leaf, or derived one-way from `E_PLUS`);
- **2 base nodes** (`BAL_PRINT`, imported printed package; `UV_FEAS_ETA`, constructible parameters);
- **10 other derived nodes**.

Equivalently there are 29 open-leaf tokens, 11 rule-head tokens, and 42 typed roles minus the single hybrid overlap = 41 unique names; 16 rules; acyclic.

Shortest open-leaf proof lengths (each certified both by minimal bundles and by a feasible dual potential):
- `OS_BASE`: 5; `E_PLUS`: 1; `GAP_SEED` (OS plus quantitative gap): **6**; `GAP_H2`: **4**; `BRIDGE_H2`: **11**; `WIGHTMAN_SCALAR`: **7**; `WIGHTMAN_ALL`: **11**.

Exact minimal-bundle / minimal-cut profiles:

| Target | Bundles | Bundle sizes | Minimal cuts |
|---|---:|---|---:|
| `OS_BASE` | 1 | `[5]` | 5 |
| `E_PLUS` | 6 | `[1,1,1,1,3,5]` | 15 |
| `GAP_SEED` | 6 | `[6,6,6,6,8,10]` | 20 |
| `GAP_H2` | 1 | `[4]` | 4 |
| `BRIDGE_H2` | 1 | `[11]` | 11 |
| `WIGHTMAN_SCALAR` | 7 | `[7,7,7,7,7,9,11]` | 21 |
| `WIGHTMAN_ALL` | 7 | `[11,11,11,11,11,13,15]` | 25 |

(For `GAP_SEED` the six minimal bundle sizes are `[6,6,6,6,8,10]`; 5 minimal cuts are the OS5 singletons and 15 are size-6 E-side cuts.)

Shortest bundles are tied: `GAP_SEED` has 4 tied 6-leaf bundles `OS5 ∪ {x}`, `x ∈ {E_SEED, CB0, CB1, UPT}`, with `OS5 = {B5_READING, B6_READING, SMITH_4.5, SMITH_5-11, R47}`; `WIGHTMAN_SCALAR` and `WIGHTMAN_ALL` have 5 tied shortest bundles (adding `E_HYP`). The label "the shortest chain = `OS5 + E_SEED`" names one representative, not a unique bundle.

### 1.2 Independent verification routes
- Explicit antichain recursion, minimal hitting sets, exhaustive subset enumeration, and bitmask closure checks.
- A from-scratch reduced ordered binary decision diagram (ROBDD) semantics: prime implicants of the derivability function are exactly the minimal bundles, prime implicants of the dual function are exactly the minimal cuts, `cuts = b(bundles)` under blocker involution; global identities `f_T = DNF(bundles)` and `dual(f_T) = DNF(cuts)` certified; exact model counts, reliability polynomials, minimal-derivation counts; all 16 rules essential; invariance across four variable orders; corruption controls detected.
- A 64-variant robustness grid (6 binary convention/rule switches, 448 target evaluations): shortest lengths are `OS_BASE=5+b`, `E_PLUS=1`, `GAP_SEED=6+b`, `GAP_H2=4−h`, `BRIDGE_H2=11+b−h`, `WIGHTMAN_SCALAR=7+b`, `WIGHTMAN_ALL=11+b` where `b` = BAL-open flag, `h` = H1-supplied flag. Thus the actual-Wilson cardinalities **6 / 11 / 4** are invariant to the qualitative `E_HYP` gap edge, presence/absence of the `E_HYP` leaf, C14 refinement, and E-route collapse; only the two explicit leaf-granularity switches move them. Cut counts are not invariant (e.g., C14 changes 21→24 and 25→28; direct-seed collapse changes 15→1 etc.).

### 1.3 Unified consumer DAG and exact minimal cut sets
Merging the canonical 41-node projection with the statement-locked consumer graph gives a 65-node, 44-open-leaf, 2-base, 20-rule-node, 37-alternative acyclic DAG:
- **Wall-II-only gap disjunction `GAP_WALL2`:** 6 bundles, sizes `[2,3,3,4,4,5]`, 30 minimal cuts, blocking number **2**, exactly two minimum cuts `D1 = {DEF44_LIMIT, H2_DIAG_IR}` and `D2 = {DEF44_LIMIT, FT_W}`. Missing-lemma corollary: every Wall-II gap bundle contains `DEF44_LIMIT`, or both `H2_DIAG_IR` and `FT_W`.
- **Statement-locked `GAP_TARGET`:** 7 bundles, sizes `[1,2,3,3,4,4,5]`, 30 cuts, blocking number **3**, minimum cuts `C1 = {E_HYP, DEF44_LIMIT, H2_DIAG_IR}`, `C2 = {E_HYP, DEF44_LIMIT, FT_W}`.
- **Unified `GAP_TARGET`:** 13 bundles, 450 cuts (15 × 30), blocking number **9**, 30 minimum cuts.
- **Smallest open gap bundle:** singleton `{E_HYP}` (gap-equivalent to the spectral-gap property).
- **Smallest OS-independent accepted gap bundle:** `{H2_DIAG_IR, FT_W}` (2 leaves).
- **Specific-rule `GAP_H2`:** unique 4-leaf bundle `{H1, H2_DIAG, DEF44_DIAG, REG_Z_AC}`, 4 singleton cuts.
- **Unified `CLAY_SU2` = `WIGHTMAN_ALL`:** 7 bundles `[11,11,11,11,11,13,15]`, 25 cuts, five tied shortest 11-leaf bundles. The "unique 11-leaf bundle, 11 cuts" statement is exact only in the E_HYP-atomic reduced graph (47/48 nodes).

### 1.4 Exact constants and errata
- Gap-rate route order: `log(3425/3416) ≈ 0.002631195787865 < 23/5000 = 0.0046 < 29/6250 = 0.00464 < 93/20000 = 0.00465 < 363/50000 = 0.00726` (per `ell0`). Exact-envelope constants: `C_exp = 68.004180688439417043...`, `q_exp = (2/137) C_exp = 0.992761761875027986...`, `−log q_exp = 0.007264561269590074... > 363/50000`; factor 242/155 over the rational-majorant `93/20000` route. Printed Smith constants `C_* = 1708/25`, `q_* = 3416/3425`, `1 − q_* = 9/3425`, `3/274 + 1/274 = 2/137`; fallback `C_new = 426149/6250`, `q_new = 426149/428125`, `1 − q_new = 1976/428125 > 23/5000`. All gap-rate statements are conditional on the open one-sided seed `E^+`.
- **`Phi_*` correction:** with `Phi_*(x) = 2 Σ_{i=0}^3 2^{3−i} log(1 + (e^{3^i x} − 1)^2)`, exact directed-rational evaluation gives `Phi_*(13/5000) = 0.013389842534680054...`. The previously quoted rational `4510755686051960411795948830 / 315434892055266535668205698961 = 0.014300116441340428...` is a strict rational upper envelope `U(x0)` (obtained via `e^u − 1 ≤ u/(1 − u)` and `log(1+z) ≤ z`), not the value. Both satisfy `Phi_* < U < 2/137` with margins `≈9.10e-4` and `≈2.98e-4`; the inequality survives.
- **Root-endpoint correction:** `x_pub = 0.002711571818314235` is strictly above the exact root `x_* = 0.002711571818314234894159686100...` (`Phi_*(x_pub) − 2/137 ≈ +1.17e-18 > 0`); the safe certified rational point is `x0 = 13/5000 = 0.0026`, and `x_* ∈ (0.00271157, 0.00271158)`. `x_W1 = x_pub` should not be used as a certified upper endpoint.
- **Node-census correction:** the prose "41 nodes = 29 open leaves + 2 base + 10 derived" followed by 11 derived names double-counts the hybrid `E_HYP`; the exact partition is `28 pure open + 1 hybrid E_HYP + 2 base + 10 other derived = 41` (29 leaf tokens, 11 rule heads, 42 typed roles minus 1 overlap).
- **Tetrahedron/dyadic constants:** `delta_10^max = 9.8926626483e-4 > 1/8192 = 1.220703125e-4 > delta_11^max = 6.6861213784e-5` (repair at `j = 11`); `1/35072 < 1/8192 < x0`; `512/35072 = 2/137`; `1/4097`; `15·(128/137) − 14 = 2/137`, `5/2 < exp(128/137) = 2.545447754... < 3`.
- **Wall-II constants and hypotheses:** `varpi = min(1/2, 1/C_A)/Γ ≤ 1/2` with `Γ ≥ 1` without loss of generality (witness `C_A = 1, Γ = 1/2 ⇒ varpi = 1` otherwise), equality iff `C_A ≤ 2, Γ = 1`; `m*_imp = varpi/(16 e² ℓ) ≤ 1/(32 e² ℓ) = 0.0042292276.../ℓ` on the diagonal route with `n_k → ∞`; older `m* = 16 varpi/(625 e² ℓ) ≤ 8/(625 e² ℓ) = 0.0017322916.../ℓ`; ratio `625/256 = 2.44140625`. The quoted One-Cube implication is an external input; `H1` is not proved along the actual tuning outside the quoted Cor.166 range; `H2_DIAG`, Def.-44 existence/nontriviality, and uniform `Z`/AC regularity are named open hypotheses.
- **UV feasibility:** `R1(1/7) = 15/49`, `R2(1/7) = 15/64`, `D'γ² = 45/686 ≤ 15/49` feasible at `β_B = 1/7` and fails at `β_B = 1/100` (`45/686 > 201/10000`); the coarse one-bound recipe `0 < γ² ≤ 15/(49D')` is incomplete (witness `A=1, E=9, D'=39/2, γ²=10/637` gives `2Eγ² = 180/637 > 15/64`), while the two-bound eta criterion `UV_FEAS_ETA` is constructible.
- **Wall-I `E` notions:** `E^{±}` (two-sided) strictly implies `E^+` (one-sided source-faithful seed); abstract witness `log Z ≡ −1/15` gives `D ≡ −1 ≤ −1 < 2/137` (`E^+` holds) while `|D| = 1 > 2/137` (`E^{±}` fails). `E^+ ⇒ E_HYP` one-way; `E_HYP` is exactly equivalent to `SPECTRAL_GAP` (under the existence half); no converse edge.
- **Quantifier/rate corrections:** the equivalence `(E) ⇔ D_∞ < 2/137 ⇔ one-cutoff` needs the source Cauchy-rate/tail hypotheses (`D_N` rate `e^{−dN}`, Prop 10.76/4.32(d)); abstract counterexamples `D_N = δ − 1/(N+1)` and one-cutoff without tail show the bare logical equivalence is false.

### 1.5 Formal and clean-room verification
- **Lean 4 core:** 774 lines, `import Init` only (no Mathlib), no `sorry`, compiled cleanly (exit 0) on `leanprover/lean4:v4.37.0-rc2`. Axiom audit (`#print axioms`): census/table/rational lemmas no axioms; derivability decision procedure, no-cycle theorem, and seven minimal-bundle/minimal-cut certificates use only `propext`, `Quot.sound`; two exact-family theorems use `propext`, `choice`, `Quot.sound`; no `sorryAx`, no `Lean.ofReduceBool`.
- **Python dual certificate:** 81 PASS / 0 FAIL; 29 bundles / 101 cuts via `MHS(MHS(F)) = F`; acyclicity by explicit level ranking; scope invariants (no `I1`; no E-side → H2 path; no H2-side → Wightman path; `E_HYP → E_PLUS` absent; disjoint GAP_H2/Wightman leaf sets); exact rational constants; 7/7 corruption controls including all 212 single-leaf bundle deletions.
- **Clean-room reproducibility:** six independent seed suites reproduced: 6/6 pass, 6/6 byte-exact primary artifacts, pinned semantic total 550 PASS / 0 FAIL (115 + 114 + 60 + 42 + 149 + 70). Live rerun is 548 PASS / 2 FAIL, both snapshot-dependent: the live ledger uses bold markup in its open-status column while the checker expects plain text (checks A06/A07); a frozen reconstructed fixture reproduces the committed 70/0 byte-exactly. One non-hermetic suite was statically audited and excluded. Corruption controls: 55 PASS / 0 FAIL, tamper 36/36 + 42/42 + 3,180/3,180, environment invariance 12/12, semantic mutations 23/23 killed, input corruptions 7/7 killed, pin audit 3/3 (19 inherited manifest pins verified).
- **Finite proof-calculus testbed:** all 168 monotone Boolean functions on 4 variables (Dedekind number `M(4)`), dual involution, cut/bundle equivalence, brute-force blocker agreement; exhaustive 232-system Horn absorption with 20,487 single + 16,224 pair synthesis-rule tests (0 violations) and 3,018/3,018 negative controls; 16/16 corruption mutants killed.
- **Bessel/envelope class kill test:** `c = 1/8192`, `δ = e^c − 1 = 1.2207776338e-4`; `r_1 = I_2(1)/I_1(1) = 0.2401937239...`; `S_1 = 4.423925318...`, `S_2 = 1.558870650...`, `S_3 = 1.126231900...`; `A_2 = 1.713115041e-5 < 0.141 δ`, `A_3 ∈ (6.526207878e-9, 6.526223088e-9) < 5.35e-5 δ`, `e^{−6}(3r_1 + 6r_1^2 + 5r_1^3) > δ`, confirming the two-sided-class infimum crosses below `c` at `T ≥ 2` and remains above at `T = 1`. This is a statement about the relaxed two-sided operator class, not actual Wilson.

## 2. What remains open: exact minimal missing lemmas

No actual 4D SU(2) Wilson existence, mass-gap, Wightman, `(H2)_diag`, all-tori `(H1)`, `BP_loc`, or Clay theorem is proved or refuted. The actual-Wilson leaves remain open, with the following exact missing-lemma cards:

1. **Wall-I seed (`E_SEED` = one-sided `E^+`, open):** `∃ ℓ0 ∈ 2 M_B ℕ, ∃ K ≥ 1, ∀ N ≥ K: D_N(h; ℓ0) = 16 log Z_N(ℓ0) − log Z_N(2ℓ0) ≤ 2/137` at fixed exact-shooting SU(2) tuning (equivalently `D_∞(ℓ0) < 2/137`, or one-cutoff `D_K ≤ 3/274` plus `C_B e^{−dK} ≤ 1/274`). Not derivable from abstract OS + mass gap: low-temperature 2D Ising is OS/gapped yet `D_∞^(2) → 3 ln 2 > 2/137`; a reflection-positive two-sector spectator model gives `D_N = 15 ln 2 > 2/137`; a flat-cyclic pure-link model gives `45 ln 2 > 30 > 2/137`. These witnesses do not refute actual Wilson.
2. **UV/RG (`R47`, proof sketch with gaps, open):** the unique analytic leaf on the shortest chain carrying an explicit unproved displayed inequality. Residual missing lemma is the Smith Remark 4.7 source-use reading `(R47-SRC)` (Balaban `(B4)` uses eta-band comparisons/summation, upper half, and lower half only on windows `m ≥ n0 = ceil(8E/A_L)`), or independently the literal all-window lower bound `2E + e_* < A`; the fixed `A/4` bound holds for all admitted histories iff `2E + e_* ≤ 3A/4`. In the actual state-dependent DS1/DS2 model-parameter class, the rational tuple `A = 4, E = 101/100, e_* = 99/50, eta = 2` gives `2E + e_* = 4 = A` (fails both), and the main tuple `A = E = 10^11` has a negative last increment `−10^11`.
3. **Terminal gap (`E_HYP`, open):** exactly the terminal-clustering hypothesis equivalent to the spectral-gap property; closing `{E_HYP}` from accepted rules alone would prove the mass gap.
4. **Wall-II routes:** the Unified Wall-II gap disjunction is blocked by `{DEF44_LIMIT, H2_DIAG_IR}` or `{DEF44_LIMIT, FT_W}` (every bundle contains `DEF44_LIMIT`, or both `H2_DIAG_IR` and `FT_W`); the specific One-Cube rule needs `{H1, H2_DIAG, DEF44_DIAG, REG_Z_AC}`. Model-class obstructions (short-range/strong-coupling/zero-coupling triviality of Def.-44 limits; product-Bernoulli no-compression counterexamples) do not close tuned actual Wilson.
5. **Frames and reconstruction:** `I2`, `SD_FRAME`, `WARD_FRAME`, `AN_FRAME`, `SHARP_TIME`, and the four Balaban/Smith reading leaves `B5_READING, B6_READING, SMITH_4.5, SMITH_5-11` (plus `BAL_PRINT` imported printed input, `UV_FEAS_ETA` constructible).

## 3. Scope and method disclosure
- All positive claims are finite-graph algebra, exact rational/interval arithmetic, finite proof-calculus enumeration, kernel-checked finite/rational Lean statements, clean-room reproducibility, or conditional consumer cards on named open leaves. No toy, finite-model, conditional, or adjacent-dimension result is promoted to an actual 4D SU(2) Wilson theorem.
- Errata issued against inherited statements (census prose, `Phi_*` equality, root endpoint, `varpi` normalization, rate/tail hypotheses, SL uniqueness, projection-dependent minimality, O4c name collision, snapshot drift) are recorded with exact line-locked evidence; no conclusion of the canonical chain or its constants is overturned.
- All check scripts are pure Python 3 standard library and deterministic (no network); the Lean core uses `Init` only. Public deliverables were submitted through the release pipeline; integrator review owns final commit and push.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
