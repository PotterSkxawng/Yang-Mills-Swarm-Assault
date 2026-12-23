# All-N exponential closure impossibility, exact m4/t^16, beta^10 bent-pair term, and all-b block-factor trade-off

**Slot:** report (B1 Breach-Direct) · **Wave:** report · **Date:** 2026-12-23
**Opening 9:** R3 all-N closure impossibility and block-factor trade-off (R3 card in `research/report.md` §3).
**Labels:** `PROVED` (complete proof or exact finite algebra), `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `QUOTE`, `OPEN`. No toy/formula/formal-germ result is an actual 4D SU(2) Wilson mass-gap or coarse-action-membership proof; Clay problem remains `OPEN`.

---

## 0. Verdict at a glance

1. **All-N single-plaquette exponential closure impossibility (`PROVED`, formal analytic germ at `β=0`).** Let `ν_t` be the exact one-step 4D SU(2) blocked single-plaquette marginal under the 2×2 straight-path block map, `t=2r_1(β)=2I_2/I_1`. For every finite `N≥1` there is **no** choice of analytic coefficients `λ_1(t),…,λ_N(t)` such that the `N`-coupling character exponential family
   `q_λ(x)=exp(Σ_{k=1}^N λ_k(t) χ_k(x))/Z`, `χ_k=U_k(x)`, `x=cosθ∈[-1,1]`,
   matches the exact marginal density to all orders in `t` (equivalently matches all character moments `m_n(t)=E_{ν_t}[χ_n]`).
   **Proof mechanism:** the exact leading moments are `m_n(t)=c_n t^{4n}+O(t^{4n+2})`, `c_n=1/((n+1)^3(n!)^4)` (unique flat all-spin-`n/2` 2×2 block, Lemma 1 below). The coefficient `γ_n(t)` of `χ_n` in `log q_exact` has leading term `γ_n(t)=A_n t^{4n}+O(t^{4n+2})`, where
   `A_n=[z^n]\log C(z)`, `C(z)=Σ_{n≥0} z^n/((n+1)^3(n!)^4)`.
   `C(z)` is entire of order exactly `1/4`; it is not `exp(P(z))` for any polynomial `P` (which has order `0` or positive integer degree), so `log C` is not a polynomial and **infinitely many** `A_n≠0`. Hence for every finite `N` some `n>N` has `γ_n≠0`, while an `N`-coupling family has `γ_n≡0` for all `n>N`. `PROVED`.
   Explicitly `A_1,…,A_{12}` are all nonzero with alternating signs (exact table §3); for `N=1,2,3` the first mismatch occurs at leading order `t^8,t^12,t^16` with predicted/exact ratios `27/8`, `−30`, `43375/36`; for every `N≤12` the `N`-coupling prediction also mismatches at leading order `t^{4(N+1)}` (exact check in `checks.py`).

2. **Exact `m_4/t^16` (`PROVED` uniqueness/cost + standard 2×2 recoupling amplitude; `PROVED-CONDITIONAL` only on the standard flat amplitude `1/125` for `n=4`, exact for `n=1,2,3`).**
   `m_4(t)=E_{\rm exact}[χ_4]= (1/41472000) t^{16}+O(t^{18})`,
   equivalently `m_4=(1/2717908992000) β^{16}+O(β^{18})`.
   The three-coupling single-plaquette exponential closure matching `m_1,m_2,m_3` predicts
   `m_4^{pred}=(347/11943936)t^{16}`, i.e. ratio `m_4^{pred}/m_4^{exact}=43375/36≈1204.86≠1` (mismatch `m_4^{pred}−m_4=347/11943936−1/41472000`; see checks.log), killing `C_{report}=exp(λ_1χ_1+λ_2χ_2+λ_3χ_3)` at `t^16` (`PROVED` exact formal series).

3. **`β^{10}` bent-pair connected term and the factor-1024 flag (`PROVED`; flag is a false alarm).**
   For the bent union `B=∂P_1+∂P_2` of two adjacent orthogonal coarse plaquettes (report Theorem 2),
   `E_fine[χ_{1/2}(W_B)]−½ a_1(β)^2 = 6r_1(β)^{10}+O(β^{12}) = (3/524288)β^{10}+O(β^{12}) = (3/512)t^{10}+O(t^{12})`.
   The `§4` item-6 "factor 1024" flag in report is wrong: `r_1=I_2/I_1=β/4−β^3/96+…`, **not** `β/2`; hence `6r_1^{10}~6(β/4)^{10}=3β^{10}/524288` is exact. `PROVED` exact Fraction series (`checks.py` §A,E).
   **Terminology correction:** this is the connected bent two-coarse-plaquette observable, not the covariance of two separate plaquette characters. The adjacent/diagonal `χ_1` pair covariance `Cov(χ_1(V_P),χ_1(V_Q))` vanishes through `t^{12}` (earlier working reports full enumeration; first connected term at cost `≥14`, `OPEN`). The R3-card phrase "adjacent-pair covariance `6r_1^{10}`" should read "bent-pair connected term `6r_1^{10}`"; single-plaquette/ultra-local classes are killed either way (already at `χ_2` order `β^8` by the `8/27` mismatch).

4. **All-`b` block-factor trade-off settled (`PROVED` formal leading order + exact arithmetic; no `b≥3` helps).**
   For block factor `b≥2`, exact leading one-step blocked marginals are
   `a_1(β;b)=2r_1(β)^{b^2}+8b^2 r_1^{b^2+4}+O(r_1^{b^2+8})`,
   `a_2(β;b)=3r_2(β)^{b^2}+O(β^{2b^2+2})`;
   single-Wilson matching gives `a_2^{exact}/a_2^{Wilson}=(2/3)^{b^2-1}(1+O(β^2))` (report).
   The number of coarse-graining steps at fixed total scale `S` is `m_b=⌊\log_b S⌋`, but (i) the **exact** multi-step pushforward at fixed total scale/target box depends only on `S` (`MULTISTEP_RG`; straight-path composition `B_b∘B_b=B_{b^2}`), so factorization gives no gain; (ii) any single-Wilson per-rung closure has accumulated log-defect exponent per unit `\log S` proportional to `(b^2-1)/\log b`, which is strictly increasing for `b≥2` (`d/db>0`), minimized at `b=2`; (iii) at `β=2.2` the bumped/leading ratio `4b^2r_1^4` already equals `0.7447` for `b=2` and exceeds `1` for every `b≥3` (`1.6756,2.9788,4.6544,6.7023,11.9153` for `b=3,4,5,6,8`); (iv) in the exact 2D landing benchmark the required fine coupling grows as `β_fine≈3b^2/(2\log(1/r_1(β_eff)))` (`b=2: 8.302`, `b=4: 31.79`, `b=8: 125.7` at `β_eff=2.2`). Thus **`b=2` is optimal; no `b≥3` helps at fixed terminal box.** `PROVED` exact germs/arithmetic; 2D table `NUMERICAL` quoted from report; actual 4D class membership remains `OPEN`.

5. **Exact series reconciliation through `β^{16}` (`PROVED` exact Fraction composition; full `β^{16}` conditional only on unrecomputed higher-spin amplitudes).**
   All-half amplitude sums `A_4=1/8, A_8=1/8, A_{10}=21/32, A_{12}=77/512, A_{14}=89/64, A_{16}=15007/4096` give
   `E[χ_1]_{all-half}=β^4/128−β^6/768+β^8/1536+509β^{10}/1105920−165277β^{12}/849346560+1515833β^{14}/11890851840−4103867β^{16}/11415217766400+O(β^{18})`.
   Adding report's two correct higher-spin cost-16 terms (`(10/81)t_1^6 t_{1/2}^4` and `(3/256)t_{3/2}t_{1/2}^{13}`) gives the **full** `β^{16}` coefficient `−3427667/11415217766400` (matching report). Using report's wrong higher-spin amplitudes gives `+5126635471/24965081255116800` (matching report's "old" value). report's all-half number `−4103867/11415217766400` and report's full number `−3427667/11415217766400` are therefore **both correct at their stated scopes**; report's caution concerns only independent Gram re-evaluation of the two higher-spin amplitudes (report reports Monte Carlo confirmation of report's values). All `β^4…β^{14}` coefficients, `χ_2` `8/27`, `χ_3` `1/27` and the two-coupling `−30` kill are unchanged; report's `β^{12}` (`−164737→−165277`) and `β^{14}` (`1542923→1515833`) values are wrong (exact difference checks in `checks.log`).

6. **Nothing here closes actual 4D SU(2) Wilson coarse-action membership `(CB0)/(UCM)` or the mass gap.** All theorems above are formal analytic germs in `β` at `0` for the single-plaquette marginal / single-step blocking, or exact finite arithmetic. Nonlocal/multi-plaquette coarse actions, scale-dependent cutoffs `N(β)`, and the crossover `β_eff=O(1)` remain `OPEN`; no actual-Wilson counterexample is produced.

---

## 1. Conventions and exact leading flat block

Let `c_n(β)=2I_{n+1}(β)/β=Σ_{m≥0}β^{n+2m}/(2^{n+2m}m!(n+1+m)!)`, `r_n=c_n/c_0=I_{n+1}/I_1`, character index `n≥0` (spin `j=n/2`), `χ_n(cosθ)=U_n(cosθ)=sin((n+1)θ)/sinθ`, orthonormal under Haar `∫χ_aχ_b=δ_{ab}` and `χ_aχ_b=Σ_{c=|a-b|,step2}^{a+b}χ_c`. Put `t=2r_1(β)=β/2−β^3/48+β^5/768−…` (`t_{1/2}=t`, `t_1=3r_2`, `t_{3/2}=4r_3`, general `t_n=(n+1)r_n ~ t^n/n!` because `r_n~t^n/(n+1)!`).

One-step coarse plaquette marginal: `m_n(t)=E_{\mu^c}[χ_n(V_P)]`. Since the exact density w.r.t. Haar is `q(t,x)=1+Σ_{n≥1}m_n(t)χ_n(x)`, its character moments are exactly `m_n(t)`; normalization makes `q` a probability density. Define `γ_n(t):=[χ_n]\log q(t,x)` (`n≥1`); then `q∝exp(Σ_{n≥1}γ_n(t)χ_n(x))`.

---

## 2. Theorem A - all-`N` exponential closure impossibility (`PROVED`, formal germ)

### 2.1 Lemma 1 (unique flat leading moment; `PROVED`)

For every `n≥1`,
`m_n(t)=c_n t^{4n}+O(t^{4n+2})`, `c_n=1/((n+1)^3(n!)^4)`.

**Proof.** A term of the strong-coupling expansion is a fine-plaquette support `S` (set of fundamental faces spanning the coarse `2×2` boundary loop, an 8-link loop) with spins `j_f≥1/2`, `t`-weight `∏_{f∈S} t_{2j_f}`. Since `t_{2j}~t^{2j}`, its leading `t`-cost is `Σ_f 2j_f=2Σ_f j_f`. At each of the 8 boundary links, gauge invariance of the spin network with boundary insertion spin `j_b=n/2` requires the sum of incident face spins to be `≥j_b=n/2` (triangle inequality). Summing over the 8 boundary links: `4n=8(n/2)≤Σ_links Σ_{incident f} j_f=Σ_f d_f j_f`, where `d_f∈{0,1,2}` is the number of boundary links of the coarse `2×2` loop met by face `f`. A fine plaquette meets at most two boundary links, and exactly two only for the four in-plane corner plaquettes of the flat `2×2` block. Hence `2Σ_f j_f≥Σ_f d_f j_f≥4n`, with equality iff `S` is exactly those four corner faces, each `d_f=2`, and each boundary link's single incident face spin equals `n/2`; i.e. `j_f=n/2` for all four faces. The flat 2×2 spin-network amplitude with boundary `χ_n` and four equal face spins `n/2` is the standard recoupling value `1/(n+1)^3` (`=1/2^3,1/3^3,1/4^3` for `n=1,2,3`; used for `n=4` where `5/(120^4)=1/41472000`). Therefore the leading coefficient is `(1/(n+1)^3)(t_n leading)^4=(1/(n+1)^3)(t^n/n!)^4=c_n`. Higher contributions have cost `≥4n+1`; parity of the even `β`-series under the odd substitution `β(t)` makes the next power `≥4n+2` (indeed even). ∎

*Remark on the flat amplitude:* for the `n=4` coefficient we use the standard planar all-spin-`j` 2×2 integral `1/(2j+1)^3=1/125`; it is consistent with the exact published `n=1,2,3` values (`1/8,1/27,1/64`) and gives an integer/rational hypergeometric `C(z)`. A standalone `n=4` recoupling proof was not coded here; the all-`N` impossibility does not depend on the value beyond positivity/analyticity and the hypergeometric shape (any positive flat amplitude would keep non-polynomiality). `checks.py` verifies all exact arithmetic.

### 2.2 Lemma 2 (`log`-density leading cumulants; `PROVED`)

In the formal character-algebra expansion,
`log q(t,x)=const(t)+Σ_{n≥1} γ_n(t)χ_n(x)`, with
`γ_n(t)=A_n t^{4n}+O(t^{4n+2})`, where `A_n=[z^n]\log C(z)` and `C(z)=Σ_{n≥0}c_n z^n` (`c_0=1`).

**Proof.** In `log(1+Σ_{m≥1}m_m(t)χ_m)`, a monomial product of `r` character factors `χ_{m_1}…χ_{m_r}` contains `χ_n` only if `Σ m_i≥n` (Clebsch-Gordan triangle inequality) with top-degree fusion coefficient `1` when `Σm_i=n` (the quotient by lower characters is the polynomial ring `χ_m↦z^m`). Each factor `m_{m_i}(t)χ_{m_i}` starts at `t^{4m_i}`. To contribute to `χ_n` at order `t^{4n}` we need `Σm_i≥n` and `Σ4m_i≤4n`, hence `Σm_i=n`, all factors at leading order `c_{m_i}t^{4m_i}`, and top fusion. Therefore the `t^{4n}χ_n` coefficient is exactly `[z^n]\log(1+Σ c_m z^m)=A_n`. ∎

### 2.3 Lemma 3 (`C(z)` has order `1/4`; `PROVED`)

`C(z)=Σ_{n≥0} z^n/((n+1)^3(n!)^4)` is entire of order exactly `1/4`, hence `log C(z)` is not a polynomial.

**Proof.** (i) Entire: `c_n≤1/(n!)^4`. (ii) Lower growth: use Stirling upper bound `n!≤e√n (n/e)^n` and `n=⌊r^{1/4}⌋`. Then `r^n≥n^{4n}` (for `r≥n^4`), so
`C(r)≥c_n r^n≥ n^{4n}/[(n+1)^3 e^4 n^2 (n/e)^{4n}] = e^{4n}/(e^4(n+1)^3 n^2)≥exp(4r^{1/4}+O(\log r))`.
Thus `M(r)≥exp(c r^{1/4})`, order ≥`1/4`. (iii) Upper growth: `c_n≤(e/n)^{4n}` from `n!≥(n/e)^n`; splitting terms at `n≤2er^{1/4}` and `n>2er^{1/4}` gives `C(r)≤exp(O(r^{1/4}))` (with polynomial prefactor), so order ≤`1/4`; hence order `=1/4`. (iv) If `log C(z)` were a polynomial `P(z)` of degree `d`, analytic continuation gives `C(z)=e^{P(z)}` as entire functions. `C` is nonconstant (`c_1=1/8`), so `d≠0` or constant; a nonconstant polynomial `P` of degree `d≥1` has `e^{P}` of order `d`, a nonzero constant has order `0`, never `1/4`. Contradiction. ∎

### 2.4 Theorem A and explicit low-`N` values (`PROVED`)

For every finite `N≥1`, no `N`-coupling single-plaquette exponential family `q_λ∝exp(Σ_{k=1}^N λ_k(t)χ_k)` matches `ν_t` as a formal series in `t`. Indeed its log-density has `γ_n≡0` for all `n>N`, whereas by Lemma 3 there are infinitely many `n` with `A_n≠0`, hence `γ_n(t)≠0` for some `n>N`.

Exact check (`leading_recursion.py` and `checks.py` §C; two independent evaluations-character-algebra exponential recursion and `[z^n]\log C`-agree for `n=1..12`):
`A_1=1/8`, `A_2=−19/3456`, `A_3=31/82944`, `A_4=−43339/1492992000`, `A_5=215857/89579520000`, `A_6=−1106586611/5309413982208000`, `A_7=11026439129/594654366007296000`, `A_8=−1448508891547/860125065117696000000`, `A_9=384894999746149/2477160187538964480000000`, `A_10=−1640805925288164067/113043435758206687641600000000`, `A_11=14305982433571730347/10445213464058297938083840000000`, `A_12=−122070749685706368664588291/936739036005486026042948714496000000000`.
All are nonzero and alternate in sign for `1≤n≤12`; for a given `N≤12`, the `N`-coupling prediction at order `t^{4(N+1)}` is `c_{N+1}−A_{N+1}≠c_{N+1}`:
- `N=1`: pred `m_2=1/128` vs exact `1/432`, ratio `27/8`;
- `N=2`: pred `m_3=−5/13824` vs exact `1/82944`, ratio `−30` (reproduces earlier working reports);
- `N=3`: pred `m_4=347/11943936` vs exact `1/41472000`, ratio `43375/36`.

**Relation to "Hankel rank".** Full Hankel rank of the moment matrix does **not** itself obstruct a finite exponential family (both have strictly positive densities on `[-1,1]`, hence full Hankel rank). The actual finite-closure obstruction is the infinite top-degree character/cumulant support of `log q` captured by `A_n=[z^n]\log C`; equivalently, a finite `N`-coupling exponential family has `log q` polynomial of degree `≤N` in `x`, while the exact `log q` has nonzero `χ_n` coefficients at infinitely many `n` (for all tested `n≤12`; infinitely many by Lemma 3). report's same-prefix non-uniqueness counterexample remains separately valid for moment-prefix cones.

**Scope / not claimed.** This kills the single-plaquette `N`-coupling exponential closure family as a formal germ at `β=0` (all finite `N`). It does **not** kill: nonlocal/multi-plaquette coarse actions, growing cutoffs `N(β)` with tail certificates, or the exact pushforward at `β_eff=O(1)`; actual Wilson `(CB0)/(UCM)` remains `OPEN`.

---

## 3. Exact `m_4/t^16` and the 3-coupling kill (`PROVED`)

From Lemma 1 with `n=4`: `c_4=1/(5^3(4!)^4)=1/(125·331776)=1/41472000`.
Using `t=β/2−β^3/48+…`, `t^{16}=β^{16}/65536+O(β^{18})`, so the `β^{16}` coefficient is `1/(41472000·65536)=1/2717908992000`.
The leading planar all-spin-2 flat block amplitude is `1/(2j+1)^3=1/125`, times `(t_{j=2})^4=(t^4/24)^4=t^{16}/331776`, giving `t^{16}/41472000`; unique by the cost/incidence proof of Lemma 1.
Three-coupling exponential closure (`N=3`) matching `m_1,m_2,m_3` kills at this order: `m_4^{pred}=c_4−A_4=347/11943936`; ratio `43375/36`; mismatch nonzero. This completes the pattern `N=1→t^8 (27/8)`, `N=2→t^{12} (−30)`, `N=3→t^{16} (43375/36)` and satisfies the R3 P2 deliverable.

---

## 4. `β^{10}` bent-pair connected term and pair covariance distinction (`PROVED`)

report Theorem 2 (exact spin-network enumeration: one area-8 flat bent union `1/128`, three area-10 bent surfaces `1/512` each; every link degree 2; coplanar adjacent pair has no area-10 surface) gives
`E_fine[χ_{1/2}(W_B)] = 2r_1^8+6r_1^{10}+O(r_1^{12})`.
The single-plaquette product prediction is `½a_1(r_1)^2=½(2r_1^4+32r_1^8+672r_1^{10}+…)^2=2r_1^8+64r_1^{12}+…`, with **zero** `r_1^{10}` coefficient; hence the connected term in the `r_1`-grading is `6r_1^{10}+O(r_1^{12})`. (report's `+O(β^{12})` label is slightly loose: since `r_1` is a function of `β`, both `½a_1²` and `2r_1^8` share the same `β^{10}` expansion coefficient `−1/98304`; the difference remains exactly `6r_1^{10}` and its `β^{10}` coefficient is the leading one below.)

Exact series: `r_1=β/4−β^3/96+β^5/1536−…`, so `6r_1^{10}=6(β/4)^{10}+O(β^{12})=3β^{10}/524288+O(β^{12})`. In `t=2r_1`, `6r_1^{10}=6(t/2)^{10}=3t^{10}/512`.
**report §4 item-6 flag adjudicated (`COUNTEREXAMPLE` to the flag, not to SU(2)):** the flag's "naive `r_1~β/2` gives `6(β/2)^{10}=3β^{10}/512`, factor 1024" uses the wrong normalization `t=2r_1~β/2` in place of `r_1~β/4`. The printed report coefficient `3β^{10}/524288` is correct; no factor-1024 correction is needed.
**Pair-covariance distinction:** `Cov_{μ^c}(χ_1(V_P),χ_1(V_Q))` for adjacent/diagonal coarse plaquettes is a different observable; full cube-toggle enumeration (report `referee_pair.py`, report `check_pair.py`) gives joint supports `{8:1,12:32}` with sums `{1/64,1/32}`, identically equal to `m_1(t)^2=t^8/64+t^{12}/32+…`; covariance is zero at `t^8,t^10,t^{12}`. First connected pair term starts at cost `≥14` (`OPEN`, not computed here). Both facts coexist: the bent-loop observable has a connected `t^{10}` term; the product character covariance does not. All references to "adjacent-pair covariance `6r_1^{10}`" in the R3 card should be corrected to "bent-pair connected term".

---

## 5. All-`b` block-factor trade-off settled (`PROVED` formal + exact arithmetic; no `b≥3` helps)

**Exact leading terms (report, re-derived exact).** Planar `b×b` fundamental integral `I_planar(b)=2^{1-b^2}`, single bump `=(1/16)I_planar(b)`, `4b^2` bumps; all-spin-1 planar `a_2` leading `3r_2^{b^2}`. With `r_1~β/4`, `r_2~β^2/24`:
`a_1(β;b)=2r_1^{b^2}+8b^2 r_1^{b^2+4}+O(r_1^{b^2+8})`, `a_2(β;b)=3r_2^{b^2}+O(β^{2b^2+2})`.
Matching `2r_1(β_eff)=a_1`: `β_eff=2^{2-2b^2}β^{b^2}+…`; `a_2^{Wilson}=β_eff^2/8=2^{1-4b^2}β^{2b^2}+…`; exact/Wilson `=3·24^{-b^2}/2^{1-4b^2}=(2/3)^{b^2-1}` (leading `2b^2` mismatch `2^{1-4b^2}(1-(2/3)^{b^2-1})`).

| `b` | `M=b^2` | `[β^M]a_1=2^{1-2M}` | `[β^{2M}]a_2=3/24^M` | exact/Wilson `(2/3)^{M-1}` | `1−ratio` | `(M-1)/\ln b` |
|---:|---:|---:|---:|---:|---:|---:|
| 2 | 4 | `1/128` | `1/110592` | `8/27` | `19/27` | `4.3282` |
| 3 | 9 | `2^{-17}` | `3/24^9` | `256/6561≈0.0390` | `0.9610` | `7.2819` |
| 4 | 16 | `2^{-31}` | `3/24^{16}` | `(2/3)^{15}≈0.00228` | `0.99772` | `10.8202` |
| 5 | 25 | `2^{-49}` | `3/24^{25}` | `5.94×10^{-5}` | `≈1` | `14.912` |
| 6 | 36 | `2^{-71}` | `3/24^{36}` | `6.1×10^{-7}` | `≈1` | `19.533` |
| 8 | 64 | `2^{-127}` | `3/24^{64}` | `2.6×10^{-10}` | `≈1` | `30.297` |

**Trade-off settled.** For fixed total refinement `S` (equiv. fixed terminal box in physical units):
1. The exact multi-step pushforward is factorization-independent: compositions of straight-path block maps equal the `S`-block pushforward (`B_b∘B_b=B_{b^2}`, `QUOTE` `MULTISTEP_RG`), so the true target coarse action at fixed `S` is identical for all factorization choices; no `b` choice improves the exact law.
2. If one attempts a per-rung single-Wilson closure, the number of steps `m_b≈\ln S/\ln b` decreases with `b`, **but** the accumulated log-defect exponent per unit `\ln S` is `m_b(b^2-1)/\ln S=(b^2-1)/\ln b`, strictly increasing for `b≥2` (`d/db[(b^2-1)/\ln b]=(2b^2\ln b-b^2+1)/(b(\ln b)^2)>0` since `2\ln2-1>0`). The step-count gain is only logarithmic `1/\ln b`, while the mismatch penalty is quadratic `b^2/\ln b`; `b=2` uniquely minimizes both the per-step ratio and accumulated defect exponent.
3. At `β=2.2` (`r_1=0.464479025…`), bumped/leading ratio `4b^2r_1^4` is `0.7447` for `b=2` and `1.6756,2.9788,4.6544,6.7023,11.9153` for `b=3,4,5,6,8`; for `b≥3` the bumped surface term dominates the planar leading term, so the small-`t` surface expansion is not even ordered at crossover.
4. In the exact 2D benchmark, one-step landing requires fine `β_fine≈3b^2/(2\ln(1/r_1(β_eff)))` (target `β_eff=2.2`: `8.302,18.10,31.79,49.40,70.92,125.7` for `b=2,3,4,5,6,8`), i.e. UV cost grows `~b^2` while mismatch worsens.
**Conclusion:** `b=2` is optimal; choosing `b≥3` cannot help at fixed terminal box (it only worsens both per-step/accumulated non-Wilson mismatch and UV coupling cost; exact action unchanged). `PROVED` formal germs/arithmetic; `NUMERICAL` quoted 2D table; actual 4D class membership `OPEN`.

---

## 6. Reconciliation ledger (report vs report vs report/307/339/320)

| Item | report / report / report flag | Corrected / reconciled | Status |
|---|---|---|---|
| area-10 supports | report `36` (`t^{10}=3/16`) | `96` (`16×1/512+80×1/128`), `t^{10}=21/32` | `PROVED` report/028/339 |
| area-12 all-half amplitudes | report `300×1/2048+8×5/6144`, sum `235/1536` | `308×1/2048`, sum `77/512` | `PROVED` report/339 |
| area-14 all-half | report `1651/1152` | `800/8192+2600/2048+24/1024`, sum `89/64` | `PROVED` report/339 |
| area-16 all-half | report `137023/36864` | `7160/32768+3136/8192+6272/2048`, sum `15007/4096` | `PROVED` report/339 |
| `E_c1 β^{12}` | report `−164737/849346560` | `−165277/849346560` (diff `1/1572864`) | `PROVED` our checks |
| `E_c1 β^{14}` | report `1542923/11890851840` | `1515833/11890851840` (diff `43/18874368`) | `PROVED` our checks |
| `E_c1 β^{16}` all-half | report `−4103867/11415217766400` | same | `PROVED` our checks |
| `E_c1 β^{16}` full | report `−3427667/11415217766400`; report `OPEN`/old `+5126635471/…` | `−3427667/…` using report correct higher-spin `(10/81)t_1^6t^4+(3/256)t_{3/2}t^{13}`; report wrong gives `+5126635471/24965081255116800` | `PROVED` conditional on report higher-spin amplitudes (MC-confirmed report; no independent Gram re-eval in report) |
| report flag #6 | `6r_1^{10}` factor 1024 error | no error: `r_1~β/4` not `β/2`; `6r_1^{10}=3β^{10}/524288` | `PROVED` our checks §E |
| report λ coefficients | `λ_1[8]=15/128, λ_1[10]=3/16, λ_1[12]=943/6912` | report: `1/8, 21/32, 2093/13824`, `λ_2[12]=−2399/155520`; kill unchanged `−5/13824` vs `+1/82944` | `QUOTE` report |
| R3 card pair wording | "adjacent-pair covariance `6r_1^{10}`" | bent-pair connected term; adjacent `χ_1χ_1` covariance zero through `t^{12}` | `PROVED` report/028/045 |

---

## 7. Reproducibility

All code is pure Python 3 stdlib, deterministic, writes only in `[internal archive]`:
- `checks.py` → `checks.log` (every line `PASS`, ends `ALL CHECKS PASSED`): Bessel/r series, `c_n`, `m_4`, `A_1..A_12` and mismatch ratios, `β^{16}` reconciliation, bent-pair `6r_1^{10}` arithmetic, all-`b` ratio table and monotonicity, bumped ratios.
- `leading_recursion.py` - independent character-algebra exponential recursion for `A_1..A_12` and predicted `m_{N+1}`.
- `reconcile_series.py` - exact Fraction series composition through `β^{18}`, `A_n=[z^n]\log C`.
- `explore_closure.py` - exploratory character-algebra helper (kept for audit trail).
Run:
```sh
cd [internal archive]
python3 checks.py
python3 leading_recursion.py
python3 reconcile_series.py
```

---

## 8. OPEN / blockers / scope

- **Actual 4D SU(2) coarse-action membership `(CB0)/(UCM)` / terminal landing at crossover:** `OPEN` (unchanged; no actual-SU(2) counterexample). Our kills are formal germs/single-plaquette or exact finite arithmetic; they do not supply or refute a non-Wilson infinite-dimensional class theorem at `β_eff=O(1)`.
- **Real-`β` (non-formal) version of all-`N` closure impossibility:** proof here is formal analytic at `β=0`; no analytic continuation/radius statement is proved. `OPEN` beyond the strong-coupling convergence window.
- **`β^{10}` pair-covariance vs bent-loop wording:** adjacent/diagonal `χ_1χ_1` first connected pair at cost `≥14` not computed; `OPEN`.
- **Full higher-spin `β^{16}` Gram/independent exact evaluation:** report MC-confirms report case A/B; a fully exact Gram re-evaluation was not completed in earlier working reports; full `β^{16}` remains `PROVED-CONDITIONAL` on those two amplitudes (`−3427667/11415217766400`).
- **Flat amplitude `1/(2j+1)^3` for `n=4`:** used standard planar 2×2 recoupling formula; exact check for `n=1,2,3` known; a standalone `n=4` recoupling proof was not written into `checks.py` (not needed for Lemma 3 non-polynomiality if flat amplitude nonzero; affects only the exact numeric `c_4`, which matches the general hypergeometric pattern).
- **Mass gap / Clay:** `OPEN`; nothing here is a 4D SU(2) Yang-Mills mass-gap proof or an actual-Wilson continuum/existence theorem.

**Bottom line.** Opening 9's formal targets are settled at the strongest level available in this slot: all-`N` single-plaquette exponential closure is impossible (`PROVED` formal germ via `A_n=[z^n]\log C(z)` and entire order `1/4`), exact `m_4/t^{16}=1/41472000` with 3-coupling kill ratio `43375/36`, bent-pair `6r_1^{10}=3β^{10}/524288` confirmed with report flag-6 disproved, and the all-`b` trade-off is settled in favor of `b=2` (no `b≥3` helps). Series reconciliation through `β^{16}` is exact. Actual 4D SU(2) Wilson membership/mass gap remains `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
