# earlier report REPORT - Campaign C22 (F1): Machine-checked rational core and canonical shortest-DAG finite proof for the actual-Wilson proof chain

## Integrator card

- **Role / wave.** earlier report, Campaign C22 (Shortest actual-Wilson proof chain: assemble and close every remaining leaf), Formalization/Reproducibility 1 (F1), Wave report. Work confined to `the working archive/earlier report/`.
- **Exact claims / labels.**
  1. **`PROVED` (Lean 4 kernel, core only, 29 audited theorems): rational and algebraic core.** Exact Nat arithmetic proves `C*=1708/25`, `D*=2/137`, `C*D*=3416/3425`, `q=3416/3425<1`, `1-q=9/3425`, `gcd(3416,3425)=1`; Wall-II gap factor `1/16 > 16/625` (v7 Thm 66), ratio `625/256`, `(625/256)(16/625)=1/16`; MAC(2) `512*(1/35072)=2/137`; exact Wall-I dyadic errata `delta_10^max > 1/8192` and `delta_11^max < 1/8192` (exact Nat big-integer comparisons); and the symbolic **route-ceiling theorem** for every rational `C_A=a/b>0`, `Gamma=g/h>=1`: `varpi=min(1/2,1/C_A)/Gamma <= 1/2`, with equality iff `C_A<=2` and `Gamma=1`, and strict inequality when `C_A>2` (plus positivity of numerator/denominator).
  2. **`PROVED` (Lean 4 kernel, 24 audited theorems): canonical report 41-node/16-rule shortest-DAG core.** Acyclic by a rank function (0-4) on all 16 rules; monotone evaluator soundness and completeness (`derives=true <-> Derivable`) with `iter closed 5` exact because max rank is 4; 41 = 29 OPEN leaves + 2 closed base nodes (`BAL_PRINT`, `UV_FEAS_ETA`) + 10 derived heads (`E_HYP` is both an OPEN leaf and the head of `R_EHYP`, matching earlier report); exact minimal open-leaf bundle certification (sufficient + deletion-minimal by `decide`) for all six canonical targets: `OS_BASE` 1 bundle size `[5]`, `GAP_H2` 1 bundle `[4]`, `GAP_SEED` 6 bundles `[6,6,6,6,8,10]`, `BRIDGE_H2` 1 bundle `[11]`, `WIGHTMAN_SCALAR` 7 bundles `[7,7,7,7,7,9,11]`, `WIGHTMAN_ALL` 7 bundles `[11,11,11,11,11,13,15]`; none of the six targets derives from the two closed base nodes alone; every listed bundle is nonempty and contains only OPEN leaves (no closed base node, no derived node, no `I1`).
  3. **`PROVED` (Lean 4 kernel, finite graph certificate): legacy earlier report 56-node/16-rule DAG core.** Acyclicity by rank (0-6); evaluator soundness/completeness (`iter closed 7` exact); exact bundle tables (sufficient + deletion-minimal) for `GAP_TARGET` 7, `WALL_II_GAP` 6, `WALL_I_GAP` 1, `EXIST_AXIOMATIC_SU2` 1, `CLAY_SU2` 7, `CLAY_ALL_G` 7; minimal cut sets (blocking + deletion-minimal) 18/26/27 for `GAP_TARGET`/`CLAY_SU2`/`CLAY_ALL_G`; no target from accepted results alone; scope soundness (every gap/Wall-II bundle contains an actual-Wilson leaf; every Clay bundle contains the full 8-leaf existence pack and an actual-Wilson leaf). **Fidelity qualification:** this is the legacy earlier report abstract DAG, verified identical to its seed `dag.json`; earlier report/425 adjudicate its 8-leaf existence bundle as insufficient/over-coupled and supersede it as final frontier by the canonical 41-node graph (claim 2).
  4. **`PROVED` (independent Python certificate, 84 PASS / 0 FAIL):** `certify.py` independently re-encodes both DAGs, recomputes exact minimal bundles and hitting-set cut sets (canonical cut counts: `OS_BASE 5`, `GAP_H2 4`, `GAP_SEED 20`, `BRIDGE_H2 11`, `WIGHTMAN_SCALAR 21`, `WIGHTMAN_ALL 25`; legacy counts 7/6/1/1/7/7 bundles and 18/26/27 cuts), confirms exact equality of Lean hard-coded lists/rules with independent data and the seed `dag.json`, checks the rational constants (including the exact rational `atanh` bracket `0.002631195 < log(3425/3416) < 0.002631196`), audits both Lean sources for `sorry`/`admit`/`axiom`, and parses both `#print axioms` logs.
  5. **Axiom/sorry/statement-fidelity audit (`PROVED` audit result).** Both Lean files compile with zero errors and zero warnings under core Lean 4.37.0-rc2 (`C22Core.lean` imports only `Init.Data.Rat.Lemmas`; `C22Canonical.lean` has no explicit import); no `sorry`, no `admit`, no `axiom` declaration. `#print axioms` covers 53 theorems: 17 depend on no axioms, 36 use only `{propext, Classical.choice, Quot.sound}`, none uses `sorryAx`. The fidelity manifest in `certify.py` covers exactly the 53 audited theorem names; detailed table in `STATEMENT_FIDELITY.md`.
  6. **`OPEN` (actual Wilson).** No actual 4D SU(2) Wilson analytic leaf is proved, refuted, or formalized here. All 29 canonical report leaves, all legacy actual-Wilson leaves, existence, mass gap, and Clay remain `OPEN` (or `PROOF SKETCH WITH GAPS` for `R47`). The Lean theorems are exact finite graph/rational algebra only; they do not promote any model-class, finite, or conditional result to an actual-Wilson theorem.
