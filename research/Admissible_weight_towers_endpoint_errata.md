# Admissible-weight uniformization of positive dilation towers, endpoint-tower errata, and the open subquartic-or-log target

## Summary

For the dilation-defect operator `(T f)(S)=16f(S)-f(2S)` on disjoint dyadic orbits, every positive additive tower with finite peaks `A_k` and a positive decreasing budget `x_k` is uniformized by an admissible orbit-constant weight: setting `w(2^j S_k)=A_k/x_k` gives `K(w)=1/15`, `R(w)=1`, `||T||=17`, weighted residual constant `1`, and weighted defect constant `16`. Thus no positive additive tower in this class can defeat all admissible `K(w)<∞` weights; the earlier coexistence-tower counterexample is the special case `w(2^j3^k)=3^{4k}` (or `3^{4k}8^j`). Bounded weights still fail when `A_k/x_k→∞`.

Two explicit errata are filed against the two-parameter endpoint-tower family of the accompanying endpoint-tower report; all headline theorems survive. (i) The horizon equality-rigidity statement must allow a common sign `σ∈{±1}`: the all-negative saturated profile `δ_m=-ε_mS_m^4` also attains `|ρ_0|/S_0^4=1/16` (witness `J=1`, `S_0=1`, `ε=(1/2,1/2)`). (ii) The monotone bound proof line `Tρ=16ρ(S)-ρ(2S)≤16ρ(S)` is one-sided; an anchor-bump tower has `Tρ(S_K/2)=-1` with `ρ(S_K/2)=0`. The theorem survives via `|Tρ|≤max(16ρ(S),ρ(2S))≤16C_4S^4x_K`.

A hostile audit of the Gaussian endpoint separator confirms its exact determinant/canonical-excess identities, its `(R_p)` constants for all `p>0`, its endpoint lower bound `D_K(S_K)≥(1/2)log(4/3)>0.1`, failure of `(R_0)` and `(R_0^D)`, and its one-dimensional Gaussian (non-gauge) scope.

For the actual 4D SU(2) Wilson target, the subquartic bound `(R_p)`, `p<4`, or absolute-log defect bound `(L_b^D)`, `b>1`, remains **open**. The target is exactly equivalent to `(L_b^D)` for some `b>1`; the odd-anchor tower satisfies `(L_b^D)` with constant `1` yet violates every `(R_p)`, `p<4`. Smith's displayed constant `C_B(S,h)≥C(A_0+2)(1+16S^4)e^{32E_*S^4}` beats every fixed power and absolute-log target on growing boxes (`32·81^K-K>2500`, `K≥1`), but per-orbit scaling leaves `K(w)` unchanged, so this obstruction does not extend to all multi-orbit admissible weights. No actual-Wilson estimate in the corpus supplies `(L_b^D)`.

**Scope.** All positive results are exact operator/sequence algebra or abstract positive-partition statements. No 4D SU(2) Wilson `(R_p)`, log-defect bound, `(UPT)`, `(R_0)`, `(CB0)/(CB1)`, fixed-box seed `E`, or mass gap is proved or refuted; all remain open. No Clay claim is made.

**Keywords:** dilation defect; weighted-ray inversion; positive tower; endpoint coexistence; admissible weight; Smith barrier.

---

## 1. Setting

On a doubling-closed side class `𝒮` with positive partition functions `Z_r(S)`, pressure `F_r`, canonical excess `G_r(S)=log Z_r(S)-F_rS^4=o(S^4)`, residuals `ρ_{N,K}=G_N-G_K`, and defects `D_r(S)=16log Z_r(S)-log Z_r(2S)`, the exact dilation identity is
```
D_N(S)-D_K(S) = 16 ρ_{N,K}(S) - ρ_{N,K}(2S) =: (T ρ_{N,K})(S).
```
For weights `w_j=16^j a_j` on an orbit, the inverse-weight constant is `K(w)=sup_j (1/16)Σ_{m≥0}a_{j+m}/a_j`, and `||T^{-1}||=K(w)` when finite; the forward norm is `||T||=16+R(w)` with `R(w)=sup_j w_{j+1}/w_j`.

A positive additive tower on pairwise disjoint dyadic orbits `O_k={2^jS_k:j∈Z}` has `G_N=Σ_{1≤k<N}u_k`, `Z_N=e^{G_N}`, `F_N=0`, with `u_k` supported on `{2^jS_k:j≤0}`, vanishing for `j≥1`, finite peak `A_k:=u_k(S_k)>0`, and budget `x_k>0` decreasing (`x_{k+1}≤x_k`).

## 2. No-defeat theorem

**Theorem.** Let `w_T(2^jS_k):=C_k:=A_k/x_k` for all `j∈Z`, and `w_T:=1` off `∪_kO_k`. Then:

