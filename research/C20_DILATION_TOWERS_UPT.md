# Campaign C20 Chief Report: exact p=4 horizon amplification, positive non-uniformity towers, and the repaired (UPT) bridge

**Role:** Campaign C20 Chief, the current campaign · **Date:** 2026-12-23
**Labels used strictly:** `PROVED`, `PROVED-CONDITIONAL`, `COUNTEREXAMPLE`, `NUMERICAL`, `OPEN`. Every positive theorem below is exact operator theory on weighted dyadic sequences or exact algebra in the **abstract positive-partition class**. The positive towers and abstract separations are **not** the actual 4D SU(2) Wilson measure. All actual-Wilson `(R_p)` (`p<4`), logarithmic defect bounds, `(UPT)`, `(R_0)`, `(CB0)/(CB1)`, seed `E`, and the mass gap are `OPEN`.

## 0. Verdict at a glance

1. **Envelope inversion theorem with exact norm (`PROVED`).** On a dyadic ray `S_j=q^j S_0` (`q>1`, `q=2` for block doubling), let `(T_q ρ)_j=q^4ρ_j-ρ_{j+1}` and let the defect be bounded by a dimensionless envelope `|(T_qρ)_j|≤C ε_j S_j^4`. Put `H(ε):=sup_{j≥0}Σ_{m≥0}ε_{j+m}∈[0,∞]`. Then the canonical inverse satisfies `|ρ_j|≤(C/q^4)H(ε)S_j^4`, with exact operator norm `H(ε)/q^4` (attained by `δ_j=ε_jS_j^4`). Conversely `H(ε)=∞` permits canonical residuals with `sup_j|ρ_j|/S_j^4=∞`. This is the dimensionless form of the exact inverse-weight criterion `K(w)<∞`; power weights `ε_j=q^{-(4-p)j}` give `H(ε)=q^{4-p}/(q^{4-p}-1)` and constant `1/(q^4-q^p)` (`1/15,1/14,1/12,1/8` at `q=2`, `p=0,1,2,3`).
2. **Sharp finite-horizon amplification (`PROVED`).** On a block `j=0,…,J` with `δ_j=0` for `j>J`, the exact worst-case amplification is `max_{0≤j≤J}|ρ_j|/(S_j^4) ≤ ((J-j+1)/q^4)·max_{0≤l≤J}|δ_l|/S_l^4`, maximized at `j=0` giving `(J+1)/q^4`. The extremal profile `δ_j=εS_j^4` has `ρ_j/S_j^4=ε(J-j+1)/q^4`. At the resonant exponent `p=4` the amplification therefore grows linearly in the horizon `J` with exact slope `1/16` (q=2) or `1/81` (q=3); this is the exact mechanism behind the unavoidable one-log loss.
3. **Uniform tower criterion and explicit positive non-uniformity tower (`PROVED` / `COUNTEREXAMPLE` in abstract positive-partition class).** For a family of canonical towers with defect envelopes `ε^{(r)}`, a uniform residual bound `sup_{r,j}|ρ^{(r)}_j|/S_j^4<∞` holds for all admissible defects iff `sup_r H(ε^{(r)})<∞`. Pointwise vanishing `sup_j ε^{(r)}_j→0` does **not** suffice. Explicit tower: `S_K=3^K`, horizon `J_K=K+1`, `ε^{(K)}=1/(J_K+1)`, `δ_{K,j}=ε^{(K)}S_{K,j}^4`, `ρ_{K,j}=S_{K,j}^4(J_K-j+1)/(16(J_K+1))`. Then `log Z_N=Σ_{k<N}ρ_k` is positive and canonical with `F_N=0`; the defect ratio is `1/(K+2)→0` everywhere, while the residual ratio at `S_K` is **exactly `1/16` for every `K`**. It violates every `(R_p)` with `p<4` and every log-improved residual bound `S^4/(log_2(2S/S_0))^b` for every `b>0` (including `b>1`), while its defect budget tends to zero pointwise.
4. **Exact logarithmic summability threshold (`PROVED`).** For a defect envelope `ε_j=(j+1)^{-b}`, `H(ε)<∞ iff b>1`, with exact norm `ζ(b)/q^4` at `j=0` and `h(j+1)/q^4`, `h(n)=n^{b-1}Σ_{k≥n}k^{-b}↘1/(b-1)`, for general `j`. At `b=1`, `H_{2^n}≥1+n/2↑∞`; harmonic divergence produces log-unbounded residuals. Hence for defect-level log improvements at `p=4`, the exact condition is **dyadic summability along the ray** `Σ_{m≥0}1/b(2^mS)<∞`, not merely `b(S)→∞` pointwise: our block tower with `b(2^mS_K)=J_K+1` for `0≤m≤J_K` has `b(S_K)→∞` yet sum `J_K/(J_K+1)→1`. This sharpens the reading of the earlier one-log-loss theorem.
5. **The chain `(UPT)⇒(R_0)⇒E` is false at the second arrow (`COUNTEREXAMPLE` in abstract positive-partition class); the repaired conditional bridge is `(UPT)⇒(R_0)` and `(UPT)⇒E` separately.** For `Z_r(S)=exp(log 2/15)` one has `F_r=0`, canonical residual `ρ_{N,K}≡0`, so **every** `(R_p)` holds with `C_p=0` for all `p` and all `N≥K`, yet `D_r(S)=15·log2/15=log2=0.693147…>2/137=0.0145985…`, so `E` fails at every box. More generally any `c>2/2055` gives residual zero and `E` failing. Thus no residual-only hypothesis can supply the seed `E`; the absolute defect of one rung is not controlled by inter-rung residuals. Under `(UPT)`, wrapping-polymer differentiation gives `(R_0)` with `C_0=C_poly A_0` (canonical inversion factor `1/15`, defect factor `17`) and the reference KP expansion gives `E` directly; `(UPT)` and all actual-Wilson bridge hypotheses remain `OPEN`.
6. **Certified computation and exact constants.** `checks.py` is pure Python 3 stdlib, deterministic, reads no files: **229 PASS / 0 FAIL** (`checks.log`), covering all finite-horizon matrix identities through `J=8`, q=3 tables, power/log envelopes, harmonic bounds, positive tower identities through `K=6`, bridge counterexample brackets, rational `ζ(2),ζ(3),ζ(4)` brackets, and exact endpoint tables.
7. **Actual 4D SU(2) Wilson status:** unchanged **`OPEN`**, Clay unsolved; no breakthrough claim.

