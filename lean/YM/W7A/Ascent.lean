import Mathlib
import YM.W7A.Constants
import YM.W7A.PSTS
import YM.W7A.Exchange

/-!
# report: Theorem 12 (ascent from one cube)

* `ascentX`, `ascentV`, `env`: the recursion `x₀ = 1/8192`,
  `x_{i+1} = (e^{64 x_i} - 1)²`, `v_i = e^{64 x_i} - 1`, and the envelope
  `env i = θ⁻¹ u^{2^i}/64`.
* `ascent_pressure`: `X(2^i T₀) ≤ x_i`.
* `ascentV_le_env : v_i ≤ θ⁻¹ u^{2^i}/64`.
* `ascent_r1_bound`, `ascent_gap`: `r₁(t) ≤ u^{1/T₀} = e^{-Δ}` on every
  spatial torus with sides in `[2T_i, 4T_i)`.
* `exists_dyadic_interval`, `ascent_trace_bound` (Theorem 12(c)):
  `D_{n³}(n) ≤ u^{n/(2T₀)}/4096`.

No axioms, no `sorry`.
-/

namespace YM.W7A

open scoped BigOperators
open Filter Topology
open PSTS

noncomputable def ascentX : ℕ → ℝ
  | 0 => 1 / 8192
  | i + 1 => (Real.exp (64 * ascentX i) - 1) ^ 2

noncomputable def ascentV (i : ℕ) : ℝ := Real.exp (64 * ascentX i) - 1

noncomputable def env (i : ℕ) : ℝ := thetaInv * u ^ (2 ^ i) / 64

lemma ascentX_zero : ascentX 0 = 1 / 8192 := rfl

lemma ascentV_eq (i : ℕ) : ascentV i = Real.exp (64 * ascentX i) - 1 := rfl

lemma ascentX_succ (i : ℕ) : ascentX (i + 1) = (ascentV i) ^ 2 := rfl

lemma ascentX_nonneg : ∀ i : ℕ, 0 ≤ ascentX i
  | 0 => by unfold ascentX; norm_num
  | i + 1 => by
      rw [ascentX_succ]
      exact sq_nonneg _

lemma ascentV_nonneg (i : ℕ) : 0 ≤ ascentV i := by
  have hx := ascentX_nonneg i
  have h := Real.add_one_le_exp (64 * ascentX i)
  unfold ascentV
  linarith

lemma env_nonneg (i : ℕ) : 0 ≤ env i := by
  unfold env
  have hu : 0 ≤ u ^ (2 ^ i) := pow_nonneg u_nonneg _
  have ht : 0 ≤ thetaInv := le_of_lt thetaInv_pos
  positivity

lemma env_zero : env 0 = 1 / 127 := by
  unfold env
  simpa using thetaInv_mul_u_div_64

lemma env_le_env_zero (i : ℕ) : env i ≤ env 0 := by
  unfold env
  have hpow : u ^ (2 ^ i) ≤ u := by
    simpa using pow_le_pow_of_le_one u_nonneg (le_of_lt u_lt_one)
      (Nat.one_le_two_pow (n := i))
  have hcoef : 0 ≤ thetaInv / 64 := div_nonneg (le_of_lt thetaInv_pos) (by norm_num)
  have h1 : thetaInv / 64 * u ^ (2 ^ i) ≤ thetaInv / 64 * u :=
    mul_le_mul_of_nonneg_left hpow hcoef
  have h0 : u ^ (2 ^ 0) = u := by norm_num
  calc thetaInv * u ^ (2 ^ i) / 64 = (thetaInv / 64) * u ^ (2 ^ i) := by ring
    _ ≤ (thetaInv / 64) * u := h1
    _ = thetaInv * u ^ (2 ^ 0) / 64 := by rw [h0]; ring

