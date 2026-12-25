# Integrator card

- **Exact claims / labels:**
  1. `PROVED` (exact rational arithmetic): the latent-`tau` exterior posterior factor
     `rho_K(g,m) = E[delta_out^2]` has the exact composition formula
     `sum_{n_0+...+n_{r-1}=K} multinomial(K;n) prod_j (w_j/|G|)^{n_j} (W_+ - W_-)^2 / (2(W_+ + W_-))`,
     with `W_\pm = prod_j (1 +/- m g_j)^{n_j}`. Exact values are certified for `Z_2` sign (`m=1/2`),
     `S_3` standard 2D (`m=1/4`), `Q_8` 2D (`m=1/4`), `D_8` 2D (`m=1/4`), `A_4` 3D (`m=1/6`), and `2T`
     fundamental (`m=1/4`) at `K=1,2,3,4,6,8`; `rho_1 = m^2 v = m^2` holds for every listed class function,
     and `rho_K` is strictly increasing in `K` (martingale identity). The exact `Z_2` sign value at `K=240` is a
     5577-digit rational with decimal `0.99999999999999985272459604575165582...`, matching the earlier exact
     posterior calculation; the exact non-gauge witness `m^2 rho_2 = 1/10 > 1/16 = m^4` is confirmed.
  2. `PROVED` (certified 60-digit directed-rounding interval arithmetic): at the minimal legal geometry
     `K=240`, the nonabelian posterior intervals are `rho_240(S_3 std) in [0.9999071291467222335553...,
     0.9999071291467222335553...]`, `rho_240(Q_8 2D) in [0.9999180952678674272200..., ...]`, and
     `rho_240(A_4 3D) in [0.9883008853217399666095..., ...]`. Consequently the valid corrected margins
     `varpi_K(g) = 1 - m^2 Lambda(g)^2 rho_K(g,m)` at `K=240` satisfy:
     `S_3`: `0.9843764511070824651...` versus uniform `63/64 = 0.984375`;
     `Q_8/D_8`: `0.9843762797614395714...` versus `63/64`;
     `A_4`: `0.9969496886255501852...` versus uniform `323/324 = 0.9969135802469...`.
     Each interval is strictly above its uniform lower bound and strictly below the incorrect `beta_4` rate
     (below) in every case.
  3. `COUNTEREXAMPLE` (exact rational Gram/operator certificate, model-independent finite-group algebra):
     the concurrent parameter `beta_{n'}(g)=max_rho |c_rho|/d_rho^{(n'+1)/2}` is the squared norm of a single
     normalized chain mode (`beta_{n'}^2 = 1/d^{n'+1}`), NOT the squared operator norm of the `n'`-link
     response map `R_g`. The `d^{n'-1}` intermediate-index chain modes for fixed outer indices have identical
     images and add coherently, yielding `||R_g||^2 = Lambda(g)^2 = max_rho |c_rho|^2/d_rho^2` independent of
     `n' >= 1`. Exact Gram blocks `beta^2 J_{d^{n'-1}}` satisfy `G^2 = (1/d^2) G`, `trace G = 1`, coherent
     Rayleigh quotient `1/d^2`, for `d=2` (`n'=2,3,4`: `1/8 -> 1/4`, `1/16 -> 1/4`, `1/32 -> 1/4`) and
     `d=3` (`n'=2,3,4`: `1/27 -> 1/9`, `1/81 -> 1/9`, `1/243 -> 1/9`). Thus the claimed rate
     `1 - m^2 beta_{n'}(g)^2` is refuted where `d>1` and `n'>1`; the valid rate is
     `1 - m^2 Lambda(g)^2 rho_K(g,m)`. For 1D sign characters `d=1`, `beta_{n'}=Lambda=1` coincides
     (degenerate, no conflict). For `SU(2)` fundamental at `m=1/4` the valid uniform rate is `63/64`, strictly
     below the claimed `beta_4`-based `511/512`.
  4. `PROVED` (exact finite arithmetic / PSD-Sturm certificate, finite gauge-fixed toy): a `2 x 2` torus,
     two-row latent-`tau` layered model with `S_3` standard 2D class function (`m=1/4`) has `7776` gauge-fixed
     configurations (`Z_int=124416`), exact covariance Gram `C = [[5,-3],[-3,9]]`, Dirichlet matrix
     `D = [[20475/4096,-3],[-3,9]]`, and exact generalized characteristic polynomial
     `det(D - x C) = 36 (x - 1)(x - 16379/16384)`. The exact sharp restricted local quotient on the
     plaquette-class trial space is `16379/16384 = 0.99969482421875`, with an exact rank-one PSD certificate
     `D - (16379/16384) C >= 0` and exact root isolation; deliberate perturbations of `D` and shifted intervals
     are rejected by the verifiers.
  5. `OPEN`: actual finite-`beta` 4D `SU(2)` Wilson `(H1)` all tori, `BP(n_0,varpi)`, `BP_loc`, `(H2)`,
     `(H2)_diag`, mass gap and Clay remain `OPEN`. All new claims are exact constrained layered-model /
     finite-group / finite-toy statements; none is an actual-Wilson theorem. Lane-tag conflict noted:
     the campaign ledger row for C08-L6 prints `lane earlier report`, while the lane board and slot mission assign
     this slot to C08-L2 computation/certification; this work follows C08-L2 and flags the row for the Chief.
