/-!
# report-303: Counterexamples and obstructions with exact rational certificates

Attribution / verification-protocol calibration (external, no files copied):
* Shoal, `shoal/yang-mills-mass-gap`, <https://shoal.club/shoal/yang-mills-mass-gap>,
  issues #8 (V-2 isolated rerun discipline) and #11 (V-5 statement table);
  the no-`sorry`/no-`axiom`/no-`native_decide` + axiom-audit hygiene follows
  `research/SHOAL_YM_AUDIT.md`.
* OpenAI, 2026 Yang-Mills Lean construction package, archived in
  `yang-mills-group/YM` at commit `319ecd5274241200b27bb5b143a59133fd670ea6`
  (submission folder `submissions/openai-20261028/submission`): external
  context only; not used for any certificate below.
* L. Alpöge and E. Sussman, `Yang--Mills-LLM-experiment`,
  <https://github.com/ethanwsussman/Yang--Mills-LLM-experiment> (cite only;
  no license file, no files copied): external statement-fidelity comparison.

Self-contained Lean 4 core file (no Mathlib import, no `sorry`, no `axiom`,
no `native_decide`).  All proofs are kernel `decide` checks on integer/rational
certificates, so `#print axioms` reports no axioms for every theorem below.

The rational type `Q` is a raw pair `(num, den)`; `qeq` and `qlt` compare by
cross-multiplication.  Every literal used here has positive denominator.
-/

namespace W36

/-- Raw rational certificate `(numerator, positive denominator)`. -/
abbrev Q := Int × Int

/-- Exact rational equality by cross-multiplication. -/
abbrev qeq (a b : Q) : Prop := a.1 * b.2 = b.1 * a.2

/-- Exact rational order, including positivity of both denominators. -/
abbrev qlt (a b : Q) : Prop := 0 < a.2 ∧ 0 < b.2 ∧ a.1 * b.2 < b.1 * a.2

/-- Exact rational non-strict order. -/
abbrev qle (a b : Q) : Prop := 0 < a.2 ∧ 0 < b.2 ∧ a.1 * b.2 ≤ b.1 * a.2

abbrev qadd (a b : Q) : Q := (a.1 * b.2 + b.1 * a.2, a.2 * b.2)
abbrev qneg (a : Q) : Q := (-a.1, a.2)
abbrev qsub (a b : Q) : Q := qadd a (qneg b)
abbrev qmul (a b : Q) : Q := (a.1 * b.1, a.2 * b.2)
abbrev qdiv (a b : Q) : Q := (a.1 * b.2, a.2 * b.1)
abbrev qpow (a : Q) : Nat → Q
  | 0 => (1, 1)
  | n + 1 => qmul (qpow a n) a

/-- `2×2` determinant. -/
abbrev det2 (a b c d : Int) : Int := a * d - b * c

/-- `3×3` determinant. -/
abbrev det3 (a b c d e f g h i : Int) : Int :=
  a * (e * i - f * h) - b * (d * i - f * g) + c * (d * h - e * g)

/-- `4×4` determinant from 16 explicit entries (row-major). -/
abbrev det4 (a00 a01 a02 a03 a10 a11 a12 a13 a20 a21 a22 a23 a30 a31 a32 a33 : Int) : Int :=
  a00 * det3 a11 a12 a13 a21 a22 a23 a31 a32 a33
  - a01 * det3 a10 a12 a13 a20 a22 a23 a30 a32 a33
  + a02 * det3 a10 a11 a13 a20 a21 a23 a30 a31 a33
  - a03 * det3 a10 a11 a12 a20 a21 a22 a30 a31 a32

/-! ## 1. Sharp endpoint-interpolation family (report-24 / H2_INTERPOLATION §2) -/

/-- `x = 1/4`, `a0 = d0 = 1/(1-x) = 4/3`, `c0 = sqrt(x)/(1-x) = 2/3`. -/
abbrev intA0 : Q := (4, 3)
abbrev intC0 : Q := (2, 3)
abbrev intD0 : Q := (4, 3)
abbrev intX : Q := (1, 4)

theorem interp_endpoints_eq_one :
    qeq (qsub intA0 (qdiv (qmul intC0 intC0) intD0)) (1, 1) ∧
    qeq (qsub intD0 (qdiv (qmul intC0 intC0) intA0)) (1, 1) := by decide

theorem interp_CA2_CB_eq :
    qeq (qadd (1, 1) (qdiv intX (qsub (2, 1) (1, 1)))) (5, 4) ∧
    qlt (1, 1) (5, 4) := by decide

