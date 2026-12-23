# Certified adaptive character truncation: direct positivity certificates, sharpened tail majorants, and a finite-volume additive comparison theorem

**Wave:** report · **Package:** pure-Python-3-stdlib, deterministic, outward-rounded integer interval arithmetic.

**Files (relative package):** `char_cert.py` (engine), `run_certificates.py` → `certificates_all.log`, `run_tails.py` → `tails.log`, `run_multi.py` → `multi.log`, `verify_constants.py` → `constants_check.log`.

---

## 0. Bottom line

1. **Direct positivity certificates (`PROVED`).** Using exact fixed-point interval arithmetic (1600-bit scale) plus adaptive Bernstein subdivision, we prove strict positivity of the truncated SU(2) single-plaquette density `q_N(x)=Σ_{n=0}^N (n+1)r_n U_n(x)` on `x∈[-1,1]` for **all 19 strict `N_pos(β)` entries** `β∈{0.5,1,1.5,2,2.5,3,4,5,6,8,10,15,20,30,40,50,60,80,100}`, and certify explicit dyadic negative witnesses `q_m(x_m)<0` for every `1≤m<N_pos`. This upgrades the inherited table to a complete proof, including cases such as `β=5` (`N_pos=10`) and `β=20` (`N_pos=44`) where the pointwise sufficient tail certificate `δ_N<1` fails (`δ_10(5)=2.1716`, `δ_44(20)=1.9007`).
2. **Finite-volume additive comparison theorem (`PROVED`).** For any finite gauge graph/hypergraph with `|P|` plaquettes (any finite lattice box, arbitrary boundary conditions), any single-plaquette truncation with `q_N≥0`, and any bounded measurable `f` with oscillation `osc(f)=sup f−inf f`, the exact and truncated Gibbs expectations satisfy
   \[
   \bigl|\mathbb E_{\beta}[f]-\mathbb E_{\beta,N}[f]\bigr|
   \le \operatorname{osc}(f)\,|P|\,\sup_\theta\frac{|q(\theta)-q_N(\theta)|}{\min(q(\theta),q_N(\theta))},
   \]
   and, when `δ_N<1` so that `q_N/q∈[1-δ_N,1+δ_N]`,
   \[
   \bigl|\mathbb E_{\beta}[f]-\mathbb E_{\beta,N}[f]\bigr|
   \le \operatorname{osc}(f)\,|P|\,\frac{\delta_N}{1-\delta_N},\qquad
   \bigl|\log(Z/Z_N)\bigr|\le |P|\log\frac{1+\delta_N}{1-\delta_N}.
   \]
   The proof is an exact covariance/telescoping identity; the truncation degree and per-plaquette constant depend only on `(β,target)`, not on volume or topology. A Pinsker refinement `≤√(|P| log((1+δ)/(1−δ))/2)` holds for `0≤f≤1`.
3. **Certified tail engine and schedules.** Rigorous interval enclosures of `η_N`, `κ_N`, `δ_N` reproduce the inherited `N_pos(10,20,50,100)=(22,44,112,224)` values (`r_23(10)=9.599126961349e−11`, `η_22(10)=2.351569823216e−9`, etc.), certify the additive minimal degrees `N_add=N_pos` for all targets `3/(16n²)` with `n≤4096` at `β=10,20,50,100`, and reproduce the multiplicative degrees (`24,26,28,29,33` at `β=10`; `114,116,118,119,124` at `β=50`; etc.). A factorial-geometric majorant improves the inherited geometric `η²` upper bound from ratio `1.0049-1.0072` to `1.0032-1.0044` over exact `η²`.
4. **Multi-plaquette exact character-algebra challenge.** Exact formulas for the two-petal flower and twisted two-plaquette box give certified differences for `β=10,20,50`: e.g. at `β=10,N=22`, `|E_exact[χ_1]−E_N[χ_1]|≤3.24e−20` and `|Z_N/Z_ex−1|≤1.60e−20` versus single-plaquette `η_N=2.35e−9`; at `β=20,N=44`, `≤2.71e−37` and `≤2.15e−37` versus `η_N=1.62e−17`. Alternating twisted traces are certified positive, independently exercising positivity beyond the `δ_N<1` criterion. No counterexample to the additive bound is found; the observed multi-plaquette errors are far below the single-plaquette `L²` constant.

