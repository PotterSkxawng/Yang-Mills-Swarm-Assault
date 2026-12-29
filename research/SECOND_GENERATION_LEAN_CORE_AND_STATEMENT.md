# earlier report - Second-generation Lean core and statement-fidelity audit for C15

## Integrator card

- **Exact claims/labels.**
  1. **Universal finite-horizon envelope inversion and all-`K` tower core (`PROVED`, kernel-checked):** in `C15PostW39Core.lean` (105 declarations, imports only `Init`, no Mathlib, no `sorry`, no custom `axiom`, no `native_decide`), for arbitrary rational `eps : Nat → Rat` and horizon `J`, the normalized solution `x_j = (1/16) Σ_{m=0}^{J-j} eps_{j+m}` satisfies `x_j − x_{j+1} = eps_j/16` on `0 ≤ j ≤ J`, `x_0 = (1/16) Σ_{m≤J} eps_m`, and for nonnegative `eps`, `0 ≤ x_j ≤ x_0`; equality at `j=0` gives sharpness (`envelope_finite_step/zero/nonneg/bound`). The earlier report Prop. 2 positive non-uniformity tower has normalized residual exactly `1/16` at `j=0` for **every** `K` (`tower_residual_ratio`).
  2. **Post-report exact rational/algebraic core (`PROVED`/`CERTIFIED`, kernel-checked):** q=3 power tables `82,84,90,108` and inverses `1/80,1/78,1/72,1/54`; earlier report quotient-inverse constants `1/16,1/48,1/112,1/162` and strict example `R=500, Q=101/2, H=101/3, M=101/48 < 101/32 = Q/16` with gap `101/96`; earlier report weights `K(w0)=1/15,M=1,‖T‖=17`, `w_{p,q}` constants, earlier report E4 `K=1/8`; earlier report coefficient erratum algebra `16(1+1/16)=17 < 16(1+1/15)`, 10-term Taylor partial sum `>54` for `e^4`, response power constants; earlier report/earlier report bracket arithmetic (`y_E` width `10^{-30}`, `C_D*` bracket width `19/250·10^{12}`, printed-value containment, earlier report coefficients); earlier report rational enclosures for `eps_c` (`14902980201730/10^21 < epsLo ≤ eps_c ≤ epsHi < 14902980201740/10^21`), `g(x)>1/4097`, slack `>446/10^10`, X-form boundary witnesses, and `(UCA)` arithmetic `256(1/100−1/20000)=1592/625>2/137`; earlier report constants `K=1/8,R=8,‖T‖=24, floor<1/8`.
  3. **Independent exact certificate (`CERTIFIED`, pure Python 3 stdlib `fractions` only, no floats):** `cert.py` exercises the Lean identities directly and independently certifies analytic brackets/witnesses from definitions: `eps_c`, `g(x)`, slack, sharp `(CB1)` boundary signs, gap-1 uniform family at `T=1,2,5,10`, rank-one witness `y=1/8190`, `(UCA)` lower bound, earlier report exponential threshold `e^{-2.772}>1/16>e^{-2.78}` and response supremum samples, `D2(y_E)` sign change, `F(y*)=N−yN'` sign bracket, `C_D*` enclosure, all 12 earlier report `psi`-root brackets, earlier report 55-place two-state brackets + earlier report 70-digit print erratum (gap `>8.4084e-32`), earlier report `Δ` 16-place bracket, earlier report `c_p^*(b)` samples. Result: **SUMMARY: PASS=131 FAIL=0** (exit 0).
  4. **Statement-fidelity audit (`PROVED` corrections/confirmations, `STATEMENT_FIDELITY_W51.md`):** report-F1 upgrades earlier report F1-E1 to a kernel theorem; report-F2 supersedes F1-E4: `C_D*` is certified, and earlier report's erratum to earlier report's 70-digit print is confirmed by exact rational comparison; report-F3 confirms and independently tightens earlier report's `eps_c` bracket/slack/boundary; report-F4 confirms earlier report; report-F5 confirms earlier report; report-F6 confirms earlier report/earlier report; report-F7 confirms earlier report sample constants. No inherited mathematical error found beyond the already recorded earlier report 70-digit erratum.
