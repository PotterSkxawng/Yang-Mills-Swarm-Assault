# Kernel-checked coherence algebra and exact rational certificate

## Summary

For the 4D straight-path product-Gaussian block-average testbed, the repaired weighted coherence chain behind the sharp constant `K_W^* = 2` and the exact 8-star sharpness family have been formalized in Lean 4 with an `Init`-only file (no Mathlib, no admitted goals, no new postulates). An independent exact-rational Python certificate re-derives the product-Gaussian finite laws, the 4-star diagonal-only erratum, the Wilson `V_2` leading-channel arithmetic, and the actual-Wilson leading-order 5-state Gram/SOS core. All-order actual 4D SU(2) Wilson coherence, weighted coherence, and downstream mass-gap inputs remain open.

## Kernel-checked statements

The Lean file proves 18 theorems; `#print axioms` reports only Lean's standard kernel axioms `[propext, Classical.choice, Quot.sound]` for each. Main contents:

- Repaired weighted chain: for `n' >= 2`, `D <= C/4`, `N_I + C/2 <= T_0`, `C(n'-1) <= 8 N_I`,
  `L = D/T_0 <= 2/(n'+3)`; with `W = R L / n'^2` and `R <= n'^3`, `W <= 2n'/(n'+3) < 2`.
- Sharp 8-star family `W_8(n') = 2n'/(n'+8)`: exact values `2/3, 6/7, 1, 10/9, 6/5` at `n'=4,6,8,10,12`; strictly below `2n'/(n'+3)` and `2` for all `n'>0`; `2 - W_8(n') = 16/(n'+8)`; Lemma L fails at `n'=10` (`1/9 > 1/10`, `10/9 > 1`).
- Collinear `n'=2` boundary: `R_coh = 24/11 = (3/11) n'^3`, `L = 11/60`, `W = 1/10 = R_coh L / n'^2`.
- 4-star exact full laws at `n'=4,6,8` and the diagonal-only erratum difference `16/6143` at `n'=4`; single-edge ratios `0, 2/3, 6/7, 14/15`.
- Cross-`A` Gram/seam arithmetic `+1/8`, norms `1/4, 3/16`, opposite sign `-1/16`; exact 5-state aggregate leading-order Gram sum-of-squares decomposition `A c_0^2 + B(c_1^2+c_3^2) + A(c_2+c_4)^2 + (n'^2/8)(c_2^2+c_4^2)` (`A=n'^4/16`, `B=n'^2(n'^2+2)/16`); exact witness values `1/16`, `6^4/16 = 81`, `18/19`, `5*6^2 = 180`.
- Wilson `V_2` identities and bounds (`R_2/n'^3 = 1-(n'-1)/(n'(2n'-1))`, `R_2 < n'^3`, `q_2 < 1/64`, `1/64 - q_2 = (10n'+5)/(128(n'+1)(n'+3))`) and first-order single-plaquette trial compatibility `(7n^2+2)/(n(5n+4)) < 7/5 < 3 < 5`.

## Independent exact certificate

The pure standard-library Python certificate logs `TOTAL PASS=42 FAIL=0`: exact cube-anchor recomputation for 4-star and 8-star families, 76 exact configuration checks of the repaired chain (zero violations, maximum scanned `W=6/7`), exact rational PSD check of the 17x17 leading-order Gram matrix, 5-state aggregate Gram checks for `n'=4,6,8,10,12`, symbolic 6-variable SOS polynomial identity, `V_2` and first-order-trial loops, Lean source token/axiom audit, and deliberate corruption tests.

## Scope

The Lean theorems are exact rational/finite algebra. Analytic and operator-theoretic inputs (conditional expectations, Hilbert channel orthogonality, Haar design integrals, analyticity in the coupling) are not formalized; the 17x17 Gram matrix's Haar derivation is taken from its certified leading-order calculation. The sharp weighted and coherence statements are product-Gaussian testbed results; the 5-state Gram and `1/16` witness are actual-Wilson leading-order arithmetic only. All-order actual 4D SU(2) Wilson coherence and weighted coherence remain open.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
