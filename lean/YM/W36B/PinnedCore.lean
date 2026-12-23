import Init

/-!
# YM.report.PinnedCore - rational pinned-box implications (core Lean)

Self-contained Lean 4 core formalization (imports only `Init`; no Mathlib,
no `sorry`, no `axiom`, no `native_decide`) of the pinned-box quantifier
core behind `lean/YM/report/PinnedBox.lean` and the pinned-box implication
chain of `research/PRINCIPAL_COUNTEREXAMPLES.md` Proposition 1.1 / 1.2.

The physical quantities are kept abstract as rational-valued functions:
`X p N T` is the one-box pressure datum at tuning index `p`, inverse
spacing `N`, and time `T`, and `D p N T` is the Smith defect.  The pinned
schedule is the rational ceiling `T_N = ceil (N s)` (`sideIndex`).

Main results:
* `le_sideIndex`, `sideIndex_lt_add_one`: exact rational ceiling bounds;
* `pinnedBound_of_bTun`, `bPrimeAlong_of_pinned`, `bTun_iff_pinned`:
  moving-box `(B_tun)` <-> pinned-box `(B°)` along `T_N = ceil(N s)`,
  with explicit margin `u^8/64 < 1/8192` at `s = 16 t0` (`u = 32/63`);
* `pinnedB_smithDefect`: pinned `(B°)` at any fixed `s > 0` plus the
  mixed-aspect comparison (MAC) input implies the Smith defect bound
  `D(2 T_N) <= 2/137` eventually;
* `bTun_smithDefect`: moving-box `(B_tun)` implies a fixed pinned scale `s`
  with the same Smith defect bound at `2 ceil(N s)` for all large `p, N`.

Verification-protocol attribution (no external statements reused here):
Shoal, `shoal/yang-mills-mass-gap`, <https://shoal.club/shoal/yang-mills-mass-gap>,
issues #8 (V-2) and #11 (V-5); OpenAI October 2026 Yang-Mills Lean package,
`yang-mills-group/YM` at commit `319ecd5274241200b27bb5b143a59133fd670ea6`;
L. Alpöge and E. Sussman, `Yang--Mills-LLM-experiment`
<https://github.com/ethanwsussman/Yang--Mills-LLM-experiment> (cited only; no
files copied).
-/

namespace YM.W36B

/-! ## Rational ceiling schedule and exact constants -/

/-- Pinned integer cubic-box schedule `T_N = ceil (N s)`. -/
def sideIndex (s : Rat) (N : Nat) : Nat := (((N : Rat) * s).ceil).toNat

/-- The margin base `u = 32/63` of v4 Theorem 13(a). -/
def u : Rat := 32 / 63

/-- Explicit pinned-box decay margin: `u^8/64 < 1/8192`. -/
theorem u_pow_eight_div_lt : u ^ 8 / 64 < (1 : Rat) / 8192 := by
  unfold u
  grind

/-- Casting lemma for the ceiling schedule (nonnegative argument). -/
theorem sideIndex_cast (s : Rat) (N : Nat) (h : 0 ≤ (N : Rat) * s) :
    (sideIndex s N : Int) = ((N : Rat) * s).ceil := by
  unfold sideIndex
  have hc0 : 0 ≤ ((N : Rat) * s).ceil :=
    Rat.intCast_nonneg.mp (Rat.le_trans h Rat.le_ceil)
  exact Int.toNat_of_nonneg hc0

/-- Lower bound: `N s ≤ ceil (N s)`. -/
theorem le_sideIndex {s : Rat} (hs : 0 ≤ s) (N : Nat) :
    (N : Rat) * s ≤ (sideIndex s N : Rat) := by
  have hNs : 0 ≤ (N : Rat) * s := Rat.mul_nonneg (Rat.natCast_nonneg : (0 : Rat) ≤ (N : Rat)) hs
  have hcast := sideIndex_cast s N hNs
  have hle : (N : Rat) * s ≤ (((N : Rat) * s).ceil : Rat) := Rat.le_ceil
  have h2 : ((sideIndex s N : Int) : Rat) = (sideIndex s N : Rat) := Rat.intCast_natCast _
  rw [← h2, hcast]
  exact hle

/-- Upper bound: `ceil (N s) < N s + 1`. -/
theorem sideIndex_lt_add_one {s : Rat} (hs : 0 ≤ s) (N : Nat) :
    (sideIndex s N : Rat) < (N : Rat) * s + 1 := by
  have hNs : 0 ≤ (N : Rat) * s := Rat.mul_nonneg (Rat.natCast_nonneg : (0 : Rat) ≤ (N : Rat)) hs
  have hcast := sideIndex_cast s N hNs
  have hlt : (((N : Rat) * s).ceil : Rat) < (N : Rat) * s + 1 := Rat.ceil_lt
  have h2 : ((sideIndex s N : Int) : Rat) = (sideIndex s N : Rat) := Rat.intCast_natCast _
  rw [← h2, hcast]
  exact hlt

