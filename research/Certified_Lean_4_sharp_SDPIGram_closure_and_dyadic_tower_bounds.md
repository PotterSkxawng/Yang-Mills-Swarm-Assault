# Certified Lean 4 rational core for the report sharp SDPI Gram closure and dyadic tower bounds

**Status:** machine-checked Lean 4.37.0-rc2 kernel build; rational/algebraic theorem package.
**Scope label:** `PROVED` (finite rational algebra, Lean-kernel-checked at stated hypotheses); **actual 4D SU(2) Wilson and all analytic Cor. 102 inputs remain `OPEN`.**

## 1. What is certified

This package adds a self-contained Lean 4 module `YM.earlier report.Core` extending the public Init-only rational block core `YM.report.SDPIGram`. It uses no Mathlib, no `sorry`, no custom `axiom`, no `native_decide`, and no `implemented_by`/`extern`/`unsafe`.

- **46 theorems, 7 definitions**, compiled with **0 warnings**.
- All 46 audited by `#print axioms`; every one reports exactly Lean's standard axioms `[propext, Classical.choice, Quot.sound]` (0 occurrences of `sorryAx` or compiler-trust axioms).
- Reproducible pure-stdlib build/audit script and logs are included.

The formalized content is the scalar `Block2` rational core of the report C12 sharp Gram-closure chain:

1. **Exact scalar Gram frontier.** For `B = [[A,C],[C,D]]` with `D>0`, `S=A-C²/D>0`, `Bc≥0`, `CA>0`, `CB>0`, `CA - alpha > 0`:
   `B.gramPSD Bc CA CB ↔ beta + deltaSq / (CA - alpha) ≤ CB`.
   (`gramPSD_iff_frontier`)

2. **Sharp general leakage-denominator closure** (`L > K1 ≥ 0`, `m>0`, `n>0`):
   if `alpha ≤ CA0 - m`, `beta0 ≤ 1 + K0/n`, `kappa ≤ K1/L`, `K0 ≥ 0`, then
   `B.gramPSD Bc CA0 (sharpCB K0 K1 n L (CA0/m))`, where
   `sharpCB K0 K1 n L r = (1 + K0/n) * (1 + r*K1/(L - K1))`.
   (`sharp_gram_closure_general`)
   The two report branches are:
   - `sharp_gram_closure_inv`: `L = n`, `K1 < n`, `CB = (1+K0/n)(1+(CA0/m)K1/(n-K1))`;
   - `sharp_gram_closure_sq`: `L = n²`, `K1 < n²`, `CB = (1+K0/n)(1+(CA0/m)K1/(n²-K1))`.
   No `β≤2`, `n≥4`, or `K0+2K1≤n` hypothesis is used.

3. **Sharpness / converse in the scalar three-bound box.**
   `sharp_frontier_attained`: for every rational admissible `(CA0,m,K0,K1,n,L)` with `m>0`, `K0≥0`, `K1≥0`, `n>0`, `K1<L`, `0<CA0-m`, there exist a rational positive `Block2` block `B` and `Bc≥0` with
   `B.alpha = CA0-m`, `B.beta0 Bc = 1+K0/n`, `B.kappa = K1/L`,
   and for every `CB>0`,
   `B.gramPSD Bc CA0 CB ↔ sharpCB K0 K1 n L (CA0/m) ≤ CB`.
   Equivalently `sharp_optimality_counterexample`: every `CB < sharpCB(...)` is falsified by an explicit rational scalar block satisfying the three scalar bounds with equality. The construction is rational (`exists_block_with_invariants`: `A=1,C=0,D=1/a` when `κ=0`; `D=1/(a(1-κ))`, `A=C=κD`, `Bc=bA` when `κ>0`).

4. **First-order constant identity.** `sharpCB_n_sub_one`:
   `n * (sharpCB K0 K1 n L r - 1) = K0 + r*K1*(n+K0)/(L-K1)`.
   Thus the `n^{-1}` branch has first-order coefficient tending to `K0 + r*K1`, while the `n^{-2}` branch tends to `K0` (leakage costs only finite-`n` correction). Also `sharpCB1_le_old_lean`: under `0<n`, `K1<n`, `K0+2K1≤n`, `K1≥0`, `r≥0`, the new sharp constant is `≤ 1 + (K0+2K1+4rK1)/n`, the public report/lean closure constant.

