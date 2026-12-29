import Init

/-!
# YM.C15PostW39Core.C15Core

Second-generation Formalization/Reproducibility 1 (F1) core for Campaign C15
("Dilation defect, (UPT), (CB0)/(CB1), and positive towers"), Wave report.

Extends the earlier report rational/finite core to the post-report corpus:
* universal finite-horizon normalized envelope inversion (corrected C15-L3 core);
* exact positive non-uniformity tower residual ratio `1/16` for every `K`;
* q=3 power constants (C15-L1);
* earlier report quotient-inverse constants and strict example (C15-L3);
* earlier report orbit-constant weight `w0` / `w_{p,q}` constants (C15-L4);
* earlier report coefficient-erratum algebra (C15-L2);
* earlier report / earlier report rational root-bracket consistency (C15-L2/L4);
* earlier report exact rational enclosures for the sharp `(CB1)` threshold `eps_c`,
  the exact slack `1/(4096*4097) - eps_c`, boundary witnesses and `(UCA)`
  counterexample arithmetic (C15-L5).

Imports only `Init`; no Mathlib; no `sorry`; no custom `axiom`; no
`native_decide`.  Every declaration below is checked by the Lean kernel.

Scope: exact rational identities, rational inequalities and finite algebraic
statements only.  Analytic definitions (`log`, `exp`, infinite series, limits)
are NOT formalized here; their certified rational enclosures are checked
independently in `cert.py`.  Nothing here is an actual 4D SU(2) Wilson theorem.
-/

namespace YM.C15PostW39Core

/-! ## A. Universal finite-horizon normalized envelope inversion (C15-L3) -/

/-- Generic order helpers (kept symbolic so kernel reduction stays shallow). -/
theorem rat_lt_trans (a b c : Rat) (h1 : a < b) (h2 : b < c) : a < c := by grind
theorem rat_lt_sub_of_lt (a b c : Rat) (h : b < c) : a - c < a - b := by grind
theorem rat_neg_of_pos (a : Rat) (h : 0 < a) : -a < 0 := by grind

/-- Partial sum of a rational sequence: `psum f n = sum_{k<n} f k`. -/
def psum (f : Nat → Rat) : Nat → Rat
  | 0 => 0
  | n + 1 => psum f n + f n

@[simp] theorem psum_zero (f : Nat → Rat) : psum f 0 = 0 := rfl

theorem psum_shift (f : Nat → Rat) (j n : Nat) :
    psum (fun m => f (j + m)) (n + 1) = f j + psum (fun m => f (j + 1 + m)) n := by
  induction n with
  | zero =>
      simp only [psum]
      grind
  | succ n ih =>
      rw [psum, ih, psum]
      have h : j + (n + 1) = j + 1 + n := by omega
      rw [h]
      grind

theorem psum_split (f : Nat → Rat) (j n : Nat) :
    psum f (j + n) = psum f j + psum (fun m => f (j + m)) n := by
  induction n with
  | zero =>
      simp only [psum]
      grind
  | succ n ih =>
      have hj : j + (n + 1) = (j + n) + 1 := by omega
      rw [hj, psum, ih, psum]
      grind

theorem psum_nonneg (f : Nat → Rat) (n : Nat) (h : ∀ k, k < n → 0 ≤ f k) :
    0 ≤ psum f n := by
  induction n with
  | zero => simp [psum]
  | succ n ih =>
      rw [psum]
      have h1 := ih (fun k hk => h k (by omega))
      have h2 := h n (by omega)
      grind

/-- Finite-horizon normalized envelope solution:
`x_j = c * sum_{m=0}^{J-j} eps_{j+m}` for `j ≤ J`, and `0` for `j > J`. -/
def envSol (c : Rat) (eps : Nat → Rat) (J j : Nat) : Rat :=
  if j ≤ J then c * psum (fun m => eps (j + m)) (J - j + 1) else 0

theorem envSol_at_zero (c : Rat) (eps : Nat → Rat) (J : Nat) :
    envSol c eps J 0 = c * psum eps (J + 1) := by
  simp [envSol]

