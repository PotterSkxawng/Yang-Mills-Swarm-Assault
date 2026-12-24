# Uniform Polymer-Tail Bridge Audit: Diagonal `(UPT) => E`, Corrected Finite-Size Coefficient, and Independence of `(UPT) => (R_0)`

**Label policy:** `PROVED`, `PROVED-CONDITIONAL`, `COUNTEREXAMPLE`, `OPEN`. All positive claims are exact polymer-cluster/operator algebra or conditional implications on the explicitly named `(UPT)` hypothesis. Actual four-dimensional `SU(2)` Wilson lattice gauge theory inputs - `(R_p)` for `p<4`, logarithmic defect bounds, `(UPT)`, `(CB0)/(CB1)`, the fixed-box seed `E`, and the mass gap - remain **`OPEN`**. No Clay or top-tier/a breakthrough claim is made.

## 0. Summary

1. **Corrected finite-size coefficient (`PROVED` arithmetic).** For a fixed physical box `ℓ_0` and cutoff `N`, put `M_N = ℓ_0 L^N`. From the KP Cluster Lemma bounds `|G_M| ≤ K(a,θ) M^4 e^{-aM/4}` and `|G_{2M}| ≤ K(a,θ)(2M)^4 e^{-a(2M)/4}` one gets
   \[
   |D_N(h;\ell_0)|\le K(a,\theta)M_N^4e^{-aM_N/4}\bigl[16+16e^{-aM_N/4}\bigr]\le 32K(a,\theta)M_N^4e^{-aM_N/4}.
   \tag{0.1}
   \]
   The earlier displayed coefficient `17 K(a,θ) M_0^4 e^{-aM_0/4}` is not uniform: `16(1+e^{-aM/4})≤17` holds only when `M≥16\ln 2/a`. The correct uniform coefficient is `32` (or the sharper `16(1+e^{-aM/4})`); convergence of `D_N` to zero and existence of a threshold `K_0` are unchanged.
2. **Exact response supremum (`PROVED`).** For the activity-response constant `C_resp(a,θ)=K(a,θ)\sup_{M≥2}M^4e^{-aM/4}`,
   \[
   \sup_{M\ge2}M^4e^{-aM/4}=
   \begin{cases}
   (16/a)^4e^{-4},&0<a\le8,\\
   16e^{-a/2},&a\ge8.
   \end{cases}
   \tag{0.2}
   \]
   The max-form bound `\max(16e^{-a/2},(16/a)^4e^{-4})` is valid but loose for `a>8`.
3. **Oracle split of the repaired bridge (`PROVED-CONDITIONAL` on `(UPT)`).** In the activity form `(UPT_act)` of the uniform all-torus polymer-tail hypothesis, the two consequences separate into independent clauses:
   - **`(UPT_act) => (RR_diag) => E`**: the direct seed uses only reference KP admission on the two diagonal tori `M_N=ℓ_0L^N` and `2M_N` for all large `N`. It uses no perturbed activity `W_{N,K}`, no off-diagonal pair `K<N`, and no response bound or `(R_0)` transfer. An explicit valid threshold is
     \[
     K_0=\max\!\Bigl(N_0,\ \Bigl\lceil\frac1{\ln L}\ln\frac{4x_{\mathrm{safe}}}{a\ell_0}\Bigr\rceil\Bigr),\qquad
     x_{\mathrm{safe}}=\max\!\Bigl(8,\ 2\ln\frac{137\cdot2^{24}K(a,\theta)}{54a^4}\Bigr),
     \tag{0.3}
     \]
     using the exact rational bound `e^4>54`.
   - **`(UPT_act) => (RESP) => (R_0) <=> (R_0^D) => transfer`**: the marked wrapped-cluster response bound gives `|G_{K,W_{N,K}}(S)-G_K(S)|≤C_0L^{-γK}` uniformly in `N≥K,S`, with `C_0=C_resp C_act A_0`. This gives `(R_0)`, then `(R_0^D)` with exact constant `17`; canonical inversion gives `(R_0)` with `1/15` and round-trip `17/15`; p=0 transfer at `S_K=L^{(s-1)K}` has no upper restriction on `s`. This clause alone supplies no seed.
   Thus the repaired diagram is a fork, not the literal chain `(UPT) => (R_0) => E`; the arrow `(R_0) => E` is false.
4. **Sharp independence obstructions (`COUNTEREXAMPLE` in the abstract positive-partition class).**
   - `log Z_r(S)=1/15` for all `r,S` gives zero residual and zero response (`(R_0)` with `C_0=0`) but `D_r=1>2/137`: response/`(R_0)` never supplies `E`.
   - On disjoint sides `S_k=3^k`, `log I_N(3^k)=\frac1{16}\mathbf 1_{N\ge k+1}` gives `D_N(1)=0` all `N` (`E` holds at `ℓ_0=1`) but defect `1` at `S_k` for `K=k,N=k+1`: `(R_0)` fails for every finite `C_0` once `3^k>17C_0`.
   - The sparse-tail profile `log Z_N(S)=1` for all `S` when `N=2^j` and `0` otherwise has `D_N(S)=15` on `N=2^j` and `0` on `N=3\cdot2^j`; `E` fails for every `ℓ_0,K_0` despite an unbounded zero-defect subsequence. Hence the all-large-`N` quantifier is indispensable.

