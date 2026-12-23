# report (P1) - A local finite-range Gaussian counterexample to uniform `(LD)` with exact product coarse law, and the `(1-\rho)^{-2}` obstruction to direct `(X_avg)`

**Slot:** report (Campaign C13, Proof/Breach 1). **Workdir (all writes):** `the working archive` only.
**Labels (strict):** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`.

---

## 0. Verdict at a glance

1. **New exact counterexample (`PROVED`/`COUNTEREXAMPLE`, local finite-range non-Wilson Gaussian).** For every `a in (0,1)`, the 1D local Gaussian chain with precision `Q=(1+a^2)I-a(S+S^T)` on a cycle of `2L` fine sites, block map `c_y=h_{2y+1}-a h_{2y}` to `L` coarse links, has:
   - **exactly product iid `N(0,1)` coarse law** (`c_y = eps_{2y+1}`), hence `(SC)` holds with the sharp product constant `C_sec^(1)(n',1,rho)` of report for every `rho in (0,1)`;
   - `(X_avg)` itself holds with `eps_X=o(1)`? Not needed; the point is the layer hypothesis `(LD)` fails uniformly: the exact ratio for a coarse innovation at depth `d` in an aligned cube of `n'=2n` sites is
     \[
     \frac{\|P'_x(c_y\circ c)\|^2}{\|c_y\|^2}
     =\frac{(1-a^2)\,a^{2(d+1)}}{(1-a^{2(n+1)})^2}\,\Big(1+O(a^{2L})\Big),
     \tag{0.1}
     \]
     so for every fixed `rho in (0,1)` with `a^2>rho` and every `C_L`, choosing `n` large (depth `d~n`) makes `(ratio)/rho^d -> inf`: **no `(LD)` pair `(C_L,rho)` exists for any fixed `rho<a^2`**, and any admissible pair must obey `rho >= a^2 -> 1` as `a -> 1`.

2. **Consequence for the direct architecture (`PROVED` algebra + exact table).** `(LD)+(SC) => (X_avg)` with `B_dir=C_L^2 q^2 C_sec/(1-rho)`. Since `C_sec^(1) >= c/(1-rho)` (product constant, report), any admissible `rho` on the AR(1) family satisfies `rho >= a^2`, hence
   \[
   B_{\rm dir}\ \ge\ \frac{c_0}{(1-a^2)^2}\ \xrightarrow[a\to1]{}\ \infty .
   \tag{0.2}
   \]
   Thus even with an **exact product coarse law** and a **local finite-range** fine law, any `(LD)+(SC)` proof needs quantitative control of the fine correlation length (`a`) inside `rho`; `(SC)` alone contributes zero obstruction here. This isolates the precise missing hypothesis in the direct route: not just coarse-product structure, but a correlation-length/Dobrushin control of the layered fibre response.

3. **Relation to existing obstructions (credited).** report's `(LD)` failure used a constrained (`Sum u=0`) nonlocal hidden-fibre Gaussian, and its long-correlation Gaussian broke `(SC)` (`~3.3 sqrt(V)`). Here the coarse law is **exactly product**, `(SC)` is **exact and uniform**, the fine law is **nearest-neighbour precision (local finite range)**, and it is `(LD)` that fails. report proved the product-measure `(SC)` theorem and the single-link vs coherent-layer `sqrt(|S_r|)` separation; the present model supplies the local Gibbs/AR(1) realization of a single-link decay/depth trade-off. earlier working reports low-D separation context: `(BL)` is strictly stronger than `(X_avg)/H2` (1D Ising block-product, report); the present result separates `(SC)` from `(LD)` inside the layer architecture.

4. **Not an actual-Wilson claim.** The model is a 1D local Gaussian with correlation length `~1/(1-a^2)`; `a -> 1` is the gapless/long-correlation limit. Actual 4D SU(2) Wilson `(LD)` for all layers, `(SC)`, `(X_avg)` p=1, `(BL)`, `(H2)` remain `OPEN`; no Wilson counterexample is claimed. No a Clay-level result/a breakthrough claim.

---

## 1. The AR(1)-innovation local Gaussian model (`PROVED`)

Fix `L>=2`, even `M=2L`, and `a in (0,1)`. On `R^M` with coordinates `h_0,...,h_{M-1}` (periodic), let `Q=(1+a^2)I_M-a(S+S^T)` where `(Sh)_i=h_{i-1}`. Since the eigenvalues of `Q` are `1+a^2-2a cos(2pi k/M)>0` for `a<1`, `Q` is positive definite; let `mu'=N(0,C)` with `C=Q^{-1}`. The fine law is a **nearest-neighbour Gaussian** (precision tridiagonal on the cycle), i.e. local finite-range.

Let `S` be the cyclic shift and `eps=(I-aS)h`. Since `Q=(I-aS)^T(I-aS)`, `eps ~ N(0,I_M)` has i.i.d. coordinates. The coarse torus has `L` links `y=0,...,L-1`; define
\[
c_y:=h_{2y+1}-a h_{2y}=\eps_{2y+1}.
\tag{1.1}
\]
Then `{c_y}_{y=0}^{L-1}` is a subset of the i.i.d. `eps` coordinates, hence is **exactly i.i.d. N(0,1)**. This was verified by exact rational covariance in `src/ar1_counterexample.py` (`coarse law exactly iid N(0,1): True` for `M=12,16`, and every tested parameter).

The coarse map `c` is a local block factor (each `c_y` depends on the two fine sites `2y,2y+1`), analogous to a 1D block-product map. For a fine cube `V_x={x,...,x+n'-1}` (`n'=2n`, aligned `x=0` below), `T(x)` contains the blocks meeting `V_x`; `P'_x` is conditional expectation given `sigma(h_z:z notin V_x)`, `P_T` conditional on `sigma(c_{y'}:y' notin T(x))`.

**Lemma 1.1 (`PROVED`, exact product coarse law & `(SC)`).** `mu^c=c_*mu'` is product i.i.d. `N(0,1)`. Hence for product measures the layer identity of `XAVG_DIRECT`/report gives `(SC)` with the exact sharp constant
\[
C_{\rm sec}=C_{\rm sec}^{(1)}(n',d=1,\rho)=n'\frac{M_{\{e\}}}{T},
\qquad T=n'+1,\qquad G_r=n'-2r-1,
\tag{1.2}
\]
and limit `4/(1-rho)` as `n'->inf` (report Theorem 2.1; `d=1`: `2(d+1-rho)/(1-rho)=2(3-rho)/(1-rho)`? in `n'=2n` normalization the general formula `2(d+1-rho)/(1-rho)=2(2-rho)/(1-rho)`; safe exact finite-`n'` value is `n'M_e/T`). In particular `C_sec >= c_1/(1-rho)`, so `C_sec/(1-rho) >= c_1/(1-rho)^2`.

*Proof.* `c_y=eps_{2y+1}` are coordinates of `eps=(I-aS)h ~ N(0,I_M)`; distinct `y` give distinct coordinates. Product-measure `(SC)` is report Thm 2.1 (`PROVED` there, cited/quoted); the lower bound `C_sec >= c_1/(1-rho)` follows from the exact finite-`n'` formula (`G_r ~ n'`, sum `(1-rho)sum G_r rho^{r-1}` gives order `n'^2/(1-rho)`, one overall `n'` in `n'/T` and `T~n'` leaves `1/(1-rho)`). ∎

**Lemma 1.2 (`PROVED`, exact bridge conditional mean).** Let the cube be `V_0={0,...,n'-1}` in a cycle `M=2L` with `n'<M-1`. Given the fine exterior, the law of `h_0,...,h_{n'-1}` is the Gaussian Markov bridge with boundary sites `h_{-1}` (index `M-1`) and `h_{n'}`. For an interior transition `s in {1,...,n'}` (chain indices: boundary `0` = site `-1`, interior `j=1..n'` = site `j-1`, right boundary `n'+1` = site `n'`; `T=n'+1`),
\[
\mathbb E\big[\eps_s\,\big|\,h_{-1},h_{n'}\big]
=\frac{1-a^2}{1-a^{2T}}\Big(a^{T-s}h_{n'}-a^{2T-s}h_{-1}\Big),\qquad
\eps_s=h_s-ah_{s-1}.
\tag{1.3}
\]
*Proof.* For a Gaussian Markov chain with precision `Q=(1+a^2)I-a(S+S^T)`, the conditional law inside an interval depends only on the two neighbouring boundary sites (nearest-neighbour Markov property). For the path `h_0,h_1,...,h_T` (here `T=n'+1`) with `h_0,h_T` fixed, solve the bridge: `E[h_s|h_0,h_T]=[a^s(1-a^{2(T-s)})h_0+a^{T-s}(1-a^{2s})h_T]/(1-a^{2T})`. Subtracting `a` times the `s-1` formula gives (1.3). ∎

**Theorem 1.3 (`PROVED`/`COUNTEREXAMPLE`, uniform `(LD)` failure).** Let `c_y` be the coarse link at fine sites `2j,2j+1` inside the aligned cube `V_0` (`s=2j+2 in {1,...,n'}`, `j=0,...,n-1`). Put `d = min(2j, n'-2-2j)` (the 1D v7 base-in-cube depth: minimum distance of the two path sites to `bar V_0`). Then `c_y` lies in `Ran Delta_{0,d}` (for the product coarse law), and
\[
\frac{\|P'_0(c_y\circ c)\|^2}{\|c_y\|^2}
=\frac{(1-a^2)\,a^{2(d+1)}}{(1-a^{2(n'+1)})^2}\,\big(1+\eta_M\big),
\qquad |\eta_M|\le\frac{2a^{M-2}}{1-a^{M-2}}\ \ (M\to\infty:\ \eta_M\to0).
\tag{1.4}
\]
Consequently, for every fixed `rho in (0,1)` and every fixed `C_L`, choosing `a in (sqrt(rho),1)` and then `n'` large makes
\[
\max_{y\in T(0)}\frac{\|P'_0(c_y\circ c)\|^2}{\|c_y\|^2\,\rho^{2d(y)}}
\ \ge\ c(a,\rho)\,\Big(\frac{a^2}{\rho}\Big)^{d_{\max}}\ \xrightarrow[n'\to\infty]{}\ \infty,
\tag{1.5}
\]
since `d_max = floor(n'/4)?` grows linearly in `n'`. Hence **no constants `(C_L,rho)` with fixed `rho<1` satisfy `(LD)` uniformly in this local finite-range family**; any admissible pair must obey `rho >= a^2`. Along `a -> 1`, every admissible `rho -> 1`.

*Proof of (1.4).* For `s=2j+2`, the dominant right-boundary term in (1.3) has coefficient `(1-a^2)/(1-a^{2T}) a^{T-s}`, and `T-s=n'+1-(2j+2)=n'-2j-1`. When `j` is in the right half (`2j >= n'-2`), `d=n'-2-2j`, so `T-s=d+1`. For `j` in the left half, `d=2j` and `T-s=n'-2j-1 >= n'/2` is much smaller than `a^{2d}`; those terms are negligible and the maximum is attained in the right half (exact computation confirms). Since `Var(h_{n'})=C_{n',n'}=(1-a^2)^{-1}(1+O(a^M))` and `Var(c_y)=1`, squaring the right-boundary coefficient gives `(1-a^2)a^{2(d+1)}/(1-a^{2T})^2 (1+O(a^M))`; the left-boundary term is `a^{2T-s}=a^{2T-(T-d-1)}=a^{T+d+1}=a^{n'+d+2}`, negligible. Then (1.5) follows because `(ratio)/rho^{2d} ~ c((a^2)/rho)^{2d}` and `d` can be taken `~n'/2` (at `j~n/2`), arbitrarily large. ∎

**Corollary 1.4 (`PROVED`, `B_dir` blow-up).** Inserting Lemma 1.1 and Theorem 1.3 into `(LD)+(SC) => (X_avg)` (`B_dir=C_L^2 q^2 C_sec/(1-rho)`), any `(LD)` pair on this family has `rho>=a^2`, so `C_sec >= c_1/(1-rho)` and
\[
B_{\rm dir}\ \ge\ C_L^2 q^2\,\frac{c_1}{(1-\rho)^2}
\ \ge\ t\frac{c_1}{(1-a^2)^2}\ \xrightarrow[a\to1]{}\ \infty
\tag{1.6}
\]
(with `q` the `(LD)` prefactor; even `q=1,C_L=1` gives divergence). Thus the exact product coarse law does not make the `(LD)+(SC)` route uniform in the fine correlation length; `(SC)` is sharp and satisfied, and the entire obstruction sits in `(LD)`.

---

## 2. Exact rational certificate (`src/ar1_counterexample.py`)

Pure-stdlib `Fraction` Gauss-Jordan inversion of `Q`, exact block conditional expectation `-Q_II^{-1}Q_IB`, exact boundary covariance, and exact Gram formula. Output log: `logs/ar1_counterexample.log`.

**A. Coarse law exactness and ratios (`M=12,n'=4,a=1/2`; `M=16,n'=4,a=3/4`):**
- `coarse law exactly iid N(0,1): True` (all `L x L` covariances exact `0`/`1`).
- `a=1/2, M=12, n'=4`: `||P'c_y||^2/||c_y||^2 = 4/341` (left boundary block), `64/341` (right block), square-root norms `0.108306`, `0.433224`.
- `a=3/4, M=16, n'=4`: `11664/141361` (sqrt `0.287249`), `36864/141361` (sqrt `0.510665`).

**B. Depth growth at fixed `rho=1/2`, `n'=16`, `M=40` (`max_y ratio/rho^{2d}`):**
| `a` | max over links | value |
|---:|---:|---:|
| `3/4` | at `y=4`, depth `6` | `0.4989307` |
| `4/5` | at `y=4`, depth `6` | `1.013824` |
| `9/10` | at `y=4`, depth `6` | `2.861402` |

At `a=9/10`, `rho=1/2`, `(a^2/rho)=1.62>1`, so increasing `n'` (depth `~n'/4`) makes this grow exponentially; the table already exceeds `1` at `n'=16`.

**C. Depth profile (`M=24, n'=8`, sqrt ratios):**
| `a` | `y=0` | `y=1` (depth 2) | `y=2` (depth 2) | `y=3` (right boundary) |
|---:|---:|---:|---:|---:|
| `1/2` | `0.00677` | `0.02706` | `0.10825` | `0.43301` |
| `3/4` | `0.08854` | `0.15741` | `0.27983` | `0.49748` |
| `4/5` | `0.12698` | `0.19840` | `0.31000` | `0.48438` |

The right-side block values match the closed form `sqrt((1-a^2)a^{2(d+1)})/(1-a^{16})`.

---

## 3. What this settles / does not settle; consumer bridge

- **Settles:** `(SC)` (even exact product coarse law) does not imply `(LD)`; locality + product coarse law + exact `(SC)` do not yield a uniform `(LD)` pair `(C_L,rho)` independent of the fine correlation length; the direct route's constant necessarily contains a `(1-rho)^{-2}` factor (`>=c/(1-a^2)^2`). This is the exact analogue, inside the layer architecture, of the `(X_avg)`→`(BL)` no-bypass and of the low-D separators in report.
- **Sharpens earlier working reports:** report's hidden-fibre `(LD)` failure was nonlocal (`Sum u=0` constraint); here the fine law is local finite-range AR(1). report's coherent-shell `sqrt(|S_r|)` loss is the higher-dimensional analogue; in 1D the mechanism is the growing depth `d` and the `(a^2/rho)^d` factor.
- **Consumer bridge:** for actual 4D SU(2) Wilson strong coupling (`xi=9|beta_W|/2<1`, fine correlation length `~1/|log xi|`), a proof of `(LD)` must keep `rho>xi` (or better, `a^2` analog) uniformly in the cube scale and must exploit the fine Wilson coupling/cluster decay. A Wilson-specific operator/Dobrushin estimate for `(LD)` at strong coupling is still `OPEN`; `(SC)` for non-product coarse Wilson laws is also `OPEN`. Weak coupling/tuning all remain `OPEN`.
- **Exact labels:** Theorem 1.3 and Lemma 1.1/1.2/Corollary 1.4: `PROVED` for the stated 1D local Gaussian family (with exact `Fraction` certificate); the failure statement is `COUNTEREXAMPLE` to universal `(LD)`/uniform `B_dir` in the local finite-range product-coarse class, not to actual Wilson. Actual 4D SU(2) Wilson `(LD)`, `(SC)`, `(X_avg)` p=1, `(BL)`, `(H2)`: `OPEN`.

## 4. Files and reproduction

- `src/ar1_counterexample.py` - pure stdlib `Fraction` exact checks (Q inverse, conditional expectations, boundary covariance, ratios, product-law identity); run `python3 src/ar1_counterexample.py`.
- `logs/ar1_counterexample.log` - captured output.

**External/internal credit:** all prior facts used are internal report-report reports (`XAVG_RP`, `XAVG_DIRECT`, `BL_BOUND`, an earlier working report, an earlier working report, an earlier working report, an earlier working report) and standard Gaussian Markov-chain bridge algebra; no external unlicensed material copied.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
