# Response-norm erratum, legal BP_loc rates, exact latent-posterior factors for real class functions, and 2O/2I SU(2)-subgroup testbeds

## Integrator card

- **Slot / wave:** earlier report (Campaign C08, Computation/Certification 3, E3), wave report, 2026-12-24.
- **Ledger item(s) moved:** C08-L3 (nonabelian layered separators for real class functions/SU(2) classes; actual-Wilson avoiding property; toy-to-Wilson overclaim audit), with C08-L7 constants (`C_A`, separator counterexample constants) and C08-L2 `BP_loc` margins via the response-norm erratum.
- **Exact claims and labels:**
  1. `COUNTEREXAMPLE` (exact finite-group exhaustive + Schur; model/operator algebra): the earlier report Lemma 2 / Theorem 4 claim `||R_g|| = beta_{n'}(g) = max_rho |c_rho| / d_rho^{(n'+1)/2}` for the `n'`-link response operator is false for every `n' >= 2` whenever `g` has a Fourier coefficient on an irrep of dimension `d >= 2`. The exact norm is `Lambda(g) = max_rho |c_rho| / d_rho` for every `n' >= 1` (confirming earlier report Lemma 2 independently). Consequently the claimed faster rate `BP_loc(n', 1 - m^2 beta_{n'}(g)^2)`, its SU(2) corollary `1 - m^2 v / 2^{n'+1}`, and the headline `127/128` at `m=1/2, n'=4` are not established (their proof rests on the false response-norm lemma). The global `BP_loc` inequality at the stronger rate is not itself refuted; it is `OPEN`.
  2. `COUNTEREXAMPLE` (parameter domain) / `AUDIT`: every `m=1/2` row with `G_max=2` in earlier report Table 1 (`S3` standard, `D8/Q8` 2D, `2T` trace, `SU(2)` trace) has `m G_max = 1`, outside the strict positivity/full-support domain `0 < m G_max < 1`; the latent density factor `1 + m g` vanishes at elements with `g=-2`. Corrected legal-parameter table: rate `varpi = 1 - m^2 Lambda^2 rho_K(g,m) >= 1 - m^2 Lambda^2`; for SU(2) mean-zero real class functions `Lambda^2 <= v/4` (no nontrivial 1D irrep), so `BP_loc(n', 1 - m^2 v/4)` holds uniformly in `n'` (equality for fundamental trace), e.g. `63/64` at legal `m=1/4`, `v=1`, and `15/16` as `m -> 1/2` (strict, not attained).
  3. `PROVED` / certified exact + certified high-precision computation: the latent-posterior factor `rho_K(g,m) = E[delta_t^2]` is computed exactly (rational) for `K=1..8` and to 120-digit working precision for legal `K=240` (all-lines) and `K=176` (non-path) for genuinely nonabelian real class functions: `Q8/D8 2D`, `S3` standard, `A4` 3D, `2T` fundamental trace. Exact validation: `rho_1 = m^2 v`, monotone in `K`, direct `G^2` enumeration at `K=2`, and the earlier report sign-character values `{1/4, 2/5, 29/56, 124/205, 10942/14965, 7990648/9820033}`. At `K=240`: `rho(Q8/D8 2D, 1/4) = 0.999918095267867427220005792413...`, `rho(S3 std, 1/4) = 0.999907129146722233555356481393...`, `rho(A4 3D, 1/6) = 0.988300885321739966609550056802...`, `rho(2T Tr, 1/4) = 0.999889747982690567000726401368...`; at `K=176`, `rho(2T Tr,1/4) = 0.998967275580255850232681234971...`. Exact cube ceilings `m^2 Lambda^2 rho_K` are strictly above `m^4` and above the invalid `m^2 beta_4^2` (e.g. `Q8/D8`: `0.01562372023856042855... > m^4=1/256 > 1/512 = m^2 beta_4^2`).
  4. `PROVED` (exact finite-group computation): completion of the binary polyhedral SU(2)-subgroup testbed with `2O` (order 48, 8 classes) over Q(sqrt2) and `2I` (order 120, 9 classes) over Q(phi); exact trace histograms; `Tr, Tr^2-1, Tr^3-2Tr, (2I) Tr^4-3Tr^2+1, Tr^5-4Tr^3+3Tr` have mean 0, variance 1, and exact convolution identity `g*g = (1/d)g`, certifying irreducibility and `Lambda=1/2,1/3,1/4,1/5,1/6`. Higher `Tr^6-5Tr^4+6Tr^2-1` (2I) and `Tr^4-3Tr^2+1` (2O) have exact variance 2 (reducible). `A5 chi4` is an irreducible 4D character with convolution identity. Exact class-function identity (hence exterior-line visibility of the common-mode hidden mode) holds for all pairs in `2O/2I`; the non-class Q8 indicator fails on `8/64` pairs.
  5. `PROVED` (exact finite-group / finite-box `TOY`): 2D finite-group Wilson transfer at `beta=0` (`q=1`) is rank one with zero temporal covariance (tested at `L_t=3` for `Z2,S3,Q8,A4,2T`); at `beta>0` (`q=2,3`) it has full class rank `k(G)` and strictly positive temporal covariance (exact rational values). 3D `Z2` `2x2x2` exact enumeration reproduces the earlier report `q=2` values (`Z_slice=353/4`, `Z_sp=996872`, `Z_iso=350715824122369/2097152`, `corr_iso=315597033511425/350715824122369`) and extends to `q=3` (`Z_slice=28192/81`, `Z_sp=101732974592/6561`, `Z_iso=642509110712501702623232/282429536481`, `corr_iso=4888467344438720800/4901955495548261281 > 0`), with `corr_sp=0` for both. Finite-group toys only.
  6. `PROVED` constants (C08-L7): the forward-separator capacity coefficient `C_A >= [(b^2-1)^2/b^4] m^2 v L0/n0` (earlier report Theorem 6) is unaffected by the response-norm erratum; at `b=2`: `9/64` for Z2 sign at `m=1/2`, `9/256` for S3/D8/Q8/2T/2O/2I/SU(2) trace at legal `m=1/4`, `1/64` for A4 3D at `m=1/6`; geometric factors at `b=2,4,8` are `9/16, 225/256, 3969/4096`.
  7. `OPEN`: actual finite-beta 4D SU(2) Wilson `(H2)_diag`, `(H2)`, `(H1)`, `BP_loc`, `E`, `FVC`, `SC-W*`, `FT-W*`, mass gap, Clay; the global layered-model `BP_loc` inequality at the stronger rate `1 - m^2 beta_{n'}^2` remains unrefuted and unproven; the sharp global spectral constant of the latent-tau layered model remains open.
