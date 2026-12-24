import Init
import Init.Omega

/-!
# report-277 F1 kernel-checked core for Campaign C14

Self-contained Lean 4 core (Init + Init.Omega only; no Mathlib, no sorry, no
custom axioms, no `native_decide`). It formalizes the strongest rational /
finite / algebraic core of the report-C19 -> report-C14 chain:

1. `sigma(w,d;kappa,theta)` and `sigma_worst` threshold algebra in scaled
   integer form (common denominator B>0 for rational kappa,theta):
   `sigma < 2` iff `w+theta>5` and `m+theta>4+kappa`.
2. Minimal integer subtraction cutoff `mMin B K = K/B + 5 = floor(4+kappa)+1`
   is the least m with `4B+K < mB`; at that cutoff the worst margin is exactly
   `B + (K % B)`, i.e. `sigma = 1 + frac(kappa) in [1,2)`.
3. Fixed subtraction `m=5` has margin `sigma = 1 + kappa` and `sigma<2` iff
   `kappa<1`.
4. Exact finite geometric sums: `(q-1)*psum q n + 1 = q^n` for q>=1.
5. Cap-1 obstruction finite lower bound: for any losses `e_j>=1`, log-like
   factors `b_j>=1`, `q^(N-1) <= sum_{j<N} q^(N-1-j) e_j b_j`; in particular
   the cap-1 weighted sum is `>= 1` for every N, so it cannot decay to zero.
6. Weighted pointwise domination atom bound and finite floor criterion.
7. Finite-volume block plaquette-count arithmetic `24(n+1)^4 <= 384 n^4`
   (n>=1) and exponent `2*(384 n^4)=768 n^4`.
8. Exact rational seed constants (`1708/25 * 2/137 = 3416/3425`, etc.).

Scope: finite/rational/algebraic core only. No actual 4D SU(2) Wilson input
(`(I1)`, extended OPE/subtraction, density floor, `(I2)`, `E`, Ward/F3,
reconstruction, mass gap) is proved or asserted here; all remain OPEN.
-/

namespace W39277

/-! ## 1. Max and scaled channel exponent algebra -/

