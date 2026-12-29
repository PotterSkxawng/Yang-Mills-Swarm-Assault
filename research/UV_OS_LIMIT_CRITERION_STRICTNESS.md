# Exact limit-side criterion and strictness counterexample for the cutoff-scaling OS/mass-gap bridge

## Summary

The cutoff-scaling constructive block for a massive four-dimensional gauge theory is reduced to an exact limit-side criterion: convergence of finite-volume correlations to a reflection-positive, Euclidean-invariant OS state (`OS-LIM`), uniform positivity of a local variance (`NT`), and exponential clustering of the limit state (`OS-GAP`). These three conditions are necessary and sufficient, at the abstract OS reconstruction level, for a nontrivial massive OS/Wightman limit with unique vacuum and gap at least a prescribed constant `c`.

An explicit three-state strictly positive reversible rational transfer family has spectrum `{1, 1 - m/N, 1 - 1/N^2}` and stationary weights `((N^2-1)/(2N^2), (N^2-1)/(2N^2), 1/N^2)`. Along `N_k = k` it satisfies `OS-LIM`, `NT`, and `OS-GAP(m)` with a nontrivial massive OS limit of gap `m`, while the global rescaled finite-volume transfer gap is `Delta_k = N_k(-log(1 - 1/N_k^2))`, bounded between `1/N_k` and `2/N_k`, and therefore tends to zero. Thus the uniform global transfer-gap hypothesis `(UG-W)_sub(c)` used as a sufficient condition in the cutoff-scaling formulation is strictly stronger than necessary and cannot be the exact failing leaf. A two-state rational family with transition probability `1/(2N^2)` has `OS-LIM` and `NT` but constant nonzero limit correlations, so the clustering/gap leaf is independent. The two finite-state families are model-class statements; they are not claims about the actual four-dimensional SU(2) Wilson measure.

A finite-window, observable-wise exponential-decay condition is proved equivalent to `OS-GAP(c)` under `OS-LIM`; it replaces the global all-observable transfer-gap quantifier and is strictly weaker. An anisotropic massive Gaussian OS quantum field theory satisfies reflection positivity, analyticity, symmetry, temperedness, clustering, unique vacuum, nontriviality, and a mass gap `m>0`, but is not O(4)-invariant (its dispersion is `sqrt(c^2 |p|^2 + m^2)` with `c != 1`). Hence the Euclidean-invariance clause of `OS-LIM` cannot be dropped. Finally, an exact four-point counterexample with three sign variables shows that convergence of all one- and two-point functions does not determine a state or three-point functions; the existence hypothesis must require multi-point convergence and a single shared scaling sequence. All actual four-dimensional SU(2) Wilson targets (existence, OS reconstruction, Euclidean invariance, uniform nontriviality, exponential clustering/mass gap, continuum limit) remain open.

## 1. Hypotheses

Let `(N_k, s_k)` be a scaling sequence with `N_k -> infinity` (inverse lattice spacing) and `s_k -> infinity` (physical box scale). Let `omega_k` be the finite-volume gauge-invariant Wilson state, `T_k` the normalized reflection-positive self-adjoint transfer operator on the gauge-invariant Hilbert space with simple Perron eigenvalue `1` and ordered eigenvalues `1 = lambda_0 > lambda_1 >= lambda_2 >= ... >= 0`. Write `gamma_k = -log lambda_1`, `Delta_k = N_k gamma_k`, and for bounded local real gauge-invariant `f`,
`C_{f,k}(t) = omega_k(f(0) f(t)) - omega_k(f)^2`.

