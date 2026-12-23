# report - Adversarial Red-Team X3 (Campaign C06): volume-uniform additive truncation is false at fixed N; sharp L²/Hellinger theorem, certified counterexamples, and adaptive engine

**Slot:** report (Campaign C06, Adversarial/Red-Team 3) · **Wave:** report · **Date:** 2026-12-23
**Pure-stdlib files:** `char_engine.py`, `interval_cert.py`, `stress_scan.py`, `counterexamples.py`; logs `interval_cert.log`, `counterexamples.log`, `stress_scan.log`; tables `table_single_plaquette.csv`, `table_volume_schedule.csv`, `table_hellinger.csv`.
**Labels used strictly:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`. All new results are single-plaquette, independent product-plaquette class-function, or abstract central-law statements. No actual 4D SU(2) Wilson transfer/coarse-law theorem is claimed; ULBL/actual 4D Wilson remains `OPEN`.

---

## 0. Bottom line (verdict ledger)

1. **Exact additive tail norm and its necessity (`PROVED`).** For the normalized single-plaquette Wilson density `q_β = Σ_{n≥0}(n+1)r_n χ_n`, the exact dual norm of `E_q − E_{q_N}` on class `L²` is
   `η_N(β) = (Σ_{n>N}(n+1)² r_n(β)²)^{1/2} = ||q_β − q_{β,N}||_{L²(Haar)}`,
   attained in the limit by `f=(q_β−q_{β,N})/η_N`, and `TV(μ_N,μ) ≤ η_N/2`. The same lemma holds verbatim for every central probability law with `L²` density `q` (no positivity of `q_N` needed). Without the `L²`-density hypothesis it is false: centre mixtures `pδ_I+(1−p)δ_{−I}` (`W_n=0` all `n`, report) have `η_N=∞` for every `N` (`COUNTEREXAMPLE`).
2. **Volume-uniform failure at fixed N (`PROVED`, product-plaquette class).** For `P` independent plaquettes with positive truncations `q_N≥0` (`N≥N_pos`), let `B_N=∫√(q_N q) dg ∈(0,1)`. Then the product measures satisfy the exact Hellinger sandwich
   `1 − B_N^P ≤ TV(μ_N^{⊗P}, μ^{⊗P}) ≤ √(1 − B_N^{2P})`.
   Since `B_N<1` for every finite `N`, `TV → 1` exponentially as `P→∞`. Hence **no fixed finite truncation degree is volume-uniform**: for every `N` and every `ε>0` there is a volume `P` with worst-case additive bounded-observable error `>1−ε` (maximal `1`). This refutes any literal volume-uniform extension of single-plaquette Lemma T at fixed `N`.
3. **Exact volume schedules (`PROVED` finite-β inequalities; asymptotics `PROVED-CONDITIONAL` on uniform Debye).** With `P=6L⁴` (4D torus plaquettes), the sufficient thresholds are `η_N(β) ≤ (1+2ε)^{1/P}−1` (positive measure TV), `η_N(β) ≤ (1+ε)^{1/P}−1` (signed additive functional), or the much weaker `δ_N` version. Asymptotically `N_add(β;P,ε) ∼ √(2β log(P/ε))` when `log(P/ε)≪β` (positivity-free additive regime), and `N_add = α_*β + (1/A)log(P/ε)+O(logβ)` for `log(P/ε)≫β`, with `A=asinh α_*=1.5434046384…`, `1/A=0.6479182290…`, `α_*=2.2334230637…`. Positive-measure schedules must additionally have `q_N≥0`; the safe condition is `N≥N_tail(β):=min{N:δ_N<1}`, not `N≥N_pos`.
4. **Sharp counterexample to positivity/ polynomial-exactness engines (`PROVED` exact rational).** For every `N`, the bounded positive central density `q=1±g_K`, `g_K=sinθ sin(Kθ)`, `K=N+4`, matches Haar (Wilson `β=0`) moments through degree `N` and has global support at `χ_{K−3},χ_{K−1},χ_{K+1}` with exact coefficients `(−1/4, 1/2, −1/4)`, `||g_K||₂²=3/8`; hence `η_N(q)=√(3/8)=0.612372…` for every `N` and the additive error on `f=g_K/√(3/8)` is `±√(3/8)`. Via Lyapunov convexity, `q=2·1_E` (measure-`1/2` set `E` with `∫_Eχ_k dg=0`, `k≤N`) attains the sharp maximal `η_N(q)=1` inside `0≤q≤2`. Thus polynomial exactness + positivity + `L∞≤2` does not control tails; an independent high-degree `L²`/analytic majorant is required.
5. **Positivity is not upward closed (`PROVED` directed-rounding intervals).** At `β=2`: `q_1(π)<0`, `q_2(x)>0` for all `x∈[−1,1]` (quadratic vertex min `0.1312102288042475345532659695…`), `q_3(π)<0`, and `δ_4∈[0.52216034,0.52216035]<1 ⇒ q_4>0` globally. So `N_pos(2)=2` is positive but `N=3` is negative and `N=4` positive again; same certified `q_2>0, q_3(π)<0` at `β=2.25`. Consistent with report (`β=40`, `q_88>0>q_89`), now at minimal crossover couplings; adaptive schedules using `N_pos` or `N_pos+1` are unsound.
6. **Crossover/tuned product stress (`COUNTEREXAMPLE`/`NUMERICAL`).** At `β=1.5, N=N_pos=2`, `H²=1−B=7.09566e−4`, `P_half=976.5`; for `L=4` (`P=1536`), `0.6639 ≤ TV ≤ 0.9418`. At `β=2, N=2`, `H²=3.99294e−3`, `P_half=173.2` (`L=2, P=96`: `TV∈[0.319,0.732]`; `L=4`: `TV≥0.99786`). At `β=2, N=4` (the report `nmax=4` ceiling regime), `L=8` has `TV∈[0.2703,0.6838]`, far above `1.22e−4`. Exact `B` quadrature values are `NUMERICAL`; the sandwich inequalities are `PROVED`.
7. **Adaptive engine improvement (`PROVED` bounds, `NUMERICAL` table).** Replacing the pointwise relative tail `δ_N` by the exact `L²` additive norm `η_N` saves O(β) modes: at `β=10,L=8,P=24576,ε=1e−6`, interval-certified `N_eta=25` versus `N_delta=35` (`N_pos=22`); at `β=100,L=8`, `N_eta=74` versus `N_delta=239` (`N_pos=224`). If positivity is not needed (additive functionals), `N_add(10,1e−6)=18<22` and `N_add(100,1e−6)=59≪224`. `δ_N/η_N` grows `≈e^{2β}β^{−1}N`, explaining the separation.

---

## 1. Definitions and exact identities

Normalized SU(2) class angle `θ∈[0,π]`, `dg=(2/π)sin²θ dθ`. Characters `χ_n(θ)=sin((n+1)θ)/sinθ=U_n(cosθ)` satisfy `∫χ_mχ_n dg=δ_mn`. Wilson weight:
`q_β(θ)=e^{β cosθ}/c_0=Σ_{n≥0}(n+1)r_n(β)χ_n(θ)`,
`c_0=2I_1(β)/β`, `r_n=I_{n+1}(β)/I_1(β)>0`, `∫q_β dg=1`.
Truncated signed functional `E_{q_N}[f]=∫f q_{β,N}dg`, `q_{β,N}=Σ_{n≤N}(n+1)r_nχ_n`.
`η_N(β):=(Σ_{n>N}(n+1)²r_n²)^{1/2}`, `δ_N(β):=e^β Σ_{n>N}(n+1)² c_n = e^β c_0 Σ_{n>N}(n+1)²r_n` (relative tail bound of report/Lemma 2.1).
`N_pos(β)` = minimal `N≥1` with `q_{β,N}≥0`; `N_tail(β)` = minimal `N` with `δ_N(β)<1`. Since `δ_N` is strictly decreasing in `N` and `δ_N<1 ⇒ q_N>0` pointwise (`|q−q_N|≤δ_N q`), every `N≥N_tail` is positive, while `N_pos≤N≤N_tail` need not be (certified `β=2` example).

---

## 2. Additive truncation lemma and intermediate laws

**Lemma A (`PROVED`, sharp additive dual norm).** For every class function `f=Σ_{n≥0}f_nχ_n∈L²(SU(2),dg)` and every `N≥0`,
`E_q[f] − E_{q_N}[f] = Σ_{n>N}(n+1)r_n f_n`, hence
`|E_q[f] − E_{q_N}[f]| ≤ η_N ||f||₂`, with `η_N=||q−q_N||₂`. The constant is the exact operator norm: testing `f=(q−q_N)/η_N` gives `∫f(q−q_N)dg=η_N`. Also `TV(μ_N,μ)=½||q−q_N||_1 ≤ ½||q−q_N||_2=η_N/2`.
*Proof.* Orthonormality of `χ_n`; Cauchy-Schwarz; `||·||_1≤||·||_2` on a probability space. Positivity of `q_N` is never used. ∎

**Lemma A′ (`PROVED`, abstract intermediate laws).** Let `μ` be any central probability law on SU(2) with `L²` density `q` w.r.t. Haar; set `a_n=∫χ_n dμ`, `η_N(μ)=(Σ_{n>N}a_n²)^{1/2}`. Then the same bound holds on class `L²`, and `η_N(μ)→0` as `N→∞` by Parseval. If `q∈[0,M]`, `η_N(μ)²≤||q||₂²−1≤M−1`.
*Sharpness within `0≤q≤2`.* For every `N`, by Lyapunov's convexity theorem applied to the atomless vector measure `(1,χ_1,…,χ_N)`, there is a measurable `E` with `|E|=1/2` and `∫_Eχ_k dg=0` (`1≤k≤N`). Then `q=2·1_E` is a probability density, matches Haar through degree `N`, and `||q−1||₂=1`, so `η_N(q)=1`. This is the sharp maximum on `0≤q≤2`.

**Counterexample C3 (`PROVED` singular intermediate law).** `μ_p=pδ_I+(1−p)δ_{−I}` (`0<p<1`) satisfies all Bessel-rigidity invariants `W_n=0` (report) and has moments `m_n=(n+1)` for even `n`, `m_n=(2p−1)(n+1)` for odd `n`. Hence `Σ_n m_n²` diverges and `η_N(μ_p)=∞` for every finite `N` and every `p` (including `p=1/2`, where odd moments vanish). Thus any universal intermediate-law additive truncation theorem requires the `L²`-density/tail hypothesis.

---

## 3. Product-plaquette theorem: volume-uniform failure and sharp schedules

Let `μ_N=q_N dg`, `μ=q dg` on SU(2); let `P≥1` and tensor products on `(SU(2))^P`. Write `TV_P=TV(μ_N^{⊗P},μ^{⊗P})`.

**Theorem 1 (`PROVED`).**
(a) *Signed additive functional.* For bounded `f` with `||f||∞≤1`,
`|∫f dμ_N^{⊗P}−∫f dμ^{⊗P}| ≤ (1+η_N)^P−1`.
(b) *Positive-measure Hellinger sandwich.* If `q_N≥0`, define `B_N:=∫√(q_N q)dg∈(0,1]`. Then `B_N<1` unless `q_N=q` a.e. (for Wilson finite `N`, `r_{N+1}>0` so `B_N<1`), and
`1−B_N^P ≤ TV_P ≤ √(1−B_N^{2P})`.
In particular `TV_P→1` as `P→∞` for every fixed finite `N`; there is no fixed-`N` volume-uniform positive truncation.
(c) *Rigorous sufficient bounds.* If `(1+η_N)^P−1≤ε`, then the signed additive error in (a) is `≤ε`; if `½[(1+η_N)^P−1]≤ε` (equivalently `η_N≤(1+2ε)^{1/P}−1`), then `TV_P≤ε` when `q_N≥0`; the same with `δ_N` replacing `η_N` when `|q_N/q−1|≤δ_N`. Also `H²=1−B_N≤TV_1≤η_N/2`.
*Proof.* (a) With `h=|q_N−q|`, `|∏q_N−∏q|≤∏(q+h)−∏q`; integrate and use `∫h dg=||q_N−q||_1≤η_N` to get `(1+η_N)^P−1`. (b) Let `p_N=q_N/q`, `dμ=q dg`; `B_N=E_μ√p_N`, `H²=½E_μ(√p_N−1)²=1−B_N`. Standard inequalities `H²≤TV≤√(1−B_N²)` follow from `√p+√q≥|√p−√q|` and Cauchy-Schwarz. Product affinity factorizes: `B(μ_N^{⊗P},μ^{⊗P})=B_N^P`; apply the inequality at `P`. (c) follows from (a), the pointwise product bound, and the definitions. ∎

**Remark 1 (why relative `δ_N` is not the right additive constant).** `δ_N` controls `sup_θ|q_N/q−1|`; it is larger than `η_N` by `≈e^β c_0·N` (`=e^{2β}β^{−3/2}N`), so for additive bounded-observable errors at fixed `P` the `η_N` threshold needs O(β) fewer modes (`table_volume_schedule.csv`).

**Corollary 1 (`PROOF SKETCH WITH GAPS` for the O(logβ) refinement; leading bounds `PROVED-CONDITIONAL` on report Debye constants).** For Wilson coefficients with `α=N/β` in a compact subset of `(0,∞)`, the two-sided Debye bound of report Lemma 1 and the ratio bound `r_{n+1}/r_n≤β/[2(n+2)]` (report Lemma B) give
`log η_N(β)=β(g(α)−1)+O(logβ)`, `g(α)=√(1+α²)−α asinhα`, `g'(α)=−asinhα`.
Setting `η_N≈2ε/P` (positive measure; `ε/P` signed) yields, for `L=log(P/ε)`:
- `L≪β`: `g(α)=1−L/β+O(logβ/β)`; since `1−g(α)=α²/2+O(α⁴)`, `N_add∼√(2βL)`.
- `L≫β`: `1−g(α)=L/β+O(logβ/β)`, so `α≈α_*+(L−2β)/(Aβ)` and `N_add=α_*β+L/A+O(logβ)` with `A=asinhα_*=1.5434046384…`, `1/A=0.6479182290…`, `α_*=2.2334230637…`, and `α_*−2/A=0.9375866057…`.
Positive density truncation additionally requires `N≥N_pos` (or safely `N≥N_tail`); note `log η_{N_pos}≈−2β`, so `N_pos` already meets the additive target exactly while `L≲2β`, and beyond that `N_add` costs only the excess `(L−2β)/A`.

