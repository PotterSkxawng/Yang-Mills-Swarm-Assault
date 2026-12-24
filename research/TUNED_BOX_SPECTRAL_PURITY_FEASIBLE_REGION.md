# Sharp spectral-purity feasible region for the tuned-box criterion, with exact rational PSD/Sturm certificates and certified finite-box tuned-trace signs in exact Wilson testbeds

## Integrator card

- **Exact claims and labels.**
  1. **Exact spectral-purity feasible region (`PROVED`, finite spectral algebra).** For any positive normalized excited weights `b_j = r_j^T > 0` (`j >= 1`) of a tuned box, with `q_T = -log b_1`, `S = sum_j b_j`, `M_eff = S/b_1`, `p_j = b_j/S` (`p_1 = max p_j`), purity `P_2 = sum_j p_j^2 = 1/R_2`, and support size `<= R`, one has the **exact sharp interval**
     \[
     M_{\min}(R_2,R)\ \le\ M_{\rm eff}\ \le\ M_{\max}(R_2,R),
     \]
     with `M_min = R/(1+sqrt((R-1)(R/R_2-1)))` and `M_max = 1/a_min`, where `a_min` is the unique root in `[1/R,1]` of `P_max(a,R) = k a^2 + (1-ka)^2 = 1/R_2`, `k = floor(1/a)`; equivalently on branch `a in [1/(k+1),1/k]`, `a_min = [k+sqrt(k((k+1)/R_2-1))]/[k(k+1)]`. Consequently the exact threshold obeys
     \[
     a_*+\log M_{\min}(R_2,R)\ \le\ q_T^{\rm crit}\ \le\ a_*+\log M_{\max}(R_2,R)\ \le\ a_*+\log R_2.
     \]
     Both endpoints are attained; `M_max` strictly improves the previous `R_2` upper endpoint whenever `R_2` is non-integral or the support constraint is active. Inside the open **decision gap** `(a_*+log M_min, a_*+log M_max)`, two spectra with identical `(q_T, R_2, R)` have opposite `B°` status: no criterion using only `(q_T,R_2,R)` decides the tuned-box target there (**no uniform margin criterion**).
  2. **Exact rational opposite-status witnesses and PSD/Sturm certificates (`PROVED`, exact `Fraction` arithmetic).** Three exact rational witness pairs `(p_A,p_B,b)` with identical `b_1=b` (hence identical `q_T`), identical `R_2`, support `<= R`, but `X_A<c<X_B`; exact all-principal-minor PSD checks, characteristic polynomials and Sturm root counts for the corresponding diagonal transfer operators and for rational Markov kernels, including a 3-state kernel with `q_T > a_*+3/10` yet `X>c` (`COUNTEREXAMPLE` in the abstract positive stochastic class only) and an exact rational instance of the sharp two-state compression norm (`PROVED`).
  3. **Certified interval evaluation of the exact 2D SU(2) Wilson post-AF sequence at the bare edge `x=a_*` (`PROVED` certified computation; `NUMERICAL` interval table).** For `N in {1,2,3,4,6,8,12,16,24,32}`, `s=3`, `T=3N`, `beta=3T^2/a_*`, the finite-`N` box satisfies `X_N(a_*)<c` with certified `q_T-\log M_{\rm eff}-a_*>0`; the exact continuum tower satisfies `X(a_*)>c` and `X(a_*)-c=3.6670\times10^{-11}>0` with negative margin `-3.00419\times10^{-7}`. Certified threshold bracket `x_B in [9.01085261192056350409984588, 9.010852611926384270191192625]`, `x_B-a_* in [3.004184\times10^{-7},3.004242\times10^{-7}]`, `x_B>a_*`.
  4. **Certified 0+1D single-plaquette Wilson convolution testbed (`NUMERICAL` interval table; `COUNTEREXAMPLE` to the bare-edge-only criterion in that exact solvable 0+1D Wilson model).** At `3t/2=a_*`, all certified `beta in {2,5,10,20,50,100}` fail `X>c` with negative margin although `q_T>a_*` for `beta>=2`; along fixed `t=6.92`, the tuned sequence `T=t beta` has a certified pass-to-fail crossover between `beta=200` and `beta=400`.
