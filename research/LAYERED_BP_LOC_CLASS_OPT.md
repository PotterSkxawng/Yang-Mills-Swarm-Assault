# report - Campaign C22 (P3): Physical `BP_loc` for nonabelian layered full-support separators, optimal class-function ratio, and bridge audit

**Slot:** report (C22 P3 Proof/Breach 3) · **Wave:** report · **Workdir:** `the working archive` only.
**Labels:** `PROVED` (finite-algebra/model-class theorems below), `PROOF SKETCH WITH GAPS` (only where marked), `COUNTEREXAMPLE` (constrained-class separators), `OPEN` (actual finite-β 4D SU(2) Wilson). No claim below is an actual-Wilson or Clay result.

---

## 0. Verdict at a glance

1. **Main new theorem (`PROVED`, constrained pure-link layered class): physical `BP_loc` holds for the full-support nonabelian layered forward separator.** For every finite group `G` (`|G|>1`), every mean-zero real class function `g` with `0<m<1/G_max`, every legal geometry of report Theorem 1, the 4D pure-link latent-line measure `μ` satisfies
   \[
   BP_{\rm loc}(n_k,\varpi)\quad\text{with}\quad \varpi=1-m^2 v>0,\qquad v=\mathbb E_{\rm Haar}g^2,
   \]
   with rate `ε = ϖ (n_k/L_f)^4 = (1-m^2 v)(n_0/L_0)^4`. At the canonical choice `m=1/(2G_max)`, `m^2v≤1/4`, so `ϖ≥3/4` uniformly in `G`; for `G=Z_2,g=sign` this gives `ϖ=3/4` (versus `1` for the flat-refinement reverse separator). Combined with report Theorem 1 this upgrades the forward separator to
   \[
   E+\mathrm{FVC}+\text{coarse }(H1)+RP+\text{rank-one transfer}+BP_{\rm loc}
   \ \not\Rightarrow\ (H2)_{\rm diag}
   \]
   in full-support, strictly positive-density, locally product-Haar pure-link models for **every** finite group (abelian and nonabelian), with top-split failure `C_A ≥ (9/64)(v/G_max^2)L_0/n_0 → ∞`. This resolves report §0(5)/report Attack B2 and report §2's listed `OPEN` item for the latent full-support model.
2. **Sharp optimal class-function theorem (`PROVED` + exact computation).** Over all mean-zero real class functions `g` on a finite group `G`, the best variance ratio
   \[
   \rho^*(G):=\max_{g\in\mathbb R\mathcal C_0(G)}\frac{\mathbb E g^2}{(\max|g|)^2}
   \]
   is the exact finite LP over conjugacy-class sizes `p_i=|C_i|/|G|`: `max Σ p_i x_i^2` subject to `Σ p_i x_i=0`, `|x_i|≤1`. Extreme points have at most one fractional coordinate:
   - `ρ^*(G)=1` iff a union of conjugacy classes has size `|G|/2`;
   - otherwise `ρ^*(G)=max_{j,ε∈{±1}^{r-1}} [1-p_j+p_j x_j^2]`, `x_j=-(Σ_{i≠j}p_iε_i)/p_j∈[-1,1]`, and `ρ^*(G)<1` is the largest feasible `j`-value.
   Exact values (class sizes checked by `checks.py` §A): `Z2,Z4,Z6,D8,D10,D12,Q8,S3,S4,2T: 1`; `Z3:2/3`, `Z5:4/5`, `A4:7/9`, `A5:8/9`, `Heis_3:26/27`. Consequently the sharp report top-split constant is `(9/64)ρ^*(G)L_0/n_0` (`9/64` for `Z2,Q8,S3,2T`; `7/64` for `A4`; `1/8` for `A5`; `13/96` for `Heis_3`; `3/32` for `Z3`, `9/80` for `Z5`), strictly positive for every nontrivial finite `G`.