---

## 4. Exact counterexamples to neighboring assumptions

**(C1) Polynomial exactness + positivity + `L∞≤2` do not bound tails (`PROVED`, exact Fractions).**
For `K≥4` let `g_K(θ)=sinθ sin(Kθ)=sin²θ U_{K−1}(cosθ)`. Product-to-sum gives exact character coefficients
`g_K = −¼χ_{K−3} + ½χ_{K−1} − ¼χ_{K+1}` (zero constant coefficient; verified exactly in `counterexamples.py` for `K=10` with `{7:−1/4, 9:1/2, 11:−1/4}`).
So `||g_K||₂²=1/16+1/4+1/16=3/8`; `|g_K|≤1`; `q_±=1±g_K∈[0,2]` are probability densities, orthogonal to `χ_0,…,χ_{K−4}`, and non-Wilson. Given any `N`, choose `K=N+4`: q_± match Haar (Wilson `β=0`) moments through `N`, while `q_{±,N}=1` and `η_N(q_±)=√(3/8)=0.612372435696…` for all `N`; test `f=g_K/√(3/8)` attains error `√(3/8)`. The strictly positive version `1±g_K/2∈[1/2,3/2]` has `η_N=√(3/32)=0.306186217848…`. Lyapunov gives the sharp constant `η_N=1` as in Lemma A′.
*Consequence:* checking polynomial exactness/coefficient matching through degree `N` cannot certify any tail bound for an intermediate non-Wilson law; a separate high-degree `L²` or analytic tail hypothesis is required.