- `(OS-LIM)`: Along a single sequence `(N_k, s_k)` with `N_k, s_k -> infinity` there is a state `omega` on the local algebra of bounded gauge-invariant Euclidean observables such that (a) expectations of bounded local observables converge, `omega_k(F) -> omega(F)`; (b) for every `r >= 1`, bounded local gauge-invariant `f_1, ..., f_r`, and physical time separations `tau_j >= 0`, with `t_k^{(j)} = floor(N_k tau_j)`, the `r`-point functions converge,
`omega_k(f_1(0) f_2(t_k^{(2)}) ... f_r(t_k^{(r)})) -> omega(f_1 tau_{tau_2} f_2 ... tau_{tau_r} f_r)`; (c) `omega` is reflection positive, translation invariant, Euclidean covariant, symmetric, and satisfies the standard OS analyticity, regularity, and temperedness hypotheses needed for OS reconstruction. No gap or clustering is included.
- `(NT)`: There is a bounded local real gauge-invariant `f` with `Var_omega(f) = omega(f^2) - omega(f)^2 > 0`. Its finite-volume form `(NT-W)` requires `Var_{omega_k}(f) >= v > 0` eventually along the same sequence; under `(OS-LIM)(a)` the two forms are equivalent.
- `(OS-GAP)(c)`: There exist `c > 0` and, for every bounded local real gauge-invariant `f`, a finite constant `C_f` such that
`|omega(f tau_tau f) - omega(f)^2| <= C_f exp(-c tau)` for all `tau >= 0`.
- `(UG-W)_sub(c)`: Along the same sequence there are `c > 0` and `k_0` with `Delta_k = N_k(-log lambda_1) >= c` for all `k >= k_0`. Equivalently, the finite-volume one-step Poincare inequality `C_{f,k}(1) <= exp(-c/N_k) Var_{omega_k}(f)` holds for all bounded local real `f` and all large `k`, and `C_{f,k}(t) <= ||f||_infinity^2 exp(-c t/N_k)` for all `t >= 0`.

## 2. Exact limit-side criterion

**Theorem 1.** Assume `(OS-LIM)` for a state `omega` and `(NT)`. Let `(H, Omega, exp(-tau H))` be the OS reconstruction of `omega`, with nonnegative self-adjoint Hamiltonian `H`, unit cyclic vacuum `Omega`, and `H Omega = 0`. Then:
(a) `(OS-GAP)(c)` implies `P_{[0,c)}(H) = |Omega><Omega|`, so the vacuum is unique and `spec(H)` is contained in `{0} union [c, infinity)`; with `(NT)` the reconstructed theory is nontrivial with mass gap at least `c`.
(b) Conversely, if the reconstruction has unique vacuum and mass gap `m > 0`, meaning `spec(H)` on `Omega^perp` is contained in `[m, infinity)`, then `(OS-GAP)(c)` holds for every `0 < c <= m`, with `C_f = Var_omega(f)`.
Hence `(OS-LIM) + (NT) + (OS-GAP)(c)` holds if and only if the OS reconstruction is a nontrivial theory with unique vacuum and mass gap at least `c`.

**Proof.** (a) For centered bounded local real `f`, OS reconstruction gives a finite positive spectral measure `mu_f` on `[0, infinity)` with `omega(f tau_tau f) = integral exp(-E tau) dmu_f(E)`. For `0 <= E_0 < c`, monotonicity gives
`exp(-E_0 tau) mu_f([0,E_0]) <= integral_{[0,E_0]} exp(-E tau) dmu_f(E) <= C_f exp(-c tau)`.
Letting `tau -> infinity` gives `mu_f([0,E_0]) = 0` for every `E_0 < c`, hence `mu_f([0,c)) = 0`. Since centered vectors `f Omega - omega(f) Omega` for bounded local observables are dense in `Omega^perp` by cyclicity, the bounded projection `P_{[0,c)}(H)` annihilates `Omega^perp` and fixes `Omega`, so `P_{[0,c)}(H) = |Omega><Omega|`. Under `(NT)`, choose `f` with `Var_omega(f) = ||f Omega - omega(f) Omega||^2 > 0`; this nonzero vector lies in `Omega^perp` with spectral measure supported in `[c, infinity)`, giving the mass gap and nontriviality.
(b) For centered `f`, `Var_omega(f) = integral_{[m,infinity)} dmu_f(E)` and `omega(f tau_tau f) = integral_{[m,infinity)} exp(-E tau) dmu_f(E) <= exp(-c tau) Var_omega(f)` for every `0 < c <= m`. Centering does not change connected correlations. QED.

This isolates `(OS-GAP)` as the exact limit-side gap leaf. No finite-volume transfer operator enters Theorem 1; the gap is a property of the reconstructed limit Hamiltonian.

## 3. The sufficient global transfer-gap hypothesis and its strictness

**Theorem 2.** Under `(OS-LIM)`, `(UG-W)_sub(c)` along the same sequence implies `(OS-GAP)(c)`. Consequently `(OS-LIM) + (UG-W)_sub(c) + (NT)` implies the conclusion of Theorem 1(a).

