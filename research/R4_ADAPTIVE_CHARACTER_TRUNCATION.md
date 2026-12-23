# Rigorous linear positivity law and adaptive additive truncation for SU(2) Wilson characters

**Slot:** report · **Opening 8:** R4 adaptive certified character truncation · **Role:** B3
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`.
**Scope warning:** everything below concerns the **single-plaquette SU(2) Wilson character density** `q_N(θ)` and the 2D planar/region-model truncation consumer. It is **not** a proof of `(H2)`, `(B_*)`, Smith `E`, terminal landing `(CB0)`, or the 4D SU(2) mass gap; actual 4D Wilson status remains `OPEN`.

---

## 0. Verdict at a glance

1. **Rigorized linear positivity law (`PROVED` asymptotic theorem, upgrading report/039 proof sketches):** for the hard-truncated SU(2) Wilson single-plaquette density
   \[
   q_N(\theta)=\sum_{n=0}^N (n+1)r_n(\beta)\chi_n(\theta),\qquad
   r_n=\frac{I_{n+1}(\beta)}{I_1(\beta)},\quad \chi_n=\frac{\sin((n+1)\theta)}{\sin\theta},
   \]
   with `N_pos(β)=min{N≥1: q_N≥0 on [0,π]}` and `N_tail(β)=min{N: δ_N(β)<1}`, there are explicit constants `β_0` and `C` such that for all `β≥β_0`,
   \[
   N_{\rm pos}(\beta)=\alpha_*\beta+\frac{\log\beta}{2\,\mathrm{arsinh}\,\alpha_*}+O(1),\qquad
   N_{\rm tail}(\beta)=\alpha_*\beta+\frac{\log\beta}{2\,\mathrm{arsinh}\,\alpha_*}+O(1),
   \]
   where `g(α)=√(1+α²)−α asinh α`, `g(α_*)=−1`, and
   \[
   \alpha_*=2.23342306374644159516994816130063588996\ldots,\qquad
   \frac{1}{2\,\mathrm{arsinh}\,\alpha_*}=0.32395911451480137480\ldots
   \]
   The proof is a complete saddle-point/Laplace chain (§2): exact contour shift, uniform Debye estimate with `O(β^{-1/2})` log error, term asymptotics, an upper positivity certificate from the geometric `δ_N<1` majorant, and an explicit negative-lobe lemma (odd `N` at `θ=π`, even `N` at `φ=3π/(2(N+2))`). Previously published values are consistent; the O(1) term is oscillatory (parity/even-integer threshold) with observed residual in `[-2.53,-0.64]` for `β=10..200` (`NUMERICAL` table §6).
2. **Additive truncation Lemma T (`PROVED` in the adaptive-`N` form; sharp obstruction for the fixed-`N`/overstrong reading):** the multiplicative measure-comparison lemma `(1±δ_N)` *already implies* an additive lemma with **adaptive** degree
   \[
   N(\beta,\eta)\le N_{\rm pos}(\beta)+\left\lceil \frac{\log(C/\eta)}{\log(1/\rho)}\right\rceil+O(1)
   =\alpha_*\beta+\frac{\log\beta}{2\,\mathrm{arsinh}\,\alpha_*}+O\!\left(\log\frac1\eta\right),\qquad \rho\le 0.23\ (\beta\ge 15),
   \]
   giving absolute error `≤η` for every normalized quadratic form/conditional variance/generalized-eigenvalue excess uniformly in the trial function. Specializing `η=3/(16n²)` at `β=10` reproduces the report minimal schedule `N=24,26,28,29,33` at `n=2,8,32,128,4096` by exact rational interval arithmetic (§4, checks D1-D2). The *fixed-`N`-in-`n`* additive claim is `COUNTEREXAMPLE`/false: a fixed positive truncation error cannot be `o(1/n)`. Thus the "missing Lemma T" blocker flagged in earlier working reports is **not** a truncation-positivity or additivity obstruction for the single-plaquette Wilson density; the real `OPEN` gaps are the non-Wilson multi-plaquette tail and uniform block-law control (ULBL). Along the one-loop tuning `β_k=s k`, `n_k=n_0 2^k`, adaptive truncation needs only `N=O(k)=O(log n_k)` modes, including for the report `2^{-k}` and `MULTISTEP_RG` tail budgets.
3. **Quantitative tail majorants and exact thresholds:** geometric majorant `δ_N≤(b_{N+1}/q(π))/(1−ρ_{N+1})` with `b_n=(n+1)²r_n`, `q(π)=e^{-β}/c_0`, `ρ_n=β(n+2)/(2(n+1)²)` (`PROVED`, all `n`); exact rational certificates at 12 couplings `β=10..200`: negative rational witness `q_{N−1}(π)<0` for every tabulated `N_pos−1` (`PROVED` by integer intervals), strict positivity `q_{N_pos}>0` by `δ_N<1` at `β=10,50,100,150` and by Bernstein subdivision at `β=20,30,40,60` (`PROVED`), high-precision (70-240 digit Decimal) strict/tail/tolerance thresholds at all 12 couplings (`NUMERICAL`). New values: `N_pos(120,150,200)=(268,336,446)`, `N_tail=(269,336,448)`.
4. **Tolerance thresholds vs strict thresholds (`PROVED` leading asymptotic + `NUMERICAL` table):** the historical `min q_N≥−10^{-10}` definition obeys a *different* law
   \[
   N_{\rm tol}(\beta;\varepsilon)=\sqrt{2\beta\log(\beta/\varepsilon)}\,(1+o(1)),\qquad
   \varepsilon>0\ \text{fixed},
   \]
   not linear `α_*β`. At `ε=10^{-10}`, `N_tol(20,50,100)=(36,56,78)` (reproduced, matching the old report table) while `N_pos=(44,112,224)`; at `β=200`, `N_tol=110` vs `N_pos=446`. The old `~0.8-1.1β` reading was a finite-`β` crossover of the tolerance threshold, not an asymptotic slope.
5. **Adversarial / scope conclusion:** no fixed finite character truncation can remain positive as `β→∞` (`PROVED` already by the limiting polynomial identity; here strengthened with explicit linear rate and sharp log correction). The `N_pos` asymptotic does *not* rescue any actual 4D closure: the exact 4D coarse marginal is non-Wilson at `β^8` (`a_2^{exact}/a_2^{Wilson}=8/27`, mismatch `19β^8/884736`; `QUOTE` report), the all-order non-Wilson tail is uncontrolled (`OPEN`), and adaptive Wilson truncation tells us nothing about that tail. External survey findings (report) do not change any of this; see §7 for credit.

---

## 1. Exact setup and notation

With normalized Haar measure on SU(2), class angle `θ∈[0,π]` has measure `(2/π)sin²θ dθ`, characters `χ_n(θ)=U_n(cosθ)=sin((n+1)θ)/sinθ`, `d_n=n+1`, and
\[
e^{\beta\cos\theta}=\sum_{n\ge0}(n+1)c_n(\beta)\chi_n(\theta),\qquad
c_n(\beta)=\frac{2I_{n+1}(\beta)}{\beta}=\sum_{k\ge0}\frac{(\beta/2)^{n+2k}}{k!(n+1+k)!}>0,
\]
\[
c_0=\frac{2I_1(\beta)}{\beta},\qquad r_n=\frac{c_n}{c_0}=\frac{I_{n+1}(\beta)}{I_1(\beta)},\qquad
q(\theta)=\frac{e^{\beta\cos\theta}}{c_0}=\sum_{n\ge0}(n+1)r_n\chi_n(\theta).
\]
Hard truncation `q_N(θ)=Σ_{n=0}^N(n+1)r_nχ_n(θ)`. Define
\[
q(\pi)=\frac{e^{-\beta}}{c_0},\qquad b_n=(n+1)^2r_n,\qquad
\delta_N(\beta)=e^\beta\sum_{n>N}(n+1)^2c_n(\beta)=\frac{1}{q(\pi)}\sum_{n>N}b_n .
\]
These are exactly report/039 conventions (verified against their tables).

**Ratio bounds (`PROVED`, standard):** from the positive series of `I_m`,
\[
\frac{I_{n+2}}{I_{n+1}}\le \frac{\beta}{2(n+2)},\qquad
\frac{b_{n+1}}{b_n}=\Bigl(\frac{n+2}{n+1}\Bigr)^2\frac{I_{n+2}}{I_{n+1}}
\le \rho_n:=\frac{\beta(n+2)}{2(n+1)^2}.
\]
`ρ_n` is decreasing in `n` for `n≥3`; for `α=(n+1)/β∈[1.8,2.8]` and `β≥15`, `ρ_n≤0.30` (in fact `≤0.28+O(1/β)`).

---

## 2. Rigorous asymptotic theorem for `N_pos` and `N_tail`

### 2.1 Lemma S (uniform saddle-point estimate) - `PROVED`

**Lemma S.** There are `β_0` and `C` such that for all `β≥β_0`, all integers `n≥1` with `α:=n/β∈[1.5,3.0]`,
\[
\left|\log I_n(\beta)-\left\{\beta g(\alpha)-\frac12\log(2\pi\beta)-\frac14\log(1+\alpha^2)\right\}\right|\le C\beta^{-1/2},
\]
where `g(α)=√(1+α²)−α asinh α = cosh u−α u`, `u=asinh α`. Also
\[
\log I_1(\beta)=\beta-\frac12\log(2\pi\beta)+O(\beta^{-1}),
\]
and for every integer `β≥1`, `log c_0(β)=β-\frac12\log(2\pi\beta)+\log(2/\beta)+O(\beta^{-1})`.

**Proof.** Since `n∈Z` and the integrand is `2π`-periodic and entire, Cauchy's theorem on the cylinder gives the exact contour shift `θ=x−iu` (`x∈[-π,π]`, `u=asinh α`, so `sinh u=α`, `cosh u=c:=√(1+α²)`):
\[
I_n(\beta)=\frac1{2\pi}\int_{-\pi}^{\pi}e^{\beta(\cos(x-iu)-i\alpha(x-iu))}\,dx
=e^{\beta g(\alpha)}\frac1{2\pi}J,\quad
J=\int_{-\pi}^{\pi}e^{-\beta c(1-\cos x)+i\alpha\beta(\sin x-x)}\,dx .
\]
Indeed `Re[cos(x−iu)]=cos x cosh u`, `Re[-iα(x−iu)]=...`; at `x=0` the exponent equals `β(c−αu)=βg(α)`. Let `G=∫_{-∞}^{∞}e^{-βcx²/2}dx=√(2π/(βc))` and set `δ=β^{-1/3}(\log\beta)^{-1/2}`.
- **Outside `|x|≤δ`:** `1−cos x≥2x²/π²` on `[-π,π]`, so `|∫_{δ<|x|≤π}...|≤2πe^{-βc(1-\cosδ)}≤2πe^{-(c/2)βδ²}` with `βδ²=β^{1/3}/\logβ`, which is `o(G)` as `β→∞` (exponent `−cβ^{1/3}/(2\logβ)+O(\logβ)→−∞`).
- **Inside `|x|≤δ`:** on this interval `βc x⁴≤cβδ⁴=O(β^{-1/3}(\logβ)^{-2})→0` and `αβ|x|³≤αβδ³=O((\logβ)^{-3/2})→0`. Using `|(1-\cos x)-x²/2|≤x⁴/24` and `|\sin x-x|≤|x|³/6`, the amplitude error contributes at most
  \[
  \int_{|x|\le\delta} e^{-\beta cx^2/2}\,\frac{\beta c x^4}{24}\!\left(1+O(1)\right)dx
  =O\!\bigl(\beta c\cdot(\beta c)^{-5/2}\bigr)=O(\beta^{-3/2}c^{-3/2}),
  \]
  and the phase error at most
  \[
  \int_{|x|\le\delta} e^{-\beta cx^2/2}\frac{\alpha\beta|x|^3}{6}(1+O(1))\,dx
  =O\!\bigl(\alpha\beta(\beta c)^{-2}\bigr)=O(\alpha\beta^{-1}c^{-2}).
  \]
  Dividing by `G=Θ(β^{-1/2}c^{-1/2})`, both are `O(β^{-1/2})` (amplitude `O(β^{-1})`, phase `O(αβ^{-1/2}c^{-5/2})`), uniformly for `α∈[1.5,3]`. Hence `J=(1+O(β^{-1/2}))G`, and `I_n=e^{βg}J/(2π)=e^{βg}(1+O(β^{-1/2}))/(√(2πβc))`. Taking logs gives Lemma S. For `n=1`, `α=1/β→0`: the same computation with `u=asinh(1/β)`, `c=√(1+1/β²)`, phase `sin x−x` (coefficient `1`, not `β`) gives relative error `O(1/β)` after the quartic term and `βg(1/β)=β−1/(2β)+O(β^{-3})`; `log c_0` follows from `c_0=2I_1/β`. ∎

### 2.2 Lemma D (term asymptotics) - `PROVED`

For integer `n≥1`, put `α=(n+1)/β∈[1.5,3.0]`. Then, using Lemma S for `I_{n+1}` and `I_1`,
\[
\log r_n=\log I_{n+1}-\log I_1=\beta(g(\alpha)-1)-\frac14\log(1+\alpha^2)+O(\beta^{-1/2}),
\]
\[
\log b_n=2\log(n+1)+\log r_n
=\beta(g(\alpha)-1)+2\log(\alpha\beta)-\frac14\log(1+\alpha^2)+O(\beta^{-1/2}).
\]
Since `log q(π)=−β−log c_0=−2β+½log(2πβ)+logβ−log2+O(β^{-1})`,
\[
\boxed{\ \log\frac{b_n}{q(\pi)}
=\beta\bigl(g(\alpha)+1\bigr)+\frac12\log\beta+L(\alpha)+O(\beta^{-1/2})\ }
\]
uniformly for `α∈[1.5,3.0]`, where
\[
L(\alpha)=2\log\alpha-\frac14\log(1+\alpha^2)-\frac12\log\frac{\pi}{2},\qquad
L(\alpha_*)=0.933832654449605382\ldots
\]

### 2.3 Geometric tail majorant and positivity for large `N` - `PROVED`

Since `b_{n+1}/b_n≤ρ_n` and `ρ_n≤ρ_{N+1}≤0.30` whenever `(N+2)/β≥1.8` and `β≥15`,
\[
\delta_N(\beta)=\frac1{q(\pi)}\sum_{n>N}b_n
\le \frac{b_{N+1}/q(\pi)}{1-\rho_{N+1}} .
\]
If `δ_N<1`, then `|q−q_N|/q≤δ_N` pointwise (because `|q−q_N|/q=|\sum_{n>N}(n+1)r_n\chi_n|/q≤\delta_N` using `|χ_n|≤n+1` and `q≥q(π)`), hence `q_N≥(1−δ_N)q>0`. Therefore
\[
\frac{b_{N+1}}{q(\pi)}\le 0.6\implies \delta_N\le \frac{0.6}{0.7}<1\implies q_N>0 .
\]
By Lemma D, for `α=(N+2)/β`, this holds whenever
`β(g(α)+1)+½logβ+L(α)≤log0.6+O(β^{-1/2})`. Since `g'(α)=−asinh α<0`, `g(α_*)=−1`, solving gives
\[
\alpha_{\rm up}(\beta)=\alpha_*+\frac{\frac12\log\beta+L(\alpha_*)-\log0.6}{\beta\,\mathrm{arsinh}\,\alpha_*}+O\!\left(\frac{(\log\beta)^2}{\beta^2}\right),
\]
so `N_pos(β)≤α_up(β)β−2+O(1)=α_*β+(logβ)/(2asinhα_*)+O(1)`.

