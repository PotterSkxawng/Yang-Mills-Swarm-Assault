# report - B1 Breach-Direct: Wall bridges `SC-W`/`FT-W`, sharp level-uniform constants, exact trace budgets, and finite-group pure-link separators

**Slot:** report (Opening 38, B1 Breach-Direct) · **Date:** 2026-12-23
**Labels:** `PROVED` (exact algebra/finite check under displayed hypotheses), `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE` (stated constrained class), `QUOTE`, `OPEN`.

---

## 0. Verdict at a glance

1. **Actual finite-\(\beta\) 4D SU(2) Wilson: both wall bridges remain `OPEN`; no Clay/mass-gap claim.** `SC-W` (`E/FVC ⇒ (H2)`) and `FT-W` (`(H2)+BP_loc ⇒ E/FVC`) are not proved or refuted for the actual tuned Wilson tower. Every new theorem below is either (i) exact algebra/finite arithmetic for the abstract bridge forms, or (ii) a `PROVED` separator in a constrained pure-link class. None closes `E`, `(H1)`, `(H2)_diag`, `P`, or the mass gap.

2. **Sharpened level-uniform Gram closure (`PROVED`; replaces loose constants in earlier working reports).** Under the usual level-uniform hypotheses at coarse side \(n\), \(n'=2n\),
   \[
   \alpha\le C_A^0-m,\qquad \beta_0\le1+\frac{K_0}{n},\qquad \kappa\le\frac{K_1}{n},\qquad \kappa<1,
   \]
   the Gram criterion holds with the explicit sharpened sufficient constant
   \[
   \boxed{\ C_B\le R_n:=\frac{\beta_0}{1-\kappa}\left(1+\frac{(C_A^0-m)\kappa}{m(1-\kappa)}\right)
   =1+\frac{K_{\rm lead}}{n}+O(n^{-2}),\qquad
   K_{\rm lead}=K_0+K_1+\frac{(C_A^0-m)K_1}{m}.\ }
   \tag{0.1}
   \]
   This improves report's \(K=K_0+2K_1+4C_A^0K_1/m\). In rate form on the coarse side, \(\beta_j-1\le K_\beta/n\), \(\delta_j^2\le K_\delta/n\) need only \(K=K_\beta+K_\delta/m\), not \(K_\beta+2K_\delta/m\) as printed in report. An explicit scalar \(2\times2\) block family attains \(\alpha,\beta_0,\kappa\) exactly and requires \(C_B=\beta_0/(1-\kappa)(1+\alpha\kappa/m)\), so the leading coefficient \(K_{\rm lead}\) is sharp up to \(O(n^{-2})\). Re-optimizing the margin-scale trade-off with the improved constant gives \(K_1^*=n_0(1-a)^2/[4(1+a)]\) (four times report's threshold) and raises the quoted \(\varpi_{\max}\) at \((K_0,K_1,n_0,a)=(0,1,2,0)\) from \(1.857\times10^{-4}\) to \(7.574\times10^{-2}\) (`>400×`). All of this is `PROVED` algebra conditional on the same open `(M1)-(M2)` Wilson inputs.

3. **Repaired total-trace/FVC budget forms are exact and sharp (`PROVED` algebra).** With \(f(x)=2\log(1+x)-\log(1+x^2)\) and weights \((8,4,2,1)\), the total-trace/full-gap repaired bridge `FT-W^rep` is sufficient for `E`: full gap \(\Delta_i\ge m_i\), total excited trace \(\theta_i(t_{*,i})\le\Theta_i\), and
   \[
   \sum_{i=0}^3w_i\,2\log\!\bigl(1+\Theta_i e^{-m_i(\ell_0-t_{*,i})}\bigr)\le\frac{2}{137},
   \qquad\text{or uniformly}\qquad \Theta e^{-m(\ell_0-t_*)}\le\eta_*:=e^{1/2055}-1.
   \tag{0.2}
   \]
   The uniform condition is sufficient, **not necessary**: a weight-1 torus with excited trace \(X=0.007\) gives \(D\le0.013902<2/137\) while \(X/\eta_*\approx14.38\). Four rational-spectrum counterexamples separate every literal/repaired clause: missing scale budget (A, \(D\approx8.8168\)), zero-flux vs total trace (B, \(D\approx29.9483\)), zero-flux vs full gap (C, \(D\approx8.8168\)), and uniform vs weighted budget (D, passes). All are exact `COUNTEREXAMPLE` in the abstract positive-transfer class, not Wilson.

4. **New exact multiplicity-sharpened trace budget (`PROVED`).** For any sector decomposition with at most \(M_a\) excited eigenvalues in sector \(a\) and sector trace \(X_a=\theta_a(\ell_0)\),
   \[
   \theta_a(2\ell_0)\ge \frac{X_a^2}{M_a},\qquad
   b\le 2\log\!\Bigl(1+\sum_aX_a\Bigr)-\log\!\Bigl(1+\sum_a\frac{X_a^2}{M_a}\Bigr),
   \tag{0.3}
   \]
   with equality when each sector's eigenvalues are equal. Hence uniform gap \(m\) plus uniform multiplicity ceiling \(M\) replaces the log-only budget of report by the exact inequality \(\sum_iw_i[2\log(1+X_i)-\log(1+X_i^2/M_i)]\le2/137\), \(X_i=\Theta_i e^{-m_i\tau_i}\). Certified rational brackets reproduce all single-mode thresholds: \(M=1,2,4,8,16,64,1000\) need \(\Delta S\ge7.627544,8.320813,9.014021,9.707199,10.400361,11.786667,14.535543\). Also verified: \(f'(t)=2(1-t)/[(1+t)(1+t^2)]\), correcting the printed square in report.

5. **Finite-group pure-link separators in both directions, with exact-zero sharpening (`PROVED` in constrained pure-link classes; `COUNTEREXAMPLE` there).**
   - **Reverse (`(H2)+BP_loc ⇏ E`):** for any finite group \(G\), the flat-constraint Haar refinement has exact `(H2)` constants \((1,1,1)\), \(BP_{\rm loc}(n_k,1)\) with \(\varepsilon=(n_0/L_0)^4\), but \(D=15\log(N_G/|G|)\), \(N_G=|\mathrm{Hom}(\mathbb Z^4,G)|\), and fails `BP` and `(H1)`. Certified new/sample values: \(\mathbb Z_2:31.1916\), \(\mathbb Z_3:49.4376\), \(\mathbb Z_4:62.3832\), \(S_3:126/6=21,\ D=45.6678\), \(D_4,Q_8:736/8=92,\ D=67.8268\), \(A_4:576/12=48,\ D=58.0680\), \(\mathbb Z_8:93.5749\), \(2T:244,\ D=82.4575\) (`QUOTE` report for \(2T\)). The single-orbit control gives all conditions and \(D=-15\log|G|<0\) (loses RP; no counterexample to `(H1)+(H2)+BP_loc ⇒ E`).
   - **Forward (`E+FVC+(H1)+RP/rank-one transfer ⇏ (H2)_diag` and `⇏ BP`):** report's hidden-holonomy construction works for every nontrivial finite group \(G\) using any real class function \(g=\operatorname{Re}\chi\), \(\operatorname{Var}(g)=v>0\). New exact sharpening: for every cube \(V_x\), either it misses slice \(x_0=1\) or an unaffected line exists because \(n'^2<M^2/4\le(1-b^{-2})M^2=|S|\); hence \(P_xf_4=f_4\) a.s., \(E'^{4D}_{n'}(f_4)=0\), full fine `BP(n',ϖ)` fails for every \(\varpi>0\), and the split forces \(v/C_A\le0\), i.e. \(C_A=+\infty\). This upgrades report's \(C_A\ge(1-b^{-2})L/n\) bound and extends report's exact-zero result to all finite groups. Exact character variances checked: \(Q_8\) 1D and 2D irreps \(=1\); \(S_3\) sign and standard \(=1\); \(\mathbb Z_q\) real fundamental \(=1/2\) for \(q\ge3\), \(=1\) for \(q=2\).

