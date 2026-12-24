# Coarse (H1) boundary cases, product-Haar diagonal obstruction, and the exact small-k SU(2) corridor

## Integrator card

- **Claims / labels:** (i) Product-Haar diagonal obstruction: on the standard straight-path dyadic tower, product Haar satisfies all-tori `(H1)` with `ϖ0=1` and exact `(H2)` with `C_A=C_B=1`, hence Cor. 102 gives `BP(n_k,1)` at every scale; nevertheless, for canonical bounded-stencil gauge-invariant fields, the exact two-point kernel is `Z_k^2 a_k^4 σ_Φ^2 ∫ f g(·−τe0)` to relative `O(a_k)`, and the trichotomy `Z_k a_k^2 → 0` (trivial Def.-44 limit), `→ c∈(0,∞)` (no Def.-44 object: the limit kernel has `C'(0)=0` yet is nonconstant, contradicting `H≥0` complete monotonicity), `→∞` (no finite `τ=0` limit) shows that **no choice of field renormalization yields a nontrivial Def.-44 continuum limit** - `PROVED` (measure-class/model result; explicitly not tuned Wilson). (ii) Exact small-`k` corridor boundary: at the quoted tuning `β_W=k+2` and minimal even side `L=8`, the entrywise column-sum criterion fails at `k=10` (`c(8)>1/3`, `L_max^4<16`) and already holds at `k=11` (`c(8)≤1/3`, exact even ceiling `L_max=31654`); exact integer `β_max(L=8)=0,1,3,6,11,21` for `k=6,…,11` - `PROVED` elementary algebra + exact `Fraction`/integer certificates. (iii) Diagonal volume-growth boundary: Cor. 166 permits the constant legal choice `L_{0,k}=2n_0+4=8`, for which `L_k a_k=L_{0,k}a_0=8a_0` is bounded and violates the Theorem A′ condition `L_k a_k→∞` - `PROVED` elementary quantifier check. (iv) Actual tuned 4D SU(2) Wilson all-tori `(H1)`, `(H2)_diag`, Def.-44 diagonal-limit existence/nontriviality/regularity, `(M1)-(M4)`, and mass gap remain `OPEN`.
- **Scope:** Exact boundary/counterexample analysis of the hypotheses consumed by the sharp Cor. 102 / repaired Theorem A′ consumer chain. The product-Haar measure is the `β_W=0` model point, not tuned Wilson; it sharply refutes any attempt to derive nontriviality or drop the regularity input from `(H1)+(H2)+BP` alone. No actual-Wilson theorem, no continuum mass gap, no Clay claim.
- **Constants:** `a_k=2^{-k}a_0`, `L_k=2^kL_{0,k}`, `L_ka_k=L_{0,k}a_0`; product-Haar `(H1)` rate `ϖ0=1`, `(H2)` constants `C_A=C_B=1`, Cor. 102 rate `ϖ=1`; kernel coefficient `c_k=Z_k^2a_k^4`, exact bump integral `∫_0^1 [u^2(1-u)^2]^2 du=1/630`; corridor `b=2^k`, `B_W=6β_W`, `q=4β_W/(4β_W+1)`, `η=48(1+B_W)^2q^{b-4}`, `K_b=B_Wη/(1-η)`, `h=B_W(B_W+1)η/(1-η)+K_b^2`, `L_max^4=(1-h)/(12K_b^2)+1/4`; exact `β_max(L=8)`: `k=6..11 → 0,1,3,6,11,21`; `k=11,β=13`: `L_max_even=31654`.
- **Files:** `REPORT.md` (this report), `checks.py` → `checks.log` (pure Python 3 stdlib, exact `Fraction`/integer, deterministic, reads no files; **77 PASS / 0 FAIL**, including six negative controls).
- **One-line public summary:** Product Haar obeys the full all-tori `(H1)` + exact `(H2)` + sharp `BP(n_k,1)` chain yet admits no nontrivial Def.-44 continuum limit for canonical fields, and exact rational arithmetic pins the small-`k` finite-torus corridor boundary and a diagonal volume-growth quantifier gap.
- **Opening exploited:** the finite-torus `(H1)` corridor and the one-paragraph `β_W=0` trivial-limit remark in the prior-wave finite-torus analysis, together with the sharp Cor. 102 constants (earlier report/191) and the Def.-44 / repaired Theorem A′ nontriviality and `Z_k`/AC regularity statements recorded in the project's One Cube and Theorem A′ audits.
- **Ledger item moved:** Coarse `(H1)` all tori and the `A′` diagonal limit, regularity, and nontriviality. The ledger moves from "finite-torus corridor known" to a sharp boundary classification: nontriviality is logically independent of `(H1)+(H2)+BP` even in the exactly solvable Haar tower; the `Z_k`/AC regularity boundary is sharp; the quoted `k≥12` entrywise corridor is one step non-sharp at `L=8`; and the diagonal continuum-volume condition must be imposed separately. The actual tuned-Wilson leaves stay `OPEN`.

