# Orbit-anchor criterion for admissible tower weights: disjoint-orbit towers are uniformizable, ray-coincident two-state endpoint towers defeat every admissible weight

## Integrator card

| Field | Content |
|---|---|
| **Exact claims / labels** | (1) `PROVED` (abstract positive-partition / operator algebra): **orbit-anchor criterion**. Let `𝒮` be a union of dyadic orbits `O={2^jS_O:j∈Z}`, `b_O(n):=w(2^nS_O)/(16^nS_O^4)`, `K(w):=sup_O (1/16)sup_n Σ_{m≥0}b_O(n+m)/b_O(n)`. A countable half-line constraint family `b_O(n)≥λ_i` for all `n≤j_i` (`O_i=O`) admits a positive weight with `K(w)<∞` iff (a) `m_O(n):=sup{λ_i:O_i=O,j_i≥n}<∞` for all `O,n`, and (b) `∃θ∈(0,1)` with `sup_{n≥0}θ^{-n}m_O(n)<∞` for every orbit `O`. When solvable, `K(w)≤1/(16(1−θ))`; `K(w)>1/16` always. (2) `PROVED`: every family of positive canonical towers on pairwise disjoint dyadic orbits (backward envelopes `0≤u_k(2^jS_k)≤A_k16^j` for `j≤0`, arbitrary peaks `A_k>0` and nonincreasing budgets `x_1≥x_2≥…>0`) is uniformized by the single explicit weight `w(2^jS_k)=(A_k/x_k)8^j`, with `K(w)=1/8`, `R(w)=8`, `‖T‖=24`, sharp weighted residual constant `1` and sharp weighted defect constant `16`. Since `θ↓0` is admissible for any bounded-above anchor set, the infimum of `K(w)` over uniformizing weights is the universal floor `1/16` (not attained). (3) `PROVED` / `COUNTEREXAMPLE` (abstract positive-partition class): for the two-state endpoint tower `Z_r(S)=e^{(F_0+x_r)S^4}2\cosh(x_rS^4)`, `G_r=g(x_rS^4)`, `g(t)=log(1+e^{-2t})`, `x_r↓0`, critical anchors `S_r:=x_r^{-1/4}`, the tower admits an admissible weight `K(w)<∞` with `(R_w)` iff **every dyadic orbit contains only finitely many critical anchors `S_r`**. If so, an explicit weight with `K=1/8`, `R=8`, `‖T‖=24` satisfies `|ρ_{N,K}(S)|≤w(S)x_K` with sharp constant `1`; if some orbit contains infinitely many anchors, every positive weight satisfying `(R_w)` has `K(w)=∞` (**all-weight defeat is TRUE**). For geometric budgets `x_r=2^{-4βr}` (anchors `S_r=2^{βr}`): `β=p/q∈Q` (reduced) gives exactly `q` ray-coincident orbits and **no admissible weight**; `β∉Q` puts all anchors on distinct orbits and gives explicit uniformization (`K=1/8`, constant `1`). Hence `x_r=16^{-r}` and the `19/40` endpoint tower `x_r=2^{-(19/10)r}` defeat every admissible weight, while `x_r=81^{-r}` (anchors `3^r`, `β=log_2 3∉Q`) is uniformized. (4) Actual 4D SU(2) Wilson analogs: **`OPEN`**; minimal missing lemma isolated with a new Wilson-specific kill test. |
| **Scope** | Exact operator/sequence algebra and abstract positive-partition families on unions of dyadic orbits. No statement is about actual 4D SU(2) Wilson measures. Actual-Wilson `(R_p)` (`p<4`), log-defect `b>1`, `(UPT)`, `(R_0)`, `(CB0)/(CB1)/(UCA)`, `E`, and mass gap remain **`OPEN`**. |
| **Constants** | `Δ=1−log cosh 1=log2−log(1+e^{-2})=0.5662191695169728…` (certified rational bracket of width `<1e-20`); universal floor `1/16`; explicit uniformizing weight `K=1/8`, `R=8`, `‖T‖=24`; coexistence orbit-constant weight `K=1/15`, `R=1`, `‖T‖=17`; sharp weighted residual constant `1`, defect constant `16`; inherited `(R_4)` constant `C_4=1`, `15log2>2/137`, `17/15`, power constants `16+2^p`, `1/(16−2^p)`, `C_D^*=11.324910344148…` (numerical bracket `[11.3249,11.3250]`). |
| **Files** | `REPORT.md`; `checks.py` (pure Python 3 stdlib, deterministic, reads no files); `checks.log` (`SUMMARY: PASS=515 FAIL=0`, exit 0). |
| **One-line public summary** | An exact orbit-anchor criterion shows every disjoint-orbit positive canonical tower family is uniformized by an explicit admissible weight (close to the sharp floor 1/16), whereas ray-coincident two-state endpoint towers such as `x_r=16^{-r}` or `x_r=2^{-19r/10}` defeat every admissible weight; all actual-Wilson targets remain open. |
| **Opening exploited** | The coexistence-tower weight correction and weight-adapted tower criterion (orbit-constant weight `w0(2^j3^k)=3^{4k}`, `K=1/15`); the positive-tower classification `(0.2)` and coexistence tower; the two-state endpoint tower `g(t)=log(1+e^{-2t})`, critical scale `S_K=x_K^{-1/4}`, `(R_4)` constant `1`, growth `x_K^{-(1−p/4)}`; the non-uniformity tower and `H(ε)` dichotomy; the weighted-ray classification `K(w)<∞`. |
| **Ledger item moved** | Positive canonical towers / endpoint coexistence / tower non-uniformity lane: the "all-weight defeat" question is settled sharply by orbit geometry. Disjoint-orbit positive towers are **all uniformizable by one explicit admissible weight** (`PROVED`, exact constants `K=1/8`, floor `1/16`); the two-state endpoint tower is **uniformizable iff no dyadic orbit carries infinitely many critical anchors**, yielding exact all-weight defeat for rational `β` (`COUNTEREXAMPLE` in the abstract positive-partition class, including the `19/40` endpoint tower) and explicit uniformization for irrational `β`. Actual-Wilson analog remains **`OPEN`** with the minimal missing lemma isolated. |

