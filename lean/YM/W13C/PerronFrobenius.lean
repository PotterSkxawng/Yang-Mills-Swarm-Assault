import Mathlib
import YM.W13C.SpectralFinite

/-!
# report: Finite-dimensional Perron-Frobenius for symmetric positive matrices

Mathlib has the graph-theoretic definitions `Matrix.IsIrreducible` and
`Matrix.IsPrimitive` (`LinearAlgebra/Matrix/Irreducible/Defs.lean`) but, at
v4.37.0-rc2, no spectral Perron-Frobenius theorem.  This file proves the
symmetric finite-dimensional case used by the Wilson transfer matrix
interface:

* `symmetric_pos_pf` : a real symmetric matrix with all entries strictly
  positive has a top eigenvalue `lam > 0` with a strictly positive eigenvector
  `w`; the `lam`-eigenspace is one-dimensional (`u = c • w`), and every real
  eigenpair `(mu, u)` obeys `|mu| ≤ lam`.
* `primitive_symmetric_pf` : the same for a symmetric primitive nonnegative
  matrix `A` (some power `A^k` is entrywise strictly positive): a positive
  eigenvector `w`, simple eigenvalue `lam > 0`, and `|mu| ≤ lam` for every
  real eigenvalue `mu`.

No `sorry`; all proofs use only standard axioms.
-/

namespace YM.W13C

open _root_.Matrix
open scoped BigOperators _root_.Matrix

noncomputable section

variable {n : Type*} [Fintype n] [DecidableEq n]

/-! ## Bilinear-form helpers -/

lemma dotProduct_mulVec_comm_of_hermitian (B : Matrix n n ℝ) (hB : B.IsHermitian)
    (x y : n → ℝ) : x ⬝ᵥ (B *ᵥ y) = (B *ᵥ x) ⬝ᵥ y := by
  have h := hB.star_dotProduct_mulVec_comm x y
  rw [dotProduct_comm (B *ᵥ x) y]
  simpa using h

/-- Quadratic-form expansion after adding `t • Pi.single i 1`. -/
lemma dotProduct_perturb_mulVec (B : Matrix n n ℝ) (hB : B.IsHermitian)
    (x : n → ℝ) (i : n) (t : ℝ) :
    (x + t • Pi.single i 1) ⬝ᵥ (B *ᵥ (x + t • Pi.single i 1))
      = x ⬝ᵥ (B *ᵥ x) + 2 * t * (B *ᵥ x) i + t ^ 2 * B i i := by
  let e : n → ℝ := Pi.single i 1
  have hcol : B *ᵥ e = B.col i := Matrix.mulVec_single_one B i
  have hxcol : x ⬝ᵥ (B.col i) = (B *ᵥ x) i := by
    have h := dotProduct_mulVec_comm_of_hermitian B hB x e
    rw [show B *ᵥ e = B.col i from hcol] at h
    rw [show (B *ᵥ x) ⬝ᵥ e = (B *ᵥ x) i from dotProduct_single_one (B *ᵥ x) i] at h
    exact h
  have hecol : e ⬝ᵥ (B.col i) = B i i := by
    dsimp [e]
    rw [single_one_dotProduct]
    rfl
  have heBx : e ⬝ᵥ (B *ᵥ x) = (B *ᵥ x) i := by
    dsimp [e]
    rw [single_one_dotProduct]
  calc (x + t • e) ⬝ᵥ (B *ᵥ (x + t • e))
      = (x + t • e) ⬝ᵥ (B *ᵥ x + t • B.col i) := by
          rw [Matrix.mulVec_add, Matrix.mulVec_smul, hcol]
    _ = x ⬝ᵥ (B *ᵥ x) + t * (B *ᵥ x) i + t * (B *ᵥ x) i + t ^ 2 * B i i := by
          simp only [add_dotProduct, dotProduct_add, dotProduct_smul, smul_dotProduct,
            hxcol, heBx, hecol, smul_eq_mul]
          ring
    _ = x ⬝ᵥ (B *ᵥ x) + 2 * t * (B *ᵥ x) i + t ^ 2 * B i i := by ring

