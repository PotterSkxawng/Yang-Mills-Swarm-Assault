# report - All-Chaos Gaussian Resampling-Poincaré Barrier for the UV-Wing `(GC*)`

**Campaign:** C21 - UV-wing `(GC*)/(CD-poly-W)`: fine/fibre witness or barrier
**Role:** E1 Computation/Certification 1
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `NUMERICAL`, `OPEN` (labels stated once in §6).

---

## 0. Verdict

1. **New theorem (`PROVED`, Gaussian class):** Let `X` be *any* centered Gaussian vector on a finite torus `Λ_L=(Z/LZ)^d` with covariance satisfying `0 < m I ≼ C ≼ M I` (not necessarily stationary, circulant, or diagonal). For every cube side `n`, every translated-cube resampling family `P_x = E[·|X_{Λ\V_x}]`, and **every** `f ∈ L²(σ(X))` (arbitrary nonlinear, multivariate, oscillatory, high-chaos, random-environment or tensor-network functional of `X`),
   \[
   \frac{E_n(f)}{\operatorname{Var}(f)}
   \;\ge\; \frac{m}{M},
   \qquad
   E_n(f):=\frac1{n^d}\sum_{x\in\Lambda_L}\mathbb E\big[(f-P_x f)^2\big].
   \tag{0.1}
   \]
   Thus **no centered Gaussian field with a uniform covariance spectral gap can be a `(GC*_1)` fine/fibre witness**, regardless of nonlinearity, chaos degree, block/fibre structure, or torus size.

2. **Constant `m/M` is sharp (`PROVED`).** On the 1D torus of `N` sites with `n=1`, the rank-one covariance
   `C_N = m I_N + (M-m) J_N/N` has eigenvalues `m` (multiplicity `N-1`) and `M` (multiplicity 1); for the linear statistic `L_N = Σ_i X_i`,
   \[
   \frac{E_1(L_N)}{\operatorname{Var}(L_N)}
   = \frac{mN}{m+M(N-1)}
   = \frac{m}{M}\cdot\frac{1}{1-\frac{1-m/M}{N}}
   \;\longrightarrow\; \frac{m}{M}\quad(N\to\infty).
   \tag{0.2}
   \]
   Hence the infimum over all such Gaussian laws, all tori/cubes and all `f` is exactly `m/M`. (At `m=M` equality `=1` holds for every `f`; this recovers the product-measure barrier.)

3. **What this closes.** It supplies the missing all-chaos extension left OPEN in report §8, subsumes the report non-stationary linear-Gaussian barrier and the report rank-one nonlinear-Gaussian barrier with the same constant `m/M`, and turns the Gaussian fine/fibre search into an exact spectral-gap obstruction. It does **not** prove or refute `(GC*)`/`(CD-poly-W)` for actual 4D SU(2) Wilson: actual Wilson is non-Gaussian, and its UV-wing status remains `OPEN`.

4. **Certified arithmetic (`PROVED` finite checks).** Pure-stdlib exact rational code in `working archive/report/checks.py` → `checks.log` gives **103 PASS / 0 FAIL**, including exact two-/three-site Hermite chaos values, exact Schur-complement/frame inequalities `K_V=(A_{VV})^{-1}≽mI_V` and `Σ_V K_V ≽ (mB/M)C` for `L=4` ring blocks `n=1,2,3`, exact sharpness identities for `N=2,3,4,5,10,20`, and audit of UV-wing sequence constants (`c_G=11/(3π²)`, slope `0.613732289750…`, `β_12=14`, `d_12=46340`).

---

## 1. Setting and main theorem

Let `Λ_L=(Z/LZ)^d`, `N=|Λ_L|=L^d`, and let `X=(X_i)_{i∈Λ_L}` be centered Gaussian with covariance `C`, `0<mI≼C≼MI` (`m=λ_min(C)`, `M=λ_max(C)`). For a cube `V_x=x+{0,…,n-1}^d` (mod `L`, `1≤n≤L`), let `P_x f = E[f(X)|σ(X_j:j∉V_x)]` and set
\[
E_n(f)=\frac{1}{n^d}\sum_{x∈\Lambda_L}\mathbb E\big[(f-P_xf)^2\big].
\tag{1.1}
\]

