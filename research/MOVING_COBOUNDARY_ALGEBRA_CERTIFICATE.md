# Machine-Checkable Algebraic Core for Literal L10 / (E1) / (SI+), Moving Coboundaries, Transients, and Forcing

## Integrator card

- **Exact claims and labels.**
  1. **PROVED (machine-checkable symbolic certificate).** Over exact multivariate rational functions in ℚ: the unnormalized moving-CFN substitution identity (7 variables, numerator polynomial identically zero); the forced-CFN sign identity showing the forcing term enters as `−ε/u'` (7 variables); the stationary quadratic coboundary identity `a(λδ)−a(δ)=ℓδ+Qδ²` (4 variables); and the nonlinear-`F` truncation telescoping identity for `F(x)=λx+μx²`, `c(x)=ℓx+Qx²` for `N=1..4` (5 variables). `MOVING_COBOUNDARY_ALGEBRA_CERTIFY.py` clears denominators symbolically and verifies the numerator polynomial is zero (not sampling).
  2. **PROVED (proof in §2; exact finite rational checks).** Scalar affine-quadratic moving-coboundary classification: bounded `a_k(δ)=α_k+β_kδ+γ_kδ²` solving `a_{k+1}(λδ)−a_k(δ)=b_k+ℓ_kδ+q_kδ²−B` exists iff the centered partial sums `S_N=Σ_{k<N}(b_k−B)` are bounded; `β,γ` are explicit future-tail geometric sums; `B` is unique and equals the Cesàro mean.
  3. **PROVED (proof in §3; exact extremal certificate).** Sharp Abel lemma `|Σ_{j<N} ε_j/v_j| ≤ 2M/v_{N−1}−M/v_0 ≤ 2M/h` for decreasing positive `v` and partial sums bounded by `M`, with the extremal sequence attaining equality (`ε_0=−M, ε_{N−1}=2M`).
  4. **PROVED (proof in §4; exact rational certificate).** Normalized `a_k(0)=0` obstruction in the alternating model: forced `θ_k(0)=B−c_k(0)` has `max(|B−3/10|,|B−4/5|)≥1/4` for every `B`, equality at `B=11/20`; the unnormalized rescue `a_k(δ)=α_k−δ/2`, `α_even=0`, `α_odd=−1/4` solves the coboundary exactly and violates `a_k(0)=0` only at odd `k`.
  5. **PROVED (model class; proof in §5; exact checks).** Saturated transient model `R_{k+1}=R_k/2+1`, `R_0=0`, `R_*=2`, `c₂(R)=B_L−2+R`: `δ_k=−2·2^{−k}`, `c_{2,k}=B_L−2^{1−k}`, `inf_B sup_k |c_{2,k}−B|=1` attained at `B=B_L−1`, partial sums `Σ_{k<N}2^{1−k}=4(1−2^{−N})<4`, and weighted bound `≤4/h` when `u_k≥h`.
  6. **NOT CERTIFIED / PAPER OR CONDITIONAL.** The analytic inequality bounds of the moving-CFN theorem (explicit `C_v` with log powers), Proposition S rate frontiers, tube-uniformity counterexample, and `L_min` clause necessity remain paper/model-class statements not machine-certified here. All actual 4D SU(2) Wilson statements (`(SI+)`, `(E1)`, literal L10, `B_eff≤B_L`/`=B_L`, transient constancy) remain **OPEN**.
- **Scope.** Exact difference-equation, algebraic-identity, and finite-rational statements plus model-class counterexamples; no actual-Wilson proof, no mass-gap claim.
- **Constants.** `c_G=11/(3π²)=0.371511006688…`, `c_*=17/(3π⁴)=0.0581738994…`, `γ₂=c_*/c_G²=51/121` exact rational; `B_L/A_L=17/(11π²)`; `A_L(3),B_L(3),A_L(13),B_L(13)` reproduce to 14 digits. All rational identities use exact `Fraction` arithmetic; decimal constants are display-only numerical checks.
- **Files.** `MOVING_COBOUNDARY_ALGEBRA_CERTIFY.py` (pure Python 3 stdlib, deterministic, reads no external data; symbolic polynomial + exact rational checks), `MOVING_COBOUNDARY_ALGEBRA_CERTIFY.log` (transcript, `SUMMARY PASS=73 FAIL=0`), and this report.
- **One-line public summary.** An exact symbolic/rational certificate for the algebraic core of the moving-coboundary classification, sharp Abel lemma, normalization and forcing-sign errata, and saturated transient model, with no actual-Wilson claim.
- **Opening exploited.** Prior scalar affine-quadratic moving-coboundary classification, sharp Abel lemma, normalization erratum and alternating rescue, saturated transient minimax model, and forcing sign erratum.
- **Ledger items moved.** Moving-CFN exact scalar classification and `B` uniqueness; normalization/sign errata; sharp Abel constant; transient separators; forcing sign.

