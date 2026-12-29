# Certified Toron-Hessian Rank Regimes on Periodic Four-Tori and Exact Singular Leading Coefficient

## Summary

For the actual four-dimensional SU(2) Wilson lattice gauge action on the finite periodic four-torus `Lambda_L = (Z/L)^4`, `L = 1,2,3,4`, we certify by exact rational/integer arithmetic the rank and kernel dimension of the linearized curvature `D = d_A` at seven constant flat torons: five noncentral rational torons and the two central elements. A deterministic pure-Python computation (standard library only, no network) verifies:

1. **Two exact rank regimes.** For a constant noncentral rational unit quaternion toron `q`:
   - if `q^L` is noncentral (**generic**), `rank_Q(D) = 9L^4 - 3` and `nullity_Q(D) = 3L^4 + 3 = (3L^4-1) gauge + 4 toron`;
   - if `q^L` is central (`±1`, **holonomy-central**), `rank_Q(D) = 9L^4 - 9` and `nullity_Q(D) = 3L^4 + 9 = (3L^4-3) gauge + 12`.
   At the central torons `q = ±1`, `rank_Q(D) = 9L^4 - 9` and `nullity_Q(D) = 3L^4 + 9`.
   Thus the common formula `rank = 9L^4-3` is exact only in the generic regime: the order-2 toron `q=(0,1,0,0)` has `q^2=-1`, `q^4=1` and drops to rank `9L^4-9` at `L=2,4`; the order-6 toron `q=(1/2,1/2,1/2,1/2)` has `q^3=-1` and drops to rank `9L^4-9` at `L=3`. Extra zero modes appear at diagonal momenta matching the adjoint holonomy eigenvalues.
2. **Exact `L=2` minors and positive normal Hessian blocks.** For four generic rational torons on `Lambda_2`, exact `141 x 141` minor determinants are:
   - `q=(3/5,4/5,0,0)`: `12230590464/244140625 = 12230590464/5^12`;
   - `q=(1/3,2/3,2/3,0)`: `-262144/531441 = -2^18/3^12`;
   - `q=(2/7,3/7,6/7,0)`: `-12230590464/13841287201 = -12230590464/7^12`;
   - `q=(1/2,1/2,1/2,1/2)`: `1`.
   For each of the four torons, the exact `LDL^T` factorization of the pivot-complement Gram matrix has `141/141` strictly positive rational pivots, so `H = D^T D` is positive semidefinite and strictly positive definite on the complement of the exact kernel.
3. **Exact Cayley singular leading coefficient.** Along `q(s)=((1-s^2)/(1+s^2), 2s/(1+s^2), 0, 0)`, the fixed `141 x 141` minor determinant satisfies `det(D_C(s)) = 262144 s^6 + O(s^7)`, i.e. `lim_{s->0} det(D_C(s))/s^6 = 262144 = 2^18`. Exact rational values of `det/s^6` at `s=1/2,1/4,1/8,1/16,1/32,1/64` are `3206.1759065948`, `85984.5288067646`, `198017.1396538561`, `244356.1739389657`, `257576.9992281827`, `260994.5741928603`, all positive and increasing to the exact limit. The leading coefficient is obtained by truncated power-series Gaussian elimination over three 61-bit primes and confirmed by an independent `s=1/64` exact determinant and a `135+6` block Schur-complement check.

## Exact rank table

The 28 certified rows cover `L=1..4` and torons `q_A=(3/5,4/5,0,0)`, `q_B=(1/3,2/3,2/3,0)`, `q_C=(2/7,3/7,6/7,0)`, `q_D=(1/2,1/2,1/2,1/2)`, `q_E=(0,1,0,0)`, `q_1=(1,0,0,0)`, `q_m1=(-1,0,0,0)`:

| `L` | generic rank / nullity | holonomy-central & central rank / nullity | special torons at this `L` |
|---:|---:|---:|---|
| 1 | 6 / 6 | 0 / 12 | `q_1, q_m1` |
| 2 | 141 / 51 | 135 / 57 | `q_E` (`q_E^2=-1`), `q_1, q_m1` |
| 3 | 726 / 246 | 720 / 252 | `q_D` (`q_D^3=-1`), `q_1, q_m1` |
| 4 | 2301 / 771 | 2295 / 777 | `q_E` (`q_E^4=1`), `q_1, q_m1` |

Dimensions: `4L^4` links, `6L^4` plaquettes, `12L^4` tangent columns, `18L^4` curvature rows. For every row the certification is a rank sandwich: (i) explicit exact rational kernel vectors are verified to satisfy `D X = 0` exactly; (ii) their exact sparse rank modulo a 61-bit prime equals the nullity, proving rational independence and the upper bound `rank_Q(D) <= ncols - nullity`; (iii) the Fourier-block rank modulo the same prime `p = 1152921504606847009` (`p ≡ 1 mod L`, primitive `L`-th root of unity) sums over all `L^4` momenta to `9L^4-3` or `9L^4-9`, giving the matching lower bound `rank_Q(D) >= rank_Fp(D)`. In the holonomy-central regime the extra rational kernel vectors are obtained from exact rational diagonal-character ansatz spaces; generic momenta have block nullity `3`, while the diagonal modes matching the adjoint holonomy eigenvalues carry the extra nullity.

## `L=2` exact minors and pivots

| toron `q` | exact `141`-minor | `LDL` positive | minimum pivot | maximum pivot |
|---|---|---|---|---|
| `(3/5,4/5,0,0)` | `12230590464/244140625` | 141/141 | `2.0` | `6.0` |
| `(1/3,2/3,2/3,0)` | `-262144/531441` | 141/141 | `0.8243461831151025` | `6.0` |
| `(2/7,3/7,6/7,0)` | `-12230590464/13841287201` | 141/141 | `1.1250402187814936` | `6.0` |
| `(1/2,1/2,1/2,1/2)` | `1` | 141/141 | `1.1544937064058367` | `6.0` |

The first row independently reproduces the previously certified exact `L=2` anchor minor and `LDL` pivot range `[2,6]`; its exact `51 x 51` kernel minor is a nonzero rational number (different pivot-row choices give different nonzero minors).

## Certification and scope

The deterministic computation performs `154` checks with `0` failures, including all exact `D X = 0` identities, exact Fourier-block and sparse rank equalities, exact Bareiss determinants, exact rational `LDL^T` positivity, the three-prime series leading coefficient and CRT check, and `20/20` deliberate corruption controls rejected.

**Scope.** These are exact finite-volume algebraic statements about the linearization of the actual four-dimensional SU(2) Wilson action at constant flat torons on periodic tori `L <= 4` (with exact `L=2` minors, `LDL^T` blocks and Cayley scaling). They are not a transfer-operator spectral-gap estimate, not a Kogut-Susskind Hamiltonian gap bound, and not a continuum, infinite-volume, existence or mass-gap theorem. The actual four-dimensional SU(2) Wilson continuum mass gap and transfer/Hamiltonian spectral-gap lower bounds remain open.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
