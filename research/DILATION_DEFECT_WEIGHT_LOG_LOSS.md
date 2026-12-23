# Weighted inverse dilation-defect criterion, sharp p=4 log loss, and coexistence towers

**Slot:** report (Opening 31: p=0/p<4 dilation defect and endpoint saturation; Role B1 Breach-Direct) · **Date:** 2026-12-23
**Deliverables:** this report; `checks.py` → `checks.log` (pure stdlib Python 3, exit 0); `run_all.sh`.
**Labels used strictly:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `FINITE CERTIFICATE`, `COUNTEREXAMPLE` (abstract positive-partition class unless stated), `OPEN`.

**Scope and limits.** This report is an exact operator/weight/endpoint extension of the report dilation-defect line (`report` `DILATION_DEFECT_INVERSE.md`; `report` `P0_BRIDGE_AUDIT`). Every actual-4D-SU(2)-Wilson statement below - `(R_p)` for any finite `p` including `p=0`, `(R_p^D)`, the sub-quartic terminal response `(T_p)`, `(UPT)`, `(CB0)`, `(CB1)`, the fixed-box seed `E`, terminal landing, and the mass gap - remains **OPEN**. The weighted inverse theorem is exact functional analysis on dyadic orbits; the log-loss, endpoint and coexistence-tower statements are exact algebra / abstract positive-partition counterexamples, not assertions about the actual Wilson measure. No external result is used as a 4D weak-coupling input (see §7).

---

## 0. Verdict at a glance

1. **General weighted inverse-T theorem (`PROVED`, new).** On a one-sided dyadic orbit `O={2^j S_0}_{j≥0}` put `(Tf)_j:=16f_j−f_{j+1}` and, for a positive weight `w=(w_j)`, `X_w:={f: ‖f‖_w:=sup_j |f_j|/w_j<∞}`. Define the forward ratio `R(w):=sup_j w_{j+1}/w_j` and the **inverse weight constant**
   \[
   K(w):=\sup_{j\ge0}\sum_{m\ge0}16^{-(m+1)}\frac{w_{j+m}}{w_j}.
   \tag{0.1}
   \]
   Then:
   - `T:X_w→X_w` is bounded iff `R(w)<∞`, and `‖T‖_{X_w→X_w}=16+R(w)`;
   - if `K(w)<∞`, then `T` is bijective with explicit inverse `(T^{-1}g)_j=Σ_{m≥0}16^{-(m+1)}g_{j+m}`, exact norm `‖T^{-1}‖=K(w)`, and sharp bound `‖T‖≤256 K(w)`;
   - for **every** positive weight `w_j=16^j a_j`, `T` is bijective with bounded inverse `⇔ K(w)<∞`;
   - `K(w)` is attained by `g=w` and `16+R(w)` by a one-site signed extremal, so both constants are sharp.
   For `w_j=2^{pj}`, `0≤p<4`, this recovers `(16+2^p, 1/(16−2^p))` of report. New exact examples: `w_j=16^j/j!` has `K=e/16≈0.169893` and `‖T‖=32` (`e/16` attained at `j=0`); `w_j=16^j e^{-j²}` has `K(w)=K_0=(1/16)Σ_{m≥0}e^{-m²}≈0.0866449` (exact, attained at `j=0`, `K_j→1/16`).

2. **Sharp `p=4` log-loss theorem (`PROVED`, new).** At the resonant exponent the inverse is the discrete Hardy tail operator `S:a_j↦(Σ_{m≥0}a_{j+m})_j`, and it loses exactly one logarithmic power, with sharp constant. Precisely, for every `γ∈R` the logarithmic weight `w^{(γ)}_j:=16^j(j+1)^{-γ}` has `K(w^{(γ)})=∞`: for `γ≤1` every row series diverges, and for `γ>1`
   \[
   K_j(w^{(γ)})=\frac1{16}\sum_{m\ge0}\Bigl(\frac{j+1}{j+m+1}\Bigr)^\gamma\;\ge\;\frac{j+1}{16(\gamma-1)}\longrightarrow\infty.
   \tag{0.2}
   \]
   Hence **no** power-of-log weight space makes `T` boundedly invertible at `p=4`. Pointwise, for `γ>1` and defect `g_j=16^j(j+1)^{-γ}` the canonical inverse obeys the exact sharp asymptotics
   \[
   \rho_j=\sum_{m\ge0}16^{-(m+1)}g_{j+m}=\frac{16^j}{16}\sum_{m\ge0}(j+m+1)^{-\gamma},
   \qquad
   \lim_{j\to\infty}\frac{\rho_j}{16^j(j+1)^{1-\gamma}}=\frac{1}{16(\gamma-1)}.
   \tag{0.3}
   \]
   Thus a defect bound `O(S^4/(\log_2 S)^\gamma x_K)` with `γ>1` gives a canonical residual bound `O(S^4/(\log_2 S)^{\gamma-1}x_K)` (one full log lost), with exact leading constant `1/[16(γ−1)]`, blowing up as `γ↓1`; the exact operator norm from `X_{w^{(γ)}}` to `X_{w^{(γ−1)}}` is `C_*=(1/16)sup_j (j+1)^{γ−1}Σ_{m≥0}(j+m+1)^{-\gamma}`, with `C_*≥1/[16(γ−1)]` and `C_*≤γ/[16(γ−1)]` (for `γ=2`, `C_* = C_0 = ζ(2)/16 = π²/96≈0.102808` given the numerically checked monotonicity `C_j↓1/16`; otherwise `C_*∈[1/16,1/8]`). At `γ=1` the defect `g_j=16^j/(j+1)` has **no canonical (`o(S^4)`) primitive at all**: every solution has `ρ_j/16^j=c−(1/16)H_j` with `H_j=Σ_{l=1}^j 1/l∼log j→∞`. Iterated logs lose one level per integration: `g_j=16^j/[(j+1)(\log(j+2))^r]` (`r>1`) gives `ρ_j/16^j∼[\log(j+2)]^{1−r}/[16(r−1)]`. So `p=4` reducible weights require super-log decay in `S`; no slowly varying log power works.

