# Reflection-positivity rigidity and exact rational failures for finite-range Gaussian tuned-box separators

## Summary

For the local reflection-positive / PSTS tuned-box question - whether locality, reflection positivity, strict positivity, a unique vacuum, a uniform positive physical gap, and PSTS or genuine spatial coupling force the tuned-box criterion `(B_tun)` with `c = 1/8192` - we prove a rigidity theorem for finite-range single-field Gaussian chains, close the tuned-box implication on the single-field isotropic finite-range reflection-positive Gaussian class with explicit uniform constants, and give exact rational reflection-positivity failure certificates for the two natural range-2 single-field escape candidates. We also audit a proposed rotated anisotropic four-field Gaussian PSTS separator: it satisfies the literal local/RP/PSTS/gap axioms after an explicit volume normalization, but it uses four independent factorized anisotropic species rather than a single irreducible isotropic field. All results are model-class statements; actual four-dimensional SU(2) Wilson theory remains open.

## 1. Main results

**Theorem 1 (reflection-positivity rigidity of finite-range Gaussian chains).** Let a stationary one-dimensional Gaussian chain with a finite-range even precision symbol `f(theta)` (a trigonometric polynomial, positive on the circle) have a symmetric positive-definite transfer kernel and Osterwalder-Schrader reflection positivity. Then either `f` is constant (ultralocal), or `f(theta) = A − 2B cos(theta)` with `A > 2B > 0`. Consequently every finite-range reflection-positive Gaussian chain is nearest-neighbour ferromagnetic, with `lambda(theta) = 2B(1−cos theta)`, `lambda''(0)=2B>0`, and a unique quadratic minimum at `theta=0`.

*Proof idea.* Reflection positivity plus positive transfer spectrum gives a positive Poisson-mixture representation `1/f(theta) = w_0 + sum_j w_j p_{r_j}(theta)`, `p_r = (1−r^2)/(1−2r cos theta + r^2)`, `r_j in (0,1)`. For a polynomial `f` of degree `m >= 2` in `u=cos theta` with poles `u_1 < ... < u_m` all `>1`, partial fractions give residues `c_j = 1/prod_{k≠j}(u_k−u_j)` whose signs alternate `+,-,+,-,...`; at least one weight is negative, a contradiction. Repeated or complex roots are excluded by complete monotonicity and positivity of the transfer spectrum. Thus `m=1`, giving the nearest-neighbour symbol; conversely every nearest-neighbour symbol with `A>2B>0` has `1/f` proportional to a single Poisson kernel, hence is reflection-positive.

**Theorem 2 (closure on the single-field isotropic finite-range reflection-positive Gaussian class).** For any single-field hypercubic-isotropic finite-range local reflection-positive Gaussian four-dimensional family with uniform positive physical gap `gamma = inf_N N(−log r_1) > 0`, Theorem 1 reduces the precision symbol in every direction to nearest-neighbour `lambda(theta)=2B_N(1−cos theta)`. The transfer dispersion becomes `cosh omega_N(k) = 1 + m_N^2/(2B_N) + sum_{i=1}^3 (1−cos k_i)`, independent of `B_N`; uniform gap gives `m_N^2/(2B_N) >= cosh(gamma/N)−1`. The passing branch with velocity `1` then yields `(B_tun)` with explicit uniform constants
`t0(gamma) = ceil((4/gamma)(2^20−1)) + 1`, `T0 = floor(t0 N)`, and explicit `N0`; for `gamma=1`, `t0=4,194,301`, and for `gamma=1/2`, `t0=8,388,601`. Hence no single-field isotropic finite-range reflection-positive Gaussian separator exists.

**Theorem 3 (exact rational reflection-positivity failure certificates, admissible torus `(3,3,3,8)` and `(3,3,3,10)`).** For a time-circle precision symbol `f(theta)` on `T=8` or `T=10`, form the exact rational circulant precision matrix `Q`, invert exactly over the rationals, and extract the half-space/reflection cross-covariance matrix `M_{ij} = C_{i,(T−j) mod T}`; reflection positivity requires `M` positive semidefinite.
- The range-2 single-minimum polynomial `f(u)=(3/2−u)(2−u) = 7/2 − (7/2)u + u^2` (`m^2=f(1)=1/2`, `lambda(u)=(1−u)(5/2−u)>=0`) fails reflection positivity: on `(3,3,3,8)`, `det M = −1/18522 < 0` and `v^T M v = −4/35 < 0` at `v=(−3,8,−3)`; on `(3,3,3,10)`, `v=(−1,2,2,−1)` gives `v^T M v = −4/209 < 0`.
- The unique nonnegative range-2 symbol with a quartic zero at `theta=0`, `lambda(theta)=4(1−cos theta)^2` with `m^2=9/100`, fails reflection positivity: on `(3,3,3,8)`, `det M = −198200000000000000/6271283673710817921 < 0` and `v=(−2,5,−2)` gives `v^T M v = −8504960000/17726727897 < 0`; on `(3,3,3,10)`, `v=(−2,2,2,−1)` gives a negative value `−49719510050000/62524908547641`.
- Positive control: the nearest-neighbour symbol `f(u)=1−u/2` gives exact positive-semidefinite `M` on both tori (all principal minors nonnegative, determinant zero).

