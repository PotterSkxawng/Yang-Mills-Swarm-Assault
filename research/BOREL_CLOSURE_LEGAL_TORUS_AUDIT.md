# Borel-product closure, hypergeometric zeros in the Borel disk, and legal-torus `t=2` audits

**Campaign:** C09 (exact series, Borel analytic structure, legal-torus singularities) - Adversarial/Red-Team 3
**Labels used strictly:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`.

All exact statements below are finite algebra, exact rational formal-series arithmetic, or finite-dimensional complex analysis. No actual 4D SU(2) Wilson existence, mass-gap, or `(H2)` theorem is claimed; the legal-torus `t=2` membership question for SU(2) remains `OPEN`.

---

## 0. Verdict at a glance

1. **`PROVED` (independent exact recomputation): β⁴…β¹⁶ coarse-activity coefficients and cost≤16 Borel log coefficient are correct.** Recomputing the ratio series `R=I₂/I₁`, `ρ₁=3I₃/I₁`, `ρ_{3/2}=4I₄/I₁` in exact rational arithmetic from the six all-half support terms plus the two mixed cost-16 families gives
   `E_c1(β)=β⁴/128−β⁶/768+β⁸/1536+509β¹⁰/1105920−165277β¹²/849346560+1515833β¹⁴/11890851840−3427667β¹⁶/11415217766400+O(β¹⁸)`,
   with `E_lim(t=2)=−π C_log = 8372560/π` (area 4/8/10/12/14/16: `16,512,13440,14784,637952,7683584`; mixed A/B: `11520,10752`, all in units of `1/π`). The inherited constants are confirmed without correction.

2. **`COUNTEREXAMPLE` (to the zero-free denominator rationale) + `PROVED` repaired closure theorem.** The zero-balanced hypergeometric Borel transforms
   \[
   B_\nu(t):=\mathcal B S_\nu(t)={}_2F_1\!\left(\nu+\tfrac12,\tfrac12-\nu;1;\tfrac t2\right),\qquad S_\nu=\text{normalized }I_\nu,
   \]
   are **not zero-free in `|t|<2`**: `B_1` has a positive real zero `t=1.652229532…`, `B_2` has zeros `0.627657091…, 1.903776130…`, and `B_\nu` has `ν` positive zeros in `(0,2)` for `ν=1,…,5` (values below; `NUMERICAL` bisection + argument-principle winding counts). Hence any proof of “analytic in `|t|<2` for ratios `S_μ/S_ν`” that relies on a zero-free denominator Borel transform is invalid. The conclusion is nevertheless true and is proved here by a **convolutional closure theorem**: if the Borel transforms of `f,g` are analytic in `|t|<R` and `g(0)≠0`, then `\mathcal B(f/g)` is analytic in `|t|<R`. Consequently every finite product/ratio of `ρ_{n/2}=(n+1)S_{n+1}/S_1` used in the graph expansion is analytic in `|t|<2`, with the stated leading-log coefficient at `t=2`; a naive pointwise quotient would instead predict a pole at `t=1.65223…` inside the disk.

3. **`PROVED` (legal-torus strengthening, real U(1) nonzero-flux sector) + minor erratum in the 2D U(1) classification.** On an `L⁴` torus any real U(1) critical configuration with nonzero topological flux `n_{μν}≠0` in any plane has action `A ≥ 8 n_{μν}² ≥ 8`; hence no real U(1) critical value `2` occurs in a nonzero-flux sector (in particular constant fluxes are not needed for this exclusion). In 2D, torus integrability imposes row **and** column product constraints separately, stronger than the single global relation used in the inherited “complete 2D U(1) classification”; the latter is incomplete as a classification, although the action lower bound `A≥2/L²+` survives, so the conclusion “no 2D U(1) critical value `2/L²` for `L≥2`” remains valid.

4. **`PROVED` toy counterexample to “only a critical value at 2 creates t=2”.** Rescaling a single-plaquette action by `1/2` moves its critical value to `t=1`; a product of two independent such plaquettes has Borel convolution singularities at `t=2` although the only nonzero critical value of the product action is `1` (and sums like `1+1=2`). Thus nonlinear H2 operations can generate `t=2` from lower singularities even if no critical value equals `2`; the inherited warning is sharpened by an explicit exact value.

5. **Remaining `OPEN` items:** the full 4D SU(2) legal-torus complex or non-`{0,π}` real critical value at `2`; atypical-value/pinch exclusion at `2`; all-order cancellation of the `t=2` branch in the exact finite-torus weak-coupling series; and actual Wilson `(H2)`. No absence or persistence theorem for the full legal-torus SU(2) singularity is claimed.

---

## 1. Exact series and Borel-coefficient audit (`PROVED`)

Write `R(β)=I₂(β)/I₁(β)`, `ρ_{1/2}=2R`, `ρ_1=3I₃/I₁`, `ρ_{3/2}=4I₄/I₁`, with the strong-coupling normalization `ρ_j=(2j+1)I_{2j+1}/I₁=(2j+1)S_{2j+1}/S_1`. Exact `Fraction` expansion of each ratio from its Bessel power series and substitution into the support table
\[
E_{c1}=\tfrac18\rho_{1/2}^4+\tfrac18\rho_{1/2}^8+\tfrac{21}{32}\rho_{1/2}^{10}+\tfrac{77}{512}\rho_{1/2}^{12}+\tfrac{89}{64}\rho_{1/2}^{14}+\tfrac{15007}{4096}\rho_{1/2}^{16}
+\tfrac{10}{81}\rho_{1/2}^4\rho_1^6+\tfrac{3}{256}\rho_{1/2}^{13}\rho_{3/2}
\]
gives the exact coefficients of §0 item 1. The leading Borel-log rule at `t=2`,
\[
C_{\log}(t=2)=-\frac{2N_{\rm odd}}{\pi}\,c\prod_f(n_f+1),\qquad E_{\lim}:=-\pi C_{\log}=2N_{\rm odd}\,c\prod_f(n_f+1),
\]
is re-derived from the product/quotient value-and-log rules below: for `B_\nu` the log coefficient is `(-1)^{\nu-1}/π`, so `S_m/S_1` has `-2/π` for `m` even (`n=m-1` odd) and `0` leading for `m` odd; under convolution products the coefficient obeys `C(fg)=C_f g(0)+C_g f(0)` and quotients `C(f/g)=C_f/g(0)-f(0)C_g/g(0)^2`. Applying this to `ρ_{n/2}` (value `n+1`) yields the displayed formula. Cumulative cost≤16: `8372560/π`.

---

## 2. Zeros of `B_ν` inside the Borel disk and the correct product/ratio closure

### 2.1 Exact hypergeometric facts and numeric zeros

`B_\nu(t)=∑_{k≥0} b_k^{(ν)} t^k/k!` with `b_k^{(ν)}=(ν+1/2)_k(1/2-ν)_k/(k!2^k)` is the Borel transform of the normalized Bessel asymptotic series `S_ν(β)=∑ b_k^{(ν)}β^{-k}` (`S_ν(0)=1`). Its only finite singularity is the zero-balanced logarithmic branch at `t=2`; it is analytic on `|t|<2` but has zeros there:

| `ν` | positive real zeros of `B_ν(t)` in `(0,2)` |
|---:|---|
| 1 | `1.652229532`, |
| 2 | `0.627657091`, `1.903776130`, |
| 3 | `0.301729291`, `1.255466239`, `1.956364708`, |
| 4 | `0.174450987`, `0.806373221`, `1.551448547`, `1.975278709`, |
| 5 | `0.113077760`, `0.548210167`, `1.155672712`, `1.703724762`, `1.984125561`. |

Sign-bisection locates each zero to `<10^{-9}`; argument-principle winding numbers confirm `B_1` has one zero in `|t|<1.70`, `B_2` one in `|t|<0.90`, `B_3` three and `B_4` four in `|t|<1.99` (`NUMERICAL`; `checks.py` section C). In particular `B_1(1.65223…)=0`, so `B(S_1)` is not zero-free in `|t|<2`. Naive pointwise division `B(S_2)/B(S_1)` would have a pole at `t=1.65223…` inside the Borel disk; the true Borel transform of `R=S_2/S_1` does not (its high-order coefficient sequence `E_k=k2^k[z^k]R/k!` converges monotonically to `2/π`, e.g. `0.648986` at `k=80`, without the exponential growth `≈(2/1.65223)^k` such a pole would force).

### 2.2 Theorem (convolutional closure; `PROVED`)

Let `f(z)=∑_{k≥0}f_k z^k`, `g(z)=∑_{k≥0}g_k z^k` be Gevrey-1 formal series at `z=0` with `g_0≠0`, and Borel transforms `\hat f(t)=∑ f_k t^k/k!`, `\hat g(t)=∑ g_k t^k/k!`. If `\hat f,\hat g` are analytic in the disk `|t|<R`, then `\mathcal B(f/g)` is analytic in `|t|<R`.

**Proof.** Put `h=f/g`, `\hat h=\mathcal B h`. The standard derivative-convolution product rule (verified coefficient-wise: `\widehat{fg}=( \hat f*\hat g)'` with `(F*G)(t)=∫_0^t F(s)G(t-s)ds`) applied to `f=hg` and integrated from `0` gives
\[
\int_0^t \hat f(s)\,ds = (\hat h*\hat g)(t).
\]
Since `\hat g(0)=g_0≠0`, the convolution inverse `\hat g^{*-1}=g_0^{-1}∑_{n≥0}(-1)^n((\hat g-g_0)/g_0)^{*n}` exists and is analytic in `|t|<R`: on any compact disk `|t|≤r<R`, with `M=sup_{|t|≤r}|\hat g-g_0|<∞`, the `n`-fold convolution is bounded by `M^n |t|^n/n!` along the simplex (volume `|t|^n/n!`), so the series converges uniformly and absolutely. Therefore
\[
\hat h=\hat g^{*-1}*\Bigl(\int_0^\cdot\hat f(s)\,ds\Bigr)
\]
is analytic in `|t|<R` (the convolution of two functions analytic in `|t|<R` is analytic there, as the segment `0→t` stays in the disk). ∎

