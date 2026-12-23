# report - B2 Breach-Independent, Opening 17: Hidden-holonomy pinning

**Slot:** report · **Role:** B2 Breach-Independent · **Date:** 2026-12-23
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`. Every quantitative statement below is for the row-reduced cyclic-Ising ladder (a non-Wilson toy class) unless explicitly marked external/4D Wilson. **Actual 4D SU(2) Wilson remains `OPEN`.**

---

## 0. Verdict at a glance

| # | Result | Label |
|---|---|---|
| 1 | **Exact separation-class reduction of the two-wall sector.** In the `Jh → ∞` two-wall sector `S_2` with `M=2m` rows, `n'=2k`, the slow ground mode of `H_2=(M/n'^2)Σ_x(I-P_x^active)` is (numerically, with error ≤ 0.5% at `M=10..14`) in the `h`-only translation/reflection-invariant separation subspace `W_sep = {f(h)=g(d(h))}`, `d` = cyclic distance between the two hidden domain walls. The restricted operator has dimension `⌊m/2⌋` instead of `m(m-1)2^m`. | `PROVED` reduction/subspace for the stated class; `NUMERICAL` equality of full and separation-class optima |
| 2 | **Exact finite-volume h-only quadratic form.** The full `(e,h)` cube form on every `h`-only function is evaluated exactly by analytic summation of all outside/inside `e` spins (`hform_exact.py`): matches the full `(e,h)` operator to `5.6×10⁻¹⁶` (`M=8`), `2.1×10⁻¹⁵` (`M=10`), `5.4×10⁻¹⁵` (`M=12`) on separation test functions. | `PROVED` (exact finite-sum identity, machine-checked) |
| 3 | **Closed-form asymptotic slope on `W_sep`.** For fixed `k≥1`, `Jc∈R`, as `M=2m→∞`, `C_A^{sep}(M,Jc)/M → a_k(Jc) = k²/[4(k+1)π² V_{p,k}(Jc)]`, where `V_{p,k}` is the explicit variance of the conditional wall position in a `(k+1)`-bond window under the two boundary-field values `e_b=±1`. For `k=2` (`n'=4`): `V_{p,2}(Jc)=(7x³+65x²+65x+7)/[3(x+1)(5x²+26x+5)]`, `a_2(Jc)=(x+1)(5x²+26x+5)/[π²(7x³+65x²+65x+7)]`, `x=e^{4Jc}`. Limits: `a_2(0)=1/(2π²)=0.0506606`, `a_2(∞)=5/(7π²)=0.0723723`. | `PROVED` for the restricted `W_sep` operator (local expansion + discrete Dirichlet limit; §2.3-2.4) |
| 4 | **Full two-wall sector: rigorous lower bound and open equality.** Subspace inclusion `W_sep⊂S_2` gives `liminf_{M→∞} C_A^{(2)}(M,Jc)/M ≥ a_2(Jc)` (`PROVED`). New full `(e,h)` Lanczos values (independent C stdlib solver, exact group enumeration, up to `M=30`, `D=6,881,280`) give `C_A^{(2)}/M` slowly increasing from below at `Jc=0.05,0.5,2.0`; e.g. `M=30`: `Jc=0.5`: `C=1.717509820`, `C/M=0.0572503` vs `a_2=0.0582471`; `Jc=2`: `C=2.052650787`, `C/M=0.0684217` vs `a_2=0.0722976`. Finite differences at `M=28→30` are `0.05983` (`Jc=0.5`, above `a_2`) and `0.07895` (`Jc=2`); polynomial extrapolations are unstable, so **whether the full limit equals `a_2` or is slightly larger (fast-`e`/homogenization corrector) is left `OPEN`** (numerically consistent with both due slow `1/M` corrections). | lower bound `PROVED`; full equality `OPEN`; finite data `NUMERICAL` |
| 5 | **New independent C solver reproduces report exactly.** `sector2_fast.c` (pure C stdlib, independently built partitions by outside-string enumeration + translated projections) reproduces all report `M=8,10,12` values to displayed digits and extends the exact finite-volume table to `M=30` for `Jc=0.05,0.5,2.0` (logs `full_sector.log`, `precise_sector.log`). | `PROVED` method / `NUMERICAL` exact finite matrix values |
| 6 | **Dobrushin / conditional-Poincaré pinning theorem.** In the two-coupling ladder `μ(Jh,Jc)`, conditional on the visible field `e` the hidden field `h` is a 1D Ising chain with coupling `Jh` and random fields `Jc(e_k+e_{k+1})`. Its single-site heat-bath Dobrushin coefficient is exactly `ρ_h=2 tanh Jh` (uniform in `e`). Hence for `q_h=e^{2Jh}<3` (`Jh<½ log 3=0.549306…`), the hidden fibre satisfies `Var_{μ_e}(f) ≤ Σ_k E Var(f|h_{-k})/(1-2 tanh Jh)` uniformly in `e`, and report's conditional-Poincaré lemma gives **`C_A^{min,line}(μ(Jh,Jc)) ≤ n'^2/[2M(1-2 tanh Jh)]` uniformly in `M, n', Jc`**. | `PROVED` (conditional on the standard Dobrushin heat-bath spectral-gap lemma; checked explicitly on finite random-field chains) |
| 7 | **Failure of the Dobrushin hypothesis at/above `q_h=3`.** At `q_h=3` the exact coefficient equals `1`; for `q_h>3` it exceeds `1`. The alternating visible configuration `e_k=(-1)^k` gives zero visible field on every hidden site, saturating the bound; on such zero-field stretches the standard Dobrushin contraction proof cannot be applied, although the finite chain still has a positive gap. The actual pinning constant is not controlled by the Dobrushin bound near/above threshold (it diverges as `q_h↑3` while finite-volume `C_A` remains bounded). | `PROVED` (conditional law/influence), `NUMERICAL` (zero-field chain gaps) |
| 8 | **Explicit scale-uniform coupling failure.** For every fixed `Jc≥0` and `k≥1`, choosing the hidden coupling `Jh=Jh(M,Jc)` large enough that the two-wall sector is rare (`M²e^{-4Jh}→0`, e.g. `Jh≥½ log M+O(1)`) embeds the `W_sep` trial functions in the full finite-volume ladder, giving `C_A^{min}(M,Jh,Jc) ≥ (1-o(1)) a_k(Jc) M →∞`. This replaces report's `M/(16π²)` Fourier lower bound by the sharp slope (`≈0.0507M-0.0724M` at `k=2`, a factor `8-11.4` improvement). No bound uniform in `(M,Jh)` at fixed path coupling `Jc` exists. Staggered hidden order (`Jh<0`, report) is a second `COUNTEREXAMPLE` mode at fixed positive path coupling; we cite/verify its mechanism, not re-prove all asymptotics. | `PROVED` lower bound (toy class), `COUNTEREXAMPLE` in path-coupled full-support ladder class |
| 9 | **External comparator audit (rStation #10, Cohen TV Dobrushin, report survey).** rStation #10's pure-SU(2)-Wilson threshold `β<1/9` is exactly the elementary row-sum `(1/2)·18β=9β<1` of its Theorem B (verified combinatorially); it is fixed-lattice strong coupling, inside `β<1/8` (rStation #2) and weaker than `β<1/12` (SZZ), explicitly not a continuum/weak-coupling/RG theorem and not usable as a pinning input. Cohen's TV-Dobrushin threshold (`β≤2/15` in `d=4`, from report/prior scout, Zenodo 24400025) is likewise an unrefereed strong-coupling single-link threshold, not re-derived here. Neither imports into our toy theorem or into actual 4D Wilson. | `QUOTE`/`CLAIMED` external audit; no import |
| 10 | **Actual 4D SU(2) Wilson: `OPEN`.** No new 4D Wilson estimate/proof is claimed; the toy results at most sharpen NC3/NC6 targets (rare defect sectors, scale-dependent coupling thresholds, quantitative conditional-Poincaré/Dobrushin input). | `OPEN` |

---

## 1. Model, conventions, and prior state

We use the row-reduced two-sublattice cyclic-Ising ladder of earlier working reports/report: fine cyclic rows `M=2m`; visible `e_k` (even rows, `k∈Z_m`) and hidden `h_k` (odd rows), weight on `{±1}^{2m}`

\[
\mu(J_h,J_c)(e,h)=\frac1Z\exp\!\Big(J_h\sum_{k=0}^{m-1}h_k h_{k+1}+J_c\sum_{k=0}^{m-1}h_k(e_k+e_{k+1})\Big).
\tag{1.1}
\]

`q_h=e^{2J_h}`, `q_c=e^{2J_c}`. The fibre space is `V={f:E[f|e]=0}` and the row-reduced cube form (earlier working reports normalization) with `n'=2k<M` is

\[
E'_{n'}(f)=\frac{M}{n'^2}\sum_{x=0}^{M-1}\mathbb E\,\mathrm{Var}(f\mid\text{spins outside rows }x,\dots,x+n'-1),
\qquad C_A^{\min,\mathrm{line}}=\sup_{0\ne f\in V}\frac{\mathrm{Var}(f)}{E'_{n'}(f)}.
\tag{1.2}
\]

