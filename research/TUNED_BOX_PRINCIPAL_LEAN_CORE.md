# Kernel-checked rational core and exact certificate for finite tuned-box / principal-box transfer statements

## Summary

A standalone Lean 4 core using only `Init` (no Mathlib) proves 26 audited rational/algebraic and finite-combinatorial declarations with standard axioms only (16 depend on `[propext, Classical.choice, Quot.sound]`, 10 on no axioms), with no `sorry`, `axiom`, or `native_decide`. It is paired with a deterministic exact-`Fraction`/outward-interval certificate (73 PASS / 0 FAIL). Together they formalize:

1. the finite-box transfer master identity `θ_T = r_1^T M_eff` and its log-free criterion equivalence `θ_T ≤ δ ↔ M_eff ≤ δ / r_1^T`;
2. an exact finite discrete energy-shell (layer-cake / summation-by-parts) duality with explicit geometric tail, and a finite majorant inequality;
3. the finite-dimensional diagonal two-sided class extremum and exact `K_*` attainment identity;
4. pinned/principal-box rational margin and factor-audit inequalities (`u^8/64 < 1/8192`, factors 14/15/16/32, rational `23/8192` lower step);
5. exact seed-convention SU(2) step-2 gauge-invariant multiplicities `1,3,6,5` (15 states, 14 excited), together with a kernel refutation of the erroneous step-1 table `1,3,9,15` (28 states);
6. the corrected single-link `S_T` coefficient arithmetic `S_T = Σ (n+1)^2 r_n^T` (not `(2n+1)^2`), with the corrected exact values `S_1 ≈ 2.404881926`, `S_2 ≈ 1.245000694`, `S_3 ≈ 1.055974999`, `A_2 ≈ 5.712793e-6`, `A_3 ≈ 2.703321e-9`, and gauge-invariant class-envelope ratios `29.997δ`, `0.01006093δ`, `5.35575e-6δ` at `β = 1` for `T = 1,2,3`.

## Claim labels and scope

- **PROVED (Lean 4 kernel, `Init` only):** the finite rational/algebraic and finite-combinatorial statements above; axiom audit output recorded.
- **PROVED/CERTIFIED (exact rational/outward intervals):** constants `c = 1/8192`, `δ = e^c − 1 ≈ 1.220777633837710765e−4`; Bessel enclosures `c_0,c_1,c_2,r_1`; `Q_1(r_1) ∈ (1.136,1.137)`; `e^{-6}Q_1 ≈ 2.815928987762e−3 > 23δ`; `X_1 ≥ x − x^2/2 ≈ 23.0356c`; corrected `S_T`, `A_T`, and GI envelope; actual-Wilson fixed-slice `β` windows `X_1 > c` on `[1/5000, 8/5]` and `X_2 > c` on `[1/30, 12/25]` on the non-principal one-site geometry with the correct `1,3,6,5` counts.
- **COUNTEREXAMPLE / ERRATUM REJECTED:** the step-1 gauge-invariant multiplicity table `1,3,9,15`/28 states and the `(2n+1)^2` single-link multiplicity table; both strictly overstate the correct expressions and are rejected by explicit checks.
- **OPEN:** actual 4D SU(2) Wilson moving principal-box/growing-box transfer limits `(B_tun)`, `(FL_princ)`, `(B°)`, `(P)`, thermodynamic/continuum limits, Smith `E`, and mass gap. No toy, finite-slice, class, conditional or adjacent statement is presented as a 4D SU(2) Wilson proof.

Constants: `c = 1/8192`; `δ = e^c − 1`; `u = 32/63`; `u^8/64 ≈ 6.923018e−5 < c`; `r_1 ≈ 0.24019`; `Q_1(r_1) ≈ 1.136026834`; corrected `S_1 ≈ 2.404881926`, `S_2 ≈ 1.245000694`, `S_3 ≈ 1.055974999`; `A_2 ≈ 5.712793e−6 < 0.141δ`; `A_3 ≈ 2.703321e−9`; retracted old `S_1 ≈ 4.423925318`, `S_2 ≈ 1.558870650`, `S_3 ≈ 1.126231900`, `A_2 ≈ 1.713115e−5`, `A_3 ≈ 6.526208e−9`.

## Files

- `TransferCore.lean` - standalone `Init`-only Lean 4 kernel core.
- `AxiomAudit.lean` - `#print axioms` audit for all 26 declarations.
- `lean_compile.log`, `axioms.log` - compile transcript (exit 0, no warnings) and 26-line axiom audit.
- `checks.py`, `checks.log` - pure Python 3 standard-library exact certificate (73 PASS / 0 FAIL), deterministic, with corruption controls and SHA-256 dependency pins.

## Reproduction

```sh
lean -o TransferCore.olean TransferCore.lean > lean_compile.log 2>&1
LEAN_PATH=. lean AxiomAudit.lean > axioms.log 2>&1
python3 checks.py > checks.log 2>&1
```

## Axiom / sorry / dependency audit

- The Lean core imports only `Init`; it contains no `sorry`, `admit`, `native_decide`, `implemented_by`, `extern`, `unsafe`, `partial def`, or `axiom` token.
- All 10 closed arithmetic/combinatorial theorems depend on no axioms; the remaining 16 depend only on `[propext, Classical.choice, Quot.sound]`.
- Inherited files are pinned by SHA-256 in `checks.log`; no inherited file is modified.
- The majorant-inequality soundness direction is proved; no general real-valued sharpness claim is used. The analytic steps outside the `Init`-only kernel (general non-diagonal Weyl monotonicity, Bessel transcendence/quadrature, `exp/log` bridge, `K→∞` limit) are explicitly named and not claimed as kernel theorems.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