## 1. What the machine-checkable certificate verifies

`MOVING_COBOUNDARY_ALGEBRA_CERTIFY.py` works in the field of rational functions ℚ(x₁,…,xₙ) represented as pairs of sparse multivariate polynomials with `Fraction` coefficients. Two rational functions are equal as rational functions iff the cross-difference numerator is the zero polynomial; the script prints `PASS` only when the resulting polynomial dictionary is empty. This is a rigorous universal algebraic verification over ℚ (and hence over any characteristic-zero field), not point sampling. Sections:

- **A** constants/identities: `γ₂=51/121` by exact rational cancellation; decimal constants by Machin-formula π.
- **B** Abel lemma exact rational trials (200 deterministic trials), extremal equality for `N=2..14`, near-attainment of `2M/h`.
- **C** scalar classification samples: centered periodic partial sums bounded by `1/4`; linear drift grows; block-drift partial sums hit `2^{j+2}` (unbounded); uniqueness drift `N|B'−B|`.
- **D** affine-quadratic periodic exact solution (`λ=1/2`, alternating `b,ℓ,q`): future-tail closed forms match `β,γ`; coboundary holds exactly for 20 steps × 5 rational `δ`.
- **E** normalization obstruction and unnormalized rescue (42 steps × 4 `δ`).
- **F** symbolic zero-numerator proofs of the moving-CFN and forced-CFN identities; sign-erratum gap equals `2ε/u'` as a rational function; 120 exact rational evaluation samples each.
- **G** symbolic stationary quadratic coboundary; sharpened `C_a` samples and exact example `(λ,ℓ,Q,r)=(1/2,1,1,1)` giving `10/3` vs old `4`.
- **H** nonlinear-`F` truncation identity sampled exactly for `N≤11`; symbolic for `N=1..4`.
- **I** saturated transient model exact checks (orbit, minimax grid, partial sums, `4/h` bound); three `k_*` formula checks are float display-only.
- **J** certificate integrity (no placeholders, symbolic flags re-asserted) and statement-fidelity table (10 rows, explicit actual-Wilson `OPEN`, no overclaim).

**Axiom/sorry audit.** The artifact is an exact-arithmetic certificate, not a Lean development; it has no `sorry`, no admitted axioms, and no trust-compiler shortcuts. Every `PASS` other than the explicitly labeled decimal/`k_*` display checks is decided by exact integer/Fraction or zero-polynomial tests. The universal mathematical proofs behind the finite checks are written out in §§2-5. (The shared Lean/Mathlib build cache was not available at run time; no Lean claim is made.)

## 2. Scalar affine-quadratic moving-coboundary classification

Let `λ∈(0,1)`, `b,ℓ,q:ℕ→ℝ` uniformly bounded, `B∈ℝ`, and consider

```
a_k(δ) = α_k + β_k δ + γ_k δ²,
a_{k+1}(λδ) − a_k(δ) = b_k + ℓ_k δ + q_k δ² − B    for all k≥0, δ∈ℝ.    (2.1)
```

**Theorem 2.1.** There exists a bounded solution `(α,β,γ)` of (2.1) iff `S_N := Σ_{k<N}(b_k−B)` is bounded in `N`. Such `B` is unique and equals `lim_N N^{-1}Σ_{k<N} b_k`.

*Proof.* Expanding (2.1),

```
α_{k+1}−α_k = b_k−B,    λ β_{k+1}−β_k = ℓ_k,    λ² γ_{k+1}−γ_k = q_k.    (2.2)
```

(⇒) `α_k=a_k(0)` is bounded, and `S_N=α_N−α_0` is bounded.
(⇐) Set `α_k=S_k`, bounded by hypothesis. Set

```
β_k = −Σ_{n≥0} λ^n ℓ_{k+n},    γ_k = −Σ_{n≥0} λ^{2n} q_{k+n}.
```

Both series converge absolutely, with `|β_k| ≤ sup|ℓ|/(1−λ)` and `|γ_k| ≤ sup|q|/(1−λ²)`. Separating the `n=0` term gives `β_k = −ℓ_k + λβ_{k+1}`, i.e. `λβ_{k+1}−β_k=ℓ_k`; similarly `λ²γ_{k+1}−γ_k=q_k`. Then (2.2) and (2.1) hold, and `|a_k(δ)| ≤ ||α|| + ||β|| r + ||γ|| r²` on `|δ|≤r`. ∎

