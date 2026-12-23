import Init

/-!
# YM.W38_185.FibreCore

Self-contained Lean 4 (core `Rat` only, no Mathlib) formalization of the
rational/finite core of the report-185 campaign C11 deliverables:

1. Sharp scalar fibre/Schur dictionary for the block operator
   `T = [[A, C], [C, D]]`: `S_V = D - C^2/A`, `alpha_D = 1/D`,
   `alpha = 1/S_V`, `kappa = C^2/(A D)`, `Lambda = C^2/A`, `tau = D`.
   Proves `S_V = D (1 - kappa)`, `alpha_D <= alpha = alpha_D/(1-kappa)`,
   and the exact weighted-vs-M2 scalar identities
   `Lambda/tau = kappa = alpha_D * Lambda`.
2. Exact rational evaluation of the sharp positive-definite family S1'
   (`A=1, C=1/n, D=2/n^2`): `kappa=1/2`, `Lambda=1/n^2`, `alpha_D=n^2/2`,
   `alpha=n^2`, weighted constant `n^2 Lambda = 1`.
3. Exact rational core of the local nearest-neighbor reflection-positive
   Gaussian counterexample (4D antiferromagnetic precision `J = a I + c A`,
   cube side `n'=2`): the staggered mode eigenvalue
   `lambda_* = (a - 2 d c)/(a - d c)`; for `d=4, a=1, c=(1-delta)/8`
   this is `2 delta/(1+delta) < 2 delta` with `1/lambda_* = (1+delta)/(2 delta)`,
   and the integer certificate `(a,c)=(8000,999)` gives `lambda_* = 2/1001`.
4. Exact rational constant-mode RP-Gaussian values at `rho = 1/16`:
   `kappa = 675/3619`, `D_0 = 77/1472`, `alpha_D = 1472/77`,
   `Lambda = 675/69184`.

No `sorry`, no axioms beyond Lean's standard kernel; uses `import Init` only.
-/

namespace YM.W38_185

/-! ## Rational order/field helpers -/

theorem rat_sq_nonneg (x : Rat) : 0 ≤ x ^ 2 := by
  have h2 : x ^ 2 = x * x := by rw [Rat.pow_succ]; simp
  rw [h2]
  rcases Rat.nonneg_total x with h | h
  · exact Rat.mul_nonneg h h
  · have hx : -x * -x = x * x := by grind
    rw [← hx]
    exact Rat.mul_nonneg h h

theorem rat_div_pos {a b : Rat} (ha : 0 < a) (hb : 0 < b) : 0 < a / b := by
  rw [Rat.div_def]
  exact Rat.mul_pos ha ((Rat.inv_pos).mpr hb)

theorem rat_div_nonneg {a b : Rat} (ha : 0 ≤ a) (hb : 0 < b) : 0 ≤ a / b := by
  rw [Rat.div_def]
  exact Rat.mul_nonneg ha (Rat.le_of_lt ((Rat.inv_pos).mpr hb))

theorem rat_div_le_iff {a b c : Rat} (hb : 0 < b) : a / b ≤ c ↔ a ≤ c * b := by
  constructor
  · intro h
    have h1 := Rat.mul_le_mul_of_nonneg_right h (Rat.le_of_lt hb)
    have h2 : (a / b) * b = a := by
      rw [Rat.div_def, Rat.mul_assoc, Rat.inv_mul_cancel _ (Rat.ne_of_gt hb), Rat.mul_one]
    rwa [h2] at h1
  · intro h
    have h' : a * b⁻¹ ≤ (c * b) * b⁻¹ :=
      Rat.mul_le_mul_of_nonneg_right h (Rat.le_of_lt ((Rat.inv_pos).mpr hb))
    have h2 : (c * b) * b⁻¹ = c := by
      rw [Rat.mul_assoc, Rat.mul_inv_cancel _ (Rat.ne_of_gt hb), Rat.mul_one]
    have h3 : a * b⁻¹ = a / b := rfl
    rwa [h3, h2] at h'

