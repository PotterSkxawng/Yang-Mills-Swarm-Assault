import Init

/-!
# UV-wing rational/finite algebraic core (Campaign C16)

Self-contained Lean 4 development (`import Init` only) under the pinned
toolchain `leanprover/lean4:v4.37.0-rc2`.  No `sorry`, no custom axioms.

Scope: model-class finite/algebraic cores only (Campaign C16, items C16-L3
and C16-L6, with the finite kernel of C16-L1).  Actual 4D SU(2) Wilson
(GC*_1)/(CD-poly-W)/(CD-subexp-subseq-W)/(SVG-W) remains OPEN.
-/

namespace UVWingCore

/-! ## 0. Elementary rational helpers -/

theorem rat_sq_nonneg (x : Rat) : 0 ≤ x ^ 2 := by
  have h2 : x ^ 2 = x * x := by rw [Rat.pow_succ]; simp
  rw [h2]
  rcases Rat.nonneg_total x with h | h
  · exact Rat.mul_nonneg h h
  · have hx : -x * -x = x * x := by grind
    rw [← hx]
    exact Rat.mul_nonneg h h

theorem rat_div_nonneg {a b : Rat} (ha : 0 ≤ a) (hb : 0 < b) : 0 ≤ a / b := by
  rw [Rat.div_def]
  exact Rat.mul_nonneg ha (Rat.le_of_lt (Rat.inv_pos.mpr hb))

theorem rat_div_pos {a b : Rat} (ha : 0 < a) (hb : 0 < b) : 0 < a / b := by
  rw [Rat.div_def]
  exact Rat.mul_pos ha (Rat.inv_pos.mpr hb)

theorem inv_le_one_of_ge_one {x : Rat} (hx : 1 ≤ x) : x⁻¹ ≤ 1 := by
  have hxpos : 0 < x := by grind
  have hmul : x⁻¹ * x ≤ 1 * x := by
    have hxinv : x⁻¹ * x = 1 := Rat.inv_mul_cancel x (Rat.ne_of_gt hxpos)
    rw [hxinv]
    grind
  exact Rat.le_of_mul_le_mul_right hmul hxpos

/-! ## 1. Tensor-power scalar eigenvalue inequality (Gaussian all-chaos kernel)

On `H^{⊗k}`, for a projection `P` and a basis vector with `q` factors in
`ker P`, `I - P^{⊗k}` has eigenvalue `1_{q≥1}` while
`k^{-1} Σ_j I⊗…⊗(I-P)⊗…⊗I` has eigenvalue `q/k`.  The pointwise scalar
inequality is `q/k ≤ 1_{q≥1}` for every `1 ≤ k` and `0 ≤ q ≤ k`.
-/

theorem tensor_scalar (k q : Nat) (hk : 1 ≤ k) (hq : q ≤ k) :
    (q : Rat) / (k : Rat) ≤ (if q = 0 then (0 : Rat) else 1) := by
  by_cases hq0 : q = 0
  · subst hq0
    have h0 : ((0 : Nat) : Rat) = 0 := rfl
    rw [h0]
    have hz : (0 : Rat) / (k : Rat) = 0 := by rw [Rat.div_def, Rat.zero_mul]
    rw [hz]
    simp
  · have hqk : (q : Rat) ≤ (k : Rat) := by exact_mod_cast hq
    have hkpos : (0 : Rat) < (k : Rat) := by
      have h1 : (1 : Rat) ≤ (k : Rat) := by exact_mod_cast hk
      grind
    have hinv : 0 ≤ (k : Rat)⁻¹ := Rat.le_of_lt (Rat.inv_pos.mpr hkpos)
    have hm := Rat.mul_le_mul_of_nonneg_right hqk hinv
    have hkne : (k : Rat) ≠ 0 := Rat.ne_of_gt hkpos
    have hone : (k : Rat) * (k : Rat)⁻¹ = 1 := Rat.mul_inv_cancel _ hkne
    rw [Rat.div_def]
    rw [hone] at hm
    simp only [hq0, ite_false]
    exact hm