- **Scope.** Finite AND-OR graph algebra, exact natural-number/rational arithmetic, and machine-checked axiom/sorry/statement-fidelity audit only. No analytic estimate, continuum limit, Wightman reconstruction, mass gap, or Clay claim is proved. The rational card is the conservative printed Smith constant card; the report sharpened exact-envelope card `C_exp=68.00418...`/gap `>363/50000` is not Lean-formalized here.
- **Constants.** `C*=1708/25`; `D*=2/137`; `q=3416/3425`; `1-q=9/3425`; `log(3425/3416) in (0.002631195, 0.002631196)`; `1/16 > 16/625`; ratio `625/256`; `512*(1/35072)=2/137`; `delta_10^max=25/1708*(3416/3425)^1024 > 1/8192`; `delta_11^max=25/1708*(3416/3425)^2048 < 1/8192`; `varpi=min(1/2,1/C_A)/Gamma <= 1/2` iff `C_A<=2, Gamma=1`; canonical bundle sizes `OS_BASE [5]`, `GAP_H2 [4]`, `GAP_SEED [6,6,6,6,8,10]`, `BRIDGE_H2 [11]`, `WIGHTMAN_SCALAR [7,7,7,7,7,9,11]`, `WIGHTMAN_ALL [11,11,11,11,11,13,15]`; canonical cut counts `5,4,20,11,21,25`; legacy bundle counts `7,6,1,1,7,7`; legacy cut counts `18,26,27`.
- **Files.** `CLAIM.md`, `REPORT.md`, `STATEMENT_FIDELITY.md`, `C22Core.lean` (667 lines, 64 theorem declarations, 29 audited, core Lean only), `C22Canonical.lean` (384 lines, 32 theorem declarations, 24 audited, core Lean only), `certify.py` (797 lines), `run.sh`, `lean_audit.log` (29 theorem audits), `lean_canonical_audit.log` (24 theorem audits), `certify.log` (`SUMMARY PASS=84 FAIL=0 TOTAL=84`), `submission.log`.
- **One-line public summary.** Machine-checked Lean 4 core of the shortest actual-Wilson proof chain: exact rational constants and the Wall-II route-ceiling theorem, an exact finite AND-OR evaluator, and the canonical 41-node/16-rule proof DAG with its exact minimal open-leaf bundles (shortest routes 6, 11, 4 leaves) plus the legacy seed DAG bundles/cuts, all with zero `sorry` and only standard core axioms; every actual-Wilson leaf remains OPEN.
- **Opening exploited.** earlier report consumer DAG (56 nodes, 16 rules, 7 minimal gap bundles, 18/26 cut sets), earlier report/255/376 rational and contract constants (`C*=1708/25`, `2/137`, `3416/3425`, `625/256`, `delta_10/11` erratum, route ceiling `varpi<=1/2`), and the accepted report canonical shortest DAG (earlier report/earlier report: 41 nodes, 16 rules, 29 leaves, exact bundle spectra and cut counts). All were prose plus Python certificates without a kernel-checked core.
- **Ledger item moved.** `C22-L6` and `C22-L7` from prose/Python to Lean-kernel-checked finite/rational core on both the final canonical 41-node DAG and the legacy earlier report seed DAG, with independent certificate and axiom/sorry/statement-fidelity audit; direct support to `C22-L1` (machine-checked canonical DAG acyclicity and exact minimal bundle table). Actual-Wilson `C22-L2..L5` and the theorem itself remain `OPEN` per earlier report/425.

