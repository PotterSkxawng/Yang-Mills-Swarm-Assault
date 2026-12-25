# Positive canonical endpoint towers: arbitrary critical exponents and constants, vanishing-strength non-uniformity, monotone defect bounds, and endpoint coexistence

## Integrator card

| Field | Content |
|---|---|
| **Exact claims / labels** | (1) `PROVED` exact algebra (abstract positive-partition class): **sharp endpoint tower family** - for every `γ>0`, every `p_*∈[0,4]`, and every `C>0`, there is an explicit positive canonical tower on disjoint dyadic orbits with `(R_{p_*})` sharp constant `C`, `(R_p)` holding for `p_*≤p≤4` with exact constant `C·3^{p_*-p}` and failing for every `p<p_*`, and `(R_p^D)` with exact constant `16C·3^{p_*-p}`. Both absolute defect ratio and absolute residual ratio decay like `3^{(p_*-4-γ)K}`; with `p_*=0` the endpoint `(R_0)` is attained with arbitrary sharp constant `C`; with `p_*=4` one gets `(R_4)` constant `C` and failure of every `(R_p)`, `p<4`, and every absolute-log residual bound `b>0`. (2) `PROVED` / `COUNTEREXAMPLE` (abstract): **vanishing-strength non-uniformity** - shifting the tower start and choosing `γ>0` makes `sup_K H(ε^{(K)})`, `sup|ρ|/S^4`, and defect ratios arbitrarily small, yet no `(R_p)` with `p<p_*` holds; at `p_*=4` no subquartic or log-`b>1` bound holds even with arbitrarily small endpoint constant `C_4`. (3) `PROVED`: **horizon extremizer equality and non-uniqueness** - all positive horizon profiles with total mass `1` attain the sharp anchor ratio `1/16`; strict saturation of any defect lowers the ratio; defect-ratio ceiling `δ` needs horizon length at least `1/δ-1`. (4) `PROVED`: **monotone endpoint defect bound** - for monotone positive towers `C_D≤16 C_4`, sharp `16` (attained by the coexistence/bump tower), while the two-state sharp constant `C_D^*=11.324910344148…` is strictly smaller and sharp only within the two-state class; endpoint `(R_4)/(R_4^D)` bounds do not determine `E`: disjoint-orbit towers satisfy `E` trivially at `ℓ_0=1`, while the two-state tower fails `E` at every fixed box since `D_r(S)→15\log 2=10.3972…>2/137`. (5) `OPEN`: all actual 4D SU(2) Wilson analogs. |
| **Scope** | Exact operator/sequence algebra and explicit positive-partition families on the abstract side class `𝒮=∪_{K≥1}{2^j3^K:j∈Z}`. No claim about the actual 4D SU(2) Wilson measure. Actual-Wilson `(R_p)` (`p<4`), absolute-log defect `b>1`, `(UPT)`, `(R_0)`, `(CB0)/(CB1)`, seed `E`, and the mass gap remain **`OPEN`**. |
| **Constants** | `S_K=3^K`, `x_K=3^{-γK}`, `A_K=C S_K^{p_*}x_K`, `u_K(2^jS_K)=A_K2^{4j}` (`j≤0`), `0` (`j≥1`), `T u_K=16A_K 1_{S=S_K}`; sharp endpoint constants `C` (residual) and `16C` (defect); absolute ratios `C3^{(p_*-4-γ)K}` and `16C3^{(p_*-4-γ)K}`; horizon sharp `1/16`, length bound `J+1≥1/δ_max`; monotone bound `C_D≤16C_4`; two-state `C_D^*=11.324910344148…∈(11.3249,11.3250)`; `15\log 2=10.3972…>2/137=0.0145985…`; `log_2 3∈(3/2,8/5)` (`3^2>2^3`, `3^5<2^8`). |
| **Files** | `REPORT.md`; `checks.py` (pure Python 3 stdlib, deterministic, reads no files); `checks.log` (`SUMMARY: PASS=32132 FAIL=0`, exit 0). |
| **One-line public summary** | Explicit endpoint towers realize every critical exponent `p_*∈[0,4]` and every sharp endpoint constant `C>0`, persist with arbitrarily small quartic defect/residual ratios, share the sharp monotone defect bound `16C_4`, and separate endpoint bounds from the fixed-box seed `E`. |
| **Opening exploited** | Prior positive non-uniformity tower (`S_K=3^K`, horizon `J_K=K+1`, defect ratio `→0`, residual ratio `1/16`); additive positive-tower classification and coexistence tower (`S_K=3^K`, `x_K=R3^{-4K}`, `R=1-\log\cosh 1`); corrected `p_*` realization and `p_*=0` endpoint tower; two-state endpoint coexistence tower with `C_D^*=11.324910344148…`; admissible-weight refutation/correction; two-box `E` cutoff. |
| **Ledger item moved** | Positive canonical towers, endpoint coexistence, tower non-uniformity: new sharp two-parameter endpoint realization theorem; vanishing-strength non-uniformity counterexample (arbitrarily small endpoint constant and horizon envelope); monotone `C_D≤16C_4` sharp bound separating two-state `C_D^*`; horizon equality/non-uniqueness classification; endpoint/E separation; actual-Wilson analog retained `OPEN` with the minimal missing lemma isolated. |

