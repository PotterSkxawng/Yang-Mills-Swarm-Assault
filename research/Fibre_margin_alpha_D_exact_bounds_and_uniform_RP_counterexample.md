# report - Cavalry Fibre Margin: exact bounds for `alpha_D = ||D_block^{-1}|| = 1/lambda_min(D_block)` and uniform counterexample tests

**Slot:** report (Cavalry Fibre Margin) · **Wave:** report · **Date:** 2026-12-23
**Labels (strict):** `PROVED` (exact finite-dimensional/Hilbert-space algebra or exact rational arithmetic), `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL` (floating-point finite computation; exact rational matrices where stated), `QUOTE`, `COUNTEREXAMPLE` (scope stated), `OPEN`.

**Scope statement.** Actual 4D SU(2) Wilson uniform control of `alpha_D` along the weak-coupling/intermediate-law tower remains **`OPEN`**. No unconditional actual-Wilson bound or actual-Wilson refutation is claimed. The new positive statements below are exact operator algebra, exact rational finite-dimensional Gaussian computations, exact finite 2D Z2 gauge data, and one exact non-Wilson reflection-positive Gaussian counterexample. No new external result is used; external status context is from the report survey and `external_research/HANDOFF.md` (Clay page still "Unsolved"; no new proof among Shoal issues #8/#11, an external public claim package commit `319ecd5274241200b27bb5b143a59133fd670ea6`, Alpoge-Sussman, rStation claims, etc.; those sources are cited only, not used as proof input).

---

## 0. Verdict at a glance

1. **Exact fibre-margin ↔ Schur-margin theorem (`PROVED`, §1).** On the positive block decomposition
   `T = [[A,Z*],[Z,D]]`, `A = QTQ|_{H_c}`, `D = D_block = PTP|_{H_v}`, `S_V = D - Z A^{-1} Z*`,
   `kappa = ||A^{-1/2} Z* D^{-1} Z A^{-1/2}||`, `alpha_D = ||D^{-1}|| = 1/lambda_min(D)`, and
   `alpha = ||T^{-1/2} P T^{-1/2}|| = 1/lambda_min(S_V)`, one has
   \[
   \boxed{\ (1-\kappa)D \preceq S_V \preceq D,\qquad
   \lambda_{\min}(S_V)\le \lambda_{\min}(D)\le \frac{\lambda_{\min}(S_V)}{1-\kappa},\qquad
   \alpha_D\le \alpha\le \frac{\alpha_D}{1-\kappa}.\ }
   \tag{0.1}
   \]
   Both bounds are sharp on scalar blocks. Consequently, on any class with a uniform `kappa <= kappa_0 < 1`, a uniform upper bound on `alpha_D` is **equivalent** to a uniform bound on the Schur parameter `alpha = C_A^{min}` (and to `lambda_min(S_V) >= c>0`), up to the factor `1/(1-kappa_0)`. In particular the fibre-margin target R2 is not a different analytic problem from the Schur/coarse margin once `kappa` is separated from 1.
2. **Exact rational product-Gaussian chaos `m <= 4` spectra (`PROVED` exact rational matrices; exact rational PSD brackets, §2).** For one-dimensional product Gaussian fine variables with `Lf=2Lc` sites, pair-average coarse variables and cube side `n'=2`, the operator `T=(1/2)Σ_x(I-P'_x)` is diagonal in the Hermite-chaos basis with eigenvalues `Lc-c(alpha)/2 ∈ [Lc-1,Lc]` (`c(alpha)∈{0,1,2}` is the number of cube anchors covering the Hermite support). Hence on every chaos degree `m>=1`,
   \[
   (L_c-1)I\preceq T\preceq L_c I,\qquad
   (L_c-1)I\preceq D_{\rm block}\preceq L_c I,\qquad
   \frac1{L_c}\le \alpha_D\le \frac1{L_c-1}\quad(L_c\ge2).
   \tag{0.2}
   \]
   Exact rational compressed matrices for `Lc=2` (`m=1,2,3,4`) give `lambda_min(D)=1`, `lambda_max(D)=2` (`=1` at `m=1`), `alpha_D=1`; the exact rational minima are certified by rational `LDL^T` brackets `[0.999,1.001)`. For `Lc=3` (`m=1,2,3`) `lambda_min(D)=2`, `lambda_max(D)=3`, `alpha_D=1/2` (brackets `[1.999,2.001)`, `[2,2.001)`); coarse `A` spectra are recorded in §2. Thus the product-Gaussian model has a **volume-uniform fibre gap** `alpha_D <= 1/(Lc-1)` (in fact improving with volume), not a counterexample to uniform `alpha_D`.
3. **Exact 2D Z2 gauge fibre-margin table (`NUMERICAL` finite dense/Lanczos data from the exact rational 4×2 model, §3).** On the report read-only exact model (`4×2` fine torus, `n'=2`, coarse `2×1`, `c0=2`), extended to seven couplings: `lambda_min(D)` rises from `1` at `m=0` to `1.31444` at `m=9/10`, while `lambda_max(D)=2`; `alpha_D=1/lambda_min(D)` falls from `1` to `0.76078`; `kappa` rises from `0` to `0.23922`; `lambda_min(S_V)=1/C_A^{min}=1` at every `m`. Thus `alpha_D` is bounded in `[0.7608,1]` on this testbed (uniform fibre margin holds), and the Schur bound `alpha_D<=alpha` loses a factor `lambda_min(D)/lambda_min(S_V)` up to `1.3144`.
4. **Exact non-Wilson RP-Gaussian counterexample to `(W) ⇒ M2` without a uniform fibre margin (`PROVED` exact Fraction formulas; `COUNTEREXAMPLE` in the positive RP block/fibre Gaussian class, §4).** For the all-to-all reflection-positive Gaussian block/fibre family with block fraction `rho=V/N`, exponential formulas from report Theorem 5.1 give `lambda_min(D)=rho(5+r)/6` with `r=rho/(3-2rho)`, `alpha_D=6/[rho(5+r)]`, `kappa_0=(1-r)^2/((1+r)(5+r)) -> 1/5`, and `Lambda_max = rho(1-r)^2/[6(1+r)]` (constant mode maximizes `Lambda` for every `rho<=1/2`). Choosing `rho = 6K/n'^2 <= 1/2` yields, for every `n' >= sqrt(12K)`,
   \[
   \boxed{\ C_{\rm wc}=n'^2\Lambda_{\max}=\frac{n'^2\rho(1-r)^2}{6(1+r)}=K\frac{(1-r)^2}{1+r}\le K,\qquad
   \alpha_D=\frac{n'^2}{K(5+r)}\sim\frac{n'^2}{5K}\to\infty,\qquad
   \kappa\to\frac15.\ }
   \tag{0.3}
   \]
   Thus `(W)` holds uniformly with constant `K` on all coarse modes, yet `kappa` stays `~1/5` and `kappa n'^2 -> infinity`, so M2 fails for every fixed `K_M`. This realizes a positive-definite full positive RP block/fibre law whose `alpha_D` diverges at the maximal rate `n'^2`, proving that a uniform fibre margin is a genuinely independent input and cannot be dropped from `(W) + (L) ⇒ M2`. It is non-Wilson (all-to-all, nonlocal), not an actual SU(2) Wilson counterexample; it embeds in 4D torus block/fibre geometry with coarse side `L=n^{3/2}`, `n'=2n`, `K=2/3` (aspect grows like `n^{1/2}`, §4.3).
