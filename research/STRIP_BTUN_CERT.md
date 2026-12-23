# report - E1 Certification: the sharp zero-free-strip threshold `δ* = 11/(6π)` for `B°`, multiplicity gap, and certified 2D SU(2) tuned-box constants

**Wave/slot:** report, Campaign C05, Computation/Certification 1 (E1) · **Files:** `REPORT.md`, `checks.py`, `checks.log` (pure Python 3 stdlib, deterministic, **30 PASS / 0 FAIL**, no file reads).

**Scope and labels.** Results below are of four kinds: (i) exact analytic transfer-matrix theorems in explicitly named finite-dimensional / positive-real model classes (`PROVED`); (ii) explicit toy analytic Perron-Frobenius families (`COUNTEREXAMPLE` in those classes, never to actual 4D Wilson); (iii) outward-rounded rational-interval certification of exact 2D SU(2) Wilson heat-kernel constants and of all arithmetic (`PROVED` arithmetic, with `PROVED` continuum 2D Wilson statements); (iv) `NUMERICAL` display values. **Actual 4D SU(2) Wilson `(B°)`/`(B_tun)` remains `OPEN`; no 4D Wilson theorem, mass gap, top-tier/a candidate result, or Clay claim is made.**

---

## 0. Verdict at a glance

1. **Sharp strip-width theorem (`PROVED`, analytic 2×2 PF class).** Let `T(β)` be a holomorphic 2×2 transfer family on a horizontal strip `S_η={|Im β|<η}` containing the real axis, positive primitive on a real interval, with a strict-gap anchor and `Z_T(β)=Tr T(β)^T` zero-free on `S_η` for all sufficiently large `T`. Then `h(β)=-log(λ_1(β)/λ_0(β))` is holomorphic on `S_η` with `Re h>0` and `h>0` on `ℝ`, and the conformal-map Harnack inequality gives the sharp two-sided bound
   \[
   h(x_2)\in\bigl[h(x_1)e^{-\pi(x_2-x_1)/(2\eta)},\;h(x_1)e^{\pi(x_2-x_1)/(2\eta)}\bigr]\qquad(x_1<x_2),
   \]
   with equality for `h(β)=C e^{-πβ/(2η)}`. Along the actual two-loop asymptotic-freedom tuning `β_N=c_1\log N+c_1(51/121)\log\log N+O(1)`, with `c_1=11/(3π²)`, any uniform base gap `h(β_*)≥g_*>0` at one fixed real `β_*` and any strip width `η>δ*:=π c_1/2=11/(6π)=0.583568124670282897…` force
   \[
   q_N:=T_0 h(\beta_N)\ \ge\ c\,N^{1-\delta^*/\eta}(\log N)^{-(51/121)\delta^*/\eta}\longrightarrow\infty
   \]
   for every fixed `t_0>0` with `T_0=⌊Nt_0⌋`. Hence `(B°)` holds with explicit margin `X_{T_0}=log(1+e^{-q_N})→0`; for fixed rank `d`, `q_min≥a_*+log(d-1)` suffices (`d=2`: `q_N≥a_*` exactly). This is a precise positive sense in which zero-free strips imply `(B°)` along Wilson tuning, and it makes the conformal-transport width `δ*` sharp from a second independent direction.

2. **Exact phase transition at `δ*`; no false positive (`PROVED` + `COUNTEREXAMPLE`, 2-state toys).** For the explicit positive-real family `h_{a,c}(β)=a e^{-β/c}`, `ρ=e^{-h}`, `T_h=½[[1+ρ,1-ρ],[1-ρ,1+ρ]]`, the maximal zero-free strip is exactly `πc/2` with zeros on its boundary. At the actual slope `c_1`:
   - `c<c_1` (`η<δ*`): `q_N→0`; both `(B°)` and `(B_tun)` fail for every `a>0` and every `t_0`.
   - `c=c_1` (`η=δ*`): one-loop tuning `β_N=c_1\log N` gives `q_N=t_0 a` (at `t_0=1`, `(B°)⇔a≥a_*`; `(B_tun)` passes for every `a>0` by taking `t_0≥a_*/a`); two-loop tuning gives `q_N=t_0e^{-C}(1+\beta_N/4)^{-51/121}→0`, so `(B_tun)` fails for every `a>0,t_0>0`.
   - `c>c_1` (`η>δ*`): every positive-real `h` with uniform base gap satisfies the theorem and passes `(B°)` for every `t_0>0` eventually.
   Thus `δ*=11/(6π)` is the exact critical width in the 2-state analytic class with uniform base gap; dropping uniform base gap fails (`h_N=ε_N e^{-πβ/(2η)}`, `ε_N→0`), and growing rank fails (`2^N` toy, §4).

