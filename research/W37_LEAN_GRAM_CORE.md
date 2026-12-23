# Rational Gram-Margin, Dyadic-Tower, and Margin-Scale Optimizer Core (Lean 4, axiom-audited)

**Slot:** report (Lean Core 1) · **Wave:** report · **Date:** 2026-12-23

**Labels:** `PROVED` = kernel-checked in Lean 4 (with axiom audit) or exact rational arithmetic re-derived in `checks.py`; `PROVED-CONDITIONAL` = conditional on named inputs; `OPEN` = not proved. **Nothing in this report or its Lean files is a proof about the actual 4D SU(2) Wilson measure.** See §5 for exact scope.

---

## 0. Verdict at a glance

1. **`PROVED` (Lean 4 kernel, 38 theorems, no `sorry`/`axiom`/`native_decide`, standard axioms only):**
   - A rational **dyadic tower-product bound** `∏_{j<J}(1 + r/2^j) ≤ 1/(1 − 2r)` (`2r < 1`), plus a **general bound valid for every `r ≥ 0`** after a shift `m` with `2r < 2^m`: `∏_{j<J}(1 + r/2^j) ≤ (1+r)^m · 2^m/(2^m − 2r)`.
   - The **scalar Gram step** and **dyadic Gram tower closure**: per-step margins `α ≤ C_A^0 − m`, `β ≤ 1 + K₁/n_j`, `δ² ≤ m K₂/n_j` at `n_j = n₀ 2^j` give `gramPSD` at `C_B,j = 1 + (K₁+K₂)/n_j` for every step, and (when `2(K₁+K₂) < n₀`) the certified rational product bound `∏_{j<J} C_{B,j} ≤ n₀/(n₀ − 2(K₁+K₂))`.
   - Exact **margin-scale optimizer algebra** of report Theorem 2: `K(m) = K₀ + 2K₁ + 4(u₀+m)K₁/m`, stationarity quadratic/positive-root uniqueness, monotonicity, boundary/interior threshold `K₁* = n₀(1−a)²/(16(1+a))` equivalence, boundary dominance for `K₁ ≤ K₁*`, and the erratum-corrected boundary value `K₀ + 2K₁ + 8K₁/(2−u₀)` at `C_A^0 = 2`.
2. **Axiom audit:** the Lean source compiles (`exit_core=0`) under Lean 4.37.0-rc2; `AxiomAudit.lean` compiles (`exit_audit=0`); all 38 audited theorems depend only on `[propext, Classical.choice, Quot.sound]`, no `sorryAx`.
3. **Reproducible checks:** `python3 checks.py` → `checks.log`, **102 PASS / 0 FAIL**, pure Python stdlib (`fractions.Fraction`), including banned-token scan (0 hits for `sorry`, `admit`, `native_decide`, `implemented_by`, `extern`, `axiom` declarations), exact calibration of all displayed rational identities, and axiom-log verification.
4. **Scope:** pure rational consumer/optimizer algebra; no actual-Wilson estimate, no mass gap, no existence proof. All measure-side inputs (uniform fibre/Schur margins, per-step Gram estimates for the actual tower and intermediate non-Wilson laws) remain `OPEN`.

---

## 1. Baseline reused and what is new

**Reused public campaign baseline (imported, not modified):** `lean/YM/report/SDPIGram.lean` (`YM.report.BlockAlgebra`) and `lean/YM/report/SDPIGramUpgrades.lean`; namespace `YM.report.Block2` supplies `Block2`, `gramPSD`, `gramCB`, `gramPSD_iff_margins`, `gramCB_le_of_margin`, `conditional_H2_constants`, etc. Our core imports `YM.report.SDPIGramUpgrades` and adds namespace `YM.W37_377`. No other Lean file is imported; no Mathlib.

