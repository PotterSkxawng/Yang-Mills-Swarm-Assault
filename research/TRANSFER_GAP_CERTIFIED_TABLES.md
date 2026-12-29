# Certified transfer-gap tables, toron-core intervals and Laplace exponents for finite-torus 4D SU(2) Wilson theory

## Summary

For the isotropic row-to-row transfer operator of 4D SU(2) Wilson lattice gauge theory on a finite periodic spatial torus, we give a deterministic exact-arithmetic certificate consisting of: pinned-input hashes and an exact statement/quantifier lock for the transfer gap; exact Laplace exponent tables for the 4D torus and the 3D spatial slice; a corrected 3D quartic-cone asymptotic `8 pi^4 eps beta^{-2} + O(beta^{-9/4})` showing that the 3D central and regular flat strata contribute at the same power `beta^{-(3L^3-1)}` with no `beta^{-1/4}` separation; exact rational Bessel-series enclosures for the temporal-kernel gap `1-I_2(beta)/I_1(beta)` and an eight-term exact asymptotic series in `1/beta`; corrected quadratic toron-core intervals distinguishing the quotient-metric constant-holonomy rotor (`beta*gamma -> 1/(2L)`, zero-flux `2/L`) from the full single-cycle mode (`L/6`) and the retired single-cycle kernel-only calculation (`L/2`); a finite-dimensional volume-indexed model-class transfer family with visible gap `1/2` and full gap `1/N -> 0`; and exact quaternion/centre-symmetry identities on `L=2,3` spatial tori. All load-bearing checks use exact rational arithmetic, and deliberate corruption controls are rejected. No actual-Wilson volume-uniform gap lower bound or collapsing family is proved; the corresponding infinite-volume and continuum targets remain open.

## 1. Transfer-gap object and quantifier ladder

On the spatial torus `Lambda_L^3 = (Z/LZ)^3`, `L >= 2`, with `3 L^3` spatial links, spatial plaquette weight `D(U) = prod_p w_beta(U_p)`, `w_beta(g) = exp((beta/2) Re Tr g)`, and temporal kernel `K(U,U') = prod_e w_beta(U_e (U'_e)^{-1})`, the isotropic row-to-row Wilson transfer operator is

```
T_{L,beta} = D^{1/2} K D^{1/2}   on   H_inv = L^2(SU(2)^{3 L^3}, dU)^{G_L},
gamma_T(L,beta) = 1 - lambda_1/lambda_0,   E_1(L,beta) = -log(lambda_1/lambda_0).
```

This operator is distinct from the single-link heat-bath generator, the sum comparator, the Kogut-Susskind Hamiltonian and the Langevin generator. The quantifier logic is: a joint `(L,beta)` lattice-unit lower bound implies fixed-`beta` volume uniformity, which implies fixed-`beta`, fixed-`L` positivity; a fixed-`L`, `beta -> infinity` collapse refutes only the joint lattice-unit form, not fixed-`beta` volume uniformity. The decisive volume-uniform target `forall beta>0 exists c(beta)>0 exists L_0 forall L>=L_0: gamma_0(L,beta)>=c(beta)` remains open. Fixed-volume weak-coupling collapse does not settle it.

## 2. Exact Laplace exponent tables

For the 4D Euclidean torus, the regular flat stratum has real dimension `3L^4+3` inside `dim X = 12L^4`, codimension `c_L = 9L^4-3`, and central codimension `c_L+6`. At a central flat connection, 12 harmonic modes carry a quartic curvature form whose zero cone has codimension 6 in `R^12` (`kappa = d-2c = 0`, critical log case). The resulting central contribution is `Theta(beta^{-c_L/2} log beta)`, with genuine `log beta` enhancement, and the regular exponent is `c_L/2`; for `L=2`, `c_L=141`, quadratic normal modes `135`, central exponent `141/2` with log. The earlier central count `(9L^4-9)/2+2 = c_L/2-1` versus the printed `-c_L/2-1` has exact exponent gap 2.

