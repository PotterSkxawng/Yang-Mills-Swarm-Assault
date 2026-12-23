# report - Fibre margin `alpha_D`: local reflection-positive Gaussian counterexample, exact hidden-mode spectrum, and the SDPI/M2 fibre-factor theorem

**Slot:** report (Campaign C11, P1 Proof/Breach) · **Wave:** report · **Date:** 2026-12-23
**Labels:** `PROVED` (exact algebra/rational arithmetic), `PROVED-CONDITIONAL`, `NUMERICAL` (quoted), `COUNTEREXAMPLE` (scope stated), `OPEN`.

**Scope.** Actual 4D SU(2) Wilson uniform fibre margin remains **`OPEN`**. The new negative theorem is a `COUNTEREXAMPLE` in the **local finite-range, translation-invariant, fixed-aspect, reflection-positive Gaussian** class on a 4D torus (including the dyadic tower with aspect fixed). It is scalar Gaussian, not gauge Wilson, and is not claimed as an SU(2) Wilson counterexample. It closes the report `OPEN` request for a local finite-range legal-tower family with `alpha_D -> infinity` and shows that locality + Gaussian reflection positivity alone cannot prove the Wilson fibre margin.

---

## 0. Verdict at a glance

1. **New local RP Gaussian counterexample (`COUNTEREXAMPLE`; §3).** On a 1D torus of even side `M`, precision matrix `A_r` with diagonal `1+r^2` and nearest-neighbour entries `r` (`0<r<1`), covariance `C_r=A_r^{-1}`, cube side `n`, and pair-block coarse map, the alternating fibre vector `v_i=(-1)^i` lies in `H_v` and is an exact eigenvector of `D_block` with eigenvalue
   \[
   \boxed{\ R_n(r)=1-\frac{2r}{n(1-r)}\,\frac{1-r^n}{1+r^{n+1}}\ }
   \tag{0.1}
   \]
   (`PROVED` exact rational identity `Qv=R_n(r)Cv`; verified for `(M,n,r)=(8,2,1/2),(8,4,3/4),(8,6,4/5),(12,4,2/3)`). In particular `R_2(r)=(1-r)^2/(1-r+r^2)`, so `R_2(3/4)=1/13`. Along the dyadic tower `n=2^j`, choose `r_n=1-1/n^2`; then
   \[
   0<R_n(r_n)\le \frac1{n^2}+\frac1{2n}\longrightarrow0,
   \qquad \alpha_D\ge \frac1{R_n(r_n)}\longrightarrow\infty .
   \tag{0.2}
   \]
   Exact table: `R_2=1/13`, `R_4=601/58321`, `R_8=...`, `R_n n^2 -> 0.084...` (see §3.4). The Gaussian measure has full support, finite-range nearest-neighbour precision, and is **reflection positive** with respect to the site-centred hyperplane `x_1 -> -x_1` (`PROVED`: `C_{A,theta A}=(u u^T+r^M v v^T)/[(1-r^2)(1-r^M)] >= 0` for `M` even). A 4D torus embedding with fixed aspect is immediate: one-axis coupling gives eigenvalue `R_n(r)`, and the separable 4D tensor precision `A_r^{⊗4}` gives eigenvalue `R_n(r)^4`. Thus **no** uniform `lambda_min(D_block)>=lambda_0>0` or uniform `alpha_D<=alpha_0` can hold in the local RP Gaussian class, even on fixed-aspect periodic 4D tori.
