# Sharp Even-Cutoff Loop-Moment Range and Trace-Boundary Audit for the Finite-Data Synthesis

**Integrator card**

- **Claims and labels:** Theorem 1 (`PROVED`, model class): for every `r >= 1`, any positive probability measure on `[-2,2]` matching the Haar Wilson-loop windings `W_1,...,W_{2r-2}` satisfies `|W_{2r-1}| <= (r+1)/r`, with sharp symmetric range `[-(r+1)/r, (r+1)/r]`; the upper endpoint is attained uniquely by the `r`-point Gauss-Radau measure with fixed right endpoint `t=2`, the lower endpoint by its reflection. Odd-cutoff robustness (`PROVED`): for `N=2r-1`, the `r`-atom measure matching `W_1,...,W_{2r-1}` is unique and equals the `r`-point Gauss measure, whose next mismatch is forced to `-1`. Theorem 2 (`PROVED` + exact `COUNTEREXAMPLE`): `m` power traces determine the gap if `rank <= m`; with dimension bound `d <= D`, the sharp trace count is exactly `D`; the unqualified `(K+1)`-th trace escape without a matching dimension bound is false.
- **Scope:** finite-dimensional transfer-matrix trace data and single-SU(2)-variable Wilson-loop winding moments (positive central measures on SU(2)). Model-class statements only. No actual 4D SU(2) Wilson theorem, mass-gap or Clay claim is made. Actual 4D SU(2) Wilson existence, uniqueness, continuum limit and mass gap remain `OPEN`.
- **Constants:** `M_r=(r+1)/r` (`r=1:2`, `r=2:3/2`, `r=3:4/3`, `r=4:5/4`, ..., `r=10:11/10`); rational `r=2` witness atoms `(2, 1/5), (-1/2, 4/5)`; `R_2(t)=t+1/2`, `R_3(t)=t^2+(2/3)t-2/3`, `R_4(t)=t^3+(3/4)t^2-(3/2)t-1/2`; Gauss odd-cutoff mismatch `-1` at `W_{2r}`; trace pairs `p_1=3`; `(p_1,p_2)=(6,14)` with `p_3=36` versus `11988/343`; `(p_1,p_2,p_3)=(26,234,2366)` with `p_4=25458` versus `24738`.
- **Files:** `PUBLIC_REPORT.md` and `PUBLIC_CHECKS.py` (deterministic pure Python 3 standard-library exact check script, reported `SUMMARY PASS=137 FAIL=0`).
- **One-line public summary:** At every even loop-moment cutoff the next winding can deviate by exactly `1+1/r`, attained by explicit Gauss-Radau atomic measures, while the Gauss witness with mismatch `-1` is the unique rigid witness at the following odd cutoff; the trace-moment escape hatch is corrected to require a matching dimension bound.
- **Opening exploited:** the prior sharp finite-data synthesis: minimal atom count `r_N=ceil((N+1)/2)`, the Gauss measure matching `W_1,...,W_{2r-1}` and differing at `W_{2r}` by `-1`, the trace-dimension boundary `K+1`, and its escape-hatch lattice.
- **Ledger item moved:** the finite-loop escape-hatch row is sharpened to the exact even-cutoff constant `(r+1)/r` with a new explicit rational counterexample (`3/2 > 1`), the even/odd cutoff distinction is proved, and the trace row's `(K+1)`-th trace escape hatch is corrected; the minimal atom count, the `-1` Gauss mismatch at odd cutoffs, and the verdict that neither finite-data obstruction is the actual load-bearing bottleneck all survive.

---

## 0. Result in one paragraph

The prior finite-data synthesis proved that matching the first `N` Wilson-loop windings of a single SU(2) plaquette requires at least `r_N=ceil((N+1)/2)` atoms and that the `r`-point Gauss measure matches `W_1,...,W_{2r-1}` and misses `W_{2r}` by exactly `-1`. Red-teaming the boundary between odd and even cutoffs shows that at an even cutoff `N=2r-2` the next winding `W_{2r-1}` is undetermined and its exact sharp range over all positive measures matching `W_1,...,W_{2r-2}` is `[-(r+1)/r, +(r+1)/r]`. For `r=2` this is `[-3/2,3/2]`, already strictly larger in magnitude than the canonical Gauss `-1`; the explicit rational measure `(1/5)delta_2 + (4/5)delta_{-1/2}` attains `W_3=3/2` while matching `W_1=0, W_2=-1`. At an odd cutoff `N=2r-1`, by contrast, the `r`-atom matching measure is unique (Gauss) and the `-1` mismatch at `W_{2r}` is forced. Separately, the trace-moment escape hatch needs a dimension bound: `m` traces determine the gap only when `rank <= m`; the `(K+1)`-th trace alone does not escape `K`-trace ambiguity. All statements are model-class; actual 4D SU(2) Wilson and Clay remain `OPEN`.