lemma env_succ (i : ℕ) : (127 / 126 : ℝ) * 64 * (env i) ^ 2 = env (i + 1) := by
  have hpow : (u ^ (2 ^ i)) ^ 2 = u ^ (2 ^ (i + 1)) := by
    rw [← pow_mul, pow_succ]
  unfold env thetaInv
  rw [div_pow, mul_pow, hpow]
  field_simp

/-- The envelope bound of Theorem 12(a): `v_i ≤ θ⁻¹ u^{2^i}/64`. -/
theorem ascentV_le_env : ∀ i : ℕ, ascentV i ≤ env i
  | 0 => by
      have h : ascentV 0 = Real.exp ((1 : ℝ) / 128) - 1 := by
        unfold ascentV ascentX
        norm_num
      rw [h, env_zero]
      have hb := exp_sub_one_le (y := (1 : ℝ) / 128) (by norm_num) (by norm_num)
      have hfrac : ((1 : ℝ) / 128) / (1 - (1 : ℝ) / 128) = 1 / 127 := by norm_num
      linarith
  | i + 1 => by
      have hih := ascentV_le_env i
      have hv0 := ascentV_nonneg i
      have hvi_le : ascentV i ≤ 1 / 127 := by
        have hle := env_le_env_zero i
        have he0 : env 0 = 1 / 127 := env_zero
        linarith
      have hv2 : (ascentV i) ^ 2 ≤ ((1 : ℝ) / 127) ^ 2 :=
        pow_le_pow_left₀ hv0 hvi_le 2
      have hx_succ : ascentX (i + 1) = (ascentV i) ^ 2 := ascentX_succ i
      have hy_le : 64 * ascentX (i + 1) ≤ 64 / 127 ^ 2 := by
        rw [hx_succ]; nlinarith [hv2]
      have hy_nonneg : 0 ≤ 64 * ascentX (i + 1) := by
        have := ascentX_nonneg (i + 1); positivity
      have h64 : (64 : ℝ) / 127 ^ 2 < 1 / 252 := sixtyfour_div_127_sq_lt
      have hy_lt : 64 * ascentX (i + 1) < 1 / 252 := lt_of_le_of_lt hy_le h64
      have hy_lt1 : 64 * ascentX (i + 1) < 1 := by linarith
      have hexp := exp_sub_one_le hy_nonneg hy_lt1
      have hle_den : (251 : ℝ) / 252 ≤ 1 - 64 * ascentX (i + 1) := by linarith
      have hfrac_le : (64 * ascentX (i + 1)) / (1 - 64 * ascentX (i + 1)) ≤
          (252 / 251) * (64 * ascentX (i + 1)) := by
        have hinv : 1 / (1 - 64 * ascentX (i + 1)) ≤ 1 / ((251 : ℝ) / 252) :=
          one_div_le_one_div_of_le (by norm_num) hle_den
        have hmul := mul_le_mul_of_nonneg_left hinv hy_nonneg
        have heq1 : (64 * ascentX (i + 1)) * (1 / (1 - 64 * ascentX (i + 1))) =
            (64 * ascentX (i + 1)) / (1 - 64 * ascentX (i + 1)) := by ring
        have heq2 : (64 * ascentX (i + 1)) * (1 / ((251 : ℝ) / 252)) =
            (252 / 251) * (64 * ascentX (i + 1)) := by field_simp
        linarith
      have hstep : ascentV (i + 1) ≤ (252 / 251) * 64 * (ascentV i) ^ 2 := by
        calc ascentV (i + 1) = Real.exp (64 * ascentX (i + 1)) - 1 := rfl
          _ ≤ (64 * ascentX (i + 1)) / (1 - 64 * ascentX (i + 1)) := hexp
          _ ≤ (252 / 251) * (64 * ascentX (i + 1)) := hfrac_le
          _ = (252 / 251) * 64 * (ascentV i) ^ 2 := by rw [hx_succ]; ring
      have h285 : (252 / 251) * 64 * (ascentV i) ^ 2 ≤
          (127 / 126) * 64 * (env i) ^ 2 := by
        have hsq : (ascentV i) ^ 2 ≤ (env i) ^ 2 := pow_le_pow_left₀ hv0 hih 2
        have hc1 : 0 ≤ (252 / 251 : ℝ) * 64 := by positivity
        have h1 : (252 / 251) * 64 * (ascentV i) ^ 2 ≤
            (252 / 251) * 64 * (env i) ^ 2 :=
          mul_le_mul_of_nonneg_left hsq hc1
        have henv2 : 0 ≤ (env i) ^ 2 := sq_nonneg _
        have h2 : (252 / 251) * 64 * (env i) ^ 2 ≤
            (127 / 126) * 64 * (env i) ^ 2 := by
          nlinarith [step_factor_le, henv2]
        linarith
      calc ascentV (i + 1) ≤ (252 / 251) * 64 * (ascentV i) ^ 2 := hstep
        _ ≤ (127 / 126) * 64 * (env i) ^ 2 := h285
        _ = env (i + 1) := env_succ i

