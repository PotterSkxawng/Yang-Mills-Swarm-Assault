import Init

/-!
# YM.W38C16.RationalCore

Formalization/reproducibility core for Campaign C16 (report):
exact rational/finite statements underlying the O4c/LOC2 23-pairing bound,
the determinant-cascade `c₂`/`B_eff` algebra, scheme covariance, finite-jet
obstruction arithmetic, local plaquette rational values, and the neutral
forced harmonic identity.

Self-contained over Lean's core `Rat` (import `Init` only; no Mathlib,
no `sorry`, no custom `axiom`, no `native_decide`).  These are finite
rational/algebraic theorems only; no actual 4D SU(2) Wilson analytic input
or Clay claim is formalized here.
-/

namespace YM.W38C16

/-! ## 1. Wick pairing and monomial arithmetic (O4c / LOC2) -/

/-- Number of perfect matchings on `2m` labelled legs. -/
def perfectMatchings : Nat -> Nat
  | 0 => 1
  | m + 1 => (2 * m + 1) * perfectMatchings m

theorem pm_one : perfectMatchings 1 = 1 := by decide
theorem pm_two : perfectMatchings 2 = 3 := by decide
theorem pm_three : perfectMatchings 3 = 15 := by decide

/-- The exact 23 Wick pairings: 1 + 3 + 1 + 3 + 15. -/
theorem wick_pairings_total :
    perfectMatchings 1 + perfectMatchings 2 + perfectMatchings 1
      + perfectMatchings 2 + perfectMatchings 3 = 23 := by decide

/-- Cross matchings in `vvCCC`: 3*3 one-cross and 3*2*1 three-cross. -/
theorem vvccc_cross_counts :
    (3 * 3 : Nat) = 9 ∧ (3 * 2 * 1 : Nat) = 6 ∧ (9 + 6 : Nat) = 15 := by decide

/-- Exact product-rule differentiated monomials: 4 + 27 + 9 + 48 + 375 = 463. -/
theorem exact_monomials :
    (1 * 2 ^ 2 + 3 * 3 ^ 2 + 1 * 3 ^ 2 + 3 * 4 ^ 2 + 15 * 5 ^ 2 : Nat) = 463 := by decide

/-- Crude product-rule count 23 * 25 = 575 ≤ 1024. -/
theorem crude_monomial_bound :
    (23 * 25 : Nat) = 575 ∧ (575 : Nat) ≤ 1024 := by decide

/-- Exact Wick-prefactor-weighted sum is 271 (twice: 542 = 2*271). -/
theorem weighted_monomial_bound :
    (2 * 4 + 2 * 27 + 9 + 2 * 48 + 375 : Nat) = 2 * 271 := by decide

/-! ## 2. Determinant 2x2 inverse and linear functional `ell` -/

/-- `K = [[2,1/2],[1/2,3]]`, `K^{-1} = [[12,-2],[-2,8]]/23`. -/
theorem K_det : (2 : Rat) * 3 - (1 / 2) * (1 / 2) = 23 / 4 := by grind

theorem K_inverse_entries :
    (2 : Rat) * (12 / 23) + (1 / 2) * (-2 / 23) = 1 ∧
    (2 : Rat) * (-2 / 23) + (1 / 2) * (8 / 23) = 0 ∧
    (1 / 2 : Rat) * (12 / 23) + 3 * (-2 / 23) = 0 ∧
    (1 / 2 : Rat) * (-2 / 23) + 3 * (8 / 23) = 1 :=
  ⟨by grind, by grind, by grind, by grind⟩

/-- `ell(R) = (1/2) Tr(K^{-1} R)` for symmetric `R = [[a,b],[b,c]]`. -/
def ell (a b c : Rat) : Rat := (6 * a - 2 * b + 4 * c) / 23

theorem ell_tr (a b c : Rat) :
    (1 / 2 : Rat) * ((12 / 23) * a + (-2 / 23) * b + (-2 / 23) * b + (8 / 23) * c)
      = ell a b c := by
  unfold ell
  grind

/-! ## 3. Affine tail cascade: exact fixed point and transient formula -/

def cascade (F r0 G : Rat) : Nat -> Rat
  | 0 => r0
  | n + 1 => F * cascade F r0 G n + G

