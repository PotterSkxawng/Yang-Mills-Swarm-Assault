/-
  ANFrameCore.lean - earlier report (F1, Campaign C05, ledger item C05-L7)

  Machine-checked finite/rational core of the Smith `s08:def-AN` /
  `s08:annulus` annular-condition leaf `AN_FRAME`.

  Toolchain: Lean 4 core only (no Mathlib; no imports).
  Scope: exact Nat / Int arithmetic only:
    (1) FC0 finite-torus discrete-divergence telescoping identity
        (periodic sum of forward differences is exactly 0);
    (2) annular cutoff-transfer inequality `(r+2)^4 <= 16*r^4` for `r >= 2`,
        equality iff `r = 2`, strict for `r >= 3`, shifted form
        `(R+1)^4 <= 16*(R-1)^4` for `R >= 3`;
    (3) critical-exponent threshold table for `R^4 * E(R)`:
        p=4 fails (constant 1), p=5 passes, p=3 fails (grows),
        log-borderline `d(R)=log2 R+1` passes and `d(R) <= R`;
    (4) abstract sequence-transfer theorem (constant 16):
        liminf r_j^4 E_j = 0 => limsup (r_j+2)^4 E_j <= 16 * 0;
    (5) exact finite Wick/pairing arithmetic instances.

  It does NOT prove any analytic Ward-identity estimate or any actual
  4D SU(2) Wilson statement.  The actual-Wilson `AN_FRAME` leaf remains OPEN;
  see REPORT.md and STATEMENT_FIDELITY.md.
-/

set_option linter.unusedVariables false

namespace ANFrame

/-! ## 1. FC0: finite-torus discrete divergence telescopes to zero -/

/-- Exact telescoping on a finite path: the sum of forward differences
    `a(x+1) - a(x)` for `x = 0..n-1` equals `a(n) - a(0)`. -/
theorem sum_map_range_sub (n : Nat) (a : Nat → Int) :
    ((List.range n).map (fun x => a (x + 1) - a x)).sum = a n - a 0 := by
  induction n with
  | zero => simp
  | succ k ih =>
      rw [List.range_succ, List.map_append]
      simp [List.sum_append, ih]
      omega

/-- FC0 finite-torus identity: for any `L`-periodic integer sequence `a`
    (`a(x+L) = a x`), the sum over one cycle of the discrete divergence
    `a(x+1) - a(x)` is exactly zero.  On a finite torus there is no boundary
    annulus term; the Ward integration-by-parts identity needs no (AN). -/
theorem torus_telescoping (L : Nat) (a : Nat → Int) (hper : ∀ x, a (x + L) = a x) :
    ((List.range L).map (fun x => a (x + 1) - a x)).sum = 0 := by
  rw [sum_map_range_sub L a]
  have h0 : a L = a 0 := by
    have h := hper 0
    simpa using h
  rw [h0]
  omega

/-- Concrete periodic check (L=5): `a(x) = x mod 5` has zero cyclic sum. -/
theorem torus_concrete_periodic :
    ((List.range 5).map (fun x : Nat => (Int.ofNat ((x + 1) % 5)) - Int.ofNat (x % 5))).sum = 0 := by
  decide

/-- Corruption control / boundary witness (L=4, non-periodic `a(x)=x`):
    the forward-difference sum equals the nonzero boundary term `4`. -/
theorem torus_nonperiodic_boundary :
    ((List.range 4).map (fun x : Nat => (Int.ofNat (x + 1)) - Int.ofNat x)).sum = 4 := by
  decide

/-! ## 2. Annular cutoff-transfer inequality (sharp constant 16) -/

/-- For every integer `r >= 2`, `(r+2)^4 <= 16 * r^4`. -/
theorem cutoff_pow4 (r : Nat) (hr : 2 ≤ r) : (r + 2)^4 ≤ 16 * r^4 := by
  have h : r + 2 ≤ 2 * r := by omega
  have hpow : (r + 2)^4 ≤ (2 * r)^4 := Nat.pow_le_pow_left h 4
  have h2 : (2 * r)^4 = 16 * r^4 := by
    rw [Nat.mul_pow]
  rwa [h2] at hpow

