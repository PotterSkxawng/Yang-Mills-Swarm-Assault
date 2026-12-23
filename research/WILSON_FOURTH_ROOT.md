# Certified positive non-Wilson 4th convolution root of the SU(2) Wilson single-plaquette law at β=1/10

**Role:** Campaign C14, Proof/Breach 2
**Deliverable type:** exact theorem + certified rational computation + counterexample to backward Wilson-rigidity under blocking.
**Reproduction:** pure Python 3 stdlib, `python3 checks.py` → `checks.log` (`ALL this report CHECKS PASSED`; no floating point enters any PASS decision).

---

## 0. Result at a glance

Let `ν0` be normalized Haar measure on SU(2), `x = cos θ ∈ [-1,1]`, and let
`U_n(x) = sin((n+1)θ)/sin θ` (`n = 0,1,2,…`, doubled spin; `U_n(1)=n+1`) be the SU(2)
characters, orthonormal in `L²(ν0)`. For a central probability measure `μ` on SU(2) put
`r_n(μ) = (1/(n+1)) ∫ U_n dμ` (`n ≥ 0`, `r_0=1`). The single-plaquette Wilson law
`μ_β ∝ exp(β cos θ) dν0` has

\[
r_n(\mu_\beta)=f_n(\beta)=\frac{I_{n+1}(\beta)}{I_1(\beta)} .
\]

**Theorem (positive non-Wilson 4th root of Wilson at β0=1/10; `PROVED`).**
Set `β0 = 1/10` and define

\[
r_n^* := f_n(\beta_0)^{1/4} = \left(\frac{I_{n+1}(1/10)}{I_1(1/10)}\right)^{1/4}\quad(n\ge1),
\qquad
q_*(x):=1+\sum_{n\ge1}(n+1)r_n^*\,U_n(x).
\]

1. **(Positivity, exact rational certificate.)** `q_*(x) ≥ 51448334417363/268435456000000 = 0.191659981… > 1/10` for every `x ∈ [-1,1]`. Hence `dμ_* := q_* dν0` is a central probability measure on SU(2) with strictly positive continuous density, and its character ratios are exactly `r_n(μ_*)=r_n^*`.
2. **(Non-Wilson.)** There is **no** real `β1` with `r_n^* = f_n(β1)` for all `n ≥ 1` (proof in §1.3). Thus `μ_*` is a positive absolutely continuous central law that is not a Wilson single-plaquette law.
3. **(Exact convolution root.)** The 4-fold convolution satisfies `μ_*^{*4} = μ_{β0}` as probability measures on SU(2).
4. **(Wilson-invariant sign flip.)** With `W_n(r) := (n+1)r_n(r_n-r_{n+2})-(n+2)r_{n+1}(r_{n-1}-r_{n+1})` (the single-plaquette Wilson-recurrence defect), exact rational interval arithmetic gives
   `W_1(μ_*) ∈ [-0.089149794840, -0.089149794748] < 0`, while `W_1(μ_*^{*4}) = W_1(μ_{β0}) = 0` and `W_n > 0` for `μ_*` is not needed; sign is strictly negative at `n=1`.
5. **(Openness.)** By continuity in `β` and the same uniform tail bound, positive non-Wilson `p=4` convolution roots of `μ_β` exist for every `β` in an open neighborhood of `1/10`.

**Consequence for intermediate-law rigidity.** The character-RG / 4-fold convolution (blocking) map `r ↦ r^{4}` on positive central class laws is **not injective and does not preserve non-Wilsonness backwards**: a positive non-Wilson law with `W_1<0` maps *exactly* onto the Wilson curve at `β0=1/10`. Any statement of the form “a blocked law is Wilson only if the source law was Wilson” (or “non-Wilson is preserved by the blocking map” in the backward direction) is false already in the single-plaquette positive-measure class. This is consistent with, and complements, the forward-direction statement that the blocked law of a Wilson source is non-Wilson (`W_1^{(2)}>0`): the map is non-injective and can move both into and out of the Wilson curve.

**Scope.** This is a `PROVED` exact single-plaquette SU(2) class-measure theorem and rational certificate at `β0=1/10`. It is not an actual 4D SU(2) Wilson lattice/continuum estimate, not an `(H2)` proof, and not a mass-gap claim.

---

## 1. Proof

### 1.1 Character/Fourier conventions (self-contained)

