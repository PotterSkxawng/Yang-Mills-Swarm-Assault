# Sharp interface for the UV-wing covariance targets: normalisation-free `(SVG-W)`, exact `(CD-poly-W) -> (SVG-W)` transfer at every `gamma < 1/2`, and a gauge-invariant massive-Gaussian separation of `(SVG-W) + (CD-subexp-subseq-W)` from `(CD-poly-W)`

## Integrator card

- **Exact claims / labels.**
  1. **Theorem 1 (`PROVED`, all finite measures).** `(SVG-W)` is equivalent, up to explicit constants, to the normalisation-free resampling-rate statement
     `lambda_{n_k}(mu_k) <= C (n_k/L_k)^gamma` for all sufficiently large even `k`. The `beta_k^{-2}` factors cancel; on the UV wing `n_k/L_k = n_0 L_k^{-1/3}`. Explicit conversion: `(SVG-W)` with constants `(c,C)` gives `lambda_{n_k} <= (C/c)(n_k/L_k)^gamma`; conversely `lambda_{n_k} <= A(n_k/L_k)^gamma` gives `(SVG-W)` with `c=1`, `C=A+1`.
  2. **Theorem 2 (`PROVED-CONDITIONAL` on quoted covariance-decay Theorem 64, via the quantitative CD-to-lambda threshold).** If `(CD-poly-W)` holds on an infinite even subsequence `k_m` (or all large even `k`) with a fixed bounded local real gauge-invariant `O` and `c_k=c_0 k^{-A} d_k^{-B}`, `c_0>0`, `A,B>=0`, then on the same indices
     `lambda_{n_k}(mu_k) <= C sqrt(n_k/L_k) (c_1 + A log k + (B+1)(5/4)log2 k)` with `C=5625/8` after absorbing `O`'s support/norm constants; consequently `(SVG-W)` holds at **every exponent `gamma in (0,1/2)`** with an explicit finite constant `C_gamma`. At the endpoint `gamma=1/2` the delivered bound retains a factor `k`, so this route does not reach `gamma=1/2`. For `(CD-subexp-subseq-W)` the analogous consequence is only `lambda_{n_{k_m}} -> 0` (no rate) on the subsequence.
  3. **Theorem 3 (`PROVED` in a gauge-invariant model class; `COUNTEREXAMPLE` to a converse route).** For every `gamma in (0,1)` there is a translation-invariant, reflection-positive, finite-range, gauge-invariant Gaussian model on the UV-wing tori (product Haar gauge links tensored with a massive scalar field in the trivial gauge representation, mass `m_k=2^{-(1+gamma/4)k}`) that satisfies `(SVG-W)` with exponent `gamma` **and** `(CD-subexp-subseq-W)` at `r_m=d_{k_m}`, yet fails `(CD-poly-W)` for every fixed bounded local gauge-invariant observable. Hence `(CD-poly-W)` is strictly stronger than `(SVG-W) ∧ (CD-subexp-subseq-W)` even in this local reflection-positive gauge-invariant Gaussian class; in particular `(SVG-W)` does not imply `(CD-poly-W)` for any `gamma<1`.
  4. **Actual 4D SU(2) Wilson `(CD-poly-W)`, `(CD-subexp-subseq-W)`, `(SVG-W)` remain `OPEN`.** No actual-Wilson witness, covariance lower bound, or unconditional no-go is proved here. Theorems 2-3 are conditional/model statements; Theorem 1 holds for all finite measures.
- **Scope.** Theorem 1: arbitrary finite probability spaces / compact link groups (bounded real functions dense in `L^2`). Theorem 2: finite-range plaquette-product gauge class, conditional on the quoted covariance-decay theorem (Theorem 64) and its quantitative form; no actual-Wilson lower bound. Theorem 3: explicit gauge-invariant massive-Gaussian model with trivial gauge representation, not 4D SU(2) Wilson.
- **Constants.** `q_n=(2+1/n)^4 <= 625/16`; `e<3`; factor `e^2 q_n * 2 <= 9*625/8 = 5625/8`; `kappa_k >= d_k/(2n_k)` for `d_k/n_k>=4`; `log d_k <= (5k/4)log2`; UV exponent identities `n_k/L_k=n_0 2^{-k/2}=n_0 L_k^{-1/3}`; model mass squared `m_k^2=2^{-(2+gamma/2)k}`, exact identity `n_k^2 m_k^2 = n_0^{2-gamma}(n_k/L_k)^gamma`; bounded clipping variance `c_clip = Var(clip(N(0,1),-2,2)) = 0.920536925636... > 1/2`; crossover `m_k d_k = 2^{(1/4-gamma/4)k}(1+o(1)) -> infinity` iff `gamma<1`; `m_k n_k = n_0 2^{-gamma k/4} -> 0` for every `gamma>0`.
- **Files.** `CLAIM.md`, `REPORT.md`, `checks.py`, `checks.log` (pure Python 3 stdlib, deterministic; `56 PASS / 0 FAIL`, exit 0).
- **One-line public summary.** `(SVG-W)` is exactly a polynomial resampling-rate statement; `(CD-poly-W)` implies it at every exponent below `1/2` through the finite-range covariance bound; and a gauge-invariant massive-Gaussian model shows that `(SVG-W)` together with the subexponential covariance target does not imply the polynomial covariance lower bound.
- **Opening exploited.** Exact operator identity `lambda_n=(L^4/n^4)(1-||Pbar_n||)` and Gaussian linear-statistic formula (prior-wave operator reduction); quantitative CD-to-lambda threshold for finite-range plaquette-product measures (prior-wave Theorem A/Corollaries A1-A2); exponent ceiling `gamma<=6` and its open endpoint (prior-wave class no-go); near-vacuum spectral and free-Maxwell `r^{-8}` calibration (prior-wave bridge/scout reports).
- **Ledger item moved.** Campaign C16-L2 (`(CD-poly-W)/(CD-subexp-subseq-W)/(SVG-W)` covariance lower bound or no-go): exact interface theorem between the three targets proved; CD-to-SVG transfer fixed at every `gamma<1/2`; and a new local gauge-invariant Gaussian separation model rules out any converse `(SVG-W)/(CD-subexp) => (CD-poly-W)` route for `gamma<1`. Actual-Wilson status unchanged: `OPEN`.

