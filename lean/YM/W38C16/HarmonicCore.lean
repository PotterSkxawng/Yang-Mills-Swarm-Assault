import Init

/-!
# YM.W38C16.HarmonicCore

Exact finite harmonic-sum identity for the neutral forced tail cascade
(prior_report §4): with `H_N = sum_{m=1}^N 1/m` and
`H2_N = sum_{m=1}^N 1/m^2`,

  `sum_{m=1}^N (H_N - H_m)/m = (H_N^2 - H2_N)/2`.

This is the exact finite-N identity behind the `(log N)^2` neutral-forcing
divergence frontier.  Pure core Lean (`import Init` only).
-/

namespace YM.W38C16

def sumRat (f : Nat -> Rat) : Nat -> Rat
  | 0 => 0
  | n + 1 => sumRat f n + f n

def H (n : Nat) : Rat := sumRat (fun k => (1 : Rat) / ((k : Rat) + 1)) n

def H2 (n : Nat) : Rat :=
  sumRat (fun k => (1 : Rat) / (((k : Rat) + 1) * ((k : Rat) + 1))) n

/-- Partial sum with fixed top `N` and length `M`. -/
def T (N M : Nat) : Rat :=
  sumRat (fun k => (H N - H (k + 1)) / ((k : Rat) + 1)) M

theorem H_succ (n : Nat) : H (n + 1) = H n + 1 / ((n : Rat) + 1) := rfl

theorem H2_succ (n : Nat) :
    H2 (n + 1) = H2 n + 1 / (((n : Rat) + 1) * ((n : Rat) + 1)) := rfl

theorem T_succ (N M : Nat) :
    T N (M + 1) = T N M + (H N - H (M + 1)) / ((M : Rat) + 1) := rfl

theorem T_zero_N (N : Nat) : T N 0 = 0 := rfl

/-! Need positivity/nonzero of the symbolic denominators `(n : Rat) + 1`. -/
theorem nat_succ_denom_pos : ∀ n : Nat, (0 : Rat) < (n : Rat) + 1
  | 0 => by grind
  | n + 1 => by
      have ih := nat_succ_denom_pos n
      have hcast : ((n + 1 : Nat) : Rat) + 1 = ((n : Rat) + 1) + 1 := by grind
      rw [hcast]
      grind

theorem nat_succ_denom_ne (n : Nat) : ((n : Rat) + 1) ≠ 0 :=
  Rat.ne_of_gt (nat_succ_denom_pos n)

/-- Shifting the top index by one adds `H_M/(N+1)` to the length-`M` partial sum. -/
theorem T_shift (N M : Nat) :
    T (N + 1) M = T N M + H M / ((N : Rat) + 1) := by
  induction M with
  | zero =>
      show (0 : Rat) = 0 + 0 / ((N : Rat) + 1)
      rw [Rat.div_def]
      grind
  | succ M ih =>
      rw [T_succ (N + 1) M, T_succ N M, ih, H_succ M, H_succ N]
      have hNne : ((N : Rat) + 1) ≠ 0 := nat_succ_denom_ne N
      have hMne : ((M : Rat) + 1) ≠ 0 := nat_succ_denom_ne M
      grind

/-- Sum appearing in the neutral forced cascade: `Σ_{m=1}^N (H_N - H_m)/m`. -/
def S (N : Nat) : Rat := T N N

theorem S_succ (N : Nat) : S (N + 1) = S N + H N / ((N : Rat) + 1) := by
  unfold S
  rw [T_succ (N + 1) N]
  have hz : H (N + 1) - H (N + 1) = 0 := by grind
  rw [hz, Rat.div_def, Rat.zero_mul, Rat.add_zero]
  rw [T_shift N N]

/-- Exact finite harmonic identity: `2 S_N = H_N^2 - H2_N`. -/
theorem harmonic_forced_identity : ∀ N : Nat, 2 * S N = H N ^ 2 - H2 N
  | 0 => by
      show (2 : Rat) * 0 = 0 ^ 2 - 0
      grind
  | N + 1 => by
      rw [S_succ N]
      have ih := harmonic_forced_identity N
      rw [H_succ N, H2_succ N]
      have hdist :
          2 * (S N + H N / ((N : Rat) + 1))
            = 2 * S N + 2 * (H N / ((N : Rat) + 1)) := by grind
      rw [hdist, ih]
      have hNne : ((N : Rat) + 1) ≠ 0 := nat_succ_denom_ne N
      grind

/-- Ratio form matching prior_report §4: `S_N = (H_N^2 - H2_N)/2`. -/
theorem harmonic_forced_identity_div (N : Nat) :
    S N = (H N ^ 2 - H2 N) / 2 := by
  have h := harmonic_forced_identity N
  rw [Rat.div_def]
  grind

end YM.W38C16
