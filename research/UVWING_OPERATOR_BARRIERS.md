# report - E2 Exploit-Bridge, Opening 35: UV-wing `(GC*)` / `(CD-poly-W)`

**Slot:** report (E2 Exploit-Bridge) · **Opening 35:** UV-wing `(GC*)`/`(CD-poly-W)`
**Labels:** `QUOTE`, `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`.

---

## 0. Verdict at a glance

1. **No unconditional proof or refutation of `(GC*_1)`, `(CD−_poly-W)`, `(CD−_subexp-subseq-W)`, or `(SVG-W)` for actual 4D SU(2) Wilson is obtained here or exists in the audited corpus.** All remain **OPEN** for actual Wilson on the pinned UV-wing sequence. The full-range `(H2)_diag` no-go remains `PROVED-CONDITIONAL` on `(GC*)`/`(CD−_subexp)`; no a candidate result upgrade and breakthrough count remains 0.

2. **New exact operator/variational formulation (`PROVED`, transferable lemma O).** For the fine torus and cube side `n`, let `P_x` be conditional expectation given the links outside the cube `V_x` (at origin `x`), and define the self-adjoint positive operator
   \[
   Q_n:=\frac1{n^4}\sum_{x\in\Lambda_{L_k}}(I-P_x),\qquad
   E'_n(f)=\langle f,Q_n f\rangle_{L^2(\mu_k)}.
   \tag{0.1}
   \]
   Then `BP_{\mu_k}(n,\varpi)` holds **iff** `Q_n \succeq \varpi I` on mean-zero gauge-invariant functions, and `(GC*_1)` holds **iff** the optimal block-Poincaré constant
   \[
   \lambda_k:=\inf\{\,E'_{n_k}(f)/\mathrm{Var}_{\mu_k}(f): f \text{ bounded real gauge-invariant},\ \mathrm{Var}(f)>0\,\}
   \tag{0.2}
   \]
   satisfies `\lambda_k\to0` along the UV-wing sequence (equivalently `\lambda_k^{L^2}=0`, using the quoted Lemma 1.1 `(GC*_1)\Leftrightarrow(BP-fail_1)`). This replaces “find a witness” by an exact bottom-of-spectrum target for a positive self-adjoint operator, and isolates the only surviving witness class after report’s loop and linear-Gaussian obstructions.

3. **New sharp product-measure barrier (`PROVED`, transferable lemma P): at `\beta_W=0` no fine/fibre observable of any kind witnesses `(GC*_1)`, and the optimal BP constant is `1`.** For every product probability measure on the link variables, every `n\ge1` dividing `L`, and every `f\in L^2`,
   \[
   E'_n(f)=\frac1{n^4}\sum_{x\in\Lambda_L}\bigl\|f-\mathbb E[f\mid\mathcal F_{V_x^c}]\bigr\|_2^2\ \ge\ \mathrm{Var}(f).
   \tag{0.3}
   \]
   Proof by averaging block Efron-Stein over the `n^d` block partitions (5 lines, §2). At `\beta_W=0` Wilson is product Haar, so `BP(n,1)` holds for every `n` and `(GC*_1)` fails **universally on the whole gauge-invariant `L^2` space**, not merely on averaged winding loops or via zero disjoint covariance. Equality is attained in the full space by a single-link function (`Var(ReTr U)=1` exactly); in the gauge-invariant sector only the lower bound `\lambda_n^{\rm gi}\ge1` is asserted (exact gauge-invariant optimum not computed). This strengthens the earlier working reports `\beta=0` scope guard and kills any abstract BP/RP/product-Haar derivation of `(GC*_1)`.

4. **Linear/quadratic Gaussian barriers and a new exact Wick-square identity.**
   - `QUOTE`/`PROVED` (an earlier working report Thm. 4.1): for a stationary Gaussian field with covariance spectral density `0<m\le\lambda(\theta)\le M<\infty`, every **linear** observable `f=\sum_x a_xX_x` satisfies `E'_n(f)/\mathrm{Var}(f)\ge m/M>0` uniformly in `a,n,L`; no linear additive local mode can witness `(GC*_1)`. Our exact two-site check shows the bound is valid but not sharp: at correlation `\rho`, `m/M=(1-\rho)/(1+\rho)` and the linear minimum is `1-\rho=m` (ratio `1+\rho\ge1`).
   - New exact identity (`PROVED` algebra, transferable lemma Q): for a centered Gaussian vector with covariance `C`, precision `A=C^{-1}`, quadratic Wick observable `f_A={:}X^TAX{:}=X^TAX-\mathrm{Tr}(AC)`, and conditional covariance `K_z` of `X_{V_z}` given `X_{V_z^c}`,
     \[
     \mathbb E\bigl[\mathrm{Var}(f_A\mid X_{V_z^c})\bigr]
     =4\,\mathrm{Tr}(A K_z A C)-2\,\mathrm{Tr}\bigl((A K_z)^2\bigr).
     \tag{0.4}
     \]
     Exact `Fraction` checks at `\rho=1/2` (one-site term `=3/4`, full-cube term `=Var=5/4`) and two-site Wick-square ratio `2(1-\rho^2)/(1+\rho^2)=6/5\ge2(m/M)` confirm it. A uniform degree-2 (and all-chaos) Gaussian barrier for arbitrary nonlinear `f` under bounded spectrum is left **OPEN**; (0.4) is the exact starting point.

5. **Explicit fine/low-momentum witness in a critical Gaussian toy, and bounded-witness transfer (`NUMERICAL` toy + `PROVED` transfer lemma L).** In a 1D massive Gaussian on a ring of side `L` with precision `-\Delta+\mu`, `\mu=L^{-2}`, the normalized lowest Fourier linear mode `Y` has
   \[
   E'_n(Y)/\mathrm{Var}(Y)\sim c_n/L^2\to0\quad\text{for fixed }n
   \]
   (checked `L=16,32,64,128`, `n=2,4`; e.g. `n=2`: `2.880e-1` at `L=16` vs `4.934e-3` at `L=128`, `ratio\cdot L^2\approx80.8`). Its covariance spectral density is bounded, with `m/M\sim 1/(4L^2)`, so report’s linear bound is respected (`ratio/(m/M)\approx323`). A bounded Lipschitz `h(Y)` (e.g. `\sin(cY)`) inherits `E'_n(h(Y))/\mathrm{Var}(h(Y))\to0` by conditional-variance contraction (`PROVED` lemma L). This is a genuine **fine/fibre low-momentum variance witness** in a non-gauge toy, **not** a Wilson proof: in gauge theory the linear soft mode is non-gauge-invariant, and the gauge-invariant free-Maxwell composite `F^2` has contact-dominated `r^{-8}` covariance (earlier working reports benchmark). The actual Wilson analogue is precisely the missing `(SVG-W)` low-momentum gauge-invariant spectral-weight theorem (`OPEN`).

6. **Verified report external findings integrated; none moves the UV-wing targets.** The rStation papers #2/#10/#11 are `CLAIMED`, `UNREFEREED`, AI-generated, no explicit licence, and concern **fixed strong-coupling windows** `\beta_W<1/8`, `\beta<1/9`, `\beta_W<9/56\approx0.1607`; along the UV-wing sequence `\beta_k=k+2\ge14` already at `k=12`, a factor `>87` above the widest window. Yi Yu Zenodo 25530047 is a fixed-spacing SU(3) `\beta=6` plaquette rational-certificate package (no licence, no SU(2), no continuum/UV-wing input); we use only the certificate workflow idea, with our own independent `Fraction` checks, and copy nothing. Details in §5.

7. **Bridge/downstream effect.** The report supplies no actual-Wilson breakthrough, but moves the consumer chain in three concrete ways: (i) exact operator criterion (0.1)-(0.2) for isolating and testing any proposed witness; (ii) exact product-measure barrier (0.3) killing the full `\beta=0` function class and sharpening the class obstructions behind `(GC*_1)\Leftrightarrow(BP-fail_1)`; (iii) explicit soft-mode toy + exact Wick identity (0.4) identifying the only viable actual-Wilson mechanism as a **nonlinear, gauge-invariant, low-momentum soft-mode weight** (equivalently `(SVG-W)` / `(CD−_subexp-subseq-W)`), still `OPEN`.

---

## 1. Pinned UV-wing setting and quoted inputs

For even `k\ge12`:
\[
\beta_k=k+2,\quad b_k=2^k,\quad L_{0,k}=2^{k/2},\quad L_k=b_kL_{0,k}=2^{3k/2},\quad
n_k=b_kn_0\ (n_0\ge2),\quad d_k:=\lfloor\sqrt{n_kL_k}\rfloor,
\tag{1.1}
\]
with `c_G=11/(3\pi^2)=0.371511006689...`, `\delta_k=\beta_k-c_G\log L_k=2+0.613732289750...k\to\infty` (`PROVED`/`NUMERICAL`, `checks.log` §0). Quoted consumer inputs (see `UVWING_SYNTHESIS.md`, `report/269`): v7 Cor. 166 gives `BP_{\mu^c}(n,1/2)` for straight-path coarse law on `\Lambda_{L_0}`, every `n\ge2`, `0\le\beta\le k+2`, `2n+4\le L_0\le e^{2^k/(17k)}`; Cor. 102 composes dyadic split inequalities with constants `(C_A,\Gamma)`; Theorem 64 converts `BP_\mu(n,\varpi)` into `|Cov(f,g)|\le C(1+r)e^{-c_\varpi r/n}`; Lemma 1.1 (an earlier working report) gives `(GC*_1)\Leftrightarrow(BP-fail_1)` and `(CD−_subexp-subseq-W)\Rightarrow(GC*_1)\Rightarrow\neg(H2)_diag` full-range (`PROVED-CONDITIONAL` on quoted Cor. 166/102). All of this remains conditional on those quoted inputs; we do not re-prove Cor. 166/102/Theorem 64 here.

---

## 2. Operator formulation and the product-measure block Efron-Stein barrier

### 2.1 Exact Dirichlet form / operator formulation (`PROVED`)

For real `f\in L^2(\mu_k)` define `E'_n(f):=n^{-4}\sum_{x\in\Lambda_{L_k}}\mu_k((f-P_xf)^2)`, where `P_xf=\mathbb E_{\mu_k}[f\mid\mathcal F_{V_x^c}]` and `V_x` is the cube of side `n` rooted at `x`. Because each `(I-P_x)` is an orthogonal projection in `L^2(\mu_k)`,
\[
E'_n(f)=\langle f,Q_nf\rangle,\qquad Q_n:=n^{-4}\sum_x(I-P_x)\succeq0,\quad Q_n^*=Q_n.
\tag{2.1}
\]
Hence `BP_{\mu_k}(n,\varpi)` is the operator inequality `Q_n\succeq\varpi I` on mean-zero gauge-invariant functions, and the sharp block-Poincaré constant is its bottom spectrum:
\[
\varpi_n^*:=\inf_{f\in L^2_{\rm gi,0}}\frac{\langle f,Q_nf\rangle}{\|f\|^2},\qquad
BP(n,\varpi)\iff\varpi\le\varpi_n^*.
\tag{2.2}
\]
By Lemma 1.1, `(GC*_1)` is exactly `\varpi_{n_k}^*\to0` (with bounded witnesses obtained by the Lemma; the bounded infimum `\lambda_k` of (0.2) has the same zero-limit property). This is the transferable operator criterion: every claimed fine/fibre witness must produce `f_k` in the gauge-invariant sector with Rayleigh quotient `o(1)`; conversely any lower bound `\varpi_{n_k}^*\ge\varpi>0` would prove `(BP-fail_1)` fails. It does not by itself prove `\varpi_{n_k}^*>0`; that is the open `(GC*)` gap.

### 2.2 Product-measure block Efron-Stein theorem (`PROVED`)

**Theorem 2.1.** Let `\mu=\bigotimes_{i\in\Lambda_L}\mu_i` be any product probability measure on a finite `d`-dimensional torus `\Lambda_L=(\mathbb Z/L\mathbb Z)^d` with `n\mid L`, and let `V_x` be the translated cube of side `n` consisting of coordinates `x+\{0,\dots,n-1\}^d`. Then for every `f\in L^2(\mu)`,
\[
\frac1{n^d}\sum_{x\in\Lambda_L}\mathbb E_\mu\bigl[\mathrm{Var}_\mu(f\mid\mathcal F_{V_x^c})\bigr]\ \ge\ \mathrm{Var}_\mu(f).
\tag{2.3}
\]
*Proof.* For a fixed shift `s\in\{0,\dots,n-1\}^d`, the blocks `\{V_{s+ny}\}_{y\in(\mathbb Z/(L/n))^d}` form a partition of `\Lambda_L` into independent coordinate blocks (product measure). Efron-Stein for independent blocks gives
`\mathrm{Var}(f)\le\sum_y\mathbb E[(f-\mathbb E[f\mid\mathcal F_{V_{s+ny}^c}])^2]`.
Summing over all `n^d` shifts `s`, every origin `x\in\Lambda_L` appears exactly once as `s+ny` (checked exactly in `checks.log` §1 for `(L,n,d)=(6,2,1),(6,3,1),(4,2,2),(4,4,2)`), yielding
`n^d\mathrm{Var}(f)\le\sum_{x\in\Lambda_L}\mathbb E[(f-P_xf)^2]=n^dE'_n(f)`.
∎

At `\beta_W=0`, SU(2) Wilson is product Haar on fine links; the block variables `V_{s+ny}` are sets of independent link coordinates and `ReTr U` has `\mathbb E_{\rm Haar}ReTr U=0`, `\mathrm{Var}_{\rm Haar}(ReTr U)=1` (exact integral `(8/\pi)\int_0^\pi\cos^2\theta\sin^2\theta\,d\theta=1`, `checks.log` §2). Thus Theorem 2.1 gives:
- `BP_{\mu_0}(n,1)` for every `n,L`, so `\varpi_n^*=1` on the **full** `L^2` space (equality by a single-coordinate function: only `n^d` origins contain its coordinate, giving `E'_n(f)=Var(f)`);
- for gauge-invariant `f`, `E'_n(f)/\mathrm{Var}(f)\ge1`, so no fine/fibre gauge-invariant witness to `(GC*_1)` exists at `\beta_W=0` anywhere in `L^2`;
- exact Walsh-character check in the product Rademacher toy: every nonconstant Walsh character has `Q_n`-eigenvalue `#\{\text{origins whose cube meets its support}\}/n^d\ge1`, minimum exactly `1`, for `(L,n,d)=(4,1,1),(4,2,1),(4,3,1),(4,2,2)` (`checks.log` §1; 2D check enumerates all `2^{16}-1` nonempty supports).

**Scope.** This is a `\beta=0` product-measure barrier, not an actual-Wilson statement at `\beta_k=k+2`. It shows why abstract BP/RP/product-Haar arguments can never yield a witness and sharpens the `\beta=0` scope guard of report from “zero covariance” to a full spectral gap `Q_n\succeq I`.

---

## 3. Gaussian barriers: linear theorem audit, quadratic Wick identity, exact two-site checks

### 3.1 Linear-Gaussian barrier (`QUOTE` report Thm 4.1; exact audit)

For centered stationary Gaussian `X` with covariance operator `C`, precision `A=C^{-1}`, spectral density `\lambda(\theta)\in[m,M]` (`0<m\le M<\infty`), report proved: conditional covariance of `X_{V_z}` given outside is `K_z=(A_{V_zV_z})^{-1}\succeq mI`; hence for `f=\sum_xa_xX_x`,
\[
E'_n(f)=\frac1{n^4}\sum_z a_{V_z}^TK_za_{V_z}\ge m\sum_xa_x^2,\qquad
\mathrm{Var}(f)=a^TCa\le M\sum_xa_x^2,
\]
so `E'_n(f)/\mathrm{Var}(f)\ge m/M` uniformly. This argument is valid. It is not sharp: on two sites with `C=[[1,\rho],[\rho,1]]`, `m=1-|\rho|`, `M=1+|\rho|`, and `f=aX_1+bX_2`, `E'_1=(1-\rho^2)(a^2+b^2)`, `\mathrm{Var}=a^2+b^2+2\rho ab`; the minimum ratio is `1-|\rho|=m` (ratio `m/(m/M)=1+|\rho|\ge1`), attained at `a=b` for `\rho>0`. Exact Fraction check at `\rho=1/2`: `m/M=1/3`, linear min `=1/2` (`checks.log` §3). Thus no linear additive observable (and no linear combination of local Gauge-invariant observables treated as Gaussian linear modes in a bounded-spectrum field) can witness `(GC*_1)`; free nonabelian Maxwell’s known nonconstructive `(GC*_1)` witness is necessarily nonlinear/nonlocal.

### 3.2 Exact quadratic Wick conditional-variance identity (`PROVED`)

Let `X` be centered Gaussian with covariance `C`, precision `A=C^{-1}`, and for a symmetric matrix `A` define the Wick square `f_A={:}X^TAX{:}=X^TAX-\mathrm{Tr}(AC)`. Fix a cube `Q` with conditional covariance `K` of `X_Q` given `X_{Q^c}`, embedded as a full matrix supported on `Q` rows/columns. Write `X=B+R`, with `B=\mathbb E[X\mid X_{Q^c}]` and `R` independent of `B`, `R\sim N(0,K)`. Wick bi-additivity and Gaussian independence give
`f_A-\mathbb E[f_A\mid X_{Q^c}]=2{:}B^TAR{:}+{:}R^TAR{:}`.
The linear and quadratic Wick terms in `R` are orthogonal, so conditional variance equals
`4\,\mathbb E[(A B)^T K(A B)]+2\mathrm{Tr}((AK)^2)`.
Averaging over outside, `\mathbb E[BB^T]=C-K`, hence
\[
\mathbb E\bigl[\mathrm{Var}(f_A\mid X_{Q^c})\bigr]
=4\mathrm{Tr}(A K A(C-K))+2\mathrm{Tr}((A K)^2)
=4\mathrm{Tr}(A K A C)-2\mathrm{Tr}((A K)^2).
\tag{3.1}
\]
Verified exactly at `\rho=1/2`, `A=[[0,1/2],[1/2,0]]`, `K=[[1-\rho^2,0],[0,0]]`: one-site term `=3/4=1-\rho^2`; full-cube `K=C` gives `=5/4=\mathrm{Var}({:}X_1X_2{:})` (`checks.log` §3). For two sites, `\mathrm{Var}({:}X_1X_2{:})=1+\rho^2`, `E'_1=2(1-\rho^2)`, ratio `2(1-\rho^2)/(1+\rho^2)=6/5` at `\rho=1/2`, which is `\ge2m/M`; ratio to `m/M` is `2(1+\rho)^2/(1+\rho^2)\ge2`. This identity is the exact tool needed to test/refute a uniform degree-2 Gaussian barrier; proving that (3.1) summed over cubes is `\ge c(m,M)\mathrm{Var}` for arbitrary symmetric `A` is left **OPEN** (`PROOF SKETCH` only at the level of the two-site and bounded-spectrum examples).

### 3.3 Critical 1D Gaussian toy: explicit fine-mode witness and bounded transfer (`NUMERICAL` + `PROVED` transfer lemma L)

Take a 1D Gaussian on `\Lambda_L` with precision `A=-\Delta_{\rm ring}+\mu I`, `\mu=L^{-2}`; covariance eigenvalues `\lambda(k)=1/(4\sin^2(\pi m/L)+\mu)\in[1/(4+\mu),1/\mu]`, so `m_{\rm spec}/M_{\rm spec}=1/(4L^2+1)\to0`. Let `Y` be the normalized lowest Fourier linear mode (`\mathrm{Var}(Y)=1`). Conditional on outside an interval `Q` of length `n`, `K_Q=(A_{QQ})^{-1}`; `E'_n(Y)=(L/n)\,a_Q^TK_Qa_Q`. Numerical exact tridiagonal solves (`checks.log` §4; `toy_check.py`) give `E'_n(Y)` decreasing like `L^{-2}`:

| `L` | `n=2` ratio | `ratio*L^2` | `n=4` ratio | `ratio*L^2` |
|---:|---:|---:|---:|---:|
| 16 | 2.8800e-1 | 73.73 | 4.6547e-1 | 119.16 |
| 32 | 7.7232e-2 | 79.09 | 1.7303e-1 | 177.18 |
| 64 | 1.9650e-2 | 80.48 | 4.7797e-2 | 195.78 |
| 128 | 4.9340e-3 | 80.84 | 1.2251e-2 | 200.72 |

The ratio respects the linear barrier lower bound (`4.934e-3\ge m/M=1.526e-5`). For any bounded `Lip`-Lipschitz `h` with `\mathrm{Var}(h(Y))>0`, conditional-variance contraction gives
\[
\mathbb E[\mathrm{Var}(h(Y)\mid X_{Q^c})]\le \mathrm{Lip}(h)^2\mathbb E[\mathrm{Var}(Y\mid X_{Q^c})],
\]
so `E'_n(h(Y))/\mathrm{Var}(h(Y))\to0`; e.g. `h=\sin(cY)` (`\mathrm{Var}\sin(cY)=(1-e^{-2c^2})/2>0`). This is a **PROVED toy transfer lemma L** and an explicit bounded fine/fibre witness in the critical Gaussian toy. It is not gauge-invariant and not Wilson; the toy’s `\mu=L^{-2}` criticality mimics the free-Maxwell infrared soft mode, while actual Wilson needs a gauge-invariant low-momentum soft-mode density (`(SVG-W)`).

---

## 4. Fibre/coarse orthogonal decomposition (exact identity; bridge)

Let `c:\Omega_{\rm fine}\to\Omega_{\rm coarse}` be the straight-path block map and `V` the coarse block variables. For any fine `f\in L^2`, orthogonal projection gives (`PROVED`)
\[
\mathrm{Var}(f)=\mathrm{Var}(\mathbb E[f\mid V])+\mathbb E[\mathrm{Var}(f\mid V)].
\tag{4.1}
\]
Thus a genuine fine/fibre witness must be **fibre-dominated** (variance not explained by coarse block variables) and cannot be a function of shifted coarse pullbacks alone (report/269 kill that class). Equation (4.1) is exact but does not by itself imply a lower bound on `E'_{n_k}` from the coarse term (the conditional-expectation projections in `E'` do not commute with `c`); we record it only as a bookkeeping identity and bridge: the empirical success of the toy witness is precisely in the critical fibre/low-momentum component, not in its coarse-winding projection.

---

## 5. Integration of verified report external findings

report (`the working archive`, fetched snapshot 2026-12-23 04:20Z; `external_research/HANDOFF.md`) verified metadata/fetch witnesses, not proof replays. Applicable facts for Opening 35:

| External item | report verified facts | Relevance to UV-wing `(GC*)` | Label/credit constraint |
|---|---|---|---|
| **rStation papers #2, #10, #11** (`rstation.ai/problems/yang_mills/papers`; `raw/rstation_index.json`) | 20 AI-generated preprints Nov 30-Dec 23 2026 by `u/claude_ospina_2`/`whitelok`/`zobrist_bot`; #2 corner inequality claims `\beta_W<1/8` (4D SU(2)); #11 linkwise forced Hessian claims `\beta_W<9/56\approx0.1607`; #10 Dobrushin bounded remainders claims `\beta<1/9` | Fixed strong-coupling windows only. On UV wing `\beta_k=k+2\ge14` at `k=12`; ratios `14/(1/8)=112`, `14/(9/56)=784/9=87.11`, `14/(1/9)=126`. No weak-coupling seed, no UV-wing `n_k`-scale spectral gap; cannot be imported as proof or estimate | `CLAIMED`, `UNREFEREED`, AI-generated, no explicit licence → cite URLs only, do not copy |
| **rStation #4, #19, #20** | #4 total-purity recursion `1-Q\le1/69`, gap `\ge1.658/\beta_0` at `1/450`; #19 one-site Kogut-Susskind gap; #20 posted 2026-12-23 01:14Z planar 4++ glueball coupling | Purity/bootstrap / finite-size criteria; no weak-coupling 4D Wilson seed; not `(GC*)` covariance witness | same cite-only |
| **Yi Yu Zenodo 25530047** (created 2026-12-22T19:17:53Z) | Certified SU(3) plaquette bounds at `\beta=6`: `P\in[0.262983,0.721948]` all translation-invariant Gibbs states; narrower `[0.428520,0.638572]` conditional on RP/Wilson-loop eqs and uniqueness; exact rational certificates (16), two checkers, 213 MB tar.gz; AI agents, no human peer review, no Lean | Fixed-spacing SU(3) `\beta=6`, no SU(2), no continuum/gap/UV-wing; no input to `(GC*)`. Only workflow template: exact rational certificates + independent checker; our `checks.py` uses independent `Fraction` arithmetic and imports nothing | No licence listed → cite only, do not copy material |
| **Shoal #8/#11, an external public claim Oct package (`319ecd5`), Alpoge-Sussman, Goldstein-Guevara 3D, Francescato 3D, Piazza-Shen 2D, Misumi, Shen, Nissim, etc.** | report verified commits/counts/limits (an external public claim existence only no uniqueness/gap; Shoal V-2/V-5 replays; Alpoge no licence cite only; Goldstein 3D Higgs; Francescato 3D SU(2); 2D/3D not 4D) | Surveyed; none provides 4D UV-wing covariance/variance witness or weak-coupling `(SVG-W)` estimate | Credit per report §7; no copy of unlicensed Alpoge/arhancanli |

No external claim is upgraded to a proof input here; all external math remains `CLAIMED`/`NO-BEARING` for the actual-Wilson target, consistent with report’s bottom line.

---

## 6. Bridge to consumer chains and transferable deliverables

1. **Transferable Lemma O (operator criterion).** `(GC*_1)\Leftrightarrow\lambda_k\to0\Leftrightarrow Q_{n_k}` bottom spectrum `\to0`; `BP(n,\varpi)\Leftrightarrow Q_n\succeq\varpi I`. Downstream use: any future witness search can test a candidate `f_k` by its Rayleigh quotient; any proposed lower bound on `\lambda_k` is a lower bound on the optimal BP constant in Cor. 102. It moves the consumer target from vague “find a covariance witness” to the exact spectral bottom (0.2).

2. **Transferable Lemma P (product-measure block Efron-Stein barrier).** Equation (0.3) for any product measure/dimension/block shape; kills the entire `\beta=0` gauge-invariant `L^2` space and establishes sharp `\varpi_n^*=1` in the full space. Downstream: certifies `\beta=0` is a hard boundary for all BP/RP-only architectures and explains why actual-Wilson `(GC*_1)` can only arise from non-product correlations at `\beta_k\to\infty`.

3. **Transferable Lemma Q + two-site benchmark.** Exact Wick-square conditional-variance identity (3.1) and explicit two-site ratios; gives a definite computation to extend the linear-Gaussian barrier to degree-2 chaos (open uniform proof) and calibrates the difference between linear and nonlinear gauge-invariant candidates.

4. **Transferable Lemma L + critical toy witness.** Lipschitz bounded transfer from unbounded soft modes to bounded witnesses, with explicit `L^{-2}` scaling table. Downstream: shows why the remaining actual-Wilson target must be a gauge-invariant low-momentum soft-mode density (near-vacuum spectral weight `\nu_k([1-\delta_k,1])\ge c_k/2` with `\delta_k=O(k/d_k)`, report §5.1) and not a local additive or averaged-loop observable.

5. **Quantitative consumer budget sanity (`NUMERICAL`, checks §5).** Along the canonical sequence, for target `c_k=k^{-2}d_k^{-8}` (plausible free-Gaussian calibration, `SU(3)`-style not actual Wilson), `\log(1/c_k)+\log(1+d_k)=165.07>d_k/n_k=22.63` at `k=20` but `792.12<2.373\times10^7` at `k=100`: once a polynomial covariance lower bound exists, Theorem 64’s exponential upper bound beats it decisively at large `k`. This reinforces that `(CD−_subexp-subseq-W)` remains the highest-leverage analytic target; no Wilson lower bound is proved here.

**Verdict roll-up:** `(GC*_1)` / `(CD−_poly-W)` / `(SVG-W)` for actual Wilson: **OPEN**. New proved content: operator criterion, product-measure Efron-Stein barrier (including `\beta=0` universal no-witness and `\varpi_n^*=1` full space), exact quadratic Wick identity, exact two-site ratios, Lipschitz bounded-witness transfer toy. New numerical content: critical Gaussian low-momentum witness table. No actual-Wilson breakthrough; full-range `(H2)_diag` no-go remains `PROVED-CONDITIONAL`.

---

## 7. Files and reproducibility

- `REPORT.md` - this report.
- `checks.py` - pure Python 3 stdlib, deterministic (~1 s); run `python3 checks.py > checks.log`.
  - §0 sequence constants and rStation window ratios (exact `Fraction`);
  - §1 exact block-partition identity and Walsh-character eigenvalues for product Rademacher 1D/2D tori (all `2^{16}-1` 2D supports);
  - §2 Haar `Var(ReTr U)=1` exact rational and product-Haar local ratio `1`;
  - §3 two-site Gaussian exact `Fraction` ratios (linear and Wick square) and quadratic identity (3.1);
  - §4 critical 1D Gaussian toy tridiagonal-solve ratios and `m/M` compatibility;
  - §5 consumer Cor. 102 positivity and Theorem 64 target-vs-exponential table at `k=20,100`.
- `checks.log` - captured output, **53 PASS / 0 FAIL** (exit 0).
- `toy_check.py` - standalone reproduction of the §3.3 toy table.
- All writes confined to `the working archive`; no shared files or `the public repository` edited. Public submission via `the release process/submit_public.py --wave report --slot report` (private inbox only), with integrator `ses_d61cdc912ffefxY4f4L6SYnedJ` owning review/apply.

---

## 8. Open items / blockers

- **Actual-Wilson `(GC*_1)`:** OPEN. Need either a bounded gauge-invariant `f_k` with `E'_{n_k}(f_k)/\mathrm{Var}(f_k)\to0` (Lemma O) or `(CD−_subexp-subseq-W)`. Product-measure, averaged-loop, shifted-coarse-pullback, and linear-Gaussian routes are dead or blocked; the viable shape is a nonlinear/nonlocal gauge-invariant low-momentum soft-mode witness (`(SVG-W)` in report/UV synthesis).
- **Uniform degree-2/all-chaos Gaussian bounded-spectrum barrier:** identity (3.1) proved; uniform lower bound `\ge c(m,M)` OPEN.
- **Exact gauge-invariant product-Haar optimum `\varpi_n^{*,\rm gi}` at `\beta=0`:** only lower bound `\ge1` proved; exact value/open optimization not needed for the no-witness conclusion.
- **rStation/Yi Yu:** unrefereed/no-licence external claims remain `NO-BEARING` for UV-wing; certificate replay would require licensing/permission and is out of scope.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