lemma ascentV_le_u_pow (i : ℕ) : ascentV i ≤ u ^ (2 ^ i) := by
  have h := ascentV_le_env i
  have henv_le : env i ≤ u ^ (2 ^ i) := by
    unfold env
    have hu : 0 ≤ u ^ (2 ^ i) := pow_nonneg u_nonneg _
    have hcoef : thetaInv / 64 ≤ 1 := by
      have h0 := thetaInv_pos
      have h1 := thetaInv_le_one
      linarith
    calc thetaInv * u ^ (2 ^ i) / 64 = (thetaInv / 64) * u ^ (2 ^ i) := by ring
      _ ≤ 1 * u ^ (2 ^ i) := mul_le_mul_of_nonneg_right hcoef hu
      _ = u ^ (2 ^ i) := one_mul _
  exact le_trans h henv_le

/-- Volume-coefficient form used in the ascent: for `2T ≤ t_j` and
`V(t) ≤ 64 T³`, `D_t(T) ≤ e^{64 x} - 1` whenever `X(T) ≤ x`. -/
lemma D_le_exp_64 (Z : PSTS) {T : ℕ} (hT : 3 ≤ T) {t : Spatial}
    (ht : ∀ j, 2 * T ≤ t j)
    (hvol : ((t 0 : ℝ) * (t 1 : ℝ) * (t 2 : ℝ)) ≤ 64 * (T : ℝ) ^ 3)
    {x : ℝ} (hX : Xc Z T ≤ x) :
    D Z t T ≤ Real.exp (64 * x) - 1 := by
  have hbox := box_bound_cube Z hT ht
  have hcoef : ((t 0 : ℝ) * (t 1 : ℝ) * (t 2 : ℝ)) / (T : ℝ) ^ 3 ≤ 64 := by
    rw [div_le_iff₀ (by positivity : (0 : ℝ) < (T : ℝ) ^ 3)]
    linarith
  have hXc_nonneg : 0 ≤ Xc Z T := by
    unfold Xc X
    apply Real.log_nonneg
    apply ZS_ge_one
    omega
  have hlog : Real.log (ZS Z t T) ≤ 64 * x := by
    have h1 : ((t 0 : ℝ) * (t 1 : ℝ) * (t 2 : ℝ)) / (T : ℝ) ^ 3 * Xc Z T ≤
        64 * Xc Z T := mul_le_mul_of_nonneg_right hcoef hXc_nonneg
    have h2 : 64 * Xc Z T ≤ 64 * x := mul_le_mul_of_nonneg_left hX (by norm_num)
    linarith
  have hZSpos : 0 < ZS Z t T := ZS_pos Z t (by omega)
  have hZSle : ZS Z t T ≤ Real.exp (64 * x) := by
    rw [← Real.exp_log hZSpos]
    exact Real.exp_le_exp.mpr hlog
  unfold D
  linarith