---

## 1. Theorem 1: exact even-cutoff sharp range for the next winding

### 1.1 Setup

Let `t = chi_{1/2}(U) = 2 cos(theta) in [-2,2]`. A positive class (central) measure on SU(2) pushes to a positive probability measure on `[-2,2]`; conversely any probability measure on `[-2,2]` lifts to a positive central measure on SU(2), so the two classes are equivalent for Wilson-loop windings. Let `dmu(t) = (1/(2 pi)) sqrt(4-t^2) dt` be the semicircle law. Its moments are `m_k = Catalan(k/2)` for even `k` and `0` for odd `k` (`m_0=1, m_2=1, m_4=2, m_6=5, ...`).

Let `P_n(t) = 2 T_n(t/2)` (monic Chebyshev), so `P_0=2`, `P_1=t`, `P_{n+1}=t P_n - P_{n-1}`, and `W_n(nu) = integral P_n(t) d nu(t)`. For Haar, `W_1,...,W_6 = 0,-1,0,0,0,0`. Because `{1,P_1,...,P_N}` is a triangular basis of polynomials of degree at most `N`, matching `W_1,...,W_N` is equivalent to matching `m_1,...,m_N` with total mass `1`.

### 1.2 Statement

**Theorem 1.** Fix `r >= 1` and let `N = 2r-2` (the even cutoff; `N=0` for `r=1`). Let `nu` be any positive probability measure on `[-2,2]` with `W_k(nu)=W_k(mu)` for `k=1,...,2r-2`. Then

`-(r+1)/r <= W_{2r-1}(nu) <= (r+1)/r`.

Moreover:

1. The upper bound is attained uniquely by the `r`-point Gauss-Radau measure `nu_r^+` supported on `{2} union {roots of R_r}`, where `R_r` is the monic degree `r-1` polynomial orthogonal with respect to `(2-t)dmu`; the lower bound is attained uniquely by the reflection `nu_r^-`.
2. Every value in `[-(r+1)/r,(r+1)/r]` is attained by convex combinations.
3. For `r=1` (`N=0`) the bound reads `|W_1(nu)| <= 2`, attained at `delta_2` and `delta_{-2}`.

### 1.3 Proof

**Step 1 (extremal polynomial).** Let `R_r` be the monic degree `r-1` orthogonal polynomial for the positive measure `dnu_* = (2-t)dmu` on `[-2,2]`: `integral (2-t) R_r(t) p(t) dmu(t)=0` for all polynomials `p` of degree at most `r-2`. It exists uniquely by Gram-Schmidt because `(2-t)>0` on `(-2,2)`. Define

`Q_r(t) := t^{2r-1} - (t-2) R_r(t)^2 = t^{2r-1} + (2-t) R_r(t)^2`.

Since `R_r` is monic of degree `r-1`, `(t-2)R_r(t)^2` has leading term `t^{2r-1}`, so the leading terms cancel and `deg Q_r <= 2r-2`. On `[-2,2]`, `(2-t) R_r(t)^2 >= 0`, hence `t^{2r-1} <= Q_r(t)` for all `t in [-2,2]`.

**Step 2 (replace the winding by the raw odd moment).** `P_{2r-1}` is monic of degree `2r-1`, so `P_{2r-1}(t)-t^{2r-1}` has degree at most `2r-3 <= 2r-2`. Since `nu` matches `mu` moments through degree `2r-2`,

`integral (P_{2r-1}-t^{2r-1}) dnu = integral (P_{2r-1}-t^{2r-1}) dmu`.

The right side equals `W_{2r-1}(mu) - m_{2r-1}(mu) = 0-0=0`. Therefore `W_{2r-1}(nu)=integral t^{2r-1} dnu`.

**Step 3 (upper bound and sharp value).** Using `t^{2r-1} <= Q_r` pointwise and the moment match `deg Q_r <= 2r-2`:

`W_{2r-1}(nu) = integral t^{2r-1} dnu <= integral Q_r dnu = integral Q_r dmu = 0 + integral (2-t) R_r(t)^2 dmu(t) =: I_r`.

The value `I_r` is exact. In `x=t/2`, `R_r(2x)=2^{r-1} q_{r-1}(x)` with `q_n` (`n=r-1`) the monic Jacobi polynomial for the weight `(1-x)^{3/2}(1+x)^{1/2}` on `[-1,1]` (since `(2-t)dmu_t` pushes under `t=2x` to `2(1-x)*(2/pi)sqrt(1-x^2) dx`). Hence

`I_r = 2^{2n+1} (2/pi) h_n^{monic},   h_n^{monic}=h_n/L_n^2`,

where, with `alpha=3/2, beta=1/2`, `L_n=2^{-n} binom(2n+2,n)` is the leading coefficient and

`h_n = 2^{alpha+beta+1}/(2n+alpha+beta+1) * Gamma(n+alpha+1) Gamma(n+beta+1) / [n! Gamma(n+alpha+beta+1)]`

is the standard Jacobi norm of `P_n^{(alpha,beta)}`. Substituting `Gamma(n+3/2) = (2n+2)! sqrt(pi)/(4^{n+1}(n+1)!)`, `Gamma(n+5/2)=(n+3/2)Gamma(n+3/2)`, and `binom(2n+2,n)=(2n+2)!/[n!(n+2)!]` gives

`I_r = (2n+2)!^2 / [(n+1)!^2 n! (n+2)! binom(2n+2,n)^2] = n!(n+2)!/(n+1)!^2 = (n+2)/(n+1) = (r+1)/r`.

Thus `W_{2r-1}(nu) <= (r+1)/r`.

**Step 4 (Gauss-Radau attainment, positivity, uniqueness).** Let the nodes be `2` and the `r-1` roots of `R_r`. Standard orthogonal-polynomial theory gives `r-1` simple roots in `(-2,2)`. Define weights by exactness on polynomials of degree at most `r-1` (Vandermonde system, nodes distinct). For `k=r,...,2r-2`, divide `t^k` by `(t-2)R_r(t)` (degree `r`): `t^k = (t-2)R_r(t) p_k(t) + s_k(t)` with `deg p_k <= k-r <= r-2` and `deg s_k <= r-1`. The `mu`-integral of `(t-2)R_r p_k` is zero by orthogonality, and the quadrature sum of the same term is zero because every node annihilates `(t-2)R_r(t)`. The remainder `s_k` is integrated exactly by the weights. Hence the quadrature is exact for all `deg <= 2r-2`. Its weights are positive because for the Lagrange basis `l_j` (degree `r-1`), `w_j = integral l_j(t)^2 dmu(t)` (exactness at degree `2r-2`). This is the `r`-point Gauss-Radau rule `nu_r^+`.

For `nu=nu_r^+`, both inequalities in Step 3 are equalities: `deg Q_r <= 2r-2` is integrated exactly and `nu_r^+` is supported on the zero set of `Q_r(t)-t^{2r-1}=(2-t)R_r(t)^2`. Thus `W_{2r-1}(nu_r^+)=I_r=(r+1)/r`. If equality holds for any positive `nu`, its support must lie in the zero set `{2} union roots(R_r)` of the continuous nonnegative function `(2-t)R_r^2`; a measure supported on `r` distinct points and matching moments `m_0,...,m_{r-1}` has unique weights (invertible Vandermonde), so `nu=nu_r^+`. This proves uniqueness of the upper maximizer.

**Step 5 (minimum and full interval).** The semicircle law is even (`m_{odd}=0`, `m_{even}` unchanged) and the constraint set `W_1,...,W_{2r-2}` is invariant under reflection `t -> -t`. Since `P_{2r-1}` is odd, reflection sends `W_{2r-1}(nu)` to `-W_{2r-1}(nu)`. Thus the minimum is `-(r+1)/r`, uniquely at `nu_r^-`, the reflection of `nu_r^+`. Convex combinations of `nu_r^+` and `nu_r^-` remain positive probability measures matching all constraints and sweep `W_{2r-1}` linearly through the whole closed interval.

**Boundary `r=1`.** `N=0`, `R_1=1`, `Q_1(t)=t+(2-t)=2`, `I_1=2`, `nu_1^+=delta_2`, `nu_1^-=delta_{-2}`; then `W_1=t` gives `[-2,2]`. QED.

