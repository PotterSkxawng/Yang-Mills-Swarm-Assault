# Finite rational E_WILSON core: pure-Init Lean 4 kernel certificate and exact rational audit

## Summary of claims

- **Claims:**
  1. Proved (Lean 4 kernel, pure `Init`, no `sorry`, no custom axioms): the finite rational E-defect core. 40 theorems in `YM.EWilsonFiniteCore`: `C_* = 1708/25`, `s_* = 2/137`, `q = C_* s_* = 3416/3425 < 1`, `1 - q = 9/3425`, `C_*^{-1} = 25/1708`; dyadic doubling induction (`dyadic_doubling_aux`, `dyadic_doubling`, `dyadic_doubling_consequence`): if `0 <= δ_0 <= s_*`, `δ_j >= 0`, `δ_{j+1} <= C_* δ_j^2`, then `C_* δ_j <= q^{2^j}`, `δ_j <= (25/1708) q^{2^j}`, and for `j >= 1`, `δ_j <= s_*`; exact defect algebra (`Tdef_const`, `Tdef_sub`, `bulk_cancel`, `Tdef_bulk`); spectator threshold `15 c <= 2/137 ↔ c <= 2/2055` with exact rational witnesses; alternating subsequence witness `alt_subsequence_E` vs `alt_not_eventual`; rational envelope `Ψ(13/5000) = 4510755686051960411795948830/315434892055266535668205698961 < 2/137` (`psi_x0_value`, `psi_x0_lt`) and monotonicity on `[0, 13/5000]` (`psi_mono_term`, `psi_mono_on_box`); exact dyadic coverage repair `delta10_gt` (`δ_10 > 1/8192`) and `delta11_lt` (`δ_11 < 1/8192`); finite weighted handoff cutoff lemma (`weighted_handoff_cutoff`); MAC(2) arithmetic `512/35072 = 2/137`.
  2. Certified exact rational computation (Python stdlib `fractions`, independent of Lean): `verify_certs.py` PASS=58 FAIL=0 with 8 corruption controls rejected; outward fixed-point 48-digit enclosures certify `Phi_*(13/5000) <= Ψ(13/5000) < 2/137`, root bracket `271157/10^8 < x_* < 271158/10^8` with `Phi_*^upper(271157/10^8)=0.014598519999098857 < 2/137=0.014598540145985401 < Phi_*^lower(271158/10^8)=0.014598630799086626`, exact fraction equality for `Ψ(x_0)`, and independent recomputation of the exact-envelope constant `C_exp(2/137) in [68.00418068843942, 68.00418068843942]` with `-log q_exp > 7237/10^6 + (7237/10^6)^2/2 > 363/50000`.
  3. Source-fidelity / dependency pins: local sources line-locked for the one-sided `E^+` quantifiers, `E^+` vs `E^{±}` separation in the abstract class (with the actual-Wilson `D_N >= 0` qualifier below), constants, `Φ_*` definition, root bracket, MAC(2), dyadic repair, and the two tied shortest gap leaves (`E_WILSON` / `M0_DATUM`); see `statement_fidelity.py` log.
