# report - B1 Breach-Direct, Opening 7: Zero-free strip, Herglotz source bounds, transport effectivity

**Slot:** report (Opening 7, role B1 Breach-Direct) · **Wave:** report · **Date:** 2026-12-23
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`. Every new positive statement below is finite-torus algebra/analysis or one-variable MGF analysis; **no actual 4D SU(2) Wilson weak-coupling strip, `B°`, `E`, `(H2)`, `(BL)`, or mass-gap step is closed**, and no breakthrough claim is made is made.

---

## 0. Verdict at a glance

1. **Wilson-specific zero-free disc at β=0 beats the universal support strip (`PROVED`, finite-torus algebraic analysis).** For SU(2) fundamental Wilson on a finite torus with `P` plaquettes and energy `E=Σ_p cos θ_p∈[-P,P]`, Haar orthogonality gives `E_0 E=0` and `E_0 E²=P/4` (exact Weyl integral `(2/π)∫_0^π cos²t sin²t dt=1/4`). Since `Z_0(x)≥1` for real `x` (Jensen) and `E_0[E² e^{xE}]≤e^{|x|P}P/4`, positivity of `Re Z_0(x+iy) = E_0[e^{xE}\cos(yE)] ≥ Z_0(x) − (y²/2)E_0[E²e^{xE}]` yields: `Z_0` is zero-free in the disc
   \[
   |\beta|<R_W(P):=\frac{u_*}{P},\qquad u_*^2 e^{u_*}=8P,\quad u_*>0,
   \tag{0.1}
   \]
   and in the local horn `|Re β|≤c/P, |Im β|<√(8e^{-c}/P)` (`c>0`). On the doubled torus `P=P_{2S}=96n⁴`, `R_W` exceeds the previous universal sharp disc `π/(2P)` by `3.740×` at `n=2`, `5.109×` at `n=4`, `17.62×` at `n=1012`; and at `Re β=0` the vertical zero-free gap beats `π/(2P)` by `70.6×` at `n=2`.
   **Load-bearing bounds:** `R_W < δ*=11/(6π)` by `152.6×` at `n=2` and `2.12×10^{12}×` at `n=1012`; the transport threshold and all OPEN statuses are unchanged. The constant `π/(2P)` remains sharp in the general probability-measure class (`cosh(Pβ)`), so the gain is genuinely Wilson-specific (variance at `β=0`).
2. **Sharp real-MGF Herglotz extreme in the strip-supported symmetric class (`PROVED`).** For a symmetric real random variable `X` with `|X|≤a` and `0<r≤π/(2a)` (so the positivity strip is zero-free on `|z|<r`),
   \[
   \frac{r^2\,\mathrm{Var}(X)}{\log \mathbf E e^{rX}}
   \;\le\; \varphi(ar):=\frac{(ar)^2}{\log\cosh(ar)}
   \;\le\; \varphi\!\left(\frac{\pi}{2}\right)
   =\frac{\pi^2}{4\log\cosh(\pi/2)}
   =2.682087739965488\ldots .
   \tag{0.2}
   \]
   Equality holds for the symmetric two-point law `X=±π/2` at `r=1` (equivalently `±a` at `r=π/(2a)`), and for the scaled law `±1/2, r=π`. Here `M(r)=sup_{|z|≤r} Re log E e^{zX} = log E e^{rX}` because `Re log Z(z)≤log E e^{Re z X}=F(Re z)≤F(r)` by convexity and symmetry. The proof uses only Jensen in `Y=X²` (`g(y)=cosh(r√y)` is convex with positive Taylor coefficients): `E cosh(rX) ≥ cosh(r√Var)`, then monotonicity of `φ`. **This proves the sharp candidate value `2.682088` in the natural bounded symmetric/zero-free-strip class, resolving the sharp-constant half of the report `OPEN` range `[2.682088,4]`; the global real-MGF bound (unbounded support or `r` beyond the guaranteed strip) remains `OPEN` with numerical evidence for the same value.**
3. **Exact transport constant audit: `ρ`-optimisation and optimal half-strip `s` help only by `O(1)` in `N_closure` (`PROVED` algebra + arithmetic table).** Replacing the conventional `ρ=(1+ω)/2` by the exact minimiser `ρ*=1−1/m` (when `m(1−ω)≥1`) and replacing `s=δ` by the exact optimal left extent `s_*=2δ b_*/π`, where `b_*≈13-15` solves `2b−log b=log(4M_0)` at closure, changes `N_closure` as follows at `h=e^{20}, L=13, m≥n=L^N` (threshold `|D|<2/137`):
   - `δ=0.6`: `1.80818806372269×10^{10}` (mid, `s=δ`) → `1.80818806267306×10^{10}` (opt): gain `10.50`;
   - `δ=0.7`: `2.55187171042261×10^9` → `2.55187170869436×10^9`: gain `1.73`;
   - `δ=1.0`: `7.13488156856924×10^8` → `7.13488156166629×10^8`: gain `0.69`.
   Full tables in §3. The threshold `δ*>11/(6π)` is unchanged; shrinking the prefactor cannot shift a super-exponential-rate threshold. Using the stronger `m≥4n` moves `N_closure` by only `~1.5-2.5` more. Leading formula `N_half≈πh/[2δ logL(1−δ*/δ)]` matches all rows to `<1%`.
4. **Connections and non-claims.** The real-MGF improvement `2.682088<4` does **not** lower the transport prefactor `8s|P_{2S}|`: the transport lemma applies Carathéodory to `h_Λ∘ψ(v)` on a conformal image, where the real-MGF convexity/Jensen structure is lost; report's extremal pair already shows `8s|P_{2S}|` is sharp in the abstract analytic class. There is no actual-Wilson zero-free strip of width `>δ*` in 4D, no zero-free route to `(BL)` (`Z(h)=e^{h^TCh/2}` counterexamples persist), and `E, B°, (H2), mass gap` remain `OPEN`. External rStation Bakry-Émery/Dobrushin windows (`β_W<9/56`, `β_W<1/9`, etc.) are `CLAIMED`, unrefereed strong-coupling comparators only and are not used as inputs.

---

## 1. Wilson-specific improved zero-free disc and local horn (`PROVED`)

### 1.1 Setup and exact β=0 moments

Let `Λ` be a finite 4D torus with `P` plaquettes. Write the SU(2) fundamental Wilson energy as
`E(U)=Σ_p cos θ_p = Σ_p ½ Re Tr U_p ∈[-P,P]` and `Z_0(β)=∫ e^{βE} dU` (Haar normalized). The standard action `β_WS` differs by `β(P−E)`; the exponential factor cancels in `D=16 log Z_S − log Z_{2S}` because `P_{2S}=16P_S`, and multiplying `Z` by an exponential changes no zeros. We work with `Z_0`.

- **Mean zero at β=0 (`PROVED`).** `E_0[cos θ_p]=½ E_0[Tr U_p]=0` by Haar orthogonality (`p≠0` fundamental irrep).
- **Variance (`PROVED`).** `E_0[E²]=P·E_0[(½Tr U)²]` because all cross terms vanish after integrating a link shared by two distinct plaquettes, or factorize for disjoint plaquettes. For SU(2) we use the Weyl integral `dU=(2/π)sin²θ dθ·(class factor)` and `Tr U=2cosθ`:
  \[
  \mathbf E_{\rm Haar}\!\left[(\tfrac12\operatorname{Re}\operatorname{Tr}U)^2\right]
  =\frac{2}{\pi}\int_0^\pi\cos^2\theta\,\sin^2\theta\,d\theta=\frac14.
  \]
  Hence `E_0[E²]=P/4` exactly. (`checks.py` A1 reproduces `1/4` by Simpson quadrature.)

### 1.2 Disc and local horn

For `β=x+iy`, `Z_0(x)∈ℝ` and `Z_0(x)≥1` for all `x∈ℝ` (Jensen: `E_0 e^{xE}≥e^{xE_0E}=1`). Centering the cosine:
\[
\cos(yE)\ge 1-\frac{y^2E^2}{2},\quad\text{so}\quad
\Re Z_0(x+iy)=\mathbf E_0[e^{xE}\cos(yE)]
\ge Z_0(x)-\frac{y^2}{2}\mathbf E_0[E^2e^{xE}].
\]
Since `|E|≤P`, `E_0[E²e^{xE}]≤e^{|x|P}E_0[E²]=e^{|x|P}P/4` (and for `|x|` fixed, `Z_0(x)≥1`). Therefore
\[
\Re Z_0(x+iy)\ge 1-\frac{y^2P}{8}e^{|x|P}.
\tag{1.1}
\]
This proves two zero-free regions for every finite torus (no evenness required, only Haar at β=0):

- **Disc:** if `|β|=r` then `|x|≤r, |y|≤r`, so (1.1) `>0` whenever `r²P e^{rP}<8`. Setting `r=u/P` gives `u² e^u<8P`; the maximal radius is `R_W(P)=u_*/P` with `u_*²e^{u_*}=8P`. `PROVED`.
- **Local horn / vertical strip:** for `|Re β|≤c/P`, (1.1) gives `Re Z_0>0` whenever `|y|<√(8/P)e^{-c/2}`. At `Re β=0` (`c=0`) this is `√(8/P)`, much wider than `π/(2P)` for `P` large (ratio `2√(8P)/π`). `PROVED`.

**Sharpness in the measure class (`PROVED`/`COUNTEREXAMPLE`).** If only `E∈[-P,P]` is used, `μ=½(δ_P+δ_{−P})` gives `Z=cosh(Pβ)` with zeros at `±iπ/(2P)`, so `π/(2P)` cannot be improved generically; the gain in (1.1) uses the exact Wilson variance `P/4`, not mere support. For one Wilson plaquette (`P=1`) the use of `Z_0(x)≥1` and support is crude (actual zeros `±3.831706 i`), so `R_W(1)` is not claimed sharp for Wilson.

**Table (`PROVED` arithmetic; `checks.py` A2-A3; `checks_results.json`).** On the doubled torus `P=96n^4` (with `n=S/a`; `|P_{2S}|=96n^4`):

| `n` | `P_{2S}` | `u_*` | `R_W=u_*/P` | `π/(2P)` | `R_W / strip` | `δ*/R_W` |
|---:|---:|---:|---:|---:|---:|---:|
| 2 | 1,536 | 5.874974885 | 3.824853e−3 | 1.022654e−3 | 3.740 | 152.57 |
| 3 | 7,776 | 7.114085503 | 9.148773e−4 | 2.020057e−4 | 4.529 | 637.86 |
| 4 | 24,576 | 8.024074506 | 3.265004e−4 | 6.391587e−5 | 5.108 | 1.787e3 |
| 8 | 393,216 | 10.29771236 | 2.618844e−5 | 3.994742e−6 | 6.556 | 2.228e4 |
| 16 | 6,291,456 | 12.65762502 | 2.011875e−6 | 2.496714e−7 | 8.058 | 2.901e5 |
| 100 | 9.6e9 | 19.15893238 | 1.995722e−9 | 1.636246e−10 | 12.20 | 2.924e8 |
| 1012 | 1.006916e14 | 27.68103042 | 2.749090e−13 | 1.560007e−14 | 17.62 | 2.123e12 |

Local horn widths: at `n=2`, `c=1`: `|y|<4.3773e−2 =42.8× π/(2P)` for `|Re β|≤1/P`; `c=2`: `2.6549e−2=26.0×`; at `n=1012`, `c=1`: `1.710e−7=1.096e7×`. All comparisons and residuals `u²e^u=8P` (`<1e−10`) are checked in `checks.py`.

**Effect on transport widths.** The sharp available disc improves from `π/(192n^4)` to `R_W(96n^4)`, lowering `δ*/disc` from `570.6` to `152.6` (`n=2`) and from `3.74×10^{13}` to `2.12×10^{12}` (`n=1012`). It remains far below `δ*=11/(6π)=0.583568...`; no qualitative change. `PROVED`.

---

## 2. Sharp Herglotz/MGF extremal constant in the strip-supported symmetric class (`PROVED`)

### 2.1 Statement

Let `X` be a real symmetric random variable (`X \overset d= -X`), supported in `[-a,a]`, `a>0`, and let `0<r≤π/(2a)`. Put `Z(z)=E e^{zX}`, `F(z)=log Z(z)` and `M(r):=sup_{|z|≤r} Re F(z)`. Then:

1. `Z` is zero-free on the disk `|z|<r` (indeed on the strip `|Im z|<π/(2a)`, because for `z=x+iy`, `Re Z(x+iy)=E e^{xX}\cos(yX)>0` since `|yX|≤(π/2)(|X|/a)<π/2`);
2. `M(r)=F(r)=log E e^{rX}`. Indeed `Re F(z)=log|E e^{zX}|≤log E e^{(\Re z)X}=F(\Re z)` by Jensen; by symmetry `F` is even and, as a log-MGF, convex on `[-a,a]`, hence `F(t)≤F(r)` for `|t|≤r`;
3. **(Sharp bound)** with `V=Var(X)` and `f(u):=u²/\log\cosh u`:
   \[
   \frac{r^2 V}{M(r)}\le f(r\sqrt V)\le f(ra)\le f\!\left(\frac{\pi}{2}\right)=C_*,
   \qquad C_*=\frac{\pi^2}{4\log\cosh(\pi/2)}.
   \tag{2.1}
   \]
   Numerically `C_*=2.682087739965488...`; equality is attained by `X=±a` at `r=π/(2a)` (two-point symmetric; `Var=a²`, `M(r)=log cosh(π/2)`), in particular by `X=±π/2` at `r=1`.

### 2.2 Proof

- **Jensen in `Y=X²`.** `g_r(y):=\cosh(r√y)=Σ_{k≥0} r^{2k}y^k/(2k)!` has all nonnegative coefficients, so `g_r''(y)>0` for `y>0` and `g_r` is convex on `[0,∞)`. Therefore `E e^{rX}=E[g_r(X²)]≥g_r(E X²)=\cosh(r√V)`. (This is equality iff `X²` is a.s. constant, i.e. `X=±√V`.)
- **Monotonicity of `f`.** `f'(u)= [2u log cosh u − u² tanh u]/(\log\cosh u)² = u[2\log\cosh u − u\tanh u]/(\log\cosh u)²`. Let `q(u)=2log cosh u−u\tanh u`. Then `q(0)=0`, `q'(u)=tanh u−u\operatorname{sech}²u = (\sinh u\cosh u−u)/\cosh²u =(\tfrac12\sinh 2u−u)/\cosh²u>0` for `u>0`. So `f` is strictly increasing on `(0,∞)`.
- **Chain.** `V≤a²` (since `|X|≤a`), so `r√V≤ra≤π/2`; then
  `r²V/M(r)=r²V/F(r) ≤ r²V/\log\cosh(r√V)=f(r√V)≤f(ra)≤f(π/2)=C_*`. ∎

### 2.3 Relation to the Carathéodory/Herglotz constant and open global problem

For holomorphic `F` on a polydisc `|h_j|<r_j` with `F(0)` real and `Re(F−F(0))≤M`, report/077's sharp Herglotz coefficient theorem gives `|∂^α F(0)|≤2M α!/r^α`; in particular `|Cov_{jk}|≤2M/(r_jr_k)` (`j≠k`) and `Var(φ_j)≤4M/r_j²`, all sharp in the abstract analytic class (extremals `F_α=-2M z^α/(1−z^α)`). The diagonal constant `4` is **not** attained by real log-MGFs: for symmetric laws in the strip-supported class, (2.1) replaces `4` by `C_*=2.682088` (sharp). Applying (2.1) to `φ_j` separately gives an improved diagonal covariance bound `Var(φ_j)≤C_*M/r_j²` when `r_j|φ_j|≤π/2`; mixed derivatives stay at the Herglotz constant `2M/(r_jr_k)` (which is below the PSD consequence `C_*M/(r_jr_k)` since `C_*<4`).

**Open global range.** If `X` is non-symmetric, or if `r` is taken beyond the guaranteed positivity strip `π/(2a)` up to the actual zero-free radius, or if `X` has unbounded support, the argument above does not apply. Numerical exploration (`explore_mgf.py`, random symmetric discrete laws with argument-principle zero-free test on `|z|=1`; fixed-family table in `checks.py` B) shows no example exceeding `C_*`: tested values are `2.529` (uniform `[-π,π]` normalized), `2.154` (uniform `[-π/2,π/2]`), `2.59` (symmetric three-point mass near `±π/2`), and the random search maximum `2.674` (near two-point). Thus the global real-MGF constant remains `OPEN` in `[C_*,4]` (report 's range), with `C_*` now proved sharp in the natural strip-supported symmetric class and conjectured globally. `NUMERICAL`/`OPEN`.

Also note: for a bounded observable `|φ|≤B`, choosing `r=π/(2B)` turns (2.1) into `Var(φ)≤C_* M(r)·4B²/π²`. For the two-point extremal `M(r)=log cosh(π/2)` this equals exactly `B²`, recovering the trivially sharp Popoviciu bound `Var≤B²` from a genuine Herglotz real-MGF extremal; no contradiction with report's Carathéodory bound `1.491 B²` (which is weaker than `B²`).

---

## 3. Transport effectivity: exact `ρ`, optimal half-strip `s`, and `N_closure` (`PROVED` algebra + `NUMERICAL` arithmetic)

### 3.1 Exact formulas

With `D(β;S)=16log Z_S(β)−log Z_{2S}(β)`, `Ω` simply connected zero-free for `Z_SZ_{2S}`, left extent `s`, `ω=|φ(β_1)|`, and `D(β)=O(β^m)` at 0, report/077's exact optimisation of `E_ANALYTIC` Lemma 3.1 gives, for every `m≥1`,
\[
|D(\beta_1)|\le B_m^{\rm opt}:=8s|P_{2S}|\times
\begin{cases}
\dfrac{\omega^m m^m}{(m-1)^{m-1}}, & m(1-\omega)\ge1\quad(\rho^*=1-1/m),\\[2mm]
\dfrac{\omega}{1-\omega}, & m(1-\omega)<1.
\end{cases}
\tag{3.1}
\]
For the half-strip `H_{s,δ}` (containing `[0,β_1]`), `ω=Φ_{s,δ}(β_N)` with `1−ω=2S_0/(S(β_N)+S_0)`, `S_0=\sinh(\pi s/(2δ))`, `S(β)=\sinh(\pi(β+s)/(2δ))`. In the large-`β` regime and at the closure scale (`m u ≫1`, `u=1−ω`, `log u≈\log(4\sinh b)−b−a`, `a=πβ/(2δ)`, `b=π s/(2δ)`), the log-bound is approximately
\[
\log B \approx \log(8s P_{2S})+\log m+1-\mu(b),\qquad
\mu(b)=m e^{-a}\,\kappa(b),\quad \kappa(b)=4\sinh b\,e^{-b}=2(1-e^{-2b}).
\tag{3.2}
\]
`κ` increases from `0` to `2`; at the conventional `s=δ` (`b=π/2`), `κ=1.9128`. Maximising `−μ+\log b` over `b` gives `\mu'(b)=1/b`, i.e. `4M_0e^{-2b}=1/b` with `M_0:=m e^{-a}`, or
\[
2b_*-\log b_*=\log(4M_0),\qquad s_*=\frac{2\delta b_*}{\pi}.
\tag{3.3}
\]
This only captures the last `4.5%` of `κ` at closure and costs `\log b_*` in the prefactor; net effect on `N_closure` is `O(1)`.

