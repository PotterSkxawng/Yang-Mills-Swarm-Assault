# Lean 4 rational core and exact certificate for corrected exterior-tau phase bounds and BP_loc constants

## Summary card

- **Exact claims and labels:**
  1. **PROVED (Lean 4 kernel-checked, `import Init`/`Rat` only, no Mathlib, zero `sorry`/new `axiom`, standard kernel axioms only):** a 479-line pure-core Lean 4 file machine-checks 29 audited declarations (plus helper lemmas) for the corrected exterior-`tau` phase-selection and `BP_loc` rational core:
     - exterior-posterior moment `rhoTerms ts = (sum (wp-wm)^2/(wp+wm)) / (sum (wp+wm))`; general nonnegativity and ceiling `0 <= rho <= 1` (`rhoTerms_nonneg`, `rhoTerms_le_one`);
     - `K=1` degeneracy `rho1_eq : rho_1(m) = m^2`, `rho1_degenerate : m^2 * rho_1 = m^4`, `rho1_half = 1/4`, rate `15/16`;
     - `K=2` exact law `rho2_eq : rho_2(m) = 2 m^2/(1+m^2)`, `rho2_half = 2/5`, `rho2_le_one`, strict `rho2_gt_m2` and `rho2_general_exceeds_m4 : 0<m<1 -> m^4 < m^2 rho_2(m)`, exact witness `witness_half : (1/2)^2 rho_2(1/2) = 1/10`, `witness_half_gt_m4 : 1/10 > 1/16 = (1/2)^4`;
     - exact values `rho3_half = 29/56`, `rho4_half = 124/205`;
     - corrected per-mode ceiling `phase_norm_ceiling : 0<=m<=1 -> 0<=rho<=1 -> 1<=s -> m^(2s) rho <= m^2`;
     - corrected rate algebra `varpi_uniform_lower : 1 - m^2 <= 1 - m^2 rho` (`rho<=1`), `uniform_rate_half : 1 - (1/2)^2 = 3/4`, `varpi_rho2_half : 1 - (1/2)^2 rho_2(1/2) = 9/10`, `varpi_rho1_half = 15/16`, `valid_rate_lt_withdrawn : 9/10 < 15/16`;
     - real-class-function rate algebra `varpiGen_ge_uniform` for `varpiGen m Lam rho = 1 - m^2 Lam^2 rho` (`0<=Lam<=1`, `0<=rho<=1`); SU(2) bound arithmetic `su2_beta_rate_lower` and `su2_fund_n4_half : 1 - (1/2)^2 (1/2^5) = 127/128`; D8 counterexample arithmetic `d8_beta2_vs_lambda2 : 1/8 < 1/4`;
     - separator constants `forward_coeff_b2 = 9/16`, `forward_coeff_b4 = 225/256`, `forward_coeff_b8 = 3969/4096`, `split_coeff_half = 9/64`, `layered_capacity_L8_n2 = 9/16`.
  2. **PROVED (independent exact-rational certificate, pure Python 3 stdlib, 93 PASS / 0 FAIL):** three independent routes (grouped binomial formula, raw `2^K` enumeration via mixture probabilities, raw enumeration via explicit posterior `P(tau=+|obs)`) agree for `rho_K` at `m=1/2` and at `m=1/3,2/3,3/5,4/5`; reproduces `rho_1,rho_2,rho_3,rho_4,rho_6,rho_8 = 1/4, 2/5, 29/56, 124/205, 10942/14965, 7990648/9820033`; computes exact `rho_240(1/2)` with 34-decimal prefix `0.9999999999999998527245960457516558` and numerator/denominator digit counts `5577/5577`; reproduces witnesses `1/10, 29/224, 31/205, 5471/29930`; reproduces a raw 2D line-probe projection norm `1/10`; certifies ceiling/rate grid checks; rebuilds the D8 2D irrep and verifies exact matrix/group convolution images (`beta_2^2 = 1/8 < Lambda^2 = 1/4`); rejects 7 corruption tests.
  3. **COUNTEREXAMPLE (inherited erratum recorded and audited):** the inherited per-cube bound `||P_x phi||^2 <= m^4` and odd-`T` cancellation are false; exact witness `1/10 > 1/16` at `m=1/2, K=2`; `K=1` is degenerate (`m^2 rho_1 = m^4`); the corrected ceiling is `m^2`, the corrected sign-character rate is `1 - m^2` (`3/4` at `m=1/2`), the corrected class-function rate is `1 - m^2 beta_{n'}(g)^2`, with SU(2) bound `beta_{n'}^2 <= v/2^{n'+1}` giving `127/128` at `m=1/2, n'=4`.
  4. **OPEN (scope ceiling):** actual finite-`beta` 4D SU(2) Wilson `(H2)`, `(H2)_diag`, `(H1)` for all tori, `BP(n0,varpi)`, `BP_loc`, `(X_avg)`, `(BL)`, UV-wing witnesses, continuum, and mass gap remain `OPEN`; nothing here is an actual-Wilson theorem.