---

## 1. Setting and definitions

A side set `𝒮⊂(0,∞)` is a union of pairwise disjoint dyadic orbits `O={2^jS_O:j∈Z}` with chosen representative `S_O>0`. For a positive weight `w:𝒮→(0,∞)` put, on each orbit,
```
b_O(n) := w(2^n S_O)/(16^n S_O^4) > 0,
K_O(w)  := (1/16) sup_{n∈Z} b_O(n)^{-1} Σ_{m≥0} b_O(n+m),
K(w)    := sup_O K_O(w) ∈ (1/16,∞].
```
`K_O` does not depend on the chosen representative (shifting `S_O→2^rS_O` shifts the index). This is the weighted-ray operator criterion of the seed corpus extended to the full orbit `j∈Z` (the forward ray `j≥0` gives the same `K_O`). `K(w)<∞` implies `R(w):=sup_S w(2S)/w(S)=16 sup_{O,n}b_O(n+1)/b_O(n) ≤256`, so `T f(S)=16f(S)-f(2S)` is bounded on `X_w={f:sup_S|f(S)|/w(S)<∞}` with `‖T‖=16+R(w)`, and `(T^{-1}g)(S)=Σ_{m≥0}16^{-(m+1)}g(2^mS)`.

**Anchor constraint.** A constraint `(O,j,λ)` requires
```
b_O(n) ≥ λ      for all n ≤ j.                                        (1.1)
```
Its meaning for the two tower classes is given in §3-§4. For a countable family of constraints let
```
m_O(n) := sup{ λ_i : O_i=O, j_i≥n }       (sup ∅ = 0).               (1.2)
```
`m_O(n)` is nonincreasing in `n`.

---

## 2. Orbit-anchor criterion (Theorem 1, `PROVED`)