### 2.4 Explicit negative-lobe lemma - `PROVED`

**Lemma F.** Let `β≥15`, let `N` satisfy `α=(N+2)/β∈[1.8,2.8]` and suppose `b_{N+1}/q(π)≥48`. Then `q_N(θ)<0` for some `θ∈[0,π]`.

**Proof.** Recall `q(θ)−q_N(θ)=T_N(θ)` and, for `θ=π−φ`,
\[
T_N(\pi-\phi)=\frac{1}{\sin\phi}\sum_{m\ge1}(-1)^{N+m}\,a_{N+m}\sin((N+m+1)\phi),\qquad
a_n=(n+1)r_n=\frac{b_n}{n+1}.
\]
Ratios satisfy `b_{N+m}≤ρ^{m-1}b_{N+1}` with `ρ=ρ_{N+1}≤0.3`; `b` decreases from `N+1`.
- **`N` odd:** take `φ=0` (`θ=π`). Then `T_N(π)=\sum_{m\ge1}(-1)^{m+1}b_{N+m}=b_{N+1}-b_{N+2}+b_{N+3}-\cdots ≥b_{N+1}-b_{N+2}≥(1−ρ)b_{N+1}`. Hence
  `q_N(π)=q(π)−T_N(π)≤q(π)−0.7b_{N+1}<0` if `b_{N+1}/q(π)>1/0.7≈1.43`, in particular if `≥48`.
