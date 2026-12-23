# Wilson-curve rigidity via Bessel recurrence: classification, center counterexamples, finite truncations, blocking

**Slot:** report (B1 Breach-Direct, Opening 37) · **Date:** 2026-12-23
**Work dir / all writes:** `[redacted]/yang-mills/[internal archive]`
**Read-only inputs:** `report/README.md`, `earlier working reports.md`, `NEXTGEN_SWARM_W37.md`, `research/HOW_THEY_SOLVED_IT.md` (context), `[internal archive]`, `external_research/HANDOFF.md`, `research/report.md` (§R11), `research/report.md`, `research/report.md`, `[internal archive]`.
**Labels used:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`, `QUOTE`.

---

## 0. Verdict at a glance

1. **Unconditional all-order Wilson rigidity for absolutely continuous laws (`PROVED`).**
   Let μ be a central Borel probability measure on SU(2) with a density in L¹(SU(2), Haar). Define its normalized character ratios
   `r_n := (1/(n+1)) ∫ χ_n dμ`, `r_0=1` (`χ_n(θ)=sin((n+1)θ)/sinθ`, `d_n=n+1`), and the polynomial invariants
   `\mathcal W_n(r) := (n+1) r_n (r_n-r_{n+2}) - (n+2) r_{n+1}(r_{n-1}-r_{n+1})`.
   If `\mathcal W_n(r)=0` for all `n≥1`, then **μ is either Haar (β=0) or a Wilson single-plaquette law**
   `dμ_β ∝ e^{β cosθ} dU`, `r_n=I_{n+1}(β)/I_1(β)`, for some **real** `β≠0` (β<0 allowed: e^{−|β|cosθ} is positive). This closes R11 P1 for absolutely continuous laws: infinite order is sufficient, and no finite order can be.
2. **Unrestricted rigidity is FALSE; exact counterexample class (`COUNTEREXAMPLE`).**
   The center-supported mixtures `μ_p = p δ_I + (1-p) δ_{-I}`, `p∈[0,1]`, have `r_{2k}=1`, `r_{2k+1}=2p-1`, and satisfy `\mathcal W_n(r)=0` for **all** `n≥1`, but for `0<p<1` they are not Wilson laws (they have `r_2=1`, while every finite-β Wilson law has `r_2<1`). Including `p=1/2` (`r_odd=0`) and `p=0,1` (boundary δ_{±I}). Hence `\mathcal W_n=0 ∀n` alone does **not** imply Wilson; an extra non-concentration/decay hypothesis is load-bearing.
3. **Classification with all `r_n≠0` (`PROVED`).** If `r_n≠0` for all `n≥1` and `\mathcal W_n=0 ∀n`, then either: (a) `μ` is Wilson `μ_β` for some real `β≠0`; or (b) `μ=μ_p` is a center mixture with `p≠1/2` (`r_{2k}=1`, `r_{2k+1}=2p-1`). Zero-containing bounded sequences obey a structural lemma (§2.3): besides Haar they must eventually alternate `0,y,0,y,…` after a finite recurrence prefix; positivity of those exotic singular families is only partially checked (`OPEN`; numerical moment tests for first zero `n0≤6` found none beyond Haar/center x=0).
4. **Finite truncation non-Wilson solutions exist at every finite order, explicitly positive (`PROVED`).** `\mathcal W_1=\dots=\mathcal W_N=0` is `N` equations in `r_1,\dots,r_{N+2}`, a 2-parameter algebraic family via §1. For `N=1,2,3` we give explicit strictly positive L¹ densities `q_N = w_2 + δ_N Σ_{n=1}^{N+2} d_n k_n χ_n` with rational `δ_N=1/(30 B_{N+2})` (`1/4020, 1/26520, 1/196080`) and proved lower bound `q_N≥13/360>0`, matching a non-Wilson recurrence prefix through `r_{N+2}`; hence `\mathcal W_1=\dots=\mathcal W_N=0` exactly and `q_N` is not any Wilson law. The same construction works for every `N` by choosing `δ_N>0` sufficiently small.
5. **Blocking action on `\mathcal W_n` (`PROVED` germs + `NUMERICAL` sign).** For the 2D SU(2) single-plaquette class-function reduction, a `b×b` block (m=b² fine plaquettes convolved) maps `r_n↦r_n^m` exactly. For Wilson `r`, `\mathcal W_n(r^m)` starts at order `β^{2nm}` with strictly positive exact coefficient
   `(n+1)(1-((n+1)/(n+2))^{m-1}) / (2^{2nm}((n+1)!)^{2m})` for every `m≥2, n≥1`; so every blocking step leaves the Wilson curve immediately. For `m=4`, the report-normalized `report(r^4)=\mathcal W_1(r^4)/2` exact series is computed through `β^{20}` (matches report through `β^{14}`), and `report(r^4)>0` numerically on `β∈[0.01,10]` (`min=1.35×10^{-21}`). Global sign proof is `OPEN`. The center (`λ=0`) branch is invariant: `x↦x^m`, `\mathcal W_n=0` preserved.
6. **Intermediate-law comparisons.** U(1) Wilson satisfies the exact analogue `r_1(r_1-r_3)-2r_2(1-r_2)=0` through `κ^{16}`; U(1) Villain and cyclic Z₃ heat-kernel laws violate it at `κ=0.5,1,2,5` (table §6). 2D character-RG rung-1 `r_n^4` is non-Wilson at `β^8` (report germ confirmed). **Caution:** center mixtures also satisfy `\mathcal W_n=0 ∀n`; any proposed `W_n` classification of intermediate laws must exclude non-decaying/atomic laws. By Theorem §0(1), every absolutely continuous non-Wilson intermediate law must violate infinitely many `\mathcal W_n` (no finite-order certificate can pin Wilson).
7. **Actual 4D SU(2) Wilson and intermediate-law `(H2)` remain `OPEN`.** Nothing here is a 4D mass-gap or actual-Wilson `(H2)` proof; this is an exact single-plaquette character-law rigidity theorem plus obstruction/counterexample classification. External 3D/2D results (Francescato 3D SU(2), Misumi R²×T², Shen anisotropic, Nissim U(N), per report) are context only, not inputs.

---

## 1. Conventions and algebraic core

Let `U=diag(e^{iθ},e^{-iθ})`, `dU=(2/π) sin²θ dθ` on `[0,π]`. SU(2) characters `χ_n(U)=Tr ρ_{n/2}(U)=sin((n+1)θ)/sinθ`, dimension `d_n=n+1`, with `∫ χ_m χ_n dU = δ_{mn}` and fusion `χ_m χ_k = Σ_{j=|m-k|, step 2}^{m+k} χ_j`.

For a central probability measure μ, write `dμ(U)=w(U)dU` when absolutely continuous. Put
`a_n := ∫ χ_n dμ`, `r_n := a_n/d_n` (`r_0=1`). Inversion: `w(U)=Σ_n d_n r_n χ_n(U)` when `w∈L¹` (verify: for Wilson `w_β=e^{β cosθ}/Z_β`, `Z_β=2I_1(β)/β`, `a_n=(2(n+1)/β)I_{n+1}(β)/Z_β=(n+1)I_{n+1}(β)/I_1(β)`, so `r_n=I_{n+1}(β)/I_1(β)`, matching earlier working reports). Positivity gives `|a_n|≤max_U|χ_n(U)|=d_n`, i.e.
`|r_n|≤1` for all `n`. Riemann-Lebesgue gives `a_n→0`, hence `r_n→0`, for every L¹ density (because `a_n=(2/π)∫_0^π w(θ) sin((n+1)θ) sinθ dθ →0`).

Define (general normalization)
`\mathcal W_n(r) := (n+1) r_n(r_n-r_{n+2}) - (n+2)r_{n+1}(r_{n-1}-r_{n+1})`.
With `s_n := r_{n-1}-r_{n+1}`, `\mathcal W_n=(n+1)r_n s_{n+1}-(n+2)r_{n+1}s_n`.
*Normalization note:* report's explicit `W_1=r_1(r_1-r_3)-(3/2)r_2(1-r_2)` equals `\mathcal W_1/2`; its displayed general formula `(n+1)r_n(...)-(n+2)r_{n+1}(...)` is `\mathcal W_n`. All report series/logs agree with this normalized `W_1`; no errata to its numbers.

### 1.1 Bessel recurrence (`PROVED`)
Wilson `r_n=I_{n+1}(β)/I_1(β)` satisfies, for all `n≥1`,
`r_{n-1}-r_{n+1} = (2(n+1)/β) r_n`, i.e. `s_n = λ(n+1) r_n` with `λ=2/β`.
Eliminating `β` gives `\mathcal W_n(r)=0` for all `n≥1`. Exact rational check: identity through `β^{22}` for `n=1,2,3` (`checks.log` §1).

### 1.2 Equivalence lemma (`PROVED`)
If `r_n≠0` for all `n≥1` (or on any consecutive block), then `\mathcal W_n=0` for all `n≥1` iff there is a real constant `λ` such that `s_n=λ(n+1)r_n` for all `n≥1`. Proof: `\mathcal W_n=0 ⇔ s_{n+1}/((n+2)r_{n+1}) = s_n/((n+1)r_n)`; all ratios equal `λ`. Given `(λ,r_1)` and `r_0=1`, the recurrence `r_{n+1}=r_{n-1}-λ(n+1)r_n` determines all `r_n`; the solution space is 2-dimensional.

---

## 2. Rigidity and counterexample theorems

### 2.1 Theorem A - L¹/decay rigidity (`PROVED`)
**Statement.** Let `r_0=1`, `|r_n|≤1`, `r_n→0`, and `\mathcal W_n(r)=0` for all `n≥1`. Then either `r_n=0` for all `n≥1` (Haar, β=0) or there exists real `β≠0` with `r_n=I_{n+1}(β)/I_1(β)` for all `n≥1` (Wilson single-plaquette law). In particular, every absolutely continuous central probability law with `\mathcal W_n=0 ∀n` is Haar or Wilson.

**Proof.**
*Case Z=∅ (all r_n≠0).* By Lemma 1.2, `s_n=λ(n+1)r_n` with `λ∈R`.
- If `λ=0`: `r_{n+1}=r_{n-1}`, so `r_{2k}=r_0=1`, contradicting `r_n→0`. (This branch is exactly the center mixtures below.)
- If `λ≠0`: put `β=2/λ`; replacing `r_n` by `(-1)^n r_n` if `β<0` reduces to `β>0` (and preserves `|r_n|≤1`, `r_n→0`). For `β>0`, the recurrence `r_{n-1}-r_{n+1}=(2(n+1)/β)r_n` has general solution `r_n=A I_{n+1}(β)+B(-1)^n K_{n+1}(β)` (both `I_{n+1}(β)` and `(-1)^nK_{n+1}(β)` solve it; `K_{ν-1}-K_{ν+1}=-(2ν/β)K_ν`). As `n→∞` at fixed `β>0`, `I_{n+1}(β)~(β/2)^{n+1}/(n+1)!→0` but `|K_{n+1}(β)|~(1/2) Γ(n+1)(β/2)^{-(n+1)}→∞` faster than any exponential. If `B≠0`, `|r_n|→∞`, contradicting `|r_n|≤1`. Hence `B=0`; `r_0=1` gives `A=1/I_1(β)` (negative for β<0, consistent with `r_n=I_{n+1}(β)/I_1(β)`).
*Case Z≠∅.* We use the zero structure lemma (proved in §2.3): any sequence with `|r_n|≤1`, `\mathcal W_n=0 ∀n`, and at least one zero is either Haar (`r_n=0 ∀n≥1`), or does not tend to `0` (it has an infinite alternating tail `0,y,0,y,…` with `y≠0`). Since `r_n→0`, only Haar remains. ∎

**Corollary (all `r_n≠0`, no decay needed).** If `|r_n|≤1`, `\mathcal W_n=0 ∀n`, and `r_n≠0 ∀n≥1`, then either `r_n=I_{n+1}(β)/I_1(β)` with `β∈R\{0}`, or `λ=0`, which gives `r_{2k}=1, r_{2k+1}=x` (`|x|≤1, x≠0`), realized by the center mixture `μ_p`, `x=2p-1`, `p≠1/2`. (Proof: Case Z=∅ above without needing `r_n→0`; `λ=0` gives the form; `λ≠0` kills `B` by `|r_n|≤1` alone.)

### 2.2 Counterexample to unrestricted rigidity (`COUNTEREXAMPLE`)
For `p∈(0,1)`, `μ_p = p δ_I + (1-p) δ_{-I}` is a central probability measure on SU(2). Since `χ_n(I)=n+1`, `χ_n(-I)=(-1)^n(n+1)`,
`a_n=(n+1)[p+(1-p)(-1)^n]`, `r_n=p+(1-p)(-1)^n`: `r_{2k}=1`, `r_{2k+1}=2p-1=:x`. Then `s_n=r_{n-1}-r_{n+1}=0` for all `n≥1` (both odd/even subsequences are constant), so `\mathcal W_n(r)=0` for all `n≥1` (`checks.log` exact `n≤28`; moments `m_{2k}=1`, `m_{2k+1}=2p-1` match `μ_p` exactly). It is not a Wilson law for `p∈(0,1)`: Wilson has `r_2<1` for every finite real `β` (e.g. at β=2, `r_2^W(2)=0.133745146555`), whereas here `r_2=1`; the only weak limits of `μ_β` as `β→±∞` are `p=1` (δ_I) and `p=0` (δ_{-I}). Note `p=1/2` has zeros at all odd `n` (`r=(1,0,1,0,…)`), showing zero patterns also occur inside a valid positive atomic family.

### 2.3 Zero-structure lemma (`PROVED`; positivity of exotic families `OPEN`)
Suppose `|r_n|≤1`, `\mathcal W_n=0 ∀n≥1`, and `r_m=0` for some `m≥1`.
1. *Consecutive zeros propagate:* if `r_j=r_{j+1}=0`, then `\mathcal W_{j+1}= (j+3) r_{j+2}²=0`, hence `r_{j+2}=0`, and inductively `r_n=0` for all `n≥j`. If the tail is zero from a minimal `j≥2`, then `r_{j-1}≠0` gives `\mathcal W_{j-1}= j r_{j-1}²≠0`, contradiction; hence `j=1` and `r_n=0 ∀n≥1` (Haar).
2. *Gaps between isolated zeros.* Let `p<q` be consecutive zeros (no zero strictly between) with `q≥p+2`. On `n=p+1,…,q-1`, `W` equations force `r_{n-1}-r_{n+1}=λ(n+1)r_n` with one constant `λ` (including boundary values `r_p=r_q=0`), i.e. `A v=λ D v` for `v=(r_{p+1},…,r_{q-1})`, `A_{i,i-1}=1`, `A_{i,i+1}=-1` (skew-symmetric), `D=diag(n+1)>0`. Then `D^{-1/2}AD^{-1/2}` is real skew-symmetric, so all real-`λ` eigenvalues are `0`; hence `λ=0`. If `q≥p+3`, `λ=0` gives `r_{p+2}=r_p=0` with `p+2` internal, contradicting consecutiveness. Thus `q=p+2` and `λ=0` on the gap. Across an isolated zero `p`, `\mathcal W_p= -(p+2) r_{p+1} s_p=0 ⇒ r_{p-1}=r_{p+1}`, so the middle value `y=r_{p+1}≠0` is constant across all subsequent gaps: tail `…,y,0,y,0,…`. Such a sequence does not converge to `0`.
3. *Tail after a last zero.* If zeros are finite with last zero `q` and no consecutive zeros, then for `n≥q+1` all `r_n≠0` and the recurrence with some `λ` holds, including at `n=q+1` with boundary `r_q=0`. Boundedness/decay kills the `K`-component (`λ≠0` would force `r_q=A I_{q+1}(β)≠0`, contradiction); `λ=0` gives `r_{q+2}=r_q=0`, a further zero. Hence no finite nonempty last zero exists unless Haar.
This proves Theorem A's zero case. Algebraic zero-containing families with first zero `n0≥2` and tail alternating `0,y` do exist as real bounded sequences (`r_even=0, r_odd=x` for `n0=2`, etc.), but positivity/moment tests (`explore.py`, `explore_zeros.py`, `explore_deepzeros.py`; not load-bearing) found no positive measure among them: e.g. `n0=2` family has moment/localizing matrices failing PSD for `x≠0`, and sampled `n0=4` branches fail the `(1-x)` localizing matrix. Full exclusion for arbitrary `n0` is **`OPEN`**; it does not affect Theorem A or the all-nonzero classification.

---

## 3. Finite truncation non-Wilson solutions (`PROVED`)

### 3.1 Algebraic dimension count
`\mathcal W_1,...,\mathcal W_N` involve `r_1,...,r_{N+2}` (`N` equations). The recurrence family `r_{n+1}=r_{n-1}-λ(n+1)r_n` with free `(λ,r_1)` satisfies all `\mathcal W_n` identically, so for every `N` there is a 2-parameter non-Wilson family of solutions of the truncated system. What is not automatic is **positivity**; we now construct explicit positive densities.

### 3.2 Explicit positive density construction for every N
Fix `λ=1` (`β=2`). Let `r_n^W:=I_{n+1}(2)/I_1(2)`, and let `k_n` solve the tangent recurrence `k_0=0, k_1=1`, `k_{n+1}=k_{n-1}-(n+1)k_n`:
`k_1..k_8 = 1, -2, 7, -30, 157, -972, 6961, -56660` (integers).
For given `N`, put `M=N+2`, `B_M:=Σ_{n=1}^M (n+1)²|k_n|` (`B_3=134, B_4=884, B_5=6536, B_6=54164, B_7=499668, B_8=5089128`), and choose `δ=1/(30 B_M)` (rational).
Let `w_2(θ):=e^{2cosθ}/I_1(2)` (normalized probability density) and
`q_{N,δ}(θ) := w_2(θ) + δ Σ_{n=1}^M (n+1) k_n χ_n(θ)`.
- **Positivity (`PROVED`):** `I_1(2)=Σ_{j≥0}1/(j!(j+1)!) < 8/5` by exact rational partial sum plus geometric tail (`checks.log` §4; partial+tail `< 8/5`). With `e<3`, `e^{-2}>1/9`, so `w_2(θ)≥e^{-2}/I_1(2) > (1/9)/(8/5)=5/72>1/15`. Also `|χ_n(θ)|≤d_n=n+1`, so `|δ Σ d_n k_n χ_n| ≤ δ Σ d_n²|k_n|=1/30`. Hence `q_{N,δ}(θ) ≥ 5/72 - 1/30 = 13/360 > 0` for all `θ`: a strictly positive continuous density on SU(2). `∫χ_n=0` for `n≥1`, so `∫q=1`.
- **Exact matching (`PROVED`):** By orthogonality, `r_n(q)=r_n^W+δ k_n` for `1≤n≤M`. Both `r_n^W` and `k_n` satisfy the `λ=1` recurrence, hence their linear combination satisfies `\mathcal W_n=0`; the identities `\mathcal W_j=0` for `j=1,...,N` involve only `r_0,...,r_{N+2}=r_0,...,r_M`, so they hold exactly.
- **Non-Wilson (`PROVED`):** If `q` were Wilson with parameter `β'`, the recurrence constant recovered from `\mathcal W_1=0` is `λ=(1-r_2)/(2r_1)=1`, forcing `β'=2`; then `r_1=I_2(2)/I_1(2)=r_1^W`, contradicting `r_1=r_1^W+δ` with `δ>0`.
- **Rational certificates for `N=1,2,3`:** `δ=1/4020, 1/26520, 1/196080` respectively; float evaluation of `max_j|\mathcal W_j|` is `3.3×10^{-16}, 4.4×10^{-16}, 5.0×10^{-16}` (roundoff). The exact positivity proof is uniform in `N` by taking `δ_N=1/(30 B_{N+2})>0`; `B_M` grows factorially but is finite for each `M`.

Thus the all-`n` condition is genuinely infinite-order; every finite truncation `\mathcal W_1=\dots=\mathcal W_N=0` admits positive, absolutely continuous, non-Wilson laws.

---

## 4. Blocking transformation of `\mathcal W_n`

### 4.1 Exact 2D single-plaquette convolution (`PROVED`)
In the 2D SU(2) single-plaquette character reduction (`QUOTE` earlier working reports; independently re-derived), a class-function density `q(U)=Σ_{n≥0} d_n r_n χ_n(U)` (`r_0=1`) pushed through a `b×b` block (convolution of `m=b²` fine plaquette densities) has coefficients
`q^{*m}(V)=Σ_{n≥0} d_n r_n^m χ_n(V)` (since `χ_n*χ_m=δ_{nm}χ_n/d_n`), so **`r_n ↦ r_n^m`**, `m=b²`; in particular `b=2 ⇒ r_n↦r_n^4`. Note this is exact for the 2D character-RG toy; the actual 4D blocked law is not single-plaquette, so `\mathcal W_n` is not defined for it without a new projection.

### 4.2 Wilson branch leaves the curve immediately (`PROVED` germ + `NUMERICAL` sign)
For Wilson `r_n=I_{n+1}(β)/I_1(β)~(β/2)^n/(n+1)!` as `β→0`, `r_n^m~(β/2)^{nm}/((n+1)!)^m`. In
`\mathcal W_n(r^m)=(n+1)r_n^m(r_n^m-r_{n+2}^m)-(n+2)r_{n+1}^m(r_{n-1}^m-r_{n+1}^m)`,
the leading `β^{2nm}` terms are `(n+1)(r_n^m)^2-(n+2)(r_{n+1}r_{n-1})^m`, using `r_{n+1}r_{n-1}/r_n² → (n+1)/(n+2)`. Exact leading coefficient:
`C_{n,m} = (n+1)[1-((n+1)/(n+2))^{m-1}] / (2^{2nm} ((n+1)!)^{2m}) > 0` for every `m≥2,n≥1` (`PROVED`; verified exactly for `n=1..3,m=2..4` in `checks.log` §5).
For `m=4`, exact report-normalized `report(r^4)=\mathcal W_1(r^4)/2` through `β^{20}`:
```
report(r^4) = (19/1769472) β^8 - (7/1769472) β^10 + (373/424673280) β^12
          - (155/1019215872) β^14 + (37161251/1643791358361600) β^16
          - (995339/328758271672320) β^18 + (98791981/263006617337856000) β^20 + ...
