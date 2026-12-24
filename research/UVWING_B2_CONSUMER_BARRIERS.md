# report (B2) - Campaign C21: UV-wing `(GC*)/(CD-poly-W)` consumer-ready barriers, bounded-log-density tilt theorem, and exact random-environment counterexample

**Slot:** report (Bridge/Consumer 2, B2) · **Campaign C21:** UV-wing `(GC*)/(CD-poly-W): fine/fibre witness or barrier` · **Date:** 2026-12-23
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `COUNTEREXAMPLE`, `NUMERICAL`, `OPEN` as stated once at the end.

---

## 0. Verdict

1. **New theorem (`PROVED`, §2.2): bounded-log-density tilt barrier.** If a measure `ν` satisfies the resampling-Poincaré bound `E_n^ν(f) ≥ c_ν Var_ν(f)` and `μ` has density `w = dμ/dν` bounded by `0 < α ≤ w ≤ β` (`α ≤ 1 ≤ β`), then
   \[
   E_n^\mu(f)\ \ge\ c_\nu\,\frac{\alpha^3}{\beta^4}\,\operatorname{Var}_\mu(f)\qquad\text{for every real }f\in L^2(\mu).
   \tag{0.1}
   \]
   In particular, if `e^{-B} ≤ w ≤ e^{B}`, then `λ_n(μ) ≥ e^{-7B} λ_n(ν)`. Combining with the Gaussian bounded-spectrum theorem of report (`c_ν = m/M`) gives a genuinely **non-Gaussian** barrier class: every bounded-log-density tilt of a bounded-spectrum Gaussian has positive resampling-Poincaré constant `(m/M)α^3/β^4`. No such measure can witness `(GC*_1)` along a sequence with uniform `m_k/M_k` and uniform log-density range.