6. **External scope audit (from verified report findings; no external bridge input).** an external public claim October package (`yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6`, Apache-2.0) proves a Wightman QFT from 4D Wilson lattice for all simple compact \(G\), with no unique infinite-volume limit and no mass gap; it supplies no estimate for `E`, FVC, `(H1)`, `(H2)_diag`, `FT-W`, or `SC-W`. Alpöge-Sussman (`ethanwsussman/Yang--Mills-LLM-experiment`, no licence - **cite only, no copying**) is SU(2), subsequential, one observable, OS axioms, no gap; not bridge input. Cohen's "One phase or many?" Lean equivalences (one phase ↔ clustering ↔ unique heat-invariant vector ↔ character-space singleton) sit at the existence/uniqueness layer and do not settle uniqueness or supply a gap; the separator hierarchy confirms they are not interchangeable with `(H2)_diag` or `FT-W`. No external result found by report closes or bounds `E`, `(H1)`, `(H2)`, or `P`.

7. **Checks:** `checks.py` is pure stdlib, deterministic, exact `Fraction`/rational-interval arithmetic plus exact finite-group enumeration; `checks.log` records all PASS lines. No actual-Wilson estimate is claimed.

---

## 1. Pinned objects and hypotheses

- **mass-gap route / `E` (`QUOTE`, earlier working reports/report).** On the four transverse tori \(T_i(S)\) of box \(S=\ell_0\), normalized positive transfer matrices with simple vacuum eigenvalue \(1\),
  \[
  D_N(h;S)=16\log Z_N(S)-\log Z_N(2S)=\sum_{i=0}^3w_i\,b_i,\quad w=(8,4,2,1),
  \]
  \[
  b_i=2\log(1+\theta_i(S))-\log(1+\theta_i(2S))\ge0,\quad
  \theta_i(t)=\operatorname{Tr}\!\bigl(T_i^{t/a_N}P_{0,i}\bigr)=z_i(t)+\varphi_i(t).
  \]
  \(z_i\) is neutral/zero-flux trace, \(\varphi_i\) nonzero-flux trace, \(\theta_i\) total. `E`: \(\exists\ell_0,K\) with \(D_N(h;\ell_0)\le D_*:=2/137\) for all \(N\ge K\). Full gap \(\Delta_i=\min(\Delta_{0,i},\Delta_{\rm flux,i})\).
- **mass-gap routeI / split.** \(S(n',n;C_A,C_B)\): \(\mu'(\operatorname{Var}(f|c))/C_A+E^c_n(F_f)/C_B\le E'_{n'}(f)\) for all real gauge-invariant \(f\), \(F_f\circ c=E[f|c]\); `(H2)_diag`: uniform \(C_{A,j}\le C_A\), \(\prod_{i=j}^kC_{B,i}\le\Gamma<\infty\) on \(n_j=2^jn_0\). `(H1)`: coarse `BP(n_0,\varpi_0)`. `BP_loc`: local cube-chain contraction.
- **SDPI/Gram data (`QUOTE`, report `SDPI_GRAM_CLOSE`).** On mean-zero \(L^2(\mu')\), \(A(f)=\mu'(\operatorname{Var}(f|c))\), \(B(f)=E^c_n(F_f)\), \(E(f)=E'_{n'}(f)\), Riesz block \(T=\begin{pmatrix}A&C\\C^*&D\end{pmatrix}\), \(S=A-CD^{-1}C^*\). With \(\alpha=\|T^{-1/2}T_AT^{-1/2}\|\), \(\beta=\|T^{-1/2}T_BT^{-1/2}\|\), \(\delta^2=\|T_AT^{-1}T_B^{1/2}\|^2\),
  \[
  \alpha=\|T^{-1/2}T_AT^{-1/2}\|,\quad \beta=\lambda_{\max}(B_c,S),\quad \delta^2=\|T_AT^{-1}T_B^{1/2}\|^2;\qquad
  (C_A-\alpha)(C_B-\beta)\ge\delta^2.
  \]
  With \(\beta_0=\|A^{-1/2}B_cA^{-1/2}\|\), \(\kappa=\|A^{-1/2}CD^{-1}C^*A^{-1/2}\|<1\): \(\beta\le\beta_0/(1-\kappa)\), \(\delta^2\le\alpha\beta\kappa/(1-\kappa)\). These are exact; only the subsequent constants in earlier working reports are loosened.

---

## 2. Level-uniform constants: sharpened Gram closure (`PROVED` algebra)

### 2.1 Exact sufficient constant \(R_n\)

