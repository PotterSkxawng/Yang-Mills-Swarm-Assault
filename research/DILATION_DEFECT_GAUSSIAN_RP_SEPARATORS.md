# Reflection-positive Gaussian separators for the dilation defect: universality vacuity, `(R_0)⇏E`, and `E+∩_{p>0}(R_p)⇏(R_0)`

## Integrator card

- **Exact claims / labels:**
  1. **Gaussian-universality no-go (`PROVED`).** For any positive partition family `Z_r(S)>0`, there is a centered Gaussian partition function equal to `Z_r(S)`: a one-mode Gaussian integral with precision `λ_r(S)=Z_r(S)^{−2}`, and a product Gaussian over `V=S^4` sites with single-site precision `λ_r(S)^{−2/V}` (which is reflection-positive). Hence unstructured Gaussianity imposes no restriction beyond the abstract positive-partition class and cannot by itself produce a stronger separator; a meaningful Gaussian separator must restrict the covariance law.
  2. **Rank-one reflection-positive Gaussian family (`PROVED` exact algebra).** On `V=S^4` sites with covariance `C_r(S)=I+γ_r 11^T` (a positive sum of the product covariance and the constant-mode rank-one kernel, hence reflection-positive), the normalized Gaussian partition function is `Z_r(S)=(det C_r(S))^{1/2}=(1+γ_r S^4)^{1/2}`, with `F_r=0`, `G_r(S)=½ log(1+γ_r S^4)`, and defect `D_r(S)=d(γ_r S^4)` where `d(u)=8 log(1+u)−½ log(1+16u)`. Exact identities: `d'(u)=120u/((1+u)(1+16u))>0`, `d(0)=0`, `d(u)≤8u`, and `d(1)=ln(256/√17)>2/137`.
  3. **`(R_0)⇏E` in a reflection-positive Gaussian model (`COUNTEREXAMPLE`, RP Gaussian class).** For `γ_r≡1` on the integer side class `S∈{1,2,…}`, one has `ρ_{N,K}≡0`, so every `(R_p)` and `(R_p^D)` holds with `C_p=C_p^D=0` for all `p≥0`, while `D_r(S)=d(S^4)≥d(1)>2/137` for every integer box `S≥1` and every depth `r`. Thus seed `E` fails at every box. This lifts the abstract positive-partition counterexample of the C20/report corpus to an explicit reflection-positive Gaussian measure.
  4. **`E+∩_{p>0}(R_p)+all log bounds ⇏ (R_0)` in a reflection-positive Gaussian model (`COUNTEREXAMPLE`, RP Gaussian class).** For `γ_r=2^{−r²}`: `D_r(ℓ_0)=d(2^{−r²}ℓ_0^4)≤8·2^{−r²}ℓ_0^4→0`, so `E` holds at every box (explicitly `K_0=4` at `ℓ_0=1`, since `8·2^{−16}=1/8192<2/137`); every `(R_p)` for `p>0` holds with rate `x_K=2^{−K}` (using the certified elementary bound `log(1+u)≤(1+4/p)u^{p/4}` for `0<p≤4`), and every absolute-log bound holds; yet `sup_S|ρ_{N,K}(S)|=½ log(γ_K/γ_N)=½(N²−K²)ln 2→∞` as `N→∞`, so `(R_0)` fails.
  5. **Rank-one Gaussian dichotomy (`PROVED`, scope note).** In this covariance class, a depth-independent coupling (`γ_r≡γ≥1`, integer sides) gives zero residual and fails `E`; a vanishing coupling (`γ_r→0`) gives `E` and fails `(R_0)`. Both separation directions therefore occur inside reflection-positive Gaussian models, with exact formulas.