/-- Exact Gram determinant at `C_A = 2`, `C_B = 5/4` is zero (boundary attained). -/
theorem interp_gram_eq :
    qeq (qsub (qmul (qsub intA0 (1, 2)) (qsub intA0 (4, 5)))
              (qmul intC0 intC0)) (0, 1) := by decide

/-- Second rational point `x = 9/16`: `a0 = d0 = 16/7`, `c0 = 12/7`,
    `C_A = 2`, `C_B = 25/16`. -/
abbrev intA0b : Q := (16, 7)
abbrev intC0b : Q := (12, 7)
abbrev intXb : Q := (9, 16)

theorem interp_second_point :
    qeq (qsub intA0b (qdiv (qmul intC0b intC0b) intA0b)) (1, 1) ∧
    qeq (qadd (1, 1) (qdiv intXb (qsub (2, 1) (1, 1)))) (25, 16) ∧
    qeq (qsub (qmul (qsub intA0b (1, 2)) (qsub intA0b (16, 25)))
              (qmul intC0b intC0b)) (0, 1) := by decide

/-! ## 2. Sharp normalized `2×2` operator counterexample (report-01 §3) -/

/-- `T = [[3/10, 1/5], [1/5, 4/5]]`, `T_c = [[1/4,0],[0,0]]`. -/
abbrev opA : Q := (3, 10)
abbrev opB : Q := (1, 5)
abbrev opD : Q := (4, 5)
abbrev opCc : Q := (1, 4)   -- coarse scalar `b`
abbrev opC : Q := (1, 5)

theorem norm2x2_T_Tc :
    -- T > 0 and I - T > 0, scaled by 10: matrices [[3,2],[2,8]] and [[7,-2],[-2,2]]
    det2 3 2 2 8 = 20 ∧ det2 7 (-2) (-2) 2 = 10 ∧
    (0 : Int) < 20 ∧ (0 : Int) < 10 ∧
    (1 : Int) ≤ 4 := by decide

theorem norm2x2_alpha_beta_delta :
    qeq (qdiv (1, 1) (qsub opD (qdiv (qmul opB opB) opA))) (3, 2) ∧
    qeq (qdiv opCc (qsub opA (qdiv (qmul opC opC) opD))) (1, 1) ∧
    qeq (qdiv (qmul opCc (qmul opC opC))
              (qmul (qsub (qmul opA opD) (qmul opC opC))
                    (qsub (qmul opA opD) (qmul opC opC)))) (1, 4) := by decide

theorem norm2x2_CA2_CB :
    qeq (qdiv opCc (qsub opA (qdiv (qmul opC opC) (qsub opD (1, 2))))) (3, 2) ∧
    qeq (qadd (1, 1) (qdiv (1, 4) (qsub (2, 1) (3, 2)))) (3, 2) ∧
    qlt (1, 1) (3, 2) ∧
    qlt (50, 1) (qpow (3, 2) 10) ∧
    qeq (qpow (3, 2) 10) (59049, 1024) := by decide

/-! ## 3. RP Gaussian constant-sector H2 obstruction (report-24 §3 / BL_BOUND) -/

abbrev rpRho : Q := (1, 16)
abbrev rpGammaF : Q := (1, 736)
abbrev rpGammaC : Q := (1, 496)
abbrev rpA : Q := (47, 1472)
abbrev rpD : Q := (77, 1472)
abbrev rpC2 : Q := (675, 1472 * 1472)
abbrev rpE : Q := (1, 31)

theorem rp_sector_values :
    qeq (qdiv (qmul rpRho rpRho) (qsub (3, 1) (qmul (2, 1) rpRho))) rpGammaF ∧
    qeq (qdiv (qmul rpRho rpRho) (qsub (2, 1) rpRho)) rpGammaC ∧
    qeq (qdiv (qadd rpRho rpGammaF) (2, 1)) rpA ∧
    qeq (qdiv (qadd (qmul (5, 1) rpRho) rpGammaF) (6, 1)) rpD ∧
    qeq (qdiv (qmul (qsub rpRho rpGammaF) (qsub rpRho rpGammaF)) (12, 1)) rpC2 ∧
    qeq (qdiv (qadd rpRho rpGammaC) (2, 1)) rpE := by decide

theorem rp_schur_values :
    qeq (qdiv (1, 1) (qsub rpD (qdiv rpC2 rpA))) (47, 2) ∧
    qeq (qdiv rpE (qsub rpA (qdiv rpC2 rpD))) (77, 62) ∧
    qeq (qsub (77, 62) (1, 1)) (15, 62) ∧
    qeq (qsub rpD (qdiv (1, 1) (47, 2))) (qdiv rpC2 rpA) := by decide

