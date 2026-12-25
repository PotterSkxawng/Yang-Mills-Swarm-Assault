# Tensorization and unbounded non-tightness of the bounded-density resampling-Poincaré barrier

## Integrator card

- **Exact claims / labels.**
  1. **Resampling-Poincaré tensorization theorem (`PROVED`, abstract product measures).** For probability measures `μ_j` on disjoint finite coordinate blocks `B_j` and `μ = ⊗_j μ_j`, the singleton-cube resampling-Poincaré constant satisfies `λ_1(μ) = min_j λ_1(μ_j)`. The proof is an exact block-ANOVA argument; it is dimension-free and does not lose a product of density ratios.
  2. **Exact product-of-parity-pairs theorem (`PROVED`).** Let `μ_{k,ε}` be the product over `k` disjoint coordinate pairs of the 2-bit law with density `1 + ε x_i x_j` (so `a=(1−ε)^k`, `b=(1+ε)^k`). Then `λ_1(μ_{k,ε}) = 1−ε` exactly, while `a/b=((1−ε)/(1+ε))^k`. Consequently the ratio `λ_1/(a/b)=((1+ε)/(1−ε))^{k−1}` diverges exponentially in `k` for every fixed `ε∈(0,1)`. This refutes any hope that the bounded-density constant `a/b` is tight or multiplicatively tensorized.
  3. **All-cube-size non-tightness witness (`PROVED`, abstract probability model).** On a 4D torus with `k` pairs separated by more than the cube side `n` (explicit placement below), the same `f=Σ_pairs(x_i+x_j)` gives `λ_n(μ_{k,ε}) ≤ 1−ε` for every admissible cube side `n`, while `a/b=((1−ε)/(1+ε))^k→0`. Thus the exponential gap is not an artifact of singleton cubes.
  4. **Sharp 2-bit constant for an asymmetric density range (`PROVED`, exact rational PSD certificate).** On `{±1}²`, for all densities `ρ` with `1/2 ≤ ρ ≤ 11/10` and mean `1`, the exact singleton resampling-Poincaré constant is `8/9`. The bound is attained at each of the four polytope vertices (permutations of `(11/10,11/10,11/10,7/10)`). Compared with the inherited bound `a/b=5/11`, this is a strict gain by factor `88/45`.
  5. **Scope and open items.** All results are about abstract finite product probability models. They are **not** statements about actual 4D SU(2) Wilson measure, whose `(GC*_1)`, `(CD-poly-W)`, `(CD-subexp-subseq-W)`, and `(SVG-W)` targets remain `OPEN`. The optimal dimension-uniform bounded-density constant for general `(a,b)` also remains `OPEN`; the present results give a sharp 2-bit value, an exact tensorization law, and an unbounded non-tightness family.
- **Constants.** Product-pair `a=(1−ε)^k`, `b=(1+ε)^k`, `λ_1=1−ε`, gap `((1+ε)/(1−ε))^{k−1}`; e.g. at `ε=1/2,k=16`, gap `3^16/2 = 21,523,361`. Asymmetric 2-bit range `[1/2,11/10]`: `a/b=5/11`, exact `λ_1=8/9`, ratio `88/45`.
- **Files.** `REPORT.md`, `checks.py`, `checks.log` (pure Python 3 stdlib, exact `Fraction` arithmetic, **61 PASS / 0 FAIL**, exit 0).
- **One-line public summary.** The bounded-density resampling-Poincaré barrier tensorizes sharply as a minimum over product blocks, so its global `a/b` constant is exponentially non-tight on product parity pairs across all cube sizes; an exact 2-bit sharp constant `8/9` is certified for the asymmetric range `[1/2,11/10]`.
- **Opening exploited.** The bounded-density all-chaos barrier `λ_n ≥ a/b` for `0<a≤dμ/dν≤b` over a product reference; the exact 2-bit parity-tilt computation `λ_1=1−ε` versus `a/b=(1−ε)/(1+ε)` showing non-sharpness; the smooth non-Gaussian/covariance counterexample and all-cube-size constructions; and the open question on the optimal dimension-uniform bounded-density constant.
- **Ledger item moved.** Bounded-density/resampling-Poincaré barrier for all chaos and non-Gaussian/covariance counterexamples: moved from a single-family non-sharpness observation to (i) an exact product tensorization theorem, (ii) an explicit all-cube-size family with unbounded `λ/(a/b)` gap, and (iii) an exact sharp asymmetric 2-bit constant; actual Wilson status unchanged (`OPEN`).