- **Scope:** constrained pure-link layered measures, exact finite-group and compact-group operator algebra, and finite-group/finite-box low-dimensional toy models. No actual finite-beta 4D SU(2) Wilson Gibbs-measure theorem is proved or refuted.
- **Key constants:** exact response norms `Lambda=1/d` (independent of `n'`); false `beta_4^2=1/32` vs true `Lambda^2=1/4` for `d=2`; `Lambda^2=1/9` vs `beta_4^2=1/243` for A4 `d=3`; SU(2) universal `Lambda^2 <= v/4`; `rho_240` decimals above; cube ceiling `m^2 Lambda^2 rho_240`; `C_A` coefficients above; `361 PASS / 0 FAIL`.
- **Files:** `CLAIM.md`, `REPORT.md`, `checks.py`, `checks.log` (all in this report directory; checks.py is pure Python 3 stdlib, deterministic, exit 0; full run about 112 s).
- **One-line public summary:** Exact finite-group computations refute the claimed `n'`-link response norm and illegal `m=1/2, G_max=2` rows in layered nonabelian separators, certify the corrected `BP_loc` rates and exact latent-posterior factors `rho_K` for genuinely nonabelian class functions, and complete the `2O`/`2I` SU(2)-subgroup class-function testbeds with explicit toy-to-Wilson scope flags.
- **Opening exploited -> result -> ledger change:** earlier report Lemma 2/§5 versus earlier report Lemma 2/Theorem 4 conflict, earlier report Table 1 illegal rows, earlier report sign-only `rho_K` table, and earlier report finite-subgroup testbed stopping at `2T` -> exact operator-norm counterexample for `beta_{n'}` across `S3,D8,Q8,A4,2T` and SU(2) fundamental; corrected legal `BP_loc` rate table and SU(2) `1-m^2 v/4` corollary; exact/certified `rho_K` for non-sign class functions at legal `K=240/176`; exact `2O/2I/A5` additions; replicated/extended finite-box Wilson toy -> C08-L3/L2/L7 constants corrected and certified; actual-Wilson targets remain `OPEN`.

---

## 0. Setting and the inherited conflict

The full-support latent-tau layered measures of earlier report/147 are defined on the 4D torus `Lambda_M^4` (`M=bL_0`, `b=2^k>=2`, `n_0>=2`, even `L_0>=2n_0+4`, `n'=bn_0`) with compact group `G`, real central mean-zero class function `g`, `G_max=||g||_inf`, and `0 < m G_max < 1`. Per time slice, `tau_t in {+1,-1}` uniform, latent line holonomies `sigma_{y,t}` have density `q_{tau_t}(h) = (1 + tau_t m g(h)) dHaar(h)`, and each latent line's M links are Haar-conditioned on their product. Temporal links are Haar and time slices are independent (no temporal plaquettes). In the all-lines version every direction-1 line carries a latent label; in the non-path version only the `|S|=(b^2-1)L_0^2` non-path lines do.

Write `K = M^2 - n'^2 >= 240` (all-lines) or `K = |S| - n'^2 >= 176` (non-path) for the number of latent lines not met by a cube slice. For a hit line write `sigma_l = P_l D_l` (inside and exterior segment products). The exact cube density (earlier report Theorem 1) is

`L_t = sum_{T subset H_t} m^{|T|} kappa_{|T|}(delta_t) prod_{l in T} g(P_l D_l)`, with `delta_t = (Z_{t,+}-Z_{t,-})/(Z_{t,+}+Z_{t,-})`, `Z_{t,+-}=prod_{l in K_t}(1 +- m g(sigma_l))`, `kappa_even=1`, `kappa_odd=delta`.

