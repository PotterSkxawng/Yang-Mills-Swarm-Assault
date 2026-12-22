import Mathlib
import YM.W7A.Ascent

/-!
# report: v4 Theorem 13(a) (zero-one pressure decay) at arbitrary time

The existing formalization `YM.W7A.ascent_pressure` gives the dyadic-time
bounds `Xc Z (2^i T₀) ≤ ascentX i`.  Here we derive the arbitrary-time form of
v4 Theorem 13(a): if `(B°)` holds at `T₀ ≥ 3`, then for every `T₁ ≥ T₀`,
\[
  X_{(2T_1)^3}(T_1) \le \frac{u^{T_1/(2T_0)}}{64},\qquad u = 32/63.
\]
The proof places `T₁` in a dyadic interval `[2^j T₀, 2^{j+1} T₀)` and uses
`D_le_ascentV_of_sides`, time monotonicity of `D`, and `ascentV_le_env`.

No axioms, no `sorry`.
-/

namespace YM.W20B

open YM.W7A
open YM.W7A.PSTS

/-- **v4 Theorem 13(a), arbitrary time**: if `Xc Z T₀ ≤ 1/8192` and
`T₀ ≥ 3`, then for all `T₁ ≥ T₀`,
`Xc Z T₁ ≤ u ^ (T₁ / (2 T₀)) / 64`. -/
theorem Xc_le_u_pow_of_BPrime (Z : PSTS) {T0 T1 : ℕ} (hT0 : 3 ≤ T0)
    (hB : Z.BPrimAt T0) (hT1 : T0 ≤ T1) :
    Xc Z T1 ≤ u ^ ((T1 : ℝ) / (2 * (T0 : ℝ))) / 64 := by
  obtain ⟨j, hj_lo, hj_hi⟩ := exists_dyadic_interval T0 T1 (by omega) hT1
  let Ti : ℕ := 2 ^ j * T0
  have hTi3 : 3 ≤ Ti := by
    have h1 : 1 ≤ 2 ^ j := Nat.one_le_two_pow
    calc 3 ≤ T0 := hT0
      _ = 1 * T0 := (one_mul T0).symm
      _ ≤ 2 ^ j * T0 := Nat.mul_le_mul_right T0 h1
  have hTi2 : 2 ≤ Ti := by omega
  have hTi_le_T1 : Ti ≤ T1 := hj_lo
  have hT1_ge3 : 3 ≤ T1 := le_trans hT0 hT1
  let t : Spatial := cube (2 * T1)
  have hEq : 2 ^ (j + 1) * T0 = 2 * Ti := by
    dsimp [Ti]
    rw [pow_succ]
    ring
  have hT1_lt : T1 < 2 * Ti := by
    rw [← hEq]
    exact hj_hi
  have hlo : ∀ k : Fin 3, 2 * Ti ≤ t k := by
    intro k
    unfold t cube
    omega
  have hhi : ∀ k : Fin 3, t k ≤ 4 * Ti := by
    intro k
    unfold t cube
    omega
  have hDti : D Z t Ti ≤ ascentV j :=
    D_le_ascentV_of_sides Z hT0 hB (i := j) (t := t) hlo hhi
  have hDt1 : D Z t T1 ≤ D Z t Ti :=
    D_antitone_time Z t (M := Ti) (N := T1) hTi2 hTi_le_T1
  have hDleV : D Z t T1 ≤ ascentV j := le_trans hDt1 hDti
  have hXleD : Xc Z T1 ≤ D Z t T1 := by
    unfold Xc X
    have hZSpos : 0 < ZS Z t T1 := ZS_pos Z t (by omega)
    have hlog := Real.log_le_sub_one_of_pos hZSpos
    unfold D
    linarith
  have hVleenv : ascentV j ≤ env j := ascentV_le_env j
  have henvle : env j ≤ u ^ (2 ^ j) / 64 := by
    unfold env
    have hpow_nonneg : 0 ≤ u ^ (2 ^ j) := pow_nonneg u_nonneg _
    have hmul : thetaInv * u ^ (2 ^ j) ≤ u ^ (2 ^ j) := by
      have h := mul_le_mul_of_nonneg_right thetaInv_le_one hpow_nonneg
      simpa using h
    have hdiv : thetaInv * u ^ (2 ^ j) / 64 ≤ u ^ (2 ^ j) / 64 :=
      div_le_div_of_nonneg_right hmul (by norm_num)
    simpa using hdiv
  have hpow_le : u ^ (2 ^ j) ≤ u ^ ((T1 : ℝ) / (2 * (T0 : ℝ))) := by
    rw [← Real.rpow_natCast u (2 ^ j)]
    apply Real.rpow_le_rpow_of_exponent_ge u_pos (le_of_lt u_lt_one)
    have hT0pos : (0 : ℝ) < (T0 : ℝ) := by exact_mod_cast (by omega : 0 < T0)
    have hhiR : (T1 : ℝ) < ((2 ^ (j + 1) * T0 : ℕ) : ℝ) := by exact_mod_cast hj_hi
    have hcard : ((2 ^ (j + 1) * T0 : ℕ) : ℝ) =
        2 * ((2 ^ j : ℕ) : ℝ) * (T0 : ℝ) := by
      have hnat : 2 ^ (j + 1) * T0 = 2 * (2 ^ j * T0) := by
        rw [pow_succ]
        ring
      rw [hnat]
      push_cast
      ring
    rw [hcard] at hhiR
    have hden : (0 : ℝ) < 2 * (T0 : ℝ) := by positivity
    rw [div_le_iff₀ hden]
    nlinarith [hhiR]
  calc Xc Z T1 ≤ D Z t T1 := hXleD
    _ ≤ ascentV j := hDleV
    _ ≤ env j := hVleenv
    _ ≤ u ^ (2 ^ j) / 64 := henvle
    _ ≤ u ^ ((T1 : ℝ) / (2 * (T0 : ℝ))) / 64 :=
        div_le_div_of_nonneg_right hpow_le (by norm_num)

end YM.W20B
