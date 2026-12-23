# Kernel-checked finite core and Lean audit for constructive RG, `(CF)_SN`, and terminal landing

**Campaign C08 formalization/reproducibility deliverable.** This report packages a
Lean 4 (Init-only) formalization of the campaign's exact rational/finite core, a
pure-stdlib machine-checkable certificate, a replay of the prior Opening-12
checks, and a fresh audit of the public Lean tree. Nothing here proves an actual
4D SU(2) Wilson statement; those targets remain `OPEN` and are labelled once at
the end.

## 1. Kernel-checked Lean core (`YM.W38_134.Core`)

`lean/YM/W38_134/Core.lean` (imports only `Init`; no Mathlib, no `sorry`, no
custom `axiom`, no `native_decide`, no `unsafe`) compiles cleanly under the
pinned toolchain `leanprover/lean4:v4.37.0-rc2`. It contains 34 closed theorems.

- **Terminal landing at order `β^8`.** `a1_beta8_surface_sum`
  (`1/6144 + 1/2048 = 1/1536`; planar plus 16 bumped surfaces),
  `beta_eff_beta4/beta6/beta8` (coefficients `1/128, -1/768, 1/1536`),
  `wilson_prediction_beta8` (`3*((1/64)^2/24) = 1/32768`),
  `ratio_exact_over_wilson` (`(1/110592)/(1/32768) = 8/27`), and
  `mismatch_beta8` (`1/32768 - 1/110592 = 19/884736`).
- **Two-coupling single-plaquette kill.** `two_coupling_ratio`
  (`(-5/13824)/(1/82944) = -30`) and `two_coupling_mismatch`
  (`-5/13824 - 1/82944 = -31/82944`).
- **`(CB1)` / rank-2 threshold identities.** `cb1_linear_identity`
  (`2/8192 - 1/4097 = 1/16781312 > 0`), `cb1_quadratic_identity`
  (`2x - 3x^2 - 1/4097 = 4093/274945015808 > 0` at `x=1/8192`), and
  `rank2_psi_certificate` (`2x - x^2/(1-x)^2 - 1/4097 =
  50311169/1125899856515072 > 0` at `x=1/8192`).
- **KP consumer constants and UCA counterexample.** `C_star_identity`
  (`C_* = 1708/25`, `C_*(2/137) = 3416/3425 < 1`, complement `9/3425`);
  `wrapping_factor_17` (if `|a|,|b| ≤ M` then `|16a-b| ≤ 17M`);
  `bulk_cancellation` (`16 n0^4 f - (2n0)^4 f = 0`); `uca_literal_value`
  (`16*2^4*(1/100 - 1/100^2/2) = 1592/625 > 2/137`);
  `n0crit19_rational_core` (`17*19^4 ≤ (2/137)*(27/10)^19`) and
  `n0crit18_rational_core` (`(2/137)*(272/100)^18 < 17*18^4`), with the
  analytic envelope `27/10 < e < 272/100` certified separately by rational
  Taylor bounds in the Python certificate.
- **Recoupling basis identity.** `link_tensor_spin_projector_form` proves over
  all `2^8 = 256` index tuples that `2*T4 = 3*P0⊗P0 + P1⊗P1`, i.e. the
  4-fundamental link tensor equals `P0⊗P0 + (1/3)P1⊗P1` in the positive
  spin-projector basis (`P0 = (1/2)εε`, `P1 = δδ - P0`).
- **Exact Racah 6j values.** `racahSum`/`sixjD2` formalize the Racah sum with
  doubled spins (`6j = S * sqrt(D2)`); exact proofs establish
  `{1/2 1/2 1; 1/2 3/2 1} = {1/2 1/2 1; 1 1 1/2} = -1/3` (`S=-24, D2=1/5184`),
  `{1/2 1/2 1; 1/2 1/2 1} = {1 1 1; 1 1 1} = +1/6` (`S=6, D2=1/1296` and
  `S=96, D2=1/331776`), and the negative all-positive example
  `{2 2 2; 2 2 2} = -3/70` (`S=-17010, D2=1/157529610000`).
- **Fusion rank.** `fusion_rank` proves `((m+2)^4 - m^4)/16 =
  (m+1)(m^2+2m+2)/2` for all rational `m`; `fusion_rank_1/2/3` give
  `N_e(1,2,3) = 5,15,34`.

**Axiom audit.** `lean/YM/W38_134/AxiomAudit.lean` prints `#print axioms` for all
34 declarations (`axiom_audit.log`): 33 depend on exactly the standard axioms
`[propext, Classical.choice, Quot.sound]`; `link_tensor_spin_projector_form`
depends on no axioms. There is no `sorryAx` or custom axiom.

