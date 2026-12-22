# Block Poincare factorization and transport obstructions

**Labels:** `QUOTE`, `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`.

---

## 0. Verdict at a glance

1. **LSI is genuinely dead for the heat-bath/cube forms, but Poincaré is not (`QUOTE` + re-derived `PROVED`/`COUNTEREXAMPLE`).** The single-link conditional-resampling kernel is rank one; its Dirichlet form is exactly `E_S(f)=Var(f)`, so its sharp Poincaré constant is `C_P^{hb}=1` for every staple field, while a cap indicator gives `C_LSI^{hb}=+∞`. On product Haar the cube form has `C_P(E'_{n'})=1` (`QUOTE` report; rechecked exactly in §2). So replacing LSI by Poincaré is not immediately refuted by the LSI obstruction.

2. **The exact two-block factorization law (`PROVED`, new here).** For any joint law on two blocks `(X,Y)`, let `ρ(X;Y)` be the maximal correlation (norm of `P_X P_Y` on `L²_0`). Then the random-scan block heat-bath chain `K=(P_X+P_Y)/2` has spectral gap `(1−ρ)/2`, and the unnormalised sum of the two block-resampling forms has the **sharp** Poincaré constant
   \[
   C_P(E_X+E_Y)=\frac1{1-\rho(X;Y)},\qquad C_P(E_{\rm RS})=\frac2{1-\rho(X;Y)}. \tag{0.1}
   \]
   Hence block Poincaré “factorization” holds only with a maximal-correlation budget. Two blocks with trivial local conditional constants (`C_P=1` each) can have `C_P→∞` as `ρ→1`; the two-bit pair `P(X=Y)=1−ε` has `ρ=1−2ε`, `C_P(E_X+E_Y)=1/(2ε)` (`PROVED`/`COUNTEREXAMPLE`, re-deriving and extending report §3.2).

3. **Cube-layer spectral dictionary (`PROVED`).** With the cube heat-bath operator `K_f=|X'|^{-1}Σ_x P_x` and `N=|X'|/n'^4`, the exact v7 cube form is `E'_{n'}(f)=N⟨f,(I−K_f)f⟩`, so
   \[
   C_P(E'_{n'})=\frac1{N(1-\lambda_{\max}(K_f|_{L^2_0}))}. \tag{0.2}
   \]
   Thus proving a uniform cube Poincaré inequality is exactly proving a uniform spectral gap for the random-cube heat-bath chain (the H1/BP object, `QUOTE` SPECTRAL_INDEPENDENCE). On product Haar one gets `C_P=1` from a single-site ANOVA mode. On the interacting 1D Ising ring (`L=6`, `n'=2`, `d=1`) all local conditional laws are point masses (`C_P=1`), yet the exact cube constant already grows from `1.000` at `K=0` to `1.306` (`K=0.2`), `2.597` (`K=0.5`), `14.400` (`K=1.0`) - a toy witness that local triviality does not factor (`NUMERICAL`).

4. **Transport obstructions are sharper than “T₂ fails on atoms” (`PROVED` + `NUMERICAL`, new package).** On the correlated two-bit pair:
   - `T₁(μ_ε)` is **uniformly bounded** by Pinsker: `W₁=TV` and `TV² ≤ Ent/2 ⇒ T₁≤1/2`; simplex-grid lower bounds stay in `[0.462,0.495]` across `ε∈[0.5,0.01]`, while `C_P(E_X+E_Y)=1/(2ε)→∞`. A bounded `T₁` transport-entropy inequality therefore does **not** imply a uniform block Poincaré inequality and cannot replace LSI as a tensorization input.
   - `T₂(μ_ε)=+∞` on every atomic pair: for `ν_δ=(1−δ)μ+δδ_x`, `Ent(ν_δ|μ)≈δ²(1−μ_x)/(2μ_x)` while `W₂²≥TV≈δ(1−μ_x)` on a metric with distances `≥1`; exact ratios `TV/Ent=200.5, 2000.6` at `δ=μ_x/100, μ_x/1000`, blowing up as `δ↓0`.
   - The cross-exterior `W₁/TV` defect between block conditional laws given the two exterior values equals `ρ=1−2ε=1−C_P^{-1}→1`, exactly matching the maximal-correlation blow-up. (The full-space block-resampling kernel itself has full-space Dobrushin coefficient 1 because it leaves the conditioned block fixed; the relevant defect is cross-exterior.) For continuous vMF kernels report already proved the analogous unweighted cross-exterior `W₁≥0.0275` and convolution contraction `η₁→1` while fibre `T₁/T₂` lower bounds stay `O(1)` decreasing. Transport data are blind to the correlation/Poincaré failure.

