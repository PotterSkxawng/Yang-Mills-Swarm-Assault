# report - Certified adaptive truncation: exact volume laws, positivity-only no-go, analytic tail dichotomy, and certified multi-plaquette engine

**Role:** Campaign C06 · Proof/Breach 3 (third independent method / high-risk attack).
**Scope:** Central (class) character truncation on SU(2), multi-plaquette/product and finite-volume 4D Wilson Gibbs laws, and general positive intermediate non-Wilson densities. No actual 4D SU(2) Wilson mass-gap/existence theorem is claimed.

---

## 0. Verdict card

| Result | Exact content | Label |
|---|---|---|
| **Theorem 1 (exact additive norm)** | For any central probability density `q∈L²(SU(2))`, `q=Σ c_nχ_n`, `q_N=Σ_{n≤N}c_nχ_n`: `sup_{||f||₂≤1}|E_q[f]−E_{q_N}[f]| = ||q−q_N||₂ = η_N=(Σ_{n>N}c_n²)^{1/2}`, attained by `f_*=(q−q_N)/η_N`; on bounded central `f`, the sharp norm is `½||q−q_N||₁=TV(q,q_N)`. Polynomial exactness: error `0` on every `span{χ_0,…,χ_N}` and on any `f⊥(q−q_N)`. | `PROVED` |
| **Theorem 2 (volume laws for 4D/multi-plaquette)** | (a) Product law: `||q^{⊗P}−q_N^{⊗P}||₂² = a^P−(a−η_N²)^P`, `a=||q||₂²`, exact dual norm. (b) Any finite-volume Gibbs law with `P` plaquettes and `δ_N(q)=sup|q−q_N|/q<1`: `TV(μ,μ_N) ≤ (1−ρ^P)/(1+ρ^P)`, `ρ=(1−δ_N)/(1+δ_N)`; for every bounded class `f`, `|E_μ[f]−E_{μ_N}[f]|≤TV`. Tolerance `ε` holds iff `P·artanh δ_N ≤ artanh ε` (identity `(1−ρ^P)/(1+ρ^P)=tanh(P artanh δ_N)`). For actual finite-torus Wilson `P=6L^4`, the required degree is `α_*β+[log P+log(1/ε)+O(1)]/asinh α_*+O(log β)` (asymptotic form conditional on Debye; exact finite-`N` criterion proved). | `PROVED` (exact finite-`N`); inversion `PROVED-CONDITIONAL` |
| **Theorem 2c (no volume-uniform constant)** | For product laws with `q≠q_N`, `TV(q^{⊗P},q_N^{⊗P}) ≥ 1−(1−H)^P ↑ 1` with Hellinger `H=1−∫√(q q_N)dq>0`; hence for every fixed `N` the bounded-observable additive error tends to `1` as `P→∞`. Sharp volume-law denials for product/multi-plaquette intermediates. | `PROVED` / `COUNTEREXAMPLE` to volume-uniform constants |
| **Theorem 3 (positivity-only no-go)** | For every `c∈(0,1)` and every `N≥0`: `sup_{q: c≤q≤2−c, ∫q=1} η_N(q) ≥ 8(1−c)/π² > 0`. Explicit `q_{M,a}=1+a sign(sin Mθ)` (`M` even, `a∈(0,1)`) has `c_{M−1}>8a/π²` exactly. Also explicit polynomial `q=1+(11/20)χ_1+(1/20)χ_2 ≥ 1/20` on SU(2) has `q_1(−1)=−1/10<0`. Positivity/`L∞` bounds alone give no tail rate and no positivity of truncations. | `COUNTEREXAMPLE`, `PROVED` |
| **Theorem 4 (analytic/C^k dichotomy)** | If `q` is analytic in `|Im θ|<r` with `|q|≤M`, then for every `0<ρ<r`, `|c_n|≤2M cosh r e^{−(n+1)ρ}` and `η_N≤2M cosh r e^{−(N+2)ρ}/√(1−e^{−2ρ})`. If `q∈C^k` (class function `Q(cosθ)∈C^k`) with `D_k=||(sinθ q)^{(k)}||∞`, then `|c_n|≤2D_k/(n+1)^k`, `η_N≤2D_k(N+1)^{1/2−k}/√(2k−1)`. Without analyticity/C^k (`L∞` only) no rate exists by Theorem 3. | `PROVED`; sharpness of `L∞` by Thm 3 |
| **Certified engine + new thresholds** | Pure-stdlib outward-rounded fixed-point interval engine (Bessel ratios, `q_N`, `δ_N`, `η_N`, monomial→Bernstein→de Casteljau). New exact positivity certificates `q_{N_pos}>0` at `β=5,15,80,120` (plus independent re-certification at `10,20,30,40,50,60,100`); certified negative witnesses `q_{N_pos−1}(π)<0` for 12 couplings through `β=200`. | `PROVED` (certified rational intervals) |
| Actual 4D Wilson `(H2)/E/mass gap` | Uniform analytic-strip/fibre bounds for non-Wilson tower laws remain `OPEN`. | `OPEN` |