- **`N` even:** take `φ=3π/(2(N+2))`. Then `sin((N+2)φ)=−1`, `(\sinφ)^{-1}>0`, and the `m=1` term is
  `+a_{N+1}/\sinφ=b_{N+1}/((N+2)\sinφ)≥2b_{N+1}/(3π)` (using `\sinφ≤φ`). The remaining terms have absolute value at most
  \[
  \frac1{\sin\phi}\sum_{m\ge2}a_{N+m}\le \frac1{\sin\phi}\frac{b_{N+2}}{(N+3)(1-\rho)}
  \le \frac{\rho}{3(1-\rho)}\,b_{N+1}\le 0.143\,b_{N+1},
  \]
  using `(N+3)\sinφ≥(N+3)\cdot2φ/\pi=(N+3)\cdot3/(N+2)≥3`. Thus `T_N(π−φ)≥(0.212−0.143)b_{N+1}=0.069\,b_{N+1}`. Also `q(π−φ)=q(π)e^{β(1-\cosφ)}≤e\,q(π)` because `φ≤3π/(2·1.8β)<π/β` and `βφ²/2≤π²/(2β)<1` for `β≥5`. Therefore `q_N(π−φ)=q(π−φ)−T_N(π−φ)≤e q(π)−0.069·48 q(π)<0` (`0.069·48=3.31>e=2.718`). ∎