> **Theorem 1.** Let `{(O_i,j_i,λ_i)}_i` be a countable family of anchor constraints (1.1) on a union `𝒮` of dyadic orbits. There exists a positive weight `w` on `𝒮` with `K(w)<∞` satisfying all constraints iff:
> 1. `m_O(n)<∞` for every orbit `O` and every `n∈Z`; and
> 2. there exists `θ∈(0,1)` such that for every orbit `O`
>    `sup_{n≥0} θ^{-n} m_O(n) < ∞`.
>
> Moreover, for any `θ` satisfying (2), with `M:=1/(1−θ)`, there is a weight with constraints and `K(w)≤M/16=1/(16(1−θ))`. Every positive weight satisfies `K(w)>1/16`.

**Proof.** *Necessity.* Suppose `w` satisfies all constraints and `K(w)<∞`; put `M:=16K(w)>1` (the strict inequality holds because `b_O(n)>0` gives `K_O>1/16`). Since `b_O(n)≥λ_i` for `n≤j_i`, we have `b_O(n)≥m_O(n)`, giving (1) because `b_O` is finite. Let `tail_O(n):=Σ_{m≥0}b_O(n+m)`. Then `tail_O(n)≤M b_O(n)` by definition of `K_O`, so
```
tail_O(n+1) = tail_O(n) − b_O(n) ≤ (1−1/M) tail_O(n).
```
Hence for `n≥0`, `b_O(n)≤tail_O(n)≤θ^n tail_O(0)` with `θ:=1−1/M∈(0,1)`, and `m_O(n)≤b_O(n)≤θ^n tail_O(0)`, proving (2) with `C_O:=tail_O(0)<∞`.

*Sufficiency.* Assume (1)-(2), fix `θ∈(0,1)`, `M=1/(1−θ)`, and `C_O≥sup_{n≥0}θ^{-n}m_O(n)`. For `n≥0` set `b_O(n):=C_Oθ^n`; then `b_O(n)≥m_O(n)` and `tail_O(n)=C_Oθ^n/(1−θ)=M b_O(n)`. Recursively for `n=−1,−2,…` put
```
b_O(n) := max{ m_O(n), tail_O(n+1)/(M−1) } < ∞
```
(using (1)); then `b_O(n)≥m_O(n)` and `tail_O(n+1)≤(M−1)b_O(n)`, so `tail_O(n)≤M b_O(n)`. Thus `b_O(n)≥m_O(n)≥λ_i` for every `n≤j_i`, and `K_O(w)=(1/16)sup_n tail_O(n)/b_O(n)≤M/16` uniformly in `O`; hence `K(w)≤1/(16(1−θ))<∞`. Finally `K_O(w)=(1/16)(1+Σ_{m≥1}b_O(n+m)/b_O(n))>1/16` since all terms are positive. ∎

**Remarks.**
- Condition (1) excludes constraints with unbounded levels above some point of a single orbit; condition (2) says the level envelope must decay at least geometrically along `n→+∞`, uniformly in the orbit up to a per-orbit constant `C_O`.
- `K(w)=1/8` is obtained from the simple choice `θ=1/2`. `K(w)>1/16` is a universal floor; if `m_O(n)=0` eventually on every orbit (e.g. finitely many anchors per orbit) then (2) holds for every `θ∈(0,1)`, so the construction yields `K(w)≤1/(16(1−θ))↓1/16`: the infimum of `K(w)` over uniformizing weights is exactly `1/16`, not attained. If `m_O(n)=2^{-n}` on an orbit, any `θ<1/2` fails condition (2) (`m/θ^n=(2θ)^{-n}→∞`) and `θ=1/2` yields `K=1/8`, so `1/8` is the exact minimal constant there.

---

## 3. Disjoint-orbit positive canonical towers (Corollary 1, `PROVED`)

Let `{(S_k,A_k,x_k)}` be a positive canonical tower family on pairwise disjoint dyadic orbits `O_k={2^jS_k:j∈Z}`: for each `k≥1`, `0≤u_k(2^jS_k)≤A_k16^j` for `j≤0`, `u_k(2^jS_k)=0` for `j≥1`, `u_k(S_k)=A_k>0` (peak attained), budgets `x_1≥x_2≥…>0`, `ρ_{N,K}:=Σ_{K≤k<N}u_k`, `D_N−D_K=Tρ_{N,K}`.