---

## 1. Setup and exact functional

Let `dg` be normalized Haar measure on SU(2), `χ_n(θ)=sin((n+1)θ)/sinθ=U_n(cosθ)` (`n≥0`), orthonormal in `L²(SU(2),dg)` and spanning the central class functions. Write

`q(θ)=Σ_{n≥0} c_nχ_n(θ)`, `c_n=∫ q χ_n dg`, `∫q dg=1`, `q_N=Σ_{n=0}^N c_nχ_n`.

For Wilson `q(θ)=e^{βcosθ}/c_0(β)`, `c_0(β)=2I_1(β)/β`, coefficients are `c_n=(n+1)r_n`, `r_n=I_{n+1}(β)/I_1(β)`, so `c_n=(n+1)I_{n+1}/I_1`. Define `η_N=(Σ_{n>N}c_n²)^{1/2}` and pointwise relative tail `δ_N(q)=sup_θ |q−q_N|(θ)/q(θ)` when `q>0`. For Wilson, `δ_N=e^βΣ_{n>N}(n+1)²c_n^{Bessel}` in standard notation (verified numerically against report values: `δ_22(10)=0.820571905111`, `δ_112(50)=0.633202691369`, `δ_224(100)=0.536407724869`).

---

## 2. Theorem 1: exact additive truncation norm and polynomial exactness (`PROVED`)

**Theorem 1.** Let `q∈L²(SU(2))` be a central probability density and `q_N=P_Nq` its hard character truncation. For real central `f`:

1. `E_q[f]−E_{q_N}[f]=Σ_{n>N}c_n f_n` where `f_n=∫fχ_n dg`. Hence
   `sup_{||f||₂≤1}|E_q[f]−E_{q_N}[f]|=||q−q_N||₂=η_N`, attained by `f_*=(q−q_N)/η_N` (and by its finite truncations in the limit). This is the exact operator norm of `E_q−E_{q_N}` on central `L²`.
2. On bounded central functions, `sup_{|f|≤1}|E_q[f]−E_{q_N}[f]|=½||q−q_N||₁=TV(q,q_N)`.
3. **Polynomial exactness:** if `f∈span{χ_0,…,χ_N}`, then `E_{q_N}[f]=E_q[f]` exactly. More generally error vanishes iff `⟨f,q−q_N⟩=0` (e.g. `f` orthogonal to the tail). This holds without positivity of `q_N`.

*Proof.* Orthonormality gives `E_q[f]=⟨f,q⟩=Σ c_nf_n`, `E_{q_N}[f]=Σ_{n≤N}c_nf_n`. Subtract and Cauchy-Schwarz; equality by `f_*`. Bounded case is the duality `(L∞)^*=L¹`: `sup_{|f|≤1}∫f(q−q_N)=∫|q−q_N|`. ∎

**Consequence (exactness of Wilson moments).** For `f=χ_m` and `N≥m`, `E_{q_N}[χ_m]=E_q[χ_m]=(m+1)r_m` exactly, independent of tail size; for `N<m`, `E_{q_N}[χ_m]=0`.

