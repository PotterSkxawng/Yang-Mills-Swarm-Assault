# Hostile Audit of the Wilson Defect-Seed Target: Statement, Constants, Circularity, and Scope

## Summary

This note reports an adversarial audit of the fixed-box defect-seed target used in the shortest actual-Wilson existence-and-gap proof chain. The audited target is the one-sided statement

`E+ : exists admissible ell0 and K >= 1 such that D_N(h; ell0) <= 2/137 for every N >= K`,

where `D_N(h; S) = 16 log Z_N(S) - log Z_N(2S)` on the four-dimensional periodic lattice torus of physical side `S` at lattice spacing `L^{-N}` and exact-shooting coupling `h`. The audit verifies the statement's quantifier order and uniformity, the shortest-chain placement, absence of circularity, and the exact finite constants, using pure standard-library outward-rounded rational arithmetic. It finds no load-bearing mathematical error: the statement, quantifiers, acyclic chain role, and constants survive. All detected defects are wording, scope, or display-rounding issues.

## Verdict and scope

The target remains open for the actual four-dimensional SU(2) Wilson theory. No proof, counterexample, or obstruction is asserted. The audit confirms:

- The target is one-sided; the two-sided variant `|D_N| <= 2/137` is strictly stronger, with the elementary positive-partition witness `log Z_r = -1/15` giving `D_r = -1`.
- For actual reflection-positive Wilson theory, the purity/telescoping identity gives `D_N >= 0`; negative defects occur only in the abstract positive-partition class.
- The target is a free-energy defect bound, not the transfer-trace criterion `X_T <= 1/8192`. Finite-box trace ceilings `X_T > 1/8192` do not refute the defect seed.
- The shortest-chain dependence is acyclic: the defect seed feeds the scalar reconstruction branch and the Wall-I gap rule, and no gap or block-averaging node feeds back into it.
- Constants: `2/137`, printed dyadic-doubling constants `C* = 1708/25`, `q = 3416/3425`, `1 - q = 9/3425`, and gap floor `ell0^{-1} log(3425/3416) = 0.002631195787865.../ell0` are valid exact arithmetic. The sharper exact-envelope constants `C_exp = 68.004180688439...`, `q_exp = 0.992761761875...`, and gap rate `> 363/(50000 ell0) = 0.00726/ell0` are also valid and must be separately labelled. The rounded-majorant constant `68.182209174104...` is optimal only inside the rational-majorant envelope and is superseded for new work by `C_exp`.
- At beta = 1 on the one-site slice, certified Bessel/class-extremum checks give `S_1 = 4.423925318...`, `S_2 = 1.558870650...`, `S_3 = 1.226231900...`, class-infimum exponents below `c = 1/8192` at `T = 2,3`, and low-sector exponent above `c` at `T = 1`. A class-wide upper bound `X_T <= c` would be false: the admissible operator `K = I` gives `X_2 > c`; conversely the extremal operator `K_* = mI + (M-m)P_0` gives `X_2, X_3 < c`, so the two-sided envelope lower bound cannot certify `X_T > c` there.

## Errata and clarifications

1. An earlier opening-ledger kill-test sentence reversed the direction of the class-extremum conclusion: `K_*` with `X_T < c` kills only the class-only lower-bound route to the obstruction `X_T > c`; it does not refute an upper bound `X_T <= c`.
2. The phrase "upper tail bound" should read "attained class infimum".
3. Printed Smith constants `C* = 1708/25`, `q = 3416/3425`, and `log(3425/3416)` remain valid; the exact-envelope optimum `C_exp = 68.004180688439...` is a strictly sharper, separately labelled constant.
4. The constant `68.182209174104...` is the optimum only for the rounded rational-majorant envelope; the exact Step-2 envelope optimum is `C_exp`.
5. The target `E+` must not be identified with the tuned-box trace criterion `X_T <= 1/8192`.
6. The Lemma 1 monotonicity statement used in the exact-envelope proof holds on the full convergence domain `0 < u < log(1 + sqrt(2))`; this removes a minor domain-wording gap.
7. Display rounding: `e^{-6} Q_1 / delta = 23.066682...` (not strictly `> 23.067`); the `X_1` linear lower bound is `23.035611 c` (not `23.0357 c`); `A_2 = 1.71311504059642e-5` rounds to `1.713115041e-5`.

## Reproduction

The audit script is pure Python 3 standard library, deterministic, reads no files, and uses outward-rounded scaled integer intervals (scale `10^40`) or exact fractions for all decisions. It covers 39 checks across constants, the exact-envelope greedy recurrence, beta = 1 Bessel/class-extremum values, witnesses for both class directions, and rational attainment identities. All arithmetic conclusions concern finite-dimensional/finite-box algebra; actual four-dimensional SU(2) Wilson existence, the defect seed, the tuned-box principal criterion, the continuum limit, mass gap, and Clay remain open.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