theorem rat_le_div_iff {a b c : Rat} (hc : 0 < c) : a ≤ b / c ↔ a * c ≤ b := by
  constructor
  · intro h
    have h1 := Rat.mul_le_mul_of_nonneg_right h (Rat.le_of_lt hc)
    have h2 : (b / c) * c = b := by
      rw [Rat.div_def, Rat.mul_assoc, Rat.inv_mul_cancel _ (Rat.ne_of_gt hc), Rat.mul_one]
    rwa [h2] at h1
  · intro h
    have h' : a * c * c⁻¹ ≤ b * c⁻¹ :=
      Rat.mul_le_mul_of_nonneg_right h (Rat.le_of_lt ((Rat.inv_pos).mpr hc))
    have h2 : a * c * c⁻¹ = a := by
      rw [Rat.mul_assoc, Rat.mul_inv_cancel _ (Rat.ne_of_gt hc), Rat.mul_one]
    have h3 : b * c⁻¹ = b / c := rfl
    rwa [h2, h3] at h'

theorem rat_le_of_inv_le_inv {a b : Rat} (ha : 0 < a) (hb : 0 < b)
    (h : 1 / a ≤ 1 / b) : b ≤ a := by
  have h1 := Rat.mul_le_mul_of_nonneg_right h (Rat.le_of_lt ha)
  have h2 : (1 / a) * a = 1 := by grind
  have h3 : (1 / b) * a = a / b := by grind
  rw [h2, h3] at h1
  have h4 := Rat.mul_le_mul_of_nonneg_right h1 (Rat.le_of_lt hb)
  have h5 : 1 * b = b := Rat.one_mul b
  have h6 : (a / b) * b = a := by grind
  rw [h5, h6] at h4
  exact h4

theorem rat_div_le_div_left {a b c : Rat} (ha : 0 ≤ a) (hc : 0 < c) (h : c ≤ b) :
    a / b ≤ a / c := by
  have hb0 : 0 ≤ b := Rat.le_trans (Rat.le_of_lt hc) h
  have hbne : 0 ≠ b := by
    intro h0b
    rw [← h0b] at h
    have hc0 : c = 0 := Rat.le_antisymm h (Rat.le_of_lt hc)
    rw [hc0] at hc
    exact Rat.lt_irrefl hc
  have hbpos : 0 < b := Rat.lt_of_le_of_ne hb0 hbne
  have hbc : 1 ≤ b / c := by
    rw [rat_le_div_iff hc, Rat.one_mul]
    exact h
  have hmul : a ≤ a * (b / c) := by
    have := Rat.mul_le_mul_of_nonneg_left hbc ha
    rwa [Rat.mul_one] at this
  have heq : a * (b / c) = (a / c) * b := by grind
  rw [rat_div_le_iff hbpos]
  rw [← heq]
  exact hmul

/-! ## Scalar block dictionary for the fibre/Schur/weighted-M2 comparison -/

/-- Scalar positive block `T = [[A,C],[C,D]]`. -/
structure BlockF where
  A : Rat
  C : Rat
  D : Rat

namespace BlockF

/-- Schur complement `S_V = D - C^2 / A`. -/
def SV (B : BlockF) : Rat := B.D - B.C ^ 2 / B.A

/-- Fibre margin reciprocal `alpha_D = 1/D`. -/
def alphaD (B : BlockF) : Rat := 1 / B.D

/-- Schur margin reciprocal `alpha = 1/S_V`. -/
def alpha (B : BlockF) : Rat := 1 / B.SV

/-- Leakage `kappa = C^2 / (A D)`. -/
def kappa (B : BlockF) : Rat := B.C ^ 2 / (B.A * B.D)

/-- Weighted coherence constant `Lambda = C^2 / A`. -/
def Lambda (B : BlockF) : Rat := B.C ^ 2 / B.A

/-- Fibre upper scale `tau = D`. -/
def tau (B : BlockF) : Rat := B.D

/-- `det = A D - C^2`. -/
def det (B : BlockF) : Rat := B.A * B.D - B.C ^ 2

/-- Exact Schur factorisation `S_V = D (1 - kappa)`. -/
theorem SV_eq (B : BlockF) (hA : B.A ≠ 0) (hD : B.D ≠ 0) :
    B.SV = B.D * (1 - B.kappa) := by
  unfold BlockF.SV BlockF.kappa
  simp only [Rat.div_def]
  grind