3. **Coexistence tower and sharp `p=4` endpoint saturation (`PROVED` abstract positive class / exact two-state algebra; `COUNTEREXAMPLE` abstract).** For a symmetric two-phase first-order coexistence model with bulk field `h` on a 4-torus of side `S`, the finite-size excess response after thermodynamic subtraction `F(h)=F_0+|h|` is
   \[
   \Delta(c)=\log\cosh c-c,\qquad c=hS^4,
   \tag{0.4}
   \]
   with `Δ(0)=0`, `Δ'(c)=tanh c−1<0`, exact bounds `|Δ(c)|≤min(c,\log 2)`; `|Δ(c)|/c` decreases from `1` (as `c↓0`) to `0`, so the `p=4` response constant is exactly `1` and is saturated by arbitrarily small fields (`|Δ(c)|≈c−c²/2`). A **coexistence tower** `G_r(2^k):=Δ(1)·1_{k≥r}`, `Z_r(S):=exp(F_rS^4+G_r(S))` (`k,r∈N_0`, sides `S=2^k`; each rung is a two-phase response at field `h_k=2^{-4k}=S_k^{-4}`, `c=1`) is a positive partition-function family with:
   - `D_N(2^k)−D_K(2^k)=Δ(1)` at `k=K−1`, `=−15Δ(1)=15(1−\log\cosh 1)≈8.4933` for `K≤k≤N−2`, `=−16Δ(1)≈9.0595` at `k=N−1`, and `0` otherwise;
   - `(R_4)` holds with `x_K=2^{-4K}` and explicit constant `C_4=10` (sharp `16|Δ(1)|≈9.0595`), while `(R_p)` **fails for every `p<4`** (at `S=2^K` the RHS `C_p2^{pK}2^{-4K}→0` but the defect is `15|Δ(1)|>8.49`);
   - at `s=2` with `L=2,a=4,υ=0` (`s_max(4)=1+a/4=2`, `Γ_4=0`) the defect at `S_K=2^K` stays `15|Δ(1)|` forever: the `p=4` volume barrier is endpoint-saturated.
   The same model proves `(T_p)`/`(FSR_p)` (hence `(UPT)`) cannot hold for any `p<4` in the class satisfying positivity, bulk factorization and first-order coexistence; any proof must exclude coexistence/non-analytic thermodynamic response.

4. **Threshold-endpoint saturation for `p∈(0,4]` (`PROVED` abstract positive class).** With `L=3,a=2,υ=1`, `Q_K=3^{K/p}`, `s_max(p)=1+1/p` and profile `G_r(S)=(1/16)·#{n<r: S=3^{n/p}}` (`S` integer torus side; on the subsequence `K` a multiple of the denominator of `p`), one has `|D_{K+1}(S)−D_K(S)|=1` at `S=Q_K` and `0` at every other integer side (including `2Q_K`; `Q_K/2` is never integral since every integral `Q_n` is an odd power of 3). Then `(R_p)` holds with `C_p=1`, `x_K=3^{-K}` at the exact threshold `s=s_max(p)`, where `Γ_p=0` and the transfer bound is a nonzero constant: **no decay holds at `s=s_max(p)`**. At `s>s_max(p)` the bound grows; at `s<s_max(p)` decay follows (`Γ_p>0`). At `p=0`, `Γ_0=a−υ=1>0` for all `s`, so there is no endpoint.

5. **Exact-orbit cancellation and canonical-vs-defect constants (`PROVED`).** For every weight with `K(w)<∞`, `T` is injective on `X_w`, so exact defect cancellation `D_N(S)=D_K(S)` on a doubling ray (equivalently `ρ∈X_w` and `Tρ=0` on that ray) forces `ρ≡0` on the ray, with no separate canonical assumption; globally `D_N=D_K` on all sides `⇔ Z_N(S)=e^{(F_N−F_K)S^4}Z_K(S)` for all `S`. Quantitative canonical inversion is exact and sharp:
   \[
   \|T^{-1}\|=K(w)\quad(\text{defect}\to\rho_{\rm can}),\qquad \|T\|=16+R(w)\quad(\rho\to\text{defect});
   \tag{0.5}
   \]
   for `p<4`, `K=1/(16−2^p)`, `16+R=16+2^p`, products `17/15, 9/7, 5/3, 3` for `p=0,1,2,3`. At `p=4` `ker T=span{S^4}` on each ray is removed only by canonical `o(S^4)` (or by any `K(w)<∞` weight), and globally canonical subtraction kills it on every ray simultaneously; exact cancellation on a single ray plus global `o(S^4)` already gives `ρ_can≡0` on that ray.

6. **`(UPT)` bridge (`PROVED-CONDITIONAL`/audit, no change in actual status).** A uniform all-torus Kotecky-Preiss polymer representation `(UPT)` with `‖W_{N,K}‖_*≤x_K≤A_0L^{-(a−υ)K}` gives `sup_S|G_{K,W}(S)−G_K(S)|≤C_x x_K`; hence `(R_0)` with `C_0=C_xA_0`, transfer `|D_N(S_K)−D_K(S_K)|≤17C_xA_0L^{-(a−υ)K}` for **all** `s`, and `E` directly. The coexistence tower shows `(UPT)` is not a consequence of positivity/bulk factorization/coarse-RG structure and excludes first-order coexistence; the abstract separations of report show `(R_0)⇏E` and `E,(R_3)⇏(R_0)`. Actual Wilson `(UPT)`, `(CB0)`, `(CB1)`, `E` remain **OPEN**.

---

## 1. Weighted dilation-defect operator: theorem and proof

### 1.1 Setup and exact algebra

Let `O={2^j S_0}_{j≥0}` (one-sided dyadic ray; the two-sided variant is commented on in §1.4). Recall from earlier working reports: with `D_r(S)=16\log Z_r(S)−\log Z_r(2S)`, `F_r=\lim_{S→∞}S^{-4}\log Z_r(S)` (assumed existent at fixed cutoff), `G_r(S)=\log Z_r(S)−F_rS^4` and `ρ_{N,K}(S)=G_N(S)−G_K(S)` (canonical, hence `ρ_{N,K}(S)=o(S^4)` along every ray), one has identically
\[
D_N(S)-D_K(S)=16\rho_{N,K}(S)-\rho_{N,K}(2S)=(T\rho_{N,K})(S).
\tag{1.1}
\]
For any positive weight `w=(w_j)_{j≥0}`, set
\[
X_w:=\{f:O\to\mathbb R:\ \|f\|_w=\sup_{j\ge0}|f_j|/w_j<\infty\},\qquad
(Tf)_j=16f_j-f_{j+1}.
\tag{1.2}
\]
Define `R(w)=sup_j w_{j+1}/w_j` (possibly `∞`) and `K(w)` by (0.1). Write `w_j=16^j a_j>0`, so that
\[
K(w)=\frac1{16}\sup_{j\ge0}\sum_{m\ge0}\frac{a_{j+m}}{a_j},\qquad
R(w)=16\sup_j\frac{a_{j+1}}{a_j}.
\tag{1.3}
\]

> **Theorem A (weighted inverse-T criterion; `PROVED`).**
> (a) `T:X_w→X_w` is bounded iff `R(w)<∞`; then `‖T‖_{X_w→X_w}=16+R(w)`.
> (b) If `K(w)<∞`, then `T` is bijective, `(T^{-1}g)_j=Σ_{m≥0}16^{-(m+1)}g_{j+m}`, `‖T^{-1}‖_{X_w→X_w}=K(w)`, and `R(w)≤16(16K(w)−1)<256K(w)`, so `‖T‖≤256K(w)`.
> (c) Conversely, suppose `w_j=16^j a_j` with `a_j>0` and `T:X_w→X_w` is bijective (equivalently `T` is onto `X_w`). Then `a_j→0` and `K(w)<∞`. Hence for **every** positive weight `w_j=16^j a_j`, `T` is bijective with bounded inverse `⇔ K(w)<∞`.
> (d) Both norm constants are attained: `‖T‖=16+R(w)` is approached/attained by a two-coordinate extremal `f_j=w_j`, `f_{j+1}=−w_{j+1}`, others `0`; `‖T^{-1}‖=K(w)` is attained by `g=w` (`‖g‖_w=1`, `(T^{-1}g)_j=K_j(w)w_j`).

