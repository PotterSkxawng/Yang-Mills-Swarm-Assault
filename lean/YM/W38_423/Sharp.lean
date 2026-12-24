import YM.W32D.SDPIGram

/-!
# YM.W38_423.Sharp

Campaign C25 (moonshot) Formalization/Reproducibility 1 (report-423).

Pure-`Init`/`Rat` machine-checked cores (no Mathlib, no `sorry`, no `axiom`,
no `native_decide`):

* **Sharp scalar Gram/R9 closure** (upgrades `SDPIGram.conditional_gram_closure`
  from the lossy `/16` constant to the report-175 sharp closure
  `CB = (1 + K0/n) (1 + (u/m) K1/(n-K1))`, valid for `n > K1`).
* **Optimizer algebra**: sharp threshold `K1* = n0 (1-a)^2 / (4(1+a))`,
  boundary/interior stationary calculus, golden-ratio calibration.
* **Extremizer sharpness**: report-306 rational 2x2 block attains the frontier.
* **Transfer-matrix bootstrap moment obstruction**: explicit rational
  probability measures on `[0,1]` with identical first two moments
  `(1, 1/2, 1/3)` and arbitrarily small spectral gap `delta`.

The measure-side inputs of the 4D SU(2) Wilson programme remain `OPEN`; every
statement here is exact rational scalar/finite algebra.
-/

namespace YM.W38_423

open YM.W32D
open YM.W32D.Block2

/-! ## Rational fractional-order helpers -/

theorem rat_pow_two' (x : Rat) : x ^ 2 = x * x := by
  rw [Rat.pow_succ]; simp

/-- Cross-multiplied ordering of two positive-denominator fractions. -/
theorem rat_div_le_div_iff' {a b c d : Rat} (hb : 0 < b) (hd : 0 < d) :
    a / b ≤ c / d ↔ a * d ≤ c * b := by
  rw [rat_div_le_iff hb]
  have heq : (c / d) * b = (c * b) / d := by
    simp only [Rat.div_def]
    grind
  rw [heq, rat_le_div_iff hd]