5. **The vMF spectral gap does not supply block Poincaré (`PROVED`/`QUOTE`/`NUMERICAL`).** Three objects must be kept distinct:
   - the actual one-link conditional-resampling kernel `P_e` is rank one with `C_P=1` (not a decaying-gap kernel);
   - the vMF convolution multiplier kernel `H_{B,q}` has exact gap `1−I₂(B)/I₁(B)∼1/(4β_W)` at maximal field `B=6β_W` (`QUOTE` report; rechecked, table §4). Tensorizing it over `n'^4` links loses at least `n'^4/gap ∼ 4β_W n'^4`: `1.58×10^6` at `(k=4,β=6,n'=16)` and `1.33×10^21` at `(k=16,β=18,n'=65536)` along the tuning `β_k=k+2`, `n'_k=2^k`. Never summable.
   - the intrinsic Riemannian gradient form on `S³` has finite gap (`QUOTE` report) but cannot dominate `E'_{n'}`: at product Haar the exact high-Casimir ratio is `D_W(χ_j)/E'_{n'}=8j(j+1)/(1+2/n')→∞` for every fixed `n'` (`QUOTE` WANG_TO_H2; independently re-counted and re-tabulated: `3,8,15,24,120,440` at `n'=2`, `j=1/2,1,3/2,2,5,10`).

6. **What survives as a conditional route.** A Poincaré proof could supply at most the fibre side `(A)`/`α` (or, through (0.2), the global cube BP/H1 constant). It does not supply `C_B`, shift balance `(CPA)`, or the off-diagonal leakage/angle `δ` needed for `(H2)` (report §3.4(c), report §5.2 exact Q8/Schur witnesses). Any positive “block factorization” would need either (i) a uniform cube-chain spectral gap `1−λ_max(K_f)≳1/N` for actual Wilson, or (ii) a two-block maximal-correlation bound `ρ_{AB}≤1−c/N` with summable loss along the dyadic tower, or (iii) a Dobrushin contraction input as in the strong-coupling window. None is proved at weak coupling/tuning.

7. **Status.** No proof or refutation of actual 4D SU(2) Wilson `(H1)`, `(H2)`, or `(BL)` is claimed; all two-bit, Gaussian, Ising, Q8/vMF statements are exact algebra or toy/numerical checks. Actual-Wilson block Poincaré at weak coupling/tuning remains `OPEN`; the LSI and transport routes are obstructed, and the Poincaré route is reduced to the correlation/spectral-gap budget isolated above.

---

## 1. Pinned definitions and inputs (`QUOTE`/`PROVED`)

Let `μ` be a probability measure on a product space with blocks/exterior variables. For a block map write `P_X f=E_μ[f|X]` (orthogonal projection in `L²(μ)`). The block-resampling Dirichlet form is
\[
E_X(f)=\mu\big(\operatorname{Var}(f\mid X)\big)=\|f\|^2-\|P_Xf\|^2=\langle f,(I-P_X)f\rangle . \tag{1.1}
\]
On a finite 4D torus, with `P_x=E[·|F_{(V_x^{(n')})^c}]` (conditional expectation given the cube exterior),
\[
E'_{n'}(f)=\frac1{n'^4}\sum_{x}\mu\big(\operatorname{Var}(f\mid F_{(V_x^{(n')})^c})\big)
=\frac{|X'|}{n'^4}\,\langle f,(I-K_f)f\rangle,\qquad
K_f=\frac1{|X'|}\sum_x P_x,\quad N=\frac{|X'|}{n'^4}. \tag{1.2}
\]
This is the exact operator normalization used in report/WANG_TO_H2 (verified in the `d=1, L=4, n'=2` exact Fraction check below). `(H2)` is `S(n',n;C_A,C_B)` of v7 Def. 99; its exact SDPI/Schur/Gram/defect-leakage forms and the `(BL)` implications are `QUOTE` in report §3.4(c)-(d), H2_BAKRY_EMERY §1, SPECTRAL_INDEPENDENCE §0. We use only those quoted statements, not any unproved weak-coupling input.