**Proof.**
(a) `|(Tf)_j|/w_j≤16‖f‖_w+(w_{j+1}/w_j)‖f‖_w`, so `‖T‖≤16+R(w)`. Conversely if `R(w)=∞`, choose `j` with `w_{j+1}/w_j` arbitrarily large and `f` supported on `{j,j+1}` with `f_j=0,f_{j+1}=w_{j+1}` (`‖f‖_w=1`); then `|(Tf)_j|/w_j=w_{j+1}/w_j`, so `‖T‖=∞`. For finite `R`, the two-coordinate extremal at any `j` gives `‖Tf‖_w≥16+w_{j+1}/w_j` (row `j` gives `16+R`, row `j−1` gives `w_j/w_{j−1}=R(w_{j−1})≤R(w)<16+R(w)` if `j≥1`, and `f_{j+1}=−w_{j+1}` has weighted norm `1`); letting `j` approach the supremum yields `‖T‖=16+R(w)`.

(b) For `g∈X_w`, the series `f_j=Σ_{m≥0}16^{-(m+1)}g_{j+m}` converges absolutely because `Σ_m16^{-(m+1)}|g_{j+m}|≤‖g‖_w w_j Σ_m16^{-(m+1)}w_{j+m}/w_j≤K(w)‖g‖_w w_j`. Thus `f∈X_w`, `‖f‖_w≤K(w)‖g‖_w`, and the absolutely convergent algebra of report gives `16f_j−f_{j+1}=g_j`. Injectivity: if `Tf=0`, then `f_j=16^j f_0=w_j f_0/a_j`; `K(w)<∞` at `j=0` gives `Σ_m a_m/a_0≤16K(w)<∞`, hence `a_m→0` and `sup_j16^j/w_j=sup_j1/a_j=∞`; an element of `X_w` has finite norm, so `f_0=0`. Surjectivity and bounded inverse follow; `‖T^{-1}‖≤K(w)` from the series bound, and `g=w` gives `T^{-1}g_j=K_j(w)w_j`, whose weighted norm is `sup_jK_j(w)=K(w)`, proving equality. For the forward bound, `K(w)≥16^{-1}+16^{-2}w_{j+1}/w_j` for each `j`, so `R(w)≤16(16K(w)−1)` [the m=0 and m=1 terms alone; `Σ_m` has nonnegative terms]. Note `K(w)≥1/16`, so `16(16K−1)≥0`.

(c) Since `T:X_w→X_w` is onto and `g=w∈X_w`, there is `f∈X_w` with `Tf=w`. Put `u_j:=f_j/w_j` (`|u_j|≤‖f‖_w=:M`) and `c_j:=a_{j+1}/a_j>0`. The equation `16f_j−f_{j+1}=w_j` divided by `w_j` reads `16u_j−c_ju_{j+1}=1`, i.e. `u_j=1/16+c_ju_{j+1}`. Multiplying by `a_j` and putting `v_j:=a_ju_j` gives `v_j=a_j/16+v_{j+1}`, hence `v_j=v_0−(1/16)S_j`, `S_j:=Σ_{l=0}^{j-1}a_l`, with `|v_j|=a_j|u_j|≤Ma_j`. If `limsup_{j→∞}a_j≥ε>0`, pick `j_n→∞` with `a_{j_n}≥ε`; then `|v_0−S_{j_n}/16|≤Mε`, so the nondecreasing `S_{j_n}` is bounded, hence `S_∞<∞` and `a_j→0`, contradicting `a_{j_n}≥ε`. Thus `a_j→0`. Iterating the recurrence `M` times,
`u_j=(1/16)Σ_{m=0}^{M}∏_{i=0}^{m-1}c_{j+i}+(∏_{i=0}^{M}c_{j+i})u_{j+M+1}`.
The product telescopes to `a_{j+M+1}/a_j→0` as `M→∞`; since `|u_{j+M+1}|≤M`, we get `u_j=(1/16)Σ_{m≥0}a_{j+m}/a_j=K_j(w)`. Since `K_j(w)=u_j≤M` for every `j`, `K(w)≤M<∞`. Conversely `K(w)<∞` gives `a_m→0` (from `K_0(w)<∞`), hence injectivity as in (b), so bijectivity and the stated equivalence follow. ∎

**Remarks.**
- The factor `16+R(w)` vs `K(w)` is asymmetric exactly as in report; the forward extremal and inverse extremal are different sequences. For `w_j=2^{pj}`: `R=2^p`, `K=1/(16−2^p)`, sharp bounds `16+2^p` and `1/(16−2^p)`.
- Theorem A(c) is exact for all positive weights (no monotonicity needed); for `w_j=16^j a_j` bijectivity of `T` is equivalent to `K(w)<∞`.

### 1.2 Exact weights

| weight `w_j` | `a_j=w_j/16^j` | `R(w)` | `K(w)` | `‖T‖` | `‖T^{-1}‖` | label |
|---|---:|---:|---:|---:|---:|---|
| `2^{pj}`, `0≤p<4` | `2^{-(4−p)j}` | `2^p` | `1/(16−2^p)` | `16+2^p` | `1/(16−2^p)` | `PROVED`; report refined |
| `16^j/j!` | `1/j!` | `16` (at `j=0`) | `e/16` (sup at `j=0`) | `32` | `e/16≈0.169893` | `PROVED`; exact `Fraction` bounds |
| `16^j e^{-j²}` | `e^{-j²}` | `16` | `(1/16)Σ_{m≥0}e^{-m²}≈0.0866449` (sup `j=0`) | `≈16.000` | `≈0.0866449` | `PROVED` (`K_j≤K_0` since `2jm+m²≥m²`; `K_j→1/16`) |
| `16^j(j+1)^{-γ}`, `γ>1` | `(j+1)^{-γ}` | `16·2^{-γ}` (sup at `j=0`, `<16`) | `∞` (`K_j≥(j+1)/[16(γ−1)]`) | `<32` | `∞` | `PROVED` divergence |
| `16^j(j+1)^{-γ}`, `γ≤1` | `(j+1)^{-γ}` | `16` | `∞` (row diverges for every `j`) | `32` | `∞` | `PROVED` divergence |

For `w_j=16^j/j!`: `a_{j+m}/a_j=j!/(j+m)!≤1/m!` (each `j+i≥i`), so `K_j≤(1/16)Σ_m1/m!=e/16`, with equality at `j=0`; `R=16 sup_j1/(j+1)=16`; the `Fraction` certificate encloses `e/16` in `[0.169892614278, 0.169892614279]` (checks §1).

---

## 2. `p=4` log loss: exact Hardy-tail asymptotics and divergence

At `p=4`, `a_j=w_j/16^j` no longer decays geometrically; the inverse relation `ρ_j=Σ_m16^{-(m+1)}g_{j+m}` becomes, after dividing `g_j=16^j a_j`, `ρ_j=(16^j/16)Σ_m a_{j+m}`. The operator `S:a↦(Σ_{m≥0}a_{j+m})` is the discrete tail (Hardy) operator; each application integrates one logarithmic level.

