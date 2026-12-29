# A local reflection-positive 4D uniform-physical-gap separator for the tuned-box criterion

**Scope.** All statements below concern an explicit local reflection-positive 4D lattice spin transfer family or the abstract positive-symmetric-torus-system (PSTS) class. They do **not** prove or refute the actual 4D SU(2) Wilson tuned-box criterion `(B_tun)`, `(B°)`, `(P)`, Smith `E`, the mass gap, or `(H2)`; those remain open. Labels used: exact finite-dimensional transfer algebra and rational/interval certificates (`PROVED`), and diagnostics (`NUMERICAL`).

## 1. Result

Let `q >= 2`, `0 < r < 1`, and let `T(r) = r I_q + ((1-r)/q) J_q` be the symmetric `q x q` Markov kernel with eigenvalues `1` (simple, on the all-ones vector) and `r` (multiplicity `q-1`, on sum-zero vectors). It is entrywise strictly positive, symmetric, stochastic and positive semidefinite, hence defines a reflection-positive nearest-neighbour classical chain.

For integer `T >= 3`, put on the 4D lattice torus `(Z/2T Z)^3 x Z/T Z` a spin `sigma_{x,t} in {1,...,q}` at each site and weight
`W_N(sigma) = prod_{x in (Z/2TZ)^3} prod_{t in Z/TZ} T(r_N)_{sigma_{x,t}, sigma_{x,t+1}}`.
This is a local, translation-invariant, spatially rotation-invariant, reflection-positive, strictly positive 4D lattice Gibbs measure (coupled in the time direction only). Its transfer operator on the spatial torus `(2T)^3` is `R_{N,T} = T(r_N)^{otimes (2T)^3}`, already normalized (`lambda_max = 1`, simple).

**Theorem 1 (exact trace).** For every `q >= 2`, `N > gamma_N`, `T >= 3`,
`X_{N,T} := log Tr R_{N,T}^T = (2T)^3 log(1 + (q-1) r_N^T)`.
The normalized spectral gap is `1 - r_N`, and the physical edge gap is `-N log r_N >= gamma_N` when `r_N = 1 - gamma_N/N`.

**Theorem 2 (exact `(B_tun)` dichotomy).** Put `r_N = 1 - gamma_N/N` with `gamma_N > 0`. Recall `(B_tun)`: there exist `t_0 > 0` and `N_0` such that for every `N >= N_0` there is an integer `T_0` with `3 <= T_0 <= N t_0` and `X_{N,T_0} <= c = 1/8192`.
1. If `gamma_N -> infinity`, then `(B_tun)` holds for every fixed `t_0 > 0`, with witness `T_0(N) = max(3, ceil((log((q-1)/delta) + 4 log N)/gamma_N))`, `delta = e^c - 1`.
2. If `gamma_N <= G` along a subsequence `N_j -> infinity`, then for every fixed `t_0 > 0`, all sufficiently large `j` and all integers `3 <= T <= N_j t_0` satisfy `X_{N_j,T} > c`. Hence `(B_tun)` fails for every `t_0 > 0`.

**Explicit rational witnesses.** For `q = 2`, `r_N = 1 - 1/N` (`gamma_N = 1`), `t_0 = 1`: every `N >= 2` and every integer `3 <= T <= N` has `X_{N,T} >= 216 log(5/4) > 216/5 = 43.2 > c`. For `t_0 = 2`: every `N >= 2` and every `3 <= T <= 2N` has `X_{N,T} > c`.

**Proposition 3 (positive control).** If `r_N <= 1 - gamma_0` uniformly with `gamma_0 > 0`, the same product family satisfies `(B_tun)` with witness `T_0(N) = ceil((log((q-1)/delta) + 3 log N)/gamma_0)`.

**Proposition 4 (not a PSTS).** For the local family, `Z_N((n_1,n_2,n_3),M) = (1 + (q-1) r_N^M)^{n_1 n_2 n_3}`. It satisfies the factorization axiom (P2) but violates the permutation/exchange axiom (P1): e.g. `Z((2,2,2),3) = (9/8)^8 != (5/4)^{12} = Z((3,2,2),2)` for `q=2, r=1/2`. Hence the local family is not a PSTS and does not contradict the universal PSTS ascent theorem `X(T_0) <= c => X(T) <= G(c)` (whose convex-elongation step uses exchange symmetry).

**Proposition 5 (symmetric PSTS comparison).** `Z_N(n) = 1 + (q-1) exp(-alpha_N n_1 n_2 n_3 n_4)` is a PSTS; at cube time `T_0`, `X_{N,T_0} = log(1 + (q-1) exp(-8 alpha_N T_0^4))`. It satisfies `(B_tun)` iff `liminf alpha_N N^4 > 0`; at `t_0 = 1` the critical constant is `(a_* + log(q-1))/8` (`a_*/8 = 1.1263565389...` for `q=2`), with rational witnesses `alpha_N N^4 = 113/100` passing and `112/100` failing at `t_0 = 1` but passing at `t_0 = 2`.

## 2. Interpretation

The local family realizes, inside a genuine local reflection-positive strictly positive unique-vacuum 4D lattice model, the uniform-gap exponential-multiplicity obstruction: with a bounded physical gap `gamma_N` the effective multiplicity grows like `exp(c (2T)^3)` and `X_{N,T}` exceeds `c` on every box allowed by `(B_tun)`, while the normalized gap `gamma_N/N` still vanishes like `1/N`. A diverging physical gap is necessary and sufficient for this family. Thus locality, reflection positivity, strict positivity, a simple Perron eigenvalue, and a positive lower bound on the physical gap do not imply `(B_tun)`; a proof for actual Wilson needs an additional spatial-mixing/extensivity or PSTS-type input. All actual 4D SU(2) Wilson targets remain open.

## 3. Verification

A deterministic pure-stdlib script (`fractions`, `decimal`) verifies all exact claims: rational Taylor brackets for `delta = e^c - 1` and `a_*`, kernel spectra and positivity, exact brute-force tensor-power trace identity, the explicit lower bounds `216 log(5/4) > 216/5 > c`, `e^4 < 100`, `(1-u)e^{2u} >= 1`, the exchange-symmetry witness, and the product-exponential critical constants. Result: 37 PASS / 0 FAIL.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