- **Scope.** All new theorems are finite spectral algebra, exact rational arithmetic, or certified one-variable interval computation. The 0+1D and 2D SU(2) Wilson boxes are exact solvable Wilson testbeds, **not** 4D results. Actual 4D SU(2) Wilson `X_N(s)<=1/8192`, `(B_tun)`, `(B°)`, `(P)`, Smith `E`, and the mass gap remain **OPEN**; no 4D proof, refutation, or Clay claim is made.
- **Constants.** `c=1/8192`; `delta=e^c-1 in [0.000122077763383771076503, 0.000122077763383771076503]` (exact rational width `4.44e-97`); `a_*=9.0108523115021573060907973896...`; witness `b=1/14000` and `1/30000`; kernel `d=3, r=1/12000`; 2D `x_B` bracket above; `x_B-a_* in [3.004184e-7,3.004242e-7]`.
- **Files.** `certlib.py` (directed-rounding interval arithmetic, positive-series Bessel ratios, tail majorants, tuned-box evaluators), `feasible_region.py` (exact feasible region, witnesses, exact inequality oracle), `psd_sturm.py` (exact polynomial gcd/Sturm, PSD principal minors, rational Markov kernels), `run_checks.py` -> `certificates.log` (**70 PASS / 0 FAIL**), `corruption_tests.py` -> `corruption.log` (**13 PASS / 0 FAIL**), `REPORT.md`.
- **One-line public summary.** Exact sharp spectral-purity interval for the tuned-box multiplicity criterion with rational opposite-status witnesses and PSD/Sturm certificates, plus certified finite-box tuned-trace signs in exact 2D and 0+1D Wilson testbeds.
- **Opening exploited.** The exact tuned-box identity `q_T-log M_eff >= a_*`, the effective-multiplicity/Rényi-purity chain `1 <= sqrt(R_2) <= M_eff <= R_2 <= R` and its finite-rank lower endpoint, and the exact solvable 0+1D/2D Wilson tuned-box transfer reductions.
- **Ledger item moved.** Tuned-box Rényi/purity sandwich, multiplicity, and no-uniform-margin criterion: the sharp two-sided feasible region and exact decision gap are now proved and certified; the exact 4D actual-Wilson target is unchanged and remains OPEN.

---

## 1. Exact tuned-box criterion and purity invariants

Let a pinned tuned box have normalized positive self-adjoint transfer eigenvalues `1=r_0 >= r_1 >= r_2 >= ... >= 0`, box time `T`, and excited weights `b_j = r_j^T in (0,1]` (`j>=1`). Put `S=sum_{j>=1} b_j`, `b_1=max_j b_j`, `X_T=log(1+S)`, `q_T=-T log r_1=-log b_1`, and `M_eff=S/b_1`. Then (`PROVED`, exact algebra):
\[
X_T\le c \iff S\le \delta=e^c-1 \iff -\log S\ge a_*:=\log(1/\delta)
\iff q_T-\log M_{\rm eff}\ge a_*.
\]
Equivalently `q_T >= a_* + log M_eff`. Let `p_j=b_j/S`, so `sum p_j=1`, `p_1=max p_j = 1/M_eff`, `P_2=sum p_j^2`, `R_2=1/P_2 = S^2/sum b_j^2`, and let `R` be an upper bound on the number of positive weights (support). The quantities `(q_T, R_2, R)` are spectral invariants computable from the transfer edge exponent, purity, and rank bound. The known chain is `1 <= sqrt(R_2) <= M_eff <= R_2 <= R`; the next theorem gives the exact sharp interval of `M_eff` for fixed `(R_2,R)` and therefore the exact information content of `(q_T,R_2,R)` for the tuned-box criterion.

