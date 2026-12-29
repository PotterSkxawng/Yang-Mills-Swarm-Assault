# Integrator card

- **Slot / role:** earlier report, Formalization/Reproducibility 1 (F1), Campaign C08.
- **Exact claims / labels:**
  1. `PROVED` (Lean 4 kernel-checked, `import Init` / `Rat` only, no Mathlib, zero `sorry`/new axioms, standard kernel axioms only): `W51Core.lean` has 101 declarations total (82 theorems + 19 definitions) in namespace `YM.earlier report`.  The 82 theorems cover:
     - **C08-L2 phase/`rho_K` core:** raw `2^K` exterior-sign enumeration `rhoK` with `rhoK_one (m) : rhoK m 1 = m^2` and `rhoK_two (m) : rhoK m 2 = 2 m^2/(1+m^2)`, values `rho_1..rho_4(1/2) = 1/4, 2/5, 29/56, 124/205`; binomial-count closed form `rho6_half = 10942/14965`, `rho8_half = 7990648/9820033`, `rho8_gt_eighth : 1/8 < rho_8`; exact erratum witness `phase_m4_refuted : (1/2)^2 rho_2(1/2) > (1/2)^4` (value `1/10 > 1/16`, overstate ratio `8/5`); corrected geometry-specific/uniform rates `sign_rate_K2_half = 9/10`, `sign_rate_K1_half = 15/16`, `sign_rate_uniform_half = 3/4`, `su2_fund_rate_legal = 63/64`, `su2_fund_rate_boundary = 15/16`, `su2_adjoint_rate = 323/324`, `u1_cos_rate = 15/16`; legal-domain/withdrawn-rate arithmetic (`m=1/2` boundary `m Gmax=1`, `127/128 - 15/16 = 7/128`, `127/128 - 63/64 = 1/128`, `15/16 < 511/512`); D8 `chi_2` coherent-sum erratum arithmetic `Lambda^2 = 1/4` vs `beta_2^2 = 1/8`, `beta_4^2 = 1/32`, ratio `2,8`, coherent gain `2*1/8 = 8*1/32 = 1/4`, `m^2 beta_4^2 = 1/512`; exact D8 count-triple moments `rhoD8_one = 1/16`, `rhoD8_two = 19/160`, `rhoD8_four = 159053/734720`, `rhoD8_four_gt_eighth : 1/8 < rho_4`; conditional counterexample `d8_beta4_counterexample : rho_240 >= rho_4 -> (1/4)^2 (1/4) rho_240 > (1/4)^2 (1/32) = 1/512`.
     - **C08-L4 four-block/`W`-floor core:** `haar_W_floor : T <= (2/3) L` on all `(x,y)` with attainment, `w31_floor_identity : (6/7)L - T = (3/7)(x+y)^2`, `w31_W_floor : T <= (6/7) L`, `w31_W_floor_attained` at `(1,-1)`, and the corrected four-block Schur/completing-the-square algebra `four_block_schur_suff`, `four_block_schur_nec`, `four_block_criterion_form`.
     - **C08-L7 anchor/margin/coefficient core:** `anchor_identity_nat/rat : (n+1)^2 n^2 = n^3(n+2) + n^2`, `zero_coupling_quotient : n^3(n+2)/n^4 = 1+2/n`, `four_corner_overcount : (1+1/n)^2 - (1+2/n) = 1/n^2`, `zero_coupling_sharp_lt_old : 1+2/n < (1+1/n)^2`; values `2, 5/3, 3/2, 5/4, 9/8` at `n = 2,3,4,8,16`, anchor counts `32, 135, 384, 5120`; positive-`beta` coefficient ratios `2, 27/4, 16` and `sharp_coeff_gt_old : 3/(4 n^4) < 3/(16 n)` for `n >= 2`; separator coefficients `9/16, 225/256, 3969/4096`, capacity `9/64`, identity `(1-1/b^2)^2 = (b^2-1)^2/b^4`; SU(2) arithmetic `su2_universal_arithmetic : (v = c^2) -> d >= 2 -> c^2/d^2 <= v/4`.
  2. `PROVED` (independent exact-rational certificate, pure Python 3 stdlib, `certify.py` -> `certify.log`, **143 PASS / 0 FAIL**, exit 0): from-scratch verification of (A) all rational constants/rates/ratios above; (B) sign-character `rho_K` by raw `2^K` exterior enumeration for `K = 1,2,3,4,6,8`, normalisation `2^(K+1)`, binomial-count cross-check, `K=1` degeneracy `rho_1=m^2`, `1/10 > 1/16`; (C) D8 `chi_2` posterior `rho_K` at `m=1/4` for `K=1,2,4,8,12` (`1/16, 19/160, 159053/734720, 79429921779019309/214738561342504960, ...`), strict monotonicity, `rho_4 > 1/8`, `m^2 Lambda^2 rho_4 > 1/512`; (D) full D8 `n'`-link response operator `R_g` on `D8^{n'}` for `n'=2,4`: all single-chain modes norm² `1/8`, `1/32`, every intermediate mode in an outer block has identical image, coherent normalized block quotient `Lambda^2 = 1/4`, blocks orthogonal, block sizes `2,8`, ratio `d^(n-1)`; (E) rebuilt 1D Z2 `M=4 -> L=2` four-block model for Haar weights `(1,1)` and holonomy weights `(3,1)`: weights normalise, `Pi` idempotent, `Pi f_0 = Pi f_1 = 0`, `Q f_0 = f_0`, `P f_0 = 0`, `T_c f_0 != 0`, GI `C_B` floor `1`, single-link quotient `1`, Gram/L/T matrices exactly matching Lean `haarL/haarT/w31L/w31T`, generalized characteristic roots `2/5, 6/7`, attained ratio `6/7`; (F) explicit `Z_L^4` anchor-union enumeration for `n=2,3,4` (`32/36`, `135/144`, `384/400`, difference `n^2`), quotient identities and samples; (G) corruption tests rejecting mutated witnesses, matrices and counts.
  3. `PROVED-CONDITIONAL`: the D8 `K=240` counterexample to earlier report Lemma 3 / Prop. 5 (`m^2 beta_4^2 = 1/512` cube bound) is formalized as `d8_beta4_counterexample`, conditional on the inherited martingale monotonicity `rho_240 >= rho_4` (not proved in Lean; sampled monotonicity `K=1,2,4,8,12` is certified in `certify.py` §C and earlier report C2/C4).  The core `rho_4 = 159053/734720 > 1/8` and `m^2 Lambda^2 rho_4 > 1/512` are unconditional Lean theorems.
  4. `COUNTEREXAMPLE` (exact witness, constrained layered sign-character model, adopted and now kernel-checked): the earlier report Lemma 2.3 per-cube bound `||P_x phi||^2 <= m^4` is refuted by `m^2 rho_2(1/2) = 1/10 > 1/16 = m^4`; valid ceiling `m^2`; withdrawn rate `15/16` citation and `127/128`/`511/512` rates corrected.
  5. `OPEN` (scope ceiling): actual finite-`beta` 4D SU(2) Wilson `(H2)_diag`, `(H2)`, `(H1)`, `BP_loc`, `(X_avg)`, `(BL)`, UV-wing witnesses, continuum and mass gap remain `OPEN`; nothing here is an actual-Wilson theorem.
