# Sharp product-Haar margins for the 4D Wilson cube-resampling Poincare inequality: exact all-tori (H1) endpoint at zero coupling and the positive-coupling obstruction

## Integrator card

- **Claims / labels.** (1) `PROVED` (actual 4D SU(2) Wilson measure at `beta_W = 0`, every finite 4D torus `Lambda_L` with `L` even, `L >= 2n+4`): the sharp constants of both `BP(n,varpi)` (all gauge-invariant `L^2` functions) and `BP_loc(n,varpi)` (local gauge-invariant functions) are exactly
  `varpi_* = (1 + 1/n)^2`.
  The lower bound holds for every real gauge-invariant `f`; equality is attained by a single-plaquette trace `f(U)=Re Tr U_p`, for which `E_n(f)/Var_mu(f) = (1+1/n)^2`. (2) `PROVED` (actual Wilson at `beta_W=0`, all-tori `(H1)`): the straight-path block pushforward of product Haar is product Haar; the coarsest block law satisfies `BP(n0,varpi0)` on every torus with the sharp constant `(1+1/n0)^2`, and the fine-scale `BP_loc(n',varpi)` margin is `(1+1/n')^2` for `n'=b n0`. (3) `PROVED` audit: the inherited zero-coupling values `1` (v7 Prop. 67/Cor. 74) and the reading of `varpi=1` as a sharp/optimal `BP_loc` margin are not sharp; at `n=2` the true value is `9/4`, a factor `2.25` above `1` and `4.5` above `1/2`. (4) `OPEN`: actual-Wilson `beta_W>0` all-tori `(H1)`, `BP(n0,varpi)`, and `BP_loc` margins remain open; the product-Haar proof fails at `beta_W>0` at an exact step (exterior orthogonality of ANOVA components is lost), and the shortest locked missing lemma remains the uniform posterior score-covariance column-sum bound (`GS2-W`) / reference-`zeta` mixing.
- **Scope.** The new sharp theorems are actual-Wilson statements at `beta_W = 0` (where the Wilson measure is the actual product-Haar lattice gauge measure), not model-class separators; no positive-coupling, continuum, mass-gap, or Clay claim is made. Positive-coupling status is recorded as `OPEN`.
- **Constants.** `(1+1/n)^2`; exact values `n=2: 9/4`, `n=3: 16/9`, `n=4: 25/16`, `n=8: 81/64`, `n=10: 121/100`, `n=16: 289/256`; Cor. 74 rate `alpha_n = |beta|(18n-3)/((4-18|beta|)n^2)` for `|beta|<2/9`; Cor. 166 finite-torus ceiling `L <= exp(2^k/(17k))` for `k>=12`, `0<=beta<=k+2`; posterior `eta_{b-2}=48(1+6beta)^2(4beta/(4beta+1))^{b-4}`, `K_b=6beta eta/(1-eta)`, `h_{b-2}=((36beta^2+6beta)eta/(1-eta))+(6beta eta/(1-eta))^2`.
- **Files.** `REPORT.md` (this file), `CLAIM.md`, `checks.py` (pure Python 3 stdlib, deterministic), `checks.log` (**196 PASS / 0 FAIL**, exit 0).
- **One-line public summary.** At zero coupling the 4D SU(2) Wilson cube-resampling Poincare margin is exactly `(1+1/n)^2`, giving the sharp all-tori `(H1)` endpoint and showing the standard `varpi=1` and `varpi=1/2` baselines are not optimal; positive coupling stays open.
- **Opening exploited.** earlier report/370/492 `BP_loc`/`(H1)` separator margins (with the "no margin left at `varpi=1`" reading), earlier report/239 sharp-constant methodology, and v7 Def. 62/83, Thm. 84(ii), Prop. 67/Cor. 74, Prop. 168/Cor. 166 baselines.
- **Ledger item moved.** C08-L2 (`Actual-Wilson (H1) all tori, BP(n0,varpi), and BP_loc margins`): `beta_W=0` endpoint moved from unrecorded/underestimated to `PROVED` with exact sharp constants `(1+1/n)^2` (all tori, `(H1)` and both `BP`/`BP_loc`); inherited constant `1` corrected as non-sharp; `beta_W>0` remains `OPEN` with the exact route obstruction and missing lemma named. `C08-L2` ledger status: `beta=0 PROVED / beta>0 OPEN`.

---

## 0. Result summary

