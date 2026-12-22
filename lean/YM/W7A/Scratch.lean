import Mathlib
abbrev Spatial := Fin 3 → ℕ
def ext (s : Spatial) (M : ℕ) : Multiset ℕ := ({s 0, s 1, s 2, M} : Multiset ℕ)
set_option pp.notation false in
example {s : Spatial} {M : ℕ} (x : ℕ) (hx : x ∈ ext s M) : True := by
  simp only [ext] at hx
  trace_state
  trivial
example {s : Spatial} {M : ℕ} (x : ℕ) (hx : x ∈ ext s M) : x = s 0 ∨ x = s 1 ∨ x = s 2 ∨ x = M := by
  simp [ext, Multiset.mem_cons, Multiset.mem_singleton] at hx
  exact hx