For SU(2), irreducible characters are `U_n(cos θ)` with `U_n = χ_{n/2}` (doubled spin `n`, dimension `n+1`) and are orthonormal in `L²(SU(2))`: `∫ U_n U_m dν0 = δ_{nm}`. A central probability measure `μ` has scalar Fourier transform on the spin-`n/2` irrep equal to
`μ̂_n = (1/(n+1)) ∫ U_n dμ = r_n(μ)` (since `tr π_n(g) = U_n(g)`). Consequently:
- If `dμ = q dν0` with `q = Σ_{n≥0} a_n U_n ∈ L¹(ν0)`, then `∫ U_n dμ = a_n`, so `r_n = a_n/(n+1)`; conversely nonnegative `q` with constant coefficient `1` defines a probability measure with these ratios.
- Fourier transforms of central measures multiply under convolution: `(μ*ν)ˆ_n = μ̂_n ν̂_n`, hence `(μ^{*4})ˆ_n = r_n^4`.
- Fourier transforms determine a measure on compact SU(2) (Peter-Weyl completeness, or density of characters in continuous class functions).

For `μ_β ∝ e^{βx} dν0`, the expansion `e^{βx} = Σ_{n≥0} c_n U_n(x)` has `c_n = 2I_{n+1}(β)/β`; hence `r_n(μ_β)=c_n/c_0=I_{n+1}(β)/I_1(β)=f_n(β)`. (Check `n=1`: `f_1(β)~β/4 = ∫ x(1+βx)dν0`, matching `E_μ[x]`.)

### 1.2 Positivity certificate (§0.1, exact)

We certify `q_* > 0` without using floating point:
1. **Bessel bounds.** For `x=1/10` and `0 ≤ m ≤ 14`, the positive power series
   `I_m(x)=Σ_{k≥0}(x/2)^{m+2k}/(k!(m+k)!)` is truncated at `K=12` with exact rational partial sum and geometric tail (`r = x²/(4(K+1)(m+K+1)) < 1`). This gives rational `[L_m,U_m]` containing `I_m(1/10)`, in particular `L_1 ≥ 1/20`.
2. **Ratio and fourth-root intervals.** For `1 ≤ n ≤ 12`, `f_n ∈ [L_{n+1}/U_1, U_{n+1}/L_1]`; exact dyadic binary search (`2^{-36}` grid) gives rationals `r_n^L ≤ r_n^* ≤ r_n^U` verified by `(r_n^L)^4 ≤ f_n^L ≤ f_n^U ≤ (r_n^U)^4`. Put `a_n=(n+1)r_n^*` and midpoint dyadic coefficients `a_n^mid` with denominator `2^{36}` inside `[a_n^L,a_n^U]`.
3. **Bernstein lower bound.** With `q_N(x) = 1+Σ_{n=1}^{12} a_n^mid U_n(x)` (converted exactly from Chebyshev-U to monomial then to Bernstein basis on `[-1,1]` via `x=2t-1`, `t∈[0,1]`), all 13 Bernstein coefficients are at least
   `b_min = 6587281295/34359738368 = 0.191715117980…`. Since Bernstein basis functions are nonnegative and sum to 1, `q_N(x) ≥ b_min`.
4. **Perturbation and tail.** Because `sup_{[-1,1]}|U_n| ≤ n+1`, replacing the true `a_n` by `a_n^mid` costs at most
   `width = 409/34359738368 = 1.190×10^{-8}`.
   For `n ≥ 13`, using `I_{n+1}(x) ≤ 2(x/2)^{n+1}/(n+1)!`, `I_1(x) ≥ 1/20` and `40^{1/4}<3`,
   `r_n^* ≤ 3(1/20)^{(n+1)/4}((n+1)!)^{-1/4}`. Writing `T_n = 3(n+1)^2(1/20)^{(n+1)/4}((n+1)!)^{-1/4}`, one has for `n ≥ 13`
   `T_{n+1}/T_n = ((n+2)/(n+1))^2 20^{-1/4}(n+2)^{-1/4} < 1/3`
   (verified with exact rational inequalities `500^4<14!`, `4^2<20`, `(12/25)^4>1/20`, `(3/5)^4>1/15`, and `(15/14)^2(12/25)(3/5)<1/3`). Hence
   `Σ_{n>12}(n+1)^2 r_n^* ≤ T_13/(1-1/3) < 441/8000000 = 5.512×10^{-5}` (using `20^{-1/2}<1/4`, `(14!)^{-1/4}<1/500`).
5. Therefore for all `x∈[-1,1]`:
   \[
   q_*(x)\ge b_{\min}-\text{width}-\text{tail}
   =\frac{51448334417363}{268435456000000}=0.191659981077\ldots>0.
   \]
All listed rational identities and inequalities are checked in `checks.py` using `fractions.Fraction`.

### 1.3 Non-Wilson proof

