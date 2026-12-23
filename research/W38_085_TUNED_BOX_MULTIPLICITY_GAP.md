# Tuned-box multiplicity gap: exact criterion, uniform-gap obstruction, and certified benchmarks

**Theme:** principal box / transfer traces. **Status labels:** `PROVED`, `NUMERICAL`, `QUOTE`, `COUNTEREXAMPLE` (model classes only), `OPEN` (actual 4D SU(2) Wilson). All actual 4D SU(2) Wilson targets remain open; nothing here proves or refutes the Clay problem.

## 0. Summary

1. On a principal box (spatial side \(2s\), Euclidean time \(s\)), let \(0=E_0(s)<E_1(s)\le E_2(s)\le\cdots\) be the renormalized excited transfer energies, \(\theta(s)=\sum_{j\ge1}e^{-sE_j(s)}\), \(\delta=e^{1/8192}-1\), \(a_*=\log(1/\delta)=9.010852311502\ldots\). Define
   \[
   d_B(s):=-\log\theta(s),\qquad d_{\rm edge}(s):=sE_1(s),\qquad
   M_{\rm eff}(s):=\sum_{j\ge1}e^{-s(E_j(s)-E_1(s))}\in[1,\infty],\qquad \rho_j(s):=e^{-s(E_j(s)-E_1(s))}.
   \]
   Then identically (`PROVED`)
   \[
   d_B(s)=d_{\rm edge}(s)-\log M_{\rm eff}(s),\qquad
   B^\circ(s)\iff d_{\rm edge}(s)\ge a_*+\log M_{\rm eff}(s),
   \]
   and the tuned-box criterion is \((B_{\rm tun})\iff\exists s>0:\ d_B(s)\ge a_*\). The deficit \(\log M_{\rm eff}\) is the **tuned-box multiplicity gap**; the edge-only criterion \(d_{\rm edge}(s)\ge a_*+\varepsilon\) is exact iff \(M_{\rm eff}(s)\le e^\varepsilon\).

2. **Uniform-gap obstruction (`PROVED` algebra, abstract continuum-box class, not actual SU(2)).** For any \(m>0\), take \(R(s)=\lceil e^{ms}\rceil\) degenerate excited states at energy \(m\) for each \(s>0\). Then \(E_1(s)=m>0\) and \(d_{\rm edge}(s)=sm\to\infty\), yet \(M_{\rm eff}(s)\ge e^{ms}\) and \(d_B(s)=sm-\log M_{\rm eff}(s)\le0<a_*\) for every \(s>0\). Thus both \(B^\circ\) and \((B_{\rm tun})\) fail despite a uniform mass gap and diverging edge degree: no gap-only/edge-only argument can suffice; uniform multiplicity/tail control is logically necessary. For \(M\) degenerate excited states at the gap the exact threshold shifts to \(sE_1\ge a_*+\log M\) (e.g. \(M=2:9.703999492\), \(M=8:11.090293853\)).

3. **Certified free massive bosonic gas benchmark (`NUMERICAL` with explicit tail bounds).** For \(g\) species of free massive bosons on \((2s)^3\times s\), \(X_g(\mu)=-g\sum_{n\in\mathbb Z^3}\log(1-e^{-\sqrt{\mu^2+\pi^2|n|^2}})\), \(\mu=ms=\tau m_{\rm phys}\). For \(g=1\), the exact threshold is
   \[
   \mu_*=ms=12.237453098658\ldots,\quad d_{\rm edge}=\mu_*,\quad d_B=a_*,\quad
   \log M_{\rm eff}=3.226600787\ldots,\quad M_{\rm eff}=25.193872\ldots,
   \]
   split as one-particle \(M_{1p}=25.192314159\) plus multi-particle \(M_{\ge2}=0.001557761\). The naive edge threshold \(a_*=9.0108523\) understates the required \(\tau m_{\rm phys}\) by \(3.22660\) (factor \(1.35809\)). Momentum-shell transfer ratios at the threshold: \(|n|^2=0,1,2,3,4,5,6\) have degeneracies \(1,6,12,8,6,24,24\) and \(\rho_k=1,0.6724549,0.4576956,0.3149838,0.2189811,0.1536707,0.1087785\). Species thresholds \(\mu_*(g)\) and \(M_{\rm eff}\): \(g=2:13.014485,54.797\); \(g=3:13.466696,86.129\); \(g=4:13.786589,118.598\); \(g=7:14.406749,220.500\); \(g=8:14.554336,255.567\). Summation brackets have width \(1.8\times10^{-15}\) with explicit lattice tail \(<1.2\times10^{-20}\).

