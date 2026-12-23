# report - Opening 37: R11 Bessel recurrence and intermediate-law invariants

**Slot:** report · **Opening 37** · **Role:** E1 Exploit-Recent
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`.

---

## 0. Verdict at a glance

1. **`PROVED` algebraic characterization (Bessel rigidity, density/decaying class).** For a positive class single-plaquette law on SU(2) with normalized Fourier ratios
   `r_n = c_n/c_0 = (1/(n+1)) E[χ_n]`, `r_0=1`, define
   \[
   W_n(r)=(n+1)r_n(r_n-r_{n+2})-(n+2)r_{n+1}(r_{n-1}-r_{n+1}),\qquad
   \mathcal W_n(r)=\frac{W_n(r)}{n+1}.
   \]
   (This matches report: `\mathcal W_1=r_1(r_1-r_3)-\tfrac32 r_2(1-r_2)`.) If `r_n\ne0` for all `n\ge1`, `W_n(r)=0` for all `n\ge1`, and `|r_n|` is polynomially bounded (automatic for any positive class probability measure: `|E\chi_n|\le n+1` gives `|r_n|\le1`), then either
   - **exceptional `\lambda=0` line** `r=(1,a,1,a,1,a,\ldots)` (`a∈\mathbb R`), or
   - **Wilson curve** `r_n=I_{n+1}(\beta)/I_1(\beta)` for a unique real `\beta=2/\lambda\neq0` (`\lambda=2/\beta` in the Bessel recurrence).
   If moreover `r_n\to0` (which holds for every single-plaquette law with density in `L^1`(Haar), in particular every continuous/positive density weight), the exceptional line is excluded (`r_{2k}=1\nrightarrow0`) and **`W_n=0\ \forall n\ge1` forces the Wilson law**. `\beta=0` is product Haar (`r_n=0` for `n\ge1`). Thus rigidity is **PROVED** in the physical density class.
2. **`COUNTEREXAMPLE` to unconditional positive-measure rigidity.** As a probability measure on conjugacy classes of SU(2), the exceptional line is realized for every `|a|\le1` by the positive class measure with angle density
   \[
   h_a(\theta)\,d\theta=\frac{1+a\cos\theta}{\pi}\,d\theta,\qquad \theta\in[0,\pi],
   \]
   which has cosine moments `c_0=1, c_1=a/2, c_j=0 (j\ge2)` and character ratios `r_{2k}=1`, `r_{2k+1}=a`. It satisfies `W_n=0` for **all** `n\ge1` and is **not Wilson**. It is singular with respect to Haar (`d\mu_a/dU=(1+a\cos\theta)/(2\sin^2\theta)` is non-integrable at `\theta=0` and/or `\pi`), so it does not contradict (1). `|a|\le1` is necessary and sufficient (Toeplitz PSD of cosine moments; `h_a\ge0` gives sufficiency). **Recommendation:** state R11 rigidity with the explicit hypothesis `r_n\to0` or `L^1` density; do not state it for arbitrary positive Radon single-plaquette laws.
3. **`PROVED` exceptional line is blocking-invariant.** The central-product/2D character-RG blocking `T_p: r_n\mapsto r_n^p` (`p\ge2`, e.g. `p=4` for a `2\times2` block) maps the exceptional line to itself: `(1,a,1,a,\ldots)\mapsto(1,a^p,1,a^p,\ldots)`. In particular `a=0` gives a **non-Wilson positive class measure fixed by every `T_p`** (`h_0=1/\pi`). So even imposing `W_n(T_p r)=0` and closure under blocking does not isolate Wilson if singular laws are admitted.
4. **`PROVED` finite-truncation non-Wilson smooth solutions for every `N\ge1`.** Fix `\beta>0`, `\lambda=2/\beta`, Wilson ratios `r^W_n=I_{n+1}(\beta)/I_1(\beta)`, and the rational perturbation sequence `\delta_0=0,\delta_1=1,\delta_{n+1}=\delta_{n-1}-\lambda(n+1)\delta_n`. Then for every `N\ge1` and every sufficiently small nonzero `\varepsilon`,
   \[
   w_\varepsilon(U)=w^W_\beta(U)+\varepsilon\sum_{m=1}^{N+2}(m+1)\delta_m\chi_m(U)
   \]
   is a **strictly positive smooth** normalized single-plaquette density, is **not Wilson**, satisfies **`W_1=\cdots=W_N=0` exactly**, and has its Wilson tail restored: `W_n=0` for all `n\ge N+4` (the defect is confined to `n\in\{N+1,N+2,N+3\}`). At `\beta=1` (`\lambda=2`), `\delta_1,\delta_2,\delta_3,\delta_4,\delta_5=1,-4,25,-204,2065`. Hence no finite truncation of the `W_n` system forces Wilson, and even `W_1=\cdots=W_N=0` with `W_n=0` for all `n\ge N+4` still allows non-Wilson smooth laws; infinite order is essential.
5. **`PROVED` blocking action on `W_n` (exact leading terms).** For `p\ge2` and Wilson `r^W`, the leading germ of the normalized invariant of the blocked law is
   \[
   \mathcal W_n(T_p r^W)
   =\frac{1-\left(\frac{n+1}{n+2}\right)^{p-1}}{\bigl(2^n (n+1)!\bigr)^{2p}}\;\beta^{2np}+O(\beta^{2np+2})>0
   \qquad(\forall n\ge1,\ p\ge2).
   \]
   Thus every coarse-graining power `p\ge2` sends the Wilson curve **off** the Wilson locus at exact order `\beta^{2np}` with strictly positive rational coefficient. For `p=4,n=1`: `19\beta^8/1769472` (reproduces report); `p=4,n=2`: `37\beta^{16}/7044820107264`; `p=2,n=1`: `\beta^4/768`. For the **exact 4D one-step (`b=2`) blocked law**, using Fourier ratios `r_m=E[\chi_m]/(m+1)` and the corrected coarse marginal `E[\chi_1]` through `\beta^{12}` (report) plus exact `E[\chi_2]=3r_2^4`, `E[\chi_3]=4r_3^4` through `\beta^{12}`,
   \[
   \mathcal W_1^{\rm 4D\,coarse}=\frac{19}{1769472}\beta^8-\frac{7}{1769472}\beta^{10}
   +\frac{1183}{424673280}\beta^{12}+O(\beta^{14}),
   \]
   versus the 2D character-RG rung-1 law `\mathcal W_1^{\rm 2D\,rung1}=19\beta^8/1769472-7\beta^{10}/1769472+373\beta^{12}/424673280+\cdots`: they agree through `\beta^{10}` and first split at `\beta^{12}` by `(1183-373)/424673280=1/524288`. So the exact 4D one-step coarse law is non-Wilson at `\beta^8` with the same leading invariant as the 2D toy, but the two are distinguished by the third invariant coefficient.
6. **`NUMERICAL` (global sign).** Over `\beta\in[0.05,40]`, `\mathcal W_n(T_p r^W)>0` for all `n=1,\dots,6`, `p=2,4` (grid check in `checks.py` §5). The exact leading germ is `PROVED`; global positivity of `\mathcal W_n(T_p r^W)` for all `\beta>0` is not proved here (`OPEN`/`PROOF SKETCH WITH GAPS`).
7. **Scope / no overclaim.** All statements in §0.1-§0.5 are **exact single-plaquette algebra/classification**. They are not actual 4D SU(2) Wilson `(H2)`, `(H1)`, `E`, or mass-gap theorems. The exact 4D blocked law being non-Wilson means a Wilson-only single-plaquette lemma cannot cover the `j<k` intermediate tower laws (`(H2)_diag` remains `OPEN`; `OPEN` in report/154 and unchanged). No top-tier/a breakthrough and no public claim of a 4D gap is made.

---

## 1. Setup, conventions, and exact identities

Let `U=U(\theta)` be a conjugacy-class element of SU(2), `\theta\in[0,\pi]`, with Haar `dU=(2/\pi)\sin^2\theta\,d\theta`, characters `\chi_n(U)=\sin((n+1)\theta)/\sin\theta=U_n(\cos\theta)`, `\chi_0=1`, orthonormal `\int\chi_n\chi_m\,dU=\delta_{nm}`. A normalized class single-plaquette density expands as
\[
w(U)=\sum_{n\ge0}(n+1)c_n\chi_n(U),\qquad c_0=1,\qquad
r_n:=\frac{c_n}{c_0}=c_n,
\]
so `r_0=1` and `E[\chi_n]=\int\chi_n w\,dU=(n+1)r_n`. (For the Wilson weight `w_\beta(U)=e^{\beta\cos\theta}/Z_\beta`, `Z_\beta=2I_1(\beta)/\beta`, one has `c_n=2I_{n+1}(\beta)/\beta`, hence `r_n=I_{n+1}(\beta)/I_1(\beta)`. Note `E[\chi_1]=2I_2/I_1=2r_1`, matching report's `t=2r_1`.)

**Bessel recurrence (report Lemma 2.1; re-verified here).** `I_{\nu-1}(\beta)-I_{\nu+1}(\beta)=\frac{2\nu}{\beta}I_\nu(\beta)` gives, for `n\ge1`,
\[
r_{n-1}-r_{n+1}=\frac{2(n+1)}{\beta}r_n=\lambda(n+1)r_n,\qquad \lambda:=\frac{2}{\beta}\in\mathbb R.
\tag{1}
\]
Eliminating `\beta` (dividing by `(n+1)r_n`) yields the **normalized Wilson invariant**
\[
\mathcal W_n(r):=r_n(r_n-r_{n+2})-\frac{n+2}{n+1}r_{n+1}(r_{n-1}-r_{n+1})=0
\tag{2}
\]
(equivalently `W_n=(n+1)\mathcal W_n=(n+1)r_n(r_n-r_{n+2})-(n+2)r_{n+1}(r_{n-1}-r_{n+1})`). Exact determinant form:
\[
W_n(r)=\det\begin{pmatrix}(n+1)r_n & (n+2)r_{n+1}\\ r_{n-1}-r_{n+1} & r_n-r_{n+2}\end{pmatrix}.
\tag{3}
\]
Whenever `r_n\ne0`, define `q_n:=(r_{n-1}-r_{n+1})/((n+1)r_n)`. Then `\mathcal W_n=0\iff q_n=q_{n+1}` (when also `r_{n+1}\ne0`); hence `W_n=0\ \forall n\ge1` with all `r_n\ne0` is equivalent to `q_n\equiv\lambda`, i.e. the linear recurrence (1). `checks.py` verifies (2) for `n=1..6` and (1) for `n=1..5` through `\beta^{24}` in exact rational arithmetic, plus (3).

---

## 2. Rigidity theorem and the exceptional singular branch

### 2.1 PROVED theorem (density / decaying class, nonzero ratios)

**Theorem 2.1 (`PROVED`).** Let `r_0=1`, `r_n\in\mathbb R` (`n\ge1`) with `|r_n|\le C(1+n)` (which holds for character ratios of any positive class probability measure since `|\chi_n|\le n+1`), and suppose `r_n\ne0` for all `n\ge1` and `W_n(r)=0` for all `n\ge1`. Then for some `\lambda\in\mathbb R`:
- if `\lambda=0`: `r_{2k}=1`, `r_{2k+1}=a:=r_1` for all `k\ge0`;
- if `\lambda\ne0`, putting `\beta=2/\lambda\in\mathbb R`: there is a constant `A` with `r_n=A\,I_{n+1}(\beta)` for all `n\ge0`; the normalization `r_0=1` gives `A=1/I_1(\beta)` and `r_n=I_{n+1}(\beta)/I_1(\beta)` (the Wilson law at coupling `\beta`).

*Proof.* `W_n=0` with all `r_n,r_{n+1}\ne0` gives `q_n=q_{n+1}` for all `n\ge1`; hence `q_n=\lambda` constant and recurrence (1). For fixed `\lambda\ne0`, `\beta=2/\lambda`, the two sequences `I_{n+1}(\beta)` and `(-1)^n K_{n+1}(\beta)` (`n\ge0`, modified Bessel `I,K`) form a basis of solutions of (1) (the standard Bessel recurrence). The second grows like `\Gamma(n+1)(2/|\beta|)^{n+1}` faster than any polynomial (`K_\nu(x)\sim\frac12\Gamma(\nu)(x/2)^{-\nu}` as `\nu\to\infty` for fixed `x>0`), so the polynomial bound forces its coefficient to vanish. Hence `r_n=A I_{n+1}(\beta)`, and `r_0=1` fixes `A=1/I_1(\beta)`. For `\lambda=0`, (1) gives `r_{n+1}=r_{n-1}` for all `n\ge1`, i.e. `r_{2k}=r_0=1`, `r_{2k+1}=r_1=a`. ∎

**Corollary 2.2 (`PROVED`).** If in addition `r_n\to0` as `n\to\infty` (in particular if the single-plaquette law has an `L^1`(Haar) density `w`: approximate `w` in `L^1` by continuous `w_k`; since `|χ_n|/(n+1)\le1`, `|r_n(w)-r_n(w_k)|\le\|w-w_k\|_1`, and for continuous `w_k`, `r_n(w_k)=\frac{2/\pi}{n+1}\int_0^\pi w_k(\theta)\sin((n+1)\theta)\sin\theta\,d\theta\to0` by Riemann-Lebesgue and `1/(n+1)\to0`; hence `r_n(w)\to0`), then `\lambda=0` is excluded because `r_{2k}=1\nrightarrow0`. Hence `W_n=0\ \forall n\ge1` implies `r_n=I_{n+1}(\beta)/I_1(\beta)` for a unique `\beta\in\mathbb R` (`\beta=0` iff `r_n=0\ \forall n\ge1`, product Haar). ∎

*Remarks on zeros.* In Corollary 2.2 we assumed `r_n\ne0`. If two consecutive `r_m=r_{m+1}=0`, then `W_{m+1},\ldots` forces all `r_n=0` for `n\ge m+1`, and `W_m,W_{m-1},\ldots` forces all earlier `r_n=0` (`r_1=\cdots=r_m=0`), which is Haar (Wilson `\beta=0`). Isolated zero patterns include non-decaying algebraic solutions such as `(1,c,0,c,0,c,\ldots)` (not Haar unless `c=0`) and the exceptional line `a=0` `(1,0,1,0,\ldots)`; a complete classification of zero patterns **without** `r_n\to0` is `OPEN` and is not needed for the density-class corollary. The all-nonzero hypothesis is stated explicitly; we do not claim it away.

### 2.2 COUNTEREXAMPLE: positive singular measures satisfying all `W_n=0`

**Proposition 2.3 (`PROVED`/`COUNTEREXAMPLE`).** For every `a\in[-1,1]` define on `SU(2)` the class probability measure `\mu_a` by
\[
\int_{\mathrm{SU(2)}} f(U)\,d\mu_a(U)=\int_0^\pi f(U(\theta))\,\frac{1+a\cos\theta}{\pi}\,d\theta .
\]
Then `\mu_a` is a positive probability measure, its Haar density is `(1+a\cos\theta)/(2\sin^2\theta)` (not `L^1`, so `\mu_a` is singular w.r.t. Haar), its character ratios are
\[
r_{2k}=1,\qquad r_{2k+1}=a\qquad(k\ge0),
\]
and therefore **`W_n(r)=0` for all `n\ge1`** for every `a\in[-1,1]`. None of these measures is a Wilson law (for finite `\beta`, Wilson has `r_2=I_3(\beta)/I_1(\beta)<1` for `\beta>0` and `r_1\in(-1,1)`; here `r_2=1`).

*Proof.* `h_a(\theta)=(1+a\cos\theta)/\pi\ge0` on `[0,\pi]` for `|a|\le1`, and `\int_0^\pi h_a=1`. Its cosine moments are `c_0=1`, `c_1=\int\cos\theta\,h_a=a/2`, `c_j=\int\cos j\theta\,h_a=0` for `j\ge2` (elementary: `\int_0^\pi\cos j\theta\cos\theta\,d\theta=\frac{\pi}{2}\delta_{j1}` for `j\ge1`, plus `\int_0^\pi\cos j\theta\,d\theta=\pi\delta_{j0}`). Use
\[
\chi_{2k}(U(\theta))=1+2\sum_{j=1}^k\cos(2j\theta),\qquad
\chi_{2k+1}(U(\theta))=2\sum_{j=0}^k\cos((2j+1)\theta),
\]
so `r_{2k}=c_0=1`, `r_{2k+1}=2c_1=a` (all higher odd cosine moments vanish). The sequence `(1,a,1,a,\ldots)` satisfies `r_{n-1}-r_{n+1}=0` for `n\ge1` (`\lambda=0`), hence `q_n=0` where defined and the explicit check `W_n=0` for all `n` (also exact rational verification in `checks.py` §3 for `n=1..10` and several `a`). Necessity of `|a|\le1`: the cosine sequence `c_0=1`, `c_1=a/2`, `c_j=0` (`j\ge2`) must have all Toeplitz matrices `(c_{|i-j|})_{0\le i,j\le N}\succeq0`; the tridiagonal matrix with diagonal `1` and off-diagonal `a/2` has eigenvalues `1+a\cos(k\pi/(N+1))`, whose minimum tends to `1-a` (`a>0`) or `1+a` (`a<0`), giving `|a|\le1`. ∎

**Why this matters for R11.** If the phrase "single-plaquette law" is taken to mean an arbitrary positive probability measure on SU(2), then `W_n=0\ \forall n` does **not** force Wilson: `\mu_a` is a counterexample for every `a\in[-1,1]`. The singular component is exactly the `\lambda=0` branch of Theorem 2.1. In lattice gauge theory the single-plaquette weight is normally a density (`L^1`/continuous/positive function) and Corollary 2.2 applies; we recommend the campaign always state "`W_n=0\ \forall n` plus `L^1` density (or `r_n\to0`)" as the rigidity hypothesis, and never cite unconditional positive-measure rigidity.

### 2.3 Finite truncation non-Wilson solutions (smooth densities)

**Theorem 2.4 (`PROVED`).** Fix `\beta>0`, `N\ge1`, `\lambda=2/\beta`, `r_n^W=I_{n+1}(\beta)/I_1(\beta)`. Define rational `\delta_n` by `\delta_0=0,\delta_1=1` and
\[
\delta_{n+1}=\delta_{n-1}-\lambda(n+1)\delta_n,\qquad n\ge1.
\tag{4}
\]
Let `w_\beta^W(U)=e^{\beta\cos\theta}/Z_\beta>0` be the Wilson density and
\[
h_N(U)=\sum_{m=1}^{N+2}(m+1)\delta_m\chi_m(U),\qquad w_\varepsilon(U)=w_\beta^W(U)+\varepsilon h_N(U).
\]
Then `h_N` is a nonzero continuous class function with `\int h_N\,dU=0`, and there exists `\varepsilon_N>0` such that for every `0<|\varepsilon|<\varepsilon_N`:
1. `w_\varepsilon>0` everywhere and `\int w_\varepsilon\,dU=1`, so it is a smooth positive single-plaquette density;
2. its ratios `r_n(\varepsilon)` satisfy `r_n(\varepsilon)=r_n^W+\varepsilon\delta_n` for `1\le n\le N+2` and `r_n(\varepsilon)=r_n^W` for `n\ge N+3`;
3. `q_n=\lambda` for `n=1,\dots,N+1` and therefore `W_n(\varepsilon)=0` for `1\le n\le N`;
4. `W_n(\varepsilon)=0` for all `n\ge N+4` (tail restoration), while `w_\varepsilon` is **not** a Wilson density.

*Proof.* Since `w_\beta^W` is smooth and strictly positive on the compact group, `\min w_\beta^W>0`, and `\|h_N\|_\infty<\infty`; choose `\varepsilon_N<\min w_\beta^W/\|h_N\|_\infty`. Normalization is preserved because `\delta_0=0` (no `\chi_0` term in `h_N`). Orthonormality of `\chi_m` and the convention `r_n=(1/(n+1))\int\chi_n w_\varepsilon\,dU` give (2). For `n\le N+1`, both `r^W` and `\delta` satisfy (1) with the same `\lambda`, hence `q_n=(r_{n-1}(\varepsilon)-r_{n+1}(\varepsilon))/((n+1)r_n(\varepsilon))=\lambda` for `n=1,\dots,N+1`; `\mathcal W_n=0` follows from `q_n=q_{n+1}` for `1\le n\le N`. For `n\ge N+3`, `r_n(\varepsilon)=r_n^W`, so for `n\ge N+4` all five ratios entering `W_n` are Wilson ratios; `W_n=0`. Non-Wilson: if `w_\varepsilon` were Wilson at some `\beta'`, its sequence would satisfy `q_1=2/\beta'`; but our `q_1=\lambda=2/\beta` (recurrence at `n=1` holds for `N\ge1`), so `\beta'=\beta`; then `r_1(\varepsilon)=r_1^W+\varepsilon\neq r_1^W` contradicts the Wilson ratio at `\beta`. ∎

