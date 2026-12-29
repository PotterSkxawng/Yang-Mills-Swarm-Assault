# Certified Hamiltonian Strong-Coupling Gap Testbed and Exact Audit of the L=2 Toron-Hessian Constants

**One-line summary:** Exact rational arithmetic independently confirms the stored `L=2` toron-Hessian constants and provides a finite-torus strong-coupling Hamiltonian gap table with certified single-plaquette spectral series and brackets, plus 27/27 rejected corruption controls; all weak-coupling and continuum mass-gap statements remain open.

## Scope and status

This note reports a deterministic exact-arithmetic computation supporting the Transfer/Hamiltonian spectral mass-gap route for 4D SU(2) lattice gauge theory. Labels:

- **Established by exact computation (finite-lattice / testbed scope):**
  1. Independent audit of a stored finite-`L=2` rational torus linearization certificate (all constants reproduced; no erratum found).
  2. Leading strong-coupling gap theorem for the explicit Kogut-Susskind Hamiltonian of 4D SU(2) lattice gauge theory on finite periodic spatial tori `T^3_L`, `L>=2`.
  3. Exact rank-10 perturbation series, exact Sturm-sequence eigenvalue brackets, and rigorous infinite-operator brackets for a 0+1D single-plaquette Kogut-Susskind model (a toy benchmark only).
  4. 27/27 deliberate corruption controls rejected.
- **Open (not claimed):** actual 4D SU(2) Wilson weak-coupling transfer-matrix gap, infinite-volume limit, continuum/OS/Wightman construction, and the Clay mass-gap problem. No finite-lattice, strong-coupling, or 0+1D toy result is promoted to a continuum/4D weak-coupling theorem.

## 1. Independent exact audit of the L=2 toron-Hessian certificate

From a stored rational certificate at constant toron `q=(3/5,4/5,0,0)` on the `L=2` four-torus:

- `D` is `288 x 192` with `1920` nonzero rational entries; dimensions: sites `16`, links `64`, plaquettes `96`, ambient dimension `192`, regular flat stratum dimension `51=3L^4+3`, codimension `141=9L^4-3`.
- `51` explicit kernel vectors satisfy `D x = 0` exactly, have rank `51` mod `2^61-1`, and a nonzero exact `51 x 51` minor.
- The exact `141 x 141` pivot minor is `12230590464/244140625` (Bareiss fraction-free determinant), consistent modulo `1000000007`, `998244353`, and `2305843009213693951` after the exact `625^{-141}` rational scaling.
- The Gram matrix `G = D_C^T D_C` has all `141` leading principal minors positive by exact fraction-free elimination; its exact rational `LDL^T` pivots lie in `[2,6]` with minimum `2` and maximum `6`. Cauchy-Binet gives `det(G) > (chosen minor)^2` as expected.
- An independent construction of `D` at `q=(3/5,4/5,0,0)` and at the central toron `q=1` yields modular ranks `141` and `135` (nullity `57 = 45 + 12 = 45 gauge-orbit + 12 harmonic`).
- Singular-stratum exponent arithmetic: `(9L^4-5)/2 = 139/2 = c_L/2 - 1`, whereas the previously printed exponent was `-c_L/2-1 = -143/2` (exponent gap `2`).

## 2. Strong-coupling Hamiltonian gap on finite periodic spatial tori

For `T^3_L=(Z/LZ)^3`, `L>=2`, take the Kogut-Susskind Hamiltonian in the explicit normalization

`H(g) = (g^2/2) A + (1/(4 g^2)) B`,

with `A = sum_links C_2(j_l)` (`C_2(j)=j(j+1)`), `B = sum_plaquettes 4(1 - (1/2) Tr U_p)`. Writing `kappa = 1/(2 g^4)`, `H(g) = (g^2/2)(A + kappa B)`.

