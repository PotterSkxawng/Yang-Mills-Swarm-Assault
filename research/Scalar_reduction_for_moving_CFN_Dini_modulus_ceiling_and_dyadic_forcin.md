# Scalar reduction for moving-CFN: Dini modulus ceiling, sharp failure counterexamples, and the dyadic forcing frontier

**Scope.** All unconditional statements below are exact abstract difference-equation / model-class theorems. Actual 4D SU(2) Wilson `(SI+)`, the scalar sequence `b_k=c_{2,k}(R_*^G)`, `B_eff≤B_L`/`=B_L`, literal L10/`(E1)`, transient constancy, and the mass gap remain open. No actual-Wilson counterexample or proof is claimed.

**One-line summary.** The state-dependent part of a moving-CFN coefficient is absorbed precisely when its modulus is Dini-summable along the contraction orbit; dropping Dini summability or uniform contraction gives explicit continuous/non-uniform counterexamples even when `b_k≡0`; and for nonnegative scalar forcing the coarse frontier has an exact dyadic-block criterion strictly weaker than bounded partial sums.

## 1. Setting and results

Let `E` be a real Banach space, `B_r={δ:||δ||≤r}`, and `F_k:B_r→B_r` satisfy `F_k(0)=0`, `Lip(F_k)≤ρ<1`. Write `F_{k,0}=Id`, `F_{k,n}=F_{k+n−1}∘…∘F_k`, so `||F_{k,n}δ||≤ρ^n||δ||`. Let `c_k:B_r→R` be uniformly bounded and `b_k:=c_k(0)`.

A bounded moving primitive (exact form) for `(c_k,B)` is a sequence `A_k:B_r→R`, `sup_k sup|A_k|≤C_A<∞`, with
```
A_{k+1}(F_kδ) − A_k(δ) = c_k(δ) − B      (k≥0, δ∈B_r).        (1)
```
The prior scalar reduction proves that when the `c_k` are uniformly Lipschitz and contract uniformly, a bounded moving primitive exists iff `sup_N|Σ_{j<N}(b_j−B)|<∞`. The results below give the sharp regularity and contraction boundaries and sharpen the forcing frontier.

### Result 1 - Dini scalar reduction (proved, abstract model class)

Assume there is a nondecreasing `ω:[0,∞)→[0,∞)` with `ω(0+)=0` such that
```
sup_k sup{|c_k(x)−c_k(y)|: x,y∈B_r, ||x−y||≤t} ≤ ω(t),
S_ω(r) := Σ_{n≥0} ω(ρ^n r) < ∞.                                  (2)
```
Define
```
a_k^*(δ) := −Σ_{n=0}^{∞} [c_{k+n}(F_{k,n}δ) − b_{k+n}],            (3)
```
and `α_0=0`, `α_{k+1}=α_k+b_k−B`. Then:
1. The series (3) converges absolutely and uniformly in `(k,δ)`, `a_k^*(0)=0`, and `|a_k^*(δ)|≤S_ω(r)`.
2. `a_{k+1}^*(F_kδ)−a_k^*(δ)=c_k(δ)−b_k`; hence `A_k:=α_k+a_k^*` satisfies (1) with `|A_k|≤M+S_ω(r)` whenever `M:=sup_N|Σ_{j<N}(b_j−B)|<∞`.
3. Conversely, if a bounded `A_k` satisfies (1), evaluating at `δ=0` gives `A_{k+1}(0)−A_k(0)=b_k−B`, so `M≤2C_A<∞`. Thus a bounded moving primitive exists for some `B` iff the scalar partial sums `Σ_{j<N}(b_j−B)` are bounded; then `B` is unique and `A_k` is unique modulo a common constant.

*Proof.* (1) `|c_{k+n}(F_{k,n}δ)−b_{k+n}|≤ω(ρ^n||δ||)≤ω(ρ^n r)`, summable. (2) Reindexing gives `a_{k+1}^*(F_kδ)=−Σ_{n≥1}[c_{k+n}(F_{k,n}δ)−b_{k+n}]`; subtract `a_k^*(δ)` to leave `c_k(δ)−b_k`. (3) At `δ=0`, `A_{k+1}(0)−A_k(0)=α_{k+1}−α_k=b_k−B`; sum. Uniqueness of `B` follows from `|(B−B')N|≤2M`; if `A,A'` solve with the same `B`, bounded `h=A−A'` satisfies `h_{k+1}(F_kδ)=h_k(δ)`, hence `h_k(δ)=h_k(0)` by iterating and using `F_{k,n}δ→0`, and `h_k(0)` is constant in `k`. ∎