- **Scope:** finite rational algebra, exact rational interval certificates, and finite quantifier witnesses only. Transcendental `exp`/`log` inequalities and the root bracket are certified by exact rational Taylor/atanh series in Python, not formalized in Lean. No actual 4D SU(2) Wilson `E_WILSON`, `(B_*)`, `(H2)`, mass gap, continuum limit, or Clay claim is proved; all actual-Wilson targets remain open. The shortest-chain DAG leaf position is line-locked from prior reports, not reproved in Lean.
- **Constants:** `C_* = 1708/25`; `s_* = 2/137`; `q = 3416/3425`; `1 - q = 9/3425`; `C_*^{-1} = 25/1708`; `x_0 = 13/5000`; `Ψ(x_0) = 4510755686051960411795948830/315434892055266535668205698961`; `x_lo = 271157/10^8`, `x_hi = 271158/10^8`; `δ_10 = 25/1708 * (3416/3425)^1024 = 9.8926626483...e-4`; `δ_11 = 25/1708 * (3416/3425)^2048 = 6.6861213784...e-5`; `512/35072 = 2/137`; spectator threshold `2/2055`; gap log bracket `log(3425/3416) in [0.0026311957878651826, 0.0026311957878651826]`; clean exact-envelope gap `363/50000 = 0.00726`.
- **Files:** `lean/YM/EWilsonFiniteCore/Core.lean`, `lean/YM/EWilsonFiniteCore/CertData.lean`, `lean/AxiomAudit.lean`, `certs/e_wilson_certs.json`, `code/gen_cert.py`, `code/verify_certs.py`, `code/statement_fidelity.py`, `code/audit_sources.py`, `code/check_axioms.py`, `run_all.sh`, `logs/*`, `CLAIM.md`, `REPORT.md`.
- **One-line public summary:** A pure-`Init` Lean 4 kernel formalizes the finite rational core of the Wilson defect-E gate (constants, dyadic doubling induction, defect and spectator obstructions, `Ψ(13/5000)<2/137` envelope certificate, dyadic repair, handoff cutoff) with audited standard axioms, zero `sorry`, and an independent exact-rational verifier with corruption controls; the actual-Wilson `E_WILSON` target remains open.
- **Opening exploited:** the E-gate constants and finite algebraic steps were spread across informal/Python-only campaign reports with no compiled pure-`Init` Lean kernel for the E-defect rational core, no kernel-checked `Ψ(13/5000)` fraction/inequality certificate, and no machine-checked one-sided/subsequence quantifier witnesses. This work compiles and audits the finite core and pins every inherited source line.
- **Advance:** This work moves the finite rational E-defect core from informal/Python-only evidence to a compiled pure-`Init` Lean 4 kernel core (40 theorems), source/sorry/axiom audit (only `{propext, Classical.choice, Quot.sound}`), and an independent exact-rational certificate (`verify_certs` PASS=58 FAIL=0). The finite rational core is established; the actual 4D SU(2) Wilson defect-E target and every dynamical input remain open.

## 1. Target statement and quantifiers

The source-faithful finite-volume seed is one-sided:

```
E^+ : exists admissible l0 in 2 M_B N, exists K >= 1, forall N >= K:
      D_N(h; l0) <= 2/137,
D_N(h; S) = 16 log Z_N(S) - log Z_N(2S).
```

A stronger two-sided variant `E^{±}` is defined with `|D_N(h; l0)| <= 2/137`. In the abstract positive-partition class, `E^{±} => E^+` but `E^+` does not imply `E^{±}`: the positive canonical family `log Z_r(S) := -1/15` has `F_r = 0`, `G_r = -1/15`, `rho_{N,K} = 0`, `D_r = -1 <= 2/137` (so `E^+` holds at `K=1`), while `|D_r| = 1 > 2/137` (so `E^{±}` fails). That witness is abstract only: on actual reflection-positive/positive-transfer Wilson measures, `D_N(h; l0) >= 0` (the defect is a positive weighted sum of trace-purity terms `b_i >= 0`), so the one-sided and two-sided inequalities coincide there and `E^+ <=> E^{±}` on the actual Wilson class. The source warns explicitly that `E` is required for all `N >= K`, not a subsequence. The Lean core formalizes the rational constants and algebra behind this target, the exact quantifier witnesses, and the conditional gap-rate recurrence. It does not prove `E^+` for actual Wilson: both `E^+` and `(B_*)` and every analytic input remain open.

## 2. Pure-Init Lean 4 kernel core

Module `YM.EWilsonFiniteCore.Core` imports only `Init` and generated `CertData`. Build uses Lean `4.37.0-rc2` (`arm64-apple-darwin24.6.0`, commit `97c12b4b3a30da846df0acb6ea9bedffa21428ea`, Release); `CertData.olean` and `Core.olean` compile with exit 0.

### 2.1 Constants, dyadic doubling, gap-rate arithmetic

