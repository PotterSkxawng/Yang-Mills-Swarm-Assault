# report - F1 Formalization/Reproducibility: Lean core and exact certificates for the C21 Gaussian fine/fibre barrier

**Campaign C21:** UV-wing `(GC*)/(CD-poly-W)` - fine/fibre witness or barrier.
**Role:** Formalization/Reproducibility 1 (F1).
**Artifacts:** `C21Core.lean` (561 lines, `import Init` only), `AxiomAudit.lean`, `checks.py`, `checks.log`, `lean_build.log`, `axioms.log`, `token_audit.log`.
**Labels:** exact finite-dimensional operator theorem, rational certificates, axiom audit: `PROVED`; bounded-spectrum Gaussian all-chaos barrier: `PROVED` (companion paper theorem, audited here); boundary models: `COUNTEREXAMPLE`; actual 4D SU(2) Wilson `(GC*_1)/(CD-poly-W)/(SVG-W)`: `OPEN`.

## 1. Deliverable summary

1. **Machine-checked tensor-power core (`PROVED`, Lean 4).** `C21Core.lean` proves, over Lean's core `Rat`, the averaged 2-tensor inequality for arbitrary finite dimension `n` and arbitrary finite family `m > 0` of symmetric idempotent rational matrices (`averaged_tensor_bound`), together with the termwise inequality `qTensor ≤ qLeft` (`dot2_applyTensor_le_left`). This is the nonlinear tensor-power step that turns the first-chaos bound into the all-chaos Gaussian resampling-Poincaré bound; no `Mathlib`, no `sorry`, no `native_decide`, no extra axioms.
2. **Exact finite certificates (`PROVED`, pure stdlib).** `checks.py` runs **43 PASS / 0 FAIL** exact `Fraction` checks. It certifies the rational rank-one projection pair `u1=(3/5,4/5)`, `u2=(1,0)` with `λ=5/6`, including positive-definite `LDLᵀ` certificates on `λI_2 − P̄`, on the averaged tensor squares at depths `d=2,3,4` (dimensions `4,8,16`), the exact `N=4` precision inverse `A_4 C_4=I_4`, the rank-one sharpness formula, the parity boundary counterexample, the degenerate-Gaussian boundary, and the finite Gaussian moments replicated in the companion X2 report.
3. **Axiom and statement-fidelity audit.** `#print axioms` for all six exported core theorems reports only `[propext, Classical.choice, Quot.sound]`. `C21Core.lean` imports only `Init`; the token scan is empty. Scope is stated sharply: the Lean file formalizes the decisive 2-tensor algebraic core for arbitrary `n,m`, not the measure-theoretic construction of Wiener chaos. The all-`d` paper step is supplied below; `checks.py` additionally certifies `d=3,4` at the finite test pair.
4. **No gap in the companion all-chaos proof.** Audit of the bounded-spectrum Gaussian theorem confirms its hypotheses, chaos projection, tensor-power bound and assembly. The proof can be shortened: instead of a one-body reduced density matrix, average `P_x^{⊗d} ≤ P_x⊗I^{⊗(d−1)}` directly, then use `P̄⊗I ≤ λI`. Both routes give the same `m/M` constant. No Wilson overclaim is introduced.

## 2. Lean theorem and proof architecture

For `A : Fin n → Fin n → Rat`, define `Sym A := ∀ i j, A j i = A i j` and `Idem A := ∀ i j, Σ_k A i k A k j = A i j`. Define the scalar quadratic form `qform1 A w`, the norm `norm1 w`, the two-index vector space `Vec2 n := Fin n → Fin n → Rat`, and the operators

- `applyLeft A u` with entries `(applyLeft A u) i j = Σ_k A i k u k j` (`A ⊗ I`);
- `applyTensor A u` with entries `(applyTensor A u) i j = Σ_k A i k Σ_l A j l u k l` (`A ⊗ A`);
- `qLeft A u = ⟨u, applyLeft A u⟩`, `qTensor A u = ⟨u, applyTensor A u⟩`.

The formal statements proved in `C21Core.lean` are:

```lean
theorem dot2_applyTensor_le_left {n : Nat} {A : Mat n}
    (hSym : Sym A) (hIdem : Idem A) (u : Vec2 n) :
    qTensor A u ≤ qLeft A u

theorem averaged_tensor_bound {n m : Nat} (hm : 0 < m)
    (P : Fin m → Mat n)
    (hSym : ∀ x, Sym (P x)) (hIdem : ∀ x, Idem (P x))
    (lam : Rat)
    (hBound : ∀ w : Fin n → Rat,
      ((m : Rat)⁻¹) * sumFin m (fun x => qform1 (P x) w) ≤ lam * norm1 w)
    (u : Vec2 n) :
    ((m : Rat)⁻¹) * sumFin m (fun x => qTensor (P x) u) ≤ lam * norm2 u
```

**Termwise proof.** Put `T_L = applyLeft A`, `T_T = applyTensor A`, `D = T_L − T_T`. Symmetry/idempotence of `A` imply `T_L`, `T_T` are self-adjoint idempotents; `T_L T_T = T_T T_L = T_T = T_T² = T_L²` at the relevant compositions. Hence `D` is a self-adjoint idempotent, so `q(D,u) = ⟨u, Du⟩ = ⟨Du, Du⟩ ≥ 0`. Since `q(D,u) = q(T_L,u) − q(T_T,u)`, this is `qTensor ≤ qLeft`. Lean: `dot2_applyTensor_le_left`.

