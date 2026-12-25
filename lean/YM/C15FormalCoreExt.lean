/-!
# YM.C15FormalExt

Machine-checked rational and finite-horizon core for the dilation-defect,
positive-tower, CB1 margin-allocation, log-defect-to-E cutoff, and direct-E
finite-size coefficient results.

Imports only `Init`; no Mathlib, no `sorry`, no custom `axiom`, no `native_decide`.
Scope: exact rational identities/inequalities only. Nothing here is an actual
4D SU(2) Wilson theorem; all actual-Wilson inputs remain open.
-/
namespace YM.C15FormalExt

/-! ## A. Finite-horizon extremal core (corrected finite-horizon witness) -/

/-- Dyadic side sequence `S_j = 2^j S_0`. -/
def S2 (S0 : Rat) : Nat → Rat
  | 0 => S0
  | j + 1 => 2 * S2 S0 j

/-- Explicit finite-horizon extremal residual:
`rho_j = (J-j+1) eps S_j^4 / 16` for `j <= J`, and `0` after. -/
def rho2 (S0 eps : Rat) (J : Nat) : Nat → Rat
  | j => if j ≤ J then (((J - j + 1 : Nat) : Rat) * eps * (S2 S0 j) ^ 4) / 16 else 0

theorem pow4_two (x : Rat) : (2 * x) ^ 4 = 16 * x ^ 4 := by grind

/-- Exact finite-horizon extremal solves `16 rho_j - rho_{j+1} = eps S_j^4`
for every `j <= J`. -/
theorem horizon_step (S0 eps : Rat) (J j : Nat) (hj : j ≤ J) :
    16 * rho2 S0 eps J j - rho2 S0 eps J (j + 1) = eps * (S2 S0 j) ^ 4 := by
  unfold rho2
  by_cases h : j + 1 ≤ J
  · have h1 : j ≤ J := by omega
    have hk : J - (j + 1) + 1 = J - j := by omega
    simp [h1, h, hk, S2]
    have hp : (2 * S2 S0 j) ^ 4 = 16 * (S2 S0 j) ^ 4 := pow4_two (S2 S0 j)
    rw [hp]
    grind
  · have hjJ : j = J := by omega
    simp [hjJ, S2]
    grind

/-- Exact extremal normalized residual at the origin:
`rho_0 = (J+1) eps S_0^4 / 16`.  For `eps = 1/(J+1)` this is `S_0^4/16`
and for constant `eps` grows as `(J+1) eps / 16`; this is the finite-horizon
witness that `H(eps)=inf` gives uniform unboundedness (F1-E1). -/
theorem horizon_ratio_zero (S0 eps : Rat) (J : Nat) :
    rho2 S0 eps J 0 = ((J + 1 : Nat) : Rat) * eps * S0 ^ 4 / 16 := by
  unfold rho2 S2
  simp

/-- The corrected F1-E1 dichotomy witness: a family of finite-horizon
canonical residuals whose normalized value at `S_0` equals `(J+1) eps/16`. -/
theorem f1e1_witness (S0 eps : Rat) (J : Nat) (hS0 : S0 ≠ 0) :
    rho2 S0 eps J 0 / S0 ^ 4 = ((J + 1 : Nat) : Rat) * eps / 16 := by
  rw [horizon_ratio_zero]
  have h4 : S0 ^ 4 ≠ 0 := by
    intro h; apply hS0; grind
  simp only [Rat.div_def]; grind

/-! ## B. Positive non-uniformity tower -/

/-- Every `K`-th positive non-uniformity tower (`S_K=3^K`, `J=K+1`,
`eps=1/(K+2)`) has extremal value `rho_0 = (3^K)^4 / 16`. -/
theorem tower_residual (K : Nat) :
    rho2 ((3 : Rat) ^ K) (1 / ((K + 2 : Nat) : Rat)) (K + 1) 0 =
      ((3 : Rat) ^ K) ^ 4 / 16 := by
  rw [horizon_ratio_zero]
  have hK : ((K + 2 : Nat) : Rat) ≠ 0 := by exact_mod_cast (by omega : K + 2 ≠ 0)
  have hnat : K + 1 + 1 = K + 2 := by omega
  rw [hnat]
  have hinv : ((K + 2 : Nat) : Rat) * (1 / ((K + 2 : Nat) : Rat)) = 1 := by
    simp only [Rat.div_def]; grind
  rw [hinv]
  simp

