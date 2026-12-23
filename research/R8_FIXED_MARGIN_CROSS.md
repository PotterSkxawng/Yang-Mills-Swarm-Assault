# Sharpened cross/leakage bound and fixed-margin Gram closure for delta^2

**Slot:** report (B2 Breach-Independent) · **Wave:** report · **Date:** 2026-12-23.
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`, `QUOTE`, `ERRATUM`.
**Status:** exact abstract/operator results and exact rational certificates below are `PROVED`; the actual 4D SU(2) Wilson weak-coupling cross/leakage target remains `OPEN`. No breakthrough claim is made.

---

## 0. Summary

1. **New sharpened cross/leakage bound (`PROVED`).** In the exact block setting of the H2/SDPI cross-parameter problem, with
   \(T=\begin{pmatrix}A&C\\C^*&D\end{pmatrix}\succ0\), \(S=A-CD^{-1}C^*\), \(B_c\ge0\), and
   \(\alpha=\|(T^{-1})_{vv}\|\), \(\alpha_D=\|D^{-1}\|\),
   \(\beta=\|B_c^{1/2}S^{-1}B_c^{1/2}\|\), \(\beta_0=\|A^{-1/2}B_cA^{-1/2}\|\),
   \(\kappa=\|A^{-1/2}CD^{-1}C^*A^{-1/2}\|\),
   \(\delta^2=\|D^{-1}C^*S^{-1}B_c^{1/2}\|^2\), one has
   \[
   \boxed{\ \delta^2\le\beta\,\|Q_{\rm op}\|^2\le\alpha\beta\kappa,
   \qquad Q_{\rm op}:=S^{-1/2}CD^{-1}.\ }
   \tag{0.1}
   \]
   This strictly improves the earlier bounds \(\delta^2\le\alpha_D\beta\kappa/(1-\kappa)\), \(\delta^2\le\alpha\beta\kappa/(1-\kappa)\), and \(\delta^2\le\alpha_D\beta_0\kappa/(1-\kappa)^2\). The proof uses the new sandwich
   \[
   \alpha(1-\kappa)\le\alpha_D\le\alpha.
   \tag{0.2}
   \]
   Equality holds for every scalar block. Explicit strict examples: the 4×4 strict-gap block gives `δ²≈0.197464 < αβκ≈0.236685 < α_Dβκ/(1−κ)≈0.260613`; a rank-one-fibre block has `δ²=11/10 < β≈1.518271=αβκ`; a D-anisotropy block has `δ²=1/9 < 2/3 < 10/9`.

2. **Sharpened fibre-excess bound (`PROVED`).** With \(\lambda_{\max}(D)\) in place of \(\|T\|\),
   \[
   \delta^2\le\beta\Big(\alpha-\frac1{\lambda_{\max}(D)}\Big),
   \tag{0.3}
   \]
   improving the earlier \(a=\|T\|\) form; equality holds for every scalar block.

3. **Three fixed-margin branches; leakage-only branches are dominated (`PROVED`).** For \(C_A>\alpha\) and \(r=\alpha_D/C_A\) with \(r+\kappa<1\),
   \[
   C_B^{\min}(C_A)\le\min\Big\{
   \beta+\frac{\delta^2}{C_A-\alpha},\
   \frac{\beta_0}{1-\kappa/(1-r)},\
   \frac{\beta}{1-r\kappa/[(1-r)(1-\kappa)]}\Big\},
   \tag{0.4}
   \]
   and all three coincide with the exact \(C_B^{\min}(C_A)\) on scalar blocks. Moreover the tangent Gram branch is always at most the other two:
   \[
   \beta+\frac{\delta^2}{C_A-\alpha}
   \le\frac{\beta}{1-r\kappa/[(1-r)(1-\kappa)]}
   \le\frac{\beta_0}{1-\kappa/(1-r)}.
   \tag{0.5}
   \]
   Hence no leakage-only branch improves the tangent Gram bound at the level of these scalar endpoints.

4. **Sharpened fixed-margin closure (`PROVED-CONDITIONAL`).** Fix \(C_A^0>1\), \(m>0\), \(K_0,K_1\ge0\). If at every dyadic step with coarse side \(n=n_{j-1}\),
   \[
   \alpha_j\le C_A^0-m,\qquad \beta_j\le1+\frac{K_1}{n},\qquad \kappa_j\le\frac{K_0}{n},
   \tag{0.6}
   \]
   then
   \[
   \delta_j^2\le(C_A^0-m)\Big(1+\frac{K_1}{n}\Big)\frac{K_0}{n},
   \qquad
   C_{B,j}\le\Big(1+\frac{K_1}{n}\Big)\Big(1+\frac{(C_A^0/m-1)K_0}{n}\Big),
   \tag{0.7}
   \]
   and along a dyadic tower \(n_j=n_0 2^j\),
   \[
   \prod_{j\ge0}C_{B,j}
   \le\exp\!\Big(\frac{2}{n_0}\big[K_1+(C_A^0/m-1)K_0\big]\Big)<\infty.
   \tag{0.8}
   \]
   This removes the extra \(1/(1-\kappa_0)\) factor and the separate \(\alpha_D,\beta_0\) hypotheses of the earlier bound (using \(\alpha_D\le\alpha\le C_A^0-m\) and (0.1)). Hypotheses (0.6) for actual Wilson or intermediate non-Wilson tower laws remain `OPEN`.

5. **Repaired 4×4 certificate (`PROVED`, exact rational).** For the strict-gap block of report §2, exact rational Sylvester/LDL certification gives
   \[
   \alpha\in[1.640941713622,1.640941713623],\quad
   \beta\in[1.514255450019,1.514255450020],\quad
   \delta^2\in[0.197464392095,0.197464392096],
   \]
   \[
   C_B^{\min}(2)\in[1.835546043943,1.835546043944]<2,\quad
   \beta+\frac{\delta^2}{2-\alpha}\in[2.064206250728,2.064206250733].
   \]
   Direct exact certificate \(S_{1/2}-\frac12B_c\succ0\) proves \(C_B^{\min}(2)<2\). Rayleigh quotients give the valid exact lower bound
   \[
   \beta+\frac{\delta^2}{2-\alpha}\ge\frac{973010003330674}{472311916536031}
   =2.060100474421\ldots>2.
   \]
   report's earlier numerical lower bound `2.067735755` used an upper bound on \(\alpha\) in an increasing expression; it is above the true value and is not a lower bound. The strict-gap conclusion survives with the repaired certificate.

6. **Scalar extremal classification and quantifier audit (`PROVED`/`COUNTEREXAMPLE`).** For scalar blocks \(T=[[A,C],[C,D]]\succ0\), \(T_c=\operatorname{diag}(B_c,0)\), \(\Delta=AD-C^2\), \(\kappa=C^2/(AD)\):
   \[
   \alpha=\frac A\Delta,\quad \alpha_D=\frac1D,\quad
   \beta=\frac{BD}{\Delta},\quad \beta_0=\frac BA,\quad
   \delta^2=\frac{BC^2}{\Delta^2},
   \]
   and \(\delta^2=\alpha\beta\kappa=\alpha_D\beta\kappa/(1-\kappa)=\alpha_D\beta_0\kappa/(1-\kappa)^2=\beta(\alpha-1/D)\). Every scalar block saturates all bounds and all three branches. Equality in (0.1) additionally holds for aligned blocks, but fails for the rank-one-fibre block above, so scalar data do not characterize equality. Fixed-margin target quantifiers: there must exist fixed \(C_A^0>\alpha\) (after normalization \(0<T\le I\), \(C_A^0>1\)), fixed \(m>0\), and \(K_2<\infty\) uniform in step, scale, volume, aspect and depth such that \(\alpha_j\le C_A^0-m\) and \(\delta_j^2\le mK_2/n_{j-1}\); \(K_2\) may depend on \(m\) like \(1/m\). For scalar blocks with \(\kappa_n=\kappa_0/n\) the sharp constant is \(K_2=[(C_A^0-m)/m]B\kappa_0\), and for fixed \(\kappa_0\) no uniform \(K_2\) exists. With margin \(m_j\ge cN^{-\theta}\) and \(\delta_j^2=\Theta(N^{-p})\), summability is \(p>\theta\) and the canonical shape \(\delta_j^2\le m_jK_2/N\) is \(p\ge\theta+1\) (`QUOTE` report); at \(C_A^0=1\) the natural margin \(m_n\sim1/n\) (\(\theta=1\)) therefore needs \(p\ge2\) for the canonical shape, while any fixed margin (\(\theta=0\)) allows any \(p>0\) for summability and \(p\ge1\) for the shape. Exact rational witnesses confirm fixed-margin, shrinking-margin and sublinear scaling obstructions.

7. **OPEN.** Actual 4D SU(2) Wilson \(\kappa_j=O(1/n_{j-1})\) (or direct \(\delta_j^2\le mK_2/n_{j-1}\)) uniformly in volume and along the tuned tower, especially for intermediate non-Wilson laws, is not proved; the all-\(f\) strong-coupling upper bound matching the exact trial \(\Theta(\beta_W^2/n^4+\beta_W^4/n^2)\) is `PROOF SKETCH WITH GAPS`. No actual-Wilson counterexample is known.

---

## 1. Proofs of the new exact inequalities

**Set-up.** Let \(R:=D^{-1/2}C^*A^{-1}CD^{-1/2}\ge0\) and \(Q_{\rm op}:=S^{-1/2}CD^{-1}\). \(R\) and \(H=A^{-1/2}CD^{-1}C^*A^{-1/2}\) have the same nonzero eigenvalues, so \(\|R\|=\kappa\). The Woodbury identity gives
\[
(T^{-1})_{vv}=D^{-1/2}(I-R)^{-1}D^{-1/2},\qquad
Q_{\rm op}^*Q_{\rm op}=D^{-1/2}R(I-R)^{-1}D^{-1/2}.
\]
Hence
\[
\alpha=\|D^{-1/2}(I-R)^{-1}D^{-1/2}\|,\qquad
\|Q_{\rm op}\|^2=\|D^{-1/2}R(I-R)^{-1}D^{-1/2}\|.
\]
Moreover \(\delta^2=\|Q_{\rm op}^*S^{-1/2}B_c^{1/2}\|^2\le\|Q_{\rm op}\|^2\beta\).

- **Bound (0.1).** Since \(0\le R\le\kappa I\) and \(R\) commutes with \((I-R)^{-1}\ge0\), \(R(I-R)^{-1}\le\kappa(I-R)^{-1}\). Sandwiching by \(D^{-1/2}\) gives \(Q_{\rm op}^*Q_{\rm op}\le\kappa\,D^{-1/2}(I-R)^{-1}D^{-1/2}\), so \(\|Q_{\rm op}\|^2\le\alpha\kappa\), and \(\delta^2\le\alpha\beta\kappa\).
- **Sandwich (0.2).** \((I-R)^{-1}\ge I\) gives \((T^{-1})_{vv}\ge D^{-1}\), so \(\alpha\ge\alpha_D\). \((I-R)^{-1}\le(1-\kappa)^{-1}I\) gives \((T^{-1})_{vv}\le(1-\kappa)^{-1}D^{-1}\le(1-\kappa)^{-1}\alpha_D I\), so \(\alpha\le\alpha_D/(1-\kappa)\). Thus \(\alpha(1-\kappa)\le\alpha_D\le\alpha\).
- **Domination of prior bounds.** \(\alpha\beta\kappa\le\alpha_D\beta\kappa/(1-\kappa)\) by (0.2); \(\alpha_D\beta\kappa/(1-\kappa)\le\alpha\beta\kappa/(1-\kappa)\); and \(\beta\le\beta_0/(1-\kappa)\) (from \(S\ge(1-\kappa)A\)) gives \(\alpha_D\beta\kappa/(1-\kappa)\le\alpha_D\beta_0\kappa/(1-\kappa)^2\).
- **Fibre-excess (0.3).** \((T^{-1})_{vv}=D^{-1}+Q_{\rm op}^*Q_{\rm op}\) and \(\lambda_{\max}(X+Y)\ge\lambda_{\max}(Y)+\lambda_{\min}(X)\) give \(\alpha\ge\|Q_{\rm op}\|^2+1/\lambda_{\max}(D)\); combine with \(\delta^2\le\|Q_{\rm op}\|^2\beta\).
- **Branches (0.4)-(0.5).** The tangent bound is report (1.5). With \(a=1/C_A\), \(r=a\alpha_D\), \(D-aI\succeq(1-r)D\), so \(\kappa_a:=\|A^{-1/2}C(D-aI)^{-1}C^*A^{-1/2}\|\le\kappa/(1-r)\) and \(S_a\ge(1-\kappa_a)A\), giving \(C_B^{\min}(C_A)\le\beta_0/(1-\kappa/(1-r))\). Also \(K_a:=C(D-aI)^{-1}C^*\preceq(1-r)^{-1}K\) with \(K=CD^{-1}C^*=A-S\), so \(S_a=S-(K_a-K)\succeq S-\frac{r}{1-r}K\); since \(K\preceq\frac{\kappa}{1-\kappa}S\), \(S_a\succeq(1-c_3)S\) with \(c_3=\frac{r\kappa}{(1-r)(1-\kappa)}\), giving \(C_B^{\min}(C_A)\le\beta/(1-c_3)\). For (0.5): \(c_3/(1-c_3)=\alpha_D\kappa/[C_A(1-\kappa)-\alpha_D]\), and (0.1) plus (0.2) yield
  \(\delta^2/[\beta(C_A-\alpha)]\le\alpha\kappa/(C_A-\alpha)\le\alpha_D\kappa/[C_A(1-\kappa)-\alpha_D]=c_3/(1-c_3)\), hence the first inequality; the second is \(\beta(1-\kappa)\le\beta_0\).

---

## 2. Exact 4×4 certificate and checks

The block is
\[
T=\begin{pmatrix}
23/40&3/20&1/10&-3/40\\
3/20&27/40&-1/8&3/40\\
1/10&-1/8&29/40&-1/10\\
-3/40&3/40&-1/10&7/10
\end{pmatrix},\quad
B_c=\begin{pmatrix}3/5&0\\0&7/10\end{pmatrix},\quad C_A=2.
\]
Independent pure-stdlib exact `Fraction` code certifies: \(T>0\), \(T\le I\), \(B_c>0\), \(I-B_c>0\), \(S_0>0\); exact rational brackets for \(\alpha,\alpha_D,\beta,\beta_0,\kappa,\delta^2,C_B^{\min}(2)\) as in §0 (bisection only with exact Sylvester tests \(tI-M\succ0\), \(tS-B_c\succ0\), no floating-point positivity decisions); direct \(S_{1/2}-\frac12B_c\succ0\); and the valid rational lower bound above. It also confirms the report direction error (`2.067735755` exceeds the true value `2.06420625073`) and reproduces the report interval table and report rational certificate.

Exact checks total **226 PASS / 0 FAIL** (pure Python 3 stdlib, `fractions.Fraction`): scalar identities; 8 deterministic random rational blocks for bounds, sandwich, branch dominance and exact PD certificates; 4×4 certificates; rank-one, D-anisotropy, report 2×2, report fixed/shrinking-margin, report sublinear examples; fixed-margin closure constants.

---

## 3. Credits and external comparators

- **Predecessors (internal, read-only):** research notes `H2_INTERPOLATION.md` (report), `H2_CROSS.md` (report), `H2_CROSS_BOUND.md` (report), `SDPI_DELTA_SCALING.md` (report), and report (sharpened bound), report (fibre/defect-excess bounds), report (scalar parameterization, counterexamples), report (repaired interval certificate), report (quantifier/consumer chain), report (threshold dichotomy), report/144 (red-team/referee), report (synthesis).
- **rStation** (<https://rstation.ai/problems/yang_mills/papers>; AI-generated preprints, unrefereed, no explicit licence found, cite only): papers #2 (corner Hessian inequality \(|\mathrm{Hess}\sum_p\operatorname{ReTr}U_p|\le4d\), claimed 4D SU(2) \(\beta_W<1/8\)) and #11 (gauge-orbit forced Hessian, claimed \(\beta_W<9/56\)) are strong-coupling LSI comparators, not inputs to this report; their constants were not independently replayed here.
- **Yi Yu**, Zenodo 25530047 (DOI 10.5281/zenodo.25530047; no licence on record, cite only; unrefereed): exact rational plaquette-bound certificates at \(\beta=6\); our exact-rational-certificate/checker workflow follows the same verification style, without using their code or numbers.
- **Public context only (no math input):** Shoal `shoal/yang-mills-mass-gap` issues #8 and #11; OpenAI `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0); Alpöge-Sussman `ethanwsussman/Yang--Mills-LLM-experiment` (cite only, no licence file); Goldstein-Guevara `marikgoldstein/qed3-mass-gap` (Apache-2.0); A. Francescato, Hexagon `2612.00919v3`/`2612.03348v2` (CC-BY-4.0); T. Grover arXiv:2611.07400; OpenAI Haldane gap (Sept 24, 2026); J. Piazza & H. Shen arXiv:2610.35286; H. Shen arXiv:2611.39042; R. Nissim arXiv:2510.22788; T. Misumi arXiv:2612.00849. None is a 4D SU(2) Wilson weak-coupling mass-gap proof.

**Reproducibility:** all code and logs are in `[internal archive]` (`w37_167_checks.py`, `checks.log`; `REPORT.md` has full proofs and tables). Run `python3 w37_167_checks.py` from that directory.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
