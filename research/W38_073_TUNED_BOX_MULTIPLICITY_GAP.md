# report - Tuned-box multiplicity gap: exact entropy-edge law, Bessel-rotor calibration, and C06 truncation bridge

**Slot:** report (Campaign C05, Proof/Breach 4 · synthesis thread)
**Labels used strictly:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`.
**Scope:** everything below labelled `PROVED` is finite algebra, a finite-dimensional/trace-class spectral theorem, an exact Bessel-model statement, or an interval-certified computation for an explicitly named solvable testbed. **No actual 4D SU(2) Wilson theorem is proved or refuted here; `(B_tun)`, `B°` along tuning, `(P)`, and the 4D mass gap remain `OPEN` (Clay unsolved).**

---

## 0. Verdict card

| # | Result | Label | Where |
|---|---|---|---|
| 1 | Exact tuned-box criterion `B° ⇔ q−log M_eff ≥ a_*` (`q=−sE_1`, `M_eff=Σ_{j≥1}e^{-s(E_j−E_1)}`), pinned/moving quantifiers, and shortest `(B_tun)` chain to `E` | `PROVED` (algebra / synthesis; actual Wilson `OPEN`) | §1 |
| 2 | **Multiplet refinement:** if the lowest excitation has multiplicity `m`, `B° ⇒ q ≥ a_*+log m`; flux-sector decomposition `M_eff = M_eff^{(0)}+Σ_{e≠0} e^{s(E_1−E_{e,0})}M_eff^{(e)}`; exact flux-tower / neutral margins | `PROVED` (positive-spectrum algebra) | §2 |
| 3 | **Bessel-rotor scaling theorem:** the single-plaquette SU(2) Wilson convolution operator `R_β` with eigenvalues `r_n=I_{n+1}(β)/I_1(β)` (mult. `(n+1)^2`) has exact class-function trace `1+Σ_{n≥1}r_n^M → Z(x)=Σ_{m≥0}e^{-x m(m+2)/3}`, `x=3M/(2β)`; threshold `β_c(M)` obeys `3M/(2β_c(M))→x_B` | `PROVED` (analytic) + `NUMERICAL` table | §3 |
| 4 | **Certified rotor threshold:** `x_B ∈ [9.01085261192110745152334849118633700194…, …33700435…]` (width `2.4e−36`), `x_B−a_* = log M_eff(x_B) = 3.0041895014543…×10⁻⁷`, `X(a_*)−c = 3.66700×10⁻¹¹ > 0`; hence in 2D SU(2) Wilson the bare edge criterion `q≥a_*+ε` is **false for every `0≤ε<x_B−a_*`** (explicit certified counterexample at `ε=10⁻⁷`) | `PROVED` (interval-certified) / `COUNTEREXAMPLE` (2D Wilson, not 4D) | §4 |
| 5 | **C06-C05 adaptive-truncation bridge:** for the single-plaquette convolution operator `0 ≤ S_M(β)−S_M^{(N)}(β) ≤ η_N(β)^2` for all `M≥2` (equality at `M=2`), where `η_N=(Σ_{n>N}(n+1)^2r_n^2)^{1/2}`; certified `η_{22}(10)≤2.3555×10⁻⁹` (`η²≤5.548×10⁻¹⁸`), `η_{112}(20)≤2.5203×10⁻⁷⁸` (`η²≤6.352×10⁻¹⁵⁶`); AF-tuned schedule `N_pos(β_N)=0.8298… log N+0.32396 log log N+O(1)` | `PROVED` (bridge + certified values); report schedule asymptotics `PROOF SKETCH WITH GAPS` | §5 |
| 6 | **Free-tower / multiplet obstructions and calibrated margins:** finite-box criterion cannot be decided by the edge exponent alone; exact model thresholds `x_scalar=12.2374530986…`, one-particle momentum tower `12.2373835433…`, flux tower `y_F=10.1246396410…` (`s√σ≥√(y_F/2)=2.24995996>2.12259892=√(a_*/2)`), full-`L²(SU(2))` multiplicity-weighted rotor `x_B^{full}=10.3971467397…` (`−a_*=log4+6.7×10⁻⁸`) | `PROVED` (named classes) / `NUMERICAL` certified roots | §4-§6 |
| - | Actual 4D SU(2) Wilson `(B_tun)` / `B°` along tuning | **`OPEN`** | §6 |

---

## 1. Exact synthesis chain (shortest rigorous path)

### 1.1 Pinned principal box and the exact criterion (`PROVED` algebra; inputs quoted)

Fix cutoff index `N`, spatial lattice side `2T_N` with `T_N=\lfloor Ns\rfloor`, `s_N:=T_N/N`, `a_N=1/N`, and let `R_{N,s}=T_{(2T_N)^3}(\beta_N)/\|T\|` be the normalized positive self-adjoint Wilson transfer operator on gauge-invariant wavefunctions, with eigenvalues `1=r_0>r_1≥r_2≥…≥0` and physical excitation energies `E_j^{(N,s)}:=-N\log r_j≥0`. Put `b_j:=r_j^{T_N}=e^{-s_NE_j^{(N,s)}}`. Then for every finite `N` (`PROVED` transfer identity; `BTUN_SPECTRAL` (1.1), `ONEBOX_TRACE_ATTACK` (0.3)-(0.4)):

\[
X_N(s):=\log\operatorname{Tr}R_{N,s}^{T_N}
=\log\Bigl(1+\sum_{j\ge1} e^{-s_NE_j^{(N,s)}}\Bigr)=\log(1+S_{N,s}),
\qquad
S_{N,s}:=\sum_{j\ge1}r_j^{T_N}.
\]

With `c:=1/8192=1.220703125×10^{-4}`, `δ:=e^c−1=1.2207776338377108…×10^{-4}`, `a_*:=\log(1/δ)=9.01085231150215730609…`:

\[
X_N(s)\le c \iff S_{N,s}\le\delta \iff d_B(s):=-\log S_{N,s}\ge a_*.
\tag{1.1}
\]

The moving-box `(B_tun)` (`∃t_0>0 ∀N≫1 ∃T_0∈[3,Nt_0]` with `X≤1/8192`) is equivalent, up to `t_0↦15t_0` and integer rounding (v4 Thm 13(a), `QUOTE`), to the pinned statement `∃s>0 ∀N≫1: X_N(s)≤c`; under the fixed-box continuum spectral convergence hypothesis `(P)_s` (OPEN for 4D SU(2)) it becomes `∃s>0: z(s)+φ(s)≤δ` with `z,φ` the neutral/flux continuum excited traces.

For every finite or trace-class positive spectrum define the **edge exponent** and **effective multiplicity**

\[
q:=-\log(r_1^{T_N})=-T_N\log r_1=s_NE_1^{(N,s)}\ge0,
\qquad
M_{\rm eff}:=\frac{S_{N,s}}{r_1^{T_N}}
=\sum_{j\ge1} e^{-s_N(E_j^{(N,s)}-E_1^{(N,s)})}\in[1,\infty].
\tag{1.2}
\]

**Theorem 1.1 (tuned-box entropy-multiplicity law; `PROVED`).** For every positive spectrum with `r_1>0`, identically

\[
\boxed{\ B^\circ\text{ at }(T_N,s,\beta_N)\iff d_B(s)=q-\log M_{\rm eff}\ge a_*
\iff q\ge a_*+\log M_{\rm eff}\ }
\tag{1.3}
\]

with exact deficit `q-\log M_{\rm eff}-a_*=\log(\delta/S_{N,s})`. Equivalently, the $\ell_{T_N}$ spectral radius $\lambda_{\rm tr}:=S_{N,s}^{1/T_N}$ satisfies the exact criterion $-T_N\log\lambda_{\rm tr}\ge a_*$.

*Proof.* `S_{N,s}=r_1^{T_N}M_{\rm eff}`, so `-\log S_{N,s}=-T_N\log r_1-\log M_{\rm eff}=q-\log M_{\rm eff}`; combine with (1.1). ∎

### 1.2 Shortest chain and sharp multiplicity warning

Combining (1.1)-(1.3) with prior exact results gives the complete chain:

1. `(B_tun)` pinned: `∃s>0 ∀N≫1: q_N(s)\ge a_*+\log M_{\rm eff}(N,s)` (`PROVED` equivalence, (1.3)).
2. Under `(P)_s`: continuum form `sE_1(s)\ge a_*+\log M_{\rm eff}^{cont}(s)` with `M_eff^cont=z(s)+φ(s)` split; equivalently `X_cont(s)≤c` (`PROVED-CONDITIONAL` on `(P)_s`, `OPEN` for Wilson).
3. `(B_tun)+MAC(2)⇒E` (`QUOTE`, report/`B_ALONG_TUNING`); `E⇔(B_*(x))` on `x∈[δ_{10}^{max},x_*]` (`QUOTE`); hence the single missing Wilson input is exactly one tuned box with `q_N−\log M_eff≥a_*` uniformly.

The naive criterion `q_N≥a_*+\varepsilon` is:
- **exact** for two-state positive spectra (`M_eff=1`, `ε=0`);
- **necessary** always (`M_eff≥1`);
- **not sufficient** for any fixed `ε>0` without a multiplicity/entropy bound: for `d`-state equal multiplets `M_eff=d−1` and the sharp threshold is `a_*+\log(d-1)` (report Thm 2, report Thm 3.1, report Thm 3.1-3.3); in unbounded rank the deficit `\log M_eff` can exceed every fixed `ε`;
- **independent of zero-free strips / analyticity / compact-substrip gaps / AF running**: explicit entire positive PSD PF families with maximal zero-free strip `π/2` (or critical AF strip `δ^*=11/(6π)=0.583568…`) have both outcomes (report Thm 5, report §4, report §4.2, report §3).

Our contribution below is to evaluate and certify the **multiplicity term** `\log M_eff` in a genuine Wilson-character solvable family, prove its continuum calibration and its C06 truncation stability, and record exact tower margins.

---

## 2. Sharp multiplet and flux refinements (`PROVED`)

### 2.1 Multiplet lower bound

**Proposition 2.1 (`PROVED`).** Let `1=r_0≥r_1≥…≥0` be a positive trace-class spectrum. If the top excited eigenvalue has multiplicity `m≥1` (i.e. `r_1=…=r_m>r_{m+1}`), then

\[
M_{\rm eff}\ge m,\qquad q\ge a_*+\log M_{\rm eff}\ge a_*+\log m,
\tag{2.1}
\]

so `B°` requires the edge exponent to exceed the two-state threshold by at least `\log m`. More generally `M_eff = m + \sum_{j>m} e^{-s_N(E_j-E_1)}` includes every near-degenerate level.

*Proof.* Each of the `m` equal edge levels contributes `e^{-s(E_j-E_1)}=1` to `M_eff`. ∎

*Example.* In the single-plaquette operator of §3 the `n=1` eigenvalue `r_1` has multiplicity `(1+1)^2=4`, forcing `\log M_eff≥\log 4`. In §4 the exact rotor threshold with full `L^2(SU(2))` multiplicities is `x_B^{full}=10.39714673968…>a_*+\log4=10.39714667262…` - a direct numerical instance of (2.1), with excess `6.71\times10^{-8}` accounted for by the `n=2` tower (`9e^{-8x/3}`).

### 2.2 Flux-sector decomposition and tower margin

The Wilson transfer operator splits as `R=\bigoplus_{e\in\mathbb Z_2^3}R_e` into the 8 centre-flux sectors; let `E_{e,j}` be all sector energies and `E_1=\min_{e,j≥1?}E_{e,j}` the global excited edge (vacuum `e=0,j=0` removed). Then identically

\[
M_{\rm eff}=M_{\rm eff}^{(0)}+\sum_{e\ne0}e^{s_N(E_1-E_{e,0})}M_{\rm eff}^{(e)},\qquad
M_{\rm eff}^{(e)}:=\sum_{j\ge0}e^{-s_N(E_{e,j}-E_{e,0})}\ge1.
\tag{2.2}
\]

If the lowest excitation is neutral (`E_1=E_{0,1}=:m_g`) and the seven flux-sector bottoms satisfy `\Delta_e:=E_{e,0}`, then `M_{\rm eff}\ge 1+\sum_{e\ne0}e^{-s(\Delta_e-m_g)}`, giving

\[
B^\circ\Rightarrow s\,m_g\ge a_*+\log\Bigl(1+\sum_{e\ne0}e^{-s(\Delta_e-m_g)}\Bigr).
\tag{2.3}
\]

In the confining string/flux picture (`PROOF SKETCH WITH GAPS` for actual 4D Wilson; exact in the flux-length EFT class) the seven sectors have `s\Delta_e=y|v_e|`, `y=2s^2\sigma`, with winding lengths `|v_e|\in\{1,1,1,\sqrt2,\sqrt2,\sqrt2,\sqrt3\}` (3 single-plane, 3 two-plane, 1 three-plane). Dropping the neutral term gives the **flux-tower certificate**

\[
3e^{-y}+3e^{-\sqrt2\,y}+e^{-\sqrt3\,y}\le\delta,
\tag{2.4}
\]

whose exact root is certified in §4 as `y_F=10.124639641029…`, so

\[
s\sqrt{\sigma}\ge\sqrt{y_F/2}=2.2499599598\ldots>2.1225989154\ldots=\sqrt{a_*/2}.
\tag{2.5}
\]

The flux-EFT threshold is pushed up by `+6.0%` over the naive single-sector edge bound `2.1226`; both exceed the edge `a_*` logic purely through the multiplicity/tower term.

---

## 3. Bessel-rotor scaling theorem for the single-plaquette Wilson convolution operator

### 3.1 The operator (`PROVED`)

Let `dg` be normalized Haar measure on `SU(2)` and `q_\beta(\theta)=e^{\beta\cos\theta}/c_0(\beta)`, `c_0=2I_1(\beta)/\beta`, be the single-plaquette Wilson density. Its character expansion is

\[
q_\beta=\sum_{n\ge0}(n+1)\,r_n(\beta)\,\chi_n,\qquad
r_n(\beta)=\frac{I_{n+1}(\beta)}{I_1(\beta)},\quad r_0=1,
\tag{3.1}
\]

with `\chi_n=U_n(\cos\theta)` normalized by `\int\chi_m\chi_n\,dg=\delta_{mn}`. Define the convolution (Markov) self-adjoint trace-class operator `(R_\beta f)(U)=\int q_\beta(V)f(V^{-1}U)\,dg(V)` on `L^2(SU(2))`. By Peter-Weyl, `R_\beta` acts by `r_n(\beta)` on the matrix coefficients of the spin-`n/2` representation (dimension `n+1`); hence on full `L^2` the eigenvalue `r_n` has multiplicity `(n+1)^2`, and on conjugation-invariant (class, i.e. gauge-invariant 0+1D) functions multiplicity 1. Therefore exactly

\[
\operatorname{Tr}_{L^2}R_\beta^{M}=1+\sum_{n\ge1}(n+1)^2 r_n(\beta)^M,
\qquad
\operatorname{Tr}_{\rm class}R_\beta^{M}=1+\sum_{n\ge1}r_n(\beta)^M .
\tag{3.2}
\]

### 3.2 Scaling limit (`PROVED`)

**Theorem 3.1 (Bessel-rotor scaling limit).** Fix `x>0`, put `\beta_M:=3M/(2x)` and `M\to\infty`. Then for every `n≥1`,

\[
-\log r_n(\beta_M)\cdot M \longrightarrow \frac{x}{3}n(n+2),
\tag{3.3}
\]

and the sums converge (dominated convergence):

\[
\operatorname{Tr}_{\rm class}R_{\beta_M}^{M}\longrightarrow Z(x):=\sum_{m\ge0}e^{-x m(m+2)/3},
\qquad
\operatorname{Tr}_{L^2}R_{\beta_M}^{M}\longrightarrow Z_{\rm full}(x):=\sum_{m\ge0}(m+1)^2e^{-x m(m+2)/3}.
\tag{3.4}
\]

Consequently, if `\beta_c(M)` is the unique threshold with class-function excited trace `\sum_{n≥1}r_n(\beta_c(M))^M=\delta`, then `\theta_M:=3M/(2\beta_c(M))\to x_B`, where `x_B` is the certified root of `Z(x_B)=e^c` (§4). Likewise the full-`L^2` threshold converges to `x_B^{full}` (root of `Z_{\rm full}(x_B^{full})=e^c`).

*Proof.* From `I_{n-1}-I_{n+1}=(2n/\beta)I_n` one gets the continued fraction `r_n=\prod_{j=1}^n\rho_j`, `\rho_j=I_{j+1}/I_j=1/(2(j+1)/\beta+\rho_{j+1})`, with `0<\rho_j<1`. Pointwise for fixed `n`, the continued fraction expands for large `\beta` as `\rho_j=1-\tfrac{2j+1}{2\beta}+O(\beta^{-2})`, hence `-\log r_n=\sum_{j=1}^n(2j+1)/(2\beta)+O(\beta^{-2})=n(n+2)/(2\beta)+O(\beta^{-2})`; multiplying by `M=2x\beta/3` gives (3.3). For the sum interchange one uses the uniform lower bound `-\log\rho_j\ge c\,\min(1,(j+1)/\beta)` (an elementary induction on the continued fraction), which sums to `-\log r_n\ge c'\,n^2/(\beta+n)`; hence `r_n(\beta_M)^M\le\exp(-c'x n^2)` uniformly in `M`, a summable dominating sequence. Dominated convergence then gives the class-function limit and, with the polynomial weights `(n+1)^2`, the full-`L^2` limit. The threshold convergence follows from strict monotonicity of `\beta\mapsto r_n(\beta)` and uniqueness of the roots. ∎

The correction is `O(1/M)`: for `\beta\asymp M`, the `O(\beta^{-2})` terms times `M` give `O(1/\beta)=O(1/M)`. Numerically (Table 3.1) `\theta_M` approaches `x_B` from below like `−26/M` for `M\ge20`.

**Table 3.1 (NUMERICAL, float Bessel series; certified values in §4).**

| `M` | `\beta_c(M)` | `\theta_M=3M/(2\beta_c)` | `\theta_M-x_B` |
|---:|---:|---:|---:|
| 10 | 1.83889805 | 8.1570590399 | −0.8538 |
| 20 | 3.73174781 | 8.0391284552 | −0.9717 |
| 50 | 8.80258089 | 8.5202284346 | −0.4906 |
| 100 | 17.13783327 | 8.7525650182 | −0.2583 |
| 200 | 33.78913609 | 8.8785933803 | −0.1323 |

---

## 4. Certified interval computation: rotor threshold, multiplicity calibration, and tower roots

### 4.1 Method

`checks.py` uses **exact rational interval arithmetic** (`fractions.Fraction` endpoints). `exp` and `ln` are evaluated with CPython `decimal` (120 digits, correctly rounded `exp`/`ln` per `decimal` documentation) and widened by a relative guard `10^{-70}` / absolute guard `10^{-80}`; `\pi` is enclosed by an exact rational Machin bracket `\pi=16\arctan(1/5)-4\arctan(1/239)` with alternating-series remainder bounds (width `<10^{-30}`); `\sqrt2,\sqrt3` by directed Decimal `sqrt` with guard; Bessel functions by exact rational positive series with explicit geometric remainder; all sums have explicit tail bounds (`Z(x)`: geometric shell bound; 3D lattice sums: shell multiplicities up to `\max|n_i|\le14` plus the explicit tail bound `\le3.9×10^{-17}`). Every bracketing claim is sign-checked at rational endpoints. Result: `checks.log` **35 PASS / 0 FAIL**.

### 4.2 Certified constants

| Quantity | Certified value / interval | Label |
|---|---|---|
| `c=1/8192` | `1.220703125×10^{-4}` exact | exact |
| `\delta=e^c-1` | `1.2207776338377107650…×10^{-4}` | `PROVED` interval |
| `a_*=\log(1/\delta)` | `9.0108523115021573060907973896759175…` (interval width `1.6×10^{-66}`) | `PROVED` interval |
| `\log8192-a_*` | `6.1035777131716333…×10^{-5}` (`>1/16384`) | `PROVED` arithmetic |
| `x_B` root of `Z(x)=\sum_{m≥0}e^{-xm(m+2)/3}=e^c` | `9.0108526119211074515233484911863370031472…` (bracket width `2.4×10^{-36}`) | `PROVED` interval |
| `x_B-a_*` | `3.0041895014543255110…×10^{-7}` (in `(3.0041,3.0042)×10^{-7}`) | `PROVED` interval |
| `M_{\rm eff}(x_B)=\sum_{m≥1}e^{-x_B(m(m+2)/3-1)}` | `1.0000003004189952712…` | `PROVED` interval |
| calibration identity | `|(x_B-a_*)-\log M_{\rm eff}(x_B)|<10^{-25}` (exact, verified to `<10^{-25}`) | `PROVED` interval |
| leading term `e^{-5x_B/3}` | `3.004189950491…×10^{-7}` | `PROVED` interval |
| `X(a_*)-c=\log(1+Z(a_*)-1)-c` | `3.66700…×10^{-11}>0` | `PROVED` interval |
| free real scalar gas threshold (`X=\sum_{\mathbb Z^3}-\log(1-e^{-\sqrt{m^2+\pi^2|n|^2}})=c`) | `12.2374530986…` (bracket width `3.8×10^{-11}`) | `PROVED` interval |
| one-particle momentum-tower threshold (`\sum_{\mathbb Z^3}e^{-\sqrt{m^2+\pi^2|n|^2}}=\delta`) | `12.2373835433…` | `PROVED` interval |
| flux-tower root `3e^{-y}+3e^{-\sqrt2y}+e^{-\sqrt3y}=\delta` | `y_F=10.124639641029…`, `\sqrt{y_F/2}=2.2499599598…` | `PROVED` interval |
| full-`L^2` multiplicity-weighted rotor `Z_{\rm full}(x)=\sum_{m≥0}(m+1)^2e^{-xm(m+2)/3}=e^c` | `x_B^{\rm full}=10.397146739684085…` (`a_*+\log4=10.397146672622…`, excess `6.71×10^{-8}`) | `PROVED` interval |

**Theorem 4.1 (2D SU(2) Wilson bare-edge counterexample; `PROVED` interval / `COUNTEREXAMPLE` in 2D).** In the exactly solvable 2D SU(2) Wilson heat-kernel principal scaling (`x=3g^2s^2/4`, transfer energies `E_m=x\,m(m+2)/3`, report §4.3), `B^\circ\iff x\ge x_B`. Since `x_B-a_*=3.0041895…×10^{-7}`:

1. at `x=a_*` the bare edge criterion holds with equality but `B^\circ` fails by the certified positive margin `X(a_*)-c=3.66700…×10^{-11}>0`;
2. for every `0\le\varepsilon<x_B-a_*` (e.g. certified `\varepsilon=10^{-7}`), the one-box trace satisfies `X(a_*+\varepsilon)>c` while `q=a_*+\varepsilon\ge a_*+\varepsilon`: the bare criterion is false in a genuine (2D) Wilson gauge theory;
3. the exact threshold is `x_B=a_*+\log M_{\rm eff}(x_B)`, with `M_{\rm eff}(x_B)-1=3.00418995…×10^{-7}` dominated by the `m=2` character (`e^{-5x_B/3}=3.00418995×10^{-7}`, next `m=3` term `e^{-8x_B/3}=3.67×10^{-11}`).

*Proof.* Direct substitution in the exact 2D heat-kernel partition function `Z(x)=\sum_{m\ge0}e^{-xm(m+2)/3}`; interval certification of root and sign margins in `checks.log` §§1. ∎

---

## 5. C06-C05 adaptive truncation bridge (`PROVED`)

The C06/report additive truncation majorant is

\[
\eta_N(\beta):=\Bigl(\sum_{n>N}(n+1)^2r_n(\beta)^2\Bigr)^{1/2},
\tag{5.1}
\]

the exact `L^2` operator norm of `E_q-E_{q_N}` on class functions (report Lemma T). For the single-plaquette convolution operator of §3 we obtain an exact trace-error bridge.

**Theorem 5.1 (tail-`L^1` bound from `\eta_N`; `PROVED`).** For every integer `M\ge2` and `N\ge0`,

\[
0\le S_M^{(\infty)}(\beta)-S_M^{(N)}(\beta)
:=\sum_{n>N}(n+1)^2r_n(\beta)^M
\le \sum_{n>N}(n+1)^2r_n(\beta)^2=\eta_N(\beta)^2,
\tag{5.2}
\]

with equality at `M=2`. Hence `\eta_N\le\epsilon` certifies the truncated `B^\circ` trace to additive accuracy `\epsilon^2` in both directions:
`S_M^{(N)}\le\delta` and `\eta_N^2\le\delta-S_M^{(N)}` certify `B^\circ`; `S_M^{(N)}>\delta` certifies failure (independent of the tail).

*Proof.* `r_n(\beta)\in(0,1]` for all `n≥1,β≥0`, so `r_n^M\le r_n^2` for `M≥2`; sum. ∎

Using the geometric ratio majorant `r_{n+1}/r_n\le \beta/[2(n+2)]` (proved from the continued fraction in §3.2; also report §2), the tail is bounded by

\[
\eta_N(\beta)^2\le\frac{(N+2)^2r_{N+1}(\beta)^2}{1-\beta^2/[4(N+2)^2]} \qquad (\beta<2(N+2)).
\tag{5.3}
\]

**Certified values (`PROVED` intervals via exact Bessel series; `checks.log` §3):**

| `\beta` | `N` | `r_1(\beta)=I_2/I_1` | `\eta_N` bound | `\eta_N^2` bound | report gate |
|---:|---:|---:|---:|---:|---:|
| 10 | 22 | 0.854185308324 | `≤2.3555×10^{-9}` | `≤5.5483×10^{-18}` | `≤2.36×10^{-9}` ✓ |
| 20 | 112 | 0.925987748583 | `≤2.5203×10^{-78}` | `≤6.3521×10^{-156}` | `≤1.62×10^{-17}` ✓ (much sharper) |

For every tested `M∈\{2,5,10\}` the bridge inequalities `0<\text{tail}\le\eta_N^2` pass.

**AF-tuned schedule.** report's parity-refined threshold asymptotics (`PROOF SKETCH WITH GAPS` plus certified finite points) read `N_{\rm pos}(\beta)=\alpha_{\rm pos}\beta+[1/(2\operatorname{asinh}\alpha_{\rm pos})]\log\beta+O(1)` with `\alpha_{\rm pos}=2.233423063746…`, coefficient `0.323959114514…`; note `\alpha_{\rm pos}^{-1}=0.4477432046…` is **not** the B-degree constant `a_*=9.01085…` (audit flag 0.6). Along the two-loop AF tuning `\beta_N=c_1\log N+c_1\gamma_2\log(1+\beta_N/4)+o(1)` (`c_1=11/(3\pi^2)=0.371511…`, `\gamma_2=51/121`):

\[
N_{\rm pos}(\beta_N)=\alpha_{\rm pos}c_1\log N+0.323959\log\log N+O(1)
=0.8298\ldots\log N+0.323959\log\log N+O(1),
\tag{5.4}
\]

so the adaptive schedule grows only logarithmically in the cutoff `N`, and by (5.2)-(5.3) the certified trace error at the schedule is `\eta_{N_{\rm pos}}^2\lesssim\mathrm{poly}(\beta_N)e^{-4\beta_N}=\mathrm{poly}(\log N)N^{-4c_1}\approx N^{-1.486}` (numerically at `\beta=10,20` it is already `10^{-18},10^{-155}`). This integrates C06 truncation directly into the C05 trace criterion for the single-plaquette family; application to the actual 4D coarse non-Wilson laws remains `OPEN` (no uniform positivity/ULBL; report).

---

## 6. What is obstructed, what remains open, and consumer bridge

### 6.1 Exact obstructions established

1. **Edge exponent alone is not a criterion** (any fixed `\varepsilon>0`, any state count): equal-multiplet `M_d(r)` families and growing-dimension `d_N=2^N` families (report/051/055; our multiplet lemma (2.1) explains it identically via `\log M_{\rm eff}`).
2. **Zero-free strips / analyticity / reflection positivity / AF running do not control `M_{\rm eff}`**: entire positive PSD PF families with maximal strip `\pi/2` or critical AF strip `\delta^*=11/(6\pi)` realize both signs of `q-a_*` (report/051/053).
3. **A genuine Wilson family exhibits the correction:** in exact 2D SU(2) Wilson, `x_B-a_*=3.0041895×10^{-7}` is strictly positive and certified; the bare criterion fails for all `0≤\varepsilon<3.0041895×10^{-7}` (Theorem 4.1). Magnitude is small but logically decisive; it is the `m=2` tower entropy.
4. **Finite-`\beta` multiplicity doubling:** full `L^2(SU(2))` vs class-function single-plaquette operator differ by the exact multiplicity shift `a_*→a_*+\log4` at leading order (`x_B^{full}=10.39714673968…`, excess `6.71×10^{-8}` over `a_*+\log4`, matching the `n=2` tower to leading order). The physical gauge-invariant class-function trace has multiplicity 1 and tends to `x_B`; this isolates representation-multiplicity bookkeeping as a concrete source of `\log M_{\rm eff}`.
5. **Free/confining tower margins:** in named model classes, the exact criterion forces `\tau m_{\rm phys}` above `a_*` by `+3.226` (free scalar gas `12.2374531` vs `9.0108523`), by `+3.2265` for the one-particle momentum tower (`12.2373835`), and pushes `s\sqrt\sigma` from `2.122599` to `\ge2.249960` through the seven-sector flux tower. These are model-level obstructions/benchmarks, not 4D Wilson theorems.

### 6.2 What remains `OPEN` for 4D SU(2) Wilson

- `(P)_s` (fixed-box renormalized continuum spectral convergence), a gapped/confining continuum limit, and the uniform one-box bound. The exact missing statement is: there exists `s>0` with, for all large `N` along `\beta_N`,
  \[
  q_N(s)-\log M_{\rm eff}(N,s)\ge a_*
  \quad\Longleftrightarrow\quad
  S_{N,s}=\sum_{j\ge1}r_j^{T_N}\le\delta .
  \]
  No rigorous lower bound on `q_N(s)` nor uniform upper bound on `M_eff(N,s)` is known in the crossover regime of actual 4D SU(2) Wilson. Strong-coupling boxes (`\beta\le0.3626`, fixed `T`) hold `B^\circ` with margin but give no asymptotic tuning input; fixed weak-coupling boxes fail `B^\circ`; the perturbative weak-box (free gluons + holonomy rotor) fails. `(B_tun)` and `E` remain `OPEN`; no 4D Wilson counterexample is claimed.

### 6.3 Consumer bridge and credit

- **C05→C03/C02:** the exact criterion `q−\log M_{\rm eff}\ge a_*` supplies the target statistic; the rotor/2D SU(2) calibration and the certified intervals are ready benchmarks for any proposed `(P)`/finite-box computation; the C06 bridge Theorem 5.1 feeds the `\eta_N` schedule into truncation-certified single-plaquette spectral bounds.
- **Internal inputs (read-only):** `research/BTUN_ALGEBRA.md`, `BTUN_SPECTRAL.md`, `BTUN_SUFFICIENT.md`, `BTUN_CUBE.md`, `B_ALONG_TUNING.md`, `ONEBOX_TRACE_ATTACK.md`, `CHESSBOARD_GAP.md`; report, report, report, report, report, report, report; report external survey. External credit lines follow earlier working reports (Clay "Unsolved"; Shoal `shoal/yang-mills-mass-gap` issues #8/#11; an external public claim `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6`, Apache-2.0; Alpöge-Sussman citation only, no licence; KITP statements 3/4; Goldstein-Guevara `/marikgoldstein/qed3-mass-gap` Apache-2.0 and `balaban-lean`; Hairer `humanise-yang-mills` CC-BY-4.0; `yang-mills-informalization` Apache-2.0). No unlicensed material copied.
- **Reproduce:** `python3 checks.py > checks.log` (pure stdlib, deterministic; 35 PASS / 0 FAIL; runtime under a minute). All intervals use exact rational endpoints plus guarded correctly-rounded `Decimal` `exp`/`ln`/`sqrt` at 120 digits; `\pi` is Machin-bracketed; every inequality is sign-checked at rational midpoints/endpoints.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
