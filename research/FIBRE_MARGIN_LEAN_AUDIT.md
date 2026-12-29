# Machine-checked fibre-margin core and an exact Schur-equality erratum

## Summary

For the finite-dimensional block algebra behind the fibre-margin `(W) <-> M2` analysis, we provide:

1. A self-contained Lean 4 core (`FibreMarginCore.lean`, `import Init` only, no Mathlib, no `sorry`) whose 44 printed declarations depend only on the standard axioms `[propext, Classical.choice, Quot.sound]`. It proves the sharp rational sandwich, strict lower-edge, scalar Schur bracket and ceiling, effective-range bound `kappa <= rho * s`, sharp equality `rho = alpha_D`, the hidden/coupled-block families, and exact finite product-Gaussian/product-Haar certificates.
2. An independent pure-standard-library exact-rational certificate reproducing the core, random block stress tests, exact product-Gaussian spectra for `m = 1..5`, `n' = 2,4,8`, exact 2D `Z_2` weights, and corruption controls: **80 PASS / 0 FAIL**.
3. An exact rational counterexample to a previously printed lower-equality criterion: requiring a bottom eigenvector `v` of `D` with `Bv = 0` does **not** imply `alpha_SDPI = alpha_D`. The corrected criterion and a reversed-inequality prose erratum are recorded below.

Everything is finite-dimensional rational/model-class algebra. No actual 4D `SU(2)` Wilson theorem is claimed; actual-Wilson fibre-margin, coherence, Schur-margin and spectral questions remain open.

## Setting and notation

On `H_c (+) H_v`, let `T = [[A,C],[C*,D]]` with `A>0`, `D>0`, `0 <= T <= c0 I`, and put
`B = C* A^{-1} C`, `s = lambda_max(B) = W/n'^2` with `W = n'^2 ||C* A^{-1/2}||^2`,
`kappa = lambda_max(D^{-1}B) = ||A^{-1/2} C D^{-1} C* A^{-1/2}||`,
`alpha_D = 1/lambda_min(D)`,
`S_V = D - B`, `alpha_SDPI = 1/lambda_min(S_V)`.

For the effective-range constant, `R = range C* = range B` and
`rho = ||(P_R D^{-1} P_R)|_R||` (with `rho = 0` if `R = {0}`).

For the two-channel arrowhead family we take `H_c = R`, `H_v = R^2`, `A = a > 0`, `C = (c1,c2)`, `D = diag(d1,d2)` (full block `T = [[a,c1,c2],[c1,d1,0],[c2,0,d2]]`). Then
`normSq = c1^2 + c2^2`, `num = c1^2/d1 + c2^2/d2`, `s = normSq/a`, `W = n'^2 s`, `kappa = num/a`, `rho = num/normSq`, and for `d1 <= d2`, `alpha_D = 1/d1`.

## Machine-checked results

### Scalar rational block

- Sharp sandwich `W/(c0 n'^2) <= kappa <= alpha_D W/n'^2` under `A>0, 0<D<=c0, n'>0`; `M2 => W`; `(W) + alpha_D<=a0 => M2`.
- Sharp scalar S1 family `(A,C,D)=(1,1/n,1/n'^2)`: `W=1`, `kappa=1`, `alpha_D=n'^2`; admissibility in `0<=T<=c0 I` requires `c0>=1+1/n'^2`. The abstract S2 `D=n'^2` violates `D<=c0` once `n'^2>c0`.
- Under full admissibility and `C != 0`, the lower edge is strict: `W/(c0 n'^2) < kappa`.
- Scalar Schur identities: `alpha_SDPI = alpha_D/(1-kappa)`; `alpha_D <= alpha_SDPI`; `alpha_SDPI = alpha_D` iff `C = 0`; scalar Schur ceiling: if `alpha_D<=a0`, `W<=K_W`, and `q = a0 K_W/n'^2 < 1`, then `alpha_SDPI <= a0/(1-q)`. Exact attaining block at `q=1/2`: `A=1/4,C=1/4,D=1/2,n'=2,c0=4` gives `W=1, alpha_D=2, kappa=1/2, alpha_SDPI=4`; threshold block `A=5/8,C=1/2,D=1/2,n'=2,c0=4` gives `W=8/5, alpha_D=2, kappa=4/5, alpha_SDPI=10`.
- Tower/count arithmetic: `(M/n')^4=(L/n)^4`; corrected product-Haar hit count `N_hit = n'^3(n'+2)`, quotient `1+2/n'` (the older `(n'+1)^2 n'^2` overcounts by exactly `1/n'^2`); hidden-layer cube-hit count `M n'^3 = r n'^4` and bound algebra `48 r n'^4(1-m) <= 96 r n'^4 q` for `1-m<=2q`.
- Product-Gaussian rational compression eigen-certificates for chaos `m=2,3,4` at `n'=2` with spectrum `{1, 1+1/(2n')}` and `{1, 1+2^{1-m}/n', 1+1/n' (m-2 times)}`; the independent certificate extends nullity checks to `m=1..5`, `n'=2,4,8`.

### Effective-range margin in the arrowhead family

- Weighted Cauchy-Schwarz identity:
  `(c1^2/d1 + c2^2/d2)(d1 x1^2 + d2 x2^2) - (c1 x1 + c2 x2)^2 = (c1 d2 x2 - c2 d1 x1)^2 / (d1 d2) >= 0`.
  Hence `q_B(x) <= kappa q_D(x)` for all `x`, with equality at `x_i = c_i/d_i`; this proves the exact variational value of `kappa`.
