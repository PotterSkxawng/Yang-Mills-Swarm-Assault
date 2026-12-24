# Exact finite-rank (CB1) threshold frontier and certified bridge-budget table

## Integrator card

- **Exact claims / labels.**
  1. **Finite-rank `(CB1)` frontier (`PROVED`, abstract positive-transfer class).** For a normalized positive transfer spectrum with at most `N` nonzero excited weights (`r_i>0`), `s=Σr_i^T`, `q=Σr_i^{2T}`, `X=log(1+s)`, `ψ=2X−log(1+q)`, Cauchy-Schwarz gives `s²/N≤q≤s²`, hence
     `g_N(X):=2X−log(1+(e^X−1)²/N) ≤ ψ ≤ 2X`, `g_N` strictly increasing on `[0,log2]`.
     For terminal bound `X_c≤x−δ` (`x=1/8192`, `0≤δ≤x`) and box-error budget `C≥0`, every compatible final spectrum with terminal rank `≤N` satisfies `X_f≤x` **iff**
     `C ≤ B_N(δ) := g(x) − g_N(x−δ) = 2δ − ε_c + log(1+(e^{x−δ}−1)²/N)`.
     This is sharp for every `N≥1`; `N→∞` recovers `B_∞(δ)=2δ−ε_c` (the many-tiny/infinite-rank boundary), and `N=1` gives `B_1(δ)=g(x)−g(x−δ)≥1.999δ>δ`, so the symmetric X-form budget closes for every `ε_*>0` on rank-1 terminals.
  2. **Rank-dependent symmetric threshold table (`PROVED` + exact rational brackets).** With `δ=C=ε_*`, closure holds iff `ε_*≥ε_*(N)`, the unique root of `ε+log(1+(e^{x−ε}−1)²/N)=ε_c`. `ε_*(1)=0`; `ε_*(N)↑ε_c`; certified brackets: `ε_*(2)≈7.452399928697e-9`, `ε_*(3)≈9.936128829195e-9`, `ε_*(4)≈1.117791747010e-8`, `ε_*(5)≈1.192296639788e-8`, `ε_*(10)≈1.341300967959e-8`, `ε_*(100)≈1.475398642351e-8`, `ε_*(1000)≈1.488808085665e-8`, `ε_*(10^6)≈1.490296530239e-8`, `ε_*(10^12)≈1.490298020172e-8`, each bracket width `<10^-20`, strictly increasing. At `δ=C=1/10^8`: closes for rank `≤3`, fails for rank `≥4`; only a rank-`≥4` (many-mode) terminal can realize the failure. Exact rational `Fraction`-interval witnesses: `(ε_*=1e-8,N=4)`: `ψ_f−ψ_c≈8.822156e-9<ε_*`, `X_f−x>0`; `(1e-8,10^12)`: `ψ_diff≈5.097022e-9`; `(5e-9,10)`: `ψ_diff≈−3.412802e-9`, `|ψ_diff|<ε_*`.
  3. **Sharp `ψ`-form and certified budget table (`PROVED` / exact rational computation).** Independently derived and certified: terminal `ψ_c` and budget `C` imply `X_f≤x` iff `ψ_c+C≤g(x)=2x−ε_c`, strictly sharpening the valid non-sharp repair `ψ_c≤1/4097−C` by the exact gap `g(x)−1/4097∈(4.46871162e-8,4.46871163e-8)`. Rational Taylor/alternating-series enclosures (no float/Decimal in verdicts) certify `ε_c∈(1.4902980201734588e-8,1.4902980201734589e-8)`, `g(x)∈(2.441257220197982e-4,2.441257220197983e-4)`, `x_M=g^{-1}(1/4097)∈(1.220479662137e-4,1.220479662139e-4)`, `x−x_M∈(2.23462861e-8,2.23462863e-8)`. Exact budget chain `ε_c < 1/4097 < g(x) < 1/4096 < 2/2329 < 2/137`; `2/2329−1/4097=345/561289`; `2/137−17/4097=345/33017`; `2/137−17·(2/2329)=0`; `2/8192−1/4097=1/16781312`; `2/8192−3/8192²−1/4097=4093/274945015808`. Re-certified: literal-`(UCA)` counterexample `D_lower=1592/625=2.5472>2/137`; common-activity bulk cancellation `16·2^4=4^4`; hard-core KP maximum `1/(4e)∈(0.091969,0.091970)`; bare single-plaquette reference at `β=2.2` has `I_1≥1.9140946297`, `u=a_0−1≥0.7400860270>0.74>1/(4e)`; prime-orbit `(CB0)` enumeration for `B={1,2,3,4,6,12,1012,2024}`, `q=5` (`D=0` on `B`, unit defect jumps on `5^K`, `K=1..8`).
  4. **Positioning / scope.** A concurrent red-team boundary report established the infinite-rank `ψ`-form and X-form boundary; this report does not claim priority for those and does not duplicate its gap counterexample or finite-box support criterion. The new refinement here is the **finite-rank frontier `B_N(δ)`**, the rank-dependent threshold table, the rank-4 failure boundary at `ε_*=1e-8`, and exact `Fraction`-only witnesses/corruption tests. All statements are exact positive-transfer/abstract positive-partition algebra; **no actual 4D SU(2) Wilson `(CB0)`, `(CB1)`, `(UCA*)`, `(UPT)`, `(R_p)`, `E`, or mass-gap claim is made; all remain `OPEN`**.
