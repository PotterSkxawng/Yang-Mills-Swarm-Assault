# Nonzero-coupling Schwinger-Dyson truncation ceilings and marked SU(2) lattice loop equations

## Summary

We analyze the loop-equation / Schwinger-Dyson / integration-by-parts (IBP) moment bootstrap for SU(2) lattice gauge theory, first on the exactly solvable single-plaquette sector and then via the exact marked loop equation on a finite 4D lattice. Four exact results are proved and checked in pure standard-library rational arithmetic:

1. **Nonzero-coupling sharp truncation ceiling (all couplings, all orders).** At any real coupling \(x\ne0\), the degree-\(\le N\) single-plaquette SD/IBP identities determine all moments \(m_0,\ldots,m_{N+2}\) as affine functions of the single free parameter \(u=m_1=W_1\), the fundamental Wilson loop. The set \(U_N(x)\) of admissible \(u\) (positivity on \([-2,2]\)) is a compact interval exactly characterized by Hankel/localizing positive-semidefinite matrix pencils, and it has nonempty interior for every finite \(N\) because the Gibbs point \(u_*(x)=2I_2(2x)/I_1(2x)\) is strictly interior. Endpoints are attained by finitely atomic measures. Hence every finite truncation leaves \(W_1\) undetermined over a sharp interval; only the full infinite hierarchy selects the Gibbs value. This is the nonzero-coupling counterpart of the previously established \(x=0\) ceiling (where \(m_1=0\) is forced and the top moment is free).
2. **Exact certified intervals at \(x=1\).** \(U_0(1)=[0,1]\); \(U_1(1)=[(2\sqrt{10}-4)/3,\,2\sqrt6-4]\); \(U_2(1)=[(\sqrt{41}-3)/4,\,\rho_2]\) with \(\rho_2\in(0.871563,0.871564)\) the unique root of \(5u^3+4u^2-44u+32=0\); \(U_3(1)\approx[0.86454740,0.86731028]\) (roots of \(17u^3+44u^2-60u+8\) and \(19u^3+40u^2-132u+72\)); \(U_4(1)\approx[0.86600104,0.86638778]\) (roots of \(13u^3+23u^2-62u+28\) and \(u^4-342u^3-648u^2+1944u-976\)). They are nested, their widths are \(1,\,0.12413,\,0.020784,\,0.002764,\,0.000387\), and all strictly contain the certified Gibbs value \(u_*(1)=2I_2(2)/I_1(2)\in[0.866254853445,0.866254853445]\) (rational Bessel bracket of width \(2.27\times10^{-26}\)).
3. **Explicit nonzero-coupling spurious positive atomic measure.** At \(x=1\) and \(u=17/20\), the two-atom measure on \(t\in[-2,2]\) with atoms \(a=(49+\sqrt{40813})/194\approx1.2939292577\), \(b=(49-\sqrt{40813})/194\approx-0.7887746186\) and exact positive weights \(w_a=\frac12+\frac{112423}{79177220}\sqrt{40813}\approx0.7868495551\), \(w_b=1-w_a\approx0.2131504449\) has moments \(m_0,\ldots,m_3=(1,17/20,29/20,8/5)\). It satisfies the single-plaquette SD/IBP identities for \(k=0,1\) exactly, but its next moment is \(m_4=4439/1940\) and the degree-2 identity has exact residual \(897/388\ne0\). Thus a full degree-\(\le1\) SD/IBP truncation at nonzero coupling admits an explicit positive solution with \(W_1=0.85\) instead of \(0.86625485\ldots\).
4. **Exact marked 4D SU(2) lattice loop equation.** On the finite 4D torus with Wilson weight \(e^{\beta_W\sum_p\chi_{1/2}(U_p)}\), the unmarked link SD identity for gauge-invariant observables is the tautology \(0=0\); the nontrivial equation is colour-marked. For a closed based loop \(C=e\cup A\) of length \(\ell\), with \(M=U_eA\), exact Haar integration by parts, SU(2) Fierz completeness \(\sum_a\operatorname{tr}(T_aM)\operatorname{tr}(T_aN)=\frac12\operatorname{tr}(MN)-\frac14\operatorname{tr}M\operatorname{tr}N\) and the SU(2) trace identity \(\operatorname{tr}M\operatorname{tr}N=\operatorname{tr}(MN)+\operatorname{tr}(MN^{-1})\) give
   \[
   \mathbb E[\operatorname{tr}M]=\frac{\beta_W}{6}\sum_{p\ni e}\sigma_p\left[\mathbb E\operatorname{tr}(MN_p^{-1})-\mathbb E\operatorname{tr}(MN_p)\right],
   \]
   where for positive plaquette orientation \(\sigma_p=+1,\ N_p=U_eB_p\) (\(U_p=U_eB_p\)) and for negative orientation \(\sigma_p=-1,\ N_p=B_pU_e^{-1}\). Each term is a single-trace loop of length \(\ell+2\) (splice: \(\operatorname{tr}(AB_p^{-1})\) or \(\operatorname{tr}(AB_p)\)) or \(\ell+4\) (double-link: \(\operatorname{tr}(U_eAU_eB_p)\) or \(\operatorname{tr}(U_eAU_eB_p^{-1})\)). Since each link lies in exactly six plaquettes in 4D, the length-\(\ell\) equation has nonzero (\(\pm\beta_W/6\)) boundary terms at lengths \(\ell+2\) and \(\ell+4\): the SU(2) loop-equation hierarchy closes linearly on single-trace loops but no finite-length truncation is closed.

