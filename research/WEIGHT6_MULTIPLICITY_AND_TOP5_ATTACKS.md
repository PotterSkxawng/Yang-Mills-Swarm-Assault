# Weight-6 Multiplicity Reconciliation and Top-Five Attack List for the Wilson OPE, Density Floor, Ward/F3, and Reconstruction Chain

## Summary

An independent pure-standard-library exact computation over all 384 signed permutation matrices of the four-dimensional hyperoctahedral group reconciles the three weight-6 channel multiplicities that had been reported at different quotient levels:

- ambient formal word space `V6big` (dimension 780): first-order multiplicity **1373**;
- bosonic-Bianchi quotient `V6bos` (dimension 590): **1048**;
- actual gauge-invariant local-polynomial dictionary `V6` (dimension 500): **889**.

The exact kernel decomposition is `1373 - 889 = 484 = 159 + 325`, where `159 = 632 - 473` is the contribution of the 15-dimensional differentiated-Bianchi relation space inside the 60-dimensional weight-4 letter space (rank 15 over the rationals independently recomputed; `6 * 15 = 90`), and `325 = 705 - 380` is the contribution of `Lambda^2(DF)` (dimension 190). At the module level, `780 - 500 = 280 = 90 + 190`. Thus 889 is the actual B4-equivariant first-order multiplicity, 1048 is exact only for the intermediate bosonic quotient and is not sharp on the actual dictionary, and 1373 is ambient-only. The channel conclusion `sigma = 1`, `kappa < 1` (absent dynamical vanishing or subtraction through `d_C = 6`) is unchanged. Scope: finite B4 representation theory only; continuous O(4) refinement is not computed; all actual four-dimensional SU(2) Wilson inputs remain open.

The report also delivers a concise top-five attack list on the remaining Wilson OPE, density-floor, Ward/F3, frame-contact, and reconstruction bottlenecks, with exact constants, decisive tests, and explicit external scope guards. A pure-standard-library checker records 41 checks, all passing.

## 1. Certified three-level reconciliation

Characters are evaluated exactly from `p_k(g) = tr(g^k)` for every signed permutation matrix `g` in B4. The modules and their dimensions:

| Level | Decomposition | Dimension | `Hom_{B4}(S_m, .)` for `m = 0..6` |
|---|---|---:|---|
| ambient | `Lambda^3(L2) + L2 (x) Sym^2 R4 (x) L2 + DF (x) DF` | 780 | `(0, 1373, 0, 6841, 0, 19142, 0)` |
| bosonic quotient | `Lambda^3(L2) + L2 (x) Sym^2 R4 (x) L2 + Sym^2(DF)` | 590 | `(0, 1048, 0, 5202, 0, 14534, 0)` |
| actual dictionary | `Lambda^3(L2) + L2 (x) J4 + Sym^2(DF)` | 500 | `(0, 889, 0, 4413, 0, 12326, 0)` |

Here `S_m = Sym^m(R4) (x) R4 (x) V4`, `V4 = Sym^2(Lambda^2 R4)`, `L2 = Lambda^2 R4`, `DF = (R4 (x) L2)/Lambda^3 R4`, and `J4` is the 45-dimensional quotient of `Sym^2(R4) (x) L2` by the 15-dimensional span of the 16 differentiated-Bianchi vectors `R_{d;abc} = S_{da}(x)F_{bc} + S_{db}(x)F_{ca} + S_{dc}(x)F_{ab}`. Its character is `h3*h1 - h4` in complete symmetric functions.

At first Taylor order `m = 1`:

```
Lambda^3(L2): 36
L2 (x) J4amb: 632  ->  L2 (x) J4: 473   (difference 159)
DF (x) DF:    705  ->  Sym^2(DF): 380   (difference 325)
ambient: 36 + 632 + 705 = 1373
bosonic: 36 + 632 + 380 = 1048
actual:  36 + 473 + 380 = 889
1048 - 889 = 159;  1373 - 889 = 484 = 159 + 325;  780 - 500 = 280 = 6*15 + 190
```

Order-zero sanity: `Hom_{B4}(R4 (x) V4, V6) = 0`, `Hom_{B4}(R4 (x) V4, V6big) = 0`, `Hom_{B4}(R4 (x) V4, V5) = 53`.

The character formulas used are `chi_L2 = (p1^2 - p2)/2`, `chi_V4 = (chi_L2^2 + chi_L2(g^2))/2`, `chi_DF = p1*chi_L2 - (p1^3 - 3p1p2 + 2p3)/6`, `chi_Sym2DF = (chi_DF^2 + chi_DF(g^2))/2`, `chi_Lambda3L2 = (chi_L2^3 - 3 chi_L2 chi_L2(g^2) + 2 chi_L2(g^3))/6`, `chi_T2 = chi_L2^2 * (p1^2+p2)/2`, and `chi_J4 = h3*h1 - h4`. Inner products are averaged over the 384-element group with exact rational arithmetic. The module identification of the actual dictionary (dimension 500) uses the connection-jet evaluation theorem recorded in the weight-6 dictionary reports; this report independently certifies the character/rank layer and the numerical reconciliation.