---

## 1. Setting and definitions

Fix `L=3`, depth budget `x_K:=3^{-γK}` (`γ>0`), anchor `S_K:=3^K`, and the doubling-closed abstract side class
`𝒮 := {2^j 3^K : j∈Z, K≥1}`. On each orbit `O_K={2^jS_K:j∈Z}` define
`(Tf)(S):=16f(S)-f(2S)`.
For positive partition functions `Z_N(S)` with pressure `F_N`, put `G_N:=log Z_N-F_N S^4` (canonical `o(S^4)`) and, for `N>K`,
`ρ_{N,K}:=G_N-G_K`, `D_N(S):=16\log Z_N(S)-\log Z_N(2S)`.
Then the exact dilation identity is
`D_N-D_K=Tρ_{N,K}`. For `0≤p≤4` and a decreasing budget `x_K`:
- `(R_p)`: `sup_{N>K,S∈𝒮}|ρ_{N,K}(S)|/(S^p x_K)<∞`;
- `(R_p^D)`: `sup|D_N(S)-D_K(S)|/(S^p x_K)<∞`;
- absolute-log residual `(L_b)`: `sup|ρ_{N,K}(S)|/[(S^4/[\log_2(2S)]^b)x_K]<∞`;
- `E`: `∃ℓ_0∃K_0∀N≥K_0: |D_N(ℓ_0)|≤2/137`.

A **positive canonical tower** here is a family `Z_N=e^{G_N}>0` with `F_N=0`, `G_N` finitely supported in `S` for each fixed `N` (hence canonical), and residuals `ρ_{N,K}=Σ_{K≤k<N}u_k` on pairwise disjoint orbits `O_k`; **monotone** means `u_k≥0` (so `ρ_{N,K}≥0`).

## 2. Theorem 1 - sharp two-parameter endpoint tower family (`PROVED`, abstract class)

