# report - Reserve 14: Coherence/fibre exploitation (`R_coh≤C n'^3`, weighted coherence, fibre margin `α_D`)

**Slot:** report (reserve exploitation) · **Wave:** report · **Date:** 2026-12-23
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`.
**Scope warning:** every `COUNTEREXAMPLE` below is a finite-dimensional, positive/reflection-positive **non-Wilson** Gaussian block/fibre law. No statement here is an actual 4D SU(2) Wilson proof or counterexample; all actual-Wilson targets (`(W)`, `M2`, `R_coh≤C n'^3`, `α_D≤α_0`) remain `OPEN`.

---

## 0. Verdict at a glance

1. **The sharp diagonal target `R_coh≤C n'^3` is FALSE in the standard reflection-positive block/fibre Gaussian class (`COUNTEREXAMPLE`, `PROVED` linear sector).** For the earlier working reports RP Gaussian with `N` blocks, `V` blocks per cube, `ρ=V/N≤½`, I derive the exact linear-sector coherence
   \[
   R_{\rm coh}^{\rm lin}=\frac{3N(N-V)}{3N-V},
   \]
   maximized on the constant (common) Fourier mode and independent of cube shape. On legal 4D tori (`N=L^4`, `V=n^4`, `L=2n+4`, `n'=2n`) this gives `R_coh/n'^3 ~ (45/47)n' → ∞`. Hence even the weakened `n'^3` diagonal route cannot follow from positivity/RP/coarse-law structure alone; it needs Wilson-specific cancellation/pinning.
2. **Same RP model simultaneously obstructs weighted coherence and M2 while keeping `α_D` bounded at fixed aspect (`COUNTEREXAMPLE`/`PROVED`).** Exact formulas: `κ=3(1-ρ)^2/[(3-ρ)(5-3ρ)]` (at `ρ=1/16`: `675/3619`), `Λ=W=3ρ(1-ρ)^2/[2(3-2ρ)(3-ρ)]` (`675/69184`), and fibre margin `α_D=||D^{-1}||=2(3-2ρ)/[ρ(5-3ρ)]` (`1472/77≈19.12` at `ρ=1/16`). So bounded uniform `α_D` at fixed aspect does **not** rescue `R_coh≤C n'^3` or `(W)`; moreover `α_D~6/(5ρ)` blows up as `ρ→0` along large-torus `L→∞` at fixed `n`, so uniform-in-`L` fibre margin also fails in the RP class.
3. **Exact weighted-vs-M2 fibre dictionary (`PROVED`, sharp).** With `Λ:=||A^{-1/2}CC^*A^{-1/2}||` (the weighted-coherence constant `(W)`), `κ:=||A^{-1/2}CD^{-1}C^*A^{-1/2}||`, `α_D=||D^{-1}||`, `τ=||D||`:
   \[
   \tau^{-1}\Lambda\ \le\ \kappa\ \le\ \alpha_D\Lambda .
   \]
   Both sides are attained by scalar blocks and by rank-one `C` along extremal eigenvectors of `D`. Thus `(W)` and `M2` are equivalent exactly up to the fibre factors `(α_D,τ)`.
4. **Quantifier repair (`PROVED`).** `R_coh≤C n'^3` gives `Λ≤C/n'` via `Σ_x||w_x||^2≤n'^4A`; it gives `κ≤C/n'` only after multiplying by `α_D` (`κ≤α_DΛ≤α_DC/n'`). The displayed equality `κ=R_coh D/(n'^8A)` in report §0 item 6/table is the undressed `Λ`, not `κ`; report's reconciled H2 route correctly carries bounded `α_D,β_0`. Exact scalar families S1/S2 show the bare implication fails without the fibre factor.
5. **Product-measure fibre bound (`PROVED`).** For **any product** fine probability measure (including non-Gaussian and product Haar), with `T=n'^{-4}Σ_x(I-P'_x)` (`P'_x` = conditional expectation given outside cube, M2 convention), one has `T≥I` on `L^2_0`, hence `D_block=PT P|_v ≥ I`, `λ_min(D_block)≥1` and `α_D≤1` uniformly in `d,n',L`. For product Gaussian block averages `λ_min(D_block)=1` exactly (attained on within-block mean-zero linear contrasts). So Opening-14's fibre margin is automatic at every product baseline; only correlated/interacting laws need a bound.