**Consequence (`PROVED`).** Each `B_\nu` is analytic in `|t|<2` (zero-balanced hypergeometric branch cut begins at `t=2`). Applying the theorem with `g=S_1` (value `1` at `0`), then products, shows every finite product of ratios `S_m/S_1` and hence every finite graph term `c∏_f ρ_{n_f/2}` has Borel transform analytic in `|t|<2`. The pointwise zeros in §2.1 are not singularities of the ratio Borel transforms; the closure statement in the report β¹⁶ report is therefore true, but it requires this convolutive argument rather than zero-freeness of `B_\nu`. The leading `t=2` log coefficient in §1 survives because the convolution inverse has its first singularity at the endpoint `t=2`.

---

## 3. Legal-torus `t=2` audits

### 3.1 4D real U(1) nonzero-flux lower bound (`PROVED`)

Let `a_e∈R/2πZ` be a real U(1) link configuration on an `L⁴` torus, `α_p∈(-π,π]` the principal plaquette angles. On any 2-torus slice `S` in a coordinate plane the link phases telescope, so `∑_{p∈S}α_p=2π n_S` with `n_S∈Z`; closedness of the curvature makes `n_S=n_{μν}` the same flux quantum on every parallel slice. If `n_{μν}≠0`, Cauchy-Schwarz on the `L²` plaquettes of a slice and `sin(x)≥2x/π` for `x∈[0,π/2]` give
\[
\sum_{p∈S}(1-\cos\alpha_p)=2\sum_{p∈S}\sin^2\frac{\alpha_p}{2}
 \ge \frac{2}{\pi^2}\sum_{p∈S}\alpha_p^2
 \ge \frac{2}{\pi^2}\frac{(2\pi n_{μν})^2}{L^2}
 =\frac{8n_{μν}^2}{L^2}.
\]
Summing over the `L²` parallel slices yields `A ≥ 8 n_{μν}² ≥ 8`. Hence no nonzero-flux real U(1) critical configuration on `L⁴` has action `2`. The zero-flux nonconstant 4D U(1) sector and the full SU(2) sectors remain unclassified (`OPEN`).