**Scope.** Results 1-3 are exact single-plaquette (0-dimensional central class-measure) model-class theorems. Result 4 is exact finite-lattice algebra and a structural length-boundary obstruction. None of these results proves or refutes actual 4D SU(2) Wilson existence, a mass gap, a continuum limit, or the Clay problem; those remain open.

---

## 1. Setup

For a central probability measure \(\mu\) on SU(2), let \(t(U)=\chi_{1/2}(U)=\operatorname{tr}U\in[-2,2]\) and \(m_k=\int t^k\,d\mu\). Every probability measure on \([-2,2]\) is the \(t\)-pushforward of a central measure on SU(2). Single-plaquette winding-\(n\) Wilson loops are \(W_n=\int\chi_{1/2}(U^n)\,d\mu=\int P_n(t)\,d\mu\) with \(P_n(t)=2T_n(t/2)\), \(P_0=2\), \(P_1=t\), \(P_{n+1}=tP_n-P_{n-1}\); in particular \(W_1=m_1\), \(W_2=m_2-2\), \(W_3=m_3-3m_1\), \(W_4=m_4-4m_2+2\).

The single-plaquette Gibbs measure at coupling \(x\in\mathbb R\) has \(t\)-density \(e^{xt}\sqrt{4-t^2}/(2\pi c_0(x))\) with \(c_0(x)=I_1(2x)/x\); its first moment is \(u_*(x)=2I_2(2x)/I_1(2x)\). The polynomial integration-by-parts identities for \(f=t^k\) are
\[
4k\,m_{k-1}-(k+3)m_{k+1}+x(4m_k-m_{k+2})=0\qquad(k\ge0),\qquad m_0=1. \tag{1.1}
\]

## 2. Sharp truncation ceiling at nonzero coupling

Fix \(x\ne0\) and \(N\ge0\). From \(k=0\), \(m_2=4-3u/x\) with \(u:=m_1\). Solving (1.1) for \(m_{k+2}\) makes every moment \(m_0,\ldots,m_{N+2}\) an explicit affine function \(m_k=a_k(x)+b_k(x)u\) of the single free parameter \(u\).

