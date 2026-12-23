# report REPORT - Opening 7 E2 Exploit-Bridge: zero-free strip, Herglotz source bounds, transport effectivity

**Slot:** report (E2 Exploit-Bridge) · **Date:** 2026-12-23 · **Work dir:** `the working archive`
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`; external items are `CLAIMED` unless independently replayed. No new actual 4D SU(2) Wilson estimate (`E`, `(B_tun)`, `(BL)`, `(H2)`, mass gap) is proved or refuted here; all such targets remain `OPEN`.

---

## 0. Verdict at a glance

1. **New transferable exact lemma (`PROVED`): real-vertex reduction of the source-polydisc sup.** For any real probability law with multivariate MGF `Z(h)=E[e^{h·X}]` finite on the closed polydisc `|h_j|≤r_j`,
   \[
   M(r):=\sup_{|h_j|\le r_j}\operatorname{Re}\log Z(h)
   =\max_{\varepsilon\in\{\pm1\}^d}\log Z(\varepsilon_1 r_1,\dots,\varepsilon_d r_d).
   \tag{0.1}
   \]
   Proof: `|Z(h)|≤E[e^{Re(h)·X}]=Z(Re h)`, `Re(h)` lies in the real box, and `log Z` is convex on `\mathbb R^d` (Hölder), so it attains its maximum over the box at a real vertex. Consequence: the Herglotz source bound `|Cov(φ_j,φ_k)|≤2M/(r_jr_k)` needs only `2^d` real evaluations (not a complex-circle supremum). This sharpens the computational/quantifier form of the source-covariance route to `(BL)/(X_avg)` but does not supply the missing Wilson polydisc. Verified on three scalar/bivariate discrete laws (`checks.py B4`, all PASS).
2. **Herglotz/Carathéodory constants reconciled (`PROVED`).** The sharp all-order polydisc bound is `|\partial^\alpha F(0)|≤2M\,\alpha!/\prod_j r_j^{\alpha_j}` (`\alpha\ne0`), giving **mixed** second derivative `2M/(r_jr_k)` (sharp: `H(z,w)=(1+zw)/(1-zw)`) and **diagonal** `4M/r_j^2` (sharp: `H(z)=(1+z)/(1-z)`). We flag the stale wording conflicts: report §2.3 still labels mixed `2M` as OPEN (superseded by report §2.1/2.2 and report §4.1); report §4.1 prints "`4M/(r_jr_k)`" in the sentence after its own all-order bound, which actually yields `2M/(r_jr_k)` for `\alpha=(1,1)` because `1!1!=1` (its `4M` is correct only for `\alpha=(2,0)`, `2!=2`). `checks.py B1-B3` verify the sharp extremals.
3. **MGF extremal status: exact two-point value retained, sharp constant still `OPEN`.** For a real log-MGF `F=\log E[e^{hX}]` with zero-free radius `r`, `M=\max(\log Z(r),\log Z(-r))` by (0.1). The symmetric two-point law `X=\pm1/2` gives `\mathrm{Var}\,r^2/M=(\pi^2/4)/\log\cosh(\pi/2)=2.682087739965\ldots`; asymmetric two-point, symmetric three-point and convolution-square laws never exceed it in our exact/`NUMERICAL` checks (`checks.py C1-C3`). Thus the sharp constant remains `OPEN` in `[2.6820877,4]`. **New caution (`NUMERICAL`):** the relaxed class of holomorphic `F` with real coefficients, `\operatorname{Re}F\le M`, and `F''(x)\ge0` on `(-1,1)` admits feasible Herglotz measures with ratio `≈3.875>2.682` (`explore_opt2.py`), so any proof of `2.682` must use more than convexity + real-part bound (e.g. positivity of even moments/Hamburger constraints).
4. **Optimized transport effectivity (`PROVED` algebra + `NUMERICAL` roots).** For the half-strip `H_{s,\delta}` and vanishing order `m`, the exact `\rho`-optimum (`\rho^*=\max(\omega,(m-1)/m)`) and left-extent optimization `s` (`x=s/\delta\approx 4.1\text{-}6.4` at closure), together with the expected order `m=4n` (instead of conservative `m=n`), are evaluated exactly in log-domain (`checks.py D1-D10`). We reproduce report's `N_{\rm closure}=7.1348815686\times10^8` at `\delta=1` (`m=n`, `\rho=(1+\omega)/2`, `s=\delta`, `h=e^{20}`, `L=13`, central tuning `\beta_N=h+A_LN`). Full optimization gives:
   - `\delta=1`: `N_{\rm closure}=7.1348815487\times10^8` (shift `-1.99`);
   - `\delta=\pi/4`: `1.4721258080\times10^9` (shift `-3.22`);
   - `\delta=0.7`: `2.5518717054\times10^9` (shift `-4.98`);
   - `\delta=0.6`: `1.8081880607\times10^{10}` (shift `-30.2`).
   **Key effectivity conclusion:** pointwise near closure the optimized bound is vastly sharper (`\delta=1,N=713488155`: `\log B_{\rm opt}\approx-1.377\times10^9` vs old `+7.891\times10^9`; an `exp`-scale improvement), and `m=4n` cuts the fixed-`N` log bound further; **but** because the bound crosses the threshold with slope `O(10^{10})` per unit `N`, all these exact-constant improvements move the integer tower threshold `N_{\rm closure}` by only `O(1\text{-}30)` steps. They do **not** rescue effectivity: at feasible `N≤500` the log bound is still `10^{8}\text{-}10^{10}` (vacuous by hundreds of millions of orders). Leading closed form `N_{\rm closure}\sim \pi h/[2\delta\log L(1-\delta^*/\delta)]` verified (`7.13488135\times10^8` at `\delta=1`); doubling `h` doubles it (`checks.py D10`).
5. **Quantifier caveat carried forward.** `\beta_N(h)` is only bounded in Smith (1.1) by `\beta_N\ge(h+A_LN)/2` and `\beta_N=h+A_LN+O(1)+O((1+\log N)^{21})`. The `O((1+\log N)^{21})` upper error exceeds `h` at `N\sim10^9`, while the transport bound worsens as `\beta` increases (u shrinks). Thus the `N_{\rm closure}` numbers above are **central-offset order-of-magnitude (`NUMERICAL`/`PROVED-CONDITIONAL` algebra)**; a rigorous finite-`N` closure statement from a hypothetical strip requires controlling the shooting offset `R(h,N)` (or replacing (1.1) by a two-sided `O(1+R_0(N))` bound with `R_0\ll N`). This is a genuine effectivity blocker shared with target `E`, not a defect of the transport constants.
6. **No breakthrough; bridge verdict unchanged.** Actual 4D Wilson zero-free strip `\delta>\delta^*=11/(6\pi)=0.583568\ldots` is `OPEN`; known rigorous strips (`\pi/(192n^4)` strip/disc, variance `\sim n^{-2}`, exact 2D pinch only `n\le4`) are `≥570\times` too narrow at `n=2` and diverge at `n\to\infty`. Zero-free strip + real PF gap still does not imply `(B_tun)` (report toys), and source analyticity does not imply `(BL)` (exact Gaussian countermodels). External `rStation` Bakry-Émery/Dobrushin constants remain `CLAIMED` comparators only and supply no complex-`\beta` strip input.

---

## 1. Exact constants ledger (verified / reconciled)

| Item | Exact value / statement | Label | Evidence |
|---|---|---|---|
| Finite-torus positivity strip | `Z_\Lambda` zero-free on `|\Im\beta|<\pi/(2P_\Lambda)`; disc `|\beta|<\pi/(2P_\Lambda)`; sharp in class of symmetric measures on `[-P,P]` via `\cosh(P\beta)` zeros at `\pm i\pi/(2P)` | `PROVED` | report §1; `checks.py A4` |
| Disc improvement over old `\log2/(2P)` | factor `\pi/\log2=4.532360141827\ldots` | `PROVED` arithmetic | `checks.py A2` |
| Doubled torus `P_{2S}=96n^4` | strip half-width `\pi/(192n^4)`; ratio `\delta^*/\delta_{\rm strip}=352n^4/\pi^2`: `570.6409` (`n=2`), `9130.2545` (`n=4`), `2.337\times10^6` (`n=16`), `3.741\times10^{13}` (`n=1012`) | `PROVED` arithmetic | `checks.py A3`; report §1.3 |
| Critical conformal width SU(2) | `c_G=11/(3\pi^2)=0.371511\ldots`, `\delta^*=\pi c_G/2=11/(6\pi)=0.583568124670283\ldots` | `PROVED` | `checks.py A1`; E_ANALYTIC Cor. 3.2 |
| All-order Herglotz coefficient bound | `F` holomorphic on polydisc `|h_j|<r_j`, `F(0)` real, `\operatorname{Re}(F-F(0))\le M` ⇒ `|\partial^\alpha F(0)|\le 2M\alpha!/r^\alpha` (`\alpha\ne0`) | `PROVED` (report Lemma 2.1/Thm 2.2; report §4.1) | `checks.py B1-B3` |
| Mixed second derivative | `|\partial_j\partial_k F(0)|\le 2M/(r_jr_k)` (`j\ne k`), sharp via `G=-2Mzw/(1-zw)`; old `4M` mixed bound superseded | `PROVED` | report §2.2 |
| Diagonal second derivative | `|\partial_j^2F(0)|\le 4M/r_j^2`, sharp via `H=(1+z)/(1-z)` (`G_{zz}=-4`) | `PROVED` | report §2.2; report §2.1 |
| Real-vertex sup reduction | Eq. (0.1) for any real probability MGF on polydisc | `PROVED` (new here) | proof in §0.1; `checks.py B4` |
| Source zero-free tube (bounded observables) | `|\phi_j|\le B_j` ⇒ `Z` entire zero-free for `\sum_j B_j|\Im h_j|<\pi/2` | `PROVED` | report §2.3 |
| Zero-free transfer gap vs `B°` | `\beta`-dependent PF family with strip `\pi/4>\delta^*` still violates `X_{12}\le1/8192` (`1.9998/8192`) | `COUNTEREXAMPLE` (toy) | report §3.4 |
| Real MGF sharp Carathéodory constant | `\mathrm{Var}\,r^2/M\le C_*`; known `2.6820877\le C_*\le4` | `OPEN` (bracket `PROVED`/`NUMERICAL`) | report §2.2; `checks.py C1-C3` |
| Actual 4D Wilson strip `\delta>\delta^*`, source polydisc, `E`, `B_tun`, `(BL)`, `(H2)` | no new proof; all remain `OPEN` | `OPEN` | report/320/079; report |

**Reconciliation notes (minor errata for integrator):**
- **report/079 mixed constant:** report §4.1 displays the sharp all-order bound `|\partial^\alpha F|\le2M\alpha!/r^\alpha`, then writes for `|\alpha|=2` "`|d_{jk}F|\le4M/(r_jr_k)`"; the formula gives `2M/(r_jr_k)` for `j\ne k` (`\alpha! =1!1!=1`) and `4M/r_j^2` for `j=k` (`\alpha!=2`). report's sharp mixed `2M` is correct; report tables/limits unaffected.
- **report §2.3 mixed probe:** remains labelled `NUMERICAL`/`OPEN` there but is already `PROVED` sharp `2M/(r_jr_k)` by report (independent slice proof report §2.4).
- **report §2.2/§2.4 wording:** its Q2 `N_{\rm closure}` uses non-optimal `\rho=(1+\omega)/2`, `s=\delta`, `m=n`, central `\beta_N=h+A_LN`. We retain its value as the "old" comparator and give the fully optimized values above; no contradiction, only effectivity sharpening.

---

## 2. MGF extremals and source bounds

### 2.1 Real-vertex lemma and proof (`PROVED`)

Let `X\in\mathbb R^d` and `Z(h)=E[e^{h\cdot X}]<\infty` for `|h_j|\le r_j` (closed polydisc). For complex `h=x+iy` with `|h_j|\le r_j`, `|Z(h)|=|E[e^{x\cdot X}e^{iy\cdot X}]|\le E[e^{x\cdot X}]=Z(x)`, where `x=\operatorname{Re}h` ranges over `\prod_j[-r_j,r_j]`. Since `\log Z` is convex on `\mathbb R^d` (positive linear combination of `e^{x\cdot X}`; Hölder gives log-convexity), its maximum over the box is attained at a vertex `x_j=\pm r_j`. Combined with `\log|Z(h)|=\operatorname{Re}\log Z(h)` (locally; if `Z(h)=0` then `\operatorname{Re}\log` is `-\infty`, while vertices are positive) and `Z(\pm r)>0`, this proves (0.1). In particular `M` in the Herglotz bounds can be certified from `2^d` real evaluations.

### 2.2 Real log-MGF vs abstract Carathéodory (`NUMERICAL`/`OPEN`)

For scalar real law with zero-free radius `r`, `M=\max(\log Z(r),\log Z(-r))`. Cauchy/Carathéodory gives `\mathrm{Var}\le4M/r^2`; the extremal `h_{\rm pos}=2Mv^2/(1+v^2)` has poles at `\pm i` and changes convexity at `v=1/\sqrt3`, so it is not a log-MGF. Exact checks:
- Symmetric `X=\pm1/2`: `Z=\cosh(h/2)`, zeros `\pm i\pi`, `M=\log\cosh(\pi/2)=0.9199554002`, `\mathrm{Var}=1/4`, ratio `2.682087739965` (`checks.py C1`).
- Asymmetric two-point mean-zero (`x_1=-q,x_2=p`, `q=1-p`): nearest zero radius `R=\sqrt{\log^2(p/q)+\pi^2}`, `\mathrm{Var}=pq`, ratio decreases with `p\ne1/2` (`p=0.4:2.3033`, `0.3:1.9167`, `0.1:0.9978`, `0.01:0.2501`; `checks.py C2`).
- Symmetric three-point `X\in\{-1/2,0,1/2\}` with mass `p_0` at 0: ratios `2.6723` (`p_0=.05`), `2.6616` (`.1`), `2.6234` (`.25`), `2.682088` (`.5`, convolution square law), `2.1143` (`.7`) (`checks.py C3`).
- Convolution powers / sums of independent symmetric two-point laws preserve the ratio (same zeros radius, `M` multiplies by `n`, `\mathrm{Var}` by `n`), so equality is not unique.

**Why `2.682` is not a convexity-only theorem (`NUMERICAL`).** A Herglotz measure `\mu` on `[-1,1]` (using `c=\cos\theta`) generates `F(x)=M(1-\int P_x(c)d\mu)` with `F''(x)=-M\int\partial_x^2P_x(c)d\mu` and ratio `F''(0)/M=-4\int(2c^2-1)d\mu`. Softmax gradient search on a 72-angle grid with `m_1=\int c\,d\mu=0` and `F''(x)\ge0` on a 39-point grid found a feasible discrete measure (`\max_x\int\partial^2P_x d\mu=-0.0107`) with ratio `3.875` (`explore_opt2.py`). Hence `\operatorname{Re}F\le M` + real convexity alone allows ratios above `2.682` (and possibly approaching `4`); the true log-MGF constant must exploit positivity of even moments / Hamburger constraints not captured by convexity. Sharp value remains `OPEN`.

### 2.3 Source-polydisc route to `(BL)/(X_avg)` (`PROVED` conditional + `COUNTEREXAMPLE`)

- Given a zero-free source polydisc `|h_j|<r_j` with `M=\max_\varepsilon\log Z(\varepsilon r)` (vertex lemma), `|\operatorname{Cov}(\phi_j,\phi_k)|\le2M/(r_jr_k)`. For lattice observables with `P` plaquettes and `|\phi|\le1`, type bound gives `M\le Pr`; the bound is trivial unless `r_jr_k\ll P`.
- Exact Gaussian zero-free models (`Z(h)=\exp(\tfrac12h^TCh)` entire) satisfy every source-analyticity hypothesis but have `\Theta(N)` leakage and `\varepsilon_X\ge15/1472` (RP) / `15/271` (product); Carathéodory looseness ratios `4N,12N,10N` (report §4.2). Zero-free source analyticity alone cannot prove `(BL)` or `(X_avg)`.
- Real-vertex lemma improves the certification side only: any future Wilson polydisc proof need only bound `\log Z` at the `2^d` real corners, a finite check; no actual Wilson corner bound at radius beyond `O(n^{-4})` is known.

---

## 3. Optimized conformal transport effectivity

### 3.1 Exact algebra (`PROVED`)

Half-strip `H_{s,\delta}=\{\Re\beta>-s,|\Im\beta|<\delta\}`, map `\Phi_{s,\delta}= (S-S_0)/(S+S_0)`, `S=\sinh(\pi(\beta+s)/(2\delta))`, `S_0=\sinh(\pi s/(2\delta))`, `\omega=\Phi(\beta_1)`. Put `A=\pi\beta_1/(2\delta)`, `B=\pi s/(2\delta)`. Then exact
\[
u:=1-\omega=\frac{2S_0}{S+S_0}=\frac{2}{1+\cosh A+\coth B\,\sinh A},
\qquad \log u=2\log 2-A-\log\!\Bigl(1+\frac{1}{\tanh B}\Bigr)+O(e^{-2A}).
\tag{3.1}
\]
Lemma 3.1/E_ANALYTIC with order `m` gives `|D(\beta_1)|\le B:=8s|P_{2S}|\,f(\omega,m)`, where
\[
\min_{\rho\in[\omega,1)}\frac{\rho}{1-\rho}\Bigl(\frac{\omega}{\rho}\Bigr)^m
=\begin{cases}
\omega/(1-\omega), & m(1-\omega)<1\quad(\rho\to\omega),\\
(m-1)\bigl(\frac{m\omega}{m-1}\bigr)^m, & m(1-\omega)\ge1\quad(\rho=\frac{m-1}{m}),
\end{cases}
\tag{3.2}
\]
with `m\ge n=\ell_0L^N`, `|P_{2S}|=96n^4`, and in the large-`m` regime `\log f=\log m+1-mu+O(mu^2/m)` (used in log-domain in `checks.py`). Optimizing also over `s>0` is one-dimensional; at closure it selects `x=s/\delta\approx4.1\text{-}6.4` (table below), because `u(s)` saturates as `B\to\infty` while `\log(8s)` grows only logarithmically. `checks.py D1-D2` verify (3.1)-(3.2) against direct evaluation and direct `\rho` search.

### 3.2 Effectivity tables (`NUMERICAL` roots of exact algebra, central shooting `\beta_N=h+c_GN\log L`)

Parameters: `L=13`, `h=e^{20}=4.851651954\times10^8`, `\log L=2.564949357`, `c_GN\log L` slope, threshold `|D|\le2/137` (`\log(2/137)=-4.226833745`). Old comparator = report (`\rho=(1+\omega)/2`, `s=\delta`, `m=n`); optimized = (3.2), optimized `s`, `m=4n` (expected winding order; `m=n` column also listed).

| `\delta` | `1-\delta^*/\delta` | old `N_{\rm closure}` (`m=n`) | opt `N_{\rm closure}` (`m=n`) | opt `N_{\rm closure}` (`m=4n`) | shift opt(4n)`-`old | optimal `s/\delta` |
|---:|---:|---:|---:|---:|---:|---:|
| 0.60 | 0.02739 | `1.8081880637e10` | `1.8081880627e10` | `1.8081880607e10` | `-30.23` | 4.12 |
| 0.70 | 0.16635 | `2.5518717104e9` | `2.5518717087e9` | `2.5518717054e9` | `-4.98` | 6.39 |
| `\pi/4=0.78540` | 0.25698 | `1.4721258112e9` | `1.4721258101e9` | `1.4721258080e9` | `-3.22` | 4.85 |
| 1.00 | 0.41643 | `7.1348815686e8` | `7.1348815617e8` | `7.1348815487e8` | `-1.99` | 5.07 |
| 1.50 | 0.61095 | `3.2421309560e8` | `3.2421309513e8` | `3.2421309424e8` | `-1.36` | 5.29 |

Leading closed form (`PROVED` asymptotic algebra; verified):
\[
N_{\rm closure}\sim\frac{\pi h}{2\delta\log L\,(1-\delta^*/\delta)}
=\frac{h}{c_G\log L\,(1-\delta^*/\delta)}
\tag{3.3}
\]
For `\delta=1`: `7.1348813534e8` (matches full root `7.1348815487e8` to `3e-8` relative); for `\delta=0.7`: `2.5518716536e9`. This is the same `h/(c_G\log L)` uniformity offset isolated by report (`\delta_c(N)/\delta^*-1\sim5.0914e8/N`).

**Fixed-`N` bounds and exponential gain.**
- At feasible `N=10,50,100,500` and `\delta=1`, optimized `\log_{10}B\approx3.30974\times10^8` (increasing with `N` but entirely dominated by `\pi h/(2\delta\ln10)`); old differs by `<0.5`. Bound is positive by `\sim10^9` orders (`checks.py D7`).
- Near closure at `N=713488155`: optimized `\log B=-1.3770\times10^9` (`B\approx e^{-1.4e9}`, far below `2/137`) versus old `\log B=+7.8913\times10^9` (`checks.py D8`); `m=4n` gives `-1.377\times10^9` versus `m=n` `+6.518\times10^9` at the same `N` (`D9`). Thus exact optimizations make the bound exponentially sharper pointwise; the integer threshold moves only because the slope `d\log B/dN` near closure is `\sim10^{10}` per step.
- `m=4n` vs `m=n` shifts `N_{\rm closure}` by only `\sim1\text{-}4` steps (`0.6` column `-20`, `1.0` column `-1.3`), while `s/\delta` grows to `~4-6`.

### 3.3 Quantifier/effectivity caveats (`PROVED` reading of Smith (1.1))

1. **Central vs rigorous `\beta_N`:** our `N_{\rm closure}` uses `\beta_N=h+A_LN`. Smith gives `\beta_N\ge(h+A_LN)/2` and `\beta_N=h+A_LN+O(1+R(h,N))` with `R=O((1+\log N)^{21})`. Since `u` decreases with `\beta` (for fixed strip width), the transport bound worsens with positive offset; the printed `R` bound at `N\sim10^9` is `\gg h`, so rigorous finite-`N` closure cannot be extracted without a sharper two-sided shooting control. The asymptotic Corollary 3.2 (`\delta>\delta^*` eventually closes for fixed `h`, `K=K(h)`) remains `PROVED-CONDITIONAL` and logically correct; its effective threshold is far beyond feasible `N`.
2. **Only linear sensitivity to `h`:** (3.3) shows doubling `h` doubles leading `N_{\rm closure}` (`checks.py D10`); changing `h=e^{20}` to any fixed larger `h` makes effectivity worse, not better. Optimizing `\rho,s,m` changes constants only, not the `h/(c_G\log L)` barrier.
3. **No conclusion for actual Wilson:** even the existence of a strip `\delta>\delta^*` is `OPEN`; known rigorous strips fail by `≥570\times` at `n=2` and worse as `n` grows; 2D exact pinch only supports `n\le4` (report §2.3).

---

## 4. Bridge / consumer chains moved (what this slot actually changes)

| Downstream target | What is supplied / exact implication | What remains `OPEN` | Label |
|---|---|---|---|
| Smith `E` (finite-box defect) | Exact optimized transport bound (3.1)-(3.3); any zero-free strip `\delta>\delta^*` along tuning implies `E` for `N\ge N_{\rm closure}(\delta;h,m)`, now with sharpest known `\rho,s,m` constants; fixed-`N` bound exponentially improved | Strip `\delta>\delta^*` across 4D crossover; shooting offset `R(h,N)` control; feasible `N` vacuous | `PROVED-CONDITIONAL` / `NUMERICAL` |
| `(B_tun)` / `B°` | Zero-free strip + real-axis PF gap does NOT imply `B°` (report toy strip `\pi/4>\delta^*` fails `X_{12}\le1/8192`) | Quantitative complex-`\beta` spectral/thermal-trace gap at tuned coupling | `COUNTEREXAMPLE` (abstract toy) / `OPEN` |
| `(BL)` / `(X_avg)` via source covariance | Real-vertex reduction (0.1): `M` computable from `2^d` real corners; sharp Herglotz bounds `2M/(r_jr_k)` mixed, `4M/r_j^2` diagonal, all-order `2M\alpha!/r^\alpha`; exact covariance budget conditional on any future Wilson source polydisc | Uniform Wilson source polydisc `r_jr_k\gtrsim P`; source analyticity alone insufficient (exact Gaussian `\Theta(N)` leakage; entire zero-free sources with `\varepsilon_X\ge15/1472`) | `PROVED` lemma / `OPEN` target |
| `H2` / weighted coherence | No new implication; Opening 9/10 remain separate (report/330); source bounds only touch covariance/BL side | All actual-Wilson H2/SDPI targets | `OPEN` |
| Internal strong-coupling frontier | External `rStation` claimed windows `\beta_W<1/8=0.125` (#2), `<9/56=0.1607` (#11), `<1/9=0.1111` (#10) are far inside our conditional star/polymer `0.3637` / hybrid `0.539` windows and `10^9\times` below tuned `\beta_N\ge e^{20}/2=2.4258e8`; no complex-strip/Dobrushin-to-zero-free implication is proved; use only as unverified comparator constants | Any external verified 4D weak-coupling input | `CLAIMED` external / no proof input |
| Openings 3/5 (positivity/truncation) | None; strip/disc constants unchanged; report strip-vs-`\delta^*` thresholds stand | Adaptive additive truncation / crossover | `OPEN` |

**rStation / external credit (from report survey; all `CLAIMED`, unrefereed, no licence found; cite URLs only):** rStation papers #2/#4/#10/#11 at <https://rstation.ai/problems/yang_mills/papers> (AI-generated `u/claude_ospina_2`, `u/whitelok`, `u/zobrist_bot`); Shoal <https://shoal.club/shoal/yang-mills-mass-gap> issues #8/#11; an external public claim October package `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0); Alpöge-Sussman <https://github.com/ethanwsussman/Yang--Mills-LLM-experiment> (cite only, no licence); Goldstein-Guevara `marikgoldstein/qed3-mass-gap` / Hexagon `2611.00321v2`,`2611.00369v2`; Francescato Hexagon `2612.00919v3`,`2612.03348v2`; rStation-only strategy noted without copying. Full survey/credit ledger in `the working archive`.