1. **Theorem 1 (`PROVED`; actual Wilson `beta_W=0`, all tori).** Let `mu` be product Haar on the links of `Lambda_L^4`, `L` even `>=2n+4`, `n>=2`. For every real gauge-invariant `f in L^2(mu)`,
   \[
   E_n(f):=\frac1{n^4}\sum_x \int |f-P_x f|^2\,d\mu \;\ge\; \Bigl(1+\frac1n\Bigr)^2 \operatorname{Var}_\mu(f).
   \]
   The same holds for `BP_loc` with `f` local; the constant is exact and attained by `Re Tr U_p` on a plaquette. Hence the optimal constants are
   \[
   \boxed{\ \varpi_{\rm BP}(n;0)=\varpi_{\rm BP,loc}(n;0)=\Bigl(1+\frac1n\Bigr)^2\ }.
   \]
2. **Theorem 2 (`PROVED`; actual Wilson `beta_W=0`, all-tori `(H1)`).** For any straight-path block map with block side `b>=2`, the pushforward `mu^{(0)}=(c_b)_*\mu` of product Haar is product Haar on the coarse torus `Lambda_L^4`. Therefore on every torus `L` the coarsest block law satisfies `BP(n_0,\varpi_0)` with exact constant `(1+1/n_0)^2`, and the actual-Wilson zero-coupling `(H1)` all-tori condition holds with sharp `varpi_0=(1+1/n_0)^2`. The fine-scale `BP_loc(n',\varpi)` margin at `n'=b n_0` is exactly `(1+1/n')^2`.
3. **Audit (`PROVED` arithmetic).** The standard `beta=0` value `varpi=1` (v7 Prop. 67; limiting Cor. 74 bound `1-alpha_n -> 1`) is a valid but strictly non-sharp lower bound: `(1+1/n)^2 > 1` for every finite `n`, with ratio `9/4` at `n=2`. Likewise `varpi=1` in the layered `BP_loc` model-class statements is a sufficient lower bound, not a sharp/no-margin-left constant; the true product-Haar benchmark is `(1+1/n')^2`.
4. **Positive coupling (`OPEN`).** For `beta_W>0` the product-Haar ANOVA identity fails because correlated exterior conditioning gives `P_x f_B != 0` for cube-intersecting ANOVA components; gauge invariance/cycle support alone does not bound `E_n`. No actual-Wilson proof or counterexample is produced for `beta_W>0`. The shortest locked route is the posterior score-covariance column-sum bound of Prop. 168 (finite-torus Cor. 166 range and strong-coupling windows only; reference `zeta` mixing along the tuning `GS2-W` open).

---

## 1. Definitions and setting

On `Lambda_L^4` (`L` even, `L>=2n+4`), for a real gauge-invariant `f in L^2(mu)` and a cube `V_x` of side `n` (links with base point in `x+[0,n)^4`), let `P_x f = E_mu[f | sigma(links outside V_x)]`, `E_n(f)=n^{-4} sum_x mu(|f-P_x f|^2)`. Then (v7 Def. 62/83; `E_n(f)=L^4/n^4 <f,(I-K)f>` with `K=L^{-4}sum_x P_x`):
- `BP(n,varpi)`: `varpi Var_mu(f) <= E_n(f)` for every real gauge-invariant `f in L^2(mu)`.
- `BP_loc(n,varpi)`: the same for every real local gauge-invariant `f` supported in a box of side `<=L/2`.

At `beta_W=0`, the 4D SU(2) Wilson measure `mu` is the actual product Haar measure `dU` on all `4L^4` links. Let `f=sum_{B subset E} f_B` be its coordinate ANOVA decomposition: `f_B` is the orthogonal projection kernel depending on links `B`, mean zero in every `e in B`; `Var_mu(f)=sum_{B != empty} ||f_B||_{L^2(mu)}^2`.

---

## 2. Theorem 1 and proof (`PROVED`)

### 2.1 Lemma A (cycle support of gauge-invariant ANOVA components)

For every `B != empty` with `f_B != 0`, the graph with edge set `B` (edges = lattice links, vertices = lattice sites) has degree at least `2` at every incident vertex; in particular every connected component of `B` contains a cycle.

*Proof.* Because `f` is gauge invariant and each coordinate conditional projection commutes with the gauge action (gauge transformations act within individual link coordinates and preserve product Haar), each `f_B` is gauge invariant. On the other hand `f_B` is mean zero in every `e in B`. Suppose a vertex `v` is incident to exactly one link `e in B`. Gauge transformation at `v` alone acts on `U_e` by left or right multiplication by an arbitrary `g in SU(2)` (depending on orientation) and fixes all links in `B\{e}`. Invariance forces the conditional function `f_B(U_e, .)` (for fixed other links) to be invariant under all left (or right) translations, hence constant in `U_e`; zero conditional mean in `U_e` then makes it zero, contradicting `f_B != 0`. Thus every incident vertex has degree `>=2`; any finite nonempty graph with minimum degree `>=2` contains a cycle. ∎