5. **Actual Wilson.** Top strong-coupling step: `QUOTE` v7 Thm. 120 gives `alpha_D <= C_A^0 = 1+O(beta_W)` (as recorded in earlier working reports). Weak coupling, tuned `beta_j`, and all intermediate non-Wilson tower laws: **`OPEN`**; the product-Gaussian/2D Z2 tests show the target is consistent and quantitatively mild in solvable non-Wilson models, while §4 shows how it can fail in a positive RP model once locality/Wilson structure is absent. No actual-Wilson conclusion beyond `OPEN` is asserted.
6. **Files/checks.** `python3 checks.py` gives **161 PASS / 0 FAIL** (`checks.log`); `python3 rp_scaling.py`, `python3 gauss_chaos.py ...`, `python3 z2_alpha.py` reproduce the tables.

---

## 1. Fibre-margin dictionary and exact bounds (`PROVED`)

### 1.1 Notation
Let `T = n'^{-d}Σ_{x∈X'}(I-P'_x) = [[A,Z*],[Z,D]]` on `H_c⊕H_v`, where `H_c=ran Q`, `H_v=ran P`, `P=I-Q`, `Q=E_{μ'}[·|c]`, `Z=P T U` (so `Z:H_c→H_v` and `Z*:H_v→H_c`), `A=QTQ|_{H_c}`, `D=P T P|_{H_v}=D_block`. Assume `A>0` on mean-zero `H_c`, `D>0` on `H_v`. Put
\[
\kappa:=\|A^{-1/2}Z^*D^{-1}ZA^{-1/2}\|=\|D^{-1/2}Z A^{-1/2}\|^2,\qquad
\alpha_D:=\|D^{-1}\|=\frac1{\lambda_{\min}(D)}=\frac1{d_{\min}}.
\]
The Schur complement of `A` is `S_V:=D-Z A^{-1}Z^*`. Since `T>0`, `S_V>0`. Recall (`QUOTE` earlier working reports, rederived): `T^{-1}` has lower-right block `S_V^{-1}=T^{-1}|_{H_v}`, and
\[
\alpha:=\|T^{-1/2}P T^{-1/2}\|=\|S_V^{-1}\|=\frac1{\lambda_{\min}(S_V)}.
\]
Indeed `||T^{-1/2} P T^{-1/2}|| = ||T^{-1/2}P||^2 = λ_max(P T^{-1}P) = ||(T^{-1})_{vv}|| = ||S_V^{-1}||`.