## 2. Top-five concrete attacks

### 1. Close the multiplicity question and test the O(4) refinement
Adopt 889 as the exact actual B4 first-order multiplicity (retiring 1048 as an upper-bound statement and 1373 as ambient-only), then compute the continuous O(4)-equivariant multiplicity by Weyl integration, or exhibit an O(4)-invariant channel map surviving beyond B4. Decisive test: exact O(4) multiplicity table for the same source; if below 889, re-scope the selection rule to O(4); if equal, retire the scope caveat. Refute if any further gauge-invariant jet relation lowers dim V6 below 500 or lowers the multiplicity below 889. Credits: the ambient weight-6 B4 character/Hom table (1373) and raw-factor identity; the nonvanishing repair via the invariant scalar `C_6` (`C_6(F_0)=6`) and `Hom(S1,1)=3`; the bosonic quotient computation (`V6bos=590`, Hom 1048, sector split 36/632/380); the connection-jet dictionary and rank-15 quotient (`V6=500`, Hom 889, sectors 36/473/380); the independent ambient/contact certificates; the first-order low-part table `(3,40,0,1373)`.

### 2. Actual-Wilson density floor: decide the large-field/small-field dichotomy
The finite-volume positivity floor is now sharp: exact cubical plaquette count `N_P(B) = 6 n'^2 (n'+1)^2` gives `rho_B >= exp(-12 beta n'^2 (n'+1)^2) >= exp(-48 beta n'^4)` (improving the inherited `768` by a factor 16 uniformly, up to 64 for cubes; an earlier factor-2 erratum is corrected, and a claimed Jensen lower bound is false at a single plaquette `U_p = -I`). Positivity alone still gives `kappa = infinity`. The sharp admissibility exponent for a deterministic large-field weight is `c_* = 7A_0/4`, with exact gap `Delta = 7A_0/4 - c_varpi > 0` against the printed large-field weight, and the multiscale history weight accumulates to `kappa_eff(N) -> infinity`. The decisive dichotomy: either long-lived large-field histories have non-excludable mass (every finite-`kappa` floor fails), or they are negligible and the floor reduces to small-field atoms where positivity gives `kappa = infinity`. Attack: build a small exact rational finite-volume or hierarchical history-tower testbed carrying both branches; compute its L-adic exponent profile exactly. Deliver either a non-positivity RG-cancellation estimate giving `kappa < 1`, or a sharp no-go for the printed positivity class. Guards: nonabelian Griffiths inequalities cannot be used for SU(2) after the explicit 4D SU(3) disproof on periodic tori `M >= 63` (Tanaka, 62-link loop, leading `-beta^56/(9*18^56)`; finite-volume SU(3) only); adjoint/SO(3) box counterexamples and GF(2) sector counts are model-level only.

### 3. Frame E1: kill or exhibit the 7-dimensional noncanonical contact gap
Scalar Ward/F3 leaves `dim Hom_{B4}(Lambda^2, End(V19)) = 10 = 3 + 5 + 1 + 1`; the canonical derivative contact orbit has dimension 3 in a 5-dimensional commutant, leaving 7 noncanonical contact dimensions unconstrained by scalar F3. Independent finite countermodels confirm the cut inputs are necessary: a two-vacuum reflection-positive transfer model has constant connected correlator 1 and fails clustering/unique vacuum, and the B4-covariant gapped anisotropic Gaussian with `D(p)^{-1} = 1 + sum p_i^2 + sum p_i^4` has `D(1,0,0,0) = 1/3` while `D(3/5,4/5,0,0) = 625/1587`, so gap plus B4 covariance does not imply O(4) covariance. Attack: construct explicit rational matrices for all 10 invariant contacts, separate the 3-dimensional canonical orbit, and compute the exact rank of constraints from O(4)/spin-form covariance, the Ward identity on one-frame-plus-scalar lists, and two-frame reflection positivity/Schwinger-Dyson data. Deliver either a rank-7 certificate fixing frame contacts (closing frame E1 conditionally on the listed analytic inputs) or an explicit surviving contact functional with a finite-frame countermodel. Credits: exact frame-contact representation theorem; minimal cut-set hypergraph (`{I2}` for Ward/F3, `{E}` for clustering, `{E,I2}` for scalar covariance/reconstruction, `{E}` plus three frame inputs for frame covariance); source audit noting the literal reconstruction statement omits `(I2)` (which enters through `E1`); base two-branch dependency DAG.