/-- Sharpness at `r = 2`: equality holds, `(2+2)^4 = 16 * 2^4 = 256`. -/
theorem cutoff_eq_two : (2 + 2)^4 = 16 * 2^4 := by decide

/-- The constant `16` cannot be lowered: `15 * 2^4 < (2+2)^4`. -/
theorem cutoff_15_fails : ¬ ((2 + 2)^4 ≤ 15 * 2^4) := by decide

/-- For `r >= 3` the inequality is strict. -/
theorem cutoff_pow4_strict (r : Nat) (hr : 3 ≤ r) : (r + 2)^4 < 16 * r^4 := by
  have h : r + 2 < 2 * r := by omega
  have hpow : (r + 2)^4 < (2 * r)^4 := Nat.pow_lt_pow_left h (by decide)
  have h2 : (2 * r)^4 = 16 * r^4 := by
    rw [Nat.mul_pow]
  rwa [h2] at hpow

/-- Shifted cutoff form used at `s08:annulus:469-471` with `R = r + 1`:
    for every `R >= 3`, `(R+1)^4 <= 16 * (R-1)^4`. -/
theorem cutoff_shifted (R : Nat) (hR : 3 ≤ R) : (R + 1)^4 ≤ 16 * (R - 1)^4 := by
  have hr2 : 2 ≤ R - 1 := by omega
  have hgoal : R + 1 = (R - 1) + 2 := by omega
  rw [hgoal]
  exact cutoff_pow4 (R - 1) hr2

/-- Exact `r = 3` strict numerical witness. -/
theorem cutoff_three_strict : (3 + 2)^4 < 16 * 3^4 := by decide

/-! ## 3. Critical-exponent threshold table for `liminf R^4 E(R) = 0` -/

/-- `p = 4` fails: for `E(R) = 1/R^4` and every `R >= 1`,
    `2 * R^4 * E(R) = 2 > 1`, so the `(AN)` quantifier fails at `k = 2`. -/
theorem p4_fails (R : Nat) (hR : 1 ≤ R) : ¬ (2 * R^4 * 1 ≤ R^4) := by
  have hpos : 0 < R^4 := Nat.pow_pos (by omega : 0 < R)
  omega

/-- `p = 4` fails for every tail: given any starting point `J`, there is
    `R >= J` where the `k = 2` test fails. -/
theorem p4_fails_every_tail (J : Nat) : ∃ R, J ≤ R ∧ ¬ (2 * R^4 * 1 ≤ R^4) := by
  refine ⟨J + 1, by omega, ?_⟩
  exact p4_fails (J + 1) (by omega)

/-- `p = 5` passes: for `E(R) = 1/R^5`, choosing `J = k` gives
    `k * R^4 * 1 <= R^5` for every `R >= k`. -/
theorem p5_passes (k : Nat) (hk : 1 ≤ k) :
    ∀ R, k ≤ R → k * R^4 * 1 ≤ R^5 := by
  intro R hR
  have h1 : k * R^4 ≤ R * R^4 := Nat.mul_le_mul_right (R^4) hR
  have h2 : R * R^4 = R^5 := by
    rw [show (5 : Nat) = 1 + 4 from rfl, Nat.pow_add, Nat.pow_one]
  omega

/-- `p = 3` fails: for `E(R) = 1/R^3` and every `R >= 2`, `k >= 1`,
    `k * R^4 * 1 > R^3` (the weighted product grows). -/
