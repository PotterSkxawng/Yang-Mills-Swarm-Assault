# Hidden-layer, local-product and dense reflection-positive common-mode counterexamples: full first-chaos solution, scope classification, and minimal missing lemma for 4D SU(2) Wilson fibre margin

**Scope and labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`. Every theorem below is a model-class, finite-algebra or exact-rational statement. None is an actual 4D SU(2) Wilson proof or counterexample. Actual-Wilson uniform fibre margin `lambda_min(D_block) >= lambda_0`, weighted coherence `(W)`, M2, SDPI margin, the block-spin split `(H2)_diag`, the mass gap and the Clay problem remain `OPEN`.

## 0. Results at a glance

1. **Generalized hidden-layer theorem (`PROVED` model-class; `COUNTEREXAMPLE` local gauge-Gibbs class).** For the 4D product-Wilson `SU(2) x Z2` measure with a block map forgetting the `Z2` layer, the hidden noncontractible-loop energy obeys `E'_{n'}(f_gamma) <= 48 r n'^4 (1-tanh beta_min) <= 96 r n'^4 e^{-2 beta_min}` not only for the product law, but for every twist-symmetric conditional `Z2` Gibbs layer with plaquette couplings bounded below by `beta_min > 0`, and for every mixture over product layers with `m >= m_0 > 0`. At `beta_2 = 0` the energy is exactly `E'_{n'}(f_gamma) = r = M/n' = L/n`. For product layers and mixtures, `W` and `kappa` coincide exactly with the `SU(2)`-marginal values while `lambda_min(D_block) -> 0`.
2. **Dense reflection-positive common-mode Gaussian: full first-chaos theorem (`PROVED`, exact rational algebra; `COUNTEREXAMPLE` non-Wilson Gaussian class).** At block fraction `rho = V/N = 1/16`, the entire linear (first Wiener chaos) sector of the all-to-all covariance model `Cov = I_{2N} + N^{-1} J_{2N}` has exact blocks: constant sector `A_0 = 47/1472`, `C_0^2 = 675/1472^2`, `D_0 = 77/1472`; every nonzero Fourier mode `A_k = D_k = rho + a lambda_k`, `C_k = a lambda_k`, with `a = 1/[N(3N-2V)]` and `0 <= a lambda_k <= gamma = 1/736`. Hence `lambda_min(D_lin) = 77/1472`, `alpha_D^lin = 1472/77`, `Lambda_lin = 675/69184`, `kappa_lin = 675/3619 = alpha_D^lin Lambda_lin` (upper fibre-factor edge attained). Along the legal `L = 2n` tower (`N = 16 n^4`, `V = n^4`, `n' = 2n`), the exact constant-mode coherence is `R_coh = (45/47) n'^4`, so `R_coh/n'^3 = (45/47)n' -> infinity` (and `R_coh = 720/47` at `n = 1`). By Wiener-chaos block decomposition the full operator satisfies `kappa >= 675/3619` and `W >= (675/69184) n'^2 -> infinity`: `(W)` and M2 fail in full space even though the first-chaos fibre margin is uniform.
3. **Local product-Gaussian baseline (`PROVED` exact model-class spectrum).** The local product-Gaussian pair model has `lambda_min(D_block) = 1`, `alpha_D = 1` for all chaos `m >= 1`, while raw diagonal coherence is `R_coh = (2/3) n'^3`; thus `R_coh <= C n'^2` already fails in a local, positive, reflection-positive product law, without any fibre-margin failure.
4. **Layered pure-link separator (`PROVED` constrained class; `COUNTEREXAMPLE`).** The deterministic common-mode layered pure-link measure satisfies gauge invariance, reflection positivity, `BP_loc(n',1)`, `E/FVC` and `(H1)`, yet its hidden-holonomy mode `f_4` has `E'_{n'}(f_4) = 0` with `f_4 in H_v`, so `lambda_min(D_block) = 0`, `alpha_D = infinity`, and `C_A = infinity`.
5. **Scope closure (`PROVED` obstruction classification).** No conjunction of `{locality, positivity, gauge invariance, reflection positivity, Wilson plaquette form}` implies uniform fibre margin; no conjunction of `{positivity, reflection positivity, first-chaos fibre margin}` implies `(W)` or M2; no `{local, positive, reflection-positive, fibre-margin}` scalar law implies raw `R_coh <= C n'^2`; and even `{gauge invariance, reflection positivity, BP_loc, E/FVC, (H1)}` does not imply `(F)` or `(H2)_diag` without finite-beta isotropic plaquette curvature. The minimal remaining actual-Wilson inputs are curvature-coupled hidden-sector exclusion `(HC)`, common-mode elimination / summable seam Gram `(CM)/(SO)`, and an independent Schur margin `(S)`.

