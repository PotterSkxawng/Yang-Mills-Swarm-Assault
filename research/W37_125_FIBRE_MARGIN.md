# report - E2 Exploit-Bridge: Opening 14 (R2 fibre margin `alpha_D` and `lambda_min(D_block)`)

**Slot:** report (E2 Exploit-Bridge, Opening 14) · **Wave:** report · **Date:** 2026-12-23
**Labels used strictly:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `QUOTE`, `OPEN`. Every `PROVED` statement below is algebra/finite-geometry or a theorem for a specified non-Wilson/testbed class; nothing here is an actual 4D SU(2) Wilson proof.

---

## 0. Verdict at a glance

1. **Exact Gaussian answer (`PROVED` for every Wiener chaos `m>=1`; in particular `m<=4`).** In the v7 base-in-cube geometry (fine link belongs to cube iff its base is in the cube; `T=n'^{-4}\sum_x(I-P'_x)`), for the product Gaussian fine law on a finite torus with `b=2` straight-path pairs `c_y=(\phi_{2y}+\phi_{2y+1})/\sqrt2`, `T` is diagonal in the Hermite monomial basis with eigenvalue `w(S)/n'^4=#\{cubes meeting S\}/n'^4`. Every nonconstant Hermite monomial has nonempty support `S`, and any fixed fine link lies in exactly `n'^4` cube starts, so `T>=I` on every mean-zero Wiener chaos. Therefore
   \[
   \lambda_{\min}(D_{\rm block})\ \ge 1,\qquad D_{\rm block}=PTP|_{H_v},\quad H_v\perp \text{coarse algebra}.
   \]
   Equality is exact: `He_m(\phi_0)-He_m(\phi_1)` is invariant-antisymmetric under the pair swap, hence orthogonal to every coarse function, and each term has single-link support (eigenvalue `1`). Thus
   \[
   \boxed{\ \lambda_{\min}(D_{\rm block})=1,\qquad \alpha_D=\|D_{\rm block}^{-1}\|=1\ }
   \]
   for **all** `m>=1`, all `d`, all finite `(M,L,n')`, with `n'<=M`. (Finite matrix checks in `checks.py` §B reproduce `lambda_min=1.00000000` for `m=1..4` across `M=4,6,8`, `n'=2,4`.)