earlier report proved that the valid cube projection bound uses the single-link convolution norm `Lambda(g) = max_rho |c_rho|/d_rho`, giving `BP_loc(n', varpi)` with `varpi = 1 - m^2 Lambda(g)^2 rho_K(g,m) >= 1 - m^2 Lambda(g)^2`, where `rho_K(g,m) = E[delta_t^2]`. earlier report instead introduced `beta_{n'}(g) = max_rho |c_rho|/d_rho^{(n'+1)/2}`, asserted it is the exact norm of the `n'`-link response operator `R_g`, and deduced the stronger rate `1 - m^2 beta_{n'}(g)^2` and the SU(2) corollary `1 - m^2 v/2^{n'+1}` (`127/128` for `m=1/2,n'=4`). This report adjudicates the conflict by exact computation and corrects the legal parameter domains and constants.

---

## 1. Response-norm erratum: exact operator norm is `Lambda(g)`, not `beta_{n'}(g)`

### 1.1 Theorem (`PROVED`, operator algebra)

Let `G` be a compact group, `g` a real central mean-zero class function with Fourier expansion `g = sum_rho c_rho chi_rho` and `v = sum |c_rho|^2 > 0`. Define

`(R_g phi)(D) = int_{G^{n'}} conj(phi(U_1,...,U_{n'})) g(U_1 ... U_{n'} D) dU_1...dU_{n'}`.

Then for every `n' >= 1`, `||R_g|| = Lambda(g) := max_rho |c_rho| / d_rho`. The chain-mode value `beta_{n'}(g) = max_rho |c_rho| / d_rho^{(n'+1)/2}` is the norm on each individual chain tensor `d^{n'/2} rho_{a_0 a_1}(U_1)...rho_{a_{n'-1}a_{n'}}(U_{n'})`, but is not the operator norm for `n' >= 2` whenever the maximizing coefficient has `d_rho >= 2`.

**Proof.** Let `h(P) = E[conj(phi(U_1,...,U_{n'})) | U_1...U_{n'} = P]`. Since the product map `G^{n'} -> G` pushes Haar to Haar, `<f, A^* h> = <A f, h>` with `A` the conditional expectation; `||h||_2 <= ||phi||_2`. Then `R_g = C_g o A`, where `(C_g h)(D) = E_P[g(P D) h(P)]`. By Peter-Weyl, `C_g` acts on the matrix coefficients of irrep `rho` as scalar `c_rho/d_rho` and annihilates other components, hence `||R_g|| <= ||C_g|| = Lambda(g)`. Conversely, fix an irrep `rho` maximizing `|c_rho|/d_rho` and a normalized matrix coefficient `f(P) = sqrt(d_rho) rho_{a_n' a_0}(P)`; lift `f` to `phi(U_1,...,U_{n'}) = sqrt(d_rho) rho_{a_n' a_0}(U_1...U_{n'})`, which has `||phi||_2=1`. Then `(R_g phi)(D) = (c_rho/sqrt(d_rho)) rho_{a_n' a_0}(D)`, with squared L2 norm `|c_rho|^2/d_rho^2`. Hence `||R_g|| = Lambda(g)`. QED.

### 1.2 Exact exhaustive certification on finite groups (`checks.py` Section 2)

For each explicit unitary/orthogonal representation (orthogonality verified over all pairs), every chain mode was evaluated by exact finite sums over `G^{n'}`:

| Group / character | `d` | `n'` | individual chain mode norm^2 (`beta^2`) | coherent normalized sum norm^2 (`Lambda^2=1/d^2`) | identical-image intermediate modes |
|---|---:|---:|---:|---:|---:|
| `S3` standard | 2 | 2 | `1/8` | `1/4` | 2 |
| `S3` standard | 2 | 3 | `1/16` | `1/4` | 4 |
| `D8` 2D | 2 | 2 | `1/8` | `1/4` | 2 |
| `D8` 2D | 2 | 3 | `1/16` | `1/4` | 4 |
| `Q8` 2D | 2 | 2 | `1/8` | `1/4` | 2 |
| `Q8` 2D | 2 | 3 | `1/16` | `1/4` | 4 |
| `A4` 3D (`chi3`) | 3 | 2 | `1/27` | `1/9` | 3 |
| `A4` 3D (`chi3`) | 3 | 3 | `1/81` | `1/9` | 9 |
| `2T` fundamental trace `Tr` | 2 | 2 | `1/8` | `1/4` | 2 |
| `2T` fundamental trace `Tr` | 2 | 3 | `1/16` | `1/4` | 4 |

In every row all individual chain modes have norm `beta_{n'}`, and for each fixed outer index pair `(a_0,a_{n'})` the `d^{n'-1}` intermediate-index modes have identical image vectors; the normalized coherent sum therefore has squared norm `d^{n'-1} / d^{n'+1} = 1/d^2 = Lambda^2`. Ratios `Lambda^2/beta^2` are `2,4` for `d=2,n'=2,3` and `3,9` for `d=3,n'=2,3`. The central convolution identities `g*g = (1/d) g` were verified exactly in Section 1 for every listed character and further characters on `2O/2I/A5`, certifying `||C_g||=1/d`.