/-! ## 2. Bounded-density barrier / tilted parity finite model (C16-L3, C16-L6)

On `{±1}²` with tilted-parity weights
`w(x₁,x₂) = (1 + e·x₁x₂)/4`, `0 ≤ e ≤ 1`, define the sum over the two
singleton cubes `Q = E_1 = Σ_x E Var(f | X_{V_x^c})` and `V = Var(f)`.
We work with the exact scalings
`Q16 = 16·E_1`, `V16 = 16·Var` (sample values `fpp=f(1,1)`,
`fpm=f(1,-1)`, `fmp=f(-1,1)`, `fmm=f(-1,-1)`).
-/

def Q16 (e fpp fpm fmp fmm : Rat) : Rat :=
  2 * (1 - e^2) *
    ((fpp - fmp)^2 + (fpm - fmm)^2 + (fpp - fpm)^2 + (fmp - fmm)^2)

def V16 (e fpp fpm fmp fmm : Rat) : Rat :=
  4 * ((1 + e) * (fpp^2 + fmm^2) + (1 - e) * (fpm^2 + fmp^2))
    - ((1 + e) * (fpp + fmm) + (1 - e) * (fpm + fmp))^2

/-- Exact spectral-gap identity: `16(E_1 - (1-e)Var) = 4e(1-e)(fpm-fmp)²
  + (1+e)(1-e²)(fpp+fmm-fpm-fmp)²`. -/
theorem tilted_parity_identity (e fpp fpm fmp fmm : Rat) :
    Q16 e fpp fpm fmp fmm - (1 - e) * V16 e fpp fpm fmp fmm
      = 4 * e * (1 - e) * (fpm - fmp)^2
          + (fpp + fmm - fpm - fmp)^2 * ((1 + e) * (1 - e^2)) := by
  simp only [Q16, V16]
  grind

/-- `V16 = 16 Var` in SOS form. -/
theorem V16_sos (e fpp fpm fmp fmm : Rat) :
    V16 e fpp fpm fmp fmm
      = (1 - e^2) * (fpp + fmm - fpm - fmp)^2
          + 2 * (1 + e) * (fpp - fmm)^2
          + 2 * (1 - e) * (fpm - fmp)^2 := by
  simp only [V16]
  grind

theorem V16_nonneg (e fpp fpm fmp fmm : Rat) (he0 : 0 ≤ e) (he1 : e ≤ 1) :
    0 ≤ V16 e fpp fpm fmp fmm := by
  rw [V16_sos]
  have he10 : 0 ≤ 1 - e := by grind
  have hep : 0 ≤ 1 + e := by grind
  have he2 : 0 ≤ 1 - e^2 := by
    have : 1 - e^2 = (1 - e) * (1 + e) := by grind
    rw [this]; exact Rat.mul_nonneg he10 hep
  have h1 : 0 ≤ (1 - e^2) * (fpp + fmm - fpm - fmp)^2 :=
    Rat.mul_nonneg he2 (rat_sq_nonneg _)
  have h2 : 0 ≤ 2 * (1 + e) * (fpp - fmm)^2 :=
    Rat.mul_nonneg (Rat.mul_nonneg (by decide) hep) (rat_sq_nonneg _)
  have h3 : 0 ≤ 2 * (1 - e) * (fpm - fmp)^2 :=
    Rat.mul_nonneg (Rat.mul_nonneg (by decide) he10) (rat_sq_nonneg _)
  exact Rat.add_nonneg (Rat.add_nonneg h1 h2) h3