## 1. Setting, canonical subtraction, and definitions

Fix `q≥2` (block factor `2` unless stated). Let `S_j=q^jS_0`, `j≥0`, be a ray in a side class closed under `S↦qS`. For positive partition functions `Z_r(S)` (`r` cutoff depth) assume the thermodynamic pressure `F_r=lim_{S→∞}S^{-4}log Z_r(S)` exists and define the canonical excess and defect
`G_r(S):=log Z_r(S)-F_rS^4=o(S^4)`, `D_r^{(q)}(S):=q^4log Z_r(S)-log Z_r(qS)=q^4G_r(S)-G_r(qS)` (using `q^4F_rS^4-F_r(qS)^4=0`).
For `N≥K≥1`, `ρ_{N,K}:=G_N-G_K` is canonical (`o(S^4)`) and
`(T_qρ_{N,K})(S):=q^4ρ_{N,K}(S)-ρ_{N,K}(qS)=D_N^{(q)}(S)-D_K^{(q)}(S)`.
The exact forward identity is `T_qG_r=D_r^{(q)}`, and on each orbit `ker T_q=span{S^4}`; canonical `o(S^4)` removes this kernel.

The defect/residual targets are:
- `(R_p^D)`: `|D_N^{(q)}(S)-D_K^{(q)}(S)|≤C_p^D S^p L^{-(a-υ)K}` for all `N≥K`, all sides `S` in the doubling-closed class (`0≤p<4`).
- `(R_p)`: `|ρ_{N,K}(S)|≤C_p S^p L^{-(a-υ)K}`.
- `E`: `∃ℓ_0 ∃K_0 ∀N≥K_0: |D_N^{(2)}(ℓ_0)|≤2/137` (fixed box, zero-flux terminal law).
- `(UPT)`: uniform all-torus Kotecký-Preiss class for `A_K^W` and `A_K^W+W_{N,K}` with constants `a,θ,ρ_0` independent of `K,N,S`, `‖W_{N,K}‖_*≤x_K≤A_0L^{-(a-υ)K}`; `(UPT)` is `OPEN` for actual Wilson.
- `(CB0)`: two-box exact coarse action lies in a controlled strong-coupling class with one-box trace `X≤1/8192`; `(CB1)`: approximate reference actions with summed free-energy comparison error `<1/4097`. Both are `OPEN`; as written `(CB0)` constrains only boxes `(2T_0)^3×T_0,(2T_0)^4` and does not imply `(R_0)` (disjoint `3^K` defect profile satisfies the two boxes and violates `(R_0)`, rechecked exactly at `C_0=1,10,100,10^6`).