- **Scope:** exact finite-group class-function posteriors and margins; certified interval evaluation at
  `K=240`; exact finite-group operator/representation algebra; exact finite gauge-fixed `2x2` torus toy. No
  actual 4D `SU(2)` Wilson measure, continuum, or mass-gap claim.
- **Constants:** `rho_1=m^2`; `Z_2` exact `rho_240 = 0.9999999999999998527245960457516558...`;
  `S_3` `rho_240 = 0.999907129146722233555...`, `varpi_240 = 0.984376451107082465...`, uniform `63/64`;
  `Q_8/D_8` `rho_240 = 0.999918095267867427220...`, `varpi_240 = 0.984376279761439571...`;
  `A_4` `rho_240 = 0.9883008853217399666...`, `varpi_240 = 0.996949688625550185...`, uniform `323/324`;
  wrong `beta_4` rates `511/512 = 0.998046875` (d=2) and `0.999885688157...` (d=3);
  toy quotient `16379/16384`.
- **Files.** `REPORT.md` (this), `checks.py` (pure Python 3 stdlib, exact `Fraction`/int + directed-rounding
  `Decimal`; fast run `python3 checks.py`, full `K=240` regeneration `python3 checks.py --full`), `checks.log`
  (**111 PASS / 0 FAIL**, exit 0; fast run verifying cached `K=240` intervals from `k240_cache.json`),
  `k240_cache.json` (full-run certified intervals), `results.json` (machine-readable table), plus auxiliary
  exploration scripts `explore_nonab.py`, `explore_*.py`.
- **One-line public summary:** Certified nonabelian posterior factors and corrected `BP_loc` margins for
  layered class-function models, with an exact finite-group Gram certificate refuting the single-chain
  `beta_{n'}` response-norm rate and a PSD/Sturm-certified finite `S_3` torus toy quotient `16379/16384`.
- **Opening exploited:** corrected latent-posterior phase rule and exact `K`-line posterior factor; valid
  layered rate `1 - m^2 Lambda(g)^2 rho_K(g,m)` with `Lambda=max |c_rho|/d_rho`; the conflicting single-chain
  `beta_{n'}` rate; exact finite `Z_2` toy and loop geometry; finite-group/SU(2) class-function catalogue.
- **Ledger item moved:** C08-L2 (actual-Wilson `(H1)`/`BP`/`BP_loc` margins): certified nonabelian `K=240`
  margins and exact refutation of the invalid `beta_{n'}` rate (secondary C08-L3/L7 class constants). Actual
  Wilson remains `OPEN`.

---

# 1. Exact posterior factor and corrected margins

Let `G` be a finite group, `g` a real class function with Haar mean `0`, variance `v=1`, conjugacy-class
values `g_j` with class sizes `w_j`, order `|G|`, and `0 < m ||g||_inf < 1`. For one time slice with
`K` non-hit latent lines, `Z_\pm = prod_i (1 \pm m g(\sigma_i))` and
`delta_out = (Z_+ - Z_-)/(Z_+ + Z_-)`. Averaging over the uniform latent sign `tau = \pm 1`, the marginal
probability of a class-count composition `n=(n_0,...,n_{r-1})`, `sum n_j=K`, is

`P(n) = multinomial(K;n) prod_j (w_j/|G|)^{n_j} (W_+ + W_-)/2`, with
`W_\pm = prod_j (1 \pm m g_j)^{n_j}`,