/-- Sharp lower bound: `E_1 ≥ (1-e) Var` for every real function `f`. -/
theorem tilted_parity_ge (e fpp fpm fmp fmm : Rat) (he0 : 0 ≤ e) (he1 : e ≤ 1) :
    (1 - e) * V16 e fpp fpm fmp fmm ≤ Q16 e fpp fpm fmp fmm := by
  have hid := tilted_parity_identity e fpp fpm fmp fmm
  have he10 : 0 ≤ 1 - e := by grind
  have hep : 0 ≤ 1 + e := by grind
  have he2 : 0 ≤ 1 - e^2 := by
    have : 1 - e^2 = (1 - e) * (1 + e) := by grind
    rw [this]; exact Rat.mul_nonneg he10 hep
  have hA : 0 ≤ 4 * e * (1 - e) * (fpm - fmp)^2 :=
    Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (by decide) he0) he10)
      (rat_sq_nonneg _)
  have hB : 0 ≤ (fpp + fmm - fpm - fmp)^2 * ((1 + e) * (1 - e^2)) :=
    Rat.mul_nonneg (rat_sq_nonneg _) (Rat.mul_nonneg hep he2)
  have hsum : 0 ≤ 4 * e * (1 - e) * (fpm - fmp)^2
      + (fpp + fmm - fpm - fmp)^2 * ((1 + e) * (1 - e^2)) :=
    Rat.add_nonneg hA hB
  rw [← hid] at hsum
  grind

/-- Witness `f = x₁ + x₂`, i.e. `(fpp,fpm,fmp,fmm)=(2,0,0,-2)`, attains
`Q16 = (1-e) V16`, so `λ₁ = 1 - e` (attained infimum; published erratum). -/
theorem tilted_witness_eq (e : Rat) :
    Q16 e 2 0 0 (-2) = (1 - e) * V16 e 2 0 0 (-2) := by
  simp only [Q16, V16]
  grind

theorem tilted_witness_pos (e : Rat) (he0 : 0 ≤ e) :
    0 < V16 e 2 0 0 (-2) := by
  have hv : V16 e 2 0 0 (-2) = 32 * (1 + e) := by
    simp only [V16]; grind
  rw [hv]
  have h : 0 < 1 + e := by grind
  exact Rat.mul_pos (by decide) h

theorem tilted_ratio_eq (e : Rat) (he0 : 0 ≤ e) :
    Q16 e 2 0 0 (-2) / V16 e 2 0 0 (-2) = 1 - e := by
  have heq := tilted_witness_eq e
  have hpos := tilted_witness_pos e he0
  have hne : V16 e 2 0 0 (-2) ≠ 0 := Rat.ne_of_gt hpos
  rw [heq]
  exact Rat.mul_div_cancel hne

/-- Bounded-density barrier corollary: `a/b = (1-e)/(1+e)` lower bound. -/
theorem tilted_ab_ge (e fpp fpm fmp fmm : Rat) (he0 : 0 ≤ e) (he1 : e ≤ 1) :
    ((1 - e) / (1 + e)) * V16 e fpp fpm fmp fmm ≤ Q16 e fpp fpm fmp fmm := by
  have hQ := tilted_parity_ge e fpp fpm fmp fmm he0 he1
  have hV := V16_nonneg e fpp fpm fmp fmm he0 he1
  have he10 : 0 ≤ 1 - e := by grind
  have hge1 : 1 ≤ 1 + e := by grind
  have hinv : (1 + e)⁻¹ ≤ 1 := inv_le_one_of_ge_one hge1
  have hfac : (1 - e) / (1 + e) ≤ 1 - e := by
    rw [Rat.div_def]
    calc (1 - e) * (1 + e)⁻¹ ≤ (1 - e) * 1 :=
          Rat.mul_le_mul_of_nonneg_left hinv he10
      _ = 1 - e := by grind
  have h1 : ((1 - e) / (1 + e)) * V16 e fpp fpm fmp fmm
      ≤ (1 - e) * V16 e fpp fpm fmp fmm :=
    Rat.mul_le_mul_of_nonneg_right hfac hV
  exact Rat.le_trans h1 hQ

