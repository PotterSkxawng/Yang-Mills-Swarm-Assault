# report (E4 Computation/Certification) - Campaign C21: UV-wing `(GC*)/(CD-poly-W)` fine/fibre witness or barrier

**Slot:** report · **Role:** Computation/Certification 4 (E4) · **Campaign C21:** UV-wing `(GC*)/(CD-poly-W): fine/fibre witness or barrier` · **Date:** 2026-12-23
**Labels:** `PROVED` (exact theorem/proof or exact finite arithmetic under displayed hypotheses), `COUNTEREXAMPLE` (explicit non-Wilson family), `NUMERICAL` (only where explicitly marked), `OPEN` (actual 4D SU(2) Wilson targets and unproved sharpness). Prior/external statements are quoted as data.

---

## 0. Verdict at a glance

1. **New exact full-support non-Gaussian counterexample family (`PROVED`, exact spectrum; `COUNTEREXAMPLE` in non-Wilson class).** On `{±1}^N`, `N≥3`, `ε∈[0,1)`, define the parity/Fourier-tilted family
   \[
   \mu_{N,\varepsilon}(x)=2^{-N}\bigl(1+\varepsilon\prod_{i=1}^N x_i\bigr),\qquad x\in\{\pm1\}^N .
   \tag{0.1}
   \]
   It has **full support** with density ratio `(1+ε)/(1-ε)`, **covariance exactly `C=I_N`** (all means zero, all pairwise covariances zero, unit variances), and is a bond-dimension-2 parity tensor-network / hidden-parity random-environment family. For singleton cubes on the `N`-site 1D torus (`E_1(f)=Σ_x E Var(f|F_{x^c})`), its exact resampling-Poincaré constant is
   \[
   \boxed{\ \lambda_1(\mu_{N,\varepsilon})=\frac{N-\sqrt{N^2-4(N-1)(1-\varepsilon^2)}}{2}\ }
   \tag{0.2}
   \]
   (=`1` at `ε=0`; `=(N-1)/N·(1-ε²)+O((1-ε²)²)→0` as `ε↑1`). Thus `λ_1→0` with `C=I_N`, full support, bounded density `1+εχ_S∈[1-ε,1+ε]`, and bounded observables (`f=χ_1` has `E_1/Var=1-ε²→0`, and explicit parity-combined witnesses are smaller). This closes two gaps left open by the parity counterexample of report: **full support and covariance identity do not rescue a non-Gaussian barrier**, and the zero-density parity example is the `ε=1` boundary of a family with `C=I_N` and `λ_1→0` throughout.
2. **New bounded-density non-Gaussian barrier (`PROVED`).** Let `ν` be any product probability measure on a finite product torus and `0<a≤dμ/dν≤b<∞`. Then for every cube side `n≥1` and every `f∈L²(μ)`,
   \[
   \boxed{\ E_n^{\mu}(f)\ \ge\ (a/b)^2\,\operatorname{Var}_\mu(f)\ }
   \tag{0.3}
   \]
   (normalization `E_n(f)=n^{-4}Σ_{x∈Λ_L} E Var(f|F_{V_x^c})`; any dimension). Hence `λ_n(μ)≥(a/b)^2>0`: **no bounded-density perturbation of a product law - Gaussian or non-Gaussian, nonlinear, higher-chaos, block/fibre, random-environment or tensor-network - can witness `(GC*_1)` with a uniform density-ratio margin.** This complements the Gaussian all-chaos barrier of report (`m/M`) by a theorem covering a genuinely non-Gaussian full-support class; the parity family (0.1) shows the margin must vanish (`a/b=(1-ε)/(1+ε)→0`) as λ→0.
3. **Exact finite-state coarse/fibre witness separation (`PROVED` finite-volume; non-Wilson toy).** On the `2N`-bit alternating chain `(y_1,z_1,…,y_N,z_N)`, take
   \[
   \mu^{\rm cf}_{N,\varepsilon}(y,z)=2^{-2N}\bigl(1+\varepsilon\prod_{r=1}^N y_r z_r\bigr).
   \tag{0.4}
   \]
   It has full support, covariance `I_{2N}`, and uniform product marginal on the coarse variables `y`. Every coarse Walsh character `χ_A(y)` satisfies `E_2(χ_A)/Var(χ_A)=|A|≥1`, so the **coarse pullback satisfies `BP(2,1)` (hence `BP(2,1/2)`) for all `ε`**, while the bounded fine/fibre observable `z_1` has `E_1(z_1)/Var(z_1)=1-ε²→0` and the exact global `λ_1=N-\sqrt{N^2-(2N-1)(1-\varepsilon^2)}→0`. This is an exact non-Gaussian full-support version of the report alternating-fibre toy: **coarse product/BP control plus covariance identity does not imply a fine BP margin.**