*Uniqueness.* If `B,B'` both admit bounded centered partial sums, then `S_N(B')−S_N(B)=N(B−B')` is bounded in `N`, so `B=B'`. Dividing by `N` also shows `B=lim N^{-1}Σ_{k<N}b_k`. Periodic `b` gives the period mean; zero-mean bounded primitives work; block drift (`+1` on blocks of length `2^{j+2}`, then `−1` on the equal next block) has unbounded partial sums and admits no bounded moving coboundary for any `B`. ∎

## 3. Sharp Abel lemma and optimality

**Lemma 3.1.** Let `N≥1`, `v_0≥…≥v_{N−1}>0`, `ε_0,…,ε_{N−1}∈ℝ`, `E_k=Σ_{j<k}ε_j`, `|E_k|≤M` for `0≤k≤N`, and let `h>0` with `v_{N−1}≥h`. Then

```
|Σ_{j<N} ε_j/v_j| ≤ 2M/v_{N−1} − M/v_0 ≤ 2M/h.
```

*Proof.* Put `w_j=1/v_j` (nondecreasing). Summation by parts gives `Σ_{j<N}ε_j w_j = E_N w_{N−1} − Σ_{k=1}^{N−1} E_k (w_k−w_{k−1})`. Since `w_k−w_{k−1}≥0`, `E_0=0`, and `Σ_{k=1}^{N−1}(w_k−w_{k−1}) = w_{N−1}−w_0`, the bound follows; `M≥0` because `0=|E_0|≤M`. ∎

*Optimality.* For `N≥2`, take `ε_0=−M`, `ε_{N−1}=2M`, and `ε_j=0` otherwise. Then `E_1=…=E_{N−1}=−M`, `E_N=M`, so the hypothesis holds and `Σ ε_j w_j = −M w_0+2M w_{N−1}` equals the bound. `MOVING_COBOUNDARY_ALGEBRA_CERTIFY.py` verifies this exactly for `N=2..14`. For `N=1`, `ε_0=M` gives equality `M/v_0=2M/v_0−M/v_0`. ∎

## 4. Normalization erratum, obstruction, and unnormalized rescue

Suppose a moving coboundary satisfies `a_k(0)=0` for all `k` and

```
a_{k+1}(λδ) − a_k(δ) = c_k(δ) − B + θ_k(δ).
```

At `δ=0`: `0 = c_k(0) − B + θ_k(0)`, so `θ_k(0)=B−c_k(0)`. In the alternating model `c_{2k}(0)=3/10`, `c_{2k+1}(0)=4/5`. For every `B∈ℝ`,

```
max(|B−3/10|, |B−4/5|) ≥ (4/5−3/10)/2 = 1/4,
```

with equality at `B=11/20`. Thus the normalized deviation has fixed-step size `≥1/4`, impossible under `|θ_k|≤C_θ u_k^{-1}(1+\log u_k)^M` along shooting `u_k→∞`. This proves the erratum: `a_k(0)=0` must be dropped.

Conversely, with `λ=1/2`, `B=11/20`, `c_k(δ)=c_k(0)+δ/4`, `c_even(0)=3/10`, `c_odd(0)=4/5`, define `a_k(δ)=α_k−δ/2` where `α_even=0`, `α_odd=−1/4`. For even `k`: `a_{k+1}(δ/2)−a_k(δ) = −1/4 − δ/4 + δ/2 = −1/4+δ/4 = c_k(δ)−B`; for odd `k`: `0+1/4−δ/4+δ/2 = 1/4+δ/4 = c_k(δ)−B`. Hence an exact moving coboundary exists, and `a_odd(0)=−1/4≠0`. The certificate checks this over 42 steps and four exact rational `δ` values. ∎

## 5. Saturated transient model (`B_eff=B_L`)

Let `R_{k+1}=R_k/2+1`, `R_0=0`, `R_*=2`, `c₂(R)=B_L−2+R`, and `δ_k=R_k−R_*`. By induction `R_k=2(1−2^{−k})`, so `δ_k=−2·2^{−k}`, `c_{2,k}=c₂(R_k)=B_L−2^{1−k}`. Hence:

- **Pointwise minimax.** Writing `x=B_L−B`, `c_{2,k}−B = x−2^{1−k}`. The values `2^{1−k}` decrease from `2` to `0`; by convexity the supremum over `k≥0` is `max(|x−2|,|x|) ≥ 1`, with equality at `x=1`. Thus `inf_B sup_k|c_{2,k}−B|=1`, attained at `B=B_L−1`; no fixed `B` gives pointwise raw-`u` `(E1)` since the fixed-step deviation `1` exceeds any decaying envelope along shooting.
- **Partial sums.** `Σ_{k<N}2^{1−k} = 2·(1−(1/2)^N)/(1−1/2) = 4(1−2^{−N}) < 4`.
- **Weighted bound.** If `u_k≥h>0` for `k<N`, then `Σ_{k<N}2^{1−k}/u_k ≤ (1/h)Σ_{k<N}2^{1−k} < 4/h`.

