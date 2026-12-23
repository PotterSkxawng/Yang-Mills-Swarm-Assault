# C06 Bridge/Consumer 1 - Additive character-tail transfers, sharp consumer constants, and a Poisson-kernel no-go for tail-free volume uniformity

**Role:** C06 Bridge/Consumer 1 (B1) · **Workdir:** `the working archive` (all writes)
**Pure-stdlib artifacts:** `bridge_engine.py`, `bridge_run.log` (runtime ~2.5 s; directed-rounding Decimal intervals + exact Fraction checks).
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`. Every actual 4D SU(2) Wilson target remains `OPEN`; no model-class/conditional result below is an actual-Wilson theorem.

---

## 0. Bottom line

1. **Sharp additive transfer theorem (`PROVED`).** On SU(2) class functions, the single-plaquette character truncation `q_N` of `q` has exact dual error
   `η_N = (Σ_{n>N}(n+1)^2 r_n^2)^{1/2}`; for bounded class `f` (`|f|≤M`) the conditional-variance/Dirichlet-form perturbation obeys `|Var_q(f|B)−Var_{q_N}(f|B)|≤4M^2η_N` whenever `q,q_N>0`. Sharpness and the multiplicative/additive separation (`δ_N/η_N^2 ~ 10^{17}` at β=10) are reproduced.
2. **Exact polynomial/series transfer (`PROVED`).** `E_{q_N}[χ_m]=E_q[χ_m]` for all `m≤N` and `E_{q_N}[P]=E_q[P]` for every class polynomial `P` of character degree `D≤N`, with no positivity needed. Since `r_n(β)∈β^n Q[[β²]]`, `q≡q_N mod β^{N+1}`: this is the exact finite-cutoff engine needed by C09 series computations (e.g. β¹⁶ coefficients).
3. **Certified consumer schedules (`PROVED` by outward interval arithmetic).** Direct-sum-plus-geometric intervals certify `r_{N+1}`, `η_N`, `δ_N` at `β=10,50,100`, reproduce `η_22(10)∈[2.3515698232e−9]`, `η_112(50)=7.4421781283e−44`, `η_224(100)=3.3307886469e−87`, and `δ_{22,112,224}<1`. Full table `N_suff(β,τ)` for 12 consumer targets (`c=1/8192`, `1/4097`, `x_*=2.71157e−3`, `3/(16n²)` for `n≤10^8`) is in `bridge_run.log`; selected values are tabulated in §4.
4. **Consumer transfer constants (`PROVED` conditional on named inputs).**
   - **C02/C05/C16 trace-gap-purity:** exact allowed trace excess to preserve a gap slack `ε_gap` is `Δc(ε_gap)=log(1+δ e^{ε_gap})−c` (`c=1/8192`, `δ=e^c−1`): `1.2267514e−6` at `ε_gap=0.01`, `1.2212391e−7` at `0.001`, `1.2206896e−8` at `10^−4`. The purity conclusion `1−Q<1/4096` has only `c_4096−c=1.4903587e−8` trace slack. Exact gap gain when `X_N≤c−ε` is `log((e^c−1)/(e^{c−ε}−1))` (`+0.6932` at `ε=c/2`).
   - **C08/C11/C12 R9 Gram margin:** explicit block-perturbation transfer gives shifted `K0',K1',r',K∞'`; sample `ε=10^−4` (with ambient scales 1) gives `Δα=1.601e−3`, `nΔβ=0.0004`, `nΔκ=0.0007` at `n=2`. Required tail budget for `O(1)` shift is `η_N=O(1/n)`.
   - **C08/ULBL/existence:** `PROVED-CONDITIONAL` implication `(T1)-(T4) ⇒ ULBL ⇒ (H2)` with exact perturbation shifts and the named missing lemmas; the single-plaquette engine does not supply the actual intermediate-law tail bound.
5. **Tail-free volume-uniform truncation is false (`COUNTEREXAMPLE`).** The exact positive Poisson-kernel family `P_r=Σ(n+1)r^nχ_n=(1−r²)/(1−2r cosθ+r²)^{3/2}` has `q_1(π)=1−4r<0` for every `r>1/4` although `P_r>0` (`r=1/2`: `q_1(π)=−1`, `P_{1/2}(π)=2/9`). Its additive tail obeys `η_N(P_r)^2≥(N+2)^2r^{2(N+1)}/(1−r²)→∞` as `r↑1` for every fixed `N`; at `r=999/1000`, `η_1^2=2.501251e8`, `η_1>1.5×10^4`. Hence positivity/normalization alone cannot imply any volume-uniform additive tail constant; a genuine tail-decay hypothesis (`(T1)`) is missing.
6. **Erratum found/confirmed in inherited report table.** For β=100, the §3.2 table prints `r_225=1.4405e−87`; the correct value is `r_225=1.440481771686e−89` (also printed correctly in report §4 text). The certified table value `δ_224≤0.544020<1` and `η_224≈3.33e−87` are correct. No other tested inherited constant changed.

---

## 1. Setup and inherited ingredients checked

On SU(2) class angle `θ∈[0,π]` with normalized Haar class measure `dg`:
`χ_n(θ)=sin((n+1)θ)/sinθ`, `∫χ_mχ_n dg=δ_mn`, `d_n=n+1`.
Wilson weight `w_β=e^{β cosθ}=Σ_{n≥0}d_n c_n χ_n`, `c_n=2I_{n+1}(β)/β`, `c_0=2I_1/β`,
`r_n=c_n/c_0=I_{n+1}/I_1`, normalized density
`q=w_β/c_0=Σ_{n≥0}a_nχ_n`, `a_n=d_n r_n=n+1 r_n`, `∫q dg=1`.
Truncation `q_N=Σ_{n≤N}a_nχ_n` has `∫q_N=1` for every `N`.
Baseline read (read-only): report (`tb_reports/the working archive` in repo), report, report synthesis/ledger, report purity/trace, report/376 errata, `CHAR_RG_PROOF.md`, report R9 sharp closure. Inherited proved facts used: `r_{n+1}/r_n≤β/[2(n+2)]`, `∫χ_mχ_n=δ_mn`, positivity criterion `δ_N<1⇒q_N>0`, strict `N_pos(10,50,100)=(22,112,224)` report certified.

Define
\[
\eta_N(\beta):=\Bigl(\sum_{n>N}(n+1)^2r_n^2\Bigr)^{1/2}=\|q-q_N\|_{L^2(dg)},\qquad
\delta_N(\beta):=e^\beta\sum_{n>N}(n+1)^2c_n=e^\beta c_0\sum_{n>N}(n+1)^2r_n .
\]

---

## 2. Theorem A - sharp additive functional and conditional-variance transfer (`PROVED`)

**Theorem A1 (sharp additive functional error).** For every class function `f=Σ f_nχ_n∈L^2(dg)` and every `N≥0`,
\[
\bigl|E_q[f]-E_{q_N}[f]\bigr|=\Bigl|\sum_{n>N}(n+1)r_n f_n\Bigr|\le \eta_N\|f\|_{L^2(dg)}.
\]
`η_N` is the exact dual norm of `E_q−E_{q_N}` on class `L^2` (attained as a limit by `f^{(K)}=Σ_{N<n≤K}(n+1)r_nχ_n/η_{N,K}`); in particular for `|f|≤M`, `|E_q[f]−E_{q_N}[f]|≤Mη_N`.

*Proof.* The expectation `E_q[f]=∫f q dg=Σ_{n≥0}(n+1)r_n f_n`; `E_{q_N}[f]=Σ_{n≤N}(n+1)r_n f_n`. Subtract and Cauchy-Schwarz in the orthonormal basis `{χ_n}`. Dual norm: evaluate on the normalized finite tail. ∎

**Theorem A2 (conditional-variance / Dirichlet-form transfer).** Let `B` be a sub-σ-field containing constants, `q,q_N>0` probability densities with `‖q−q_N‖_2≤η_N`, and `f` measurable with `|f|≤M`. Then
\[
\bigl|\operatorname{Var}_{q_N}(f|B)-\operatorname{Var}_q(f|B)\bigr|\le 4M^2\eta_N .
\]
The same bound holds for `E_{q_N}[(f-E_{q_N}[f|B])^2]` and for the corresponding Dirichlet form on bounded `f`.

*Proof.* Write `Δ=q_N−q`. Let `g_q=E_q[f|B]`, `g_N=E_{q_N}[f|B]`; for positive probability densities both conditional expectations satisfy `|g_q|,|g_N|≤M`. Since `Var_q(f|B)=inf_{g∈B}E_q[(f-g)^2]` and `g_N` is admissible for `q`, and conversely,
\[
\operatorname{Var}_{q_N}-\operatorname{Var}_q
\le E_{q_N}[(f-g_q)^2]-E_q[(f-g_q)^2]
=\langle (f-g_q)^2,\Delta\rangle
\le \|(f-g_q)^2\|_2\eta_N\le 4M^2\eta_N,
\]
using `|f-g_q|≤2M` and `‖·‖_2≤‖·‖_∞≤4M^2` (or `‖(f-g)^2‖_2≤2M‖f-g‖_2≤4M^2`); the opposite inequality is identical with `g_N`. ∎

**Remark (sharp separation; reproduces report Lemma A/B).** `δ_N/η_N^2` is `~10^{17}` at β=10 (our `δ_22≤0.84038`, `η_22≈2.35e−9`); multiplicative `(1±δ_N)` cannot resolve `O(1/n)` or `x_*` margins at positivity-minimal `N`, whereas the additive bound does. The normalization reconciliation with report is explicit: the dual norm uses `Σ(n+1)^2r_n^2`; `Σ(n+1)r_n^2` is the `L^2` norm of the *density difference* `q−q_N`, i.e. the `L^2→L^2` norm, not the expectation dual norm. Use the squared factor consistently.

---

## 3. Theorem B - exact polynomial and β-series exactness (`PROVED`)

**Theorem B1 (character polynomial exactness).** Let `P` be a class polynomial of character degree `D` (`P=Σ_{m=0}^D p_mχ_m`). For every `N≥D` and every density/signed density `q=Σ a_nχ_n` (no positivity required),
\[
E_{q_N}[P]=\int P q_N\,dg=\sum_{m=0}^D p_m a_m=E_q[P].
\]
In particular `E_{q_N}[χ_m]=E_q[χ_m]=(m+1)r_m` for `m≤N`, and `E_{q_N}[χ_m]=0` for `m>N` while `E_q[χ_m]=(m+1)r_m>0`: the first omitted mode `m=N+1` has exact error `(N+2)r_{N+1}`.

*Proof.* Orthonormality `∫χ_mχ_n dg=δ_mn` gives `E_{q_N}[χ_m]=a_m` if `m≤N` and `0` otherwise; linearity. ∎

**Theorem B2 (formal β-series truncation exactness).** As formal power series at `β=0`,
`r_n(β)=I_{n+1}(β)/I_1(β)=β^n u_n(β²)/(2^n(n+1)!u_1(β²))∈β^n Q[[β²]]` with `u_n(0)=u_1(0)=1`. Hence `q−q_N=Σ_{n>N}(n+1)r_nχ_n` has every β^k coefficient (`k≤N`) zero: `q≡q_N (mod β^{N+1})`. Therefore every expectation `E_q[P]` of a β-independent class polynomial/formal test function agrees with `E_{q_N}[P]` through order `β^N`; and any lattice series coefficient at order `β^k` receives only character spins bounded by the finite support/area cutoff of that order (`N≥k` suffices in the single-plaquette/class expansion).

*Proof.* Expand `I_{n+1}(β)=Σ_{k≥0}(β/2)^{n+1+2k}/[k!(n+1+k)!]` and `I_1` similarly; factor `(β/2)^n/(n+1)!` from the numerator. The quotient of even series with constant 1 is in `Q[[β²]]`. ∎

Exact Fraction tests in `bridge_run.log` §IV verify `χ_1^2=χ_0+χ_2`, `χ_1^3=2χ_1+χ_3`, `χ_1^4=χ_4+3χ_2+2χ_0`, `χ_1^5=χ_5+4χ_3+5χ_1`, `χ_1^6=χ_6+5χ_4+9χ_2+5χ_0`; hence degree-`D` polynomial expectations are exact in `q_N` for `N≥D`. **C09 consumer:** the β¹⁶/area-16 exact computations are unaffected by any character truncation with `N≥16` (single-plaquette) or the corresponding loop-area support cutoff; tail majorants bound the first omitted order.

---

## 4. Theorem C - certified interval table and consumer schedules (`PROVED` interval arithmetic)

`bridge_engine.py` encloses `I_n(β)` by the positive power series with explicit positive geometric remainder, then `r_n=I_{n+1}/I_1`, direct-tail sums, and geometric remainder beyond a cutoff; all Decimal operations use `ROUND_FLOOR`/`ROUND_CEILING`. Exact Fraction implementations of the consumer targets and Poisson counterexample are independent of Decimal rounding. Output (`bridge_run.log`):

### 4.1 Positivity-degree tails (`r_{N+1}`, `η_N`, `δ_N`)
| β | N | `r_{N+1}` interval | `η_N` interval | `δ_N` upper | `δ_N<1` |
|---:|---:|---|---|---:|---|
| 10 | 22 | `[9.599126961349e−11, …]` | `[2.3515698232e−9, …]` | `8.4038052911e−1` | yes |
| 50 | 112 | `[6.382930991911e−46, …]` | `[7.4421781283e−44, …]` | `6.4289068485e−1` | yes |
| 100 | 224 | `[1.440481771686e−89, …]` | `[3.3307886469e−87, …]` | `5.4401928854e−1` | yes |

The printed interval endpoints agree to the quoted digits; full 60-digit endpoints are in `bridge_run.log`. The `δ_N` uppers reproduce report's certified `0.840381, 0.642891, 0.544020`; the `η_N` values reproduce its table (and confirm the erratum on `r_225`, whose correct exponent is `e−89`).

### 4.2 Additive schedules `N_suff(β,τ)` (minimal scanned `N` with certified `η_N≤τ`; `N_clean=max(N_suff,N_pos)` also ensures `q_N>0`)
Selected rows (full 12-target table in `bridge_run.log`):

| τ | β=10 `N_suff / N_clean` | β=50 `N_suff / N_clean` | β=100 `N_suff / N_clean` |
|---|---:|---:|---:|
| `c=1/8192=1.2207e−4` | 15 / 22 | 35 / 112 | 50 / 224 |
| `1/4097=2.4408e−4` | 14 / 22 | 34 / 112 | 49 / 224 |
| `x_*=2.71157e−3` | 12 / 22 | 30 / 112 | 43 / 224 |
| `3/(16·1024²)=1.788e−7` | 20 / 22 | 44 / 112 | 62 / 224 |
| `3/(16·4096²)=1.118e−8` | 22 / 22 | 47 / 112 | 67 / 224 |
| `3/(16·65536²)=4.364e−11` | 25 / 25 | 53 / 112 | 75 / 224 |
| `3/(16·10^8²)=1.875e−17` | 33 / 33 | 68 / 112 | 94 / 224 |

Reading: the additive criterion is far cheaper than positivity when integrated quantities alone are needed (e.g. β=100, `τ=c`: `N_suff=50` vs positivity `N_pos=224`), but Dirichlet/measure consumers requiring `q_N>0` must pay `N_clean=N_pos`. At positivity-minimal β=10,N=22, `η_N=2.35e−9` resolves `3/(16n²)` for all `n≤~8935` (and with `N=33`, for `n≤10^8` per table).

---

## 5. Consumer transfer theorems and explicit constants

### 5.1 Trace/gap/purity consumer (C02, C05, C10, C16) - `PROVED` transfer formulas

Let `X(s)=log(1+θ(s))`, `c=1/8192`, `δ=e^c−1=1.2207776338377107e−4`, `a_*=log(1/δ)=9.0108523115021573…`. Suppose a truncation scheme computes `X_N(s)` with certified error `|X_N(s)−X(s)|≤ε`. Then:
1. **Box trace:** `X_N(s)≤c−ε ⇒ X(s)≤c`. Consequently `θ(s)≤δ`, `sE_1≥a_*`, `1−Q(s)≤M_∞:=1−e^{−2c}=0.000244110825…<1/4096` (quoted report sharp thermal-purity/trace theorems).
2. **Gap slack:** to guarantee `sE_1≥a_*−ε_gap` it suffices to have `X_N(s)+ε≤c_gap(ε_gap):=log(1+δ e^{ε_gap})`. The allowed trace excess over `c` is
   \[
   \Delta c(\varepsilon_{\rm gap})=c_{\rm gap}-c:
   \quad \Delta c(0.01)=1.2267514076\times10^{-6},\quad
   \Delta c(10^{-3})=1.2212390655\times10^{-7},\quad
   \Delta c(10^{-4})=1.2206896482\times10^{-8}.
   \]
   (Derivative at 0 is `1−e^{−c}≈c`, so the budget is `≈c ε_gap`.) Conversely `X_N≤c−ε` gives exact gap gain `+log((e^c−1)/(e^{c−ε}−1))`: `+0.69318` at `ε=c/2`, `+0.10537` at `ε=c/10`.
3. **Purity threshold slack:** the largest excess `Δ` with `X≤c+Δ` still implying `1−Q<1/4096` is
   `c_{4096}−c=−(1/2)log(1−1/4096)−c=1.4903587×10−8≈c²`. Thus any actual-4D trace certificate with error `>1.49e−8` cannot conclude `1−Q<1/4096`; in particular the `1/4097` threshold is stricter than `X≤c` (report rank-1 caveat stands).
4. **From η_N to ε:** if `X` is a bounded class expectation `E_q[f]` (`|f|≤M`), Theorem A1 gives `ε=Mη_N`; for finite trial matrices forms, report Lemma T gives `|λ_N−λ|≤(λ+1)ε_form/(β0_lem−ε_form)`. The single-plaquette engine supplies `η_N` only; for actual 4D transfer matrices the missing input is a volume-uniform trial-space error bound (C02/C03).

### 5.2 R9 Gram-margin consumer (C08, C11, C12) - `PROVED` perturbation transfer

At a dyadic rung `n'=2n`, write the positive block operator `T=[[A,C],[C*,D]]` with `A,D>0`, Schur complement `D_A=D−C*A^{-1}C`; recall `α=‖D_A^{-1}‖`, `β_0=‖A^{-1/2}B_cA^{-1/2}‖`, `κ=‖D^{-1/2}C*A^{-1}C D^{-1/2}‖`. Suppose truncation gives `T_N=T+Δ`, `‖Δ‖≤ε`, with lower bounds `λ_min(A),λ_min(A_N)≥a_0`, `λ_min(D),λ_min(D_N)≥d_0`, and `‖C‖,‖C_N‖≤c_0`. Then:
\[
L_D:=1+\frac{2c_0}{a_0}+\frac{c_0^2}{a_0^2},\qquad L_K:=\frac{2c_0}{a_0}+\frac{c_0^2}{a_0^2},
\]
\[
\|D_{A,N}-D_A\|\le L_D\varepsilon,\qquad
\|K_{A,N}-K_A\|\le L_K\varepsilon\quad(K_A=C^*A^{-1}C),
\]
and consequently
\[
\alpha_N\le\frac{\alpha}{1-\alpha L_D\varepsilon},\qquad
|\beta_{0,N}-\beta_0|\le\frac{(\beta_0+1)\varepsilon}{a_0-\varepsilon},\qquad
\kappa_N\le\kappa+\frac{(\kappa+L_K)\varepsilon}{d_0-\varepsilon}.
\]
If exact forms obey `α≤u−m`, `β_0≤1+K_0/n`, `κ≤K_1/n` (report R9 hypotheses, `n>K_1`), then with
\[
\Delta\alpha:=\frac{\alpha^2L_D\varepsilon}{1-\alpha L_D\varepsilon},\quad
\Delta\beta:=\frac{(\beta_0+1)\varepsilon}{a_0-\varepsilon},\quad
\Delta\kappa:=\frac{(\kappa+L_K)\varepsilon}{d_0-\varepsilon},
\]
\[
u':=u+\Delta\alpha,\quad K_0':=K_0+n\Delta\beta,\quad K_1':=K_1+n\Delta\kappa,\quad r':=\frac{u'}{m},
\]
provided `n>K_1'`, the truncated forms satisfy the sharp conditional Gram closure with
\[
C_B^*(n)=\Bigl(1+\frac{K_0'}{n}\Bigr)\Bigl(1+\frac{r'K_1'}{n-K_1'}\Bigr),
\qquad K_\infty'=K_0'+r'K_1'.
\]
In the leading regime `log\varpi_{\max}=\text{const}-2K_\infty'/n_0`, so the relative loss is `exp(-2ΔK_\infty/n_0)`. To keep `K_0',K_1'` shifts `O(1)` requires `ε=O(1/n)`; along a dyadic tower exponential tail decay `η_N≈e^{-λN}` then needs only `N_j=N_0+O(log n_{j-1})` extra modes. Sample exact Fraction evaluation at `ε=10^{-4}`, `a_0=d_0=c_0=1`, `α=2`, `β_0=1`, `κ=1/2`: `L_D=4.0001`, `L_K=3.0001`, `Δα=1.601e−3`, `nΔβ=0.0004`, `nΔκ=0.0007` at `n=2` (for larger `n`, `Δα` term dominates through `K_0'`, `K_1'` remains `K_1+O(nε)`). **Scope:** the perturbation algebra is `PROVED`; the ambient uniform bounds and `ε=O(1/n)` tail uniformity for actual intermediate laws are the missing inputs.

### 5.3 mass-gap route / ULBL conditional transfer - `PROVED-CONDITIONAL`

Assume along the dyadic tower and all tori in the tuning window:
- **(T1) uniform intermediate-law tail:** for every rung `j`, intermediate law `μ^{(j)}` has character tail `η_{j,N}≤\bar η_N(β)` independent of volume/tuning, with `\bar η_N` decaying at least `O(1/n_{j-1})` at the chosen `N=N_j` (e.g. exponential in `N`).
- **(T2) uniform positivity:** `δ_{j,N_j}<1` (or direct `q_{j,N_j}>0`).
- **(T3) uniform trial/form constants:** exact forms obey `α_j≤u−m`, `λ_min(A_j)≥a_0`, `λ_min(D_j)≥d_0`, `β_{0,j}≤1+K_0/n_{j-1}`, `κ_j≤K_1/n_{j-1}`, with bounded trial norms `L^2/L^∞` independent of volume and `j`.
- **(T4) partial-cube conditional-norm lemma** (Lemma P of `CHAR_RG_PROOF` §5.1) for actual 4D coarse Dirichlet forms at all orders.

Then by §5.2 and report sharp closure, the truncated computations certify ULBL with explicit `K_0',K_1'`, `C_A^0`; Schur/H2_SECOND_MOMENT Thm 1 then gives `(H2)` with `Γ≤exp(Σ_j log C_{B,j}^*)<∞` (explicit finite tower product). The transfer constants are exactly those in §5.2; no single-plaquette estimate supplies (T1)-(T4). In particular our Poisson counterexample below proves **(T1) cannot be deduced from positivity/normalization alone**; it must be a genuine dynamical/tail-class hypothesis. **Actual 4D Wilson (T1)-(T4) remain `OPEN`.**

### 5.4 C09 series / Borel consumer - `PROVED` algebraic transfer

Theorem B2 gives: for every fixed order `K`, there is a finite spin cutoff `N_*(K)` such that the character truncation reproduces every β^k coefficient (`k≤K`) of single-plaquette moments exactly; the first omitted contribution starts at order `β^{N+1}`. Thus C09's β¹⁶/area-16 exact evaluations are truncation-exact when their finite support is included, and tail majorants bound the first omitted coefficient rather than corrupting computed ones. No analyticity/Borel radius assertion is transferred; those remain C09's own inputs.

---

## 6. Theorem E / COUNTEREXAMPLE - no tail-free volume-uniform additive truncation (`COUNTEREXAMPLE`)

**Proposition E1 (Poisson-kernel family).** For `0<r<1`, the SU(2) class density
\[
P_r(\theta)=\sum_{n\ge0}(n+1)r^n\chi_n(\theta)
=\frac{1-r^2}{(1-2r\cos\theta+r^2)^{3/2}}
\]
is strictly positive, normalized (`∫P_r dg=1`), and has character coefficients `a_n=(n+1)r^n`.

**Proof of positivity/normalization.** The rational identity is the standard generating function of Chebyshev `U_n`; the denominator is positive for `r<1`, numerator `1−r²>0`. Integrability/`∫χ_n=0` gives normalization. ∎

**Consequences (`PROVED`, exact Fraction computations in `bridge_run.log` §III).**
1. **Truncated positivity fails despite exact positivity:** `q_1^r(θ)=1+2rχ_1(θ)=1+4r cosθ`, so `q_1^r(π)=1−4r<0` for every `r>1/4`. At `r=1/2`: `q_1(π)=−1`, while `P_{1/2}(π)=(1−1/4)/(1+1/2)^3=2/9>0`. Thus no fixed degree preserves positivity for all positive laws.
2. **Additive tail unbounded at every fixed N:** `η_N(P_r)^2=Σ_{n>N}(n+1)^2r^{2n}≥(N+2)^2r^{2(N+1)}/(1−r²)→+∞` as `r↑1`. Exact values: `η_1(P_{1/2})²=26/27`, `η_1(P_{1/2})=0.981306763…`; at `r=999/1000`, `η_1²=2.501251×10^8`, `η_1>1.5×10^4`, and `q_1(π)=−749/250`.
3. **No tail-free volume-uniform constant:** any asserted `C_N` with `η_N(q)≤C_N` over all positive normalized class densities (or over a class of intermediate non-Wilson laws containing `{P_r}`) is false for every fixed `N`. A valid C06 lemma must include a uniform tail-summary hypothesis such as `(T1)` (e.g. heat-kernel/Wilson-type domination or uniform coefficient decay).
4. **Exact product-law scaling (sharp contrast):** for `A` independent copies `q^{⊗A}`, `‖q^{⊗A}−q_N^{⊗A}‖_2²=(1+η_N²)^A−1` because first and tail character spaces are orthogonal; for a bounded global observable `|f|≤1`,
   `|E_{q^{⊗A}}[f]−E_{q_N^{⊗A}}[f]|≤((1+η_N²)^{A/2}−1)‖f‖_2`, which grows with `A` at fixed `η_N`. However for a local observable or the normalized intensive average `F_A=(1/A)Σ f_p` with `‖f_p‖_2≤1`, the additive error is `≤η_N` uniformly in `A` and sharp (choose the normalized tail vector at each site with the same tail sign; error `=η_N`). Thus **volume-uniformity is true only for normalized intensive/local functionals with the same single-site tail control**, not for raw global traces/multiplicative tails (`(1+δ_N)^A`).

---

## 7. Red-team audit of inherited constants and scope

- **report table erratum (confirmed):** β=100 `N=224` row prints `r_{N+1}=1.4405e−87`; our interval `1.440481771686e−89` and report §4 text `r_225≈1.44048177e−89` both give the correct exponent. The table's `η_N=3.3308e−87`, `δ_N=0.5440`, `r_113(50)`, `r_23(10)` are consistent with ours; only the displayed exponent is wrong. `N_pos(10,50,100)=(22,112,224)` survives; report's `110` remains refuted.
- **earlier working reports reconciliation:** `Σ(n+1)^2r_n^2` is the expectation dual norm (Theorem A1); `Σ(n+1)r_n^2` is the density-difference `L^2` norm. Mixing them introduces an `O(n)` error and is rejected.
- **report δ erratum (not reintroduced):** `δ_N` includes `e^β` and `c_0` normalization; our exact Fraction/Decimal formula matches report certified `δ_{22,112,224}`.
- **Trace/gap sign audit:** confusing `X≤c−ε` (stronger trace bound, gap *gain* `+log(...)`) with `X≤c+Δ` (weaker trace bound, gap *loss*) reverses the tolerance direction. The certified `Δc(ε_gap)` values above are the weak-bound slack; the `c_4096−c=1.490e−8` purity slack is the weak-bound allowance. `1−Q≤1/4097` is not implied by `X≤c` (rank-1 sharp kernel can exceed it; report).
- **Scope audit:** all `PROVED` algebraic statements here are finite-dimensional single-plaquette/class-function or abstract Hilbert-block results. The only consumer closure with actual-Wilson wording is explicitly `PROVED-CONDITIONAL` on named `(T1)-(T4)` and does not prove ULBL/H2. No actual 4D SU(2) Wilson trace/gap claim is made.

---

## 8. Campaign consumer map (C01-C25)

| Campaign | Use of C06/B1 transfer | Missing input / status |
|---|---|---|
| C01 toron/principal box | character expansion and exact polynomial exactness for reduced holonomy class functions | uniform tail for constrained holonomy law `OPEN` |
| C02 fixed-box trace | §5.1 trace/gap/purity transfer; `N_suff(β,τ)` schedules; `c_4096−c=1.49e−8` slack | actual 4D trial-space error bound `(T1)/(T3)` `OPEN` |
| C03 principal-box limit | Theorem A1/A2 uniform only under `(T1)`; Poisson counterexample kills tail-free uniformity | uniform tail across tori `OPEN` |
| C04 flux/twist sectors | sector character exactness; additive tail per sector | uniform sector tail `OPEN` |
| C05 zero-free `B°`/tuned box | §5.1 exact gap/entropy constants `a_*`, `Δc`; `N_clean` schedules with positivity | actual tuned-box `X(s)` transfer matrix `OPEN` |
| C06 engine | supplies Theorems A-D, certified intervals, schedules, counterexample | actual intermediate-law `(T1)-(T4)` `OPEN` |
| C07 polymer/strong coupling | Theorem B series exactness justifies finite β^k coefficients | none for finite order; no crossover input |
| C08 constructive RG/(CF)_SN/(UCA*) | §5.2/§5.3 R9/ULBL transfer formulas and tail schedule `N= N_0+O(log n)` | `(T1)-(T4)` and KP norms `OPEN` |
| C09 series/Borel | Theorem B2: `q≡q_N mod β^{N+1}`, exact finite-cutoff β¹⁶/area-16 | analyticity/Borel continuation unchanged `OPEN` |
| C10 coherence | A1/A2 bound expectation/variance test functions; product-law sharp constants | uniform coherence Gram tail `OPEN` |
| C11 fibre margin | §5.2 `α_N=1/λ_min(D_A)` perturbation and `λ_min(D_A)≥d_0` budget | uniform fibre lower bound `OPEN` |
| C12 SDPI Gram/leakage | §5.2 explicit `K_0',K_1',K_∞'` shifts; `ε=O(1/n)` schedule | actual Wilson `(M1)-(M4)` `OPEN` |
| C13 Xavg/H2 | §5.3 conditional ULBL transfer | `(T1)-(T4)` `OPEN` |
| C14 higher chaos/intermediate laws | Poisson family is an admissible positive intermediate-law counterexample to tail-free uniformity | need tail class restriction |
| C15 gauge compression | character polynomial exactness preserves gauge-invariant observables; A2 transfer | uniform compressed tail `OPEN` |
| C16 O4c/LOC2 | trace/purity transfer only; no replacement for analytic estimates | printed hypotheses `OPEN` |
| C17 L10/(SI+) | Theorem B2 finite-jet series exactness; uniform `(SI+)` needs uniform tail | actual `(SI+)`/L10 `OPEN` |
| C18 UV-OS/Balaban | finite-box truncation not a continuum input | all UV locks `OPEN` |
| C19 OPE/Ward | finite-spin channel polynomial exactness; `d_C≤5` subtraction unaffected | uniform OPE remainder `OPEN` |
| C20 dilation defect | additive perturbation compatible with weighted forms; no weight theorem | actual `(R_p)/(UPT)` `OPEN` |
| C21 UV-wing | A1/A2 can evaluate finite-character witnesses only | no witness/no-go `OPEN` |
| C22 wall bridges | trace/gap transfer constants feed trace-multiplicity budgets; need level uniformity | actual bridge inputs `OPEN` |
| C23 Lean | rational Fraction certificates in `bridge_engine.py` are formalizable cores | full Lean statement fidelity task |
| C24 certified computation | pure-stdlib interval/Fraction engine, log, independent schedules | replication packaging |
| C25 moonshot | no new actual-Wilson input; counterexample narrows admissible intermediate-law assumptions | - |

---

## 9. Files and reproducibility

- `the working archive` - pure Python 3 stdlib (fractions + decimal); directed-rounding Bessel/ratio/tail intervals; exact Fraction Poisson/polynomial/R9 sample checks; runs in ~2.5 s.
- `the working archive` - full captured output (sections I-VI: tails/erratum, 12-target schedules for β=10,50,100, Poisson counterexample, Chebyshev exactness, 80-digit trace/gap/purity sensitivities, R9 sample constants).
- `the working archive` - this report (public candidate source).
- Run: `python3 the working archive > the working archive 2>&1`; no third-party packages, no shared-file or `the public repository` edits.

**Exact labels:** Theorems A1/A2/B1/B2/C/§5.1/§5.2/§5.4 are `PROVED` (algebra/interval-certified finite or abstract statements); §5.3 is `PROVED-CONDITIONAL` on `(T1)-(T4)`; Proposition E1 and the no-tail-free-uniformity conclusion are `COUNTEREXAMPLE`/`PROVED`; the erratum is an audit flag. Actual 4D SU(2) Wilson `(T1)-(T4)`, ULBL, `(H2)`, trace/gap and Clay remain `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