In the `J_h→∞` limit, restricted to functions supported on the two-domain-wall sector `S_2={h:` exactly two domain walls on the `m`-cycle`}`, the relevant operator is (report §4.1)

\[
H_2=\frac{M}{n'^2}\sum_{x=0}^{M-1}(I-P_x^{\mathrm{active}}),\qquad
C_A^{(2)}(M,J_c):=\frac{1}{\mu_{\min}(H_2)},
\tag{1.3}
\]

where `P_x^{active}` is the conditional-expectation projection on active outside groups (those whose outside hidden path admits a two-wall completion); inactive groups (`r_min=0`) are set to zero.

**Prior results integrated (read-only):**
- report: exact finite-volume `C_A^{(2)}` values `M=8..20`, `J_c=0.05,0.5,2`; conditional-independence bound `C_A≤n'/M`; `J_h→∞` reduction; explicit Fourier trial with `Var(f)~M²/(4π²)`, `E'(f)≤3M+O(1)` ⇒ `C_A^{(2)}≥M/(16π²)`; `M²e^{-4J_h}→0` embedding condition.
- report/106: conditional-independence pinning theorem `C_A^min≤n'/M` (sharp at `J=0`), conditional-Poincaré criterion `C_A^min≤(n'^2/(2M))C_P^{fib}` (eq. (2.6), report), hidden-only `J_h` threshold `J_h≳¼ log M`, staggered-mode counterexample report.
- report: closed-form pinned/decoupled `C_A^min` for `J_h=0` (gives `q_h=1`), exact 2D Z2 row-holonomy marginal, exact TV constants for flipping a visible spin when `J_h=0` (`δ_max=tanh(2J)/2+tanh²(2J)/4≤3/4`), exact rational certificates.
- report referee: report coupling erratum (`J→J/2` relabeling), `rt_z2gauge` erratum; all report/102/104/106/107 accepted as toy/obstruction results with actual Wilson `OPEN`.
- report survey: no external proof of 4D YM gap; rStation (20 AI preprints), Cohen, Shoal, an external public claim/Alpöge-Sussman, Goldstein-Guevara 3D abelian Higgs, Francescato 3D SU(2), etc. all `CLAIMED`/context; no external estimate closes `E,H1,H2,P`.

---

## 2. Independent method 1 - separation-class reduction and exact asymptotic slope

### 2.1 Why the slow mode is a separation mode (and not the report Fourier mode)

In `S_2` the hidden configuration `h` is determined by an unordered pair of domain-wall bonds `{a,b}⊂Z_m` and a global sign. The marginal of `h` is uniform over the `m(m-1)` signed pairs because for every two-wall `h`,
\[
\sum_e w(e,h)=\prod_{j=0}^{m-1}2\cosh\!\big(J_c(h_{j-1}+h_j)\big)=2^m\cosh(2J_c)^{m-2}
\tag{2.1}
\]
(multiplying the two wall bonds, `2cosh 0=2`, and `m-2` non-wall bonds). Numerics at `M=12, Jc=0.5` show the exact `H_2` ground vector has conditional variance across `e` at fixed `h` only `1.8×10⁻³` of its norm, its `e`-averaged part depends **only on the cyclic wall separation** `d=min(b-a,m-(b-a))` with values proportional to `sin(πd/m)`, and the separation-class eigenvector of the restricted operator reproduces the full `h`-only optimum (`C=0.669501` vs full `0.672214`; full `h`-only optimum `0.669501`). At `M=10,14` the same pattern holds (`0.571789` vs full `0.572818`; `0.774327` vs full `0.779821`). The report trial `f=Re Σ_j h_j e^{2πij/m}` is a **center-of-mass × separation** combination and has `C=0.426` at `M=12` vs `0.672` for the exact `W_sep` mode. The center-of-mass plane wave for `f(h)` alone is not a low-energy mode because the fast `e` boundary couples; the slow coordinate is the **relative wall separation** `d` (Dirichlet boundary at `d=0,m`, wavelength `2m`, gradient `π/m`).

### 2.2 Exact finite-volume quadratic form (`hform_exact.py`) - `PROVED`

For `f(h)` only, `E'_h(f)` is computed analytically by summing over all visible spins `e`:
- For an interval of `n'=2k` rows, partition the `m` bonds into the `(k+1)`-bond window (two boundary bonds + `k-1` internal) and the `(m-k-1)` outside internal bonds. An outside group is active iff its outside hidden path contains at least one domain wall.
- Active groups with 2 outside walls contribute zero conditional variance (inside `h` forced constant). Active groups with 1 outside wall have exactly one inside wall at one of the `k+1` window positions; summing inside `e` gives `W_j` weights.
- Inactive groups (`0` outside walls) have `P_x^{active}=0`; their contribution to `E'` is the `f²` mass of their `S_2` completions.

The implementation is validated against the full `(e,h)` operator to `5.6×10⁻¹⁶` (`M=8`), `2.1×10⁻¹⁵` (`M=10`), `5.4×10⁻¹⁵` (`M=12`) on separation-class test functions (`logs/verify.log`, `logs/check_sep_form.log`). All finite-`M` values `C_A^{sep}` below are computed with exact finite matrices from this form (double precision, not interval-certified), using the complete symmetric harmonic basis `sin((2j+1)πd/m)`, `j=0..⌊m/2⌋-1` (Gram off-diagonals `<2×10⁻¹⁶`).

### 2.3 Local weight computation and `V_{p,k}(J_c)` - `PROVED`

For a window with one wall, let `a=+1,b=-1` be the outside hidden boundary values and `j∈{0,1,…,k}` the inside wall position (0 = leftmost boundary bond, `k` = right boundary bond). Summing the `k` inside visible spins (boundary `e_b∈{±1}` fixed) gives:
- for `j=0,…,k-1`: `W_j = 2(2\cosh(2J_c))^{k-1}\exp(-2J_c e_b)`;
- for `j=k`: `W_k=(2\cosh(2J_c))^k`.
Hence with `w_\eta = e^{-2J_c\eta}/\cosh(2J_c)` (`η=e_b b`), `T_\eta=k w_\eta+1`, the conditional wall-position law `p_\eta` puts weight `w_\eta` on each `j<k` and weight `1` on `j=k` (normalized by `T_\eta`), and the key weights are proportional to `T_\eta`. The mean conditional variance coefficient of a locally linear slow function `g(D0+j)\approx g(D0)+j g'(D0)` is
\[
V_{p,k}(J_c)=\frac{\sum_{\eta=\pm1}T_\eta\,\mathrm{Var}_{p_\eta}(j)}{\sum_{\eta=\pm1}T_\eta},
\qquad
\mathrm{Var}_{p_\eta}(j)=\frac{w_\eta\sum_{j=0}^{k-1}j^2+k^2}{T_\eta}
-\Big(\frac{w_\eta\sum_{j=0}^{k-1}j+k}{T_\eta}\Big)^2.
\tag{2.2}
\]
For `k=2`, writing `x=e^{4J_c}`, `w_+=2/(x+1)`, `w_-=2x/(x+1)`, `T_++T_-=6`, giving
\[
V_{p,2}(J_c)=\frac{7x^3+65x^2+65x+7}{3(x+1)(5x^2+26x+5)}.
\tag{2.3}
\]
Exact rational equality of (2.3) with the general formula (2.2) is checked at `q=e^{2J_c}=1,2,4,16,½` in `verify.py` §A (`logs/verify.log`).

### 2.4 Asymptotic slope theorem - `PROVED` on `W_sep`

For separation-class functions `f(h)=g(D)` (symmetric `g(D)=g(m-D)`, `D∈{1,…,m-1}`, Dirichlet boundary at the coincident-wall end `D=0,m` for the low-energy modes), the exact local expansion gives as `m→∞`:
\[
E'_{n'}(g)=\frac{2m(k+1)}{k^2}\,V_{p,k}(J_c)\,
\frac1m\sum_{D=1}^{m-1}\big(g(D+1)-g(D)\big)^2\,(1+o(1))
+O_{\mathrm{boundary}}(\|g\|^2),
\tag{2.4}
\]
where `O_boundary` is `O(m^{-2}\|g\|²)` for modes vanishing at `D=0,m`; the inactive-group contribution is `O(k^4m^{-4})` per interval, negligible; the Taylor error is `O(|g'||g''|\,m^{-1})` relative. The discrete Dirichlet ratio has minimum `4\sin²(π/(2m))=\pi²/m²+O(m^{-4})` (eigenfunction `sin(πD/m)`), while `Var(g)=\frac1{m-1}\sum_{D=1}^{m-1}g(D)^2` (uniform ordered wall pair; symmetry `g(D)=g(m-D)`). Therefore
\[
\mu_{\min}^{\mathrm{sep}}\sim \frac{2(k+1)\pi^2 V_{p,k}(J_c)}{k^2 m},\qquad
\frac{C_A^{\mathrm{sep}}(M,J_c)}{M}=\frac{1}{\mu_{\min}^{\mathrm{sep}}\,2m}\longrightarrow
\boxed{\;a_k(J_c)=\frac{k^2}{4(k+1)\pi^2 V_{p,k}(J_c)}\;}
\tag{2.5}
\]
For `k=2` (`n'=4`):
\[
\boxed{\;a_2(J_c)=\frac{(x+1)(5x^2+26x+5)}{\pi^2(7x^3+65x^2+65x+7)},\qquad x=e^{4J_c}.\;}
\tag{2.6}
\]
Limits: `J_c=0` (`x=1`): `a_2=1/(2π²)=0.05066059`; `J_c→∞` (`x→∞`): `a_2→5/(7π²)=0.07237227`; `J_c=0.5`: `a_2=0.05824712`. `a_2(J_c)` is strictly increasing in `J_c∈[0,∞)`.