> **Theorem 1.** For every `γ>0`, every `p_*∈[0,4]`, and every `C>0`, define for `K≥1`
> `A_K:=C S_K^{p_*}x_K=C3^{(p_*-γ)K}`, and on `O_K` set
> `u_K(2^jS_K):=A_K2^{4j}` for `j≤0`, and `u_K(2^jS_K):=0` for `j≥1`.
> Define `G_N:=Σ_{1≤k<N}u_k`, `Z_N:=e^{G_N}`, `F_N:=0`. Then:
> 1. `Z_N>0`, `G_N=o(S^4)`, `F_N=0`, and for `N>K`, `ρ_{N,K}=Σ_{K≤k<N}u_k`. Exact operator identity:
>    `T u_K=16A_K·1_{S=S_K}`; equivalently `Tρ_{N,K}` is supported at `S=S_k` (`K≤k<N`) with value `16A_k`.
> 2. **Sharp endpoint and spectrum.** For every `p∈[p_*,4]`, `(R_p)` holds with exact constant
>    `C_p=C3^{p_*-p}`, and `(R_p^D)` holds with exact constant `16C_p`. For every `p<p_*`, both fail at the anchor `S=S_K` (`N=K+1`) since the ratio is `C3^{(p_*-p)K}→∞`. At `p=p_*` the constants are exactly `C` and `16C`.
> 3. **Quartic vanishing.** At the anchor,
>    `ρ_{K+1,K}(S_K)/S_K^4=A_K/S_K^4=C3^{(p_*-4-γ)K}` and
>    `(D_{K+1}-D_K)(S_K)/S_K^4=16C3^{(p_*-4-γ)K}`;
>    these are the maxima over `S∈O_k`, `K≤k<N`, and tend to `0` exponentially as `K→∞`. The envelope `H(ε^{(K)})=16C3^{(p_*-4-γ)K}` along the forward ray `S_K,2S_K,…` gives the exact residual bound `H/16=C3^{(p_*-4-γ)K}`, so the envelope constant itself vanishes.
> 4. **Endpoints.** For `p_*=0`: `(R_0)` holds with exact sharp constant `C` and `(R_0^D)` with `16C` (the endpoint `p_*=0` is attained, unlike the earlier `S_s=3^{s^2}` non-attained tower). For `p_*=4`: `(R_4)` holds with exact sharp constant `C`, `(R_4^D)` with `16C`, while every `(R_p)`, `p<4`, fails and every `(L_b)`, `b>0`, fails: at `S=S_K`,
>    `ρ_{K+1,K}(S_K)/[(S_K^4/[\log_2(2S_K)]^b)x_K]=C(1+K\log_23)^b→∞`.

**Proof.** (1) For `j≤0`, `16u_K(2^jS_K)-u_K(2^{j+1}S_K)=A_K2^{4j}(16-16)=0`; at `j=0`, `16u_K(S_K)-u_K(2S_K)=16A_K` because `u_K(2S_K)=0`; at `j≥1` both terms vanish. Thus `T u_K=16A_K1_{S_K}`. For fixed `N`, only finitely many `k<N` are nonzero and on each such orbit `u_k=0` for all `j≥1`, so `G_N(S)=0` for all sufficiently large `S` on every orbit; hence `F_N=lim_{S→∞}S^{-4}\log Z_N(S)=0`, `Z_N>0`, and `G_N=o(S^4)` is canonical.

Then for `N>K`, on `O_k`:
- `k<K`: both `G_N,G_K` include `u_k` so difference 0;
- `K≤k<N`: `G_N` includes `u_k`, `G_K` does not, difference `u_k`;
- `k≥N`: both exclude, difference 0.
Hence `ρ_{N,K}=Σ_{K≤k<N}u_k`.

(2) For `K≤k<N` and `j≤0`, `|ρ_{N,K}(2^jS_k)|/((2^jS_k)^p x_K)=A_k2^{4j}/(S_k^p2^{pj}x_K)=C3^{(p_*-p)k}(x_k/x_K)2^{(4-p)j}`. Since `p≤4`, `j≤0`, and `x_k≤x_K`, the factors are `≤1`; the supremum is attained at `k=K,j=0`, giving `C3^{(p_*-p)K}`. Over `K≥1`, for `p>p_*` this is maximal at `K=1`, giving `C3^{p_*-p}`; for `p=p_*` it equals `C` for every `K`, giving sharp constant `C`. For `p<p_*` it diverges as `K→∞`. The defect identity `D_N-D_K=Tρ_{N,K}=Σ_{K≤k<N}T u_k` gives `16A_k` at `S_k`; dividing by `S_k^p x_K` multiplies by `16`, proving the `(R_p^D)` constants. ∎