> **Theorem 1 (`PROVED`, all-chaos bounded-spectrum Gaussian resampling-Poincaré bound).**
> For every measurable real `f∈L²(σ(X))` with `Var(f)>0`,
> \[
> E_n(f)\ge \frac{m}{M}\,\operatorname{Var}(f)
> \qquad\text{for every }d,L,n\ (1\le n\le L).
> \]
> Equivalently `BP_μ(n,m/M)` holds for every `n`, and
> `λ_n(μ):=inf_f E_n(f)/Var(f) ≥ m/M>0`, so `λ_{n_k}` cannot tend to `0` along any sequence of uniformly conditioned Gaussian laws. Complex `f` follows by real/imaginary parts.

**Why the hypotheses are exact.** `m>0` excludes gauge zero modes; `M<∞` excludes the low-momentum `1/k²` divergence of free Maxwell. Free Maxwell can satisfy `(GC*_1)` (nonconstructively) precisely because its covariance is **not** uniformly bounded above/below; our barrier identifies this spectral degeneracy as necessary for a Gaussian witness.

---

## 2. Proof of Theorem 1

### 2.1 Block conditional covariances and the frame lower bound

Let `V=V_x`, `O=Λ_L\V`, and let `K_V=C_{VV}-C_{VO}C_{OO}^{-1}C_{OV}` be the conditional covariance of `X_V` given `X_O` (the Schur complement). Let `A=C^{-1}`. The precision identity gives
\[
K_V=(A_{VV})^{-1}.
\tag{2.1}
\]
Since `C≽mI` implies `A≼m^{-1}I`, we have `A_{VV}≼m^{-1}I_V`, hence
\[
K_V=(A_{VV})^{-1}\succeq m I_V
\qquad\text{for every cube }V.
\tag{2.2}
\]

Whiten: write `X=C^{1/2}Z` with `Z` standard Gaussian on `R^N` (`C` symmetric positive definite). Conditioning on `X_O` is conditioning on the linear coordinates `X_j=⟨C^{1/2}e_j,Z⟩` (`j∈O`); their span is `W_O=span{C^{1/2}e_j:j∈O}` (dimension `|O|`). Let `R_V=W_O^⊥` and let `P_{R_V}` be the orthogonal projection onto `R_V`. Direct Schur-complement algebra gives
\[
C^{1/2}P_{R_V}C^{1/2}=K_V^{\mathrm{emb}}
\quad\text{(the matrix }K_V\text{ embedded on }V\times V\text{, zeros outside)},
\tag{2.3}
\]
because `C^{1/2}P_{R_V}C^{1/2}=C-C_{:,O}C_{OO}^{-1}C_{O,:}`.

Define the block frame operator
\[
S:=\sum_{x∈\Lambda_L}P_{R_{V_x}}\succeq0.
\tag{2.4}
\]
Using (2.2)-(2.3) and the fact that every site belongs to exactly `B:=n^d` translated cubes `V_x` (each site is `x+t` for exactly `B` pairs `(x,t)` with `t∈{0,…,n-1}^d`),
\[
C^{1/2}SC^{1/2}
=\sum_x K_{V_x}^{\mathrm{emb}}
\succeq m\sum_x I_{V_x}^{\mathrm{emb}}
= mB\,I_N.
\tag{2.5}
\]
Therefore
\[
S\succeq mB\,C^{-1}\succeq \frac{mB}{M}\,I_N,
\tag{2.6}
\]
using `C≼MI ⇒ C^{-1}≽M^{-1}I`.

### 2.2 Chaos decomposition and the block-loss inequality

Expand `g(Z):=f(C^{1/2}Z)` in the orthogonal Wiener-chaos decomposition
\[
g=\sum_{k\ge0}g_k,\qquad g_k\in\mathcal H_k\ (\text{homogeneous chaos degree }k),
\qquad
\operatorname{Var}(g)=\sum_{k\ge1}\|g_k\|_{L^2}^2.
\tag{2.7}
\]
Conditional expectation given `X_O` is orthogonal projection onto functions of `Z_{W_O}` (or equivalently of the coordinates on `W_O`), and it preserves chaos degree. Hence `Q_x:=I-P_x` maps `\mathcal H_k` into `\mathcal H_k`, and different chaos degrees remain orthogonal under our averaged Dirichlet form:
\[
E_n(g)=\sum_{k\ge1}E_n(g_k),\qquad
E_n(g_k)=\frac1{B}\sum_x\|Q_xg_k\|^2.
\tag{2.8}
\]

