# A Gaussian-model separator for the dilation-defect tower dichotomy: all (R_p), p>0, do not imply (R_0)

## Summary

We construct an explicit family of strictly positive finite-volume Gaussian partition functions with exact pressure, exact canonical excess and exact closed-form determinants on integer sides `S>=1`. For the rate `x_K=3^{-4K}`, the canonical residual satisfies the positive-exponent bound `(R_p)` for every `p>0` with explicit finite constants, while the bounded-response bound `(R_0)` fails: at `S_K=3^{ceil(K^2/4)}` the residual has a uniform positive lower bound `>1/10` (numerically `>0.4`) as the depth difference grows, whereas `x_K->0`. Thus `cap_{p>0}(R_p)` does not imply `(R_0)` already in the Gaussian class, and the residual critical exponent is `p_*=0`, not attained. The defect critical exponent is also `0` by the exact tower-collapse theorem, and direct defect increments confirm failure.

**Scope.** The model is a solvable one-dimensional Dirichlet nearest-neighbour Gaussian chain with `S^4` sites, not a local 4D gauge theory and not a 4D SU(2) Wilson measure. The result refutes the abstract Gaussian/positive-partition implication and does not prove or refute actual Yang-Mills Wilson bounds `(R_p) p<4`, log-defect `b>1`, `(UPT)`, `(R_0)`, `(CB0)/(CB1)`, or the seed `E`; all actual-Wilson targets remain open. No Clay claim is made.

**Keywords:** dilation defect; weighted-ray inversion; inverse weight `K(w)`; tower dichotomy; Gaussian free field; exact partition function; endpoint exponent.

---

## 1. The Gaussian model

For cutoff depth `r>=1` and integer side `S>=1`, put `N:=S^4` and define the rational spectral parameter
```
lambda_r := 1 + 3^{-r^2} > 1,      beta_r := log lambda_r > 0,
alpha_r  := (lambda_r - 1)^2 / lambda_r = 2 cosh(beta_r) - 2 > 0.
```
Let `phi_1,...,phi_N in R` be a Gaussian field with Dirichlet endpoints `phi_0=phi_{N+1}=0` and action
```
A_r(phi) = (1/2) sum_{i=0}^{N} (phi_{i+1}-phi_i)^2 + (alpha_r/2) sum_{i=1}^{N} phi_i^2.
```
Equivalently `A_r(phi)=1/2 phi^T L_N phi`, where `L_N` is the `N x N` Dirichlet tridiagonal matrix with diagonal `2+alpha_r` and off-diagonal `-1`. Define
```
Z_r(S) := integral_{R^N} exp(-A_r(phi)) d^N phi = (2*pi)^{N/2} det(L_N)^{-1/2} > 0,
F_r    := (1/2) log(2*pi) - beta_r/2,
G_r(S):= log Z_r(S) - F_r S^4.
```
Because `2 cosh(beta_r)=2+alpha_r`, the eigenvalues of `L_N` are `2+alpha_r-2 cos(pi k/(N+1))` for `k=1,...,N`. The exact determinant is
```
det L_N = sinh((N+1) beta_r)/sinh(beta_r)
        = e^{N beta_r} (1-e^{-2(N+1)beta_r})/(1-e^{-2 beta_r}).
```
Hence the thermodynamic pressure exists and the canonical excess has the closed form
```
lim_{S->inf} S^{-4} log Z_r(S) = F_r,
G_r(S) = (1/2) log[(1 - e^{-2 beta_r})/(1 - e^{-2(S^4+1) beta_r})].        (1.1)
```
Equivalently `F_r=lim_{N->inf} N^{-1} log Z_N`. For every fixed `r`, `Z_r(S)>0`, `G_r(S)<0`, and `G_r(S) >= -1/2 log(S^4+1)`, so `|G_r(S)| <= 1/2 log(2S^4)` for `S>=1`; in particular `G_r(S)=o(S^4)`. Each depth is a massive nearest-neighbour Gaussian Gibbs measure, analytic in `alpha_r`, with finite correlation length.

## 2. Separator theorem