**Proof.** Fix bounded local real `f` and `tau >= 0`; choose integers `t_k >= 0` with `t_k/N_k -> tau`. The finite-volume spectral decomposition of the positive self-adjoint transfer operator gives
`0 <= C_{f,k}(t_k) <= exp(-Delta_k t_k/N_k) ||f||_infinity^2`.
For large `k`, `Delta_k >= c`, so the right side is at most `||f||_infinity^2 exp(-c t_k/N_k)`. By `(OS-LIM)(b)` the left side tends to `|omega(f tau_tau f) - omega(f)^2|`, while the right side tends to `||f||_infinity^2 exp(-c tau)`. Hence `(OS-GAP)(c)` with `C_f = ||f||_infinity^2`, and Theorem 1(a) applies. QED.

**Counterexample 3 (strictness).** Fix a rational `m > 0` and an integer `N` in the exact admissibility region `1/N^3 < m < 2N - 1/N^3` with `N > 1/m` (strict positivity of all entries of `P_N` is exactly the first region; the hidden mode is the second eigenvalue precisely when `m > 1/N`; `m = 1` works for every `N >= 2`). Define rational numbers and a three-state matrix and stationary vector by
```
b = 1/N^2,   a = (1 - b)/2 = (N^2 - 1)/(2N^2),   p = m/(2N),   q = b^2 = 1/N^4,   r = a b = (N^2 - 1)/(2N^4),

P_N = [ [1 - p - q/2,   p - q/2,       q     ],
        [p - q/2,       1 - p - q/2,   q     ],
        [r,             r,             1 - 2r] ],

pi_N = (a, a, b).
```
All entries are positive, rows sum to `1`, and `pi_N P_N = pi_N` with detailed balance `pi_i P_{ij} = pi_j P_{ji}`. Thus `P_N` is strictly positive, reversible, and stochastic; as a self-adjoint operator on `L^2(pi_N)` it is positivity improving with simple Perron eigenvalue `1`. Function eigenvectors are:
`P_N 1 = 1`, `P_N u = (1 - m/N) u` for `u = (1, -1, 0)`, and `P_N w = (1 - 1/N^2) w` for `w = (1, 1, -2a/b)`. Hence
`spec(P_N) = {1, 1 - m/N, 1 - 1/N^2}`.
For `N > 1/m` the second eigenvalue is `lambda_2 = 1 - 1/N^2`. With `x = 1/N^2` and `x <= -log(1-x) <= x/(1-x)`,
`1/N <= Delta_N := N(-log(1 - 1/N^2)) <= N/(N^2 - 1) <= 2/N`,
so `Delta_N -> 0` along `N_k = k`. Therefore `(UG-W)_sub(c)` fails for every `c > 0`.

For `f = (f_1, f_2, f_3)`, exact expansion in the orthogonal basis `{1, u, w}` of `L^2(pi_N)` gives, for every integer `t >= 0`,
`C_{f,N}(t) = W_v (1 - m/N)^t + W_h (1 - 1/N^2)^t`,
where `W_v = (a/2)(f_1 - f_2)^2` and `W_h = (a b/2)(f_1 + f_2 - 2 f_3)^2`; `Var_{pi_N}(f) = W_v + W_h`.

Along `N_k = k`, with `t_k = floor(N_k tau)` and fixed `tau >= 0`:
`omega_{N_k}(f) = a(f_1 + f_2) + b f_3 -> (f_1 + f_2)/2`,
`(1 - m/N_k)^{t_k} -> exp(-m tau)`, `(1 - 1/N_k^2)^{t_k} -> 1` because `t_k/N_k^2 -> 0`, `W_v -> (f_1 - f_2)^2/4`, and `W_h -> 0`. Hence the limit state exists with
`C_f(tau) = ((f_1 - f_2)^2/4) exp(-m tau)`.
For `f = (1, -1, 0)`, `Var_{pi_N}(f) = 1 - 1/N^2 >= 1/2` for all `N >= 2`, so `(NT-W)` holds uniformly and `Var_omega(f) = 1 > 0`. The limit correlations satisfy `(OS-GAP)(c)` for every `0 < c <= m` with `C_f = Var_omega(f) = (f_1 - f_2)^2/4`, and the limit Hamiltonian has a two-dimensional OS Hilbert space (vacuum plus one excitation of energy `m`). Thus along the single sequence `N_k = k`, `(OS-LIM)`, `(NT-W)`, and `(OS-GAP)(m)` hold while `(UG-W)_sub(c)` fails for every `c > 0`.