- **Scope:** machine-checked rational/finite-algebraic formalization plus independent exact-rational certificate for Campaign C08 ledger items C08-L2 (primary), C08-L4 (secondary) and C08-L7 (tertiary).  No analytic/real-coefficient theorem and no 4D SU(2) Wilson claim.
- **Constants:** `rho_K(sign,1/2) = 1/4, 2/5, 29/56, 124/205, 10942/14965, 7990648/9820033`; `m^2 rho_2 = 1/10 > 1/16 = m^4`; rates `9/10, 15/16, 3/4, 63/64, 15/16, 323/324, 15/16`; `127/128` offsets `7/128, 1/128`; D8 `Lambda^2 = 1/4`, `beta_2^2 = 1/8`, `beta_4^2 = 1/32`, ratio `2,8`, `rho_1..rho_4(D8,1/4) = 1/16, 19/160, 159053/734720` (`> 1/8`), `rho_8 = 79429921779019309/214738561342504960`, `m^2 beta_4^2 = 1/512`; `W`-floors `2/3, 6/7`; anchor counts `n^3(n+2)` vs `(n+1)^2 n^2` difference `n^2`, margin `1+2/n` vs `(1+1/n)^2` overcount `1/n^2`, samples `2, 5/3, 3/2, 5/4, 9/8`, anchor samples `32/36, 135/144, 384/400, 5120/5184`; coefficient ratios `2, 27/4, 16`; separator coeffs `9/16, 225/256, 3969/4096`, capacity `9/64`.
- **Files:** `REPORT.md` (this), `CLAIM.md`, `W51Core.lean`, `AxiomAudit.lean`, `make_audit.py`, `compile_final.log`, `axiom_audit.log`, `lean_scan.py`, `lean_scan.log`, `certify.py`, `certify.log`, `fidelity_audit.py`, `fidelity_audit.log`, `FIDELITY.md`, `probe_wfloor.py`, probe files; all under the working directory `the working archive/earlier report/`.
- **One-line public summary:** A Lean 4 pure-core formalization (82 kernel-checked theorems) and an independent exact-rational certificate pin the post-report C08 rational/algebraic core - phase posterior moments `rho_K` and the `1/10 > 1/16` refutation of the `m^4` bound, corrected `Lambda^2 rho_K` rates, the D8 coherent-sum `Lambda` vs single-mode `beta` erratum, the four-block `W`-floors `2/3, 6/7` and Schur repair, and the corrected zero-coupling margin `1+2/n` - while actual 4D SU(2) Wilson statements stay open.
- **Opening exploited:** earlier report E-report-C08-1 (corrected `Lambda(g) = max_rho |c_rho|/d_rho` vs `beta_{n'}(g)`, D8 coherent sum, exact `rho_K` ladder, legal-domain/rate corrections), earlier report/144/156 exterior-`tau` phase formula and `rho_K` moments, earlier report §2.2-2.3 four-block `W`-floors and Schur criterion, earlier report/earlier report zero-coupling sharp margin `1+2/n` and anchor count `n^3(n+2)`, plus the earlier report Lean baseline (`H2Core.lean`, report-era core) that this slot extends to the earlier working reports adjudicated material.
- **Ledger item moved:** **C08-L2** (rational/finite-model core of `BP_loc` margins: exact `rho_K` moments, `m^2 rho_2 = 1/10 > 1/16` counterexample, corrected `1 - m^2 Lambda^2 rho_K` rates, `Lambda` vs `beta` coherent-sum erratum arithmetic and D8 `rho_4 > 1/8`), **C08-L4** (exact `W`-floors `2/3`, `6/7` and four-block Schur algebra), **C08-L7** (`1+2/n` margin and anchor-count algebra) now kernel-checked in Lean 4 with axiom/sorry audit and independently certified from scratch. Status change: these algebraic/rational cores move from Python-only checks to kernel-checked Lean theorems plus a machine-checkable certificate with a line-locked fidelity table; actual-Wilson targets remain `OPEN`.

