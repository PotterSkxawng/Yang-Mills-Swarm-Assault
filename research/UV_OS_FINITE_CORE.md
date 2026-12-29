# earlier report REPORT - F1 Formalization/Reproducibility: machine-checked finite UV-OS dependency DAG, rational UV-feasibility core, and finite OS/Wightman algebra

## Integrator card

- **Slot / role / ledger item.** earlier report, Formalization/Reproducibility 1 (F1), Campaign report-C06 (`T2_UV_OS_EXIST`), ledger item **report-C06-L7 only**.
- **Exact labels / scope.**
  1. **`PROVED` (fresh Lean 4.37.0-rc2 kernel core, `UVOSCoreW54.lean`, 120 audited theorems, exit 0 via earlier report L2 queue, 0 bytes diagnostics in `lean_compile.log` except queue JSON + `EXIT=0`).** Import `Init` only (no Mathlib, no `sorry`, no `admit`, no `axiom` declaration, no `native_decide`, no `unsafe`/`partial`/`opaque`/`extern`). Final queued compile 00:44:13Z-00:45:54Z wall **100.6 s**, exit 0; final queued audit compile 01:55:51Z-01:57:02Z wall **71.4 s**, exit 0. Axiom audit: **120/120 theorems printed**, 15 axiom-free, 105 use only subsets of `{propext, Classical.choice, Quot.sound}`; **zero `sorryAx`, zero `Lean.ofReduceBool`**, forbidden-token scan clean (comment-stripped). All names/axioms in `lean_axioms.log`.
  2. **`PROVED` (independent pure-stdlib exact Python certificate, `certify_w54_117.py`, deterministic, no network).** `certify_w54_117.log`: **SUMMARY PASS=73 FAIL=0 TOTAL=73, CERT_EXIT=0**. Independently reconstructs the 37-node/52-edge earlier report extended graph and its 19 grouped AND-rules, verifies acyclicity, verifies **all 2^8 = 256 open-leaf subsets** for all ten targets (`target derivable iff every cut-mask bit present`), UV_FEAS-alone closure `{UV_FEAS}`, no rule output `UV_FEAS`, external/toy firewall, Epm→F14 only; checks all exact Fraction/big-integer constants; checks finite OS algebra samples including a non-PSD control; checks Lean source token/import/audit invariants; checks 7 dependency pins; **9/9 corruption controls detected**.
  3. **`PROVED` (finite-dimensional OS/Wightman finite core).** Generic finite symmetric bilinear form on `(Nat → Rat)`: positivity ⇒ OS Cauchy-Schwarz, null-vector orthogonality, rank-one kernel sum-of-squares positivity, and free-covariance reflection-positivity `bform = (Σ x_t r^{t+1})² ≥ 0` with OS Cauchy-Schwarz. This is a finite-dimensional model-class theorem only (never actual Wilson).