---

## 3. Theorem 2: volume laws, finite-volume 4D Wilson, and sharp failure of volume-uniform constants

### 3.1 Product/multi-plaquette law: exact dual norm (`PROVED`)

For the `P`-fold product central law `q^{⊗P}` on `SU(2)^P` (realizable as `P` decoupled plaquettes/multi-plaquette product testbed) versus `q_N^{⊗P}`:

`||q^{⊗P}−q_N^{⊗P}||₂² = a^P+b^P−2d^P`, with `a=||q||₂²`, `b=||q_N||₂²`, `d=⟨q,q_N⟩=b` (because `q−q_N⊥q_N`). Hence the exact dual norm is

`E_{P,N} := sup_{||f||₂≤1}|E_{q^{⊗P}}[f]−E_{q_N^{⊗P}}[f]| = sqrt(a^P−(a−η_N²)^P)`.

For Wilson, `a=c_0(2β)/c_0(β)²=β I_1(2β)/(4I_1(β)²)`. Small-`η_N` expansion: `E_{P,N} ~ a^{(P−1)/2}√P η_N`; `E_{P,N}≤ε` requires `η_N² ≤ a[1−(1−ε²/a^P)^{1/P}]`. Certified values (`B=500..850` intervals):

| `β` | `N_pos` | `η_N` | `a=||q||₂²` | `E_{P,N}` for `P=1,2,4,8,16` |
|---:|---:|---:|---:|---|
| 10 | 22 | `2.35156982321605e−9` | `14.87731673485` | `2.35e−9, 1.28e−8, 2.70e−7, 8.45e−5, 5.85e0` |
| 50 | 112 | `7.44217812828575e−44` | `158.4578882475` | `7.44e−44, 1.32e−42, 2.97e−40, 1.05e−35, 9.40e−27` |

At `β=10,P=16` the exact additive norm already exceeds `1` in the unnormalized Haar-`L²` duality; this is a normalization effect of `q^{⊗P}` (`a>1`), and is why the bounded-observable TV formulation below is the physically relevant volume statement.

### 3.2 General finite-volume Gibbs law (`PROVED`, exact threshold)

Let `μ` be any finite-volume Gibbs law whose unnormalized density is a product over `P` plaquettes of `w(θ_p)=c_0q(θ_p)` (any graph/topology, including the 4D torus with `P=6L^4`), and `μ_N` the law with `q→q_N`. If `δ_N(q)<1`, then pointwise `q_N/q∈[1−δ_N,1+δ_N]`, so the likelihood ratio `X=dμ_N/dμ` lies in `[a,a^{-1}]` with `a=ρ^P`, `ρ=(1−δ_N)/(1+δ_N)`, and `E_μ X=1`. For any `X∈[a,a^{-1}]` with mean `1`, `E|X−1|≤2(1−a)/(1+a)`; hence

`|E_μ[f]−E_{μ_N}[f]| ≤ TV(μ,μ_N) = ½E_μ|X−1| ≤ (1−ρ^P)/(1+ρ^P)`,  `|f|≤1`.

The bound is sharp over measures with factor range `[a,a^{-1}]` (two-point extremal `X∈{a,a^{-1}}`). Exact tolerance equivalence:

`(1−ρ^P)/(1+ρ^P)≤ε  ⇔  P·artanh δ_N ≤ artanh ε  ⇔  δ_N ≤ tanh(artanh ε / P)`.

Thus for any finite 4D torus with `P=6L^4` plaquettes, the explicit sufficient degree is the least `N` with `P·artanh δ_N^{up}(β,N)≤artanh ε`, where `δ_N^{up}` is the rational majorant of `src/su2_core.py` (geometric ratio bound `r_{n+1}/r_n≤β/(2(n+2))`). Certified minimal degrees for `ε=1/64` (geometric majorant, so rigorous):