For any fixed `β1 ≠ 0`, `|f_n(β1)| ~ C_{β1}(|β1|/2)^n/(n+1)!` as `n→∞` (with alternating sign for `β1<0`), whereas
`r_n^* ~ C_0(β0/2)^{n/4}/((n+1)!)^{1/4}` (`C_0>0`). Thus
\[
\frac{|f_n(\beta_1)|}{r_n^*}\ \sim\ \text{const}\cdot
\frac{(|\beta_1|/2)^n}{(\beta_0/2)^{n/4}\,((n+1)!)^{3/4}}\longrightarrow 0
\]
super-exponentially for every real `β1≠0`; for `β1<0` the signs of `f_n` alternate while `r_n^*>0`, and for `β1=0` `f_n=0` for `n≥1` while `r_1^*>0`. Hence no `β1` matches all `r_n^*`.

### 1.4 Exact convolution root and W₁ sign flip

By §1.1, `(μ_*^{*4})ˆ_n=(r_n^*)^4=f_n(β0)=μ̂_{β0,n}` for all `n`, so `μ_*^{*4}=μ_{β0}` by Fourier uniqueness. The interval computation using `r_n^* ∈ [r_n^L,r_n^U]` in `W_1(r)=2r_1^2-2r_1r_3-3r_2+3r_2^2` gives the strictly negative interval in §0.4; for `μ_{β0}`, `W_1=0` by the exact Wilson Bessel recurrence (`f_{n-1}-f_{n+1}=(2(n+1)/β)f_n`, equivalently the standard SU(2) single-plaquette identity).

---

## 2. Red-team audit

- **No convention/factor error in `f_n`.** `U_n` normalized by `∫U_n² dν0=1`, `I_1` denominator; `f_1~β/4` matches `E_{μ_β}[cosθ]=β/4+O(β³)`. The `(n+1)` in `a_n=(n+1)r_n` is the dimension (= Plancherel weight) and is required for `∫U_n q dν0=a_n`. A test with the wrong normalization would fail `q(-1)=0.1917` vs `1+Σ...`.
- **No hidden assumption of density.** Positivity of `q_*` is proved, not assumed; `q_*` is continuous because `r_n^*≤3(1/20)^{n/4}((n+1)!)^{-1/4}≤(n+1)^{-K}` for every `K` (factorial-root decay).
- **No floating point in certificates.** Bessel intervals, fourth-root comparisons, Bernstein conversion, tail/ratio bounds, and the `W_1` interval all use exact `Fraction` integer arithmetic; floats appear only in printed diagnostics. The margin `0.19166` is more than twice the crude perturbation/tail budget, so independent re-runs with different `bits`/`N` agree.
- **No overclaim of 4D Wilson.** The measure `μ_*` is a single-plaquette SU(2) class probability law at `β0=1/10`; it is not asserted to equal a blocked 4D Wilson marginal (whose higher correlators are different). Only the abstract single-plaquette character-coefficient obstruction/construction is proved.
- **Consistency with prior wave.** This does not contradict the forward result that the blocked law `r_n→r_n^4` of a Wilson source has `W_1>0` (it is non-Wilson): the map is non-injective, and here a non-Wilson source with `W_1<0` maps exactly to Wilson. The two statements together show that neither direction of a naive “Wilson iff source Wilson” rigidity holds for blocking.

---

## 3. Consumer bridge / failure points

- **Intermediate-law / Wilson-rigidity constraint:** any tower or single-plaquette argument that treats the blocking map as preserving the Wilson/non-Wilson dichotomy in the backward direction fails at `β=1/10` by the explicit positive law `μ_*`. Conversely, forward blocking of Wilson is non-Wilson, so the Wilson curve is neither forward- nor backward-invariant along the blocking dynamics; `W_n` remains a classifier of a law, not a morphism invariant on blocked towers.
- **What remains open / unproved:** the extent of the root window in `β` (we certify an open neighborhood of `1/10`; numerical scans show `q_*(-1)>0` up to `β≈5` and negativity setting in at larger `β` near 12-16, `NUMERICAL`, not a theorem); the analogous construction for the actual 4D SU(2) blocked intermediate laws and for all-chaos SDPI constants in interacting character models remains `OPEN`. No actual 4D SU(2) Wilson estimate or mass-gap input is supplied.

---

## 4. Labels and reproduction

- `PROVED`: §§1.1-1.4: positivity certificate at `β0=1/10`; non-Wilsonness; `μ_*^{*4}=μ_{β0}`; `W_1(μ_*)<0`; local openness in `β`.
- `COUNTEREXAMPLE`: exact positive non-Wilson 4-fold convolution preimage of the Wilson curve at `β0=1/10`, refuting backward Wilson-preservation of 4-fold convolution.
- `NUMERICAL`: large-β sign-change location of `q_*(-1)` (diagnostic only).
- `OPEN`: actual 4D SU(2) Wilson tower versions and interacting-lattice all-chaos SDPI bounds.

Files: `REPORT.md` (this report), `checks.py` (exact rational certificate and all checks), `checks.log` (captured run). Run from the slot directory: `python3 checks.py`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
