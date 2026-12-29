# Physical-tuning non-uniformity and non-normal one-link Fourier operators for the all-groups Yang-Mills lift

**Date:** 2026-12-25
**Scope:** compact simple gauge groups, standard one-loop asymptotic-freedom matching (quoted), exact rational interval arithmetic, and exact finite-dimensional Fourier/representation algebra. No actual 4D Wilson existence, mass-gap, Osterwalder-Schrader, or Clay theorem or counterexample is proved here. The SU(2) problem is unaffected, and the all-groups lift remains open.

## Summary

The all-groups lift asks whether an SU(2)-fundamental Yang-Mills construction and mass gap can be extended to every compact simple group `G`. We attack the question from two independent exact directions that do not rely on a step-by-step proof audit.

1. **Physical continuum tuning.** Matching the lattice coupling to the continuum scale via standard one-loop asymptotic freedom gives, for every compact simple `G` and faithful unitary representation `rho` of dimension `D`,
   `beta_{W,k}/k -> (11 log 2 / (6 pi^2)) D kappa_G`,
   where `kappa_G = h^v / (2 ell_rho)`. The invariant coupling `r_k = beta_{W,k}/(D kappa_G)` is independent of `(G,rho)` and obeys `r_k = (11 log 2/(6 pi^2)) k + o(k)`, with `11 log 2/(6 pi^2) = 0.1287559...`. Consequences, all certified by exact rational bounds for `log 2` and `pi^2`:
   - No fixed linear coupling window `0 <= beta_W <= C k` contains the physical tuning for all compact simple groups. The SU(2) Corollary 166 slope-1 window `0 <= beta_W <= k+2` already fails for SU(4) in its defining representation, whose physical slope is `44 log 2/(3 pi^2) = 1.030047... > 1` (exact inequality `44 log 2 > 3 pi^2`); SU(4) defining is the smallest-dimension least-faithful witness (G2 has 0.901, SO(6) has 0.772). The threshold is `D kappa_G > 6 pi^2/(11 log 2) = 7.766634...` and `D kappa_G` is unbounded along SU(N).
   - At block level `k=1`, `r_1 = 0.128756...` exceeds every all-group strong-coupling bound (`2/29`, `1/24`, `1/21`) and the SU(2) sharp-quarter range `1/9`. Hence no strong-coupling theorem applies at the physical tuning for any compact simple group.
   - The all-group Doeblin small-slope threshold `12 beta_W < k log 2` holds at the physical tuning if and only if `D kappa_G < pi^2/22 = 0.448618...`. No least-faithful representation in the standard table satisfies this (minimum `3/4` at SO(3) adjoint; SU(2) fundamental has `2`, failing by the factor `44/pi^2 = 4.458`); for SU(2) spin `j` it holds exactly when `j >= 3/2`.

2. **Exact SU(N) one-link Fourier multipliers.** For SU(N) in its defining representation, with `p_{cS}(U) = Z^{-1} exp(c Re Tr(S U))` and `S` an allowed sum of at most six group elements, the Fourier multiplier `hat p_{cS}^{(N)} = integral p_{cS}(U) U dU` obeys an exact low-order law with a center-charge selection rule: the quadratic term vanishes for every `N != 3` (`N >= 2`), is nonzero only for `N = 3`, and is given by an explicit SU(3) Weingarten/epsilon contraction. For every `N = 3,4,5,6`, an explicit allowed sum `S_3 = 3 U_1 + 3 U_2` of six SU(N) elements yields a non-normal multiplier `[hat p, hat p^dagger] != 0` at an explicit rational coupling, certified with exact Taylor remainder bounds. For SU(2) fundamental every allowed sum is `S = s W` (quaternion identity), so every multiplier is a scalar multiple of a unitary (normal, all singular values equal); the SU(2) property is therefore not a group-uniform one-link identity. Noncommutativity of multipliers belonging to different `S` is not used as an obstruction, since SU(2) translates by different `W` also fail to commute.

