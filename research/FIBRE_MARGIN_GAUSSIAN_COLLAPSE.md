# report - Certified fibre-margin collapse in a reflection-positive Gaussian family, exact Fourier D_block spectrum, and consumer bridge

**Role:** report (Campaign C11, E2 Computation/Certification 2). **Labels:** `PROVED` (finite-dimensional exact algebra / rational certificates), `COUNTEREXAMPLE` (explicit non-Wilson Gaussian family), `OPEN` (actual 4D SU(2) Wilson). All `PROVED` statements below are exact finite-torus Gaussian/algebra results; none is an actual 4D SU(2) Wilson theorem.

## 0. Result in one screen

1. **Exact first-chaos Fourier theorem (`PROVED`).** On a 1D fine torus `Z_N` (`N` even), `b=2` straight-path blocks `c_y=(phi_{2y}+phi_{2y+1})/sqrt2`, cube size `n'` even, and any translation-invariant positive Gaussian law with circulant covariance `C` and Fourier eigenvalues `c_k>0` (`k=2*pi*m/N`), the compression `D_block=P T P|_{H_v}` on the first Wiener chaos is diagonalized into `N/2` one-dimensional sectors indexed by Fourier pairs `{k,k+pi}`. Its eigenvalues are
   `R_m = (sin^2(k/2) c_{k+pi} t_k + cos^2(k/2) c_k t_{k+pi}) / (sin^2(k/2) c_{k+pi} + cos^2(k/2) c_k)` (`m=0..N/2-1`, with `R_0=t_pi`),
   where `T=(1/n') sum_{x=0}^{N-1}(I-P'_x)`, `t_k=(N/n')(1-p_k)`, `p_k=c_k x_E^* C_{EE}^{-1} x_E`, `E={n',...,N-1}`, `x_j=e^{2*pi*i*m*j/N}/sqrt(N)`. Proof: `C x_k=c_k x_k`, so the squared norm of the `C`-orthogonal projection of `X_k` onto exterior coordinates is `c_k^2 x_E^* C_{EE}^{-1} x_E`; averaging translations diagonalizes `T`; coarse block sums span one direction in each pair `{k,k+pi}`, and the orthogonal vertical line has weights as displayed.

2. **Product-Gaussian anchor (`PROVED`, recovered exactly).** For `C=I`, `t_k=1` for every nonzero Fourier mode and `R_m=1` for every `m`; hence `D_block=I`, `lambda_min(D_block)=1`, `alpha_D=1` for all `N,n'` (`checks.py` A).

3. **Explicit counterexample to a uniform fibre margin (`COUNTEREXAMPLE`, non-Wilson Gaussian).** Fix `N=6`, `n'=2`, `b=2`, and the circulant covariance
   `C_rho(i,j)=rho^{d_cyc(i,j)}`, `0<=rho<1`, where `d_cyc(i,j)=min(|i-j|,6-|i-j|)`.
   `C_rho` is positive definite (all Fourier eigenvalues positive; exact LDL pivots checked at each sampled rational `rho`), translation-invariant and reflection-positive, with exponential decay/correlation length `xi=-1/log(rho)->infinity` as `rho->1^-`. The staggered vector `v=((-1)^j)_{j=0..5}` is exactly `C`-orthogonal to all coarse block sums (because `C v=c_pi v` and each block sum has opposite signs), so `v in H_v`. Its exact Rayleigh quotient is
   `R_rho = <v,Tv>_C / <v,v>_C = (1-rho)(1+rho)^2 -> 0` as `rho->1^-`.
   Therefore
   `lambda_min(D_block) <= (1-rho)(1+rho)^2`, and `alpha_D = ||D_block^{-1}|| >= 1/[(1-rho)(1+rho)^2] -> infinity`.
   Exact rational certificates (`checks.py` B): `rho=1/2 -> 9/8`, `2/3 -> 25/27`, `3/4 -> 49/64`, `4/5 -> 81/125`, `9/10 -> 361/1000`, `99/100 -> 39601/1000000`, `999/1000 -> 3996001/1000000000`; equivalently `p_pi=(2-rho+rho^2+rho^3)/3` and `R_rho=3(1-p_pi)`. Thus no uniform lower bound `lambda_min(D_block)>=lambda_0>0` can follow from positivity, translation invariance, reflection positivity, or exponential decay of a Gaussian law alone. The failure is a soft-mode/correlation-length phenomenon: scaling `C` by a positive scalar does not change the conditional-expectation projections, so it is not an overall-variance artifact.

