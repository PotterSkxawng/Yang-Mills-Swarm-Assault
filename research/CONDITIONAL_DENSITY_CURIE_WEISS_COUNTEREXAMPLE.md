# Bounded one-site conditional densities do not imply a dimension-free resampling-Poincaré barrier: Curie-Weiss and smooth rotor counterexamples

## Integrator card

- **Exact claims / labels:**
  1. **Discrete Curie-Weiss conditional-density theorem** (`PROVED` theorem, `COUNTEREXAMPLE` abstract probability model): on `{±1}^N` with product-uniform reference `ν`, the mean-field Curie-Weiss law `μ_{N,β}(x) ∝ exp(βS(x)^2/(2N))`, `S=Σ x_i`, has every one-site conditional density with respect to uniform in `[1−tanhβ, 1+tanhβ]` for all `N` and all conditioning values (constant independent of `N`), while for every `β>1` and `f=S` (bounded), `E_1^μ(f)/Var_μ(f) ≤ 2/(a²N)→0` for a suitable `a>0`. Its joint density ratio to product uniform is exponentially unbounded (`max/min = exp(β(N²−s_min²)/(2N))`, at least `exp(β(N−1)/2)`).
  2. **Smooth full-support rotor/XY mean-field theorem** (`PROVED` theorem, `COUNTEREXAMPLE` abstract model): on `(S^1)^N` with product-uniform reference, `μ_N(dθ) ∝ exp(β|Σ u_i|²/(2N)) ∏ dθ_i/(2π)`, `u_i=(cosθ_i,sinθ_i)`, is `C^∞` with strictly positive density everywhere. At `β=10`, every one-site conditional density stays in `[e^{-10}/I_0(10), e^{10}]` (constants independent of `N`), yet for `f=Σ cosθ_i`, `λ_1(μ_N) ≤ E_1(f)/Var(f) ≤ 8/[N(1−e^{−37N/64})]→0` (explicit elementary rational certificate; `δ=1/2`, `a=1/2`, exponent gap `37/64`).
  3. **Scope corollary** (`PROVED`): uniform boundedness of one-site conditional densities (a local bounded-density condition) is **not sufficient** for a dimension-free all-observable resampling-Poincaré lower bound; the joint bounded-density hypothesis of the earlier barrier theorem is essential (that theorem remains intact). No claim is made that conditional-density bounds fail for each fixed finite `N` (a finite constant exists but can decay, as here like `1/N`).
- **Scope:** abstract finite product probability models on `{±1}^N` and `(S^1)^N`; any `N=L^4` (4D torus sites) or finite blocks can be used. **Not** a 4D SU(2) Wilson theorem or Wilson counterexample; actual 4D SU(2) Wilson `(GC*_1)`, `(CD-poly-W)`, `(CD-subexp-subseq-W)`, `(SVG-W)` remain `OPEN`.
- **Constants:** discrete `β>1`; conditional density range `[1−tanhβ,1+tanhβ]`; numerical fixed-`β=2` check: `m*=0.957504024077`, `c(β)=(1−m*²)/m*²=0.090733832442`, `E_1(S)/Var(S)` at `N=8,16,32,64,128,256` is `0.02072460, 0.00722052, 0.00308342, 0.00146895, 0.00072060, 0.00035724`. Smooth `β=10`: `cos(1/2)>7/8`, `cos²(1/2)>49/64`, `ln(2π)<2`, exponent gap `245/64−2−5/4=37/64`; lower conditional density constant `e^{-10}/I_0(10)≈1.61×10^{-8}`.
- **Files:** `REPORT.md`, `checks.py` (pure Python 3 stdlib, deterministic), `checks.log` (61 PASS / 0 FAIL, exit 0).
- **One-line public summary:** Bounded one-site conditional densities allow mean-field Curie-Weiss and smooth rotor laws whose resampling-Poincaré constant decays to zero, so joint bounded-density control (not local conditional boundedness) is essential for a dimension-free all-observable barrier.
- **Opening exploited:** bounded-density all-observable barrier theorem (`E_n^μ(f) ≥ (a/b) Var_μ(f)` under joint density `0<a≤ρ=dμ/dν≤b<∞`) and its parity `a=0` boundary; smooth isotropic Gaussian-mixture non-Gaussian counterexample; bounded-spectrum Gaussian all-chaos barrier; sharpness/optimal-constant threads on the same ledger item.
- **Ledger item moved:** bounded-density/resampling-Poincaré barrier scope for all observables; smooth non-Gaussian/covariance counterexamples - moved from "joint bounded density suffices" / open local-conditional question to an explicit sharp separation: local one-site conditional boundedness fails dimension-free (discrete and smooth full-support counterexamples), while the joint bounded-density theorem stands.