---

## 1. Generalized hidden-layer theorem

### 1.1 Setting

Fine 4D torus `Lambda_M`, `M = 2L` even; `b = 2` straight-path block map to `Lambda_L`; cube side `n' = 2n < M`; `r = M/n' = L/n`. Let `gamma` be a fixed noncontractible loop in direction `0` at fixed transverse `y`, and `f_gamma(U,sigma) = prod_{e in gamma} sigma_e`.

### 1.2 Random-coupling and mixture extension

**Theorem 1.1 (`PROVED` model-class).** Let `mu(dU,d sigma) = mu_SU2(dU) nu(d sigma | U)` where, for `mu_SU2`-a.e. `U`, `nu(.|U)` is a `Z2` lattice-gauge Gibbs measure on the torus with plaquette couplings `beta_p(U) >= beta_min > 0` for every plaquette `p`. Then
\[
E[f_\gamma\mid U]=0,\qquad f_\gamma\in H_v,\qquad
E'_{n'}(f_\gamma)\le 48\,r\,n'^4\,(1-\tanh\beta_{\min})\le 96\,r\,n'^4 e^{-2\beta_{\min}}.
\tag{1.1}
\]
In particular, for any schedule with `96 r n_j'^4 e^{-2 beta_{min,j}} -> 0` (for instance `n'_j = 4*2^j`, `r` fixed, `e^{-2 beta_{min,j}} = epsilon_j/(96 r n_j'^4)` with `epsilon_j = 2^{-j}`) one has `lambda_min(D_block,j) <= epsilon_j -> 0`.

**Corollary 1.2 (mixtures of product layers; exact decoupling).** Let `pi` be any probability law on `[m_0,1)` with `m_0 > 0` and
\[
d\mu(U,\sigma)=\mu_{\mathrm{SU}(2)}(dU)\int \pi(dm)\,\nu_m(d\sigma),\qquad
\nu_m(d\sigma)\propto \prod_p(1+m\sigma_p)\,d\sigma_{\mathrm{Haar}}.
\]
Then `c_* mu = mu_SU2`; (1.1) holds with `m_0`; and `W(mu)=W(mu_SU2)`, `kappa(mu)=kappa(mu_SU2)` exactly.

**Exact benchmark at `beta_2 = 0` (`PROVED`).** For the product law with `beta_2 = 0` (independent uniform `sigma_e`), `E'_{n'}(f_gamma) = r` exactly: cubes not meeting `gamma` determine `f_gamma` from exterior links, while every cube meeting `gamma` contains at least one link of `gamma` whose `sigma_e` is independent of the exterior with mean zero, so its conditional expectation is zero; exactly `M n'^3` cubes meet `gamma`, hence `E'_{n'} = M n'^3/n'^4 = M/n' = r`. As `beta_2 -> infinity`, (1.1) gives `E' -> 0`: the local hidden layer converges to the global hidden-holonomy mode.

### 1.3 Proof

