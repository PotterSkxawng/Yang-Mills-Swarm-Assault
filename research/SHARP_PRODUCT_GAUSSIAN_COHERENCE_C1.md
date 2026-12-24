# Sharp Product-Gaussian Coherence `R_coh <= n'^3`: A Capacity/Variance Proof and the Exact Value `C_*=1`

**Scope:** product-Gaussian straight-path testbed in 4D. All statements here are exact theorems for that testbed (plus an abstract finite-dimensional lemma). Nothing here proves the corresponding all-`g` estimate for actual 4D SU(2) Wilson lattice gauge theory; that remains open.

## Result

Let `R_coh(g)=||\sum_x w_x(g)||^2/\sum_x||w_x(g)||^2` be the coarse-block coherence of a mean-zero coarse observable `g` in the product-Gaussian straight-path testbed on a no-wrap legal 4D torus with block side `n'`. Then for every mean-zero coarse `g` in `L^2` and all chaos degrees,
\[
R_{\rm coh}(g)\le n'^3.
\]
The constant is sharp: collinear adjacent coarse paths with `g=c_e c_f=\mathrm{He}_1(c_e)\mathrm{He}_1(c_f)` give `R_coh=n'^3` exactly, and a single coarse path with `g=\mathrm{He}_m(c_e)` gives
\[
\frac{R_{\rm coh}}{n'^3}=2\,\frac{2^{m-1}-1}{2^m-1}\nearrow 1\qquad(m\to\infty).
\]
Hence the sharp constant is `C_*=1`. This closes the gap left by the earlier sign-Gram proof of `C=1`: that proof assumed `⟨W_{A,\sigma},W_{A',\sigma'}⟩=0` for `A\ne A'`, which is false (for `A=\{e\}`, `A'=\{e,f\}`, `\alpha=(1,1)` the inner products are `\pm 1/8`). The new proof does not use `A`-orthogonality; it handles all cross-`A` couplings at once.

## Exact Gram formula

For a coarse Hermite monomial `He_\alpha(c)=\prod_{e\in S}\mathrm{He}_{\alpha_e}(c_e)` (`\alpha_e\ge1`), put `p_e=2^{-\alpha_e}`. For a cube anchor `x`, if a cube contains both endpoints of some `e\in S` or cuts none, then `w_x=0`; otherwise only the cut set `A=C(x)\cap S` and cut signs `\sigma` matter, and
\[
\langle W_{A,\sigma},W_{A',\sigma'}\rangle
=\alpha!\,G((A,\sigma),(A',\sigma')),\qquad
G(s,t)=p_{A\cup A'}\,\mathbf 1_{\sigma=\sigma'\ \mathrm{on}\ A\cap A'}-p_Ap_{A'}.
\]
The diagonal is `G(s,s)=a_s(1-a_s)` with `a_s=p_A`. For fixed `e` and sign `\sigma_e`, the number of cube anchors cutting `e` with that sign is exactly `n'^3`; restricting to anchors that cut other support edges and contain no support edge both-inside only lowers this count. Thus the state multiplicities `N(A,\sigma)` obey the literal capacities
\[
\sum_{A,\sigma:\,e\in A,\ \sigma_e=\tau}N(A,\sigma)\le n'^3\qquad(e\in S,\ \tau=\pm1).
\]

## Capacity/Variance Lemma

Let `k\ge1`, `p_1,\dots,p_k\in(0,1/2]`. Let `\mathcal S_k` be all nonempty signed subsets `s=(A,\sigma)` with `\emptyset\ne A\subseteq\{1,\dots,k\}`. Put `a_s=\prod_{e\in A}p_e` and
\[
G(s,t)=p_{A\cup A'}\,\mathbf 1_{\sigma=\sigma'\ \mathrm{on}\ A\cap A'}-a_sa_t.
\]
Suppose `x_s\ge0` and, for every `e\in\{1,\dots,k\}`, `\tau\in\{\pm1\}`,
\[
\sum_{s:\,e\in A,\ \sigma_e=\tau}x_s\le1.
\]
Then
\[
\sum_{s,t}x_sx_tG(s,t)\le\sum_s x_sG(s,s)=\sum_s x_s\,a_s(1-a_s).
\]

### Proof

Let `\mu=\bigotimes_{e=1}^k\mu_e` on `\{0,+,-\}^k`, where `\mu_e(\sigma)=p_e` for `\sigma=\pm1` and `\mu_e(0)=1-2p_e\ge0`. For `s=(A,\sigma)`, let `E_s=\{\omega:\omega_e=\sigma_e\ \forall e\in A\}` and `f_s=1_{E_s}`. Then `\mu(E_s)=a_s` and `\mu(E_s\cap E_t)=p_{A\cup A'}\mathbf 1_{\sigma=\sigma'\text{ on }A\cap A'}` (empty intersection on sign conflict), so `G(s,t)=\mathrm{Cov}_\mu(f_s,f_t)`. With `F=\sum_s x_s f_s`, the claim is
\[
\operatorname{Var}_\mu(F)\le\sum_s x_s\operatorname{Var}_\mu(f_s).
\]

**Base `k=1`.** Only two states `+, -` occur, with coefficients `x_\pm\le1`. For `p=p_1`,
\[
\sum_{s,t}x_sx_tG(s,t)=p(1-p)(x_+^2+x_-^2)-2p^2x_+x_-\le p(1-p)(x_++x_-)=\sum_s x_sG(s,s).
\]

**Induction `k-1\to k`.** Write `p=p_k`, `q_0=1-2p`. For `\ell\in\{0,+,-\}` and signed subsets `t` of `[k-1]`, allowing the empty prefix `t=\emptyset` with `1_{E_\emptyset}=1`, let `x^\ell_t=x_{(t,\ell)}` and `g_\ell=\sum_t x^\ell_t f_t` (with `x^0_\emptyset=0`). With `\omega'=\omega|_{[k-1]}` and `Y=\omega_k`,
\[
F(\omega',Y)=g_0(\omega')+\mathbf 1_{Y=+}g_+(\omega')+\mathbf 1_{Y=-}g_-(\omega').
\]
Conditioned on `Y`, `F` equals `g_0`, `g_0+g_+`, `g_0+g_-` with probabilities `q_0,p,p`. The coefficient families `x^0`, `x^0+x^+`, `x^0+x^-` on prefixes are nonnegative sub-sums of the original capacities, so the induction hypothesis on `k-1` coordinates gives
\[
\mathbb E_Y\!\left[\operatorname{Var}_{\mu'}(F\mid Y)\right]\le V_0+p(V_++V_-),
\]
where `V_0=\sum_{t\ne\emptyset}x^0_t a_t(1-a_t)` and `V_\pm=\sum_{t\ne\emptyset}x^\pm_t a_t(1-a_t)`, `a_t=\mu'(E_t)` (`a_\emptyset=1`).

For the variance of the conditional means, put `u=\mathbb E_{\mu'}g_+=\sum_t x^+_t a_t` and `v=\mathbb E_{\mu'}g_-=\sum_t x^-_t a_t`. Then
\[
\operatorname{Var}_Y(\mathbb E[F\mid Y])=p(1-p)(u^2+v^2)-2p^2uv\le p(1-p)(u^2+v^2).
\]
The literal capacity at `(k,+)` says `\sum_t x^+_t\le1`; Cauchy-Schwarz gives
\[
u^2=\Big(\sum_t x^+_t a_t\Big)^2\le\Big(\sum_t x^+_t\Big)\Big(\sum_t x^+_t a_t^2\Big)\le\sum_t x^+_t a_t^2=:A_+,
\]
and likewise `v^2\le A_-:= \sum_t x^-_t a_t^2`. Hence
\[
\operatorname{Var}_\mu(F)\le V_0+p(V_++V_-)+p(1-p)(A_++A_-).
\]
For a type-`\pm` state on prefix `t`, its diagonal entry on `k` coordinates is `p a_t(1-p a_t)=p a_t(1-a_t)+p(1-p)a_t^2` (for `t=\emptyset` this is `p(1-p)`); summing over all states and adding the type-`0` contributions gives
\[
\sum_s x_sG(s,s)=V_0+p(V_++V_-)+p(1-p)(A_++A_-).
\]
Therefore `\operatorname{Var}_\mu(F)\le\sum_s x_sG(s,s)`, completing the induction. `\square`

## From the lemma to the sharp coherence theorem

For a fixed Hermite multi-index `\alpha`, let `N_s` be the number of cube anchors in state `s=(A,\sigma)`. Then
\[
\left\|\sum_x w_x(\mathrm{He}_\alpha)\right\|^2=\alpha!\sum_{s,t}N_sN_tG(s,t),\qquad
\sum_x\|w_x(\mathrm{He}_\alpha)\|^2=\alpha!\sum_s N_sG(s,s).
\]
Put `x_s=N_s/n'^3`. The cut-sign conservation law gives the lemma's capacities, so
\[
\alpha!\sum_{s,t}N_sN_tG(s,t)=n'^6\alpha!\sum_{s,t}x_sx_tG(s,t)\le n'^6\alpha!\sum_s x_sG(s,s)=n'^3\Big(\alpha!\sum_sN_sG(s,s)\Big).
\]
Thus `R_coh(\mathrm{He}_\alpha)\le n'^3`. Distinct multi-indices `\alpha` are orthogonal in the fine `L^2` space, so both quadratic forms split over `\alpha` with nonnegative weights `|c_\alpha|^2`; hence every finite Hermite superposition and, by density/continuity, every mean-zero coarse `g\in L^2` satisfies `R_coh(g)\le n'^3`.

Sharpness: take two coarse straight paths collinear and separated by one coarse step along their direction, `g=\mathrm{He}_1(c_e)\mathrm{He}_1(c_f)`. One cut face of each path has the other path inside its cube and contributes zero; the remaining two cut faces each supply `n'^3` anchors with orthogonal residual monomials, giving numerator `n'^6/2` and denominator `n'^3/2`, so `R_coh=n'^3` exactly for every `n'\ge4` (checked for `\alpha=(1,1),(2,1),(2,2),(3,2)`, `n'=4,6,8`). Single-edge `He_m` gives `R_coh/n'^3=2(2^{m-1}-1)/(2^m-1)\to1^-`. Therefore `C_*=1`.

## Certified arithmetic

A pure Python 3 stdlib exact-`Fraction` checker (`76 PASS / 0 FAIL`) verifies: cross-`A` inner products `\pm1/8`; the capacity lemma on rational feasible vectors for `k=1..4`; exact occurrence variances `Q=\mathrm{Var}(F)` and `\mathrm{Var}(F)\le D`; the induction decomposition above; `u^2\le A_+`; single-edge values `R/n'^3=2/3,6/7,14/15` (`m=2,3,4`); collinear pairs `R=n'^3`; aligned transverse pairs `R/n'^3=1/11,4/21,9/34` at `n'=4,6,8`; cut-sign capacities; a fractional vertex `R=5/6`; and random multi-edge geometries with exact `R\le n'^3`.

## Status labels and scope

- `PROVED`: abstract capacity/variance lemma; product-Gaussian straight-path all-`g` coherence `R_coh(g)\le n'^3`; sharpness `C_*=1`.
- `COUNTEREXAMPLE` (proof-step audit): cross-`A` seam orthogonality `⟨W_{A,\sigma},W_{A',\sigma'}⟩=0` for `A\ne A'` is false; the old sign-Gram proof does not establish the theorem.
- `OPEN`: actual 4D SU(2) Wilson all-`g`/all-order coherence `R_coh\le C n'^3`, seam/common-mode elimination, uniform fibre margin `\alpha_D`, and the mass gap. No actual-Wilson or Clay claim is made.

**Consumer note (`PROVED-CONDITIONAL`).** In the product-Gaussian testbed the constant is `C=1`; combined with a uniform fibre margin `\alpha_D=O(1)`, any uniform proof of `R_coh\le C n'^3` yields `\kappa\le C\alpha_D/n'`. Actual-Wilson `\alpha_D` and `R_coh` remain open.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