/-- Squared-norm expansion after adding `t • Pi.single i 1`. -/
lemma dotProduct_perturb_self (x : n → ℝ) (i : n) (t : ℝ) :
    (x + t • Pi.single i 1) ⬝ᵥ (x + t • Pi.single i 1)
      = x ⬝ᵥ x + 2 * t * x i + t ^ 2 := by
  let e : n → ℝ := Pi.single i 1
  have hx : x ⬝ᵥ e = x i := by dsimp [e]; rw [dotProduct_single_one]
  have hex : e ⬝ᵥ x = x i := by dsimp [e]; rw [single_one_dotProduct]
  have hee : e ⬝ᵥ e = 1 := by dsimp [e]; rw [single_one_dotProduct]; simp
  calc (x + t • e) ⬝ᵥ (x + t • e)
      = x ⬝ᵥ x + t * x i + t * x i + t ^ 2 * 1 := by
          simp only [add_dotProduct, dotProduct_add, dotProduct_smul, smul_dotProduct,
            hx, hex, hee, smul_eq_mul]
          ring
    _ = x ⬝ᵥ x + 2 * t * x i + t ^ 2 := by ring

/-! ## Absolute value of a top eigenvector -/

lemma abs_mulVec_ge_of_eigenvector (B : Matrix n n ℝ) (hBnonneg : ∀ i j, 0 ≤ B i j)
    {lam : ℝ} (hlam : 0 ≤ lam) {x : n → ℝ} (hx : B *ᵥ x = lam • x) :
    ∀ i, lam * |x i| ≤ (B *ᵥ (fun j => |x j|)) i := by
  intro i
  calc lam * |x i| = |lam * x i| := by rw [abs_mul, abs_of_nonneg hlam]
    _ = |(B *ᵥ x) i| := by rw [hx]; simp
    _ = |∑ j, B i j * x j| := rfl
    _ ≤ ∑ j, |B i j * x j| := Finset.abs_sum_le_sum_abs _ _
    _ = ∑ j, B i j * |x j| := by
          apply Finset.sum_congr rfl
          intro j _
          rw [abs_mul, abs_of_nonneg (hBnonneg i j)]
    _ = (B *ᵥ (fun j => |x j|)) i := rfl