- **Scope:** exact rational identities/inequalities, universal finite algebraic recursion, and certified rational interval enclosures in the abstract positive-partition/operator class only. Analytic definitions/limits (`log`, `exp`, infinite series, general weighted-ray/orbit-anchor/mixed-weight/monotonicity theorems) are not formalized; their rational enclosures are certified separately. **No actual 4D SU(2) Wilson statement is proved or refuted:** `(R_p)` p<4, log defect b>1, `(UPT)`, `(R_0)`, `(CB0)/(CB1)/(UCA)`, `E`, mass gap, Clay remain `OPEN`.
- **Constants:** `1/15,1/14,1/12,1/8,1/16,1/48,1/112,1/162`; `80,78,72,54,82,84,90,108,162`; `101/2,101/3,101/48,101/32,101/96`; `K(w0)=1/15, ‖T‖=17`; `16/3,16/9`; `2/137,2/2055,2/2329,17,17/15`; `1/16781312,4093/274945015808`; `eps_c=1.4902980201734...e-8`; slack `4.4687...e-8`; `1592/625=2.5472`; `e^4>54`; earlier report `C_D*` true `11.324910344148058720438888557257163717118284...`, erratum gap `>8.4084e-32`; earlier report `K=1/8,R=8,‖T‖=24, floor 1/16, Δ=0.5662191695169728...`.
- **Files:** `C15PostW39Core.lean`, `earlier report.lean`, `earlier report.olean`, `earlier report.olean`, `lean_build.log`, `axioms.log`, `cert.py`, `cert.log`, `STATEMENT_FIDELITY_W51.md`, `CLAIM.md`, `REPORT.md`.
- **One-line public summary:** A machine-checked second-generation rational/algebraic core proves the universal finite-horizon envelope and tower recursion and verifies the post-report quotient, weight, sharp `(CB1)` threshold, and root-bracket arithmetic, with an independent exact certificate and an updated statement-fidelity audit.
- **Opening exploited:** post-report C15 corpus (earlier report/286/287/288/290/294, stalled earlier report) plus live report C15 results (earlier report, earlier report, earlier report) after earlier report's first-generation 32-theorem Lean core left the new constants, the symbolic finite-horizon theorem, and the `C_D*` full certification/erratum untouched.
- **Ledger item(s) moved:** C15-L3 (universal finite-horizon envelope and tower core, quotient strict example), C15-L1 (q=2/q=3 and mixed-weight sample constant tables), C15-L4 (weight constants, earlier report 55-place constants/erratum, earlier report orbit-anchor constants), C15-L2 (coefficient erratum algebra, bracket checks), C15-L5 (sharp `(CB1)` rational threshold/slack/boundary/UCA core), C15-L6/L7 (rational core re-validated through earlier report bracket checks); actual-Wilson `C15-L1/L2/L5/L8` remain `OPEN`.

---

## 1. Opening exploited -> result -> ledger change

earlier report formalized the report rational core (32 Lean theorems, 60 certificate checks) and flagged F1-E1..F1-E5.  After report and during report the campaign produced a large post-report rational/finite layer that had never been machine-checked: earlier report's corrected coefficient and response supremum; earlier report's exact quotient-inverse constant and strict example; earlier report's orbit-constant weight constants; earlier report/earlier report rational brackets and psi-root certificates; earlier report's sharp `(CB1)` threshold `eps_c` and slack; and earlier report/288/289's sharpened constants.  earlier report's F1-E1 finite-horizon statement existed only as prose, and its F1-E4 "NUMERICAL only" scope for `C_D*` was overtaken by earlier report and earlier report.

earlier report exploits this delta to produce:
- `C15PostW39Core.lean`: **105 kernel-checked theorem declarations** (all standard axioms only; see `axioms.log`), including the first kernel-checked universal finite-horizon envelope recursion and all-`K` tower identity;
- `cert.py` / `cert.log`: an independent from-definition pure-stdlib exact certificate (`131 PASS / 0 FAIL`) covering the analytic brackets and negative controls;
- `STATEMENT_FIDELITY_W51.md`: the line-locked post-report audit report-F1..report-F7.