**(C2) Exact moment matching of singular central laws (`PROVED`, Fractions).** `μ=½(δ_{θ=π/3}+δ_{θ=2π/3})` and `ν=δ_{θ=π/2}` (central laws on conjugacy classes, `x=cosθ=±1/2` vs `0`) satisfy `∫χ_0=1`, `∫χ_1=0` for both (`χ_1=2x`), but `∫χ_2=0` for `μ` versus `−1` for `ν` (`χ_2=4x²−1`). Finite low-degree moments do not identify a central law.

**(C3) Non-monotone positivity (`PROVED` certified intervals; `COUNTEREXAMPLE` to `N≥N_pos⇒q_N≥0`).**
`interval_cert.py` uses directed `Decimal` rounding (`ROUND_FLOOR/ROUND_CEILING`) with positive-series Bessel enclosures and a geometric tail. Certified:
- `β=2`: `q_1(π)∈[−0.73251,−0.73250]<0`; `q_2(x)=1+4r_1x+12r_2x²−3r_2` has global minimum `≥0.1312102288>0` (vertex `x*=r_1/(6r_2)≈0.53974∈[−1,1]`; interval enclosure width `<10^-100`); `q_3(π)∈[−0.039076,−0.039075]<0`; `δ_4∈[0.5221603406331837,0.5221603406331838]<1 ⇒ q_4>0` everywhere. Thus `N_pos(2)=2`, `q_2>0`, `q_3<0`, `q_4>0`.
- `β=2.25`: `q_2(0.0558489574…)>0`, `q_3(π)<0`, `δ_5∈[0.265375,0.265376]<1`; again `N_pos=2` with `q_3<0`.
This supplements report's `β=40` (`q_88>0>q_89`) and shows the failure of upward closure already at crossover. Safe rule: use `N≥N_tail` or an explicit positivity check of every scheduled degree.