2. **Exact fibre-factor ↔ M2 and Schur/SDPI theorem (`PROVED`; §1).** For `T=[[A,Z^*],[Z,D]]>0` on `H_c⊕H_v`, `S_V=D-ZA^{-1}Z^*`, `tau=||D||`, `alpha_D=||D^{-1}||`, `W=||A^{-1/2}Z^*ZA^{-1/2}||`, `kappa=||A^{-1/2}Z^*D^{-1}ZA^{-1/2}||`, `alpha=||S_V^{-1}||`,
   \[
   \boxed{\ \frac{W}{\tau}\le\kappa\le\alpha_D W,\qquad
   \alpha_D\le\alpha\le\frac{\alpha_D}{1-\kappa},\qquad
   (1-\kappa)D\preceq S_V\preceq D.\ }
   \tag{0.3}
   \]
   Hence `(W)_K ⇒ M2_{alpha_D K}`, `M2_{K'} ⇒ (W)_{c_0 K'}` (since `tau<=c_0`), and `lambda_min(D)>=lambda_min(S_V)=1/alpha`. These constants are sharp on scalar blocks; both fibre factors are load-bearing. The theorem matches and consolidates the earlier working reports fibre-factor bridge and adds the exact hidden-mode counterexample.
3. **Consumer constants to mass-gap routeI SDPI (`PROVED-CONDITIONAL`; §2).** If along a dyadic tower `alpha_D<=alpha_0` and `(W)_{K_W}` holds, then `kappa<=alpha_0 K_W/n'^2`. If the weighted coherence target `R_coh<=C_R n'^3` holds jointly with `L<=C_L/n'`, then `W<=C_R C_L/n'^2`, hence `kappa<=alpha_0 C_R C_L/n'^2` and (with `n'=2n_{j-1}`) the R9/Cor. 102 coarse-side constant is `K_1=alpha_0 C_R C_L/4` in the standard `1/n_{j-1}` convention. No actual-Wilson proof of any hypothesis is claimed (`OPEN`).
4. **Baseline Gaussian/Z_2 spectra (`PROVED`/`NUMERICAL` quoted; §4).** Product Gaussian has exact `lambda_min(D_block)=1`, `alpha_D=1` for all chaos, dimensions and legal tori. Finite 2D Z_2 `4×2` table has `lambda_min(D)` rising from `1` to `1.31444` (`alpha_D` falling from `1` to `0.76078`), bounded. Massive 1D Gaussian `m<=4` has `lambda_min(D)>1` in all tested rows. These positive baseline results are consistent with the negative local correlated Gaussian theorem: the new counterexample is genuinely a correlated/staggered hidden mode invisible in product/massive-ferromagnetic testbeds.
5. **Two-sentence moral for mass-gap routeI.** Uniform fibre margin is equivalent to a uniform Schur/SDPI margin `alpha` whenever `kappa<=kappa_0<1`, and must be supplied by Wilson-specific curvature/gauge structure: locality, translation invariance, fixed aspect and Gaussian reflection positivity are all insufficient because the antiferromagnetic local Gaussian has a staggered soft fibre mode (and a 4D reflection-positive tensor version). Actual 4D SU(2) Wilson uniform `lambda_min(D_block)` remains **`OPEN`**.

---

## 1. Exact fibre-factor, M2 and Schur/SDPI theorem (`PROVED`)

Let `T>0` on `H_c⊕H_v` in the block form
\[
T=\begin{pmatrix}A&Z^*\\ Z&D\end{pmatrix},\qquad D=D_{\rm block},\quad S_V=D-ZA^{-1}Z^*,
\]
with `A,D>0` on the mean-zero/vertical subspaces (and `1` the constant null direction omitted). Define
\[
W:=\|A^{-1/2}Z^*ZA^{-1/2}\|=\|A^{-1/2}Z^*\|^2,\quad
\kappa:=\|A^{-1/2}Z^*D^{-1}ZA^{-1/2}\|,
\]
\[
\tau:=\|D\|,\quad \alpha_D:=\|D^{-1}\|=\frac1{\lambda_{\min}(D)},\quad
\alpha:=\|S_V^{-1}\|=\frac1{\lambda_{\min}(S_V)},\quad c_0:=\sup\|T\|\ \text{(torus: }(L/n)^d\text{)}.
\]
(For scalar blocks `A=a,Z=z,D=d`, `W=z^2/a`, `kappa=z^2/(ad)`, `tau=d`, `alpha_D=1/d`; this fixes the normalization.)