(3) At anchor `(k=K,j=0)` the residual ratio is `A_K/S_K^4=C3^{p_*K-γK-4K}=C3^{(p_*-4-γ)K}`; for `j≤0`, `u_K(2^jS_K)/(2^jS_K)^4=A_K/S_K^4` (constant on the backward ray), and for `j≥1` it is 0. Defect ratio is `16` times. Along the forward ray `j≥0`, `δ_0=16A_K`, so `ε_0=δ_0/S_K^4=16A_K/S_K^4` and `ε_j=0` for `j≥1`; `H(ε)=ε_0=16C3^{(p_*-4-γ)K}`; exact residual bound `H/16`. ∎

(4) For `p_*=0`, formula in (2) gives `C_0=C`; for `p_*=4`, `C_4=C`, `C_4^D=16C`; failure of `p<4` from (2), and at `S_K` the absolute-log ratio is
`ρ_{K+1,K}(S_K)/(w_b(S_K)x_K)=C S_K^{p_*}x_K·[\log_2(2S_K)]^b/(S_K^4x_K)`. At `p_*=4` this is `C[1+K\log_23]^b→∞` for every `b>0`, proving failure of every `(L_b)`. ∎

**Remarks.** The coexistence tower is the special case `p_*=4`, `γ=4`, `C=1` (up to `x_K=R3^{-4K}` normalization). The family makes the endpoint constant `C` and the critical exponent `p_*` independent parameters and shows that `(R_{p_*})` is attained for every `p_*∈[0,4]`, including `p_*=0`. No real-power subtlety arises in the proof: all ratios are exact powers of positive quantities.

## 3. Theorem 2 - vanishing-strength non-uniformity (`PROVED` / `COUNTEREXAMPLE`, abstract)

> **Theorem 2.** Fix `p_*∈[0,4]`, `γ>0`, and `C>0`. Let `η>0` be arbitrary. Starting the tower of Theorem 1 at any `K_0` with `C3^{(p_*-4-γ)K_0}<η` (and setting `u_k=0` for `k<K_0`), one obtains a positive canonical tower with
> `sup_{K≥K_0}\sup_S|ρ^{(K)}(S)|/S^4<η`, `sup_{K≥K_0}\sup_{j}ε^{(K)}_j<16η`, and `sup_K H(ε^{(K)})<16η`,
> yet `(R_p)` fails for every `p<p_*`. At `p_*=4`, every `(R_p)`, `p<4`, and every `(L_b)`, `b>0`, fails, even when `C_4=C<η` is chosen arbitrarily small.

**Proof.** By Theorem 1(3), the absolute residual ratio is `C3^{(p_*-4-γ)K}` and the defect ratio is `16C3^{(p_*-4-γ)K}`, both decreasing in `K`; the envelope `H` is `16` times the residual ratio. Choose `K_0` large enough. Failure of `(R_p)` for `p<p_*` is independent of `K_0`: at `S=S_K`, `N=K+1`, the ratio is `C3^{(p_*-p)K}→∞`. For `p_*=4`, the absolute-log ratio is `C(1+K\log_23)^b→∞` for every `b>0`. Choosing `C` as small as desired keeps `C_4=C` (the sharp `(R_4)` constant) below `η` while all failures persist. ∎

**Contrast with the prior non-uniformity tower.** Prior seed tower had defect ratio `→0` but residual ratio fixed at `1/16` and `H=1`. Theorem 2 shows the residual ratio, defect ratio, and horizon envelope can all vanish arbitrarily fast at quartic scale (even `H^{(K)}→0` uniformly), yet the critical exponent `p_*` and subquartic/log failure survive. Thus no positive lower bound on the constants (nor uniform `o(S^4)` residual saving) can bootstrap pointwise quartic defect saving to `(R_p)` `p<4` or `(L_b)` `b>1`.

## 4. Theorem 3 - horizon extremizers: equality classification and non-uniqueness (`PROVED`, exact algebra)