- **Scope:** exact Gaussian/reflection-positive scalar partition models on `V=S^4` sites and abstract positive-partition families only. These are **not** local 4D gauge measures and **not** counterexamples to actual 4D SU(2) Wilson. Every actual-Wilson target `(R_p)` (`p<4`), log-defect `b>1`, `(UPT)`, `(R_0)`, `(CB0)/(CB1)/(UCA)`, seed `E`, and mass gap remains **`OPEN`**. No top-tier/a candidate result or Clay claim is made.
- **Constants:** `V=S^4`; `d(u)=8ln(1+u)−½ln(1+16u)`; `d(1)=ln(256/√17)>2/137`; `d(u)≤8u`; `8·2^{−16}=1/8192<2/137`; `(R_p)` constant `C_p''=½(1+4/p)·2^{1+1/p}` for `0<p≤4` (finite; `C_4''=4`); `x_K=2^{−K}`; `sup_S|ρ_{N,K}|=½(N²−K²)ln2`; rational logarithm brackets from the atanh series with range reduction; all checks exact `Fraction`.
- **Files:** `REPORT.md`, `checks.py`, `checks.log` (pure Python 3 stdlib, deterministic, reads no files; **135 PASS / 0 FAIL**).
- **One-line public summary:** Unstructured Gaussianity is vacuous for dilation-defect separators, while an explicit reflection-positive rank-one Gaussian covariance realizes both `(R_0)⇏E` and `E+∩_{p>0}(R_p)⇏(R_0)` with exact closed-form partition functions.
- **Opening exploited:** earlier report Prop. 3 (`(R_0)⇏E` constant family and `E⇏(R_0)` disjoint-`3^K` profile, both only in the raw abstract positive-partition class), the earlier report/327/336 structural-frontier results, the earlier report cross-weight envelope erratum, and the report C15 remaining OPEN item 4 ("Gaussian-model C15 separator: not produced").
- **Ledger item moved:** `C15-L7` (abstract positive-partition/Gaussian model counterexamples and separators): the Gaussian-model separator sub-item moves `OPEN → PROVED/COUNTEREXAMPLE` in the explicitly specified reflection-positive Gaussian covariance class, together with the Gaussian-universality no-go showing no separator can follow from Gaussianity alone; `C15-L2` separations `(R_0)⇏E` and `E⇏(R_0)` are strengthened from abstract positive-partition families to explicit reflection-positive Gaussian models. Actual-Wilson rows are untouched (`OPEN`).

---

## 1. Setting and inherited gap

For a cutoff depth `r≥1` and a side `S` in a side class (integer sides for the `E`-failure example), a positive partition family is `Z_r(S)>0` with pressure `F_r:=lim_{S→∞}S^{−4}log Z_r(S)` and canonical excess
`G_r(S):=log Z_r(S)−F_r S^4=o(S^4)`, `ρ_{N,K}:=G_N−G_K`, `D_r(S):=16log Z_r(S)−log Z_r(2S)=16G_r(S)−G_r(2S)`.
The dilation identity `D_N−D_K=Tρ_{N,K}`, `(Tρ)(S)=16ρ(S)−ρ(2S)`, is exact because `16F_rS^4−F_r(2S)^4=0`. The targets are `(R_p)`: `|ρ_{N,K}(S)|≤C_p S^p x_K` with `x_K=L^{−γK}`, and the fixed-box seed `E`: `∃ℓ_0∃K_0∀N≥K_0: |D_N(ℓ_0)|≤2/137`.

The report positive-partition separations showed `(R_0)⇏E` (constant family `Z_r(S)=e^c`, `c>2/2055`) and `E⇏(R_0)` (odd-anchor profile) using arbitrary positive functions `Z_r(S)>0`. They did not produce a Gaussian model; the report C15 dossier explicitly leaves the Gaussian-model C15 separator `OPEN`. The present report resolves that sub-item in a structured reflection-positive Gaussian covariance class and records the exact limit of what Gaussianity alone can do.

## 2. Theorem 1 - Gaussian-universality no-go (`PROVED`)

**Theorem 1.** Let `Z_r(S)>0` be any positive partition family on any side class.

1. *(One mode.)* Put `λ_r(S):=Z_r(S)^{−2}>0`. Then the centered one-dimensional Gaussian integral
   `∫_R e^{−λ_r(S)x²/2} dx/√(2π)=λ_r(S)^{−1/2}=Z_r(S)`.
2. *(Product, reflection-positive.)* Let `𝒮` be integer sides and `V=S^4`. Put `λ_r(S):=Z_r(S)^{−2/V}>0` as the single-site precision of `V` independent centered Gaussian variables. Then the product partition function is `(λ_r(S)^{−1/2})^V=λ_r(S)^{−V/2}=Z_r(S)`, and the product covariance `λ_r(S)^{−1}I` is reflection-positive for every reflection of the `V` sites.
3. Consequently every abstract positive-partition counterexample and every positive tower in the C15 corpus is already the partition function of a Gaussian (even reflection-positive) model with side-dependent covariance. Gaussianity without a covariance restriction is therefore vacuous: no implication can be separated by Gaussianity alone that is not already separated in the abstract positive-partition class.

