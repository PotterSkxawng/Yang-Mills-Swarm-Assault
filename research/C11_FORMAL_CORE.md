# C11 Formalization/Reproducibility 1: machine-checked finite, rational, and algebraic core for O4c/LOC2, c2_infinity = B_L, and B_eff

## Integrator card

- **Exact claims and labels (scope-tagged):**
  1. **Wick census (C11-L3 finite core), PROVED.** Perfect-matching counts on 2, 4, 6 labelled fluctuation legs are 1, 3, 15; the five channels give 23 pairings; the ordered product-rule monomial count is 463 = 4 + 27 + 9 + 48 + 375; the Wick-weighted count is 271 = 4 + 27 + (1/2)(9) + 48 + (1/2)(375); the vvCCC six-leg channel splits into 9 one-cross + 6 three-cross matchings; the sharp row-sum coefficients are 15 for z_2 and 30 for F_2 (1 + 3 + 1/2 + 3 + 15/2 = 15). Kernel Lean (17 audited declarations, zero axioms) plus independent Python enumeration.
  2. **Fixed-rate tree exponent p0 = 24 (C11-L3), PROVED witness.** C(16,6) = 8008, 8008^4 = 4,112,408,592,388,096 > 41^6 = 4,750,104,241, so the fixed-rate exponent 6 is false at D = 10; p0 = 24 is the sharp power. Lean checks the arithmetic witness; the general exponent proof is the seed's combinatorial argument.
  3. **Truncated-Laurent scheme covariance (C11-L4 algebra), PROVED.** For T(u) = u - A - B/u - C/u^2 - D/u^3 - E/u^4 and v = phi(u) = u + c0 + c1/u + c2/u^2 + c3/u^3, conjugation T' = phi o T o phi^{-1} gives A' = A, B' = B, C' = C + B*c0 - A*c1 through orders v^{0}, v^{-1}, v^{-2}, v^{-3}; D is not invariant, with exact symbolic difference D' - D = 2*C*c0 + B*c0^2 - 2*A*c2 - 2*A*c0*c1 - A^2*c1. Exact multivariate polynomial certificate over Z[A,B,C,D,E,c0,c1,c2,c3] (scheme_cert.py, 9 PASS / 0 FAIL) plus 3-tuple rational spot checks in checks.py. Scope: formal Laurent coefficients at infinity only; no complex-B holomorphy or print-lock claim.
  4. **Total-contraction finite core (C11-L4), PROVED (paper proof; exact finite instances checked).** For Delta_{j+1} <= (1 - c_j) Delta_j with c_j in [0,1], P_j = prod_{l<j}(1 - c_l), u_j > 0: |Delta_j| <= P_j |Delta_0|, hence |sum_{j<N} Delta_j/u_j| <= |Delta_0| sum_{j<N} P_j/u_j, and for J <= N, sum_{j<N} P_j/u_j <= sum_{j<J} 1/u_j + P_J sum_{j<N} 1/u_j. With u_j = h + A_L(N-j), this yields the exact corollary: sum c_j = infinity implies (1/log N) sum_{j<N} P_j/u_j -> 0, giving history-independent log slope. The general proof is given in this report; exact rational instances (N = 40, J in {0,1,7,20,40}) pass in checks.py. It is not yet Lean-formalized because the general ordered-field/Finset proof needs Mathlib, whose prebuilt cache was absent at run time.
  5. **Affine tail model and free B_eff (C11-L4 rational model class), PROVED / COUNTEREXAMPLE in the stated affine class only.** R_{j+1} = lam R_j + mu has fixed point R_* = mu/(1 - lam) and closed form R_j = R_* + lam^j (R_0 - R_*). The rational witness lam = 1/2, mu = 1/50, ell = 5/8 gives R_* = 1/25, ell R_* = 1/40, B_eff = 1/8 (B_0 = 1/10) or 9/40 (B_0 = 1/5), straddling the certified bracket 1/8 < 149/1000 < B_L(13) < 3/20 < 9/40. Exact residual: c2(V_inf) - B_L = (c0 - B_L) + L(V_inf) + Q(V_inf^2). Lean checks the rational equalities and straddle inequalities; checks.py certifies the B_L(13) bracket by rational interval arithmetic. Not a 4D SU(2) Wilson counterexample and does not assert actual-Wilson B_eff.
  6. **Exact constants and exponent arithmetic (C11-L4), PROVED arithmetic / NUMERICAL certified enclosures.** gamma_2 = 51/121 exactly; rational parts (11/3)^2 * (51/121) = 17/3 (c_G^2 gamma_2 = c_*) and (11/3)*(51/121) = 17/11 (c_G gamma_2 = B_L/A_L); rational interval enclosures reproduce c_G = 0.371511006688571..., c_* = 0.058173899443211..., A_L(3) = 0.408146557323525, B_L(3) = 0.063910560808055, A_L(13) = 0.952906917895741, B_L(13) = 0.149213105997897, and separation of c_* from 0.058; M(a) = 4a + 8 gives M(6) = 32 and M(3) = 20. Lean checks the rational identities and 32/20/24 arithmetic.