### 3.2 2D U(1) classification erratum (minor) and surviving bound

For 2D U(1) with rows and columns, integrability requires the product of plaquette phases along **each** row and **each** column to equal `1`, not only the single global product `z_+^m(-1)^{N_-}=1`. Thus the inherited statement that the equations screen “all 2D U(1) critical points” is incomplete (`PROOF SKETCH WITH GAPS` as a classification). The action conclusion is unaffected: for `m=0`, `A=L²`; for `m≠0`, `z_+^m=±1`, and with the parity constraint `m≡L² (mod 2)`, either `|m|≤L²−2`, giving `A=L²−κm≥L²−|m|≥2`, or `|m|=L²`, giving `A=L²(1−cos(2πk/L²))≥2L²sin²(π/L²)≥8/L²>2/L²` for `L≥2`. Hence no 2D U(1) critical value equals `2/L²`, so no 2D U(1) lift reaches 4D action `2`.

### 3.3 Toy convolution counterexample to “critical value 2 is necessary” (`PROVED`)

Let `A_λ(θ)=λ(1−\cosθ)` on a single SU(2) plaquette with `λ=1/2`; its only nonzero critical value is `λ·2=1`, and the Borel transform of its weak-coupling character ratio has a logarithmic branch at `t=1`. For two independent plaquettes the product observable has Borel transform given by the derivative-convolution of the two transforms, hence a branch at `t=1+1=2`, although the product action `A_{1/2}(θ_1)+A_{1/2}(θ_2)` has critical values `{0,1,2}`-the value `2` is not a critical value of either factor. This makes explicit that H2 products/ratios/logs can create a `t=2` singularity from lower singularities even when the bare action has no critical value `2`; exclusion of a `t=2` branch therefore requires the nonlinear convolution/zero analysis, not only the critical-value membership test.