3. **Multi-state / entropy wall and 4D status.** In finite rank `d`, the same branchwise Harnack bound gives `B°` once `q_min≥a_*+log(d-1)`; equivalently the exact identity `B°⇔q_min≥a_*+log M_eff` is used. If the rank `d_N` grows with the cutoff, only `q_min≥a_*+log(d_N-1)` (or the trace-transport inequality of §2.3) works; `d_N=2^N` fails for every fixed margin. Actual 4D Wilson transfer rank grows with the spatial volume and no volume-uniform zero-free strip of width `>δ*` (indeed no positive-width strip in 2D SU(2), §4.2) is known; the best rigorous 4D zero-free disc is `0.09≪δ*`. Hence the strip route supplies no actual 4D proof; `(B_tun)` stays `OPEN`.

4. **Certified 2D SU(2) Wilson tuned-box calibration (`PROVED` in exact 2D heat-kernel Wilson).** With `x=2σs²=3g²s²/4` and excited transfer ratios `e^{-x m(m+2)/3}`, `(B°)⇔F(x):=Σ_{m≥1}e^{-x m(m+2)/3}≤δ`. Outward-rounded rational intervals certify, with `30 PASS / 0 FAIL`:
   \[
   \begin{aligned}
   a_*&=9.01085231150215730609079738\ldots,\\
   x_B&=9.01085261192110745152334849\ldots,\qquad F(x_B)=\delta,\\
   x_B-a_*&=\log M_{\rm eff}(x_B)=3.00418950145432551101510\ldots\times10^{-7}>0,\\
   M_{\rm eff}(x_B)-1&=3.00418995271209873222891\times10^{-7},\\
   e^{-5x_B/3}&=3.00418995049111317909879\times10^{-7}\quad(m=2\text{ term; }m\ge3\text{ adds }2.22098555\times10^{-16}),\\
   X(a_*)-1/8192&=3.667002078876753\ldots\times10^{-11}>0,\\
   s_B(g^2=1)&=\sqrt{4x_B/3}=3.46618957202691717818962\ldots .
   \end{aligned}
   \]
   Thus the naive criterion `q:=sE_1=x≥a_*` **fails** at `x=a_*` in an actual (2D) SU(2) Wilson gauge theory; the exact entropy-corrected criterion `x≥a_*+\log M_{\rm eff}(x)` holds with root `x_B`. The 2D `(B_tun)` analogue holds for all `s>s_B(g²)` with margin (`X→0` as `s→∞`).

5. **Constant audit.** The certified bracket excludes the stale display `a_*=9.010852311503` (off by `8.43×10^{-13}`); confirms `x_B=9.0108526119…`, `x_B-a_*=3.00419×10^{-7}`, `X(a_*)-c=3.6670×10^{-11}`; confirms `W_{117}>δ*>W_{118}` for the unrecaled `c=1` equal-gap toy `W_d=arctan(π/\log(d-1))`, while noting that at the actual `c_1`-rescaled strip `c_1W_3=0.502892<δ*` (all `d≥3`), so that multi-state toy does not meet the `η>δ*` hypothesis. The earlier Carathéodory disk bound `|h'|≤2h/η` gives only the nonsharp threshold `η>2c_1=0.7430`; strip Harnack replaces it by the sharp `δ*`.

---

## 1. Setting, constants, and exact finite-`N` identities