## 2. Theorem: exact spectral-purity feasible region

**Theorem 1 (`PROVED`).** Fix `R_2 in [1,R]` and `R>=2`. Among all probability vectors `p=(p_1,...,p_s)` with `s<=R`, `p_1=max_j p_j`, and `sum p_j^2 = 1/R_2`, the attainable set of `M = 1/p_1` is exactly the closed interval `[M_min(R_2,R), M_max(R_2,R)]`:
\[
M_{\min}(R_2,R)=\frac{R}{1+\sqrt{(R-1)(R/R_2-1)}},
\]
and `M_{\max}(R_2,R)=1/a_min`, where `a_min` is the unique solution in `[1/R,1]` of `P_max(a,R)=1/R_2`, with `k=floor(1/a)` and
\[
P_{\max}(a,R)=k a^2+(1-k a)^2,\qquad
a_{\min}=\frac{k+\sqrt{k((k+1)/R_2-1)}}{k(k+1)}\quad\text{on }a\in\left[\frac1{k+1},\frac1k\right].
\]
Both endpoints are attained:
- `M_min`: one atom `a_+ = [1+sqrt((R-1)(R/R_2-1))]/R = 1/M_min` and `R-1` equal atoms `(1-a_+)/(R-1)`; then `sum p_j^2 = a_+^2+(1-a_+)^2/(R-1)=1/R_2`.
- `M_max`: `k` atoms equal `a_min`, one remainder atom `r=1-k a_min` (if `r>0`), and all other atoms `0`; then the collision probability is `k a_min^2+r^2 = 1/R_2`.

**Proof.**
(i) Write `a=p_1=1/M in [1/R,1]`. Given `a`, the remaining `R-1` entries have sum `1-a`; by Cauchy-Schwarz their squared sum is at least `(1-a)^2/(R-1)`, with equality for equal entries (all `<=a` because `a>=1/R`). Hence `1/R_2 = sum p_j^2 >= P_min(a,R):=a^2+(1-a)^2/(R-1)`. On `[1/R,1]`, `P_min` is strictly increasing (`P_min'(a)=2(Ra-1)/(R-1)>=0`, positive unless `a=1/R`). Solving `P_min(a,R)=1/R_2` gives the larger root `a_+ = [1+sqrt((R-1)(R/R_2-1))]/R`; therefore `a<=a_+` and `M=1/a >= 1/a_+ = M_min`. Equality is attained by the display above.

(ii) Given `a`, to maximize `sum p_j^2` subject to `p_j<=a`, `sum p_j=1`, pack as many full atoms `a` as possible: `k=floor(1/a)` atoms `a` and one remainder `r=1-ka in [0,a)` (remaining atoms zero). This gives `P_max(a,R)=k a^2+r^2`. `P_max` is continuous at `a=1/k` and on each branch `[1/(k+1),1/k]` has derivative `2k((k+1)a-1)>=0`, so it is strictly increasing on `[1/R,1]`, with `P_max(1/R,R)=1/R` and `P_max(1,R)=1`. Thus for `1/R_2 in [1/R,1]` there is a unique `a_min` with `P_max(a_min,R)=1/R_2`. Since `sum p_j^2 <= P_max(a,R)` and `P_max` is increasing, `a>=a_min`, hence `M=1/a <= 1/a_min = M_max`. Equality is attained by the packing distribution above. Every intermediate value of `M` is attained by scaling two atoms or by mixing the endpoint constructions; explicitly `a` ranges over the closed interval `[a_min,a_+]`. ∎