---

## 1. Setting and inherited facts

Let `ν` be a product probability measure on a finite product space and `μ≪ν` with density `ρ=dμ/dν`. For a cube family `{V_x}` in which every site lies in exactly `m` anchored cubes, define
\[
E_n^\mu(f)=\frac1m\sum_x \mathbb E_\mu\!\left[\operatorname{Var}_\mu(f\mid \mathcal F_{V_x^c})\right],
\qquad
\lambda_n(\mu)=\inf_{f\ \mathrm{nonconstant}}\frac{E_n^\mu(f)}{\operatorname{Var}_\mu(f)}.
\]
For singleton cubes (`n=1` on `N` coordinates) `m=1` and
\[
E_1^\mu(f)=\sum_{i=1}^N \mathbb E_\mu\operatorname{Var}_\mu(f\mid X_{-i}).
\]

Inherited, quoted not re-proved: (i) the bounded-density barrier `λ_n(μ) ≥ a/b` whenever `0<a≤ρ≤b` over a product reference; (ii) for the 2-bit parity tilt `ρ=1+εx_1x_2`, `λ_1=1−ε`, so the barrier is already non-sharp on that family (`(1−ε)/((1−ε)/(1+ε))=1+ε`); (iii) smooth full-support non-Gaussian families with scalar covariance and `λ_1→0`. Actual 4D SU(2) Wilson is not covered by any of these model statements.

## 2. Theorem 1: exact tensorization of the resampling-Poincaré constant

**Theorem 1 (`PROVED`).** Partition the coordinate set into disjoint blocks `B_1,…,B_k`. Let `μ=⊗_{j=1}^k μ_j` be a product measure with each `μ_j` a probability measure on block `B_j`, and let
\[
\lambda_1(\mu_j)=\inf_{g\ \mathrm{nonconstant}}\frac{\sum_{i\in B_j}\mathbb E_{\mu_j}\operatorname{Var}_{\mu_j}(g\mid X_{B_j\setminus\{i\}})}{\operatorname{Var}_{\mu_j}(g)}.
\]
Then for singleton cubes on the full coordinate set,
\[
\lambda_1(\mu)=\min_{1\le j\le k}\lambda_1(\mu_j).
\]

**Proof.** For the upper bound, take a nonconstant test function `g` on block `j_*` attaining (or approaching) `λ_1(μ_{j_*})` and lift it to the full space by ignoring the other blocks. Only coordinates in `B_{j_*}` contribute conditional variance, and `Var_μ(g)=Var_{μ_{j_*}}(g)`, so `λ_1(μ)≤λ_1(μ_{j_*})`; taking the infimum over `j_*` gives `λ_1(μ)≤min_j λ_1(μ_j)`.

For the lower bound, fix `f∈L²(μ)` and write
\[
V_j(f):=\int \operatorname{Var}_{\mu_j}\!\big(f(\,\cdot\,,x_{[k]\setminus\{j\}})\big)\,d\mu_{[k]\setminus\{j\}}(x).
\]
Because `f` as a function on `B_j` for fixed other blocks is tested by `μ_j`,
\[
\mathbb E_\mu\operatorname{Var}_\mu(f\mid X_{-B_j})=V_j(f)
\ge \lambda_1(\mu_j)\,\int \operatorname{Var}_{\mu_j}\!\big(f(\,\cdot\,,x_{[k]\setminus\{j\}})\big)\,d\mu_{[k]\setminus\{j\}}(x)
=\lambda_1(\mu_j)V_j(f).
\]
Summing over coordinates `i∈B_j` and then over blocks,
\[
E_1^\mu(f)=\sum_{j=1}^k\sum_{i\in B_j}\mathbb E_\mu\operatorname{Var}_\mu(f\mid X_{-i})
=\sum_{j=1}^k \int E_1^{\mu_j}\!\big(f(\,\cdot\,,x_{[k]\setminus\{j\}})\big)\,d\mu_{[k]\setminus\{j\}}
\ge \sum_{j=1}^k \lambda_1(\mu_j)V_j(f).
\]
The product (block) Efron-Stein/ANOVA inequality gives `Var_μ(f) ≤ Σ_j V_j(f)`: in the orthogonal ANOVA decomposition over independent blocks, `f=Σ_{S} f_S`, `Var_μ(f)=Σ_{S≠∅}‖f_S‖²`, and `V_j(f)=Σ_{S∋j}‖f_S‖²`, so `Σ_j V_j(f)=Σ_S |S|‖f_S‖² ≥ Var_μ(f)`. Hence
\[
E_1^\mu(f)\ge \Big(\min_j\lambda_1(\mu_j)\Big)\sum_j V_j(f)\ge \Big(\min_j\lambda_1(\mu_j)\Big)\operatorname{Var}_\mu(f).
\]
Taking the infimum over `f` proves `λ_1(μ)≥min_j λ_1(μ_j)`. `∎`