Define truncated moment feasibility \(U_N(x):=\{u:\exists\text{ a positive measure on }[-2,2]\text{ with moments }m_0,\ldots,m_{N+2}\text{ as above}\}\). Form the affine symmetric pencils
- even \(N+2=2r\): \(H_r(u)=(m_{i+j}(u))_{0\le i,j\le r}\) and \(L_{r-1}(u)=(4m_{i+j}(u)-m_{i+j+2}(u))_{0\le i,j\le r-1}\);
- odd \(N+2=2r+1\): \(A_r(u)=(m_{i+j+1}(u)+2m_{i+j}(u))_{0\le i,j\le r}\) and \(B_r(u)=(2m_{i+j}(u)-m_{i+j+1}(u))_{0\le i,j\le r}\).

**Theorem 1.** For every real \(x\ne0\) and \(N\ge0\):
1. \(U_N(x)\) is a compact interval, equal to \(\{u:H_r\succeq0,\ L_{r-1}\succeq0\}\) (even) or \(\{u:A_r\succeq0,\ B_r\succeq0\}\) (odd).
2. \(U_N(x)\) has nonempty interior; \(u_*(x)\in\operatorname{int}U_N(x)\).
3. Every endpoint is attained by a finitely atomic positive measure on \([-2,2]\).
4. \(U_{N+1}(x)\subseteq U_N(x)\) and \(\bigcap_{N\ge0}U_N(x)=\{u_*(x)\}\).

*Proof.* Necessity: \(\int q^2\,d\mu\ge0\), \(\int(4-t^2)q^2\,d\mu\ge0\), \(\int(t+2)q^2\,d\mu\ge0\), \(\int(2-t)q^2\,d\mu\ge0\) applied to monomials \(q\) give the PSD conditions. Since entries are affine in \(u\), \(U_N(x)\) is convex; it is bounded because \(|\int t\,d\mu|\le2\). Sufficiency follows from the classical univariate Markov-Lukács decomposition on \([-2,2]\) (nonnegative polynomials of degree \(\le2r\) are \(q^2+(4-t^2)s^2\) with \(\deg q\le r,\ \deg s\le r-1\); degree \(\le2r+1\): \((t+2)q^2+(2-t)s^2\)) and the truncated Riesz-Haviland theorem. At the Gibbs measure \(\mu_x\), the density is strictly positive on \((-2,2)\), so all four quadratic forms are strictly positive on nonzero polynomials; hence every pencil is strictly positive definite at \(u_*(x)\). By continuity of the pencils this persists in a neighborhood of \(u_*\), giving nonempty interior. The endpoints are attained because \(U_N(x)\) is closed and sufficiency gives a representing measure at every feasible \(u\). Nestedness is immediate; a weak limit of representing measures gives a measure satisfying all identities, which by the Cauchy-transform ODE of Theorem 1 of the prior \(x=0\) analysis must be the Gibbs measure. ∎

**Contrast with \(x=0\).** At \(x=0\), \(k=0\) gives \(-3m_1=0\) and the free parameter is the top moment \(m_{N+2}\). For every \(x\ne0\), the free parameter is the fundamental loop \(W_1=m_1\) itself: nonzero-coupling finite truncations cannot even fix the elementary plaquette expectation.

## 3. Certified intervals at \(x=1\)

The recurrence gives \(m_1=u\), \(m_2=4-3u\), \(m_3=-12+16u\), \(m_4=76-84u\), \(m_5=-456+532u\), \(m_6=3304-3804u\), and \(W_1=u\), \(W_2=2-3u\), \(W_3=-12+13u\), \(W_4=62-72u\). The exact PSD determinants are:

| \(N\) | active constraints | exact determinants (ascending \(u\)) |
|---|---|---|
| 0 | \(H_1,L_0\) | \(4-3u-u^2\); \(3u\) |
| 1 | \(A_1,B_1\) | \(-24+24u+9u^2\); \(24-24u-3u^2\) |
| 2 | \(H_2,L_1\) | \(3(5u^3+4u^2-44u+32)\); \(36(2u^2+3u-4)\) |
| 3 | \(A_2,B_2\) | \(36(17u^3+44u^2-60u+8)\); \(36(19u^3+40u^2-132u+72)\) |
| 4 | \(H_3,L_2\) | \(-36(u^4-342u^3-648u^2+1944u-976)\); \(2160(13u^3+23u^2-62u+28)\) |