---

## 1. Opening exploited -> result -> ledger status change

**Opening.** The C22 seed corpus has exact consumer-DAG data (earlier report: 56 nodes, 26 OPEN leaves, 21 accepted nodes, 9 derived nodes, 16 rules, 7 minimal `GAP_TARGET` bundles, 18/26 minimal cut sets) and exact rational contract constants (earlier report/255/376: `C*=1708/25`, `q=3416/3425`, `625/256`, `delta_10^max>1/8192>delta_11^max`, the Cor.102 route ceiling). In report, earlier report/earlier report assembled the canonical shortest DAG (41 nodes, 16 rules, 29 OPEN leaves, 2 closed base nodes, exact minimal bundles and cuts). All of this was checked only in Python, with no kernel-checked proof, no `#print axioms` audit, and no formal statement-fidelity map.

**Result.** Two core Lean 4 files compile cleanly and produce 53 axiom-audited theorems (zero `sorry`, standard axioms only): `C22Core.lean` (rational constants, symbolic route ceiling, and the full finite evaluator/bundle/cut/scope core of the earlier report seed DAG) and `C22Canonical.lean` (rank acyclicity, evaluator soundness/completeness, exact minimal bundle sufficiency/deletion-minimality and spectra for all six report canonical targets, base-only non-derivability, and leaf-only scope). An independent pure-stdlib Python certificate (`certify.py`, 84 PASS / 0 FAIL) re-derives both graphs and all constants, confirms exact equality of the Lean tables with independent data and earlier report `dag.json`, and audits the Lean sources and axiom logs. `STATEMENT_FIDELITY.md` maps every theorem to its source statement and label and names everything not formalized.

**Ledger status change (requested to Chief/Deputy; this slot does not edit campaign files).** `C22-L6` and `C22-L7` move from prose/Python-only to **`PROVED` for the finite/rational core with Lean 4 kernel certificate**, plus independent Python certificate and axiom/sorry/fidelity audit; `C22-L1` gains machine-checked canonical-DAG acyclicity and bundle certification. Actual-Wilson leaves and theorem remain `OPEN`: the canonical frontier is 6 leaves (existence+gap), 11 leaves (all-field Wightman+gap), or 4 leaves (OS-independent Wall-II gap), exactly as earlier report/425.

---

## 2. Rational and algebraic core (`C22Core.lean`, Part 1-2)

All statements are exact Nat equalities/inequalities (cross-multiplied rationals) or symbolic inequalities over positive natural numerator/denominator pairs; no floating point enters a Lean proof.

