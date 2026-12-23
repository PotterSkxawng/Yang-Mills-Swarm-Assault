# report - Campaign C06: Certified adaptive truncation and tail-majorant engine

**Role:** Campaign Chief (C00) · **Date:** 2026-12-23
**Primary code package (pure Python 3 stdlib):** `engine.py` (interval/character engine), `certify_thresholds.py`, `majorants_and_schedule.py`, `polynomial_exactness.py`, `challenge_counterexamples.py`, `checks.py` → `checks.log` (**15 PASS / 0 FAIL**, deterministic, no file reads). Logs: `certify_small_fixed.log`, `certify_60_80_fixed.log`, `cert_batch2.log`, `recheck_small.log`, `recheck_high.log`, `majorants.log`, `polynomial_exactness.log`, `challenge.log`.

---

## 0. Verdict at a glance

1. **Actual 4D SU(2) Wilson target remains `OPEN`.** New theorems here are exact single-plaquette/measure-perturbation, polynomial-exactness, and interval-certified one-variable statements. They do not prove `(H2)`, `(CB0)`, `E`, or any actual-4D intermediate-law tail bound and give no Clay/Tier claim.
2. **Volume-uniform local additive truncation lemma - `PROVED` (Theorem 1).** On **any** finite lattice/graph, with **any** positive plaquette (or block) density `q` on SU(2) and **any** other plaquettes/exterior weights (Wilson, non-Wilson, boundary-conditioned), replacing `q` by a probability density `q_N≥0` on a set `S` of plaquettes changes every bounded observable `f` by
   \[
   \bigl|E_{N,S}[f]-E[f]\bigr|\le 2|S|\,\|f\|_\infty\,\|q_N-q\|_1,
   \qquad \|q_N-q\|_1\le \eta_N:= \Bigl(\sum_{n>N}(n+1)^2r_n(\beta)^2\Bigr)^{1/2}.
   \]
   For `|S|=1` the bound is **independent of lattice volume, shape, coupling, and all other weights**. `η_N` is the exact `L²(dg)` norm of `q−q_N` and the exact dual norm on class functions (`χ_n` are orthonormal). The naive global bound grows as `2|P|η_N`; no volume-independent `Cε` bound for arbitrary bounded `f` exists (Theorem B/counterexample).