theorem envSol_step (c : Rat) (eps : Nat → Rat) (J j : Nat) (hj : j ≤ J) :
    envSol c eps J j - envSol c eps J (j + 1) = c * eps j := by
  rcases Nat.lt_or_eq_of_le hj with hlt | heq
  · have h1 : j ≤ J := by omega
    have h2 : j + 1 ≤ J := by omega
    have h3 : J - (j + 1) + 1 = J - j := by omega
    simp only [envSol, h1, h2, ite_true, h3]
    have hshift := psum_shift eps j (J - j)
    have hsh : J - j + 1 = (J - j) + 1 := by omega
    rw [hsh, hshift]
    grind
  · rw [heq]
    have h2 : ¬ (J + 1 ≤ J) := by omega
    have hJJ : J - J + 1 = 1 := by omega
    simp only [envSol, Nat.le_refl, h2, hJJ, ite_true, ite_false]
    simp only [psum]
    grind

theorem envSol_nonneg (c : Rat) (eps : Nat → Rat) (hc : 0 ≤ c)
    (hε : ∀ k, 0 ≤ eps k) (J j : Nat) :
    0 ≤ envSol c eps J j := by
  by_cases h : j ≤ J
  · simp only [envSol, h, ite_true]
    have hsum : 0 ≤ psum (fun m => eps (j + m)) (J - j + 1) :=
      psum_nonneg _ _ (fun k _ => hε (j + k))
    exact Rat.mul_nonneg hc hsum
  · simp [envSol, h]

theorem envSol_le_total (c : Rat) (eps : Nat → Rat) (hc : 0 ≤ c)
    (hε : ∀ k, 0 ≤ eps k) (J j : Nat) (hj : j ≤ J) :
    envSol c eps J j ≤ c * psum eps (J + 1) := by
  simp only [envSol, hj, ite_true]
  have hsumj : 0 ≤ psum eps j := psum_nonneg eps j (fun k _ => hε k)
  have hsplit : psum eps (J + 1) = psum eps j + psum (fun m => eps (j + m)) (J - j + 1) := by
    have hEq : J + 1 = j + (J - j + 1) := by omega
    rw [hEq]
    exact psum_split eps j (J - j + 1)
  rw [hsplit]
  have hle : psum (fun m => eps (j + m)) (J - j + 1) ≤
      psum eps j + psum (fun m => eps (j + m)) (J - j + 1) := by grind
  have hmul := Rat.mul_le_mul_of_nonneg_left hle hc
  grind

/-- The constant window `c` on `0 ≤ j < N` and `0` for `j ≥ N`. -/
def constWindow (N : Nat) (c : Rat) : Nat → Rat :=
  fun j => if j < N then c else 0

theorem psum_constWindow (N n : Nat) (hn : n ≤ N) (c : Rat) :
    psum (constWindow N c) n = (n : Rat) * c := by
  induction n with
  | zero => simp [psum]
  | succ n ih =>
      rw [psum, ih (by omega)]
      have hlt : n < N := by omega
      simp only [constWindow, hlt, ite_true]
      grind

theorem natCast_ne_zero (n : Nat) (hn : n ≠ 0) : (n : Rat) ≠ 0 := by
  intro hz
  apply hn
  have h0 : (n : Rat) = ((0 : Nat) : Rat) := by simpa using hz
  exact Rat.natCast_inj.mp h0

theorem natCast_mul_one_div (n : Nat) (hn : n ≠ 0) :
    ((n : Rat) * (1 / (n : Rat)) = 1) := by
  rw [Rat.div_def]
  simp only [Rat.one_mul]
  exact Rat.mul_inv_cancel (n : Rat) (natCast_ne_zero n hn)

/-- `c2 = 1/16 = 1/q^4` for the doubling block `q = 2`. -/
def c2 : Rat := 1 / 16