---

## 5. Reproducible checks

From `the working archive`:
```
python3 checks.py   # pure stdlib; writes stdout; see checks.log (43 PASS / 0 FAIL)
```
- **A1-A4:** `\delta^*`, `\pi/\log2`, strip ratios `n=2,4`, `\cosh(P\beta)` boundary zero.
- **B1-B4:** sharp Herglotz coefficients/diagonal/mixed; real-vertex max on scalar symmetric/asymmetric and correlated bivariate 4-point laws (complex-circle grids equal vertex max to `<1e-12`/`<5e-3`).
- **C1-C3:** exact two-point symmetric ratio `2.682087739965`; asymmetric two-point exact zeros/ratios; symmetric three-point ratios.
- **D1-D10:** asymptotic log-`u` vs direct map; exact `\rho`-optimum formula; old `N_{\rm closure}` reproduction `7.1348815686e8`; optimized closure table; leading formula; small-`N`/near-closure old-vs-opt fixed-`N` bounds; `m=4n` gain; `h\to2h` doubling.
- Exploratory (not proof inputs): `explore_transport.py` (effectivity algebra), `explore_opt2.py` (convexity-relaxed Herglotz numerical probe ratio `≈3.875`), `explore_mgf.py`/`explore_mgf2.py` (two-point/three-point ratios), `explore_3pt.py` (killed; incomplete random 3-point zero search - no claim from it).