/-- Strict gap of the witness over `a/b` for `0 < e < 1`. -/
theorem tilted_witness_gap (e : Rat) (he0 : 0 < e) (he1 : e < 1) :
    ((1 - e) / (1 + e)) * V16 e 2 0 0 (-2) < Q16 e 2 0 0 (-2) := by
  have hpos := tilted_witness_pos e (Rat.le_of_lt he0)
  have hVw : V16 e 2 0 0 (-2) = 32 * (1 + e) := by
    simp only [V16]; grind
  have hQ := tilted_witness_eq e
  have hdiff : Q16 e 2 0 0 (-2) - ((1 - e) / (1 + e)) * V16 e 2 0 0 (-2)
      = (e * (1 - e) / (1 + e)) * V16 e 2 0 0 (-2) := by
    rw [hQ]
    simp only [Rat.div_def]
    grind
  have hep : 0 < 1 + e := by grind
  have he10 : 0 < 1 - e := by grind
  have hcoef : 0 < e * (1 - e) / (1 + e) := rat_div_pos (Rat.mul_pos he0 he10) hep
  have hprod : 0 < (e * (1 - e) / (1 + e)) * V16 e 2 0 0 (-2) :=
    Rat.mul_pos hcoef hpos
  rw [Rat.lt_iff_sub_pos]
  rw [hdiff]
  exact hprod

/-! ## 3. 3-bit even-parity boundary counterexample (C16-L6)

Uniform on `Ω = {x ∈ {±1}³ : x₁x₂x₃ = 1}` (4 states): mean zero,
covariance `I₃`, and with singleton cubes each coordinate is determined by
the other two, so `E_1(X₁) = 0 < Var(X₁) = 1`.
-/

def parityStates3 : List (Int × Int × Int) :=
  [(1,1,1), (1,-1,-1), (-1,1,-1), (-1,-1,1)]

def sum4 (a b c d : Rat) : Rat := a + b + c + d

theorem parity_sum_x1 : sum4 1 1 (-1) (-1) = 0 := by
  simp only [sum4]; grind
theorem parity_sum_x2 : sum4 1 (-1) 1 (-1) = 0 := by
  simp only [sum4]; grind
theorem parity_sum_x3 : sum4 1 (-1) (-1) 1 = 0 := by
  simp only [sum4]; grind
theorem parity_sum_x1sq : sum4 1 1 1 1 = 4 := by
  simp only [sum4]; grind
theorem parity_sum_cov12 : sum4 1 (-1) (-1) 1 = 0 := by
  simp only [sum4]; grind
theorem parity_sum_cov13 : sum4 1 (-1) 1 (-1) = 0 := by
  simp only [sum4]; grind
theorem parity_sum_cov23 : sum4 1 1 (-1) (-1) = 0 := by
  simp only [sum4]; grind

theorem parity_mean_x1 : sum4 1 1 (-1) (-1) / 4 = 0 := by
  rw [parity_sum_x1, Rat.div_def, Rat.zero_mul]
theorem parity_var_x1 : sum4 1 1 1 1 / 4 = 1 := by
  rw [parity_sum_x1sq, Rat.div_def]
  exact Rat.mul_inv_cancel 4 (by decide)
theorem parity_cov_12 : sum4 1 (-1) (-1) 1 / 4 = 0 := by
  rw [parity_sum_cov12, Rat.div_def, Rat.zero_mul]

def fiber23 (a b : Int) : List (Int × Int × Int) :=
  parityStates3.filter (fun s => s.2.1 = a && s.2.2 = b)

theorem parity_fiber_unique :
    parityStates3.all (fun s => decide (fiber23 s.2.1 s.2.2 = [s])) = true := by decide

/-! ## 4. Gaussian finite kernel: tensor sharpness and N=4 exact certificate

For `C = I + (2/N) J`, `m = 1`, `M = 3`, the linear statistic with
`u = (1,...,1)/√N` has exact ratio `E_1/Var = N/(3N-2) → 1/3`, sharpening
`m/M = 1/3`.  The N=4 instance is certified below by exact integer matrix
arithmetic and an SOS identity.
-/