/-- If `x` is a top eigenvector of a strictly positive symmetric matrix, then
`|x|` is strictly positive and is itself a top eigenvector. -/
lemma abs_eig_of_top (B : Matrix n n ℝ) (hB : B.IsHermitian)
    (hpos : ∀ i j, 0 < B i j) {lam : ℝ} (hlam : 0 < lam)
    (hmax : ∀ i, hB.eigenvalues i ≤ lam)
    {x : n → ℝ} (hx : B *ᵥ x = lam • x) (hx_ne : x ≠ 0) :
    (∀ i, 0 < |x i|) ∧ B *ᵥ (fun i => |x i|) = lam • (fun i => |x i|) := by
  let av : n → ℝ := fun i => |x i|
  have hav_nonneg : ∀ i, 0 ≤ av i := fun i => abs_nonneg _
  have hav_ne : av ≠ 0 := by
    intro h
    apply hx_ne
    funext i
    have : |x i| = 0 := congrFun h i
    exact abs_eq_zero.mp this
  have hle_av : ∀ i, lam * av i ≤ (B *ᵥ av) i :=
    abs_mulVec_ge_of_eigenvector B (fun i j => le_of_lt (hpos i j)) (le_of_lt hlam) hx
  have hd_nonneg : ∀ i, 0 ≤ (B *ᵥ av) i - lam * av i := fun i => sub_nonneg.mpr (hle_av i)
  have hray_av := dotProduct_mulVec_le_of_eigenvalues_le B hB hmax av
  have hdot_ge : lam * (av ⬝ᵥ av) ≤ av ⬝ᵥ (B *ᵥ av) := by
    have h := dotProduct_le_dotProduct_of_nonneg_left (u := lam • av) (v := B *ᵥ av) (w := av)
      (fun i => hle_av i) hav_nonneg
    simpa [dotProduct_smul, smul_eq_mul] using h
  have hray_eq : av ⬝ᵥ (B *ᵥ av) = lam * (av ⬝ᵥ av) := le_antisymm hray_av hdot_ge
  have hsum_zero : ∑ i, av i * ((B *ᵥ av) i - lam * av i) = 0 := by
    have hdiff : av ⬝ᵥ (B *ᵥ av) - lam * (av ⬝ᵥ av) =
        ∑ i, av i * ((B *ᵥ av) i - lam * av i) := by
      change ∑ i, av i * (B *ᵥ av) i - lam * ∑ i, av i * av i = _
      rw [Finset.mul_sum, ← Finset.sum_sub_distrib]
      apply Finset.sum_congr rfl
      intro i _
      ring
    linarith
  have hterm_zero : ∀ i, av i * ((B *ᵥ av) i - lam * av i) = 0 := by
    have hnn : ∀ i ∈ (Finset.univ : Finset n), 0 ≤ av i * ((B *ᵥ av) i - lam * av i) :=
      fun i _ => mul_nonneg (hav_nonneg i) (hd_nonneg i)
    have h := (Finset.sum_eq_zero_iff_of_nonneg hnn).mp hsum_zero
    intro i
    exact h i (Finset.mem_univ i)
  have hBav_pos : ∀ i, av i = 0 → 0 < (B *ᵥ av) i := by
    intro i _
    obtain ⟨j, hj⟩ : ∃ j, 0 < av j := by
      by_contra h
      have hall : ∀ j, av j = 0 :=
        fun j => le_antisymm (le_of_not_gt (fun hp => h ⟨j, hp⟩)) (hav_nonneg j)
      apply hav_ne
      funext j
      exact hall j
    rw [show (B *ᵥ av) i = ∑ j, B i j * av j from rfl]
    exact Finset.sum_pos' (fun j _ => mul_nonneg (le_of_lt (hpos i j)) (hav_nonneg j))
      ⟨j, Finset.mem_univ _, mul_pos (hpos i j) hj⟩
  have hnozero : ∀ i, 0 < av i := by
    by_contra h
    push_neg at h
    obtain ⟨i, hi_le⟩ := h
    have hi0 : av i = 0 := le_antisymm hi_le (hav_nonneg i)
    have hBav := hBav_pos i hi0
    let d : n → ℝ := fun i => (B *ᵥ av) i - lam * av i
    have hd_i : d i = (B *ᵥ av) i := by dsimp [d]; rw [hi0]; ring
    have hd_pos : 0 < d i := by rw [hd_i]; exact hBav
    let t : ℝ := d i / (2 * (|B i i - lam| + 1))
    have hden_pos : 0 < 2 * (|B i i - lam| + 1) := by positivity
    have ht_pos : 0 < t := div_pos hd_pos hden_pos
    have ht_abs : t * |B i i - lam| < d i / 2 := by
      have h1 : t * (|B i i - lam| + 1) = d i / 2 := by
        dsimp [t]
        field_simp
      have h2 : t * |B i i - lam| < t * (|B i i - lam| + 1) := by
        apply mul_lt_mul_of_pos_left _ ht_pos
        linarith [abs_nonneg (B i i - lam)]
      linarith
    have hbound : t ^ 2 * |B i i - lam| < 2 * t * d i := by
      have ht_sq : t ^ 2 * |B i i - lam| = t * (t * |B i i - lam|) := by ring
      rw [ht_sq]
      have hlt1 : t * (t * |B i i - lam|) < t * (d i / 2) :=
        mul_lt_mul_of_pos_left ht_abs ht_pos
      have hlt2 : t * (d i / 2) < 2 * t * d i := by nlinarith [ht_pos, hd_pos]
      exact lt_trans hlt1 hlt2
    have hdiff_pos : 0 < 2 * t * d i + t ^ 2 * (B i i - lam) := by
      have hneg : -(t ^ 2 * |B i i - lam|) ≤ t ^ 2 * (B i i - lam) := by
        have h := neg_abs_le (B i i - lam)
        have ht2 : 0 ≤ t ^ 2 := sq_nonneg t
        nlinarith [mul_le_mul_of_nonneg_left h ht2]
      nlinarith [hbound]
    let e : n → ℝ := Pi.single i 1
    let z : n → ℝ := av + t • e
    have hBz := dotProduct_perturb_mulVec B hB av i t
    have hzz := dotProduct_perturb_self av i t
    have hdiff_z : z ⬝ᵥ (B *ᵥ z) - lam * (z ⬝ᵥ z) > 0 := by
      dsimp [z, e]
      have hBi : (B *ᵥ av) i = lam * av i + d i := by dsimp [d]; ring
      rw [hBz, hzz, hray_eq, hBi, hi0]
      have hrew : lam * (av ⬝ᵥ av) + 2 * t * (lam * 0 + d i) + t ^ 2 * B i i -
          lam * (av ⬝ᵥ av + 2 * t * 0 + t ^ 2) = 2 * t * d i + t ^ 2 * (B i i - lam) := by ring
      linarith
    have hle_z := dotProduct_mulVec_le_of_eigenvalues_le B hB hmax z
    linarith
  have hd_zero : ∀ i, (B *ᵥ av) i - lam * av i = 0 := by
    intro i
    have h := hterm_zero i
    exact (mul_eq_zero.mp h).resolve_left (ne_of_gt (hnozero i))
  have hav_eig : B *ᵥ av = lam • av := by
    funext i
    have hdi := hd_zero i
    have : (B *ᵥ av) i = lam * av i := by linarith
    simpa using this
  refine ⟨?_, hav_eig⟩
  intro i
  simpa [av] using hnozero i