**New in `lean/YM/W37_377/Core.lean` (not in the public baseline):**
- finite-product and geometric-sum machinery (`pow2`, `prod`, `sum`, leakage-free induction proofs) and the **rational dyadic product bounds** `dyadic_prod_bound`, `dyadic_tower_prod_le`, `tower_product_bound`, `dyadic_prod_bound_all`, `dyadic_tower_prod_le_all`, `example_tower_bound_K1_n0_2`;
- the **Gram step + tower consumer theorem** `gram_step_margins`, `gram_tower_margin_closure`;
- the **margin-scale optimizer formalization** `optK`, `optDerivNum`, `K1star`, `opt_stationary_iff`, `optK_at_u2`, `optK_strictAnti`, `opt_threshold_iff`, `opt_stationary_unique`, `opt_boundary_dominates`, plus rational calibration theorems.

No external Lean files were copied or imported. Verification-protocol context only (not used as mathematical input): Shoal, `shoal/yang-mills-mass-gap`, <https://shoal.club/shoal/yang-mills-mass-gap>, issues #8 (V-2) and #11 (V-5); OpenAI October package `yang-mills-group/YM` at commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0); L. Alpöge and E. Sussman, `Yang--Mills-LLM-experiment` (cite only; no licence, no files copied). Internal campaign sources: `[internal archive]` (tower summability + margin-scale optimization), `[internal archive]` (referee correction of the boundary `K` formula), `[internal archive]`, `[internal archive]`.

---

## 2. Formal results (`PROVED` in Lean 4 core)

### 2.1 Dyadic tower-product bound (report Theorem 1, `p = 1` and general shift)

Let `pow2 j = 2^j` in `Rat`, `prod f J = ∏_{j=0}^{J-1} f j`.