---

## 1. Setup, notation, inherited state

Same setting as `research/M2_LEAKAGE_PROOF.md`, `research/M2_SHELL.md`, `the working archive`, `the working archive`, `the working archive`, `the working archive`, `the working archive`, `the working archive`:

- Fine torus `Λ`, block side `2`, coarse side `L`, fine cube side `n'=2n`, `m=n'^d` anchors per site; `Q=E[·|c]`, `P=I-Q`; `P'_x=E[·|\text{outside cube }x]`; `R_x=I-P'_x`; `T=n'^{-4}Σ_x R_x = [[A,C],[C^*,D]]` on `H_c⊕H_v`.
- `w_x(g)=P P'_x(g∘c)`, `C^*g=-(1/n'^4)Σ_x w_x(g)` (M2_LEAKAGE Lemma 1.1).
- `D_coh(g)=Σ_x||w_x(g)||²`, `R_coh(g)=||Σ_xw_x||²/D_coh(g)`, `R_coh=sup_g R_coh(g)`.
- `Λ:=||A^{-1/2}CC^*A^{-1/2}||=sup_g ||C^*g||²/A(g) = (1/n'^8)sup_g ||Σ_xw_x(g)||²/A(g)`.
  Weighted coherence `(W)_K: ||Σw||²≤K n'^6 A(g)` is exactly `Λ≤K/n'^2` (matching report `K_W=n'^2Λ` and report `W=Λ`).
- `κ:=||A^{-1/2}CD^{-1}C^*A^{-1/2}||=||D^{-1/2}C^*A^{-1/2}||²`, `α_D:=||D^{-1}||=1/λ_min(D)`, `τ:=||D||=λ_max(D)`.
- Conditional covariance identity (M2_LEAKAGE (1.5), rechecked): `D_coh(g)≤Σ_x||R_xJg||²=n'^4A(g)`, hence
  \[
  \Lambda=\sup_g \frac{R_{\rm coh}(g)D_{\rm coh}(g)}{n'^8 A(g)}\le\frac{R_{\rm coh}}{n'^4}.
  \tag{1.1}
  \]

Inherited reliable results used: `R_coh≤C n'^2` dead (product Gaussian `R_coh=(2/3)n'^3`; Wilson `V_2` channel `R_coh^{(2)}=n'^3-½n'^2+O(n')`; earlier working reports/report); RP Gaussian `κ=f(ρ)` all-mode formula (report Thm. 5.1; report §3); product-Gaussian direct `M2`/`κ` values (report/136); report errata. No external result is used; external context is in `the working archive`.

---

## 2. Exact weighted-coherence / M2 fibre dictionary and quantifier repair (`PROVED`)

**Theorem 2.1 (exact two-sided fibre comparison).** For any finite-dimensional positive block operator `T=[[A,C],[C^*,D]]` with `A,D≻0`,
\[
\boxed{\ \frac{\Lambda}{\tau}\le\kappa\le\alpha_D\,\Lambda\ } ,
\qquad
\Lambda=\|A^{-1/2}CC^*A^{-1/2}\|,\quad
\kappa=\|A^{-1/2}CD^{-1}C^*A^{-1/2}\|.
\tag{2.1}
\]
*Proof.* `D^{-1}\preceq\alpha_D I` implies `CD^{-1}C^*\preceq\alpha_D CC^*`, giving the right inequality. `D\preceq\tau I` implies `D^{-1}\succeq\tau^{-1}I`, giving `CD^{-1}C^*\succeq\tau^{-1}CC^*` and the left. `□`