Thus the quartic-Lifshitz flat-band mechanism that would place of order `N^{3/2}` modes in the tuned physical window is forbidden by reflection positivity, and the entire range-2 Gaussian escape is closed.

## 2. Audit of the rotated anisotropic four-field Gaussian candidate

The proposed four-field construction places four independent real Gaussian fields on the four-dimensional torus, with field `mu` having coupling `N^2` along axis `mu` and `1` along the other three axes plus mass `1`. Its literal axiom check is:
- **Locality, reflection positivity, strict positivity, unique vacuum:** pass (product of symmetric positive-definite Mehler kernels with positive-definite spatial forms `q_mu(k) = 1 + 2 sum_nu c_{mu,nu}(1−cos k_nu) >= 1`; entrywise positive; simple top eigenvalue).
- **PSTS (P1), `Z(n)>=1` and permutation symmetry:** pass after an explicit volume normalization. The raw Gaussian product can be `<1`; multiplying each factor by `e^{c_N V(n)}` with `V=n_1n_2n_3n_4`, `c_N = (1/2) log((4N^2+13)/(2pi)) > 0` makes every factor `>=1`. The multiset of four rotated coefficient vectors `{(N^2 at mu, 1 elsewhere)}` is invariant under coordinate permutations, so `P1` is exact for all `n_mu >= 3`.
- **PSTS (P2):** pass with the explicit tensor-product Mehler transfer operator, scaled by the same volume factor.
- **Uniform positive physical gap:** pass; field 4 has `cosh omega_{4,0} = 1 + 1/(2N^2)`, so `N omega_{4,0} in [1/2,1]`; fields 1-3 have `cosh omega_{mu,0}=3/2` and larger gap.
- **Genuine spatial coupling in all three spatial directions:** pass literally (all spatial nearest-neighbour coefficients are nonzero).
- **Failure of `(B_tun)`:** pass literally, since the normalized trace is additive over tensor factors, `X = sum_mu X_mu >= X_4`, and field 4 is the anisotropic Gaussian benchmark whose tuned-box trace exceeds `c` for every `t0`; for `t0=1`, `N0=349` is explicit (Case A `3<=T<=N/8` gives `X>=216 log 2>108>c`; Case B `N/8<T<=N` gives `X>(N/4)^3 q(1)>N^3/(64*81)>c` using `q(1)=−log(1−e^{−4})>=e^{−4}>1/81`).

**Caveats.** The candidate is not a single field (four independent species), its transfer operator factorizes as a tensor product across species (not irreducible connected), and each field is anisotropic (`N^2` along one axis against `1` along the other three). It is therefore a literal-axiom model-class separator but not a separator in the strengthened single-field / per-field-isotropic / irreducible class.

## 3. Verdict and remaining open lemma

- Literal-axiom model-class separators exist (four-field line-factor PSTS models, anisotropic Gaussian spatial-coupling models, abstract high-multiplicity PSTS models, single-field non-PSTS spatial-coupling models, and the rotated anisotropic four-field Gaussian model audited above).
- The strengthened single-field, per-field-isotropic, finite-range, reflection-positive Gaussian class closes the tuned-box implication with uniform constants; no separator exists there.
- The remaining strengthened frontier is a single-field PSTS non-Gaussian isotropic local reflection-positive model. The exact missing lemma is a uniform low-energy spectral-density / counting bound `#{k : N omega_N(k) <= E_0} <= C(E_0, gamma)` independent of `N` and coupling, or an explicit single-field PSTS model violating it.
- **Scope:** all results are model-class Gaussian-chain algebra and exact rational finite certificates. No actual four-dimensional SU(2) Wilson tuned-box, Smith `E`, mass-gap or Clay statement is proved or refuted; all remain open.

## Reproduction

A deterministic pure-standard-library checker (exact rational arithmetic) reproduces all constants, partial-fraction sign tests, exact rational cross-covariance certificates on `(3,3,3,8)` and `(3,3,3,10)`, normalization/gap/failure arithmetic for the four-field candidate, and corruption controls; it reports `52 PASS / 0 FAIL`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
