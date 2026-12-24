import Init

/-!
# YM.W38_389.W38RationalCore

Kernel-checked exact rational / finite Wick-algebra core for report, self-contained
over Lean's `Init` (core `Rat`, `Nat`, `List`; no Mathlib, no `sorry`, no
`axiom`, no `native_decide`).

Scope: this file formalizes exact finite rational identities and arithmetic
counterexample cores reported by report slots report-123/131, report-133, report-170 and
report-201 (and the corrected `/4` versus `/16` margin constant against public
`YM.W37_377.K1star`).  It is NOT a formalization of any 4D SU(2) Wilson
measure-side theorem; those inputs remain `OPEN`.
-/

namespace YM.W38_389

/-! ## 1. `(CB1)` / one-box threshold arithmetic (report-123, report-131) -/

theorem threshold_gap_8192_8194 :
    (1 / 8192 : Rat) - 1 / 8194 = 1 / 33562624 := by
  simp only [Rat.div_def]; grind

theorem threshold_gap_4096_4097 :
    2 * (1 / 8192 : Rat) - 1 / 4097 = 1 / 16781312 := by
  simp only [Rat.div_def]; grind

/-- Exact rank-2 rational margin used in report-123/131 at `x = 1/8192`:
`2x - x^2/(1-x)^2 - 1/4097 = 50311169/1125899856515072 > 0`. -/
theorem rank2_psi_margin :
    2 * (1 / 8192 : Rat) - (1 / 8192 : Rat) ^ 2 / (1 - 1 / 8192 : Rat) ^ 2 - 1 / 4097 =
      50311169 / 1125899856515072 := by
  simp only [Rat.div_def]; grind

theorem rank2_psi_margin_pos :
    (0 : Rat) <
      2 * (1 / 8192 : Rat) - (1 / 8192 : Rat) ^ 2 / (1 - 1 / 8192 : Rat) ^ 2 - 1 / 4097 := by
  rw [rank2_psi_margin]
  simp only [Rat.div_def]; grind

/-- Sharper rational lower certificate `2x - 3x^2 - 1/4097 > 0` at `x = 1/8192`
(report-125 line 108). -/
theorem rank2_psi_margin_quadratic :
    2 * (1 / 8192 : Rat) - 3 * (1 / 8192 : Rat) ^ 2 - 1 / 4097 =
      4093 / 274945015808 := by
  simp only [Rat.div_def]; grind

theorem rank2_psi_margin_quadratic_pos :
    (0 : Rat) <
      2 * (1 / 8192 : Rat) - 3 * (1 / 8192 : Rat) ^ 2 - 1 / 4097 := by
  rw [rank2_psi_margin_quadratic]
  simp only [Rat.div_def]; grind

/-! ## 2. Seam geometry exact polynomials and the 1535 vs 2145 erratum
(report-360 E360-02; report-166/201) -/

def seamRow (n : Rat) : Rat := 64 * n ^ 3 - 216 * n ^ 2 + 248 * n - 97

def seamOffsetRow (n : Rat) : Rat := 4 * n ^ 3 - 18 * n ^ 2 + 28 * n - 15

def rawUnionRow (n : Rat) : Rat := (2 * n - 1) ^ 4 - (2 * n - 4) ^ 4

theorem seamRow_two : seamRow 2 = 47 := by unfold seamRow; grind

theorem seamRow_four : seamRow 4 = 1535 := by unfold seamRow; grind

theorem seamRow_six : seamRow 6 = 7439 := by unfold seamRow; grind

theorem seamRow_eight : seamRow 8 = 20831 := by unfold seamRow; grind

theorem seamRow_ten : seamRow 10 = 44783 := by unfold seamRow; grind

theorem seamOffsetRow_four : seamOffsetRow 4 = 65 := by unfold seamOffsetRow; grind

theorem rawUnionRow_four : rawUnionRow 4 = 2145 := by unfold rawUnionRow; grind

/-- The raw union count `2145` at `n'=4` is not the closed-link fixed-cube row
sum `1535`; the exact polynomial difference is `72 n^2 - 200 n + 143`. -/
theorem seamRow_diff_sixteen_offset (n : Rat) :
    seamRow n - 16 * seamOffsetRow n = 72 * n ^ 2 - 200 * n + 143 := by
  unfold seamRow seamOffsetRow; grind

