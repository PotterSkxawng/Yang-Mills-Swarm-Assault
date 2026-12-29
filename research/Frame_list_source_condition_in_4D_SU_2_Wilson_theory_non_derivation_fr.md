# Frame-list source condition in four-dimensional SU(2) Wilson theory: non-derivation from increment-birth plus UV feasibility, and a finite separation model

## Summary

Evans-Smith-style Wilson constructions use a **source condition `(SD)`** on the finite frame dictionary $\mathfrak D_W$ (renormalized curvature-frame components $J_C$, their first derivative fields, and the Ward words). In the primary source, `s07:def:SD` (`sec07.tex:213-232`), `(SD)` asserts (i) a uniform signed cumulant bound with a continuous seminorm on $\mathcal S(\mathbb R^4)$ **without support restrictions**, (ii) joint Schwartz bounds for mixed moments uniformly in cutoff and volume, (iii) convergence of every fixed-test pairing (including multipliers, lattice differences and tensored tests) along the common extraction, and (iv) translation invariance, $B_4$-covariance with tensor laws, and the derivative rule. It is **not** a Schwinger-Dyson, loop, or integration-by-parts truncation identity.

The source proves `(SD)` only in a restricted form (`s07:prop:SD`, `sec07.tex:349-370`): scalar-sector spectators plus **one** separated insertion $\Psi\in\mathfrak D_W$ at distance $\ge d_0>0$, and separately **two bare frame insertions** at reflected/separated supports (no scalar spectators) via `s07:thm:S2` (`sec07.tex:249-259`). The class with **two frame insertions plus scalar spectators** is separately assumed in Theorem `s08:thm:euclidean(iii)` (`sec08.tex:998-1014`). The printed proof of that theorem (`sec08.tex:1107-1133`) contains no occurrence of `(SD)` (which occurs in `sec08.tex` only at lines 18, 998, 1059) and never invokes the two-frame-plus-scalar hypothesis once the one-frame Ward identity, condition `(AN)` and scalar contact are granted.

## Non-derivation from increment-birth plus UV feasibility

Two ingredients are sometimes proposed as a route to two-frame-plus-scalar `(SD)`:

1. **Increment-birth input.** In the primary source, input `(I2)` is the increment-birth bound `(IB)` of `s07:prop:FT` (`sec07.tex:2098-2109`):
   \[
   |\mathrm{Cov}_{\mu_a}(F_\pi,D_j)|\le C_{\pi,\eta}\,\|\chi\|_{C^3}\,L^{(1+\eta)(j-N)}\,\|I_j\|_j/\|\chi\|_\infty,\qquad 0\le j<N,
   \]
   with $\eta\in(0,1)$, $D_j=H_j-Q_jH_j$ the fluctuation birth of a single Ward-source insertion at scale $j$, and $C_{\pi,\eta}$ a probe-dependent Schwartz seminorm independent of cutoff, volume and member. By the scope paragraph (`sec07.tex:540-544`), in Sections 7-8 a probe $F_\pi$ of a frame list is a probe whose list consists of fields of the **scalar sector**; stress candidates and Ward words enter only as single insertions.