**LSI baseline (`QUOTE` report Props. 1-2, re-derivation of cap).** For fixed staples the link conditional law is vMF `ν_κ(du)=Z(κ)^{-1}e^{κ u_1}σ(du)` on `S³`; conditional resampling `K_S` is the rank-one projection onto constants, `E_S(f)=Var_{ν_κ}(f)`, so `C_P=1` sharply. For the cap `A_r={u_1≥cos r}`, `σ(A_r)=(r−\sin r\cos r)/π→0` and `f=1_{A_r}` gives `Ent(f²)/E_S(f)=\log(1/p_r)/(1-p_r)→∞`; hence `C_LSI=+∞`. On a torus the same indicator argument gives `C_LSI=+∞` for `E_1,E'_{n'},E^c_n` even on gauge-invariant functions. Our script reproduces the exact cap probabilities and quotients (`r=1,0.2,0.1,0.01` give `p=1.736e−1,1.684e−3,2.118e−4,2.122e−7`, quotients `2.119,6.397,8.462,15.366`).

---

## 2. Exact two-block theorem: what “block Poincaré factorization” really is

### 2.1 Theorem (`PROVED`)

> **Theorem 1.** Let `μ` be a probability law on `X×Y`, `P_X=E[·|X]`, `P_Y=E[·|Y]`, acting on `H=L²_0(μ)` (mean-zero functions). Let
> \[
> \rho(X;Y):=\|P_XP_Y\|_{H\to H}
> =\sup_{\substack{f\in L^2_0(X),\,g\in L^2_0(Y)\\ f,g\ne0}}
> \frac{|{\rm Cov}_\mu(f,g)|}{\|f\|_2\|g\|_2}\in[0,1]
> \]
> be the maximal correlation. Then:
> 1. the two-block random-scan heat-bath operator `K=(P_X+P_Y)/2` has spectral gap
>    \[
>    1-\lambda_2(K)=\frac{1-\rho(X;Y)}2 \quad\text{on }H; \tag{2.1}
>    \]
> 2. for the sum form `E_X+E_Y` (`E_X=E_X^{\rm res}` as in (1.1)) and its normalised random-scan form `E_{\rm RS}=½(E_X+E_Y)=⟨f,(I−K)f⟩`,
>    \[
>    C_P(E_X+E_Y)=\frac1{1-\rho(X;Y)},\qquad
>    C_P(E_{\rm RS})=\frac2{1-\rho(X;Y)}. \tag{2.2}
>    \]

*Proof.* `P_X,P_Y` are orthogonal projections on `H`. The two-projections theorem gives the spectrum of `P_X+P_Y` on `H` in terms of the principal cosines `{cos θ_k}` of the pair of ranges: eigenvalues `0`, `2` (if the ranges intersect) and `1±cos θ_k`; the largest principal cosine equals `||P_XP_Y||=ρ(X;Y)`. Hence
`λ_max((P_X+P_Y)|_H)=1+ρ` and `λ_min((2I−P_X−P_Y)|_H)=1−ρ`. Since `E_X+E_Y=⟨f,(2I−P_X−P_Y)f⟩`, the Poincaré constant is `1/(1−ρ)`. `E_RS=½(E_X+E_Y)` gives twice this. Sharpness is attained on `f+g` where `f∈L²_0(X), g∈L²_0(Y)` are top singular vectors `P_Yf=ρg, P_Xg=ρf`. ∎