- **Smith Wall-I constants.** `D_star_times_C_star : 1708*2=3416 ∧ 25*137=3425`; `q_lt_one : 3416<3425`; `one_minus_q_num : 3425-3416=9`; `q_coprime : gcd 3416 3425 = 1`. Together: `D*=2/137`, `C*=1708/25`, `q=C*D*=3416/3425<1`, `1-q=9/3425`.
- **Wall-II gap constants.** `improved_gap_gt_old : 256<625` (i.e. `1/16 > 16/625`); `gap_ratio_identity : 1*(256*625) = (625*16)*16` and `gap_ratio_cancel : 625*16*16 = 256*625*1`, i.e. `m_*^imp/m_* = (1/16)/(16/625) = 625/256` and `(625/256)*(16/625)=1/16`.
- **MAC(2) bridge.** `mac_bridge_identity : 512*137 = 2*35072`, i.e. `512*(1/35072)=2/137`.
- **Dyadic coverage erratum (earlier report).** `delta10_gt_inv8192 : 1708*3425^1024 < 25*3416^1024*8192` (hence `delta_10^max > 1/8192`, the source claim `delta_10^max < 1/8192` is false); `delta11_lt_inv8192 : 25*3416^2048*8192 < 1708*3425^2048` (hence `delta_11^max < 1/8192`, the repaired level-11 coverage). Both are kernel-checked exact big-integer comparisons.
- **Route-ceiling theorem (symbolic, all rationals).** Write `C_A = a/b` (`a,b>0`) and `Gamma = g/h >= 1` (`h>0`, `h<=g`). Define `capNum a b = if a<=2b then 1 else b`, `capDen a b = if a<=2b then 2 else a` (so `cap = min(1/2, b/a)`), and `varpiNum = capNum*h`, `varpiDen = capDen*g` (so `varpi = min(1/2,1/C_A)/Gamma` as a positive rational).
  - `varpi_pos`: `0 < varpiNum` and `0 < varpiDen`.
  - `route_ceiling_le`: `2*varpiNum <= varpiDen`, i.e. `varpi <= 1/2`.
  - `route_ceiling_eq`: `2*varpiNum = varpiDen <-> a <= 2b ∧ g = h`, i.e. `varpi = 1/2` iff `C_A <= 2` and `Gamma = 1`.
  - `route_ceiling_lt_of_gt`: if `2b < a` (i.e. `C_A > 2`), then `2*varpiNum < varpiDen`, i.e. `varpi < 1/2` strictly.

  Proof idea: if `a<=2b`, `varpi = h/(2g) <= 1/2` since `h<=g`, with equality iff `h=g`; if `2b<a`, `2bh < ah <= ag`, so `varpi = bh/(ag) < 1/2`. This is the exact `(H2)` route-ceiling proposition of earlier report, now kernel-checked for all rationals.

**Not in Lean here:** analytic/logarithmic/`e` inequalities and the sharpened report exact-envelope constant (`C_exp=68.00418...`, gap `>363/50000`). `certify.py` verifies the conservative log bracket `0.002631195 < log(3425/3416) < 0.002631196` by exact rational `atanh` partial sums, and checks numeric ceilings `0.001732 < 8/(625e^2) < 0.001733`, `0.004229 < 1/(32e^2) < 0.004230`.

---

## 3. Canonical report 41-node shortest-DAG core (`C22Canonical.lean`)

Encoded graph (exact match to earlier report checked by `certify.py`): 41 nodes = 29 OPEN leaves + 2 closed base nodes (`BAL_PRINT` imported printed input; `UV_FEAS_ETA` constructible parameter) + 10 additional derived heads (`BAL_FULL, OS_BASE, E_PLUS, GAP_SEED, GAP_H2, BRIDGE_H2, E1_SCALAR, WIGHTMAN_SCALAR, E1_FRAME, WIGHTMAN_ALL`), with `E_HYP` simultaneously an OPEN leaf and the head of `R_EHYP`. 16 rules: `R_BAL_FULL`, `R_OS`, six E-supply rules (`R_E_DIRECT, R_E_CB0, R_E_CB1, R_E_UPT, R_E_POLY, R_E_O4`), `R_EHYP`, `R_GAP_SEED`, `R_GAP_H2`, `R_BRIDGE_H2`, `R_E1_SCALAR`, `R_WSCALAR`, `R_E1_FRAME`, `R_WALL`.

