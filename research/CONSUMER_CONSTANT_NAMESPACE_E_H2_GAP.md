# Consumer Constant Namespace and Scope Corrections for the Wilson E / Mass-Gap / (H2) Bridges

## Summary

The conditional consumer chains from transfer-trace bounds to the Wilson mass-gap criteria (`E`), from block-averaging hypotheses to a spectral gap through `(H2)`, and from v4 one-cube data to a gap use several numerically distinct thresholds that have been written with the same symbol `x_*`. Exact arithmetic shows that these constants differ by factors up to `77.77` and that substituting one for another invalidates the stated `Phi_*` root bound. We separate the constants, correct a superseded weighted-coherence lower bound, and give consumer-ready theorem cards for the `E`, mass-gap, and `(H2)` bridges with all conditional hypotheses and open inputs explicit. All actual four-dimensional SU(2) Wilson targets remain open.

## 1. Four distinct thresholds hidden behind `x_*`

Let
\[
\Phi_*(x)=2\sum_{i=0}^{3}2^{3-i}\log\!\left(1+(e^{3^i x}-1)^2\right).
\]
This function is strictly increasing with `Phi_*(0)=0`. High-precision interval arithmetic gives
\[
\Phi_*(0.00271157)=0.01459851999909886
< \frac{2}{137}=0.01459854014598540
< \Phi_*(0.00271158)=0.01459863079908663 .
\]
Hence the unique root of `Phi_*(x)=2/137` lies in `(0.00271157,0.00271158)`; numerically
\[
x_\Phi = 2.7115718\ldots\times 10^{-3}=22.213\,c,\qquad c=\frac{1}{8192}=1.220703125\times 10^{-4}.
\]
This `x_\Phi` is the threshold in the calibrated single-cubic equivalence `E \Leftrightarrow (B_*(x_\Phi))`.

A different number, `3.486\times 10^{-5}`, appears in an earlier coherence-to-gap consumer map as the one-box pressure target for all `\beta>1/3`, written there as `x_*`. It agrees with the external pressure-certificate value
\[
x_P=\log\!\frac{2}{1+e^{-1/14341}}=3.486446438407\ldots\times 10^{-5}.
\]
The three numbers satisfy
\[
x_P=3.486446\ldots\times 10^{-5}<c=1.220703125\times 10^{-4}<x_\Phi=2.7115718\ldots\times 10^{-3},
\]
with `x_\Phi/x_P=77.7747`. Moreover `\Phi_*(x_P)=2.274845\times 10^{-6}`, far below `2/137`; substituting `x_P` for the root `x_\Phi` therefore fails. If the stronger pressure threshold `x_P` is used, the forward dilation from `E` requires the `j=12` threshold (`\delta_{12}=3.0542\times10^{-7}<x_P<\delta_{11}=6.686121\times10^{-5}`), not the calibrated `j=10` step (`\delta_{10}=9.892663\times10^{-4}`).

Two further thresholds previously flagged in terminal-landing and trace-branch analyses are also distinct: `x_M=1.2204796621\times10^{-4}` and `x_{FT}=4.86854994\times10^{-4}`.

**Consumer rule.** Reserve `x_\Phi` for the `\Phi_*` root and the `B_*` equivalence; call the pressure target `x_P`; keep `c=1/8192`, `x_M`, and `x_{FT}` separate.

## 2. Stale weighted-coherence lower bound