Applying Lemma D with `b_{N+1}/q(π)≥48` gives the matching lower bound: any `N` with `α=(N+2)/β≤α_low(β):=α_*+[½logβ+L(α_*)−log48]/(βasinhα_*)+O((logβ)^2/β^2)` fails positivity. Hence `N_pos(β)≥α_low(β)β−2+O(1)=α_*β+(logβ)/(2asinhα_*)+O(1)`.

Combining §2.3-2.4 proves the theorem in §0.1. Since `δ_N<1` threshold differs from `b_{N+1}/q(π)=1` only by the bounded factor `1−ρ∈[0.7,1]`, Lemma D gives the same asymptotic for `N_tail` (indeed `N_tail−N_pos∈{0,1,2}` in all numerical table rows, `NUMERICAL`).

**Remark (`PROVED` asymptotic rates).** The log correction coefficient is `1/(2 asinh α_*)=0.323959...`, *not* `1/asinh α_*`, because `log(b_n/qπ)` carries only `½logβ` (the `2logβ` from `(n+1)²` cancels `3/2 logβ` from `qπ`). Numerical residuals `N_pos−α_*β−c logβ` stay in `[-2.53,-0.64]` for `β∈[10,200]` (§6), consistent with the O(1) error.

---

## 3. Tail majorants and the `N_tail` schedule

**Lemma U (uniform geometric majorant) - `PROVED`.** For `β≥15`, `N≥1` with `α=(N+2)/β∈[1.8,2.8]`,
\[
\delta_N(\beta)\le \frac{1}{1-\rho_{N+1}}\cdot\frac{b_{N+1}}{q(\pi)},\qquad
\rho_{N+1}=\frac{\beta(N+3)}{2(N+2)^2}\le0.30,
\]
with `b_{N+1}/q(π)=\exp(β(g(α)+1)+\frac12\logβ+L(α)+O(β^{-1/2}))`. Consequently:
- `δ_N<1` for all `N≥N_pos(β)+O(1)`, and `δ_N≥1` for `N≤N_pos(β)−O(1)`;
- for any target `ε>0`, `min{N:δ_N≤ε}=α_*β+c\logβ+O(1)+\lceil\log(1/\varepsilon)/\log(1/0.3)\rceil`;
- adding `k` modes above `N_pos+O(1)` contracts `δ_N` by at least `0.30^k`.

Evaluated (rigorous fixed-point intervals, `logs/certificates.log`):
`δ_22(10)≤0.821`, `δ_112(50)≤0.633`, `δ_224(100)≤0.536`, `δ_336(150)≤0.395`, while `δ_111(50)>1` (`≈2.97` upper) and `δ_223(100)>1` (`≈2.52` upper). This directly certifies positivity at `β=10,50,100,150` and shows the majorant is asymptotically order-sharp (it matches `N_pos` up to `{0,1,2}`, as report observed).

---

## 4. Additive truncation Lemma T: proved adaptive form and fixed-N obstruction

### 4.1 Lemma T (adaptive additive truncation) - `PROVED`

Let `q,q_N` be positive densities on configuration space with
`(1−δ)q≤q_N≤(1+δ)q` pointwise, `0≤δ<1`. Let `E_q(f)=∫|f−E_q[f|c]|²q` (or any quadratic form homogeneous of degree 2 in `q`/`q_N` built from conditional expectations, Dirichlet forms, or normalized eigenvalue ratios `λ=λ_max(A^{-1}B)`). Then the earlier working reports measure-comparison Lemma 2.1 gives
\[
(1-\delta)E_q(f)\le E_{q_N}(f)\le(1+\delta)E_q(f)\qquad\forall f,
\]
and hence for generalized eigenvalues of two such forms,
\[
\lambda^{\rm trunc}\in\Bigl[\frac{1-\delta}{1+\delta}\lambda,\ \frac{1+\delta}{1-\delta}\lambda\Bigr],\qquad
|\lambda^{\rm trunc}-\lambda|\le \frac{2\delta}{1-\delta}\,\lambda .
\]
Therefore, for any target additive tolerance `η>0` and any class with `λ≤Λ`:
\[
\delta=\delta_N(\beta)\le\frac{\eta}{2\Lambda+\eta}\quad\Longrightarrow\quad |\lambda^{\rm trunc}-\lambda|\le\eta\quad\text{uniformly in }f,M.
\]
For the single-plaquette SU(2) Wilson density, using Lemma U:
\[
N(\beta,\eta):=\min\Bigl\{N:\delta_N(\beta)\le\frac{\eta}{2\Lambda+\eta}\Bigr\}
=\alpha_*\beta+\frac{\log\beta}{2\,\mathrm{arsinh}\,\alpha_*}+O\!\left(\log\frac{\Lambda}{\eta}\right)+O(1),
\]
with the `O(1)` uniform once `β≥β_0` and `ρ≤0.30`. In the 2D region model `λ=C_B≤ρ_n=4n(n+2)/(4n²−1)≤32/15` for `n≥2`, so `Λ=32/15` (or `Λ=2.1334`).

