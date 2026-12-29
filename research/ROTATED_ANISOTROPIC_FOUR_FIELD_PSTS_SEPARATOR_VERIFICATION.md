# Rotated-anisotropic four-field Gaussian PSTS separator for the tuned-box criterion: exact verification

## Summary

An explicit four-field Gaussian lattice transfer family on 4D tori is shown to satisfy local reflection positivity, strict positivity, a simple vacuum, the PSTS exchange axioms (P1)/(P2) with an explicit per-site normalization, a uniform positive physical gap, and genuine spatial coupling in all three spatial directions. Nevertheless the tuned-box criterion `(B_tun)` fails for every fixed `t0 > 0`, with explicit `N0(t0)`: the time-stiff field carries `~(2T)^3` modes at physical energy `O(1)` and its tuned-box trace exceeds `c = 1/8192` on every box `3 <= T <= N t0`. The result refutes the H1-H4 implication in this model class; actual 4D SU(2) Wilson `(B_tun)`, `E`, mass gap and Clay remain open.

## Construction

For integer `N >= 2`, four real fields `phi^(mu)`, `mu=0,1,2,3`, live on the 4D torus `prod_nu Z/n_nu Z` with action
`S_N^(mu) = (1/2) sum_x phi_x^2 + (1/2) sum_{undirected bonds} c_{mu,nu} (phi_{x+e_nu} - phi_x)^2`,
where `c_{mu,nu} = N^2` if `nu=mu` and `1` otherwise. The quadratic-form Fourier symbols are
`q_mu(n;k) = 1 + 4 sum_nu c_{mu,nu} sin^2(pi k_nu / n_nu)`.
The product raw Gaussian integral is exactly permutation-symmetric in `n=(n_0,n_1,n_2,n_3)`. Because the raw integral can be `< 1` (for `N=10, n=(3,3,3,3)`, an exact integer determinant bound gives `Z < 1`), define `Z_N(n) = D_N^{V(n)} Z^G_N(n)` with `V(n)=n_0n_1n_2n_3` and `D_N=((2N^2+7)/(2pi))^2` (equivalently `((4N^2+13)/(2pi))^2`); then `Z_N(n) >= 1` for all positive `n` by Hadamard's inequality, without changing any normalized transfer spectrum.

## Verified properties

- **PST S P1/P2.** `Z_N(pi n)=Z_N(n)` for all permutations `pi` and `Z_N(n)>=1`. For every spatial torus `s`, the explicit operator `T_s = D_N^{V(s)} tensor_mu K_{mu,s}` is nonzero positive self-adjoint Hilbert-Schmidt, where `K_{mu,s}` are symmetric positive-definite Gaussian Mehler kernels, and `Z_N(s,M)=Tr T_s^M` for all `M>=3`.
- **H1.** Nearest-neighbour local 4D action; symmetric positive-definite transfer kernel; entrywise strictly positive; simple top eigenvalue (unique vacuum).
- **H3.** On every spatial torus and every `N>=2`, the second normalized eigenvalue is `r_1 = exp(-omega_{3,0})` from the time-stiff field, and `1/2 <= N omega_{3,0} <= 1`; hence `inf_N(-N log r_1) >= 1/2 > 0`.
- **H4.** Every field has positive spatial bonds in all three spatial directions and a momentum-dependent dispersion; spatial dynamics is non-ultralocal.
- **Failure of `(B_tun)`.** On the tuned box `(2T)^3 x T`, `X_{N,T} >= X^{(3)}_{N,T}`; for the time-stiff field, two cases (`T <= N/8` and `T > N/8`) give `X^{(3)} >= 216 log 2 > 108 > c` or `X^{(3)} > (N/4)^3 q(t0)`, where `q(t0) = -log(1-exp(-4 t0)) > 0`. Explicitly `N0(t0) = max(24, floor(4 (c/q(t0))^{1/3}) + 1)` works; certified samples give `N0(1)=N0(1/2)=N0(2)=24`.

## Scope declaration

This separator satisfies the line-locked H1-H4 hypotheses but does **not** satisfy the strengthened single-field, per-field-isotropic, irreducible-connected-transfer, or per-field all-axis `O(1)`-coupled hypotheses: it has four independent Gaussian fields, each field is anisotropic with one stiff axis `N^2`, and its transfer operator is a tensor product over fields (no field is time-static). It is a model-class statement, not a gauge theory and not actual 4D SU(2) Wilson; actual-Wilson `(B_tun)`, `(B°)`, `(P)`, Smith `E`, `(H2)/(H1)`, `BP_loc`, mass gap, UV-OS and Clay remain open.

Deterministic pure-stdlib checks: 56 PASS / 0 FAIL, covering exact rational Taylor bounds, exact modular determinant permutation invariance, Hadamard normalization, Mehler positivity, gap algebra, `(B_tun)` constants and corruption controls.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