### 1.2 Proposition 1.1 (sharp fibre/Schur equivalence; `PROVED`)
Let `K:=D^{-1/2} Z A^{-1/2}`; then `||K||^2=κ`, and
\[
D^{-1/2}Z A^{-1}Z^*D^{-1/2}=K K^*,\qquad 0\preceq KK^*\preceq κ I.
\]
Hence
\[
S_V=D-ZA^{-1}Z^*=D^{1/2}(I-KK^*)D^{1/2},\qquad
(1-κ)D\preceq S_V\preceq D.
\]
Taking `λ_min` gives `(1-κ)d_min <= λ_min(S_V) <= d_min`, hence `alpha_D <= alpha <= alpha_D/(1-κ)`. Multiplication by `1/(1-κ)` is sharp: on any scalar block `A,Z,D>0`, `κ=Z^2/(AD)`, `S_V=D-Z^2/A=D(1-κ)`, so `alpha = alpha_D/(1-κ)` and `alpha_D<=alpha` hold with equality in the upper bound; `Z=0` gives `alpha=alpha_D`. Exact Fraction checks for three scalar blocks and the positive-definite family `A=1,Z=1/n',D=2/n'^2` (`C_wc=1`, `κ=1/2`, `alpha_D=n'^2/2`, `alpha=n'^2=alpha_D/(1-κ)`) pass in `checks.py §A`.

**Corollary 1.2 (`PROVED`).** If on a class `κ <= κ_0 <1`, then uniform `alpha_D <= α_0` and uniform `alpha <= α_0/(1-κ_0)` are equivalent. Equivalently, using `C_A^{min}=alpha`, the R2 fibre margin `lambda_min(D_block) >= λ_0` is equivalent (up to `1-κ_0`) to the report hypothesis `lambda_min(S_V) >= λ_0(1-κ_0)`, i.e. to `C_A^{min} <= 1/[λ_0(1-κ_0)]`. This does not discharge either input for Wilson; it identifies them.

### 1.3 Compression bounds (`PROVED`)
Since `D=P T P|_{H_v}` is a compression of `T` and `0<=D<=T<=c_0 I` whenever `T<=c_0 I` (on legal torus geometry `c_0=|X'|/n'^d=(L/n)^d`), one has
\[
\lambda_{\min}(S_V)\le\lambda_{\min}(D)\le\lambda_{\max}(D)\le\lambda_{\max}(T)\le c_0,
\qquad \frac1{c_0}\le\alpha_D.
\]
The upper bound `alpha_D<=1/lambda_min(S_V)=alpha` is Proposition 1.1; the lower bound `alpha_D>=1/c_0` is trivial but useful (it shows `alpha_D` cannot be smaller than `1/c_0` once `D` is invertible and `T<=c_0I`).

### 1.4 Strong-coupling Wilson quote
`QUOTE` (report §2.2 / report §3, from v7 Thm. 120): at the top actual-Wilson strong-coupling step, `alpha_D <= alpha <= C_A^0 = 1+O(beta_W)` (uniform in `n`). Equivalently `lambda_min(D_block) >= 1/(1+O(beta_W))`; in particular `alpha_D` is bounded by `~1` at sufficiently strong coupling. All weak-coupling and intermediate tower rungs are `OPEN`.

---

## 2. Exact product-Gaussian chaos `m<=4` computation (`PROVED` matrices; exact rational PSD brackets)

### 2.1 Model
`Lf=2Lc` iid standard normal fine variables `φ_0,...,φ_{Lf-1}`. Coarse variables `c_j=(φ_{2j}+φ_{2j+1})/√2`, `j=0,...,Lc-1` (block size `2`, coarse side `Lc`). Cube side `n'=2`, fine anchors `x∈Z_{Lf}`, cube variable `m_x=(φ_x+φ_{x+1})/√2`; `P'_x=E[·|φ_x,φ_{x+1}]`, `T=(1/2)Σ_{x} (I-P'_x)` (this matches `n'^{-d}Σ_{x∈X'}` with `|X'|=Lf`, `n'^d=2`). Coarse projection `Q=E[·|c_0,...,c_{Lc-1}]`, `P=I-Q`, `D_block=P T P|_{H_v}`. `H_v` is all functions orthogonal to coarse functions; because conditional expectations onto linear Gaussian subspaces preserve Wiener chaos, all operators are block diagonal by chaos degree `m`.