`cstar_pos`, `sstar_pos`, `qstar_pos`, `qstar_lt_one`, `cstar_mul_sstar`, `one_sub_qstar`, `cstar_inv_mul`, `cstar_inv_mul_q`, `mac2_eq`, `mac2_pos` certify the exact rational constants. Define `qpow 0 = qstar`, `qpow (j+1) = qpow j * qpow j`.

- `qpow_nonneg_le_one`, `qpow_le_one`, `qpow_step_le`, `qpow_le_qstar`: `0 <= qpow j <= 1` and for `j >= 1`, `qpow j <= qstar`.
- `sq_le_sq`: `0 <= a <= b` implies `a*a <= b*b`.
- `dyadic_doubling_aux`: hypotheses `0 <= δ_0`, `δ_0 <= s_*`, `forall j, 0 <= δ_j`, `forall j, δ_{j+1} <= C_* (δ_j * δ_j)` imply `forall j, C_* δ_j <= qpow j`. Base uses `δ_0 <= s_*` and `C_* s_* = q`; step uses `C_* (C_* (δ_j * δ_j)) = (C_* δ_j)^2` and squaring monotonicity.
- `dyadic_doubling`: the same hypotheses imply `δ_j <= (25/1708) qpow j` for all `j`.
- `dyadic_doubling_consequence`: for `j >= 1`, `δ_j <= s_*` and `δ_j <= (25/1708) qpow j`. Note that nonnegativity of the defects `δ_j` is an explicit hypothesis; it is supplied in the positive-transfer setting by the trace/PSD identity (`b_i >= 0`) and is not automatic from the one-sided abstract inequality alone.
- `gap_truncated_log_bound`: `2631/10^6 < 9/3425 + (9/3425)^2/2 + (9/3425)^3/3`; together with the exact rational atanh-series bracket `log(3425/3416) in [0.0026311957878651826, 0.0026311957878651826]` (Python certificate), this pins `-log q > 0.002631`.
- `clean_gap_bound_arith`: `363/50000 < 7237/10^6 + (7237/10^6)^2/2`, the rational core of the exact-envelope gap constant `-log q_exp > 363/50000`.

### 2.2 Defect algebra, spectator obstruction, subsequence quantifier

Define `Tdef G S = 16 G S - G (2 S)` and `bulk F S = F * S * S * S * S`.

- `Tdef_const`: `Tdef (const c) S = 15 c`.
- `Tdef_sub`: `Tdef (A - B) S = Tdef A S - Tdef B S`, so finite-box defects satisfy `D_N - D_K = T(rho_{N,K})`.
- `bulk_cancel`: `16 * bulk F S = bulk F (2 S)`, i.e. `(2S)^4 = 16 S^4`; `Tdef_bulk`: adding a bulk term does not change `Tdef`.
- `spectator_threshold_iff`: `15 c <= 2/137 ↔ c <= 2/2055`.
- `spectator_fail`: `15 * (1/100) = 3/20 > 2/137`; the same holds for `c=1/1000`.
- `spectator_negative_one_sided`: `15 * (-1/15) = -1 <= 2/137`, while the two-sided condition `-(-1) <= 2/137 ∧ -1 <= 2/137` fails. This is an exact rational witness separating `E^+` from `E^{±}` in the abstract positive-partition class; it is not a reflection-positive Wilson measure, where `D_N >= 0` holds and `E^+` and `E^{±}` coincide.
- `altD N = if N % 2 = 0 then 0 else 3/20`; `alt_subsequence_E` proves `forall K, exists N >= K, altD N <= s_*`, while `alt_not_eventual` proves there is no `K` with `forall N >= K, altD N <= s_*`. Thus subsequence-E is strictly weaker than eventual-E.

### 2.3 Rational envelope `Ψ`, root bracket and dyadic repair

Define `psiTerm m x = (m x / (1 - m x))^2` and `psi x = 2 (8 psiTerm 1 x + 4 psiTerm 3 x + 2 psiTerm 9 x + psiTerm 27 x)`.