| `β` | `N_pos` | `L=2 (P=96)` | `L=4 (1536)` | `L=8 (24576)` | `L=16 (393216)` | `L=32 (6.29e6)` |
|---:|---:|---:|---:|---:|---:|---:|
| 10 | 22 | 28 (+6) | 29 (+7) | 31 (+9) | 32 (+10) | 34 (+12) |
| 50 | 112 | 118 (+6) | 120 (+8) | 121 (+9) | 123 (+11) | 125 (+13) |
| 100 | 224 | 230 (+6) | 231 (+7) | 233 (+9) | 235 (+11) | 237 (+13) |

Using `log δ_N = β(g(α)+1)+½logβ+C_δ+O(β^{-1})`, `α=(N+2)/β`, `g(α_*)=−1`, `g'(α_*)=−asinh α_*`, this inverts to the volume-aware adaptive law

`N_vol(β,L,ε) = α_*β + [log(1/ε)+log(P)+O(1)]/asinh α_* + O(log β)`,

with `P=6L^4`. The only volume dependence is `log P=4logL+log6`; constants are explicit and uniform in volume at fixed `β`. (Leading Debye inversion conditional; the finite-`N` inequality is unconditional.)

### 3.3 Sharp no volume-uniform constant: product Hellinger lower bound (`PROVED`)

For a single plaquette let `H=1−∫√(q q_N)dg`. Then `TV(q,q_N)≥H` because `|q−q_N|=(√q+√q_N)|√q−√q_N|≥(√q−√q_N)²` pointwise, whose integral is `2H`. Hellinger affinity tensorizes: `∫√(q^{⊗P}q_N^{⊗P})= (1−H)^P`, so

`TV(q^{⊗P},q_N^{⊗P}) ≥ 1−(1−H)^P ↑ 1` as `P→∞` whenever `q≠q_N` (and upper `≤√(H_P(2−H_P))`). The extremal bounded observable `f=sign(q^{⊗P}−q_N^{⊗P})` attains the TV. Hence at fixed `N`, no additive bound uniform in `P` can hold on product/multi-plaquette intermediates: for any `ε<1`, `TV>ε` once `P> log(1/(1−ε))/H`. The theorem-2 upper bound uses `P δ_N`; product lower bound already saturates at `1` exponentially in `P`.

**Scope note:** The lower bound is proved for the tensor/product multi-plaquette law, not for the coupled 4D Wilson lattice; whether the actual 4D Wilson measure at fixed `N` also has `TV(μ,μ_N)→1` as `L→∞` is `OPEN` (it is a weak-coupling/dephasing statement).

---

## 4. Theorem 3: positivity/`L∞` bounds alone cannot give a tail majorant (`COUNTEREXAMPLE` + `PROVED`)

### 4.1 Square-wave family (`PROVED`)

For even integer `M≥2`, put `s_M(θ)=sign(sin Mθ)` (zero set is measure zero) and `q_{M,a}=1+a s_M`, `0<a<1`. Since `M` is even, `sin(M(π−θ))=−sin(Mθ)` and `sin²(π−θ)=sin²θ`, so `∫s_M dg=0`; hence `∫q_{M,a}dg=1` exactly and `c≤q_{M,a}≤2−c` with `c=1−a` (or any `c∈(0,1)` by `a=1−c`). Its coefficients are `c_0=1` and, for `n≥1`,

`c_n = a(2/π)∫_0^π s_M(θ) sin((n+1)θ) sinθ dθ`.

At `n=M−1`, `s_M sin(Mθ)=|sin Mθ|`, so

`c_{M−1}=a(2/π)∫_0^π |sin Mθ| sinθ dθ`.

Using `|sin x|=(2/π)−(4/π)Σ_{k≥1} cos(2kx)/(4k²−1)` and `∫_0^π cos(Aθ)sinθ dθ=2/(1−A²)` for even `A≥1`:

`∫_0^π |sin Mθ| sinθ dθ = 4/π + (8/π)Σ_{k=1}^∞ 1/[(4k²−1)(4k²M²−1)] > 4/π`.

Moreover `4k²M²−1≥k²(4M²−1)` and `Σ_{k≥1}(4k²−1)^{-1}=1/2`, so the integral is `≤4/π+4/[π(4M²−1)]`. Therefore