*Proof.* (1) is the elementary Gaussian integral. (2) independence factors the integral over the `V` sites; `(∏_{i=1}^V λ_i^{−1/2})=(λ^{1/V})^{−V/2}=λ^{−1/2}`, with `λ=Z^{−2/V}`; the product kernel `λ^{−1}δ_{xy}` is diagonal with positive entries and hence reflection-positive. (3) is immediate from (1)-(2). ∎

**Scope consequence.** Any nontrivial Gaussian separator must constrain the covariance law (locality, shift-invariance, rank structure, uniformity in depth). Sections 3-5 restrict to a shift-invariant rank-one reflection-positive covariance.

## 3. The rank-one reflection-positive Gaussian family

Fix integer sides `S≥1`, `V=S^4` sites, `γ_r≥0`, and let `11^T` be the `V×V` all-ones matrix. Define the covariance
`C_r(S):=I_V+γ_r 11^T`.
It is symmetric positive definite: its eigenvalues are `1` with multiplicity `V−1` and `1+γ_rV` with multiplicity `1`. It is reflection-positive for any reflection `θ` splitting the sites into two halves: for `f` supported in one half,
`f^T C_r(S) θ f = f^T θ f + γ_r(Σ f)(Σ θ f)=0+γ_r(Σ f)^2≥0`,
since the supports of `f` and `θ f` are disjoint and the rank-one kernel `11^T` is positive semidefinite. Equivalently `C_r(S)=I+γ_r 11^T` is a positive combination of the product (delta) covariance and the constant-mode rank-one kernel.

Define the normalized Gaussian partition function
`Z_r(S):=∫_{R^V} e^{−½ x^T C_r(S)^{−1}x} dx/(2π)^{V/2}=(det C_r(S))^{1/2}`.
By the matrix determinant lemma (directly checked for `V=1,…,6`), `det(I+γ_r 11^T)=1+γ_r V=1+γ_r S^4`, so
`Z_r(S)=(1+γ_r S^4)^{1/2}`, `log Z_r(S)=½ log(1+γ_r S^4)`.
For each fixed `r`, `S^{−4}·½log(1+γ_rS^4)→0`, so `F_r=0` and
`G_r(S)=½log(1+γ_r S^4)=o(S^4)`.
Hence `ρ_{N,K}(S)=½log[(1+γ_N S^4)/(1+γ_K S^4)]` and
`D_r(S)=16G_r(S)−G_r(2S)=8log(1+γ_r S^4)−½log(1+16γ_r S^4)=d(γ_r S^4)`,
where
`d(u):=8log(1+u)−½log(1+16u)`, `u>0`.

**Lemma 3.1 (`PROVED`).** On `u>0`:
1. `d'(u)=8/(1+u)−8/(1+16u)=120u/((1+u)(1+16u))>0`, so `d` is strictly increasing; `lim_{u↓0}d(u)=0` and `lim_{u→∞}d(u)=∞`.
2. `0<d(u)≤8u` for all `u>0`.
3. `d(1)=8ln2−½ln17=ln(256/√17)>2/137`.

*Proof.* (1) is direct algebra and differentiation. (2) `d(u)=8ln(1+u)−½ln(1+16u)≤8ln(1+u)≤8u` using `ln(1+u)≤u`, and `d(u)>0` from (1). (3) `2d(1)=16ln2−ln17=ln(65536/17)`. Since `65536/17>3`, `ln(65536/17)>ln3`; and `4/137<1<ln3` because `e<3`. Hence `d(1)>2/137`. ∎

## 4. Theorem 2 - `(R_0)⇏E` in a reflection-positive Gaussian model (`COUNTEREXAMPLE`)

