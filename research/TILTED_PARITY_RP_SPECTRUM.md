# Exact Tilted-Parity Resampling-Poincaré Spectrum and a Bounded-Density Counterexample

## Summary

For the bounded-density resampling-Poincaré barrier on finite product spaces (`E_n^mu(f) >= (a/b) Var_mu(f)` whenever `0 < a <= dmu/dnu <= b`), we compute the exact spectrum for the tilted-parity family and test whether the constant can be improved to the lower density bound `a`.

- **Theorem (exact tilted-parity spectrum).** Let `nu` be uniform on `{±1}^N` and let `mu_{N,eps}` have density `1 + eps * prod_i x_i`, `0 <= eps < 1`. Then `a=1-eps`, `b=1+eps`, and
  `lambda_1(mu_{N,eps}) = (N - sqrt(N^2 - 4(1-eps^2)(N-1)))/2`.
  For `N=2`, `lambda_1 = 1-eps = a`, so `lambda_1/(a/b) = 1+eps = b`. As `eps -> 0`, `lambda_1/(a/b) -> 1`; for every fixed `eps>0`, `lambda_1 > a/b` strictly in this family. As `eps -> 1`, the ratio tends to `2` for `N=2` and to `4(N-1)/N >= 8/3` for `N>=3`.
- **Counterexample to `lambda_1 >= a`.** On `{±1}^3`, take the symmetric probability density (relative to uniform `nu`) with `p(011)=p(100)=47/100` and `p(s)=1/100` on the other six states. Then `a=2/25`, `b=94/25`, `a/b=1/47`. For `f=x_2+x_3`, exact rational arithmetic gives `Q_1(f)=71/300`, `Var(f)=96/25`, hence
  `lambda_1(mu) <= Q_1(f)/Var(f) = 71/1152 ~= 0.0616319444 < a = 2/25 = 0.08`,
  while `71/1152 > 1/47`. Thus the barrier constant `a/b` survives, but the naive strengthening `lambda_1 >= a` is false.

## Proof of the exact spectrum

In the nonconstant Walsh basis `chi_S(x)=prod_{i in S} x_i` (`emptyset != S subseteq [N]`), direct conditional-expectation calculation gives `Q_1(chi_S,chi_T)=0` for `S != T`, `Q_1(chi_S,chi_S)=|S|(1-eps^2)`, `C(chi_S,chi_S)=1` for `S != [N]`, `C(chi_[N],chi_[N])=1-eps^2`, `C(chi_S,chi_{S^c})=eps`, and all other entries zero. Each pair `{S,S^c}` with `|S|=k` therefore gives a `2x2` generalized eigenproblem `Q=diag(k,N-k)(1-eps^2)`, `C=[[1,eps],[eps,1]]`, with roots `(N ± sqrt(N^2-4(1-eps^2)k(N-k)))/2`. Since `k(N-k)>=N-1`, the minimum occurs at `k=1` or `k=N-1`, giving the displayed formula.

## Certified checks

The computation is reproduced by pure Python 3 standard-library code in exact `Fraction` arithmetic: exact Walsh matrices, exact PSD/singularity certificates for `N=2`, rational brackets of the closed-form root for `N=2,3,4`, and the exact counterexample (`Q=71/300`, `Var=96/25`, ratio `71/1152`). All 40 checks pass.

**Scope.** These are finite-product probability-space results only; they are not statements about four-dimensional SU(2) lattice Wilson measures.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