**Consequence.** A product of factors each with resampling constant `≥c` has full resampling constant `≥c`; the constant does **not** multiply or exponentialize with the factor count. By contrast, the global density ratio `a/b` of a product of bounded-density factors multiplies. This is the structural reason the bounded-density barrier `a/b` loses exponentially on products.

## 3. Theorem 2: product of parity pairs, exact spectrum, and unbounded gap

**Construction.** Fix `k≥1` and `0<ε<1`. On `{±1}^{2k}` with product-uniform reference `ν`, set
\[
\rho_{k,\varepsilon}(x)=\prod_{j=1}^k(1+\varepsilon x_{2j-1}x_{2j}),
\qquad d\mu_{k,\varepsilon}=\rho_{k,\varepsilon}\,d\nu.
\]
Equivalently `μ_{k,ε}` is the product over `j` of the 2-bit parity-tilted law with pair density `1+ε x_{2j-1}x_{2j}`. Since each pair factor ranges in `[1−ε,1+ε]` with mean `1`, `μ_{k,ε}` is a probability measure with exact density range
\[
a=(1-\varepsilon)^k,\qquad b=(1+\varepsilon)^k,\qquad \frac ab=\left(\frac{1-\varepsilon}{1+\varepsilon}\right)^k.
\]

**Theorem 2 (`PROVED`).** For every `k≥1` and `0<ε<1`,
\[
\lambda_1(\mu_{k,\varepsilon})=1-\varepsilon.
\]
Consequently
\[
\frac{\lambda_1(\mu_{k,\varepsilon})}{a/b}
=\frac{1-\varepsilon}{((1-\varepsilon)/(1+\varepsilon))^k}
=\left(\frac{1+\varepsilon}{1-\varepsilon}\right)^{k-1}\longrightarrow\infty
\quad\text{as }k\to\infty
\]
for every fixed `ε∈(0,1)`.

**Proof.** For one pair, the inherited 2-bit calculation gives `λ_1(μ_{1,ε})=1−ε` with witness `g(x_1,x_2)=x_1+x_2`: `Var(g)=2(1+ε)` and `E_1(g)=2(1−ε²)`, hence ratio `1−ε`; the exact PSD lower bound `Q−(1−ε)C⪰0` is verified in `checks.py` S1/S4. Since `μ_{k,ε}` is the product over `k` pair blocks, Theorem 1 gives
\[
\lambda_1(\mu_{k,\varepsilon})=\min_{1\le j\le k}\lambda_1(\mu_{1,\varepsilon})=1-\varepsilon.
\]
The lifted additive witness is `f(x)=Σ_{j=1}^k(x_{2j-1}+x_{2j})`, with `Varμ(f)=2k(1+ε)` and `E_1^μ(f)=2k(1−ε²)`, ratio `1−ε`, independently of `k`. The gap formula is immediate. `∎`

**Remark on the inherited `a/b` barrier.** The barrier `λ_1≥a/b` remains valid and is not contradicted: `1−ε > ((1−ε)/(1+ε))^k` for all `k≥1`, `0<ε<1`. What fails is sharpness/tightness of the density-ratio constant on products: the gap is already `1+ε` at `k=1` and grows unboundedly as `k→∞`.

### 3.1 All cube sizes on a 4D torus