/-- Cleared form: `16 rho_0 = (3^K)^4`, equivalently the normalized tower
ratio `rho_0 / S_K^4 = 1/16` for every `K`. -/
theorem tower_ratio_sixteenth (K : Nat) :
    16 * rho2 ((3 : Rat) ^ K) (1 / ((K + 2 : Nat) : Rat)) (K + 1) 0 =
      ((3 : Rat) ^ K) ^ 4 := by
  rw [tower_residual]
  grind

/-! ## C. Sharp CB1 margin allocation and stale-budget core -/

/-- `2(delta+C) = (2 delta - C) + 3 C`. -/
theorem cb1_margin_identity (delta C : Rat) :
    2 * (delta + C) = (2 * delta - C) + 3 * C := by grind

/-- Minimum total reserve theorem: every feasible `(delta,C)` with `C >= 0`
and sharp X-form margin `2 delta - C >= eps` has `delta + C >= eps/2`. -/
theorem cb1_margin_lower (eps delta C : Rat) (hC : 0 ≤ C)
    (h : 2 * delta - C ≥ eps) : delta + C ≥ eps / 2 := by grind

/-- The minimum `eps/2` is attained at `(delta,C)=(eps/2,0)` and is unique. -/
theorem cb1_margin_attained (eps : Rat) :
    2 * (eps / 2) - 0 = eps ∧ eps / 2 + 0 = eps / 2 := by grind

theorem cb1_margin_unique (eps delta C : Rat) (hC : 0 ≤ C)
    (hfeas : 2 * delta - C ≥ eps) (htot : delta + C = eps / 2) :
    C = 0 ∧ delta = eps / 2 := by grind

/-- Symmetric reserve `delta=C=eps` costs `2 eps = 4*(eps/2)`: the sharp
allocation saves exactly a factor 4. -/
theorem cb1_margin_symmetric_factor (eps : Rat) :
    2 * eps = 4 * (eps / 2) := by grind

/-- Budget ceiling at `delta`: `2 delta - C >= eps` iff `C <= 2 delta - eps`. -/
theorem cb1_budget_ceiling (eps delta C : Rat) :
    (2 * delta - C ≥ eps ↔ C ≤ 2 * delta - eps) := by grind

/-- Exact slack identity behind the old bare-budget edge: `2*(1/8192)-1/4097
= 1/16781312 > 0`; with `eps_c = g` the sharp X-form at `delta=x=1/8192`
allows budget `C_max = 1/4096 - eps_c`, whereas the old bare budget only
requires `C < 1/4097`. -/
theorem cb1_slack_identity :
    (2 : Rat) * (1 / 8192) - 1 / 4097 = 1 / 16781312 := by
  simp only [Rat.div_def]; grind

/-- Rational core of the certified stale-edge witness
`eps_* = C = 1/10^9 < 1/67108865 < eps_c`: the old budget `C<1/4097` holds
and yet `2x - 1/10^9 > 2x - eps_c = g(x)` whenever `eps_c > 1/67108865`. -/
theorem stale_budget_witness (eps_c : Rat) (he : (1 : Rat) / 67108865 < eps_c) :
    (1 : Rat) / 10 ^ 9 < eps_c ∧
      (1 : Rat) / 10 ^ 9 < 1 / 4097 ∧
      2 * ((1 : Rat) / 8192) - eps_c < 2 * ((1 : Rat) / 8192) - (1 : Rat) / 10 ^ 9 := by
  have h1 : (1 : Rat) / 10 ^ 9 < 1 / 67108865 := by
    simp only [Rat.div_def]; grind
  constructor
  · grind
  constructor
  · simp only [Rat.div_def]; grind
  · grind

/-- Rational bracket used in the CB1 critical value:
`1/67108865 < ((1/8192) + (2/3)(1/8192)^2)^2`. -/
theorem eps_c_rational_lower :
    (1 : Rat) / 67108865 <
      ((1 : Rat) / 8192 + (2 / 3) * ((1 : Rat) / 8192) ^ 2) ^ 2 := by
  simp only [Rat.div_def]; grind

/-! ## D. Log-defect-to-E cutoff core -/

