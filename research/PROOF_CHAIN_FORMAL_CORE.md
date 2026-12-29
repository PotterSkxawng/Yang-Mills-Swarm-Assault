# Formalization core for the shortest actual-Wilson proof chain (Campaign C22)

## Integrator card

- **Exact claims / labels.**
  1. **`PROVED` (Lean 4 kernel-checked finite proof-DAG algebra; actual-Wilson targets remain `OPEN`).** A self-contained Lean 4 development (`import Init` only, zero `sorry`, zero custom `axiom`, no `native_decide`, no `unsafe`/`implemented_by`) formalizes monotone AND-rule proof systems: the inductive derivability relation `Derives`, seed monotonicity and derivation lifting, list- and bitmask-closure decision procedures with soundness and rank-completeness (`derivableMask_iff_of_rank`), and rank-certified acyclicity (`rank_lt_of_reaches`, `not_self_reaches`). For the concrete 69-node C22 proof DAG (28 OPEN leaves, 29 accepted BASE nodes, 13 rule outputs with the single OPEN/derived overlap `I2_STRESS` through the C14 route, 21 support rules, strict topological rank of maximum 6), the kernel proves: acyclicity (`dag_acyclic`); every one of the 8 gap, 2 existence, 6 block-averaging, 1 mass-gap-E, 1 M0 and 16 SU(2)-Clay bundles is sufficient and deletion-minimal (`bundle_certificates`); every one of the 18 gap, 11 existence, 30 block-averaging and 29 Clay cut sets blocks the target and is restoration-minimal (`cut_certificates`); the Clay bundle family is an inclusion antichain (`clay_antichain`); no target is derivable from BASE alone and no target is an OPEN/BASE node (`targets_not_base_derivable`, `targets_not_seeds`, `rank_ok_targets`); and `clay_shortest_cardinality` proves the shortest Clay bundle has exactly 9 leaves, with exactly two shortest bundles sharing the 8-leaf existence pack and differing only in `E_WILSON` versus `M0_DATUM`.
  2. **`PROVED` (Lean 4 kernel-checked rational/algebraic theorem cards).** Exact rational identities/inequalities: `C_* = 1708/25`, `q = C_*(2/137) = 3416/3425`, `1-q = 9/3425`, `3/274 + 1/274 = 2/137`; `C_new = 426149/6250 < C_*`, `q_new = 426149/428125`, `1-q_new = 1976/428125 > 23/5000`; `Phi_*(13/5000) = 4510755686051960411795948830/315434892055266535668205698961 < 2/137`; `MAC(2): 512/35072 = 2/137` and `512/(2/137) = 35072`; `1/4097 < 2/137`, ratio `8194/137`; `625/256 = 2.44140625` and `(625/256)(16/625) = 1/16`; exact integer-power erratum `delta_10^max = 25/1708*(3416/3425)^1024 > 1/8192 > 25/1708*(3416/3425)^2048 = delta_11^max` via the cross-multiplied Nat comparisons `25*3416^1024*8192 > 1708*3425^1024` and `25*3416^2048*8192 < 1708*3425^2048`; rational series endpoint brackets and derived bounds `log(3425/3416) in [0.002631195, 0.002631196]`, upper endpoint `< 0.0026312 < 23/5000`, `log(63/32) in (0.6773988, 0.6773989)`, `log 2 in [0.693147, 0.693148]`, `15 log 2 > 2/137` with factor `> 700` (also the finite partial certificate `56/81`); route ceiling `varpi = min(1/2, 1/C_A)/Gamma <= 1/2` for all `C_A > 0, Gamma >= 1` with equality case `C_A <= 2, Gamma = 1`; UV feasibility `R1(1/7)=15/49`, `R2(1/7)=15/64`, `45/686 <= 15/49`, `45/686 > 201/10000`, `45/686 <= 21/100`; e/pi endpoint ceilings `0.001732 < 8/(625 e^2) < 0.001733` and `0.004229 < 1/(32 e^2) < 0.004230`, `c_G = 11/(3pi^2) in (0.37151, 0.37152)`; C14 dimensions `142 = 1+21+120`, `780 = 20+360+400`; the universal density-floor inequality `6 n^2 (n+1)^2 <= 24 n^4` and `12 n^2 (n+1)^2 <= 48 n^4` for all `n >= 1`; and the conditional consumer bridge `L in [log3425Lo, log3425Hi] => L < 23/5000`.
  3. **`CERTIFIED` (independent machine-checkable certificate: 110 PASS / 0 FAIL).** A pure-stdlib Python certificate independently recomputes from its own transcription: Kahn acyclicity and rank; all minimal bundles by exact antichain dynamic programming and all minimal cut sets by recursive hitting sets; sufficiency, deletion-minimality, blocking and restoration-minimality through a separate monotone closure evaluator; the shortest-chain tie and 8-leaf pack; exact rational constants; rigorous rational brackets for `log` via `2*atanh` finite sums plus tail remainders, `e` via 36-term Taylor plus geometric tail, and `pi` via Machin's 16-atan(1/5)-4-atan(1/239) alternating series; cross-artifact consistency against the accepted synthesis log (76 PASS / 0 FAIL) and the seed consumer-DAG data (56 nodes, 26 OPEN leaves, 21 accepted nodes, 16 rules, 141 PASS / 0 FAIL; 7 gap bundles, 1 existence bundle of 8 leaves, 7 Clay bundles, 26 Clay cuts); static Lean hygiene/token/required-declaration audit; and 12 mutation/corruption rejection tests.
  4. **`ERRATUM` (statement fidelity, minor and non-load-bearing).** The accepted campaign synthesis report prose says "22 support rules" in two places, while its encoded `RULES` data, Kahn-visited graph and machine log contain 21 support rules (plus 11 non-support barriers). All bundle counts, cut counts, node counts, constants and the 9-leaf shortest-chain result are unchanged. The prose should read 21 support rules (or the intended extra rule must be supplied with its data). We do not edit campaign ledger files; only the Campaign Chief owns them. A second fidelity note (not an error): `I2_STRESS` is both an OPEN leaf and the output of the C14 refinement rule; the strict rank proves the rule graph has no cycle, and this two-route status is exactly why the second existence bundle has 11 leaves instead of 8.

