# Exact 4D positive local Gaussian small-torus D-block spectrum: full rational table and exact fibre minimum below 5/7

## Integrator card

- **Exact claims / labels:**
  1. **`PROVED` (exact rational finite-volume computation; 4D positive local Gaussian model class).** For the 4D positive local Gaussian model on the `M=4` periodic torus (`256` sites), cube side `n'=2` (`16`-site cubes), precision `K=(8+eps)I-A` with `eps=1` and covariance `C=K^{-1}`, the single-particle fibre operator `D_block=P T P` on the `240`-dimensional fibre `H_v` has exactly **14 distinct rational eigenvalues** with multiplicities summing to `240`; the exact table is in §3. In particular
     `lambda_min(D_block)=18/35=0.514285714285...` with multiplicity `4`, strictly below the previously reported witness value `5/7=0.714285714285...`.
  2. **`PROVED` (explicit rational witness; same model class).** The four coordinate vectors `w_mu(x)=[1,-1,-1,1]` along `x_mu` (independent of the other three coordinates) satisfy `K w_mu=3 w_mu`, have zero sum on every coarse block, and give direct conditional-variance Rayleigh quotient `18/35`; hence `w_mu in H_v` and `D_block w_mu=(18/35) w_mu` exactly.
  3. **`PROVED` (all-chaos spectrum; same model class).** The Gaussian `L^2` Fock decomposition gives `H_v = ⊕_{m>=1} ⊕_{r=0}^{m-1} Sym^r(V_c) ⊗ Sym^{m-r}(V_v)`; `T=dΓ(L)` preserves this decomposition. All single-particle eigenvalues are positive, the smallest fibre eigenvalue is `18/35` and the smallest coarse eigenvalue is `1/5` (constant mode), so the all-chaos fibre minimum is `18/35`, attained in chaos degree `1` with multiplicity `4`; the chaos-`m` minimum is `18/35+(m-1)/5` for `m>=1` (in particular `5/7` in chaos degree `2`).
  4. **`PROVED` (exact rational `eps` table; same model class).** For `eps in {1, 1/2, 1/4, 1/10, 1/100}`, the exact fibre minimum is `18/35, 55/117, 189/425, 1071/2501, 100701/241001` (each multiplicity `4`), strictly smaller than the staggered-mode eigenvalue `(4+eps)/(6+eps) = 5/7, 9/13, 17/25, 41/61, 401/601`.
  5. **`ERRATUM / REFINEMENT` to the prior 4D Gaussian witness.** The previously reported exact value `R=5/7` is confirmed (`PROVED` exact conditional-variance arithmetic) and is a genuine fibre eigenvalue of multiplicity `4`, but it is **not** the fibre minimum: `lambda_min(D_block)=18/35 < 5/7`. The prior inequality `lambda_min<=5/7<1` survives and is sharpened to `lambda_min=18/35<1` in this model.
  6. **`OPEN` (actual Wilson / general SU(2) beta_W>0 spectra).** No actual 4D SU(2) Wilson bound, no continuum/Clay/mass-gap statement, and no SU(2) character-truncated spectrum is claimed here. The result is a certified spectral table and sharpened obstruction inside the 4D positive local Gaussian model class only.
- **Scope:** finite 4D torus `M=4`, `n'=2`, positive local translation-invariant Gaussian measure `N(0,K^{-1})`, `eps>0`; model-class statement; no Wilson/gauge promotion.
- **Constants:** `M=4`, `256` sites; `n'=2`, `16`-site cubes; `K=(8+eps)I-A`; `G=K_{VV}=9I-A_{Q4}` at `eps=1`, Walsh eigenvalues `5+2|m|`; exact fibre spectrum table (§3); `lambda_min=18/35` (mult `4`); staggered value `5/7` (mult `4`); `lambda_min^(eps)=(5/7, 55/117, 189/425, 1071/2501, 100701/241001)` for `eps=(1,2^{-1},2^{-2},10^{-1},10^{-2})`; `lambda_min^coarse=1/5`.
- **Files:** `checks.py`, `checks.log` (deterministic pure Python 3 stdlib, exact `Fraction`/integer arithmetic; final summary `PASS=54 FAIL=0`).
- **One-line public summary:** Exact rational diagonalization of the 4D small-torus positive local Gaussian fibre operator yields 14 distinct rational eigenvalues, proving `lambda_min(D_block)=18/35` and strictly improving the earlier `5/7` witness.
- **Opening exploited:** The prior 4D positive local Gaussian testbed supplied only the single staggered-mode Rayleigh witness `R=5/7<1` and left the full finite-torus fibre spectrum and exact minimum open. We compute the full Fourier diagonalization/compressed fibre spectrum, an explicit rational minimum eigenvector, and the all-chaos extension.
- **Ledger item moved:** C06-L5 (certified small-torus D-block spectra) moved from a single Gaussian Rayleigh witness `<=5/7` to the exact 4D Gaussian fibre spectrum table with `lambda_min=18/35` and sharpened C06-L1 model-class obstruction arithmetic; actual-Wilson C06-L1/C06-L5 targets remain `OPEN`.