4. **Adaptive-truncation bridge (`PROVED` Hilbert-Schmidt identity + `NUMERICAL`).** For the single-plaquette SU(2) Wilson density, \(q(\theta;\beta)=\sum_{n\ge0}(n+1)r_n(\beta)\chi_n(\theta)\), \(r_n=I_{n+1}(\beta)/I_1(\beta)\). The central convolution operator on \(L^2(\mathrm{SU}(2),dg)\) has eigenvalue \(r_n\) on the spin-\(n/2\) block with multiplicity \((n+1)^2\); the gauge-invariant class-function block has multiplicity \(1\). The additive truncation constant
   \[
   \eta_N(\beta)=\Bigl(\sum_{n>N}(n+1)^2r_n(\beta)^2\Bigr)^{1/2}
   \]
   is exactly \(\|K_\beta-K_{\beta,N}\|_{\rm HS}\). Using the certified positivity degrees \(N_{\rm pos}(10,20,50,100)=(22,44,112,224)\) and independent Bessel evaluation: \(\eta_{N_{\rm pos}}=(2.352\times10^{-9},1.616\times10^{-17},7.442\times10^{-44},3.331\times10^{-87})\), reproducing the prior certified values to rounding. The smallest time powers \(T_B\) with \(B^\circ\) for the full block are \((66,136,344,690)\) with \(d_{\rm edge}=(10.402070,10.457621,10.423683,10.401875)\), \(\log M_{\rm eff}=1.386294\ldots=\log4\) exactly (the four-dimensional spin-1/2 block), and truncation tail \(\log_{10}\le(-658,-2508,-15543,-61296)\); the class-function block has \(T_B=(58,118,298,598)\) and \(M_{\rm eff}=1\). This is a one-plaquette/0+1D model, not the 4D Wilson transfer operator.

5. **Zero-free strip on the principal box (`QUOTE` + arithmetic).** The torus \((2T)^3\times T\) has \(P=48T^4\) plaquettes; positivity gives the zero-free strip \(|\operatorname{Im}\beta|<\pi/(2P)=\pi/(96T^4)\), whose width is \(\Theta(N^{-4})\to0\) along tuned boxes \(T\sim Ns\). Thus no uniform fixed-width zero-free strip exists for tuned Wilson, and strip width is logically independent of \(B^\circ\); zero-free data cannot replace the multiplicity/tail input.

## 1. Proof of the exact identity

With \(\rho_j=e^{-s(E_j-E_1)}\in(0,1]\), \(\theta=\sum_{j\ge1}e^{-sE_j}=e^{-sE_1}\sum_{j\ge1}\rho_j=e^{-d_{\rm edge}}M_{\rm eff}\). Taking \(-\log\) gives \(d_B=d_{\rm edge}-\log M_{\rm eff}\). Since \(X(s)=\log(1+\theta(s))\le c=1/8192\iff\theta(s)\le e^c-1=e^{-a_*}\iff d_B(s)\ge a_*\), the criterion follows. The bound is sharp: \(M_{\rm eff}=1\) exactly at a single excited state, and \(M_{\rm eff}=M\) at an \(M\)-fold degenerate excited level. The random-spectrum identity checks to \(4.4\times10^{-16}\) over 500 deterministic spectra.

## 2. Obstruction theorem proof

