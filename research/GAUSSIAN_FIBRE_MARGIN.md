# report - Uniform first-chaos Gaussian fibre margin, alias spectra, and a β-scaling erratum

**Focus:** C11/E4 computation and certification: \(D_{\rm block}\) spectra, fibre margin \(\alpha_D\), exact alias-block theorem, and consumer bridge to M2.

## Main result (PROVED, scalar Gaussian model class)

Let \(\phi\) be the centered scalar lattice Gaussian field on a 4D periodic torus of side \(M=2L\), with precision \(P=m^2I-\Delta\) (\(m^2\ge0\); for \(m^2=0\) restrict to mean-zero fields), block factor \(b=2\), straight-path/block-average coarse algebra, and fine cube side \(n'\) (any \(n'\mid M\)). On the first Wiener chaos, with \(D_{\rm block}=P_{\rm fibre}T P_{\rm fibre}|_{H_v}\), \(T=n'^{-4}\sum_x(I-P'_x)\), the uniform fibre margin holds:
\[
\lambda_{\min}(D_{\rm block})\ \ge\ \frac{\max(1/8,\,m^2)}{m^2+16}\ \ge\ \frac1{129},
\qquad
\alpha_D=\|D_{\rm block}^{-1}\|\le129,
\]
uniformly in torus side \(M\), coarse side \(L\), cube side \(n'\), and mass \(m^2\ge0\), including the massless limit.

### Proof chain
1. **Exact symbol.** \(T\) is Fourier-diagonal on first chaos with \(t(k)=q(k)/C(k)\), \(C(k)=1/A_f(k)\), \(A_f(k)=m^2+\sum_{i=1}^4 4\sin^2(k_i/2)\), and \(q(k)=n'^{-4}v_{\rm cube}(k)^*A_{\rm cube}^{-1}v_{\rm cube}(k)\), where \(A_{\rm cube}=m^2-\Delta^{\rm Dir}_{\rm cube}\) has Dirichlet eigenvalues \(m^2+\sum_i(2-2\cos(\pi j_i/(n'+1)))\). Verified against the direct \(C\)-metric projector on a 1D \(M=4,n'=2,m^2=1\) torus (exact rational spectrum \(\{1/2,9/8,9/8,5/4\}\)).
2. **Uniform \(q\).** Dirichlet cube eigenvalues are \(<4\) per axis, so \(\lambda_{\max}(A_{\rm cube})<m^2+16\) and \(q(k)\ge(m^2+16)^{-1}\).
3. **Alias compression.** For each coarse momentum \(K\), \(D_{\rm block}(K)\) is the compression of \(\operatorname{diag}(t(k_\nu))\) to \(\beta^\perp\subset\mathbb C^{16}\), \(\beta_\nu=w(k_\nu)/\sqrt{A_\nu}\), \(w(k)=\frac14\prod_i|\cos(k_i/2)|\). Writing \(A_\nu=m^2+E_\nu\), \(A_\nu\ge A_0\) for the unflipped alias and \(w_0\ge1/16\). If \(A_0\ge1/8\), \(\operatorname{diag}(A)\succeq A_0I\succeq\max(1/8,m^2)I\). If \(A_0<1/8\), then \(\sum_{\nu\ne0}\beta_\nu^2/\beta_0^2\le16A_0^2\le1/4\), so \(v_0^2\le1/4\) for \(v\perp\beta\), and \(\sum_\nu A_\nu|v_\nu|^2\ge(m^2+2)(1-v_0^2)\ge3/2\ge1/8\).
4. Consequently \(\lambda_{\min}(D_{\rm block})\ge\max(1/8,m^2)/(m^2+16)\ge1/129\) (minimum at \(m^2=1/8\)).

## Certified/quantitative spectra (NUMERICAL + exact theorem bound)

Pure-stdlib alias-block scan over all coarse momenta for \(n=1..4\), \(L=2n+4\), \(m^2\in\{0.01,0.1,1,10,100\}\): all finite-torus \(\lambda_{\min}(D_{\rm block})\) lie in \([0.418,0.993]\), far above \(1/129=0.007752\), increasing with \(n\) and \(m^2\). Representative rows:

| \(m^2\) | \(n\) | \(L\) | \(\lambda_{\min}(D_{\rm block})=\lambda_{\min}(S_V)\) | \(\max_K\kappa\) | \(n'^2\max_K\kappa\) |
|---:|---:|---:|---:|---:|---:|
| 0.01 | 2 | 8 | 0.627953 | 0.032810 | 0.5250 |
| 0.01 | 4 | 12 | 0.803491 | 0.009865 | 0.6314 |
| 0.1 | 2 | 8 | 0.636588 | 0.030456 | 0.4873 |
| 0.1 | 4 | 12 | 0.807064 | 0.009052 | 0.5794 |
| 1 | 4 | 12 | 0.841317 | 0.004763 | 0.3048 |
| 100 | 4 | 12 | 0.992776 | 0.0000059 | 0.000375 |

Thus this local scalar Gaussian family satisfies M2 at the \(1/n'^2\) scale with bounded \(n'^2\kappa\); no local counterexample is found. Reproducible pure-stdlib certificates (`verify.py`: 32 PASS / 0 FAIL) check the exact rational finite identities, theorem constants, scalar sandwich, S1/S2 witnesses, alias Parseval, and Dirichlet bound.

## Exact fibre-factor bridge

For every positive block \(T=\begin{pmatrix}A&C\\C^*&D\end{pmatrix}\),
\[
\frac{W}{\tau}\le\kappa\le\alpha_D W,\qquad
\kappa=\|A^{-1/2}CD^{-1}C^*A^{-1/2}\|,\quad
W=\|A^{-1/2}CC^*A^{-1/2}\|,
\]
with \(\tau=\|D\|\), \(\alpha_D=\|D^{-1}\|\). Hence \((W)_K\Rightarrow\mathrm{M2}_{\alpha_D K}\) and \(\mathrm{M2}_{K'}\Rightarrow(W)_{\tau K'}\); the Gaussian bound \(\alpha_D\le129\) gives uniform model-class conversion \((W)_K\Rightarrow\mathrm{M2}_{129K}\).

## Erratum (β-scaling inference)

The vMF variance series \(\operatorname{Var}(\cos\theta)=3/(2B^2)+O(B^{-3})\) is correct, but the inference \(\lambda_{\min}(D_{\rm block})\lesssim C\beta_W^{-2}\to0\) (hence "uniform-in-\(\beta\) lower bounds fail") omits the Rayleigh denominator. For any Gaussian measure, covariance scaling \(C\mapsto\lambda C\) is implemented by a unitary dilation commuting with all conditional expectations onto coordinate subsets and with the coarse algebra; therefore \(D_{\rm block}\) has **identical spectrum** for all \(\lambda>0\). Quadratic fluctuation variances cancel between numerator and vertical norm. The β-scaling failure claim is withdrawn; fixed-\(\beta\) actual 4D SU(2) Wilson fibre margin remains OPEN.

## Scope

All theorem statements are for scalar Gaussian first chaos or exact finite-dimensional algebra; no actual 4D SU(2) Wilson theorem, counterexample, or Clay claim is made.

**Labels:** PROVED (uniform Gaussian first-chaos theorem, symbol identity, exact rational finite checks, dilation erratum); NUMERICAL (finite-torus alias spectra and bounded \(n'^2\kappa\)); PROVED-CONDITIONAL (fibre-factor consumer conversions); ERRATUM (β-scaling inference); OPEN (actual Wilson \(\alpha_D\), (W), M2, mass gap).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