/-- **Theorem 12(a)**: `X(T_i) ≤ x_i` for `T_i = 2^i T₀`. -/
theorem ascent_pressure (Z : PSTS) {T0 : ℕ} (hT0 : 3 ≤ T0) (hB : BPrimAt Z T0) :
    ∀ i : ℕ, Xc Z (2 ^ i * T0) ≤ ascentX i := by
  intro i
  induction i with
  | zero =>
      have hB' : Xc Z T0 ≤ 1 / 8192 := hB
      simpa [ascentX] using hB'
  | succ i ih =>
      have hTi_def : 3 ≤ 2 ^ i * T0 := by
        have h1 : 1 ≤ 2 ^ i := Nat.one_le_two_pow
        calc 3 ≤ T0 := hT0
          _ = 1 * T0 := (one_mul T0).symm
          _ ≤ 2 ^ i * T0 := Nat.mul_le_mul_right T0 h1
      have hTi2 : 2 ≤ 2 ^ i * T0 := by omega
      let Ti := 2 ^ i * T0
      let s := cube (4 * Ti)
      have hs_ge : ∀ j : Fin 3, 2 * Ti ≤ s j := by
        intro j; unfold s cube; omega
      have hvol_eq : ((s 0 : ℝ) * (s 1 : ℝ) * (s 2 : ℝ)) = 64 * (Ti : ℝ) ^ 3 := by
        unfold s cube
        push_cast
        ring
      have hD : D Z s Ti ≤ ascentV i := by
        have h := D_le_exp_64 Z (T := Ti) (t := s) (x := ascentX i) hTi_def hs_ge
          (le_of_eq hvol_eq) ih
        simpa [ascentV] using h
      have hD2 : D Z s (2 * Ti) ≤ (ascentV i) ^ 2 := by
        have hsum : 2 * Ti = Ti + Ti := by omega
        have hmul : D Z s Ti * D Z s Ti ≤ ascentV i * ascentV i :=
          mul_le_mul hD hD (D_nonneg Z s hTi2) (ascentV_nonneg i)
        calc D Z s (2 * Ti) = D Z s (Ti + Ti) := by rw [hsum]
          _ ≤ D Z s Ti * D Z s Ti := D_add_le Z s hTi2 hTi2
          _ ≤ ascentV i * ascentV i := hmul
          _ = (ascentV i) ^ 2 := by ring
      have hXnext_eq : Xc Z (2 ^ (i + 1) * T0) =
          Real.log (ZS Z s (2 * Ti)) := by
        have htime : 2 ^ (i + 1) * T0 = 2 * Ti := by
          unfold Ti
          rw [pow_succ]
          ring
        have hcube : cube (2 * (2 * Ti)) = cube (4 * Ti) := by
          congr 1
          omega
        unfold Xc X
        rw [htime, hcube]
      have hX_le_D : Xc Z (2 ^ (i + 1) * T0) ≤ (ascentV i) ^ 2 := by
        rw [hXnext_eq]
        have hT2 : 2 ≤ 2 * Ti := by omega
        have hlog := Real.log_le_sub_one_of_pos (ZS_pos Z s hT2)
        have : Real.log (ZS Z s (2 * Ti)) ≤ D Z s (2 * Ti) := by
          unfold D; linarith
        exact le_trans this hD2
      have hnext : (ascentV i) ^ 2 = ascentX (i + 1) := rfl
      rw [hnext] at hX_le_D
      exact hX_le_D

