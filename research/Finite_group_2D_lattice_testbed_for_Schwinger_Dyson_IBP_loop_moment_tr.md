# Finite-group 2D lattice testbed for Schwinger-Dyson/IBP loop-moment truncation

## Summary

We build and run an exact rational testbed for the loop-equation / Schwinger-Dyson / integration-by-parts (IBP) moment bootstrap in 2D Z_2 lattice gauge theory on small tori at coupling q = e^beta = 2. All computations use pure standard-library exact arithmetic (no floating point, no network or file reads) and are reproducible from `certificate.py` (`certificate.log`, 46 checks, 0 failures).

Three exact finite-model results are obtained:

1. **All link-IBP/Schwinger-Dyson identities hold exactly, and the full hierarchy is complete.** On the 2x2 torus (8 links, 4 plaquettes, 32 gauge-invariant loop observables) all 256 link-IBP identities hold exactly; on the 2x3 torus (12 links, 6 plaquettes, 128 loop observables) all 1536 identities hold exactly. The full IBP linear system has rank N-1 (31/32 and 127/128); adding the normalization E[1] = 1 raises the rank to N, so the complete IBP hierarchy uniquely fixes every loop expectation in these models.
2. **Finite-length truncation of loop data plus IBP/SD is non-identifiable.** On the 2x3 torus, imposing all 21 loop expectations of length <= 4 together with all 252 IBP/SD equations for test loops of length <= 4 leaves a 45-dimensional nullspace (through length 5 still 1-dimensional; closure requires length 6, rank 128/128). We construct an explicit rational gauge-invariant perturbation h with eps = 16/8177 such that the perturbed measure dmu' = dmu (1 + eps h) is strictly positive on all 4096 configurations, preserves normalization, reproduces all 21 length-<=4 loop expectations and all 252 truncated IBP equations exactly, yet changes a specific length-5 loop expectation from 0 to 16/8177. On the 2x2 torus the same truncation length 4 already closes (rank 32/32), so the closure order is finite-size dependent; an auxiliary modular-rank probe on the 2x4 torus reaches full rank 512 only at truncation length 10.
3. **Single-plaquette consistency check.** For the 0D single-plaquette SU(2) model, the Stein/IBP identity E[(4-t^2) f'(t)] = 3 E[t f(t)] holds at x = 0; the earlier five-moment positive atomic class measure nu matches W_1..W_5 and violates the identity first at f = t^5 with exact residual -4 (forcing m_6 = 5), and the nonzero-coupling identity E[(4-t^2)f'] = E[(3t - x(4-t^2))f] is verified as an exact formal power series through x^16 for f = t^0..t^4.

**Scope.** The main results are exact statements about Z_2 lattice gauge theory on 2x2 and 2x3 finite tori at fixed q = 2 (the 2x4 row is auxiliary modular evidence except its length-10 full-rank conclusion, which is exact over the rationals). Z_2 is an abelian finite group and the dimension is 2; this is a low-dimensional finite-group testbed, not actual 4D SU(2) Wilson lattice gauge theory. It neither proves nor refutes 4D SU(2) Wilson existence, mass gap, uniqueness, or continuum limits; those remain open. The full IBP hierarchy succeeds in the testbed; only its finite-length truncation fails.

## 1. Setup

Let Lambda = L x T be a 2D square torus with E = 2LT links and V = LT vertices. Link variables U_e lie in Z_2 = {+1,-1}; each plaquette p has sign chi_p(U) = product of U_e over its four links, and the exact Gibbs weight is

w(U) = q^{S(U)} / Z, S(U) = sum_p chi_p(U), q = e^beta = 2.

Gauge-invariant loop observables are characters chi_z(U) = product_{e in z} U_e indexed by closed mod-2 1-chains z (bitmasks; loop length |z| is the Hamming weight). On the connected torus the cycle space has dimension E - (V-1) = LT+1, so N = 2^{LT+1} loop characters: N = 32 (2x2), 128 (2x3), 512 (2x4). These characters are linearly independent and span the gauge-invariant function algebra. Exact expectations E[chi_z] are computed from the integer weight array by Walsh-Hadamard transform.

## 2. Exact Schwinger-Dyson / IBP identities

Uniform measure on link variables is invariant under the flip U_e -> U_e h (h = -1). For any function F, summing F(U^e) - F(U) over all configurations gives zero. With F(U) = f(U) w(U) and unconditioned weights q^{S(U)}, this yields

E_mu[ f(U^e) q^{S(U^e) - S(U)} ] = E_mu[ f(U) ].

Flipping one link flips the signs s_1, s_2 of its two incident plaquettes, so S(U^e) - S(U) = -2(s_1 + s_2) and at q = 2

q^{-2(s_1+s_2)} = ((17 - 15 s_1)/8)((17 - 15 s_2)/8).

Testing f = chi_z, multiplying by 64, and writing plaquette insertion as symmetric difference of chains gives the exact integer relation

c(289 E[chi_z] - 255 E[chi_{z^p1}] - 255 E[chi_{z^p2}] + 225 E[chi_{z^p1^p2}]) - 64 E[chi_z] = 0,

