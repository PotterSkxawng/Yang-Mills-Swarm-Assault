import Init

/-!
# Finite/rational Lean core for the all-tori (H1) posterior score-covariance reduction

Pure Lean 4 core (`import Init`, no Mathlib, no `sorry`, no `native_decide`,
no new axioms).  Every theorem below is a finite or rational statement; none
is a theorem about the 4D SU(2) Wilson measure.  Labels in the companion
`REPORT.md` are `PROVED` for these rational facts and `PROVED-CONDITIONAL`
for the statements conditioned on the open covariance decay hypothesis.

Sections
1. Rational/power/sum helpers.
2. All-tori shell reduction and exact tail bounds
   (polynomial `p = 5`; exponential telescoper).
3. Prop. 168 rational constants: `B_W, q_W, eta, K_b, h_{b-2}`;
   exact identity `h = K^2 + (B+1) K`; `b=4` vacuity; exact `beta_h(8)`
   bracket `(43/500, 87/1000)`; `k=12, beta=14` tuning certificate.
4. Exact discrete posterior-form counterexample
   (`Cov = eta^2 mu^2 / (1 - eta^2 mu^2)^2`) and its rational
   divergence family `M = 2^{5k}`, `eta = mu = 2^{-k}`.
-/

namespace YM.H1AllTori.Core

/-! ## 1. Rational, power and finite-sum helpers -/