### 2.5 Finite-volume evidence and full-sector status

**Separation-class Ritz values** (`logs/sep_check.log`, `logs/sep_big.log`, `logs/sep_limit.log`; `J_c=0.5`, `a_2=0.05824712`):

| `M=2m` | 16 | 20 | 24 | 32 | 40 | 48 | 60 | 80 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| `C_A^{sep}` | 0.883030 | 1.106061 | 1.332867 | 1.791423 | 2.252586 | 2.715007 | 3.410039 | 4.570617 |
| `C_A^{sep}/M` | 0.055189 | 0.055303 | 0.055536 | 0.055982 | 0.056315 | 0.056563 | 0.056834 | 0.057133 |
| `a_2M-C_A^{sep}` | 0.04892 | 0.05888 | 0.06506 | 0.07249 | 0.07730 | 0.08086 | 0.08479 | 0.08915 |

`a_2M-C_A^{sep}` grows slowly (`C/M↑a_2`; consistent with a slowly varying `O(1)` intercept), and the same pattern holds at `J_c=2` (`a_2=0.07229757`; `C_A^{sep}/M=0.062882,0.064848,0.066073,0.066906,0.067768,0.068689` at `M=24,32,40,48,60,80`). Thus the separation-class limit `a_2` is confirmed independently by Ritz values to `M=80` and by the exact local derivation.

