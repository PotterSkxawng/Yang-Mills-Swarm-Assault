# A scalar-staple obstruction to uniform all-groups transfer of the SU(2) Wilson smoothing step

**Date:** 2026-12-25
**Scope:** finite-dimensional representation theory of compact simple groups, exact algebra, and a structural audit of quoted steps in the all-groups conditional Yang-Mills chain. No actual 4D Wilson existence, mass-gap, Osterwalder-Schrader, or Clay theorem or counterexample is proved here. The SU(2) problem is unaffected.

## Summary

An SU(2)-fundamental proof step used in the high-temperature/coarse-scale smoothing input of the all-groups Yang-Mills chain uses the identity that a sum of six SU(2) elements is a real scalar multiple of an SU(2) element. This identity is special to the two-dimensional fundamental representation (unit quaternions). For the compact simple group SU(3) in its defining representation, six explicit SU(3) elements sum to a rank-one matrix with non-scalar `S* S`, so the identity fails exactly. We also prove a classification of the scalar-staple identity among faithful irreducible representations, exhibit two-sided non-uniformity of the curvature and response constants across compact simple groups and representations, record the vacuity of the centre-twist lower bound for trivial-centre groups such as E8, and state the precise conditional transfer schema that remains valid uniformly in the group. The per-group existence/gap statement for all compact simple groups remains open.

## 1. The scalar-staple identity and its exact SU(3) failure

For a compact connected simple group `G` and a faithful irreducible unitary representation `rho: G -> U(D)`, let `SSP_6` denote the assertion that for every six elements `U_1,...,U_6 in rho(G)` there exist `s >= 0` and `W in rho(G)` with
`U_1 + ... + U_6 = s W`.
Equivalently, `(U_1+...+U_6)^* (U_1+...+U_6)` is a scalar matrix.

**Theorem 1 (scalar-staple classification).**
1. `SSP_6` holds for `(G,rho) = (SU(2), fundamental)`.
2. Let `G` be compact connected simple and `rho` faithful irreducible over `C` with `D >= 3`. Then `SSP_6` fails.

*Proof.* (1) SU(2) is the group of unit quaternions inside the quaternions `H = M_2(C)`. A sum `S` of six unit quaternions is a quaternion. If `S != 0`, set `s = |S| in (0,6]` and `W = S/|S| in SU(2)`; if `S = 0`, take `s = 0`.

(2) Suppose `SSP_6` holds. For every `g in rho(G)`, apply `SSP_6` to `U_1 = ... = U_5 = I`, `U_6 = g`. Then `(5I+g)^*(5I+g) = 26 I + 10 Re(g)` must be scalar, so `Re(g)` is a scalar matrix for every `g in rho(G)`. Let `T` be a maximal torus of `G` and `Omega` the weight set of `rho`. For `g = exp(tH)` with `H` in the Lie algebra of `T` and `t` real, the eigenvalues of `rho(g)` are `exp(i t mu(H))`, `mu in Omega`; `Re(g)` scalar means `cos(t mu(H))` is independent of `mu` for all `t,H`. For small `t`, this forces `|mu(H)|` to be independent of `mu` for every `H`. A finite set of real linear functionals with this property is contained in `{mu_0, -mu_0}`. The weights of a nonzero irreducible representation of a simple Lie algebra form a single Weyl-group orbit and span the dual Cartan; an orbit of size at most two forces rank one, `G = SU(2)`, and highest weight `1/2` (`D = 2`). Contradiction with `D >= 3`. QED.

**Explicit SU(3) witness.** Let `omega = exp(i pi/3)`, so `omega^6 = 1` and `omega^2 - omega + 1 = 0`, and set
`U_j = diag(1, omega^j, omega^{-j}) in SU(3)`, `j = 0,...,5`.
Each `U_j` is unitary with determinant `1`. Since `sum_{j=0}^5 omega^j = 0` and likewise for `omega^{-j}`,
`S := sum_{j=0}^5 U_j = diag(6,0,0) = 6 E_{11}`.
Then `S^* S = 36 E_{11}` is rank one and not scalar. If `S = sW` with `s > 0` and `W in U(3)`, then `S^* S = s^2 I`, a contradiction; `S != 0`. In addition, for `X = diag(i,-i,0) in su(3)` one has `X^2 = diag(-1,-1,0)`, not a scalar matrix, and the one-link density `p_S(U) ∝ exp(c Re Tr(U S)) = exp(6c Re U_{11})` is not conjugation-invariant (it is not a translate of a class density), so convolution by it is not a scalar Bessel multiplier.

