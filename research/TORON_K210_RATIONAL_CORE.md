# Kernel-checked rational core of the K=210 toron Ritz certificate

## Integrator card

- **Exact claims/labels.** (i) `PROVED` (Lean-kernel-checked finite rational/natural-number core, no `sorry`, no custom `axiom`, no `native_decide`): the exact scalar inequality chain of the K=210 degree-<=4 torus Ritz certificate at a=1, beta=1: delta bracket, 209 fixed-point exponential lower bounds, B_lb/delta_ub > 680.315562, Omega_allow(1) > 6.5225, and the all-beta threshold beta >= 883/10000 (X=22457/10000, X^3 * 883 >= 10^4, B_lb/delta_ub >= 1.002392 > 1), plus three representative per-eigenvalue alternating-Taylor/fixed-point provenance chains. (ii) `CERTIFIED` (machine-checkable replay): all 100 distinct certified rational inertia levels across the four exact S3 blocks (dims 51, 21, 69, 69; total 210), with n_neg >= cumulative multiplicity target for each level, and the sorted union of 210 certified upper bounds (lambda_0 < 3.2686687, lambda_1 < 4.8049669 with multiplicity 5, lambda_209 < 22.5118209). (iii) `AUDIT` (statement fidelity): every kernel-checked constant mapped to its seed value; no numerical erratum found; scope boundaries named explicitly.
- **Scope.** Reduced constant-mode local-chart torus Ritz model only, a=1, beta=1 certificates transferred by the stated exact scaling identity. The Lean kernel contains only finite rational/integer arithmetic. Analytic steps (alternating Taylor remainder theorem, Courant-Fischer/min-max Ritz trace bound, scaling H_cl(beta)=beta^{-1/3} H_cl(1), Wishart moment/block construction) are stated as explicit lemmas and are not formalized in Lean. Compact-quotient transfer below beta=0.21, actual 4D SU(2) Wilson (B^0)/(B_tun)/E, flux-sector transfer, mass gap: `OPEN`.
- **Constants.** delta_ub = 12186530110171831296174702593 / 99825961521440350935105247641600; 122077/10^9 < delta_ub < 122078/10^9; B_lb/delta_ub = 680.315562104... > 680.315562; exp(6.5225) <= 680.276953628489 (Taylor upper bound) < 680.315562104; beta threshold 883/10000, X=22457/10000; X1=10001/10000; Q=10^50; denominator DEN=10^7; fixed-point exponent counts at beta=1: k=3 for 27 eigenvalues, k=4 for 161, k=5 for 21.
- **Files.** `REPORT.md`; `earlier report.lean` -> `lean.log` (kernel-checked, 23 declarations, axiom audit); `build_cert.py` -> `build_cert.log`, `cert_data.json`, `inertia_cert.json`; `gen_lean.py`; `check_inertia.py` -> `check_inertia.log` (100/100 rows replayed, corruption tests reject); `checks.py` -> `checks.log` (scalar chain, fidelity, false-claim rejection, Lean token/axiom audit); `CLAIM.md`.
- **One-line public summary.** The complete rational inequality and Sylvester-inertia core behind the K=210 toron Ritz bound is machine-checked in Lean and by an independent certificate replay, with an explicit audit of axioms and scope.
- **Opening exploited.** Certified K=210 even S3-block exact rational inertia levels and fixed-point Taylor certificate (B_lb/delta_ub=680.315562, Omega>6.5225, beta>=883/10000), together with the K=210/K=238 SO(2)-weight cluster certificates and the Init-only Lean rational-certificate pattern.
- **Ledger item moved.** Campaign C03 item C03-L1 (rigorous Ritz/interval certification K>=210, degree<=4, exact rational inertia/Sylvester certificates): formalization/reproducibility sub-target closed by a kernel-checked rational core and full machine-checkable inertia certificate, with statement-fidelity audit. No other campaign item is claimed.

---

## 1. What is kernel-checked in Lean

`earlier report.lean` imports only `Init`, uses no Mathlib, no `sorry`, no custom `axiom`, and no `native_decide`. It contains four groups of pure rational/natural-number theorems; `lean.log` prints the axiom dependencies of all 23 declarations.