Ledger change: C15-L1/L2/L3/L4/L5 rational/finite cores move to machine-checked `PROVED`/`CERTIFIED`; `C_D*` status moves from `NUMERICAL` (earlier report) to certified (earlier report/earlier report) with the earlier report 70-digit print erratum recorded and independently checked; actual-Wilson rows are unchanged `OPEN`.

## 2. Machine-checked Lean core

`C15PostW39Core.lean` imports only `Init` (no Mathlib, no `sorry`, no custom `axiom`, no `native_decide`).  It is compiled directly with the pinned `leanprover/lean4:v4.37.0-rc2` toolchain; `lean_build.log` is empty (zero warnings/errors).  `earlier report.lean` prints `#print axioms` for every declaration; `axioms.log` has one line per theorem, showing only `[propext, Classical.choice, Quot.sound]` or no axioms.

Groups of checked declarations:
1. **Finite-horizon envelope core.** `psum` and its shift/split/nonnegativity lemmas; `envSol`; `envSol_step` (universal symbolic recursion); `envSol_nonneg`, `envSol_le_total`; `constWindow`, `psum_constWindow`, `natCast_mul_one_div`; `envelope_finite_step/zero/nonneg/bound`; `tower_residual_ratio` (residual ratio `1/16` for every `K`).  This proves the corrected F1-E1 statement symbolically for all rational sequences and horizons, with sharpness at `j=0`.
2. **Inherited bridge and power constants.** `two_box_constant`, `bridge_threshold`, `two_box_admissible`, `round_trip`, `cb1_budget_first/second/second_pos`; q=2 `p0..p3_inverse`, `p4_resonance`; q=3 `q3_p0..p4_forward`, `q3_p0..p3_inverse`, `q3_p4_resonance`.
3. **earlier report quotient constants and strict example.** `q2_p5..p7_quotient`, `q3_p5_quotient`, `w287_R/Q/H/M/Q_over_16/M_lt_Q16/gap`; certified further in `cert.py` S3 (exact tail formula, all-interval maximum `H=101/3`, finite-horizon Chebyshev radius and vertex-sup tests).
4. **earlier report / earlier report weights.** `w0_geom/K/K_alt/norm`, `wpq_q4..q6_res/def`, `w293_weight_geom/K`, `w51288_weight`, `w51288_floor_lt`.
5. **earlier report erratum algebra.** `coeff_16_1_16/15`, `e4_taylor10_gt_54`, `resp_a2/a4/a8/a16`, `fourth_power_4`, `w40290_coeffs`.
6. **earlier report/earlier report bracket arithmetic.** `yE_bracket_ordered/width`, `CD_bracket_ordered/width/contains_printed`, `constant_family_c_1_100`, `ln2_S24_gt_2_137`, `three_pow_barriers`, `p0_tower_witness`, `smith_barrier_k1`.
7. **earlier report sharp `(CB1)` core.** Rational Taylor enclosures `uLo,uHi,vLo,vHi,epsLo,epsHi`; `epsLo_lower`, `epsHi_upper`, `epsLo_pos`, `epsHi_lt_budget`, `epsHi_lt_inv8191sq`, `inv8191sq_lt_budget`; `twox_eq`, `g_identity`, `slack_identity`, `g_gt_inv4097`, `slack_gt_446e10`; boundary witnesses `boundary_delta_hi_pos/lo_neg/x_budget_ok/x_budget_fail/zero_fail`; `(UCA)` arithmetic `uca_lower_value/gt_threshold/threshold_comparison/common_activity_zero`.
8. **Order/helper lemmas and generic algebra:** `rat_lt_trans`, `rat_lt_sub_of_lt`, `rat_neg_of_pos`, `psum_*`, `natCast_*`.

The analytic links (exp/log series bounds and monotonicity of `g`) are not hidden inside Lean: the rational definitions `uLo,uHi,epsLo,epsHi` are explicitly rational, and `cert.py` S6 proves from Taylor/alternating series that the true `eps_c` lies between `epsLo` and `epsHi` (indeed inside the narrower `10^{-21}` rational bracket).

## 3. Independent exact certificate (`cert.py`)

`cert.py` is pure Python 3 stdlib (`fractions`, `sys`), deterministic, reads no files, uses no floats or `Decimal`, and never imports prior check scripts.  All transcendental bounds use outward-rounded exact `Fraction` interval arithmetic with explicit series remainders:
- `exp_pos_interval`: positive Taylor partial sum + geometric tail bound; negative arguments use reciprocal/scaled power identities.
- `log1p_interval`: alternating series with explicit next-term remainder.
- `ln2_interval`: `2 atanh(1/3)` positive series with geometric tail bound.