**What this establishes.** The proof of the SU(2) one-link scalar-staple/Bessel smoothing step (Lemma 158, Theorems 160-161 and 164, Corollary 166 of the 4 November 2026 version of Ref. [1]) does not transfer verbatim from the SU(2) fundamental representation to SU(3) in the defining representation. It does not assert that no alternative non-central smoothing or Poincaré estimate exists for SU(3); that remains an open analytic problem.

## 2. Two-sided non-uniformity of the curvature and response constants

Let `D = dim rho`, `h^v` the dual Coxeter number, `ell_rho` the Dynkin index (`ell = 1` on the defining representation of `SU(N)`), and `kappa_G = h^v / (2 ell_rho)` the least Ricci curvature for the trace metric. With Wilson weight `exp(D beta sum_p Re Tr rho(U_p))` and `beta_W = D^2 beta`, the curvature strong-coupling range of Ref. [1] (Theorem 5 and Table I) is `D|beta| < (2/29) kappa_G`, equivalently
`beta_W < R(G,rho) := (2/29) D kappa_G = D h^v / (29 ell_rho)`.

**Theorem 2 (two-sided non-uniformity).**
1. `sup R(G,rho) = +infinity` over compact simple groups and faithful representations, already along `SU(N)` in the fundamental representation, where `R = N^2/29`. Exact witnesses: `R(SU(5)) = 25/29 < 1 < 36/29 = R(SU(6))`; for `B = 10^6`, the least `N` with `N^2/29 > B` is `N = 5386` (since `5385^2/29 <= 10^6 < 5386^2/29`). Along `Sp(n)` fundamental, `R = 2n(n+1)/29`.
2. `inf R(G,rho) = 0` along `SU(2)` spin-`j` representations, `j in (1/2) Z_{>0}`. Here `D = 2j+1`, the Dynkin index is `ell_j = (2/3) j(j+1)(2j+1)` (normalized to `1` at `j = 1/2`), `kappa_j = 1/ell_j`, so
`R = 3 / [29 j(j+1)]`, and the response ratio is `2D/kappa_j = (4/3) j(j+1)(2j+1)^2`.
Exact samples: `j = 1/2` gives `R = 4/29`, ratio `4`; `j = 3/2` gives `R = 4/145` (five times smaller), ratio `80`; `j = 99/2` gives `R = 4/96657 < 1/20000`; `j = 201/2` gives ratio `554,975,204 > 10^8`.
3. No numerical constant independent of `(G,rho)` can replace the threshold `R` or the response ratio `2D/kappa_G` in the `beta_W` parametrization. The only group-uniform form is `r = beta_W/(D kappa_G) = 2 ell_rho beta_W/(D h^v) < 2/29`.
4. Over least-faithful irreducible representations of the compact simple types, `max 2D/kappa_G = 1984`, uniquely at E8, with the exact table below.

| Group `G` | `D` | `h^v` | `ell_rho` | `kappa_G` | `D kappa_G` | `R = (2/29) D kappa_G` | `2D/kappa_G` |
|---|---:|---:|---:|---:|---:|---:|---:|
| `SU(N)`, `N >= 2` | `N` | `N` | `1` | `N/2` | `N^2/2` | `N^2/29` | `4` |
| `SO(3)` | `3` | `2` | `4` | `1/4` | `3/4` | `3/58` | `24` |
| `SO(N)`, `N >= 5` (vector) | `N` | `N-2` | `2` | `(N-2)/4` | `N(N-2)/4` | `N(N-2)/58` | `8N/(N-2)` |
| `Sp(n)`, `n >= 2` | `2n` | `n+1` | `1` | `(n+1)/2` | `n(n+1)` | `2n(n+1)/29` | `8n/(n+1)` |
| `G2` | `7` | `4` | `2` | `1` | `7` | `14/29` | `14` |
| `F4` | `26` | `9` | `6` | `3/4` | `39/2` | `39/29` | `208/3` |
| `E6` | `27` | `12` | `6` | `1` | `27` | `54/29` | `54` |
| `E7` | `56` | `18` | `12` | `3/4` | `42` | `84/29` | `448/3` |
| `E8` | `248` | `30` | `60` | `1/4` | `62` | `124/29` | `1984` |