## 1. Setting and inherited identities

Let `L≥2`, `a>0`, `0≤υ<a`, `γ=a-υ>0`. For periodic four-torus partition functions `Z_N(S)>0` at cutoff `N` and physical side `S`, let `F_N=lim_{S→∞}S^{-4}\log Z_N(S)` exist, `G_N(S)=\log Z_N(S)-F_NS^4=o(S^4)`, `ρ_{N,K}=G_N-G_K`, and `D_N(S)=16\log Z_N(S)-\log Z_N(2S)`. Then
\[
D_N(S)-D_K(S)=16\rho_{N,K}(S)-\rho_{N,K}(2S),\qquad D_N(S)=16G_N(S)-G_N(2S).
\tag{1.1}
\]
For translation-invariant compatible polymer activities on `Λ_M` with `‖w‖_a=sup_x∑_{P∋x}|w(P)|e^{a|P|}≤θ≤a/2`, the Kotecký-Preiss cluster expansion gives a finite `K(a,θ)` with
\[
|G_M(w)|\le K(a,\theta)M^4e^{-aM/4}\qquad(M\ge2).
\tag{1.2}
\]
At fixed `ℓ_0` and cutoff `N`, set `M_N=ℓ_0L^N`; the reference action `A_N^W` on the physical boxes `ℓ_0,2ℓ_0` corresponds to activities `u_N,v_N` on `Λ_{M_N},Λ_{2M_N}`, so
\[
D_N(h;\ell_0)=16G_{M_N}(u_N)-G_{2M_N}(v_N).
\tag{1.3}
\]

## 2. Corrected bound and response constant

**Theorem A (`PROVED`).** If `‖u_N‖_a,‖v_N‖_a≤θ≤a/2`, then (1.2)-(1.3) give
\[
|D_N(h;\ell_0)|
\le16K M_N^4e^{-aM_N/4}+K(2M_N)^4e^{-a(2M_N)/4}
=K(a,\theta)M_N^4e^{-aM_N/4}\bigl[16+16e^{-aM_N/4}\bigr]
\le32K(a,\theta)M_N^4e^{-aM_N/4}.
\]
The coefficient `16(1+e^{-aM/4})` lies in `(16,32)` for finite `M>0` and is the sharp worst case over pairs satisfying the two individual bounds with opposite signs (not claimed attained simultaneously by one polymer gas). It is `≤17` iff `e^{-aM/4}≤1/16` iff `M≥16\ln2/a`. Hence `17` cannot replace `32` uniformly in the direct finite-size bound; the separate `(R_0)⇒(R_0^D)` constant `17` (from `16|ρ(S)|+|ρ(2S)|` at p=0) remains exact.

**Theorem B (`PROVED`, independent marked-cluster proof).** Let `w_0,w_1` be translation-invariant activities with `w_t=(1-t)w_0+tw_1`, `‖w_t‖_a≤θ≤a/2`, and `‖w_1-w_0‖_a≤η`. Differentiating the absolutely convergent cluster expansion of `G_M(w_t)` in `t` marks one polymer by `δw`, and the KP rooted bound with the wrapping factor `e^{-aM/4}` gives
\[
\Bigl|\frac{d}{dt}G_M(w_t)\Bigr|\le K(a,\theta)\eta\,M^4e^{-aM/4},
\quad\text{hence}\quad
|G_M(w_1)-G_M(w_0)|\le C_{\mathrm{resp}}(a,\theta)\eta.
\tag{2.1}
\]
Since `f(M)=M^4e^{-aM/4}` satisfies `f'(M)=M^3e^{-aM/4}(4-aM/4)`, its supremum on `M≥2` is `(16/a)^4e^{-4}` for `a≤8` (interior maximum at `M=16/a≥2`) and `16e^{-a/2}` for `a≥8` (decreasing on `M≥2`, maximum at `M=2`), proving (0.2).

## 3. Oracle-split theorem and explicit cutoff

Define:
- **`(UPT_act)`:** there exist `a>0`, `0<θ≤a/2`, `C_act`, `A_0>0`, `L≥2`, `γ>0`, and for all `K`, `N≥K`, coarse torus sides `M=SL^K`, translation-invariant activities `w^0,w^1` representing `A_K^W` and `A_K^W+W_{N,K}` with `‖w^0‖_a,‖w^1‖_a≤θ` and `‖w^1-w^0‖_a≤C_act x_K`, `x_K≤A_0L^{-γK}`.
- **`(RR_diag)`:** there exist `ℓ_0,N_0,a>0,0<θ≤a/2` and for every `N≥N_0` reference activities `u_N,v_N` on `Λ_{ℓ_0L^N},Λ_{2ℓ_0L^N}` with `‖u_N‖_a,‖v_N‖_a≤θ`. No perturbed or off-diagonal activities are required.
- **`(RESP)`:** `sup_{N≥K,S}|G_{K,W_{N,K}}(S)-G_K(S)|≤C_0L^{-γK}` with `C_0` independent of `K,N,S`.