**Consequence 1 (failure of multiplier-free factorization).** In general `ρ(X;Y)` can be arbitrarily close to 1 while the individual conditional Poincaré constants are 1: the two-bit pair `P(equal)=1−ε` has `ρ=1−2ε`, so `C_P(E_X+E_Y)=1/(2ε)→∞`. Changing the pairing of blocks changes `ρ`; no bound depending only on local block sizes can control the global sum form.

**Consequence 2 (what a Wilson block factorization would need).** Applying (2.2) to a bipartition of the fine torus (or of a cube) gives `C_P=1/(1−ρ_{AB})`. To get `C_A=O(1)` or a summable tower loss one needs a quantitative `1−ρ_{AB}≳c/N` (the same `1/N` scaling as the cube-chain gap (0.2)), or a Dobrushin-type contraction. This is a strong-correlation/scale condition, not a local vMF calculation.

### 2.2 Exact checks

`src/block_poincare_transport.py` §A reproduces:
- two-bit pair `ε=0.5,0.2,0.1,0.01,1e-3`: `ρ=1−2ε`, `C_P(E_X+E_Y)=1/(2ε)=1,2.5,5,50,500`, and `Var(x_1+x_2)/(E_X+E_Y)=1/(2ε)` to `≤5×10^{-13}`;
- exact `Fraction` check at `ε=1/10`: `ρ=4/5`, `E[x_1|X_2=+1]=4/5`, `Var(x_1+x_2)/E_{\rm sum}=5=1/(2ε)`;
- correlated scalar Gaussian with correlation `ρ=0,0.5,0.9,0.99`: `f=x+y` attains `1/(1−ρ)=1,2,10,100` exactly (linear chaos saturates the two-projections bound).

---

## 3. Cube-layer spectral dictionary and interacting toy test

### 3.1 Exact formula (`PROVED`)

Using (1.2), `P_x` orthogonal projections, `K_f=|X'|^{-1}∑_x P_x`, each `f` decomposes into constants plus `H=L²_0(μ)` and
\[
E'_{n'}(f)=N\langle f,(I-K_f)f\rangle,\qquad N=|X'|/n'^4. \tag{3.1}
\]
On `H`, `K_f` is self-adjoint, positive semidefinite, contraction, so
\[
C_P(E'_{n'})=\frac1{N(1-\lambda_{\max}(K_f|_H))}. \tag{3.2}
\]
Thus **cube Poincaré constant is exactly the inverse spectral gap of the random-cube heat-bath chain**; no inequality is lost. This is the same operator as `BP(n,ϖ)`/H1 in SPECTRAL_INDEPENDENCE §0 (`BP` spectral gap `1−λ_max(K_f)`), and it is what a block Poincaré factorization would have to bound.

**Product Haar (`PROVED`).** For `μ=⊗` product probability and cubes of side `n'`, each ANOVA component `f_S` (mean-zero product over link/site set `S`) satisfies `P_x f_S=f_S` if the cube misses `S` and `0` if the cube meets `S`. The largest eigenvalue on `H` is achieved by a single-site component: cube positions containing a fixed site are `n'^d` out of `|X'|=L^d`, so `λ_max(K_f|_H)=1−n'^d/|X'|=1−1/N`. Hence `1−λ_max=1/N` and `C_P(E'_{n'})=1`. Exact `Fraction` check (`d=1,L=4,n'=2`, product bits): `E'_2(s_0)=Var(s_0)=1`, `K_f(s_0)=½s_0`, `N=2`, `C_P=1/[2·(1−½)]=1`.

### 3.2 Interacting Ising-ring cube test (`NUMERICAL`)

On the periodic 1D Ising ring with coupling `K` (`μ∝e^{KΣσ_iσ_{i+1}}`), `L=6`, `n'=2`, we diagonalise `K_f` by deterministic power iteration (pure stdlib; eigen-residual `≤1.8×10^{-5}`, stable in `L=6,8`):
| `K` | `λ_max(K_f)` | `C_P(E'_2)` |
|---:|---:|---:|
| 0.0 | 0.666666666 | 1.000000 |
| 0.2 | 0.744842996 | 1.306385 |
| 0.5 | 0.871659818 | 2.597264 |
| 1.0 | 0.976851107 | 14.399537 |

