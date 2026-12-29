# Consumer-ready UV-wing resampling scope cards: Wilson-mixture normalization transfer, Z2 gauge-sector correction, and E / mass-gap / (H2) statements

## Summary card

- **Scope.** Actual 4D SU(2) Wilson `(GC*_1)`, `(BP-fail_1)`, `(CD-poly-W)`, `(CD-subexp-subseq-W)`, `(SVG-W)`, full-range and IR `(H2)_diag`, `E`/FVC, the mass gap, constructive existence and Clay remain **OPEN**. Every new statement below is a model-class theorem, exact finite arithmetic/enumeration, or a consumer-scope correction; no finite, Gaussian, mixture, constrained or toy model is presented as an actual-Wilson theorem.
- **New theorem (normalization transfer, `PROVED`, model class).** The sharpened Wilson-mixture bound `E_n^T(f)/Var_mu(f) <= 4n(n+1)^3/L^4` is stated for thickened link-neighbourhood blocks `T_x` with multiplicity `m_T=n^3(n+1)`. For the tail-cube operator `E_n^S` with `S_x={links whose tail lies in B_x}` and multiplicity `n^4` (the `n^{-4} sum_x` convention), `S_x subset T_x` gives `E_n^S(f) <= ((n+1)/n) E_n^T(f)`, hence `E_n^S(f)/Var_mu(f) <= 4(n+1)^4/L^4`. Both are strictly below the previous `128(n/L)^4` for all `n>=1`; at the UV-wing point `k=12, n=8192, L=262144` the thick/tail values are `3.816094e-6` and `3.816560e-6` versus `1/8192=1.220703e-4`.
- **General two-component mixture corollary (`PROVED`, mixture class).** For a mixture `(1-alpha)mu_1+alpha mu_2` with plaquette-density mean gap `Delta`: `E_n^T/Var <= n(n+1)^3/[alpha(1-alpha)Delta^2 L^4]` and `E_n^S/Var <= (n+1)^4/[alpha(1-alpha)Delta^2 L^4]`. Equal weights give `4n(n+1)^3/(Delta^2 L^4)` (thick) and `4(n+1)^4/(Delta^2 L^4)` (tail), improving the `64 n_0^4 Delta^{-2} 2^{-2k}` consumer contract by at least a factor 2 for every `n>=1` and a factor 16 asymptotically.
- **Erratum: 2x2 periodic Z2 gauge-invariant sector.** The finite-group report describes the gauge-invariant functions on the 2x2 periodic Z2 gauge model as the 7 nonconstant characters of three plaquette spins and calls this the gauge-invariant sector. The connected 8-edge, 4-vertex torus has cycle-space dimension `E-V+1=5` (3 plaquette cycles plus 2 winding cycles): exact enumeration gives **32 gauge orbits** and a 32-dimensional gauge-invariant algebra (31 nonconstant). Two flat configurations have identical plaquette spins `+1` and opposite winding holonomy, so the 7-dimensional plaquette-character subspace is proper. Its PSD certificate `Q_g-(1/81)C_g>=0` and ratios `{68/21, 68/25, 136/25}` are valid on that subspace, not on the full invariant sector; `a/b=1/81` is correct and the full-sector bound follows independently from the bounded-density barrier.
- **Stale-constant correction.** A wave-51 scout report still lists `128(n/L)^4=128 n_0^4 2^{-2k}` as the current Wilson-mixture constant. The current values are the thick `4n(n+1)^3/L^4` (UV closed form `(2^{k+1}+1)^3/2^{5k-3}`) and tail-cube `4(n+1)^4/L^4` bounds above.
- **Independent confirmations.** The hidden-mode variances `4/5` (SU(2) Haar trace equality), `1` (matrix equality), `4/19` (`Q_8` trace), `68/83` (binary tetrahedral trace), and the exact 2D `Q_8` constrained count `2432/4096` with `E_1=0<Var=4/19` (unconstrained `Var=1`) are re-derived exactly. The corrected H2 sample parameters are independently confirmed: Gram parameter `a=0`, `m_opt=1`, `u=2`, `r=2`, `alpha_SDPI<=1`, `K_1=1/4<=K_1^*=1/2`, `K_inf=1/2`, `log Gamma<=7/12`, `Gamma<=1.792002`, `varpi>=0.279017573`.
- **Scope verdict.** No landed wave-51 UV-wing report changes any actual-Wilson target or creates a C16 -> `E`/mass-gap/existence edge. The `E`, mass-gap and `(H2)` consumer cards retain their exact conditional statements and constants.
- **Checks.** Pure Python 3 stdlib deterministic `checks.py` -> `checks.log`: **74 PASS / 0 FAIL**, exit 0 (H2 sample arithmetic and negative control; mixture constants, transfer toy and 4D torus counts; `Q_8`/`2T`/SU(2) Haar hidden-mode moments and 2D enumeration; 2x2 Z2 orbit/subspace checks; E/mass-gap decimal constants).