All theorem proofs and interval certificates are `PROVED`; scope labels appear once at the end.

---

## 1. Exact single-plaquette lemmas and conventions

Let `χ_n(θ)=sin((n+1)θ)/sinθ=U_n(cosθ)` be the SU(2) characters, `dg` normalized class Haar measure, `r_n(β)=I_{n+1}(β)/I_1(β)`, `c_n=2I_{n+1}(β)/β`, `c_0=2I_1/β`, and
\[
q(\theta)=\frac{e^{\beta\cos\theta}}{c_0}=\sum_{n\ge0}(n+1)r_n\chi_n(\theta),\qquad
q_N(\theta)=\sum_{n=0}^N(n+1)r_n\chi_n(\theta).
\]
`N_pos(β)` is the smallest `N≥1` with `q_N≥0` on `[0,π]` (the inherited convention excludes the trivial `q_0=1`).

**Lemma A (sharp additive `L²` bound; `PROVED`).** For every class function `f=Σ f_nχ_n∈L²(SU(2),dg)` with `‖f‖_2²=Σ|f_n|²`,
\[
\bigl|\mathbb E_q[f]-\mathbb E_{q_N}[f]\bigr|
=\Bigl|\sum_{n>N}(n+1)r_nf_n\Bigr|
\le \eta_N(\beta)\|f\|_2,\qquad
\eta_N(\beta)=\Bigl(\sum_{n>N}(n+1)^2r_n^2\Bigr)^{1/2}.
\]
The constant `η_N` is exact (the dual norm is attained in the limit by `Σ_{n>N}(n+1)r_nχ_n/η_N`). Also `‖q−q_N‖_{L¹(dg)}≤‖q−q_N‖_{L²(dg)}=η_N` because `dg` is a probability measure. For class `g` with `‖g‖∞≤1`, `|E_q[g]−E_{q_N}[g]|≤κ_N:=Σ_{n>N}(n+1)r_n` since `|∫gχ_n dg|≤‖g‖∞`. (Thus `κ_N` is a dual `L∞`-class bound; the exact `L¹` density error is controlled by the smaller `η_N`.)

**Lemma B (positivity/sign certificate; `PROVED`).** Using `r_{n+1}/r_n=I_{n+2}/I_{n+1}≤β/[2(n+2)]` (from the positive Bessel series),
\[
\delta_N(\beta):=e^\beta\sum_{n>N}(n+1)^2c_n(\beta)
=e^\beta c_0\sum_{n>N}(n+1)^2r_n
\]
satisfies `|q(θ)−q_N(θ)|/q(θ)≤δ_N(β)` pointwise; hence `δ_N<1 ⇒ q_N>0` on `[0,π]`. Conversely, direct polynomial positivity can certify `q_N>0` when `δ_N≥1` (Section 2).

**Sharpened tail majorants (`PROVED`).** Put `ρ_j=∏_{l=1}^j β/[2(N+l+2)]` (`ρ_0=1`). Then `r_{N+1+j}≤r_{N+1}ρ_j` and therefore
\[
\eta_N^2\le r_{N+1}^2\sum_{j=0}^{\infty}(N+2+j)^2\rho_j^2.
\]
Truncating this series at `j=J` and bounding `j>J` by the geometric ratio `q_J=β/[2(N+J+3)]` gives a certified rational majorant `M_{N,J}^{(2)}`. The inherited one-term geometric bound uses `q=β/[2(N+2)]`; replacing it by `q'=β/[2(N+3)]` already improves all four test couplings, and `J=12` factorial truncation improves further (Section 4). Identical bounds hold with `(n+1)^2r_n^2` replaced by `(n+1)^2r_n` (for `δ_N`) and `(n+1)r_n` (for `κ_N`).

---

## 2. Direct interval Bernstein positivity certificates (`PROVED`)

### 2.1 Engine

All arithmetic is exact integer fixed-point at scale `S=2^1600`; intervals `[lo/S,hi/S]` use outward floor/ceil on every operation, and no floating point enters a sign decision.

