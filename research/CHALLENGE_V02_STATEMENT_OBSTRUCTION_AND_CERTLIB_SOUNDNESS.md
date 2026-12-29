# Statement-fidelity obstructions in the draft Yang-Mills Lean challenge and an exact soundness counterexample in a certified interval engine

**Scope.** Statement fidelity of the public draft Lean challenge (`lean/YM/ChallengeV02/YMChallengeV02.lean`) and exact-certification soundness of a certified exact-rational interval engine. Nothing here proves or refutes the mathematical Clay problem; all actual 4D SU(2) Wilson targets remain OPEN. No Mathlib build was run; no public repository file was modified.

## 1. The draft Clay-challenge Lean target is false as written

**Label: `COUNTEREXAMPLE` (ordinary-mathematics proof with exact finite checks; not Lean-kernel-replayed).**

The draft target `YangMillsTarget` (lines 531-535) requires a `WightmanTheory` with `HasMassGap`. The encoded `PoincareGroup` (lines 60-66) contains every affine isometry of Minkowski space, including the time-reversing linear map `Λ_T = diag(-1, 1, 1, 1)` (it is invertible and preserves `minkowskiForm`). `PoincareRep` (lines 295-301) makes this element act by a **unitary** operator `U(T)` and gives `U(gh) = U(g)U(h)`. The group law yields `T τ_t T^{-1} = τ_{-t}` for time translation `τ_t`, so `U(T) U(τ_t) U(T)^* = U(τ_{-t}) = U(τ_t)^*`.

`SymmetryGenerators` (lines 305-316) says the self-adjoint Hamiltonian `H` generates time translation: `U(τ_t) = e^{-itH}` (Stone's theorem under the intended self-adjoint reading; if `IsSelfAdjoint` on `LinearPMap` is only formal symmetry, then `gens.hamiltonian` is not established as the generator, which is already a defect). Conjugating by `U(T)` gives `e^{-it U(T) H U(T)^*} = e^{+itH}`, so uniqueness of the self-adjoint generator yields `U(T) H U(T)^* = -H` and `σ(H) = -σ(H)`. The axiom `spectrum_nonneg` (line 390) gives `σ(H) ⊆ [0, ∞)`; hence `σ(H) ⊆ {0}` and `realSpectrum H ⊆ {0}`.

Then the admissible-gap set `{δ > 0 | ∀ t ∈ realSpectrum H, t = 0 ∨ δ ≤ t}` is all of `(0, ∞)`, which is not bounded above. Therefore the `BddAbove` clause of `HasMassGap` (lines 403-410) fails, so `HasMassGap W` is false for every encoded `WightmanTheory W`. The gauge class `CompactSimpleGaugeAlgebra` is inhabited (e.g. `su(2)` / `so(3)`), so `YangMillsTarget` is false, not vacuously true.

**Repair.** Restrict the unitary symmetry group to the proper orthochronous Poincaré group (add time-orientation preservation `(p.1 (timeVec 1)) 0 > 0` and properness `det p.1 = 1`, or use a separate `ProperPoincareGroup` for `rep.U`); time reversal, if included, must be antiunitary rather than a complex-linear unitary.

## 2. The draft Euclidean reflection field is internally inconsistent

**Label: `COUNTEREXAMPLE` (elementary).**

`EuclideanTestOps.reflect` (line 576) is declared a ℂ-linear map `→L[ℂ]`, while `reflect_eval` (line 578) states `reflect n f x = star (f (fun i => timeReflect (x i)))`. Take `f ≡ 1` and scalar `i`: ℂ-linearity gives `reflect n (i • f) x = i • (reflect n f x) = i`, while `reflect_eval` gives `star (i • 1) = -i`. Since `i ≠ -i` in ℂ, no such `reflect` exists; `EuclideanTestOps` and hence `OSAxioms` (lines 600-619, field `ops : EuclideanTestOps`) are uninhabited. This interface is not referenced by `YangMillsTarget`, so it is an independent defect. **Repair:** make `reflect` conjugate-linear (carry `star` in its scalar law) or define it as a plain function with additive and conjugate-homogeneous scalar laws.

## 3. Certified soundness counterexample for `theta3_iv`

**Label: `COUNTEREXAMPLE` + repaired lemma (`PROVED`).**

The earlier certification study claims an unconditional rational interval inclusion (Theorem A / Lemma A.5) for `theta3_iv(x) = 1 + 2 Σ_{m≥1} e^{-x m²}`, `x > 0`. In the engine, `theta3_iv` (`nmax = 500`) returns `Iv(s_lo, s_hi)` even when the loop reaches `n = nmax` without `tail_scaled <= 32`; no tail has been added.

Let `x = 1/10^7`. For `n = 1..1000`, `u = x n² ≤ 1/10`, and `e^{-u} ≥ 1 - u ≥ 9/10` (the function `e^{-u} - (1-u)` is nondecreasing on `u ≥ 0` and zero at zero). Hence `theta3(1e-7) ≥ 1 + 2·1000·(9/10) = 1801`.

At every checked `n = 8,16,…,496`, the tail test gives `tail_scaled ≥ 4.6×10^109 > 32`, so the loop exhausts `nmax = 500`; the returned upper endpoint equals `S + 2 Σ_{n=1}^{500} exp_pt(-un.lo).hi` with `S = 2^360`. Each negative-argument exponential upper endpoint is at most `S`, so `hi ≤ 1001 S`. Direct evaluation gives `hi/S ≈ 992.704090100796991415429666509`, and `1801 S - hi > 0` exactly. Thus `theta3(1e-7) ≥ 1801 > hi/S`: the returned interval does not contain `theta3(1e-7)`. `theta_free_iv(1e-7)` inherits the defect.

**Repair.** In `theta3_iv`, track whether the certified-tail branch was taken and raise `ValueError` if the loop ends without it (or choose `nmax` adaptively from a certified tail bound); the inclusion proof of Lemma A.5 is valid on the certified-tail branch. Existing audit checks are unaffected: direct calls use `theta3_iv(1/4)` and `theta_free_iv` at `x = 1` or `x = 1/(4β)` with `β ∈ [0.21, 10]` (`x ≥ 1/40`), all terminating via the certified tail with width below `10^-80`. No reported constant of the 138-check audit changes.

## 4. Reproduction

`verify_findings.py` (pure Python 3 standard library, read-only on the public tree and the engine) reproduces the line lock checks, exact rational matrix/complex checks, the exact `theta3_iv` endpoints and the certified inequalities: **28 PASS / 0 FAIL**. Obtained endpoints at `x = 1/10^7`:

- `lo = 2331407827695473816858414541260252256937124765994134753725341065440474776527216416736396630703378894367709328522`
- `hi = 2331407827695473816858414541260252256937124765994134753725341065440474776527216416736396630703378894367791702170`

with `S = 2^360`.

**Labels.** `COUNTEREXAMPLE` for the draft target, the reflection interface, and the literal `theta3_iv` soundness claim; `PROVED` for the repaired certified-tail inclusion and for the proper-orthochronous repair; `OPEN` for actual 4D SU(2) Wilson existence/mass gap/continuum limit and for a frozen corrected challenge statement.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