> **Corollary 1.** For every such family there is a positive weight `w` on `𝒮=∪_kO_k` with `K(w)<∞` such that for all `N>K≥1` and all `S∈𝒮`,
> ```
> |ρ_{N,K}(S)| ≤ w(S) x_K,          |D_N(S)−D_K(S)| ≤ 16 w(S) x_K.
> ```
> Both constants `1` and `16` are sharp. An explicit choice is
> ```
> λ_k := A_k/(S_k^4 x_k),       w(2^j S_k) := λ_k S_k^4 8^j = (A_k/x_k) 8^j,   j∈Z.
> ```
> It has `b_{O_k}(n)=λ_k2^{-n}`, `K(w)=1/8`, `R(w)=8`, `‖T‖=24`, and the sharp residual constant is `1`. More generally `w_θ(2^jS_k)=λ_kS_k^4(16θ)^j` gives `K=1/(16(1−θ))` for every `θ∈(0,1)`, and the infimum as `θ↓0` is `1/16`.

**Proof.** For each `k`, the anchor constraint is `(O_k,0,λ_k)`: `b_{O_k}(n)≥λ_k` for `n≤0`. A single orbit carries one constraint, so `m_{O_k}(n)=λ_k` for `n≤0` and `0` for `n≥1`. Conditions (1)-(2) of Theorem 1 hold (e.g. `θ=1/2`, `C_{O_k}=λ_k`), giving the stated weight and `K(w)=1/8`. Directly: for `S=2^jS_k` with `K≤k<N` (disjoint orbits imply only `u_k` contributes to `ρ_{N,K}(S)`):
- if `j≤0`, `|ρ|=|u_k(2^jS_k)|≤A_k16^j`, while `w(S)x_K=A_k(x_K/x_k)8^j≥A_k8^j` because `x_K≥x_k` (budgets nonincreasing); hence the ratio is at most `2^j≤1`;
- if `j≥1`, `ρ_{N,K}(S)=0`.

The supremum is attained at `j=0`, `K=k`, `N>k` (ratio `1`), so `1` is sharp. `D_N−D_K=16ρ(S)−ρ(2S)`; at `j=0`, `ρ(2S)=0` and `ρ(S)=A_k`, while `w(S_k)x_k=A_k`, so `|D|/(wx_K)=16` is attained. ∎

**Consequences.**
- For the coexistence tower (`S_k=3^k`, `A_k=R=Δ`, `x_k=R3^{-4k}`, `u_k(2^j3^k)=R16^j` for `j≤0`), `λ_k=1` and Corollary 1 gives `w(2^j3^k)=3^{4k}8^j`, `K=1/8`, weighted constants `1,16`. The orbit-constant weight `w0(2^j3^k)=3^{4k}` of the preceding coexistence-tower correction has the smaller `K(w0)=1/15` and also attains constants `1,16`; it is specific to that tower family. Corollary 1 works for every disjoint-orbit family and every choice of peaks and budgets (including unbounded `λ_k` across orbits, because `C_O` may depend on the orbit).
- The earlier "single coexistence tower defeats every `K(w)<∞` weight" claim is therefore not merely corrected for one weight; the correct general statement is that **no disjoint-orbit positive canonical tower family is an all-weight counterexample**. Weight non-uniformizability can only come from recurrence of anchors along a single dyadic orbit (§4).
- The forward-horizon non-uniformity tower (`S_k=3^k`, `J_k=k+1`, `ρ_{k,j}=S_{k,j}^4(J_k−j+1)/(16(J_k+1))` for `0≤j≤J_k`) also fits Theorem 1: with `x_k=3^{-4k}` its requirement is `b_{O_k}(n)≥λ_k:=3^{4k}/16` for `n≤J_k=k+1`, a single bounded-above anchor constraint per orbit, so it too is uniformized with `K=1/8` (relative to `x_k`).

---

## 4. Two-state endpoint tower and the exact orbit dichotomy (Theorem 2, `PROVED` / `COUNTEREXAMPLE` ABS)

