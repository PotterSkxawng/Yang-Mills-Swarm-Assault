import Init

set_option maxRecDepth 100000

/-!
# earlier report: rational/finite/algebraic core of the report tuned-box results (Campaign C01)

Self-contained Lean 4 core (`import Init` only; no Mathlib, no `sorry`, no `axiom`,
no `native_decide`). It formalizes the finite rational/algebraic core of the new
report results (not covered by earlier report's report-seed core):

1. **earlier report exact two-sided-class compression constant `C(s,mu)`** (`C01-L5`):
   - angle-extremum square identity `(A^2+4B^2)(c^2+s^2)-(-Ac+2Bs)^2=(2Bc+As)^2`
     and its `c^2+s^2=1` corollary;
   - critical-point quadratic root identities and discriminant identity
     `(4w^2)^2 - 4(Aw^2)(4rho^2) = 16 w^2 s^2`;
   - critical-value cross-multiplied identity and division form
     `E(tau_+) = 2s(s+w)/((1+rho)A)`;
   - boundary identity `C=s^2` at `rho=s^2/(2-s^2)`, `w=2s/(2-s^2)`, and
     `mu=0` identity `C(s,0)=s/(2-s)`;
   - comparison identity
     `M0^2-(2-q)^2 z^2 = (1-t^2)(1-q)^2(4-q^2 t^2)` and its strict
     `C<Phi` positivity corollary in the interior branch.

2. **earlier report two-sided-class ceiling and pinning-factor audit** (`C01-L1` supporting):
   - finite diagonal two-sided bound `m k0 sumD(rest) <= M sumKD(rest)` and its
     ratio form `1+(m/M)(TrD/d0-1) <= Tr(KD)/lambda_max`, plus sharpness witness
     `m=1,M=3,D=diag(1,1/2,1/4)` (`5/4`) and the equality family `k0=M, k_i=m`;
   - rational lower-bound step `23/8192 < 2815/10^6 - (2815/10^6)^2/2`;
   - exact integer factor-audit inequalities `q14>c`, `q15<c`, `q16<c` and
     exponent ordering `14/2 < 15/2 < 8 < 17/2`.

3. **earlier report E-earlier report counterexample and consumer constants** (`C01-L1`/`L8` supporting):
   - 18-state rational equal-eigenvalue witness to the retracted earlier report exact
     block-class supremum: length 18, all weights >= dmin=c1^3, surrogate inequality
     `c1p^3 < c2p*c0p^2`, `K_i = 3 dmin/d_i in (0,3]`, all `K_i d_i = 3 dmin`,
     ratio `Tr/lambda_max = 18 > 15 = dim H_1`;
   - consumer constants `C_*=1708/25`, `C_*(2/137)=3416/3425<1`,
     `delta_11^max=(25/1708)(3416/3425)^(2^11) < 1/8192 < delta_10^max`.

Every statement is finite rational algebra / finite rational arithmetic. No
statement is an actual 4D SU(2) Wilson proof: `(B_tun)`, `(FL_princ)`, `(P)`,
Smith `E`, `(H2)` and mass gap remain OPEN. The analytic steps (Weyl monotonicity
for general non-diagonal K, log/sqrt, Bessel transcendence, interval quadrature)
are not in this Init-only file and are certified separately or left OPEN.
-/

namespace YM.W51_017

/-! ## Rational order / power helpers -/

theorem rat_pow_two (x : Rat) : x ^ 2 = x * x := by
  rw [Rat.pow_succ]
  simp

theorem rat_mul_self_nonneg (x : Rat) : 0 ≤ x * x := by
  rcases Rat.nonneg_total x with h | h
  · exact Rat.mul_nonneg h h
  · have hx : -x * -x = x * x := by grind
    rw [← hx]
    exact Rat.mul_nonneg h h

theorem rat_sq_nonneg (x : Rat) : 0 ≤ x ^ 2 := by
  rw [rat_pow_two]
  exact rat_mul_self_nonneg x

theorem rat_sq_le_sq {a b : Rat} (hb : 0 ≤ b) (h : b ≤ a) : b ^ 2 ≤ a ^ 2 := by
  rw [rat_pow_two, rat_pow_two]
  have ha : 0 ≤ a := Rat.le_trans hb h
  have h1 : b * b ≤ a * b := Rat.mul_le_mul_of_nonneg_right h hb
  have h2 : a * b ≤ a * a := Rat.mul_le_mul_of_nonneg_left h ha
  exact Rat.le_trans h1 h2

theorem rat_lt_trans {a b c : Rat} (h1 : a < b) (h2 : b < c) : a < c := by grind

theorem rat_add_le_add' {a b c d : Rat} (h1 : a ≤ b) (h2 : c ≤ d) : a + c ≤ b + d := by
  have h1' : c + a ≤ c + b := (Rat.add_le_add_left (c := c)).mpr h1
  have h2' : c + b ≤ d + b := (Rat.add_le_add_right (c := b)).mpr h2
  calc a + c = c + a := Rat.add_comm a c
    _ ≤ c + b := h1'
    _ ≤ d + b := h2'
    _ = b + d := Rat.add_comm d b

theorem rat_div_le_iff {a b c : Rat} (hb : 0 < b) : a / b ≤ c ↔ a ≤ c * b := by
  constructor
  · intro h
    have h1 := Rat.mul_le_mul_of_nonneg_right h (Rat.le_of_lt hb)
    have h2 : (a / b) * b = a := Rat.div_mul_cancel (Rat.ne_of_gt hb)
    rwa [h2] at h1
  · intro h
    have h' : a * b⁻¹ ≤ (c * b) * b⁻¹ :=
      Rat.mul_le_mul_of_nonneg_right h (Rat.le_of_lt ((Rat.inv_pos).mpr hb))
    have h2 : (c * b) * b⁻¹ = c := by
      rw [Rat.mul_assoc, Rat.mul_inv_cancel _ (Rat.ne_of_gt hb), Rat.mul_one]
    have h3 : a * b⁻¹ = a / b := rfl
    rwa [h3, h2] at h'

theorem rat_div_le_div_iff {a b d : Rat} (hd : 0 < d) : a / d ≤ b / d ↔ a ≤ b := by
  constructor
  · intro h
    have h1 := Rat.mul_le_mul_of_nonneg_right h (Rat.le_of_lt hd)
    rwa [Rat.div_mul_cancel (Rat.ne_of_gt hd), Rat.div_mul_cancel (Rat.ne_of_gt hd)] at h1
  · intro h
    simp only [Rat.div_def]
    exact Rat.mul_le_mul_of_nonneg_right h (Rat.le_of_lt ((Rat.inv_pos).mpr hd))

theorem rat_pow_add (q : Rat) (m n : Nat) : q ^ (m + n) = q ^ m * q ^ n := by
  induction n with
  | zero => rw [Nat.add_zero, Rat.pow_zero, Rat.mul_one]
  | succ n ih => rw [Nat.add_succ, Rat.pow_succ, ih, Rat.pow_succ, Rat.mul_assoc]

theorem sq_eq_pow_two_mul (q : Rat) (n : Nat) : (q ^ n) ^ 2 = q ^ (2 * n) := by
  rw [rat_pow_two]
  have h : 2 * n = n + n := by omega
  rw [h, rat_pow_add]

theorem pow_chain_upper {q b c : Rat} (n : Nat) (hqn : 0 ≤ q ^ n)
    (hqb : q ^ n ≤ b) (hbc : b ^ 2 ≤ c) : q ^ (2 * n) ≤ c := by
  have h1 : (q ^ n) ^ 2 ≤ b ^ 2 := rat_sq_le_sq hqn hqb
  have h2 : (q ^ n) ^ 2 ≤ c := Rat.le_trans h1 hbc
  rwa [sq_eq_pow_two_mul] at h2

theorem pow_chain_lower {q b c : Rat} (n : Nat) (hqn : 0 ≤ q ^ n) (hb : 0 ≤ b)
    (hqb : b ≤ q ^ n) (hbc : c ≤ b ^ 2) : c ≤ q ^ (2 * n) := by
  have h1 : b ^ 2 ≤ (q ^ n) ^ 2 := rat_sq_le_sq hb hqb
  have h2 : c ≤ (q ^ n) ^ 2 := Rat.le_trans hbc h1
  rwa [sq_eq_pow_two_mul] at h2

theorem pow_chain_upper_pow {q b c : Rat} (k : Nat) (hqk : 0 ≤ q ^ (2 ^ k))
    (hqb : q ^ (2 ^ k) ≤ b) (hbc : b ^ 2 ≤ c) : q ^ (2 ^ (k + 1)) ≤ c := by
  have h := pow_chain_upper (2 ^ k) hqk hqb hbc
  have he : 2 * 2 ^ k = 2 ^ (k + 1) := by
    rw [Nat.pow_succ, Nat.mul_comm]
  rwa [he] at h

theorem pow_chain_lower_pow {q b c : Rat} (k : Nat) (hqk : 0 ≤ q ^ (2 ^ k)) (hb : 0 ≤ b)
    (hqb : b ≤ q ^ (2 ^ k)) (hbc : c ≤ b ^ 2) : c ≤ q ^ (2 ^ (k + 1)) := by
  have h := pow_chain_lower (2 ^ k) hqk hb hqb hbc
  have he : 2 * 2 ^ k = 2 ^ (k + 1) := by
    rw [Nat.pow_succ, Nat.mul_comm]
  rwa [he] at h

/-! ## earlier report: exact two-sided compression constant C(s,mu) -/

theorem angle_cross_identity (A B c s : Rat) :
    (A^2 + 4*B^2) * (c^2 + s^2) - (-A*c + 2*B*s)^2 = (2*B*c + A*s)^2 := by
  grind

theorem angle_le {A B c s : Rat} (hcs : c^2 + s^2 = 1) :
    (-A*c + 2*B*s)^2 ≤ A^2 + 4*B^2 := by
  have hid := angle_cross_identity A B c s
  rw [hcs, Rat.mul_one] at hid
  have hsq : 0 ≤ (2*B*c + A*s)^2 := rat_sq_nonneg _
  have hsum : A^2 + 4*B^2 = (-A*c + 2*B*s)^2 + (2*B*c + A*s)^2 := by grind
  rw [hsum]
  grind

theorem comparison_identity (q t : Rat) :
    (1 + (1-q)^2 + q*(1-q)*t^2)^2
      - (2-q)^2 * (q^2 + t^2*(1-q^2))
    = (1 - t^2) * (1 - q)^2 * (4 - q^2 * t^2) := by
  grind

theorem comparison_positive {q t z : Rat}
    (hq0 : 0 < q) (hq1 : q < 1) (ht0 : 0 < t) (ht1 : t < 1) (hz : 0 ≤ z)
    (hz2 : z ^ 2 = q ^ 2 + t ^ 2 * (1 - q ^ 2)) :
    0 < 1 + (1-q)^2 + q*(1-q)*t^2 - (2-q)*z := by
  let M0 := 1 + (1-q)^2 + q*(1-q)*t^2
  let B := (2-q)*z
  have hid := comparison_identity q t
  rw [← hz2] at hid
  have hB2 : (2-q)^2 * z^2 = B^2 := by
    rw [rat_pow_two, rat_pow_two]; unfold B; grind
  rw [hB2] at hid
  have h1t : 0 < 1 - t^2 := by
    have hprod : (1 - t) * (1 + t) = 1 - t^2 := by grind
    rw [← hprod]
    exact Rat.mul_pos (by grind) (by grind)
  have h1q : 0 < (1 - q)^2 := by
    rw [rat_pow_two]
    exact Rat.mul_pos (by grind) (by grind)
  have h4 : 0 < 4 - q^2 * t^2 := by
    have hq2 : 0 < q^2 := by rw [rat_pow_two]; exact Rat.mul_pos hq0 hq0
    have ht2 : 0 < t^2 := by rw [rat_pow_two]; exact Rat.mul_pos ht0 ht0
    have hq1' : q^2 < 1 := by
      rw [rat_pow_two]
      have h1 : q * q < 1 * q := Rat.mul_lt_mul_of_pos_right hq1 hq0
      have h2 : (1 : Rat) * q = q := Rat.one_mul q
      rw [h2] at h1
      exact rat_lt_trans h1 hq1
    have hqt : q^2 * t^2 < 1 := by
      have ht2lt : t^2 < 1 := by
        rw [rat_pow_two]
        have h1 : t * t < 1 * t := Rat.mul_lt_mul_of_pos_right ht1 ht0
        have h2 : (1 : Rat) * t = t := Rat.one_mul t
        rw [h2] at h1
        exact rat_lt_trans h1 ht1
      have h1 : q^2 * t^2 < 1 * t^2 := Rat.mul_lt_mul_of_pos_right hq1' ht2
      have h2 : (1 : Rat) * t^2 = t^2 := Rat.one_mul (t^2)
      rw [h2] at h1
      exact rat_lt_trans h1 ht2lt
    grind
  have hrhs : 0 < (1 - t^2) * (1 - q)^2 * (4 - q^2 * t^2) :=
    Rat.mul_pos (Rat.mul_pos h1t h1q) h4
  have hdiff : 0 < M0^2 - B^2 := by
    change 0 < (1 + (1-q)^2 + q*(1-q)*t^2)^2 - B^2
    rw [hid]
    exact hrhs
  have hB2lt : B^2 < M0^2 := by grind
  have hM0pos : 0 < M0 := by
    have hsq : 0 ≤ (1-q)^2 := rat_sq_nonneg (1-q)
    have hqpos : 0 < q*(1-q) := Rat.mul_pos hq0 (by grind)
    have ht2pos : 0 < t^2 := by rw [rat_pow_two]; exact Rat.mul_pos ht0 ht0
    have : 0 < q*(1-q)*t^2 := Rat.mul_pos hqpos ht2pos
    unfold M0; grind
  have hBnon : 0 ≤ B := Rat.mul_nonneg (by grind) hz
  rcases Rat.le_total (a := M0 - B) (b := 0) with hle0 | hpos
  · have hle : M0 ≤ B := by grind
    have hsqle : M0^2 ≤ B^2 := rat_sq_le_sq (Rat.le_of_lt hM0pos) hle
    grind
  · rcases Rat.le_iff_lt_or_eq.mp hpos with hlt | heq
    · change 0 < M0 - B
      exact hlt
    · have hMB : M0 = B := by grind
      rw [hMB] at hB2lt
      grind

theorem critical_root (s rho w A : Rat)
    (hA : A = 4 - s^2) (hw : w^2 = s^2 + rho^2 * A)
    (hwne : w ≠ 0) (hAne : A ≠ 0) :
    A * w^2 * (2 * (1 + s / w) / A)^2 - 4 * w^2 * (2 * (1 + s / w) / A) + 4 * rho^2 = 0 ∧
    A * w^2 * (2 * (1 - s / w) / A)^2 - 4 * w^2 * (2 * (1 - s / w) / A) + 4 * rho^2 = 0 := by
  constructor <;> (rw [hA] at *; simp only [Rat.div_def]; grind)

theorem discriminant_id (s rho w A : Rat)
    (hw : w^2 = s^2 + rho^2 * A) :
    (4 * w^2)^2 - 4 * (A * w^2) * (4 * rho^2) = 16 * w^2 * s^2 := by
  have h1 : (4 * w^2)^2 - 4 * (A * w^2) * (4 * rho^2) = 16 * w^2 * (w^2 - A * rho^2) := by grind
  have h2 : w^2 - A * rho^2 = s^2 := by rw [hw]; grind
  rw [h1, h2]

theorem critical_value_cross (s rho w mu y t A : Rat)
    (hw : w^2 = s^2 + rho^2*A)
    (ht : t*w = s) (hrho : rho*(1+mu)=1-mu) (hy : A*y = 2*(1+t)) :
    (1 + rho) * A * (mu*s^2*y + (1-mu)/2*(s^2*y + 2*rho*t)) = 2*s*(s+w) := by
  have h1 : mu * (1 + rho) = 1 - rho := by grind
  have h2 : (1 + rho) * (1 - mu) / 2 = rho := by grind
  have expand : (1 + rho) * A * (mu*s^2*y + (1-mu)/2*(s^2*y + 2*rho*t))
      = (mu*(1+rho)) * A * s^2 * y + ((1+rho)*(1-mu)/2) * A * s^2 * y
        + ((1+rho)*(1-mu)/2) * A * 2 * rho * t := by grind
  rw [expand, h1, h2]
  have hkey : (1 - rho) * A * s^2 * y + rho * A * s^2 * y + (rho * A * 2 * rho * t)
      = 2 * s^2 * (1 + t) + 2 * A * rho^2 * t := by
    have h5 : A * s^2 * y = 2 * s^2 * (1 + t) := by
      calc A * s^2 * y = s^2 * (A * y) := by grind
        _ = s^2 * (2 * (1 + t)) := by rw [hy]
        _ = 2 * s^2 * (1 + t) := by grind
    grind
  rw [hkey]
  rw [show 2 * s^2 * (1 + t) + 2 * A * rho^2 * t
      = 2 * (s^2 + t * (s^2 + A * rho^2)) by grind]
  have hw2 : s^2 + A * rho^2 = w^2 := by rw [hw]; grind
  rw [hw2]
  have htw : t * w^2 = s * w := by
    calc t * w^2 = (t * w) * w := by grind
      _ = s * w := by rw [ht]
  rw [htw]
  grind

theorem critical_value (s rho w mu y t A : Rat)
    (hw : w^2 = s^2 + rho^2*A)
    (ht : t*w = s) (hrho : rho*(1+mu)=1-mu) (hy : A*y = 2*(1+t))
    (hAne : A ≠ 0) (h1r : 1+rho ≠ 0) :
    mu*s^2*y + (1-mu)/2*(s^2*y + 2*rho*t) = 2*s*(s+w)/((1+rho)*A) := by
  have h3 := critical_value_cross s rho w mu y t A hw ht hrho hy
  have hprod : (1 + rho) * A ≠ 0 := by
    intro h
    rcases Rat.mul_eq_zero.mp h with h' | h'
    · exact h1r h'
    · exact hAne h'
  let D := (1 + rho) * A
  have hD : D ≠ 0 := hprod
  calc mu*s^2*y + (1-mu)/2*(s^2*y + 2*rho*t)
      = (mu*s^2*y + (1-mu)/2*(s^2*y + 2*rho*t)) * D / D := (Rat.mul_div_cancel hD).symm
    _ = (D * (mu*s^2*y + (1-mu)/2*(s^2*y + 2*rho*t))) / D := by rw [Rat.mul_comm]
    _ = 2*s*(s+w)/((1+rho)*A) := by rw [h3]

theorem boundary_value (s : Rat) (hs : 2 - s^2 ≠ 0) (hs2 : 2 + s ≠ 0)
    (h4 : 4 - s^2 ≠ 0) :
    2*s*(s + 2*s/(2 - s^2)) / ((1 + s^2/(2 - s^2)) * (4 - s^2)) = s^2 := by
  simp only [Rat.div_def] at hs h4 ⊢
  grind

theorem mu_zero_value (s : Rat) (hs : 2 - s ≠ 0) (hs2 : 2 + s ≠ 0) :
    2*s*(s+2)/((1+1)*(4 - s^2)) = s/(2-s) := by
  simp only [Rat.div_def] at hs hs2 ⊢
  grind

/-! ## earlier report: two-sided diagonal ceiling, sharpness witness, factor audit -/

def sumD : List (Rat × Rat) → Rat
  | [] => 0
  | p :: ps => p.2 + sumD ps

def sumKD : List (Rat × Rat) → Rat
  | [] => 0
  | p :: ps => p.1 * p.2 + sumKD ps

def sumWith (g : Rat → Rat) : List Rat → Rat
  | [] => 0
  | x :: xs => g x + sumWith g xs

theorem sumKD_map (l : List Rat) (g : Rat → Rat) :
    sumKD (l.map (fun d => (g d, d))) = sumWith (fun d => g d * d) l := by
  induction l with
  | nil => rfl
  | cons d ds ih =>
      simp only [List.map_cons, sumKD, sumWith]
      rw [ih]

theorem sumD_map (l : List Rat) (g : Rat → Rat) :
    sumD (l.map (fun d => (g d, d))) = sumWith (fun d => d) l := by
  induction l with
  | nil => rfl
  | cons d ds ih =>
      simp only [List.map_cons, sumD, sumWith]
      rw [ih]

theorem sumWith_const (l : List Rat) (g : Rat → Rat) (C : Rat)
    (h : ∀ d ∈ l, g d * d = C) :
    sumWith (fun d => g d * d) l = (l.length : Rat) * C := by
  induction l with
  | nil => simp [sumWith]
  | cons d ds ih =>
      simp only [sumWith, List.length_cons]
      rw [h d (by simp)]
      rw [ih (fun y hy => h y (by simp [hy]))]
      rw [Rat.natCast_add]
      simp
      grind

theorem two_sided_diag_cross
    (m M k0 d0 : Rat) (rest : List (Rat × Rat))
    (hm : 0 < m) (hM : 0 < M) (hk0 : 0 < k0) (hk0M : k0 ≤ M) (hd0 : 0 < d0)
    (hrest : ∀ p ∈ rest, m ≤ p.1 ∧ p.1 ≤ M ∧ 0 ≤ p.2) :
    m * k0 * sumD rest ≤ M * sumKD rest := by
  induction rest with
  | nil => simp [sumD, sumKD]
  | cons p ps ih =>
      obtain ⟨k, d⟩ := p
      have hp := hrest (k, d) (by simp)
      have hps : ∀ q ∈ ps, m ≤ q.1 ∧ q.1 ≤ M ∧ 0 ≤ q.2 :=
        fun q hq => hrest q (by simp [hq])
      have ih' := ih hps
      have hmd : 0 ≤ m * d := Rat.mul_nonneg (Rat.le_of_lt hm) hp.2.2
      have hkd : m * k0 * d ≤ m * M * d := by
        have hstep : (m * d) * k0 ≤ (m * d) * M :=
          Rat.mul_le_mul_of_nonneg_left hk0M hmd
        grind
      have hkd2 : m * M * d ≤ M * k * d := by
        have hmk : m * d ≤ k * d := Rat.mul_le_mul_of_nonneg_right hp.1 hp.2.2
        have hstep : M * (m * d) ≤ M * (k * d) :=
          Rat.mul_le_mul_of_nonneg_left hmk (Rat.le_of_lt hM)
        grind
      have hterm : m * k0 * d ≤ M * (k * d) := by grind
      have hmultsum : m * k0 * sumD ps ≤ M * sumKD ps := ih'
      have hadd := rat_add_le_add' hterm hmultsum
      simp only [sumD, sumKD]
      have hdistl : m * k0 * (d + sumD ps) = m * k0 * d + m * k0 * sumD ps := by grind
      have hdistr : M * (k * d + sumKD ps) = M * (k * d) + M * sumKD ps := by grind
      rw [hdistl, hdistr]
      exact hadd

theorem two_sided_diag_ratio
    (m M k0 d0 : Rat) (rest : List (Rat × Rat))
    (hm : 0 < m) (hM : 0 < M) (hk0 : 0 < k0) (hk0M : k0 ≤ M) (hd0 : 0 < d0)
    (hrest : ∀ p ∈ rest, m ≤ p.1 ∧ p.1 ≤ M ∧ 0 ≤ p.2) :
    1 + (m / M) * ((d0 + sumD rest) / d0 - 1)
      ≤ (k0 * d0 + sumKD rest) / (k0 * d0) := by
  have hcross := two_sided_diag_cross m M k0 d0 rest hm hM hk0 hk0M hd0 hrest
  have hMne : M ≠ 0 := Rat.ne_of_gt hM
  have hk0ne : k0 ≠ 0 := Rat.ne_of_gt hk0
  have hd0ne : d0 ≠ 0 := Rat.ne_of_gt hd0
  let S := sumD rest
  let R := sumKD rest
  let D := M * k0 * d0
  have hD : 0 < D := by
    unfold D; exact Rat.mul_pos (Rat.mul_pos hM hk0) hd0
  have hL : 1 + (m / M) * ((d0 + S) / d0 - 1) = (D + m * k0 * S) / D := by
    simp only [Rat.div_def] at hMne hk0ne hd0ne ⊢
    grind
  have hR : (k0 * d0 + R) / (k0 * d0) = M * (k0 * d0 + R) / D := by
    simp only [Rat.div_def] at hMne hk0ne hd0ne ⊢
    grind
  rw [hL, hR]
  rw [rat_div_le_div_iff hD]
  have hadd : M * k0 * d0 + m * k0 * S ≤ M * k0 * d0 + M * R :=
    (Rat.add_le_add_left (c := M * k0 * d0)).mpr hcross
  grind

theorem two_sided_sharp_witness :
    1 + ((1 : Rat) / 3) * (((7 : Rat) / 4) - 1) = 5 / 4 ∧
    ((3 : Rat) + 1 / 2 + 1 / 4) / 3 = 5 / 4 := by
  constructor <;> grind

theorem two_sided_sharp_family (m M d0 : Rat) (rest : List Rat)
    (hM : M ≠ 0) (hd0 : d0 ≠ 0) :
    1 + (m / M) * ((d0 + sumWith (fun x => x) rest) / d0 - 1)
      = (M * d0 + m * sumWith (fun x => x) rest) / (M * d0) := by
  simp only [Rat.div_def]
  grind

theorem w40_005_x_lb :
    (23 : Rat) / 8192 < 2815 / 1000000 - (2815 / 1000000) ^ 2 / 2 := by
  grind

theorem w40_005_q14 : (128 : Nat) * (32 : Nat)^7 > 63^7 := by decide

theorem w40_005_q15 : (16384 : Nat) * (32 : Nat)^15 < 63^15 := by decide

theorem w40_005_q16 : (32 : Nat)^8 * 128 < 63^8 := by decide

theorem w40_005_exponent_order :
    (14 : Rat) / 2 = 7 ∧ (15 : Rat) / 2 < 8 ∧ (8 : Rat) < 17 / 2 := by
  constructor
  · grind
  constructor <;> grind

/-! ## earlier report: E-earlier report counterexample core and consumer constants -/

def c0p : Rat := 113 / 100
def c1p : Rat := 271 / 1000
def c2p : Rat := 443 / 10000
def dminP : Rat := c1p ^ 3
def w18 : List Rat :=
  [c0p ^ 3,
   c0p ^ 2 * c1p, c0p ^ 2 * c1p, c0p ^ 2 * c1p,
   c0p * c1p ^ 2, c0p * c1p ^ 2, c0p * c1p ^ 2,
   c0p * c1p ^ 2, c0p * c1p ^ 2, c0p * c1p ^ 2,
   c1p ^ 3, c1p ^ 3, c1p ^ 3, c1p ^ 3, c1p ^ 3,
   c2p * c0p ^ 2, c2p * c0p ^ 2, c2p * c0p ^ 2]

def kOf (dmin d : Rat) : Rat := 3 * dmin / d

theorem c_surrogate_ineq : c1p ^ 3 < c2p * c0p ^ 2 := by
  unfold c0p c1p c2p; grind

theorem w18_facts :
    w18.length = 18 ∧
    (∀ d ∈ w18, dminP ≤ d) ∧
    (∀ d ∈ w18, 0 < d) ∧
    dminP ∈ w18 := by
  unfold w18 dminP c0p c1p c2p
  refine ⟨by decide, ?_, ?_, ?_⟩
  · simp; grind
  · simp; grind
  · simp

theorem dminP_pos : 0 < dminP := by
  unfold dminP c1p; grind

theorem kOf_spec {dmin d : Rat} (hdmin : 0 < dmin) (hd : dmin ≤ d) :
    0 < kOf dmin d ∧ kOf dmin d ≤ 3 ∧ kOf dmin d * d = 3 * dmin := by
  have hdpos : 0 < d := by grind
  have hdne : d ≠ 0 := Rat.ne_of_gt hdpos
  unfold kOf
  refine ⟨?_, ?_, ?_⟩
  · have h3 : 0 < 3 * dmin := by grind
    rw [Rat.div_def]
    exact Rat.mul_pos h3 ((Rat.inv_pos).mpr hdpos)
  · rw [rat_div_le_iff hdpos]
    grind
  · exact Rat.div_mul_cancel hdne

theorem w40_016_k_bounds :
    ∀ d ∈ w18, 0 < kOf dminP d ∧ kOf dminP d ≤ 3 ∧ kOf dminP d * d = 3 * dminP := by
  intro d hd
  have hfacts := w18_facts
  exact kOf_spec dminP_pos (hfacts.2.1 d hd)

theorem w40_016_ratio :
    sumKD (w18.map (fun d => (kOf dminP d, d))) / (3 * dminP) = 18 := by
  have hfacts := w18_facts
  have hspec : ∀ d ∈ w18, kOf dminP d * d = 3 * dminP :=
    fun d hd => (kOf_spec dminP_pos (hfacts.2.1 d hd)).2.2
  rw [sumKD_map, sumWith_const w18 (fun d => kOf dminP d) (3 * dminP) hspec, hfacts.1]
  have hne : 3 * dminP ≠ 0 := by
    have : 0 < 3 * dminP := by grind
    exact Rat.ne_of_gt this
  exact Rat.mul_div_cancel (a := (18 : Rat)) (b := 3 * dminP) hne

theorem w40_016_counterexample_core :
    (∀ d ∈ w18, 0 < kOf dminP d ∧ kOf dminP d ≤ 3) ∧
    sumKD (w18.map (fun d => (kOf dminP d, d))) / (3 * dminP) = 18 ∧
    (15 : Rat) < 18 ∧ w18.length = 18 := by
  refine ⟨fun d hd => ⟨(w40_016_k_bounds d hd).1, (w40_016_k_bounds d hd).2.1⟩,
    w40_016_ratio, by grind, w18_facts.1⟩

theorem consumer_qmax :
    (1708 : Rat) / 25 * (2 / 137) = 3416 / 3425 ∧ (3416 : Rat) / 3425 < 1 := by
  constructor <;> grind

theorem delta_11_lt_c :
    (25 : Rat) / 1708 * ((3416 : Rat) / 3425) ^ (2 ^ 11) < 1 / 8192 := by
  have hqpos : (0 : Rat) ≤ 3416 / 3425 := by grind
  have hqn : ∀ n : Nat, (0 : Rat) ≤ (3416 / 3425) ^ n := fun n => Rat.pow_nonneg hqpos
  have hq0 : (3416 : Rat) / 3425 ≤ (4987 : Rat) / 5000 := by grind
  have u1 : ((4987 : Rat) / 5000) ^ 2 ≤ (9949 : Rat) / 10000 := by grind
  have h1 : ((3416 : Rat) / 3425) ^ (2 ^ 1) ≤ (9949 : Rat) / 10000 := by
    simpa using pow_chain_upper_pow 0 (by simpa using hqn 1) (by simpa using hq0) u1
  have u2 : ((9949 : Rat) / 10000) ^ 2 ≤ (9899 : Rat) / 10000 := by grind
  have h2 : ((3416 : Rat) / 3425) ^ (2 ^ 2) ≤ (9899 : Rat) / 10000 :=
    pow_chain_upper_pow 1 (hqn (2^1)) h1 u2
  have u3 : ((9899 : Rat) / 10000) ^ 2 ≤ (49 : Rat) / 50 := by grind
  have h3 : ((3416 : Rat) / 3425) ^ (2 ^ 3) ≤ (49 : Rat) / 50 :=
    pow_chain_upper_pow 2 (hqn (2^2)) h2 u3
  have u4 : ((49 : Rat) / 50) ^ 2 ≤ (2401 : Rat) / 2500 := by grind
  have h4 : ((3416 : Rat) / 3425) ^ (2 ^ 4) ≤ (2401 : Rat) / 2500 :=
    pow_chain_upper_pow 3 (hqn (2^3)) h3 u4
  have u5 : ((2401 : Rat) / 2500) ^ 2 ≤ (1153 : Rat) / 1250 := by grind
  have h5 : ((3416 : Rat) / 3425) ^ (2 ^ 5) ≤ (1153 : Rat) / 1250 :=
    pow_chain_upper_pow 4 (hqn (2^4)) h4 u5
  have u6 : ((1153 : Rat) / 1250) ^ 2 ≤ (8509 : Rat) / 10000 := by grind
  have h6 : ((3416 : Rat) / 3425) ^ (2 ^ 6) ≤ (8509 : Rat) / 10000 :=
    pow_chain_upper_pow 5 (hqn (2^5)) h5 u6
  have u7 : ((8509 : Rat) / 10000) ^ 2 ≤ (7241 : Rat) / 10000 := by grind
  have h7 : ((3416 : Rat) / 3425) ^ (2 ^ 7) ≤ (7241 : Rat) / 10000 :=
    pow_chain_upper_pow 6 (hqn (2^6)) h6 u7
  have u8 : ((7241 : Rat) / 10000) ^ 2 ≤ (1311 : Rat) / 2500 := by grind
  have h8 : ((3416 : Rat) / 3425) ^ (2 ^ 8) ≤ (1311 : Rat) / 2500 :=
    pow_chain_upper_pow 7 (hqn (2^7)) h7 u8
  have u9 : ((1311 : Rat) / 2500) ^ 2 ≤ (11 : Rat) / 40 := by grind
  have h9 : ((3416 : Rat) / 3425) ^ (2 ^ 9) ≤ (11 : Rat) / 40 :=
    pow_chain_upper_pow 8 (hqn (2^8)) h8 u9
  have u10 : ((11 : Rat) / 40) ^ 2 ≤ (757 : Rat) / 10000 := by grind
  have h10 : ((3416 : Rat) / 3425) ^ (2 ^ 10) ≤ (757 : Rat) / 10000 :=
    pow_chain_upper_pow 9 (hqn (2^9)) h9 u10
  have u11 : ((757 : Rat) / 10000) ^ 2 ≤ (29 : Rat) / 5000 := by grind
  have h11 : ((3416 : Rat) / 3425) ^ (2 ^ 11) ≤ (29 : Rat) / 5000 :=
    pow_chain_upper_pow 10 (hqn (2^10)) h10 u11
  have hchain : ((3416 : Rat) / 3425) ^ (2 ^ 11) < 427 / 51200 := by grind
  have hmul := Rat.mul_lt_mul_of_pos_left hchain (by grind : (0 : Rat) < 25 / 1708)
  have hrhs : (25 : Rat) / 1708 * (427 / 51200) = 1 / 8192 := by grind
  rw [hrhs] at hmul
  exact hmul

theorem delta_10_gt_c :
    (25 : Rat) / 1708 * ((3416 : Rat) / 3425) ^ (2 ^ 10) > 1 / 8192 := by
  have hqpos : (0 : Rat) ≤ 3416 / 3425 := by grind
  have hqn : ∀ n : Nat, (0 : Rat) ≤ (3416 / 3425) ^ n := fun n => Rat.pow_nonneg hqpos
  have hq0 : (9973 : Rat) / 10000 ≤ 3416 / 3425 := by grind
  have l1 : (497 : Rat) / 500 ≤ ((9973 : Rat) / 10000) ^ 2 := by grind
  have h1 : (497 : Rat) / 500 ≤ ((3416 : Rat) / 3425) ^ (2 ^ 1) := by
    simpa using pow_chain_lower_pow 0 (by simpa using hqn 1) (by grind) (by simpa using hq0) l1
  have l2 : (247 : Rat) / 250 ≤ ((497 : Rat) / 500) ^ 2 := by grind
  have h2 : (247 : Rat) / 250 ≤ ((3416 : Rat) / 3425) ^ (2 ^ 2) :=
    pow_chain_lower_pow 1 (hqn (2^1)) (by grind) h1 l2
  have l3 : (122 : Rat) / 125 ≤ ((247 : Rat) / 250) ^ 2 := by grind
  have h3 : (122 : Rat) / 125 ≤ ((3416 : Rat) / 3425) ^ (2 ^ 3) :=
    pow_chain_lower_pow 2 (hqn (2^2)) (by grind) h2 l3
  have l4 : (119 : Rat) / 125 ≤ ((122 : Rat) / 125) ^ 2 := by grind
  have h4 : (119 : Rat) / 125 ≤ ((3416 : Rat) / 3425) ^ (2 ^ 4) :=
    pow_chain_lower_pow 3 (hqn (2^3)) (by grind) h3 l4
  have l5 : (453 : Rat) / 500 ≤ ((119 : Rat) / 125) ^ 2 := by grind
  have h5 : (453 : Rat) / 500 ≤ ((3416 : Rat) / 3425) ^ (2 ^ 5) :=
    pow_chain_lower_pow 4 (hqn (2^4)) (by grind) h4 l5
  have l6 : (41 : Rat) / 50 ≤ ((453 : Rat) / 500) ^ 2 := by grind
  have h6 : (41 : Rat) / 50 ≤ ((3416 : Rat) / 3425) ^ (2 ^ 6) :=
    pow_chain_lower_pow 5 (hqn (2^5)) (by grind) h5 l6
  have l7 : (84 : Rat) / 125 ≤ ((41 : Rat) / 50) ^ 2 := by grind
  have h7 : (84 : Rat) / 125 ≤ ((3416 : Rat) / 3425) ^ (2 ^ 7) :=
    pow_chain_lower_pow 6 (hqn (2^6)) (by grind) h6 l7
  have l8 : (451 : Rat) / 1000 ≤ ((84 : Rat) / 125) ^ 2 := by grind
  have h8 : (451 : Rat) / 1000 ≤ ((3416 : Rat) / 3425) ^ (2 ^ 8) :=
    pow_chain_lower_pow 7 (hqn (2^7)) (by grind) h7 l8
  have l9 : (203 : Rat) / 1000 ≤ ((451 : Rat) / 1000) ^ 2 := by grind
  have h9 : (203 : Rat) / 1000 ≤ ((3416 : Rat) / 3425) ^ (2 ^ 9) :=
    pow_chain_lower_pow 8 (hqn (2^8)) (by grind) h8 l9
  have l10 : (41 : Rat) / 1000 ≤ ((203 : Rat) / 1000) ^ 2 := by grind
  have h10 : (41 : Rat) / 1000 ≤ ((3416 : Rat) / 3425) ^ (2 ^ 10) :=
    pow_chain_lower_pow 9 (hqn (2^9)) (by grind) h9 l10
  have hchain : (427 : Rat) / 51200 < ((3416 : Rat) / 3425) ^ (2 ^ 10) := by grind
  have hmul := Rat.mul_lt_mul_of_pos_left hchain (by grind : (0 : Rat) < 25 / 1708)
  have hrhs : (25 : Rat) / 1708 * (427 / 51200) = 1 / 8192 := by grind
  rw [hrhs] at hmul
  exact hmul

end YM.W51_017