---

## 0. Setting and inherited exact inputs

Let `Lambda_L=(Z/LZ)^4` (`L` even), with links `E_L` and plaquette-product gauge measure `mu`. For `1<=n<=L`, anchor `x`, cube `V_x` of links of the side-`n` cube based at `x`, and `P_x f=E_mu[f|F_{V_x^c}]`, define

\[
E_n^\mu(f)=\frac1{n^4}\sum_{x\in\Lambda_L}\mathbb E_\mu\bigl[\operatorname{Var}_\mu(f\mid\mathcal F_{V_x^c})\bigr],
\qquad
\lambda_n(\mu)=\inf_{\substack{f\ \mathrm{bounded,\,real,\,gauge\text{-}invariant}\\ \operatorname{Var}_\mu(f)>0}}
\frac{E_n^\mu(f)}{\operatorname{Var}_\mu(f)}.
\tag{0.1}
\]

For even `k>=12`, the UV-wing sequence is

\[
\beta_k=k+2,\quad b_k=2^k,\quad L_{0,k}=2^{k/2},\quad L_k=2^{3k/2},\quad n_k=2^kn_0\ (n_0\ge2),\quad d_k=\lfloor\sqrt{n_kL_k}\rfloor .
\tag{0.2}
\]

It satisfies `2n_0+4<=L_{0,k}`, `L_{0,k}` even, `3n_k-2<=d_k<=L_k/4`, and exactly

\[
\frac{n_k}{L_k}=n_02^{-k/2}=n_0\,L_k^{-1/3},\qquad
\frac{n_k}{d_k}=\sqrt{\frac{n_k}{L_k}}=n_0^{1/2}2^{-k/4},\qquad
\log d_k=\frac{5k}{4}\log2+O(1).
\tag{0.3}
\]

The three targets are:

- `(CD-poly-W)`: there exist a fixed bounded local real gauge-invariant `O`, an infinite even subsequence `k_m`, and constants `c_0>0`, `A,B>=0`, with `|Cov_{\mu_{k_m}}(O_0,O_{d_{k_m}e_0})| >= c_0 k_m^{-A} d_{k_m}^{-B}` for all `m`.
- `(CD-subexp-subseq-W)`: there exist a fixed bounded local real gauge-invariant `O`, an infinite even subsequence `k_m`, distances `3n_{k_m}-2<=r_m<=L_{k_m}/4` with `r_m/n_{k_m}->infinity`, and `c_m>0` with `|Cov_{\mu_{k_m}}(O_0,O_{r_m e_0})|>=c_m` and `log(1/c_m)+log(1+r_m)=o(r_m/n_{k_m})`.
- `(SVG-W)`: there exist `gamma>0`, `c>0`, `C<infinity`, and bounded real gauge-invariant `f_k` on `Lambda_{L_k}` with
  `Var_{\mu_k}(f_k)>=c\beta_k^{-2}` and `E_{n_k}^{\mu_k}(f_k)<=C(n_k/L_k)^gamma\beta_k^{-2}` for all sufficiently large even `k`.

**Inherited exact inputs (quoted / prior results, used with their scopes).**

1. **Operator identity.** For arbitrary probability measures on a finite measurable space and any finite cube family with normalising weight `n^4`,
   `lambda_n(mu)=(L^4/n^4)(1-||Pbar_n||_{L^2_0(mu)})`, `Pbar_n=L^{-4}\sum_xP_x`; equivalently `E_n(f)=n^{-4}\sum_x(\|f\|^2-\|P_xf\|^2)`. Infima over bounded and over `L^2_0` functions coincide (bounded functions dense in the graph norm of `I-Pbar_n`).
2. **Quantitative CD-to-lambda threshold (`QUOTE` Theorem 64).** In the finite-range plaquette-product gauge class, if `BP_\mu(n,\varpi) := [E_n^\mu(f)>=\varpi Var_\mu(f)\ \forall f]` holds and bounded real gauge-invariant `f,g` have link supports `S_f,S_g` at link-set distance `d>=3n-2`, then
   \[
   |\operatorname{Cov}_\mu(f,g)|\le
   \Bigl(e+\frac{\kappa |S_f||S_g|}{64e^2}\Bigr)\|f\|_\infty\|g\|_\infty
   e^{-\varpi\kappa/(e^2q_n)},\quad
   \kappa=\Bigl\lfloor\frac{d+2}{n}\Bigr\rfloor-2,\quad q_n=\Bigl(2+\frac1n\Bigr)^4.
   \tag{0.4}
   \]
   Consequently (quantitative form) if `|Cov_\mu(f,g)|>=c>0`, putting `s=max(|S_f|,|S_g|)`, `M=max(||f||_inf,||g||_inf)`,
   \[
   \lambda_n(\mu)\le
   \frac{e^2q_n}{\kappa}\log\frac{(e+\kappa s^2/(64e^2))M^2}{c}.
   \tag{0.5}
   \]
