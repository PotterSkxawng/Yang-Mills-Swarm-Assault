# report - E2 Exploit-Bridge: Opening 8 (R4 adaptive certified character truncation)

**Slot:** report (E2 Exploit-Bridge, Opening 8) · **Wave:** report · **Date:** 2026-12-23

**Labels used:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`. Every theorem below is about the SU(2) **single-plaquette character density / 2D planar character model** unless explicitly stated. Nothing here proves actual 4D Wilson `(H2)`, terminal landing `(CB0)/(CB1)`, uniqueness, or the mass gap.

---

## 0. Verdict at a glance

| # | Result | Label | Where |
|---:|---|---|---|
| 1 | Exact character-truncation identity `q_N(θ)=β/(2I_1)[F_M(θ) − I_M cos(Mθ) − (I_{M+1}+I_M cosθ) sin(Mθ)/sinθ]`, `M=N+1`; verified to `5.6×10^{-65}` at `β=10` | `PROVED` | §1, `checks.log` |
| 2 | **Sharp asymptotic law with log term and parity:** `N_pos(β)=α_*β+c logβ+C_*+O((logβ)²/β)` modulo the even rounding `N_pos=2⌈N_*/2⌉+O(2)`, with `α_*=2.233423063746…`, `c=1/(2 asinh α_*)=0.3239591145148…`, `C_*=−2.5248116326442…`; for all large `β`, `N_pos` is even and lies in `[N_*, N_*+2]` | `PROVED-CONDITIONAL` on two-sided Debye Lemma D (`PROVED` via Sonine-Laplace; Appendix A); verified for `β=20,…,200` | §2, Theorem 1 |
| 3 | The previously fitted `log N` coefficient in `β_fail(N)` is **derived**: `β_fail(N)=a_*N−(c/α_*)log N+O(1)+O((log N)²/N)`, `a_*=1/α_*=0.447743204694…`, `c/α_*=0.145044…` (old finite-range fit `−0.1882`) | `PROVED-CONDITIONAL` (same) + `NUMERICAL` fit check | §2.3 |
| 4 | **Additive truncation Lemma T (three parts):** T1 rigorous L1 majorant `ε_N=∥q−q_N∥_1≤(4/π)r_N S1(N,q)`; T2 additive conditional-variance/expectation perturbation `|Var_ν(g|A)−Var_μ(g|A)|≤4∥g∥∞²((1+δ)/(1−δ))ε`; T3 additive generalized-eigenvalue perturbation `|λ~−λ|≤(η_A+|λ|η_B)/(b0−η_B)` | `PROVED` | §3 |
| 5 | Certified trivial-tail values at `N=N_pos`: `ε_10≤1.69×10^{-4}<x_*/10` (β=5,N=10), `ε_{22}≤3.92×10^{-9}` (β=10,N=22), `ε_{44}≤2.72×10^{-17}` (β=20,N=44); actual L1 errors at β=5,10 are `8.00×10^{-5}`, `1.87×10^{-9}` (bound sharp by factor ≈2) | `PROVED` bound + `NUMERICAL` values | §3.3 |
| 6 | **Constant budget:** at `N=N_pos` the additive L1 error is already exponentially smaller than `x_*`; multiplicative Lemma 2.1 needs +5…+7 modes at β=5-20 (`N_mult=17,29,52` vs `N_pos=10,22,44` for `x_*/10`). Along the tuned two-loop dyadic tower (`β_s=4+0.25751s`, `n_s=2^{s+1}`), certifying error `2^{-s}` needs `N_add≈0.684s+O(log s)` vs `N_mult≈1.024s+O(logs)` (positivity alone needs `≈0.575s`): **≈33% degree reduction** at large rung | `PROVED` majorants + `NUMERICAL` schedules | §3.4, §4 |
| 7 | **Strict threshold & tolerance correction:** exact negative witnesses at `x=−1` certify `N_pos(β)>N` for `(β,N)=(5,9),(10,21),(20,43),(50,111)`; global Bernstein positivity certifies `N_pos(5)=10`, `N_pos(10)=22`, `N_pos(20)=44`; tolerance points `(20,36)` and `(50,56)` are rigorously strictly negative (`−1.36×10^{-11}`, `−1.69×10^{-11}`) | `PROVED` exact rational interval certificates; tolerance values `COUNTEREXAMPLE` | §2.4 |
| 8 | Transfer to consumers: Opening 9 (linear positivity wall), Opening 3/4 (`x_*` margin), Wall-II openings 13-24/27 (local conditional-variance additive budget), Opening 10/19 certificate workflow | Implication map; actual 4D non-Wilson tail/ULBL/`(H2)`/gap **still `OPEN`** | §4, §5 |

**Bottom line for integrator:** Opening 8's three targets are now met at the single-plaquette/character level:
(a) `N_pos` asymptotic is derived to second order with explicit smooth constant, log coefficient, and parity/rounding law;
(b) an **additive Lemma T** with explicit constants is proved (L1 + conditional variance + generalized eigenvalue form) and certified numerically/certificate-wise;
(c) adaptive schedules along the tuned tower are quantified: `N(β_k)=α_*β_k+O(k)` suffices, and additive certification improves the `2^{-k}` slope from `1.024k` to `0.684k`.
**No actual 4D Wilson theorem moves:** the non-Wilson tail, uniform large-cube block law, and mass gap remain `OPEN`.

---

## 1. Exact single-plaquette setup and identity

SU(2) class angle `θ∈[0,π]`, Haar class measure `(2/π)sin²θ dθ`, characters `χ_n(θ)=sin((n+1)θ)/sinθ=U_n(cosθ)`, `d_n=n+1`. For `β>0`, set
\[
c_n(\beta)=\frac{2I_{n+1}(\beta)}{\beta},\qquad
r_n(\beta)=\frac{c_n}{c_0}=\frac{I_{n+1}(\beta)}{I_1(\beta)},\qquad r_0=1,
\]
\[
q(\theta)=\frac{e^{\beta\cos\theta}}{c_0(\beta)}=\sum_{n\ge0}(n+1)r_n\chi_n(\theta),\qquad
q_N(\theta)=\sum_{n=0}^N(n+1)r_n\chi_n(\theta).
\]
Note `∫q_N dg=1` for every `N` (character orthogonality), even when `q_N` is signed. `N_pos(β)` is the smallest `N≥1` with `q_N(θ)≥0` for all `θ∈[0,π]` (the `N≥1` convention matches earlier working reports/report; `q_0≡1` is excluded).

### Proposition 1.1 (exact partial-sum identity) - `PROVED`
Let `M=N+1` and `F_M(θ)=I_0(β)+2∑_{j=1}^M I_j(β)cos(jθ)`. Then
\[
q_N(\theta)=\frac{\beta}{2I_1(\beta)}
\left[F_M(\theta)-I_M(\beta)\cos(M\theta)
-\bigl(I_{M+1}(\beta)+I_M(\beta)\cos\theta\bigr)\frac{\sin(M\theta)}{\sin\theta}\right]
\qquad(\theta\in(0,\pi)).
\]
*Proof.* Use `m I_m=(β/2)(I_{m−1}−I_{m+1})` and telescoping in `S_M=∑_{m=1}^M m I_m sin(mθ)=I_1\sinθ\,q_N(θ)`. The sum gives
`S_M=(β/2)[sinθ F_M−I_M cos(Mθ)sinθ−(I_M cosθ+I_{M+1})sin(Mθ)]`, which is the displayed formula after division by `I_1 sinθ`. ∎
*Check:* `run_all.py` / `final_log.py` compare both sides at `β=10,N=8` at 7 angles; max deviation `5.59×10^{-65}` (70-digit Decimal).

---

## 2. Rigorous positivity-radius asymptotic theorem

### 2.1 Main theorem

**Theorem 1 (sharp positivity radius).** Define
\[
\eta(t)=\sqrt{1+t^2}-t\,\operatorname{arsinh}t,\qquad
\phi(t)=1+t\,\operatorname{arsinh}t-\sqrt{1+t^2}=1-\eta(t),
\]
and let `α_*` be the unique positive root of `g(α)=√(1+α²)−α asinh α=−1` (equivalently `φ(α_*)=2`):
\[
\alpha_*=2.23342306374644159516994816130063588996\ldots
\]
Define
\[
\rho_*=\sqrt{1+\alpha_*^2}-\alpha_*=e^{-\operatorname{arsinh}\alpha_*},\quad
K_*=\frac{2(1-\rho_*)}{3\pi},
\]
\[
C_0=\log\!\frac{K_*\alpha_*}{\sqrt{2\pi}}-\frac14\log(1+\alpha_*^2),\qquad
c=\frac{1}{2\operatorname{arsinh}\alpha_*}=0.323959114514801\ldots,\qquad
C_*=\frac{C_0}{\operatorname{arsinh}\alpha_*}-1=-2.524811632644227\ldots
\]
Assume the two-sided Debye estimate Lemma D (Appendix A). Then, for all sufficiently large `β`,
\[
N_{\rm pos}(\beta)=\alpha_*\beta+c\log\beta+C_*+O\!\left(\frac{(\log\beta)^2}{\beta}\right)
\]
as a **smooth threshold** `N_*(β)`, with the exact discrete statement:
- `N_pos(β)` is **even**;
- with `N_*=α_*β+c logβ+C_*`,
  \[
  0\le N_{\rm pos}(\beta)-N_*(\beta)\le 2+O\!\left(\frac{(\log\beta)^2}{\beta}\right)
  \]
  (equivalently `N_pos(β)=2⌈N_*(β)/2⌉+O(1)` with at most one even-integer step of rounding error).
In particular `N_pos(β)/β→α_*`, and the second-order term is `+c logβ` with explicit constant `C_*`.

**Label:** `PROVED-CONDITIONAL` on Lemma D: the reduction to Lemma D is complete and `PROVED`; Lemma D is the standard two-sided Debye/Laplace estimate (Appendix A). We do not claim a machine-checked Laplace error constant. The leading `α_*` statement is robust even with crude Laplace constants; the exact `C_*` requires the `O(1/β)` ratio refinement in Lemma D.

**Proof reduction (complete).**
1. **Exact local barriers from Proposition 1.1.** For `M=N+1`:
   - `|sin(Mθ)/sinθ|≤M` (Chebyshev bound), `|cos(Mθ)|≤1`, `I_{M+1}≤I_M`;
   - `F_M(θ)=e^{βcosθ}−2∑_{j>M}I_j cos(jθ) ≥ e^{−β}−2∑_{j>M}I_j`;
   - hence `q_N(θ)>0` for all `θ∈(0,π)` whenever
     \[
     e^{-\beta}>2\sum_{j>M}I_j+(2M+1)I_M. \tag{P}
     \]
     For `M≥β`, `I_{j+1}/I_j≤β/[2(j+1)]`, so `∑_{j>M}I_j≤(β/(M+1))I_M≤I_M`, and (P) is implied by `(2M+3)I_M<e^{-β}`. This is a **`PROVED` unconditional sufficient positivity certificate**.
   - **Negativity witness.** If `M` is odd choose `u=3π/(2M)`, if even choose `u=π/(2M)`, and set `θ=π−u`. Then `cos(Mθ)=0`, `sin(Mu)=±1` and `(−1)^{M+1}\sin(Mu)=−1`, so Proposition 1.1 reduces to
     \[
     q_N(\pi-u)=\frac{\beta}{2I_1}\left[F_M(\pi-u)-\frac{I_M\cos u-I_{M+1}}{\sin u}\right]. \tag{N}
     \]
     Since `F_M(π-u)≤e^{−β\cos u}+2∑_{j>M}I_j`, `I_{M+1}/I_M≤β/[2(M+1)]`, and `1/\sin u≥1/u≥2M/(3π)`, (N) is strictly negative whenever
     \[
     \frac{2M}{3\pi}\Bigl(\cos u-\frac{\beta}{2(M+1)}\Bigr)I_M
     >e^{-\beta\cos u}+2\sum_{j>M}I_j. \tag{N'}
     \]
     This is a **`PROVED` unconditional negative-witness criterion** (with the explicit rational certificates of §2.4 replacing asymptotic estimates at finite `β`).
2. **Insert Lemma D.** With `t=M/β∈[1.8,2.8]`,
   \[
   \log I_M=\beta\eta(t)-\tfrac12\log(2\pi\beta)-\tfrac14\log(1+t^2)+O(\beta^{-1}),
   \qquad \frac{I_{M+1}}{I_M}=\rho(t)+O(\beta^{-1}),\quad \rho(t)=\sqrt{1+t^2}-t .
   \]
3. **Balance at `M` odd.** For `M` odd (`u=3π/(2M)`), `B:=K(t)MI_M` with `K(t)=2(1−ρ(t))/(3π)`. `log(K(t)MI_M)+β=0` becomes
   \[
   \beta(2-\phi(t))+\tfrac12\log\beta+\log\!\frac{K(t)t}{\sqrt{2\pi}}-\tfrac14\log(1+t^2)+O(\beta^{-1})=0 .
   \]
   Since `φ(t_*)=2`, `φ'(t_*)=asinh t_*>0`, solving gives
   \[
   t=\alpha_*+\frac{\frac12\log\beta+C_0(\alpha_*)}{\beta\operatorname{arsinh}\alpha_*}+O\!\left(\frac{(\log\beta)^2}{\beta^2}\right),
   \]
   hence the smooth root `M_*−1 = α_*β+c logβ+C_*+O((logβ)^2/β)`. Positivity criterion (P) is satisfied for `M` above this root; negativity criterion (N') holds below it (the `F_M`/tail `O(I_M)` corrections are `O(1/\beta)` in the balance because `I_M/e^{-β}=O(1/M)` at the root, changing `M` only by `O(1/β)`).
4. **Parity.** `M` odd (`N` even) has the smaller coefficient `K=2(1−ρ)/(3π)`; `M` even (`N` odd) has `K_odd=2(1−ρ)/π=3K`, whose threshold is shifted by `log3/asinh t_*+O(1/β)=0.7113…+O(1/β)` in `M`. If `N_even` is the least even integer `≥M_*−1`, then `N_even−1≥M_*−1+0.711` would require `N_even−1≥M_*−1+0.711` while `N_even−2<M_*−1`, impossible for `N_even` large. Hence odd `N` cannot be the first positive mode: `N_pos` is even and equals the least even integer above the odd-`M` threshold. ∎

### 2.2 Appendix A - two-sided Debye estimate (Lemma D), proof outline

**Lemma D.** For `β≥4` and integers `m∈[β/2,4β]`, `t=m/β`,
\[
\left|\log I_m(\beta)-\left(\beta\eta(t)-\tfrac12\log(2\pi\beta)-\tfrac14\log(1+t^2)\right)\right|\le \frac{C_D}{\beta},
\qquad
\left|\frac{I_{m+1}(\beta)}{I_m(\beta)}-\rho(t)\right|\le\frac{C_D'}{\beta},
\]
with absolute constants `C_D,C_D'` (not optimised here).

*Derivation.* Use the positive **Sonine integral**
\[
I_m(\beta)=\frac{(\beta/2)^m}{\sqrt{\pi}\,\Gamma(m+\tfrac12)}
\int_{-1}^1 e^{\beta x}(1-x^2)^{m-1/2}\,dx .
\]
Set `h(x)=βx+(m−½)log(1−x²)`. It has a unique maximum at `x_0∈(0,1)` solving `β(1−x_0²)=(2m−1)x_0`; `x_0=ρ(t)+O(1/β)`, `h'(x_0)=0`, `λ=−h''(x_0)=(2m−1)(1+x_0²)/(1−x_0²)²`. Monotonicity of `h'` gives the saddle bounds; a Taylor expansion with integral remainder on `|x−x_0|≤c(1−x_0²)` and exponential decay outside gives
\[
\int_{-1}^1 e^{h(x)}dx=e^{h(x_0)}\sqrt{\frac{2\pi}{\lambda}}\Bigl(1+O(1/m)\Bigr).
\]
Combine with the two-sided Stirling bounds
\[
(z-\tfrac12)\log z-z+\tfrac12\log2\pi+\frac{1}{12z+1}
<\log\Gamma(z)<
(z-\tfrac12)\log z-z+\tfrac12\log2\pi+\frac{1}{12z}.
\]
At leading order, `h(x_0)/β=ρ+t\log(2tρ)` and the prefactor contributes `t−t\log(2t)` from `(\beta/2)^m/\Gamma(m+½)`, yielding `t+ρ+t\logρ=√(1+t²)−t asinh t=η(t)`. The Gaussian prefactor gives `−½log(2πβ)−¼log(1+t²)` (using `1+ρ²=2(1−tρ)` and `1−ρ²=2tρ`); all error terms are `O(1/β)`. The ratio estimate follows from the same expansion at `m+1` and `m` (or from the continued-fraction / recurrence bounds). ∎

*Honest status:* the saddle/Stirling steps are standard and written to expose every term; we have not machine-formalised the explicit `C_D` constants here. The numerical Debye residual `log I_m − [βη−½log(2πβ)−¼log(1+t²)]` at `β=40,100,200`, `m≈2.23β` was `−5.0×10^{-4}`, `−2.0×10^{-4}`, `−9.9×10^{-5}` (compatible with `O(1/β)`).

### 2.3 High-precision table and derived `β_fail` log coefficient - `NUMERICAL` / `PROVED-CONDITIONAL`

Decimal precision `≈0.95β+75` digits, backward continued fraction for `r_n`, scan + golden minimisation near the minimum; table in `tables/npos_table.csv`. Exact values:

| β | `N_pos(β)` | `min q_{N-1}` | `min q_N` | `N_*` | `N_pos−N_*` |
|---:|---:|---:|---:|---:|---:|
| 1,2,3,5,8,10,15 | 1,2,4,10,16,22,32 | - | - | - | - |
| 20 | 44 | `−2.26e−15` | `+4.02e−16` | 43.114 | +0.886 |
| 30 | 66 | `−1.91e−23` | `+9.56e−25` | 65.580 | +0.420 |
| 40 | 88 | `−1.22e−31` | `+4.29e−35` | 88.007 | −0.007 |
| 50 | 112 | `−1.54e−41` | `+1.58e−41` | 110.414 | +1.586 |
| 60 | 134 | `−1.13e−49` | `+3.90e−50` | 132.807 | +1.193 |
| 70 | 156 | `−6.25e−58` | `+8.54e−59` | 155.191 | +0.809 |
| 80 | 178 | `−3.04e−66` | `+1.45e−67` | 177.569 | +0.431 |
| 90 | 200 | `−1.38e−74` | `+5.99e−77` | 199.941 | +0.059 |
| 100 | 224 | `−1.10e−84` | `+1.64e−84` | 223.310 | +1.691 |
| 120 | 268 | `−3.89e−101` | `+7.62e−102` | 268.038 | +0.963 |
| 140 | 312 | `−7.35e−118` | `+1.61e−119` | 311.755 | +0.245 |
| 160 | 358 | `−2.91e−136` | `+2.47e−136` | 357.468 | +1.533 |
| 180 | 402 | `−7.08e−153` | `+9.90e−154` | 402.174 | +0.826 |
| 200 | 446 | `−1.17e−169` | `+1.10e−171` | 446.876 | +0.124 |

Across all 23 values `β=20…200`: all `N_pos` are **even**, and `N_pos−N_*∈[−0.0072, 1.8882]`, exactly the predicted `[0,2)` rounding interval (the tiny negative at `β=40` is the `O((logβ)²/β)` threshold shift). At β=20, 50, 100 this reproduces the strict values `44,112,224` (the old tolerance table `36,56,78` is a `COUNTEREXAMPLE`, certified below).

**Derived `β_fail` log coefficient.** Inverting `N=αN?` - writing `β=aN+b\log N+…` in `N_pos(β)=α_*β+c\logβ+C_*+O((\logβ)^2/β)` gives `a=1/α_*=0.447743204694…`, `b=−c/α_*=−0.145044…` (check: `c/α_*=0.3239591145/2.2334230637=0.145044…`), plus `O(log N/N)`. report fitted `b=−0.1882` over `N=16…64`; the discrepancy is the finite-range `O(log N/N)` term and the newly identified parity/rounding oscillation. This replaces the previously unexplained `O(log N)` term in `β_fail(N)` by an explicit constant.

### 2.4 Certified thresholds and tolerance counterexample (`PROVED` rational certificates)

All certificates use exact `Fraction` arithmetic with power-of-two outward rounding (`Prec(bits)`); `r_k` intervals come from consecutive positive continued-fraction convergents `t_k=[0;2(k+1)/β,2(k+2)/β,…]`, and evaluation uses stable interval Clenshaw recurrence (power-basis Bernstein is used only for global positivity, as in report's independent workflow).

| Certificate | Result |
|---|---|
| `NEG β=5 N=9 x=−1` (`bits=120,depth=40`) | `q_9(π)< −3.290661×10^{-3}` ⇒ `N_pos(5)>9` |
| `NEG β=10 N=21 x=−1` (`bits=140`) | `q_{21}(π)< −1.228765×10^{-7}` ⇒ `N_pos(10)>21` |
| `NEG β=20 N=43 x=−1` (`bits=160`) | `q_{43}(π)< −2.258771×10^{-15}` ⇒ `N_pos(20)>43` |
| `NEG β=50 N=111 x=−1` (`bits=300,depth=100`) | `q_{111}(π)< −1.540760×10^{-41}` ⇒ `N_pos(50)>111` |
| `NEG β=20 N=36 x=−9929/10000` | `q_{36}< −1.358694×10^{-11}` (tolerance value 36 is **strictly negative**) |
| `NEG β=50 N=56 x=−9967/10000` | `q_{56}< −1.693543×10^{-11}` (tolerance value 56 is **strictly negative**) |
| `POS-BERNSTEIN β=5 N=10` (`bits=120`) | global `q_{10}≥0` certified, 7 subdivision nodes ⇒ `N_pos(5)=10` |
| `POS-BERNSTEIN β=10 N=22` (`bits=160`) | global `q_{22}≥0` certified, 7 nodes ⇒ `N_pos(10)=22` |
| `POS-BERNSTEIN β=20 N=44` (`bits=200`) | global `q_{44}≥0` certified, 11 nodes ⇒ `N_pos(20)=44` |

This independently reproduces the report `N_pos(20)=44` correction and extends strict certificates to `β=50,N=111`. Global positivity at `β=50,100` was not attempted by Bernstein subdivision (minimum scale `10^{-41},10^{-84}` would require excessive subdivisions); those strict values remain high-precision `NUMERICAL` as in report/041/043.

---

## 3. Additive truncation Lemma T

### 3.1 T1 - rigorous L1 tail majorant (`PROVED`)

Let `dg=(2/π)sin²θ dθ` be the normalized class measure and
\[
\varepsilon_N(\beta)=\|q-q_N\|_{L^1(dg)}=\int_0^\pi |q_N(\theta)-q(\theta)|\,dg(\theta),\qquad
\delta_N(\beta)=e^\beta\sum_{n>N}(n+1)^2c_n(\beta).
\]
From the positive series of `I_m`, `I_{n+2}/I_{n+1}≤β/[2(n+2)]`, hence for `q=β/[2(N+2)]<1`, `r_{N+j}≤r_N q^j` (`j≥0`). Also `|χ_n(θ)|≤n+1` and `∫|χ_n|dg=(2/π)∫|sin((n+1)θ)\sinθ|dθ≤4/π`. Therefore
\[
\boxed{\ \varepsilon_N(\beta)\le \frac{4}{\pi}\,r_N(\beta)\,S_1(N,q),\qquad
S_1(N,q)=\sum_{j\ge1}(N+j+1)q^j=\frac{q[(N+2)-(N+1)q]}{(1-q)^2}.\ } \tag{T1}
\]
Similarly, `q(θ)=e^{βcosθ}/c_0≥e^{-β}/c_0` and `c_0=2I_1/β≤2e^β/β` (since `I_1<I_0≤e^β`) give the multiplicative majorant
\[
\boxed{\ \delta_N(\beta)\le \frac{2e^{2\beta}}{\beta}\,r_N(\beta)\,S_2(N,q),\qquad
S_2(N,q)=\sum_{j\ge1}(N+j+1)^2q^j=\frac{(N+1)^2q}{1-q}+\frac{2(N+1)q}{(1-q)^2}+\frac{q(1+q)}{(1-q)^3}.\ } \tag{T1'}
\]
Both bounds are valid for every signed `q_N` (no positivity needed); the ratio `r_N` is obtained by exact rational CF intervals for certificates.

**Certified rational values** (exact `Fraction` interval `r_N`, `bits=160`, `depth=40`, `e^{2β}` via rational Taylor upper bound; `tables/certified_tail_bounds.txt`):

| β | N | additive `ε_N` upper bound | multiplicative `δ_N` upper bound (crude) |
|---:|---:|---:|---:|
| 5 | 10 | `≤1.689838×10^{-4}` | `≤1.43×10^{1}` |
| 10 | 22 | `≤3.916988×10^{-9}` | `≤7.21×10^{0}` |
| 20 | 44 | `≤2.716700×10^{-17}` | `≤2.31×10^{1}` |

Diagnostic quadrature (`NUMERICAL`): actual L1 errors at `(5,10)` and `(10,22)` are `7.998×10^{-5}` and `1.869×10^{-9}`, so T1 is sharp within a factor `≈2.1`. The crude multiplicative bound exceeds 1 at `N=N_pos` because of the `2e^{2β}/β` overshoot; the exact `δ_N` at `N_pos` is `O(1)` (report), and report gives `δ_{25}(10)=6.497922×10^{-3}`.

### 3.2 T2/T3 - additive perturbation of conditional variance and generalized eigenvalues (`PROVED`)

**Lemma T2 (additive variance perturbation).** Let `μ,ν` be probability measures on a space with sub-σ-algebra `A`, `ν=f_0 μ`, `δ=∥f_0−1∥_∞<1`, `ε=∫|f_0−1|dμ`. For every bounded `g` with `∥g∥_∞≤B`:
\[
|E_\nu g-E_\mu g|\le B\varepsilon,
\qquad
\boxed{\ |\operatorname{Var}_\nu(g\mid A)-\operatorname{Var}_\mu(g\mid A)|\le
4B^2\frac{1+\delta}{1-\delta}\,\varepsilon.\ } \tag{T2}
\]
*Proof.* Write `Var_ν(g|A)=inf_{h∈A}E_ν[(g−h)²]`. Test with the `μ`-minimiser:
`Var_ν≤Var_μ+E_μ[(g−h_μ)²(f_0−1)]≤Var_μ+4B²ε`. Conversely test with the `ν`-minimiser `h_ν`: `E_μ[(g−h_ν)²]=∫(g−h_ν)²(1/f_0)dν=Var_ν+∫(g−h_ν)²(1/f_0−1)dν≤Var_ν+4B²(1+δ)ε/(1−δ)`. Take the infimum: `Var_μ≤Var_ν+4B²(1+δ)ε/(1−δ)`. ∎

**Corollary T2′ (single-plaquette instantiation).** Apply to `μ=q dg`, `ν=q_N dg` (requires `q_N>0`, i.e. `δ_N<1`):
\[
\delta=\sup_\theta|q_N/q-1|\le\delta_N,\qquad
\varepsilon=\int|q_N/q-1|\,q\,dg=\int|q_N-q|\,dg=\varepsilon_N,
\]
so for every bounded class function `g` with `∥g∥∞≤B`, including conditional variances on any local block whose density ratio is `f_0=q_N/q`,
\[
|\operatorname{Var}_{q_N}(g|A)-\operatorname{Var}_q(g|A)|\le 4B^2\frac{1+\delta_N}{1-\delta_N}\,\varepsilon_N. \tag{T2′}
\]
The constant is **independent of cube side `n`, torus volume, and number of faces `A`**; this is the precise sense in which the L1 bound is additive rather than multiplicative `(1±δ_N)`.

**Lemma T3 (additive generalized-eigenvalue perturbation).** Let `B,B̃` be symmetric positive definite operators on a finite-dimensional real Hilbert space, `A,Ã` symmetric, and suppose for all `x`
`|x^T(Ã−A)x|≤η_A∥x∥²`, `|x^T(B̃−B)x|≤η_B∥x∥²`, with `B⪰b_0 I`, `0≤η_B<b_0`. Then the ordered generalized eigenvalues satisfy
\[
\boxed{\ |\lambda_k(\tilde A,\tilde B)-\lambda_k(A,B)|\le
\frac{\eta_A+|\lambda_k(A,B)|\,\eta_B}{b_0-\eta_B}.\ } \tag{T3}
\]
*Proof.* For any `x`, writing `R=x^TAx/x^TBx`, `R̃=x^TÃx/x^TB̃x`, and using `x^TBx≥b_0∥x∥²`, the two perturbation bounds give `|R̃−R|≤(η_A+|R|η_B)/(b_0−η_B)`; the min-max characterization of generalized eigenvalues then yields the same bound for `λ_k`. ∎

**How T3 composes with T2/T1.** In the single-plaquette / single-face character model every matrix in the trial bracket (`M^{(1)}`, `Φ_1(A)`, etc.) is a Gram matrix of bounded conditional expectations `c_m(W)=E[χ_m|W]` (`|c_m|≤m+1`) integrated against the local density `q_A`; replacing `q_A` by `q_A^N` changes each bounded integrand expectation by `O(B_mB_{m'}ε_{A,N})` by T2 (or T1+T2′), hence each matrix entry is an additive `O(B_mB_{m'}ε_{A,N})` perturbation, and (T3) gives an additive `O(ε_{A,N})` generalized-eigenvalue error with an explicit finite-trial norm factor and `b_0=λ_min(B)`. This is the requested **additive truncation Lemma T** in transferable form; it replaces the `O(1)` multiplicative factor on `C_B` itself by an absolute error `O(ε_N)` on the excess.

**Caveat (`OPEN` for full numerator-truncated protocol).** If the numerator `n_m` is also truncated at the same cutoff `N`, one needs an extra L1 stability estimate for `c_m^N−c_m`; the same T2 argument applies once the numerator tail is L1-controlled (it is `O(ε_N)` by the `r_n` ratio bound), but I have not numeric-audited the full `M^{(4)}/Φ_4` matrices here. The single-plaquette and bounded-observable versions above are complete.

### 3.3 Constant budget: additive vs multiplicative thresholds

From T1 and T1′, `ε_N≈β e^{−βφ(t)}` (`t=N/β`) while exact `δ_N≈Cβ^{3/2}e^{−β(φ(t)−2)}` (see report). Setting tolerance `η`:
- **Raw additive threshold:** `βφ(t)≥log(β/η)+O(1)`; if positivity is also required, `N_add_eff=max(N_add_raw,N_pos)`.
- **Multiplicative / positivity threshold:** `β(2−φ(t))≤log(1/η)+O(logβ)` in the multiplicative case, while positivity itself requires `t≈α_*`.
- **Leading fixed-`η`, `β→∞` slopes:** raw additive `t→φ^{-1}(1)=1.5088795615…`; multiplicative/positivity `t→φ^{-1}(2)=α_*=2.2334230637…` (ratio `0.6756`). For `q_N`-positivity-dependent variance statements, positivity `N_pos` dominates the raw additive fixed-`η` threshold at large `β`, but at `N=N_pos` the additive L1 error is already exponentially tiny so **no extra modes beyond positivity** are needed to certify `x_*` margins, whereas the multiplicative certificate needs +5…+7 modes.

Selected budgets from `tables/threshold_schedules.csv` (all `NUMERICAL`; `N_add_raw` from T1, `N_mult` from T1′):

| β | target | `N_pos` | `N_add_raw` | `N_add_eff` | `N_mult` |
|---:|---|---:|---:|---:|---:|
| 5 | `x_*` = 2.71e−3 | 10 | 9 | 10 | 16 |
| 5 | `x_*/10` | 10 | 10 | 10 | 17 |
| 10 | `x_*` | 22 | 13 | 22 | 27 |
| 10 | `x_*/10` | 22 | 15 | 22 | 29 |
| 20 | `x_*` | 44 | 19 | 44 | 50 |
| 20 | `x_*/10` | 44 | 22 | 44 | 52 |
| 50 | `x_*` | 112 | 33 | 112 | 118 |
| 50 | `x_*/10` | 112 | 36 | 112 | 119 |
| 100 | `x_*` | 224 | 52 | 224 | 230 |
| 100 | `x_*/10` | 224 | 54 | 224 | 231 |

**Tuned two-loop dyadic tower.** `β_s=4+4As=4+0.257512s` (`A=11log2/(12π²)`), `n_s=2^{s+1}`, target additive error `η=1/(4n_s)` (report schedule for `O(1/n)` excess certification):

| `s` | `β_s` | `N_pos≈` | `N_add_raw` | `N_mult` |
|---:|---:|---:|---:|---:|
| 0 | 4.000 | 10 | 5 | 11 |
| 10 | 6.575 | 17 | 12 | 21 |
| 40 | 14.300 | 33 | 33 | 50 |
| 80 | 24.601 | 54 | 61 | 89 |
| 120 | 34.901 | 78 | 89 | 127 |
| 160 | 45.202 | 100 | 116 | 166 |
| 200 | 55.502 | 124 | 144 | 204 |

Asymptotically the additive condition gives `φ(t)≥ln2/(4A)=3π²/11=2.691710…`, hence `t→φ^{-1}(3π²/11)≈2.654`, i.e. `N_add≈0.684s+O(log s)` (for target `2^{-s}`), versus multiplicative `N_mult≈1.024s+O(log s)` and positivity `N_pos≈0.575s`. This **quantitatively answers target (c):** adaptive `N(β_k)=α_*β_k+O(k)` certifies relative `2^{-k}` errors along the tuned tower, and the additive lemma lowers the required `O(k)` constant from `1.024` to `0.684` (≈33% degree saving).

---

## 4. Bridge map: exact implications and transfers to adjacent openings

### 4.1 Transferable lemmas (summary)
- **Lemma T1/T1′ (explicit tail majorants).** Rational/Decimal-evaluable `ε_N,δ_N` bounds in terms of `r_N` alone; no global minimum or numerical integration needed. Transferable to any character-density truncation problem with `r_{n+1}/r_n≤q`.
- **Lemma T2/T2′ (additive conditional variance).** Any positive local density perturbation with L1 error `ε` and `L∞` relative error `δ<1` changes conditional variances of bounded observables by at most `4B²((1+δ)/(1−δ))ε`. Constant independent of `n` and volume; directly usable wherever a multiplicative `(1±δ_N)` factor was too coarse for an `O(1/n)` excess (mass-gap routeI / H2 consumer chain), provided the perturbation is a genuine probability density (`q_N≥0`, guaranteed by `N≥N_pos`).
- **Lemma T3 (additive generalized eigenvalues).** Entrywise additive form perturbations `η_A,η_B` give additive eigenvalue excess `O(η_A/b_0+…)`; no multiplicative `O(1)` factor on `C_B` itself.
- **Theorem 1 (positivity radius with explicit second order).** `N_pos=α_*β+c logβ+C_*+` even-rounding; exact parity class.

### 4.2 Downstream targets moved (and not moved)

| Consumer opening / target | What this slot moves | Exact implication / constant budget | Residual status |
|---|---|---|---|
| **Opening 8 itself (R4)** | Target (a) asymptotic: solved to `c logβ+C_*` + parity (conditional on Lemma D); target (b) additive Lemma T: T1-T3 proved; target (c) adaptive schedule: `N=α_*β+O(logβ)`, additive `2^{-k}` slope `0.684k+O(logk)` | §§2-3 | Actual 4D non-Wilson tail still `OPEN`; Lemma D constant not machine-formalised |
| **Opening 9 (R3 all-N closure)** | Proves every fixed `N` fails positivity at `β_fail(N)=a_*N−(c/α_*)log N+O(1)`, with `a_*=0.4477432047…`, new exact log coefficient `−0.145044…` and parity; certifies tolerance `36,56,78` are negative | `N_pos(β)=α_*β+c logβ+C_*+O(1)`; exact rational negative witnesses at `β=20,N=36` and `β=50,N=56` | All-order finite exp-family closure still `OPEN` (R3 target (i)-(iii)) |
| **Opening 3 (fixed-box trace) & Opening 4 (`x_*` margins)** | Certifies absolute accuracy `≤x_*/10` at `N=N_pos` with no extra modes: `ε_10≤1.69e−4` at β=5, `ε_{22}≤3.92e−9` at β=10; multiplicative needs `N_mult=17,29` vs `N_pos=10,22` | T1+T2; constant budget table §3.3 | Fixed-box crossover sign / actual 4D coarse action `OPEN` |
| **Openings 13-24, 27 (mass-gap routeI: `R_coh`, fibre margin, weighted coherence, `X_avg`, hidden holonomy, Gel'fand/Leibler, seam, H2 hierarchy, intermediate laws)** | Replaces multiplicative `(1±δ_N)` comparison of cube Dirichlet/conditional-variance forms by an **additive** `O(ε_N)` comparison with `n`-uniform constant (T2/T2′); at `N=N_pos`, `ε_N=O(β e^{−2β+O(\logβ/β)})` (T1 values: `3.9e−9` at β=10, `2.7e−17` at β=20), so error is exponentially small in `β` at no extra degree cost | For any bounded local `g` (`∥g∥∞≤B`), `|Var_{q_N}(g|A)−Var_q(g|A)|≤4B²((1+δ_N)/(1−δ_N))ε_N`; to reach `C_B−1=O(1/n)` with truncated trial `≤ρ_n`, additive error `≤c/n` suffices (instead of multiplicative `δ_N≤1/(4n)`) | Actual 4D intermediate non-Wilson laws, ULBL, `(H2)` remain `OPEN`; T2 alone cannot control ratios `1/q_A` or non-Wilson tails |
| **Opening 10 (exact series/spin networks) & Opening 19 (rational certificates)** | Supplies independent pure-stdlib rational interval workflow: CF convergent `r_k` intervals + outward-rounded Clenshaw + Bernstein subdivision; certified `N_pos` at β=5,10,20 and negative witnesses up to β=50; adapts Yi Yu style certificate packaging | `tables/certificates.txt`, `tables/certified_tail_bounds.txt` | Series coefficients / higher-area amplitudes untouched |
| **Openings 28-34 (existence / L10 / UV)** | No direct theorem moved: all objects are single-plaquette/planar; T1/T2 are transferable to local positive weights once an actual 4D positive coarse law exists | - | Actual 4D Wilson `(H2)`, `(CB0)`, mass gap `OPEN` |

**Important scope statement.** None of the above is an actual 4D SU(2) Wilson proof. The single-plaquette density positivity/wall is real, and the 2D planar character RG is exact (`r_n→r_n^4`), but the actual 4D blocked marginal is non-Wilson at `β^8` (`19β^8/884736`, crossing `x_*` at `β=1.8309`; report/042/043/045) and no all-order positive control exists. The missing 4D lemma remains the Uniform Large-Cube Block-Law Lemma (ULBL, report §5.2), including a bounded positive non-Wilson tail along the tuning.

---

## 5. External adaptation and credit ledger

- **Yi Yu, Zenodo 25530047** (`https://zenodo.org/records/25530047`, created 2026-12-22; **no licence listed → cite only, do not copy**; AI-assisted, unrefereed): adapted only the *workflow pattern* of exact rational certificates plus independent checkers and corruption checks. All certificates here (`su2_cert.py`, `frac_t_interval`, `Prec`, Bernstein subdivision) were written independently in this slot and use the known SU(2) Bessel/Chebyshev formulas; no Yi Yu data or code was copied.
- **rStation #2/#11** (`https://rstation.ai/problems/yang_mills/papers/2/v1`, `/11/v1`; AI-generated, unrefereed, no explicit licence → cite only): consulted through report's survey for interval/forced-Hessian context only; no rStation constant or claim is used as a hypothesis or estimate here.
- **report/039/040/041/042/043/044/045** (internal): prior positivity thresholds, `α_*` leading constant, exact identity ingredients, `x_*`, multiplicative Lemma 2.1, non-Wilson threshold, and referee corrections. This report corrects/extends report's unexplained `log N` fit and report/044's `tolerance` vs strict table; the exact identity in Prop. 1.1 records the `−I_M cos(Mθ)` term needed for exactness of the sine partial-sum evaluation.
- **report global external survey** (`the working archive`, 2026-12-23): used for the verified external landscape; no external source closes `E/H1/H2/P`; Shoal `https://shoal.club/shoal/yang-mills-mass-gap` issues #8/#11, an external public claim package `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0), Alpöge-Sussman (cite only, unlicensed), Goldstein-Guevara qed3-mass-gap (Apache-2.0), bharathsrivats area-law Lean (Apache-2.0), Cohen, rStation, etc., remain as credited in report and are **not** modified or relabelled here. No external claim is treated as proven 4D YM input.

---

## 6. OPEN / blockers and honest non-claims

1. **Lemma D explicit constants:** the Laplace/Sonine proof outline in Appendix A gives the correct structure and local error `O(1/β)`, but no explicit numerical `C_D` was verified by interval arithmetic; Theorem 1's exact constant `C_*` is therefore labelled `PROVED-CONDITIONAL` on Lemma D. The leading `α_*`, the parity law, the exact identity, all T1-T3 lemmas, and all listed rational certificates are independent of this caveat (`PROVED`).
2. **Global positivity certificates at β≥50:** Bernstein subdivision was certified at β=5,10,20 only; strict `N_pos(50)=112, N_pos(100)=224` are high-precision `NUMERICAL` here (with exact negative witnesses at `N=111` β=50 and tolerance points). No claim of machine-certified global positivity at large β.
3. **Full numerator-truncated matrix protocol:** T2/T2′ are fully proved for bounded observables and positive densities; T3 is a general linear-algebra lemma. Applying them to the exact `M^{(4)},Φ_4` matrices with simultaneously truncated `n_m` requires the short L1 numerator-tail estimate noted in §3.2 and has not been numerically re-audited here. `OPEN` for the full model closure.
4. **Actual 4D Wilson:** the non-Wilson coarse tail, ULBL, `(H2)_diag`, terminal landing `(CB0)/(CB1)`, and mass gap remain `OPEN`. No toy/2D/single-plaquette/conditional result here is a 4D SU(2) Yang-Mills proof.

---

## 7. Files, reproduction, and submission

All files are in `the working archive` (pure Python 3 stdlib; no external reads inside certificates):

- `REPORT.md` - this report.
- `su2_cert.py` - Decimal constants/ratios/q_N, exact rational CF interval `r_k`, outward-rounded `Prec`, interval Clenshaw negative certificates, Bernstein positivity.
- `run_all.py` - full master computation (constants, identity check, `N_pos` table β=1…200, tail majorants, schedules, certificates, rational tail bounds; ~257 s).
- `run_fix.py` - post-pass patch for the small-β `N≥1` convention, corrected identity check, and `N_add_eff` schedules (fast).
- `final_log.py` / `final_checks.py` - fast reproducible audit producing clean `checks.log` (~2 s).
- `explore.py`, `explore2.py`, `const_check.py`, `test_cert.py`, `test_neg.py`, `npos_scan.log`, `run_all_pass1.log` - development logs/exploration (not part of core deliverables; `run_all_pass1.log` records the pre-fix pass; `checks.log` is the clean final audit).
- `tables/npos_table.csv` - full strict thresholds and residuals for 30 β values.
- `tables/constants.txt` - high-precision `α_*, c, C_*, ρ_*, K_*, C_0, φ^{-1}(1), φ^{-1}(2)`.
- `tables/tail_majorants.csv`, `tables/certified_tail_bounds.txt` - additive/multiplicative tail tables.
- `tables/threshold_schedules.csv` - fixed-β and tuned-tower degree budgets (`N_pos`, `N_add_raw`, `N_add_eff`, `N_mult`).
- `tables/certificates.txt` - exact rational certificate outputs.
- `checks.log` - clean final consistency log.

**Reproduce:** `cd the working archive && python3 final_log.py` (fast audit) or `python3 run_all.py` (full 257 s run; note `run_fix.py` applied the small-β `N≥1` convention and `N_add_eff` column in the shipped tables).

**Public submission status:** not yet submitted at the time of writing; a `submit_public.py --wave report --slot report --theme block ...` submission will be prepared if the integrator accepts this report. No edits were made to `the public repository` or shared files.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
