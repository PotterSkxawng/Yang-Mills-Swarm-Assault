import YM.W36D.SDPIGramUpgrades

/-!
# YM.W38_219.Core - C13 rational/finite core
(X_avg / H2 / BL, pinning, low-dimensional exact testbeds)

New machine-checked additions on top of the public rational baseline
`YM.report.SDPIGram` / `YM.report.SDPIGramUpgrades`.
Only imports `Init` transitively; no Mathlib, no placeholders, no extra axioms,
no kernel-bypassing tactics.
-/

namespace YM.W38_219

open YM.W32D
open YM.W32D.Block2

/-! ## Generic rational helpers -/

theorem rat_pow_nonneg_of_nonneg {x : Rat} (hx : 0 ≤ x) (k : Nat) : 0 ≤ x ^ k := by
  induction k with
  | zero => rw [Rat.pow_zero]; decide
  | succ k ih =>
      rw [Rat.pow_succ]
      exact Rat.mul_nonneg ih hx

theorem rat_le_of_mul_le_mul_right {a b c : Rat} (hc : 0 < c)
    (h : a * c ≤ b * c) : a ≤ b := by
  have hinv : 0 ≤ c⁻¹ := Rat.le_of_lt ((Rat.inv_pos).mpr hc)
  have h1 := Rat.mul_le_mul_of_nonneg_right h hinv
  have ha : a * c * c⁻¹ = a := by
    rw [Rat.mul_assoc, Rat.mul_inv_cancel c (Rat.ne_of_gt hc), Rat.mul_one]
  have hb : b * c * c⁻¹ = b := by
    rw [Rat.mul_assoc, Rat.mul_inv_cancel c (Rat.ne_of_gt hc), Rat.mul_one]
  rwa [ha, hb] at h1

/-- `x/(1-x) <= q/(1-q)` for `0 <= x <= q < 1`. -/
theorem rat_div_le_div_one_sub {x q : Rat} (hx : 0 ≤ x) (hxq : x ≤ q) (hq1 : q < 1) :
    x / (1 - x) ≤ q / (1 - q) := by
  have hx1 : 0 < 1 - x := by grind
  have hq1p : 0 < 1 - q := by grind
  have hdiff : q / (1 - q) - x / (1 - x) = (q - x) / ((1 - q) * (1 - x)) := by
    simp only [Rat.div_def]; grind
  rw [Rat.le_iff_sub_nonneg, hdiff]
  exact rat_div_nonneg (by grind) (Rat.mul_pos hq1p hx1)

/-- Sharp alpha-ratio bound: `x <= u - m` implies `x/(u-x) <= (u-m)/m`. -/
theorem rat_alpha_ratio_le {x u m : Rat} (hm : 0 < m) (hx0 : 0 ≤ x) (hx : x ≤ u - m) :
    x / (u - x) ≤ (u - m) / m := by
  have hu : 0 < u := by grind
  have hden : 0 < u - x := by grind
  have hmul1 : x * m ≤ (u - m) * (u - x) := by
    have hnon : 0 ≤ (u - m) * (u - x) - x * m := by
      have heq : (u - m) * (u - x) - x * m = u * (u - x - m) := by grind
      rw [heq]
      exact Rat.mul_nonneg (Rat.le_of_lt hu) (by grind)
    grind
  have h1 : (x / (u - x)) * m ≤ u - m := by
    rw [show (x / (u - x)) * m = (x * m) / (u - x) by simp only [Rat.div_def]; grind]
    rw [rat_div_le_iff hden]
    exact hmul1
  rw [rat_le_div_iff hm]
  exact h1

/-! ## 1. R9 sharp block closure and margin optimizer -/

/-- R9 sharp per-step `C_B` (report-175 eq. (2.2)): `(1+K0/n)*(1+(u/m)*K1/(n-K1))`. -/
def sharpCB (u m K0 K1 n : Rat) : Rat :=
  (1 + K0 / n) * (1 + (u / m) * K1 / (n - K1))