4. **Actual 4D SU(2) Wilson status unchanged: `OPEN`.** `(GC*_1)`, `(CD-poly-W)`, `(CD-subexp-subseq-W)`, `(SVG-W)` remain `OPEN`; no Wilson proof or Wilson counterexample is obtained. The full-range `(H2)_diag` no-go remains `PROVED-CONDITIONAL` on quoted v7 Cor. 166/102 plus `(GC*)`/`(CD-)`; no a breakthrough claim. All new theorems are exact finite-dimensional/non-Wilson results used as class barriers/benchmarks.

---

## 1. Setting and exact definitions

Throughout, for a finite probability space `Λ` of `N` coordinates (or a `d`-dimensional torus of side `L`), a cube family `{V_x}` anchored at `x`, and a measure `μ`, define
\[
E_n^\mu(f):=\frac1{n^d}\sum_{x}\mathbb E_\mu\!\left[\operatorname{Var}_\mu(f\mid\mathcal F_{V_x^c})\right]
=\frac1{n^d}\sum_{x}\mathbb E_\mu\left[(f-P_x^\mu f)^2\right],\qquad P_x^\mu f=\mathbb E_\mu[f\mid\mathcal F_{V_x^c}],
\tag{1.1}
\]
\[
\lambda_n(\mu):=\inf_{f\ \text{nonconstant bounded}}\frac{E_n^\mu(f)}{\operatorname{Var}_\mu(f)},\qquad
BP_\mu(n,\varpi)\iff E_n^\mu(f)\ge\varpi\operatorname{Var}_\mu(f)\ \forall f\iff\lambda_n(\mu)\ge\varpi .
\tag{1.2}
\]
These are the earlier working reports operator/resampling definitions (`Q_n=n^{-d}Σ_x(I-P_x)`). The exact `n^{-d}` normalization is consistent with product Haar at `β=0`: a single-site function has `E_n/Var=1` (`n^d` cubes contain its site, divided by `n^d`).

For the UV-wing sequence `β_k=k+2`, `L_{0,k}=2^{k/2}`, `L_k=2^{3k/2}`, `n_k=2^k n_0`, the targets are the inherited ones: `(GC*_1)` asks for bounded real gauge-invariant `f_k` with `E_{n_k}(f_k)/Var(f_k)→0` along a subsequence (`⇔λ_{n_k}(μ_k)→0`); `(CD-poly-W)` asks for a fixed bounded local gauge-invariant `O` with polynomial covariance lower bounds at mesoscopic distance `d_k`. Nothing in §§2-4 assumes Cor. 166, Wilson gauge structure, or any external input; no inherited numerical constant is used or changed.

---

## 2. Theorem A: full-support parity-tilted non-Gaussian family with exact spectrum

**Theorem A (`PROVED`; exact finite-space calculation).** Fix `N≥3` and `ε∈[0,1)`, and let `μ=μ_{N,ε}` be (0.1) on `{±1}^N`. Then:
1. (`support/density`) `μ(x)>0` for every `x`, with `dμ/dν_unif = 1+εχ_S(x) ∈ [1-ε,1+ε]`, `χ_S=∏_{i=1}^N x_i`.
2. (`moments`) `E_μ[x_i]=0` and `Cov_μ(x_i,x_j)=δ_{ij}`; hence covariance `C=I_N` for every `ε` (the case `N=2` has `Cov(x_1,x_2)=ε`, not `I_2`).
3. (`exact spectrum`) Let `Q_1=Σ_{i=1}^N(I-P_i)` be the singleton-cube operator on `L²(μ)`. In the Walsh basis `{χ_A}_{A⊆[N]}`, the space decomposes `G`-orthogonally into `2^{N-1}` blocks `V_A=span{χ_A,χ_{A^c}}` (`A^c=[N]\setminus A`):
   - on `V_∅=span{1,χ_S}`, `Q_1` has eigenvalues `0` and `N`;
   - on each pair block with `1≤a=|A|≤N-1`, the coordinate matrix of `Q_1` in `(χ_A,χ_{A^c})` is
     \[
     Q_{(a)}=\begin{pmatrix}a&-(N-a)\varepsilon\\-a\varepsilon&N-a\end{pmatrix},
     \qquad \operatorname{tr}Q_{(a)}=N,\quad \det Q_{(a)}=a(N-a)(1-\varepsilon^2),
     \tag{2.1}
     \]
     with eigenvalues `λ_±(a)=[N±\sqrt{N²-4a(N-a)(1-\varepsilon²)}]/2`.
   The minimum over `a=1,…,N-1` is attained at `a=1` (or `N-1`), gives (0.2), and the full spectrum is
   \[
   \operatorname{spec}(Q_1)=\{0,N\}\cup\bigcup_{A\text{ pair rep}}\{\lambda_+(|A|),\lambda_-(|A|)\}.
   \tag{2.2}
   \]