**Theorem 1.1 (`PROVED`, sharp fibre-factor theorem).**
1. `W/tau <= kappa <= alpha_D W`.
2. `(1-kappa)D <= S_V <= D`, hence `lambda_min(S_V)<=lambda_min(D)` and `alpha_D<=alpha<=alpha_D/(1-kappa)`.
3. `D<=T` implies `tau<=c_0`; `D<=T<=c_0 I` implies `alpha_D>=1/c_0`.
4. Compression: for every `f in H_v`, `<f,D f>=<f,T f>`, so `lambda_min(D)>=lambda_min(T|H_v)>=lambda_min(S_V)=1/alpha`.
5. `(W)_K` (`W<=K/n'^2`) plus `alpha_D<=alpha_0` implies `M2` (`kappa<=alpha_0 K/n'^2`). Conversely `M2_{K'}` implies `(W)_{c_0 K'}`.

**Proof.** Put `K=D^{-1/2}ZA^{-1/2}:H_c->H_v`. Then `||K||^2=kappa` and `S_V=D^{1/2}(I-KK^*)D^{1/2}`, giving `(1-kappa)D<=S_V<=D`. The lower inequality `W/tau<=kappa` follows from `D^{-1}>=(1/tau)I` in the quadratic form; the upper from `D^{-1}<=alpha_D I`. Taking `lambda_min` in `(1-kappa)D<=S_V<=D` gives `(1-kappa)lambda_min(D)<=lambda_min(S_V)<=lambda_min(D)`, i.e. `alpha_D<=alpha<=alpha_D/(1-kappa)`. The rest is immediate. Scalar blocks attain both bounds `kappa=W/tau=alpha_D W`; the non-scalar example `A=2,Z=(1,1)^T,D=diag(1,4)` gives `W=1,tau=4,alpha_D=1,kappa=5/8` with both inequalities strict. `checks.py §1` verifies all identities and S1/S2 sharpness families exactly. ∎

**Corollary 1.2 (exact `(W)↔M2` equivalence class).** On any tower with `alpha_D<=alpha_0`, `kappa<=kappa_0<1` and `tau<=c_0<=C`, `(W)` and `M2` are equivalent with constant loss at most `c_0 alpha_0` (sharper `cond(D)<=c_0 alpha_0`); the two fibre factors `alpha_D` and `tau` cannot be dropped. `S1` (`A=1,Z=1/n',D=1/n'^2`: `W=1/n'^2`, `kappa=1`, `alpha_D=n'^2`) and `S2` (`A=1,Z=1,D=n'^2`: `kappa=1/n'^2`, `W=n'^2`) are exact algebraic separators.

**Red-team note.** `alpha` from SDPI is weaker than `alpha_D`; using `alpha` instead of `alpha_D` loses up to `1/(1-kappa)`. `kappa<=alpha_D W` is the sharp usable bound; `kappa<=alpha W` is valid only as a weaker consequence `alpha>=alpha_D`. These are exactly the constants in the public `WEIGHTED_COHERENCE_M2_SCHUR_BRIDGE`; report's Proposition 1.1 is independently re-derived here.

---

## 2. Consumer bridge to mass-gap routeI SDPI and coarse-side constants (`PROVED-CONDITIONAL`)

Let `n'=2n_{j-1}` at tower step `j`, and let `w_x(g)=P P'_x Jg`, `C^*g=-n'^{-d}Σ_x w_x(g)`. Define the weighted coherence quotient `W(g)` so that `W=sup_{g≠0} W(g)` and `W(g)=R_coh(g)L(g)/n'^4` in the standard decomposition (`R_coh = ||Σ_x w_x||^2 / D_coh`, `L∈[0,1]`; earlier working reports conventions).