where c = (-1)^{[e in z]} and p1, p2 are the two plaquettes containing e. All rows hold exactly for the true Gibbs expectations. The full system has rank N-1 (31/32 on 2x2, 127/128 on 2x3); adding E[1] = 1 gives rank N, so the expectation functional is the unique solution.

## 3. Truncated bootstrap and explicit positive spurious measure

For cutoff ell >= 0, the truncated constraints consist of (i) data E[chi_z] = exact Gibbs value for all |z| <= ell, and (ii) all IBP rows for test loops |z| <= ell (rows can involve longer loops z^p). Exact ranks:

| Torus | N | full IBP rank | + normalization | truncation ranks by ell | closure ell |
|---|---:|---:|---:|---|---:|
| 2x2 | 32 | 31 | 32 | ell=0: 5, ell=2: 19, ell=4: 32 | 4 |
| 2x3 | 128 | 127 | 128 | ell=0: 10, ell=2: 34, ell=3: 54, ell=4: 83, ell=5: 127, ell=6: 128 | 6 |
| 2x4 (auxiliary modular) | 512 | - | - | ell=0: 13, ell=2: 57, ell=4: 220, ell=6: 485, ell=8: 511, ell=10: 512 | 10 |

For 2x3 at ell=4, the nullspace has dimension 45 and contains a vector delta with delta_0 = 0, delta_z = 0 for all |z| <= 4, annihilating all 252 truncated IBP rows, and delta_{z*} = 1 for the length-5 loop z* = 457. The Gram matrix M_{ij} = E_mu[chi_{z_i} chi_{z_j}] = E_mu[chi_{z_i^z_j}] is positive definite and invertible; solving M a = delta gives an explicit rational function h = sum_j a_j chi_{z_j} with E_mu[h chi_z] = delta_z for all 128 loops. With eps = 1/(2 max_U |h(U)|) = 16/8177 the perturbed measure dmu'(U) = dmu(U)(1 + eps h(U)) is strictly positive on all 4096 configurations, has total mass 1, reproduces all 21 loop expectations with |z| <= 4 and all 252 truncated IBP/SD equations exactly, and changes the length-5 loop z* from E_mu[chi_z*] = 0 to E_mu'[chi_z*] = 16/8177. On 2x3 at ell = 5 the nullspace is still 1-dimensional and changes longer loops. On 2x2 the cutoff ell = 4 already closes, showing the closure order grows with the torus.

Thus in a genuine solvable 2D lattice gauge model, local loop expectations plus all Schwinger-Dyson/IBP identities imposed through a fixed loop-length cutoff do not determine longer Wilson-loop expectations, while the complete hierarchy determines all of them.

## 4. Single-plaquette SU(2) consistency check

Section B of `certificate.py` rechecks the 0D single-plaquette SU(2) constants (confirming the companion single-plaquette analysis): the Haar Stein/IBP identity E[(4-t^2)f'(t)] = 3E[t f(t)] holds for f = t^0..t^10; the earlier positive atomic class measure nu matches W_1..W_5, differs at W_6 by +1/2, satisfies the identity for f = t^0..t^4, and has first violation at f = t^5 with exact residual 20 m_4 - 8 m_6 = -4, which forces m_6 = 5 (Haar) and excludes nu (m_6 = 11/2). At nonzero coupling x, writing Z(x) = I_1(2x)/x = sum_n x^{2n}/(n!(n+1)!), the identity E[(4-t^2)f'(t)] = E[(3t - x(4-t^2))f(t)] holds exactly as a formal power series through x^16 for f = t^0..t^4. These are 0D single-plaquette statements, not lattice or 4D theorems.

## 5. Scope and limitations

- The main theorem is about Z_2 lattice gauge theory on 2x2 and 2x3 finite tori at fixed rational coupling q = 2; Z_2 is abelian and the dimension is 2. It is not actual 4D SU(2) Wilson theory and makes no claim about existence, mass gap, uniqueness, or continuum limits of 4D SU(2) Wilson theory; those remain open.
- The failure demonstrated is a finite-truncation effect of the loop/Schwinger-Dyson/IBP moment bootstrap, not a failure of the complete hierarchy, which uniquely determines all loop expectations in these finite models.
- The 2x4 row is from an auxiliary modular-rank probe (rank modulo a large prime). Ranks at ell <= 8 are only lower bounds on the rational rank; only the length-10 full rank 512 is exact over the rationals (a nonzero mod-p maximal minor is a nonzero rational minor).
- The single-plaquette checks concern the 0D one-plaquette model at x = 0 and formal x > 0 power series, not 4D SU(2) Wilson loop expectations.

## 6. Files and reproducibility

- `certificate.py`: pure standard-library exact-arithmetic certificate (`fractions.Fraction`); deterministic; no file or network reads. Run `python3 certificate.py`; final line `SUMMARY PASS=46 FAIL=0` (also `certificate.log`).
- Auxiliary 2x4 modular probe: `probe24.py` / `probe24.log`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