**Corollary 1 (sharpened sandwich and decision gap).** For every tuned box,
\[
a_*+\log M_{\min}(R_2,R)\ \le\ q_T^{\rm crit}\ \le\ a_*+\log M_{\max}(R_2,R)\ \le\ a_*+\log R_2.
\]
The interval has positive width `log(M_max/M_min)` for every `R_2>1`; at `R_2=2`, as `R` grows, `M_min -> sqrt(2)` and `M_max=2` (or `M_max=R_2` for integer `R_2`), so the gap tends to `(1/2)log 2`. Consequently, for any `q_T` in the open gap `(a_*+log M_min, a_*+log M_max)` there exist two positive transfer spectra with the same `(q_T,R_2,R)` but opposite `B°` status: the lower-endpoint spectrum `p^{(min)}` scaled by `b_j=b_1 M_min p_j^{(min)}` has `S=M_min b_1<delta` (passes), while the upper-endpoint spectrum `p^{(max)}` has `S=M_max b_1>delta` (fails). No criterion based only on the edge exponent, purity `R_2`, and rank bound `R` can decide `B°` uniformly on the gap; in particular there is **no uniform margin criterion** from `(q_T,R_2,R)` alone.

**Exact certified endpoint table** (`Fraction` square-root enclosures of width `<10^{-55}`; exact branch checks `P_max(a,R)=1/R_2` sign brackets in `certificates.log`):

| `R` | `R_2` | `M_min` | `M_max` | branch `k` |
|---:|---:|---:|---:|---:|
| 3 | 2 | 1.500000000 | 2.000000000 | 1 |
| 4 | 2 | 1.464101615 | 2.000000000 | 1 |
| 5 | 2 | 1.449489743 | 2.000000000 | 1 |
| 10 | 2 | 1.428571429 | 2.000000000 | 1 |
| 5 | 5 | 5.000000000 | 5.000000000 | 4 |
| 6 | 3 | 1.854101966 | 3.000000000 | 2 |
| 7 | 7/2 | 2.029285640 | 3.283484861 | 3 |
| 10 | 5 | 2.500000000 | 5.000000000 | 4 |

Three hundred exact rational random spectra with `R in {2,...,7}` satisfy `M_min <= M_eff <= M_max` under an exact rational inequality oracle using no interval slack (all PASS). Endpoint ordering and quadratic root sign brackets pass for all rows.

### 2.1 Exact rational opposite-status witnesses

All arithmetic below is exact `Fraction`; pass uses `S_A < delta_lo` and fail uses `S_B > delta_hi`, which are rigorous because `delta in [delta_lo,delta_hi]`.

| label | `R` | `R_2` | common `b_1` | `M_A`, `S_A` | `M_B`, `S_B` | status |
|---|---:|---:|---:|---|---|---|
| `R3_R2_2` | 3 | 2 | 1/14000 | `3/2`, `3/28000 = 1.071429e-4` | `2`, `1/7000 = 1.428571e-4` | `S_A<delta<S_B` |
| `R10_R2_2` | 10 | 2 | 1/14000 | `10/7`, `1/9800 = 1.020408e-4` | `2`, `1/7000 = 1.428571e-4` | `S_A<delta<S_B` |
| `R10_R2_5` | 10 | 5 | 1/30000 | `5/2`, `1/12000 = 8.333333e-5` | `5`, `1/6000 = 1.666667e-4` | `S_A<delta<S_B` |

Distributions: `R3_R2_2` uses `p_A=(2/3,1/6,1/6)` and `p_B=(1/2,1/2,0)`; `R10_R2_2` uses `p_A=(7/10,(1/30)^{x9})` and `p_B=(1/2,1/2,0^{x8})`; `R10_R2_5` uses `p_A=(2/5,(1/15)^{x9})` and `p_B=((1/5)^{x5},0^{x5})`. In each row `b_1=b=1/p_1` of both normalized spectra after scaling `b_j=b\,M\,p_j`, so `q_T=-log b` is identical, `R_2` is identical, support is `<=R`, yet `X_A=log(1+S_A)<c` and `X_B=log(1+S_B)>c`.

## 3. Exact rational PSD/Sylvester and Sturm certificates

`psd_sturm.py` implements exact rational polynomial arithmetic, monic square-free reduction, Sturm sequences and exact root counts, all principal minors (`2^n-1` for small `n`, diagonal shortcut), and rational symmetric stochastic kernels `T_d(r)=r I+(1-r)J_d/d`.