/-- **R9 sharp general-block Gram closure** (report-175 §2, scalar rational core):
`alpha <= u - m`, `beta0 <= 1 + K0/n`, `kappa <= K1/n`, `n > K1`, `m > 0`
give Gram at `C_B = sharpCB u m K0 K1 n` (no `K0+2K1 <= n` condition needed). -/
theorem sharpCB_gram {B : Block2} {Bc u m K0 K1 n : Rat}
    (hD : 0 < B.D) (hS : 0 < B.S) (hBc : 0 ≤ Bc)
    (hu : 0 < u) (hm : 0 < m) (hK0 : 0 ≤ K0) (hK1 : 0 ≤ K1) (hK1n : K1 < n)
    (hα : B.alpha ≤ u - m) (hβ0 : B.beta0 Bc ≤ 1 + K0 / n)
    (hκ : B.kappa ≤ K1 / n) :
    B.gramPSD Bc u (sharpCB u m K0 K1 n) := by
  have hn : 0 < n := by grind
  have hαpos : 0 < B.alpha := B.alpha_pos hD hS
  have hκ0 : 0 ≤ B.kappa := B.kappa_nonneg hD hS
  have hκlt1 : 0 < 1 - B.kappa := by
    have := B.kappa_lt_one hD hS
    grind
  have hN0 : 0 < 1 + K0 / n := by
    have : 0 ≤ K0 / n := rat_div_nonneg hK0 hn
    grind
  have hq1 : 0 < 1 - K1 / n := by
    have hEq : 1 - K1 / n = (n - K1) / n := by simp only [Rat.div_def]; grind
    rw [hEq]
    exact rat_div_pos (by grind) hn
  have hq : K1 / n < 1 := by grind
  have hβle : B.beta Bc ≤ (1 + K0 / n) / (1 - B.kappa) := by
    rw [B.beta_eq hD hS Bc]
    exact rat_div_le_div_right hβ0 hκlt1
  have hαratio : B.alpha / (u - B.alpha) ≤ (u - m) / m :=
    rat_alpha_ratio_le hm (Rat.le_of_lt hαpos) hα
  have hprod_le : B.alpha * B.kappa / (u - B.alpha) ≤ ((u - m) / m) * B.kappa := by
    have hEq : B.alpha * B.kappa / (u - B.alpha) =
        B.kappa * (B.alpha / (u - B.alpha)) := by
      simp only [Rat.div_def]; grind
    rw [hEq]
    have h1 := Rat.mul_le_mul_of_nonneg_left hαratio hκ0
    rwa [Rat.mul_comm B.kappa ((u - m) / m)] at h1
  have hgram_eq : B.gramCB Bc u =
      B.beta Bc * (1 + B.alpha * B.kappa / (u - B.alpha)) := by
    unfold Block2.gramCB
    rw [B.deltaSq_eq_alpha_beta_kappa hD hS Bc]
    simp only [Rat.div_def]; grind
  have hstep1 : B.gramCB Bc u ≤
      (1 + K0 / n) / (1 - B.kappa) * (1 + ((u - m) / m) * B.kappa) := by
    rw [hgram_eq]
    have hc0 : 0 ≤ 1 + ((u - m) / m) * B.kappa := by
      have h1 : 0 ≤ (u - m) / m := rat_div_nonneg (by grind) hm
      have h2 : 0 ≤ ((u - m) / m) * B.kappa := Rat.mul_nonneg h1 hκ0
      grind
    have hb0 : 0 ≤ (1 + K0 / n) / (1 - B.kappa) :=
      rat_div_nonneg (Rat.le_of_lt hN0) hκlt1
    have hc0' : 0 ≤ 1 + B.alpha * B.kappa / (u - B.alpha) := by
      have hden : 0 < u - B.alpha := by grind
      have hdiv : 0 ≤ B.alpha * B.kappa / (u - B.alpha) :=
        rat_div_nonneg (Rat.mul_nonneg (Rat.le_of_lt hαpos) hκ0) hden
      grind
    have h1 : 1 + B.alpha * B.kappa / (u - B.alpha) ≤
        1 + ((u - m) / m) * B.kappa := by grind
    exact rat_mul_le_mul hβle h1 hc0' hb0
  have hstep2 : (1 + K0 / n) / (1 - B.kappa) * (1 + ((u - m) / m) * B.kappa) =
      (1 + K0 / n) * (1 + (u / m) * B.kappa / (1 - B.kappa)) := by
    simp only [Rat.div_def]; grind
  have hκratio : B.kappa / (1 - B.kappa) ≤ (K1 / n) / (1 - K1 / n) :=
    rat_div_le_div_one_sub hκ0 hκ hq
  have hum0 : 0 ≤ u / m := rat_div_nonneg (Rat.le_of_lt hu) hm
  have hκterm : (u / m) * B.kappa / (1 - B.kappa) ≤
      (u / m) * ((K1 / n) / (1 - K1 / n)) := by
    have hEq : (u / m) * B.kappa / (1 - B.kappa) =
        (u / m) * (B.kappa / (1 - B.kappa)) := by simp only [Rat.div_def]; grind
    rw [hEq]
    exact Rat.mul_le_mul_of_nonneg_left hκratio hum0
  have hqid : (K1 / n) / (1 - K1 / n) = K1 / (n - K1) := by
    have hb : 1 - K1 / n ≠ 0 := Rat.ne_of_gt hq1
    have hd : n - K1 ≠ 0 := by grind
    rw [rat_div_eq_div_iff' hb hd]
    simp only [Rat.div_def]
    grind
  have hstep3 : 1 + (u / m) * B.kappa / (1 - B.kappa) ≤
      1 + (u / m) * K1 / (n - K1) := by
    rw [hqid] at hκterm
    have hEq : (u / m) * K1 / (n - K1) = (u / m) * (K1 / (n - K1)) := by
      simp only [Rat.div_def]; grind
    rw [hEq]
    grind
  have hfinal : B.gramCB Bc u ≤ sharpCB u m K0 K1 n := by
    calc
      B.gramCB Bc u ≤ (1 + K0 / n) / (1 - B.kappa) *
          (1 + ((u - m) / m) * B.kappa) := hstep1
      _ = (1 + K0 / n) * (1 + (u / m) * B.kappa / (1 - B.kappa)) := hstep2
      _ ≤ (1 + K0 / n) * (1 + (u / m) * K1 / (n - K1)) := by
          exact Rat.mul_le_mul_of_nonneg_left hstep3 (Rat.le_of_lt hN0)
  have hαltu : B.alpha < u := by grind
  have hCBpos : 0 < sharpCB u m K0 K1 n := by
    unfold sharpCB
    have hdiv0 : 0 ≤ (u / m) * K1 / (n - K1) :=
      rat_div_nonneg (Rat.mul_nonneg (rat_div_nonneg (Rat.le_of_lt hu) hm) hK1) (by grind)
    have h2 : 0 < 1 + (u / m) * K1 / (n - K1) := by grind
    exact Rat.mul_pos hN0 h2
  rw [B.gramPSD_iff_gramCB hD hS hBc hαltu hCBpos]
  exact hfinal

/-- Exact identity `n(C_B^* - 1) = K_inf + r K1 (K0+K1)/(n-K1)`, `K_inf=K0+rK1`. -/
theorem sharpCB_mul_sub_one {u m K0 K1 n : Rat}
    (hn : n ≠ 0) (hm : m ≠ 0) (hK1n : n - K1 ≠ 0) :
    n * (sharpCB u m K0 K1 n - 1) =
      (K0 + (u / m) * K1) + ((u / m) * (K0 + K1) * K1) / (n - K1) := by
  unfold sharpCB
  simp only [Rat.div_def]
  grind

/-- `sharpCB <= C_B^{lean}` under the public baseline validity hypotheses. -/
theorem sharpCB_le_lean {u m K0 K1 n : Rat}
    (hn : 0 < n) (hm : 0 < m) (hu : 0 < u)
    (hK0 : 0 ≤ K0) (hK1 : 0 ≤ K1) (hK1n : K1 < n) (hKn : K0 + 2 * K1 ≤ n) :
    sharpCB u m K0 K1 n ≤ 1 + (K0 + 2 * K1 + 4 * u * K1 / m) / n := by
  let a : Rat := K0 / n
  let b : Rat := K1 / n
  let r : Rat := u / m
  have ha : a = K0 / n := rfl
  have hb : b = K1 / n := rfl
  have hr : r = u / m := rfl
  have ha0 : 0 ≤ a := rat_div_nonneg hK0 hn
  have hb0 : 0 ≤ b := rat_div_nonneg hK1 hn
  have hb1 : b < 1 := by
    have hEq : 1 - b = (n - K1) / n := by simp only [Rat.div_def]; grind
    have hpos : 0 < 1 - b := by rw [hEq]; exact rat_div_pos (by grind) hn
    grind
  have h1b : 0 < 1 - b := by grind
  have hr0 : 0 ≤ r := rat_div_nonneg (Rat.le_of_lt hu) hm
  have hab : a + 2 * b ≤ 1 := by
    have hEq : a + 2 * b = (K0 + 2 * K1) / n := by simp only [Rat.div_def]; grind
    rw [hEq, rat_div_le_iff hn, Rat.one_mul]
    exact hKn
  have hbhalf : b ≤ (1 - a) / 2 := by grind
  have hqid : b / (1 - b) = K1 / (n - K1) := by
    have hbne : 1 - b ≠ 0 := Rat.ne_of_gt h1b
    have hd : n - K1 ≠ 0 := by grind
    rw [rat_div_eq_div_iff' hbne hd]
    dsimp only [b]
    simp only [Rat.div_def]
    grind
  have hrewrite : sharpCB u m K0 K1 n = (1 + a) * (1 + r * b / (1 - b)) := by
    unfold sharpCB
    rw [← ha, ← hr]
    have hEqAssoc : r * K1 / (n - K1) = r * (K1 / (n - K1)) := by
      simp only [Rat.div_def]; grind
    rw [hEqAssoc, ← hqid]
    simp only [Rat.div_def, Rat.mul_assoc]
  have hRHSrewrite : 1 + (K0 + 2 * K1 + 4 * u * K1 / m) / n =
      1 + a + 2 * b + 4 * r * b := by
    have hsplit : (K0 + 2 * K1 + 4 * u * K1 / m) / n =
        K0 / n + 2 * (K1 / n) + 4 * (u / m) * (K1 / n) := by
      simp only [Rat.div_def]; grind
    rw [hsplit, ← ha, ← hb, ← hr]
    grind
  have hdiff : (1 + a + (2 + 4 * r) * b) * (1 - b) -
      (1 + a) * (1 + r * b / (1 - b)) * (1 - b) =
        b * (2 + r * (3 - a) - (2 + 4 * r) * b) := by
    have h1bne : 1 - b ≠ 0 := Rat.ne_of_gt h1b
    simp only [Rat.div_def]
    grind
  have hbracket : 0 ≤ 2 + r * (3 - a) - (2 + 4 * r) * b := by
    have hle : (2 + 4 * r) * b ≤ (2 + 4 * r) * ((1 - a) / 2) :=
      Rat.mul_le_mul_of_nonneg_left hbhalf (by grind)
    have heq : (2 + 4 * r) * ((1 - a) / 2) = (1 + 2 * r) * (1 - a) := by
      simp only [Rat.div_def]; grind
    have hexp : (1 + 2 * r) * (1 - a) = 1 - a + 2 * r - 2 * r * a := by grind
    have hra : 0 ≤ r * a := Rat.mul_nonneg hr0 ha0
    have hpos : 0 ≤ 1 + r + r * a + a := by grind
    grind
  have hmul : 0 ≤ b * (2 + r * (3 - a) - (2 + 4 * r) * b) :=
    Rat.mul_nonneg hb0 hbracket
  have hle1 : (1 + a) * (1 + r * b / (1 - b)) * (1 - b) ≤
      (1 + a + (2 + 4 * r) * b) * (1 - b) := by
    rw [Rat.le_iff_sub_nonneg, hdiff]
    exact hmul
  have hle2 : (1 + a) * (1 + r * b / (1 - b)) ≤ 1 + a + (2 + 4 * r) * b :=
    rat_le_of_mul_le_mul_right h1b hle1
  have heq : 1 + a + (2 + 4 * r) * b = 1 + a + 2 * b + 4 * r * b := by grind
  rw [heq] at hle2
  rw [hrewrite, hRHSrewrite]
  exact hle2

/-- Sharp margin threshold `K1* = n0 (1-a)^2 / [4 (1+a)]` (report-175 eq. (3.3)). -/
def K1star4 (n0 a : Rat) : Rat := n0 * (1 - a) ^ 2 / (4 * (1 + a))

theorem opt_threshold_sharp {n0 K1 a : Rat}
    (hn0 : 0 < n0) (ha0 : 0 ≤ a) (ha1 : a < 1) :
    2 * K1 * (1 + a) / n0 ≤ (1 - a) ^ 2 / 2 ↔ K1 ≤ K1star4 n0 a := by
  have h1a : 0 < 1 + a := by grind
  have hden : 0 < 4 * (1 + a) := by grind
  have hstep1 : 2 * K1 * (1 + a) / n0 ≤ (1 - a) ^ 2 / 2 ↔
      K1 * (4 * (1 + a)) ≤ n0 * (1 - a) ^ 2 := by
    have hEq : 2 * K1 * (1 + a) / n0 = (K1 * (4 * (1 + a))) / (2 * n0) := by
      simp only [Rat.div_def]; grind
    rw [hEq]
    have h2n0pos : 0 < 2 * n0 := Rat.mul_pos (by grind : (0:Rat) < 2) hn0
    have hL : (K1 * (4 * (1 + a))) / (2 * n0) * (2 * n0) = K1 * (4 * (1 + a)) := by
      rw [Rat.div_mul_cancel (Rat.ne_of_gt h2n0pos)]
    have hR : ((1 - a) ^ 2 / 2) * (2 * n0) = n0 * (1 - a) ^ 2 := by
      simp only [Rat.div_def]; grind
    constructor
    · intro h
      have hmul := Rat.mul_le_mul_of_nonneg_right h (Rat.le_of_lt h2n0pos)
      rw [hL, hR] at hmul
      exact hmul
    · intro h
      rw [rat_div_le_iff h2n0pos]
      rw [hR]
      exact h
  have hstep2 : K1 * (4 * (1 + a)) ≤ n0 * (1 - a) ^ 2 ↔ K1 ≤ K1star4 n0 a := by
    unfold K1star4
    rw [rat_le_div_iff hden]
  exact hstep1.trans hstep2

/-- Stationarity equation for the interior optimizer: `n0 m^2 = 2 K1 u0 (u0 + m)`. -/
def optStat (n0 K1 u0 m : Rat) : Prop := n0 * m ^ 2 = 2 * K1 * u0 * (u0 + m)

/-- Uniqueness of the positive stationary root for `n0, K1, u0 > 0`. -/
theorem opt_stationary_unique_sharp {n0 K1 u0 m1 m2 : Rat}
    (hn0 : 0 < n0) (hK1 : 0 < K1) (hu0 : 0 < u0) (hm1 : 0 < m1) (hm2 : 0 < m2)
    (h1 : optStat n0 K1 u0 m1) (h2 : optStat n0 K1 u0 m2) : m1 = m2 := by
  unfold optStat at h1 h2
  by_cases h : m1 = m2
  · exact h
  · exfalso
    have hs1 : m1 ^ 2 = m1 * m1 := by rw [Rat.pow_succ]; simp
    have hs2 : m2 ^ 2 = m2 * m2 := by rw [Rat.pow_succ]; simp
    rw [hs1] at h1
    rw [hs2] at h2
    have hdiff : (m2 - m1) * (n0 * (m1 + m2) - 2 * K1 * u0) = 0 := by grind
    have hmne : m2 - m1 ≠ 0 := by grind
    have hsum : n0 * (m1 + m2) - 2 * K1 * u0 = 0 := by
      rcases Rat.mul_eq_zero.mp hdiff with hz | hz
      · exact absurd hz hmne
      · exact hz
    have hsum' : n0 * (m1 + m2) = 2 * K1 * u0 := by grind
    have hm1eq : n0 * m1 ^ 2 = n0 * (m1 + m2) * (u0 + m1) := by
      rw [hs1, h1, ← hsum']
    have hn0ne : n0 ≠ 0 := Rat.ne_of_gt hn0
    have hstep : m1 ^ 2 = (m1 + m2) * (u0 + m1) := by
      have hdiv := congrArg (fun t => t / n0) hm1eq
      have hL : n0 * m1 ^ 2 / n0 = m1 ^ 2 := by
        rw [show n0 * m1 ^ 2 = m1 ^ 2 * n0 by grind, Rat.mul_div_cancel hn0ne]
      have hR : n0 * (m1 + m2) * (u0 + m1) / n0 = (m1 + m2) * (u0 + m1) := by
        rw [show n0 * (m1 + m2) * (u0 + m1) = ((m1 + m2) * (u0 + m1)) * n0 by grind,
          Rat.mul_div_cancel hn0ne]
      rwa [hL, hR] at hdiv
    have hgt : (m1 + m2) * m1 < (m1 + m2) * (u0 + m1) := by
      have hsumpos : 0 < m1 + m2 := by grind
      have hu : m1 < u0 + m1 := by grind
      exact Rat.mul_lt_mul_of_pos_left hu hsumpos
    have hm1sq : m1 ^ 2 = m1 * m1 := by rw [Rat.pow_succ]; simp
    have hprod : (m1 + m2) * m1 = m1 * m1 + m2 * m1 := by grind
    have hm2m1 : 0 < m2 * m1 := Rat.mul_pos hm2 hm1
    grind

theorem K1star4_example : K1star4 2 0 = 1 / 2 := by
  unfold K1star4
  simp only [Rat.div_def]
  grind

theorem sharpCB_example : sharpCB 2 1 0 1 2 = 3 := by
  unfold sharpCB
  simp only [Rat.div_def]
  grind

/-! ## 2. X_avg shifted-class iid Gaussian constants -/

/-- Bernoulli inequality over `Rat`: `1 - k*x <= (1-x)^k` for `0<=x<=1`. -/
theorem rat_one_sub_pow_ge (x : Rat) (hx0 : 0 ≤ x) (hx1 : x ≤ 1) :
    ∀ k : Nat, 1 - (k : Rat) * x ≤ (1 - x) ^ k := by
  intro k
  induction k with
  | zero =>
      rw [Rat.pow_zero]
      have hk : ((0 : Nat) : Rat) = 0 := by simp
      rw [hk]
      grind
  | succ k ih =>
      have hpow : (1 - x) ^ (k + 1) = (1 - x) ^ k * (1 - x) := by
        rw [Rat.pow_succ]
      rw [hpow]
      have hk0 : (0 : Rat) ≤ (k : Rat) := by exact_mod_cast Nat.zero_le k
      have h1x : 0 ≤ 1 - x := by grind
      have hmul := Rat.mul_le_mul_of_nonneg_right ih h1x
      have hcast : ((k + 1 : Nat) : Rat) = (k : Rat) + 1 := by simp
      have hnon : 0 ≤ (k : Rat) * x ^ 2 := Rat.mul_nonneg hk0 (rat_sq_nonneg x)
      have hexp : (1 - (k : Rat) * x) * (1 - x) =
          1 - ((k : Rat) + 1) * x + (k : Rat) * x ^ 2 := by
        rw [Rat.pow_succ]; simp; grind
      have hstep : 1 - ((k + 1 : Nat) : Rat) * x ≤ (1 - (k : Rat) * x) * (1 - x) := by
        rw [hcast, hexp]
        grind
      exact Rat.le_trans hstep hmul

/-- Shifted-class iid Gaussian first-chaos value `eps_k = 1 - (n/(n+1))^k`. -/
def epsIid (n k : Nat) : Rat := 1 - ((n : Rat) / ((n : Rat) + 1)) ^ k

/-- `epsIid n k <= k/n` (`<= 2k/n'`), for every `n >= 1`. -/
theorem epsIid_le {n k : Nat} (hn : 0 < n) :
    epsIid n k ≤ (k : Rat) / (n : Rat) := by
  unfold epsIid
  have hnpos : (0 : Rat) < (n : Rat) := by exact_mod_cast hn
  have hn1pos : (0 : Rat) < (n : Rat) + 1 := by grind
  have hx0 : 0 ≤ 1 / ((n : Rat) + 1) := rat_div_nonneg (by grind) hn1pos
  have hx1 : 1 / ((n : Rat) + 1) ≤ 1 := by
    rw [rat_div_le_iff hn1pos, Rat.one_mul]; grind
  have hber := rat_one_sub_pow_ge (1 / ((n : Rat) + 1)) hx0 hx1 k
  have hratio : (n : Rat) / ((n : Rat) + 1) = 1 - 1 / ((n : Rat) + 1) := by
    simp only [Rat.div_def]; grind
  rw [hratio]
  have hk0 : (0 : Rat) ≤ (k : Rat) := by exact_mod_cast Nat.zero_le k
  have hstep : 1 - (1 - 1 / ((n : Rat) + 1)) ^ k ≤ (k : Rat) / ((n : Rat) + 1) := by
    have h1 : 1 - (1 - 1 / ((n : Rat) + 1)) ^ k ≤ (k : Rat) * (1 / ((n : Rat) + 1)) := by
      grind
    have h2 : (k : Rat) * (1 / ((n : Rat) + 1)) = (k : Rat) / ((n : Rat) + 1) := by
      simp only [Rat.div_def, Rat.one_mul]
    rwa [h2] at h1
  have hdenle : (k : Rat) / ((n : Rat) + 1) ≤ (k : Rat) / (n : Rat) := by
    apply rat_div_le_div_left (a := (k : Rat)) (b := (n : Rat) + 1) (c := (n : Rat)) hk0 hnpos
    grind
  exact Rat.le_trans hstep hdenle

/-- Full iid Gaussian first-chaos value in dimension `d`: `1 - (np/(np+1))^d`. -/
def epsIidD (np : Rat) (d : Nat) : Rat := 1 - (np / (np + 1)) ^ d

theorem epsIid_4_values :
    epsIid 4 1 = 1 / 5 ∧ epsIid 4 2 = 9 / 25 ∧
    epsIid 4 3 = 61 / 125 ∧ epsIid 4 4 = 369 / 625 := by
  unfold epsIid
  simp only [Rat.div_def, rat_pow_four, rat_pow_three, rat_pow_two]
  grind

theorem epsIidD_8_4 : epsIidD 8 4 = 2465 / 6561 := by
  unfold epsIidD
  simp only [Rat.div_def, rat_pow_four, rat_pow_three, rat_pow_two]
  grind

theorem epsIidD_8_4_np_lt : 8 * epsIidD 8 4 < 4 := by
  rw [epsIidD_8_4]
  simp only [Rat.div_def]; grind

theorem epsIidD_8_3_np_lt : 8 * epsIidD 8 3 < 3 := by
  unfold epsIidD
  simp only [Rat.div_def, rat_pow_three, rat_pow_two]
  grind

/-! ## 3. Product-block gap-count lemma -/

/-- Gap contribution to the `D_S` count in the 1D product-block theorem. -/
def mgap (n g : Nat) : Nat := if g ≤ n then 2 * g else 2 * n + 1

/-- Gap contribution to the `N_S` boundary-cut count. -/
def ngap (n g : Nat) : Nat := if g ≤ n then (if g = n then 1 else 0) else 2

theorem gap_ineq {n g : Nat} (hn : 1 ≤ n) :
    (2 * n + 1) * ngap n g ≤ 2 * mgap n g := by
  unfold mgap ngap
  by_cases h1 : g ≤ n
  · rw [if_pos h1, if_pos h1]
    by_cases h2 : g = n
    · rw [if_pos h2]; subst h2; grind
    · rw [if_neg h2]; grind
  · rw [if_neg h1, if_neg h1]; grind

def sumNat (f : Nat → Nat) : List Nat → Nat
  | [] => 0
  | a :: t => f a + sumNat f t

theorem gap_sum_ineq {n : Nat} (hn : 1 ≤ n) (L : List Nat) :
    (2 * n + 1) * sumNat (ngap n) L ≤ 2 * sumNat (mgap n) L := by
  induction L with
  | nil => simp [sumNat]
  | cons a t ih =>
      have ha := gap_ineq (n := n) (g := a) hn
      simp only [sumNat]
      rw [Nat.mul_add, Nat.mul_add]
      exact Nat.add_le_add ha ih

theorem gap_count_bound {n N D : Rat} (hn : 0 < n)
    (h : (2 * n + 1) * N ≤ 2 * D) :
    N ≤ 2 * D / (2 * n + 1) := by
  have hpos : 0 < 2 * n + 1 := by grind
  rw [rat_le_div_iff hpos, Rat.mul_comm N (2 * n + 1)]
  exact h

/-! ## 4. RP / coarse-product / constrained hidden-fibre leakage formulas -/

def deltaRP (N V : Rat) : Rat :=
  (N - V) / ((3 * N - 2 * V) * (2 * N - V))

def deltaProd (N V : Rat) : Rat :=
  (N - V) / (V * (N - V) + N * (N - 1))

def deltaConstrained (N V : Rat) : Rat :=
  (N - V) / (V * (N + V))

theorem deltaRP_q16 {N : Rat} (hN : N ≠ 0) :
    deltaRP N (N / 16) = 120 / (713 * N) := by
  unfold deltaRP
  have hnum : N - N / 16 = (15 / 16) * N := by grind
  have hd1 : 3 * N - 2 * (N / 16) = (23 / 8) * N := by grind
  have hd2 : 2 * N - N / 16 = (31 / 16) * N := by grind
  rw [hnum, hd1, hd2]
  simp only [Rat.div_def]
  grind

theorem deltaProd_q16 {N : Rat} (hN : N ≠ 0) (hden : 271 * N - 256 ≠ 0) :
    deltaProd N (N / 16) = 240 / (271 * N - 256) := by
  unfold deltaProd
  have hnum : N - N / 16 = (15 / 16) * N := by grind
  have hd : (N / 16) * (N - N / 16) + N * (N - 1) =
      N * (271 * N - 256) / 256 := by
    simp only [Rat.div_def]; grind
  rw [hd, hnum]
  have hprod : N * (271 * N - 256) ≠ 0 := by
    intro h0
    rcases Rat.mul_eq_zero.mp h0 with h | h
    · exact hN h
    · exact hden h
  simp only [Rat.div_def]
  grind

theorem deltaConstrained_q16 {N : Rat} (hN : N ≠ 0) :
    deltaConstrained N (N / 16) = 240 / (17 * N) := by
  unfold deltaConstrained
  have hnum : N - N / 16 = (15 / 16) * N := by grind
  have hd : (N / 16) * (N + N / 16) = 17 * N * N / 256 := by
    simp only [Rat.div_def]; grind
  rw [hnum, hd]
  simp only [Rat.div_def]
  grind

theorem deltaRP_q16_norm {N : Rat} (hN : N ≠ 0) :
    deltaRP N (N / 16) * (N / 16) ^ 2 / 2 = 15 * N / 45632 := by
  rw [deltaRP_q16 hN]
  simp only [rat_pow_two, Rat.div_def]
  grind

theorem deltaConstrained_q16_norm {N : Rat} (hN : N ≠ 0) :
    deltaConstrained N (N / 16) * (N / 16) ^ 2 = 15 * N / 272 := by
  rw [deltaConstrained_q16 hN]
  simp only [rat_pow_two, Rat.div_def]
  grind

theorem deltaProd_q16_norm {N : Rat} (hN : N ≠ 0) (hden : 271 * N - 256 ≠ 0) :
    deltaProd N (N / 16) * (N / 16) ^ 2 =
      15 * N ^ 2 / (16 * (271 * N - 256)) := by
  rw [deltaProd_q16 hN hden]
  simp only [rat_pow_two, Rat.div_def]
  have hprod : N * (271 * N - 256) ≠ 0 := by
    intro h0
    rcases Rat.mul_eq_zero.mp h0 with h | h
    · exact hN h
    · exact hden h
  grind

theorem constrained_eps_lower {q : Rat} (hq0 : 0 ≤ q) (hq : q ≤ 1 / 16) :
    (15 : Rat) / 32 ≤ (1 - q) / 2 := by
  simp only [Rat.div_def]; grind

theorem cross_diag_identity {V : Rat} (hV : V ≠ 0) :
    (V * V - V) / V = V - 1 := by
  simp only [Rat.div_def]
  grind

/-! ## 5. 2D Z2 tube exact separator -/

/-- 2D Z2 tube `(X_avg)` constant `eps(m) = m^4/(1+m^4+m^8)`. -/
def tubeEps (m : Rat) : Rat :=
  m ^ 4 / (1 + m ^ 4 + (m ^ 4) ^ 2)

/-- Tube `||S|| = 2 L_x eps(m)`. -/
def tubeNorm (Lx m : Rat) : Rat := 2 * Lx * tubeEps m

theorem rat_quad_pos (x : Rat) : 0 < x ^ 2 + x + 1 := by
  have hsq : 0 ≤ (x + 1 / 2) ^ 2 := rat_sq_nonneg _
  have heq : x ^ 2 + x + 1 = (x + 1 / 2) ^ 2 + 3 / 4 := by
    rw [Rat.pow_succ]; simp; grind
  rw [heq]
  grind

theorem tubeEps_half : tubeEps (1 / 2) = 16 / 273 := by
  unfold tubeEps
  have h4 : (1 / 2 : Rat) ^ 4 = 1 / 16 := by
    simp only [Rat.div_def, rat_pow_four, rat_pow_three, rat_pow_two]; grind
  rw [h4]
  simp only [rat_pow_two, Rat.div_def]
  grind

theorem tube_identity (m : Rat) :
    2 / 3 - 2 * tubeEps m =
      2 * (1 - m ^ 4) ^ 2 / (3 * (1 + m ^ 4 + (m ^ 4) ^ 2)) := by
  unfold tubeEps
  have hden : (1 + m ^ 4 + (m ^ 4) ^ 2) ≠ 0 := by
    have hp := rat_quad_pos (m ^ 4)
    grind
  simp only [Rat.div_def]
  grind

theorem tube_np_eps_le (m : Rat) : 2 * tubeEps m ≤ 2 / 3 := by
  have hid := tube_identity m
  have hdenpos : 0 < 3 * (1 + m ^ 4 + (m ^ 4) ^ 2) := by
    have hp := rat_quad_pos (m ^ 4); grind
  have hnon : 0 ≤ 2 * (1 - m ^ 4) ^ 2 / (3 * (1 + m ^ 4 + (m ^ 4) ^ 2)) :=
    rat_div_nonneg (Rat.mul_nonneg (by grind) (rat_sq_nonneg (1 - m ^ 4))) hdenpos
  have hnon2 : 0 ≤ 2 / 3 - 2 * tubeEps m := by rw [hid]; exact hnon
  grind

theorem tubeNorm_4_half : tubeNorm 4 (1 / 2) = 128 / 273 := by
  unfold tubeNorm
  rw [tubeEps_half]
  simp only [Rat.div_def]; grind

theorem tubeNorm_6_half : tubeNorm 6 (1 / 2) = 64 / 91 := by
  unfold tubeNorm
  rw [tubeEps_half]
  simp only [Rat.div_def]; grind

theorem tubeNorm_8_half : tubeNorm 8 (1 / 2) = 256 / 273 := by
  unfold tubeNorm
  rw [tubeEps_half]
  simp only [Rat.div_def]; grind

/-! ## 6. 4D G0 cube-dilation counting counterexample -/

/-- 4D cube-dilation ratio `R_max(n) = (2(n+1)/(2n+1))^4`. -/
def g0Ratio (n : Rat) : Rat := (2 * (n + 1) / (2 * n + 1)) ^ 4

theorem g0_count_ratio (n : Rat) (h : 2 * n + 1 ≠ 0) :
    16 * (n + 1) ^ 4 / (2 * n + 1) ^ 4 = g0Ratio n := by
  unfold g0Ratio
  have hdiv : (2 * (n + 1) / (2 * n + 1)) ^ 4 =
      (2 * (n + 1)) ^ 4 / (2 * n + 1) ^ 4 := by
    simp only [rat_pow_four, rat_pow_three, rat_pow_two, Rat.div_def]; grind
  rw [hdiv]
  have hpow : (2 * (n + 1)) ^ 4 = 16 * (n + 1) ^ 4 := by
    simp only [rat_pow_four, rat_pow_three, rat_pow_two]; grind
  rw [hpow]

/-- **4D G0 cube-dilation lemma is false** (report-213): for all `n >= 2`,
`(2(n+1)/(2n+1))^4 > 1 + 2/n`. -/
theorem g0_dilation_counterexample {n : Rat} (hn : 2 ≤ n) :
    1 + 2 / n < g0Ratio n := by
  unfold g0Ratio
  have hn0 : 0 < n := by grind
  have h2n1 : 0 < 2 * n + 1 := by grind
  have hbase : 2 * (n + 1) / (2 * n + 1) = 1 + 1 / (2 * n + 1) := by
    simp only [Rat.div_def]; grind
  rw [hbase]
  have hx0 : 0 ≤ 1 / (2 * n + 1) := rat_div_nonneg (by grind) h2n1
  have hpow : (1 + 1 / (2 * n + 1)) ^ 4 =
      1 + 4 * (1 / (2 * n + 1)) + 6 * (1 / (2 * n + 1)) ^ 2 +
        4 * (1 / (2 * n + 1)) ^ 3 + (1 / (2 * n + 1)) ^ 4 := by
    simp only [rat_pow_four, rat_pow_three, rat_pow_two]; grind
  rw [hpow]
  have hx3 : 0 ≤ (1 / (2 * n + 1)) ^ 3 := rat_pow_nonneg_of_nonneg hx0 3
  have hx4 : 0 ≤ (1 / (2 * n + 1)) ^ 4 := rat_pow_nonneg_of_nonneg hx0 4
  have hnon3 : 0 ≤ 4 * (1 / (2 * n + 1)) ^ 3 + (1 / (2 * n + 1)) ^ 4 := by
    have h := Rat.add_nonneg (Rat.mul_nonneg (by grind : (0 : Rat) ≤ 4) hx3) hx4
    grind
  have hdiff : (1 + 4 * (1 / (2 * n + 1)) + 6 * (1 / (2 * n + 1)) ^ 2) - (1 + 2 / n) =
      2 * (n - 1) / (n * (2 * n + 1) ^ 2) := by
    simp only [rat_pow_two, Rat.div_def]; grind
  have hpos : 0 < 2 * (n - 1) / (n * (2 * n + 1) ^ 2) :=
    rat_div_pos (by grind) (Rat.mul_pos hn0 (rat_sq_pos h2n1))
  have hgt : 1 + 2 / n < 1 + 4 * (1 / (2 * n + 1)) + 6 * (1 / (2 * n + 1)) ^ 2 := by
    have hdiffpos : 0 <
        (1 + 4 * (1 / (2 * n + 1)) + 6 * (1 / (2 * n + 1)) ^ 2) - (1 + 2 / n) := by
      rw [hdiff]; exact hpos
    grind
  grind

theorem g0Ratio_2 : g0Ratio 2 = 1296 / 625 := by
  unfold g0Ratio
  simp only [rat_pow_four, rat_pow_three, rat_pow_two, Rat.div_def]; grind

theorem g0Ratio_4 : g0Ratio 4 = 10000 / 6561 := by
  unfold g0Ratio
  simp only [rat_pow_four, rat_pow_three, rat_pow_two, Rat.div_def]; grind

theorem g0Ratio_16 : g0Ratio 16 = 1336336 / 1185921 := by
  unfold g0Ratio
  simp only [rat_pow_four, rat_pow_three, rat_pow_two, Rat.div_def]; grind

/-! ## 7. Seam / overlap polynomials and C_sec finite values -/

/-- Corrected per-offset Schur row polynomial (report-196). -/
def Rw (np : Rat) : Rat := 4 * np ^ 3 - 18 * np ^ 2 + 28 * np - 15

/-- Actual fixed-cube cut-overlap row sum (report-196). -/
def Wactual (np : Rat) : Rat := 64 * np ^ 3 - 216 * np ^ 2 + 248 * np - 97

theorem Rw_2 : Rw 2 = 1 := by
  unfold Rw; simp only [rat_pow_three, rat_pow_two]; grind
theorem Rw_4 : Rw 4 = 65 := by
  unfold Rw; simp only [rat_pow_three, rat_pow_two]; grind
theorem Rw_6 : Rw 6 = 369 := by
  unfold Rw; simp only [rat_pow_three, rat_pow_two]; grind
theorem Rw_8 : Rw 8 = 1105 := by
  unfold Rw; simp only [rat_pow_three, rat_pow_two]; grind

theorem Wactual_2 : Wactual 2 = 47 := by
  unfold Wactual; simp only [rat_pow_three, rat_pow_two]; grind
theorem Wactual_4 : Wactual 4 = 1535 := by
  unfold Wactual; simp only [rat_pow_three, rat_pow_two]; grind
theorem Wactual_6 : Wactual 6 = 7439 := by
  unfold Wactual; simp only [rat_pow_three, rat_pow_two]; grind
theorem Wactual_8 : Wactual 8 = 20831 := by
  unfold Wactual; simp only [rat_pow_three, rat_pow_two]; grind

theorem Rw_16_lt_Wactual (np : Rat) : 16 * Rw np < Wactual np := by
  unfold Rw Wactual
  have hsq : 0 ≤ (np - 25 / 18) ^ 2 := rat_sq_nonneg _
  have heq : (64 * np ^ 3 - 216 * np ^ 2 + 248 * np - 97) -
      (16 * (4 * np ^ 3 - 18 * np ^ 2 + 28 * np - 15)) =
      72 * (np - 25 / 18) ^ 2 + 37 / 9 := by
    simp only [rat_pow_two]; grind
  have hpos : 0 < (64 * np ^ 3 - 216 * np ^ 2 + 248 * np - 97) -
      (16 * (4 * np ^ 3 - 18 * np ^ 2 + 28 * np - 15)) := by
    rw [heq]
    have hterm : 0 ≤ 72 * (np - 25 / 18) ^ 2 := Rat.mul_nonneg (by grind) hsq
    grind
  grind

theorem Wactual_lt_64 (np : Rat) : Wactual np < 64 * np ^ 3 := by
  unfold Wactual
  have hsq : 0 ≤ (np - 31 / 54) ^ 2 := rat_sq_nonneg _
  have heq : 64 * np ^ 3 - (64 * np ^ 3 - 216 * np ^ 2 + 248 * np - 97) =
      216 * (np - 31 / 54) ^ 2 + 697 / 27 := by
    simp only [rat_pow_two]; grind
  have hpos : 0 < 64 * np ^ 3 - (64 * np ^ 3 - 216 * np ^ 2 + 248 * np - 97) := by
    rw [heq]
    have hterm : 0 ≤ 216 * (np - 31 / 54) ^ 2 := Rat.mul_nonneg (by grind) hsq
    grind
  grind

theorem Rw_16_lt_64 (np : Rat) : 16 * Rw np < 64 * np ^ 3 := by
  unfold Rw
  have heq : 64 * np ^ 3 - 16 * (4 * np ^ 3 - 18 * np ^ 2 + 28 * np - 15) =
      16 * (18 * (np - 7 / 9) ^ 2 + 37 / 9) := by
    simp only [rat_pow_two]; grind
  have hsq : 0 ≤ (np - 7 / 9) ^ 2 := rat_sq_nonneg _
  have hpos : 0 < 64 * np ^ 3 - 16 * (4 * np ^ 3 - 18 * np ^ 2 + 28 * np - 15) := by
    rw [heq]
    have hterm : 0 ≤ 18 * (np - 7 / 9) ^ 2 := Rat.mul_nonneg (by grind) hsq
    grind
  grind

/-- `C_sec` single-link geometric weight `G_r = (n'-2r-1)(n'-2r)^3` (d=4). -/
def Gcs (np r : Rat) : Rat := (np - 2 * r - 1) * (np - 2 * r) ^ 3

/-- Single-link covering count `T = (n'+1) n'^3` (d=4). -/
def Tcs (np : Rat) : Rat := (np + 1) * np ^ 3

theorem Csec_4_half :
    4 * (1 - (1 - 1 / 2) * (Gcs 4 1) / (Tcs 4)) = 79 / 20 := by
  unfold Gcs Tcs
  simp only [rat_pow_three, rat_pow_two, Rat.div_def]
  grind

theorem Csec_8_half :
    8 * (1 - (1 - 1 / 2) *
      (Gcs 8 1 + Gcs 8 2 * (1 / 2) + Gcs 8 3 * (1 / 2) ^ 2) / (Tcs 8)) =
      4019 / 576 := by
  unfold Gcs Tcs
  simp only [rat_pow_three, rat_pow_two, Rat.div_def]
  grind

theorem rat_pow_five (x : Rat) : x ^ 5 = x ^ 4 * x := by rw [Rat.pow_succ]
theorem rat_pow_six (x : Rat) : x ^ 6 = x ^ 5 * x := by rw [Rat.pow_succ]

theorem Csec_16_half :
    16 * (1 - (1 - 1 / 2) *
      (Gcs 16 1 + Gcs 16 2 * (1 / 2) + Gcs 16 3 * (1 / 2) ^ 2 +
        Gcs 16 4 * (1 / 2) ^ 3 + Gcs 16 5 * (1 / 2) ^ 4 +
        Gcs 16 6 * (1 / 2) ^ 5 + Gcs 16 7 * (1 / 2) ^ 6) / (Tcs 16)) =
      730531 / 69632 := by
  unfold Gcs Tcs
  simp only [rat_pow_six, rat_pow_five, rat_pow_four, rat_pow_three,
    rat_pow_two, Rat.div_def]
  grind

theorem csec_limit_d4_half :
    2 * ((4 : Rat) + 1 - 1 / 2) / (1 - 1 / 2) = 18 := by
  simp only [Rat.div_def]; grind

theorem csec_cover_limit_d4_half : (1 - 1 / 2 : Rat) * 18 = 9 := by
  grind

theorem csec_ratios :
    1 < (79 : Rat) / 20 ∧ (79 : Rat) / 20 < 4019 / 576 ∧
    (4019 : Rat) / 576 < 730531 / 69632 := by
  simp only [Rat.div_def]; grind

/-! ## 8. Pinning / conditional-independence algebra and boundary-rank arithmetic -/

/-- Conditional-independence pinning bound (report-101 Prop. 1, scalar core):
if `E' >= (M/np) Var` then `Var/E' <= np/M`. -/
theorem pinning_ratio_le {Var E' M np : Rat} (hM : 0 < M) (hnp : 0 < np)
    (hE : 0 < E') (h : (M / np) * Var ≤ E') :
    Var / E' ≤ np / M := by
  rw [rat_div_le_iff hE]
  have hfac : 0 < np / M := rat_div_pos hnp hM
  have hmul := Rat.mul_le_mul_of_nonneg_left h (Rat.le_of_lt hfac)
  have hMne : M ≠ 0 := Rat.ne_of_gt hM
  have hnpne : np ≠ 0 := Rat.ne_of_gt hnp
  have h1 : (np / M) * (M / np) = 1 := by
    simp only [Rat.div_def]
    grind
  have hL : (np / M) * (M / np * Var) = Var := by
    rw [← Rat.mul_assoc, h1, Rat.one_mul]
  rw [hL] at hmul
  exact hmul

/-- Boundary-rank counterexample arithmetic (`rank(D_x)=2^{L-|T|}`): the claimed
`<= q^2 = 4` ceiling is violated at `L=4` (`8` and `4`) and `L=6` (`32` and `16`). -/
theorem boundary_rank_values :
    (2 : Nat) ^ 3 = 8 ∧ (2 : Nat) ^ 2 = 4 ∧
    (2 : Nat) ^ 5 = 32 ∧ (2 : Nat) ^ 4 = 16 := by decide

theorem boundary_rank_exceeds_q2 : (4 : Nat) < 2 ^ 3 := by decide

end YM.W38_219