- **Scope.** Exact finite graph algebra, exact rational arithmetic, and conditional rational consumer forms only. The analytic enclosures of `log`, `exp` and `pi` by the stated rational endpoints are established by the independent certificate's rigorous series remainder bounds; the Lean development proves the exact rational endpoint inequalities and all downstream rational comparisons, not real-analysis theorems about `Real.log`/`Real.exp`/`Real.pi`, nor measure theory, Osterwalder-Schrader reconstruction, reflection positivity, or the Wilson action. Every actual 4D SU(2) Wilson target (`E`, `R47`, `(H2)_diag`, `FLOOR-kappa`, existence, mass gap, all-G extension, Clay) remains `OPEN`. No toy, finite, model-class or conditional result is presented as an actual-Wilson proof.

- **Constants.** `C_* = 1708/25`; `q = 3416/3425`; `1-q = 9/3425`; `C_new = 426149/6250 = 68.18384`; `q_new = 426149/428125`; `1-q_new = 1976/428125`; `log(3425/3416) = 0.002631195787865...`; `log(63/32) = 0.677398823591...`; `log 2 = 0.69314718055...`; `delta_10^max = 9.8926626483e-4`; `delta_11^max = 6.6861213784e-5`; `1/8192 = 1.220703125e-4`; `2/137 = 0.014598540145985...`; `Phi_*(13/5000) = 0.014300116441...`; `x_* = 0.002711571818314235`; `s_* = 0.002715251454291...`; `m_* <= 8/(625 e^2 ell) = 0.001732292.../ell`; `m_*^imp <= 1/(32 e^2 ell) = 0.004229228.../ell`; `625/256 = 2.44140625`; `R1(1/7)=15/49`, `R2(1/7)=15/64`, `R1(1/100)=201/10000`; `C_8=16/3`; `c_G=11/(3pi^2)=0.371511007...`; `17/(3pi^4)=0.058173899...`; Borel `c_*=3pi^2/11=2.691710291206...`, `s=11log2/(3pi^2)=0.25751180...`; `U_2(1)=(101-14sqrt7)/108 in (9/16, 19/32)`; boundary `U_2 <= 1427/3822 = 3/8 - 25/15288`.