- **Scope:** exact rational/finite-algebraic formalization and an independent exact certificate for corrected phase-selection and `BP_loc`/separator constants in constrained layered models. The probabilistic measure construction, conditional-density derivation, L-squared projection identities, Peter-Weyl/representation-theory proofs, and actual-Wilson inputs are not formalized; only their exact rational/algebraic core is machine-checked.
- **Constants:** `rho_1 = m^2`; `rho_2 = 2m^2/(1+m^2)`; `rho_2(1/2)=2/5`; witness `1/10 > 1/16`; `rho_3(1/2)=29/56`; `rho_4(1/2)=124/205`; `rho_6(1/2)=10942/14965`; `rho_8(1/2)=7990648/9820033`; `rho_240(1/2)=0.9999999999999998527245960457516558...` (5577/5577 digit numerator/denominator); corrected ceiling `m^2`; uniform rate `1-m^2=3/4`; `K=2` rate `9/10`; degenerate `K=1` rate `15/16`; real-class rate `1 - m^2 Lam^2 rho` (`Lam<=1` lower bound `1-m^2`); SU(2) `beta_{n'}^2 <= v/2^{n'+1}`, `127/128` at `m=1/2, n'=4, v=1`; D8 `beta_2^2=1/8 < Lambda^2=1/4`; forward coefficients `9/16, 225/256, 3969/4096`; split `9/64`; layered `9/16` at `L0=8, n0=2`.
- **One-line public summary:** A Lean 4 pure-core formalization and an independent 93-check exact-rational certificate pin the corrected exterior-`tau` phase moment (`1/10 > 1/16` witness, `m^2` ceiling), the corrected `BP_loc`/SU(2) rates (`3/4`, `9/10`, `127/128`), a D8 convolution counterexample, and separator capacity constants, while explicitly keeping actual 4D SU(2) Wilson targets open.

## What was checked

### 1. Lean 4 pure-core formalization

The Lean 4 file uses `import Init` only (no Mathlib), compiles with exit code 0 and no warnings/errors, and contains no `sorry`, `admit`, or new `axiom`. An axiom audit of all 29 audited declarations reports only Lean's standard kernel axioms `[propext, Classical.choice, Quot.sound]`.

Key formal declarations:

- **Exterior-posterior moment.** `ettTerm wp wm = (wp - wm)^2 / (wp + wm)`; `rhoTerms ts = (1 / lsum (ts.map (wp+wm))) * lsum (ts.map ettTerm)`. Proved: `ettTerm_le_sum` (`(wp-wm)^2/(wp+wm) <= wp+wm` for nonnegative weights with positive sum), `rhoTerms_nonneg`, and `rhoTerms_le_one` (`rho <= 1`).
- **`K=1` degeneracy and `K=2` witness.** `rho1_eq (m) : rho1 m = m^2` for all rational `m`; `rho1_degenerate (m) : m^2 * rho1 m = m^4`; `rho2_eq (m) : rho2 m = 2*m^2/(1+m^2)`; `rho2_gt_m2` and `rho2_general_exceeds_m4` for `0<m<1`; `witness_half : (1/2)^2 * rho2(1/2) = 1/10`; `witness_half_gt_m4 : (1/2)^2 * rho2(1/2) > (1/2)^4`. Thus the old two-line `K=1` check is degenerate (`m^2 E[delta^2]=m^4`) and cannot detect the missing exterior factor, whereas already `K=2` violates the `m^4` bound for every `0<m<1`.
- **Higher exact values.** `rho3_half : rho3(1/2) = 29/56`; `rho4_half : rho4(1/2) = 124/205` (explicit configuration lists with multiplicities 1,3,3,1 and 1,4,6,4,1).
- **Corrected ceiling and rates.** `phase_norm_ceiling` proves `m^(2s) * rho <= m^2` for `0<=m<=1`, `0<=rho<=1`, `1<=s`; `varpi_uniform_lower` proves `1 - m^2 <= 1 - m^2 rho` for `0<=m` and `rho<=1`; concrete rational identities `uniform_rate_half` (`3/4`), `varpi_rho2_half` (`9/10`), `varpi_rho1_half` (`15/16`), and `valid_rate_lt_withdrawn` (`9/10 < 15/16`).
- **Real class functions, SU(2), D8.** `varpiGen m Lam rho = 1 - m^2 Lam^2 rho`; `varpiGen_ge_uniform` proves `1 - m^2 <= varpiGen m Lam rho` under `0<=m`, `0<=Lam<=1`, `0<=rho<=1`. `su2_beta_rate_lower` formalizes the arithmetic implication `beta2 <= v/2^(n+1) -> 1 - m^2 v/2^(n+1) <= 1 - m^2 beta2`; `su2_fund_n4_half` evaluates `1 - (1/2)^2 (1/2^5) = 127/128`. `d8_beta2_vs_lambda2` proves `1/8 < 1/4`.
- **Separator constants.** `forward_coeff_b2`, `forward_coeff_b4`, `forward_coeff_b8` evaluate `(b^2-1)^2/b^4` at `b=2,4,8` to `9/16, 225/256, 3969/4096`; `split_coeff_half : (9/16)*(1/2)^2 = 9/64`; `layered_capacity_L8_n2 : (9/64)*(8/2) = 9/16`.