In the product-Gaussian coherence testbed the corrected four-star full-Gram values at `n'=4` are
\[
R_{\mathrm{coh}}=\frac{1044495}{16399},\qquad
R_w=\frac{1044495}{1572608}=0.664180<\frac23,
\]
whereas an older numerator `1048591` gave `0.666785>2/3` and is wrong. The eight-edge star has `R_{\mathrm{coh}}=n'^3` and
\[
R_w(n')=\frac{2n'}{n'+8}\longrightarrow 2,\qquad R_w(8)=1,\quad R_w(10)=\frac{10}{9}>1.
\]
Thus the sharp weighted constant in this testbed satisfies `K_W\ge 2` and its exact value is open in `[2,\infty)`; the older statement `K_W\ge1` from the four-star configuration is superseded. The Wilson `V_2` quotient
\[
q_2(n')=\frac{2n'^2-2n'+1}{128(n'+1)(n'+3)}<\frac1{64},\qquad q_2(4)=\frac5{896},\qquad q_2(n')\to\frac1{64},
\]
is a separate forced lower-bound quotient, not the testbed constant `K_W`.

## 3. Corrected consumer cards

### 3.1 `E` to mass gap

Assume admissible `\ell_0` and Smith's defect bound `E`: `D_N(h;\ell_0)\le 2/137` for all `N\ge K`, together with the quoted existence/Wightman package. With `C_*=1708/25` and `q=C_*\sup D_N`,
\[
q\le \frac{1708}{25}\cdot\frac{2}{137}=\frac{3416}{3425}<1,
\]
and the continuum Hamiltonian satisfies `\ker H=\mathbb C\Omega` and `\operatorname{spec}H\subset\{0\}\cup[m_{\ell_0},\infty)` with
\[
m_{\ell_0}\ge \ell_0^{-1}\log\frac{3425}{3416}
=0.002631195787865\ldots/\ell_0 .
\]
A sharper seed discharge uses `C_{\rm new}=426149/6250` and `q_{\rm new}=426149/428125`:
\[
1-q_{\rm new}=\frac{1976}{428125}=0.004615474\ldots>\frac{23}{5000}>\frac{9}{3416},\qquad
\log(1/q_{\rm new})=0.004626159\ldots>\frac{23}{5000},
\]
giving the improved derived rate `m_{\ell_0}\ge \ell_0^{-1}\log(1/Q)>\frac{23}{5000\ell_0}`. The implication `E_{\rm SEED}\Rightarrow E_{\rm HYP}` is one-way under the quoted framework, not an equivalence.

For the tuned-box map, `\Phi_*(c)=2.794252352322\ldots\times10^{-5}<2/137`, while the older volume-elongation bound gives `\Phi_{\rm vol}(c)=2.301490971685\ldots\times10^{-4}<2/137` and is `8.2365` times weaker than `\Phi_*`. The linear map fails at the same box: `512c=1/16>2/137`. At the standard threshold `c`, `\delta_{11}^{\max}=6.686121\times10^{-5}<c<\delta_{10}^{\max}=9.892663\times10^{-4}`, so `E\Rightarrow B_*(c)` uses `j=11`; there is no same-box equivalence.

### 3.2 `(H2)` to mass gap

Assume diagonal `(H2)` with constants `(C_A,\Gamma)`, the quoted coarse `BP(n_0,1/2)` input, Corollary 102, a nontrivial diagonal Def.-44 continuum limit, and observable regularity. Then `BP(n_k,\varpi)` holds with
\[
\varpi=\frac{\min(1/2,1/C_A)}{\Gamma}\le\frac12,
\]
with equality if and only if `C_A\le2` and `\Gamma=1`. The literal and improved gap constants are
\[
m_*=\frac{16\varpi}{625e^2\ell}\le\frac{8}{625e^2\ell}
=0.001732291625\ldots/\ell,
\]
\[
m_*^{\rm imp}=\frac{\varpi}{16e^2\ell}\le\frac{1}{32e^2\ell}
=0.004229227601\ldots/\ell,\qquad \frac{m_*^{\rm imp}}{m_*}=\frac{625}{256}=2.44140625.
\]
At matched `\ell`, `m_*^{\rm imp, max} > (8/5)\log(3425/3416)`. The two constants belong to different routes and must be labelled accordingly. This gives no cross-branch arrow from `(H2)` to `E`, existence, or a Wilson theorem; those inputs remain open.

### 3.3 One-cube route

Under the v4 positive-torus tuning and the one-cube datum `(M^\circ)` at `T_0\le N t_0`, the short core gives
\[
\Delta=t_0^{-1}\log\frac{63}{32}=0.6773988236\ldots/t_0>0.
\]
The numerical inequality `1/4097<2/137` (ratio `8194/137`) is not a strength comparison: the two constants sit on different observables.

## 4. Scope and open inputs

All positive algebra and arithmetic above is exact and reproducible (40 independent rational/high-precision checks, no failures). Nothing here proves an actual four-dimensional SU(2) Wilson theorem. The following inputs are open: the Smith defect bound `E`, the diagonal block-averaging hypothesis `(H2)`, `(H1)` on all tori, `BP_loc`, the pressure/hydrodynamic hypotheses `(P)`, `(M^\circ)`, `(W)`, `E_{\rm HYP}`, `E_{\rm SEED}`, `FB`, `RB`, the diagonal continuum limit and its nontriviality, observable regularity, constructive existence inputs, the continuum mass gap, and the Clay problem. Finite-group, constrained pure-link, product-Gaussian, and model-class results in the audited chains are separators or testbeds only and are not promoted to Wilson statements.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