1. `K(w_T)=1/15`, `R(w_T)=1`, `||T||=17`.
2. `sup_{N>K,S} |ρ_{N,K}(S)|/(w_T(S)x_K)=1` (sharp; attained at `S=S_K`, `N=K+1`).
3. `sup_{N>K,S} |D_N(S)-D_K(S)|/(w_T(S)x_K)=16` (sharp; attained at `S=S_K`).

**Proof.** On `O_k`, `a_j=w_T(2^jS_k)/16^j=C_k16^{-j}`, so `a_{j+m}/a_j=16^{-m}` and `K=(1/16)Σ_{m≥0}16^{-m}=(1/16)/(1-1/16)=1/15`. Also `w_T(2S)=w_T(S)`, so `R=1` and `||T||=17`. For `K≤k<N` and `j≤0`,
```
|ρ_{N,K}(2^jS_k)|/(w_T(2^jS_k)x_K) = A_k2^{4j}/(C_kx_K) = 16^j x_k/x_K ≤ 1,
```
with equality at `k=K,j=0`. At the anchor, `T u_k(S_k)=16A_k` because `u_k(2S_k)=0`, so
```
|T u_k(S_k)|/(w_T(S_k)x_K) = 16A_k/(C_kx_K) = 16 x_k/x_K ≤ 16,
```
with equality at `k=K`. In the full-ray class `T u_k=16A_k1_{S=S_k}`; for anchor-bump towers the only other nonzero value is `T u_k(S_k/2)=-A_k`, with ratio `A_k/(C_kx_K)=x_k/x_K≤1`. ∎

**Consequences.** (a) The claim that the coexistence tower defeats every admissible `K(w)<∞` weight is superseded: every positive additive tower in this class is uniformized by its own admissible weight, with `K=1/15` and sharp constants `1,16`. (b) A bounded weight `w≡M` still fails for the rational critical tower `S_k=3^k, A_k=1, x_k=3^{-4k}`: the residual is `1` while `M x_K=M3^{-4K}→0`. Thus the weight space, not just power/log weights, is the right universal class. (c) Applied to the two-parameter family `S_K=3^K`, `x_K=3^{-γK}`, `A_K=C3^{(p_*-γ)K}` (`p_*∈[0,4]`, `γ>0`, `C>0`), the uniformizing weight is `w_T(2^j3^K)=C3^{p_*K}`, admissible with `K=1/15` and residual constant `1`; for `p_*>0` every bounded weight fails because `A_K/x_K=C3^{p_*K}→∞`.

## 3. Two errata in the endpoint-tower analysis

### E1. Horizon equality rigidity sign

Theorem 3(2) of the endpoint-tower report states that under `|δ_j|≤ε_jS_j^4` with `H=Σ_{m=0}^Jε_m=1`, `|ρ_0|/S_0^4=1/16` holds iff `δ_m=+\varepsilon_mS_m^4` for every `m`. The all-negative saturated profile is a counterexample. Take `J=1`, `S_0=1`, `ε_0=ε_1=1/2`, and `δ_m=-ε_mS_m^4` (`δ_0=-1/2`, `δ_1=-8`). Then `ρ_j=-(S_j^4/16)Σ_{m=0}^{J-j}ε_{j+m}` gives `ρ_0=-1/16`, `ρ_1=-1/2`, hence `16ρ_0-ρ_1=-1/2=δ_0`, `16ρ_1=-8=δ_1`, and `|ρ_0|/S_0^4=1/16`, although `δ_m≠+\varepsilon_mS_m^4`. Repair: `δ_m=σ ε_mS_m^4` for a common sign `σ∈{±1}` and all `m` (equality in `|ρ_0|≤(1/16)Σ|δ_m|`). The nonnegative-`δ` (positive-tower) statement and the strict-saturation consequence survive.

### E2. Monotone defect-bound proof line

Theorem 4 of that report proves `(R_4)⇒(R_4^D)` with constant `16C_4` for monotone towers from the line `Tρ=16ρ(S)-ρ(2S)≤16ρ(S)`. That line only bounds `Tρ` above. For the anchor-bump tower `S_k=3^k`, `x_k=3^{-4k}`, `u_k(S_k)=1`, `u_k=0` elsewhere, at `S=S_1/2=3/2` one has `ρ(S)=0`, `ρ(2S)=ρ(3)=1`, so `Tρ(S)=-1` and `|Tρ(S)|=1`, while `16ρ(S)=0`. Dividing by `S^4x_1=(3/2)^4·3^{-4}=1/16` gives `16=16C_4` (`C_4=1`), so the conclusion is still true. Repair: both `16ρ(S)` and `ρ(2S)` lie in `[0,16C_4S^4x_K]` by `(R_4)` at `S` and `2S`, hence
```
|Tρ| = |16ρ(S)-ρ(2S)| ≤ max(16ρ(S),ρ(2S)) ≤ 16C_4 S^4x_K.
```
Sharpness `16` is attained by the anchor-bump tower at `S=S_K` (and at `S_K/2`). The theorem stands with this proof line.