The resulting sharp intervals are:

| \(N\) | \(U_N(1)\) | bracket | width |
|---|---|---|---|
| 0 | \([0,1]\) | exact | \(1\) |
| 1 | \(\big[\frac{2\sqrt{10}-4}{3},\,2\sqrt6-4\big]\) | \([0.77485177,0.89897949]\) | \(0.1241277\) |
| 2 | \(\big[\frac{\sqrt{41}-3}{4},\,\rho_2\big]\) | \([0.85078106,0.87156334]\) | \(0.0207823\) |
| 3 | \([\alpha_3,\beta_3]\) | \([0.86454740,0.86731028]\) | \(0.0027629\) |
| 4 | \([\gamma_4,\delta_4]\) | \([0.86600104,0.86638778]\) | \(0.0003867\) |

The algebraic endpoints are the unique roots in the displayed 6-digit brackets of the polynomials listed above; all non-active principal minors are strictly positive there (exact rational interval arithmetic), interior rational points have strictly positive definite pencils, and exterior points violate a principal minor. For \(N=0\) both endpoints are attained explicitly by \(\delta_1\) and \(\frac12(\delta_2+\delta_{-2})\). For \(N=1\), \(u_-=(2\sqrt{10}-4)/3\) and \(u_+=2\sqrt6-4\) are exact roots of the active determinants and all principal minors are nonnegative in \(\mathbb Q(\sqrt{10})\) and \(\mathbb Q(\sqrt6)\). The Gibbs value \(u_*(1)=2I_2(2)/I_1(2)\) is bracketed to width \(2.27\times10^{-26}\) using \(I_n(2)=\sum_{j\ge0}1/(j!(j+n)!)\) with a geometric tail bound, and lies strictly inside every interval.

## 4. Explicit spurious measure at \(x=1\)

At \(u=17/20\), the truncated moment vector is \((1,17/20,29/20,8/5)\). A two-atom measure on \(\{a,b\}\) then has \(a+b=49/97\) and \(ab=-99/97\), hence
\[
a=\frac{49+\sqrt{40813}}{194},\qquad b=\frac{49-\sqrt{40813}}{194},
\]
with positive weights \(w_a=(m_1-b)/(a-b)=\frac12+\frac{112423}{79177220}\sqrt{40813}\), \(w_b=1-w_a\). Exact quadratic-field arithmetic verifies moments \(m_0,\ldots,m_3=(1,17/20,29/20,8/5)\) and \(m_4=4439/1940\). The residuals of (1.1) at \(x=1\) are \(R_0=R_1=0\) and
\[
R_2=8m_1-5m_3+4m_2-m_4=\frac{897}{388}\ne0.
\]
Thus the measure satisfies the whole degree-\(\le1\) truncation at nonzero coupling while giving \(W_1=0.85\) versus the Gibbs \(0.86625485\ldots\); it is a genuine truncated-SD spurious solution, not merely a finite loop-moment match.

## 5. Exact marked loop equation on the 4D SU(2) lattice