theorem sharpness_identity (N : Nat) (h : 1 ≤ N) :
    ((N : Rat) / (3 * (N : Rat) - 2)) - 1/3 = 2 / (3 * (3 * (N : Rat) - 2)) := by
  have hN : (1 : Rat) ≤ (N : Rat) := by exact_mod_cast h
  have hd : 3 * (N : Rat) - 2 ≠ 0 := by grind
  simp only [Rat.div_def]; grind

theorem sharpness_pos (N : Nat) (h : 1 ≤ N) :
    (1 : Rat)/3 < (N : Rat) / (3 * (N : Rat) - 2) := by
  have hN : (1 : Rat) ≤ (N : Rat) := by exact_mod_cast h
  have hdpos : 0 < 3 * (N : Rat) - 2 := by grind
  have h3dpos : 0 < 3 * (3 * (N : Rat) - 2) := Rat.mul_pos (by decide) hdpos
  have hpos : 0 < 2 / (3 * (3 * (N : Rat) - 2)) := rat_div_pos (by decide) h3dpos
  rw [← sharpness_identity N h] at hpos
  rw [Rat.lt_iff_sub_pos]
  exact hpos

-- Integer-scaled matrices: C4 = C4s/2, A4 = A4s/6; A4*C4 = I4 iff A4s*C4s = 12 I4.
def A4s : List (List Int) :=
  [[5,-1,-1,-1],[-1,5,-1,-1],[-1,-1,5,-1],[-1,-1,-1,5]]
def C4s : List (List Int) :=
  [[3,1,1,1],[1,3,1,1],[1,1,3,1],[1,1,1,3]]
def dotI (r c : List Int) : Int :=
  match r, c with
  | [a,b,c,d], [e,f,g,h] => a*e + b*f + c*g + d*h
  | _, _ => 0
def transposeI (M : List (List Int)) : List (List Int) :=
  match M with
  | [r1,r2,r3,r4] => [[r1.getD 0 0, r2.getD 0 0, r3.getD 0 0, r4.getD 0 0],
                      [r1.getD 1 0, r2.getD 1 0, r3.getD 1 0, r4.getD 1 0],
                      [r1.getD 2 0, r2.getD 2 0, r3.getD 2 0, r4.getD 2 0],
                      [r1.getD 3 0, r2.getD 3 0, r3.getD 3 0, r4.getD 3 0]]
  | _ => []
def matmulI (X Y : List (List Int)) : List (List Int) :=
  let Yt := transposeI Y
  X.map (fun r => Yt.map (fun c => dotI r c))

theorem A4s_mul_C4s :
    matmulI A4s C4s = [[12,0,0,0],[0,12,0,0],[0,0,12,0],[0,0,0,12]] := by decide

-- Scaled N=4 forms: en4s = 5·E_1, var4s = 2·Var.
def s4 (a1 a2 a3 a4 : Rat) : Rat := a1^2 + a2^2 + a3^2 + a4^2
def t4 (a1 a2 a3 a4 : Rat) : Rat := a1 + a2 + a3 + a4
def var4s (a1 a2 a3 a4 : Rat) : Rat := 2 * s4 a1 a2 a3 a4 + (t4 a1 a2 a3 a4)^2
def en4s (a1 a2 a3 a4 : Rat) : Rat := 6 * s4 a1 a2 a3 a4

theorem n4_scaled_identity (a1 a2 a3 a4 : Rat) :
    en4s a1 a2 a3 a4 - var4s a1 a2 a3 a4
      = (a1-a2)^2 + (a1-a3)^2 + (a1-a4)^2
        + (a2-a3)^2 + (a2-a4)^2 + (a3-a4)^2 := by
  simp only [en4s, var4s, s4, t4]
  grind

theorem n4_scaled_ge (a1 a2 a3 a4 : Rat) :
    var4s a1 a2 a3 a4 ≤ en4s a1 a2 a3 a4 := by
  rw [Rat.le_iff_sub_nonneg, n4_scaled_identity]
  have hs : ∀ x y : Rat, 0 ≤ (x - y)^2 := fun x y => rat_sq_nonneg (x - y)
  have h1 := hs a1 a2; have h2 := hs a1 a3; have h3 := hs a1 a4
  have h4 := hs a2 a3; have h5 := hs a2 a4; have h6 := hs a3 a4
  exact Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg
    (Rat.add_nonneg h1 h2) h3) h4) h5) h6