### 3.2 Exact closure numbers

Using the Smith tuning `β_N=h+A_LN` (`A_L=c_G\log L`, `c_G=11/(3π²)`, `L=13`, `h=e^{20}`), `n=L^N`, `m=n=L^N`, `P_{2S}=96n^4`, and the exact condition `B_m^{\rm opt}<2/137` (checked in log domain; stable `log\sinh`/`log\cosh`, no overflow at `a~10^9`):

| `δ` | `N` mid, `s=δ` | `N` opt-`ρ`, `s=δ` | `N` mid, `s_*` | `N` opt-`ρ`, `s_*` | total gain | relative |
|---:|---:|---:|---:|---:|---:|---:|
| 0.6 | 18,081,880,637.227 | 18,081,880,627.359 | 18,081,880,636.598 | 18,081,880,626.731 | 10.496 | 5.8e−10 |
| 0.7 | 2,551,871,710.423 | 2,551,871,708.798 | 2,551,871,710.319 | 2,551,871,708.694 | 1.728 | 6.8e−10 |
| 1.0 | 713,488,156.857 | 713,488,156.208 | 713,488,156.816 | 713,488,156.167 | 0.690 | 9.7e−10 |

`δ=0.6,0.7,1.0` all satisfy `δ>δ*=0.583568...`; `δ≤δ*` gives no closure (checked at `δ=0.5, δ*`: log-bound grows with `N`). With the stronger order `m≥4n` (`mfac=4`), `N_closure` is `2,551,871,705.445` (`δ=0.7`, optimum) and `713,488,154.869` (`δ=1`, optimum), shifts of `3.25` and `1.30` from the `m=n` optimum - again `O(1)`.