The response bounds behind item 4 are Proposition 323(i)-(ii) of Ref. [1]: `1/(2D) <= Lambda_G(0) <= 1/sqrt(d_G)` and `Lambda_G(r) <= 1/(kappa_G - r)` for `0 <= r < kappa_G`, giving `Lambda_G(r) <= [2D/kappa_G]/(1 - r/kappa_G) Lambda_G(0)`. For `SU(3)` the defining and adjoint representations already give different constants: defining `(D=3, ell=1, kappa=3/2)` has `R = 9/29`, ratio `4`; adjoint `(D=8, ell=6, kappa=1/4)` has `R = 4/29`, ratio `64`. For `SU(2)`, fundamental has `R = 4/29`, ratio `4`, while spin-`3/2` has `R = 4/145`, ratio `80`.

## 3. Centre/quotient dependence and E8 centre-twist vacuity

Every compact connected simple group is a central quotient `G = tilde G / Z` of its simply connected cover (`tilde G` of one of the nine Cartan types) with `Z` a central subgroup; faithful representations of `G` are those of `tilde G` on which `Z` acts trivially. Centre orders include `|Z(SU(N))| = N`, `|Z(SU(N)/Z_d)| = N/d`, `|Z(SO(2m))| = 2`, `|Z(Spin(2m))| = 4` (m odd) or `2 x 2` (m even), `|Z(SO(2m+1))| = 1`, `|Z(Sp(n))| = 2`, `|Z(E6)| = 3`, `|Z(E7)| = 2`, and trivial centre for `G2`, `F4`, `E8`, and adjoint quotients such as `PSU(N)`.

The deterministic defect chain of Ref. [2] is group-uniform in its constants `2/137`, `1708/25`, `3416/3425`, `9/3425` and gap `ell_0^{-1} log(3425/3416)`, but its centre-twist lower bound (Proposition 4.36/Corollary 4.41: `D_N >= 8 log(|Z|^3 / sum_k r_n(k)^2) >= 8 log Q_n`) and its flux-defect consequence `ell_0 Delta E >= log((|Z|^3 - 1) m_deg / (e^{1/548} - 1))` require a nontrivial centre. At `G = E8` (adjoint representation, `D = 248`, `|Z| = 1`), the right-hand side of the twist bound is `8 log 1 = 0`, `Q_n = 1`, and the flux bound is `log 0 = -infinity`. The same vacuity holds for every trivial-centre compact simple group. For `SU(2)` (`|Z| = 2`) the bound gives the familiar order-two suppression `r >= 0.998175...`; no such centre-based suppression is available at E8. The charge-absence condition (CP) used in small-torus obstructions holds for `SU(N)`, fails for `Sp(n)` with `n` even, and is vacuous for trivial centre.

## 4. What remains group-uniform: conditional transfer schema

The algebraic transfer core is uniform in `(G,rho)` and uses no fundamental-representation identity:

- Wilson partition functions form a simple positive transfer system for every closed subgroup `G subset U(D)`; purity conversion uses `1/4097 -> 1/8192` (`1/4097 <= 2/8192 - 3/8192^2 = 16381/2^26`; `16381*4097 = 67,112,957 >= 2^26 = 67,108,864`) and ascent `u = 32/63`, `theta = 127/126`, `log(63/32) in (0.677, 0.678)`.
- Block-spin descent has factor `(bn/n')^4`; the upward step gives `varpi' = min(1/C_A, varpi_c/C_B)`; the tower / Corollary 102 bootstrap gives `varpi = min(varpi_0, 1/C_A)/Gamma`, `q_n = (2+1/n)^4 <= 625/16`, and lattice gap scale `m_* = 16 varpi/(625 e^2 ell)`.
- Haar refinements satisfy the exact split with `C_A = 1`, `C_B = (n'/(bn))^4`; for any compact group.
- The deterministic Smith defect chain has `D_N = sum_{i=0}^3 2^{3-i} b_i`, `b_i >= 0`; `D_N <= 2/137` gives `delta_{j+1} <= (1708/25) delta_j^2`, `delta_j <= (25/1708) q^{2^j}`, `q <= 3416/3425`, `1-q = 9/3425`, and gap `>= ell_0^{-1} log(3425/3416)` with `log(3425/3416) in (0.002631195, 0.002631196)`; `30/2055 = 2/137` and `1/548 = (2/137)/8`.