theorem kappa_lt_one {B : BlockF} (hA : 0 < B.A) (hD : 0 < B.D)
    (hdet : 0 < B.det) : B.kappa < 1 := by
  have hAne : B.A ≠ 0 := Rat.ne_of_gt hA
  have hDne : B.D ≠ 0 := Rat.ne_of_gt hD
  have hAD : 0 < B.A * B.D := Rat.mul_pos hA hD
  have hdiff : 1 - B.kappa = B.det / (B.A * B.D) := by
    unfold BlockF.kappa BlockF.det
    simp only [Rat.div_def]
    grind
  have hpos : 0 < 1 - B.kappa := by
    rw [hdiff]
    exact rat_div_pos hdet hAD
  grind

theorem SV_pos {B : BlockF} (hA : 0 < B.A) (hD : 0 < B.D)
    (hdet : 0 < B.det) : 0 < B.SV := by
  have hAne : B.A ≠ 0 := Rat.ne_of_gt hA
  have hDne : B.D ≠ 0 := Rat.ne_of_gt hD
  have hS := B.SV_eq hAne hDne
  have hk := B.kappa_lt_one hA hD hdet
  have hDpos : 0 < B.D := hD
  have h1 : 0 < 1 - B.kappa := by grind
  rw [hS]
  exact Rat.mul_pos hDpos h1

/-- `alpha_D <= alpha`, with equality iff `C = 0` in the scalar block. -/
theorem alphaD_le_alpha {B : BlockF} (hA : 0 < B.A) (hD : 0 < B.D)
    (hdet : 0 < B.det) : B.alphaD ≤ B.alpha := by
  have hDne : B.D ≠ 0 := Rat.ne_of_gt hD
  have hS := B.SV_eq (Rat.ne_of_gt hA) (Rat.ne_of_gt hD)
  have hk := B.kappa_lt_one hA hD hdet
  have hle : B.SV ≤ B.D := by
    rw [hS]
    have hnon : 0 ≤ B.D * B.kappa :=
      Rat.mul_nonneg (Rat.le_of_lt hD) (by
        unfold BlockF.kappa
        exact rat_div_nonneg (rat_sq_nonneg B.C) (Rat.mul_pos hA hD))
    grind
  have hSpos : 0 < B.SV := B.SV_pos hA hD hdet
  exact rat_div_le_div_left (by grind : (0 : Rat) ≤ 1) hSpos hle

/-- Exact Schur reciprocal identity `alpha = alpha_D / (1 - kappa)`. -/
theorem alpha_eq {B : BlockF} (hA : 0 < B.A) (hD : 0 < B.D)
    (hdet : 0 < B.det) :
    B.alpha = B.alphaD / (1 - B.kappa) := by
  have hAne : B.A ≠ 0 := Rat.ne_of_gt hA
  have hDne : B.D ≠ 0 := Rat.ne_of_gt hD
  have hS := B.SV_eq hAne hDne
  unfold BlockF.alpha BlockF.alphaD
  rw [hS]
  have h1 : 1 - B.kappa ≠ 0 := by
    have := B.kappa_lt_one hA hD hdet
    grind
  simp only [Rat.div_def]
  grind

/-- Exact scalar weighted-vs-M2 identities: `Lambda/tau = kappa = alpha_D Lambda`. -/
theorem fibre_identities {B : BlockF} (hA : 0 < B.A) (hD : 0 < B.D) :
    B.Lambda / B.tau = B.kappa ∧ B.kappa = B.alphaD * B.Lambda := by
  have hAne : B.A ≠ 0 := Rat.ne_of_gt hA
  have hDne : B.D ≠ 0 := Rat.ne_of_gt hD
  unfold BlockF.Lambda BlockF.tau BlockF.kappa BlockF.alphaD
  constructor
  · simp only [Rat.div_def]; grind
  · simp only [Rat.div_def]; grind

/-- Combined sharp scalar fibre dictionary. -/
theorem fibre_dictionary {B : BlockF} (hA : 0 < B.A) (hD : 0 < B.D)
    (hdet : 0 < B.det) :
    B.kappa < 1 ∧ B.alphaD ≤ B.alpha ∧
    B.alpha = B.alphaD / (1 - B.kappa) ∧
    B.Lambda / B.tau = B.kappa ∧
    B.kappa = B.alphaD * B.Lambda := by
  refine ⟨B.kappa_lt_one hA hD hdet, B.alphaD_le_alpha hA hD hdet,
    B.alpha_eq hA hD hdet, ?_, ?_⟩
  · exact (B.fibre_identities hA hD).1
  · exact (B.fibre_identities hA hD).2

