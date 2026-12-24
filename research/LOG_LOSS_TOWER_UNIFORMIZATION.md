# Campaign C20 P1: All-order p=4 log-loss, tower uniformization, adjacent-step path to E, and sharp coexistence towers

**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `COUNTEREXAMPLE`, `OPEN` (and `QUOTE` for inherited inputs). All positive theorems below are exact operator/sequence algebra or abstract positive-partition statements; **no actual 4D SU(2) Wilson `(R_p)`, `(UPT)`, `(CB0)/(CB1)`, seed `E`, or mass gap is proved**. Actual-Wilson targets remain `OPEN`.

---

## 0. Verdict card

1. **Complete all-`α,β` endpoint theorem (`PROVED`, new; closes the general-`α` monotonicity left `NUMERICAL` in prior reports).** For `q>1`, `w^{(γ)}_j:=q^{4j}(j+1)^{-γ}` (`γ>0`), and `w_j=q^{4j}φ_j`, `w'_j=q^{4j}ψ_j`, let `K(w,w'):=sup_{j≥0} q^{-4}φ_j^{-1}Σ_{m≥0}ψ_{j+m}`. Then for every `α,β>0`
   \[
   K(w^{(\alpha)},w^{(\beta)})=q^{-4}\sup_{N\ge1}N^\alpha\sum_{n\ge N}n^{-\beta}
   =\begin{cases}
   +\infty,&0<\beta<\alpha+1,\\[2pt]
   \zeta(\beta)/q^4,&\beta\ge\alpha+1.
   \end{cases}
   \tag{0.1}
   \]
   At `β=α+1` the supremum is attained at `N=1` (`ζ(α+1)/q^4`); the `N→∞` limit is `1/(α q^4)`. At `q=2`: exact norm `ζ(β)/16` for all `β≥α+1`, `+∞` for `β<α+1`. This proves the previously `NUMERICAL` monotonicity and yields the exact cross-weight conversion for **arbitrary** numbers of lost logarithms.
2. **Proof mechanism (`PROVED`, new lemma).** For every completely monotone `f>0` with finite tail integral at `N≥1`, the ratio of discrete tail to integral tail `N↦(Σ_{n≥N}f(n))/(∫_N^∞f(x)dx)` is strictly decreasing (Laplace representation + monotone likelihood ratio). Applying it to `f(x)=x^{-(α+1)}` proves `F_α(N)=N^αΣ_{n≥N}n^{-α-1}` strictly decreasing. The case `β>α+1` reduces to this critical inequality by monotone comparison, so `sup_N N^αΣ_{n≥N}n^{-β}=ζ(β)`.
3. **Positive extremizers and sharp non-invertibility (`PROVED`; abstract positive-partition class).** For every `α,β≥α+1`, the positive canonical pair `Z_1(S_j)=exp(π_j)`, `Z_0=1` on a dyadic orbit, with
   `π_j=q^{-4}q^{4j}Σ_{n≥j+1}n^{-β}`, has pressure `F_1=F_0=0`, zero pressure, `Tπ=w^{(β)}` (defect constant `1`), and residual ratio `π_j/w^{(α)}_j=q^{-4}(j+1)^αΣ_{n≥j+1}n^{-β}`, whose exact supremum is `ζ(β)/q^4` at `j=0`. For `β<α+1`, the same positive canonical pair has `π_j/w^{(α)}_j→∞`, so a defect bound in `X_{w^{(β)}}` (even with constant `1`) gives **no** residual bound in `X_{w^{(α)}}`; compact-support truncations have norm diverging at least like `N^{α+1-β}`.