/-- Universal finite-horizon normalized envelope inversion: for arbitrary `eps`
and horizon `J`, the solution `x = envSol c2 eps J` satisfies
`x_j - x_{j+1} = eps_j/16` on `0 ≤ j ≤ J`. -/
theorem envelope_finite_step (eps : Nat → Rat) (J j : Nat) (hj : j ≤ J) :
    envSol c2 eps J j - envSol c2 eps J (j + 1) = c2 * eps j :=
  envSol_step c2 eps J j hj

/-- Exact value at the anchor: `x_0 = (1/16) sum_{m=0}^J eps_m`. -/
theorem envelope_finite_zero (eps : Nat → Rat) (J : Nat) :
    envSol c2 eps J 0 = c2 * psum eps (J + 1) :=
  envSol_at_zero c2 eps J

theorem envelope_finite_nonneg (eps : Nat → Rat) (hε : ∀ k, 0 ≤ eps k) (J j : Nat) :
    0 ≤ envSol c2 eps J j := by
  apply envSol_nonneg c2 eps _ hε
  unfold c2
  simp only [Rat.div_def]
  grind

/-- Corrected finite-horizon envelope bound: nonnegative `eps` gives
`0 ≤ x_j ≤ (1/16) sum_{m≤J} eps_m` for every `0 ≤ j ≤ J`. -/
theorem envelope_finite_bound (eps : Nat → Rat) (hε : ∀ k, 0 ≤ eps k) (J j : Nat) (hj : j ≤ J) :
    envSol c2 eps J j ≤ c2 * psum eps (J + 1) :=
  envSol_le_total c2 eps (by unfold c2; simp only [Rat.div_def]; grind) hε J j hj

/-- Universal positive non-uniformity tower (earlier report Prop. 2 core): for every
`K`, the horizon-`K+1` constant envelope `1/(K+2)` has normalized residual
exactly `1/16` at `j = 0`. -/
theorem tower_residual_ratio (K : Nat) :
    envSol c2 (constWindow (K + 2) (1 / ((K + 2 : Nat) : Rat))) (K + 1) 0 = (1 : Rat) / 16 := by
  rw [envSol_at_zero]
  have hlen : K + 1 + 1 = K + 2 := by omega
  rw [hlen]
  have hp := psum_constWindow (K + 2) (K + 2) (Nat.le_refl (K + 2)) (1 / ((K + 2 : Nat) : Rat))
  rw [hp]
  have hmul := natCast_mul_one_div (K + 2) (by omega)
  rw [hmul]
  unfold c2
  grind

/-! ## B. Inherited bridge constants (self-contained recheck) -/

theorem two_box_constant : (16 : Rat) + 1 = 17 := by grind
theorem bridge_threshold : (15 : Rat) * ((2 : Rat) / 2055) = (2 : Rat) / 137 := by
  simp only [Rat.div_def]; grind
theorem two_box_admissible : ((2 : Rat) / 137) / 17 = 2 / 2329 := by
  simp only [Rat.div_def]; grind
theorem round_trip : (17 : Rat) * (1 / 15) = 17 / 15 := by
  simp only [Rat.div_def]; grind
theorem cb1_budget_first :
    (2 : Rat) / 8192 - 1 / 4097 = 1 / 16781312 := by
  simp only [Rat.div_def]; grind
theorem cb1_budget_second :
    (2 : Rat) / 8192 - 3 / 8192 ^ 2 - 1 / 4097 = 4093 / 274945015808 := by
  simp only [Rat.div_def]; grind
theorem cb1_budget_second_pos : (0 : Rat) < 4093 / 274945015808 := by
  simp only [Rat.div_def]; grind

/-! ## C. Power constants for `q = 2, 3` (C15-L1; earlier report/290/297) -/

theorem p0_inverse : ((16 : Rat) - 2 ^ 0) * (1 / 15) = 1 := by simp only [Rat.div_def]; grind
theorem p1_inverse : ((16 : Rat) - 2 ^ 1) * (1 / 14) = 1 := by simp only [Rat.div_def]; grind
theorem p2_inverse : ((16 : Rat) - 2 ^ 2) * (1 / 12) = 1 := by simp only [Rat.div_def]; grind
theorem p3_inverse : ((16 : Rat) - 2 ^ 3) * (1 / 8) = 1 := by simp only [Rat.div_def]; grind
theorem p4_resonance : (16 : Rat) - 2 ^ 4 = 0 := by grind