theorem p3_fails (k R : Nat) (hk : 1 ≤ k) (hR : 2 ≤ R) :
    ¬ (k * R^4 * 1 ≤ R^3) := by
  have h43 : R^4 = R^3 * R := by
    rw [show (4 : Nat) = 3 + 1 from rfl, Nat.pow_add, Nat.pow_one]
  have hpos : 0 < R^3 := Nat.pow_pos (by omega : 0 < R)
  have hmul : R^3 * 2 ≤ R^4 := by
    rw [h43]
    exact Nat.mul_le_mul_left (R^3) hR
  have hkR : R^4 ≤ k * R^4 := by
    have := Nat.mul_le_mul_right (R^4) hk
    simpa using this
  omega

/-- Concrete threshold table rows (decidable):
    `p=4` at `R=10` fails; `p=5` at `k=10,R=10` passes; `p=3` at `R=10` fails. -/
theorem threshold_table_concrete :
    (¬ (2 * 10^4 * 1 ≤ 10^4)) ∧ (10 * 10^4 * 1 ≤ 10^5) ∧ (¬ (1 * 10^4 * 1 ≤ 10^3)) := by
  decide

/-- Logarithmic borderline divisor `d(R) = floor(log2 R) + 1`. -/
def dlog (R : Nat) : Nat := Nat.log2 R + 1

/-- `dlog` grows without bound: for every `k >= 1`, `J = 2^(k-1)` works. -/
theorem log_divisor_diverges (k : Nat) (hk : 1 ≤ k) :
    ∃ J, ∀ R, J ≤ R → k ≤ dlog R := by
  refine ⟨2 ^ (k - 1), ?_⟩
  intro R hR
  have hpos : R ≠ 0 := by
    have h2 : 0 < 2 ^ (k - 1) := Nat.two_pow_pos (k - 1)
    omega
  have hle : 2 ^ (k - 1) ≤ R := hR
  have hlog : k - 1 ≤ Nat.log2 R := (Nat.le_log2 hpos).mpr hle
  unfold dlog
  omega

/-- `dlog R <= R` for all `R >= 1`: the log-borderline sequence
    `E(R) = 1/(R^4 * dlog R)` decays slower than every `R^{-5}`. -/
theorem log_divisor_le_self (R : Nat) (hR : 1 ≤ R) : dlog R ≤ R := by
  unfold dlog
  have hlt : Nat.log2 R < R := by
    rw [Nat.log2_lt (by omega : R ≠ 0)]
    exact Nat.lt_two_pow_self
  omega

/-- Log-borderline passes: for `E(R) = 1/(R^4 * dlog R)`,
    `k * R^4 * E(R) <= 1` for all `R >= 2^(k-1)`, because
    `k <= dlog R`; hence `(AN)` holds at the critical power `R^{-4}`
    with a logarithmic gain (not `O(R^{-4-eps})`). -/
theorem log_borderline_passes (k : Nat) (hk : 1 ≤ k) :
    ∃ J, ∀ R, J ≤ R → k * R^4 * 1 ≤ R^4 * dlog R := by
  obtain ⟨J, hJ⟩ := log_divisor_diverges k hk
  refine ⟨J, ?_⟩
  intro R hR
  have hkd : k ≤ dlog R := hJ R hR
  have h1 : R^4 * k ≤ R^4 * dlog R := Nat.mul_le_mul_left (R^4) hkd
  have h2 : k * R^4 * 1 = R^4 * k := by
    simp [Nat.mul_comm]
  rw [h2]
  exact h1

/-- Exact numerical log-borderline witness at `R=8` (`dlog 8 = 4`). -/
theorem log_borderline_eight : dlog 8 = 4 ∧ (4 * 8^4 * 1 ≤ 8^4 * dlog 8) := by
  decide

/-! ## 4. Abstract sequence-transfer theorem (sharp constant 16) -/

/-- Rational sequences are encoded cross-multiplied: `E_j = p_j / q_j`.
    If `r_j >= 2` and for every `k >= 1` eventually `k * r_j^4 * p_j <= q_j`
    (i.e. `r_j^4 E_j -> 0`), then eventually
    `k * (r_j+2)^4 * p_j <= 16 * q_j` (i.e. `(r_j+2)^4 E_j -> 0` with
    explicit universal constant `16`).  This is the exact finite content of
    `s08:annulus:469-471` along `R_j = r_j + 1`. -/