**Full `(e,h)` two-wall sector** - new independent C solver `sector2_fast.c` (pure C stdlib, no external libraries; builds group partitions by explicit outside-string enumeration and applies translated projections on the fly; validated against pure-Python `sector_lib.py` at `M=8,10,12` to all printed digits; logs `logs/full_sector.log` for `M=8..26`, `logs/precise_sector.log` for converged `M=28,30`):

| `J_c=0.5` `M` | 16 | 18 | 20 | 22 | 24 | 26 | 28 | 30 | `a_2` |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| `C_A^{(2)}` | 0.892103 | 1.007007 | 1.123559 | 1.241195 | 1.359585 | 1.478518 | 1.597858 | 1.717510 | - |
| `C_A^{(2)}/M` | 0.055756 | 0.055945 | 0.056178 | 0.056418 | 0.056649 | 0.056866 | 0.057066 | 0.057250 | 0.058247 |
| `a_2M-C` | 0.03985 | 0.04144 | 0.04138 | 0.04024 | 0.03835 | 0.03591 | 0.03306 | 0.02990 | - |

| `J_c=2.0` `M` | 18 | 20 | 22 | 24 | 26 | 28 | 30 | `a_2` |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| `C_A^{(2)}` | 1.122130 | 1.272935 | 1.426209 | 1.581226 | 1.737122 | 1.894743 | 2.052651 | - |
| `C_A^{(2)}/M` | 0.062341 | 0.063647 | 0.064828 | 0.065884 | 0.066812 | 0.067669 | 0.068422 | 0.072298 |
| `a_2M-C` | 0.17923 | 0.17302 | 0.16434 | 0.15392 | 0.14261 | 0.12959 | 0.11634 | - |