/-- Bound on `D_t(T_i)` for `t` with sides in `[2 T_i, 4 T_i)`. -/
lemma D_le_ascentV_of_sides (Z : PSTS) {T0 i : ℕ} (hT0 : 3 ≤ T0)
    (hB : BPrimAt Z T0) {t : Spatial}
    (hlo : ∀ j, 2 * (2 ^ i * T0) ≤ t j)
    (hhi : ∀ j, t j ≤ 4 * (2 ^ i * T0)) :
    D Z t (2 ^ i * T0) ≤ ascentV i := by
  have hTi_def : 3 ≤ 2 ^ i * T0 := by
    have h1 : 1 ≤ 2 ^ i := Nat.one_le_two_pow
    calc 3 ≤ T0 := hT0
      _ = 1 * T0 := (one_mul T0).symm
      _ ≤ 2 ^ i * T0 := Nat.mul_le_mul_right T0 h1
  have hX := ascent_pressure Z hT0 hB i
  have hvol : ((t 0 : ℝ) * (t 1 : ℝ) * (t 2 : ℝ)) ≤
      64 * ((2 ^ i * T0 : ℕ) : ℝ) ^ 3 := by
    have h0 : (t 0 : ℝ) ≤ 4 * ((2 ^ i * T0 : ℕ) : ℝ) := by exact_mod_cast hhi 0
    have h1 : (t 1 : ℝ) ≤ 4 * ((2 ^ i * T0 : ℕ) : ℝ) := by exact_mod_cast hhi 1
    have h2 : (t 2 : ℝ) ≤ 4 * ((2 ^ i * T0 : ℕ) : ℝ) := by exact_mod_cast hhi 2
    have hTpos : (0 : ℝ) ≤ ((2 ^ i * T0 : ℕ) : ℝ) := by positivity
    have ht1 : 0 ≤ (t 1 : ℝ) := by positivity
    have ht2 : 0 ≤ (t 2 : ℝ) := by positivity
    have hprod01 : (t 0 : ℝ) * (t 1 : ℝ) ≤
        (4 * ((2 ^ i * T0 : ℕ) : ℝ)) * (4 * ((2 ^ i * T0 : ℕ) : ℝ)) :=
      mul_le_mul h0 h1 ht1 (by positivity)
    have hprod : (t 0 : ℝ) * (t 1 : ℝ) * (t 2 : ℝ) ≤
        (4 * ((2 ^ i * T0 : ℕ) : ℝ)) * (4 * ((2 ^ i * T0 : ℕ) : ℝ)) *
          (4 * ((2 ^ i * T0 : ℕ) : ℝ)) :=
      mul_le_mul hprod01 h2 ht2 (by positivity)
    have hrhs : (4 * ((2 ^ i * T0 : ℕ) : ℝ)) * (4 * ((2 ^ i * T0 : ℕ) : ℝ)) *
          (4 * ((2 ^ i * T0 : ℕ) : ℝ)) = 64 * ((2 ^ i * T0 : ℕ) : ℝ) ^ 3 := by ring
    linarith
  have h := D_le_exp_64 Z (T := 2 ^ i * T0) (t := t) (x := ascentX i) hTi_def hlo hvol hX
  simpa [ascentV] using h

/-- **Theorem 12(b) (lattice units)**: for `t` with sides in `[2T_i, 4T_i)`,
`r₁(t)^{T₀} ≤ u`, i.e. `r₁(t) ≤ e^{-Δ}` with `Δ = T₀⁻¹ log(63/32)`. -/
theorem ascent_r1_bound (Z : PSTS) {T0 i : ℕ} (hT0 : 3 ≤ T0)
    (hB : BPrimAt Z T0) {t : Spatial}
    (hlo : ∀ j, 2 * (2 ^ i * T0) ≤ t j)
    (hhi : ∀ j, t j ≤ 4 * (2 ^ i * T0)) :
    ((Z.spec t).r 1) ^ T0 ≤ u := by
  have hD := D_le_ascentV_of_sides Z hT0 hB hlo hhi
  have hTi2 : 2 ≤ 2 ^ i * T0 := by
    have h1 : 1 ≤ 2 ^ i := Nat.one_le_two_pow
    calc 2 ≤ T0 := by omega
      _ = 1 * T0 := (one_mul T0).symm
      _ ≤ 2 ^ i * T0 := Nat.mul_le_mul_right T0 h1
  have hpow := r1_pow_le_D Z t hTi2
  have hv := ascentV_le_u_pow i
  have hmain : ((Z.spec t).r 1) ^ (2 ^ i * T0) ≤ u ^ (2 ^ i) :=
    le_trans (le_trans hpow hD) hv
  have hpow_eq : (((Z.spec t).r 1) ^ T0) ^ (2 ^ i) =
      ((Z.spec t).r 1) ^ (2 ^ i * T0) := by
    rw [← pow_mul, Nat.mul_comm]
  have h2 : (((Z.spec t).r 1) ^ T0) ^ (2 ^ i) ≤ u ^ (2 ^ i) := by
    rw [hpow_eq]; exact hmain
  exact le_of_pow_le_pow_left₀ (pow_ne_zero i (by norm_num : (2 : ℕ) ≠ 0))
    u_nonneg h2