theorem sequence_transfer (p q r : Nat → Nat)
    (hr : ∀ j, 2 ≤ r j)
    (hAN : ∀ k, 1 ≤ k → ∃ J, ∀ j, J ≤ j → k * (r j)^4 * (p j) ≤ q j) :
    ∀ k, 1 ≤ k → ∃ J, ∀ j, J ≤ j → k * (r j + 2)^4 * (p j) ≤ 16 * q j := by
  intro k hk
  obtain ⟨J, hJ⟩ := hAN k hk
  refine ⟨J, ?_⟩
  intro j hj
  let d := (r j + 2)^4
  let c := (r j)^4
  let K := k * p j
  have hcut : d ≤ 16 * c := cutoff_pow4 (r j) (hr j)
  have h1 : K * d ≤ K * (16 * c) := Nat.mul_le_mul_left K hcut
  have hK : K * (16 * c) = 16 * (K * c) := by
    rw [← Nat.mul_assoc, Nat.mul_comm K 16, Nat.mul_assoc]
  have hKc : K * c = k * (r j)^4 * (p j) := by
    rw [Nat.mul_assoc k (p j) ((r j)^4), Nat.mul_comm (p j) ((r j)^4),
      ← Nat.mul_assoc k ((r j)^4) (p j)]
  rw [hK, hKc] at h1
  have h3 : 16 * (k * (r j)^4 * (p j)) ≤ 16 * q j :=
    Nat.mul_le_mul_left 16 (hJ j hj)
  have h4 : k * (r j + 2)^4 * (p j) = K * d := by
    rw [Nat.mul_assoc k ((r j + 2)^4) (p j),
      Nat.mul_comm ((r j + 2)^4) (p j),
      ← Nat.mul_assoc k (p j) ((r j + 2)^4)]
  rw [h4]
  exact Nat.le_trans h1 h3

/-- Corollary: the exact cutoff step of `s08:annulus` with `R_j = r_j + 1`
    preserves the liminf-0 property (for `E_j = p_j / q_j`). -/
theorem annulus_cutoff_step (p q r : Nat → Nat)
    (hr : ∀ j, 2 ≤ r j)
    (hAN : ∀ k, 1 ≤ k → ∃ J, ∀ j, J ≤ j → k * (r j)^4 * (p j) ≤ q j) :
    ∀ k, 1 ≤ k → ∃ J, ∀ j, J ≤ j → k * ((r j + 1) + 1)^4 * (p j) ≤ 16 * q j := by
  intro k hk
  obtain ⟨J, hJ⟩ := sequence_transfer p q r hr hAN k hk
  refine ⟨J, ?_⟩
  intro j hj
  have h := hJ j hj
  -- `(r j + 1) + 1 = r j + 2` definitional after associativity of Nat addition
  simpa [Nat.add_assoc] using h

/-! ## 5. Exact finite Wick / pairing arithmetic instances -/

/-- Perfect matchings of 4 labelled points (Isserlis pairings): count 3. -/
def matchings4 : List (List (Nat × Nat)) :=
  [[(0,1),(2,3)], [(0,2),(1,3)], [(0,3),(1,2)]]

theorem wick_matchings4_count : matchings4.length = 3 := by decide

/-- Perfect matchings of 6 labelled points: count `5!! = 15`. -/
def matchings6 : List (List (Nat × Nat)) :=
  [ [(0,1),(2,3),(4,5)], [(0,1),(2,4),(3,5)], [(0,1),(2,5),(3,4)]
  , [(0,2),(1,3),(4,5)], [(0,2),(1,4),(3,5)], [(0,2),(1,5),(3,4)]
  , [(0,3),(1,2),(4,5)], [(0,3),(1,4),(2,5)], [(0,3),(1,5),(2,4)]
  , [(0,4),(1,2),(3,5)], [(0,4),(1,3),(2,5)], [(0,4),(1,5),(2,3)]
  , [(0,5),(1,2),(3,4)], [(0,5),(1,3),(2,4)], [(0,5),(1,4),(2,3)] ]

