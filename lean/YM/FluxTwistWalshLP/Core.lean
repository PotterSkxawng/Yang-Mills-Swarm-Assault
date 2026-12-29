import Init
import YM.FluxTwistWalshLP.CertData

/-!
# YM.FluxTwistWalshLP.Core - machine-checked rational core of the Z_2^3 flux/twist algebra

Campaign C04 (earlier report, F1).  Pure Lean 4 (`import Init` only, no Mathlib, no
`sorry`, no `axiom`, no `native_decide`).  Every statement is finite rational
algebra on the centre group K = Z_2^3; nothing here is an actual 4D SU(2)
Wilson theorem.

Main results:
* `walsh_inv`, `d_eq`, `flux_identity`, `pflux_eq_eighth`: exact finite
  Walsh dictionary and master flux/twist identities.
* `weak_duality`: exact rational LP weak duality on 7 flux variables.
* `certList_verify_all` (kernel `decide`): all 127 nonempty twist subsets carry
  valid primal/dual rational certificates or an orthogonal blind witness; all
  `K_S` values lie in `{3/2, 5/4, 1, 7/8}`.
* `cert_upper_bound`: for every spanning certified subset S,
  `d_k <= eps` on S implies `p_flux <= K_S * eps`.
* `blind_no_bound`: every non-spanning certified subset admits a hidden sector
  with `d_k = 0` on S and arbitrary positive `p_flux` (no finite `K_S`).
* `cert_sharp`: every certified primal vertex is attained by an explicit
  probability vector, so `K_S` is optimal.
* `threshold_rat`: the rational threshold implication
  `z <= A`, `p_flux <= (delta - A)/(1 + delta)` => `z + phi <= delta`.
-/

namespace YM.FluxTwistWalshLP

/-! ## Z_2^3 arithmetic, Walsh characters and sector sums -/

/-- Bit `i` of `n`. -/
def bit (n i : Nat) : Nat := (n / 2 ^ i) % 2

/-- F_2 pairing `k . e` on the three bits (values 0 or 1 for k,e < 8). -/
def dotN (k e : Nat) : Nat :=
  (bit k 0 * bit e 0 + bit k 1 * bit e 1 + bit k 2 * bit e 2) % 2

/-- Walsh character `chi_e(k) = (-1)^{k.e}` as a rational. -/
def chi (e k : Nat) : Rat := if dotN k e = 0 then (1 : Rat) else (-1 : Rat)

/-- Explicit sum over the eight group elements `0..7`. -/
def sum8 (f : Nat → Rat) : Rat :=
  f 0 + f 1 + f 2 + f 3 + f 4 + f 5 + f 6 + f 7

theorem sum8_congr {f g : Nat → Rat} (h : ∀ i, i < 8 → f i = g i) :
    sum8 f = sum8 g := by
  simp only [sum8]
  rw [h 0 (by decide), h 1 (by decide), h 2 (by decide), h 3 (by decide),
      h 4 (by decide), h 5 (by decide), h 6 (by decide), h 7 (by decide)]

/-- Scaling a finite sum by a rational. -/
theorem sum8_mul_left (a : Rat) (f : Nat → Rat) :
    sum8 (fun i => a * f i) = a * sum8 f := by
  simp only [sum8]
  rw [Rat.mul_add, Rat.mul_add, Rat.mul_add, Rat.mul_add, Rat.mul_add, Rat.mul_add,
      Rat.mul_add]

/-- Indicator of a Bool as a rational `0` or `1`. -/
def ind (b : Bool) : Rat := if b then 1 else 0

/-- Unnormalised Fourier/twist trace `R_k = sum_e chi_e(k) p_e`. -/
def R (p : Nat → Rat) (k : Nat) : Rat := sum8 (fun e => chi e k * p e)

/-- Twist defect `d_k = 1 - r_k = 2 sum_{e: k.e=1} p_e`. -/
def d (p : Nat → Rat) (k : Nat) : Rat :=
  2 * sum8 (fun e => ind (dotN k e == 1) * p e)

/-- Total non-zero-flux weight `sum_{e != 0} p_e`. -/
def pflux (p : Nat → Rat) : Rat :=
  sum8 (fun e => ind (e != 0) * p e)

/-- Probability vector on the eight sectors. -/
def IsProb (p : Nat → Rat) : Prop :=
  (∀ e, e < 8 → 0 ≤ p e) ∧ sum8 p = 1