---

## 1. Result in context

The earlier corpus established three facts for resampling-Poincaré constants
`E_n^μ(f):=(1/m)Σ_x E_μ Var_μ(f | F_{V_x^c})` on product spaces (for singleton cubes on `N` coordinates, `m=1` and `E_1^μ(f)=Σ_i E_μ Var_μ(f|X_{-i})`):

1. Gaussian fields with spectrum `mI ⪯ C ⪯ MI` obey `E_n(f) ≥ (m/M)Var(f)` for **all** `f∈L²` (complete all-chaos operator proof).
2. Measures with **joint** density ratio `0<a≤ρ=dμ/dν≤b<∞` relative to a product measure obey `E_n^μ(f) ≥ (a/b)Var_μ(f)` for all `f∈L²`.
3. Covariance bounds plus `C^∞` full-support positive density do **not** suffice: the isotropic parity-plus-tiny-Gaussian-noise family has scalar covariance yet `λ_1→0` as the noise tends to zero; its density ratio degenerates at the lower end.

Here we ask the natural weakening of (2): replace the **joint** density ratio bound by a **one-site conditional** density bound
`a_β ≤ p_i(x_i|x_{-i})/ν_i(x_i) ≤ b_β` uniformly in `x_{-i}` and `N` (the local form relevant to resampling/heat-bath conditionals). The answer is negative in the strongest dimension-free sense: two explicit non-Gaussian families-one discrete with exact rational checks and one `C^∞` full-support on a compact torus-keep all one-site conditional density ratios in fixed `N`-independent intervals yet have `λ_1→0` like `O(1/N)`. Therefore the joint bounded-density barrier cannot be localized; global density control (or an additional non-degeneracy/phase-coexistence hypothesis) is necessary for a dimension-free all-observable lower bound. The joint-density barrier itself is unaffected and remains valid.

The separation is not the same as the earlier `ρ≥a>0`-only question or the finite-space sharpness of the constant `a/b`: here **both** the one-site lower and upper conditional ratios are strictly positive and uniformly bounded in `N`; what degenerates is only the **joint** density ratio (exponentially in `N` by the chain rule). This isolates an exponential gap between local conditional boundedness and global joint boundedness.

---

## 2. Discrete Curie-Weiss theorem

### 2.1 Setup and statement

Let `Ω_N={±1}^N`, `ν` product uniform (`ν(x)=2^{-N}`). For `β>0` define
\[
w_N(x):=\exp\!\Big(\frac{\beta}{2N}S(x)^2\Big),\qquad S(x):=\sum_{i=1}^N x_i,\qquad
Z_N:=\sum_{x\in\Omega_N} w_N(x),
\]
and `μ_{N,β}(x):=w_N(x)/Z_N`. Let `E_1(f):=Σ_{i=1}^N E_μ Var_μ(f | X_{-i})` for singleton cubes (more generally on a 4D torus of `N=L^4` sites with `n=1`, every site lies in `1=n^4` anchored singleton cube, so the same formula holds).

**Theorem 2.1 (`PROVED`; `COUNTEREXAMPLE` abstract model).**
1. **One-site conditional density.** For every `N≥1`, every `i`, every `x_{-i}∈{±1}^{N-1}` and both values `x_i=±1`,
   \[
   \mathbb P_\mu(X_i=x_i\mid X_{-i}=x_{-i})
   =\frac{1+x_i\tanh(\beta S_{-i}/N)}{2}.
   \]
   Hence the conditional density of `X_i` given `X_{-i}` with respect to uniform `ν_i(±1)=1/2` is
   \[
   1+x_i\tanh(\beta S_{-i}/N)\in[\,1-\tanh\beta,\;1+\tanh\beta\,],
   \qquad |S_{-i}|\le N-1<N,
   \]
   a strictly positive interval independent of `N` and `x_{-i}` (`1−\tanhβ>0` for every finite `β`).