Sharpness/attainment (`PROVED`, exact rationals `checks.py §A-B`):
- Scalar block `A,C,D` all scalars: `κ=c^2/(a d)`, `Λ=c^2/a`, `α_D=1/d`, `τ=d`; both inequalities are **equalities** simultaneously.
- Rank-one `C` along an eigenvector of `D` with eigenvalue `d` attains `κ=α_DΛ` at `d=λ_min(D)` and `κ=τ^{-1}Λ` at `d=λ_max(D)`. `checks.py §B`: `A=1`, `D=diag(1/4,4)`, `C=(1,0)` gives `(Λ,κ,α_D,τ)=(1,4,4,4)` (upper equality); `C=(0,1)` gives `(1,1/4,4,4)` (lower equality); `C=(1,1)` gives `κ=17/4` strictly between `1/2` and `8`.
- Scalar families (`n'≥2`, exact all `n'`):
  | family | `A` | `C` | `D` | `Λ` | `κ` | `α_D` | `τ` | verdict |
  |---|---:|---:|---:|---:|---:|---:|---:|---|
  | S1 (report) | `1` | `1/n'` | `1/n'^2` | `1/n'^2` | `1` | `n'^2` | `1/n'^2` | `(W)_{1}` holds; M2 fails; `κ=α_DΛ` |
  | S2 (report) | `1` | `1` | `n'^2` | `1` | `1/n'^2` | `1/n'^2` | `n'^2` | M2 holds; `(W)_1` fails; `Λ=τκ` |

