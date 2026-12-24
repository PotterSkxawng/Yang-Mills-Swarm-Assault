# earlier report - High-Risk Wildcard: finite-block-factor plateau towers and unbounded-block-factor rigidity for the dilation defect

**Slot:** earlier report (High-Risk Wildcard H1, Campaign C15) · **Date:** 2026-12-24

## Integrator card

- **Exact claims / labels:**
  1. **Finite-block-factor plateau tower** (`PROVED` exact algebra / `COUNTEREXAMPLE` in the abstract positive-partition class): for every finite set `Q⊂{2,3,4,...}` of integer block factors, every `L≥2`, `γ>0`, `c>0`, there is a positive canonical partition family `Z_r(S)>0` with pressure `F_r=0` and canonical `G_r=log Z_r` on an integer side class closed under `S↦qS (q∈Q)` such that for every `q∈Q`, `N≥K≥1`, `S`:
     `|D_N^{(q)}(S)−D_K^{(q)}(S)| ≤ L^{−γK} S^4`, i.e. simultaneous `p=4` defect saving with rate `x_K=L^{−γK}` and constant `1`,
     while at the anchors `R_K=b^K` (`b` a prime not dividing any `q∈Q`), `ρ_{N,K}(R_K)=c R_K^4` exactly for all `N>K`.
     Hence this single positive tower simultaneously satisfies the `p=4` defect bound for **every** block factor in `Q` and still violates residual `(R_4)` with rate `x_K`, every `(R_p)` for `p<4`, and every absolute-log residual bound.
  2. **Unbounded-block-factor rigidity** (`PROVED`): if `Q` is unbounded, `𝒮` is closed under multiplication by every `q∈Q`, and a canonical residual `ρ` (meaning `ρ(S)/S^4→0` as `S→∞` in `𝒮`) satisfies `|q^4ρ(S)−ρ(qS)|≤ε S^4` for all `S∈𝒮`, `q∈Q` with `ε` independent of `q`, then `ρ≡0`. Quantitatively, for every nonzero canonical `ρ` and every `S` with `ρ(S)≠0`, the dimensionless defect ratio `q^{−4}|q^4ρ(S)−ρ(qS)|/S^4` tends to `|ρ(S)|/S^4` as `q→∞`; it cannot be uniformly bounded over unbounded `Q`.
  3. **Seed-tower scope check** (`PROVED` exact): the earlier report Prop. 2 positive tower (and the single-block-factor earlier report/327 towers) is specific to one block factor: at `S=3^K` its block-factor-3 defect ratio is exactly `81/16`, not tending to `0`. The new plateau construction repairs this for any finite set `Q`.
- **Scope:** every positive statement is exact algebra/operator theory on weighted sequences and exact positive partition functions in the **abstract positive-partition class**; these are not local 4D gauge measures and are not counterexamples to actual SU(2) Wilson. Actual 4D SU(2) Wilson `(R_p)` (`p<4`), log-defect `b>1`, `(R_0)`, `(UPT)`, `(CB0)/(CB1)`, `(UCA)`, `E`, and mass gap remain **`OPEN`**. No breakthrough claim is made.
- **Constants:** default `c=1/16` (any `c>0` allowed); for `Q={2,3}`: `P={2,3}`, `Ω(q)=v_2(q)+v_3(q)`, `d_Q=max_q q^4Ω(q)=81`, `J_k=⌈c d_Q L^{γk}⌉`; at `L=2, γ=1, c=1/16`: `J_k=(11,21,41,81,…)`; defect ratio bound `≤2^{−k}`; anchor residual ratio `1/16`; seed block-3 ratio `81/16`; rigidity tail `Σ_{i≥N}q_i^{−4}`.
- **One-line public summary:** A positive canonical partition tower can satisfy simultaneous critical `p=4` dilation-defect saving for every block factor in any finite set while keeping a non-vanishing residual ratio at growing anchors; requiring a uniform defect bound over an unbounded set of block factors forces every canonical residual to vanish.
- **Opening exploited:** earlier report Prop. 2 / earlier report §2.3 / earlier report §1.4 positive towers, which establish `p=4` tower non-uniformity only for a single chosen block factor. The unoccupied opening is simultaneous compatibility with multiple block factors `T_q`, which any family of exact RG blockings with several block choices would have to satisfy.
- **Ledger item moved:** **C15-L7** `OPEN → PROVED/COUNTEREXAMPLE abstract positive class` (explicit new positive-partition counterexample class with simultaneous finite-`Q` defect saving, plus the unbounded-`Q` rigidity theorem); **C15-L4** strengthened (tower non-uniformity is stable under any finite set of block factors; actual-Wilson analog remains `OPEN`); **C15-L3** dichotomy note (single-block-factor envelope `H(ε)` has no finite-`Q` analogue: rigidity appears only at unbounded `Q`).

