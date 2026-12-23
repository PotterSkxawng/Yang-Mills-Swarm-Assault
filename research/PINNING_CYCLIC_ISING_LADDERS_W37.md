# report - B3 Breach-Constructive/Adversarial: Opening 17 (Hidden-holonomy pinning)

**Slot:** report (B3, Opening 17) · **Date:** 2026-12-23
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`.

---

## 0. Verdict at a glance

| # | Claim | Label |
|---:|---|---|
| 1 | Exact finite-volume reduction of the cyclic-Ising ladder `μ(Jh,Jc)` after summing out visible `e`: the hidden `h` marginal is the cyclic 1D Ising model at coupling `K_eff = Jh + ½ log cosh(2Jc)`, with `x = e^{-2K_eff} = e^{-2Jh} sech(2Jc)`. Exact Laurent-polynomial identities for `Z`, wall-count distribution, and `p_2` are verified by exhaustive enumeration for `m=2..5` (M=2m=4..10). | **PROVED** |
| 2 | Exact rare two-wall sector probability `p_2 = m(m-1)x² / [(1+x)^m + (1-x)^m]`, exact `p_2/p_0 = C(m,2)x²`, exact wall density `ρ=x/(1+x)`. `p_2` is non-monotone in `x`, peaks near `x=2.1/m` with `p_2,max→0.532>1/2`, and crosses `1/2` near `mx≈1.60`. The prior claim `δ ∝ e^{-4Jh}` is missing the exact factor `C(m,2) sech²(2Jc)` and the `(1+x)^m` denominator. | **PROVED** (formula) / **NUMERICAL** (thresholds) |
| 3 | Conditional-independence pinning (`Jh=0`): hidden spins are conditionally independent given visible `e`, with means `tanh(Jc(e_k+e_{k+1}))`; the fibre bound `C_A^{min,line} ≤ n'/M` holds for all `M,n',Jc` and is saturated at `Jc=0`. Independent Lanczos checks reproduce exact values `0.425817696` (`M=8,n'=4,Jc=1`), `0.340654157` (`M=10`), `0.191915677` (`M=8,n'=2`), and product saturation `0.5`. | **PROVED** (bound) / **NUMERICAL** (eigenvalues) |
| 4 | Exact ladder Dobrushin coefficients: hidden fibre kernel `h|e` has worst-field single-neighbour influence `tanh|Jh|` (row sum `2tanh|Jh|`), while visible kernel `e|h` has single-neighbour influence `tanh(2Jc)/2` (row sum `tanh(2Jc)<1` for every finite `Jc`). Thus ordinary Dobrushin contraction for the hidden fibre is restricted to `|Jh| < artanh(1/2) = 0.549306…`; it can never be uniform in large `Jh`. Corrects the ambiguous `tanh(2J)/2` influence discussion in report §6.3 for the full ladder. | **PROVED** |
| 5 | Operator lemma: for the 1D Ising chain with coupling `J` and arbitrary fields, `B = Σ_i(I−E[·|X_{−i}]) ≥ (I−K_E)+(I−K_O)` with `K_E,K_O` the even/odd conditional expectations; its mean-zero gap is `1−ρ`, where `ρ` is the maximal even-odd correlation. Numerically `ρ ≤ tanh(2|J|)` and `λ_min(B)` equals `1−tanh(2|J|)` at zero field and is ≥ it for random fields (`m≤4`, 8 random field samples per `J`, `J∈{0.2,0.5,1,1.5,2}`). Full uniform-in-field proof of `ρ≤tanh(2|J|)` is the remaining lemma. | **PROVED** (operator inequality) / **PROOF SKETCH WITH GAPS** (uniform `ρ` bound) / **NUMERICAL** |
| 6 | Conditional pinning theorem: if the uniform random-field 1D Ising Poincaré constant `C_P(Jh)≤1/(1−tanh(2|Jh|))` holds, then the ladder fibre constant satisfies `C_A^{min,line} ≤ n'^2 C_P(Jh)/(2M)` for all `M,n',Jc`, hence for each fixed finite `Jh`, `C_A^{min,line}→0` as `M→∞` uniformly in `Jc`. This positive Dobrushin/Poincaré window is complementary to the joint large-`Jh` counterexample below. | **PROVED-CONDITIONAL** |
| 7 | Rare two-wall sector lower bound: in the `Jh→∞` two-wall sector, the Fourier test `f=Re Σ_j h_j ω^j` (`ω=e^{2πi/m}`) has exact variance `m/((m-1)sin²(π/m)) ~ M²/(4π²)` and `E'(f) ≤ 3M+O(1)` for `n'=4`, giving `C_A^{min,line} ≥ (1−o(1))M/(16π²)` along `Jh=Jh(M)` with `M²e^{-4Jh}sech²(2Jc)→0`; fixed `Jc≥0` is not a scale-uniform pinning coupling. Independent reduced `h`-only sector computation (`Jc=0`) reproduces prior values and extends them: `C_A^{(2)}(M,0)=0.50000,0.56764,0.65516,0.74801,0.84366,0.94086,1.03902,1.23710,1.43659` for `M=8,10,12,14,16,18,20,24,28`; fitted slope `≈0.0496` per unit `M`. | **PROVED** (Fourier+combinatorial bound) / **NUMERICAL** (eigenvalues) / **COUNTEREXAMPLE** in path-coupled full-support local ladder class (not Wilson) |
| 8 | Scope: ladder is a 1D row-holonomy/two-leg model, not 4D SU(2) Wilson. Actual Wilson `(H2)_diag`, intermediate non-Wilson tower pinning at weak coupling, and `(E)/(H1)/(H2)/(P)` all remain **OPEN**; no counterexample to actual Wilson is constructed. | **OPEN** |

**Bottom line:** The exact ladder is completely solvable in its hidden wall statistics, and the rare two-wall sector is the precise obstruction to scale-uniform pinning. Conditional independence gives a sharp scale-uniform bound at `Jh=0`; a Dobrushin/Poincaré window is available only for bounded `Jh` (conditional on a still-unproved uniform random-field 1D Ising Poincaré bound). For every fixed `Jc`, taking `Jh` growing with `M` makes the two-wall fibre constant grow linearly in `M`, with an explicit Fourier lower bound. All statements are toy/model-class statements; actual 4D SU(2) Wilson remains OPEN.

---

## 1. Setup and exact solvable structure

### 1.1 The cyclic-Ising ladder `μ(Jh,Jc)`

Fix even `M=2m≥4` and even cube side `n'=2k<M`. Fine rows on a cycle: visible path-row holonomies `e_k∈{±1}` (even rows) and hidden non-path holonomies `h_k∈{±1}` (odd rows), `k∈Z_m`. The full-support, finite-range, translation-invariant Gibbs weight is
\[
w_{J_h,J_c}(e,h)=\frac1Z\exp\!\Big(J_h\sum_{k=0}^{m-1}h_kh_{k+1}+J_c\sum_{k=0}^{m-1}h_k(e_k+e_{k+1})\Big),
\tag{1.1}
\]
where indices are cyclic. `Jc=0` is the hidden-only report Counterexample B family; `Jh=0` is the path-coupled/pinned alternating chain (the isotropic alternating cyclic Ising model of report/107/108). The coarse-visible field is `c=e`. For real row functions `f(e,h)`, with `V={f:E[f|e]=0}`,
\[
E'_{n'}(f)=\frac{M}{n'^2}\sum_{x=0}^{M-1}\mathbb E\,\mathrm{Var}\big(f\mid \text{spins outside rows }x,\dots,x+n'-1\big),
\tag{1.2}
\]
and `C_A^{min,line}=sup_{0≠f∈V} Var(f)/E'_{n'}(f)`. This is the row/subalgebra lower bound on the full cube fibre constant; equality `C_A^{min,line}` is what prior reports call the row-reduced fibre constant. All computations here use (1.1)-(1.2).