/-- Archimedean property for rationals (nonnegative target): some natural
multiple of `s > 0` exceeds `a ≥ 0`. -/
theorem exists_nat_mul_gt {a s : Rat} (ha : 0 ≤ a) (hs : 0 < s) :
    ∃ N : Nat, a < (N : Rat) * s := by
  let c : Int := (a / s).ceil
  have hdiv0 : 0 ≤ a / s := Rat.mul_nonneg ha (Rat.le_of_lt (Rat.inv_pos.mpr hs))
  have hcle : a / s ≤ (c : Rat) := Rat.le_ceil
  have hc0 : 0 ≤ c := Rat.intCast_nonneg.mp (Rat.le_trans hdiv0 hcle)
  refine ⟨c.toNat + 1, ?_⟩
  have hNc : (((c.toNat + 1 : Nat) : Rat)) = (c : Rat) + 1 := by
    have hto : (c.toNat : Int) = c := Int.toNat_of_nonneg hc0
    rw [Rat.natCast_add]
    have h2 : ((c.toNat : Nat) : Rat) = (c : Rat) := by
      rw [← Rat.intCast_natCast, hto]
    rw [h2]
    simp
  have hgt : a / s < (((c.toNat + 1 : Nat) : Rat)) := by
    rw [hNc]
    grind
  have hmul := Rat.mul_lt_mul_of_pos_right hgt hs
  rw [Rat.div_mul_cancel (Rat.ne_of_gt hs)] at hmul
  exact hmul

/-! ## Abstract pinned-box predicates and moving-box equivalence -/

/-- Moving-box `(B_tun)` at parameter `t0 > 0`. -/
def BPrimeAlong (X : Nat → Nat → Nat → Rat) (t0 : Rat) : Prop :=
  ∃ P0 : Nat, ∀ p : Nat, P0 ≤ p → ∃ N0 : Nat, ∀ N : Nat, N0 ≤ N →
    ∃ T0 : Nat, 3 ≤ T0 ∧ (T0 : Rat) ≤ (N : Rat) * t0 ∧
      X p N T0 ≤ (1 : Rat) / 8192

/-- Pinned bound at physical scale `s` with constant `c`. -/
def PinnedBound (X : Nat → Nat → Nat → Rat) (s c : Rat) : Prop :=
  ∃ P0 : Nat, ∀ p : Nat, P0 ≤ p → ∃ N0 : Nat, ∀ N : Nat, N0 ≤ N →
    X p N (sideIndex s N) ≤ c

/-- Pinned `(B°)` at physical scale `s` (threshold `1/8192`). -/
def PinnedB (X : Nat → Nat → Nat → Rat) (s : Rat) : Prop :=
  PinnedBound X s ((1 : Rat) / 8192)

/-- The decay consequence of v4 Theorem 13(a) at ratio `16`: from a seed
`(B°)` at `T0` any `T1 ≥ 16 T0` satisfies the explicit margin `u^8/64`. -/
def Decay16 (X : Nat → Nat → Nat → Rat) : Prop :=
  ∀ p N T0 T1, 3 ≤ T0 → T0 ≤ T1 → 16 * T0 ≤ T1 →
    X p N T0 ≤ (1 : Rat) / 8192 → X p N T1 ≤ u ^ 8 / 64