- **Files.** `CLAIM.md`; `earlier report.lean` (1264 lines, import Init only); `core_theory.lean` (template); `CheckAxioms.lean`; `axioms.log` (41 audited declarations: 9 depend on no axioms, 1 on `[propext, Quot.sound]`, 1 on `[propext, Classical.choice]`, 30 on `[propext, Classical.choice, Quot.sound]`; no `sorryAx`); `lean_compile.log`; `lean_version.log`; `build_dag.py`; `dag_c22.json`; `gen_lean.py`; `gen_lean.log`; `certify.py`; `certify.log`; `certify_stdout.log`; `certificate.json`; `run_all.sh`; `run_all.log`.

- **One-line public summary.** A Lean 4 kernel-checked formalization plus an independent 110-check certificate proves the finite proof-graph algebra, bundle/cut minimality, acyclicity and exact rational constant cards for the shortest actual-Wilson proof chain, pinning it at nine open leaves with zero `sorry` and only standard Lean axioms.

- **Opening exploited -> result -> ledger item moved.** Opened the six accepted seed consumer artifacts (typed consumer DAG; three-gate factorization; UV-OS graph with UV feasibility and dyadic repair; C14 refinement; Borel cut frontier; terminal E/H2/M0 contracts with the route ceiling) and the accepted C22 synthesis DAG data. Result: first kernel-checked formalization of the monotone proof-system core and bitmask decision procedure, first kernel-checked semantic bundle/cut certificates and shortest-chain cardinality for the 69-node DAG, kernel-checked rational theorem cards for every load-bearing constant, an independent 110-check certificate with mutation rejection, and one prose-count erratum (21 versus 22 support rules). Ledger items moved: **C22-L1** finite DAG algebra formalized and kernel-checked (from OPEN to PROVED finite core; actual-Wilson targets remain OPEN); **C22-L6** acyclicity and scope soundness formally verified (PROVED); **C22-L7** exact-constant theorem cards formalized (PROVED rational core). No actual-Wilson leaf is closed or promoted.

---

## 1. Lean development

`earlier report.lean` is generated by `gen_lean.py` from `core_theory.lean` plus `dag_c22.json` and exact rational fractions. It contains no Mathlib import, no `sorry`, no custom `axiom`, no `native_decide`, no `unsafe` or `implemented_by`. All 41 declarations listed in `CheckAxioms.lean` are audited in `axioms.log`; every line either states "does not depend on any axioms" or lists a subset of `[propext, Classical.choice, Quot.sound]`.

### 1.1 Finite monotone proof system

- `Rule` carries a list of premise node indices and an output node index; `Derives rules seed n` is the inductive least monotone closure with constructors `seed` and `rule`.
- `Derives.mono` proves seed-set monotonicity; `Derives.lift` proves that a pointwise derivability implication lifts through arbitrary derivations.
- List closure: `closeStep`, `closeN`, `derivableB`; `closeN_sound` proves every closure consequence is derivable; `closeN_complete_of_rank` proves that any derivation whose rule edges strictly increase a natural-number rank is captured within `rank n + 1` rounds; `derivableB_iff_of_rank` packages soundness and rank-completeness as an iff.
- Reachability: `Reaches` is the reflexive-transitive closure of rule edges; `rank_lt_of_reaches` proves every reachable step strictly increases rank; `not_self_reaches` and `dag_acyclic` prove irreflexivity and acyclicity from a strict rank certificate.