## 2. Envelope inversion theorem (`PROVED`)

**Theorem 1 (envelope inversion).** Let `(ε_j)_{j≥0}` be nonnegative and `H(ε):=sup_{j≥0}Σ_{m≥0}ε_{j+m}∈[0,∞]`. On the canonical class (`ρ_j=o(S_j^4)`), for every sequence `δ` with `|δ_j|≤C ε_j S_j^4` the unique solution `T_qρ=δ` satisfies
`|ρ_j|≤(C/q^4)H(ε)S_j^4` for all `j≥0`, and the constant is sharp. If `H(ε)=∞`, `δ_j=ε_jS_j^4` has a canonical solution with `ρ_j/S_j^4=(1/q^4)Σ_{m≥0}ε_{j+m}` unbounded along a sequence (and if `Σ_m ε_{j+m}<∞` for each `j` but `sup_j=∞`, the residual is finite for each `j` yet not uniformly `O(S_j^4)`).

*Proof.* By iteration of `ρ_j=q^{-4}δ_j+q^{-4}ρ_{j+1}` (equivalently `ρ_j=Σ_{m=0}^{M-1}q^{-4(m+1)}δ_{j+m}+q^{-4M}ρ_{j+M}`) the canonical tail `q^{-4M}ρ_{j+M}=q^{4j}S_0^4·o(1)` vanishes. Then `|ρ_j|≤C S_0^4q^{4j}Σ_{m≥0}q^{-4(m+1)}ε_{j+m}q^{4(j+m)}/q^{4j} = (C/q^4)S_j^4Σ_{m≥0}ε_{j+m}`. Sharpness is the stated positive profile: `T_q(S_j^4·(1/q^4)Σ_{m≥0}ε_{j+m})=ε_jS_j^4` (difference telescopes). ∎

**Finite-horizon corollary.** For `δ_j=0` for `j>J`, `ρ_j=(1/q^4)S_j^4Σ_{m=0}^{J-j}ε_{j+m}`, so
`max_{0≤j≤J}|ρ_j|/S_j^4 = (1/q^4)max_{0≤j≤J}Σ_{m=0}^{J-j}ε_{j+m} ≤ ((J+1)/q^4)max_{0≤l≤J}ε_l`,
with equality at `j=0` for `ε_j≡ε`. Equivalently `q^4(J-j+1)^{-1}` is the exact `L¹→L¹` row-sum gain on a horizon `J`. At `q=2` this is `(J+1)/16`; at `q=3` `(J+1)/81` (checked exactly with matrices for `J=0..8` and `0..5`). The extremal defect is the geometric profile `δ_j=εS_j^4`.

**Power-weight corollary and exact constants.** With `ε_j=q^{-(4-p)j}` (`p<4`), `H(ε)=q^{4-p}/(q^{4-p}-1)` and `H(ε)/q^4=1/(q^4-q^p)`. Thus `(R_p^D)⇒(R_p)` with exact constant `1/(q^4-q^p)`, and conversely `(R_p)⇒(R_p^D)` with `q^4+q^p`.