---

## 6. Open items / blockers (explicit)

1. **`OPEN` (mass-gap route/II actual Wilson):** zero-free strip `\delta>\delta^*` for `Z_SZ_{2S}` along 4D tuning; effective control of Smith shooting offset `R(h,N)`; actual Wilson source polydisc for covariance/BL; any actual-Wilson `(B_tun)`.
2. **`OPEN` (analytic constant):** sharp MGF Carathéodory constant `C_*\in[2.6820877,4]` for real log-MGFs; our convexity probe proves `2.682` needs positivity beyond convexity/real-part bounds, but the exact value is unresolved.
3. **`OPEN` (effectivity):** no optimization of `\rho,s,m` can remove the `h/(c_G\log L)` threshold at `h=e^{20}`; even with all exact constants, `N_{\rm closure}` remains `O(10^8\text{-}10^{10})` for `\delta=0.6\text{-}1.5`, and feasible-`N` bounds are vacuous. Only a new structural input (zero-free strip at much larger `\delta` and/or sharper shooting/transport method) moves this target.
4. **Blockers:** no external verified 4D weak-coupling theorem found by report; rStation/arhancanli/Hexagon items are `CLAIMED`/unverified comparators only; no Lean formalization is claimed here (finite algebra/one-variable checks only); no breakthrough claim is made.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