### 1.2 Bitmask closure engine

For fast kernel reduction the concrete checks use a bitmask engine that is proved correct against `Derives`:

- `maskOf l = l.foldr (fun i acc => 2^i ||| acc) 0`; `testBit_maskOf_of_mem` and `mem_of_testBit_maskOf` prove the exact correspondence between membership in a list and bit membership in its mask.
- `and_maskOf_eq`, `testBit_of_and_eq`, `testBit_fireR`, `testBit_fireR_of_mem` prove that one parallel firing round of `fireR` adds exactly outputs of rules whose premise masks are set; `closeNR_sound` lifts this to arbitrary rounds.
- `fireR_mono`, `bitSub_fireR_self`, `closeNR_mono_fuel`, `closeNR_le`, `closeNR_le_of_le`, `closeNR_comm` provide monotonicity, persistence and round commutation; `closeNR_complete_of_rank` and `derivableMask_iff_of_rank` yield the proved decision procedure: for `rank n + 1 <= fuel`, `derivableMask fuel rules seedMask n = true` iff `Derives rules (fun y => seedMask.testBit y = true) n`.
- `bitsAll_spec`, `masksBoundB_spec`, `testBit_lt_of_lt_pow`, `bitSubB_true`, `bitSubB_of_testBit` and `antichainM_spec` convert Boolean mask checks into semantic statements about bit membership, bounds and inclusion.

This keeps the Lean kernel run under 12 seconds while the certificate still carries full semantic proofs, not merely Boolean reflections.

### 1.3 Concrete DAG certificate

The generated file encodes 69 node indices (`nodeCount = 69`, `C22_ProofChainCore = 69`), `dagOpen` (28 indices), `dagBase` (29 indices), `dagRules` (21 rules), and `dagRank : Nat -> Nat` with a maximum rank of 6. `rankCheckB_sound` converts the Boolean rank check into `RankOk`; `dag_rank_check` is proved by `decide`; `rankOk_dag` and `dag_acyclic` follow. `fuel = 8` covers every target rank bound, checked in `rank_ok_targets`.

Bundle and cut certificates are generated as explicit bitmask lists and proved by `decide`:

- `gapMasks`, `existMasks`, `wall2Masks`, `wall1Masks`, `m0Masks`, `clayMasks`, `clayAllGMasks` (8, 2, 6, 1, 1, 16, 16 masks).
- `gapCutMasks`, `existCutMasks`, `wall2CutMasks`, `clayCutMasks` (18, 11, 30, 29 masks).
- Each family has three kernel-checked theorems: a `masksBoundB` check (all masks below `2^69`), a `bundlesOkM` or `cutsOkM` Boolean check by `decide`, and a semantic theorem (`gapmasks_semantic`, `existmasks_semantic`, ..., `claycutmasks_semantic`) derived with `bundlesOkM_sound` or `cutsOkM_sound` and `rankOk_dag`. `bundle_certificates` and `cut_certificates` conjoin the semantic families.
- `clay_antichain_check` and `clay_antichain` prove inclusion-antichain status; `clay_shortest_cardinality` proves the minimum length is 9, there are exactly two length-9 bundles, their intersection has 8 leaves, and their symmetric difference is exactly `[E_WILSON]` and `[M0_DATUM]`; `exist_bundle_lengths` proves lengths `[8, 11]`; `targets_not_seeds` and `targets_not_base_derivable` prove target status and non-derivability from BASE alone.

The semantic mask predicates `IsBundleM` and `IsCutM` are stated directly in terms of `Derives` and bit membership; the independent Python certificate additionally verifies the corresponding list-level definitions (`IsBundle` with `B.erase x`, `IsCut` with `open.filter (x notin cut)`) against the same data, so both encodings are checked and the mask encoding is backed by the proved `maskOf` correspondence lemmas.