2. **Erratum to the closed-link-convention Gaussian block (`PROVED` rational arithmetic).** an earlier working report §2.1/§A and repeated quotes in `report/133` used the wrong closed-link cube convention (`(n'-1)n'^3` cubes/edge; flagged as an earlier working report convention error in `TRIAGE_A.md`): their `T` eigenvalues `(n'-1)/n',(n'-1)/n',1` are not the v7 base-in-cube ones. The correct v7 eigenvalues on `(He_2(\phi_0),He_2(\phi_1),\phi_0\phi_1)` are `1,1,(n'+1)/n'`, giving
   \[
   A=D=1+\frac1{2n'},\qquad |C|=\frac1{2n'},\qquad
   \kappa=\frac1{(2n'+1)^2},\qquad \frac{\|C^*g\|^2}{A}=\frac1{2n'(2n'+1)},
   \]
   consistent with the independently verified `A(g)=2+1/n'` of `earlier working reports`. Asymptotics (`kappa~1/(4n'^2)`, `R_coh=(2/3)n'^3`) are unchanged; only the `+-1/(2n')` finite terms and constants `1/64`-type corrections may move. `checks.py` §A certifies both formulas with exact Fractions.

3. **2D Z2 exact finite spectrum (`NUMERICAL`, exact orbit enumeration).** `z2_2d.py` independently enumerates all 512 fine gauge orbits (`504`-dimensional vertical space) of the `4x2` Z2 torus with `n'=2`, v7 base-in-cube mask and Wilson weight `\prod_p(1+mU_p)`. Results (`z2_2d.log`): `m=-0.5,0,0.5,0.8` gives `\lambda_min(D_block)=1.058608, 1.000000, 1.058608, 1.259672` and `\alpha_D=0.944637,1.000000,0.944637,0.793857`. This reproduces the `m=0,0.5,0.8` values in the an earlier working report table (`1.0000,1.0586,1.2597`) despite that script's closed-link field mask (the two conventions coincide in this tiny toy spectrum), and adds the `m=-0.5` symmetric point. At `m=0` (product Haar) our general product-Haar theorem below gives `\lambda_min(D_block)>=1` in any dimension, with equality here; the `m>0` values stay `>=1` in this finite toy, but no uniform-in-`\beta` theorem for actual 4D Wilson is proved.

4. **Wilson trial / product Haar (`PROVED` at `beta_W=0`).** At `beta_W=0` (product Haar on any compact group `G`, any `d`, any `n'<=M`), expand `L^2(\mu')` in the product Haar orthonormal basis of link matrix coefficients. Every nonconstant basis function has nonempty link support `S`; `P'_x f=0` iff cube `x` meets `S`, and each fine link is in `n'^d` cubes. Hence `T>=I` on mean-zero functions, and restricting to gauge-invariant functions (`A'`, after exact compression) still gives `lambda_min(D_block)>=1`. No Wilson-specific `beta_W>0` proof and no actual-Wilson counterexample is obtained; the single-plaquette `V_1,V_2` Wilson channels of an earlier working report remain leading-order trial data only (`OPEN` for all `g`, all orders, all intermediate tower laws).

5. **vMF/compression does not supply a uniform lower bound (`PROVED` for vMF asymptotics; `OPEN` for Wilson).**
   - Exact SU(2) vMF moments on `S^3` (density `propto e^{B x_0}`, `x_0=1/2 Re Tr`):
     `E[x_0]=I_2(B)/I_1(B)`, `E[x_0^2]=1-3E[x_0]/B`; tangential per-coordinate variance `Var_tan=(1-E[x_0^2])/3 -> 1/B -> 0`, radial variance `-> 3/(2B^2)`. Table (`checks.py` §C): `B=1: Var_tan=0.2402`; `B=10: 0.0854`; `B=20: 0.0463`. Thus the **absolute** single-link conditional variance is not bounded below uniformly in `beta_W`; a vMF-based proof can only use dimensionless variance ratios (which are `O(1)` here) or inverse-covariance/mass control.
   - Gauge compression `A'=U A^c\oplus H_\perp` (report/207) is exact but neutral: `D_block` is defined on the physical fibre `H_\perp`; compression removes pure-gauge modes only and gives no positive spectral lower bound. Neither vMF nor compression closes the fibre-gap target.

6. **Block counterexamples catalogued (`COUNTEREXAMPLE`).**
   - Abstract S1/S2 (an earlier working report, rechecked `checks.py` §A): S1 `A=1,C=1/n',D=1/n'^2` has weighted constant `1`, `kappa=1`, `lambda_min(D)=n'^{-2}->0`, `alpha_D=n'^2->infinity`; S2 `A=1,C=1,D=n'^2` has `kappa=1/n'^2` but weighted constant `n'^2` unbounded. Thus neither (W) nor M2 can replace a fibre-gap hypothesis without extra two-sided `D`/`tau` bounds.
   - Hidden global fibre mode (`PROVED` finite geometry, `checks.py` §D): positive scalar law on `M=2L` ring with `x_{y,0}=\phi_y+\sigma`, `x_{y,1}=\phi_y-\sigma`, `\phi_y` iid `N(0,1)`, `\sigma=\pm1` global (or Gaussian). Coarse `c_y=(x_{y,0}+x_{y,1})/\sqrt2=\sqrt2\phi_y` ignores `\sigma`; fibre `f=\sigma` is recoverable from any complete coarse pair. For legal `n'<=M/2` every cube exterior contains a complete pair, so `P'_x f=f` for all `x`, hence `T f=0`, `D_block f=0`, `lambda_min(D_block)=0`, `alpha_D=infinity`, while the coarse `A` is nondegenerate. Tensoring with an independent gauge theory gives a positive gauge-invariant law with the same fibre null mode (not Wilson; nonlocal global sign). This refutes any positivity/gauge-invariance/compression-only uniform lower bound.
   - Persistent-leakage RP Gaussian (an earlier working report, `QUOTE`): constant vertical mode has `D_lattice` (after `rho^{-1}` rescaling) `~ (5+r)/6=77/92` at `rho=1/16`, so it is a `kappa=675/3619` obstruction, not a `lambda_min(D)->0` obstruction; recorded to avoid conflation.

7. **Bridge/transferable lemma to downstream consumers (`PROVED` conditional algebra).** With `K_W=sup_g ||sum_x w_x(g)||^2/(n'^6 A(g))<=K_0` and `lambda_0:=inf lambda_min(D_block)>0`,
   \[
   \kappa\le \frac{K_W}{\lambda_{\min}(D_{\rm block})\,n'^2}\le\frac{K_0}{\lambda_0\,n'^2},
   \]
   and with `delta^2 <= alpha_D beta_0 kappa/(1-kappa)^2` (`H2_CROSS`, report) one gets `delta^2=O(n'^{-2})` with explicit constant `beta_0 K_0/(lambda_0(1-kappa_0)^2)`. If instead only `R_coh<=C n'^3` and `lambda_min(D_block)>=lambda_0`, then `kappa<=C/(lambda_0 n')=C/(2 lambda_0 n_{j-1})`; without the fibre gap, `R_coh<=C n'^3` already gives `kappa<=C/n'` (report Prop. 3 / Cor. 102). Fibre margin cannot be dropped from the `(W)`-only route by S1; uniformity along dyadic towers/intermediate non-Wilson laws remains `OPEN` for actual Wilson.

---

## 1. Exact setup and identities

Let `\Lambda_{2L}` be the fine torus, `b=2`, coarse map `c`, `n'=2n`, cube conditional expectations `P'_x` (v7 base-in-cube: `V'_x` contains fine links whose base lies in `x+{0,...,n'-1}^d`),
\[
T:=\frac1{n'^d}\sum_{x\in\Lambda_{2L}}(I-P'_x),\qquad
T=\begin{pmatrix}A&C\\ C^*&D_{\rm block}\end{pmatrix}
\ \text{on } H_c\oplus H_v,
\]
with `Q=E[\cdot\mid c]`, `P=I-Q`, `H_v=PL^2(\mu')`. Then `D_block=PTP|_{H_v}`, `\lambda_min(D_block)=\inf_{0!=f\in H_v}\langle f,Tf\rangle/\|f\|^2`, and for `f\in H_v`,
\[
\langle f,Tf\rangle=\frac1{n'^d}\sum_{x\in\Lambda_{2L}}\|(I-P'_x)f\|^2.
\]
`D_block\succeq0`, `D_block\preceq c_0 I` with `c_0=(bL/n')^d`, and at finite torus/finite `\beta_W`, `ker T={constants}` (an earlier working report) so `\lambda_min(D_block)>0`; uniformity in `(n',L,\beta)`, tower level and intermediate law is the open question.

**Variational bridge.** For `K_W` as above (an earlier working report Prop. 1.2),
`\kappa = \sup_g \langle C^*g,D_block^{-1}C^*g\rangle/A(g) \le \alpha_D K_W/n'^2` with `\alpha_D=1/\lambda_min(D_block)`. Also an earlier working report sandwich `W/\Lambda_D \le \kappa \le W/\lambda_D` (`\lambda_D=\lambda_min(D_block)`), where `W=K_W/n'^2`; thus a uniform two-sided `cI\preceq D_block\preceq CI` makes `(W)` and `\kappa` equivalent up to constants, while a one-sided lower bound suffices for sufficiency.

---

## 2. Gaussian Wiener chaos: exact `lambda_min(D_block)=1`

**Theorem (`PROVED`).** On the product Gaussian fine law with fine variables `\phi_e` iid `N(0,1)` on a finite torus and straight-path pairs `c_y=(\phi_{2y}+\phi_{2y+1})/\sqrt2`, in the v7 base-in-cube cube geometry, for every Wiener chaos `m>=1` and every finite `(M,n')` with `n'<=M`,
\[
\lambda_{\min}(D_{\rm block})=1.
\]

*Proof.* The orthonormal Hermite monomial basis of chaos `m` is indexed by multi-indices `a=(a_e)` with `\sum a_e=m`; monomial `f_a=\prod_e He_{a_e}(\phi_e)`. Conditional expectation `P'_x` over links outside cube `x` kills `f_a` if cube `x` meets `S(a)=\{e:a_e>0\}` (some nontrivial Hermite factor has mean zero), and fixes `f_a` otherwise. Hence `(I-P'_x)f_a=1_{\{x\text{ meets }S(a)\}} f_a` and
\[
T f_a = \frac{w(S(a))}{n'^4} f_a,\qquad w(S)=|\{x\in\Lambda_{2L}: V'_x\cap S\neq\emptyset\}|.
\]
Every fine link base lies in exactly `n'^4` cubes (n' coordinate choices per axis), so `w(S)>=n'^4` for every nonempty `S`, giving `T>=I` on `L^2_0`. For `f_a` in `H_v`, `f_a` is orthogonal to constants hence `\langle f_a,Tf_a\rangle>=\|f_a\|^2`; compression `PTP` restricted to the reducing `Q`-invariant pair preserves this lower bound (`P` is orthogonal and `T` commutes with `P`? - more directly for `f\in H_v`, `\langle f,PTPf\rangle=\langle f,Tf\rangle` since `Pf=f`). Equality: for pair `(\phi_0,\phi_1)`, `f=He_m(\phi_0)-He_m(\phi_1)` is antisymmetric under `\phi_0\leftrightarrow\phi_1`; every coarse function (function of `\phi_0+\phi_1` and other pairs) is invariant under this swap, so `f\in H_v`. Each `He_m(\phi_e)` is supported on one fine link (`w=n'^4`), so `\|Tf\|` has Rayleigh quotient `1`; hence `\lambda_min(D_block)<=1`. ∎

Remarks:
- This proves the exact fibre margin for **all** `m`, including the requested `m<=4`, without numerical approximation; `checks.py` §B verifies the finite matrices `m=1..4` at `M=4,6,8` and `n'=2,4`.
- The same argument works whenever the fine measure is product and coarse variables are sums of pairs (any orthogonal 1-to-1 pairing), because single-site monomials have eigenvalue `1` and antisymmetric pair differences lie in `H_v`.
- For non-product massive/Gibbs Gaussian measures, `T` is no longer diagonal; an earlier working report finite 1D massive first-chaos scans gave `n'^2 K_leak`, `\kappa` bounded but did not report `\lambda_min(D_block)`; whether `\lambda_min(D_block)` stays uniformly bounded for massive Gaussian at all `m` is `OPEN` (not needed for the actual Wilson wall, which is not Gaussian).

---

## 3. 2D Z2 exact finite spectrum (v7 base-in-cube)

`z2_2d.py` independently implements the `4x2` fine torus (`2x1` coarse), `n'=2` site cubes, Wilson weight `\prod_p(1+m U_p)`, `m=\tanh\beta`, gauge-fixed orbit enumeration (`N_f=512` fine orbits, `N_c=4` coarse), and the v7 **base-in-cube** mask (a fine link belongs to `V'_x` iff its base site lies in `x+{0,1}^2`). It computes `\lambda_min(D_block)` by matrix-free Lanczos with full reorthogonalization on the 508-dimensional vertical space.

Results are logged in `z2_2d.log` (see reproduction section). Summary:

| `m` | `beta=atanh(m)` | `lambda_min(D_block)` | `alpha_D` |
|---:|---:|---:|---:|
| -0.5 | -0.5493 | 1.058608 | 0.944637 |
| 0.0 | 0.0000 | 1.000000 | 1.000000 |
| 0.5 | 0.5493 | 1.058608 | 0.944637 |
| 0.8 | 1.0986 | 1.259672 | 0.793857 |

This is a finite-torus toy (`512` fine orbits, `N_c=8` coarse orbits, `dv=504`); it is `NUMERICAL` (double-precision dense Lanczos, not interval-certified) and not an infinite-volume or 4D result. Note the `m=0` row `lambda_min=1` exactly matches the product-Haar lower bound; all tested rows satisfy `lambda_min(D_block)>=1` (`alpha_D<=1`). The `m=-0.5` and `m=+0.5` spectra coincide (a finite-torus Z2 symmetry in this toy). We did not run `m=0.95` to convergence (Gram-Schmidt basis tolerance failure at 500/504 vectors); larger-`beta` remains `OPEN` for exact checks.

**Product Haar anchor (`PROVED`, any `d`, any compact `G`).** At `\beta_W=0` (`m=0`), the product Haar measure has orthonormal link matrix-coefficient basis; a nonconstant basis function supported on link set `S` has `T` eigenvalue `w(S)/n'^d>=n'^d/n'^d=1`. Hence `T>=I` on all mean-zero functions and `\lambda_min(D_block)>=1` after gauge compression. The exact 2D Z2 `m=0` row should equal `1` (the infinite-dimensional/gauge-invariant minimum may be `1`).

**Wilson `beta_W>0`.** No uniform-in-`\beta` lower bound is proved for actual 4D SU(2) Wilson; no actual-Wilson counterexample is found. The single-plaquette top-step `V_1,V_2` calculations in `report/130/133` are leading-order trial-vector computations, and their product-Gaussian block constants need the base-in-cube correction of §0.2. Whether a fibre gap uniform along the dyadic weak-coupling tower/intermediate laws holds is `OPEN`.

---

## 4. vMF conditional variance and gauge compression

**Exact SU(2) vMF law (`PROVED` standard Bessel integrals; `NUMERICAL` table in `checks.py` §C).** On `S^3\simeq SU(2)`, `x_0=\frac12\Re\Tr U`, the one-link conditional density is `p_B(U)\propto e^{B x_0}`, `B=2\|S\|_{\rm op}` (Wilson staples `B\asymp 6\beta_W`, `report-*`). With `x_0=\cos\theta` and surface measure `\sin^2\theta d\theta d\Omega_2`,
\[
Z(B)=\pi I_1(B)/B,\qquad
E[x_0]=I_2(B)/I_1(B),\qquad E[x_0^2]=1-\frac{3E[x_0]}B,
\]
so `Var_tan=(1-E[x_0^2])/3 \sim 1/B` and radial `Var(x_0)\sim 3/(2B^2)` as `B\to\infty`. Table (`checks.log` §C): `B=1,5,10,20`: `E[x_0]=0.240194,0.719341,0.854185,0.925988`; `Var_tan=0.240194,0.143868,0.085419,0.046299` (and `B=0.01`: `Var_tan=0.249999`, Haar value `1/4`). This makes precise why an **absolute** single-link conditional-variance lower bound fails at weak coupling; the dimensionless ratio to total single-link variance is `O(1)` (both scale as `1/B` in the weak-coupling Gaussian regime), so any viable vMF argument must use that ratio or a mass/inverse-covariance scale.

**Compression (`QUOTE`/`PROVED`, report/207).** For gauge-invariant fine laws and equivariant `b=2` maps, `L^2(\mu')=UA^c\oplus H_\perp` and all H2 operators commute with gauge averaging; `D_block` and `\kappa` are exactly their compressions to the physical fibre `H_\perp`. Gauge compression is an exact reduction, gives no constant improvement, and the physical fibre kernel (`135L^4` linearized) plus torons and low-momentum modes remain. It neither proves nor refutes a uniform `\lambda_min(D_block)` bound; the hidden-global-mode law of §5 shows compression/gauge invariance alone cannot supply one.

---

## 5. Block counterexample catalogue

| ID | Law/block data | `\lambda_min(D_block)`, `\alpha_D` | `\kappa` / weighted | Status |
|---|---|---|---|---|
| S1 | abstract scalar `A=1,C=1/n',D=1/n'^2` | `1/n'^2 ->0`, `\alpha_D=n'^2->\infty` | weighted `1`, `\kappa=1` | `COUNTEREXAMPLE` (`PROVED` rational) |
| S2 | abstract scalar `A=1,C=1,D=n'^2` | `\lambda_min=n'^2`, `\alpha_D=1/n'^2` | weighted `n'^2` unbounded, `\kappa=1/n'^2` | `COUNTEREXAMPLE` to necessity (`PROVED`) |
| Product Gaussian | iid fine Gaussian, Hermite chaos `m>=1`, v7 base-in-cube | `lambda_min=1`, `\alpha_D=1` exactly | `K_W` finite (quadratic mode `1/4`), `\kappa~1/(4n'^2)` | `PROVED` theorem (§2) |
| Product Haar | iid Haar any compact `G`/`d`, `n'<=M` | `lambda_min>=1`; exact `1` in toys | `w_x=0`, `\kappa=0` at `\beta_W=0` | `PROVED` lower bound |
| Hidden global mode | `x_{y,0}=\phi_y+\sigma`, `x_{y,1}=\phi_y-\sigma`, `\sigma` global sign, `\phi_y` iid `N(0,1)` | `T f=0`, `lambda_min=0`, `\alpha_D=\infty` | `A` nondegenerate, `C^*f=0` | `COUNTEREXAMPLE` to universal positivity/compression bound; proof finite geometry + `checks.py` §D |
| RP block/fibre Gaussian | report `Cov=I+\frac1N J`, cube fraction `\rho` | constant-mode `D_lattice=(5+r)/6` (`=77/92` at `\rho=1/16`), bounded away from `0` | `\kappa=675/3619` persistent | `QUOTE`/`COUNTEREXAMPLE` to generic M2, not a fibre-margin counterexample |
| 2D Z2 finite torus | exact orbit enumeration, v7 base-in-cube | table in `z2_2d.log` (m=0 anchor `>=1`) | `\kappa` from report not v7 if closed-link mask | `NUMERICAL` finite toy |

The hidden-global-mode law: more explicitly, on a `d`-dimensional fine torus of side `M=2L` with `b=2` straight-path pairs on each coarse edge, let `\phi_e\sim N(0,1)` iid per coarse pair and `\sigma\in\{\pm1\}` (or `N(0,1)`) be a single global latent variable; set the two fine link variables on pair `e` to `\phi_e+\sigma,\ \phi_e-\sigma`. Then `c_e=(\phi_e+\sigma+\phi_e-\sigma)/\sqrt2=\sqrt2\phi_e` does not depend on `\sigma`, while the fibre difference `\sqrt2\sigma` is recoverable from every complete pair `(x_0,x_1)`. For legal tower geometry (`n'=2n`, `L=2n+4`, `M=4n+8`), every cube exterior contains a full pair, so `P'_x\sigma=\sigma` for all `x`, `T\sigma=0`, and `\sigma\in H_v` (orthogonal to all coarse `\phi_e` functions; for continuous Gaussian `\sigma`, use orthogonal Gaussian cancellation / same construction). This law is positive but nonlocal; it is not a Wilson/Gibbs finite-range law. Tensoring with any gauge-invariant fine law (gauge acts trivially on the scalar factor) gives a gauge-invariant positive law with the same null fibre mode.

---

## 6. Bridge: what downstream targets move, and what stays open

**Transferable Lemma (`PROVED`).** Let `D_block=PTP|_{H_v}` on any tower rung, with `\lambda_j:=\lambda_min(D_block,j)`, and `K_{W,j}:=\sup_g \|\sum_x w_x(g)\|^2/(n_j'^6 A(g))`. Then
\[
\kappa_j\le \frac{K_{W,j}}{\lambda_j\,n_j'^2},\qquad
\delta_j^2\le \frac{\beta_{0,j}\,\kappa_j}{(1-\kappa_j)^2}
\le \frac{\beta_{0,j}K_{W,j}}{\lambda_j(1-\kappa_j)^2\,n_j'^2}.
\]
Hence uniform `K_W<=K_0` and `\lambda_j>=\lambda_0` on every rung gives `\kappa_j=O(n_j'^{-2})`, `\delta_j^2=O(n_j'^{-2})`, summable `C_{B,j}` and the report/Cor. 102 consumer (mass-gap routeI fixed-margin SDPI). If `R_coh<=C n'^3` and `\lambda_j>=\lambda_0` are used instead of `K_W`, the bound is `\kappa_j<=C/(\lambda_0 n_j')`, which is still sufficient for the fixed-margin dyadic closure (Prop. 3) but not for the `C_A^0=1` no-margin variant. Without the fibre margin, `R_coh<=C n'^3` alone already yields `\kappa_j<=C/n_j'` (report sharp weakening); S1 shows `K_W<=K_0` alone cannot yield `\kappa=o(1)`.

**Downstream consumers moved / connected:** Opening 15 (weighted `(W)` vs M2: need `\lambda_min(D_block)` as the second named input alongside `K_W`), Opening 16 (`\delta^2` interpolation via H2_CROSS), Opening 13/R1 (`R_coh<=C n'^3` plus fibre factor), Opening 18/23 (compression lives on `H_\perp`; exact null-mode counterexample delimits positivity-only arguments), report Prop. 3/Cor. 102.

**What is still `OPEN` (actual 4D SU(2) Wilson):** uniform `\lambda_min(D_block)>=\lambda_0` along the dyadic tuning/all intermediate non-Wilson laws; all-`g` all-order `K_W<=K_0`; and the corresponding theorem for `\beta_W>0` Wilson after the base-in-cube correction. Our exact product-Gaussian/product-Haar lower bounds and the counterexample catalog are non-Wilson/testbed results, not actual-Wilson proofs.

---

## 7. Files, reproduction, and credits

- `REPORT.md` (this report).
- `checks.py` - pure stdlib exact rational/float checks: §A S1/S2 + corrected Gaussian invariant block; §B product-Gaussian Wiener chaos `m=1..4` `lambda_min(D_block)=1` matrix checks; §C SU(2) vMF moments; §D hidden global mode finite geometry. Output `checks.log`.
- `z2_2d.py` - independent exact 2D Z2 `4x2` gauge orbit enumeration with v7 base-in-cube mask; output `z2_2d.log`.
- Credits/inputs (read-only): an earlier working report survey + `external_research/HANDOFF.md`; an earlier working report route map; an earlier working report, an earlier working report, an earlier working report, `report/130/131/133/134`, `report/207`, `report/091`; `research/M2_LEAKAGE_PROOF.md`, `M2_SHELL.md`, `M2_RP.md`, `H2_CROSS.md`, `TRIAGE_A.md` convention adjudication; external: Piazza-Shen arXiv:2610.35286 (2D SU(N) LSI two-scale disintegration, methodological analogy only, not a 4D fibre-gap theorem), Nissim arXiv:2510.22788 (U(N) 't Hooft large-N, method comparison only), Goldstein-Guevara 3D QED3 and other report sources are context only; no external theorem used as an input. All fetched/external material was treated as data.

---

## 8. Explicit OPEN/blockers

1. Uniform `\lambda_min(D_block)>=\lambda_0` for actual 4D SU(2) Wilson at `\beta_W>0` along the dyadic tower and intermediate non-Wilson laws - `OPEN`.
2. Uniform `K_W<=K_0` (weighted coherence all-`g`, all-order) - `OPEN`.
3. 2D Z2 base-in-cube `\beta>0` table beyond the finite `4x2` toy (larger tori / exact transfer) - `NUMERICAL` finite toy only; no infinite-volume claim.
4. Whether the hidden global mode law can be made reflection-positive finite-range Gibbs (it is nonlocal; finite-range Gibbs plus mass gap expected to exclude it, but no theorem here) - `OPEN`.
5. Submission status: **submitted** via `the release process/submit_public.py --wave report --slot report --theme block --src the working archive --dest research/report.md`; private inbox file `integration/inbox/W37__W37-125__20261223T063413156539Z__fibre-margin-alpha-d-and-lambda-min-d-block-exact-gaussian-z`. Integrator `ses_d61cdc912ffefxY4f4L6SYnedJ` notified (`delivered: true`); the public repository untouched by this slot.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