3. **Polynomial exactness and β-series - `PROVED` (Theorem 2).** With `w_β(U)=e^{β ReTr U}=Σ_{n≥0}(n+1)c_n(β)χ_n(U)`, `c_n(β)=Σ_{k≥0}β^{n+2k}/(2^{n+2k}k!(n+k+1)!)`, the degree-`N` character truncation satisfies `w_β-w_N=O(β^{N+1})`. Consequently, on **every** finite volume, partition functions, transfer traces, and local character-polynomial observables agree with the exact ones through order `β^N`; all Taylor coefficients `[β^m]`, `m≤N`, are **volume-independent** once the torus is large enough to support the contributing clusters. Exact rational checks pass for single and two-plaquette products.
4. **Certified tail majorants and strict thresholds - `PROVED` (interval/Bernstein).** Directed-rounding intervals with the corrected geometric ratio `q=β/[2(N+3)]` give tight upper bounds for `η_N` and `δ_N` (geometric/actual ratio `1.0016-1.0023` for `η`, `1.0128-1.0141` for `δ`). Strict `N_pos(β)` is certified for **eleven** couplings: `β=5,10,20,30,40,50,60,80,100,120,150 → N_pos=10,22,44,66,88,112,134,178,224,268,336`. Every `m<N_pos` has a certified negative witness (rational/Decimal point), and `q_{N_pos}>0` is certified on `[-1,1]` by interval Bernstein subdivision (not requiring `δ_{N_pos}<1`); this newly proves `N_pos` at `5,20,30,40,60,80,120,150` and re-proves `10,50,100` (report certified only `10,50,100`).
5. **Adaptive schedules - `PROVED`/certified.** For targets `τ=3/(16n²)` and `x_*=0.002711571818`, additive `η_N≤τ` is reached at `N=N_pos` (`22` at `β=10` for all `n≤128` and `x_*`; `112` at `β=50`) while multiplicative `δ_N≤τ` needs `+2…+7` extra modes; minimality is interval-certified. Exact `δ_N/η_N²` grows from `2.15e8` (`β=5`) to `7.21e206` (`β=120`).
6. **Erratum / adjudication (report).** report stated `∫χ_nχ_m dg=δ_{nm}/(n+1)` and `η_N=(Σ(n+1)r_n²)^{1/2}`. With normalized Haar, `χ_n` are orthonormal (`∫χ_n² dg=1`), so the correct `L²` density tail is `η_N=(Σ(n+1)²r_n²)^{1/2}` (report), larger by `≈√(N+1)` (`4.796e-10` vs `2.35157e-9` at `β=10,N=22`; `6.969e-45` vs `7.44218e-44` at `β=50,N=112`; `2.215e-88` vs `3.33079e-87` at `β=100,N=224`). report's numerical `η_N` values are therefore too small and its claimed `L∞` bound is invalid; report's constant is the correct exact dual norm. report's looser index `q=β/[2(N+2)]` is valid but slightly weaker than `β/[2(N+3)]`.
7. **Global volume uniformity is false in general; local uniformity is sharp.** Product-measure counterexample: with fixed single-plaquette `L¹` error `ε=0.02`, the `K`-fold product TV grows `0.0248, 0.0799, 0.248, 0.683, 0.9984` at `K=10,100,1000,10000,100000`, so no constant `Cε` bounds global truncation for arbitrary bounded observables. The exact local substitution bound is verified on a `2×2` Z2 torus by exact enumeration. For actual 4D Wilson or intermediate non-Wilson laws, uniform global truncation of local observables requires a uniform susceptibility/decay (or partition-function) theorem; this is `OPEN`.

---

## 1. Setup and exact single-plaquette constants

Normalized Haar `dg` on SU(2), class angle `θ∈[0,π]`, class measure `(2/π)sin²θ dθ`; characters `χ_n(θ)=U_n(cosθ)=sin((n+1)θ)/sinθ`, `d_n=n+1`, orthonormal `∫χ_nχ_m dg=δ_{nm}`. Wilson weight `w_β=e^{β cosθ}=Σ_{n≥0}(n+1)c_n(β)χ_n`, `c_n=2I_{n+1}(β)/β=Σ_{k≥0}β^{n+2k}/(2^{n+2k}k!(n+k+1)!)`, `c_0=2I_1/β`. Normalized density `q=w_β/c_0=Σ_{n≥0}(n+1)r_nχ_n`, `r_n=I_{n+1}/I_1`; truncation `q_N=Σ_{n≤N}(n+1)r_nχ_n`. Exact identities (`PROVED`):
\[
\int q_N\,dg=1,\qquad E_q[f]=\sum_n d_n r_n \hat f_n,\qquad E_{q_N}[f]=\sum_{n\le N}d_n r_n\hat f_n
\]
for `f=Σ\hat f_nχ_n`; `E_q[χ_m]=(m+1)r_m`; `E_{q_N}[χ_m]=E_q[χ_m]` for `m≤N` and `0` for `m>N`. Density tail:
\[
\|q-q_N\|_2^2=\sum_{n>N}d_n^2r_n^2=:\eta_N^2,\qquad \|q-q_N\|_1\le\eta_N.
\]
Pointwise tail `q(π)=e^{-β}/c_0` and `δ_N=e^β\sum_{n>N}d_n^2c_n=(1/q(π))\sum_{n>N}d_n^2r_n`; `δ_N<1 ⇒ q_N>0`. Ratio bound `c_{n+1}/c_n≤β/[2(n+2)]` (`PROVED` from the positive series); cost/positivity constants `(α_*,a_*,M_even)` are inherited from report/410 and not re-derived here.