**`s_*` values at closure:** `δ=0.6: s_*=5.645, b_*=14.778`; `δ=0.7: s_*=6.133, b_*=13.763`; `δ=1.0: s_*=8.341, b_*=13.101`. Derivative `∂log B/∂log b` vanishes at `b_*` to `<1e−3` (checked numerically at closure in `checks.py` C2). `N_closure` matches the leading half-strip estimate `N_half=πh/[2δ\log L(1−δ*/δ)]` within `<1%`.

**Finite-`N` vacuity (`NUMERICAL`, same regime as report).** For `N=5,10,20,40` and `δ∈{0.3,0.5,δ*,0.7,1.0}`, `log_10 B_m^opt` remains `10^8-10^9` (log-bound `≫1`), so the transport bound has zero finite-`N` content at feasible `N`; it only turns negative at `N~10^8-10^{10}`. Full table in `checks.log`/`checks_results.json`.

**Conclusion.** Exact `ρ` and `s` optimisation improves the deterministic transport inequality by an explicit factor and reduces `N_closure` by `O(1)` absolute (`<10^{-9}` relative); it cannot change the critical width `δ*` (which depends only on the exponential rate `m(1−ω)`), and it does not supply any 4D zero-free strip. `PROVED` algebra; `NUMERICAL` decimal table.