**Mechanism.** A hidden slow eigenmode (the third state, with stationary weight `b = 1/N^2`) dominates the global transfer gap (`lambda_2 = 1 - 1/N^2`), but its contribution to every correlation is weighted by `W_h = O(b) -> 0`. The visible two-state mode has rescaled gap `N(-log(1 - m/N)) -> m` and supplies the massive limit. Thus a low-lying sector whose Perron weight vanishes is invisible in the scaling limit but arbitrarily slows the global transfer operator. The global transfer-gap hypothesis is sufficient but not necessary; the exact leaf is `(OS-GAP)` (equivalently, the finite-window observable-wise condition of Section 5).

**Scope.** This is an exact finite-state 0+1D reversible rational transfer model, not the four-dimensional SU(2) Wilson measure. It can be tensored as a product spectator with any reflection-positive massive lattice theory, preserving the phenomenon as an abstract model, but it makes no claim about actual Wilson dynamics.

## 4. Independence of the gap leaf

**Counterexample 4.** For `N >= 2`, let `p_N = 1/(2N^2)`, `pi_N = (1/2, 1/2)`, and
`P_N = [[1 - p_N, p_N], [p_N, 1 - p_N]]`, with second eigenvalue `r_N = 1 - 2p_N = 1 - 1/N^2`.
For `f = (f_1, f_2)`, `omega_N(f) -> (f_1 + f_2)/2`, `Var_omega(f) = (f_1 - f_2)^2/4`, and `C_{f,N}(t) = Var_omega(f) r_N^t`. At physical time `t_N = floor(N tau)`, `r_N^{t_N} = (1 - 1/N^2)^{floor(N tau)} -> 1` because `t_N/N^2 -> 0`. Hence the limit state satisfies `(OS-LIM)` and `(NT)` (with `Var = 1/4` for `f = (1, 0)`), but `C_f(tau) = (f_1 - f_2)^2/4` is constant in `tau`, so `(OS-GAP)(c)` fails for every `c > 0`. Its rescaled gap `N(-log(1 - 1/N^2))` lies between `1/N` and `2/N` and tends to zero; also, for `f = (1, -1)` with `Var = 1`, `C_{f,N}(N) = r_N^N >= 1 - 1/N > 1/2` by Bernoulli's inequality, so no exponential decay rate in physical time can hold. Therefore `(OS-LIM) + (NT)` does not imply `(OS-GAP)`.

## 5. Finite-window observable-wise equivalence

**Theorem 5.** Assume `(OS-LIM)` and let `0 < c' < c`. Then `(OS-GAP)(c)` holds if and only if for every bounded local real gauge-invariant `f` and every fixed `T > 0`,
`limsup_{k -> infinity} sup_{0 <= t <= T N_k} exp(c' t/N_k) C_{f,k}(t) < infinity`,
equivalently `C_{f,k}(t_k) <= C_f exp(-c' t_k/N_k)` for all sequences with `0 <= t_k <= T N_k`, where `C_f` may depend on `f` but not uniformly on all `f`.

**Proof.** Assume `(OS-GAP)(c)`. For any sequence `t_k` with `0 <= t_k/N_k <= T`, every subsequence has a further subsequence with `t_k/N_k -> tau in [0,T]`; `(OS-LIM)(b)` gives `C_{f,k}(t_k) -> C_f^{OS}(tau)`, and the limit is continuous in `tau` by the OS spectral representation. Compactness of `[0,T]` and sequential convergence along every such sequence yield `C_{f,k}(t_k) -> C_f^{OS}(tau_k)` uniformly for `tau_k in [0,T]`; multiplying by `exp(c' t_k/N_k) -> exp(c' tau)` gives convergence to `sup_{0 <= tau <= T} exp(c' tau) C_f^{OS}(tau) <= C_f`, finite by `(OS-GAP)(c)`.