### 2.2 Exact diagonalization of `T`
Use non-orthonormal probabilists Hermite basis `H_α(φ)=∏_i He_{α_i}(φ_i)` with `|α|=m`, Gram `G_α=∏_i α_i!` (exact rational diagonal). Then `P'_x` is diagonal in `H_α`: it keeps `H_α` iff `supp(α)⊆{x,x+1}`, and kills it otherwise. Hence `T` is diagonal with
\[
t_\alpha=L_c-\frac{c(\alpha)}2,\qquad
c(\alpha)=\#\{x\in\mathbb Z_{Lf}:\operatorname{supp}(\alpha)\subseteq\{x,x+1\}\}\in\{0,1,2\}
\]
for `m>=1` (support size 1 -> c=2; support size 2 adjacent -> c=1; otherwise 0). Therefore
\[
(L_c-1)I\preceq T\preceq L_c I\quad(\text{on }m\ge1),\qquad
(L_c-1)I\preceq D_{\rm block}\preceq L_c I,\qquad
\frac1{L_c}\le\alpha_D\le\frac1{L_c-1}.
\]
So product Gaussian has an exactly computable, volume-uniform fibre margin. The coarse subspace in chaos `m` is spanned by `∏_j He_{β_j}(c_j)`, `|β|=m`, expanded in `H_α` with rational coefficients `∏_j binom(β_j,α_{2j})` (the common `2^{-m/2}` scalar cancels in the projection). `gauss_chaos.py` builds `B`, `Gq=B^T G B`, exact rational nullspace `V` of `B^T G` (`H_v`), and the exact rational pencils `(V^T G T V, V^T G V)` for `D_block` and `(B^T G T B, Gq)` for `A`; eigenvalues are computed in double precision and `lambda_min` is certified by exact rational `LDL^T` PSD tests `λ_lo G <= M` PSD and `λ_hi G - M` not PSD.

### 2.3 Table (exact matrices; certified `lambda_min` brackets)
| `Lc` | `Lf` | chaos `m` | `dim H_v^m` | exact bracket for `λ_min(D)` | `λ_min(D)` | `λ_max(D)` | `alpha_D` | `λ_min(A), λ_max(A)` |
|---:|---:|---:|---:|---|---:|---:|---:|---|
| 2 | 4 | 1 | 2 | `[0.999, 1.001)` | `1` (exact: `T=I`, `D=I`) | `1` | `1` | `[1,1]` |
| 2 | 4 | 2 | 7 | `[0.999, 1.001)` | `1` | `2` | `1` | `[5/4, 7/4]` |
| 2 | 4 | 3 | 16 | `[0.999, 1.001)` | `1` | `2` | `1` | `[11/8, 15/8]` |
| 2 | 4 | 4 | 30 | `[0.999, 1.001)` | `1` | `2` | `1` | `[23/16, 31/16]` |
| 3 | 6 | 1 | 3 | `[1.999, 2.001)` | `2` | `2` | `1/2` | `[2,2]` |
| 3 | 6 | 2 | 15 | `[2.000, 2.001)` | `2` | `3` | `1/2` | `[9/4, 23/8]` |
| 3 | 6 | 3 | 46 | `[2.000, 2.001)` | `2` | `3` | `1/2` | `[19/8, 3]` |

(`gauss_chaos_L2.out`, `gauss_chaos_L3.out`; `checks.py §B` asserts the PSD brackets, `T`-eigenvalue range, and `alpha_D=1/λ_min(D)`.) The `Lc=2,m=1` case has `t_α=1` for every basis vector, so `T=I` and `D=I` exactly; for `m>=2` the rational matrices give `lambda_min(D)=1` and `lambda_max(D)=2` to all printed digits, with exact bracket `[0.999,1.001)`. For `Lc=3` the exact minimum `2` is bracketed by `[2,2.001)` (PSD at `2` true, non-PSD at `2.001`). All rational matrices are in the non-orthonormal Hermite basis; `G` is positive diagonal, so the generalized eigen problem is exact and no floating quadrature enters the matrices.