2. **Sharp boundary counterexample (`COUNTEREXAMPLE`, abstract random-environment model, §2.3): finite Rademacher mixtures.** For odd `N=2m+1`, let `S∈{±1}` be uniform and, conditional on `S`, let `X_1,…,X_N` be i.i.d. Rademacher with bias `s(p-q)` (`p=(1+b)/2`, `q=(1-b)/2`, `0<b<1`). Each component law has covariance `(1-b^2)I_N` (condition number exactly `1`), yet for `f_N(X)=\mathbf 1\{\sum_i X_i>0\}` and singleton cubes `n=1`,
   \[
   \operatorname{Var}(f_N)=\frac14,\qquad
   \frac{E_1(f_N)}{\operatorname{Var}(f_N)}=(2m+1)\binom{2m}{m}(pq)^m
   \ \le\ (2m+1)(4pq)^m\to 0
   \tag{0.2}
   \]
   exponentially since `4pq=1-b^2<1`. Exact rational values: `1.63×10^{-2}` at `N=41`, `4.55×10^{-6}` at `N=101`, `3.63×10^{-12}` at `N=201`. Thus **covariance boundedness/condition number 1 does not extend to arbitrary finite Gaussian/product mixtures or random environments**; the bounded-density hypothesis of (0.1) is essential. (At `b=1/2`, the mixture's log-density range relative to product measure is `O(N)`, so there is no contradiction with (0.1).) This is a model-class counterexample only, **not** a 4D SU(2) gauge/Wilson counterexample.

3. **Consumer bridge (§4).** Along the pinned UV-wing sequence, `(GC*_1) ⇔ (BP-fail_1)`. Therefore any sequence of models with a uniform lower bound `λ_{n_k}(μ_k) ≥ c_0>0` has `BP(n_k,c_0)`, so cannot realize `(GC*_1)`. A Gaussian or bounded-log-density comparison route to `(GC*_1)` must quantitatively produce either `m_k/M_k→0` or a diverging log-density range `B_k→∞`; uniform-constant Gaussian/tilted approximations prove the opposite (`BP` holds) in the model class. Actual 4D SU(2) Wilson `(GC*_1)`, `(CD-poly-W)`, `(CD-subexp-subseq-W)`, `(SVG-W)` remain **OPEN**; full-range `(H2)_diag` no-go remains `PROVED-CONDITIONAL` on the quoted Cor. 166/Cor. 102 and `(GC*)`/`(CD-)`. No Clay claim.

---

## 1. Pinned sequence, definitions, and inherited consumer targets

For even `k ≥ 12` (UV-wing sequence, as fixed in `the public repository/research/UVWING_SYNTHESIS.md`):
\[
\beta_k=k+2,\quad b_k=2^k,\quad L_{0,k}=2^{k/2},\quad L_k=b_kL_{0,k}=2^{3k/2},\quad
n_k=b_kn_0\ (n_0\ge2),\quad d_k=\lfloor\sqrt{n_kL_k}\rfloor,
\]
\[
c_G=\frac{11}{3\pi^2}=0.371511006688\ldots,\qquad
\delta_k=\beta_k-c_G\log L_k=2+0.613732289750\ldots\,k\to\infty .
\]
For a finite torus `Λ_L` (`|Λ_L|=L^4`), cube side `1≤n≤L`, and a sequence of joint laws `μ` on coordinate variables, define
\[
P_xf=\mathbb E_\mu[f\mid X_{V_x^c}],\qquad
E_n(f):=\frac1{n^4}\sum_{x\in\Lambda_L}\mathbb E_\mu\bigl[\operatorname{Var}_\mu(f\mid X_{V_x^c})\bigr],\qquad
\lambda_n(\mu):=\inf_{f\ \mathrm{nonconstant}}\frac{E_n(f)}{\operatorname{Var}_\mu(f)} .
\tag{1.1}
\]
This is the normalization of report: every site lies in exactly `n^4` anchored cubes, and `BP_μ(n,\varpi) ⇔ λ_n(μ) ≥ \varpi` (quoted from report/314 and the UV-wing chain). The campaign target is
\[
(GC^*_1):\quad \exists\ \text{bounded real gauge-invariant }f_k\ \text{with}\ E_{n_k}(f_k)/\operatorname{Var}_{\mu_k}(f_k)\to0,
\]
equivalently `(BP-fail_1):` for every fixed `ϖ>0`, `BP_{μ_k}(n_k,ϖ)` fails for all large even `k` (quoted `PROVED` equivalence, UVWING_SYNTHESIS Lemma 1.1). The surviving covariance target `(CD-subexp-subseq-W)` and `(SVG-W)` are as stated there and remain `OPEN`.

---

## 2. Consumer-ready theorems and counterexample

### 2.1 Base classes (recap with exact constants)

**(A1) Product measures (`PROVED`; ANOVA).** Let `ν=⊗_{i∈Λ} ν_i` be any product probability measure on the sites of `Λ_L`. For every `f∈L^2(ν)` and every `1≤n≤L`,
\[
E_n^\nu(f)\ \ge\ \operatorname{Var}_\nu(f),\qquad\text{i.e.}\quad \lambda_n(\nu)\ge1.
\tag{2.1}
\]
*Proof.* Expand `f=Σ_{S⊆Λ} f_S` in the orthogonal Hoeffding/ANOVA decomposition (`f_S` depends only on `S` and has zero conditional mean in each coordinate). Then
\[
E_n^\nu(f)=\frac1{n^4}\sum_x\sum_{S:\,S\cap V_x\ne\varnothing}\operatorname{Var}(f_S).
\]
Each site belongs to exactly `n^4` anchored cubes, so for every nonempty `S`, at least `n^4` anchors `x` satisfy `S∩V_x≠∅`. Hence the coefficient of every `Var(f_S)` is at least `1`, giving `E_n^ν(f)≥Σ_S Var(f_S)=Var_ν(f)`. `∎` (At `β=0` product Haar this is the `BP(n,1)` barrier previously recorded.)

**(A2) Bounded-spectrum Gaussian (`PROVED`, report Theorem 2.1, independently spot-checked).** If `X∼N(0,C)` on `R^{L^4}` with `mI≼C≼MI` (`0<m≤M<∞`), then for every `1≤n≤L` and every `f∈L^2`,
\[
E_n(f)\ \ge\ \frac{m}{M}\operatorname{Var}(f),\qquad \lambda_n(\mu)\ge\frac{m}{M}.
\tag{2.2}
\]
The proof goes through the first Wiener chaos Schur complement `K_V=(A_{VV})^{-1}≽mI`, the tensor-power bound `P_x^{⊗d}≤P_x⊗I^{⊗(d-1)}` for all `d≥1`, and Wiener chaos decomposition; it covers all nonlinear/oscillatory/higher-chaos functions and requires no boundedness or locality. The bound `m/M` is sharp uniformly in dimension (`C=I+εuu^T` gives ratio `→1/(1+ε)=m/M`).

### 2.2 New theorem: bounded-log-density tilt (`PROVED`)

**Theorem 2.2.** Let `ν` and `μ` be probability laws on the same finite product space, with `dμ=w\,dν` and constants `0<α≤1≤β<∞` such that `α≤w≤β` `ν`-a.e. Suppose there is `c_ν>0` with `E_n^ν(f)≥c_ν Var_ν(f)` for all real `f∈L^2(ν)` (for a fixed cube side `n` and torus). Then for all real `f∈L^2(μ)`,
\[
E_n^\mu(f)\ \ge\ c_\nu\,\frac{\alpha^3}{\beta^4}\operatorname{Var}_\mu(f).
\tag{2.3}
\]
In particular, if `e^{-B}≤w≤e^{B}`, then `λ_n(μ) ≥ c_ν e^{-7B}`. Taking `ν` product gives `c_ν=1` and constant `α^3/β^4`; taking `ν` Gaussian with `mI≼C≼MI` gives `c_ν=m/M` and constant `(m/M)α^3/β^4`.

*Complete proof.* Fix an anchored cube `V=V_x` and write `Y=X_{V^c}`. For `ν_Y`-a.e. `y`, the conditional density ratio on `V` is
\[
\frac{d\mu(\cdot\mid Y=y)}{d\nu(\cdot\mid Y=y)}(u)
=\frac{w(u,y)}{\mathbb E_\nu[w(\cdot,y)\mid Y=y]}\in\left[\frac{\alpha}{\beta},\,\frac{\beta}{\alpha}\right].
\]
For any two probability laws with density ratio in `[R^{-1},R]` (`R=β/α`), the variance functional `f↦\tfrac12\iint(f(u)-f(u'))^2 d\cdot(u)d\cdot(u')` satisfies `Var_{μ_Y}(f) ≥ R^{-2}Var_{ν_Y}(f)`. Hence pointwise in `y`,
\[
\operatorname{Var}_\mu(f\mid Y=y)\ \ge\ R^{-2}\operatorname{Var}_\nu(f\mid Y=y).
\]
Taking the `μ`-expectation over `Y` (with marginal density `w_Y(Y)∈[α,β]`) and using the hypothesis for `ν`,
\[
\begin{aligned}
E_n^\mu(f)
&=\frac1{n^4}\sum_x\mathbb E_\mu\bigl[\operatorname{Var}_\mu(f\mid X_{V_x^c})\bigr] \\
&\ge R^{-2}\frac1{n^4}\sum_x\mathbb E_\mu\bigl[\operatorname{Var}_\nu(f\mid X_{V_x^c})\bigr] \\
&=R^{-2}\frac1{n^4}\sum_x\mathbb E_\nu\bigl[w_Y(X_{V_x^c})\operatorname{Var}_\nu(f\mid X_{V_x^c})\bigr] \\
&\ge R^{-2}\alpha\, E_n^\nu(f)
\ \ge\ R^{-2}\alpha\, c_\nu\operatorname{Var}_\nu(f).
\end{aligned}
\]
Finally, since `dν=(1/w)dμ` and `1/w≥β^{-1}` pointwise, the same product-measure variance comparison gives
\[
\operatorname{Var}_\nu(f)=\tfrac12\iint(f(u)-f(u'))^2\,d\nu(u)d\nu(u')
\ge \beta^{-2}\operatorname{Var}_\mu(f).
\]
Combining gives `E_n^\mu(f) ≥ c_ν R^{-2} α β^{-2} Var_μ(f) = c_ν α^3 β^{-4} Var_μ(f)`, proving (2.3). With `α=e^{-B}, β=e^{B}`, `α^3/β^4=e^{-7B}`. `∎`

**Corollary 2.3 (`PROVED`).** Let `μ_k` be a sequence of non-Gaussian tilted measures on the UV-wing tori such that each `μ_k` has density `w_k` relative to a Gaussian `γ_k` with `m_kI≼C_k≼M_kI`, and `e^{-B_k}≤w_k≤e^{B_k}`. Then
\[
\lambda_{n_k}(\mu_k)\ \ge\ \frac{m_k}{M_k}\,e^{-7B_k}.
\]
Consequently:
- if `inf_k (m_k/M_k)e^{-7B_k} ≥ c_0>0`, then `BP_{\mu_k}(n_k,c_0)` holds for all `k`, so `(GC^*_1)` fails for this model sequence;
- any Gaussian/tilted approximation route claiming `(GC^*_1)` must exhibit either `m_k/M_k→0` or `B_k→∞` (or leave the bounded-density class).

The same statement holds with base product measure, constant `e^{-7B_k}`.

### 2.3 Exact random-environment counterexample (`COUNTEREXAMPLE`, abstract model)

**Proposition 2.4.** Fix `0<b<1`, put `p=(1+b)/2`, `q=(1-b)/2`, and for odd `N=2m+1≥1` let `μ_N` be the law of `X=(X_1,…,X_N)∈{±1}^N` generated by:
1. draw `S∈{±1}` uniformly;
2. conditional on `S=s`, draw `X_1,…,X_N` i.i.d. with `P(X_i=s)=p`, `P(X_i=-s)=q`.

Let `f_N(X)=\mathbf 1\{\sum_{i=1}^N X_i>0\}`. Then:
- **Bounded component covariance:** each component law has mean `±b\mathbf 1`, covariance `(1-b^2)I_N`, and condition number `1` (`m=M=1-b^2`).
- **Variance:** by `X↦-X` symmetry (`N` odd excludes ties), `Var_{μ_N}(f_N)=1/4`.
- **Exact singleton-cube ratio:** with `n=1` (`n^4=1`, sum over all `N` singleton anchors),
  \[
  \frac{E_1^{\mu_N}(f_N)}{\operatorname{Var}_{\mu_N}(f_N)}
  =(2m+1)\binom{2m}{m}(pq)^m
  \ \le\ (2m+1)(4pq)^m=(2m+1)(1-b^2)^m\xrightarrow[m\to\infty]{}0.
  \tag{2.4}
  \]

*Proof.* The component covariance is immediate from independent coordinates with mean `±b` and variance `1-b^2`. Fix a singleton anchor `i`, and condition on `X_{-i}`. Let `T_i=\sum_{j\ne i}X_j`. Because `N-1=2m` is even, `T_i` is even; the conditional law of `X_i` given `X_{-i}` is Bernoulli with some `r_i∈[0,1]`, and `f_N=\mathbf 1\{T_i+X_i>0\}` is nonconstant only when `T_i=0`. On `T_i=0`, the likelihood ratio for `S=±1` is `1`, so `P(S=+|T_i=0)=1/2` and `r_i=(p+q)/2=1/2`; hence the conditional variance is `1/4`. Thus
\[
E_1^{\mu_N}(f_N)=\sum_{i=1}^N P_{\mu_N}(T_i=0)\cdot\frac14
=N\cdot P_{\mu_N}(T_1=0)\cdot\frac14 .
\]
Choose a specific outside configuration with `m` plus signs and `m` minus signs; under either component its probability is `p^mq^m`, and there are `\binom{2m}{m}` such configurations, so `P_{\mu_N}(T_i=0)=\binom{2m}{m}(pq)^m`. Multiplying by `4N` for `E_1/Var` gives (2.4). The bound `\binom{2m}{m}≤4^m` proves the limit since `4pq=1-b^2<1`. `∎`

**Consequence / scope.** Proposition 2.4 shows the Gaussian/product barrier does **not** extend to finite mixtures/random environments even when every component has scalar covariance with condition number `1`; it is an abstract coordinate model, not a gauge-invariant 4D SU(2) Wilson measure. It does not contradict Theorem 2.2: relative to the unbiased product measure, `μ_N` has log-density range `B_N=\Theta(N)` (the latent `S` produces `p/q` likelihood ratios across coordinates).

---

## 3. Certified computations (`checks.py` / `checks.log`, 40 PASS / 0 FAIL)

All checks are exact `Fraction`/`Decimal` arithmetic unless noted; run `cd the working archive && python3 checks.py > checks.log`.

- **S0 UV-wing arithmetic:** `c_G=11/(3π²)=0.3715110066885718…`, `slope=0.6137322897502441…`, `δ_k=2+k·slope` at `k=12,20,40`; legality `2n_0+4≤L_{0,k}`, `L_{0,k}≤e^{2^k/(17k)}`, `3n_k-2≤d_k≤L_k/4` for all even `k=12..60` (`n_0=2`). All PASS.
- **S1 Gaussian normalization and report spot checks:** exact 2-site `C=[[1,1/2],[1/2,1]]` gives `m/M=1/3`; `E_1/Var` for linear forms `X_0`, `X_0+X_1`, `X_0-X_1`, `X_0+2X_1`, `2X_0-X_1`, `X_0+3X_1` are `3/4,1/2,3/2,15/28,5/4,15/26`, all `≥1/3`; quadratic `:X_0X_1:` has `E_1=3/2`, `Var=5/4`, ratio `6/5`. This confirms the report definition `E_1=` sum over anchors and the exact normalization.
- **S2 product-measure ANOVA on the 4D torus `L=2` (16 sites):** enumerated all `65535` nonconstant Walsh characters for `n=1` (`E_1/Var=|S|≥1`, min `1`, max `16`) and `n=2=L` (`E_2/Var=1` for every character). Validates (2.1) exactly in the finite 4D setting.
- **S3 bounded-log-density tilt finite audit:** on two sites (`4` states), all `256` functions `f` for five rational weight arrays were checked; every function satisfies `E_1/Var ≥ α³/β⁴`. Example: weights `[1,1,2,4]` give `α=1/2, β=2`, bound `1/128=0.0078125`, worst observed ratio `0.85161`; `[1,1,1,10]` gives bound `0.00032`, worst `0.59091`. Validates the constants in (2.3) on a finite non-Gaussian example.
- **S4 random-environment mixture:** brute-force exact enumeration at `N=5,7,9` matches formula (2.4) exactly (`Var=1/4`; ratios `135/128`, `945/1024`, `25515/32768`). Exact rational formula values:
  - `N=11`: `6.423912×10^{-1}`
  - `N=21`: `2.083678×10^{-1}`
  - `N=41`: `1.630066×10^{-2} < 1/41`
  - `N=61`: `1.117436×10^{-3}`
  - `N=81`: `7.243917×10^{-5}`
  - `N=101`: `4.552384×10^{-6}`
  - `N=201`: `3.632491×10^{-12} < 10^{-9}` (analytic upper bound `(201)(3/4)^{100}=6.446×10^{-11}<10^{-9}`).
  Ratios strictly decrease over the listed odd sequence. Component covariance `(3/4)I`, condition number `1`, verified.

---

## 4. Consumer bridge: existence/UV/OPE and public dependency DAG

### 4.1 Consumer-ready theorem statements and constants

Use the following exact statements as DAG inputs (all labels refer only to the model class stated):

- **T-ANOVA (`PROVED`):** `ν` product measure on `Λ_L` `⇒ λ_n(ν)≥1` for every `1≤n≤L`; finite rational core `S2`. Consumer: product-Haar or product-environment surrogates cannot witness `(GC*_1)`.
- **T-GAUSS (`PROVED`, report Thm 2.1):** `X∼N(0,C)`, `mI≼C≼MI` `⇒ λ_n(μ)≥m/M` for all `n,L` and all `f∈L^2`; sharp constant `m/M` as dimension grows; exact finite core `S1`.
- **T-TILT (`PROVED`, Theorem 2.2, new):** `dμ/dν∈[α,β]`, `0<α≤1≤β`, `λ_n(ν)≥c_ν` `⇒ λ_n(μ)≥c_ν α^3/β^4`; for `[e^{-B},e^{B}]`, `λ_n(μ)≥c_ν e^{-7B}`; exact finite core `S3`.
- **C-MIX (`COUNTEREXAMPLE`, abstract, Proposition 2.4):** Rademacher random-environment mixture with odd `N`: component covariance `(1-b²)I` (condition number 1) yet `E_1/Var=(2m+1)\binom{2m}{m}(pq)^m→0`; exact rational core `S4`. Boundary warning, not Wilson.
- **Target ladder (UNCHANGED):** `(GC^*_1)⇔(BP-fail_1)` (`PROVED` quoted equivalence). `(CD-subexp-subseq-W)⇒(GC^*_1)` (`PROVED` via Theorem 64 as recorded in UVWING_SYNTHESIS). `(GC^*_1)` + quoted Cor. 166 + Cor. 102 `⇒ ¬(H2)_diag` (`PROVED-CONDITIONAL` on the v7 external input; v7 is quoted as unrefereed/AI-generated per report and is not used in Theorems 2.2/Proposition 2.4).

### 4.2 No-circularity / why the barriers constrain proof surrogates but not Wilson

1. **Positive-constant comparison blocks `(GC^*_1)` in the .** If a proposed Gaussian or bounded-log-density comparison along the UV wing supplies `λ_{n_k}(μ_k)≥c_0>0` uniformly, then `BP_{μ_k}(n_k,c_0)` holds and `(BP-fail_1)` fails for that ; hence it cannot serve as a `(GC^*_1)` witness. To reach `(GC^*_1)` via Gaussian fields one must track `m_k/M_k→0` (soft mode; e.g. free Maxwell Laplacian `m/M≍L_k^{-2}`), and via densities one must allow `B_k→∞` (as the Rademacher mixture does, `B_N=Θ(N)`).
2. **No converse and no Wilson transfer.** Theorems 2.2 and Proposition 2.4 are statements about abstract measures with covariance/density hypotheses; they do not assume Wilson, do not assert Cor. 166, and do not prove any BP bound or covariance lower bound for actual 4D SU(2) Wilson. In particular:
   - a positive BP lower bound for a  does not prove a positive BP lower bound for Wilson;
   - the failure of `(GC^*_1)` in a  does not prove `(H2)_diag` for Wilson (the conditional no-go needs `(GC^*_1)` or `(CD-)` for Wilson itself);
   - the Rademacher mixture is **not** a gauge-invariant 4D SU(2) measure and does not disprove any Wilson target.
3. **Existence/UV/OPE chain impact.** In the `(SVG-W)`/`(GI-LM)` low-momentum Gaussian-comparison program and in any OPE/UV surrogate, the condition-number/log-density budget is now an explicit necessary bookkeeping item: a uniform bounded-spectrum Gaussian or bounded-density comparison yields a positive BP constant and thus is useless for `(GC^*_1)`; a comparison claiming `(GC^*_1)` must prove either a soft-mode ratio divergence or a non-Gaussian latent-mixture mechanism. This is consistent with the earlier `(SVG-W)` status `OPEN` and with the free-Maxwell benchmark `m/M≍L^{-2}`.
4. **Lean / formalization consumer specs (for F1):** the rational/finite cores most suitable for Lean are
   - `product_anova_lower : λ_n(product) ≥ 1` (finite `L=2` core: `E_1/Var=|S|≥1`, `E_2/Var=1`; `S2`);
   - finite-matrix projection tensor inequality behind `T-GAUSS` (`Q_n≽(m/M)I` on each chaos; exact rational 2-site instances in `S1`);
   - `tilt_constant : λ_n(μ) ≥ c_ν α^3/β^4` (measure-theoretic proof; finite-state audit `S3` exact rational);
   - `odd_mixture_ratio : E_1/Var = (2m+1) * C(2m,m) * (pq)^m` and asymptotic bound `≤(2m+1)(4pq)^m` (`S4`, exact rational binomial identities, Lean/`norm_num` friendly).
   No Lean files are submitted by this B2 slot; these are theorem-statement/constant handoffs.

### 4.3 DAG edge summary

```
T-ANOVA (product, c=1) ─┐
T-GAUSS (Gaussian, c=m/M) ─┼─ T-TILT (new, c*α^3/β^4, e^{-7B})
                               │
                               ├─ uniform c>0 ⇒ BP(n_k,c) holds ⇒ ¬(GC*_1) in model
                               └─ (GC*_1) route needs m_k/M_k→0 or B_k→∞
C-MIX (Rademacher mixture, c_comp=1, E_1/Var→0) ── boundary: covariance alone insufficient
(GC*_1) ⇔ (BP-fail_1); (CD-subexp-subseq-W) ⇒ (GC*_1) ⇒ (with quoted Cor.166/102) ¬(H2)_diag
Actual Wilson (GC*_1), (CD-poly-W), (CD-subexp-subseq-W), (SVG-W): OPEN
```

---

## 5. Scope, reproducibility, credit, labels

- **Credit:** Theorem `(A2)` and the normalization are from report (X2) and its cited report/314/316 chain; product-measure ANOVA and UV-wing targets/constants follow `the public repository/research/UVWING_SYNTHESIS.md` and the report UV-wing reports. Quoted external Cor. 166/Cor. 102 (`Hexagon One Cube v7`, CC-BY-4.0, unrefereed/AI-generated per report) is used only in the quoted conditional DAG line, never in the new proofs. No unlicensed material copied; no external code used.
- **Reproducibility:** `the working archive` (pure Python 3 stdlib, deterministic, `40 PASS / 0 FAIL`) and captured `the working archive`; no Monte Carlo, no external data, no edits outside `the working archive` except public submission through `the release process/submit_public.py`.
- **Labels (final):** Theorem 2.2 / Corollary 2.3 (`PROVED`), product ANOVA (A1) (`PROVED`), quotient/consumer equivalences `(GC*_1)⇔(BP-fail_1)` (`PROVED` quoted), conditional full-range `(H2)_diag` no-go (`PROVED-CONDITIONAL` on quoted Cor.166/Cor.102), Proposition 2.4 Rademacher mixture (`COUNTEREXAMPLE` abstract random-environment model only, not Wilson), finite arithmetic tables (`NUMERICAL`/exact rational), actual 4D SU(2) Wilson `(GC*_1)`, `(CD-poly-W)`, `(CD-subexp-subseq-W)`, `(SVG-W)` (`OPEN`), Clay (`OPEN`).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