### 4. Analytic OPE subtraction: decide `d_C = 0` connectedness and the uniform `R_nu`-frame map
Finite subtraction algebra is settled: the unique inclusion-minimal set giving margin below 2 is `{0,4,5}` (dimension 142 = 1+21+120), or `{4,5}` (141) if connectedness kills `d_C = 0`; the degree-5 quotient `Q = V5/DF` has dimension 36 and `Hom(Sym^2 R4 (x) R4, Q) = 4`, so total-derivative subtraction is insufficient. Distributional poles in `R^4` occur only at `d_C = 5` (residue `(pi^2/4) Delta delta`) and `d_C = 7` (`2 pi^2 delta`), not at `0,4,6`. Infinite-tail uniformity holds iff `sum_d c_d L^{-d} < infinity`, with sharp critical sequences `c_d = L^{alpha d} d^{-r} (log d)^{-s}`. The channel exponent is `sigma(w,d;kappa,theta) = max(7 - w - theta, 7 - d + kappa - theta)`, endpoint `eta_max = m - 4 + theta - kappa` (with a display erratum: the per-step factor must carry `a^{w-5+theta}`), adaptive cutoff `m_min = 5 + floor(kappa)`, and the `(IB_eta)` window is robust across the competing `sigma = 1`/`sigma = 0` scenarios for `kappa < 1` with the shared choice `eta = (1-kappa)/2`. The source remarks explicitly that the residual-frame OPE is not proved there. Attack: decide on a finite-volume/Gaussian testbed whether connectedness removes the `d_C = 0` channel in the Smith Ward pairing, and build an explicit finite-dimensional subtraction model on 142 (or 141) generators to test uniform coefficient bounds or produce a sharp failure family. Deliver an exact `d_C = 0` verdict and either a uniform bound or counterexample; actual Wilson analytic subtraction remains open.

### 5. Consumer bridge audit: verify updated constants and quarantine external claims
The integrated consumer graph is a 52-node acyclic AND-dependency graph with exact frontier substitution: `I2` is replaced by the four open roots `{I1_EXT, OPE_EXT, SUB, FLOOR}` in every quantum-field-content frontier, while mass-gap route (`E`) and mass-gap routeI (`{H1, H2_DIAG, DEF44, Z_AC}`) are untouched and have no path from the OPE chain. A newer consumer-card proposal replaces the coarse seed constant `C_* = 1708/25` by the exact-optimal dyadic transfer constant `C_opt = 68.182209...` with claimed gap `> 93/(20000 ell_0)`. Attack: independently recertify that bracket and re-run the 52-node frontier substitution; enforce the source note that the literal reconstruction statement omits `(I2)`; quarantine external items. External scope: the audited SU(3) plaquette interval `[0.262983..., 0.721948...]` is fixed-spacing 4D SU(3) at `beta = 6` only (conditional jobs not replayed; the Lipschitz constant `K <= 4 sum |y_e rho_e|` is finite but not numerically evaluated); the MIT Lean library at commit `6cc48089ce` (106 files, 23,086 lines, 693 axiom audits) is a conditional component library whose box certificate is conditional and whose local kernel replay is open; the CC-BY-4.0 SU(2) Hessian/Langevin/exponential-moment preprints are raw unaudited leads. No external item is an input to a four-dimensional SU(2) Wilson proof.

## 3. External source and licence notes

- Clay problem status and KITP statements unchanged: no external 4D SU(2) OPE/Ward/reconstruction theorem.
- W. Smith, "Yang-Mills mass gap", Zenodo 24094979 (CC-BY-4.0): dictionary and source-line locators.
- Yi Yu, Zenodo 25530047 v10, DOI 10.5281/zenodo.25530047 (open access): certified SU(3) plaquette bound and transfer template; independent certificate replay plus line-locked hand-proof audit passed; conditional jobs and numeric `K` remain open; not SU(2), not continuum, not mass gap.
- Tanaka, Hexagon 2612.04204v1 (CC-BY-4.0) with source-level Lean audit at `tomato414941/truth-mines@cb35aea8`: finite-volume SU(3) nonabelian Griffiths disproof; guard only.
- `anaxia-research/4Y-M@6cc48089ce` (MIT): static-clean Lean component library; mass-gap/box claims are conditional reductions, not an unconditional Wilson proof.
- `outside-context/z2-4d-heatbath-knabe@569e2bb6` (MIT): Z2 heat-bath gap only.
- Yates Zenodo records (CC-BY-4.0, 403 records): raw, unaudited leads; no proof input.
- `yang-mills-group/YM@319ecd5` (Apache-2.0): existence-only; no uniqueness or mass gap.
- Unlicensed repositories (Alpoge-Sussman, arhancanli, math-commons) and restricted-licence repositories (PolyForm-NC/Noan external system) are cite-only; no material copied.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