theorem q3_p0_inverse : ((81 : Rat) - 3 ^ 0) * (1 / 80) = 1 := by simp only [Rat.div_def]; grind
theorem q3_p1_inverse : ((81 : Rat) - 3 ^ 1) * (1 / 78) = 1 := by simp only [Rat.div_def]; grind
theorem q3_p2_inverse : ((81 : Rat) - 3 ^ 2) * (1 / 72) = 1 := by simp only [Rat.div_def]; grind
theorem q3_p3_inverse : ((81 : Rat) - 3 ^ 3) * (1 / 54) = 1 := by simp only [Rat.div_def]; grind
theorem q3_p4_resonance : (81 : Rat) - 3 ^ 4 = 0 := by grind

theorem q3_p0_forward : (81 : Rat) + 3 ^ 0 = 82 := by grind
theorem q3_p1_forward : (81 : Rat) + 3 ^ 1 = 84 := by grind
theorem q3_p2_forward : (81 : Rat) + 3 ^ 2 = 90 := by grind
theorem q3_p3_forward : (81 : Rat) + 3 ^ 3 = 108 := by grind
theorem q3_p4_forward : (81 : Rat) + 3 ^ 4 = 162 := by grind

/-! ## D. earlier report quotient-inverse constants and strict example (C15-L3) -/

theorem q2_p5_quotient : ((2 : Rat) ^ 5 - 2 ^ 4) * (1 / 16) = 1 := by simp only [Rat.div_def]; grind
theorem q2_p6_quotient : ((2 : Rat) ^ 6 - 2 ^ 4) * (1 / 48) = 1 := by simp only [Rat.div_def]; grind
theorem q2_p7_quotient : ((2 : Rat) ^ 7 - 2 ^ 4) * (1 / 112) = 1 := by simp only [Rat.div_def]; grind
theorem q3_p5_quotient : ((3 : Rat) ^ 5 - 3 ^ 4) * (1 / 162) = 1 := by simp only [Rat.div_def]; grind

theorem w287_R : ((1000 : Rat) / 2 = 500) := by simp only [Rat.div_def]; grind
theorem w287_Q : ((1 : Rat) + 100) / 2 = 101 / 2 := by simp only [Rat.div_def]; grind
theorem w287_H : ((1 : Rat) + 100) / (1 + 2) = 101 / 3 := by simp only [Rat.div_def]; grind
theorem w287_M : ((1 : Rat) / 16) * (101 / 3) = 101 / 48 := by simp only [Rat.div_def]; grind
theorem w287_Q_over_16 : ((1 : Rat) / 16) * (101 / 2) = 101 / 32 := by
  simp only [Rat.div_def]; grind
theorem w287_M_lt_Q16 : (101 : Rat) / 48 < 101 / 32 := by
  simp only [Rat.div_def]; grind
theorem w287_gap : (101 : Rat) / 32 - 101 / 48 = 101 / 96 := by
  simp only [Rat.div_def]; grind

/-! ## E. earlier report orbit-constant weights and tower ratios (C15-L4) -/

theorem w0_geom : (1 : Rat) - 1 / 16 = 15 / 16 := by simp only [Rat.div_def]; grind
theorem w0_K : ((1 : Rat) / 16) * (16 / 15) = 1 / 15 := by simp only [Rat.div_def]; grind
theorem w0_K_alt : ((1 : Rat) / 16) / (1 - 1 / 16) = 1 / 15 := by simp only [Rat.div_def]; grind
theorem w0_norm : (16 : Rat) + 1 = 17 := by grind