theorem lt8_cases {n : Nat} (h : n < 8) :
    n = 0 ∨ n = 1 ∨ n = 2 ∨ n = 3 ∨ n = 4 ∨ n = 5 ∨ n = 6 ∨ n = 7 := by omega

/-! ## Walsh inversion and master flux/twist identities -/

/-- Walsh inversion: `8 p_e = sum_k chi_e(k) R_k`. -/
theorem walsh_inv (p : Nat → Rat) (e : Nat) (he : e < 8) :
    8 * p e = sum8 (fun k => chi e k * R p k) := by
  rcases lt8_cases he with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
    simp [sum8, R, chi, dotN, bit] <;> grind

/-- Twist defect identity: `sum p - R_k = 2 sum_{e: k.e=1} p_e`. -/
theorem d_eq (p : Nat → Rat) (k : Nat) (hk : k < 8) :
    sum8 p - R p k = d p k := by
  rcases lt8_cases hk with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
    simp [sum8, R, d, chi, dotN, bit, ind] <;> grind

/-- Master flux identity: `8 p_flux = sum_{k != 0} (sum p - R_k)`. -/
theorem flux_identity (p : Nat → Rat) :
    8 * pflux p = sum8 (fun k => ind (k != 0) * (sum8 p - R p k)) := by
  simp [sum8, pflux, R, chi, dotN, bit, ind]
  grind

/-- Normalised master flux identity: `p_flux = (1/8) sum_{k != 0} d_k`. -/
theorem pflux_eq_eighth (p : Nat → Rat) (hp : IsProb p) :
    pflux p = (1 / 8 : Rat) * sum8 (fun k => ind (k != 0) * d p k) := by
  have hf := flux_identity p
  have hde : sum8 (fun k => ind (k != 0) * (sum8 p - R p k))
      = sum8 (fun k => ind (k != 0) * d p k) := by
    apply sum8_congr
    intro k hk
    by_cases h0 : k = 0
    · subst h0; simp [ind]
    · rw [d_eq p k hk]
  rw [hde] at hf
  grind

/-! ## Subset membership and certificate checker -/

/-- Bit `k` of mask `m` (only `1 <= k <= 7` are used). -/
def mem (m k : Nat) : Bool :=
  decide (1 ≤ k) && decide (k ≤ 7) && decide ((m / 2 ^ (k - 1)) % 2 = 1)

/-- Dual left-hand side `sum_{k in S} y_k 1_{k.e=1}` (without the factor 2). -/
def dualLHS (m : Nat) (y : Nat → Rat) (e : Nat) : Rat :=
  sum8 (fun k => ind (mem m k) * ind (dotN k e == 1) * y k)

def checkDual (c : Cert) : Bool :=
  (List.range 8).all (fun k => decide (0 ≤ c.y k) && (mem c.mask k || c.y k == 0))
  && (List.range 8).all (fun e => decide (e = 0) || decide (1 ≤ 2 * dualLHS c.mask c.y e))
  && (c.kval == sum8 (fun k => ind (mem c.mask k) * c.y k))

def checkPrimal (c : Cert) : Bool :=
  (List.range 8).all (fun e => decide (0 ≤ c.x e))
  && (List.range 8).all (fun k => (mem c.mask k == false) || decide (d c.x k ≤ 1))
  && (c.kval == sum8 (fun e => ind (e != 0) * c.x e))

def checkBlind (c : Cert) : Bool :=
  decide (c.orth ≠ 0) && decide (c.orth < 8)
  && (List.range 8).all (fun k => (mem c.mask k == false) || decide (dotN k c.orth = 0))
  && (c.kval == 0)
  && (List.range 8).all (fun k => c.y k == 0 && c.x k == 0)

def verifyCert (c : Cert) : Bool :=
  if c.spanning then checkDual c && checkPrimal c && decide (0 < c.kval) else checkBlind c

def masksCovered : Bool :=
  (List.range 127).all (fun i => certList.any (fun c => c.mask == i + 1))

def allKTable : Bool :=
  certList.all (fun c =>
    if c.spanning then
      (c.kval == ((3 : Rat) / 2) || c.kval == ((5 : Rat) / 4) ||
        c.kval == 1 || c.kval == ((7 : Rat) / 8))
    else c.kval == 0)

def certsOk : Bool :=
  ((certList.length == 127) && masksCovered) && (certList.all verifyCert) && allKTable