**Reading.** (i) This satisfies the report P2 request for exact Gaussian-chaos `m<=4` `lambda_min(D_block)` (at `Lc=2` all `m<=4`; `Lc=3` `m<=3`; `Lc=3,m=4` not run). (ii) It shows a local product Gaussian's `alpha_D` is not merely bounded but decays like `1/Lc`; any uniform-counterexample search for `alpha_D` must use correlated/fibre-coupled measures (as in §4), not product Gaussian. (iii) The exact bound `T>= (Lc-1)I` is a product-measure phenomenon; correlated Gaussian alias rows in earlier working reports have `lambda_min(D)>1` but with different geometry/normalization, not contradicting `[Lc-1,Lc]` here.

---

## 3. Exact 2D Z2 gauge `4×2` fibre-margin table (`NUMERICAL` dense/Lanczos on exact rational model; extends report)

We import the read-only exact finite 2D Z2 model of report (`the working archive`: fine torus `4×2`, coarse `2×1`, `n'=2`, exact rational orbit weights `(1+mU_p)`, dense orbit transfer matrices), and compute `lambda_min(D_block)`, `lambda_max(D_block)`, `alpha_D=1/lambda_min(D)`, `kappa`, `C_A^{min}=1/lambda_min(S_V)` (`z2_alpha.py` → `z2_alpha.out`; `checks.py §D` parses and rechecks identities). Values are double precision (dense algebra + Lanczos); the finite weights/projections are exact rationals before floating diagonalization.

| `m` (Z2 coupling) | `λ_min(D)` | `λ_max(D)` | `alpha_D=1/λ_min(D)` | `κ` | `λ_min(S_V)=1/C_A^{min}` |
|---:|---:|---:|---:|---:|---:|
| 0 | 1.0000000000 | 2.0000000000 | 1.0000000000 | 2.13e-30 | 1 |
| 1/10 | 1.0000999900 | 2.0000000000 | 0.9999000200 | 9.998000e-05 | 1 |
| 1/5 | 1.0015974400 | 2.0000000000 | 0.9984051077 | 1.594892e-03 | 1 |
| 1/2 | 1.0586080586 | 2.0000000000 | 0.9446366782 | 5.536332e-02 | 1 |
| 3/5 | 1.1130499251 | 2.0000000000 | 0.8984322962 | 1.015677e-01 | 1 |
| 4/5 | 1.2596723908 | 2.0000000000 | 0.7938572023 | 2.061428e-01 | 1 |
| 9/10 | 1.3144399073 | 2.0000000000 | 0.7607803099 | 2.392197e-01 | 1 |

(The first four rows reproduce report `logs/checks.log §D`; `m=1/10,3/5,9/10` are new.) `c0=2` here and indeed `1<=λ_min(D)<=λ_max(D)=2`. `alpha_D` is nonincreasing in `m` and bounded in `[0.76078,1]`; `λ_min(S_V)=1` throughout, so Proposition 1.1 gives `(1-κ)D <= S_V <= D` with `λ_min(D)>=1` and the loss factor `alpha/alpha_D = λ_min(D)` rises from `1` to `1.31444` by `m=9/10`. At strong coupling `λ_min(D)=1+m^4+O(m^6)`, `κ=m^4+O(m^6)` numerically (`m=1/10`: `λ_min(D)-1=9.999e-5≈m^4=1e-4`; `κ=9.998e-5`), consistent with perturbation theory. **Conclusion for this testbed:** the fibre gap is strictly positive and even improving toward weak coupling; no divergence of `alpha_D` in 2D Z2 gauge. Not an actual 4D SU(2) statement.

---

## 4. Uniform counterexample: `(W)` holds while `alpha_D → ∞` and `kappa → 1/5` (`PROVED` exact Fraction formulas; non-Wilson RP-Gaussian class)