theorem wpq_q4_res : (81 : Rat) / 81 = 1 := by simp only [Rat.div_def]; grind
theorem wpq_q4_def : (16 : Rat) * 1 = 16 := by grind
theorem wpq_q5_res : (81 : Rat) / 243 = 1 / 3 := by simp only [Rat.div_def]; grind
theorem wpq_q5_def : (16 : Rat) * (1 / 3) = 16 / 3 := by simp only [Rat.div_def]; grind
/-- earlier report: disjoint-orbit uniformizing weight `K=1/8`, `R=8`, `||T||=24`,
strictly above the universal floor `1/16`. -/
theorem w51288_weight : ((1 : Rat) / 16) / (1 - 8 / 16) = 1 / 8 ∧ (16 : Rat) + 8 = 24 := by
  simp only [Rat.div_def]; grind
theorem w51288_floor_lt : (1 : Rat) / 16 < 1 / 8 := by
  simp only [Rat.div_def]; grind
theorem wpq_q6_res : (81 : Rat) / 729 = 1 / 9 := by simp only [Rat.div_def]; grind
theorem wpq_q6_def : (16 : Rat) * (1 / 9) = 16 / 9 := by simp only [Rat.div_def]; grind

/-- earlier report E4 corrected coexistence weight `w(2^j3^k)=3^{4k}8^j`: `K(w)=1/8`. -/
theorem w293_weight_geom : (1 : Rat) - 8 / 16 = 1 / 2 := by simp only [Rat.div_def]; grind
theorem w293_weight_K : ((1 : Rat) / 16) / (1 - 8 / 16) = 1 / 8 := by
  simp only [Rat.div_def]; grind

/-! ## F. earlier report coefficient erratum and response-supremum algebra (C15-L2) -/

theorem coeff_16_1_16 : (16 : Rat) * (1 + 1 / 16) = 17 := by
  simp only [Rat.div_def]; grind
theorem coeff_16_1_15 : (17 : Rat) < 16 * (1 + 1 / 15) := by
  simp only [Rat.div_def]; grind
/-- `e^4 > 54` rational core: the 10-term Taylor partial sum `sum_{k=0}^9 4^k/k!`
already exceeds `54`; positivity of the remaining tail gives `e^4 > 54`. -/
theorem e4_taylor10_gt_54 :
    (54 : Rat) < 1 + 4 + 16 / 2 + 64 / 6 + 256 / 24 + 1024 / 120 + 4096 / 720
      + 16384 / 5040 + 65536 / 40320 + 262144 / 362880 := by
  simp only [Rat.div_def]; grind
theorem resp_a2 : ((16 : Rat) / 2) ^ 4 = 4096 := by simp only [Rat.div_def]; grind
theorem resp_a4 : ((16 : Rat) / 4) ^ 4 = 256 := by simp only [Rat.div_def]; grind
theorem resp_a8 : ((16 : Rat) / 8) ^ 4 = 16 := by simp only [Rat.div_def]; grind
theorem resp_a16 : ((16 : Rat) / 16) ^ 4 = 1 := by simp only [Rat.div_def]; grind
theorem fourth_power_4 : (4 : Rat) ^ 4 = 256 := by grind
theorem w40290_coeffs : (16 : Rat) * 256 = 4096 ∧ (137 : Rat) * 2048 = 280576 ∧ 2 * 16 = 32 := by
  grind

/-! ## G. earlier report / earlier report rational bracket consistency (C15-L2/L4) -/

def yELo : Rat := (437435389277582899071561101019 : Rat) / 125000000000000000000000000000
def yEHi : Rat := (3499483114220663192572488808153 : Rat) / 1000000000000000000000000000000

theorem yE_bracket_ordered : yELo < yEHi := by
  unfold yELo yEHi
  simp only [Rat.div_def]; grind
theorem yE_bracket_width : yEHi - yELo = (1 : Rat) / 10 ^ 30 := by
  unfold yELo yEHi
  simp only [Rat.div_def]; grind

def CDLo : Rat := (11324910344148021 : Rat) / 10 ^ 15
def CDHi : Rat := (11324910344148097 : Rat) / 10 ^ 15
def CDPrinted : Rat := (113249103441480587 : Rat) / 10 ^ 16

theorem CD_bracket_ordered : CDLo < CDHi := by
  unfold CDLo CDHi
  simp only [Rat.div_def]; grind