### 1.4 Exact reproduction table

The exact check script constructs `R_r` for `r=1,...,10` by solving the rational orthogonality linear system, verifies `Q_r-t^{2r-1}=(2-t)R_r^2`, `deg Q_r <= 2r-2`, `integral Q_r dmu = integral (2-t)R_r^2 dmu = (r+1)/r`, and Sturm-counts `r-1` simple roots of `R_r` in `(-2,2)`. First rows:

| `r` | `R_r(t)` (ascending coefficients) | `I_r=(r+1)/r` |
|---|---|---|
| 1 | `1` | `2` |
| 2 | `1/2 + t` | `3/2` |
| 3 | `-2/3 + (2/3)t + t^2` | `4/3` |
| 4 | `-1/2 - (3/2)t + (3/4)t^2 + t^3` | `5/4` |
| 5 | `3/5 - (6/5)t - (12/5)t^2 + (4/5)t^3 + t^4` | `6/5` |
| 6 | `1/2 + 2t - 2t^2 - (10/3)t^3 + (5/6)t^4 + t^5` | `7/6` |
| 7 | `-4/7 + (12/7)t + (30/7)t^2 - (20/7)t^3 - (30/7)t^4 + (6/7)t^5 + t^6` | `8/7` |
| 8 | `-1/2 - (5/2)t + (15/4)t^2 + (15/2)t^3 - (15/4)t^4 - (21/4)t^5 + (7/8)t^6 + t^7` | `9/8` |
| 9 | `5/9 - (20/9)t - (20/3)t^2 + (20/3)t^3 + (35/3)t^4 - (14/3)t^5 - (56/9)t^6 + (8/9)t^7 + t^8` | `10/9` |
| 10 | `1/2 + 3t - 6t^2 - 14t^3 + (21/2)t^4 + (84/5)t^5 - (28/5)t^6 - (36/5)t^7 + (9/10)t^8 + t^9` | `11/10` |

---

## 2. Explicit rational counterexample and correction to the canonical `-1` reading

At `r=2` (`N=2`), the theorem gives the sharp range `[-3/2,3/2]` for `W_3` among positive measures matching `W_1=0, W_2=-1`. The rational `2`-atom measure

`nu^+ = (1/5) delta_2 + (4/5) delta_{-1/2}`

is positive with total mass `1`. Direct exact moments:

- `m_0 = 1`;
- `m_1 = (1/5)*2 + (4/5)*(-1/2) = 0`;
- `m_2 = (1/5)*4 + (4/5)*(1/4) = 1`;
- hence `W_1 = m_1 = 0`, `W_2 = m_2 - 2 = -1` (matching Haar), and `W_3 = m_3 - 3m_1 = (1/5)*8 + (4/5)*(-1/8) = 8/5 - 1/10 = 3/2`.

So `W_3(nu^+) = 3/2` whereas Haar `W_3(mu)=0`: the mismatch has magnitude `3/2`, strictly larger than the Gauss mismatch magnitude `1`. Its reflection `nu^- = (1/5)delta_{-2}+(4/5)delta_{1/2}` gives `W_3=-3/2`; convex mixtures `lambda nu^+ + (1-lambda)nu^-` give `W_3 = (3/2)(2 lambda - 1)` and fill `[-3/2,3/2]` exactly (checked at `lambda=1/4,1/2,3/4`).

By contrast, the `2`-point Gauss measure `nu_2=(1/2)(delta_{-1}+delta_1)` matches `W_1=0, W_2=-1, W_3=0` and fails at `W_4`:

`W_4(nu_2) = P_4(1) = 1 - 4 + 2 = -1`, Haar `W_4=0`, difference `-1`.

**Killed false route and correction.** The reading "the Gauss witness with `-1` mismatch is the unique or worst minimal obstruction at every cutoff `N`" is false at even cutoffs. The correct dichotomy is:

| cutoff `N` | atom count | what is rigid | first possible mismatch | sharp value |
|---|---|---|---|---|
| odd `N=2r-1` | `r` | unique `r`-atom measure = `r`-point Gauss `nu_r` | `W_{2r}` | forced `-1` |
| even `N=2r-2` | `r` | sharp range of next winding (not rigid) | `W_{2r-1}` | exact range `[-(r+1)/r, (r+1)/r]`; max `1+1/r > 1` |