lemma u_eq_exp_neg_gapLog : u = Real.exp (-gapLog) := by
  have hlogu : Real.log u = -gapLog := by
    unfold u gapLog
    rw [show (32 : ℝ) / 63 = (63 / 32)⁻¹ by norm_num, Real.log_inv]
  rw [← Real.exp_log u_pos, hlogu]

lemma exp_neg_gapRate_pow {T0 : ℕ} (hT0 : 3 ≤ T0) :
    (Real.exp (-gapLog / (T0 : ℝ))) ^ T0 = u := by
  rw [← Real.exp_natCast_mul, u_eq_exp_neg_gapLog]
  congr 1
  have hT0ne : (T0 : ℝ) ≠ 0 := by positivity
  field_simp

/-- **Theorem 12(b) (decay form)**: on every torus with sides in `[2T_i, 4T_i)`,
`r₁(t) ≤ exp(-log(63/32)/T₀) < 1`, and every higher normalized eigenvalue is
at most the same bound. -/
theorem ascent_gap (Z : PSTS) {T0 i : ℕ} (hT0 : 3 ≤ T0)
    (hB : BPrimAt Z T0) {t : Spatial}
    (hlo : ∀ j, 2 * (2 ^ i * T0) ≤ t j)
    (hhi : ∀ j, t j ≤ 4 * (2 ^ i * T0)) :
    (Z.spec t).r 1 ≤ Real.exp (-gapLog / (T0 : ℝ)) ∧
    (Z.spec t).r 1 < 1 ∧
    ∀ j : ℕ, j ≠ 0 → (Z.spec t).r j ≤ Real.exp (-gapLog / (T0 : ℝ)) := by
  have hbase := ascent_r1_bound Z hT0 hB hlo hhi
  have hpoweq := exp_neg_gapRate_pow hT0
  have hT0ne : T0 ≠ 0 := by omega
  have hle : (Z.spec t).r 1 ≤ Real.exp (-gapLog / (T0 : ℝ)) := by
    apply le_of_pow_le_pow_left₀ hT0ne (le_of_lt (Real.exp_pos _))
    rw [hpoweq]
    exact hbase
  have hexp_lt1 : Real.exp (-gapLog / (T0 : ℝ)) < 1 := by
    rw [Real.exp_lt_one_iff]
    have hT0pos : (0 : ℝ) < (T0 : ℝ) := by exact_mod_cast (by omega : 0 < T0)
    have hpos : 0 < gapLog / (T0 : ℝ) := div_pos gapLog_pos hT0pos
    have hneg : -(gapLog / (T0 : ℝ)) < 0 := neg_lt_zero.mpr hpos
    simpa [neg_div] using hneg
  have hr1lt : (Z.spec t).r 1 < 1 := lt_of_le_of_lt hle hexp_lt1
  refine ⟨hle, hr1lt, ?_⟩
  intro j hj
  have hji : 1 ≤ j := by omega
  have hle_r1 : (Z.spec t).r j ≤ (Z.spec t).r 1 := (Z.spec t).r_antitone hji
  exact le_trans hle_r1 hle