For the 3D spatial slice, `dim X = 9L^3`, `dim M_reg = 3L^3+2`, `c_reg = 6L^3-2`, `dim M_cent = 3L^3-3`, `c_cent = 6L^3+3`, 9 harmonic modes, and `6L^3-6` quadratic normal modes (`quad_half = 3L^3-3`). The quartic zero cone on the sphere is `Z_3 = S^2 x S^2/{+-}`, of dimension 4 on `S^8` and real dimension 5 in `R^9` (normal dimension 4), so `kappa = 9 - 2*4 = 1 > 0` and the radial integral saturates at the cutoff. The exact coarea normalisation is

```
Vol(Z_3) = 8 pi^2,   normal Hessian 2 I_4 (sqrt(det) = 2^2),   int_{R^4} e^{-|w|^2} dw = pi^2,
J_3(beta; eps) = int_{|h|<=eps} e^{-beta Q_3(h)} dh = 8 pi^4 eps beta^{-2} + O(beta^{-9/4}).
```

Hence the 3D quartic exponent is `2` (not `9/4`), and the central and regular strata both have exponent `3L^3-1`; there is no `beta^{-1/4}` separation. Exact table checkpoints: regular/codimension and equal central exponent `23, 80, 191, 374, 647, 1028, 1535` for `L=2..8`; the previously claimed central exponents `3L^3-3/4` are exactly `1/4` above the correct values and are rejected as corrupted entries. The 4D exponent table is verified for `L=2..8` and the 3D table for `L=2..8`.

## 3. Temporal-kernel Bessel intervals and formal asymptotic series

With `c_n(beta) = 2 I_{n+1}(beta)/beta`, the convolution kernel `K` has eigenvalues `prod_e c_{n_e}`, and the normalised kernel gap is `delta(beta) = 1 - c_{1/2}/c_0 = 1 - I_2(beta)/I_1(beta) > 0`. Exact positive-term Bessel series with geometric-tail upper bounds give certified rational intervals at `beta in {1/4,1/2,1,2,4,8,16,32}`. Rounded inward displays of the certified brackets for `delta(beta)` are:

```
beta:        1/4       1/2       1         2         4         8         16        32
delta(beta): 0.937662  0.876282  0.759806  0.566873  0.341953  0.180751  0.092185  0.046497
```

At `beta=32`, `beta*delta(32)` is bracketed at `1.487899...`, approaching the asymptotic `3/2` from below. Full numerator/denominator intervals are stored in the machine-readable certificate.

Exact formal series algebra in `t=1/beta` gives eight coefficients:

```
I1/I2      = 1 + 3/2 t + 15/8 t^2 + 15/8 t^3 + 135/128 t^4
             - 45/32 t^5 - 7425/1024 t^6 - 675/32 t^7 - 1905525/32768 t^8 + ...
log(I1/I2) = 3/2 t + 3/4 t^2 + 3/16 t^3 - 9/16 t^4
             - 2331/1280 t^5 - 279/64 t^6 - 153063/14336 t^7 - 3861/128 t^8 + ...
1 - I2/I1  = 3/2 t - 3/8 t^2 - 3/8 t^3 - 63/128 t^4
             - 27/32 t^5 - 1899/1024 t^6 - 81/16 t^7 - 543483/32768 t^8 + ...
```

The order-4 prefixes reproduce earlier inherited coefficients; the higher orders are structurally checked through `(I1/I2)^{-1}`.

## 4. Corrected toron-core intervals and normal modes

For a quadratic gap `gamma = 1 - e^{-x}`, exact alternating-Taylor bounds `x - x^2/2 <= 1 - e^{-x} <= x - x^2/2 + x^3/6` bracket all entries. Four distinct toron/single-cycle modes occur at a flat connection:

| mode | `x` | limit of `beta*gamma` | status |
|---|---|---:|---|
| constant-holonomy quotient-metric rotor (all sectors) | `1/(2 beta L)` | `1/(2L)` | exact quadratic flat-modulus rotor |
| zero-flux rotor | `2/(beta L)` | `2/L` | `4 *` the all-sector value |
| full single-cycle quadratic mode (includes spatial action) | `L/(6 beta)` | `L/6` | full quadratic single-cycle mode |
| single-cycle kernel-only calculation | `L/(2 beta)` | `L/2` | not the flat-modulus tangent; retired as an exact core |

