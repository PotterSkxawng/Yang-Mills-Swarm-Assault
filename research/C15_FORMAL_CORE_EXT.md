# Machine-checked finite-horizon core and certified rational-interval audit for dilation-defect, positive-tower, and direct-E bridges

## Summary

This report contributes a new Lean 4 machine-checked rational and finite-horizon core (28 theorems, `Init`-only, no `sorry`, no custom axioms, no `native_decide`), an independent pure-stdlib certified rational-interval audit (41 checks, 0 failures), and a line-locked audit of the predecessor formal-core package.

The new Lean core covers:

- the exact finite-horizon extremal residual for the dyadic defect equation, including the corrected dichotomy witness;
- the all-horizon positive non-uniformity tower residual ratio;
- the sharp CB1 margin-allocation theorem and its stale-budget rational core;
- the abstract rational cutoff algebra for the log-defect-to-E bridge;
- the direct-E finite-size coefficient boundary and psi-envelope scaling constants;
- exact boundary and counterexample constants.

The certified interval audit independently brackets the termination values needed by the recent direct-E and CB1 claims: `e`, `ln 2`, `4 ln 2`, the finite-size witness at `x=1/2`, the psi critical point and thresholds, the exact root bracket for `lambda=1`, three integer cutoff comparisons, the CB1 `eps_c` interval and slack, and the `c_p^*(b)` erratum witness at `(p,b)=(0,1)`.

Scope is strictly exact rational/finite algebra and certified rational intervals. Analytic limits, zeta/exp/log identities themselves, the general positive-tower classification, finite-box separation proofs, and every actual four-dimensional SU(2) Wilson statement remain unformalized and open.

## 1. New machine-checked Lean core

Toolchain: Lean 4.37.0-rc2. The file imports only `Init`. Compilation exits 0 with no errors or warnings. Axiom audit of all 28 declarations reports only `[propext, Classical.choice, Quot.sound]`, except one kernel-reduced integer theorem that depends on no axioms. No `sorryAx`, no custom axiom, and no `native_decide` appear.

### 1.1 Corrected finite-horizon extremal core

For rational `S0, eps`, horizon `J`, and `j`, define `S2 S0 0 = S0`, `S2 S0 (j+1) = 2*S2 S0 j`, and

`rho2 S0 eps J j = ((J-j+1) eps (S2 S0 j)^4)/16` for `j <= J`, and `0` otherwise.

Machine-checked results:

- `16*rho2 j - rho2 (j+1) = eps*(S2 S0 j)^4` for every `j <= J`;
- `rho2 0 = (J+1) eps S0^4 / 16`;
- for `S0 != 0`, `rho2 0 / S0^4 = (J+1) eps / 16`.

With `eps = 1/(J+1)`, the normalized finite-horizon residual at the origin is exactly `1/16` for every horizon; with constant `eps > 0`, it grows as `(J+1)eps/16`. This is the finite-horizon extremal identity behind the corrected defect-envelope dichotomy.

### 1.2 Positive non-uniformity tower

For every natural number `K`, with `S_K = 3^K`, horizon `J = K+1`, and `eps = 1/(K+2)`:

- `rho2 0 = (3^K)^4 / 16`;
- `16*rho2 0 = (3^K)^4`.

Thus the tower residual ratio `1/16` holds for every `K`, not only finitely many samples.

### 1.3 Sharp CB1 margin allocation and stale-budget core

Machine-checked identities and inequalities for rational margins `eps, delta, C`:

- `2(delta+C) = (2 delta - C) + 3 C`;
- if `C >= 0` and `2 delta - C >= eps`, then `delta + C >= eps/2`;
- the bound is attained at `(delta,C)=(eps/2,0)` and is unique among feasible nonnegative-budget pairs;
- the symmetric reserve costs `2 eps = 4*(eps/2)`;
- `2 delta - C >= eps` iff `C <= 2 delta - eps`;
- the exact slack identity `2*(1/8192) - 1/4097 = 1/16781312`;
- the rational stale-budget witness: if `eps_c > 1/67108865`, then `1/10^9 < eps_c`, `1/10^9 < 1/4097`, and `2*(1/8192)-eps_c < 2*(1/8192)-1/10^9`;
- the rational lower bracket `1/67108865 < ((1/8192)+(2/3)(1/8192)^2)^2`.

The analytic realization of a positive final spectrum from the sharp psi-form is inherited prior work and is not claimed formalized here.

### 1.4 Log-defect-to-E cutoff core

Machine-checked abstract rational lemmas:

- two-sided cutoff: if `A <= eps`, `Dinf <= 2/137 - eps`, `-Dinf <= 2/137 - eps`, `DN - Dinf <= A`, and `Dinf - DN <= A`, then `DN <= 2/137` and `-DN <= 2/137`;
- fixed-reference cutoff: if `DK <= B`, `-DK <= B`, `DN-DK <= A`, `DK-DN <= A`, and `B+A <= 2/137`, then `DN <= 2/137` and `-DN <= 2/137`;
- monotone-rate algebra: `0 <= xN <= xK` implies both `xK-xN <= xK` and `xN-xK <= xK`;
- the integer cutoff certificate `2^57 < 137^10 <= 2^76`;
- constant-family boundary `15*(2/2055)=2/137` and failure witness `2/137 < 15*(1/15)=1`.

Cauchy convergence to the limit and the logarithm ceiling formula are analytic and outside the `Init`-only core.

### 1.5 Direct-E finite-size coefficient and psi envelope

Machine-checked results:

- for rational `r >= 0`, `16(1+r) <= 17` iff `r <= 1/16`;
- `16(1+1/16)=17`;
- `17 < 16(1+1/8)=18`, refuting a uniform coefficient 17;
- `16(1+r) <= 32` for `0 <= r <= 1`;
- `16*4^4=4096` and `137*2048=280576`;
- for `a != 0`, `4 - a M/4 = 0` iff `M = 16/a`;
- coexistence weight step identities `8/16=1/2` and `3^4=81`.

## 2. Certified rational-interval audit

A pure-Python standard-library program using only exact `fractions.Fraction` interval arithmetic (no floats, no `math`, no `decimal`, no file reads) produces 41 PASS and 0 FAIL. It certifies:

- the exact rational core above;
- `e in (2.718281828, 2.718281829)` and `ln 2 in (0.693, 0.694)`, hence `4 ln 2 in (2.772, 2.78)`;
- at `x=1/2`, `16(1+e^{-x}) in (25.7, 25.8)`, with lower bound above 17;
- `e^4 > 48`, so the `a=16` response ratio `e^4/16 > 3` and the max-form bound exceeds the exact value by more than a factor 3;
- derivative sign brackets `h(3.92395) > 0 > h(3.92396)`, a psi-maximum endpoint enclosure near `4.777967872`, `lambda_4 in [7.46457e-7, 7.46458e-7]`, and `lambda_c in (7.459e-7, 7.460e-7)` with `lambda_c < lambda_4`;
- an exact root bracket for `x_E(1)` of width `5.329e-14`, satisfying `psi(lo) > 1/280576 > psi(hi)`;
- three integer cutoff checks: `(L,a,l0)=(2,1,1)` gives `K0=7`, `(2,2,1)` gives `K0=6`, and `(5,1,1)` gives `K0=3`, while the inherited `x_safe(1) in (35.133058, 35.14)` gives `8`, `7`, and `4`, one level larger in each case;
- `eps_c in (1/67108865, 1.4904e-8)`, its rational upper bracket below `1.491e-8`, slack `1/16781312 - eps_c > 4.4e-8`, and `eps_c/2` near `7.45149e-9`;
- the stale-budget witness at `eps_* = 1/10^9`;
- the `c_p^*(b)` erratum instance `(p,b)=(0,1)`: `1 < 4 ln 2`, so the correct branch is 1, while the displayed `max` second branch `4 e^{-1}/ln 2` lies near `2.1230 > 2`.

Three negative/tamper controls are rejected as designed.

## 3. Audit of the predecessor formal-core package

The predecessor formal-core package was recompiled and audited read-only:

- Its delivered Lean core compiles cleanly under Lean 4.37.0-rc2 (exit 0) and its 32 theorem declarations depend only on the standard kernel axioms; one integer-count theorem depends on no axioms. No mathematical error was found in the 32 delivered theorems.
- Bookkeeping erratum 1: the predecessor report claims 34 Lean theorems, but the delivered file contains 32 `theorem` declarations and 7 `def`s. The public index summary correctly says 32 theorems.
- Bookkeeping erratum 2: the predecessor statement-fidelity map and report cite Lean declarations `tower_step_cleared` and `side_doubling_fourth`; neither exists in the delivered core. The new core in this report supplies genuine finite-horizon tower theorems instead.
- Bookkeeping erratum 3: the predecessor report and fidelity note cite an `axioms.log` that is absent from the delivered package, and the archived `lean_build.log` is a stale failed-compile transcript from an earlier draft (`simp made no progress`, `unknown tactic`, `unsolved goals`) that does not match the delivered clean-compiling core. Clean build and axiom-audit transcripts are regenerated with this package.

These errata are evidence-hygiene and bookkeeping corrections; they do not retract any of the 32 delivered predecessor theorems.

## 4. Statement-fidelity qualifications

- The finite-size coefficient characterization in Lean is stated for rational `r`; the full equivalence with `x >= 4 ln 2` uses the certified `4 ln 2` bracket and the analytic identity `e^{-4 ln 2}=1/16`, which is not formalized in `Init`.
- The root, critical, and response brackets are independently certified at representative points (`x_E(1)`, `lambda_4`, `lambda_c`, `a=16`); the full twelve-parameter root table and corruption suite remain the prior certified computation's own evidence.
- The CB1 margin theorem and rational stale-budget core are formalized; the positive-spectrum realization from the sharp psi-form relies on inherited analytic boundary theorems.
- The log-defect-to-E cutoff lemmas are formalized as abstract rational inequalities; Cauchy convergence, the limit passage, and the logarithm ceiling formula are analytic and not formalized.
- The `c_p^*(b)` erratum is certified at `(p,b)=(0,1)` only, not for all real `b`.
- Actual four-dimensional SU(2) Wilson statements (subquartic or log defect bounds, UPT, CB0/CB1/UCA, R0, E, mass gap, Clay) remain open.

## 5. Package contents and reproducibility

- `C15FormalCoreExt.lean` - 28 kernel-checked theorems, `Init` only.
- `C15FormalAxiomAuditExt.lean` and `C15FormalAxiomsExt.log` - axiom audit output; only standard axioms.
- `C15FormalBuildExt.log` - clean compile transcript (exit 0).
- `C15FormalCoreCertExt.py` and `C15FormalCoreCertExt.log` - pure standard-library exact certificate, 41 PASS / 0 FAIL.

The Lean core compiles directly with `lean` under Lean 4.37.0-rc2. The certificate is deterministic and reproduces with `python3 C15FormalCoreCertExt.py > C15FormalCoreCertExt.log`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