`8a/π² < c_{M−1} ≤ (8a/π²)(1+1/(4M²−1))`.

For any `N≥0` choose even `M>N+1`; then `η_N(q_{M,a})≥|c_{M−1}|>8a/π²`. Replacing `a=1−c`:

`∀c∈(0,1), ∀N≥0:  sup_{q central, ∫q=1, c≤q≤2−c} η_N(q) ≥ 8(1−c)/π² > 0`.

No decay rate in `N` follows from uniform two-sided positivity bounds. Certified rational lower bounds using exact rational `π` enclosure (`square_wave.py`): for `a=1/4` (`q∈[3/4,5/4]`) `c_{M−1}≥0.202642367...`; for `a=99/200` (`q∈[101/200,299/200]`) `c_{M−1}≥0.401231887...`.

### 4.2 Low-degree exact positivity failure (`COUNTEREXAMPLE`)

Let `x=cosθ`. The non-Wilson polynomial density

`q(x)=1+(11/20)χ_1(x)+(1/20)χ_2(x) = (1/5)x²+(11/10)x+19/20`

has `q'(x)=2x/5+11/10≥7/10>0` on `[−1,1]`, so `min q=q(−1)=1/20>0`; it is a valid probability density (`∫χ_1=∫χ_2=0`) with `q≥1/20`. Its degree-1 truncation `q_1=1+(11/20)χ_1` satisfies `q_1(−1)=1−11/10=−1/10<0`. Thus positivity of `q` does not imply positivity of `q_N`; `N_tail`/positivity need direct control (the `δ_N<1` certificate is sufficient but positivity of exact `q` is not).

---

## 5. Theorem 4: analytic/C^k tail-majorant dichotomy (`PROVED`)

Let `q` be a central density. Since `q(θ)` is even and `2π`-periodic, `g(θ)=q(θ)sinθ` is odd and `2π`-periodic and `c_n=(1/π)∫_{-π}^{π} g(θ)sin((n+1)θ)dθ=2i\hat g(n+1)` up to modulus, so `|c_n|=2|\hat g(n+1)|`.

1. **Analytic strip.** If `q` extends analytically to `|Im θ|<r` with `|q|≤M`, then `g` is analytic in the same strip with `|g|≤M cosh r`. Raising the contour for `\hat g(k)` to `θ−iρ`, `0<ρ<r`, gives `|\hat g(k)|≤M cosh r e^{-kρ}`, hence
   `|c_n|≤2M cosh r e^{-(n+1)ρ}`,
   `η_N²≤4M²cosh²r e^{-(N+2)2ρ}/(1−e^{-2ρ})`.
   In particular `η_N ≤ 2M cosh r e^{-(N+2)ρ}/√(1−e^{-2ρ})`.
2. **Finite smoothness.** If `Q(cosθ)=q(θ)` is `C^k` and `D_k=||g^{(k)}||∞<∞`, then `g` is `C^k` periodic and `k` integrations by parts on the periodic circle give `|\hat g(n+1)|≤D_k/(n+1)^k`, hence
   `|c_n|≤2D_k/(n+1)^k`, `η_N≤2D_k(N+1)^{1/2−k}/√(2k−1)`.
3. **`L∞` only.** Theorem 3 shows no rate: `η_N` can stay `≥8(1−c)/π²` along a sequence for `c≤q≤2−c`.

**Consumer meaning for intermediate non-Wilson laws.** A volume-uniform additive truncation lemma with constants/rates independent of the RG rung must contain a uniform analytic-strip bound (or uniform `D_k` plus a rate) on the intermediate coarse laws; pointwise positivity/`L∞` bounds alone provably cannot supply it (Theorem 3). This isolates the non-Wilson gap as **uniform analytic decay of coarse character coefficients** (call it `(UAD)`), not as a formal failure of the additive inequality. Under `(UAD)(r,M)` the bound `η_N≤2M cosh r e^{-(N+2)r/2}/√(1−e^{-r})` gives explicit uniform constants; if only `C^k` bounds are available uniformly, the rate is `O(N^{1/2−k})`, which is still summable in the dyadic tower only for `k≥2` (and for `k=1` gives `N^{-1/2}`, summable but not `O(1/n)` per-size; exact scheme-dependent). Verification on Wilson (`β=10,r=1,ρ=1/2`): strip bound valid for `n=20..26` (`actual c_20≤2.23e−7`, bound `0.800`, progressively loose as expected).