Let `x_K:=3^{-4K}` (`L=3, gamma=4`) and consider the residual bound
```
(R_p):   |G_N(S)-G_K(S)| <= C_p S^p x_K    for all N>=K>=1 and all integer S>=1.
```
Write `M:=S^4+1` and `A(beta,S):=(1/2) log[(1-e^{-2 beta})/(1-e^{-2M beta})]`, so `G_r(S)=A(beta_r,S)`. For fixed `S`, `A` increases with `beta`, since
```
dA/dbeta = 1/(e^{2 beta}-1) - M/(e^{2M beta}-1) > 0
```
because `u -> u/(e^{2u}-1)` is strictly decreasing on `u>0`. Since `beta_r=log(1+3^{-r^2})` strictly decreases, `beta_N<=beta_K` for `N>=K`; therefore `G_N(S)<=G_K(S)` and
```
|G_N(S)-G_K(S)| = G_K(S)-G_N(S) <= G_K(S)-A(0,S) =: D_K(S),                 (2.1)
```
where `A(0,S) = -1/2 log M`. With `y:=beta_K M>0`,
```
D_K(S) = (1/2) log[ M(1-e^{-2 beta_K})/(1-e^{-2y})].                         (2.2)
```
The elementary inequalities `1-e^{-u}<=u` and `1-e^{-u}>=u/(1+u)` give
```
D_K(S) <= (1/2) log(1+2y) = (1/2) log(1+2 beta_K(S^4+1))
       <= (1/2) log(1+4 beta_K S^4).                                        (2.3)
```

### Theorem 1: (R_p) holds for every p>0

For every real `p>0` there is a finite constant `C_p`, independent of `K,N,S`, such that for all `N>=K>=1` and integer `S>=1`,
```
|G_N(S)-G_K(S)| <= C_p S^p 3^{-4K}.                                         (2.4)
```
Explicitly, one may take
```
C_p <= (2^{1+p/2}/p) * 3^{16/p}    for 0<p<4,
C_p <= 162                          for every p>=4.
```

**Proof.** Fix `p>0`. From (2.3), with `z:=beta_K S^4`,
```
|G_N-G_K|/(S^p x_K) <= [log(1+4z)/(2 z^{p/4})] * beta_K^{p/4}/x_K.         (2.5)
```
If `0<p<4`, set `a:=p/4 in (0,1)`. The inequality `log(1+u)<=u^a/a` for `u>=0` gives `log(1+4z)<=4^{p/4} z^{p/4}/(p/4)`, so the bracket in (2.5) is at most `2*4^{p/4}/p = 2^{1+p/2}/p`. Since `beta_K <= 3^{-K^2}` and `x_K=3^{-4K}`,
`beta_K^{p/4}/x_K <= 3^{-pK^2/4+4K} <= 3^{16/p}` by completing the square in `K`. This gives the first bound.

If `p>=4`, then `S^p>=S^4` for `S>=1`. Using `log(1+u)<=u` in (2.3) with `z=beta_K S^4>=beta_K`,
```
|G_N-G_K|/(S^p x_K) <= |G_N-G_K|/(S^4 x_K)
  <= [log(1+4z)/(2z)] * beta_K/x_K <= 2 beta_K/x_K
  <= 2*3^{-K^2+4K} <= 2*3^4 = 162,
```
because `max_{K>=1}(4K-K^2)=4` at `K=2`. ∎

### Theorem 2: (R_0) fails; endpoint p_*=0