---

## 2. Exact constants and theorem cards

All theorem cards below are proved in `earlier report.lean` and audited in `axioms.log`; the Python certificate independently recomputes each numeric value from exact `Fraction` arithmetic.

| Lean theorem | Exact content | Independent check |
|---|---|---|
| `wall_constants` | `C_* = 1708/25`; `q = 3416/3425`; `1-q = 9/3425`; `3/274+1/274 = 2/137`; `C_new = 426149/6250 < C_*`; `q_new = 426149/428125`; `1-q_new = 1976/428125 > 23/5000`; `625/256 = 2.44140625`; `(625/256)(16/625)=1/16`; `512/35072 = 2/137`; `512/(2/137)=35072`; `1/4097 < 2/137`; `(2/137)/(1/4097)=8194/137` | PASS, exact Fraction |
| `phi_certificate` | `4510755686051960411795948830 / 315434892055266535668205698961 < 2/137` | PASS, exact cross-multiplication |
| `delta10_gt_inv8192` | `1/8192 < (25/1708)(3416/3425)^1024`, proved from `1708*3425^1024 < 25*3416^1024*8192` by `decide` | PASS, exact integer powers |
| `delta11_lt_inv8192` | `(25/1708)(3416/3425)^2048 < 1/8192`, proved from `25*3416^2048*8192 < 1708*3425^2048` by `decide` | PASS, exact integer powers |
| `log3425_bracket` | `2631195/10^9 < log3425Lo < log3425Hi < 2631196/10^9`, `log3425Hi < 26312/10^7`, `log3425Hi < 23/5000` for explicit rational endpoints | PASS, 2*atanh(9/6841) N=20 with rigorous tail |
| `log6332_bracket` | `6773988/10^7 < log6332Lo < log6332Hi < 6773989/10^7`, `677/1000 < lo`, `hi < 678/1000` | PASS, 2*atanh(31/95) N=30 with tail |
| `log2_bracket` | `693147/10^6 < log2Lo < log2Hi < 693148/10^6` | PASS, 2*atanh(1/3) N=30 with tail |
| `two137_lt_15_log2`, `fifteen_log2_partial_bounds` | `2/137 < 15 log2Lo` and `2/137 < 15*(56/81)`, ratio `> 700` | PASS, exact rational and series |
| `route_ceiling`, `route_ceiling_equality_case` | for all `C_A > 0, Gamma >= 1`: `min(1/2, 1/C_A)/Gamma <= 1/2`; equality when `C_A <= 2` and `Gamma = 1` | PASS, exact grid plus general Lean proof |
| `uv_feas_ok` | `R1(1/7)=15/49`, `R2(1/7)=15/64`, `(3/2)(15/343)=45/686 <= 15/49`, `45/686 > 201/10000`, `45/686 <= 21/100`, `R1(1/100)=201/10000` | PASS, exact Fraction |
| `wall2_ceilings` | `0.001732 < 8/(625 eHi^2)`, `8/(625 eLo^2) < 0.001733`, `0.004229 < 1/(32 eHi^2)`, `1/(32 eLo^2) < 0.004230` with `eLo=2.718281828`, `eHi=2.718281829` | PASS, e Taylor bracket |
| `pi_endpoint_constants` | `piLo=3.141592653589793`, `piHi=3.141592653589794`; `0.37151 < 11/(3 piHi^2)`, `11/(3 piLo^2) < 0.37152` | PASS, Machin pi bracket |
| `c14_floor_ineq` | for all `n >= 1`: `6 n^2 (n+1)^2 <= 24 n^4` and `12 n^2 (n+1)^2 <= 48 n^4` | PASS, exact check n=1..200 plus Lean proof for all n |
| `gap_floor_lt_23_5000_conditional` | if `log3425Lo <= L <= log3425Hi` then `L < 23/5000` | PASS, conditional consumer bridge |
| `c14_dims` | `1+21+120=142`, `20+360+400=780` | PASS, exact |