5. **Exact rational dyadic tower bounds (no `Real`/`exp`).**
   Using the elementary majorant `∏(1+x_j) ≤ 1/(1-Σx_j)` for `x_j∈[0,1)`, `Σx_j<1`, together with exact finite geometric sums:
   - `tower_product_sharp_sq_named`: if `0≤K0,K1,r`, `n0>0`, `2K1≤n0²`, `2K0<n0`, `8rK1<3n0²`, `CB j ≥ 0`, and `CB j ≤ sharpCB2 K0 K1 (n0 2^j) r` for all `j`, then for every `J`,
     `∏_{j<J} CB j ≤ 1 / ((1 − 2K0/n0)(1 − 8rK1/(3n0²)))`.
   - `tower_product_sharp_inv_named`: if `0≤K0,K1,r`, `n0>0`, `2K1≤n0`, `2K0<n0`, `4rK1<n0`, `CB j ≥ 0`, and `CB j ≤ sharpCB1 K0 K1 (n0 2^j) r`, then
     `∏_{j<J} CB j ≤ 1 / ((1 − 2K0/n0)(1 − 4rK1/n0))`.

6. **Exact rational calibrations.**
   - `extremizer_invariants` for `(A,C,D,Bc)=(9/100,1/10,10/9,99/1000)`: `S=81/1000`, `alpha=1`, `beta0=11/10`, `kappa=1/10`, `beta=11/9`, `deltaSq=11/90`.
   - `sharpCB1_extremizer`: `sharpCB1 1 1 10 (3/2) = 77/60`; `extremizer_gram_at_sharp` proves `gramPSD ... 3 (77/60)`.
   - `extremizer_below_sharp_fails` proves `¬ gramPSD ... 3 (191/150)`.
   - `example_tower_bound_sq` gives the concrete uniform bound `prod CB J ≤ 3` for `K0=0,K1=1,n0=2,r=1`; `example_tower_bound_inv` gives `prod CB J ≤ 2` for `K0=0,K1=1/4,n0=2,r=1`.

## 2. Exact module surface

Imports: only `YM.report.SDPIGram` (the canonical public rational SDPI/Gram core, itself `import Init`).
Module namespace: `YM.earlier report`. Audit file: `YM.earlier report.AxiomAudit` (`#print axioms` for all 46 theorems).
Build artifacts: `Core.lean`, `AxiomAudit.lean`, `build.py`, `checks.log`, `logs/`.

## 3. What is not claimed

- The analytic general-Hilbert-block operator lemma `δ² ≤ α β κ` (equivalently the scalar identity used here) and the inequality `β ≤ β0/(1-κ)` for arbitrary Hilbert blocks are not formalized in Lean; the Lean statements are explicitly for the scalar rational `Block2` model, where `beta = beta0/(1-kappa)` and `deltaSq = alpha*beta*kappa` are exact identities.
- Infinite products, `exp/log`, the exact-product optimizer with infinite sums, Cor. 102 propagation, and repaired gap constants are not formalized here; the Lean tower results are exact finite rational majorant bounds.
- No measure-side Wilson input `(M1)-(M4)`, `(H1)`, no 4D SU(2) Wilson theorem, no continuum limit, and no mass-gap claim is made. Those remain `OPEN`.
- This file formalizes the sharp scalar closure and its sharpness; it does not assert the status of product-Gaussian coherence claims.

## 4. Credits

Internal mathematical source: report C12 sharp SDPI Gram-closure campaign reports (188/189/190/192), building on the R9 Gram-margin work (earlier report) and the public Init-only core `lean/YM/report/SDPIGram.lean`. Toolchain: Lean 4.37.0-rc2 (core `Init`/`Rat` only). No external unlicensed material was copied; no external claim is used as a mathematical input.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
