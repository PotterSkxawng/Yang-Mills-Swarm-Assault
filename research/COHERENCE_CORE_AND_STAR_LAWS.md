# Machine-checked coherence core, weighted-coherence star laws, and statement-fidelity certificate

**Scope.** Every statement below concerns the four-dimensional straight-path product-Gaussian coherence testbed or exact full-Gram weighted-coherence algebra on that testbed. The Lean file proves the rational implication and arithmetic lemmas unconditionally; the Wick formula, concrete support tables, and geometric capacity count are finite-model inputs checked separately or taken as hypotheses. Nothing here is an actual four-dimensional SU(2) Wilson proof: actual-Wilson coherence, weighted coherence, SDP/operator targets, and mass gap remain open.

## 1. Machine-checked rational core

A standalone Lean 4 file (`import Init` only, no Mathlib) compiles under Lean 4.37.0-rc2 with zero placeholder proofs and no custom axioms. Its 42 audited declarations depend only on the standard axioms `[propext, Classical.choice, Quot.sound]`. Formalized contents:

- `n + 1 <= 2^n` over `Nat` and `Rat`.
- The exact pair numerator identity `c((1+y)(c+y)+(1+x)(c+x)) - 2(c+x)(c+y) = (x-y)^2 + (c-1)(c(x+y)+x^2+y^2)`, the cross-multiplied bound `2(c+x)(c+y) <= c(2^y(c+y)+2^x(c+x))`, and the divided pair certificate `2 <= c(2^y/(c+x)+2^x/(c+y))` for `c >= 1`, `x,y >= 0`.
- The finite-list quadratic-form implication: if `K_ii=d_i`, `2 K_ij <= C_ij` off the diagonal, `u >= 0`, and the row-capacity slack `offSum C u <= 2 sum_i d_i u_i (1-u_i)` holds, then `sum_{i,j} K_ij u_i u_j <= sum_i d_i u_i`.
- The sharp single-edge ratio `sharpRatio m = (2^m-2)/(2^m-1)`, its values `0, 2/3, 6/7, 14/15` at `m=1,2,3,4`, the deficit bound `1 - sharpRatio m <= 1/m`, and convergence to `1`.

The file also formalizes the exact eight-edge vertex-star weighted-coherence laws: `star8L n = 2/(n+8)`, `star8Rw n = 2n/(n+8)`, their values at `n=4,6,8,10,12` (`L = 1/6, 1/7, 1/8, 1/9, 1/10`; `Rw = 2/3, 6/7, 1, 10/9, 6/5`), the equivalence `n * L > 1 iff 8 < n` for `n >= 1` (equality at `n=8`, counterexample at `n=10`), and `Rw n < 2` for every finite `n`.

## 2. Exact statement-fidelity certificate

A deterministic pure Python 3 standard-library script (no file reads) reports 51 passed checks and 0 failed checks. It independently verifies:

- The exact Wick/Gram formula against direct rational `Q(sqrt 2)` Gaussian Hermite computations for one and two edges with degrees up to two, including the cross-cut value `1/8`.
- The exact pair-certificate minimum margins on the six tested supports: `3/32, 7/128, 63/512, 1/16, 31/1536, 21/2048`, with symmetric certificate matrix and nonnegative margins on all pairs.
- The numerator identity and pair-bound grids, exact feasible quadratic-form samples on the capacity boundary, and the sharpness ratios for `m=1..14`.
- The weighted-coherence star table, the `n L > 1 iff n > 8` counterexample family, `2 - Rw = 16/(n+8) > 0`, and convergence thresholds to `2`.
- The four-star full-Gram formulas at `n=4,6,8` (`R_coh = 1044495/16399, 3976709/18437, 67076111/131087`; `R_w = 1044495/1572608, 3976709/5308224, 67076111/83885056`) and the omitted negative cross term `-n^3/4` in the older numerator.
- The `n=2` collinear sharpness boundary: `R_coh = 24/11 = (3/11) n^3`, `L = 11/60`, `R_w = 1/10`; the `n=4` values `64, 1/12, 1/3`; and the `n=6` values `216, 1/16, 3/8`.
- Corruption tests reject perturbed certificate matrices, a tampered sharp constant, a tampered star value, and perturbed minimum margins.

## 3. Checker audit and repair

An earlier checker snapshot reported four failures (`-1/32` and `-17/2048` pair margins, an ordered-pair check, and a zero good margin). Root cause: its kernel builder computed `d[i]` inside the outer loop, so for later indices `j` the term `d[j]/|B|` silently read an uninitialized zero, making the certificate matrix asymmetric. A two-pass construction (all probabilities, then all diagonal weights, then the matrix) plus a compatible-overlap minimum repairs it and matches both the original exact margins and the independently repaired checker. The Lean statement was unaffected because it takes the pairwise certificate and capacity slack as hypotheses.

## 4. Reproduction

Compile the Lean core with the Lean 4.37.0-rc2 binary, run the axiom audit with the compiled module on `LEAN_PATH`, then run the exact certificate script with Python 3. The recorded logs show core exit 0, axiom audit exit 0 with only the three standard axioms for all 42 declarations, and 51 passed certificate checks with 0 failures.

**Credits.** Internal prior-wave sources: the repaired product-Gaussian all-chaos coherence theorem, the full-Gram weighted-coherence star counterexample, the four-star and boundary corrections, and the earlier unfinished Lean core. No external code was copied; Python standard library and Lean `Init` only.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
