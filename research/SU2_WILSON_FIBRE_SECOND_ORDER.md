# Exact second-order curvature drift of the 4D SU(2) Wilson unit-plaquette fibre mode

**Label:** `PROVED` (exact finite-volume perturbative actual 4D SU(2) Wilson statement). No uniform-in-coupling fibre-margin proof or mass-gap claim is made.

## Result

Consider 4D SU(2) lattice Wilson gauge theory on a legal torus `Lambda_M=(Z/M)^4`, `M=2L` even, with cube side `n'=2n>=2`, `n'<M`, in the base-in-cube convention. Let `mu_0` be product Haar measure on links and perturb by the fundamental Wilson action
`d mu_beta ∝ exp(beta sum_q Tr_{fund}(U_q)) d mu_0`,
where the sum is over all unit plaquettes and `Tr_{fund}(U)` is real for SU(2). This normalization corresponds to standard Wilson coupling `beta_std` via `beta = beta_std/2`.

Fix a unit plaquette `p`, let `chi_p=Tr_{fund}(U_p)`, let `Q_beta` be conditional expectation onto the coarse block-link algebra of the straight-path `b=2` block map, and put `f_beta=(I-Q_beta)chi_p` in the vertical fibre space. Then the exact Rayleigh quotient of this named fibre mode is
\[
R(\beta)=\frac{\langle f_\beta,T_\beta f_\beta\rangle_\beta}{\|f_\beta\|_\beta^2}
=\left(1+\frac{2}{n'}\right)-\frac{\beta^2}{n'^2}+O(\beta^3),
\qquad
T_\beta=\frac{1}{n'^4}\sum_x(I-P_x^\beta).
\]
In standard Wilson coupling the second-order term is `-beta_std^2/(4n'^2)`. There is no first-order drift, and the second-order curvature drift is strictly negative for every `n'>=2`.

## Derivation

At `beta=0`, the corrected cube-hit count is `N_hit=n'^3(n'+2)`, so `T_0 chi_p=(1+2/n')chi_p` with `chi_p` in the vertical fibre space. Expanding the coarse conditional expectation gives
`Q_beta chi_p = beta Q_1 chi_p + (beta^2/2)Q_2 chi_p + O(beta^3)`.
Every unit plaquette uses four distinct block pairs; conditioned on all block-pair products, its four links are independent Haar variables, hence `E_0[chi_q|coarse]=0` for every plaquette and `E_0[A|coarse]=0`. Enumerating plaquettes whose links all lie in the eight links of `p`'s four block pairs shows only `p` itself contributes, giving `Q_1 chi_p=E_0[chi_p^2|coarse]=1`, a constant.

Constants are annihilated by `T_beta`. The `O(beta^2)` coarse correction lies in the coarse algebra and is orthogonal to `chi_p` under product Haar, while `T_0 chi_p=(1+2/n')chi_p`; hence its cross term in the numerator vanishes at second order. Expanding numerator and denominator separately:
\[
E_\beta[\chi_p^2]=1+\frac{\beta^2}{2}\bigl(E_0[\chi_p^2 A^2]-E_0[A^2]\bigr)+O(\beta^3),
\qquad
\|f_\beta\|_\beta^2=E_\beta[\chi_p^2]-\beta^2+O(\beta^3).
\]
For the numerator, only the `N_hit` cubes meeting `p` contribute:
\[
\langle\chi_p,T_\beta\chi_p\rangle_\beta
=\frac{1}{n'^4}\left(N_{\rm hit}E_\beta[\chi_p^2]-\beta^2 S\right)+O(\beta^3),
\qquad
S=\sum_{x\text{ hitting }p}E_0\!\left[(E_0[\chi_p A\mid F_x])^2\right].
\]
The `E_0[\chi_p^2 A^2]` and `E_0[A^2]` terms cancel in the quotient, leaving
\[
R(\beta)=\left(1+\frac{2}{n'}\right)+\beta^2\left(1+\frac{2}{n'}-\frac{S}{n'^4}\right)+O(\beta^3).
\]
Explicitly,

The local cube sum is evaluated exactly. For each hitting cube, the surviving conditional terms are `q=p`, contributing the constant `1`, plus `m in {0,1,2}` adjacent unit plaquettes sharing the single inside link with `p`. Each adjacent term has conditional expectation equal to `±1/2` times the trace of the outer six-link loop on independent outside Haar links; its squared norm is `1/4` (verified by exact SU(2) monomial integration), and cross terms between distinct adjacent plaquettes vanish. Exact anchor enumeration gives six local types with total
\[
S=n'^2(n'+1)^2.
\]
Therefore
\[
\left(1+\frac{2}{n'}\right)-\frac{n'^2(n'+1)^2}{n'^4}
=-\frac{1}{n'^2},
\qquad
\boxed{\ R(\beta)=\left(1+\frac{2}{n'}\right)-\frac{\beta^2}{n'^2}+O(\beta^3)\ }.
\]

## Scope and checks

This is an exact small-coupling perturbative statement for one gauge-invariant single-plaquette fibre mode on a finite legal 4D torus. Curvature lowers this beta=0 mode at second order; the mode remains positive for sufficiently small `beta`. The result is not a uniform lower bound for `lambda_min(D_block)` over all fibre functions, couplings, higher orders, or dyadic towers; those actual-Wilson targets remain open.

All assertions are reproduced by a deterministic pure-Python standard-library script using exact rational arithmetic (`checks.py`, `checks.log`: 34 PASS / 0 FAIL): exact SU(2) Haar monomial integrals (`E[chi_p]=0`, `E[chi_p^2]=1`, `E[chi_p^3]=0`, adjacent conditional term has 64 monomials, zero mean and squared norm `1/4`), explicit cube-anchor and plaquette enumeration for `n'=2,3,4`, closed-form polynomial identities for `S=n'^2(n'+1)^2` and `c_2=-1/n'^2` checked through `n'=50`, a tamper control, algebraic cancellation of `E_0[chi_p^2 A^2]`, and uniqueness of the `Q_1 chi_p=1` contributor for all base parities.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