**(C4) Product-volume singularity (`PROVED` theorem; `NUMERICAL` affinity values).**
`table_hellinger.csv` (Simpson `M=2000,4000,8000`; `H²` stable to `<1e−13` relative where resolved):
| `β,N` | `H²=1−B` | `B` | `P_half≈ln2/(1−B)` | product TV lower/upper where notable |
|---|---:|---:|---:|---|
| 1.5, 2 (`N_pos`) | `7.09566e−4` | `0.9992904341` | `976.5` | `L=4 (P=1536)`: `[0.6639,0.9418]`; `L=8`: `[0.99999997,1]` |
| 2.0, 2 (`N_pos`) | `3.99294e−3` | `0.9960070572` | `173.2` | `L=2`: `[0.3189,0.7322]`; `L=4`: `[0.99786,0.999998]` |
| 2.0, 4 | `1.28226e−5` | `0.9999871774` | `54056` | `L=8`: `[0.2703,0.6838]` |
| 2.25, 2 (`N_pos`) | `8.44502e−3` | `0.9915549831` | `81.7` | `L=2`: `[0.5570,0.8965]` |
| 2.25, 4 | `4.40607e−5` | `0.9999559393` | `15731` | `L=8`: `[0.6614,0.9409]` |
| 5.0, 11 | `9.89655e−9` | `0.9999999901` | `7.00e7` | `L=8`: `[2.43e−4,0.0221]` |
| 10.0, 22 (`N_pos`) | `6.777e−13` | `0.99999999999932` | `1.02e12` | `L=8`: `[1.67e−8,1.83e−4]` |
| 10.0, 23 | `2.89e−14` | `0.999999999999971` | `2.40e13` | `L=8`: `[7.1e−10,3.8e−5]` |
All `H²≤η_N/2` checks pass (`H²/η_N≤0.048`), consistent with `PROVED` inequality. At `β=1.5-2.25` with positivity-minimal `N_pos=2`, product truncation is useless at moderate volume; at `β=10` `N_pos` is already excellent because `η_{N_pos}≈e^{−2β}`.