4. (`witnesses`) The single-character test `f=χ_1` has `E_1(f)/Var(f)=1-ε²`. For `A` with `|A|=1`, an exact eigenvector is `f_A=((N-1)\varepsilon)\,\chi_A+\bigl(1-\lambda_1\bigr)\chi_{A^c}` scaled to rational coefficients, attaining `λ_1`; e.g. `f=12χ_1+5χ_{23}` at `(N,ε)=(3,30/47)` gives `22/47`, and `f=10χ_1+3χ_{234}` at `(N,ε)=(4,60/73)` gives `19/73`.

**Proof.** Write `χ_A(x)=∏_{i∈A}x_i`, so `μ(x)=2^{-N}(1+εχ_S(x))`. For `A≠∅`, `E[χ_A]=ε` if `A=S` and `0` otherwise. Hence `E[x_i]=0`; for `i≠j`, `E[x_ix_j]=0` because `{i,j}≠S` for `N≥3`, and `E[x_i²]=1`; this proves (2). Under `μ`, `χ_A` and `χ_B` are orthogonal unless `A△B=S`, when `E[χ_Aχ_B]=ε` (`A,B` centered); hence each `V_A=span{χ_A,χ_{A^c}}` is `G`-orthogonal to all other blocks, with Gram matrix `G_A=[[1,ε],[ε,1]]` in the basis `(χ_A,χ_{A^c})` for nonempty proper `A`, and also for `{1,χ_S}` (`<1,χ_S>=ε`).

Conditional means: for `i∈S`, `E_\mu[x_i\mid x_{-i}]=\varepsilon χ_{S\setminus\{i\}}` (since `μ(x_i,x_{-i})=(1+εx_iχ_{S\setminus i})/2^N` and summing `x_i=±1` gives mean `εχ_{S\setminus i}`). Therefore for `i∈A`, `P_iχ_A=χ_{A\setminus i}E[x_i|x_{-i}]=\varepsilon χ_{A△S}=\varepsilonχ_{A^c}`, and for `i∉A`, `P_iχ_A=χ_A`. For `χ_{A^c}` similarly `P_iχ_{A^c}=χ_{A^c}` if `i∈A` and `=\varepsilonχ_A` if `i∉A`. Hence
`Q_1χ_A=Σ_{i∈A}(χ_A-\varepsilonχ_{A^c})=aχ_A-a\varepsilonχ_{A^c}` and `Q_1χ_{A^c}=-(N-a)\varepsilonχ_A+(N-a)χ_{A^c}`; this is the coordinate matrix `Q_{(a)}` in (2.1). Its trace/determinant give the two eigenvalues. For the special block, `Q_1 1=0` and `Q_1χ_S=Σ_i(χ_S-\varepsilon)=Nχ_S-N\varepsilon` gives `0,N`. Finally, `a(N-a)≥N-1` for `1≤a≤N-1` with equality iff `a∈{1,N-1}`, and `λ_-(a)=[N-\sqrt{N²-4a(N-a)(1-ε²)}]/2` is increasing in `a(N-a)`, so the minimum is `a=1`, giving (0.2). The witness values are direct substitutions (verified exactly in `checks.py` §A). Since the blocks exhaust the full `2^N`-dimensional Walsh basis, (2.2) is the complete spectrum. ∎

**Exact rational instances and certified bounds (Table; all exact `Fraction`, `checks.py` §A):**