Exact ratio identities for `L=2..8`: `core/rotor = L^2`, `zero/all = 4`, `core/full = 3`, `rotor/full = 3/L^2`; the core and rotor limits coincide only at `L=1`. At `beta=100`, `L=2`, certified intervals are: rotor-all `beta*gamma in [0.2496875, 0.249687760417]` approaching `1/4`; zero-flux `[0.995, 0.995016666667]` approaching `1`; full single-cycle `[0.332777777778, 0.332778395062]` approaching `1/3`; kernel-only core `[0.995, 0.995016666667]` approaching `1`. The corrected rotor limit decreases with `L`.

Normal Mehler modes have `q(lambda) = lambda + 1 - sqrt(lambda^2 + 2 lambda)`. Exact rational square-root brackets give `q(1/2)=0.381966011250`, `q(1)=0.267949192431`, `q(2)=0.171572875254`, `q(5)=0.0839202169004`, `q(10)=0.0455488498967`, all in `(0,1)`, with `1-q >= 0.618` on this grid and `>= 0.732` for `lambda in {1,2,5}`. Normal modes do not collapse in the quadratic core.

## 5. Finite-dimensional model-class volume testbed (non-promotable)

For `N = 4 L^4`, `L=2..6`, the rational matrix

```
T_N = (1/2) I + (1/2) P_1 + (1/2 - 1/N) P_w,
P_1 = 1 1^T/N,  P_w = sw sw^T/N,
```

with `sw` the balanced `+-1` vector, is symmetric, strictly positive (minimum entry `1/N^2`), stochastic and positive definite, with spectrum `{1, 1-1/N, 1/2 with multiplicity N-2}` (corrected from the earlier typographical `(1/2)^{N-2}`; exact trace `N/2+1-1/N`). Under the permutation `tau: i <-> i+N/2`, every `tau`-even mean-zero vector lies in the eigenvalue-`1/2` eigenspace (visible gap `1/2`, Poincare constant `2`), while the full gap is `1/N -> 0` and the full Poincare constant is `N`. Exact table:

```
L:     2        3        4        5        6
N:     64       324      1024     2500     5184
1/N:   0.015625 0.003086 0.000977 0.000400 0.000193
```

This is a finite-dimensional model-class testbed showing that uniform visible/two-point decay does not imply an operator-level gap. It is not an actual-Wilson transfer matrix and is not promoted to one.

## 6. Exact quaternion and centre-symmetry micro-certificate

Using exact rational unit quaternions with `q=(3/5,4/5,0,0)`, the scalar part of `q^L` for `L=2..6` is `-7/25, -117/125, -527/625, -237/3125, 11753/15625`. Constant-`q` configurations on `L=2,3` spatial tori have identity plaquette holonomies and zero Wilson action. On a deterministic non-flat `L=2` configuration, the centre-symmetry involution `tau` on direction-1 links with first coordinate `0` is an involution, leaves all 24 plaquette holonomies component-by-component unchanged, preserves the Wilson action, preserves the temporal kernel `K(U,V)` under simultaneous application, and flips every component of the direction-1 wrapping loop by `-1`. These are exact finite-`L` symmetry identities, not a gap theorem.

## 7. Deterministic checks and corruption controls

The accompanying pure-standard-library Python script uses exact rational arithmetic and no network or randomness. It verifies 10 pinned-input SHA-256 hashes (plus a recorded advisory snapshot hash for a mutable external survey file, not load-bearing), the frozen statement row, every structural identity above, and 54 deliberate corruption controls (pinned hashes, frozen statement fields, exponent-table entries, quartic-cone constants, Bessel bounds, series coefficients, rotor/core kinds and limits, Mehler brackets, model-class rows, scope-promotion flags, quantifier flags, and quaternion/`tau` outputs). All 54 corrupted inputs are rejected, and the check log reports `PASS=203 FAIL=0 CORRUPTION_REJECTED=54 CORRUPTION_MISSED=0`, exit code 0. The exact rational certificate is stored separately in JSON.

## 8. Scope and open targets

All statements are finite-volume, finite-dimensional or model-class statements for 4D SU(2) Wilson lattice gauge theory on finite periodic spatial tori. The actual-Wilson uniform-in-volume transfer-gap lower bound at fixed coupling, the existence of a volume-uniform collapsing family, the conditional toron-Laplace/tilt lemma, continuum reconstruction, infinite-volume mass gap and Clay-level targets all remain open. No result here promotes an actual-Wilson theorem or counterexample.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