> **Lemma 2.1 (`PROVED`, block chaos loss).** Fix a cube `V`, choose an orthonormal decomposition `Z=(s,w)` with `s∈R^V` coordinates on `R_V` and `w` on `W_O`. Let `∇_{R_V}` denote the gradient in the `s`-coordinates. For every `g_k∈\mathcal H_k`,
> \[
> \|Q_xg_k\|_{L^2}^2
> \;\ge\; \frac1k\,\mathbb E\big|\nabla_{R_V}g_k\big|^2.
> \tag{2.9}
> \]

*Proof.* In product probabilists' Hermite coordinates, `g_k=\sum_{|\alpha|+|\beta|=k}c_{\alpha\beta}\,\mathrm{He}_\alpha(s)\mathrm{He}_\beta(w)`, with `\mathbb E[\mathrm{He}_\alpha(s)^2]=α!` and `\mathbb E[\mathrm{He}_\beta(w)^2]=β!` (`\mathrm{He}_\alpha=\prod_j\mathrm{He}_{\alpha_j}`). Conditioning on `w` removes exactly the `α=0` terms, so
\[
\|Q_xg_k\|^2=\sum_{|\alpha|\ge1}c_{\alpha\beta}^2\,\alpha!\beta!.
\tag{2.10}
\]
The one-dimensional identity `E[He_j'^2]=j\,\mathbb E[\mathrm{He}_j^2]` summed over `s`-coordinates gives
\[
\mathbb E|\nabla_{R_V}g_k|^2
=\sum_{|\alpha|+|\beta|=k}|\alpha|\,c_{\alpha\beta}^2\,\alpha!\beta!.
\tag{2.11}
\]
Since `|\alpha|\le k` for every term, (2.10)-(2.11) yield (2.9). ∎

> **Lemma 2.2 (`PROVED`, Gaussian gradient energy).** For every `g_k∈\mathcal H_k`,
> `\mathbb E|\nabla g_k|^2=k\|g_k\|^2`.

*Proof.* In any orthonormal Hermite basis, a homogeneous degree-`k` term `\prod_j\mathrm{He}_{a_j}(z_j)` has `\sum_j a_j=k` and gradient-energy `\sum_j a_j\,\mathbb E[\mathrm{He}_{a_j}^2]=k\,\mathrm{Var}`; orthogonality across multi-indices sums the identity. ∎

### 2.3 Completion of the proof

Fix `k≥1`. Summing (2.9) over all cube origins `x` and using `∇_{R_{V_x}}` projected gradient, `\sum_x\mathbb E|\nabla_{R_{V_x}}g_k|^2=\mathbb E[\nabla g_k^{T}S\nabla g_k]`, we obtain from (2.6) and Lemma 2.2:
\[
\sum_x\|Q_xg_k\|^2
\ge \frac1k\,\mathbb E\big[\nabla g_k^{T}S\nabla g_k\big]
\ge \frac1k\,\frac{mB}{M}\,\mathbb E|\nabla g_k|^2
= \frac{mB}{M}\|g_k\|^2.
\tag{2.12}
\]
Dividing by `B` from (2.8),
\[
E_n(g_k)\ge \frac{m}{M}\|g_k\|^2=\frac{m}{M}\operatorname{Var}(g_k).
\tag{2.13}
\]
Summing (2.13) over `k` using orthogonal chaos decomposition (2.7) yields `E_n(g)≥(m/M)Var(g)`, proving Theorem 1. ∎

**Remarks.** (i) No stationarity or translation invariance of `C` was used; only `mI≼C≼MI`. (ii) No finite-spin/degree truncation was used; (2.13) holds for every chaos degree `k`, and the sum is arbitrary `L²`. (iii) The factor `m/M` is not an artifact of a lossy chaos sum: it is sharp by §3.