/-! ## Perron-Frobenius for strictly positive symmetric matrices -/

theorem symmetric_pos_pf [Nonempty n] (B : Matrix n n ℝ) (hB : B.IsHermitian)
    (hpos : ∀ i j, 0 < B i j) :
    ∃ (lam : ℝ) (w : n → ℝ),
      (∀ i, hB.eigenvalues i ≤ lam) ∧ (∃ i, hB.eigenvalues i = lam) ∧
      0 < lam ∧ (∀ i, 0 < w i) ∧ B *ᵥ w = lam • w ∧
      (∀ u : n → ℝ, B *ᵥ u = lam • u → ∃ c : ℝ, u = c • w) ∧
      (∀ (μ : ℝ) (u : n → ℝ), u ≠ 0 → B *ᵥ u = μ • u → |μ| ≤ lam) := by
  classical
  obtain ⟨i0, -, hi0max⟩ :=
    Finset.exists_max_image (Finset.univ : Finset n) hB.eigenvalues Finset.univ_nonempty
  let lam := hB.eigenvalues i0
  have hmax : ∀ i, hB.eigenvalues i ≤ lam := fun i => hi0max i (Finset.mem_univ i)
  have hlam_at : ∃ i, hB.eigenvalues i = lam := ⟨i0, rfl⟩
  let x0 : n → ℝ := (hB.eigenvectorBasis i0).ofLp
  have hx0eig : B *ᵥ x0 = lam • x0 := by
    simpa [x0, lam] using hB.mulVec_eigenvectorBasis i0
  have hx0_ne : x0 ≠ 0 := by
    intro h
    have h' : (hB.eigenvectorBasis i0).ofLp = 0 := h
    exact hB.eigenvectorBasis.orthonormal.ne_zero i0 ((WithLp.ofLp_eq_zero 2).mp h')
  have htrace_pos : 0 < B.trace := by
    change 0 < ∑ i, B i i
    exact Finset.sum_pos (fun i _ => hpos i i) Finset.univ_nonempty
  have htrace_eq : B.trace = ∑ i, hB.eigenvalues i := by
    simpa using hB.trace_eq_sum_eigenvalues
  have hlam_pos : 0 < lam := by
    by_contra hle
    have hlam_le : lam ≤ 0 := le_of_not_gt hle
    have hsum_le : ∑ i, hB.eigenvalues i ≤ 0 := by
      calc ∑ i, hB.eigenvalues i ≤ ∑ _i : n, lam :=
              Finset.sum_le_sum (fun i _ => hmax i)
        _ = (Fintype.card n : ℝ) * lam := by simp
        _ ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (Nat.cast_nonneg _) hlam_le
    linarith
  have hx0abs := abs_eig_of_top B hB hpos hlam_pos hmax hx0eig hx0_ne
  let w : n → ℝ := fun i => |x0 i|
  have hw_pos : ∀ i, 0 < w i := fun i => by simpa [w] using hx0abs.1 i
  have hw_eig : B *ᵥ w = lam • w := by simpa [w] using hx0abs.2
  have heig_space : ∀ u : n → ℝ, B *ᵥ u = lam • u → ∃ c : ℝ, u = c • w := by
    intro u hu
    by_cases hu0 : u = 0
    · exact ⟨0, by simp [hu0]⟩
    have huabs := abs_eig_of_top B hB hpos hlam_pos hmax hu hu0
    let au : n → ℝ := fun i => |u i|
    have hau_pos : ∀ i, 0 < au i := fun i => by simpa [au] using huabs.1 i
    have hau_eig : B *ᵥ au = lam • au := by simpa [au] using huabs.2
    obtain ⟨i1, hi1⟩ : ∃ i1, 0 < w i1 := ⟨Classical.arbitrary n, hw_pos _⟩
    let c : ℝ := au i1 / w i1
    let y : n → ℝ := au - c • w
    have hy_eig : B *ᵥ y = lam • y := by
      dsimp [y]
      rw [Matrix.mulVec_sub, Matrix.mulVec_smul, hau_eig, hw_eig, smul_sub]
      simp only [smul_smul, mul_comm c lam]
    have hy_i1 : y i1 = 0 := by
      dsimp [y, c]
      field_simp [ne_of_gt hi1]
      ring
    have hy_zero : y = 0 := by
      by_contra hy_ne
      have hyabs := abs_eig_of_top B hB hpos hlam_pos hmax hy_eig hy_ne
      have hpos_y : 0 < |y i1| := hyabs.1 i1
      rw [hy_i1, abs_zero] at hpos_y
      exact lt_irrefl 0 hpos_y
    have hau_eq : au = c • w := by
      dsimp [y] at hy_zero
      exact sub_eq_zero.mp hy_zero
    have hconst_sign : u = au ∨ u = -au := by
      by_cases hnn : ∀ i, 0 ≤ u i
      · left
        funext i
        dsimp [au]
        rw [abs_of_nonneg (hnn i)]
      · right
        push_neg at hnn
        obtain ⟨i, hi⟩ := hnn
        have hi_neg : u i < 0 := hi
        have hle : ∀ j, u j ≤ 0 := by
          intro j
          by_contra hj
          have hj_pos : 0 < u j := lt_of_not_ge hj
          let z : n → ℝ := au + u
          have hz_eig : B *ᵥ z = lam • z := by
            dsimp [z]
            rw [Matrix.mulVec_add, hau_eig, hu]
            simp only [smul_add]
          have hz_i : z i = 0 := by
            dsimp [z, au]
            rw [abs_of_neg hi_neg]
            ring
          have hz_j : z j ≠ 0 := by
            dsimp [z, au]
            rw [abs_of_pos hj_pos]
            linarith
          have hz_ne : z ≠ 0 := by
            intro h
            apply hz_j
            rw [h]
            rfl
          have hzabs := abs_eig_of_top B hB hpos hlam_pos hmax hz_eig hz_ne
          have hpos_z : 0 < |z i| := hzabs.1 i
          rw [hz_i, abs_zero] at hpos_z
          exact lt_irrefl 0 hpos_z
        funext j
        dsimp [au]
        rw [abs_of_nonpos (hle j)]
        simp
    rcases hconst_sign with huau | huneg
    · exact ⟨c, by rw [huau, hau_eq]⟩
    · refine ⟨-c, ?_⟩
      rw [huneg, hau_eq, neg_smul]
  have hdom : ∀ (μ : ℝ) (u : n → ℝ), u ≠ 0 → B *ᵥ u = μ • u → |μ| ≤ lam := by
    intro μ u hu_ne hu_eig
    let absu : n → ℝ := fun j => |u j|
    have habs_ge : ∀ i, |μ| * absu i ≤ (B *ᵥ absu) i := by
      intro i
      calc |μ| * absu i = |μ * u i| := by dsimp [absu]; rw [abs_mul]
        _ = |(B *ᵥ u) i| := by rw [hu_eig]; simp
        _ = |∑ j, B i j * u j| := rfl
        _ ≤ ∑ j, |B i j * u j| := Finset.abs_sum_le_sum_abs _ _
        _ = ∑ j, B i j * |u j| := by
              apply Finset.sum_congr rfl
              intro j _
              rw [abs_mul, abs_of_pos (hpos i j)]
        _ = (B *ᵥ absu) i := rfl
    have habsu_ne : absu ≠ 0 := by
      intro h
      apply hu_ne
      funext j
      exact abs_eq_zero.mp (congrFun h j)
    have hdot_pos : 0 < w ⬝ᵥ absu := by
      obtain ⟨j, hj⟩ : ∃ j, 0 < absu j := by
        by_contra h
        apply habsu_ne
        funext j
        exact le_antisymm (le_of_not_gt (fun hp => h ⟨j, hp⟩)) (by dsimp [absu]; exact abs_nonneg _)
      change 0 < ∑ i, w i * absu i
      exact Finset.sum_pos' (fun i _ => mul_nonneg (le_of_lt (hw_pos i)) (by dsimp [absu]; exact abs_nonneg _))
        ⟨j, Finset.mem_univ _, mul_pos (hw_pos j) hj⟩
    have hle1 : |μ| * (w ⬝ᵥ absu) ≤ w ⬝ᵥ (B *ᵥ absu) := by
      have hle_vec : (|μ| • absu) ≤ (B *ᵥ absu) := fun i => habs_ge i
      have h := dotProduct_le_dotProduct_of_nonneg_left hle_vec (fun i => le_of_lt (hw_pos i))
      simpa [dotProduct_smul, smul_eq_mul] using h
    have hle2 : w ⬝ᵥ (B *ᵥ absu) = lam * (w ⬝ᵥ absu) := by
      rw [dotProduct_mulVec_comm_of_hermitian B hB w absu, hw_eig]
      simp [smul_dotProduct, smul_eq_mul]
    have hle := le_trans hle1 (le_of_eq hle2)
    exact (mul_le_mul_iff_of_pos_right hdot_pos).mp hle
  exact ⟨lam, w, hmax, hlam_at, hlam_pos, hw_pos, hw_eig, heig_space, hdom⟩

/-! ## Primitive symmetric nonnegative matrices -/

/-- Transfer a power eigenvector identity along `A *ᵥ w = c • w`. -/
lemma pow_mulVec_eq_smul (A : Matrix n n ℝ) {w : n → ℝ} {c : ℝ}
    (hw : A *ᵥ w = c • w) (m : ℕ) :
    (A ^ m) *ᵥ w = (c ^ m) • w := by
  induction m with
  | zero => simp
  | succ m ih =>
      rw [pow_succ', ← Matrix.mulVec_mulVec, ih, Matrix.mulVec_smul, hw, smul_smul, pow_succ]

theorem primitive_symmetric_pf [Nonempty n] (A : Matrix n n ℝ) (hA : A.IsHermitian)
    (hprim : Matrix.IsPrimitive A) :
    ∃ (lam : ℝ) (w : n → ℝ),
      0 < lam ∧ (∀ i, 0 < w i) ∧ A *ᵥ w = lam • w ∧
      (∀ u : n → ℝ, A *ᵥ u = lam • u → ∃ c : ℝ, u = c • w) ∧
      (∀ i, |hA.eigenvalues i| ≤ lam) ∧
      (∀ (μ : ℝ) (u : n → ℝ), u ≠ 0 → A *ᵥ u = μ • u → |μ| ≤ lam) := by
  classical
  obtain ⟨k, hk_pos, hBpos⟩ := hprim.exists_pos_pow
  have hAnonneg : ∀ i j, 0 ≤ A i j := hprim.nonneg
  let B : Matrix n n ℝ := A ^ k
  have hB : B.IsHermitian := by simpa [B] using hA.pow k
  have hBpos' : ∀ i j, 0 < B i j := fun i j => hBpos i j
  obtain ⟨ρ, w, hρmax, hρat, hρ_pos, hw_pos, hBw, hBeig, hBdom⟩ :=
    symmetric_pos_pf B hB hBpos'
  have hw_ne : w ≠ 0 := by
    intro h
    have := hw_pos (Classical.arbitrary n)
    rw [h] at this
    exact lt_irrefl 0 this
  have hrow_pos : ∀ i, ∃ l, 0 < A i l := by
    intro i
    obtain ⟨j0⟩ := (inferInstance : Nonempty n)
    by_contra h
    push_neg at h
    have hzero : ∀ l, A i l = 0 := fun l => le_antisymm (h l) (hAnonneg i l)
    have hk_eq : k = (k - 1) + 1 := by omega
    have hpow : B i j0 = (A * A ^ (k - 1)) i j0 := by
      change (A ^ k) i j0 = (A * A ^ (k - 1)) i j0
      conv_lhs => rw [hk_eq, pow_succ']
    have hsum_zero : (A * A ^ (k - 1)) i j0 = 0 := by
      rw [Matrix.mul_apply]
      apply Finset.sum_eq_zero
      intro l _
      rw [hzero l, zero_mul]
    have : B i j0 = 0 := by rw [hpow, hsum_zero]
    exact (ne_of_gt (hBpos' i j0)) this
  have hAw_pos : ∀ i, 0 < (A *ᵥ w) i := by
    intro i
    obtain ⟨l, hl⟩ := hrow_pos i
    rw [show (A *ᵥ w) i = ∑ l, A i l * w l from rfl]
    exact Finset.sum_pos' (fun l _ => mul_nonneg (hAnonneg i l) (le_of_lt (hw_pos l)))
      ⟨l, Finset.mem_univ _, mul_pos hl (hw_pos l)⟩
  have hBAw : B *ᵥ (A *ᵥ w) = ρ • (A *ᵥ w) := by
    have hBA : B * A = A * B := by
      dsimp [B]
      rw [← pow_succ, ← pow_succ']
    calc B *ᵥ (A *ᵥ w) = (B * A) *ᵥ w := by rw [Matrix.mulVec_mulVec]
      _ = (A * B) *ᵥ w := by rw [hBA]
      _ = A *ᵥ (B *ᵥ w) := by rw [Matrix.mulVec_mulVec]
      _ = A *ᵥ (ρ • w) := by rw [hBw]
      _ = ρ • (A *ᵥ w) := by rw [Matrix.mulVec_smul]
  obtain ⟨c, hc⟩ := hBeig (A *ᵥ w) hBAw
  have hc_pos : 0 < c := by
    by_contra hle
    have hc_le : c ≤ 0 := le_of_not_gt hle
    obtain ⟨i0⟩ := (inferInstance : Nonempty n)
    have h1 := hAw_pos i0
    rw [hc] at h1
    simp only [Pi.smul_apply, smul_eq_mul] at h1
    have h2 := hw_pos i0
    nlinarith
  have hck : c ^ k = ρ := by
    have hpow := pow_mulVec_eq_smul A hc k
    change (A ^ k) *ᵥ w = ρ • w at hBw
    rw [hBw] at hpow
    obtain ⟨i0⟩ := (inferInstance : Nonempty n)
    have hi := congrFun hpow i0
    simp only [Pi.smul_apply, smul_eq_mul] at hi
    exact mul_right_cancel₀ (ne_of_gt (hw_pos i0)) hi.symm
  have hAeig : ∀ u : n → ℝ, A *ᵥ u = c • u → ∃ d : ℝ, u = d • w := by
    intro u hu
    have hpow := pow_mulVec_eq_smul A hu k
    have hBu : B *ᵥ u = ρ • u := by
      dsimp [B]
      rw [hpow, hck]
    exact hBeig u hBu
  have hdomA : ∀ (μ : ℝ) (u : n → ℝ), u ≠ 0 → A *ᵥ u = μ • u → |μ| ≤ c := by
    intro μ u hu_ne hu
    have hpow := pow_mulVec_eq_smul A hu k
    have hBu : B *ᵥ u = (μ ^ k) • u := by simpa [B] using hpow
    have hle : |μ ^ k| ≤ ρ := hBdom (μ ^ k) u hu_ne hBu
    rw [abs_pow, ← hck] at hle
    exact le_of_pow_le_pow_left₀ (by omega : k ≠ 0) (le_of_lt hc_pos) hle
  have heig_bound : ∀ i, |hA.eigenvalues i| ≤ c := by
    intro i
    let u : n → ℝ := (hA.eigenvectorBasis i).ofLp
    have hu_ne : u ≠ 0 := by
      intro h
      have h' : (hA.eigenvectorBasis i).ofLp = 0 := h
      exact hA.eigenvectorBasis.orthonormal.ne_zero i ((WithLp.ofLp_eq_zero 2).mp h')
    have hu : A *ᵥ u = hA.eigenvalues i • u := by
      simpa [u] using hA.mulVec_eigenvectorBasis i
    exact hdomA (hA.eigenvalues i) u hu_ne hu
  exact ⟨c, w, hc_pos, hw_pos, hc, hAeig, heig_bound, hdomA⟩

end

end YM.W13C