Thus at even cutoffs the worst minimal `r`-atom witness beats the canonical `-1` by `1/r` (`3/2` for `N=2`, `4/3` for `N=4`, `5/4` for `N=6`, tending to `1` from above as `r -> infinity`). The Gauss witness is the unique minimax-delay witness: it matches one extra winding `W_{2r-1}=0` and pushes its first failure to `W_{2r}` with forced magnitude `1`.

---

## 3. Odd-cutoff rigidity (robustness of the Gauss statement)

Fix `N=2r-1` and let `nu` be a positive `r`-atom measure matching `W_1,...,W_{2r-1}` (equivalently moments `m_0,...,m_{2r-1}`). Let `A(t)=prod_{j=1}^r (t-t_j)` be its monic nodal polynomial. For every polynomial `p` of degree at most `r-1`, `integral A(t)p(t) dnu = 0`; since `deg(Ap) <= 2r-1` and `nu` matches `mu` through degree `2r-1`, `integral A p dmu=0` for all `deg p <= r-1`. Hence `A=pi_r`, the monic degree-`r` orthogonal polynomial for the semicircle law, i.e. `pi_r(t)=U_r(t/2)` up to monic normalization. Its roots are simple in `(-2,2)`; the weights are uniquely determined by `m_0,...,m_{r-1}` and positive by the Gauss quadrature argument. So `nu=nu_r` is unique. Euclidean division gives `W_{2r}(nu_r)-W_{2r}(mu)=-1`; the rational cases `r=1,2,3` are re-checked exactly (`delta_0`: `W_2(delta_0)-W_2(mu)=-2-(-1)=-1`; `nu_2`: `W_4=-1` versus `0`; `nu_3`: matches `W_1..W_5` and `W_6=-1` versus `0`). Hence the Gauss `-1` statement is robust exactly on odd cutoffs and must not be extended as a maximality claim to even cutoffs.

---

## 4. Trace-boundary audit: trace count versus rank/dimension bound

### 4.1 What survives

The prior trace-dimension theorem is correct: if every PSD matrix under comparison has at most `K` nonzero eigenvalues, then `p_1,...,p_K` determine the nonzero spectrum via Newton identities; for every `K>=1` there exist symmetric positive-definite `(K+1)x(K+1)` matrices with equal `p_1,...,p_K` and distinct gaps; rational strictly positive certificates exist for `K=1,2,3`. The `K=1,2,3` spectral pairs are re-verified exactly (equal `p_1,p_2,p_3`; `p_4` difference `720` for the `K=3` pair; gaps `log 2` vs `log 5`, `log(3/2)` vs `log(19/17)`, `log(3/2)` vs `log(11/10)`). Boundary `rank <= 1`: `p_1` fixes the single nonzero eigenvalue; the gap is maximal/infinite by the `lambda_2=0` convention, so there is no ambiguity.

### 4.2 Sharp count-with-dimension-bound statement

**Theorem 2.** Let `D >= 2` and `1 <= m <= D-1`. There exist two strictly positive rational symmetric `D x D` matrices with `p_1,...,p_m` equal and distinct gaps. Conversely, if every matrix has `rank <= m` (in particular dimension `<= m`), then `p_1,...,p_m` determine the nonzero spectrum and the gap. Consequently, with a known dimension bound `d <= D`, the sharp number of traces needed is exactly `D`; with `m` traces the sharp sufficient rank bound is `m`.

Proof: the sharp existence at dimension `D=m+1` is the prior trace theorem (rational positive-definite certificates for `m=1,2,3`; real existence for all `m`). For `D>m+1`, append a fixed common positive diagonal block `epsilon I_{D-m-1}` to both witnesses with `0 < epsilon < min(lambda_2(A), lambda_2(B))`; all traces `p_1,...,p_m` shift equally and the top two eigenvalues, hence the gap, are unchanged. The converse is Newton's identity proof of the prior determination theorem.

### 4.3 Exact counterexample to the unqualified `(K+1)`-th trace escape

Take `K=1` (one trace `p_1=Tr`). The prior escape-hatch table says one may add "the `(K+1)`-th trace", here `p_2=Tr^2`. The prior `K=2` rational pair has

- `A = diag(1,2,3)`: `p_1=6`, `p_2=1+4+9=14`, `p_3=36`, gap `log(3/2)`;
- `B = diag(6/7,17/7,19/7)`: `p_1=6`, `p_2=(36+289+361)/49=686/49=14`, `p_3=(216+4913+6859)/343=11988/343`, gap `log(19/17)`.