Let `S_j=2^jS_0` and let `ε_0,…,ε_J≥0` on a forward horizon `0≤j≤J`. Define `δ_j:=ε_jS_j^4` (`0≤j≤J`), `δ_j:=0` (`j>J`) and
`ρ_j:=(S_j^4/16)Σ_{m=0}^{J-j}ε_{j+m}` (`0≤j≤J`), `ρ_j:=0` (`j>J`). Then `Tρ=δ`; all terms are nonnegative; `ρ_j/S_j^4=(1/16)Σ_{m=0}^{J-j}ε_{j+m}` is decreasing in `j`, so `max_jρ_j/S_j^4=ρ_0/S_0^4=(1/16)Σ_{m=0}^Jε_m`. Consequences:
1. **Non-uniqueness of extremizers.** For every positive vector `ε` with `Σε_m=1`, the anchor ratio is exactly `1/16`; there is a full simplex of distinct extremal profiles (not only the uniform profile `ε_m=1/(J+1)`). They all have `max_j|δ_j|/S_j^4=max_mε_m` and horizon integral `H=1`.
2. **Equality rigidity.** Under the envelope bound `|δ_j|≤ε_jS_j^4` with `H:=Σ_{m=0}^Jε_m=1`, `|ρ_0|/S_0^4=1/16` holds iff `δ_m=+\varepsilon_mS_m^4` for every `m=0,\dots,J` (all terms aligned and saturated). If `δ_m=s_mε_mS_m^4` with `0≤s_m≤1` and some `s_m<1`, then `ρ_0/S_0^4=(1/16)Σs_mε_m<1/16`. (For general `H`, equality in `|ρ_0|≤H/16` requires sign alignment and saturation of all terms.)
3. **Minimal horizon length.** If `max_mε_m≤δ_max` and `Σ_mε_m=1`, then `J+1≥1/δ_max`; i.e. a defect ratio ceiling `δ_max` requires horizon `J≥⌈1/δ_max⌉-1`. The prior profile `J_K=K+1`, `ε=1/(K+2)` is exactly the minimal-length uniform extremizer.

**Proof.** Substitution gives `16ρ_j-ρ_{j+1}=S_j^4[Σ_{m=0}^{J-j}ε_{j+m}-Σ_{m=0}^{J-j-1}ε_{j+1+m}]/16·16=ε_jS_j^4=δ_j`, and at `j=J`, `16ρ_J=ε_JS_J^4`. The anchor formula is `ρ_0=Σ_{m=0}^{J}16^{-(m+1)}δ_m=(S_0^4/16)Σ_{m=0}^Jε_m`; equality in the triangle inequality requires all summands same sign and modulus equal to the envelope, i.e. `s_m=1`. The horizon bound is `1=Σε_m≤(J+1)δ_max`. ∎

## 5. Theorem 4 - endpoint coexistence: monotone defect bound, `C_D^*` scope, and `E` separation (`PROVED`, abstract)

> **Theorem 4 (monotone defect bound and sharpness).** Let a positive canonical tower be monotone (`ρ_{N,K}(S)≥0` for all `N>K,S`). If `(R_4)` holds with constant `C_4`, then `(R_4^D)` holds with constant `16C_4`. The constant `16` is sharp: the anchor-bump/coexistence tower `S_k=3^k`, `x_k=3^{-4k}`, `u_k(S_k)=S_k^4x_k`, `u_k=0` otherwise (equivalently the `C=1`, `γ=4`, `p_*=4` member of Theorem 1 up to orbit profile) has `C_4=1` and `C_D=16` exactly.

**Proof.** `(D_N-D_K)(S)=Tρ(S)=16ρ(S)-ρ(2S)≤16ρ(S)` because `ρ≥0`. Divide by `S^4x_K` and take the supremum: `|D_N-D_K|(S)≤16C_4S^4x_K`. Sharpness: for the anchor-bump tower, `u_k` is supported at the odd anchor `S_k` (`2S_k` is even and never an anchor), so `T u_k(S_k)=16S_k^4x_k`, `T u_k=0` elsewhere; hence `C_D=16` while `C_4=1`. ∎

