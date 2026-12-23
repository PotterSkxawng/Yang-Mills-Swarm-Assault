# report - Corrected product-Gaussian sign Gram, fibre-support decomposition, and coherence transport to M2

**Labels:** exact algebra `PROVED`; full product-Gaussian `R_coh <= n'^3` `PROOF SKETCH WITH GAPS` (one explicit parallel even-first-chaos inequality remains); exhaustive finite checks `NUMERICAL`/exact certified; actual 4D SU(2) Wilson `OPEN`. No a Clay-level result/a breakthrough claim.

## 1. Result summary

1. **Cross-seam orthogonality is false; exact sign Gram derived.** For the 4D straight-path product-Gaussian model with coarse edge variables `(c_e,d_e)` iid standard normal and multi-index `alpha` (`S=supp alpha`, `w_e=2^{-alpha_e}`, `w_A=prod_{e in A} w_e`), for cut sets `A,B` and outside-half signs `sigma,tau`,
   \[
   \langle W_{A,\sigma},W_{A',\sigma'}\rangle
   =\alpha!\,w_A w_{A'}\Big[\mathbf 1_{\sigma=\sigma'\ \mathrm{on}\ A\cap A'}/w_{A\cap A'}-1\Big].
   \]
   In particular `<W_{e,+},W_{ef,++}>=1/8 != 0` for `alpha=(1,1)`: the A-block orthogonality used in report/116/117 is invalid. The full Gram is entrywise positive when signs agree on an overlap and negative when they disagree. The report aligned-pair exact value `R_coh/n'^3=2(1-2/n')^2/(3+10/n') -> 2/3` is confirmed; report's `2(1-2/n')^2/(1+14/n') -> 2` is wrong.

2. **New exact fibre-support decomposition (`PROVED`).** On each edge split the Gaussian into coarse `c_e` and fibre `d_e`; for every cut edge `e` put `psi_e^sigma = lambda_e He_{alpha_e}(u_{e,sigma}) - w_e He_{alpha_e}(c_e)` (the d-degree `>=1` part). Then `W_{A,sigma}=prod_{e in A}(psi_e^{sigma_e}+w_e He(c_e))prod_{f notin A}He(c_f) - w_A He_alpha(c)` cancels the all-coarse term and decomposes orthogonally over nonempty fibre supports `B subset A`:
   \[
   R_{\rm coh}(He_\alpha)=\frac{\sum_{\emptyset\ne B\subseteq S}N_{0,B}\,Q_B}{\sum_{\emptyset\ne B\subseteq S}N_{0,B}\,L_B},
   \quad
   N_{0,B}=\alpha!\prod_{e\in B}w_e(1-w_e),\quad L_B=\sum_{x:\,B\subseteq A(x)} c_B(x)^2,
   \]
   \[
   Q_B=\sum_{\tau,\tau'}M_B(\tau)M_B(\tau')K_B(\tau,\tau'),\quad
   M_B(\tau)=\sum_{x:\,B\subseteq A(x),\,\sigma(x)|_B=\tau}c_B(x),\quad
   K_B(\tau,\tau')=\prod_{e:\tau_e\ne\tau'_e}\rho_e,\quad
   \rho_e=-\frac1{2^{\alpha_e}-1},
   \]
   and `c_B(x)=prod_{e in A(x)\setminus B}w_e`. Equivalently, `K_B` is diagonalized by sign characters with eigenvalues `prod_{e in D}(1-\rho_e)prod_{e in B\setminus D}(1+\rho_e) >= 0`. This replaces the invalid A-block splitting.

3. **Proof of `R_coh(He_alpha)<=n'^3` for all fibre supports using at least two edge directions (`PROVED`).** For such `B`, a cube cutting every edge in `B` pins the anchor coordinate of each used direction to one of at most two boundary values, leaving `4-r` free coordinates (`r>=2`): hence `|X_B|<=n'^3` for `n'>=4`. Cauchy-Schwarz on each character sum in the spectral expansion gives
   \[
   Q_B\le |X_B|\,L_B\le n'^3 L_B
   \]
   (all eigenvalues are nonnegative), so every such `B`-term is bounded by `n'^3 N_{0,B}L_B`.

4. **Remaining gap isolated (`PROOF SKETCH WITH GAPS`).** The only remaining `B` are families of mutually parallel edges all in one direction. Then `X_B` has at most two anchor values, and because the two valid sign patterns differ on all edges, the cross-kernel is `K_{12}=prod_e rho_e`, with sign `(-1)^{|B|}`. If `|B|` is odd, or some `alpha_e>=2`, Cauchy-Schwarz per sign pattern gives `Q_B<=n'^3 L_B` (using `|K_{12}|<=1/3` when `alpha_e>=2`, or negative cross when `|B|` odd). The only unresolved case is `|B|` even and every `alpha_e=1` (then `K_{12}=+1`, `|X_{B,\tau}|<=n'^3` gives only the crude factor `2n'^3 L_B`). Aligned parallel family checks (below) show the exact total remains `<=n'^3`; denominator contributions from proper subsets `C subset B` (`sum_{C subset B} N_{0,C}c_C^2=N_{0,B}c_B^2(2^{|B|}-1)` for `alpha_e=1`) are precisely the unused slack. Closing this finite combinatorial inequality would upgrade the product-Gaussian theorem to `PROVED` (sharp `C=1`; collinear pairs already attain `n'^3` exactly).

## 2. Certified exact computations

Pure-stdlib Fraction enumerator (`checks.py`; counts via per-axis 2^4-mask DP, no floats in hits):
- `.<W_{e,+},W_{ef,++}>=1/8` exactly.
- Single-edge `He_m`: `R_coh/n'^3=(2^m-2)/(2^m-1)`, `m=1,2,3` gives `0,2/3,6/7` (`n'=4`).
- Aligned transverse pair: `n'=4,6,8,16,48` values `1/11, 4/21, 9/34, 49/116, 529/924 -> 2/3`; exact formula `2(n'-2)^2/[n'(3n'+10)]`.
- Collinear adjacent pair: exact `R_coh=n'^3` for `alpha=(1,1)` and `(2,2)`; three-edge collinear chain also attains `n'^3`.
- Exhaustive pair search `n'=4` (4801 configurations, displacements `-3..3`, directions 0/1, alphas `(1,1),(1,2),(2,2),(1,3),(2,3)`): maximum `R_coh/n'^3=1`, attained only by collinear adjacent pairs; no value `>1`.
- Exhaustive triple search `n'=4` (52003 configurations, all 4 directions, displacements `-1..1`, 12 alphas): maximum `R_coh/n'^3=1` (collinear chains); no value `>1`.
- Aligned parallel `M=2..6` edges at `n'=4`: `alpha=1` values `1/11,1/7,3/17,1/5,5/23`; `alpha=2` values `55/111,32/63,73/141,41/78,91/171`; all `<1`; aligned pair `alpha=(a,b)` has exact `n'->infty` limit `1-xy/(1+x+y)<1`, `x=1/(2^a-1)`, `y=1/(2^b-1)`.

## 3. Weighted coherence, seams, common modes, and sharp M2 transport

- **Sharp transport (`PROVED` conditional algebra).** With `D_coh(g)=sum_x||w_x(g)||^2 <= n'^4 A(g)`, `W=sup_g ||sum_x w_x(g)||^2/(n'^6 A(g))`, and fibre margin `alpha_D=||D_block^{-1}||=1/lambda_min(D_block)`, the reconciled fibre-factor sandwich gives `tau^{-1}W <= n'^2 kappa <= alpha_D W <= alpha W`, `tau<=c_0`. Combining `R_coh<=C n'^3` with `D_coh<=n'^4A` gives `W<=C n'`, hence
  \[
  \boxed{\ \kappa\le \alpha_D C/n'\ }
  \]
  (equivalently `M2` constant `K=alpha_D C` at `n'=2n_{j-1}`), and in the dyadic closure `K_2=(1-\delta)C_A^0 C/2` when `alpha_D<=(1-\delta)C_A^0`. The exponent `n'` and collinear saturation `R_coh=n'^3` show this transport is sharp; no `R_coh` step alone removes the independent uniform fibre margin `alpha_D`. Exact culture: `A_0=(n'+1)(n'+3)/n'^2 -> 1`, Wilson `V_2` weighted quotient `->1/64` (not `1/16`), `R_coh^(2)/n'^3=1-1/(2n')+O(n'^{-2})`.
- **Seam offsets/common modes (`PROVED`/counterexample).** Closed-link fixed-cube row sum `T_full=64n'^3-216n'^2+248n'-97` (47,1535,7439,20831); raw union `(2n'-1)^4-(2n'-4)^4` is not the row sum. Seam incidence+reflection positivity+bounded covariance alone fails: the all-to-all RP Gaussian has `R_coh=3M(N-V)/(3N-V)=Theta(n'^4)` and asymmetric-fibre covariance has `||S||/n'^3->infty`; exact product independence across coarse paths (or uniform seam/common-mode elimination `(SO)/(CM)`) is the missing hypothesis. Actual 4D SU(2) Wilson `R_coh<=C n'^3`, uniform `alpha_D`, `(SO)/(CM)`, `(W)` and `M2` remain `OPEN`.

## 4. Source audit

Internal inputs: report/115/116/117/118/130/134/356/360/363/376/432. The A-block orthogonality in report/116/117 is refuted by the exact `1/8` inner product; report's aligned-pair `C=2` formula is refuted independently; this report replaces both with the exact Gram matrix and fibre-support decomposition. External results remain comparators only (no 4D weak-coupling input). Files: `checks.py`, `checks.log`, `dp.py`, `search_pairs.py`, `fast_triples.py` (exact stdlib except float screening logs).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