---

## 4. What is new vs report and what remains OPEN

| Item | report status | report result | Label |
|---|---|---|---|
| Finite-torus Wilson zero-free disc near β=0 | universal `π/(2P)` sharp for arbitrary measures; old `log2/(2P)` weaker | Wilson-specific `R_W=u_*/P`, `u_*²e^{u_*}=8P`, ≥3.74× larger at `n=2` and 17.6× at `n=1012`; local horn `√(8/P)e^{-c/2}` | `PROVED` |
| Real-MGF sharp constant `Var·r²/M` | `[2.682088,4]` `OPEN`; tests only | exact `C_*=π²/(4logcosh(π/2))=2.682087739965488` sharp for all symmetric laws with `|X|≤a, r≤π/(2a)`; black-box Jensen + monotonicity proof; global range still `OPEN` | `PROVED` (class), `OPEN` (global) |
| Transport `ρ`-optimisation | exact formula, threshold unchanged | confirmed; exact optimum formula stable at closure | `PROVED` |
| Optimal half-strip `s` and `N_closure` effectivity | `N_closure≈7.1e8-2.6e9` with `ρ=(1+ω)/2`, `s=δ` | `s_*=2δb_*/π`, `2b_*−logb_*=\log(4M_0)`; exact `N_closure` gains `10.5/1.73/0.69` at `δ=.6/.7/1`; `m=4n` shifts `~1-3` | `PROVED` algebra / `NUMERICAL` |
| Actual 4D Wilson zero-free strip `>δ*`, `B°`, `E`, `(H2)`, `(BL)`, mass gap | `OPEN` | unchanged; new Wilson disc still 152.6× (n=2)-2.12×10^12× (n=1012) below `δ*`; no strip; source zero-free counterexamples unchanged | `OPEN` |
| top-tier / a candidate result | none | none | - |

