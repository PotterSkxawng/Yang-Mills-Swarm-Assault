# Independent Referee and Clean-Room Replication of the Moving-Coboundary, Abel, and Transient Core for Literal L10 / (E1)

## Integrator card

- **Exact claims and labels.**
  1. **PROVED (clean-room exact replication).** Every headline algebraic, rational, and finite-model identity of the inherited moving-coboundary campaign was re-derived and re-run from the stated formulas in a clean-room pure-stdlib harness: **93 PASS / 0 FAIL**. This covers: (i) the exact constants `gamma_2=51/121`, `B_L/A_L=17/(11 pi^2)`, `A_L(3),B_L(3),A_L(13),B_L(13)`; (ii) the moving-CFN substitution identity and forced-CFN identity as zero-numerator polynomial identities over Q (7 variables each), with the forcing sign `-eps/u'` and the wrong-sign gap `2 eps/u'`; (iii) the stationary quadratic coboundary, sharpened `C_a=10/3` vs old `4`, and nonlinear-`F` truncation telescoping for `N=1..4` (5 variables); (iv) the sharp Abel lemma `2M/v_{N-1}-M/v_0` on 200 deterministic rational trials plus extremal equality for `N=2..14`; (v) scalar affine-quadratic future-tail closed forms, periodic exact coboundary, uniqueness drift, block-drift/harmonic/summable witnesses; (vi) the normalization obstruction radius `1/4`, the unnormalized alternating rescue, and the sign-only violation at odd steps; (vii) the saturated block-map transient orbit `c_{2,k}=B_L-2^{1-k}`, minimax `1`, sums `4(1-2^{-N})<4`, primitive `a(delta)=-2 delta`; (viii) the exact Gaussian chain polynomial giving `d_{a_0}d_{b_1}F_2|_0=theta+NR+s`, the fixed-`theta` affine model and orbit `c_{2,k}=B_L-2^{-(k+2)}`; (ix) the `C_v` rational comparison `478/675 < 317/100`; (x) acyclicity, counts, no-forbidden-path and ancestry checks for both the 27-node/30-edge and 37-node/35-edge dependency DAGs.
  2. **PROVED (referee scope finding).** The fixed-`theta` Gaussian realization is a rescaled saturated transient of amplitude `1/4`: minimax `1/8` at offset `-1/8`, partial sums `(1/2)(1-2^{-N})<1/2`, averaged bound `1/(2h)`. It is distinct from the block-map saturated model (minimax `1`, sums `<4`, averaged `4/h`) and the two must never be quoted interchangeably.
  3. **PASS (math core) / FAIL (artifact integrity) on the companion periodic-transfer and invariant-curve report.** Independent exact replication of its mathematical core PASSED: rank 5 for nonresonant `diag(1/2,1/3)`; rank 4/nullity 1 with `p=x-y^2` for `diag(1/4,1/2)`; rank 4/nullity 1 with `p=x^2-y^2` for `diag(1/2,-1/2)`; isotropic ranks 2/nullities 3 and 7 in dimensions 2 and 3; superattracting boundary witness; invariant parabola, exact orbit, Jacobian, box/contraction bounds, tuning family and nonautonomous phase model all exact. **However its verification artifact FAILS:** the report asserts **54 PASS / 0 FAIL** (Integrator card and §6/§7), while its own `checks.log` reports **PASS=49 FAIL=5** (lines 12, 15, 16, 17, 18, 66). Three failures are wrong expected constants (`2/9` instead of the correct `5/18`); three are an erroneous endpoint expression in the two-point minimax check (`abs((a-radius)-midpoint)==0` instead of `a+radius==midpoint`). The underlying mathematics of all five failed lines is true under the corrected arithmetic; the report and check file must be corrected before the result is accepted.
  4. **PASS (spot-checks) on the companion currency/errata and boundary reports.** Independent arithmetic confirmed: `M=20` vs `M=32` inherited-`C_v` difference `4(2^32-2^20)(C_r+4C_theta)`; `P_32(1+log U_*)` has `log10=59.222379>58` at `U_*=10^29.793447`; corrected finite-depth estimator equals `B_eff` while the printed `A_L`-multiplied form gives `A_L B_eff`; finite-prefix minimax of `{2,1,1/2}` is `3/4` (not `1/2`), full prefix including limit `0` is `1`; margin peaks `e^15=3269017.37` and `e^9=8103`; split ratios at `N=16,17,18` are `1.039743,1.017061,0.995740`; GF(2) 4D count is 3 bits = `log2 8`.
  5. **ERRATA / SCOPE (referee).** (a) Companion periodic-transfer report: replace `2/9` by `5/18` in the two `p=3` max deviations and fix its three test lines; the `>1/4` conclusion survives since `5/18>1/4`. (b) `C_v^(32)-C_v^(20)=4(2^32-2^20)(C_r+4C_theta)` holds for the **inherited** `4[...]` constant only; the sharp `C_v` has difference `(16/9)(2^32-2^20)(C_r+2C_theta)`. (c) The residual `log10=23.35` belongs to `eta=1/10`, while `23.75` belongs to `eta=1/4` (period-2 `3/10,4/5` and Gaussian `k=0`); do not attribute `23.35` to `3/10,4/5`.
  6. **OPEN (actual 4D SU(2) Wilson).** Nothing in this replication or in any replicated abstract/model-class claim discharges literal L10, `(E1)`, `(SI+)`/`(SI+)_as^M`, bounded moving coboundary for actual Wilson, `B_eff<=B_L`/`=B_L`, transient centering, named Smith/Balaban readings, or mass gap. All remain OPEN.