- **Scope firewall.** This is a **non-secondary-tier finite-DAG / exact-rational formalization and reproducibility artifact**. It does **not** prove actual 4D SU(2) Wilson UV-OS existence, Wightman axioms, continuum, reflection positivity of the Wilson measure, mass gap, `(H2)/(H1)/BP_loc`, or any CLAY target. All actual-Wilson inputs (`R47, I1, I2, E, SD_FRAME, WARD_FRAME, AN_FRAME, SHARP_TIME`) remain **OPEN**; `BAL` remains a printed-input package with its source-reading patches. No toy/finite/model-class result is promoted.
- **Constants.** `R1(1/7)=15/49`, `R2(1/7)=15/64`, `R1(1/10)=21/100`, `R1(1/100)=201/10000`, `R2(1/1000)=2001/1002001`; witness `D'=3/2`, `D'γ²=45/686`, `γ²=15/343` feasible at `β_B=1/7` and `1/10` but fails at `1/100`; max `γ²=10/49` at `β=1/7,A=1,E=0`; report witness `D'=11/2`, `D'/h=11/58≤21/100`, `u0/u1=62/51>121/100`; `C_8=16/3`; `16(2)(2^4)=512`, `512/(2/137)=35072`, `512·(1/35072)=2/137`; `C_new=426149/6250<C*=1708/25`, `q_new=426149/428125`, `1−q_new=1976/428125>23/5000>26312/10^7`; `δ_10^max>1/8192>δ_11^max`, `δ_10^max<13/5000`, `Φ_*(13/5000)<2/137`; Wall-II `625·16·16=256·625`, `(625/256)(16/625)=1/16`.
- **Files.** `the working archive/earlier report/` `{UVOSCoreW54.lean, UVOSCoreW54Audit.lean, audit_names.txt, make_audit.py, lean_compile.log, lean_audit_raw.log, lean_axioms.log, certify_w54_117.py, certify_w54_117.log, REPORT.md, CLAIM.md, STATUS.md, PERMISSION_REQUEST.md}`. Scratch `Test*.lean` deleted; no `.olean`/`.lake`/repo/tmp/raw copies; own footprint <80 KB text-only.
- **One-line public summary.** A fresh Lean 4 kernel core (120 audited theorems, no `sorry`/extra axioms/`native_decide`, `import Init` only) plus an independent 73-check pure-Python certificate certifies the 37-node/19-rule UV-OS extended dependency DAG and all ten cut-set iff theorems, exact rational UV-transfer feasibility algebra, exact Wall-I/II constants, and finite-dimensional OS/Wightman Cauchy-Schwarz/reflection-positivity algebra; actual-Wilson UV-OS and Wightman existence remain OPEN.

---

## 1. Target selected and finite statement lock

`T2_UV_OS_EXIST` asks for actual 4D SU(2) Wilson UV-OS existence and Wightman axioms. Its load-bearing analytic leaves are `R47` (Smith Remark 4.7 reading, PROOF SKETCH WITH GAPS), `I1`, `I2`, `E`, `SD_FRAME`, `WARD_FRAME`, `AN_FRAME`, `SHARP_TIME` (all OPEN), with the constructible parameter node `UV_FEAS` added downstream of `T48_5` in earlier report. No finite/rational statement can prove or refute those analytic inputs. The strongest finite part - and this artifact - is:

1. the exact 37-node / 19-AND-rule UV-OS extended consumer graph (`earlier report` seed 36 nodes + `UV_FEAS`), with machine-checked generic AND-derivation semantics, exact rank/depth acyclicity, and ten exact cut-set iff theorems;
2. the exact rational UV-transfer feasibility algebra `UV_FEAS` (why `UV_FEAS` is a constructible parameter node, not an open analytic leaf, and why omitting it was an erratum);
3. exact consumer/dyadic constant certificates (`δ_10, δ_11, Φ_*, MAC(2)`, Wall-II factors);
4. a generic finite-dimensional OS/Wightman core (Cauchy-Schwarz from positivity, null orthogonality, rank-one/free-covariance reflection positivity).

## 2. Lean kernel core `UVOSCoreW54.lean` (120 theorems)