2. **Exponential joint density ratio.** With `ρ_N=2^N w_N/Z_N`, for `N≥2`
   \[
   \frac{\max_x\rho_N(x)}{\min_x\rho_N(x)}
   =\exp\!\Big(\frac{\beta}{2N}(N^2-s_{\min}^2)\Big)\ \ge\ \exp\!\Big(\frac{\beta(N-1)}{2}\Big)\longrightarrow\infty,
   \]
   where `s_min=0` for even `N` and `s_min=1` for odd `N` (so the joint lower/upper ratio degenerates exponentially).
3. **Failures of `λ_1` for linear magnetization (`β>1`).** For every `β>1` there is `a=a(β)>0` such that for all sufficiently large `N`,
   \[
   \operatorname{Var}_{\mu}(S)\ \ge\ \frac{a^2}{2}N^2,
   \qquad
   E_1^\mu(S)=\sum_{i=1}^N\mathbb E_\mu\operatorname{Var}_\mu(S\mid X_{-i})
   =\sum_{i=1}^N\mathbb E_\mu\operatorname{Var}_\mu(X_i\mid X_{-i})\le N,
   \]
   hence
   \[
   \lambda_1(\mu_{N,\beta})\ \le\ \frac{E_1^\mu(S)}{\operatorname{Var}_\mu(S)}
   \ \le\ \frac{2}{a^2 N}\ \longrightarrow\ 0.
   \]
   (The test `S` is bounded, `|S|≤N`.)

### 2.2 Complete proof

**Part 1.** Given `X_{-i}=x_{-i}`, let `s=S_{-i}`. Replacing `x_i` by `±1` changes `S²` by `(s±1)²`, so the ratio of the two conditional weights is `exp((β/(2N))[(s+1)²−(s−1)²])=exp(2βs/N)`. Hence
`P(X_i=+1|x_{-i})=e^{βs/N}/(e^{βs/N}+e^{-βs/N})=(1+\tanh(βs/N))/2`, and similarly for `−1`. Dividing by `ν_i(±1)=1/2` gives the conditional density `1±\tanh(βs/N)`. Since `|s|≤N−1<N` and `\tanh` is odd and strictly increasing,
`|\tanh(βs/N)|≤\tanh(β(N−1)/N)<\tanhβ<1`; hence the density lies in `[1−\tanhβ,1+\tanhβ]`.

**Part 2.** `ρ_N(x)=2^N e^{βS²/(2N)}/Z_N` depends on `x` only through `S²`, is maximal at `|S|=N` and minimal at the smallest attainable `S²` (`0` for even `N`, `1` for odd `N`). The ratio is immediate.

**Part 3.** Set `I(m):=\frac12[(1+m)\ln(1+m)+(1-m)\ln(1-m)]` for `m∈[-1,1]` (with `I(0)=0`, `I(1)=\ln2`) and `h(m):=\frac{\beta}{2}m²−I(m)`. Since `I(m)=\frac12 m²+O(m^4)` near `0`, `h(m)=\frac{\beta-1}{2}m²+O(m^4)`, which is strictly positive for small `m>0` because `β>1`. Fix `m_0∈(0,1)` with `h(m_0)>0`, and choose `a∈(0,m_0)` with `\frac{\beta a²}{2}<h(m_0)` (possible since `a→0` makes the left side vanish).