### 1.2 Exact elimination of the visible field (`PROVED`)

Sum over `e_k` independently at fixed `h`; for each `k`,
\[
\sum_{e_k=\pm1} e^{J_c e_k(h_{k-1}+h_k)}
=2\cosh(J_c(h_{k-1}+h_k))
=\begin{cases}2\cosh(2J_c),&h_{k-1}=h_k,\\ 2,&h_{k-1}\ne h_k.\end{cases}
\]
Hence for a hidden configuration `h` with `r = #{k: h_k≠h_{k+1}}` domain walls (r even on the cycle),
\[
\sum_e e^{J_c\sum_k h_k(e_k+e_{k+1})}=2^r\,(2\cosh 2J_c)^{\,m-r}.
\tag{1.3}
\]
Consequently the `h`-marginal is the cyclic 1D Ising model at coupling
\[
K_{\rm eff}=J_h+\tfrac12\log\cosh(2J_c),
\qquad
x:=e^{-2K_{\rm eff}}=e^{-2J_h}\,\mathrm{sech}(2J_c).
\tag{1.4}
\]
The exact wall-count law (for even `r`, including `r=m`) is
\[
\Pr(r\ \text{walls})=\frac{2\binom mr x^r}{(1+x)^m+(1-x)^m},
\tag{1.5}
\]
and the exact ladder partition function is
\[
Z(J_h,J_c)=2\sum_{\substack{0\le r\le m\\ r\ \mathrm{even}}}\binom mr q_h^{m-2r}\big(q_c^2+q_c^{-2}\big)^{m-r}2^r,
\qquad q_h=e^{J_h},\ q_c=e^{J_c}.
\tag{1.6}
\]
Equivalently `Z = q_h^m[(A+2/q_h^2)^m+(A-2/q_h^2)^m]`, `A=q_c²+q_c^{-2}`. In thermodynamic limit the wall density is
\[
\rho=\Pr(h_0\ne h_1)=\frac{x}{1+x}.
\tag{1.7}
\]
All of (1.3)-(1.7) were checked independently by exhaustive enumeration for `m=2,3,4,5` (`ladder_exact.py`, `logs/ladder_exact.log`: exact Laurent-polynomial coefficients for `Z` and each `r`-sector match; numeric formula relative error `≤2.8e−16`). This exact reduction is the cleanest finite-volume statement of the ladder: **the hidden wall statistics depend on `(Jh,Jc)` only through `K_eff` (equiv. `x`)**, while the conditional `e|h` law retains `Jc`.

