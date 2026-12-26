# Coherence, fibre-margin and SDPI bridge lemmas: exact finite-group, Gaussian and character audits

## Summary

Exact finite-dimensional block algebra and finite-group/Gaussian/character testbeds settle three bridge questions in the block-spin/SDPI chain. (1) The separate SDPI margin `alpha_SDPI<=u-m` is **not** an independent input when the fibre margin `alpha_D<=a0` and weighted coherence `W<=K_W` hold: one has the exact upper bound `alpha_SDPI<=a0/(1-a0K_W/n'^2)`, which implies the SDPI margin on every rung with `n'^2>=a0K_W(1+a0/m)` for `u=max(1,a0)+2m`. An exact rational boundary block shows the threshold cannot be dropped. (2) The `n'`-link character response parameter `beta_{n'}=max_rho |c_rho|/d_rho^{(n'+1)/2}` is not the operator norm for `n'>1`; the exact D8 2D-character computation gives chain-mode norm squared `1/8` versus coherent-product-mode norm squared `1/4=(1/2)^2`, a ratio `d^{n'-1}` in general. The valid uniform operator norm is `Lambda=max_rho |c_rho|/d_rho`, independent of `n'`. (3) The sharp product-Gaussian weighted coherence constant `K_W^*=2` and the anti-correlated fair-half-bit counterexample `R_coh=(3/2)n'^3>n'^3` are confirmed exactly. All results are finite block algebra, finite-group computations, or product-Gaussian/constrained layered testbeds; actual 4D SU(2) Wilson coherence, fibre margin, SDPI Gram bounds, mass gap and Clay remain open.

## 1. SDPI margin follows from fibre margin plus weighted coherence

