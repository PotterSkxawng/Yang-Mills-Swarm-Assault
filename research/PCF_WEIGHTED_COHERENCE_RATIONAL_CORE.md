# Machine-checked rational core for weighted coherence in block-averaged SU(2) Wilson theory

## Summary

This note packages a finite, kernel-checked rational certificate for the weighted-coherence functional `W = ||sum_x w_x||^2 / (n'^6 A) = R_coh L / n'^2`, `L = D/(n'^4 A) in [0,1]`, in the block-averaged SU(2) lattice setting. The formal core is written in core Lean 4 (`import Init` only, no Mathlib, no `sorry`, no `native_decide`), and an independent standard-library Python checker reproduces every rational table and geometric count with corruption controls.

## What is certified

1. **Abstract weighted reduction.** For finite rational vectors with pointwise contraction `||w_x|| <= ||R_x Jg||` (encoded by an orthogonal-decomposition inequality), `0 <= L <= 1`, `W = R_coh L / n'^2`, `W <= R_coh / n'^2`, and: `R_coh <= C n'^3` together with a seam input `L <= K_L/n'` implies `W <= C K_L`.

2. **Corrected canonical BASE leading weighted law and touch arithmetic.** For the gauge-invariant coarse-plaquette trial `g_P = Tr_fund(V_{partial[0,2]^2})` in the half-open BASE cube convention, the exact touch count is `N_touch = n'^2(n'+1)(n'+3) = n'^4+4n'^3+3n'^2` (computed from the 7 distinct positive-direction fine-link base sites; kernel-checked at `n'=2,4` as 60 and 560). The superseded vertex-touch count `n'^2(n'+2)^2` is rejected (576 versus 560 at `n'=4`, discrepancy `n'^2=16`). The leading weighted coefficients are
   - `R_coh^(1) = n'(7n'^2+8)/(5n'+8)`,
   - `L/beta_W^2 = (5n'+8)/[16 n'(n'+1)(n'+3)]`,
   - `W/beta_W^2 = (7n'^2+8)/[16 n'^2(n'+1)(n'+3)]`,
   with exact values at `n'=2,4,6,8,10,12` (`W/beta_W^2 = 3/80, 3/224, 65/9072, 19/4224, 177/57200, 127/56160`), limits `7/5, 5/16, 7/16`, and supremum `3/224` at `n'=4` for even `n' >= 4`. Since `W` is even in `beta_W`, the cubic coefficient vanishes and the next order after `beta_W^2` is `beta_W^4`.

3. **Single coarse-link trace and second-order cumulant channel.** For `g = Tr(c_e)` (not fine-gauge-invariant), `R_coh^(1) = n'^2` and `W/beta_W^2 = 3/[8 n'(n'+1)]` (`1/16, 3/160, 1/112` at `n'=2,4,6`). The exact second-order cumulant-channel ratio is `R_A2(n') = (n'^4-2n'^3+3n'^2-4n'+4)/(n'+1) = n'^3-3n'^2+6n'-10+14/(n'+1)`, with first crossing `R_A2 > 3 n'^2` at even `n'=6` (`136 > 108`).

4. **Non-Wilson dense-RP witness and product-law bound.** Exact rational formulas for the dense reflection-positive Gaussian give `R=720/47, L=15/1472, W=675/17296` at `(N,V)=(16,1)` and along the 4D tower `W/n'^2 -> 675/69184`, `L -> 345/33856`, demonstrating weighted common-mode blow-up in that nonlocal non-Wilson class. For symmetric product-law testbeds with top eigenvalue `mu in [0,1/2]`, the algebraic chain yields `L <= 8 mu(1-mu)/(n'+7-8mu)` and `W <= 8 mu(1-mu) n'/(n'+7-8mu) < 8 mu(1-mu)`.

## Scope

Everything certified here is finite rational algebra and exact finite/rational data. No all-order finite-coupling actual-Wilson uniform weighted-coherence theorem is claimed; the all-`g`, all-order weighted coherence target for four-dimensional SU(2) Wilson remains open. The dense reflection-positive Gaussian and product-law results are non-Wilson testbed statements.

## Verification

- Two core-Lean files compile with Lean 4.37.0-rc2 (`import Init` only), no errors; `#print axioms` reports only standard kernel axioms (`propext`, `Classical.choice`, `Quot.sound`), with the finite geometry `decide` theorems axiom-free; no `sorryAx`, no `native_decide`.
- An exact Python standard-library certificate verifies 394 checks with 0 failures, including corruption controls rejecting the old touch count and old weighted values, and records SHA-256 dependency pins.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
