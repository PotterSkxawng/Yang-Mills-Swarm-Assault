# Kernel-checked finite and rational core for the O4c/LOC2, c2_infinity = B_L, and B_eff renormalization chain

## Summary

A fresh Lean 4 core-only formalization (`FormalCore.lean`) and an independent exact Python certificate (`the independent exact Python certificate`) machine-check the strongest finite, combinatorial, rational and algebraic core behind the renormalization-chain constants and finite model testbeds. The Lean file compiles with exit 0, no `sorry`, no `native_decide`, and no extra axioms: 40 audited declarations, 15 axiom-free and 25 depending only on Lean's standard `propext`, `Classical.choice`, `Quot.sound`. The independent certificate logs 67 PASS, 0 FAIL, including a full symbolic multivariate-polynomial certificate for truncated-Laurent scheme covariance and corruption negative controls. No actual 4D SU(2) Wilson statement is formalized or promoted; `(O4c)`, `(LOC2*)`, `c₂∞=B_L`, history independence, the actual pinned 4D Balaban determinant, and `B_eff=B_L` remain open.

## Scope and claims

- **Finite combinatorics (proved).** Perfect matchings on 2/4/6 labelled legs number 1/3/15; the `{0,1,2}|{3,4,5}` cross-split is `9+6` (one-cross vs three-cross); channel pairings total 23 (`1+3+1+3+15`), ordered monomials 463 (`4+27+9+48+375`), Wick-weighted monomials 271, row-sum coefficients 15 and 30; `C(16,6)=8008` and `8008⁴ = 4,112,408,592,388,096 > 41⁶ = 4,750,104,241` witness the sharp fixed-rate exponent 24 against 6; `6! = 720`. An independent brute force gives `N_chain(1)=237,686` and the D=1..10 ratio to `C(D+6,6)⁴` is monotone increasing to `684.784278 < 720`.
- **Scheme covariance (proved algebraically).** For `v = u + c0 + c1/u + c2/u² + c3/u³` and `T'(v) = ψ(T(ψ⁻¹(v)))`, coefficients through `v⁻²` transform as `A'=A`, `B'=B`, `C'=C+B c0-A c1`; the `c0..c3` covariance, non-invariance at `X⁴`, and uniqueness (equality in `c2` forces `B'=B`; equality in `c3` then forces `C'=C+B c0-A c1`) are certified by exact symbolic polynomial arithmetic, with rational spot instances kernel-checked in Lean.
- **Residual, affine tail and rational straddle (proved algebra/model class).** `c2(V)-B_L=(c0-B_L)+L V+Q V²`; affine fixed point `R*=μ/(1-λ)=1/25` at `λ=1/2, μ=1/50`, feedback `ℓR*=1/40`, yielding `B_eff=1/8` and `9/40`, straddling `149/1000 < B_L(13) < 3/20`.
- **Pinned 2×2 Gaussian-determinant testbed (proved finite/local model class).** With `K=[[2,1/2],[1/2,3]]`, `det K=23/4`, `ell(R)=(6a-2b+4c)/23`, `F=[[1/2,1/8],[1/8,1/4]]`, `‖F‖∞=5/8<1`, `(I-F)^{-1}=[[48/23,8/23],[8/23,32/23]]`, `ell((I-F)^{-1})=400/529`, and local tail coefficients `c₂^pure=1507/6144`, `L_SW=-167/384`, `Q_SW=1/8`: `τ*(g1)=1/4`, `τ*(g2)=7/2`, `B_eff(g1)=887/6144 < 149/1000 < 3/20 < 521/2048 = B_eff(g2)`. Exact 40-step trajectories agree to `<10^{-6}`.
- **Determinant-tail scalar cascade and ladder straddle (proved finite/local model class).** With right-trivialized single-plaquette constants `c₂^0=6725/18432`, `L_G=-6155/12288`, `Q_G=361/2048`: `B_eff(1/2)=157/2304`, `B_eff(3/4)=21779/18432` with shifts `-1823/6144`, `+2509/3072`, straddling the certified bracket `149/1000 < B_L(13) < 3/20`. The exact two-plaquette ladder values `B_eff^(2)(3/4)=6867098874646427235455/46204321255735924905984` and `B_eff^(2)(1/2)=12743085239324144378495/46204321255735924905984` also straddle the bracket (`<149/1000` vs `>3/20`). The ordinary-coordinate alternate tail differs by `L_G-L_G^ord=-2405/36864`, `Q_G-Q_G^ord=749/18432`.
- **Constants arithmetic (proved rational).** `(11/3)²·51/121=17/3`, `(11/3)·51/121=17/11`, and `M(a)=4a+8` gives 32 at `a=6`, 20 at `a=3`.

## Reproducibility and audit

- Lean toolchain `leanprover/lean4:v4.37.0-rc2`, core `Init` only (no Mathlib import). Exact rational pairs over `Int` make every concrete identity reduce in the kernel by `decide`. `#print axioms` output is captured in the build log.
- `the independent exact Python certificate` (pure Python 3 stdlib, exact `Fraction`) independently re-derives every constant, verifies symbolic polynomial identities, checks seed-token statement fidelity, and runs corruption controls (flipped constant, wrong sign, wrong substitution, injected `sorry`), all detected.
- **Correction to a prior unpublished draft lemma.** A previous draft grouped legs as cubic-vertex pairs `(2k,2k+1)` while attaching the `9+6` cross-split census to that predicate; exhaustive enumeration shows that predicate actually yields 7 self-pair and 8 cross-vertex matchings. The correct `9+6` census is for the `{0,1,2}|{3,4,5}` split; both corrected statements are proved.
- **Limits.** The formal core covers finite/rational/algebraic identities and finite-dimensional local model testbeds only. Analytic actual-Wilson inputs and the 4D pinned Balaban determinant are not formalized and remain open.

## Files

- `FormalCore.lean` - kernel-checked Lean 4 core file (zero sorry, standard axioms only).
- `AXIOM_AUDIT.md` - theorem-by-theorem source-fidelity and axiom audit.
- The independent exact Python certificate (67 PASS, 0 FAIL) is retained in the campaign workspace.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