- **Sharp compression instance (`PROVED`, exact).** Take `a=4, b=3, M=1`, `D=diag(a^2,b^2)=diag(16,9)`, `rho=a/(2a-b)=4/5`, `q=sqrt(rho(1-rho))=2/5`,
  \[
  K=\begin{pmatrix}1/5&2/5\\2/5&4/5\end{pmatrix},\qquad
  T=D^{1/2}KD^{1/2}=\begin{pmatrix}16/5&24/5\\24/5&36/5\end{pmatrix},\quad
  B=\begin{pmatrix}16/5&0\\0&0\end{pmatrix}.
  \]
  All principal minors of `K` and `I-K` are nonnegative; the residual `T-B=[[0,24/5],[24/5,36/5]]` has exact characteristic polynomial `(x-48/5)(x+12/5)` with Sturm root count `2`, so its operator norm is `48/5`. The sharp compression bound `M a^2 b/(2a-b)=48/5` is attained exactly in rational arithmetic.
- **Diagonal spectra of the no-decision witnesses.** `A3`, `B3`, `A10raw` all pass all-principal-minor PSD checks for the normalized positive transfer `diag(1,b_1,...)` and its contraction complement `I-T`, and Sturm root counts equal the number of distinct rational eigenvalues (3 each).
- **Fixed-margin Markov counterexample (`COUNTEREXAMPLE`, abstract stochastic class).** `d=3`, `r=1/12000`, `T_3(r)=rI+(1-r)J_3/3` has exact nonnegative symmetric rows summing to 1; all principal minors of `T` and `I-T` are nonnegative; its exact characteristic polynomial is `(x-1)(x-r)^2`, Sturm root count is 2 (`{1,r}`), and exact polynomial gcd with its derivative is `(x-r)` (one simple Perron root 1, `r` of multiplicity 2). Exact `Fraction` logarithm enclosure gives `q_T=-log r > 9.392661928770 > a_*+3/10 = 9.310852311502`, while `2r=1/6000=1.666667e-4 > delta_hi=1.220778e-4`, so `X=log(1+2r)>c`. Thus a fixed edge margin `q_T >= a_*+3/10` does not imply the tuned-box bound in the positive stochastic class. The same exact PSD/Sturm certificate passes for `(d,r)=(2,1/3),(3,1/12000),(4,1/2),(5,7/100)`.

## 4. Certified 2D SU(2) Wilson post-AF sequence at the bare edge

**Exact box.** On a 2D torus with spatial cycle `L_x=2T`, time extent `T`, and lattice coupling `beta`, the gauge-reduced transfer eigenvalues are `r_m(beta)^{L_x}`, `r_m=I_{m+1}(beta)/I_1(beta)` with multiplicity one, so the normalized trace is `X=log sum_m r_m(beta)^{2T^2}`. Along the post-asymptotic-freedom sequence `beta_N=4N^2/g^2`, `T_N=3N` (`s=3`), `x=3g^2s^2/4`, one has `beta=3T^2/x` exactly. Setting `x=a_*` (bare edge exponent) gives the certified finite-`N` boxes below (`M=10` modes plus certified tail).

**Interval engine.** Constant brackets `c,delta,a_*` are exact `Fraction` Taylor/atanh enclosures. Arithmetic and integer powers use directed `Decimal` rounding (70 digits); Bessel `I_n(beta)` is enclosed by positive power series with explicit geometric remainder, and ratios by `r_m=I_{m+1}/I_1`. Tail majorant (`PROVED`, inherited positive-series ratio bound): for `beta>0`, `r_{m+1}/r_m = I_{m+2}/I_{m+1} <= 1/(1+2(m+2)/beta)`, hence for `m>=M+1`, `r_m <= r_{M+1} rho^{m-M-1}` with `rho=1/(1+2(M+3)/beta)`; raising to power `2T^2` gives certified geometric tails for both `S` and `M_eff`. Transcendentals `ln/exp` are evaluated at `prec+25` working digits and widened outward by `10^{-(prec+5)}` relative, far above the working rounding error.