Labels: the tuning law is `PROVED-CONDITIONAL` on the standard one-loop asymptotic-freedom matching (the algebra and interval inequalities are `PROVED`); the window failure is a `COUNTEREXAMPLE` to group-uniform linear-window transfer (conditional on that matching); the strong-coupling crossing, Doeblin classification, and Fourier multiplier/non-normality results are `PROVED` at their exact one-link/structural scope. Every actual-Wilson input for every compact simple group remains `OPEN`.

## 1. Group data and the physical tuning law

Let `G` be compact connected simple, `rho: G -> U(D)` faithful unitary, `beta_W = D^2 beta` for Wilson weight `exp(D beta sum_p Re Tr rho(U_p))`. Let `h^v` be the dual Coxeter number, `ell_rho` the Dynkin index (`ell = 1` on the defining representation of SU(N)), `kappa_G = h^v/(2 ell_rho)`, and `D kappa_G = D h^v/(2 ell_rho)`.

**Theorem 1 (physical tuning law; `PROVED-CONDITIONAL` on standard one-loop asymptotic freedom).** Along the continuum tuning `a_k = 2^{-k} a_0`,
`beta_{W,k}/k -> c_G log 2 = (11 log 2/(6 pi^2)) D kappa_G = 11 D h^v log 2/(12 pi^2 ell_rho)`,
where `c_G = 11 D h^v/(12 pi^2 ell_rho)` is the one-loop constant recorded in the deterministic block-chain literature (`c_G = 11 N_rho C_A/(24 pi^2 T_rho)` with `N_rho = D`, `C_A = h^v`, `T_rho = ell_rho/2`). Equivalently `g_rho^2(k) = 24 pi^2/(11 h^v k log 2) (1+o(1))`, and the invariant coupling `r_k = beta_{W,k}/(D kappa_G)` obeys
`r_k = (11 log 2/(6 pi^2)) k + o(k)`, with `r = 4/(h^v g_rho^2)`.

*Proof sketch.* The plaquette expansion with `Tr_rho(T^a T^b) = (ell_rho/2) delta^{ab}` gives `g_rho^2 = 2D/(ell_rho beta_W)`. One-loop asymptotic freedom with `b_0 = 11 h^v/(48 pi^2)` gives `-log(a Lambda) = 1/(2 b_0 g_rho^2)(1+o(1)) = 12 pi^2 ell_rho beta_W/(11 D h^v)(1+o(1))`. Setting `-log(a Lambda) = k log 2 + O(1)` yields the law; two-loop corrections are `O(log k)` and do not change the slope. QED.

| Group, representation | `D` | `h^v` | `ell_rho` | `kappa_G` | `D kappa_G` | slope `c_G log 2` |
|---|---:|---:|---:|---:|---:|---:|
| SU(2) fundamental | 2 | 2 | 1 | 1 | 2 | 0.257512 |
| SU(3) fundamental | 3 | 3 | 1 | 3/2 | 9/2 | 0.579402 |
| SU(4) fundamental | 4 | 4 | 1 | 2 | 8 | **1.030047** |
| SU(5) fundamental | 5 | 5 | 1 | 5/2 | 25/2 | 1.609449 |
| SU(10) fundamental | 10 | 10 | 1 | 5 | 50 | 6.437795 |
| SO(3) adjoint | 3 | 2 | 4 | 1/4 | 3/4 | 0.096567 |
| SO(5) vector | 5 | 3 | 2 | 3/4 | 15/4 | 0.482835 |
| SO(6) vector | 6 | 4 | 2 | 1 | 6 | 0.772535 |
| SO(7) vector | 7 | 5 | 2 | 5/4 | 35/4 | 1.126614 |
| SO(10) vector | 10 | 8 | 2 | 2 | 20 | 2.575118 |
| Sp(2) fundamental | 4 | 3 | 1 | 3/2 | 6 | 0.772535 |
| Sp(3) fundamental | 6 | 4 | 1 | 2 | 12 | 1.545071 |
| G2 | 7 | 4 | 2 | 1 | 7 | 0.901291 |
| F4 | 26 | 9 | 6 | 3/4 | 39/2 | 2.510740 |
| E6 | 27 | 12 | 6 | 1 | 27 | 3.476409 |
| E7 | 56 | 18 | 12 | 3/4 | 42 | 5.407748 |
| E8 | 248 | 30 | 60 | 1/4 | 62 | 7.982866 |