/-- The exact determinant at `C_B = 77/62` is negative at finite admissible
    `C_A = 25, 50, 100, 1000`: strict failure of H2. -/
theorem rp_finite_CA_strict_failure :
    (let detAt (CA : Q) : Q :=
       qsub (qmul (qsub rpA (qdiv rpE (77, 62))) (qsub rpD (qdiv (1, 1) CA))) rpC2;
     qlt (detAt (25, 1)) (0, 1) ∧
     qlt (detAt (50, 1)) (0, 1) ∧
     qlt (detAt (100, 1)) (0, 1) ∧
     qlt (detAt (1000, 1)) (0, 1)) := by decide

/-- For `C_A = 25` the frontier constant is strictly above `77/62`. -/
theorem rp_frontier_25 :
    qlt (77, 62)
        (qdiv rpE (qsub rpA (qdiv rpC2 (qsub rpD (qdiv (1, 1) (25, 1)))))) := by decide

theorem rp_10step_product :
    qlt (8, 1) (qpow (77, 62) 10) ∧
    qeq (qpow (77, 62) 10) (qdiv (qpow (77, 1) 10) (qpow (62, 1) 10)) := by decide

/-! ## 4. `4×4` strict-gap certificate (report-01 §2 / H2_CROSS_BOUND §2) -/

theorem strict_gap_T_posdef_I_minus_T :
    -- leading principal minors of T40 and I40mT are positive
    det2 23 6 6 27 = 585 ∧
    det3 23 6 4 6 27 (-5) 4 (-5) 29 > 0 ∧
    det4 23 6 4 (-3) 6 27 (-5) 3 4 (-5) 29 (-4) (-3) 3 (-4) 28 = 421219 ∧
    0 < 17 ∧ 0 < det2 17 (-6) (-6) 13 ∧
    0 < det3 17 (-6) (-4) (-6) 13 5 (-4) 5 11 ∧
    det4 17 (-6) (-4) 3 (-6) 13 5 (-3) (-4) 5 11 4 3 (-3) 4 12 = 12979 := by decide

theorem strict_gap_PSD_2x2 :
    -- S_a - B_c/2 at a = 1/2 scaled by 2240: [[503,469],[469,567]]
    (0 : Int) < 503 + 567 ∧ 0 < det2 503 469 469 567 := by decide

abbrev dot4 (a0 a1 a2 a3 b0 b1 b2 b3 : Int) : Int :=
  a0 * b0 + a1 * b1 + a2 * b2 + a3 * b3

/-- `T40 * V = 40 * 421219 * I`, where `V = 421219 * (40 T)^{-1}` is the
    explicit inverse certificate.  Also records the Gershgorin row sums of
    the lower-right `2×2` block of `T^{-1}`. -/
theorem strict_gap_inverse_and_alpha_U :
    dot4 23 6 4 (-3) 826040 (-219560) (-139080) 92160 = 16848760 ∧
    dot4 23 6 4 (-3) (-219560) 707800 141400 (-79160) = 0 ∧
    dot4 23 6 4 (-3) (-139080) 141400 632880 60360 = 0 ∧
    dot4 23 6 4 (-3) 92160 (-79160) 60360 628720 = 0 ∧
    dot4 6 27 (-5) 3 826040 (-219560) (-139080) 92160 = 0 ∧
    dot4 6 27 (-5) 3 (-219560) 707800 141400 (-79160) = 16848760 ∧
    dot4 6 27 (-5) 3 (-139080) 141400 632880 60360 = 0 ∧
    dot4 6 27 (-5) 3 92160 (-79160) 60360 628720 = 0 ∧
    dot4 4 (-5) 29 (-4) 826040 (-219560) (-139080) 92160 = 0 ∧
    dot4 4 (-5) 29 (-4) (-219560) 707800 141400 (-79160) = 0 ∧
    dot4 4 (-5) 29 (-4) (-139080) 141400 632880 60360 = 16848760 ∧
    dot4 4 (-5) 29 (-4) 92160 (-79160) 60360 628720 = 0 ∧
    dot4 (-3) 3 (-4) 28 826040 (-219560) (-139080) 92160 = 0 ∧
    dot4 (-3) 3 (-4) 28 (-219560) 707800 141400 (-79160) = 0 ∧
    dot4 (-3) 3 (-4) 28 (-139080) 141400 632880 60360 = 0 ∧
    dot4 (-3) 3 (-4) 28 92160 (-79160) 60360 628720 = 16848760 ∧
    -- Gershgorin row sums of the bottom-right block of 421219 * T^{-1}
    139080 + 92160 = 231240 ∧
    141400 + 79160 = 220560 ∧
    632880 + 60360 = 693240 ∧
    60360 + 628720 = 689080 ∧
    231240 ≤ 693240 ∧ 220560 ≤ 693240 ∧ 689080 ≤ 693240 := by decide