1. **Twist symmetry.** Put `s_{x,0} = -1` on base sites `x` with `x_0 = 0` and `+1` otherwise, and transform `sigma_{x,0} -> s_{x,0} sigma_{x,0}`. Every plaquette product `sigma_p` is unchanged: a plaquette in a `(0,mu)` plane contains two direction-`0` links with the same base time, so either both are flipped (`x_0=0`) or neither; spatial plaquettes contain no direction-`0` links. The loop `gamma` has exactly one direction-`0` link with base time `0`, so `f_gamma -> -f_gamma`. The conditional `Z2` Gibbs weight on plaquette products is unchanged, hence `E[f_gamma|U] = 0` for every `U`; since `|f_gamma| = 1`, `||f_gamma||^2 = 1`. Conditioning further on `c(U)` still gives `E[f_gamma|c(U)] = 0`, so `f_gamma in H_v`.
2. **Exterior determination on the good event.** For each cube anchor `x`, let `B_x` be the event that every plaquette touching at least one link whose base point lies in `V_x = x+[0,n')^4` has `sigma_p = +1`. Two `sigma` configurations agreeing on all links based outside `V_x` differ by a `Z2` `1`-cochain `h` supported on links based in `V_x`; on `B_x` its coboundary vanishes on every plaquette touching `V_x`, and vanishes trivially on every other plaquette (all its links are outside `V_x`). Thus `dh = 0` globally. Since `n' < M`, `V_x` is contractible, so `h = d phi` is exact on the torus and `prod_{e in gamma} h_e = 1`; therefore `f_gamma` is measurable from exterior links and `P'_x f_gamma = f_gamma` on `B_x`. Since `|f_gamma| = 1` and `P'_x f_gamma` is a conditional expectation in `[-1,1]`, `E[(f_gamma - P'_x f_gamma)^2 | U] <= 4 P(B_x^c | U)`.
3. **Plaquette and cube counts.** Each link lies in `6` plaquettes and there are `4 n'^4` links based in `V_x`, so at most `24 n'^4` distinct plaquettes touch `V_x`. Exactly `M n'^3` cubes meet `gamma`: the transverse coordinates of the anchor have `n'` choices in each of three directions, and every time anchor meets the loop (which has base sites at all `M` times) once the interval has `n' >= 1` points. Hence
\[
E'_{n'}(f_\gamma)=\frac1{n'^4}\sum_x E[(f_\gamma-P'_x f_\gamma)^2]
\le \frac{M n'^3}{n'^4}\cdot 4\cdot 24 n'^4\cdot \frac{1-\tanh\beta_{\min}}{2}
=48\,r\,n'^4(1-\tanh\beta_{\min}).
\]
4. **Griffiths/GKS step.** For fixed `U`, the conditional `Z2` lattice-gauge Gibbs law has ferromagnetic plaquette couplings `beta_p(U) >= beta_min`. By the GKS/Griffiths monotonicity used in the inherited hidden-layer lemma, `E[\sigma_p | U] >= tanh beta_min` and `P(\sigma_p=-1|U) <= (1-\tanh beta_min)/2`. Combining with steps 2-3 proves (1.1) after averaging over `U`.
5. **Mixture decoupling.** For `g in H_c` (a mean-zero function of the coarse algebra of `c(U)`), conditioning on the exterior `(U_ext, sigma_ext)` gives `P'_x(g circ c) = E_U[g(c(U)) | U_ext]` because `sigma_ext` carries no information on `U` (the mixture parameter `m` is independent of `U`). Thus `w_x(g)`, `A(g)` and `C^*g` equal the `SU(2)`-marginal objects. For vertical functions `h(U)` of `U`, `P'_x h = E_U[h|U_ext]` and the cross Dirichlet form between `U`-vertical `h` and any `sigma`-dependent `k` vanishes after averaging over `m` (given `m`, `U` and `sigma` are independent and `E_U[h - P'_x h | U_ext] = 0`). Hence the `U`-vertical sector is `T`-invariant and `D` restricted to it equals `D_SU2`; therefore `D^{-1}` on `Ran C^*` equals `D_SU2^{-1}`, proving `kappa` and `Lambda` (hence `W`) coincide with the `SU(2)` marginal. The energy bound follows from (1.1) with `beta_min = atanh(m_0)`.

*Scope:* `COUNTEREXAMPLE` in the local gauge-Gibbs / random-coupling class with a forgotten `Z2` factor; not an actual 4D SU(2) Wilson counterexample. The theorem shows that locality, positivity, gauge invariance, reflection positivity and Wilson plaquette form alone do not imply uniform fibre margin, and that `(W)`/`kappa` are unchanged while fibre margin fails.

---

## 2. Dense reflection-positive common-mode Gaussian: full first-chaos theorem

### 2.1 Model