Use the conventions of `research/B_ALONG_TUNING.md`, `research/PRINCIPAL_BOX_ATTACK.md`, `research/BTUN_ALGEBRA.md`, `research/2D_ANALOG.md`: for the spatial torus `(2T_0)^3`, temporal extent `T_0` and normalized Wilson transfer operator `R=T/\|T\|` with eigenvalues `1=r_0≥r_1≥…≥0`,
\[
X_{T_0}:=\log\operatorname{Tr}R^{T_0}=\log\Bigl(1+\sum_{j\ge1}r_j^{T_0}\Bigr),\qquad
(B^\circ):\ X_{T_0}\le c:=\frac1{8192},
\]
and `(B_tun)` requires `∃t_0>0 ∀N≫1 ∃T_0∈[3,Nt_0]` with `(B°)` at the actual tuned coupling `β_N`. Put
\[
\delta:=e^c-1,\qquad a_*:=\log(1/\delta),\qquad
q:=-\log\sum_{j\ge1}r_j^{T_0}\quad\text{(excited-trace exponent)},
\]
\[
q_{\rm edge}:=-T_0\log r_1,\qquad M_{\rm eff}:=\sum_{j\ge1}(r_j/r_1)^{T_0}\in[1,d-1]\ \ (r_1>0).
\]
Then `X_{T_0}=log(1+e^{-q})`, and the exact criterion is
\[
(B^\circ)\iff e^{-q}\le\delta\iff q\ge a_*\iff q_{\rm edge}\ge a_*+\log M_{\rm eff},
\]
with `M_eff=1` in rank 2. Also `c_1=11/(3π²)`, `δ*:=πc_1/2=11/(6π)`. Certified constants (`checks.log`):
`δ∈[1.22077763383771076503519670,1.22077763383771076503519671]×10^{-4}`;
`a_*∈(9.010852311502157306090795, 9.010852311502157306090799)`;
`c_1=0.37151100668857182862755803…`; `δ*=0.58356812467028289781924046…`.

The two-loop tuning used in §2 is `ℓ(β_N)=log N+O(1)` with `ℓ(β)=β/c_1-(51/121)\log(1+β/4)`, equivalently
\[
\beta_N=c_1\log N+\frac{51}{121}c_1\log\log N+O(1).
\tag{1.1}
\]
(One-loop tuning means `β_N=c_1\log N+O(1)`.)

---

## 2. Sharp zero-free-strip theorem

### 2.1 Lemma H (strip Harnack inequality; `PROVED`)

Let `h` be holomorphic on `S_η={β∈ℂ:|Im β|<η}`, real positive on `ℝ`, and `Re h>0` on `S_η`. Then for all real `x_1<x_2`,
\[
h(x_1)e^{-\pi(x_2-x_1)/(2\eta)}
\le h(x_2)\le
h(x_1)e^{\pi(x_2-x_1)/(2\eta)}.
\tag{2.1}
\]
Both constants are sharp: `h(β)=C e^{-πβ/(2η)}` and `h(β)=C e^{+\piβ/(2η)}` satisfy the hypotheses and attain the lower, respectively upper, equality.

**Proof.** The map `ζ=e^{πβ/(2η)}` sends `S_η` conformally onto the right half-plane `H={Re ζ>0}` (since `|arg ζ|=π|Imβ|/(2η)<π/2`). Put `F(ζ)=h((2η/π)\log ζ)` and `u=Re F`, a positive harmonic function on `H`. Let `0<ζ_1<ζ_2`. The Möbius map `w=(ζ-ζ_2)/(ζ+ζ_2)` sends `H` onto `𝔻` with `w(ζ_2)=0` and `|w(ζ_1)|=(ζ_2-ζ_1)/(ζ_2+ζ_1)`. The disk Harnack inequality `(1-|w|)/(1+|w|)≤u(ζ)/u(ζ_2)≤(1+|w|)/(1-|w|)` at `ζ=ζ_1` gives
\[
\frac{\zeta_1}{\zeta_2}\le\frac{u(\zeta_1)}{u(\zeta_2)}\le\frac{\zeta_2}{\zeta_1}.
\]
Since `u(e^{πx/(2η)})=Re h(x)=h(x)`, this is (2.1). For `h=C e^{-πβ/(2η)}`, `F=C/ζ` has `Re F=C Re ζ/|ζ|²>0` and `u(ζ_1)/u(ζ_2)=ζ_2/ζ_1`, attaining the lower bound. ∎