For \(R(s)=\lceil e^{ms}\rceil\) states at \(E_j(s)=m\), \(\theta(s)\ge R(s)e^{-ms}\ge1\), so \(d_B(s)=-\log\theta(s)\le0<a_*\), while \(d_{\rm edge}(s)=sm\to\infty\) and the mass gap is uniformly \(m>0\). The same spectra are realized at each finite \(s\) by strictly positive Markov kernels via the standard rank-one positive construction with exact eigenvalues \(\{1,b_1,\ldots,b_R\}\), \(b_j=e^{-sm}\), so positivity/Perron-Frobenius does not repair the gap-only criterion. This is an obstruction in the abstract continuum-box/model class; it does not construct a 4D SU(2) Wilson counterexample.

## 3. Relation to known criteria and open inputs

- Sharp density form: if \(N_s(m+E):=\#\{j:E_j(s)\le m+E\}\le Ae^{\gamma E}\) with \(0\le\gamma<s\), then \(\theta(s)\le A s(s-\gamma)^{-1}e^{-sm}\), so \(d_B(s)\ge sm-\log[A/(1-\gamma/s)]\); this is consistent with \(d_B=d_{\rm edge}-\log M_{\rm eff}\).
- Sharp split principal-box certificate: with neutral gap \(g=sE_{0,1}\), flux splitting \(d=s\min_{e\ne0}E_{e,j}\), short-time traces \(\Theta=z(s;s/k)\), \(\Phi=\varphi(s;s/k)\), convex extremal \(A^*(\Theta,u,k)=\lfloor\Theta/u\rfloor u^k+(\Theta-\lfloor\Theta/u\rfloor u)^k\), the condition \(A^*(\Theta,e^{-g/k},k)+\Phi e^{-(1-1/k)d}\le\delta\) is sufficient; flux-sector thresholds shift by \(\log M_{\rm flux}\) (for 8 SU(2) centre sectors worst case \(a_*+\log8=11.090293853\)).
- Minimal missing 4D SU(2) input: a cutoff-uniform bound on \(M_{\rm eff}(s)\) or on the thermal/flux trace at one principal box, uniformly along the asymptotic-freedom tuning \(\beta_N\sim c_1\log N\), \(c_1=11/(3\pi^2)\). Equivalently a short-time trace bound \(\theta(s;s/k)\le\delta^{1/k}\) or the split \((g,d,\Theta,\Phi)\) bound. All are `OPEN` for actual Wilson along the tuning; no external theorem supplies them.

## 4. External/context summary

Official status remains open (Clay "Unsolved"; KITP statements validate existence-form results only). External 3D results (Goldstein-Guevara `marikgoldstein/qed3-mass-gap`, Apache-2.0, 3D abelian Higgs / scalar QED3; Hexagon 2611.00321v2/2611.00369v2 CC-BY-4.0; Francescato 3D SU(2) Wilson Hexagon 2612.00919v3/2612.03348v2 CC-BY-4.0, unrefereed, 3D) and formalization packages (an external public claim `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6`, Apache-2.0, existence only no mass gap; Alpöge-Sussman no licence, cite only; Shoal issues #8/#11 no gap; humanise-yang-mills CC-BY-4.0) supply methodology but no 4D weak-coupling tuned-box input. Strong-coupling 2D/3D and fixed-spacing leads (Piazza-Shen 2610.35286; Shen 2611.39042; Nissim 2510.22788; Misumi 2612.00849; Zenodo 25530047 finite-β SU(3) plaquette; CC-BY-4.0 fixed-spacing strong-coupling notes) are not 4D continuum crossover estimates.

## 5. Labels

`PROVED`: tuned-box multiplicity identity and thresholds; exponential-multiplicity obstruction and degeneracy shifts; Hilbert-Schmidt identity for adaptive truncation; \(P=48T^4\) strip arithmetic. `NUMERICAL` with explicit tail bounds: free-gas thresholds and shell decomposition; single-plaquette \(T_B,\eta_N\), transfer ratios and truncation tails. `QUOTE`: principal-box dictionary, finite-torus positivity strip, adaptive positivity degrees \(N_{\rm pos}\), flux/twist sector algebra. `COUNTEREXAMPLE`: model-class spectra/Markov kernels and deconfined finite-gauge rows only. `OPEN`: actual 4D SU(2) Wilson tuned-box trace, principal spectral limit, mass gap, Clay problem.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
