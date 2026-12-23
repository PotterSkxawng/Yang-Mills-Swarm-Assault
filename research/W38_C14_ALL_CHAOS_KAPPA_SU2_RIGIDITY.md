# C14 P4 Proof/Synthesis: All-chaos product-Gaussian κ bound, SU(2) character chaos, and Wilson-rigidity zero-pattern audit

**Role:** Campaign C14, P4 Proof/Breach synthesis · **Date:** 2026-12-23
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`. Every new theorem below is a **finite-dimensional/testbed theorem** (1D product-Gaussian blocks, single-plaquette SU(2) character algebra, or formal character sequences). **No actual 4D SU(2) Wilson estimate, `(H2)` proof, or mass-gap claim is made**; all actual-Wilson targets remain `OPEN`.

---

## 0. Verdict at a glance

1. **New all-chaos theorem for the product-Gaussian compressed SDPI constant (`PROVED`, d=1).** For the 1D product Gaussian on a legal torus (`n'=2n`, block size 2), every coarse Wick-occupation fiber `β` (`|β|=m≥1`, all chaos) has exact compressed constant `κ_β = 1 − 1/(E_p[w] E_p[1/w])` with `w(α)=#\{`fine `n'`-cubes meeting `supp α` `\}/n'`. Then
   \[
   \boxed{\ \kappa_\beta\le \frac{1}{2n'^2}\quad\text{for every }m,\beta\ }
   \]
   with an explicit adjacent-pair lower family `β=(1,1)` giving `κ=1/[2(n'+2)^2−1]`. Hence `n'^2 sup_{m,β} κ_β ∈ [n'^2/(2(n'+2)^2−1), 1/2] → 1/2`: the all-chaos compressed-SDPI leading constant in `d=1` is exactly `1/2` (`=1/8` in coarse `n`, since `n'=2n`), closing the all-`m` `K≤1/2` question up to the finite-`n` sharp conjecture (which remains `OPEN`). This proves the all-chaos Gaussian half of the C14 objective and matches the exact chaos-2 constant `(d+1)/16` at `d=1`.
2. **Certified exact rational tables (`PROVED` finite).** Exhaustive product-Hermite fiber enumeration reproduces the anchors of prior reports and extends exact maxima: `n'=4` (`L=8`): `m≤6` max `κ=1/71` at `m=2` adjacent pair (values `1/71,1/85,11/1131,1/127,1/127`); `n'=6` (`L=12`): `m≤3` max `1/127`; `n'=8` (`L=16`): `m≤2` max `1/199`; adjacent formula verified exactly at `n'=4,6,8,10` gives `1/71,1/127,1/199,1/287`. All 22 exact checks PASS (`logs/checks.log`).
3. **SU(2) character chaos synthesis (`PROVED` inherited + reproduced rational certificates).** Single-plaquette tilted measure has `w_β/a_0=1+Σ_{n≥1} t_n χ_{n/2}` with `t_n=(n+1)I_{n+1}/I_1>0`; exact fusion/Catalan-triangle moment identity gives `E_full[X^k]−E_{D≤1}[X^k]=Σ_{n≥2} c_{k,n}t_n>0` for all `k≥2`, `β>0` (first-character truncation is strictly too small, never an upper bound). At `β=2`, exact rational Bessel intervals (`K=14`, geometric tail) prove `t_1(2)>17/20`; for `q=(2−X)^5≥0`, exact Haar moments yield `E_{D≤1}[q]=132−165t_1<0`, certifying non-positivity of the first-character truncation. These are single-plaquette/scalar statements; lattice/actual-Wilson character-chaos uniform bounds stay `OPEN`.
4. **Wilson-rigidity audit and new `COUNTEREXAMPLE` to formal bounded zero-pattern rigidity (`PROVED`/`COUNTEREXAMPLE`/`OPEN`).** A prior report's classification (`r_n≠0`) and a prior report's density/probability rigidity remain valid; our exact checks verify center mixtures `r_{2k}=1,r_{2k+1}=a`, the `M=1,2` smooth non-Wilson finite-truncation witnesses, and Haar. **New finding:** the bounded formal sequence `r=(1,a,0,a,0,a,…)` (`a∈[-1,1]`) satisfies `W_n(r)=0` for **all** `n≥1` exactly (`PROVED`), contradicting any claim that bounded formal sequences with arbitrary zeros force Wilson/center/Haar. It is **not** a probability-measure moment sequence: for `a=1/10`, the exact Hankel matrix of polynomial moments (`X=χ_1`) has `det H_4=−1<0` (`COUNTEREXAMPLE` to measure realization); the general zero-pattern classification for actual positive measures is narrowed to this obstruction and remains `OPEN`.
5. **End-to-end C14 status.** Gaussian all-chaos: `α=1` and `κ≤1/(2n'^2)` (`PROVED` testbed); SU(2) character single-plaquette: positive-character moments and truncation failure (`PROVED` scalar); intermediate-law rigidity: only nonzero/density classification proved, zero-tail measure classification `OPEN`; non-Gaussian RP scale mixtures persist `κ=675/3619` (prior reports), so positivity/RP alone cannot give the Wilson `1/n'^2` law. **Actual 4D SU(2) Wilson SDPI/κ, intermediate-law uniformity, and mass gap remain `OPEN`; Clay problem unsolved.**

---

## 1. Exact product-Hermite fiber reduction (shortest chain)

Model: fine torus `M=2L`, iid `φ_x~N(0,1)`, blocks `{2y,2y+1}`, coarse `c_y=(φ_{2y}+φ_{2y+1})/2`, `n'=2n`, legal `L≥2n+4`. In the orthonormal Wick basis `|α>`, `Γ(P'_x)|α>=λ_0(α)|α>` with `λ_0(α)=#\{x:V_x∩supp α≠∅\}/n'=w(α)`; coarse projection maps each coarse occupation fiber `F_β` to a unit vector `v_β` with `p_α=v_{β,α}²=∏_y C(β_y,k_y)/2^{β_y}`. Therefore (prior reports, re-derived)
`α_β=1`, `β_β=w_c E_p[1/w]`, `δ²_β=w_c Var_p(1/w)`, `ε_Dβ=1−E_p[w]/w_c`, `ℓ_β=Var_p(w)/w_c`, and
\[
\kappa_\beta = 1-\frac{1}{E_p[w]\,E_p[1/w]}.
\]
Global `α=1` for every chaos `m≥1` because `w≥1` and single-block fibers contain two `w=1` states. This is the compatible lemma chain from prior reports; no first/chaos-2 truncation is used as an upper bound.

---

## 2. Theorem: all-chaos `κ_β ≤ 1/(2n'^2)` (`PROVED`, d=1)

**Theorem 2.1.** In the 1D product-Gaussian block model, for every legal `L,n'=2n`, every `m≥1`, and every coarse occupation `β` with `|β|=m`,
\[
\kappa_\beta\le \frac{1}{2n'^2}.
\]
Moreover `κ_β=1/[2(n'+2)^2−1]` for the `m=2` adjacent-pair fiber `β=(1,1,0,…,0)`, so the leading constant is sharp.

**Proof.** Write `W=w(α)=N(A)/n'`, where `A=supp α` is the random occupied fine-site subset on the cycle `Z_{2L}` and `N(A)` is the number of fine `n'`-cubes hitting `A`. If consecutive points of `A` have cyclic gaps `g_1,…,g_r` (`Σg_i=2L`), then on a circle
\[
N(A)=\sum_{i=1}^{r}\min(g_i,n').
\tag{2.1}
\]
Let `K(A)=max(1,#\{i:g_i\ge n'\})` be the number of coverage clusters (with `K=1` in the fully covered case). Since each large gap contributes `n'` and each cluster contributes at least `n'`, `W≥K` pointwise; also `K≤W`.

Changing the split state of one coarse block `y` (i.e. its `k_y∈{0,…,β_y}`) replaces its occupied fine sites inside the two-site set `{2y,2y+1}`. Using (2.1): moving one occupied point by one step changes `N` by `−1,0,1`; adding/removing one of two adjacent occupied sites changes `N` by `−1,0,1` (the internal gap `1` contributes `1`, and merging/splitting adjacent gaps changes `min(·,n')` by at most `1`). Thus `|Δ_y W|≤1/n'`. Conditional on all other blocks, `W` is a function of the local Bernoulli endpoint state; its conditional variance is at most `1/(4n'^2)` per boundary endpoint, and only blocks containing an endpoint of a coverage cluster (two per cluster) have nonzero conditional variance. Bounding the sum of conditional endpoint variances by Efron-Stein gives
\[
\operatorname{Var}(W)\le \frac{E[K]}{2n'^2}.
\tag{2.2}
\]
(Equivalently, the exact worst increment variance is `1/(2n'^2)` for a boundary block with two resampled states differing by `±1/n'`; interior blocks have zero influence. Multiple clusters add variances, so `K/(2n'^2)` replaces `1/(2n'^2)`.)

Now use the identity `E[1/W] = 1/μ − E[(W−μ)]/μ² + E[(W−μ)²/(μ² W)]`, i.e.
\[
\mu E[1/W]-1=\frac{1}{\mu}E\!\left[\frac{(W-\mu)^2}{W}\right]\le \frac{\sigma^2}{\mu},
\tag{2.3}
\]
because `W≥1`. Hence `κ=1−1/(μE[1/W])=(μE[1/W]−1)/(μE[1/W])≤σ²/μ`. Combining with (2.2) and `E[K]≤E[W]=μ` yields `κ≤(E[K]/(2n'^2))/μ≤1/(2n'^2)`. ∎

**Sharp family (`PROVED`).** For `β=(1,1)` on two adjacent coarse blocks, the fine distance `D∈{1,2,3}` has probabilities `(1/4,1/2,1/4)` and `w=1+D/n'`. Thus `E[w]=1+2/n'`, and direct algebra gives `κ=1/[2(n'+2)^2−1]`; verified exactly for `n'=4,6,8,10`. Consequently `n'^2κ= n'^2/[2(n'+2)^2−1]→1/2`, while Theorem 2.1 bounds every fiber by `1/2`; the all-chaos leading constant is exactly `1/2` in `d=1` (`1/8` in coarse `n`). The finite-`n` sharp value `sup_{m,β}κ_β =1/[2(n'+2)^2−1]` (observed for `n'=4,m≤6`; `n'=6,m≤3`; `n'=8,m≤2`) is **OPEN** in general (`PROOF SKETCH WITH GAPS` beyond the certified range).

**Exact rational certificate table (`PROVED` finite; `code/checks.py`).**

| `n'`, `L` | m range exhausted | max `κ` (exact) | attaining fiber | `1/(2n'^2)` | adjacent formula |
|---|---:|---:|---|---:|---:|
| 4, 8 | 2..6 | `1/71` | `(1,1)` adjacent at m=2 | `1/32` | `1/71` |
| 6, 12 | 2..3 | `1/127` | `(1,1)` adjacent at m=2 | `1/72` | `1/127` |
| 8, 16 | 2..2 | `1/199` | `(1,1)` adjacent at m=2 | `1/128` | `1/199` |
| 4, 8 | m=3,4,5,6 | `1/85, 11/1131, 1/127, 1/127` | adjacent `(1,2)`, `(2,2)`, higher | - | - |

---

## 3. SU(2) character chaos: exact synthesis and rational certificates

Single plaquette `dμ_β∝e^{β cos θ}dU` on SU(2); characters `χ_{n/2}=U_n(\cosθ)`, `X=χ_{1/2}∈[-2,2]`, `t_n(β)=(n+1)I_{n+1}(β)/I_1(β)>0`. Expansion `w_β/a_0=1+Σ_{n≥1}t_nχ_{n/2}` gives `E[X^k]=Σ_{n≤k,n≡k mod2}c_{k,n}t_n` with Catalan-triangle `c_{k,n}≥0`. Hence for every `β>0` and `k≥2`,
\[
E_{\text{full}}[X^k]-E_{D≤1}[X^k]=\sum_{n\ge2,\,n\equiv k(2)}c_{k,n}t_n(\beta)>0
\]
(`PROVED`; prior reports, rechecked by exact fractions): first-character truncation strictly understates every raw moment/variance and is **not** an upper bound.

**Exact rational non-positivity certificate at `β=2` (`PROVED`, `code/checks.py`).** Exact Taylor series with geometric tail (`K=14`) gives rational bounds `I_1(2),I_2(2)` and `t_1(2)=2I_2/I_1>17/20` (code interval `[0.8589,…,0.8663…]`). For `q(X)=(2−X)^5≥0` on `[-2,2]`, Haar moments are Catalan `E_Haar[X^{2j}]=C_j`, `E_Haar[X^{2j+1}]=0`; exact expansion gives `E_Haar[q]=132`, `E_Haar[Xq]=−165`, so
\[
E_{D≤1}[q]=E_{\text{Haar}}[(1+t_1X)q]=132-165t_1<0
\]
when `t_1>17/20` (`132−165·17/20=−33/4<0`). Thus the first-character truncation is not a positive measure at `β=2`; no PSD moment truncation can realize it. Multi-plaquette/actual Wilson character-cumulant bounds and exact lattice tail uniformity remain `OPEN`.

---

## 4. Wilson rigidity / intermediate-law constraints and zero-pattern audit

Known chains retained (`PROVED` in prior reports, rechecked): with `r_n=a_n/(n+1)`, `|r_n|≤1`, and `W_n(r)=(n+1)r_n(r_n−r_{n+2})−(n+2)r_{n+1}(r_{n−1}−r_{n+1})`, if `r_n≠0` for all `n≥1` and `W_n=0` all `n`, then either `r_n=I_{n+1}(β)/I_1(β)` (Wilson, real `β≠0`) or the center mixture `r_{2k}=1,r_{2k+1}=a` (unique measure `μ_a=((1+a)/2)δ_I+((1−a)/2)δ_{−I}`); density/tail `r_n→0` forces Wilson/Haar. Exact center-mixture checks `W_n=0` for `a∈{0,1/3,−1/2,1}`, `n≤10` PASS; finite-truncation non-Wilson witnesses `W_1=0` (`M=1`) and `W_1=W_2=0` (`M=2`, positive Bernstein) PASS; Haar `r=(1,0,0,…)` PASS.

**New formal zero-pattern counterexample (`PROVED`/`COUNTEREXAMPLE`).** The bounded sequence `r_0=1`, `r_{2k}=0 (k≥1)`, `r_{2k+1}=a` (`a∈[-1,1]`) satisfies `W_n(r)=0` for **every** `n≥1` (checked exactly `a=1/10`, `n≤10`; follows from `r_n r_{n+1}[(n+1)q_{n+1}−(n+2)q_n]` with isolated zero/alternating tail). Thus **boundedness plus `W_n=0` does not imply Wilson/center/Haar for arbitrary zero patterns**; any statement such as a prior report Lemma 3's zero-case sweep must exclude this tail. It is not a positive-measure moment sequence: for `a=1/10`, with `X=χ_1`, exact polynomial moments from `Xχ_j=χ_{j−1}+χ_{j+1}` give the Hankel matrix `H_4` with `det H_4=−1<0` (`COUNTEREXAMPLE` to realization). The classification of zero patterns for **actual positive class measures** is therefore reduced to excluding such sign-indefinite/Hankel-violating tails and remains `OPEN`.

**Intermediate-law constraint.** prior reports' non-Gaussian reflection-positive scale-mixture theorem (`κ≥675/3619` for every scalar scale mixture of the prior report block/fibre Gaussian, non-Gaussian by kurtosis) remains valid: positivity/RP alone cannot imply `κ=O(1/n'^2)`. The Gaussian all-chaos theorem of §2 proves that Gaussian product factorization (not merely positivity) is what yields the sharp `1/(2n'^2)` scale; actual Wilson could fail or require a new gauge-specific cancellation, so actual-Wilson `κ≤K/n'^2` is unchanged `OPEN`.

---

## 5. Files, reproducibility, labels

- `code/checks.py` → `logs/checks.log`: pure Python 3 stdlib, exact `Fraction` arithmetic, no file reads; **22 PASS / 0 FAIL** (sections A product-Hermite exhaustive/κ bound/adjacent formula; B rigidity algebra, center mixture, exotic zero-pattern + Hankel violation, finite-truncation witnesses; C SU(2) Bessel rational bounds, positivity failure, moment gaps). Run: `python3 checks.py`.
- `code/explore_kappa.py`: exact fiber enumerator used to generate the `κ` table (`python3 explore_kappa.py 8 4 6`).
- `code/check_exotic.py`: standalone Hankel-positivity probe for the exotic zero-pattern sequence.
- Labels: **PROVED** = finite algebra/exact rational identities/exact enumeration, the d=1 all-chaos `κ≤1/(2n'^2)` theorem (testbed, with proof in §2), SU(2) single-plaquette moment identity and rational Bessel/Haar certificate; **COUNTEREXAMPLE** = exotic bounded formal `W_n=0` sequence (against bounded formal zero-pattern rigidity) and Hankel violation for its measure realization; **OPEN** = finite-`n` exact all-chaos `κ` supremum, actual SU(2) Wilson `(H2)`/SDPI/κ and intermediate-law uniformity, mass gap/Clay.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