---

## 1. Setting, dilation-defect operators, and canonical residuals

Let `Q⊂{2,3,4,...}` be a nonempty set of integer block factors. Let `𝒮⊂(0,∞)` be a side class closed under multiplication by every `q∈Q` (i.e. `S∈𝒮⇒qS∈𝒮`). For each cutoff depth `r≥1` let `Z_r(S)>0` on `𝒮` and assume the pressure `F_r:=lim_{S→∞} S^{−4}log Z_r(S)` exists; put
`G_r(S):=log Z_r(S)−F_r S^4=o(S^4)` (canonical class) and `ρ_{N,K}:=G_N−G_K`.
For a block factor `q∈Q` define the dilation defect and the operator
`D_r^{(q)}(S):=q^4 log Z_r(S)−log Z_r(qS)`, `(T_q f)(S):=q^4 f(S)−f(qS)`.
Because `q^4 F_r S^4−F_r(qS)^4=0`, the pressure cancels and the exact identities are
`D_r^{(q)}=T_qG_r`, `D_N^{(q)}−D_K^{(q)}=T_qρ_{N,K}` on `𝒮`.
On a single orbit `{q^jS_0}`, `T_q` is the familiar one-block-factor dilation-defect operator; for `q=2` and `Q={2}` all inherited report-report results apply.

The inherited residual/defect bounds are, for `L≥2, γ>0, x_K=L^{−γK}`:
`(R_p): |ρ_{N,K}(S)|≤C_p S^p L^{−γK}` (`0≤p≤4`), `(R_p^D): |D_N^{(q)}(S)−D_K^{(q)}(S)|≤C_p^D S^p L^{−γK}` for the relevant block factor(s), and absolute-log bounds `|ρ_{N,K}(S)|≤C S^4 [log_2(2S)]^{−b}L^{−γK}`. In this report the multi-block-factor defect bound is written `(R_p^{D,Q})`: the same inequality for every `q∈Q` with a single constant `C_p^D`.

## 2. Why the seed positive towers are single-block-factor objects (`PROVED` check)

earlier report Prop. 2 sets `J_K:=K+1`, `S_K:=3^K`, `S_{K,j}:=2^j3^K`, and
`ρ_{K,j}:=S_{K,j}^4 (J_K−j+1)/(16(J_K+1))` for `0≤j≤J_K` (zero otherwise), with `G_N:=Σ_{k<N}ρ_k` on disjoint rays `O_k={2^j3^k}`. It satisfies `(T_2ρ_K)=S^4/(J_K+1)` with defect ratio `1/(K+2)→0` and residual ratio `1/16` at `S_K`.

**Proposition 2.1 (seed tower fails block factor 3).** For the single-step canonical residual `ρ_{K+1,K}=ρ_K` and `S=3^K`:
`ρ_K(S)=S^4/16`, `ρ_K(3S)=ρ_K(3^{K+1})=0` (the point `3^{K+1}` lies on the disjoint ray `O_{K+1}`, not `O_K`), hence
`|(T_3ρ_K)(S)|/S^4 = 81·(1/16) = 81/16` for every `K`.
Thus the seed tower has no block-factor-3 defect saving at all: `|D_{K+1}^{(3)}(S)−D_K^{(3)}(S)|/S^4=81/16`, independently of `K`. The same phenomenon occurs for any other block factor not preserving the chosen rays. The tower is a property of the single dyadic operator `T_2`, not of multi-block-factor RG compatibility. (`checks.py` S1, K=1..4.)

This motivates the two theorems below.

## 3. Theorem 1 - finite-block-factor plateau tower (`PROVED` algebra / `COUNTEREXAMPLE` abstract positive-partition class)

