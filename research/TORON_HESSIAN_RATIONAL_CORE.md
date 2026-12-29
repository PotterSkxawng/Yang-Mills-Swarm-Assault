# Lean 4 Init-Only Rational Core for the L=2 SU(2) Wilson Flat-Toron Hessian Certificate

## Result card

- **Exact finite statement (`PROVED`, kernel-checked integer/rational algebra, actual 4D SU(2) Wilson action on the finite periodic `L=2` four-torus).** At the rational noncentral constant flat toron `q=(3/5,4/5,0,0)` on `Lambda_2=(Z/2)^4`, the exact linearized curvature matrix `D=d_A` (`288 x 192`, sparse `nnz=1920`, rational entries with denominators dividing `625`) has `rank_Q(D)=141=9L^4-3=c_L` and `nullity_Q(D)=51=3L^4+3=dim M_reg`. The scaled integer matrix `D_int=625 D` is kernel-checked: all `51` explicit `25`-scaled kernel vectors (47 gauge tangents + 4 Cartan toron tangents) satisfy `D_int X_int=0` exactly; a `51 x 51` kernel minor has rank `51` mod `7` and exact rational determinant `-36864/625`; a `141 x 141` pivot minor has rank `141` mod `7` and exact rational determinant `12230590464/244140625`. The Gram block `G=D_C^T D_C` on the `141` pivot columns is strictly positive definite by exact rational `LDL^T`: `141` strictly positive pivots in exact range `[2,6]` (`min=2`, `max=6`) with exact reconstruction; `H=D^T D` is PSD by construction.
- **Central toron (`PROVED`, kernel-checked).** At `q=1`, `Dc_int` (`288 x 192`, `nnz=1152`) admits `57` explicit integer kernel vectors (45 nonconstant gauge tangents + 12 harmonic constant link perturbations) with exact `Dc_int Xc=0`; their `57 x 57` minor has rank `57` mod `7` and a `135 x 135` pivot minor has rank `135` mod `7`. Hence `rank_Q Dc=135` and `nullity_Q Dc=57=45+12`; the rank drop `141 -> 135` exposes the six small singular modes.
- **Exact exponent erratum arithmetic (`PROVED`).** With `L=2`, `c_L=141`: `(9L^4-9)/2+2 = 139/2 = c_L/2-1`, while the previously printed `-c_L/2-1 = -143/2` differs by exponent gap `2` (numerator gap `143-139=4`). Thus the central-stratum count is `beta` times larger than `beta^{-c_L/2}`, not smaller; this supports the corrected singular-Laplace mechanism `Theta(beta^{-c_L/2} log beta)` and the repaired constants `sigma_L^2=1`, `limsup beta*gap^{gi}_ct <= L/6`.
- **Machine-checked artifact.** `ToronHessianRationalCore.lean` imports only `Init` (no Mathlib, no `sorry`, no custom `axiom`, no `native_decide`, no `unsafe`), compiles in pinned `leanprover/lean4:v4.37.0-rc2` (exit `0`), and proves ten concrete theorems by kernel `decide`: two exact sparse kernel-identity checks, four modular-rank checks (`141, 51, 135, 57` over `F_7`), and four erratum/dimension/residue arithmetic checks. `#print axioms` shows `4` theorems depend on no axioms (`erratum_and_dimensions`, `erratum_exponents`, `erratum_gap`, `minor_numerators_not_div7`) and `6` depend only on standard Lean axioms: the two kernel-identity theorems on `[propext, Classical.choice, Quot.sound]` and the four modular-rank theorems on `[propext, Classical.choice]`; no `sorryAx`, custom axioms, or compiler-trust axiom.
- **Independent replay (companion checker).** A self-contained pure standard-library Python checker reads only the JSON certificate, independently rebuilds `D` and `Dc` by dual-quaternion arithmetic from `q`, rebuilds both kernel-vector sets, verifies every integer identity, recomputes all mod-7 ranks, both exact Bareiss determinants, the exact rational `141`-pivot `LDL^T` (pivots, exact min/max, reconstruction, hash), and all erratum relations: `SUMMARY PASS=45 FAIL=0`, with `31/31` deliberate corruptions rejected. Static scan and Lean log audit confirm zero `sorry`, zero custom axioms, zero `native_decide`, standard-axiom-only theorem dependencies, and standard-toolchain/file hash pins.
- **Scope.** Actual 4D SU(2) Wilson action on the finite periodic `L=2` torus; exact finite-dimensional algebra only. The interpretation of `D` as the Wilson-action dual-quaternion derivative and all Laplace/spectral consequences are stated in the companion report and are not formalized inside Lean. The Cayley scaling table (`det/s^6`, exponent `~6`) is not re-verified here. **No actual 4D SU(2) Wilson continuum, infinite-volume, existence, Hamiltonian, transfer-gap or mass-gap statement is proved; those remain open.**
- **Constants.** `L=2`; sites `16`, links `64`, plaquettes `96`; `dim X=192`; `lcmD=625`, `klcm=25`, `lcmDc=1`, `cklcm=1`; exact minors `12230590464/244140625` and `-36864/625`; mod-7 ranks `141, 51, 135, 57`; `141` positive `LDL` pivots in `[2,6]`; erratum exponents `-139/2` vs printed `-143/2`, gap `2`.
- **Files.** `ToronHessianRationalCore.lean` (kernel-checked Lean 4 Init-only core); companion report and independent checker/certificate manifest.
- **One-line summary.** A fully kernel-checked Lean 4 integer core (standard axioms only) and independent exact replay certify the `L=2` SU(2) Wilson flat-toron Hessian rank `141`, kernel `51`, strictly positive `141`-pivot normal Gram block, central rank `135`/nullity `57`, and the exponent erratum arithmetic, with no `sorry` or custom axioms and all tested corruptions rejected.