## 2. Window, strong-coupling and Doeblin consequences

**Theorem 2 (non-uniform linear window; `COUNTEREXAMPLE`, conditional on Theorem 1).** Any window `0 <= beta_W <= C k` with `C` independent of `(G,rho)` misses the physical continuum tuning for some compact simple group; containment requires `C >= (11 log 2/(6 pi^2)) D kappa_G`, which is unbounded along SU(N) (`D kappa_G = N^2/2`). In particular the SU(2) slope-1 window `0 <= beta_W <= k+2` fails for SU(4) defining, slope `1.030047...`, and for SU(N) `N >= 4`, Sp(3), SO(7), SO(10), F4, E6, E7, E8. SU(4) defining is the smallest-dimension compact simple group in a least-faithful representation above the exact threshold `D kappa_G > 6 pi^2/(11 log 2) = 7.766634...`. The exact rational certificate for SU(4) is `44 log 2 > 3 pi^2`.

**Theorem 3 (strong-coupling crossing; `PROVED`).** At `k=1`, `r_1 = 11 log 2/(6 pi^2) = 0.1287559...` satisfies `r_1 > 2/29 > 1/24`, `r_1 > 1/21`, and `r_1 > 1/9`. Exact integer forms: `11*29 log 2 > 12 pi^2` and `99 log 2 > 6 pi^2`. Hence every all-group curvature or Dobrushin/Hessian strong-coupling window (`r < 2/29`, `r < 1/24`, `r < 1/21`) as well as the SU(2) sharp-quarter window (`r < 1/9`) is crossed at physical block level `k=1` and never re-entered. The SU(2) extended star range `beta_W <= 0.3626` corresponds to `r <= 0.1813`, between `r_1` and `r_2 = 0.2575`, so it covers at most `k=1`.

**Theorem 4 (Doeblin small-slope classification; `PROVED`).** The all-group Doeblin threshold `12 beta_W < k log 2` holds at the physical tuning if and only if `D kappa_G < pi^2/22 = 0.448618...`. No least-faithful representation in the table above meets it (minimum `3/4` at SO(3) adjoint; SU(2) fundamental has `D kappa_G = 2`, failing by the exact factor `12*slope/log 2 = 44/pi^2 = 4.458`). For SU(2) spin `j`, `D kappa_G = 3/(2 j(j+1))`, and the condition holds if and only if `j >= 3/2` (`j=3/2` gives `2/5 < pi^2/22 < 3/4` for `j=1`).

## 3. Exact SU(N) one-link Fourier multiplier law (`PROVED`, one-link scope)

Let `G = SU(N)` (`N >= 2`) with defining representation `U`, `S` a complex `N x N` matrix, `h_S(U) = Re Tr(S U)`, `p_{cS}(U) = Z(cS)^{-1} exp(c h_S(U))`, and `hat p_{cS}^{(N)} = integral_{SU(N)} p_{cS}(U) U dU`. With `epsilon = [[0,1],[-1,0]]` for `N=2`:

- `N = 2`: `hat p_{cS}^{(2)} = (c/4)(epsilon^T S^T epsilon + S^dagger) + O(c^3)`.
- `N = 3`: `hat p_{cS}^{(3)} = (c/6) S^dagger + (c^2/48) A_S + O(c^3)`, where `(A_S)_{ij} = sum_{p,q,p',q'} S_{pq} S_{p'q'} epsilon_{qq'i} epsilon_{pp'j}` uses the SU(3) invariant tensor (`integral U_{ab} U_{cd} U_{ef} dU = (1/6) epsilon_{ace} epsilon_{bdf}`, normalized by `integral (Tr U)^3 dU = 1`).
- `N >= 4`: `hat p_{cS}^{(N)} = (c/(2N)) S^dagger + O(c^3)`; the quadratic term vanishes identically.