Thus `p_1` and `p_2` agree while the gaps differ (`log(3/2) != log(19/17)`; numerical `0.405465` vs `0.111226`). The `(K+1)`-th trace does not escape `K`-trace ambiguity unless the dimension bound `d <= K+1` is also known. The corrected escape hatch is a matching rank/dimension bound (`rank <= m` with `m` traces), or `m` traces when `d <= m`; without any bound no finite trace set determines the gap (for every finite `m` choose `D=m+1` and the pair above). The same appendix trick gives exact rational counterexamples at `D=4` with only `p_1,p_2` (`A=diag(1,2,3,1/100)` vs `B=diag(6/7,17/7,19/7,1/100)`: `p_1=601/100`, `p_2=140001/10000` equal, gaps unchanged).

---

## 5. Effect on the finite-data synthesis table

| Synthesis item | Prior statement | Red-team verdict |
|---|---|---|
| Minimal atoms `r_N=ceil((N+1)/2)` | necessary and sufficient | **SURVIVES** unchanged (lower bound via squared polynomial; Gauss-Radau supplies sufficiency). |
| Gauss witness matches `W_1..W_{2r-1}`, differs at `W_{2r}` by `-1` | stated for all `r` | **SURVIVES**, but is a rigid odd-cutoff phenomenon; at even cutoff `N=2r-2` the first possible failure is `W_{2r-1}` with sharp range `[-(r+1)/r,(r+1)/r]`, max `1+1/r`; explicit rational `r=2` witness has `W_3=3/2 > 1`. |
| Escape hatch "one further loop" | full sequence or one further loop | **QUALIFIED:** at even `N` the next loop is bounded but not determined; the sharp worst-case mismatch is `1+1/r` (not `1`); at odd `N` the next loop is forced only for the unique minimal-`r` measure. |
| Escape hatch "state-space bound `d<=K`, or `(K+1)`-th trace" | presented as alternatives | **CORRECTED:** `(K+1)`-th trace requires `d<=K+1`; sharp rule is `m` traces iff `rank<=m`; exact counterexample equal `p_1,p_2` different gaps at `d=3` (and `d=4`). |
| Neither obstruction is the common load-bearing actual-Wilson bottleneck | verdict | **SURVIVES:** both remain finite-data model-class statements; actual 4D SU(2) Wilson roots remain the uniform finite-to-infinite-volume estimates. No actual-Wilson claim is made or refuted here. |

**Labels.** Theorem 1 and Theorem 2 are `PROVED` in the stated model class; the `r=2` witness and trace pairs are exact `COUNTEREXAMPLE`/`PROVED` certificates; the even-cutoff correction is a boundary refinement, not a refutation of the prior main theorems. Actual 4D SU(2) Wilson existence, uniqueness, continuum limit, mass gap and Clay remain `OPEN`.

---

## 6. Reproducible checks

The accompanying file `PUBLIC_CHECKS.py` is deterministic pure Python 3 standard library, exact `Fraction` arithmetic, no file reads, no network, no third-party imports. It reports `SUMMARY PASS=137 FAIL=0`. Sections:

- **A (Theorem 1 exact certificate, `r=1..10`):** monic orthogonal `R_r`, orthogonality equations, exact polynomial identity `Q_r - t^{2r-1}=(2-t)R_r^2`, degree bound, exact integrals `(r+1)/r`, Sturm count of simple roots in `(-2,2)`.
- **B (`r=2` rational witnesses):** positivity/probability, raw moments `m_0,m_1,m_2`, `W_1=0,W_2=-1`, `W_3=3/2` for `nu^+`, `-3/2` for `nu^-`, `0` for Gauss, mismatch `3/2 > 1`, convex mixtures at `lambda=1/4,1/2,3/4`.
- **C (odd-cutoff Gauss rigidity):** `r=1,2,3` exact matches and `-1` mismatch.
- **D (Theorem 2 / trace escape):** exact `K=1,2,3` power-sum pairs, equal `p_1,p_2` counterexample to the unqualified `(K+1)`-th trace escape, dimension extensions (`D=4,m=2`; `D=3,m=1`), Newton-identity rank-`m` samples.
- **E (tamper tests):** changing the `r=2` witness weight breaks the moment match; changing `R_3` coefficient from `2/3` to `1/3` changes `I_3` from `4/3` to `14/9`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