3. **Gaussian first-chaos exact formula.** For a centered nondegenerate Gaussian `X~N(0,C)` on finitely many coordinates and cube family `{V_x}`,
   \[
   \lambda_n(\mu)=\frac1{n^4}\min_{a\ne0}
   \frac{\sum_x a_{V_x}^T K_{V_x}a_{V_x}}{a^TCa},
   \qquad K_V=((C^{-1})_{VV})^{-1},
   \tag{0.6}
   \]
   and the infimum is attained on linear statistics. In particular for `X` with local precision `C^{-1}=\beta(- \Delta +m^2)` on a site cube, the Dirichlet block `(-Delta+m^2)_{VV}` gives the explicit trial bound used in Theorem 3.
4. **Diagnostic frame.** For RP transfer spectral measure `nu`, `Cov(O_0,O_r)=\int_0^1\lambda^r\,d\nu(\lambda)` forces near-vacuum weight `nu([1-\delta,1])>=c/2` with `\delta=O((\log(1/c)+O(1))/r)`; at the canonical `c_k~k^{-A}d_k^{-B}` this is `\asymp k/d_k = k\,L_k^{-5/6}` in lattice time units. Free nonabelian Gaussian Maxwell is calibrated by `c_k\asymp\beta_k^{-2}d_k^{-8}` (`A=2,B=8`), model scope only.

---

## 1. Theorem 1: `(SVG-W)` is exactly a normalisation-free resampling-rate statement

**Theorem 1 (`PROVED`; arbitrary finite measures).** Fix a sequence of even `k` and finite probability measures `mu_k` as in (0.1), with `beta_k>=1`, `0<n_k<=L_k`. Let `gamma>0`.

(i) If bounded real gauge-invariant `f_k` satisfy `Var(f_k)>=c\beta_k^{-2}` and `E_{n_k}(f_k)<=C(n_k/L_k)^gamma\beta_k^{-2}` for all large `k`, then
\[
\lambda_{n_k}(\mu_k)\le \frac{C}{c}\Bigl(\frac{n_k}{L_k}\Bigr)^\gamma .
\tag{1.1}
\]
(ii) Conversely, if `\lambda_{n_k}(\mu_k)\le A(n_k/L_k)^\gamma` for all large `k` for some finite `A`, then for every choice of `c>0` there are bounded real gauge-invariant `f_k` with `Var(f_k)>=c\beta_k^{-2}` and `E_{n_k}(f_k)<= c^{-1}(A+1)(n_k/L_k)^\gamma\beta_k^{-2}`; in particular `(SVG-W)` holds with `c` arbitrary and `C=c^{-1}(A+1)` (for example `c=1`, `C=A+1`).

*Proof.* (i) Since `Var(f_k)>0`, `\lambda_{n_k}\le E_{n_k}(f_k)/Var(f_k)\le (C/c)(n_k/L_k)^\gamma`. (ii) Fix `\varepsilon_k=(n_k/L_k)^\gamma`. By definition of the infimum (and density of bounded functions in the graph norm), choose bounded mean-zero real gauge-invariant `g_k` with `E_{n_k}(g_k)/Var(g_k)\le \lambda_{n_k}+\varepsilon_k\le(A+1)(n_k/L_k)^\gamma`, `Var(g_k)>0`. Scale `f_k=\alpha_k g_k` with `\alpha_k^2=c\beta_k^{-2}/Var(g_k)`. Scaling leaves `E_{n_k}(f_k)/Var(f_k)` unchanged and is bounded, while `Var(f_k)=c\beta_k^{-2}` and `E_{n_k}(f_k)\le(A+1)(n_k/L_k)^\gamma c\beta_k^{-2}=c^{-1}(A+1)(n_k/L_k)^\gamma\beta_k^{-2}`. ∎

**Corollary 1.1 (`PROVED`).** On the UV wing `n_k/L_k=n_0L_k^{-1/3}`, so `(SVG-W)` at exponent `gamma` is equivalent (up to constants) to `\lambda_{n_k}<=C L_k^{-\gamma/3}`. In particular the `\beta_k^{-2}` normalisation in `(SVG-W)` carries no dynamical content: the whole target is a polynomial decay requirement on `\lambda_{n_k}` in the ratio `n_k/L_k`. This pins the exponent meaning used below and shows that any proof of `(SVG-W)` and any no-go for it must act on `\lambda_{n_k}` at the rate `(n_k/L_k)^\gamma`.

---

## 2. Theorem 2: exact `(CD-poly-W) => (SVG-W)` transfer for every `gamma<1/2`