### 2.2 Lemma B (anchor count)

Let `B` be a nonempty link subset whose base-point graph has minimum degree `>=2`. On `Lambda_L^4` with `L>=2n+4`, the number `N(B)=#{x in Lambda_L^4 : V_x cap B != empty}` satisfies
\[
N(B)\ge (n+1)^2 n^2.
\]
Equality holds iff the base points of `B` are the four corners of a unit plaquette (two adjacent values in each of two coordinate directions, one value in the other two coordinates).

*Proof.* A cycle in the 4D hypercubic torus is either (i) non-contractible: its projection on at least one coordinate winds around `Z/LZ`, so its base points cover all `L` values in that coordinate; the number of length-`n` cyclic intervals meeting them is `L`, and at least `n` in each other coordinate, giving `N(B)>=L n^3 >= (2n+4)n^3 > (n+1)^2 n^2`; or (ii) contractible: a simple hypercubic cycle uses at least two coordinate directions, and in each used direction its base-point coordinate set contains at least two distinct values. Any subset of `Z_L` with at least two values meets at least `n+1` length-`n` cyclic intervals (minimum for two adjacent values: anchors `-n+1,...,1`), and any singleton meets `n` intervals. Thus `N(B) >= (n+1)^2 n^2`. Additional links or vertices can only enlarge the anchor set; equality is achieved by the four corners of a unit plaquette. ∎

### 2.3 Proof of Theorem 1

Under product Haar, for each cube `V_x` and ANOVA component `f_B`:
\[
P_x f_B = \begin{cases} f_B & B\cap V_x=\emptyset,\\ 0 & B\cap V_x\ne\emptyset,\end{cases}
\]
because when `B∩V_x` contains a link `e`, integrating `f_B` over `U_e` at fixed all other links gives zero. Orthogonality of the ANOVA components gives, for every cube `x`,
\[
\mu|f-P_x f|^2=\sum_{B:\,B\cap V_x\ne\emptyset}\|f_B\|_2^2.
\]
Summing over all `L^4` anchors and using Lemma B:
\[
E_n(f)=\frac1{n^4}\sum_{B\ne\emptyset}\|f_B\|_2^2 N(B)
\ge \frac{(n+1)^2 n^2}{n^4}\sum_{B\ne\emptyset}\|f_B\|_2^2
=\Bigl(1+\frac1n\Bigr)^2\operatorname{Var}_\mu(f).
\]
This proves the lower bound for BP and BP_loc.

*Sharpness.* Let `f(U)=Re Tr U_p` for a fixed unit plaquette `p` (four links). For SU(2), `f` is real, gauge invariant and local (box side 2; for `L>=2n+4>=8` and `n>=2`, `2<=L/2`). It has zero conditional mean in each single plaquette link, so its ANOVA decomposition is a single component `B=p`; `Var_mu(f)=1` (for SU(2), `int (Re Tr U)^2 dU = 1`; for a general compact group `int (Re chi)^2 = 1` with proper normalization). Its base points are the four corners of a unit plaquette, so `N(B)=(n+1)^2 n^2` and
\[
\frac{E_n(f)}{\operatorname{Var}_\mu(f)}=\frac{(n+1)^2 n^2}{n^4}=\Bigl(1+\frac1n\Bigr)^2.
\]
No larger constant can hold, so `(1+1/n)^2` is exact for both BP and BP_loc. ∎

*Remark.* The same proof gives `(1+1/n)^2` for every dimension `d>=2` and every compact/finite gauge group admitting a nonconstant gauge-invariant function (minimal cycle is still a plaquette); the 4D SU(2) case is the actual-Wilson `beta_W=0` statement.

---

## 3. Theorem 2: zero-coupling all-tori `(H1)` and margins (`PROVED`)

At `beta_W=0`, for the straight-path block map with side `b>=2`, the `b` fine links along every block path are disjoint across coarse links and i.i.d. Haar; their ordered products are independent Haar on the coarse torus. Hence `mu^{(0)}=(c_b)_*mu` is exactly product Haar on `Lambda_L^4` (same proof in all four directions). Applying Theorem 1 on the coarse torus at cube size `n_0`:
\[
\operatorname{BP}(n_0,\varpi_0)\text{ for }\mu^{(0)}\quad\Longleftrightarrow\quad \varpi_0\le \Bigl(1+\frac1{n_0}\Bigr)^2
\]
for every even `L>=2n_0+4`. Thus the coarsest-scale `(H1)` hypothesis holds on all tori at `beta_W=0` with exact sharp `varpi_0=(1+1/n_0)^2`, uniform in `L,b,k`. The fine-scale `BP_loc(n',varpi)` margin is sharp at `(1+1/n')^2`, and `BP(n_0,varpi)` on the fine torus is sharp at `(1+1/n_0)^2`.