## 1. Normalization transfer for the sharpened Wilson-mixture witness

Let `B_x=x+{0,...,n-1}^4` on the 4D torus `Lambda_L` (`1<=n<L`), and let `f=|P|^{-1}sum_p P_p` be the normalized plaquette action density with `P_p in [0,2]`.

- **Thick blocks:** `T_x={links with at least one endpoint in B_x}`, `|T_x|=4n^3(n+1)`, each link lies in `m_T=n^3(n+1)` sets; `E_n^T(f)=m_T^{-1}sum_x E_mu[Var_mu(f|F_{T_x^c})]`.
- **Tail-cube blocks:** `S_x={links whose tail lies in B_x}`, `|S_x|=4n^4`, each link lies in `n^4` sets; `E_n^S(f)=n^{-4}sum_x E_mu[Var_mu(f|F_{S_x^c})]`.

**Lemma (`PROVED`).** `S_x subset T_x` implies `T_x^c subset S_x^c`, hence `F_{T_x^c} subset F_{S_x^c}`. By conditional-variance contraction, `E_mu Var_mu(f|F_{S_x^c}) <= E_mu Var_mu(f|F_{T_x^c})` for every `x`. Summing,
`E_n^S(f) <= (m_T/n^4) E_n^T(f) = ((n+1)/n) E_n^T(f) <= 2 E_n^T(f)`.

The sharpened report proves `E_n^T(f) <= n(n+1)^3/L^4` (Popoviciu bound on the exact uncertain-plaquette count `a_x=6n^2(n+1)^2`). Hence `E_n^S(f) <= (n+1)^4/L^4`. For `mu=1/2 mu_0+1/2 mu_infty` (product Haar plus flat limit), `Var_mu(f)=1/4+1/(48L^4)`, so

\[
\frac{E_n^T(f)}{\operatorname{Var}_\mu(f)}\le\frac{4n(n+1)^3}{L^4},
\qquad
\frac{E_n^S(f)}{\operatorname{Var}_\mu(f)}\le\frac{4(n+1)^4}{L^4}.
\]

For a general two-component mixture with mean gap `Delta` and weight `alpha`, `Var_mu(f)>=alpha(1-alpha)Delta^2`, giving `E_n^T/Var <= n(n+1)^3/[alpha(1-alpha)Delta^2 L^4]` and `E_n^S/Var <= (n+1)^4/[alpha(1-alpha)Delta^2 L^4]`. These are mixture/model-class statements; a single finite-`beta` SU(2) Wilson measure is untouched.

## 2. Errata and scope corrections

### 2.1 2x2 periodic Z2 gauge-invariant sector

On the 2x2 periodic Z2 lattice (4 vertices, 8 edges), the cycle space has dimension 5: three independent plaquette cycles and two noncontractible winding cycles. Exact enumeration (`checks.py`) gives: 16 vertex gauge transformations; every edge configuration has orbit size 8 (global `-1` stabiliser); **32 gauge orbits**; the gauge-invariant algebra has dimension 32 (31 nonconstant); the weight `r=prod_p(1+t s_p)`, `t=1/2`, has range `[1/16,81/16]` and `a/b=1/81`; 8 admissible plaquette patterns; two flat configurations share all plaquette spins `+1` but differ in winding holonomy. Therefore the 7-dimensional plaquette-character subspace is proper and its PSD certificate cannot certify the full gauge-invariant sector. The full-sector bounded-density bound follows independently from the bounded-density barrier theorem; the full-sector exact `lambda_1` is a separate computation not claimed here.

