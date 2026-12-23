# report - E1 Exploit-Recent, Opening 31: exact weighted dilation-defect inverse, p=4 log loss, and endpoint-saturated towers

**Slot:** report (E1 Exploit-Recent, Opening 31) · **Date:** 2026-12-23

**Labels used strictly:** `QUOTE`, `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`. Nothing below proves a new statement about the actual 4D SU(2) Wilson measure beyond algebraic/operator identities, conditional reductions, exact finite-certificate arithmetic and **abstract partition-function-family / solvable-model** counterexamples. **Actual-Wilson `(R_p)` for `p<4` (including `p=0`), `(T_p)`, `(CB0)/(CB1)`, `(UPT)`, the fixed-box seed `E`, and the mass gap all remain `OPEN`. No breakthrough claim is made.**

---

## 0. Verdict at a glance

1. **Exact weighted dilation-defect inverse theorem (`PROVED`, new).** On a dyadic orbit `S_j=2^j S_0` with positive weight `w=(w_j)_{j≥0}`, let `X_w={f: ‖f‖_w:=sup_j |f_j|/w_j<∞}`, `(Tf)_j=16f_j−f_{j+1}`, and define
   \[
   M(w):=\sup_{j\ge0}\frac{w_{j+1}}{w_j}\in[0,\infty],\qquad
   K(w):=\sup_{j\ge0}\sum_{m\ge0}16^{-(m+1)}\frac{w_{j+m}}{w_j}\in[1/16,\infty].
   \tag{0.1}
   \]
   Then:
   - `T:X_w→X_w` is bounded iff `M(w)<∞`, and then `‖T‖_{X_w→X_w}=16+M(w)` (`PROVED`);
   - if `K(w)<∞`, then `T` is bijective with explicit inverse `(T^{-1}g)_j=Σ_{m≥0}16^{-(m+1)}g_{j+m}` and exact norm
     \[
     \|T^{-1}\|_{X_w\to X_w}=K(w);
     \tag{0.2}
     \]
   - for `M(w)≤16` the converse holds: `K(w)=∞` implies `T` is not bijective (`PROVED`, §1.2); so on all weights with single-step ratio at most `16` the exact criterion is **`K(w)<∞`**;
   - the usual weights `w_j=2^{pj}` recover `K=1/(16−2^p)` (`p<4`) and `K=∞` (`p≥4`); **`M(w)=16` alone is not the criterion**: `w_j=16^j/j!` has `M=16` and finite `K` (bijective; norm bound `K_0<1/4` certified), while `w_j=16^j/(j+1)` has `M=16` (approached) and `K=∞` (row sums `≥(j+1)/32→∞`) (`PROVED`/`FINITE CERTIFICATE`).
2. **Slowly-varying endpoint dichotomy (`PROVED`, new).** Let `L(j)>0` be slowly varying (in the Karamata/Potter sense; e.g. any positive sequence with `L(j+m)/L(j)→1` for each fixed `m` and a Potter bound `L(j+m)/L(j)≤C_ε(1+m)^ε` for every `ε>0`).
   - For every `0≤p<4`, `w_j=2^{pj}L(j)` has `K(w)<∞`; indeed `K_j(w):=Σ_m16^{-(m+1)}w_{j+m}/w_j→1/(16−2^p)` as `j→∞` (`PROVED`). Thus sub-quartic `p<4` inversion is **stable under arbitrary positive slowly-varying multiplicative weights**, with asymptotic constant `1/(16−2^p)` unchanged.
   - At `p=4`, **every** positive slowly-varying `L` gives `w_j=16^jL(j)` with `K(w)=∞`: for fixed `M`, `liminf_j K_j(w)≥(M+1)/16`, hence `K=∞` (`PROVED`). Thus there is **no `p=4` log/slowly-varying gain**: no weight of the form `S^4×`(slowly varying) admits the bounded inverse on `X_w`. Certified rational check with the slowly-varying harmonic sequence `L(j)=H_{j+1}`: `K_j<1` (p=0..3) and `K_j≥21/16` (p=4) (`FINITE CERTIFICATE`).
3. **Exact `p=4` canonical range theorem (`PROVED`, new), sharpening the `p=4` resonance of report.** Let `Z={f: f_j/16^j→0}` (the canonical residual space, norm `‖f‖_4=sup_j|f_j|/16^j`). Then `T:Z→X_4` is bounded and injective, and
   \[
   T(Z)=\Bigl\{g\in X_4:\ \sum_{j\ge0}16^{-j}g_j\ \text{converges}\Bigr\},
   \qquad
   (T^{-1}g)_j=\sum_{l\ge j}16^{-(l+1)}g_l=\sum_{m\ge0}16^{-(m+1)}g_{j+m}.
   \tag{0.3}
   \]
   Thus a `p=4` defect admits a canonical residual **iff** its 16-adic series converges; `T^{-1}:T(Z)→Z` is unbounded (`g_l=16^l` on `0≤l≤J` has `‖g‖_4=1`, `ρ_0=(J+1)/16→∞`), and on finite windows the weighted row sums are exactly `L/16` (`PROVED`; exact `Fraction` checks `J=0..20`, matrices `J≤8`).
4. **Exact one-log-power loss at `p=4` (`PROVED`, new).** Fix `α>1` and suppose `|g(S)|≤C S^4/(\log_2 S)^α` for all `S≥2` on an orbit. Then the forward series converges absolutely and, with `M:=\log_2 S≥1`,
   \[
   |\rho(S)|\le \frac{C}{16}S^4\Bigl(M^{-α}+\frac{M^{1-α}}{α-1}\Bigr)
   \le \frac{C}{16}\Bigl(1+\frac1{α-1}\Bigr)\frac{S^4}{(\log_2 S)^{α-1}},
   \tag{0.4}
   \]
   with exact asymptotic constant `1/(16(α−1))`: the positive sequence `g_j=16^j/(j+1)^α` has `ρ_j=16^j/16·Σ_{m≥0}(j+m+1)^{-α}∼\frac{1}{16(α-1)}\frac{16^j}{(j+1)^{α-1}}` (`PROVED`). Therefore the log-loss exponent shift is **exactly one power**, `α→α−1`, for every `α>1`, and no better shift holds. For `0<α≤1`, the positive defect `g_j=16^j/(j+1)^α` has divergent 16-adic series and hence **is not in `T(Z)`** (no canonical residual exists); `α=1` is the harmonic boundary (`H_{2^m}>m/2`, certified). Exact telescoping `α=2` example: `g_j=16^j/((j+1)(j+2))`, `ρ_j=16^j/(16(j+1))`, `Tρ=g` verified exactly for `j=0..40`.