/-- Number of entries of `certList` whose value `kval` equals `v`. -/
def tally (v : Rat) : Nat :=
  certList.foldl (fun n c => if c.kval == v then n + 1 else n) 0

set_option maxRecDepth 1000000

/-- Kernel check: every one of the 127 entries passes `verifyCert`, every mask
`1..127` occurs, and every spanning `K_S` lies in `{3/2, 5/4, 1, 7/8}`. -/
theorem certsOk_true : certsOk = true := by decide +kernel

/-- Kernel-checked `K_S` distribution matching the audited inherited table:
35 blind (0), 28×3/2, 28×5/4, 35×1, 1×7/8. -/
theorem certStats_true :
    tally 0 = 35 ∧ tally ((3 : Rat) / 2) = 28 ∧ tally ((5 : Rat) / 4) = 28 ∧
      tally 1 = 35 ∧ tally ((7 : Rat) / 8) = 1 := by
  decide +kernel

theorem certList_verify_all : certList.all verifyCert = true := by
  have h := certsOk_true
  simp only [certsOk, Bool.and_eq_true] at h
  exact h.1.2

theorem masksCovered_true : masksCovered = true := by
  have h := certsOk_true
  simp only [certsOk, Bool.and_eq_true] at h
  exact h.1.1.2

theorem allKTable_true : allKTable = true := by
  have h := certsOk_true
  simp only [certsOk, Bool.and_eq_true] at h
  exact h.2

theorem certList_verify (c : Cert) (hc : c ∈ certList) : verifyCert c = true :=
  (List.all_eq_true.mp certList_verify_all) c hc

theorem range_all_true {p : Nat → Bool} {n i : Nat}
    (h : (List.range n).all p = true) (hi : i < n) : p i = true := by
  have hmem : i ∈ List.range n := List.mem_range.mpr hi
  exact (List.all_eq_true.mp h) i hmem

