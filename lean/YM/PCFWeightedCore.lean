import Init

/-!
# earlier report / Campaign C12 (PCF_WEIGHTED_COHERENCE, G53-12) - machine-checked rational core

Core Lean 4 only (`import Init`), no Mathlib, no `sorry`, no `native_decide`, no new axioms.
Formalization/Reproducibility lane C12-L7 for `PCF_WEIGHTED_COHERENCE` (`actual_wilson_leaf`).

Part I: abstract finite-rational weighted coherence identities:
  W = R_coh * L / n'^2, 0 <= L <= 1, W <= R_coh / n'^2,
  and the finite Hilbert contraction lemma (orthogonal decomposition => ||w|| <= ||r||).
Part II: canonical BASE actual-Wilson leading-order weighted coherence for the gauge-invariant
  coarse-plaquette trial g_P (E-C12-1 corrected formula):
  R_coh^(1) = n'(7n'^2+8)/(5n'+8),
  L/beta_W^2 = (5n'+8)/[16 n'(n'+1)(n'+3)],
  W/beta_W^2 = (7n'^2+8)/[16 n'^2(n'+1)(n'+3)],
  N_touch = n'^2(n'+1)(n'+3) (kernel-decided BASE 7-base-site enumeration in
  PCFWeightedGeometry.lean; old earlier report vertex-touch count n'^2(n'+2)^2 rejected,
  difference n'^2), exact table, limits, sup 3/224.