Conversely, assume the finite-window bounds. Fix `tau >= 0` and `t_k = floor(N_k tau)` (take `T = tau + 1`). Then `C_{f,k}(t_k) <= C_f exp(-c' t_k/N_k)`; passing to the limit by `(OS-LIM)(b)` gives `C_f^{OS}(tau) <= C_f exp(-c' tau)` for every `c' < c`. Letting `c'` increase to `c` gives `(OS-GAP)(c)` with constant `C_f`. QED.

The quantification is observable-wise (`C_f` may grow with `f`) and window-wise (`T` fixed, arbitrary); it has no uniformity in `f` and no all-`t` bound. The three-state family of Section 3 satisfies the finite-window condition for every `c' < m` with `C_f = W_v + W_h exp(m T)` while violating `(UG-W)_sub(c)`; the two-state family of Section 4 violates it for every `c > 0`. The uniform global transfer-gap hypothesis is exactly the stronger condition in which the bound holds for all `f` with the single constant `||f||_infinity^2` and for all `t >= 0`.

## 6. Independence of Euclidean invariance

Take `c > 0`, `c != 1`, and `m > 0`. Define a centered Gaussian Euclidean field `phi` on `R^4` with covariance distribution whose Fourier transform is
`G_c_hat(p_0, p) = 1/(p_0^2 + c^2 |p|^2 + m^2)`.
Equivalently, the free Hamiltonian in momentum space is `H_c = integral d^3p omega_c(p) a^dag_p a_p` with vacuum `Omega` and dispersion `omega_c(p) = sqrt(c^2 |p|^2 + m^2)`.

This Gaussian field satisfies: reflection positivity in Euclidean time; unique vacuum and mass gap exactly `m > 0` (since `omega_c(p) >= m` with equality at `p = 0`); analyticity in a strip `|Im t| < m`; symmetry and temperedness; exponential clustering in time at rate `m`; nontriviality; spatial translation and O(3) rotation invariance; time translation and time reflection invariance. Thus all OS axioms except full O(4) Euclidean invariance hold. It fails O(4): if the covariance were O(4)-invariant, its Fourier transform would depend only on `|p|^2`. For `c = 2`, `m = 1`, the rational momenta `p = (1, 0)` and `q = (3/5, 4/5)` satisfy `|p|^2 = |q|^2 = 1`, while `G_c_hat(p) = 1/2` and `G_c_hat(q) = 1/(9/25 + 4 * 16/25 + 1) = 25/98`, which differ; for `c = 1` both give `1/2`. Hence the Euclidean-invariance clause of `(OS-LIM)` cannot be dropped or inferred from reflection positivity, spatial rotational symmetry, time translations, clustering, nontriviality, and a mass gap. The Lorentz-invariant Wightman reconstruction is not available for `c != 1`.

At the finite moment level, a separate exact rational computation illustrates hypercubic symmetry without O(4): with `b(p) = ((p - 1)(2 - p))^2` on `[1, 2]` and product measure proportional to `prod_{i=1}^4 b(p_i)`, exact rational integration gives `integral b = 1/30`, `e_2 = 16/7`, `e_4 = 233/42`, so `3 e_2^2 / e_4 = 4608/1631 != 1`, whereas O(4) invariance would force the left side to be `1`. This is a finite-dimensional moment computation only, not a full OS quantum field theory.

## 7. Multi-point convergence and shared-sequence repair

The two-point formulation of OS convergence is insufficient to define a state or pass reflection positivity and OS axioms to a limit. Exact counterexample: let `(X, Y, Z)` take values in `{+1, -1}^3`. For even `k`, let the law be uniform on `{(1,1,1), (1,-1,-1), (-1,1,-1), (-1,-1,1)}` (so `Z = X Y`); for odd `k`, uniform on `{(1,1,-1), (1,-1,1), (-1,1,1), (-1,-1,-1)}` (so `Z = -X Y`). In both families all one-point moments vanish and all two-point products `X Y`, `X Z`, `Y Z` have mean `0` identically, so all one- and two-point functions are equal for every `k` and converge. But the three-point moment `E[X Y Z]` is `+1` for even `k` and `-1` for odd `k`, so no three-point limit exists. Thus `(OS-LIM)` must require convergence of all `r`-point functions at physical time separations, as stated in Section 1. In addition, the hypotheses `(OS-LIM)`, `(NT-W)`, and `(UG-W)_sub(c)` must be indexed by one and the same scaling sequence and the same limit state; otherwise the conclusion of Theorem 1 does not apply to the state obtained from `(OS-LIM)`. In compact settings one may often extract a further subsequence, but Euclidean invariance, analyticity, regularity, and temperedness are not automatically inherited by arbitrary subsequences, so shared indexing belongs in the hypothesis.