Let `s\in\{-N,-N+2,\dots,N\}` be the integer nearest to `m_0 N` with correct parity, and `k=(N+s)/2`. Then `s/N→m_0`, and the standard binomial lower bound `C(N,k)\ge (N+1)^{-1}\exp(N(\ln2−I(s/N)))` (from Stirling or the entropy bound) gives
\[
Z_N\ \ge\ \binom{N}{k}\exp\!\Big(\frac{\beta s²}{2N}\Big)
\ \ge\ \frac{1}{N+1}\exp\!\big(N[\ln2+h(s/N)]\big)
\ =\ \frac{1}{N+1}\exp\!\big(N[\ln2+h(m_0)+o(1)]\big).
\]
For the low-magnetization set `E_low:={|S|≤aN}`,
\[
\sum_{x\in E_{\rm low}} w_N(x)\ \le\ 2^N\exp\!\Big(\frac{\beta a²N}{2}\Big)
 \ =\ \exp\!\Big(N\big[\ln2+\tfrac{\beta a²}{2}\big]\Big).
\]
Because `\frac{\beta a²}{2}<h(m_0)`, there is `c_0:=h(m_0)−\frac{\beta a²}{2}>0` such that
`\mu(E_low)\le (N+1)\exp(-c_0 N+o(N))\to0`.
Therefore `\mu(|S|>aN)\to1`, and using symmetry `E_\mu S=0`:
`\operatorname{Var}_\mu(S)=\mathbb E_\mu S²\ge a²N²\,\mu(|S|>aN)\ge \frac{a²}{2}N²` for all large `N`.

Finally, since `S=S_{-i}+X_i` and `S_{-i}` is `X_{-i}`-measurable, `\operatorname{Var}_\mu(S\mid X_{-i})=\operatorname{Var}_\mu(X_i\mid X_{-i})\le \mathbb E_\mu[X_i²\mid X_{-i}]=1`. Summing over `i` yields `E_1^\mu(S)\le N`. Combining with the variance lower bound proves `\lambda_1\le 2/(a²N)\to0`. `∎`

**Exact finite check note.** In addition to the fixed-`β` theorem, `checks.py` Section A evaluates the exact rational model at `β_N=2N\ln2` (so `e^{β_NS²/(2N)}=2^{S²}` and `\tanh(β_NS_{-i}/N)=\tanh(2\ln2\,S_{-i})=(4^{|S_{-i}|}−1)/(4^{|S_{-i}|}+1)` are rational). For `N=2..12` it verifies exact `E_1(S)`, exact `E[S²]`, exact conditional-density bound `[1−\tanhβ_N,1+\tanhβ_N]`, and exact `max/min` joint density ratio (`8` at `N=2` up to `2.414×10^{40}` at `N=12`), with `E[S²]/N²→1` and `E_1(S)/Var(S)` falling from `0.19515` (`N=2`) to `4×10^{-8}` (`N=12`). This exact rational sequence is an auxiliary verification of the mechanism (`β_N` grows with `N` and its uniform conditional lower bound degrades); the dimension-free conditional-bound theorem is the fixed-`β>1` statement proved above and numerically tabulated in Section B.

---

## 3. Smooth full-support rotor theorem

### 3.1 Setup and statement

Let `θ=(θ_1,\dots,θ_N)∈(S^1)^N`, `u_i=(\cosθ_i,\sinθ_i)`, and let `ν` be product uniform `\prod_i dθ_i/(2π)`. For `β>0` define the mean-field rotor/XY probability measure
\[
d\mu_N(\theta):=\frac{1}{Z_N}\exp\!\Big(\frac{\beta}{2N}\Big|\sum_{i=1}^N u_i\Big|^2\Big)\,d\nu(\theta),
\qquad Z_N:=\int_{(S^1)^N}\exp\!\Big(\frac{\beta}{2N}\Big|\sum_{i=1}^N u_i\Big|^2\Big)\,d\nu.
\]
Equivalently the density relative to product uniform is `ρ_N(θ)=Z_N^{-1}\exp(β|\sum u_i|²/(2N))`.