Part III: single coarse-link trace g=Tr(c_e) (non-gauge-invariant; earlier report):
  first-order R_coh = n'^2, weighted coefficient 3/[8n'(n'+1)];
  second-order cumulant channel R_A2(n') = (n'^4-2n'^3+3n'^2-4n'+4)/(n'+1),
  first crossing R_A2 > 3n'^2 at even n'=6.
Part IV: non-Wilson dense reflection-positive Gaussian weighted common-mode witness (earlier report):
  exact rational values, tower n'=2 instance, exact limits W/n'^2 -> 675/69184, L -> 345/33856
  (shows the uniform weighted bound fails in the non-Wilson dense-RP class; not actual Wilson).
Part V: product-law testbed algebraic weighted bound (earlier report; non-Wilson product testbed),
  general mu_* in [0,1/2]: L <= 8 mu(1-mu)/(n'+7-8mu), W <= 8 mu(1-mu) n'/(n'+7-8mu) < 8mu(1-mu).

Scope: finite rational/algebraic consequences and exact rational certificates only. No
finite-beta_W actual-Wilson all-order theorem is proved here; PCF_WEIGHTED_COHERENCE (all-g,
all-order uniform weighted coherence for actual 4D SU(2) Wilson) remains OPEN. Parity (W even
in beta_W, so beta_W^3 coefficient = 0 and the next order after beta_W^2 is beta_W^4) is the
seed theorem of prior reports, not formalized here as measure theory.
-/

namespace PCFWeightedCore

/-! ## Part 0: list / rational / finite-dimensional vector helpers (Init-only) -/

theorem map_congr_mem {α β : Type} (l : List α) (f g : α → β)
    (h : ∀ x ∈ l, f x = g x) : l.map f = l.map g :=
  List.map_congr_left h

theorem sum_map_zero {α : Type} (l : List α) :
    (l.map (fun _ : α => (0 : Rat))).sum = 0 := by
  induction l with
  | nil => rfl
  | cons a t ih => simp only [List.map_cons, List.sum_cons, ih]; grind

theorem sum_map_add {α : Type} (l : List α) (f g : α → Rat) :
    (l.map (fun x => f x + g x)).sum = (l.map f).sum + (l.map g).sum := by
  induction l with
  | nil => grind
  | cons a t ih => simp only [List.map_cons, List.sum_cons, ih]; grind

theorem sum_map_sub {α : Type} (l : List α) (f g : α → Rat) :
    (l.map (fun x => f x - g x)).sum = (l.map f).sum - (l.map g).sum := by
  induction l with
  | nil => grind
  | cons a t ih => simp only [List.map_cons, List.sum_cons, ih]; grind

theorem sum_map_const {α : Type} (l : List α) (c : Rat) :
    (l.map (fun _ : α => c)).sum = (l.length : Rat) * c := by
  induction l with
  | nil => simp
  | cons a t ih =>
      simp only [List.map_cons, List.sum_cons, ih, List.length_cons, Rat.natCast_add]
      grind

theorem sum_map_mul_left {α : Type} (l : List α) (c : Rat) (f : α → Rat) :
    (l.map (fun x => c * f x)).sum = c * (l.map f).sum := by
  induction l with
  | nil => simp
  | cons a t ih => simp only [List.map_cons, List.sum_cons, ih]; grind

theorem sum_map_mul_right {α : Type} (l : List α) (c : Rat) (f : α → Rat) :
    (l.map (fun x => f x * c)).sum = (l.map f).sum * c := by
  induction l with
  | nil => simp
  | cons a t ih => simp only [List.map_cons, List.sum_cons, ih]; grind

theorem sum_map_le {α : Type} (l : List α) (f g : α → Rat)
    (h : ∀ x ∈ l, f x ≤ g x) : (l.map f).sum ≤ (l.map g).sum := by
  induction l with
  | nil => simp
  | cons a t ih =>
      have ha : f a ≤ g a := h a (List.mem_cons_self)
      have ht : ∀ x ∈ t, f x ≤ g x := fun x hx => h x (List.mem_cons_of_mem a hx)
      have ih' := ih ht
      simp only [List.map_cons, List.sum_cons]
      grind

theorem sum_map_nonneg {α : Type} (l : List α) (f : α → Rat)
    (h : ∀ x ∈ l, 0 ≤ f x) : 0 ≤ (l.map f).sum := by
  induction l with
  | nil => simp
  | cons a t ih =>
      have ha : 0 ≤ f a := h a (List.mem_cons_self)
      have ht : 0 ≤ (t.map f).sum := ih (fun x hx => h x (List.mem_cons_of_mem a hx))
      simp only [List.map_cons, List.sum_cons]
      grind

theorem div_le_div_of_cross {a b c d : Rat} (hb : 0 < b) (hd : 0 < d)
    (h : a * d ≤ c * b) : a / b ≤ c / d := by
  have hbd : 0 < b * d := Rat.mul_pos hb hd
  have h1 : (a / b) * (b * d) ≤ (c / d) * (b * d) := by
    have hl : (a / b) * (b * d) = a * d := by grind
    have hr : (c / d) * (b * d) = c * b := by grind
    rw [hl, hr]
    exact h
  exact Rat.le_of_mul_le_mul_right h1 hbd

theorem div_le_one_of_le {a b : Rat} (hb : 0 < b) (h : a ≤ b) : a / b ≤ 1 := by
  have hh := div_le_div_of_cross (a := a) (b := b) (c := 1) (d := 1) hb (by grind : (0 : Rat) < 1) (by grind)
  have h1 : (1 : Rat) / 1 = 1 := by grind
  rwa [h1] at hh

theorem div_le_of_le_mul {a b c : Rat} (hb : 0 < b) (h : a ≤ c * b) : a / b ≤ c := by
  have hh := div_le_div_of_cross (a := a) (b := b) (c := c) (d := 1) hb (by grind : (0 : Rat) < 1) (by grind)
  have h1 : c / 1 = c := by grind
  rwa [h1] at hh

theorem div_pos_of_pos {a b : Rat} (ha : 0 < a) (hb : 0 < b) : 0 < a / b := by
  rw [Rat.div_def]
  exact Rat.mul_pos ha (Rat.inv_pos.mpr hb)

theorem div_nonneg_of_nonneg {a b : Rat} (ha : 0 ≤ a) (hb : 0 < b) : 0 ≤ a / b := by
  rw [Rat.div_def]
  exact Rat.mul_nonneg ha (Rat.le_of_lt (Rat.inv_pos.mpr hb))

theorem ratio_split (a b c q : Rat) (hb : b ≠ 0) (hc : c ≠ 0) (hq : q ≠ 0) :
    a / (q * c) = (a / b) * (b / c) / q := by grind

theorem sq_nonneg_rat (a : Rat) : 0 ≤ a * a := by
  rcases Rat.le_total (a := (0 : Rat)) (b := a) with h | h
  · exact Rat.mul_nonneg h h
  · have h' : 0 ≤ -a := by grind
    have hmul : 0 ≤ (-a) * (-a) := Rat.mul_nonneg h' h'
    have heq : (-a) * (-a) = a * a := by grind
    rwa [heq] at hmul

abbrev RVec (d : Nat) := Fin d → Rat

def vzero (d : Nat) : RVec d := fun _ => 0

def vadd {d : Nat} (u v : RVec d) : RVec d := fun i => u i + v i

def vsub {d : Nat} (u v : RVec d) : RVec d := fun i => u i - v i

def dot {d : Nat} (u v : RVec d) : Rat :=
  ((List.finRange d).map (fun i => u i * v i)).sum

def nsq {d : Nat} (u : RVec d) : Rat := dot u u

def vsum {d : Nat} {α : Type} (l : List α) (f : α → RVec d) : RVec d :=
  fun i => (l.map (fun a => f a i)).sum

theorem vsum_nil {d : Nat} {α : Type} (f : α → RVec d) : vsum [] f = vzero d := by
  funext i
  simp [vsum, vzero]

theorem dot_zero_left {d : Nat} (v : RVec d) : dot (vzero d) v = 0 := by
  unfold dot vzero
  have h : (List.finRange d).map (fun i => (0 : Rat) * v i)
      = (List.finRange d).map (fun _ => (0 : Rat)) := by
    apply map_congr_mem; intro i _; exact Rat.zero_mul (v i)
  rw [h]
  exact sum_map_zero _

theorem dot_zero_right {d : Nat} (u : RVec d) : dot u (vzero d) = 0 := by
  unfold dot vzero
  have h : (List.finRange d).map (fun i => u i * (0 : Rat))
      = (List.finRange d).map (fun _ => (0 : Rat)) := by
    apply map_congr_mem; intro i _; exact Rat.mul_zero (u i)
  rw [h]
  exact sum_map_zero _

theorem dot_comm {d : Nat} (u v : RVec d) : dot u v = dot v u := by
  unfold dot
  apply congrArg List.sum
  apply map_congr_mem
  intro i _
  exact Rat.mul_comm (u i) (v i)

theorem dot_add_left {d : Nat} (u v w : RVec d) :
    dot (vadd u v) w = dot u w + dot v w := by
  unfold dot vadd
  have h : (List.finRange d).map (fun i => (u i + v i) * w i)
      = (List.finRange d).map (fun i => u i * w i + v i * w i) := by
    apply map_congr_mem; intro i _; exact Rat.add_mul (u i) (v i) (w i)
  rw [h, sum_map_add]

theorem dot_add_right {d : Nat} (u v w : RVec d) :
    dot w (vadd u v) = dot w u + dot w v := by
  unfold dot vadd
  have h : (List.finRange d).map (fun i => w i * (u i + v i))
      = (List.finRange d).map (fun i => w i * u i + w i * v i) := by
    apply map_congr_mem; intro i _; exact Rat.mul_add (w i) (u i) (v i)
  rw [h, sum_map_add]

theorem nsq_zero {d : Nat} : nsq (vzero d) = 0 := by
  unfold nsq
  rw [dot_zero_left]

theorem nsq_nonneg {d : Nat} (u : RVec d) : 0 ≤ nsq u := by
  unfold nsq dot
  apply sum_map_nonneg
  intro i _
  exact sq_nonneg_rat (u i)

theorem nsq_add {d : Nat} (u v : RVec d) :
    nsq (vadd u v) = nsq u + nsq v + 2 * dot u v := by
  unfold nsq
  rw [dot_add_left, dot_add_right, dot_add_right, dot_comm v u]
  grind

/-! ## Part I: abstract finite-rational weighted coherence core -/

/-- Finite Hilbert contraction: if `u = w + z` with `w ⟂ z`, then `||w||^2 ≤ ||u||^2`. -/
theorem nsq_le_of_orth_decomp {d : Nat} (u w z : RVec d)
    (h : u = vadd w z) (horth : dot w z = 0) : nsq w ≤ nsq u := by
  rw [h, nsq_add, horth]
  have hz := nsq_nonneg z
  grind

def sumSq {d : Nat} {α : Type} (l : List α) (f : α → RVec d) : Rat :=
  (l.map (fun a => nsq (f a))).sum

theorem sumSq_nonneg {d : Nat} {α : Type} (l : List α) (f : α → RVec d) :
    0 ≤ sumSq l f := by
  unfold sumSq
  apply sum_map_nonneg
  intro a _
  exact nsq_nonneg (f a)

theorem sumSq_le {d : Nat} {α : Type} (l : List α) (f g : α → RVec d)
    (h : ∀ a ∈ l, nsq (f a) ≤ nsq (g a)) : sumSq l f ≤ sumSq l g := by
  unfold sumSq
  exact sum_map_le l (fun a => nsq (f a)) (fun a => nsq (g a)) h

/-- Weighted coherence scalars for an anchor list `xs`: `D = sum ||w_a||^2`,
`T = sum ||r_a||^2 = n'^4 A`, `N = ||sum w_a||^2`, `L = D/T`, `R = N/D`,
`W = N/(n'^2 T)`. -/
def wL {d : Nat} {α : Type} (xs : List α) (w r : α → RVec d) : Rat :=
  sumSq xs w / sumSq xs r

def wR {d : Nat} {α : Type} (xs : List α) (w : α → RVec d) : Rat :=
  nsq (vsum xs w) / sumSq xs w

def wW {d : Nat} {α : Type} (n : Rat) (xs : List α) (w r : α → RVec d) : Rat :=
  nsq (vsum xs w) / ((n * n) * sumSq xs r)

/-- **Part I main theorem** (earlier report Theorem 1 algebraic core): from the pointwise
contraction `||w_a||^2 ≤ ||r_a||^2` (finite Hilbert orthogonality/decomposition input),
with `D > 0`, `n' > 0`, and coherence bound `R = N/D ≤ C n'^3` (`C ≥ 0`):
`0 ≤ L ≤ 1`, `W = R L / n'^2`, `W ≤ R / n'^2`, and `W ≤ C n'`. -/
theorem weighted_core {d : Nat} {α : Type} (xs : List α) (w r : α → RVec d) (n C : Rat)
    (hcontr : ∀ a ∈ xs, nsq (w a) ≤ nsq (r a))
    (hDpos : 0 < sumSq xs w) (hn : 0 < n) (_hC : 0 ≤ C)
    (hR : wR xs w ≤ C * (n * n * n)) :
    0 ≤ wL xs w r ∧ wL xs w r ≤ 1 ∧
    wW n xs w r = wR xs w * wL xs w r / (n * n) ∧
    wW n xs w r ≤ wR xs w / (n * n) ∧
    wW n xs w r ≤ C * n := by
  have hD : 0 < sumSq xs w := hDpos
  have hT : 0 < sumSq xs r := by
    have hle := sumSq_le xs w r hcontr
    grind
  have hN : 0 ≤ nsq (vsum xs w) := nsq_nonneg (vsum xs w)
  have hD0 : 0 ≤ sumSq xs w := Rat.le_of_lt hD
  have hT0 : 0 ≤ sumSq xs r := Rat.le_of_lt hT
  have hL0 : 0 ≤ wL xs w r := by
    unfold wL; exact div_nonneg_of_nonneg hD0 hT
  have hL1 : wL xs w r ≤ 1 := by
    unfold wL
    have hle := sumSq_le xs w r hcontr
    exact div_le_one_of_le hT hle
  have hq : 0 < n * n := Rat.mul_pos hn hn
  have hDne : sumSq xs w ≠ 0 := by grind
  have hTne : sumSq xs r ≠ 0 := by grind
  have hqne : n * n ≠ 0 := by grind
  have hWid : wW n xs w r = wR xs w * wL xs w r / (n * n) := by
    unfold wW wR wL
    exact ratio_split (nsq (vsum xs w)) (sumSq xs w) (sumSq xs r) (n * n) hDne hTne hqne
  have hR0 : 0 ≤ wR xs w := by
    unfold wR; exact div_nonneg_of_nonneg hN hD
  have hWleR : wW n xs w r ≤ wR xs w / (n * n) := by
    rw [hWid]
    have hmul : wR xs w * wL xs w r ≤ wR xs w * 1 :=
      Rat.mul_le_mul_of_nonneg_left hL1 hR0
    have hmul' : wR xs w * wL xs w r ≤ wR xs w := by grind
    apply div_le_div_of_cross hq hq
    have h2 : (wR xs w * wL xs w r) * (n * n) ≤ wR xs w * (n * n) :=
      Rat.mul_le_mul_of_nonneg_right hmul' (Rat.le_of_lt hq)
    grind
  have hWleC : wW n xs w r ≤ C * n := by
    rw [hWid]
    have hRL : wR xs w * wL xs w r ≤ C * (n * n * n) := by
      have h1 : wR xs w * wL xs w r ≤ wR xs w * 1 :=
        Rat.mul_le_mul_of_nonneg_left hL1 hR0
      have h2 : wR xs w * 1 = wR xs w := Rat.mul_one _
      grind
    apply div_le_of_le_mul hq
    have htarget : (C * n) * (n * n) = C * (n * n * n) := by grind
    rw [htarget]
    grind
  exact ⟨hL0, hL1, hWid, hWleR, hWleC⟩

/-- Consequence: under contraction and `R_coh ≤ C n'^3`, a uniform weighted bound
`W ≤ K` needs a Wilson-specific `L` input (`L ≤ K/(C n')`, e.g. `L ≤ K_L/n'` gives
`W ≤ C K_L`). We record the exact shape: `L ≤ K_L / n' ∧ R_coh ≤ C n'^3 ⇒ W ≤ C K_L`. -/
theorem weighted_from_seam_input {d : Nat} {α : Type} (xs : List α) (w r : α → RVec d)
    (n C KL : Rat) (hcontr : ∀ a ∈ xs, nsq (w a) ≤ nsq (r a))
    (hDpos : 0 < sumSq xs w) (hn : 0 < n) (_hC : 0 ≤ C) (hKL : 0 ≤ KL)
    (hR : wR xs w ≤ C * (n * n * n)) (hLseam : wL xs w r ≤ KL / n) :
    wW n xs w r ≤ C * KL := by
  have hT : 0 < sumSq xs r := by
    have hle := sumSq_le xs w r hcontr
    grind
  have hq : 0 < n * n := Rat.mul_pos hn hn
  have hD : 0 < sumSq xs w := hDpos
  have hDne : sumSq xs w ≠ 0 := by grind
  have hTne : sumSq xs r ≠ 0 := by grind
  have hqne : n * n ≠ 0 := by grind
  have hWid : wW n xs w r = wR xs w * wL xs w r / (n * n) := by
    unfold wW wR wL
    exact ratio_split (nsq (vsum xs w)) (sumSq xs w) (sumSq xs r) (n * n) hDne hTne hqne
  have hL0 : 0 ≤ wL xs w r := by
    unfold wL; exact div_nonneg_of_nonneg (Rat.le_of_lt hD) hT
  have hN : 0 ≤ nsq (vsum xs w) := nsq_nonneg (vsum xs w)
  have hR0 : 0 ≤ wR xs w := by unfold wR; exact div_nonneg_of_nonneg hN hD
  have hRL : wR xs w * wL xs w r ≤ (C * (n * n * n)) * (KL / n) := by
    have h1 : wR xs w * wL xs w r ≤ wR xs w * (KL / n) :=
      Rat.mul_le_mul_of_nonneg_left hLseam hR0
    have h2 : wR xs w * (KL / n) ≤ (C * (n * n * n)) * (KL / n) :=
      Rat.mul_le_mul_of_nonneg_right hR (div_nonneg_of_nonneg hKL hn)
    exact Rat.le_trans h1 h2
  have htarget : ((C * (n * n * n)) * (KL / n)) / (n * n) = C * KL := by
    have hnne : n ≠ 0 := by grind
    grind (ringSteps := 500000)
  rw [hWid]
  have hdiv := div_le_div_of_cross hq hq
    (Rat.mul_le_mul_of_nonneg_right hRL (Rat.le_of_lt hq))
  -- (R*L)/(n^2) ≤ ((C n^3)(KL/n))/(n^2) = C KL
  have hle' : wR xs w * wL xs w r / (n * n) ≤ ((C * (n * n * n)) * (KL / n)) / (n * n) := by
    apply div_le_div_of_cross hq hq
    exact Rat.mul_le_mul_of_nonneg_right hRL (Rat.le_of_lt hq)
  rw [htarget] at hle'
  exact hle'

/-! ## Part II: canonical BASE g_P leading weighted coherence (E-C12-1) -/

def gpR (n : Rat) : Rat := n * (7 * n * n + 8) / (5 * n + 8)
def gpL (n : Rat) : Rat := (5 * n + 8) / (16 * n * (n + 1) * (n + 3))
def gpW (n : Rat) : Rat := (7 * n * n + 8) / (16 * n * n * (n + 1) * (n + 3))

theorem den_pos (n : Rat) (hn : 0 < n) : 0 < 16 * n * n * (n + 1) * (n + 3) := by
  have h16 : (0 : Rat) < 16 := by grind
  have hnn : 0 < n * n := Rat.mul_pos hn hn
  have h1 : 0 < n + 1 := by grind
  have h3 : 0 < n + 3 := by grind
  have ha : 0 < 16 * (n * n) := Rat.mul_pos h16 hnn
  have hfirst : 0 < 16 * n * n := by
    have he : 16 * (n * n) = 16 * n * n := by grind
    rwa [← he]
  have hb : 0 < (16 * n * n) * (n + 1) := Rat.mul_pos hfirst h1
  have hc : 0 < ((16 * n * n) * (n + 1)) * (n + 3) := Rat.mul_pos hb h3
  have he : ((16 * n * n) * (n + 1)) * (n + 3) = 16 * n * n * (n + 1) * (n + 3) := by grind
  rwa [← he]

theorem gp_weighted_identity (n : Rat) (hn : 0 < n) :
    gpW n = gpR n * gpL n / (n * n) := by
  unfold gpW gpR gpL
  grind (ringSteps := 2000000)

theorem gp_values :
    gpR 2 = 4 ∧ gpL 2 = (3 / 80 : Rat) ∧ gpW 2 = (3 / 80 : Rat) ∧
    gpR 4 = (120 / 7 : Rat) ∧ gpL 4 = (1 / 80 : Rat) ∧ gpW 4 = (3 / 224 : Rat) ∧
    gpR 6 = (780 / 19 : Rat) ∧ gpL 6 = (19 / 3024 : Rat) ∧ gpW 6 = (65 / 9072 : Rat) ∧
    gpR 8 = 76 ∧ gpL 8 = (1 / 264 : Rat) ∧ gpW 8 = (19 / 4224 : Rat) ∧
    gpR 10 = (3540 / 29 : Rat) ∧ gpL 10 = (29 / 11440 : Rat) ∧ gpW 10 = (177 / 57200 : Rat) ∧
    gpR 12 = (3048 / 17 : Rat) ∧ gpL 12 = (17 / 9360 : Rat) ∧ gpW 12 = (127 / 56160 : Rat) := by
  unfold gpR gpL gpW
  grind (ringSteps := 2000000)

theorem gpW_le_sup (n : Rat) (hn : 4 ≤ n) : gpW n ≤ (3 / 224 : Rat) := by
  unfold gpW
  have hn0 : 0 < n := by grind
  apply div_le_div_of_cross (den_pos n hn0) (by grind : (0 : Rat) < 224)
  have hk : 0 ≤ n - 4 := by grind
  have hpoly : 0 ≤ 3 * (n - 4) ^ 3 + 60 * (n - 4) ^ 2 + 343 * (n - 4) + 632 := by
    have h2 : 0 ≤ (n - 4) ^ 2 := by
      have := sq_nonneg_rat (n - 4)
      have he : (n - 4) ^ 2 = (n - 4) * (n - 4) := by grind
      rwa [he]
    have h3 : 0 ≤ (n - 4) ^ 3 := by
      have hm : 0 ≤ (n - 4) ^ 2 * (n - 4) := Rat.mul_nonneg h2 hk
      have he : (n - 4) ^ 3 = (n - 4) ^ 2 * (n - 4) := by grind
      rwa [he]
    have h3' : 0 ≤ 3 * (n - 4) ^ 3 := Rat.mul_nonneg (by grind) h3
    have h2' : 0 ≤ 60 * (n - 4) ^ 2 := Rat.mul_nonneg (by grind) h2
    have h1' : 0 ≤ 343 * (n - 4) := Rat.mul_nonneg (by grind) hk
    grind
  have hfac : 0 ≤ (n - 4) * (3 * (n - 4) ^ 3 + 60 * (n - 4) ^ 2 + 343 * (n - 4) + 632) :=
    Rat.mul_nonneg hk hpoly
  have h16 : 0 ≤ (16 : Rat) := by grind
  have h16fac : 0 ≤ 16 * ((n - 4) * (3 * (n - 4) ^ 3 + 60 * (n - 4) ^ 2 + 343 * (n - 4) + 632)) :=
    Rat.mul_nonneg h16 hfac
  have heq : 3 * (16 * n * n * (n + 1) * (n + 3)) - (7 * n * n + 8) * 224
      = 16 * ((n - 4) * (3 * (n - 4) ^ 3 + 60 * (n - 4) ^ 2 + 343 * (n - 4) + 632)) := by
    grind (ringSteps := 200000)
  grind

theorem gpW_sup_eq : gpW 4 = (3 / 224 : Rat) := by unfold gpW; grind

theorem gpR_diff (n : Rat) (hn : 0 < n) :
    (7 / 5 : Rat) - gpR n / (n * n) = 8 * (7 * n - 5) / (5 * n * (5 * n + 8)) := by
  unfold gpR
  have h1 : n ≠ 0 := by grind
  have h2 : 5 * n + 8 ≠ 0 := by grind
  grind (ringSteps := 1000000)

theorem gpL_diff (n : Rat) (hn : 0 < n) :
    (5 / 16 : Rat) - n * n * gpL n = 3 * (4 * n + 5) / (16 * (n + 1) * (n + 3)) := by
  unfold gpL
  have h1 : n ≠ 0 := by grind
  have h2 : n + 1 ≠ 0 := by grind
  have h3 : n + 3 ≠ 0 := by grind
  grind (ringSteps := 1000000)

theorem gpW_diff (n : Rat) (hn : 0 < n) :
    (7 / 16 : Rat) - n * n * gpW n = (28 * n + 13) / (16 * (n + 1) * (n + 3)) := by
  unfold gpW
  have h1 : n ≠ 0 := by grind
  have h2 : n + 1 ≠ 0 := by grind
  have h3 : n + 3 ≠ 0 := by grind
  grind (ringSteps := 500000)

theorem gpL_lt_limit (n : Rat) (hn : 0 < n) : n * n * gpL n < (5 / 16 : Rat) := by
  have h := gpL_diff n hn
  have hpos : 0 < 3 * (4 * n + 5) / (16 * (n + 1) * (n + 3)) := by
    apply div_pos_of_pos
    · grind
    · have h1 : 0 < n + 1 := by grind
      have h3 : 0 < n + 3 := by grind
      have h16 : (0 : Rat) < 16 := by grind
      have ha : 0 < 16 * (n + 1) := Rat.mul_pos h16 h1
      have hb : 0 < (16 * (n + 1)) * (n + 3) := Rat.mul_pos ha h3
      have he : (16 * (n + 1)) * (n + 3) = 16 * (n + 1) * (n + 3) := by grind
      rwa [← he]
  grind

theorem gpW_lt_limit (n : Rat) (hn : 0 < n) : n * n * gpW n < (7 / 16 : Rat) := by
  have h := gpW_diff n hn
  have hpos : 0 < (28 * n + 13) / (16 * (n + 1) * (n + 3)) := by
    apply div_pos_of_pos
    · grind
    · have h1 : 0 < n + 1 := by grind
      have h3 : 0 < n + 3 := by grind
      have h16 : (0 : Rat) < 16 := by grind
      have ha : 0 < 16 * (n + 1) := Rat.mul_pos h16 h1
      have hb : 0 < (16 * (n + 1)) * (n + 3) := Rat.mul_pos ha h3
      have he : (16 * (n + 1)) * (n + 3) = 16 * (n + 1) * (n + 3) := by grind
      rwa [← he]
  grind

/-! ## Part III: single coarse-link trace g=Tr(c_e) and second-order cumulant (earlier report) -/

def linkN1 (n : Rat) : Rat := (3 / 8) * (n * n * n * n)
def linkD1 (n : Rat) : Rat := (3 / 8) * (n * n)
def linkW (n : Rat) : Rat := 3 / (8 * n * (n + 1))

theorem link_first_order (n : Rat) (hn : 0 < n) :
    linkN1 n / linkD1 n = n * n ∧
    linkN1 n / ((n * n * n * n * n * n) * (1 + 1 / n)) = linkW n ∧
    linkD1 n / ((n * n * n * n) * (1 + 1 / n)) = linkW n := by
  unfold linkN1 linkD1 linkW
  have h1 : n ≠ 0 := by grind
  have h2 : n + 1 ≠ 0 := by grind
  grind (ringSteps := 2000000)

theorem linkW_values :
    linkW 2 = (1 / 16 : Rat) ∧ linkW 4 = (3 / 160 : Rat) ∧ linkW 6 = (1 / 112 : Rat) := by
  unfold linkW; grind

def cN2 (n : Rat) : Rat :=
  (3 / 256) * n * n * (n * n * n * n - 2 * (n * n * n) + 3 * (n * n) - 4 * n + 4)
def cD2 (n : Rat) : Rat := (3 / 256) * n * n * (n + 1)
def cRA2 (n : Rat) : Rat :=
  (n * n * n * n - 2 * (n * n * n) + 3 * (n * n) - 4 * n + 4) / (n + 1)

theorem cRA2_N2_D2 (n : Rat) (hn : 0 < n) : cN2 n / cD2 n = cRA2 n := by
  unfold cN2 cD2 cRA2
  have h1 : n ≠ 0 := by grind
  have h2 : n + 1 ≠ 0 := by grind
  grind (ringSteps := 1000000)

theorem cRA2_poly (n : Rat) (hn : n + 1 ≠ 0) :
    cRA2 n = n * n * n - 3 * (n * n) + 6 * n - 10 + 14 / (n + 1) := by
  unfold cRA2
  grind (ringSteps := 1000000)

theorem cRA2_asym (n : Rat) (hn : 0 < n) :
    1 - cRA2 n / (n * n * n) = (n - 1) * (3 * n * n + 4) / (n * n * n * (n + 1)) := by
  unfold cRA2
  have h1 : n ≠ 0 := by grind
  have h2 : n + 1 ≠ 0 := by grind
  grind (ringSteps := 500000)

theorem cRA2_diff3 (n : Rat) (hn : 0 < n) :
    cRA2 n - 3 * (n * n) = (n * n * n * n - 5 * (n * n * n) - 4 * n + 4) / (n + 1) := by
  unfold cRA2
  have h2 : n + 1 ≠ 0 := by grind
  grind (ringSteps := 500000)

theorem cRA2_values :
    cRA2 2 = (8 / 3 : Rat) ∧ cRA2 4 = (164 / 5 : Rat) ∧ cRA2 6 = 136 ∧
    cRA2 8 = (3236 / 9 : Rat) ∧ cRA2 16 = (58052 / 17 : Rat) ∧
    cRA2 32 = (985988 / 33 : Rat) := by
  unfold cRA2; grind (ringSteps := 2000000)

theorem cRA2_crossings :
    cRA2 2 ≤ 3 * (2 * 2) ∧ cRA2 4 ≤ 3 * (4 * 4) ∧ 3 * (6 * 6) < cRA2 6 := by
  unfold cRA2; grind

theorem cRA2_gt_three (n : Rat) (hn : 6 ≤ n) : 3 * (n * n) < cRA2 n := by
  unfold cRA2
  have hn0 : 0 < n := by grind
  have hden : 0 < n + 1 := by grind
  rw [Rat.lt_div_iff hden]
  have hk : 0 ≤ n - 6 := by grind
  have hpoly : (0 : Rat) < (n - 6) ^ 4 + 19 * (n - 6) ^ 3 + 126 * (n - 6) ^ 2 + 320 * (n - 6) + 196 := by
    have h2 : 0 ≤ (n - 6) ^ 2 := by
      have := sq_nonneg_rat (n - 6)
      have he : (n - 6) ^ 2 = (n - 6) * (n - 6) := by grind
      rwa [he]
    have h3 : 0 ≤ (n - 6) ^ 3 := by
      have hm : 0 ≤ (n - 6) ^ 2 * (n - 6) := Rat.mul_nonneg h2 hk
      have he : (n - 6) ^ 3 = (n - 6) ^ 2 * (n - 6) := by grind
      rwa [he]
    have h4 : 0 ≤ (n - 6) ^ 4 := by
      have hm : 0 ≤ (n - 6) ^ 3 * (n - 6) := Rat.mul_nonneg h3 hk
      have he : (n - 6) ^ 4 = (n - 6) ^ 3 * (n - 6) := by grind
      rwa [he]
    have h1' : 0 ≤ (n - 6) ^ 4 := h4
    have h2' : 0 ≤ 19 * (n - 6) ^ 3 := Rat.mul_nonneg (by grind) h3
    have h3' : 0 ≤ 126 * (n - 6) ^ 2 := Rat.mul_nonneg (by grind) h2
    have h4' : 0 ≤ 320 * (n - 6) := Rat.mul_nonneg (by grind) hk
    grind
  have hgoal : n * n * n * n - 2 * (n * n * n) + 3 * (n * n) - 4 * n + 4
      - 3 * (n * n) * (n + 1)
      = (n - 6) ^ 4 + 19 * (n - 6) ^ 3 + 126 * (n - 6) ^ 2 + 320 * (n - 6) + 196 := by
    grind (ringSteps := 200000)
  have hdiffpos : 0 < n * n * n * n - 2 * (n * n * n) + 3 * (n * n) - 4 * n + 4
      - 3 * (n * n) * (n + 1) := by
    rw [hgoal]; exact hpoly
  grind

/-! ## Part IV: non-Wilson dense reflection-positive Gaussian witness (earlier report) -/

def denseA (N V : Rat) : Rat := V / (3 * N - 2 * V)
def denseD (N V : Rat) : Rat :=
  (denseA N V) * (denseA N V) * (N - V) * (3 * N - V) / 2
def denseNsum (N V : Rat) : Rat :=
  (3 / 2) * N * (denseA N V) * (denseA N V) * (N - V) * (N - V)
def denseAgc (N V : Rat) : Rat := N * V * (1 + denseA N V)
def denseR (N V : Rat) : Rat := denseNsum N V / denseD N V
def denseL (N V : Rat) : Rat := denseD N V / denseAgc N V
def denseW (np N V : Rat) : Rat := denseNsum N V / ((np * np) * denseAgc N V)

theorem dense_base_values :
    denseR 16 1 = (720 / 47 : Rat) ∧
    denseL 16 1 = (15 / 1472 : Rat) ∧
    denseW 2 16 1 = (675 / 17296 : Rat) := by
  unfold denseR denseL denseW denseNsum denseD denseAgc denseA
  grind (ringSteps := 2000000)

theorem dense_tower_n2_values :
    denseR 256 1 = (195840 / 767 : Rat) ∧
    denseL 256 1 = (255 / 392192 : Rat) ∧
    denseW 2 256 1 = (195075 / 4700176 : Rat) := by
  unfold denseR denseL denseW denseNsum denseD denseAgc denseA
  grind (ringSteps := 2000000)

theorem dense_tower_n2_growth :
    denseW 2 256 1 / (2 * 2) > (675 / 69184 : Rat) := by
  rw [dense_tower_n2_values.2.2]
  grind

/-- Limit rational constants for the 4D block torus tower (rho = 1/16, a = 1/46). -/
theorem dense_limits :
    (3 / 2 : Rat) * (1 / 46) * (1 / 46) * (1 - 1 / 16) * (1 - 1 / 16)
        / ((1 / 16) * (1 + 1 / 46)) = 675 / 69184 ∧
    (1 / 46) * (1 / 46) * (1 - 1 / 16) * (3 - 1 / 16)
        / (2 * (1 / 16) * (1 + 1 / 46)) = 345 / 33856 := by
  constructor <;> grind

theorem dense_weighted_identity (np N V : Rat)
    (hD : denseD N V ≠ 0) (hA : denseAgc N V ≠ 0) (hn : np ≠ 0) :
    denseW np N V = denseR N V * denseL N V / (np * np) := by
  unfold denseW denseR denseL
  exact ratio_split (denseNsum N V) (denseD N V) (denseAgc N V) (np * np) hD hA (by
    intro h; apply hn; grind)

/-! ## Part V: product-law testbed algebraic weighted bound (earlier report; non-Wilson testbed) -/

theorem product_law_L {n mu C NI D T0 : Rat}
    (hn : 2 ≤ n) (hmu0 : 0 ≤ mu) (hmu : mu ≤ 1 / 2)
    (hT0pos : 0 < T0) (hC : 0 ≤ C)
    (hD : D ≤ mu * (1 - mu) * C)
    (hT : NI + (1 - mu) * C ≤ T0)
    (hinc : C * (n - 1) ≤ 8 * NI) :
    D / T0 ≤ 8 * mu * (1 - mu) / (n + 7 - 8 * mu) := by
  have hn0 : 0 < n := by grind
  have hmu1 : 0 ≤ 1 - mu := by grind
  have hprod : 0 ≤ mu * (1 - mu) := Rat.mul_nonneg hmu0 hmu1
  have hden : 0 < n + 7 - 8 * mu := by grind
  have hCbound : C * (n + 7 - 8 * mu) ≤ 8 * T0 := by
    have hCni : 0 ≤ (1 - mu) * C := Rat.mul_nonneg hmu1 hC
    have hNIle : NI ≤ T0 := by grind
    have h1 : 8 * NI ≤ 8 * T0 := Rat.mul_le_mul_of_nonneg_left hNIle (by grind)
    have h3 : C * (n + 7 - 8 * mu) = C * (n - 1) + 8 * ((1 - mu) * C) := by grind
    have h4 : 8 * ((1 - mu) * C) ≤ 8 * T0 - 8 * NI := by grind
    grind
  have hCbound2 : mu * (1 - mu) * (C * (n + 7 - 8 * mu)) ≤ 8 * (mu * (1 - mu)) * T0 := by
    have hm := Rat.mul_le_mul_of_nonneg_left hCbound hprod
    grind
  have hDd : D * (n + 7 - 8 * mu) ≤ mu * (1 - mu) * C * (n + 7 - 8 * mu) :=
    Rat.mul_le_mul_of_nonneg_right hD (Rat.le_of_lt hden)
  have hchain : D * (n + 7 - 8 * mu) ≤ (8 * mu * (1 - mu)) * T0 := by grind
  apply div_le_div_of_cross hT0pos hden
  exact hchain

theorem product_law_bound (n mu C NI D T0 R L W : Rat)
    (hn : 2 ≤ n) (hmu0 : 0 ≤ mu) (hmu : mu ≤ 1 / 2)
    (hT0pos : 0 < T0) (hC : 0 ≤ C)
    (hD : D ≤ mu * (1 - mu) * C)
    (hT : NI + (1 - mu) * C ≤ T0)
    (hinc : C * (n - 1) ≤ 8 * NI)
    (hL : L = D / T0) (hL0 : 0 ≤ L)
    (hW : W = R * L / (n * n)) (hR0 : 0 ≤ R) (hR : R ≤ n * n * n) :
    L ≤ 8 * mu * (1 - mu) / (n + 7 - 8 * mu) ∧
    W ≤ 8 * mu * (1 - mu) * n / (n + 7 - 8 * mu) ∧
    (0 < mu → W < 8 * mu * (1 - mu)) := by
  have hn0 : 0 < n := by grind
  have hden : 0 < n + 7 - 8 * mu := by grind
  have hq : 0 < n * n := Rat.mul_pos hn0 hn0
  have hLb : L ≤ 8 * mu * (1 - mu) / (n + 7 - 8 * mu) := by
    rw [hL]
    exact product_law_L hn hmu0 hmu hT0pos hC hD hT hinc
  have hWb : W ≤ 8 * mu * (1 - mu) * n / (n + 7 - 8 * mu) := by
    have hRL : R * L ≤ (n * n * n) * (8 * mu * (1 - mu) / (n + 7 - 8 * mu)) := by
      have h1 : R * L ≤ (n * n * n) * L := Rat.mul_le_mul_of_nonneg_right hR hL0
      have h2 : (n * n * n) * L ≤ (n * n * n) * (8 * mu * (1 - mu) / (n + 7 - 8 * mu)) :=
        Rat.mul_le_mul_of_nonneg_left hLb (by grind)
      exact Rat.le_trans h1 h2
    have hle : R * L / (n * n) ≤ ((n * n * n) * (8 * mu * (1 - mu) / (n + 7 - 8 * mu))) / (n * n) := by
      apply div_le_div_of_cross hq hq
      exact Rat.mul_le_mul_of_nonneg_right hRL (Rat.le_of_lt hq)
    have hsimp : ((n * n * n) * (8 * mu * (1 - mu) / (n + 7 - 8 * mu))) / (n * n)
        = 8 * mu * (1 - mu) * n / (n + 7 - 8 * mu) := by
      have hnne : n ≠ 0 := by grind
      have hdenne : n + 7 - 8 * mu ≠ 0 := by grind
      grind (ringSteps := 1000000)
    rw [hW]
    grind
  have hstrict : 0 < mu → W < 8 * mu * (1 - mu) := by
    intro hmu
    have h1mu : 0 < 1 - mu := by grind
    have hprodpos : 0 < mu * (1 - mu) := Rat.mul_pos hmu h1mu
    have hpos8 : 0 < 8 * mu * (1 - mu) := by grind
    have hfactor : n / (n + 7 - 8 * mu) < 1 := by
      rw [Rat.div_lt_iff hden]
      grind
    have hsplit : 8 * mu * (1 - mu) * n / (n + 7 - 8 * mu)
        = 8 * mu * (1 - mu) * (n / (n + 7 - 8 * mu)) := by grind
    have hlt : 8 * mu * (1 - mu) * (n / (n + 7 - 8 * mu)) < 8 * mu * (1 - mu) * 1 :=
      Rat.mul_lt_mul_of_pos_left hfactor hpos8
    grind
  exact ⟨hLb, hWb, hstrict⟩

/-! ## Axiom audit (printed by `lean`) -/

#print axioms nsq_le_of_orth_decomp
#print axioms weighted_core
#print axioms weighted_from_seam_input
#print axioms gp_weighted_identity
#print axioms gp_values
#print axioms gpW_le_sup
#print axioms gpW_sup_eq
#print axioms gpR_diff
#print axioms gpL_diff
#print axioms gpW_diff
#print axioms gpL_lt_limit
#print axioms gpW_lt_limit
#print axioms link_first_order
#print axioms linkW_values
#print axioms cRA2_N2_D2
#print axioms cRA2_poly
#print axioms cRA2_asym
#print axioms cRA2_diff3
#print axioms cRA2_values
#print axioms cRA2_crossings
#print axioms cRA2_gt_three
#print axioms dense_base_values
#print axioms dense_tower_n2_values
#print axioms dense_tower_n2_growth
#print axioms dense_limits
#print axioms dense_weighted_identity
#print axioms product_law_L
#print axioms product_law_bound

end PCFWeightedCore