---

# 1. What was formalized, and statement fidelity

The C08 campaign mixes exact finite/rational algebra, finite-model theorems and open analytic Wilson targets.  earlier report formalized the report-era core (split `C_A` bound, two-block compression frontier, `BP_loc` scalar summation).  This slot formalizes the strongest post-report core that was previously only in Python check scripts / prose, and audits fidelity to the source statements.  Full per-declaration mapping and explicit unproved-premise list: `FIDELITY.md` (summarized below).

| Source statement | Lean declaration / certificate | Fidelity and limits |
|---|---|---|
| earlier report E-report-C08-1: `Lambda^2 = (c/d)^2 = 1/4`, `beta_2^2 = 1/8`, `beta_4^2 = 1/32`, ratio `d^(n-1) = 2, 8`; coherent block of `d^(n-1)` identical modes | `d8_lambda_sq`, `d8_beta2_sq`, `d8_beta4_sq`, `d8_ratio_two`, `d8_ratio_four`, `d8_coherent_gain_two`, `d8_coherent_gain_four`; `certify.py` §D | Arithmetic kernel-checked; operator norm identity and block structure rebuilt and certified by full `D8^{n'}` enumeration for `n'=2,4` (`certify.py` §D), not proved in Lean. |
| earlier report Theorem 3 / earlier report: `rho_K` sign at `m=1/2`; `m^2 rho_2 = 1/10 > 1/16 = m^4` | `rhoK_one`, `rhoK_two`, `rho1..rho4_half`, `rho6_half`, `rho8_half`, `rho8_gt_eighth`, `phase_m4_refuted`, `phase_m4_witness_value`, `phase_overstate_ratio` | `K=1..4` raw `2^K` enumeration in Lean; `K=6,8` exact binomial-count form in Lean; equality raw vs count certified in `certify.py` §B. Probabilistic derivation of the weights is inherited. |
| earlier report/earlier report corrected rates: `1 - m^2 Lambda^2 rho_K`, uniform `1 - m^2 Lambda^2`; `63/64`, `15/16`, `323/324` | `bplocRate`, `sign_rate_K2_half`, `sign_rate_K1_half`, `sign_rate_uniform_half`, `su2_fund_rate_legal`, `su2_fund_rate_boundary`, `su2_adjoint_rate`, `u1_cos_rate`, `withdrawn_*` | Exact rational instances; `rho_K <= 1` and class Parseval inherited. |
| earlier report D8 `chi_2` `rho_K` at `m=1/4`; `rho_8` and `rho_240 >= rho_8 > 1/8`; `m^2 Lambda^2 rho_240 > m^2 beta_4^2 = 1/512` | `d8Inner`, `d8Sum`, `rhoD8`, `rhoD8_one`, `rhoD8_two`, `rhoD8_four`, `rhoD8_four_gt_eighth`, `d8_beta4_counterexample`; `certify.py` §C | `rho_1, rho_2, rho_4` exact in Lean via count-triple formula; `rho_8, rho_12` certified in Python. `d8_beta4_counterexample` is conditional on inherited martingale monotonicity `rho_240 >= rho_4`; `rho_4 > 1/8` and the `rho_4` inequality are unconditional. |
| earlier report §2.2: 1D Z2 `4->2` four-block `W` floors `2/3` (Haar), `6/7` (weights `(3,1)`), GI floor `1`, single-link `1` | `haarT`, `haarL`, `haar_W_floor`, `haar_W_floor_attained`, `w31T`, `w31L`, `w31_floor_identity`, `w31_W_floor`, `w31_W_floor_attained`; `certify.py` §E | Lean proves 2x2 generalized Rayleigh bounds/attainment given the Gram/L/T matrices; `certify.py` §E rebuilds the full 16x16 operators and verifies those matrices, `Pi,Q,P,T_c`, and `Q=I,P=0,T_c!=0` on `W`. |
| earlier report §2.3 corrected four-block criterion (replacing refuted two-block identity) | `four_block_schur_suff`, `four_block_schur_nec`, `four_block_criterion_form` | Scalar `W ⊕ K_g` completing-the-square/Schur algebra kernel-checked; operator block decomposition and `B`-block structure inherited (not formalized). |
| earlier report Theorem 1 / Lemma 2: zero-coupling sharp margin `1+2/n`, anchor count `n^3(n+2)`, four-corner overcount `(n+1)^2 n^2`, difference `n^2`, quotient overcount `1/n^2` | `anchorCount`, `fourCornerCount`, `anchor_identity_nat`, `anchor_identity_rat`, `zero_coupling_quotient`, `four_corner_overcount`, `zero_coupling_sharp_lt_old`, sample values; `certify.py` §F | Algebra kernel-checked; geometric lower bound inherited; finite `Z_L^4` anchor-union enumeration for `n=2,3,4` certified in `certify.py` §F. |
| earlier report §5.1 sharp positive-`beta` coefficient `3/(16n')` vs `3/(4n'^4)`; earlier report separator coefficients `(b^2-1)^2/b^4` | `coeff_ratio_two/three/four`, `sharp_coeff_gt_old`, `separator_coeff_two/four/eight`, `separator_coeff_two_capacity`, `sharp_ceiling` | Exact rational arithmetic; Weingarten/incidence and separator model derivations inherited. |
| earlier report SU(2) universal `Lambda^2 <= v/4` (any irrep `d >= 2`) | `su2_universal_arithmetic` | Conditional on Parseval `v = c^2`; Parseval and `d >= 2` inherited. |