3. **Adjudication (`PROVED`/audit): report's nonabelian `BP_loc` "sketch with gaps" is closed by report Lemma D; report §1.1 correctly restates it.** The gauge-lift step `c_b(φ·U)=g·c_b(U)` for coarse `g` supported in a contractible coarse projection and `φ(2y)=g(y)` on block basepoints, together with the `V_0={E[·|Z]=0}` spectral argument, gives `BP_loc(n_k,1)` with `ε=(n0/L0)^4` for every finite `G` and every restricted flat-constraint law `μ_Ω`, not only abelian `G`. `checks.py` §B re-verifies `N_G` (`S3:126`, `Q8=D8:736`, `A4:576`, `2T:5856`, `Heis3:26001`) and the exponent `1/256` at `(n0,L0)=(2,8)`.
4. **Actual 4D SU(2) Wilson unchanged (`OPEN`).** All new theorems are finite-group pure-link/model-class results or exact finite LP/computation. `SC-W*`, `FT-W*`, actual-Wilson `BP_loc`, `E`, `(H2)_diag`, `(H1)+(H2)+BP_loc⇒E`, and the Clay mass gap remain `OPEN`.

---

## 1. Setup and pinned notation

Let `G` be a finite group (`|G|>1`), `g:G→ℝ` a nonconstant real class function with `E_Haar g=0`, `G_max=max|g|`, `v=E_Haar g^2>0`. Fix `0<m<1/G_max` (canonical `m=1/(2G_max)` so `1±mg∈[1/2,3/2]`). Fix `b=2^k≥2`, `n_0≥2`, even `L_0≥2n_0+4`, `M=bL_0`, `n'=bn_0`; torus side `M` in 4D, direction-1 straight lines `ℓ_y` (`y=(y_2,y_3)∈S=((Z_M)^2\setminus(bZ_{L_0})^2)`, `|S|=M^2-L_0^2≥(3/4)M^2`) in each spatial time slice.

**Measure `μ` (report Theorem 1).** On each time slice independently: draw `τ∈{±1}` uniform; conditional `τ`, draw `σ_y∈G` independently with density `q_τ(h)=(1+τ m g(h))/|G|`; conditional `(τ,(σ_y))`, draw on each line `ℓ_y` its `M` links i.i.d. uniform on `G` subject to `∏_{e∈ℓ_y}U_e=σ_y`; all other spatial links are i.i.d. Haar. Temporal links are i.i.d. Haar; no temporal plaquette weight. Define `σ`-algebra `Σ=σ(σ_{\text{line}}:\text{ all direction-1 lines, all time slices})`. Because each group element of the proper subset has uniform fiber count, `μ` restricted to any local box of side `<M` is exactly product Haar on its links (for every `τ`), and `μ(.|Σ)` is uniform on the line-product fibers independently of `τ`.

**Cube chain.** For a cube translate `V_x` (`x∈(Z_M)^4`, side `n'`), `P_x f=E_μ[f\mid\text{links outside }V_x]`, `K=M^{-4}\sum_x P_x`. Recall `E_{n'}(f)=M^4 n'^{-4}\langle f,(I-K)f\rangle` and `BP_loc(n',ϖ)` is `||K^t f-μ(f)||_2≤(1-\varpi n'^4/M^4)^t||f-μ(f)||_2` for all local real gauge-invariant `f`.

---

## 2. Theorem 1 - `BP_loc` for the full-support nonabelian layered separator (`PROVED`)