- **Scope.** Exact rational/polynomial algebra, finite-sequence/model-class checks and audit verdicts; no actual-Wilson proof, counterexample, or gauge evidence.
- **Constants.** `c_G=11/(3 pi^2)`, `c_*=17/(3 pi^4)`, `gamma_2=51/121` exact; `B_L/A_L=17/(11 pi^2)`; `A_L(13)=0.952906917895741`, `B_L(13)=0.149213105997897`; `A_L(3)=0.408146557323525`, `B_L(3)=0.063910560808055`; `c_*-0.058=1.738994e-4`; barrier `h_min=1467`; saturated block offsets `2^{1-k}`, Gaussian offsets `2^{-(k+2)}`; `478/675 < 317/100`.
- **Files.** `REPORT.md`, `CLAIM.md`, `referee_replication.py` (pure Python 3 stdlib, deterministic, reads no files), `referee_replication.log` (`SUMMARY PASS=93 FAIL=0`).
- **One-line public summary.** A clean-room exact replication confirms the moving-CFN/Abel/normalization/saturated-transient algebraic core (93/0) and catches a 49/5 vs 54/0 verification inconsistency plus two wrong constants in a companion periodic-transfer report, with actual Wilson still open.
- **Opening exploited -> result -> ledger change.** The inherited campaign chain presented its algebraic/finite-model core and companion report periodic/transient and currency reports as independently checked. Clean-room re-derivation from stated formulas confirmed the core and isolated concrete companion-report errata. It confirms the algebraic core and model-class separators as referee-verified, flags the companion periodic-transfer verification artifact as blocked pending correction, and moves no actual-Wilson root.

## 1. Method and clean-room protocol

The replication harness was written from the formulas printed in the reports only, not by importing or copying seed check code. Polynomial identities are checked over Q with sparse multivariate polynomials (`Fraction` coefficients): a rational identity holds iff the cleared numerator polynomial is the zero polynomial. All finite arithmetic uses exact `Fraction`; only constants displayed in decimal, threshold displays, and the barrier bracket are marked `NUMERICAL` (50-digit Decimal).

Corruption controls confirm the harness can fail: flipping the sign of the `theta/u'` term in the moving-CFN identity produces a nonzero numerator; replacing saturated offsets `2^{1-k}` by `2^{-k}` changes the partial sum from `31/8` to `31/16`; replacing `theta+NR+s` by `theta+NR+2s` changes the Gaussian mixed-derivative polynomial.

## 2. Replication summary (93 PASS / 0 FAIL)

| Section | Checks | Notable exact values / results |
|---|---|---|
| Constants and ratios | 10 | `gamma_2=51/121`; `B_L/A_L=17/(11 pi^2)`; `A_L(13),B_L(13),A_L(3),B_L(3)` to 14 digits; `c_*-0.058=1.738994e-4` |
| Moving-CFN and forced-CFN symbolic identities | 4 | zero numerator, 22/22 and 27/27 terms; forcing enters as `-eps/u'`; wrong-minus-actual gap `2 eps/u'` |
| Stationary quadratic / sharp `C_a` / nonlinear truncation | 5 | `a(lambda delta)-a(delta)=ell delta+Q delta^2` zero numerator; `10/3` vs old `4`; truncation `N=1..4` zero numerator |
| Sharp Abel lemma | 3 | 199 nontrivial deterministic rational trials; exact extremal equality `N=2..14`; ratio `1999/2000` of `2M/h` |
| Scalar classification and periodic example | 12 | partial sums alternate `0,1/4`; future-tail `(beta,gamma)` closed forms; 20-step x 5-delta exact coboundary; uniqueness drift `N|B'-B|` |
| Normalization/rescue | 6 | minimax radius `1/4`; 42-step x 5-delta exact rescue; `a_odd(0)=-1/4` only at odd steps |
| Saturated block-map model | 6 | orbit, offsets, partial sums `<4`, minimax `1` at offset `-1`, primitive, weighted bound `<4/h` |
| Gaussian model | 6 | symbolic mixed derivative `theta+NR+s`; fixed-`theta` orbit `B_L-2^{-(k+2)}`; minimax `1/8`, sums `<1/2`; residual `log10=23.7468` |
| `C_v` and frontier displays | 9 | `478/675 < 317/100`; `1+ln u=231.2585`; `-25.651` / `+59.121`; `23.3489`; `21.3388`; `k_*` displays |
| Barrier `h_min=1467` (`NUMERICAL`) | 2 | `S(1466)~[0.25007385,0.25010583]`, `S(1467)~[0.24993961,0.24997154]`; old `h=417` gives `~0.6603` |
| Dependency DAGs | 7 | 27 nodes/30 edges acyclic, no L10-to-mass-gap path, open roots closed; 37 nodes/35 edges acyclic, 12 ancestry paths, no forbidden path |
| Corrections to companion S1 | 3 | `p=3` mean `5/18`; `max|alpha|=5/18`; `max|b-mean|=5/18`; minimax radius `1/4`; gap `1/36`; 2-point radii `34/77, 2/5, 1/10` |
| Companion periodic-transfer core | 12 | ranks/nullities, resonance null vectors, isotropic nullities, invariant parabola, Jacobian, tuning orbit, phase model `C_a<=48` |
| Companion currency/boundary spot-checks | 8 | `M=20` difference, sharp-vs-inherited scope, `P_32 log10=59.222379`, estimator erratum, prefix `3/4`, margin peaks, split ratios, GF(2) |
| Corruption controls | 3 | all corrupted formulae rejected as designed |