### 2.2 Theorem 1 (strip width `η>δ*` forces `B°`; `PROVED`)

Let `T_N(β)` be a family of holomorphic `2×2` matrices on `S_η` (or a fixed-rank family, see Corollary 2.2) such that, uniformly in `N`:
1. on a real interval `I⊂S_η∩ℝ`, `T_N(x)` is entrywise nonnegative and primitive, with real anchor `β_*∈I` where the eigenvalue gap is strict;
2. `Z_T(β;N):=Tr T_N(β)^T` is zero-free on `S_η` for every `T≥T(N)` (all sufficiently large `T`);
3. there is `g_*>0` with `h_N(β_*):=-log(λ_1(β_*)/λ_0(β_*))≥g_*` for all `N` (uniform base gap).

If `η>δ*`, then at the two-loop tuning (1.1), for every fixed `t_0>0` and `T_0=⌊Nt_0⌋`, for all sufficiently large `N`,
\[
q_N:=T_0h_N(\beta_N)\ge
t_0g_*e^{\pi\beta_*/(2\eta)}\,N^{1-\delta^*/\eta}\,(\log N)^{-(51/121)\delta^*/\eta}e^{-O(1)}\xrightarrow[N\to\infty]{}\infty,
\tag{2.2}
\]
and hence `X_{T_0}=log(1+e^{-q_N})→0`, so `(B°)` holds, and in particular `(B_tun)` holds with an explicit eventual margin.

**Proof.** By `research/ZERO_FREE_GAP_LEMMA.md` Theorem C/Corollary C1, for connected `S_η` (simply connected), `det T_N` not identically zero, a strict real gap anchor and zero-freeness of `Z_T` for all large `T`, the eigenvalues of `T_N(β)` have global holomorphic branches with `|λ_1(β)|<|λ_0(β)|` on `S_η`. Since `λ_0>0` and `λ_1>0` on the real interval `I`, `h_N=-log(λ_1/λ_0)` is a holomorphic logarithm on `S_η` with `Re h_N>0` and real positive values on `I`. Apply Lemma H with `x_1=β_*`, `x_2=β_N` (eventually `β_N>β_*`):
\[
h_N(\beta_N)\ge g_*e^{-\pi(\beta_N-\beta_*)/(2\eta)}.
\]
Multiply by `T_0=⌊Nt_0⌋=(1+o(1))Nt_0` and insert (1.1):
`πβ_N/(2η)=(δ*/η)[\log N+(51/121)\log\log N+O(1)]`, giving (2.2). Since `1-δ*/η>0`, `q_N→∞`; then `Σ_{j≥1}r_j^{T_0}=e^{-q_N}→0` and `X_{T_0}=log(1+e^{-q_N})<c` eventually. ∎

**Corollary 2.2 (fixed rank `d`, non-degenerate branches).** Assume the hypotheses of Proposition E of `research/ZERO_FREE_GAP_LEMMA.md` (holomorphic eigenvalue branches `λ_j`, pairwise distinct normalized moduli, anchor, zero-freeness for all large `T`) and uniform base gaps `h_{j,N}(β_*)=-log|λ_j/λ_0|(β_*)≥g_*>0` (`j=1,…,d-1`). Then each `h_{j,N}` is positive-real on `S_η`, Lemma H gives `h_{j,N}(β_N)≥g_*e^{-π(β_N-β_*)/(2η)}`, so `q_min:=T_0\min_j h_{j,N}(β_N)` satisfies (2.2), and
\[
\sum_{j=1}^{d-1}e^{-T_0h_{j,N}(\beta_N)}\le(d-1)e^{-q_{\min}}\le\delta
\quad\text{once}\quad q_{\min}\ge a_*+\log(d-1).
\]
For rank growing with `N`, the same proof yields `(B°)` whenever `q_min≥a_*+\log(d_N-1)` (or, more generally, `X_{\beta_*}(Θ_N)≤c` at the transported time of Corollary 2.3). For `d=2` the shift is `0` and `(B°)⇔q_N≥a_*` exactly.