- `kappa = rho * s`; `rho <= alpha_D`; and for `d1 <= d2`, `rho = alpha_D` iff `c2 = 0` or `d1 = d2` (from `1/d1 - rho = c2^2(d2-d1)/(d1 d2 normSq)`).
- Upper Schur equality family: if `c2=0`, `d1<=d2`, `d1-c1^2/a>0`, then `alpha_SDPI = alpha_D/(1-kappa)` (non-scalar `D=diag(1,2), C=(1/2,0), A=1` gives `4/3`).
- Hidden family `D=diag(eps,1)`, `C=(0,1/2)`, `A=1`, `0<eps<3/4`: admissible, `W=1`, `kappa=1/4`, `rho=1`, `alpha_D=alpha_SDPI=1/eps`; full fibre margin fails while `W,kappa` stay fixed.
- Coupled-bottom family `D=diag(2/k^2,1)`, `C=(1/k,0)`, `A=1`, `k>=5`: admissible, `W=4/k^2`, `kappa=1/2`, `rho=alpha_D=k^2/2`, `alpha_SDPI=k^2`; `W -> 0` while `kappa` stays `1/2` and `rho=alpha_D -> infinity`.

## Exact counterexample to the printed lower-equality criterion

An earlier block-margin note stated: "`alpha_SDPI = alpha_D` iff there exists a nonzero bottom eigenvector `v` of `D` with `Bv = 0`." This is false as printed.

Take `A=1`, `C=(0,5/4)`, `D=diag(1,2)`, `n'=2`, `c0=4`. Then
`T = [[1,0,5/4],[0,1,0],[5/4,0,2]]` satisfies `0 <= T <= 4I` (the nontrivial `2x2` block has trace `3`, determinant `7/16>0`, eigenvalues in `(0,4)`; the untouched channel has eigenvalue `1`). Also `B = diag(0,25/16)`, so `kappa = 25/32 < 1`, and `e1` is a unit bottom eigenvector of `D` with `B e1 = 0`. However `S_V = D - B = diag(1, 7/16)`, so `lambda_min(S_V)=7/16`, `alpha_D=1`, `alpha_SDPI=16/7 != 1`.

The proof error is that `Bv=0` for a bottom vector only yields `lambda_min(S_V) <= lambda_min(D)` (the automatic direction from `S_V<=D`); a different channel can make `lambda_min(S_V)` strictly smaller.

**Corrected criteria.**
1. In general, `alpha_SDPI = alpha_D` iff `lambda_min(S_V) = lambda_min(D)`; equivalently, a bottom vector with `Bv=0` exists **and** `S_V >= lambda_min(D) I` (i.e. `B <= D - lambda_min(D) I`).
2. In the `2x2` diagonal rank-one family with `c1=0`, `d1<=d2`, `d2-c2^2/a>0`, the exact iff is `c2^2/a <= d2-d1`.
3. The upper-equality characterization from the same note survives: `alpha_SDPI = alpha_D/(1-kappa)` iff a bottom eigenvector `v` of `D` satisfies `Bv = kappa lambda_min(D) v`.

A second prose erratum: for the mixed example `D=diag(1,2)`, `A=1`, `C=(3/17,4/17)`, the earlier note wrote `alpha_SDPI > 1/(1-kappa)` when upper equality fails. The general bracket gives `alpha_SDPI <= alpha_D/(1-kappa)`; failure of equality gives strict `<` (here exact positive-definiteness gives `alpha_SDPI < 289/272 = 1.0625`, approximately `1.034025`).

## Independent checks and reproducibility

- `FibreMarginCore.lean`: Lean 4 (`leanprover/lean4:v4.37.0-rc2`), `import Init` only. Exit 0; 44 `#print axioms` lines, all `[propext, Classical.choice, Quot.sound]`; no `sorry`, `admit`, custom `axiom`, or `native_decide`.
- Exact-rational certificate (`cert.py`): 80 PASS / 0 FAIL. Random stress: 300 scalar blocks (260 Schur identity/equality checks, 90 ceiling inequalities), 198 arrowhead blocks (variational identity/attainment, `rho` equality case, 106 strict-upper positive-definite witnesses). Exact 2D `Z_2` `4x2`, `m=1/2` enumeration: `P(+)=387/514`, `P(-)=127/514`, `E[sigma_p]=130/257 >= 1/2`, `P(-) <= 1/4`; older values `E=387/514` and `P(-)=127/1028` are wrong (the GKS inequalities themselves survive). Five corruption controls reject tampered values.
- Consumer sample arithmetic: `K1=1/4 <= K1*=1/2`, `u=2`, `r=2`, `K_inf=1/2`, `log Gamma <= 7/12`, rigorous Taylor upper `exp(7/12) < 179201/100000`, certified `varpi >= 0.279017573 > 279017/1000000`.

## Scope

All results are exact finite-dimensional/rational block algebra, product-Gaussian finite chaos computations, or finite-lattice count identities. They are not theorems for actual 4D `SU(2)` Wilson lattice gauge theory; actual-Wilson fibre-margin, weighted coherence, Schur margin, coarse-excess and spectral bounds remain open.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