Let `Λ_L=(Z/LZ)^4`, cube side `1≤n<L`, and place `k` disjoint pairs at
\[
p_j=(2j(n+1),0,0,0),\qquad q_j=((2j+1)(n+1),0,0,0),\qquad j=0,\dots,k-1,
\]
on a torus with `L=2k(n+1)`. Consecutive paired sites are at cyclic distance `n+1>n` in coordinate 1, so no anchored cube of side `n` contains both members of any pair. Define `μ_{k,ε,n}` by multiplying the uniform product law by `∏_{j=0}^{k-1}(1+ε x_{p_j}x_{q_j})` on the paired sites and leaving all other sites uniform. Its density range is still `a=(1−ε)^k,b=(1+ε)^k`.

**Proposition (`PROVED`, explicit witness).** For this law and every admissible `n`,
\[
\lambda_n(\mu_{k,\varepsilon,n})\le 1-\varepsilon.
\]

**Proof.** Set `f=Σ_{j=0}^{k-1}(x_{p_j}+x_{q_j})`. Then `Var(f)=2k(1+ε)`. Fix an anchor cube `V_x`. For each pair, conditional on the cube complement: if neither site is in the cube, the pair contributes `0` conditional variance; if exactly one site is in the cube, the other is outside and the conditional variance of that site under the 2-bit law is `1−ε²`; both sites in the cube cannot occur by separation. Pairs are independent, so conditional covariances vanish and
\[
\mathbb E_\mu\operatorname{Var}_\mu(f\mid X_{V_x^c})
=(1-\varepsilon^2)\,\#\{\text{paired sites in }V_x\}.
\]
Every site belongs to exactly `n^4` anchored cubes of side `n`. Averaging over anchors with the normalization `m=n^4`,
\[
E_n^\mu(f)=\frac1{n^4}\sum_x \mathbb E_\mu\operatorname{Var}_\mu(f\mid X_{V_x^c})
=\frac1{n^4}\,(2k)\,n^4\,(1-\varepsilon^2)=2k(1-\varepsilon^2).
\]
Hence `E_n(f)/Var(f)=(1−ε²)/(1+ε)=1−ε`. `∎`

The PSD/incidence portions of this statement (`every site in n^4 cubes`, no cube contains a paired pair, incidence totals) are checked exhaustively on finite tori in `checks.py` S3 for `(n,k)=(1,2),(2,2),(1,3)`.

## 4. Theorem 3: exact sharp 2-bit constant for density range `[1/2, 11/10]`

For `{±1}²` with uniform reference `ν`, any density `ρ` determines probability weights `p_s=ρ_s/4`. With mean `1`, the feasible set
\[
\mathcal P=\{(ρ_s)_{s=1}^4:\ 1/2\le ρ_s\le 11/10,\ \sum_s ρ_s=4\}
\]
is a 3-dimensional polytope. Its vertices are the four permutations of `(11/10,11/10,11/10,7/10)`: indeed, at a vertex three of the four coordinates are at a bound (`1/2` or `11/10`); three `11/10` values force the fourth to `7/10`, and any vertex involving `1/2` violates the upper/lower bounds or the sum (e.g. two `11/10` plus one `1/2` leaves `13/20>11/10`). Thus
\[
\mathcal P=\operatorname{conv}\{\rho^{(1)},\rho^{(2)},\rho^{(3)},\rho^{(4)}\}.
\]

Let `Q(ρ)` and `C(ρ)` be the `3×3` matrices of `E_1^{μ_ρ}` and `Var_{μ_ρ}` on the centered nonempty-character basis `(x_1,x_2,x_1x_2)`. Both are linear in `ρ`, so `Q(ρ)−λ C(ρ)` is linear in `ρ`; an exact PSD inequality on all four vertices implies it on all of `P`.

**Theorem 3 (`PROVED`).** For every `ρ∈P`, `E_1^{μ_ρ}(f) ≥ (8/9)Var_{μ_ρ}(f)` for all `f`; hence `λ_1(μ_ρ)≥8/9`. At each vertex, `det(Q−(8/9)C)=0` with a nonzero rational null vector, so `λ_1=8/9`. Therefore
\[
\min_{\rho\in\mathcal P}\lambda_1(\mu_\rho)=\frac89.
\]
Compared with the inherited bounded-density lower bound `a/b=(1/2)/(11/10)=5/11`, the exact constant `8/9` is larger by the factor `88/45≈1.9556`.