### Explicit statement-fidelity caveats

1. Lean does not formalize the probabilistic layered model, only the resulting `rho_K` rational moment formulas; `d8_beta4_counterexample` assumes the inherited martingale monotonicity `rho_240 >= rho_4`.
2. The `K=6,8` sign and `D8` `rho_8, rho_12` values are evaluated in Lean only where noted; raw-enumeration cross-checks are in `certify.py`.
3. The `W`-floor statements rely on the 2x2 matrices verified by `certify.py` §E from the rebuilt 16x16 operators; the operator algebra itself (`Pi,Q,P,T_c,L'`) is not formalized in Lean.
4. The four-block Schur criterion is formalized at the scalar 2x2-block level, not for general Hilbert-space operators.
5. `su2_universal_arithmetic` formalizes only the final arithmetic conditional on Parseval.
6. `certify.py` checks exact rational values and finite enumerations, not decimal floats; `hi`-style brackets are not used here (all values are exact `Fraction`s).
7. Actual 4D SU(2) Wilson `(H2)`, `(H2)_diag`, `(H1)`, `BP_loc`, `(X_avg)`, `(BL)`, UV-wing, mass gap: all `OPEN`.

# 2. Lean 4 pure-core formalization (`W51Core.lean`)

Environment: Lean `4.37.0-rc2`, `import Init` only (no Mathlib), compiled with the provisioned toolchain binary; `compile_final.log` shows `COMPILE_EXIT=0` with no warnings/errors.  `W51Core.lean` has 101 declarations: 82 theorems and 19 definitions.  The main declaration groups:

## 2.1 Rational helpers

`rat_sq_nonneg`, `rat_lt_or_gt_of_ne`, `rat_div_pos`, `rat_pow_four_ne_zero`; list-sum `lsum`.

## 2.2 Sign-character exterior posterior (`rho_K`)

`ettTerm`, `rhoTerms`, `phasePairs`, `rhoK`; theorems `rhoK_one : rhoK m 1 = m^2`, `rhoK_two : rhoK m 2 = 2m^2/(1+m^2)`, `rho1_half = 1/4`, `rho2_half = 2/5`, `rho3_half = 29/56`, `rho4_half = 124/205`; binomial count `rhoTerm`, `rho6Count`, `rho8Count` with `rho6_half = 10942/14965`, `rho8_half = 7990648/9820033`, `rho8_gt_eighth`; `phase_m4_refuted`, `phase_m4_witness_value = 1/10`, `phase_overstate_ratio = 8/5`.

## 2.3 Rates and legal domain

`bplocRate m lamSq rho = 1 - m^2 lamSq rho`; `sign_rate_K2_half = 9/10`, `sign_rate_K1_half = 15/16`, `sign_rate_uniform_half = 3/4`, `su2_fund_rate_legal = 63/64`, `su2_fund_rate_boundary = 15/16`, `su2_adjoint_rate = 323/324`, `u1_cos_rate = 15/16`; `legal_m_quarter_fund`, `boundary_m_half_fund`, `withdrawn_127_overstates_boundary = 7/128`, `withdrawn_127_overstates_legal = 1/128`, `withdrawn_511_overstates_boundary`.

## 2.4 D8 `chi_2` coherent-sum erratum arithmetic and `rho_K`