## 1. Setting and exact matrix

Identify `SU(2)` with unit quaternions `u=(u0,u1,u2,u3)`, `Re Tr U=2u0`, `U^{-1}=bar U`. On `Lambda_2=(Z/2)^4` there are 16 sites, 64 oriented links, 96 plaquettes. The Wilson action is `E(U)=sum_p(1 - (1/2) Re Tr U_p)` with `U_p=U_{y,mu}U_{y+e_mu,nu}U_{y+e_nu,mu}^{-1}U_{y,nu}^{-1}`. At the constant rational toron `q=(3/5,4/5,0,0)` every plaquette holonomy is `I` and `E(q)=0`. Perturb links as `U_l(eps)=q exp(eps X_l)` with `su(2)` basis `E_0=i,E_1=j,E_2=k`; exact dual-quaternion differentiation (`eps^2=0`, inverse derivative `-q^{-1} dU q^{-1}`) produces the linearized curvature `D=d_A`: `288` rows (96 plaquettes x 3), `192` columns (64 links x 3), `1920` nonzero rational entries with denominators dividing `625`. The same construction at `q=1` gives the integer matrix `Dc` (`nnz=1152`).

## 2. Kernel, rank and positive definiteness

- **51 noncentral kernel vectors:** 47 gauge tangents `X_{x,mu}=q^{-1}H(x)q-H(x+mu)` (48 gauge parameters modulo the constant centralizer line of `q`) plus 4 Cartan toron tangents `X_{x,mu}=delta_{mu,nu}E_0`. All satisfy `D X=0` exactly; the `51 x 51` minor determinant is `-36864/625 != 0`, so `rank_Q D <= 141`.
- **141 rank minor:** the `141 x 141` pivot minor determinant is `12230590464/244140625 != 0` (also nonzero mod `7`), so `rank_Q D >= 141`. Hence `rank_Q D=141`, `nullity_Q D=51`: exactly the tangent space to the regular flat stratum `M_reg` (`47` gauge orbit + `4` toron moduli).
- **PSD/positive normal block:** `H=D^T D` is PSD since `x^T H x=||Dx||^2>=0`. The `141` pivot columns `C` have invertible minor, so `G=D_C^T D_C` is positive definite; exact rational `LDL^T` gives `141` strictly positive pivots in exact `[2,6]` (`min=2`, `max=6`) and exact reconstruction `G=L diag(d) L^T`.
- **Central toron `q=1`:** `45` nonconstant gauge tangents plus `12` harmonic constant link perturbations give `57` exactly verified kernel vectors with independent `57 x 57` minor; a `135 x 135` minor is invertible, so `rank_Q Dc=135`, `nullity=57=45+12`. The rank drops by `6` from noncentral `141` to central `135`.