| p | q=2 forward `16+2^p` | q=2 inverse `1/(16-2^p)` | q=3 forward `81+3^p` | q=3 inverse `1/(81-3^p)` |
|---:|---:|---:|---:|---:|
| 0 | 17 | 1/15 | 82 | 1/80 |
| 1 | 18 | 1/14 | 84 | 1/78 |
| 2 | 20 | 1/12 | 90 | 1/72 |
| 3 | 24 | 1/8 | 108 | 1/54 |
| 4 | 32 | ∞ (resonance) | 162 | ∞ |

These recover and re-derive the exact inverse-weight theorem for power weights and the exact `K(w)<∞` criterion: writing `w_j=q^{4j}/ε_j` (and `a_j=w_j/q^{4j}`) the same sum gives `K(w)=q^{-4}sup_j a_j^{-1}Σ_{m≥0}a_{j+m}`, `T_q` bijective on `X(w)` iff `K(w)<∞`. The new envelope form is the natural dimensionless version needed for tower comparisons.

## 3. Tower non-uniformity theorem and sharp positive tower

**Theorem 2 (uniformization dichotomy; `PROVED`).** Let `r` index a family of canonical towers (or finite-horizon blocks) with defect-ratio envelopes `ε^{(r)}_j≥0`. Define `H(ε^{(r)})=sup_jΣ_{m≥0}ε^{(r)}_{j+m}`. Then:
1. Every admissible defect `|δ^{(r)}_j|≤Cε^{(r)}_jS_j^4` has residuals uniformly bounded by `|ρ^{(r)}_j|≤(C/q^4)sup_{r'}H(ε^{(r')})S_j^4` iff `H_*:=sup_rH(ε^{(r)})<∞`; exact constant `H_*/q^4`.
2. If `H_*=∞`, there exist canonical residuals with `sup_{r,j}|ρ^{(r)}_j|/S_j^4=∞`; if `H(ε^{(r)})→∞` then even a single sequence of blocks attains arbitrarily large residual ratio.
3. In particular, `sup_{r,j}ε^{(r)}_j→0` does not imply uniform residual control, and cannot be substituted for `sup_rH(ε^{(r)})<∞`.

*Proof.* (1)-(2) are Theorem 1 applied uniformly and then taking `sup_r`; necessity follows by choosing the extremal `δ=εS^4` on a horizon where the partial sum exceeds `M`. ∎

**Proposition 2 (explicit positive non-uniformity tower; `PROVED` algebra, `COUNTEREXAMPLE` abstract positive-partition class).** For `K≥1`, set `J_K:=K+1`, `S_K:=3^K`, and on the disjoint dyadic ray `O_K={2^j3^K:j≥0}` put
`ε^{(K)}:=1/(J_K+1)`, `δ_{K,j}:=ε^{(K)}S_{K,j}^4` for `0≤j≤J_K` and `0` for `j>J_K`,
`ρ_{K,j}:=S_{K,j}^4(J_K-j+1)/(16(J_K+1))` for `0≤j≤J_K`, `0` for `j>J_K`, where `S_{K,j}=2^j3^K`.
Define `log Z_N(S):=Σ_{k=1}^{N-1}ρ_{k,j}` on `2^j3^k` (`S∈O_k`, `k<N`), `0` elsewhere, and `F_N:=0`. Then:
1. `Z_N(S)=exp(log Z_N(S))>0`, and each fixed `N` has finite support in `j` on each ray, so `F_N=0`, `G_N=log Z_N`, `ρ_{N,K}=ρ_K` on `O_K` for `K≤N` (exact canonical subtraction).
2. `16ρ_{K,j}-ρ_{K,j+1}=δ_{K,j}` for all `j`, with `ρ_{K,J_K+1}=0`; all terms are positive. At every `j≤J_K`, `|δ_{K,j}|/S_{K,j}^4=1/(J_K+1)→0` uniformly in `j,K`.
3. At `S=S_K` (`j=0`) the canonical residual ratio is `ρ_{K,0}/S_K^4=1/16` for every `K`, and the maximum over `j` is exactly `1/16`. Thus the finite-horizon amplification `(J_K+1)ε^{(K)}/16=1/16` is attained at every rung.
4. For every `p<4`, `ρ_{K,0}/S_K^p=S_K^{4-p}/16=3^{K(4-p)}/16→∞`. For every fixed `b>0`, `ρ_{K,0}/(S_K^4/(\log_2(2S_K))^b)=(1+K\log_23)^b/16→∞` (certified lower bound `\log_23>158/100` gives `>1` already at `K=10` for `b=1,2,3`). Hence this single positive canonical tower violates every `(R_p)` (`p<4`) and every log-improved residual bound, even though its defect-ratio envelope vanishes everywhere.