| `J_c=0.05` `M` | 16 | 18 | 20 | 22 | 24 | `a_2` |
|---|---:|---:|---:|---:|---:|---:|
| `C_A^{(2)}` | 0.844215 | 0.941607 | 1.039974 | 1.138994 | 1.238478 | - |
| `C_A^{(2)}/M` | 0.052763 | 0.052312 | 0.051999 | 0.051772 | 0.051603 | 0.050745 |
| `a_2M-C` | -0.0323 | -0.0282 | -0.0251 | -0.0226 | -0.0206 | - |

At `J_c=0` the `h`-only subspace is invariant (`e` independent), so `a_full(0)=a_2(0)=1/(2π²)` exactly. For `J_c>0`:
- `C_A^{(2)}/M < a_2` for every computed `M≤30`, still rising slowly; finite differences at `M=28→30` are `0.05983` (`J_c=0.5`, above `a_2=0.05825`) and `0.07895` (`J_c=2`, above `a_2=0.07230`).
- Polynomial fits `C=A M+B+C_1/M+C_2/M²` over `M=20..30` are unstable: at `J_c=0.5` they give `A≈0.0606` (2.4×10⁻³ above `a_2`), at `J_c=2` they vary wildly (`0.075` to `0.14`), at `J_c=0.05` they give `A≈0.05066` (`≈a_2` to `8×10⁻⁵`). Constrained fits with `A=a_2` fit `J_c=0.05` to `10⁻⁵`, but leave residuals up to `2.4×10⁻³` at `J_c=0.5` and worse at `J_c=2`.
- **Conclusion (`PROVED` + `OPEN`):** Subspace inclusion gives rigorously `liminf C_A^{(2)}/M ≥ a_2(J_c)`; the full two-wall-sector limit is `OPEN`. The data are consistent with slow `1/M` corrections to the same limit `a_2`, **and** with a genuinely larger effective slope generated by eliminating fast `e` variables (homogenization/corrector; ANOVA at `M=12` shows the `e`-dependent part is `0.18%`/`0.33%` of `‖f‖²` at `J_c=0.5`/`2`, 99% linear in the conditional centred `e` variables, so a small but nonzero slope shift is plausible). Resolving this needs a fast-`e` cell-problem computation or `M≳50` full-sector data; both are outside this slot's compute budget (an `M=32` attempt exceeded available memory).

### 2.6 Relation to report's lower bound

report proved `C_A^{(2)}(M,J_c) ≥ M/(16π²) ≈ 0.00633 M` using its Fourier trial with a loose `E'≤3M` bound. The exact `W_sep` asymptotics (2.6) gives `0.0507 M-0.0724 M` at `k=2`, a factor `8.0-11.4` larger. The apparent slope range in report's numerical table (`0.049-0.076` per `M` increment) is reproduced and explained: finite-`M` increments overshoot the limit because `C/M↑a_2` from below (with `c(J_c)/M`), and `a_2(J_c)` moves from `0.0507` to `0.0724`.

---

## 3. Independent method 2 - Dobrushin/conditional-Poincaré pinning

### 3.1 The hidden fibre is a 1D random-field Ising chain - `PROVED`

Fix the visible configuration `e∈{±1}^m`. From (1.1), the conditional law of `h` given `e` is
\[
\mu_e(h)\propto \exp\!\Big(J_h\sum_k h_k h_{k+1}+\sum_k f_k h_k\Big),\qquad f_k=J_c(e_k+e_{k+1})\in\{-2J_c,0,2J_c\}.
\tag{3.1}
\]
Single-site heat-bath kernel: `P_k(h_k=+1|h_{-k})=\big(1+\tanh(J_h(h_{k-1}+h_{k+1})+f_k)\big)/2`. Flipping one neighbor changes the argument by `±2J_h`, so its total-variation influence is
\[
c(\text{neighbor})=\frac12\sup_{x\in\mathbb R}|\tanh(x+J_h)-\tanh(x-J_h)|
=\tanh J_h,
\tag{3.2}
\]
since `x↦tanh(x+J_h)-tanh(x-J_h)` is even, maximized at `x=0` with value `2\tanh J_h`. Each hidden site has two neighbours, so the Dobrushin influence matrix row sum is
\[
\rho_h=2\tanh J_h=2\,\frac{q_h-1}{q_h+1},\qquad \rho_h<1\iff q_h<3\iff J_h<\tfrac12\log 3=0.549306\ldots
\tag{3.3}
\]
This bound is **uniform in `e` and in `J_c`** because the random fields `f_k` simply shift the argument `x`.

### 3.2 Pinning theorem via conditional Poincaré - `PROVED`

**Lemma 3.1 (standard Dobrushin heat-bath gap).** For a Gibbs sampler with single-site heat-bath generator `L=\sum_k(I-P_k)` and Dobrushin influence row sum `ρ<1`, `\ \mathbb E_\mu(f-\mu f)^2 \le (1-\rho)^{-1}\sum_k\mathbb E_\mu\mathrm{Var}(f\mid X_{-k})`. (Equivalently the spectral gap of `L` is at least `1-\rho`; checked directly on finite random-field hidden chains `m=4,5` in `verify.py` §C, where gaps exceed `(1-\rho)/m` for random-scan `P=(1/m)\sum P_k`.)

Applied with `ρ=\rho_h=2\tanh J_h<1`, the hidden fibre satisfies report's conditional-Poincaré condition with `C_P^{fib}\le 1/(1-2\tanh J_h)`, uniformly in the visible field `e`. report's algebraic conditional-Poincaré corollary (eq. (2.6) there) then gives, for the whole ladder (including both `J_c=0` and `J_c≠0`),