> **Theorem 1.** Let `∅≠Q⊂{2,3,4,…}` be finite. Let `P` be the set of primes dividing some `q∈Q`, let `b` be a prime with `b∉P`, and let `L≥2, γ>0, c>0`. For `q∈Q` set `Ω_Q(q):=Σ_{p∈P}v_p(q)=Ω(q)` (total number of prime factors with multiplicity) and
> `d_Q := max_{q∈Q} q^4 Ω(q) <∞`, `J_k := ⌈c d_Q L^{γk}⌉` (`k≥1`).
> On the side class `𝒮 := {b^k ∏_{p∈P} p^{a_p} : k≥1, a_p∈ℕ_0}` (closed under `S↦qS` for every `q∈Q`), define for `S=b^k m(A)`, `A=(a_p)_{p∈P}∈ℕ_0^{|P|}`,
> `h_k(A):=c ∏_{p∈P} max(0, 1−a_p/J_k)`, `G_k(S):=S^4 h_k(A)`, and `G_k(S):=0` if `S∉𝒮`.
> For `r≥1` set `log Z_r(S):=Σ_{k=1}^{r−1} G_k(S)`, `F_r:=0`, `Z_r(S):=exp(log Z_r(S))`.
> Then:
> 1. Each `Z_r(S)>0`; `G_r:=log Z_r=Σ_{k<r}G_k` has finite support in `𝒮` (hence `G_r=o(S^4)` and `F_r=lim S^{−4}log Z_r=0`); `G_k` has pairwise disjoint supports in `k` (unique extraction of the `b`-adic valuation).
> 2. For every `q∈Q`, every `k≥1` and every `S=b^k m(A)`:
>    `|(T_q G_k)(S)| ≤ q^4 c Ω(q) J_k^{−1} S^4 ≤ c d_Q J_k^{−1} S^4 ≤ L^{−γk} S^4`. (For `S∉𝒮` both sides are zero.)
> 3. Consequently, for all `N≥K≥1`, all `S∈𝒮`, and **every** `q∈Q` simultaneously:
>    `|D_N^{(q)}(S)−D_K^{(q)}(S)| = |(T_qρ_{N,K})(S)| ≤ L^{−γK} S^4`. Thus `(R_4^{D,Q})` holds with exact constant `1` and rate `x_K=L^{−γK}`, and the canonical residual increments have defect ratio `L^{−γk}→0` uniformly in `S` and in `q∈Q`.
> 4. At the anchor `R_K:=b^K` (`A=0`): `ρ_{N,K}(R_K)/R_K^4 = h_K(0, …, 0)=c` for every `N>K` (because `G_k(R_K)=0` for `k≠K`). Therefore the residual fails `(R_4)` with rate `x_K=L^{−γK}` (its ratio to `C R_K^4 x_K` is `c x_K^{−1}/C→∞`), fails every `(R_p)` (`p<4`) since `ρ_{N,K}(R_K)/R_K^p = c b^{K(4−p)}→∞`, and fails every absolute-log bound `C S^4 [log_2(2S)]^{−b'}L^{−γK}` (ratio `~ c L^{γK}[log_2(2b^K)]^{−b'}→∞`).
> 5. The constant `c>0` is arbitrary; `J_k` is chosen `⌈c d_Q L^{γk}⌉`. No finite set `Q` of block factors removes `p=4` tower non-uniformity.

### Proof

(1) Positivity is immediate from the exponential. For fixed `r`, the sum over `1≤k<r` has support in the finite union of boxes `{b^k∏p^{a_p}: 0≤a_p<J_k for all p}` (finitely many `k`, each `h_k(A)=0` if any `a_p≥J_k`, because the corresponding factor is `0`); hence `G_r(S)=0` for all sufficiently large `S∈𝒮`, so `G_r=o(S^4)` and `F_r=lim S^{−4}log Z_r(S)=0`. Disjointness of supports: if `b^k m(A)=b^{k'}m(A')` with `m(A),m(A')` composed only of primes in `P` and `b∉P`, unique factorization gives `k=k'` and `A=A'`.