- `psi_x0_value`: `psi x0 = bigFrac = 4510755686051960411795948830 / 315434892055266535668205698961`; `psi_x0_lt`: `psi x0 < 2/137`; `x0_below_inv27`: `27 * x0 < 1`.
- `psi_mono_term` and `psi_mono_on_box`: for `0 <= x <= x0`, `psi x <= psi x0`. The proof uses explicit rational cross-multiplication lemmas (`rat_div_le_div_cross`, `rat_div_nonneg`), not analytic derivatives.
- Analytic envelope (certified in Python by exact rational series; not in Lean): `Phi_*(x) = 2 sum_{i=0}^3 2^{3-i} log(1 + (exp(3^i x) - 1)^2) <= Psi(x)` for `0 <= x < 1/27`, using `exp(u)-1 <= u/(1-u)` and `log(1+v) <= v`. Therefore `Phi_*(x) <= Psi(x) <= Psi(x0) < 2/137` for every `0 <= x <= x0`, so `x_* > x0` and `(B_*(x0))` implies `E`. Exact fixed-point computation also certifies `Phi_*^upper(271157/10^8) < 2/137 < Phi_*^lower(271158/10^8)`, giving the sharper root bracket `271157/10^8 < x_* < 271158/10^8`.
- `delta10_gt`, `delta11_lt`: kernel-checked exact rational powers `1/8192 < (25/1708)(3416/3425)^1024` and `(25/1708)(3416/3425)^2048 < 1/8192`. This repairs the earlier false interval claim at dyadic level 10 and pins the corrected level 11.

### 2.4 Weighted handoff exact cutoff

`weighted_handoff_cutoff`: for rational sequences `D`, `Dinf`, `W`, `δ`, decreasing `x` on tails, if `W >= 0`, `x N <= x K` for `N >= K`, `W x K <= δ - Dinf`, and `|D N - Dinf| <= W x N` for all `N`, then `D N <= δ` for all `N >= K`. This is the finite algebra at the core of the exact-cutoff handoff; existence of limits and trajectory uniformity are separate inputs.

## 3. Exact rational calculator and corruption controls

`code/gen_cert.py` generates `certs/e_wilson_certs.json` and `CertData.lean` using outward-rounded fixed-point integer interval arithmetic at 48 decimal digits (no floating point in any decision). `code/verify_certs.py` independently re-derives every quantity with `fractions.Fraction` and fixed-point intervals:

- 58 PASS / 0 FAIL: constants, recurrence sample, exact `C_exp` recomputation, `Ψ(x0)` fraction, `psiTerms`, monotonicity sample, `Phi_*` enclosure at `x0`, root bracket, `delta10/delta11`, defect algebra grid, spectator and alternating witnesses, borderline family and cutoff sample, Lean `CertData` consistency.
- 8 corruption controls all rejected: psi numerator off by one; psi evaluated at `x_hi` where `Psi(x_hi) > 2/137`; `qstar=1`; fake `C_lo=68`; inflated `phi_xlo_upper`; `delta11` replaced by `delta10`; `sstar=3/137`; `mac2=1/16`. Unmutated record accepted.
- Exact outputs: `Psi(x0) = 0.01430011644134043 < 0.014598540145985401 = 2/137`; `Phi_*(x0) in [0.013389842534680054, 0.013389842534680054]`; root bracket as above; `C_exp in [68.00418068843942, 68.00418068843942]`; `log(3425/3416) in [0.0026311957878651826, 0.0026311957878651826]`.

## 4. Axiom, sorry and source audit

