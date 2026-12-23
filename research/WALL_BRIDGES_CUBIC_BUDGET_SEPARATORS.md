# Wall bridges SC-W/FT-W: cubic total-trace budget, sharp level-uniform constants, and finite-group pure-link separators

**Slot:** report (E2 Exploit-Bridge, Opening 38) · **Date:** 2026-12-23

**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN` (plus `QUOTE`/`ERRATUM` only inside the reconciliation ledger).

---

## 0. Verdict at a glance

1. **Actual finite-β 4D SU(2) Wilson:** `SC-W` (`E/FVC ⇒ (H2)`), `FT-W` (`(H2)+BP_loc ⇒ E/FVC`), `E`, `(H1)`, `(H2)_diag`, `BP_loc`, and the Clay mass gap all remain **`OPEN`**. No external result in report closes or refutes any of them; no tier-1/a breakthrough actual-Wilson breakthrough is claimed.
2. **Repaired total-trace / FVC budget moved to one principal cubic box (`FT-W^cub`, `PROVED`, new explicit constant budget).** Combining gap transport with the earlier working reports single-cubic equivalence `E ⇔ (B_*)` replaces the uniform four-torus trace budget `η_* = e^{1/2055}−1 = 4.867364×10^{-4}` (`log(1/η_*)=7.6277878`) by the cubic trace threshold `δ_* = e^{x_*}−1 = 2.715251×10^{-3}` (`log(1/δ_*)=5.9088707`). This is a **5.578× larger total-trace tolerance** and a **1.718917 (22.53 %) smaller gap×time product**, with the same `(B_*)` conclusion and no new dynamic input. Multiplicity-orbit budgets are likewise improved (`ΔS ≥ log(M/δ_*)`: 5.9089 at `M=1`, 7.0075 at `M=3`, 7.8548 at `M=7`; old factor-7 four-torus 8.944).
3. **Exact two-time extremal budget (`PROVED`).** Given a shorter-time total trace `θ(t_*)≤Θ`, `s=ℓ_0/t_*>1`, `A=θ(ℓ_0)`, the second-time trace obeys the sharp bound `θ(2ℓ_0) ≥ A^{(2s−1)/(s−1)}/Θ^{s/(s−1)}`, attained by `N` equal eigenvalues. Hence the repaired bound `b_i ≤ 2log(1+X_i)` is within `O(A e^{-(γ−1)mτ})` of the exact optimum (`< 2.1×10^{-8}` at the `s=2` E-boundary); no practical slack remains in the single-shorter-time trace direction.
4. **Level-uniform `SC-W*` sharpened (`PROVED-CONDITIONAL`, algebra).** For level-uniform SDPI rates `α_j≤C_A^0−m`, `β_j−1≤K_β/n_j`, `δ_j^2≤K_δ/n_j`, the sharp Gram choice is `K=K_β+K_δ/m` (factor-2 sharper in `K_δ` than the quoted `K_β+2K_δ/m`), the exact dyadic product is `∏_{j≥1}(1+K/(2^j n_0)) ≤ exp(K/n_0)` (factor-2 tighter than the printed `exp(2K/n_0)` when the rate is on the fine scale `n_j`), and the exact optimum over `C_A^0=u=1+a+m` is explicit with boundary threshold `K_δ^*=n_0(1−a)^2/2`. Sample `n_0=2,a=0,K_β=0,K_δ=4`: optimized `ϖ=0.12886` vs naive `C_A^0=2` value `0.067668` (1.90×); at `K_δ=10`, `0.06210` vs `0.003369` (18.4×). This moves the Cor.-102 consumer `(H1)+(H2)_diag ⇒ BP(n_k,ϖ) ⇒ BP_loc` by explicit constants only.
5. **Finite-group pure-link separators (`PROVED`/`COUNTEREXAMPLE` in constrained pure-link classes; actual Wilson `OPEN`).**
   - **Reverse (`(H2)_diag+BP_loc ⇏ E`) for every nontrivial finite group `G`:** the flat-coarse Haar-refinement law has `(H2)` constants `(1,1,1)`, `BP_loc(n_k,1)`, and exact defect `D(G)=15 log(N_G/|G|)`, `N_G=|\mathrm{Hom}(\mathbb Z^4,G)|`. The universal count `N_G ≥ 4|G|−3` gives `D(G) ≥ 15 log(4−3/|G|) ≥ 15 log(5/2) = 13.7439… > 2/137`; exact table computed for 16 groups (e.g. `S3`: 45.67, `Q8/D8`: 67.83, `S4`: 66.46, `2T`: 82.46) and independently matches report (`N_Q8=736`, `N_2T=5856`).
   - **Forward full-support (`E+FVC+(H1)+RP ⇏ (H2)_diag`) for every finite abelian `G`:** the hidden-line-holonomy construction extends from `Z_2` (report) to order `q=|G|` with latent `τ∈G` and noise `w(0)=(1+(q−1)m)/q`, `w(g≠0)=(1−m)/q`; exact density bounds `(1−m)^{|S|}≤dμ/dHaar≤(1+(q−1)m)^{|S|}`, exact local product-Haar marginals, `Var(f_χ)≥m^2`, `E/FVC=0`, `(H1)` `BP(n_0,1)`, and composite split forcing `C_AΓ ≥ (1−b^{-2})^2 m^2 (L_0/n_0)` (`b=2,m=1/2`: `9L_0/(64n_0)`), diverging along `L_{0,k}→∞`. For `q=2,m=1/2` this recovers report's `2^{-|S|}`/`(3/2)^{|S|}` bounds. `BP_loc` for these layered full-support laws remains `OPEN`.
6. **Exact trace-multiplicity budgets verified.** The exact criterion `e^{-b}=R_1^2/m_0+(R_2−R_1^2)/m_f` passes 200 random-spectrum trials; the TWIST_FVC table `η_*(1)=4.865165×10^{-4}`, `η_*(1.0005)=2.366565×10^{-4}`, `η_*(1.0009)=3.68198×10^{-5}`, `M_max=e^{2/2055}=1.0009737098` is reproduced; new cubic multiplicity ceiling `M_max=δ_* e^{mS}` gives exact integer-mode thresholds (`M≤1` at `mS=5.90887`, `M≤5.578` at `mS=7.62779`, `M≤59.81` at `mS=10`).

---

## 1. Transferable lemmas and exact implications

### 1.1 Theorem 1 - Cubic-transport repaired `FT-W` (`FT-W^cub`) - `PROVED` (algebra; actual-Wilson hypotheses `OPEN`)

**Pinned Wall-I data (`QUOTE`, `FVC_THEOREM` §1, `MINIMAL_EQUIVALENT_STATEMENT` §1.2-1.4).** For Smith SU(2) data, on the cubic spatial torus `(2S)^3` let `T_{(2S)^3}` be the normalized positive Wilson transfer operator and
\[
\theta^{\rm cub}(S):=\operatorname{Tr}\!\bigl(T_{(2S)^3}^{S/a_N}\bigr)-1=\theta_3(S),
\]
with total trace `θ(t)` on any transverse torus summing all centre-flux sectors (`θ=z+φ`, full gap `Δ=min(Δ_0,Δ_flux)`). Let `x_*=0.002711571818314…` be the unique positive root of
\[
\Phi_*(x):=2\sum_{i=0}^3 2^{3-i}\log\!\bigl(1+(e^{3^i x}-1)^2\bigr)=\frac{2}{137},
\qquad \delta_*:=e^{x_*}-1=0.002715251454291\ldots,\quad L_*:=\log(1/\delta_*)=5.908870713203\ldots
\]
and `x_*` is bracketed exactly by `271157/10^8 < x_* < 271158/10^8` (`PROVED` rational check; rational alternative `x_0=13/5000`, `δ_0=e^{x_0}−1=0.002603382931`). mass-gap route is exactly equivalent to `(B_*)` (`QUOTE`/`PROVED` report, re-quoted report): `E ⇔ ∃s∈2M_B N, K: θ_N^cub(s)≤δ_* ∀N≥K`.

> **Theorem 1 (`FT-W^cub`, `PROVED`).** Fix admissible `s∈2M_B N`, `S_N=sL^N≥3`, and `t_*∈a_N Z_{≥0}∩[0,S_N)`. Suppose for all `N≥K`:
> (i) **full** gap on the cubic torus `(2S_N)^3`: `Δ_3≥m>0` (all centre sectors, not only zero flux);
> (ii) **total** excited trace at the shorter time: `θ_3(t_*)≤Θ<∞`.
> Then `θ_3(S_N)≤Θ e^{-m(S_N-t_*)}`. Consequently `(B_*)`, hence `E`, holds whenever
> \[
> \Theta\,e^{-m(S_N-t_*)}\le \delta_*=e^{x_*}-1
> \quad\Longleftrightarrow\quad
> m(S_N-t_*)\ \ge\ \log\Theta+L_*=\log\frac{\Theta}{\delta_*}.
> \tag{1.1}
> \]
> Uniform form: `m(S_N−t_*) ≥ log Θ + 5.9088707` (vs the four-torus repaired budget `log Θ + 7.6277878`). If `θ_3(t_*)≤M e^{-m t_*}` (multiplicity ceiling `M`), then `S_N ≥ m^{-1}(\log M+L_*)` suffices; for `M=1,2,3,7,10,100`, the cubic budgets are `5.9089, 6.6020, 7.0075, 7.8548, 8.2115, 10.5140` (all exactly `1.718917` below the four-torus `log M+7.627788`).

**Proof (`PROVED`).** Every excited state on `(2S_N)^3` has physical energy `E≥m`, so `θ_3(S_N)=Σ_j e^{-S_N E_j}=Σ_j e^{-(S_N-t_*)E_j}e^{-t_* E_j}≤e^{-m(S_N-t_*)}θ_3(t_*)≤Θe^{-m(S_N-t_*)}`. If this is `≤δ_*`, then `X_{(2S_N)^3}(S_N)=log(1+θ_3(S_N))≤x_*`, i.e. `(B_*)` holds, and report's `(B_*)⇒E` (via `Φ_*`) gives `E` at `ℓ_0=2s`. ∎

**Sharpness within transported gap/trace data (`PROVED`).** The inequality `θ_3(S)≤θ_3(t_*)e^{-m(S-t_*)}` is sharp: a single excited state at energy `m` gives equality with `Θ=e^{-m t_*}`; for any fixed `Θ≤1` it is the best possible bound as the gap constraint `E≥m` saturates. It is not claimed that `x_*=0.002711572` is the true sharp actual-Wilson threshold (report lists that as `OPEN`/`CONJECTURE`); only the proved equivalence window `x∈[δ_{10}^{max},x_*]` and the universal `Φ_*` boundary are used.
**Scope / status:** all three dynamical inputs (full gap `m`, total trace `Θ`, and the transport scale `S_N−t_*` with `Θe^{-m(S_N-t_*)}≤δ_*`) are `OPEN` for actual tuned SU(2) Wilson. What moves: the `FT-W` target is now a **single-cubic-box** total-trace contract at `δ_*=2.715×10^{-3}`, not four transverse tori at `η_*=4.867×10^{-4}`; it links Opening 38 to the Opening 3/4 principal-box trace contract `(B_*)` and the report one-twist window (`r_min=0.994584202344`, `r_1c=0.998194734115`, `r_all=0.996905258482`). Relative to the repaired four-torus `FT-W^rep` (report/285/287), the implication is identical (`PROVED`), but the numerical budget is strictly weaker/easier by 5.578× in trace and 1.7189 in log-gap.

### 1.2 Theorem 2 - Exact two-time extremal budget for the shorter-time total trace (`PROVED`)

Fix one torus, physical time `t_*<ℓ_0`, `s=ℓ_0/t_*>1`. Let `Θ=θ(t_*)`, `A=θ(ℓ_0)`, `B=θ(2ℓ_0)` for a positive trace-class spectrum with simple vacuum `1`.

> **Lemma 2 (`PROVED`).** `B ≥ A^γ/Θ^{γ−1}` with `γ=(2s−1)/(s−1)`; equality is attained by `N` equal excited eigenvalues `λ=(A/Θ)^{1/(s−1)}`, `N=Θ^{s/(s−1)}A^{-1/(s−1)}` (with `θ(t_*)=Θ`, `θ(ℓ_0)=A`, `θ(2ℓ_0)=A(A/Θ)^{s/(s−1)}`). If in addition every energy `E_j≥m`, then `A≤Θ e^{-m(ℓ_0-t_*)}=:X`, and
> \[
> b=2\log(1+A)-\log(1+B)\ \le\ \Psi_s(A,\Theta):=2\log(1+A)-\log\!\left(1+\frac{A^\gamma}{\Theta^{\gamma-1}}\right).
> \tag{1.2}
> \]
> Since `B≤A e^{-(\gamma-1)m(\ell_0-t_*)}` at `A≤X`, one has `0≤2log(1+A)−Ψ_s(A,Θ)≤B≤A e^{-(\gamma-1)m(\ell_0-t_*)}`.

**Proof.** Put `x_j=λ_j^s≥0`. Then `A=Σx_j`, `B=Σx_j^2`, and `Σx_j^{1/s}=θ(t_*)≤Θ`. By Cauchy-Schwarz `B≥A^2/N` for `N` nonzero terms; by concavity of `x↦x^{1/s}` (Jensen), `Σx_j^{1/s}≤N^{1-1/s}A^{1/s}≤Θ`, so `N≤(Θ/A^{1/s})^{s/(s−1)}`; multiplying gives `B≥A²(A^{1/s}/Θ)^{s/(s−1)}=A^γ/Θ^{γ−1}`. Equal `x_j=A/N` saturates both inequalities; the eigenvalue cap `λ_j≤e^{-m t_*}` is equivalent to `x_j≤e^{-mℓ_0}`, which for the equal-weight optimizer reads `A≤Θe^{-m(ℓ_0-t_*)}=X`; the `B/A` form follows from `(A/Θ)^{γ−1}≤e^{-(\gamma-1)m(\ell_0-t_*)}`. ∎

**Consequence.** Under a shorter-time total-trace + full-gap hypothesis the exact one-torus defect envelope is `Ψ_s(A,Θ)`; the repaired `FT-W^rep`/`FT-W^cub` bound `2log(1+A)` is sharp up to the explicit second-time saving `log(1+B)`. At `s=2, Θ=1, A=δ_*`, `B_min=2.00184×10^{-8}`, so the saving is `<2.1×10^{-8}`; at the report sharpness realization (`ℓ_0=20,t_*=19,Θ=1,A=e^{-1}`), `γ=21` and `B_min≈e^{-21}`, matching its `D→30log(1+e^{-1})` limit. This answers the quantitative question left by report/282 ("is the one-time `2log(1+θ)` upper envelope sharp?") affirmatively: **no improved single-shorter-time budget of practical size exists**; the only material gain comes from choosing the single cubic box (Theorem 1) or using two-time traces directly.

### 1.3 Theorem 3 - Repaired level-uniform `SC-W*` with sharp Gram constants and exact optimization (`PROVED-CONDITIONAL`)

**Setup (`QUOTE` report F2 / SDPI_GRAM_CLOSE Prop. 3).** On `L^2(μ')`, with `A(f)=μ'(Var(f|c))`, `B(f)=E_n^c(F_f)`, `E'(f)=E'_{n'}(f)` (`n'=2n`), the split `S(n',n;C_A,C_B)` is equivalent to `(C_A−α)(C_B−β)≥δ²`, `α<C_A`, `β<C_B`, with `α=||T^{-1/2}T_AT^{-1/2}||`, `β=||T^{-1/2}T_BT^{-1/2}||`, `δ²=||T^{-1/2}T_AT^{-1/2}T_B^{1/2}...||` as in report §3.1 (Gram criterion). Level-uniform SDPI rates mean constants independent of level `j`, torus, cutoff, tuning, and intermediate law.

> **Theorem 3 (`SC-W*` sharp form, `PROVED-CONDITIONAL` on the displayed level-uniform rate bounds).** Let `n_j=2^j n_0`, `j=1,…,k`, and suppose at every level and every intermediate law there exist `C_A^0=u=1+a+m` (`a≥0`, `m>0`), `K_β,K_δ<∞` independent of `j` such that
> \[
> \alpha_j\le u-m,\qquad \beta_j\le 1+\frac{K_\beta}{n_j},\qquad \delta_j^2\le \frac{K_\delta}{n_j}.
> \tag{1.3}
> \]
> Then `S(n_j,n_{j−1};u,1+K/n_j)` holds at every level with the **sharp Gram constant**
> \[
> K=K_\beta+\frac{K_\delta}{m},
> \tag{1.4}
> \]
> and the exact product over all levels is
> \[
> \Gamma_\infty:=\prod_{j=1}^\infty\left(1+\frac{K}{2^j n_0}\right)\ \le\ \exp\!\left(\frac{K}{n_0}\right)
> \qquad\Big(\text{sharp over all }k:\ \Gamma_k\le\Gamma_\infty<\infty\Big).
> \tag{1.5}
> \]
> Cor. 102 then gives diagonal `BP(n_k,ϖ)` and `BP_loc(n_k,ϖ)` with
> \[
> \varpi=\min\!\Big(\frac12,\frac1u\Big)\exp\!\Big(-\frac{K}{n_0}\Big),\qquad
> m_*^{\rm imp}=\frac{\varpi}{16e^2\ell}.
> \tag{1.6}
> \]
> Optimizing `u>1+a` (`u=1+a+m`) gives the exact boundary threshold and optimum:
> \[
> K_\delta^*=\frac{n_0(1-a)^2}{2};\qquad
> \begin{cases}
> K_\delta\le K_\delta^*:\ & u_{\rm opt}=2,\ m_{\rm opt}=1-a,\ K=K_\beta+\dfrac{K_\delta}{1-a},\ \varpi_{\max}=\dfrac12 e^{-K/n_0},\\[2mm]
> K_\delta>K_\delta^*\text{ or }a\ge1:\ & c=\dfrac{K_\delta}{n_0},\ m^*=\dfrac{c+\sqrt{c^2+4c(1+a)}}{2},\ u_{\rm opt}=1+a+m^*,\\[1mm]
> &\ K=K_\beta+\dfrac{K_\delta}{m^*},\ \varpi_{\max}=\dfrac{1}{u_{\rm opt}}e^{-K/n_0}.
> \end{cases}
> \tag{1.7}
> \]
> (If the rate bounds are quoted on the coarse scale `n_{j-1}` instead of `n_j`, every `n_j` in (1.3) is replaced by `n_{j-1}` and (1.5)-(1.6) keep the same `K` with exponent `2K/n_0`; the pair of factors of 2 here are exactly the report printed losses `K=K_β+2K_δ/m` and `exp(2K/n_0)`, both removable when the bound is on `n_j`.)

**Proof.** `(u−α_j)(1+K/n_j−β_j)≥m·(K−K_β)/n_j=K_δ/n_j≥δ_j^2` proves (1.4). For (1.5), `log Γ_k=Σ_{j=1}^k log(1+K/(2^j n_0))≤Σ K/(2^j n_0)<K/n_0`. For (1.7): for `u≤2` the prefactor `min(1/2,1/u)=1/2` and `K` decreases with `m`, so `u=2` is optimal on `u≤2`; for `u≥2`, `∂/∂m[−log u−(K_β+K_δ/m)/n_0]=−1/u+K_δ/(n_0 m²)`, vanishing iff `m²=c(m+1+a)`; the derivative is positive below `m^*` and negative above; at `u=2` (`m=1−a`) this threshold is `K_δ=n_0(1−a)²/2`. ∎

**Table (`checks.log` §3; `K_β=0,a=0,n_0=2`, `K_δ^*=1`):**

| `K_δ` | `m_opt` | `u_opt` | `K` | `ϖ_max` | naive `u=2` `ϖ` | gain |
|---:|---:|---:|---:|---:|---:|---:|
| 0.5 | 1.000 | 2.000 | 0.500 | 0.38940 | 0.38940 | 1.00× |
| 1 | 1.000 | 2.000 | 1.000 | 0.30327 | 0.30327 | 1.00× |
| 2 | 1.618 | 2.618 | 1.236 | 0.20588 | 0.18394 | 1.12× |
| 4 | 2.732 | 3.732 | 1.464 | 0.12886 | 0.06767 | 1.90× |
| 10 | 5.854 | 6.854 | 1.708 | 0.06210 | 0.00337 | 18.4× |

**Scope.** `(1.3)` remains `OPEN` for actual Wilson: neither the all-`f` bounds `β_j−1≤K_β/n_j`, `δ_j²≤K_δ/n_j` nor the `α_j` margin are proved at the top Wilson step/intermediate non-Wilson laws (only `α≤1+O(β_W)` at small `β_W`; report RP-Gaussian obstruction `δ²=675/124`). The theorem moves the **consumer chain** `(H1)+(H2)_diag ⇒ BP(n_k,ϖ) ⇒ BP_loc` only, with sharper constants and the exact level-uniform quantifier.

### 1.4 Theorem 4 - Finite-group pure-link separators

#### 4A. Reverse separator for every nontrivial finite group (`PROVED` class theorem; `COUNTEREXAMPLE` in constrained pure-link class)

Let `G` be any finite group, `|G|=q≥2`, `b=2^k`, even `L_0≥2n_0+4`, `V=L_0^4`, fine torus `Λ_{bL_0}^4`. Define the flat-coarse-refinement law `dμ_G(U)=W_G(U)dU_Haar/Z_0`, `W_G(U)=1{c_b(U)` is a flat `G`-connection`}`. The statements `(H2)_diag` with `(C_{A,j},C_{B,j})=(1,1)`, `Γ=1`, and `BP_loc(n_k,1)` are quoted/proved in report; the new transferable content here is the **uniform count bound and exact table**.

> **Theorem 4A (`PROVED`).** For every finite group `G` with `|G|≥2`:
> \[
> Z(S)=N_G\,q^{-3V-1},\qquad Z(2S)=N_G\,q^{-48V-1},\qquad
> D(G)=16\log Z(S)-\log Z(2S)=15\log\frac{N_G}{q},\qquad N_G=|\mathrm{Hom}(\mathbb Z^4,G)|.
> \tag{1.8}
> \]
> All commuting tuples with at most one nonidentity entry are distinct, giving `N_G ≥ 1+4(q−1) = 4q−3`; hence
> \[
> \frac{N_G}{q}\ge 4-\frac3q\ge\frac52,\qquad
> D(G)\ge 15\log\frac52=13.7439\ldots\gg\frac{2}{137}.
> \tag{1.9}
> \]
> Therefore **every nontrivial finite group** gives the strict separator `(H2)_diag+(BP_loc) ⇏ E`; `(H1)` and full `BP` fail (global holonomy characters), so `(H1)+(H2)_diag+BP_loc ⇒ E` is untouched and remains `OPEN` in pure-link classes. The single-orbit control (report §2.8) has `(H1),(H2),BP_loc` and `D=−15log q<0`, losing reflection positivity; no counterexample to the `(H1)`-augmented direction is obtained.

**Exact enumeration (`PROVED` finite integer counts; `checks.log` §4).** `N_G` is computed as `Σ_{x,y commuting}|{(z,w)∈C(x)^2∩C(y)^2:zw=wz}|` and verified against brute-force commuting 4-tuples for `Z2..Z6, Z2×Z2, Q8, D8, S3`; `N_Q8=736`, `N_2T=5856` reproduce report.

| `G` | `|G|` | `N_G` | `N_G/|G|` | `D(G)` |
|---|---:|---:|---:|---:|
| `Z2` | 2 | 16 | 8 | 31.1916 |
| `Z3` | 3 | 81 | 27 | 49.4376 |
| `Z4` / `Z2×Z2` | 4 | 256 | 64 | 62.3832 |
| `Z5` | 5 | 625 | 125 | 72.4247 |
| `S3` | 6 | 126 | 21 | 45.6678 |
| `Z6` | 6 | 1296 | 216 | 80.6292 |
| `Z8` / `Z2×Z4` / `Z2^3` | 8 | 4096 | 512 | 93.5749 |
| `Q8` / `D8` | 8 | 736 | 92 | 67.8268 |
| `Z9` | 9 | 6561 | 729 | 98.8751 |
| `A4` | 12 | 576 | 48 | 58.0680 |
| `S4` | 24 | 2016 | 84 | 66.4623 |
| `2T` (`⊂SU(2)`) | 24 | 5856 | 244 | 82.4575 |

Rational certificate for (1.9): `ln(5/2)=2∑_{k≥0}(3/7)^{2k+1}/(2k+1) > 2(3/7+(3/7)^3/3)=312/343=0.9096>13/15`, so `15ln(5/2)>13≫2/137`. The smallest defect in the table is `S3` (`45.67`), still `3129×` the threshold. No claim of minimality over all finite groups is made; (1.9) holds uniformly.

#### 4B. Full-support forward separator for every finite abelian `G` (`PROVED` class theorem; `COUNTEREXAMPLE` in full-support positive-density pure-link class)

Let `G` be finite abelian, `|G|=q≥2`, `b=2^k≥2`, even `L_0≥2n_0+4`, `n_0≥2`, `M=bL_0`, `n'=bn_0`, `S={y∈(Z_M)^2: (y_2,y_3)∉(bZ_{L_0})^2}`, `|S|=M^2−L_0^2=(1−b^{-2})M^2`, and `ℓ_y` the non-path direction-1 lines (those not in the composite straight-path block map `c_b`). Fix `m∈(0,1)` (use `m=1/2`).

**Spatial slice `μ_sp` (extension of report).** Draw latent `τ∈G` uniformly; conditionally draw i.i.d. `σ_y∈G` (`y∈S`) with
\[
\Pr(\sigma_y=\tau+\varepsilon\,\mid\tau)=\frac{1+(q-1)m}{q}\ \text{ if }\varepsilon=0,\qquad
\frac{1-m}{q}\ \text{ if }\varepsilon\in G\setminus\{0\}.
\]
On each line `ℓ_y` draw its `M` spatial links i.i.d. Haar on `G` conditioned on the line product `∏_{e∈ℓ_y}U_e=σ_y`; all other spatial links are i.i.d. Haar independent. Let `μ_sp` be the law.

> **Lemma 4B (`PROVED`).** `μ_sp` is `G`-gauge invariant with strictly positive density w.r.t. product Haar on all spatial links, bounded by
> \[
> (1-m)^{|S|}\le \frac{d\mu_{\rm sp}}{dU_{\rm Haar}}\le \bigl(1+(q-1)m\bigr)^{|S|}
> \tag{1.10}
> \]
> (`q=2,m=1/2`: `2^{-|S|}≤density≤(3/2)^{|S|}`). Every link set meeting each `ℓ_y` in a proper subset (in particular every contractible box/cube of side `<M`) is exactly product-Haar; `c_{b*}μ_sp` is product Haar on `Λ_{L_0}^3`; for every nontrivial character `χ` of `G` and `f_χ(U)=|S|^{-1}Σ_{y∈S}χ(σ_y(U))`:
> \[
> \mathbb E f_\chi=0,\qquad E[f_\chi\mid c_b]=0,\qquad
> \operatorname{Var}(f_\chi)=\frac1{|S|}+\Bigl(1-\frac1{|S|}\Bigr)m^2\ge m^2,
> \tag{1.11}
> \]
> and
> \[
> E_{n'}^{(3D)}(f_\chi)\le\frac{M^3 n'}{|S|^2}\le \Bigl(1-\frac1{b^2}\Bigr)^{-2}\frac{n'}{M}.
> \tag{1.12}
> \]

**Proof.** Density: conditional on `τ`, each `σ_y` has density `q w(σ_y−τ)` relative to uniform, with `w(0)=(1+(q−1)m)/q`, `w(g≠0)=(1−m)/q`; projecting each line's `M` iid Haar links to their product gives uniform line holonomies, density `q^{|S|}P(σ)` with `P(σ)=q^{-1}Σ_τ∏_y w(σ_y−τ)`; using `q w(g)≥1−m` for all `g` and `q w(0)≤1+(q−1)m` yields (1.10). Proper-subset marginals are Haar because the remaining links absorb the line product uniformly. For a character `χ`, `q·E[χ(ε)\mid\tau]=(1+(q−1)m)+(1-m)(−1)=qm`, so `Eχ(ε)=m`; hence `E[χ(σ_y)\mid\tau]=χ(\tau)m`, `Eχ(σ_y)=0`, and for `y≠y'`, `E[χ(σ_y)\overline{χ(σ_{y'})}]=E[\chi(\tau)\overline{\chi(\tau)}]m²=m²`, giving (1.11). For (1.12), only the `≤n'^2` lines meeting a cube's `n'×n'` transverse footprint can have `σ_y` changed by conditioning; for each, `||χ(σ_y)−P_xχ(σ_y)||_2≤||χ(σ_y)−Eχ(σ_y)||_2=1`; averaging `M³` translates gives `E'≤(1/n'^3)M³(n'^2/|S|)²=M³n'/|S|²`. ∎

**4D layered law and separator (`PROVED`).** On `Λ_M^4`, set temporal links i.i.d. Haar (direction 0) independent, and each time slice's spatial links an independent copy `μ_sp^{(t)}`; no temporal plaquettes; full support positive density on all 4D links; every contractible 4D box is product-Haar; reflection-positive across time planes; rank-one temporal transfer ⇒ `θ_i≡0`, `D=0` (`E` and FVC exact); `c_{b*}μ` product Haar ⇒ coarse `(H1)` `BP(n_0,1)`. Let `f_4(U):=f_χ(U|_{t=0})`; then `E[f_4\mid c_b]=0`, `μ(Var(f_4\mid c_b))=Var(f_χ)≥m²`, `E^c_{n_0}(F_{f_4})=0`, and the exact 4D slice count gives
\[
E'^{4D}_{n'}(f_4)=E^{(3D)}_{n'}(f_\chi)\le\Bigl(1-\frac1{b^2}\Bigr)^{-2}\frac{n_0}{L_0}.
\]
Hence any composite split `S(n',n_0;C_A,C_B)` forces `C_A ≥ (1−b^{-2})^2 m^2 (L_0/n_0)`; along diagonal `L_{0,k}→∞` the dyadic composition lemma gives `C_AΓ ≥ (1−b^{-2})^2 m^2 (L_{0,k}/n_0)→∞`, contradicting uniform `(H2)_diag`. Constants: `b=2,m=1/2 → C_AΓ≥9L_0/(64n_0)`; `b=4 → ≥225L_0/(1024n_0)`; `b=8 → ≥3969L_0/(16384n_0)`. Thus `E+FVC+(H1)+RP ⇏ (H2)_diag` in a full-support, positive-density, locally-Haar pure-link `G` gauge class for every finite abelian `G`; in particular this gives `U(1)`-valued links (`G=Z_q⊂U(1)`) and `SU(2)`-valued links (`G=Z_q` embedded as the diagonal subgroup `diag(e^{2πik/q},e^{-2πik/q})⊂SU(2)` for every `q≥2`). Nonabelian `Q_8,2T` are covered only by Theorem 4A. `BP_loc` for these full-support layered measures remains **`OPEN`** (the trial `f_4` is a global winding-line average, not a local function of Def. 83; no claim either way).

---

## 2. Exact trace-multiplicity budgets and numerical ledger

1. **Exact transfer-multiplicity identity (`PROVED`; verified 200 random spectra).** With `a_e=Σ_jλ_{e,j}^n`, `Z=Σa_e`, `Z^{(2)}=Σ_eΣ_jλ_{e,j}^{2n}`, `π_e=a_e/Z`, `m_e=a_e²/(Σ_jλ_{e,j}^{2n})`, `R_1=π_0`, `R_2=Σ_eπ_e²`, `m_f=(R_2−R_1²)/Σ_{e≠0}π_e²/m_e`,
   \[
   e^{-b}=\frac{Z^{(2)}}{Z^2}=\frac{R_1^2}{m_0}+\frac{R_2-R_1^2}{m_f}.
   \tag{2.1}
   \]
   `checks.log` §6 verifies (2.1) to `<1e-12` on 200 random positive spectra.
2. **Uniform effective-multiplicity budget (`NUMERICAL` roots of `PROVED` monotone equations; verified against TWIST_FVC_BRIDGE).** Solving `15[\log M−\log((1−η)^2+η^2/7)]=2/137` (`coarse zero flux`, rank-spread profile) gives exactly:
   `η_*(1)=4.865165×10^{-4}`, `η_*(1.0005)=2.366565×10^{-4}`, `η_*(1.0009)=3.68198×10^{-5}`, `η_*(M_max)=0` at `M_max=e^{2/2055}=1.0009737097575747`. Closed form: `(1−η)^2+η^2/7=M e^{-2/2055}`.
3. **Cubic effective-multiplicity ceiling (`PROVED`/`NUMERICAL`).** Under Theorem 1 with `θ_3(t_*)≤M e^{-m t_*}`, `(B_*)` holds iff `M≤δ_* e^{m(S_N−t_*)}`; equivalently `M_max=δ_* e^{mS}` at `t_*=0` or `M_max=δ_* e^{m(S−t_*)}` for general reference time. Values: `m(S−t_*)=5.908870 → M≤1.000`; `6.5 → 1.806`; `7.627788 → 5.578`; `8 → 8.094`; `10 → 59.81`. Thus at the old four-torus `M=1` scale (`mS=7.6278`) the cubic contract already tolerates multiplicity `5`.
4. **Cubic flux-orbit budgets (`PROVED` algebra; orbit factors from earlier working reports).** If neutral excitations vanish and the lowest flux orbit at energy `Δ_f` has size `m_or∈{1,3,7}` (cubic symmetry alternatives: singlet `1`, weight-1/2 orbit `3`, all-seven `7`), then `φ(S)≤m_or e^{-Δ_f S}≤δ_*` iff
   \[
   Δ_f S\ge\log(m_{\rm or}/\delta_*)\in\{5.9089,\ 7.0075,\ 7.8548\}.
   \]
   The all-seven budget `7.8548` improves on the old factor-7 four-torus necessary gap `log(7/q_*)=8.944419` by `1.0896`; the cubic orbit alternative replaces `7` by `3` or `1` (report).
5. **Per-torus FVC thresholds (re-verified rational/Decimal, `PROVED`).** `η_*=e^{1/2055}−1=4.867364226×10^{-4}`, `C_opt=1/η_*=2054.50004055`, `log C_opt=7.62778780806`; `t_i=f^{-1}(2/(137w_i))=(0.000913242517, 0.001828157642, 0.003663036489, 0.007353207196)` for `w=(8,4,2,1)`; distinct trace-route quantity `1−e^{-1/2055}=4.864996255×10^{-4}` (do not conflate with `η_*`). `x_*=0.002711571818314`, `δ_*=e^{x_*}−1=0.002715251454291`, `L_*=5.908870713203`, `δ_*/η_*=5.578`, `L_4−L_*=1.718917094858` (22.5349%).

---

## 3. Bridge map to adjacent openings and consumer chains

| Result (this report) | Exact implication / budget | Downstream target moved | Status for actual Wilson |
|---|---|---|---|
| Thm 1 `FT-W^cub` | full gap `m` + total `θ_3(t_*)≤Θ` on **one cubic torus** + `m(S−t_*)≥log(Θ/δ_*)`, `δ_*=2.715251×10^{-3}` ⇒ `(B_*)` ⇒ `E` | Opening 38 `FT-W` ⇒ Opening 3/4 principal-box trace contract `(B_*)`; report cubic twist window `r_min/r_1c/r_all`; replaces four-torus `η_*` budget | `PROVED` implication; dynamical `m,Θ,(S−t_*)` `OPEN` |
| Lemma 2 two-time extremal | `θ(2ℓ_0)≥A^γ/Θ^{γ−1}`, `b≤2log(1+A)−log(1+A^γ/Θ^{γ−1})`; repair `2log(1+X)` is within `O(Ae^{-(γ−1)mτ})` | Opening 38 exact FVC budget sharpness; no material slack left in shorter-time trace direction | `PROVED` algebra; dynamics `OPEN` |
| Thm 3 `SC-W*` | level-uniform `α_j≤u−m`, `β_j−1≤K_β/n_j`, `δ_j²≤K_δ/n_j` ⇒ `K=K_β+K_δ/m`, `Γ_∞≤e^{K/n_0}`, optimized `ϖ,m_*^{imp}` | Opening 38 `SC-W` ⇒ Opening 23 `(H2)_diag` ⇒ Cor.102 consumer `BP(n_k,ϖ)`/`BP_loc`; constants for Opening 13/14/15/16 SDPI targets | `PROVED-CONDITIONAL`; all-`f` rate bounds `OPEN` |
| Thm 4A reverse separators | every nontrivial finite `G`: `(H2)` `(1,1,1)`, `BP_loc(n_k,1)`, `D(G)=15log(N_G/|G|)≥15log(5/2)>2/137`, `(H1)`/`BP` fail | Opening 38 separator ledger; Opening 23 `H2 without uniform BL`; isolates that `(H1)`-augmented direction stays `OPEN` | `PROVED` in constrained class; not actual Wilson |
| Thm 4B full-support forward | every finite abelian `G`: positive density, locally Haar, `D=0`, `(H1)` `BP(n_0,1)`, `Var≥m²`, `E'≤c_b n_0/L_0`, so `(H2)_diag` fails with `C_AΓ→∞` | Opening 38 `SC-W` separator; removes singular-support objection for all finite abelian `G`; `BP_loc` left `OPEN` | `PROVED` in constrained class; not actual Wilson |
| Exact trace budgets | (2.1), `η_*(M)` table, cubic `M_max`, orbit budgets `log(m_or/δ_*)` | Opening 38 `FT-W` multiplicity side; Opening 5 truncation/positivity calibration | `PROVED`/`NUMERICAL` algebra; Wilson inputs `OPEN` |

**What changed versus report Opening 32 (delta).** (a) The repaired `FT-W` budget is no longer stuck at the four-torus uniform `η_*`: the single-cubic contract gives `δ_*` = 5.578× larger trace allowance and saves 1.7189 in log-gap. (b) `SC-W*` has exact sharp Gram/summability/optimization constants with both report printed factor-2 losses removed (fine-scale convention). (c) Reverse separators now cover **every** nontrivial finite group with a uniform proof and exact table; full-support forward separators extend from `Z_2` to every finite abelian `G` with exact density/Var constants. (d) Exact two-time extremal bounds show the repaired single-trace envelope is sharp to `2×10^{-8}` at the E boundary, ruling out a search for a better one-time trace budget. (e) No actual 4D SU(2) Wilson implication moves from `OPEN` to proved.

---

## 4. Reconciliation / errata ledger (Opening 38)

| ID | Item | Status | Correction / note |
|---|---|---|---|
| R1 | Literal `FT-W` (`gap≥m`, `z_i(t_*)≤Θ`, no scale inequality) | `ERRATUM`; literal implication `COUNTEREXAMPLE` (report/285/287, re-affirmed) | False: `z_i` is neutral zero-flux trace, not total `θ_i`; full gap `Δ_i` required; explicit smallness budget required. Use `FT-W^rep` or Thm 1 `FT-W^cub`. |
| R2 | `SC-W` as SDPI rates "equivalent" to `(H2)_diag`, big-`O` without level `j` | `QUANTIFIER ERROR`/overstatement (report F2) | Rates are a sufficient strengthening; constants must be uniform in level `j` (and torus/cutoff/tuning). Thm 3 gives the sharp repaired version. |
| R3 | report `K=K_β+2K_δ/m` and `exp(2K/n_0)` for fine-scale rates | `SHARPENED` (`PROVED` this report §1.3) | With `β−1≤K_β/n_j`, `δ²≤K_δ/n_j` at level `j`, sharp `K=K_β+K_δ/m` and `Γ_∞=∏(1+K/(2^j n_0))≤exp(K/n_0)`. If rates are on coarse `n_{j−1}`, use `exp(2K/n_0)` (no error in report Thm 1). |
| R4 | report printed boundary `K=K_0+2K_1+4K_1(1+a)/(1−a)` (`a=0: K_0+6K_1`) | `ERRATUM` (caught by report; unchanged) | From its own `K(m)` at `u=2`: `K_0+2K_1+8K_1/(1−a)` (`a=0: K_0+10K_1`). Logs used correct `K`; no effect on positive results. Thm 3 here uses the clean rate-form constants. |
| R5 | report Lemma 2.1 set "both odd" vs `|S|=3M^2/4` | `ERRATUM` (definition only; report F3) | Correct set "not both even"; literal set still diverges `C_A≥L_0/(16n_0)` (exact-zero sharpening report makes both moot in the singular model). |
| R6 | Separator constants `(9/16)L_0/n_0`, `9L_0/(16n_0)`, `(1−b^{-2})^2L/n` | `VALID BUT NON-SHARP` | Exact cube form `E'=0`, `C_A=∞` at one step in singular layered models (report); full-support Thm 4B retains finite `Var≥m²` bounds and diverges only along the diagonal via `C_AΓ≥const·L_{0,k}/n_0`. |
| R7 | `η_*` vs `1−e^{-1/2055}` vs `x_*` notation collisions | `CLARIFIED` (`checks.log` §1) | `η_*=e^{1/2055}−1=4.867364×10^{-4}` (uniform four-torus single-time); `1−e^{-1/2055}=4.864996×10^{-4}` (TWIST_FVC trace route); `δ_*=e^{x_*}−1=2.715251×10^{-3}` (cubic trace); `c=1/8192=1.2207×10^{-4}` (standard cubic seed). Distinct constants; do not relabel. |
| R8 | report minor `K_1^*` boundary formula also flagged in report | `NOTE` | Our Thm 3 derives its own exact threshold `K_δ^*=n_0(1−a)^2/2` in the sharp rate parametrization; no reliance on the report `K_1^*` algebra beyond prior-art credit. |
| R9 | report full-support separator limited to `Z_2`; `BP_loc` open | `EXTENDED` / still `OPEN` | Thm 4B extends full support/local Haar/E/H1/`Var≥m²` to every finite abelian `G` with exact density bounds; `BP_loc` for full-support layered laws remains `OPEN` (global winding-line average is not a Def.-83 local function). |
| R10 | report reverse separator examples only `Z_N,Q8,2T` | `EXTENDED` | Thm 4A gives universal `N_G≥4|G|−3`, so every nontrivial finite group works with `D≥15log(5/2)>2/137`; exact table for 16 groups. |

---

## 5. External scope audit and credit (integrated report, verified 2026-12-23)

These are verified external facts recorded in `[internal archive]` (snapshot 2026-12-23 04:20Z), not new mathematical inputs; none closes or refutes `E`, `(H1)`, `(H2)`, or `P`.

- **Baseline:** Clay Mathematics Institute Yang-Mills page still "Unsolved"; KITP Yang-Mills Working Group statements 3 (Nov 9, 2026) and 4 (Nov 25, 2026) validate formal existence proof statements but neither endorses nor establishes uniqueness or a mass gap.
- **OpenAI October package:** `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0; `submissions/openai-20261028/submission`, 9,477 Lean files) - Lean-checked Wightman QFT from 4D Wilson lattice for every simple compact `G`, explicitly **no unique infinite-volume limit and no mass gap**. It supplies no estimate for our `E/H1/H2/P`; its statement/consumer architecture and verification protocol are comparison only; keep LICENSE/NOTICE.
- **Alpöge-Sussman:** `https://github.com/ethanwsussman/Yang--Mills-LLM-experiment` (no license file; **cite only, do not copy**): SU(2) only, subsequential, one renormalized-Lagrangian-density observable, OS axioms, asymptotic freedom; no gap; Shoal #11 full build ~9h54m with standard axioms. No statement-fidelity implication changes our repaired bridge ledger.
- **Shoal:** `https://shoal.club/shoal/yang-mills-mass-gap`, issues #8 (V-2 isolated rerun) and #11 (V-5 replay, no mass gap, SU(2), one observable, subsequential); verification discipline (mode-separated reruns, banned tokens, no "green verify with nothing checked") adopted as methodology context only.
- **Cohen, "One phase or many?"** (Nov 27, 2026, Other Mindset): claimed Lean equivalences inside OpenAI hierarchy - one phase ↔ lattice limit clusters ↔ unique heat-invariant vector ↔ character space ≤1 point; not replayed by us, `CLAIMED`; contextual for uniqueness/statement fidelity. Our `FT-W^cub` and `SC-W*` are quantitative finite-volume budget statements inside mass-gap route/mass-gap routeI, not an existence or one-phase proof.
- **Adjacent lower-dimensional / external results (no 4D weak-coupling input):** Goldstein-Guevara scalar QED3/3D abelian Higgs (`marikgoldstein/qed3-mass-gap`, Apache-2.0, Hexagon 2611.00321v2/2611.00369v2 CC-BY-4.0; 3D, not pure YM); Francescato 3D SU(2) Wilson (Hexagon 2612.00919v3/2612.03348v2, CC-BY-4.0, unrefereed 3D); Misumi arXiv:2612.00849 (`R^2×T^2` 't Hooft flux, not `R^4`); Piazza-Shen arXiv:2610.35286 (2D SU(N) LSI all couplings, not 4D); Nissim arXiv:2510.22788 (large-N U(N) 't Hooft); Shen arXiv:2611.39042 (anisotropic semi-strong); Grover arXiv:2611.07400 and OpenAI Haldane purity bootstrap (method template only); rStation #2/#4/#10/#11/#20 (AI-generated, unrefereed, no explicit license, cite only; strong-coupling constants not 4D continuum); `arhancanli/yang-mills-mass-gap` (WIP conditional reduction, threshold 0.058, no licence, cite only); Yi Yu Zenodo 25530047 (certified SU(3) plaquette at β=6, fixed spacing, no licence, cite only); all full-claim flood items `NO-BEARING`. See `[internal archive]` §7-§8 for full credits and licence constraints.
- **Reusable Lean/infrastructure credits (Apache-2.0/CC-BY-4.0, no 4D gap input; from report):** `bharathsrivats/fisher-lorentz-formalization` (Apache-2.0; strong-coupling Wilson area law/clustering Lean templates, not mass gap); `ColinBundschu/mass-gap` (Apache-2.0, Zenodo 22018060; in-progress finite truncation/representation-theory Lean); `scottnarmstrong/yang-mills-informalization` (Apache-2.0) and `hairer/humanise-yang-mills` (CC-BY-4.0; free-field control PR #339); `AIdevsmartdata/yang-mills-lean-statement` (Apache-2.0; candidate statement guards); `scottnarmstrong/balaban-lean` (Apache-2.0); `Agience/entroptics-mass-gap` (code Apache-2.0, paper CC-BY-4.0); da Silva Jr Zenodo 25508176 (MIT), SYLforge, Maloney Zenodo 24628312 (CC-BY-4.0), George Zenodo 23227070 (CC-BY-4.0), Rémondière Zenodo 24287758 (CC-BY-4.0), One Cube Hexagon 2610.00341v7 (CC-BY-4.0), six-author Preprints 202611.1282.v4/anaxia-research/4Y-M (MIT); rStation papers cite-only (no explicit licence, AI-generated, unrefereed). Full credits/licences in `[internal archive]` §7-§8.
- **Bottom line from report:** no external result supplies an estimate closing `E/H1/H2/P`; all remain `OPEN`.

**No external file was copied; unlicensed repos (Alpöge-Sussman, arhancanli, rStation, Yi Yu) are cited only.**

---

## 6. Reproducibility and limitations

- `checks.py` (pure Python 3.9 stdlib: `decimal`, `fractions`, `itertools`, `math`, `random`) → `checks.log`; run `python3 checks.py` in this directory (**200 PASS / 0 FAIL**, exit 0). It verifies:
  1. all constants (`η_*`, `C_opt`, `t_i`, `x_*` 80-digit bisection and rational bracket `271157/10^8<x_*<271158/10^8`, `Φ_*(13/5000)<2/137`, `δ_*`, `L_*`, gain ratios, six cubic twist thresholds);
  2. cubic-transport equivalences, multiplicity table, exact attainment of transport inequality, flux-orbit budgets;
  3. two-time extremal formula for `s=2,3,20/19,32,5/2` (exact Decimal equal-spectrum identity to `1e-70`) and boundary correction;
  4. sharp Gram equality, exact infinite dyadic product vs `exp(K/n_0)`/`exp(2K/n_0)`, analytic optimization checked against grid, derivative sign switch at `K_δ^*`;
  5. exact finite-group multiplication tables and `N_G` for 16 groups (fast bitset count cross-checked against brute-force commuting 4-tuples for `Z2..Z6,Z2×Z2,Q8,D8,S3`; `N_Q8=736`,`N_2T=5856`); universal `N_G≥4|G|−3`; `15ln(5/2)>13>2/137`; flat-coarse defect identity;
  6. full-support abelian construction: weight normalization, character moments `Eχ(ε)=m`, exhaustive density bounds and normalization for `q=2,3,4`, `Var(f_χ)≥m²`, exact `c_b` constants `b=2,4,8`;
  7. exact multiplicity identity on 200 random spectra, `η_*(M)` roots vs TWIST_FVC table, `M_max`, cubic `M_max` table.
- **Limitations / non-claims.** (1) No actual finite-β 4D SU(2) Wilson theorem: `FT-W^cub`'s gap/trace/scale inputs, `SC-W*`'s level-uniform SDPI bounds, and all Clay inputs remain `OPEN`. (2) The separators (Theorems 4A/4B) live in constrained/flat-refined or layered no-temporal-plaquette pure-link classes; they do not refute actual-Wilson `E⇒H2` or `(H2)+BP_loc⇒E`, and `(H1)+(H2)_diag+BP_loc ⇒ E` remains unrefuted/OPEN. (3) `FT-W^cub` inherits the report equivalence `E⇔(B_*)` and universal-PSTS inequality; `x_*` is the best proved threshold for `Φ_*`, not claimed as the true sharp Wilson threshold. (4) Theorem 3 is exact best algebra from the displayed Gram bounds, not an improvement of the underlying SDPI criterion; real-Wilson validity of those bounds is `OPEN`. (5) Numerical roots are high-precision Decimal bisections of proved monotone equations plus rational brackets where stated; no numerical Wilson data is used as proof.

## 7. OPEN / blockers

- **OPEN (actual Wilson):** full gap `m`, total short-time trace `Θ` and transport scale `S−t_*` for `FT-W^cub`; all-`f` level-uniform `α_j,β_j,δ_j` bounds for `SC-W*`; `E` and `(B_*)`; `(H2)_diag`; `(H1)`; `BP_loc`; `(H1)+(H2)_diag+BP_loc ⇒ E`; existence of the Clay continuum limit and mass gap.
- **OPEN (separator scope):** whether `BP_loc` holds or fails for the full-support layered finite-abelian measures of Theorem 4B; whether `E+FVC+(H1)+RP+BP_loc ⇏ (H2)_diag` (if `BP_loc` holds) or the compact `U(1)` Villain S2 layered model can be upgraded to include coarse `(H1)`.
- **No blockers** for the algebra/checks/separator deliverables in this slot; all requested files exist and reproduce.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
