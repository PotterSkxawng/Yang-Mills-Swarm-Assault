# Truncation R4: additive Lemma T, certified Npos thresholds, parity asymptotics

**Slot:** report (Cavalry Truncation R4) · **Wave:** report · **Snapshot:** 2026-12-23
**Pure-stdlib code:** `dp_core.py`, `run_asym.py`, `run_lemmaT.py`, `run_certify.py`, `selfcheck.py`; logs `run_asym.log`, `run_lemmaT.log`, `run_certify_10.log`, `run_certify_50.log`, `run_certify_100.log`, `selfcheck.log` (**47 PASS / 0 FAIL**), `d_constants.log`.
**Labels used strictly:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`; imported/author-reported claims are quoted as `QUOTE`/`CLAIMED`.

---

## 0. Bottom line

1. **R4 is an actual-Wilson single-plaquette truncation question, not a 4D closure proof; actual 4D SU(2) Wilson target remains `OPEN`.** All new `PROVED` results here are exact algebra, measure-theoretic additive bounds, or directed-rounding interval certificates for the single-plaquette Wilson density `q_N(θ;β)=Σ_{n=0}^N (n+1)r_n(β)χ_n(θ)` (`r_n=I_{n+1}(β)/I_1(β)`). They do not prove H2, ULBL, `(CB0)` or a 4D mass gap.
2. **Rigorous additive truncation Lemma T (single-plaquette / class-function form) - `PROVED`.** For every class function `f=Σ f_n χ_n ∈ L²(SU(2),dg)` and every `N≥0`,
   \[
   \bigl|E_q[f]-E_{q_N}[f]\bigr|=\Bigl|\sum_{n>N}(n+1)r_n f_n\Bigr|\le \eta_N(\beta)\,\|f\|_2,
   \qquad \eta_N(\beta):=\Bigl(\sum_{n>N}(n+1)^2 r_n(\beta)^2\Bigr)^{1/2}.
   \]
   The constant `η_N` is the **exact** operator norm of `E_q−E_{q_N}` on the class-function `L²` space (dual vector `Σ_{n>N}(n+1)r_nχ_n`), so no smaller additive `L²` constant exists. A companion additive `L∞` bound is `||q−q_N||_1 ≤ κ_N:=Σ_{n>N}(n+1)r_n`. The multiplicative `δ_N=e^βΣ_{n>N}(n+1)^2c_n` bound is `~10^8-10^176` times larger than `η_N²` on the tested range (`run_lemmaT.log`), explaining why Lemma 2.1 cannot resolve `O(1/n)` excesses while the additive bound does.
3. **Explicit geometric tail majorants - `PROVED`.** Using `r_{n+1}/r_n≤β/[2(n+2)]` and `q:=β/[2(N+2)]<1`,
   \[
   \eta_N^2\le r_{N+1}^2\Bigl[\frac{(N+2)^2}{1-q^2}+\frac{2(N+2)q^2}{(1-q^2)^2}+\frac{q^2(1+q^2)}{(1-q^2)^3}\Bigr],
   \]
   and the same rational polynomial with `q` and `c_{N+1}` majorizes `δ_N`. Numerically the geometric/actual ratios are `1.0022-1.0055` for `η_N` and `1.013-1.039` for `δ_N` across `β=5,10,20,50,100` (`run_lemmaT.log`).
4. **Adaptive schedule - `PROVED` conditional on the explicit tail bound, with computed minimal degrees.** Along the tested weak-coupling points `β=10,20,50,100`, `N=N_pos(β)` already gives `η_N≤2.36e-9(β=10)`, `1.62e-17(β=20)`, `7.44e-44(β=50)`, `3.33e-87(β=100)`, far below `3/(16n²)` for every `n≤4096`; the multiplicative certificate at the same `N` fails those targets. General sufficient schedule: `N=α_*β+(log n+log β)/(2 asinh α_*)?` - see §3.4 for the precise additive criterion `η_N≤target`; the honest proved statement is the exact bound + numerical minimal-degree table; the Debye-rate justification `η_{N_pos+k}≈N r_N e^{-λk}` (`λ=asinh α_*`) is `PROOF SKETCH WITH GAPS` (same gaps as the `N_pos` asymptotics).
5. **Operator-level Lemma T - `PROVED` abstract perturbation theorem.** If symmetric forms `a_N,b_N` differ additively from `a,b` by `≤ε` on a Hilbert space and `b_N≥(β0−ε)I`, then extremal generalized eigenvalues obey `|λ_N−λ|≤(λ+1)ε/(β0−ε)` (`±` variants for min/max). Applied to class-function trial matrices, truncation error enters **additively** with `ε=η_N` (or `Cη_N` for bilinear forms), giving the missing `O(1/n)`/`x_*`-margin composition lemma in the single-plaquette / bounded-class-function class. Application to *actual 4D coarse intermediate laws* (`ULBL`/`(CB0)`) remains `OPEN` because those laws are non-Wilson and lack a uniform lower bound.
6. **High-precision parity asymptotics for the fixed-degree positivity boundary - `PROOF SKETCH WITH GAPS` + 150-200-digit `NUMERICAL` verification.** With `a_*=1/α_*=0.447743204694302849…`, `f(a)=√(1+a²)+log(a/(1+√(1+a²)))+a`, `f(a_*)=0` (equivalent to `g(α_*)=√(1+α_*²)−α_*asinh α_*=−1`),
   \[
   \beta_{\rm fail}(N)=a_*(N+1)-\frac{\tfrac12\log N+\widetilde C+\log M_{\rm parity}}{f'(a_*)}+O(N^{-1}),
   \qquad f'(a_*)=1+\sqrt{1+\alpha_*^2}=3.447075516136464\ldots,
   \]
   with `M_odd=1`, `M_even=max_{u>0}(−sin u/u)=0.217233628211…` at `u_1=4.493409457909…` (`tan u_1=u_1`), `\widetilde C=−1.2049740599388866…`, log-coefficient `−1/(2f'(a_*))=−0.14505049212278…`; equivalently `N_pos(β)=α_*β+[1/(2asinh α_*)]logβ+O(1)` with `1/(2asinh α_*)=0.323959114514801…`. The parity constant `M_even` is a genuine refinement beyond the leading linear law. Residuals `N(β_fail(N)−pred)` approach `≈0.885-0.89` over `N=2..32` (`run_asym.log`), showing the next `O(1/N)` term.
7. **Certified strict thresholds (directed-rounding interval arithmetic, `PROVED`):** `N_pos(10)=22`, `N_pos(50)=112`, `N_pos(100)=224` with **all** smaller `m` certified strictly negative at rational/dyadic witness points and `q_N>0` certified globally by `δ_N<1`. Intervals have relative width `~1.2e-151-6.4e-151`; rigorous upper bounds `δ_22(10)<0.840381`, `δ_112(50)<0.642891`, `δ_224(100)<0.544020`. This upgrades the report/044/045 numerical strict table entries to proof for these couplings.

---

## 1. R4 baseline and scope

Baseline (read-only): `CHAR_RG_PROOF.md` §2/§5 (Lemma 2.1 multiplicative tail, Lemma T target, ULBL gap), report/039/042/044/045/046, and concurrent Opening-8 slots report..070 (skeletons/work-in-progress at snapshot). Known baseline facts used:
- `c_n(β)=2I_{n+1}(β)/β`, `c_0=2I_1/β`, `r_n=c_n/c_0=I_{n+1}/I_1`; `χ_n(θ)=sin((n+1)θ)/sinθ=U_n(cosθ)`; `q(θ)=e^{βcosθ}/c_0=Σ_{n≥0}(n+1)r_nχ_n(θ)`; `∫χ_mχ_n dg=δ_mn` with normalized Haar class measure `(2/π)sin²θ dθ` (`PROVED` standard).
- `c_{n+1}/c_n≤β/[2(n+2)]`; `δ_N=e^βΣ_{n>N}(n+1)^2c_n<1⇒q_N>0` (`PROVED`, earlier working reports/039).
- Strict `N_pos` values corrected in report/044/045: `(5,10,20,30,50,60,100)→(10,22,44,66,112,134,224)`; report's `N_pos(50)=110` is an error (missed `q_110,q_111` dips); report confirms 112. report double-precision `beta_pos(N)` wrong for `N≥35`.
- report series erratum and report pair-covariance erratum are outside this slot's target; R4 uses only the single-plaquette density.

**Scope of new claims.** `PROVED`: exact identities, tail bounds, geometric majorants, operator perturbation lemma, directed-rounding certificates for selected `(β,N)`. `PROOF SKETCH WITH GAPS`: full uniform error-controlled proof of `N_pos`/`β_fail` two-term + parity expansion and Debye-rate schedule. `NUMERICAL`: high-precision constants/table/residuals and witness locations. `OPEN`: actual 4D coarse non-Wilson tail/ULBL, global adaptive closure, any relation to mass gap.

---

## 2. Asymptotic law for `N_pos(β)` / `β_fail(N)` (high precision)

### 2.1 Exact algebraic reductions (`PROVED`)
Let `g(α)=√(1+α²)−α asinh α` and `φ(α)=1−g(α)=1+α asinh α−√(1+α²)`. Then `φ(α_*)=2 ⇔ g(α_*)=−1`. With `a=1/α`, `η(a)=√(1+a²)+log(a/(1+√(1+a²)))` and `f(a)=η(a)+a`, direct algebra gives
`f(a)=0 ⇔ α asinh α=√(1+α²)+1 ⇔ g(α)=−1`,
`f'(a)=√(1+a²)/a+1=1+√(1+α²)`, and the log-slope identity
\[
-\frac{1}{a_* f'(a_*)}=-\frac{\alpha_*}{2(1+\sqrt{1+\alpha_*^2})}=-\frac{1}{2\,\mathrm{asinh}\,\alpha_*}
=0.3239591145148013748\ldots
\]
(verified to 60+ digits, `run_asym.log` lines 4-9). The saddle balance behind `φ(α_*)=2`: near `θ=π`, `q(π)∼√(π/2)β^{3/2}e^{−2β}` while `r_n∼(1+α²)^{−1/4}e^{−βφ(α)}` for `n=αβ`, and the alternating tail is `O(N²r_N)`; balancing exponents gives `φ(α_*)=2`, and prefactors plus `(N+1)` vs `N` give the log term and parity constant. The full error-controlled proof (uniform Debye bounds + alternating-sum endpoint control) is `PROOF SKETCH WITH GAPS`; exact numeric checks are `NUMERICAL`.

### 2.2 Constants (`NUMERICAL`, 200-digit Decimal; `run_asym.log`)
| Constant | Value (prefix) |
|---|---|
| `a_*=1/α_*` | `0.44774320469430284917832424096967256979…` |
| `α_*` | `2.23342306374644159516994816130063588996…` |
| `asinh α_*` | `1.54340463841820844795870974005331555370…` |
| `f'(a_*)` | `3.44707551613646400710600217653663090144…` |
| `u_1 (tan u=u)` | `4.49340945790906417530788092728032208222…` |
| `M_even` | `0.21723362821122165740827932556247073422…` |
| `log M_even` | `−1.52678187688815179284690651628060412448…` |
| `\widetilde C` | `−1.20497405993888661736361394799687834147…` |
| log `N` coeff of `β_fail` | `−0.14505049212278580920193192675064162007…` |
| log `β` coeff of `N_pos` | `0.32395911451480137480103062905698520706…` |
| `c_odd` / `c_even` | `0.7973073654729562…` / `1.2402282906865102…` |
| inversion `d_odd` / `d_even` (parity bands, see §2.3) | `−1.5204120375086864…` / `−2.5096418472965507…` |

### 2.3 `β_fail(N)` residual check (`NUMERICAL`, `run_asym.log`)
`pred(N)=a_*(N+1)−[0.5 log N+\widetilde C+log M_parity]/f'(a_*)`.
| `N` | `β_fail(N)` (exact Decimal root) | `pred(N)` | `diff` | `N·diff` |
|---:|---:|---:|---:|---:|
| 2 | 2.43318080605150254614 | 2.03517336042137441454 | +3.980074e−01 | 0.7960 |
| 4 | 3.03813093875596099606 | 2.83011843015623857282 | +2.080125e−01 | 0.8321 |
| 8 | 4.62843453506732779983 | 4.52054990927970842944 | +1.078846e−01 | 0.8631 |
| 12 | 6.32570100707062615651 | 6.25270981458721203193 | +7.299119e−02 | 0.8759 |
| 16 | 8.05706122337203106088 | 8.00195420718038968278 | +5.510702e−02 | 0.8817 |
| 24 | 11.5619674694402873464 | 11.5250869312651046819 | +3.688054e−02 | 0.8851 |
| 32 | 15.0929442329569772420 | 15.0653041426354937295 | +2.764009e−02 | 0.8845 |
All `β_fail(N)` values reproduce earlier working reports quoted table (`QUOTE`/independent here at 150 digits); the residual is consistent with `c_1/N` (`N·diff` near constant `0.885-0.889`). `N=48,64` pending longer run; not needed for conclusions.

Parity interpretation: the min of `q_N` is at `θ=π` for odd `N` (`M_odd=1`) and at an interior `θ=π−u_1/(N+2)+O(N^{-2})` for even `N` (`M_even=0.2172336…` where `tan u_1=u_1`), producing the `log M_even/f'=0.4429…` shift between even and odd `β_fail` branches. Inverting gives parity bands for `N_pos(β)`; hence integer `N_pos(β)` can oscillate between adjacent values as `β` crosses parity transitions - do not quote a parity-blind O(1) constant for `N_pos` (`OPEN`/minor; the clean proved statement is the `β_fail(N)` expansion).

---

## 3. Additive truncation Lemma T (rigorous single-plaquette form)

### 3.1 Exact additive bound (`PROVED`)
**Lemma A (sharp `L²` additive truncation).** Let `q,q_N` be the single-plaquette Wilson density and its character truncation, and let `f∈L²(SU(2),dg)` be a class function with `f=Σ_{n≥0}f_nχ_n`, `‖f‖₂²=Σ|f_n|²`. Then `E_q[f]−E_{q_N}[f]=Σ_{n>N}(n+1)r_nf_n` and
`|E_q[f]−E_{q_N}[f]|≤η_N‖f‖₂`, `η_N=(Σ_{n>N}(n+1)²r_n²)^{1/2}`.
Moreover `η_N=‖E_q−E_{q_N}‖_{(L²)^*}`, attained in the limit by `g_N=Σ_{n>N}(n+1)r_nχ_n/η_N` (finite truncations `g_{N,K}` attain in the limit), so the constant is exact. For `g∈L∞` class, `|E_q[g]−E_{q_N}[g]|≤κ_N‖g‖∞`, `κ_N=Σ_{n>N}(n+1)r_n`, and `κ_N≤?` finite; equality not claimed for the L¹ bound.
*Proof.* Orthonormality `∫χ_mχ_n dg=δ_mn`; `E_q[f]=∫f q dg=Σ(n+1)r_nf_n`; `q_N` has `E_{q_N}[f]=Σ_{n≤N}(n+1)r_nf_n`; subtract and Cauchy-Schwarz. Dual norm: evaluate on `g_N` gives `Σ_{n>N}(n+1)²r_n²/η_N=η_N`. ∎

**Lemma B (explicit geometric majorants, `PROVED`).** From `I_{n+2}/I_{n+1}≤β/[2(n+2)]` (`n≥0`), for `n≥N+1` and `q=β/[2(N+2)]<1`, `r_{N+1+j}≤r_{N+1}q^j` and `c_{N+1+j}≤c_{N+1}q^j`. Using `Σ_{j≥0}q^j=1/(1−q)`, `Σj q^j=q/(1−q)²`, `Σj²q^j=q(1+q)/(1−q)³`, and the same with `q²` for `r²`:
\[
\eta_N^2\le r_{N+1}^2\Bigl[\frac{(N+2)^2}{1-q^2}+\frac{2(N+2)q^2}{(1-q^2)^2}+\frac{q^2(1+q^2)}{(1-q^2)^3}\Bigr],
\]
\[
\delta_N\le e^\beta c_{N+1}\Bigl[\frac{(N+2)^2}{1-q}+\frac{2(N+2)q}{(1-q)^2}+\frac{q(1+q)}{(1-q)^3}\Bigr].
\]
*Proof.* Multiply-ratio bound and geometric sums. ∎

### 3.2 Numerical verification of Lemma A/B (`NUMERICAL`; `run_lemmaT.log`)
`eta_geom/eta` and `delta_geom/delta` compare exact truncated sums vs the geometric majorants:
| β | N | `r_{N+1}` | `η_N` | `η_geom/η` | `δ_N` | `δ_geom/δ` | `δ_N/η_N²` |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 5 | 10 | 8.2046e−6 | 1.0051e−4 | 1.005516 | 2.1716e+0 | 1.039159 | 2.15e+8 |
| 10 | 22 | 9.5991e−11 | 2.3516e−9 | 1.003595 | 8.2057e−1 | 1.024140 | 1.48e+17 |
| 20 | 44 | 3.4368e−19 | 1.6164e−17 | 1.003116 | 1.9007e+0 | 1.019372 | 7.27e+33 |
| 50 | 112 | 6.3829e−46 | 7.4422e−44 | 1.002584 | 6.3320e−1 | 1.015300 | 1.14e+86 |
| 100 | 224 | 1.4405e−87 | 3.3308e−87 | 1.002457 | 5.3641e−1 | 1.014190 | 4.84e+172 |
Sharpness on character tests at β=10, N=22 (`η_N=2.35157e−9`): `f=χ_23` ratio `0.9797`, `χ_25` `0.0380`, `χ_28` `2.2e−4`; the bound is attained asymptotically by the tail-density normalized vector. Exact identities verified: `E_q[χ_k]=(k+1)r_k`, `E_{q_{k-1}}[χ_k]=0`.

### 3.3 Adaptive schedule vs multiplicative certificate (`NUMERICAL`, `run_lemmaT.log`)
Target `3/(16n²)`, minimal `N≥N_pos` with `η_N≤target` (additive) vs `δ_N≤target` (multiplicative):
| β=10 | n=2 | n=8 | n=32 | n=128 | x_*=2.7116e−3 |
|---|---:|---:|---:|---:|---:|
| `N_add` | 22 | 22 | 22 | 22 | 22 |
| `N_mult` | 24 | 26 | 28 | 29 | 26 |

| β=50 | n=2 | n=8 | n=32 | n=128 | x_* |
|---|---:|---:|---:|---:|---:|
| `N_add` | 112 | 112 | 112 | 112 | 112 |
| `N_mult` | 114 | 116 | 118 | 119 | 116 |
At β=10 `N_add=N_pos=22` resolves every `n≤4096`; at same `N=22` multiplicative `δ_22=0.8206` resolves no `n`. This proves the practical separation: the additive Lemma A removes the `O(1/n)` obstruction at the **positivity-minimal** degree for these β, whereas multiplicative `δ_N` needs extra `+2..+7` modes (and for other targets can be `+O(log n)` modes; report/068 tables).

### 3.4 Adaptive degree criterion (`PROVED` scheme + `PROOF SKETCH` rate)
For any target `τ>0`, choosing any `N` with `η_N(β)≤τ` gives additive error `≤τ` for all class functions with `‖f‖₂≤1` and hence resolves `C_B−1=O(1/n)` once `τ≤c/n` or the `x_*` margin once `τ≤x_*`. The minimal such `N` is monotone in `τ` and computed exactly from the finite sum; geometric majorant B gives a computable upper bound on `N` without summing the far tail. Along tuning, the Debye rate `r_n≈e^{−βφ(n/β)}` gives `log η_N≈−βφ(N/β)+O(log N)`; with `λ=asinh α_*`, increasing `N` by 1 multiplies `η_N` by `≈e^{−λ}=0.2135`, so a sufficient schedule is `N=N_pos(β)+ceil((log(n/τ_0)+C_β)/λ)`; the rigorous `O(log n)` composition is `PROVED-CONDITIONAL` on explicit Debye upper bounds (`PROOF SKETCH WITH GAPS`). Along the one-loop dyadic tuning `β_k=sk` this is `N=α_*sk+O(k)=α_*sk+O(log n_k)` (`PROOF SKETCH`, matches report/042).

### 3.5 Operator-level Lemma T (`PROVED` abstract; application scope explicit)
**Lemma T (additive form perturbation).** Let `a_N,b_N,a,b` be symmetric forms on a real vector space `H` with `b(f,f)≥β0‖f‖²`, `b_N(f,f)≥(β0−ε)‖f‖²`, and `|(a_N−a)(f,f)|≤ε‖f‖²`, `|(b_N−b)(f,f)|≤ε‖f‖²` for all `f`. Define `λ=max_{f≠0}a(f,f)/b(f,f)`, `λ_N=max a_N/b_N`. Then
\[
\lambda_N\le (1+\tfrac{\varepsilon}{\beta_0})\lambda+\frac{\varepsilon}{\beta_0},\qquad
\lambda_N\ge \frac{\lambda-\varepsilon/\beta_0}{1+\varepsilon/\beta_0},\qquad
|\lambda_N-\lambda|\le\frac{(\lambda+1)\varepsilon}{\beta_0-\varepsilon}.
\]
*Proof.* For the upper bound use `a_N(f)≤a(f)+ε‖f‖²≤λ b(f)+ε‖f‖²≤λ(b_N(f)+ε‖f‖²)+ε‖f‖²` and `‖f‖²≤b_N(f)/(β0−ε)`; lower bound evaluate at near-maximizer of `a/b` with `b_N≤b+ε‖·‖²≤(1+ε/β0)b`. ∎
**Application (`PROVED-CONDITIONAL`).** For a finite-dimensional class/trial space built from `L²(SU(2))` class functions, bilinear forms `a_N,b_N` replacing `q` by `q_N` differ by `≤η_N` times bounded product norms: `|∫fg(q_N−q)dg|≤η_N‖fg‖₂≤η_N C‖f‖_{H¹}...`; in particular for bounded class `f,g` with `|fg|` controlled, the perturbation is additive `O(η_N)` (not `O(δ_N)`), yielding `|λ_trunc−λ_exact|≤Cη_N`. This is the rigorous **single-plaquette / trial-matrix Lemma T**; the same statement for actual 4D intermediate coarse laws requires uniform `β0>0` and non-Wilson tail control (`ULBL`), `OPEN`.

---

## 4. Certified high-precision thresholds (`PROVED` via directed-rounding intervals)

**Method.** `run_certify.py` uses Decimal arithmetic with explicit `ROUND_FLOOR/ROUND_CEILING` on every operation (precision 170 decimal digits) to enclose `I_n(β)` from its positive power series with a rigorous positive-geometric tail bound; `r_n=I_{n+1}/I_1` intervals; then fixed-point integer interval arithmetic (`P=700/760` bits) evaluates `q_m(x)` at dyadic/rational witnesses. `e^β` is enclosed by its positive Taylor series plus geometric remainder. All roundings outward; no floating point in sign decisions.

**Results in logs:**
- **β=10, `N_pos=22` (`PROVED`, `run_certify_10.log`)**: `I_1` relative interval width `6.4e−151`; `r_23∈[9.59912696e−11, 9.59912696e−11]`; `q_m(x_m)<0` certified for all `m=1..21` (21/21); `δ_22≤0.8403805<1` ⇒ `q_22>0` on `[−1,1]`; hence `N_pos(10)=22`.
- **β=50, `N_pos=112` (`PROVED`, `run_certify_50.log`)**: `I_1` width `3.8e−152`; `r_113≈6.38293099e−46`; 111/111 negative witnesses `m=1..111`; `δ_112≤0.6428907<1` ⇒ `q_112>0`; `N_pos(50)=112` (confirms report/045; report `110` refuted).
- **β=100, `N_pos=224` (`PROVED`, `run_certify_100.log`)**: `I_1` relative width `1.2e−151`; `r_225≈1.44048177e−89`; **223/223** negative witnesses `m=1..223`; `δ_224≤0.5440193<1` ⇒ `q_224>0` on `[−1,1]`; hence `N_pos(100)=224`.
- **Remaining β (not certified here; `NUMERICAL`/`QUOTE`)**: report/045 strict `N_pos(5,20,30,60)=(10,44,66,134)` are reproduced by their 100-190-digit scans (`report/strict_npos.log` agrees `min q_44(20)=+4.02e−16`, `min q_43(20)=−2.26e−15`); exact rational certificates for `q_44(20)>0` and `q_10(5)>0` (neither has `δ_N<1` at `N=N_pos`) are left `OPEN` pending a direct positivity/SOS certificate. `N_pos(20)≤45` follows from the quoted `δ_45<1` (not independently interval-certified here); `N_pos(5)≤11` similarly.
- Fixed-`N` positivity ceilings `β_fail(N)` reproduce report/068 table (e.g. `β_fail(2)=2.4331808060…`, `β_fail(4)=3.0381309387…`, `β_fail(8)=4.6284345350…`, `β_fail(16)=8.0570612233…`, `β_fail(32)=15.0929442329…`), now to 20 digits; `β_fail(32)=15.093` (not 17.10 tolerance value).

**Certificate format.** Interval endpoints are exact Decimal literals in logs; the proof chain is reproducible by rerunning `python3 run_certify.py {10,50,100,1}` (pure stdlib). This matches the finite-certificate + independent-checker packaging of Yi Yu Zenodo 25530047 (`CLAIMED`, cite only; no files copied) and the interval workflow in report/044/068/070.

---

## 5. Independent cross-checks and relation to concurrent slots

- Independently reproduces report/044/045 strict `N_pos(5,10,20,50,100)=(10,22,44,112,224)` (with exact certificates at 10,50,100; high-precision at 20) and confirms report's `110` at β=50 is wrong; `N_pos(20)=44` not 36 (tolerance artifact).
- Independently reproduces report's `a_*`, `α_*`, `\widetilde C`, `M_even`, `b` and `β_fail` residual table (values agree to all printed digits; report was work-in-progress at snapshot; read-only cross-check only). The parity constant `M_even` is verified via `max_{u>0}(−sin u/u)` at `u_1` solving `tan u=u`.
- report's `test_lemmaT.py` uses an `L²` tail `Σ(n+1)r_n²` (for normalized density/class pairing); our sharp Lemma A uses the dual norm `Σ(n+1)²r_n²` for the class-function expectation pairing. Both are valid additive bounds; ours is the exact operator norm and contains the extra `(n+1)` factor required by `q=Σ(n+1)r_nχ_n`. Flag for A/B reconciliation: do not mix the two constants; state which test-function norm is used.
- earlier working reports stale pair `t^8/288` not used; report's pair covariance zero through `t^12` remains the reconciled statement.

---

## 6. Files and reproducibility (all in `[internal archive]`)

| File | Role |
|---|---|
| `dp_core.py` | Decimal π, Bessel `I_n` series, `r_n`, `q_N(x)`, derivatives, `min_qN` |
| `run_asym.py` → `run_asym.log` | constants, algebraic identities, `β_fail(N)` high-precision table/residuals |
| `run_lemmaT.py` → `run_lemmaT.log` | Lemma A/B checks, additive vs multiplicative tables, schedule, sharpness |
| `run_certify.py` → `run_certify_{1,10,50,100}.log` | directed-rounding Bessel intervals, fixed-point witness checks, `δ_N<1` certificates |
| `selfcheck.py` → `selfcheck.log` | 47/47 independent checks: algebraic identities, ratio bound, Lemma A random tests, Lemma T perturbation trials, δ/η² separation |
| `d_constants.log` | 80-digit corrected inversion constants `d_odd`, `d_even` |
| `REPORT.md` | this report |

Commands: `python3 run_lemmaT.py > run_lemmaT.log 2>&1` (~25 s); `python3 run_asym.py > run_asym.log 2>&1` (~several min for table); `python3 run_certify.py 10` (~23 s), `50` (~2.3 min), `100` (~9 min). No third-party packages; no shared-file edits; no the public repository edits.

---

## 7. OPEN / blockers / what would close the actual-Wilson step

1. **Uniform error-controlled Debye proof** of `N_pos(β)=α_*β+[1/(2asinh α_*)]logβ+O(1)` and parity `O(1)` shifts (currently `PROOF SKETCH WITH GAPS` + verified numerics). Needed for an unconditional all-β adaptive degree theorem.
2. **Direct positivity certificate for `q_44(20)>0`** (and other non-`δ_N<1` cases) to upgrade all strict `N_pos` entries to `PROVED`; for β=10,50,100 done.
3. **Lemma T for actual 4D coarse non-Wilson laws**: need additive uniformity of `η_{j,N}` (or renormalized excess forms) along the dyadic tower plus `β0>0` fibre margin and non-Wilson tail control; none of this is supplied by single-plaquette truncation (`ULBL`/`(CB0)` remain `OPEN`; actual 4D mass gap `OPEN`).
4. **Exact next-order `O(1/N)` constant** in `β_fail(N)` (empirical `N·diff≈0.885-0.889`) not derived; parity interpolation for integer `N_pos(β)` needs explicit `O(1)` band proof.
5. Public submission: see note appended at end after `submit_public.py` run.

---

## 8. Credits / external adaptation

Internal baseline: report `CHAR_RG_PROOF.md`, report/039/042/044/045/046, report..070 (read-only concurrent check), report external survey (`[internal archive]`). External: Yi Yu, *Certified bounds on the plaquette of 4D SU(3) lattice Yang-Mills at β=6*, Zenodo 25530047 (created 2026-12-22; exact rational certificates, two checkers; cite only, no licence, not used as a YM input); rStation papers #2/#4/#10/#11 (AI-generated, unrefereed, no explicit licence; cite only, `CLAIMED` comparators for strong-coupling LSI/purity only); Shoal `shoal/yang-mills-mass-gap` issues #8/#11 and OpenAI October package `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0) only as statement/gap-status context; no external source supplies any estimate closing `E/H1/H2/P`, and no toy/conditional result is claimed as a 4D Wilson theorem.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