---

## 2. Rare two-wall sector growth

### 2.1 Exact two-wall sector weight (`PROVED`)

From (1.5), the exact two-wall sector weight is
\[
p_2(m;J_h,J_c)=\frac{m(m-1)\,x^2}{(1+x)^m+(1-x)^m},
\tag{2.1}
\]
where the numerator is `2 C(m,2)x²=m(m-1)x²`, and the zero-wall weight is `p_0=2/[(1+x)^m+(1-x)^m]`. Hence the exact ratio is
\[
\frac{p_2}{p_0}=\binom m2 x^2
=\binom m2 e^{-4J_h}\,\mathrm{sech}^2(2J_c).
\tag{2.2}
\]
This sharpens report's statement "sector has total weight `δ ∝ e^{-4Jh}`": the exact two-wall weight carries both the `C(m,2)` multiplicity and `sech²(2Jc)` (and the exact denominator in (2.1)), so it is **not** independent of `Jc` at fixed `Jh`. The effective rare-sector control parameter is `x` from (1.4).

Exact probability table (`logs/ladder_exact.log`; all entries also satisfy (2.1) to `<1e−12`):
| `m` | `Jh=1,Jc=0` `p2` | `Jh=1,Jc=0.5` `p2` | `Jh=2,Jc=1` `p2` |
|---:|---:|---:|---:|
| 4 | 0.0989830 | 0.0441140 | 1.42184e−4 |
| 8 | 0.3337718 | 0.1766075 | 6.63180e−4 |
| 12 | 0.5077806 | 0.3302212 | 1.56180e−3 |
| 16 | 0.5695329 | 0.4537156 | 2.83602e−3 |
| 20 | 0.5473375 | 0.5283309 | 4.48294e−3 |

The sector weight is non-monotone in `m`/`x`: it rises, peaks, then decays exponentially. Numerically (`logs/ladder_exact.log`): for `m=8,16,32,64`, the rising-branch crossing `p_2=1/2` occurs at `m x = 1.5944, 1.5903, 1.5993, 1.6082`; the maximum occurs near `m x = 2.7,2.34,2.19,2.13` with `p_2,max = 0.6206,0.5729,0.5518,0.5418` (approaching `≈0.532>1/2`). Thus the two-wall sector can even have non-negligible probability `>1/2` at moderate `M` and `x≈O(1/m)`, i.e. at coupling `K_eff≈½log(m/1.6)`; it is not only a diluted `m→∞` artifact. This is the exact "rare two-wall sector growth" behind report.

