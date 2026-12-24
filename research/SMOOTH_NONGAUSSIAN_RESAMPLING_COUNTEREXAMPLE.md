# Smooth isotropic non-Gaussian counterexample to covariance-only resampling-Poincare barriers

**Campaign role:** C21 UV-wing `(GC*)/(CD-poly-W)` exploitation reserve.
**Labels (strict):** `PROVED` (exact theorem/proof and exact rational arithmetic), `COUNTEREXAMPLE` (explicit smooth full-support family, not a 4D SU(2) Wilson model), `OPEN` (actual 4D SU(2) Wilson `(GC*)/(CD-poly-W)`).

## 0. Result

earlier report proved that for every centered Gaussian field with covariance `mI <= C <= MI` and every cube family, `E_n(f) >= (m/M) Var(f)` for all `f in L^2`; it left open whether smooth positive densities or isotropic covariance rescue a non-Gaussian barrier, and used a singular parity measure on `{\pm 1}^3` to show Gaussianity is needed.

**Theorem (`PROVED`; smooth isotropic counterexample).** Let `E={y in {+1,-1}^3 : y_1 y_2 y_3=1}` (4 points), `Y` uniform on `E`, `Z ~ N(0, eps^2 I_3)` independent, and `X=Y+Z`. For every `eps>0`:
1. `X` has a strictly positive `C^infinity` density on `R^3`: `p_eps(x) = (4(2 pi eps^2)^{3/2})^{-1} sum_{y in E} exp(-|x-y|^2/(2 eps^2))`.
2. `E X = 0` and `Cov(X) = (1+eps^2) I_3` exactly; the covariance condition number is `1` for every `eps>0`.
3. For `f(x)=x_1` and singleton cubes (`n=1` on any finite coordinate family containing the 3 coordinates; in particular a 4D torus `L^4` with `L>=2` by taking `N` independent blocks),
   `E_1(f) = E Var(X_1 | X_2,X_3) <= E[(X_1-X_2 X_3)^2] = 3 eps^2 + eps^4`,
   while `Var(f)=1+eps^2`. Hence
   `lambda_1(mu_eps) <= (3 eps^2 + eps^4)/(1+eps^2) -> 0` as `eps -> 0`.

Thus **even full-support `C^infinity` densities, independent additive Gaussian noise, and perfectly isotropic covariance (condition number `1`, hence `m/M=1`) do not imply any positive resampling-Poincare lower bound on the full non-Gaussian `L^2` sector**. Any extension of the earlier report Gaussian barrier must use a genuine non-Gaussian hypothesis (e.g. log-concavity/strong concavity with quantified constants or an independence/product structure), not covariance bounds, density positivity, or finite density ratios. Actual 4D SU(2) Wilson `(GC*_1)/(CD-poly-W)/(SVG-W)` remain `OPEN`.

## 1. Proof

The density is the four-Gaussian mixture displayed above, strictly positive and `C^infinity`. For `Y`, direct enumeration of the four even-parity sign vectors gives `E Y_i=0`, `E Y_i^2=1`, and `E Y_i Y_j=0` for `i != j` (pairwise independence; the triple product equals `1`). Independence of `Y` and centered `Z` gives `E X=0` and `Cov(X)=I_3+eps^2 I_3`.

For item 3, `X_1 = Y_1+Z_1`, `X_2 X_3 = (Y_2+Z_2)(Y_3+Z_3)`, and on `E` one has `Y_1=Y_2 Y_3`. Subtracting,
`X_1 - X_2 X_3 = Z_1 - Y_2 Z_3 - Y_3 Z_2 - Z_2 Z_3`.
Using independence, zero means, `E Z_i^2=eps^2`, `E Z_i^4=3 eps^4`, and `E[Z_2^2 Z_3^2]=eps^4`, all cross terms vanish and
`E[(X_1-X_2 X_3)^2] = eps^2+eps^2+eps^2+eps^4 = 3 eps^2+eps^4`.
Because `X_2 X_3` is a function of the conditioning variables `(X_2,X_3)`, the conditional-variance identity `E Var(X_1|X_2,X_3) = min_g E[(X_1-g(X_2,X_3))^2] <= E[(X_1-X_2 X_3)^2]` proves the bound. `Var(X_1)=1+eps^2`. The singleton-cube identity `E_1(f)=sum_{x} E Var(f | X_{Lambda\{x\}})` reduces to `E Var(X_1|X_2,X_3)` on a 3-coordinate block because only the anchor at `x_1` omits `X_1`; for a finite product of blocks over a torus, all terms outside the block contribute zero. This proves the theorem; `lambda_1` is nonnegative, so the upper bound tending to `0` is sharp enough to show no uniform positive lower bound exists.

## 2. Certified exact checks and comparison table

`checks.py` (pure Python 3 stdlib, exact `Fraction` arithmetic, no file reads) verifies:
- enumeration of `E`: `E Y_i=0`, `E Y_i Y_j=0` (`i!=j`), `Y_1=Y_2Y_3` on all four states;
- exact Gaussian-polynomial expectation of `(X_1-X_2X_3)^2` equals `3 eps^2+eps^4` for symbolic rational `eps`, using `E Z_i^2=eps^2`, `E Z_i^4=3eps^4`, `E Z_i^2 Z_j^2=eps^4`;
- exact covariance `(1+eps^2) I_3` and condition number `1`;
- exact rational ratio bounds: `eps=1/2 -> 13/20=0.65`, `eps=1/10 -> 301/10100=0.02980198...`, `eps=1/100 -> (3/10000+1/100000000)/(1+1/10000)=30001/100010000=0.000299980...`, monotone decreasing to `0`;
- limiting singular boundary `eps=0`: the same calculation gives `E_1(X_1)=0` for the uniform even-parity measure with covariance `I_3`, recovering the earlier report boundary counterexample as a special limit, but now with positive smooth density for every `eps>0`.

**Comparison.** earlier report's Gaussian theorem gives `E_1(f) >= Var(f)` when `m=M` (condition number `1`). For the family above the covariance is exactly scalar (`m=M=1+eps^2`), yet `lambda_1(mu_eps) <= (3eps^2+eps^4)/(1+eps^2) < 1` for every `eps in (0,1)`. Hence the Gaussian/Wick-chaos hypothesis in earlier report cannot be replaced by second moments, smoothness, full support, or a finite Gaussian density ratio; the exact theorem's scope remains the Gaussian `L^2` class.

## 3. Files and reproducibility

- `the working archive report/REPORT.md` (this report), `the working archive report/checks.py` -> `checks.log`.
- Run: `cd the working archive report && python3 checks.py` (pure stdlib, deterministic, exact Fractions).
- Public-safe submission via `the release process/submit_public.py --wave report --slot earlier report`; no shared/the public repository edits.

**Final labels.** Smooth full-support isotropic counterexample theorem and exact variance/conditional-variance identities: `PROVED`. Explicit family refuting covariance/smoothness-only `(GC*)` barriers: `COUNTEREXAMPLE` (abstract probability model, not 4D SU(2) Wilson). Actual 4D SU(2) Wilson `(GC*_1)/(CD-poly-W)/(SVG-W)`, `(H2)`, mass gap, and Clay problem: `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