---

## 5. Stress-scan tables (`stress_scan.py`, pure stdlib)

**Single plaquette (`table_single_plaquette.csv`).** Selected rows (`η` values NUMERICAL; `β=10` interval certified):
| `β` | `N_pos` | `N_tail` | `offset` | `η_{N_pos}` | `η_{N_tail}` | `N_add(1e−3)` | `N_add(1e−6)` | `N_add(1e−9)` | `N_add(1e−12)` |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1.5 | 2 | 3 | 1 | `6.1085e−2` | `1.1178e−2` | 5 | 8 | 10 | 13 |
| 2.0 | 2 | 4 | 2 | `1.3140e−1` | `6.1180e−3` | 5 | 9 | 12 | 14 |
| 2.25 | 2 | 5 | 3 | `1.7714e−1` | `1.8725e−3` | 6 | 9 | 12 | 15 |
| 5.0 | 10 | 11 | 1 | `1.0051e−4` | `2.0203e−5` | 9 | 13 | 17 | 20 |
| 10.0 | 22 | 22 | 0 | `2.3516e−9` | `2.3516e−9` | 13 | 18 | 23 | 27 |
| 20.0 | 44 | 45 | 1 | `1.6164e−17` | `3.3674e−18` | 19 | 26 | 32 | 37 |
| 50.0 | 112 | 112 | 0 | `7.4422e−44` | `7.4422e−44` | 31 | 42 | 50 | 57 |
| 100.0 | 224 | 224 | 0 | `3.3308e−87` | `3.3308e−87` | 46 | 59 | 71 | 81 |
`N_add` solves `η_N≤ε` (positivity-free). At large `β`, `N_add` is `≈√(2β log(1/ε))`, far below `N_pos=α_*β+O(logβ)`.

