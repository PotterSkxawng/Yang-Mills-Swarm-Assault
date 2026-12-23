# Weighted coherence vs M2: exact fibre factors, harmonic criterion, RP leakage family

**Slot:** report (Opening 15, role B2 Breach-Independent) · **Date:** 2026-12-23

**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`.

---

## 0. Verdict at a glance

1. **Exact fibre-factor equivalence (`PROVED`, sharp constants).** For any positive block operator `T=[[A,B],[B*,D]]` on `H_c⊕H_v` with `A,D>0`, put
   \[
   \Lambda:=\|A^{-1/2}BB^*A^{-1/2}\|
   =\sup_{g\ne0}\frac{\|B^*g\|^2}{\langle g,Ag\rangle},
   \qquad
   \kappa:=\|A^{-1/2}BD^{-1}B^*A^{-1/2}\|
   =\sup_{g\ne0}\frac{\langle B^*g,D^{-1}B^*g\rangle}{\langle g,Ag\rangle},
   \]
   and `m:=λ_min(D)`, `M:=λ_max(D)=||D||`, `α_D:=||D^{-1}||=1/m`. Then
   \[
   \boxed{\ M^{-1}\Lambda\ \le\ \kappa\ \le\ m^{-1}\Lambda=\alpha_D\Lambda\ }
   \tag{0.1}
   \]
   and **both constants are exact and optimal**. On the cube-average family,
   \[
   c_0^{-1}\Lambda\le M^{-1}\Lambda\le\kappa\le\alpha_D\Lambda\le\alpha\Lambda,
   \qquad
   \alpha_D\le\alpha\le\frac{\alpha_D}{1-\kappa},
   \tag{0.2}
   \]
   where `c_0=(L/n)^4` is the universal upper bound for `T` on a coarse torus of side `L` and coarse cube side `n` (`n'=2n`), `τ=||D||≤c_0`, and `α=||T^{-1/2}PT^{-1/2}||=1/λ_min(D-B^*A^{-1}B)`. The exact dictionary is `Λ↔κ` with fibre factors `(m^{-1},M^{-1})=(α_D,1/τ)`, and `c_0` replaces `τ` as a uniform a priori ceiling on fixed-aspect tori.

2. **Exact (W)↔M2 equivalence up to fibre factors (`PROVED`).** Writing the weighted coherence constant `C_W:=n'^2Λ=sup_g ||Σ_x w_x(g)||^2/(n'^6 A(g))` in `d=4`, inequality (0.1) gives
   \[
   \frac{C_W}{n'^2 M}\le\kappa\le\frac{\alpha_D C_W}{n'^2}.
   \tag{0.3}
   \]
   Hence on any class with uniform `0<m_0≤λ_min(D)` and `λ_max(D)≤M_0<∞`, **weighted coherence (W) and direct M2 (`κ≤K/n'^2`) are equivalent with exact best-constant conversion** `κ≤C_W/(m_0 n'^2)` and `C_W≤M_0 n'^2κ`. If only `m_0>0` holds, (W)⇒M2 but not conversely (exact S2 block); if only `M_0<∞` holds, M2⇒(W) but not conversely (exact S1 block). Thus both fibre sides are genuinely needed; the often-quoted one-sided `α_D` bound is only the upper half.

3. **Direct compressed-operator criterion (`PROVED` for the exact harmonic form; `COUNTEREXAMPLE` for coarse-only forms).** Let `G:=U^*T^{-1}U` on `H_c`, `S:=A-BD^{-1}B^*`. Then `G=S^{-1}`, `G≥A^{-1}`, and for `0≤ε<1`
   \[
   \boxed{\ \kappa\le\varepsilon
   \iff G\preceq(1-\varepsilon)^{-1}A^{-1}
   \iff \|A^{1/2}(G-A^{-1})A^{1/2}\|\le\frac{\varepsilon}{1-\varepsilon},\ }
   \tag{0.4}
   \]
   equivalently `κ=1-1/λ_max(A^{1/2}GA^{1/2})`. This criterion is exact in every positive block and uses only compressions of `T` and `T^{-1}` to `H_c`. By contrast, **no criterion based only on the compressions `UTU=A` and `UT²U` can decide M2**: the positive family `T_t=[[1,1],[1,t]]` (`t>1`) has `A=1`, `UT²U=2` and `Λ=1` for every `t`, while `κ=1/t` sweeps `(0,1)` (`PROVED`/`COUNTEREXAMPLE`).

4. **Exact Schur-complement bounds (`PROVED`).** With `S=A-BD^{-1}B^*` and `S_c(α)=A-B(D-αI)^{-1}B^*` for `0≤α<m`,
   \[
   (1-\kappa)A\ \preceq\ S\ \preceq\ A,
   \qquad
   \left(1-\frac{\kappa}{1-\alpha/m}\right)A\ \preceq\ S_c(\alpha)\ \preceq\ A,
   \tag{0.5}
   \]
   and `S=G^{-1}`, `(T^{-1})_{vv}=(D-B^*A^{-1}B)^{-1}=(S_v)^{-1}`, `α=1/λ_min(S_v)`.