Sections and results: see `cert.log` (SUMMARY at end).  S0 interval primitives + controls; S1 universal finite-horizon envelope identity/bound for q=2,3,5 and J=0..8 + sharpness + negative controls; S2 all-`K` tower ratio and violations (p<4, log b=1 via `2^158<3^100`); S3 earlier report constants, tail maximum `H=101/3`, Chebyshev formula and vertex sup; S4 earlier report weights/ratios; S5 earlier report coefficient threshold, `e^4`, response samples; S6 earlier report `eps_c` bracket/slack/boundary/gap/rank-one/UCA; S7 earlier report/earlier report brackets, `D2` and `F` sign checks, `C_D*` enclosure, all 12 psi-root brackets, separations and budgets; S8 earlier report/288/289 consistency and erratum gap.

Negative/corruption controls are included in S0-S8 (deliberately wrong inequalities, wrong quotient constant, wrong psi bracket, wrong `eps_c` bracket order).

## 4. Statement-fidelity and axiom audit

Full line-locked table and findings are in `STATEMENT_FIDELITY_W51.md`.  Summary:
- report-F1: F1-E1 corrected finite-horizon envelope theorem is now kernel-proved.
- report-F2: F1-E4 superseded; earlier report certified bracket and earlier report 55-place sharpening + earlier report 70-digit print erratum confirmed; 16-17 digit value remains correct.
- report-F3: earlier report `eps_c`/slack/boundary/UCA arithmetic independently confirmed and tightened.
- report-F4: earlier report coefficient erratum, `e^4>54`, response samples confirmed.
- report-F5: earlier report strict example and finite-horizon formula confirmed.
- report-F6: earlier report/earlier report weight constants and `Δ` bracket confirmed; general orbit-anchor criterion left analytic.
- report-F7: earlier report mixed-weight sample constants and q=3 tables confirmed; general theorem left analytic.

Axioms: every `#print axioms` line in `axioms.log` is either `[propext, Classical.choice, Quot.sound]` or empty (no axioms); no `sorryAx`, no custom axiom, no `native_decide`.

## 5. Reproducibility

```sh
cd the working archive/earlier report
LEAN=[redacted]/.elan/toolchains/leanprover--lean4---v4.37.0-rc2/bin/lean
$LEAN -o earlier report.olean C15PostW39Core.lean > lean_build.log 2>&1
LEAN_PATH=. $LEAN -o earlier report.olean earlier report.lean > axioms.log 2>&1
python3 cert.py > cert.log 2>&1
grep 'SUMMARY' cert.log   # SUMMARY: PASS=131 FAIL=0
```

Files: `C15PostW39Core.lean`, `earlier report.lean`, `earlier report.olean`, `earlier report.olean`, `lean_build.log`, `axioms.log`, `cert.py`, `cert.log`, `STATEMENT_FIDELITY_W51.md`, `CLAIM.md`, `REPORT.md`.  Probe files used during Lean development are kept only as scratch and are not part of the certificate.

## 6. Scope and limits

Every positive result here is exact rational/algebraic or certified interval arithmetic in the abstract positive-partition/operator class.  No analytic theorem proof (general weighted-ray classification, orbit-anchor criterion, mixed power-log theorem, two-state monotonicity, sharp constants as global optima) is formalized; only their rational/algebraic cores and enclosures are checked.  No actual 4D SU(2) Wilson estimate, `(R_p)` p<4, log-defect `b>1`, `(UPT)`, `(R_0)`, `(CB0)/(CB1)/(UCA)`, `E`, mass gap, or Clay statement is proved or refuted; all remain `OPEN`.

**Final label ledger.** `PROVED` (kernel): 105 Lean declarations including the universal finite-horizon envelope recursion and all-`K` tower ratio; `CERTIFIED`: all `cert.py` checks (`131 PASS / 0 FAIL`); `PROVED` statement corrections/confirmations: report-F1..F7; `OPEN`: all actual 4D SU(2) Wilson targets.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