For SU(2) fundamental (`d=2, c=1, v=1`), Schur orthogonality gives the same exact `||R_g||^2 = Lambda^2 = 1/4` for all `n'`, while `beta_4^2 = 1/32`. The earlier report claimed rate `1 - m^2 beta_4^2 = 127/128` at `m=1/2` is doubly invalid: `beta_4` is not the operator norm, and `m=1/2` has `m G_max=1` for `G_max=2`.

### 1.3 What survives and what is refuted

- **Refuted:** earlier report Lemma 2 (exact response norm `beta_{n'}`) for every `n'>=2` with Fourier support on `d>=2`; consequently the proof of earlier report Theorem 4's rate `1-m^2 beta_{n'}^2` and the SU(2) corollary `1-m^2 v/2^{n'+1}` / `127/128`.
- **Confirmed independently:** earlier report Lemma 2 (`||R_g||=Lambda(g)` for all `n'`), its Theorem 3 rate `1-m^2 Lambda^2 rho_K >= 1-m^2 Lambda^2`, its D8 `n'=2` audit, and its legal-parameter warning (`m=1/2` illegal for `G_max=2`).
- **Open (not refuted as an inequality):** whether the global cube-averaged quotient `E_{n'}(f)/Var(f)` still yields `1 - m^2 beta_{n'}^2` for every local gauge-invariant `f` through geometric cube-count redundancy. The per-cube operator norm is `m^2 Lambda^2 rho_K`, which exceeds `m^2 beta_{n'}^2`; our exact numbers in Section 3 quantify the per-cube gap.

---

## 2. Legal-parameter audit, corrected BP_loc table, and C_A constants

### 2.1 Domain condition

The latent-tau density is `(1 + tau m g(h)) dHaar(h)` with both signs; strict positivity and full support on `G` require `1 - m G_max > 0`, i.e. `0 < m G_max < 1`. At `m G_max = 1` the density vanishes on the set `{g = -G_max}`; for `g=Tr` this includes the central element `-1` (`Tr(-1) = -2`) in `2T,2O,2I,SU(2)`. Therefore the earlier report Table 1 rows with `G_max=2` at `m=1/2` (`S3` standard, `D8` 2D, `Q8` 2D, `2T` Tr, `SU(2)` Tr) lie outside the model domain. The same applies to any `m=1/2` row with `G_max >= 2`.

### 2.2 Corrected exact table (`PROVED` values, legal sample m)

Uniform rate `varpi = 1 - (m Lambda)^2`; geometry-specific rate `varpi_K = 1 - m^2 Lambda^2 rho_K >= varpi` (since `rho_K <= 1`). All finite-group rows match the exact Section 1 variance and convolution certificates.

| Group / real class function `g` | `G_max` | `v` | `Lambda` | legal sample `m` | uniform `varpi` |
|---|---:|---:|---:|---:|---:|
| `Z2` sign | 1 | 1 | 1 | 1/2 | 3/4 |
| `Z3, Z4` Re `chi_1` | 1 | 1/2 | 1/2 | 1/2 | 15/16 |
| `S3` sign | 1 | 1 | 1 | 1/2 | 3/4 |
| `S3` standard 2D | 2 | 1 | 1/2 | 1/4 | 63/64 |
| `S3` std + (1/2)sign | 5/2 | 5/4 | 1/2 | 1/4 | 63/64 |
| `D8` sign | 1 | 1 | 1 | 1/2 | 3/4 |
| `D8` 2D | 2 | 1 | 1/2 | 1/4 | 63/64 |
| `Q8` 2D | 2 | 1 | 1/2 | 1/4 | 63/64 |
| `Q8` 1D-x | 1 | 1 | 1 | 1/2 | 3/4 |
| `A4` 3D `chi3` | 3 | 1 | 1/3 | 1/6 | 323/324 |
| `2T` fundamental `Tr` | 2 | 1 | 1/2 | 1/4 | 63/64 |
| `2O` `Tr` | 2 | 1 | 1/2 | 1/4 | 63/64 |
| `2O` `Tr^2-1` | 3 | 1 | 1/3 | 1/6 | 323/324 |
| `2O` `Tr^3-2Tr` | 4 | 1 | 1/4 | 1/8 | 1023/1024 |
| `2I` `Tr` | 2 | 1 | 1/2 | 1/4 | 63/64 |
| `2I` `Tr^2-1` | 3 | 1 | 1/3 | 1/6 | 323/324 |
| `2I` `Tr^3-2Tr` | 4 | 1 | 1/4 | 1/8 | 1023/1024 |
| `2I` `Tr^4-3Tr^2+1` | 5 | 1 | 1/5 | 1/10 | 2499/2500 |
| `2I` `Tr^5-4Tr^3+3Tr` | 6 | 1 | 1/6 | 1/12 | 5183/5184 |
| `SU(2)` fundamental `Tr` | 2 | 1 | 1/2 | 1/4 | 63/64 |
| `SU(2)` adjoint `chi_1` | 3 | 1 | 1/3 | 1/6 | 323/324 |
| `SU(2)` spin 3/2 | 4 | 1 | 1/4 | 1/8 | 1023/1024 |
| `U(1)` cos(k theta) | 1 | 1/2 | 1/2 | 1/2 | 15/16 |

Old illegal rows: `m=1/2, G_max=2` give `m G_max=1` (`FAIL`-audited as illegal in `checks.log`), including the claimed `127/128`.

### 2.3 SU(2) corollary (corrected)

For any real central mean-zero `g` on SU(2), every nontrivial irrep has `d_j=2j+1 >= 2`, so

`Lambda(g)^2 = max_j |c_j|^2 / d_j^2 <= (max_j |c_j|^2)/4 <= v/4`.

Therefore `BP_loc(n', 1 - m^2 v/4)` holds for every legal `m < 1/G_max`, uniformly in `n'` (no exponential `2^{-n'}` gain). Equality `Lambda^2=v/4` holds for `g=Tr_fund` (`v=1`). At `m=1/4`, `v=1`: `varpi = 63/64`; as `m -> 1/2` (strict supremum) `varpi -> 15/16`; the earlier report `127/128` is not a valid bound at any legal parameter.

### 2.4 Forward-separator capacity constants (`PROVED`, C08-L7)

earlier report Theorem 6's separation proof uses only `Var(f_4) >= m^2 v^2` and `E'_{n'}(f_4) <= v b^4 n_0/((b^2-1)^2 L_0)` and is unaffected by the response-norm erratum. Its `C_A` constant

`C_A >= [(b^2-1)^2/b^4] m^2 v L_0/n_0`

is certified at legal parameters: at `b=2`, coefficient `(9/16)m^2 v`: `9/64` for `Z2` sign at `m=1/2, v=1`; `9/256` for `S3` std, `D8/Q8` 2D, `2T/2O/2I/SU(2)` trace at legal `m=1/4, v=1`; `1/64` for `A4` 3D at `m=1/6, v=1` (and `9/256` for `SU(2)` fundamental at `m=1/4`). Geometric factors at `b=2,4,8`: `9/16, 225/256, 3969/4096`. The stated companion `BP_loc` rate in earlier report Theorem 6 must be replaced by `1 - m^2 Lambda^2 rho_K` (or uniform `1 - m^2 Lambda^2`).

---

## 3. Exact and certified latent-posterior factor `rho_K(g,m)` for non-sign real class functions

### 3.1 Definition and exact mixture formula

`delta_t = (Z_+ - Z_-)/(Z_+ + Z_-)` with `Z_{+-} = prod_{i=1}^K (1 +- m g(sigma_i))`. Under the model the latent `tau` is shared by all `K` non-hit lines, so the `sigma_i` are not marginally independent after averaging `tau`:

`rho_K(g,m) = 1/2 E_{tau=+}[delta^2] + 1/2 E_{tau=-}[delta^2]`,
`E_{tau=+}[F] = E_{sigma_i iid q_+}[F(sigma)]`, `E_{tau=-}[F] = E_{sigma_i iid q_-}[F(sigma)]`.

Equivalently `rho_K = (1/(2|G|^K)) sum_{sigma in G^K} [prod(1+m g_i) + prod(1-m g_i)] delta(sigma)^2` for finite `G`. For symmetric value sets `{+-a...,0}` the two `tau` expectations are equal by `u -> -u` reflection and `delta^2` invariance. `rho_1 = m^2 v` exactly; `rho_K` is nondecreasing in `K` by the martingale identity for `E[(E[tau | sigma_1..sigma_K])^2]`; and `rho_K <= 1`. For the sign character, the formula reproduces earlier report's binomial expression and its exact values at `m=1/2`:

`rho_1=1/4`, `rho_2=2/5`, `rho_3=29/56`, `rho_4=124/205`, `rho_6=10942/14965`, `rho_8=7990648/9820033`, and `rho_240 = 0.999999999999999852724596045751...` (matching earlier report's exact 5577-digit fraction prefix).

### 3.2 Exact method and validation (`checks.py` Section 4)

For a finite group with rational class-function values, group elements are aggregated by the multiplicities of distinct `g`-values. For `Q8/D8` 2D (`g=+-2,0` at `m=1/4`) and `Z2` sign (`+-1` at `m=1/2`), the state is `u = n_+ - n_-` with integer transition weights `(3,1,12)/16` (or `(3,1)/4`). For `S3` standard (`+2,-1,0`, `m=1/4`) and `A4` 3D (`+3,-1,0`, `m=1/6`) the state is `(n_+, n_-1)` with integer weights `(1,1,2)/4` and `(1,5,6)/12` (S3 `q_+`, `q_-`) or `(3,5,16)/24` and `(1,7,16)/24` (A4). For `2T Tr` (`+-2,+-1,0`, `m=1/4`) the state is `(u_2,u_1)` with integer transition weights `(3,1,20,12,12)/48`; dense exact-integer arrays were used at large `K`. Exact rational values were computed for `K=1..8`; large-`K` values used integer state counts and 120-digit Decimal evaluation of `((R-1)/(R+1))^2` with `R = 3^u` (`Q8/D8`), `3^{n_+}(3/5)^{n_-1}` (S3), `3^{n_3}(5/7)^{n_-1}` (A4), `3^{u2}(5/3)^{u1}` (2T). Exact `K=2` direct enumeration over `G^2` matches the DP for all four models (values below), validating weights and `tau` averaging.

### 3.3 Exact small-K values (`PROVED` rational, `checks.py`)

| Model (`m`) | `rho_1` | `rho_2` | `rho_3` | `rho_4` |
|---|---:|---:|---:|---:|
| `Z2` sign (`1/2`) | `1/4` | `2/5` | `29/56` | `124/205` |
| `Q8/D8` 2D (`1/4`) | `1/16` | `19/160` | `3043/17920` | `159053/734720` |
| `S3` standard (`1/4`) | `1/16` | `1131/9520` | `25552537/150492160` | `55290842944462641/255637164618734080` |
| `A4` 3D (`1/6`) | `1/36` | `2989/54945` | `891833081/11159988840` | `94619123383291394357/906548778853579596735` |
| `2T Tr` (`1/4`) | `1/16` | `20231/171360` | `607610513/3611811840` | `4046064379705406556781/18908969792518522429440` |

`K=1` equals `m^2 v` exactly in every row; monotonicity holds through `K=6,8` (exact values are in `checks.log`).

### 3.4 Large-K certified values and cube ceilings (`NUMERICAL`, 120-digit working precision, printed to 30 digits)

| Model (`m`) | `K` | `rho_K` | `m^2 Lambda^2 rho_K` | `m^4` | invalid `m^2 beta_4^2` |
|---|---:|---|---:|---:|---:|
| `Z2` sign (`1/2`) | 240 | `0.999999999999999852724596045751...` | `0.24999999999999996318...` | `1/16` | n/a (`beta=Lambda=1`) |
| `Q8/D8` 2D (`1/4`) | 240 | `0.999918095267867427220005792413...` | `0.0156237202385604285503...` | `1/256=0.00390625` | `1/512=0.001953125` |
| `Q8/D8` 2D (`1/4`) | 176 | `0.999171077222919172105475876044...` | `0.01561204808160811210...` | `1/256` | `1/512` |
| `S3` standard (`1/4`) | 240 | `0.999907129146722233555356481393...` | `0.0156235488929175348993...` | `1/256` | `1/512` |
| `A4` 3D (`1/6`) | 240 | `0.988300885321739966609550056802...` | `0.0030503113744498147117...` | `1/1296=0.0007716049...` | `1/8748=0.0001143118...` |
| `2T` Tr (`1/4`) | 176 | `0.998967275580255850232681234971...` | `0.01560886368094149773...` | `1/256` | `1/512` |
| `2T` Tr (`1/4`) | 240 | `0.999889747982690567000726401368...` | `0.0156232773122295401093...` | `1/256` | `1/512` |

(`Q8/D8` and `2T` at `K=176` correspond to the non-path minimum `|S|-n'^2 = 192-16 = 176`; all `K=240` rows correspond to the all-lines minimum `M^2-n'^2 = 256-16 = 240`.) Geometry-specific rates `varpi_240 = 1 - m^2 Lambda^2 rho_240`: `Q8/D8` `0.9843762797614395714496...`, `S3` `0.9843764511070824651006...`, `2T` `0.9843767226877704598906...` (all `>= 63/64`), `A4` `0.9969496886255501852882...` (`>= 323/324 = 0.99691358024691358...`). All `rho_K` lie in `(0,1]` and exceed `rho_8`; the `K=240` sign value agrees with earlier report's prefix; the `Q8/D8` cube ceiling exceeds `m^4` by factor `4*rho_240 ≈ 3.99967`, and exceeds the invalid `m^2 beta_4^2 = 1/512 = (1/8)*m^4` by factor `8*rho_240 ≈ 7.99934`.

**Precision statement.** Large-`K` values are certified finite rational sums evaluated at 120-digit working precision; the printed 30 digits are stable under reruns and are exact up to the last displayed digit (we label them `NUMERICAL`/certified finite sum, not exact rational; exact rational values are supplied for `K<=8`). No Monte Carlo or floating sampling is used.

---

## 4. Completion of the binary polyhedral SU(2)-subgroup testbed (`2O`, `2I`, `A5`)

### 4.1 Exact constructions and class data (`PROVED` finite computation)

- **`2O` (binary octahedral, order 48, 8 conjugacy classes):** elements are the 24 Hurwitz units `2T` plus the 24 normalized `(+-1,+-1,0,0)` permutations, represented exactly in Q(sqrt2) scaled by 2; all 48*48 products close in the set with integer Q(sqrt2) coordinates.
- **`2I` (binary icosahedral, order 120, 9 conjugacy classes):** the 24 Hurwitz units plus the 96 even permutations of `(0,+-1,+-phi,+-1/phi)` scaled by 2, represented exactly in Q(phi) with `phi^2=phi+1`; all 120*120 products close.
- **`A5` (order 60, 5 classes):** even permutations; `chi4(p) = #fix(p)-1` has mean 0, variance 1 and exact convolution `chi4*chi4 = (1/4) chi4`, certifying `Lambda=1/4`.

Exact trace histograms: `2I` has counts `1,1,20,20,12,12,12,12,30` on `2,-2,1,-1,phi,-phi,1/phi,-1/phi,0`; `2O` has counts `1,1,8,8,6,6,18` on `2,-2,1,-1,sqrt2,-sqrt2,0`. Together with `2T` and the `A5` quotient this completes the finite polyhedral SU(2) subgroup types (`2T`, `2O`, `2I`); cyclic `Z2/Z3/Z4` and `D8/Q8` were already covered in the catalogue. Higher binary dihedral groups `Q_{4n}` beyond `Q8` are not enumerated here.

### 4.2 Irreducible characters and exact `Lambda`

For SU(2) trace characters, the Chebyshev/U-polynomials `chi_j(Tr)` restrict to genuine characters of finite subgroups. Exact element sums on `2O/2I`:

| Group | function | dim `d` | mean | variance | exact convolution | `Lambda` |
|---|---|---:|---:|---:|---|---:|
| `2O` | `Tr` | 2 | 0 | 1 | `g*g=(1/2)g` | 1/2 |
| `2O` | `Tr^2-1` | 3 | 0 | 1 | `(1/3)g` | 1/3 |
| `2O` | `Tr^3-2Tr` | 4 | 0 | 1 | `(1/4)g` | 1/4 |
| `2O` | `Tr^4-3Tr^2+1` | - | 0 | 2 | (reducible) | not single |
| `2I` | `Tr` | 2 | 0 | 1 | `(1/2)g` | 1/2 |
| `2I` | `Tr^2-1` | 3 | 0 | 1 | `(1/3)g` | 1/3 |
| `2I` | `Tr^3-2Tr` | 4 | 0 | 1 | `(1/4)g` | 1/4 |
| `2I` | `Tr^4-3Tr^2+1` | 5 | 0 | 1 | `(1/5)g` | 1/5 |
| `2I` | `Tr^5-4Tr^3+3Tr` | 6 | 0 | 1 | `(1/6)g` | 1/6 |
| `2I` | `Tr^6-5Tr^4+6Tr^2-1` | - | 0 | 2 | (reducible) | not single |

Every catalogue class function was also checked for `g(x sigma x^{-1}) = g(sigma)` over all pairs `(x,sigma)` in the group. This is precisely the exterior-line visibility property needed by the deterministic common-mode layered separator: the line holonomy is `P_y(U) = g_base sigma g_base^{-1}`, so an exterior line reveals `g(sigma) = f_4(U)`; hence `P_x f_4 = f_4` for every cube (`n'^2 < |S|` gives an exterior line), `E'_{n'} = 0`, `Var = v > 0`, and `C_A = infinity`. The extension to every real central class function on `2T,2O,2I` and to SU(2) classes via Weyl integration is therefore certified on all finite subgroup types; the non-class Q8 indicator `1_{U=i}` fails class invariance on `8/64` pairs. SU(2) Chebyshev characters `chi_{1/2},chi_1,chi_{3/2},chi_2` were rechecked to have mean 0, variance 1 (`Lambda=1/2,1/3,1/4,1/5`, all `Lambda^2 <= v/4`).

---

## 5. Finite-box / low-D isotropic-Wilson avoiding testbed and toy-to-Wilson audit

### 5.1 2D finite-group Wilson transfer (`TOY`, exact rational)

On `Lambda_t x Lambda_s` with `L_s=1`, weight `w(U)=q^{chi(U)}` (`beta = log q`; `q=1` is `beta=0`, product Haar), the exact class-space transfer matrix `B_{a,b}=k_0(a,b)|C_b|` and `L_t=3` temporal covariance of `chi` between slices 0 and 2 were computed exactly:

| Group | `k(G)` | `q=1` rank / cov | `q=2` rank / cov(0,2) | `q=3` rank / cov(0,2) |
|---|---:|---|---|---|
| `Z2` | 2 | 1 / 0 | 2 / `15/19` | 2 / `20/21` |
| `S3` | 3 | 1 / 0 | 3 / `14413532/20277009` | 3 / `126816287/101123136` |
| `Q8` | 5 | 1 / 0 | 5 / `44160/74483` | 5 / `2970/2483` |
| `A4` | 4 | 1 / 0 | 4 / `64398735/66455104` | 4 / `3078264780/1548186409` |
| `2T` | 7 | 1 / 0 | 7 / `51504/122111` | 7 / `77490/115127` |

At `q=1` the transfer is rank one and temporal covariance is exactly zero; at `q=2,3` (`beta>0`) the transfer has full class rank `k(G)` and covariance is strictly positive. Direct `L_t=2` brute-force sums reproduce `Tr(B^2)` for `Z2,S3,Q8`.

### 5.2 3D `Z2` `2x2x2` exact enumeration (`TOY`)

Gauge-fixed enumeration of all `2^17` configurations (tree gauge) gives, for `q=2` (replicating earlier report exactly) and `q=3` (new):

| `q` | `Z_slice` | `Z_sp` (spatial-only) | `Z_iso` (isotropic) | `corr_sp` | `corr_iso` |
|---:|---:|---:|---|---:|---|
| 2 | `353/4` | `996872 = 2^7(353/4)^2` | `350715824122369/2097152` | 0 | `315597033511425/350715824122369 > 0` |
| 3 | `28192/81` | `101732974592/6561 = 2^7(28192/81)^2` | `642509110712501702623232/282429536481` | 0 | `4888467344438720800/4901955495548261281 > 0` |

Spatial-only (`beta_t=0`) factorizes into independent 2D slices with zero temporal loop correlation; isotropic (`beta>0`) destroys factorization and gives positive temporal correlation.

### 5.3 What actual-Wilson property avoids the separators; explicit toy-to-Wilson flags

The finite-beta 4D SU(2) Wilson measure at `beta_W > 0`, `dmu_W ∝ prod_{all 6 plaquette planes} exp(beta_W Re tr U_p) dHaar`, differs from every layered separator by (i) full 4D Gibbs locality with strictly positive density on all links (no flat fibres, no independent slices) and (ii) nonzero isotropic temporal-spatial and spatial-spatial plaquette curvature coupling (transfer matrix not rank one, no decoupled wrapping-line holonomy). These are the exact properties whose absence the separators exploit (singular deterministic common-mode or rank-one/no-temporal-plaquette full-support latent-tau). However:

- **Flag 1:** No result here or in the cited separator reports is an actual-Wilson counterexample or proof. Actual finite-beta 4D SU(2) Wilson `(H2)_diag`, `(H2)`, `(H1)`, `BP_loc`, `E`, `SC-W*`, `FT-W*`, mass gap, Clay remain `OPEN`.
- **Flag 2:** The 2D/3D finite-group Wilson toys (`q^{chi(U)}`, finite `G`, small tori) certify a mechanism dichotomy only (rank-one/zero temporal correlation at zero temporal coupling vs non-rank-one/positive correlation at nonzero coupling). They do not prove actual-Wilson `(H2)` or any estimate, and `2T/2O/2I` links are finite subgroups, not continuous SU(2) Haar dynamics.
- **Flag 3:** Do not cite earlier report's `beta_{n'}`, its `1-m^2 beta_{n'}^2` rate, its `1-m^2 v/2^{n'+1}` SU(2) corollary, or `127/128` as valid. The valid rate is `1-m^2 Lambda^2 rho_K >= 1-m^2 Lambda^2` (and SU(2) `1-m^2 v/4`), and earlier report Table 1 `m=1/2, G_max=2` rows are outside the model domain.
- **Flag 4:** The finite-group exact `rho_K` values are not SU(2) claims; `2T` is a finite subgroup testbed. The large-`K` values are certified finite rational sums evaluated at 120-digit precision (`NUMERICAL`), while small-`K` values are exact `Fraction`.
- **Flag 5:** The deterministic common-mode separator statements (`E'=0`, `C_A=infinity`) are constrained pure-link layered statements; they don't apply to actual Wilson and don't contradict `BP_loc` because the hidden mode `f_4` is nonlocal (exterior-visible, not a Def.-83 local function).

---

## 6. Consumer impact, open boundary, and ledger change

- **C08-L3:** real-class/SU(2) extension now certified on all binary polyhedral finite subgroup types (`2T,2O,2I`, plus `A5`, `D8,Q8,S3,A4`), with non-class failure witness; avoiding property restated and toy flags explicit.
- **C08-L2 / earlier report erratum:** the response-norm lemma and faster SU(2) rate are refuted; the legal `BP_loc` rate is `1-m^2 Lambda^2 rho_K` and the exact non-sign `rho_K` values at legal `K=240/176` quantify the gap. The global stronger inequality remains `OPEN`.
- **C08-L7:** forward separator `C_A` constant `[(b^2-1)^2/b^4] m^2 v L0/n0` survives; legal-parameter constants and geometric factors certified.
- **OPEN:** all actual finite-beta 4D SU(2) Wilson targets; sharp global layered-model `BP_loc` constant; actual-Wilson witness/no-go for any separator-avoiding property beyond the qualitative finite-beta isotropic plaquette coupling statement.

---

## 7. Reproducibility, files, credits

- **Run:** from this directory `python3 checks.py` (pure Python 3 stdlib; deterministic; exit 0). `checks.log` records **361 PASS / 0 FAIL** in about 112 s. Sections: 1 groups/class functions/convolution norms; 2 S3/response-operator erratum; 2b exhaustive chain/coherent norm certification; 3 legal-parameter audit/corrected rates/C_A; 4 exact and certified `rho_K`; 5 `2O/2I/A5/SU(2)` completion and legal geometry; 6 finite-box/low-D Wilson toys and toy flags.
- **Files:** `CLAIM.md`, `REPORT.md`, `checks.py`, `checks.log`.
- **Labels:** `PROVED`: exact finite-group class/convolution identities, operator-norm theorem `||R_g||=Lambda(g)`, exact small-`K` `rho_K`, exact finite-group Wilson toy rank/covariance and 3D enumeration identities, legal-parameter corrected table for finite rows. `COUNTEREXAMPLE`: earlier report Lemma 2/Theorem 4 norm claim for `n'>=2`; earlier report Table 1 `m=1/2, G_max=2` illegal rows. `NUMERICAL`: 120-digit certified finite-sum `rho_K` values at `K=176/240` and derived ceilings/rates. `OPEN`: global stronger layered `BP_loc` rate and all actual-Wilson targets.
- **Internal prior-art credits (read-only inputs):** earlier report and earlier report reports (conflict, phase rule, tables), earlier report/earlier report (separators, constants), earlier report (finite-group/SU(2) testbeds and Wilson toy), earlier report dossier (erratum and open class-function item), `research/WP2_STATEMENT_SPEC_CUBE.md` definitions. No external code or unlicensed material was copied; no external result supplies any actual-Wilson bridge estimate.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