The centered orbit `R_0=R_*=2` gives `c_{2,k}≡B_L` and zero deviation. ∎

## 6. Moving-CFN and forced-CFN identities; forcing sign

Let `u'=u−A−c/u−r`, `a'=a+c−B+θ`, `v=u+a/u`, `v'=u'+a'/u'`. As an identity of rational functions in `(u,A,c,a,B,θ,r)` (denominators nonzero),

```
v' − v + A + B/v = θ/u' − r + (a+c−B)(A+c/u+r)/(u u') − B a/(u² v).    (6.1)
```

This is the exact algebraic substitution step of the unnormalized moving-CFN theorem; it does not use `a_k(0)=0`. The certificate verifies the numerator of (6.1) is the zero polynomial.

For the forcing sign erratum, set `u'=u−A−(c+ε)/u−r`, `a'=a+c−B`, `v=u+a/u`, `v'=u'+a'/u'`. Then

```
v' − v + A + B/v + ε/u' + r
   = (a+c+ε−B)(A+(c+ε)/u+r)/(u u') − B a/(u² v).    (6.2)
```

Equivalently `v'−v+A+B/v = −ε/u' − r + (a+c+ε−B)(A+(c+ε)/u+r)/(u u') − B a/(u² v)`: the forcing enters with a **negative** sign `−ε/u'` (leading term `−ε/u`), confirming the sign erratum. Replacing `−ε/u'` by `+ε/u'` changes the remainder by `2ε/u'`, which the certificate verifies symbolically. The analytic bounds on the `v^{-2}(1+\log v)^M` remainder, including the explicit constant `C_v`, are not certified here.

## 7. Stationary quadratic coboundary and truncation identity

For `λ∈(0,1)`, `a(δ) = −ℓδ/(1−λ) − Qδ²/(1−λ²)` satisfies `a(λδ)−a(δ)=ℓδ+Qδ²` identically; verified symbolically in `(λ,ℓ,Q,δ)`. On `|δ|≤r`, `|a(δ)|≤|ℓ|r/(1−λ)+|Q|r²/(1−λ²)`, with equality for `Q=0` at `δ=sign(ℓ)r`; this is the sharpened stationary `C_a` constant (old bound replaces the quadratic denominator by `1−λ`; exact example `(λ,ℓ,Q,r)=(1/2,1,1,1)`: new `10/3` vs old `4`).

For arbitrary `F,c` and `a_N(x)=−Σ_{n=0}^{N−1}c(F^n(x))`, reindexing gives

```
a_N(F x) − a_N(x) = c(x) − c(F^N(x)).    (7.1)
```

The certificate verifies (7.1) symbolically for polynomial `F(x)=λx+μx²`, `c(x)=ℓx+Qx²`, `N=1..4`, and exact-rational samples up to `N=11`. ∎

## 8. Statement-fidelity audit and limits

| Prior claim | Status in this artifact |
|---|---|
| Scalar affine-quadratic moving-coboundary classification (Theorem M2) and `B` uniqueness | **PROVED** here (§2; exact checks §D; uniqueness drift §C) |
| Normalization erratum, alternating minimax radius `1/4`, unnormalized rescue | **PROVED** here (§4; exact checks §E) |
| Sharp Abel lemma `2M/v_{N−1}−M/v_0` and extremal equality | **PROVED** here (§3; exact checks §B) |
| Saturated transient model: orbit, minimax `1`, partial sums `4(1−2^{−N})`, `4/h` | **PROVED** for the model class (§5; exact checks §I) |
| Moving-CFN and forced-CFN substitution identities; forcing sign `−ε/u'` | **PROVED** symbolic (§6; zero-numerator §F) |
| Stationary quadratic coboundary/sharpened `C_a`; nonlinear-`F` truncation telescoping | **PROVED** (§7; symbolic §G-H) |
| Analytic bounds on moving-CFN remainder, `C_v`, log powers | Paper only; **NOT certified**; no new proof claimed |
| Proposition S / asymptotic `(SI+)` rate frontiers / tube-uniform counterexample | Paper/numeric only; not certified |
| `L_min` sufficiency and clause necessity witnesses | Paper/model-class only; not certified |
| Actual 4D SU(2) Wilson `(SI+)`, `B_eff≤B_L`/`=B_L`, literal `(E1)`/L10, transient constancy | **OPEN**; nothing here proves or refutes them |

No toy or finite-model statement above is presented as an actual 4D SU(2) Wilson theorem. The certified core is exact algebra over ℚ plus elementary finite-sum/sequence proofs; the only numerical (non-exact) lines are explicitly labeled decimal constants and `k_*` display checks and are not used in any proof.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