theorem n4_scaled_at_u :
    en4s (1/2) (1/2) (1/2) (1/2) = var4s (1/2) (1/2) (1/2) (1/2) := by
  simp only [en4s, var4s, s4, t4, Rat.div_def]
  grind

/-! ## 5. Smooth hidden-mode residual identity (C16-L3)

`X = Y + Z` with even-parity `Y` (`Y₁ = Y₂Y₃`) and independent centered `Z`:
`X₁ - X₂X₃ = Z₁ - Y₂Z₃ - Y₃Z₂ - Z₂Z₃`.
-/

theorem residual_identity (y1 y2 y3 z1 z2 z3 : Rat) (h : y1 = y2 * y3) :
    (y1 + z1) - (y2 + z2) * (y3 + z3)
      = z1 - y2 * z3 - y3 * z2 - z2 * z3 := by
  rw [h]; grind

theorem smooth_ratio_sample_half :
    (3 * (1/2 : Rat)^2 + (1/2)^4) / (1 + (1/2)^2) = 13/20 := by
  simp only [Rat.div_def]; grind

theorem smooth_ratio_sample_tenth :
    (3 * (1/10 : Rat)^2 + (1/10)^4) / (1 + (1/10)^2) = 301/10100 := by
  simp only [Rat.div_def]; grind

/-- For `0 ≤ e ≤ 1/2`, the smooth mixture ratio is `< 1`. -/
theorem smooth_ratio_lt_one (e : Rat) (he0 : 0 ≤ e) (he : e ≤ 1/2) :
    3 * e^2 + e^4 < 1 + e^2 := by
  have he2 : e^2 ≤ 1/4 := by
    have hquarter : (0 : Rat) ≤ 1/2 := by simp only [Rat.div_def]; grind
    have h1 : e * e ≤ e * (1/2) := Rat.mul_le_mul_of_nonneg_left he he0
    have h2 : e * (1/2) ≤ (1/2) * (1/2) := Rat.mul_le_mul_of_nonneg_right he hquarter
    have hsq : e^2 = e * e := by rw [Rat.pow_succ]; simp
    rw [hsq]
    grind
  have he2non : 0 ≤ e^2 := rat_sq_nonneg e
  have he4 : e^4 ≤ 1/16 := by
    have hpow : e^4 = (e^2)^2 := by
      simp only [Rat.pow_succ]
      grind
    rw [hpow]
    have h14 : (0 : Rat) ≤ 1/4 := by simp only [Rat.div_def]; grind
    have h1 : e^2 * e^2 ≤ (1/4) * e^2 := Rat.mul_le_mul_of_nonneg_right he2 he2non
    have h2 : (1/4) * e^2 ≤ (1/4) * (1/4) := Rat.mul_le_mul_of_nonneg_left he2 h14
    grind
  have hsum : 2 * e^2 + e^4 ≤ 9/16 := by grind
  grind

end UVWingCore

-- Axiom / sorry audit
#print axioms UVWingCore.tensor_scalar
#print axioms UVWingCore.tilted_parity_identity
#print axioms UVWingCore.tilted_parity_ge
#print axioms UVWingCore.tilted_ratio_eq
#print axioms UVWingCore.tilted_ab_ge
#print axioms UVWingCore.tilted_witness_gap
#print axioms UVWingCore.parity_mean_x1
#print axioms UVWingCore.parity_var_x1
#print axioms UVWingCore.parity_fiber_unique
#print axioms UVWingCore.sharpness_identity
#print axioms UVWingCore.sharpness_pos
#print axioms UVWingCore.A4s_mul_C4s
#print axioms UVWingCore.n4_scaled_ge
#print axioms UVWingCore.n4_scaled_at_u
#print axioms UVWingCore.residual_identity
#print axioms UVWingCore.smooth_ratio_lt_one