- **Explicit non-claims (remain OPEN):** actual 4D SU(2) Wilson (O4c)/(LOC2*) and print-level readings (W),(H),(A),(TL),(B5'); complex-B holomorphy and line-level print lock (C11-L2); actual-Wilson c2_infinity = B_L, history independence, and B_eff = B_L or B_eff <= B_L (C11-L4 analytic roots); infinite-dimensional tail obstruction formalization; Balaban Gaussian-determinant B_eff computation (C11-L6); mass gap, existence, or Clay claim. No finite, rational, model-class, or conditional result here is presented as a 4D Wilson proof.
- **Scope:** finite combinatorics, exact rational/algebraic identities, exact truncated-Laurent calculus, affine-tail model class, and elementary finite-sum analysis extracted from the C11 seed reports. No analytic estimate, no actual-Wilson uniformity, no Clay-level result.
- **Constants:** c_G = 11/(3*pi^2); c_* = 17/(3*pi^4); gamma_2 = 51/121; B_L/A_L = 17/(11*pi^2); A_L(3), B_L(3), A_L(13), B_L(13) as bracketed above; row-sum coefficients 15 and 30; p0 = 24; M(6) = 32, M(3) = 20; rational witness 1/25, 1/40, 1/8, 9/40; D' - D polynomial above.
- **Files:** `FormalCore.lean`, `scheme_cert.py`, `checks.py`, `lean_build.log`, `scheme_cert.log`, `checks.log`, plus this report. Public copies: `research/earlier report.md`, `lean/YM/C11FormalCore.lean`, `research/earlier report.py`, `research/earlier report.py`.
- **One-line public summary:** exact machine-checked Wick census, scheme covariance, affine-tail straddle, total-contraction core, and certified constants for the C11 renormalization chain, with no claim on the open actual-Wilson analytic roots.
- **Opening exploited:** the C16 consolidated synthesis (23-pairing/N_b bounds, c2_infinity = B_L conditional chain, history-independence weighted calculus, exact scheme covariance and free-B_eff models), together with the sharp fixed-rate exponent, row-sum, single-plaquette, M = 20 exponent-transfer, affine-tail, and monotone-forcing-frontier follow-up reports.
- **Ledger item moved:** C11-L3 (finite combinatorial core and p0 = 24 arithmetic witness: OPEN -> PROVED/machine-checked); C11-L4 (rational/algebraic core: scheme covariance, total-contraction finite core, affine-tail residual and rational straddle, exact constants: OPEN -> rational core PROVED/machine-checked; actual-Wilson c2_infinity = B_L, history independence, B_eff = B_L remain OPEN). C11-L1 and C11-L2 received a statement-fidelity audit only (no formal analytic claim).

## 1. Opening exploited -> result -> ledger status change

| Ledger item | Seed opening exploited | Result delivered here | Status change |
|---|---|---|---|
| C11-L3 | 23 pairings (1+3+1+3+15), 463 monomials (4+27+9+48+375), Wick-weighted 271, vvCCC 9+6 split, sharp row-sum 15D and 30D, fixed-rate exponent p0 = 24 vs 6 | Kernel Lean checks matching counts 1, 3, 15, the 9+6 split, 23, 463, doubled weighted 542 (= 2*271), doubled row-sum 30 (= 2*15) and 60 (= 2*30), and the D = 10 witness 8008^4 > 41^6; independent Python enumeration and exact interval constants agree | OPEN -> PROVED in the finite/combinatorial scope; machine-checked |
| C11-L4 | Scheme covariance B' = B, C' = C + B*c0 - A*c1 (and C' erratum); total-contraction criterion; affine-tail residual B_eff - B_L = (c2^0 - B_L) + L(V_inf) + Q(V_inf); rational straddle witness; constants gamma_2, c_G, c_*, B_L/A_L | Symbolic polynomial certificate for B' = B and C' = C + B*c0 - A*c1, with exact D' - D non-invariance; elementary proof of the telescoping/product bound and split bound for history-independent weighted sums; Lean-checked rational witness R_* = 1/25, ell R_* = 1/40, B_eff = 1/8 or 9/40 with straddle inequalities; exact residual identity in the quadratic localized coefficient; certified B_L(13) bracket and constants | OPEN -> rational/algebraic core PROVED and machine-checked; actual-Wilson equality/sign/history roots remain OPEN |
| C11-L1, C11-L2 | Printed-readings status of (O4c)/(LOC2*) and complex-B holomorphy | Statement-fidelity audit only: no Lean/certificate theorem asserts the analytic or print-level claims; exact formalized statements and their limits tabulated in §7 | No change; OPEN |

No sibling C11 claim existed when this lane was claimed; this is the assigned Formalization/Reproducibility 1 lane.

## 2. Machine-checked Lean core (`FormalCore.lean`)

The workspace Mathlib cache (`.lake`) was absent at run time; `lake env lean` attempted to materialize dependencies from scratch without prebuilt oleans, so the final file is deliberately self-contained core Lean 4 (toolchain `leanprover/lean4:v4.37.0-rc2`), imports nothing, uses no `sorry` and no `native_decide`. It compiles with `lean FormalCore.lean` (exit code 0). The audit `#print axioms` prints, for every one of the 17 theorem declarations below, `does not depend on any axioms`:

Wick census:
- `FormalCore.Wick.count_2`, `count_4`, `count_6`: perfect-matching counts of 2, 4, 6 labelled legs are 1, 3, 15.
- `FormalCore.Wick.six_legs_split`: six-leg matchings split into 9 one-cross (1 + 5 legs across two cubic vertices of 3 legs each) and 6 three-cross, summing to 15.
- `FormalCore.Wick.pairings_sum`: 1 + 3 + 1 + 3 + 15 = 23.
- `FormalCore.Wick.monomials_sum`, `monomials_channels`: 1*2^2 + 3*3^2 + 1*3^2 + 3*4^2 + 15*5^2 = 463 and 4 + 27 + 9 + 48 + 375 = 463.
- `FormalCore.Wick.weighted_monomials_doubled`: 2*(4 + 27 + 48) + 9 + 375 = 542, i.e. the Wick-weighted count 4 + 27 + (1/2)*9 + 48 + (1/2)*375 = 271.
- `FormalCore.Wick.row_sum_z2_coeff_doubled`, `row_sum_F2_coeff_doubled`: 2*1 + 2*3 + 1 + 2*3 + 15 = 30, i.e. 1 + 3 + 1/2 + 3 + 15/2 = 15 for z_2, and doubled again 60 for 30 for F_2.
- `FormalCore.Wick.p0_six_exponent_false`, `p0_witness_values`: 8008^4 = 4,112,408,592,388,096 > 41^6 = 4,750,104,241.

Rational witness and straddle:
- `FormalCore.Witness.witness_Rstar`: (1/50)/(1/2) = 1/25 (exact positive-denominator rational equality).
- `FormalCore.Witness.witness_feedback`: (5/8)*(1/25) = 1/40.
- `FormalCore.Witness.witness_B0_low`, `witness_B0_high`: 1/10 + 1/40 = 1/8 and 1/5 + 1/40 = 9/40.
- `FormalCore.Witness.witness_straddle`: 1/8 < 149/1000 and 3/20 < 9/40.

Constants and exponent transfer:
- `FormalCore.Constants.cG_sq_gamma2_rational`: (11*11*51)*3 = 17*(3*3*121), i.e. (11/3)^2 * (51/121) = 17/3.
- `FormalCore.Constants.cG_mul_gamma2_rational`: (11*51)*11 = 17*(3*121), i.e. (11/3)*(51/121) = 17/11.
- `FormalCore.Constants.exponent_transfer`: 4*6 + 2 + 6 = 32, 4*3 + 2 + 6 = 20, 4*6 = 24.

Axiom and hygiene audit: `lean_build.log` shows 17 lines of the form `'<name>' does not depend on any axioms` and `EXIT=0`; there are no `sorry` occurrences in the source, no `axiom` declarations, and no `native_decide` (the only decision procedures used are kernel-checked `decide` on finite Nat/List computations). Statements are exact positive-denominator equalities or order inequalities over Nat-represented rationals, so no hidden real-analysis or choice assumptions enter.

## 3. Symbolic scheme covariance certificate (`scheme_cert.py`)

Set X = 1/u. Then X*T(u) = hT(X) = 1 - A X - B X^2 - C X^3 - D X^4 - E X^5 and X*phi(u) = g(X) = 1 + c0 X + c1 X^2 + c2 X^3 + c3 X^4. In the ring of truncated power series modulo X^7 with coefficients in Z[A,B,C,D,E,c0,c1,c2,c3] (multivariate polynomials stored as exact integer-coefficient dictionaries), the script checks:
- hT * hT^{-1} = 1 and g * g^{-1} = 1 mod X^7.
- P = X*phi(T(u)) = hT + c0 X + c1 X^2 hT^{-1} + c2 X^3 hT^{-2} + c3 X^4 hT^{-3}.
- Q = X*T'(phi(u)) = g - A X - B' X^2 g^{-1} - C' X^3 g^{-2} - D' X^4 g^{-3} - E' X^5 g^{-4}.
- With B' = B and C' = C + B*c0 - A*c1: P[0] = Q[0] = 1; P[1] = Q[1] = c0 - A (A' = A); P[2] = Q[2] = c1 - B (B' = B); P[3] = Q[3] = c2 - C + A*c1.
- Uniqueness: coefficient comparison in orders v^{-1}, v^{-2} gives B' = B and C' = C + B*c0 - A*c1 exactly (no other solution).
- Non-invariance of D: P[4] != Q[4] when D' = D; the unique D' matching order X^4 satisfies D' - D = 2*C*c0 + B*c0^2 - 2*A*c2 - 2*A*c0*c1 - A^2*c1, which is nonzero as a polynomial. At the rational tuple (A,B,C,D,E; c0,c1,c2,c3) = (7,11,19,13,17; 2,-3,5,-7) this gives B' = 11, C' = 62, D' = 294 != 13.

Running `python3 scheme_cert.py`: `SUMMARY PASS=9 FAIL=0 TOTAL=9`. The same identity is spot-checked via explicit rational truncated-Laurent arithmetic on three tuples in `checks.py` section D (including P[4] != Q[4] at the test tuple). This confirms the algebraic covariance and the C' erratum (C' = C + B*c0 - A*c1, not the older displayed formula), and that D is not a scheme invariant at this order.

## 4. Total-contraction finite core (proof and checks)

**Proposition (product bound).** Let c_j in [0,1], P_j = prod_{l<j}(1 - c_l), P_0 = 1. If |Delta_{j+1}| <= (1 - c_j) |Delta_j| for all j then |Delta_j| <= P_j |Delta_0| for all j.
*Proof.* Induction: |Delta_0| = P_0 |Delta_0|; |Delta_{j+1}| <= (1 - c_j) P_j |Delta_0| = P_{j+1} |Delta_0| because 1 - c_j >= 0.

**Proposition (weighted bound and split).** Let u_j > 0. Then
|sum_{j<N} Delta_j/u_j| <= |Delta_0| sum_{j<N} P_j/u_j, and for J <= N:
sum_{j<N} P_j/u_j <= sum_{j<J} 1/u_j + P_J sum_{j<N} 1/u_j.
*Proof.* Triangle inequality and the product bound give the first display. For the split, factors in [0,1] give P_j <= 1 for j < J and P_j <= P_J for j >= J (since P_j = P_J prod_{J<=l<j}(1 - c_l)), and positivity of u_j gives the second display.

**Corollary (sharp total contraction).** Let u_j = h + A_L(N - j) with h, A_L > 0, and c_j in [0,1] with sum_j c_j = infinity. Then (1/log N) sum_{j<N} P_j/u_j -> 0 as N -> infinity. Indeed P_j decreases to P_inf >= 0 and sum c_j = infinity forces P_inf = 0. For fixed J and N > J: sum_{j<N} P_j/u_j <= J/(h + A_L(N-J)) + P_J sum_{j<N} 1/(h + A_L(N-j)) <= O(J/N) + P_J (1/A_L)(log N + O_h(1)). Divide by log N, let N -> infinity, then let J -> infinity using P_J -> 0. Consequently for two tails with Delta_j = c2(R_j) - c2(R'_j) and |Delta_{j+1}| <= (1 - c_j)|Delta_j|, the weighted averages differ by o(log N): the log-slope coefficient is history-independent without any rate assumption, exactly the total-contraction divergence criterion of the seed report.

The exact rational finite checks (N = 40, c_j = 1/(j+10), Delta_0 = 1, Delta_{j+1} = (1 - c_j)Delta_j, h = 3, A_L = 1/2) verify the product bound, the weighted bound, and the split bound at J in {0,1,7,20,39,40} in `checks.py` section E (`PASS`). The general proof above is elementary; Lean formalization of it awaits a Mathlib (ordered field/Finset) environment.

## 5. Affine tail model, rational straddle, and exact residual

For R_{j+1} = lam R_j + mu with 1 - lam != 0, R_* = mu/(1 - lam) satisfies lam R_* + mu = R_*, and induction gives R_j = R_* + lam^j (R_0 - R_*). For c2(V) = c0 + L V + Q V^2, at V_inf = (1 - lam)^{-1} mu + terms vanishing when R_0 tends to zero, the exact identity c2(V_inf) - B_L = (c0 - B_L) + L V_inf + Q V_inf^2 holds verbatim.

Rational witness: lam = 1/2, mu = 1/50, ell = 5/8 gives R_* = 1/25, ell R_* = 1/40, and B_eff = B_0 + ell R_* equals 1/8 for B_0 = 1/10 and 9/40 for B_0 = 1/5. The certified bracket 149/1000 < B_L(13) < 3/20 then gives 1/8 < B_L(13) < 9/40, so the same structural/Wick/contraction/analyticity data realize both signs of B_eff - B_L when B_0 is free. This is a counterexample to any structural implication from those axioms to B_eff <= B_L or B_eff = B_L in the stated affine model class; it is not a 4D SU(2) Wilson counterexample. Everything rational is Lean-checked (section 2) and Python-checked (sections F, A); the B_L(13) bracket is a certified rational-interval computation in `checks.py` section A.

## 6. Exact constants and certified interval enclosures

Using exact rational interval arithmetic (Machin pi, atanh series for log 3 and log 13 = 3 log 2 + 2 atanh(5/21), 90 terms), `checks.py` section A certifies the brackets around:
c_G = 11/(3*pi^2) = 0.371511006688571..., c_* = 17/(3*pi^4) = 0.058173899443211...,
A_L(3) = 0.408146557323525..., B_L(3) = 0.063910560808055...,
A_L(13) = 0.952906917895741..., B_L(13) = 0.149213105997897...,
149/1000 < B_L(13) < 3/20, B_L/A_L = 17/(11*pi^2), and c_* separated from 0.058.
Exact rational identities: gamma_2 = 51/121; c_G^2 gamma_2 = c_*; c_G gamma_2 = B_L/A_L = 17/(11*pi^2); (11/3)*(51/121) = 17/11. Exponent transfer: M(a) = 4a + 2 + 6 = 4a + 8 gives M(6) = 32 and M(3) = 20; the row-sum constant 15 lowers the finite-torus exponent from 32 to 20. Tree exponent: C(16,6)^4 = 4112408592388096 exceeds 41^6 = 4750104241 at D = 10, the Lean-checked witness that p0 = 6 fails at fixed rate and p0 = 24 is the sharp power. Final `checks.py` result: `SUMMARY PASS=47 FAIL=0 TOTAL=47`.

## 7. Statement fidelity, axioms, and what is not proved

| Claim / seed wording | Formalized or certified here | Scope / audit verdict |
|---|---|---|
| 23 pairings, 463 monomials, 271 weighted, 9+6 vvCCC split, row-sum 15D/30D | Lean kernel theorems + Python enumeration | PROVED; exactly matches seed wording and denominator clearing |
| p0 = 24 sharp at fixed rate; p0 = 6 false | Lean arithmetic witness at D = 10 + Python comb/ratio checks | PROVED for the stated finite witness and arithmetic; general tree-sum proof remains the seed's pen argument, not re-formalized |
| Scheme covariance B' = B, C' = C + B*c0 - A*c1; C' erratum; D changes | Exact symbolic polynomial certificate + rational spot checks | PROVED in formal Laurent calculus; A' = A and leading shift also checked. Does not address complex-B holomorphy (C11-L2 OPEN) |
| Total contraction finite core and sharp divergence criterion | Paper proof in §4 + exact rational finite checks | PROVED for finite bound and corollary; general Lean formalization not completed (Mathlib cache absent at run time) |
| Affine-tail fixed point, closed orbit, rational straddle, residual split | Lean Nat-rational checks + Python exact checks + certified B_L(13) bracket | PROVED algebra; COUNTEREXAMPLE only in the stated affine model class; not a Wilson counterexample |
| Exact constants c_G, c_*, gamma_2, B_L/A_L, A_L(L), B_L(L), M(a) | Lean rational identities + certified rational interval enclosures | PROVED arithmetic and NUMERICAL interval certification; brackets are exact rational enclosures, not floating-point approximations |
| Actual-Wilson (O4c)/(LOC2*) with (W),(H),(A),(TL) | Nothing formalized; audited as analytic/conditional reading only | OPEN; no Lean theorem or certificate here asserts it |
| Actual-Wilson c2_infinity = B_L, history independence, B_eff = B_L or <= B_L | Only the rational/algebraic cores listed above | OPEN; no formal or certified theorem here asserts actual-Wilson equality, sign, or limit |
| Balaban Gaussian-determinant B_eff (C11-L6); infinite-dimensional cascade obstructions; mass gap | Not addressed here | OPEN / untouched |

Axiom audit summary: `FormalCore.lean` compiles with zero `sorry` and zero `native_decide`; every audited declaration reports `does not depend on any axioms`; `scheme_cert.py` and `checks.py` use exact integer/Fraction arithmetic only, with deterministic loops and no network or file reads. The formalized statements are strictly weaker than the open actual-Wilson analytic targets and are labeled accordingly throughout.

## 8. Reproducibility

From the working directory containing the files:
- `lean FormalCore.lean` (toolchain `leanprover/lean4:v4.37.0-rc2`): exit 0; `lean_build.log` shows all 17 `#print axioms` lines with "does not depend on any axioms".
- `python3 scheme_cert.py`: `SUMMARY PASS=9 FAIL=0 TOTAL=9` (`scheme_cert.log`).
- `python3 checks.py`: `SUMMARY PASS=47 FAIL=0 TOTAL=47` (`checks.log`).

All three scripts are deterministic and pure standard library. No external sources were copied or used as proof inputs; credits for the seed results belong to the preceding campaign reports cited in the opening above.

**Final labels:** Wick census, p0 witness arithmetic, symbolic scheme covariance, rational witness/straddle, exact rational constants, and exponent arithmetic: PROVED (kernel Lean, exact symbolic certificate, or exact rational checks). Total-contraction finite core and sharp divergence corollary: PROVED (elementary proof in this report plus exact finite checks; Lean formalization of the general ordered-field version pending). Affine-tail free-B_eff straddle: PROVED and model-class COUNTEREXAMPLE only. Certified interval constants: exact rational-interval NUMERICAL enclosures. Actual 4D SU(2) Wilson O4c/LOC2, complex-B holomorphy, c2_infinity = B_L, actual history independence, B_eff = B_L or <= B_L, Balaban determinant B_eff, mass gap: OPEN.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
