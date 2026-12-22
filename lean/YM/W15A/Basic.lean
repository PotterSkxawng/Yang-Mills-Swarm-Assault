import Mathlib

/-!
# report: elementary exponential/polynomial absorption lemmas

These lemmas are the analytic scalar core of report Theorem A, Steps 3-4:
`(1 + t) exp(-m t)` is uniformly bounded by `1 + 1/m`, and can be absorbed
into `exp(-(m - η) t)` for every `0 < η < m`.

No `sorry`, no axioms, no `native_decide`.
-/

namespace YM.W15A

/-- `(1 + t) exp(-η t) ≤ 1 + 1/η` for `η > 0`, `t ≥ 0`. -/
lemma one_add_mul_exp_neg_le {η t : ℝ} (hη : 0 < η) (ht : 0 ≤ t) :
    (1 + t) * Real.exp (-η * t) ≤ 1 + 1 / η := by
  have hexp_le_one : Real.exp (-η * t) ≤ 1 := by
    simpa using Real.exp_le_exp.mpr (show -η * t ≤ 0 by nlinarith)
  have hx : η * t ≤ Real.exp (η * t) := by
    have h := Real.add_one_le_exp (η * t)
    linarith
  have hpos : 0 < Real.exp (-η * t) := Real.exp_pos _
  have hmul0 : η * t * Real.exp (-η * t) ≤
      Real.exp (η * t) * Real.exp (-η * t) :=
    mul_le_mul_of_nonneg_right hx (le_of_lt hpos)
  have hmul1 : Real.exp (η * t) * Real.exp (-η * t) = 1 := by
    rw [← Real.exp_add]
    have hzero : η * t + -η * t = 0 := by ring
    rw [hzero, Real.exp_zero]
  have hmul : η * t * Real.exp (-η * t) ≤ 1 := by
    rwa [hmul1] at hmul0
  have htexp : t * Real.exp (-η * t) ≤ 1 / η := by
    rw [le_div_iff₀ hη]
    nlinarith [hmul]
  calc
    (1 + t) * Real.exp (-η * t)
        = Real.exp (-η * t) + t * Real.exp (-η * t) := by ring
    _ ≤ 1 + 1 / η := add_le_add hexp_le_one htexp

/-- Absorb a linear polynomial prefactor at rate `m` into an exponential
bound at every smaller rate `m - η`. -/
lemma poly_exp_absorb {m η t : ℝ} (hη : 0 < η) (_hηm : η < m) (ht : 0 ≤ t) :
    (1 + t) * Real.exp (-m * t) ≤
      (1 + 1 / η) * Real.exp (-(m - η) * t) := by
  have h := one_add_mul_exp_neg_le hη ht
  have hexp : Real.exp (-m * t) =
      Real.exp (-η * t) * Real.exp (-(m - η) * t) := by
    rw [← Real.exp_add]
    congr 1
    ring
  rw [hexp]
  calc
    (1 + t) * (Real.exp (-η * t) * Real.exp (-(m - η) * t))
        = ((1 + t) * Real.exp (-η * t)) * Real.exp (-(m - η) * t) := by ring
    _ ≤ (1 + 1 / η) * Real.exp (-(m - η) * t) :=
        mul_le_mul_of_nonneg_right h (le_of_lt (Real.exp_pos _))

/-- Uniform boundedness of the local covariance profile
`(1 + s) exp(-m s)` on `s ≥ 0`. -/
lemma poly_exp_nonneg {m t : ℝ} (ht : 0 ≤ t) :
    0 ≤ (1 + t) * Real.exp (-m * t) := by
  have h1 : (0 : ℝ) ≤ 1 + t := by linarith
  exact mul_nonneg h1 (le_of_lt (Real.exp_pos _))

lemma poly_exp_le {m t : ℝ} (hm : 0 < m) (ht : 0 ≤ t) :
    (1 + t) * Real.exp (-m * t) ≤ 1 + 1 / m :=
  one_add_mul_exp_neg_le hm ht

/-- Pointwise positivity of the exponential on `ℝ≥0`. -/
lemma exp_neg_pos (m : ℝ) (t : ℝ) : 0 < Real.exp (-m * t) := Real.exp_pos _

end YM.W15A