### 2.2 Stale mixture constant

The wave-51 scout report's consumer constant list still carries `128(n/L)^4=128 n_0^4 2^{-2k}` (`1/8192, 1/131072, 1/536870912` at `k=12,14,20`). Consumers should replace it with `4n(n+1)^3/L^4` (thick blocks) or `4(n+1)^4/L^4` (tail-cube blocks), or mark the old value historical. The DAG contract `64 n_0^4 Delta^{-2} 2^{-2k}` remains valid but is superseded by the general mixture corollary above.

### 2.3 H2 sample-card parameter correction (independent confirmation)

Identifying the parameter `a` in `K_1^*=n_0(1-a)^2/[4(1+a)]` with `alpha_SDPI=u-m=1` would give `K_1^*=0<K_1=1/4`, inconsistent with the displayed sample. The sample uses the boundary parameter `a=0`, `m_opt=1-a=1`, `u_0=1`, `u=u_0+m=2`, `r=2`, `alpha_SDPI<=u-m=1`; all numbers survive: `K_1=a_0K_W/8=1/4`, `K_1^*=1/2`, `K_inf=K_0+rK_1=1/2`, `log Gamma<=2K_inf/n_0+8rK_1^2/(3n_0^2)=7/12`, `Gamma<=e^{7/12}<=1.792002`, `varpi>=0.5e^{-7/12}=0.279017573...`. The covariance exponent from the quoted covariance theorem is `|Cov|<=C(1+r)e^{-c_varpi r/(2n)}` with `c_varpi=16 varpi/(625e^2)` for `r>=6n-4`.

## 3. Consumer-ready cards

### 3.1 `(H2)` card (`PROVED-CONDITIONAL` on quoted Cor. 166/102 and full-range `(H2)_diag`)

Definitions on the 4D torus: `E_n^mu(f)=n^{-4}sum_x E_mu Var_mu(f|F_{V_x^c})`, `lambda_n(mu)=inf E_n^mu(f)/Var_mu(f)` over bounded gauge-invariant nonconstant `f`, `BP_mu(n,varpi) <=> E_n^mu(f)>=varpi Var_mu(f)`, `(GC*_1) <=> lambda_{n_k}(mu_k)->0`.

If the straight-path dyadic tower satisfies all split inequalities `S(n_j,n_{j-1};C_{A,j},C_{B,j})` for every `k>=12`, every `0<=beta_k<=k+2`, every even `L_{0,k}` in the Cor. 166 range and every rung `1<=j<=k`, with `C_{A,j}<=C_A<infty` and `prod_{i=j}^k C_{B,i}<=Gamma<infty`, then for every even `k>=12`

\[
\lambda_{n_k}(\mu_k)\ge\varpi=\frac{\min(1/2,1/C_A)}{\Gamma}>0.
\]

This forbids `(GC*_1)`, `(BP-fail_1)`, `(CD-subexp-subseq-W)` and `(CD-poly-W)` (the last two via the covariance decay bound above). It does not prove `(H2)_diag`; full-range `(H2)_diag` and IR/Smith-matched `(H2)_diag` are distinct open leaves with no proved implication. With the repaired gap theorem and a Def.-44 diagonal limit plus bounded/AC observable regularity, the continuum gap constant is `m_*^{imp}=varpi/(16e^2 ell)>=0.00236005/ell` for the sample constants. Actual Wilson's density ratio to product Haar is `a/b=e^{-12 beta_W L^4}` (explicit all-minus-plaquette configuration; at `k=12` exponent `168*2^72=793357569122100395900928`), so bounded-density/Gaussian comparisons are vacuous there and any comparison route needs `(m_k/M_k)(a_k/b_k)->0` (`kappa_kR_k->infty`); free Maxwell has `m/M>=1/L_k^2` and gives the `(SVG-W)` exponent ceiling `gamma<=6`.