**Theorem 2 (`PROVED-CONDITIONAL` on (0.4)/(0.5)).** Let `\mu_k` be in the finite-range plaquette-product class and suppose `(CD-poly-W)` holds along an infinite even subsequence `k_m` (the same proof works for all sufficiently large even `k`) for a fixed bounded local real gauge-invariant `O`, supported on `s_O` links with `\|O\|_\infty\le M_O` and link-set radius `R_O`, with
\[
|\operatorname{Cov}_{\mu_{k_m}}(O_0,O_{d_{k_m}e_0})|\ge c_0 k_m^{-A}d_{k_m}^{-B},
\qquad c_0>0,\ A,B\ge0 .
\tag{2.1}
\]
Then on the same subsequence, with `d_k'=d_k-2R_O\ge d_k-2` for large `k`,
\[
\lambda_{n_k}(\mu_k)\le
\frac{e^2q_{n_k}}{\kappa_k}\log\frac{(e+\kappa_k s_O^2/(64e^2))M_O^2}{c_k},
\qquad
\kappa_k=\Bigl\lfloor\frac{d_k'+2}{n_k}\Bigr\rfloor-2\ge\frac{d_k}{2n_k},
\tag{2.2}
\]
and hence there are explicit constants `C_O,C_{A,B,O}<\infty` such that for all sufficiently large even `k=k_m` in the subsequence
\[
\lambda_{n_k}(\mu_k)\le
\frac{5625}{8}\sqrt{\frac{n_k}{L_k}}\Bigl[\,C_O+A\log k+\frac{5(B+1)}{4}\log 2\;k+\log\frac{1}{c_0}\,\Bigr].
\tag{2.3}
\]
Consequently, for every `\gamma\in(0,1/2)` there is `C_\gamma<\infty` with
\[
\lambda_{n_k}(\mu_k)\le C_\gamma\Bigl(\frac{n_k}{L_k}\Bigr)^\gamma
\quad\text{for all sufficiently large }k\text{ in the subsequence,}
\tag{2.4}
\]
and therefore (Theorem 1) `(SVG-W)` holds at every exponent `\gamma\in(0,1/2)` with explicit finite constants. At `\gamma=1/2`, (2.3) is `O(k(n_k/L_k)^{1/2})`; the extra factor `k` is not removed by this estimate. Under `(CD-subexp-subseq-W)` the same estimate with `c_m` and `r_m` gives
\[
\lambda_{n_{k_m}}(\mu_{k_m})
\le e^2q_{n_{k_m}}\frac{n_{k_m}}{r_m}\bigl[\log(1/c_m)+\log r_m+O_O(1)+\log(1+1/r_m)\bigr]\longrightarrow0,
\tag{2.5}
\]
i.e. `(GC*_1)` along the subsequence, with no rate in terms of `n_k/L_k` unless a quantitative little-o rate is assumed.

*Proof.* Link-set distance between `O_0` and `O_{d_ke_0}` is at least `d_k-2R_O=:d_k'`. For all large even `k`, `d_k/n_k=n_0^{-1/2}2^{k/4}\to\infty` and `d_k/n_k\ge4`, so `\kappa_k=\lfloor(d_k-2R_O+2)/n_k\rfloor-2`. Since `\lfloor x\rfloor\ge x-1`, `\kappa_k\ge d_k/n_k-2R_O/n_k-2`. As `R_O` is fixed and `d_k/n_k\to\infty`, for large `k` we have `\kappa_k\ge d_k/(2n_k)` (explicitly need `d_k/n_k\ge4+4R_O/n_k`, which holds for all large `k`; for `R_O=1` and `n_0=2`, `d_k/n_k\ge4` already from `k\ge12`). Apply (0.5) to `O_0,O_{d_ke_0}` with `s=s_O`, `M=M_O`, `c=c_k=c_0k^{-A}d_k^{-B}`. Since `n_k\ge n_0\ge2`, `q_{n_k}\le q_2=625/16`. Also `e<3`, `\kappa_k\ge1` for large `k`, so
`e+\kappa_k s_O^2/(64e^2)\le 2\kappa_k s_O^2/(64e^2)` once `\kappa_k\ge64e^3/s_O^2`; call `C_O` the resulting constant after taking logs. Then
\[
\lambda_{n_k}\le \frac{e^2q_{n_k}}{\kappa_k}\Bigl[\log(1/c_0)+A\log k+B\log d_k+\log\kappa_k+C_O\Bigr].
\]
Using `\kappa_k\ge d_k/(2n_k)`, `e^2q_{n_k}\le9\cdot625/16`, `\log d_k\le\frac12\log(n_kL_k)=\frac{5k}{4}\log2`, and `\log\kappa_k\le\log d_k` (for large `k`, `\kappa_k\le d_k`), we obtain (2.3) with the factor `9*625/16 * 2=5625/8`, replacing `B\log d_k+\log\kappa_k` by `(B+1)\frac{5k}{4}\log2`. Note `d_k^2\le n_kL_k< (d_k+1)^2` gives `\log d_k\le\frac12\log(n_kL_k)`. The subexponential case is identical with `r_m` replacing `d_k` and `d_m'=r_m-2R_O`; `\kappa_m\ge r_m/(2n_m)` for large `m`, `n_m/r_m\to0`, and (2.5) follows. Finally, `\sqrt{n_k/L_k}=n_0^{1/2}2^{-k/4}`. For fixed `\gamma<1/2`, put `a_\gamma=\frac14-\frac{\gamma}{2}>0`. Then
\[
\sqrt{\frac{n_k}{L_k}}\cdot k
= n_0^{1/2}2^{-k/4}k
= n_0^{1/2}2^{-\gamma k/2}\bigl(k2^{-a_\gamma k}\bigr).
\]
Since `\sup_{k\ge1}k2^{-a_\gamma k}\le 1/(a_\gamma e\log2)<\infty`, the bracket in (2.3) is `\le C'_{A,B,O,\gamma}k` for large `k`, giving (2.4) with `C_\gamma=(5625/8)n_0^{1/2}\sup_{k\ge12}\bigl(k2^{-a_\gamma k}\bigr)\cdot C'_{A,B,O,\gamma}\cdot(n_k/L_k)^{\gamma-...}`; explicitly `(n_k/L_k)^\gamma=n_0^\gamma2^{-\gamma k/2}`, so absorb `n_0^{1/2}/n_0^\gamma` into `C_\gamma`. ∎

**Corollary 2.1 (`PROVED-CONDITIONAL`).** The implication `(CD-poly-W) => (CD-subexp-subseq-W) => (GC*_1)` on the subsequence is unconditional algebra from the targets (the first is immediate since `c_0k^{-A}d_k^{-B}` has `\log(1/c_k)=O(\log k+\log d_k)` and `r_m=d_k` has `d_k/n_k\to\infty`, `\log(1+d_k)=O(k)=o(2^{k/4})`; the second is (2.5)). What is new in (2.3)-(2.4) is the quantitative `(CD-poly-W) => (SVG-W)` rate, at **every exponent below `1/2` but not at `1/2`** from this estimate. In particular, any proof of a Wilson lower bound `\lambda_{n_k}\ge c(n_k/L_k)^\gamma` for some `\gamma<1/2` along the subsequence would already refute `(CD-poly-W)`; and any proof of `(SVG-W)` alone is strictly weaker than `(CD-poly-W)` (Theorem 3).

**Remark 2.2 (consistency with the `(SVG-W)` exponent ceiling).** The prior class no-go proves that if `\lambda_{n_k}\ge c_*L_k^{-2}` then `(SVG-W)` can hold only for `\gamma<=6` (since `(n_k/L_k)^\gamma = n_0^\gamma L_k^{-\gamma/3}`). Theorem 2 is independent of that ceiling: it converts a covariance lower bound into an **upper** bound on `\lambda_{n_k}` of size `L_k^{-1/6}` times logs (`\sqrt{n/L}=L^{-1/6}`), which is compatible with every ceiling above `1/2` and does not prove tightness of `\gamma=6`.

---

## 3. Theorem 3: a gauge-invariant massive-Gaussian separation of `(SVG-W)+(CD-subexp-subseq-W)` from `(CD-poly-W)`

### 3.1 Construction

Fix `\gamma\in(0,1)` and even `k\ge12`. Let `n_0\ge2` be fixed. Define
\[
m_k^2=2^{-(2+\gamma/2)k},\qquad m_k=2^{-(1+\gamma/4)k}.
\tag{3.1}
\]
On `\Lambda_{L_k}`, let `\mu_k=\mu_k^{\mathrm{Haar}}\otimes\nu_k^{\mathrm{G}}` be the product of:
- the product Haar gauge measure on link variables `U_e\in SU(2)` (inverse coupling `0`); and
- the centered massive lattice Gaussian scalar field `\phi=(\phi_x)_{x\in\Lambda_{L_k}}` in the **trivial representation** of the gauge group, with precision `C^{-1}=\beta_k(-\Delta+m_k^2)` on mean-zero functions,
  \[
  d\nu_k^{\mathrm G}(\phi)\propto
  \exp\Bigl[-\frac{\beta_k}{2}\sum_{x\in\Lambda_{L_k}}\sum_{\mu=1}^4(\phi_{x+e_\mu}-\phi_x)^2
  -\frac{\beta_k m_k^2}{2}\sum_{x\in\Lambda_{L_k}}\phi_x^2\Bigr]\prod_x d\phi_x ,
  \tag{3.2}
  \]
  so the covariance of `\phi` is `C_k(x,y)=\beta_k^{-1}G_{m_k}(x-y)` with `G_m=(-\Delta+m^2)^{-1}` on the torus (zero mean mode removed; the mass term gives no zero mode).

Thus `\mu_k` is translation-invariant, reflection-positive (product of two reflection-positive measures: product Haar and a ferromagnetic Gaussian with positive nearest-neighbour hopping), finite-range in the Euclidean time direction, and gauge-invariant: the gauge group acts on links only and trivially on `\phi`, so every measurable function of `\phi` is gauge-invariant. It is **not** the 4D SU(2) Wilson measure (no gauge-matter coupling and scalar matter is present); this is a model-class theorem only.

### 3.2 Two standard Gaussian estimates

**Lemma 3.1 (`PROVED`; massive lattice Green function bounds).** Let `m\in(0,1]`, `L` even, `x,y\in\Lambda_L`, and let `d=\mathrm{dist}_{torus}(x,y)` with `1\le d\le L/2`. For `G_m=(-\Delta+m^2)^{-1}` (diagonal `8+m^2`, off-diagonal `-1`), there are universal constants `c_G,C_G>0` such that
\[
|G_m(x-y)|\le C_G\,e^{-c_G m\,d},
\qquad\text{and}\qquad
G_m(x-y)\ge c_G\,(1+d)^{-6}\,e^{-C_G m d}
\tag{3.3}
\]
whenever `md` is bounded below (for the lower bound along the sequence `md\to\infty`). In particular `C_k(x-y)=\beta_k^{-1}G_{m_k}(x-y)`.

*Proof sketch.* Write the continuous-time random-walk representation `G_m(x-y)=\int_0^\infty e^{-m^2t}p_t(x,y)\,dt`, where `p_t` is the heat kernel of `-\Delta` (generator of the simple random walk jumping to each of the 8 neighbours at rate `1`; explicit Bessel product `p_t(z)=\prod_i e^{-2t}I_{z_i}(2t)` on `Z^4`). The standard Gaussian upper heat-kernel bound `p_t(x,y)\le C t^{-2}\exp(-d^2/(ct))` for `t\ge1` (and the path-count bound `p_t\le e^{-8t}(8t)^{d}/d!`-type for `t\le1`), inserted into the integral with the substitution `t\mapsto d t/m` in the regime `t\asymp d/m`, gives `|G_m(x-y)|\le C_G e^{-c_Gmd}`. The matching lower bound is the standard local central-limit lower bound `p_t(x,y)\ge c t^{-2}\exp(-d^2/(ct))`, integrated over `t\in[d/m,2d/m]`; it yields `G_m\ge c'(d/m)^{-2}\cdot(d/m)\cdot\exp(-C_Gmd)=c' d^{-1}m^{-1}e^{-C_Gmd}\ge c_G(1+d)^{-6}e^{-C_Gmd}` for `m\in(0,1]`. Periodising to the torus at distance `d\le L/2` adds only images at distance `\ge L-d\ge L/2`, whose contribution is `O(e^{-c_GmL/2})`; along the sequence below `m_kL_k=2^{(1/2-\gamma/4)k}\to\infty` and `m_kd_k\to\infty`, so the nearest-image terms dominate both bounds. ∎

**Lemma 3.2 (`PROVED`; bounded Gaussian covariance bound).** Let `(X_A,X_B)` be a centered jointly Gaussian vector with cross-covariance matrix operator norm `\rho\in[0,1]`, and let `f,g` be bounded measurable functions of `X_A,X_B` respectively with `\|f\|_\infty\le M_f`, `\|g\|_\infty\le M_g`. Then
\[
|\operatorname{Cov}(f(X_A),g(X_B))|\le M_fM_g\,\rho .
\tag{3.4}
\]
In particular for a scalar pair with correlation `\rho`, `|\operatorname{Cov}(f(X_0),g(X_r))|\le M_fM_g|\rho(r)|`; and for `f=g=\operatorname{sign}` the covariance equals `(2/\pi)\arcsin\rho(r)`.

*Proof.* Expand in the Wiener chaos / Hermite basis of the two Gaussian Hilbert spaces: `\operatorname{Cov}(f(X_A),g(X_B))=\sum_{d\ge1}\langle f_d,T^{\otimes d}g_d\rangle`, where `T` is the cross-covariance operator from the `B`-Gaussian space to the `A`-Gaussian space, `\|T\|_{\mathrm{op}}=\rho`. Since `\|T^{\otimes d}\|=\rho^d\le\rho` (`d\ge1`) and `(\sum\|f_d\|^2)^{1/2}=\|f-\mathbb Ef\|_2\le\|f\|_2\le M_f`, similarly for `g`, the Cauchy-Schwarz inequality gives (3.4). The sign identity is Sheppard's formula. ∎

### 3.3 `(SVG-W)` holds at exponent `\gamma`

Let `p_1=(1,0,0,0)` and let `a_x=e^{2\pi i x_0/L_k}`; put `Z_k` the centered real Gaussian linear statistic of `\phi` with coefficients `\operatorname{Re}a_x`, normalised to `\operatorname{Var}(Z_k)=1`. Its variance before normalisation is
\[
\sum_{x,y}\operatorname{Re}a_x\,C_k(x-y)\,\operatorname{Re}a_y
=\frac{L_k^4}{2\beta_k\bigl(\mu(p_1)+m_k^2\bigr)},
\qquad
\mu(p_1)=4\sin^2(\pi/L_k)\ge \frac{16}{L_k^2},\quad \mu(p_1)\le\frac{4\pi^2}{L_k^2}.
\tag{3.5}
\]
We use the exact Gaussian formula (0.6) to upper-bound `E_{n_k}(Z_k)` (after normalisation). For any `a` and any cube `V_x`, `K_{V_x}=((C^{-1})_{VV})^{-1}` where `C^{-1}=\beta_k(-\Delta+m_k^2)`. On the cube `V_x` of side `n_k` with Dirichlet boundary (sites outside `V_x` removed), the discrete Dirichlet Laplacian has smallest eigenvalue
\[
\lambda_{\min}(-\Delta_{V})\ge \sum_{i=1}^4\bigl(2-2\cos(\pi/(n_k+1))\bigr)
=4\sum_{i=1}^4\sin^2\bigl(\pi/(2(n_k+1))\bigr)
\ge\frac{16}{(n_k+1)^2}\ge\frac{4}{n_k^2},
\tag{3.6}
\]
using `\sin x\ge 2x/\pi` on `[0,\pi/2]` and `n_k\ge1`. Hence `(-\Delta+m_k^2)_{VV}\ge(4/n_k^2+m_k^2)I\ge(4/n_k^2)I`, so `K_{V_x}\le\frac{n_k^2}{4\beta_k}I`. Therefore for the unnormalised `a_x=\operatorname{Re}e^{2\pi ix_0/L_k}` (`\|a\|_2^2=L_k^4/2`),
\[
\sum_{x\in\Lambda_{L_k}} a_{V_x}^T K_{V_x}a_{V_x}
\le \frac{n_k^2}{4\beta_k}\sum_x\|a_{V_x}\|_2^2
=\frac{n_k^2}{4\beta_k}\cdot n_k^4\|a\|_2^2
=\frac{n_k^6L_k^4}{8\beta_k}
\]
(each site belongs to exactly `n_k^4` cubes), and dividing by `n_k^4` and by the variance (3.5) gives, after normalising `a` to `Var=1`,
\[
E_{n_k}(Z_k)\le \frac{n_k^2\bigl(\mu(p_1)+m_k^2\bigr)}{4}
\le \frac{n_k^2m_k^2}{2}
=\frac{n_0^{2-\gamma}}2\Bigl(\frac{n_k}{L_k}\Bigr)^\gamma .
\tag{3.7}
\]
In the last line we used `\mu(p_1)\le m_k^2` for large `k` (indeed `\mu(p_1)/m_k^2\le4\pi^2 2^{-(1-\gamma/2)k}\to0` for `\gamma<2`) and the exact identity `n_k^2m_k^2=2^{2k}n_0^2\cdot2^{-(2+\gamma/2)k}=n_0^2 2^{-\gamma k/2}=n_0^{2-\gamma}(n_k/L_k)^\gamma` from (0.3).

Now set
\[
f_k=\beta_k^{-1}\operatorname{clip}(Z_k,-2,2),\qquad \operatorname{clip}(z,-2,2)=\max(-2,\min(2,z)).
\tag{3.8}
\]
Then `f_k` is bounded, real, gauge-invariant (a function of `\phi`), and `\operatorname{Var}(f_k)=\beta_k^{-2}c_{\mathrm{clip}}` with `c_{\mathrm{clip}}=\operatorname{Var}(\operatorname{clip}(N(0,1),-2,2))=0.9205369256\ldots>1/2`. For every cube `V_x`, `Z_k` conditioned on `\mathcal F_{V_x^c}` is Gaussian with conditional variance `K_{V_x}` (between `0` and `1`), and the Gaussian Poincaré inequality in one dimension (`\operatorname{Var}(g(Z))\le\|g'\|_\infty^2\operatorname{Var}(Z)`) applied conditionally to the `1`-Lipschitz clipping gives
\[
\mathbb E\bigl[\operatorname{Var}(\operatorname{clip}(Z_k,-2,2)\mid\mathcal F_{V_x^c})\bigr]
\le \mathbb E\bigl[\operatorname{Var}(Z_k\mid\mathcal F_{V_x^c})\bigr].
\]
Averaging over `x` and using (3.7),
\[
E_{n_k}(f_k)=\beta_k^{-2}E_{n_k}(\operatorname{clip}(Z_k,-2,2))
\le \beta_k^{-2}E_{n_k}(Z_k)
\le \frac{n_0^{2-\gamma}}2\Bigl(\frac{n_k}{L_k}\Bigr)^\gamma\beta_k^{-2}.
\tag{3.9}
\]
Together with `Var(f_k)\ge(c_{\mathrm{clip}})\beta_k^{-2}` with `c_{\mathrm{clip}}>1/2`, (3.9) proves `(SVG-W)` at exponent `\gamma` (with `c=c_{\mathrm{clip}}`, `C=n_0^{2-\gamma}/2`) for all sufficiently large even `k`.

### 3.4 `(CD-subexp-subseq-W)` holds, but `(CD-poly-W)` fails for every fixed local observable

Take `O=\operatorname{sign}(\phi_0)\in\{-1,1\}`, a fixed bounded (by `1`) local real gauge-invariant observable. Its variance is `1`; the covariance at distance `r` is `(2/\pi)\arcsin\rho_k(r)` with `\rho_k(r)=G_{m_k}(r)/G_{m_k}(0)`. By Lemma 3.1, for `1\le r\le L_k/2`,
\[
c_G'\,(1+r)^{-6}e^{-C_Gm_kr}\le |\rho_k(r)|\le C_G'e^{-c_Gm_kr}.
\tag{3.10}
\]
Choose `r_m=d_{k_m}` along all sufficiently large even `k` (an infinite subsequence). Then `d_k/n_k=n_0^{-1/2}2^{k/4}\to\infty`, `3n_k-2\le d_k\le L_k/4`, and
\[
\frac{\log(1/|\rho_k(d_k)|)}{d_k/n_k}
=O\Bigl(\frac{m_kd_k+k}{d_k/n_k}\Bigr)
=O\Bigl(m_kn_k+\frac{k}{2^{k/4}}\Bigr)
=O\bigl(2^{-\gamma k/4}\bigr)\longrightarrow0,
\tag{3.11}
\]
because `m_kd_k/(d_k/n_k)=m_kn_k=n_0 2^{-\gamma k/4}` and `k/(2^{k/4})->0`. Also `\log(1+d_k)=O(k)=o(2^{k/4})`. Thus with `c_k=\tfrac12(2/\pi)\arcsin(\text{lower bound in (3.10)})` (positive for large `k` and `m_kd_k->\infty`) one has `|\operatorname{Cov}_{\mu_k}(O_0,O_{d_ke_0})|\ge c_k` and `\log(1/c_k)+\log(1+d_k)=o(d_k/n_k)`. This proves `(CD-subexp-subseq-W)` for `O=\operatorname{sign}(\phi_0)` on the subsequence.

On the other hand, let `O` be **any** fixed bounded local real gauge-invariant observable, supported on link sets in a box `A` and scalar sites in a box `A`. For large separation `r>2\mathrm{diam}(A)`, the gauge-link supports of `O_0` and `O_{re_0}` are disjoint; under the product Haar gauge measure, conditionally on `\phi`, the gauge links in the two boxes are independent, so the link-dependent fluctuations do not contribute to `\operatorname{Cov}_{\mu_k}(O_0,O_{re_0})`. What remains is a covariance of bounded functions of `(\phi_x)_{x\in A}` and `(\phi_y)_{y\in B}` with `B=A+re_0`; the cross-covariance operator between the two finite blocks has norm at most `|A||B|\max_{x\in A,y\in B}|C_k(x-y)|=O_A(e^{-c_Gm_kr}\beta_k^{-1})`. Lemma 3.2 therefore gives
\[
|\operatorname{Cov}_{\mu_k}(O_0,O_{re_0})|\le K_O\,e^{-c_Gm_kr}\qquad(r>2\mathrm{diam}(A)).
\tag{3.12}
\]
If `(CD-poly-W)` held for this `O` with constants `c_0,A,B`, then at `r=d_k` we would need
`c_0k^{-A}d_k^{-B}\le K_Oe^{-c_Gm_kd_k}`, hence `c_Gm_kd_k\le\log(K_O/c_0)+A\log k+B\log d_k=O(k)`. But from (3.1) and `d_k=2^{5k/4}\sqrt{n_0}(1+o(1))`,
\[
m_kd_k=2^{-(1+\gamma/4)k}\cdot 2^{5k/4}\sqrt{n_0}(1+o(1))
=\sqrt{n_0}\,2^{(1/4-\gamma/4)k}(1+o(1)),
\tag{3.13}
\]
which grows faster than every power of `k` for every `\gamma<1` (it diverges exponentially for `\gamma<1`, is `Theta(1)` at `\gamma=1`, and tends to `0` for `\gamma>1`). Contradiction. Hence `(CD-poly-W)` fails for every fixed bounded local gauge-invariant observable. This proves Theorem 3.

**Remark 3.3 (sharp boundary of the construction at `\gamma=1`).** At `\gamma=1`, (3.13) gives `m_kd_k=\sqrt{n_0}+o(1)`, so the covariance upper bound (3.12) is only `e^{-O(1)}` at `r=d_k` and does not beat the polynomial lower bound; moreover `m_kL_k=2^{(1/2-1/4)k}=2^{k/4}\to\infty` so the torus is still larger than `\xi_k=1/m_k`. Whether a local massive-Gaussian model can separate `(SVG-W)` at `\gamma\ge1` from `(CD-poly-W)` is left `OPEN`; the elementary construction above covers precisely every `\gamma<1`, which already includes the entire CD-transfer range `\gamma<1/2` of Theorem 2 and every `\gamma` below the prior ceiling `\gamma=6`.

---

## 4. What this changes for the ledger and what remains OPEN

1. **Ledger item C16-L2.** The three targets are now pinned by an exact theorem-interface:
   - `(CD-poly-W)` implies `(SVG-W)` at every `\gamma<1/2` (Theorem 2, conditional on the quoted finite-range covariance-decay theorem), with explicit constants; the endpoint `\gamma=1/2` is not reached by this estimate (factor `k`).
   - `(SVG-W)` (for any `\gamma<1`) plus `(CD-subexp-subseq-W)` does **not** imply `(CD-poly-W)` in the gauge-invariant reflection-positive local Gaussian class (Theorem 3, model scope). Thus proving `(SVG-W)` or `(CD-subexp-subseq-W)` cannot close the polynomial covariance target without a genuinely new argument controlling the mass/correlation scale; and no converse `(SVG-W)/(CD-subexp)=>(CD-poly-W)` bridge exists below `\gamma=1`.
2. **Scope guard.** Theorem 3's model is not 4D SU(2) Wilson: it has independent product Haar gauge links and a free massive scalar in the trivial gauge representation. It is a valid counterexample only to class-level implications between the three targets, not to any actual-Wilson statement. Actual 4D SU(2) Wilson `(CD-poly-W)`, `(CD-subexp-subseq-W)`, `(SVG-W)` remain `OPEN`; no actual-Wilson covariance lower bound, no actual-Wilson `(SVG-W)` rate, and no unconditional actual-Wilson no-go is claimed.
3. **Remaining open items.**
   - Prove or refute actual-Wilson `(CD-poly-W)` / `(CD-subexp-subseq-W)` / `(SVG-W)`.
   - Decide the endpoint `\gamma=1/2` in Theorem 2 (can the log factor be removed using additional structure?) and whether `(SVG-W)` at some `\gamma\ge1` can be separated from `(CD-poly-W)` by a local model.
   - Determine the sharp Gaussian free-Maxwell `(SVG-W)` exponent (the prior ceiling `\gamma<=6` uses only `m/M>=1/L^2`; the exact linear-statistic Dirichlet-block scaling was not settled in this lane).
   - Certify actual-Wilson constants against the complete quoted Theorem 64 proof; the present report uses it as a quoted conditional input exactly as prior waves.

---

## 5. Certified checks and reproducibility

`checks.py` (pure Python 3 stdlib, deterministic, no file reads; writes `checks.log`) covers:

- **§0 UV-wing arithmetic:** `q_2=625/16`; `2n_0+4<=L_{0,k}`, `L_{0,k}` even, `2^k>=17k^2`, `3n_k-2<=d_k<=L_k/4` for every even `12<=k<=60`, exact `n/L=n_0L^{-1/3}`, exact identity `n_k^2m_k^2=n_0^{2-\gamma}(n_k/L_k)^\gamma`, `m_k^2\gg\mu_{\min}` for `\gamma<2`, divergence of `m_kd_k` iff `\gamma<1` (with negative controls at `\gamma=1,11/10`), and `m_kn_k->0` for every `\gamma>0`.
- **§1 Normalisation equivalence:** exact finite arithmetic for `(SVG-W)=>\lambda` quotient and the converse scaling with `C=A+1`, and the exponent identity `n_k/L_k=n_0L_k^{-1/3}`.
- **§2 CD-to-SVG transfer:** verification of `\kappa_k\ge d_k/(2n_k)` for `d_k/n_k\ge4`; finiteness of `\sup_{k\ge12}k2^{-(1/4-\gamma/2)k}` for `\gamma=1/8,1/4,1/3,2/5,49/100`; sample threshold ratios `O(k2^{-k/4})` at `k=12,20,40,100,200`; endpoint `\gamma=1/2` log-factor persistence.
- **§3 Massive Gaussian model:** `c_clip=0.920536925636...>1/2` and exact rational lower bound `1/2`; sampled conditional Gaussian Poincaré inequality `Var(clip(mu+sZ,-2,2))<=s^2` for `s<=1`; Sheppard bound `(2/\pi)\arcsin\rho\le\rho`; exact SVG constant `C=n_0^{2-\gamma}/2`; CD-subexp margin `m r=o(r/n)` with ratio `m_kn_k<1`; divergence of `m_kd_k/(\log k+\log d_k)` (CD-poly failure); negative controls (`\gamma=1` boundary flagged, `q_n>625/16` for `n<2` rejected).

Reproduce: `python3 checks.py` in this directory; output ends with `SUMMARY: 56 PASS / 0 FAIL` and exit code `0` (see `checks.log`). All exponents/constants in the proofs are exact rational powers of `2`; the only floating-point evaluations in `checks.py` are the clipping-variance and sampled Poincaré sanity checks, which are independently guarded by exact rational bounds (`c_clip>1/2`).

---

## 6. Final labels

- **Theorem 1, Corollary 1.1:** `PROVED` (all finite measures; no quoted input).
- **Theorem 2, Corollary 2.1:** `PROVED-CONDITIONAL` on quoted covariance-decay Theorem 64 (finite-range plaquette-product class); no actual-Wilson covariance bound or no-go.
- **Theorem 3, Lemmas 3.1-3.2:** `PROVED` in the gauge-invariant reflection-positive local Gaussian massive-matter class; `COUNTEREXAMPLE` to the converse implication `(SVG-W)+(CD-subexp-subseq-W)=>(CD-poly-W)` for every `\gamma<1`.
- **Actual 4D SU(2) Wilson `(CD-poly-W)`, `(CD-subexp-subseq-W)`, `(SVG-W)`:** `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