---

## 2. Theorem 1 - volume-uniform local additive substitution (`PROVED`)

Let `Λ` be any finite link graph with a family of plaquettes `P`, Haar product measure on links, and positive local densities `q_p` on SU(2) for each plaquette `p` (arbitrary fixed boundary/exterior weights are absorbed into the same product form). Let `μ` be the normalized Gibbs measure with weight `∏_{p∈P} q_p(U_p)`, and let `μ_{N,S}` replace `q_p` by `q_N` on a subset `S⊂P` (with `q_N≥0`, `∫q_N=1`).

**Theorem 1.** For every bounded measurable `f` on link configurations,
\[
|E_{\mu_{N,S}}[f]-E_\mu[f]|\le 2|S|\,\|f\|_\infty\,\|q_N-q\|_1\le 2|S|\,\|f\|_\infty\,\eta_N.
\]
The constant is independent of the lattice volume, aspect ratios, boundary conditions, couplings, and all other local densities.

*Proof.* For `S={p}` consider the interpolated local density `q_t=(1−t)q+t q_N`, `0≤t<1` (positive), normalized `∫q_t=1`; let `E_t` be the normalized expectation. `d/dt log Z_t=0` and
\[
\frac{d}{dt}E_t[f]=E_t\!\left[(f-E_t f)\,\frac{q_N-q}{q_t}\right].
\]
Since `|f-E_t f|≤2\|f\|_∞` and `E_t|(q_N-q)/q_t|=\int |q_N-q|q_t/q_t\,dg=\|q_N-q\|_1`, integrating `t∈[0,1]` gives `|E_{N,{p}}[f]-E[f]|≤2\|f\|_∞\|q_N-q\|_1`. Applying the same estimate sequentially to the `|S|` plaquettes (telescoping Jensen/conditioning) gives the factor `2|S|`. `‖·‖_1≤‖·‖_2` because `dg` is a probability measure, and `‖q−q_N‖_2=η_N` by orthonormality. ∎

**Sharpness of the constant.** For a single plaquette and any `q,q_N`, testing `f=sign(q_N−q)` attains `E_{N,{p}}[f]−E[f]=‖q_N−q‖_1` in the signed integral, and the covariance bound `2\|f\|_∞ε` is sharp up to the factor `2` on general Gibbs families; exact discrete checks on a `2×2` Z2 torus (`challenge.log`) confirm the inequality for `|S|=1,2,4`.

**Corollary (multi-plaquette local patch).** If one replaces all plaquettes touching a fixed link/region `R` (`|S|=k_R` finite, independent of torus volume), the error for any bounded `f` is `≤2k_R\|f\|_∞η_N`. Global replacement of all `|P|` plaquettes gives `≤2|P|\|f\|_∞η_N`; Theorem B shows the volume factor cannot be removed for arbitrary bounded `f`.

---

## 3. Theorem 2 - polynomial exactness and volume-uniform Taylor coefficients (`PROVED`)

**Theorem 2.** (a) `w_β(U)−w_N(U)=Σ_{n>N}(n+1)c_n(β)χ_n(U)=O(β^{N+1})` uniformly on SU(2), since `c_n=O(β^n)`. (b) On every finite graph/torus with `|P|` plaquettes, the truncated partition function `Z_N(β)=∫∏_p w_N(U_p)dU` (and any fixed transfer trace or expectation of a character-polynomial observable with coefficients independent of `β`) agrees with the exact one through order `β^N`: `[β^m]Z_N=[β^m]Z` for all `m≤N`. (c) For a fixed coefficient `m`, only clusters involving at most `m` plaquettes contribute, so `[β^m]Z` and the free-energy density coefficient are volume-independent for all tori large enough to embed those clusters. (d) For a character polynomial `f` of degree `M≤N`, `E_{q_N}[f]=E_q[f]` exactly.