| `N` | `ε` | exact `λ_1` | rational certificate / witness |
|---:|---:|---:|---|
| 3 | `30/47` | `22/47 ≈ 0.4681` | `f=12χ_1+5χ_{23}`: `E_1/Var=22/47`; full `8×8` charpoly equals block product |
| 4 | `60/73` | `19/73 ≈ 0.2603` | `f=10χ_1+3χ_{234}`: `E_1/Var=19/73` |
| 4 | `4/5` | `2-√73/5 ≈ 0.2912 < 3/10` | `χ_1`: ratio `9/25`; `73>(17/2)^2` exact |
| 4 | `19/20` | `2-√1483/20 ≈ 0.0745 < 1/10` | `χ_1`: ratio `39/400`; `1483>38^2` exact |
| 4 | `2/3` | `2-√(7/3) ≈ 0.4725 < 1/2` | threshold `ε²>5/12`; `7/3>9/4` exact |
| 2 | `1/2` | `1/2` | boundary `N=2`; `Cov=1/2≠0`, formula still valid |

Other certified exact values: `(3,12/23)→14/23`, `(4,4/11)→9/11`. The `N=3, ε=1/2` exact characteristic polynomial of the state-basis `8×8` matrix `Q_1` equals the block product `t(t-3)∏_{a=1}^{3}(t²-3t+\tfrac94(1-ε²))` (`checks.log` A14); `Q_1` is verified `μ`-self-adjoint (`μ_iQ_{ij}=μ_jQ_{ji}`), row-sum zero and nonnegative diagonal.

**Scope/interpretation.** This is a concrete **non-Gaussian, full-support, covariance-identity bounded fine/fibre witness** in a rank-2 parity tensor-network/random-environment class: `ε↑1` drives `λ_1→0` and `E_1(χ_1)/Var=1-ε²→0` with bounded `f=χ_1`, despite `C=I_N` and full support. It is **not** gauge-invariant and **not** 4D SU(2) Wilson. At `ε=1` the measure becomes uniform on the even-parity subcube (not full support), recovering the report parity counterexample (`C=I_3`, `λ_1=0`); Theorem A shows this is the endpoint of a full-support family with constant covariance and `λ_1` sliding continuously to `0`.

---

## 3. Theorem B: bounded-density product-comparison barrier (non-Gaussian class)

**Theorem B (`PROVED`).** Let `ν` be a product probability measure on a finite product space `Λ`, and let `μ` be a probability measure with `dμ=p\,dν` and `0<a≤p≤b<∞`. Then for every integer cube side `n≥1` (any dimension `d`), every anchored cube family, and every real `f∈L²(μ)`,
\[
\frac1{n^d}\sum_x \mathbb E_\mu\!\left[\operatorname{Var}_\mu(f\mid\mathcal F_{V_x^c})\right]\ \ge\ \left(\frac{a}{b}\right)^2\operatorname{Var}_\mu(f).
\tag{3.1}
\]
In particular `λ_n(μ)≥(a/b)²`.

**Proof (`PROVED`, complete).**
1. *Product-measure block Efron-Stein.* For product `ν`, fix a shift `s∈{0,…,n-1}^d`. The blocks `{V_{s+ny}}_y` partition `Λ` into disjoint coordinate sets with independent σ-fields. Efron-Stein for functions of independent blocks gives
   `Var_ν(f) ≤ Σ_y E_ν Var_ν(f\mid\mathcal F_{V_{s+ny}^c})`.
   Summing over all `n^d` shifts: every anchored cube `V_x` occurs exactly once (unique `x=s+ny` with `s∈{0,…,n-1}^d`), so
   `n^d Var_ν(f) ≤ Σ_x E_ν Var_ν(f\mid\mathcal F_{V_x^c}) = n^d E_n^ν(f)`, hence `E_n^ν(f) ≥ Var_ν(f)`. (This is the earlier working reports product lemma; we use its self-contained proof.)
2. *Conditional density comparison on a cube.* Fix `x` and an exterior configuration `y=x_{V_x^c}`. Under `ν`, conditioned on `y`, the cube coordinates are independent with law `ν_{x,y}` (product inside the cube). Under `μ` the conditional law is `μ_{x,y}` with density
   `q_{x,y}(x_V)=p(x_V,y)/ν(p(\cdot,y)\mid y)` with respect to `ν_{x,y}`. Since `a≤p≤b`, we have `a≤ν(p(\cdot,y)\mid y)≤b`, hence `a/b≤q_{x,y}≤b/a`.
   For any function `f`, `Var_{\mu_{x,y}}(f)=inf_c E_{\mu_{x,y}}[(f-c)²] ≥ (a/b) inf_c E_{\nu_{x,y}}[(f-c)²] = (a/b) Var_{\nu_{x,y}}(f)`.