---

## 1. Product-Haar boundary theorem: `(H1)+(H2)+BP` does not imply nontriviality

### 1.1 Setup and exact satisfaction of the consumer hypotheses

Let `a_k=2^{-k}a_0`, `n_k=2^k n_0`, `L_k=2^k L_{0,k}` with `L_{0,k}` even and `2n_0+4 ≤ L_{0,k}`; let `b=2^k` and use the standard straight-path block map from the fine torus `Λ_{L_k}` to the coarse torus `Λ_{L_{0,k}}`.

Take `μ_k` to be the product of Haar measures on all links of `Λ_{L_k}` (the `β_W=0` endpoint of the Wilson family). Then:

1. **Coarse law.** Straight-path block variables are products of disjoint sets of independent Haar links, hence are independent Haar: the coarse block-variable law `μ^{(0)}_{k,L}` is product Haar on every torus `L_{0,k}`.
2. **All-tori `(H1)`.** Product Haar satisfies `BP(n,1)` for every `n≥2` and every even torus `L≥2n+4` (the quoted `β=0` exact case of Definition 62). Thus `(H1)` holds on every torus and every `k`, with `ϖ0=1`.
3. **Exact `(H2)`.** Product Haar is a Haar refinement of itself; the quoted Haar-refinement split identity gives `S(n',n;1,(n'/(bn))^4)`. For the dyadic tower `b=2`, `n'=n_j=2n_{j-1}`, `bn=2n_{j-1}`, so `(n'/(bn))^4=1`. Thus `(H2)` holds at every level with `C_{A,j}=C_{B,j}=1`, hence `C_A=Γ=1`.
4. **Sharp Cor. 102 output.** With `ϖ0=1`, `C_A=1`, `Γ=1`, Cor. 102 yields `BP(n_k,ϖ)` with `ϖ=min(1,1/1)/1=1` on the fine product-Haar law at every scale `k`.

So the ideal product-Haar tower satisfies the entire hypothesis chain stronger than needed: all-tori `(H1)`, exact `(H2)`, and top-scale `BP(n_k,1)` for every `k`.

### 1.2 Canonical two-point kernel

Let `Φ` be a bounded real gauge-invariant observable supported in a fixed finite set of lattice links (fixed stencil) with diameter `R`, nonzero variance `σ_Φ^2>0`, centered so `ω_0(Φ_x)=0`; let `O_k(f)=Z_k Σ_{x∈Λ_{L_k}} a_k^4 f(a_k x) Φ_x` for `f∈T=C_c^∞({t>0}×R^3)`, with field renormalization `Z_k>0`.

On product Haar, `Cov(Φ_x,Φ_y)=0` whenever the stencils `x+suppΦ` and `y+suppΦ` are disjoint; in particular for `|x−y|_∞>R`. For the time-translated covariance with `t=τ/a_k` a nonnegative integer, changing variables `z=y+t e_0` and expanding the smooth `g(a_k y)=g(a_k x−τe_0−a_k(x−z))` gives, uniformly for fixed dyadic `τ≥0` and large `k`,

\[
\omega_k(\vartheta(O_k(f))\,\tau_t O_k(g))
= Z_k^2 a_k^8\sum_{x,z\in\Lambda_{L_k}} f(a_kx)\,g(a_kx-\tau e_0-a_k(x-z))\,\mathrm{Cov}(\Phi_x,\Phi_z)
\]
\[
= Z_k^2 a_k^4\Big[\sigma_\Phi^2\int_{\mathbb R^4} f(\xi)\,g(\xi-\tau e_0)\,d\xi+O(a_k)\Big].
\tag{1.1}
\]

(The `z=x` term is the displayed integral; the `0<|x−z|_∞≤R` terms contribute `O(Z_k^2 a_k^5)`. The equality at `τ=0` is the same formula with `g(\xi)`. The vacuum expectation is `O(Z_k a_k^4)=O(c_k^{1/2}a_k^2)` for centered `Φ`, hence tends to `0` whenever `c_k=Z_k^2a_k^4` is bounded.)

### 1.3 Trichotomy in `Z_k a_k^2`

Let `c_k:=Z_k^2 a_k^4` and fix `f≠0` supported in a time interval `[t_0,t_1]⊂(0,∞)`.