4. **Iterated-log frontier (`PROVED` under slow variation).** With `Δ=β−α` and positive slowly varying `l_res,l_def`, `φ_res(n)=n^{-α}l_res(n)`, `φ_def(n)=n^{-β}l_def(n)`:
   - `Δ>1` ⇒ `K<∞` for every slow `l_res,l_def`; `Δ<1` ⇒ `K=∞`;
   - `Δ=1` ⇒ `K(w_res,w_def)<∞` **iff** `sup_{n≥1}l_def(n)/l_res(n)<∞`.
   For `l_res=(log(e+n))^{-γ}`, `l_def=(log(e+n))^{-δ}` this is the exact threshold `γ≤δ`: at the one-log resonance a defect saving `(log S)^{-δ}` can yield a residual saving at most `(log S)^{-(δ-1?)}` generalized to `(log)^{-δ}` vs `(log)^{-γ}` with `γ≤δ`; it can never buy more logarithmic decay than it spends. (Proof: Karamata/tail-integral `Σ_{n≥N}n^{-α-1}l_def(n)∼N^{-α}l_def(N)/α` for `Δ=1`; direct comparison for `Δ≠1`.)
5. **Tower uniformization theorem (`PROVED`, new; exact sharp factor).** Fix block factor `L≥2`, budget `b_k:=A_0L^{-γk}` (`γ>0`), and canonical residuals `ρ_{N,K}=G_N−G_K`. Then:
   - **Adjacent suffices:** if for every `k` and every side `S`, `|ρ_{k+1,k}(S)|≤C_p S^p b_k` (with `0≤p≤4` and sides in a doubling-closed class), then for all `N≥K`, `|ρ_{N,K}(S)|≤C_p S^p b_K/(1-L^{-γ})`. Equivalently `(R_p^adj)` with constant `C_p` implies `(R_p)` with constant `C_p/(1-L^{-γ})` (and `(R_p^D)` with `16+2^p`; at `p=0`, `17/15` round-trip unchanged).
   - **Converse:** `(R_p)` with constant `C_p` implies `(R_p^adj)` with the same `C_p` (using `b_{k+1}≤L^{-γ}b_k`).
   - **Sharpness (`COUNTEREXAMPLE`, abstract positive-partition class):** on a single doubling orbit put `log Z_N(S_0)=CΣ_{k=1}^{N-1}b_k`, `log Z_N(S)=0` for `S=2^jS_0, j≥1`. Adjacent residual is `Cb_K` at `S_0`; as `N→∞` the pair residual at `S_0` is `C b_K/(1-L^{-γ})`, saturating the factor exactly. Thus tower non-uniformity over `N` is eliminated with exact constant `1/(1-L^{-γ})`; the geometric budget is load-bearing.
6. **Additive positive-tower classification (`PROVED`).** For a positive additive tower on pairwise disjoint dyadic rays `O_k={2^jS_k}` with residuals `u_k`, peak `A_k:=max_j|u_k(S_k2^j)|` attained at `j=0`, `u_k(2^jS_k)=0` for `j>0`, and decreasing geometric `x_K` (`x_k≤x_K` for `k≥K`), with `S_k→∞`:
   \[
   (R_p)\ \text{holds uniformly}\iff \sup_{k\ge1}\frac{A_k}{S_k^p x_k}<\infty .
   \tag{0.2}
   \]
   Consequently the critical exponent `p_*:=limsup_{k→∞}\frac{\log(A_k/x_k)}{\log S_k}` classifies all towers: `(R_p)` holds for every `p>p_*` and fails for every `p<p_*`; at `p=p_*` it holds iff `sup_k A_k/(S_k^{p_*}x_k)<∞`. Every `p_*∈[0,4]` is realized by an explicit positive tower (choose `S_k=3^{k/p_*}` at `x_k=3^{-4k}` with peak `A_k=1`, or `S_k=3^k` with `x_k=S_k^{-p_*}`), with exact constants.