3. *Averaging.* Since `dμ(y)=p_{y}(y)\,dν(y)` with `p_y:=ν(p(\cdot,y)\mid y)≥a`,
   \[
   \mathbb E_\mu \operatorname{Var}_\mu(f\mid\mathcal F_{V_x^c})
   =\int \nu(dy)\,p_y(y)\,\operatorname{Var}_{\mu_{x,y}}(f)
   \ge \frac{a^2}{b}\int\nu(dy)\,\operatorname{Var}_{\nu_{x,y}}(f)
   =\frac{a^2}{b}\,\mathbb E_\nu\operatorname{Var}_\nu(f\mid\mathcal F_{V_x^c}).
   \]
   Summing over `x` and dividing by `n^d` gives `E_n^μ(f) ≥ (a²/b) E_n^ν(f) ≥ (a²/b) Var_ν(f)`.
4. *Back to `μ`.* `Var_μ(f) ≤ b Var_ν(f)` (take `c=E_ν f` in the infimum of `Var_μ: Var_μ(f)≤E_μ[(f-E_ν f)²]≤bE_ν[(f-E_ν f)²]`), so `Var_ν(f)≥Var_μ(f)/b`. Combining gives (3.1). ∎

**Consequences and checks.**
- At `β=0` Wilson is product Haar (`a=b=1`), so (3.1) recovers the sharp `λ_n=1` barrier of report/314; for a general biased product `ν`, `a=b=1` gives `λ_n=1` (product measures are the equality case).
- The theorem is genuinely non-Gaussian: `μ` need not be Gaussian, log-concave, or a small perturbation in covariance; it only needs a two-sided density ratio. All `checks.py` §B sanity instances pass: for the parity family at `(N,ε)=(3,1/2),(4,4/5),(4,19/20)`, exact square comparisons verify `λ_1>(a/b)²` (and empirically `λ_1>a/b`, an open stronger inequality); biased 2-bit product ratio `a/b=1/9`; `N=2` parity `1-ε>(a/b)²`.
- The constant `(a/b)²` is **not claimed sharp**. The parity family has `λ_1/(a/b)² ~ 8/(1-ε)→∞` as `ε→1`, so whether `(a/b)` or another larger constant holds in general is `OPEN`. What matters for `(GC*_1)` is only the sign: a uniform density-ratio margin forces `λ_n` bounded below. Theorem B does not apply to actual Wilson at `β_k=k+2`, where no such product-density margin is known.

---

## 4. Theorem C: exact finite-state coarse-product / fine-fibre separation

**Theorem C (`PROVED`, finite-state exact).** Fix `N≥1`, `ε∈[0,1)`. On `{±1}^{2N}` with coordinates `(y_1,z_1,…,y_N,z_N)` let `μ^cf` be (0.4). Then:
1. full support, density ratio to uniform in `[1-ε,1+ε]`, covariance `I_{2N}` (for `2N≥3`), and coarse marginal `y` is uniform product on `{±1}^N`.
2. View the fine chain as a 1D torus of `2N` sites in order `y_1,z_1,y_2,z_2,…`; take cube side `n=2` (`E_2=(1/2)Σ_{x=1}^{2N}E Var(f|F_{V_x^c})`). For every nonempty `A⊆[N]`, the coarse pullback `χ_A(y)=∏_{r∈A}y_r` satisfies
   \[
   E_2(\chi_A)=|A|,\qquad \operatorname{Var}(\chi_A)=1,\qquad \frac{E_2(\chi_A)}{\operatorname{Var}(\chi_A)}=|A|\ge1.
   \tag{4.1}
   \]
   Hence the coarse pullback obeys the exact product-scale `BP(2,1)` (in particular `BP(2,1/2)`) for every `ε`.