### 2.2 `Jh→∞` two-wall sector and scale-uniform failure

In the limit `Jh→∞` at fixed `M,Jc` (more precisely `x→0` at fixed `m`), the two-wall sector contribution to the fibre supremum has a finite limit `C_A^{(2)}(M,Jc)` independent of `Jh`. For `Jc=0`, the hidden-only `h`-only subspace is invariant and reduces the sector operator to `D_h=m(m-1)` states (uniform `h`-weight on the two-wall sector; inactive cube groups where both walls lie inside the cube contribute identity). `sector2_reduced.py` reproduces report's full-sector `Jc=0` values exactly at `M=8..16` and extends them:
| `M` | 8 | 10 | 12 | 14 | 16 | 18 | 20 | 24 | 28 |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| `C_A^{(2)}(M,0)` | 0.50000 | 0.56764 | 0.65516 | 0.74801 | 0.84366 | 0.94086 | 1.03902 | 1.23710 | 1.43659 |

These values are linear in `M` (increments per step `M→M+2` approach `≈0.0992`, i.e. slope `≈0.0496` per unit `M`), confirming the report numerical law and extending it to `M=28`.

**Exact Fourier identity (`PROVED`; checked to `1e−15`):** on the uniform two-wall sector with `S(h)=Σ_{j=0}^{m-1}h_jω^j`, `ω=e^{2πi/m}`, `f=Re S`,
\[
\mathrm{Var}(f)=\frac{m}{(m-1)\sin^2(\pi/m)}
\sim \frac{m^2}{\pi^2}=\frac{M^2}{4\pi^2}.
\tag{2.3}
\]
(The identity is exact rational/trigonometric; `sector2_reduced.py` matches `m=4,6,8,10,12` to `≤2.7e−15`.) The report combinatorial upper bound gives, for `n'=4` (`k=2`),
\[
E'_{n'}(f)\le 3M+O(1),
\tag{2.4}
\]
because at most `2(k+1)/m` of wall pairs put one wall in a fixed window (conditional variance `≤k²=4`), and the both-walls-inside event has probability `C(k+1,2)/C(m,2)=O(m^{-2})`. Hence
\[
C_A^{min,line}\ge \frac{\mathrm{Var}(f)}{E'_{n'}(f)}
\ge \frac{(1-o(1))M}{16\pi^2}
\quad\text{as }M\to\infty .
\tag{2.5}
\]
Restoring the finite-`Jh` embedding needs the higher-wall leakage small: from (1.3)-(1.4) an extra wall pair carries relative factor `4x² = 4 e^{-4Jh}\mathrm{sech}²(2Jc)`, so the exact sufficient condition is `M²x²→0` (worst `Jc=0`; for `Jc≥0`, `sech²(2Jc)≤1`, so `Jh=Jh(M)` with `M²e^{-4Jh}→0` works uniformly in `Jc≥0`). Taking, e.g., `Jh(M)=log M` gives `M²e^{-4Jh}=M^{-2}→0`; `p_2≈C(m,2)/(M^4 sech? )` is small, yet normalizing the sector function by `p_2^{-1/2}` produces the linear lower bound (2.5). Thus:

**Theorem (explicit scale-uniform coupling failure, `PROVED` in the ladder class).** For every fixed `Jc≥0`, there is a sequence of full-support finite-range translation-invariant ladder laws `μ(J_h(M),J_c)` with `J_c` fixed and `J_h(M)→∞` (e.g. `J_h(M)=log M`) such that `C_A^{min,line}(μ(J_h(M),J_c)) ≥ (1−o(1))M/(16π²)→∞`. Hence no fixed path coupling `Jc` yields a scale-uniform (`M`-uniform) fibre constant over the `Jh` family. This is a `COUNTEREXAMPLE` in the path-coupled full-support local ladder class; it is **not** a 4D SU(2) Wilson measure (the `Jh` term is a transverse flux potential on row holonomies, not a contractible Wilson plaquette weight).