/-- `x ↦ x/(1-x)` is monotone on `[0,1)`. -/
theorem x_div_one_sub_le {x y : Rat} (hx : 0 ≤ x) (hxy : x ≤ y) (hy : y < 1) :
    x / (1 - x) ≤ y / (1 - y) := by
  have hx1 : 0 < 1 - x := by grind
  have hy1 : 0 < 1 - y := by grind
  rw [rat_div_le_div_iff' hx1 hy1]
  have h1 : x * (1 - y) ≤ x * (1 - x) := by
    apply Rat.mul_le_mul_of_nonneg_left _ hx
    grind
  have h2 : x * (1 - x) ≤ y * (1 - x) :=
    Rat.mul_le_mul_of_nonneg_right hxy (by grind)
  have hEq : x * (1 - y) = x - x * y := by grind
  have hEq2 : y * (1 - x) = y - y * x := by grind
  rw [hEq, hEq2]
  have h3 : x - x * y = x * (1 - y) := by grind
  have h4 : y - y * x = y * (1 - x) := by grind
  rw [h3, h4]
  exact Rat.le_trans h1 h2

/-- On `[0,u)`, `x ↦ x/(u-x)` is monotone; at `x = u-m` its value is
`(u-m)/m`. -/
theorem x_div_sub_le {x u m : Rat} (hx : 0 ≤ x) (hxu : x ≤ u - m) (hm : 0 < m) :
    x / (u - x) ≤ (u - m) / m := by
  have hu : 0 < u := by grind
  have hux : 0 < u - x := by grind
  rw [rat_div_le_div_iff' hux hm]
  have hdiff : (u - m) * (u - x) - x * m = u * (u - m - x) := by grind
  have hnon : 0 ≤ u * (u - m - x) :=
    Rat.mul_nonneg (Rat.le_of_lt hu) (by grind)
  rw [Rat.le_iff_sub_nonneg, hdiff]
  exact hnon

/-! ## Sharp scalar Gram closure -/

/-- Sharp conditional Gram constant of report-175 §2:
`CB = (1 + K0/n) (1 + (u/m) K1/(n-K1))`. -/
def CBsharp (K0 K1 n u m : Rat) : Rat :=
  (1 + K0 / n) * (1 + (u / m) * K1 / (n - K1))

theorem CBsharp_pos {K0 K1 n u m : Rat} (hK0 : 0 ≤ K0) (hK1 : 0 ≤ K1)
    (hn : 0 < n) (hnK1 : K1 < n) (hu : 0 < u) (hm : 0 < m) :
    0 < CBsharp K0 K1 n u m := by
  unfold CBsharp
  have h1 : 0 < 1 + K0 / n := by
    have h := rat_div_nonneg hK0 hn
    grind
  have hden : 0 < n - K1 := by grind
  have hum : 0 ≤ u / m := rat_div_nonneg (Rat.le_of_lt hu) hm
  have hnum : 0 ≤ (u / m) * K1 / (n - K1) :=
    rat_div_nonneg (Rat.mul_nonneg hum hK1) hden
  have h2 : 0 < 1 + (u / m) * K1 / (n - K1) := by grind
  exact Rat.mul_pos h1 h2

/-- **Sharp scalar Gram closure** (report-175 §2, scalar `Block2` form).
Margins `alpha <= u - m` (`m > 0`), `beta0 <= 1 + K0/n`, `kappa <= K1/n`
with only `n > K1` give Gram at `CBsharp K0 K1 n u m`. -/
theorem sharp_scalar_gram_closure {B : Block2} {Bc u m K0 K1 n : Rat}
    (hD : 0 < B.D) (hS : 0 < B.S) (hBc : 0 ≤ Bc)
    (hm : 0 < m) (hu : 0 < u)
    (hK0 : 0 ≤ K0) (hK1 : 0 ≤ K1)
    (hn : 0 < n) (hnK1 : K1 < n)
    (hα : B.alpha ≤ u - m)
    (hβ0 : B.beta0 Bc ≤ 1 + K0 / n)
    (hκ : B.kappa ≤ K1 / n) :
    B.gramPSD Bc u (CBsharp K0 K1 n u m) := by
  have hA : 0 < B.A := B.A_pos_of hD hS
  have hα0 : 0 ≤ B.alpha := Rat.le_of_lt (B.alpha_pos hD hS)
  have hαpos : 0 < B.alpha := B.alpha_pos hD hS
  have hβnonneg : 0 ≤ B.beta Bc := B.beta_nonneg hD hS hBc
  have hκ0 : 0 ≤ B.kappa := B.kappa_nonneg hD hS
  have hκ1 : B.kappa < 1 := B.kappa_lt_one hD hS
  have hCBpos : 0 < CBsharp K0 K1 n u m := CBsharp_pos hK0 hK1 hn hnK1 hu hm
  have hαu : B.alpha ≤ u := by grind
  have hgapα : 0 < u - B.alpha := by grind
  have h1mk : 0 < 1 - B.kappa := by grind
  have hK1n_lt : K1 / n < 1 := by
    have hnne : n ≠ 0 := Rat.ne_of_gt hn
    have hdiff : 1 - K1 / n = (n - K1) / n := by
      simp only [Rat.div_def]
      grind
    rw [Rat.lt_iff_sub_pos, hdiff]
    exact rat_div_pos (by grind) hn
  have h1mK : 0 < 1 - K1 / n := by grind
  have hnum : 0 ≤ 1 + K0 / n := by
    have h := rat_div_nonneg hK0 hn
    grind
  have hβ1 : B.beta Bc ≤ (1 + K0 / n) / (1 - K1 / n) := by
    rw [B.beta_eq hD hS Bc]
    have hs1 : B.beta0 Bc / (1 - B.kappa) ≤ (1 + K0 / n) / (1 - B.kappa) :=
      rat_div_le_div_right hβ0 h1mk
    have hs2 : (1 + K0 / n) / (1 - B.kappa) ≤ (1 + K0 / n) / (1 - K1 / n) :=
      rat_div_le_div_left hnum h1mK (by grind)
    exact Rat.le_trans hs1 hs2
  have hmu : m ≤ u := by grind
  have hrm1 : 0 ≤ u / m - 1 := by
    have h : 1 ≤ u / m := by
      rw [rat_le_div_iff hm, Rat.one_mul]
      exact hmu
    grind
  have hδeq : B.deltaSq Bc = B.alpha * B.beta Bc * B.kappa :=
    B.deltaSq_eq_alpha_beta_kappa hD hS Bc
  have hfrac : B.deltaSq Bc / (u - B.alpha) =
      (B.beta Bc * B.kappa) * (B.alpha / (u - B.alpha)) := by
    rw [hδeq]
    simp only [Rat.div_def]
    grind
  have hmono : B.alpha / (u - B.alpha) ≤ (u - m) / m :=
    x_div_sub_le hα0 hα hm
  have hβκ_nonneg : 0 ≤ B.beta Bc * B.kappa := Rat.mul_nonneg hβnonneg hκ0
  have hstepA : B.deltaSq Bc / (u - B.alpha) ≤
      (B.beta Bc * B.kappa) * ((u - m) / m) := by
    rw [hfrac]
    exact Rat.mul_le_mul_of_nonneg_left hmono hβκ_nonneg
  have hrm1_eq : (u - m) / m = u / m - 1 := by
    simp only [Rat.div_def]
    grind
  have hstepA2 : B.deltaSq Bc / (u - B.alpha) ≤
      B.beta Bc * ((u / m - 1) * B.kappa) := by
    have h1 : (B.beta Bc * B.kappa) * ((u - m) / m) =
        B.beta Bc * ((u / m - 1) * B.kappa) := by
      rw [hrm1_eq]
      grind
    rwa [h1] at hstepA
  have h1mrk_nonneg : 0 ≤ 1 + (u / m - 1) * B.kappa := by
    have hprod : 0 ≤ (u / m - 1) * B.kappa := Rat.mul_nonneg hrm1 hκ0
    grind
  have hstepB : B.beta Bc + B.deltaSq Bc / (u - B.alpha) ≤
      B.beta Bc * (1 + (u / m - 1) * B.kappa) := by
    have h1 : B.beta Bc + B.beta Bc * ((u / m - 1) * B.kappa) =
        B.beta Bc * (1 + (u / m - 1) * B.kappa) := by grind
    have h2 : B.beta Bc + B.deltaSq Bc / (u - B.alpha) ≤
        B.beta Bc + B.beta Bc * ((u / m - 1) * B.kappa) := by grind
    rw [h1] at h2
    exact h2
  have hstepC : B.beta Bc * (1 + (u / m - 1) * B.kappa) ≤
      ((1 + K0 / n) / (1 - K1 / n)) * (1 + (u / m - 1) * B.kappa) :=
    Rat.mul_le_mul_of_nonneg_right hβ1 h1mrk_nonneg
  have hR : ((1 + K0 / n) / (1 - K1 / n)) * (1 + (u / m - 1) * B.kappa) ≤
      CBsharp K0 K1 n u m := by
    have hR1 : ((1 + K0 / n) / (1 - K1 / n)) * (1 + (u / m - 1) * B.kappa) =
        (1 + K0 / n) * ((1 + (u / m - 1) * B.kappa) / (1 - K1 / n)) := by
      simp only [Rat.div_def]
      grind
    rw [hR1]
    apply Rat.mul_le_mul_of_nonneg_left _ hnum
    have hnum_le : 1 + (u / m - 1) * B.kappa ≤ 1 + (u / m - 1) * (K1 / n) := by
      have h := Rat.mul_le_mul_of_nonneg_left hκ hrm1
      grind
    have hdivle : (1 + (u / m - 1) * B.kappa) / (1 - K1 / n) ≤
        (1 + (u / m - 1) * (K1 / n)) / (1 - K1 / n) :=
      rat_div_le_div_right hnum_le h1mK
    have hval : (1 + (u / m - 1) * (K1 / n)) / (1 - K1 / n) =
        1 + (u / m) * K1 / (n - K1) := by
      simp only [Rat.div_def]
      grind
    rw [hval] at hdivle
    exact hdivle
  have hsum_le : B.beta Bc + B.deltaSq Bc / (u - B.alpha) ≤ CBsharp K0 K1 n u m :=
    Rat.le_trans (Rat.le_trans hstepB hstepC) hR
  have hδnonneg : 0 ≤ B.deltaSq Bc := by
    rw [hδeq]
    exact Rat.mul_nonneg (Rat.mul_nonneg hα0 hβnonneg) hκ0
  have hδdiv_nonneg : 0 ≤ B.deltaSq Bc / (u - B.alpha) :=
    rat_div_nonneg hδnonneg hgapα
  have hβ_le_CB : B.beta Bc ≤ CBsharp K0 K1 n u m := by grind
  have hΔle : B.deltaSq Bc / (u - B.alpha) ≤ CBsharp K0 K1 n u m - B.beta Bc := by
    grind
  have hmargin : B.deltaSq Bc ≤ (u - B.alpha) * (CBsharp K0 K1 n u m - B.beta Bc) := by
    have h := (rat_div_le_iff hgapα).mp hΔle
    have := Rat.mul_comm (CBsharp K0 K1 n u m - B.beta Bc) (u - B.alpha)
    grind
  exact (B.gramPSD_iff_margins hD hS hBc hu hCBpos).mpr ⟨hαu, hβ_le_CB, hmargin⟩

/-! ## First-order constant and comparison with the old lossy closure -/

/-- Exact first-order constant identity of report-175 (2.3):
`n (C_B^* - 1) = K_∞ + r (K0 + K1) K1/(n - K1)`, `K_∞ = K0 + r K1`. -/
theorem CBsharp_sub_one_identity {K0 K1 n u m : Rat}
    (hn : 0 < n) (hnK1 : K1 < n) (hm : 0 < m) :
    n * (CBsharp K0 K1 n u m - 1) =
      (K0 + (u / m) * K1) + (u / m) * (K0 + K1) * K1 / (n - K1) := by
  unfold CBsharp
  simp only [Rat.div_def]
  grind

/-- Old `SDPIGram` lossy constant `1 + (K0 + 2K1 + 4uK1/m)/n`. -/
def CBold (K0 K1 n u m : Rat) : Rat :=
  1 + (K0 + 2 * K1 + 4 * (u / m) * K1) / n

/-- Sharp closure dominates the old `/16` constant under `n >= K0 + 2K1`. -/
theorem CBsharp_le_old {K0 K1 n u m : Rat}
    (hK0 : 0 ≤ K0) (hK1 : 0 ≤ K1) (hn : 0 < n) (hnK1 : K1 < n)
    (hm : 0 < m) (hu : 0 < u) (hmu : m ≤ u) (hKn : K0 + 2 * K1 ≤ n) :
    CBsharp K0 K1 n u m ≤ CBold K0 K1 n u m := by
  have hr : 0 ≤ u / m := rat_div_nonneg (Rat.le_of_lt hu) hm
  have hden : 0 < n * (n - K1) := Rat.mul_pos hn (by grind)
  have hdiff : CBold K0 K1 n u m - CBsharp K0 K1 n u m =
      K1 * (n * (2 + 3 * (u / m)) - ((2 + 4 * (u / m)) * K1 + (u / m) * K0)) /
        (n * (n - K1)) := by
    unfold CBold CBsharp
    simp only [Rat.div_def]
    grind
  rw [Rat.le_iff_sub_nonneg, hdiff]
  apply rat_div_nonneg _ hden
  apply Rat.mul_nonneg hK1
  have hmul := Rat.mul_le_mul_of_nonneg_left hKn hr
  have h1 : 0 ≤ (2 + 2 * (u / m)) * (n - K1) :=
    Rat.mul_nonneg (by grind) (by grind)
  have h2 : (2 + 2 * (u / m)) * (n - K1) ≤
      n * (2 + 3 * (u / m)) - ((2 + 4 * (u / m)) * K1 + (u / m) * K0) := by
    grind
  exact Rat.le_trans h1 h2

/-! ## Optimizer algebra: sharp threshold `K1* = n0(1-a)^2/(4(1+a))` -/

/-- `K_∞ = K0 + r K1 = K0 + K1 + K1 u0/m` with `u0 = 1+a`, `r = u/m`. -/
def KO (K0 K1 u0 m : Rat) : Rat := K0 + K1 + K1 * u0 / m

/-- Stationary numerator `2 K1 u0 (u0+m) - n0 m^2`. -/
def statNum (n0 K1 u0 m : Rat) : Rat := 2 * K1 * u0 * (u0 + m) - n0 * m ^ 2

/-- Sharp threshold `K1* = n0(1-a)^2/(4(1+a))`. -/
def K1starSharp (n0 a : Rat) : Rat := n0 * (1 - a) ^ 2 / (4 * (1 + a))

theorem KO_eq {K0 K1 u0 m : Rat} (hm : m ≠ 0) :
    K0 + (u0 + m) / m * K1 = KO K0 K1 u0 m := by
  unfold KO
  simp only [Rat.div_def]
  grind

theorem KO_boundary {K0 K1 u0 : Rat} (hm : 2 - u0 ≠ 0) :
    KO K0 K1 u0 (2 - u0) = K0 + 2 * K1 / (2 - u0) := by
  unfold KO
  have hsum : u0 + (2 - u0) = 2 := by grind
  -- KO = K0 + K1 + K1 u0/(2-u0) = K0 + K1*(2)/(2-u0)
  simp only [Rat.div_def]
  grind

theorem stationary_iff {n0 K1 u0 m : Rat} (hn0 : n0 ≠ 0) (hm : m ≠ 0) :
    statNum n0 K1 u0 m = 0 ↔
      m ^ 2 = (2 * K1 * u0 / n0) * (u0 + m) := by
  unfold statNum
  constructor
  · intro h
    have h' : 2 * K1 * u0 * (u0 + m) = n0 * m ^ 2 := by grind
    have := congrArg (fun t => t / n0) h'
    simp only [Rat.div_def] at this ⊢
    grind
  · intro h
    have h' : 2 * K1 * u0 * (u0 + m) = n0 * m ^ 2 := by
      have h2 := congrArg (fun t => t * n0) h
      simp only [Rat.div_def] at h2 ⊢
      grind
    grind

/-- Exact boundary/interior switch at `m = 1-a`, `u0 = 1+a`:
the derivative numerator is `≤ 0` iff `K1 ≤ K1* = n0(1-a)^2/(4(1+a))`. -/
theorem opt_threshold_iff {n0 K1 a : Rat} (hn0 : 0 < n0) (ha : 1 + a > 0) :
    statNum n0 K1 (1 + a) (1 - a) ≤ 0 ↔ K1 ≤ K1starSharp n0 a := by
  have hnum : statNum n0 K1 (1 + a) (1 - a) =
      4 * K1 * (1 + a) - n0 * (1 - a) ^ 2 := by
    unfold statNum
    have hsum : (1 + a) + (1 - a) = 2 := by grind
    rw [hsum]
    grind
  rw [hnum]
  constructor
  · intro h
    unfold K1starSharp
    have h4 : 4 * K1 * (1 + a) ≤ n0 * (1 - a) ^ 2 := by grind
    have hdiv : 4 * K1 ≤ n0 * (1 - a) ^ 2 / (1 + a) := by
      rw [rat_le_div_iff ha]
      grind
    have hEq : n0 * (1 - a) ^ 2 / (4 * (1 + a)) =
        (n0 * (1 - a) ^ 2 / (1 + a)) / 4 := by
      simp only [Rat.div_def]
      grind
    rw [hEq, rat_le_div_iff (by decide : (0 : Rat) < 4)]
    grind
  · intro h
    unfold K1starSharp at h
    have hmul := Rat.mul_le_mul_of_nonneg_left h (by decide : (0 : Rat) ≤ 4)
    have hEq4 : 4 * (n0 * (1 - a) ^ 2 / (4 * (1 + a))) =
        n0 * (1 - a) ^ 2 / (1 + a) := by
      simp only [Rat.div_def]
      grind
    rw [hEq4] at hmul
    have hdiv : 4 * K1 ≤ n0 * (1 - a) ^ 2 / (1 + a) := by grind
    have h4 : 4 * K1 * (1 + a) ≤ n0 * (1 - a) ^ 2 := by
      have := (rat_le_div_iff ha).mp hdiv
      grind
    grind

/-- Interior stationary value identity of report-175 (3.5):
`2 K_∞/n0 = 2K0/n0 + m/u0` on the stationary locus. -/
theorem interior_KO {K0 K1 n0 u0 m : Rat}
    (hn0 : 0 < n0) (hu0 : 0 < u0) (hm : 0 < m)
    (hstat : statNum n0 K1 u0 m = 0) :
    2 * KO K0 K1 u0 m / n0 = 2 * K0 / n0 + m / u0 := by
  unfold statNum at hstat
  have hEq : 2 * K1 * u0 * (u0 + m) = n0 * m ^ 2 := by grind
  have hn0ne : n0 ≠ 0 := Rat.ne_of_gt hn0
  have hu0ne : u0 ≠ 0 := Rat.ne_of_gt hu0
  have hmne : m ≠ 0 := Rat.ne_of_gt hm
  unfold KO
  have hsplit : 2 * (K0 + K1 + K1 * u0 / m) / n0 =
      2 * K0 / n0 + (2 * K1 / n0 + 2 * K1 * u0 / (n0 * m)) := by
    simp only [Rat.div_def]
    grind
  have hstep1 : 2 * K1 / n0 + 2 * K1 * u0 / (n0 * m) =
      (2 * K1 * (u0 + m)) / (n0 * m) := by
    have hne : (1 : Rat) + u0 / m = (u0 + m) / m := by
      simp only [Rat.div_def]
      grind
    calc
      2 * K1 / n0 + 2 * K1 * u0 / (n0 * m)
          = (2 * K1 / n0) * (1 + u0 / m) := by
            simp only [Rat.div_def]
            grind
      _ = (2 * K1 / n0) * ((u0 + m) / m) := by rw [hne]
      _ = (2 * K1 * (u0 + m)) / (n0 * m) := by
            simp only [Rat.div_def]
            grind
  have h2 : (2 * K1 * (u0 + m)) * u0 = n0 * m ^ 2 := by
    rw [← hEq]
    grind
  have hstep2 : (2 * K1 * (u0 + m)) / (n0 * m) = m / u0 := by
    calc
      (2 * K1 * (u0 + m)) / (n0 * m)
          = ((2 * K1 * (u0 + m)) * u0) / ((n0 * m) * u0) := by
            simp only [Rat.div_def]
            grind
      _ = (n0 * m ^ 2) / ((n0 * m) * u0) := by rw [h2]
      _ = m / u0 := by
            simp only [Rat.div_def]
            grind
  rw [hsplit, hstep1, hstep2]

theorem example_K1star_sharp : K1starSharp 2 0 = 1 / 2 := by
  unfold K1starSharp
  simp only [rat_pow_two']
  grind

/-- `K1*` sharp is four times the old `/16` threshold. -/
def K1starOld (n0 a : Rat) : Rat := n0 * (1 - a) ^ 2 / (16 * (1 + a))

theorem K1starSharp_eq_four_mul_old (n0 a : Rat) :
    K1starSharp n0 a = 4 * K1starOld n0 a := by
  unfold K1starSharp K1starOld
  simp only [Rat.div_def]
  grind

/-- Golden-ratio calibration of report-175 §3 (`n0=2`, `a=0`, `K0=0`, `K1=1`):
for `x^2 = x + 1`, `x` is the stationary margin and `K_∞ = x`. -/
theorem golden_stationary {x : Rat} (hx : x ^ 2 = x + 1) :
    statNum 2 1 1 x = 0 ∧ KO 0 1 1 x = x ∧ x + 1 = x ^ 2 := by
  have hxne : x ≠ 0 := by
    intro h0
    rw [h0] at hx
    grind
  have hstat : statNum 2 1 1 x = 0 := by
    unfold statNum
    have h1 : (1 : Rat) + x = x ^ 2 := by grind
    rw [h1]
    grind
  have hKO : KO 0 1 1 x = x := by
    unfold KO
    have hval : (1 : Rat) + 1 / x = x := by
      have hL : (1 + 1 / x) * x = x + 1 := by
        rw [Rat.add_mul, Rat.one_mul]
        have h2 : (1 / x) * x = 1 := by
          rw [Rat.div_def, Rat.one_mul]
          exact Rat.inv_mul_cancel x hxne
        rw [h2]
      have hmul : (1 + 1 / x) * x = x * x := by
        rw [hL, hx.symm, rat_pow_two']
      have hcancel := congrArg (fun t : Rat => t * x⁻¹) hmul
      simp only [Rat.mul_assoc, Rat.mul_inv_cancel x hxne, Rat.mul_one] at hcancel
      exact hcancel
    simp only [Rat.zero_add, Rat.mul_one]
    exact hval
  exact ⟨hstat, hKO, hx.symm⟩

/-! ## Extremizer sharpness (report-306 rational block) -/

def extB : Block2 := { A := 9 / 100, C := 1 / 10, D := 10 / 9 }

def extBc : Rat := 99 / 1000

theorem ext_S : extB.S = 81 / 1000 := by
  unfold Block2.S extB
  simp only [Rat.div_def]
  grind

theorem ext_alpha : extB.alpha = 1 := by
  unfold Block2.alpha
  rw [ext_S]
  unfold extB
  simp only [Rat.div_def]
  grind

theorem ext_beta0 : extB.beta0 extBc = 11 / 10 := by
  unfold Block2.beta0 extB extBc
  simp only [Rat.div_def]
  grind

theorem ext_kappa : extB.kappa = 1 / 10 := by
  unfold Block2.kappa extB
  simp only [rat_pow_two', Rat.div_def]
  grind

theorem ext_beta : extB.beta extBc = 11 / 9 := by
  unfold Block2.beta
  rw [ext_S]
  unfold extBc
  simp only [Rat.div_def]
  grind

theorem ext_deltaSq : extB.deltaSq extBc = 11 / 90 := by
  unfold Block2.deltaSq
  rw [ext_S]
  unfold extB extBc
  simp only [rat_pow_two', Rat.div_def]
  grind

theorem ext_values :
    extB.alpha = 1 ∧ extB.beta0 extBc = 11 / 10 ∧ extB.kappa = 1 / 10 ∧
    extB.beta extBc = 11 / 9 ∧ extB.deltaSq extBc = 11 / 90 :=
  ⟨ext_alpha, ext_beta0, ext_kappa, ext_beta, ext_deltaSq⟩

theorem ext_D_pos : 0 < extB.D := by
  unfold extB
  simp only [Rat.div_def]
  grind

theorem ext_S_pos : 0 < extB.S := by
  rw [ext_S]
  simp only [Rat.div_def]
  grind

theorem ext_Bc_nonneg : 0 ≤ extBc := by
  unfold extBc
  simp only [Rat.div_def]
  grind

/-- The report-306 extremizer attains the sharp scalar frontier `CB = 77/60`. -/
theorem ext_gramPSD_frontier : extB.gramPSD extBc 3 (77 / 60) := by
  have hCA : (0 : Rat) < 3 := by decide
  have hCB : (0 : Rat) < 77 / 60 := by simp only [Rat.div_def]; grind
  rw [extB.gramPSD_iff_margins ext_D_pos ext_S_pos ext_Bc_nonneg hCA hCB]
  unfold Block2.gramMargins
  rw [ext_alpha, ext_beta, ext_deltaSq]
  refine ⟨by grind, ?_, ?_⟩
  · simp only [Rat.div_def]; grind
  · simp only [Rat.div_def]; grind

/-- No `CB < 77/60` (with `CB > 0`) yields Gram for the extremizer; the sharp
frontier is exact. -/
theorem ext_no_below_frontier {CB : Rat} (hCB0 : 0 < CB) (hlt : CB < 77 / 60) :
    ¬ extB.gramPSD extBc 3 CB := by
  intro h
  have hCA : (0 : Rat) < 3 := by decide
  have hm := (extB.gramPSD_iff_margins ext_D_pos ext_S_pos ext_Bc_nonneg hCA hCB0).mp h
  unfold Block2.gramMargins at hm
  rw [ext_alpha, ext_beta, ext_deltaSq] at hm
  grind

theorem ext_CBsharp : CBsharp 1 1 10 3 2 = 77 / 60 := by
  unfold CBsharp
  simp only [Rat.div_def]
  grind

theorem ext_meets_sharp_hypotheses :
    extB.alpha ≤ 3 - 2 ∧ extB.beta0 extBc ≤ 1 + 1 / 10 ∧ extB.kappa ≤ 1 / 10 := by
  rw [ext_alpha, ext_beta0, ext_kappa]
  refine ⟨by grind, ?_, ?_⟩
  · simp only [Rat.div_def]; grind
  · simp only [Rat.div_def]; grind

/-! ## Transfer-matrix bootstrap: order-2 moment obstruction -/

/-- Support point `b(δ) = (2-5δ)/(6(1-2δ))`. -/
def bOf (d : Rat) : Rat := (2 - 5 * d) / (6 * (1 - 2 * d))

/-- Weight at the vacuum eigenvalue `1`. -/
def w1Of (d : Rat) : Rat := (1 - 2 * d) / (2 * (4 - 7 * d))

/-- Weight at `1 - d`. -/
def w2Of (d : Rat) : Rat := 1 / (8 - 26 * d + 24 * d ^ 2)

/-- Weight at `b(d)`. -/
def w3Of (d : Rat) : Rat :=
  6 * (2 - 3 * d) * (1 - 2 * d) ^ 2 / ((4 - 7 * d) * (4 - 13 * d + 12 * d ^ 2))

theorem quadA_pos {d : Rat} (hd0 : 0 < d) (hd1 : d < 1 / 3) :
    0 < 4 - 13 * d + 12 * d ^ 2 := by
  have hsq : 0 ≤ (d - 13 / 24) ^ 2 := rat_sq_nonneg (d - 13 / 24)
  have hid : 4 - 13 * d + 12 * d ^ 2 = 12 * (d - 13 / 24) ^ 2 + 23 / 48 := by
    simp only [rat_pow_two']
    grind
  rw [hid]
  have h12 : 0 ≤ 12 * (d - 13 / 24) ^ 2 :=
    Rat.mul_nonneg (by decide : (0 : Rat) ≤ 12) hsq
  grind

theorem quadB_pos {d : Rat} (hd0 : 0 < d) (hd1 : d < 1 / 3) :
    0 < 8 - 26 * d + 24 * d ^ 2 := by
  have hsq : 0 ≤ (d - 13 / 24) ^ 2 := rat_sq_nonneg (d - 13 / 24)
  have hid : 8 - 26 * d + 24 * d ^ 2 = 24 * (d - 13 / 24) ^ 2 + 23 / 24 := by
    simp only [rat_pow_two']
    grind
  rw [hid]
  have h24 : 0 ≤ 24 * (d - 13 / 24) ^ 2 :=
    Rat.mul_nonneg (by decide : (0 : Rat) ≤ 24) hsq
  grind

/-- **Order-2 moment obstruction (rational family).** For every rational
`0 < d < 1/3`, the three-point measure on `{1, 1-d, b(d)}` with weights
`(w1Of d, w2Of d, w3Of d)` is a probability measure on `[0,1]` with an atom
at `1` of positive weight and spectral gap `<= d` below `1`, whose first two
moments are `1/2` and `1/3` - identical to e.g. `(1/4)δ_0 + (3/4)δ_{2/3}`. -/
theorem moment_family {d : Rat} (hd0 : 0 < d) (hd1 : d < 1 / 3) :
    0 < w1Of d ∧ 0 < w2Of d ∧ 0 < w3Of d ∧
    w1Of d + w2Of d + w3Of d = 1 ∧
    w1Of d + w2Of d * (1 - d) + w3Of d * bOf d = 1 / 2 ∧
    w1Of d + w2Of d * (1 - d) ^ 2 + w3Of d * (bOf d) ^ 2 = 1 / 3 ∧
    0 < bOf d ∧ bOf d < 1 - d ∧ 1 - d < 1 := by
  have h1md : 0 < 1 - d := by grind
  have h1m2d : 0 < 1 - 2 * d := by grind
  have h47 : 0 < 4 - 7 * d := by grind
  have h23 : 0 < 2 - 3 * d := by grind
  have h25 : 0 < 2 - 5 * d := by grind
  have hA := quadA_pos hd0 hd1
  have hB := quadB_pos hd0 hd1
  have h1md6 : 0 < 6 * (1 - 2 * d) := Rat.mul_pos (by decide : (0 : Rat) < 6) h1m2d
  have h2ne : 1 - 2 * d ≠ 0 := Rat.ne_of_gt h1m2d
  have h47ne : 4 - 7 * d ≠ 0 := Rat.ne_of_gt h47
  have hAne : 4 - 13 * d + 12 * d ^ 2 ≠ 0 := Rat.ne_of_gt hA
  have hBne : 8 - 26 * d + 24 * d ^ 2 ≠ 0 := Rat.ne_of_gt hB
  have h6ne : 6 * (1 - 2 * d) ≠ 0 := Rat.ne_of_gt h1md6
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · unfold w1Of
    apply rat_div_pos
    · exact h1m2d
    · exact Rat.mul_pos (by decide : (0 : Rat) < 2) h47
  · unfold w2Of
    apply rat_div_pos
    · decide
    · exact hB
  · unfold w3Of
    have hsq : 0 < (1 - 2 * d) ^ 2 := by
      rw [rat_pow_two']
      exact Rat.mul_pos h1m2d h1m2d
    apply rat_div_pos
    · exact Rat.mul_pos (Rat.mul_pos (by decide : (0 : Rat) < 6) h23) hsq
    · exact Rat.mul_pos h47 hA
  · unfold w1Of w2Of w3Of
    simp only [Rat.div_def]
    grind
  · unfold w1Of w2Of w3Of bOf
    simp only [Rat.div_def]
    grind
  · unfold w1Of w2Of w3Of bOf
    simp only [rat_pow_two', Rat.div_def]
    grind
  · unfold bOf
    apply rat_div_pos
    · exact h25
    · exact h1md6
  · unfold bOf
    rw [Rat.lt_iff_sub_pos]
    have hdiff : 1 - d - (2 - 5 * d) / (6 * (1 - 2 * d)) =
        (4 - 13 * d + 12 * d ^ 2) / (6 * (1 - 2 * d)) := by
      simp only [Rat.div_def]
      grind
    rw [hdiff]
    exact rat_div_pos hA h1md6
  · grind

/-- Arbitrarily small rational gaps: for every rational `eps > 0`, choose
`d = eps/(1+4eps)` with `0 < d < 1/3` and `d < eps`, then apply
`moment_family`. -/
theorem moment_gap_small (eps : Rat) (heps : 0 < eps) :
    ∃ d : Rat, 0 < d ∧ d < 1 / 3 ∧ d < eps := by
  have hden : 0 < 1 + 4 * eps := by grind
  refine ⟨eps / (1 + 4 * eps), rat_div_pos heps hden, ?_, ?_⟩
  · rw [Rat.lt_iff_sub_pos]
    have hdiff : (1 : Rat) / 3 - eps / (1 + 4 * eps) =
        (1 + eps) / (3 * (1 + 4 * eps)) := by
      simp only [Rat.div_def]
      grind
    rw [hdiff]
    exact rat_div_pos (by grind) (Rat.mul_pos (by decide : (0 : Rat) < 3) hden)
  · rw [Rat.lt_iff_sub_pos]
    have hdiff : eps - eps / (1 + 4 * eps) = (4 * eps ^ 2) / (1 + 4 * eps) := by
      simp only [rat_pow_two', Rat.div_def]
      grind
    rw [hdiff]
    apply rat_div_pos
    · rw [rat_pow_two']
      exact Rat.mul_pos (by decide : (0 : Rat) < 4) (Rat.mul_pos heps heps)
    · exact hden

theorem example_stationary_sharp : statNum 1 (9 / 8) 1 3 = 0 := by
  unfold statNum
  simp only [rat_pow_two', Rat.div_def]
  grind

theorem moment_example_d10 :
    w1Of (1 / 10) = 4 / 33 ∧ w2Of (1 / 10) = 25 / 141 ∧
    w3Of (1 / 10) = 1088 / 1551 ∧ bOf (1 / 10) = 5 / 16 := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · unfold w1Of; simp only [Rat.div_def]; grind
  · unfold w2Of; simp only [rat_pow_two', Rat.div_def]; grind
  · unfold w3Of; simp only [rat_pow_two', Rat.div_def]; grind
  · unfold bOf; simp only [Rat.div_def]; grind

end YM.W38_423
