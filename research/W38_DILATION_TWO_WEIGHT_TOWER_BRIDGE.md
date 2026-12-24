# P3 Breach 3: two-weight dilation inversion, tower-uniformity collapse, a p=0 endpoint tower, and the two-box seed bridge

**Role:** Campaign C20, P3 Proof/Breach 3 · **Date:** 2026-12-23
**Reproducibility files (all writes in this slot):** `REPORT.md`; `checks.py`; `checks.log`.
**Labels used strictly:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`. Everything below is exact operator theory, exact positive-partition towers, or conditional bridge algebra unless explicitly labelled actual-Wilson. Actual 4D SU(2) Wilson `(R_p)`, `(UPT)`, `(CB0)/(CB1)`, the seed `E`, and the mass gap remain **OPEN**; no breakthrough claim is made.

---

## 0. Verdict at a glance

1. **Two-weight inverse theorem (`PROVED`, new).** For positive weights `v,w` on a dyadic orbit, `T f(S)=16f(S)-f(2S)`, the right inverse series `(Ug)_j=Σ_{m≥0}16^{-(m+1)}g_{j+m}` maps `X_v→X_w` boundedly **iff**
   \[
   K(v,w):=\sup_{j\ge0}\frac1{w_j}\sum_{m\ge0}16^{-(m+1)}v_{j+m}<\infty,
   \tag{0.1}
   \]
   with exact norm `||U||_{v→w}=K(v,w)` (attained by `g=v`). If also `inf_j w_j/16^j=0` (no quartic kernel in `X_w`), then `T:X_w→X_v` is bijective with bounded inverse and `||T^{-1}||=K(v,w)`. Forward norm `||T||_{w→v}=\sup_j(16w_j+w_{j+1})/v_j`. For power weights `v_j=2^{qj}`, `w_j=2^{pj}`: `K(v,w)<∞` iff `q≤p` and `q<4`, and then
   \[
   K(2^{qj},2^{pj})=\frac1{16-2^q}\qquad(q\le p,\ q<4).
   \tag{0.2}
   \]
   Thus a defect bound at exponent `q<4` converts to a residual bound at **any** `p≥q` (in particular `p=4`) with exact constant `1/(16-2^q)`; a defect exponent `q>p` never converts, and no subquartic defect bound yields a `p=0` residual.

2. **Exact logarithmic two-weight theorem and erratum to a prior report (`PROVED`).** For `v_j=16^j/(j+1)^α`, `w_j=16^j/(j+1)^β` (`α,β∈R`),
   \[
   K(v,w)<\infty\iff \alpha>1\ \text{ and }\ \beta\le\alpha-1,
   \qquad\text{and then}\qquad
   K(v,w)=\frac{\zeta(\alpha)}{16}.
   \tag{0.3}
   \]
   So a defect saving `S^4/(log S)^α` buys a residual saving `S^4/(log S)^β` **iff** exactly at most one log is lost (`β≤α-1`), and the sharp norm is `ζ(α)/16` for every admissible `β`. This proves for all `α>1` the value a prior report asserted and a prior report only bracketed/numerically checked for `α=2`; a prior report's displayed `C_*∈[1/(16(α-1)), α/(16(α-1))]` is superseded (not false, but not sharp). At `α≤1` no residual log weight exists (`K=∞`).

3. **Tower-uniformity collapse (`PROVED`).** For any tower with increments `Δ_r=G_{r+1}-G_r` and `x_r=L^{-γr}` (`L>1,γ>0`), define the uniform single-step bound `B_p:=sup_{r,S}|Δ_r(S)|/(S^p x_r)` and the full tower bound `A_p:=sup_{N>K,S}|G_N(S)-G_K(S)|/(S^p x_K)`. Then
   \[
   B_p\le A_p\le \frac{B_p}{1-L^{-\gamma}}.
   \tag{0.4}
   \]
   Both inequalities are sharp (lower: one increment, `N=K+1`; upper: same-sign geometric increments at one side). Identical statements hold for defects `TΔ_r` and `D_N-D_K`. Hence **there is no telescoping/cancellation gain across a tower**: `(R_p)` is equivalent to a uniform single-increment bound, up to the explicit factor `(1-L^{-\gamma})^{-1}`. In particular every tower has a critical exponent
   \[
   p_*:=\inf\{p\ge0:B_p<\infty\}=\inf\{p\ge0:B_p^D<\infty\}
   \tag{0.5}
   \]
   (residual and defect thresholds coincide); the set of valid exponents is `(p_*,\infty)` or `[p_*,\infty)`. Single-step defect exponent `q<4` implies residual exponent any `p≥q` through (0.2).

4. **Sharp exponent spectrum on integer torus sides, and a new `p=0` endpoint separation (`PROVED`; `COUNTEREXAMPLE` abstract positive-partition class).** Fix distinct odd integers `S_s` and `x_s=L^{-\gamma s}`. Define
   \[
   h_s(S):=\frac1{16}\mathbf 1_{S=S_s},\qquad G_r(S):=\sum_{1\le s<r}h_s(S),\qquad Z_r(S):=e^{G_r(S)},\quad F_r=0.
   \tag{0.6}
   \]
   Because `S_s` is odd, `2S>S_s` never hits an anchor, so on all positive integer sides
   \[
   D_r(S)=16G_r(S)-G_r(2S)=\mathbf 1_{S\in\{S_1,\dots,S_{r-1}\}}\in\{0,1\},
   \tag{0.7}
   \]
   each `Z_r>0`, `F_r=0` is the exact thermodynamic pressure, `G_r=o(S^4)` is canonical (indeed `G_r=0` for all `S>max_{s<r}S_s`), and `G_r` is monotone in `r`. This is a strictly stronger integer-side version of the prior report dyadic-ray repair: no negative/non-integer sides are needed.
   - For every `p0>0` choose distinct odd `S_s` with `log_3 S_s=(γ/p0)s+O(1)`. Then the tower satisfies `(R_p)` and `(R_p^D)` for every `p≥p0` with finite constants, and fails both for every `p<p0`. At `p=p0` it holds with exact upper constants `C_{p0}=1/16` (residual) and `C_{p0}^D=1` (defect) when `S_s^{p0}x_s≥1` for all `s`.
   - **`p=0` endpoint separation.** Take `S_s=3^{s^2}` (distinct odd), `x_s=3^{-s}`. Then `p_*=0` is **not attained**: `(R_p)` and `(R_p^D)` hold for **every** `p>0` (e.g. `C_1=1`, residual constant at `p=1` is `1/16`), while at `p=0` both fail at `S=S_s`, `K=s`, `N=s+1`: residual `=1/16`, defect `=1`, RHS `C·3^{-s}→0`. Hence
     \[
     \bigcap_{p>0}(R_p)\ \not\Rightarrow\ (R_0),\qquad
     \bigcap_{p>0}(R_p^D)\ \not\Rightarrow\ (R_0^D).
     \tag{0.8}
     \]
     This is new relative to the the prior campaign endpoint towers `p0∈(0,4]`: no limiting argument `p↓0` can upgrade all positive subquartic bounds to the bounded response `(R_0)` that the `(UPT)` bridge requires. Constants depend on `p` (necessarily: §2 shows no single `K(w)<∞` weight gives `p=0` at unbounded scales).

5. **Two-box seed theorem (`PROVED`) and weakened terminal bridge (`PROVED-CONDITIONAL`).** Let `ℓ0>0` be the fixed physical box of `E`, `K0` a reference depth, and `ρ_{N,K0}=G_N-G_{K0}` the canonical residual. Then for every `N≥K0`,
   \[
   |D_N(\ell_0)|\le |D_{K_0}(\ell_0)|+16|\rho_{N,K_0}(\ell_0)|+|\rho_{N,K_0}(2\ell_0)|.
   \tag{0.9}
   \]
   Consequently:
   - **(Two-box terminal response)** If `|ρ_{N,K0}(ℓ0)|≤ε` and `|ρ_{N,K0}(2ℓ0)|≤ε` for all `N≥K0`, then `E` holds at `ℓ0` whenever `|D_{K0}(ℓ0)|+17ε≤2/137`. The constant `17` is the exact norm of `ρ↦Tρ(ℓ0)` from the two-box sup norm and is sharp (opposite signs `ρ(ℓ0)=ε, ρ(2ℓ0)=-ε`).
   - **(Seed reduction under `(R_0)`)** Under `(R_0^D)` with `|D_N(S)-D_K(S)|≤C_0^D x_K` all `S`, fixing `K=K0` gives `|D_N(ℓ0)|≤|D_{K0}(ℓ0)|+C_0^D x_{K0}` for all `N≥K0`; under `(R_0)` residual bound the error is `17C_0x_{K0}`. Hence `(R_0)` collapses the infinite-family seed `E` to one finite value `D_{K0}(ℓ0)` with explicit margin: `(R_0)+(|D_{K0}(ℓ0)|≤2/137-17C_0x_{K0})\Rightarrow E`.
   - Thus `E` needs neither `(UPT)`, nor all-side `(R_0)`, nor action-class membership: only uniform response on the **two fixed boxes** `ℓ0,2ℓ0` plus a bound on one reference value `D_{K0}(ℓ0)`. This weakens the quantifiers of `(UPT)` drastically for the seed route (`(TRS_2)` below), while showing why `(R_0)` alone never gave a seed (constant-shift tower `D_r=log2` has zero two-box response but violates the reference bound).

6. **Bridge audit (`PROVED-CONDITIONAL`).** `(UPT)⇒(R_0)` uses the `w=1` (`p=0`) theorem: `||T||=17`, `||T^{-1}||=1/15`, round-trip `17/15` (not a defect-level improvement; a prior report BUG-4/a prior report credit retained). Our `p=0` tower (0.8) shows any bridge proof that delivers only arbitrary positive subquartic exponents with `p`-dependent constants cannot conclude `(R_0)` or `E`; a genuine bounded-response/uniform two-box input is essential. Actual Wilson `(R_p)`, `(UPT)`, `(CB0)/(CB1)`, `E` remain **OPEN**.

---

## 1. Proofs

### 1.1 Two-weight theorem

On a doubling orbit `O={2^jS_0}`, write `f_j=f(2^jS_0)`. `X_w` has norm `||f||_w=sup_j|f_j|/w_j`.

**Forward.** `|(Tf)_j|/v_j≤(16w_j+w_{j+1})/v_j||f||_w`, so `||T||_{w→v}≤sup_j(16w_j+w_{j+1})/v_j`. For each `j`, take `f_j=w_j`, `f_{j+1}=-w_{j+1}`, others `0`; then `||f||_w=1` and `|(Tf)_j|/v_j=(16w_j+w_{j+1})/v_j`; rows other than `j` satisfy the same upper bound, so the norm equals the sup.

**Inverse.** For `g∈X_v`, absolute convergence of `(Ug)_j=Σ_{m≥0}16^{-(m+1)}g_{j+m}` and the bound `|(Ug)_j|/w_j≤K(v,w)||g||_v` follow termwise from (0.1); `T(Ug)=g` by telescoping. `g=v` gives `Ug_j=K_j(v,w)w_j` with `K_j(v,w):=(1/w_j)Σ_m16^{-(m+1)}v_{j+m}`, so `||Ug||_w=K(v,w)` and the norm is attained. Conversely, if `U:X_v→X_w` is bounded, applying it to `g=v∈X_v` (`||v||_v=1`) gives `||Uv||_w=K(v,w)≤||U||`, so `K(v,w)<∞` is necessary for a bounded right inverse. `ker T` on the orbit is `span{16^j}`; `16^j∈X_w` iff `sup_j16^j/w_j<∞`, i.e. `inf_j w_j/16^j>0`. Thus if `inf_j w_j/16^j=0`, `T` is injective and `U` is the unique two-sided inverse on `X_w`, with exact norm `K(v,w)`. On a general doubling-closed side class with `inf_S w(S)/S^4=0`, the kernel `S^4φ(log_2 S)` (`φ` bounded 1-periodic, a prior report) is trivial and the same statement holds orbitwise with `K(w)=sup_{j,S}K_j`.

**Power specialization.** For `q<4`, `Σ_{m≥0}16^{-(m+1)}2^{q(j+m)}=2^{qj}/(16-2^q)`; dividing by `2^{pj}` gives `2^{(q-p)j}/(16-2^q)`. Sup over `j≥0` is `1/(16-2^q)` iff `q≤p`; it is `∞` for `q>p`; for `q≥4` each term is `≥` a nonzero constant and the series diverges or `16-2^q=0`. This proves (0.2) and the comparison `q≤p<4` for bijectivity (`w=S^p` injective iff `p<4`).

### 1.2 Two-weight logarithmic theorem

Set `v_j=16^j/(j+1)^α`, `w_j=16^j/(j+1)^β`. Then
\[
K(v,w)=\frac1{16}\sup_{n\ge1}n^\beta\sum_{k=n}^\infty k^{-\alpha}
=\frac1{16}\sup_{n\ge1}h_{\alpha,\beta}(n),\qquad h_{\alpha,\beta}(n):=n^\beta\sum_{k=n}^\infty k^{-\alpha}.
\tag{1.1}
\]
If `α≤1`, the inner sum diverges for every `n`; if `α>1`, `h_{\alpha,\beta}(n)∼ n^{\beta-\alpha+1}/(\alpha-1)`. Thus `β>α-1` gives `K=∞`. For `β≤α-1` and `n≥1`, `n^\beta≤n^{α-1}`, so it suffices to show
\[
n^{\alpha-1}\sum_{k=n}^\infty k^{-\alpha}\le \zeta(\alpha)\quad(n\ge1).
\tag{1.2}
\]
For `n=1` this is equality. For `n≥2`, integral comparison gives
\[
\sum_{k=n}^\infty k^{-\alpha}\le n^{-\alpha}+\int_n^\infty x^{-\alpha}dx=n^{-\alpha}+\frac{n^{1-\alpha}}{\alpha-1},
\]
hence `n^{α-1}Σ_{k=n}∞ k^{-α}≤1/n+1/(α-1)≤1/2+1/(α-1)`. Since `x↦x^{-α}` is convex and decreasing, the trapezoidal rule overestimates each integral, giving
\[
\zeta(\alpha)=1+\sum_{k=2}^\infty k^{-\alpha}\ge \int_1^\infty x^{-\alpha}dx+\frac12=\frac1{\alpha-1}+\frac12.
\]
For `n=1`, `h_{\alpha,\beta}(1)=ζ(α)`. Hence `K(v,w)=ζ(α)/16` for every `α>1`, `β≤α-1`, proving (0.3) and the exact one-log loss. (The prior report bracket is superseded; a prior report's exact value is confirmed.)

### 1.3 Tower collapse and critical exponent

Let `Δ_r=G_{r+1}-G_r`. For `N>K`, `G_N-G_K=Σ_{r=K}^{N-1}Δ_r`. The inequality `B_p≤A_p` is the case `N=K+1`. Conversely, `Σ_{r=K}^{N-1}x_r≤x_K/(1-L^{-\gamma})` gives `A_p≤B_p/(1-L^{-\gamma})`. Sharpness of the lower bound: `Δ_r` supported at one side with `N=K+1`. Sharpness of the upper bound: fix one side `S` and set `Δ_r(S)=c x_r` for `r≥1` with the same sign; then partial sums from `K` to `N-1` equal `cΣ_{K≤r<N}x_r→c x_K/(1-L^{-\gamma})`, so `A_p≥B_p/(1-L^{-\gamma})` in the limit (canonical if `c x_r` is summable in `r`, as in our finite-support tower below where each increment has a different side). The defect version is identical with `TΔ_r=D_{r+1}-D_r` and `D_N-D_K=Σ TΔ_r`.

If `B_p<∞`, then `B_{p'}<∞` for all `p'≥p` (since `S≥1`), so the valid set is an upper interval. Residual single-step bound at `p` gives defect bound at `p`: `|TΔ_r(S)|≤16|Δ_r(S)|+|Δ_r(2S)|≤(16+2^p)S^p x_r B_p`. Defect single-step bound at `q<4` gives residual bound at any `p≥q` by (0.2) applied orbitwise to `Δ_r` (each `Δ_r=G_{r+1}-G_r` is canonical, so `T^{-1}TΔ_r=Δ_r`), with constant `B_q^D/(16-2^q)`. Hence the thresholds (0.5) coincide. At log scale, if `B_{4,α}^D:=sup_{r,S}|\tildeΔ_r(S)|/(S^4 x_r(1+\log_2 S)^{-\alpha})<∞` with `α>1`, then two-weight theorem (0.3) with `β=α-1` gives `B_{4,α-1}^{res}<∞` with constant `(ζ(α)/16)B_{4,α}^D`: one full log is lost at single-increment level and hence at tower level.

### 1.4 Bump towers on integer sides and sharp spectrum

Let `S_s` be distinct odd positive integers. Set `h_s=(1/16)1_{S=S_s}`, `G_r=Σ_{s<r}h_s`, `Z_r=e^{G_r}`, `F_r=0`. For fixed `r`, `G_r` is supported on `{S_1,...,S_{r-1}}`, so `G_r(S)=0` for `S>S_{r-1}` (taking `S_s` increasing); hence `G_r/S^4→0` and `F_r=lim S^{-4}\log Z_r=0` exactly. `Z_r>0`, `G_r≥0`, canonical. Since `S_s` is odd, `2S=S_s` has no integer solution and `2S_s` is even, never another odd anchor; thus
\[
D_r(S)=16G_r(S)-G_r(2S)=\mathbf 1_{S\in\{S_1,\dots,S_{r-1}\}}
\]
on all positive integer sides. Also `ρ_{N,K}(S)=G_N(S)-G_K(S)=(1/16)\mathbf 1_{S\in\{S_K,\dots,S_{N-1}\}}` and `D_N-D_K=1_{S∈\{S_K,\dots,S_{N-1}\}}`.

**Threshold `p0>0`.** Choose `S_s` increasing odd with `log_3 S_s=(γ/p0)s+O(1)` (possible for every `p0>0,γ>0`: targets `3^{(γ/p0)s}` have spacing `→∞`, so odd rounding is eventually strictly increasing; adjust the finite initial segment by large odd values). Then `S_s^{p0}3^{-γs}∈[c_-,c_+]` with `0<c_-≤c_+<∞`. For `p≥p0`, the ratios
`|ρ|/(S^p x_K)` at any support side `S_s` with `K≤s` are `≤(1/16)/(S_s^{p0}x_s)` for `p=p0` and smaller for `p>p0`; since `S_s^{p0}x_s≥c_->0`, `(R_p)` holds with `C_p=(1/16)/c_-` (exact `1/16` if `3^{γs/p0}≤S_s` or adjust `S_s` so `S_s^{p0}x_s≥1`, e.g. round targets upward; then `C_{p0}=1/16`). Similarly `(R_p^D)` holds with `C_{p0}^D=1/c_-` (set to `1` with `S_s^{p0}x_s≥1`). For `p<p0`, at `K=N-1=s`, `S=S_s`, the ratio is `(1/16)/(S_s^p x_s)=(1/16)S_s^{-(p0-p)}·(S_s^{p0}x_s)^{-1}→∞` (since `S_s^{p0}x_s` bounded above), so both bounds fail.

**The `p0=0` tower.** Take `S_s=3^{s^2}`, `x_s=3^{-s}` (`L=3,γ=1`). Then for every `p>0`, `S_s^p x_s=3^{p s^2-s}→∞`; since the sequence has a finite positive minimum over `s≥1` (attained around `s≈1/(2p)`), `S_s^p x_s≥c_p>0` for all `s`, so `(R_p)` holds with `C_p=(1/16)/c_p` and `(R_p^D)` with `C_p^D=1/c_p`; explicitly for `p=1`, `S_s x_s=3^{s^2-s}≥1`, so `C_1=1/16`, `C_1^D=1`. At `p=0`, `S_s^0 x_s=3^{-s}→0`, so the frontier increment (`N=s+1,K=s`) has residual `1/16` and defect `1`, both exceeding any `C·3^{-s}` for large `s`. Thus (0.8). This tower is finite-support in `S` at each depth, `D_r∈{0,1}`, pressure zero, and monotone; it cannot be excluded by positivity, canonicality, bounded action, integrality, or compact side support.

---

## 2. Two-box seed bridge, E, and `(UPT)`

Recall `E`: `∃ℓ_0,K_0 ∀N≥K_0: |D_N(h;ℓ_0)|≤2/137`. The identity `D_N-D_K=Tρ_{N,K}` (`ρ=G_N-G_K`) evaluated at `S=ℓ_0` is `D_N(ℓ_0)-D_K(ℓ_0)=16ρ(ℓ_0)-ρ(2ℓ_0)`, giving (0.9). Proof of the items in §0.5 is immediate from the triangle inequality; sharpness of 17 is the extremal `ρ(ℓ_0)=ε, ρ(2ℓ_0)=-ε` on the two-box norm. Exact fractions: `2/137=0.0145985401459854`; if `ε=1/4097`, then `17ε=0.004149377593...` and `2/137-17/4097` is positive (exact table in `checks.log`); if `ε=1/1000`, margin `≈-0.002355...` is negative, so admissible two-box error must satisfy `ε≤(2/137)/17=2/2329≈0.0008587` when the reference defect is zero.

Define `(TRS_2)` (two-box terminal response): there exist `K_0,C<∞` and `x_K→0` such that for all `N≥K_0`, `|G_{K_0,A_{K_0}^W+W_{N,K_0}}(S)-G_{K_0}(S)|≤C x_{K_0}` for `S∈{ℓ_0,2ℓ_0}` (using the exact off-orbit identity of a prior report). Then `(TRS_2)+(|D_{K_0}(\ell_0)|≤2/137-17Cx_{K_0})⇒E`. This is strictly weaker in quantifiers than `(UPT)` (all tori `S` and all depths `K`, uniform KP class) and than all-side `(R_0)` (all sides `S`), and it still excludes first-order coexistence at `ℓ_0,2ℓ_0`; conversely `E` alone does not imply `(TRS_2)` (constant-shift tower `D_r=log2` has zero response and fails `E`; our `p0=0` tower with `ℓ_0=1,2`? its sides are odd anchors, choose `ℓ_0=2` to avoid anchors? It shows two-box response at fixed `ℓ_0,2ℓ_0` can hold with `D_{K_0}` bounded while all-side `(R_0)` fails; indeed for `ℓ_0=2`, `2ℓ_0=4` are never odd anchors, so `D_r(2)=D_r(4)=0` for all `r` and `E` holds at `ℓ_0=2`, while `(R_0)` fails at `S_s`). Thus `(TRS_2)` at one pair is not equivalent to `(R_0)`; it is exactly the fixed-box statement `E` needs.

`(UPT)` constants and audit. Under `(UPT)` (uniform all-torus KP representation of `A_K^W` and `A_K^W+W_{N,K}` with `||W_{N,K}||_*≤x_K`), differentiating in the perturbation and summing wrapping polymers gives `sup_S|G_{K,W}-G_K|≤C_poly x_K`; with `x_K≤A_0L^{-(a-υ)K}` this gives `(R_0)` with `C_0=C_polyA_0`, defect `(R_0^D)` with `17C_0` (or `C_polyA_0` at defect level), canonical residual in `p=0` weight `15^{-1}` factor if inverting back, and `E` directly. The `p0=0` tower proves no limit of `(R_p)` for `p>0` can substitute for this `w=1` input; by (0.2) no defect bound with any `q>0` converts to `p=0`. `(UPT)` remains `OPEN` for Wilson; its literal bare-action form is tied to the strong-coupling/tuned-coupling mismatch already flagged by a prior report (`β_K(h)≥e^{20}/2`), and the constructive path should use `(TRS_2)` or coarse-action landing.

**Consumer chain.** (i) Any proof of all-side `(R_0)` reduces `E` to evaluating `D_{K_0}(\ell_0)` at one depth with margin `17C_0x_{K_0}`. (ii) A proof of `(TRS_2)` at the two boxes `ℓ_0,2ℓ_0` with error `<2/2329` (or including reference value) directly closes `E` without `(UPT)` or `(R_0)`. (iii) At the p=4 endpoint, single-step collapse says a log gain `S^4/(log S)^α` (`α>1`) closes transfer at `s=s_max(4)` iff it is imposed at single-increment/defect level; inversion to residual loses exactly one log with constant `ζ(α)/16`, and `p0=0` shows no bootstrap down to `p=0`.

---

## 3. Red-team / adjudication ledger

| Item | Verdict | Note |
|---|---|---|
| a prior report `C_*` bracket/`γ=2` numerical monotonicity | **ERRATUM/strengthening** | Exact `K(v,w)=ζ(α)/16` for all `α>1, β≤α-1`, proved in §1.2; agrees with a prior report. |
| a prior report exact log-loss norm | **CONFIRMED** | Provided β≤α−1 two-weight form; for `β=α−1` exact ζ(α)/16. |
| prior reports `union_{K(w)<∞}X_w = union_{p<4}X_p` | **CONFIRMED as sets** | Two-weight `K(v,w)` adds non-diagonal criterion; no claim that a single large `p` replaces `p=0` at all scales. |
| a prior report `D_N∈[0,1]` dyadic-ray repair | **IMPROVED** | Our odd-anchor integer-side tower needs no non-integer `2^j,j<0` sides; `D∈{0,1}`, finite side support, exact pressure. |
| a prior report curved-log and integrality audit | **CONFIRMED/used** | Odd anchors `S_s` avoid non-integral `S_K`; integrality threshold comment respected. |
| `p=0` from all `p>0` | **COUNTEREXAMPLE (new)** | (0.8), integer-side bump tower `S_s=3^{s²}`. |
| a prior report BUG-4 `17/15` not defect-level gain | **CONFIRMED** | Defect-level transfer uses `1·C_p^D`; `17/15` is residual↔defect round trip, and `17` is the sharp two-box constant. |
| Actual Wilson 4D SU(2) | **OPEN** | No new Wilson estimate; Clay remains open. |

---

## 4. Reproducibility

`checks.py` is pure Python 3 stdlib (`fractions`, `math`), deterministic, reads no files; `checks.log` records **72 PASS / 0 FAIL**. Sections: (1) finite-window two-weight matrices and power `K(v,w)=1/(16-2^q)`, sharpness `g=v`; (2) logarithmic `ζ(α)/16` exact rational enclosures for `ζ(2),ζ(3)` plus trapezoid/Euler inequalities; (3) tower collapse constants `A_p,B_p` on explicit 3-rung towers `S_s=3^s`, thresholds `p0=1` and `p0=4` (`x_s=3^{-s}`, `3^{-4s}`), exact `(R_1)/(R_4)` constants and failure at `p=0` for the `S_s=3^{s²}` tower; (4) two-box seed arithmetic `2/137`, `17`, margins for `ε=1/4097,1/1000,2/2329`; (5) exact rational interval for `Δ(1)=log cosh1-1` and confirmation of known `p=4` constants.

**Limits.** All towers are abstract positive partition-function families on integer sides, not local 4D SU(2) Wilson measures. No actual-Wilson `(R_p)`, `(UPT)`, `(CB0)/(CB1)`, `E`, or mass-gap proof is claimed.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