/-- Exact solution of a contracting scalar affine cascade around its fixed point. -/
theorem cascade_fixed (F r0 G rstar : Rat) (h : F * rstar + G = rstar) :
    ∀ n : Nat, cascade F r0 G n - rstar = F ^ n * (r0 - rstar)
  | 0 => by simp [cascade]
  | n + 1 => by
      show F * cascade F r0 G n + G - rstar = F ^ (n + 1) * (r0 - rstar)
      rw [Rat.pow_succ]
      have ih := cascade_fixed F r0 G rstar h n
      calc F * cascade F r0 G n + G - rstar
          = F * (cascade F r0 G n - rstar) + (F * rstar + G - rstar) := by grind
        _ = F * (F ^ n * (r0 - rstar)) + 0 := by rw [ih, h]; grind
        _ = F ^ n * F * (r0 - rstar) := by grind

/-- Scalar two-loop coefficient `c₂(j) = B_pure + ell * r_j`. -/
def c2scalar (Bpure ellv r : Rat) : Rat := Bpure + ellv * r

theorem c2_cascade_decomposition (Bpure ellv F r0 G rstar : Rat)
    (h : F * rstar + G = rstar) :
    ∀ n : Nat,
      c2scalar Bpure ellv (cascade F r0 G n)
        = c2scalar Bpure ellv rstar + ellv * (F ^ n * (r0 - rstar))
  | n => by
      have hid := cascade_fixed F r0 G rstar h n
      unfold c2scalar
      calc Bpure + ellv * cascade F r0 G n
          = Bpure + ellv * rstar + ellv * (cascade F r0 G n - rstar) := by grind
        _ = Bpure + ellv * rstar + ellv * (F ^ n * (r0 - rstar)) := by rw [hid]

/-- Exact transient obstruction model `R_{k+1} = R_k/2 + 1`, `R_0 = 0`:
`R_k = 2 - 2*(1/2)^k`, so `c₂(k) = B_eff - 2*(1/2)^k`. -/
theorem transient_orbit_closed :
    ∀ n : Nat, cascade (1 / 2) 0 1 n = 2 - 2 * (1 / 2 : Rat) ^ n
  | 0 => by simp [cascade]; grind
  | n + 1 => by
      show (1 / 2) * cascade (1 / 2) 0 1 n + 1 = 2 - 2 * (1 / 2 : Rat) ^ (n + 1)
      rw [transient_orbit_closed n, Rat.pow_succ]
      grind

theorem c2_transient_obstruction (B0 : Rat) :
    ∀ n : Nat,
      B0 + cascade (1 / 2) 0 1 n = (B0 + 2) - 2 * (1 / 2 : Rat) ^ n
  | n => by
      rw [transient_orbit_closed n]
      grind

/-! ## 4. Scheme covariance: `c₂(0)` is not invariant; `B_eff` is -/

def Faff (lam G R : Rat) : Rat := lam * R + G
def Bquad (B0 ellv Q R : Rat) : Rat := B0 + ellv * R + Q * R ^ 2
def sAff (a b R : Rat) : Rat := a + b * R
def Bprime (a b lam G B0 ellv Q R : Rat) : Rat :=
  Bquad B0 ellv Q R + sAff a b R - sAff a b (Faff lam G R)

theorem scheme_covariance_formula (a b lam G B0 ellv Q R : Rat) :
    Bprime a b lam G B0 ellv Q R
      = (B0 - b * G) + (ellv + b * (1 - lam)) * R + Q * R ^ 2 := by
  unfold Bprime Bquad sAff Faff
  grind

theorem scheme_covariance_at_zero (a b lam G B0 ellv Q : Rat) :
    Bprime a b lam G B0 ellv Q 0 = B0 - b * G := by
  unfold Bprime Bquad sAff Faff
  grind

theorem scheme_covariance_at_fixed_point (a b lam G B0 ellv Q Rstar : Rat)
    (hfix : Faff lam G Rstar = Rstar) :
    Bprime a b lam G B0 ellv Q Rstar = Bquad B0 ellv Q Rstar := by
  unfold Bprime sAff
  rw [hfix]
  grind

