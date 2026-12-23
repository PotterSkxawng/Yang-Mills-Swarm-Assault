# report - Opening 14 (R2): fibre margin `alpha_D` and `lambda_min(D_block)`

**Slot:** report · **Role:** B3 Breach-Constructive/Adversarial · **Date:** 2026-12-23
**Scope:** all writes in `the working archive`; pure Python 3 stdlib (no numpy); no shared-file edits; independent workers not used.
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`.

---

## 0. Verdict at a glance

1. **Actual 4D SU(2) Wilson uniform fibre margin `lambda_min(D_block) >= lambda_0 > 0` (equivalently `alpha_D = ||D_block^{-1}|| <= alpha_0`) remains `OPEN`.** No positivity/reflection-positivity-only, single-link vMF, or local-Gaussian argument can prove it: the RP all-to-all Gaussian block law violates it in two distinct regimes (§5), while all local Gaussian, exact 2D Z2 gauge and leading Wilson trial spectra computed here give bounded `lambda_min(D_block)`.

2. **Exact compression/SDPI bridge (`PROVED`).** With `L' = n'^{-d} sum_x (I - P'_x) = [[A,C*],[C,D_block]]` on `H_c (+) H_v`, `P = I - Q`, `H_v = ran P`, and Schur complement `S_V = D_block - C* A^{-1} C`:
   \[
   \lambda_{\min}(D_{\rm block})\ \ge\ \lambda_{\min}(S_V)=\frac1{C_A^{\min}},\qquad
   \lambda_{\min}(D_{\rm block})\ \ge\ \lambda_{\rm global}:=\lambda_{\min}(L'|_{1^\perp}),\qquad
   \alpha_D\le C_A^{\min}.
   \]
   In the normalised Gaussian/fine-form convention `L'=a T_0`, `P=T_A`, `1/alpha_SDPI = a lambda_min(S_T)` where `S_T` is the Schur complement of `T_0` on fibre; since `S_T <= T_0|_{H_v}`,
   \[
   \lambda_{\min}(D_{\rm block})=a\,\lambda_{\min}(T_0|_{H_v})\ \ge\ a\,\lambda_{\min}(S_T)=\frac1{\alpha_{\rm SDPI}}.
   \]
   This converts exact/certified `alpha_SDPI` values into certified upper bounds on `alpha_D`. It is **strict** for higher chaos (table §2) and **not** a proof of uniformity in the tower.

3. **Product Gaussian: exact fibre gap `lambda_min(D_block)=1` for every `n'`, torus side `M`, and every chaos degree `m>=1` (`PROVED`).** In the orthonormal Wick occupation basis each nonempty support `S` has `L'` eigenvalue `#(cubes hitting S)/n' >= 1`, with equality on single-site support; the first-chaos pair difference `(phi_1-phi_0)/sqrt(2)` lies in `H_v` with eigenvalue `1`. Hence `alpha_D=1` exactly (all chaos, not only `m<=4`).

4. **Massive 1D Gaussian `m^2=1`, `M=8,L=4,n'=4`, chaos `m=1..4` (`NUMERICAL`; `m=1` exact rational `PROVED`).**
   Direct smallest eigenvalues of `D_block`:
   | chaos `m` | `lambda_min(D_block)` | `1/alpha_SDPI` lower bound | full-space `lambda_min(L')` |
   |---:|---:|---:|---:|
   | 1 | `1.0636363636` = `117/110` (exact) | `1.063636` | `0.700000` |
   | 2 | `1.0487700922` | `1.03965` | `0.911376` |
   | 3 | `1.0348231534` | `1.02621` | `0.969901` |
   | 4 | `1.0277202166` | `1.01993` | `0.988962` |
   All exceed `1`; direct `D_block` gap is strictly larger than the SDPI lower bound for `m>=2` and strictly larger than the global `L'` gap (which is `<1` for every `m=1..4`!). Thus a proof through the global gap `lambda_min(L')` cannot reach the fibre margin; compression genuinely helps.
   Reduced torus `M=4,L=2,n'=2,m^2=1`, `m=1..5`: `1.125000, 1.044445, 1.015164, 1.004938, 1.001547` (approaching `1` from above). `M=8,m^2=0.1`: `m=1,2` give `1.166941, 1.145301`; `m^2=0.01`: `1.196084, 1.191181`. No finite-`m/n'` counterexample found; uniform-in-`m` lower bound `>=1` for massive Gaussian is `OPEN` (numerical trend).

5. **Exact 2D Z2 gauge toy, fine `4x2`, coarse `2x1`, `n'=2` (`NUMERICAL`, exact rational weights/orbits, non-v7-legal toy).** Scanning `m=tanh beta in [0,0.999]`:
   `lambda_min(D_block)` rises monotonically from `1` at `m=0` to `1.33333155 -> 4/3` at `m=0.999` (`alpha_D: 1 -> 0.750001`), with `lambda_min(D)` in `[1,4/3]`; `2x2` torus is trivial (`lambda_min=1`). No low-temperature fibre-gap collapse in this finite gauge model; limit `4/3` is a numerical limit conjecture, not proved algebraically. Finite 2D toy does not establish 4D SU(2).

6. **Wilson single-plaquette trial at product Haar (`PROVED` arithmetic conditional on report/M2_SHELL residual-loop geometry).** For the `V_2` single-coarse-plaquette trial `g=chi_{1/2}(V_{∂[0,2]^2})`, the four 6-link `1x2` residual loops have planar touch count `(n'+1)(n'+2)` per `n'^2` transverse anchors (verified by exhaustive torus count for `n'=2,4,6,8`), hence `L'` loop eigenvalue
   \[
   \lambda_6=\frac{(n'+1)(n'+2)}{n'^2}=1+\frac3{n'}+\frac2{n'^2}.
   \]
   Because the four loops are orthogonal single-loop characters with common eigenvalue `lambda_6`, the residual leakage vector `v = (1/n'^4) sum_x w_x^{(2)}` is a gauge-invariant fibre vector at product Haar with Rayleigh quotient exactly `lambda_6`. Product Haar has `L' >= I` on all mean-zero functions (`PROVED`), so on the gauge-invariant fibre space
   \[
   1\ \le\ \lambda_{\min}(D_{\rm block})\ \le\ 1+\frac3{n'}+\frac2{n'^2}\ \longrightarrow\ 1 .
   \]
   (For the 8-link coarse-plaquette boundary character, `lambda_8=(n'+1)(n'+3)/n'^2=1+4/n'+3/n'^2`.) In full `L^2` product Haar the first-chaos pair difference gives exact `lambda_min(D_block)=1` (same proof as product Gaussian). **Finite-`beta_W` SU(2) Wilson fibre spectrum beyond `beta_W=0` is `OPEN`.**

7. **Single-link vMF/compression route refuted as a uniform bound (`PROVED` per-link inequality; `COUNTEREXAMPLE` to its uniformity).** For each fine link `e` and each cube anchor `x` with `e in V'_x`, `sigma(outside V'_x) subset sigma(all links except e)` gives `P'_x <= P_e`, hence `L' >= I - P_e` (summing the `n'^d` anchors containing `e`). Per report the vMF heat-bath kernel `P_e` is rank-one conditional resampling with fibre spectrum `{1,0}`, gap `1` (the Bessel `I_d/I_1` spectrum belongs to the vMF convolution/random-walk operator, not the heat-bath); averaging `(1/|E|) sum_e (I-P_e)` has only `1/|E|`-type lower bound on single-link-supported fibre modes in product Gaussian/Haar and degenerates as the torus grows. Moreover `P(I-P_e)P` vanishes on fibre functions independent of `e`. No volume-uniform `lambda_min(D_block)` follows.

8. **Block counterexamples catalogued (`PROVED` exact Fractions; `COUNTEREXAMPLE` class-level).**
   - **S1:** `A=1, Z=1/n', D=1/n'^2`: weighted bound `W=1` holds but `kappa=1` and `alpha_D=n'^2 -> infinity`.
   - **S2:** `A=1, Z=1, D=n'^2`: `kappa=1/n'^2` holds but `W=n'^2 -> infinity` and `alpha_D=1/n'^2 ->0`.
   - **RP all-to-all Gaussian, fixed aspect `rho=1/16`** (report; report/135): `A=47/1472, C^2=675/1472^2, D=77/1472, alpha_D=1472/77, kappa=675/3619, Lambda=675/69184`; `W=n'^2 Lambda -> infinity` while `kappa` stays constant. This is a positive RP block law with bounded `alpha_D`, refuting universal RP-only/W proofs.
   - **RP all-to-all Gaussian, fixed cube volume `V=1`, `N -> infinity` (new two-limit observation):** `rho=V/N ->0`, `r=rho/(3-2rho) ->0`,
     \[
     D_{\rm block}=\frac{5\rho+\gamma}{6}\sim\frac56\rho\to0,\quad
     \alpha_D\sim\frac6{5\rho}\to\infty,\quad
     \Lambda=K_{\rm leak}\sim\frac{\rho}{6}\to0,\quad
     \kappa=\frac{(1-r)^2}{(1+r)(5+r)}\longrightarrow\frac15>0 .
     \]
     Here the weighted/undressed scale `Lambda -> 0` (so the weighted inequality holds with arbitrarily small constant in this sector) while `kappa -> 1/5` persists **solely because `alpha_D -> infinity`**. This is exactly the requested adversary showing that `(W)`/`R_coh`-style bounds plus positivity cannot replace a uniform fibre margin. It is a nonlocal Gaussian block/fibre law, not an actual SU(2) Wilson measure.
   - Hidden-line Ising toy report/330: `C_A^{min} >= Var/E' -> infinity`, breaking the `C_A` margin condition (class-level, no curvature coupling; cited).

9. **External-adaptation audit.** Piazza-Shen (arXiv:2610.35286) prove a volume-uniform LSI on 2D SU(N) Wilson at all `beta` by two-scale disintegration; this is a global LSI/entropy method in 2D and does **not** yield a fibre-compression spectral lower bound `lambda_min(P L' P)` in 4D (and 2D gauge has no 4D transverse-volume fibre modes). Nissim (arXiv:2510.22788) proves a large-N U(N) 't Hooft mass gap/uniqueness; its large-N concentration is not a finite-N 4D SU(2) fibre gap. report survey confirms no external source supplies this estimate; Goldstein-Guevara 3D abelian Higgs, Francescato 3D SU(2), Misumi R2xT2, Shen anisotropic and rStation strong-coupling windows are method comparators only, not 4D weak-coupling fibre-margin inputs.

---

## 1. Operator dictionary and exact inequalities (`PROVED`)
`Q=E[.|c]`, `P=I-Q`, `L'=n'^{-d} sum_x (I-P'_x)`, `A=U*L'U`, `C=P L'U`, `D_block=P L'P|_{H_v}`. For `f in H_v`:
`<f,D_block f> = <f,L'f> = n'^{-d} sum_x ||(I-P'_x)f||^2`.
- Compression: `D_block = L'|_{H_v}` in quadratic-form sense, `lambda_min(D_block)=min_{f in H_v, ||f||=1}<f,L'f>`.
- `S_V=D_block-C*A^{-1}C <= D_block`, so `lambda_min(D_block) >= lambda_min(S_V)=1/C_A^min`; `H_v subset 1^perp`, so `lambda_min(D_block)>=lambda_min(L'|_{1^perp})`.
- SDPI bridge: set `T_0=L'/a`, `P=T_A`, `T_0=[[T_cc,T_cv],[T_vc,T_vv]]`. For `f=g+z` (`g=Pf`, `z=Qf`), `min_z <g+z,T_0(g+z)> = <g,S_T g>` with `S_T=T_vv-T_vc T_cc^{-1}T_cv <= T_vv`. Thus `lambda_max(P,T_0)=1/lambda_min(S_T)` and `a lambda_min(T_vv) >= a lambda_min(S_T) = a/(a lambda_max(P,T_0)) = 1/alpha_SDPI` with `alpha_SDPI=(1/a)lambda_max(P,T_0)`. In the negative direction, the inequality can be strict because the maximizing `f` in `lambda_max(P,T_0)` may mix coarse and fibre; our tables show strictness.
- Product Haar/Gaussian `L' >= I` proof: in the orthonormal Wick/character ANOVA basis, `L'` is diagonal with eigenvalue `#(anchors whose cube hits S)/n'^d`; for any nonempty `S`, choosing one element `e in S` gives at least `n'^d` anchors containing `e`, so eigenvalue `>=1`. In nonabelian product Haar the same holds on the matrix-coefficient basis indexed by nonempty link subsets (each contained link contributes at least `n'^d` anchors).

## 2. Gaussian chaos spectra (reproducible: `src/gaussian_fibre.py`, `src/run_gauss_extra.py`)
White-coordinate Wick construction: `R R^T=C` (Cholesky), coarse vectors `r_{2y}+r_{2y+1}`, cube exterior projectors `Qprime_x` Euclidean; `Sym^m` built in orthonormal occupation basis; `Qpar=Sym^m(Qpar)`; `D_block` restricted to `ker Qpar` by `Z^T T_0 Z` with `Z` orthonormal basis of `ker Qpar`. Sanity: `P^2=P` error `<=2e-15`, `Z^T Z=I` error `<=6e-15`; product-Gaussian values reproduce `lambda_min=1` exactly; massive `m=1` gives `117/110` matching our exact rational Fraction computation `src/checks.py §4` (PSD certificate `K-(117/110)B>=0` singular). `m=4` (`d=330`, fibre dim 295) Lanczos ~180s pure stdlib.

Tables (all values `lambda_min(D_block)`, `a=M/n'=2`):
- Product `M=8,L=4,n'=4`: `m=1..4` all `1.0000000000`; `lambda_min(T_0)=0.5` all.
- Massive `m^2=1`, `M=8,L=4,n'=4`: table in §0; `T_0` full min `0.350000,0.455688,0.484951,0.494481` (`L'` min `0.7,0.911376,0.969901,0.988962`).
- Massive `m^2=1`, `M=4,L=2,n'=2`: `m=1..5`: `1.125000,1.044445,1.015164,1.004938,1.001547`; full `T_0` min `0.25,0.384424,0.450656,0.479815,0.491780`.
- Massive `M=8,m^2=0.1`: `m=1: 1.166941` (`T_0 min 0.099237`), `m=2: 1.145301` (`0.182877`).
- Massive `M=8,m^2=0.01`: `m=1: 1.196084` (`T_0 min 0.012183`), `m=2: 1.191181` (`0.024145`).
Observation: global `lambda_min(L') <<1` at small `m^2` while fibre `lambda_min(D_block)>1`; fibre compression removes the low-frequency coarse slow mode. Exact all-chaos massive-Gaussian lower bound `>=1` is `OPEN` (tempting conjecture; not proved).

## 3. 2D Z2 gauge spectra (`src/z2_exact.py`, `src/run_z2_scan.py`)
Exact gauge-orbit enumeration (fine 4x2: 512 orbits; coarse 2x1: 8 states? D=7 mean-zero), exact weights `prod_p(1+m U_p)`, exact conditional expectations; `lambda_min(D_v)` via Lanczos with residuals `<=4e-15`; reproduced earlier working reports values at m=0,0.2,0.5,0.8. Extended scan:
| `m=tanh beta` | `beta` | `lambda_min(D)` | `alpha_D` | `R_coh` | `n'^2 K_leak` | `n'^2 kappa` |
|---:|---:|---:|---:|---:|---:|---:|
| 0 | 0 | 1.000000 | 1.000000 | 0 | 0 | 0 |
| 0.2 | 0.2027 | 1.001597 | 0.998405 | 4.000 | 0.006390 | 0.006380 |
| 0.5 | 0.5493 | 1.058608 | 0.944637 | 4.000 | 0.234432 | 0.221453 |
| 0.8 | 1.0986 | 1.259672 | 0.793857 | 4.000 | 1.038690 | 0.824571 |
| 0.9 | 1.4722 | 1.314440 | 0.760780 | 4.000 | 1.257760 | 0.956879 |
| 0.95 | 1.8318 | 1.328705 | 0.752613 | 4.000 | 1.314819 | 0.989549 |
| 0.98 | 2.2976 | 1.332609 | 0.750408 | 4.000 | 1.330436 | 0.998369 |
| 0.99 | 2.6467 | 1.333154 | 0.750101 | 4.000 | 1.332615 | 0.999596 |
| 0.999 | 3.8002 | 1.333332 | 0.750001 | 4.000 | 1.333326 | 0.999996 |
`lambda_min(D)` monotone increasing to `4/3` (numerical); no low-temperature collapse in this toy. 2x2 torus: `lambda_min(D)=1` for all tested `m` (cube=whole torus, trivial leakage). Note `n'^2 K_leak` crosses `1` here: the weak 2D gauge toy does not have a universal `beta`-independent weighted constant (consistent with report), but its fibre gap remains bounded.

## 4. Wilson single-plaquette trial at product Haar (`src/wilson_trial.py`)
Exhaustive planar touch counts on large periodic torus with `M=4n'+4` confirm:
- 2x2 coarse-plaquette boundary (8 links, base set 3x3 minus corner): planar hits `(n'+1)(n'+3)`, total anchors `n'^2(n'+1)(n'+3)`, `lambda_8=(n'+1)(n'+3)/n'^2` (matches report formula `A_0`).
- 6-link `1x2` residual loop (base set full 2x3): planar hits `(n'+1)(n'+2)`, total `n'^2(n'+1)(n'+2)`, `lambda_6=(n'+1)(n'+2)/n'^2=1+3/n'+2/n'^2`.
At product Haar a single-loop character `chi_{1/2}(loop)` has `P'_x chi=0` if cube `V'_x` touches any link of the loop (single Haar matrix integral over that link vanishes), and `P'_x chi=chi` otherwise; hence `L' chi = lambda_loop chi`. The four residual loops in the `V_2` channel (`h_L,h_R,h_B,h_T` from report/M2_SHELL; multiplicities `n'^2(n'-1),n'^2(n'-1),n'^3,n'^3`) are distinct simple 6-link loops with identical `lambda_6`; their characters are orthonormal. Therefore `v = (1/n'^4)Σ_x w_x^{(2)}` is proportional to `Σ_i a_i chi(h_i)` with `||v||^2=Σ |a_i|^2`, `<v,L'v>=lambda_6 ||v||^2`, so Rayleigh quotient `lambda_6`. Moreover `v in H_v` since `Σ_x w_x^{(2)}= -n'^4 C^* g` lies in `H_v`, and gauge-invariant. Combined with `L'>=I`, `1 <= lambda_min(D_block) <= lambda_6 ->1`. Caveats: this is at `beta_W=0` product Haar and uses the leading `V_2` residual-loop geometry; all-order finite-`beta_W` Wilson is `OPEN`. For the full `L^2` product Haar, single-link pair differences show exact `lambda_min(D_block)=1`.

## 5. Block counterexamples and two RP limits (`src/checks.py §1-2`)
Exact Fractions verified:
- S1/S2 at `n'=4,8,16,100`.
- RP `rho=1/16`: exact `r=1/46, gamma=1/736, A=47/1472, C^2=675/1472^2, D=77/1472, kappa=675/3619, Lambda=675/69184, alpha_D=1472/77`.
- Fixed `V=1`, `N=16,100,1000,100000`: `rho=1/N`, `D~5/(6N)`, `alpha_D~6N/5`, `Lambda~1/(6N)`, `kappa ->1/5` with `|kappa_N-1/5|<10/N`; e.g. `N=100000: D=8.33e-6, alpha_D=1.20e5, Lambda=1.67e-6, kappa=0.200000`-scale. This is the exact `(W)`-holds-but-`alpha_D`-degenerates witness at constant-sector level.
- Together with S1 (abstract), S2, and RP fixed-aspect (`kappa=675/3619`, `W` diverges), the logical independence of `(W)`, M2 and `alpha_D` is complete at block level.
- No local finite-range non-Wilson model with persistent `kappa` is constructed here (consistent with report/135 `OPEN`); no actual-Wilson counterexample is claimed.

## 6. vMF/compression lower bound (`PROVED`/`COUNTEREXAMPLE` scope)
- Per-link inequality `L' >= I-P_e` for each fine link `e`: `PROVED` via projection monotonicity; `P'_x <= P_e` whenever `e` is in cube `V'_x`, summing over the `n'^d` anchors containing `e`. Equality/utility: average `L' >= (1/|E|)sum_e(I-P_e)`; on product Gaussian/Haar the average has eigenvalue `|S|/|E|` on monomial support `S` (single-link-supported fibre modes give `O(1/|E|)`), degenerating with torus volume. `P(I-P_e)P` has kernel vectors supported on links other than `e` in `H_v`. Thus single-link vMF gap 1 does not imply a uniform `D_block` gap.
- Correction to old vMF route (report): the heat-bath resampling kernel `P_e` has spectrum `{1,0}` (fibre gap 1); `I_d(B)/I_1(B)` belongs to the vMF convolution/random-walk operator, not `P_e`. Block Poincaré does not tensorize (report). No vMF/compression uniform lower bound is obtained; the RP Gaussian witnesses show no positivity-only substitute exists.
- Gauge compression `L^2=ran Q (+) ran P` is exact but neutral (report/204/207); pure-gauge modes cancel, physical fibre modes remain and their spectral lower bound is exactly the open target.

## 7. External sources and credit
- **Piazza & Shen**, arXiv:2610.35286 (2D SU(N) Wilson volume-uniform LSI at all beta via two-scale disintegration): methodological comparison only; 2D all-coupling, no 4D fibre-compression bound transfer.
- **Nissim**, arXiv:2510.22788 (U(N) 't Hooft mass gap, unique infinite volume, large-N): comparison only; large-N concentration is not finite-N 4D SU(2) uniform `alpha_D`.
- **report external survey** (`the working archive`, 2026-12-23): no external proof of 4D weak-coupling fibre/LSI/H2 estimate; Goldstein-Guevara scalar QED3 (`marikgoldstein/qed3-mass-gap`, Apache-2.0; Hexagon 2611.00321v2/2611.00369v2 CC-BY-4.0), Francescato 3D SU(2) Hexagon 2612.00919v3/2612.03348v2, Misumi 2612.00849, Shen 2611.39042, rStation strong-coupling LSI windows (no explicit licence; cite only) are 3D/2D/anisotropic/large-N/strong-coupling comparators, not 4D weak-coupling inputs.
- Internal credits: report/085/088/089/091/134/197/199/320/330; report/133/135/138/185 inbox reports (exact fibre-factor equivalence, product-Hermite exact blocks and `kappa_*` values; product-Hermite `kappa=1/71` at `n'=4,m<=4` is consistent with `lambda_min(D_block)=1` and `alpha_D=1` in product Gaussian); report/M2_SHELL residual-loop counts; earlier working reports RP Gaussian. No copied unlicensed external material.

## 8. Files and reproduction
All in `[redacted]/yang-mills/the working archive`:
- `REPORT.md` - this report.
- `src/gaussian_fibre.py` - Gaussian chaos `D_block` spectra; `python3 src/gaussian_fibre.py quick` (product/massive m<=3) or full m<=4.
- `src/run_gauss_extra.py` - m=4 and extra massive/reduced-torus table (~190s pure stdlib).
- `src/z2_exact.py` - exact 2D Z2 gauge orbit operator (adapted read-only from report, our slot).
- `src/run_z2_scan.py` - extended `m` scan (`4x2,n'=2`, `2x2`); ~38s.
- `src/wilson_trial.py` - 6-link/8-link Wilson loop anchor/touch count and `lambda_6` table.
- `src/checks.py` - exact Fraction checks S1/S2, RP two limits, alpha table, exact `117/110` massive first-chaos certificate.
- Logs: `logs_checks.log` (exit 0, `SUMMARY PASS=45 FAIL=0`), `logs_wilson_trial.log` (all anchor checks pass), `logs_gaussian_quick.log`, `logs_z2_scan.log`; m=4/massive-extra values reproducible via `python3 src/run_gauss_extra.py` (~190s).

## 9. Status ledger
| Claim | Label | Evidence |
|---|---|---|
| `lambda_min(D_block) >= lambda_min(S_V)=1/C_A^min`, `>=lambda_min(L')`, `alpha_D<=C_A^min`; `lambda_min(D_block)>=1/alpha_SDPI` | `PROVED` | §1 identities; exact Fraction `P^2=P` |
| Product Gaussian `lambda_min(D_block)=1` for all `m,n',L`; `alpha_D=1` | `PROVED` | §0/§2; `gaussian_fibre.py` checks |
| Massive Gaussian `m=1` `117/110` exact (`117/220` for `T0` on fibre); `m=2..4` spectra above | `PROVED` (m=1), `NUMERICAL` (m>=2) | `checks.py §4` (exact rational PSD + kernel vector, PASS); `logs_checks.log`; `gaussian_fibre.py`/`run_gauss_extra.py` |
| 2D Z2 4x2 `n'=2` `lambda_min(D)` in `[1,1.333332]`, increases with `m`, limit numerically `4/3` | `NUMERICAL` (exact weights, float eigensolve) | `run_z2_scan.py` |
| Wilson product-Haar `1 <=lambda_min(D_block)<=1+3/n'+2/n'^2` gauge-invariant trial bracket; full L2 exact 1 | `PROVED` (conditional on documented loop geometry) | `wilson_trial.py`; §4 |
| Single-link `L'>=I-P_e` per link; average degenerates; vMF heat-bath gap 1 not fibre bound | `PROVED` inequality + `COUNTEREXAMPLE` to uniform use | §6; report/199 |
| RP all-to-all fixed aspect: `alpha_D=1472/77, kappa=675/3619, W->infty` | `COUNTEREXAMPLE` class-level, exact | `checks.py §2` |
| RP all-to-all fixed `V=1,N->infty`: `alpha_D->infty, Lambda->0, kappa->1/5` | `COUNTEREXAMPLE` class-level, exact | `checks.py §2`, §5 |
| Actual 4D SU(2) Wilson uniform `alpha_D<=alpha_0`, all-`g`/all-order `(W)/M2`, intermediate tower laws | `OPEN` | no proof; no actual-Wilson counterexample |
| External Piazza-Shen 2D LSI/Nissim large-N transfer to 4D fibre margin | `OPEN` / no rigorous transfer found | §7; report |

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