**Comparison with inherited baselines (exact `Fraction` arithmetic, `checks.py` S1).**

| `n` | exact `(1+1/n)^2` | v7 `beta=0` bound `1` | Cor. 166/Prop. 168 `1/2` | ratio exact/1 |
|---:|---:|---:|---:|---:|
| 2 | `9/4 = 2.25` | 1 | `1/2` | `9/4` |
| 3 | `16/9 = 1.777...` | 1 | `1/2` | `16/9` |
| 4 | `25/16 = 1.5625` | 1 | `1/2` | `25/16` |
| 8 | `81/64 = 1.265625` | 1 | `1/2` | `81/64` |
| 10 | `121/100 = 1.21` | 1 | `1/2` | `121/100` |
| 16 | `289/256 = 1.12890625` | 1 | `1/2` | `289/256` |

For v7 Cor. 74, `alpha_n(beta)=|beta|(18n-3)/((4-18|beta|)n^2)` (the formula gives `0<alpha_n<1` on the tested range `beta in {0,1/100,1/50,1/20,1/10,1/8}`, `n in {2,3,4,10}`; for `beta=1/5` the `n=2` rate formula exceeds `1`, an inherited feature of the crude Cor. 74 bound, not a contradiction), the bound `1-alpha_n(beta)` tends to `1` as `beta->0` and is strictly below the exact `beta=0` value for every tested `(beta,n)` (`checks.py` S1). Hence at `beta_W=0`:
- the inherited `1` and `1/2` bounds are valid but far from sharp (up to `2.25x`/`4.5x` at `n=2`);
- any statement that `varpi=1` is the sharp/no-margin-left `BP_loc` endpoint is false at product Haar; the sharp endpoint exceeds `1` for every finite `n>0`.

---

## 4. Positive coupling `beta_W>0`: exact route obstruction and ledger verdict (`OPEN`)

### 4.1 Why the product-Haar proof stops at `beta_W=0`