/-- Every `n ≥ m ≥ 1` lies in a dyadic interval `[2^i m, 2^{i+1} m)`. -/
lemma exists_dyadic_interval (m n : ℕ) (hm : 1 ≤ m) (hmn : m ≤ n) :
    ∃ i : ℕ, 2 ^ i * m ≤ n ∧ n < 2 ^ (i + 1) * m := by
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    by_cases h : n < 2 * m
    · refine ⟨0, ?_, ?_⟩
      · simpa using hmn
      · simpa [pow_one] using h
    · have hge : 2 * m ≤ n := le_of_not_gt h
      have hmpos : 0 < m := hm
      have hn2 : n / 2 < n := Nat.div_lt_self (by omega) (by norm_num : 1 < 2)
      have hmn2 : m ≤ n / 2 := by omega
      obtain ⟨i, hi1, hi2⟩ := ih (n / 2) hn2 hmn2
      refine ⟨i + 1, ?_, ?_⟩
      · calc 2 ^ (i + 1) * m = 2 * (2 ^ i * m) := by rw [pow_succ]; ring
          _ ≤ 2 * (n / 2) := Nat.mul_le_mul_left 2 hi1
          _ ≤ n := by omega
      · have h1 : n < 2 * (n / 2 + 1) := by omega
        have h2 : 2 * (n / 2 + 1) ≤ 2 * (2 ^ (i + 1) * m) :=
          Nat.mul_le_mul_left 2 hi2
        have h3 : 2 * (2 ^ (i + 1) * m) = 2 ^ (i + 1 + 1) * m := by
          rw [pow_succ]; ring
        omega