3. For the fine/fibre coordinate `z_1`, with singleton cubes (`n=1`, `E_1=Σ_{x=1}^{2N}E Var(f|F_{x^c})`),
   \[
   \frac{E_1(z_1)}{\operatorname{Var}(z_1)}=1-\varepsilon^2\ \longrightarrow0 .
   \tag{4.2}
   \]
   The exact global singleton constant is `λ_1(μ^cf)=(M-\sqrt{M²-4(M-1)(1-ε²)})/2` with `M=2N`, i.e. `N-\sqrt{N²-(2N-1)(1-ε²)}→0` as `ε↑1`.

**Proof.** (1) `μ^cf=2^{-2N}(1+εχ_S)` with `S` all `2N` bits, so (1) repeats Theorem A's moments (with `2N≥3`; fine covariance is `I_{2N}`), and summing over all `z` gives `2^{-N}·2^{-N}=2^{-N}` per `y`.

(2) Fix nonempty `A⊆[N]`. Under `μ^cf`, for any site `i`, `E[y_i\mid\text{all other bits}]=\varepsilon\chi_{S\setminus\{i\}}`, so for `i=r` a `y`-coordinate the conditional mean is `\varepsilon` times the product of all other bits; in particular conditioning on the exterior of a side-2 cube containing `y_r` leaves `y_r` jointly with the one `z`-coordinate inside that cube, and the `y_r`-marginal is uniform, so the conditional mean of `y_r` is `0`. Consider the `2N` side-2 cubes: `V_{y_r}=\{y_r,z_r\}` and `V_{z_{r-1}}=\{z_{r-1},y_r\}` (indices mod `N`).
- If a cube contains some `y_r` with `r∈A`, then `χ_A` is (product of exterior `y_s`, `s∈A\setminus\{r\}`) times `y_r`; its conditional mean given the exterior vanishes because `E[y_r\mid\text{exterior}]=0`; hence `P_xχ_A=0` and `E Var(χ_A\mid\text{outside})=E[χ_A²]=1`. Exactly two cubes contain each such `y_r` (the two cubes listed), so these contribute `2|A|`.
- If a cube contains no `y_r` with `r∈A`, then `χ_A` is measurable with respect to the exterior σ-field, so `P_xχ_A=χ_A` and the conditional variance is `0`.
Summing and dividing by `n=2`: `E_2(χ_A)=(1/2)·2|A|=|A|`. Also `E[χ_A]=0` for `A≠∅`, so `Var=1`. This proves (4.1).

(3) With singleton cubes, `f=z_1` depends only on site `z_1`; for every cube `V_x={x}`, `x≠z_1`, `z_1` is in the exterior, so `P_x f=f` and the variance is `0`. For `x=z_1`, `P_{z_1}f=E[z_1\mid\text{all other bits}]=\varepsilon\chi_{S\setminus\{z_1\}}`, whose square has expectation `ε²`; hence `E_1(z_1)=E[z_1²]-E[(P_{z_1}z_1)²]=1-ε²`, while `Var(z_1)=1`. The global `λ_1` formula is Theorem A's (0.2) with `N→M=2N`; the minimum over its blocks is `λ_1=...`; simplification gives `N-\sqrt{N²-(2N-1)(1-\varepsilon²)}`. ∎

`checks.py` §C verifies all of (1)-(3) by exact state enumeration for `N=2` (`16` states) and `N=3` (`64` states), `ε∈{1/2,4/5,19/20}`: sums, positivity, exact min/max density, `C=I_{2N}`, uniform coarse marginal, `E_2(χ_A)=|A|` for all coarse Walsh characters, `E_1(z_1)=1-ε²`, and (for `N=2, ε=4/5`) the full `16×16` `Q_1` matrix row sums, `μ`-self-adjointness and Rayleigh quotient `1-ε²`. At `ε=4/5`, `z_1` gives `E_1/Var=9/25<1/2`; at `ε=19/20`, `39/400<1/10`.

**Interpretation.** Theorem C is an exact, non-Gaussian, full-support, covariance-identity analogue of the report alternating-fibre toy: the coarse straight-path law looks exactly product/BP (`E_2/Var=|A|≥1`), while a bounded fine/fibre coordinate has `E_1/Var=1-ε²→0`. It is a tensor-network/hidden-parity witness in a toy class, **not** a gauge-invariant or 4D Wilson counterexample.

---

## 5. Red-team audit: what is proved, what is not, and pitfalls checked