**Volume schedule (`table_volume_schedule.csv`, `P=6L⁴`, `ε=10⁻⁶`; all `NUMERICAL` values computed from exact finite sums):**
| `β` | `L=2` `N_eta/N_delta` | `L=8` `N_eta/N_delta` | `L=32` `N_eta/N_delta` | `N_pos` |
|---:|---|---|---|---:|
| 1.5 | 9 / 11 | 11 / 13 | 13 / 15 | 2 |
| 2.0 | 10 / 12 | 13 / 15 | 15 / 17 | 2 |
| 5.0 | 15 / 21 | 18 / 23 | 21 / 25 | 10 |
| 10.0 | 21 / 33 | 25 / 35 | 28 / 38 | 22 |
| 50.0 | 46 / 123 | 53 / 127 | 58 / 130 | 112 |
| 100.0 | 66 / 235 | 74 / 239 | 82 / 242 | 224 |
At `β=10,L=8,ε=10⁻⁶`, `interval_cert.py` certifies `η_24∈[9.10540390e−11,9.10540391e−11] > ln(1+2e−6)/24576∈[8.13801269e−11,8.13801270e−11]`, while `η_25∈[1.69448392e−11,1.69448393e−11] < target`; hence the rigorous positive-measure threshold is `N_eta=25` (same as table). `N_delta=35`.

---

## 6. Interval-certified engine and reproductions

`interval_cert.py` implements a directed-rounding `Decimal` interval class (110-digit context, explicit `ROUND_FLOOR/ROUND_CEILING` on every operation), Bessel `I_n` via positive power series with geometric tail, `r_n=I_{n+1}/I_1`, geometric tail majorants for `η_N` and `δ_N`, exact `q_N(π)=Σ(−1)^n(n+1)²r_n`, and the exact quadratic vertex formula for `q_2`. Certified output (`interval_cert.log`):
- `β=2`: `q_1(π)<0`, `min q_2≥0.1312102288>0` (interval width `<10^-100`), `q_3(π)<0`, `δ_4∈[0.5221603406331837,0.5221603406331838]<1 ⇒ q_4>0`.
- `β=2.25`: `q_1(π)<0`, `min q_2≥0.0558489574>0`, `q_3(π)<0`, `δ_5∈[0.26537536689874777,0.26537536689874780]<1`.
- `β=10`: `η_22, η_23, η_24, η_25` enclosures; `η_24>target`, `η_25<target` for `(P,ε)=(24576,10⁻⁶)`.
`PASS_CHECKS True`.

`counterexamples.py` verifies C1-C3 in exact `Fraction` arithmetic (`PASS_CHECKS True`); `stress_scan.py` regenerates all CSV tables and logs. Commands: `python3 interval_cert.py`, `python3 counterexamples.py`, `python3 stress_scan.py all` (each pure stdlib, deterministic, <2 min).

---

## 7. Inherited-constant audit and comparison with competing openings