- **If `c_k→0`** (in particular for every `sup_k|Z_k|<∞`, and even for `Z_k=O(a_k^{-2+ε})`): (1.1) tends to `0` for all `f,g` and all dyadic `τ≥0`. The Def.-44 object `H=CΩ`, `Ω=1`, `ψ(f)=0` is a trivial continuum limit (`H=CΩ`). So the only limit is trivial.
- **If `c_k→c∈(0,∞)`:** the pointwise limit is
  \[
  K_\tau(f,g)=c\,\sigma_\Phi^2\int f(\xi)g(\xi-\tau e_0)\,d\xi.
  \tag{1.2}
  \]
  Suppose a Def.-44 object with `H≥0`, `Ω`, `ψ` realized (1.2). For real `f=g`, `h(τ):=⟨ψ(f),e^{-τH}ψ(f)⟩` is the Laplace transform `∫_{[0,∞)}e^{-τE}dμ_f(E)` of a finite positive spectral measure `μ_f` on `[0,∞)`. Therefore `h'(0)=-∫E\,dμ_f≤0`. On the other hand, differentiating (1.2) in `τ` at `0` and integrating by parts,
  \[
  h'(0)=-c\,\sigma_\Phi^2\int f\,\partial_t f\,d\xi
  =-\frac{c\,\sigma_\Phi^2}{2}\int\partial_t(f^2)\,d\xi=0.
  \tag{1.3}
  \]
  Hence `∫E\,dμ_f=0`, so `μ_f` is supported at `E=0` and `h` is constant on `[0,∞)`. But choosing `f` supported in `[1,2]` (say) gives `h(0)=cσ_Φ^2∫f^2>0` while `h(2)=0`, a contradiction. Thus no Def.-44 continuum limit exists for any `c>0`.
- **If `c_k` has no finite limit or `c_k→∞`:** `h_k(0)=c_kσ_Φ^2∫f^2` has no finite limit (or diverges) for every `f≠0`, so the `τ=0` Def.-44 limit fails.

**Conclusion (PROVED, model measure).** For product Haar, for every choice of bounded-stencil canonical fields and every sequence `Z_k`, the only Def.-44 diagonal limit is trivial (`Z_k a_k^2→0`); nontrivial Def.-44 limits do not exist. Since all-tori `(H1)`, exact `(H2)`, and the sharp Cor. 102 `BP(n_k,1)` all hold, this proves:

> Nontriviality of the continuum limit is logically independent of `(H1)+(H2)+BP`, even in the exactly solvable Haar-refinement tower. Neither `(H1)` nor the full sharp BP chain can replace the separate `(E)`/`(N_u)` nontriviality input; and a bounded-field renormalization (`sup_k Z_k<∞`, the Theorem A′ regularity hypothesis) guarantees only the trivial limit here, not a nontrivial gapped one. Conversely, attempting to force a nonzero `τ=0` norm with `Z_k~a_k^{-2}` violates `H≥0`, showing the `Z_k`/AC regularity boundary is a genuine existence boundary, not a technicality.

This is a sharp model-class obstruction and does not assert a counterexample to actual tuned SU(2) Wilson `(H1)`.

---

## 2. Exact small-`k` boundary of the entrywise Cor. 166 corridor

Work with the quoted Cor. 165/166 column-sum route and its exact constants (as recorded in the prior-wave finite-torus analysis): `b=2^k`, `B_W=6β_W`, `q=4β_W/(4β_W+1)`, and for `b≥4`

\[
\eta=48(1+B_W)^2q^{b-4},\qquad K_b=\frac{B_W\eta}{1-\eta},\qquad
h=\frac{B_W(B_W+1)\eta}{1-\eta}+K_b^2.
\]

The product-Haar/coarse-block column sum is bounded by `c(L)=(4L^4-1)K_b^2/(1-h)`; Cor. 165 requires `c(L)≤1/3`, which is exactly equivalent (for `h<1`) to

\[
L^4\le L_{\max}^4:=\frac{1-h}{12K_b^2}+\frac14.
\tag{2.1}
\]

All quantities are exact rationals for integer `k,β_W`. Exact evaluation (`checks.py` S1) gives:

| `k` | exact integer `β_max(L=8)` | feasible at quoted `β_W=k+2`? |
|---:|---:|---|
| 6 | 0 (only `β=0`) | no |
| 7 | 1 | no (`β=9`) |
| 8 | 3 | no (`β=10`) |
| 9 | 6 | no (`β=11`) |
| 10 | 11 | no (`β=12`) |
| 11 | 21 | **yes** (`β=13`) |