Let `T=[[A,C],[C*,D]]>0` on `H_c⊕H_v`, with `A,D>0`, and put
\[
B=C^*A^{-1}C\ge0,\quad \kappa=\lambda_{\max}(D^{-1}B),\quad
\alpha_D=\frac1{\lambda_{\min}(D)},\quad S_V=D-B,\quad
\alpha_{\mathrm{SDPI}}=\frac1{\lambda_{\min}(S_V)}.
\]
Since `D^{-1/2}BD^{-1/2}<=kappa I`, we have `B<=kappa D`, hence `D>=S_V>=(1-kappa)D` and
\[
\alpha_D\le\alpha_{\mathrm{SDPI}}\le\frac{\alpha_D}{1-\kappa}. \tag{1}
\]
If `alpha_D<=a0`, `W<=K_W` and the transport inequality `kappa<=alpha_D W/n'^2` holds, then with `q:=a0K_W/n'^2<1`,
\[
\alpha_{\mathrm{SDPI}}\le\frac{a_0}{1-q}
=a_0+\frac{a_0^2K_W}{n'^2-a_0K_W}. \tag{2}
\]
For any `m>0`, set `u:=max(1,a0)+2m`. The condition `n'^2>=a0K_W(1+a0/m)` is equivalent to `q<=m/(a0+m)`, so `a0/(1-q)<=a0+m<=u-m`. Thus the separate SDPI-margin hypothesis `alpha_SDPI<=u-m` follows from the fibre margin plus weighted coherence on all sufficiently large rungs of a dyadic tower. The bound (1) is exact: the scalar family `T_c=[[1,c],[c,1]]` has `alpha_D=1`, `kappa=c^2`, `alpha_SDPI=1/(1-c^2)`, which is unbounded, so fibre margin *alone* gives no upper bound on `alpha_SDPI`.

The threshold is necessary for this derivation. With `n'=2`, `a0=K_W=1`, `m=1/10`, the rational block `T=[[1,1/2],[1/2,1]]` has
\[
W=\frac{n'^2C^2}{A}=1,\quad \alpha_D=1,\quad \kappa=\frac14,\quad S_V=\frac34,\quad \alpha_{\mathrm{SDPI}}=\frac43>\frac{11}{10}=u-m,
\]
while `n'^2=4<1\cdot(1+10)=11`. Conversely, the tight rational block `T=[[4,1/8],[1/8,4]]` at `n'=16`, `a0=1/4`, `K_W=1`, `m=1/10` has `W=1`, `alpha_D=1/4`, `kappa=1/1024`, `alpha_SDPI=256/1023=alpha_D/(1-kappa)`, satisfying the threshold and the derived margin.

## 2. Character response testbed: exact D8 counterexample

Take `D_8={r^k s^t}` with `(t1,k1)(t2,k2)=(t1+t2 mod 2, k1+(-1)^{t1}k2 mod 4)`, the orthogonal 2D representation `rho(t,k)=R^kS^t` with `R=[[0,-1],[1,0]]`, `S=diag(1,-1)`, and `g=chi_2=tr rho` (mean `0`, variance `1`, `G_max=2`, Fourier coefficient `c_2=1`, dimension `d=2`). Let `R_g` be the `n'`-link response operator
\[
(R_g\phi)(D)=\mathbb E_{U_1,\ldots,U_{n'}}[\overline{\phi(U_1,\ldots,U_{n'})}\,g(U_1\cdots U_{n'}D)].
\]
For `n'=2`, the normalized chain modes `phi_k(U_1,U_2)=2rho_{0k}(U_1)rho_{k0}(U_2)` (`k=0,1`) satisfy, by exact averaging over `64` pairs:
- `||R_g phi_0||^2=||R_g phi_1||^2=1/8=beta_2^2` where `beta_2=1/2^{3/2}`;
- `R_g phi_0=R_g phi_1` identically;
- the normalized coherent product mode `(phi_0+phi_1)/sqrt(2)` has response norm squared `1/4=(1/2)^2=Lambda^2`.

In general all `d^{n'-1}` intermediate-index chain modes have the same image and add coherently, so the squared ratio is `Lambda^2/beta_{n'}^2=d^{n'-1}` (`2,4,8` at `d=2`, `n'=2,3,4`). The exact operator norm is therefore `||R_g||=Lambda(g)=max_rho |c_rho|/d_rho`, independent of `n'`, not `beta_{n'}=max |c_rho|/d_rho^{(n'+1)/2}`. For the SU(2) fundamental character (`d=2`, `|c|=1`, `Lambda=1/2`), at `n'=4` the claimed `beta^2=1/32` understates `Lambda^2=1/4` by a factor `8`; the justified uniform rate is `1-m^2Lambda^2` (e.g. `63/64` at legal `m=1/4`), not `1-m^2/32` (`511/512` at `m=1/4`, or `127/128` at the illegal combination `m=1/2`, `G_max=2` with `m G_max=1`). This kills the character response bound; it does not refute the global gauge-invariant `BP_loc(n',1-m^4)` inequality, which remains open. Finite/compact character values retained: `Lambda=1` for sign characters; `1/2` for D8/S3/Q8/2T faithful 2D and SU(2) fundamental; `1/3` for A4 3D and SU(2) adjoint; `1/4` for SU(2) spin-3/2; `1/2` for U(1) cos.

## 3. Gaussian coherence testbed and finite-group check

In the 4D straight-path product-Gaussian testbed, the 8-edge star has exact `N_I=n'^3(n'+4)`, `D=2n'^3`, denominator `n'^3(n'+8)`, numerator `2n'^6`, giving `R_coh=n'^3`, `L=2/(n'+8)`, and `W=2n'/(n'+8)`. At `n'=4,6,8,10,12`, `W=2/3,6/7,1,10/9,6/5`; for `n'>8`, `L>1/n'` and `W>1` (Lemma L and `K_W=1` fail). The upper bracket `W<=2n'/(n'+3)<2` matches the lower family, so `K_W^*=2`, not attained at finite `n'`. Corrected 4-star values (`R_coh=(n'^6-n'^3/4+15/256)/(n'^3+15/256)`, `R_w=(n'^6-n'^3/4+15/256)/(n'^6+2n'^5-n'^2/16)`) reproduce `1044495/16399` and `1044495/1572608` at `n'=4`. Independence is load-bearing: anti-correlated fair half-bits with `P(++)=P(--)=a` have `R_coh=2(1-2a)n'^3`; at `a=1/8` this is `(3/2)n'^3>n'^3`, refuting any `C=1` claim from marginals alone. The dense reflection-positive Gaussian witness gives `R_coh(16,1)=720/47`.

The exact rational 1D `Z2` block-map torus (`M=4`, `n'=2`) has `alpha_D=1`, `alpha_SDPI=1`, `W=1/7`, `kappa=1/49`, and bracket `1<=49/48`. With `a0=1`, `K_W=1/4` (`W=1/7<=1/4`), `m=1/10`, `n'=2`, the threshold `n'^2=4>=1/4*(1+10)=11/4` holds and the derived SDPI bound is `alpha_SDPI=1<=11/10`, realizing the redundancy theorem on a genuine finite-group block operator.

## 4. Certification and scope

All claims are certified by a deterministic pure standard-library exact-rational program (`126` checks, `0` failures): Gaussian star and 4-star weights, anti-correlated bits, the block-algebra witnesses and threshold counterexample, the `Z2` invariants, the full `D8` group/representation and response-norm computation, general ratio `d^{n'-1}`, and the SU(2) rate comparison.

Everything above is exact finite-dimensional block algebra, a finite-group computation, or a product-Gaussian/constrained layered testbed. None is a finite-`beta` 4D SU(2) Wilson theorem. Actual-Wilson uniform fibre margin, weighted coherence, all-`f` SDPI/Gram bounds, all-tori coarse bounds, `H2`, `BP_loc`, `E`, mass gap and the Clay problem remain open. The separate SDPI margin is conditionally redundant given the fibre margin and weighted coherence above the stated threshold; the character response parameter `beta_{n'}` is refuted; the Gaussian constant `K_W^*=2` is confined to its testbed.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