> **Theorem B (sharp `p=4` log loss; `PROVED`).**
> 1. For every `γ∈R`, `w^{(γ)}_j=16^j(j+1)^{-γ}` has `K(w^{(γ)})=∞`; hence no logarithmic weight satisfies the inverse criterion, and `T` is not invertible on any `X_{w^{(γ)}}` (for `γ>1`, `T` is injective on `X_{w^{(γ)}}` but not onto; for `γ≤1`, the inverse series diverges at every `j`).
> 2. Let `γ>1` and `g_j=16^j(j+1)^{-γ}`. Then `g∈X_{w^{(γ)}}` with norm `1`, and its canonical inverse `ρ=T^{-1}g` (unique in `o(16^j)`) obeys
>    \[
>    \rho_j=\frac{16^j}{16}\Bigl[(j+1)^{-\gamma}+\sum_{m\ge1}(j+m+1)^{-\gamma}\Bigr],\quad
>    \Bigl|\rho_j-\frac{16^j}{16}\frac{(j+1)^{1-\gamma}}{\gamma-1}\Bigr|\le \frac{16^j}{16}(j+1)^{-\gamma},
>    \tag{2.1}
>    \]
>    and hence `lim_{j→∞}ρ_j/[16^j(j+1)^{1−γ}]=1/[16(γ−1)]`. The exact norm of `T^{-1}:X_{w^{(γ)}}→X_{w^{(γ−1)}}` is `C_*=C_*^{(γ)}:=sup_{j≥0} C_j`, `C_j:=(1/16)(j+1)^{γ−1}Σ_{m≥0}(j+m+1)^{−γ}`, satisfying
>    \[
>    \frac{1}{16(\gamma-1)}\le C_*\le\frac{\gamma}{16(\gamma-1)}.
>    \tag{2.2}
>    \]
>    For `γ=2`, `C_0=ζ(2)/16=π²/96≈0.1028084`, `C_j↓1/16=0.0625` (`NUMERICAL` monotonicity; `C_*` bracketed).
> 3. At `γ=1`, every solution of `Tρ=g` with `g_j=16^j/(j+1)` has
>    `ρ_j/16^j=c−(1/16)Σ_{l=0}^{j-1}1/(l+1)`, which tends to `−∞`; in particular no canonical (`ρ_j/16^j→0`) solution exists, and the forward series diverges. Hence even a defect bound `|D_N−D_K|≤C S^4/(\log_2 S)x_K` (γ=1) is compatible with canonical subtraction only by failure of the inverse (no `ρ_can` exists with that defect).
> 4. Iterated logs: with `g_j=16^j/[(j+1)(\log(j+2))^r]`, `r>1`, `ρ_j/16^j∼[\log(j+2)]^{1−r}/[16(r−1)]`; each tail integration lowers the log exponent by exactly `1`.

**Proof.**
1. `K_j(w^{(γ)})=(1/16)Σ_{m≥0}((j+1)/(j+m+1))^γ`. For `γ≤1` the terms have size `≥(j+1)/(j+m+1)` and the harmonic series diverges. For `γ>1`, comparison with the decreasing function `t↦((j+1)/t)^γ` gives `Σ_{m≥0}((j+1)/(j+m+1))^\gamma≥∫_{j+1}∞((j+1)/t)^\gamma dt=(j+1)/(\gamma−1)`, so `K_j≥(j+1)/[16(\gamma−1)]→∞`.
2. `T^{-1}g` is given by the convergent series (convergence since `Σ_m(j+m+1)^{-γ}<∞`). For decreasing `f(t)=t^{-\gamma}` the integral sandwich gives `∫_{j+1}∞f≤Σ_{m≥0}f(j+m+1)≤f(j+1)+∫_{j+1}∞f`, i.e.
`(j+1)^{1−\gamma}/(\gamma−1)≤Σ_{m≥0}(j+m+1)^{-\gamma}≤(j+1)^{-\gamma}+(j+1)^{1−\gamma}/(\gamma−1)`.
This proves (2.1). Dividing by `(j+1)^{1−\gamma}/(\gamma−1)` gives lower bound `1` and upper bound `1+(\gamma−1)/(j+1)→1`; hence the limit `1/[16(\gamma−1)]`. For the operator norm: `|(T^{-1}g)_j|≤‖g‖_{w^{(γ)}}Σ_m16^{-(m+1)}w^{(γ)}_{j+m}=‖g‖_{w^{(γ)}}w^{(γ)}_jK_j`; dividing by `w^{(γ−1)}_j=w^{(γ)}_j(j+1)` gives `|(T^{-1}g)_j|/w^{(γ−1)}_j≤‖g‖_{w^{(γ)}}·K_j/(j+1)=‖g‖_{w^{(γ)}}C_j`. Conversely `g=w^{(γ)}` attains row `j`, so `‖T^{-1}‖=sup_j C_j=C_*`. Bound `C_*`: `C_j≤(1/16)(j+1)^{γ−1}[(j+1)^{-\gamma}+(j+1)^{1−\gamma}/(\gamma−1)]=(1/16)[1/(j+1)+1/(\gamma−1)]≤(1/16)[1+1/(\gamma−1)]=γ/[16(\gamma−1)]`; lower bound from the limit `C_j→1/[16(\gamma−1)]`. For `γ=2`, `C_j=(1/16)(j+1)Σ_{m≥0}(j+m+1)^{-2}=(1/16)(j+1)(ζ(2)−Σ_{n=1}^{j}n^{-2})`; at `j=0`, `C_0=ζ(2)/16≈0.1028084`; `C_1=(1/8)(ζ(2)−1)≈0.0806168`; `C_2=(3/16)(ζ(2)−5/4)≈0.0740501`; and `C_j→1/16=0.0625` with exact sandwich `1/[16(\gamma−1)]≤C_j≤1/[16(\gamma−1)]+1/[16(j+1)]`. The sequence `C_j` decreases numerically toward `1/16` (`NUMERICAL` monotonicity for `γ=2`; `C_*` bracketed by exact rationals `π²/96∈[0.102807,0.102809]`; for general `γ>1`, only the two-sided bound (2.2) is claimed without monotonicity proof).
3. Solve backwards: `ρ_{j+1}=16ρ_j−g_j`; iteration gives `ρ_j=16^jc−Σ_{l=0}^{j-1}16^{j-1-l}g_l`, so `ρ_j/16^j=c−(1/16)Σ_{l=0}^{j-1}1/(l+1)`. The harmonic partial sum diverges (exact block bound `H_{2^r}≥1+r/2`, checks §2). Hence `ρ_j/16^j→−∞`; no canonical normalized residual is possible. (For `γ<1`, the operators are even worse: the forward series diverges and `ρ_j/16^j` grows like `j^{1−γ}`.)
4. Same integral comparison with `f(t)=1/[t(\log t)^r]`: `∫_j∞dt/[t(\log t)^r]=1/[(r−1)(\log j)^{r−1}]`; the sum is sandwiched between integral and integral plus first term, giving the limit `1/[16(r−1)]` for `ρ_j(\log j)^{r−1}/16^j`. ∎