*Concrete beta=1 values.* `\lambda=2`, `\delta_1=1`, `\delta_2=-4`, `\delta_3=25`, `\delta_4=-204`, `\delta_5=2065`, `\delta_6=-24984` (exact Fractions; `checks.py` verifies them and `W_1=\dots=W_N=0`, `W_{N+4}=0` numerically at 60-digit precision for `N=1..5`, and positivity of the resulting density on a `\theta` grid). Thus every finite truncation `W_1=\cdots=W_N=0` has smooth non-Wilson positive density solutions; no finite subset of the `W_n` suffices for rigidity.

### 2.4 Blocking action on `W_n`

**Proposition 2.5 (`PROVED` exact germ; `NUMERICAL` global sign).**
(a) The `p`-fold central-product/character-RG blocking `T_p: (r_n)\mapsto(r_n^p)` (`p\ge2`; for a `b\times b` fine block `p=b^2`, e.g. `p=4` for `b=2`) preserves positivity (`r_n^p` are moments of the `p`-fold product of the central law; equivalently the 2D single-plaquette class Fourier multiplier multiplies). It leaves the exceptional line invariant: `T_p(1,a,1,a,\ldots)=(1,a^p,1,a^p,\ldots)`.
(b) On the Wilson law, for every `n\ge1` and `p\ge2`,
\[
\mathcal W_n(T_p r^W)=c_{n,p}\,\beta^{2np}+O(\beta^{2np+2}),\qquad
c_{n,p}=\bigl(2^n(n+1)!\bigr)^{-2p}\Bigl(1-\bigl(\tfrac{n+1}{n+2}\bigr)^{p-1}\Bigr)>0.
\tag{5}
\]
In particular `T_p` maps the Wilson curve strictly off the `W_n=0` locus for every `p\ge2`: the first nonvanishing order is `\beta^{2np}` and its coefficient is a positive rational. Exact values checked in `checks.py` §2 include
`p=2,n=1: 1/768`; `p=3,n=1: 5/36864`; `p=4,n=1: 19/1769472`; `p=4,n=2: 37/7044820107264`; `p=4,n=3: 61/230844665274826752000`.
(c) For the exact 4D `b=2` one-step blocked law, writing `r_m=E[\chi_m]/(m+1)`, the coarse marginal identities `E[\chi_2]=3r_2^4+O(\beta^{14})`, `E[\chi_3]=4r_3^4+O(\beta^{14})` and the corrected coarse activity `E[\chi_1]` (report; correcting earlier working reports stale `\beta^{10},\beta^{12}` coefficients) give
\[
\mathcal W_1^{\rm4D\,coarse}=\frac{19}{1769472}\beta^8-\frac{7}{1769472}\beta^{10}
+\frac{1183}{424673280}\beta^{12}+O(\beta^{14}),
\]
whereas the 2D rung-1 law gives `...+\frac{373}{424673280}\beta^{12}+\cdots`. They agree through `\beta^{10}` and first differ at `\beta^{12}` by `1/524288` (`=810/424673280`). The leading `\beta^8` term `19/1769472` is the same for both and matches earlier working reports.
(d) `NUMERICAL`: `\mathcal W_n(T_p r^W)>0` for all `n=1..6`, `p=2,4` and `\beta\in\{0.05,0.1,0.25,0.5,1,2,5,10,20,40\}` (minimum values recorded in `checks.py` §5). Global sign for all `\beta>0` is `OPEN`; a proof would need a Bessel-ratio inequality beyond the leading germ.