Every uniformly Lipschitz `c_k` satisfies (2) with `ω(t)=Lt` and `S_ω=Lr/(1−ρ)`. Every Hölder class `ω(t)=Lt^α` (`0<α≤1`) also satisfies (2). If in addition `Lip(a_k^*)<∞` uniformly, the tolerance version with `δ_{k+1}=F_kδ+Ψ_kδ`, `||Ψ_k||≤C_ψ/u_k`, holds with `|θ_k|≤Lip(a^*)C_ψ/u_k`.

### Result 2 - Continuous non-Dini counterexample (model class)

Let `F(δ)=δ/2` on `B_1=[−1,1]`. Define `g:[0,1]→[0,1]` as the piecewise-linear interpolation of
```
g(0)=0,   g(2^{-n})=1/(n+1)  (n≥0),
```
and set `g(−x)=g(x)`. Then `g` is continuous on `B_1` and `c_k(δ):=g(δ)` is stationary, with `b_k=c_k(0)=0` for all `k`. The scalar criterion of Result 1 holds with `B=0`, `M=0`. Yet along `δ_0=1`, `F^j(1)=2^{-j}` and `g(2^{-j})=1/(j+1)`. If a bounded moving primitive existed for some `B`, iterating (1) would give
```
A_N(2^{-N}) = A_0(1) + Σ_{j=0}^{N−1}[g(2^{-j})−B] = A_0(1)+H_N−BN,     (4)
```
which diverges in absolute value for every `B` (`H_N→∞`; for `B≠0` the linear term dominates). Hence no bounded moving primitive exists for any `B`, although `b_k≡0` passes the scalar criterion. Even the `O(u_k^{-1}(1+\log u_k)^M)` tolerance cannot repair the `Ψ=0` equation: along exact-shooting histories fixed `k` has `u_k→∞`, so the tolerance bound forces `θ_k≡0` and (4) applies. The threshold is sharp: `ω(t)=t^α` works for every `α>0`, while `g` has modulus at least `c/\log(1/t)`, whose Dini sum is harmonic. Thus uniform Lipschitz in the prior scalar reduction cannot be weakened to bounded continuity.

### Result 3 - Non-uniform contraction counterexample (model class)

Let `F_k(δ)=λ_kδ` on `B_1`, `λ_k=(k+1)/(k+2)` for `k≥0`, and `c_k(δ)=δ`. Each `F_k` is a contraction (`λ_k<1`, `F_k(0)=0`) and `c_k` is uniformly Lipschitz, with `b_k=0`. But `sup_k Lip(F_k)=1`. Along `δ_0=1`, `δ_j=Π_{l<j}λ_l=1/(j+1)`, and iterating (1) gives
```
A_N(1/(N+1)) = A_0(1) + Σ_{j=0}^{N−1}δ_j − BN = A_0(1) + H_{N+1}−1 − BN,  (5)
```
unbounded for every `B`. Thus uniform `ρ<1` is essential: pointwise contractivity with divergent orbit-sum `Σ_j Π_{l<j}λ_l=∞` already defeats scalar reduction even with linear Lipschitz `c_k` and `b_k≡0`.

### Result 4 - Lipschitz vs Hölder under `O(1/u)` generation (proved obstruction)

Take `F(δ)=δ/4`, `c(δ)=|δ|^{1/2}` on `B_1`, `b_k=0`. The Dini series is `Σ(4^{-n})^{1/2}=Σ2^{-n}=2<∞`; Result 1 gives the exact primitive `a^*(δ)=−2|δ|^{1/2}`, which is not Lipschitz at `0` (`|a^*(δ)|/|δ|=2|δ|^{-1/2}→∞`). Now add nonzero generation `Ψ_k(δ)=η/u_k` (`η>0`) to `δ_{k+1}=F(δ_k)+Ψ_k(δ_k)` and ask for bounded uniformly Lipschitz `A_k` satisfying
```
A_{k+1}(δ/4+η/u_k) − A_k(δ) = |δ|^{1/2} − B + θ_k(δ),
   |θ_k(δ)|≤C_θ u_k^{-1}(1+\log u_k)^M.                           (6)
```
for all admissible histories. Fix `K<∞` and let `u_j→∞` for every fixed `j≤K` along exact-shooting histories. Then `η/u_j→0` and `θ_j→0`, so passing to the limit in (6) for `j=0,…,K` gives the exact equation `A_{j+1}(δ/4)−A_j(δ)=|δ|^{1/2}−B`. At `δ=0`, boundedness forces `B=0` and `A_j(0)` constant; writing `h_j=A_j−A_j(0)` and iterating `n` times gives `h_{j+n}(4^{-n}δ)=h_j(δ)+Σ_{l<n}|4^{-l}δ|^{1/2}→h_j(δ)+2|δ|^{1/2}`. Since `h_{j+n}` is bounded and `4^{-n}δ→0`, `h_j(δ)=−2|δ|^{1/2}`, not Lipschitz, contradicting `sup_j Lip(A_j)<∞`. Hence Dini suffices for the exact (`θ=0`) equation, while the `O(u^{-1}\log^M u)` tolerance with nonzero `Ψ` requires Lipschitz (or `Lip(a^*)<∞`): at `u=10^{400}, M=32` the automatic `θ_k(0)=−2\sqrt{\eta/u_k}` exceeds the allowed envelope by a `log10` factor `≈105.45`.