### 2.3 Trace transport (`PROVED` under the same branch hypotheses)

For any rank and base point `β_*`, Lemma H implies the deterministic inequality
\[
\sum_{j\ge1}e^{-T_0h_{j,N}(\beta_N)}
\le \sum_{j\ge1}e^{-\Theta_N h_{j,N}(\beta_*)},
\qquad
\Theta_N:=T_0e^{-\pi(\beta_N-\beta_*)/(2\eta)}.
\tag{2.3}
\]
Thus a base-point trace bound `X_{\beta_*}(\Theta_N)≤c` at the (still large) transported time `Θ_N` implies `(B°)` at the tuned point. This separates the two roles of `η>δ*`: the factor `N^{1-δ*/η}` must beat the base-point thermal trace and the entropy/rank term; neither is supplied by zero-freeness alone. In particular, if `β_*` is a fixed strong-coupling point with a uniform transfer gap and subexponential base density, (2.3) gives a conditional route; actual 4D Wilson does not have a volume-uniform `η>δ*` strip, so this remains a model-class theorem.

### 2.4 Sharp phase diagram; the critical toy (`PROVED` / `COUNTEREXAMPLE`)

For `a>0,c>0`, set
\[
h_{a,c}(\beta)=a e^{-\beta/c},\quad
\rho(\beta)=e^{-h_{a,c}(\beta)},\quad
T_{a,c}(\beta)=\frac12\begin{pmatrix}1+\rho&1-\rho\\1-\rho&1+\rho\end{pmatrix}.
\tag{2.4}
\]
Then `T_{a,c}` is entire, symmetric, strictly positive stochastic (hence PF/PSD/reflection-positive) for real `β`; `Z_T(\beta)=1+\rho(\beta)^T`. Since `Re h_{a,c}>0` iff `|Im β|<πc/2`, `Z_T` is zero-free on the strip `|Im β|<πc/2` for every `T`, and zeros occur exactly when `T h_{a,c}(\beta)=(2k+1)iπ`, i.e.
\[
\beta=\log\frac{aT}{(2k+1)\pi}-i\frac{\pi c}{2}-2\pi i\,c\ell
\qquad(k\in\mathbb Z,\ \ell\in\mathbb Z),
\]
on the boundary. Hence the maximal zero-free strip half-width is exactly `πc/2`. Now set `c=c_1 (\eta/δ*)`:
- **`η<δ*` (`c<c_1`):** at one-loop or two-loop tuning, `q(T_0)=T_0h_{a,c}(\beta_N)\le t_0aN^{1-c_1/c}/(\log N)^{\cdots}\to0`; thus `X_{T_0}=log(1+e^{-q})→log2>c` for every `T_0≤Nt_0`. Both `(B°)` and `(B_tun)` fail for every `a>0,t_0>0`, despite zero-free strip `η` and uniform base gap `h(0)=a`.
- **`η=δ*` (`c=c_1`):** at one-loop tuning `β_N=c_1\log N+O(1)`, `q(T_0)=T_0 a e^{-\beta_N/c_1}\to t_0a`; for `t_0=1`, `(B°)⇔a≥a_*` (equality at `a=a_*`), and `(B_tun)` passes for every `a>0` with `t_0≥a_*/a` (quantifier-repaired vs report's two-loop statement). At the actual two-loop tuning (1.1),
  \[
  q(T_0)=T_0a e^{-\beta_N/c_1}
  =(t_0+o(1))\,a\,e^{-C}(1+\beta_N/4)^{-51/121}\to0
  \]
  uniformly for `0<T_0≤Nt_0`; hence `X_{T_0}→log2>c` and `(B_tun)` **fails for every `a>0,t_0>0`**, despite maximal strip width exactly `δ*`.
- **`η>δ*` (`c>c_1`):** Theorem 1 applies (uniform base gap `a`), so `q→∞` and `(B°)` holds with every fixed `t_0>0` eventually.

Thus `δ*` is the exact critical strip width in the 2-state analytic class with uniform base gap. If uniform base gap is dropped, take `h_N(\beta)=\varepsilon_N e^{-\pi\beta/(2\eta)}`, `\varepsilon_N→0` with `η>δ*` arbitrary: `T_{h_N}` is zero-free on `S_η` and PF with `q_N≈t_0\varepsilon_NN^{1-\delta*/\eta}→0` for `\varepsilon_N=N^{-(1-\delta*/\eta)-1}`, so `(B_tun)` fails. This shows hypothesis 3 is indispensable for every `η`.

**Remark (relation to earlier report results).** `research/ZERO_FREE_GAP_LEMMA.md`/report Opening-6 reports proved `η=δ*`-width toy obstructions and the local Carathéodory derivative bound `|h'|≤2Re h/η` (which yields only the weaker sufficient strip threshold `η>2c_1=0.7430`). The strip Harnack bound (2.1) is strictly sharper and gives the matching positive direction at the exact transport width `δ*=11/(6π)`. The fixed-`N` statement "zero-free strips give no lower bound on the gap" remains correct without tuning; Theorem 1 says that along Wilson-type tuning with a uniform base gap and `η>δ*`, zero-freeness does force `(B°)`.

---

## 3. Certified computation I: constants and the exact 2D SU(2) Wilson tuned box

The exact 2D SU(2) heat-kernel transfer (`research/2D_ANALOG.md`) has single-link character coefficients `e_m(β)=(I_m(β)-I_{m+2}(β))/(m+1)`, `m=0,1,2,…`, transfer eigenvalues `e_m(β)^{L_x}` on the spatial circle, and principal-like scaling `L_x=2Ns`, `T_N=Ns`, `β_N=4N²/g²`. With `σ=3g²/8`, `x=2σs²=3g²s²/4`, the continuum principal limit has `Z(x)=Σ_{m≥0}e^{-x m(m+2)/3}` and excited ratios `r_m=e^{-x m(m+2)/3}`; hence `X(x)=log Z(x)`, `X≤c⇔F(x)=Σ_{m≥1}e^{-x m(m+2)/3}≤δ`.

**Theorem 2 (2D SU(2) tuned-box threshold and multiplicity gap; `PROVED` with certified arithmetic).**
(a) `F` is strictly decreasing on `(0,∞)` with `F(x)→∞` as `x↓0` and `F→0` as `x→∞`; it has a unique root `x_B` with `F(x_B)=δ`, and `(B°)⇔x≥x_B`.
(b) The edge exponent is `q=sE_1=x` (with `E_1=x/s` the 2D flux gap), the effective multiplicity is `M_eff(x)=1+Σ_{m≥2}e^{-x(m(m+2)/3-1)}`, and exactly
\[
(B^\circ)\iff x-\log M_{\rm eff}(x)\ge a_*\iff x\ge a_*+\log M_{\rm eff}(x),
\]
with equality at `x=x_B`; `x_B-a_*=\log M_{\rm eff}(x_B)>0`.
(c) Certified rational interval values (`checks.log`, scale `10^{60}`):
\[
\begin{array}{c|c}
\text{quantity}&\text{certified bracket / value}\\ \hline
a_*&(9.010852311502157306090795,\ 9.010852311502157306090799)\\
x_B&(9.010852611921107451523346,\ 9.010852611921107451523350)\\
x_B-a_*&(3.004189501454325474,\ 3.004189501454325555)\times10^{-7}\\
M_{\rm eff}(x_B)-1&(3.00418995271209873222890,\ 3.00418995271209873222892)\times10^{-7}\\
e^{-5x_B/3}&(3.00418995049111317909878,\ 3.00418995049111317909880)\times10^{-7}\\
M_{\rm eff}(a_*)-1&(3.00419145690512958117765,\ 3.00419145690512958117766)\times10^{-7}\\
X(a_*)-c&>3.6670020\times10^{-11}\quad(\text{Decimal value }3.667002078876753\times10^{-11})\\
s_B(g^2=1)&(3.466189572026917178189621,\ 3.466189572026917178189625)
\end{array}
\]
(d) Consequently `(B°)` fails at `x=a_*` though `q=a_*`: the single-gap criterion without multiplicity fails in actual 2D SU(2) Wilson. For every `g²>0`, with `s_B(g²)=sqrt(4x_B/(3g²))`, the continuum-principal 2D box satisfies `(B°)` for all `s≥s_B(g²)`, and the finite-`N` heat-kernel approximation converges to it, so the 2D `(B_tun)` analogue holds (for each fixed `s>s_B(g²)`, all sufficiently large `N` pass with explicit margin). The shift `x_B-a_*=3.00419×10^{-7}` is exactly the entropy correction `log M_eff(x_B)`, dominated by the neutral `m=2` excitation `e^{-5x_B/3}`.

**Proof of certification.** `checks.py` implements outward-rounded integer interval arithmetic at scale `10^{60}`: (i) `π` is bounded by Machin's formula `16 atan(1/5)-4 atan(1/239)` with alternating-series rational brackets; (ii) `e^c` by a positive Taylor series with geometric tail; (iii) `e^{-q}` by argument reduction `e^{-q}=(e^{-q/n})^n`, `n=⌈4q⌉`, alternating Taylor intervals with `|q/n|≤1/4`, and interval binary powering; (iv) the series `F(x)` and `M_eff(x)` truncate at `m=12` with rigorous tail `≤2·2^{-1666}` (respectively `≤2·2^{-531}`); (v) monotonicity of `F` certifies `F(x_lo)>δ>F(x_hi)` at rational endpoints `x_lo,x_hi` of width `4×10^{-24}`, isolating `x_B`; (vi) `a_*` is certified by `e^{-a_lo}>δ>e^{-a_hi}`; (vii) `X(a_*)-c>0` is certified from `F(a_*)>δ` via `log(1+x)≥x/(1+x)`. All 30 assertions pass deterministically in `<1 s`.

---

## 4. Audit, red-team, and scope limitations

1. **Native hypotheses are sharp.**
   - *All large `T` zero-freeness:* a single fixed `T` zero-free only avoids `N`-th roots of `-1` on the strip and does not force `|ρ|<1` (report example `ρ=0.5e^β`); our use of the report Joukowski theorem requires all sufficiently large `T`.
   - *Uniform base gap:* necessary for every `η` (§2.4 `ε_N` family).
   - *Fixed rank / entropy:* `d_N` growing invalidates any fixed `a_*+ε` criterion; e.g. `T_N=(1-r_N)J_{d_N}/d_N+r_NI` with `d_N=2^N`, `r_N=e^{-(a_*+ε)/N}` has edge exponent `a_*+ε` and zero-free strip but fails `(B°)` for all large `N` (report). Theorem 1 is a per-branch statement and does not beat rank growth.
   - *Uniform base gap alone does not replace `η>δ*`:* at `η<δ*` the `ε_N`/toy families fail with uniform base gap; at `η=δ*` two-loop tuning fails `(B_tun)` for every `a`,t_0.

2. **2D SU(2) zero-wall vs 2D `(B_tun)` - no contradiction.** `research/ZEROS.md` proves Fisher zeros of the 2D SU(2) `n×n` torus pinch the real axis with `Im β\asymp π/(n²g'(β_t))≈11.467/n²→0`; there is no volume-uniform positive-width zero-free strip in 2D SU(2). Yet the 2D `(B_tun)` analogue holds (Theorem 2): its tuning is quadratic `β_N=4N²/g²` and the physical box grows with `s`, so zero-free strips are sufficient, not necessary, for `(B°)`. This is an exact Wilson-model check that no converse "`(B_tun)⇒` volume-uniform strip" can hold; in 4D all known rigorous zero-free discs (`0.09`, `0.0026`, elementary strips) lie far below `δ*=0.583568`, and the 2D pinch theorem rules out proving `η>δ*` from general positivity/reflection positivity.

3. **Audit of inherited constants and report claims.**
   - `a_*`: true `9.01085231150215730609…`; the older 12-dp `9.010852311503` is excluded by the rational bracket (error `8.43×10^{-13}`). `log8192-a_*∈(6.1035777131716,6.1035777131717)×10^{-5}` certified.
   - `x_B=9.0108526119`, `x_B-a_*=3.00419×10^{-7}`, `X(a_*)-c=3.6670×10^{-11}` all confirmed and sharpened by rational intervals. `M_eff(x_B)-1` exceeds the leading `m=2` term by `2.22098555×10^{-16}` (the `m=3` term), as expected.
   - `research/2D_ANALOG.md`'s `x_B` is the exact root of the full tower; the leading-two-term approximation differs at the `~10^{-7}` level; the certified value is the full-tower one.
   - report's rank-`d` `c=1` strip threshold `W_{117}>δ*>W_{118}` is confirmed (`W_117=0.5839916`, `W_118=0.5831620`, `δ*=0.5835681`). At the actual `c_1`-rescaled width, however, `c_1W_d≤c_1π/2=δ*`, strictly `<δ*` for all `d≥3` (`c_1W_3=0.502892`), so that multi-state family does not violate Theorem 1's `η>δ*` conclusion; the `d=2` critical toy is the sharp obstruction at `η=δ*`.
   - report's disk Carathéodory bound `|h'|≤2h/η` is valid; it gives only `η>2c_1=0.7430` for growth of `q_N`. Lemma H gives the sharp `δ*=πc_1/2=0.583568`.
   - The equal-gap rank-`d` toy with `h=a e^{-β/c_1}`: at one-loop tuning `q(T_0)=T_0a e^{-\beta_N/c_1}→t_0a` only for `d=2` criticality; for `d≥3` its actual strip is `c_1W_d<δ*`, so it falls in the `η<δ*` phase and fails `(B°)` for every `a>0` eventually at fixed `t_0`-consistent with both report and Theorem 1.

4. **What is not proved.** No claim about actual 4D SU(2) Wilson `(B°)`, `(B_tun)`, `(P)`, or a mass gap. No volume-uniform 4D zero-free strip `η>δ*` is known or claimed; no 4D entropy/rank bound is known. Theorem 1 and the toy phase diagram are statements in the named analytic finite-dimensional/model transfer classes; Theorem 2 is actual Wilson in 2D only. The external literature check (report survey) found no 4D weak-coupling input changing these labels; no external material is copied here.

5. **Consumer bridge.**
   - *To C05/C06 truncation:* the certified engine `exp_neg_bounds`, `F_interval`, `Meff_interval` gives reproducible rational bracketing for tuned-box trace sums with explicit tail constants; the exact 2D SU(2) values `(x_B, M_eff(x_B), s_B)` provide a calibration target any adaptive character-truncation engine must reproduce in the heat-kernel limit.
   - *To `(B_tun)⇒E`:* once `(B°)` holds at a tuned box with the stated margin, `research/B_ALONG_TUNING.md` §2.4 (MAC(2)) gives Smith `E`; Theorem 1/Trace transport is an abstract sufficient route only if a 4D strip `η>δ*` plus uniform base trace/rank control were proved.
   - *To 4D actual Wilson:* the exact target remains `q≥a_*+\log M_eff` (or `X_{T_0}≤1/8192`) along the tuning, with known fixed-box obstructions (`X→log2` at fixed `T`) and free/toron obstructions at weak box coupling. No route from current zero-free radii crosses the gap `0.09<δ*` and rank wall; `(B_tun)` stays `OPEN`.

---

## 5. Reproducibility

From this directory: `python3 checks.py` (or `python3 -u checks.py`) reproduces the **30 PASS / 0 FAIL** log in `checks.log` in ~0.7 s, using only Python 3 standard library (`fractions`, `decimal`, `math`, `sys`, `time`). No files are read and no randomness is used. Rational intervals at scale `10^{60}` are outward-rounded; all headline inequalities are certified in exact integer/Fraction arithmetic, while only the small exponent-margin table and the `W_d` float checks are `NUMERICAL`.

Labels: `PROVED` (Lemma H, Theorem 1, Corollaries 2.2-2.3, Theorem 2 in exact 2D SU(2) Wilson, certified rational arithmetic); `COUNTEREXAMPLE` (toy families (2.4), `ε_N` non-uniform-base family, rank-growing family - all abstract/model class); `NUMERICAL` (display values/float table); `OPEN` (actual 4D SU(2) Wilson `(B°)`/`(B_tun)`, mass gap, Clay).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
