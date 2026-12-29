# Frame Source Condition: Non-Derivation from Increment-Birth Input, Exact Finite Separation, and OS-Product-Piece Reduction

## Summary

In the four-dimensional SU(2) Wilson construction, the frame-list source condition `(SD)` is Smith's source condition of Definition `s07:def:SD` (`sec07.tex:213-232`), not a Wilson-loop, integration-by-parts, or Schwinger-Dyson truncation identity. For the finite dictionary $\mathfrak D_W$ of renormalized curvature-frame components, their first derivative fields, and their Ward words, `(SD)` demands uniform signed cumulant bounds on $\mathcal S(\mathbb R^4)$ with no support restriction, joint Schwartz bounds uniform in cutoff and volume, fixed-test pairing convergence along the common extraction, translation invariance, $B_4$ covariance with tensor laws, and the derivative rule. The restricted cases proved in Proposition `s07:prop:SD` (`sec07.tex:349-370`) cover scalar spectators plus one separated frame/Ward/derivative insertion, and two bare frame insertions at reflected/separated supports via Theorem `s07:thm:S2` (`sec07.tex:249-259`). The two-frame-plus-scalar case is assumed separately in Theorem `s08:thm:euclidean(iii)` (`sec08.tex:998-1014`).

We establish three exact results at source, finite-model, and abstract-reduction scope.