### Result 5 - Exact dyadic forcing frontier (proved)

Let `h>0`, `A>0`, and let `(ε_k)` be nonnegative bounded. Define
```
T_N := Σ_{m=0}^{N−1} ε_{N−1−m}/(h+Am),
D_N := ε_{N−1}/h + Σ_{j≥1} S_{N,j}/(h+A2^j),                       (7)
S_{N,j} := Σ_{m=2^{j−1}}^{min(2^j,N)−1} ε_{N−1−m}.                  (8)
```
Then for every `N≥1`, `D_N ≤ T_N ≤ 2D_N`; hence `sup_N T_N<∞` iff `sup_N D_N<∞`.

*Proof.* The `m=0` term is `ε_{N−1}/h`. On a band `m∈[2^{j−1},2^j)`, `h+A2^{j−1}≤h+Am≤h+A2^j`, so each weight lies in `[1/(h+A2^j), 1/(h+A2^{j−1})]`. Since `h+A2^{j−1}≥(h+A2^j)/2`, the upper weight is at most `2/(h+A2^j)`. Multiply by `S_{N,j}≥0` and sum over `j`. ∎

Consequences:
1. **Bounded partial sums imply coarse boundedness.** If `|Σ_{j<k}ε_j|≤M`, summation by parts with the monotone weights `1/(h+A(N−1−k))` gives `|T_N|≤2M/h`.
2. **Strict inclusion.** `ε_k=1/(k+2)` has partial sums `H_{N+1}−1→∞` (so no bounded moving coboundary), yet with `h=A=1`
```
T_N = Σ_{k=0}^{N−1} 1/[(k+2)(N−k)] = (H_{N+1}−1+H_N)/(N+2) → 0.   (9)
```
Thus the coarse class `K={ε: sup_N|T_N|<∞}` strictly contains the moving-coboundary class `D={ε: sup_N|Σ_{k<N}ε_k|<∞}`.
3. **Log-power rate.** For `ε_k=(\log(k+e))^{-p}`, `D_N≍(\log N)^{1−p}`: `p≥1` is coarse-harmless (`p=1` gives a bounded constant shift), `p<1` diverges like `(\log N)^{1−p}`. At `p=1`, unweighted partial sums grow like `N/\log N`, so no bounded moving coboundary exists.

Therefore only the scalar sequence `b_k` matters for fixed-coefficient moving CFN, but the required scalar condition depends on the conclusion: bounded partial sums (Dini/Lipschitz state absorption; Results 1-4) for bounded moving CFN, versus the strictly weaker dyadic/harmonic forcing condition (Result 5) for coarse containment, normal-form window, and exit. For actual Wilson `b_k=c_{2,k}(R_*^G)`, neither condition is verified and both remain open.

## 2. Reproducibility

A deterministic pure-stdlib (`fractions`, `math`) check script accompanies this note privately: it verifies exact rational identities for the geometric Dini example (`ρ=1/4, c=|δ|^{1/2}`, `S_ω=2`), harmonic divergence of the continuous counterexample (`H_64>4`, `H_2000−H_1000>1/2`), the product `Π_{l<N}(l+1)/(l+2)=1/(N+1)` and harmonic obstruction, the Hölder non-Lipschitz ratios `2·2^n` and slack ratio, and the exact dyadic comparison plus closed form (9) at `N=256` (`T_256≈0.043615`, `D_256≈0.035274`, partial sum `≈5.128236`). All exact identities use `Fraction`; log-power displays are numerical sanity checks only.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
