# report - Proof/Breach 1 (C22): Nonabelian `BP_loc` for arbitrary flat-coarse laws, the flat-constraint bridge dichotomy, and the inert-label obstruction

**Slot:** report · **Campaign C22 (P1)** · **Date:** 2026-12-23
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `COUNTEREXAMPLE`, `ERRATUM`, `OPEN`.

---

## 0. Verdict at a glance

1. **Actual finite-\(\beta\) 4D SU(2) Wilson: both wall bridges remain `OPEN`; no Clay/mass-gap claim.** Nothing below closes or refutes `SC-W*` (`E/FVC ⇒ (H2)`) or `FT-W*` (`(H2)+BP_loc ⇒ E`) for actual tuned Wilson. All class-level results live in constrained pure-link or extended positive-transfer classes and are labelled as such.

2. **Theorem 1 (`PROVED`; completes the nonabelian `BP_loc` proof and strengthens it).** Let \(G\) be **any finite group (nonabelian allowed)**, \(L_0\ge2n_0+4\) even, \(b=2^k\), \(n_k=bn_0\), \(L_f=bL_0\), and let \(\rho\) be **any** probability law on flat coarse \(G\)-connections \(\mathcal F\subset G^{E_c}\), not necessarily uniform. Its straight-path Haar refinement \(\mu=R(\rho)\) satisfies
   \[
   (H2)\text{ at every dyadic step with }(C_{A,j},C_{B,j})=(1,1),\ \Gamma=1,
   \qquad BP_{\rm loc}(n_k,1)\text{ with exact }\varepsilon=(n_0/L_0)^4 .
   \tag{0.1}
   \]
   The nonabelian locality step is proved by an explicit contractible-box gauge-trivialization lemma (§1.3); this closes the `PROOF SKETCH WITH GAPS` left in report §4.1 (the statement was already `PROVED` in report Lemma D) and removes the uniformity assumption on \(\rho\).

3. **Theorem 2 (`PROVED`; exact bridge dichotomy in the flat-constraint family).** For every finite \(G\) and every coarse law \(\rho\) on \(\mathcal F\):
   \[
   \text{coarse }(H1)\ BP(n_0,\varpi_0)\text{ holds for some }\varpi_0>0
   \iff \rho\text{ is supported on a single gauge orbit in }\mathcal F .
   \tag{0.2}
   \]
   In the single-orbit case, for a flat holonomy tuple \(\lambda:\mathbb Z^4\to G\) with centralizer \(C_G(\lambda)\),
   \[
   D=16\log Z(S)-\log Z(2S)=-15\log|C_G(\lambda)|\le0\le 2/137 .
   \tag{0.3}
   \]
   Hence inside the whole flat-constraint Haar-refinement family, `(H1)+(H2)+BP_loc ⇒ E` holds; it is not a counterexample class. Dropping `(H1)` (uniform \(\rho\)) gives failure for **every** finite \(G\) of order \(\ge2\) with
   \[
   D=15\log\frac{N_G}{|G|}\ge15\log k(G)\ge15\log2=10.397208\ldots\gg\frac{2}{137},
   \tag{0.4}
   \]
   where \(N_G=|\mathrm{Hom}(\mathbb Z^4,G)|\). New exhaustive values (checks §C-D): \(D_6\) (order 12) \(N_G=2016,\ D=76.859460\); \(D_8,Q_{16}\) (order 16) \(N_G=5056,\ D=86.336133\); \(A_5\) (order 60) \(N_G=5820,\ D=68.620665\); reproduces \(S_4:2016\), \(\mathrm{SL}(2,3)=2T:5856\), \(Q_8:736\), \(S_3:126\), \(A_4:576\).