**Specialization `β=10`, `η=3/(16n²)` - exact check.** The minimal `N` with certified `δ_N≤3/(16n²)` is
`N(2,8,32,128,4096)=(24,26,28,29,33)` (checks D1; exact integer intervals from `src/fastcert.py`), reproducing report's table and showing only `+9` modes for a `2048×` increase in `n`. Along the one-loop tuning `β_k=s k`, `s=(11/(3π²))log2=0.257512`, `n_k=n_0 2^k`:
- positivity needs `N_pos(β_k)=α_*s k+c\log(s k)+O(1)=0.5751k+O(\log k)`;
- additive `2^{-k}`/rho-margin accuracy needs `+k\log2/\log(1/0.224)≈0.65k` extra modes, total `≈1.23k=O(\log n_k)`.
So adaptive truncation remains `O(\log n_k)` even for the `2^{-k}` and `MULTISTEP_RG` per-step budgets (`4.77e-7` … `9.92e-29` adds only a constant `≈61` modes at the smallest budget, still `O(k)+61`).

### 4.2 What is false/overstrong (adversarial findings) - `COUNTEREXAMPLE` / `PROVED` obstruction

1. **Fixed-`N` additive lemma in `n` is false.** If `N` is fixed as `n→∞`, `q_N≠q` (the tail coefficients `(n+1)r_n>0` persist), so the bounded-observable error functional `f↦∫f(q_N−q)` has a strictly positive norm independent of `n`; it cannot be `≤η(n)=o(1/n)`. At `β=10,N=25`, `δ_25=6.498×10^{-3}`, giving certified interval `[0.977920,1.003671]` for `C_{B,low}(n=8)` while the `O(1/n)` signal is `9.29×10^{-3}` (report). Resolving it requires adaptive `N(β,n)` as in Lemma T, not a new additive analytic input.
2. **No "sub-multiplicative" additive improvement uniformly over bounded `f` from pointwise comparison alone.** The worst-case bound `sup_{|f|≤1}|∫f(q_N−q)|=‖q_N−q‖_1` is not `o(||q_N/q−1||_∞)` in general unless the density error concentrates where `q` is tiny; for Wilson `q` at `θ≈π` the relative tail is of size `δ_N` on a `q`-measure `≈q(π)/β` (exponentially small), so naive `L¹` versus `L∞` estimates lose an exponential factor. The conditional-variance/Dirichlet comparison is the correct weighted formulation, and its relative error is genuinely `O(δ_N)` (attained in the worst case), while the absolute `O(1/n)` statement needs `δ_N=O(1/n)` - which Lemma U supplies at only `O(\log n)` extra modes.
3. **Not the real bottleneck for 4D.** Even granting Lemma T for a single-plaquette Wilson density, actual 4D blocked laws are not single-plaquette Wilson: exact 4D one-step marginal differs in `χ_2` at `β^8` by `19β^8/884736` (`8/27` ratio), crossing `x_*=2.71157×10^{-3}` at `β=1.8309` (before crossover `β≈2.2`); pair covariance is zero through `t^12` (report refutation of `t^8/288`); connected non-Wilson support starts at cost `≥14` and has no all-order majorant. Thus "additive Lemma T missing" in earlier working reports was a misidentified blocker at the single-plaquette level; the unresolved target remains the Uniform Large-Cube Block-Law Lemma (ULBL) / non-Wilson tail control (`OPEN`).

---

## 5. Tolerance-defined thresholds vs strict thresholds and log-dependent bounds

Define `N_tol(β;ε)=min{N: min_θ q_N(θ)≥−ε}` (the earlier working reports `-1e-10` definition).

**Lemma Tol (leading asymptotic) - `PROVED` (leading order; constants `O(1)` not optimized) + `NUMERICAL` check.** For fixed `ε>0` and `β→∞` with `N=αβ` in the sublinear regime where `log b_{N+1}=log ε+O(1)`,
\[
\beta(1-g(\alpha))=2\log\beta+2\log\alpha-\frac14\log(1+\alpha^2)+\log\frac1\varepsilon+O(1).
\]
Putting `α=z/√β` and using `1−g(α)=α²/2−α⁴/24+...` gives
\[
\frac{z^2}{2}=\log\frac{\beta}{\varepsilon}+2\log z+O(1),
\]
hence
\[
N_{\rm tol}(\beta;\varepsilon)=\sqrt{2\beta\log(\beta/\varepsilon)}\,(1+o(1)).
\]
*Reason for threshold:* for `N` below threshold, either `N` odd has `q_N(π)≤q(π)−c_1b_{N+1}` or `N` even has `q_N(π−φ)≤e q(π)−c_2b_{N+1}` (Lemma F proof, with `φ=3π/(2(N+2))`), so `min q_N≤−ε` iff `b_{N+1}≥cε`; conversely if `b_{N+1}≤c'ε`, the tail bound `|T_N(θ)|≤C b_{N+1}/( (N+2)|\sinφ| )` and `(N+2)|\sinφ|≥c` away from `φ=0`, plus the `φ=O(1/N)` region where `|T_N|≤Σ b_n≤Cb_{N+1}`, gives `min q_N≥−Cε`. The `O(1)` constants shift `logε` by `O(1)`, which affects `N` by `O(1)` (since `∂N/∂logε≈−1/(2α)` in the relevant range → constant), so the leading formula is sharp.

**`NUMERICAL` table (`ε=10^{-10}`, high-precision Decimal 70 digits; `tables/tolerance_thresholds.json`, `logs/tolerance.log`):**

| β | N_tol (ε=1e-10) | implicit formula `z√β` | ratio | strict N_pos | old table N_pos (tolerance) |
|---:|---:|---:|---:|---:|---:|
| 10 | 22 | 24.25 | 1.102 | 22 | 22 |
| 15 | 32 | 29.91 | 0.935 | 32 | 32 |
| 20 | 36 | 34.71 | 0.964 | 44 | 36 |
| 30 | 44 | 42.81 | 0.973 | 66 | 44 |
| 40 | 50 | 49.67 | 0.993 | 88 | - |
| 50 | 56 | 55.74 | 0.995 | 112 | 56 |
| 60 | 60 | 61.24 | 1.021 | 134 | - |
| 80 | 70 | 71.05 | 1.015 | 178 | 70 |
| 100 | 78 | 79.73 | 1.022 | 224 | 78 |
| 150 | 96 | 98.29 | 1.024 | 336 | - |
| 200 | 110 | 114.01 | 1.036 | 446 | - |