**Two-state scope.** The two-state family `Z_r(S)=e^{(F_0+x_r)S^4}2\cosh(x_rS^4)` (true pressure `F_0+2x_r`) has `G_r(S)=\log(1+e^{-2x_rS^4})`, `ρ≥0`, `(R_4)` sharp `C_4=1`, and sharp `(R_4^D)` constant `C_D^*=11.324910344148…<16` (certified bracket `11.3249<C_D^*<11.3250`). Thus `C_D^*` is sharp over two-state towers but strictly suboptimal over all monotone positive towers; the universal sharp monotone constant is `16C_4`.

> **Theorem 4b (`E` separation).** (i) For any tower supported on the disjoint orbits `O_k={2^j3^k:j∈Z,k≥1}` (including every tower in Theorems 1-2), neither `1` nor `2` belongs to `∪_kO_k` (their `3`-adic valuation is `0`), so `G_N(1)=G_N(2)=0` for every `N` and `D_N(1)=0` for every `N`. Hence `E` holds at `ℓ_0=1` with `K_0=1`, regardless of failure of every `(R_p)`, `p<4`, and of `(L_b)` for all `b>0`. (ii) For the two-state endpoint coexistence tower, for every fixed `S>0`, `G_r(S)=\log(1+e^{-2x_rS^4})→\log 2` as `r→∞`, so `D_r(S)=16G_r(S)-G_r(2S)→15\log2=10.3972…>2/137`; thus `E` fails at every fixed box. Consequently `(R_4)` plus `(R_4^D)` (even with sharp constants) neither implies `E` nor implies failure of `E`; `E` is insensitive to disjoint-support endpoint towers and is violated by global two-phase coexistence.

**Proof.** (i) `2^j3^k=1` or `2` has no solution with `k≥1,j∈Z` since the left side has `3`-adic valuation `k≥1`; hence `G_N=0` at `1,2`; `D_N(1)=16·0-0=0≤2/137`. (ii) `x_r↓0`; continuity of `t↦g(t)` at `0` gives `g(x_rS^4)→\log2`; `D_r(S)→16\log2-\log2=15\log2`; rational bound `\log2>0.69` gives `15\log2>10.35>2/137`. ∎

## 6. Actual 4D SU(2) Wilson analogs: `OPEN`; minimal missing lemma

Nothing above is a statement about the actual 4D SU(2) Wilson measure. All actual-Wilson targets remain `OPEN`:
- `(R_p)` for any `p<4`, absolute-log defect `(L_b^D)` for any `b>1`, `(R_0)`, `(UPT)`, `(CB0)/(CB1)`, seed `E`, and the mass gap.
The towers of Theorems 1-4 are abstract positive-partition families; they refute universal implications (`(R_4)`/`(R_4^D)` ⇒ subquartic/log bound, `(R_4)` ⇒ `E`, two-state `C_D^*` sharpness over all positive towers, pointwise quartic saving ⇒ subquartic saving) but are not Wilson counterexamples.

**Minimal missing actual-Wilson lemma (terminal response).** To close the defect/E route for actual Wilson one needs one of:
1. `(TR_{4,b}^D)` for some `b>1`: a `K`-uniform terminal response `|D_{K,W}(S)-D_K(S)|≤C_T\|W\|_*S^4/[\log_2(2S)]^b` for all `K`, `W` in the Smith Step-2 ball, and all tori `S`; together with `\|W_{N,K}\|_*≤A_0L^{-γK}` this gives `(L_b^D)` with constant `A_0C_T`, hence `(R_p)` for all `p<4` and `E` by the two-sided cutoff; or
2. `(UPT)` (uniform all-torus Kotecký-Preiss representation of `A_K^W` and `A_K^W+W_{N,K}`) or the adjacent-step pair `(REF)+(AR_0)` / two-box `(TRS_2)` plus an independent reference bound `|D_{K_0}(\ell_0)|`; or
3. a genuinely Wilson-specific exclusion of endpoint coexistence at the tuned coupling.