theorem mask_cert_exists (m : Nat) (h1 : 1 ≤ m) (h2 : m ≤ 127) :
    ∃ c ∈ certList, c.mask = m ∧ verifyCert c = true := by
  have hm : m - 1 < 127 := by omega
  have h := range_all_true masksCovered_true hm
  have h' : (m - 1) + 1 = m := by omega
  rw [h'] at h
  have hx : ∃ c ∈ certList, (c.mask == m) = true := List.any_eq_true.mp h
  rcases hx with ⟨c, hc, hcm⟩
  exact ⟨c, hc, eq_of_beq hcm, certList_verify c hc⟩

/-! ## Specification of the Bool certificate checkers -/

theorem checkDual_parts {c : Cert} (h : checkDual c = true) :
    ((List.range 8).all (fun k => decide (0 ≤ c.y k) && (mem c.mask k || c.y k == 0)) = true)
    ∧ ((List.range 8).all (fun e => decide (e = 0) || decide (1 ≤ 2 * dualLHS c.mask c.y e)) = true)
    ∧ (c.kval == sum8 (fun k => ind (mem c.mask k) * c.y k)) = true := by
  simp only [checkDual, Bool.and_eq_true] at h
  exact ⟨h.1.1, h.1.2, h.2⟩

theorem checkDual_y_nonneg {c : Cert} (h : checkDual c = true) {k : Nat} (hk : k < 8) :
    0 ≤ c.y k := by
  have h1 := range_all_true (checkDual_parts h).1 hk
  have h2 : (decide (0 ≤ c.y k) && (mem c.mask k || c.y k == 0)) = true := h1
  exact of_decide_eq_true (Bool.and_eq_true _ _ |>.mp h2).1

theorem checkDual_y_zero {c : Cert} (h : checkDual c = true) {k : Nat} (hk : k < 8)
    (hm : mem c.mask k = false) : c.y k = 0 := by
  have h1 := range_all_true (checkDual_parts h).1 hk
  have h2 : (mem c.mask k || c.y k == 0) = true :=
    (Bool.and_eq_true _ _ |>.mp h1).2
  simp [hm] at h2
  exact h2

theorem checkDual_ineq {c : Cert} (h : checkDual c = true) {e : Nat} (he : e < 8)
    (he0 : e ≠ 0) : 1 ≤ 2 * dualLHS c.mask c.y e := by
  have h1 := range_all_true (checkDual_parts h).2.1 he
  simp [he0] at h1
  exact h1

theorem checkDual_obj {c : Cert} (h : checkDual c = true) :
    c.kval = sum8 (fun k => ind (mem c.mask k) * c.y k) :=
  eq_of_beq (checkDual_parts h).2.2

theorem checkPrimal_parts {c : Cert} (h : checkPrimal c = true) :
    ((List.range 8).all (fun e => decide (0 ≤ c.x e)) = true)
    ∧ ((List.range 8).all (fun k => (mem c.mask k == false) || decide (d c.x k ≤ 1)) = true)
    ∧ (c.kval == sum8 (fun e => ind (e != 0) * c.x e)) = true := by
  simp only [checkPrimal, Bool.and_eq_true] at h
  exact ⟨h.1.1, h.1.2, h.2⟩

theorem checkPrimal_x_nonneg {c : Cert} (h : checkPrimal c = true) {e : Nat} (he : e < 8) :
    0 ≤ c.x e := by
  have h1 := range_all_true (checkPrimal_parts h).1 he
  exact of_decide_eq_true h1

theorem checkPrimal_feas {c : Cert} (h : checkPrimal c = true) {k : Nat} (hk : k < 8)
    (hm : mem c.mask k = true) : d c.x k ≤ 1 := by
  have h1 := range_all_true (checkPrimal_parts h).2.1 hk
  have h2 : ((mem c.mask k == false) || decide (d c.x k ≤ 1)) = true := h1
  simp [hm] at h2
  exact h2

theorem checkPrimal_obj {c : Cert} (h : checkPrimal c = true) :
    c.kval = sum8 (fun e => ind (e != 0) * c.x e) :=
  eq_of_beq (checkPrimal_parts h).2.2

theorem checkBlind_parts {c : Cert} (h : checkBlind c = true) :
    c.orth ≠ 0 ∧ c.orth < 8
    ∧ ((List.range 8).all (fun k => (mem c.mask k == false) || decide (dotN k c.orth = 0)) = true)
    ∧ c.kval = 0
    ∧ ((List.range 8).all (fun k => c.y k == 0 && c.x k == 0) = true) := by
  simp only [checkBlind, Bool.and_eq_true, and_assoc] at h
  rcases h with ⟨h1, h2, h3, h4, h5⟩
  exact ⟨of_decide_eq_true h1, of_decide_eq_true h2, h3, eq_of_beq h4, h5⟩

theorem checkBlind_orth {c : Cert} (h : checkBlind c = true) {k : Nat} (hk : k < 8)
    (hm : mem c.mask k = true) : dotN k c.orth = 0 := by
  have h1 := range_all_true (checkBlind_parts h).2.2.1 hk
  have h2 : ((mem c.mask k == false) || decide (dotN k c.orth = 0)) = true := h1
  simp [hm] at h2
  exact h2

theorem verifyCert_spanning_checkDual {c : Cert} (h : verifyCert c = true)
    (hs : c.spanning = true) : checkDual c = true := by
  simp [verifyCert, hs] at h
  exact h.1.1

theorem verifyCert_spanning_checkPrimal {c : Cert} (h : verifyCert c = true)
    (hs : c.spanning = true) : checkPrimal c = true := by
  simp [verifyCert, hs] at h
  exact h.1.2

theorem verifyCert_blind_checkBlind {c : Cert} (h : verifyCert c = true)
    (hs : c.spanning = false) : checkBlind c = true := by
  simp [verifyCert, hs] at h
  exact h

/-! ## Weak duality and the spanning upper bound -/

theorem sum8_mono {f g : Nat → Rat} (h : ∀ i, i < 8 → f i ≤ g i) : sum8 f ≤ sum8 g := by
  have h0 := h 0 (by decide); have h1 := h 1 (by decide); have h2 := h 2 (by decide)
  have h3 := h 3 (by decide); have h4 := h 4 (by decide); have h5 := h 5 (by decide)
  have h6 := h 6 (by decide); have h7 := h 7 (by decide)
  simp only [sum8]
  grind

/-- Exact rational LP weak duality: any nonnegative dual vector `y` whose
constraints cover every `e != 0` bounds `p_flux <= (sum y) * eps` whenever
`d_k <= eps` on the support of `y`. -/
theorem weak_duality (S : Nat) (y : Nat → Rat) (K eps : Rat)
    (hy0 : ∀ k, k < 8 → 0 ≤ y k)
    (hyS : ∀ k, k < 8 → mem S k = false → y k = 0)
    (hyDual : ∀ e, e < 8 → e ≠ 0 → 1 ≤ 2 * dualLHS S y e)
    (hK : K = sum8 (fun k => ind (mem S k) * y k))
    (p : Nat → Rat) (hp0 : ∀ e, e < 8 → 0 ≤ p e)
    (hd : ∀ k, k < 8 → mem S k = true → d p k ≤ eps) :
    pflux p ≤ K * eps := by
  have hterm : ∀ e, e < 8 → ind (e != 0) * p e ≤ p e * (2 * dualLHS S y e) := by
    intro e he
    by_cases he0 : e = 0
    · subst he0
      have hz : dualLHS S y 0 = 0 := by
        simp [dualLHS, sum8, ind, dotN, bit]
        grind
      rw [hz]
      simp [ind]
    · have h1 := hyDual e he he0
      have hp := hp0 e he
      have hmul := Rat.mul_le_mul_of_nonneg_left h1 hp
      have hind : ind (e != 0) = 1 := by simp [ind, he0]
      rw [hind, Rat.one_mul]
      simpa using hmul
  have hA : pflux p ≤ sum8 (fun e => p e * (2 * dualLHS S y e)) := by
    apply sum8_mono
    intro e he
    exact hterm e he
  have hyind : ∀ k, k < 8 → y k = y k * ind (mem S k) := by
    intro k hk
    by_cases hm : mem S k = true
    · have hind : ind (mem S k) = 1 := by simp [ind, hm]
      rw [hind, Rat.mul_one]
    · have hmf : mem S k = false := by
        cases h : mem S k
        · rfl
        · exact False.elim (hm h)
      have hyz := hyS k hk hmf
      have hiz : ind (mem S k) = 0 := by simp [ind, hmf]
      simp [hyz, hiz]
  have hswap : sum8 (fun e => p e * (2 * dualLHS S y e))
      = sum8 (fun k => y k * d p k) := by
    simp only [sum8, dualLHS, d]
    rw [hyind 0 (by decide), hyind 1 (by decide), hyind 2 (by decide),
        hyind 3 (by decide), hyind 4 (by decide), hyind 5 (by decide),
        hyind 6 (by decide), hyind 7 (by decide)]
    grind
  have hB : sum8 (fun k => y k * d p k) ≤ sum8 (fun k => y k * eps) := by
    apply sum8_mono
    intro k hk
    by_cases hm : mem S k = true
    · exact Rat.mul_le_mul_of_nonneg_left (hd k hk hm) (hy0 k hk)
    · have hmf : mem S k = false := by
        cases h : mem S k
        · rfl
        · exact False.elim (hm h)
      rw [hyS k hk hmf]
      grind
  have hC : sum8 (fun k => y k * eps) = K * eps := by
    rw [hK]
    simp only [sum8]
    rw [hyind 0 (by decide), hyind 1 (by decide), hyind 2 (by decide),
        hyind 3 (by decide), hyind 4 (by decide), hyind 5 (by decide),
        hyind 6 (by decide), hyind 7 (by decide)]
    grind
  calc pflux p ≤ sum8 (fun e => p e * (2 * dualLHS S y e)) := hA
    _ = sum8 (fun k => y k * d p k) := hswap
    _ ≤ sum8 (fun k => y k * eps) := hB
    _ = K * eps := hC

/-- Certified spanning twist bound: every spanning subset in `certList`
satisfies `p_flux <= K_S * eps` under `d_k <= eps` on `S`. -/
theorem cert_upper_bound (c : Cert) (hc : c ∈ certList) (hs : c.spanning = true)
    (p : Nat → Rat) (hp : IsProb p) (eps : Rat)
    (hd : ∀ k, k < 8 → mem c.mask k = true → d p k ≤ eps) :
    pflux p ≤ c.kval * eps := by
  have hver := certList_verify c hc
  have hdcheck := verifyCert_spanning_checkDual hver hs
  have hy0 : ∀ k, k < 8 → 0 ≤ c.y k := fun k hk => checkDual_y_nonneg hdcheck hk
  have hyS : ∀ k, k < 8 → mem c.mask k = false → c.y k = 0 :=
    fun k hk hm => checkDual_y_zero hdcheck hk hm
  have hyDual : ∀ e, e < 8 → e ≠ 0 → 1 ≤ 2 * dualLHS c.mask c.y e :=
    fun e he he0 => checkDual_ineq hdcheck he he0
  have hK : c.kval = sum8 (fun k => ind (mem c.mask k) * c.y k) := checkDual_obj hdcheck
  exact weak_duality c.mask c.y c.kval eps hy0 hyS hyDual hK p hp.1 hd

/-- Sharpness of every certified primal vertex: for any `0 < t` with
`t * K_S <= 1`, the probability vector `p_0 = 1 - t K_S`, `p_e = t x_e`
satisfies `d_k <= t` on `S` and attains `p_flux = K_S * t` exactly. -/
theorem cert_sharp (c : Cert) (hc : c ∈ certList) (hs : c.spanning = true)
    (t : Rat) (ht0 : 0 < t) (htK : t * c.kval ≤ 1) :
    let p : Nat → Rat := fun e => if e = 0 then 1 - t * c.kval else t * c.x e
    IsProb p ∧ (∀ k, k < 8 → mem c.mask k = true → d p k ≤ t)
      ∧ pflux p = c.kval * t := by
  intro p
  have hver := certList_verify c hc
  have hpc := verifyCert_spanning_checkPrimal hver hs
  have hx0 : ∀ e, e < 8 → 0 ≤ c.x e := fun e he => checkPrimal_x_nonneg hpc he
  have hfeas : ∀ k, k < 8 → mem c.mask k = true → d c.x k ≤ 1 :=
    fun k hk hm => checkPrimal_feas hpc hk hm
  have hobj : c.kval = sum8 (fun e => ind (e != 0) * c.x e) := checkPrimal_obj hpc
  have hdx : ∀ k, k < 8 → d p k = t * d c.x k := by
    intro k hk
    simp only [d, sum8]
    have h0 : dotN k 0 = 0 := by simp [dotN, bit]
    simp [h0, ind]
    grind
  have hsplit : sum8 p = p 0 + sum8 (fun e => ind (e != 0) * p e) := by
    simp [sum8, ind]
    grind
  have hscale : sum8 (fun e => ind (e != 0) * p e) = t * c.kval := by
    rw [hobj, ← sum8_mul_left t (fun e => ind (e != 0) * c.x e)]
    apply sum8_congr
    intro e he
    by_cases he0 : e = 0
    · subst he0; simp [p, ind]
    · simp [p, he0, ind]
  have hprob : IsProb p := by
    constructor
    · intro e he
      by_cases he0 : e = 0
      · subst he0; simp only [p, if_pos rfl]; grind
      · have h1 : ¬ (e = 0) := he0
        simp only [p, if_neg h1]
        exact Rat.mul_nonneg (Rat.le_of_lt ht0) (hx0 e he)
    · rw [hsplit, hscale]
      simp [p]
      grind
  refine ⟨hprob, ?_, ?_⟩
  · intro k hk hm
    rw [hdx k hk]
    have hf := hfeas k hk hm
    have h1 := Rat.mul_le_mul_of_nonneg_left hf (Rat.le_of_lt ht0)
    simpa using h1
  · simp only [pflux]
    rw [hscale, Rat.mul_comm]

/-! ## Blind subsets: no finite twist budget -/

/-- A probability vector with mass `1/2` on `0` and on a nonzero `orth`. -/
def massPair (orth : Nat) : Nat → Rat :=
  fun e => if e = orth then (1 / 2 : Rat) else if e = 0 then (1 / 2 : Rat) else 0

theorem massPair_prob {orth : Nat} (h0 : orth ≠ 0) (hlt : orth < 8) :
    IsProb (massPair orth) := by
  constructor
  · intro e he
    by_cases h1 : e = orth
    · simp [massPair, h1]; grind
    · by_cases h2 : e = 0
      · simp [massPair, h1, h2]; grind
      · simp [massPair, h1, h2]
  · simp only [sum8, massPair]
    rcases lt8_cases hlt with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
    all_goals (try omega)
    all_goals (simp only [Nat.reduceEqDiff, if_true, if_false]; grind)

theorem massPair_d_zero {orth k : Nat} (ho0 : orth ≠ 0) (holt : orth < 8)
    (hk : k < 8) (hdot : dotN k orth = 0) : d (massPair orth) k = 0 := by
  rcases lt8_cases holt with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
  rcases lt8_cases hk with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
  simp_all [d, sum8, massPair, dotN, bit, ind] <;> grind

theorem massPair_pflux {orth : Nat} (ho0 : orth ≠ 0) (holt : orth < 8) :
    pflux (massPair orth) = 1 / 2 := by
  simp only [pflux, sum8, massPair]
  rcases lt8_cases holt with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  all_goals (try omega)
  all_goals (simp only [Nat.reduceEqDiff, if_true, if_false, ind]; grind)

/-- Every non-spanning certificate carries a nonzero hidden sector `e` with
`k.e = 0` for all `k in S`; concentrating probability on `e` (and `1/2` on the
vacuum) gives `d_k = 0` on `S` and `p_flux = 1/2`, so no finite constant `K`
can satisfy `p_flux <= K * 0`. -/
theorem blind_no_bound (c : Cert) (hc : c ∈ certList) (hs : c.spanning = false) :
    (c.orth ≠ 0 ∧ c.orth < 8 ∧
      ∀ k, k < 8 → mem c.mask k = true → dotN k c.orth = 0)
    ∧ ¬ ∃ K : Rat, ∀ p : Nat → Rat, IsProb p →
        (∀ k, k < 8 → mem c.mask k = true → d p k = 0) → pflux p ≤ K * 0 := by
  have hver := certList_verify c hc
  have hb := verifyCert_blind_checkBlind hver hs
  have hparts := checkBlind_parts hb
  have horth_ne : c.orth ≠ 0 := hparts.1
  have horth_lt : c.orth < 8 := hparts.2.1
  have hdot : ∀ k, k < 8 → mem c.mask k = true → dotN k c.orth = 0 :=
    fun k hk hm => checkBlind_orth hb hk hm
  refine ⟨⟨horth_ne, horth_lt, hdot⟩, ?_⟩
  intro hex
  rcases hex with ⟨K, hK⟩
  have hprob : IsProb (massPair c.orth) := massPair_prob horth_ne horth_lt
  have hdz : ∀ k, k < 8 → mem c.mask k = true → d (massPair c.orth) k = 0 :=
    fun k hk hm => massPair_d_zero horth_ne horth_lt hk (hdot k hk hm)
  have hle := hK (massPair c.orth) hprob hdz
  rw [massPair_pflux horth_ne horth_lt] at hle
  grind

/-- If `a <= b / c` with `0 < c`, cross-multiplication is valid in `Rat`. -/
theorem mul_le_of_le_div {a b c : Rat} (hc : 0 < c) (h : a ≤ b / c) : c * a ≤ b := by
  have hc0 : 0 ≤ c := Rat.le_of_lt hc
  have h1 : c * a ≤ c * (b / c) := Rat.mul_le_mul_of_nonneg_left h hc0
  have hcne : c ≠ 0 := by grind
  have h2 : c * (b / c) = b := by
    rw [Rat.div_def, ← Rat.mul_assoc, Rat.mul_comm c b, Rat.mul_assoc,
        Rat.mul_inv_cancel c hcne, Rat.mul_one]
  rwa [h2] at h1

/-- Rational threshold implication (the `Z <= 1 + delta` form): if `z <= A`,
`delta > 0`, and `p_flux <= (delta - A) / (1 + delta)`, then
`z + (1 + delta) p_flux <= delta`, equivalently `(1+z)/(1-p_flux) <= 1+delta`.
The analytic identification `delta = exp(1/8192) - 1` is external to this
`Init`-only rational core and is recorded in the statement-fidelity audit. -/
theorem threshold_rat (z A delta pflux : Rat)
    (hδ : 0 < delta) (hz : z ≤ A)
    (hp : pflux ≤ (delta - A) / (1 + delta)) :
    z + (1 + delta) * pflux ≤ delta := by
  have h1δ : 0 < 1 + delta := by grind
  have hmul : (1 + delta) * pflux ≤ delta - A :=
    mul_le_of_le_div (a := pflux) (b := delta - A) (c := 1 + delta) h1δ hp
  have h1 : z + (1 + delta) * pflux ≤ A + (1 + delta) * pflux :=
    (Rat.add_le_add_right (c := (1 + delta) * pflux)).mpr hz
  have h2 : A + (1 + delta) * pflux ≤ A + (delta - A) :=
    (Rat.add_le_add_left (c := A)).mpr hmul
  have h3 : A + (delta - A) = delta := by
    rw [Rat.add_comm A (delta - A), Rat.sub_add_cancel]
  rw [h3] at h2
  exact Rat.le_trans h1 h2

end YM.FluxTwistWalshLP