Every single-site conditional law here is a spin-flip kernel with local `C_P=1` (even a point-mass/exact conditional at each fibre); the global cube constant moves from the product value 1 to `14.4` already at `K=1`. This is a 1D toy (not a 4D gauge/Wilson measure and not a counterexample to Wilson BP); it is an exact finite-model witness that local conditional-triviality does not factor into cube Poincaré control, consistent with the two-bit exact theorem.

---

## 4. Transport obstructions to replacing LSI by Poincaré/spectral gap

### 4.1 `T₁` is bounded while `C_P` diverges (`PROVED` upper, `NUMERICAL` lower)

On the four-state pair take the Hamming metric `d(x,x')=1_{x≠x'}`. Then `W₁=TV`. Pinsker's inequality `TV²≤½Ent` gives, for every probability `μ` on this space,
\[
C_{T_1}(\mu):=\sup_{\nu\ne\mu}\frac{W_1(\nu,\mu)^2}{\operatorname{Ent}(\nu\mid\mu)}\le\frac12. \tag{4.1}
\]
A simplex-grid search (`step=16`) gives the lower bounds below:
| `ε` | grid lower bound on `T₁(μ_ε)` | upper (Pinsker) | `C_P(E_X+E_Y)=1/(2ε)` |
|---:|---:|---:|---:|
| 0.5 | 0.494713 | 0.5 | 1 |
| 0.2 | 0.493046 | 0.5 | 2.5 |
| 0.1 | 0.479122 | 0.5 | 5 |
| 0.01 | 0.461621 | 0.5 | 50 |

So `T₁∈[0.46,0.5]` uniformly as `ε↓0` (a fixed bounded interval) while the block Poincaré constant diverges. **A bounded `T₁` does not imply a block Poincaré inequality**, hence transport-entropy cannot replace LSI as the tensorization hypothesis in this class.

### 4.2 `T₂` is `+∞` on atomic laws (`PROVED`/`COUNTEREXAMPLE`)

Let `ν_δ=(1−δ)μ+δδ_x`, where `μ(x)=m>0` and `0<δ≪m`. Direct expansion gives
\[
\operatorname{Ent}(\nu_\delta\mid\mu)
=\frac{\delta^2(1-m)}{2m}+O(\delta^3),\qquad
\operatorname{TV}(\nu_\delta,\mu)=\delta(1-m). \tag{4.2}
\]
Every nonzero transport cost `d(y,y')²≥1` on this finite metric, so `W₂²(ν_δ,μ)≥TV(ν_δ,μ)=δ(1−m)`. Therefore
\[
\frac{W_2^2(\nu_\delta,\mu)}{\operatorname{Ent}(\nu_\delta\mid\mu)}\ge
\frac{2m}{\delta(1+O(\delta))}\xrightarrow[\delta\downarrow0]{}\infty. \tag{4.3}
\]
Exact evaluation on the pair (`μ_1=ε/2`, `δ=μ_1/100` and `μ_1/1000`) gives `TV/Ent=200.53, 2000.5` (`ε=0.2`), `200.60, 2000.6` (`ε=0.1`), `200.66, 2000.66` (`ε=0.01`) - already a lower bound on `W₂²/Ent`. No finite `T₂` exists on any atomic finite kernel; report §3 had the two-point version; this is the correlated-pair version.

### 4.3 Cross-exterior contraction equals `ρ` (`PROVED`)

For the two-bit pair, the law of `X` given `Y=+1` is `((1−ε), ε)` on `X=±1` and given `Y=−1` is `(ε,1−ε)`; their `W₁` (equal to TV in this metric) is `1−2ε=ρ=1−C_P(E_X+E_Y)^{-1}`. Thus the cross-exterior block-law distance tends to 1 precisely when the block Poincaré constant diverges. This is the exact finite analogue of report's cross-exterior `W₁≥√2(1−cosδ)=0.02746` for the Wilson two-boundary vMF kernels and `η₁(K_κ)→1` at weak coupling, and of report's warning that transport data of kernels are blind to leakage/`CPA` (their exact `Q8` block-map example gives identical product Haar kernels with `R_B=CPA=1` vs `1.09176`). Transport does not see the correlation/off-diagonal leakage that governs `(H2)`.