- **No erratum found** in report Lemma A/B, the certified `N_pos(10,50,100)=(22,112,224)`, or report's `β_fail`/`N_pos` tables; our interval values reproduce `δ_4(2)`, `η_N(10)` and the sign patterns. report's `β=2.25` offset `N_tail−N_pos=3` is confirmed (`N_tail=5`, `N_pos=2`); we add the certified low-β non-monotonicity example `β=2` (`q_2>0>q_3<q_4`). Any report treating `N_pos` as the minimal degree for all larger truncations must be repaired to `N≥N_tail` or an explicit positivity check.
- **Competing single-plaquette openings.**
  *Positivity `N_pos`*: needed for Dirichlet forms/ratios, but not for additive functionals; non-monotone; `N_pos≈α_*β+γlogβ+C_parity` (`PROVED-CONDITIONAL` second order, report).
  *Relative tail `δ_N`*: gives uniform positivity for `N≥N_tail`, but for additive errors is looser by `≈e^{2β}β^{−1}N` and costs O(β) extra modes.
  *Additive `L²` norm `η_N`*: exact operator norm of Lemma A; controls bounded additive errors/`TV` via product L¹ bound without positivity; yields `√(2βL)` or `α_*β+(L−2β)/A` schedules.
  *Hellinger affinity `B_N`*: exact product-measure TV sandwich and exact singularity rate; sharper than `η_N` for typical spread perturbations (`√(Pη)` vs `Pη`), but needs `q_N≥0`; computable by one 1D integral.
  *Multiplicative `(1±δ_N)`*: dead for resolving `O(1/n)` unless adaptive `N`; our volume theorem adds the independent volume obstruction at fixed `N`.
- **Scope warning.** The product-plaquette theorem is an independent-class-angle product model; on a coupled 4D lattice shared links correlate plaquettes. The pointwise relative bound still gives `(1−δ_N)^P≤Z_N/Z≤(1+δ_N)^P` for any graph with `P` plaquettes, but the Hellinger product factorization and the exact product TV lower bounds do not directly apply to the coupled lattice. No actual 4D Wilson transfer/trace/UR result is claimed.

---

## 8. Consumer bridges (C02 / C05 / C09)

- **C02 fixed-box trace/crossover.** Fixed `nmax=4` at `β=2` is already non-volume-uniform in the product class: `β=2,N=4,L=8` has product `TV∈[0.270,0.684]`, consistent with earlier working reports's `nmax=4` truncation ceiling (`X_26^up=0.1188≫1.22e−4`). Positive-measure product `TV≤10⁻⁶` needs `N_eta=12` at `L=4` (`P=1536`) and `N_eta=13` at `L=8` (`P=24576`); `δ_N` needs 14-15. At `β=10`, `N_eta(L=8,1e−6)=25` certified, `N_delta=35`.
- **C05 zero-free/tuned-box.** Use `η_N` for additive excess bounds and `N≥N_tail` (or certified positivity) before any ratio/Dirichlet-form step; `N_pos` is not an upward threshold (`β=2,2.25` certified). For `L<2β` additive budgets need only `√(2β log(P/ε))` modes if negativity of `q_N` is harmless; positivity forces at least `N_pos≈α_*β`.
- **C09 series/polynomial certification.** Coefficient/polynomial exactness through degree `N` is unsound for tails (C1: `η_N=√(3/8)` at arbitrary `N`; sharp `η_N=1` via Lyapunov), and singular intermediate laws have `η_N=∞` (C3). The engine should output `η_N`, `δ_N`, `N_tail`, `N_pos`, and Hellinger `B_N`/`H²` intervals together, not a single "N is enough" certificate.

---

## 9. Credits and external context

Internal read-only inputs: `research/CHAR_RG_PROOF.md` (§5.1-5.2), report (`REPORT.md`, Lemma A/B, certified thresholds), report (`REPORT.md`, Debye/positivity/tail audit), report (`W38_OPENING_LEDGER.md` Opening 8/report), report/360, report/039/043/044/045. Standard external mathematics used: Lyapunov convexity theorem (textbook measure theory; no files copied). External survey context only from report (no 4D Wilson input; unlicensed repos cite-only). No external files or code copied; all code here is original pure-stdlib.

**Final labels:** volume-uniform failure/Hellinger sandwich/additive Lemma A/abstract criterion/C1/C3/non-monotonicity/product-TV inequalities = `PROVED`; finite-β schedules/tables = `PROVED` from exact bounds plus `NUMERICAL` values; asymptotic `N_add` regimes = `PROVED-CONDITIONAL` on uniform Debye expansion (`PROOF SKETCH WITH GAPS` for the `O(logβ)` remainder); Hellinger `B_N` quadrature and crossover TV brackets = `NUMERICAL` (inequalities `PROVED`); actual 4D SU(2) Wilson coarse-law/volume-uniform truncation = `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