end BlockF

/-! ## Sharp positive-definite family S1': `(A,C,D) = (1, 1/n, 2/n^2)` -/

/-- `S1'` block with parameter `n` (`n` nonzero). -/
def s1p (n : Rat) : BlockF :=
  { A := 1, C := 1 / n, D := 2 / (n ^ 2) }

theorem s1p_kappa {n : Rat} (hn : n ≠ 0) : (s1p n).kappa = 1 / 2 := by
  unfold s1p BlockF.kappa
  simp only [Rat.div_def]
  grind

theorem s1p_Lambda {n : Rat} (hn : n ≠ 0) : (s1p n).Lambda = 1 / (n ^ 2) := by
  unfold s1p BlockF.Lambda
  simp only [Rat.div_def]
  grind

theorem s1p_alphaD {n : Rat} (hn : n ≠ 0) : (s1p n).alphaD = n ^ 2 / 2 := by
  unfold s1p BlockF.alphaD
  simp only [Rat.div_def]
  grind

theorem s1p_alpha {n : Rat} (hn : n ≠ 0) : (s1p n).alpha = n ^ 2 := by
  unfold s1p BlockF.alpha BlockF.SV
  simp only [Rat.div_def]
  grind

theorem s1p_det_pos {n : Rat} (hn : 0 < n) : 0 < (s1p n).det := by
  unfold s1p BlockF.det
  have hn2 : 0 < n ^ 2 := Rat.pow_pos hn
  have h1 : (0 : Rat) < 1 / n := rat_div_pos (by grind) hn
  have h2 : 0 < (1 / n) ^ 2 := Rat.pow_pos h1
  have hD : 0 < 2 / (n ^ 2) := rat_div_pos (by grind) hn2
  have hmul : (1 : Rat) * (2 / n ^ 2) - (1 / n) ^ 2 =
      2 / n ^ 2 - 1 / n ^ 2 := by simp only [Rat.div_def]; grind
  rw [hmul]
  have hpos : 0 < 1 / n ^ 2 := rat_div_pos (by grind) hn2
  grind

theorem s1p_weighted_constant {n : Rat} (hn : n ≠ 0) :
    n ^ 2 * (s1p n).Lambda = 1 := by
  rw [s1p_Lambda hn]
  simp only [Rat.div_def]
  grind

/-! ## Local reflection-positive Gaussian counterexample: exact scalar core -/

/-- Staggered-mode eigenvalue `lambda_* = (a - 2 d c)/(a - d c)` for cube side `n'=2`
on the `d`-dimensional torus with nearest-neighbor precision `J = a I + c A`. -/
def lamStar (d a c : Rat) : Rat := (a - 2 * d * c) / (a - d * c)

/-- For `d=4, a=1, c=(1-delta)/8`, the staggered eigenvalue is `2 delta/(1+delta)`. -/
theorem lamStar_4d_param (delta : Rat) (hd : 1 + delta ≠ 0) :
    lamStar 4 1 ((1 - delta) / 8) = 2 * delta / (1 + delta) := by
  unfold lamStar
  simp only [Rat.div_def]
  grind

theorem lamStar_4d_pos {delta : Rat} (hdelta : 0 < delta) :
    0 < lamStar 4 1 ((1 - delta) / 8) := by
  have hd : 1 + delta ≠ 0 := by grind
  rw [lamStar_4d_param delta hd]
  have hden : 0 < 1 + delta := by grind
  exact rat_div_pos (Rat.mul_pos (by grind) hdelta) hden

theorem lamStar_4d_lt_two_delta {delta : Rat} (hdelta : 0 < delta) :
    lamStar 4 1 ((1 - delta) / 8) < 2 * delta := by
  have hd : 1 + delta ≠ 0 := by grind
  rw [lamStar_4d_param delta hd]
  have hpos : 0 < 2 * delta := Rat.mul_pos (by grind) hdelta
  have hden : 0 < 1 + delta := by grind
  have hsub : 2 * delta - 2 * delta / (1 + delta) = (2 * delta * delta) / (1 + delta) := by
    simp only [Rat.div_def]; grind
  have hpos2 : 0 < (2 * delta * delta) / (1 + delta) := by
    apply rat_div_pos
    · exact Rat.mul_pos hpos hdelta
    · exact hden
  have : 0 < 2 * delta - 2 * delta / (1 + delta) := by
    rw [hsub]; exact hpos2
  grind