(2) Fix `q∈Q` with exponent vector `e_p=v_p(q)` and `Σ_pe_p=Ω(q)`. Multiplying `S` by `q` sends `A` to `A+e`. Write `r_p(a):=max(0,1−a/J_k)`. For `e≥0`:
if `a≥J_k`, `r_p(a)=r_p(a+e)=0`; if `a<J_k≤a+e`, `|r_p(a)−r_p(a+e)|=1−a/J_k≤e/J_k`; if `a+e<J_k`, the difference is `e/J_k`. Hence always `|r_p(a)−r_p(a+e)|≤e/J_k`.
Since `0≤r_p≤1`, inserting intermediate vectors between `A` and `A+e` one coordinate at a time gives
`|∏_p r_p(a_p)−∏_p r_p(a_p+e_p)| ≤ Σ_p |r_p(a_p)−r_p(a_p+e_p)| ≤ Σ_p e_p/J_k = Ω(q)/J_k`.
Multiplying by `c` and using `G_k(S)=S^4h_k(A)`, `G_k(qS)=(qS)^4h_k(A+e)=q^4S^4h_k(A+e)`, we get
`(T_qG_k)(S)=q^4S^4[h_k(A)−h_k(A+e)]`, so `|(T_qG_k)(S)|/S^4 = q^4|h_k(A)−h_k(A+e)| ≤ q^4 c Ω(q)/J_k ≤ c d_Q/J_k ≤ L^{−γk}` (last by `J_k≥c d_Q L^{γk}`). If `S∉𝒮`, then `qS∉𝒮` (since `q` has only primes in `P`), both terms vanish.

(3) Since `G_N−G_K=Σ_{k=K}^{N−1}G_k` and the sectors `k` are disjoint, at any fixed `S∈𝒮` at most one summand is nonzero. If `S` lies in sector `k∈[K,N−1]`, then `|T_qρ_{N,K}(S)|/S^4 ≤ L^{−γk}≤L^{−γK}`; if `S` lies in another sector or `k∉[K,N−1]`, the difference is zero (both `T_qG_k(S)` and `T_qG_k(qS)` vanish unless `S` lies in sector `k`). This proves (3); note the same constant `1` works for all `q∈Q`.

(4) At `S=R_K=b^K`, `A=0`; `h_K(0)=c`; for `k≠K`, `G_k(R_K)=0` (its sector is `k`). Thus `ρ_{N,K}(R_K)=G_K(R_K)=c R_K^4` for all `N>K`. The listed failures follow from `R_K=b^K→∞` and `x_K=L^{−γK}→0`: `ρ_{N,K}(R_K)/(R_K^4 x_K)=c/x_K→∞`; `ρ_{N,K}(R_K)/R_K^p=c b^{K(4−p)}→∞` for `p<4`; and `ρ_{N,K}(R_K)/(R_K^4[\log_2(2R_K)]^{−b'}x_K)=c L^{γK}[\log_2(2b^K)]^{b'}→∞` (exponential in `K` beats any power of `K`).

(5) We chose `J_k` after `c`; all inequalities hold for every `c>0`. ∎

### Worked case `Q={2,3}` and composite check

Take `Q={2,3}`, `P={2,3}`, `b=5`, `L=2`, `γ=1`, `c=1/16`. Then `Ω(2)=Ω(3)=1`, `d_Q=max(16,81)=81`, `J_k=⌈81·2^k/16⌉`, i.e. `J_1=11, J_2=21, J_3=41, J_4=81`. Exact rational checks over the full shifted grids give maximum defect ratios:
`k=1: q=2 → 1/11, q=3 → 81/176` (target `≤1/2`); `k=2: 1/21, 27/112` (`≤1/4`); `k=3: 1/41, 81/656` (`≤1/8`); `k=4: 1/81, 1/16` (`≤1/16`).
The anchor residual ratio is `1/16` for every `k`. For `Q={2,3,4}` (`P={2,3}`, `d_Q=4^4·2=512`, `J_1=64,J_2=128`), the composite block factor `q=4` attains exact ratio `1/2` at `k=1` and `1/4` at `k=2`, saturating the bound. All checks are exact `Fraction` arithmetic (`checks.py` S2-S4).

**Remark 3.1 (relation to the single-factor envelope dichotomy).** The earlier report envelope `H(ε)=sup_jΣ_{m≥0}ε_{j+m}` is a one-orbit (one-block-factor) criterion. On the multi-block-factor grid the plateau has extent `J_k∼L^{γk}` in every prime direction and defect ratio `L^{−γk}`, so its directional envelope sum is `Θ(c d_Q)=O(1)`-finite, exactly as in Prop. 2-while the residual ratio at the anchor stays `c`. The plateau shows the non-uniformity is not an artifact of disjoint one-dimensional rays; it survives a `|P|`-dimensional product geometry and all finite block factors simultaneously.