*Proof.* Direct substitution: `16ρ_{K,j}-ρ_{K,j+1}=S_{K,j}^4[(J_K-j+1)-(J_K-j)]/(J_K+1)=ε^{(K)}S_{K,j}^4=δ_{K,j}`; at `j=J_K`, `16ρ_{K,J_K}=S_{K,J_K}^4/(J_K+1)=δ_{K,J_K}`. Positivity and support are immediate; the ratios are displayed. ∎

**Interpretation.** The tower makes defect saving `ε→0` at the resonant exponent `p=4` compatible with an `O(S^4)` residual: the one-log loss is real and sharp. It also exposes the exact non-uniformity: `ε^{(K)}→0` is uniform in `j` for each `K`, yet the horizon sum `H(ε^{(K)})=1` stays constant. Any future Wilson proof must control either a weighted horizon sum (`K(w)<∞`), a log power `b>1` with its exact `ζ(b)/16` constant, or a subquartic `p<4` exponent with `1/(16-2^p)`; none can follow from pointwise vanishing alone.

## 4. Logarithmic threshold and summability (`PROVED`)

Take `ε_j=(j+1)^{-b}`, so `S^4ε_j=S^4/(\log_2(2S/S_0))^b` on `S_j=2^jS_0` (`j≥0`, `S_0=1` convention).

**Theorem 3 (log envelope).**
1. For `b>1`, `H(ε)<∞`, and the exact residual bound from `|δ_j|≤C_D S_j^4/(j+1)^b` is `|ρ_j|≤(C_D/16)h(j+1)S_j^4` where `h(n)=n^{b-1}Σ_{k≥n}k^{-b}` is strictly decreasing from `h(1)=ζ(b)` to `1/(b-1)`; the exact norm at `j=0` is `ζ(b)/16`. Rational certified intervals: `ζ(2)/16=π^2/96∈(0.10280,0.10282)`, `ζ(3)/16∈(0.0751,0.0752)`, `ζ(4)/16=π^4/1440∈(0.06764,0.06765)`. The bound is attained by `δ_j=S_j^4/(j+1)^b`.
2. For `0<b≤1`, `H(ε)=∞` (`b=1`: `H_{2^n}≥1+n/2↑∞`; `b<1`: power divergence). Positive towers with `δ_j=S_j^4/(j+1)^b` on a horizon have residual ratio `(1/16)Σ_{m=0}^{J}1/(m+1)^b` unbounded in `J`; at `b=1` it grows like `(\log J)/16`.
3. Defect-level pointwise vanishing `b(S)↑∞` is not the criterion: for the block tower `b_j=J_K+1` on `0≤j≤J_K`, `b(S_K)→∞` but `Σ_{m=0}^{J_K}1/b_m=J_K/(J_K+1)→1` and the residual stays `1/16`. The exact criterion is `sup_jΣ_{m≥0}1/b_{j+m}<∞` (equivalently `H(ε)<∞`); for regularly varying `b_j=(j+1)^b`, this is exactly `b>1`, with one log lost (`b→b-1` in residual normalization when using `w_j=16^j/(j+1)^b`). This is the defect-level sharpening of the one-log-loss theorem.

**Proof.** For `b>1`, `H(ε)=ζ(b)` at `j=0`; the monotonicity of `h(n)` and its limit follow from `h(n)=Γ(b)^{-1}∫_0^∞u^{b-2}e^{-u}φ(u/n)du`, `φ(x)=x/(1-e^{-x})` increasing from `1`, giving `h(1)=ζ(b)>h(n)>∫u^{b-2}e^{-u}du=1/(b-1)`. For `b≤1`, integral test gives divergence; harmonic lower bound `H_{2^n}≥1+n/2` is exact by grouping `Σ_{k=2^{r-1}+1}^{2^r}1/k≥1/2` for `r=1..n`. ∎