Here `β_max(L=8)` is the largest integer `β_W≥0` with `c(8)≤1/3`; each row is certified by exact `Fraction` inequalities at `β_max` (true) and `β_max+1` (false).

Detailed boundary certificates:

- **`k=10`, `β_W=12`:** `c(8)>1/3` exactly and `L_{\max}^4<16`, so `L_{\max}<2<8`: no even torus at all is certified by the entrywise route. Lowering to `β_W=11` makes `L=8` feasible.
- **`k=11`, `β_W=13`:** `c(8)≤1/3`; the exact largest integer and largest even side satisfying (2.1) is
  \[
  L_{\max}=L_{\max,\mathrm{even}}=31654,
  \]
  with certified `c(31654)≤1/3<c(31656)`. The quoted exponential range `e^{2^{11}/(17·11)}>8` is nonempty here.

Thus the quoted `k≥12` threshold is **one step non-sharp** at the minimal even torus `L=8` for the entrywise proof itself: `k=11` at the exact quoted tuning `β_W=k+2=13` already gives `BP(n_0,1/2)` via Cor. 165 on every even `L∈[8,31654]`, and `k=10` works at `L=8` once `β_W` is reduced by one to `11`. Above `31654` at `k=11` the entrywise proof stops, and the finite-volume ceiling remains in force for every fixed `k,β_W`. This certifies a boundary of the proof route, not a failure of `BP` or of the quoted Cor. 166 statement.

---

## 3. Diagonal volume-growth boundary

Theorem A′/B2 requires the diagonal even sides to satisfy both `L_k→∞` and `L_k a_k→∞` (the latter ensures a continuum limit in infinite spatial volume). Under the dyadic tuning,

\[
L_k a_k=(2^kL_{0,k})(2^{-k}a_0)=L_{0,k}a_0.
\tag{3.1}
\]

Cor. 166 permits every even `L_{0,k}` with `2n_0+4≤L_{0,k}≤e^{2^k/(17k)}`. In particular, for `n_0=2`, the constant choice `L_{0,k}=8` is legal for every `k≥12` (the upper range is enormous), but then (3.1) gives `L_k a_k=8a_0` for all `k`: the physical spatial volume is constant and does not grow. Such a diagonal choice satisfies the Cor. 166 hypothesis on one torus per `k` yet **cannot** serve as a Def.-44 continuum limit on `R^4` or apply Theorem A′. The growing requirement `L_{0,k}→∞` is independent and must be imposed explicitly; choosing `L_{0,k}=L_{\max,\mathrm{even}}(k,k+2)` or any unbounded legal even sequence restores it.

---

## 4. Ledger status change and scope

- **Opening exploited:** prior finite-torus `(H1)` corridor and its `β_W=0` trivial-limit remark; sharp Cor. 102 constants; Def.-44 / repaired Theorem A′ nontriviality and regularity statements.
- **Results:** (1) product-Haar `(H1)+(H2)+BP(n_k,1)` tower admits no nontrivial Def.-44 limit for canonical fields, with exact `Z_k a_k^2` trichotomy (`PROVED` model obstruction); (2) exact small-`k` corridor boundary table and exact ceiling `L_max_even(k=11,β=13)=31654`, showing `k≥12` is one step non-sharp at `L=8` (`PROVED` exact certificates); (3) Cor. 166 permits a constant diagonal choice violating `L_k a_k→∞` (`PROVED` quantifier boundary).
- **Ledger status change:** Coarse `(H1)` / `A′` diagonal boundary moves from a qualitative open list to a sharp classification: nontriviality remains independent of the entire sharp BP chain; `sup_k Z_k<∞`/AC regularity cannot be omitted; the entrywise corridor's small-`k` boundary is exact; the diagonal volume-growth quantifier is isolated. Actual tuned 4D SU(2) Wilson all-tori `(H1)`, `(H2)_diag`, diagonal-limit existence/nontriviality/regularity, `(M1)-(M4)`, and mass gap remain `OPEN`.
- **Checks:** `python3 checks.py` → `checks.log`: **TOTAL PASS=77 FAIL=0**, pure Python 3 stdlib, deterministic, exact `Fraction`/integer certificates and negative controls (`S1` corridor, `S2` kernel/autocorrelation/scaling, `S3` volume-growth, `S4` corruption tests). No files read, no network.
- **Credit:** internal read-only inputs: prior-wave finite-torus corridor analysis; sharp SDPI Gram / Cor. 102 analyses; project One Cube / Theorem A′ audits. No external code or unlicensed material copied.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