5. **Non-Wilson reflection-positive Gaussian leakage test - new one-parameter exact family (`PROVED` algebra + `NUMERICAL` dense full-operator check; `COUNTEREXAMPLE` scoped to generic RP/block laws).** For the report block/fibre Gaussian generalization `Cov(x)=I_{2N}+(λ/N)J_{2N}` (`λ≥0`, RP; spectrum `{1,1+2λ}`), cube fraction `ρ=V/N≤1/2`, we compute the exact all-mode operator value
   \[
   \boxed{\ \kappa_\lambda(\rho)=\kappa_0^\lambda(\rho)
   =\frac{(r_\lambda-\lambda)^2}{(1+r_\lambda)\bigl(\lambda^2+(1+\lambda)^2+r_\lambda\bigr)},\qquad
   r_\lambda=\frac{\lambda\rho}{1+2\lambda(1-\rho)},\ }
   \tag{0.6}
   \]
   with the constant mode attaining the supremum for every `λ>0`, `ρ∈(0,1/2]` (exact polynomial positivity proof below). At `λ=1,ρ=1/16` this reproduces `κ=675/3619` and `Λ=675/69184`; for every fixed `λ>0` it gives persistent leakage on legal tori `ρ_n=(n/(2n+4))^4↑1/16`, while `λ=0` is product Gaussian (`κ=0`). New exact limits:
   \[
   \lim_{\rho\downarrow0}\kappa_\lambda(\rho)=\frac{\lambda^2}{2\lambda^2+2\lambda+1}>0\quad(\lambda>0),
   \qquad
   \lim_{\lambda\to\infty}\kappa_\lambda(\rho)=\frac{1-\rho}{2-\rho}
   \quad\Bigl(\rho=\tfrac1{16}:\ \frac{15}{31}\Bigr).
   \tag{0.7}
   \]
   Thus persistent RP leakage is driven by **any nonzero global rank-one coherence**, not by a special `λ=1`: the limits `λ↓0` and `n→∞` do not commute, and on legal tori `κ` stays uniformly positive for every fixed `λ>0`.

6. **Actual 4-D SU(2) Wilson status: `OPEN`.** No actual-Wilson all-`g`, all-order or all-tower bound for `(W)`, `κ≤K/n'^2`, or uniform fibre factors `α_D,τ` is proved here, and no counterexample to actual Wilson M2 is obtained. All exact equivalences, obstructions and RP computations below are Hilbert-space algebra, abstract block tests, or non-Wilson Gaussian testbeds. No breakthrough claim is made.

---

## 1. Setup and operator dictionary