**Lemma 2.1 (`PROVED`, transferable constants).**
- If `alpha_D<=alpha_0` and `(W)_{K_W}` holds, then `kappa_j<=alpha_0 K_W/n_j'^2 = (alpha_0 K_W/4)/n_{j-1}^2 <= (alpha_0 K_W/4)/n_{j-1}` for `n_{j-1}>=1`.
- If `R_coh(g)<=C_R n'^3` and `L(g)<=C_L/n'` for all coarse mean-zero `g`, then `W<=C_R C_L/n'^2`, hence `kappa_j<=alpha_0 C_R C_L/n'^2` and the coarse-side `1/n_{j-1}` constant is
  \[
  \boxed{\ K_1=\frac{\alpha_0 C_R C_L}{4}\ }
  \tag{2.1}
  \]
  in the normalized convention where `M2` requires `kappa<=K_1/n_{j-1}`.
- If instead one only assumes `lambda_min(D_block)>=lambda_0>0` (`alpha_0=1/lambda_0`) and `(W)_{K_W}`, the same conclusion holds with `K_1=K_W/(4 lambda_0)`.

**Proof.** Insert `alpha_D<=alpha_0` into Theorem 1.1(5), use `n_j'=2n_{j-1}` and `n_{j-1}>=1`, and use `W(g)=R_coh L/n'^4<=C_R C_L/n'^2`. ∎

**Interpretation.** Uniform fibre margin is the **only** bridge from the `n'^3` coherence-scale `R_coh` to `M2` at scale `n'^{-2}`; the second `1/n'` factor from `L` is also load-bearing (without it one gets only `W<=C_R/n'`, one power short). The exact hidden-mode counterexample below shows that `alpha_0` cannot be supplied by local RP Gaussian structure; Wilson-specific curvature or a direct `(W)` proof avoiding `alpha_D` is required. No actual 4D SU(2) Wilson hypothesis in this section is proved (`OPEN`).

---

## 3. Local reflection-positive Gaussian hidden-mode counterexample (`PROVED`; `COUNTEREXAMPLE` in local RP Gaussian class)

### 3.1 Model

Let `M` be even, `0<r<1`, and on `R^M` define the centred Gaussian measure with precision
\[
(A_r)_{ii}=1+r^2,\qquad (A_r)_{i,i\pm1}=r\quad(\text{mod }M,\ \text{one neighbour entry each}),
\]
so `A_r` is circulant positive definite (`A_r` symbol `1+r^2+2r cos theta = |1+r e^{i theta}|^2>0`) and covariance `C_r=A_r^{-1}`. The density is local finite-range Gibbs:
\[
p_r(\phi)\propto \exp\!\left[-\tfrac12\sum_i(1+r^2)\phi_i^2-r\sum_i\phi_i\phi_{i+1}\right]>0 .
\]
Equivalently `C_r` is the periodic KMS covariance with `rho=-r`:
\[
(C_r)_{ij}=\frac{\rho^{d}+\rho^{M-d}}{(1-\rho^2)(1-\rho^M)},\qquad \rho=-r,\quad d=\operatorname{dist}_{\mathbb Z_M}(i,j),
\tag{3.1}
\]
checked exactly for `(M,r)=(8,1/2),(8,3/4),(12,2/3)` in `checks.py §2`.

### 3.2 Reflection positivity (`PROVED`)

Take `M=2L` and the site-centred reflection `theta(i)=-i mod M`. On the strict half-space `A={1,...,L-1}`, for `i,j in A` set `u_i=(-r)^i`, `v_i=(-r)^{-i}`. Using `M` even, `(-r)^M=r^M>0` and (3.1),
\[
(C_r)_{i,\theta(j)}
 =\frac{(-r)^{i+j}+(-r)^{M-i-j}}{(1-r^2)(1-r^M)}
 =\frac{u_i u_j+r^M v_i v_j}{(1-r^2)(1-r^M)}\succeq0 .
\tag{3.2}
\]
Thus `C_{A,theta A}` is a positive combination of two rank-one PSD matrices; every sub-block on a support inside the half-space is PSD, so the Gaussian measure is reflection positive in the standard covariance sense. `checks.py §2` verifies (3.2) entrywise and its leading minors exactly. (The reflection plane is **through sites**; the antiferromagnetic sign need not be reflection positive across a bond, so the site-centred convention is stated explicitly.)