---

## 3. Sharpness and exact computations

### 3.1 Sharp constant (`PROVED`)

Take `L=N`, `d=1`, `n=1` (so `B=1` and every cube is a single site), `m<M`, and
\[
C_N=mI_N+\frac{M-m}{N}J_N,
\]
where `J_N` is all-ones. Then `C_N` has eigenvalue `M` on `1/\sqrt N` and `m` on its orthogonal complement, so `mI≼C_N≼MI` and `m/M` is exact. Its precision is `A_N=m^{-1}I_N-\frac{M-m}{mMN}J_N`; the conditional variance of `X_i` given `X_{-i}` is `1/(A_N)_{ii}=mMN/[M(N-1)+m]`. For `L_N=\sum_iX_i`, `Var(L_N)=MN`, and orthogonality/projection gives `E_1(L_N)=\sum_i1/(A_N)_{ii}=mMN^2/[M(N-1)+m]`; hence
\[
\frac{E_1(L_N)}{\operatorname{Var}(L_N)}
=\frac{mN}{m+M(N-1)}
=\frac{m}{M}+\frac{m(M-m)}{M(m+M(N-1))}
\;\xrightarrow[N\to\infty]{}\;\frac{m}{M}.
\tag{3.1}
\]
Thus the universal constant `m/M` in Theorem 1 cannot be improved; at `m=M` the formula gives `1` for every `N`.

### 3.2 Exact finite-dimensional certificates (`checks.py`, pure rational arithmetic)

* **Two-site correlated Gaussian `C=[[1,ρ],[ρ,1]]`** (`m=1-ρ`, `M=1+ρ`, `m/M=(1-ρ)/(1+ρ)`), with `E_1` averaged over both single-site cubes (`n=1,d=1,L=2`):
  - `ρ=1/2`: `m/M=1/3`; `f=X_1`: `E_1/Var=3/4`; `f=:X_1X_2:=X_1X_2-ρ`: `6/5`; `f=X_1²`: `15/16`.
  - `ρ=4/5`: `m/M=1/9`; `f=X_1`: `9/25`; `f=:X_1X_2:`: `18/41`; `f=X_1²`: `369/625`.
  All exact `Fraction` values satisfy `E_1/Var≥m/M`.
* **Three-site equicorrelated ring `ρ=1/2`** (`C=(1/2)I+(1/2)J`, `m/M=1/4`): precision diagonal `A_{ii}=3/2`; `f=X_1`: `E_1/Var=2/3`; `f=X_1X_2`: `Var=5/4`, `E_1=4/3`, `E_1/Var=16/15` - all `≥1/4` exactly.
* **Exact Schur/frame certificate on the 1D `L=4` ring with `ρ=1/2`** (`C` first row `[1,1/2,1/4,1/2]`, exact eigenvalues `9/4,3/4,1/4,3/4`, hence `m=1/4,M=9/4,m/M=1/9`): for `n=1,2,3` (`B=n`), exact rational Gaussian elimination verifies:
  1. `K_V=C_{VV}-C_{VO}C_{OO}^{-1}C_{OV}=(A_{VV})^{-1}` and `K_V-mI_V≽0` for all four origins `x`;
  2. `Σ_x K_{V_x}^{emb} - (mB/M)C ≽0` with rational pivots: `1/9, 2/9, 1/3` times `C` at `n=1,2,3`.
  This directly checks both halves of (2.2)/(2.5) without floating point.
* **Sharpness identities:** `N=2,3,4,5,10,20` at `m=1,M=3`: `E_1/Var=1/2,3/7,2/5,5/13,5/14,10/29`; exact gap formula `m(M-m)/(M(m+M(N-1)))=1/6,2/39,1/447` at `N=2,5,100`, all positive and tending to `0`.
* **Product boundary (`m=M`)**: `E_n(f)≥Var(f)`; one-site functions attain `1`. (For `f=X_1X_2` on two independent sites, `E_1=2`, `Var=1`.)