/-- Two-sided cutoff: if `|D_inf| <= 2/137 - eps`, `|D_N - D_inf| <= A`,
`0 <= A <= eps`, then `|D_N| <= 2/137`. -/
theorem le_cutoff_two_sided (Dinf DN eps A : Rat) (_hA0 : 0 ≤ A) (hAeps : A ≤ eps)
    (hinf_hi : Dinf ≤ 2 / 137 - eps) (hinf_lo : -Dinf ≤ 2 / 137 - eps)
    (hN_hi : DN - Dinf ≤ A) (hN_lo : Dinf - DN ≤ A) :
    DN ≤ 2 / 137 ∧ -DN ≤ 2 / 137 := by grind

/-- Fixed-reference form: `|D_K| <= B` and `|D_N - D_K| <= A` with
`B + A <= 2/137` imply `|D_N| <= 2/137`. -/
theorem le_fixed_reference (DN DK A B : Rat)
    (hDK_hi : DK ≤ B) (hDK_lo : -DK ≤ B)
    (hN_hi : DN - DK ≤ A) (hN_lo : DK - DN ≤ A)
    (hsum : B + A ≤ 2 / 137) :
    DN ≤ 2 / 137 ∧ -DN ≤ 2 / 137 := by grind

/-- Monotone rate `0 <= x_N <= x_K <= x_K` controls both difference signs
by `C x_K`; this is the exact algebra of the sharp `(L_b^D)` construction. -/
theorem rate_difference_bound (xN xK : Rat) (h0 : 0 ≤ xN) (hNK : xN ≤ xK) :
    xK - xN ≤ xK ∧ xN - xK ≤ xK := by grind

/-- Cutoff integer certificate `K0=4` for `l0=1, b=2, C_D=1, L=2,
gamma=19/10, |D_inf(1)|<=1/137`: `2^57 < 137^10 <= 2^76`. -/
theorem le_cutoff_instance :
    2 ^ 57 < 137 ^ 10 ∧ 137 ^ 10 ≤ 2 ^ 76 := by decide

/-- Constant-family boundary `15*(2/2055)=2/137` and failure witness
`15*(1/15)=1 > 2/137`. -/
theorem constant_family_boundary :
    (15 : Rat) * (2 / 2055) = 2 / 137 := by
  simp only [Rat.div_def]; grind

theorem constant_family_failure :
    (2 : Rat) / 137 < 15 * (1 / 15) := by grind

/-! ## E. Direct-E finite-size coefficient and psi envelope -/

/-- Exact finite-size coefficient boundary:
`16(1+r) <= 17 iff r <= 1/16` for `r >= 0`. -/
theorem finite_size_coeff_iff (r : Rat) (_hr : 0 ≤ r) :
    16 * (1 + r) ≤ 17 ↔ r ≤ 1 / 16 := by grind

theorem finite_size_boundary_eq : (16 : Rat) * (1 + 1 / 16) = 17 := by grind

/-- Witness refuting a uniform `17` coefficient: at `r=1/8` (e.g. `x=ln8`)
`16(1+r)=18>17`. -/
theorem finite_size_17_refuted : (17 : Rat) < 16 * (1 + 1 / 8) := by grind

/-- Uniform `32` bound: for `0 <= r <= 1`, `16(1+r) <= 32`. -/
theorem finite_size_32_bound (r : Rat) (_h0 : 0 ≤ r) (h1 : r ≤ 1) :
    16 * (1 + r) ≤ 32 := by grind

/-- Exact scaling constants of `4096 lambda psi(x)`:
`16*4^4 = 4096` and `137*2048 = 280576`. -/
theorem psi_scale_constants :
    (16 : Rat) * 4 ^ 4 = 4096 ∧ (137 : Rat) * 2048 = 280576 := by
  constructor <;> grind

/-- Stationary equation for the response function `f_a(M)=M^4 e^{-aM/4}`:
the derivative factor vanishes iff `M = 16/a`. -/
theorem response_stationary (a M : Rat) (ha : a ≠ 0) :
    (4 - a * M / 4 = 0 ↔ M = 16 / a) := by grind

/-! ## F. Endpoint/coexistence rational identities -/

/-- Coexistence weight `w(2^j 3^k)=3^{4k} 8^j` has inverse-weight norm
step ratio `w(2 S)/w(S) = 8/16 = 1/2` along the dyadic direction and
`3^4=81` along the base direction. -/
theorem coexistence_weight_steps :
    (8 : Rat) / 16 = 1 / 2 ∧ (3 : Rat) ^ 4 = 81 := by
  constructor
  · simp only [Rat.div_def]; grind
  · grind

end YM.C15FormalExt