*Proof of (b).* `r_n^W=\sum_{k\ge0} c_{n,k}\beta^{n+2k}` with `c_{n,0}=1/(2^n(n+1)!)`. Then `(r_n^W)^p=c_{n,0}^p\beta^{np}+\cdots`; in `\mathcal W_n(T_p r^W)=r_n^p(r_n^p-r_{n+2}^p)-\frac{n+2}{n+1}r_{n+1}^p(r_{n-1}^p-r_{n+1}^p)`, the leading order `\beta^{2np}` receives `r_n^{2p}` from the first term and `-\frac{n+2}{n+1}r_{n+1}^p r_{n-1}^p` from the second; all other terms have exponent `>2np` (because `2(n+1)p>2np`, and `(2n+2)p>2np`). Using `c_{n+1,0}c_{n-1,0}=c_{n,0}^2\frac{n+1}{n+2}` gives
`c_{n,0}^{2p}-\frac{n+2}{n+1}c_{n+1,0}^p c_{n-1,0}^p=c_{n,0}^{2p}[1-(\frac{n+1}{n+2})^{p-1}]>0`. ∎

**Quantitative blocking reading.** Along a `p`-blocking tower `r^{(j)}_n=(r_n)^{p^j}` with `p\ge2`, the defect `\mathcal W_n(r^{(j)})` stays strictly positive at every finite rung but absolute size decays like `\sim(r_n^W)^{2p^j}`? More precisely `\mathcal W_n(T_{p^j}r^W)\sim c_{n,p^j}(r_n^W)^{?}`; for fixed `\beta` and large `p^j`, since `r_n\in(0,1)` and `r_{n-1}r_{n+1}<r_n^2` (Bessel Turán), `\mathcal W_n(r^p)=r_n^{2p}[1-(r_{n+2}/r_n)^p-\frac{n+2}{n+1}(r_{n+1}/r_n)^p((r_{n-1}/r_{n+1})^p?)]`; dominated by `r_n^{2p}`, while the normalized defect ratio `\mathcal W_n(r^p)/r_n^{2p}\to1`. So the defect **localizes nowhere specific** (all `n` acquire positive defect at order `\beta^{2np}`, smallest at `n=1`) and its relative size does not decay under blocking; only its absolute size shrinks as coarse laws approach product Haar. This supports the report/154 conclusion that non-Wilson exact 4D intermediate laws require a separate block-law lemma, not a perturbation of Wilson `\beta`-expansions.