`d8_lambda_sq`, `d8_beta2_sq`, `d8_beta4_sq`, `d8_ratio_two`, `d8_ratio_four`, `d8_coherent_gain_two/four`, `m2_beta4_sq`; `choose`, `d8Inner`, `d8Sum`, `rhoD8`, `rhoD8_one = 1/16`, `rhoD8_two = 19/160`, `rhoD8_four = 159053/734720`, `rhoD8_four_gt_eighth`, `rhoD8_one_eq_m2v`; `d8_beta4_counterexample` (`rho_240 >= rho_4 -> (1/4)^2(1/4) rho_240 > (1/4)^2(1/32)`).

## 2.5 Four-block `W`-floors and Schur criterion

`haarT x y = x^2+y^2`, `haarL x y = (3/2)(x^2+y^2)`; `haar_W_floor : haarT x y <= (2/3) haarL x y`; `haar_W_floor_attained`; `w31T x y = (3/4)(x^2+y^2)`, `w31L x y = (11/8)(x^2+y^2) + x y`; `w31_floor_identity : (6/7) w31L - w31T = (3/7)(x+y)^2`; `w31_W_floor`; `w31_W_floor_attained` at `(1,-1)`; `four_block_schur_suff`, `four_block_schur_nec`, `four_block_criterion_form`.

## 2.6 Zero-coupling margin, anchor counts, coefficients

`anchorCount n = n^3(n+2)`, `fourCornerCount n = (n+1)^2 n^2`; `anchor_identity_nat`, `anchor_identity_rat`, `anchor_identity_rat'`; `zero_coupling_quotient`, `four_corner_overcount`, `zero_coupling_sharp_lt_old`; samples `zero_margin_two/three/four/eight/sixteen`, `four_corner_two`, `overcount_two`, `anchor_two/three/four/eight`, `four_corner_count_two/three/four/eight`; `coeff_ratio_two/three/four`, `sharp_coeff_gt_old`; `separator_coeff_two/four/eight`, `separator_coeff_two_capacity`, `sharp_ceiling`; `su2_universal_arithmetic`.

# 3. Independent exact-rational certificate (`certify.py`)

`python3 certify.py` (pure Python 3 stdlib, deterministic) returns **143 PASS / 0 FAIL**, exit 0 (`certify.log`).  Sections:

- **A:** rational constants, rate instances, legal-domain arithmetic, D8 `Lambda/beta` ratios, coherent gains, `m^2 beta_4^2=1/512`, separator coefficients, positive-`beta` coefficient ratios.
- **B:** sign-character `rho_K` raw `2^K` enumeration `K=1,2,3,4,6,8`; normalisation sum `2^(K+1)`; binomial-count equality; general closed forms at sample `m`; `K=1` degeneracy; `m^2 rho_2 = 1/10 > 1/16`, ratio `8/5`, rates `9/10`, `15/16`; strict monotonicity on sampled `K`.
- **C:** D8 `chi_2` `rho_K` at `m=1/4` for `K=1,2,4,8,12` via count-triple exact formula; values `1/16, 19/160, 159053/734720, 79429921779019309/214738561342504960, 17814729174703476474243203929786055/36680187087169549907930222415577088`; monotonicity; `rho_4 > 1/8`; `m^2 Lambda^2 rho_4 > 1/512`; `D8 rho_8 > 1/8`.
- **D:** full D8 `n'`-link response operator for `n'=2,4`: representation homomorphism (64 products), `chi_2` moments, all single modes `1/8` and `1/32`, identical intermediate images, coherent quotient `1/4`, orthogonal outer blocks, block sizes `2,8`, ratio `d^(n-1)`.
- **E:** rebuilt 1D Z2 `4->2` model for weights `(1,1)` and `(3,1)`: normalisation, `Pi` idempotent, `f0,f1 in A'^perp`, `Q f0 = f0`, `P f0 = 0`, `T_c f0 != 0`, GI floor `1`, single-link `1`; exact Gram/L/T matrices match Lean definitions; Haar ratio `2/3`; `(3,1)` identity coefficients `(3/7,6/7,3/7)`, attained ratio `6/7`, characteristic polynomial roots `2/5, 6/7`.
- **F:** brute-force `Z_L^4` anchor unions for `n=2,3,4`: 3-base `{0,e1,e2}` gives `32,135,384 = n^3(n+2)`; 4-corner adds `n^2` giving `36,144,400 = (n+1)^2 n^2`; quotient/overcount identities and samples.
- **G:** corruption tests (mutated witness, `rho_4`, anchor count, Haar/L matrices, `rho_2`, swapped margin) all rejected.