4. **Hidden-mode boundary witness (`PROVED` finite geometry; matches report).** For `N=8,n'=2`, every cube exterior contains a complete block pair, so a global sign latent variable `sigma` satisfies `P'_x sigma=sigma` for all `x`; hence `T sigma=0`, `D_block sigma=0`, `lambda_min(D_block)=0`, `alpha_D=infinity`, while the coarse law is nondegenerate (`checks.py` C). This shows gauge-invariance/positivity/compression alone also cannot yield a fibre margin.

5. **Consumer bridge (`PROVED` algebra, quoted/confirmed).** With the sharp fibre-factor sandwich of report/138,
   `Lambda/d_max <= kappa <= alpha_D Lambda` and `kappa <= alpha_D * K_W/n'^2` when `(W): C_wc=n'^2 Lambda<=K_W`,
   uniform `alpha_D<=alpha_0` is exactly the missing factor converting weighted coherence `(W)` into M2 (`kappa<=alpha_0 K_W/n'^2`) and then into the dyadic Schur-capacity/SDPI wall (`C_{B,j}<=1+K/n_{j-1}`). Our N=6 family has `alpha_D` unbounded as `rho->1^-`, so no proof of M2 or mass-gap routeI can route through a generic Gaussian uniform fibre margin; any actual-Wilson proof must use model-specific non-Gaussian/gauge input (or prove a Wilson-specific margin directly). The product Gaussian has `alpha_D=1`; the hidden mode and `C_rho` show two distinct generic failure mechanisms (exact null mode vs critical-slope collapse).

6. **Red-team audit / scope.** (a) `checks.py` uses exact `Fraction` arithmetic (no floats): builds `C`, exact `4x4` inverse `C_EE^{-1}`, exact `T`, verifies `v in H_v` and the exact Rayleigh identity, and verifies covariance positive-definiteness by exact LDL pivots. (b) Normalization matches report/135 `T=n'^{-1} sum_x(I-P'_x)`; for `C=I` the script recovers `T=I`, so no missing factor in the counterexample. (c) `C_rho` is not an actual SU(2) Wilson measure and `N=6` is a small finite torus; this settles only the Gaussian/locality/positivity-architecture question, not actual 4D Wilson. (d) The staggered Rayleigh quotient gives a rigorous upper bound on `lambda_min`; equality for `N=6` was also seen numerically in independent Fourier-pair scans, but the counterexample needs only the exact upper bound. (e) Independent check values agree with the Fourier-pair formula at `N=8,16,32` (same qualitative collapse as `rho->1^-`; `N=4,n'=2` stays at `1`).

## 1. Exact setup and derivation of the Fourier reduction