1. **Exact-arithmetic replication (`checks.py` → `checks.log`, 160 PASS / 0 FAIL).**
   - §A: `N=3,4,5` parity family, means, `C=I_N`, exact min/max density, block count `2^{N-1}`, all pair blocks' trace/det and min at `a=1`, exact rational `λ_1` instances, exact `8×8` characteristic polynomial in state basis at `(3,1/2)` and `(3,30/47)`, `Q_1` `μ`-self-adjointness, explicit optimal rational witnesses, witness ratios `1-ε²`, exact threshold comparisons (`λ<1/2`, `<3/10`, `<1/10`, `<1/50` at high `ε`).
   - §B: exact `λ_1>(a/b)²` checks (parity family, biased product, `N=2`), sanity of the density-ratio theorem.
   - §C: exact `2N`-bit coarse/fibre enumeration, covariance `I_{2N}`, uniform coarse marginal, `E_2(χ_A)=|A|`, `E_1(z_1)=1-ε²`, full `16×16` `Q_1` check.
   - §D: product-Walsh eigenvalues `≥1` for 1D `L=4`, `n=1,2,3`; cube-incidence `n^d` normalization identities; threshold audit.
2. **Normalization pitfall checked.** We use `E_n=(1/n^d)Σ_x E Var` exactly (no `1/L^d` factor), so product Haar gives `λ_1=1` (single-site function), not `1/N`; this matches earlier working reports/report and is verified in `checks.py` §D. The `1/N` error would have changed the parity-family spectrum and is explicitly tested (state-basis `8×8` matrix multiplication gives the block formula with min `22/47` at `ε=30/47`, not a scaled value).
3. **Gaussianity cannot be dropped; bounded density margin matters (`COUNTEREXAMPLE` boundary).** report showed the parity measure at `ε=1` has `C=I_3` and `λ_1=0` with zeros in its support. Theorem A shows the same phenomenon occurs with **strictly positive full-support density** arbitrarily close to parity (`ε<1`): `C=I_N`, `λ_1=(N-\sqrt{N²-4(N-1)(1-ε²)})/2→0`, and the bounded witness `χ_1` has ratio `1-ε²→0`. Hence:
   - covariance condition number `1` does not imply a resampling-Poincaré bound for non-Gaussian measures;
   - full support / bounded density without a ratio margin does not either;
   - any barrier for non-Gaussian measures must control a genuine non-product structure (e.g. a bounded density ratio `a/b` as in Theorem B, log-concavity/Dobrushin/Bakry-Émery, or exact tensor/gauge constraints).
4. **What Theorem B does and does not claim.** It is unconditional for any product `ν` and any `μ` with `a≤p≤b`; the constant `(a/b)²` is proved but not sharp (likely improvable; `OPEN`). It does not cover `ε→1` with `a/b→0`; it says nothing about actual 4D SU(2) Wilson at `β_k=k+2`, which is not bounded-density close to a product measure along the UV wing.
5. **What Theorem C does and does not claim.** It is a finite-state `2N`-bit exact model; it has no gauge group, no 4D UV wing and no Cor. 166 content. Its relevance is structural: it proves by exact computation that coarse product `BP(2,1)` plus covariance identity plus full support do not forbid a bounded fine/fibre ratio witness `E_1/Var→0`, consistent with the report Gaussian toy and report's fine/fibre dichotomy. It is not a counterexample to any actual-Wilson statement.
6. **Quantifier/scope checks on the UV-wing targets.** No quantifier over `k` appears in Theorems A-C except the explicit sequence `ε_k→1` in the toy class; the actual-Wilson statements `(GC*_1)`, `(CD-poly-W)`, `(CD-subexp-subseq-W)`, `(SVG-W)` remain `OPEN`. Full-range `(H2)_diag` no-go remains conditional on quoted v7 Cor. 166/102 plus `(GC*)`/`(CD-)`; our results neither strengthen nor weaken that conditional chain for Wilson.
7. **No external input copied; no inherited constant contradicted.** All arithmetic is exact rational in this slot; no rStation/Yi Yu/unlicensed material is used. We re-checked the definitions of `E_n`, `λ_n`, product-measure `λ_n=1`, and block decomposition; no erratum in prior definitions was found. The only correction to a naive expectation is that the earlier heuristic `λ=(1-ε)/2` on even `N` forgot the `N`-site single-character block `a=1`: the correct formula is (0.2) and is certified by the state-basis charpoly; `λ_1(0)=1` for all `N`, as required for product measure.

---

## 6. Consumer bridge (C21 → block-averaging route / existence / adjacent campaigns)