5. **Arbitrary-growth positive tent/coexistence towers: endpoint saturation (`PROVED` algebra; `COUNTEREXAMPLE` in the abstract positive partition-function class).** Generalize the report `p=4` tower: on the pairwise-disjoint dyadic orbits `O_k={2^j3^k}`, put `h^{(k)}(2^j3^k)=3^{-k}\min(j,L_k-j)` for `0≤j≤L_k` (zero otherwise) with **any even** `L_k≥2`; set `u_k(S)=S^4h^{(k)}(S)`, `f_N(S)=\log I_N(S)=Σ_{k=1}^{N-1}u_k(S)`, `log Z_N=f_N` (`I_N>0`, pressure `F_N=0`). Then `(R_4^D)` holds uniformly with the **same universal constant `C_D=16`** (`|T u_k(S)|≤16S^4 3^{-k}`), yet at the tent peak `S=2^{L_K/2}3^K`,
   \[
   \frac{|\rho^{\rm can}_{K+1,K}(S)|}{S^4 3^{-K}}=\frac{L_K}{2},
   \tag{0.5}
   \]
   which is **arbitrarily large** (`L_K=2K` recovers report's ratio `K`; `L_K=2K^2` gives `K^2`; `L_K=2·4^K` gives `4^K`). Hence no universal modulus of divergence at `p=4` exists: the defect bound `(R_4^D)` with `C_D=16` can coexist with residual blow-up at any prescribed rate. A log-tent with `L_k=2·3^{⌊k/2⌋}` satisfies the **pointwise** defect bound `|δ(S)|≤C_0 S^4/(\log_2 S)^2` (uniform exact bound `C_0≤8192/25≈327.68`; certified max `223.004` for `K≤6`) while `|\rho(S)|(\log_2 S)^2/S^4≥3^{K/2}→∞` for even `K=2,4,6`; it also achieves the sharp one-log-loss scale `|\rho|\log/S^4≥1` at those peaks, matching (0.4). All are abstract positive partition-function families, **not** local lattice gauge models and **not** SU(2).
6. **Coexistence saturation and the `(UPT)` bridge (verified/integrated; `OPEN` for actual Wilson).** (a) In the local reflection-positive gauge first-order class of earlier working reports (not SU(2)), a gauge-invariant local plaquette perturbation `δ_K∼M_K^{-4}` gives `O(1)` response `log cosh 1−1=−0.5662191695…` while `S_K^p x_K→0` for **all `p<4` simultaneously**; exact exponents at `s=3/2,a=2,υ=1/10,L=3`: `S_K^p x_K=3^{(p/2-2)K}`, exponents `-2,-3/2,-1,-1/2,0` for `p=0,1,2,3,4`, and `x_K=3^{-2K}≤3^{-(19/10)K}`; `s=3/2>s_{\max}(4)=59/40` (`FINITE CERTIFICATE`, `COUNTEREXAMPLE` in the first-order class; not SU(2)). (b) The uniform all-torus polymer-tail hypothesis `(UPT)` of report gives residual `(R_0)` with `C_0=C_{\rm poly}A_0`; the weighted theorem (w≡1: `‖T‖=17`, `‖T^{-1}‖=1/15`) converts this to defect `(R_0^D)` with `C_0^D=17C_0` and, conversely, defect constant `C_0^D` to canonical residual `C_0^D/15`. `(UPT)` also gives `E` directly and is strictly stronger than `(CB0)` and `(UCA)`; `(CB0)` as written does not imply `(R_0)` (report abstract countermodel). The coexistence/tent towers show why a uniform all-torus unique-phase/mixing class is load-bearing; no p=4 defect-level bridge exists (by Theorems 1-4). `(UPT)` itself is `OPEN`.
7. **Exact-orbit cancellation (`PROVED`, integrated with weighted theorem).** On the canonical class and a doubling-closed side set, `D_N(S)=D_K(S)` for all `S` ⇔ `ρ^can_{N,K}≡0` ⇔ `Z_N(S)=exp((F_N−F_K)S^4)Z_K(S)` for all `S` (earlier working reports); additionally, because `ρ^can=o(S^4)` kills the quartic kernel `cS^4` orbit-by-orbit, exact defect cancellation on **any single unbounded dyadic orbit** already forces `ρ^can=0` on that orbit. Exact orbit does not bound `D_K` itself (critical 1D Ising toy `D=log2`; report abstract `Z_r=e^{\log2/15}` fails `E` while `(R_0)` holds with `C_0=0`). For any weight with `K(w)<∞`, `ker(T|X_w)={0}`, so exact defect cancellation within `X_w` forces zero residual (`PROVED`).
8. **Bottom line for Opening 31.** The endpoint `p=4` is now saturated in three independent senses: (i) **weight criterion**: `K(w)=∞` for every slowly-varying factor at `p=4`, while `K(w)<∞` and `1/(16−2^p)` survives all slowly-varying factors for `p<4`; (ii) **range criterion**: canonical solvability at `p=4` is exactly convergence of the 16-adic defect series; α>1 polynomial-log losses give one-log-power loss with sharp constant and α≤1 positive defects have no canonical solution; (iii) **power/positivity**: positive partition-function towers with universal `(R_4^D)` constant `16` give arbitrarily fast residual blow-up (and log-tent towers show the squared-log defect bound cannot control squared-log residual). For actual 4D SU(2) Wilson, **every** sub-quartic residual/defect bound, terminal response `(T_p)`, `(CB0)/(CB1)`, `(UPT)` and seed `E` remain OPEN; no new Wilson estimate is obtained.

---

## 1. Weighted dilation-defect operator: exact criterion, norms and counterexamples

### 1.1 Objects

Fix an orbit `S_j=2^jS_0`, `j≥0`, and a positive weight `w_j>0`. Write `f_j=f(S_j)`. With `(Tf)(S)=16f(S)-f(2S)` and `(Tf)_j=16f_j-f_{j+1}`, the exact identity from earlier working reports is
\[
D_N(S)-D_K(S)=T\rho^{can}_{N,K},\qquad \rho^{can}_{N,K}(S)=G_N(S)-G_K(S),\quad G_r(S)=\log Z_r(S)-F_rS^4,
\]
on every orbit, with `ρ^can=o(S^4)`. The weight space `X_w` has norm `‖f‖_w=sup_j|f_j|/w_j`.

### 1.2 Theorem A (weighted inverse; `PROVED`)

> **Theorem A.** Let `w_j>0`, `M(w)` and `K(w)` as in (0.1).
> 1. `T` maps `X_w` boundedly into itself iff `M(w)<∞`; then `‖T‖_{X_w→X_w}=16+M(w)`.
> 2. If `K(w)<∞`, then `T:X_w→X_w` is bijective, `(T^{-1}g)_j=Σ_{m≥0}16^{-(m+1)}g_{j+m}` converges absolutely, `T(T^{-1}g)=g`, and `‖T^{-1}‖_{X_w→X_w}=K(w)`.
> 3. If `M(w)≤16` and `K(w)=∞`, then `T` is not bijective (it has nonzero kernel if `sup_j16^j/w_j<∞`, and otherwise `g=w` has no solution in `X_w`).

**Proof.**
(1) `|(Tf)_j|/w_j≤16‖f‖_w+w_{j+1}/w_j·|f_{j+1}|/w_{j+1}`, giving upper bound `16+M`; testing vectors supported on pairs `(j,j+1)` with signs `(+,−)` gives the lower bound `16+w_{j+1}/w_j`, hence `16+M`.
(2) For `g∈X_w`, `|16^{-(m+1)}g_{j+m}|/w_j≤16^{-(m+1)}(w_{j+m}/w_j)‖g‖_w`, whose sum over `m` is `≤K(w)‖g‖_w`, so the series converges absolutely and `‖T^{-1}g‖_w≤K(w)‖g‖_w`. The identity `16(Σ_{m≥0}16^{-(m+1)}g_{j+m})−Σ_{m≥0}16^{-(m+1)}g_{j+1+m}=g_j` shows `T(T^{-1}g)=g`. For injectivity: `Tf=0` implies `f_j=16^j f_0`; if `f_0≠0`, convergence of the `j=0` row sum `Σ_m16^{-(m+1)}w_m/w_0` forces `w_m/16^m→0`, so `|f_m|/w_m=16^m|f_0|/w_m→∞`, contradicting `f∈X_w`. Thus `ker T={0}`. For the norm, `(T^{-1}w)_j=w_jR_j(w)` where `R_j(w):=Σ_m16^{-(m+1)}w_{j+m}/w_j`; hence `‖T^{-1}w‖_w=sup_jR_j(w)=K(w)` while `‖w‖_w=1`, giving equality in (0.2).
(3) Let `M≤16`. If `sup_j16^j/w_j<∞`, then `f_j=16^j` lies in `X_w` and `Tf=0`, so `T` is not injective. Otherwise `ker T={0}`. Suppose `f∈X_w` solves `Tf=w`. If `f_j≤0` for some `j`, then from `f_{j+1}=16f_j-w_j` we get all subsequent terms negative and, iterating,
`-f_{j+k}=16^k(-f_j)+Σ_{l=0}^{k-1}16^{k-1-l}w_{j+l}≥Σ_{l=0}^{k-1}16^{k-1-l}w_{j+l}`;
since `w_{j+k}≤16^{k-l}w_{j+l}` (from `M≤16`), each summand is `≥w_{j+k}/16`; summing gives `-f_{j+k}≥k w_{j+k}/16`, contradicting `f∈X_w`. Thus `f_j>0` for all `j`. Telescoping `J` times,
`f_j=Σ_{m=0}^{J-1}16^{-(m+1)}w_{j+m}+16^{-J}f_{j+J}≥Σ_{m=0}^{J-1}16^{-(m+1)}w_{j+m}`.
Dividing by `w_j` and letting `J→∞` gives `f_j/w_j≥R_j(w)` for every `j`. If `K(w)=∞`, some `j` has `R_j(w)=∞`, contradicting `f∈X_w`. Hence no solution `f∈X_w` exists and `T` is not surjective. `∎`

**Remarks.**
- For `M(w)<16`, the elementary geometric bound `K(w)≤1/(16−M(w))` holds (so `M<16` is a convenient sufficient condition), and then (0.2) improves the non-sharp estimate to the exact operator norm `K(w)=sup_jR_j(w)`.
- `M(w)=16` is a genuine boundary: `w_j=16^j/j!` has `M=16` attained at `j=0` yet `K(w)≤e/16<1/4` (series `Σ1/(16m!)`; finite exact certificate in `exact_checks.py` §1), so `T` is bijective; `w_j=16^j/(j+1)` has `M=16` (approached as `j→∞`) and `R_{j,j}≥(j+1)/32→∞`, so `K=∞` and `T` is not bijective. Thus the single-step ratio test is not the criterion; the exact row-sum `K(w)` is.
- The `p=4` resonance of report sits at `w_j=16^j`: `K=∞`, `16^j/w_j=1`, so `ker T=span{S^4}` and `T` is neither injective nor surjective (`g=S^4` has `Σg_j/16^j=Σ1` divergent). For `p>4`, `w_j=2^{pj}`, the kernel is nonzero (`16^j/w_j=(2^{4-p})^j→0`).

### 1.3 Slowly-varying weights (`PROVED`)

Let `L(j)>0` be slowly varying in the discrete sense; the standard Potter/Karamata bounds give, for every `ε>0`, a constant `C_ε<∞` with
\[
\frac{L(j+m)}{L(j)}\le C_\varepsilon (1+m)^\varepsilon\qquad(j,m\ge0),
\tag{1.1}
\]
and for each fixed `m`, `L(j+m)/L(j)→1` as `j→∞`.

> **Theorem B (slowly-varying weights).**
> 1. For `0≤p<4` and `L>0` slowly varying, `w_j=2^{pj}L(j)` satisfies `K(w)<∞`, and `K_j(w)=Σ_{m≥0}(2^{pm}/16^{m+1})L(j+m)/L(j)→1/(16−2^p)` as `j→∞`.
> 2. For `p=4` and **any** positive slowly-varying `L`, `w_j=16^jL(j)` satisfies `K(w)=∞`.

**Proof.**
(1) Choose `ε>0` with `2^{p+ε}<16`. By (1.1), the `j`-th row sum is bounded by `C_εΣ_{m≥0}2^{pm}(1+m)^ε/16^{m+1}<∞` uniformly in `j`, so `K<∞`. For each fixed `M`, each term with `m≤M` satisfies `L(j+m)/L(j)→1`, so `liminf_{j→∞}K_j≥Σ_{m=0}^M 2^{pm}/16^{m+1}`; letting `M→∞` gives `liminf≥1/(16−2^p)`. For the matching upper bound, for any `M` the tail beyond `M` is bounded uniformly in `j` by `C_εΣ_{m>M}2^{pm}(1+m)^ε/16^{m+1}`, which tends to `0` as `M→∞`; first take `j→∞` at fixed `M` (finite sum tends to `Σ_{m=0}^M`), then `M→∞`. Hence the limit is `1/(16−2^p)`.
(2) Write `K_j(w)=Σ_{m≥0}(1/16)L(j+m)/L(j)`. For fixed `M`, the finite partial row `K_{j,M}:=Σ_{m=0}^M(1/16)L(j+m)/L(j)→(M+1)/16`. Since `K_j(w)≥K_{j,M}`, `liminf_jK_j(w)≥(M+1)/16`; letting `M→∞` gives `K(w)=∞`. `∎`

**Consequence.** Sub-quartic bounds `(R_p)`/`(R_p^D)` with `p<4` may be multiplied by any positive slowly-varying factor of `S_j` (or `j`) without losing bounded inversion, and the sharp asymptotic inverse constant is still `1/(16−2^p)` (with finite initial correction absorbed into the constant). At `p=4`, no slowly-varying factor - in particular no power of `log S` or iterated log - can produce a finite `K(w)`. This is the precise **endpoint saturation of the weight criterion**: the geometric factor `2^p/16` is `1` at `p=4`, so slow variation has no summable margin. Exact rational witness: `L(j)=H_{j+1}` (harmonic numbers, slowly varying). For `p=0,1,2,3` the exact tail bound `H_{j+m}≤j+m` certifies `K_j<1` for `j=1..5`; for `p=4` and any `j≥1`, every term `H_{j+m+1}/H_{j+1}≥1` so `K_j≥21/16` already from 21 terms (`FINITE CERTIFICATE`, `exact_checks.py` §5).

---

## 2. `p=4` canonical range theorem and exact log loss

### 2.1 Range theorem (`PROVED`)

Let `Z:={f: f_j/16^j→0}` with norm `‖f‖_4=sup_j|f_j|/16^j`; `Z` is a closed subspace of `X_4` (the canonical residual class `ρ_can=o(S^4)`).

> **Theorem C (range of `T` on canonical residual space).**
> 1. `T:Z→X_4` is bounded and injective.
> 2. `T(Z)={g∈X_4: Σ_{j=0}^∞16^{-j}g_j converges}` (the series may converge conditionally).
> 3. For `g∈T(Z)`, `ρ_j=(T^{-1}g)_j=Σ_{l=j}^∞16^{-(l+1)}g_l=Σ_{m≥0}16^{-(m+1)}g_{j+m}∈Z`, and `Tρ=g`.
> 4. `T^{-1}:T(Z)→Z` is unbounded in the `X_4` norm: `g^{(J)}_l=16^l` for `0≤l≤J`, zero otherwise, satisfies `‖g^{(J)}‖_4=1` and `ρ_0=(J+1)/16`.
> 5. The finite-window operator `T_J` (Dirichlet `f_{J+1}=0`) has inverse entries `(T_J^{-1})_{j\ell}=16^{-(\ell-j+1)}` for `\ell≥j`, and `X_4`-weighted row sum `(J-j+1)/16=L/16`.

**Proof.**
(1) `‖Tf‖_4≤32‖f‖_4`. If `Tf=0` and `f∈Z`, `f_j=16^j f_0`; `f_j/16^j=f_0→0` implies `f_0=0`.
(2)-(3) If `ρ∈Z` and `g=Tρ`, then `g_j/16^j=16(ρ_j/16^j−ρ_{j+1}/16^{j+1})`; summing `j=0..J` telescopes:
`Σ_{j=0}^Jg_j/16^{j+1}=ρ_0−ρ_{J+1}/16^{J+1}→ρ_0`, since `ρ_{J+1}/16^{J+1}→0`. So the series converges. Conversely, if `g∈X_4` and `Σg_l/16^l` converges, define `a_j:=(1/16)Σ_{l=j}^∞g_l/16^l` (tail of a convergent series, →0) and `ρ_j:=16^j a_j`. Then `ρ∈Z` (since `ρ_j/16^j=a_j→0`) and
`Tρ_j=16ρ_j−ρ_{j+1}=16^{j+1}(a_j−a_{j+1})=16^{j+1}(g_j/16^{j+1})=g_j`.
Uniqueness follows from injectivity. The two series expressions for `ρ_j` agree by reindexing `l=j+m`.
(4) `ρ_0=Σ_{l=0}^J16^{-(l+1)}16^l=(J+1)/16→∞`.
(5) Direct bidiagonal matrix multiplication; verified with exact `Fraction` matrices for `J=0..8` and general `J=0..20` (`exact_checks.py` §1-2). `∎`

**Relation to earlier working reports.** report proved the `p<4` bijectivity with constants `16+2^p`/`1/(16−2^p)` and noted `p=4` has kernel `span{S^4}` and range obstruction for `g=S^4`; report gave the log generalized kernel `T(S^4\log S)=−16\log2\,S^4` and the first positive tower with `L_k=2k`. Theorem C gives the **exact range characterization** on the canonical space `Z` (not just examples), identifies `T^{-1}` as a divergent-tail-sum operator with exact finite-window norm `L/16`, and explains the log kernel: `S^4\log S` corresponds to the boundary/divergent series `Σ1`.

### 2.2 Exact one-log-power loss (`PROVED`)

> **Theorem D (log-loss at `p=4`).** Work on `S_j=2^jS_0`, `S_0>0`, or with `M=\log_2 S≥1`.
> 1. If `α>1` and `|g(S)|≤C S^4/(\log_2 S)^α` on the orbit, then `g∈T(Z)` (absolute convergence of the 16-adic series) and
>    \[
>    |\rho(S)|\le\frac{C}{16}S^4\Bigl(M^{-α}+\frac{M^{1-α}}{α-1}\Bigr)
>    \le\frac{C}{16}\Bigl(1+\frac{1}{α-1}\Bigr)\frac{S^4}{M^{α-1}}.
>    \tag{2.1}
>    \]
>    The exponent `α−1` is sharp: for `g_j=16^j/(j+1)^α` (`S_0=1`), `ρ_j=16^j/16·Σ_{m≥0}(j+m+1)^{-α}∼\frac{1}{16(α-1)}16^j/(j+1)^{α-1}`, so the constant `1/(16(α−1))` is asymptotically exact and no bound with exponent `α−1+δ` can hold for all such `g`.
> 2. If `0<α≤1`, the positive sequence `g_j=16^j/(j+1)^α` has divergent series `Σg_j/16^j=Σ(j+1)^{-α}`, hence `g∉T(Z)`; there is **no** canonical residual `ρ∈Z` with `Tρ=g` (any solution differs by `cS^4`, which is not `o(S^4)`).
> 3. More generally, for any positive slowly-varying `L`, the positive defect `g_j=S_j^4/L(j)` (or `S_j^4/L(\log_2S_j)`) has divergent `Σ1/L(j)` and hence is not in `T(Z)`. (If `L(j)→∞`, `L(j)≤C_εj^ε` so choose `ε<1`; if `L` is bounded above, terms are bounded below.) Thus no positive slowly-varying log improvement at `p=4` even has a canonical residual.

**Proof.**
(1) Termwise `|16^{-(m+1)}g_{j+m}|≤C16^{-(m+1)}(2^{j+m}S_0)^4/(M+m)^α =C S_j^4/(16(M+m)^α)`. Summing: `Σ_{m≥0}(M+m)^{-α}≤M^{-α}+∫_M^∞x^{-α}dx=M^{-α}+M^{1-α}/(α−1)`. Since `M≥1`, `M^{-α}≤M^{1-α}`, giving (2.1). Conversely for `g_j=16^j/(j+1)^α`, `T^{-1}` formula gives `ρ_j=16^j/16Σ_{m≥0}(j+m+1)^{-α}`, and the sum is between `∫_{j+1}^∞x^{-α}dx` and `(j+1)^{-α}+∫_{j+1}^∞x^{-α}dx`, yielding `ρ_j=(1+o(1))\frac{1}{16(α-1)}16^j/(j+1)^{α-1}`. Exact `α=2` telescoping `g_j=16^j/((j+1)(j+2))`: `Σ_{m≥0}(j+m+1)^{-1}(j+m+2)^{-1}=1/(j+1)`, so `ρ_j=16^j/(16(j+1))` exactly, verified for `j=0..40`.
(2) `Σ_{j≥0}g_j/16^j=Σ(j+1)^{-α}` diverges for `α≤1`; Theorem C(2) gives `g∉T(Z)`. Exact harmonic bound `H_{2^m}>m/2` verified for `m=1..8`.
(3) Same divergence via Theorem C(2); Karamata/Potter bounds give `L(j)≤C_εj^ε` whenever `L(j)→∞`, so `Σ1/L(j)≥C^{-1}Σj^{-ε}=∞` for `ε<1`; if `L` is bounded above, `Σ1/L(j)=∞` trivially. `∎`

**Interpretation and endpoint table.** At the endpoint `p=4`, the sharp absolute defect-to-residual conversion loses exactly one power of `log S` for polynomial log weights `(\log S)^{-α}` (`α>1`); at `α=1` (and below) even existence of a canonical residual fails for positive defects; and no slowly-varying weight whatsoever works. Combined with Theorem B, this proves a complete **endpoint saturation table**:

| weight factor beyond `S^4` | `0≤p<4` (`w_j=2^{pj}L(j)`) | `p=4` (`w_j=16^jL(j)`) |
|---|---|---|
| constant `L=1` | `K=1/(16−2^p)<∞` (bijective) | `K=∞` (kernel `S^4`, range obstruction) |
| positive slowly varying `L` | `K<∞`, `K_j→1/(16−2^p)` (stable) | `K=∞` for **every** `L` (no log gain) |
| polynomial log `j^{-α}` (`α>1`) | (geometric already) | `K=∞`; maps `X_{w^{(α)}}→X_{w^{(α-1)}}`, sharp one-log loss |
| `j^{-α}`, `0<α≤1` | - | positive defect `∉T(Z)` (no canonical residual) |

---

## 3. Positive tent/coexistence towers: arbitrary blow-up at universal `(R_4^D)` constant

### 3.1 Generalized report tower (`PROVED` algebra; `COUNTEREXAMPLE` abstract positive-partition class)

Fix `L=3,a=2,υ=1` (`γ=a−υ=1`, so `L^{-γK}=3^{-K}`), and pairwise-disjoint orbits `O_k={2^j3^k:j∈Z}` (unique factorization). For each `k≥1` choose **any even integer** `L_k≥2`, and define on `O_k`
\[
h^{(k)}(2^j3^k):=\varepsilon_k\min(j,L_k-j)\quad(0\le j\le L_k),\qquad h^{(k)}:=0\ \text{outside }0\le j\le L_k,
\tag{3.1}
\]
with `ε_k=3^{-k}`, and `u_k(S):=S^4h^{(k)}(S)` on `O_k`, `0` elsewhere. Set
\[
\log I_N(S):=f_N(S):=\sum_{k=1}^{N-1}u_k(S),\qquad \log Z_N(S):=f_N(S)\quad(b_N=0).
\tag{3.2}
\]
Then `I_N(S)=exp(f_N(S))>0`, and for every fixed `N`, each `u_k` has finite support in `j`, so `f_N(S)/S^4→0` as `S→∞`; hence the thermodynamic pressure is `F_N=0`, canonical subtraction is exact (`G_N=f_N`), and `ρ^can_{N,K}=f_N−f_K=Σ_{k=K}^{N-1}u_k`.

**Exact defect bound.** On `O_k`, `T u_k(S)=16S^4(h^{(k)}_j−h^{(k)}_{j+1})`; since the tent has slope `±1` for `0≤j≤L_k−1` and vanishes for `j≥L_k`, `|T u_k(S)|=16(2^j3^k)^4 3^{-k}` for `j<L_k` (and `0` for `j≥L_k`). For `N≥K`, `D_N−D_K=Σ_{k=K}^{N-1}T u_k`; on an orbit `O_k` with `K≤k<N`, `|D_N−D_K|≤16S^4 3^{-k}≤16S^4 3^{-K}`; on orbits with `k<K` or `k≥N` the contribution is zero. Hence **`(R_4^D)` holds uniformly with `C_D=16` for every `N≥K` and every choice of even `L_k`** (exact `Fraction` check for `L_k=2k,2k^2,2·4^k`, K≤3; max ratio exactly `16`).

**Exact residual at the peak.** Take `N=K+1`, `S=2^{L_K/2}3^K`. Then `ρ^can_{K+1,K}(S)=u_K(S)=S^4 3^{-K}(L_K/2)`, so
\[
\frac{\sup_S|\rho^can_{K+1,K}(S)|}{S^4 3^{-K}}\ge\frac{L_K}{2}.
\tag{3.3}
\]
Thus:
- `L_k=2k` (report) gives ratio `K`;
- `L_k=2k^2` gives ratio `K^2`;
- `L_k=2·4^k` gives ratio `4^K` (ratio 64 at `K=3`, exact);
- in general any unbounded sequence `M_K→∞` is achieved with `C_D=16` by choosing `L_K=2M_K`.

So **there is no modulus bound** for the failure of `(R_4^D)⇒(R_4)` even with positivity, exact thermodynamic normalization and fixed universal defect constant `C_D=16`. For `p<4`, Theorem A/B shows the same tower construction cannot succeed: on growing orbits the geometric factor `2^p/16<1` forces finite `K(w)`.

### 3.2 Log-tent tower: squared-log defect bound cannot control squared-log residual (`PROVED`/`FINITE CERTIFICATE`)

Take `α=2`, `L_k:=2·3^{⌊k/2⌋}` (even) in (3.1)-(3.2). For `S=2^j3^k` on `O_k`, `\log_2 S=j+k\log_2 3≥j+k`, and using the exact rational bound `\log_2 3<8/5` (since `3^5=243<256=2^8`),
\[
\frac{|T u_k(S)|}{S^4/(\log_2 S)^2}
\le 16\cdot 3^{-k}\Bigl(\frac{8}{5}(j+k)\Bigr)^2
=\frac{1024}{25}3^{-k}(j+k)^2.
\tag{3.4}
\]
For non-flat `j≤L_k−1`:
- even `k=2m`: `(j+k)^2/3^k≤(L_k+k)^2/3^k=(2·3^m+2m)^2/3^{2m}≤(8/3)^2<8` (`m≥1`, `2m/3^m≤2/3`);
- odd `k=2m+1`: `≤(2·3^m+2m+1)^2/3^{2m+1}≤3` (`m=0`: `9/3=3`; `m≥1`: `(2m+1)/3^m≤1`).

Hence the **uniform exact bound** `|D_N(S)−D_K(S)|/(S^4/(\log_2 S)^2)≤C_0:=8192/25=327.68` for all `N≥K,S,K`; finite exact check gives max `223.004` for `K≤6`. However at the tent peak `S=2^{L_K/2}3^K` (even `K`, `L_K=2·3^{K/2}`),
\[
\frac{|\rho^can_{K+1,K}(S)|(\log_2 S)^2}{S^4}
\ge \frac{L_K}{2}3^{-K}\Bigl(\frac{L_K}{2}\Bigr)^2
=\frac{L_K^3}{8·3^K}=3^{K/2}\longrightarrow\infty
\tag{3.5}
\]
(exact values `3,9,27` at `K=2,4,6`). Thus even imposing the **pointwise log-squared defect bound** does not give a log-squared residual bound; the residual can be larger by an unbounded factor `~(log S)`. Conversely at the same peaks `|\rho|\log_2 S/S^4≥L_K^2/(4·3^K)=1`, so the `S^4/\log S` scale of Theorem D(1) is attained and sharp. Abstract positive partition-function tower; labels `PROVED` algebra + `FINITE CERTIFICATE`.

---

## 4. Coexistence saturation and the `(UPT)` bridge (verified/integrated)

### 4.1 First-order coexistence saturates all `p<4` simultaneously (`COUNTEREXAMPLE` in local RP gauge class, not SU(2); from earlier working reports, arithmetic re-certified)

- In a `4D` local reflection-positive lattice gauge model at a first-order transition (low-`T` Ising spin benchmark; Kotecký-Shlosman Potts gauge model quoted in report §2.3; `Z_2` gauge numerical), a gauge-invariant local plaquette perturbation `δ_K∼M_K^{-4}` gives exact two-state finite-size response
  \[
  G_M(β_c+δ)−G_M(β_c)=\log\cosh y−|y|+O(e^{-σM^3}),\qquad y=\tfrac{\Delta u}{2}δM^4;
  \tag{4.1}
  \]
  at `y=1`, `ΔG=\log\cosh1−1=−0.5662191695…` (report Prop. 2; 50-digit Decimal check in `exact_checks.py` §4).
- Embedding at `L=3,a=2,υ=1/10` (`γ=19/10`), `s=3/2>s_max(4)=59/40` (`3/2=60/40`): `S_K=3^{K/2}`, `M_K=S_K3^K=3^{3K/2}`, `δ_K∼S_K^{-4}3^{-4K}`, so `H_vol` density norm `x_K=δ_KL^{4K}=3^{-2K}`. Then `x_K=3^{-2K}≤3^{-(19/10)K}=L^{-γK}` (since `2>1.9`), and
  \[
  S_K^p x_K=3^{(p/2-2)K}\to0\quad\text{for every }p<4,
  \tag{4.2}
  \]
  with exact exponents `−2,−3/2,−1,−1/2` for `p=0,1,2,3` (`0` for `p=4` in the `(R_4)` budget; exact Fraction checks in §4). Yet `|ΔG|→0.5662` stays `O(1)`. Thus `(R_p)` fails for all `p<4` simultaneously in a single local RP gauge-class model with exact block RG and thermodynamic limit.
- **Scope:** not 4D SU(2); pure 4D SU(2) Wilson is believed unique-phase with no first-order coexistence. This kills generic derivations from positivity/locality/RP/gauge invariance/thermodynamic limit; an additional IR assumption (unique-phase mixing / `(UPT)`) is necessary.

### 4.2 `(UPT)` bridge and weighted constants (`PROVED-CONDITIONAL`; `(UPT)` OPEN)

Recall from report: `(UPT)` = uniform Kotecký-Preiss representation with constants independent of cutoff depth `K`, fine depth `N`, and torus side `S`, for both the exact coarse action `A_K^W` and `A_K^W+W_{N,K}` on all admissible coarse tori `M=SL^K`, with `‖W_{N,K}‖_*≤x_K≤A_0L^{-(a−υ)K}`. Consequences (report; integrated here with Theorem A):

| Edge | Content | Status |
|---|---|---|
| U1 | `(UPT) ⇒ |G_{K,A+W}(S)−G_K(S)|≤C_poly x_K` uniformly in `S` ⇒ `(R_0)` with `C_0=C_poly A_0` | `PROVED-CONDITIONAL` (wrapping-polymer derivative + integration in `t∈[0,1]`; report §4) |
| U2 | `(UPT) ⇒` finite-size decay of `D_K(ℓ_0)` as `K→∞` at fixed physical `ℓ_0` ⇒ `E` directly, without `(R_0)` transfer | `PROVED-CONDITIONAL`/`PROOF SKETCH WITH GAPS` (KP finite-size bound) |
| U3 | `(R_0)` with `C_0` ⇔ `(R_0^D)` with `C_0^D=17C_0` forward; defect `C_0^D` ⇒ canonical residual `C_0^D/15` | `PROVED`; Theorem A w≡1: `M=1,K=1/15,‖T‖=17`, composition `17/15` exact |
| U4 | `(CB0)` two-box data ⇒ `(R_0)`? **No** in abstract positive class: zero action on boxes `(2,2,2,1),(2,2,2,2)` plus disjoint defect on `3^K` satisfies `(CB0)` but fails `(R_0)` | `PROVED` abstract countermodel (report §5.3); actual `(CB0)` OPEN |
| U5 | `(UCA)` fixed-scale two-torus `(n_0,2n_0)` ⇒ `E` but no all-`S` residual and no `W_{N,K}` stability; strictly weaker than `(UPT)` | `PROVED-CONDITIONAL`/`OPEN` (report) |
| U6 | Weighted extension: if uniform polymer-tail response holds with extra slowly-varying factor `L(\log S)` and `0≤p<4`, Theorem B gives weighted residual/defect estimates with constants `C_ε/(16−2^{p+ε})` and asymptotic `1/(16−2^p)`; at `p=4` no slowly-varying rescue exists (Theorem B(2)) | `PROVED` operator statement; weighted `(UPT)` itself `OPEN` |

**Why coexistence towers matter for `(UPT)`.** Two gapped pure phases with tunneling splitting `O(e^{-σS^3})` are not in a single uniform KP polymer class on all tori; the first-order coexistence tower produces `O(1)` response at `p=4` (and violates all `p<4` when `δ_K∼M_K^{-4}`). The abstract tents of §3 show the same at pure partition-function/algebra level with universal `(R_4^D)` constant `16`. Hence any constructive bridge must deliver a single uniform unique-phase/mixing estimate on **all** tori - exactly `(UPT)` (or `(R_p)` with `p<4` plus an independent seed, or `(CB0)/(CB1)` with free-energy-level control). `(UPT)`, `(CB0)`, `(CB1)`, `(UCA)`, `(CF)`, `(R_p)` and `E` are all `OPEN` for actual Wilson.

### 4.3 Exact-orbit cancellation (`PROVED`)

From earlier working reports, re-derived:
1. `D_N(S)−D_K(S)=Tρ^can_{N,K}(S)` with `ρ^can_{N,K}=G_N−G_K=o(S^4)`.
2. If `D_N(S)=D_K(S)` for all `S` in a doubling-closed class, then `ρ^can` solves `Tρ=0`, hence `ρ(S)=cS^4` on each orbit; `o(S^4)` forces `c=0` on every orbit. Thus `ρ^can≡0`, and
   \[
   Z_N(S)=\exp\bigl((F_N-F_K)S^4\bigr)Z_K(S)\quad\text{for all }S.
   \tag{4.3}
   \]
3. Because the kernel is one-dimensional per orbit, it is enough that `D_N(S)=D_K(S)` on **one unbounded dyadic orbit** (e.g. `S=2^jS_0`, `j≥0`) plus canonical `o(S^4)` to conclude `ρ^can=0` on that orbit (not automatically on other orbits).
4. Conversely, if `Z_N(S)=Q_{N,K}^{S^4}Z_K(S)` for all `S` with `Q_{N,K}>0` side-independent, dividing logs by `S^4` as `S→∞` gives `F_N−F_K=\log Q_{N,K}`, hence `ρ^can≡0`, `(R_0)` with `C_0=0`, and `D_N=D_K` identically. This uses no subadditivity/mass gap/uniformity.
5. **What exact orbit does not give.** It does not bound `D_K` itself: critical 1D Ising has `G=\log2,D=\log2` on every orbit (report §5.1 abstract positive model `Z_r=e^{\log2/15}` has `ρ=0`, `D=\log2>2/137`, so `(R_0)` with `C_0=0` holds while `E` fails). Nor does it apply to two bare Wilson actions at `β_N(h),β_K(h)` unless `W_{N,K}` is pure volume; exact shooting fixes only one scalar running coupling and exact block RG of a single-plaquette Wilson action generates multi-plaquette/higher-derivative terms (`W_{N,K}=B^{N-K}A_N^W−A_K^W` generically nonzero; `β^8` non-Wilson mismatch `8/27`, `19/884736` from report).
6. **Weighted addendum.** If `K(w)<∞`, Theorem A(2) gives `ker(T|X_w)={0}`, so exact defect cancellation within `X_w` forces `ρ=0` on the orbit with no need for a separate `o(S^4)` argument (the weight itself excludes the quartic kernel).

---

## 5. Constants and status ledger

### 5.1 Exact constants

| Quantity | Exact value / bound | Label / locator |
|---|---:|---|
| `p<4` exponential weight `w_j=2^{pj}`: `K(w)`, `‖T‖`, `M(w)` | `1/(16−2^p)`, `16+2^p`, `2^p` | `PROVED`, checks §1 |
| p=0,1,2,3 inverse constants | `1/15, 1/14, 1/12, 1/8` | `PROVED` |
| p=0,1,2,3,4 forward constants | `17, 18, 20, 24, 32` | `PROVED` |
| slowly varying `w_j=2^{pj}L(j)` (`p<4`) | `K<∞`, `K_j→1/(16−2^p)` | `PROVED` Theorem B |
| slowly varying `w_j=16^jL(j)` (`p=4`) | `K=∞` for every `L` | `PROVED` Theorem B |
| `w_j=16^j/j!`: `M`, `K_0` bound | `M=16`, `K_0<1/4` (bijective) | `PROVED`/check §1 |
| `w_j=16^j/(j+1)`: `M`, row sums | `M=16` supremum, `R_{j,j}≥(j+1)/32` (`K=∞`) | `PROVED`/check §1 |
| `p=4` range: canonical solution iff | `Σ_{j≥0}16^{-j}g_j` converges | `PROVED` Theorem C |
| `p=4` finite window weighted row sum | `L/16` (`L=J−j+1`) | `PROVED`/checks §1-2 |
| log-loss `α>1`: `S^4/(\log S)^α → S^4/(\log S)^{α−1}` | constant `≤(1+1/(α−1))/16`, asymptotic `1/(16(α−1))` exact | `PROVED` Theorem D |
| `α=2` telescoping example | `T(16^j/(16(j+1)))=16^j/((j+1)(j+2))` | `PROVED`/check §2 |
| log-tent defect bound `S^4/(\log S)^2` | `C_0≤8192/25=327.68`; certified max `223.004` (`K≤6`) | `PROVED`/check §3 |
| log-tent residual blow-up | `|\rho|(\log S)^2/S^4≥3^{K/2}` (`K=2,4,6`: `3,9,27`) | `PROVED`/check §3 |
| tent tower `(R_4^D)` | `C_D=16` universal; residual ratio `L_K/2` arbitrary | `PROVED`/checks §3 |
| coexistence response `y=1` | `log cosh1−1=−0.5662191695…` | `NUMERICAL` (50-digit Decimal) |
| coexistence exponents `p=0..4` at `s=3/2,a=2,υ=1/10,L=3` | `−2,−3/2,−1,−1/2,0` | `PROVED` exact arithmetic/check §4 |
| `s_max(4)` | `1+γ/4=59/40=1.475`; `s=3/2=60/40>s_max` | `PROVED` |
| `(UPT)` constants chain | residual `C_0=C_poly A_0`; defect `17C_0`; inverse `/15` | `PROVED-CONDITIONAL`/check §5 |
| `H_j` slowly varying exact witness | `K_j<1` (`p≤3`), `K_j≥21/16` (`p=4`) | `FINITE CERTIFICATE`, check §5 |

### 5.2 Status ledger

| Item | Status | Locator |
|---|---|---|
| Exact weighted inverse `K(w)<∞ ⇒` bijective, explicit inverse, exact norm `K(w)`; `M(w)` boundedness; `M≤16` converse | `PROVED` (new) | Theorem A, §1.2; checks §1 |
| Slowly-varying dichotomy: stable at all `p<4` with limit `1/(16−2^p)`, impossible at `p=4` | `PROVED` (new) | Theorem B, §1.3; checks §5 |
| `p=4` canonical range `T(Z)={convergent 16-adic series}`, inverse unbounded, finite-window `L/16` | `PROVED` (new) | Theorem C, §2.1 |
| Exact log-loss `α>1` one-power shift with sharp constant; `0<α≤1` positive defect not in range; slowly-varying positive defects not in range | `PROVED` (new) | Theorem D, §2.2; exact telescoping/harmonic checks §2 |
| Generalized positive tent tower arbitrary `L_K`, universal `(R_4^D)` `C_D=16`, residual ratio `L_K/2→∞` arbitrary | `PROVED` algebra / `COUNTEREXAMPLE` abstract positive-partition class | §3.1; checks §3 |
| Log-tent tower: pointwise `S^4/(\log S)^2` defect bound with residual violating `S^4/(\log S)^2` by `~log S`; attains one-log-loss scale | `PROVED` algebra / `FINITE CERTIFICATE` | §3.2; checks §3 |
| First-order coexistence gauge-class saturation for all `p<4` simultaneously; exponents `-2,-3/2,-1,-1/2` | `COUNTEREXAMPLE` in local RP gauge class (not SU(2)); arithmetic re-certified | §4.1; checks §4 |
| `(UPT)⇒(R_0)`, `(UPT)⇒E`, weighted extension, `17`/`1/15` constants; `(CB0)` does not imply `(R_0)`; `(UPT)` strictly stronger than `(CB0)/(UCA)` | `PROVED-CONDITIONAL`/`PROVED` abstract separation; `(UPT)` `OPEN` | §4.2; report; check §5 |
| Exact-orbit cancellation equivalence, single-orbit canonical rigidity, `D=log2` no-seed countermodel, weighted kernel exclusion | `PROVED` | §4.3 |
| Actual 4D SU(2) Wilson `(R_p)` (`p<4`, incl. `p=0`), `(R_p^D)`, `(T_p)`, `(CB0)`, `(CB1)`, `(UPT)`, `(UCA)`, `(CF)`, seed `E`, terminal landing, mass gap | **OPEN** | §0, §4; no claim |
| top-tier/a breakthrough | none | all actual-Wilson analytic inputs remain open; algebraic/operator/finite-certificate/abstract-tower results only |

---

## 6. Relation to prior work, external comparators and credit

- **Internal predecessors integrated/refined.** report (`research/DILATION_DEFECT_INVERSE.md`): exact `p<4` inverse and constants `16+2^p`, `1/(16−2^p)`, `p=4` kernel/resonance and `ρ_j=16^j/j` witness; Theorems B/C/D and §3 extend these to arbitrary weights, slowly-varying endpoint dichotomy, exact canonical range, all-α sharp log loss, and arbitrary-growth towers. report (`research/report.md`): positive tower `L_k=2k` with `(R_4^D)` `C_D=16`; generalized here to arbitrary even `L_k` (§3.1) and log-tent (§3.2); its first-order gauge-coexistence construction and two-state arithmetic are quoted/verified, not re-proved as a local model theorem beyond its stated Peierls/Kotecký-Shlosman quotes. report (`research/report.md`): canonical normalization, `(UPT)` definition and bridge, `(CB0)` separation; integrated with weighted constants in §4.2. report (`research/report.md`): first-order coexistence violation of all `p<4`. report (`research/P0_BYPASS.md`): exact-orbit cancellation `Z_N=Q^{S^4}Z_K`, Gaussian/coexistence obstructions. report and report/320 triage confirm statuses.
- **External comparator (report survey, read-only).** The report global survey found no external 4D pure-YM weak-coupling mass-gap or sub-quartic finite-size residual theorem; its relevant external entries are comparators only: rStation papers #2/#4/#10/#11 (`β_W<9/56`, Dobrushin `β<1/9`, total-purity recursions; AI-generated, unrefereed, fixed strong-coupling, no explicit licence - cite only, not used as inputs); an external public claim October package `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0; existence only, no uniqueness/gap); Alpoge-Sussman `ethanwsussman/Yang--Mills-LLM-experiment` (cite only; no licence; do not copy); Shoal `shoal/yang-mills-mass-gap` issues #8 (V-2), #11 (V-5) (verification/statement fidelity only); Balaban 1982/1984-88 and Smith 24094979 volume-exponential constants as quoted in report reports. The rStation forced-Hessian/Bakry-Émery claims do not overcome our endpoint no-go (Theorem B is an exact operator obstruction for every slowly-varying `p=4` weight, and the abstract positive tent towers plus report local first-order gauge class show positivity/reflection positivity alone cannot yield `p<4`). No external claim is used as a proof of any 4D SU(2) Wilson bound; no files from unlicensed sources were copied.
- **Reproducibility.** `cd [redacted]/yang-mills/the working archive && python3 exact_checks.py > exact_checks_output.txt` (pure stdlib, deterministic, reads no files; last line `SUMMARY: PASS=87 FAIL=0`). Sections: §1 weighted operator/exponential/finite-window/counter-criterion weights/kernel; §2 p=4 range/log-loss exact telescoping/harmonic/finite-window; §3 tent towers arbitrary `L_k` and log-tent; §4 coexistence arithmetic; §5 `(UPT)` constants and exact slowly-varying `H_j` tail certificates. All toy/abstract/tower/gauge-class statements are labelled and are **not** assertions about the actual 4D SU(2) Wilson measure. No shared files, `the public repository` files, or other slots were modified.

*End of REPORT.md.*

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