**External comparators (not proof inputs).** report's survey confirms no external result supplies a 4D weak-coupling zero-free strip or mass gap. rStation papers #2/#4/#10/#11 (`rstation.ai/problems/yang_mills/papers`, AI-generated, no explicit licence, `CLAIMED`/unrefereed) give strong-coupling Bakry-Émery/Dobrushin windows (`β_W<1/8`, `<9/56`, `<1/9`) and total-purity recursion; they are far below crossover and are not used here. an external public claim October package (`yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6`, Apache-2.0), Shoal issues #8/#11, Alpöge-Sussman (cite only, no licence), Goldstein-Guevara 3D abelian Higgs, Francescato 3D SU(2), and other entries are external context only and do not alter any statement above. No external files copied.

---

## 5. Files and reproducibility

All files under `the working archive`; pure Python 3 standard library, deterministic:

- `checks.py` - sections A (Wilson zero-free disc/horn, Weyl variance, table), B (real-MGF constant/Jensen/family table/monotonicity), C (exact ρ checks, optimal `s` derivative check, finite-`N` log-bound table, `N_closure` for four variants and `m=4n`, subcritical divergence), D (leading threshold comparison). Writes `checks.log` and `checks_results.json`.
- `checks.log` - captured output (all assertions pass).
- `checks_results.json` - machine-readable numbers/tables.
- `explore_mgf.py`, `explore_transport.py`, `explore_transport_quick.py`, `check_env.py` - exploratory scratch (superseded by `checks.py`; kept for transparency).
- `REPORT.md` - this report.