theorem CD_bracket_width : CDHi - CDLo = (19 : Rat) / 250000000000000 := by
  unfold CDLo CDHi
  simp only [Rat.div_def]; grind
theorem CD_bracket_contains_printed : CDLo < CDPrinted ∧ CDPrinted < CDHi := by
  unfold CDLo CDHi CDPrinted
  simp only [Rat.div_def]; grind

theorem constant_family_c_1_100 : (15 : Rat) * (1 / 100) = 3 / 20 ∧ (2 : Rat) / 137 < 3 / 20 := by
  simp only [Rat.div_def]; grind
theorem ln2_S24_gt_2_137 : (2 : Rat) / 137 < 3602044091 / 5354228880 := by
  simp only [Rat.div_def]; grind
theorem three_pow_barriers :
    (17 : Nat) < 3 ^ 3 ∧ 17 * 10 < 3 ^ 5 ∧ 17 * 100 < 3 ^ 7 ∧ 17 * 1000000 < 3 ^ 16 := by
  decide
theorem p0_tower_witness : (3 : Nat) ^ 16 = 43046721 ∧ 16 * 1000000 < 3 ^ 16 := by decide
theorem smith_barrier_k1 : (2500 : Nat) < 32 * 81 ^ 1 - 1 := by decide

/-! ## H. earlier report sharp `(CB1)` threshold rational enclosures (C15-L5) -/

def x1 : Rat := (1 : Rat) / 8192
def uLo : Rat := x1 + x1 ^ 2 / 2 + x1 ^ 3 / 6
def uHi : Rat := uLo + (x1 ^ 4 / 24) / (1 - x1 / 5)
def vLo : Rat := uLo ^ 2
def vHi : Rat := uHi ^ 2
/-- Rational lower enclosure of `eps_c = log(1+(e^x-1)^2)`: `log(1+v) ≥ v - v^2/2`. -/
def epsLo : Rat := vLo - vLo ^ 2 / 2
/-- Rational upper enclosure of `eps_c`: `log(1+v) ≤ v - v^2/2 + v^3/3`. -/
def epsHi : Rat := vHi - vHi ^ 2 / 2 + vHi ^ 3 / 3

theorem epsLo_lower : (14902980201730 : Rat) / 10 ^ 21 < epsLo := by
  unfold epsLo vLo uLo x1
  simp only [Rat.div_def]; grind
theorem epsHi_upper : epsHi < (14902980201740 : Rat) / 10 ^ 21 := by
  unfold epsHi vHi uHi uLo x1
  simp only [Rat.div_def]; grind
theorem epsLo_pos : (0 : Rat) < epsLo := by
  have h := epsLo_lower
  have h0 : (0 : Rat) < 14902980201730 / 10 ^ 21 := by
    simp only [Rat.div_def]; grind
  grind
theorem epsHi_lt_budget : epsHi < (1 : Rat) / 16781312 := by
  have h := epsHi_upper
  have hlt : (14902980201740 : Rat) / 10 ^ 21 < 1 / 16781312 := by
    simp only [Rat.div_def]; grind
  grind
theorem epsHi_lt_inv8191sq : epsHi < (1 : Rat) / 8191 ^ 2 := by
  have h := epsHi_upper
  have hlt : (14902980201740 : Rat) / 10 ^ 21 < 1 / 8191 ^ 2 := by
    simp only [Rat.div_def]; grind
  grind
theorem inv8191sq_lt_budget : (1 : Rat) / 8191 ^ 2 < 1 / 16781312 := by
  simp only [Rat.div_def]; grind

theorem twox_eq : (2 : Rat) * (1 / 8192) = 1 / 4096 := by
  simp only [Rat.div_def]; grind
theorem g_identity (eps : Rat) : (2 : Rat) * (1 / 8192) - eps = 1 / 4096 - eps := by
  simp only [Rat.div_def]; grind
theorem slack_identity (eps : Rat) :
    ((1 : Rat) / 4096 - eps) - 1 / 4097 = 1 / 16781312 - eps := by
  simp only [Rat.div_def]; grind