### 4.1 Model and exact spectra (`QUOTE` report Theorem 5.1 / report, rechecked exactly)
The positive reflection-positive all-to-all Gaussian block/fibre law on `N` blocks has `2N` centred variables `x=(c_0,...,c_{N-1},d_0,...,d_{N-1})` with covariance `C=I_{2N}+N^{-1}J_{2N}` (positive eigenvalues `1` mult. `2N-1`, `3` mult. `1`; RP since `C_{A,θA}=N^{-1}J>=0`). Coarse σ-algebra is generated by `c`; `d` are fibre modes. For a window cube `S_y` of `V` consecutive blocks, `ρ=V/N<=1/2`, the fine cube operator is (`QUOTE` report (5.1))
\[
M=\rho I_{2N}+\frac1{N(3N-2V)}\sum_{y=0}^{N-1}\mathbf 1_{S_y}\mathbf 1_{S_y}^T,
\qquad T=M\text{ in the }C\text{-inner product}.
\]
Fourier diagonalizing in the block index gives for mode `θ_j` `β_j = |\hat{\mathbf 1}_S(θ_j)|^2/[N(3N-2V)]`, with `β_0=γ:=V^2/[N(3N-2V)]=ρ r`, `r=ρ/(3-2ρ)`, and `0<=β_j<=γ` for `j≠0`.
- Constant Gaussian mode (`j=0`, in mean-zero function space): in `C`-orthonormal coarse/fibre basis `A_0=(ρ+γ)/2=ρ(1+r)/2`, `D_0=(5ρ+γ)/6=ρ(5+r)/6`, `C_0^2=(γ-ρ)^2/12=ρ^2(1-r)^2/12`. Hence
  \[
  \lambda_{\min}(D)=D_0=\frac{\rho(5+r)}6,\qquad
  \alpha_D=\frac1{D_0}=\frac6{\rho(5+r)},\qquad
  \kappa_0=\frac{C_0^2}{A_0D_0}=\frac{(1-r)^2}{(1+r)(5+r)},\qquad
  \Lambda_0=\frac{C_0^2}{A_0}=\frac{\rho(1-r)^2}{6(1+r)}.
  \]
- Nonzero modes `j≠0`: `A_j=D_j=ρ+β_j`, `C_j=β_j` (in the same `C`-orthonormal decomposition, `C=I` on these modes), so
  \[
  \kappa_j=\frac{\beta_j^2}{(ρ+β_j)^2}\le\frac{r^2}{(1+r)^2}\le\kappa_0,\qquad
  \Lambda_j=\frac{\beta_j^2}{ρ+\beta_j}\le\frac{γ^2}{ρ+γ}=\frac{\rho r^2}{1+r}.
  \]
  For `ρ<=1/2`, `r<=1/4`, and `5r^2+2r-1<=0` gives `r^2 <= (1-r)^2/6`, hence `Λ_j <= Λ_0` for all `j≠0`. Thus `λ_min(D)=D_0`, `alpha_D=6/[ρ(5+r)]`, `κ=κ_0`, and `Λ_max=Λ_0` hold exactly for all `N>=2`, `1<=V<=N/2` (formulas depend only on `ρ=V/N`). `rp_scaling.py`/`checks.py §C` verify all identities and inequalities in exact `Fraction` arithmetic; the dense checks of report §5 and earlier working reports confirm the formulas for `N=4..16`.