**Theorem 2.** Take integer sides `S∈{1,2,…}` and `γ_r≡1` for all depths `r`. Then the Gaussian family of Section 3 satisfies:
1. `Z_r(S)=(1+S^4)^{1/2}`, `F_r=0`, `G_r(S)=½log(1+S^4)`, independent of `r`.
2. `ρ_{N,K}(S)≡0` for all `N≥K`, `S`; hence every `(R_p)` and `(R_p^D)` holds with `C_p=C_p^D=0` for every `p≥0` (all `P≥0`).
3. `D_r(S)=d(S^4)≥d(1)>2/137` for every integer box `S≥1` and every depth `r`.
4. Therefore seed `E` fails at every box.

*Proof.* `γ_r=1` gives (1). `G_N=G_K` gives `ρ=0` and (2). Since `S≥1`, `S^4≥1`, and `d` is strictly increasing (Lemma 3.1), `D_r(S)=d(S^4)≥d(1)>2/137` for all `S,r`; `E` requires some `ℓ_0` with `|D_N(ℓ_0)|≤2/137` for all `N≥K_0`, impossible. ∎

**Scope and contrast.** This is a scalar reflection-positive Gaussian model, not a 4D Wilson measure. It strengthens the abstract constant-family counterexample `Z_r(S)=e^c` to a nonconstant, reflection-positive Gaussian family with a genuine shift-invariant rank-one covariance and exact defect formula; unlike the constant family, `D_r(S)` grows with `S` like `(15/2)log S+O(1)`.

## 5. Theorem 3 - `E+∩_{p>0}(R_p)⇏(R_0)` in a reflection-positive Gaussian model (`COUNTEREXAMPLE`)

**Theorem 3.** Take `γ_r:=2^{−r²}` for `r≥1`. Then the Gaussian family of Section 3 satisfies:
1. **`E` holds at every box.** `D_r(ℓ_0)=d(2^{−r²}ℓ_0^4)` satisfies `0≤D_r(ℓ_0)≤8·2^{−r²}ℓ_0^4→0` as `r→∞`. For `ℓ_0=1`, `K_0=4` suffices: for all `r≥4`, `D_r(1)≤8·2^{−16}=1/8192<2/137`.
2. **Rate-bearing `(R_p)` for every `p>0`.** With `x_K=2^{−K}`, for every `p>0` there is a finite `C_p''<∞` with `|ρ_{N,K}(S)|≤C_p'' S^p x_K` for all `N≥K≥1` and all `S≥1`. Explicitly, `C_p''=½(1+4/p)·2^{1/p}` for `0<p≤4` (and `C_4''=4` suffices for `p≥4`).
3. **Every absolute-log residual bound `(L_b)` holds** for every `b>0`, since `|ρ_{N,K}(S)|≤½log(1+γ_K S^4)=O(log S)=o(S^4/[\log_2(2S)]^b)`.
4. **`(R_0)` fails:** `sup_{S≥1}|ρ_{N,K}(S)|=½log(γ_K/γ_N)=½(N²−K²)ln2→∞` as `N→∞` with `K` fixed. Hence no finite `C_0` exists.

*Proof.* (1) follows from Lemma 3.1(2) and the exact check `1/8192<2/137`. For (2), since `γ_N≤γ_K`,
`|ρ_{N,K}(S)|=½log[(1+γ_KS^4)/(1+γ_NS^4)]≤½log(1+γ_KS^4)`.
For `0<p≤4` put `a:=p/4∈(0,1]`. The elementary inequality `log(1+u)≤(1+1/a)u^a` for all `u>0` holds: if `u≤1`, `log(1+u)≤u≤u^a≤(1+1/a)u^a`; if `u≥1`, `log(1+u)≤log(2u)=log2+logu≤1+logu`, with `1≤u^a` and `logu≤u^a/(ae)≤u^a/a` (since `max_{u≥1} u^{−a}logu=1/(ae)`), giving `log(1+u)≤(1+1/a)u^a`. Applying this to `u=γ_KS^4` gives
`|ρ_{N,K}(S)|≤½(1+4/p)γ_K^{p/4}S^p=½(1+4/p)2^{−(p/4)K²}S^p=½(1+4/p)2^{K−(p/4)K²}S^p x_K`.
For `K≥1`, `K−(p/4)K²≤1/p` (the maximum of `K−cK²` is `1/(4c)=1/p`), so `2^{K−(p/4)K²}≤2^{1/p}`, proving (2) for `0<p≤4`. For `p≥4`, `S^p≥S^4` and the `p=4` bound gives `|ρ|≤4·2·S^4x_K≤8S^px_K`. (3) follows from `|ρ|≤½log(1+γ_KS^4)`. For (4), for fixed `N>K` the ratio `(1+γ_Kt)/(1+γ_Nt)` in `t=S^4` is increasing (derivative `(γ_K−γ_N)/(1+γ_Nt)^2>0`) and tends to `γ_K/γ_N` as `t→∞`; hence `sup_S|ρ_{N,K}(S)|=½log(γ_K/γ_N)=½(N²−K²)ln2` (using `γ_K/γ_N=2^{N²−K²}`), which is unbounded as `N→∞`. ∎