**Interpretation.** `p=4` is not merely a failed constant `1/(16−2^4)=∞`; the inverse cannot be repaired by any log-power weight in a sup norm. The exact repair threshold is a defect decay faster than `S^4/\log S` in the tail-sum sense (`Σ_m g(2^mS)/16^m` convergent and canonical), and every additional power of `\log S` in the defect buys exactly one power in the residual.

---

## 3. Coexistence tower and endpoint saturation

### 3.1 Two-phase coexistence finite-size response (`PROVED` algebra; standard Peierls coexistence `PROOF SKETCH WITH GAPS`)

Consider a 4D positive local finite-range model at a first-order coexistence line (e.g. low-temperature 4D Ising on the coexistence line; `PROOF SKETCH WITH GAPS` for the realization, exact for the two-state periodic model). In the two-state approximation at bulk field `h`:
\[
Z(h,S)=e^{F_0S^4}\bigl(e^{hS^4}+e^{-hS^4}\bigr)=2e^{F_0S^4}\cosh(hS^4),
\quad F(h)=\lim_{S\to\infty}S^{-4}\log Z(h,S)=F_0+|h|\ \ (h\ne0),\ F(0)=F_0.
\]
Then with `G(h,S)=\log Z(h,S)−F(h)S^4` and `c=hS^4`:
\[
G(h,S)-G(0,S)=\log\cosh c-c=:\Delta(c).
\tag{3.1}
\]
Exact properties (`PROVED` calculus, exact rational interval checks §3):
1. `Δ(0)=0`, `Δ'(c)=\tanh c−1<0` for `c>0`, `Δ(c)→−\log2`; so `−\log2<Δ(c)≤0`.
2. `|Δ(c)|=c−\log\cosh c≤c` with equality only at `c=0`; `|Δ(c)|/c=1−(\log\cosh c)/c`; its derivative is `−[(c\tanh c−\log\cosh c)/c²]`; `c\tanh c−\log\cosh c` has derivative `c\operatorname{sech}^2c>0` and vanishes at `c=0`, so it is positive and `|Δ(c)|/c` **strictly decreases from `1` to `0`**. Hence the `p=4` response constant `1` is exact and saturated as `c↓0` (`|Δ(c)|=c−O(c²)`).
3. `Δ(1)=\log\cosh1−1=−0.5662191695…`; `|Δ(1)|∈(0.5662,0.5663)` (exact rational interval via `Fraction` Taylor bounds).

### 3.2 Coexistence tower on the dyadic ray (`PROVED` abstract positive class; `COUNTEREXAMPLE` abstract)

Let sides `S=2^k` (`k∈N_0`), cutoffs `r∈N_0`, and set
\[
G_r(2^k):=\begin{cases}\Delta(1),&k\ge r,\\ 0,&k<r,\end{cases}
\qquad
\log Z_r(2^k):=F_r2^{4k}+G_r(2^k).
\tag{3.2}
\]
Each rung at side `S=2^k` is exactly the coexistence response (3.1) at field `h_k=2^{-4k}=S^{-4}` (`c=1`). The partition functions are positive (`e^{G}\in\{1,e^{\Delta(1)}\}`), `F_r=\lim S^{-4}\log Z_r(S)` exists (extend `Z_r` arbitrarily with bounded `G` off the dyadic ray, e.g. `G_r(S)=0` for non-dyadic integer `S`), and `G_r=o(S^4)`.

For `N>K` compute `ρ_{N,K}(2^k)=G_N(2^k)−G_K(2^k)`:
- `ρ(2^k)=−Δ(1)=|Δ(1)|` for `K≤k<N`; `0` otherwise.
Hence `D_N(2^k)−D_K(2^k)=16ρ(2^k)−ρ(2^{k+1})` equals
\[
\begin{cases}
\Delta(1)&(k=K-1),\\
-15\Delta(1)=15|\Delta(1)|&(K\le k\le N-2),\\
-16\Delta(1)=16|\Delta(1)|&(k=N-1),\\
0&(\text{otherwise}),
\end{cases}
\tag{3.3}
\]
with boundary conventions if `K=0` (no `k=−1`) or `N=K+1` (middle range empty). Exact identities in `Fraction` checks §3 (with `Δ(1)` bracketed rationally; the identities are algebraic in `Δ(1)`).

**Consequences (`PROVED` in the abstract positive class).**
- **`(R_4)` holds with explicit constant.** Take `x_K=2^{-4K}` (i.e. `L=2,a=4,υ=0`), `C_4=10`. For `k=K−1`, `|Δ|2^4<10`; for `K≤k≤N−2`, `15|Δ|≤15·0.5663<8.5<10·2^{4(k−K)}` (since `k≥K`); for `k=N−1`, `16|Δ|<9.06≤10·2^{4(N−1−K)}` (if `N=K+1`, `k=K`, RHS `10`; if `N≥K+2`, RHS≥160). All other `k` zero. Thus `|D_N(S)−D_K(S)|≤10·S^4·2^{-4K}` for all `S,N≥K`.
- **`(R_p)` fails for every `p<4`.** At `S=2^K` (`k=K`, assuming `N≥K+2`), `|D_N−D_K|=15|\Delta(1)|>15·0.5662>8.49`, whereas any `(R_p)` bound with `x_K=2^{-4K}` would require `≤C_p2^{pK}2^{-4K}=C_p2^{-(4−p)K}→0`. (At `k=K-1` the same conclusion from `|Δ|>0.566` vs `C_p2^{-(4−p)(K-1)}→0`.) This is a positivity-preserving, bulk-factorized, exact-defect-algebra family; it shows no argument from positivity + bulk factorization + coarse-RG algebra alone can give `(R_p)` for `p<4`. It is not the actual Wilson measure.
- **Endpoint saturation at `s=s_max(4)=2`.** With `s=2`, `S_K=2^{(s−1)K}=2^K`; `Γ_4=a−υ−4(s−1)=4−4=0`. The transfer RHS `(16+2^4)C_4S_K^4x_K=32C_4` is constant in `K`, while `|D_N(S_K)−D_K(S_K)|=15|\Delta(1)|` stays bounded below for `N≥K+2`. Thus the volume-barrier threshold `s_max(4)` is attained with non-decaying defect: no decay theorem can hold at or above it, and at the endpoint the bound is saturated up to the explicit constants. For `s>2` the RHS `C_4S_K^4x_K=C_42^{(4s−8)K}` grows (so the bound is trivial); for `s<2`, `S_K` lies strictly below rung `K` by a linear margin for large `K`, where this tower has `D_N−D_K=0` at `S_K`, consistent with the decay `S_K^4x_K=2^{(4s−8)K}→0` forced by `(R_4)`.
- **Single-bump `p=4` saturation at residual level.** For a single coexistence torus at field `h` (`c=hS^4`), the residual-level response is `|Δ(c)|≤c` with constant `1` sharp as `c↓0`. In the tower, a cutoff change shifts one phase by `Δ(1)`, and the defect `Tρ=16ρ(S)−ρ(2S)` amplifies the bounded residual change by a factor up to `16`, giving the sharp defect-level constant `16|Δ(1)|≈9.0595` (at transition rung `k=N−1` when `N=K+1`) versus `15|Δ(1)|≈8.4933` in the bulk of the transition window. This is the concrete finite-bounded-family face of the canonical-residual vs defect-level gap at `p=4`, where no bounded `T` norm exists on `X_4` and only restricted `L^∞`-type Lipschitz bounds of factor `16+R` survive (here `R=16`, factor at most 32; the observed constants sit below it).
- **`(UPT)` impossibility in this class.** `(UPT)` would give `sup_S|G_{K,W}(S)−G_K(S)|≤C_xx_K` uniformly in `S` for perturbations `W` of norm `x_K`. The tower has response `|Δ(1)|≈0.566` at `S=2^K` for `x_K=2^{-4K}`, so `sup_S|G_W−G|/x_K≥0.566·2^{4K}→∞`; thus `(UPT)` (and any `p<4` `(T_p)`) fails in the coexistence class. Equivalently the coexistence free energy `F(h)` is non-differentiable at `h=0`, incompatible with a uniform polymer Lipschitz expansion in the perturbation. `PROVED` for the abstract tower; `PROOF SKETCH WITH GAPS` for realization by 4D Ising coexistence; not actual SU(2) Wilson.