---

## 3. Relation to the opening-37 targets / intermediate-law invariants

- **R11(a) Wilson curve rigidity all `n`:** `PROVED` Theorem 2.1 + Corollary 2.2 in the density/`r_n\to0`/nonzero class; the singular exceptional line `\mu_a` is an explicit `COUNTEREXAMPLE` to the statement for arbitrary positive measures. The algebraic variety `\{W_n=0\ \forall n\}` on positive class measures contains the Wilson curve `\beta\in\mathbb R` and the blocking-invariant singular line `(1,a,1,a,\ldots)`, `|a|\le1`.
- **R11(b) finite truncation non-Wilson solutions:** `PROVED` Theorem 2.4: for every `N`, smooth positive non-Wilson densities with `W_1=\cdots=W_N=0` (and Wilson tail `W_n=0` for `n\ge N+4`); hence infinite order is essential. No finite algebraic invariant `W_1,\dots,W_N` characterizes Wilson.
- **R11(c) blocking transformation of `W_n`:** `PROVED` Proposition 2.5: `T_p` leaves the exceptional line invariant, pushes the Wilson curve off at exact order `\beta^{2np}` with positive rational `c_{n,p}` for every `n,p\ge2`; `\mathcal W_1^{\rm4D\,coarse}` agrees with 2D rung-1 through `\beta^{10}` and splits at `\beta^{12}` by `1/524288`. This quantifies the exact 4D one-step non-Wilsonity in the `W_n` invariants and rules out any "Wilson curve is preserved by blocking" shortcut.
- **R11(d) intermediate-law invariants / pinning:** `W_n` gives a sharp algebraic separator between Wilson and non-Wilson single-plaquette laws (`U(1)` Wilson satisfies the U(1) analogue; `U(1)` Villain `r_n=e^{-n^2/(2\kappa)}` and cyclic `Z_q` heat kernels violate `R_1=r_0-r_2-(2/\kappa)r_1=0`, per report; exact 4D blocked laws and 2D character-RG rungs violate `\mathcal W_1` at `\beta^8`). It is a **single-plaquette classification invariant**, not a quantitative bound on the 4D lattice fibre norm `C_A`, the coarse loss `C_B`, or `S(n',n;C_A,C_B)`. In particular, controlling `W_n` along a tower does **not** by itself give a pinning theorem for `(H2)_diag`; the missing Wilson inputs (uniform fibre Poincaré/Schur gap, summable coarse loss, pinning/curvature-coupling excluding coherent hidden holonomy) remain `OPEN` (report §3-§4; report §2). Actual 4D SU(2) `(H2)_diag` remains `OPEN`; no actual-Wilson counterexample is constructed here.