Let `H=H_c⊕H_v` be a real Hilbert space (on a finite torus `dim H<∞`; the algebra is the same in general), `T:H→H` positive with `A=QTQ|_{H_c}>0`, `D=PTP|_{H_v}>0` and `B=QTP|_{H_v}` (so `B^*:H_c→H_v`). Write
\[
T=\begin{pmatrix}A&B\\B^*&D\end{pmatrix},\qquad
S:=A-BD^{-1}B^*>0,\qquad
S_v:=D-B^*A^{-1}B>0.
\tag{1.1}
\]
For the cube-average problem of `M2_LEAKAGE_PROOF`/`M2_SHELL`/`report..136`: fine torus side `2L` (coarse side `L`), `b=2`, `n'=2n`, `T=n'^{-4}∑_{x∈Λ_{2L}}R_x=[[A,B],[B^*,D]]` (so `B` is the old top-right block `C_{\rm old}:H_v→H_c`, and `B^*=C_{\rm old}^*:H_c→H_v`), `B^*g=-n'^{-4}∑_x w_x(g)`, `A(g)=⟨g,Ag⟩=E'_{n'}(g∘c)`. With this dictionary:
\[
\Lambda=\sup_{g\ne0}\frac{\|\sum_xw_x(g)\|^2}{n'^8A(g)}
=\sup_{g\ne0}\frac{\|B^*g\|^2}{\langle g,Ag\rangle},
\qquad
\kappa=\sup_{g\ne0}\frac{\langle B^*g,D^{-1}B^*g\rangle}{\langle g,Ag\rangle},
\tag{1.2}
\]
where `κ=|A^{-1/2}BD^{-1}B^*A^{-1/2}||=||D^{-1/2}B^*A^{-1/2}||^2` (`PROVED`; finite-matrix check `checks.py §C`). The standard weighted coherence constant is `C_W=n'^2Λ` so that `(W)_K` is `C_W≤K` ⇔ `||Σ_xw_x(g)||²≤K n'^6A(g)` for all coarse `g` (`d=4`).

---

## 2. Theorem 1 - sharp exact fibre-factor equivalence

**Theorem 1 (`PROVED`).** For every positive `T` as in (1.1), with `m:=λ_min(D)>0`, `M:=λ_max(D)>0`, `α_D:=1/m`,
\[
M^{-1}\Lambda\ \le\ \kappa\ \le\ m^{-1}\Lambda=\alpha_D\Lambda .
\tag{2.1}
\]
Equivalently `mκ≤Λ≤Mκ`. Both constants are optimal over positive blocks. Equality `κ=Λ/m` is attained whenever `Range(B^*)` is contained in the `m`-eigenspace of `D` (then it holds identically); equality `κ=Λ/M` is attained whenever `Range(B^*)` is contained in the `M`-eigenspace (e.g. `D=MI`). More generally for any `d∈[m,M]` with `D` having an eigenvalue `d` carrying a nonzero component of `Range(B^*)`, the ratio `κ/Λ=1/d`.

*Proof.* For `g≠0`, with `v=B^*g≠0`,
\[
\frac{\langle v,D^{-1}v\rangle}{\langle g,Ag\rangle}\in
\Bigl[\frac{\|v\|^2}{M\langle g,Ag\rangle},\,
\frac{\|v\|^2}{m\langle g,Ag\rangle}\Bigr]
\]
because `M^{-1}I\preceq D^{-1}\preceq m^{-1}I` (since `mI\preceq D\preceq MI`). Taking the supremum over `g` gives `M^{-1}\Lambda≤κ≤m^{-1}\Lambda`. Sharpness: take scalar `A=1`, `B=c`, `D=d` gives `Λ=c²`, `κ=c²/d`, ratio `1/d`; embedding `D=diag(d,m,M)` with `B=(c,0,0)` fixes the spectrum to contain `m,M` and attains any `1/d∈[1/M,1/m]`. Equality cases follow from equality in `M^{-1}⟨v,v⟩≤⟨v,D^{-1}v⟩≤m^{-1}⟨v,v⟩`.

**Class equivalence (`PROVED`).** Let `\mathcal C` be a family of positive blocks with uniform `0<m_0≤m(D)` and `M(D)≤M_0<∞`. Then:
- `(W)` `C_W≤K` on `\mathcal C` implies `κ≤K/(m_0n'^2)` (M2 with constant `K/m_0`).
- M2 `κ≤K_κ/n'^2` on `\mathcal C` implies `C_W≤M_0K_κ` (weighted coherence with constant `M_0K_κ`).
Moreover the conversion constants `1/m_0` and `M_0` are sharp by the scalar/diagonal examples above; no pair of strictly better universal constants exists. If only one of `m_0>0`, `M_0<∞` is assumed, only the corresponding direction survives; the exact blocks S1/S2 of §3 show the other direction fails without a fibre bound. ∎

**Corollary 2.1 (cube-average fibre chain; `PROVED`).** On `T=n'^{-4}∑_{x∈Λ}R_x` with `0≤R_x≤I`, `|Λ|=(2L)^4`, `n'=2n`,
\[
0<D\le T\le c_0I,\qquad c_0:=\frac{(2L)^4}{n'^4}=\Bigl(\frac{L}{n}\Bigr)^4.
\tag{2.2}
\]
Therefore `M≤||T||≤c_0`, and combining with (2.1) and `α_D≤α`:
\[
\boxed{\ c_0^{-1}\Lambda\ \le\ M^{-1}\Lambda\ \le\ \kappa\ \le\ \alpha_D\Lambda\ \le\ \alpha\Lambda,\ }
\qquad
\alpha:=\|T^{-1/2}PT^{-1/2}\|,\quad
\alpha_D\le\alpha\le\frac{\alpha_D}{1-\kappa}.
\tag{2.3}
\]
Also `Λ≤||T||≤c_0` (`PROVED` from `||B^*g||=||PT^{1/2}T^{1/2}Jg||≤||T||^{1/2}||T^{1/2}Jg||`), so `C_W≤n'^2c_0` is a trivial ceiling. On legal tori `L=2n+4`, `c_0=(2+4/n)^4→16` along a fixed-aspect dyadic tower.

*Proof of `α` chain.* `D-B^*A^{-1}B=D^{1/2}(I-K)D^{1/2}` with `K=D^{-1/2}B^*A^{-1}BD^{-1/2}`, `||K||=||A^{-1/2}BD^{-1/2}||^2=κ`. Hence `D-B^*A^{-1}B\succeq(1-\kappa)D`, so `λ_min(D-B^*A^{-1}B)≥(1-\kappa)m`; taking inverses gives `α≤α_D/(1-\kappa)`. The other inequality follows from `D-B^*A^{-1}B\preceq D`. Scalar `T_t=[[1,1],[1,t]]` attains `α=1/(t-1)=α_D/(1-\kappa)`, so the upper factor is sharp. (This `α` refinement is not used by report/133/134, which only record `α_D≤α`.)

---

## 3. Counterexamples delimiting the fibre hypotheses (`PROVED`, abstract blocks)

For `n'≥2` define scalar blocks (all positive):

| block | `A` | `B` | `D` | `Λ=B²/A` | `n'^2Λ` (W) | `κ=B²/(AD)` | M2 `κ≤K/n'^2` | `m=1/D` |
|---|---:|---:|---:|---:|---:|---:|---|---:|
| **S1** | `1` | `1/n'` | `1/n'^2` | `1/n'^2` | `1` (holds `K=1`) | `1` | fails for every fixed `K` | `n'^2→∞` |
| **S2** | `1` | `1` | `n'^2` | `1` | `n'^2→∞` (fails) | `1/n'^2` | holds (`K=1`) | `n'^(-2)→0` |

- **S1** shows `(W)` does not imply M2 without a lower fibre bound `m≥m_0` (the missing `α_D` control; same as report family S1, rechecked here with `checks.py §B`). Here `D→0` carries an eigenvector of `B^*` and `κ=1`.
- **S2** shows M2 does not imply `(W)` without an upper fibre bound `M≤M_0` (so `τ=||D||` cannot be dropped). `S_c(1/2)=1-1/(n'^2-1/2)>0` while `n'^2Λ=n'^2`.
- Thus the exact equivalence theorem of §2 is two-sided; citing only `α_D` (one-sided) is incomplete.

**No coarse-only compressed-operator criterion (`PROVED`/`COUNTEREXAMPLE`).** For `t>1`, let `T_t=[[1,1],[1,t]]` (positive: `det=t-1>0`). Then
\[
A=1,\qquad U T_t^2 U=2,\qquad \Lambda=1\quad\text{for all }t,
\qquad \kappa=\frac1t\in(0,1),\qquad
G=U T_t^{-1}U=\frac{t}{t-1}=\frac1{1-\kappa}.
\tag{3.1}
\]
Hence the coarse compression `A=UTU` and the coarse compression of `T²` (`UT²U=2`, equivalently `B^*B=1`) are identical for all `t`, while `κ` and the M2 constant vary over `(0,1)`. No criterion using only `UTU` and `UT²U` (or `Λ`) can be equivalent to M2. The exact criterion must use `UT^{-1}U` (harmonic compression) or the fibre spectrum, as in (0.4).

---

## 4. Theorem 3 - direct compressed-operator criterion and Schur bounds

**Theorem 3 (harmonic-compression criterion; `PROVED`).** Let `G:=U^*T^{-1}U` be the top-left block of `T^{-1}` on `H_c`, and `S=A-BD^{-1}B^*`. Then:
1. `S^{-1}=G`, `G\succeq A^{-1}` in Löwner order.
2. With `K_c:=A^{-1/2}BD^{-1}B^*A^{-1/2}` (`0\preceq K_c\preceq\kappa I`, `||K_c||=\kappa`),
   \[
   S=A^{1/2}(I-K_c)A^{1/2},\qquad
   A^{1/2}GA^{1/2}=(I-K_c)^{-1}.
   \tag{4.1}
   \]
   Hence `λ_max(A^{1/2}GA^{1/2})=1/(1-\kappa)`, `λ_min(A^{-1/2}SA^{-1/2})=1-\kappa`, and
   \[
   \kappa=1-\frac1{\lambda_{\max}(A^{1/2}GA^{1/2})}
   =\frac{\Delta_{\rm har}}{1+\Delta_{\rm har}},\qquad
   \Delta_{\rm har}:=\|A^{1/2}(G-A^{-1})A^{1/2}\|.
   \tag{4.2}
   \]
3. For `0≤ε<1`, `κ≤ε ⇔ G⪯(1-ε)^{-1}A^{-1}` ⇔ `Δ_har≤ε/(1-ε)`.

*Proof.* (1) block inverse of `T`; `S≤A` and inversion reverses order on positive operators gives `S^{-1}≥A^{-1}`. (2) `S=A^{1/2}(I-K_c)A^{1/2}` by definition; `S^{-1}=A^{-1/2}(I-K_c)^{-1}A^{-1/2}`; sandwich by `A^{1/2}`; `λ_max(K_c)=||K_c||=κ`. (3) immediate from (4.2). `checks.py §C` verifies `S^{-1}=G` and the eigenvalues to `≤1e-9` on three exact rational SPD 5×5 blocks and exact PSD tests of the `ε`-criterion just above/below `κ`; scalar `T_d` verified exactly. ∎

**Schur-complement exact bounds (`PROVED`).** The same decomposition gives `0\preceq K_c\preceqκI`, hence
\[
(1-\kappa)A\ \preceq\ S\ \preceq\ A.
\tag{4.3}
\]
More generally for `0≤α<m`, `(D-αI)^{-1}\preceq(1-α/m)^{-1}D^{-1}`, so with `S_c(α):=A-B(D-αI)^{-1}B^*`,
\[
S_c(\alpha)=A-B(D-\alpha I)^{-1}B^*
\succeq A-\frac{BD^{-1}B^*}{1-\alpha/m}
=\frac{S-(\alpha/m)A}{1-\alpha/m}
\succeq\Bigl(1-\frac{\kappa}{1-\alpha/m}\Bigr)A,
\tag{4.4}
\]
and `S_c(α)≤A`; also `S_c(0)=S`. (When the prefactor is negative the lower bound is vacuous; `S_c(α)≥0` always.) The capacity identity and relative criterion of report follow. `checks.py §D` verifies (4.3)-(4.4) exactly by rational PSD elimination on the three random SPD blocks and scalar exact cases. Also `(T^{-1})_{vv}=S_v^{-1}` with `S_v=D-B^*A^{-1}B`, giving `α=1/λ_min(S_v)` and the chain `α_D≤α≤α_D/(1-κ)` of Corollary 2.1 (`checks.py §B4`).

---

## 5. Non-Wilson reflection-positive Gaussian leakage test

### 5.1 One-parameter family

Generalize the report/M2_LEAKAGE block/fibre Gaussian (`QUOTE` model; re-derived here): `N` coarse blocks (cycle; or a product torus with `S` a cube of `V` blocks), `2N` variables `x=(c_1,...,c_N,d_1,...,d_N)` with
\[
\mathrm{Cov}(x)=C_\lambda:=I_{2N}+\frac{\lambda}{N}J_{2N},\qquad \lambda\ge0.
\tag{5.1}
\]
Eigenvalues are `1` (multiplicity `2N-1`) and `1+2λ` (multiplicity `1`); the law is positive. It is reflection-positive for any half-space reflection pairing `A,θA`: `C_{A,θA}=(λ/N)J_{|A|}≥0`. Coarse variables are `c` (coarse σ-algebra), `d` pure-fibre. The average fine cube form is `M_{\rm fine}=N^{-1}∑_S 1_{2S}C_{\rm res}1_{2S}^T`, where the Gaussian conditional residual covariance on `2V` coordinates of a cube is
\[
C_{\rm res}=I_{2V}+\frac{\lambda}{N+2\lambda(N-V)}J_{2V}
\quad(\lambda=1:\ I_{2V}+\tfrac1{3N-2V}J_{2V}),
\tag{5.2}
\]
obtained from the Schur complement of `C_\lambda` (`PROVED`). On constant modes `e_c=N^{-1/2}(1_c;0)`, `e_d=N^{-1/2}(0;1_d)`, covariance is `C_0^\lambda=(1+λ)I_2+λ([[0,1],[1,0]])=I_2+λ J_2` and the fine form is
\[
M_0^\lambda=\rho I_2+\gamma_\lambda J_2,\qquad
\gamma_\lambda=\frac{\lambda\rho^2}{1+2\lambda(1-\rho)},\qquad \rho=\frac{V}{N}.
\tag{5.3}
\]
In the `C_0^\lambda`-orthonormal coarse/vertical basis
\[
u_c=\frac{e_c}{\sqrt{1+\lambda}},\qquad
u_v=\frac{(1+\lambda)e_d-\lambda e_c}{\sqrt{(1+\lambda)(1+2\lambda)}},
\tag{5.4}
\]
the constant-sector blocks are exact (`PROVED`):
\[
A=\frac{\rho+\gamma_\lambda}{1+\lambda},\quad
C^2=\frac{(\gamma_\lambda-\lambda\rho)^2}{(1+\lambda)^2(1+2\lambda)},\quad
D=\frac{\rho(\lambda^2+(1+\lambda)^2)+\gamma_\lambda}{(1+\lambda)(1+2\lambda)}.
\tag{5.5}
\]
With `r_\lambda:=\gamma_\lambda/\rho=\lambda\rho/(1+2\lambda(1-\rho))`, this yields
\[
\kappa_0^\lambda=\frac{C^2}{AD}
=\frac{(r_\lambda-\lambda)^2}{(1+r_\lambda)\bigl(\lambda^2+(1+\lambda)^2+r_\lambda\bigr)},
\qquad
\Lambda_0^\lambda=\frac{C^2}{A}
=\frac{\rho(r_\lambda-\lambda)^2}{(1+\lambda)(1+2\lambda)(1+r_\lambda)},
\tag{5.6}
\]
and `κ_0=Λ_0/D`. At `λ=1,ρ=1/16`: `γ=1/736`, `A=47/1472`, `D=77/1472`, `C²=675/1472²`, `κ_0=675/3619`, `Λ_0=675/69184`, `κ_0/Λ_0=1472/77` (exact Fractions; reproduces earlier working reports/135).

### 5.2 Constant mode is maximal for all `λ>0` (`PROVED`)

For a nonconstant block-index Fourier character `θ`, `C_\lambda` acts as the identity on the two-dimensional `(c,d)` space, and the fine form is `ρI_2+β_θJ_2` with `β_θ=c_{\rm res}|\widehat{1_S}(\theta)|^2/N≤γ_\lambda`. The blocks are `A_θ=D_θ=ρ+β_θ`, `C_θ=β_θ`, so
\[
\kappa_\theta=\frac{\beta_\theta^2}{(\rho+\beta_\theta)^2}
\le \Bigl(\frac{\gamma_\lambda}{\rho+\gamma_\lambda}\Bigr)^2
=\Bigl(\frac{r_\lambda}{1+r_\lambda}\Bigr)^2.
\tag{5.7}
\]
Comparing with (5.6), `κ_0^\lambda≥(r/(1+r))²` is equivalent to `B(ρ)≥0`, where (exact expansion)
\[
\kappa_0^\lambda-\Bigl(\frac{r}{1+r}\Bigr)^2
=\frac{\lambda^2B(\rho)}{(1+2\lambda(1-\rho))^3(1+r)^2\bigl(\lambda^2+(1+\lambda)^2+r\bigr)},
\tag{5.8}
\]
\[
B(\rho)=c_0+c_1\rho+c_2\rho^2,\quad
c_0=(1+2\lambda)^3,\quad
c_1=-(2+13\lambda+28\lambda^2+20\lambda^3),\quad
c_2=4\lambda+14\lambda^2+12\lambda^3.
\tag{5.9}
\]
For `λ>0`: `c_2>0` (`B` convex), `B(1/2)=\tfrac12\lambda(1+\lambda)(1+2\lambda)>0`, and `B'(1/2)=-(2+9\lambda+14\lambda^2+8\lambda^3)<0`; hence `B'<0` on `[0,1/2]`, so `B(ρ)≥B(1/2)>0` for `ρ∈(0,1/2]`. Therefore `κ_\lambda(ρ)=κ_0^\lambda(ρ)` for all `λ>0`, `ρ∈(0,1/2]`; at `λ=0`, `C=0` and `κ_0=0`. `checks.py §E2` verifies (5.9), `B(1/2)`, `B'(1/2)` and `B>0` exactly; dense full-operator computations (`§E5`) confirm `κ_\lambda=κ_0^\lambda` to `≤1.4×10^{-16}` for `λ=1/2,1,2`, `N=4,6,8`, `V=1,2` (and `Λ=Λ_0` in all tested rows).

### 5.3 Limits, legal tori, and the new discontinuity (`PROVED` exact / `NUMERICAL` dense)

1. **Fixed `λ>0`, `ρ↓0`:** `r_\lambda→0`, so `κ_0^\lambda→λ²/(λ²+(1+λ)²)=λ²/(2λ²+2λ+1)>0`. E.g. `λ=1/10:1/122`, `λ=1/4:1/26`, `λ=1/2:1/10`, `λ=1:1/5`, `λ=2:4/13` (exact; `tables/rp_lambda_rho_limits.csv`). Thus **any nonzero coherent rank-one strength gives persistent leakage as the cube density vanishes**. At `λ=0`, `κ≡0` identically.
2. **Fixed `ρ∈(0,1/2]`, `λ→∞`:** `κ_0^\lambda→1/(2(1+r_\infty))` with `r_\infty=ρ/(2(1-ρ))`, i.e. `(1-ρ)/(2-ρ)`; at `ρ=1/16` this is `15/31≈0.48387`.
3. **Legal tori** `L=2n+4` coarse side, `ρ_n=(n/(2n+4))^4↑1/16`: for every fixed `λ>0`, `κ_\lambda(ρ_n)>κ_\lambda(1/16)>0` for all finite `n`, so `κ_\lambda(ρ_n)n'^2→∞`. Exact Fractions (`tables/rp_lambda_legal_tori.csv`):

   | `λ` | `n=2` | `n=4` | `n=8` | `n=16` | limit `n→∞` (`ρ=1/16`) |
   |---:|---:|---:|---:|---:|---:|
   | `1/4` | 0.03822096 | 0.03770250 | 0.03689194 | 0.03607601 | `27/779=0.03465982` |
   | `1/2` | 0.09947269 | 0.09833370 | 0.09654573 | 0.09473685 | `25/273=0.09157509` |
   | `1` | 0.19916607 | 0.19736031 | 0.19451314 | 0.19161692 | `675/3619=0.18651561` |
   | `2` | 0.30669248 | 0.30452336 | 0.30109177 | 0.29758635 | `125/429=0.29137529` |

   All entries are exact rationals; decimals shown for readability. The `λ=1` row reproduces report/135 legal-torus values.
4. **Noncommuting limits / discontinuity at the product law.** For fixed `ρ>0`, `lim_{λ↓0}κ_\lambda(ρ)=0`; but for every fixed `λ>0`, `lim_{n→∞}κ_\lambda(ρ_n)>0`. Hence `sup_{n}` and `λ↓0` do not commute, and any universal RP/coarse-law bound `κ≤K/n'^2` is false for every `λ>0`, arbitrarily small - the rank-one coherent mode is the whole mechanism, with RP only selecting `λ≥0`. **This is not SU(2) Wilson**: the covariance is all-to-all (`C_{ij}=λ/N`), not local/Gibbs; the model has a noncompact `U(1)` closed-2-form gauge-invariant lift (`QUOTE` BULK_CANCELLATION), not compact Wilson. It is a `COUNTEREXAMPLE` to generic positivity/RP/coarse-law proofs of `(W)` or M2, not to actual Wilson.

---

## 6. Product-Gaussian degree-2 sanity witness (`PROVED` exact channel)

In the local product-Gaussian pair model (`φ_0,φ_1` iid `N(0,1)`, `c=(φ_0+φ_1)/√2`, `d=(φ_1-φ_0)/√2`, `g=c²-1`; earlier working reports/136) the invariant 3-D degree-2 sector gives (`checks.py §F`):
\[
\Lambda=\frac1{2n'(2n'+1)},\qquad
\kappa=\frac1{(2n'+1)^2},\qquad
\frac{\kappa}{\Lambda}=\frac1{1+\frac1{2n'}}=\frac1D\ \to1,
\tag{6.1}
\]
with exact fractions at `n'=2,4,8,16`: `κ=1/25,1/81,1/289,1/1089`, `κn'^2=0.160,0.1975,0.2215,0.2351<1/4`, while raw `R_coh=(2/3)n'^3`. So this testbed confirms the fibre factor `D=1+1/(2n')` in (0.1): `(W)` and M2 both hold at the `1/n'^2` scale while the retired raw `R_coh≤Cn'^2` fails; it is non-gauge and gives no Wilson bound.

---

## 7. Relation to the report external survey and credit

`[internal archive]` (snapshot 2026-12-23 04:20Z, 97 PASS/0 FAIL) reports: Clay status **Unsolved**; OpenAI October package `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0) Lean-checks Wightman existence from Wilson lattice but proves **no unique infinite-volume limit and no mass gap**; Shoal `shoal/yang-mills-mass-gap` issues #8 (V-2) and #11 (V-5) closed as verification/statement audits, explicitly **no mass gap**; Alpoge-Sussman `ethanwsussman/Yang--Mills-LLM-experiment` (no licence; cite only, not copied) has SU(2) subsequential existence for one observable; rStation/Francescato/Hexagon/Goldstein-Guevara are lower-dimensional or fixed-coupling/AI-generated/conditional; no external 4-D weak-coupling LSI/H2/SDPI or M2 proof exists. We used the survey only for provenance/statement-fidelity context; no external theorem is a mathematical input to §§1-6. Credits: Shoal (`https://shoal.club/shoal/yang-mills-mass-gap`, issues #8/#11), OpenAI `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0), Alpoge-Sussman (cite only), and report's verified survey with its listed credit lines (rStation, Goldstein-Guevara, Francescato, Houston/Hexagon, Grover, Yi Yu, Smith, etc.). No unlicensed material was copied.

---

## 8. What remains OPEN for actual 4D SU(2) Wilson

- **Actual-Wilson `(W)`/M2**: `sup_{g}||Σ_xw_x(g)||²≤K n'^6A(g)` for all coarse gauge-invariant `g`, all orders in `β_W`, all legal tori, and every intermediate non-Wilson tower law `μ^{(j)}`; equivalently `κ≤K/n'^2` - **`OPEN`**. No proof and no actual-Wilson counterexample here. (First-order all-`g` bound `R_coh^{(1)}≤36n'^2` is `QUOTE` earlier working reports; the `30n'^2` report improvement remains unverified per report/295 and is not used.)
- **Uniform fibre factors on the tower**: `m_0≤λ_min(D)` (`α_D≤α_0`) and `λ_max(D)≤M_0` (on fixed-aspect tori `≤c_0→16`) at all intermediate non-Wilson rungs - **`OPEN`** (top Wilson strong-coupling `α≤1+O(β_W)` is `QUOTE` v7 Thm. 120; `M≤c_0` is unconditional on each legal torus).
- **Direct criterion**: the harmonic criterion (0.4) is exact but evaluating `U^*T^{-1}U` or `K_c` for actual Wilson is the same missing all-`g`/all-order estimate; coarse-only compressed data cannot suffice (§3).
- **Wilson-specific locality/pinning**: RP/positivity/coarse-law alone fails even for arbitrarily weak global coherence `λ>0` (§5); a valid Wilson proof must use compact gauge curvature/linked-cluster cancellation. This is the same missing input isolated by report..136.

---

## 9. Reproducibility, files, status ledger

All files are under `[redacted]/yang-mills/[internal archive]`; pure Python 3 stdlib, deterministic, no external imports.

- `src/checks.py` - authoritative checks §§A-F, **428 PASS / 0 FAIL**; run `python3 src/checks.py > logs/checks.log`. Includes exact `Fraction` matrix algebra (inverses, SPD/PSD elimination), deterministic Jacobi symmetric eigensolver for float cross-checks, exact RP λ-family tables and dense full-operator RP verification.
- `logs/checks.log` - captured output (`SUMMARY PASS=428 FAIL=0`).
- `tables/rp_lambda_rho_limits.csv` - exact `κ_λ(1/16)` and `κ_λ(0^+)` for λ grid.
- `tables/rp_lambda_legal_tori.csv` - exact `κ_0^λ(ρ_n)` for λ=1/4,1/2,1,2, n=2,4,8,16 and limits.
- `tables/rp_dense_check.csv` - dense 2N-variable full-operator checks (`λ,N,V,Λ,κ,κ_exact,α,M_D,m_D`).
- `src/explore_lambda_ineq.py` - exploratory exact polynomial expansion used to find (5.9) (subsumed by `src/checks.py §E2`).
- `REPORT.md` - this report.

| Statement | Label | Witness |
|---|---|---|
| `M^{-1}Λ≤κ≤m^{-1}Λ`, sharp, equality cases | `PROVED` | Thm 1 §2; `checks.py §A` exact + numeric |
| Cube-average chain `c_0^{-1}Λ≤M^{-1}Λ≤κ≤α_DΛ≤αΛ`, `α≤α_D/(1-κ)` | `PROVED` | Cor. 2.1 §2; `checks.py §B3-B4` |
| `(W)`↔M2 iff uniform `m_0,M_0`; S1/S2 one-sided failures | `PROVED`/`COUNTEREXAMPLE` (abstract blocks) | §2-§3; `checks.py §B1` |
| Harmonic criterion `κ≤ε⇔G≤(1-ε)^{-1}A^{-1}`, `κ=1-1/λ_max(A^{1/2}GA^{1/2})` | `PROVED` | Thm 3 §4; `checks.py §C` |
| Coarse-only compression criterion impossible (`T_t` family) | `PROVED`/`COUNTEREXAMPLE` | §3 (3.1) |
| Schur bounds `(1-κ)A≤S≤A`, `S_c(α)` bounds, `(T^{-1})_{vv}=S_v^{-1}` | `PROVED` | §4 (4.3)-(4.4); `checks.py §D` |
| RP family `κ_λ(ρ)=κ_0^λ(ρ)` formula & constant-mode maximality for `λ>0,ρ≤1/2` | `PROVED` | §5.1-5.2; `checks.py §E1-E2` |
| Legal-torus values & positivity for λ>0; limits (0.7); discontinuity at `λ=0` | `PROVED` exact arithmetic/limits | §5.3; `tables/rp_*`; `checks.py §E3-E4,E6-E7` |
| Dense full-operator RP match to exact formula | `NUMERICAL` | §5.2; `checks.py §E5`; `tables/rp_dense_check.csv` |
| Persistent RP leakage obstruction | `COUNTEREXAMPLE` (non-Wilson RP/Gaussian class only) | §5; not SU(2) Wilson |
| Product-Gaussian degree-2 `κ=1/(2n'+1)^2`, `Λ=1/(2n'(2n'+1))` | `PROVED` exact channel | §6; `checks.py §F` |
| Actual 4-D SU(2) Wilson `(W)`/M2, uniform `α_D,τ` on tower | **`OPEN`** | §8; no proof/no actual-Wilson counterexample |

**Bottom line.** The weighted-coherence/M2 relation is now an exact two-sided fibre-factor statement with sharp constants `m=λ_min(D)`, `M=λ_max(D)`, uniform ceilings `(c_0,α_D,τ)`, and sharp one-sided counterexamples S1/S2. The exact direct compressed criterion is the harmonic compression inequality on `H_c`; coarse-only `(A,UT²U)` data provably cannot decide M2. Non-Wilson RP leakage is not special to `λ=1`: a new exact family shows any nonzero global coherence `λ>0` yields persistent positive `κ_∞(λ)=λ²/(2λ²+2λ+1)` as `ρ↓0` and `κ_λ(ρ_n)>0` on every legal torus, with noncommuting `λ↓0`/`n→∞` limits. Actual 4-D SU(2) Wilson `(W)`/M2 remains `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