Let `mu` be a centred Gaussian probability measure on `R^N` with circulant positive covariance `C_{ij}=gamma(i-j)`, eigenvalues `c_m=sum_d gamma(d) e^{-2*pi*i*m*d/N}>0`. Write a linear form as `f=sum_j v_j phi_j`; its squared `L^2(mu)` norm is `v^T C v`. The coarse algebra is generated by `c_y=(phi_{2y}+phi_{2y+1})/sqrt2` (`y=0..N/2-1`); its linear space has Fourier support in pairs `{m,m+N/2}` and is one-dimensional in each pair. Let `P'_x` be conditional expectation onto exterior coordinates `E_x={x+n',...,x+N-1} mod N`; on first chaos it is the `C`-orthogonal projection onto `span{phi_j:j in E_x}`. `T=n'^{-1} sum_x (I-P'_x)` is translation invariant, hence diagonal on Fourier eigenvectors `X_m` with eigenvalue `t_m`. For `f=X_m`, `||f||^2=c_m` and `||P'_0 f||^2=c_m^2 x_E^* C_{EE}^{-1} x_E` (with `E={n',...,N-1}`), giving `p_m=c_m x_E^* C_{EE}^{-1}x_E` and `t_m=(N/n')(1-p_m)`. On a pair `{m,m+N/2}`, the coarse line is spanned by `a X_m + b X_{m+N/2}` with `a=(1+e^{-ik})/sqrt2`, `b=(1-e^{-ik})/sqrt2`; its `C`-orthogonal vertical line has coefficients proportional to `(conj(b) c_{m+N/2}, -conj(a) c_m)`. The Rayleigh quotient of `T` on this line is exactly `R_m` displayed in §0.1. This proves the exact diagonalization; for `C=I`, `c_m=1`, `p_m=(N-n')/N`, `t_m=1`, `R_m=1`.

For `N=6,n'=2,rho` the exterior matrix is the `4x4` submatrix of `C_rho` on sites `{2,3,4,5}`. Exact rational inversion (`checks.py` B) gives `p_pi=(2-rho+rho^2+rho^3)/3` and `t_pi=(1-rho)(1+rho)^2`; the staggered vector is `X_pi` (single Fourier mode `m=3`), which is vertical because every block sum is annihilated by its alternating signs. Thus its Rayleigh quotient is `t_pi` exactly.

## 2. Files and reproducibility

- `REPORT.md` - this report.
- `checks.py` - pure Python 3 stdlib, exact `Fraction` arithmetic, deterministic, no file reads; run `python3 checks.py` → all assertions pass (`SUMMARY PASS=ALL FAIL=0`). Sections: A product Gaussian anchor; B `N=6,n'=2` exact `C_rho` certificates (`rho=1/2,2/3,3/4,4/5,9/10,99/100,999/1000`), exact PD pivots and exact Rayleigh values; C hidden-global-mode exterior-pair geometry. `checks.log` records output.

## 3. Status ledger

| Statement | Status |
|---|---|
| Exact Fourier-pair formula for first-chaos `D_block` spectrum of translation-invariant 1D Gaussian law | `PROVED` |
| Product Gaussian: `lambda_min(D_block)=1`, `alpha_D=1` all `N,n'` | `PROVED` |
| `N=6,n'=2, C_rho(i,j)=rho^{d_cyc}`: staggered `v in H_v`, exact Rayleigh `=(1-rho)(1+rho)^2` (rational certificates), hence `lambda_min(D_block)<=...->0`, `alpha_D->infinity` | `PROVED` / `COUNTEREXAMPLE` (non-Wilson Gaussian) |
| Hidden global sign mode: `T sigma=0`, `lambda_min(D_block)=0` (finite geometry) | `PROVED` (matches report) |
| Uniform fibre margin `alpha_D<=alpha_0` for actual 4D SU(2) Wilson along the dyadic tower/intermediate laws | `OPEN` |
| Actual-Wilson `(W)`, M2, SDPI/mass-gap routeI | `OPEN` |

**Bottom line.** A sharp exact computation shows that in a translation-invariant, reflection-positive, exponentially decaying positive Gaussian family, the fibre margin collapses as `(1-rho)(1+rho)^2` on `N=6,n'=2`; this is an exact counterexample to any generic positivity/locality/Gaussian proof of uniform `lambda_min(D_block)>=lambda_0`, and isolates the Wilson fibre margin as a genuinely model-specific requirement. Actual 4D SU(2) Wilson remains `OPEN`; no a Clay-level result/a candidate result or Clay claim is made.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