### 3.3 Threshold-endpoint saturation for every `p∈(0,4]` (`PROVED` abstract positive class)

Fix `p∈(0,4]`, `L=3,a=2,υ=1` (`a−υ=1`), `x_K=3^{-K}`, `s_max(p)=1+1/p`, `Q_K:=3^{K/p}` (integer on the subsequence of `K` divisible by the denominator of `p` in lowest terms). Define for integer sides `S`
\[
\log I_r(S):=\frac1{16}\#\{n<r:\ S=Q_n\},\qquad
\log Z_r(S):=v_rS^4+\log I_r(S),
\tag{3.4}
\]
where the `Q_n` are taken distinct on the chosen subsequence (they are strictly increasing; if `p` is rational, restrict to `n` with `Q_n` integer, which is a linear-density subsequence). Then `Z_r(S)>0`, `F_r=v_r`, and `G_r(S)=\log I_r(S)∈[0,(r−1)/16]` is bounded for fixed `r`, hence `G_r=o(S^4)`. For `N≥K+1`, `G_N(Q_K)−G_K(Q_K)=1/16` (since `K<N`), while `G_N(2Q_K)−G_K(2Q_K)=0` (no `Q_n=2Q_K` since every integral `Q_n` is an odd power of 3). No integer side `S` satisfies `2S=Q_K` either, so `D_N(S)−D_K(S)` vanishes at every integer side other than `Q_K`. Thus
\[
D_N(Q_K)-D_K(Q_K)=16·\frac1{16}=1,\qquad
D_N(2Q_K)-D_K(2Q_K)=0.
\tag{3.5}
\]
Check `(R_p)` with `C_p=1`:
- at `S=Q_K=3^{K/p}`: RHS `1·Q_K^p3^{-K}=3^{p·K/p}3^{-K}=1` ⇒ holds with equality;
- elsewhere LHS `=0` ⇒ holds.
At `s=s_max(p)`: `Γ_p=a−υ−p(s−1)=1−p·(1/p)=0`, and `(R_p)` holds with `C_p=1` while `|D_{K+1}(Q_K)−D_K(Q_K)|=1` for every admissible `K`. The transfer bound `(16+2^p)C_pL^{−Γ_pK}=16+2^p` is constant and is saturated in order (`1` vs `16+2^p`), so no decay can be obtained at the endpoint. For `s<s_max(p)`, `Γ_p>0` and the report transfer argument gives decay at rate `L^{−Γ_pK}`; for `s>s_max(p)`, the same `(R_p)` profile holds but `Γ_p<0` and the RHS grows. At `p=0`, `Γ_0=a−υ=1>0` for all `s` and `(R_0)` with `x_K=3^{-K}` forces `|D_N(Q_K)−D_K(Q_K)|≤C_03^{-K}→0`, so this profile violates `(R_0)` (as noted in report) and there is no finite `s_max(0)`.

**Status:** exact algebra and explicit positive partition family (`PROVED` in abstract positive class). Not a counterexample to actual Wilson; actual Wilson `(R_p)`/`(CB0)` remain `OPEN`.

---

## 4. Exact-orbit cancellation and canonical vs defect constants

### 4.1 Exact-orbit criterion at general weight

> **Theorem C (exact-orbit cancellation; `PROVED`).** Let `K(w)<∞` and let `O` be a doubling ray `{2^jS_0}`.
> (a) If `ρ:O→R` lies in `X_w` and `Tρ=0` on `O`, then `ρ≡0` on `O`.
> (b) Consequently, if `D_N(S)=D_K(S)` on all `S∈O` and `ρ_{N,K}∈X_w`, then `ρ_{N,K}≡0` on `O`; in particular `Z_N(S)=e^{(F_N−F_K)S^4}Z_K(S)` for every `S∈O`, and the finite-size excess is RG-invariant on `O`.
> (c) Conversely `ρ_{N,K}≡0` on `O` implies `D_N=D_K` on `O`.
> (d) Quantitative: if `|D_N(S)−D_K(S)|≤C\,w(S)\,x_K` on `O` and `K(w)<∞`, then `|ρ_{N,K}(S)|≤C\,K(w)w(S)x_K` for all `S∈O`; if `|ρ_{N,K}(S)|≤Cw(S)x_K`, then `|D_N−D_K|≤(16+R(w))Cw(S)x_K`. Both constants are sharp (`g=w` and the signed two-coordinate extremal); for `w_j=2^{pj}`, `p<4`, they are `1/(16−2^p)` and `16+2^p`.

Proof: (a) is injectivity in Theorem A(b). (b) If `ρ_{N,K}∈X_w` (e.g. any canonical `o(S^4)` residual with `w` sub-quartic or any polynomial weight) then `Tρ=0` gives `ρ=0`; `ρ=0` gives the identity `Z_N=e^{(F_N−F_K)S^4}Z_K`. (c) immediate. (d) series bound and triangle inequality; sharpness as in §1. ∎