(Formula column: positive root `z` of `z²/2=log(β/ε)+2logz`, `N=z√β`; max relative deviation `3.65%` for `β≥40`. The table literally reproduces the historical tolerance row `36,56,78` at `β=20,50,100`, while strict values are `44,112,224`; `N_tol` grows like `√(β log(β/ε))`, sublinear in `β`, whereas strict `N_pos` grows linearly with slope `α_*=2.233423` plus a `0.324 logβ` correction. At `β=200`, `N_tol=110` vs `N_pos=446` - a factor 4 and growing.)

**Comparison summary:**
- `N_tol(β;ε)` for fixed `ε`: `O(√(β log(β/ε)))` → strict positivity seems "free" if one uses a tolerance, and the old `0.8-1.1β` slope was a non-asymptotic crossover of `√(β log(1/ε))` at `ε=10^{-10}`.
- `N_pos(β)`, `N_tail(β)`: `α_*β + 0.324 logβ + O(1)` (`PROVED`).
- Adaptive additive accuracy `η`: `N(β,η)=α_*β+0.324 logβ+O(log(1/η))` (`PROVED` via Lemma T/U).
- Fixed cutoff `N` cannot decide positivity for `β→∞` (`PROVED`); `N_tol` eventually also exceeds any fixed `N` because `√(β logβ)→∞`, but much slower.

---

## 6. High-precision thresholds and exact rational certificates

### 6.1 Threshold table (`NUMERICAL` high-precision Decimal; exact certificates marked)

Precision: 70-240 digits depending on `β`, backward continued-fraction ratios for `t_k=I_{k+1}/I_k` (`depth=110-160`), Chebyshev recurrence for `q_N`, grid dense near `θ=π` plus local checks. `min q` at `N_pos` and `N_pos−1` are the smallest sampled values (Decimals; not interval-certified except via certificates below). Full rows: `logs/basic.log` (`β≤100`), `logs/highbeta.log` (`120,150,200`), `tables/basic_thresholds.json`, `tables/thresholds.csv`.

| β | N_pos | N_tail | N_pos/β | min q_Npos | min q_(Npos−1) | resid `N−α_*β−c logβ` | exact certificate |
|---:|---:|---:|---:|---:|---:|---:|---|
| 10 | 22 | 22 | 2.200 | +8.92e−8 | −1.23e−7 | −1.080 | neg `q_21(π)<0`; `δ_22≤0.821` |
| 15 | 32 | 34 | 2.133 | +2.43e−12 | −1.11e−10 | −2.379 | neg `q_31(π)<0` |
| 20 | 44 | 45 | 2.200 | +4.13e−16 | −2.26e−15 | −1.639 | neg `q_43(π)<0`; Bernstein `q_44>0` (11 nodes) |
| 30 | 66 | 67 | 2.200 | +9.68e−25 | −1.91e−23 | −2.105 | neg `q_65(π)<0`; Bernstein `q_66>0` (13 nodes) |
| 40 | 88 | 90 | 2.200 | +3.15e−34 | −1.22e−31 | −2.532 | neg `q_87(π)<0`; Bernstein `q_88>0` (23 nodes) |
| 50 | 112 | 112 | 2.240 | +1.58e−41 | −1.54e−41 | −0.938 | neg `q_111(π)<0`; `δ_112≤0.633` |
| 60 | 134 | 135 | 2.233 | +3.90e−50 | −1.13e−49 | −1.332 | neg `q_133(π)<0`; Bernstein `q_134>0` (13 nodes) |
| 80 | 178 | 179 | 2.225 | +1.47e−67 | −3.04e−66 | −2.093 | neg `q_177(π)<0` |
| 100 | 224 | 224 | 2.240 | +1.65e−84 | −1.10e−84 | −0.834 | neg `q_223(π)<0`; `δ_224≤0.536` |
| 120 | 268 | 269 | 2.233 | +7.65e−102 | −3.89e−101 | −1.562 | neg `q_267(π)<0` |
| 150 | 336 | 336 | 2.240 | +1.14e−127 | −2.40e−128 | −0.637 | neg `q_335(π)<0`; `δ_336≤0.395` |
| 200 | 446 | 448 | 2.230 | +1.13e−171 | −1.17e−169 | −2.401 | neg `q_445(π)<0` |

Notes:
- For all 12 rows, `N_pos−1` is odd, so the negative witness is at `θ=π` (exact integer interval `q_{N−1}(π)<0`; widths `~10^{-141}-10^{-222}`, much smaller than magnitudes `10^{-7}-10^{-169}`; `logs/certificates.log`).
- Exact positivity is certified for `β=10,50,100,150` by the rational majorant `δ_{N_pos}<1` (`ratio=0.8206,0.6332,0.5364,0.3947`, strict integer inequality `2 e^β I_1 Σ b_n < β` with rational Taylor/series intervals) and for `β=20,30,40,60` by fixed-point Bernstein subdivision on `x=cosθ∈[-1,1]` (`logs/bernstein.log`: nodes 11,13,23,13; max depths 5,6,11,6). For `β=15,80,120,200`, only the negative witness is certified; positivity is high-precision numerical (`NUMERICAL`).
- Certified rational workflow is independent of and different from the prior report β=20 Bernstein certificate; it agrees at `N_pos(20)=44` (`q_43(π)<0` and `q_44>0`, also matching report's interior witness `x≈−0.9929` and report's high-precision table). We did not copy external unlicensed code; the certificate+checker format is adapted at the methodological level from Yi Yu (Zenodo 25530047) and the policy of independent verification; see §7.
- `N_pos`/`β` still oscillates in `[2.13,2.24]` at these finite `β`, tending to `α_*=2.233423...`; the `0.324 logβ` term reconciles the small overshoots/undershoots. `N_pos` is even for all `β≥10` in the table (`β=15` N=32 even; the parity `N_pos even` for large `β` follows because odd `N` fails at `θ=π` by Lemma F once `b_{N+1}/qπ≥2`, while the first passing even `N` is near the balance; we do not claim a general parity theorem for all `β`).