1. **Non-derivation from the increment-birth input plus parameter feasibility.** The stress input `(I2)` is the increment-birth bound `(IB)` of Proposition `s07:prop:FT` (`sec07.tex:2098-2109`):
   \[
   |\operatorname{Cov}_{\mu_a}(F_\pi,D_j)|\le C_{\pi,\eta}\|\chi\|_{C^3}L^{(1+\eta)(j-N)}\|I_j\|_j/\|\chi\|_\infty,\qquad 0\le j<N,
   \]
   with $D_j=I_j-(T_jI_j)$ and $\mathbb E[D_j\mid\mathcal G_{j+1}]=0$. Proposition `s07:prop:FT` explicitly **assumes** `(SD)` and `(LF)` at `sec07.tex:2099`; using it to derive `(SD)` is circular. Moreover, on a finite filtered probability space, adjoining an independent $N$-step Rademacher tower $I_j=\sum_{k=j}^{N-1}\zeta_k$ gives $\mathbb E[I_j\mid\mathcal G_{j+1}]=I_{j+1}$, $D_j=\zeta_j$, and $\operatorname{Cov}(F_\pi,D_j)=0$ for every probe in an independent field sector, so `(IB)` holds exactly without changing any probe-probe moment. A coupled variant $I_0=\sum_{k=0}^{N-1}\zeta_k+\varepsilon_N(F^2S^2-\mathbb E[F^2S^2])$ with $\varepsilon_N=2^{-N^3}$ gives the nonzero covariance $\operatorname{Cov}(F^2S^2,D_0)=2^{-N^3}\operatorname{Var}(F^2S^2)$ while `(IB)` still holds with probe-dependent finite constants (for $F^2S^2$, $C=1$ suffices). The parameter-feasibility condition is a set of inequalities on the renormalization-group parameter tuple only ($\beta_{\mathrm B}=1/7$, $R_1(1/7)=15/49$, $R_2(1/7)=15/64$, $D'=3A_L/2+2E$, $D'\gamma^2\le R_1$, with witness $A_L=1,E=0,\gamma^2=15/343$, $D'\gamma^2=45/686\le 15/49$); it has no field, moment, or Schwartz content. Hence there is no non-circular formal derivation of frame-list `(SD)` from `(I2)` plus parameter feasibility.

2. **Exact finite-dimensional separation.** For even integers $N\ge 4$, put $p_N=2^{-N^2}$, $f_N=2^{N^2/2}$, $s_N=2^N$ and consider the symmetric positive three-point measure
   \[
   P_N(0,0)=1-p_N,\qquad P_N(+(f_N,s_N))=P_N(-(f_N,s_N))=p_N/2.
   \]
   Scalar moments satisfy $\mathbb E[S^j]\le 2^{j^2/4}$ (zero for odd $j$, $\mathbb E[S^{2k}]=2^{-N^2+2kN}=2^{k^2-(N-k)^2}$), one-frame-plus-scalar moments satisfy $\mathbb E[F S^l]\le 2^{l^2/2}$ (zero for even $l$, $\mathbb E[F S^l]=2^{-N^2/2+lN}\le 2^{l^2/2}$ for odd $l$), and the bare two-point frame moment is $\mathbb E[F^2]=1$ exactly. Adjoining the Rademacher tower above gives a finite model with $3\cdot 2^N$ states (48 at $N=4$, 192 at $N=6$) satisfying the declared increment-birth bound `(IB)` and parameter feasibility, while the two-frame-plus-scalar moment is
   \[
   \mathbb E[F^2 S^2]=p_N f_N^2 s_N^2=4^N\longrightarrow\infty
   \]
   ($256$ at $N=4$, $65{,}536$ at $N=8$, $16{,}777{,}216$ at $N=12$). Thus the uniform two-frame-plus-scalar joint Schwartz and cumulant bounds of frame-list `(SD)` fail in a finite model satisfying the declared `(IB)` analogue and parameter feasibility. This is a finite-model/model-class separation only: it is not a construction or counterexample in four-dimensional SU(2) Wilson lattice gauge theory, and truth of `(SD)` for actual Wilson remains open.

3. **Reflection-positivity normal form and product-piece reduction.** Let $\Theta$ be a coordinate reflection for a reflection-positive Schwinger family. For half-space test words $F,G$, each containing one frame insertion plus scalar spectators, $S(F\otimes\Theta G)=\langle[F],[G]\rangle$ in the Osterwalder-Schrader Hilbert space, so Cauchy-Schwarz gives
   \[
   |S(F\otimes\Theta G)|^2\le S(F\otimes\Theta F)\,S(G\otimes\Theta G).
   \]
   The reflected norm $S(F\otimes\Theta F)$ is controlled by the bare two-point estimate `s07:thm:S2` only when $F$ has no scalar spectators; with spectators it is exactly the missing two-frame-plus-scalar quantity. Hence a uniform reflected-norm bound for half-space words with one frame insertion plus scalar spectators is a sufficient alternative route to the two-frame-plus-scalar separated mixed bounds. Independently, Smith's exact Step-1 Fourier box decomposition (`sec07.tex:384-421`) with $\varrho=\min(d_0/20,1)$, $\ell=3\varrho$, separation $d_0-10\varrho\ge d_0/2$, and weight bound $\sum|c_{\underline m,\underline k}|\prod_j w(u_{m_j,k_j})\le C(n,d_0)Q_{s'}(F)$, $s'=2q+M$ with $2q,M\ge(r_w+5)(n+1)$, shows that the restricted two-frame-plus-scalar `(SD)` bounds are equivalent to a single product-piece estimate `(PB2)`: for tests $u_1,u_2,v_1,\dots,v_n$ supported in cubes of side $\ell$ with pairwise separation at least $d_0/2$,
   \[
   \bigl|S_a[\Psi_1(u_1)\otimes\Psi_2(u_2)\otimes\Phi_1(v_1)\otimes\cdots\otimes\Phi_n(v_n)]\bigr|
   \le K(n,d_0,\text{list})\,\|u_1\|_{C^1}\|u_2\|_{C^1}\prod_{i=1}^n[v_i]_1,
   \]
   uniformly in cutoff and volume, with constants not uniform in $n$ or as $d_0\downarrow0$. The finite dyadic model violates `(PB2)` while satisfying the lower-order bounds, reflection positivity, the declared increment-birth bound, and parameter feasibility. Actual-Wilson `(PB2)` and `(SD)` remain open.

## Scope and reproducibility

- All finite-model statements use exact dyadic rationals. A deterministic standard-library verification script checks 307 assertions with 0 failures: source locators for `s07:def:SD`, `s07:prop:SD`, `s07:thm:S2`, `s07:prop:FT`, `s08:thm:euclidean(iii)`, and `s03:prop:uv`; exact parameter-feasibility arithmetic; exact moments and bounds for $N=4,6,8,10,12$; explicit 48-state and 192-state enumeration of the filtered model (conditional expectations, telescoping, martingale differences, covariances); positivity/Gram and Cauchy-Schwarz checks; product-piece box constants; and six corruption controls.
- No claim is made about actual four-dimensional SU(2) Wilson existence, mass gap, continuum limit, or the Clay problem. The frame-list source condition `(SD)` and its two-frame-plus-scalar product-piece form `(PB2)` remain open for actual Wilson theory; the results above are source-locked statements, exact finite-model separation witnesses, and an abstract reduction identifying the precise missing analytic estimate.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