**Averaged proof.** Sum the termwise inequality over `x`, multiply by `m⁻¹ ≥ 0`, decompose each `qLeft` into column quadratic forms `qLeft A u = Σ_j qform1 A (u_{·j})`, swap the two finite sums, apply `hBound` to each column, and sum `Σ_j norm1(u_{·j}) = norm2 u`. Lean: `averaged_tensor_bound`.

**All-chaos use.** For a centered Gaussian vector with covariance `mI ≼ C ≼ MI`, the first-chaos conditional projections `P_x` satisfy `m⁻¹ Σ_x ⟨w, P_x w⟩ ≤ 1` and the scalar bound `⟨w, P̄ w⟩ ≤ λ ‖w‖²` with `λ = 1 − m/M` after normalization. The same tensor argument in depth `d` uses `P_x^{⊗d} ≤ P_x ⊗ I^{⊗(d−1)}` and `(avg P_x) ⊗ I ≤ λI`, giving `E_n(f_d) ≥ (m/M) Var(f_d)` in every Wiener chaos; summing over `d` gives `E_n(f) ≥ (m/M) Var(f)` for every `f ∈ L²`. The Lean file formalizes the `d=2` case for arbitrary `n,m`; the exact finite certificates verify `d=2,3,4` on the noncommuting rational pair.

## 3. Independent exact certificates (`checks.py`, 43 PASS / 0 FAIL)

- **UV-wing legality:** even `k=12..60`, `c_G=11/(3π²)=0.371511006689…`, slope `0.613732289750…`, `δ_k=2+k·slope`, strong-coupling ordering `1/9<1/8<9/56`, ratio `14/(9/56)=784/9`.
- **Noncommuting rational projection pair:** `P1,P2` symmetric idempotents; `P̄=[[17/25,6/25],[6/25,8/25]]`; exact `LDLᵀ` pivots positive for `(5/6)I−P̄`; exact positive pivots for `(5/6)I−avg(P_x^{⊗d})` at depths `d=2,3,4`; pointwise checks on rational vectors.
- **Sharpness family:** `C=I+εuuᵀ` with `‖u‖=1` gives exact `E_1/Var = 1/(1+ε−ε/N)` and `m/M=1/(1+ε)`; at `ε=1`, `N=4,16,64,256` ratios are `4/7,16/31,64/127,256/511`, excess `1/[2(2N−1)]`; exact `A_4 C_4=I_4` (`C=I+J/4`, `A=I−J/8`), `E_1=8/7`, `Var=2`, ratio `4/7`.
- **Boundary counterexamples:** parity measure on `{±1}³_even` has covariance `I_3`, deterministic fibres, `Var(X_0)=1`, `E_1(X_0)=0`; degenerate Gaussian `ρ=1` gives `Var(H_2)=2`, `E_1=0`.
- **Product barrier and moments:** product Rademacher weights `≥1` with singleton equality; exact bivariate Gaussian Wick square `Var(:X_0X_1:)=5/4`, conditional variance `3/4`, `E_1=3/2`, ratio `6/5`; `H_2(X_0)H_2(X_1)` ratio `78/53`.
- **Hygiene:** `C21Core.lean` first line `import Init`; no banned token; `axioms.log` contains only the three standard axioms; expected theorem names present.

## 4. Axioms, imports, statement fidelity

- `lean_build.log`: empty, exit 0 (`lean -o C21Core.olean C21Core.lean`).
- `AxiomAudit.lean`: `#print axioms` for `averaged_tensor_bound`, `dot2_applyTensor_le_left`, `A4i_mul_C4i`, `parity_cov_identity`, `parity_fibers_deterministic`, `parity_var_X0`; each depends only on `propext`, `Classical.choice`, `Quot.sound`. Log in `axioms.log`.
- `token_audit.log`: empty; `C21Core.lean` has no `sorry`, `admit`, `native_decide`, `implemented_by`, `extern`, or `unsafe`.
- **Fidelity caveat:** the Lean theorem is the finite-dimensional operator core for `d=2`, not a formalized Gaussian measure theorem. The paper all-chaos version requires standard finite-dimensional Gaussian Wiener-chaos facts and the depth-`d` tensor inequality; no unverified analytic assumption enters the operator step. The `COUNTEREXAMPLE` statements are abstract-model boundaries, not statements about 4D Wilson.

## 5. Consumer bridge and exact remaining target

The certified inequality gives a sharp structural obstruction: any Gaussian comparison with uniformly bounded covariance condition number `M_k/m_k ≥ c_0 > 0` has resampling-Poincaré constant at least `c_0` and cannot witness `(GC*_1)`. A Gaussian route to `(GC*_1)` must therefore have `M_k/m_k → ∞` (soft mode), as in the free-Maxwell critical , and any transfer to Wilson needs non-Gaussian/holonomy control because the parity boundary model shows second moments alone do not suffice. Actual-Wilson `(GC*_1)`, `(CD-poly-W)`, `(CD-subexp-subseq-W)`, and `(SVG-W)` remain `OPEN`; full-range `(H2)_diag` no-go remains `PROVED-CONDITIONAL` on the quoted Cor. 166 plus those inputs.

## 6. Reproduction and labels

```sh
# in this slot directory
lean -o C21Core.olean C21Core.lean
LEAN_PATH=. lean AxiomAudit.lean
python3 checks.py > checks.log
```

**Final labels.** Lean tensor/averaged core, exact rational certificates, sharpness, parity/degenerate boundary models: `PROVED` / `COUNTEREXAMPLE` as stated in their finite/abstract classes. Companion bounded-spectrum Gaussian all-chaos barrier: `PROVED` (audited; formalized at its 2-tensor core). Actual 4D SU(2) Wilson targets and Clay mass gap: `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