Consider the two-state positive-partition family
```
Z_r(S)=e^{(F_0+x_r)S^4}\,2\cosh(x_rS^4),   F_r=F_0+x_r,   x_r↓0,
G_r(S)=log(1+e^{-2x_rS^4})=:g(x_rS^4),     ρ_{N,K}=G_N−G_K.
```
The pressure erratum `F_r=F_0+2x_r` and `G_r=g` are inherited; we do not use `F_0`. Define the critical anchors `S_r:=x_r^{-1/4}` (`x_rS_r^4=1`). Recall `g(0)=log2`, `g(1)=log(1+e^{-2})`, `Δ:=g(0)−g(1)=1−log\cosh1∈(0.5662191695,0.5662191696)`, `|g'|≤1`, `g(t)≤e^{-2t}≤1/(1+2t)` for `t≥0`.

> **Theorem 2.** For the two-state endpoint tower:
> 1. If every dyadic orbit contains only finitely many critical anchors `S_r`, then there is a positive weight `w` with `K(w)=1/8`, `R(w)=8`, `‖T‖=24` and
>    `|ρ_{N,K}(S)| ≤ w(S)x_K` for all `N>K`, `S>0`, with sharp constant `1`.
>    Explicitly, on each orbit `O` containing anchors choose as representative `S_O` the anchor with maximal dyadic coordinate; put `w(2^nS_O):=Δ S_O^4 8^n` for all `n∈Z` (same formula with arbitrary `S_O` on anchor-free orbits). Then `b_O(n)=Δ2^{-n}`, `K(w)=1/8`.
> 2. If some dyadic orbit contains infinitely many critical anchors, then **no** positive weight satisfying `|ρ_{N,K}(S)|≤C w(S)x_K` (for some `C<∞`, all `N>K,S`) can have `K(w)<∞`: in fact `K(w)=∞` for every such weight (`COUNTEREXAMPLE`/obstruction in the abstract positive-partition class).

**Proof.** *(1)* On an orbit `O` choose `S_O` to be the anchor with maximal coordinate, so every anchor `S_r∈O` has coordinate `j_r≤0`. Set `b_O(n)=Δ2^{-n}`. Then `K_O=(1/16)Σ_{m≥0}2^{-m}=1/8`, `R(w)=8`, `‖T‖=24`, uniform in `O`.

Fix `K`, let `S_K` have coordinate `j_K≤0`, and write an arbitrary `S∈O` as `S=2^rS_K`, `r∈Z`. Then
```
w(S)x_K = [Δ S_O^4 8^{r+j_K}]·[16^{-j_K}S_O^{-4}] = Δ 2^{-j_K} 8^r ≥ Δ 8^r.       (4.1)
```
Also `x_KS^4=16^r`.
- `r=0`: `x_KS^4=1`; `0≤ρ_{N,K}=g(x_NS^4)−g(1)≤g(0)−g(1)=Δ` (for `N>K`, `x_NS^4<1`), so `ρ/(w x_K)≤Δ/(Δ2^{-j_K})≤1`.
- `r≤−1`: `|ρ|≤|g(x_NS^4)−g(x_KS^4)|≤x_KS^4=16^r` (mean value, `|g'|≤1`), and `16^r/(Δ8^r)=2^r/Δ≤2^{-1}/Δ<1` because `Δ>1/2`.
- `r≥1`: `0≤ρ≤g(x_KS^4)≤1/(1+2·16^r)≤1/(2·16^r)`, so `ρ/(w x_K)≤1/(2Δ·2^{-j_K}·128^r)≤1/(2Δ·128)<1`.

Thus `|ρ|≤w(S)x_K` everywhere. Sharpness: for the maximal anchor (`j_K=0`), `ρ_{N,K}(S_K)→g(0)−g(1)=Δ=w(S_K)x_K` as `N→∞`, so the constant cannot be below `1`.