# 4. Axiom, `sorry`, and statement-fidelity audit

## 4.1 Lean kernel audit

- `compile_final.log`: `COMPILE_EXIT=0`; `W51Core.lean` compiled to `W51Core.olean` with Lean `4.37.0-rc2`; no errors/warnings.
- `AxiomAudit.lean` (generated by `make_audit.py`, listing `#print axioms` for all 82 theorems) compiled with `LEAN_PATH=.`; `axiom_audit.log` shows `AUDIT_EXIT=0`; every theorem depends only on `[propext, Classical.choice, Quot.sound]`; no `sorryAx`, no new axioms.
- `lean_scan.py` -> `lean_scan.log`: comment-stripped token scan finds 0 occurrences of `sorry`, `axiom`, `admit`, `native_decide`, `implemented_by`, `extern`, `unsafe`, `partial`; declarations counted: 101 (82 theorems + 19 defs).
- `fidelity_audit.py` -> `fidelity_audit.log`: 26 PASS / 0 FAIL; all line-locked source patterns found (earlier report `checks.py`/`checks.log`, earlier report `checks.log`, earlier report/REPORT.md, earlier report/REPORT.md, earlier report/REPORT.md), all 64 key audited theorem declarations present (of 82 theorems), `AxiomAudit` covers all 82, no actual-Wilson theorem claim in `W51Core.lean`.

## 4.2 Statement-fidelity caveats (explicit)

See `FIDELITY.md` for the full list; the load-bearing items are restated in §1 above (probabilistic model derivation, martingale monotonicity, D8 operator enumeration, 16x16 1D Z2 operator algebra, operator-level Schur complement, geometric anchor-count theorem, Weingarten derivation, class Parseval, and all actual-Wilson statements remain inherited or `OPEN`).

# 5. Reproduction

From `the working archive/earlier report/`:

```sh
LEAN=~/.elan/toolchains/leanprover--lean4---v4.37.0-rc2/bin/lean
$LEAN -o W51Core.olean W51Core.lean > compile_final.log 2>&1; echo COMPILE_EXIT=$? >> compile_final.log
python3 make_audit.py
LEAN_PATH=. $LEAN AxiomAudit.lean > axiom_audit.log 2>&1; echo AUDIT_EXIT=$? >> axiom_audit.log
python3 certify.py
python3 lean_scan.py
python3 fidelity_audit.py
```

# 6. Labels (final)

- **`PROVED` (Lean 4 kernel-checked):** 81 of 82 theorems in `W51Core.lean` (all except the explicitly conditional `d8_beta4_counterexample`); standard axioms only, zero `sorry`/new axioms.
- **`PROVED-CONDITIONAL`:** `d8_beta4_counterexample` (conditional on inherited martingale monotonicity `rho_240 >= rho_4`).
- **`PROVED` (certified exact computation):** all `certify.py` checks (see `certify.log`) and all `fidelity_audit.py` checks.
- **`COUNTEREXAMPLE` (exact witness, constrained layered sign-character model, now kernel-checked):** `m^2 rho_2(1/2) = 1/10 > 1/16 = m^4`; also the `m^2 beta_4^2` cube-bound refutation via `rho_4(D8,1/4) > 1/8` plus inherited monotonicity.
- **`OPEN`:** actual 4D SU(2) Wilson `(H2)_diag`, `(H2)`, `(H1)`, `BP_loc`, `(X_avg)`, `(BL)`, UV-wing witnesses, continuum existence/mass gap, Clay.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