- **Acyclicity.** `rank` assigns 0 to leaves/base, then `BAL_FULL,E_PLUS,GAP_H2:1`, `OS_BASE,E_HYP:2`, `GAP_SEED,BRIDGE_H2,E1_SCALAR,E1_FRAME:3`, `WIGHTMAN_SCALAR,WIGHTMAN_ALL:4`. `acyclic_rank_check` proves by `decide` that every rule premise has strictly smaller rank than its head; `edge_rank_lt` extracts the inequality for any rule/input. Hence no cycle exists and any derivation is finite.
- **Evaluator exactness.** `derives closed n := iter closed 5 n` with `init closed n = isBase n || (isLeaf n && closed n)` and `step` adding any rule whose premises are already derivable. `derives_sound` and `derives_complete` prove `derives closed n = true <-> Derivable closed n` (inductive derivability from base, assumed leaves, and rules), so Boolean false certificates imply genuine non-derivability (`underivable_of_false`). `iter closed 5` is exact because the maximum rank is 4 (`rank_le_four`).
- **Exact minimal bundle certification (sufficiency + deletion-minimality).**

| Target | Bundles | Sizes | Lean sufficiency / deletion-minimality | Exactness / cuts (Python) |
|---|---:|---|---|---|
| `OS_BASE` | 1 | `[5]` | `osBase_bundles_sufficient`, `osBase_bundles_deletion_minimal` | 1 bundle, 5 singleton cuts |
| `GAP_H2` | 1 | `[4]` | `gapH2_bundles_sufficient`, `gapH2_bundles_deletion_minimal` | 1 bundle, 4 singleton cuts |
| `GAP_SEED` | 6 | `[6,6,6,6,8,10]` | `gapSeed_bundles_sufficient`, `gapSeed_bundles_deletion_minimal` | 6 bundles, 20 cuts (5 OS singletons + 15 E cuts) |
| `BRIDGE_H2` | 1 | `[11]` | `bridgeH2_bundles_sufficient`, `bridgeH2_bundles_deletion_minimal` | 1 bundle, 11 singleton cuts |
| `WIGHTMAN_SCALAR` | 7 | `[7,7,7,7,7,9,11]` | `wightmanScalar_bundles_sufficient`, `wightmanScalar_bundles_deletion_minimal` | 7 bundles, 21 cuts (5 OS + I2 singletons + 15 E cuts) |
| `WIGHTMAN_ALL` | 7 | `[11,11,11,11,11,13,15]` | `wightmanAll_bundles_sufficient`, `wightmanAll_bundles_deletion_minimal` | 7 bundles, 25 cuts (5 OS + I2 + 3 frame + SHARP_TIME singletons + 15 E cuts) |

`canonical_bundle_spectra` proves all counts/sizes by `decide`. Each listed bundle is nonempty and leaf-only (`canonical_bundles_open_only`), no closed base node or `I1` occurs, and none of the six targets derives from the base alone (`canonical_none_from_base`, `wightmanAll_underivable_from_base`). The shortest-chain verdicts follow: OS-independent gap needs 4 leaves (`GAP_H2`), existence+gap needs 6 (`GAP_SEED`), scalar Wightman+gap needs 7, all-field Wightman+gap needs 11.

**Semantics check (Python).** `certify.py` independently computes the complete minimal bundle families (handling `E_HYP` as leaf + rule head) and the minimal hitting-set cuts, obtaining exactly the earlier report spectra and cut counts above, and verifies all bundles are sufficient, deletion-minimal, and disjoint from base/derived nodes.

---

## 4. Legacy earlier report 56-node seed DAG core (`C22Core.lean`, Part 3-5)

