# Independent replication of finite local determinant-tail and residual/cancellation calculations

## Scope

This report is an independent clean-room replication and referee audit of two recent finite-dimensional/local-model calculations in the renormalization-side exact-check corpus: a two-plaquette SU(2) Gaussian-determinant tail with its scalar cascade, and a residual-logic/compensation/cancellation-locus analysis. Everything verified here is exact rational algebra, certified rational interval arithmetic, or finite local model computation. Nothing here is a 4D SU(2) Wilson theorem; actual-Wilson renormalization targets remain open.

## What was done

A new pure-standard-library exact-rational engine was written from the pinned definitions, using a different representation from the original scripts: truncated multivariate polynomials in the B fluctuation variables, nilpotent background variables, direct quaternion multiplication in the stated basis, and exact Jet4 matrix algebra for the right-trivialized Hessian. It was checked against the single-plaquette right-trivialized and ordinary-coordinate determinant tails, a disconnected two-plaquette zero-interaction control, and then applied to the pinned seven-link two-plaquette ladder.

The result is **47 PASS / 0 FAIL** independent checks. The original check scripts were also copied to fresh temporary sandboxes and rerun read-only; their committed PASS counts and logs reproduce.

## Correction to the two-plaquette ladder result

The single-plaquette results are confirmed:

- Right-trivialized determinant tail: `L_G = −6155/12288`, `Q_G = 361/2048`.
- Ordinary-coordinate Hessian tail: `L_G^ord = −4015/9216`, `Q_G^ord = 625/4608` (a different object, explaining the earlier working discrepancy).

On the pinned two-plaquette ladder (plaquettes `(0⁺,3⁺,5⁻,2⁻)` and `(1⁺,4⁺,6⁻,3⁻)`, shared link 3, backgrounds on links 0 and 6, regulator `m²=1`), the symmetric-Hessian exact tail is

- `L_G^(2) = −879085/24004512 = −0.036621656795189174...`,
- `Q_G^(2) = +6889/326592 = +0.02109359690378209...`.

These differ from the previously reported `−526394487606440275/15040469158768204722` and `−1719934005744627665/360971259810436913328`. The cause is exact and reproducible: the original global assembly of the value Hessian `M0` added a contribution twice to one triangle and zero to the other whenever a plaquette's link order is not globally increasing, producing a 40-entry asymmetric `M0` that is not the Hessian of the sum of plaquette actions. The first- and second-order coefficient matrices are correct and symmetric. Averaging the original `M0` with its transpose reproduces the clean-room symmetric Hessian exactly, and the original determinant-tail routine evaluated on that repaired `M0` gives the corrected exact pair above. A disconnected two-plaquette control has exactly zero mixed `A₀A₁` tail, so the qualitative shared-link non-additivity survives; only the reported rational values and the ladder cascade straddle do not.

With the same pure local coefficient `c₂⁰=6725/18432`, the corrected ladder cascade values are `B_eff^(2)(1/2)=577622569/1536288768≈0.375985675` and `B_eff^(2)(3/4)=853969961/1536288768≈0.555865524`. The previously claimed ladder straddle of the certified bracket `149/1000 < B_L(13) < 3/20` is therefore false, and the `λ=3/4` value is not a near-miss. The single-plaquette cascade straddle `B_eff(1/2)=157/2304 < 149/1000 < B_L(13) < 3/20 < 21779/18432 = B_eff(3/4)` remains exact and valid.

The original ladder check asserted only that `L_G^(2)` and `Q_G^(2)` are nonzero, and the downstream algebra script hardcoded the claimed rationals; the original PASS counts therefore did not validate them. The clean-rerun manifest of the prior campaign layer covered only earlier targets, not these new calculations.

## Independent check of the residual/cancellation analysis

All of the following were independently reproduced in exact arithmetic:

- Equality `B_eff=B_L` is the single scalar condition `(c₂⁰−B_L)+L(V∞)+Q(V∞,V∞)=0`; `(R1)&(R3)` is sufficient but not necessary.
- All six truth-table rows for `(R1,R3)` versus equality/residual sign, the affine compensation witness (`R*=1/25`, `ℓR*=1/40`, `B₀=B_L−1/40` giving `Δ₀=−1/40`, `Δ_fb=+1/40`), and the `(R1)`-only overshoot `B_L+1/40`.
- The pinned 2×2 Gaussian-determinant testbed `K=[[2,1/2],[1/2,3]]`, `F=[[1/2,1/8],[1/8,1/4]]`, `‖F‖∞=5/8`, `(I−F)⁻¹=[[48/23,8/23],[8/23,32/23]]`, `ℓ((I−F)⁻¹)=400/529`.
- The quadratic `c₂(τ)=1507/6144−(167/384)τ+(1/8)τ²`, vertex `167/96`, minimum `−9805/73728`, positive discriminant `D=0.141100964891309...`, and two positive roots `τ₁=0.2370469982449097939541155...`, `τ₂=3.2421196684217568727125511...`, both in `(0,167/48)`, where `(R1)` and `(R3)` both fail while `B_eff=B_L`.

Convention note: these pinned cancellation coefficients use the additive-exponent convention, whereas the right-trivialized determinant tail uses the coherent multiplicative convention (`c₂^pure=6725/18432`, `L=−205/384`). Both are internally exact in their own finite local models; their constants must be convention-labeled and not mixed across reports.

## Consumer impact

A consumer theorem sheet and the campaign verdict card cite the superseded ladder rationals and the refuted ladder straddle. They should be updated to the corrected exact values above; the qualitative statement that the ladder tail is nonzero and not additive remains valid. The scope separation in the consumer sheet (all actual-Wilson rows open or not claimed) otherwise passes this audit.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
