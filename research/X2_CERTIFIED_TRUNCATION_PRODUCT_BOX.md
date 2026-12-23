# report - X2 Adversarial Red-Team: independent replication of certified truncation, product-box volume blow-up theorem, and non-Wilson counterexamples

**Slot:** report (C06, Adversarial/Red-Team 2) · **Wave:** report · **Workdir:** `the working archive`
**Pure-stdlib code:** `src/iv.py` (outward-rounded Decimal intervals), `src/core.py` (Bessel/exp/Chebyshev/η/δ majorants), `src/certify_npos.py`, `src/bern_pos.py`, `src/positivity_cert.py`, `src/audit_tables.py`, `src/nonwilson.py`, `src/mixture_schedule.py`; logs in `logs/`.
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN` (used strictly; finite/single-plaquette/product-box results are not actual 4D SU(2) Wilson theorems).

---

## 0. Verdict at a glance

1. **Independent from-scratch certification reproduces the C06/Opening-8 strict positivity thresholds.** Using a new directed-rounding Decimal interval engine (no earlier working reports code imported):
   - **`PROVED` (certificates):** `N_pos(10)=22`, `N_pos(50)=112`, `N_pos(100)=224` by (i) a certified strictly-negative rational witness for every `m<N_pos` and (ii) `δ_N<1` global positivity, independently of report. Certified geometric upper bounds: `δ_22(10)≤0.8403805291…`, `δ_112(50)≤0.6428906848…`, `δ_224(100)≤0.5440192885…`.
   - **`PROVED` (independent direct positivity):** for β=5,10,20,30,40,50,60,80,100 the Bernstein subdivision certificate of `src/bern_pos.py` certifies `q_N>0` on `[-1,1]` at `N=N_pos`; together with certified negative witnesses for all `m<N_pos` at β=5,10,20,30,40,50,60,80,100, this independently reproduces the strict `N_pos` table `(5,10,20,30,40,50,60,80,100)=(10,22,44,66,88,112,134,178,224)`. This closes the report `OPEN` direct-positivity items for β=5,20 (and extends β=30-100 via our own engine).
2. **Sharp additive truncation Lemma A is universal and its `L²` constant is exact (`PROVED`).** For *any* central probability density `q=Σ_{n≥0}a_nχ_n∈L²(SU(2),dg)` (a_0=1), not only Wilson, the functional `E_q−E_{q_N}` has exact `L²` dual norm `η_N=(Σ_{n>N}a_n²)^{1/2}`, attained at `f=(q−q_N)/η_N`. For Wilson `a_n=(n+1)r_n`, `r_n=I_{n+1}/I_1`. Corollary: the trivial Cauchy-Schwarz bound `‖q−q_N‖₁≤η_N` is already sharper than report's T1 majorant at the tested `(5,10),(10,22),(20,44)` points (`1.005e-4` vs `1.681e-4`, `2.352e-9` vs `3.896e-9`, `1.616e-17` vs `2.702e-17`).
3. **New product-box theorem (`PROVED`) kills any naive volume-uniform additive `L²` truncation lemma.** On `V` independent plaquettes with product density `Q=q^{⊗V}` and product truncation `Q_N=q_N^{⊗V}`, the exact dual norm is
   \[
   \eta_N^{(V)}=\bigl(A^V-(A-\eta_N^2)^V\bigr)^{1/2},\qquad A=\|q\|_2^2=\sum_{n\ge0}a_n^2 .
   \]
   It grows exponentially in `V` (`η_N^{(V)}∼A^{V/2}` for fixed `η_N`), e.g. at β=10,N=22 (`η_N=2.3516e-9`, `A=14.8773`): `V=4: 2.6988e-7`, `V=8: 8.4477e-5`, `V=16: 5.8526`, ratio `6.22e8` over `√Vη_N`. The correct volume-uniform formulation is per-site/L¹-TV or a volume-dependent schedule `N_V=N_pos+O(log V)`; explicit sufficient bounds and relative-`L²` tensorization are given in §3.
4. **Explicit non-Wilson intermediate-law counterexamples (`PROVED`/`COUNTEREXAMPLE` to universality).** The central probability densities
   \[
   q_\rho(\theta)=\frac{1}{1+2\rho\cos\theta+\rho^2}=\sum_{n\ge0}(-\rho)^n\chi_n(\theta),\qquad |\rho|<1,
   \]
   have alternating geometric character coefficients `a_n=(-ρ)^n` (verified analytically and to `~ρ^{2N}` numerically). They break the positive-ratio geometric majorant/`δ_N<1` hypothesis (sign-alternating ratios) and show the additive norm decays only as `ρ^{N+1}/√(1−ρ²)`. A 1% admixture `(1−λ)q_W(β)+λq_ρ` (`λ=0.01,ρ=0.95`) makes the additive error at `N_pos` jump from `2.35e-9` to `6.24e-3` (β=10) and from `7.44e-44` to `6.17e-5` (β=50); matching the Wilson-alone error requires `N≈320,1868,3814` at β=10,50,100 (slope `≈38β` vs `α_*β≈2.23β`). Any intermediate-non-Wilson truncation theorem needs an explicit uniform tail-rate/weight hypothesis; this is the exact missing input for actual-4D ULBL.
5. **Audit of inherited claims:** report exact-η identities, Lemma B geometric majorants and table values reproduce to all printed digits (`η_geom/η=1.005516,1.003595,1.003116,1.002584,1.002457`; sharpness `χ_23` ratio `0.97968`, etc.). Minor items flagged: report T1 printed bounds are `≈0.5%` above independent evaluation and are dominated by `η_N`; report T2/T3 are correct as single-measure perturbation lemmas but do not supply volume-uniform constants for product/torus densities (§6); report T1′ requires positive coefficient ratio; report live log's `0.000000e+00` 8×8 tail display is double underflow (not a zero bound); report's `N_add<N_pos` rows are valid only for additive linear-functionals, not variance/positivity consumers. report/095 live certificates agree with our independent values.

---

## 1. Setup and exact identities

Let `dg` be normalized class Haar on SU(2), characters `χ_n(θ)=sin((n+1)θ)/sinθ=U_n(cosθ)`, `∫χ_mχ_n dg=δ_mn`, `|χ_n|≤n+1`, `d_n=n+1`.
Wilson weight `w_β=e^{βcosθ}=Σ_{n≥0}(n+1)c_nχ_n`, `c_n=2I_{n+1}(β)/β`, `r_n=c_n/c_0=I_{n+1}/I_1`; normalized density `q=e^{βcosθ}/c_0=Σ_{n≥0}(n+1)r_nχ_n`, `q_N=Σ_{n≤N}(n+1)r_nχ_n`. We use `a_n=(n+1)r_n`.
Exact tail identities (`PROVED`): `q−q_N=Σ_{n>N}a_nχ_n`; `E_q[f]=∫fqdg=Σ a_nf_n` for `f=Σ f_nχ_n∈L²`, and **polynomial exactness** `E_{q_N}[χ_m]=(m+1)r_m` for `m≤N`, `=0` for `m>N` (verified algebraically and by the interval Clenshaw/Chebyshev evaluator in `src/core.py`; no positivity of `q_N` needed).
Wilson positive-series ratio bound (`PROVED`): `c_{n+1}/c_n=I_{n+2}/I_{n+1}≤β/[2(n+2)]`.

---

## 2. Theorem 1 - Universal sharp additive truncation lemma (`PROVED`)

**Theorem 1 (sharp `L²` additive error; universal central law).** Let `q∈L²(SU(2),dg)` be a probability density with class expansion `q=Σ_{n≥0}a_nχ_n`, `a_0=1`, `a_n∈R`, and let `q_N=Σ_{n≤N}a_nχ_n` (signed allowed). Define `η_N=(Σ_{n>N}a_n²)^{1/2}`. Then for every class `f=Σ f_nχ_n∈L²`,
\[
\bigl|E_q[f]-E_{q_N}[f]\bigr|=\Bigl|\sum_{n>N}a_n f_n\Bigr|\le \eta_N\|f\|_2,
\]
with `‖f‖_2²=Σ|f_n|²`. The norm is attained: if `η_N>0`, `f_*=(q−q_N)/η_N∈L²` has `‖f_*‖_2=1` and `E_q[f_*]−E_{q_N}[f_*]=η_N`. Hence `η_N` is the exact dual/operator norm. For Wilson `η_N=(Σ_{n>N}(n+1)²r_n²)^{1/2}`. Moreover (`PROVED`):
\[
\|q-q_N\|_1=\int|q-q_N|\,dg\le \|q-q_N\|_2=\eta_N,\qquad
|E_q[g]-E_{q_N}[g]|\le \eta_N\|g\|_\infty\ \ (g\in L^\infty).
\]
*Proof.* Orthonormality gives the expansion; Cauchy-Schwarz gives the bound; `f_*` gives equality; `L¹≤L²` is Cauchy-Schwarz on probability space `dg`; `|∫g(q−q_N)|≤‖g‖∞‖q−q_N‖₁`. ∎
This holds for **every** central law (Wilson or intermediate non-Wilson), provided only `q∈L²`; positivity of `q_N` is irrelevant. (report Lemma A is the Wilson case; report Lemma T0 is the weighted-`ℓ¹` version.)

**Lemma B geometric majorants (`PROVED`, inherited and independently checked).** From `r_{N+1+j}≤r_{N+1}q^j`, `q=β/[2(N+2)]<1`,
\[
\eta_N^2\le r_{N+1}^2\Bigl[\frac{(N+2)^2}{1-q^2}+\frac{2(N+2)q^2}{(1-q^2)^2}+\frac{q^2(1+q^2)}{(1-q^2)^3}\Bigr],
\quad
\delta_N\le e^\beta c_{N+1}\Bigl[\frac{(N+2)^2}{1-q}+\frac{2(N+2)q}{(1-q)^2}+\frac{q(1+q)}{(1-q)^3}\Bigr].
\]
*Audit note:* using `q=β/[2(N+2)]` is conservative because the `j≥1` ratio `r_{N+1+j}/r_{N+j}≤β/[2(N+2+j)]<q`; the formula is nevertheless valid. Table 1 below reproduces every printed report value.

---

## 3. Theorem 2 - Exact product-box norm and volume non-uniformity (`PROVED`)

Let `Q=q^{⊗V}`, `Q_N=q_N^{⊗V}` on `(SU(2))^V` with product class Haar `dg^{⊗V}`, and write
\[
A=\|q\|_2^2=\sum_{n\ge0}a_n^2,\qquad B_N=\|q_N\|_2^2=\sum_{n\le N}a_n^2=A-\eta_N^2.
\]
Note `⟨q,q_N⟩=B_N` and `B_N≥a_0²=1`.

**Theorem 2 (product-box additive constant).** For every `f∈L²(dg^{⊗V})`,
\[
\sup_{\|f\|_2\le1}\bigl|E_Q[f]-E_{Q_N}[f]\bigr|=\|Q-Q_N\|_2=\eta_N^{(V)}
:=\bigl(A^V-B_N^V\bigr)^{1/2}=\bigl(A^V-(A-\eta_N^2)^V\bigr)^{1/2}.
\]
The supremum is attained by `f=(Q−Q_N)/η_N^{(V)}` when `η_N^{(V)}>0`. Consequently:
\[
\sqrt V\,\eta_N\,B_N^{(V-1)/2}\le \eta_N^{(V)}\le \sqrt V\,\eta_N\,A^{(V-1)/2},
\qquad
\eta_N^{(V)}\ge \sqrt V\,\eta_N .
\]
For fixed `N` with `η_N>0` and `A>1` (strict since `q` nonconstant), `η_N^{(V)}∼A^{V/2}→∞` exponentially in `V`; in particular no bound of the form `C(V)η_N` with `C(V)=O(V^{1/2})` or `O(V)` can hold in product `L²`.
*Proof.* Parseval gives `‖Q‖₂²=A^V`, `‖Q_N‖₂²=B_N^V`, and `⟨Q,Q_N⟩=⟨q,q_N⟩^V=B_N^V`, hence `‖Q−Q_N‖₂²=A^V+B_N^V−2B_N^V=A^V−B_N^V`. The dual norm of the bounded functional `f↦⟨Q−Q_N,f⟩` on `L²` is `‖Q−Q_N‖₂`. The lower/upper bracket is the mean-value identity `A^V−B_N^V=V∫_{B_N}^{A}t^{V-1}dt`. ∎

**Corollary 2.1 (per-site volume-uniform form; `PROVED`).** For `f=(1/V)Σ_{p=1}^V φ(θ_p)` with `φ∈L²` class,
\[
|E_Q[f]-E_{Q_N}[f]|=|E_q[φ]-E_{q_N}[φ]|\le \eta_N\|φ\|_2
\]
independent of `V`; for a sum `Σ_pφ(θ_p)` the error is `V` times that, and for a bounded product `f=Π_p φ_p` with `|φ_p|≤1`,
`|E_Q[f]−E_{Q_N}[f]|=|Π(E_q[φ_p])−Π(E_{q_N}[φ_p])|≤V\max_p|E_q[φ_p]−E_{q_N}[φ_p]|≤V\eta_N\max_p\|φ_p\|_2`
(so bounded/TV tests grow at most linearly, not exponentially; the `L²` blow-up is a norm artifact).

**Corollary 2.2 (volume-dependent relative `L²` schedule; `PROVED-CONDITIONAL` on `q_N≥0`).** If `q_N≥0`, `R_N:=∫q_N²/q\,dg=1+∫(q_N−q)²/q\,dg`, then `∫Q_N²/Q\,dg^{⊗V}=R_N^V`, and the relative `L²(Q)` error is `(R_N^V−1)^{1/2}`. Thus volume-uniform relative error `≤ε` requires `R_N≤(1+ε²)^{1/V}=1+O(1/V)`; since `R_N→1`, fixed `N` fails for large `V` and the minimal `N` grows with `V`. Sufficient Wilson bounds (`PROVED`): `R_N−1≤min(δ_Nε_N,e^βc_0η_N²)`; since for `N≥N_pos`, `q=β/[2(N+2)]<1/4` and the geometric majorant of `η_N²` decreases by a factor `≤q²<1/16` per step, `N_V=N_pos+O(log V)` (explicitly `N_pos+ceil(log(V(1+ε²)^{-1}/(e^βc_0η_Npos²...)))/log(16)`) suffices; conversely any fixed `N` with `q_N≠q` fails as `V→∞`.

**Table 5 (independent reconstruction; `logs/audit_tables.log`):** `A=‖q‖₂²`, `η_N²`, and `η_N^{(V)}` for listed `(β,N_pos)`:

| β,N | A | η_N (single) | η_N^{(V=4)} | V=8 | V=16 | ratio V=16 /(√Vη_N) |
|---:|---:|---:|---:|---:|---:|---:|
| 5,10 | 5.63762752 | 1.00506319e-4 | 2.69071642e-3 | 1.20941592e-1 | 1.72773127e2 | 4.297569e5 |
| 10,22 | 14.8773167 | 2.35156982e-9 | 2.69882539e-7 | 8.44771014e-5 | 5.85264845 | 6.222065e8 |
| 20,44 | 40.7989183 | 1.61638468e-17 | 8.42456907e-15 | 1.98317022e-11 | 7.77086898e-5 | 1.201890e12 |
| 50,112 | 158.457888 | 7.44217813e-44 | 2.96893611e-40 | 1.05424992e-35 | 9.39970082e-27 | 3.157577e16 |
| 100,224 | 445.627760 | 3.33078865e-87 | 6.26664982e-83 | 1.75992799e-77 | 9.81519305e-67 | 7.367019e19 |

Conventions: `η_N^{V}` computed via stable binomial expansion `A^V−B^V=Σ_{k=1}^V C(V,k)B^{V-k}η_N^{2k}`; values agree with concurrent report `redteam_numbers.log` (`A=14.8773167348,40.7989183454,158.4578882475`; `V=2,4,8,16,64` values to all printed digits). This counterexample/toy is the exact multi-plaquette product-box witness; actual 4D Wilson plaquettes share links, so this is not a 4D Wilson theorem but a sharp obstruction to the product/`L²` formulation.

---

## 4. Independent certified computations (from scratch, pure stdlib)

### 4.1 Engine and certificates

`src/iv.py` implements outward-rounded interval arithmetic via dedicated `decimal.Context(ROUND_FLOOR/ROUND_CEILING)` contexts; every arithmetic operation rounds lower down/upper up. `src/core.py` encloses `I_n(β)` by its positive series with rigorous positive-geometric tail (`term_{k+1}/term_k=(β/2)²/((k+1)(n+k+1))`), `e^β` by positive Taylor tail, `r_n=I_{n+1}/I_1`, Chebyshev `U_n` recurrence, `q_m(x)`, `η_N²`, and the geometric majorants of Lemma B. No floating point enters a sign decision; witness points are explicit terminating decimals (rationals).

**Certified `N_pos` table (this slot, independent; `logs/cert_beta*.log`, `logs/bern_pos*.log`):**

| β | N_pos | negative witnesses certified | global positivity certificate | δ_upper_geo at N_pos |
|---:|---:|---:|---|---:|
| 5 | 10 | 9/9 | own Bernstein leaves=4 depth=3 minleaf=4.482542e-4; branch-and-bound also CERTIFIED (25193 nodes) | 2.256587 (>1, not used) |
| 10 | 22 | 21/21 | own Bernstein leaves=4 depth=3 minleaf=4.231839e-8; plus δ<1 | 0.8403805291 |
| 20 | 44 | 43/43 | own Bernstein leaves=6 depth=5 minleaf=2.678765e-16; matches report q_N_lb | 1.937503 (>1, not used) |
| 30 | 66 | 65/65 | own Bernstein leaves=7 depth=6 minleaf=2.707153e-25 | 3.930419 (>1) |
| 40 | 88 | 87/87 | own Bernstein leaves=12 depth=11 minleaf=2.147286e-35 | 7.549929 (>1) |
| 50 | 112 | 111/111 | own Bernstein leaves=6 depth=5 minleaf=7.424242e-42; plus δ<1 | 0.6428906848 |
| 60 | 134 | 133/133 | own Bernstein leaves=7 depth=6 minleaf=2.499445e-50 | 1.179927 (>1) |
| 80 | 178 | 177/177 | own Bernstein leaves=9 depth=8 minleaf=8.249848e-68 | 3.817226 (>1) |
| 100 | 224 | 223/223 | own Bernstein leaves=7 depth=6 minleaf=9.331460e-85; plus δ<1 | 0.5440192885 |

Endpoint percentages/leaf bounds independently agree digit-for-digit with concurrent report `certificates_all.log` (β=5,10,20,30,40,50,60,80) and report `cert_*.log` (`N_pos=5,10,20 PROVED`). Full-precision endpoints for `δ_upper_geo` and exact witness decimals are in the JSON/log files. The tightest witness margins match report/410 values: e.g. β=50 `q_110` min `−1.49898920e-41`, `q_111=−1.54077216e-41` (refutes report's `110`); β=100 `q_222=−1.10566959e-84`, `q_223=−1.10194392e-84`.

### 4.2 Reproduction of report/071 numerical tables (`logs/audit_tables.log`)

report Table 1 reproduced exactly (all printed digits): β=5,N=10: `r_11=8.2046e-6`, `η=1.0051e-4`, `η_geo/η=1.005516`, `δ=2.171551`, `δ_geo/δ=1.039159`, `δ/η²=2.150e8`; β=10,22: `9.5991e-11`, `2.3516e-9`, `1.003595`, `0.8205719`, `1.024140`, `1.484e17`; β=20,44: `3.4368e-19`, `1.6164e-17`, `1.003116`, `1.900684`, `1.019372`, `7.275e33`; β=50,112: `6.3829e-46`, `7.4422e-44`, `1.002584`, `0.6332027`, `1.015300`, `1.143e86`; β=100,224: `1.4405e-89`, `3.3308e-87`, `1.002457`, `0.5364077`, `1.014190`, `4.835e172`. Sharpness on `χ_k` at β=10,N=22: `χ_23:0.979682`, `χ_24:0.196784`, `χ_25:0.038044`, `χ_28:0.000221` (matches report `0.9797,0.0380,2.2e-4`). Adaptive exact thresholds: β=10, targets `3/64` and `3/(16·128²)` give `N_add=22`, `N_mult(exact δ)=24,29`; β=50 gives `112` and `114,119` (matches report Table 3); at `x_*=0.0027116` exact-δ minimal `N_mult=26` (β=10), `116` (β=50); at `x_*/10`: `27`, `117` (report's table prints `27,116` consistent with its conservative T1′ majorant at β=10 and exact at β=50).

**report T1/T1′ check (`logs/audit_tables.log`):** our Decimal interval evaluation of T1 gives `ε_upper(5,10)=1.68091303e-4`, `(10,22)=3.89630038e-9`, `(20,44)=2.70235179e-17`, vs report printed `1.689838e-4`, `3.916988e-9`, `2.716700e-17` - a uniform `+0.53%` discrepancy (their numbers are larger, so upper-bound validity is not violated, but the printed certificate values are not reproduced; flag for correction). T1′ crude majorants reproduce: `14.2956`, `7.20866`, `23.1236` vs printed `1.43e1,7.21,2.31e1`. **Sharpening theorem:** `ε_N≤η_N` (Theorem 1) gives `1.005063e-4`, `2.351570e-9`, `1.616385e-17` at these points, strictly sharper than both T1 and T1′ crude values; T1 is therefore valid but dominated.

**Lemma B proof/ratio check:** all `η_geo/η` in `{1.002457,…,1.005516}` and `δ_geo/δ` in `{1.014190,…,1.039159}` match report; our independent derivation confirms `q=β/[2(N+2)]` is a valid upper ratio (not just heuristic).

---

## 5. Non-Wilson intermediate laws: exact solvable counterexample family (`PROVED` + `NUMERICAL`)

**Proposition 5.1 (`PROVED`).** For `|ρ|<1`, `q_ρ(θ)=(1+2ρcosθ+ρ²)^{-1}` is a strictly positive normalized central probability density on SU(2) (w.r.t. `dg=(2/π)sin²θdθ`), and
\[
q_\rho=\sum_{n\ge0}(-ρ)^n\chi_n,\qquad a_n=(-ρ)^n\quad(n\ge0).
\]
*Proof.* Use `1/(1+2ρcosθ+ρ²)=(1−ρ²)^{-1}[1+2Σ_{k≥1}(−ρ)^k cos kθ]` (Poisson kernel with `ρ→−ρ`), and `∫χ_n cos kθ dg=1/2` for `k=n≥1`, `=−1/2` for `k=n+2`, `0` otherwise (and `∫χ_0 dg=1`); summing gives `a_0=1`, `a_n=(−ρ)^n`. Normalization follows from the `n=0` coefficient. ∎

`src/nonwilson.py` verifies the series against the closed form to errors `≈ρ^{2N}` (`N=80`: `8.5e-43` at ρ=0.3, `1.8e-8` at ρ=0.8; `≈1.9e-2` at ρ=0.95) and positivity `q_ρ≥1/(1+ρ)²>0`. Consequences:
- **`COUNTEREXAMPLE` to positive-ratio tail majorants for general intermediate laws:** `a_{n+1}/a_n=−ρ<0`; the report/071 ratio bound `r_{n+1}/r_n≤q` (which requires positive coefficients) and Wilson `q≥e^{-β}/c_0` hypotheses fail; `δ_N<1` positivity route is inapplicable although `q_ρ>0`. The universal additive Lemma A remains exact: `η_N=ρ^{N+1}/√(1−ρ²)` (`ρ=0.95,N=100: 1.801e-2`, `N=224: 3.114e-5`; `ρ=0.99,N=224: 0.7387`), with only geometric decay.
- **Mixtures are legitimate intermediate laws:** `q_{β,λ,ρ}=(1−λ)q_W(β)+λq_ρ` is a positive normalized class density with `a_n=(1−λ)(n+1)r_n(β)+λ(−ρ)^n`; eventually alternating, and tail-dominated by `λρ^n` compared with Wilson superexponential decay. Numerical `eta_N(mixture)` (`logs/nonwilson.log`): β=10,λ=0.01,ρ=0.95: `N=22→9.843e-3`, `N=52→2.113e-3`, `N=112→9.733e-5`; β=50: `N=112→9.733e-5`, `N=312→3.412e-9`. At `N=N_pos` the mixture additive norm is `6.235e-3` (β=10, vs Wilson `2.35e-9`) and `6.166e-5` (β=50, vs Wilson `7.44e-44`).
- **Required degree to match Wilson-alone accuracy** (`logs/mixture_schedule.log`, tail estimate `λρ^N`): β=10 `N≈320` (`32.0β`), β=50 `N≈1868` (`37.4β`), β=100 `N≈3814` (`38.1β`) versus `N_pos=22,112,224` (`α_*β≈2.23β`). For fixed tolerance `ε=1e-6`, `N≈202` at all three β (so for β≥100 Wilson positivity dominates, but at β=10 it is `9.2×N_pos`). Hence no schedule `N=α_*β+O(logβ)` is uniform over arbitrary intermediate positive laws; an explicit non-Wilson tail-rate bound (e.g. `|a_n|≤C e^{-c n}` with `c` tied to β/rung, or `λ` super-exponentially small in β) is a **necessary missing hypothesis** for actual-4D ULBL (`OPEN`).

---

## 6. Referee verdict card / errata (`X2`)

| Source claim | Verdict | Independent evidence / correction |
|---|---|---|
| report Lemma A exact `η_N` (Wilson) | **`PROVED` + replicated** | Theorem 1; values/logs match; `f_*=(q−q_N)/η_N` attains exactly (not only limit) |
| report Lemma B geometric majorants | **`PROVED` + replicated** | `logs/audit_tables.log` reproduces ratios and all table entries; `q=β/[2(N+2)]` valid, slightly conservative |
| report `N_pos(10,50,100)=(22,112,224)` strict | **`PROVED` independently** | `logs/cert_beta{10,50,100}.log`; `δ_upper_geo<1`; all lower witnesses certified |
| report `N_pos(5,20,30,40,60,80)` positivity | **`PROVED` independently (open item closed)** | own Bernstein `logs/bern_pos3.log` + `bern_pos2.log`; negative witnesses `cert_beta*.log`; matches report |
| report N_pos(50)=110 (report) | **`COUNTEREXAMPLE` confirmed** | `q_110<−1.498989e-41`, `q_111<−1.540772e-41`; strict 112 |
| earlier working reports T1/T1′ values and sharpness | **T1 valid; printed numbers minor erratum; dominated** | T1 formula valid; decimals `1.680913e-4 vs 1.689838e-4`, `3.896300e-9 vs 3.916988e-9`, `2.702352e-17 vs 2.716700e-17` (+0.53%); Cauchy-Schwarz `ε_N≤η_N` gives sharper `1.005063e-4,2.351570e-9,1.616385e-17`; T1′ only for positive-ratio laws (`q_ρ` counterexample) |
| report T2/T3 perturbation lemmas | **`PROVED` (single-measure scope); volume caveat** | Proofs correct; constant is independent of conditioning σ-algebra, but `ε,δ` are for the chosen density and grow with product volume; Theorem 2 shows product `L²` norm blows up exponentially, so T2/T3 alone do not give volume-uniform actual-Wilson constants |
| report/073/410 adaptive additive vs multiplicative schedules | **`PROVED-CONDITIONAL`/`NUMERICAL` verified** | `logs/audit_tables.log`: exact thresholds `N_add=N_pos` at β=10,50 for targets; `N_mult` exact 24,29,114,119 etc; report `N_mult=27` at β=10 x_* is conservative T1′ not exact (exact 26) |
| report sharpness ratios `χ_23` etc | **`NUMERICAL` replicated** | `0.979682,0.196784,0.038044,0.000221` |
| report parity/`β_fail`/errata | **accepted (`QUOTE`/audited indirectly)** | constants `α_*,a_*,γ,C_even,C_odd` consistent; not re-derived here beyond table checks |
| report `δ_14(5)` erratum / CF majorant | **accepted consistent** | no contradiction; our exact δ values at β=5,N=10 (`2.171551`) match true e^β-weighted definition |
| `volume-uniform additive truncation lemma` (naive `L²`) | **`COUNTEREXAMPLE`** | Theorem 2: product `L²` norm `η_N^{(V)}∼A^{V/2}` exponentially in `V`; bounded product tests grow ≤`Vη_N`; per-site average error `η_N‖φ‖₂` volume-uniform |
| Intermediate non-Wilson `N∼α_*β` schedule | **`COUNTEREXAMPLE` without tail hypothesis** | `q_ρ` and mixtures `(1−λ)q_W+λq_ρ`: required `N≈P(ρ,λ)β` with slope `≈38` for `λ=.01,ρ=.95`; only geometric decay `ρ^N` |
| earlier working reports live certificates | **cross-verified, no conflict** | our independent values/leaf minima match digit-for-digit; report product-box `A,η_N^{(P)}` match our Table 5 |
| report `multiplaquette.log` `8×8 torus tail<=0.000000e+00` | **display erratum** | double underflow formatting of a positive small bound; `0.000000e+00` must not be used as a zero tail; log/print in scientific notation |
| report `table_volume_schedule.csv` `N_add<N_pos` rows | **scope clarification** | valid for additive linear-functional error only; variance/positivity/conditional consumers need `q_N>0` (`N≥N_pos`) separately |
| Actual 4D SU(2) Wilson H2/BL/ULBL/mass gap | **`OPEN`** | no actual-4D theorem claimed; product-box and `q_ρ` are finite/model results |

---

## 7. Files, reproducibility, credits

Commands (all pure Python 3 stdlib; deterministic; run from `the working archive`):
`python3 src/test_speed.py`; `python3 src/certify_npos.py 10 22 200` (~4s), `50 112 240` (~45s), `100 224 260` (~116s), `20 44 180` (~3s); `python3 src/bern_pos.py 20,44 30,66 40,88 50,112 60,134 80,178 100,224` (~30s total); `python3 src/positivity_cert.py 5,10` (~25s); `python3 src/audit_tables.py` (~10s); `python3 src/nonwilson.py`; `python3 src/mixture_schedule.py`.
Files: `REPORT.md`; `src/{iv,core,certify_npos,bern_pos,positivity_cert,audit_tables,nonwilson,mixture_schedule}.py`; logs `logs/{cert_beta5,10,20,30,40,50,60,80,100,bern_pos,bern_pos2,bern_pos3,positivity_5,audit_tables,nonwilson,mixture_schedule}.log` and `logs/cert_beta*.json`, `logs/bern_pos_*.json`, `logs/positivity_cert.json`.

**Credits (internal, read-only):** report (`dp_core`/Lemma T baseline; results reproduced independently), report (parity asymptotics, strict-table errata; independent values agree), report (T1/T2/T3, additive L1 baseline; independently audited), report (CF majorant/δ14 erratum baseline), report (sibling E4 Bernstein certificates; read-only cross-check), report (X1 certificates and independent product-box constants; read-only cross-check), earlier working reports (live logs audited for scope/format only). External survey context via report; no external files or unlicensed material copied (Yi Yu Zenodo 25530047, rStation papers, Shoal, an external public claim YM repo, etc. are cite-only context with no role in any estimate here). No shared files or `the public repository` edits.

**Final labels:** Theorem 1 / Lemma B / Theorem 2 / Proposition 5.1 and all stated finite certificates: `PROVED`; Corollary 2.2 schedule: `PROVED-CONDITIONAL` on `q_N≥0`; asymptotics/parity imported from report: `PROOF SKETCH WITH GAPS` + `NUMERICAL`; non-Wilson mixture schedule numbers: `NUMERICAL`; naive volume-uniform `L²` claim and universal intermediate schedule: `COUNTEREXAMPLE`; actual 4D SU(2) Wilson non-Wilson tail/ULBL/H2/mass gap: `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