## 3. Referee findings on companion reports

### 3.1 Periodic-transfer and invariant-curve companion: math PASS, artifact FAIL

The mathematical statements independently checked all pass (see row "Companion periodic-transfer core"): the cyclic-lift criterion, rank/nullspace examples, isotropic nullity `d+d(d+1)/2-2`, invariant parabola contraction, tuning frontier `|t|/2`, and nonautonomous phase model.

The artifact does not support its claimed summary. Its report states **54 PASS / 0 FAIL**, but the accompanying log records **PASS=49 FAIL=5**. The five failures are:

- three checks that expect `2/9` where the correct exact values are `5/18`:
  - `b=(0,1/3,1/2)` has mean `5/18`; centered primitive is `alpha=(0,-5/18,-2/9,0)` with `max|alpha|=5/18`;
  - `max_s |b_s-mean| = max(5/18, 1/18, 2/9) = 5/18`;
  - both `5/18 > 1/4` and the `1/36` mean-minimax gap remain true.
- three checks whose endpoint condition is algebraically miswritten: for midpoint `m=(a+b)/2`, radius `r=(b-a)/2`, the identity is `a+r=m` (and `b-r=m`), not `abs((a-r)-m)==0`. The two-point minimax claim itself is true for all three listed pairs.

**Verdict:** mathematical core PASS at abstract/model-class scope; report/verification integrity FAIL; correction required before acceptance. The two mentions of `2/9` in the report must become `5/18`, the three test expressions must be fixed, and the claimed pass count must match the regenerated log.

### 3.2 Currency/errata and scout companion: spot-checks PASS with one scope clarification

The arithmetic checked independently passes (`M=20` difference, `P_32` polylog factor, estimator erratum, margin peak, split ratios, GF(2) count). One scope clarification: the quoted exact difference `C_v^(32)-C_v^(20)=4(2^32-2^20)(C_r+4C_theta)` applies to the inherited `4[...]` constant; for the sharp constant `(16/9)[...]` the difference is `(16/9)(2^32-2^20)(C_r+2C_theta)`. The report's headline `M=20` currency is inherited conditional provenance from the cited prior row-sum route, not re-derived from source text here.

### 3.3 Boundary audit and accumulated-residual companions

Independent spot-checks confirm the finite-prefix minimax erratum (`3/4`, not `1/2`), the barrier bracket endpoints as conservative bounds, and the exact `p=3`/Gaussian/saturated constants. The accumulated-residual telescoping sign was re-derived by hand: with `delta_k=Psi(v_k)-Psi(v_{k+1})-1+e_k/A` and `Psi(v_0)=Psi(h)+N`, summing gives `Psi(v_N)-Psi(h)=+E_N/A-sum_{k<N} delta_k`; the printed `-E_N/A` sign and the replacement of `sum|e_k|` by `M_e` are indeed invalid for sign-changing residuals. The full 1000-step interval certificate and the complete analytic proofs of these companion reports were not independently re-run; their own logs report 23/0, 82/0, and 77/0 respectively.

### 3.4 Lanes without artifacts at the verification snapshot

At the time of replication, no report or check artifact existed for the direct-proof, adversarial-audit, or Lean formalization lanes; no verdict is issued on them. In particular no Lean claim is certified here: only test files were present, with no compiled core, axiom report, or `sorry` audit.

## 4. Limits and reproduction

- The replication confirms exact algebra and finite-model arithmetic only. It does not certify the analytic inequality bounds (`C_v` derivations, tail estimates, weighted-forcing comparisons), the conditional Smith/Balaban readings, or any actual 4D SU(2) Wilson statement.
- The two saturated models must be quoted with their own constants: block-map (`c_{2,k}=B_L-2^{1-k}`, minimax `1`, sums `<4`, averaged `4/h`) versus fixed-`theta` Gaussian (`c_{2,k}=B_L-2^{-(k+2)}`, minimax `1/8`, sums `<1/2`, averaged `1/(2h)`).
- Reproduce with pure Python 3 stdlib: `python3 referee_replication.py` (no file reads, deterministic); transcript in `referee_replication.log` ends `SUMMARY PASS=93 FAIL=0`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
