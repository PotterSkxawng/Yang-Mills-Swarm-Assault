# report - Kernel-checked finite algebraic core of the product-Gaussian all-chaos coherence C=1 repair

**Formalization-Reproducibility 1.** Public-safe report.
**Labels:** `PROVED` (kernel-checked Lean 4 rational algebra or exact `Fraction` certificate), `AUDIT/ERRATUM`, `OPEN` (actual 4D SU(2) Wilson inputs). **No actual 4D SU(2) Wilson theorem is claimed.**

## 0. Verdict

1. **Kernel-checked Lean 4 core (`PROVED`, standard axioms only).** `YM.CoherenceCore` is a self-contained Init-only Lean 4 module (no Mathlib, no `sorry`, no `admit`, no custom `axiom`, no `native_decide`, no `unsafe`) of 34 theorems and 22 definitions/inductive. It compiles with exit 0 under the pinned toolchain `leanprover/lean4:v4.37.0-rc2` (no warnings/errors, `.olean` saved). `#print axioms` over all 56 declarations reports 50 on `[propext, Classical.choice, Quot.sound]`, 6 with "does not depend on any axioms", and 0 non-standard axioms (`sorryAx`/`trustCompiler`/`ReduceBool` absent). Contents:
   - **Exponential growth and pair certificate.** `2^t >= 1+t` (`(n : Rat)+1 <= 2^n`) and `2^{-x}(x+1) <= 1`; the exact pair-growth factorization `c((1+y)(c+y)+(1+x)(c+x)) - 2(c+x)(c+y) = (x-y)^2 + (c-1)(c(x+y)+x^2+y^2) >= 0`; the abstract pair certificate in cleared form `2 K_{ij} a b <= c(d_i b + d_j a)` and divided form `C_{ij} := c(d_i/a + d_j/b) >= 2 K_{ij}` for `K_{ij}=P Q_A Q_B(1-P)`, `d_i=P Q_A(1-P Q_A)`, `a=c+x`, `b=c+y`, `c>=1`, `0<P<=1`, `Q_A(1+x)<=1`, `Q_B(1+y)<=1`.
   - **Exact Gram matrix at `k=2, m=(1,1)`.** The eight cut types `(A,σ)` and the exact Gram formula `K_{ij}=P(A∪B) 1[σ=τ on A∩B]-P(A)P(B)` give the full `8 x 8` rational matrix (64 entries, matching the inherited exact checks): diagonals `1/4` (single-edge) and `3/16` (two-edge), opposite-sign entries `-1/4`/`-1/16`, disjoint `0`, and the nonzero cross-`A` entry `K_{(e,+),(ef,++)}=1/8` that refutes literal `A`-seam orthogonality.
   - **Quantifier-free quadratic certificate at `k=2, m=(1,1)`.** Every edge-slack and pair-slack summand is nonnegative under the four cut capacities and `u >= 0`, via the kernel-checked exact identity `sum_i d_i u_i - sum_{i,j} K_{ij} u_i u_j = sum_i (edgeSlack u i) + pairSlack u`; hence `u^T K u <= sum_i u_i d_i`. The 24 nonzero pair margins `C_ij-2K_ij` lie in `{1/8, 1/4, 5/16, 3/32, 1/2}`; the minimum positive margin is `3/32`.
   - **Sharpness and errata constants.** Single-edge ratio `(1-2μ)/(1-μ) = (2^m-2)/(2^m-1) = 1 - 1/(2^m-1)`, strictly increasing in `[0,1)` with exact increment `2^m/((2^{m+1}-1)(2^m-1))`; values `0, 2/3, 6/7, 14/15, ..., 1022/1023, ..., 16382/16383` for `m=1..14`; aligned-pair ratio `2(1-2/n')^2/(3+10/n')` with values `1/11, 4/21, 9/34` at `n'=4,6,8` and exact difference from `2/3` equal to `(24-44n')/(3n'(3n'+10))`; dense restricted-product Gaussian evaluation `3M(N-V)/(3N-V)=720/47` at `N=16,V=1,M=16`.
2. **Independent exact-`Fraction` certificate (`PROVED`, 48 PASS / 0 FAIL).** Re-derives every Lean constant from scratch, independently recomputes all 64 exact Gaussian Wick inner products at `k=2,m=(1,1)` with rational Hermite polynomials (cross entry `1/8`), checks 2,160 rational pair-certificate cases, 9,000 feasible quadratic-form samples for the `k=2,m=(1,1)` matrix plus 9,000 feasible samples across supports `[1,1],[1,2],[1,1,1]`, the exact slack identity on 200 random rational vectors, sharpness values `m=1..14`, aligned/dense evaluations, and passes seven corruption controls (tampered Gram entry, zeroed margin, tampered sharp/aligned/dense constants, synthetic `sorryAx` audit line, tampered slack margin).
3. **Inherited reproducibility audit (`AUDIT/ERRATUM`).** A clean rerun of the inherited exact suite reproduces `TOTAL PASS=9942 FAIL=0`, `ALL CHECKS PASSED`, and its six reported pair-certificate minimum margins `3/32, 7/128, 63/512, 1/16, 31/1536, 21/2048`. One minor misprint is flagged (proof unaffected): the repair report §1.3 line 80 writes `K_{ij}=P Q_A Q_B(1/P-1)=P Q_A Q_B(1-P)`; the first expression actually equals `Q_A Q_B(1-P)`, while the second `P Q_A Q_B(1-P)` is the correct Gram value and is what the proof and reduction use (verified at the cross-`A` sample: `1/8` correct vs `1/4` from the misprinted intermediate).
4. **Scope.** The Lean core covers the rational/finite/algebraic layer only. The probabilistic Wick/Gaussian identification, Hermite scaling identity, geometric `n'^3` anchor count (numerically checked at `n'=2,3,4` only), and the general-`k`/all-degree finite-sum assembly are not formalized; the quadratic assembly is formalized for the minimal cross-`A` case `k=2, m=(1,1)`. **Actual 4D SU(2) Wilson coherence for all `g`/orders remains `OPEN`**; no mass gap or continuum existence claim is made.

## 1. Files and reproduction

- `lean/YM/CoherenceCore.lean` - the 34-theorem Init-only Lean 4 core.
- `lean/YM/CoherenceCoreAxiomAudit.lean` - `#print axioms` audit script (same 56 declarations; standard axioms only).
- An independent exact-`Fraction` verification suite (48 PASS / 0 FAIL, exit 0) re-derives every constant, audits the Lean source/logs and passes seven corruption controls; full logs accompany the submission.

Reproduce: compile `CoherenceCore.lean` with `leanprover/lean4:v4.37.0-rc2` (`LEAN_PATH=. lean -o YM/CoherenceCore.olean YM/CoherenceCore.lean`), run `LEAN_PATH=. lean YM/CoherenceCoreAxiomAudit.lean`, then `python3 checks.py`.

## 2. Credits and scope statement

Original pure-stdlib/Init-only work; read-only internal seeds: the product-Gaussian all-chaos coherence repair report and the opening ledger. No external or unlicensed material was copied; no network. Nothing here proves an actual 4D SU(2) Wilson estimate, coherence bound, mass gap, or continuum existence theorem.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