- **Toolchain pin.** Lean `4.37.0-rc2` (`commit 97c12b4b3a30da846df0acb6ea9bedffa21428ea`), `import Init` only. No Mathlib, no `ring`/`linarith`, no `native_decide`; tactics used are kernel-checked `decide`, `omega`, `grind`, `simp`, induction, and explicit algebra. Every build was routed through the **earlier report bounded queue (L1/L2)**; no direct/unqueued Lean build was issued after the queue advisory.
- **Queue/compile evidence.** `lean_compile.log`: `wall_s=100.602`, `exit=0`, `EXIT=0`, `slot=L2`, `owner=earlier report`, started `2026-12-26T00:44:13Z`, ended `00:45:54Z`. `lean_audit_raw.log`: audit compile `wall_s=71.359`, `exit=0`, `AUDIT_EXIT=0`, started `01:55:51Z`, ended `01:57:02Z`.
- **Axiom/sorry/native_decide audit.** `make_audit.py` produced `UVOSCoreW54Audit.lean` (core + 120 `#print axioms`), `audit_names.txt` (120 names, exact order match). `lean_axioms.log`: 120 lines; **15** `does not depend on any axioms`; all other lines use only subsets of `{propext, Classical.choice, Quot.sound}`; **zero `sorryAx`**, **zero `Lean.ofReduceBool`**. Source forbidden-token scan clean; no `sorry`/`admit`/`axiom` declarations.
- **DAG / rank / cut theorem list (group §1; 54 theorems):**
  - Concrete graph: `node_all_mem`, `dag_nodes_card` (`37`), `dag_rules_card` (`19`), `dag_rank_ok_bool`, `dag_rank_ok`, `rank_lt_37`, `dag_depth_ok_bool`, `dag_depth_ok`, `depth_le_10`.
  - Generic AND-rule semantics/closure: `step_mono`, `iter_succ_true`, `iter_add_true`, `iter_mono_le`, `iter_sound`, `iter_complete_rank`, `derives_iff_iter37`, `mem_closeStep_iff`, `closeN_mono`, `closeN_sound`, `closeN_complete_iter`, `closeN_complete_derives`, `derives_iff_closeN37`, `iter_complete_depth`, `derives_iff_iter11`, `derives_iff_closeN11`, `Derives.mono`, `derivesD_iff`.
  - Compact cut certificates: `cutMasks_lt_256`, `seedsSubset_sound`, `mask_remove_subset_checked`, `mask_remove_subset_of_bit_zero`, `missingBit_ok_cutmasks`, `missingBit_ok_of_mem`, `cutSubset_checked`, `seedsSubset_of_mask_eq`, `removalFail_of_mem`, `cut_iff`.
  - Ten target cut-iff theorems (`∀ m<256`, `derivesD (maskSeeds m) t = true ↔ (m &&& k) == k`): `dag_OS_BASE_cut_iff` (k=1), `dag_OPE_cut_iff` (3), `dag_STRESS_cut_iff` (5), `dag_GAP_cut_iff` (9), `dag_E4_COORD_cut_iff` (9), `dag_E1_SCALAR_cut_iff` (13), `dag_WIGHTMAN_SCALAR_cut_iff` (13), `dag_CLUSTER_SCALAR_cut_iff` (13), `dag_E1_FRAME_cut_iff` (125), `dag_WIGHTMAN_ALL_cut_iff` (253).
  - Firewalls/closure: `dag_cut_sufficiency`, `dag_uv_feas_alone_closed` (`closure({UV_FEAS})={UV_FEAS}`), `dag_uv_feas_alone_no_target`, `dag_no_rule_outputs_uv_feas`, `dag_uv_feas_in_no_cut`, `dag_external_toy_firewall`, `dag_epm_only_f14`.
