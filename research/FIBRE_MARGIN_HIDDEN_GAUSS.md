# report - P3 Breach-Adversarial: fibre-margin spectra, hidden gauge modes, and corrected Wilson loop counts

**Slot:** report (C11, P3 third independent/high-risk attack) · **Wave:** report · **Work dir:** `the working archive`.

## 0. Verdict at a glance

1. **Corrected exact product-Haar gauge-invariant fibre margin (PROVED; erratum to report).** In the base-in-cube convention (`V'_x = x+{0,...,n'-1}^4`), a unit plaquette has only **3** link-base sites (an L-shape), not a 2x2 block of 4 sites. Its exact cube-anchor count in d dimensions is `N_hit=(n'^2+2n') n'^{d-2}`, so in d=4
   \[
   \boxed{\ \lambda_{\min}(D_{\rm block}^{\rm gi})=(n'^2+2n')/n'^2=1+2/n'\ }\qquad(\beta_W=0,\ n'\ge2),
   \]
   **not** `(1+1/n')^2 = 1+2/n'+1/n'^2`. The all-fibre unit-plaquette witness remains sharp; full-space product-Haar has `lambda_min(D_block)=1` on single-link characters (hidden non-gauge-invariant modes), so the gauge-invariant slice is strictly better by `2/n'`.

2. **Corrected 6-link residual-loop constant (PROVED exact enumeration; erratum to report).** For the `1x2` six-link residual rectangle of the Wilson `V_2` flat-face channel, the planar base-site set has 5 sites (2x3 vertices minus one corner), giving planar hit count `n'^2+3n'+1=(n'+1)(n'+2)-1` and
   \[
   \boxed{\ c_h(n')=1+\frac3{n'}+\frac1{n'^2}\ }\qquad(\text{not }1+3/n'+2/n'^2).
   \]
   The 8-link 2x2 coarse-plaquette boundary count `n'^2(n'+1)(n'+3)` (`A_0=1+4/n'+3/n'^2`) is independently confirmed. Exact integers for `n'=2..12` are in `src/checks.py §B`.

3. **New 4D local-Gaussian first-chaos fibre margin and L-independence (NUMERICAL, exact alias reduction).** For the nearest-neighbour local scalar Gaussian field on a 4D torus `M=2L` with precision `A(k)=m^2+8-2 sum_i cos k_i`, block averages of side `2`, and cube side `n'=4`:
   - `lambda_min(D_block)` is **independent of even coarse side L** across `L=4,6,8,12` (exact structural reason: the minimizer is the coarse momentum `K=(0,0,0,pi)`, present for every even L, where two equal-Ritz-time aliases carry weights 1/4 each and give eigenvalue `r(k=(0,0,0,pi/2))` directly);
   - values: massless `0.626967599280585`, `m^2=0.01`: `0.6279534717656045`, `m^2=1`: `0.7044768452981846` (reproduces report values to all printed digits; new L-independence in 4D and massless limit added).
   - Along the legal 4D dyadic tower `n'=2n, L=2n+4` (massless): `n'=4: 0.6269675993`, `n'=6: 0.7389734381`, `n'=8: 0.8031061260`, `n'=10: 0.8434415894` - strictly increasing toward 1, uniformly bounded below by `0.62696`. This is the opposite of a counterexample: the tested local scalar Gaussian family is a positive uniform-margin testbed.

4. **Fibre-factor equivalence and consumer chain (PROVED algebra, independently re-derived).** With `T=n'^{-4}sum_x R_x=[[A,C],[C^*,D]]`, `W=n'^4||A^{-1/2}C^*||^2` (normalisation `T=n'^{-4}sum R_x`), `tau=||D||`, `alpha_D=1/lambda_min(D)`:
   \[
   \boxed{\ \frac{W}{\tau}\le\kappa\le\alpha_D W,\qquad
   (W)_K+\lambda_{\min}(D)\ge\lambda_0\ \Longrightarrow\ \kappa\le\frac{K}{\lambda_0 n'^2}\ }.
   \]
   With `B_c\succeq c_0A`, `beta_0=||A^{-1/2}B_cA^{-1/2}||`, `delta^2=||D^{-1}C^*S^{-1}B_c^{1/2}||^2` (`S=A-CD^{-1}C^*`), `delta^2\le\alpha_D\beta_0\kappa/(1-\kappa)^2`, so uniform `(W)_K`, `\lambda_0`, `c_0>0`, `b_0<∞`, `\kappa\le\kappa_0<1` yields the fixed-margin consumer constant `K_2=K/(\lambda_0\cdot ...)` (in coarse units `K_{n'}=\alpha_0 K_W/4` per report; sharp `\alpha_D` replaces looser `alpha`). Exact Fraction checks: S1/S2 sharpness, RP constant sector `kappa=675/3619`, `alpha_D=1472/77`, `W=675/69184`, `A=47/1472`, `D=77/1472` all pass (`checks.log §A`).

5. **Adversarial/no-go status.** Positivity/RP/full-support/gauge-invariance-alone routes do not yield uniform `lambda_min(D_block)` or M2 (S1/S2 abstract blocks; flat-fibre SU(2) `lambda_D=0`; hidden-line Ising `<=1.9e-11` at J=3; RP all-to-all Gaussian persistent `kappa=675/3619` with finite `alpha_D`; fixed-`V=1,N→∞` limit `alpha_D→∞`, `kappa→1/5`). Local scalar Gaussian first chaos and exact 2D Z2 toys keep `lambda_min(D)>=1`. No local finite-range gauge-invariant counterexample is constructed here; the hard open target is actual 4D SU(2) Wilson at `beta_W>0` all scales/intermediate laws.

## 1. Exact proof of the corrected unit-plaquette and loop counts

Fine torus `(Z_M)^d`, `M=2L`; coarse blocks of side 2; cube side `n'`; base-in-cube: a fine link with base site `s` lies in `V'_x` iff `s in x+{0,...,n'-1}^d`. For a support `S` of link base sites, `N_hit(S)=|{x: V'_x cap S != empty}|=|bigcup_{s in S}(s-[0,n'-1]^d)|`.

- **Unit plaquette.** Its four links have base sites `{(0,0),(0,1),(1,0)}` in a coordinate plane (3 sites, L-shape). In one plane axis, the anchor intervals of length `n'` ending at two adjacent coordinates have union `n'+1`; the direct planar union of the three `n'x n'` squares is `n'^2+2n'=(n'+1)^2-1` (inclusion-exclusion: one square plus one full row plus one full column of length `n'`). In the `d-2` transverse axes each fixed coordinate admits `n'` anchor starts; hence `N_hit=(n'^2+2n') n'^{d-2}`. In d=4, `N_hit/n'^4=1+2/n'`. Any nonzero gauge-invariant function has nonzero Peter-Weyl projection supported on a nonempty Eulerian link set containing a nontrivial closed walk; a simple closed walk of minimal length 4 is the unit plaquette (3 base sites); simple 6-link rectangles have planar hits `n'^2+3n'+1 > n'^2+2n'`, 8-link 2x2 boundary has `(n'+1)(n'+3) > n'^2+2n'`, and monotonicity of `N_hit` in support plus the `(n'+1)`-per-axis lower bound for cycles with larger coordinate extent gives the same lower bound. Hence `T|_{A'_0}\succeq(1+2/n')I`, and the all-fibre unit plaquette (`Qh=0`, four non-path links, checked in report convention) attains equality. This proves item 1; the earlier `(1+1/n')^2` had one extra `n'^2` plane corner anchor `(1,1)` whose cube contains no base site of the plaquette.
- **6-link residual loop.** Base sites `{(0,0),(1,0),(0,1),(1,1),(2,0)}` (5 sites). Planar union `n'^2+3n'+1`; direct enumeration `count_planar` confirms for `n'=2..12`; in 4D `N_hit/n'^4=1+3/n'+1/n'^2`.
- **8-link boundary.** 7 base sites; planar `(n'+1)(n'+3)`; confirms `A_0=1+4/n'+3/n'^2`.

All exact integer counts and formula inequalities are certified in `src/checks.py §B` (91 total assertions in final log: 81 PASS / 0 FAIL).

## 2. First-chaos Gaussian alias reduction (derivation and certified values)

For a centred Gaussian scalar with circulant precision `A`, `P'_x` conditional on exterior cube `V_x` has conditional covariance `(A_{VV})^{-1}` on the cube. For Fourier mode `k`, `<f_k,Tf_k>=n'^{-d} M^d q_{n'}(k)` and `||f_k||^2=M^d/A(k)`, giving Ritz value `r(k)=q_{n'}(k)A(k)` with
\[
q_{n'}(k)=\frac1{n'^d}\sum_{a_1,\dots,a_d=1}^{n'}\frac{\prod_i |\langle v_{k_i},\phi_{a_i}\rangle|^2}{m^2+\sum_i \lambda_{a_i}},
\quad \lambda_a=2-2\cos\frac{\pi a}{n'+1}.
\]
At coarse momentum `K in (2pi/L)Z^d`, aliases are `k=K/2+pi nu`, `nu in {0,1}^d`; coarse block weight is `w_nu=C_f(k_nu) prod_i cos^2(k_{nu,i}/2)`, and `D_block` is `P_{u^perp} diag(r_nu) P_{u^perp}` in C-orthonormal coordinates (`u=sqrt(w)/||sqrt(w)||`). `src/gauss_alias.py` implements the exact diagonal compression via the secular root (handling degenerate equal-`r` eigenspaces), and reproduces report 1D/2D/4D values to all digits. At `K=(0,...,pi)` (coarse index `m=(0,...,L/2)`, existing for every even L), `cos^2` kills all aliases except `nu=(0,...,0)` and `nu=(0,...,0,1)`, both with weight `1/4` and identical `r(k=(0,...,pi/2))`; the compressed minimum equals that common `r` (multiplicity 2 gives a direction orthogonal to `u`), explaining exact L-independence at fixed `n'`. The legal-tower table in `logs/gauss_scan.log` shows uniform lower bound (tested `>=0.6269676`) and monotone increase toward 1; no local-Gaussian counterexample.

## 3. Adversarial/block ledger and consumer constants

| Object | Exact value / behaviour | Label |
|---|---|---|
| Scalar sandwich `W/tau <= kappa <= alpha_D W` | exact sharp; S1/S2 attain sides | `PROVED` |
| S1 `A=1,C=1/n',D=1/n'^2` | `W/tau=1`, `kappa=1`, `alpha_D=n'^2→∞` | `COUNTEREXAMPLE` (abstract block) |
| S2 `A=1,C=1,D=n'^2` | `kappa=1/n'^2`, `W=n'^2→∞` | `COUNTEREXAMPLE` (abstract block) |
| RP all-to-all Gaussian `rho=1/16` | `kappa=675/3619`, `alpha_D=1472/77`, `W=675/69184`, `W=Theta(n'^2)` | `PROVED` exact / `COUNTEREXAMPLE` (nonlocal, non-Wilson) |
| RP `V=1,N→∞` | `D~5/(6N)→0`, `alpha_D~6N/5→∞`, `kappa→1/5` | `COUNTEREXAMPLE` (nonlocal) |
| Flat-fibre SU(2) law | `lambda_min(D)=0`, `alpha_D=∞` exact | `COUNTEREXAMPLE` (gauge-invariant, non-Wilson) |
| Hidden-line Ising `J=3` | `E'/Var <=1.89e-11` | `COUNTEREXAMPLE` (full-support gauge-invariant, nonlocal) |
| Product Gaussian all `m,d,n',L` | `lambda_min(D)=1` exact | `PROVED` |
| Product Haar SU(2), full space | `lambda_min(D)=1` on single-link characters | `PROVED` |
| Product Haar SU(2), gauge-invariant | `lambda_min(D^gi)=1+2/n'` (corrected) | `PROVED` |
| Wilson `6-link` residual loop | `c_h=1+3/n'+1/n'^2` (corrected) | `PROVED` exact enumeration |
| Wilson `8-link` coarse plaquette | `A_0=1+4/n'+3/n'^2` | `PROVED` exact enumeration |
| Local 4D Gaussian first-chaos tower | `0.62697, 0.73897, 0.80311, 0.84344` for `n'=4,6,8,10` | `NUMERICAL` |
| Actual 4D SU(2) Wilson uniform `lambda_min(D)>=lambda0`, `(W)`, M2, all intermediate tower laws | no proof/counterexample; strong coupling only | `OPEN` |

**Consumer constants (PROVED-CONDITIONAL algebra).** With uniform `lambda_min(D_block)>=lambda0>0` (`alpha_D<=1/lambda0`) and `(W)_K` (`W<=K`, i.e. `||sum_x w_x(g)||^2<=K n'^6 A(g)`): `kappa<=K/(lambda0 n'^2)`. In coarse-side units at tower step `n'=2n_{j-1}`, `kappa_j<=K/(4lambda0 n_{j-1}^2)<=K/(4lambda0 n_{j-1})` (for `n_{j-1}>=1`), supplying the fixed-margin Schur/Wall-II SDPI consumer with `K_2=K/(4lambda0)`; through `delta^2<=alpha_D beta_0 kappa/(1-kappa)^2` gives `delta^2<=beta_0 K/(lambda0(1-kappa_0)^2 n'^2)`. If only `R_coh<=C n'^3` is available, the same margin gives `kappa<=C/(lambda0 n')` (one power weaker but still summable against fixed margin); without `lambda0`, S1 refutes any implication from `(W)` alone.

## 4. Labels (final)

`PROVED`: exact fibre-factor sandwich/consumer algebra; corrected product-Haar gauge-invariant `lambda_min(D^gi)=1+2/n'` and full-space `1`; exact unit-plaquette/6-link/8-link anchor counts and formulas; product Gaussian `lambda_min(D)=1` (quoted/rechecked); S1/S2 and RP constant-sector Fraction arithmetic. `NUMERICAL`: 4D local Gaussian first-chaos alias spectra, L-independence table, legal-tower values. `COUNTEREXAMPLE`: S1/S2 abstract blocks; nonlocal RP Gaussian persistent leakage; flat-fibre/hidden-line non-Wilson gauge-invariant measures (quoted, scope limited; not actual Wilson). `OPEN`: actual 4D SU(2) Wilson uniform fibre margin, `(W)`, M2, all-rung/tower closure and mass gap. No a Clay-level result/a candidate result actual-Wilson claim is made.

**Credits.** Internal lineage: report/123/124/125/128/129/133/134 (fibre margin, block algebra, Gaussian alias, Z2, counterexamples), report/360/376 syntheses, report/M2_RP (coarse-loop geometry), report (RP Gaussian). External: no theorem transferred; global status per report survey (Shoal issues #8/#11; an external public claim `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` Apache-2.0; Piazza-Shen arXiv:2610.35286 2D LSI; Nissim arXiv:2510.22788 large-N; Goldstein-Guevara 3D; all `CLAIMED`/context only, no unlicensed files copied).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