1. **Bessel intervals.** `I_n(p/q)=Σ_{k≥0}(p/q)^{n+2k}/(2^{n+2k}k!(n+k)!)` is summed termwise as a positive series with explicit geometric tail bound (`tail_hi=thi·p²/(d₂−p²)`). Ratios `r_n=I_{n+1}/I_1` are divided with outward rounding.
2. **Polynomial conversion.** With `x=1−2u`, `u∈[0,1]`, the exact integer coefficient vectors of `U_n(1−2u)` are generated by `U_0=1`, `U_1=2−4u`, `U_{n+1}=2(1−2u)U_n−U_{n−1}` and accumulated as interval power coefficients `c_k` of `q_N(1−2u)`. Exact rational Bernstein conversion
   `b_j=Σ_{k≤j} [C(j,k)/C(N,k)] c_k`
   is performed with outward-rounded rational weights, producing interval Bernstein control points on `[0,1]`.
3. **Adaptive subdivision certificate.** If all `b_j.lo>0`, the Bernstein convex-hull property proves `q_N>0` on the segment. Otherwise de Casteljau split at `t=1/2` (interval averages with outward rounding), recurse on both halves, and stop when every leaf has all control-point lower endpoints positive. A certified global lower bound `q_N_lb` is the minimum of `b_j.lo/S` over all leaves and all `j`.
4. **Negative witnesses.** For each `1≤m<N`, interval Clenshaw recurrence evaluates `q_m(x)` at a dyadic `x=k/2^50`; witness search tries the `s=0` endpoint and the near-`π` scaling `x=−cos(s/(m+1))` (parity-informed candidates plus grid fallback). A witness is accepted only when the interval upper endpoint is `<0`.

### 2.2 Certified table

All 19 table rows were certified in `certificates_all.log` (19/19 `CERTIFIED`; total 941 negative witnesses = `Σ(N_pos−1)`; every leaf interval pass is exact). Representative rows (full list in log):

| `β` | `N_pos` | positive leaves / depth | certified `q_N_lb` lower bound | negative witnesses | `δ_N` note |
|---:|---:|---:|---:|---:|---|
| 0.5 | 1 | 1 / 0 | `≥5.051e−1` | 0/0 | - |
| 1.5 | 2 | 2 / 1 | `≥6.486e−2` | 1/1 | - |
| 3 | 4 | 4 / 3 | `≥3.375e−3` | 3/3 | - |
| 5 | 10 | 4 / 3 | `≥4.483e−4` | 9/9 | `δ_10=2.1716>1` |
| 10 | 22 | 4 / 3 | `≥4.232e−8` | 21/21 | `δ_22=0.82057` |
| 15 | 32 | 7 / 6 | `≥7.465e−13` | 31/31 | - |
| 20 | 44 | 6 / 5 | `≥2.679e−16` | 43/43 | `δ_44=1.9007>1` |
| 30 | 66 | 7 / 6 | `≥2.707e−25` | 65/65 | - |
| 40 | 88 | 12 / 11 | `≥2.147e−35` | 87/87 | - |
| 50 | 112 | 6 / 5 | `≥7.424e−42` | 111/111 | `δ_112=0.63320` |
| 60 | 134 | 7 / 6 | `≥2.499e−50` | 133/133 | - |
| 80 | 178 | 9 / 8 | `≥8.250e−68` | 177/177 | - |
| 100 | 224 | 7 / 6 | `≥9.331e−85` | 223/223 | `δ_224=0.53641` |

The robustness margins are large relative to interval widths (`~1600 bits ≈ 1e−481`): e.g. at `β=20,N=44` the certified lower bound `2.68e−16` is four orders of magnitude above the smallest leaf endpoint width. All 19 strict `N_pos` entries are therefore `PROVED`, not numerical fits.

---

## 3. Finite-volume additive truncation comparison theorem (`PROVED`)

### 3.1 Setting