| Theorem | Statement (informal; exact types in source) |
|---|---|
| `dyadic_prod_bound` | `0 ≤ r → 2r < 1 → ∀ J : Nat, prod (fun j => 1 + r / pow2 j) J ≤ 1 / (1 − 2r)` |
| `dyadic_tower_prod_le` | `0 < n₀ → 0 ≤ K → 2K < n₀ → ∀ J, ∏_{j<J}(1 + K/(n₀ 2^j)) ≤ n₀/(n₀ − 2K)` |
| `tower_product_bound` | for any `CB : Nat → Rat` with `0 ≤ CB j` and `CB j ≤ 1 + K/(n₀ 2^j)`, `prod CB J ≤ n₀/(n₀ − 2K)` |
| `dyadic_prod_bound_all` | `0 ≤ r → 2r < 2^m → m ≤ J → ∏_{j<J}(1 + r/2^j) ≤ (1+r)^m · 2^m/(2^m − 2r)` |
| `dyadic_tower_prod_le_all` | `0 < n₀ → 0 ≤ K → 2K < n₀ 2^m → m ≤ J → ∏_{j<J}(1 + K/(n₀ 2^j)) ≤ (1 + K/n₀)^m · (n₀ 2^m)/(n₀ 2^m − 2K)` |
| `example_tower_bound_K1_n0_2` | `1 ≤ J → ∏_{j<J}(1 + 1/(2·2^j)) ≤ 3` (covers report's `K=1, n₀=2` example with `m=1`, where `1/(1−2r)` would have zero denominator) |

Exact check highlights (`checks.log`): `r=1/8, J=4` gives `328185/262144 < 4/3`; `K=1, n₀=2` 60-term product decimal `2.384231029 ≤ 3`; `dyadic_prod_bound_all` passes for `r ∈ {0,1/8,1/2,1,2,5}` and `J` from `m` to `m+40`.

Proof idea (`PROVED`): `∑_{j<J} r/2^j = 2r(1 − 2^{-J}) ≤ 2r`; `∏(1−a_j) ≥ 1 − ∑a_j` gives `∏(1−r/2^j) ≥ 1−2r`; `(1+x)(1−x) = 1−x² ≤ 1` gives `∏(1+r/2^j)·∏(1−r/2^j) ≤ 1`; combine. The general bound splits at `m` via `prod_add` and `pow2 (m+i) = pow2 m · pow2 i`, bounds the head by `(1+r)^m` (`prod_le_pow`), and applies the sharp bound to the tail with `r' = r/2^m`.

### 2.2 Scalar Gram-margin step and tower closure

| Theorem | Statement |
|---|---|
| `gram_step_margins` | for `Block2 B` with `0 < D`, `0 < S`, `0 ≤ Bc`, `m>0`, `n>0`, `K₁,K₂≥0`: `α ≤ CA0 − m`, `β ≤ 1 + K₁/n`, `δ² ≤ mK₂/n` ⇒ `B.gramCB Bc CA0 ≤ 1 + (K₁+K₂)/n` **and** `B.gramPSD Bc CA0 (1 + (K₁+K₂)/n)` |
| `gram_tower_margin_closure` | for blocks `B : Nat → Block2` with `0 < (B j).D`, `0 < (B j).S`, `0 ≤ Bc`, margins at `n_j = n₀ 2^j`: (i) `∀ j, (B j).gramPSD Bc CA0 (1 + (K₁+K₂)/(n₀ 2^j))`; (ii) `2(K₁+K₂) < n₀ → ∀ J, ∏_{j<J}(1 + (K₁+K₂)/(n₀ 2^j)) ≤ n₀/(n₀ − 2(K₁+K₂))` |

`gram_step_margins` packages the imported public theorems `Block2.gramCB_le_of_margin` and `Block2.conditional_H2_constants`; `gram_tower_margin_closure` is the new dyadic consumer theorem. Scope: the `C_B` product bound in part (ii) is stated under the sufficient condition `2(K₁+K₂) < n₀`; for arbitrary `K₁+K₂`, `dyadic_tower_prod_le_all` supplies a shifted rational bound separately (glueing the shifted bound into `gram_tower_margin_closure` is a straightforward `OPEN` Lean-polish item, not a mathematical gap; see §5).

### 2.3 Margin-scale optimizer algebra (report Theorem 2 core)

Definitions:
- `optK K0 K1 u0 m = K0 + 2K1 + 4(u0+m)K1/m` (Gram constant at margin `m`, baseline `u₀ = 1+a`);
- `optDerivNum n0 K1 u0 m = 8 u0 K1 (u0+m) − n0 m²` (numerator of `d/dm[−log(u₀+m) − 2K(m)/n₀]`, positive denominator);
- `K1star n0 a = n0(1−a)²/(16(1+a))`.

| Theorem | Statement / exact content |
|---|---|
| `opt_stationary_iff` | for `n₀ ≠ 0`, `m ≠ 0`: `optDerivNum n0 K1 u0 m = 0 ↔ m² = (8u₀K₁/n₀)(u₀+m)` (with hypotheses as in source; note `hm` is not needed in the final proof and is retained for interface compatibility) |
| `optK_at_u2` | `2 − u₀ ≠ 0 → optK K0 K1 u0 (2−u₀) = K0 + 2K1 + 8K1/(2−u₀)` (at `u₀=1+a`: `K0+2K1+8K1/(1−a)`, the erratum-corrected boundary formula flagged in report) |
| `optK_strictAnti` | `0<u₀`, `0<K1`, `0<m1<m2` ⇒ `optK K0 K1 u0 m2 < optK K0 K1 u0 m1` |
| `opt_threshold_iff` | `0<n₀`, `1+a>0`: `optDerivNum n0 K1 (1+a) (1−a) ≤ 0 ↔ K1 ≤ K1star n0 a` |
| `opt_stationary_unique` | `n₀,u₀,K₁,m₁,m₂ > 0` and both `m_i` stationary ⇒ `m₁ = m₂` |
| `opt_boundary_dominates` | `0<n₀`, `0≤a<1`, `0≤K₁`, `K₁ ≤ K1star n0 a`, `1−a ≤ m` ⇒ `optDerivNum n0 K1 (1+a) m ≤ 0` (boundary `C_A^0=2` dominates on `m ≥ 1−a`) |
| calibrations | `example_K1star : K1star 2 0 = 1/8`; `example_optK_10 : optK 0 1 1 1 = 10`; `example_optK_u2_10 : optK 0 1 1 (2−1) = 10`; `example_threshold_strict`; rational derivative bracket `optDerivNum 2 1 1 (24/5) > 0 > optDerivNum 2 1 1 5` (so the positive root lies in `(24/5, 5)`, matching `2+2√2 ≈ 4.828427`); `example_stationary_rational : optDerivNum 1 (9/32) 1 3 = 0`. |

`checks.log` independently re-derives the threshold equivalence on a rational grid (`n₀ ∈ {1,2,5,16}`, `a ∈ {0,1/4,1/2,3/4}`, five `K₁` values around `K1star`), boundary-dominance grid, strict decrease, and exact calibrations: all pass.

---

## 3. Compilation and axiom audit (reproducible)

Toolchain: Lean `4.37.0-rc2` at `~/.elan/toolchains/leanprover--lean4---v4.37.0-rc2/bin/lean` (no default elan toolchain configured; direct binary used). Mathlib not used; our core imports only `YM.report.SDPIGramUpgrades`, which transitively imports Init and the public rational core `YM.report.SDPIGram`.

Local sandbox build (no writes outside slot; copies of public baseline files under `[internal archive]` used only to emit import oleans):

```sh
TOOL=$HOME/.elan/toolchains/leanprover--lean4---v4.37.0-rc2/bin
# baseline oleans (copies of the public repository/lean/YM/report and report files)
cd [internal archive]
LEAN_PATH=. "$TOOL/lean" -o YM/report/SDPIGram.olean YM/report/SDPIGram.lean      # exit 0
LEAN_PATH=. "$TOOL/lean" -o YM/report/SDPIGramUpgrades.olean YM/report/SDPIGramUpgrades.lean  # exit 0
# new core + audit
cd [internal archive]
LEAN_PATH=../build "$TOOL/lean" -o ../build/YM/W37_377/Core.olean YM/W37_377/Core.lean
LEAN_PATH=../build "$TOOL/lean" YM/W37_377/AxiomAudit.lean > ../axiom_audit.log
cd .. && python3 checks.py
```

Results:
- `compile_core.log`: `exit_core=0`, `exit_audit=0`; only linter warnings (unused `simp` args / unused hypothesis names), **no errors**, no `sorry`.
- `axiom_audit.log` (38 lines): every theorem `YM.W37_377.*` prints `depends on axioms: [propext, Classical.choice, Quot.sound]`. No `sorryAx`, no extra axioms.
- `checks.py` → `checks.log`: **102 PASS / 0 FAIL** (exit 0), covering:
  - exact dyadic/general product bounds (J up to 40; exact fractions; `K=1,n₀=2` product `2.384231029 ≤ 3`);
  - exact baseline/Gram block calibrations (`(5,1,3), Bc=2`: `S=14/3, α=5/14, β₀=2/5, κ=1/15, β=3/7, δ²=1/98`; sharp identity `δ²=α_Dβ₀κ/(1−κ)²`; `sxBlock` and `ceBlock` identities; concrete margin example with `gramCB=1+(K₁+K₂)/n`);
  - optimizer algebra grids and rational stationary/bracket examples;
  - source hygiene: banned tokens `sorry`, `admit`, `native_decide`, `implemented_by`, `extern`, `axiom` declaration all 0 hits; all required theorem names present; audit log has 38 parsed lines, all subset of allowed axioms, matching the 38 `#print axioms` lines in `AxiomAudit.lean`; compile log no `error:` and exit 0.

Reproduce locally from the slot directory: `TOOL=.../bin; cd build && ...; cd ../lean && ...` (commands above), then `python3 checks.py`.

---

## 4. What changed relative to report and prior Lean baseline

- **Prior Lean baseline (`YM/report/SDPIGram.lean`, `YM/report/SDPIGramUpgrades.lean`):** rational 2×2 block algebra, Gram/margin equivalence, conditional `C_B` closure (`conditional_H2_constants`, `gramCB_le_of_margin`), RP Gaussian/calibration identities, scalar `X_avg` arithmetic. It did **not** contain any `Nat`-indexed product/tower theorem, dyadic product bound, or margin-scale optimizer algebra.
- **report adds:** a generic finite product/geometric-sum library over `Rat`, both sharp and shifted general dyadic tower-product bounds, the per-step+product Gram tower closure consumer, and the full rational optimizer/threshold algebra with exact calibrations. It also records (as a theorem, not just prose) the report boundary-formula correction `K0+2K1+8K1/(2−u₀)`.
- **No the public repository edits, no other-slot edits, no external files fetched or copied.** All mathematical inputs are from our own public campaign baseline or report internal reports.

---

## 5. Exact scope, non-claims, and OPEN items

**Non-claims (explicit):**
- Not a proof of the Yang-Mills mass gap, existence, uniqueness, or any actual 4D SU(2) Wilson estimate.
- `gram_tower_margin_closure` is `PROVED-CONDITIONAL` as a consumer: its hypotheses (`α ≤ CA0 − m`, `β ≤ 1 + K₁/n_j`, `δ² ≤ mK₂/n_j` at every actual tower/intermediate law, plus `0<D`, `0<S`) are **not proved for actual Wilson**; they are precisely mass-gap routeI measure-side inputs and remain `OPEN`.
- `dyadic_prod_bound` / `dyadic_tower_prod_le` require `2K < n₀`; the unrestricted-`K` version is `dyadic_prod_bound_all` / `dyadic_tower_prod_le_all` with an explicit shift `m`; the toy `(1+r)^m` head factor is a rational-certificate loss, not sharp for small `r`.
- `opt_boundary_dominates` proves only the sign of the derivative numerator on `m ≥ 1−a`; it does not integrate the derivative or formalize `exp`/`log` monotonicity. The optimizer results are exact rational algebra (stationarity, threshold, uniqueness, dominance sign), matching report Theorem 2's algebraic core.
- `example_deriv_bracket_lo/hi` certify the root `m*` lies in `(24/5, 5)`; irrational `m* = 2+2√2` itself is not represented in `Rat`.

**OPEN items:**
1. Glue `dyadic_tower_prod_le_all` into `gram_tower_margin_closure` so that the product bound in part (ii) holds without the auxiliary condition `2(K₁+K₂) < n₀` (pure Lean plumbing; mathematically already covered by the general shifted bound).
2. Formalize any actual-Wilson per-step margin estimates (uniform fibre/Schur margin, `β₀/κ` or `β/δ²` estimates along the dyadic tower and all intermediate non-Wilson laws) - all remain `OPEN` in the campaign.
3. Formalize the monotone-objective comparison (`m = 1−a` maximizes `−log u − 2K(m)/n₀` when `K₁ ≤ K₁*`) as a rational order statement about explicit finite-step differences, if a public consumer needs it beyond the derivative-sign theorem; currently only derivative sign and monotonicity of `K` are formalized.
4. Formalize the report/141 4×4 strict-gap rational interval certificate in Lean (not attempted here; only the scalar core is covered).

---

## 6. Public submission

Submitted to the private integrator inbox via `the release process/submit_public.py --wave report --slot report`:
- `research/W37_LEAN_GRAM_CORE.md` (this report);
- `lean/YM/W37_377/Core.lean` (new Lean core);
- `lean/YM/W37_377/AxiomAudit.lean` (axiom audit);
- `lean/YM/W37_377/checks.py`, `lean/YM/W37_377/checks.log`, `lean/YM/W37_377/axiom_audit.log`, `lean/YM/W37_377/compile_core.log` (reproducible checks/logs).

Integrator owns review, apply, commit, and push; this slot never edits `the public repository` directly. Submission ID is printed by the script and logged in the private inbox (`integration/inbox/W37__W37-377__...`). Integrator session: `ses_d61cdc912ffefxY4f4L6SYnedJ`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