/-- **Forward pinned-box replacement**: moving-box `(B_tun)` at scale `t0`,
together with the ratio-16 decay consequence, implies a fixed-scale pinned
bound `PinnedBound X (16 t0) (u^8/64)`. -/
theorem pinnedBound_of_bTun (X : Nat → Nat → Nat → Rat) {t0 : Rat}
    (ht0 : 0 < t0) (hB : BPrimeAlong X t0) (hD : Decay16 X) :
    ∃ s, 0 < s ∧ PinnedBound X s (u ^ 8 / 64) := by
  refine ⟨16 * t0, by grind, ?_⟩
  obtain ⟨P0, hP0⟩ := hB
  refine ⟨P0, fun p hp => ?_⟩
  obtain ⟨N0, hN0⟩ := hP0 p hp
  refine ⟨max N0 1, fun N hN => ?_⟩
  have hNge : N0 ≤ N := Nat.le_trans (Nat.le_max_left _ _) hN
  have hN1 : 1 ≤ N := Nat.le_trans (Nat.le_max_right _ _) hN
  obtain ⟨T0, hT0ge3, hT0le, hX0⟩ := hN0 N hNge
  let T1 : Nat := sideIndex (16 * t0) N
  have hs16 : 0 ≤ 16 * t0 := by grind
  have hT1geR : 16 * (T0 : Rat) ≤ (T1 : Rat) := by
    have h2 : (N : Rat) * (16 * t0) ≤ (T1 : Rat) := le_sideIndex hs16 N
    have h3 : (T0 : Rat) ≤ (N : Rat) * t0 := hT0le
    have h4 : (N : Rat) * (16 * t0) = 16 * ((N : Rat) * t0) := by grind
    rw [h4] at h2
    grind
  have hT1geNat : 16 * T0 ≤ T1 := by
    apply Rat.natCast_le_natCast.mp
    simpa using hT1geR
  have hT0leT1R : (T0 : Rat) ≤ (T1 : Rat) := by
    have hT0nonneg : (0 : Rat) ≤ (T0 : Rat) := (Rat.natCast_nonneg : (0 : Rat) ≤ (T0 : Rat))
    have hle16 : (T0 : Rat) ≤ 16 * (T0 : Rat) := by grind
    exact Rat.le_trans hle16 hT1geR
  have hT0leT1 : T0 ≤ T1 := Rat.natCast_le_natCast.mp hT0leT1R
  exact hD p N T0 T1 hT0ge3 hT0leT1 hT1geNat hX0

/-- **Reverse pinned-box replacement**: a pinned `(B°)` bound at scale `s > 0`
implies the moving-box `(B_tun)` bound with parameter `t0 = s + 1`. -/
theorem bPrimeAlong_of_pinned (X : Nat → Nat → Nat → Rat) {s : Rat}
    (hs : 0 < s) (hP : PinnedB X s) :
    BPrimeAlong X (s + 1) := by
  obtain ⟨P0, hP0⟩ := hP
  refine ⟨P0, fun p hp => ?_⟩
  obtain ⟨N0, hN0⟩ := hP0 p hp
  obtain ⟨N1, hN1⟩ := exists_nat_mul_gt (a := 3) (by grind) hs
  refine ⟨max N0 (max N1 1), fun N hN => ?_⟩
  have hNgeN0 : N0 ≤ N := Nat.le_trans (Nat.le_max_left _ _) hN
  have hNgeMax : Nat.max N1 1 ≤ N := Nat.le_trans (Nat.le_max_right _ _) hN
  have hNgeN1 : N1 ≤ N := Nat.le_trans (Nat.le_max_left _ _) hNgeMax
  have hNge1 : 1 ≤ N := Nat.le_trans (Nat.le_max_right _ _) hNgeMax
  let T0 : Nat := sideIndex s N
  have hs0 : 0 ≤ s := Rat.le_of_lt hs
  have hNs_gt : (3 : Rat) < (N : Rat) * s := by
    have hleN : (N1 : Rat) ≤ (N : Rat) := Rat.natCast_le_natCast.mpr hNgeN1
    have hmono : (N1 : Rat) * s ≤ (N : Rat) * s :=
      Rat.mul_le_mul_of_nonneg_right hleN hs0
    grind
  have hTgeR : (3 : Rat) < (T0 : Rat) := by
    have hleT : (N : Rat) * s ≤ (T0 : Rat) := le_sideIndex hs0 N
    grind
  have hT0ge3 : 3 ≤ T0 := by
    have h3lt : (3 : Nat) < T0 := Rat.natCast_lt_natCast.mp hTgeR
    omega
  have hT0le : (T0 : Rat) ≤ (N : Rat) * (s + 1) := by
    have hlt := sideIndex_lt_add_one hs0 N
    have hN1R : (1 : Rat) ≤ (N : Rat) := Rat.natCast_le_natCast.mpr hNge1
    have hdist : (N : Rat) * (s + 1) = (N : Rat) * s + (N : Rat) := by grind
    grind
  exact ⟨T0, hT0ge3, hT0le, hN0 N hNgeN0⟩

/-- **Principal-box pinned equivalence (rational core)**: moving-box
`(B_tun)` is equivalent to a fixed-scale pinned cubic-box `(B°)` along
`T_N = ceil(N s)`. -/
theorem bTun_iff_pinned (X : Nat → Nat → Nat → Rat) (hD : Decay16 X) :
    (∃ t0, 0 < t0 ∧ BPrimeAlong X t0) ↔ ∃ s, 0 < s ∧ PinnedB X s := by
  constructor
  · rintro ⟨t0, ht0, hB⟩
    obtain ⟨s, hs, hPB⟩ := pinnedBound_of_bTun X ht0 hB hD
    refine ⟨s, hs, ?_⟩
    obtain ⟨P0, hP0⟩ := hPB
    refine ⟨P0, fun p hp => ?_⟩
    obtain ⟨N0, hN0⟩ := hP0 p hp
    refine ⟨N0, fun N hN => ?_⟩
    have h1 := hN0 N hN
    exact Rat.le_trans h1 (Rat.le_of_lt u_pow_eight_div_lt)
  · rintro ⟨s, hs, hP⟩
    exact ⟨s + 1, by grind, bPrimeAlong_of_pinned X hs hP⟩