---

## 5. vMF/heat-bath spectral gap: why it does or does not give block Poincaré

The opening angle “block Poincaré via the vMF spectral gap” needs a precise separation of three operators (report §1-2, WANG_TO_H2 §3, report §1-3):

1. **Conditional resampling kernel `P_e`.** Given all staples, the new link is independent of the old link with law `ν_κ`; as an operator on `L²(ν_κ)` it is the rank-one projection onto constants. Its Dirichlet form is `Var_{ν_κ}` and `C_P(P_e)=1` sharply (`PROVED`; report Prop. 1). It has no decaying spectral-gap loss to tensorize. The cap argument shows `C_LSI(P_e)=+∞`.

2. **vMF convolution/multiplier kernel `H_{B,q}`.** Its exact eigenvalues on spin-`j` isotypics are `λ_d(B)=I_d(B)/I_1(B)` (`d=2j+1`), with gap `1−I₂(B)/I₁(B)` (`QUOTE` report; rechecked by independent Taylor-series Bessel evaluation). At the maximal local field `B=6β_W`, the gap is asymptotic `3/(2B)=1/(4β_W)`:
   | `β_W` | `B=6β` | gap `1−I₂/I₁` | `4β·gap` | `n'^4/gap` at `n'=1,16,256` |
   |---:|---:|---:|---:|---:|
   | 1 | 6 | 0.237274 | 0.9491 | `4.2, 1.08e3, 2.76e5` |
   | 5 | 30 | 0.0495688 | 0.9914 | `20.2, 5.17e3, 1.32e6` |
   | 20 | 120 | 0.0124737 | 0.9979 | `80.2, 2.05e4, 5.25e6` |
   Tensoring the multiplier kernel over the `n'^4` links of a cube (or along the dyadic tower) loses at least `n'^4/gap∼4β_W n'^4`; at tuning `β_k=k+2`, `n'_k=2^k`, this is `1.58×10^6` (`k=4`), `1.73×10^{11}` (`k=8`), `1.58×10^{16}` (`k=12`), `1.33×10^{21}` (`k=16`). This is exactly the local-heat-bath no-go of report §3-4, rechecked; it rules out that tensorization, not Wilson `(H2)` itself.

3. **Intrinsic Riemannian gradient form on `S³`.** `QUOTE` report §2: exact SO(3) spectral reduction `C_P(κ)=1/λ₁(κ)`, `λ₁=min(λ_{0,1},λ_{1,0})`, `C_P(0)=1/3`, `λ_{1,0}` grows with `κ` (e.g. `20.53` at `κ=20`), BE bounds for `κ<2`, exact `C_LSI≥2/λ₁`; uniform-in-`κ` `C_LSI` remains a sketch. Even if this gap were uniform and sharp, it **cannot** control `E'_{n'}`: on product Haar at `β=0`, for the SU(2) plaquette character `χ_j` (spin `j`, gauge-invariant),
   \[
   \frac{D_W(\chi_j)}{E'_{n'}(\chi_j)}
   =\frac{8j(j+1)}{1+2/n'}\xrightarrow[j\to\infty]{}\infty \quad
   \text{for every fixed }n', \tag{5.1}
   \]
   with `D_W(χ_j)=Σ_{e∈p}∫|∇_eχ_j|_{HS}²=8j(j+1)` and `E'_{n'}(χ_j)=(n'^4+2n'^3)/n'^4=1+2/n'` (`QUOTE` WANG_TO_H2 Prop. 3; our script brute-forces the `n'^4+2n'^3` cube-overlap count for `n'=2,3,4` and reproduces exact ratios at `n'=2`: `j=1/2,1,3/2,2,5,10 → 3,8,15,24,120,440`). Therefore no finite `K` has `D_W≤K E'_{n'}` on gauge-invariant functions; gradient Poincaré/LSI cannot imply cube Poincaré.