---

## 1. Model and operator dictionary

Let `Lambda_M=(Z/M)^4` with `M=4` (`N=M^4=256` sites), and let `A` be the adjacency operator of the 4D torus (`8` neighbours per site). For a rational `eps>0`, define the symmetric positive-definite precision
\[
(K\phi)_x=(8+\eps)\phi_x-\sum_{\mu=0}^{3}\bigl(\phi_{x+e_\mu}+\phi_{x-e_\mu}\bigr),
\]
and Gaussian measure `mu` with covariance `C=K^{-1}` (so `E[phi_x phi_y]=C_{xy}`). This is a positive local finite-range, translation-invariant 4D Gaussian model (not a gauge or Wilson measure).

For a cube side `n'=2`, let `V_x=x+{0,1}^4` (`16` sites) and `P'_x=E[.|\phi_{V_x^c}]`. Define
\[
T=n'^{-4}\sum_{x\in\Lambda_M}(I-P'_x)=\frac1{16}\sum_{x\in\Lambda_M}(I-P'_x),\qquad
Q=E[.|\mathcal C],\qquad H_v=\ker Q,\qquad D_{\rm block}=P T P\big|_{H_v},\quad P=I-Q,
\]
where the coarse algebra `C` is generated by the `16` disjoint block sums over `2y+{0,1}^4`, `y in {0,1}^4` (scalar coarse block variables). For Gaussian measures every chaos degree is invariant under `T` and `Q`; in first chaos `V={w·phi}`, with inner product `(w,v)_C=w^T C v`, one has
\[
E\big[(w\cdot\phi-P'_x(w\cdot\phi))^2\big]=w_{V_x}^{\,T}K_{V_xV_x}^{-1}w_{V_x},
\]
so the one-particle operator `L` on coefficient space is `L=K M`, where
\[
M=\frac1{16}\sum_x E_{V_x}^{T}K_{V_xV_x}^{-1}E_{V_x},
\]
and `M` is translation-invariant (hence Fourier-diagonal). The coarse linear space `V_c` is the `C`-orthogonal block-sum span; `V_v=V_c^{\perp_C}` is `240`-dimensional.

## 2. Exact one-particle Fourier eigenvalues

All cubes `V_x` induce the same `16x16` precision block `G=K_{VV}` (up to translation). Because `V={0,1}^4` with induced torus edges is the `Q_4` hypercube,
\[
G=(8+\eps)I-A_{Q4}=(4+\eps)I+\text{(Walsh multiply by }2|m|\text{)},\qquad m\in\{0,1\}^4 .
\]
Thus `G` has exact eigenbasis `chi_m(u)=(-1)^{m·u}` with rational eigenvalues `lambda_m=4+eps+2|m|`; this is checked by exact inversion and closed-form `G^{-1}` in `checks.py` (`A01`-`A04`).

For a Fourier character `k=(k_0,...,k_3) in Z_4^4`, let `c_j=cos(2pi k_j/4) in {1,0,-1}` and `kappa(k)=8+eps-2 sum_j c_j`. Since the Fourier mode is an eigenvector of `M` with eigenvalue
\[
\mu(k)=\frac{1}{16^2}\sum_{m\in\{0,1\}^4}\frac{1}{4+\eps+2|m|}
\prod_{j=0}^{3}\bigl(2+2(-1)^{m_j}c_j\bigr)
\]
(using `n'^4=16` and the `1/16` normalization of `G^{-1}`), the exact one-particle `T`-eigenvalue is the rational number
\[
\lambda_T(k)=\kappa(k)\,\mu(k)\in\mathbb Q .
\]
`checks.py` (`B01`-`B02`) compares `mu(k)` against the direct complex sum `(1/16) sum_{u,v in {0,1}^4} (G^{-1})_{uv} exp(i k·(v-u))` for all `256` momenta and verifies every `lambda_T(k)` is real rational.

The coarse block vector with coarse momentum `q in {0,1}^4`, `b_q=sum_y (-1)^{q·y} 1_{2y+{0,1}^4}`, has factorized DFT: along coordinates with `q_j=0` it is `[1,1,1,1]` (support `k_j=0`), and along coordinates with `q_j=1` it is `[1,1,-1,-1]` (support `k_j=1,3` with nonzero coefficients). Hence `supp(b_q)` consists exactly of the `2^{|q|}` no-coordinate-`2` modes with parity `q`. For every such mode the cosine vector is `c_j=1` if `q_j=0` and `c_j=0` if `q_j=1`, independent of the choice `k_j=1` or `3`; therefore `lambda_T(k)` is **constant** on `supp(b_q)`. Consequently `V_c` is contained in the `lambda_T` eigenbasis, `V_c` is `L`-invariant, and the first-chaos instance of `D_block` is `L` restricted to `V_v`; the fibre spectrum is obtained from all `256` Fourier eigenvalues by deleting exactly one coarse eigenvalue per `q` (and deleting all coordinate-`2` modes never occurs in `V_c`).

## 3. Exact fibre spectrum at `eps=1` (`M=4, n'=2`)

All `256` full first-chaos eigenvalues group into `15` rational values; after removing the `16` coarse dimensions (one per parity `q`), the fibre multiplicity table is:

| fibre eigenvalue `lambda` | decimal | multiplicity |
|---:|---:|---:|
| `18/35` | `0.514285714286` | `4` |
| `5/7` | `0.714285714286` | `4` |
| `47/63` | `0.746031746032` | `18` |
| `8/9` | `0.888888888889` | `24` |
| `152/165` | `0.921212121212` | `28` |
| `1` | `1.000000000000` | `6` |
| `79/77` | `1.025974025974` | `48` |
| `5289/5005` | `1.056743256743` | `15` |
| `10/9` | `1.111111111111` | `24` |
| `310/273` | `1.135531135531` | `32` |
| `13/11` | `1.181818181818` | `4` |
| `119/99` | `1.202020202020` | `24` |
| `180/143` | `1.258741258741` | `8` |
| `17/13` | `1.307692307692` | `1` |

The multiplicities sum to `240`; the smallest is `18/35` (multiplicity `4`). The trace and trace-square of the fibre operator computed from the table equal the full Fourier sums minus the exact coarse eigenvalues (`checks.py` `B20`-`B24`).

**Explicit minimum eigenvector (`PROVED`).** Let `mu in {0,1,2,3}` and set
\[
w_\mu(x)=[1,-1,-1,1]_{x_\mu}\quad\text{(depending only on }x_\mu\text{)}.
\]
Then:
- `w_mu` is a linear combination of the Fourier modes `k=±e_mu` (all with cosine vector `(1,1,1,0)` up to permutation), so `K w_mu=3 w_mu`; indeed direct exact action gives `K w_mu=3 w_mu` (`B03`).
- For every coarse block `2y+{0,1}^4`, the sum of `w_mu` is `0`, because the two-coordinate sum of `[1,-1,-1,1]` on each aligned pair `{2y_mu,2y_mu+1}` is `1+(-1)=0` or `(-1)+1=0`. Since `C w_mu=w_mu/3`, this gives `w_mu in V_v` exactly (`B04`).
- The direct cube conditional-variance formula gives
\[
\frac{\frac1{16}\sum_x w_{V_x}^T G^{-1}w_{V_x}}{w^T C w}=\frac{18}{35}
\]
(`B05`), and `D_block w_mu=(18/35) w_mu` exactly.

**Prior `5/7` witness (`ERRATUM/REFINEMENT`).** For the staggered vector `s(x)=(-1)^{x_3}`, `K s=5 s`, the direct formula gives `(1/16)sum_x s_{V_x}^T G^{-1}s_{V_x}/(s^T C s) = 5/7` (`A06`-`A07`), reproducing the prior value exactly. It appears in the fibre table with multiplicity `4` (the four coordinate modes with one momentum `k_j=2`), but `18/35 < 5/7` strictly (`B06`, `B21`-`B22`). The prior witness is therefore valid but not sharp.

## 4. All-chaos fibre minimum (`PROVED`)

For the Gaussian measure, `L^2(mu)=⊕_{m>=0} Sym^m(V)` and `T=dΓ(L)` (the second quantization of the one-particle operator `L`), while `Q=dΓ(P_c)` is the orthogonal projection onto symmetric tensors built purely from `V_c`. Hence
\[
H_v=\bigoplus_{m\ge1}\bigoplus_{r=0}^{m-1}\operatorname{Sym}^r(V_c)\otimes\operatorname{Sym}^{m-r}(V_v),
\]
and because `L` preserves `V_c⊕V_v`, `T` (and `D_block`) preserves every summand. The eigenvalues in chaos degree `m` are sums of `m` single-particle eigenvalues with at least one taken from `L|_{V_v}`. At `eps=1`, the smallest coarse single-particle eigenvalue is `1/5` (constant mode, multiplicity `1`), the smallest fibre eigenvalue is `18/35` (multiplicity `4`), and all eigenvalues are positive. Therefore the minimum in chaos degree `m>=1` is
\[
\lambda_{\min}^{(\text{chaos }m)}=\frac{18}{35}+\frac{m-1}{5},
\]
so the global all-chaos fibre minimum is `18/35`, attained in chaos degree `1` with multiplicity `4` (`D01`-`D06`). In particular chaos degree `2` has minimum `18/35+1/5=5/7`, so the old witness also coincides with the chaos-2 minimum but is still above the global `18/35`.

## 5. Rational `eps` table (`PROVED`, exact)

The same exact calculation for rational `eps>0` (`C` checks; all fibre multiplicities sum to `240`, all eigenvalues positive) gives:

| `eps` | exact fibre minimum `lambda_min` | decimal | multiplicity | staggered eigenvalue `(4+eps)/(6+eps)` |
|---:|---:|---:|---:|---:|
| `1` | `18/35` | `0.514285714286` | `4` | `5/7` |
| `1/2` | `55/117` | `0.470085470085` | `4` | `9/13` |
| `1/4` | `189/425` | `0.444705882353` | `4` | `17/25` |
| `1/10` | `1071/2501` | `0.428228708516` | `4` | `41/61` |
| `1/100` | `100701/241001` | `0.417844739233` | `4` | `401/601` |

For every listed `eps`, the staggered mode value `(4+eps)/(6+eps)` is strictly larger than the true fibre minimum (`Ccmp_*` checks), and each fibre spectrum again has `14` distinct rational values.

## 6. Reproducibility, scope, credits

- `checks.py` is pure Python 3 standard library, deterministic, exact integer/`Fraction` arithmetic; run `python3 checks.py > checks.log`. `checks.log` records the complete first-chaos/fibre tables, exact rational identities, all `eps` rows, all-chaos minimum checks, and corruption traps, ending with `PASS=54 FAIL=0`.
- Key corruption/audit traps: diagonal-`G` substitution rejected (`B26`), accepting `5/7` as minimum rejected (`B25`), fibre dimension/removed coarse modes checked (`B12`-`B21`), trace and trace-square identities checked (`B23`-`B24`).
- Credits (read-only inputs, no external material copied): prior fibre-margin block dictionary and Gaussian small-torus testbed (`K=(8+eps)I-A`, `R=5/7` witness), prior product-Gaussian all-chaos spectrum conventions, and standard finite-group/Fourier algebra. All checks are self-contained in `checks.py`.
- **Scope line:** This is an exact finite-volume computation for the 4D positive local Gaussian model class only. It proves `lambda_min(D_block)=18/35` there (sharpening the prior `<=5/7` model-class obstruction) and certifies a 14-value rational spectrum; it is **not** a 4D SU(2) Wilson, Z2 gauge, continuum, or mass-gap theorem. Actual 4D SU(2) Wilson uniform fibre margin and non-Gaussian `beta_W>0` spectra remain `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