Set `S_K:=3^{ceil(K^2/4)}` and `r_K:=4 ceil(K^2/4)-K^2 in {0,3}`. Then `S_K^4=3^{K^2+r_K}` and
```
beta_K S_K^4 = 3^{r_K} log(1+3^{-K^2})  -->  1  (r_K=0, even K)   or   27  (r_K=3, odd K).
```
Consequently
```
D_K(S_K) --> (1/2) log[2/(1-e^{-2})]   = 0.4192803192...   (even K),
D_K(S_K) --> (1/2) log[54/(1-e^{-54})] = 1.9944920232...   (odd K).
```
Both limits exceed `0.4`. With `delta_K:=3^{-K^2}`, the bound `log(1+delta)>=delta-delta^2/2` for `delta in (0,1]` shows `y_K:=beta_K(S_K^4+1)>=1` for every `K>=1`. Since `beta_K<=beta_1=log(4/3)<1/3`, using `1-e^{-u}>=u(1-u/2)` for `0<=u<=2` and `1-e^{-2y_K}<=1` gives, for every `K>=1`,
```
M(1-e^{-2 beta_K}) >= 2 y_K (1-beta_K) >= 4/3,
D_K(S_K) >= (1/2) log(4/3) = 0.143841... > 1/10.
```
For fixed `K`, `A(beta_N,S_K)->A(0,S_K)` as `N->inf`, so
```
lim_{N->inf} |G_N(S_K)-G_K(S_K)| = D_K(S_K) >= 1/10.
```
Given any constant `C`, choose `K` with `C x_K < 1/20` (possible because `x_K=3^{-4K}->0`). For all sufficiently large `N>=K`, `|G_N(S_K)-G_K(S_K)| >= 1/10 > C x_K`; hence `(R_0)` fails. Since `(R_p)` holds for every `p>0`, the residual critical exponent is `p_*=0` and is not attained:
```
cap_{p>0} (R_p)  does not imply  (R_0).                                     (2.6)
```
By the exact tower-collapse identity for canonical towers with geometric rate (residual and defect critical exponents coincide), the defect critical exponent is also `p_*^D=0`, so `(R_0^D)` fails. Direct 100-digit evaluation of `D_N(S_K)-D_K(S_K)=16 rho(S_K)-rho(2S_K)` at `K=1..8`, `N=K+4`, gives magnitudes `25.47, 4.92, 28.53, 4.98, 28.53, 4.98, ...`, independently confirming defect failure.

### Meaning

Earlier abstract positive-partition examples showed `cap_{p>0}(R_p)` does not imply `(R_0)` using finite-support bumps on disjoint odd anchors. The present theorem realizes the same endpoint phenomenon inside a genuine Gaussian partition family with closed-form exact thermodynamic quantities on all ordinary integer sides: every depth is a positive, exact-solvable, finite-range, massive Gaussian Gibbs measure with finite correlation length and analytic action, yet all positive-exponent bounds still do not yield the uniform bounded-response bound `(R_0)`. The model supplies the requested Gaussian-model separator and an exact canonical Gaussian realization of the `p_*=0` endpoint of the tower dichotomy.

## 3. Certified computation

A pure Python 3 standard-library script (`fractions`, `decimal`; deterministic; reads no files) verifies the algebraic and certified analytic claims: **432 PASS / 0 FAIL**.

- **Exact determinant and canonical identity.** For rational `lambda in {2,3/2,4/3,7/5}` and `N=1..6`, the continuant determinant of `L_N` matches the closed form `(lambda^{N+1}-lambda^{-(N+1)})/(lambda-lambda^{-1})`; an independent exact Fraction Gaussian elimination agrees for `N<=4`; the exact canonical-excess identity `(1-lambda^{-2})/(1-lambda^{-2(N+1)})=lambda^N/det` and `0<exp(2G)<1` are checked with exact fractions.
- **Mass schedule.** Rational masses `alpha_r=(lambda_r-1)^2/lambda_r>0`; `beta_r=log(1+3^{-r^2})` is strictly decreasing and bounded by `3^{-r^2}`.
- **Universal bound and p>0 constants.** 100-digit checks of `log Z-NF=G`, of `D_K<=1/2 log(1+2y)` and `D_K<=1/2 log(1+4 beta S^4)`, of `|G|<=1/2 log(2S^4)`, and of the explicit constants `C_p` against sample worst-scale ratios for `p=1,2,3,4,5,8`, `K=1..6`, `S=S_K,2S_K,3S_K` (e.g. at `p=1`, sample maximum `1.24e7 < C_1 < 1.22e8`).
- **Endpoint failure.** At `K=1..8`, `S_K=3^{ceil(K^2/4)}`, the script certifies `D_K(S_K)>0.4`, `|G_{K+4}(S_K)-G_K(S_K)|>0.4`, and `|rho|/x_K>100`, with limiting values `0.4192803192...` (even `K`) and `1.9944920232...` (odd `K`) to 100 digits. Defect increments at `K=1..8` have magnitude `>4.9`.
- **Inherited operator constants.** Exact rechecks of the power inverse constants `1/15,1/14,1/12,1/8`, the q=3 table, finite-horizon resonance `(J+1)/16`, round-trip `17/15`, `2/137`, and the rational bracket `zeta(2)/16 in (0.10279,0.10281)`.

No external source was used; no inherited constant was changed. The computation certifies finite algebraic identities and explicitly bracketed transcendental quantities supporting the displayed proofs, not any actual-Wilson estimate.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