`checks.py` S2 computes `Q,C` in exact `Fraction` arithmetic for all four vertices, verifies `Q−(8/9)C⪰0` by exact symmetric congruence elimination, verifies `det(Q−(8/9)C)=0`, extracts an exact rational null vector, and checks its Rayleigh quotient equals `8/9`.

## 5. Reproducible exact checks

`python3 checks.py` (pure Python 3 stdlib, deterministic, no file reads, exact `Fraction` arithmetic; `checks.log`) reports **61 PASS / 0 FAIL**, exit 0:

| Section | What is certified | Count |
|---|---|---:|
| S0 | Product-pair witnesses for `k=1,2,3,4,6` and `ε=1/10,1/2,3/4,9/10`: `Q/Var=1−ε`, `a/b` values, gap identities, and `gap>10^5` at `k=16, ε=1/2` | 25 |
| S1 | Exact PSD `Q−(1−ε)C⪰0` on the full character space for `k=1,ε=1/2` (`dim 3`), `k=2,ε=1/2` (`dim 15`), `k=2,ε=9/10` (`dim 15`), and exact witness ratio `1−ε` | 6 |
| S2 | All four vertices of `[1/2,11/10]`: exact PSD at `8/9`, singular determinant, exact null witness, convexity certificate, strict gap `88/45` over `5/11` | 15 |
| S3 | Exact finite 4D torus cube counts for `(n,k)=(1,2),(2,2),(1,3)`: pair separation `>n`, zero paired co-cube violations, and site-cube incidences `2k n^4` | 9 |
| S4 | Symmetric `[1/2,3/2]` parity-tilt exact PSD/singular determinant and `a/b=3^{-k}` versus `λ=1/2`, `gap=3^k/2` for `k=1,2,4,8` | 6 |

## 6. Scope, limitations, and remaining open items

- **What changed.** The bounded-density barrier `λ_n≥a/b` is a valid model-class lower bound, but its constant is exponentially non-tight on products: the exact resampling constant tensorizes as a minimum over product blocks, while the density range multiplies. For `k` parity pairs with fixed `ε`, `λ_1=1−ε` while `a/b=((1−ε)/(1+ε))^k→0`, and the same witness gives `λ_n≤1−ε` for all cube sides `n` on a suitably separated 4D torus. In addition, the exact sharp 2-bit constant for `[1/2,11/10]` is `8/9`, far above `a/b=5/11`.
- **Not claimed.** No statement is made about arbitrary (non-product) measures in high dimension, nor that the dimension-uniform optimal constant equals any of the values above on general `(a,b)`. The sharp dimension-uniform constant for general `(a,b)` remains `OPEN`; the present family provides an unbounded non-tightness ceiling and exact tensorization for products.
- **Actual Wilson scope.** These are abstract finite-product probability models. No claim is made about actual 4D SU(2) Wilson `(GC*_1)`, `(CD-poly-W)`, `(CD-subexp-subseq-W)`, or `(SVG-W)`, nor about reflection positivity, mass gap, existence, or any Clay problem statement. Those remain `OPEN`.

## 7. Files and reproducibility

- `REPORT.md` - this report.
- `checks.py` - pure stdlib exact verifier (sections S0-S4).
- `checks.log` - captured output of `python3 checks.py` (61 PASS / 0 FAIL, exit 0).

Run: `cd <this directory> && python3 checks.py > checks.log 2>&1; echo $?` (expected `0`). No external data, no floating-point decisions in any PSD/witness check, no network, no unlicensed material.

**Explicit labels.** Theorem 1 (exact resampling-Poincaré tensorization), Theorem 2 (exact `λ_1=1−ε` for product parity pairs and unbounded gap), the all-cube-size witness `λ_n≤1−ε`, and Theorem 3 (exact sharp 2-bit constant `8/9` on `[1/2,11/10]`): `PROVED` (exact algebra/finite rational certificates). The product-pair family as a witness of exponential non-tightness of `a/b`: `COUNTEREXAMPLE` to product-sharpness, abstract probability models only. General high-dimensional optimal bounded-density constant and actual 4D SU(2) Wilson targets: `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