theorem rawUnionRow_diff_seamRow (n : Rat) :
    rawUnionRow n - seamRow n =
      32 * n ^ 3 - 144 * n ^ 2 + 256 * n - 158 := by
  unfold rawUnionRow seamRow; grind

theorem rawUnionRow_four_ne_seamRow_four : rawUnionRow 4 ≠ seamRow 4 := by
  rw [rawUnionRow_four, seamRow_four]; grind

/-! ## 3. Corrected sharp `/4` margin threshold and sharper tower log bound
(report-201; erratum to public `YM.W37_377.K1star`'s `/16`) -/

def k1starOld (n0 a : Rat) : Rat := n0 * (1 - a) ^ 2 / (16 * (1 + a))

def k1starSharp (n0 a : Rat) : Rat := n0 * (1 - a) ^ 2 / (4 * (1 + a))

theorem k1starSharp_eq_four_old (n0 a : Rat) :
    k1starSharp n0 a = 4 * k1starOld n0 a := by
  unfold k1starSharp k1starOld
  simp only [Rat.div_def]; grind

theorem k1starOld_sample : k1starOld 2 0 = 1 / 8 := by
  unfold k1starOld; simp only [Rat.div_def]; grind

theorem k1starSharp_sample : k1starSharp 2 0 = 1 / 2 := by
  unfold k1starSharp; simp only [Rat.div_def]; grind

theorem k1starSharp_four_times_old_sample :
    k1starSharp 2 0 = 4 * k1starOld 2 0 := by
  rw [k1starSharp_sample, k1starOld_sample]
  simp only [Rat.div_def]; grind

def gammaLogNew (K0 r K1 n0 : Rat) : Rat :=
  2 * (K0 + r * K1) / n0 + 4 * r * K1 ^ 2 / (3 * n0 * (n0 - K1))

def gammaLogOld (K0 r K1 n0 : Rat) : Rat :=
  2 * (K0 + r * K1) / n0 + 8 * r * K1 ^ 2 / (3 * n0 ^ 2)

/-- Exact difference underlying report-201 (0.4): the sharper series bound
coincides with the old bound at `2 K1 = n0` and is strictly smaller below it. -/
theorem gammaLogOld_sub_new {K0 r K1 n0 : Rat} (hKlt : n0 - K1 ≠ 0) :
    gammaLogOld K0 r K1 n0 - gammaLogNew K0 r K1 n0 =
      4 * r * K1 ^ 2 * (n0 - 2 * K1) / (3 * n0 ^ 2 * (n0 - K1)) := by
  unfold gammaLogOld gammaLogNew
  simp only [Rat.div_def]
  grind

theorem gammaLogNew_le_old {K0 r K1 n0 : Rat}
    (hn0 : 0 < n0) (hK1 : 0 ≤ K1) (hK1n : K1 < n0)
    (h2K1 : 2 * K1 ≤ n0) (hr : 0 ≤ r) :
    gammaLogNew K0 r K1 n0 ≤ gammaLogOld K0 r K1 n0 := by
  have hsub : 0 < n0 - K1 := (Rat.lt_iff_sub_pos K1 n0).mp hK1n
  have hKlt : n0 - K1 ≠ 0 := Rat.ne_of_gt hsub
  have hdiff := gammaLogOld_sub_new (K0 := K0) (r := r) (K1 := K1) (n0 := n0) hKlt
  have hn0sq : 0 < n0 ^ 2 := Rat.pow_pos hn0
  have hden : 0 < 3 * n0 ^ 2 * (n0 - K1) :=
    Rat.mul_pos (Rat.mul_pos (by decide : (0 : Rat) < 3) hn0sq) hsub
  have hK2 : 0 ≤ K1 ^ 2 := by
    have hsq : K1 ^ 2 = K1 * K1 := by rw [Rat.pow_succ]; simp
    rw [hsq]; exact Rat.mul_nonneg hK1 hK1
  have h4r : 0 ≤ 4 * r :=
    Rat.mul_nonneg (by decide : (0 : Rat) ≤ 4) hr
  have h4rK : 0 ≤ 4 * r * K1 ^ 2 := Rat.mul_nonneg h4r hK2
  have hgap : 0 ≤ n0 - 2 * K1 := (Rat.le_iff_sub_nonneg (2 * K1) n0).mp h2K1
  have hnum : 0 ≤ 4 * r * K1 ^ 2 * (n0 - 2 * K1) :=
    Rat.mul_nonneg h4rK hgap
  have hnonneg :
      0 ≤ gammaLogOld K0 r K1 n0 - gammaLogNew K0 r K1 n0 := by
    rw [hdiff]
    exact Rat.mul_nonneg hnum (Rat.le_of_lt ((Rat.inv_pos).mpr hden))
  rw [Rat.le_iff_sub_nonneg]
  exact hnonneg

theorem gammaLogNew_eq_old_at_half {K0 r K1 n0 : Rat}
    (h : 2 * K1 = n0) (hKlt : n0 - K1 ≠ 0) :
    gammaLogNew K0 r K1 n0 = gammaLogOld K0 r K1 n0 := by
  have hdiff := gammaLogOld_sub_new (K0 := K0) (r := r) (K1 := K1) (n0 := n0) hKlt
  have hzero : gammaLogOld K0 r K1 n0 - gammaLogNew K0 r K1 n0 = 0 := by
    rw [hdiff, h]
    simp only [Rat.div_def]; grind
  grind

theorem gammaLogNew_sample : gammaLogNew 0 2 (1 / 2) 2 = 11 / 9 := by
  unfold gammaLogNew; simp only [Rat.div_def]; grind

theorem gammaLogOld_sample : gammaLogOld 0 2 (1 / 2) 2 = 4 / 3 := by
  unfold gammaLogOld; simp only [Rat.div_def]; grind

/-! ## 4. Composite KP budget boundary counterexample (report-131 §3) -/

/-- With a rational bracket `2717/1000 < e < 25/9` (valid for Euler's `e`),
the two KP legs `u = v = 9/200` satisfy `||u|| + ||v|| < 1/4` but after
product composition `u + v + uv` has norm `> 1/4` at `a = 1`. -/
theorem kp_budget_cross {e : Rat}
    (he_lo : (2717 / 1000 : Rat) < e) (he_hi : e < 25 / 9) :
    2 * (9 / 200 : Rat) * e < 1 / 4 ∧
      (1 / 4 : Rat) < (9 / 200 + 9 / 200 + (9 / 200 : Rat) ^ 2) * e := by
  constructor
  · have hpos : (0 : Rat) < 2 * (9 / 200) := by
      simp only [Rat.div_def]; grind
    have h1 : 2 * (9 / 200 : Rat) * e < 2 * (9 / 200) * (25 / 9) :=
      Rat.mul_lt_mul_of_pos_left he_hi hpos
    have hval : 2 * (9 / 200 : Rat) * (25 / 9) = 1 / 4 := by
      simp only [Rat.div_def]; grind
    rwa [hval] at h1
  · have hpos : (0 : Rat) < (9 / 200 + 9 / 200 + (9 / 200 : Rat) ^ 2) := by
      simp only [Rat.div_def]; grind
    have h1 : (9 / 200 + 9 / 200 + (9 / 200 : Rat) ^ 2) * (2717 / 1000) <
        (9 / 200 + 9 / 200 + (9 / 200 : Rat) ^ 2) * e :=
      Rat.mul_lt_mul_of_pos_left he_lo hpos
    have hval : (1 / 4 : Rat) <
        (9 / 200 + 9 / 200 + (9 / 200 : Rat) ^ 2) * (2717 / 1000) := by
      simp only [Rat.div_def]; grind
    grind

/-! ## 5. Final rational inequality in the `Z_7` `(UCA*) ⇏ (CF)_SN` counterexample
(report-133 §1.3) -/

theorem z7_final_rational_inequality {e : Rat}
    (he : (27 / 10 : Rat) < e) (hepos : 0 < e) :
    (1 / 4 : Rat) / e ^ 2 < 9 / 175 := by
  have h27 : (0 : Rat) < 27 / 10 := by simp only [Rat.div_def]; grind
  have he2 : (27 / 10 : Rat) ^ 2 < e ^ 2 := by
    have hsq1 : (27 / 10 : Rat) ^ 2 = (27 / 10) * (27 / 10) := by
      rw [Rat.pow_succ]; simp
    have hsq2 : e ^ 2 = e * e := by rw [Rat.pow_succ]; simp
    rw [hsq1, hsq2]
    have hstep1 : (27 / 10 : Rat) * (27 / 10) < (27 / 10) * e :=
      Rat.mul_lt_mul_of_pos_left he h27
    have hstep2 : (27 / 10 : Rat) * e < e * e :=
      Rat.mul_lt_mul_of_pos_right he hepos
    grind
  have he2pos : 0 < e ^ 2 := Rat.pow_pos hepos
  rw [Rat.div_lt_iff he2pos]
  have hstep : (9 / 175 : Rat) * (27 / 10) ^ 2 < (9 / 175) * e ^ 2 := by
    have hp : (0 : Rat) < 9 / 175 := by simp only [Rat.div_def]; grind
    exact Rat.mul_lt_mul_of_pos_left he2 hp
  have hbase : (1 / 4 : Rat) < (9 / 175) * (27 / 10) ^ 2 := by
    simp only [Rat.div_def]; grind
  grind

/-! ## 6. Finite Wick algebra: cross-`A` seam orthogonality counterexample
(report-170; overturns the report sign-Gram assumption `A ≠ A' ⇒ ⟨W_A,W_A'⟩ = 0`) -/

/-- Exponents of four independent standard normal fine variables
`φ_{e,0}, φ_{e,1}, φ_{f,0}, φ_{f,1}`. -/
structure Mono where
  e0 : Nat
  e1 : Nat
  e2 : Nat
  e3 : Nat

abbrev Poly := List (Rat × Mono)

def gaussMoment : Nat → Rat
  | 0 => 1
  | 1 => 0
  | n + 2 => ((n + 1 : Nat) : Rat) * gaussMoment n

def monoMoment (m : Mono) : Rat :=
  gaussMoment m.e0 * gaussMoment m.e1 * gaussMoment m.e2 * gaussMoment m.e3

def padd (p q : Poly) : Poly := p ++ q

def pscale (c : Rat) (p : Poly) : Poly :=
  p.map (fun t => (c * t.1, t.2))

def monoAdd (m n : Mono) : Mono :=
  ⟨m.e0 + n.e0, m.e1 + n.e1, m.e2 + n.e2, m.e3 + n.e3⟩

def pmul (p q : Poly) : Poly :=
  p.flatMap (fun a => q.map (fun b => (a.1 * b.1, monoAdd a.2 b.2)))

def peval (p : Poly) : Rat :=
  (p.map (fun t => t.1 * monoMoment t.2)).foldl (· + ·) 0

def vx0 : Poly := [(1, ⟨1, 0, 0, 0⟩)]
def vx1 : Poly := [(1, ⟨0, 1, 0, 0⟩)]
def vy0 : Poly := [(1, ⟨0, 0, 1, 0⟩)]
def vy1 : Poly := [(1, ⟨0, 0, 0, 1⟩)]

def sx := padd vx0 vx1
def sy := padd vy0 vy1

/-- `W_{e,+}` for `α = (1,1)` in rational fine variables:
`(1/2) φ_{e,1}(φ_{f,0}+φ_{f,1}) - (1/4)(φ_{e,0}+φ_{e,1})(φ_{f,0}+φ_{f,1})`. -/
def W_e_plus : Poly :=
  padd (pscale (1 / 2) (pmul vx1 sy))
       (pscale (-1 / 4) (pmul sx sy))

def W_e_minus : Poly :=
  padd (pscale (1 / 2) (pmul vx0 sy))
       (pscale (-1 / 4) (pmul sx sy))

/-- `W_{e,f,++}` for `α = (1,1)`. -/
def W_ef_pp : Poly :=
  padd (pscale (1 / 2) (pmul vx1 vy1))
       (pscale (-1 / 8) (pmul sx sy))

/-- `W_{e,f,-+}` for `α = (1,1)` (incompatible with `W_{e,+}` on `e`). -/
def W_ef_mp : Poly :=
  padd (pscale (1 / 2) (pmul vx0 vy1))
       (pscale (-1 / 8) (pmul sx sy))

theorem wick_norm_We : peval (pmul W_e_plus W_e_plus) = 1 / 4 := by
  simp [peval, pmul, padd, pscale, monoAdd, monoMoment, gaussMoment,
    W_e_plus, vx0, vx1, vy0, vy1, sx, sy]
  grind

theorem wick_opposite_We : peval (pmul W_e_plus W_e_minus) = -1 / 4 := by
  simp [peval, pmul, padd, pscale, monoAdd, monoMoment, gaussMoment,
    W_e_plus, W_e_minus, vx0, vx1, vy0, vy1, sx, sy]
  grind

theorem wick_norm_Wef : peval (pmul W_ef_pp W_ef_pp) = 3 / 16 := by
  simp [peval, pmul, padd, pscale, monoAdd, monoMoment, gaussMoment,
    W_ef_pp, vx0, vx1, vy0, vy1, sx, sy]
  grind

theorem wick_opposite_Wef : peval (pmul W_ef_pp W_ef_mp) = -1 / 16 := by
  simp [peval, pmul, padd, pscale, monoAdd, monoMoment, gaussMoment,
    W_ef_pp, W_ef_mp, vx0, vx1, vy0, vy1, sx, sy]
  grind

/-- Cross-`A` compatible overlap: `⟨W_{e,+}, W_{ef,++}⟩ = +1/8 ≠ 0`. -/
theorem wick_cross_A_compatible :
    peval (pmul W_e_plus W_ef_pp) = 1 / 8 := by
  simp [peval, pmul, padd, pscale, monoAdd, monoMoment, gaussMoment,
    W_e_plus, W_ef_pp, vx0, vx1, vy0, vy1, sx, sy]
  grind

/-- Cross-`A` incompatible overlap: `⟨W_{e,+}, W_{ef,-+}⟩ = -1/8`. -/
theorem wick_cross_A_incompatible :
    peval (pmul W_e_plus W_ef_mp) = -1 / 8 := by
  simp [peval, pmul, padd, pscale, monoAdd, monoMoment, gaussMoment,
    W_e_plus, W_ef_mp, vx0, vx1, vy0, vy1, sx, sy]
  grind

/-- The exact counterexample to `A`-seam orthogonality used in report-113/117's
sign-Gram proof: two distinct cut sets `A={e}`, `B={e,f}` have nonzero inner
product (`1/8`). -/
theorem seam_orthogonality_fails :
    peval (pmul W_e_plus W_ef_pp) ≠ 0 := by
  rw [wick_cross_A_compatible]
  simp only [Rat.div_def]; grind

/-! ## 7. Fixed-`T` sign-Gram obstruction arithmetic (report-170 §1.3) -/

def tBlockExcess (n : Rat) : Rat := 2 * (n - 2) * n ^ 2

theorem tBlockExcess_six : tBlockExcess 6 = 288 := by
  unfold tBlockExcess; grind

theorem tBlockExcess_six_eq_four_thirds :
    tBlockExcess 6 = (4 / 3 : Rat) * (6 : Rat) ^ 3 := by
  unfold tBlockExcess; grind

theorem tBlockExcess_six_exceeds_cube :
    (6 : Rat) ^ 3 < tBlockExcess 6 := by
  unfold tBlockExcess; grind

theorem total_pair_excess_six :
    tBlockExcess 6 / 7 = (4 / 21 : Rat) * (6 : Rat) ^ 3 := by
  unfold tBlockExcess
  simp only [Rat.div_def]; grind

/-! ## 8. Cubical spin-network amplitude arithmetic (report-131 §4) -/

theorem naive_cube_four :
    ((1 / 16 : Rat) ^ 4) = 1 / 65536 := by
  simp only [Rat.div_def]; grind

/-- The `2×2×1` four-cube box amplitude `1/16384` differs from the naive
`16^{-4} = 1/65536` extrapolation. -/
theorem box_2x2x1_ne_naive :
    (1 / 16384 : Rat) ≠ (1 / 16 : Rat) ^ 4 := by
  rw [naive_cube_four]
  simp only [Rat.div_def]; grind

end YM.W38_389
