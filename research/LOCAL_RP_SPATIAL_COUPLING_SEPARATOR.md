# Tuned-box criterion for Wilson: exact conditional chain and a local reflection-positive spatially coupled separator

## Summary

For normalized positive symmetric torus systems (PSTS), the tuned-box criterion `(B_tun)` at threshold `c=1/8192` implies a fixed-side Smith defect `<2/137` through a five-step chain using convex elongation, positivity time-squaring and time-convexity. This chain is conditional on `(B_tun)` for actual four-dimensional SU(2) Wilson theory, which remains open.

Independently, we give an explicit four-dimensional local reflection-positive Gaussian transfer family with strict positivity, simple vacuum, uniform positive physical gap and nonzero nearest-neighbour spatial coupling that fails `(B_tun)` for every fixed box aspect whenever the spatial stiffness decays as `c N^{-alpha}` with `alpha>0`. At cutoff-uniform stiffness (`alpha=0`) the same family satisfies `(B_tun)`. This separates locality, reflection positivity, strict positivity, unique vacuum and a uniform positive physical gap plus nonzero spatial coupling from `(B_tun)` unless a uniform spectral-density/heat-trace bound is also supplied. The model is not a gauge theory and no statement is made against actual Wilson `(B_tun)`, Smith `E` or the mass gap.

## 1. Exact conditional chain

Let `X_{(2T)^3}(T)=log Tr R_{(2T)^3}^T` with normalized transfer operator `R_s` (top eigenvalue `1`). The tuned-box criterion is
`(B_tun)`: there exist `t_0>0` and `N_0` such that for every `N>=N_0` there is an integer `T_0` with `3<=T_0<=N t_0` and `X_{(2T_0)^3}(T_0;beta_N)<=c=1/8192`.

Assuming the actual Wilson system is a PSTS and quoted convex elongation, positivity and time-convexity:
1. `(B_tun)` supplies a box `T_0<=N t_0` with `X(T_0)<=c`.
2. Same-scale ascent gives `X(T)<=G(c)<=H(c)=(2187/512)c+(e^{27c}-1)^2<533e-6<x_*` for all integer `T>=T_0`.
3. For any admissible fixed `t_1>=t_0` and `T_1=N t_1`, the static consumer map gives `D(2T_1)<=Phi_*(533e-6)<5.376903e-4<2/137`.
4. Under the exact Smith trajectory/box match, this yields the fixed-side Smith defect `D_N(h;2t_1)<2/137` for all large `N` with no box enlargement.

The sole actual-Wilson open input is `(B_tun)` itself (plus the quoted PSTS/convexity imports and the trajectory/box match). Locality, reflection positivity, strict positivity, unique vacuum and a uniform positive physical gap do not by themselves supply `(B_tun)`.

## 2. Gaussian spatial-coupling separator

On the four-dimensional torus `(Z/2T Z)^3 x Z/T Z`, let `phi` be a real scalar with quadratic action
`S = 1/2 sum [ (phi_{t+1,x}-phi_{t,x})^2 + c_s sum_{i=1}^3 (phi_{t,x+e_i}-phi_{t,x})^2 + m_N^2 phi_{t,x}^2 ]`,
where `c_s=c N^{-alpha}` (`c=1/48`), `m_N=gamma/N` (`gamma>0`), and `T` is the time extent. The transfer kernel is symmetric, strictly positive everywhere, trace class, positive semidefinite, local, reflection-positive and invariant under spatial translations/rotations; after normalization its top eigenvalue is `1`, simple, with strictly positive Gaussian eigenfunction.

**Exact trace.** With spatial Fourier modes `k_i=pi n_i/T` (`n_i=0,...,2T-1`) and `lambda_s(k)=4c_s sum_i sin^2(k_i/2)`,
`X_{N,T} = sum_k -log(1-e^{-T omega_k})`, `omega_k = arcosh(1+(m_N^2+lambda_s(k))/2)`.

**Uniform physical gap.** For `gamma=1`, `N>=2`, the lowest mode `k=0` has `omega_0=arcosh(1+1/(2N^2))`, and `N omega_0>=1/2`. All other modes have `omega_k>=omega_0`.

**Failure for `alpha>0`.** For every fixed `t_0>0` and all large `N`, every integer `3<=T<=N t_0` satisfies `X_{N,T}>c`. The proof uses `arcosh(1+x)<=sqrt(2x)`, `4 sin^2(k_i/2)<=k_i^2`, and a mode box `|n_i|<=R_N=floor((17/5)N^{alpha/2})`; for `T>=R_N` at least `(2R_N+1)^3` modes have `T omega_k` bounded by `gamma t_0+pi(17/5)/sqrt(48)`, so `X_{N,T}->infinity`; for smaller `T` at least `125` modes give a uniform lower bound exceeding `33>c`. For `alpha=2`, all modes satisfy a uniform bound and `X` diverges as `216 log(N/(3sqrt(gamma^2+12c)))` in the small-momentum regime; `alpha>2` dominates by monotonicity. A certified sample (`alpha=1`, `N=T=10^6`) gives `X>=1.182e10>c`.

**Sharp boundary `alpha=0`.** With cutoff-uniform stiffness `c=1/48`, the same family satisfies `(B_tun)` at `t_0=300`: using `arcosh(1+x)>=sqrt(x/2)` for `0<=x<=1`, `T_0 omega_k >= (1/4)sqrt(t_0^2+4c|n|^2) >= t_0/6+|n|/20`, and summing over `Z^3` gives `X_{N,floor(300N)}<=8.23e-17<c` for all large `N`.

Thus the literal implication with nonzero spatial coupling is false unless the spatial coupling stays bounded below uniformly in the cutoff (in this family, exactly at `alpha=0`). The general bounded-below-coupling implication remains open; the missing input is a uniform excited-state multiplicity/heat-trace bound at one tuned box.

## 3. Related exact findings

- For the spatially ultralocal product family `r_N=1-gamma_N/N`, `(B_tun)` holds if and only if `liminf gamma_N/log N>0`; the claimed bound `gamma_N->infinity` is insufficient for slow divergence, and the displayed witness in prior work omits a `1/N` factor in the exponent. Certified counterexample: `N=10^6`, `gamma=14`, `T_0=5` gives `X in (693.112,693.113)>>c` while the displayed majorant is `<delta`.
- The abstract symmetric product-exponential PSTS fails `(B_tun)` at marginal scaling but is nonlocal and has no uniform physical gap at fixed spatial torus. A local isotropic massive Gaussian scalar is a local reflection-positive PSTS with uniform gap and satisfies `(B_tun)`. The implication for local PSTS with uniform gap remains open, with the same missing multiplicity/heat-trace bound.

## 4. Certification

All constants and rational inequalities cited above are checked by a pure-standard-library deterministic script using exact rational Taylor/atanh interval arithmetic (36 checks, 0 failures, including corruption controls). The full model definitions, proofs, error repairs and check inventory are available in the associated report and checker.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
