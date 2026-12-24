import Init

namespace C21

/-! Finite sums over `Fin n` over `Rat`, avoiding Mathlib. -/
def sumFin : (n : Nat) → (Fin n → Rat) → Rat
  | 0, _ => 0
  | n + 1, f => sumFin n (fun i => f i.castSucc) + f (Fin.last n)

theorem sumFin_congr {n : Nat} {f g : Fin n → Rat} (h : ∀ i, f i = g i) :
    sumFin n f = sumFin n g := by
  induction n with
  | zero => rfl
  | succ n ih =>
      simp [sumFin]
      have h1 : sumFin n (fun i => f i.castSucc) = sumFin n (fun i => g i.castSucc) :=
        ih (fun i => h i.castSucc)
      rw [h1, h (Fin.last n)]

theorem sumFin_zero (n : Nat) : sumFin n (fun _ => (0 : Rat)) = 0 := by
  induction n with
  | zero => rfl
  | succ n ih => simp [sumFin, ih]; grind

theorem sumFin_add {n : Nat} (f g : Fin n → Rat) :
    sumFin n (fun i => f i + g i) = sumFin n f + sumFin n g := by
  induction n with
  | zero => simp [sumFin]; grind
  | succ n ih =>
      simp only [sumFin]
      rw [ih (fun i => f i.castSucc) (fun i => g i.castSucc)]
      grind

theorem sumFin_smul {n : Nat} (c : Rat) (f : Fin n → Rat) :
    sumFin n (fun i => c * f i) = c * sumFin n f := by
  induction n with
  | zero => simp [sumFin]
  | succ n ih =>
      simp only [sumFin]
      rw [ih (fun i => f i.castSucc)]
      rw [Rat.mul_add]