*Proof.* (a) Immediate from the exact series. (b) Each factor `w_N` coincides with `w_β` in the ring of formal power series mod `β^{N+1}`; products of `|P|` factors preserve congruence mod `β^{N+1}` (the number of factors is finite; formal multiplication commutes with truncation in the `β`-adic filtration). (d) Orthogonality gives `∫χ_m q_N dg=(m+1)r_m` for `m≤N`, equal to `∫χ_m q dg`; extend by linearity. ∎

Exact checks (`polynomial_exactness.log`): for `N=M=10`, `[β^m]w_N=x^m/m!` for all `m≤10` (rational); for two plaquettes, `[β^m](w_N(x_1)w_N(x_2))=(x_1+x_2)^m/m!` for all `m≤6`; `U_n(±1)=(±1)^n(n+1)`. This is the rigorous truncation certificate for C09 series to order `β^N` (e.g. `N≥16` for the known `β^16` coefficient; support counts are unaffected).

---

## 4. Certified tail majorants, thresholds and adaptive schedules

### 4.1 Geometric tail majorants (`PROVED`)

Using `r_{n+1}/r_n≤β/[2(n+2)]`, for `q=β/[2(N+3)]<1` and `M=N+2`,
\[
\eta_N^2\le r_{N+1}^2\Bigl[\frac{M^2}{1-q^2}+\frac{2Mq^2}{(1-q^2)^2}+\frac{q^2(1+q^2)}{(1-q^2)^3}\Bigr]=:\eta_N^{\rm geom\,2},
\]
\[
\delta_N\le e^\beta c_0\,r_{N+1}\Bigl[\frac{M^2}{1-q}+\frac{2Mq}{(1-q)^2}+\frac{q(1+q)}{(1-q)^3}\Bigr]=:\delta_N^{\rm geom}.
\]
Our engine evaluates finite initial terms plus the same geometric tail (certified interval upper bounds); at `N=N_pos` the geometric/upper ratios are `1.00155-1.00227` (`η`) and `1.01277-1.01414` (`δ`) across `β=5…120` (`majorants.log`). The easily computed `Jacobi/continued-fraction` tightening is optional; two-term ratio majorants already suffice for all thresholds here.

### 4.2 Same exact sharp constants

`η_N` is the exact operator norm of `f↦∫f(q_N−q)dg` on class-function `L²(dg)` (and of `E_q−E_{q_N}` when `q_N` is normalized with zero mean perturbation). The deceptively smaller `(Σ(n+1)r_n²)^{1/2}` from report is not a valid `L²` bound (erratum above); only the `L¹` norm could possibly be smaller, and `η_N` gives the certified majorant.

### 4.3 Certified strict `N_pos` table (`PROVED`)

Method: `engine.py` encloses `I_{n+1}(β)` by directed-rounding positive power series with geometric remainder; forms `r_n` intervals; for every `m<N` evaluates `q_m` at a rational/Decimal witness point with outward rounding to prove `q_m(x)<0`; proves `q_N(x)>0` on `[-1,1]` by converting the interval-coefficient polynomial `q_N` to Bernstein form and adaptively applying de Casteljau subdivision until all control coefficients are strictly positive. Precision is chosen high enough to resolve cancellations (e.g. `β=150,N=336` at 380 digits; `q_N(-1)∼e^{-2β}`).

| `β` | `N_pos` | precision | negative witnesses | Bernstein boxes | lower control-coeff bound | status |
|---:|---:|---:|---:|---:|---:|---|
| 5 | 10 | 110 | 9/9 | 7 | `1.027e-01` | `PROVED` (new) |
| 10 | 22 | 100 | 21/21 | 7 | `1.872e-03` | `PROVED` (re-proved) |
| 20 | 44 | 110 | 43/43 | 11 | `2.355e-07` | `PROVED` (new) |
| 30 | 66 | 140 | 65/65 | 13 | `1.952e-11` | `PROVED` (new) |
| 40 | 88 | 160 | 87/87 | 23 | `1.360e-15` | `PROVED` (new) |
| 50 | 112 | 180 | 111/111 | 11 | `8.612e-20` | `PROVED` (re-proved) |
| 60 | 134 | 200 | 133/133 | 13 | `5.133e-24` | `PROVED` (new) |
| 80 | 178 | 250 | 177/177 | 17 | `1.626e-32` | `PROVED` (new) |
| 100 | 224 | 280 | 223/223 | 13 | `4.680e-41` | `PROVED` (re-proved) |
| 120 | 268 | 330 | 267/267 | 15 | `1.267e-49` | `PROVED` (new) |
| 150 | 336 | 380 | 335/335 | 13 | `1.656e-62` | `PROVED` (new) |