**Finite-`N` table at `x=a_*` (`T=3N`, `M=10`, precision 55; certified enclosures):**

| `N` | `T` | `X_N(a_*)-c` | `q_T-log M_eff-a_*` | status |
|---:|---:|---|---|---|
| 1 | 3 | `[-8.4766e-5, -8.4766e-5]` | `[+1.1855, +1.1855]` | PASS, margin `>0` |
| 2 | 6 | `[-3.8683e-5, -3.8683e-5]` | `[+0.38112, +0.38112]` | PASS, margin `>0` |
| 3 | 9 | `[-1.8920e-5, -1.8920e-5]` | `[+0.16842, +0.16842]` | PASS, margin `>0` |
| 4 | 12 | `[-1.0999e-5, -1.0999e-5]` | `[+0.09443, +0.09443]` | PASS, margin `>0` |
| 6 | 18 | `[-5.0042e-6, -5.0042e-6]` | `[+0.04186, +0.04186]` | PASS, margin `>0` |
| 8 | 24 | `[-2.8379e-6, -2.8379e-6]` | `[+0.02352, +0.02352]` | PASS, margin `>0` |
| 12 | 36 | `[-1.2686e-6, -1.2686e-6]` | `[+0.01045, +0.01045]` | PASS, margin `>0` |
| 16 | 48 | `[-7.1503e-7, -7.1503e-7]` | `[+0.005875, +0.005875]` | PASS, margin `>0` |
| 24 | 72 | `[-3.1823e-7, -3.1823e-7]` | `[+0.002611, +0.002611]` | PASS, margin `>0` |
| 32 | 96 | `[-1.7908e-7, -1.7908e-7]` | `[+0.001468, +0.001468]` | PASS, margin `>0` |

**Continuum tower and threshold.** For `Z(x)=sum_{m>=0} exp(-x m(m+2)/3)`, `M_eff(x)=sum_{m>=1} exp(-x m(m+2)/3) / exp(-x)`. Certified at `x=a_*`:
\[
X(a_*)-c=3.6670020788\ldots\times10^{-11}>0,\qquad
q_T(a_*)-\log M_{\rm eff}(a_*)-a_* = -\log M_{\rm eff}(a_*) = -3.00419\ldots\times10^{-7}<0,
\]
so the continuum box FAILS at the bare edge. Certified threshold bracket:
\[
x_B\in[9.01085261192056350409984588,\ 9.010852611926384270191192625],\quad
x_B-a_*\in[3.004184\times10^{-7},\ 3.004242\times10^{-7}],
\]
with `x_B>a_*` certified. Thus every certified finite-`N` principal/post-AF box at `x=a_*` passes with positive margin (the `O(1/N^2)` finite-lattice edge correction dominates the `3e-7` continuum multiplicity shift at these `N`), while the exact continuum limit fails; `x_B-a_*` is precisely the continuum multiplicity shift. This is an exact 2D Wilson testbed, not 4D.

## 5. Certified 0+1D single-plaquette Wilson convolution testbed

`Q_beta` is convolution on `L^2(SU(2))` by the normalized single-plaquette density: eigenvalues `r_m(beta)` with multiplicity `(m+1)^2`, so `X=log sum_m (m+1)^2 r_m(beta)^T`, `b_1=r_1^T`, `M_eff=(sum_{m>=1}(m+1)^2 r_m^T)/r_1^T`. Along `T=t beta`, `y=3t/2=lim q_T`, the exact threshold is `y_B=a_*+log M_eff`, `M_eff -> 4`, `y_B=10.3971467...`.

At `3t/2=a_*` (`t=2a_*/3`) the certified boxes (`M=12`, precision 55) are:

| `beta` | `X-c` | `q_T-a_*` | `q_T-log M_eff-a_*` |
|---:|---|---|---|
| 2 | `+5.0177e-5` | `+1.0419` | `-0.34436` |
| 5 | `+7.9710e-5` | `+0.88367` | `-0.50262` |
| 10 | `+1.8708e-4` | `+0.45698` | `-0.92932` |
| 20 | `+2.6677e-4` | `+0.22759` | `-1.1587` |
| 50 | `+3.2388e-4` | `+0.09053` | `-1.2958` |
| 100 | `+3.4457e-4` | `+0.04516` | `-1.3411` |

All certify `X>c` and negative margin; for `beta>=2` even the bare criterion `q_T>a_*` holds while `B°` fails because `log M_eff ~ log 4`. This is an exact 0+1D Wilson testbed, not 4D.

**Certified crossover along a fixed tuned ray.** Fix `t=6.92` (`T=t beta`). Certified exact boxes: `beta=100`: `X-c in [-4.1840e-6,-4.1840e-6]` PASS; `beta=200`: `[-1.0737e-6,-1.0737e-6]` PASS; `beta=400`: `[+5.0929e-7,+5.0929e-7]` FAIL; `beta=800`: `[+1.3078e-6,+1.3078e-6]` FAIL. Hence there is a certified pass-to-fail crossover `beta_c in (200,400)` along the tuned 0+1D sequence at fixed `t<t_B=6.931431...`. This closes the finite-`beta` sign question for this exact solvable Wilson testbed; it does not assert a 4D crossover.

## 6. Corruption/mutation tests

`corruption_tests.py` certifies clean objects pass and each injected fault is rejected (**13 PASS / 0 FAIL**):
1. clean exact constant bracket accepted; 2. stale 12-digit `9.010852311503` bracket rejected; 3. swapped `delta` endpoints rejected; 4. 2D interval widened above `c` rejected; 5. 2D margin sign flipped rejected; 6. no-decision pair with corrupted `b` rejected; 7. purity-changed witness rejected; 8. non-normalized witness rejected; 9. non-symmetric/row-sum-violating kernel rejected; 10. kernel with perturbed `r` (wrong char poly) rejected; 11. kernel with eigenvalue `>1` rejected; 12. Sturm checker rejects a polynomial with zero real roots when count 2 is claimed; 13. Sturm checker rejects `x^2+1` when 2 roots are claimed. All verifiers recompute exact rational data rather than trusting stored labels.

## 7. Scope, labels, reproducibility, credits

- **Labels.** Theorem 1, Corollary 1, exact endpoint algebra and attainability, exact rational witness pairs, exact PSD/Sylvester/Sturm statements, and the sharp compression instance are `PROVED` (finite spectral algebra / exact rational arithmetic). Certified interval tables and `x_B` bracket are `NUMERICAL`/certified computation (`PROVED` conditional on the stated outward-rounded Decimal arithmetic and padded correctly-rounded transcendentals; constants are exact `Fraction`). The fixed-margin Markov kernel and the 0+1D bare-edge insufficiencies are `COUNTEREXAMPLE` in their exact proposed classes only. Actual 4D SU(2) Wilson `(B_tun)/(B°)/(P)/E`, mass gap, and any actual 4D crossover remain `OPEN`.
- **Reproduce (pure Python 3 standard library, deterministic, no network, no file reads).** `python3 run_checks.py` -> `certificates.log`: **70 PASS / 0 FAIL**. `python3 corruption_tests.py` -> `corruption.log`: **13 PASS / 0 FAIL**.
- **Credits.** Internal prior results used as read-only openings: exact tuned-box identity and effective-multiplicity law; sharp Rényi/purity chain and finite-rank lower endpoint; 0+1D/2D exact Wilson tuned-box transfer reductions; positive-series Bessel ratio bounds. Standard external mathematics only (Sylvester's principal-minor criterion, Sturm's theorem, Cauchy-Schwarz; no third-party code or files copied; no unlicensed material used). No actual 4D Wilson input is claimed or used.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