In 4D, reflect only coordinate `x_1` (leaving `x_2,x_3,x_4` fixed). The covariance of the one-axis model below is `C_r` in `x_1` times identity in transverse coordinates, and `C_{A,theta A}` is block diagonal over transverse sites with PSD block (3.2); the tensor version is `C_{A,theta A}^{(1)}⊗C_r^{⊗3}>=0` since `C_r^{⊗3}>0`. Hence both 4D models are reflection positive.

### 3.3 Exact hidden staggered eigenmode (`PROVED`)

In 1D let `n<M`, and define the first-chaos cube operator form
\[
Q_{M,n}:=\frac1n\sum_{x=0}^{M-1}E_x^T S_n E_x,\qquad
B_n=\begin{pmatrix}1+r^2&r&&\\ r&1+r^2&\ddots&\\ &\ddots&\ddots&r\\ &&r&1+r^2\end{pmatrix}_{n\times n},\quad S_n=B_n^{-1},
\]
where `E_x` injects the interval `{x,...,x+n-1}`. This is exactly the first-chaos quadratic form of `T=n^{-1}\sum_x(I-P'_x)` for the Gaussian measure `N(0,C_r)` (conditional covariance of an interval given the exterior is `S_n`, because the precision restricted to an interval is `B_n`).

Let `v_i=(-1)^i` (`i=0,\dots,M-1`) and `f_v=\sum_i v_i\phi_i`. Then:
1. **Coarse orthogonality.** `C_r v=c(\pi)v` with `c(\pi)=1/(1-r)^2`, and every coarse pair-block indicator `b_y=1_{\{2y,2y+1\}}` satisfies `v^T b_y=0`. Hence `<f_v, coarse>_{C_r}=v^T C_r b_y=0`, so `f_v∈H_v`.
2. **Exact eigenvalue.** Put `R_n(r)` as in (0.1). Direct inversion of the symmetric tridiagonal `B_n` gives, with `z_i=(-1)^i x_i`,
   \[
   v_n^T B_n^{-1}v_n
   =\frac{1}{(1-r)^2}\left(n-\frac{2r(1-r^n)}{(1-r)(1+r^{n+1})}\right),
   \tag{3.3}
   \]
   and therefore
   \[
   \frac{v^T Q_{M,n}v}{v^T C_r v}=1-\frac{2r}{n(1-r)}\frac{1-r^n}{1+r^{n+1}}=R_n(r).
   \]
   Since `Q_{M,n}` and `C_r` are translation-invariant circulant matrices and `v` is the `theta=pi` Fourier mode, this quotient is an exact eigenvalue equality `Q_{M,n}v=R_n(r)C_r v`, hence `D_block f_v=R_n(r) f_v`. (The first-chaos subspace is invariant under conditional expectations for Gaussian measures, so this is an eigenvalue of the full `D_block` on `L^2`.)
3. **Closed forms.** `n=2`: `R_2(r)=(1-r)^2/(1-r+r^2)`. `n=4`: `R_4(r)` rational; at `r=15/16`, `R_4=601/58321`. Exact rational checks of `Qv=R C v` and coarse orthogonality pass for `(M,n,r)=(8,2,1/2),(8,4,3/4),(8,6,4/5),(12,4,2/3)` in `checks.py §2`.