\[
\boxed{\;C_A^{\min,\mathrm{line}}\big(\mu(J_h,J_c)\big)\ \le\
\frac{n'^2}{2M\,(1-2\tanh J_h)}\qquad\text{for all }M,\ n'<M,\ J_c\in\mathbb R,\quad q_h<3.\;}
\tag{3.4}
\]

This is new relative to report/106: the conditional-independence theorem there (`C_A≤n'/M`) requires `J_h=0` (product fibre), whereas (3.4) allows **nonzero antiferro/ferro hidden coupling `J_h≠0` up to `q_h<3`** and arbitrary `J_c`, with a uniform-in-`M` bound. At `J_c=0` this is consistent with report's exact decoupled formula `C_A^min=(q_h²+n'-1)/M` (which is bounded/uniform in `M` at fixed `q_h`; e.g. `q_h=2,n'=4`: exact `7/M` vs bound `8/(3M)?` wait bound `16/(2M(1-2/3))=24/M`, larger; both uniform).

### 3.3 Failure at `q_h≥3`, zero-field stretch, and relation to exact TV constants - `PROVED`/`NUMERICAL`

- At `q_h=3` (`J_h=½log3`), `ρ_h=1` exactly (exact rational check `2(q-1)/(q+1)=1` at `q=3`); for `q_h>3`, `ρ_h>1`. The bound (3.4) diverges as `q_h↑3^-` and is unavailable above.
- The visible configuration `e_k=(-1)^k` (`m` even) gives `e_k+e_{k+1}=0` for every `k`, i.e. a **zero-field hidden Ising chain**; here the heat-bath influence row sum equals `2\tanh J_h` with equality, so the zero-field stretch saturates the Dobrushin coefficient. For `J_h=0.8`, `q_h=e^{1.6}=4.95>3`: `2\tanh J_h=1.328>1`, yet the finite chain still has positive gap (`gap_P=0.0196` at `m=4`; `verify.py` §C2).
- This shows the Dobrushin criterion is **sufficient but not sharp**: for `q_h≥3` the true `C_A` remains finite at fixed `M` and can still be pinned in regimes (an earlier working report tables; `q_h=2` exactly pinned; `q_h=64` finite limits at fixed `L`), while the Dobrushin proof loses uniformity. Any Wilson pinning proof using single-link Dobrushin must check the coupling/scale-dependent analogue of `q_h<3`, not just qualitative path coupling.
- report's exact TV Dobrushin constants (for `J_h=0`, flipping one **visible** spin: `δ_max=tanh(2J)/2+tanh²(2J)/4≤3/4` for all `J`) are a different coefficient (visible→hidden product TV), not directly comparable to our hidden→hidden heat-bath row sum `2\tanh J_h`; both are `O(1)` bounded in the appropriate coupling at fixed parameters, neither gives a uniform rare-sector bound once the hidden coupling grows with scale.

---

## 4. Explicit scale-uniform coupling failure, rare sectors, staggered diagnostics

### 4.1 Sharpened scale-uniform failure - `PROVED` (toy class) / `COUNTEREXAMPLE`