## 3. Lean kernel-checked core

`ToronHessianRationalCore.lean` imports only `Init`. It stores the sparse integer matrices and kernel vectors and the four dense mod-7 minors, defines an exact sparse integer dot product (`mergeDotAux`/`mergeDot`), a Boolean kernel-identity checker (`checkKernels`), and F_7 Gaussian elimination (`rankMod7`), and proves by kernel `decide`:

1. `kernel_identities_D : checkKernels D K = true`;
2. `kernel_identities_Dc : checkKernels Dc Kc = true`;
3. `kernel_minor_rank_M51 : rankMod7 51 M51 = 51`;
4. `minor_rank_M141 : rankMod7 141 M141 = 141`;
5. `central_kernel_rank_M57 : rankMod7 57 M57 = 57`;
6. `central_minor_rank_Mc135 : rankMod7 135 Mc135 = 135`;
7. `erratum_and_dimensions`, `erratum_exponents`, `erratum_gap`, `minor_numerators_not_div7`: exact dimension/exponent/residue arithmetic.

All ten theorems have `#print axioms` output in the standard Lean axiom set: four depend on none; six depend only on subsets of `{propext, Classical.choice, Quot.sound}` (`2` on `[propext, Classical.choice, Quot.sound]`, `4` on `[propext, Classical.choice]`); no `sorryAx`, custom axiom, or compiler-trust axiom. The compile is clean (`exit 0`) in `leanprover/lean4:v4.37.0-rc2`; static scan confirms no `sorry`, `admit`, custom `axiom`, `native_decide`, `unsafe`, or `implemented_by`.

## 4. Independent certificate replay

The companion pure standard-library Python checker reads only the JSON certificate generated by the build script. It independently re-derives `D` and `Dc` from `q=(3/5,4/5,0,0)` and `q=1` by dual-quaternion arithmetic, re-derives the 51 and 57 kernel vectors, verifies every exact integer kernel identity, recomputes the mod-7 ranks of the four minors, computes both exact integer/rational Bareiss determinants, computes the exact rational `141`-pivot `LDL^T` (all positive, `min=2`, `max=6`, exact reconstruction, hash match), and checks all erratum arithmetic and seed hash pins. Result: `SUMMARY PASS=45 FAIL=0`; `31/31` corruptions are rejected (matrix-entry and kernel-vector mutations, identity/non-unit toron, truncated pivot lists, zeroed minors, false LDL flags, altered ranks/erratum/schema/pin).

## 5. Erratum arithmetic and scope

For `L=2` (`c_L=141`): `(9L^4-9)/2+2 = 139/2 = c_L/2-1` while the printed `-c_L/2-1=-143/2` is off by `2` in exponent (`143-139=4` in numerator). The displayed central count is therefore `beta` times larger than `beta^{-c_L/2}`, not smaller; the corrected singular-Laplace picture is `Theta(beta^{-c_L/2} log beta)` with repaired `sigma_L^2=1`, `limsup beta*gap^{gi}_ct <= L/6`. These exponent identities are certified in Lean; the logarithmic asymptotic remains a proof-sketch mechanism in the companion report.

This package certifies finite-dimensional exact algebra of the actual 4D SU(2) Wilson action on the finite periodic `L=2` torus and audits a companion Laplace lemma. It does not prove actual 4D SU(2) Wilson continuum existence, infinite volume, Hamiltonian/transfer spectral gap, or mass gap; those remain open.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