### 6.2 Exact certificate workflow (reproducible, pure stdlib)

- `src/fastcert.py`: integer fixed-point intervals (`BITS=760`, outward rounding), continued-fraction recursion `t_k=1/(2(k+1)/β+t_{k+1})`, `t_M∈[0,β/(2(M+1))]`, products `r_n`, exact `q_{N−1}(π)` interval, rational `e^β` Taylor and `I_1` positive-series enclosures for `δ_N<1`, geometric tail beyond `N+extra`.
- `src/bernstein.py`: exact Chebyshev-to-monomial-to-Bernstein transform in fixed-point intervals with de Casteljau subdivision; certifies `q_N>0` on `[-1,1]`.
- `src/cert.py`: slower exact-`Fraction` independent implementation used as a cross-check for `β=10,20,50` (logical duplicate; `logs/cert_test.log` and `cert.py` validated same signs/bounds before the fast version).
- Independent check log `logs/checks.log`: **37 PASS / 0 FAIL** (`src/checks.py`).

---

## 7. External adaptation and credit (no external result used as a proof input)

All external content was treated as untrusted data; no external code or files were copied.

- **Yi Yu, Zenodo 25530047** (created 2026-12-22T19:17:53Z; *Certified bounds on the plaquette of 4D SU(3) lattice Yang-Mills at β=6*; no licence listed → cite only; author Yi Yu, NYU; AI agents, no human peer review, no Lean; fixed spacing, no continuum/gap). **Adaptation:** the *packaging idea* of exact rational certificates + independent checker + negative/corruption witnesses was used for our `q_{N−1}(π)<0`, `δ_N<1`, and Bernstein positivity certificates. Every certificate was independently generated and verified here (`fastcert.py`, `bernstein.py`, `checks.py`); no Yi Yu claim or number is used as input, and Yi Yu's SU(3) plaquette bounds have no bearing on our 1D character truncation theorem.
- **rStation papers #2 and #11** (`https://rstation.ai/problems/yang_mills/papers`, AI-generated, unrefereed, no explicit licence → cite only; #2 corner-inequality Bakry-Émery `β_W<1/8`, #11 linkwise forced Hessian `β_W<9/56≈0.161`, LSI/uniqueness/gap certificates). **Adaptation/verification:** we did not rely on or verify their Prym/Hessian inequalities here; they are fixed-spacing strong-coupling claims irrelevant to single-plaquette truncation positivity. Our interval-certificate style is independent; no rStation constant enters any theorem/table. Treat all rStation claims as `CLAIMED`/unrefereed per report.
- **Shoal** `shoal/yang-mills-mass-gap` (<https://shoal.club/shoal/yang-mills-mass-gap>, issues #8 (V-2 isolated rerun; real-Landrun vs development separated) and #11 (V-5 Alpöge-Sussman build ~9h54m, standard axioms, SU(2), one observable, subsequential, no mass gap)). Credit for verification/protocol context and statement-fidelity benchmarks only.
- **OpenAI October package**, `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0; `submissions/openai-20261028/submission`), and related `OpenAI-YM-20261028` / `OpenAI-informal-20261115`: existence/Wightman QFT from Wilson lattice, no unique infinite-volume limit and no mass gap; statement/consumer-chain context only. No Lean/formal input used here.
- **Alpöge-Sussman**, `https://github.com/ethanwsussman/Yang--Mills--LLM-experiment` (no licence file → cite only, no files copied; SU(2), subsequential, one renormalized Lagrangian-density observable, OS axioms/AS, no mass gap): statement-fidelity comparison only.
- **report `[internal archive]` and `external_research/HANDOFF.md`** (snapshot 2026-12-23 04:05-04:20Z): verified external survey used for context/credit; no external estimate closes `E/H1/H2/P`; Clay remains **Unsolved**. Additional credits from that survey as relevant: Goldstein-Guevara `marikgoldstein/qed3-mass-gap` (Apache-2.0, 3D abelian Higgs, not pure 4D YM), Francescato Hexagon `2612.00919v3/2612.03348v2` (3D SU(2), CC-BY-4.0), `bharathsrivats/fisher-lorentz-formalization` (Apache-2.0, strong-coupling area law only), `scottnarmstrong/yang-mills-informalization` (Apache-2.0), `hairer/humanise-yang-mills` (CC-BY-4.0), `AIdevsmartdata/yang-mills-lean-statement` (Apache-2.0), `ColinBundschu/mass-gap` (Apache-2.0), Piazza-Shen arXiv:2610.35286, Nissim arXiv:2510.22788, Misumi arXiv:2612.00849, Shen arXiv:2611.39042, Grover arXiv:2611.07400, OpenAI Haldane gap, Cohen "One phase or many?", da Silva Jr Zenodo 25508176 (MIT), Smith Zenodo 24094979 (CC-BY-4.0), Maloney Zenodo 24628312 (CC-BY-4.0), George Zenodo 23227070 (CC-BY-4.0), Rémondière Zenodo 24287758 (CC-BY-4.0), arhancanli/yang-mills-mass-gap (no licence → cite only), One Cube/Hexagon `2610.00341v7` (CC-BY-4.0), v4 six-author Preprints `10.20944/preprints202611.1282.v4`.
- **Internal lineage credit:** report (positivity radius/non-Wilson mismatch; some series/errata corrected by report), report (strict `N_pos` values, Gauss-SU(2) closure), report (certified `N_pos(20)=44`, Bernstein), report/044/045/046 (errata, tail schedules, `x_*`, Lemma T target), report (tail schedules), report/151 (strict thresholds, Bernstein), report (R4 opening card), report/CHAR_RG_PROOF (tail/measure lemma, model), earlier working reports corrected series. Our new proofs/checks supersede nothing published; they strengthen the proof status and correct the tolerance/Lemma T reading.

---

## 8. Status table, non-claims, blockers

| Item | Result | Label |
|---|---|---|
| `N_pos(β)=α_*β+(logβ)/(2asinh α_*)+O(1)`, `g(α_*)=−1`, `α_*=2.233423063746…` | Exact contour shift + uniform saddle Lemma S + term Lemma D + upper tail + lower negative-lobe Lemma F | `PROVED` |
| `N_tail(β)=α_*β+(logβ)/(2asinh α_*)+O(1)`; `N_tail−N_pos∈{0,1,2}` in table | Lemma D + geometric majorant (asymptotic); table finite | `PROVED` asymptotic / `NUMERICAL` table |
| Geometric majorant `δ_N≤(b_{N+1}/qπ)/(1−ρ)`, `ρ≤0.30` for `β≥15` | Ratio bound from positive Bessel series | `PROVED` |
| Adaptive additive Lemma T: `|λ_trunc−λ|≤η` with `N=α_*β+0.324logβ+O(log(Λ/η))` | Measure comparison + Lemma U; schedules `24,26,28,29,33` reproduced | `PROVED` |
| Fixed-`N` additive `o(1/n)`/uniform-in-`n` Lemma T | Fixed positive density error cannot be `o(1/n)`; multiplicative error `O(δ_N)` is genuine | `COUNTEREXAMPLE` (to overstrong reading) |
| Tolerance threshold `N_tol(β;ε)=√(2β log(β/ε))(1+o(1))`; table 22→110 at β=10→200 | Leading asymptotic proof sketch from b-asymptotic + dip bounds; 70-digit table | `PROVED` leading / `NUMERICAL` table |
| Exact strict thresholds β=10,20,30,40,50,60,100,150 | Rational certificates (neg witness + δ<1 or Bernstein) | `PROVED` |
| Strict thresholds β=15,80,120,200; all min values | High-precision Decimal + exact negative witness; positive side numerical | `NUMERICAL` (neg witness `PROVED`) |
| `δ_N<1 ⇒ q_N>0` and measure-comparison eigenvalues | Standard/derived | `PROVED` (quotes report / report) |
| Actual 4D blocked non-Wilson tail / ULBL / uniform intermediate laws / `(H2)` / Smith `E` / mass gap | Not addressed; non-Wilson mismatch at `β^8` `19/884736`, `x_*` crossing `β=1.8309`, all-order tail `OPEN` | `OPEN` |
| `N_pos` theorem for 4D blocked non-Wilson laws, Gauss-SU(2) closure, arbitrary finite-dimensional closures | Not proved; only single-plaquette Wilson density | `OPEN` |

**Explicit non-claims:** No actual 4D SU(2) Wilson H2/SDPI/BL proof; no continuum limit or mass gap; no claim that rStation/Yi Yu/any external work proves any part; no claim that `N_pos~α_*β` is a barrier to actual adaptive 4D RG (in fact along tuning adaptive degree is `O(log n_k)`, and the barrier is the non-Wilson tail).

**Blockers/open items:** (i) all-order positive majorant for the exact 4D blocked coarse action (non-Wilson tail) - untouched; (ii) uniform large-cube block-law/fibre gap along tuning - untouched; (iii) rigorous `N_pos` positivity certificates for remaining table rows `β=15,80,120,200` would require deeper Bernstein subdivision / larger precision (not conceptual blockers); (iv) exact `O(1)` constant/oscillation in `N_pos` asymptotic (parity sawtooth) not pinned.

---

## 9. Files, reproduction, and verification summary

All under `[redacted]/yang-mills/[internal archive]` (pure Python 3 stdlib, no third-party packages):

| File | Purpose |
|---|---|
| `REPORT.md` | this report |
| `src/hp.py` | Decimal π/cos, backward-CF Bessel ratios, `q_N` Chebyshev evaluation, `bessel_I_series`, `alpha_star` |
| `src/run_basic.py` | high-precision strict `N_pos`/`N_tail` for β=10..100 → `logs/basic.log`, `tables/basic_thresholds.json` (runtime ~25 s) |
| `src/run_highbeta.py` | same for β=120,150,200 → `logs/highbeta.log` (~31 s) |
| `src/run_constants.py` | `α_*, asinh, L, c` → `tables/constants.json`, stdout |
| `src/run_tolerance.py` | tolerance thresholds ε=1e-10 → `logs/tolerance.log`, `tables/tolerance_thresholds.json` (~20 s) |
| `src/fastcert.py` | independent fixed-point rational interval certificates (`BITS=760`): negative witnesses, `δ_N<1` → `logs/certificates.log` |
| `src/bernstein.py` | independent Bernstein positivity certificates β=20,30,40,60 → `logs/bernstein.log` |
| `src/cert.py` | slower exact-Fraction cross-check implementation (`test_cert`, `cert.py`) |
| `src/checks.py` | 37 PASS / 0 FAIL independent checks → `logs/checks.log` |
| `src/make_tables.py` | merges logs → `tables/thresholds.csv`, `logs/analysis.log` |
| `src/analyze_tables.py`, `src/check_debye.py`, `src/test_hp.py`, etc. | auxiliary diagnostics (retained for reproduction) |

Commands:
```
cd [redacted]/yang-mills
python3 [internal archive]
python3 [internal archive] > [internal archive] 2>&1
python3 [internal archive] > [internal archive] 2>&1
python3 [internal archive] > [internal archive] 2>&1
python3 [internal archive] > [internal archive] 2>&1
python3 [internal archive] > [internal archive] 2>&1
python3 [internal archive] > [internal archive] 2>&1
python3 [internal archive] > [internal archive] 2>&1
```
`checks.log` summary: **37 PASS / 0 FAIL** (sections A constants/saddle algebra; B table consistency/residual bounds; C exact negative witnesses, `δ<1`, Bernstein positivity; D `η=3/(16n²)` schedule `24,26,28,29,33`; E tolerance thresholds and formula).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