/-- **Theorem 12(c)**: every cube `n³` with `n ≥ 2T₀` satisfies
`D_{n³}(n) ≤ u^{n/(2T₀)}/4096`. -/
theorem ascent_trace_bound (Z : PSTS) {T0 n : ℕ} (hT0 : 3 ≤ T0) (hB : BPrimAt Z T0)
    (hn : 2 * T0 ≤ n) :
    D Z (cube n) n ≤ u ^ ((n : ℝ) / (2 * (T0 : ℝ))) / 4096 := by
  obtain ⟨i, hi_lo, hi_hi⟩ :=
    exists_dyadic_interval (2 * T0) n (by omega) hn
  let Ti := 2 ^ i * T0
  have hTi2 : 2 ≤ Ti := by
    have h1 : 1 ≤ 2 ^ i := Nat.one_le_two_pow
    calc 2 ≤ T0 := by omega
      _ = 1 * T0 := (one_mul T0).symm
      _ ≤ 2 ^ i * T0 := Nat.mul_le_mul_right T0 h1
  have hlo : ∀ j, 2 * (2 ^ i * T0) ≤ cube n j := by
    intro j
    have h2 : 2 ^ i * (2 * T0) = 2 * (2 ^ i * T0) := by ring
    rw [h2] at hi_lo
    simpa [cube] using hi_lo
  have hhi : ∀ j, cube n j ≤ 4 * (2 ^ i * T0) := by
    intro j
    have h4 : 2 ^ (i + 1) * (2 * T0) = 4 * (2 ^ i * T0) := by
      rw [pow_succ]
      ring
    have h := le_of_lt hi_hi
    rw [h4] at h
    simpa [cube] using h
  have hD1 : D Z (cube n) (2 ^ i * T0) ≤ ascentV i :=
    D_le_ascentV_of_sides Z hT0 hB hlo hhi
  have hD2 : D Z (cube n) (2 * Ti) ≤ (ascentV i) ^ 2 := by
    have hsum : 2 * Ti = Ti + Ti := by ring
    have hmul : D Z (cube n) Ti * D Z (cube n) Ti ≤ ascentV i * ascentV i :=
      mul_le_mul hD1 hD1 (D_nonneg Z (cube n) hTi2) (ascentV_nonneg i)
    calc D Z (cube n) (2 * Ti) = D Z (cube n) (Ti + Ti) := by rw [hsum]
      _ ≤ D Z (cube n) Ti * D Z (cube n) Ti := D_add_le Z (cube n) hTi2 hTi2
      _ ≤ ascentV i * ascentV i := hmul
      _ = (ascentV i) ^ 2 := by ring
  have hD_le_v2 : D Z (cube n) n ≤ (ascentV i) ^ 2 := by
    have hmono : D Z (cube n) n ≤ D Z (cube n) (2 * Ti) := by
      apply D_antitone_time Z (cube n) (M := 2 * Ti) (N := n)
      · omega
      · have h := hlo 0
        simpa [cube, Ti] using h
    exact le_trans hmono hD2
  have hv2_le : (ascentV i) ^ 2 ≤ u ^ (2 ^ (i + 1)) / 4096 := by
    have hv := ascentV_le_env i
    have hsq : (ascentV i) ^ 2 ≤ (env i) ^ 2 :=
      pow_le_pow_left₀ (ascentV_nonneg i) hv 2
    have hsq2 : (env i) ^ 2 ≤ u ^ (2 ^ (i + 1)) / 4096 := by
      have hpow2 : (u ^ (2 ^ i)) ^ 2 = u ^ (2 ^ (i + 1)) := by
        rw [← pow_mul, pow_succ]
      have hth2 : thetaInv ^ 2 ≤ 1 :=
        pow_le_one₀ (le_of_lt thetaInv_pos) thetaInv_le_one
      have hpow_nonneg : 0 ≤ u ^ (2 ^ (i + 1)) := pow_nonneg u_nonneg _
      have he_sq : (env i) ^ 2 = thetaInv ^ 2 * u ^ (2 ^ (i + 1)) / 4096 := by
        unfold env
        rw [div_pow, mul_pow, hpow2]
        norm_num
      rw [he_sq]
      have hle : thetaInv ^ 2 * u ^ (2 ^ (i + 1)) ≤ 1 * u ^ (2 ^ (i + 1)) :=
        mul_le_mul_of_nonneg_right hth2 hpow_nonneg
      linarith
    exact le_trans hsq hsq2
  have h_exp_le : u ^ (2 ^ (i + 1)) ≤ u ^ ((n : ℝ) / (2 * (T0 : ℝ))) := by
    rw [← Real.rpow_natCast u (2 ^ (i + 1))]
    apply Real.rpow_le_rpow_of_exponent_ge u_pos (le_of_lt u_lt_one)
    have hhi' : (n : ℝ) < ((2 ^ (i + 1) * (2 * T0) : ℕ) : ℝ) := by
      exact_mod_cast hi_hi
    have hcast : ((2 ^ (i + 1) * (2 * T0) : ℕ) : ℝ) =
        ((2 ^ (i + 1) : ℕ) : ℝ) * (2 * (T0 : ℝ)) := by
      push_cast
      ring
    rw [hcast] at hhi'
    have hT0pos : (0 : ℝ) < (T0 : ℝ) := by
      exact_mod_cast (by omega : 0 < T0)
    have hden : (0 : ℝ) < 2 * (T0 : ℝ) := by linarith
    rw [div_le_iff₀ hden]
    linarith
  calc D Z (cube n) n ≤ (ascentV i) ^ 2 := hD_le_v2
    _ ≤ u ^ (2 ^ (i + 1)) / 4096 := hv2_le
    _ ≤ u ^ ((n : ℝ) / (2 * (T0 : ℝ))) / 4096 :=
        div_le_div_of_nonneg_right h_exp_le (by norm_num)

end YM.W7A