/-! ## Pinned-box -> Smith defect implications (MAC consumer) -/

/-- Abstract mixed-aspect comparison (MAC) input: a seed `X p N T ≤ 1/8192`
at `T ≥ 3` yields the Smith defect bound at the doubled side `2T`. -/
def MAC (X D : Nat → Nat → Nat → Rat) : Prop :=
  ∀ p N T, 3 ≤ T → X p N T ≤ (1 : Rat) / 8192 →
    D p N (2 * T) ≤ (2 : Rat) / 137

/-- **Same-box pinned implication (Proposition 1.2 analogue)**: a pinned
`(B°)` bound at any fixed scale `s > 0` plus MAC gives the Smith defect
bound at `2 ceil(N s)` for all sufficiently large tuning indices and `N`. -/
theorem pinnedB_smithDefect (X D : Nat → Nat → Nat → Rat)
    (hMAC : MAC X D) {s : Rat} (hs : 0 < s) (hP : PinnedB X s) :
    ∃ P0, ∀ p, P0 ≤ p → ∃ N0, ∀ N, N0 ≤ N →
      3 ≤ sideIndex s N ∧ D p N (2 * sideIndex s N) ≤ (2 : Rat) / 137 := by
  obtain ⟨P0, hP0⟩ := hP
  refine ⟨P0, fun p hp => ?_⟩
  obtain ⟨N0, hN0⟩ := hP0 p hp
  obtain ⟨N1, hN1⟩ := exists_nat_mul_gt (a := 3) (by grind) hs
  refine ⟨max N0 (max N1 1), fun N hN => ?_⟩
  have hNgeN0 : N0 ≤ N := Nat.le_trans (Nat.le_max_left _ _) hN
  have hNgeMax : Nat.max N1 1 ≤ N := Nat.le_trans (Nat.le_max_right _ _) hN
  have hNgeN1 : N1 ≤ N := Nat.le_trans (Nat.le_max_left _ _) hNgeMax
  have hs0 : 0 ≤ s := Rat.le_of_lt hs
  have hNs_gt : (3 : Rat) < (N : Rat) * s := by
    have hleN : (N1 : Rat) ≤ (N : Rat) := Rat.natCast_le_natCast.mpr hNgeN1
    have hmono : (N1 : Rat) * s ≤ (N : Rat) * s :=
      Rat.mul_le_mul_of_nonneg_right hleN hs0
    grind
  have hTgeR : (3 : Rat) < (sideIndex s N : Rat) := by
    have hleT : (N : Rat) * s ≤ (sideIndex s N : Rat) := le_sideIndex hs0 N
    grind
  have hTge : 3 ≤ sideIndex s N := by
    have h3lt : (3 : Nat) < sideIndex s N := Rat.natCast_lt_natCast.mp hTgeR
    omega
  have hX := hN0 N hNgeN0
  exact ⟨hTge, hMAC p N (sideIndex s N) hTge hX⟩

/-- **Moving-box pinned implication (Proposition 1.1 analogue)**: moving-box
`(B_tun)` (plus the decay consequence `Decay16` and MAC) yields a fixed
pinned scale `s > 0` with the Smith defect bound at `2 ceil(N s)` for all
large tuning indices and `N`. -/
theorem bTun_smithDefect (X D : Nat → Nat → Nat → Rat)
    (hDecay : Decay16 X) (hMAC : MAC X D) {t0 : Rat} (ht0 : 0 < t0)
    (hB : BPrimeAlong X t0) :
    ∃ s, 0 < s ∧ ∃ P0, ∀ p, P0 ≤ p → ∃ N0, ∀ N, N0 ≤ N →
      3 ≤ sideIndex s N ∧ D p N (2 * sideIndex s N) ≤ (2 : Rat) / 137 := by
  obtain ⟨s, hs, hPB⟩ := pinnedBound_of_bTun X ht0 hB hDecay
  have hPBs : PinnedB X s := by
    obtain ⟨P0, hP0⟩ := hPB
    refine ⟨P0, fun p hp => ?_⟩
    obtain ⟨N0, hN0⟩ := hP0 p hp
    refine ⟨N0, fun N hN => ?_⟩
    exact Rat.le_trans (hN0 N hN) (Rat.le_of_lt u_pow_eight_div_lt)
  obtain ⟨P0, hP0⟩ := pinnedB_smithDefect X D hMAC hs hPBs
  exact ⟨s, hs, P0, hP0⟩