All assertions above are reproduced deterministically by `python3 checks.py` → `checks.log` (**103 PASS / 0 FAIL**, pure Python 3 stdlib, no external packages/file reads).

---

## 4. Consumer bridge, audit, and limitations

1. **UV-wing implication (`PROVED` conditional on Gaussian model):** Any Gaussian surrogate law `ν_k` with `0<m_kI≼C_k≼M_kI` and `m_k/M_k≥c>0` satisfies `λ_{n_k}(ν_k)≥c`, so it is **incompatible** with `(GC*_1)` (which requires `λ_{n_k}→0`). A Gaussian approximation route to a fine/fibre witness must therefore either lose the uniform covariance condition number or leave the Gaussian class. This sharpens the `(SVG-W)/(GI-LM)` consumer target: a *uniform* small-volume weak-coupling Gaussian comparison with non-degenerate covariance spectrum would point **against**, not for, `(GC*_1)`; `(GC*_1)` requires non-Gaussianity or degeneration of the Gaussian covariance along the UV wing.
2. **What survives for actual 4D SU(2) Wilson:** actual Wilson is not Gaussian, so Theorem 1 does not decide `(GC*_1)` or `(CD-poly-W)` for Wilson. It rules out the entire Gaussian fine/fibre/block/oscillatory/tensor-network class at bounded condition number and simplifies the witness search: a genuine Wilson witness must exploit non-Gaussianity or covariance degeneracy, in line with the free-Maxwell infrared mechanism. `(CD-poly-W)/(CD-subexp-subseq-W)` for actual Wilson remains `OPEN`.
3. **Red-team audit:** The proof uses only (i) exact Schur complement identities for Gaussian conditionals, (ii) orthogonality of Wiener chaos and Hermite coordinate expansions, (iii) the pointwise inequality `|α|≤k`, and (iv) `mI≼C≼MI`. No dimension dependence, stationarity, block shape, or boundedness of `f` is assumed (`L²` is enough); in particular complex/oscillatory `f` are covered by real/imaginary parts. The only possible degeneracy (`m=0` or `M=∞`) is excluded exactly by the hypothesis and is the free-Maxwell escape route. Exact tests in §3.2 independently verify the Schur/frame and sharpness algebra.
4. **Inherited-constant audit:** sequence arithmetic verified in `checks.py` §A: `c_G=11/(3π²)=0.371511006689…`, `δ_k=β_k-c_G\log L_k=2+0.613732289750…k`, `β_12=14`, `d_12=46340`, `L_k=2^{3k/2}`, `L_{0,k}=2^{k/2}`; `β_12/(9/56)=784/9≈87.11`. No inherited constant used in the theorem proof other than these displayed checks; the rank-one bound `m/M` agrees with report, and the linear/non-stationary bound agrees with report.

---

## 5. Files and reproducibility

- `working archive/report/REPORT.md` - this report.
- `working archive/report/checks.py` - pure Python 3 stdlib deterministic checker (exact `Fraction` matrices, Hermite identities, Schur/frame PSD tests, sharpness identities); run `python3 checks.py`.
- `working archive/report/checks.log` - captured output, **103 PASS / 0 FAIL**.
- Exploratory probes `explore_gauss*.py`, `test_frame_k*.py` are development scratch retained only for provenance; they are not needed to reproduce any claim.

---

## 6. Exact status labels

- **`PROVED`:** Theorem 1 (all-`L²`, all-chaos Gaussian resampling-Poincaré bound `E_n(f)/Var(f)≥m/M` for `0<mI≼C≼MI`, arbitrary torus dimension/shape/block size, non-stationary covariance) and its sharpness limit `m/M` via (3.1); exact finite rational certificates in `checks.py`.
- **`PROVED-CONDITIONAL`:** Consumer statements about a Gaussian surrogate satisfying `mI≼C≼MI` (conditional on that Gaussian model class); no conditional Wilson theorem is asserted beyond this.
- **`OPEN`:** Actual 4D SU(2) Wilson `(GC*_1)`, `(CD-poly-W)`, `(CD-subexp-subseq-W)`, `(SVG-W)`; Clay/mass gap remains unsolved. No actual-Wilson counterexample or Wilson witness is produced here.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