## 2. Machine-checkable certificate (`research/code/w38_rg_finite_core_cert.py`)

Pure Python 3 stdlib, exact `fractions.Fraction` arithmetic, no network/reads
outside its own directory. It bundles the pure-stdlib exact `sl2` spin-network
evaluator (`spin_integral_exact.py`, internal campaign code). Log:
`PASS = 43, FAIL = 0` (`cert.log`). Checks cover:

1. All rational identities in §1 (plus `e` Taylor enclosures `27/10 < e <
   272/100` using `sum_{k≤10} 1/k!` and tail `< 1/(10!*10)`).
2. Exact 6j values and three finite sign-scan conventions:
   - doubled spins `1..4` (twice-spins `{1,2,3,4}`): `180/363` negative nonzero;
   - doubled spins `0..4`: `272/566` negative nonzero;
   - integer spins `0..3` (twice-spins `{0,2,4,6}`): `304` negative, including
     square-root-form entries. These are different domains, not contradictions;
     each matches the corresponding prior check when the domain is stated.
3. The 256-tuple link-tensor identity and rank 4 of the four pairing-basis
   structure tensors, establishing uniqueness of coefficients
   `(+1/3,+1/3,-1/6,-1/6)`.
4. Exact spin-network amplitudes: cube all-fundamental `1/16` and spin-1 `1/81`;
   two cubes meeting at one seam link `1/256`, `Amp(1,2)=Amp(2,1)=1/1296`;
   three-cube chain with 18 faces, 32 degree-2 links and 2 seam links:
   all-fundamental `1/4096`, mixed `Amp(1,1,2)=Amp(1,2,1)=Amp(2,1,1)=1/20736`;
   non-lattice-embeddable abstract four-plaquette support `-1/8`.
5. `N_e(m^6)` for `m=0..12`, with `N_e(1,2,3)=5,15,34`.

The prior Opening-12 check script replays cleanly from the campaign's internal
evaluator/data: `83 PASS / 0 FAIL` (`replay_w37_107.log`).

## 3. Public Lean tree audit (fresh snapshot)

`lean_audit.py` strips comments and scans the public Lean tree:

- **101 `.lean` files, 30,542 lines, 33 module directories plus 2 root files.**
- **3 code `sorry`s, all declared placeholders:** `YM/ChallengeV02/YMChallengeV02.lean:625`
  (final target theorem, declared draft placeholder) and
  `YM/report/Target.lean:57,75` (WP2 §3.5 main theorem and nontriviality corollary,
  declared placeholders). No other code `sorry`.
- **0** code `admit`, `axiom`, `native_decide`, `unsafe`, `implemented_by`,
  `extern`, or `opaque`; 288 `#print axioms` lines.
- **Import graph:** 11 Init-only modules (including `report.SDPIGram`,
  `report.Counterexamples`, `report.SDPIGramUpgrades`, `W36Cavalry`,
  `report.FluxSplit`, `report.PinnedCore`, `W37B2.TransferTower`,
  `W37_377.Core`, `W37_377.AxiomAudit`) and 90 Mathlib-dependent modules.
- **Independent kernel rebuild of the 11 Init-only modules** from read-only
  public sources into this slot's scratch build (`verify_init_modules.py`,
  `init_verify.log`): all 11 compile under `v4.37.0-rc2` with **0 errors**; 60
  declarations with `#print axioms` were collected - 38 use exactly
  `[propext, Classical.choice, Quot.sound]`, 22 depend on no axioms, and **0**
  use nonstandard axioms (`init_verify.json`).
- **Coverage limit:** the 90 Mathlib-dependent modules were not rebuilt (no
  Mathlib olean cache is present in the workspace; only source); this is a
  reproducibility boundary, not an error finding.

**Documentation / statement-fidelity flags (no edits made):**

1. `docs/FORMALIZATION.md` line 27 says "The source files avoid `sorry`...",
   contradicted by the 3 declared placeholder `sorry`s above. It should say the
   proved modules avoid `sorry`, with the three placeholder targets listed.
2. `docs/FORMALIZATION.md` module map lists `W37B2` but omits the two-file
   `W37_377` module (`Core.lean`, `AxiomAudit.lean`).
3. `research/LEAN_FIDELITY_AUDIT.md` refers to the old path
   `lean/YM/report/Target.lean` and reports 2 `sorry`s; the current path is
   `lean/YM/report/Target.lean`, and `ChallengeV02/YMChallengeV02.lean` also has a
   declared draft-target `sorry`. That audit predates the current tree and
   should be marked stale/re-run.
4. `docs/FORMALIZATION.md` "101 Lean source files across 33 module groups" is
   consistent if the 2 root files (`Test.lean`, `W36Cavalry.lean`) are excluded
   from group count; better wording is "33 module directories plus 2 root
   files".