## 5. Bridge audit: `(UPT)⇒(R_0)⇒E` refuted; repaired conditional bridge

**Proposition 3 (residual bounds never imply `E`; `PROVED`, `COUNTEREXAMPLE` abstract positive-partition class).** For any `c>2/2055=2/(15·137)`, set `Z_r(S):=exp(c)` for all depths `r` and sides `S`. Then:
- `Z_r(S)>0`, `F_r=lim S^{-4}c=0`, `G_r(S)=c=o(S^4)` (canonical for every `r,S`);
- `ρ_{N,K}=G_N-G_K≡0`, so `(R_p)` holds for every `p≥0` with `C_p=0` for all `N≥K,S`, and every exact-orbit cancellation identity holds;
- `D_r^{(2)}(S)=16c-c=15c`, and `15c>2/137` iff `c>2/2055`, so `E` fails at every box and every cutoff.
At `c=log2/15` one has `D_r≡log2=0.693147…>2/137=0.01459854…`; the certified bracket `0.693147<log2` and exact fraction `2/2055=2/(15·137)` are checked. Thus `(R_0)⇏E`, and even the conjunction of all residual bounds `(R_p)` with zero constant does not supply the seed `E`. Conversely `E` (holding at one box) does not imply `(R_0)`: put `log I_N(S_K)=1/16` on disjoint sides `S_K=3^K` for `N≥K+1`; then `D_r(1)=0` gives `E` at `ℓ_0=1`, `(R_3),(R_4)` hold on that profile, but `(R_0)` fails once `3^K>17C_0` (checked at `C_0=1,10,100,10^6`).