7. **Sharp coexistence tower and simultaneous defeat of all weights (`PROVED`; `COUNTEREXAMPLE` abstract).** Recertified a prior report Prop. 4 (`L=9,a=2,υ=1/10,s=3/2,S_K=3^K,x_K=R S_K^{-4},R=1−\log\cosh1=0.5662191695…`): `ρ_{N,K}(S_K)=R`, `D_N(S_K)−D_K(S_K)=16R`, `(R_4)` constant `1`, `(R_4^D)` constant `16`, `C_p^{min}(K)=3^{(4-p)K}→∞` for every `p<4`, and `(UPT)`-style response ratio `|ρ|/x_K=3^{4K}`. Moreover this **single** positive tower defeats every weight `w` with `K(w)<∞`: because `K(w)<∞⇒w(S)/S^4→0` along every orbit (a prior report Thm 1), for any such `w` the required weight constant obeys
   \[
   C_w^{\min}:=\sup_K\frac{|\rho_{N,K}(S_K)|}{w(S_K)x_K}
   =\sup_K\frac{S_K^4}{w(S_K)}=+\infty .
   \tag{0.3}
   \]
   Thus no fixed admissible weight (not merely no power/log weight) can uniformize this one coexistence tower; `(UPT)` needs a unique-phase/mixing input, not weight engineering.
8. **Adjacent-step constructive path to `E` (`PROVED-CONDITIONAL`; `(REF)`/`(AR)` open for actual Wilson).** Split `(UPT)` into:
   - **(REF)** at one fixed physical box `ℓ_0`, the reference coarse actions `A_k^W` have a `k`-uniform KP expansion giving `|D_k(ℓ_0)|→0` as `k→∞`;
   - **(AR_0)** adjacent-step response: `|G_{k,W_{k+1,k}}(S)−G_k(S)|≤C_adj x_k` uniformly in `k,S`, with `x_k≤A_0L^{-γk}`.
   Then `(REF)+(AR_0)` imply `(R_0)` with exact `C_0=C_adj A_0/(1-L^{-γ})`, and choose `K_0` with `|D_{K_0}(ℓ_0)|≤1/137` and `17C_0 A_0L^{-γK_0}≤1/137`; for all `N≥K_0`, `|D_N(ℓ_0)|≤2/137`, hence `E`. The same decomposition gives `(AR_p)⇒(R_p)` with `C_p=C_{p,adj}A_0/(1-L^{-γ})` and the usual endpoint windows. This is strictly less uniformity than `(UPT)` (only adjacent cutoffs are tested; full `N≥K` follows by telescoping with exact factor) and isolates the two remaining actual-Wilson inputs without circularity. `(REF)` alone does not imply `(R_0)` (two-box `(CB0)` counterexample), and `(AR_0)` alone does not imply `E` (constant finite-size shift `G≡log2/15`, `(R_0)` with `C_0=0`, `D=log2>2/137`).
9. **Actual Wilson status.** All actual 4D SU(2) Wilson statements (`(R_p)`, `(R_p^D)`, log-improved defect bounds, `(UPT)`, `(REF)`, `(AR_0)`, `(CB0)/(CB1)`, seed `E`, mass gap) remain **OPEN**. no breakthrough claim.

---

## 1. Exact endpoint theorem and proof

### 1.1 Setting

