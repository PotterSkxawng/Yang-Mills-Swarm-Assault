# Exact second-order drift of the projected single-plaquette SU(2) fibre mode on finite 4D Wilson tori

## Summary

Consider actual 4D SU(2) lattice Wilson theory on a finite periodic torus `Lambda_M^4` of even side `M`, with cube side `n'` satisfying `2 <= n' < M/2`. Let `C` be the coarse block-link algebra, `Q_beta` the conditional expectation onto `C` under the Wilson measure `mu_beta(U) ∝ exp(beta sum_q Tr_{1/2}(U_q)) dHaar(U)` (character coupling `beta`; the standard Wilson coupling is `beta_W = 2 beta`), and let `f_beta = (I-Q_beta) chi_p` be the projection of the fundamental character `chi_p = Tr_{1/2}(U_p)` of a unit plaquette `p` into the fibre space `H_v(mu_beta) = ker Q_beta`. Define the exact Rayleigh quotient

```
R(beta) = <f_beta, T_beta f_beta>_beta / ||f_beta||_beta^2,
T_beta = n'^{-4} sum_x (I - P'_x^beta),
```

with `P'_x^beta` the conditional expectation given the links outside the cube `V_x`.

**Theorem.** For every even `M`, every even `n'` with `2 <= n' < M/2`, and every finite `beta` near `0`,

```
R(beta)   = (1 + 2/n') - (1/n'^2) beta^2 + O(beta^3),
R(beta_W) = (1 + 2/n') - (1/(4 n'^2)) beta_W^2 + O(beta_W^3).
```

Consequently, for every such finite torus and every `n' >= 2`, `R(beta_W) < 1 + 2/n' = R(0)` for all sufficiently small `beta_W > 0`. The previously known vanishing first-order coefficient (`R(beta) = 1+2/n'+O(beta^2)`) therefore hides an exact negative second-order drift.

**Scope.** This is an exact finite-volume small-coupling statement for actual 4D SU(2) Wilson theory. It is a Rayleigh upper bound for one gauge-invariant fibre mode, not a uniform lower bound on `lambda_min(D_block)` along a dyadic tower, not a counterexample to uniform fibre margin, and not a continuum or mass-gap claim. The full non-boundary `beta_W > 0` character-truncated spectrum at fixed coupling remains outside this result.

## Exact reduction

At `beta=0` (product Haar), the first-order coarse projection is `g_beta = Q_beta chi_p = beta g_1 + O(beta^2)` with `g_1 = E_0[chi_p A | C]`, `A = sum_q chi_q`. Only the term `q=p` survives in the sum over plaquettes: a unit plaquette meets the coarse link pairing in either `0` or `2` links, and in the latter case the two free links of `p` determine `p` uniquely inside `chi_p chi_q`. Conditional on `C`, `E_0[chi_p^2|C]` is gauge invariant under the coarse gauge group; its support is either empty or a two-edge path (a tree), on which the gauge action is transitive, so it is constant and equals `E_0[chi_p^2]=1`. Hence `g_1 = 1`.

Expanding `f_beta = chi_p - beta + O(beta^2)` gives the exact identity

```
R(beta) = (1 + 2/n') - C beta^2 + O(beta^3),
C = n'^{-4} sum_{x in H} ||E_0[chi_p A | ext_x] - 1||_0^2 ,
```

where `H` is the set of cube anchors whose cube meets the three link-base sites of `p`. Cubes containing two or more links of `p` contribute zero because the interior links form a cyclic interval of the plaquette boundary word and the fundamental character squared averages to `1` over the resulting Haar product. Only cubes containing exactly one p-link contribute.

For such a cube with unique interior link `e`, the nonzero plaquettes `q != p` are those sharing `e` and having their other three link variables outside the cube. Reversing the orientation of `chi_q` on the shared link and using the exact SU(2) Haar integral `int U_{ij}(U^{-1})_{kl} dU = (1/2) delta_{il} delta_{jk}` gives

```
h_x = (1/2) sum_{q in Q_x} tr(M_p N_q),   ||h_x||_0^2 = |Q_x|/4,
```

where `M_p` is the product of the other three links of `p`, `N_q` the product of the other three links of `q`, and `Q_x` is the admissible set. The diagonal terms equal `1` because six distinct Haar links multiply to a Haar matrix; cross terms vanish because each `N_q` is an independent mean-zero Haar product conditional on `M_p`.

The link-base sites of `p` are the three L-shape sites `0` (two links), `e_0`, `e_1`. Exactly one p-link lies in a cube precisely when the cube isolates `e_0` or `e_1`: there are `2 n'^3` such anchors (`n'^3` for each single-link site). For an anchor isolating the link at `e_0`, exactly two candidate plaquettes `q` can avoid the cube, allowed independently when the two transverse anchor coordinates take their boundary value `0`; the other direction is symmetric. Thus `|Q_x|` has the distribution

```
#(|Q|=0) = 2 n'(n'-1)^2,   #(|Q|=1) = 4 n'(n'-1),   #(|Q|=2) = 2 n',
sum_x |Q_x| = 4 n'^2,
```

and therefore

```
C = n'^{-4} * (1/4) * 4 n'^2 = 1/n'^2 .
```

In the standard Wilson convention `beta_W = 2 beta`, the coefficient is `1/(4 n'^2)`.

## Certified exact table

| `n'` | `R(0) = 1+2/n'` | coefficient of `beta^2` | coefficient of `beta_W^2` |
|---:|---:|---:|---:|
| 2 | `2` | `-1/4` | `-1/16` |
| 4 | `3/2` | `-1/16` | `-1/64` |
| 6 | `5/3` | `-1/36` | `-1/144` |
| 8 | `5/4` | `-1/64` | `-1/256` |
| 12 | `7/6` | `-1/144` | `-1/576` |
| 16 | `9/8` | `-1/256` | `-1/1024` |
| 32 | `17/16` | `-1/1024` | `-1/4096` |

All arithmetic is exact rational (`Fraction`/integer). The accompanying pure Python 3 standard-library verification performs exact quaternion `S^3` integration for the SU(2) Haar/Weingarten identities, brute-force anchor classification on torus rows `(n',M)=(2,6),(2,8),(3,8),(4,12)`, exact single-link cube and plaquette enumeration for `n'=2..8`, corruption checks, and inherited-constant checks, with `126 PASS / 0 FAIL` and exit code `0`. Deterministic, no external material copied.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