*(2)* Let an orbit `O` contain infinitely many anchors. After fixing a representative `S_O`, their coordinates `j_i` are distinct integers with `j_i→+∞` (because `x_r↓0` implies `S_r=x_r^{-1/4}↑∞`). At `S=S_i`, `ρ_{N,K_i}(S_i)=g(x_NS_i^4)−g(1)→g(0)−g(1)=Δ` as `N→∞`. If `|ρ_{N,K}(S)|≤C w(S)x_K` held with finite `C`, passing to the limit gives
```
b_O(j_i) = w(S_i)x_{K_i} ≥ Δ/C      for every anchor i on O.
```
Choose `n_0∈Z` with `j_i≥n_0` for infinitely many `i`. Then the tail at `n_0` is infinite:
```
Σ_{m≥0} b_O(n_0+m) ≥ Σ_{i: j_i≥n_0} b_O(j_i) = ∞,
```
so `K_O(w)=∞`. ∎

**Geometric budgets: arithmetic dichotomy (`PROVED` / `COUNTEREXAMPLE`).** Take `x_r=2^{-4βr}` for `β>0`, so `S_r=2^{βr}`. Two anchors `S_r,S_s` (`r≠s`) lie in the same dyadic orbit iff `2^{β(r-s)}∈2^Z`, i.e. `β(r−s)∈Z`.
- `β=p/q∈Q` in lowest terms (`p,q∈N`, `gcd(p,q)=1`): `β(r−s)∈Z ⇔ q|(r−s)`. There are exactly `q` dyadic orbits `r≡r_0 (mod q)`, and each contains infinitely many anchors (`r_0+mq`, `m≥1`). By Theorem 2(2), **every positive weight satisfying `(R_w)` has `K(w)=∞`**. This is exact all-weight defeat in the abstract positive-partition class.
- `β∉Q`: `β(r−s)∉Z` for all `r≠s`; all critical anchors lie on distinct dyadic orbits, each orbit carries at most one anchor. Theorem 2(1) gives an explicit uniformizing weight with `K=1/8`, `R=8`, `‖T‖=24` and sharp constant `1`.

| budget `x_r` | anchor `S_r` | `β` | verdict | explicit weight |
|---|---|---|---|---|
| `16^{-r}` | `2^r` | `1` | **NO admissible weight** (`K(w)=∞` for every feasible `w`) | - |
| `2^{-19r/10}` (the `19/40` endpoint tower) | `2^{19r/40}` | `19/40` | **NO admissible weight**; 40 ray-coincident orbits, collision `r↔r+40` (`S` ratio `2^{19}`) | - |
| `4^{-r}` | `2^{r/2}` | `1/2` | **NO admissible weight**; 2 ray-coincident orbits | - |
| `81^{-r}=3^{-4r}` | `3^r` | `log_2 3∉Q` | **uniformizable**; distinct orbits (unique factorization: `3^{r-s}` odd `>1`, never a power of `2`) | `w(2^j3^K)=Δ3^{4K}8^j`, `K=1/8`, constant `1` |
| `2^{-4βr}`, `β∉Q` | `2^{βr}` | irrational | **uniformizable**; distinct orbits | Theorem 2(1), `K=1/8`, constant `1` |

**Explicit checks for the `81^{-r}` tower.** With `w(2^j3^K)=Δ3^{4K}8^j`, `w(S)x_K=Δ8^j` at `S=2^j3^K` (and `x_KS^4=16^j`). For `j≤−1`, `|ρ|≤16^j` and `16^j/(Δ8^j)=2^j/Δ≤1/(2Δ)<1`; for `j=0`, `|ρ|≤Δ` gives ratio `≤1`; for `j≥1`, `|ρ|≤g(16^j)≤1/(1+2·16^j)≤1/(2·16^j)`, and `1/(2·16^j)≤Δ8^j` since `2Δ>1` and `128^j≥1`. All bounds are rational once `Δ>1/2` is certified.

**Scope notes.** These results concern the abstract positive-partition family `Z_r=e^{(F_0+x_r)S^4}2\cosh(x_rS^4)`. They do not construct or exclude an actual 4D SU(2) Wilson endpoint tower. The inherited failures of `(R_p)` for `p<4`/log weights, the `(R_4)` constant `C_4=1`, the sharp `(R_4^D)` constant `C_D^*=11.324910344148…`, and `E` failure (`D_N→15log2>2/137`) are unchanged; the new statement strengthens the weight class from global power/log weights to **all** `K(w)<∞` weights exactly when anchors recur on an orbit.