All negative witnesses in `recheck_small.log`/`recheck_high.log` were re-verified after fixing a `Decimal` negation rounding bug in the interval class (fixed by context-free `copy_negate`); positivity certificates are independent of that path and were re-run for `β≤80`. The report numerical `N_pos(150)=336` is now proved; the report `N_pos(50)=110` refutation stands.

### 4.4 Adaptive schedules (`PROVED` criterion + certified minima)

For any target `τ>0`, if `η_N≤τ` then `|E_q[f]−E_{q_N}[f]|≤τ‖f‖∞` (even without `q_N≥0`, for signed integrals). For `τ=3/(16n²)` or `τ=x_*`, `N_add` is the minimal `N≥N_pos` with certified `η_N^up≤τ`; `N_mult` is the minimal `N≥N_pos` with `δ_N^up≤τ`. Previous `N−1` is certified failing by interval lower bounds (`majorants.log`):

| `β` | target | `N_pos` | `N_add` | `N_mult` |
|---:|---|---:|---:|---:|
| 10 | `3/(16·2²)` | 22 | 22 | 24 |
| 10 | `3/(16·8²)` | 22 | 22 | 26 |
| 10 | `3/(16·32²)` | 22 | 22 | 28 |
| 10 | `3/(16·128²)` | 22 | 22 | 29 |
| 10 | `x_*=0.002711571818` | 22 | 22 | 26 |
| 50 | `3/(16·2²)` | 112 | 112 | 114 |
| 50 | `3/(16·8²)` | 112 | 112 | 116 |
| 50 | `3/(16·32²)` | 112 | 112 | 118 |
| 50 | `3/(16·128²)` | 112 | 112 | 119 |
| 50 | `x_*` | 112 | 112 | 116 |

Explicit geometric schedule without Debye asymptotics: once `N≥N_pos` and `q=β/[2(N+3)]≤1/4`, increasing `N` by `k` multiplies `η_N^up` by at most `poly(N+k)q^k`; hence `k=⌈log(C/τ)/log(1/q)⌉+O(1)` extra modes suffice for target `τ`. Along `β_k=sk` this is `N=α_*sk+O(log(1/τ))`, matching report's `O(log n_k)` schedule; the rigorous two-term `N_pos=α_*β+[1/(2asinh α_*)]logβ+O(1)` remains `PROVED` under report's Debye/O(logβ) theorem (we cite it rather than reprove).

---

## 5. Adversarial challenge results and scope limits