and `delta_out^2 = (W_+ - W_-)^2/(W_+ + W_-)^2`. Therefore

`rho_K(g,m) = E[delta_out^2] = sum_n multinomial(K;n) prod_j (w_j/|G|)^{n_j}
(W_+ - W_-)^2 / [2 (W_+ + W_-)]`.

`checks.py` evaluates this exactly with `Fraction` for small `K` and with certified `Decimal` intervals
(precision 60, `ROUND_FLOOR`/`ROUND_CEILING`) at `K=240` for the three-value distributions (`S_3`, `Q_8/D_8`,
`A_4`). For the sign character `Z_2`, the exact `K=240` rational has 5577-digit numerator and denominator; its
decimal agrees with `0.9999999999999998527245960457516558...` to 30+ digits. Exact small-`K` values:

| group / class function | `m` | `Lambda` | `rho_1` | `rho_2` | `rho_8` |
|---|---:|---:|---:|---:|---:|
| `Z_2` sign | `1/2` | `1` | `1/4` | `2/5` | `7990648/9820033` |
| `S_3` standard 2D | `1/4` | `1/2` | `1/16` | `1131/9520` | `0.298152880901...` |
| `Q_8` 2D | `1/4` | `1/2` | `1/16` | `19/160` | `0.301487803343...` |
| `D_8` 2D | `1/4` | `1/2` | `1/16` | `19/160` | `0.301487803343...` |
| `A_4` 3D | `1/6` | `1/3` | `1/36` | `2989/54945` | `0.173302142805...` |
| `2T` fundamental | `1/4` | `1/2` | `1/16` | `20231/171360` | `0.364284309562...` |

`rho_K` is strictly increasing in `K` by the martingale variance identity
`E[E[tau|Y_1..Y_K]^2] >= E[E[tau|Y_1..Y_{K-1}]^2]`; every listed sequence increases at `K=1,2,3,4,6,8`.
The `Z_2` exact values reproduce the inherited witness `m^2 rho_2 = (1/4)(2/5)=1/10 > 1/16=m^4`.

Certified `K=240` intervals and margin comparisons (full values in `k240_cache.json`/`results.json`):

| group | `rho_240` interval (60-digit) | valid `varpi_240 = 1-m^2 Lambda^2 rho_240` | uniform `1-m^2 Lambda^2` | invalid `beta_4` rate |
|---|---|---:|---:|---:|
| `Z_2` sign | exact `0.999999999999999852724...` | `0.7500000000000000368...` | `3/4` | `15/16` (withdrawn) |
| `S_3` std | `[0.9999071291467222335553..., 0.9999071291467222335553...]` | `0.9843764511070824651...` | `63/64 = 0.984375` | `511/512 = 0.998046875` |
| `Q_8`/`D_8` 2D | `[0.9999180952678674272200..., ...]` | `0.9843762797614395714...` | `63/64` | `511/512` |
| `A_4` 3D | `[0.9883008853217399666095..., ...]` | `0.9969496886255501852...` | `323/324 = 0.996913580246...` | `0.999885688157...` |

The full-run interval widths are below `2e-38`; every valid margin interval is strictly above the uniform
lower bound (since `rho_240<1`) and strictly below the `beta_4` single-chain rate. The fast default run
re-validates the cached intervals against exact `rho_8 < rho_240 < 1` and rechecks the rate inequalities.

# 2. Exact `n'`-link response norm: single chain versus coherent sum

For an irreducible representation `rho` of dimension `d` with Fourier coefficient `c_rho=1`
(a character), `R_g` on normalized chain modes
`phi_{i_1..i_{n'}}(U_1,...,U_{n'}) = d^{n'/2} prod_t rho_{i_{t-1},i_t}(U_t)`
maps a single chain (`j_t=i_{t+1}` consistent) to `d^{-n'/2} rho_{j_{n'},i_1}(D)`, whose squared `L^2` norm is
`beta_{n'}^2 = 1/d^{n'+1}`. For fixed outer indices `(i_1,j_{n'})`, the `d^{n'-1}` orthogonal modes obtained
by summing over intermediate indices all map to the same matrix coefficient. Their normalized coherent sum
therefore has squared norm `d^{n'-1} d^{-(n'+1)} = 1/d^2 = Lambda^2`, independent of `n'`. The exact Gram
block is `beta^2 J_{d^{n'-1}}` (`J_s` the all-ones `s x s` matrix): `G^2 = (1/d^2) G`, `trace G = 1`, and
`G(v) = (1/d^2) v` for the normalized block-sum vector. Exact checks for `d=2` (`S_3`, `D_8`, `Q_8`, `2T`)
and `d=3` (`A_4`) at `n'=2,3,4`:

| `d` | `n'` | single-chain `beta_{n'}^2` | true `||R_g||^2 = Lambda^2` | ratio `d^{n'-1}` |
|---:|---:|---:|---:|---:|
| 2 | 2 | `1/8` | `1/4` | `2` |
| 2 | 3 | `1/16` | `1/4` | `4` |
| 2 | 4 | `1/32` | `1/4` | `8` |
| 3 | 2 | `1/27` | `1/9` | `3` |
| 3 | 3 | `1/81` | `1/9` | `9` |
| 3 | 4 | `1/243` | `1/9` | `27` |

The representation certificates construct exact integer matrices for `S_3` (2D), `D_8` (2D), and `A_4` (3D),
verify the homomorphism law on all group pairs, trace equal to the character table, zero mean and
`<chi,chi>=1`, so `c_rho=1` and `Lambda=1/d`. A diagonal-only Gram (ignoring the coherent overlap) gives
`beta_{n'}^2` and fails the `G^2 = (1/d^2)G` identity; this is the exact corruption test rejecting the
`beta_{n'}` norm claim. For `SU(2)` fundamental at `m=1/4` (`Lambda=1/2`, `d=2`), the valid uniform margin is
`1-m^2 Lambda^2 = 63/64`, whereas the claimed `beta_4^2 <= v/2^5 = 1/32` would give `511/512`; the interval
check certifies `63/64 < 511/512` and the Gram certificate identifies the missing `d^{n'-1}` coherent factor.

# 3. Finite `S_3` gauge-fixed `2x2` torus toy

A finite full-support latent-`tau` realization on a `2 x 2` torus with two horizontal rows coupled by one
latent sign per slice and `S_3` standard 2D class function (`m=1/4`) is gauge-fixed on a spanning tree; the
`7776 = 6^5` free configurations are enumerated with exact integer weights `16 + g(sigma_0) g(sigma_1)`
(`Z_int=124416`). Gauge-invariant class indicators on the four plaquettes give exact covariance and
Dirichlet matrices `C = [[5,-3],[-3,9]]` (positive definite, determinant `36`) and
`D = [[20475/4096,-3],[-3,9]]`; the generalized characteristic polynomial is

`det(D - x C) = 36 x^2 - (294867/4096) x + 147411/4096 = 36 (x - 1)(x - 16379/16384)`.

The sharp restricted local quotient is the smaller root `16379/16384 = 0.99969482421875`; the PSD certificate
`D - (16379/16384) C = [[5/16384, -3/16384],[-3/16384, 9/16384]]` is rank one with nonnegative diagonal and
zero determinant; exact sign evaluation isolates the two roots and shows no root in `(0,15/16)`. This is a
finite gauge-fixed toy on a `2x2` torus, not a legal 4D geometry theorem; it shows the nonabelian finite
realization preserves `BP_loc` at least at the restricted quotient `16379/16384`, strictly above `15/16`, and
provides a PSD/Sturm/corruption-tested finite certificate. Perturbing `D[0][0]` by `-1/100` changes the
characteristic polynomial and makes the PSD residual negative (`det = -9/327680`), rejected.

# 4. Reproduction, scope, and credits

Run from the working directory: `python3 checks.py` (pure Python 3 stdlib; exact `Fraction`/integer arithmetic
and directed-rounding `Decimal`; **111 PASS / 0 FAIL**, about 32 s under load; `results.json` written). Full
regeneration of the `K=240` intervals: `python3 checks.py --full` (produces `k240_cache.json`; the earlier full
run gave the intervals above and `29160/29040/29160` nonzero compositions). Prior internal inputs: the
corrected latent-posterior phase rule and exact sign-character `rho_K` (including `rho_2=2/5`, `rho_8`, and
`1/10>1/16`), the `Lambda=max|c_rho|/d_rho` rate and its D8 `n'=2` counterexample to `beta_{n'}`, the finite
`Z_2` layered toy and 4D loop geometry, and the finite-group/SU(2) class-function catalogue. No external
material is copied; no actual 4D `SU(2)` Wilson, continuum, or mass-gap claim is made.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