## 4. Theorem 2 - unbounded-block-factor rigidity (`PROVED`)

> **Theorem 2 (rigidity).** Let `Q⊂{2,3,…}` be unbounded and let `𝒮⊂(0,∞)` be closed under `S↦qS` for all `q∈Q`. Let `ρ:𝒮→ℝ` be canonical in the global sense `h(S):=ρ(S)/S^4→0` as `S→∞` in `𝒮`. Suppose there is `ε<∞` such that
> `|(T_qρ)(S)|=|q^4ρ(S)−ρ(qS)| ≤ ε S^4` for all `S∈𝒮`, `q∈Q`.
> Then `ρ≡0`.

**Proof.** Fix `S∈𝒮`. The identity
`|h(S)−h(qS)| = |T_qρ(S)|/(q^4 S^4) ≤ ε/q^4` holds for every `q∈Q`.
Since `Q` is unbounded, choose inductively `q_i∈Q` with `q_i→∞` fast enough that `Σ_{i≥1}q_i^{−4}<∞` (for example `q_i≥2^i`), and then choose `N` so large that `Σ_{i≥N}^∞ q_i^{−4}<δ` for a prescribed `δ>0`. For `n≥N` put `S_n:=S∏_{i=N}^n q_i∈𝒮`. Then `S_n→∞` (each factor `≥2`), so canonicality gives `h(S_n)→0` as `n→∞`. By telescoping,
`|h(S)| ≤ |h(S_n)| + Σ_{i=N}^n |h(S_{i−1})−h(S_i)| ≤ |h(S_n)| + ε Σ_{i=N}^n q_i^{−4} ≤ |h(S_n)| + εδ`.
Letting `n→∞` gives `|h(S)|≤εδ`. Since `δ>0` was arbitrary, `h(S)=0`. `S` was arbitrary, so `ρ≡0`. ∎

**Corollary 2.1 (exact quartic growth at every nonzero point).** For any canonical `ρ` on `𝒮` closed under `Q`, any `S∈𝒮` with `h(S)≠0`, and any sequence `q_n∈Q`, `q_n→∞` with `q_nS∈𝒮`:
`|T_{q_n}ρ(S)|/(S^4) = q_n^4|h(S)−h(q_nS)|`, and `h(q_nS)→0`, hence
`|T_{q_n}ρ(S)|/S^4 ∼ q_n^4 |h(S)|`. Equivalently, with `ε_q(S):=|T_qρ(S)|/S^4`, `lim_{q→∞,q∈Q} ε_q(S)/q^4 = |h(S)|` whenever `qS∈𝒮` eventually. Thus a nonzero canonical residual cannot have a `q`-uniform `O(S^4)` defect bound over unbounded `Q`; its dimensionless defect at fixed `S` grows quartically in the block factor.

**Corollary 2.2 (`q`-dependent bounds).** If `|T_qρ(S)|≤C_q S^4` for all `S∈𝒮,q∈Q`, with `C_{q_i}/q_i^4→0` along some sequence `q_i∈Q→∞`, then after thinning to make `Σ C_{q_i}/q_i^4<∞` the same proof gives `ρ≡0`. Hence nonzero canonical residuals require `limsup_{q→∞,q∈Q} C_q/q^4>0`.

**Proof of Corollaries.** `T_qρ(S)/S^4 = q^4 h(S)−q^4 h(qS)=q^4(h(S)−h(qS))`; canonicality gives `h(qS)→0` as `q→∞` along `qS∈𝒮` (note `qS→∞`), giving the limit. For Corollary 2.2, `|h(S)−h(qS)|≤C_q/q^4`, telescope along `S_n=S∏q_i` and use `C_{q_i}/q_i^4→0` plus thinning to get arbitrarily small tails; the same `δ` argument applies. ∎

### Sharpness of the finite/unbounded dichotomy