**Theorem 3.1 (`PROVED`; `COUNTEREXAMPLE` abstract smooth model).** Fix `β=10`.
1. **Smooth full support.** `ρ_N∈C^∞((S^1)^N)` and `ρ_N(θ)>0` for every `θ`, every `N≥1` (compact torus, bounded exponent).
2. **Uniform one-site conditional density bounds.** For every `N≥2`, every `i` and every `θ_{-i}`,
   \[
   p(θ_i\mid θ_{-i})=\frac{\exp((\beta/N)u_i\cdot S_{-i})}{2\pi I_0(\beta|S_{-i}|/N)},\qquad S_{-i}:=\sum_{j\ne i}u_j,
   \]
   where `I_0(t)=\frac1{2\pi}\int_0^{2\pi}e^{t\cos\theta}d\theta`. Since `t:=\beta|S_{-i}|/N\le\beta(N-1)/N<\beta=10` and `I_0(t)\in[1,I_0(10)]`, the density `2\pi p(θ_i|\theta_{-i})=\exp(t\cos(\theta_i-\phi))/I_0(t)` satisfies
   \[
   \frac{e^{-10}}{I_0(10)}\ \le\ \frac{p(\theta_i\mid\theta_{-i})}{1/(2\pi)}\ \le\ e^{10}
   \qquad\text{for all }N,\theta_{-i},\theta_i,
   \]
   with `N`-independent strictly positive constants. (More tightly `t≤β(1−1/N)` replaces `10` by `10(1−1/N)`, no uniformity loss.)
3. **Explicit decay of `λ_1` at `β=10`.** Let `f(θ):=Σ_i\cosθ_i`. Then `f` is bounded (`|f|≤N`), `\mathbb E_{\mu_N}f=0` by rotation invariance, and
   \[
   \lambda_1(\mu_N)\ \le\ \frac{E_1^\mu(f)}{\operatorname{Var}_{\mu}(f)}
   \ \le\ \frac{8}{N\big(1-e^{-37N/64}\big)}\ \longrightarrow\ 0.
   \]

### 3.2 Complete proof

**Parts 1-2.** On the compact torus the exponent is bounded and smooth, so `ρ_N` is `C^∞` and strictly positive. Given `θ_{-i}`, the `θ_i`-dependent part of the exponent is `(β/(2N))[(u_i\cdot S_{-i})·2+|S_{-i}|²]`, i.e. `(β/N)u_i\cdot S_{-i}` up to a constant; writing `S_{-i}=|S_{-i}|e^{iφ}`, the numerator is `exp(t cos(θ_i−φ))` with `t=β|S_{-i}|/N`. The normalizing denominator is `2π I_0(t)`. Since `|S_{-i}|≤N−1`, `0≤t<β=10`; `I_0(t)≥I_0(0)=1` gives the upper bound `e^t/I_0(t)≤e^{10}`, and `I_0(t)≤I_0(10)` together with `e^{-t}≥e^{-10}` gives `e^{-t}/I_0(t)≥e^{-10}/I_0(10)`. `I_0(10)<∞`, positive, independent of `N`.

**Part 3.** Put `S:=Σ_i u_i`, so `|S|²=S_x²+S_y²` with `S_x=Σ\cosθ_i=f`. Let `Ω_+:=\{\theta:|\theta_i|\le\frac12\ \forall i\}` (angles on the circle). On `Ω_+`:
- `\cosθ_i≥\cos(1/2)`. The alternating Taylor series gives
  `\cos(1/2)=1-\frac{1}{8}+\frac{1}{384}-\cdots>1-\frac18=\frac78`
  (exact rational bracket in `checks.py`: `0.875<0.877582465<cos(1/2)<0.877582562`), hence `\cos²θ_i>49/64` and `S_x>7N/8`, so `|S|²/N²>49/64`.
- `\nu(Ω_+)=(\frac{1}{2\pi})^N`. Since `2\pi<44/7<e^2` (using `π<22/7` and `e>271/100`, so `e²>7.3441>44/7=6.2857`), we have `\ln(2π)<2`, hence `\ln\nu(Ω_+)=−N\ln(2π)>−2N`.