### 2. Independent exact-rational certificate

A pure Python 3 stdlib script uses exact `Fraction` arithmetic and exits 0 with **93 PASS / 0 FAIL**:

- **Exterior moment:** for `K=1..8` at `m=1/2`, three routes agree (binomial grouped formula; raw `2^K` enumeration with mixture probability `(wp+wm)/2^{K+1}`; raw enumeration with explicit posterior `wp/(wp+wm)`). Same agreement for `m=1/3,2/3,3/5,4/5` and `K=1..5`. Reported values reproduced exactly: `rho_1=1/4, rho_2=2/5, rho_3=29/56, rho_4=124/205, rho_6=10942/14965, rho_8=7990648/9820033`. Exact `rho_240(1/2)` has 34-decimal prefix `0.9999999999999998527245960457516558` and numerator/denominator digit counts `5577/5577`; `m^2 rho_240 > m^4`; `rho_240 > rho_8 > 1/4`. Witness values `m^2 rho_K` at `m=1/2`: `1/16 (K=1, degenerate)`, `1/10 (K=2)`, `29/224 (K=3)`, `31/205 (K=4)`, `5471/29930 (K=6)`; strict monotonicity for `K=1..8`; `m^2 <= rho_K <= 1`. A raw 2D line-probe enumeration (4 links/line, 2 inside links, 256 configurations) independently yields `||P_x phi||^2 = 1/10 > 1/16`.
- **General formulas and grid:** on `m in {1/5,1/3,1/2,2/3,3/4,4/5}`, verifies `rho_1(m)=m^2`, `rho_2(m)=2m^2/(1+m^2)`, `m^2<rho_2<1`, `m^4<m^2 rho_2`, `m^(2K) rho_K <= m^2`, and rate bounds for `K=1..5`.
- **Constants:** `3/4`, `9/10`, `15/16` with `3/4 < 9/10 < 15/16`; SU(2) `1/32`, `127/128` with `127/128 > 15/16 > 3/4`; split/forward/layered coefficients.
- **D8 counterexample:** verifies the D8 group law, the 2D orthogonal representation `rho(t,k)=R^k S^t`, homomorphism/orthogonality, character values (`2` at identity, `-2` at `r^2`, `0` elsewhere), mean 0, variance 1; evaluates the exact convolution on both chain product modes over 64 group pairs: each image has norm squared `1/8`, the two images coincide, and the coherent sum has norm squared `1/4 = Lambda^2 > 1/8 = beta_2^2`.
- **Corruption tests:** perturbed `rho_2=1/3`, witness `1/11`, false `m^4` ceiling at `K=2`, `rho_240<1/4`, uniform rate `1/2`, D8 `beta^2=1/4`, and forward coefficient `10/16` are all rejected.

### 3. Statement fidelity and scope

- The Lean file formalizes the rational moment `rhoTerms`, its bounds, exact `K=1,2,3,4` values, the corrected `m^2` ceiling algebra, corrected rate constants, SU(2)/D8 arithmetic, and separator constants. It does **not** formalize the probabilistic measure construction, the conditional-density derivation, L-squared projection identities, the Peter-Weyl/representation-theory proofs, or the Clebsch-Gordan bound behind `beta_{n'}^2 <= v/2^{n'+1}`.
- `varpiGen_ge_uniform` is an algebraic comparison valid in the stated regime `0<=Lam<=1`; it is not a statement about all class functions with `Lambda>1`.
- The Lean source audit confirms zero `sorry`/`admit`/`axiom` commands in the core file and the axiom audit log reports only standard kernel axioms for all 29 audited declarations.
- All actual finite-`beta` 4D SU(2) Wilson targets (`(H2)`, `(H2)_diag`, `(H1)`, `BP`, `BP_loc`, `(X_avg)`, `(BL)`, UV-wing, continuum, mass gap) remain **OPEN**.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