- For **finite `Q`**, Theorem 1 gives a nonzero canonical residual family with `|T_qρ_{N,K}(S)|≤L^{−γK}S^4` for every `q∈Q`; rigidity fails because any sequence of block factors from `Q` has bounded `q`, so `Σ q_i^{−4}=∞` and the telescoping chain cannot reach `S→∞` with small total defect.
- For **unbounded `Q`**, Theorem 2 shows that the same `q`-uniform `O(S^4)` bound forces `ρ≡0`. In particular, demanding the `p=4` defect coefficient to be uniformly bounded in the block factor for all integer `q≥2` leaves only the zero canonical residual; it does not produce a stronger positive tower theorem, it kills every nonzero residual at every `S`.
- Thus the `p=4` tower non-uniformity of C15 is **stable under adjoining any finite set of block factors** (Theorem 1) and disappears only in the non-physical all-block-factor limit (Theorem 2). This resolves the multi-block-factor extension of C15-L4 and C15-L3 in the abstract class.

## 5. Opening → result → ledger status change

| Ledger item | Opening/seed exploited | Result here | Status change |
|---|---|---|---|
| C15-L7 (abstract positive-partition counterexamples/separators) | earlier report Prop. 2, earlier report §2.3 single-block towers | Theorem 1: explicit positive-partition family on `b^k∏p^{a_p}` with simultaneous `(R_4^{D,Q})` for every finite `Q` and anchor residual ratio `c` (default `1/16`); Theorem 2: unbounded-`Q` rigidity | `OPEN → PROVED algebra / COUNTEREXAMPLE abstract positive class` (not actual Wilson) |
| C15-L4 (positive canonical towers, tower non-uniformity) | Same seed towers; new question of multi-block compatibility | Non-uniformity survives any finite set of block factors; seed tower fails `q=3` at exact ratio `81/16`; exact anchor ratios and violations of `(R_p)` `p≤4`/log bounds | Strengthened (`PROVED/COUNTEREXAMPLE`); actual-Wilson analogs `OPEN` |
| C15-L3 (defect envelope / tower dichotomy) | Single-orbit envelope `H(ε)` and tower criterion | Finite-`Q` plateau shows envelope-style summability in each prime direction still permits residual `c`; unbounded-`Q` rigidity theorem gives exact quartic growth `q^4|h(S)|` and vanishing criterion | Sharpened (`PROVED` operator/algebra); actual-Wilson `(R_p)`, log bounds remain `OPEN` |

**Actual-Wilson status (unchanged):** `(R_p)` (`p<4`), log-improved defect `b>1`, `(R_0)`, `(UPT)`, `(CB0)/(CB1)`, `(UCA)`, `E`, mass gap all remain `OPEN`. The towers are abstract positive partition functions on integer sides; they do not instantiate or refute any actual 4D SU(2) Wilson estimate.

## 6. Reproducibility

From `[redacted]/yang-mills`:
```sh
python3 the working archive report/checks.py > the working archive report/checks.log
# SUMMARY: PASS=138 FAIL=0
```
`checks.py` uses only Python 3 stdlib (`fractions`, `math`), is deterministic, reads no files, and writes no files; output redirection is the only write. Sections:
- `S1` seed Prop. 2 tower at block factor 3: exact ratio `81/16` and anchor residual `1/16` for `K=1..4`.
- `S2` plateau towers `Q={2,3}` (`d_Q=81`, `J=11,21,41,81`) and `Q={2,3,4}` (`d_Q=512`, `J=64,128`): exact `J_k` bounds, anchor values, exhaustive exact `Fraction` maximum defect ratios over full shifted grids (`q=2,3`; and `q=2,3,4` composite saturation `1/2`, `1/4`).
- `S3` anchor residual violation ratios for `(R_4)`, `(R_p)` (`p=0..3`), log bounds at `K=1..6`.
- `S4` positivity, finite support/maximum `S`, disjoint sectors, pair residual and defect identities for `N>K`.
- `S5` rigidity identity `T_qρ/S^4=q^4(h(S)−h(qS))` on a canonical sample, quartic growth checks, and exact geometric tail bounds `Σ_{i≥N}16^{−i}<16^{1−N}/15`, total `=1/15`.

**Lineage/credits.** Internal seeds: earlier report/248/249 (dilation identity, canonical subtraction, UPT/CB0/CB1 context), earlier report/276/278/279/280 (weighted-ray inversion, log loss, positive towers), earlier report (Prop. 2 envelope/tower/repair), earlier report (all-`α,β` endpoint theorem, tower uniformization, coexistence), earlier report (two-weight theorem, bump towers, `p=0` endpoint), earlier report/336/494 (sharp constants, absolute-log towers, phase-boundary context). No external material was fetched or copied; all proofs and checks are self-contained.

*End of earlier report REPORT.md.*

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