**Derivation of (3.3).** Let `D_alt=diag((-1)^i)` and `C_n=D_alt B_n D_alt`; `C_n` is tridiagonal with diagonal `1+r^2` and off-diagonal `-r`. For `v_n=(1,-1,...,(-1)^{n-1})`, `v_n^T B_n^{-1}v_n=1^T C_n^{-1}1`. The solution of `C_n z=1` is
\[
z_i=\frac{1-y_i}{(1-r)^2},\qquad
y_i=\frac{r^i+r^{n+1-i}}{1+r^{n+1}},
\]
which satisfies `C_n y=r(e_1+e_n)` and `C_n(1/(1-r)^2)=(1+r/(1-r)^2)(e_1+e_n)+1` on interiors, hence `C_n z=1`. Summing `z_i` gives (3.3). ∎

### 3.4 Dyadic tower and explicit decay (`PROVED` upper bound)

Take `n=2^j` and `r_n=1-1/n^2` (so `0<r_n<1`). From (0.1), putting `a=1-r`, `x=na`, and using
`1-r^n >= n a - C(n,2)a^2 >= x - x^2/2` and `1+r^{n+1}<=2`,
\[
R_n(r)\le a+\frac{x}{2}=\frac1{n^2}+\frac1{2n}\xrightarrow[j\to\infty]{}0.
\]
Exact rational table (also in `checks.log`):
| `n` | `r_n=1-1/n^2` | `R_n(r_n)` decimal | `R_n n^2` |
|---:|---|---:|---:|
| 2 | `3/4` | `1/13 = 0.0769230769` | `0.307692` |
| 4 | `15/16` | `601/58321 = 0.0103050359` | `0.164881` |
| 8 | `63/64` | `0.00185634382` | `0.118806` |
| 16 | `255/256` | `0.000390451547` | `0.099956` |
| 32 | `1023/1024` | `8.92464261e-5` | `0.091388` |
| 64 | `4095/4096` | `2.13133271e-5` | `0.087299` |

Thus `lambda_min(D_block)<=R_n(r_n)->0` and `alpha_D>=1/R_n(r_n)->infinity`. At `n=2`, already `r=3/4` gives `lambda_min(D_block)<=1/13`, `alpha_D>=13` with exact rational eigenvector and RP covariance. This is a finite-range local RP Gaussian measure on a periodic torus; it is **not** a Wilson gauge measure.

### 3.5 4D legal-torus embedding and tensor variant (`PROVED`; `COUNTEREXAMPLE` class)

Let `Λ_M=(Z_M)^4` with `M=2L`, and let the coarse map average `2×2×2×2` blocks; fix aspect `L/n=2`, so `M=4n` and the cube side is `n` in every coordinate (legal for all `n>=2`).
- **One-axis model:** precision `A=(1+r^2)I+r(P_1+P_1^T)` (nearest-neighbour coupling only along `x_1`, independent white noise transverse), covariance `C=A^{-1}=C_r⊗I⊗I⊗I`. Let `v(x)=(-1)^{x_1}` (constant in `x_2,x_3,x_4`). Then `C v=c(pi)v`, every `2^4`-block sum of `v` vanishes in the `x_1` pair, so `v∈H_v`, and the cube form factorizes as `Q^{(4)}=Q^{(1)}_{M,n}⊗I⊗I⊗I`; hence `D_block f_v=R_n(r)f_v`. Reflection positivity holds in `x_1` with covariance block `C_{A,theta A}^{(1)}⊗I_{transverse}` PSD.
- **Fully coupled 4D tensor model:** precision `A^{⊗4}` with `A=A_r` the 1D nearest-neighbour matrix (finite-range 3-neighbour-per-axis stencil); covariance `C_r^{⊗4}`. Let `v(x)=(-1)^{x_1+x_2+x_3+x_4}`. Then `v∈H_v` (each block pair cancels in every coordinate), `Q^{(4)}=(Q^{(1)})^{⊗4}`, and
  \[
  D_{\rm block} f_v=R_n(r)^4 f_v,\qquad R_n(r)^4\xrightarrow[j\to\infty]{}0\quad(n=2^j,\ r=1-1/n^2).
  \]
  This model is reflection positive in `x_1` because `C_{A,theta A}^{(1)}⊗C_r^{⊗3}>=0`.

