# Exact rational Ward-annulus testbed, anomaly table, and frame-contact cohomology certificates

## Summary

This note records exact, deterministic rational checks supporting the analytic annulus input for frame covariance, an off-leaf anomaly/quantization table, and the finite-dimensional frame-contact cohomology on the 19-dimensional curvature-frame index space.

## Ward-annulus testbed

For the explicit C² radial bump with `p(t)=1-10t^3+15t^4-6t^5` on `[0,1]` and `omega(r)=p(r-1)` on `[1,2]`, exact integration gives `I0=191/168`, `J=1/4+I0=233/168`, `int omega'(r)r^4 dr=-4J`, and `int (d_mu omega)(u)u_rho d^4u = -delta_{mu rho} int omega`. The vacuum term vanishes (`Tr(tX)=0` for symmetric `t`, skew `X`), as does the bulk term. The half-integer shell covering count satisfies `N_shell(R) <= (8R+5)^4 <= 4096(1+R)^4`; exact counts for `R=1,2,3` are `6577, 49624, 188864`. The critical sequence `E(R)=C/R^4` (`C=3/7`) has `R^4E=C>0` and cannot support a nonzero twisted residual, while `E(R)=C/(1+R)^5` passes the annulus bound. A nonincreasing step sequence with `R_j^4E(R_j)=2^{-j}` at `10,10^4,10^8,10^16` shows `liminf R^4E=0` with `limsup R^4E=+infty`, so the liminf form is exactly sufficient.

## Anomaly and quantization table (off-leaf context)

For SU(2) spins `1/2,1,3/2,2,5/2`, exact rational matrices give mixed `Tr(T^a)=0`, Dynkin indices `1/2,2,5,10,35/2`, and all symmetric anomaly components `Tr(T^a{T^b,T^c})=0`. The reality intertwiners are symmetric for integer spin and antisymmetric for half-integer spin; the Witten `Z_2` class is `1` for half-integer spins and `0` for integer spins (four doublets per Standard Model generation give `0 mod 2`). One-generation Standard Model anomaly sums `ΣY, ΣY^3, SU(2)^2U(1), SU(3)^2U(1), SU(3)^3` all vanish exactly. The finite Chevalley-Eilenberg differential on the 8-dimensional `so(3)` ghost exterior algebra satisfies `s^2=0`, rank 3, cohomology dimensions `(1,0,0,1)`. Rational SO(3) frame rotations preserve the Dynkin index and leave the cubic anomaly zero. This table is context only and is not part of the annulus input.

## Frame-contact cohomology cross-check

On `F=Sym^2(Lambda^2 R^4)=F0+A+W`, `V19=A+W`, independent exact computations confirm `dim End_{B4}(V19)=5`, `dim Hom_{B4}(Lambda^2,End V19)=10=6+4` (metric-skew 6, symmetric 4), contact dimensions `10=3+5+1+1`, commutant `5=2+3`, canonical contact `dD=(-2,1,-2,0,1,1)` in the certified skew basis, coboundary rank 3 and `H^1` dimension 7. The first differential of the Maurer-Cartan curvature at `dD` has rank 7 on the 10-dimensional contact space with kernel equal to the 3-dimensional frame-change orbit. An 18-point Lie-contact witness grid passes the exact Lie-defect test; within the grid 8 contacts are removable by an invertible `B4`-commuting frame change and 10 are non-removable within the grid. Exhaustiveness of the quadratic Lie-identity solution set is not claimed.

## Verification

A single pure standard-library deterministic script runs all exact-arithmetic checks and corruption controls to completion with no failures. No actual four-dimensional Wilson theorem is proved or refuted; all dynamical continuum inputs remain open.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