Let `N` be the number of coarse blocks and `V` the number of blocks in a cube translate `S`, `rho = V/N in (0,1)`. On `2N` variables `x = (c_1,...,c_N,d_1,...,d_N)` let `mu` be the centred Gaussian with covariance
\[
C_f = I_{2N} + \frac1N J_{2N},\qquad
\mathrm{Cov}(c_y,c_z)=\mathrm{Cov}(c_y,d_z)=\mathrm{Cov}(d_y,d_z)=\delta_{yz}+\frac1N.
\tag{2.1}
\]
The eigenvalues are `1` (multiplicity `2N-1`) and `3` (multiplicity `1`), so the law is positive; for a reflection pairing disjoint block halves `Cov_{A,theta A}=N^{-1}J >= 0`, so it is reflection-positive. On linear functions the fine cube Dirichlet form is `E'_{n'}(h·x)=h^T M_f h` with
\[
M_f = \rho I_{2N} + a\begin{pmatrix}K&K\\K&K\end{pmatrix},\qquad
a=\frac{1}{N(3N-2V)},\quad K=\sum_{S}\mathbf 1_S\mathbf 1_S^T,
\tag{2.2}
\]
where the row sum of `K` is `V^2`, its Fourier eigenvalues obey `0 <= lambda_k <= V^2`, and `lambda_0 = V^2`. The Riesz operator on linear functions is `T_C = C_f^{-1}M_f`; `C_f` and `M_f` commute, so `T_C` is `C_f`-self-adjoint.

### 2.2 Exact blocks in every Fourier sector

On the constant 2D sector with `C_f`-orthonormal basis `u_c = e_c/sqrt(2)`, `u_v = (-e_c+2e_d)/sqrt(6)` (`e_c=N^{-1/2}(1,...,1;0,...)`, `e_d=N^{-1/2}(0,...;1,...,1)`), `M_0 = rho I_2 + gamma [[1,1],[1,1]]` with `gamma = V^2/[N(3N-2V)] = rho^2/(3-2rho)`, and
\[
A_0 = \frac{\rho+\gamma}{2},\qquad
C_0^2 = \frac{(\gamma-\rho)^2}{12},\qquad
D_0 = \frac{5\rho+\gamma}{6}.
\tag{2.3}
\]
For every nonzero Fourier mode `k` (sum-zero block vector), `C_f` is the identity on `(c_k,d_k)` and
\[
A_k=D_k=\rho+a\lambda_k,\qquad C_k=a\lambda_k.
\tag{2.4}
\]
Since `0 < rho < 1` gives `gamma < rho` and `D_0 < rho <= D_k`, the complete linear-sector spectrum is
\[
\sigma(D_{\rm block,lin})=\{D_0\}\cup\{\rho+a\lambda_k:\ k\ne 0\},\qquad
\lambda_{\min}(D_{\rm block,lin})=D_0=\frac{5\rho+\gamma}{6}.
\tag{2.5}
\]
With `x = a lambda_k in [0,gamma]` and `f(x) = x^2/(rho+x)` increasing (`f(y)-f(x) = (y-x)(xy+rho(x+y))/((rho+x)(rho+y)) > 0`),
\[
\Lambda_{\rm lin} = \max\left\{\frac{C_0^2}{A_0},\ \max_{k\ne0}\frac{x_k^2}{\rho+x_k}\right\},\qquad
\kappa_{\rm lin} = \max\left\{\frac{C_0^2}{A_0D_0},\ \max_{k\ne0}\left(\frac{x_k}{\rho+x_k}\right)^2\right\}.
\tag{2.6}
\]
The nonzero-mode maxima are attained at `x = gamma`; at `rho = 1/16` (`gamma = 1/736`) they equal `1/34592` and `1/2209`, both strictly below the constant-sector values.

### 2.3 Constants at `rho = 1/16` and the `L = 2n` tower