## 4. Gaussian endpoint separator: survival audit

For the Gaussian family on `N=S^4` sites with `λ_r=1+3^{-r^2}`, `β_r=logλ_r`, `α_r=(λ_r-1)^2/λ_r=2coshβ_r-2`, `Z_r(S)=(2π)^{N/2}det(L_N)^{-1/2}`, `F_r=(1/2)log(2π)-β_r/2`:
```
det L_N = sinh((N+1)β_r)/sinh β_r = λ_r^N (1-λ_r^{-2(N+1)})/(1-λ_r^{-2}),
G_r(S) = (1/2) log[(1-e^{-2β_r})/(1-e^{-2(N+1)β_r})] = (1/2)log[λ_r^N/det L_N].
```
For fixed `r`, `G_r(S)→(1/2)log(1-e^{-2β_r})<0`, so `G_r=o(S^4)` (not `→0`). With `M=N+1`, `y=β_KM`, one has `0≤G_K-G_N≤D_K=1/2 log[M(1-e^{-2β_K})/(1-e^{-2y})]≤1/2 log(1+2y)`, giving `(R_p)` for every `p>0` with `C_p≤(2^{1+p/2}/p)3^{16/p}` (`0<p<4`) and `C_p≤162` (`p≥4`). At `S_K=3^{ceil(K^2/4)}`, `r_K=4ceil(K^2/4)-K^2∈{0,3}`, `y=β_K(S_K^4+1)≥1`, and `D_K(S_K)≥(1/2)log(4/3)≈0.1438>0.1`, so `(R_0)` fails; the direct defect increments have magnitude `>4.9` at `K=1..4`, confirming `(R_0^D)` failure and `p_*=0` non-attainment. The model is a 1D Dirichlet Gaussian chain, not 4D Wilson; all actual-Wilson targets remain open.

## 5. Actual-Wilson subquartic-or-log target

The target `[∃0≤p<4:(R_p)] ∨ [∃b>1:(L_b^D)]` is equivalent to `[∃b>1:(L_b^D)]`, since `(R_p)` implies `(L_b^D)` for every `b>0` with constant `(16+2^p)c_p^*(b)C_p`, where `c_p^*(b)=1` for `b≤(4-p)ln2` and `c_p^*(b)=2^{4-p}e^{-b}[b/((4-p)ln2)]^b` for `b>(4-p)ln2`. The odd-anchor tower with `log Z_r(3^k)=h_k1_{k<r}`, `h_k=1/[16(1+8k/5)^b]`, satisfies `(L_b^D)` with constant `1` for every `b>0` while violating every `(R_p)`, `p<4`, since at `S=3^k,K=k,N=k+1` the ratio is `3^{(4-p)k}/(1+8k/5)^b→∞`.

Smith’s Proposition 4.32 displayed constants satisfy `ℓ_{S,h}≤e^{-E_*S^4}` and `C_B(S,h)=16ℓ_{S,h}^{-1}C_S+ℓ_{2S,h}^{-1}C_{2S}≥C(A_0+2)(1+16S^4)e^{32E_*S^4}`. On growing boxes `S_K=L^{(s-1)K}` this dominates `S_K^p` for every finite `p`, every `(log_2(2S_K))^b`, and every weight with `log w(S_K)=o(S_K^4)` (calibrated lower bound `32·81^K-K>2500` for `K≥1`). This is a lower bound on the displayed proof constants, not on the true Wilson defect. Scaling a weight by independent positive constants on disjoint orbits leaves `K(w)` unchanged, so this obstruction does not extend to all multi-orbit admissible weights; it concerns the fixed power/log targets and orbit-homogeneous/subexponential weights. No actual-Wilson estimate in the corpus supplies `(L_b^D)`, so the target remains open.

## 6. Reproducibility

All exact identities and counterexamples were checked with pure Python 3 standard-library arithmetic (`fractions.Fraction`, with `decimal.Decimal` at 70-90 significant digits only for the transcendental brackets `R`, `C_D^*`, and Gaussian quantities), deterministic and reading no files. The check suite covers the no-defeat theorem for four explicit towers, the two errata witnesses, Gaussian determinant/canonical identities and `(R_p)`/endpoint bounds, the piecewise log-defect constant, the absolute-log tower inequalities, and the Smith barrier arithmetic.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