1. **Delta bracket (3 theorems; axioms `[propext, Classical.choice, Quot.sound]`).** Let c=1/8192, deltaP = c + c^2/2 + c^3/6 + c^4/24 + c^5/120 + c^6/720, deltaT = (c^7/5040)/(1-c/8). Then
   `122077/10^9 < deltaP`, `deltaP + deltaT < 122078/10^9`, and `deltaP + deltaT = deltaUb` with the explicit reduced fraction `deltaUbNum/deltaUbDen = 12186530110171831296174702593 / 99825961521440350935105247641600`.
   Here delta = exp(1/8192)-1; deltaP is the partial sum and deltaT the geometric Taylor tail bound valid because 0<c<1.
2. **Beta=1 aggregate bound and Omega (3 theorems; axiom-free).** `LEigen1` lists the 209 exact 50-digit fixed-point integers L_j for the 209 certified upper bounds above the global minimum at X1=10001/10000. The kernel proves `LEigen1.sum = 8305140221687620881675128251003132642085757278810`, then proves both
   `680315562 * deltaUbNum * Q < sumL1 * deltaUbDen * 10^6` (so B_lb/delta_ub > 680.315562, exact floor 680315562), and
   `680276953628489 * deltaUbNum * Q < sumL1 * deltaUbDen * 10^12` (ratio > 680.276953628489).
   Separately it proves `expUbNum * 10^12 < 680276953628489 * expUbDen`, where `expUbNum/expUbDen = (TaylorUpper(2609/3200, N=12))^8 = 680.2769536284889...` is the exact rational Taylor upper bound for exp(65225/10000) = exp(6.5225). Consequently log(B_lb/delta_ub) > 6.5225.
3. **All-beta threshold (3 theorems; axiom-free).** The kernel proves `10000^4 <= 22457^3 * 883` (X2^3 >= 1/beta at beta=883/10000), `LEigen2.sum = 12237003420502055514204823877320138506578938193`, and `deltaUbNum * Q < sumL2 * deltaUbDen` (B_lb/delta_ub = 1.002392194... > 1). With the exact scaling lemma this certifies (B^0) failure for every beta >= 883/10000 in the local-chart constant-mode model (exact ratio 1.002394136; coarse-bracket ratio 1.002392194 > 1).
4. **Per-eigenvalue provenance spot checks (11 theorems; axiom-free).** For the ground bound 32686687/10^7, the 5-fold bound 48049669/10^7, and the largest bound 225118209/10^7, the kernel proves that the explicit exact 101-term odd alternating Taylor partial sum at z (with y=X1*num/10^7 = 2^k z, 0<z<=1) is at least the fixed-point L0/Q, and checks every floor-squaring step L_{j} * Q <= L_{j-1}^2. These three chains terminate at 49-, 48-, and 41-digit integers matching `LEigen1` (for the latter two) and the independent recomputation (for the ground bound).

The axiom audit shows: `delta_lower`, `delta_upper`, `delta_exact_eq` depend only on `propext, Classical.choice, Quot.sound`; all other 20 declarations depend on no axioms. No declaration mentions `sorryAx`, `native_decide`, or any custom axiom.

## 2. Machine-checkable inertia certificate and full 209-bound replay

`build_cert.py` (pure Python 3 stdlib, exact `Fraction` arithmetic, no floating point in any certified inequality) consumes the read-only exact integer S3 blocks (S,H, DS=8^10, DH=4*8^10) and replay-verifies every level in the seed rational inertia table:

- Dimensions: triv 51 + sign 21 + s11 69 + s22 69 = 210; 36 + 14 + 25 + 25 = 100 distinct certified levels; multiplicities sum to 210.
- For each level mu=num/10^7 and each block of dimension n, exact symmetric congruence elimination (symmetric permutations and, when a diagonal is zero with nonzero off-diagonal, a congruence row/column addition; then Schur complement) gives n_neg(A) and n_pos(A) with A = 10^7*DS*H - mu*DH*S. All 100 rows satisfy n_neg >= cumulative target multiplicity and n_neg + n_pos = n. `inertia_cert.json` records block, dimension, mu, multiplicity, cumulative target, n_neg, n_pos, slack, and a SHA-256 hash of the pivot-sign trace.
- `check_inertia.py` independently replays all 100 rows from the exact blocks: 100/100 PASS. Corruption sensitivity: decreasing mu by 10 (ground triv, target 1), by 10 (triv 48049669, target 2), by 1000, and by 5000 (s11) changes n_neg below target and is rejected (the certificate has slack at most 2 units of 10^-7, so the razor-thin levels really test the inertia direction).
- The sorted union of 210 certified upper bounds reproduces the seed values to every printed digit: lambda_0 < 3.2686687; lambda_1 < 4.8049669 with multiplicity 5; lambda_209 < 22.5118209. The 209 bounds used in B are all bounds except the global minimum index 0, matching the seed fixed-point computation.
- `build_cert.py` separately re-derives all 209 fixed-point integers for beta=1 and for beta=883/10000 (an independent summation-order implementation agrees on the first five), checks the exact ratio B_lb/delta_ub = 680.315562104... (floor of 10^6*ratio is 680315562), checks B_lb/delta_ub = 1.002394136... > 1 at the threshold (and the coarse-bracket bound 1.002392194 > 1), and verifies the exact identity `(TaylorUpper(2609/3200,12))^8 = expUbNum/expUbDen`.