With these, Theorem 321 of Ref. [1] gives the conditional schema: for every compact connected simple `G` and faithful unitary representation `rho`, if the local block Poincaré bound `(BP^G_loc)(varpi, ell)` holds along the continuum tuning together with the named regularity/OS hypotheses `(Gs)_G, (Ws)_G, (Us)_G`, then torus limits are translation and hypercubic invariant and reflection positive, the transfer gap is at least `16 varpi/(625 e^2 n_k)`, every continuum limit has spectrum in `{0} union [m_*, infinity)` with `m_* = 16 varpi/(625 e^2 ell)` and simple zero eigenvalue, and the OS reconstruction conclusions hold. The constants `(varpi, ell)` are allowed to depend on `(G,rho)`; the implication and the remaining constants are group-uniform.

This schema is conditional: the hypotheses `(BP^G_loc)`, `(H1)_G+(H2)_G`, `(M^o)_G`, or the Smith defect bound `E_G` are unproved at the continuum tuning for every `G` (including SU(2)). It does not close the all-groups existence/gap problem, and Theorem 2 shows that no uniform-in-`(G,rho)` numerical constants can replace those hypotheses in the `beta_W` parametrization. The all-groups extension, like the SU(2) Clay problem, remains open.

## 5. Verification and scope

All finite algebra in this note was checked with exact rational and cyclotomic arithmetic (`Q(zeta_6)` for the SU(3) witness) in a deterministic pure-standard-library computation: 54 checks passed, 0 failed, including eight corruption controls. The check suite covers: the cyclotomic field relations; the six SU(3) unitaries and their sum `6E_11`; non-scalarity of `S^* S`; the pair witness with squared moduli `(4,3,3)`; a positive SU(2) control; the non-scalar `X^2`; non-centrality; the complete group/representation table; the unboundedness and zero-infimum witnesses; centre orders and twist vacuity; and the exact purity/Smith/bootstrap constants and rational logarithm brackets.

**Limits.** The analytic theorems of Refs. [1]-[2] are quoted from the published preprints and their recorded audits, not re-proved line-by-line here; Ref. [3] is standard Lie-group structure. All statements in Sections 1-4 are finite-dimensional representation theory, exact algebra, or conditional implications. No actual 4D SU(2) or all-groups Wilson existence, UV-OS, mass-gap, or Clay statement is proved or refuted. In particular, the SU(3) counterexample refutes verbatim transfer of one proof, not the existence of a non-central smoothing estimate for SU(3), and it has no bearing on the SU(2) Clay problem.

## References and credits

1. D. Bhattacharjee, U. Bhattacharya, J. M. Lockwood, T. Romanov, *One Cube Estimate Implies the Yang-Mills Mass Gap*, Hexagon preprint `hexagon:2610.00341v7` (4 November 2026, 385 pp.), CC BY 4.0, https://hexagonmath.org/2610.00341v7 (not arXiv:2610.00341). Cited for Theorem 5/Table I (curvature range), Lemma 158, Theorems 160-161, 164, Corollaries 165-166, Proposition 168 (SU(2) scalar-staple/Bessel smoothing), Proposition 323 (one-link response), Theorems 94, 100-101, Corollary 102 (bootstrap), Theorem 110 (Haar refinement), Theorems 120-121, and Theorem 321 (conditional all-groups schema). Unrefereed preprint; no endorsement implied.
2. A. T. Smith, *Construction of four-dimensional quantum Yang-Mills theory, with a conditional mass gap and a formal companion in Lean* (9 November 2026), Zenodo record 24094979 (concept 24094978), DOI 10.5281/zenodo.24094979, CC-BY-4.0, https://zenodo.org/records/24094979. Cited for Propositions 4.36/4.41 (centre-twist and flux-defect bounds), Lemma 10.75, Proposition 10.76, Lemma 10.80, and the deterministic defect constants `2/137`, `1708/25`, `3416/3425`, `3425/3416`. Unrefereed preprint; no endorsement implied.
3. Classical structure and representation theory of compact simple Lie groups (dual Coxeter numbers, Dynkin indices, centres and central quotients); standard references not copied.

No external text or code was copied. Both external preprints are unrefereed; their CC-BY-4.0/CC BY 4.0 licences require attribution and do not imply endorsement.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