## 8. Exact rational verification

All finite algebraic, inequality, and moment claims above were checked with a deterministic pure-standard-library exact rational script (exact fractions only; no file reads, no network). The run exits with status 0 and prints `TOTAL PASS=37 FAIL=0 CORRUPTION_CONTROLS=8` and `SUMMARY ALL PASS`.

Coverage:
- Three-state family for `N = 2..60` with `m = 1`: row sums, strict positivity, stationary vector, detailed balance, exact eigenvalues and eigenvectors, trace/determinant/principal minors, exact correlation formula against direct matrix powers for `t = 0,1,2,3,5`, visible variance `1 - 1/N^2 > 1/2`, exact rescaled-gap bounds `1/N <= Delta_h <= 2/N` and `1 <= Delta_v <= 2`, one-step ratios `1 - 1/N` and `1 - 1/N^2`, a rational bracket for `exp(-1)` from a 45-term alternating series with `(1 - 1/N)^N` bracketed, hidden weight `1/N^2`, and the asymptotic upper bound `2/N -> 0`.
- Two-state independence family (`p = 1/(2N^2)`, `r = 1 - 1/N^2`, exact `C_f(N) = r^N >= 1 - 1/N > 1/2` for `N = 2..100`, variance `1`); two-state trivial-limit and companion families for `N = 2..120` (reversibility, exact `r_N = (2N-1)/(2N+1)`, variance `(N-1)/N^2 <= 1/N`, gap bounds `1 < Delta_N <= 2N/(2N-1) <= 2`, companion variance `1/4`).
- Exact four-point distributions with identical one- and two-point moments (all zero) and differing three-point moment `+1` versus `-1`.
- Anisotropic Gaussian symbol non-invariance witness (`1/2` versus `25/98`), isotropic sanity check, and the finite hypercubic moment computations `integral b = 1/30`, `e_2 = 16/7`, `e_4 = 233/42`, `3 e_2^2/e_4 = 4608/1631 != 1`.
- Rational constants `1/8192`, `2*(1/8192) - 1/4097 = 1/16781312`, and `(1708/25)*(2/137) = 3416/3425`, `1 - 3416/3425 = 9/3425`.
- Eight deliberate corruption controls (broken row sum, wrong hidden weight, claimed global gap at least one, swapped eigenvalue on an eigenvector, claimed decay to zero for the two-state independence family, claimed three-point determination by one- and two-point data, claimed O(4) invariance of the anisotropic symbol, claimed O(4) relation for the hypercubic moment) were all rejected.

An illustrative floating-point table for the three-state family with `m = 1`, `f = (1, -1, 0)`:
```
N     Delta_h        Delta_v        C_f(N)         r_h^N          Var_N(f)
10    1.0050336e-1   1.0536052      0.3451917      0.9043821      0.99
100   1.0000500e-2   1.0050336      0.3659957      0.9900493      0.9999
1000  1.0000005e-3   1.0005003      0.3676951      0.9990005      0.999999
```
Here `C_f(N) -> exp(-1)` while `Delta_h -> 0` and `Delta_v -> 1`.

## 9. Scope and open actual-theory targets

The finite-state transfer families, the anisotropic Gaussian model, and the moment computations are model-class or finite-arithmetic results. They do not prove or refute any statement about the actual four-dimensional SU(2) Wilson lattice gauge theory. In particular, for the actual Wilson measure the existence of a multi-point continuum OS scaling limit with Euclidean invariance and regularity, a uniform positive local variance, exponential clustering or a uniform finite-volume rescaled transfer gap, the Smith-type finite-volume estimates, the continuum mass gap, and the Yang-Mills existence and mass-gap problem all remain open. The conditional logical map proved here is: actual Wilson would yield a nontrivial massive OS/Wightman theory if `(OS-LIM)`, `(NT-W)`, and `(OS-GAP)(c)` held along one scaling sequence; the stronger finite-volume condition `(UG-W)_sub(c)` is a valid sufficient analytic route to `(OS-GAP)(c)`, but is not necessary and is not the exact missing leaf.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