At `rho = V/N = 1/16`:
\[
\gamma=\frac1{736},\qquad A_0=\frac{47}{1472},\qquad C_0^2=\frac{675}{1472^2},\qquad D_0=\frac{77}{1472},
\]
\[
\lambda_{\min}(D_{\rm block,lin})=\frac{77}{1472},\qquad
\alpha_D^{\rm lin}=\frac{1472}{77},\qquad
\Lambda_{\rm lin}=\frac{675}{69184},\qquad
\kappa_{\rm lin}=\frac{675}{3619}=\frac{1472}{77}\cdot\frac{675}{69184}.
\tag{2.7}
\]
Thus the upper fibre-factor edge `kappa <= alpha_D W/n'^2` is an exact equality, and `W^lin = (675/69184) n'^2`.

Take the 4D torus with coarse side `L = 2n`, fine side `4n`, cube side `n' = 2n`: `N = 16 n^4`, `V = n^4`, `rho = 1/16` exactly, and `M = N` cube translates. For the normalized constant coarse mode `g_c`, the exact common-mode coherence is
\[
R_{\rm coh}(g_c)=\frac{3M(N-V)}{3N-V}
=\frac{45}{47}N=\frac{45}{47}n'^4,\qquad
\frac{R_{\rm coh}}{n'^3}=\frac{45}{47}n'\longrightarrow\infty.
\tag{2.8}
\]
At `n=1` (`N=M=16`, `V=1`, `n'=2`) this is `720/47`.

### 2.4 Full-operator consequence and exact matrix certificate

Every Gaussian conditional expectation `Q`, `P'_x` preserves Wiener chaos degree; hence `T`, `A`, `C`, `D` are block-diagonal across chaos `m >= 1`. Therefore
\[
\kappa_{\rm full}\ge\frac{675}{3619},\qquad
\Lambda_{\rm full}\ge\frac{675}{69184},\qquad
W_{\rm full}=n'^2\Lambda_{\rm full}\ge\frac{675}{69184}n'^2\longrightarrow\infty,
\tag{2.9}
\]
and `lambda_min(D_full) <= 77/1472`, `alpha_D^full >= 1472/77`. Thus `(W)` and M2 fail in the full operator (M2 `kappa <= K/n'^2` fails for every fixed `K` once `n'` is large), while the first-chaos fibre margin is uniform. No upper bound across higher chaoses is claimed.

**Exact `N=16,V=1` certificate.** With `C_f = I_32 + (1/16)J_32`, `M_f = rho I_32 + a [[I,I],[I,I]]`, `a = 1/736`, and `H_v` parametrized by `u = -(1/(2N))(sum v) 1`, `P: v -> (u,v)`, the 16x16 rational forms `D_form = P^T M_f P`, `N_form = P^T C_f P` satisfy: `N_form > 0`, `D_form > 0`, and `D_form - (77/1472) N_form` is PSD of rank 15 with nullity 1 and null vector `v = 1`; the perturbed form at `77/1472 + 10^{-6}` is not PSD. This certifies (2.7) by exact rational LDL.

*Scope:* nonlocal, non-gauge, scalar Gaussian model; not an actual 4D SU(2) Wilson law. It proves that positivity + reflection positivity + uniform first-chaos fibre margin do not imply `(W)` or M2, and that raw `R_coh <= C n'^2` fails with exact `(45/47)n'^4` growth.

---

## 3. Local product-Gaussian baseline and layered separator

**Local product-Gaussian pair (`PROVED` exact model-class spectrum).** For iid `phi_0,phi_1 ~ N(0,1)` and coarse variable `c=(phi_0+phi_1)/sqrt(2)`, the `D_block` spectrum in chaos `m >= 1` is
\[
m=1:\{1\},\qquad m=2:\{1,1+\tfrac1{2n'}\},\qquad
m\ge3:\{1,\ 1+\tfrac{2^{1-m}}{n'},\ \underbrace{1+\tfrac1{n'},\dots,1+\tfrac1{n'}}_{m-2}\}.
\tag{3.1}
\]
Hence `lambda_min(D_block)=1`, `alpha_D=1` for all `m,n'`. The degree-2 adjacent-pair trial has exact raw coherence `R_coh=(2/3)n'^3`, so `R_coh/n'^2=(2/3)n' -> infinity`: raw `R_coh <= C n'^2` fails already in a local, positive, reflection-positive product law, while uniform fibre margin holds. Weighted `(W)` is not refuted by this witness.

**Layered pure-link separator (`PROVED` constrained class; `COUNTEREXAMPLE`).** On a legal 4D torus `M = b L_0`, `n' = b n_0`, `n_0 >= 2`, even `L_0 >= 2 n_0 + 4`, `|S|=(b^2-1)L_0^2 > n'^2`, the deterministic common-mode layered pure-link measure satisfies gauge invariance, reflection positivity/rank-one transfer, `E/FVC`, `(H1)` and `BP_loc(n',1)` with `epsilon=(n'/M)^4=(n_0/L_0)^4`. Its hidden-holonomy mode `f_4` is global (`E'_{n'}(f_4)=0`, `f_4 in H_v`, `Var(f_4)=v>0`), so `lambda_min(D_block)=0`, `alpha_D=infinity`, and the split inequality gives `v/C_A + 0 <= 0`, requiring `C_A=infinity`. Thus even `{GI, RP, BP_loc, E/FVC, (H1)}` does not imply `(F)` or `(H2)_diag` without finite-beta isotropic plaquette curvature. This is a constrained pure-link/layered class result, not actual Wilson.

---

## 4. Scope closure and minimal missing lemma

| Model (all model-class, not actual Wilson) | Loc | Pos | GI | RP | WF | BP_loc/E/H1 | (F) fibre margin | raw `R_coh<=Cn'^2` | `(W)` | M2 | `(H2)_diag` |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| Hidden-layer `SU(2) x Z2` product/random-coupling | 1 | 1 | 1 | 1 | 1 | - | 0 (`lambda_min(D)->0`) | - | unchanged from SU2 | unchanged from SU2 | - |
| Local product-Gaussian pair | 1 | 1 | 0 | 1 | 0 | - | 1 (`alpha_D=1`) | 0 (`(2/3)n'^3`) | - | - | - |
| Dense RP common-mode Gaussian, `L=2n` | 0 | 1 | 0 | 1 | 0 | - | 1 on first chaos (`1472/77`) | 0 (`(45/47)n'^4`) | 0 | 0 (`kappa>=675/3619`) | 0 |
| Layered pure-link separator | 0 | 0 | 1 | 1 | 0 | 1 | 0 (`lambda_min(D)=0`) | - | - | - | 0 (`C_A=infinity`) |

The four witnesses are logically independent obstructions, so no single generic hypothesis can replace actual-Wilson structure. The minimal missing actual-Wilson input set is:
- **(HC) Curvature-coupled hidden-sector exclusion.** On every legal rung and every intermediate non-Wilson tower law, exclude approximately decoupled hidden/ordered fibre or topological-defect sectors with `lambda_min(D_block)->0` and prove `lambda_min(D_block) >= lambda_0 > 0` (or a summable rung-dependent margin) using `SU(2)`-specific plaquette curvature coupling.
- **(CM)/(SO) Common-mode elimination / summable seam Gram.** Exclude dense all-to-all common modes and prove weighted coherence `(W)` (or direct M2 with fibre margin) at `O(1/n'^2)` scale.
- **(S) Independent Schur/SDPI margin.** Fibre margin alone does not bound `alpha_SDPI`; `(S)` remains an independent actual-Wilson input.

**Status:** hidden-layer, local-product, dense reflection-positive common-mode and layered-separator statements are `PROVED` model-class / `COUNTEREXAMPLE` in the stated non-Wilson classes. Actual 4D SU(2) Wilson `(F)`, `(W)`, M2, `(S)`, `(H2)_diag`, mass gap and Clay remain `OPEN`.

---

## 5. Reproducibility

All exact rational checks are pure Python 3 stdlib (`fractions.Fraction`), deterministic, no file reads: **257 PASS / 0 FAIL**, exit 0. Sections: hidden-layer counts/plaquette touch count/bound algebra/exact `beta_2=0`/random-coupling monotonicity/schedule; dense Gaussian blocks, `1472/77`, `675/69184`, `675/3619`, nonzero-mode ceilings, monotonicity factorization, explicit `N=16,V=1` 16x16 rational LDL certificate, `R_coh` samples and `(45/47)n'^4` tower, full-operator lower bounds; local product-Gaussian spectra and `(2/3)n'^3`; layered separator geometry and `C_A=infinity`; scope separation matrix and negative controls.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
