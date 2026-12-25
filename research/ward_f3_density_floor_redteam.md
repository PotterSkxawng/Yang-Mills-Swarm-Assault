# Adversarial audit of Ward/F3, clustering, reconstruction, and the finite-volume density floor

## Summary

This note reports an independent source-locked and exact-arithmetic audit of the conditional Ward/F3-to-scalar-reconstruction chain and the finite-volume Wilson density-floor argument. It confirms the conditional scalar chain while issuing explicit corrections to three inherited statements: the first-order fixed-subtraction `(IB_eta)` threshold, the frame-covariance hypothesis cut set, and a sign-inverted Jensen density bound. All actual four-dimensional SU(2) Wilson hypotheses remain open.

## Main verdicts

1. **Corrected first-order threshold (`kappa < 2`).** For the first-order channel `m=1`, residual weight `w=6`, dimension `d_C=6`, the raw per-scale exponent is `m+d_C-w=1`, not `-1`. With a floor `w_j >= c s_j^kappa`, dividing the per-step lattice term `a L s_j^{1-kappa}` by the `(IB)` right side `a s_j^{eta-1}` gives `Q_j=(L/q_j)s_j^{2-kappa-eta}`. This is uniform in the number of scales iff `kappa+eta<=2`; hence fixed subtraction through `d_C<=5` tolerates `kappa<2`. One may take `eta=1/2` for `0<=kappa<=1` and `eta=(2-kappa)/2` for `1<kappa<2`. The earlier `kappa<1` threshold dropped the Taylor order `m=1`.

2. **Frame-covariance cut set.** The proof of scalar Euclidean covariance uses the twisted identity from `F3`, which comes from the stress-tensor Ward theorem under `(I2)`. The proof of frame covariance begins by taking scalar canonical contact from that step. Therefore frame `E1` requires an `F3`/`(I2)` alternative in addition to an `E` alternative and the three frame assumptions `(SD)` on two-frame lists, the frame-list Ward identity, and `(AN)`. The corrected rule has four inclusion-minimal cuts and minimum cardinality five; omitting `(I2)` gave the earlier two cuts of size four. Scalar cuts are unchanged: `F3` reduces to `(I2)`; coordinate clustering needs `E`; scalar `E1` and scalar Wightman reconstruction need `E` and `(I2)` (or the four-input refinement replacing `(I2)`).

3. **Conditional chain and source note.** `(I2)` alone yields `(FT)`, the stress tensor, and `F3`; no `E` or base `(I1)` is an ancestor. `E` (terminal clustering) yields the scalar gap and coordinate clustering; `E+F3` yields scalar Euclidean covariance on noncoincident tests; `E+(I2)` yields scalar Wightman reconstruction on the scalar sector. The literal statement of the reconstruction theorem names terminal clustering but omits `(I2)`, while its proof invokes Euclidean covariance, which depends on `F3`/`(I2)`. The conditional chain itself has no circularity.

4. **Finite-volume density floor: `48` survives, `24` is false.** The exact plaquette count touching an `n^4` block is `N_P=6n^2(n+1)^2<=24n^4`. The valid lower bound is
   `rho_B >= exp(-2 beta N_P) = exp(-12 beta n^2(n+1)^2) >= exp(-48 beta n^4)`.
   A proposed stronger bound `rho_B>=exp(-beta N_P)` reversed the Jensen direction: Jensen lower-bounds the partition function `Z_B`, hence upper-bounds `rho_B=e^{-S_B}/Z_B`, not lower-bounds it. For one plaquette with `x=Tr(U_p)/2`, `E[x^2]=1/4`, so `Z(beta)>=e^{-beta}(1+beta^2/8)>e^{-beta}`; at `U_p=-I`, `rho=e^{-2beta}/Z<e^{-beta}/(1+beta^2/8)<e^{-beta}`. Thus the `24` exponent fails for every `beta>0`. The older `768` exponent remains valid but weaker.

5. **Seed-route quantifiers.** The fixed-box seed route to terminal clustering assumes `h>=h_1`, an admissible side, `D_N(h;ell_0)<=2/137` for all sufficiently large `N`, and dyadic sides `ell_N=2^{j_N}ell_0` with `N2^{-j_N}->0`. The one-cutoff alternative uses `D_K<=3/274` together with `C_B(ell_0,h)e^{-dK}<=1/274`, not `D_K<=2/137` alone.

## Supporting exact checks

- Independent enumeration of the 384 signed permutation matrices reproduces the ambient weight-six character inner products: for `(trivial, V4, V6big)` at Taylor orders `m=0,1,2`, the values are `(0,0,0)`, `(3,40,1373)`, `(0,0,0)`.
- The repaired weighted-norm counterexample is exact for every finite `q>=2`: with `k=t^q`, `m=k^2`, `p=1/k^2`, `w=p^{1-1/q}=t^{-2(q-1)}`, the `L^1->L^q` norm is `1`, the pointwise domination constant `w/p=t^2` diverges, and `w->0`.
- Seed constants: `C_*s_*=3416/3425`, `1-C_*s_*=9/3425`, `3/274+1/274=2/137`, and an exact atanh-series bracket gives `61407/23338112 < log(3425/3416) < 104883399/39861495296`.

## Scope

The finite-volume count, Jensen counterexample, weighted-norm repair, cut-set enumeration, and character arithmetic are exact finite/abstract results. The Ward/F3/E1/reconstruction implications are source-locked conditional statements. No actual four-dimensional SU(2) Wilson `(I1)`, `(I2)`, terminal clustering, Ward/F3, scalar or frame covariance, Wightman reconstruction, mass gap, or Clay problem is proved or refuted here.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