### 3.4 What is not settled

For legal `L⁴`, `L≥8`, real SU(2) critical points outside `{0,π}`, complex critical values of `A_C`, atypical values/pinches at `2`, and exact cancellation of the `t=2` branch in the full finite-torus weak-coupling series are all `OPEN`. The nonzero-flux U(1) bound and the toy convolution mechanism above sharpen the obstruction bookkeeping but do not decide SU(2) legal-torus membership at `t=2`.

---

## 4. Reproducibility and final labels

- `checks.py` → `checks.log`: pure Python 3 stdlib, deterministic, reads no files, **29 PASS / 0 FAIL**; sections A (exact β⁴…β¹⁶ and Borel arithmetic), B (exact Borel coefficient sum), C (zeros of `B_ν` by 80-step bisection and winding numbers), D (product/quotient log rules and `E_lim` table).
- `REPORT.md`: this report.

**Labels:** exact β¹⁶/Borel recomputation `PROVED`; `B_ν` zeros `NUMERICAL` (bisection/winding) and `COUNTEREXAMPLE` to the zero-free rationale; convolutional closure theorem `PROVED`; 4D U(1) nonzero-flux lower bound `PROVED`; 2D U(1) classification correction `PROVED` (action bound survives); toy convolution mechanism `PROVED`; SU(2) legal-torus `t=2` membership, all-order cancellation, `(H2)`, and actual Wilson statements `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