---

## 6. Certified computation: engine and new exact thresholds

All pure Python 3 stdlib, deterministic outward-rounded fixed-point dyadic interval arithmetic (`src/interval_core.py`). Bessel ratios use rigorous backward continued-fraction brackets `t_n=1/(2(n+1)/β+t_{n+1})`, `r_n=∏_{j≤n}t_j`; `δ_N,η_N` use finite sum plus rigorous geometric tail majorant; positivity uses exact integer Chebyshev-to-monomial accumulation and outward-rounded Bernstein/de Casteljau subdivision (interval convex-hull certificate).

**New exact positivity certificates `q_{N_pos}>0` (this slot; `certs.log`):**

| `β` | `N_pos` | certificate | nodes / depth | first exact status |
|---:|---:|---|---:|---|
| 5 | 10 | Bernstein positive | 7 / 3 | **upgraded** (was numerical in report) |
| 10 | 22 | geometric `δ_22≤0.84038053<1` (also Bernstein 7/3) | - | reconfirmed |
| 15 | 32 | Bernstein positive | 13 / 6 | **upgraded** (report open) |
| 20 | 44 | Bernstein positive (also `δ_45<1` in report) | 11 / 5 | independent repro |
| 30 | 66 | Bernstein positive | 13 / 6 | independent repro |
| 40 | 88 | Bernstein positive | 23 / 11 | independent repro |
| 50 | 112 | `δ_112≤0.64289068<1` (strict sum `0.63320269`) | - | reconfirmed |
| 60 | 134 | Bernstein positive | 13 / 6 | independent repro |
| 80 | 178 | Bernstein positive | 17 / 8 | **upgraded** (report open) |
| 100 | 224 | `δ_224≤0.54401929<1` (strict sum `0.53640772`) | - | reconfirmed |
| 120 | 268 | Bernstein positive | 15 / 7 | **upgraded** (report open) |

Negative witnesses `q_{N_pos−1}(π)<0` certifying the lower side for all 12 couplings `β=5,10,15,20,30,40,50,60,80,100,120,200` (`q_pi_witness.py`, B=800): e.g. `q_9(5)≤−3.29e−3`, `q_31(15)≤−1.11e−10`, `q_177(80)≤−3.04e−66`, `q_267(120)≤−3.89e−101`, `q_445(200)≤−1.17e−169`. The `β=200` upper positivity certificate was not completed in this slot (process starved under load; killed); `q_445(200)<0` is certified, so `N_pos(200)=446` remains numerical upper side here.

**Exact identities verified in logs:** `a=c_0(2β)/c_0(β)²` vs `Σ(n+1)²r_n²` intervals (β=5..100); `η_N` values match report to printed digits; `(1−ρ^P)/(1+ρ^P)=tanh(P artanh δ)` identity all tested; square-wave rational lower bounds; toy polynomial positivity/truncation negativity.

---

## 7. Red-team audit / errata / limitations

- **Fixed a sign/weight bug in own early diagnostic:** `q_N(π)=Σ(-1)^n c_n χ_n(π)` requires `χ_n(π)=(-1)^n(n+1)`; the final `q_at_pi` includes the `(n+1)` factor and reproduces report negative witnesses. Recorded in `src/su2_core.py`; all reported certificates use the corrected version.
- **Interval precision:** Bessel `r_n` intervals at `B=500..1200` bits; `β=100` needs `B=850` to resolve `η_N²~1.1e−173`; lower `B` would produce a coarse upper interval, not a false sign. Bernstein conversion uses `B2=B+2N+200` bits; sign decisions are outward dyadic integer intervals (no floating point).
- **Normalization caveats:** Product `E_{P,N}` is for unnormalized central `L²(dg^P)` duality (grows with `a^P`); bounded-observable TV growth uses Hellinger and saturation at `1`. Neither is a claim about a 4D Wilson mass gap.
- **Counterexample scope:** Theorem 3 is a no-go for *arbitrary* positive non-Wilson laws with only `L∞` bounds; actual RG intermediate laws may satisfy `(UAD)` - that remains open. Theorem 4 gives sufficient but not necessary conditions.
- **`β=200` upper positivity** not certified here; report already left it open; no overclaim.
- **Missed/avoided:** no claim of `ULBL`, `(H2)`, Smith `E`, terminal landing, or actual-Wilson closure.