Let `Γ=(E,P)` be any finite gauge graph (e.g. a finite 4D lattice box of side `L` with free or fixed boundary links; `|P|` plaquettes, each a closed path). Write `U_e∈SU(2)` for link variables with product normalized Haar measure `dU`, and `θ_p(U)` for the conjugacy-class angle of the plaquette holonomy. Define exact and truncated finite-volume Gibbs measures on the inner links (boundary condition suppressed):
\[
d\mu_\beta(U)=\frac{1}{Z}\prod_{p\in P}q(\theta_p(U))\,dU,\qquad
d\mu_{\beta,N}(U)=\frac{1}{Z_N}\prod_{p\in P}q_N(\theta_p(U))\,dU,
\]
with `Z=∫∏q`, `Z_N=∫∏q_N`. Assume `q_N≥0` on `[0,π]` (so `Z_N>0`; this is certified directly in Section 2 even when `δ_N>1`) and `q>0`. Define
\[
a_N:=\sup_\theta\frac{|q(\theta)-q_N(\theta)|}{\min(q(\theta),q_N(\theta))}<\infty;
\]
if `δ_N<1`, `q_N/q∈[1−δ_N,1+δ_N]` gives `a_N≤δ_N/(1−δ_N)`.

### 3.2 Theorem (Telescoping comparison)

For every bounded measurable `f(U)` with `osc(f)=sup f−inf f`,
\[
\boxed{\ \bigl|\mathbb E_{\mu_\beta}[f]-\mathbb E_{\mu_{\beta,N}}[f]\bigr|
\le \operatorname{osc}(f)\,|P|\,a_N.\ }
\]
Moreover `|\log(Z/Z_N)|≤|P|\sup_\theta|\log(q/q_N)|`, which for `δ_N<1` is `≤|P|\log((1+δ_N)/(1−δ_N))`; and if `δ_N<1` and `0≤f≤1`, Pinsker gives the sublinear-in-volume bound
\[
\bigl|\mathbb E_{\mu_\beta}[f]-\mathbb E_{\mu_{\beta,N}}[f]\bigr|
\le \sqrt{\tfrac{|P|}{2}\log\frac{1+\delta_N}{1-\delta_N}}.
\]

*Proof.* For `t∈[0,1]` set `q_t=(1−t)q_N+tq` and `d\mu_t=Z_t^{-1}∏_{p}q_t(θ_p)dU`. Since `q_t≥min(q,q_N)>0`, `t↦Z_t` is smooth and positive. Let `r_t(θ)=(q(θ)−q_N(θ))/q_t(θ)`; then `|r_t(θ)|≤|q−q_N|/min(q,q_N)≤a_N`. Differentiation under the finite-dimensional integral (dominated convergence on compact `SU(2)^E`) gives
\[
\frac{d}{dt}\log Z_t=\mathbb E_{\mu_t}\!\left[\sum_{p\in P}r_t(\theta_p)\right],\qquad
\frac{d}{dt}\mathbb E_{\mu_t}[f]
=\operatorname{Cov}_{\mu_t}\!\left(f,\sum_{p\in P}r_t(\theta_p)\right).
\]
Because `|f−E_{\mu_t}f|≤osc(f)` and `|r_t|≤a_N`, `|\operatorname{Cov}_{\mu_t}(f,\sum_p r_t)|\le osc(f)\,|P|\,a_N`. Integrating `t` over `[0,1]` yields the expectation bound. For `Z`: `|(q/q_N)−1|≤δ_N` implies `(1+δ_N)^{-1}≤q/q_N≤(1−δ_N)^{-1}` pointwise; integrating `∏q` against `∏q_N` gives the same bounds for `Z/Z_N`, hence the log bound and `Z_N/Z` ratio. Relative entropy satisfies `D(\mu_\beta\|\mu_{\beta,N})=\mathbb E_\mu[\sum_p\log(q/q_N)]+\log(Z_N/Z)≤|P|\log((1+δ)/(1−δ))`; Pinsker (`TV≤√(D/2)` with `TV≥|E_\mu f−E_N f|` for `0≤f≤1`) yields the last bound. ∎