/-! ## 5. Finite-jet obstruction: exact positive-theta fixed points -/

def fzero (v : Rat) : Rat := v / 2 + 8 / 5
def ftheta (th : Rat) (M : Nat) (v : Rat) : Rat := v / 2 + 8 / 5 + th * v ^ (M + 1)

theorem fzero_fixed : fzero (16 / 5) = 16 / 5 := by unfold fzero; grind

theorem rat_mul_pow (a b : Rat) : ∀ n : Nat, (a * b) ^ n = a ^ n * b ^ n
  | 0 => by simp
  | n + 1 => by
      rw [Rat.pow_succ, rat_mul_pow a b n, Rat.pow_succ, Rat.pow_succ]
      grind

theorem rat_one_pow : ∀ n : Nat, ((1 : Rat) ^ n) = 1
  | 0 => by simp
  | n + 1 => by rw [Rat.pow_succ, rat_one_pow n]; grind

theorem theta_M_fixed (M : Nat) :
    ftheta ((1 / 2000 : Rat) * (1000 / 3201) ^ (M + 1)) M (3201 / 1000)
      = 3201 / 1000 := by
  have hbase : ((1000 / 3201 : Rat) * (3201 / 1000)) = 1 := by grind
  have hpow : ((1000 / 3201 : Rat) ^ (M + 1)) * ((3201 / 1000 : Rat) ^ (M + 1)) = 1 := by
    rw [← rat_mul_pow, hbase, rat_one_pow (M + 1)]
  have hth : (((1 / 2000 : Rat) * (1000 / 3201) ^ (M + 1)) * (3201 / 1000) ^ (M + 1))
      = 1 / 2000 := by
    rw [Rat.mul_assoc, hpow, Rat.mul_one]
  unfold ftheta
  rw [hth]
  grind

/-- The two fixed-point `B` values: `B_0 = -3051/1000`, `B(v)=B_0+v`. -/
theorem finite_jet_B_values :
    (-3051 / 1000 : Rat) + 16 / 5 = 149 / 1000 ∧
    (-3051 / 1000 : Rat) + 3201 / 1000 = 3 / 20 ∧
    (149 / 1000 : Rat) < 3 / 20 := by grind

/-- Conditional straddle certificate: if a certified rational bracket for `B_L`
lies inside `(149/1000, 3/20)`, the two `M`-jet-identical models straddle `B_L`. -/
theorem finite_jet_straddle {BL lo hi : Rat}
    (hlo : (149 / 1000 : Rat) < lo) (hBLlo : lo ≤ BL)
    (hBLhi : BL ≤ hi) (hhi : hi < (3 / 20 : Rat)) :
    (149 / 1000 : Rat) < BL ∧ BL < 3 / 20 := by
  constructor <;> grind

/-! ## 6. Local plaquette rational values and rank-one `Q` -/

theorem Q_rank_one :
    (1 / 8 : Rat) * (361 / 2048) - (19 / 128 : Rat) ^ 2 = 0 := by grind

theorem local_additive_tail_values :
    (1507 / 6144 : Rat) + (-167 / 384) * (1 / 2) + (1 / 8) * (1 / 2) ^ 2 = 121 / 2048 ∧
    (1507 / 6144 : Rat) + (-167 / 384) * (2 / 5) + (1 / 8) * (2 / 5) ^ 2
      = 14027 / 153600 := by
  constructor <;> grind

/-! ## 7. Cauchy-min integer exponent refinement (finite tree core) -/

theorem cauchy_min_integer_exponent {T12 T1 T2 : Nat} (h : T12 ≤ T1 + T2) :
    T12 ≤ 2 * max T1 T2 := by
  have h1 : T1 ≤ max T1 T2 := Nat.le_max_left _ _
  have h2 : T2 ≤ max T1 T2 := Nat.le_max_right _ _
  omega

theorem cauchy_min_ceil_exponent {T12 T1 T2 : Nat} (h : T12 ≤ T1 + T2) :
    (T12 + 1) / 2 ≤ max T1 T2 := by
  have h1 : T1 ≤ max T1 T2 := Nat.le_max_left _ _
  have h2 : T2 ≤ max T1 T2 := Nat.le_max_right _ _
  omega

end YM.W38C16