4. **Theorem 3 (`PROVED` implication + `COUNTEREXAMPLE` in the extended PSTS class).** Let \(T=T_{\rm link}\otimes\operatorname{diag}(1,\lambda,\ldots,\lambda)\) on \(\mathcal H_{\rm link}\otimes\mathbb C^M\) with one vacuum and \(M-1\) inert excited labels of eigenvalue \(\lambda\in(0,1)\), and local gauge-invariant functions depending only on links. If the link factor satisfies `(H1)+(H2)+BP_loc` (e.g. product Haar), then the extended model still satisfies `(H1)+(H2)+BP_loc`, reflection positivity, simple vacuum and uniform gap \(m=-\log\lambda\), while
   \[
   Z(S)=Z_{\rm link}(S)\bigl(1+(M-1)\lambda^{S}\bigr),\qquad
   D(S)=16\log\frac{1+(M-1)\lambda^S}{1+(M-1)\lambda^{2S}}\quad(Z_{\rm link}\equiv1),
   \tag{0.5}
   \]
   which for \(S=1,\lambda=e^{-1}\) is \(15\log(M-1)-14+O(1/M)\to\infty\), and for the exact rational witness \(\lambda=1/2\) is \(D=16\log((M+1)/2)-\log((M+3)/4)\), certified \(>2/137\) at \(M=2\) (`6.264298`) and \(>10\) for \(M=8\). Consequently
   \[
   (H1)+(H2)+BP_{\rm loc}+\mathrm{RP}+\text{simple vacuum}+\text{uniform gap}
   \;\not\Rightarrow\; E
   \tag{0.6}
   \]
   in the extended PSTS class. This records explicitly that `(H1)` also holds in the report extended-label model (report/338 checked `(H2)+BP_loc` but not `(H1)`), and that the report statement "`(H1)+(H2)+BP_loc ⇒ E` remains open" is true only with the **pure-link gauge** qualifier; any pure-link proof must supply the thermal/trace (`FB`) exclusion of inert excited multiplicity.

5. **Checks:** `python3 checks.py` executes pure-stdlib exact `Fraction` certified \(\log\)-intervals and exhaustive finite-group enumeration; `checks.log` ends `SUMMARY: 87 PASS, 0 FAIL` / `ALL report CHECKS PASSED`.

---

## 1. Theorem 1: nonabelian `BP_loc` for arbitrary flat-coarse law \(\rho\)

### 1.1 Setup and quoted inputs

Let \(G\) be finite, coarse torus \(\Lambda_{L_0}^4\) with \(V=L_0^4\) sites and \(E_c=4V\) links, \(L_0\ge2n_0+4\) even, \(b=2^k\), fine torus \(\Lambda_{L_f}^4\), \(L_f=bL_0\), \(n_k=bn_0\). Let \(c_b:G^{E_f}\to G^{E_c}\) be the straight-path block map and \(\mathcal F=\{V\in G^{E_c}:\ V\ \text{flat}\}\). For any probability law \(\rho\) on \(\mathcal F\) define the Haar refinement
\[
d\mu(U)=\rho(c_b(U))\,\mathbf 1_{\mathcal F}(c_b(U))\,d\mathrm{Haar}(U)\Big/\Big(|G|^{-E_c}\Big),
\tag{1.1}
\]
i.e. the fibre over each \(V\in\mathcal F\) carries the uniform conditional law of fine links with prescribed disjoint path products \(V_e\), and coarse law \(\rho\). Equivalently \(\mu=R(\rho)\).

- **Split.** The Haar refinement of any coarse law \(\rho\) on any compact \(G\) satisfies \(S(n_k,n_0;1,1)\) (`QUOTE` v7 Thm. 110; report §2.4; does not use flatness of \(\rho\)). Along the dyadic tower every pushed-forward law is again a Haar refinement, so `(H2)` holds with \((1,1,1)\).
- **Holonomy label.** For \(V\in\mathcal F\), let \(Z(V)=[h(V)]\in\mathrm{Hom}(\mathbb Z^4,G)/G\) be the conjugacy class of its four coordinate holonomies at a basepoint; it is gauge invariant and determines the gauge orbit of \(V\).
- **Outside-cube measurability (`PROVED`, report §2.5).** A fine cube of side \(n_k\) meets block paths based at at most \(n_0+1\) consecutive coarse values per coordinate; since \(L_0\ge2n_0+4\), the complement contains coarse basepoints outside all four forbidden windows. The four coordinate loops through such a basepoint lie entirely outside the cube, hence \(Z(c_b(U))\in\sigma(\text{links outside }V_x)\) for every cube translate \(x\).