**Theorem 2.1 (`PROVED`, algebra).** At a dyadic step with coarse side \(n\), fine side \(n'=2n\), suppose uniformly in level/torus/cutoff/tuning
\[
\text{(\(\alpha\)) }\alpha\le C_A^0-m,\qquad
\text{(B1) }\beta_0\le1+\frac{K_0}{n},\qquad
\text{(B2) }\kappa\le\frac{K_1}{n},\quad \kappa<1,
\]
with \(m>0\), \(C_A^0>1\), \(K_0,K_1\ge0\). Put \(a_+:=C_A^0-m\) and
\[
R_n:=\frac{\beta_0}{1-\kappa}\left(1+\frac{a_+\kappa}{m(1-\kappa)}\right).
\tag{2.1}
\]
Then:
1. \(S(n',n;C_A^0,R_n)\) holds at this step;
2. if \(a_+,\kappa,\beta_0\) are level-uniform, \(\prod_{j=1}^k R_{n_{j-1}}\le\exp\!\bigl(\sum_{j=1}^k(R_{n_{j-1}}-1)\bigr)<\infty\), and with \(K_{\rm lead}=K_0+K_1+a_+K_1/m\),
   \[
   R_n=1+\frac{K_{\rm lead}}{n}+O(n^{-2}).
   \tag{2.2}
   \]
   Specifically the exponential majorant \(C_B=1+K/n\) with \(K=K_{\rm lead}\) gives product \(\le\exp(2K/n_0)\) for all large enough starting level (and exact \(R_n\) is valid at every level with \(\kappa<1\)).

*Proof.* Since \(\alpha\le a_+\) and \(C_A^0-\alpha\ge m\),
\[
\delta^2\le\frac{\alpha\beta\kappa}{1-\kappa}\le\frac{a_+\beta\kappa}{1-\kappa},\qquad
\beta+\frac{\delta^2}{C_A^0-\alpha}\le
\beta\left(1+\frac{a_+\kappa}{m(1-\kappa)}\right)
\le\frac{\beta_0}{1-\kappa}\left(1+\frac{a_+\kappa}{m(1-\kappa)}\right)=R_n,
\]
so \((C_A^0-\alpha)(R_n-\beta)\ge\delta^2\); Gram applies. For the product, \(\log(1+x)\le x\), \(\sum_j1/n_{j-1}\le2/n_0\), and \(R_n-1\le K_{\rm lead}/n+O(n^{-2})\).∎

### 2.2 Sharpness of \(K_{\rm lead}\)

**Proposition 2.2 (`PROVED`, algebra; scalar \(2\times2\) family).** On \(\mathbb R^2\) with coarse/vertical splitting, take
\[
T=\begin{pmatrix}1&C\\ C&d\end{pmatrix},\quad B_c=\begin{pmatrix}B_c&0\\0&0\end{pmatrix},\quad
T_A=\begin{pmatrix}0&0\\0&1\end{pmatrix},\quad C^2=\kappa d,\quad d>0.
\]
Then
\[
\alpha=\frac{1}{d-C^2}=\frac{1}{d(1-\kappa)},\qquad
\beta_0=B_c,\qquad \beta=\frac{B_c}{1-\kappa},\qquad
\delta^2=\frac{C^2B_c}{d^2(1-\kappa)^2}=\alpha\beta\kappa.
\]
For any \(m>0\), choosing \(d=1/[(C_A^0-m)(1-\kappa)]\) yields \(\alpha=C_A^0-m\), and Gram equality gives the exact minimum
\[
C_B^{\min}=\beta+\frac{\delta^2}{m}
=\frac{\beta_0}{1-\kappa}\left(1+\frac{(C_A^0-m)\kappa}{m}\right)
=1+\frac{K_{\rm lead}}{n}+O(n^{-2}).
\tag{2.3}
\]
Consequently no level-uniform sufficient bound \(C_B=1+K/n\) based on \((\alpha,\beta_0,\kappa)\) can have \(K<K_{\rm lead}\); report's \(K=K_0+2K_1+4C_A^0K_1/m\) is strictly larger (at \(K_0=0,K_1=u=m=1\): \(10\) versus \(2\)), and its extra factor \(1/(1-\kappa)\) in \(R_n\) versus \(C_B^{\min}\) is \(O(n^{-2})\), so the leading coefficient is unchanged and sharp.

### 2.3 Rate form and margin-scale optimization

**Rate form (`PROVED`).** On coarse side \(n\), if \(\alpha\le C_A^0-m\), \(\beta\le1+K_\beta/n\), \(\delta^2\le K_\delta/n\), then
\[
C_B=1+\frac{K}{n},\qquad K:=K_\beta+\frac{K_\delta}{m}
\tag{2.4}
\]
suffices: \(m(C_B-\beta)\ge K_\delta/n\ge\delta^2\). This removes the factor \(2\) in report's printed \(K_\beta+2K_\delta/m\) under its own coarse-side convention. If rates are stated against the fine side \(n'=2n\), convert \(K_\beta\mapsto K_\beta/2\), \(K_\delta\mapsto K_\delta/2\) first; in terms of \(n'\) the same sum \(K_\beta'+K_\delta'/m\) appears, so mixing \(n\) and \(n'\) conventions is the source of the factor-2 ambiguity.

**Margin-scale optimum (`PROVED` algebra, `NUMERICAL` table).** Parametrize \(C_A^0=u=1+a+m\), fix the level-uniform \(\alpha\)-bound \(b:=1+a=C_A^0-m\), and use \(K=K_0+K_1+bK_1/m\). Then
\[
\varpi(u)=\min\!\Bigl(\frac12,\frac1u\Bigr)\exp\!\Bigl(-\frac{2(K_0+K_1+bK_1/(u-b))}{n_0}\Bigr).
\tag{2.5}
\]
For \(u\ge2\), the stationary equation is
\[
m^2=c(m+b),\qquad c:=\frac{2bK_1}{n_0},\qquad
m^*=\frac{c+\sqrt{c^2+4cb}}{2}.
\tag{2.6}
\]
The boundary/interior threshold \(m^*=2-b\) (\(0\le a<1\)) is
\[
\boxed{\ K_1^*=\frac{n_0(1-a)^2}{4(1+a)}\ }
\tag{2.7}
\]
(four times report's \(n_0(1-a)^2/[16(1+a)]\)). For \(K_1\le K_1^*\): \(u=2\), \(m=1-a\), \(K=K_0+K_1+(1+a)K_1/(1-a)\), \(\varpi_{\max}=\frac12e^{-2K/n_0}\). For \(K_1>K_1^*\) (or \(a\ge1\)): \(m=m^*\), \(u=1+a+m^*\), \(K=K_0+K_1+(1+a)K_1/m^*\), \(\varpi_{\max}=\min(1/2,1/u)e^{-2K/n_0}\).

Table (all rows verified against independent golden-section maximization to `<1e-9` in `checks.log`):

| \(K_0\) | \(K_1\) | \(n_0\) | \(a\) | \(K_1^{*,\rm new}\) | \(m_{\rm opt}\) | \(u_{\rm opt}=C_A^0\) | \(K_{\rm opt}\) | \(\varpi_{\max}\) |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 0 | 0.00 | 2 | 0 | 0.5000 | 1.0000 | 2.0000 | 0.0000 | `5.000000e-01` |
| 0 | 0.10 | 2 | 0 | 0.5000 | 1.0000 | 2.0000 | 0.2000 | `4.093654e-01` |
| 0 | 0.125 | 2 | 0 | 0.5000 | 1.0000 | 2.0000 | 0.2500 | `3.894004e-01` |
| 0 | 0.25 | 2 | 0 | 0.5000 | 1.0000 | 2.0000 | 0.5000 | `3.032653e-01` |
| 0 | 1 | 2 | 0 | 0.5000 | 1.6180 | 2.6180 | 1.6180 | `7.573933e-02` |
| 0 | 1 | 4 | 0 | 1.0000 | 1.0000 | 2.0000 | 2.0000 | `1.839397e-01` |
| 0 | 2 | 4 | 0 | 1.0000 | 1.6180 | 2.6180 | 3.2361 | `7.573933e-02` |
| 0 | 4 | 2 | 0 | 0.5000 | 4.8284 | 5.8284 | 4.8284 | `1.372427e-03` |
| 1 | 1 | 2 | 0 | 0.5000 | 1.6180 | 2.6180 | 2.6180 | `2.786294e-02` |
| 0 | 1 | 2 | 0.5 | 0.0833 | 2.4271 | 3.9271 | 1.6180 | `5.049289e-02` |
| 0 | 1 | 2 | 1.0 | 0.0000 | 3.2361 | 5.2361 | 1.6180 | `3.786967e-02` |

Example comparison: at \((K_0,K_1,n_0,a)=(0,1,2,0)\), report reports \(\varpi_{\max}=1.857\times10^{-4}\); (2.5)-(2.7) gives \(m=\varphi\), \(u=\varphi+1\), \(K=\varphi\), \(\varpi_{\max}=(\varphi+1)^{-1}e^{-\varphi}=0.0757393\ldots\), a factor `407.8` improvement. Conditional on the same open `(M1)-(M2)` (all-\(f\) \(\beta_0\le1+K_0/n\), \(\kappa\le K_1/n\) uniformly along all intermediate laws), the resulting gap lower bound improves by the same factor; actual-Wilson inputs remain `OPEN`.

---

## 3. Repaired total-trace/FVC budget forms and exact trace budgets

### 3.1 Repaired `FT-W` distribution (`PROVED` implication; actual Wilson `OPEN`)

**`FT-W^rep` (total-trace, full-gap, explicit budget).** There exist \(\ell_0\in2M_{\rm B}\mathbb N\), \(K\), \(t_*<\ell_0\), \(m>0\), \(0\le\Theta<\infty\) such that for all \(N\ge K\) and each of the four transverse tori \(\mathbb T_i(\ell_0)\):
\[
\Delta_i=\min(\Delta_{0,i},\Delta_{{\rm flux},i})\ge m,\qquad
\theta_i(t_*)=z_i(t_*)+\varphi_i(t_*)\le\Theta,
\tag{FT-W^rep}
\]
and either the sharp weighted budget (2.9), the uniform budget (2.10), or directly \(D_N(h;\ell_0)\le2/137\). More generally per-torus constants \(m_i,\Theta_i,t_{*,i}\) are allowed.

**Per-torus weighted budget.** If \(\theta_i(t_{*,i})\le\Theta_i\), \(\Delta_i\ge m_i\) and \(t_{*,i}<\ell_0\), then \(\theta_i(\ell_0)\le\Theta_i e^{-m_i(\ell_0-t_{*,i})}\), and since \(\theta_i(2\ell_0)\ge0\),
\[
b_i=2\log(1+\theta_i(\ell_0))-\log(1+\theta_i(2\ell_0))
\le2\log(1+X_i),\qquad X_i:=\Theta_i e^{-m_i(\ell_0-t_{*,i})}.
\tag{2.8}
\]
Thus
\[
\sum_iw_i\,2\log(1+X_i)\le\frac{2}{137}
\quad\Longrightarrow\quad D\le\frac{2}{137}\quad\Longrightarrow\quad E.
\tag{2.9}
\]
In the uniform case \(X_i=X=\Theta e^{-m(\ell_0-t_*)}\), \(\sum_iw_i=15\), so \(30\log(1+X)\le2/137\), equivalently
\[
\Theta e^{-m(\ell_0-t_*)}\le\eta_*:=e^{2/(137\cdot30)}-1=e^{1/2055}-1=4.867364226148\times10^{-4}.
\tag{2.10}
\]
A split neutral/flux version replaces \(X_i\) by
\[
X_i=\Theta_i^{(0)}e^{-m_i^{(0)}(\ell_0-t_{*,i}^{(0)})}
+\Phi_i^{(f)}e^{-\Delta_i^{(f)}(\ell_0-t_{*,i}^{(f)})}
\tag{2.11}
\]
if \(z_i(t_0)\le\Theta_i^{(0)}\), \(\Delta_{0,i}\ge m_i^{(0)}\), \(\varphi_i(t_f)\le\Phi_i^{(f)}\), \(\Delta_{{\rm flux},i}\ge\Delta_i^{(f)}\); this matches FVC Theorem 2.2's split package (`QUOTE` report; proof is the same \(b_i\le2\log(1+\theta_i(\ell_0))\) bound). Sufficiency of (2.9)/(2.10) is `PROVED` via FVC Corollary 2.3; actual-Wilson verification of its hypotheses is `OPEN`.

### 3.2 Sharpness of the total-trace budget and multiplicity refinement (`PROVED`)

For a finite positive spectrum with excited eigenvalues \(\{\lambda_j\}\), put \(x_j=\lambda_j^{S}\) and \(X=\sum_jx_j=\theta(S)\). Then
\[
\theta(2S)=\sum_jx_j^2,\qquad
\frac{X^2}{M}\le\sum_jx_j^2\le X^2
\tag{2.12}
\]
whenever at most \(M\) excited eigenvalues are nonzero. The upper bound gives \(b\ge f(X)=2\log(1+X)-\log(1+X^2)\) (the FVC lower envelope); the lower bound gives the sharp upper budget
\[
b\le B_M(X):=2\log(1+X)-\log\!\Bigl(1+\frac{X^2}{M}\Bigr).
\tag{2.13}
\]
Equality \(B_M(X)=\theta(2S)\) holds exactly when all \(M\) eigenvalues are equal (\(\lambda_j=(X/M)^{1/S}\)). Letting \(M\to\infty\) with fixed \(X\) (spreading eigenvalues, e.g. equal \(M\)-fold degeneracy at smaller \(\lambda\) with \(M\lambda^S=X\)) shows \(B_M(X)\uparrow2\log(1+X)\); the right side of (2.8) is sharp as a supremum over finite positive spectra but not attained at finite \(M\). More generally, if the excited spectrum splits into sectors \(a=1,\dots,r\) (neutral, electric flux, twist sectors) with \(M_a\) eigenvalues and trace \(X_a=\theta_a(S)\), then \(\theta(2S)=\sum_a\sum_jx_{a,j}^2\ge\sum_aX_a^2/M_a\), and
\[
b\le2\log\!\Bigl(1+\sum_aX_a\Bigr)-\log\!\Bigl(1+\sum_a\frac{X_a^2}{M_a}\Bigr),
\tag{2.14}
\]
with equality for equal eigenvalues within each sector. This refines report Lemma 3.2: instead of the log-only bound \(D\le30\log(1+Me^{-mS})\), the exact multiplicity-sharpened sufficient condition for identical tori of weight sum 15 is
\[
15\Bigl[2\log(1+X)-\log\!\Bigl(1+\frac{X^2}{M}\Bigr)\Bigr]\le\frac{2}{137},
\qquad X=\Theta e^{-m(\ell_0-t_*)}.
\tag{2.15}
\]
In the single-mode/gap form \(X=Me^{-\Delta S}\), (2.15) is exactly the equation solved in report; our certified brackets in §3.4 confirm it.

### 3.3 Literal vs repaired `FT-W`: exact rational-spectrum counterexamples

All examples are finite positive transfer spectra with simple vacuum eigenvalue \(1\), diagonal/invariant transfer; not actual Wilson. They use rational eigenvalues \(\lambda=1/2\) (energy \(\log2\)) so every value is checked by rational \(\log\) bounds in `checks.py` §C.

- **A - missing FVC scale budget (refuted even with total trace).** Each torus has vacuum plus one neutral excitation \(\lambda=1/2\). Choose \(\ell_0=1\), \(t_*=0\), \(m=1/2\), \(\Theta=1\). Full gap \(\log2\ge m\), \(z_i(t_*)=\theta_i(t_*)=1\le\Theta\), so every literal clause of the abbreviated `FT-W` holds. Yet \(D=15\,[2\log(3/2)-\log(5/4)]=8.816800\ldots\gg2/137\) (ratio `603.9`). Repaired condition rejects it: \(X=e^{-1/2}=0.6065\gg\eta_*\), \(30\log(1+X)=14.222\gg2/137\).
- **B - zero-flux trace vs total trace.** Zero neutral excitations (\(z_i\equiv0\)); seven flux excitations \(\lambda=1/2\) per torus. Choose \(\ell_0=1,t_*=0,m=1/2,\Theta=0\). Then \(z_i(t_*)=0\le\Theta=0\) and full gap \(\log2\ge1/2\), so the literal condition with \(z_i\) and even the FVC budget written for \(z_i\) pass trivially; yet \(\theta_i(t_*)=\theta_i(0)=7\), \(D=15\,[2\log(9/2)-\log(11/4)]=29.948308\ldots\gg2/137\) (ratio `2051.5`). Any repair must control the total trace/flux sector.
- **C - zero-flux gap vs full gap.** Vacuum only in zero-flux sector (\(\Delta_{0,i}=\infty\)), one flux excitation \(\lambda=1/2\) per torus. Choose \(\ell_0=1,t_*=0,m=1/2,\Theta=1\). Then zero-flux gap \(\infty\ge m\), total \(\theta_i(t_*)=1\le1\), but full gap is \(\log2\) and \(D=8.816800\ldots\gg2/137\). "Gap" must mean the full gap \(\Delta_i\) (or both neutral and flux gaps must be stated).
- **D - uniform budget is not necessary.** Only the weight-1 torus is excited, with one excitation \(\lambda=7/1000\) (all other tori vacuum; negligible energy gap \(\log(1000/7)\)). At \(\ell_0=1\), \(\theta_1(1)=0.007\), \(\theta_1(2)=4.9\times10^{-5}\), so \(D\le f(0.007)=0.0139022<2/137=0.0145985\), hence `E` holds; but \(X=0.007>\eta_*=0.0004867\) by factor `14.38`, so the uniform sufficient condition (2.10) fails while the exact per-torus weighted condition (2.9) passes. Use (2.9) for sharp statements; (2.10) is a convenient uniform corollary.

The exponential-A variant of report (\(\lambda=e^{-1}\), \(\ell_0=1,t_*=1/2,m=1,\Theta=1\), \(D=7.493930\ldots\)) is re-verified alongside these rational versions; no contradiction with report/285/287.

### 3.4 Certified trace constants (`PROVED` arithmetic)

Using exact rational `ln` interval bounds (`terms=34`, tail geometric; `checks.py`), the roots of \(f(t_i)=2/(137w_i)\), of \(30\log(1+\eta)=2/137\), and of \(b_M(\theta_c)=2/2055\) are bracketed with width \(\le2\times10^{-12}\) (certified rational intervals in `checks.log`):

| torus \(i\) | \(w_i\) | \(t_i=f^{-1}(2/(137w_i))\) | \(\log(1/t_i)\) |
|---:|---:|---|---:|
| 0 | 8 | `0.000913242517...` | 6.99850909 |
| 1 | 4 | `0.001828157642...` | 6.30444657 |
| 2 | 2 | `0.003663036489...` | 5.60946283 |
| 3 | 1 | `0.007353207196...` | 4.91261871 |

Uniform \(\eta_*=4.867364226148\ldots\times10^{-4}\); \(1/\eta_*=2054.50004\ldots\); \(30\log(1+\eta_*)=2/137\) certified from both sides. Multiplicity-sharpened roots of \(15\,B_M(\theta_c(M))=2/137\) and required \(\Delta S=\log(M/\theta_c(M))\):

| \(M\) | 1 | 2 | 4 | 8 | 16 | 64 | 1000 |
|---|---:|---:|---:|---:|---:|---:|---:|
| \(\theta_c(M)\) | `4.868550e-4` | `4.867957e-4` | `4.867661e-4` | `4.867512e-4` | `4.867438e-4` | `4.867383e-4` | `4.867365e-4` |
| \(\Delta S_{\min}\) | 7.627544 | 8.320813 | 9.014021 | 9.707199 | 10.400361 | 11.786667 | 14.535543 |

`f'(t)` erratum: differentiating \(f(t)=2\log(1+t)-\log(1+t^2)\) gives
\[
f'(t)=\frac{2}{1+t}-\frac{2t}{1+t^2}=\frac{2(1-t)}{(1+t)(1+t^2)}\ge0\quad(0\le t\le1),
\tag{2.16}
\]
with a simple zero at \(t=1\); report's printed `2(1-t)^2/((1+t)(1+t^2))` has a spurious extra factor `(1-t)`. Monotonicity and all thresholds are unaffected (`PROVED`).

---

## 4. Finite-group pure-link separators and the separator hierarchy

All models here are constrained pure-link measures on finite-group links, not finite-\(\beta\) Wilson/Villain Gibbs measures; they separate logical implications inside the pure-link gauge class. Actual-Wilson bridges remain `OPEN`.

### 4.1 Reverse separator for arbitrary finite \(G\) (`QUOTE`/`PROVED`; report Theorem 1)

Let \(G\) be any finite group, \(L_0\ge2n_0+4\) even, \(b=2^k\), fine 4-torus side \(bL_0\), coarse block map \(c_b\) straight-path. Define
\[
W(U)=\mathbf1\{c_b(U)\text{ is flat}\},\qquad
d\mu_G(U)=W(U)\,d{\rm Haar}(U)/Z_0 .
\]
Then \(\mu_G\) is pure-link \(G\)-valued, gauge invariant, is the Haar refinement of uniform flat coarse \(G\)-connections; `(H2)` holds at every dyadic step with \((C_{A,j},C_{B,j},\Gamma)=(1,1,1)\); \(BP_{\rm loc}(n_k,1)\) holds with exponent \((n_0/L_0)^4\); full `BP(n_k,\varpi)` and coarse `(H1)` fail for every positive constant; and
\[
D(S)=15\log\frac{N_G}{|G|},\qquad N_G=|\mathrm{Hom}(\mathbb Z^4,G)|=|\{(h_0,h_1,h_2,h_3)\in G^4:h_ih_j=h_jh_i\}|,
\tag{4.1}
\]
so \(E\) fails whenever \(N_G/|G|>e^{2/2055}=1.0009737098\ldots\). Exact finite-group data (`checks.py` §D, brute-force commuting 4-tuple enumeration for nonabelian groups, cyclic formula for \(\mathbb Z_N\)):

| \(G\) | \(|G|\) | \(N_G\) | \(N_G/|G|\) | \(D=15\log(N_G/|G|)\) (certified bracket) |
|---|---:|---:|---:|---|
| \(\mathbb Z_2\) | 2 | 16 | 8 | [31.191623, 31.191623] (recovers \(45\log2\)) |
| \(\mathbb Z_3\) | 3 | 81 | 27 | [49.437553, 49.437553] |
| \(\mathbb Z_4\) | 4 | 256 | 64 | [62.383246, 62.383246] |
| \(S_3\) | 6 | 126 | 21 | [45.667837, 45.667837] (new) |
| \(D_4\) | 8 | 736 | 92 | [67.826829, 67.826829] (new; same count as \(Q_8\)) |
| \(Q_8\subset SU(2)\) | 8 | 736 | 92 | [67.826829, 67.826829] |
| \(A_4\) | 12 | 576 | 48 | [58.068015, 58.068015] (new) |
| \(2T\subset SU(2)\) | 24 | 5856 | 244 | `QUOTE` report: 82.457523 |
| \(\mathbb Z_8\) | 8 | 4096 | 512 | [93.574869, 93.574869] |

Every boxed/bracketed defect exceeds \(2/137\) by a factor \(>2136\). Nonabelian pitfall confirmed: \(N_G\) counts commuting 4-tuples, not conjugacy classes (e.g. \(Q_8\): 736 not 376). **Single-orbit positive control (`PROVED`):** restricting the coarse flat law to the single trivial-holonomy orbit yields `(H1)`, `(H2)` \((1,1,1)\), full `BP(n_k,1)`, `BP_loc`, and \(D=-15\log|G|<0\le2/137\) (negative defect signals loss of reflection positivity). Thus within this family fixing one holonomy orbit restores all conditions; the family does **not** refute `(H1)+(H2)+BP_loc ⇒ E`.

### 4.2 Forward separator for every nontrivial finite group, with exact \(E'=0\) (`PROVED`; sharpens earlier working reports)

Let \(G\) be a nontrivial finite group (indeed any compact group with a nontrivial character). Choose a nontrivial irreducible character \(\chi\), real-valued if desired or \(g=\operatorname{Re}\chi\), with \(v:=\operatorname{Var}_{\rm Haar}(g)>0\) and \(\mathbb E_{\rm Haar}g=0\). Exact finite-group values checked:
- \(Q_8\): 2D real character \(\chi_2(1)=2,\chi_2(-1)=-2,\chi_2(\pm i,\pm j,\pm k)=0\), \(\mathbb E\chi_2^2=1\), `Var=1`; nontrivial 1D characters factor through \(V_4\), values \(\pm1\), `Var=1`.
- \(S_3\): sign character and standard real character (fixed points minus 1) both have exact `Var=1`.
- \(\mathbb Z_q\): fundamental complex character \(\chi(k)=e^{2\pi ik/q}\), \(g=\cos(2\pi k/q)\); \(\operatorname{Var}(g)=1/2\) for \(q\ge3\) and \(1\) for \(q=2\). All nonconstant.

Construct on the 3D spatial torus of side \(M=bL\): path links \(E_{\rm path}=\{(x,\mu):\) the two transverse coordinates of \(x\) are multiples of \(b\}\) get independent Haar factors \(\eta_e\) and independent vertex Haar gauge factors \(g_v\); fibre links get deterministic hidden twist \(U^\sigma\) equal to \(\sigma\in G\) on one direction-1 link per non-path line and identity elsewhere, times \(g_{v(e)}g_{v(e)+e_\mu}^{-1}\). The non-path line set has \(|S|=M^2-L^2=(1-b^{-2})M^2\); each line product telescopes to \(g_{v_0}\sigma g_{v_0}^{-1}\), so the gauge-invariant observable \(g_y=g(\text{line product})=g(\sigma)\) for all non-path lines; set \(f(U)=|S|^{-1}\sum_{y\in S'}g_y=g(\sigma)\). Then:
1. \(\mu_{\rm sp}\) is pure-link \(G\)-valued and gauge invariant;
2. \((c_b)_*\mu_{\rm sp}\) is product Haar on the coarse torus (products of independent Haar \(\eta\)'s), so `(H1)` \(BP(n_0,1)\) holds;
3. \(\operatorname{Var}(f)=v>0\) and \(E[f|c_b]=\mathbb E g(\sigma)=0\), so \(E^c(F_f)=0\);
4. **Exact cube conditional expectation (new).** Let \(n'=bn\), legal \(L\ge2n+4\Rightarrow L/n>2\Rightarrow n'/M=n/L<1/2\). Any spatial cube \(V_x\) meets at most \(n'^2\) non-path lines; since \(n'^2<M^2/4\le(1-b^{-2})M^2=|S|\), there is an unaffected line \(y_0\notin A(x)\). All links on the line through \(y_0\) lie outside \(V_x\), and its product determines \(\sigma\) and hence \(f=g(\sigma)\). Therefore for every cube translate \(x\),
   \[
   P_xf=f\quad\mu_{\rm sp}\text{-a.s.},\qquad
   E'^{(3)}_{n'}(f)=\frac1{(n')^3}\sum_x\mu_{\rm sp}((f-P_xf)^2)=0,
   \qquad E'^{4D}_{n'}(f_4)=0.
   \tag{4.2}
   \]
   In the 4D model take independent copies of \(\mu_{\rm sp}\) on each time slice, temporal links iid Haar, and \(f_4(U)=f(U|_{x_0=1})\). For every 4D cube \(V_x\): if it misses slice \(1\), all slice-1 links are outside and determine \(f_4\); if it meets slice \(1\), the unaffected line in the 3D slice reveals \(f_4\). Hence \(P_xf_4=f_4\) a.s. for every cube anchor, giving the second identity in (4.2).
5. **Rank-one RP transfer / `E`:** the temporal transfer operator is \(T\phi=\int\phi\,d\mu_{\rm sp}\) (rank one, \(T^2=T\)), all excited traces \(\theta_i\equiv0\), \(D\equiv0\le2/137\); pure-link gauge-invariant law is reflection-positive in time; `E` and FVC hold exactly.
6. **No finite \(C_A\) / full BP failure:** in the 4D model \(E[f_4|c_b]=0\), \(\mu_{4D}(\operatorname{Var}(f_4|c_b))=\operatorname{Var}(f_4)=v>0\); the top-side split \(S(n',n;C_A,C_B)\) applied to \(f_4\) requires \(v/C_A+0\le0\), impossible for every finite \(C_A>0\) (the exact required value is \(C_A=+\infty\), independent of \(C_B>0\)). Also full fine `BP(n',\varpi)` fails for every \(\varpi>0\) because \(E'^{4D}_{n'}(f_4)=0<\varpi\,\operatorname{Var}(f_4)\). Coarse `(H1)` holds, so this witnesses
   \[
   E+FVC+(H1)+\text{RP/rank-one transfer}\ \not\Rightarrow\ (H2)_{\rm diag},
   \qquad\text{and}\qquad
   E+FVC+(H1)+\text{RP}\ \not\Rightarrow\ BP,
   \tag{4.3}
   \]
   for every nontrivial finite group \(G\) in the constrained pure-link class. We do **not** claim failure of `BP_loc` here (BP_loc tests local functions; not established either way in this model).

Exact finite geometry examples checked: \((b,n_0,L_0)=(2,2,8)\): \(M=16,n'=4,|S|=192,n'^2=16\); \((2,3,10)\): \(M=20,n'=6,|S|=300,n'^2=36\); \((4,2,8)\): \(M=32,n'=8,|S|=960,n'^2=64\); \((8,2,10)\): \(M=80,n'=16,|S|=6300,n'^2=256\); in each \(n'^2<M^2/4\le|S|\), and \(x_0=1\) is not divisible by even \(b\ge2\).

### 4.3 Separator hierarchy summary

| Conditions / class | Actual 4D SU(2) Wilson | Constrained pure-link finite \(G\) |
|---|---|---|
| `E` | `OPEN` | reverse: fails (\(D=15\log(N_G/|G|)\)); forward: holds exactly (`D=0`) |
| FVC | `OPEN` | forward: holds (`rank-one transfer`); reverse not claimed |
| `(H1)` | `OPEN` | reverse: fails for all \(\varpi_0\); forward: holds (product Haar) |
| `(H2)_diag` | `OPEN` | reverse: holds exact \((1,1,1)\); forward: fails with \(C_A=+\infty\) |
| `BP_loc` | `OPEN` | reverse: holds exact exponent \((n_0/L_0)^4\); forward: not asserted |
| full `BP` / RP | `OPEN` | reverse: BP fails; forward: RP holds, full BP fails all \(\varpi\) |
| `(H1)+(H2)+BP_loc ⇒ E` | `OPEN` (unrefuted) | not refuted: reverse has `(H1)` failing; forward has `(H2)` failing; single-orbit control has E holding with negative defect (non-RP) |

Thus the pure-link finite-group class separates `SC-W` and `FT-W` directions, `(H2)` from `(H1)` and full BP, and fixes the exact sharp separator constants; actual Wilson remains outside this class and `OPEN`.

---

## 5. External findings integrated (verified report) and scope audit

This slot integrates the verified external survey `the working archive` (97 PASS checks; raw evidence under `the working archive`) only at the scope/credit level; no external theorem supplies a missing bridge estimate here.

- **an external public claim October package** - `yang-mills-group/YM`, commit `319ecd5274241200b27bb5b143a59133fd670ea6`, folder `submissions/openai-20261028/submission`, Apache-2.0. Tree has 9,477 Lean files; README states it constructs Wightman QFT from 4D Wilson lattice for every simple compact \(G\), and explicitly does **not** prove uniqueness of the infinite-volume limit or a mass gap. KITP Working Group statements 3 (2026-11-09) and 4 (2026-11-25) validate statement-fidelity only, "not an endorsement"; Shoal issues #8/#11 record your-team reruns. **Bearing on Opening 38: none as an estimate for `E`, FVC, `(H1)`, `(H2)_diag`, `FT-W`, or `SC-W`.** At most it confirms existence-side consumer context and the need for separate quantitative bridge metrics (`E`/`FT-W` trace budgets and `(H2)` constants). Credit: an external public claim, Apache-2.0; cite commit + Shoal `shoal/yang-mills-mass-gap` <https://shoal.club/shoal/yang-mills-mass-gap> issues #8 (V-2) and #11 (V-5).
- **Alpöge-Sussman** - `ethanwsussman/Yang--Mills-LLM-experiment`, latest commit `3932084a` (2026-11-21), **no licence file: cite only; do not copy files** (Shoal #11 explicit). 12,591 `.lean` files; README/main theorem: SU(2) only, subsequential, one renormalized Lagrangian-density observable, OS axioms, no mass gap, authors say not satisfactorily vetted; full build ~9h54m and standard axioms per Shoal #11. **Bearing on Opening 38: statement-fidelity/consumer comparison only; no trace budget, gap, or `(H2)` input.**
- **Cohen, “One phase or many?”** (2026-11-27, `othermindset.com/papers/one-phase-or-many-v1.pdf`; Alexander Ross Cohen, ORCID 0009-0006-2755-8313): in an external public claim's public hierarchy, ~130 Lean lemmas show one phase ↔ lattice limit clusters ↔ unique heat-invariant vector ↔ character space ≤1 point; phase differences only via condensates; does not settle uniqueness; no gap input. **Relation to Opening 38:** these equivalences concern the existence/uniqueness statement layer; they do not yield the quantitative split constants `(H2)_diag` or a total-trace/FVC budget. The separator hierarchy above reinforces non-interchangeability: forward model is rank-one/unique-vacuum in time yet fails `(H2)`; reverse model has positive defect and fails BP/H1; single-orbit control is non-RP with negative defect.
- **Other report items with no bridge bearing (cite-only where needed):** Shoal issues #8/#11 verification protocol; KITP 3rd/4th statements; rStation papers #2/#4/#10/#11/#19/#20 (AI-generated, no explicit licence; `CLAIMED` fixed-spacing strong-coupling/LSI/purity constants, no 4D weak-coupling input; cite URLs only); Goldstein-Guevara `qed3-mass-gap` (Apache-2.0; 3D abelian Higgs, not 4D pure YM); Francescato Hexagon `2612.00919v3`/`2612.03348v2` (CC-BY-4.0, 3D SU(2), unrefereed); Grover arXiv:2611.07400 and an external public claim Haldane (method templates); da Silva Jr Zenodo 25508176 (MIT, seed `D_ret≤0.058` open), Smith Zenodo 24094979 (CC-BY-4.0, conditional Hypothesis 10.16), One Cube Hexagon `2610.00341v7` (CC-BY-4.0, v7 current, `(H1)/(H2)` open), v4 six-author Preprints v4 (one-box open), arhancanli/yang-mills-mass-gap (no licence, cite only; conditional threshold 0.058, internal AI referees only, no mass gap), Yi Yu Zenodo 25530047 (no licence, fixed-β SU(3) plaquette certificates), Piazza-Shen arXiv:2610.35286 (2D SU(N) LSI all couplings), Shen arXiv:2611.39042, Nissim arXiv:2510.22788, Misumi arXiv:2612.00849 (R²×T² 't Hooft flux, fixed compact N, not R⁴), Meurice arXiv:2612.06189 (TRG roadmap), bharathsrivats `fisher-lorentz-formalization` (Apache-2.0, strong-coupling area law), ColinBundschu/mass-gap (Apache-2.0, in-progress), scottnarmstrong/yang-mills-informalization (Apache-2.0), hairer/humanise-yang-mills CC-BY-4.0, AIdevsmartdata/yang-mills-lean-statement (Apache-2.0, definitions only). No external item closes or directly bounds `E`, `(H1)`, `(H2)`, or `P` (report §7); full-claim flood and mirrors are not corroboration.

---

## 6. Reproducibility and checks

Run from `[redacted]/yang-mills/the working archive`:
```sh
python3 checks.py > checks.log 2>&1
```
`checks.py` uses only Python 3 stdlib (`fractions`, `math`, `itertools`, `sys`), deterministic, no third-party imports, no network; `checks.log` ends with `SUMMARY: 114 PASS, 0 FAIL` and `ALL report CHECKS PASSED` (exit 0). Verification coverage:
- **§A (Gram):** exact scalar-block family attaining \((\alpha,\beta_0,\kappa)\), Gram equality, \(R_n\ge C_B^{\min}\) and sharp leading coefficient \(K=K_0+K_1+a_+K_1/m\); 20 random rational scalar blocks verify \(\delta^2\le\alpha\beta\kappa/(1-\kappa)\); old vs new \(K=10\) vs \(2\); optimality quadratic; 11-row golden-section verification of closed-form optimum to `<1e-9`; rate-form \(K=K_\beta+K_\delta/m\).
- **§B (trace budgets):** exact algebraic \(f'(t)\), algebraic identity \(f(t)+\log((1+t^2)/(1+t)^2)=0\), certified rational brackets for all four torus roots \(t_i\), \(\eta_*\) straddling \(30\log(1+\eta)=2/137\) from both sides, certified brackets for all multiplicity roots \(M=1,2,4,8,16,64,1000\) and \(\Delta S\) ranges, Cauchy-Schwarz exact tests for (2.12)-(2.14), and the weight-1 uniform-vs-weighted example.
- **§C (FT-W counterexamples):** rational-spectrum A/B/C with certified `ln` bounds, repair rejection, and exponential-A reproduction.
- **§D (finite groups):** exact group generation/enumeration for \(S_3,A_4,D_4,V_4,A_3,Q_8\) and cyclic formula; commuting 4-tuple counts \(N_G\) (`Q8,D4:736`, `A4:576`, `S3:126`), certified lower bounds \(D>2/137\), single-orbit control, exact finite-group character variances, legal geometry counts \(|S|=(1-b^{-2})M^2\), unaffected-line inequalities, and exact split contradiction \(v/C_A>0\).

`checks.log` captures the full PASS output; all checks must show `0 FAIL` and exit 0.

---

## 7. Limitations, non-claims, and Open items

1. **No actual 4D SU(2) Wilson theorem or counterexample.** Both `SC-W` and `FT-W` remain `OPEN` for actual finite-\(\beta\) Wilson; the Clay mass-gap problem is untouched. All `COUNTEREXAMPLE` labels refer to abstract positive-transfer spectra or constrained pure-link finite-group/compact models, never to finite-\(\beta\) Wilson/Villain Gibbs measures.
2. **Gram constants remain conditional.** `Theorem 2.1` and the improved \(\varpi_{\max}\) are `PROVED` algebra/`PROVED-CONDITIONAL` on the open all-\(f\) inputs \(\alpha\le C_A^0-m\), \(\beta_0\le1+K_0/n\), \(\kappa\le K_1/n\) uniformly along the dyadic tower and all intermediate non-Wilson laws (`(M1)-(M2)`/`(M4)` of `SDPI_GRAM_CLOSE`). `K_lead` is sharp for estimates using only \((\alpha,\beta_0,\kappa)\); it is not a lower bound on the true Wilson \(\varpi\).
3. **`FT-W^rep` remains open dynamically.** The repaired total-trace/full-gap/budget implication is `PROVED`, and its budget is exact as an abstract envelope; but no actual-Wilson proof of a uniform full gap, total trace bound, or required crossover scale is supplied. The uniform \(\eta_*\) form is sufficient not necessary (counterexample D); use weighted (2.9) or multiplicity-sharpened (2.15) where possible.
4. **Forward separator scope.** The exact `E'=0` / \(C_A=+\infty\) result holds for the constrained layered hidden-holonomy model with no temporal plaquettes; it does not refute actual Wilson `E ⇒ H2` or `BP_loc`. The forward model's `BP_loc` status is not asserted.
5. **Reverse separator scope.** Flat-constraint finite-group models are singular constrained pure-link measures with `(H1)` and full BP failing; they do not refute `(H1)+(H2)+BP_loc ⇒ E`, which remains `OPEN` for pure-link gauge and actual Wilson. The single-orbit control has negative defect (non-RP).
6. **External credits.** an external public claim package Apache-2.0 commit `319ecd5...`; Alpöge-Sussman unlicensed cite-only; Shoal issues #8/#11; KITP statements; Cohen preprint; report survey `the working archive` and its credited sources (rStation no-licence cite-only, Yi Yu no-licence cite-only, arhancanli no-licence cite-only, others with listed licences). No unlicensed material is copied.
7. **Public submission.** Prepared via `the release process/submit_public.py --wave report --slot report` to the private integrator inbox; no direct edit of `the public repository`. Integrator `ses_d61cdc912ffefxY4f4L6SYnedJ` owns review and commit.

---

## 8. Priority follow-ups (exact and genuinely open)

1. **Wilson-input attacks (`OPEN`):** prove or refute uniform-in-level (B1)/(B2) for actual blocked Wilson measures; even a counterexample to the level-uniform rate form would not refute `(H2)_diag` but would kill the SDPI sufficient route.
2. **Trace-budget inputs (`OPEN`):** prove full gap plus total trace/multiplicity ceiling or twisted ratio at one principal cubic box; use (2.15) or report single-cubic twist contract; test Wilson data against exact thresholds.
3. **Pure-link scope (`OPEN`):** determine `BP_loc` in the forward finite-group hidden-holonomy model; sharpen `(H1)+(H2)+BP_loc ⇒ E` or find a non-RP/signed obstruction; extend exact zero/defect counts to further finite groups and compact disconnected groups.
4. **Public-safe export:** this report plus `checks.py` are pure-stdlib/self-contained; submit through the integrator, never directly.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