Both 4D models have fixed aspect, local finite-range positive Gibbs density, translation invariance, and Gaussian reflection positivity. Therefore **uniform fibre margin fails in the local RP Gaussian class already in 4D fixed-aspect tori**. This is a `COUNTEREXAMPLE` to any locality/RP/translation/fixed-aspect-only proof of `lambda_min(D_block)>=lambda_0`; it does not touch actual SU(2) Wilson.

---

## 4. Baseline spectra and comparison (`PROVED` / `NUMERICAL` quoted)

| model | exact status | `lambda_min(D_block)` | `alpha_D` | source |
|---|---|---:|---:|---|
| product Gaussian, any `d,n',L`, all chaos | `PROVED` | `1` exactly (single-site/Wick diagonalization) | `1` | report Thm. 2.3; report §2; rechecked `r=0` in `checks.py` |
| product Haar / Wilson `beta_W=0` gauge-invariant | `PROVED` | `(1+1/n')^2` in base-site cube convention | `(1+1/n')^{-2}` | report §2.4 |
| massive 1D Gaussian `m^2=1`, `m<=4` | `NUMERICAL` | `1.06364,1.04877,1.03482,1.02772` (`L=4,n'=4`) | `<1` | report/128 |
| 2D `Z_2` gauge `4×2 -> 2×1`, `n'=2`, `m=tanh beta` | `NUMERICAL` | `1.0000` (m=0) -> `1.31444` (m=.9) -> `1.33315` (m=.99) | `1 -> 0.76078` | report §3; report |
| new local antiferro Gaussian (`A_r`), `n=2,r=3/4` | `PROVED` exact eigenpair | `<=1/13=0.076923` | `>=13` | this report §3 |
| new dyadic local antiferro Gaussian, `n=2^j,r=1-1/n^2` | `PROVED` exact eigenpair | `<=R_n=O(1/n^2)->0` | `>=1/R_n->infinity` | this report §3.4 |

**Reading.** Product Gaussian is uniformly `alpha_D=1`; massive positive-correlation Gaussian remains `>1`; 2D `Z_2` gauge stays bounded `alpha_D∈[0.7608,1]` (and `lambda_min(A)` can go to 0, showing coarse and fibre margins are distinct, report §0.5). The new counterexample requires **negative/antiferromagnetic nearest-neighbour precision**, producing a staggered Fourier-`pi` fibre mode orthogonal to coarse pair blocks. This is exactly the fibre-margin analogue of the report staggered hidden-order warning. Finite 2D `Z_2` gauge data do not contradict it: gauge curvature/positivity of Wilson weights changes the fibre covariance sign.

---

## 5. Red-team audit, scope, and open items