*Why the quadratic term is SU(3)-only.* Under the center `U -> omega U` (`omega = exp(2 pi i/N)`), `U` has charge `+1`, `Tr(SU)` has charge `+1`, and its conjugate has charge `-1`. The three quadratic terms coupled to `U` have total center charges `+3`, `-1`, `+1` modulo `N`. For `N >= 2` and `N != 3`, none is `0 mod N`; for `N = 3` only charge `+3` is neutral. The linear term uses `integral U_{ij} conj(U_{kl}) dU = (1/N) delta_{ik} delta_{jl}`; `integral U_{ij} U_{kl} dU` vanishes for `N >= 3` by the same center symmetry and contributes the `epsilon` term for `N = 2`. Exact consistency checks: for `S = 6I`, the first-order multiplier is `(3/N) I` for `N >= 3` and `3I` for `N = 2`; for `S = 6 U_1` with `U_1` unitary, the SU(3) second-order term is exactly `(3/2) U_1^T`, matching the translated central-class scalar expansion `a_3(B) = B/6 + B^2/24 + O(B^3)` at `B = 6c`.

**Non-normal allowed multipliers (`PROVED`/`COUNTEREXAMPLE` at one-link scope).** For `N = 3,4,5,6`, take `U_1` the rational 90-degree rotation in coordinates `(1,2)` and `U_2` the same rotation in `(2,3)`, both in `SU(N)`; the six-element sum `S_3 = 3 U_1 + 3 U_2` satisfies `S_3 S_3^T` non-scalar (so it is not a scalar multiple of a unitary). Its leading multiplier `M_1 = S_3^dagger/(2N)` has `[M_1, M_1^dagger] != 0` with maximum entry `1/2` (`N=3`), `9/32` (`N=4`), `9/50` (`N=5`), `1/8` (`N=6`). Exact rational Taylor remainder bounds for `|h_S| <= 6N` certify `[hat p_{c S_3}^{(N)}, hat p_{c S_3}^{(N) dagger}] != 0` at `c = 1/1000` for `N=3` (including the exact quadratic term) and at `c = 1/(10^6 N^3)` for `N=4,5,6` (using the exact vanishing of the quadratic term). For SU(2) fundamental every allowed six-element sum is `S = s W`, so `p_S` is a translate of a central class density and every multiplier is a scalar multiple of a unitary (normal, all singular values equal); the non-normal phenomenon is therefore absent for SU(2) fundamental and is not a group-uniform one-link identity. The nonzero commutator between multipliers of two different allowed `S` values is not used as an obstruction, because SU(2) multipliers for noncommuting `W` also fail to commute.

## 4. What remains open

- The physical tuning law and window counterexample are conditional on the standard one-loop asymptotic-freedom matching; no nonperturbative continuum-limit theorem is proved or refuted.
- The Fourier results concern one link only and do not refute the existence of alternative non-central smoothing or Poincare inequalities for SU(N).
- The conditional all-groups schema remains the recorded Theorem 321 form: for each compact simple `G` and faithful unitary `rho`, hypotheses `(BP^G_loc)`, `(Gs)`, `(Ws)`, `(Us)` imply the lattice transfer gap `16 varpi_G/(625 e^2 n_k)`, continuum gap `16 varpi_G/(625 e^2 ell_G)`, and Osterwalder-Schrader reconstruction (excluding the noted Corollary 277 case). Every actual-Wilson analytic hypothesis remains open for every group, including SU(2). No actual-Wilson row is promoted, and the SU(2) Clay problem is unaffected.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