- **Graph identity.** 56 nodes = 26 OPEN leaves + 21 accepted base nodes + 9 derived/target nodes; 16 rules (`R_W1, R_C102, R_W2A-report, R_XH2, R_CROSS_SC, R_G1-G3, R_EX1, R_EX2, R_CLAY_SU2, R_CLAY_ALL_G`), exact match to earlier report `dag.json` (checked in `certify.py`: rules, open/accepted sets, bundles, cut sets identical).
- **Acyclicity.** Rank 0 for leaves/accepted; `WALL_I_GAP, WALL_II_BP_DIAG, H2_DIAG_VIA_XAVG, SCHWINGER_SUBSEQ:1`; `EXIST_AXIOMATIC_SU2:2`; `WALL_II_GAP:3`; `GAP_TARGET:4`; `CLAY_SU2:5`; `CLAY_ALL_G:6`. `acyclic_rank_check` / `edge_rank_lt` prove strict rank increase along every rule; max rank 6 so `iter closed 7` is exact.
- **Exact evaluator.** `derives_sound`, `derives_complete`, `derives_iff` prove Boolean `derives` equals inductive `Derivable`; `underivable_of_false` converts false computations to non-derivability proofs. `derives_mono`/`derives_mono_closed` prove monotonicity in closed-leaf sets.
- **Bundles and cuts.** Proved by `decide`: sufficiency and deletion-minimality of all listed bundles (7 `GAP_TARGET`, 6 `WALL_II_GAP`, 1 `WALL_I_GAP`, 1 `EXIST_AXIOMATIC_SU2`, 7 `CLAY_SU2`, 7 `CLAY_ALL_G`), count identities (`gap_bundles_length` etc. in `bundle_counts`), and blocking + deletion-minimality of the 18 `gapCuts`, 26 `clayCuts`, 27 `clayAllCuts` (`gap_cuts_ok`, `clay_cuts_ok`, `clayAll_cuts_ok`, `cut_counts`). `certify.py` independently computes the exact minimal bundle and cut families and confirms equality with the Lean lists and seed `dag.json`.
- **Non-derivability from accepted results alone.** `wallI_not_from_accepted`, `wallII_not_from_accepted`, `gap_not_from_accepted`, `exist_not_from_accepted`, `clay_not_from_accepted`, `clayAll_not_from_accepted` are Boolean `false` certificates; `gap_underivable_from_accepted` and `clay_underivable_from_accepted` are their inductive forms.
- **Scope soundness.** `gap_bundles_scope` and `wallII_bundles_scope`: every minimal gap/Wall-II bundle contains at least one actual-Wilson leaf (scope tag actualWilson: 17 leaves). `clay_bundles_scope`: every Clay bundle contains the full 8-leaf existence pack (`existPack`) and at least one actual-Wilson leaf; `exist_pack_scope`: the pack consists of existence-scope leaves only. `no_rule_outputs_open`: no rule outputs an OPEN leaf; `rules_wellformed`: all rule endpoints are declared nodes.

**Fidelity qualification (important).** The earlier report 56-node graph is formalized faithfully as the seed artifact, but it is not presented as the final report frontier. earlier report/425 find the legacy 8-leaf existence bundle insufficient (it omits `R47`, `E_WILSON` and frame/sharp-time leaves and over-couples `I1_OPE`), and the canonical 41-node graph is the final frontier. The legacy Lean formalization remains valid finite-logic reuse (and its evaluator/rank theorems are the same proof architecture used for the canonical graph).

---

## 5. Axiom, sorry and statement-fidelity audit

- **Compilation.** `lean_audit.log` (29 lines) and `lean_canonical_audit.log` (24 lines) are produced by `run.sh` using core Lean 4.37.0-rc2; both contain zero errors and zero warnings.
- **No forbidden proof devices.** `certify.py` checks both `.lean` sources contain no `sorry`, no `admit`, no `axiom` declaration and no Mathlib import.
- **`#print axioms`.** 53 required theorem names are all present and audited: 17 depend on no axioms; 36 depend only on `propext`, `Classical.choice`, `Quot.sound`; none uses `sorryAx` or any other axiom. The axiom-free set includes all exact Nat comparisons and finite `decide` certificates in `C22Core` and `canonical_bundle_spectra`, `canonical_rules_wellformed` in `C22Canonical`.
- **Statement fidelity.** `STATEMENT_FIDELITY.md` maps every Lean theorem to its source statement, label and fidelity caveat. `certify.py` holds a 53-entry fidelity manifest and verifies it covers exactly the audited theorem list; all labels are `PROVED` strictly for the finite/rational algebraic core. Analytic/continuum/Wilson statements are excluded and listed in §6 of `STATEMENT_FIDELITY.md`.