1. **Not an actual Wilson counterexample.** The counterexample is a local scalar Gaussian Gibbs measure. Actual 4D SU(2) Wilson uniform `lambda_min(D_block)>=lambda_0` at finite `beta_W` / weak coupling / tuned tower remains **`OPEN`**. The report proves a **no-go for locality + RP + fixed aspect alone**, not a Wilson theorem or refutation.
2. **Reflection positivity caveat.** RP is proved for a **site-centred** hyperplane (`theta(i)=-i`); for antiferromagnetic coupling a **bond-centred** reflection need not be RP. Both 1D and 4D claims use site-centred reflection in `x_1` and state it explicitly. `checks.py §2` verifies the exact rank-two factorization.
3. **Normalization caveat.** `lambda_min(D_block)`, `alpha_D`, `W`, `kappa` are stated in the canonical first-chaos/energy conventions of Theorem 1.1 and `Q_{M,n}`; rescaling `T` multiplies `alpha_D` by the inverse scale while leaving `kappa` invariant, so any consumer must match normalization (report scaling note). The exact identity `Qv=R C v` is stated for the unnormalized precision `A_r`; multiplying covariance and precision by a scalar leaves `R_n` unchanged.
4. **No overclaim of full spectrum.** We certify an exact eigenpair/eigenvalue `R_n(r)` (and `R_n(r)^4`) and hence an upper bound on `lambda_min(D_block)`. Full first-chaos diagonalization in small cases numerically matched `lambda_min(D)=R_n(r)` and `lambda_min(S_V)=R_n(r)` (see exploration), but this report does **not** claim equality for all `(M,n,r)`; only `lambda_min<=R_n->0` is needed and proved.
5. **Consumer chain.** Theorem 1.1 and Lemma 2.1 expose exactly which hypotheses are needed: uniform `alpha_D<=alpha_0` and `(W)/(R_coh+L)`; both are `OPEN` for actual Wilson. The counterexample shows `alpha_D<=alpha_0` is independent of locality/RP/translation/fixed-aspect assumptions. The exact constants `K_1=alpha_0 C_R C_L/4` and `kappa<=alpha_0 K_W/n'^2` are conditional algebra, not actual-Wilson estimates.
6. **External credit.** No external result is used as a proof input. Baseline external status follows the verified report survey/`external_research/HANDOFF.md`: Clay page remains unsolved; no external 4D weak-coupling fibre-margin/`H2`/SDPI estimate exists (Piazza-Shen 2D all-`beta` LSI, Nissim large-`N` 't Hooft, Francescato 3D SU(2), Goldstein-Guevara 3D abelian Higgs, rStation strong-coupling windows are comparators only, not 4D inputs). Internal credits: report (exact fibre/Schur bridge and product/Z_2 tables), report/128 (product/massive/Z_2 baseline and report OPEN local-regime request), report/public `WEIGHTED_COHERENCE_M2_SCHUR_BRIDGE` (fibre factors and R9 constants), earlier working reports (staggered hidden-mode warning), report (RP Gaussian framing).
7. **Status labels.** `PROVED`: Theorem 1.1, (0.1)-(3.3), RP factorization, dyadic decay bound, product-Gaussian baseline, exact rational checks. `PROVED-CONDITIONAL`: Lemma 2.1 and mass-gap routeI SDPI constants. `COUNTEREXAMPLE`: local RP Gaussian 1D/4D uniform-margin failure (scope stated). `NUMERICAL`/quoted: massive Gaussian and 2D Z_2 tables. `OPEN`: actual 4D SU(2) Wilson uniform fibre margin, `(W)/M2`, and mass gap.

---

## 6. Reproducibility

From `the working archive`:
```sh
python3 checks.py > checks.log 2>&1
tail -n 3 checks.log     # SUMMARY PASS=50 FAIL=0
```
`checks.py` is pure Python 3 stdlib (Fractions only, no external packages) and verifies: scalar/non-scalar fibre-factor identities and S1/S2 families; exact periodic KMS covariance formula; exact reflection-positivity rank-two factorization and minors; exact eigenvector identity `Qv=R C v` and coarse orthogonality for several `(M,n,r)`; product point `r=0`; closed form `R_2`; dyadic exact table and bound `R_n<=1/n^2+1/(2n)`. `checks.log` is the captured run.

**Bottom line.** Exact fibre-factor equivalence `(W)↔M2` is settled with sharp constants `(tau,alpha_D,c_0)` and an exact Schur/SDPI bridge. Product Gaussian and finite 2D `Z_2` baselines leave `alpha_D` uniformly bounded, but a new local finite-range reflection-positive Gaussian family with antiferromagnetic nearest-neighbour precision has an exact staggered fibre eigenvalue `R_n(r)->0` along a fixed-aspect dyadic 4D tower (`R_n^4` in the tensor lift), disproving any locality/RP-only uniform fibre margin. Actual 4D SU(2) Wilson remains **`OPEN`**.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