/-- Rational strict-gap arithmetic: `2 < beta_L + delta2_L/(2 - alpha_U)`. -/
theorem strict_gap_gram_gt_two :
    qeq (qadd (5174, 3421)
              (qdiv (453682205760, 2306530797493)
                    (qsub (2, 1) (693240, 421219))))
        (412794956616986, 199636223159659) ∧
    qlt (2, 1) (412794956616986, 199636223159659) ∧
    qlt (693240, 421219) (2, 1) := by decide

/-! ## 5. BL / X_avg Gaussian limits (report-09 / BL_BOUND §2) -/

abbrev qBL : Q := (1, 16)   -- limiting cube fraction rho = 1/16
theorem bl_limits :
    qeq (qdiv (qmul (qmul qBL qBL) (qsub (1, 1) qBL))
              (qmul (2, 1) (qmul (qsub (3, 1) (qmul (2, 1) qBL))
                                 (qsub (2, 1) qBL))))
        (15, 45632) ∧
    qeq (qdiv (qmul qBL (qsub (1, 1) qBL))
              (qmul (2, 1) (qsub (3, 1) (qmul (2, 1) qBL))))
        (15, 1472) ∧
    qeq (qdiv (qmul (qmul qBL qBL) (qsub (1, 1) qBL))
              (qadd (1, 1) (qmul qBL (qsub (1, 1) qBL))))
        (15, 4336) ∧
    qeq (qdiv (qmul qBL (qsub (1, 1) qBL))
              (qadd (1, 1) (qmul qBL (qsub (1, 1) qBL))))
        (15, 271) := by decide

theorem bl_coefficients_positive :
    qlt (0, 1) (15, 45632) ∧ qlt (0, 1) (15, 1472) ∧
    qlt (0, 1) (15, 4336) ∧ qlt (0, 1) (15, 271) := by decide

/-! ## 6. New report-022 formal-series closure mismatches -/

theorem w36022_single_Wilson_mismatch :
    qeq (qmul (1, 432) (128, 1)) (128, 432) ∧
    qeq (qdiv (1, 432) (1, 128)) (8, 27) ∧
    qeq (qsub (1, 128) (1, 432)) (19, 3456) := by decide

theorem w36022_two_coupling_chi3_mismatch :
    qeq (qdiv (-5, 13824) (1, 82944)) (-30, 1) ∧
    qeq (qsub (-5, 13824) (1, 82944)) (-31, 82944) := by decide

/-! ## 7. PSTS separation rational bounds (report-05 / SEPARATION_THEOREMS Thm 1) -/

abbrev sepY : Q := (8, 25)
abbrev sepY1000 : Q := (1, 1000)

theorem separation_printed_threshold :
    qlt (qpow sepY 8) (1, 8192) ∧
    qlt (qmul (2, 1) (qpow sepY 8)) (1, 4097) ∧
    qlt (2, 137)
        (qsub (qmul (16, 1) (qsub sepY (qdiv (qmul sepY sepY) (2, 1))))
              (qpow sepY 16)) := by decide

theorem separation_smaller_y :
    qlt (qpow sepY1000 8) (1, 8192) ∧
    qlt (qmul (2, 1) (qpow sepY1000 8)) (1, 4097) ∧
    qlt (2, 137)
        (qsub (qmul (16, 1) (qsub sepY1000 (qdiv (qmul sepY1000 sepY1000) (2, 1))))
              (qpow sepY1000 16)) := by decide

#print axioms interp_endpoints_eq_one
#print axioms interp_CA2_CB_eq
#print axioms interp_gram_eq
#print axioms interp_second_point
#print axioms norm2x2_T_Tc
#print axioms norm2x2_alpha_beta_delta
#print axioms norm2x2_CA2_CB
#print axioms rp_sector_values
#print axioms rp_schur_values
#print axioms rp_finite_CA_strict_failure
#print axioms rp_frontier_25
#print axioms rp_10step_product
#print axioms strict_gap_T_posdef_I_minus_T
#print axioms strict_gap_PSD_2x2
#print axioms strict_gap_inverse_and_alpha_U
#print axioms strict_gap_gram_gt_two
#print axioms bl_limits
#print axioms bl_coefficients_positive
#print axioms w36022_single_Wilson_mismatch
#print axioms w36022_two_coupling_chi3_mismatch
#print axioms separation_printed_threshold
#print axioms separation_smaller_y

end W36
