# Isotropic four-field local RP/PSTS separator for the tuned-box criterion

## Summary

Let `q >= 2`, `r in (0,1)`, and `T(r) = r I_q + ((1-r)/q) J_q`, the symmetric `q x q` stochastic matrix with eigenvalues `1` (simple) and `r` (multiplicity `q-1`). On the four-dimensional torus `Lambda(n) = product_{mu=1}^4 Z/n_mu Z`, put four independent `q`-state fields `sigma^{(1)},...,sigma^{(4)}` with nearest-neighbour Gibbs weight

`W(sigma) = product_{mu=1}^4 product_{x in Lambda(n)} T(r)_{sigma^{(mu)}_x, sigma^{(mu)}_{x+e_mu}}`.

This is a local, hypercubic-isotropic four-field spin model whose partition function is

`Z(n) = product_{mu=1}^4 [1 + (q-1) r^{n_mu}]^{prod_{nu != mu} n_nu}`.

It satisfies the positive symmetric torus system (PSTS) axioms: it is permutation-symmetric in the four torus lengths (P1) and for every spatial torus `s=(s_1,s_2,s_3)` there is an explicit positive self-adjoint Hilbert-Schmidt operator `T_s = c(s) T(r)^{otimes V(s)}`, `c(s)=prod_{mu=1}^3 [1+(q-1)r^{s_mu}]^{V(s)/s_mu}`, with `Z(s,M)=Tr T_s^M` for all `M>=1` (P2). It is reflection-positive, its natural transfer matrices are entrywise strictly positive with a simple Perron eigenvalue, it has nearest-neighbour spatial coupling in all three spatial directions, and its normalized spectral gap is `1-r` independently of the spatial torus, giving uniform physical gap `-N log r_N` when `r=r_N`.

On the principal box `s=(2T)^3`, time `T`, its trace defect is exactly

`X_T = (2T)^3 log(1 + (q-1) r_N^T)`.

For `r_N = 1 - gamma_N/N` with `liminf gamma_N / log N = 0` (in particular, for any bounded physical gap `gamma_N <= G`, e.g. `gamma_N=1`), the family fails the tuned-box criterion: for every fixed `t0>0` and all sufficiently large `N`, `X_T > 1/8192` for every integer `3 <= T <= N t0`. Conversely, `(B_tun)` holds if and only if `liminf gamma_N/log N > 0`; in particular, a uniform normalized gap `r_N <= 1-gamma_0` gives a convergent family.

The mechanism is that the three spatial fields do not couple in time: their transfer factors multiply both `Tr T_s^M` and `||T_s||^M` by the same scalar and cancel in `X`, while their hypercubic field permutation symmetry restores PSTS permutation symmetry in the partition function. Thus locality, reflection positivity, strict positivity, unique vacuum, a uniform positive physical gap, spatial coupling in all three spatial directions, and PSTS exchange symmetry do not force the tuned-box criterion. For any forcing theorem one needs an additional hypothesis excluding such factorized/static-field sectors - for actual Yang-Mills, a Wilson-specific interacting four-dimensional mixing estimate. The construction is an abstract local spin-transfer model, not a gauge theory and not actual four-dimensional SU(2) Wilson theory; all actual-Wilson existence, mass-gap and tuned-box statements remain open.

## Exact checks

The accompanying pure-Python standard-library checker uses exact rational arithmetic and rational interval enclosures (`fractions.Fraction`) and covers: exact constants, kernel eigenstructure, exact brute-force partition functions on small tori, exact permutation symmetry, explicit transfer-operator trace identities, uniform-gap bounds, failure witnesses (including `q=2`, `r_N=1-1/N`, `N=4,8,16`, `t0=1/2`), the sharp `liminf gamma_N/log N` phase boundary, and corruption controls. It reports 80 passing checks, 0 failures.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