/-- Linear-order maximum on Int (avoids importing Mathlib's `max` lemmas). -/
def imax (a b : Int) : Int := if a ≤ b then b else a

theorem imax_eq_right {a b : Int} (h : a ≤ b) : imax a b = b := by
  simp [imax, h]

theorem imax_lt_iff (a b c : Int) : imax a b < c ↔ a < c ∧ b < c := by
  unfold imax
  by_cases h : a ≤ b
  · rw [if_pos h]
    constructor
    · intro hb
      exact ⟨by omega, hb⟩
    · intro hcon
      exact hcon.2
  · rw [if_neg h]
    constructor
    · intro ha
      exact ⟨ha, by omega⟩
    · intro hcon
      exact hcon.1

/-- Scaled channel exponent `sigma(w,d;kappa,theta)` with `kappa=K/B`,
`theta=T/B` (`B>0`). Result is scaled by `B`. -/
def sigmaScaled (B w d K T : Int) : Int :=
  imax (7 * B - w * B - T) (7 * B - d * B + K - T)

/-- Scaled worst retained channel `d = m+1` after removing all `d <= m`. -/
def sigmaWorstScaled (B w m K T : Int) : Int :=
  imax (7 * B - w * B - T) (6 * B - m * B + K - T)

/-- Exact threshold equivalence for one channel (report-311 Thm 3A/3B). -/
theorem sigmaScaled_lt_two_iff (B w d K T : Int) (hB : 0 < B) :
    sigmaScaled B w d K T < 2 * B ↔ (5 * B < w * B + T ∧ 5 * B + K < d * B + T) := by
  unfold sigmaScaled
  rw [imax_lt_iff]
  constructor
  · intro h
    exact ⟨by omega, by omega⟩
  · intro h
    exact ⟨by omega, by omega⟩

/-- Exact threshold equivalence after subtraction of all channels `d <= m`
(report-311 Thm 3B): `sigma_worst < 2` iff `w+theta>5` and `m+theta>4+kappa`. -/
theorem sigmaWorst_lt_two_iff (B w m K T : Int) (hB : 0 < B) :
    sigmaWorstScaled B w m K T < 2 * B ↔
      (5 * B < w * B + T ∧ 4 * B + K < m * B + T) := by
  unfold sigmaWorstScaled
  rw [imax_lt_iff]
  constructor
  · intro h
    exact ⟨by omega, by omega⟩
  · intro h
    exact ⟨by omega, by omega⟩

/-- At `w=7, theta=0`, fixed subtraction `m=5` leaves margin `1+kappa`
(scaled `B+K`). -/
theorem fixed_m5_margin (B K : Int) (hB : 0 < B) (hK : 0 ≤ K) :
    sigmaWorstScaled B 7 5 K 0 = B + K := by
  unfold sigmaWorstScaled
  have h1 : (7 * B - 7 * B - 0 : Int) = 0 := by omega
  have h2 : (6 * B - 5 * B + K - 0 : Int) = B + K := by omega
  rw [h1, h2]
  exact imax_eq_right (by omega)

/-- Fixed `m=5` passes `sigma<2` iff `kappa<1` (scaled `K<B`). -/
theorem fixed_m5_lt_two_iff (B K : Int) (hB : 0 < B) :
    sigmaWorstScaled B 7 5 K 0 < 2 * B ↔ K < B := by
  rw [sigmaWorst_lt_two_iff B 7 5 K 0 hB]
  constructor
  · intro h
    omega
  · intro h
    constructor <;> omega

/-- Minimal adaptive integer subtraction cutoff `m_min = floor(kappa)+5`,
for rational `kappa=K/B >= 0`. -/
def mMin (B K : Nat) : Nat := K / B + 5

/-- Exact minimality: `mMin B K` is the least natural `m` with
`4B + K < m B`. -/
theorem mMin_is_min (B K : Nat) (hB : 0 < B) :
    (4 * B + K < (mMin B K) * B) ∧
      (∀ m : Nat, 4 * B + K < m * B → mMin B K ≤ m) := by
  have hmod : K % B < B := Nat.mod_lt K hB
  have hdiv : B * (K / B) + K % B = K := Nat.div_add_mod K B
  constructor
  · unfold mMin
    have hmul : (K / B + 5) * B = B * (K / B) + 5 * B := by
      rw [Nat.add_mul, Nat.mul_comm (K / B) B]
    rw [hmul]
    omega
  · intro m hm
    unfold mMin
    by_cases hlt : m < K / B + 5
    · exfalso
      have hmle : m ≤ K / B + 4 := by omega
      have hmul : m * B ≤ (K / B + 4) * B := Nat.mul_le_mul_right B hmle
      have heq : (K / B + 4) * B = B * (K / B) + 4 * B := by
        rw [Nat.add_mul, Nat.mul_comm (K / B) B]
      have hbase : B * (K / B) ≤ K := by omega
      omega
    · omega

/-- Adaptive margin at the minimal cutoff: `sigma = 1 + frac(kappa)`,
scaled value `B + (K % B)` (in `[B,2B)`). -/
theorem adaptive_margin (B K : Nat) (hB : 0 < B) :
    sigmaWorstScaled (B : Int) 7 ((mMin B K : Nat) : Int) (K : Int) 0 =
      (B : Int) + ((K % B : Nat) : Int) := by
  have hmod : K % B < B := Nat.mod_lt K hB
  have hdivNat : B * (K / B) + K % B = K := Nat.div_add_mod K B
  have hdivInt : (B : Int) * (((K / B : Nat)) : Int) + (((K % B : Nat)) : Int) = (K : Int) := by
    have hc := congrArg (fun n : Nat => (n : Int)) hdivNat
    simpa using hc
  unfold sigmaWorstScaled mMin
  have h1 : (7 * (B : Int) - 7 * (B : Int) - 0 : Int) = 0 := by omega
  have h2 : (6 * (B : Int) - (((K / B + 5 : Nat)) : Int) * (B : Int) + (K : Int) - 0 : Int)
      = (B : Int) + (((K % B : Nat)) : Int) := by
    have hcast : (((K / B + 5 : Nat)) : Int) = (((K / B : Nat)) : Int) + 5 := by simp
    rw [hcast]
    have hdist : ((((K / B : Nat)) : Int) + 5) * (B : Int) =
        (B : Int) * (((K / B : Nat)) : Int) + 5 * (B : Int) := by
      rw [Int.add_mul, Int.mul_comm (((K / B : Nat)) : Int) (B : Int)]
    rw [hdist]
    omega
  rw [h1, h2]
  have hnonneg : (0 : Int) ≤ (B : Int) + (((K % B : Nat)) : Int) := by
    have hBInt : (0 : Int) < (B : Int) := by exact_mod_cast hB
    have hmodInt : (0 : Int) ≤ (((K % B : Nat)) : Int) := by exact_mod_cast Nat.zero_le (K % B)
    omega
  exact imax_eq_right hnonneg

/-! ## 2. Exact finite geometric sums and cap-1 lower bound -/

/-- `psum q n = sum_{j=0}^{n-1} q^j` (reversed recurrence). -/
def psum (q : Nat) : Nat → Nat
  | 0 => 0
  | n + 1 => q * psum q n + 1

theorem psum_succ (q n : Nat) : psum q (n + 1) = q * psum q n + 1 := rfl

/-- Exact finite geometric identity `(q-1) * sum_{j<n} q^j + 1 = q^n`. -/
theorem geom_identity (q n : Nat) (hq : 1 ≤ q) :
    (q - 1) * psum q n + 1 = q ^ n := by
  induction n with
  | zero => simp [psum]
  | succ n ih =>
      rw [psum_succ]
      have hstep : (q - 1) * (q * psum q n + 1) + 1 =
          q * ((q - 1) * psum q n + 1) := by
        rw [Nat.mul_add, Nat.mul_one]
        rw [Nat.add_assoc, Nat.sub_add_cancel hq]
        rw [Nat.mul_add, Nat.mul_one]
        rw [Nat.mul_left_comm (q - 1) q (psum q n)]
      rw [hstep, ih, Nat.pow_succ, Nat.mul_comm q (q ^ n)]

/-- Weighted reversed geometric sum
`wsum q e b N = sum_{j=0}^{N-1} q^{N-1-j} * e j * b j`. -/
def wsum (q : Nat) (e b : Nat → Nat) : Nat → Nat
  | 0 => 0
  | n + 1 => q * wsum q e b n + e n * b n

/-- Cap-1 obstruction finite core: if every loss `e_j>=1` and every
log-like factor `b_j>=1`, the scaled weighted sum is at least `q^{N-1}`;
dividing by `q^{N-1}` gives unweighted sum `>= 1` for every `N>=1`. -/
theorem wsum_lower_pow (q : Nat) (e b : Nat → Nat)
    (he : ∀ j, 1 ≤ e j) (hb : ∀ j, 1 ≤ b j) :
    ∀ N : Nat, 1 ≤ N → q ^ (N - 1) ≤ wsum q e b N := by
  intro N
  induction N with
  | zero => intro h; omega
  | succ n ih =>
      intro _
      have hN : n + 1 - 1 = n := by omega
      rw [hN]
      by_cases hn : n = 0
      · subst n
        have h0 : 1 ≤ e 0 * b 0 := Nat.mul_le_mul (he 0) (hb 0)
        simp [wsum]
        exact h0
      · have hn1 : 1 ≤ n := by omega
        have ih' := ih hn1
        have hpow : q ^ n = q * q ^ (n - 1) := by
          have hsucc : n - 1 + 1 = n := by omega
          calc
            q ^ n = q ^ (n - 1 + 1) := by rw [hsucc]
            _ = q * q ^ (n - 1) := by rw [Nat.pow_succ, Nat.mul_comm]
        rw [hpow]
        show q * q ^ (n - 1) ≤ q * wsum q e b n + e n * b n
        have h1 : q * q ^ (n - 1) ≤ q * wsum q e b n := Nat.mul_le_mul_left q ih'
        have h2 : q * wsum q e b n ≤ q * wsum q e b n + e n * b n :=
          Nat.le_add_right _ _
        exact Nat.le_trans h1 h2

/-! ## 3. Weighted pointwise domination and floor criterion -/

/-- Atom bound for weighted conditional expectation: on a G-atom with mass
`pA`, `wA` times the unnormalised conditional expectation `SA` is bounded by
`C pA * L1` whenever `wA <= C pA` and `SA <= L1`. -/
theorem wpd_atom_bound (wA C pA SA L1 : Nat)
    (hw : wA ≤ C * pA) (hSA : SA ≤ L1) :
    wA * SA ≤ C * pA * L1 := by
  have h1 : wA * SA ≤ (C * pA) * SA := Nat.mul_le_mul_right SA hw
  have h2 : (C * pA) * SA ≤ (C * pA) * L1 := Nat.mul_le_mul_left (C * pA) hSA
  exact Nat.le_trans h1 h2

/-- Finite floor criterion: an admissible weight `w >= f` with constant `C`
exists at an atom iff `f <= C p`. -/
theorem floor_criterion_atom (f C p : Nat) :
    (∃ w : Nat, f ≤ w ∧ w ≤ C * p) ↔ f ≤ C * p := by
  constructor
  · intro h
    cases h with
    | intro w hw => exact Nat.le_trans hw.1 hw.2
  · intro h
    exact ⟨f, Nat.le_refl f, h⟩

/-! ## 4. Finite-volume plaquette-count arithmetic -/

/-- For a 4D block of `n^4` sites (`n>=1`), `24(n+1)^4 <= 384 n^4`
(so `N_P <= 24(n'+1)^4 <= 384 n'^4`). -/
theorem plaquette_count_arith (n : Nat) (hn : 1 ≤ n) :
    24 * (n + 1) ^ 4 ≤ 384 * n ^ 4 := by
  have hle : n + 1 ≤ 2 * n := by omega
  have hpow : (n + 1) ^ 4 ≤ (2 * n) ^ 4 := Nat.pow_le_pow_left hle 4
  have hmulpow : (2 * n) ^ 4 = 16 * n ^ 4 := by
    rw [Nat.mul_pow]
  calc
    24 * (n + 1) ^ 4 ≤ 24 * (2 * n) ^ 4 := Nat.mul_le_mul_left 24 hpow
    _ = 24 * (16 * n ^ 4) := by rw [hmulpow]
    _ = 384 * n ^ 4 := by
      rw [← Nat.mul_assoc]

/-- Density exponent arithmetic `2*(384 n^4) = 768 n^4`, matching
`rho_B >= exp(-2 beta N_P) >= exp(-768 beta n^4)`. -/
theorem density_exponent_arith (n : Nat) :
    2 * (384 * n ^ 4) = 768 * n ^ 4 := by
  rw [← Nat.mul_assoc]

/-! ## 5. Exact rational seed constants (cross-multiplied Nat form) -/

theorem seed_product : 1708 * 2 * 3425 = 3416 * (25 * 137) := by decide

theorem seed_sum : (3 + 1) * 137 = 2 * 274 := by decide

theorem seed_gap : 3425 - 3416 = 9 := by decide

#print axioms imax_eq_right
#print axioms imax_lt_iff
#print axioms sigmaScaled_lt_two_iff
#print axioms sigmaWorst_lt_two_iff
#print axioms fixed_m5_margin
#print axioms fixed_m5_lt_two_iff
#print axioms mMin_is_min
#print axioms adaptive_margin
#print axioms geom_identity
#print axioms wsum_lower_pow
#print axioms wpd_atom_bound
#print axioms floor_criterion_atom
#print axioms plaquette_count_arith
#print axioms density_exponent_arith
#print axioms seed_product
#print axioms seed_sum
#print axioms seed_gap

end W39277