theorem g_gt_inv4097 : (1 : Rat) / 4097 < 1 / 4096 - epsHi := by
  have h := epsHi_lt_budget
  have h1 : ((1 : Rat) / 4096 - 1 / 16781312) = 1 / 4097 := by
    simp only [Rat.div_def]; grind
  rw [← h1]
  exact rat_lt_sub_of_lt (1 / 4096) epsHi (1 / 16781312) h
theorem slack_gt_446e10 : (446 : Rat) / 10 ^ 10 < 1 / 16781312 - epsHi := by
  have h := epsHi_upper
  have hlt : (446 : Rat) / 10 ^ 10 < 1 / 16781312 - 14902980201740 / 10 ^ 21 := by
    simp only [Rat.div_def]; grind
  exact rat_lt_trans _ _ _ hlt
    (rat_lt_sub_of_lt (1 / 16781312) epsHi (14902980201740 / 10 ^ 21) h)

/-- X-form boundary witness `δ = 7.451491e-9`: `2δ > eps_c` (positive sign). -/
theorem boundary_delta_hi_pos : epsHi < 2 * ((7451491 : Rat) / 10 ^ 15) := by
  have h := epsHi_upper
  have hlt : (14902980201740 : Rat) / 10 ^ 21 < 2 * (7451491 / 10 ^ 15) := by
    simp only [Rat.div_def]; grind
  exact rat_lt_trans _ _ _ h hlt
/-- X-form boundary witness `δ = 7.45149e-9`: `2δ < eps_c` (negative sign). -/
theorem boundary_delta_lo_neg : 2 * ((7451490 : Rat) / 10 ^ 15) < epsLo := by
  have h := epsLo_lower
  have hlt : 2 * ((7451490 : Rat) / 10 ^ 15) < 14902980201730 / 10 ^ 21 := by
    simp only [Rat.div_def]; grind
  exact rat_lt_trans _ _ _ hlt h
/-- At `δ = x = 1/8192`: budget `C = 1/4097` holds (`g(x) > 1/4097`). -/
theorem boundary_delta_x_budget_ok : (1 : Rat) / 4097 < 1 / 4096 - epsHi := g_gt_inv4097
/-- At `δ = x = 1/8192`: budget `C = 2.4413e-4` fails (`g(x) < C`). -/
theorem boundary_delta_x_budget_fail : (1 : Rat) / 4096 - epsLo < 24413 / 10 ^ 8 := by
  have h := epsLo_lower
  have hlt : (1 : Rat) / 4096 - 14902980201730 / 10 ^ 21 < 24413 / 10 ^ 8 := by
    simp only [Rat.div_def]; grind
  exact rat_lt_trans _ _ _ (rat_lt_sub_of_lt (1 / 4096) (14902980201730 / 10 ^ 21) epsLo h) hlt
/-- At `δ = 0`: `2δ - eps_c < 0`, so the implication fails even at `C = 0`. -/
theorem boundary_delta_zero_fail : 2 * (0 : Rat) - epsLo < 0 := by
  have h := epsLo_pos
  have hz : (2 : Rat) * 0 - epsLo = -epsLo := by grind
  rw [hz]
  exact rat_neg_of_pos epsLo h

/-! ## I. earlier report `(UCA)` counterexample arithmetic (C15-L5) -/

theorem uca_lower_value :
    ((256 : Rat) * (1 / 100 - 1 / 20000)) = 1592 / 625 := by
  simp only [Rat.div_def]; grind
theorem uca_gt_threshold : (2 : Rat) / 137 < 1592 / 625 := by
  simp only [Rat.div_def]; grind
theorem uca_threshold_comparison : (2 : Rat) / 137 < 256 * (1 / 100 - 1 / 20000) := by
  rw [uca_lower_value]
  exact uca_gt_threshold
theorem uca_common_activity_zero : (16 : Nat) * 2 ^ 4 = (2 * 2) ^ 4 := by decide

end YM.C15PostW39Core