### 1.2 Local gauge-trivialization lemma (nonabelian core)

**Lemma 1.1 (`PROVED`).** Let \(f\in L^2(\mu)\) be a real gauge-invariant function depending only on fine links with base points in a box \(B\subset\mathbb Z_{L_f}^4\) of side at most \(L_f/2\). Then
\[
F_f(V):=\mathbb E_{\mathrm{Haar}}\!\bigl[f\,\big|\,c_b(U)=V\bigr]
\tag{1.2}
\]
is the same constant \(C_f\) for every \(V\in\mathcal F\). Consequently \(\mathbb E_\mu[f\,|\,c_b]=C_f=\mu(f)\).

*Proof.* Every fine link with base point in \(B\) belongs to a block path whose coarse base edge lies in the coarse box \(B'\subset\mathbb Z_{L_0}^4\) of side at most \(\lceil(|B|+b-1)/b\rceil\le L_f/(2b)+2=L_0/2+2<L_0\) (using \(L_0\ge8\)). Thus \(B'\) is contractible and does not wrap the torus, and the conditional fibre law given \(V\) depends only on \(V|_{B'}\).

Fix any \(V\in\mathcal F\). Since \(V\) is flat on the contractible box \(B'\), there exists a coarse vertex gauge field \(g:B'\to G\) with \(V_e=g(x)g(y)^{-1}\) on all edges \(e=(x,y)\) inside \(B'\) (parallel transport from a root). Extend \(g\) arbitrarily to all coarse vertices, obtaining a global gauge transformation \(\tilde g\) of \(\Lambda_{L_0}\), and lift it piecewise-constantly to fine vertices. The lifted fine gauge transformation is a bijection of the fine fibre over \(V\) onto the fine fibre over \(\tilde g\cdot V\), preserves the conditional uniform defect law (Haar is left/right translation invariant) and preserves \(f\) by gauge invariance. Hence \(F_f(V)=F_f(\tilde g\cdot V)\). But \((\tilde g\cdot V)|_{B'}\) is the identity connection on \(B'\); since \(F_f\) depends only on the restriction to \(B'\), this value is independent of \(V\). ∎

For nonabelian \(G\) this argument is essential: \(F_f\) is not automatically constant across different holonomy conjugacy classes; the contractible-box trivialization plus global extension of the gauge field proves it without abelian character labels. (For abelian \(G\) it reduces to the earlier holonomy-label proof.)

### 1.3 `BP_loc` conclusion

Set \(\mathcal V_0=\{g\in L^2(\mu):\ \mathbb E_\mu[g\,|\,Z(c_b(U))]=0\}\).

1. \(P_x\) and \(K=L_f^{-4}\sum_xP_x\) preserve \(\mathcal V_0\): for \(g\in\mathcal V_0\), \(P_xg\) is outside-\(V_x\)-measurable, hence the tower property gives \(\mathbb E_\mu[\mathbb E[g\,|\,\mathrm{out}(V_x)]\,|\,Z]=\mathbb E_\mu[g\,|\,Z]=0\).
2. Every zero-mean local real gauge-invariant \(f\) lies in \(\mathcal V_0\): by Lemma 1.1, \(F_f\equiv C_f=\mu(f)=0\), so \(f\) is orthogonal to \(L^2(\sigma(Z))\).
3. For every \(g\in\mathcal V_0\), \(F_g(V)=\mathbb E_\mu[g\,|\,c_b=V]\) is a coarse gauge-invariant function on \(\mathcal F\), hence a function of \(Z(V)\). The tower property gives \(F_g=\mathbb E_\mu[F_g\,|\,Z]=\mathbb E_\mu[g\,|\,Z]=0\) a.e. Therefore \(E^c_{n_0}(F_g)=0\) and \(\mu(\mathrm{Var}(g\,|\,c_b))=\|g\|_2^2=\mathrm{Var}(g)\).
4. Applying \(S(n_k,n_0;1,1)\) to \(g\in\mathcal V_0\cap L^2_0(\mu)\) gives \(E'_{n_k}(g)\ge\mathrm{Var}(g)\). Since \(E'_{n_k}(g)=n_k^{-4}\sum_x\mu((g-P_xg)^2)\) and \(\langle g,(I-K)g\rangle=L_f^{-4}\sum_x\mu((g-P_xg)^2)\), we get
   \[
   \langle g,(I-K)g\rangle\ge(n_k/L_f)^4\|g\|_2^2=(n_0/L_0)^4\|g\|_2^2
   \quad(g\in\mathcal V_0\cap L^2_0).
   \tag{1.3}
   \]
   \(K\) is self-adjoint, \(0\le K\le I\), preserves \(\mathcal V_0\); the spectral theorem and the elementary spectral-splitting lemma (v7 Lemma 673/674) give
   \[
   \|K^t f-\mu(f)\|_2\le(1-\varepsilon)^t\|f-\mu(f)\|_2,\qquad
   \varepsilon=(n_0/L_0)^4,\quad \forall t\ge0
   \tag{1.4}
   \]
   for every zero-mean local real gauge-invariant \(f\). Thus `BP_loc(n_k,1)` holds by Definition 83. ∎

**Scope.** Theorem 1 is `PROVED` in the constrained flat-constraint pure-link class for arbitrary finite \(G\) and arbitrary \(\rho\); it is not a statement about actual finite-\(\beta\) Wilson measures. It corrects the stale `PROOF SKETCH WITH GAPS` tag in report §4.1.

---

## 2. Theorem 2: flat-constraint bridge dichotomy

**Proposition 2.1 (`PROVED`).** Fix finite \(G\) of order \(\ge2\), \(L_0\ge2n_0+4\), and any probability law \(\rho\) on \(\mathcal F\).

1. If \(\rho\) is not supported on a single gauge orbit, then coarse `BP(n_0,\varpi_0)` fails for every \(\varpi_0>0\), so `(H1)` fails.
2. If \(\rho\) is supported on a single gauge orbit \(\mathcal O\) of a flat connection with holonomy tuple \(\lambda:\mathbb Z^4\to G\), then `(H1)` `BP(n_0,\varpi_0)` holds for every \(\varpi_0>0\), and the Haar refinement has
   \[
   Z(S)=\frac{|G|^{-3V}}{|C_G(\lambda)|},\qquad
   Z(2S)=\frac{|G|^{-48V}}{|C_G(\lambda)|},\qquad
   D=16\log Z(S)-\log Z(2S)=-15\log|C_G(\lambda)|\le0 .
   \tag{2.1}
   \]
   Hence `E` holds; `(H2)` and `BP_loc` hold by Theorem 1.

*Proof.* (1) If \(\rho\) is not supported on one orbit, the gauge-invariant orbit-indicator/class function \(\varphi(V)=\mathbf 1\{Z(V)=Z_0\}\) is nonconstant with positive variance on the support for a suitable orbit class \(Z_0\). By outside-cube measurability \(P_x\varphi=\varphi\) a.s. for every coarse cube, so \(E^c_{n_0}(\varphi)=0<\varpi_0\mathrm{Var}(\varphi)\) for every \(\varpi_0>0\). (2) On one gauge orbit every gauge-invariant coarse function is constant, so `BP(n_0,\varpi_0)` holds trivially. The gauge stabilizer of \(V\) consists of covariantly constant gauge transformations, i.e. the centralizer of the four holonomies, of size \(|C_G(\lambda)|\); hence \(|\mathcal O|=|G|^V/|C_G(\lambda)|\). Under product Haar on the \(4V\) coarse links, \(Z(S)=|\mathcal O|/|G|^{4V}=|G|^{-3V}/|C_G(\lambda)|\); for the doubled box \(V\mapsto16V\) with the same holonomy tuple, \(Z(2S)=|G|^{-48V}/|C_G(\lambda)|\). The defect identity (2.1) follows, and is \(\le0\) because \(|C_G(\lambda)|\ge1\). Note the earlier earlier working reports single-orbit control quoted only the trivial orbit \(|C_G|=|G|\); (2.1) covers every orbit and every nontrivial centralizer. ∎

**Corollary 2.2 (`PROVED`).** In the flat-constraint finite-group family, `(H1)` forces single-orbit support and hence `E`; so this family does **not** refute `(H1)+(H2)+BP_loc ⇒ E`. Conversely, for uniform \(\rho\), `(H2)` holds exactly with \((1,1,1)\) and `BP_loc(n_k,1)` holds, yet `E` fails for **every** finite \(G\) of order \(\ge2\):
\[
N_G=\sum_{g\in G}|\mathrm{Hom}(\mathbb Z^3,C_G(g))|\ge |G|\,k(G)\ge2|G|,
\qquad
D=15\log\frac{N_G}{|G|}\ge15\log2>\frac{2}{137}.
\tag{2.2}
\]
The universal lower bound uses \(|\mathrm{Hom}(\mathbb Z^3,C_G(g))|\ge|C_G(g)|\) (diagonal triples) and \(k(G)\ge2\); the proof of (2.2) is earlier working reports and is re-verified here together with new exhaustive finite-group values. The **only** separator switch between `(H2)+BP_loc` and `(H1)+E` in this family is single-orbit support.

Exact certified table (`checks.log` §C-D; log bounds exact `Fraction` intervals):

| \(G\) | \(|G|\) | \(k(G)\) | \(N_G\) | \(N_G/|G|\) | \(D=15\log(N_G/|G|)\) |
|---|---:|---:|---:|---:|---:|
| \(\mathbb Z_2\) | 2 | 2 | 16 | 8 | 31.191623 |
| \(S_3\) | 6 | 3 | 126 | 21 | 45.667837 |
| \(D_6\) (order 12) | 12 | 6 | 2016 | 168 | 76.859460 *(new)* |
| \(A_4\) | 12 | 4 | 576 | 48 | 58.068015 |
| \(Q_8\subset SU(2)\) | 8 | 5 | 736 | 92 | 67.826829 |
| \(D_8\) (order 16) | 16 | 7 | 5056 | 316 | 86.336133 *(new)* |
| \(Q_{16}\) | 16 | 7 | 5056 | 316 | 86.336133 *(new)* |
| \(S_4\) | 24 | 5 | 2016 | 84 | 66.462252 |
| \(\mathrm{SL}(2,3)=2T\) | 24 | 7 | 5856 | 244 | 82.457523 |
| \(A_5\) | 60 | 5 | 5820 | 97 | 68.620665 *(new)* |

Centralizer sizes controlling single-orbit defects (all \(D=-15\log|C|\le0\)): \(Q_8:\{4,8\}\); \(D_8:\{4,8,16\}\); \(\mathrm{SL}(2,3):\{4,6,24\}\); \(A_5:\{3,4,5,60\}\).

---

## 3. Theorem 3: inert-label amplification and the `(H1)+(H2)+BP_loc+RP+gap ⇏ E` obstruction

### 3.1 General amplification lemma (`PROVED`, extended PSTS class)

Let \(T=T_{\rm link}\otimes \mathrm{diag}(1,\lambda,\ldots,\lambda)\) on \(\mathcal H_{\rm link}\otimes\mathbb C^M\), with \(M\ge1\), \(0<\lambda<1\), one simple vacuum on the label factor and \(M-1\) degenerate excited labels; local real gauge-invariant functions depend only on links (label-inert). Assume \(T_{\rm link}\) is a positive transfer matrix satisfying rank-one/product-Haar link data so that `(H1)` holds at coarse scale with some \(\varpi_0>0\), `(H2)` holds with \((C_A,C_B,\Gamma)\), and `BP_loc(n,1)` holds. Then:
- RP: \(T\) is self-adjoint nonnegative if \(T_{\rm link}\) is; simple vacuum: unique top eigenvalue \(1\); uniform gap: \(m=-\log\lambda>0\) above vacuum;
- `(H1)`, `(H2)`, `BP_loc`: the cube-resampling projections act only on the link factor, so all three inequalities hold with the same constants;
- partition function and defect (temporal spacing \(a\) absorbed into \(S\)):
  \[
  Z(S)=Z_{\rm link}(S)\bigl(1+(M-1)\lambda^S\bigr),\qquad
  D=16\log Z(S)-\log Z(2S).
  \tag{3.1}
  \]
  For \(Z_{\rm link}=1\) (rank-one product Haar link factor), \(Z(S)=1+(M-1)\lambda^S\) and
  \[
  D(M,\lambda,S)=16\log\bigl(1+(M-1)\lambda^S\bigr)-\log\bigl(1+(M-1)\lambda^{2S}\bigr).
  \tag{3.2}
  \]
  For fixed \(S,\lambda\), \(\lambda\le1\):
  \[
  D(M,\lambda,S)=15\log(1+(M-1)\lambda^S)+\log\frac{1+(M-1)\lambda^S}{1+(M-1)\lambda^{2S}}
  \ \ge\ 15\log\bigl(1+(M-1)\lambda^S\bigr).
  \tag{3.3}
  \]
  At \(S=1,\lambda=e^{-1}\): \(D=15\log(M-1)-14+O(1/M)\to\infty\). At the exact rational witness \(\lambda=1/2,S=1\):
  \[
  D(M)=16\log\frac{M+1}{2}-\log\frac{M+3}{4}
  =16\log(M+1)-\log(M+3)-14\log2,
  \tag{3.4}
  \]
  certified exact brackets: \(D(2)\in[6.26429817,6.26429819]\), \(D(8)=24.4820\ldots\), \(D(1000)=93.8\ldots\), all \(>2/137\); \(D(M)>15\log M-14\log2\) for every \(M\ge2\).

### 3.2 Consequence for the wall-bridge graph (`COUNTEREXAMPLE`, extended class)

Taking \(M_k\to\infty\) (e.g. \(M_k=e^{2k}\) or \(2^k\)) gives a sequence of positive reflection-positive transfer models with simple vacuum, uniform gap \(1\), `BP_loc(n,1)`, `(H2)` exact \((1,1,1)\), and **also `(H1)`** `BP(n_0,\varpi_0)` with \(\varpi_0=1\) on the product-Haar link factor (checked by exact cube incidence in `checks.log` §E: each nonconstant Fourier mode of product Haar has \(E_n/\mathrm{Var}\ge1\)), while \(D_k\to+\infty\) so `E` fails. Therefore
\[
\text{in the extended PSTS class:}\quad
(H1)+(H2)+BP_{\rm loc}+\mathrm{RP}+\text{simple vacuum}+\text{uniform gap}
\;\not\Rightarrow\; E .
\tag{3.5}
\]
This is the report extended-label model with the previously unchecked `(H1)` hypothesis made explicit and with a rational-eigenvalue exact witness. **Erratum/clarification to report §7.5 and report §0:** their "`(H1)+(H2)+BP_loc ⇒ E` remains open" is correct only for the **pure-link gauge class** (and actual Wilson); in the extended class it is refuted by (3.5). Any pure-link proof of `(H1)+(H2)+BP_loc ⇒ E` must exclude the inert-multiplicity mechanism, i.e. must supply the thermal/trace ceiling (`FB`/`FT-W*`), not merely positivity, RP, simple vacuum, uniform gap, or coarse BP.

### 3.3 What is and is not claimed

- `PROVED`: Theorems 1, 2, 3 and the certified finite-group/interval computations.
- `COUNTEREXAMPLE` (class-level): uniform flat-constraint finite-group models refute `(H2)+BP_loc ⇒ E` for every finite \(G\); extended inert-label models refute (3.5).
- `OPEN`: all actual finite-\(\beta\) 4D SU(2) Wilson inputs: `SC-W*`, `FT-W*`, `FB`, `(GC*)`, and the Clay mass gap. The forward hidden-holonomy model's `BP_loc` remains `OPEN` (not decided here; top split failure in that model concerns the nonlocal slab observable \(f_4\), so it does not decide local `BP_loc`).
- No toy/adjacent-dimension/extended-class result is presented as an actual 4D SU(2) Wilson proof.

---

## 4. Reproducibility and checks

Run from `working archive/report/`:
```sh
python3 checks.py > checks.log 2>&1
```
`checks.log` ends `SUMMARY: 87 PASS, 0 FAIL` / `ALL report CHECKS PASSED` (exit 0). Contents:
- **§A:** exact `Fraction` interval \(\ln\)-bounds (atanh series + certified \(\ln2\), width \(<10^{-55}\)); \(D_*=2/137\); \(\ln(3/2)\) bracket.
- **§B:** exact certification of \(D(M)=16\log((M+1)/2)-\log((M+3)/4)>2/137\) for \(M=2,3,4,8,16,64,1000,10^6\), closed-form identity and lower bound \(D>15\log M-14\log2\); \(M=1\) gives \(D=0\).
- **§C:** exhaustive finite-group multiplication tables and exact \(N_G=|\mathrm{Hom}(\mathbb Z^4,G)|\) via \(N_G=\sum_{g\in G}\sum_{a\in C_G(g)}|C_{C_G(g)}(a)|\,k(C_{C_G(g)}(a))\) for \(\mathbb Z_2,\mathbb Z_3,\mathbb Z_4,\mathbb Z_5,S_3,D_6,D_8,A_4,Q_8,Q_{16},S_4,\mathrm{SL}(2,3),A_5\); cross-checks against earlier working reports values (`Q8:736`, `2T:5856`, `S3:126`, `A4:576`, `S4:2016`); every \(N_G\ge|G|k(G)\) and certified \(D>2/137\).
- **§D:** centralizer-size spectra and single-orbit \(D=-15\log|C|\le0\) checks.
- **§E:** exact product-Haar cube-incidence checks (\(d=2,3\), \(n=2\)): each link lies in exactly \(n^d\) cubes and every tested nonempty support set \(A\) is met by at least \(n^d\) cube anchors, certifying `BP(n,1)` for product Haar.

---

## 5. Credits and external scope

External survey integrated at credit/scope level from report (verified there): an external public claim October Yang-Mills Lean package, `yang-mills-group/YM`, commit `319ecd5274241200b27bb5b143a59133fd670ea6`, Apache-2.0 (Wightman existence from 4D Wilson lattice, no unique infinite-volume limit and no mass gap); Alpöge-Sussman `ethanwsussman/Yang--Mills-LLM-experiment` (no licence: cite only, no files copied; SU(2) subsequential existence, no gap); Shoal `shoal/yang-mills-mass-gap` issues #8/#11 (verification protocols only); Cohen, "One phase or many?" (one-phase equivalences, no gap); KITP Yang-Mills Working Group statements 3 (2026-11-09) and 4 (2026-11-25). Other items (Piazza-Shen 2D, rStation strong-coupling, Francescato 3D, arhancanli conditional, Smith/One Cube v7 statements, da Silva Jr, Yi Yu, etc.) are context/calibration only; none supplies `E`, `(H1)`, `(H2)`, `BP_loc` along tuning, or a gap. No external result is a proof input for Theorems 1-3, and no unlicensed material is copied.

Internal inputs are credited to report/282, report/338/339, report, `research/WALLS_EQUIVALENCE.md`, `research/CORE_REDERIVATION.md`, and their quoted originals; all treated as data and independently rechecked where used.

## 6. Public submission

Submitted through `python3 release-process/submit_public.py --wave report --slot report --theme block --src working archive/report/REPORT.md --dest research/WALL_BRIDGES_NONABELIAN_BPLOC_DICHOTOMY_INERT_LABEL.md` (the integrator owns review, commit and push). `public repository` was never edited directly.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