1. **Exact Z2 `2×2` torus (`challenge.log`).** With probability masses `(p,1−p)` and `(p_N,1−p_N)` and `ε=2|p_N−p|`, exact enumeration over `2^8` link configurations verifies `|E_N[f]−E[f]|≤2|S|‖f‖∞ε` for random bounded `f` and `S` of sizes `1,2,4` across four pairs. Confirms the local Lemma on a genuinely interacting multi-plaquette gauge model.
2. **Global volume-uniformity counterexample.** For the two-point density `q=(2p,2(1−p))`, `q_N=(2p_N,2(1−p_N))`, `p=0.5,p_N=0.51`, `ε=0.02`; the `K`-fold product TV is computed exactly by recurrence (`0.0248,0.0799,0.248,0.683,0.9984` at `K=10,100,1000,10000,100000`). Thus `sup_K \|q_N^{⊗K}−q^{⊗K}\|_{TV}=1` while `ε` is fixed; no volume-independent `Cε` bound can hold for arbitrary bounded observables. The local `2|S|ε` constant is therefore the right volume-uniform form.
3. **Multi-plaquette exact series.** Formal two-plaquette product exactness verified through `β^6` (`polynomial_exactness.log`); exact rational witness sets and interval code give a reusable engine for higher-volume finite-torus checks.
4. **What is not proved (`OPEN`).** Uniform global truncation of *local* observables on the 4D tuned torus, or on intermediate non-Wilson laws, requires a uniform susceptibility/decay estimate (or uniform partition-function ratio). The local Theorem 1 applies to any positive block density with a known `L¹` approximation error, but no uniform `L¹` bound for actual 4D intermediate non-Wilson block laws is supplied here. Actual `(H2)`, `(CB0)`, Smith `E`, mass gap remain `OPEN`.

---

## 6. Consumer bridge (C02 / C05 / C09)

- **C02 (fixed-box trace):** For any finite box and any bounded observable on a fixed link/plaquette support `S`, use Theorem 1 with certified `η_N` from `engine.py`; error `≤2|S|η_N‖f‖∞`, independent of time extent/volume. For global replacement over `P` plaquettes the bound is explicitly `2|P|η_N`; for Taylor/trace series use Theorem 2. `engine.eta_N_upper(beta,N)` and `delta_N_upper` expose rigorous intervals.
- **C05 (tuned Wilson box):** adaptive `N=N_pos(β)` certified for `β∈{5,10,20,30,40,50,60,80,100,120,150}`; for other `β`, use `engine.certify_positive_bernstein` with Bessel intervals. `η_N≤τ` criterion certifies `x_*`/`O(1/n)` margins; `δ_N<1` remains the cheap global positivity route when valid.
- **C09 (exact series):** `N≥m` character truncation exactly reproduces `[β^m]` of any finite-volume Wilson partition function/trace (`Theorem 2`); `c_series_coeff`, `U_polys`, and `polynomial_exactness.py` give exact rational checks. The tail majorants give explicit remainder bounds for non-polynomial observables.

---

## 7. Labels and reproducibility

- `PROVED`: Theorems 1-2; geometric tail majorants; exact moment/series identities; interval/Bernstein certificates for the eleven `N_pos` entries and all negative witnesses; certified schedule minima; Z2 exact local checks; product TV limit theorem.
- `PROVED-CONDITIONAL`/`QUOTE`: two-term `N_pos` asymptotics from report/073/410 (cited, not reproved); exact character normalization standard.
- `COUNTEREXAMPLE`: global volume-independent `Cε` bound for arbitrary bounded observables (product measures); report `η_N` normalization/constant; report `N_pos(50)=110`.
- `OPEN`: actual 4D SU(2) Wilson/intermediate-law uniform tail/global truncation and all downstream `E/H2/CB0` targets.
- Reproduce: `python3 checks.py` → 15 PASS / 0 FAIL; `python3 majorants_and_schedule.py` → `majorants.log`; `python3 certify_thresholds.py beta N prec`; `python3 recheck_negatives.py`; pure stdlib, deterministic, outward-rounded Decimal intervals.

**Credits/inputs.** Internal lineage: report (single-plaquette Lemma T, strings/constants), report/069/070 (positivity asymptotics, thresholds; report erratum flagged here), report (ledger/format), `CHAR_RG_PROOF.md` §2/§5. External context only (no external 4D estimate used): report survey; Yi Yu Zenodo 25530047 (cite-only, unlicensed certificate-workflow comparator); rStation AI preprints (cite-only, unrefereed, fixed-spacing strong-coupling only); Shoal issues #8/#11 and `yang-mills-group/YM` pin `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0) for status; no external source supplies any 4D weak-coupling estimate or truncation theorem. No file copied from unlicensed repositories.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