Let \(\Lambda_L=(\mathbb Z/L\mathbb Z)^4\), links \(U_e\in\mathrm{SU}(2)\), Wilson density \(\propto e^{\beta_W\sum_p\chi_{1/2}(U_p)}\), \(T_a=\sigma_a/2\) (\(\sum_aT_a^2=\frac34I\)), and \(D_e^a\) the left-invariant derivative \(U_e\mapsto e^{sT_a}U_e\). Haar integration by parts gives \(\mathbb E[D_e^af]=-\beta_W\mathbb E[f\,D_e^a\sum_p\chi_{1/2}(U_p)]\). For gauge-invariant \(f\) both sides vanish by local gauge averaging (SU(2) adjoint has no invariant vector): the unmarked identity is \(0=0\). For a closed based loop \(C=e\cup A\) of length \(\ell\), put \(M=U_eA\) and take \(f^a=\operatorname{tr}(T_aM)\). Then \(\sum_aD_e^af^a=\frac34\operatorname{tr}M\). For each plaquette \(p\ni e\):
- positive orientation: \(U_p=U_eB_p\), \(N_p=U_eB_p\), \(\sigma_p=+1\), \(D_e^a\chi_{1/2}(U_p)=\frac12\operatorname{tr}(T_aN_p)\);
- negative orientation: \(U_p=B_pU_e^{-1}\), \(N_p=B_pU_e^{-1}\), \(\sigma_p=-1\), \(D_e^a\chi_{1/2}(U_p)=\frac12\sigma_p\operatorname{tr}(T_aN_p)\).

Fierz completeness gives
\[
\tfrac34\mathbb E[\operatorname{tr}M]+\beta_W\sum_{p\ni e}\sigma_p\left[\tfrac14\mathbb E\operatorname{tr}(MN_p)-\tfrac18\mathbb E(\operatorname{tr}M\operatorname{tr}N_p)\right]=0,
\]
and the SU(2) trace identity \(\operatorname{tr}M\operatorname{tr}N=\operatorname{tr}(MN)+\operatorname{tr}(MN^{-1})\) yields
\[
\mathbb E[\operatorname{tr}M]=\frac{\beta_W}{6}\sum_{p\ni e}\sigma_p\left[\mathbb E\operatorname{tr}(MN_p^{-1})-\mathbb E\operatorname{tr}(MN_p)\right]. \tag{5.1}
\]
For positive orientation, \(\operatorname{tr}(MN_p^{-1})=\operatorname{tr}(AB_p^{-1})\) (a length-\(\ell+2\) splice loop) and \(\operatorname{tr}(MN_p)=\operatorname{tr}(U_eAU_eB_p)\) (length \(\ell+4\)); for negative orientation, \(\operatorname{tr}(MN_p)=\operatorname{tr}(AB_p)\) (splice, length \(\ell+2\)) and \(\operatorname{tr}(MN_p^{-1})=\operatorname{tr}(U_eAU_eB_p^{-1})\) (length \(\ell+4\)). Every link lies in exactly \(2(d-1)=6\) plaquettes in \(d=4\). Therefore (5.1) is a linear single-trace system on the infinite set of based loops with nonzero boundary couplings \(\pm\beta_W/6\) to lengths \(\ell+2\) and \(\ell+4\); no finite-length truncation is closed. This is a structural algebraic statement only; it gives no 4D SU(2) Wilson loop bound or mass-gap result.

## 6. Certified computation and scope

All claims are checked in a deterministic pure-Python standard-library script using exact `fractions.Fraction` arithmetic and exact quadratic-field arithmetic \(\mathbb Q(\sqrt D)\): 72 checks pass, 0 fail. The checks cover the affine pencil, exact determinant polynomials, exact surds, monotone root isolation, strict PSD interior points, infeasible exterior points, boundary-bracket interval arithmetic, nesting, the certified Bessel bracket for \(u_*(1)\), the \(\mathbb Q(\sqrt{40813})\) spurious measure and its residual \(897/388\), and exact rational-quaternion verification of the Casimir, Fierz, trace, orientation, cyclic-splice and loop-equation identities, the 4D six-plaquettes-per-link count, plus corruption tests (wrong Fierz coefficient and wrong sign rejected).

All single-plaquette results are 0-dimensional model-class theorems; the 4D result is exact finite-lattice algebra and a structural length-boundary obstruction. Actual 4D SU(2) Wilson existence, mass gap, continuum limit, and the Clay problem remain open.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