**Result.** The vacuum is unique with `E_0(0)=0`. The lowest nonzero electric eigenvalue is `(3/4) g(L)` with `g(L) = min(L,4)` equal to the girth of the spatial link graph, and multiplicity `12` (`L=2`), `27` (`L=3`), `240` (`L=4`: 48 winding cycles + 192 plaquettes), `3L^3` (`L>=5`). Since `B` has scalar effective first-order block `4P I` (`P=3L^3`) on both vacuum and minimal-flux sectors, the first-order gap correction cancels and

`Delta(H(g)) = (g^2/2) [ (3/4) min(L,4) + O(g^{-8}) ] = (3/8) g^2 min(L,4) + O(g^{-6})` as `g -> infinity`.

The leading coefficient is uniformly positive in `L`, `(3/4)min(L,4) >= 3/2` for all `L>=2`, saturating at `3` for `L>=4`:

| `L` | girth `g(L)` | minimal cycles | leading coefficient `(3/4)g(L)` |
|---:|---:|---:|---:|
| 2 | 2 | 12 | `3/2` |
| 3 | 3 | 27 | `9/4` |
| 4 | 4 | 240 | `3` |
| 5 | 4 | 375 | `3` |
| 6 | 4 | 648 | `3` |
| 7 | 4 | 1029 | `3` |
| 8 | 4 | 1536 | `3` |

Girth and minimal-cycle counts were verified by exhaustive simple-cycle enumeration on `T^3_L` for `L=2..6` (handling the parallel links present at `L=2`) and by exact formulas for `L=7,8`. This is a finite-spatial-torus, strong-coupling leading-order theorem only.

## 3. Single-plaquette (0+1D) Kogut-Susskind testbed

Gauge-invariant wavefunctions on one plaquette are class functions on SU(2) with orthonormal character basis `chi_j`, `n=2j`. The operator `H(lambda)=A+lambda B` has diagonal `d_n=n(n+2)+4lambda` and off-diagonal `-2lambda`. Exact Rayleigh-Schrödinger coefficients of the gap:

`Delta(lambda) = 3 + (28/15) lambda^2 - (2518/3375) lambda^4 + (2550647/5315625) lambda^6 - (93704911/239203125) lambda^8 + (2734059530477/7534898437500) lambda^10 + O(lambda^12)`.

All odd coefficients through `lambda^9` vanish. The negative `c4 = -2518/3375` is genuine and confirmed by three independent methods (Rayleigh-Schrödinger recursion, formal power-series Newton on the truncated characteristic determinant at `N=8,12`, and direct 2nd/4th-order sums).

Certified brackets: finite truncations `N=6..16` use exact rational Sturm-sequence bisection of width `<=1e-20`; the infinite Jacobi operator uses an exact Schur-complement resolvent sandwich on the tail. Representative values:

- finite `N=12`, `lambda=1/100`: gap `~3.000186659206`; `lambda=1/10`: `~3.018592535217`; `lambda=1/2`: `~3.426288565734`; `lambda=1`: `~4.392972385242` (converged for `N=8..16`).
- infinite operator tail-bound brackets: `lambda=1/10`, `N=12`: gap in `[3.01859253521632, 3.01859253521752]`; `lambda=1`, `N=12`: gap in `[4.39297238524210, 4.39297238524329]`; `lambda=2`, `N=12`: gap in `[6.53819837104097, 6.53819837104217]`.

These are 0+1D single-plaquette results and serve only as a finite testbed/benchmark.

## 4. Deterministic verification and corruption controls

The verification program is pure Python 3 standard-library, deterministic, with exact rational arithmetic throughout (no network, no randomness, no author code). Final run: `63` checks passed, `0` failed, `27` deliberate corruptions rejected, `0` missed, runtime about `30` seconds. The corruptions cover dimension/rank/nullity/exponent/central-rank mutations, a kernel-vector truncation, a derivative-entry sign flip, minor perturbation, negative Gram minor, girth/multiplicity/leading-coefficient mutations, gap-series coefficient/sign/odd-term mutations, Sturm/bracket/tail-floor mutations, and nonpositive, inverted or swapped gap brackets.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