- **Constants:** `x=1/8192`; `ε_c=log(1+(e^{1/8192}−1)²)∈(1.4902980201734588e-8,1.4902980201734589e-8)`; `g(x)=2/8192−ε_c∈(2.441257220197982e-4,2.441257220197983e-4)`; `g(x)−1/4097∈(4.46871162e-8,4.46871163e-8)`; `1/4097=2.440810349035880e-4`; `1/4096=2.44140625e-4`; `2/2329=8.587376556462e-4`; `2/137=0.014598540146`; `ε_*(N)` table above; `B_N(δ)=2δ−ε_c+log(1+(e^{x−δ}−1)²/N)`.
- **Files:** `REPORT.md`; `checks.py` → `checks.log` (pure Python 3 stdlib, deterministic, reads no files, **201 PASS / 0 FAIL**, exact `Fraction` interval arithmetic; corruption tests in §S6).
- **One-line public summary:** Exact finite-rank thresholds for the `(CB1)` approximate-RG bridge: the sharp budget curve depends on the terminal transfer-spectrum rank, rank-1 terminals always close, rank-4 terminals already fail at budget `10^-8`, and all bridge/seed constants are certified in exact rational arithmetic.
- **Opening exploited:** sharp `B°/M°` positive-transfer envelope and `ε_c` thermal-trace threshold (`g(X)≤ψ≤2X`, `q≤s²`); exact `(CB1)` box-log telescope; two-box seed theorem (`|D_N(ℓ0)|≤|D_{K0}(ℓ0)|+17 C_0 x_{K0}`, sharp constant `17`); finite-box `(CB0)` prime-coordinate separation; literal-`(UCA)` counterexample and fixed-reference KP-smallness requirement.
- **Ledger item moved:** `(CB0)/(CB1)/(UCA)` exact bridges and background-seed requirements - infinite-rank boundary confirmed by independent rational certificates; new finite-rank `(CB1)` frontier and rank-threshold table supplied; certified bridge/seed budget table and corruption-tested check log delivered. Actual-Wilson inputs remain `OPEN`.

---

## 1. Setting and exact identities

