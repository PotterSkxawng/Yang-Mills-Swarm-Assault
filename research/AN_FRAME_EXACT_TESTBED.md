# Certified exact testbed for the annular frame condition (AN)

## Summary

For the Euclidean frame-covariance leaf based on the annular condition (AN) of Smith's Section 8, we give a deterministic pure-standard-library exact rational/integer testbed certifying the quantitative pieces used in the annular estimate: the lattice shell cell count and its constant, the exact asymptotic, the sharp decay threshold, a liminf quantifier witness, exact four-dimensional Gaussian Wick coefficients, and exact representation-theory facts for the 19-dimensional curvature-frame block. Every claim is finite/rational or a model-class Gaussian generalized-free-field computation. No theorem about the actual four-dimensional SU(2) Wilson lattice theory is claimed; the actual Wilson leaf remains unproven.

## Certified results

1. **Annular shell count.** The cover shell of the annular proof is `{k in (1/2)Z^4 : R-1 <= |k| <= 2R+1}`. Exact integer enumeration gives counts 6577, 49624, 188864, 512760, 1136056, 2208336, 3898384, 6408560, 9967424, 14844080, 21313736, 29696424 for integer R=1..12, and 20184, 102032, 320848, 778528 for R=3/2,5/2,7/2,9/2.
2. **Constant and asymptotic.** Each coordinate of `m=2k` is bounded by `4R+2`, giving the global bound `N(R) <= (8R+5)^4 <= 4096(1+R)^4` (valid constant c0=4096). A four-dimensional volume sandwich proves `N(R)/R^4 -> 120*pi^2`; exact rational Machin bounds bracket `pi` and certify `1184.35 < 120*pi^2 < 1184.36`. Exact polynomial expansion gives leading deviations `144*pi^2/R` and `448*pi^2/R`.
3. **Cutoff transfer.** The exact identity `16 r^4 - (r+2)^4 = 256t + 288t^2 + 112t^3 + 15t^4` with `t=r-2>=0` certifies `(r+2)^4 <= 16 r^4` for `r>=2`, with equality at `r=2`. Hence `(r_j+2)^4 E(r_j) <= 16 r_j^4 E(r_j) -> 0` along the subsequence provided by liminf.
4. **Sharp threshold.** For `E(R)=C R^{-p}` (`C>0`), `R^4E(R)=C R^{4-p}`: `p>4` passes, `p=4` stays at the positive constant `C` (critical failure), and `p<4` diverges. A three-power criterion would wrongly pass `p=3`.
5. **Liminf is essential.** An exact rational nonincreasing step function has `R^4E(R)=2^{-n}` at block starts and stays in `[2,64]` just before block drops, so `liminf R^4E=0` while `limsup>0`; an unbounded variant has `limsup=+infinity`. Convergence or boundedness cannot replace liminf.
6. **Exact integration-by-parts check.** For polynomial bumps `w(x)=(1-x^2)^k` (k=2..6, rescaled) exact rational quadrature verifies `int x w'(x) = -int w` and `int w'=0`; for k=3, `I0=32/35`, `I1=-32/35`, `I2=0`, giving the four-dimensional identity `int d_mu omega u_rho = -delta_{mu rho} int omega` on product tests.
7. **Four-dimensional Gaussian Wick coefficients.** For a free massless scalar with `G(z)=c/|z|^2`:
   - `⟨T00(z) :phi^2:(0)⟩_conn = 4c^2/|z|^6`; with `c=1/(4*pi^2)` this is `1/(4*pi^4 |z|^6)`; more generally `4c^2(2 n0^2 - 1) R^{-6}`, nonzero in every direction.
   - `⟨T00(z) phi(0) phi(x)⟩_conn` at `z=R e0`, `x=e0` equals `4c^2/(R^3(R-1)^3) ~ 4c^2 R^{-6}`; the provisional product `d0^2 G(z) G(z-x)` equals `6c^2/(R^4(R-1)^2) ~ 6c^2 R^{-6}`. Both have exponent 6, not 4.
   - For independent centered Gaussian fields, `⟨T_S(z) J(0) S(x)⟩_conn = 0` (no species-compatible Wick matching).
   - Critical `R^{-4}` frame two-points exist: `⟨d_mu phi(z) d_nu phi(0)⟩ = 2c R^{-4}(delta_{mu nu} - 4 n_mu n_nu)`, traceless, zero spherical average, directional sup `6c R^{-4}`; and the Wick square `⟨:phi^2:(z) :phi^2:(0)⟩ = 2 c^2 R^{-4} = 1/(8*pi^4)|z|^{-4}`, scalar and surviving angular averaging.
8. **Kallen-Lehmann threshold table.** A positive spectral density `rho(s) ~ c s^alpha` near zero gives `G(r) ~ const r^{-4-2alpha}`. Thus `alpha=0` (bounded density) is critical `R^{-4}` and fails, `alpha>0` passes, `alpha=-1/2` is integrable but fails (`R^{-3}`), and a log-vanishing density `rho ~ c/log(1/s)` gives `R^{-4}/log r`, which passes with no power gain. Exact Gamma-product constants are `1/pi^2`, `8/pi^2`, `192/pi^2` for alpha=0,1,2 and `3/(4*pi)`, `1/(4*pi)` for alpha=1/2,-1/2.
9. **Curvature-frame representation certificate.** The symmetric-square space `Sym^2(Lambda^2 R^4)` has dimension 21 and decomposes orthogonally as scalar part (2) plus `A` (9) plus `W` (10), with `V19=A+W` of dimension 19. Exact integer matrices give `D(-1)=I`, trace of the 3-cycle on `V19` equal to `-2`, fixed spaces of `B4+` of dimensions 2 (equal to the scalar part) and 0 on `V19`; character averages give `Hom_B4(Lambda^2,F)=0`, `Hom_B4(A,W)=0`, `End_B4(A)=2`, `End_B4(W)=3`, `End_B4(V19)=5`, and `dim Hom_B4(Lambda^2, End V19)=10`. Invariance is checked on six exact rational SO(4) rotations (`cos=3/5, sin=4/5`) and the hyperoctahedral generators; the 384 signed permutations are exact and distinct.
10. **Transfer-matrix toy.** For rational `E(R)=2^{-R}`, exact Bernoulli bounds certify `R^4 E(R)<=256` for all R, and a 2x2 rational positive-definite reflection-positive Gram matrix is checked explicitly.

## Corruption controls and reproducibility

Each certificate is paired with a deliberately corrupted input (fake source anchor, c0=512, off-by-one count, misclassified critical p=4, exponent shift 10^4, liminf replaced by lim, R^3 criterion, sign-flipped integration by parts, claimed R^{-4} decay of the stress-scalar correlator, nonzero derivative trace, nonzero product Wick term, nonzero B4-hom space, wrong 3-cycle trace, and ln2>1); every corrupted assertion is rejected. The checker uses only Python 3 standard-library exact `fractions`/integer arithmetic, is deterministic, reads only the source text for anchor verification, and logs all PASS/FAIL lines. It reports 96 PASS and 0 FAIL.

## Scope

All statements are exact finite/rational arithmetic, analytic corollaries with exact rational coefficients, or four-dimensional Gaussian model-class calculations. None establishes the annular condition or frame covariance for the actual four-dimensional SU(2) Wilson theory, whose relevant leaves remain open.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