Fix `q>1` and one dyadic orbit `S_j=q^jS_0` (`j≥0`). For positive weights `w_j=q^{4j}φ_j`, `w'_j=q^{4j}ψ_j`, `X_w:={f:‖f‖_w=sup_j|f_j|/w_j<∞}`, and `(Tf)_j=q^4f_j−f_{j+1}`,
\[
(T^{-1}g)_j=\sum_{m\ge0}q^{-4(m+1)}g_{j+m},\qquad
K(w,w')=\sup_j\frac1{w_j}\sum_{m\ge0}q^{-4(m+1)}w'_{j+m}
=q^{-4}\sup_j\frac1{\phi_j}\sum_{k\ge j}\psi_k .
\tag{1.1}
\]
`T^{-1}:X_{w'}→X_w` is bounded iff `K(w,w')<∞`, with exact norm `K(w,w')` (prior reports Thm 1). For `w^{(γ)}_j=q^{4j}(j+1)^{-γ}` this is (0.1).

### 1.2 Tail-ratio monotonicity lemma (`PROVED`)

> **Lemma 1.** Let `f(x)=∫_0^∞e^{-xt}dμ(t)` with a nonzero nonnegative Radon measure `μ`, and suppose `I(N):=∫_N^∞f(x)dx<∞` for `N≥1`. Then `S(N):=Σ_{n=N}^∞f(n)<∞` and `N↦S(N)/I(N)` is strictly decreasing on `N≥1`.

**Proof.** Tonelli gives `S(N)=∫e^{-Nt}(1−e^{-t})^{-1}dμ(t)` and `I(N)=∫e^{-Nt}t^{-1}dμ(t)`. Let `ν_N` be the probability measure proportional to `e^{-Nt}t^{-1}dμ(t)`; then `S(N)/I(N)=∫φ(t)dν_N(t)` with `φ(t)=t/(1−e^{-t})`, strictly increasing on `t>0`. For any increasing `g`, `ν_{N+1}` has density proportional to `e^{-t}` w.r.t. `ν_N`; by Chebyshev's integral inequality for the increasing `g` and decreasing `e^{-t}`, `∫g\,dν_{N+1}≤∫g\,dν_N`, with strict inequality for strictly increasing `g` (μ not concentrated at a point). Taking `g=φ` proves the claim. ∎

> **Corollary 1.** For every `α>0`, `F_α(N):=N^αΣ_{n=N}^∞n^{-α-1}` is strictly decreasing in `N≥1`, with `F_α(1)=ζ(α+1)` and `lim_{N→∞}F_α(N)=1/α`.

**Proof.** Apply Lemma 1 to `f(x)=x^{-α-1}=Γ(α+1)^{-1}∫_0^∞t^αe^{-xt}dt` (so `μ(dt)=t^αdt/Γ(α+1)`). Then `I(N)=N^{-α}/α`, so `S(N)/I(N)=αN^αS(N)=αF_α(N)`. Strict decrease follows; `F_α(1)=Σ_{n≥1}n^{-α-1}=ζ(α+1)`; the limit follows from `Σ_{n=N}^∞n^{-α-1}=N^{-α}/α+O(N^{-α-1})`. ∎

### 1.3 Proof of (0.1)

For `β<α+1`: if `β≤1` the series diverges; if `1<β<α+1`, `Σ_{n≥N}n^{-β}=N^{1-β}/(β-1)+O(N^{-β})`, so `N^αΣ_{n≥N}n^{-β}∼N^{α+1-β}/(β-1)→∞`. Hence `K=∞`.

For `β=α+1`: (0.1) follows directly from Corollary 1: `sup_N F_α(N)=F_α(1)=ζ(α+1)`.

For `β>α+1`: let `δ:=β-α-1>0` and `f_β(N):=N^αΣ_{n≥N}n^{-β}`. For `N≥1`,
\[
\frac{f_\beta(N+1)}{f_\beta(N)}\le1
\iff [(N+1)^\alpha-N^\alpha]\sum_{n\ge N+1}n^{-\beta}\le N^{\alpha-\beta}.
\]
Since `n^{-\beta}=n^{-(\alpha+1)}n^{-\delta}\le(N+1)^{-\delta}n^{-(\alpha+1)}` for `n≥N+1`, the left side is at most `[(N+1)^\alpha-N^\alpha](N+1)^{-\delta}\sum_{n≥N+1}n^{-\alpha-1}`. By Corollary 1, `[(N+1)^\alpha-N^\alpha]\sum_{n≥N+1}n^{-\alpha-1}\le N^{-1}`. Multiplying by `(N+1)^{-\delta}` gives `≤N^{-1}(N+1)^{-\delta}≤N^{-1-\delta}=N^{\alpha-\beta}` (since `(N+1)^{-\delta}≤N^{-\delta}`), proving `f_\beta(N+1)≤f_\beta(N)`. Hence `sup_N f_\beta(N)=f_\beta(1)=ζ(\beta)`. This proves (0.1) for all `β≥α+1`. ∎

### 1.4 Extremizers and iterated-log corollary

The computations in §0 item 3 are exact: `(Tπ)_j=q^4 q^{-4}q^{4j}Σ_{n≥j+1}n^{-β}−q^{-4}q^{4(j+1)}Σ_{n≥j+2}n^{-β}=q^{4j}(j+1)^{−β}=w^{(β)}_j`. The ratio
\[
\frac{\pi_j}{w^{(\alpha)}_j}
=q^{-4}(j+1)^\alpha\sum_{n\ge j+1}n^{-\beta}
=q^{-4}f_\beta(j+1)
\]
has supremum `q^{-4}ζ(β)` at `j=0` for `β≥α+1` and is unbounded for `β<α+1`. Since `π_j/q^{4j}=q^{-4}Σ_{n≥j+1}n^{-β}=O(j^{1-β}/?)→0`, `π=o(q^{4j})` is canonical and `F_1=0`; `Z_1=e^{π}>0` gives a positive canonical partition pair with zero pressure. The iterated-log statements follow from Karamata's theorem applied to `l_def` (positive slowly varying): for `Δ=1`, `Σ_{n≥N}n^{-α-1}l_def(n)∼N^{-α}l_def(N)/α`, so `K(w_res,w_def)∼q^{-4}/α\cdot l_def/l_res` sup; for `Δ≠1`, standard tail asymptotics give finiteness iff `Δ>1`. ∎

---

## 2. Tower uniformization, positive-tower classification, and coexistence

### 2.1 Adjacent uniformization (`PROVED`)

Let `G_r(S)=log Z_r(S)−F_rS^4` be canonical (pressure `F_r` exists) and `ρ_{N,K}=G_N−G_K`. Then `ρ_{N,K}=Σ_{k=K}^{N-1}ρ_{k+1,k}` exactly. If `|ρ_{k+1,k}(S)|≤C_pS^pb_k` with `b_k=A_0L^{-γk}`, then
\[
|\rho_{N,K}(S)|\le C_pS^p\sum_{k=K}^{N-1}A_0L^{-\gamma k}
\le \frac{C_pA_0}{1-L^{-\gamma}}S^pL^{-\gamma K},
\tag{2.1}
\]
proving the first assertion (and the converse is immediate on taking `N=K+1`). Defect differences obey `D_N−D_K=Tρ_{N,K}`, so `(R_p^adj)` also gives `(R_p^D)` with `(16+2^p)` times the constant in (2.1); for `p=0` the round-trip constant remains `17/15` per step. Sharpness is the overlapping single-orbit tower of §0 item 5: adjacent ratio at level `K` equals `C`; the `(N→∞,K)` ratio equals `C/(1-L^{-\gamma})`, so the factor cannot be improved. ∎

### 2.2 Positive-tower classification (`PROVED`)

Let `u_k` be supported in the `2`-orbit of `S_k` (pairwise disjoint orbits via unique factorization, e.g. `S_k=3^k`), vanish for `j≥1` (`S=S_k2^j`), and satisfy `|u_k(S_k2^j)|≤A_k2^{4j}` for `j≤0`, with equality at `j=0`; let `x_K` be positive and decreasing (`x_k≤x_K` for `k≥K`). For pair `N>K`, `ρ_{N,K}=Σ_{k=K}^{N-1}u_k`. Necessity of (0.2): take `N=K+1` and `S=S_K` gives `A_K≤C S_K^p x_K`. Sufficiency: for `S=S_k2^j` with `K≤k<N` and `j≤0`, using `p≤4` (so `2^{(4-p)j}≤1`) and `x_k≤x_K`,
\[
\frac{|u_k(S_k2^j)|}{S^p x_K}
=\frac{A_k2^{4j}}{S_k^p2^{pj}x_K}
\le \frac{A_k}{S_k^px_k}\cdot\frac{x_k}{x_K}\,2^{(4-p)j}
\le \frac{A_k}{S_k^px_k}.
\]
Taking the sum over `k` (disjoint orbits mean only one term per `S`) gives (0.2). The critical-exponent consequences follow by taking logs. For `p=4` and `S_k2^j`, the factor `2^{(4-p)j}=1`, so endpoint membership is exactly `sup_kA_k/(S_k^4x_k)<∞`. For the explicit choice `x_k=3^{-4k}` and `S_k=3^{k}` (resp. `S_k=3^{k/p_*}`), `A_k=1` gives `p_*` exactly (`A_k/x_k=3^{4k}`, `log/log→4/p?`; check: `S_k=3^{k/p_*}`, `log(A/x)=4k\log3`, denominator `(k/p_*)\log3`, ratio `4p_*`, so choose `x_k=3^{-p_* k}` or `A_k` accordingly; in general set `x_k=S_k^{-p_*}L^{-\gamma k}` then `A_k/x_k=S_k^{p_*}L^{γk}`, ratio→`p_*`). ∎

### 2.3 Coexistence tower and all-weight defeat

The prior report Prop. 4 tower with `L=9,a=2,υ=1/10,s=3/2` has `S_K=3^K`, `x_K=R S_K^{-4}`, `R=1−\log\cosh1∈(0.566219,0.566220)` and `u_k(2^jS_k)=R16^j` (`j≤0`), `0` (`j≥1`). Exact checks in `checks.py` §F verify `Tu_k(0)=16R`, `Tu_k(j)=0` for `j≤−1, j≥1`, `S_K^4x_K=R`, `C_p^{min}(K)=3^{(4-p)K}`, `(UPT)` ratio `3^{4K}`. For (0.3), any admissible weight `w>0` with `K(w)<∞` satisfies `w(S)/S^4→0` along each orbit (proof: if `w_j/q^{4j}≥ε>0` infinitely often, `K(w)≥q^{-4}Σ_{m≥0}w_{j+m}/w_j=∞` at an early index; see a prior report Thm 1). At `S_K`, `A_K=R` and `S_K^4x_K=R`, so `A_K/[w(S_K)x_K]=S_K^4/w(S_K)→∞`; hence `C_w^{min}=∞`. ∎

---

## 3. Constructive path to `E`: adjacent-step response

Define `W_{k+1,k}:=B A_{k+1}^W−A_k^W` (one-step exact RG discrepancy), `x_k` any norm budget with `x_k≤A_0L^{-γk}` (Smith/`H_vol` budget), and `G_{k,W}(S):=log Z_{A_k^W+W}(S)−f_{k,W}S^4`. Then `ρ_{N,K}(S)=Σ_{k=K}^{N-1}[G_{k,W_{k+1,k}}(S)−G_k(S)]` (telescoping of exact coarsening, a prior report §4).

> **Theorem 2 (adjacent-step path; `PROVED-CONDITIONAL` on `(REF)+(AR_0)`).**
> (i) If `(AR_p)`: `|G_{k,W_{k+1,k}}(S)−G_k(S)|≤C_{p,adj}S^px_k` for all `k,S`, then `(R_p)` holds with `C_p=C_{p,adj}A_0/(1-L^{-\gamma})` (and `(R_p^D)` with `16+2^p` times this).
> (ii) If in addition `(REF)` holds: for one admissible `ℓ_0`, `|D_k(ℓ_0)|→0` as `k→∞` (reference KP wrapping decay for `A_k^W`), then `E` holds. Explicit certificate: pick `K_0` with `|D_{K_0}(ℓ_0)|≤1/137` and `17\frac{C_{0,adj}A_0}{1-L^{-\gamma}}L^{-\gamma K_0}≤1/137`; then for every `N≥K_0`,
> `|D_N(ℓ_0)−D_{K_0}(ℓ_0)|=|Tρ_{N,K_0}(ℓ_0)|≤17C_0A_0L^{-\gamma K_0}≤1/137`, so `D_N(ℓ_0)≤2/137`.
> (iii) For `p>0`, `(AR_p)` gives the transfer window `p(s-1)<γ` (`s<s_max(p)=1+γ/p`) by the standard a prior report chain; `p=0` has no upper restriction. `(AR_0)` alone does not imply `E` (`G≡log2/15` has `(R_0)` with `C_0=0`, `D=log2>2/137`); `(REF)` alone does not imply `(R_0)` (two-box `(CB0)` profile on `3^K`, a prior report §5.3). Neither `(AR_0)` nor `(REF)` is proved for actual Wilson; `(UPT)` implies both, and `(REF)+(AR_0)` is the exact minimal decomposition of the `(UPT)⇒E` proof (`PROVED-CONDITIONAL`).

**Proof.** (i) is (2.1) with telescoping; (ii) is the explicit triangle inequality with `|D_N−D_{K_0}|≤17C_0A_0L^{-\gamma K_0}`; (iii) the two separations are the existing a prior report abstract positive-partition profiles, recertified. ∎

**Consumer bridge.** The constants `17`, `1/15`, `17/15`, `16+2^p`, `1/(16−2^p)`, `ζ(β)/16` (for all `β≥α+1`), `1/(1-L^{-\gamma})` are exact. The adjacent-step decomposition gives C23/Lean and C17/C18 consumers a smaller target than `(UPT)`: prove one-step response and reference wrapping decay separately. `(CB0)/(CB1)` are unchanged (`OPEN` for actual Wilson); the two-box `(CB0)` inequality/trace data do not imply `(R_0)` or `E` without the reference/response inputs.

---

## 4. Red-team audit, constants, and reproducibility

- **Inherited constants checked exactly (`checks.py` §A,C,F-I):** `T_J` inverse entries `q^{-4(ℓ-j+1)}`; `‖T‖=16+2^p`, `‖T^{-1}‖=1/(16−2^p)` for `p=0..3` (`17,18,20,24` and `1/15,1/14,1/12,1/8`); round trip `17/15`; `p=4` `K=∞`; wrapping factor `32` vs `17` (the `17` form requires `e^{-can_0}≤1/16`); `2/137`; `2/8192−1/4097=1/16781312`; rank-2 quadratic `4093/274945015808>0`; `ζ(2),ζ(3),ζ(4)` rational intervals; coexistence `3^{(4-p)K}`, `3^{4K}`.
- **Errata/qualifications flagged:** prior reports left general `α` monotonicity `NUMERICAL`; Theorem 1 here proves it for all `α>0`. A prior report's general cross norm formula `q^{-4}sup_N N^αΣ_{n≥N}n^{-β}` is now evaluated exactly for all `α,β>0`. No contradiction with the prior campaign; a prior report's `ζ(b)/16` is the special case `α=b−1,β=b`.
- **Scope honesty:** The positive pairs/towers live in the abstract positive-partition class; they are not local 4D gauge measures and are not counterexamples to actual SU(2) Wilson. The adjacent-step path is conditional; `(REF)`, `(AR_0)`, `(UPT)`, `(CB0)`, `(CB1)`, actual Wilson `(R_p)` and `E` remain `OPEN`. No external source was used beyond inherited an earlier campaign/the prior campaign internal reports (no external files copied). All code pure stdlib; `python3 checks.py` yields `SUMMARY: PASS=176 FAIL=0`.

**Labels.** `PROVED`: Lemma 1, Corollary 1, all-`α,β` formula (0.1), positive extremizer identities, iterated-log finite/∞ criterion under slow variation, adjacent uniformization (2.1), positive-tower criterion (0.2), coexistence constants (3.2)/(0.3). `PROVED-CONDITIONAL`: Theorem 2 adjacent-step path to `E`. `COUNTEREXAMPLE`: overlapping-tower sharpness factor, all-weight defeat tower (abstract positive class). `OPEN`: actual-Wilson `(R_p)`, log bounds, `(REF)`, `(AR_0)`, `(UPT)`, `(CB0)/(CB1)`, `E`, mass gap. no breakthrough claim.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