Therefore
\[
Z_N\ \ge\ \nu(Ω_+)\exp\!\Big(\frac{\beta}{2N}\frac{49}{64}N²\Big)
\ >\ \exp\!\Big(N\Big[\frac{49\beta}{128}-2\Big]\Big)
=\exp\!\Big(N\Big[\frac{245}{64}-2\Big]\Big)
=\exp\!\Big(N\frac{117}{64}\Big).
\]
On the low-alignment region `L:=\{|\bar u|:=|S|/N\le 1/2\}` the integrand is at most `\exp(\frac{\beta}{2}N\cdot\frac14)=\exp(\frac{\beta N}{8})=\exp(\frac{5}{4}N)=\exp(\frac{80}{64}N)`. Hence
\[
\mu_N(L)\ \le\ \frac{\exp(\frac{80}{64}N)}{Z_N}\ \le\ \exp\!\Big(-\frac{37}{64}N\Big).
\]
Consequently, using rotational symmetry (`\mathbb E S_x²=\mathbb E S_y²=\frac12\mathbb E|S|²`),
\[
\operatorname{Var}_{\mu_N}(f)=\mathbb E_{\mu_N}[S_x²]
=\frac12\mathbb E_{\mu_N}|S|²
\ \ge\ \frac12\Big(\frac N2\Big)^2\mu_N(L^c)
=\frac{N²}{8}\Big(1-e^{-37N/64}\Big).
\]
Finally, `f=S_x` and `S_x=S_{x,-i}+\cosθ_i` with `S_{x,-i}` measurable with respect to `θ_{-i}`, so
`\operatorname{Var}_{\mu_N}(f\mid θ_{-i})=\operatorname{Var}_{\mu_N}(\cosθ_i\mid θ_{-i})\le \mathbb E_{\mu_N}[\cos²θ_i\mid θ_{-i}]\le1`. Summing over `i` gives `E_1^\mu(f)\le N`. Dividing yields
`\lambda_1(\mu_N)\le E_1/Var\le 8/[N(1−e^{−37N/64})]\to0`. `∎`

**Sharpness comparison.** On `(S^1)^N`, the joint density ratio `max ρ_N/\min ρ_N` is at least `Z_N^{-1}\exp(\beta N/2)` (attained when all `u_i` align: exponent `βN/2`) and grows like `\exp(\beta N/2−O(\ln N))`, while the one-site conditional ratio stays inside `[e^{-10}/I_0(10),e^{10}]` for every `N`. Thus local conditional boundedness is compatible with exponential joint-density-ratio growth and broken symmetry; the chain-rule lower bound `(e^{-10}/I_0(10))^N e^{-10N}` is exponentially tiny, and the true `λ_1` decays only like `8/N`.

---

## 4. Reproducible checks (`checks.py` → `checks.log`, 61 PASS / 0 FAIL)

Pure Python 3 stdlib (`decimal` at 70 digits; exact `fractions.Fraction` where marked); deterministic, no file reads.

| Section | What is checked | Result |
|---|---|---|
| A (exact rational) | Curie-Weiss at `β_N=2N\ln2`, weights `w(x)=2^{S²}`, `N=2..12`: exact conditional-density identity/range `[1−\tanhβ_N,1+\tanhβ_N]` (all `S_{-i}` values checked), exact `E_1(S)`, exact `Var(S)`, exact `max/min` joint ratio; `E[S²]/N²` increasing; `0<E_1≤N`, `0<ratio<1`, ratio decreasing | all PASS; e.g. `N=2`: `E[S²]=3.764706`, `ratio=0.195148`; `N=12`: `E[S²]=144`, `E_1=0.000006`, `ratio=4×10^{-8}`, joint ratio `2.414×10^{40}` |
| B (fixed `β=2`, broken phase) | conditional density range `[1−\tanh2,1+\tanh2]=[0.035972,1.964028]` across all `S_{-i}` (`N=8..256` sampled); `m*=0.957504024077`, `c=(1−m*²)/m*²=0.090733832442`; Decimal sums for `N=8,16,32,64,128,256` | all PASS; `Var(S),E_1(S),ratio,ratio·N`: `N=8` `54.6143,1.13186,0.0207246,0.165797`; `N=64` `3732.23,5.48248,0.00146895,0.0940131`; `N=256` `59996.3,21.4331,0.000357241,0.0914537`; ratio strictly decreasing, `ratio·N→c` |
| C (smooth rotor `β=10`) | rational Taylor bracket `7/8<cos(1/2)<0.878`; `cos(1/2)>7/8`; `2π<e²` with `π<22/7`, `e>271/100`; exact gap `β(49/64)/2−β(1/4)/2−2=37/64>0`; bound `8/[N(1−e^{−37N/64})]` decreasing (`N=8:1.0099`, `N=64:0.125`, `N=256:0.03125`); conditional ratio bounds `[e^{-10}/I_0(10),e^{10}]` over grid `t∈[0,10]` (`lower_const=1.61×10^{-8}`) | all PASS |
| D (diagnostic) | chain-rule joint-density constant `((1−tanhβ)/(1+tanhβ))^N` for `β=1.5,2,3`, `N=8,32,128` is positive but exponentially tiny (`β=2,N=32: 2.57×10^{-56}`; `N=128: 4.38×10^{-223}`) | all PASS |