- `code/audit_sources.py`: PASS=7 FAIL=0. Comment-stripped sources contain no `sorry`, `admit`, `axiom`, `native_decide`, `implemented_by`, `extern`, or `unsafe`; `CertData` imports only `Init`; `Core` imports only `Init` and `YM.EWilsonFiniteCore.CertData`; all 40 theorem declarations present and unique; generates `lean/AxiomAudit.lean`.
- `lean/AxiomAudit.lean` compiled with exit 0; `logs/axioms.log` has 40 `#print axioms` entries. Axiom checker PASS=4 FAIL=0: every theorem depends only on standard axioms (`propext`, `Classical.choice`, `Quot.sound`) or no axioms; no `sorryAx`, no custom axiom; theorem count 40; no error lines.
- Source line-lock fidelity (`code/statement_fidelity.py`) PASS=65 FAIL=0: verifies read-only local source lines for the defect definition, `E^+` quantifiers and "not a subsequence" warning, `q = 3416/3425`, `log(3425/3416)`, `Phi_*` definition and exact rational certificate, root bracket, MAC(2), `delta_10`/`delta_11` repair, `E^+`/`E^{±}` strict separation, spectator separation, and the shortest-chain gap tie. It also checks summary-card and open-scope statements. Dependency pins: `Lean 4.37.0-rc2` binary path fixed in `run_all.sh`; `Core` imports `Init` and `YM.EWilsonFiniteCore.CertData` only; `CertData` imports `Init` only; no external package, no Mathlib, no network; all source locks are read-only against the local audit reports.

### 4.1 Build command and exact transcript

```
# with lean = the pinned Lean 4.37.0-rc2 binary
( cd lean && "$L" -o ../build/YM/EWilsonFiniteCore/CertData.olean YM/EWilsonFiniteCore/CertData.lean )   # exit 0
( cd lean && LEAN_PATH=../build "$L" -o ../build/YM/EWilsonFiniteCore/Core.olean YM/EWilsonFiniteCore/Core.lean )  # exit 0, warnings only
( cd lean && LEAN_PATH=../build "$L" AxiomAudit.lean ) > ../logs/axioms.log             # exit 0
```

`lean --version` prints `Lean (version 4.37.0-rc2, arm64-apple-darwin24.6.0, commit 97c12b4b3a30da846df0acb6ea9bedffa21428ea, Release)`. `logs/axioms.log` starts with `'YM.EWilsonFiniteCore.cstar_pos' depends on axioms: [propext, Classical.choice, Quot.sound]`; every one of the 40 entries has the same standard axiom set or no axioms, with no `sorryAx` and no custom axiom. Full verification log `logs/run_all.out` ends `ALL_OK`; exit code 0.

## 5. Reproduction

From the package directory:

```bash
bash run_all.sh
```

Expected tail: `ALL_OK`, `SUMMARY PASS=58 FAIL=0` (verifier), `SUMMARY PASS=65 FAIL=0` (statement fidelity), `SUMMARY PASS=4 FAIL=0` (axiom audit); source audit log ends `SUMMARY PASS=7 FAIL=0`. Build logs are in `logs/lean_certdata.log`, `logs/lean_core.log`, `logs/axioms.log`, `logs/axioms_audit.log`; `logs/run_all.out` captures the full verification run and exit code 0.

## 6. What is and is not proved

**Established here:** finite rational constants and recurrences of the E gate; kernel-checked dyadic doubling induction; exact defect operator algebra and spectator threshold; one-sided vs two-sided (abstract class, with actual-Wilson `D_N >= 0` qualifier) and subsequence quantifier witnesses; exact kernel-checked `Ψ(13/5000)` fraction and `< 2/137`; rational monotonicity of `Ψ` on `[0, x0]`; exact dyadic power comparisons for `delta_10/delta_11`; finite handoff cutoff algebra; exact rational interval certificates for the transcendental `Φ_*` envelope and root bracket; source-fidelity line locks.

**Not proved here:** actual 4D SU(2) Wilson `E_WILSON`/`E^+`, `(B_*)`, any actual Wilson partition-function defect estimate, `(H2)_diag`, mass gap, continuum limit, or Clay problem; transcendental `exp/log` lemmas inside Lean; the full shortest proof DAG in Lean. Every actual-Wilson target remains open; no finite, toy, conditional, or adjacent result is promoted to an actual 4D SU(2) Wilson theorem.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