**Proposition 4 (repaired bridge; `PROVED-CONDITIONAL` on a prior report's the current campaign audit inputs; `(UPT)` OPEN).** Under `(UPT)`:
1. Differentiating `log Z(A+tW)` along the uniform KP class and summing wrapping polymers gives `|G_{K,W_{N,K}}(S)-G_K(S)|≤C_poly x_K` uniformly in `S,K,N`; with `x_K≤A_0L^{-(a-υ)K}` this is `(R_0)` with `C_0=C_polyA_0`. By Theorem 1 (`p=0, q=2`) the defect bound follows with `17C_polyA_0`, and the round-trip constant is `17/15` (sharp at alternating residual).
2. The reference KP expansion itself gives `|D_K^{(2)}(ℓ_0)|≤C M_0^3e^{-caM_0}` at fixed physical `ℓ_0` as `K→∞`, hence `E` **directly**, without any `(R_0)` transfer or seed import.
3. Therefore the correct conditional diagram is `(UPT)⇒(R_0)` and `(UPT)⇒E` separately; the literal chain `(UPT)⇒(R_0)⇒E` is invalid because its second arrow fails. `(UPT)` is strictly stronger than two-box `(CB0)` (which only constrains two boxes and permits the disjoint `3^K` counterexample), than `(CB1)` as a fixed-reference-two-box statement (CB1 requires summed free-energy comparison errors `<1/4097` with an exact reference action containing the non-Wilson `β^8` terms), and than `(UCA)` (fixed-scale, two tori). `(CB0)/(CB1)/(UCA)/(UPT)` and actual-Wilson `(R_0),E` remain `OPEN`.
4. Transfer window table at `a=2, υ=1/10` (`γ=a-υ=19/10`): `s_max(p)=1+γ/p`: `p=1: 29/10`, `p=2: 39/20`, `p=3: 49/30`, `p=4: 59/40`, `p=0: ∞`; the coexistence attack at `s=3/2` is supercritical since `59/40<3/2` (`3/2-59/40=1/40`). The exact positive cancellation tower of Proposition 2 therefore also defeats any claim that positivity, canonical subtraction, exact RG algebraic compatibility, and defect saving at `p=4` supply `(UPT)` or `E`.

**Constructive path to `E` (exact missing inputs).** Either (i) prove `(UPT)` for the exact coarse Wilson actions and off-Wilson residuals along the tuned family with explicit `(a,θ,ρ_0)`, then both `(R_0)` and `E` follow with the constants above; or (ii) prove an independent direct seed `D_K(S_K)≤2/137-η` at one growing box plus `p=0` transfer error `η=(17C_polyA_0)L^{-(a-υ)K}` (no circular import of `E`) and optimize `K` against the explicit exponent. No actual-Wilson input supplying (i) or (ii) exists in the audited corpus; current Balaban/Smith bounds are volume-exponential in `S^4` and cannot be rescaled by any `K(w)<∞` weight.

## 6. Certified computation

Run from `the working archive`:
```sh
python3 checks.py > checks.log
tail -1 checks.log   # SUMMARY: PASS=229 FAIL=0
```
Sections: `S0` constants/brackets (`log2`, `logcosh1`, `R=0.566219…`, `2/137`, rational `π`); `S1` finite-horizon matrix identities and exact amplification for q=2,3; `S2` envelope inversion, power constants, harmonic lower bounds, block sums; `S3` positive non-uniformity tower identities and violation ratios; `S4` bridge counterexample, extremal forward constants, endpoint table, separations; `S5` zeta brackets and log threshold; `S6` q=3 constants; `S7` summary arithmetic. All identities use exact `Fraction`/integer arithmetic; Decimal series are used only with explicit certified rational brackets.

## 7. Campaign claim/errata ledger and open items

| Claim | Status | Evidence |
|---|---|---|
| Envelope inversion `H(ε)<∞`, exact norm `H(ε)/q^4`; finite-horizon amplification `(J+1)/q^4` | `PROVED` | Theorem 1, Prop. 1; checks S1-S2 |
| Uniform tower criterion `sup_r H(ε^{(r)})<∞`; pointwise vanishing insufficient | `PROVED` | Theorem 2; checks S2-S3 |
| Positive canonical tower with defect ratio `→0` and residual ratio `1/16` constant; violates all `(R_p)` `p<4` and all log gains | `PROVED` algebra / `COUNTEREXAMPLE` abstract positive class | Prop. 2; checks S3 |
| Log defect `b>1`: exact `ζ(b)/16`; `b=1` harmonic divergence; summability along ray is exact criterion | `PROVED` | Theorem 3; checks S5 |
| `(R_0)⇏E`; all `(R_p)` with `C_p=0` and residual zero can fail `E`; `E` does not imply `(R_0)` | `COUNTEREXAMPLE` abstract positive class | Prop. 3; checks S4 |
| `(UPT)⇒(R_0)` and `(UPT)⇒E` (not via `R_0`); `(CB0)/(CB1)` two-box not `(R_0)` | `PROVED-CONDITIONAL` + `PROVED` separations | Prop. 4; checks S4 |
| Actual 4D SU(2) Wilson `(R_p)` `p<4`, log `b>1`, `(UPT)`, `(R_0)`, `(CB0)/(CB1)`, `E`, mass gap | **`OPEN`** | no Wilson input; no Tier claim |

**Errata/clarification to inherited statement.** A prior report §5.2's statement that a residual bound with any `b(S)→∞` closes the endpoint remains `PROVED` (it bounds `|D|≤17C/b(S)`). The converse at defect level is **not** implied by pointwise `b(S)→∞`; it requires dyadic summability `Σ_m1/b(2^mS)<∞` (or `H(ε)<∞`). Proposition 2 gives an exact positive counterexample to the converse if read pointwise (`b(S_K)=J_K+1→∞` yet residual ratio `1/16`).

**Next-wave target.** Replace the pointwise envelope tests by the exact summability/weight criterion `H(ε)<∞` in all Wilson RG-tail estimates; seek an actual-Wilson estimate `|D_N-D_K|≤C_D S^4 L^{-(a-υ)K}/(\log_2(2S/S_0))^b` with `b>1` (then exact `ζ(b)/16` residual constant and endpoint closure), or a subquartic `p<4` bound. Keep `(UPT)`/`E` marked `OPEN`; any claimed proof of `E` from residual bounds alone is refuted by the constant family.

*End of this report REPORT.md.*

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