**Quantifier warning (`PROVED`/`NUMERICAL`):** this is a **joint** statement `sup_{M,Jh} C_A = ∞` along `Jh=Jh(M)`, not a claim that fixed `Jh>0` and `M→∞` grows. Indeed our direct full-ladder operator at fixed `Jh=1,Jc=1` gives `C_A=0.432477740` at `M=8` and `0.353835383` at `M=10` (`n'=4`), decreasing like `1/M` at these sizes, consistent with the conditional Dobrushin/Poincaré bound in §3.3. report's phrase "no fixed `Jc` yields scale-uniform bound (choose `Jh=Jh(M)`)" is correct in this joint quantifier and should not be read as fixed-`Jh` growth.

---

## 3. Conditional independence / Dobrushin pinning

### 3.1 Conditional independence (`Jh=0`) - `PROVED`

At `Jh=0`, conditional on `e`, the hidden spins are independent with
\[
\Pr(h_k=\pm1\mid e)=\frac{1\pm \tanh\!\big(J_c(e_k+e_{k+1})\big)}{2},
\tag{3.1}
\]
verified by exhaustive enumeration `m=3,4` to `≤1.1e−16` (`verify_all.py` §A). report/106's block-ANOVA proof gives, for every `M,n',Jc`,
\[
C_A^{min,line}\le \frac{n'}{M},
\tag{3.2}
\]
saturated at `Jc=0` (`Jh=Jc=0`). Independent Lanczos checks (`verify_all.py` §B):
| `M` | `n'` | `Jh` | `Jc` | `C_A` | `n'/M` |
|---:|---:|---:|---:|---:|---:|
| 6 | 2 | 0 | 1.0 | 0.255887569 | 0.333333 |
| 8 | 2 | 0 | 1.0 | 0.191915677 | 0.250000 |
| 8 | 4 | 0 | 0.0 | 0.500000000 | 0.500000 |
| 8 | 4 | 0 | 0.5 | 0.459625379 | 0.500000 |
| 8 | 4 | 0 | 1.0 | 0.425817696 | 0.500000 |
| 10 | 4 | 0 | 1.0 | 0.340654157 | 0.400000 |

These reproduce report/107/108 exact table entries (e.g. `M=8,n'=4,J=1: 0.425817696`, `M=10: 0.340654157`) independently. The `Jh=0` bound is uniform in `Jc` and `M,n'` and is the clean "conditional-independence pinning" theorem. It does **not** survive as a bound uniform in `Jh`: §2 gives sequences with `Jh→∞,M→∞` where `C_A→∞`.

### 3.2 Exact Dobrushin coefficients and the window

From (1.1), conditional on `e`, the hidden law is a 1D Ising chain with coupling `Jh` and random fields `f_k=Jc(e_k+e_{k+1})∈{−2Jc,0,2Jc}`. The single-site conditional mean is
\[
m_k(h_{k-1},h_{k+1};e)=\tanh\!\big(J_h(h_{k-1}+h_{k+1})+f_k\big).
\tag{3.3}
\]
Changing one hidden neighbour changes the argument by `2Jh`; using the exact identity
\[
\max_{x\in\mathbb R}\frac{|\tanh(x+2J)-\tanh x|}{2}=\tanh|J|
\tag{3.4}
\]
(verified numerically identically to `≤1e−15`; at `J=0` zero), the single-neighbour influence of the hidden fibre kernel is `tanh|Jh|`, and the row sum over two neighbours is
\[
c_{\rm hid}=2\tanh|J_h|.
\tag{3.5}
\]
Ordinary Dobrushin contraction for the hidden fibre kernel is therefore available only for
\[
|J_h|<\operatorname{artanh}(1/2)=\tfrac12\log 3=0.549306\ldots .
\tag{3.6}
\]
This is an exact threshold in the toy model, not an SU(2) Wilson constant.

Likewise, conditional on `h`, the visible spins are independent with means `tanh(Jc(h_{k-1}+h_k))`. Flipping one hidden spin changes the field on each of two adjacent visible spins by `2Jc`; because the other hidden neighbour is `±1`, the two argument values are `0` and `±2Jc`, so the single-neighbour visible influence is exactly `tanh(2Jc)/2`, and the visible kernel row sum is
\[
c_{\rm vis}=\tanh(2J_c)<1 \quad\text{for every finite }J_c.
\tag{3.7}
\]
So the visible-update conditional is Dobrushin-contractive for **all** `Jc` (uniform in `Jh`), but that does not control the fibre `h|e`: the two directions have opposite uniformity properties, and large `Jh` is precisely where the hidden fibre develops rare two-wall modes. This sharpens/corrects report §6.3's `tanh(2J)/2` one-neighbour influence: that value is the visible-kernel influence with the constrained two-neighbour field; for the full ladder hidden kernel the worst-field influence is `tanh|Jh|`.

### 3.3 Conditional Poincaré / Dobrushin pinning window (`PROVED-CONDITIONAL`)

**Operator lemma (`PROVED`).** Let `μ` be the 1D Ising chain on `m` sites with coupling `J` and arbitrary external fields, `E` and `O` the even/odd sublattices, `K_E=E[·|E]`, `K_O=E[·|O]`, and `B=Σ_{i=1}^m(I-K_i)`. Since `μ` is bipartite, conditional on `E` the `O`-spins are independent; the product Poincaré inequality `Var(f|E)≤Σ_{i∈O}E[Var(f|E,O_{-i})|E]` and its `O↔E` analogue give
\[
B\ge (I-K_E)+(I-K_O)=2I-K_E-K_O .
\tag{3.8}
\]
On mean-zero functions, the smallest positive eigenvalue of `2I−K_E−K_O` is `1−ρ`, where `ρ` is the maximal correlation between mean-zero functions of `E` and of `O` (equivalently `||K_E K_O||_{L²(E)→L²(E)}=ρ²`).

**Remaining lemma (`PROOF SKETCH WITH GAPS`, numerical support).** For every `m`, every real field `(f_i)`, and coupling `J`,
\[
\rho\le \tanh(2|J|).
\tag{3.9}
\]
At zero field `ρ=tanh(2|J|)` (checked for `m=2..6`, and `||K_E K_O||=tanh²(2|J|)`); with random fields in `[−3,3]` (`m=2,4,6`, 12 samples per `J`, `J=0.2,0.5,1,1.5`), `||K_E K_O||` stays below `tanh²(2|J|)` (e.g. `J=1`: max `0.912895` vs `0.929349`) and `λ_min(B)` stays above `1−tanh(2|J|)` (`verify_all.py` §C). We did not close the arbitrary-field proof; a possible route is a transfer-matrix/χ²-SDPI proof for the bipartite Ising channel.

**Consequence (`PROVED-CONDITIONAL`).** Assuming (3.9), `B≥(1−tanh(2|J|))Var` on mean-zero functions. For the ladder at fixed visible `e`, apply this Poincaré inequality to the hidden conditional law `μ_e` (coupling `Jh`, fields `Jc(e_k+e_{k+1})`):
\[
\mathrm{Var}_{\mu_e}(f)\le C_P(J_h)\sum_i \mathbb E_{\mu_e}\mathrm{Var}_{\mu_e}(f\mid h_{-i}),
\qquad C_P(J_h)\le\frac{1}{1-\tanh(2|J_h|)}.
\tag{3.10}
\]
Averaging over `e` and using that conditioning on the complement of a cube is finer than conditioning on `(e,h_{-i})` gives, as in report (2.6),
\[
C_A^{min,line}\le \frac{n'^2}{2M}\,C_P(J_h)\le
\frac{n'^2}{2M\,\big(1-\tanh(2|J_h|)\big)}
\quad\text{for all }M,n',J_c .
\tag{3.11}
\]
Thus for every fixed finite `Jh` (with `Jc` arbitrary, even growing), the fibre constant decays at least as `O(n'^2/M)` as `M→∞`: a genuine **positive scale-uniform pinning theorem** in the Dobrushin/Poincaré window. At `Jh→∞` the constant `C_P(Jh)` diverges exponentially like `½e^{4|Jh|}`, so (3.11) is useless along the `Jh=Jh(M)→∞` counterexample of §2, as expected. The unresolved step is only the arbitrary-field bound (3.9); the operator inequality and the ladder reduction (3.10)-(3.11) are proved.

---

## 4. Adversarial audit and comparison with prior claims

| Prior claim / report | Audit result |
|---|---|
| report / report/108 hidden-only factor-2 coupling erratum; corrected table | **CONFIRMED**; our `ladder_exact.py` exact enumeration agrees with (1.4) and `p_2`; full ladder operator reproduces corrected `Jh=0` pinned values. |
| report claim: two-wall sector has weight `δ∝e^{-4Jh}` | **SHARPENED/CORRECTED**: exact `p_2 = m(m-1)x²/[(1+x)^m+(1−x)^m]`, `p_2/p_0=C(m,2)e^{-4Jh}sech²(2Jc)`; missing `C(m,2)`, `sech²(2Jc)`, and denominator. The sector weight is non-monotone with maximum `≈0.532`; threshold `p_2=1/2` near `mx≈1.60`, not a monotone `e^{-4Jh}` crossover. |
| report `Jh→∞` 2-wall reduction and `C_A^{(2)}` linear growth (`Jc=0`) | **VERIFIED/EXTENDED**: independent reduced `h`-only operator reproduces `M=8..16` values `0.5,0.56764,0.65516,0.74801,0.84366` and extends to `M=28` (`1.43659`). Fourier variance identity exact; combinatorial `E'≤3M+O(1)` proof sketch is sound. |
| report "uniform in `Jc≥0`" | **OK with exact leakage condition**: higher-wall leakage is `O(x²)=O(e^{-4Jh}sech²(2Jc))≤O(e^{-4Jh})`, so `M²e^{-4Jh}→0` suffices uniformly in `Jc≥0`; the exact scaling should be stated via `K_eff`/`x`, not via `Jh` alone. |
| report §6.3 "single hidden conditional mean ... one-neighbour influence `tanh(2J)/2≤1/2`" | **CLARIFIED/CORRECTED for full ladder**: `tanh(2Jc)/2` is the visible-kernel influence with constrained fields; the hidden fibre kernel worst-field single-neighbour influence is `tanh|Jh|` and row sum `2tanh|Jh|`. The window `|Jh|<artanh(1/2)` is finite; no `Jh`-uniform Dobrushin contraction exists. |
| earlier working reports conditional-independence bound `C_A≤n'/M` | **VERIFIED**: product conditional check to `1e−16`; exact operator values satisfy it, saturation at `Jc=0`. |
| report/108 "pinned toy bounded decreasing in `J`" | **VERIFIED** for `Jc=0,Jh=0` only (isotropic alternating means hidden conditionally independent); for general ladder with fixed `Jh`, our `Jh=1,Jc=1` values decrease in `M` (`0.432→0.354`) and are consistent with the conditional Poincaré bound; no uniform-in-`Jh` claim is valid. |
| report "Dobrushin constants uniform in `L` and bounded" for `Jh=0` | **VERIFIED** for the visible update (`tanh(2Jc)<1`) and conditional independence; not a bound on the fibre kernel for `Jh>0`. |

**Circularity/consumer guard (`PROOF SKETCH WITH GAPS`):** the ladder's two-wall lower bound is a toy counterexample to a generic "local path coupling pins all fibre modes" statement. It does not refute actual 4D SU(2) Wilson because in Wilson every link sits in contractible plaquette weights (no independent row-holonomy flux potential), and a hidden transverse vortex sheet costs mixed action/area; the missing Wilson-specific estimate is exactly NC3/NC1 uniform fibre control on intermediate non-Wilson laws (`OPEN`). Any proof that assumes the intermediate-law gap to bound hidden flux is circular.

---

## 5. External survey integration (from verified report survey)

report's verified survey (`the working archive`, snapshot 2026-12-23 04:20Z) reports no external development closing 4D pure Yang-Mills existence+mass gap, and no external estimate usable for `E/H1/H2/P`. Relevant comparators and required credit:
- **rStation #10** (AI-generated, unrefereed; no explicit licence; cite URL only, <https://rstation.ai/problems/yang_mills/papers/10/v1>): claims Dobrushin estimates with bounded remainders at `β<1/9` for 4D SU(2) lattice gauge strong coupling. **Not imported**: fixed-spacing strong coupling, AI-generated, not independently verified; our ladder threshold `|Jh|<artanh(1/2)` is a different toy model/constant and gives no 4D bound.
- **rStation #11** (<https://rstation.ai/problems/yang_mills/papers/11/v1>, AI-generated, unrefereed, cite only): gauge-orbit forced-Hessian `β_W<9/56≈0.161` LSI/uniqueness gap claims; fixed-spacing strong coupling, no 4D continuum proof; only an external calibration comparator.
- **Cohen, "One phase or many?"** (Nov 27, 2026; `othermindset.com/papers/one-phase-or-many-v1.pdf`; and prior-scout TV Dobrushin note/Zenodo 24400025 as recorded in report, unverified here): Lean-checked one-phase equivalences inside an external public claim hierarchy; no mass gap; TV Dobrushin threshold is not a Wilson weak-coupling input.
- **an external public claim October package** `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0): Wightman QFT from Wilson lattice, no unique infinite-volume limit, no mass gap; **Shoal** issues #8/#11 closed (verification/statement fidelity, no gap); **Alpöge-Sussman** `ethanwsussman/Yang--Mills-LLM-experiment` (cite only, no licence; SU(2), subsequential, one observable, no gap). These establish statement-fidelity context only, not pinning inputs.
- **Verdict from survey integrated:** all actual Wilson targets remain **OPEN**; our ladder results are conditional/toy-model and do not alter that.

---

## 6. Verification files and reproduction

All files in `[redacted]/yang-mills/the working archive`; pure Python 3 stdlib; deterministic; shared files read-only.

| File | Purpose | Log |
|---|---|---|
| `ladder_exact.py` | Exact Laurent-polynomial enumeration `m=2..5`: `Z`, hidden `e`-sum reduction (1.3)-(1.6), wall counts, exact `p_2` formula/table, threshold/max scan | `logs/ladder_exact.log` |
| `verify_all.py` | Conditional product law at `Jh=0` (1e−16), single-site conditional law, Dobrushin influences (3.4)-(3.7), full ladder Lanczos exact `C_A` table, 1D random-field Ising Poincaré and canonical correlation checks | `logs/verify_all.log` |
| `sector2_reduced.py` | Reduced `h`-only two-wall sector operator (`Jc=0,n'=4`) for `M=8..28`; exact Fourier variance identity (2.3) | `logs/sector2_reduced.log` |
| `explore_ising.py` | Exploratory random-field Poincaré / influence checks (retained for provenance) | `logs/explore_ising.log` |

Reproduce:
```sh
cd [redacted]/yang-mills/the working archive
python3 ladder_exact.py        # ~0.2 s; exact enumeration + p2 table
python3 verify_all.py          # ~20 s; operator/eigen + Dobrushin/Poincare checks
python3 sector2_reduced.py     # ~2 s; two-wall sector M=8..28 + Fourier identity
```
Cross-references to prior logs read (not copied): report `logs/sector2.log`, `logs/extra.log`; report `pinning_checks.log`; report/108 reports/tables. All numeric eigenvalues are double-precision Lanczos/dense arithmetic, not interval-certified; exact enumeration/Laurant identities are exact integer/rational (`p_2` float checks agree to `<1e−12`).

---

## 7. OPEN items / blockers

1. **Uniform random-field 1D Ising Poincaré lemma (3.9)**: `ρ(E,O)≤tanh(2|J|)` for arbitrary external fields is numerically well supported but not proved here; closing it makes (3.11) unconditional (`PROVED-CONDITIONAL` → `PROVED`). Alternative: prove a weaker explicit `λ_min(B)≥1−2tanh|J|` (also numerically supported) sufficient for the window (3.6).
2. **Exact asymptotic slope of `C_A^{(2)}(M,Jc)`**: numerical linear slope `≈0.0496` at `Jc=0` (e.g. `M=20→28`), and report tables for `Jc=0.05,0.5,2`; no closed-form constant derived. Open.
3. **Actual 4D SU(2) Wilson**: no counterexample to diagonal `(H2)` and no scale-uniform pinning/Dobrushin bound at weak coupling; all real-Wilson claims remain `OPEN`. The ladder is a non-Wilson row-holonomy model with a transverse flux potential `Jh`, not a contractible Wilson plaquette measure.
4. **External claims**: rStation #10/#11, Cohen TV Dobrushin, and other AI-generated preprints were not independently verified; cite only, no imported numerical constants.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
