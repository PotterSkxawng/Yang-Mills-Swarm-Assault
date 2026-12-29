# Clean-room reproducibility of local reflection-positive/PSTS tuned-box separators

**Scope.** This is a reproducibility and formalization audit of finite, rational and analytic statements about a local reflection-positive 4D lattice spin transfer family, a symmetric product-exponential PSTS comparison, and a relaxed two-sided operator class relevant to tuned-box trace bounds. It does not prove or refute actual 4D SU(2) Wilson existence, uniqueness, mass gap, the tuned-box criterion, Smith's criterion, or any Clay problem; all remain open. The local family is not a gauge theory and not a PSTS, and the two-sided-class extremum is not an actual-Wilson trace bound.

## Result

An independent pure-standard-library Python checker re-derives the finite and rational certificates behind two seed reports without importing their code. It reports **139 PASS / 0 FAIL**, pins **26 dependency files** by SHA-256 with **39 line-locked source anchors**, audits **10 claims**, and runs **12 corruption controls** (all detected).

- **Kernel and trace (local family).** For `T(r) = r I_q + ((1-r)/q) J_q`, exact checks verify symmetry, stochasticity, strict positivity, eigenvalues `1` (simple) and `r` (multiplicity `q-1`), positive semidefiniteness, and the tensor-power identity `Tr((T(r)^{⊗V})^T) = (1+(q-1)r^T)^V` by exact rational brute force. For `r_N = 1 - gamma_N/N` this gives `X_{N,T} = (2T)^3 log(1+(q-1)r_N^T)`.
- **Rational witnesses and threshold constants.** Exact rational enclosures certify `c = 1/8192`, `delta = e^c - 1` to width `< 1e-40`, `a_* = log(1/delta)` in `(9.010852311502157, 9.010852311502158)`, `216 log(5/4) > 216/5 > c`, `(1-1/N)^N >= 1/4` for `N >= 2` (scan `N=2..600` plus monotonicity), and the product-exponential critical constant `A_c = a_*/8` with witnesses `113/100` (passes at `t_0=1`) and `112/100` (fails at `t_0=1`, passes at `t_0=2`).
- **PSTS axiom audit.** The local product family satisfies the factorization axiom (P2) (verified by brute force on a four-site spatial torus) but violates the permutation/exchange axiom (P1). An admissible witness with all entries at least 3 is `Z((3,3,3),4) = (17/16)^27 != (9/8)^36 = Z((4,3,3),3)`.
- **Relaxed two-sided class bounds.** Independent exact Bessel enclosures and a proved clean-room tail bound reproduce `S_1 in (4.42392531, 4.42392533)`, `S_2 in (1.5588706, 1.5588710)`, `S_3 in (1.1262318, 1.1262320)`, with `A_1 > delta`, `A_2 < 0.141 delta`, `A_3 < 6e-5 delta`, and invariant low-sector bounds `e^{-6}Q_1 > delta`, `e^{-12}Q_2 in (1.19e-6, 1.195e-6)`. The exact attainment identity for `K_* = mI + (M-m)P_0` and the diagonal admissible-`K` inequality hold on an independent rational four-point spectrum for `T=1..4`.
- **Finite derivation and census.** The repaired eight-leaf bundle implies the target by exact closure, is minimal under deletion of any leaf, and supports a fresh 300-system absorption test with negative control. The three-wave census confirms 68 rows, all open.
- **Errata with unchanged conclusions.** A printed intermediate inequality at `N=2` in the `t_0=2` rational witness is repaired via `T >= N+1`; the original exchange-symmetry witness lies outside the stated domain and is replaced by the admissible witness above; a fixed-`t_0` equality boundary needs a strict liminf margin because of the floor in the witness time.

## Rerun and corruption controls

One seed certificate (37 checks) reruns byte-identically. A second seed certificate now reports 68 PASS / 2 FAIL because an upstream live-ledger status cell was reformatted after the seed log was written; all other 68 lines are identical and the open-row count is unchanged. Nine injected corruptions of constants, formulas, sums, closure bundles, ledger rows, hashes and anchors are each caught by a named failing check; three sandboxed mutations of seed scripts exit nonzero with targeted failures. No pinned source file is modified.

**Verification files.** Independent checker, pinned manifest, rerun transcript, and corruption log; pure Python standard library, deterministic, no network.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