Additional certificate checks cover `U_2(1)=(101-14sqrt7)/108 in (9/16,19/32)` via exact rational squares, `3/8 - 25/15288 = 1427/3822`, flat-cyclic defect `45 log 2 = 31.19... > 2/137`, c_G and c_* brackets, Borel `c_*=3pi^2/11` and `s=11log2/(3pi^2)` brackets, and every `m_*`/`m_*^imp` matched-length dominance inequality.

---

## 3. Independent certificate and mutation tests

`certify.py` reads only its own transcription `dag_c22.json` (AST-literal extraction of the accepted synthesis data fields, no source execution or import) and auxiliary read-only log/data artifacts. `certify.log` ends with **SUMMARY: PASS=110 FAIL=0 TOTAL=110**. Main blocks:

- Graph/rank certificate: 69 nodes, 28 OPEN, 29 BASE, 13 derived with overlap `{I2_STRESS}`, 21 rules, Kahn visit count 69, maximum rank 6, transitive closure irreflexive.
- Exact bundle DP and independent closure-evaluator checks: bundle families and sizes, sufficiency and deletion-minimality, antichain, no empty bundle, no target derivable from BASE alone, shortest-chain tie and shared 8-leaf pack, C14 11-leaf bundle, Clay unions `2 x 8 = 16`, all-G adds `ALL_G_LIFT`.
- Exact minimal hitting sets: counts 18, 11, 29, 30; blocking and deletion-minimality through closure evaluator; Clay cut decomposition `7 + 4 + 18 = 29`; every gap cut contains both `E_WILSON` and `M0_DATUM`.
- Scope/barrier checks: no barrier or separator node in any rule input or node set; no model-class OPEN leaf; Clay ancestry excludes all 7 reserve leaves and every barrier; no C11/O4c/B_eff node in Clay ancestry; every OPEN and derived node has a path to a target.
- Exact rational/log/exp/pi checks: all constants listed above, with rigorous rational series remainder bounds.
- Cross-artifact consistency: accepted synthesis log reports 76 PASS / 0 FAIL and all 6 printed bundle families plus 4 cut counts match independent recomputation; seed consumer-DAG data has 56 nodes / 26 OPEN / 21 accepted / 16 rules / 141 PASS / 0 FAIL, 7 gap bundles, one 8-leaf existence bundle, 7 Clay bundles, 26 Clay cuts; the refined DAG equals the seed after the documented `BALABAN_B1_B3 -> R47` refinement, adds `M0_DATUM`, adds the C14 existence route, and explains `7 -> 8` gap bundles, `1 -> 2` existence bundles and `7 -> 16` Clay bundles.
- Lean static audit: no `sorry`, `native_decide`, `implemented_by` or `unsafe` tokens outside comments; no custom `axiom`; all required declarations present; `axioms.log` contains no `sorryAx` and only standard Lean axioms.
- Twelve mutation/corruption rejection tests: dropping the C14 rule changes existence bundle count; a fake `{FT_W}` gap bundle is insufficient; adding redundant `FT_W` breaks minimality; substituting a removed seed name is rejected; perturbing `2/137` or `C_*` breaks `q`; swapped dyadic bounds fail exact cross-multiplication; removing the M0 gap bundle changes counts; a forbidden token is rejected by the scanner; a truncated log bundle family fails equality; barrier use is detected; adding a cycle rule reduces Kahn visits below 69; altering `C_*` fails the `q` identity.

---

## 4. Axiom, sorry and statement-fidelity audit