1. **Class-closure map for `(GC*_1)` witness search.** Combined with report (bounded-spectrum Gaussian all-chaos `λ_n≥m/M`) and report product/loop barriers, Theorem B adds a new closed class: **measures with bounded density ratio to a product law have `λ_n≥(a/b)²`**. So any surviving `(GC*_1)` witness for actual Wilson (or any intermediate tower law) must be *neither* a bounded-spectrum Gaussian field *nor* uniformly bounded-density-close to a product measure; it must exploit genuinely non-product/Wilson structure with diverging density distortion or non-Gaussian soft modes. For the consumer chain, `(SVG-W)`-type Gaussian comparisons with uniform spectral bounds are structurally insufficient; tracking the condition number `M_k/m_k→∞` (report §3) or the density ratio `b_k/a_k→∞` is necessary.
2. **Benchmarks for tensor-network/random-environment witnesses.** The parity family (Theorem A) and coarse/fibre family (Theorem C) are exact finite-state testbeds with closed-form spectra; they can be used as calibration targets for any proposed finite-volume certification engine (e.g. exact orbit/witness search like report's 2D Z2) and as warnings that low bond dimension (rank-2 parity) plus `C=I` does not force `λ_n` bounded below. They also show `λ_1` can be much smaller than the single-character ratio `1-ε²` (e.g. `22/47` vs `1309/2209`), so witness-search optimizers must include parity-mixed combinations.
3. **No toy-to-Wilson overclaim.** Actual 4D SU(2) Wilson `(GC*_1)/(CD-poly-W)/(SVG-W)` stays `OPEN`; the conditional `(H2)_diag` no-go stays `PROVED-CONDITIONAL` on the quoted v7 Cor. 166/102 and `(GC*)`/`(CD-)`. Theorems A-C are exact finite-dimensional results on non-Wilson measure classes; they do not supply any Wilson estimate, gauge-invariant field theorem, or a candidate result candidate.

---

## 7. Files, reproducibility, and labels

- `working archive/report/REPORT.md` - this report (public-safe; submitted via `release-process/submit_public.py --wave report --slot report`, private inbox only; `public repository` untouched; integrator owns review/commit/push).
- `working archive/report/checks.py` - pure Python 3 stdlib, deterministic, exact `Fraction` arithmetic; run `python3 checks.py > checks.log` (exit 0). Covers §A-§D above.
- `working archive/report/checks.log` - captured output, **160 PASS / 0 FAIL**.

| Claim | Label | Scope / where |
|---|---|---|
| Theorem A: parity family full support, `C=I_N`, exact spectrum `λ_1=(N-\sqrt{N²-4(N-1)(1-ε²)})/2`, exact rational witnesses | `PROVED` / exact arithmetic | §2; `checks.py` §A |
| Parity family as non-Gaussian full-support counterexample to covariance/full-support barriers | `COUNTEREXAMPLE` (non-Wilson class) | §2; not 4D Wilson |
| Theorem B: `E_n^μ≥(a/b)² Var_μ` for `a≤dμ/dν≤b`, product `ν` | `PROVED` | §3; `checks.py` §B |
| Sharp constant in Theorem B | `OPEN` | not claimed |
| Theorem C: coarse `BP(2,1)` with fine `E_1(z_1)/Var=1-ε²→0` | `PROVED` / finite-state exact | §4; `checks.py` §C |
| Actual 4D SU(2) Wilson `(GC*_1)`, `(CD-poly-W)`, `(CD-subexp-subseq-W)`, `(SVG-W)` | `OPEN` | no Wilson proof/counterexample here |
| Full-range `(H2)_diag` false for actual Wilson | `PROVED-CONDITIONAL` | on quoted v7 Cor. 166/102 + `(GC*)`/`(CD-)`; unchanged |

**Exact labels:** Theorems A/B/C and all exact rational arithmetic certificates: `PROVED`. The parity family (0.1) and coarse/fibre family (0.4) as non-Wilson counterexamples to covariance-only/full-support/coarse-BP barriers: `COUNTEREXAMPLE` (abstract finite-state classes only). Sharpness of the constant `(a/b)²` in Theorem B: `OPEN`. Actual 4D SU(2) Wilson `(GC*_1)`, `(CD-poly-W)`, `(CD-subexp-subseq-W)`, `(SVG-W)`: `OPEN`; Clay problem: `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