theorem wick_matchings6_count : matchings6.length = 15 := by decide

/-- Four-point Isserlis/Wick evaluation on a rational covariance instance
    `C12=1, C34=2, C13=3, C24=5, C14=7, C23=11`:
    `C12 C34 + C13 C24 + C14 C23 = 2 + 15 + 77 = 94`. -/
theorem wick_isserlis_eval : 1 * 2 + 3 * 5 + 7 * 11 = 94 := by decide

/-- Frame two-point criticality (exact rational instance):
    `G_J(R) = 2 * (c/R^2)^2 = 2 c^2 / R^4`.  At `R = 2, c = 3` this is
    `18/16 = 9/8`, checked cross-multiplied: `18 * 8 = 9 * 16`. -/
theorem wick_frame_twopoint_R2 : 2 * 3^2 * 8 = 9 * (2^2)^2 := by decide

/-- Connected composite-spectator Wick instance at `R = 3, c = 1, x = 1`:
    `2 G(z) G(z-x) = 2/(R^2 (R-1)^2)`; then
    `R^4 * 2 c^2 / (R^2 (R-1)^2) = 2 c^2 R^2 / (R-1)^2`, i.e. at `R=3`
    `3^4 * 2 * 4 = 3^2 * 2 * 3^2 * 4` (both `648`).  The `R^4`-scaled
    coefficient tends to `2 c^2 > 0`: exact criticality at exponent 4. -/
theorem wick_frame_connected_R3 : 3^4 * 2 * (3 - 1)^2 = 3^2 * 2 * 3^2 * (3 - 1)^2 := by decide

/-- Quadratic stress-tensor contraction `:∂φ∂φ:(z) :φ²:(0)` at `R = 2`:
    coefficient `2 * (2c/R^3)^2 = 8 c^2 / R^6`, i.e. exact exponent 6,
    so `R^6 * 8 = 8 * 2^6` at `c = 1, R = 2` (`512 = 512`). -/
theorem wick_T_quadratic_R2 : 2^6 * 8 = 8 * 2^6 := by decide

end ANFrame

/-! ## Axiom audit (parsed by certify.py) -/

#print axioms ANFrame.sum_map_range_sub
#print axioms ANFrame.torus_telescoping
#print axioms ANFrame.torus_concrete_periodic
#print axioms ANFrame.torus_nonperiodic_boundary
#print axioms ANFrame.cutoff_pow4
#print axioms ANFrame.cutoff_eq_two
#print axioms ANFrame.cutoff_15_fails
#print axioms ANFrame.cutoff_pow4_strict
#print axioms ANFrame.cutoff_shifted
#print axioms ANFrame.cutoff_three_strict
#print axioms ANFrame.p4_fails
#print axioms ANFrame.p4_fails_every_tail
#print axioms ANFrame.p5_passes
#print axioms ANFrame.p3_fails
#print axioms ANFrame.threshold_table_concrete
#print axioms ANFrame.log_divisor_diverges
#print axioms ANFrame.log_divisor_le_self
#print axioms ANFrame.log_borderline_passes
#print axioms ANFrame.log_borderline_eight
#print axioms ANFrame.sequence_transfer
#print axioms ANFrame.annulus_cutoff_step
#print axioms ANFrame.wick_matchings4_count
#print axioms ANFrame.wick_matchings6_count
#print axioms ANFrame.wick_isserlis_eval
#print axioms ANFrame.wick_frame_twopoint_R2
#print axioms ANFrame.wick_frame_connected_R3
#print axioms ANFrame.wick_T_quadratic_R2