**Corollary 2.2 (`R_coh≤C n'^3` consumer chain repaired).** Combining (1.1) with (2.1):
\[
R_{\rm coh}\le C n'^3
\ \Longrightarrow\
\Lambda\le \frac{C}{n'}
\ \Longrightarrow\
\kappa\le \frac{\alpha_D C}{n'}.
\tag{2.2}
\]
So the weakened diagonal coherence bound implies the fixed-margin SDPI target `κ≤K/n'` **only together with uniform fibre margin `α_D≤α_0`** (or `D≥cI`). Family S1 has `Λ=1/n'^2≤1/n'` while `κ=1` and `α_D=n'^2`; hence the bare display `κ=R_coh D/(n'^8A)≤R_coh/n'^4` in report §0 item 6 / table (and the unqualified summary in report §4 item 2) is the undressed norm `Λ`, not `κ`. report's H2 synthesis already includes bounded `α_D,β_0`, which repairs the consumer chain. At product baselines Theorem 3.1 supplies `α_D≤1`, so the missing factor is harmless there; at interacting/intermediate tower laws it is a genuine quantifier. `PROVED`.

---

## 3. Fibre margin `α_D`: exact product-measure lower bound (`PROVED`)

**Theorem 3.1 (product-measure `T≥I` and `α_D≤1`).** Let `μ'` be any product probability measure on fine variables (Gaussian, spin, or product Haar on lattice links), and let `P'_x` be conditional expectation given variables outside cube `x` as in M2_LEAKAGE. Then on `L²_0(μ')`,
\[
T=\frac1{n'^4}\sum_x (I-P'_x)\ \succeq\ I,
\qquad
D_{\rm block}=PTP|_{H_v}\succeq I,\qquad
\lambda_{\min}(D_{\rm block})\ge 1,\qquad
\alpha_D=\|D^{-1}\|\le 1,
\tag{3.1}
\]
uniformly in `d,n',L` and in the product law.

*Proof.* For a product measure, orthogonally decompose `L²(μ')=\bigoplus_{S\ne\varnothing} H_S` by ANOVA/independence factors (`H_S` = components depending nontrivially on exactly coordinates `S`; for Gaussian this is the Wick-monomial support decomposition). `P'_x` keeps `H_S` iff `S\cap \text{cube}(x)=\varnothing`; hence `(I-P'_x)` keeps `H_S` iff the cube meets `S`. Therefore `T` acts diagonally with eigenvalue
\[
\lambda(S)=\frac{\#\{x\in\Lambda:\ \text{cube}(x)\cap S\ne\varnothing\}}{n'^d}\ge
\frac{\#\{x:\ s\in\text{cube}(x)\}}{n'^d}=1
\]
for any chosen `s∈S`, since every fine site lies in exactly `n'^d` cubes (for `n'≤M`). Thus `T≥I`; compression `PTP≥PIP=I` gives (3.1) because `P` is an orthogonal projection. `□`

**Exact equality in product Gaussian / finite product models (`PROVED`).**
- In product standard Gaussian with block averages over `2^d` fine sites, single-site linear contrasts `v=Σ_{s∈block}a_sφ_s` with `Σa_s=0` lie in `H_v` (orthogonal to all coarse block averages) and in `ker(T-I)` (single-site ANOVA components have `λ=1`). Since `T≥I`, `λ_min(D_block)=1` and `α_D=1` exactly for every `d,n',L`.
- `checks.py §E` verifies this exactly on a **non-Gaussian** product `±1` spin model (`M=4,d=1,n'=2`, `L²({±1}^4)`): all 15 nonempty monomial eigenvalues `λ(S)≥1`, the four singletons have `λ=1`; `v=s_0-s_1` is `L²`-orthogonal to the coarse span `{c_0^i c_1^j, 0≤i,j≤2}` and lies in `ker(T-I)`, so `λ_min(D_block)=1`.

**Consequence for Opening 14.** At the product-Haar/top zero-coupling baseline, uniform `λ_min(D_block)≥1`, `α_D≤1` is theorem, not a conjecture; exact product-Gaussian value is `1`. A nontrivial fibre-margin bound is only needed where correlations/non-product intermediate laws enter; Theorem 4 below shows even bounded fixed-aspect `α_D≈19.1` does not save the RP Gaussian from failing `R_coh`, `(W)` and `M2`.

---

## 4. RP Gaussian family: exact `R_coh=3N(N-V)/(3N-V)` and `n'^2→n'^3→n'^4` obstruction (`COUNTEREXAMPLE`, `PROVED`)

### 4.1 Model (same as report §3 and report Thm 5.1)

`N` coarse blocks with `2N` centered Gaussian variables `x=(c_0..c_{N-1},d_0..d_{N-1})`, covariance
\[
\mathrm{Cov}(x)=C=I_{2N}+\tfrac1N J_{2N};
\]
coarse `σ`-field generated by `c`; a cube `S_y` consists of `V` translated blocks, `ρ=V/N≤½`; `P'_y=E[·|x_{\text{outside }S_y}]`, `Q=E[·|c]`, `P=I-Q`, `w_y(g)=P P'_y(g∘c)`. `C` is positive (`eigenvalues 1,3`) and reflection-positive (`C_{A,\theta A}=N^{-1}J\succeq0`).

### 4.2 Exact linear-sector coherence (`PROVED`)

Take linear coarse `g=a·c`. Projection onto outside `S_y` gives conditional expectation vector with multiplier `δ_y=(Σ_{l∈S_y}a_l)/(3N-2V)` and
\[
w_y=\delta_y\,u_y,\qquad
u_y=\big(-\tfrac{N-V}{2N}\,\mathbf 1_c,\ \mathbf 1_{S_y^c}\text{ on }d\text{-coordinates}\big).
\tag{4.1}
\]
Since `C=I+J/N`,
\[
\langle w_y,w_z\rangle_C
=\delta_y\delta_z\Big(|S_y^c\cap S_z^c|+\frac{(N-V)^2}{2N}\Big)
=\delta_y\delta_z\Big(N-2V+|S_y\cap S_z|+\frac{(N-V)^2}{2N}\Big),
\]
\[
\|w_y\|_C^2=\delta_y^2\,d_0,\qquad
d_0:=\frac{(N-V)(3N-V)}{2N}.
\tag{4.2}
\]
Let `K=(N-2V+c_0)J+O`, `c_0=(N-V)^2/(2N)`, `O_{yz}=|S_y\cap S_z|`. On any finite abelian group, `O` is circulant with eigenvalues `|\hat 1_S(χ)|²∈[0,V²]`; the constant character has value `V²`. Thus:
- constant `K`-eigenvalue: `N(N-2V+c_0)+V² = 3(N-V)²/2`;
- nonconstant `K`-eigenvalues: `|\hat 1_S(χ)|²≤V²`.

For `V≤N/2`, `V²≤N²/4<3N²/8≤3(N-V)²/2`; hence `λ_max(K)=3(N-V)²/2`, attained at constant `δ`. Constant `δ` is attained by `a=1` (uniform common mode). Since the denominator is `δ^T(d_0I)δ`, for all linear coarse `g`
\[
\boxed{\ R_{\rm coh}^{\rm lin}(a)\le \frac{\lambda_{\max}(K)}{d_0}
=\frac{3N(N-V)}{3N-V},\qquad
\text{equality at }a=1.\ }
\tag{4.3}
\]
Check against corpus: `N=16,V=1` gives `720/47=15.31914894`, exactly the dense `R_coh` quoted in M2_LEAKAGE §3.2. Shape-independent. Full `R_coh≥R_coh^{\rm lin}`.

### 4.3 Legal 4D tori: divergence beyond `C n'^3` (`COUNTEREXAMPLE`, `PROVED`)

For legal 4D tori `N=L^4` coarse blocks, cube side `n` coarse blocks (`V=n^4`), fine cube `n'=2n`, and legal window `L=2n+4=n'+4`, we have `ρ=(n/L)^4≤1/256≤1/16`. Hence
\[
R_{\rm coh}\ \ge\ \frac{3N(N-V)}{3N-V}
=N\,\frac{3(1-\rho)}{3-\rho}
\ \ge\ \frac{45}{47}N
=\frac{45}{47}(n'+4)^4,
\tag{4.4}
\]
and
\[
\frac{R_{\rm coh}}{n'^3}\ \ge\ \frac{45}{47}\frac{(n'+4)^4}{n'^3}
\sim \frac{45}{47}\,n'\ \longrightarrow\infty .
\tag{4.5}
\]
Thus **for every `C<∞` there is a legal torus with `R_coh>C n'^3`**; the sharp `n'^3` diagonal target fails in a positive, reflection-positive block/fibre Gaussian law. Exact table (`checks.py §D`, floats of exact Fractions):

| `n` | `n'` | `L` | `ρ=(n/L)^4` | `R_coh/n'^3` | `κ=f(ρ)` | `α_D` |
|---:|---:|---:|---:|---:|---:|---:|
| 2 | 4 | 8 | 0.003906 | 63.833 | 0.19917 | 307.12 |
| 4 | 8 | 12 | 0.012346 | 40.165 | 0.19736 | 97.12 |
| 8 | 16 | 20 | 0.025600 | 38.390 | 0.19451 | 46.79 |
| 16 | 32 | 36 | 0.039018 | 49.907 | 0.19162 | 30.67 |
| 32 | 64 | 68 | 0.049042 | 78.852 | 0.18944 | 24.39 |
| 64 | 128 | 132 | 0.055262 | 139.332 | 0.18809 | 21.63 |

(The ratio is non-monotone at small `n` but obeys the exact lower bound (4.4), which diverges like `(45/47)n'`.)

### 4.4 Same model: exact `κ`, weighted `Λ`, fibre margin `α_D` (`PROVED`)

Constant-mode block calculation (report (3.7), report Thm 5.1; exact `Fraction` recheck `checks.py §C`): with `γ=ρ²/(3-2ρ)`, `r=ρ/(3-2ρ)`,
\[
A=\frac{\rho+\gamma}{2}=\frac{\rho(3-\rho)}{2(3-2\rho)},\quad
C_{\rm off}^2=\frac{(\rho-\gamma)^2}{12},\quad
D_0=\frac{5\rho+\gamma}{6}=\frac{\rho(5-3\rho)}{2(3-2\rho)}.
\]
Hence
\[
\kappa=\frac{C_{\rm off}^2}{A D_0}
=\frac{3(1-\rho)^2}{(3-\rho)(5-3\rho)},\qquad
\Lambda=W=\frac{C_{\rm off}^2}{A}=D_0\kappa
=\frac{3\rho(1-\rho)^2}{2(3-2\rho)(3-\rho)}.
\tag{4.6}
\]
At `ρ=1/16`: `κ=675/3619≈0.18651561`, `Λ=W=675/69184≈0.00975659`, `D_0=77/1472`, `α_D=1/D_0=1472/77≈19.11688`. Fourier diagonalization (report §5) gives `D` eigenvalues `D_0` (constant) and `ρ+β_j` (`j≠0`, `β_j≥0`). Since `D_0<ρ` for `0<ρ<1`, `λ_min(D)=D_0` exactly and
\[
\alpha_D=\frac{2(3-2\rho)}{\rho(5-3\rho)}.
\tag{4.7}
\]
Consequences (`PROVED` for the RP Gaussian linear sector; `COUNTEREXAMPLE` for non-Wilson positivity/RP class; **not** an actual-Wilson statement):
- `κ≥675/3619` uniformly for all legal tori with `ρ≤1/16` and all rungs (report), so M2 fails for every fixed `K`; here `κ` stays `≈0.186-0.199`.
- `Λ=W` stays `≈0.001-0.0098` on legal tori (constant at fixed `ρ`), so weighted coherence `(W)_K` (`Λ≤K/n'^2`) fails for every fixed `K`; moreover `Λ` is **bounded below** by a positive constant while `n'→∞`.
- `R_coh` grows like `Θ(N)=Θ(n'^4)` on fixed-aspect legal tori (in fact `R_coh/n'^3→∞`), so **both** the dead `R_coh≤Cn'^2` and the sharp proposed `R_coh≤Cn'^3` target fail in this class.
- `α_D=O(1/ρ)` is bounded at fixed aspect (`≤1472/77` when `ρ≥1/16`; exactly `1472/77` at `ρ=1/16`), yet all three coherence/leakage targets still fail. Along a large-torus fixed-`n` sequence `L→∞`, `ρ→0` and `α_D~6/(5ρ)=Θ((L/n)^4)→∞`, so uniform-in-`L` fibre margin fails too.
- Mode structure: the `R_coh` maximizer is the **constant/common** Fourier mode (`a=1`); nonconstant linear modes obey `R_coh(χ)≤V²/d_0=2N V²/[(N-V)(3N-V)]`. At fixed `n` (`V` fixed, `N→∞`) this vanishes like `Θ(V²/N)`, so common-mode elimination at fixed `n` removes the `R_coh` blow-up there; along fixed-aspect legal tori `V²/d_0=Θ(N)` too because `V=n^4` grows, so removing only the constant mode does not cure fixed-aspect divergence.

**Scope.** The model is a finite-dimensional Gaussian law with all-to-all covariance `I+J/N`, not a local 4D SU(2) Wilson measure. Its role is an exact **class obstruction**: positivity, reflection positivity, bounded fibre margin (at fixed aspect), and even `R_coh≤Cn'^3` are mutually insufficient without Wilson-specific locality/gauge cancellation/pinning.

---

## 5. Exact finite-dimensional obstruction/test inventory (`checks.py`)

All items `PROVED` by exact rational identities or finite enumeration; no floats used in assertions.

| § | Test | Result |
|---|---|---|
| A | Scalar block families S1/S2, `n'=2,4,8,16` | `τ^{-1}Λ≤κ≤α_DΛ`; both equalities in scalar case; S1 shows bare `Λ≤K/n'^2 ⇒ κ≤K/n'` false; S2 shows `(W)` not necessary for M2 |
| B | `A=1`, `D=diag(1/4,4)`, `C=(1,0),(0,1),(1,1)` | upper equality `κ=α_DΛ=4`; lower equality `κ=τ^{-1}Λ=1/4`; interior `κ=17/4∈(1/2,8)` |
| C | RP Gaussian constant-mode blocks for `ρ=1/16,1/8,1/4,1/2` | exact `κ=f(ρ)`, `Λ=D_0κ=W(ρ)`, `D_0<ρ`; `ρ=1/16`: `(κ,Λ,D_0,α_D)=(675/3619, 675/69184, 77/1472, 1472/77)` |
| D | RP `R_coh^lin=3N(N−V)/(3N−V)` for `(N,V)` incl. `(16,1)=720/47`; legal 4D tori table `n=2..64` | exact formula; `R_coh/n'^3` lower bound `(45/47)(n'+4)^4/n'^3`; exceeds `100` at `n'=128` and diverges |
| E | Product `±1` spin finite model `M=4,d=1,n'=2` | all 15 nonempty monomial eigenvalues `λ(S)≥1`, min `=1`; `s_0−s_1⊥` coarse span and in `ker(T−I)`; `λ_min(D_block)=1` |

Run: `cd the working archive && python3 checks.py > checks.log` → **SUMMARY PASS=126 FAIL=0**.

---

## 6. Files and public submission

- `the working archive` - this report.
- `the working archive` - pure-stdlib exact checker (`fractions.Fraction`, exit 0).
- `the working archive` - captured output (126 PASS / 0 FAIL).

**Public candidate for integrator (`research/report.md`):** curated exact results: Theorem 2.1 + quantifier repair, Theorem 3.1 product-measure `T≥I/α_D≤1`, Theorem 4 exact RP `R_coh` counterexample to `R_coh≤C n'^3`, with explicit labels that all counterexamples are non-Wilson RP Gaussian and all Wilson targets remain `OPEN`. Submission command intended:
```
python3 the release process/submit_public.py --wave report --slot report \
  --title "Coherence/fibre obstructions: RP Gaussian R_coh ~ n'^4 and product-measure fibre margin" \
  --summary "Exact weighted-vs-M2 fibre dictionary; product-measure T>=I (alpha_D<=1); reflection-positive Gaussian R_coh=3N(N-V)/(3N-V) ~ n'^4 refutes sharp R_coh<=C n'^3 in the non-Wilson RP class." \
  --theme block --src the working archive --dest research/report.md \
  --results-note "PROVED: kappa between Lambda/tau and alpha_D Lambda (sharp); product measures give lambda_min(D)>=1, alpha_D<=1; RP Gaussian linear sector has R_coh=3N(N-V)/(3N-V) with R_coh/n'^3~(45/47)n'->infinity, while kappa>=675/3619 and Lambda=675/69184 at rho=1/16; all are non-Wilson results, Wilson targets OPEN."
```
(Actual submission status recorded in final reply / below after running `submit_public.py`.)

---

## 7. Open / blockers

- **OPEN (actual 4D SU(2) Wilson):** `(W)_K`, `M2` (`κ≤K/n'^2`), `R_coh≤C n'^3`, uniform `α_D≤α_0` for interacting/intermediate tower laws, and all-order weak-coupling control. Nothing here proves or refutes any of these for actual Wilson.
- **OPEN:** whether some Wilson-specific locality/gauge-invariance class removes the RP common-mode `R_coh~n'^4` obstruction (positive evidence: product-Gaussian localized channels have `R_coh=O(n'^3)` and `α_D=1`; product-measure baseline `T≥I`).
- **OPEN:** optimal `R_coh≤C n'^3` constant `C` in local product/interacting Gaussian models beyond single-edge exact `(2/3)n'^3` and cube-average table (report ratios `0.113→0.414` at `n'=2..8`); not pursued further here.
- **Dependency note:** report reports for openings 13/14/15 (`report..138`) were still skeletons when read; report baseline (report/128/129/133/134/136/295, report, report) was used. This report supersedes nothing from report; re-check against any later report reports when they land.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