theorem pow_add' (x : Rat) : ∀ m n : Nat, x^(m+n) = x^m * x^n
  | m, 0 => by
      rw [Nat.add_zero, Rat.pow_zero, Rat.mul_one]
  | m, n+1 => by
      have h1 : m + (n+1) = (m + n) + 1 := by omega
      rw [h1, Rat.pow_succ, Rat.pow_succ, pow_add' x m n, Rat.mul_assoc]

theorem pow_succ' (x : Rat) (n : Nat) : x^(n+1) = x * x^n := by
  rw [Rat.pow_succ, Rat.mul_comm]

theorem pow_mul' (x y : Rat) : ∀ n : Nat, (x * y)^n = x^n * y^n
  | 0 => by rw [Rat.pow_zero, Rat.pow_zero, Rat.pow_zero, Rat.mul_one]
  | n+1 => by
      rw [pow_succ', pow_succ', pow_succ', pow_mul' x y n]
      grind

theorem pow_pow' (x : Rat) : ∀ a b : Nat, (x^a)^b = x^(a*b)
  | a, 0 => by rw [Nat.mul_zero, Rat.pow_zero, Rat.pow_zero]
  | a, b+1 => by
      rw [pow_succ', pow_pow' x a b, ← pow_add']
      congr 1
      rw [Nat.mul_succ, Nat.add_comm]

theorem one_pow' : ∀ n : Nat, ((1:Rat)^n) = 1
  | 0 => by rw [Rat.pow_zero]
  | n+1 => by rw [pow_succ', one_pow' n, Rat.mul_one]

theorem pow_one' (x : Rat) : x^1 = x := by
  rw [pow_succ', Rat.pow_zero, Rat.mul_one]

theorem pow_le_one' (x : Rat) (hx0 : 0 ≤ x) (hx1 : x ≤ 1) : ∀ n : Nat, x^n ≤ 1
  | 0 => by rw [Rat.pow_zero]; exact Rat.le_refl
  | n+1 => by
      rw [Rat.pow_succ]
      have hn := pow_le_one' x hx0 hx1 n
      have hxn : 0 ≤ x^n := Rat.pow_nonneg (n:=n) hx0
      have h : x^n * x ≤ 1 * x := Rat.mul_le_mul_of_nonneg_right hn hx0
      rw [Rat.one_mul] at h
      exact Rat.le_trans h hx1

theorem pow_le_of_le_one' (x : Rat) (hx0 : 0 ≤ x) (hx1 : x ≤ 1)
    {m n : Nat} (h : m ≤ n) : x^n ≤ x^m := by
  have hd : ∃ d, n = m + d := ⟨n - m, by omega⟩
  rcases hd with ⟨d, rfl⟩
  rw [pow_add']
  have hxd := pow_le_one' x hx0 hx1 d
  have hxm : 0 ≤ x^m := Rat.pow_nonneg (n:=m) hx0
  have hle := Rat.mul_le_mul_of_nonneg_left hxd hxm
  rwa [Rat.mul_one] at hle

theorem pow_mono' (x y : Rat) (hxy : x ≤ y) (hx : 0 ≤ x) : ∀ n : Nat, x^n ≤ y^n
  | 0 => by rw [Rat.pow_zero, Rat.pow_zero]; exact Rat.le_refl
  | n+1 => by
      rw [pow_succ', pow_succ']
      have hxn : x^n ≤ y^n := pow_mono' x y hxy hx n
      have hyn : 0 ≤ y^n := Rat.pow_nonneg (n:=n) (Rat.le_trans hx hxy)
      have h1 : y * x^n ≤ y * y^n := Rat.mul_le_mul_of_nonneg_left hxn (Rat.le_trans hx hxy)
      have h2 : x * x^n ≤ y * x^n := Rat.mul_le_mul_of_nonneg_right hxy (Rat.pow_nonneg (n:=n) hx)
      exact Rat.le_trans h2 h1

theorem one_le_pow' (x : Rat) (hx : 1 ≤ x) : ∀ n : Nat, (1:Rat) ≤ x^n
  | 0 => by rw [Rat.pow_zero]; exact Rat.le_refl
  | n+1 => by
      rw [pow_succ']
      have hn := one_le_pow' x hx n
      have hx0 : 0 ≤ x := Rat.le_trans (by decide : (0:Rat) ≤ 1) hx
      have hxn : 0 ≤ x^n := Rat.le_trans (by decide : (0:Rat) ≤ 1) hn
      have h2 : (1:Rat) * x^n ≤ x * x^n := Rat.mul_le_mul_of_nonneg_right hx hxn
      rw [Rat.one_mul] at h2
      exact Rat.le_trans hn h2

theorem pow_le_of_one_le (x : Rat) (hx : 1 ≤ x) {m n : Nat} (h : m ≤ n) : x^m ≤ x^n := by
  have hd : ∃ d, n = m + d := ⟨n - m, by omega⟩
  rcases hd with ⟨d, rfl⟩
  rw [pow_add']
  have hxd := one_le_pow' x hx d
  have hxm : 0 ≤ x^m := Rat.pow_nonneg (n:=m) (Rat.le_trans (by decide : (0:Rat) ≤ 1) hx)
  have hle := Rat.mul_le_mul_of_nonneg_left hxd hxm
  rwa [Rat.mul_one] at hle

theorem rat_nat_pos {b : Nat} (hb : 0 < b) : (0 : Rat) < (b : Rat) :=
  Rat.natCast_lt_natCast.mpr hb

theorem rat_nat_ne_zero {b : Nat} (hb : b ≠ 0) : (b : Rat) ≠ 0 := by
  intro h
  exact hb ((Rat.natCast_eq_zero_iff).mp h)

theorem rat_pos_ne_zero {a : Rat} (ha : 0 < a) : a ≠ 0 := by
  intro hz; rw [hz] at ha; exact Rat.lt_irrefl ha

theorem rat_div_pos {a b : Rat} (ha : 0 < a) (hb : 0 < b) : 0 < a / b := by
  rw [Rat.div_def]
  exact Rat.mul_pos ha (Rat.inv_pos.mpr hb)

theorem rat_nonneg_half : (0:Rat) ≤ 1/2 :=
  Rat.le_of_lt (rat_div_pos (by decide : (0:Rat) < 1) (by decide : (0:Rat) < 2))

theorem rat_pos_half : (0:Rat) < 1/2 :=
  rat_div_pos (by decide : (0:Rat) < 1) (by decide : (0:Rat) < 2)

theorem rat_half_le_one : (1/2 : Rat) ≤ 1 := by grind

theorem rat_nonneg_thousandth : (0:Rat) ≤ 1/1000 :=
  Rat.le_of_lt (rat_div_pos (by decide : (0:Rat) < 1) (by decide : (0:Rat) < 1000))

theorem rat_nonneg_500th : (0:Rat) ≤ 1/500 :=
  Rat.le_of_lt (rat_div_pos (by decide : (0:Rat) < 1) (by decide : (0:Rat) < 500))

theorem rat_nonneg_63_64 : (0:Rat) ≤ 63/64 :=
  Rat.le_of_lt (rat_div_pos (by decide : (0:Rat) < 63) (by decide : (0:Rat) < 64))

theorem rat_63_64_le_one : (63/64 : Rat) ≤ 1 := by grind

theorem rat_nonneg_56_57 : (0:Rat) ≤ 56/57 :=
  Rat.le_of_lt (rat_div_pos (by decide : (0:Rat) < 56) (by decide : (0:Rat) < 57))

theorem rat_one_add_63 : (1:Rat) + (1/63:Rat) = 64/63 := by grind

theorem rat_127_63 : (1:Rat) + ((64:Nat):Rat) * (1/63) = 127/63 := by grind

theorem rat_two_le_127_63 : (2:Rat) ≤ 127/63 := by grind

theorem rat_64_63_mul : (64/63 : Rat) * (63/64) = 1 := by grind

theorem rat_six_times_14 : (6:Rat) * 14 = 84 := by grind

theorem rat_two_mul_half : (2:Rat) * (1/2) = 1 := by grind

theorem rat_half_pow4 : (1/2 : Rat)^4 = 1/16 := by
  rw [pow_succ', pow_succ', pow_succ', pow_one']; grind

theorem two_mul_one_div (x : Rat) : (2:Rat) * (1 / x) = 2 / x := by
  rw [Rat.div_def, Rat.div_def, Rat.one_mul]

theorem rat_two_div_sq (c : Rat) (hc : c ≠ 0) : ((2:Rat) / c)^2 = 4 / c^2 := by
  rw [Rat.div_def, Rat.div_def]
  rw [Rat.pow_succ, Rat.pow_succ, Rat.pow_succ, Rat.pow_succ]
  rw [Rat.pow_zero, Rat.pow_zero]
  grind

theorem div_le_of_mul_le {a b c : Rat} (hb : 0 < b) (h : a ≤ c * b) : a / b ≤ c := by
  have hinv : 0 ≤ b⁻¹ := Rat.le_of_lt (Rat.inv_pos.mpr hb)
  have hm := Rat.mul_le_mul_of_nonneg_right h hinv
  rw [Rat.div_def]
  have hright : c * b * b⁻¹ = c := by
    rw [Rat.mul_assoc, Rat.mul_inv_cancel b (rat_pos_ne_zero hb), Rat.mul_one]
  rw [hright] at hm
  exact hm

theorem le_div_of_mul_le {a b c : Rat} (hb : 0 < b) (h : a * b ≤ c) : a ≤ c / b := by
  have hinv : 0 ≤ b⁻¹ := Rat.le_of_lt (Rat.inv_pos.mpr hb)
  have hm := Rat.mul_le_mul_of_nonneg_right h hinv
  rw [Rat.div_def]
  have hleft : a * b * b⁻¹ = a := by
    rw [Rat.mul_assoc, Rat.mul_inv_cancel b (rat_pos_ne_zero hb), Rat.mul_one]
  rw [hleft] at hm
  exact hm

theorem inv_le_inv_of_le {a b : Rat} (ha : 0 < a) (h : a ≤ b) : b⁻¹ ≤ a⁻¹ := by
  have hb : 0 < b := by grind
  have h1 : (1:Rat) ≤ b * a⁻¹ := by
    have hm := Rat.mul_le_mul_of_nonneg_right h (Rat.le_of_lt (Rat.inv_pos.mpr ha))
    -- a*a⁻¹ ≤ b*a⁻¹
    have hcan : a * a⁻¹ = 1 := Rat.mul_inv_cancel a (rat_pos_ne_zero ha)
    rw [hcan] at hm
    exact hm
  have hm2 := Rat.mul_le_mul_of_nonneg_right h1 (Rat.le_of_lt (Rat.inv_pos.mpr hb))
  -- 1*b⁻¹ ≤ (b*a⁻¹)*b⁻¹
  have hrhs : b * a⁻¹ * b⁻¹ = a⁻¹ := by
    rw [Rat.mul_comm b a⁻¹, Rat.mul_assoc, Rat.mul_inv_cancel b (rat_pos_ne_zero hb), Rat.mul_one]
  rw [Rat.one_mul, hrhs] at hm2
  exact hm2

theorem nat_div_lt (a b c : Nat) (hb : 0 < b) (hc : 0 < c) (h : a * c < b) :
    (a : Rat) / (b : Rat) < 1 / (c : Rat) := by
  rw [Rat.div_lt_iff (rat_nat_pos hb)]
  have hcpos : (0:Rat) < (c:Rat) := rat_nat_pos hc
  have hnat : (a : Rat) * (c : Rat) < (b : Rat) := by
    rw [← Rat.natCast_mul, Rat.natCast_lt_natCast]
    exact h
  have hcancel : ((a:Rat) * (c:Rat)) * (c:Rat)⁻¹ = (a:Rat) := by
    rw [Rat.mul_assoc, Rat.mul_inv_cancel (c:Rat) (rat_nat_ne_zero (by omega)), Rat.mul_one]
  have hmul := Rat.mul_lt_mul_of_pos_right hnat (Rat.inv_pos.mpr hcpos)
  rw [hcancel] at hmul
  rw [Rat.div_def]
  have hrhs : (1:Rat) * (c:Rat)⁻¹ * (b:Rat) = (b:Rat) * (c:Rat)⁻¹ := by
    rw [Rat.one_mul, Rat.mul_comm]
  rw [hrhs]
  exact hmul

/-- Finite partial sum `psum f N = f 0 + ... + f (N-1)`. -/
def psum (f : Nat → Rat) : Nat → Rat
  | 0 => 0
  | n + 1 => psum f n + f n

theorem psum_add (f g : Nat → Rat) : ∀ N, psum (fun k => f k + g k) N = psum f N + psum g N
  | 0 => by simp [psum]; grind
  | n + 1 => by simp only [psum, psum_add f g n]; grind

theorem psum_mono (f g : Nat → Rat) (h : ∀ k, f k ≤ g k) : ∀ N, psum f N ≤ psum g N
  | 0 => by simp [psum]
  | n + 1 => by
      simp only [psum]
      have ih := psum_mono f g h n
      have hn := h n
      grind

theorem psum_congr (f g : Nat → Rat) (h : ∀ k, f k = g k) : ∀ N, psum f N = psum g N
  | 0 => by simp [psum]
  | n + 1 => by simp only [psum, psum_congr f g h n, h n]

theorem psum_const (c : Rat) : ∀ N, psum (fun _ => c) N = (N : Rat) * c
  | 0 => by simp [psum]
  | n + 1 => by
      rw [psum, psum_const c n, Rat.natCast_add]
      grind

theorem psum_mul_left (c : Rat) (f : Nat → Rat) :
    ∀ N, psum (fun k => c * f k) N = c * psum f N
  | 0 => by simp [psum]
  | n + 1 => by
      rw [psum, psum_mul_left c f n, psum]
      grind

theorem psum_shift (f : Nat → Rat) :
    ∀ N, psum f (N+1) = f 0 + psum (fun r => f (r+1)) N
  | 0 => by simp [psum]; grind
  | n + 1 => by
      rw [psum, psum_shift f n, psum]
      grind

theorem psum_telescope (a : Nat → Rat) :
    ∀ N, psum (fun r => a r - a (r+1)) N = a 0 - a N
  | 0 => by simp [psum]; grind
  | n + 1 => by
      rw [psum, psum_telescope a n]
      grind

theorem bernoulli (t : Rat) (ht : 0 ≤ t) : ∀ n : Nat, 1 + (n : Rat) * t ≤ (1 + t)^n
  | 0 => by
      rw [Rat.pow_zero]
      change (1 : Rat) + ((0:Nat):Rat) * t ≤ 1
      rw [Rat.natCast_eq_zero_iff.mpr rfl, Rat.zero_mul, Rat.add_zero]
      exact Rat.le_refl
  | n+1 => by
      have ih := bernoulli t ht n
      rw [pow_succ']
      have h1tn : 0 ≤ (1 + t) := by grind
      have hmul : (1 + t) * (1 + (n:Rat)*t) ≤ (1 + t) * (1 + t)^n :=
        Rat.mul_le_mul_of_nonneg_left ih h1tn
      have hexp : (1 + t) * (1 + (n:Rat)*t) =
          1 + ((n+1 : Nat) : Rat) * t + (n:Rat) * (t * t) := by
        rw [Rat.natCast_add]
        change (1 + t) * (1 + (n:Rat)*t) = 1 + ((n:Rat) + 1) * t + (n:Rat) * (t*t)
        grind
      have hnt2 : 0 ≤ (n:Rat) * (t * t) :=
        Rat.mul_nonneg (Rat.natCast_nonneg (a:=n)) (Rat.mul_nonneg ht ht)
      have hle : 1 + ((n+1 : Nat) : Rat) * t ≤ (1 + t) * (1 + (n:Rat)*t) := by
        rw [hexp]; grind
      exact Rat.le_trans hle hmul

/-- Archimedean helper (as in report C12Core). -/
theorem exists_nat_gt_rat (q : Rat) : ∃ N : Nat, q < (N : Rat) := by
  by_cases hq : q < 0
  · exact ⟨1, by grind⟩
  · have hq0 : 0 ≤ q := by grind
    have hle : q ≤ (q.ceil : Rat) := Rat.le_ceil
    have hcrat : (0 : Rat) ≤ (q.ceil : Rat) := by grind
    have hc0 : 0 ≤ q.ceil := Rat.intCast_nonneg.mp hcrat
    refine ⟨q.ceil.toNat + 1, ?_⟩
    have hto : (q.ceil.toNat : Int) = q.ceil := Int.toNat_of_nonneg hc0
    have hcast : ((q.ceil.toNat + 1 : Nat) : Rat) = (q.ceil : Rat) + 1 := by
      rw [Rat.natCast_add]
      have h1 : ((q.ceil.toNat : Nat) : Rat) = (q.ceil : Rat) := by
        rw [← Rat.intCast_natCast, hto]
      rw [h1]
      change (q.ceil : Rat) + ((1:Nat):Rat) = (q.ceil : Rat) + 1
      rfl
    rw [hcast]
    grind

/-! ## 2. All-tori shell reduction and exact tail bounds -/

/-- Sum over radii `1..N` of `r^3 phi(r)`, indexed as `r = k+1`. -/
def tailP (phi : Nat → Rat) (N : Nat) : Rat :=
  psum (fun r => (((r+1 : Nat) : Rat)^3) * phi (r+1)) N

/-- Finite shell reduction (sequence form of H1_POSTERIOR Lemma 1.1):
if the shell-0 aggregate is at most `K^2 * 3 phi(0)` and shell `r>=1`
is at most `K^2 * 320 r^3 phi(r)`, then the total over radii `0..N`
is at most `K^2 * (3 phi(0) + 320 tailP phi N)`. -/
theorem shell_reduction (K : Rat) (phi C : Nat → Rat) (N : Nat)
    (h0 : C 0 ≤ K^2 * (3 * phi 0))
    (hr : ∀ r : Nat, C (r+1) ≤ K^2 * (320 * ((((r+1 : Nat) : Rat)^3) * phi (r+1)))) :
    psum C (N+1) ≤ K^2 * (3 * phi 0 + 320 * tailP phi N) := by
  rw [psum_shift]
  have h1 : psum (fun r => C (r+1)) N ≤
      psum (fun r => K^2 * (320 * ((((r+1 : Nat) : Rat)^3) * phi (r+1)))) N :=
    psum_mono _ _ hr N
  have h2 : psum (fun r => K^2 * (320 * ((((r+1 : Nat) : Rat)^3) * phi (r+1)))) N
      = K^2 * (320 * tailP phi N) := by
    have hA : psum (fun r => K^2 * (320 * ((((r+1 : Nat) : Rat)^3) * phi (r+1)))) N
        = K^2 * psum (fun r => 320 * ((((r+1 : Nat) : Rat)^3) * phi (r+1))) N :=
      psum_mul_left (K^2) (fun r => 320 * ((((r+1 : Nat) : Rat)^3) * phi (r+1))) N
    rw [hA]
    have hB : psum (fun r => 320 * ((((r+1 : Nat) : Rat)^3) * phi (r+1))) N
        = 320 * psum (fun r => (((r+1 : Nat) : Rat)^3) * phi (r+1)) N :=
      psum_mul_left 320 (fun r => (((r+1 : Nat) : Rat)^3) * phi (r+1)) N
    rw [hB]
    rfl
  rw [h2] at h1
  have hsum : K^2 * (3 * phi 0) + K^2 * (320 * tailP phi N)
      = K^2 * (3 * phi 0 + 320 * tailP phi N) := by grind
  grind

/-- Telescoping lemma: `k^3/(1+k)^5 <= 1/(k(k+1))`. -/
theorem poly5_aux (k : Rat) (hkpos : 0 < k) :
    k^3 * (1 / (1 + k)^5) ≤ 1 / k - 1 / (k + 1) := by
  have hk1pos : 0 < k + 1 := by grind
  have hden1 : (1 : Rat) + k = k + 1 := by grind
  rw [hden1]
  have hk1ne : k + 1 ≠ 0 := rat_pos_ne_zero hk1pos
  have hkne : k ≠ 0 := rat_pos_ne_zero hkpos
  -- Step A: k^3 / (k+1)^5 <= 1 / (k+1)^2
  have hA : k^3 / (k+1)^5 ≤ 1 / (k+1)^2 := by
    apply div_le_of_mul_le (b := (k+1)^5) (Rat.pow_pos (n:=5) hk1pos)
    have hmul : ((1:Rat)/(k+1)^2) * (k+1)^5 = (k+1)^3 := by
      rw [Rat.div_def]
      have hpow : ((k+1)^2)⁻¹ * (k+1)^5 = (k+1)^3 := by
        have h5 : (k+1)^5 = (k+1)^3 * (k+1)^2 := by
          rw [← pow_add']
        rw [h5]
        have hre : ((k+1)^2)⁻¹ * ((k+1)^3 * (k+1)^2)
            = (k+1)^3 * (((k+1)^2)⁻¹ * (k+1)^2) := by grind
        rw [hre, Rat.inv_mul_cancel _ (rat_pos_ne_zero (Rat.pow_pos (n:=2) hk1pos)), Rat.mul_one]
      rw [Rat.one_mul]
      exact hpow
    rw [hmul]
    have hk3 : k ≤ k + 1 := by grind
    have hp := pow_mono' k (k+1) hk3 (Rat.le_of_lt hkpos) 3
    exact hp
  have hB : 1 / (k+1)^2 ≤ 1 / (k * (k+1)) := by
    apply div_le_of_mul_le (b := (k+1)^2) (Rat.pow_pos (n:=2) hk1pos)
    have hprodpos : 0 < k * (k+1) := Rat.mul_pos hkpos hk1pos
    have hmul : ((1:Rat) / (k * (k+1))) * (k+1)^2 = (k+1) / k := by
      rw [Rat.div_def, Rat.div_def]; grind
    rw [hmul]
    have : (1:Rat) ≤ (k+1)/k := by
      rw [Rat.div_def]
      have hcancel : k * k⁻¹ = 1 := Rat.mul_inv_cancel k hkne
      have hdist : (k + 1) * k⁻¹ = k * k⁻¹ + 1 * k⁻¹ := by grind
      rw [hdist, hcancel, Rat.one_mul]
      have hkinv : (0:Rat) ≤ k⁻¹ := Rat.le_of_lt (Rat.inv_pos.mpr hkpos)
      grind
    exact this
  have hlhs : k^3 * (1 / (k+1)^5) = k^3 / (k+1)^5 := by rw [Rat.div_def]; grind
  have hrhs : 1 / k - 1 / (k+1) = 1 / (k * (k+1)) := by
    rw [Rat.div_def, Rat.div_def, Rat.div_def]; grind
  rw [hlhs, hrhs]
  exact Rat.le_trans hA hB

theorem poly5_term (r : Nat) :
    (((r+1 : Nat) : Rat)^3) * (1 / (1 + ((r+1 : Nat) : Rat))^5)
      ≤ 1 / ((r+1 : Nat) : Rat) - 1 / ((r+2 : Nat) : Rat) := by
  have hkpos : 0 < ((r+1 : Nat) : Rat) := rat_nat_pos (by omega)
  have h := poly5_aux ((r+1 : Nat) : Rat) hkpos
  have hcast : ((r+2 : Nat) : Rat) = ((r+1 : Nat) : Rat) + 1 := by
    have heq : r + 2 = (r+1) + 1 := by omega
    rw [heq, Rat.natCast_add]
    rfl
  rw [hcast]
  exact h

/-- Finite tail bound for `phi(r) = (1+r)^{-5}`: exact telescoped bound `<= 1`. -/
theorem tailP_poly5_le (N : Nat) :
    tailP (fun r => 1 / (1 + (r : Rat))^5) N ≤ 1 := by
  have hterm : ∀ r : Nat,
      (((r+1 : Nat) : Rat)^3) * (1 / (1 + ((r+1 : Nat) : Rat))^5)
        ≤ (fun k : Nat => 1 / ((k+1 : Nat) : Rat) - 1 / ((k+2 : Nat) : Rat)) r := by
    intro r
    have h := poly5_term r
    have hcast : (1 : Rat) + ((r+1 : Nat) : Rat) = (1 + ((r+1 : Nat) : Rat)) := rfl
    exact h
  have hmono := psum_mono _ _ hterm N
  have htel : psum (fun k : Nat => 1 / ((k+1 : Nat) : Rat) - 1 / ((k+2 : Nat) : Rat)) N
      = 1 / ((1 : Nat) : Rat) - 1 / ((N+1 : Nat) : Rat) := by
    have := psum_telescope (fun k : Nat => 1 / ((k+1 : Nat) : Rat)) N
    -- a k = 1/(k+1); a(k+1) = 1/((k+1)+1) = 1/(k+2)
    have ha : (fun k : Nat => (1 / ((k+1 : Nat) : Rat)) - 1 / (((k+1)+1 : Nat) : Rat))
        = (fun k : Nat => 1 / ((k+1 : Nat) : Rat) - 1 / ((k+2 : Nat) : Rat)) := rfl
    rw [ha] at this
    exact this
  unfold tailP
  change psum (fun r : Nat => (((r+1 : Nat) : Rat)^3) * (1 / (1 + ((r+1 : Nat) : Rat))^5)) N ≤ 1
  have hle1 : psum (fun r : Nat => (((r+1 : Nat) : Rat)^3) * (1 / (1 + ((r+1 : Nat) : Rat))^5)) N
      ≤ psum (fun k : Nat => 1 / ((k+1 : Nat) : Rat) - 1 / ((k+2 : Nat) : Rat)) N := hmono
  have hpos : (0:Rat) ≤ 1 / ((N+1 : Nat) : Rat) := by
    have hN : (0:Rat) < ((N+1 : Nat) : Rat) := rat_nat_pos (by omega)
    rw [Rat.div_def]
    exact Rat.mul_nonneg (by decide) (Rat.le_of_lt (Rat.inv_pos.mpr hN))
  have hone : (1:Rat) / ((1 : Nat) : Rat) = 1 := by
    change (1:Rat) / (1:Rat) = 1
    rw [Rat.div_def, Rat.mul_inv_cancel 1 (rat_pos_ne_zero (by decide : (0:Rat) < 1))]
  have hright : psum (fun k : Nat => 1 / ((k+1 : Nat) : Rat) - 1 / ((k+2 : Nat) : Rat)) N ≤ 1 := by
    rw [htel, hone]; grind
  exact Rat.le_trans hle1 hright

/-- Shell-reduction corollary for polynomial `p=5` decay:
`S_5 = 3 + 320 * 1 = 323` (sharper than the line-locked `3+320(1+1/(5-4))=643`). -/
theorem shell_poly5 (K : Rat) (C : Nat → Rat) (N : Nat) (hK : 0 ≤ K)
    (h0 : C 0 ≤ K^2 * (3 * (1 / (1 + (0:Rat))^5)))
    (hr : ∀ r : Nat, C (r+1) ≤ K^2 * (320 * ((((r+1 : Nat) : Rat)^3)
        * (1 / (1 + ((r+1 : Nat) : Rat))^5)))) :
    psum C (N+1) ≤ K^2 * 323 := by
  have h := shell_reduction K (fun r => 1 / (1 + (r:Rat))^5) C N h0 hr
  have ht := tailP_poly5_le N
  have h3 : (3:Rat) * (1 / (1 + (0:Rat))^5) = 3 := by grind
  have hK2 : 0 ≤ K^2 := Rat.pow_nonneg (n:=2) hK
  have ht320 : 320 * tailP (fun r => 1 / (1 + (r:Rat))^5) N ≤ 320 * 1 :=
    Rat.mul_le_mul_of_nonneg_left ht (by decide : (0:Rat) ≤ 320)
  have hsum : 3 * (1 / (1 + (0:Rat))^5) + 320 * tailP (fun r => 1 / (1 + (r:Rat))^5) N
      ≤ 323 := by grind
  have hm := Rat.mul_le_mul_of_nonneg_left hsum hK2
  have h323 : K^2 * (3 * (1 / (1 + (0:Rat))^5) + 320 * tailP (fun r => 1 / (1 + (r:Rat))^5) N)
      ≤ K^2 * 323 := hm
  exact Rat.le_trans h h323

/-- Cubic-exponential telescoper polynomial. -/
def Ppoly (x k : Rat) : Rat :=
  (1 - x)^3 * k^3 + 3 * (1 - x)^2 * x * k^2 + 3 * x * (1 - x) * (1 + x) * k
    + x * (1 + 4*x + x^2)

theorem Ppoly_rec (x k : Rat) :
    Ppoly x k - x * Ppoly x (k + 1) = k^3 * (1 - x)^4 := by
  unfold Ppoly; grind

theorem Ppoly_nonneg (x k : Rat) (hx0 : 0 ≤ x) (hx1 : x < 1) (hk : 0 ≤ k) :
    0 ≤ Ppoly x k := by
  unfold Ppoly
  have h1x : 0 ≤ 1 - x := by grind
  have h1xp : 0 ≤ 1 + x := by grind
  have h1 : 0 ≤ (1 - x)^3 := Rat.pow_nonneg (n:=3) h1x
  have h2 : 0 ≤ k^3 := Rat.pow_nonneg (n:=3) hk
  have h3 : 0 ≤ (1 - x)^2 := Rat.pow_nonneg (n:=2) h1x
  have h4 : 0 ≤ k^2 := Rat.pow_nonneg (n:=2) hk
  have ht1 : 0 ≤ (1 - x)^3 * k^3 := Rat.mul_nonneg h1 h2
  have ht2 : 0 ≤ 3 * (1 - x)^2 * x * k^2 :=
    Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg
      (by decide : (0:Rat) ≤ 3) h3) hx0) h4
  have ht3 : 0 ≤ 3 * x * (1 - x) * (1 + x) * k :=
    Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg
      (by decide : (0:Rat) ≤ 3) hx0) h1x) h1xp) hk
  have hinner : 0 ≤ 1 + 4*x + x^2 := by
    have hx2 : 0 ≤ x^2 := Rat.pow_nonneg (n:=2) hx0
    have h4x : 0 ≤ 4*x := Rat.mul_nonneg (by decide : (0:Rat) ≤ 4) hx0
    grind
  have ht4 : 0 ≤ x * (1 + 4*x + x^2) := Rat.mul_nonneg hx0 hinner
  grind

/-- Telescoper `G(x,k)` with `G(x,k) - G(x,k+1) = k^3 x^k`. -/
def G (x : Rat) (k : Nat) : Rat := x^k * Ppoly x (k : Rat) / (1 - x)^4

theorem G_step (x : Rat) (k : Nat) (hx0 : 0 ≤ x) (hx1 : x < 1) :
    G x k - G x (k + 1) = (k : Rat)^3 * x^k := by
  unfold G
  rw [pow_succ' x k]
  have hpos : 0 < 1 - x := by grind
  have hpos4 : 0 < (1 - x)^4 := Rat.pow_pos (n:=4) hpos
  have hne : (1 - x)^4 ≠ 0 := rat_pos_ne_zero hpos4
  have hrec : Ppoly x (k:Rat) - x * Ppoly x ((k:Rat) + 1) = (k:Rat)^3 * (1 - x)^4 :=
    Ppoly_rec x (k:Rat)
  -- cast (k+1) = (k:Rat)+1
  have hkcast : ((k+1 : Nat) : Rat) = (k:Rat) + 1 := by
    rw [Rat.natCast_add]; change (k:Rat) + ((1:Nat):Rat) = (k:Rat) + 1; rfl
  rw [hkcast]
  -- now field identity
  have hsplit : x^k * Ppoly x (k:Rat) / (1-x)^4
      - x * x^k * Ppoly x ((k:Rat)+1) / (1-x)^4
      = x^k * (Ppoly x (k:Rat) - x * Ppoly x ((k:Rat)+1)) / (1-x)^4 := by
    grind
  rw [hsplit, hrec]
  have hcancel : x^k * ((k:Rat)^3 * (1-x)^4) / (1-x)^4 = (k:Rat)^3 * x^k := by
    rw [Rat.div_def]
    have : (1-x)^4 * ((1-x)^4)⁻¹ = 1 := Rat.mul_inv_cancel _ hne
    grind
  exact hcancel

theorem G_nonneg (x : Rat) (k : Nat) (hx0 : 0 ≤ x) (hx1 : x < 1) : 0 ≤ G x k := by
  unfold G
  have h1x : 0 ≤ 1 - x := by grind
  have hden : 0 < (1 - x)^4 := Rat.pow_pos (n:=4) (by grind : 0 < 1 - x)
  have hnum : 0 ≤ x^k * Ppoly x (k:Rat) :=
    Rat.mul_nonneg (Rat.pow_nonneg (n:=k) hx0) (Ppoly_nonneg x (k:Rat) hx0 hx1 (Rat.natCast_nonneg (a:=k)))
  rw [Rat.div_def]
  exact Rat.mul_nonneg hnum (Rat.le_of_lt (Rat.inv_pos.mpr hden))

/-- Finite tail bound for exponential decay `phi(r) = x^r`, `0 <= x < 1`:
`tailP <= x(1+4x+x^2)/(1-x)^4`. -/
theorem tailP_exp_le (x : Rat) (N : Nat) (hx0 : 0 ≤ x) (hx1 : x < 1) :
    tailP (fun r => x^r) N ≤ x * (1 + 4*x + x^2) / (1 - x)^4 := by
  have hterm : ∀ r : Nat, (((r+1 : Nat) : Rat)^3) * x^(r+1)
      = (fun k : Nat => G x (k+1) - G x (k+2)) r := by
    intro r
    have hs := G_step x (r+1) hx0 hx1
    exact hs.symm
  have hcongr : tailP (fun r => x^r) N = psum (fun k : Nat => G x (k+1) - G x (k+2)) N := by
    unfold tailP
    apply psum_congr
    exact hterm
  rw [hcongr]
  have htel := psum_telescope (fun k : Nat => G x (k+1)) N
  -- a(k+1) = G x (k+2)
  rw [htel]
  have hnonneg : 0 ≤ G x (N+1) := G_nonneg x (N+1) hx0 hx1
  have hG1 : G x 1 = x * (1 + 4*x + x^2) / (1 - x)^4 := by
    unfold G
    have hp1 : Ppoly x ((1:Nat):Rat) = 1 + 4*x + x^2 := by
      unfold Ppoly; grind
    rw [hp1, pow_one']
  have ha0 : G x (0+1) = G x 1 := rfl
  rw [ha0, hG1]
  grind

/-- Exponential shell corollary: if `C 0 <= K^2 * 3` and
`C(r+1) <= K^2 * 320 (r+1)^3 x^{r+1}`, then
`sum C <= K^2 (3 + 320 x(1+4x+x^2)/(1-x)^4)`. -/
theorem shell_exp (K : Rat) (C : Nat → Rat) (x : Rat) (N : Nat)
    (hK : 0 ≤ K) (h0 : C 0 ≤ K^2 * 3)
    (hr : ∀ r : Nat, C (r+1) ≤ K^2 * (320 * ((((r+1 : Nat) : Rat)^3) * x^(r+1))))
    (hx0 : 0 ≤ x) (hx1 : x < 1) :
    psum C (N+1) ≤ K^2 * (3 + 320 * (x * (1 + 4*x + x^2) / (1 - x)^4)) := by
  have h0' : C 0 ≤ K^2 * (3 * x^0) := by rw [Rat.pow_zero, Rat.mul_one]; exact h0
  have h := shell_reduction K (fun r => x^r) C N h0' hr
  have ht := tailP_exp_le x N hx0 hx1
  have hmono : K^2 * (3 * x^0 + 320 * tailP (fun r => x^r) N)
      ≤ K^2 * (3 * x^0 + 320 * (x * (1 + 4*x + x^2) / (1 - x)^4)) := by
    have hden : 0 < (1 - x)^4 := Rat.pow_pos (n:=4) (by grind : 0 < 1 - x)
    have hinner : 0 ≤ 1 + 4*x + x^2 := by
      have hx2 : 0 ≤ x^2 := Rat.pow_nonneg (n:=2) hx0
      have h4x : 0 ≤ 4*x := Rat.mul_nonneg (by decide : (0:Rat) ≤ 4) hx0
      grind
    have hnum : 0 ≤ x * (1 + 4*x + x^2) := Rat.mul_nonneg hx0 hinner
    have ht3 : 320 * tailP (fun r => x^r) N ≤ 320 * (x * (1 + 4*x + x^2) / (1 - x)^4) :=
      Rat.mul_le_mul_of_nonneg_left ht (by decide : (0:Rat) ≤ 320)
    have hsum : 3 * x^0 + 320 * tailP (fun r => x^r) N ≤
        3 * x^0 + 320 * (x * (1 + 4*x + x^2) / (1 - x)^4) := by grind
    exact Rat.mul_le_mul_of_nonneg_left hsum (Rat.pow_nonneg (n:=2) hK)
  rw [Rat.pow_zero, Rat.mul_one] at hmono
  have h' : psum C (N+1) ≤ K^2 * (3 * x^0 + 320 * tailP (fun r => x^r) N) := h
  rw [Rat.pow_zero, Rat.mul_one] at h'
  exact Rat.le_trans h' hmono

/-- **Prop. 168 column-sum consequent from uniform exponential shell decay.**
Given shell aggregates `C r` (`r=0`: at most 3 links with the same base point;
`r>=1`: at most `320 r^3` links) with `C 0 <= K^2*3` and
`C(r+1) <= K^2 * 320 (r+1)^3 x^{r+1}`, the column sum satisfies
`sum C <= K^2 (3 + 320 x(1+4x+x^2)/(1-x)^4)`.  If this is at most
`(1-h)/3`, the hypothesis of Prop. 168 holds on that torus (any `L`, any `V`). -/
theorem cov_column_bound (K h x : Rat) (C : Nat → Rat) (N : Nat)
    (hK : 0 ≤ K) (h0 : C 0 ≤ K^2 * 3)
    (hr : ∀ r : Nat, C (r+1) ≤ K^2 * (320 * ((((r+1 : Nat) : Rat)^3) * x^(r+1))))
    (hx0 : 0 ≤ x) (hx1 : x < 1)
    (hmargin : K^2 * (3 + 320 * (x * (1 + 4*x + x^2) / (1 - x)^4)) ≤ (1 - h) / 3) :
    psum C (N+1) ≤ (1 - h) / 3 :=
  Rat.le_trans (shell_exp K C x N hK h0 hr hx0 hx1) hmargin

/-! ## 3. Prop. 168 rational constants -/

def BW (beta : Rat) : Rat := 6 * beta

def qW (beta : Rat) : Rat := 4 * beta / (4 * beta + 1)

def eta168 (beta : Rat) (b : Nat) : Rat :=
  48 * (1 + BW beta)^2 * (qW beta)^(b - 4)

def K168 (beta : Rat) (b : Nat) : Rat :=
  BW beta * eta168 beta b / (1 - eta168 beta b)

def h168 (beta : Rat) (b : Nat) : Rat :=
  ((BW beta)^2 + BW beta) * eta168 beta b / (1 - eta168 beta b)
    + (BW beta * eta168 beta b)^2 / (1 - eta168 beta b)^2

/-- Exact algebraic identity: `h = K^2 + (B+1)K` (when `eta != 1`). -/
theorem h168_decomp (beta : Rat) (b : Nat) (h : eta168 beta b ≠ 1) :
    h168 beta b = (K168 beta b)^2 + (BW beta + 1) * K168 beta b := by
  unfold h168 K168; grind

/-- `b = 4` is vacuous: `eta_{2} = 48 (1+6 beta)^2 >= 48 > 1` for `beta >= 0`. -/
theorem b4_vacuous (beta : Rat) (hbeta : 0 ≤ beta) :
    1 < eta168 beta 4 := by
  unfold eta168 qW BW
  have hsub : 4 - 4 = 0 := rfl
  rw [hsub, Rat.pow_zero]
  have hB : 0 ≤ 1 + 6 * beta := by
    have h6 : 0 ≤ 6 * beta := Rat.mul_nonneg (by decide : (0:Rat) ≤ 6) hbeta
    grind
  have h1 : (1:Rat) ≤ 1 + 6 * beta := by grind
  have hsq : (1:Rat)^2 ≤ (1 + 6*beta)^2 := pow_mono' 1 (1+6*beta) h1 (by decide) 2
  rw [one_pow' 2] at hsq
  have h48 : (48:Rat) ≤ 48 * (1 + 6*beta)^2 := by
    have := Rat.mul_le_mul_of_nonneg_left hsq (by decide : (0:Rat) ≤ 48)
    rw [Rat.mul_one] at this
    exact this
  have hfin : (48:Rat) * 1 = 48 := Rat.mul_one 48
  -- eta = 48*(1+6β)^2 *1
  have heta : 48 * (1 + 6 * beta)^2 * 1 = 48 * (1 + 6 * beta)^2 := Rat.mul_one _
  rw [heta]
  grind

/-- Exact rational bracket `43/500 < beta_h(8) < 87/1000`. -/
theorem beta_h_8_lo : h168 (43/500 : Rat) 8 < 1 := by
  unfold h168 eta168 qW BW; grind

theorem beta_h_8_hi : 1 < h168 (87/1000 : Rat) 8 := by
  unfold h168 eta168 qW BW; grind

/-! ### k = 12, beta = 14 tuning certificate -/

/-- `(1/2)^n * 2^n = 1`. -/
theorem half_two_pow (n : Nat) : ((1/2 : Rat)^n) * ((2:Rat)^n) = 1 := by
  rw [← pow_mul']
  have h : (1/2 : Rat) * 2 = 1 := by grind
  rw [h, one_pow']

/-- `(2^n : Nat)` cast equals `(2 : Rat)^n`. -/
theorem two_pow_cast (n : Nat) : ((2^n : Nat) : Rat) = (2 : Rat)^n := by
  rw [Rat.natCast_pow]; rfl

theorem half_pow_eq_inv (n : Nat) : (1/2 : Rat)^n = 1 / ((2^n : Nat) : Rat) := by
  rw [two_pow_cast]
  have hb : ((2:Rat)^n) ≠ 0 := rat_pos_ne_zero (Rat.pow_pos (n:=n) (by decide))
  have hm := half_two_pow n
  have hthis : ((1/2 : Rat)^n) = ((2:Rat)^n)⁻¹ := by
    have := congrArg (fun t => t * ((2:Rat)^n)⁻¹) hm
    rw [Rat.mul_assoc, Rat.mul_inv_cancel _ hb, Rat.mul_one] at this
    rw [Rat.one_mul] at this
    exact this
  rw [hthis, Rat.div_def, Rat.one_mul]

/-- Rational scaling lemma: if `a * c < 2^n` then `a * (1/2)^n < 1/c`. -/
theorem mul_half_pow_lt (a c n : Nat) (hc : 0 < c) (h : a * c < 2^n) :
    (a : Rat) * (1/2 : Rat)^n < 1 / (c : Rat) := by
  have hcpos : (0:Rat) < (c:Rat) := rat_nat_pos hc
  have hbpos : (0:Rat) < ((2^n : Nat) : Rat) := by
    rw [two_pow_cast]; exact Rat.pow_pos (n:=n) (by decide)
  have hdiv : (a : Rat) / ((2^n : Nat) : Rat) < 1 / (c : Rat) :=
    nat_div_lt a (2^n) c (by
      -- 2^n > 0 as Nat
      cases n with
      | zero => decide
      | succ m => have := Nat.pow_pos (a:=2) (n:=m+1) (by decide); exact this)
      hc h
  have heq : (a : Rat) * (1/2 : Rat)^n = (a : Rat) / ((2^n : Nat) : Rat) := by
    rw [half_pow_eq_inv, Rat.div_def, Rat.div_def, Rat.one_mul]
  rw [heq]
  exact hdiv

/-- `eta(14, 4096) <= 346800 * (1/2)^63`. -/
theorem eta_k12_upper : eta168 14 4096 ≤ 346800 * (1/2 : Rat)^63 := by
  unfold eta168 qW BW
  have hq : (4 * (14:Rat)) / (4 * (14:Rat) + 1) = 56/57 := by grind
  rw [hq]
  have hsub : 4096 - 4 = 4092 := by decide
  rw [hsub]
  have hB : (1 + 6 * (14:Rat)) = 85 := by grind
  rw [hB]
  -- 48 * 85^2 * (56/57)^4092 <= 346800 * (1/2)^63
  have hnum : (48:Rat) * 85^2 = 346800 := by
    change (48:Rat) * (85:Rat)^2 = 346800
    rw [pow_succ', pow_one']; grind
  rw [← hnum]
  have h56 : (0:Rat) ≤ 56/57 ∧ 56/57 ≤ 1 := by
    constructor
    · exact rat_nonneg_56_57
    · grind
  have h63 : (0:Rat) ≤ 63/64 ∧ 63/64 ≤ 1 := by
    constructor
    · exact rat_nonneg_63_64
    · grind
  have hqle : (56/57 : Rat) ≤ 63/64 := by grind
  have hmono := pow_mono' (56/57) (63/64) hqle rat_nonneg_56_57 4092
  -- (63/64)^64 <= 1/2 via Bernoulli
  have hbern := bernoulli (1/63 : Rat)
    (Rat.le_of_lt (rat_div_pos (by decide : (0:Rat) < 1) (by decide : (0:Rat) < 63))) 64
  have h64 : (1 + (1/63:Rat)) = 64/63 := rat_one_add_63
  rw [h64] at hbern
  have h2 : (2:Rat) ≤ ((64:Rat)/63)^64 := by
    have h127 := rat_127_63
    rw [h127] at hbern
    exact Rat.le_trans rat_two_le_127_63 hbern
  -- multiply by (63/64)^64: get (63/64)^64 <= 1/2
  have hprod : (2:Rat) * ((63:Rat)/64)^64 ≤ ((64:Rat)/63)^64 * ((63:Rat)/64)^64 :=
    Rat.mul_le_mul_of_nonneg_right h2 (Rat.pow_nonneg (n:=64) rat_nonneg_63_64)
  have hinv : ((64:Rat)/63)^64 * ((63:Rat)/64)^64 = 1 := by
    have hp := pow_mul' ((64:Rat)/63) ((63:Rat)/64) 64
    rw [rat_64_63_mul, one_pow'] at hp
    exact hp.symm
  rw [hinv] at hprod
  have hhalf64 : ((63:Rat)/64)^64 ≤ 1/2 := by
    have htmp : (2:Rat) * ((63:Rat)/64)^64 ≤ (2:Rat) * (1/2) := by
      rw [rat_two_mul_half]
      exact hprod
    exact Rat.le_of_mul_le_mul_left htmp (by decide : (0:Rat) < 2)
  -- (63/64)^4092 = ((63/64)^64)^63 * (63/64)^60 <= (1/2)^63 * 1
  have hdecomp : 4092 = 64*63 + 60 := by decide
  have hpow63 : (((63:Rat)/64)^64)^63 ≤ (1/2 : Rat)^63 := by
    exact pow_mono' _ _ hhalf64 (Rat.pow_nonneg (n:=64) rat_nonneg_63_64) 63
  have hpow60 : ((63:Rat)/64)^60 ≤ 1 := (pow_le_one' _ rat_nonneg_63_64 rat_63_64_le_one 60)
  have hfin : (((63:Rat)/64)^64)^63 * ((63:Rat)/64)^60 ≤ (1/2 : Rat)^63 := by
    have hA : (((63:Rat)/64)^64)^63 * ((63:Rat)/64)^60 ≤ (((63:Rat)/64)^64)^63 * 1 :=
      Rat.mul_le_mul_of_nonneg_left hpow60 (Rat.pow_nonneg (n:=63)
        (Rat.pow_nonneg (n:=64) rat_nonneg_63_64))
    rw [Rat.mul_one] at hA
    have hC : (((63:Rat)/64)^64)^63 * 1 ≤ (1/2 : Rat)^63 * 1 :=
      Rat.mul_le_mul_of_nonneg_right hpow63 (by decide : (0:Rat) ≤ 1)
    rw [Rat.mul_one, Rat.mul_one] at hC
    exact Rat.le_trans hA hC
  have hfin' : ((63:Rat)/64)^4092 ≤ (1/2 : Rat)^63 := by
    rw [hdecomp, pow_add', (pow_pow' ((63:Rat)/64) 64 63).symm]
    exact hfin
  have hcoef : (0:Rat) ≤ 48 * 85^2 := by
    have h85 : (0:Rat) ≤ 85 := by decide
    exact Rat.mul_nonneg (by decide) (Rat.pow_nonneg (n:=2) h85)
  have h1 := Rat.mul_le_mul_of_nonneg_left hmono hcoef
  have h2 := Rat.mul_le_mul_of_nonneg_left hfin' hcoef
  exact Rat.le_trans h1 h2

theorem eta168_nonneg (beta : Rat) (b : Nat) (hbeta : 0 ≤ beta) :
    0 ≤ eta168 beta b := by
  unfold eta168 qW BW
  have hqden : 0 < 4 * beta + 1 := by grind
  have hqnum : 0 ≤ 4 * beta := Rat.mul_nonneg (by decide : (0:Rat) ≤ 4) hbeta
  have hq : 0 ≤ (4 * beta) / (4 * beta + 1) := by
    rw [Rat.div_def]
    exact Rat.mul_nonneg hqnum (Rat.le_of_lt (Rat.inv_pos.mpr hqden))
  have hB : 0 ≤ 1 + 6 * beta := by
    have h6 : 0 ≤ 6 * beta := Rat.mul_nonneg (by decide : (0:Rat) ≤ 6) hbeta
    grind
  have hB2 : 0 ≤ (1 + 6 * beta)^2 := Rat.pow_nonneg (n:=2) hB
  exact Rat.mul_nonneg (Rat.mul_nonneg (by decide : (0:Rat) ≤ 48) hB2)
    (Rat.pow_nonneg (n:=b-4) hq)

theorem E_k12_lt_half : (346800 : Rat) * (1/2)^63 < 1/2 := by
  have h := mul_half_pow_lt 346800 2 63 (by decide) (by decide)
  exact h

theorem eta_k12_lt_half : eta168 14 4096 < 1/2 := by
  have hraw : eta168 14 4096 ≤ 1/2 :=
    Rat.le_trans eta_k12_upper (Rat.le_of_lt E_k12_lt_half)
  apply Rat.lt_of_le_of_ne hraw
  intro heq
  have h := eta_k12_upper
  rw [heq] at h
  exact (Rat.not_le.mpr E_k12_lt_half) h

theorem K168_k12_upper : K168 14 4096 ≤ 58262400 * (1/2 : Rat)^63 := by
  unfold K168 BW
  have heta_le := eta_k12_upper
  have heta_nonneg := eta168_nonneg 14 4096 (by decide)
  have heta_half : eta168 14 4096 < 1/2 := eta_k12_lt_half
  have hb : 0 < 1 - eta168 14 4096 := by grind
  have hhalf : (1/2 : Rat) ≤ 1 - eta168 14 4096 := by grind
  have hm := Rat.mul_le_mul_of_nonneg_right hhalf (Rat.le_of_lt (Rat.inv_pos.mpr hb))
  have hcancel : (1 - eta168 14 4096) * (1 - eta168 14 4096)⁻¹ = 1 :=
    Rat.mul_inv_cancel _ (rat_pos_ne_zero hb)
  rw [hcancel] at hm
  have hm2 := Rat.mul_le_mul_of_nonneg_left hm (by decide : (0:Rat) ≤ 2)
  rw [Rat.mul_one] at hm2
  have hinv : (1 - eta168 14 4096)⁻¹ ≤ 2 := by grind
  have h1 : 84 * eta168 14 4096 / (1 - eta168 14 4096) ≤ 84 * eta168 14 4096 * 2 := by
    rw [Rat.div_def]
    exact Rat.mul_le_mul_of_nonneg_left hinv
      (Rat.mul_nonneg (by decide : (0:Rat) ≤ 84) heta_nonneg)
  have h2 : 84 * eta168 14 4096 * 2 ≤ 58262400 * (1/2 : Rat)^63 := by
    have h168 := Rat.mul_le_mul_of_nonneg_left heta_le (by decide : (0:Rat) ≤ 168)
    grind
  rw [rat_six_times_14]
  exact Rat.le_trans h1 h2

theorem K168_k12_le_million : K168 14 4096 ≤ 1 / 1000000 := by
  have h := mul_half_pow_lt 58262400 1000000 63 (by decide) (by decide)
  exact Rat.le_trans K168_k12_upper (Rat.le_of_lt h)

/-- Pure rational arithmetic certificate used for the tuning point:
if `0 ≤ B ≤ 100`, `0 ≤ K ≤ 1/10^6`, `h = K^2 + (B+1)K` and
`0 ≤ x ≤ 1/1000`, then `h < 1` and the exponential shell bound is
at most `(1-h)/3` (Prop. 168 margin). -/
theorem arith_certificate (B K x h : Rat)
    (hB0 : 0 ≤ B) (hB : B ≤ 100) (hK0 : 0 ≤ K) (hK : K ≤ 1/1000000)
    (hx0 : 0 ≤ x) (hx1 : x ≤ 1/1000) (hh : h = K^2 + (B + 1) * K) :
    h < 1 ∧ K^2 * (3 + 320 * (x * (1 + 4*x + x^2) / (1 - x)^4)) ≤ (1 - h) / 3 := by
  -- K^2 <= 10^-12
  have hK2a : K^2 ≤ (1/1000000 : Rat)^2 := pow_mono' K (1/1000000) hK hK0 2
  have hK2num : (1/1000000 : Rat)^2 = 1/1000000000000 := by
    rw [pow_succ', pow_one']; grind
  have hK2 : K^2 ≤ 1/1000000000000 := by rwa [hK2num] at hK2a
  -- (B+1)K <= 101 * 10^-6
  have hB1 : B + 1 ≤ 101 := by grind
  have hBK1 : (B + 1) * K ≤ 101 * K := Rat.mul_le_mul_of_nonneg_right hB1 hK0
  have hBK2 : 101 * K ≤ 101 * (1/1000000) :=
    Rat.mul_le_mul_of_nonneg_left hK (by decide : (0:Rat) ≤ 101)
  have hBK : (B + 1) * K ≤ 101/1000000 := by
    have := Rat.le_trans hBK1 hBK2
    grind
  have hhle : h ≤ 1/1000 := by rw [hh]; grind
  have hh_lt1 : h < 1 := by grind
  refine ⟨hh_lt1, ?_⟩
  -- inner bound 1 + 4x + x^2 <= 2
  have hxle1 : x ≤ 1 := by grind
  have hx2le : x^2 ≤ x := by
    rw [pow_succ', pow_one']
    have := Rat.mul_le_mul_of_nonneg_right hxle1 hx0
    rw [Rat.one_mul] at this
    exact this
  have h4x : 4 * x ≤ 4 * (1/1000) :=
    Rat.mul_le_mul_of_nonneg_left hx1 (by decide : (0:Rat) ≤ 4)
  have hinner_le : 1 + 4*x + x^2 ≤ 2 := by grind
  have hinner_pos : 0 ≤ 1 + 4*x + x^2 := by
    have hx2p : 0 ≤ x^2 := Rat.pow_nonneg (n:=2) hx0
    have h4xp : 0 ≤ 4*x := Rat.mul_nonneg (by decide : (0:Rat) ≤ 4) hx0
    grind
  have hinner_nn : 0 ≤ 1 + 4*x + x^2 := hinner_pos
  -- numerator x*(...) <= 1/500
  have hn1 : x * (1 + 4*x + x^2) ≤ (1/1000) * (1 + 4*x + x^2) :=
    Rat.mul_le_mul_of_nonneg_right hx1 hinner_nn
  have hn2 : (1/1000) * (1 + 4*x + x^2) ≤ (1/1000) * 2 :=
    Rat.mul_le_mul_of_nonneg_left hinner_le rat_nonneg_thousandth
  have hnum_le : x * (1 + 4*x + x^2) ≤ 1/500 := by
    have := Rat.le_trans hn1 hn2; grind
  have hnum_nn : 0 ≤ x * (1 + 4*x + x^2) := Rat.mul_nonneg hx0 hinner_nn
  -- denominator (1-x)^4 >= 1/16
  have hden_ge : (1/2 : Rat) ≤ 1 - x := by grind
  have hden_pos : 0 < 1 - x := by grind
  have hDge : (1/2 : Rat)^4 ≤ (1 - x)^4 := pow_mono' (1/2) (1 - x) hden_ge rat_nonneg_half 4
  have hDge16 : (1/16 : Rat) ≤ (1 - x)^4 := by rw [← rat_half_pow4]; exact hDge
  have hDpos : 0 < (1 - x)^4 := Rat.pow_pos (n:=4) hden_pos
  have hinv_le : ((1 - x)^4)⁻¹ ≤ 16 := by
    have h16pos : (0:Rat) < 1/16 :=
      rat_div_pos (by decide : (0:Rat) < 1) (by decide : (0:Rat) < 16)
    have := inv_le_inv_of_le h16pos hDge16
    have hinv16 : ((1/16 : Rat))⁻¹ = 16 := by grind
    rwa [hinv16] at this
  have hinv_nn : (0:Rat) ≤ ((1 - x)^4)⁻¹ := Rat.le_of_lt (Rat.inv_pos.mpr hDpos)
  have hratio : x * (1 + 4*x + x^2) / (1 - x)^4 ≤ 1 := by
    rw [Rat.div_def]
    have ha : x * (1 + 4*x + x^2) * ((1 - x)^4)⁻¹ ≤ (1/500) * ((1 - x)^4)⁻¹ :=
      Rat.mul_le_mul_of_nonneg_right hnum_le hinv_nn
    have hb : (1/500 : Rat) * ((1 - x)^4)⁻¹ ≤ (1/500) * 16 :=
      Rat.mul_le_mul_of_nonneg_left hinv_le rat_nonneg_500th
    have := Rat.le_trans ha hb
    grind
  have hPhi : 3 + 320 * (x * (1 + 4*x + x^2) / (1 - x)^4) ≤ 323 := by
    have hmul : 320 * (x * (1 + 4*x + x^2) / (1 - x)^4) ≤ 320 * 1 :=
      Rat.mul_le_mul_of_nonneg_left hratio (by decide : (0:Rat) ≤ 320)
    grind
  have hKPhi_le : K^2 * (3 + 320 * (x * (1 + 4*x + x^2) / (1 - x)^4)) ≤ 1/1000 := by
    have hb := Rat.mul_le_mul_of_nonneg_left hPhi (Rat.pow_nonneg (n:=2) hK0)
    have hc := Rat.mul_le_mul_of_nonneg_right hK2 (by decide : (0:Rat) ≤ 323)
    have hboth := Rat.le_trans hb hc
    have hnumbound : (1/1000000000000 : Rat) * 323 ≤ 1/1000 := by grind
    exact Rat.le_trans hboth hnumbound
  have hrhs : (1/1000 : Rat) ≤ (1 - h) / 3 := by grind
  exact Rat.le_trans hKPhi_le hrhs

/-- **Tuning certificate at `k = 12, b = 4096, beta_W = 14`**: the
Prop. 168 admissibility and shell-margin inequalities hold with explicit
rational constants (conditional on exponential shell decay with `x = 1/1000`). -/
theorem tuning_k12_certificate :
    eta168 14 4096 < 1 ∧ h168 14 4096 < 1 ∧
    K168 14 4096^2 *
      (3 + 320 * ((1/1000) * (1 + 4*(1/1000) + (1/1000)^2) / (1 - (1/1000))^4))
        ≤ (1 - h168 14 4096) / 3 := by
  have heta_half := eta_k12_lt_half
  have heta1 : eta168 14 4096 ≠ 1 := by grind
  have heta_nonneg := eta168_nonneg 14 4096 (by decide)
  have hdecomp := h168_decomp 14 4096 heta1
  have hBle : BW 14 ≤ 100 := by unfold BW; grind
  have hBnonneg : 0 ≤ BW 14 := by unfold BW; grind
  have hK := K168_k12_le_million
  have hKnonneg : 0 ≤ K168 14 4096 := by
    unfold K168
    have hden : 0 < 1 - eta168 14 4096 := by grind
    rw [Rat.div_def]
    exact Rat.mul_nonneg (Rat.mul_nonneg hBnonneg heta_nonneg)
      (Rat.le_of_lt (Rat.inv_pos.mpr hden))
  have hcert := arith_certificate (BW 14) (K168 14 4096) (1/1000) (h168 14 4096)
    hBnonneg hBle hKnonneg hK rat_nonneg_thousandth Rat.le_refl hdecomp
  refine ⟨by grind, hcert.1, ?_⟩
  exact hcert.2

/-! ## 4. Exact discrete posterior-form counterexample
(H1_POSTERIOR Proposition 4.1, rational core) -/

/-- Conditional mean score given the hidden sign `s`. -/
def scoreMean (eta mu v s : Rat) : Rat := eta * s * mu / (1 + eta * v * s * mu)

/-- Score `a_e = eta x / (1 + eta v x)`. -/
def score (eta v x : Rat) : Rat := eta * x / (1 + eta * v * x)

/-- Conditional weight of `X = x` given `S = s` under `pi_V`. -/
def condW (eta mu v s x : Rat) : Rat :=
  (1 + s * mu * x) * (1 + eta * v * x) / (2 * (1 + eta * v * s * mu))

theorem condW_sum (eta mu v s : Rat) (h : 1 + eta*v*s*mu ≠ 0) :
    condW eta mu v s 1 + condW eta mu v s (-1) = 1 := by
  unfold condW; grind

theorem condW_mean (eta mu v s : Rat) (hs : s*s = 1) (hv : v*v = 1)
    (h1 : 1 + eta*v*1 ≠ 0) (h2 : 1 + eta*v*(-1) ≠ 0) (h0 : 1 + eta*v*s*mu ≠ 0) :
    condW eta mu v s 1 * score eta v 1 + condW eta mu v s (-1) * score eta v (-1)
      = scoreMean eta mu v s := by
  unfold condW score scoreMean; grind

/-- Exact pair covariance of the discrete posterior-form model (`v,w ∈ {±1}`):
`Cov(a_e,a_j) = eta^2 mu^2 / (1 - eta^2 mu^2)^2`, independent of `v,w`. -/
theorem cov_pair_formula (eta mu v w : Rat)
    (hv : v = 1 ∨ v = -1) (hw : w = 1 ∨ w = -1)
    (h1v : 1 + eta*v*1 ≠ 0) (h2v : 1 + eta*v*(-1) ≠ 0)
    (h1w : 1 + eta*w*1 ≠ 0) (h2w : 1 + eta*w*(-1) ≠ 0)
    (h1s : 1 + eta*v*1*mu ≠ 0) (h2s : 1 + eta*v*(-1)*mu ≠ 0)
    (h1t : 1 + eta*w*1*mu ≠ 0) (h2t : 1 + eta*w*(-1)*mu ≠ 0)
    (hden : 1 - eta^2 * mu^2 ≠ 0) :
    (1/4) * ((scoreMean eta mu v 1 - scoreMean eta mu v (-1))
             * (scoreMean eta mu w 1 - scoreMean eta mu w (-1)))
      = eta^2 * mu^2 / (1 - eta^2 * mu^2)^2 := by
  rcases hv with rfl | rfl <;> rcases hw with rfl | rfl <;>
  unfold scoreMean <;> grind

/-- Rational divergence family: `M_k = 2^{5k}`, `eta_k = mu_k = 2^{-k}`. -/
def Mk (k : Nat) : Rat := (2 : Rat)^(5*k)

def etak (k : Nat) : Rat := (1/2 : Rat)^k

def colSum (k : Nat) : Rat :=
  (Mk k - 1) * (etak k^2 * etak k^2 / (1 - etak k^2 * etak k^2)^2)

theorem colSum_ge (k : Nat) (hk : 1 ≤ k) : (2 : Rat)^k / 2 ≤ colSum k := by
  have hη2 : etak k ^ 2 = (1/2 : Rat)^(2*k) := by
    unfold etak
    rw [pow_pow']
    congr 1
    omega
  have hε : etak k^2 * etak k^2 = (1/2 : Rat)^(4*k) := by
    rw [hη2, ← pow_add']
    congr 1
    omega
  have hε0 : (0:Rat) ≤ (1/2 : Rat)^(4*k) := Rat.pow_nonneg (n:=4*k) rat_nonneg_half
  have hεle : (1/2 : Rat)^(4*k) ≤ 1/16 := by
    have h := pow_le_of_le_one' (1/2 : Rat) rat_nonneg_half rat_half_le_one (m:=4) (n:=4*k) (by omega)
    rw [rat_half_pow4] at h
    exact h
  have hεpos : 0 < (1/2 : Rat)^(4*k) := Rat.pow_pos (n:=4*k) rat_pos_half
  have hDpos : 0 < (1 - (1/2 : Rat)^(4*k))^2 :=
    Rat.pow_pos (n:=2) (by grind)
  have hDle : (1 - (1/2 : Rat)^(4*k))^2 ≤ 1 := by
    have h0 : 0 ≤ 1 - (1/2 : Rat)^(4*k) := by grind
    have h1 : 1 - (1/2 : Rat)^(4*k) ≤ 1 := by grind
    exact pow_le_one' (1 - (1/2 : Rat)^(4*k)) h0 h1 2
  have hcov_ge : (1/2 : Rat)^(4*k) ≤
      (1/2 : Rat)^(4*k) / (1 - (1/2 : Rat)^(4*k))^2 := by
    apply le_div_of_mul_le hDpos
    have h := Rat.mul_le_mul_of_nonneg_left hDle hε0
    grind
  have hcov_eq : etak k^2 * etak k^2 / (1 - etak k^2 * etak k^2)^2
      = (1/2 : Rat)^(4*k) / (1 - (1/2 : Rat)^(4*k))^2 := by rw [hε]
  -- Mk >= 2
  have hM_ge2 : (2:Rat) ≤ Mk k := by
    unfold Mk
    have hd : 5*k = 1 + (5*k - 1) := by omega
    rw [hd, pow_add', pow_one']
    have h1 : (1:Rat) ≤ (2:Rat)^(5*k - 1) := one_le_pow' 2 (by decide) (5*k - 1)
    have := Rat.mul_le_mul_of_nonneg_left h1 (by decide : (0:Rat) ≤ 2)
    rw [Rat.mul_one] at this
    exact this
  have hM_half : Mk k / 2 ≤ Mk k - 1 := by
    have h := Rat.mul_le_mul_of_nonneg_right hM_ge2 rat_nonneg_half
    have hhalf : Mk k / 2 = Mk k * (1/2) := by rw [Rat.div_def]; grind
    rw [hhalf]
    grind
  have hMpos : (0:Rat) ≤ Mk k / 2 := by
    unfold Mk
    have hp : (0:Rat) ≤ (2:Rat)^(5*k) := Rat.pow_nonneg (n:=5*k) (by decide)
    rw [Rat.div_def]
    exact Rat.mul_nonneg hp (Rat.le_of_lt (Rat.inv_pos.mpr (by decide : (0:Rat) < 2)))
  have hcov_nn : 0 ≤ etak k^2 * etak k^2 / (1 - etak k^2 * etak k^2)^2 := by
    rw [hcov_eq]
    rw [Rat.div_def]
    exact Rat.mul_nonneg hε0 (Rat.le_of_lt (Rat.inv_pos.mpr hDpos))
  have hstep1 : (Mk k / 2) * ((1/2 : Rat)^(4*k) / (1 - (1/2 : Rat)^(4*k))^2)
      ≤ colSum k := by
    have h1 := Rat.mul_le_mul_of_nonneg_right hM_half hcov_nn
    -- h1 : (Mk/2)*cov ≤ (Mk-1)*cov
    rw [hcov_eq] at h1
    unfold colSum
    rw [hcov_eq]
    exact h1
  have hstep2 : (Mk k / 2) * (1/2 : Rat)^(4*k)
      ≤ (Mk k / 2) * ((1/2 : Rat)^(4*k) / (1 - (1/2 : Rat)^(4*k))^2) :=
    Rat.mul_le_mul_of_nonneg_left hcov_ge hMpos
  have hMe : Mk k * (1/2 : Rat)^(4*k) = (2:Rat)^k := by
    unfold Mk
    have hp : (2:Rat)^(5*k) = (2:Rat)^k * (2:Rat)^(4*k) := by
      rw [← pow_add']; congr 1; omega
    rw [hp, Rat.mul_assoc]
    have hh : (2:Rat)^(4*k) * (1/2:Rat)^(4*k) = 1 := by
      rw [← pow_mul']
      have : (2:Rat)*(1/2 : Rat) = 1 := by grind
      rw [this, one_pow']
    rw [hh, Rat.mul_one]
  have hfinal : (Mk k / 2) * (1/2 : Rat)^(4*k) = (2:Rat)^k / 2 := by
    have hmul : (Mk k / 2) * (1/2:Rat)^(4*k) = (Mk k * (1/2:Rat)^(4*k))/2 := by
      rw [Rat.div_def]; grind
    rw [hmul, hMe]
  rw [← hfinal]
  exact Rat.le_trans hstep2 hstep1

/-- `n <= 2^n` in `Rat`. -/
theorem nat_le_pow2 : ∀ n : Nat, (n : Rat) ≤ (2 : Rat)^n
  | 0 => by rw [Rat.pow_zero]; decide
  | n+1 => by
      rw [pow_succ', Rat.natCast_add]
      have ih := nat_le_pow2 n
      have h1 : (1:Rat) ≤ (2:Rat)^n := one_le_pow' 2 (by decide) n
      change (n:Rat) + 1 ≤ 2 * (2:Rat)^n
      -- n <= 2^n and 1 <= 2^n
      have hm := Rat.mul_le_mul_of_nonneg_left h1 (by decide : (0:Rat) ≤ 1)
      rw [Rat.one_mul, Rat.one_mul] at hm
      -- hm : 1 ≤ 2^n ; ih : n ≤ 2^n
      have hsum : (n:Rat) + 1 ≤ (2:Rat)^n + (2:Rat)^n := by grind
      have h2 : (2:Rat)^n + (2:Rat)^n = 2 * (2:Rat)^n := by grind
      rw [← h2]
      exact hsum

/-- Unbounded column sums: for every rational `B`, some `k >= 1` has
`colSum k >= B`, while `eta_k = mu_k = 2^{-k} -> 0`. -/
theorem colSum_unbounded : ∀ B : Rat, ∃ k : Nat, 1 ≤ k ∧ B ≤ colSum k := by
  intro B
  rcases exists_nat_gt_rat B with ⟨N, hN⟩
  refine ⟨N+1, by omega, ?_⟩
  have h1 : (2:Rat)^(N+1) / 2 ≤ colSum (N+1) := colSum_ge (N+1) (by omega)
  have hNle : (N:Rat) ≤ (2:Rat)^N := nat_le_pow2 N
  have h3 : (2:Rat)^(N+1) / 2 = (2:Rat)^N := by
    rw [pow_succ']
    rw [Rat.div_def]
    grind
  have h4 : B ≤ (2:Rat)^N := Rat.le_trans (Rat.le_of_lt hN) hNle
  rw [h3] at h1
  exact Rat.le_trans h4 h1

/-- `k + 1 <= 2^k` in `Nat`. -/
theorem nat_succ_le_pow2 : ∀ k : Nat, k + 1 ≤ 2^k
  | 0 => by decide
  | k+1 => by
      have ih := nat_succ_le_pow2 k
      have hp : 1 ≤ 2^k := Nat.pow_pos (a:=2) (n:=k) (by decide)
      -- k+2 = (k+1)+1 ≤ 2^k + 1 ≤ 2^k + 2^k = 2^{k+1}
      have h2 : 1 ≤ 2^k := hp
      have hstep : 2^k + 1 ≤ 2^k + 2^k := by omega
      have hpow : 2^(k+1) = 2^k + 2^k := by
        rw [Nat.pow_succ]; omega
      omega

/-- `(1/2)^k <= 1/(k+1)`. -/
theorem half_pow_le_inv (k : Nat) : (1/2 : Rat)^k ≤ 1 / ((k+1 : Nat) : Rat) := by
  rw [half_pow_eq_inv, two_pow_cast]
  have hB : (0:Rat) < ((k+1 : Nat) : Rat) := rat_nat_pos (by omega)
  have hA : (0:Rat) < (2:Rat)^k := Rat.pow_pos (n:=k) (by decide)
  have hBA : ((k+1 : Nat) : Rat) ≤ (2:Rat)^k := by
    rw [← two_pow_cast k, Rat.natCast_le_natCast]
    exact nat_succ_le_pow2 k
  have hinv := inv_le_inv_of_le hB hBA
  -- hinv : ((2:Rat)^k)⁻¹ ≤ ((k+1:Nat):Rat)⁻¹
  rw [Rat.div_def, Rat.div_def]
  rw [Rat.one_mul, Rat.one_mul]
  exact hinv

/-- **Counterexample divergence with vanishing local parameters**:
for every rational `B` there is `k >= 1` with `colSum k >= B` while
`eta_k = mu_k = 2^{-k} <= 1/(k+1)`,
`K_k = eta_k/(1-eta_k) <= 2/(k+1)`, and `h_k = K_k^2 <= 4/(k+1)^2`. -/
theorem counterexample_squeeze (B : Rat) :
    ∃ k : Nat, 1 ≤ k ∧ B ≤ colSum k ∧
      etak k ≤ 1 / ((k+1 : Nat) : Rat) ∧
      etak k / (1 - etak k) ≤ 2 / ((k+1 : Nat) : Rat) ∧
      (etak k / (1 - etak k))^2 ≤ 4 / ((k+1 : Nat) : Rat)^2 := by
  rcases colSum_unbounded B with ⟨k, hk, hcol⟩
  refine ⟨k, hk, hcol, ?_, ?_, ?_⟩
  · unfold etak; exact half_pow_le_inv k
  · -- eta <= 1/(k+1) <= 1/2, so 1-eta >= 1/2 and eta/(1-eta) <= 2 eta <= 2/(k+1)
    have he := half_pow_le_inv k
    have he_half : etak k ≤ 1/2 := by
      have h := pow_le_of_le_one' (1/2 : Rat) rat_nonneg_half rat_half_le_one (m:=1) (n:=k) hk
      have h1 : (1/2 : Rat)^1 = 1/2 := pow_one' (1/2)
      unfold etak; rwa [h1] at h
    have he_nonneg : 0 ≤ etak k := Rat.pow_nonneg (n:=k) rat_nonneg_half
    have hden : (1/2 : Rat) ≤ 1 - etak k := by grind
    have hdenpos : 0 < 1 - etak k := by grind
    have hinv_le : (1 - etak k)⁻¹ ≤ 2 := by
      have hm := Rat.mul_le_mul_of_nonneg_right hden (Rat.le_of_lt (Rat.inv_pos.mpr hdenpos))
      have hcan : (1 - etak k) * (1 - etak k)⁻¹ = 1 :=
        Rat.mul_inv_cancel _ (rat_pos_ne_zero hdenpos)
      rw [hcan] at hm
      have hm2 := Rat.mul_le_mul_of_nonneg_left hm (by decide : (0:Rat) ≤ 2)
      rw [Rat.mul_one] at hm2
      grind
    have hKbound : etak k / (1 - etak k) ≤ 2 * etak k := by
      rw [Rat.div_def]
      have := Rat.mul_le_mul_of_nonneg_left hinv_le he_nonneg
      grind
    have h2e : 2 * etak k ≤ 2 / ((k+1 : Nat) : Rat) := by
      have h := Rat.mul_le_mul_of_nonneg_left he (by decide : (0:Rat) ≤ 2)
      rw [← two_mul_one_div]
      exact h
    exact Rat.le_trans hKbound h2e
  · -- square the previous bound
    have he := half_pow_le_inv k
    have he_half : etak k ≤ 1/2 := by
      have h := pow_le_of_le_one' (1/2 : Rat) rat_nonneg_half rat_half_le_one (m:=1) (n:=k) hk
      have h1 : (1/2 : Rat)^1 = 1/2 := pow_one' (1/2)
      unfold etak; rwa [h1] at h
    have he_nonneg : 0 ≤ etak k := Rat.pow_nonneg (n:=k) rat_nonneg_half
    have hden : (1/2 : Rat) ≤ 1 - etak k := by grind
    have hdenpos : 0 < 1 - etak k := by grind
    have hinv_le : (1 - etak k)⁻¹ ≤ 2 := by
      have hm := Rat.mul_le_mul_of_nonneg_right hden (Rat.le_of_lt (Rat.inv_pos.mpr hdenpos))
      have hcan : (1 - etak k) * (1 - etak k)⁻¹ = 1 :=
        Rat.mul_inv_cancel _ (rat_pos_ne_zero hdenpos)
      rw [hcan] at hm
      have hm2 := Rat.mul_le_mul_of_nonneg_left hm (by decide : (0:Rat) ≤ 2)
      rw [Rat.mul_one] at hm2
      grind
    have hKbound : etak k / (1 - etak k) ≤ 2 * etak k := by
      rw [Rat.div_def]
      have := Rat.mul_le_mul_of_nonneg_left hinv_le he_nonneg
      grind
    have h2e : 2 * etak k ≤ 2 / ((k+1 : Nat) : Rat) := by
      have h := Rat.mul_le_mul_of_nonneg_left he (by decide : (0:Rat) ≤ 2)
      rw [← two_mul_one_div]
      exact h
    have hKle : etak k / (1 - etak k) ≤ 2 / ((k+1 : Nat) : Rat) :=
      Rat.le_trans hKbound h2e
    have hKnonneg : 0 ≤ etak k / (1 - etak k) := by
      rw [Rat.div_def]; exact Rat.mul_nonneg he_nonneg (Rat.le_of_lt (Rat.inv_pos.mpr hdenpos))
    have hsq := pow_mono' (etak k / (1 - etak k)) (2 / ((k+1 : Nat) : Rat)) hKle hKnonneg 2
    have hrhs : (2 / ((k+1 : Nat) : Rat))^2 = 4 / ((k+1 : Nat) : Rat)^2 :=
      rat_two_div_sq ((k+1 : Nat) : Rat) (rat_pos_ne_zero (rat_nat_pos (by omega)))
    rwa [hrhs] at hsq

end YM.H1AllTori.Core

#check @YM.H1AllTori.Core.shell_reduction
#check @YM.H1AllTori.Core.tailP_poly5_le
#check @YM.H1AllTori.Core.shell_poly5
#check @YM.H1AllTori.Core.tailP_exp_le
#check @YM.H1AllTori.Core.shell_exp
#check @YM.H1AllTori.Core.cov_column_bound
#check @YM.H1AllTori.Core.h168_decomp
#check @YM.H1AllTori.Core.b4_vacuous
#check @YM.H1AllTori.Core.beta_h_8_lo
#check @YM.H1AllTori.Core.beta_h_8_hi
#check @YM.H1AllTori.Core.tuning_k12_certificate
#check @YM.H1AllTori.Core.cov_pair_formula
#check @YM.H1AllTori.Core.colSum_ge
#check @YM.H1AllTori.Core.colSum_unbounded
#check @YM.H1AllTori.Core.counterexample_squeeze

#print axioms YM.H1AllTori.Core.shell_reduction
#print axioms YM.H1AllTori.Core.tailP_poly5_le
#print axioms YM.H1AllTori.Core.shell_poly5
#print axioms YM.H1AllTori.Core.tailP_exp_le
#print axioms YM.H1AllTori.Core.shell_exp
#print axioms YM.H1AllTori.Core.cov_column_bound
#print axioms YM.H1AllTori.Core.h168_decomp
#print axioms YM.H1AllTori.Core.b4_vacuous
#print axioms YM.H1AllTori.Core.beta_h_8_lo
#print axioms YM.H1AllTori.Core.beta_h_8_hi
#print axioms YM.H1AllTori.Core.tuning_k12_certificate
#print axioms YM.H1AllTori.Core.cov_pair_formula
#print axioms YM.H1AllTori.Core.colSum_ge
#print axioms YM.H1AllTori.Core.colSum_unbounded
#print axioms YM.H1AllTori.Core.counterexample_squeeze