```
(the `β^8,β^10,β^12,β^14` coefficients match report exactly; `β^16..β^20` are new). Numerically `report(r^4)>0` on a 240-point log grid `β∈[0.01,10]` (`NUMERICAL`; min `1.35×10^{-21}`); a global analytic sign proof is `OPEN`, but the exact positive `β^{2nm}` coefficient already proves departure from the Wilson locus at every finite order for every `m≥2` (as a formal germ) and finite-β positivity confirms it on the grid.

### 4.3 Center branch (`λ=0`) is invariant (`PROVED`)
On `r_{2k}=1, r_{2k+1}=x`, `r_n^m` is `1` on evens and `x^m` on odds, again satisfying `\mathcal W_n=0 ∀n` (convolution of center-supported measures, `x↦x^m`). So the `\lambda=0` degenerate branch is stable under blocking whereas the Wilson branch is not.

---

## 5. Intermediate-law invariants and branching consequences

1. **Invariant hierarchy:** `\mathcal W_n` are the exact polynomial invariants of the constant-`λ` recurrence. All `\mathcal W_n=0` means the sequence lies on one of three algebraic branches: Wilson (`λ∈R\{0}`), center (`λ=0`), or zero-spliced sequences (§2.3). Only the Wilson branch is absolutely continuous.
2. **U(1) analogue (`PROVED` exact series + `NUMERICAL` table).** For U(1) Wilson `r_n=I_n(κ)/I_0(κ)`, `r_{n-1}-r_{n+1}=(2n/κ)r_n`, so `n r_n(r_n-r_{n+2})-(n+1)r_{n+1}(r_{n-1}-r_{n+1})=0`; at `n=1`, `r_1(r_1-r_3)-2r_2(1-r_2)=0` verified exactly through `κ^{16}`. U(1) Villain `r_n=e^{-n²/(2β)}` and cyclic Z₃ heat-kernel laws violate it:

| κ | U(1) Wilson residual | Villain `e^{-n²/(2κ)}` | Z₃ heat kernel |
|---:|---:|---:|---:|
| 0.5 | -4.9e-17 | +0.099330 | -0.593108 |
| 1.0 | -1.1e-16 | +0.127102 | -0.745858 |
| 2.0 | +5.6e-17 | +0.059357 | -0.352153 |
| 5.0 | -1.7e-16 | +0.008869 | -0.004964 |

3. **2D character-RG tower.** Rung 1 `r_n^{(1)}=r_n(β)^4` has exact `report(r^{(1)})=19β^8/1769472-7β^{10}/1769472+…` (`QUOTE`/confirmed report) and `report(r^{(1)})>0` on the tested grid; the tower's finite-`N` positivity and trial-sector behavior are as in earlier working reports (no actual-Wilson `(H2)` claim). Under blocking the tower leaves the Wilson locus immediately (§4.2), so single-plaquette Wilson estimates do not transfer to intermediate laws.
4. **No finite-order pinning.** Since for every `N` there is an absolutely continuous non-Wilson law with `\mathcal W_1=\dots=\mathcal W_N=0`, any pinning/classification theorem that uses only finitely many `\mathcal W_j` cannot hold for L¹ laws; all-order control is necessary. Conversely, Theorem A says all-order `\mathcal W_n=0` plus absolute continuity (or even just `r_n→0` + positivity bound) suffices.

---

## 6. Relation to report external findings and scope

- report (`[internal archive]`) confirms no external 4D YM mass-gap proof; the closest adjacent rigorous/formalized results are Francescato's 3D SU(2) Wilson transfer-gap certificates (Hexagon `2612.00919v3`, `2612.03348v2`, CC-BY-4.0, unrefereed/arithmetic-hypothesis conditional), Misumi's SU(2) on R²×T² with 't Hooft flux (arXiv:2612.00849), Shen anisotropic semi-strong coupling (arXiv:2611.39042), and Nissim U(N) 't Hooft large-N (arXiv:2510.22788). None is a 4D single-plaquette character-law theorem and none is used as an input here; they are comparison targets only.
- Our result is about **single-plaquette SU(2) character laws / 2D character-RG blocking** (`QUOTE`/`PROVED` scope). It does not prove or refute 4D SU(2) Wilson `(H2)`, `(BL)`, `E`, or any continuum mass gap; those remain `OPEN`.
- Minimal correct attribution for prior R11 steps: report (`research/report.md`, Wilson `W_1` germ, 2D/4D mismatch `8/27,1/27`, truncation tables), report (errata: corrected `E_{c1}` through β¹⁴, geometry counts; `t⁸/288` withdrawn), report (`R11` opening card). No external unlicensed files were copied.

---

## 7. Status table

| Claim | Label | Evidence |
|---|---|---|
| `\mathcal W_n=0 ∀n` with all `r_n≠0` ⇔ recurrence `s_n=λ(n+1)r_n` | `PROVED` | §1.2; checks §2 |
| Absolutely continuous + `\mathcal W_n=0 ∀n` ⇒ Haar or Wilson `μ_β` (`β∈R\{0}`) | `PROVED` | Theorem A §2.1; zero lemma §2.3 |
| Center mixtures `pδ_I+(1-p)δ_{-I}` satisfy `\mathcal W_n=0 ∀n`, non-Wilson for `0<p<1` | `COUNTEREXAMPLE` | §2.2; exact checks §3 |
| All `r_n≠0` classification: Wilson or center mixture (`p≠1/2`) | `PROVED` | §2.1 corollary |
| Finite truncation `\mathcal W_1..\mathcal W_N=0` has positive L¹ non-Wilson solutions for every `N`; rational explicit `N=1,2,3` | `PROVED` | §3.2; checks §4 |
| 2D `b=2` block `r_n↦r_n^4`; `\mathcal W_n(r^m)` leading coefficient `C_{n,m}>0` (`m≥2`) | `PROVED` | §4.1-4.2; checks §5 |
| `report(r^4)` exact series through β²⁰; matches report β⁸..β¹⁴ | `PROVED` algebra / `QUOTE` comparison | §4.2; checks §5 |
| `report(r^4)>0` for all `β>0` | `NUMERICAL` (grid) / global sign `OPEN` | §4.2 |
| U(1) Wilson analogue exact; Villain/Z₃ violate | `PROVED` series + `NUMERICAL` table | §5; checks §6 |
| Exotic zero-containing singular solutions positivity outside Haar/center x=0 | `OPEN` (partial moment checks negative) | §2.3 |
| Actual 4D SU(2) Wilson / intermediate `(H2)` / continuum gap | `OPEN` | scope §6 |

---

## 8. Files and reproducibility (all in `[internal archive]`, pure stdlib)

| file | content |
|---|---|
| `REPORT.md` | this report |
| `checks_w37_328.py` | deterministic pure-stdlib checks: exact Fraction Bessel series and `\mathcal W_n` identities; recurrence equivalence; center-mixture exact checks; dominant-branch growth; finite-truncation rational positivity bounds (`I_1(2)<8/5`, `w_2>5/72`, `δ_N`, `B_M`); blocking leading coefficients and `report(r^4)` series; U(1) comparisons |
| `checks.log` | captured output; ends `ALL report CHECKS PASSED` |
| `explore.py`, `explore_zeros.py`, `explore_deepzeros.py` | scratch moment/PSD exploration for zero-containing families (not load-bearing; cited only for OPEN §2.3) |

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