**Rank-one Gaussian dichotomy (scope note).** The same covariance class with depth-independent `γ_r≡γ>0` has `ρ=0` and `D_r(S)=d(γS^4)`, which on integer sides exceeds `2/137` once `γ≥1` (Theorem 2). With `γ_r→0` one gets `E` and `(R_p)` for all `p>0` (Theorem 3) but not `(R_0)`. Thus both `E` and `(R_0)` directions fail in reflection-positive Gaussian models and the two failures require different depth regimes.

## 6. Exact checks

`checks.py` is pure Python 3 stdlib (`fractions` only), deterministic, reads no files; output is `checks.log` with **SUMMARY: PASS=135 FAIL=0**. Sections:
- **S1** determinant lemma `det(I+γ11^T)=1+γV` by exact `Fraction` Gaussian elimination (`V=1..6`, several rational `γ`), plus `Z²=1+γV` values.
- **S2** exact derivative identity `d'(u)=120u/((1+u)(1+16u))>0`; certified rational logarithm brackets (atanh series with range reduction) verifying `d(u)>0`, strict monotonicity at sample points, `d(u)≤8u`, `d(1)>2/137`, and `2d(1)` consistency with `ln(65536/17)`.
- **S3** constant-`γ` model: `d(S^4)>2/137` for `S=1..5`; `ρ=0` sample identities.
- **S4** vanishing-`γ` model: `d(2^{−r²})≤8·2^{−r²}`, `8·2^{−16}=1/8192<2/137`, decay of `G_r(1)`, exact exponent inequality `K−(p/4)K²≤1` for `p=1..4`, ratio monotonicity, certified `(N²−K²)ln2/2>1000` at `N=60,K=1`, elementary `log(1+u)≤(1+4/p)u^{p/4}` samples.
- **S5** reflection positivity and positive definiteness: Sylvester leading minors `1+kγ>0`; `f^T C θ f=γ(Σf)²≥0` for rational test vectors on both halves (`V=4,8`).
- **S6** Gaussian universality: one-mode precision `λ=Z^{−2}` and product identities `(1/2)^{−8}=256`, `(1/3)^{−8}=6561`.

## 7. Scope audit and ledger status change

- **Toy/model-to-Wilson warning:** every constructed model here is a scalar Gaussian/reflection-positive partition family on `V=S^4` sites (or an abstract positive-partition family); none is a local 4D SU(2) gauge Gibbs measure, none supplies a Wilson defect estimate, and none refutes or proves actual-Wilson `(R_p)`, log-defect bounds, `(UPT)`, `(CB0)/(CB1)/(UCA)`, `E`, or the mass gap. All actual-Wilson targets remain `OPEN`.
- **Opening exploited → result → ledger change:** earlier report Prop. 3 + the report C15 remaining OPEN item "Gaussian-model C15 separator: not produced" → Theorem 1 (unstructured Gaussianity is vacuous), Theorems 2-3 (explicit reflection-positive rank-one Gaussian realizations of both `(R_0)⇏E` and `E+∩_{p>0}(R_p)⇏(R_0)`) → `C15-L7` Gaussian-separator sub-item resolved in the stated covariance class (`PROVED` no-go for unstructured Gaussianity; `COUNTEREXAMPLE` in RP rank-one Gaussian class); `C15-L2` separation scope strengthened from abstract positive-partition to reflection-positive Gaussian models. Actual-Wilson rows unchanged `OPEN`.

**Reproducibility.** From the package directory:
```sh
python3 checks.py > checks.log
tail -n 1 checks.log   # SUMMARY: PASS=135 FAIL=0
```

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