### 4.2 Scaling law (`PROVED`, non-Wilson `COUNTEREXAMPLE`)
Fix `K>0` and set `ρ=ρ(n'):=6K/n'^2` (for `n'^2>=12K`, `ρ<=1/2`); take any `N` with `V=ρ N` an integer (e.g. choose `N` a multiple of the denominator). Then, exact:
\[
C_{\rm wc}(n'):=n'^2\Lambda_{\max}=n'^2\Lambda_0
=K\frac{(1-r)^2}{1+r}\le K,
\qquad
\alpha_D(n')=\frac6{\rho(5+r)}=\frac{n'^2}{K(5+r)}\sim\frac{n'^2}{5K}\to\infty,
\]
\[
\kappa(n')=\kappa_0=\frac{(1-r)^2}{(1+r)(5+r)}\longrightarrow\frac15,
\qquad
\kappa(n')\,n'^2\longrightarrow\infty.
\]
Numerical table from `rp_scaling.out` (`K=1`, exact Fractions):
| `n'` | `ρ=6/n'^2` | `r` | `C_wc=n'^2Λ_0` | `alpha_D` | `κ` | `κ n'^2` |
|---:|---:|---:|---:|---:|---:|---:|
| 4 | `3/8` | `1/6` | `0.595238` | `3.09677` | `0.115207` | `1.8433` |
| 8 | `3/32` | `1/30` | `0.904301` | `12.7152` | `0.179662` | `11.498` |
| 16 | `3/128` | `1/126` | `0.976440` | `51.1189` | `0.194979` | `49.915` |
| 32 | `3/512` | `1/510` | `0.994133` | `204.720` | `0.198749` | `203.52` |
| 64 | `3/2048` | `1/2046` | `0.998535` | `819.120` | `0.199687` | `817.92` |
| 128 | `3/8192` | `1/8190` | `0.999634` | `3276.72` | `0.199922` | `3275.5` |

**Consequences.**
1. `(W)` holds uniformly with constant `K` (indeed `R_w(g)=n'^2||C^*g||^2/A(g)<=K` for all coarse `g`; at the constant Gaussian mode the ratio tends to `K`), yet `M2` (`κ<=K_M/n'^2`) fails for every fixed `K_M`, because `κ->1/5>0`.
2. The failure is entirely due to `alpha_D→∞`: by Proposition 1.1, `alpha = ||S_V^{-1}||` also grows like `~n'^2` (`D_0` small), so a uniform Schur margin fails simultaneously. This realizes the abstract block `S1` inside a full positive-definite positive-RP Gaussian law with all modes controlled, sharpening earlier working reports's `S1` witness and answering the report R2 `O`-side request in the non-Wilson RP class.
3. **Reconciliation with earlier working reports.** Their statement that `(W)` fails for this RP family is for fixed `ρ` while `n'→∞` (then `C_wc=n'^2Λ_0→∞`). When `ρ` is allowed to shrink as `ρ=6K/n'^2`, both `(W)` and `(L)` separate: `(W)` holds, `(L)` fails. So the RP obstruction has two faces: fixed-`ρ` refutes `(W)` alone; shrinking `ρ` refutes the sufficiency of `(W)` without uniform fibre margin. Both require Wilson-specific input for actual 4D SU(2).

### 4.3 Legal 4D torus embedding (`PROVED` arithmetic; model-class caveat)
Take `K=2/3`, `n=4^j`, `n'=2n`, coarse torus side `L=n^{3/2}=8^j`, number coarse blocks `N=L^4=2^{12j}`, cube volume in blocks `V=n^4=2^{8j}`. Then `ρ=V/N=2^{-4j}=1/n^2=6K/n'^2` and `L=8^j >= 2n=2·4^j` for `j>=1`; so `V,N` are integers and the block geometry fits a 4D torus with side `L>=2n` (coarse side grows like `n^{3/2}`, aspect `L/n=n^{1/2}->∞`, not fixed aspect). `checks.py §C` verifies these equalities for `j=1..4`, `C_wc<=2/3`, `alpha_D→∞`, `κ0→1/5`. This embeds the RP Gaussian law into legal 4D block/fibre geometry, but the law remains all-to-all (nonlocal, non-gauge, non-Wilson), so it is a **non-Wilson model-class counterexample**, not a counterexample to actual SU(2) Wilson.

---

## 5. What is proved vs open (status ledger)

| # | Statement | Status | Witness |
|---:|---|---|---|
| 1 | `S_V=D-ZA^{-1}Z*`, `(1-κ)D<=S_V<=D`, `alpha_D<=alpha<=alpha_D/(1-κ)`; equality sharp | `PROVED` | Prop. 1.1; `checks.py §A` |
| 2 | If `κ<=κ0<1`, uniform `alpha_D` ⇔ uniform Schur `alpha=C_A^{min}` | `PROVED` | Cor. 1.2 |
| 3 | `D_block<=T<=c0I`, `λ_min(S_V)<=λ_min(D)<=c0`, `alpha_D>=1/c0` | `PROVED` | §1.3 |
| 4 | Product Gaussian `Lf=2Lc`, `n'=2`: `(Lc-1)I<=T<=LcI`, `D_block` compression, `alpha_D<=1/(Lc-1)`; exact rational chaos tables `m<=4` | `PROVED` for rational matrices/bounds; exact PSD brackets; `NUMERICAL` eigen display | §2; `gauss_chaos.py`, `checks.py §B` |
| 5 | 2D Z2 gauge `4×2` exact model: `λ_min(D)` `1`→`1.31444`, `alpha_D` `1`→`0.76078`, bounded; `λ_min(S_V)=1` | `NUMERICAL` (finite dense/Lanczos on exact rational model) | §3; `z2_alpha.py`, `z2_alpha.out`, `checks.py §D` |
| 6 | RP Gaussian family: `λ_min(D)=ρ(5+r)/6`, `alpha_D=6/[ρ(5+r)]`, `κ=κ0`, `Λmax=Λ0` for `ρ<=1/2` | `PROVED` exact algebra (`QUOTE` report Thm 5.1 + recheck) | §4.1; `rp_scaling.py`, `checks.py §C` |
| 7 | Along `ρ=6K/n'^2`: uniform `(W)` with `C_wc<=K`, `alpha_D~n'^2/(5K)->∞`, `κ->1/5`, M2 fails; legal-geometry embedding `K=2/3,L=n^{3/2}` | `PROVED` arithmetic; `COUNTEREXAMPLE` in non-Wilson RP-Gaussian class | §4.2-4.3; `rp_scaling.out` |
| 8 | Top actual-Wilson strong-coupling `alpha_D<=C_A^0=1+O(β_W)` | `QUOTE` v7 Thm. 120 as in earlier working reports | §1.4 |
| 9 | Uniform `alpha_D` for actual 4D SU(2) Wilson at weak coupling / tuned tower / intermediate non-Wilson rungs | `OPEN` | §0, §6 |
| 10 | Actual-Wilson counterexample with `(W)` bounded and `alpha_D` diverging | `OPEN` (only non-Wilson RP counterexample constructed) | §4, §6 |

---

## 6. Open points / next attacks (`OPEN`)

1. **Actual Wilson uniform `lambda_min(D_block)` along the tuned tower.** The exact reduction (Prop. 1.1) says it is equivalent to uniform `alpha=C_A^{min}` once `kappa<=κ0<1`, and at the top strong-coupling step v7 gives it. At weak coupling and all intermediate non-Wilson rungs no proof exists. Ingredients attempted in corpus (single-link vMF conditional variance / gauge compression) are blocked by the rank-one heat-bath vs convolution-multiplier correction and non-tensorization (earlier working reports/report): the vMF heat-bath kernel is rank-one (`C_P=1`), so single-site Poincaré does not tensorize to the cube form `T`. A new collective/fibre-gap argument is needed; the exact identity `(Lc-1)I<=T` above is only for product Gaussian.
2. **Could actual Wilson `alpha_D` diverge?** No evidence either way. 2D Z2 gauge and product Gaussian have bounded/improving `alpha_D`; the RP scaling counterexample is nonlocal/non-Wilson. A Wilson-specific counterexample or bound is `OPEN`.
3. **`Lc=3,m=4` exact product-Gaussian computation** not run (we report `Lc=2,m<=4` and `Lc=3,m<=3`); extending to `Lc=3,m=4` (dim 126) or higher dimensions is a straightforward exact-rational computation.
4. **Gauge-invariant product Gaussian/2D testbeds beyond `n'=2`**: our product-Gaussian bound `(Lc-1)I<=T` is special to cube side `n'=2`; for general `n'` the analogous bound is weaker and not derived here. Whether 2D/3D Wilson/Gaussian have uniform `alpha_D` at all couplings is `OPEN` beyond the finite tables.

---

## 7. Credits and internal dependencies
- **report** (`research/report.md`, E3 Exploit-Scale): exact RP-Gaussian family and Theorem 5.1 formulas `κ=f(ρ)`, mode decomposition; our §4 uses these formulas as quoted and adds the `ρ=6K/n'^2` scaling and `Lambda_max`/`alpha_D` analysis.
- **report** (`the working archive`, E3): exact finite 2D Z2 `4×2` model `src/z2gauge.py`, rational orbit weights; our `z2_alpha.py` imports it read-only and extends the coupling table; values at `m=0,1/5,1/2,4/5` reproduce their log.
- **earlier working reports/earlier working reports** and **earlier working reports**: exact block algebras, `(W)`/M2 dictionary, `V_2` arithmetic, and the earlier working reports statements reconciled in §4.2; report §2.2 quote of v7 Thm. 120.
- **report** (`the working archive`): local first-chaos Gaussian alias operators; `explore_alphaD.py` imported it read-only and found `alpha_D<1` in that first-chaos model, motivating the product-Gaussian full-chaos exact calculation in §2.
- **report** (`research/report.md`) R2 target card and P2/O exploit list.
- **External status context only (no external proof/data used):** report `the working archive` and `external_research/HANDOFF.md`; Clay page still "Unsolved"; Shoal <https://shoal.club/shoal/yang-mills-mass-gap> issues #8/#11; an external public claim package `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0); Alpoge-Sussman `ethanwsussman/Yang--Mills--LLM-experiment` (cite only, unlicensed); rStation etc. as listed there. No external claims are promoted; no 4D SU(2) Wilson mass-gap proof is claimed.

---

## 8. Reproducibility
From `[redacted]/yang-mills/the working archive`:
```sh
python3 checks.py                 # 161 PASS / 0 FAIL -> checks.log (runs exact Gaussian and RP checks)
python3 rp_scaling.py             # exact Fraction RP scaling table -> rp_scaling.out
python3 gauss_chaos.py 2 1,2,3,4  # exact rational product-Gaussian Lc=2 m<=4
python3 gauss_chaos.py 3 1,2,3    # exact rational product-Gaussian Lc=3 m<=3
python3 z2_alpha.py               # 2D Z2 4x2 table (imports read-only report model; ~100 s)
```
`checks.py §D` reads `z2_alpha.out` if present (already generated in this slot). All files are pure Python 3 stdlib except the read-only import of `the working archive` in `z2_alpha.py` and `the working archive` in `explore_alphaD.py`; no writes occur outside `the working archive`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