---

## 6. Independent Python certificate and reproducibility

Run from `the working archive/earlier report/`:

```sh
sh run.sh
```

`run.sh` recompiles both Lean files into `lean_audit.log` and `lean_canonical_audit.log`, then runs `python3 certify.py`, which writes `certify.log`. Latest output: **SUMMARY PASS=84 FAIL=0 TOTAL=84** (pure Python 3 stdlib, deterministic, no network; optional read-only seed cross-check of `../earlier report/dag.json`). Sections: [1] exact rational constants and errata; [2] independent legacy DAG construction; [3] legacy bundles/cuts/scope; [4] seed `dag.json` cross-check; [4b] independent report canonical 41-node graph, bundle/cut computation and shortest-chain checks; [5] Lean source, axiom and fidelity audit.

The certificate was also run as two independent pieces: `lean` compilation (core only) succeeded with exit 0 in both cases, and `certify.py` exited 0.

---

## 7. Statement fidelity, scope boundary and what is not formalized

- **Formalized (Lean kernel):** finite/rational core on (a) the report canonical 41-node/16-rule graph and (b) the legacy earlier report 56-node/16-rule graph: rank acyclicity, evaluator soundness/completeness, bundle sufficiency/deletion-minimality (canonical all six targets; legacy all six targets), legacy cut blocking/minimality, scope soundness, base-only non-derivability, exact Nat constants and the symbolic route-ceiling theorem. Axiom/sorry audit is machine-checked.
- **Python-certified, not in Lean:** exact completeness of canonical bundle families and canonical hitting-set cut counts (5/4/20/11/21/25); exact legacy bundle/cut completeness (already the seed's recursive definition); seed `dag.json` equality; rational `log` bracket and numeric `e`-based ceilings; all non-`Nat` constants. The Lean bundle lists and rules are still verified by the kernel, and their definitions are checked by `certify.py` against the independent/seed data.
- **Not formalized at all in this lane (remain prose/Python or `OPEN`):** every actual 4D SU(2) Wilson analytic input and conclusion; all 29 canonical leaves; earlier report/260 exact-envelope constant `C_exp=68.00418...` and gap `>363/50000`; earlier report three-gate graph, earlier report 37-node UV-OS graph, earlier report C14 refinement, earlier report series/Borel cut graph, earlier report scope graph; `UV_FEAS_ETA` constructibility derivation; Balaban/Smith source readings; mass gap, existence, Clay.
- **Overclaim guard:** no sentence in the Lean files or this report asserts an actual 4D SU(2) Wilson theorem. The phrase "shortest actual-Wilson proof chain" refers to the conditional consumer-graph frontier; the actual-Wilson theorem remains `OPEN`.

---

## 8. Final labels

- **`PROVED` (Lean 4 kernel, finite/rational core):** all 53 audited theorems listed in `STATEMENT_FIDELITY.md` - exact Nat constant cards, symbolic route ceiling, both DAG acyclicity certificates, evaluator soundness/completeness, bundle sufficiency/deletion-minimality, legacy cut blocking/minimality, legacy scope soundness, canonical bundle spectra and base non-derivability.
- **`PROVED` (independent Python certificate, 84 PASS / 0 FAIL):** independent re-encoding of both graphs, exact minimal bundles and canonical cut counts, Lean/seed data equality, rational log bracket and constants, `sorry`/`axiom`/axiom-log audit.
- **`OPEN` (actual Wilson):** every actual 4D SU(2) Wilson leaf and the theorem itself; canonical shortest frontiers are 6 leaves (existence+gap), 11 leaves (all-field Wightman+gap), 4 leaves (OS-independent Wall-II gap), matching earlier report/425. No Clay statement is proved or refuted.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