Let `T≥1` and let `R` be a positive trace-class (or finite-rank) transfer operator on a spatial torus, normalized so its top eigenvalue is simple and equal to `1`. Write its excited eigenvalues as `r_i∈[0,1]` (`i≥1`; if the top eigenvalue has multiplicity `>1`, count extra `1`s among the `r_i`; in the small-`X` regime multiplicity is `1` since `X≥log m` for `m≥2`). Put
\[
s:=\sum_{i\ge1}r_i^T=e^{X(T)}-1,\qquad
q:=\sum_{i\ge1}r_i^{2T}=e^{X(2T)}-1,\qquad
\psi:=2X(T)-X(2T)=2\log(1+s)-\log(1+q).
\tag{1.1}
\]
Positivity gives `s^2=q+2\sum_{i<j}(r_ir_j)^T\ge q`, i.e. `0≤q≤s^2`; termwise `r_i^{2T}≤r_i^T` gives `q≤s`. Hence
\[
g(X):=2X-\log\!\bigl(1+(e^X-1)^2\bigr)\ \le\ \psi\ \le\ 2X,\qquad X\le\psi .
\tag{1.2}
\]
With `x:=1/8192`, define
\[
\varepsilon_c:=2x-g(x)=\log\!\bigl(1+(e^{1/8192}-1)^2\bigr).
\tag{1.3}
\]
The one-box approximate-RG telescope gives `|\psi_f-\psi_c|\le C:=\sum_r(2\varepsilon_{r,1}+\varepsilon_{r,2})`, where `\psi_c` is the terminal coarse value and `\psi_f` the fine value (the unknown top-eigenvalue shift cancels from `\psi=2\log Z_{\Lambda_1}-\log Z_{\Lambda_2}`). The one-box target is `X_f≤x`.

### 1.1 Finite-rank refinement of the envelope (`PROVED`)

Suppose the excited spectrum has **at most `N` nonzero weights** (`N∈\{1,2,\dots\}`). By Cauchy-Schwarz,
\[
s^2=\Bigl(\sum_{i=1}^{N}r_i^T\Bigr)^2\le N\sum_{i=1}^N r_i^{2T}=Nq
\quad\Longrightarrow\quad q\ge s^2/N .
\tag{1.4}
\]
Combining with `q≤s^2` gives, for `X∈[0,\log2]`,
\[
g_N(X):=2X-\log\!\bigl(1+(e^X-1)^2/N\bigr)\ \le\ \psi\ \le\ 2X,
\qquad g_1(X)=g(X).
\tag{1.5}
\]
Both bounds are attained: `q=s^2/N` by `N` equal weights `r_i^T=s/N` (so `\psi=g_N(X)`), and `q=s^2` by one nonzero weight. Differentiating, with `s=e^X−1≥0`,
\[
g_N'(X)=2-\frac{2se^X}{N+s^2}=\frac{2(N-s)}{N+s^2}>0\quad\text{for }0\le X\le\log2,\ N\ge1
\]
(strict for `X<\log2`; `g_N` is continuous and strictly increasing). Also `g_1\le g_2\le\cdots\le g_N\le 2X` pointwise.

---

## 2. Exact finite-rank `(CB1)` frontier (`PROVED`)

Fix `0≤δ≤x` and `C≥0`. Consider the terminal hypothesis `X_c≤x−δ` and box-error budget `|\psi_f−\psi_c|\le C`, restricted to spectra with at most `N` nonzero excited weights.