theorem lamStar_4d_alpha_bound {delta : Rat} (hdelta : 0 < delta) :
    (1 : Rat) / (2 * delta) < 1 / lamStar 4 1 ((1 - delta) / 8) := by
  have hd : 1 + delta ≠ 0 := by grind
  have hpos := lamStar_4d_pos hdelta
  rw [lamStar_4d_param delta hd]
  have hden : 0 < 1 + delta := by grind
  have h2d : 0 < 2 * delta := Rat.mul_pos (by grind) hdelta
  have hEq : 1 / (2 * delta / (1 + delta)) = (1 + delta) / (2 * delta) := by
    simp only [Rat.div_def]; grind
  rw [hEq]
  have hsub : (1 + delta) / (2 * delta) - 1 / (2 * delta) = delta / (2 * delta) := by
    simp only [Rat.div_def]; grind
  have hpos2 : 0 < delta / (2 * delta) := rat_div_pos hdelta h2d
  have : 0 < (1 + delta) / (2 * delta) - 1 / (2 * delta) := by
    rw [hsub]; exact hpos2
  grind

theorem lamStar_integer_certificate :
    lamStar 4 8000 999 = 2 / 1001 ∧
    (8000 : Rat) - 8 * 999 = 8 ∧
    (8000 : Rat) - 4 * 999 = 4004 ∧
    (8 : Rat) / 4004 = 2 / 1001 ∧
    (8000 : Rat) - 8 * 999 > 0 ∧
    (8000 : Rat) - 4 * 999 > 0 := by
  unfold lamStar
  refine ⟨?_, by grind, by grind, by grind, by grind, by grind⟩
  simp only [Rat.div_def]
  grind

/-! ## Exact rational constant-mode RP-Gaussian values at `rho = 1/16` -/

def rpR (rho : Rat) : Rat := rho / (3 - 2 * rho)
def rpD (rho : Rat) : Rat := (5 * rho + rho * rpR rho) / 6
def rpCsq (rho : Rat) : Rat := (-rho + rho * rpR rho) ^ 2 / 12
def rpA (rho : Rat) : Rat := (rho + rho * rpR rho) / 2
def rpKappa (rho : Rat) : Rat := rpCsq rho / (rpA rho * rpD rho)
def rpLambda (rho : Rat) : Rat := rpCsq rho / rpA rho

theorem rp_1_16_values :
    rpR (1 / 16) = 1 / 46 ∧
    rpD (1 / 16) = 77 / 1472 ∧
    rpA (1 / 16) = 47 / 1472 ∧
    rpKappa (1 / 16) = 675 / 3619 ∧
    rpLambda (1 / 16) = 675 / 69184 ∧
    (1 : Rat) / rpD (1 / 16) = 1472 / 77 := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · unfold rpR; simp only [Rat.div_def]; grind
  · unfold rpD rpR; simp only [Rat.div_def]; grind
  · unfold rpA rpR; simp only [Rat.div_def]; grind
  · unfold rpKappa rpCsq rpA rpD rpR; simp only [Rat.div_def]; grind
  · unfold rpLambda rpCsq rpA rpR; simp only [Rat.div_def]; grind
  · rw [(show rpD (1 / 16) = 77 / 1472 by
      unfold rpD rpR; simp only [Rat.div_def]; grind)]
    simp only [Rat.div_def]
    grind

end YM.W38_185

#print axioms YM.W38_185.BlockF.fibre_dictionary
#print axioms YM.W38_185.s1p_kappa
#print axioms YM.W38_185.s1p_alpha
#print axioms YM.W38_185.lamStar_4d_pos
#print axioms YM.W38_185.lamStar_4d_lt_two_delta
#print axioms YM.W38_185.lamStar_4d_alpha_bound
#print axioms YM.W38_185.lamStar_integer_certificate
#print axioms YM.W38_185.rp_1_16_values