---

## 8. Consumer bridge (C02 / C05 / C09)

- **C02/C05 finite-box engine:** For any finite torus (`P=6L^4` plaquettes), the exact criterion `P·artanh δ_N≤artanh ε` plus the certified geometric majorant yields a rigorous truncation schedule with explicit degree; the schedule table shows only `+6..+13` extra modes above `N_pos` even for `P≈6.3e6` at `ε=1/64`. This directly supplies the truncation-error certificate needed for C02 transfer/trace and C05 tuned-box transfer ratios, without any uncontrolled `O(1/n)` multiplicative slack.
- **Operator-level Lemma T:** Combining Theorem 1 with the report perturbation lemma gives `|λ_trunc−λ_exact|≤C η_N` for any finite-dimensional trial pair with bounded class products; the volume-aware `N_vol` makes `C η_N≤ε` explicit. Exact polynomial exactness (`Theorem 1(3)`) means all character moments up to `N` are reproduced without error, so C09 exact series/convolution tools with support `≤N` are unaffected by truncation.
- **What remains missing for actual 4D closure:** a uniform analytic-strip bound `(UAD)` (or uniform `C^k` with rate) for the actual RG intermediate non-Wilson laws along the dyadic tower, or a proof that coupled 4D Wilson has `η_N`/TV uniformly controlled; Theorem 3 shows positivity alone cannot deliver it. This is the precise non-Wilson tail/ULBL gap feeding `(H2)`.

---

## 9. Files and reproduction

- `src/interval_core.py` - outward-rounded dyadic interval arithmetic.
- `src/su2_core.py` - Bessel ratio recursion, `q_N`, `q_N(π)`, `δ_N`/`ε_N` enclosures, geometric majorants, monomial→Bernstein→de Casteljau positivity certification.
- `src/run_certs.py` → `logs/certs.log`, `tables/certificates.json` - Bernstein/δ certificates (β=5..120; β=200 killed under load).
- `src/q_pi_witness.py` → `logs/pi_witnesses.log`, `tables/pi_witnesses.json` - negative witnesses for all 12 couplings.
- `src/square_wave.py` → `logs/square_wave.log` - positivity-only counterexample rational bounds and toy positivity failure.
- `src/theorem_checks.py` → `logs/theorem_checks.log` - exact identities, volume schedules, product norm table, analytic-strip check.
- `src/test_core.py` - early checks (β=10, N=22).

Run (from `the working archive`): `python3 square_wave.py`; `python3 q_pi_witness.py`; `python3 theorem_checks.py`; `python3 run_certs.py` (heavy at β≥120; β=200 optional).

---

## 10. Labels (final; no repetition)

**PROVED:** Theorem 1; exact finite-volume TV inequality and threshold identity; product exact norm and Hellinger lower bound; square-wave coefficient bounds and no-go quantifier; analytic and `C^k` tail bounds; certified rational positivity/negative witnesses listed in §6. **PROVED-CONDITIONAL:** volume-aware degree inversion using Debye asymptotics. **NUMERICAL:** β=200 upper positivity; ancillary comparisons. **COUNTEREXAMPLE:** positivity-only uniform tail rate failure; toy positive `q` with negative `q_1`; product-law volume-uniform constant failure. **OPEN:** actual 4D SU(2) Wilson `(H2)`, uniform analytic-strip/fibre `(UAD)` for intermediate non-Wilson tower laws, coupled 4D fixed-N TV growth, mass gap.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
