# Spatially coupled local reflection-positive separators for the tuned-box criterion

## Summary

We give explicit single-field local 4D lattice spin transfer families that are reflection-positive, strictly positive with a simple Perron vacuum, have a uniformly positive physical gap, and have a strictly positive nearest-neighbour spatial coupling, yet fail the tuned-box criterion `(B_tun)` used in the weak-coupling analysis of four-dimensional SU(2) Wilson theory. Neither family is a gauge theory, and neither proves or refutes any statement about actual 4D SU(2) Wilson theory; the Wilson targets remain open.

Let `c = 1/8192` and `delta = e^c - 1`. For a positive self-adjoint transfer operator `R` on the spatial torus `(Z/2T Z)^3` with simple top eigenvalue `lambda_0`, the normalized trace defect is
\[
X_T := \log \frac{\operatorname{Tr} R^T}{\lambda_0^T}.
\]
The tuned-box criterion is: there exist `t_0 > 0` and `N_0` such that for every `N >= N_0` there is an integer `T_0` with `3 <= T_0 <= N t_0` and `X_{T_0} <= c`.

## Model I: fully translation-invariant single-field Potts perturbation

Fix `q >= 2`, `gamma > 0`, and `N > gamma`. Set `r_N = 1 - gamma/N` and `J_N = N^{-5} > 0`. For spins `sigma in {1,...,q}^{Lambda}` on the spatial torus `Lambda = (Z/2T Z)^3` define the equal-time nearest-neighbour Potts energy
\[
H_{\rm sp}(\sigma) = \sum_{\{x,y\}} \mathbf 1[\sigma_x = \sigma_y], \qquad S_N(\sigma) = (1+J_N)^{H_{\rm sp}(\sigma)}.
\]
With the symmetric kernel `T(r) = r I_q + (1-r) J_q/q`, the transfer operator is
\[
R_{N,T} = S_N^{1/2}\, T(r_N)^{\otimes (2T)^3}\, S_N^{1/2},
\]
which is the transfer matrix of the 4D local Gibbs weight
\[
W_N(\sigma) = \prod_t \Big[ S_N(\sigma_t) \prod_x T(r_N)_{\sigma_{x,t},\sigma_{x,t+1}} \Big].
\]
This weight has nearest-neighbour interactions in time and in all three spatial directions, is invariant under translations by one lattice spacing in all four directions and under spatial lattice symmetries, has strictly positive entries, is reflection positive (the transfer operator is symmetric positive definite), and has a simple Perron eigenvalue (unique vacuum).

**Theorem 1.** For every fixed `t_0 > 0`, every sufficiently large `N`, and every integer `T` with `3 <= T <= N t_0`:
1. the physical gap satisfies `-N log(lambda_1/lambda_0) >= gamma/2`, uniformly;
2. `X_{N,T} >= log(1 + 208(q-1)) - 24 t_0^4/N`, which is at least `log 209 - 1/2 = 4.84... > c`.

Hence Model I has a uniform positive physical gap on every tuned box and still fails `(B_tun)` for every `t_0 > 0`.

The proof uses three elementary inputs. First, since `S_N` is bounded between `1` and `b_T = (1+J_N)^{24T^3}`, the eigenvalues of `R_{N,T}` are bracketed by those of `T(r_N)^{otimes (2T)^3}`, which gives the gap bound `lambda_1/lambda_0 <= b_T r_N`. On the tuned window `b_T <= exp(24 t_0^3/N^2)` and the gap is `>= gamma/(2N)`. Second, monotonicity of entries and the operator norm bound `lambda_0(R_{N,T}) <= b_T` give
\[
X_{N,T} \ge \log \operatorname{Tr} T(r_N)^{T\,otimes (2T)^3} - T \log b_T \ge \log(1 + 8(q-1) T^3 r_N^T) - 24 T^4/N^5.
\]
Third, `T^3 r_N^T` is log-concave in `T`, so its minimum on `[3, N t_0]` is at an endpoint: it tends to `27` at `T=3` and to infinity at `T = N t_0`. This yields the stated lower bound. The perturbation strength `J_N = N^{-5}` is chosen so that `J_N T^4 -> 0` uniformly on the tuned window; it is a genuine nonzero nearest-neighbour spatial coupling at every `N`.

## Model II: period-2 block kernel with uniform gap for all torus sizes

Partition `(Z/2T Z)^3` into `T^3` blocks of `2x2x2` sites. On each block (8 spins, `q^8` block states) let
\[
B_N = r_N I_{q^8} + (1-r_N) \frac{\mathbf 1 \mathbf 1^T}{q^8}, \qquad R^{\rm blk}_{N,T} = B_N^{\otimes T^3}.
\]
The entries of `B_N` are strictly positive and symmetric; its spectrum is `{1 (simple), r_N (multiplicity q^8-1)}`. The resulting local weight is a period-2-translation-invariant, range-2 single-field 4D model with fixed `O(1)` intra-block spatial interactions, reflection positive, strictly positive, with unique vacuum.

**Theorem 2.** For every `T >= 3`,
\[
X^{\rm blk}_{N,T} = T^3 \log\bigl(1 + (q^8-1) r_N^T\bigr), \qquad -N\log(\lambda_1/\lambda_0) = -N\log r_N \ge \gamma.
\]
The physical gap is uniform in both `N` and all `T >= 3`. Nevertheless, for every fixed `t_0 > 0`, all sufficiently large `N`, and all `3 <= T <= N t_0`,
\[
X^{\rm blk}_{N,T} \ge \log\bigl(1 + 255\cdot 26\bigr) = \log 6631 > c \quad (q \ge 2),
\]
so Model II also fails `(B_tun)` for every `t_0 > 0`. Its price relative to Model I is period-2 translation invariance instead of translation invariance by one lattice spacing.

## The symmetric product-exponential PSTS is not a local uniform-gap separator

The permutation-symmetric transfer system
\[
Z_N(n) = 1 + (q-1)\exp(-\alpha_N n_1 n_2 n_3 n_4)
\]
satisfies the positive symmetric torus system axioms and fails `(B_tun)` when `alpha_N N^4 -> 0`. However, its spatial transfer operator has log-gap `alpha_N n_1 n_2 n_3`, proportional to the spatial volume. At the tuned box and `T=3` the physical gap is `216 N alpha_N`, which tends to `0` when `alpha_N N^4 -> 0` and diverges when `(B_tun)` holds. It is therefore not a local reflection-positive transfer family with a uniform positive physical gap and does not settle the local PSTS branch. Whether a single-field, irreducible, isotropic local reflection-positive permutation-symmetric model with uniform physical gap can fail `(B_tun)` remains open.

## Verification

A pure Python 3 standard-library checker (`checks.py`, log `checks.log`) performs exact rational interval arithmetic and deterministic algebraic tests: 44 checks pass, 0 fail. It certifies the constants `c = 1/8192`, a rational bracket for `delta = e^c - 1` of width below `1e-40`, the inequalities `e^{-1/2} > 3/5`, `208 e^{-1/2} > delta`, `e^{1/2+c} < 209`, the endpoint-minimum inequality on finite scans, exact block-kernel spectra and trace powers, exact small-matrix congruence inequalities, and mutation-based corruption controls (each deliberate corruption makes the corresponding check fail).

## Scope

All statements concern explicit local 4D lattice spin transfer families. They are not gauge theories and not actual 4D SU(2) Wilson theory. No actual-Wilson tuned-box, continuity, mass-gap, or Clay statement is proved or refuted.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