> **Theorem 1.** For every `N≥1`, every compatible final spectrum satisfies `X_f≤x` **if and only if**
> \[
> C\le B_N(\delta):=g(x)-g_N(x-\delta)
> =2\delta-\varepsilon_c+\log\!\Bigl(1+\frac{(e^{x-\delta}-1)^2}{N}\Bigr).
> \tag{2.1}
> \]
> For `N\to\infty`, `B_N(\delta)\uparrow B_\infty(\delta)=2\delta-\varepsilon_c`, recovering the exact infinite-rank boundary `2\delta−C≥\varepsilon_c`. For `N=1`,
> \[
> B_1(\delta)=g(x)-g(x-\delta)\ge \Bigl(\min_{[0,x]}g'\Bigr)\delta>1.999\,\delta>\delta,
> \tag{2.2}
> \]
> so the symmetric budget `C=\delta=\varepsilon_*` closes for **every** `\varepsilon_*>0` on rank-1 terminals (and at `\varepsilon_*=0` at equality).

**Proof.** *Sufficiency.* `X_c≤x−δ` implies `\psi_c≤g_N(X_c)≤g_N(x−δ)` by (1.5) and monotonicity of `g_N`. Hence `\psi_f≤\psi_c+C≤g(x)`. If `X_f>\log2`, then (1.2) gives `\psi_f≥X_f>\log2>g(x)` (note `g(x)<2x<1/2048<\log2`), a contradiction; thus `X_f≤\log2`, and `g(X_f)≤\psi_f≤g(x)` with strict monotonicity of `g` gives `X_f≤x`. (For a rank-`≤N` final spectrum we only need the universal lower bound `g(X_f)≤g_N(X_f)≤\psi_f`; the same argument applies.)

*Necessity.* Assume `C>B_N(\delta)`.
- If `g_N(x−δ)<g(x)` (i.e. `B_N(\delta)>0`): take the terminal spectrum with `N` equal excited weights of sum `s_c=e^{x-\delta}−1`, so `X_c=x−δ` and `\psi_c=g_N(x−δ)`. Since `g(x)<g_N(x−δ)+C`, choose `X_f>x` close enough to `x` that `g(X_f)≤g_N(x−δ)+C`; also `g(X_f)≥g(x)>g_N(x−δ)=\psi_c`. Take the final spectrum rank-1 with weight `e^{X_f}−1`; then `\psi_f=g(X_f)` and `0<\Delta\psi:=\psi_f−\psi_c\le C`. Set the bulk top-eigenvalue shift `a=-ΔX_2/2`, where `ΔX_2:=X_f(2T)−X_c(2T)`; the box-log errors are `\Delta\log Z_{\Lambda_2}=2a+\Delta X_2=0` and `\Delta\log Z_{\Lambda_1}=a+\Delta X_1=\Delta\psi/2`, so `2\varepsilon_1+\varepsilon_2=|\Delta\psi|\le C` while `X_f>x`. Violation.
- If `g_N(x−δ)≥g(x)` (i.e. `B_N(\delta)≤0`): take the same rank-`N` equal-weight terminal (`\psi_c=g_N(x−δ)≥g(x)`). If `B_N<0`, choose `X_f>x` with `g(X_f)=\psi_c` (possible since `\psi_c≈2.44×10^{-4}<2\log2` and `g` maps `[0,\log2]` onto `[0,2\log2]`), giving `\Delta\psi=0`; if `B_N=0` and `C>0`, choose `X_f>x` with `g(X_f)=g(x)+C/2=\psi_c+C/2`, giving `\Delta\psi=C/2≤C`. The same bulk shift realizes cost `|\Delta\psi|\le C` while `X_f>x`. ∎

**Remark (rank-1 derivative bound).** On `[0,x]`, the numerator `2−e^u` is at least `2−e^x` and the denominator `1+(e^u−1)^2` is at most `1+(e^x−1)^2`, so the exact certified bound `g'(u)=2(2-e^u)/(1+(e^u-1)^2)\ge 2(2-e^x)/(1+(e^{1/8192}-1)^2)>1.999` holds, which gives (2.2).

### 2.1 Symmetric thresholds `ε_*(N)` (`PROVED`; rational brackets)

Set `\delta=C=\varepsilon`. Condition `C≤B_N(\delta)` becomes
\[
\Phi_N(\varepsilon):=\varepsilon+\log\!\Bigl(1+\frac{(e^{x-\varepsilon}-1)^2}{N}\Bigr)-\varepsilon_c\ \ge\ 0.
\tag{2.3}
\]
`\Phi_N` is strictly increasing on `[0,\varepsilon_c]` (derivative `1−2(e^{x-\varepsilon}-1)e^{x-\varepsilon}/(N+(e^{x-\varepsilon}-1)^2)\ge1−2(e^x−1)e^x/(N+(e^x−1)^2)>0.9997`), `\Phi_N(\varepsilon_c)=\log(1+\cdots)>0`, and `\Phi_N(0)=\log(1+(e^x−1)^2/N)−\varepsilon_c≤0` with equality iff `N=1`. Hence there is a unique threshold `\varepsilon_*(N)∈[0,\varepsilon_c)` with:

- `\varepsilon_*(1)=0` (rank-1 terminals close for every `\varepsilon\ge0` by (2.2));
- `\varepsilon_*(N)\in(0,\varepsilon_c)` for `N≥2`, strictly increasing in `N`, and `\varepsilon_*(N)↑\varepsilon_c` as `N→∞`.

Certified `Fraction`-interval bisection (each bracket width `<10^-20`) gives:

| `N` | certified `\varepsilon_*(N)` bracket midpoint (12 digits) | width |
|---:|---:|---:|
| 2 | `7.452399928697e-9` | `8.1e-28` |
| 3 | `9.936128829195e-9` | `8.1e-28` |
| 4 | `1.117791747010e-8` | `8.1e-28` |
| 5 | `1.192296639788e-8` | `8.1e-28` |
| 10 | `1.341300967959e-8` | `8.1e-28` |
| 100 | `1.475398642351e-8` | `8.1e-28` |
| 1000 | `1.488808085665e-8` | `8.1e-28` |
| `10^6` | `1.490296530239e-8` | `8.1e-28` |
| `10^{12}` | `1.490298020172e-8` | `8.1e-28` |

In particular, at the rational symmetric budget `\varepsilon_*=1/10^8`:
- rank `≤3` terminal spectra satisfy the `(CB1)` one-box bound (`C≤B_N`; exact check `\varepsilon_*>\varepsilon_*(3)`);
- rank `≥4` terminal spectra admit a counterexample (`C>B_N`; exact check `\varepsilon_*<\varepsilon_*(4)`).

The frontier at `\delta=C=1/10^8` crosses between rank 3 and rank 4: `B_3(10^{-8})>\varepsilon_*>B_4(10^{-8})` (certified exact intervals). This is a genuine finite-rank refinement: the worst-case infinite-rank failure is **not** realizable by a single-mode terminal; it needs at least four excited modes at `\varepsilon_*=10^{-8}`.

---

## 3. Exact rational `Fraction`-only counterexample certificates

The checks implement exact rational interval arithmetic: `e^t` via `\sum_{k=0}^n t^k/k!\le e^t\le \sum_{k=0}^n t^k/k!+ \frac{t^{n+1}}{(n+1)!}\frac1{1-t}` (`0≤t≤1/2`), and `\log(1+u)` via the alternating series (even partial sums lower, odd upper). All verdicts (`PASS`/`FAIL`) are exact rational comparisons; no float or `Decimal` enters any decision.

For a terminal bound `X_c=x-\varepsilon` we construct the terminal rank-`N` equal-weight spectrum with `s_c=e^{X_c}-1`, `q_c=s_c^2/N`, `\eta=\log(1+q_c)`, `\psi_c=2X_c-\eta`. The final spectrum is rank-1 with rational weight `y_f` slightly above `e^x-1`, so `X_f=\log(1+y_f)>x` and `\psi_f=g(X_f)`. The box-log errors are realized by the bulk shift `a=-\Delta X_2/2` (exactly zero second-box error; first-box cost `|\Delta\psi|/2`), giving total budget `2\varepsilon_1+\varepsilon_2=|\psi_f-\psi_c|`.

Certified certificates (all `Fraction` intervals; log exported by `checks.py`):

| `\varepsilon_*` | rank `N` | `X_f-x` | `\psi_f-\psi_c` | box cost | budget holds? |
|---:|---:|---:|---:|---:|:---:|
| `1/10^8` | 4 | `>0` (`≈9.999e-16`) | `≈8.822156e-9` | `≈8.822156e-9` | `<10^{-8}`: counterexample |
| `1/10^8` | `10^{12}` | `>0` (`≈9.999e-16`) | `≈5.097022e-9` | `≈5.097022e-9` | `<10^{-8}`: counterexample |
| `5/10^9` | 10 | `>0` (`≈9.999e-16`) | `≈-3.412802e-9` | `≈3.412802e-9` | `<5e-9`: counterexample |

For contrast, at `\varepsilon_*=1.5\times10^{-8}>\varepsilon_c` the closure inequality holds (`B_\infty(\varepsilon_*)>\varepsilon_*`), so no positive `X_f-x` witness exists. The checks also verify `|\psi_f-\psi_c|>0`, exact zero of the second-box error (`<10^-36` interval width), and that the bulk-shift cost interval agrees with `|\psi_f-\psi_c|`.

---

## 4. Sharp `\psi`-form and bridge/seed budget certificates

### 4.1 Sharp `\psi`-form (`PROVED`; independently certified)

For terminal `\psi_c` and budget `C`, every compatible final spectrum satisfies `X_f≤x` iff `\psi_c+C≤g(x)` (sufficiency: `\psi_f≤\psi_c+C≤g(x)` and `g(X_f)≤\psi_f`; necessity: choose final rank-1 `X_f>x` with `g(X_f)\in(g(x),\psi_c+C]` and use the bulk shift to realize cost `≤C`). Since `g(x)=2x-\varepsilon_c` and `1/4097<g(x)`, the repaired condition `\psi_c≤1/4097-C` is valid but non-sharp; the exact threshold is `\psi_c+C≤g(x)`, with the exact gain `g(x)-1/4097=1/(4096\cdot4097)-\varepsilon_c\in(4.46871162e-8,4.46871163e-8)`. This matches the concurrent red-team boundary report and is re-certified here in pure `Fraction` arithmetic; the finite-rank `B_N` frontier of §2 is the distinct addition of this report.

### 4.2 Master constants (all exact rational intervals)

- `\varepsilon_c=\log(1+(e^{1/8192}-1)^2)\in(1.4902980201734588e-8,1.4902980201734589e-8)`.
- `g(x)=2/8192-\varepsilon_c\in(2.441257220197982e-4,2.441257220197983e-4)`.
- `g(x)>1/4097`, `g(x)<1/4096`, and `g(x)-1/4097\in(4.46871162e-8,4.46871163e-8)`.
- `x_M=g^{-1}(1/4097)\in(1.220479662137e-4,1.220479662139e-4)`, `x_M<1/8192`, `x-x_M\in(2.23462861e-8,2.23462863e-8)`.
- `\varepsilon_c<3x^2`, `3x^2/\varepsilon_c\in(2.999,3)`: the older quadratic bound `2x-3x^2` is valid (`>1/4097`) but loses a factor `≈3` against the sharp gap.

### 4.3 Bridge and seed budget table

| Quantity | Exact value / bracket | Consequence |
|---|---|---|
| `2/8192-1/4097` | `1/16781312>0` | rank-2 safe margin |
| `2/8192-3/8192^2-1/4097` | `4093/274945015808>0` | quadratic rank-2 margin |
| `2x-x^2/(1-x/2)^2` | `>1/4097` | rational rank-2 certificate |
| `2/2329-1/4097` | `345/561289>0` | (CB1) budget `1/4097` lies strictly below the two-box seed limit `2/2329` |
| `2/137-17/4097` | `345/33017>0` | two-box seed margin positive with `17` and `1/4097` |
| `2/137-17·(2/2329)` | `0` | max admissible two-box response error `=2/2329` (zero reference defect) |
| budget chain | `\varepsilon_c<1/4097<g(x)<1/4096<2/2329<2/137` | exact ordering |

**Literal `(UCA)` counterexample and fixed-reference requirement.** With `n_0=2`, `a=1`, `\theta_*=1/10\le a/4`, activity `u=1/100=0.01` on the `n_0` torus and `0` on the `2n_0` torus, both separate KP bounds hold (`u e^1≈0.0272<1/4`) yet
\[
D=16\,n_0^4\log(1+u)=256\log(1.01)\ge 256\bigl(\tfrac1{100}-\tfrac1{2\cdot100^2}\bigr)=\tfrac{1592}{625}=2.5472>\tfrac{2}{137}.
\]
With one common activity on both tori, `Z_n=(1+u)^{n^4}` and `D=(16n_0^4-(2n_0)^4)\log(1+u)=0` identically (`16\cdot2^4=4^4`). The hard-core KP window for a single-site activity is `u\le\max_{a>0}ae^{-a}/4=1/(4e)\in(0.091969,0.091970)`; `u=1/100` is admissible, `u=3/4` is not. At `\beta=2.2`, the bare single-plaquette reference has `I_1(2.2)\ge1.9140946297` (positive Bessel series lower bound with `k=0..6`), so `a_0-1\ge0.7400860270>0.74>1/(4e)`: the bare single-plaquette reference is not KP-small, so reference-smallness is a load-bearing part of `(UCA*)`.

**`(CB0)` prime-orbit enumeration.** For `B=\{1,2,3,4,6,12,1012,2024\}`, the prime support of `B\cup2B` is `\{2,3,11,23\}` and `q=5` is outside it. The model `\log I_N(S)=\frac1{16}\mathbf1_{S=5^K,N\ge K+1}` (zero otherwise) gives `D_N(s)=0` for all `s∈B`, `N∈\{1,2,5,20\}` (32 exact checks) while `D_{K+1}(5^K)-D_K(5^K)=1` and `5^K\notin B\cup2B` for `K=1..8` (16 checks). Thus finite-box `(CB0)` data are consistent with unit defect excursions on disjoint prime orbits.

---

## 5. Reproducibility and corruption tests

From the report directory:
```sh
python3 checks.py > checks.log
tail -1 checks.log   # SUMMARY: PASS=201 FAIL=0
```
`checks.py` is pure Python 3 stdlib (`fractions`, `sys`), deterministic, reads no files, and uses no `float`/`Decimal` in any verdict. Sections:
- **S0:** exact interval primitives (`exp_bounds`, alternating `log1p_bounds`, monotonicity/tightening checks).
- **S1:** master constants `\delta`, `\varepsilon_c`, `g(x)`, margins, `x_M` bisection, quadratic-bound comparison.
- **S2:** finite-rank Cauchy-Schwarz identities, `g_N` monotonicity, exact rank-`N` threshold brackets/ordering, rank frontier at `\delta=C=10^{-8}`, `N=10^{12}` limit check.
- **S3:** sharp `\psi`-form checks and gain bracket.
- **S4:** exact rational finite-rank `(CB1)` witnesses for `(10^{-8},4)`, `(10^{-8},10^{12})`, `(5\times10^{-9},10)`, plus the above-threshold corruption `\varepsilon_*=1.5\times10^{-8}`.
- **S5/S5b:** bridge/seed budget table, literal `(UCA)`/KP/reference-smallness checks, `(CB0)` prime-orbit enumeration.
- **S6:** 8 corruption tests (mutated assertions `\varepsilon_c` bound, `g(x)` vs `1/4097`/`1/4096`, `x_M≥x`, `1/4097≥2/2329`, `\varepsilon_c≥1/4097`, rank-3 failure, `D\le2/137`), all detected (`corrupt:...` PASS iff the mutated assertion is false).

No shared files, other work areas, or public repository files were edited. No external unlicensed material was copied. All statements are exact positive-transfer/abstract positive-partition algebra; actual 4D SU(2) Wilson `(CB0)/(CB1)/(UCA*)`, `(R_p)`, `(UPT)`, `E`, and the mass gap remain **`OPEN`**.

---

## 6. Ledger status change and consumer notes

- **Seed state:** `(CB1)` X-form budget `<1/4097` claimed sufficient; `\varepsilon_c` threshold and the infinite-rank `\psi`-form repair open/sharpened by the concurrent boundary report.
- **This report:** confirms `\varepsilon_c` and the infinite-rank boundary by independent exact `Fraction` certificates; adds the **finite-rank** frontier `C≤B_N(\delta)` with sharp rank-`N` thresholds `\varepsilon_*(N)`, the rank-3/rank-4 crossing at `\varepsilon_*=10^{-8}`, exact rational finite-rank counterexample certificates (no Decimal), the full budget-ordering/bridge table, literal-`(UCA)`/bare-reference checks, `(CB0)` prime-orbit enumeration, and corruption tests.
- **Consumer implications:** any future `(CB1)`-type terminal estimate can now be tested against the exact threshold for its actual spectral rank; a terminal rank bound `N` replaces the worst-case `\varepsilon_c` by the strictly smaller `\varepsilon_*(N)` (`\varepsilon_*(4)≈1.118\times10^{-8}`, `\varepsilon_*(10)≈1.341\times10^{-8}`, etc.). All actual-Wilson `(CB0)/(CB1)/(UCA*)/(UPT)` inputs remain `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