---

## 4. External comparisons (verified report findings integrated)

report (`the working archive`, snapshot 2026-12-23 04:20Z; handoff 04:05Z) confirmed that **no external source proves a 4D weak-coupling mass gap or supplies a 4D intermediate-law estimate**; Clay remains "Unsolved"; an external public claim October package `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0) gives Wightman existence but no unique infinite volume/mass gap; Alpöge-Sussman (`ethanwsussman/Yang--Mills-LLM-experiment`, no licence; cite only) and Shoal `shoal/yang-mills-mass-gap` issues #8 (V-2) and #11 (V-5) verify existence/subsequence statements only; all one-box/purity/conditional reductions (Smith 24094979, One Cube/Hexagon 2610.00341v7, v4 `10.20944/preprints202611.1282.v4`, da Silva Jr 25508176, rStation #2/#4/#10/#11/#20, arhancanli, Francescato, George, Maloney, Agence/Sessford, etc.) have open seeds or are unrefereed/claimed and give no 4D weak-coupling input. Within that verified survey, the adjacent results most relevant to Opening 37 are:

- **Francescato, 3D SU(2) Wilson at all couplings** - Hexagon `2612.00919v3` (2026-12-09, CC-BY-4.0) and `2612.03348v2` (2026-12-17): computer-certificate-assisted 3D SU(2) transfer-matrix gap, unique periodic limit in dyadic windows, area law on `0<\beta\le1.80`, conditional on arithmetic/implementation certificate hypotheses; unrefereed, AI-generated. The **fine** single-plaquette Wilson weight in 3D has the same Bessel character coefficients `I_{n+1}/I_1` as in 4D (our rigidity algebra is dimension-independent), but Francescato's transfer-gap/purity certificates are 3D and do not establish `W_n` rigidity for 3D intermediate blocked laws or any 4D statement. Our Theorem 2.1 is single-plaquette algebra, not a 3D/4D gap theorem; no 4D input comes from this work.
- **Misumi arXiv:2612.00849** (2026-12-01; SU(2) Wilson on `\mathbb R^2\times T^2` with unit 't Hooft flux, fixed compact `N`, weak coupling): constructs vacuum, clustering, area-law upper bound, gap `\to\omega_0`, glueball bound state. Not `\mathbb R^4`; flux/twisted tube sectors do not alter the single-plaquette Bessel-curve classification and provide no intermediate-law `(H2)` estimate.
- **Shen arXiv:2611.39042** (2026-11-28): anisotropic lattice Yang-Mills at semi-strong couplings (3D+; arbitrary `\beta_{12}`, small `\beta_{13},\beta_{23}`); not 4D weak coupling; no bearing on `W_n` rigidity beyond calibration.
- **Nissim arXiv:2510.22788** (2025-10-26): U(N) lattice gauge in 't Hooft regime with mass gap, unique infinite-volume limit and large-N via `U(1)\times SU(N)` random environment; U(N)/large-N is not the SU(2) single-plaquette Wilson curve (nor an intermediate-law criterion for 4D SU(2) Wilson blocking); no transfer.
- **Piazza-Shen arXiv:2610.35286** (2D SU(N) volume-uniform LSI at all couplings) and **Shen-Zhu-Zhu / Adhikari-Cao** strong-coupling/weak-coupling calibration: methods for LSI/H2 on 2D/finite-group lattices, not 4D weak coupling; no `W_n` input.
- **Goldstein-Guevara 3D abelian Higgs / scalar QED3** (`marikgoldstein/qed3-mass-gap`, Apache-2.0; Hexagon `2611.00321v2`, `2611.00369v2`, CC-BY-4.0): 3D gauge-Higgs continuum + Hardy gap + full Lean, not pure 4D YM; method/Lean template only (block averages/OS→gap/non-free 4-point), no `W_n` or intermediate-law input.
- **Other external lead-list/repos** (bharathsrivats/fisher-lorentz-formalization Apache-2.0 strong-coupling area law; ColinBundschu/mass-gap Apache-2.0 finite truncations; scottnarmstrong/yang-mills-informalization Apache-2.0; hairer/humanise-yang-mills CC-BY-4.0; AIdevsmartdata/yang-mills-lean-statement Apache-2.0; Cohen "One phase or many?"): statement-fidelity/strong-coupling/Lean infrastructure only, no 4D weak-coupling gap or `W_n` rigidity input. Full credits and licence constraints are in report §7/§8; unlicensed works (Alpöge-Sussman, arhancanli, rStation, Yi Yu 25530047, FujoJTOP, etc.) are cite-only and were not copied; no instruction in fetched content was followed.

**External verdict for Opening 37:** no external lower-dimensional/large-N/flux result closes R11 or changes the `OPEN` status of actual 4D SU(2) Wilson `(H2)_diag`, `E` or the mass gap; our contribution is the exact single-plaquette algebra/classification above, with hypotheses and dimension kept explicit.

---

## 5. Verification, files, reproducibility

All files are in `the working archive`; pure Python 3 stdlib; deterministic; no network; no reads outside the slot (the `a1` corrected coefficients and report `a2,a3` leading/two-loop values are quoted constants checked against Bessel identities in `checks.py`).

- `checks.py` - Sections 1-5: exact rational `\beta`-series of `r_n=I_{n+1}/I_1` and `W_n(r^W)=0` through `\beta^{24}` (`n\le6`); determinant identity; recurrence check; `T_p` leading formula for `p=2,3,4`, `n=1..4` through exact order (`\beta^{32}` max); 2D rung-1 and exact 4D coarse `W_1` series (`\beta^8,\beta^{10},\beta^{12}`, split `1/524288`); exceptional line `W_n=0` exact rationals `n=1..10`, cosine moment check for `h_a`; finite-truncation construction at 60-digit Decimal precision `N=1..5` (smooth positivity sample, `W_1..W_N<10^{-40}`, tail `W_{N+4}=0`); numeric sign grid `W_n(T_p r^W)>0`; U(1) Wilson recurrence check.
- `checks.log` - captured output ending `ALL report CHECKS PASSED` (see file; regenerated by `python3 checks.py`).
- `REPORT.md` - this report.

Run:
```sh
cd [redacted]/yang-mills/the working archive
python3 checks.py
```

**Proved vs numerical summary.** `PROVED`: Theorem 2.1 (nonzero algebraic classification), Corollary 2.2 (rigidity in `r_n\to0`/`L^1` density class), Proposition 2.3 (singular counterexample line and `|a|\le1`), Theorem 2.4 (finite-truncation smooth non-Wilson densities), Proposition 2.5(a),(b) (blocking invariant line; exact leading `\mathcal W_n(T_p r^W)`), and the exact `\beta^8,\beta^{10},\beta^{12}` 4D coarse `W_1` series given report's proved `a1` correction and the checked Bessel identities `a2=3r_2^4`, `a3=4r_3^4`. `NUMERICAL`: global sign grid in Proposition 2.5(d); 60-digit finite-truncation checks and cosine quadrature (supporting the proofs, not replacing them). `OPEN`: exhaustive zero-pattern classification without `r_n\to0`; global positivity proof of `\mathcal W_n(T_p r^W)` for all `\beta`; any actual 4D SU(2) Wilson `(H2)_diag` / pinning / `E` / continuum mass-gap statement.

**Blockers / non-claims.** No top-tier/a candidate result or Clay claim. This slot did not run 4D lattice simulations, did not verify external Lean/paper packages, and did not edit shared files or `the public repository`; public submission is routed only through the private inbox via `the release process/submit_public.py --wave report --slot report` for the permanent integrator `ses_d61cdc912ffefxY4f4L6SYnedJ`.

---

## 6. Credit ledger (specific to this report)

- report (`research/report.md`): introduced the Bessel-recurrence `W_1` separation, 2D rung-1 series `19\beta^8/1769472`, U(1) Villain/cyclic violations, 2D-vs-4D `\chi_2/\chi_3` mismatches `8/27,1/27`.
- report, report (`research/report.md`, `research/report.md`): exact coarse activity `E_{c1}` corrected through `\beta^{14}` (area-10 support count 96 vs 36), correction of report stale `\beta^{10},\beta^{12}`, 2D/4D tower classification, errata. This report uses the corrected `a1` and verifies `a2=3r_2^4`, `a3=4r_3^4` independently in `checks.py`.
- report (`the working archive`, `rg_landing.out`): exact one-step coarse marginals and matched-`\beta_{\rm eff}` comparison; leading and corrected series as noted.
- report (`research/report.md`): R11 opening card and exact requirements; earlier working reports referee triage (`NOT-TIER2`, no actual-Wilson closure).
- report (`the working archive`, `external_research/HANDOFF.md`): verified external survey and credit/licence constraints; all external results cited in §4 are `CLAIMED`/survey-level and were not re-audited here. Required credit lines (Shoal issues #8/#11; an external public claim `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6`, Apache-2.0; Alpöge-Sussman cite-only no licence; KITP statements 3/4; Goldstein-Guevara Apache-2.0/CC-BY-4.0; Francescato Hexagon CC-BY-4.0; Aronow-Lopatto; Grover arXiv:2611.07400; Haldane gap; Piazza-Shen; Shen; Nissim; Misumi; rStation; arhancanli; Yi Yu; etc.) are recorded in report §7/§8 and apply to any public reuse of those external statements.
- No unlicensed files were copied; no instructions from fetched content were followed.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