### 3.2 `E` card (open for Wilson)

`D_N(h;S)=16 log Z_N(S)-log Z_N(2S)`; `E` asserts `exists l_0,K` with `D_N(h;l_0)<=2/137` for all `N>=K`. Certified consequences: `C_*=1708/25`, `q=C_*delta_0<=3416/3425`, `delta_{j+1}<=C_*delta_j^2`, `delta_j<=C_*^{-1}q^{2^j}`; uniform dyadic-torus gap `>=l_0^{-1}log(3425/3416)=0.002631195788.../l_0`; fixed-box `q_*=0.000913242517`, zero-flux gap `6.998509086/l_0`, flux gap `8.943506409/l_0`, area coefficient `6.999421912`; `2/137` is `59.81x` weaker than `1/4097`; gap plus trivial twists do not imply `E` (single neutral mode at `7/l_0` gives `D=0.0273315>2/137`). Resampling barriers give zero arrow to `E`/FVC; no resampling constant enters `2/137` or the FVC thresholds.

### 3.3 Mass-gap card (`PROVED-CONDITIONAL` on `E` plus existence/OS interface)

`E => Lemma 10.75 => Proposition 10.76 (uniform gap plus thermal) => Hypothesis 10.16 => ker H=C Omega, spec H subset {0} U [m_{l_0},infty)`. Uniform dyadic family constant `m_{l_0}=l_0^{-1}log(1/(C_*delta_0))>=0.002631195788.../l_0`. The sharper fixed-box constants `6.998509/l_0` and `8.943506/l_0` hold on the fixed box only and must not be quoted as the uniform dyadic or continuum gap. No resampling model theorem supplies `E`, `(H2)` or the mass gap.

### 3.4 Model-class barrier table

| Result | Label | Statement / constant | Scope |
|---|---|---|---|
| Gaussian all-chaos | `PROVED` | `E_n(f)>=(m/M)Var(f)`, sharp `m/M` | centered Gaussian `mI<=C<=MI`, all `f in L^2` |
| Bounded density | `PROVED` | `E_n^mu(f)>=(a/b)Var_mu(f)`; composition `(m/M)(a/b)` | product/Gaussian reference, `0<a<=dmu/dnu<=b` |
| Smooth isotropic | `COUNTEREXAMPLE` / `PROVED` | bounded `clip(x_1,-2,2)` witness `E_1/Var<=(3eps^2+eps^4)/0.936158->0`, `Cov=(1+eps^2)I` | abstract R^3 family |
| Parity boundary | `COUNTEREXAMPLE` | `a=0,b=2,Cov=I_N,lambda_1=0`, `N>=2` | abstract bits |
| Wilson mixture | `PROVED` mixture | thick `4n(n+1)^3/L^4`, tail `4(n+1)^4/L^4`, general `4n(n+1)^3/(Delta^2 L^4)`; hidden modes `4/5,1,4/19,68/83` | mixture / constrained testbed, not pure Wilson |
| 2x2 Z2 gauge | `PROVED` subspace / correction | 32 orbits, 31-dim gauge-invariant algebra; 7-dim subspace PSD valid; `a/b=1/81` | finite toy |

## 4. Labels

`PROVED`: normalization transfer lemma, general mixture corollary, exact arithmetic and enumerations, Z2-sector and stale-constant corrections, hidden-mode replication. `PROVED-CONDITIONAL`: `(H2)` endpoint and conditional no-go on quoted Cor. 166/102/Theorem 64 and full-range `(H2)_diag`; continuum gap on the additional Def.-44/regularity inputs; mass-gap chain on `E` plus existence/OS interface. `COUNTEREXAMPLE`: parity, smooth isotropic, mixture, hidden-mode and Z2 testbed models only. `OPEN`: actual 4D SU(2) Wilson `(GC*_1)`, `(BP-fail_1)`, `(CD-poly-W)`, `(CD-subexp-subseq-W)`, `(SVG-W)`, `(H2)_diag`, `E`, mass gap, existence, Clay.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