Run from the slot directory:
```sh
python3 checks.py
```

---

## 6. Bottom line

- **New proved results:** (i) a Wilson-specific zero-free disc `R_W(P)=u_*/P` (`u_*²e^{u_*}=8P`) and local horn near `β=0` from the exact SU(2) Haar variance `E_0E²=P/4`, improving the available disc by `3.74×-17.6×` over the universal support strip (still `152.6×` to `2.12×10^{12}×` below `δ*`); (ii) sharp real-MGF Herglotz constant `C_*=π²/(4logcosh(π/2))=2.682087739965488` for symmetric laws supported in `[-a,a]` at `r≤π/(2a)`, proved by Jensen in `X²` and monotonicity, replacing `4` in the Carathéodory diagonal bound and proving the sharp candidate value in the natural zero-free-strip symmetric class (global range `[C_*,4]` remains `OPEN`); (iii) exact optimal half-strip extent `s_*` and exact `ρ`-optimised transport effectivity, reducing `N_closure` by `O(1)` (`10.5,1.73,0.69` at `δ=0.6,0.7,1.0`) with `δ*=11/(6π)` unchanged.
- **Not changed:** actual 4D SU(2) Wilson zero-free strip `>δ*`, `B°`, `E`, `(H2)`, `(BL)`, and the Clay mass gap remain `OPEN`; no breakthrough claim is made. All toy/model/abstract statements are labeled accordingly.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