## 4. Constant / scope audit of inherited Opening-12 claims

- **Wrapping factor.** `wrapping_factor_17` is the exact abstract inequality
  `|16ε1 - ε2| ≤ 17 max|ε|`. The concrete bound `17 C n0^4 e^{-c a n0}` requires
  `e^{-c a n0} ≤ 1/16`; otherwise the universal statement is `32 C n0^4
  e^{-c a n0}` (the independent repair already recorded in the Opening-12
  reports). The `n0^crit(1,1,1)=19` rational core uses `e > 27/10`, so
  `e^{-19} < 1/16` holds; definitions of `n0^crit` must include the
  `e^{-can}≤1/16` clause or use `32C`.
- **Order `β^8` only.** The formal series `a_1 = 2 r_1^4 + 32 r_1^8` truncated
  to `β^8` gives the verified coefficients above; beyond `β^8` area-10 supports
  enter (the truncated expression's `β^10` coefficient `-799/4423680` differs
  from the full `+509/1105920`). The Lean core claims only order `β^8`.
- **Rank-2 `ψ` certificate.** The exact rational certificate matches
  `2x - x^2/(1-x)^2 - 1/4097 = 50311169/1125899856515072 > 0` at `x=1/8192`.
  The elementary inequality `2x - 3x^2 > 1/4097` is true but is not a universal
  upper bound on `ψ`; the certified lower-bound comparison is the one above.
- **Recoupling positivity scope.** The positive channel weights in the
  spin-projector basis are proved; pairing-basis coefficients include
  `(+1/3,+1/3,-1/6,-1/6)`. This is basis-qualified local positivity, not a
  global lattice-embeddable sign theorem; the abstract four-plaquette negative
  support `-1/8` and the 6j signs show termwise positivity is unavailable.
  Lattice-embeddable negativity beyond computed supports remains `OPEN`.
- **No actual-Wilson upgrade.** The finite rational core and basis identity do
  not supply `(CF)_SN`, `(UCA*)`, `(CB0)/(CB1)`, `E`, or a mass gap.

## 5. Claim ledger

| # | Claim | Label | Evidence |
|---|---|---|---|
| 1 | 34 Init-only Lean theorems: `β^8` mismatch `8/27`, `19/884736`, `-30`, CB1/rank-2 identities, wrapping/bulk/UCA/`n0^crit` arithmetic, 256-tuple link tensor, exact 6j values, fusion rank | `PROVED` (kernel-checked) | `Core.lean`; `axiom_audit.log` |
| 2 | 43 exact certificate checks incl. 6j scans `180/363`, `272/566`, `304`, spin-network amplitudes `1/16,1/81,1/256,1/1296,1/4096,1/20736,-1/8`, fusion ranks | `PROVED` (exact finite arithmetic) | `cert.py`, `cert.log` |
| 3 | Public lean tree: 101 files, 3 declared placeholder `sorry`s, 0 custom axioms/`native_decide`; 11 Init-only modules kernel-rebuilt, 60 declarations standard-axiom-only or axiom-free | `PROVED` / audit | `lean_audit.log`, `init_verify.log` |
| 4 | Docs flags (F1-F4) and domain-specific 6j scan-count wording | audit flag | §3-§4 |
| 5 | `(CF)_SN`, `(UCA*)`, `(CB0)/(CB1)`, `E`, actual 4D SU(2) Wilson mass gap | `OPEN` | unchanged; no a Clay-level result/a breakthrough claim |

## 6. Reproduction

Public files: `lean/YM/W38_134/Core.lean`, `lean/YM/W38_134/AxiomAudit.lean`,
`research/code/w38_rg_finite_core_cert.py`, `research/code/spin_integral_exact.py`.

```sh
# from the Lean workspace with the pinned toolchain:
lake env lean YM/W38_134/Core.lean
lake env lean YM/W38_134/AxiomAudit.lean       # prints the 34 axiom sets
# certificate:
python3 research/code/w38_rg_finite_core_cert.py   # expects spin_integral_exact.py
```

Campaign working logs additionally hold `lean_audit.{py,log,json}`,
`import_graph.{py,log,json}`, `verify_init_modules.py`/`init_verify.log`,
`cert.log`, `axiom_audit.log`, and `replay_w37_107.log` (83/0).

**Labels:** rational/finite Lean theorems and certificate values `PROVED`;
the pre-existing conditional implication ledger (`(CF)_SN ⇒ (UCA*) ⇒ E` on
standard KP) is quoted `PROVED-CONDITIONAL`, not re-formalized. Actual 4D SU(2)
Wilson `(CF)_SN`, `(UCA*)`, `(CB0)/(CB1)`, `E`, mass gap: `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