For a correlated gauge-invariant measure `mu` (`beta_W>0`), coordinate conditional projections still commute with gauge transformations, so Lemma A (cycle support of nonzero gauge-invariant ANOVA components) survives. What fails is the key equality in §2.3: for `B∩V_x!=empty`, `P_x f_B = E_mu[f_B | links outside V_x]` need not vanish, because links in `B∩V_x` are correlated with exterior links. Consequently
\[
E_n(f)=\frac1{n^4}\sum_x \sum_{B,B'}\langle f_B-P_x f_B,\ f_{B'}-P_x f_{B'}\rangle
\]
has nonzero exterior-leakage cross terms; the product-Haar identity `E_n(f)=n^{-4} sum_B ||f_B||^2 N(B)` is false in general. This is the exact obstruction to extending Theorem 1 to `beta_W>0` by the cycle/ANOVA method. (It is also why single-link/small-score bounds cannot imply the all-tori collective bound: the leakage is a collective exterior covariance.)

### 4.2 What is actually proved at `beta_W>0` (line-locked)

- All-tori `(H1)` is `BP(n_0,varpi_0)` for the coarsest straight-path block law `mu^{(0)}_{k,L}` for every `L` in the infinite set `L_k`. For SU(2), v7 Prop. 168 reduces it to the posterior score-covariance column-sum bound
  \[
  \sup_{V,X,Y}\sum_{e\ne j}|\operatorname{Cov}_{\pi_V}(a_e^X,a_j^Y)|\le \frac{1-h_{b-2}}{3}
  \]
  on all even tori. Only the entrywise bound `|Cov|<=K_b^2` is available in general; its row sum has the volume ceiling `4L^4 K_b^2`.
- Proved all-tori ranges: strong coupling `beta_W<2/9` (v7 Remark 150/Cor. 74); conditional polymer posterior expansion `beta_W<0.00453`; finite-torus Cor. 166 range `k>=12`, `0<=beta_W<=k+2`, `L<=e^{2^k/(17k)}` (sharpened `L <= (96 B_W^2 eta_{b-2}^2)^{-1/4}`). Current checks evaluate the finite ceilings at `k=12,16,20`: `log10 L_max = 2^k/(17k ln 10) = 8.7200, 104.6394, 1339.3846` (finite, not all tori); posterior `log eta_{b-2}` at `beta=k+2` is `-59.67, -890.65, -11834.75` (huge tilt margin), while the reference `zeta` mixing at `beta~k` is the open wall (`GS2-W`).
- `BP_loc` at positive coupling controls only local functions; it does not control global/holonomy-sector functions. In the constrained pure-link flat-coarse family with more than one holonomy orbit, `BP_loc(n_k,1)` holds while full `BP` and `(H1)` fail (`QUOTE` from earlier report Theorem 1); in layered full-support models `(H1)` and `BP_loc` hold while `(H2)` fails. These model-class separators do not decide actual-Wilson `beta_W>0` `(H1)`/`BP`/`BP_loc`; they identify the missing Wilson input as collective exterior/holonomy mixing (reference `zeta` decay), not local smoothing.

### 4.3 Ledger verdict for C08-L2

- `beta_W=0`: `(H1)` all tori, `BP(n_0,varpi_0)`, `BP(n_0,varpi)` on the fine torus, and `BP_loc` margins are `PROVED` with exact sharp constant `(1+1/n)^2`; inherited `1` and `1/2` are non-sharp lower bounds.
- `beta_W>0`: `(H1)` all tori, `BP(n_0,varpi_0)`, and `BP_loc` margins remain `OPEN`; no actual-Wilson proof or counterexample here. The shortest locked missing lemma is the uniform posterior score-covariance column-sum bound (reference-`zeta` spatial mixing `GS2-W`) for all tori; the exact obstruction to the product-Haar route is the exterior-leakage cross term above. No continuum/top-tier/a candidate result/Clay claim is made.

---

## 5. Certified exact checks (`checks.py` → `checks.log`, 196 PASS / 0 FAIL, exit 0)

- **S1.** Exact `Fraction` table `(1+1/n)^2` for `n=2..16`; strict `>1`, `>1/2`; Cor. 74 `alpha_n(beta)` exact at `beta in {0,1/100,1/50,1/20,1/10,1/8}`, `n in {2,3,4,10}`: `0<=alpha<1`, `1-alpha < (1+1/n)^2`; exact `9/4−1=5/4`, `9/4−1/2=7/4`.
- **S2.** Brute-force exact 4D torus anchor counts for a plaquette on `L=2n+4`, `n=2..5`: count `=(n+1)^2 n^2`, fraction `=(1+1/n)^2`; all six plaquette orientations and translated copies at `n=2,3`; wrapping straight loops count `=L n^3`, fraction `L/n > (1+1/n)^2`.
- **S3.** Exact 4-link Z2 plaquette ANOVA model (16 configurations): mean `0`, variance `1`, conditional mean zero in each link.
- **S4.** Exact 2D Z2 `L=2` torus (8 links, 256 configurations): cycle space dimension `5` (32 characters), all 31 nonempty cycles Eulerian degree `>=2`, characters orthonormal, exact conditional expectation kills a character iff the cube meets its support, `E_1(chi_C)=#anchors meeting support`.
- **S5.** Cor. 166 finite-torus ceiling and posterior `eta` logs at `k=12,16,20, beta=k+2`; `eta<1` with enormous margin; `eta` increases when `beta` moves outside the tuned window.
- **S6.** Arithmetic summaries.

Reproduce: `cd the working archive report && python3 checks.py > checks.log 2>&1` (Python 3 stdlib only; deterministic; zero FAIL).

---

## 6. Credits and scope labels

- **Internal prior art read/cited:** earlier report/239/341/358/370/492 reports and report C13/C15/C21/C22 dossiers; v7 definitions/Prop. 67/Cor. 74/Prop. 168/Cor. 166 as recorded in `research/CORE_REDERIVATION.md`, `research/CUBE_AUDIT.md`, `research/H1_PROBE.md`, `research/H1_CLUSTER_ATTEMPT.md` (read-only). No external unlicensed material copied; no external input used.
- **Labels.** Theorem 1 (sharp product-Haar BP/BP_loc constant `(1+1/n)^2`), Lemma A, Lemma B, Theorem 2 (beta_W=0 all-tori `(H1)`), exact comparison arithmetic, checks S1-S6: `PROVED`. Inherited `1`/`1/2` sharpness reading and `varpi=1` no-margin-left wording: `AUDIT` (non-sharp lower bound). Actual-Wilson `beta_W>0` `(H1)` all tori, `BP(n_0,varpi)`, `BP_loc` margins: `OPEN`. Constrained pure-link separators quoted from report: `QUOTE` (model class only, not actual 4D Wilson `beta_W>0`). Clay mass gap: `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