---

## 5. Relation to inherited and concurrent results

- **Coexistence vs two-state asymmetry.** The preceding coexistence-tower correction constructed `w0(2^j3^k)=3^{4k}` (`K=1/15`) because anchors `3^k` lie on pairwise distinct dyadic orbits; the original all-weight-defeat argument had conflated `w(S)/S^4→0` along each ray with `w(S_k)/S_k^4→0` across rays. Corollary 1 shows this was not an accident: every disjoint-orbit positive tower family is uniformized by an explicit weight (`K=1/8`, or arbitrarily close to the floor `1/16`). Theorem 2 shows the opposite extreme: when critical scales accumulate along an orbit with a nonvanishing anchor response `Δ`, no admissible weight can help. The two-state `19/40` endpoint tower is in the latter class; its failure of every `(R_p)`, `p<4`, and every log weight is therefore not repairable by weight engineering.
- **Sharp two-state constants (concurrent sharp-constant lane).** The sharp constants `R_p^*`, `D_p^*` for `p=0..4` computed in the concurrent sharp-constant lane are complementary: we vary the admissible weight and characterize uniformizability for arbitrary decreasing sequences `x_r`, while that lane optimizes the residual/defect envelopes for power/log weights in the unweighted `S^p` scale. Our Theorem 2(2) explains why no `K(w)<∞` weight can beat the `(R_p)` failure of the `19/40` tower; the sharp `R_p^*` constants remain the exact unweighted benchmarks.
- **Weighted-ray classification.** `K(w)>1/16` is the universal floor; the weighted-ray theorem `T` bijective iff `K(w)<∞` supplies the inversion constants `‖T‖=16+R(w)` used for `w0` (`R=1`, `‖T‖=17`), for the Corollary 1 weight (`R=8`, `‖T‖=24`), and for the Theorem 2 weight (`R=8`, `‖T‖=24`). The sharp round-trip `17/15`, power constants `16+2^p`/`1/(16−2^p)`, and the `H(ε)`/`ζ(b)/16` envelope remain unchanged.
- **Non-uniformity tower.** The `J_K=K+1`, `S_K=3^K`, `ε=1/(K+2)` tower of the seed corpus retains defect ratio `→0` and residual ratio `1/16`; it is uniformizable as noted in §3 when paired with a budget, so its impossibility is purely pointwise-defect/`(R_p)` at `p=4`, not all-weight defeat.
- **No duplication.** This report does not recompute the sharp `R_p^*/D_p^*` constants, the coexistence-tower `w_{p,q}` family, the CB0/CB1 thresholds, or the `1027/1028` phase boundary; it proves a new orbit-anchor criterion and its two corollaries.

---

## 6. Actual-Wilson scope and minimal missing lemma (`OPEN`)

All theorems above are exact statements about abstract positive-partition families on unions of dyadic orbits. No actual 4D SU(2) Wilson endpoint tower, coexistence, or defect estimate is constructed or excluded. All actual-Wilson targets remain **`OPEN`**: `(R_p)` for `p<4`, log-defect `b>1`, `(UPT)`, `(R_0)`, `(CB0)/(CB1)/(UCA)`, `E`, mass gap.

**Minimal missing lemma (actual-Wilson tower analog, updated kill test).** An actual-Wilson uniform control that rules out (or bounds) ray-coincident endpoint towers: either
1. an actual-Wilson defect/residual estimate with `H(ε)<∞` (e.g. `(R_p)` for some `p<4`, or absolute-log defect `b>1`) uniform over the tuned side class; or
2. actual `(UPT)`/adjacent-step `(AR_0)+(REF)` with explicit constants; or
3. a genuinely Wilson-specific exclusion of two-phase endpoint coexistence at the tuned coupling, strong enough to exclude a sequence of critical scales `S_r=x_r^{-1/4}` accumulating on one dyadic orbit with nonvanishing response `Δ`.