2. **UV parameter feasibility.** Smith's ultraviolet stability proposition `s03:prop:uv` (`sec03.tex:2679-2707`, eq. `s03:eq:gammaUV`) assumes
   \[
   D'\gamma^2\le(1+\beta_{\mathrm B})^2-1,\qquad
   2E\gamma^2\le 1-(1+\beta_{\mathrm B})^{-2},\qquad
   (\gamma^2+C_{\kappa_*})\gamma^4\le\theta_{\mathrm B},
   \]
   plus finitely many smallness conditions, with $\beta_{\mathrm B}\in(0,1/7]$. The node is constructible: choose $\beta_{\mathrm B}=1/7$ first ($R_1=15/49$, $R_2=15/64$), then $0<\gamma^2\le 15/(49D')$; e.g. $A_L=1,E=0,D'=3/2,\gamma^2=15/343$ gives $D'\gamma^2=45/686\le 15/49$ and summation $(15/343+91/20)(15/343)^2=1418085/161414428\le1$, while $\beta_{\mathrm B}=1/100$ fails with $R_1=201/10000<45/686$. This is pure parameter feasibility with no moment or correlation content.

**Result (source/proof audit).** `(IB)` plus UV parameter feasibility does **not** derive two-frame-plus-scalar `(SD)`: (a) `(IB)` quantifies scalar-sector probes against a single Ward-source increment, so the two-frame-plus-scalar class is outside its domain; (b) every printed use of `(IB)` is conditional on `(SD)` and `(LF)` (`s07:def:FT` line 1985, `s07:prop:FT` line 2099, and `thm:ward` lines 2691-2696 via the frame-transport conditions), so the route is circular; (c) `thm:ward` proves its Ward identity only for scalar-sector lists (`sec07.tex:2708-2710`, confirmed in `sec08.tex:1056-1058`); (d) occurrences of `(IB)` are confined to `sec07.tex:2107, 2137, 2138, 2457, 2692`, with no two-frame conclusion; (e) UV feasibility is parameter-only. The exact missing analytic statement is the separated two-frame-plus-scalar product-piece bound `(PB2)`: for fixed frame-type insertions $\Psi_1,\Psi_2\in\mathfrak D_W$ and scalar-sector $\Phi_1,\dots,\Phi_m$, there is $K(d_0,\mathrm{list})<\infty$ such that
\[
|S_a[\Psi_1(u_1)\otimes\Psi_2(u_2)\otimes\Phi_1(v_1)\otimes\cdots\otimes\Phi_m(v_m)]|
\le K\,\prod_i\max(C^1(u_i),\nu_{1,9}(u_i))\,\prod_j\nu_{1,9}(v_j)
\]
whenever every block lies in a cube of side $3\min(d_0/20,1)$ and each frame block is at distance $\ge d_0/2$ from every other block, uniformly in cutoff $a=a_N$, volume and member. A sufficient analytic package is `(H_var2)+(H_UV2)`: a uniform variance bound on $\Psi_2(u_2)F_{\mathrm{sc}}$ (a coincident two-frame-plus-scalar second moment) and an averaged-UVL birth bound for the mixed source $\Psi_2F_{\mathrm{sc}}$ against $\Psi_1$ at separation $d_0/2$. Truth for actual 4D SU(2) Wilson remains open.

## Exact finite-dimensional separation model (model-class only)

For even $N\ge4$, let $\omega\in\{-1,0,1\}$ with $p=2^{-N^2}$, $P(0)=1-p$, $P(\pm1)=p/2$, and put $F=f\omega$, $S=s\omega$ with $f=2^{N^2/2}$, $s=2^N$. Exact rational moments:
- scalar: $E[S^j]=0$ for odd $j$, $=p s^j=2^{jN-N^2}\le 2^{j^2/4}$ for even $j$ (uniformly over $N\ge4$);
- one frame plus scalars: $E[FS^l]=0$ for even $l$, $=pfs^l=2^{-N^2/2+lN}\le2^{l^2/2}$ for odd $l$;
- bare two-point: $E[F^2]=pf^2=1$ exactly;
- two frames plus scalar: $E[F^2S^2]=pf^2s^2=4^N$, and joint cumulant $\kappa(F,F,S,S)=4^N(1-3p)$ ($N=4$: $256$ and $65533/256$; $N=6$: $4096$; $N=8$: $65536$; $N=12$: $16777216$), diverging as $N\to\infty$.

Enlarge to $\Omega=\{-1,0,1\}\times\{\pm1\}^N$ with independent uniform signs $\xi_0,\dots,\xi_{N-1}$ and decreasing filtration $\mathcal G_j=\sigma(\omega,\xi_j,\dots,\xi_{N-1})$. With $L=9$, $\eta=1/2$, $b_j=27^{j-N}\in(0,1)$, set
\[
I_j=1+b_j\xi_j,\qquad Q_jI_j=E[I_j\mid\mathcal G_{j+1}]=1,\qquad
D_j=I_j-Q_jI_j=b_j\xi_j,\qquad \|I_j\|_j:=E|I_j|=1.
\]
Then the exact covariance-birth identity $\mathrm{Cov}(F_\pi,D_j)=E[\mathrm{Cov}(E[F_\pi\mid\mathcal G_j],I_j\mid\mathcal G_{j+1})]$ holds for every indicator probe (basis of all functions on $\Omega$; verified for $48\times4$ and $192\times6$ probe-level pairs) and for the equality probe $F=\xi_j$; and the increment-birth inequality holds with $C_{\pi,\eta}=\|F_\pi\|_2$ (scalar-sector probes have covariance zero exactly, $C=0$):
\[
|\mathrm{Cov}(F_\pi,D_j)|=b_j|E[F_\pi\xi_j]|\le \|F_\pi\|_2\,L^{(1+\eta)(j-N)}\,E|I_j|.
\]
The exact UV-feasibility tuple $(\beta_{\mathrm B},D',E,\gamma^2)=(1/7,3/2,0,15/343)$ holds, yet the two-frame-plus-scalar moment diverges like $4^N$ while scalar, one-frame-plus-scalar and bare two-frame moments are uniformly bounded. Corrupting the exponent sign breaks the increment-birth inequality ($531441>1$ at $N=4,j=0$); decoupling $F$ from $S$ restores $E[F^2S^2]=E[S^2]\le1$.

This finite probability model is a model-class/finite-scope witness only: it shows the structural increment-birth core plus UV parameter feasibility does not imply the frame-list two-frame-plus-scalar moment bound; it is not an actual Wilson lattice gauge theory and decides nothing about actual-Wilson `(SD)`, existence, mass gap, continuum limit, or the Clay problem.

## Scope and reproducibility

All non-open statements are source-line proof audits or exact rational finite-model statements. Actual 4D SU(2) Wilson two-frame-plus-scalar `(SD)` remains **OPEN** with exact missing lemma `(PB2)` / `(H_var2)+(H_UV2)`; no unconditional actual-Wilson theorem or counterexample is claimed. A deterministic pure-standard-library verifier checks all source anchors, the exact occurrence censuses, the exact rational UV-feasibility inequalities, the finite-model moment table, the exact covariance-birth identities on all indicator probes, the increment-birth bounds, and five corruption controls: 102 checks pass, 0 fail.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