**At `p=4` specifically (`PROVED`).** On `X_4` with `w_j=16^j= (2^j)^4`, `ker T=span{S^4}`: every solution of `Tρ=0` on a ray is `ρ(S)=cS^4` (since `f_{j+1}=16f_j`). Hence exact defect cancellation `D_N=D_K` on a ray implies `ρ_{N,K}(S)=c(O)S^4` on that ray; global canonical subtraction `G_r(S)=\log Z_r(S)−F_rS^4=o(S^4)` as `S→∞` along the ray forces `c(O)=0` on every ray. So exact defect cancellation on **all** sides, or on a single ray provided `G_r=o(S^4)` globally (so the ray restriction has `c=0`), forces `ρ_can=0` on that ray and hence the exact orbit identity. The orbit-constant ambiguity of report arises only for non-canonical `Δ` not tied to `F_r` (or if one assumes `o(S^4)` only on a different ray.

**Canonical residual-level vs defect-level constants table (`PROVED`).**

| `p` | `16+2^p = ‖T‖` (`(R_p)⇒(R_p^D)`) | `1/(16−2^p)=‖T^{-1}‖` (`(R_p^D)⇒(R_p)`) | product | endpoint `s_max(p)` (`a=2,υ=1`) |
|---:|---:|---:|---:|---:|
| 0 | 17 | 1/15 = 0.0666667 | 17/15 | ∞ (`Γ_0=1>0` all `s`) |
| 1 | 18 | 1/14 = 0.0714286 | 9/7 | 2 (`s_max=1+1`) |
| 2 | 20 | 1/12 = 0.0833333 | 5/3 | 3/2 |
| 3 | 24 | 1/8 = 0.125 | 3 | 4/3 |
| 4 | 32 | ∞ (kernel `S^4`; log loss) | ∞ | 5/4 |

(The `a=2,υ=1` endpoint table; for `a=2,υ=1/10` the values are `59/40, 49/30, 39/20, 29/10, ∞` from report.) Note the product `‖T‖‖T^{-1}‖` is not a sharp constant for the identity but measures the condition number of the defect/residual equivalence; for `p=0`, `17/15` is exactly the loss of the two implication constants combined.

---

## 5. The `(UPT)` bridge: exact quantifiers, constants, and what coexistence changes

Recall report: `(UPT)` is the existence of `a>0`, `θ<∞`, `ρ_0>0` (independent of `K,N,S,h` on the tuned family) such that for every depth `K`, fine depth `N≥K`, and admissible coarse torus side `M=SL^K`, both `A_K^W` and `A_K^W+W_{N,K}` admit a Kotecky-Preiss polymer representation with activity norm `≤θ` and `‖W_{N,K}‖_*≤x_K≤ρ_0` in the same norm. Then:

1. **`(UPT)⇒(R_0)` with explicit constant (`PROVED-CONDITIONAL`).** Differentiating `log Z_{K,A+tW}` at `t∈[0,1]` and summing only wrapping polymers gives `sup_S|G_{K,W}(S)−G_K(S)|≤C_{\rm poly}‖W‖_*≤C_{\rm poly}x_K` uniformly in `S`. Combined with `x_K≤A_0L^{-(a−υ)K}` this is `(R_0^D)`/`(R_0)` with `C_0=C_{\rm poly}A_0`. The weighted theorem then gives no further loss for the direct defect transfer (`|D_N−D_K|≤C_{\rm poly}A_0L^{-(a−υ)K}`), and canonical residual `|ρ_{\rm can}|≤C_{\rm poly}A_0L^{-(a−υ)K}/15` if one routes through `p=0` inversion; transfer at `S_K=L^{(s−1)K}` gives `|D_N(S_K)−D_K(S_K)|≤17C_{\rm poly}A_0L^{-(a−υ)K}` for **all** `s` (and directly `C_{\rm poly}A_0L^{-(a−υ)K}` if one avoids the triangle factor 17 by keeping the defect-level estimate).
2. **`(UPT)⇒E` directly (`PROVED-CONDITIONAL`).** The reference KP expansion itself gives `|D_K(ℓ_0)|≤C M_0^3e^{-caM_0}` at fixed physical `ℓ_0` as `K→∞`, so the seed `E` follows without transfer (report).
3. **`(UPT)` is strictly stronger than `(R_0)` and than `(CB0)`/`(UCA)`.** report gave abstract positive examples of `(R_0)` with `E` failing and of `E+(R_3)` with `(R_0)` failing; the coexistence tower of §3.2 satisfies `(R_4)` but fails `(R_0)` and `(T_p)/(UPT)` for all `p<4`. Thus no combination of positivity, bulk factorization, exact defect algebra, or fixed-box terminal landing implies `(UPT)`.
4. **What would have to be shown for actual Wilson (`OPEN`).** Either (i) a `K,N,S`-uniform polymer/KP representation of the exact non-Wilson coarse action `A_K^W` and its perturbations `W_{N,K}` (report `(UPT)`; actual `W_{N,K}≠0`, exact `B^{N-K}A_N^W−A_K^W` contains higher-plaquette terms, and `β_K(h)≥e^{20}/2` grows, so bare Wilson is not in a fixed strong-coupling class), or (ii) an independent `(R_p)` estimate for `p<4` at defect level (then Theorem C gives the canonical residual with explicit constant `1/(16−2^p)`), or (iii) `(CB0)/(CB1)` directly giving `E` without `(R_p)`. None exists; all remain `OPEN`. The coexistence tower shows that any such proof must use a Wilson-specific analytic property (e.g. absence of first-order coexistence / uniqueness / differentiability of `F(h)`), not generic statistical-mechanics positivity.

---

## 6. Answer to the Opening-31 target and exact obstructions

| Target angle | Result | Status |
|---|---|---|
| Inverse dilation-defect `T` theorem | Weighted Theorem A: bounded iff `R<∞`, norm `16+R`; bijective with bounded inverse iff `K(w)<∞` (all positive weights `w_j=16^j a_j`), `‖T^{-1}‖=K(w)`; recovers report `16+2^p, 1/(16−2^p)` | `PROVED` |
| Inverse `T` weight criterion `K(w)<∞` | Exact criterion (0.1); sharp attained constants; closed-form examples `16^j/j!` (`e/16`), `16^j e^{-j²}` (`≈0.0866449`), logarithmic weights (`∞`) | `PROVED` |
| `p=4` log loss | No log-power weight invertible; exact sharp asymptotics `1/[16(γ−1)]` for residual from `S^4/(\log_2S)^γ` defect; one log lost; `γ=1` no canonical primitive; iterated logs lose one level each | `PROVED` |
| Slowly varying weights | `w_j=16^j a_j` with `a_j` decreasing: bijective iff `K<∞`; all `(j+1)^{-γ}`, `(\log(j+1))^{-γ}`, stretched `exp(-j^β)` (`β<1`) have `K=∞`; `exp(-j^β)`, `β>1`, and `1/j!` have `K<∞` | `PROVED` (examples) |
| Coexistence towers | Explicit dyadic tower `G_r(2^k)=Δ(1)1_{k≥r}`: `(R_4)` with `C_4=10`, `x_K=2^{-4K}`; fails `(R_p)` for all `p<4`; fails `(UP T)`/`(T_p)`; endpoint `s=2` saturated | `PROVED` abstract; `COUNTEREXAMPLE` abstract |
| `(UPT)` bridge | Exact quantifiers/constants; `(UPT)⇒(R_0)⇒` transfer all `s` and `(UPT)⇒E`; coexistence tower shows incompatibility with first-order coexistence; actual `(UPT)` `OPEN` | `PROVED-CONDITIONAL`/audit |
| Endpoint saturation | For every `p∈(0,4]`, `(R_p)` holds at `s=s_max(p)` with `C_p=1` while defect `=1`: no decay at endpoint; `p=0` has no endpoint | `PROVED` abstract |
| Exact-orbit cancellation | `Tρ=0, ρ∈X_w, K(w)<∞ ⇒ ρ=0` on ray; canonical `o(S^4)` kills `p=4` kernel on every ray; exact orbit identity `Z_N=e^{(F_N−F_K)S^4}Z_K`; single-ray version | `PROVED` |
| Canonical residual vs defect constants | Exact sharp `K(w)` and `16+R(w)`; table `17/15, 9/7, 5/3, 3` for `p=0..3`; at `p=4` no finite constant (log loss), finite-family Lipschitz constant 16 appears in coexistence tower | `PROVED` |

**Obstructions isolated.**
1. **Actual-Wilson obstruction unchanged:** no available analytic estimate supplies a defect bound `|D_N−D_K|≤C^D S^p x_K` with finite `p<4` (Smith Prop. 4.32(d) is volume-exponential `C_B(S,h)e^{32E_*S^4}`; report/37 audits find no new 4D weak-coupling input). Weighted Theorem A now says exactly what any such estimate would buy, with no hidden kernel loss.
2. **`p=4` endpoint obstruction:** at `p=4` no logarithmic weight satisfies `K(w)<∞`; a defect bound at log scale loses one log inevitably (Theorem B). This is an exact obstruction to any attempt to get `o(S^4)` residuals from `O(S^4/\log S)` estimates without an extra log; in particular proving a `p=4`-scale bound with a single log loss cannot yield canonical `o(S^4)` unless the defect is at least `o(S^4/\log S)` in the tail-summation sense.
3. **Coexistence obstruction to `(T_p)/(UPT)`:** any generic proof from positivity/bulk factorization/RG algebra fails at the two-phase coexistence tower; Wilson-specific non-coexistence/analyticity (or strong-coupling polymer control) is load-bearing.
4. **Threshold obstruction:** for every `p∈(0,4]` the transfer exponent threshold `s_max(p)` is exact: at equality the defect can stay `O(1)` while `(R_p)` holds; no `ε`-improvement of the endpoint is possible from `(R_p)` alone.

---

## 7. Integration with verified external survey (report) and credit

report's verified survey (`[internal archive]`, snapshot 2026-12-23 04:20Z; 97 PASS checks) found **no external result** that closes any actual-Wilson input for Opening 31:
- **Clay/KITP/OpenAI/Alpöge-Sussman/Shoal:** existence only; OpenAI October package (`yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6`, Apache-2.0) proves no unique infinite-volume limit and no mass gap; Alpöge-Sussman (`ethanwsussman/Yang--Mills-LLM-experiment`, no license - cite only, do not copy) is SU(2), subsequential, one observable, no gap; Shoal `shoal/yang-mills-mass-gap` issues #8 (V-2), #11 (V-5) are verification/statement-fidelity; none supplies `(R_p)`, `(UPT)`, `(CB0)`.
- **rStation forced-Hessian claims (#11 `β_W<9/56`, #2 `β_W<1/8`, #4 purity `1/69`, #10 Dobrushin `1/9`, #19 Kogut-Susskind):** AI-generated, unrefereed, no explicit licence (cite URLs, do not copy); all are fixed-spacing strong-coupling/LSI/purity statements, not weak-coupling RG defect estimates. They neither imply nor refute `(R_p)/(UPT)`; our weighted theorem shows strong-coupling LSI/Bakry-Émery bounds cannot substitute for a sub-quartic defect estimate (different objects: Hessian gap vs dilation-defect tail `K(w)`).
- **Conditional reductions (Smith Zenodo 24094979; One Cube/Hexagon `2610.00341v7`; v4 six-author preprints; da Silva Jr Zenodo 25508176 MIT; SYLforge; Rémondière Zenodo 24287758 CC-BY-4.0; Maloney Zenodo 24628312 CC-BY-4.0; George Zenodo 23227070 CC-BY-4.0; arhancanli no-licence; Agience/entroptics Apache-2.0 code/CC-BY-4.0 paper):** all have open seeds/inputs; no 4D weak-coupling seed; useful only as constant/method comparators (e.g. one-box/purity thresholds), none changes `OPEN`.
- **Goldstein-Guevara `marikgoldstein/qed3-mass-gap` (Apache-2.0; 3D abelian Higgs, full Lean, no hypotheses):** genuine 3D gauge-Higgs mass-gap formalization, not 4D pure YM; only method/infrastructure comparison. **Francescato 3D SU(2)** (Hexagon `2612.00919v3`, `2612.03348v2`, CC-BY-4.0): 3D computer-certificate transfer gap, not 4D. **Misumi arXiv:2612.00849**: R²×T² 't Hooft flux, not R⁴. **Piazza-Shen arXiv:2610.35286** (2D LSI all couplings), **Shen arXiv:2611.39042** (anisotropic semi-strong), **Nissim arXiv:2510.22788** ('t Hooft regime): not 4D weak-coupling RG defect.
- **bharathsrivats/fisher-lorentz-formalization** (Apache-2.0), **ColinBundschu/mass-gap** (Apache-2.0), **scottnarmstrong/yang-mills-informalization** (Apache-2.0), **hairer/humanise-yang-mills** (CC-BY-4.0), **AIdevsmartdata/yang-mills-lean-statement** (Apache-2.0), **Cohen "One phase or many?"**: statement-fidelity/strong-coupling templates only.
- **Full-claim floods (Eriksson Programme AGPL-3.0, Wirkung v2.2.4, umpolungfish, FujoJTOP etc.) and tensor-geometry/TRG papers:** no bearing (`CLAIMED`/`NO-BEARING`); not used.
- **Credit for internal inputs:** report (`DILATION_DEFECT_INVERSE.md`: exact `p<4` inverse, sharp `16+2^p`, `1/(16−2^p)`, `p=4` resonance), report (`P0_BRIDGE_AUDIT`: canonical normalization, `(UPT)`, `(R_0)` vs `E` separations), report (`P0_BYPASS`: first-order coexistence `O(1)` response at `h=O(S^{-4})`), `STATUS.md`/`RESULTS.md` route map, report verified survey. External sources credited above with URL/DOI/licence; unlicensed sources (Alpöge-Sussman, rStation, arhancanli, Yi Yu 25530047, Cohen) are cited only, no files copied.

---

## 8. Reproducibility

All checks are pure-stdlib Python 3 (`fractions`, `math`, `decimal`), no third-party packages, no file reads, deterministic:

```sh
cd [internal archive]
python3 checks.py > checks.log
```

`checks.py` sections: (1) finite-window `T` matrices, exact `p<4` constants, factorial and Gaussian weights, exact rational bounds for `e/16`; (2) Hardy-tail `p=4` log-loss exact `Fraction` partial sums, integral sandwich, `ζ(2)` enclosures, harmonic divergence and canonical non-existence; (3) exact rational enclosure of `Δ(1)=\log\cosh1−1`, coexistence tower defects `Δ, −15Δ, −16Δ`, `(R_4)` constant 10, `(R_p)` failure for `p<4`, endpoint `s=2`; (4) threshold-endpoint profile `(R_p)` at `s=s_max(p)` with `C_p=1` and defect `=1`; (5) exact-orbit kernel/canonical checks and canonical-vs-defect constants table. Every PASS certifies the explicit finite/rational identity or bounded inequality printed; transcendental values are enclosed by exact rational interval arithmetic.

**Limits.** No 4D Wilson Monte Carlo, no new analytic estimate for actual Wilson, and no proof of `(R_p)` (`p<4`), `(UPT)`, `(CB0)/(CB1)`, `E`, or the mass gap is claimed. The coexistence/tower statements are abstract positive-partition or two-state algebra unless explicitly labelled; all actual-Wilson statements remain `OPEN`.

*End of report report.*

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