- **UV_FEAS rational algebra (group §2, 36 theorems):** `uvfeas_R1_seventh`, `uvfeas_R2_seventh`, `uvfeas_R1_tenth`, `uvfeas_R1_hundredth`, `uvfeas_R2_thousandth`, `uvfeas_R1_zero`, `uvfeas_R1_pos`, `uvfeas_Dp_pos`, `uvfeas_beta_zero_impossible`, `uvfeas_witness_Dp`, `uvfeas_witness_Dg2`, `uvfeas_witness_feasible_1_7`, `uvfeas_witness_feasible_1_10`, `uvfeas_witness_fails_1_100`, `uvfeas_max_gamma2_seventh`, `uvfeas_max_gamma2_witness`, `uvfeas_w2_Dp`, `uvfeas_w2_Dp_div_h`, `uvfeas_w2_feasible_condition`, `uvfeas_w2_ratio_gt`, `uvfeas_w2_u_ratio`, `uvfeas_w2_h_eq`, `uvfeas_w2_band2`, `uvfeas_w2_band3`, `uvfeas_w2_band4`, `uvfeas_w2_u_ge_inv_gamma2`, `uvfeas_C8_value`, `uvfeas_Epm_bound`, `uvfeas_ratio_35072`, `uvfeas_MAC2`, `uvfeas_threshold_chain`, `uvfeas_Cnew_lt_Cstar`, `uvfeas_qnew`, `uvfeas_one_minus_qnew`, `uvfeas_one_minus_qnew_gt`, `uvfeas_seed_log_lower`.
- **Consumer/dyadic constants (group §3, 7 theorems):** `wall1_delta10_gt_inv8192`, `wall1_delta11_lt_inv8192`, `wall1_delta10_lt_x0`, `wall1_Phi_x0_lt_two_over_137`, `wall1_MAC2_integral`, `wall2_factor`, `wall2_gap_ratio`.
- **Finite OS/Wightman core (group §4, 23 theorems):** `fsum_zero`, `fsum_congr`, `fsum_add`, `fsum_mul_left`, `fsum_mul_right`, `fsum_nonneg`, `fsum2_swap`, `bform_add_left`, `bform_smul_left`, `bform_add_right`, `bform_smul_right`, `bform_symm`, `bform_quad_expand`, `rat_sq_nonneg`, `rat_sq_pos_of_ne`, `os_cauchy_schwarz`, `os_null_orthogonal`, `rank1_symm`, `bform_rank1`, `os_psd_rank1`, `free_OS_SOS`, `free_reflection_positivity`, `free_OS_cauchy_schwarz`.

## 3. Independent Python certificate `certify_w54_117.py`

`certify_w54_117.log`: **PASS=73 FAIL=0 TOTAL=73, CERT_EXIT=0**. Sections:
- A (10 PASS): independent graph reconstruction: 37 nodes, 52 edges grouped into 19 AND-rules, acyclic, UV_FEAS source, exhaustive 256-mask iff for all 10 targets, UV_FEAS-alone closure, no rule outputs UV_FEAS, external/toy firewall, Epm only F14, full closure.
- B (31 PASS): exact rational UV_FEAS algebra with `fractions.Fraction` and integer big-int comparisons (all constants above, feasibility/failure witness, β=0 impossibility, report witness/band, C8/Epm/MAC2, sharpened constants).
- C (7 PASS): exact big-integer/bracket consumer constants (`δ_10>1/8192>δ_11`, `δ_10<13/5000`, `Φ_*(13/5000)<2/137`, MAC2, Wall-II).
- D (7 PASS): finite-dimensional OS samples: Cauchy-Schwarz on rank-one kernel, rank-one SOS identity, null-vector orthogonality, diagonal PSD control, **indefinite kernel non-PSD control violates OS Cauchy-Schwarz**, free-covariance reflection positivity and SOS at `r=1/2,T=3`.
- E (12 PASS + INFO): Lean source forbidden-token scan clean, `import Init` only, 120 unique theorem names, `audit_names.txt` exact match, 120 audit lines exact order, axioms subset standard core, zero `sorryAx`/`ofReduceBool`, 15/120 axiom-free, all 7 dependency pins present/nonempty with SHA-256 recorded.
- F (9 PASS): corruption controls: injected `native_decide`, injected `sorry`, injected `sorryAx` audit line, dropped UV_FEAS→T48_5 rule, deleted WIGHTMAN_ALL SHARP_TIME bit, flipped delta exponent, tampered Wall-II factor, tampered Φ numerator, dropped AN_FRAME parent of E1_FRAME - all detected.

Pinned inputs (SHA-256 prefixes printed in log): frozen report opening ledger `6f5459828e7f3749…`; earlier report `bridge_certify.py` `879530b0794b98e7…`, `REPORT.md` `0d32d6a5115dae02…`, `bridge_certify.log` `be7bbda703bacc1d…`; earlier report `BRIDGE_CARD.md` `e3899fee68b4f012…`; earlier report `SDCoreW53.lean` `cbd1c0ab795fd04e…`, `REPORT.md` `8d7e94fc52129ab4…`. Own hashes in log: `UVOSCoreW54.lean` `49f237158ed26496…` (40,637 B), `make_audit.py` `3625505cae4c4690…` (557 B), `certify_w54_117.py` `9f474ea8b3b46b28…` (16,325 B).