theorem sumFin_neg {n : Nat} (f : Fin n → Rat) :
    sumFin n (fun i => -f i) = -sumFin n f := by
  have h := sumFin_smul (-1) f
  have h' : (fun i => (-1 : Rat) * f i) = (fun i => -f i) := by
    funext i; grind
  rw [h'] at h
  grind

theorem sumFin_sub {n : Nat} (f g : Fin n → Rat) :
    sumFin n (fun i => f i - g i) = sumFin n f - sumFin n g := by
  have h : (fun i => f i - g i) = (fun i => f i + (-g i)) := by funext i; grind
  rw [h, sumFin_add, sumFin_neg]
  grind

theorem sumFin_nonneg {n : Nat} {f : Fin n → Rat} (h : ∀ i, 0 ≤ f i) :
    0 ≤ sumFin n f := by
  induction n with
  | zero => simp [sumFin]
  | succ n ih =>
      simp only [sumFin]
      exact Rat.add_nonneg (ih (fun i => h i.castSucc)) (h (Fin.last n))

theorem sumFin_swap {n m : Nat} (f : Fin n → Fin m → Rat) :
    sumFin n (fun i => sumFin m (fun j => f i j)) =
    sumFin m (fun j => sumFin n (fun i => f i j)) := by
  induction n with
  | zero =>
      simp only [sumFin]
      have hz : sumFin m (fun _ => (0 : Rat)) = 0 := sumFin_zero m
      rw [hz]
  | succ n ih =>
      simp only [sumFin]
      rw [sumFin_add]
      rw [ih (fun i j => f i.castSucc j)]

theorem rat_sq_nonneg (x : Rat) : 0 ≤ x ^ 2 := by
  have h : x ^ 2 = x * x := by rw [Rat.pow_succ]; simp
  rw [h]
  rcases Rat.nonneg_total x with hx | hx
  · exact Rat.mul_nonneg hx hx
  · have : (-x) * (-x) = x * x := by grind
    rw [← this]
    exact Rat.mul_nonneg hx hx

/-! ## 2-tensor core: symmetric idempotents and the `A ⊗ A ≤ A ⊗ I` step -/

abbrev Mat (n : Nat) := Fin n → Fin n → Rat
abbrev Vec2 (n : Nat) := Fin n → Fin n → Rat

def qform1 {n : Nat} (A : Mat n) (u : Fin n → Rat) : Rat :=
  sumFin n (fun i => u i * sumFin n (fun j => A i j * u j))

def norm1 {n : Nat} (u : Fin n → Rat) : Rat := sumFin n (fun i => u i * u i)

def Sym {n : Nat} (A : Mat n) : Prop := ∀ i j, A j i = A i j

def Idem {n : Nat} (A : Mat n) : Prop :=
  ∀ i j, sumFin n (fun k => A i k * A k j) = A i j

theorem qform1_sym {n : Nat} {A : Mat n} (hA : Sym A) (u v : Fin n → Rat) :
    sumFin n (fun i => v i * sumFin n (fun j => A i j * u j)) =
    sumFin n (fun i => u i * sumFin n (fun j => A i j * v j)) := by
  calc
    sumFin n (fun i => v i * sumFin n (fun j => A i j * u j))
        = sumFin n (fun i => sumFin n (fun j => v i * (A i j * u j))) := by
          apply sumFin_congr; intro i; rw [sumFin_smul]
    _ = sumFin n (fun i => sumFin n (fun j => (A j i * v i) * u j)) := by
          apply sumFin_congr; intro i; apply sumFin_congr; intro j
          rw [hA j i]; grind
    _ = sumFin n (fun j => sumFin n (fun i => (A j i * v i) * u j)) := sumFin_swap _
    _ = sumFin n (fun j => u j * sumFin n (fun i => A j i * v i)) := by
          apply sumFin_congr; intro j
          rw [← sumFin_smul]
          apply sumFin_congr; intro i; grind

def dot2 {n : Nat} (u v : Vec2 n) : Rat :=
  sumFin n (fun i => sumFin n (fun j => u i j * v i j))

def norm2 {n : Nat} (u : Vec2 n) : Rat := dot2 u u

def applyLeft {n : Nat} (A : Mat n) (u : Vec2 n) : Vec2 n :=
  fun i j => sumFin n (fun k => A i k * u k j)

def applyTensor {n : Nat} (A : Mat n) (u : Vec2 n) : Vec2 n :=
  fun i j => sumFin n (fun k => A i k * sumFin n (fun l => A j l * u k l))

def vsub2 {n : Nat} (u v : Vec2 n) : Vec2 n := fun i j => u i j - v i j

def qLeft {n : Nat} (A : Mat n) (u : Vec2 n) : Rat := dot2 u (applyLeft A u)
def qTensor {n : Nat} (A : Mat n) (u : Vec2 n) : Rat := dot2 u (applyTensor A u)

theorem rat_mul_self_nonneg (x : Rat) : 0 ≤ x * x := by
  have h := rat_sq_nonneg x
  have hp : x ^ 2 = x * x := by rw [Rat.pow_succ]; simp
  rwa [hp] at h

theorem dot2_nonneg_self {n : Nat} (u : Vec2 n) : 0 ≤ dot2 u u := by
  unfold dot2
  apply sumFin_nonneg; intro i
  apply sumFin_nonneg; intro j
  exact rat_mul_self_nonneg (u i j)

theorem dot2_sub_right {n : Nat} (u v w : Vec2 n) :
    dot2 u (vsub2 v w) = dot2 u v - dot2 u w := by
  unfold dot2 vsub2
  rw [← sumFin_sub]
  apply sumFin_congr; intro i
  rw [← sumFin_sub]
  apply sumFin_congr; intro j
  grind

theorem dot2_comm {n : Nat} (u v : Vec2 n) : dot2 u v = dot2 v u := by
  unfold dot2
  apply sumFin_congr; intro i
  apply sumFin_congr; intro j
  grind

theorem dot2_sub_left {n : Nat} (u v w : Vec2 n) :
    dot2 (vsub2 u v) w = dot2 u w - dot2 v w := by
  rw [dot2_comm, dot2_sub_right, dot2_comm w u, dot2_comm w v]

theorem dot2_congr {n : Nat} {u v : Vec2 n} (h : ∀ i j, u i j = v i j) :
    dot2 u v = dot2 u u := by
  unfold dot2
  apply sumFin_congr; intro i
  apply sumFin_congr; intro j
  rw [h i j]

theorem dot2_add_right {n : Nat} (u v w : Vec2 n) :
    dot2 u (fun i j => v i j + w i j) = dot2 u v + dot2 u w := by
  unfold dot2
  rw [← sumFin_add]
  apply sumFin_congr; intro i
  rw [← sumFin_add]
  apply sumFin_congr; intro j
  grind

theorem dot2_smul_right {n : Nat} (c : Rat) (u v : Vec2 n) :
    dot2 u (fun i j => c * v i j) = c * dot2 u v := by
  unfold dot2
  rw [← sumFin_smul]
  apply sumFin_congr; intro i
  rw [← sumFin_smul]
  apply sumFin_congr; intro j
  grind

theorem dot2_applyLeft_self {n : Nat} {A : Mat n} (hSym : Sym A) (u v : Vec2 n) :
    dot2 v (applyLeft A u) = dot2 (applyLeft A v) u := by
  unfold dot2 applyLeft
  -- both sides to sums over (i, j, k) where A i k multiplies v k j and u i j
  have hL : sumFin n (fun i => sumFin n (fun j => v i j * sumFin n (fun k => A i k * u k j)))
      = sumFin n (fun i => sumFin n (fun j => sumFin n (fun k => v i j * (A i k * u k j)))) := by
    apply sumFin_congr; intro i; apply sumFin_congr; intro j; rw [sumFin_smul]
  rw [hL]
  have hL2 : sumFin n (fun i => sumFin n (fun j => sumFin n (fun k => v i j * (A i k * u k j))))
      = sumFin n (fun i => sumFin n (fun k => sumFin n (fun j => v i j * (A i k * u k j)))) := by
    apply sumFin_congr; intro i; exact sumFin_swap _
  rw [hL2]
  have hL3 : sumFin n (fun i => sumFin n (fun k => sumFin n (fun j => v i j * (A i k * u k j))))
      = sumFin n (fun k => sumFin n (fun i => sumFin n (fun j => v i j * (A i k * u k j)))) := sumFin_swap _
  rw [hL3]
  apply sumFin_congr; intro k
  calc
    sumFin n (fun i => sumFin n (fun j => v i j * (A i k * u k j)))
        = sumFin n (fun i => sumFin n (fun j => A k i * v i j * u k j)) := by
          apply sumFin_congr; intro i; apply sumFin_congr; intro j
          rw [hSym k i]; grind
    _ = sumFin n (fun j => sumFin n (fun i => A k i * v i j * u k j)) := sumFin_swap _
    _ = sumFin n (fun j => (sumFin n (fun i => A k i * v i j)) * u k j) := by
          apply sumFin_congr; intro j
          have := sumFin_smul (u k j) (fun i => A k i * v i j)
          calc
            sumFin n (fun i => A k i * v i j * u k j)
                = sumFin n (fun i => u k j * (A k i * v i j)) := by
                  apply sumFin_congr; intro i; grind
            _ = u k j * sumFin n (fun i => A k i * v i j) := this
            _ = (sumFin n (fun i => A k i * v i j)) * u k j := by grind

theorem applyLeft_comp {n : Nat} {A : Mat n} (hIdem : Idem A) (u : Vec2 n) :
    applyLeft A (applyLeft A u) = applyLeft A u := by
  funext i j
  unfold applyLeft
  calc
    sumFin n (fun k => A i k * sumFin n (fun l => A k l * u l j))
        = sumFin n (fun k => sumFin n (fun l => A i k * (A k l * u l j))) := by
          apply sumFin_congr; intro k; rw [sumFin_smul]
    _ = sumFin n (fun l => sumFin n (fun k => A i k * (A k l * u l j))) := sumFin_swap _
    _ = sumFin n (fun l => (sumFin n (fun k => A i k * A k l)) * u l j) := by
          apply sumFin_congr; intro l
          have hmul : sumFin n (fun k => A i k * (A k l * u l j)) =
              sumFin n (fun k => (A i k * A k l) * u l j) := by
            apply sumFin_congr; intro k; grind
          rw [hmul]
          have hs := sumFin_smul (u l j) (fun k => A i k * A k l)
          calc
            sumFin n (fun k => (A i k * A k l) * u l j)
                = sumFin n (fun k => u l j * (A i k * A k l)) := by
                  apply sumFin_congr; intro k; grind
            _ = u l j * sumFin n (fun k => A i k * A k l) := hs
            _ = (sumFin n (fun k => A i k * A k l)) * u l j := by grind
    _ = sumFin n (fun l => A i l * u l j) := by
          apply sumFin_congr; intro l; rw [hIdem i l]

def applyRight {n : Nat} (A : Mat n) (u : Vec2 n) : Vec2 n :=
  fun i j => sumFin n (fun l => A j l * u i l)

theorem dot2_applyRight_self {n : Nat} {A : Mat n} (hSym : Sym A) (u v : Vec2 n) :
    dot2 v (applyRight A u) = dot2 (applyRight A v) u := by
  unfold dot2 applyRight
  apply sumFin_congr; intro i
  have h1 : sumFin n (fun j => v i j * sumFin n (fun l => A j l * u i l))
      = sumFin n (fun j => sumFin n (fun l => v i j * (A j l * u i l))) := by
    apply sumFin_congr; intro j; rw [sumFin_smul]
  rw [h1, sumFin_swap]
  calc
    sumFin n (fun l => sumFin n (fun j => v i j * (A j l * u i l)))
        = sumFin n (fun l => sumFin n (fun j => A l j * v i j * u i l)) := by
          apply sumFin_congr; intro l; apply sumFin_congr; intro j
          rw [hSym l j]; grind
    _ = sumFin n (fun j => (sumFin n (fun l => A j l * v i l)) * u i j) := by
          apply sumFin_congr; intro j
          have hs := sumFin_smul (u i j) (fun l => A j l * v i l)
          calc
            sumFin n (fun l => A j l * v i l * u i j)
                = sumFin n (fun l => u i j * (A j l * v i l)) := by
                  apply sumFin_congr; intro l; grind
            _ = u i j * sumFin n (fun l => A j l * v i l) := hs
            _ = (sumFin n (fun l => A j l * v i l)) * u i j := by grind

theorem applyRight_comp {n : Nat} {A : Mat n} (hIdem : Idem A) (u : Vec2 n) :
    applyRight A (applyRight A u) = applyRight A u := by
  funext i j
  unfold applyRight
  calc
    sumFin n (fun k => A j k * sumFin n (fun l => A k l * u i l))
        = sumFin n (fun k => sumFin n (fun l => A j k * (A k l * u i l))) := by
          apply sumFin_congr; intro k; rw [sumFin_smul]
    _ = sumFin n (fun l => sumFin n (fun k => A j k * (A k l * u i l))) := sumFin_swap _
    _ = sumFin n (fun l => (sumFin n (fun k => A j k * A k l)) * u i l) := by
          apply sumFin_congr; intro l
          have hmul : sumFin n (fun k => A j k * (A k l * u i l)) =
              sumFin n (fun k => (A j k * A k l) * u i l) := by
            apply sumFin_congr; intro k; grind
          rw [hmul]
          have hs := sumFin_smul (u i l) (fun k => A j k * A k l)
          calc
            sumFin n (fun k => (A j k * A k l) * u i l)
                = sumFin n (fun k => u i l * (A j k * A k l)) := by
                  apply sumFin_congr; intro k; grind
            _ = u i l * sumFin n (fun k => A j k * A k l) := hs
            _ = (sumFin n (fun k => A j k * A k l)) * u i l := by grind
    _ = sumFin n (fun l => A j l * u i l) := by
          apply sumFin_congr; intro l; rw [hIdem j l]

theorem applyTensor_applyLeft_right {n : Nat} (A : Mat n) (u : Vec2 n) :
    applyTensor A u = applyLeft A (applyRight A u) := rfl

theorem left_right_comm {n : Nat} (A : Mat n) (u : Vec2 n) :
    applyLeft A (applyRight A u) = applyRight A (applyLeft A u) := by
  funext i j
  unfold applyLeft applyRight
  have h1 : sumFin n (fun k => A i k * sumFin n (fun l => A j l * u k l))
      = sumFin n (fun k => sumFin n (fun l => A i k * (A j l * u k l))) := by
    apply sumFin_congr; intro k; rw [sumFin_smul]
  rw [h1, sumFin_swap]
  apply sumFin_congr; intro l
  have h2 : sumFin n (fun k => A i k * (A j l * u k l)) =
      sumFin n (fun k => A j l * (A i k * u k l)) := by
    apply sumFin_congr; intro k; grind
  rw [h2, sumFin_smul]

theorem applyTensor_self {n : Nat} {A : Mat n} (hSym : Sym A) (u v : Vec2 n) :
    dot2 v (applyTensor A u) = dot2 (applyTensor A v) u := by
  rw [applyTensor_applyLeft_right, dot2_applyLeft_self hSym]
  rw [dot2_applyRight_self hSym]
  rw [← left_right_comm]
  rw [← applyTensor_applyLeft_right]

theorem applyLeft_applyTensor {n : Nat} {A : Mat n} (hIdem : Idem A) (u : Vec2 n) :
    applyLeft A (applyTensor A u) = applyTensor A u := by
  rw [applyTensor_applyLeft_right]
  exact applyLeft_comp hIdem (applyRight A u)

theorem applyTensor_applyLeft {n : Nat} {A : Mat n} (hIdem : Idem A) (u : Vec2 n) :
    applyTensor A (applyLeft A u) = applyTensor A u := by
  calc
    applyTensor A (applyLeft A u)
        = applyLeft A (applyRight A (applyLeft A u)) := rfl
    _ = applyRight A (applyLeft A (applyLeft A u)) := left_right_comm A (applyLeft A u)
    _ = applyRight A (applyLeft A u) := by rw [applyLeft_comp hIdem]
    _ = applyLeft A (applyRight A u) := (left_right_comm A u).symm
    _ = applyTensor A u := rfl

theorem applyTensor_comp {n : Nat} {A : Mat n} (hIdem : Idem A) (u : Vec2 n) :
    applyTensor A (applyTensor A u) = applyTensor A u := by
  calc
    applyTensor A (applyTensor A u)
        = applyLeft A (applyRight A (applyLeft A (applyRight A u))) := rfl
    _ = applyRight A (applyLeft A (applyLeft A (applyRight A u))) :=
          left_right_comm A (applyLeft A (applyRight A u))
    _ = applyRight A (applyLeft A (applyRight A u)) := by rw [applyLeft_comp hIdem]
    _ = applyLeft A (applyRight A (applyRight A u)) :=
          (left_right_comm A (applyRight A u)).symm
    _ = applyLeft A (applyRight A u) := by rw [applyRight_comp hIdem]
    _ = applyTensor A u := rfl

theorem qLeft_comp {n : Nat} {A : Mat n} (hIdem : Idem A) (u : Vec2 n) :
    dot2 u (applyLeft A (applyLeft A u)) = qLeft A u := by
  rw [applyLeft_comp hIdem]; rfl

theorem applyLeft_sub {n : Nat} (A : Mat n) (u v : Vec2 n) :
    applyLeft A (vsub2 u v) = vsub2 (applyLeft A u) (applyLeft A v) := by
  funext i j
  unfold applyLeft vsub2
  have h : sumFin n (fun k => A i k * (u k j - v k j)) =
      sumFin n (fun k => A i k * u k j - A i k * v k j) := by
    apply sumFin_congr; intro k; grind
  rw [h, sumFin_sub]

theorem applyTensor_sub {n : Nat} (A : Mat n) (u v : Vec2 n) :
    applyTensor A (vsub2 u v) = vsub2 (applyTensor A u) (applyTensor A v) := by
  funext i j
  unfold applyTensor vsub2
  have hrow : ∀ k, sumFin n (fun l => A j l * (u k l - v k l)) =
      sumFin n (fun l => A j l * u k l) - sumFin n (fun l => A j l * v k l) := by
    intro k
    have h : sumFin n (fun l => A j l * (u k l - v k l)) =
        sumFin n (fun l => A j l * u k l - A j l * v k l) := by
      apply sumFin_congr; intro l; grind
    rw [h, sumFin_sub]
  have h : sumFin n (fun k => A i k * sumFin n (fun l => A j l * (u k l - v k l))) =
      sumFin n (fun k => A i k * (sumFin n (fun l => A j l * u k l) - sumFin n (fun l => A j l * v k l))) := by
    apply sumFin_congr; intro k; rw [hrow k]
  rw [h]
  have h2 : sumFin n (fun k => A i k * (sumFin n (fun l => A j l * u k l) - sumFin n (fun l => A j l * v k l))) =
      sumFin n (fun k => A i k * sumFin n (fun l => A j l * u k l) - A i k * sumFin n (fun l => A j l * v k l)) := by
    apply sumFin_congr; intro k; grind
  rw [h2, sumFin_sub]

theorem dot2_applyTensor_le_left {n : Nat} {A : Mat n} (hSym : Sym A) (hIdem : Idem A) (u : Vec2 n) :
    qTensor A u ≤ qLeft A u := by
  let D : Vec2 n → Vec2 n := fun v => vsub2 (applyLeft A v) (applyTensor A v)
  have hDlin : D u = vsub2 (applyLeft A u) (applyTensor A u) := rfl
  have hdiff : dot2 u (D u) = qLeft A u - qTensor A u := by
    unfold D qLeft qTensor
    exact dot2_sub_right u (applyLeft A u) (applyTensor A u)
  have hDsym : ∀ v w, dot2 v (D w) = dot2 (D v) w := by
    intro v w
    unfold D
    rw [dot2_sub_right, dot2_sub_left]
    rw [dot2_applyLeft_self hSym, applyTensor_self hSym]
  have hDidem : ∀ v, D (D v) = D v := by
    intro v
    unfold D
    rw [applyLeft_sub, applyTensor_sub]
    rw [applyLeft_comp hIdem]
    rw [applyLeft_applyTensor hIdem]
    rw [applyTensor_applyLeft hIdem]
    rw [applyTensor_comp hIdem]
    funext i j
    unfold vsub2
    grind
  have hqD : dot2 u (D u) = dot2 (D u) (D u) := by
    calc
      dot2 u (D u) = dot2 u (D (D u)) := by rw [hDidem u]
      _ = dot2 (D u) (D u) := hDsym u (D u)
  have hself : 0 ≤ dot2 (D u) (D u) := dot2_nonneg_self (D u)
  have hsub : 0 ≤ qLeft A u - qTensor A u := by
    rw [← hdiff, hqD]; exact hself
  have h2 := (Rat.add_le_add_right (c := qTensor A u)).mpr hsub
  grind

theorem rat_natCast_nonneg (m : Nat) : 0 ≤ (m : Rat) := by
  induction m with
  | zero => simp
  | succ m ih =>
      have hcast : ((m + 1 : Nat) : Rat) = (m : Rat) + 1 := by simp
      rw [hcast]; grind

theorem rat_natCast_pos {m : Nat} (hm : 0 < m) : 0 < (m : Rat) := by
  cases m with
  | zero => omega
  | succ m =>
      have hcast : ((m + 1 : Nat) : Rat) = (m : Rat) + 1 := by simp
      rw [hcast]
      have h0 := rat_natCast_nonneg m
      grind

theorem sumFin_le {n : Nat} {f g : Fin n → Rat} (h : ∀ i, f i ≤ g i) :
    sumFin n f ≤ sumFin n g := by
  induction n with
  | zero => simp [sumFin]
  | succ n ih =>
      simp only [sumFin]
      have h1 := ih (fun i => h i.castSucc)
      have h2 := h (Fin.last n)
      grind

theorem qLeft_column {n : Nat} (A : Mat n) (u : Vec2 n) :
    qLeft A u = sumFin n (fun j => qform1 A (fun i => u i j)) := by
  unfold qLeft dot2 applyLeft qform1
  exact sumFin_swap (fun i j => u i j * sumFin n (fun k => A i k * u k j))

theorem norm2_column {n : Nat} (u : Vec2 n) :
    norm2 u = sumFin n (fun j => norm1 (fun i => u i j)) := by
  unfold norm2 dot2 norm1
  exact sumFin_swap (fun i j => u i j * u i j)

/-- Averaged 2-tensor inequality: if the first-chaos projections satisfy the averaged
quadratic-form bound `m⁻¹ Σ_x ⟨w, P_x w⟩ ≤ λ ‖w‖²`, then the averaged tensor squares
obey the same bound on `Vec2`. This is the exact algebraic core of the all-chaos step. -/
theorem averaged_tensor_bound {n m : Nat} (hm : 0 < m)
    (P : Fin m → Mat n)
    (hSym : ∀ x, Sym (P x)) (hIdem : ∀ x, Idem (P x))
    (lam : Rat)
    (hBound : ∀ w : Fin n → Rat,
      ((m : Rat)⁻¹) * sumFin m (fun x => qform1 (P x) w) ≤ lam * norm1 w)
    (u : Vec2 n) :
    ((m : Rat)⁻¹) * sumFin m (fun x => qTensor (P x) u) ≤ lam * norm2 u := by
  have hmR : 0 < (m : Rat) := rat_natCast_pos hm
  have hinv : 0 ≤ ((m : Rat)⁻¹) := Rat.le_of_lt ((Rat.inv_pos).mpr hmR)
  have hsumle : sumFin m (fun x => qTensor (P x) u) ≤
      sumFin m (fun x => qLeft (P x) u) :=
    sumFin_le (fun x => dot2_applyTensor_le_left (hSym x) (hIdem x) u)
  have hstep1 := Rat.mul_le_mul_of_nonneg_left hsumle hinv
  have hqleft : sumFin m (fun x => qLeft (P x) u) =
      sumFin n (fun j => sumFin m (fun x => qform1 (P x) (fun i => u i j))) := by
    have hfun : (fun x => qLeft (P x) u) =
        (fun x => sumFin n (fun j => qform1 (P x) (fun i => u i j))) := by
      funext x; exact qLeft_column (P x) u
    rw [hfun]
    exact sumFin_swap (fun x j => qform1 (P x) (fun i => u i j))
  have hcols : ∀ j : Fin n,
      sumFin m (fun x => qform1 (P x) (fun i => u i j)) ≤
      (m : Rat) * (lam * norm1 (fun i => u i j)) := by
    intro j
    have hb := hBound (fun i => u i j)
    have hmul := Rat.mul_le_mul_of_nonneg_left hb (Rat.le_of_lt hmR)
    have hl : (m : Rat) * (((m : Rat)⁻¹) *
        sumFin m (fun x => qform1 (P x) (fun i => u i j))) =
        sumFin m (fun x => qform1 (P x) (fun i => u i j)) := by
      rw [← Rat.mul_assoc, Rat.mul_inv_cancel _ (Rat.ne_of_gt hmR), Rat.one_mul]
    rwa [hl] at hmul
  have hcolsSum : sumFin n (fun j => sumFin m (fun x => qform1 (P x) (fun i => u i j))) ≤
      sumFin n (fun j => (m : Rat) * (lam * norm1 (fun i => u i j))) :=
    sumFin_le hcols
  have hfactor : sumFin n (fun j => (m : Rat) * (lam * norm1 (fun i => u i j))) =
      (m : Rat) * (lam * norm2 u) := by
    have h1 : sumFin n (fun j => (m : Rat) * (lam * norm1 (fun i => u i j))) =
        (m : Rat) * sumFin n (fun j => lam * norm1 (fun i => u i j)) :=
      sumFin_smul (m : Rat) (fun j => lam * norm1 (fun i => u i j))
    have h2 : sumFin n (fun j => lam * norm1 (fun i => u i j)) =
        lam * sumFin n (fun j => norm1 (fun i => u i j)) :=
      sumFin_smul lam (fun j => norm1 (fun i => u i j))
    rw [h1, h2, ← norm2_column u]
  have hS2le : sumFin n (fun j => sumFin m (fun x => qform1 (P x) (fun i => u i j))) ≤
      (m : Rat) * (lam * norm2 u) := by
    rw [← hfactor]; exact hcolsSum
  rw [hqleft] at hstep1
  have hstep2 := Rat.mul_le_mul_of_nonneg_left hS2le hinv
  have hfin := Rat.le_trans hstep1 hstep2
  have hrhs : ((m : Rat)⁻¹) * ((m : Rat) * (lam * norm2 u)) = lam * norm2 u := by
    rw [← Rat.mul_assoc, Rat.inv_mul_cancel _ (Rat.ne_of_gt hmR), Rat.one_mul]
  rwa [hrhs] at hfin

/-! ## Exact integer/rational certificates from the campaign sharpness/boundary audit -/

def sumFinI : (n : Nat) → (Fin n → Int) → Int
  | 0, _ => 0
  | n + 1, f => sumFinI n (fun i => f i.castSucc) + f (Fin.last n)

def C4i : Fin 4 → Fin 4 → Int := fun i j => if i = j then 5 else 1
def A4i : Fin 4 → Fin 4 → Int := fun i j => if i = j then 7 else -1

theorem fin_cases4 {P : Fin 4 → Prop} (h0 : P 0) (h1 : P 1) (h2 : P 2) (h3 : P 3) :
    ∀ i, P i := by
  intro i
  have hi := i.isLt
  have hc : i.val = 0 ∨ i.val = 1 ∨ i.val = 2 ∨ i.val = 3 := by omega
  rcases hc with h | h | h | h
  · have e : i = 0 := Fin.ext h; rw [e]; exact h0
  · have e : i = 1 := Fin.ext h; rw [e]; exact h1
  · have e : i = 2 := Fin.ext h; rw [e]; exact h2
  · have e : i = 3 := Fin.ext h; rw [e]; exact h3

theorem A4i_mul_C4i : ∀ i j : Fin 4,
    sumFinI 4 (fun k => A4i i k * C4i k j) = (if i = j then 32 else 0) := by
  apply fin_cases4 <;> apply fin_cases4 <;> decide

theorem A4i_diag : A4i 0 0 = 7 ∧ A4i 1 1 = 7 ∧ A4i 2 2 = 7 ∧ A4i 3 3 = 7 := by
  decide

theorem sharp_N4_inverse_scale :
    (8 * 7 : Int) = 56 ∧ (4 * 8 : Int) = 32 := by
  decide

def parityStates : Fin 4 → Fin 3 → Rat
  | 0, 0 => 1  | 0, 1 => 1  | 0, 2 => 1
  | 1, 0 => 1  | 1, 1 => -1 | 1, 2 => -1
  | 2, 0 => -1 | 2, 1 => 1  | 2, 2 => -1
  | 3, 0 => -1 | 3, 1 => -1 | 3, 2 => 1

theorem parity_cov_identity : ∀ i j : Fin 3,
    (1 / 4 : Rat) * sumFin 4 (fun s => parityStates s i * parityStates s j) =
      (if i = j then 1 else 0) := by
  intro i j
  simp [sumFin, parityStates]
  grind

theorem parity_fibers_deterministic : ∀ (om : Fin 3) (s s' : Fin 4),
    (∀ j : Fin 3, j ≠ om → parityStates s j = parityStates s' j) →
    parityStates s om = parityStates s' om := by
  decide

theorem parity_var_X0 : (1 / 4 : Rat) * sumFin 4 (fun s => parityStates s 0 * parityStates s 0) = 1 := by
  simp [sumFin, parityStates]
  grind

end C21