The Section A exact model with `β_N=2N\ln2` is explicitly separated from the fixed-`β` theorem; Section B is the fixed-`β=2` numerical verification of the theorem's `O(1/N)` rate and `N`-independent conditional bound. Section C's constants are exact rational arithmetic except the elementary real-analysis facts certified by rational brackets; the finite Decimal evaluation of `I_0` checks the conditional-range inequality on a grid.

---

## 5. Ledger change, scope, and remaining open items

**What changed for the ledger item.** The joint bounded-density barrier `E_n^μ(f) ≥ (a/b)Var_μ(f)` (`0<a≤ρ≤b` wrt a product measure) is not localizable to one-site conditional kernels. The two theorems give explicit counterexamples where:
- every one-site conditional density ratio is bounded inside an `N`-independent interval `[a_β,b_β]` with `a_β>0`,
- the observables are bounded (`S` on `{±1}^N`; `f=Σ\cosθ_i` on `(S^1)^N`),
- `λ_1≤E_1(f)/Var(f)=O(1/N)→0`, while the joint density ratio grows exponentially in `N`.

The smooth rotor theorem additionally has `C^∞` strictly positive density on a compact product manifold, so neither smoothness/full support nor uniformly bounded local conditionals rescue a dimension-free barrier; only **global** joint density control (or additional structure preventing phase coexistence, e.g. a uniform joint ratio bound or a non-degeneracy/contraction condition) suffices. This complements earlier smooth Euclidean isotropic covariance counterexamples (which rely on singular concentration as noise→0) and earlier sharpness questions for the joint constant `a/b`.

**Actual 4D SU(2) Wilson scope.** Neither theorem is a Wilson statement. They are exact results for abstract probability measures on `{±1}^N` and `(S^1)^N` (`N=L^4` sites allowed as a trivial labeling of a 4D torus). In particular, no conclusion is claimed about the actual 4D SU(2) Wilson measure at the UV-wing tori; `(GC*_1)`, `(CD-poly-W)`, `(CD-subexp-subseq-W)`, `(SVG-W)` remain `OPEN`. A Wilson application would still need genuine lattice-gauge-specific structure (and its one-site heat-bath conditional densities are not uniformly bounded above and below in `N` along the UV wing).

**Remaining open items.**
1. Actual 4D SU(2) Wilson `(GC*_1)` witness / `(CD-poly-W)` covariance lower bound: `OPEN`.
2. Sharp dimension-free barrier under a **local conditional bound plus an explicit mixing/Dobrushin contraction or non-degeneracy condition**: `OPEN` (the mean-field families here violate contraction by developing a broken phase; determining the weakest local-plus-mixing hypothesis is a next-wave target).
3. Joint bounded-density `a/b` sharpness on finite spaces: separate computational lane; not claimed here.

---

**Explicit labels.** Theorem 2.1 (discrete Curie-Weiss conditional-density theorem and broken-phase `λ_1→0`), its proof and exact rational sub-checks: `PROVED`; the Curie-Weiss family as counterexample to a dimension-free local-conditional barrier: `COUNTEREXAMPLE` (abstract probability model). Theorem 3.1 (smooth full-support rotor/XY conditional-density theorem and explicit `β=10` `λ_1` bound): `PROVED`; the smooth rotor family as counterexample: `COUNTEREXAMPLE` (abstract smooth full-support probability model). Corollary that local one-site conditional boundedness does not imply a dimension-free all-observable resampling-Poincaré bound: `PROVED` (logic). Fixed-`β` numerical tables and finite Decimal evaluations: `NUMERICAL` support to proved theorems. Actual 4D SU(2) Wilson `(GC*_1)/(CD-poly-W)/(CD-subexp-subseq-W)/(SVG-W)`, mass gap, existence, Clay problem: `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