## 4. QC: non-vacuity / meaningfulness

- No theorem has conclusion `True`, `∀ _ : X, True`, or an assumption-free placeholder. Every DAG theorem is a concrete `Bool`/`Prop` statement about the fixed 37-node rule list, concrete closure rounds, concrete masks, or `Derives` semantics; negative theorems are cross-checked independently in Python (exhaustive 256-mask and closure checks), not merely self-reported by `decide`.
- `cut_iff` is a genuine generic lemma with hypotheses: sufficiency (`derivesD (maskSeeds k) t = true`), removal failures for cut bits, checked subset monotonicity, and the `missingBit` arithmetic witness; concrete cut theorems instantiate it with decided facts.
- The finite OS core is proved as universal quantified algebra (`∀ n G x y`, etc.) from symmetry/positivity assumptions; its Python section includes positive and negative controls (indefinite kernel violates Cauchy-Schwarz), so the certificate is not vacuously all-PASS.
- The certificate script's 9 corruption controls mutate independent inputs/branches and are detected; the scan is comment-stripped and checks `import Init` only.

## 5. Fidelity limits and OPEN scope

1. **Not actual-Wilson UV-OS existence.** This artifact certifies finite graph logic and rational/finite-dimensional algebra only. Smith `Thm 1.1` existence chain, `R47` source reading, `I1`, `I2`, `E`, frame/sharp-time inputs, all-field Wightman reconstruction, and CLAY_SU2 remain **OPEN**.
2. **UV_FEAS is parameter feasibility, not analytic existence.** `UV_FEAS` is a constructible parameter node (`β_B=1/7`, then `γ²≤15/(49D')`); its absence from the earlier report seed graph was an erratum repaired there. `R47` remains `PROOF SKETCH WITH GAPS`; `BAL` remains printed-input with reading patches.
3. **Finite OS core is model-class / finite-dimensional.** Free-covariance reflection positivity and rank-one SOS are finite-dimensional rational algebra, not reflection positivity of actual 4D SU(2) Wilson (never promoted).
4. **Constants are conditional consumer constants.** `δ_10/δ_11/Φ_*/MAC(2)` and Wall-II factors are exact rational/big-integer identities from earlier report/earlier report; they attach to leaves (`E`, `H2_DIAG`, etc.), not to `UV_FEAS`, and do not supply missing analytic inputs.
5. **No secondary-tier claim.** Per LEAD_PROTOCOL §0 toy/finite/model-class/Lean-only/audit/constant results never qualify as secondary-tier; this is reproducibility/formalization support only.

## 6. Reproduce (queue only; no direct Lean builds)

```sh
# Core compile via earlier report bounded queue (L2; wait up to 300 s)
the working archive/earlier report/run_lean.sh L2 earlier report the working archive/earlier report/UVOSCoreW54.lean 300 v4.37.0-rc2 300 \
  > the working archive/earlier report/lean_compile.log 2>&1; echo EXIT=$? >> the working archive/earlier report/lean_compile.log

# Audit file + queued audit compile; extract axioms; run independent certificate
python3 the working archive/earlier report/make_audit.py > the working archive/earlier report/make_audit.log 2>&1
the working archive/earlier report/run_lean.sh L2 earlier report the working archive/earlier report/UVOSCoreW54Audit.lean 300 v4.37.0-rc2 300 \
  > the working archive/earlier report/lean_audit_raw.log 2>&1; echo AUDIT_EXIT=$? >> the working archive/earlier report/lean_audit_raw.log
grep -E "depends on axioms|does not depend" the working archive/earlier report/lean_audit_raw.log > the working archive/earlier report/lean_axioms.log
python3 the working archive/earlier report/certify_w54_117.py > the working archive/earlier report/certify_w54_117.log 2>&1
```

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