- **Axioms.** `CheckAxioms.lean` audits 41 declarations. `axioms.log`: 9 declarations depend on no axioms, 1 on `[propext, Quot.sound]` (`dag_acyclic`), 1 on `[propext, Classical.choice]` (`targets_not_base_derivable`), and 30 on `[propext, Classical.choice, Quot.sound]`. No `sorryAx`, no custom axiom, no `Lean.ofReduceBool`/`native_decide` axiom. The only nonconstructive content is standard Lean classical logic and quotient/propext used by `grind`/`Rat` arithmetic and decidable reflection.
- **Sorry/native audit.** Raw Lean source contains zero `sorry` proof terms (the word appears only in the header comment stating its absence); zero `native_decide`; zero `unsafe`, `implemented_by` or `axiom` declarations. Concrete arithmetic and graph certificates are reduced by the kernel via `decide` and `grind` over exact rational/bitmask computations.
- **Statement fidelity map.**
  - `Derives`, `derivableMask_iff_of_rank`, `dag_acyclic`, `bundle_certificates`, `cut_certificates`, `clay_antichain`, `clay_shortest_cardinality` correspond exactly to the finite DAG-algebra claims of the campaign synthesis and seed consumer-DAG reports. They do not assert any analytic implication beyond the encoded support rules.
  - `IsBundleM`/`IsCutM` use bitmask membership; the proved `maskOf` correspondence lemmas plus the independent list-level certificate (`IsBundle`/`IsCut` with erased leaves and filtered cuts) verify the same claims in both encodings.
  - Rational theorem cards correspond to the exact constants printed in the seed reports and synthesis; the Lean statements are rational endpoint inequalities and exact cross-multiplied integer-power comparisons. The analytic fact that the real logarithm lies between `logLo` and `logHi` (resp. `e`, `pi` between their rational endpoints) is proved independently in `certify.py` by convergent series with explicit remainder tails; `gap_floor_lt_23_5000_conditional` makes the consumer bridge explicit as a conditional Lean theorem. This boundary is stated openly and is not presented as a Lean formalization of real analysis.
  - Erratum: the synthesis report prose "22 support rules" is contradicted by its encoded rule list and log (21 support rules; 69 nodes; 11 barriers). The certificate flags this as PASS of the erratum-detection check and records it in `certificate.json`. No numerical, bundle, cut or shortest-chain claim changes.
  - `I2_STRESS` dual status (OPEN leaf and C14 rule output) is checked acyclic and is not circular; the graph has no cycle through it.

---

## 5. Reproduction

From the slot directory, `./run_all.sh` runs deterministically with no network access:

1. `python3 gen_lean.py` regenerates `earlier report.lean` from `core_theory.lean` and `dag_c22.json` (log in `gen_lean.log`).
2. The pinned Lean 4 toolchain compiles `earlier report.lean` with exit 0 (12 seconds; `lean_compile.log`, `lean_version.log`).
3. `CheckAxioms.lean` prints the axiom dependencies of all 41 audited declarations into `axioms.log`.
4. `python3 certify.py` runs the independent 110-check certificate, writes `certify.log`, `certify_stdout.log` and `certificate.json`.

`run_all.sh` exits 0 with `SUMMARY: PASS=110 FAIL=0 TOTAL=110`; certificate SHA-256 fingerprints are recorded in `certificate.json`.

---

## 6. What is not proved, and remaining open leaves

The actual 4D SU(2) Wilson existence and mass-gap theorem is **not proved**. All 28 OPEN leaves on the DAG remain OPEN; the shortest `CLAY_SU2` frontier requires exactly 9 of them: the 8-leaf existence pack `{R47, I1_OPE, I2_STRESS, SP_BRIDGE, E1_O4_COV, E4_CLUSTERING, WIGHTMAN_FIELDS, STRESS_TENSOR}` plus either `E_WILSON` or `M0_DATUM`. `R47` remains a proof sketch with gaps; `UV_FEAS` is constructible and not an open analytic leaf; the C14 refinement gives a strictly longer 11-leaf existence route; all-G adds `ALL_G_LIFT`. The formalization closes no actual-Wilson leaf and does not upgrade any model-class, finite or conditional result to an actual-Wilson theorem.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