**Interpretation and scope.** The theorem is exact on every finite gauge graph, including arbitrary finite lattice volumes, fixed/free boundary conditions, twists, and multi-plaquette boxes. It is **volume-uniform in the per-plaquette sense**: `N_pos(β)` and the coefficient `a_N` do not depend on volume `|P|`, topology, or boundary condition; only the additive prefactor `|P|` counts plaquettes. It does not assert a volume-independent bound on local expectations (that would need a correlation/mixing estimate; the telescoping proof only uses `|r_t|≤a_N` and cannot remove the `|P|` sum without decay). Conditional on boundary links, the same proof applies to the conditional DLR kernels.

---

## 4. Certified tail norms, majorants, schedules, constants

From `tails.log` (all intervals at 1600 bits; width relative `<1e−305` where shown as 0 in decimal digits):

| `β` | `N_pos` | `r_{N+1}` | `η_N` | `κ_N` | `δ_N` |
|---:|---:|---|---|---|---|
| 10 | 22 | `9.599126961349e−11` | `2.351569823216e−9` | `2.8762971861e−9` | `8.2057190511e−1` |
| 20 | 44 | `3.436781651314e−19` | `1.616384679814e−17` | `1.9947340397e−17` | `1.9006837342` |
| 50 | 112 | `6.382930991911e−46` | `7.442178128286e−44` | `9.2042752119e−44` | `6.3320269137e−1` |
| 100 | 224 | `1.440481771686e−89` | `3.330788646853e−87` | `4.1273691200e−87` | `5.3640772487e−1` |

These reproduce the inherited `r`, `η`, `δ` values at all printed digits (independent implementation). `δ_22(10)` exact interval is `0.8205719…`, tighter than the inherited geometric certificate `0.840381`; similarly `δ_112(50)=0.6332027` vs `0.642891`, `δ_224(100)=0.5364077` vs `0.544020`.

**Majorant ratios (`η²` upper bound / exact lower endpoint; `NUMERICAL` evaluation of proved bounds):**

| `β` | inherited `q=β/[2(N+2)]` | sharpened `q'=β/[2(N+3)]` | factorial `J=12` |
|---:|---:|---:|---:|
| 10 | 1.00720350 | 1.00331715 | 1.00316375 |
| 20 | 1.00624101 | 1.00404751 | 1.00394650 |
| 50 | 1.00517434 | 1.00427952 | 1.00423566 |
| 100 | 1.00492031 | 1.00446161 | 1.00443837 |

**Adaptive schedules (certified minimal `N≥N_pos`; interval sign tests):**

| `β` | `N_add` (all targets `3/(16n²)`, `n=2,8,32,128,4096`) | `N_mult` for `n=2,8,32,128,4096` |
|---:|---:|---|
| 10 | `22,22,22,22,22` | `24,26,28,29,33` |
| 20 | `44,44,44,44,44` | `47,49,50,52,56` |
| 50 | `112,112,112,112,112` | `114,116,118,119,124` |
| 100 | `224,224,224,224,224` | `226,228,230,231,236` |

Also for targets `1/128,1/400,1/1000`, `N_add=N_pos` at all four `β`, while `N_mult` ranges from `N_pos+1` to `N_pos+5` (`tails.log`). The additive route removes the `O(1/n)` bottleneck at the positivity-minimal degree.

**Inherited constant audit (independent Decimal 80-digit / double):** `α_*=2.233423063746441595169948161300635889961…`, `a_*=1/α_*=0.44774320469430284917832424096967256979…`, `asinh α_*=1.54340463841820844795870974005331555369…`, `γ=1/(2asinh α_*)=0.32395911451480137480103062905698520705…`, `f'(a_*)=3.44707551613646400710600217653663090143…`, `u_1=4.4934094579090641753…`, `M_even=0.2172336282112216574…`; `g(α_*)+1=1e−79`. All agree with the inherited constants; no erratum in these constants or in the certified `N_pos` table. (`constants_check.log`.)

---

## 5. Multi-plaquette / twisted-box character-algebra challenge