**Bottom line for §5:** the vMF law gives a finite intrinsic gap and exact multiplier gap, but (i) the actual heat-bath resampling kernel is rank one with `C_P=1` (no gap to borrow), (ii) the multiplier gap is `Θ(1/β)` and non-summable under cube tensorization, and (iii) the gradient form is not dominated by the cube form by high Casimir. None of these gives block Poincaré factorization.

---

## 6. Relation to `(H2)`/`(BL)` and what a positive breach would require

- **Exact `(H2)` decomposition (`QUOTE` H2_BAKRY_EMERY §1, report §3.4(c)).** `S(n',n;C_A,C_B)` is exactly `C_A^{-1}Π_V+C_B^{-1}T_c⪯L'`; the fibre constant `α=sup A/E'` is bounded by a fibre/global Poincaré constant (`α≤C_P`), so a cube Poincaré theorem can feed only `(A)`/`α`. It says nothing about the coarse operator `β` or the off-diagonal block `L'_{HV}`/angle `δ²` (Schur/Gram); report §5.2 and report §3.4(c) give exact witnesses where diagonal kernels/spectra are fixed and `C_B^min` diverges as leakage changes (`L'=[[2,c],[c,2]]`, `C_B^min(1)=2/(2−c²)→∞` as `c↑√2`).
- **Exact `(BL)` branch (`QUOTE` report §3.4(d)).** Conditional on `(BL)` with `C_∂`, one gets `C_B≤1+K/√n'`, `K=(2C_∂+800√C_∂)/ϖ` and summable tower product; `(BL)` itself at any `β_W>0` is `OPEN`. Our result says Poincaré/spectral-gap estimates can at most help the fibre `(A)` leg, not the `(BL)` boundary/leakage leg.
- **Surviving conditional factorization statement.** If along the tower one proves `(i)` uniform cube Poincaré `C_P(E'_{n',j})≤C` (equivalently `1−λ_max(K_{f,j})≥c/N_j`), plus `(ii)` the quoted SDPI coarse defect/angle summability (`β−1=O(1/n)`, `δ²=O(1/n)` with `α≤C_A^0−m`), then `(H2)` follows with explicit constants (`PROVED-CONDITIONAL`, SDPI_H2/report §3.4(c)). The two-block formula (2.2) offers an alternative sufficient route: prove maximal correlation across each tower cut `ρ_j≤1−c_j/N_j` with `Σ c_j/N_j<∞`; this is a new correlation-decay target, not supplied by any local vMF/transport estimate here.
- **Not claimed.** No `(H1)`/`(H2)`/`(BL)` theorem for actual SU(2) Wilson at weak coupling/tuning, and no counterexample to Wilson `(H2)`. The exact two-bit/Ising/Q8/vMF results are abstract/toy checks; actual Wilson cube Poincaré remains `OPEN`.

---

## 7. Files and reproducibility

All files under the working archive:
- `REPORT.md` - this report.
- `src/block_poincare_transport.py` - pure Python 3 stdlib checks, all deterministic, no file reads/writes inside script:
  - §A exact two-bit and Gaussian two-block theorem checks;
  - §B product-Haar exact Fraction cube check and Ising ring `L=6,n'=2` cube-Poincaré power iteration;
  - §C `T₁` grid lower bounds/Pinsker upper, `T₂` blow-up table, cross-exterior TV/`ρ` check;
  - §D Bessel `I₂/I₁` multiplier gap/tuning losses, `S³` cap LSI table, exact cube-overlap count and high-Casimir ratios.
- `logs/block_poincare_transport.log` - full output; all assertions pass.

Run:
```sh
cd the working archive
python3 src/block_poincare_transport.py | tee logs/block_poincare_transport.log
```

**Limitations.** Floating outputs (Ising power iteration, Bessel, simplex grid) are double-precision, not interval-certified; the Ising test is 1D/toy and not Wilson. The exact two-bit/Fraction and high-Casimir count checks are exact arithmetic. No public submission is made from this slot; integrator may review this report for `submit_public.py`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