Smith Prop. 4.32(b)/(d)'s displayed constant is volume-exponential (`≥C(A_0+2)(1+16S^4)e^{32E_*S^4}`), hence cannot yield `(TR_{4,b}^D)` or any `(R_p)` on growing boxes; the calibrated integer lower bound `32·81^K-K>2500` for every `K≥1` verifies the barrier arithmetic. No actual-Wilson estimate supplying (1)-(3) exists in the audited corpus. Actual-Wilson `E`, `(R_0)`, mass gap remain **`OPEN`**.

## 7. Certified checks and reproducibility

`checks.py` (pure Python 3 stdlib; `fractions.Fraction` for all exact identities; `decimal.Decimal` at 70 digits only for the inherited two-state maximum bracket) is deterministic and reads no files:
- **S0:** rational log bounds `\log2>69/100` via even alternating partial sum, `15\log2>2/137`; `\log_23\in(3/2,8/5)` by `3^2>2^3`, `3^5<2^8`.
- **S1:** exact tower identities for `p_*=0,1,2,3,4`, `γ∈{1,4}`, `C∈{1/64,1/16,1,2}`, `K=1..6`: `Tu=16A` at anchor and `0` on tail; normalized profile; all `(R_p)/(R_p^D)` ratios for `0≤p≤4`; sharp endpoint constants `C`, `16C`; global pair bounds; strict decrease of absolute residual/defect/envelope ratios; log-ratio growth at `p_*=4`; `p_*=0` endpoint attainment.
- **S2:** horizon identities and extremizers for `J=1..6`; non-uniform `ε` summing to `1`; max ratio `1/16`; strict saturation reduces anchor ratio; minimal horizon length inequality.
- **S3:** anchor-bump monotone tower `C_4=1`, `C_D=16` exact; Decimal bisection checks `y_*∈(0.300818152,0.300818153)`, `C_D^*∈(11.3249,11.3250)`, `C_D^*<16`.
- **S4:** disjoint-orbit support avoids `1,2`; two-state `D≥15\log2-32·2^{-20}>2/137` (exact rational lower bound) and Decimal value `>10`.
- **S5:** scope arithmetic `15·(2/2055)=2/137`; Smith barrier lower bound `32·81^K-K>2500` and monotone for `K=1..10`.

Run from the report directory:
```sh
python3 checks.py > checks.log
tail -1 checks.log   # SUMMARY: PASS=32132 FAIL=0
```
The exact checks certify finite-rational algebraic identities and rational bracketing; the real-exponent theorem follows from the identical displayed inequalities for real `p_*` and `p`. No external source was used or copied; all inputs are inherited internal reports and exact algebra.

## 8. Ledger status change

| Item | Before | After |
|---|---|---|
| Positive canonical towers / endpoint realization | coexistence tower `C_4=1,C_D=16` special case; corrected existence formula; `p_*=0` only non-attained tower | **`PROVED`**: two-parameter family realising every `p_*∈[0,4]` and every sharp endpoint constant `C>0`, with exact constants `C`, `16C`; `p_*=0` attained |
| Tower non-uniformity | prior tower had residual ratio `1/16`, defect ratio `→0` | **`PROVED` / `COUNTEREXAMPLE`**: arbitrarily small `C_4`, horizon envelope `H→0`, absolute residual and defect ratios →0 still fail all `p<p_*`; at `p_*=4` all `p<4` and all log `b>0` |
| Horizon extremizers | uniform profile `1/(J+1)` | **`PROVED`**: full-simplex non-uniqueness, saturation rigidity, minimal horizon length `J≥⌈1/δ_max⌉-1` |
| Endpoint coexistence / two-state `C_D^*` | `C_D^*=11.3249…` sharp over two-state towers; `E` fails for two-state | **`PROVED`**: monotone positive towers obey sharp `C_D≤16C_4` (`C_D^*<16`); disjoint-orbit towers satisfy `E` at `ℓ_0=1`; endpoint bounds do not determine `E` |
| Actual 4D SU(2) Wilson analogs | `OPEN` | **`OPEN`**; minimal missing terminal response `(TR_{4,b}^D)`/`(UPT)` isolated |

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