## 3. Statement-fidelity audit

| Kernel/certificate statement | Seed source | Fidelity verdict |
|---|---|---|
| deltaP+deltaT = deltaUb; 122077/10^9 < deltaP; deltaP+deltaT < 122078/10^9 | exact delta bracket used for delta_ub | MATCH (exact fraction; coarse bound 680.314243 is weaker than exact 680.315562) |
| 100 levels, dims 51/21/69/69, 210 bounds, mu denominator 10^7 | certified K=210 rational inertia table | MATCH (100/100 rows replay; multipliers sum 210) |
| lambda_0 < 3.2686687; 5-fold lambda_1 < 4.8049669; lambda_209 < 22.5118209 | certified K=210 spectrum table | MATCH (exact sorted bounds) |
| sum L_j / Q / delta_ub > 680.315562 | beta=1 fixed-point certificate | MATCH (exact value 680.315562104..., floor 680315562) |
| exp(6.5225) < 680.276953628489 < ratio, hence Omega_allow(1) > 6.5225 | Omega lower bound | MATCH (exact rational upper bound; strict margins) |
| X2=22457/10000, X2^3 >= 1/beta, B_lb/delta_ub > 1 at beta=883/10000 | all-beta transfer certificate | MATCH (exact ratio 1.002394136; coarse 1.002392194) |
| 27 k=3, 161 k=4, 21 k=5 squarings | fixed-point exponent split | MATCH (recomputed) |

**Audit notes.** (1) The seed printed ratio 680.315562 is the value using the exact Taylor delta_ub; using the rounded coarse bracket delta_ub < 122078/10^9 yields only 680.314243, still strictly above 680.314. The Lean core uses the exact Taylor fraction and certifies the printed constant. (2) The Omega certificate needs an upper bound on exp(6.5225), not merely the numeric float; the exact rational bound 680.276953628489 closes that step and is itself verified by exact Taylor arithmetic. (3) The Taylor lower bound depends on truncating at n=101 (odd, last term negative), which is a lower bound for exp(-z) on 0<z<=1; squaring preserves the direction after floor division. These analytic facts are stated in `build_cert.py` and are not Lean theorems. (4) No seed constant was changed and no numerical erratum was found.

## 4. Scope boundaries (explicit)

- **Proved here / kernel-checked:** the finite rational inequality chain and the exact rational congruence-inertia certificate in the reduced constant-mode local-chart model (a=1, beta=1; scaling transfer noted below).
- **Analytic lemmas invoked but not formalized in Lean:** alternating Taylor remainder bounds; the Rayleigh-Ritz/min-max trace inequality theta(H) >= e^{-Omega} B_K(beta) and the exact scaling H_cl(beta)=beta^{-1/3} H_cl(1), a(beta)=beta^{2/3} a_0; the Wishart moment recursion and S3 block decomposition that produce the exact integer matrices S,H. The latter two are consumed as read-only seed exact data with structural symmetry/dimension checks here; independent clean-room re-derivation is a separate lane.
- **OPEN:** analytic transfer from the flat chart to the compact quotient (especially beta in [0.092,0.21)); actual 4D SU(2) Wilson (B^0)/(B_tun)/E; flux/twist sector transfer; nonperturbative one-loop determinants; mass gap; all Clay-level statements.

## 5. Reproducibility

Pure Python 3 standard library plus pin `leanprover/lean4:v4.37.0-rc2` with Init only. Commands: `python3 build_cert.py` (about 65 s, writes `build_cert.log`, `cert_data.json`, `inertia_cert.json`); `python3 gen_lean.py` (writes `earlier report.lean`); compile the Lean file with the pinned `lean` binary (writes the 23-line axiom audit `lean.log`); `python3 check_inertia.py` (100/100 rows plus corruption tests); `python3 checks.py` (scalar chain, statement fidelity, corruption false-claim rejection, Lean token/axiom audit). No network, no third-party Python packages, no files outside the lane written.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