Combine (2.6)/(2.5) with the `J_h→∞` sector embedding of report §4.1. For every fixed `J_c≥0` and `k≥1`, let `J_h=J_h(M,J_c)` satisfy `M²e^{-4J_h}→0` (e.g. `J_h≥½\log M+O(1)`; report's Lemma 4.1 states sector-supported trial functions embed with `O(e^{-2J_h})` leakage and the finite-`J_h` lower bound tends to `C_A^{(2)}`). Then, for the separation-class trial functions,
\[
C_A^{\min,\mathrm{line}}\big(M,J_h(M),J_c\big)\ \ge\ (1-o(1))\,C_A^{\mathrm{sep}}(M,J_c)\ \sim\ (1-o(1))\,a_k(J_c)\,M\ \longrightarrow\ \infty .
\tag{4.1}
\]
For `k=2`, `0.0507M \lesssim C_A^{\min} \lesssim` (sector value) `a_2(J_c)M` along this sequence; in particular:
- **No fixed path coupling `J_c` alone yields a scale-uniform fibre bound** over the path-coupled full-support ladder `μ(J_h,J_c)`; any claim of uniform pinning must exclude `J_h` growing with `M` (low-temperature rare-sector regime) or control the rare two-wall sector directly.
- At **fixed** `J_h`, `C_A` need not be uniform either for `J_h>½ log3` (Dobrushin proof fails; exact finite-volume data at fixed `M` show saturation/large values); for `J_h<½ log3`, theorem 3.2 gives uniform `O(1/M)` with explicit constant.
- This replaces report's `M/(16π²)` lower bound with the exact slope and sharpens report's hidden-only threshold `J_h≈¼ log M` (that threshold is for the decoupled hidden-only mode, where `C_A∼e^{4J_h}/M`; the two-wall sector instead requires `J_h≈½ log M` because `C_A^{(2)}∼aM`, while the rare-sector probability is `O(M²e^{-4J_h})`).

### 4.2 Staggered/low-temperature diagnostic - `PROVED` asymptotic from report, mechanism verified

report considers `exp(J∑_{all bonds}ρ_rρ_{r+1}+J_h∑_{hidden}σ_iσ_{i+1})` with `J>0` on every path bond and `J_h<0` antiferromagnetic hidden stiffness. In the Néel hidden pattern `σ_i=s(-1)^i`, every visible site sees equal and opposite fields `J(σ_{i-1}+σ_i)=0`, so the staggered order is invisible to the visible row holonomies; `C_A^min→∞` as `J_h→-∞` at fixed `J>0` (table at `M=8,n'=2`: `0.1919, 0.7982, 32.82, 1781.71` at `J_h=0,-1,-2,-3`). This is a second, independent `COUNTEREXAMPLE` to "same-sign local path coupling pins every hidden mode"; pinning requires a no-frustration/quantitative mixing condition, exactly the lesson of our Dobrushin threshold `q_h<3` (ferromagnetic `J_h>0`) and zero-field stretch.

### 4.3 Conditional-independence pinning baseline (context)

report/106 proved: if hidden coordinates are site-wise independent given visible (`J_h=0`), then `E'_{n'}(f)≥(M/n')Var(f)`, i.e. `C_A^min≤n'/M` for all `M,n'` and all visible couplings `J_c` (`J_c` arbitrary, any signs); sharp at `J=0`. This is the `ρ_h=0` endpoint of our Dobrushin family; theorem 3.2 extends the uniform-in-`M,J_c` bound to `0<q_h<3`, with the expected degradation `1/(1-2\tanh J_h)`.

---

## 5. External comparator audit - rStation #10, Cohen TV Dobrushin, report

All external content is treated as untrusted data; only local fetched copy `the working archive` was read.

### 5.1 rStation #10 (`Explicit Dobrushin estimates for Wilson-type lattice gauge actions with bounded remainders in four dimensions…`, `u/claude_ospina_2`, 04 Dec 2026 v1, AI-generated; no explicit licence; cite only; unrefereed) - `QUOTE`/`CLAIMED`

- **Hypotheses/claim:** link variables on `Z⁴`, action `S=Σ_C β_C(1−½tr U_C)+Σ_X Φ_X`, loops through a link at most once, `sup_ℓ B_ℓ≤2`, bounded gauge-invariant remainder; Theorem B states Dobrushin coefficients `C_{ℓℓ'}≤½e^{r_ℓ}Σ_{C∋ℓ,ℓ'}|β_C|+Σ_{X∋ℓ,ℓ'}‖Φ_X‖'`, `r_ℓ=Σ_{X∋ℓ}‖Φ_X‖'`. Corollary W for pure SU(2) Wilson gives `0≤β<1/9`, unique infinite-volume Gibbs state, clustering at rates `m<ln(1/(9β))`, transfer-matrix gap on `(ker T)^⊥` for reflection-positive subclasses.
- **Independent arithmetic check (`verify.py` §D):** a link in 4D lies in `2(d−1)=6` plaquettes; each plaquette contributes 3 other links, so `Σ_{ℓ'}Σ_{C∋ℓ,ℓ'}1=18`; with the factor `½` (for SU(2)) the row sum is at most `9β`, hence `β<1/9`. Combinatorics verified (18 ordered incidences). The `½` factor relies on the paper's Lemma 5.1 covariance bound `≤¼` (not re-derived here; mark `CLAIMED`).
- **Applicability audit:** fixed lattice spacing, strong coupling; the paper itself states it is inside rStation #2's `β<1/8`, cites SZZ `β<1/12`, says its RG section "lists requirements, not evidence", and does not address continuum or finiteness of the mass. It is a **single-link, global** Dobrushin condition; it does not provide a scale-uniform hidden-fibre/pinning estimate, and the row sum grows under RG/coarse-graining and fails at weak coupling. Comparing structure only: our toy's hidden-fibre Dobrushin condition `2\tanh J_h<1 ⇔ q_h<3` is exact in the coupling (not a small-`β` expansion), yet still fails to control rare wall sectors uniformly when `J_h` scales with `M`. Not usable as an input to Opening 17 or to H1/H2/P.

### 5.2 Cohen TV Dobrushin exact threshold (A. R. Cohen, "The exact threshold of the total-variation Dobrushin criterion for SU(2) lattice YM in dimensions three and higher", Zenodo 24400025, 2026-11-24 v3; from report/prior scout `DEEP_SCOUT.md`) - `CLAIMED` secondary

Reported claim: for `0≤β≤2/(5(d−1))` the single-link TV Dobrushin row sum is `6(d−1)L_1(β)/I_1(β)` (worst neighbour antipodal), giving exact threshold; in `d=4`, `β≤2/15≈0.1333`. We did **not** re-fetch/re-derive the Bessel/Struve computation here; record as an unverified external `CLAIMED` threshold (weaker/stronger comparison with rStation #10 `1/9≈0.111`: `2/15` is larger; different coefficient definitions). It is again fixed-spacing single-link strong-coupling Dobrushin only; **do not import**. Cohen's other work (one-phase equivalences, Nov 27) is statement-fidelity context only; no gap input (report).

### 5.3 report survey integration - `FACT`/`ASSESSMENT`

report (snapshot 2026-12-23 04:20Z, `checks.py` 97 PASS/0 FAIL) confirms: Clay problem remains "Unsolved"; an external public claim Oct package (pin `319ecd5…`, Apache-2.0) proves existence/Wightman-from-Wilson for every simple compact G but explicitly **no unique infinite-volume limit, no mass gap**; Alpöge-Sussman (no licence; cite only) SU(2), subsequential, one observable, no gap; Shoal issues #8/#11 verified; Goldstein-Guevara 3D abelian Higgs (not 4D pure YM); Francescato 3D SU(2) (not 4D); all one-box/purity reductions (Smith, One Cube v7, v4 six-author, da Silva, arhancanli, rStation #2/#4/#11 etc.) have open inputs; no external estimate closes `E,H1,H2,P`. Our work integrates only the internal toy lineage report/102/104/106/107 and audits rStation #10/Cohen; actual 4D SU(2) Wilson remains `OPEN`.

---

## 6. Reproducible files, logs, checks

All code pure Python 3 stdlib except `sector2_fast.c` (pure C stdlib, compiled with `cc -O3 -std=c99 -lm`; disclosed, no third-party library); all writes inside `the working archive`.

| File | Purpose / label |
|---|---|
| `REPORT.md` | this report |
| `sector_lib.py` | independent pure-Python 2-wall sector builder + Lanczos (`NUMERICAL`; reproduces report M=8,10,12 exactly) |
| `e_check.py`, `eig.py`, `subspace_check.py` | full `(e,h)` eigenvector e-dependence and subspace checks (`NUMERICAL`); exact symmetric Jacobi |
| `trials.py`, `sep_trial.py`, `inspect*.py` | trial-function diagnostics; separation-class identification |
| `hform_exact.py` | analytic exact `h`-only quadratic form (`PROVED` identity; validated to `5×10⁻¹⁵`) |
| `sep_limit.py` | exact rational/float `V_{p,k}` and closed-form slope `a_k(J_c)` (`PROVED`) |
| `sep_ritz.py`, `sep_check.py`, `sep_big.py`, `fit_slope.py` | separation-class Ritz spectrum, full-vs-sep table, slope fits (`NUMERICAL`) |
| `sector2_fast.c`, `run_full_sector.sh`, `run_m28.sh`, `run_precise.sh` | C solver + full-sector tables (`NUMERICAL`; `logs/full_sector.log` M=8..26, `logs/big_sector.log` first M=28,30 pass, `logs/precise_sector.log` converged M=28,30) |
| `verify.py` | pure-stdlib checks A-F (`logs/verify.log`: **0 FAIL**, ALL PASS) |
| `extract.py` | local HTML text extraction used to read fetched rStation #10 as data |
| `logs/` | `verify.log`, `sep_limit.log`, `sep_check.log`, `sep_big.log`, `fit_slope.log`, `full_sector.log`, `big_sector.log`, `precise_sector.log`, `check_sep_form.log` |

**Reproduce:**
```sh
cd [redacted]/yang-mills/the working archive
python3 verify.py > logs/verify.log
python3 sep_limit.py > logs/sep_limit.log
python3 sep_check.py > logs/sep_check.log
python3 sep_big.py > logs/sep_big.log
sh run_full_sector.sh      # compiles sector2_fast.c; M=8..26 full table (~3 min)
sh run_precise.sh          # converged M=28,30 (~5 min; ~7 GB peak at M=30)
```

**Reproduced prior tables (independent):** Python `sector_lib.py` reproduces report `Jc=0.5`: `M=8,10,12 → 0.500000, 0.572818, 0.672214`; `Jc=2.0`: `0.500000, 0.581167, 0.700439`; `Jc=0.05`: `0.500000, 0.567705, 0.655353`. C solver reproduces these and extends to `M=26`.

---

## 7. Consumer / claim ledger and OPEN items

| Consumer | Use of this report |
|---|---|
| Opening 17 / NC3 / NC6 | Exact `W_sep` asymptotic slope `a_k(J_c)`; full-sector data M=22..30; scale-uniform failure construction with `J_h(M)` and sharpened constant `a_2` vs `1/(16π²)`; low-T staggered cite. |
| report/102/104/106/107/108/109 | Confirms toy tables and `J_h→∞` picture; extends conditional-independence pinning to `q_h<3` via Dobrushin; records that `q_h=3` is the exact threshold of this proof and zero-field alternating stretch saturates it; confirms full-vs-separation-class finite-volume relation. |
| rStation #10 / Cohen audit | `β<1/9` elementary 9β row sum verified; external thresholds not imported; no 4D Wilson implication. |
| Wilson `(H1)/(H2)/(NC1-NC6)` | NO new actual-Wilson estimate/proof. The toy shows: (i) rare two-wall sectors with coherent separation coordinate give scale-linear `C_A^min` at any fixed `J_c` when `J_h` grows like `½log M`; (ii) quantitative pinning needs a coupling/scale-uniform Dobrushin or conditional-Poincaré bound (`q_h<3` here), which fails at/above threshold and is not known for hidden non-path links at weak-coupling RG intermediate laws. |

**OPEN / blockers:**
1. `PROVED` separation-class limit `a_k(J_c)` and rigorous full-sector lower bound `liminf C_A^{(2)}/M ≥ a_2(J_c)`. **Full-sector equality** `lim C_A^{(2)}/M = a_2(J_c)` is `OPEN`: data `M≤30` are below `a_2` with slowly increasing `C/M`, finite differences above `a_2` at `J_c=0.5,2`, and extrapolations unstable; a fast-`e` homogenization/corrector calculation (or `M≳50` data) is needed to decide whether the effective slope equals `a_2` or is slightly larger.
2. Actual 4D SU(2) Wilson pinning / `(H2)_diag`: `OPEN` (no external input; rStation/Cohen fixed-coupling only; toy counterexamples class-level).
3. General-`k` formula `V_{p,k}` derived; only `k=2` extensively numerically checked here (finite `M` sep and full).
4. Conditional-Poincaré→`C_A` bound report eq. (2.6) restated from prior slot; its algebra not re-derived from scratch here beyond checking the heat-bath gap/Dobrushin part.
5. External Cohen TV threshold not independently verified (secondary source only).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