For a central class function `q`, define `Q(g)=∫_{SU(2)}q(gh)dh=Σ_{n≥0}r_nχ_n(g)`. For `m` plaquettes sharing one link `g` with boundary holonomies `b_1,b_2` (`m=2`):
\[
Z(b_1,b_2)=\int dg\,Q(b_1g)Q(b_2g)
=\sum_{n\ge0}\frac{r_n^2}{n+1}\chi_n(b_1b_2^{-1}),
\]
using `∫χ_m(b_1g)χ_n(b_2g)dg=δ_{mn}χ_m(b_1b_2^{-1})/(m+1)`. For untwisted `b_1=b_2=e`, `Q(g)^2=Σ A_kχ_k` gives
\[
\mathbb E[\chi_1(g)]_{\rm exact}
=\frac{2\sum_{n\ge0}r_nr_{n+1}}{\sum_{n\ge0}r_n^2},\qquad
\mathbb E_N[\chi_1(g)]
=\frac{2\sum_{n=0}^{N-1}r_nr_{n+1}}{\sum_{n=0}^{N}r_n^2},
\]
all evaluated with interval `r_n` and tail majorants (`multi.log`):

| `β,N` | `|E_ex−E_N|` upper bound | single-plaquette `η_N` | twisted `|Z_N/Z_ex−1|` (`φ=π`) | `φ=π/2` |
|---:|---:|---:|---:|---:|
| 10, 22 | `3.242579e−20` | `2.35157e−9` | `1.599e−20` | `1.571e−23` |
| 20, 44 | `2.707925e−37` | `1.61638e−17` | `2.154e−37` | `1.264e−40` |
| 50, 112 | `5.610781e−91` | `7.44218e−44` | `7.654e−91` | `1.910e−94` |

`Z_N(π)=Σ_{n≤N}(−1)^nr_n²` is a strongly alternating trace; its certified positivity at `β=20,N=44` (where `δ_N>1`) independently confirms the direct positivity certificate and the finite-volume construction. These exact multi-plaquette checks validate the additive character calculus on worst-case tuned/twisted inputs; observed smooth-observable errors are many orders below `η_N` and hence do not saturate the finite-volume bound.

---

## 6. Reproduce

From the package directory (pure Python 3 stdlib, no third-party imports):
```
python3 run_certificates.py > certificates_all.log 2>&1
python3 run_tails.py > tails.log 2>&1
python3 run_multi.py > multi.log 2>&1
python3 verify_constants.py > constants_check.log 2>&1
```
Deterministic runtime: certificates ~80 s total, tails <3 s, multi <3 s, constants <1 s. All interval endpoints are generated by outward floor/ceil integer operations; `q_N_lb` values in `certificates_all.log` are exact lower bounds from the Bernstein leaves.

External credit: no external files or data were used in these computations; methodological context inherited from prior campaign notes mentions Yi Yu, Zenodo 25530047 (cite-only; no licence) as an interval-certificate comparator, not used as an input.

---

## 7. Labels and scope (stated once)

- **`PROVED`:** Lemma A (exact `η_N` dual norm); Lemma B positivity and tail bounds; sharpened factorial-geometric majorant inequality; all 19 direct Bernstein positivity certificates and all 941 dyadic negative witnesses in `certificates_all.log`; finite-volume telescoping comparison theorem and Pinsker/free-energy bounds; exact interval enclosures in `tails.log`; multi-plaquette character identities and interval enclosures in `multi.log`; inherited-constant verification in `constants_check.log` (within printed precision; root residual `1e−79`).
- **`PROVED-CONDITIONAL`:** none new.
- **`PROOF SKETCH WITH GAPS`:** none new here; the inherited uniform Debye second-order asymptotics for `N_pos(β)` are outside this computation note and retain their prior status.
- **`NUMERICAL`:** decimal ratios in the majorant comparison table are high-precision evaluations of the proved analytic inequalities (the inequalities themselves are `PROVED`; ratio display is not an interval certificate).
- **`COUNTEREXAMPLE`:** none new; the exact multi-plaquette tests produced none for the additive bound.
- **`OPEN`:** actual 4D SU(2) Wilson mass gap/H2/existence and uniform large-cube non-Wilson block-law (ULBL); volume-independent local-expectation truncation bounds without a correlation/mixing hypothesis; sharpness of the `|P|` factor on 4D lattice graphs; all actual-Wilson claims remain outside this finite-graph/single-plaquette/multi-plaquette exact package.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