**New Wilson-specific kill test.** Positivity, canonical subtraction, exact RG algebra, and weight engineering (even with arbitrary admissible `K(w)<∞` weights) cannot replace any of (1)-(3): the abstract two-state endpoint tower with `x_r=16^{-r}` or `x_r=2^{-19r/10}` satisfies `(R_4)` with constant `1`, is canonical and positive, and defeats every admissible weight on the obstruction orbit. Any actual-Wilson proof of `(R_0)`/`E` via a weighted bound must therefore first produce an actual-Wilson input guaranteeing that its critical scales do not accumulate on an orbit with a persistent response, or directly establish one of the uniform estimates above. None exists in the audited corpus; current volume-exponential Smith bounds do not supply it.

**Ledger status change.**

| Item | Before | After |
|---|---|---|
| Disjoint-orbit positive canonical towers | coexistence tower uniformizable by `w0` (`K=1/15`); no general weight statement | **`PROVED`**: every disjoint-orbit positive tower family uniformized by one explicit weight (`K=1/8`, `R=8`, `‖T‖=24`, sharp constants `1,16`); infimum `K=1/16` |
| Two-state endpoint tower weight class | failures of every `(R_p)`, `p<4`, and log weights known | **`PROVED` / `COUNTEREXAMPLE` (ABS)**: uniformizable by an admissible weight iff every dyadic orbit contains finitely many critical anchors `S_r=x_r^{-1/4}`; `x_r=16^{-r}` and `x_r=2^{-19r/10}` defeat **every** admissible weight; `x_r=81^{-r}` is uniformized with explicit weight |
| Orbit-anchor criterion | single-tower weight criteria | **`PROVED`** iff criterion (Theorem 1) with exact `K≤1/(16(1−θ))` and floor `1/16` |
| Actual Wilson analog | `OPEN` | **`OPEN`**; minimal missing lemma and new kill test recorded |

---

## 7. Reproducibility

From the report directory:
```
python3 checks.py > checks.log
# SUMMARY: PASS=515 FAIL=0   (exit 0)
```
`checks.py` is pure Python 3 stdlib (`fractions`, `decimal`, `math`), deterministic, reads no files. Sections:
- `S0`: certified rational bracket for `Δ=1−log cosh1` via exact factorial partial sums for `cosh1` and the positive atanh series for `log` with rigorous geometric remainder bound; 70-digit Decimal cross-checks of `g(0)−g(1)=Δ`; `Δ>1/2`; `15log2>2/137` in exact rationals.
- `S1`: geometric `K` partial sums and limits; universal floor `K>1/16`; recursive left-extension construction `b(n)=max(m(n),tail(n+1)/(M−1))` verified on a finite window with `m(n)=2^{-n}` (`n≥0`) and super-exponential left values; decay-rate sharpness (`m(n)=2^{-n}` saturates `θ=1/2`, violates `θ=1/3`).
- `S2`: coexistence tower `w0` (`K=1/15`, `R=1`, `‖T‖=17`) and universal weight (`K=1/8`, `R=8`, `‖T‖=24`), exact ratio checks on grids, sharp defect constant `16`; general disjoint-orbit synthetic family `S_k=5^k`, `A_k=k`, `x_k=7^{-k}` and a huge-`λ` case.
- `S3`: critical anchor identity `x_rS_r^4=1`; `16^{-r}` same-orbit collisions and linear tail-growth obstruction; `19/40` orbit classification (`40` classes, collision step `40`, `S` ratio `2^{19}`); `3^r` parity proof of distinct orbits; exact rational ratio bounds for the `81^{-r}` uniformizing weight including `j≥1` exponential bounds and `K=1/8` partial sum.
- `S4`: inherited constants (`17`, `18`, `20`, `24`, `1/15`, `1/14`, `1/12`, `1/8`, `17/15`, `2/137`, `C_4=1`, `C_D^*` numeric sample), `(R_4)` contraction, endpoint `E` failure `15log2>2/137`, and a negative control.
- `S5`: rational `β=p/q` collision/no-smaller-step checks for five reduced fractions including `19/40`; `2^{19}=524288`; `K` floor comparisons.

No external source was used; all inputs are inherited internal reports and exact algebra. No unlicensed material was copied.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