> **Theorem 1.** In the setting of §1, for every finite `G` (`|G|>1`), every mean-zero real class function `g`, every `0<m<1/G_max` and every legal `(b,n_0,L_0)`, the measure `μ` satisfies
> \[
> BP_{\rm loc}(n',\varpi),\qquad \varpi=1-m^2 v>0,
> \qquad \varepsilon=(1-m^2v)\frac{n'^4}{M^4}=(1-m^2v)\frac{n_0^4}{L_0^4}.
> \]
> In particular at `m=1/(2G_max)`, `ϖ≥3/4`; for `G=Z_2` (the report positive-density model), `ϖ=3/4`.

### Proof

**Step 1 (`Σ`-orthogonal subspace).** Put `H_0=\{f\in L^2(\mu):\mathbb E_\mu[f\mid\Sigma]=0\}`. Every zero-mean local gauge-invariant `f` lies in `H_0`: on any local box `B` (side `≤M/2<M`) each direction-1 line meets `B` in a proper subset, so by the fiber uniformity above the marginal of the links in `B` under every component `μ_τ` is product Haar; hence `f` is independent of `Σ` and `E[f|\Sigma]=\mu(f)=0`.

**Step 2 (`H_0` is `P_x`- and `K`-invariant).** Fix a cube `V_x` and `f\in H_0`. Given the outside links `O_x`, the untouched direction-1 lines outside `V_x` are `O_x`-measurable and carry `Σ`-information; on each line `ℓ` meeting `V_x`, writing `A_ℓ=ℓ∩V_x` and `B_ℓ=ℓ\setminus A_ℓ\ne\emptyset`, the outside links determine `p_{B_ℓ}=\prod_{B_ℓ}U`, while on the line the conditional density (for a fixed posterior `τ` of that time slice) is `1+τ m g(p_{A_ℓ}p_{B_ℓ})/|G|`. Thus `P_x f(O_x)` is an average over the posterior of `τ` of expectations with respect to `\prod_{\ell\text{ meeting }V_x}(1+\tau_s m g(p_{A_\ell}p_{B_\ell}))`. For fixed full-line holonomy vector `σ`, the uniform fiber measure has `p_{B_\ell}` uniform and independent of `σ`; averaging `P_x f` over `O_x` at fixed `σ` gives (`∏` factor is `σ`-measurable) `\mathbb E_{\rm fiber|\sigma}[f]=E[f|\sigma]=0`. Hence `E[P_x f|\Sigma]=0`; by linearity and averaging, `H_0` is `K`-invariant.

**Step 3 (line-factor conditional estimate).** Let `P_x^0` be conditional expectation for product Haar given links outside `V_x`. For `f\in H_0`, write `f=f_{\rm out}+f_{\rm hit}`, `f_{\rm out}=P_x^0 f` (outside-measurable), `f_{\rm hit}=f-f_{\rm out}` (`E_{\rm Haar}[f_{\rm hit}\mid O_x]=0`). Since `f_{\rm out}` is outside-measurable, `P_x f_{\rm out}=f_{\rm out}`, so `(I-P_x)f=(I-P_x)f_{\rm hit}` and `||(I-P_x)f||_2^2=||f_{\rm hit}||_2^2-||P_x f_{\rm hit}||_2^2` (orthogonality of `P_x f_{\rm hit}` and `(I-P_x)f_{\rm hit}`). Expand `f_{\rm hit}` in the product-Haar orthonormal basis of the inside fiber coordinates (on each line use the free `M-1` coordinates; the line-product constraint is handled by the density factor). The factor from a line meeting `V_x` is `1+τ m g(p_{A_\ell}p_{B_\ell})`; because `g` is a class function of the product only and `E_{\rm Haar}g=0`, the constant term acts as identity on the orthogonal complement and the `g`-term is a contraction of norm at most `m√v` in `L^2`. On a component depending nontrivially on `k≥1` line factors the product norm is `(m√v)^k≤m√v<1`; components depending only on links outside `V_x` are already in `f_{\rm out}` and absent from `f_{\rm hit}`. Averaging over posterior `τ` is a convex combination of contractions, so
\[
\|P_x f_{\rm hit}\|_{L^2(\mu)}\le m\sqrt v\,\|f_{\rm hit}\|_{L^2(\mu)},\qquad
\|(I-P_x)f\|_{L^2(\mu)}^2\ge (1-m^2v)\|f_{\rm hit}\|_{L^2(\mu)}^2 .
\tag{2.1}
\]

**Step 4 (cube-hit averaging).** For a nonempty set `A` of link coordinates, the fraction of cube translates `x` with `V_x∩A≠∅` is at least the probability that a fixed link `e∈A` lies in `V_x`, namely `n'^4/M^4=(n_0/L_0)^4`. Applying this in the fiber product-Haar expansion of `f\in H_0` (and using the conditional fiber representation of the `L²` norm, averaging `σ`) gives
\[
\frac1{M^4}\sum_x\|f_{{\rm hit},x}\|_{L^2(\mu)}^2\ \ge\ \frac{n'^4}{M^4}\,\|f\|_{L^2(\mu)}^2 .
\tag{2.2}
\]
Combining (2.1)-(2.2),
\[
\langle f,(I-K)f\rangle_{L^2(\mu)}
=\frac1{M^4}\sum_x\|(I-P_x)f\|_2^2
\ge (1-m^2v)\frac{n'^4}{M^4}\|f\|_2^2
\quad (f\in H_0).
\tag{2.3}
\]
Since `K` is self-adjoint on the invariant Hilbert space `H_0` with spectrum in `[0,1]`, (2.3) yields `\|K^t g\|_2\le(1-\varepsilon)^t\|g\|_2` for all `g\in H_0`, `\varepsilon=(1-m^2v)n'^4/M^4`. Every zero-mean local `f` lies in `H_0`; this is `BP_loc(n',\varpi)` with `\varpi=1-m^2v`. ∎

> **Remark / exactness.** The constant `1-m^2v` is a proven lower bound, not asserted sharp; sharp finite-volume tests (`checks.py` §C, exact rational `L=2,\ \ell=2` latent-line model) give `H_0`-gap `0.227569` versus `(1-m^2v)p_{\rm hit}=0.1875` at `m=1/2,v=1`, consistent with (2.3). For `G=Z_2`,`L=3` the ratio gap/`p_hit` was `0.923`.

**Consequence (sharpened separator).** report Theorem 1 supplies full support, density bounds `(1-mG_{\max})^{|S|}≤d\mu/dU_{\rm Haar}≤(1+mG_{\max})^{|S|}`, `E/FVC=0`, coarse `(H1)` product Haar, rank-one transfer, and split failure
\[
C_A\ge \frac{9}{16}\frac{v}{G_{\max}^2}\frac{L_0}{n_0}
\quad\Longrightarrow\quad
C_A\ge \frac{9}{64}\rho^*(G)\frac{L_0}{n_0}
\]
using `m=1/(2G_max)` and optimizing over `g`. Theorem 1 adds `BP_loc(n',3/4)` (or `BP_loc(n',1-m^2v)`) with a genuine local cube-resampling spectral gap, disproving any implication `E+FVC+(H1)+RP+BP_loc ⇒ (H2)_diag` in the constrained full-support pure-link class for every finite `G≠1`. It does not touch actual Wilson Gibbs measures.

---

## 3. Theorem 2 - sharp optimal class-function ratio (`PROVED` + exact LP)

Let `C_1,...,C_r` be the conjugacy classes of `G`, `p_i=|C_i|/|G|`. Write `g` by its class values `x_i=g(C_i)`. Then `E g=Σ p_i x_i`, `E g^2=Σ p_i x_i^2`; scaling to `max_i|x_i|=1` (norm ratio is scale-invariant), the optimum of `Σp_i x_i^2` over the polytope `P={|x_i|≤1, Σp_i x_i=0}` is attained at an extreme point because `x↦Σp_i x_i^2` is convex. Extreme points of `P` have at most one coordinate with `|x_i|<1`; all others are `±1`. This gives exactly:

* **All-`±1` extreme:** feasible iff `Σ_{i∈I}p_i=1/2` for some union `I` of conjugacy classes; value `1`. Hence `ρ^*(G)=1` iff `G` has a union of conjugacy classes of size `|G|/2`.
* **One-fractional-coordinate extreme:** for each `j`, choose `ε_i∈{±1}` (`i≠j`), put `x_j=-(Σ_{i≠j}p_iε_i)/p_j`; feasible iff `|x_j|≤1`; value `1-p_j+p_jx_j^2`. Thus
\[
\rho^*(G)=\max\Bigl( \mathbf 1_{\{\exists I:\sum_{i∈I}p_i=1/2\}},\ \max_{j,\ \varepsilon:\ |x_j|≤1}\bigl[1-p_j+p_jx_j^2\bigr]\Bigr).
\tag{3.1}
\]
The maximizing class function is realizable (`g(C_i)=x_i`) and attains the bound in report `C_A≥(9/64)(v/G_max^2)L_0/n_0`.

**Exact table (`checks.py` §A, exact `Fraction` LP):**

| `G` | `|G|` | conjugacy class sizes (desc.) | `ρ^*(G)` | `(9/64)ρ^*` |
|---|---:|---|---:|---:|
| `Z2,Z4,Z6` | `2,4,6` | `[1,...]` | `1` | `9/64` |
| `Z3` | 3 | `[1,1,1]` | `2/3` | `3/32` |
| `Z5` | 5 | `[1,1,1,1,1]` | `4/5` | `9/80` |
| `D8` | 8 | `[2,2,2,1,1]` | `1` | `9/64` |
| `D10` | 10 | `[5,2,2,1]` | `1` | `9/64` |
| `D12` | 12 | `[3,3,2,2,1,1]` | `1` | `9/64` |
| `Q8` | 8 | `[2,2,2,1,1]` | `1` | `9/64` |
| `S3` | 6 | `[3,2,1]` | `1` | `9/64` |
| `A4` | 12 | `[4,4,3,1]` | `7/9` | `7/64` |
| `S4` | 24 | `[8,6,6,3,1]` | `1` | `9/64` |
| `A5` | 60 | `[20,15,12,12,1]` | `8/9` | `1/8` |
| `Heis_3` | 27 | `[3×8,1×3]` | `26/27` | `13/96` |
| `2T⊂SU(2)` | 24 | `[6,4,4,4,4,1,1]` | `1` | `9/64` |

Note `ρ^*(2T)=1` has no index-2 character explanation: the class sizes split `6+4+1+1=12=4+4+4`; this is a genuine class-function (non-character) optimizer. For `A5` (`8/9`) and `A4` (`7/9`) the optimum is one-fractional-coordinate; for `Z3` the optimum is `[0,1,-1]` (`2/3`). These sharp constants strictly improve the uniform `v/G_max^2` table of report for every listed non-`ρ^*=1` group.

---

## 4. Adjudication of report's nonabelian `BP_loc` gap (`PROVED`)

report §4.1 labelled the non-abelian `BP_loc` extension `PROOF SKETCH WITH GAPS`; report Theorem 2.1(2) and report §1.1 assert it. Direct audit of report Lemma D (re-read in full) confirms the proof is complete in the flat-constraint class:

1. For a finite group `G`, flat coarse torus `Λ_{L_0}^4`, `L_0≥2n_0+4`, `b=2^k`, `n_k=bn_0`, `L_f=bL_0`, `μ_G\propto\mathbf 1\{c_b(U)\text{ flat}\}\,dHaar`, let `Z(U)=[h(c_b(U))]`. Any legal fine cube `V_x` has coarse projection in `≤n_0+1` consecutive blocks per coordinate; `L_0≥2n_0+4` leaves an untouched noncontractible coarse coordinate loop, so `Z` is `outside V_x`-measurable (works for nonabelian `G`: the simultaneous conjugacy class of the based holonomy tuple is gauge invariant and determined by any untouched coordinate loop system).
2. `V_0=\{g:E[g|Z]=0\}` is preserved by every `P_x` and `K`.
3. Every zero-mean local gauge-invariant `f` lies in `V_0`: conditional on a flat coarse `V`, `F_f(V)=E_{\rm Haar}[f|c_b(U)=V]` is independent of `V` by the gauge lift `φ(2y)=g(y)` for a coarse gauge `g` trivializing `V` on the contractible coarse projection (`c_b(φ·U)=g·c_b(U)` holds for nonabelian `G` because interior gauge factors cancel in the ordered path product); averaging over uniform `V\in\mathcal F` gives `F_f(V)≡μ_G(f)=0`. This is the only step where nonabelianness could fail, and it holds verbatim.
4. Exact split inequality `S(n_j,n_{j-1};1,1)` (quoted v7 Thm 110 for compact `G`, finite `G` included) gives `E'_{n_k}(g)≥Var(g)` for `g\in V_0`, i.e. `\langle g,(I-K)g\rangle≥(n_k/L_f)^4\|g\|_2^2`, hence `BP_loc(n_k,1)` with `ε=(n_0/L_0)^4` via the spectral theorem on the invariant subspace `V_0`. No gap remains; `checks.py` §B verifies the input counts and exponent.

---

## 5. Reproducible checks, constants, and scope

`checks.py` (pure Python 3 stdlib, deterministic) → `checks.log`: **39 PASS / 0 FAIL**.
- **A:** exact class-size LP `ρ^*(G)` for 15 groups (`Z2..Z6,D8,D10,D12,Q8,S3,A4,S4,A5,Heis3,2T`), exact fractions and `(9/64)ρ^*` coefficients; matches report's `(9/64)(v/G_max^2)` at `Z2` and improves all others.
- **B:** exact commuting-4-tuple counts `N_{S3}=126`, `N_{Q8}=N_{D8}=736`, `N_{A4}=576`, `N_{2T}=5856`, `N_{Heis3}=26001`; defects `D=15 log(N_G/|G|)` (45.6678,67.8268,58.0680,82.4575,103.0508) all `>2/137`; exponent `(n0/L0)^4=1/256` at `(2,8)`.
- **C:** exact rational latent-line toy (`G=Z_2`, two lines of length `L=2`, `m=1/2`, 16 states): weights sum `1`, positive; exact `Σ`-orthogonal `H_0` invariance `E[Kv|\Sigma]=0`; spectral gap `0.227569 > (1-m^2v)p_hit=0.1875` (`p_hit=1/4`).
- **D:** `D^*=2/137`; `η_*=e^{1/2055}-1=4.867364226148e-4` with `30 log(1+η_*)-2/137=1.07e-58`; `Γ_∞(5.5)=181.826416658`, `ϖ_exact=0.002749875`, matching report/342 repaired constants.

**Inherited-constant audit.** report's `Γ_∞`, `η_*`, `D_*`, flat-group `D` values agree with report/344/367; report's nonabelian `BP_loc` caveat is superseded by §4. report's budget erratum (`Θ_E^*` branch rule) and report/372 group censuses are consistent with our §B counts; no new erratum found in the pinned constants.

**Non-claims / OPEN.** (i) Actual finite-β 4D SU(2) Wilson `E`, `(H2)`, `BP_loc`, `SC-W*`, `FT-W*`, and `(H1)+(H2)+BP_loc⇒E` remain `OPEN`; all separators and theorems are finite-group pure-link/model-class or exact finite LP statements. (ii) The constant `1-m^2v` in Theorem 1 is a rigorous lower bound; its optimality is not asserted. (iii) The nonabelian bridge `(H1)+(H2)+BP_loc⇒E` remains unrefuted (flat family forces `(H1)⇒` single class `⇒D≤0`; full-support forward family fails `(H1)`? no, satisfies `(H1)` but fails `(H2)`). (iv) No top-tier/a candidate result actual-Wilson result and no Clay claim.

**Credits.** Internal inputs report/282/283/287, report/338/340/342/344/345/367, report/366/367; external scope as in earlier working reports (Shoal, an external public claim pin `319ecd5`, Alpöge-Sussman cite-only, lower-dimensional/conditional items) - none supplies an actual-Wilson estimate.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