**Theorem C (`PROVED-CONDITIONAL` on `(UPT_act)`; implications themselves `PROVED`).**
1. `(UPT_act)⇒(RR_diag)`. By Theorem A, `|D_N(h;\ell_0)|≤32K(a,θ)(4/a)^4x_N^4e^{-x_N}` with `x_N=aM_N/4`. For `x≥8`, `x^4e^{-x}=(x^4e^{-x/2})e^{-x/2}≤8^4e^{-4}e^{-x/2}`; using the exact bound `e^4>54` (Taylor: `∑_{k=0}^9 4^k/k!>54`),
   \[
   32K(a,\theta)\Bigl(\frac4a\Bigr)^4x^4e^{-x}
   \le\frac{2^{25}K(a,\theta)}{a^4}e^{-4}e^{-x/2}
   \le\frac2{137}
   \]
   whenever `x≥x_safe` from (0.3). Thus `K_0` in (0.3) gives `|D_N(h;\ell_0)|≤2/137` for every `N≥K_0`: `E` holds using reference admission alone.
2. `(UPT_act)⇒(RESP)` by Theorem B with `C_0=C_resp C_act A_0`. `(RESP)` gives `(R_0)` with `C_0`; hence `(R_0^D)` with `17C_0`; canonical inversion gives `(R_0)` with `1/15`; the round trip is `17/15`; at `S_K=L^{(s-1)K}` all real `s` satisfy `|D_N(S_K)-D_K(S_K)|≤17C_0L^{-γK}`. Without an independent reference seed, this clause gives no `E`.
3. Therefore `(UPT_act)` implies the fork
   \[
   (UPT_{\mathrm{act}})\Longrightarrow
   \begin{cases}(RR_{\mathrm{diag}})\Longrightarrow E,\\
   (RESP)\Longrightarrow(R_0)\iff(R_0^D)\Longrightarrow\text{transfer + independent seed}.
   \end{cases}
   \tag{3.1}
   \]
   `(RR_diag)` is strictly weaker than `(UPT_act)` in quantifiers; the direct `E` route does not pass through `(R_0)`.

## 4. Independence and sharpness

All profiles have `Z_r(S)>0`, `F_r=0`, `G_r=o(S^4)`.

1. **`(RESP)`/`(R_0)` does not imply `E`.** `log Z_r(S)=1/15` for all `r,S`: `ρ=0`, response zero, `(R_0)` with `C_0=0`, but `D_r=16/15-1/15=1>2/137` at every `S`, so `E` fails every `ℓ_0`.
2. **`E`/`(RR_diag)` does not imply `(RESP)`/`(R_0)`.** With `L=3,γ=1`, set `log I_N(3^k)=1/16` if `N≥k+1` and `0` otherwise (and zero on all other sides, including `1,2,2\cdot3^k`); let `log Z_N=\log I_N`, `F_N=0`. For fixed `N` support is finite, so `G_N=o(S^4)`. `D_N(1)=0` for all `N`: `E` holds at `ℓ_0=1`. At `S=3^k`, `K=k,N=k+1`: defect difference `=16(1/16)=1`; `(R_0)` fails for every finite `C_0` once `3^k>17C_0`.
3. **Subsequence decay is insufficient.** `log Z_N(S)=1` for all `S` if `N=2^j`, `0` otherwise. Then `D_N(S)=15` for `N=2^j` and every `S`, and `D_N(S)=0` along `N=3\cdot2^j`. For every `K_0,ℓ_0`, some `N=2^j≥K_0` has `|D_N(ℓ_0)|=15>2/137`; so `E` fails despite the unbounded zero-defect subsequence.

## 5. Reproduction

The deterministic pure-stdlib check script (no file reads; `fractions` plus 80-digit `decimal`) prints `SUMMARY: PASS=108 FAIL=0` and checks: exact Fraction algebra for `16+16t≤17 ⇔ t≤1/16`, `<32` for `t<1`, witness `16+16e^{-1/2}=25.704…∈(17,32)`, threshold `8\ln2∈(5.5,5.6)` with `a=2,M=5→17.313>17` and `M=6→16.797<17`, Taylor `54<e^4<55`; exact response supremum pieces on `M=2..100`; safe-cutoff sample `K=1,a=2,x_safe≈29.59`, `M=64` bound `6.79×10^{-6}<2/137`; all three counterexample profiles; inherited exact constants `16+2^p`, `1/(16-2^p)`, `17/15`, `2/137-17/4097>0`, `2/8192-1/4097=1/16781312`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
