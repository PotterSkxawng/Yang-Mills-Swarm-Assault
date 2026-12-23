# Weighted coherence vs M2: sharp fibre factors, compressed Schur criterion, and persistent RP leakage

**Slot:** report (E2 Exploit-Bridge, Opening 15) · **Wave:** report · **Snapshot:** 2026-12-23
**Labels:** `PROVED` (exact finite-dimensional/Hilbert-space algebra or exact rational arithmetic), `PROVED-CONDITIONAL`, `NUMERICAL` (quoted finite computations), `COUNTEREXAMPLE` (scope-stated), `OPEN`, `QUOTE`.

---

## 0. Verdict at a glance

1. **Weighted coherence vs `M2` is now an exact sharp fibre-factor theorem (`PROVED`).** With `T=n'^{-4}\sum_x R_x=[[A,C],[C^*,D]]`, `A\succ0` on `H_c`, `D\succ0` on `H_v`,
   \[
   \kappa:=\|A^{-1/2}CD^{-1}C^*A^{-1/2}\|=\|A^{-1/2}CD^{-1/2}\|^2,\qquad
   W:=\|A^{-1/2}CC^*A^{-1/2}\|=\sup_{g\in H_c}\frac{\|C^*g\|^2}{A(g)}=\sup_g\frac{\|\sum_xw_x(g)\|^2}{n'^4\sum_x\|R_xJg\|^2},
   \]
   the **sharp** sandwich is
   \[
   \boxed{\ \frac{W}{c_0}\ \le\ \frac{W}{\tau}\ \le\ \kappa\ \le\ \alpha_D W\ \le\ \alpha W,\qquad \kappa\le1,\ }
   \tag{0.1}
   \]
   where `\tau=\|D\|=\lambda_{\max}(D)`, `\alpha_D=\|D^{-1}\|=1/\lambda_{\min}(D)`, `c_0=|\Lambda|/n'^4=(2L/n')^4` (so `0\prec D\preceq T\preceq c_0I`), and `\alpha=\|T^{-1/2}PT^{-1/2}\|=1/\lambda_{\min}(D-C^*A^{-1}C)\ge\alpha_D`. Both exact constants `1/\tau` and `\alpha_D` are attained in scalar blocks; `\alpha` is valid but not sharp. Consequently `(W)_K:\ W\le K/n'^2` (equivalently `\|\sum_xw_x(g)\|^2\le K n'^2\sum_x\|R_xJg\|^2`, equivalently `\|\sum w_x\|^2\le K n'^6A(g)`) implies `M2` with constant `\alpha_DK`; conversely `M2` with constant `K'` implies `(W)` with constant `\tau K'\le c_0K'`. Thus `(W)` and `M2` are equivalent **exactly up to the fibre factors `(c_0,\alpha_D,\tau)`** (combined loss `\tau/\lambda_{\min}(D)=\mathrm{cond}(D)\le c_0\alpha_D`), with no hidden `R_{\rm coh}` step. Actual 4D SU(2) Wilson `(W)`/`M2` remains `OPEN`.

2. **Direct compressed-operator criterion: `PROVED` in exact form; two common strong/naive forms refuted.** The criterion
   \[
   \kappa\le\varepsilon\iff C D^{-1}C^*\preceq\varepsilon A\iff C^*A^{-1}C\preceq\varepsilon D\iff S_c:=A-CD^{-1}C^*\succeq(1-\varepsilon)A\iff S_v:=D-C^*A^{-1}C\succeq(1-\varepsilon)D
   \]
   is exact (`PROVED`). For `G:=U^*T^{-1}U=S_c^{-1}` it is equivalent to the **coarse-only compressed-operator inequality** `G\preceq(1-\varepsilon)^{-1}A^{-1}`, and
   \[
   \boxed{\ \kappa=1-\frac{1}{\lambda_{\max}(A^{1/2}GA^{1/2})}=1-\frac{1}{\lambda_{\max}(GA)},\qquad
   \|A^{1/2}(G-A^{-1})A^{1/2}\|=\frac{\kappa}{1-\kappa}.\ }
   \tag{0.2}
   \]
   The tempting additive/relative criterion `G-A^{-1}\preceq\varepsilon A^{-1}` (or `G\preceq(1+\varepsilon)A^{-1}`) is **false as an equivalence** (`COUNTEREXAMPLE` scalar edge `a=d=1,c=1/2,\varepsilon=1/4`: `\kappa=\varepsilon` but the additive defect is `1/3=\varepsilon/(1-\varepsilon)>\varepsilon` and `G=4/3>1+\varepsilon=5/4`). The undressed identity `\kappa=\sup_g\|C^*g\|^2/A(g)` is also false in general (`COUNTEREXAMPLE`: `A=2,C=(1,1),D=\mathrm{diag}(1,4)` gives `W=1` but `\kappa=5/8`).

3. **Non-Wilson RP leakage is a full one-parameter persistent family (`PROVED`/`COUNTEREXAMPLE`).** Generalising report's reflection-positive Gaussian `C=I_{2N}+(a/N)J_{2N}` (`a>0`) gives in the invariant constant sector at block-cube density `\rho=V/N`:
   \[
   \boxed{\ \kappa(\rho,a)=\frac{a^2(1-\rho)^2(1+2a)}
   {\bigl(1+a(2-\rho)\bigr)\bigl(1+a(2-\rho)+2a^2(1-\rho)\bigr)}\ }
   \tag{0.3}
   \]
   with `W(\rho,a)=\kappa(\rho,a)D(\rho,a)`, `D=\rho[1+a(2-\rho)+2a^2(1-\rho)]/[(1+a)(1+2a(1-\rho))]`. `\kappa` is strictly decreasing in `\rho` and strictly increasing in `a` (`PROVED` by exact derivative bounds, §3). At `\rho=1/16`: `\kappa(1/16,1/4)=27/779`, `\kappa(1/16,1)=675/3619` (recovers earlier working reports), `\kappa(1/16,4)=81/217`, and `\lim_{a\to\infty}\kappa(1/16,a)=15/31\approx0.483871 >675/3619`; `\lim_{a\to0^+}\kappa=0`. Along legal tori `\rho_n=(n/(2n+4))^4\uparrow1/16` (the sequence **increases** to `1/16`; report wrote `\downarrow`, a harmless direction typo), so `\kappa(\rho_n,a)>\kappa(1/16,a)>0` for every finite `n` and every fixed `a>0`. Neither `(W)` nor `M2` holds in the positive/RP/coarse-law class; the model is all-to-all and **not** SU(2) Wilson, so no actual-Wilson counterexample follows.

4. **Transferable bridge lemmas delivered.** (i) `W(g)=R_{\rm coh}(g)L(g)/n'^4` with `L=\sum_x\|w_x\|^2/(n'^4A)\in[0,1]`, so Opening 13's target `R_{\rm coh}\le C_Rn'^3` **plus** `L\le C_L/n'` implies `(W)_{C_RC_L}` and `\kappa\le\alpha_DC_RC_L/n'^2`; exact product-Gaussian constants `(C_R,C_L)=(2/3,3/8)` give `K=1/4`, flat-face Wilson constants `(1,1/64)` give `K=1/64`. (ii) Opening 14's upper margin alone cannot convert `(W)` to `M2`, and lower margin alone cannot convert `M2` to `(W)` (exact S1/S2 families). (iii) For Openings 19/20 (`R8/R9`), `(W)_K` plus `\alpha_D\le\alpha_0` gives `\kappa_j\le\alpha_0K/n_j'^2=(\alpha_0K/4)/n_{j-1}^2\le(\alpha_0K/4)/n_{j-1}`, feeding fixed-margin Gram closure with `K_1=\alpha_0K/4` in coarse-side units (for `n_{j-1}\ge1`; conversion in §4).

---

## 1. Exact weighted-coherence ↔ `M2` fibre-factor theorem (`PROVED`)

### 1.1 Setup and definitions (fixed normalization)

Fine torus, block factor `b=2`, coarse side `n`, cube side `n'=2n`; `Jg=g\circ c`, `Q=E[\cdot\mid c]`, `P=I-Q`; `P'_x` fine-cube conditional expectation given exterior; `R_x=I-P'_x`; `w_x(g)=PP'_xJg`; `C^*g=PTJg=-n'^{-4}\sum_{x\in\Lambda}w_x(g)`. With `| \Lambda |=(2L)^4` fine cube anchors,
\[
T:=n'^{-4}\sum_{x\in\Lambda}R_x=\begin{pmatrix}A&C\\ C^*&D\end{pmatrix}\succeq0,
\quad A=J^*TJ\succ0\ \text{on }H_c,\quad D=PTP|_{H_v}\succ0\ \text{on }H_v,
\]
\[
A(g)=\langle g,Ag\rangle=E'_{n'}(g\circ c)=n'^{-4}\sum_x\|R_xJg\|^2,\qquad
W(g):=\frac{\|C^*g\|^2}{A(g)}=\frac{\|\sum_xw_x(g)\|^2}{n'^4\sum_x\|R_xJg\|^2}\in[0,\tau].
\]
Define `\kappa:=\|A^{-1/2}CD^{-1}C^*A^{-1/2}\|`, `W:=\|A^{-1/2}CC^*A^{-1/2}\|=\sup_{g\ne0}W(g)`, `\tau:=\|D\|`, `\alpha_D:=\|D^{-1}\|=1/\lambda_{\min}(D)`, `c_0:=|\Lambda|/n'^4=(2L/n')^4=(L/n)^4`, and `\alpha:=\|T^{-1/2}PT^{-1/2}\|`. Since `T=n'^{-4}\sum_xR_x\preceq n'^{-4}|\Lambda|I=c_0I`, we have `D\preceq T\preceq c_0I`, hence `\tau\le c_0`. Also `\alpha=1/\lambda_{\min}((P T^{-1}P|_{H_v})^{-1})=1/\lambda_{\min}(D-C^*A^{-1}C)\ge1/\lambda_{\min}(D)=\alpha_D` because the vertical Schur complement satisfies `D-C^*A^{-1}C\preceq D`.

### 1.2 Sharp sandwich theorem

**Theorem 1 (`PROVED`).** For every positive block `T\succeq0` with `A,D\succ0`:
\[
\kappa=\|A^{-1/2}CD^{-1/2}\|^2=\lambda_{\max}\!\bigl(D^{-1/2}C^*A^{-1}CD^{-1/2}\bigr),
\]
and
\[
\boxed{\ \frac{W}{\tau}\ \le\ \kappa\ \le\ \alpha_D W,\qquad
\frac{W}{c_0}\le\frac{W}{\tau},\qquad \alpha_D\le\alpha. \ }
\tag{1.1}
\]
Moreover `\kappa\le1` (since `CD^{-1}C^*\preceq A` from `T\succeq0`), and `W\le\tau`.

**Proof.** Put `B:=A^{-1/2}CD^{-1/2}`. Then `BB^*=A^{-1/2}CD^{-1}C^*A^{-1/2}`, so `\kappa=\|B\|^2`; also `B^*B=D^{-1/2}C^*A^{-1}CD^{-1/2}`, hence `\kappa=\lambda_{\max}(B^*B)`. Write `\widehat C:=A^{-1/2}C`. Then `W=\|\widehat C\|^2`, while `\kappa=\|\widehat CD^{-1/2}\|^2`. Submultiplicativity gives
`\|\widehat CD^{-1/2}\|\le\|\widehat C\|\|D^{-1/2}\|=\sqrt{W/\lambda_{\min}(D)}`, so `\kappa\le W/\lambda_{\min}(D)=\alpha_DW`. Conversely `\widehat C=(\widehat CD^{-1/2})D^{1/2}` gives `\|\widehat C\|^2\le\|\widehat CD^{-1/2}\|^2\|D\|=\kappa\tau`, so `\kappa\ge W/\tau`. The remaining inequalities are `\tau\le c_0` and `\alpha\ge\alpha_D` shown above. ∎

**Sharpness (`PROVED`, exact checks §A-B).** For a scalar block `T=[[a,c],[c,d]]` (`a,d>0, ad>c^2`),
\[
\kappa=\frac{c^2}{ad},\quad W=\frac{c^2}{a},\quad \tau=d,\quad \alpha_D=\frac1d,\quad
\frac{W}{\tau}=\kappa=\alpha_DW.
\]
Both constants are attained simultaneously. Meanwhile `\alpha=1/(d-c^2/a)>\alpha_D` whenever `c\ne0`: e.g. `a=d=1,c=1/2` gives `\kappa=W/\tau=\alpha_DW=1/4` but `\alpha W=1/3>1/4`, so the report upper bound `\kappa\le\alpha W` is valid but strictly looser than `\kappa\le\alpha_DW`. For non-scalar `D`: `A=2,C=(1,1),D=\mathrm{diag}(1,4)` gives `W=1,\tau=4,\alpha_D=1,\kappa=5/8`, so `1/4<5/8<1` (both inequalities strict); aligning `C` with the top eigenvector `d=4` attains `W/\tau=\kappa`, aligning with the bottom eigenvector `d=1` attains `\kappa=\alpha_DW`.

### 1.3 Exact equivalence between `(W)` and `M2` up to fibre factors

Define in `n'`-units:
\[
\text{(W)}_K:\quad W\le\frac{K}{n'^2}\quad\Longleftrightarrow\quad
\|\sum_xw_x(g)\|^2\le K\,n'^2\sum_x\|R_xJg\|^2\quad\forall g\in H_c
\quad\Longleftrightarrow\quad \|\sum_xw_x(g)\|^2\le K\,n'^6A(g)\quad\forall g\in H_c,
\]
and `\mathrm{M2}_{K'}:\ \kappa\le K'/n'^2`. Then Theorem 1 gives immediately:
\[
\boxed{\ \text{(W)}_K\ \Longrightarrow\ \mathrm{M2}_{\alpha_DK},\qquad
\mathrm{M2}_{K'}\ \Longrightarrow\ \text{(W)}_{\tau K'}\ \Longrightarrow\ \text{(W)}_{c_0K'}.\ }
\tag{1.2}
\]
Thus, if along a class of blocks/tori `\alpha_D\le\alpha_0<\infty` and `\tau\le c_0` (geometric), `(W)` and `M2` are equivalent with multiplicative constant loss at most `c_0\alpha_0` (sharper: `\tau/\lambda_{\min}(D)=\mathrm{cond}(D)\le c_0\alpha_D`). Conversely, if one only has `(W)` and the convenient SDPI quantity `\alpha\le\alpha_0`, then `\kappa\le\alpha W\le\alpha_0K/n'^2` is also valid, but `\alpha_D` is the sharp fibre factor and should be used whenever available.

**Necessity of both fibre factors (`COUNTEREXAMPLE`, abstract PSD blocks; §B).** For every `n'\ge2`, with `T\succ0`:
- **S1 (soft vertical mode, `(W)` holds, `M2` fails):** `T=[[1,1/n'],[1/n',2/n'^2]]`. Then `W=1/n'^2` (so `(W)_1` holds) but `\kappa=1/2` (independent of `n'`, so `\mathrm{M2}_{K'}` fails for all `K'<n'^2/2`); `\alpha_D=n'^2/2`.
- **S2 (large vertical norm, `M2` holds, `(W)` fails uniformly):** `T=[[1,1],[1,n'^2]]`. Then `\kappa=1/n'^2` (so `\mathrm{M2}_1` holds) but `W=1` (so `(W)_K` fails for all `K<n'^2`); `\alpha_D=1/n'^2,\ \tau=n'^2`.
These are the sharp abstract witnesses that neither direction holds without the corresponding fibre factor; they do not satisfy the geometric cube-kernel structure of actual Wilson beyond `D\preceq c_0I` (S2 has `\tau=n'^2\le c_0` on a sufficiently large torus), and neither is an actual-Wilson counterexample.

**Scaling note (`PROVED`).** Under `T\mapsto\lambda T` (`\lambda>0`), `\kappa` is invariant, `W` scales by `\lambda`, `\tau` and `c_0`-type normalization scale by `\lambda`, and `\alpha_D` scales by `\lambda^{-1}`. Hence `W/\tau` and `\alpha_DW` are scale-invariant while `W` alone is not: every quoted `(W)` constant must state the normalization `T=n'^{-4}\sum R_x`.

---

## 2. Direct compressed-operator criterion: exact form and refuted variants (`PROVED` / `COUNTEREXAMPLE`)

**Theorem 2 (`PROVED`, finite-dimensional Hilbert-space algebra).** Let `T=[[A,C],[C^*,D]]\succ0`, `0<\varepsilon<1`. The following are equivalent:
1. `\kappa\le\varepsilon`, where `\kappa=\|A^{-1/2}CD^{-1}C^*A^{-1/2}\|`.
2. `\|A^{-1/2}CD^{-1/2}\|^2\le\varepsilon` and `C^*A^{-1}C\preceq\varepsilon D`.
3. `CD^{-1}C^*\preceq\varepsilon A`, equivalently `S_c:=A-CD^{-1}C^*\succeq(1-\varepsilon)A`.
4. `D-C^*A^{-1}C\succeq(1-\varepsilon)D`.
5. For `G:=U^*T^{-1}U=Q T^{-1}Q|_{H_c}=S_c^{-1}`, the **coarse-only compressed-operator inequality**
   \[
   A^{1/2}GA^{1/2}\preceq\frac{1}{1-\varepsilon}I
   \quad\Longleftrightarrow\quad
   G\preceq\frac{1}{1-\varepsilon}A^{-1}.
   \]
6. Exact harmonic-arithmetic form:
   \[
   \kappa=1-\frac{1}{\lambda_{\max}(A^{1/2}GA^{1/2})}
   =1-\frac{1}{\lambda_{\max}(GA)}
   =1-\lambda_{\min}\!\bigl(A^{-1/2}S_cA^{-1/2}\bigr),
   \]
   and `(I-K)^{-1}=A^{1/2}GA^{1/2}` where `K:=A^{-1/2}CD^{-1}C^*A^{-1/2}` (`K\succeq0,\ \|K\|=\kappa`).
7. Additive coarse-only form:
   \[
   G-A^{-1}=A^{-1}CD^{-1}C^*G,\qquad
   A^{1/2}(G-A^{-1})A^{1/2}=K(I-K)^{-1}\succeq0,
   \]
   with norm `\kappa/(1-\kappa)`; hence `\kappa\le\varepsilon\iff A^{1/2}(G-A^{-1})A^{1/2}\preceq\frac{\varepsilon}{1-\varepsilon}I\iff G-A^{-1}\preceq\frac{\varepsilon}{1-\varepsilon}A^{-1}\iff G\preceq\frac{1}{1-\varepsilon}A^{-1}`.

**Proof.** `\kappa=\|K\|`; `T\succ0` gives `A\succ0,D\succ0,S_c\succ0,S_v\succ0`; block inverse gives `Q T^{-1}Q=S_c^{-1}`; `S_c=A^{1/2}(I-K)A^{1/2}` gives (6); `G-A^{-1}=S_c^{-1}-A^{-1}=A^{-1}(A-S_c)S_c^{-1}=A^{-1}CD^{-1}C^*G` gives (7); the remaining equivalences are algebraic rewriting of `K\preceq\varepsilon I` and Schur complements. ∎

**Refuted naive variants (`COUNTEREXAMPLE`, exact checks §C).**
- *Additive criterion too strong:* for `a=d=1,c=1/2,\varepsilon=1/4`, `\kappa=\varepsilon=1/4`, `G=4/3`, but `A^{1/2}(G-A^{-1})A^{1/2}=1/3>\varepsilon` and `G=4/3>1+\varepsilon=5/4`. The correct threshold is `\varepsilon/(1-\varepsilon)`, not `\varepsilon`; the exact criterion is `1/(1-\varepsilon)=1+\varepsilon+\varepsilon^2+\cdots`.
- *Undressed identity false:* `A=2,C=(1,1),D=\mathrm{diag}(1,4)` gives `W=1` while `\kappa=5/8`; only when `D\propto I` (or on an `A`-weighted scalar vertical direction) does `\kappa=W\cdot\lambda` hold. This reconciles report vs report: the Schur parameter is `\kappa`, not the undressed norm.
- *Square missing:* the squared norm is `\kappa=\|A^{-1/2}CD^{-1/2}\|^2`, not `\|A^{-1/2}CD^{-1/2}\|`.

**Scope.** Theorem 2 is measure-agnostic and gives no new Wilson estimate by itself; it identifies `\mathrm{M2}` exactly with the single coarse-space compression inequality `Q T^{-1}Q\preceq(1-\varepsilon)^{-1}(Q T Q)^{-1}` and with the dual Schur-complement bounds. The actual-Wilson requirement is to prove the resulting `(W)`/`(L)` or compressed-inequality input uniformly across legal tori and intermediate tower laws (`OPEN`).

---

## 3. Non-Wilson reflection-positive leakage: one-parameter exact family (`PROVED` + `COUNTEREXAMPLE`)

### 3.1 Model and exact constant-sector formula

Generalise report's reflection-positive Gaussian block/fibre law: `N` coarse blocks with variables `(c_1,\dots,c_N,d_1,\dots,d_N)` and covariance
\[
C=I_{2N}+\frac{a}{N}J_{2N},\qquad a>0,\qquad \rho=V/N\in(0,1),
\]
with `V` blocks per cube and regular block-incidence design (for a torus of side `L` with cubes of side `n`, `V=n^4`, `N=L^4`, `\rho=(n/L)^4`). `C` is positive definite with eigenvalues `1` (mult. `2N-1`) and `1+2a` (mult. `1`); it is reflection-positive at the block/fibre level because `C_{A,\theta A}=(a/N)J_{|A|}\succeq0` for disjoint reflected halves (report §3.3). It has every off-diagonal entry `a/N>0` (all-to-all, nonlocal) and is not SU(2) Wilson; its gauge-invariant noncompact `U(1)` closed-2-form lift is quoted in report/BULK_CANCELLATION.

On the constant-mode subspace `\mathrm{span}\{e_c,e_d\}` (`e_c=N^{-1/2}(1_c,0_d)`, `e_d=N^{-1/2}(0_c,1_d)`), the covariance is `C_0=[[1+a,a],[a,1+a]]`; the residual cube covariance is `C_{\rm res}=I_{2V}+\frac{a}{N(1+2a(1-\rho))}J_{2V}`, giving on constant modes `M_{\rm fine}=\rho I_2+g\binom{1\ 1}{1\ 1}` with `g=\frac{a\rho^2}{1+2a(1-\rho)}`. Projecting to the `L^2(C_0)`-orthonormal coarse line `u_c=e_c/\sqrt{1+a}` and vertical line `u_v=\sqrt{\frac{1+a}{1+2a}}(e_d-\frac{a}{1+a}e_c)` gives a `2\times2` scalar block `T_2=[[A,C],[C,D]]` with
\[
A=\frac{\rho\,m}{(1+a)(1+2a(1-\rho))},\quad
D=\frac{\rho\,J}{(1+a)(1+2a(1-\rho))},\quad
C^2=\frac{a^2\rho^2(1-\rho)^2(1+2a)}{(1+a)^2(1+2a(1-\rho))^2},
\]
where
\[
s:=1-\rho,\qquad m:=1+a(1+s)=1+a(2-\rho),\qquad J:=m+2a^2s=1+a(2-\rho)+2a^2(1-\rho).
\]
Because `\mathrm{span}\{e_c,e_d\}` is invariant under `T` and under the coarse/fibre decomposition, this scalar block is an exact invariant sector; `\kappa_{\rm full}\ge\kappa_2` always, and in the report `V=1,N=16` dense check the constant sector is the top eigenmode (`QUOTE` earlier working reports). Its exact parameters are
\[
\boxed{\ \kappa(\rho,a)=\frac{C^2}{AD}=\frac{a^2s^2(1+2a)}{mJ},\qquad
W(\rho,a)=\frac{C^2}{A}=\kappa D,\qquad
D(\rho,a)=\frac{\rho J}{(1+a)(1+2a(1-\rho))}.\ }
\tag{3.1}
\]
At `a=1` this is exactly earlier working reports's curve `\kappa=(1-r)^2/[(1+r)(5+r)],\ r=\rho/(3-2\rho)`, with `\kappa(1/16)=675/3619`.

### 3.2 Monotonicity, limits, and legal-torus persistence (`PROVED`)

- **Decreasing in `\rho`:** put `s=1-\rho\uparrow`. `\log\kappa=2\log s+\mathrm{const}-\log m-\log J`; `\partial_s\log\kappa=2/s-a/m-(a+2a^2)/J`. Since `m=1+a+as>as` gives `a/m<1/s`, and `J=1+a+as+2a^2s>s(a+2a^2)` gives `(a+2a^2)/J<1/s`, we get `\partial_s\log\kappa>0`, i.e. `\partial_\rho\kappa<0` for all `a>0,\rho\in(0,1)`.
- **Increasing in `a`:** writing `b=1+s`, `\kappa=a^2(1+2a)/[(1+ba)(1+ba+2sa^2)]`, direct differentiation yields
  \[
  \frac{d}{da}\log\kappa=\frac{2+(2b+6)a+8ba^2+(2b+4s)a^3}{a(1+2a)(1+ba)(1+ba+2sa^2)}>0,
  \]
  all coefficients positive for `a>0,s>0`; hence `\kappa` is strictly increasing in `a`.
- **`a\to\infty`:** `\kappa(\rho,\infty)=\frac{1-\rho}{2-\rho}`; at `\rho=1/16`, `\kappa=15/31\approx0.483871`, and `W\to\rho(1-\rho)/(2-\rho)=15/496`, `D\to\rho=1/16`, `A\to0`.
- **`a\to0^+`:** `\kappa(\rho,a)=a^2(1-\rho)^2+O(a^3)\to0`.
- **`\rho\to0^+`:** `\kappa(0^+,a)=a^2/(1+2a+2a^2)` (`1/5` at `a=1`, `16/41` at `a=4`).
- **Legal tori:** for `L=2n+4`, `\rho_n=(n/(2n+4))^4` satisfies `0<\rho_n<1/16` and `\rho_n\uparrow1/16` as `n\to\infty` (values `1/256,1/81,256/6561,...` for `n=2,4,16`). Since `\kappa` decreases in `\rho`, `\kappa(\rho_n,a)>\kappa(1/16,a)>0` for every finite `n`; it never decays like `K/n'^2`.

**Exact table at `\rho=1/16` (`PROVED` exact Fractions, §F):**

| `a` | `\kappa` | `W` | `D=\tau` | `A` |
|---:|---:|---:|---:|---:|
| `1/4` | `27/779` = .034660 | `27/14288` = .0018897 | `41/752` = .054521 | `19/376` = .050532 |
| `1` | `675/3619` = .186516 | `675/69184` = .0097566 | `77/1472` = .052310 | `47/1472` = .031929 |
| `4` | `81/217` = .373272 | `81/3808` = .021271 | `31/544` = .056985 | `7/544` = .012868 |
| `\to\infty` | `15/31` = .483871 | `15/496` = .030242 | `1/16` = .0625 | `0` |

At `a=1,\rho=1/16`: `W=675/69184`, `D=77/1472`, `\kappa=W/D=675/3619`, `\alpha_D=1472/77`, `S_v=D-C^2/A=2/47`, `\alpha=47/2>\alpha_D`, `\alpha_DW=\kappa`, `\alpha W=675/2944\approx0.2293>\kappa`: all sandwich inequalities are exact and `\alpha` is strictly looser. Both `\kappa` and `W` remain positive constants independent of `n'`, so **both `M2` and `(W)` fail in the positive/RP/coarse-law class for every fixed `a>0`**. Because `\kappa(\rho_n,a)` is bounded below by `\kappa(1/16,a)` (e.g. `0.0347` at `a=1/4`, `0.1865` at `a=1`, `15/31` in the `a\to\infty` limit), no choice of `a` makes the leakage `O(1/n'^2)`. **Scope:** this is a `COUNTEREXAMPLE` to positivity/RP/coarse-law-only arguments and a strong non-Wilson tower-obstruction analogue; it is **not** an actual SU(2) Wilson counterexample (`OPEN`), and no local finite-range non-Wilson model with persistent `\kappa` is known (report).

---

## 4. Bridges to adjacent openings and consumers

### 4.1 Opening 13 (`R1`, `R_{\rm coh}\le Cn'^3`) → Opening 15 (`(W)`, `M2`) (`PROVED` algebra + exact constants)

With `D(g)=\sum_x\|w_x(g)\|^2`, `R_{\rm coh}(g)=\|\sum_xw_x(g)\|^2/D(g)` and `L(g)=D(g)/(n'^4A(g))\in[0,1]` (conditional-covariance inequality `D\le n'^4A`; report Lemma 1.2), direct algebra gives
\[
\boxed{\ W(g)=\frac{\|\sum_xw_x(g)\|^2}{n'^4\sum_x\|R_xJg\|^2}=\frac{R_{\rm coh}(g)L(g)}{n'^4}.\ }
\tag{4.1}
\]
Hence uniform bounds
\[
R_{\rm coh}(g)\le C_Rn'^3,\qquad L(g)\le\frac{C_L}{n'}\qquad(\forall g\in H_c)
\ \Longrightarrow\ W\le\frac{C_RC_L}{n'^2}\ \Longrightarrow\ \kappa\le\frac{\alpha_DC_RC_L}{n'^2}
\]
(and `\le\alpha_0C_RC_L/n'^2` if `\alpha_D\le\alpha_0`). This is the exact transferable lemma from Opening 13 to Opening 15 and its consumer: **`R_{\rm coh}\le Cn'^3` alone only gives `W\le C/n'` (one power short), so the useful bridge needs the extra `1/n'` factor in `L`** (or directly `(W)`). Exact benchmark constants:
- **Product-Gaussian trial (`g=c^2-1`)**: `R_{\rm coh}=(2/3)n'^3`, `L=3/[4(2n'+1)]\le3/(8n')`, `W=1/[2n'(2n'+1)]`, so `(C_R,C_L)=(2/3,3/8)\Rightarrow K=C_RC_L=1/4`, matching `n'^2W\to1/4` and `n'^2\kappa\to1/4` (`\kappa=1/(2n'+1)^2`; report/136 corrected values).
- **Wilson single-plaquette flat-face odd-6 channel** (leading order, `\beta_W=0` `c_h=1+3/n'+1/n'^2\to1`, `A_0=1+4/n'+3/n'^2=(n'+1)(n'+3)/n'^2`): `R_{\rm coh}^{(2,\rm odd6)}/n'^3=(2n'^2-2n'+1)/[n'(2n'-1)]\in[25/28,1)`, `L^{(4)}=(2n'-1)/(128n'^2A_0)\le1/(64n')`, hence `W_{\rm flat}\le1/(64n'^2)` and `\kappa_{\rm flat}\le1/(64n'^2)\cdot(1+O(1/n'))`; exact `n'^2\kappa_4^{\rm flat}\to1/64` (report; our checks §G). Thus the very channel that kills `R_{\rm coh}\le Cn'^2` meets `(W)` at the target exponent with sharp constant `1/64`, and `(W)` cannot be improved to `o(1/n'^2)` on actual Wilson.

### 4.2 Opening 14 (`R2`, fibre margin `\alpha_D`) (`PROVED` conditional bridge)

The exact sandwich (0.1)/(1.2) shows both fibre margins are load-bearing for any two-sided equivalence: `\alpha_D\le\alpha_0` (uniform lower bound `\lambda_{\min}(D)\ge1/\alpha_0>0`) gives `(W)_K\Rightarrow\mathrm{M2}_{\alpha_0K}`, while `\tau\le c_0` (automatic from `T\preceq c_0I`) gives `\mathrm{M2}_{K'}\Rightarrow\text{(W)}_{c_0K'}`. S1/S2 show neither uniform lower bound nor upper bound can be dropped in the abstract block class. For actual Wilson, `\lambda_{\min}(D)\ge\lambda_0>0` uniformly along towers is `OPEN`; `\alpha\le\alpha_0` from SDPI is weaker than `\alpha_D\le\alpha_0` and is not needed for the best upper factor `\alpha_D`. Note also `D\le c_0I` gives `\alpha_D\ge c_0^{-1}` only; S1 has `\tau\approx0`, so `\alpha_D` can diverge even with `D\le c_0I`.

### 4.3 Openings 19/20 (`R8` fixed-margin cross/leakage, `R9` Gram margin) (`PROVED` conditional transfer)

Let `n'=2n_{j-1}` at tower step `j` (`n_{j-1}` coarse side). If `(W)_{K_W}` holds uniformly and `\alpha_D\le\alpha_0`, then for every `n_{j-1}\ge1`
\[
\kappa_j\le\frac{\alpha_0K_W}{n_j'^2}=\frac{\alpha_0K_W}{4n_{j-1}^2}\le\frac{\alpha_0K_W/4}{n_{j-1}}.
\]
In coarse-side units the `M2` target `\kappa\le K_{\rm coarse}/n^2` corresponds to `K_{\rm coarse}=K_{n'}/4`, so `(W)_{K_W}` supplies `K_{\rm coarse}=\alpha_0K_W/4`. This feeds the fixed-margin Gram-closure consumer (report condition (c)/report: `\kappa_j\le K_1/n_{j-1}` with `K_1=\alpha_0K_W/4`; at fixed margin `m=C_A^0-\alpha_j>0`, summable along dyadic towers). The `n^{-2}` scale is the sharp exponent fixed by the flat-face channel (`K\ge\beta_W^4/64` in the two-order window, report), while the `C_A^0=1` branch additionally needs `\alpha\le1-c/n` plus `(M1)` (report; `OPEN`). The `\kappa\leftrightarrow\delta^2` consumer bounds quoted from earlier working reports are
\[
\frac{c_0}{\tau}\,\kappa\le\delta^2\le\frac{\alpha_D\beta_0\kappa}{(1-\kappa)^2},
\]
so on any class with `\tau\le c_0\le C`, `\alpha_D\le\alpha_0`, `\kappa\le\kappa_0<1`, `(W)_K` gives `\delta^2=O(1/n'^2)` (fixed aspect); this is `PROVED` algebra conditional on the quoted bounds, not an actual-Wilson closure.

### 4.4 Overall mass-gap routeI status / external context

For **actual 4D SU(2) Wilson** (top step or intermediate tower laws), both `(W)_K`/`M2` and the direct compressed-operator criterion remain `OPEN`: no proof and no actual-Wilson counterexample exist in this slot or in the audited report Opening-15 reports. External survey report (`[internal archive]`, submitted as `research/GLOBAL_EXTERNAL_SURVEY.md`) found **no external 4D weak-coupling proof of `(W)`/`M2`**; the external frontier consists of lower-dimensional LSI/transfer results (Piazza-Shen 2D LSI; Francescato 3D SU(2) under arithmetic/implementation hypotheses; Goldstein-Guevara 3D abelian Higgs), strong-coupling LSI windows (Shen-Zhu-Zhu; rStation preprints `CLAIMED`, unrefereed), and conditional one-box/purity reductions (Smith; One Cube; v4; da Silva Jr; George; Maloney; arhancanli WIP) whose seed inputs are open. None supplies an actual-Wilson `(W)`/`M2` bound; all remain `CLAIMED`/not inputs here.

---

## 5. Reconciliation, errata, and scope notes

1. **`\alpha_D` replaces `\alpha` as the sharp upper factor (`ERRATUM` to report wording).** report states `\kappa\le\alpha W` and `\kappa\ge W/\tau`; `\kappa\le\alpha W` is true but `\alpha\ge\alpha_D` with strict inequality whenever `C\ne0` (`\alpha=1/(d-c^2/a)`, `\alpha_D=1/d` in scalar blocks; RP `a=1,\rho=1/16`: `\alpha=47/2`, `\alpha_D=1472/77`). Use `\kappa\le\alpha_D W` for sharp equivalence; `\alpha` remains a valid weaker sufficient constant. (`PROVED` §1-3.)
2. **report exact errors (confirmed by report, re-used here):** corrected product-Gaussian flat-face block is `A=D=1+1/(2n')`, `|C|=1/(2n')`, `\kappa=1/(2n'+1)^2`, `W=1/[2n'(2n'+1)]` (not `1/(2n'-1)^2`, `A=1-1/(2n')`); corrected Wilson plaquette anchor count is `N_{\rm touch}=n'^2(n'+1)(n'+3)`, `A_0=1+4/n'+3/n'^2` (`n'=4:35/16`, not `2`). report's `30n'^2` claim remains unverified/provisional (report); not used here.
3. **report direction typo:** legal tori give `\rho_n=(n/(2n+4))^4` **increasing** to `1/16` (from `1/256` at `n=2`), not decreasing to `1/16`. Since `\kappa(\rho,a)` decreases in `\rho`, the lower bound is `\kappa(\rho_n,a)>\kappa(1/16,a)`, preserving the persistent-leakage conclusion.
4. **report vs report:** the undressed identity `\kappa=W` is false unless `D` is scalar on the active channel; exact non-scalar examples in §1/§2 (`W=1,\kappa=5/8`) settle the wording. report's `c_0^{-1}\Lambda\le\kappa\le\alpha\Lambda` is valid; replacing `\tau` by `c_0` loses sharpness (`W/c_0\le W/\tau\le\kappa`), and replacing `\alpha` by `\alpha_D` sharpens it.
5. **earlier working reports `A(g)` errors** (not used in the bridge): for the product-Gaussian trial `A(g)=2+1/n'`, not `3/n'` or `2+3/n'`; our exact `A_{\rm full}=2+1/n'` reproduces `W=1/[2n'(2n'+1)]`.
6. **earlier working reports RP scope:** `\kappa=675/3619` at `a=1` is exact in the invariant constant sector (and top eigenmode in the report dense `N=16,V=1` check); our general `a` family gives stronger `15/31` in the `a\to\infty` limit. Neither is SU(2) Wilson; the noncompact U(1) lift is per report/BULK_CANCELLATION. Do not cite RP leakage as a Wilson counterexample.
7. **`M2` naming collision:** this Opening-15 `M2` is the SDPI leakage target `\kappa\le K/n'^2` (not Smith-trajectory `M2`; report E6).

---

## 6. Exact checks and reproducibility

`checks.py` (pure Python 3 stdlib, `fractions.Fraction` only; run `python3 run_checks.py` to tee `checks.log`) executes **623 exact assertions, 0 failures**:
- **§A:** scalar-block exact invariants (`\kappa,W,\tau,\alpha_D,\alpha,S,G`), harmonic-arithmetic identity `aG=1/(1-\kappa)`, additive defect `\kappa/(1-\kappa)`, dual Schur, vertical Schur, chain inequalities.
- **§B:** S1/S2 sharpness families for `n'=2,4,8,16,64`, `\alpha` vs `\alpha_D` strict example, `c_0` vs `\tau` gap.
- **§C:** direct criterion at `\varepsilon=1/4,1/9`; exact `T^{-1}` compression `G=S_c^{-1}` for rational blocks; refutation of naive additive/relative forms.
- **§D:** non-scalar vertical block `A=2,C=(1,1),D=\mathrm{diag}(1,4)` (`W=1,\kappa=5/8,\det S_v=3/2=4(1-\kappa)`), bottom/top eigenvector equality cases.
- **§E:** product-Gaussian updated block and corrected flat-face formulas, `R_{\rm coh}L/n'^4=W`, `L=3/[4(2n'+1)]`, `A_0`, flat-face ratio `<1/64`.
- **§F:** generalized RP family at `a\in\{1/4,1,4,16\}`, `\rho\in\{1/256,1/81,1/16,1/8,1/4,1/2,1\}`: exact `A,C^2,D,W,\kappa`, PSD, special values `27/779,675/3619,81/217`, `15/31` limit, `a\to0` and `\rho\to0` limits, derivative-sign certificates (monotone decreasing in `\rho`, increasing in `a`), legal-torus sequence `\rho_n\uparrow1/16` and `\kappa(\rho_n,a)>\kappa(1/16,a)`, exact RP `a=1` report data and `\alpha_D<\alpha`.
- **§G:** bridge factorization constants, product-Gaussian and flat-face `R_{\rm coh}L` products, consumer translations `\kappa\le\alpha_0K/(4n^2)\le(\alpha_0K/4)/n`.

**Bottom line:** Opening 15's algebra is settled sharply: `(W)` and `M2` are exactly equivalent up to `(c_0,\alpha_D,\tau)` with sharp constants, and `M2` has an exact compressed/Schur criterion; naive additive forms are false. The non-Wilson RP obstruction persists for every `a>0`, with exact curve peaking at `15/31` at legal density `1/16`. The remaining actual-Wilson target is the uniform all-`g`, all-order `(W)` (or direct `(L)`+fibre margin) bound, which is `OPEN`; `(W)_{C_RC_L}` follows from Opening-13's `R_{\rm coh}\le C_R n'^3` plus `L\le C_L/n'`, giving the consumer bridge with `K\approx1/64` on the flat-face channel.

---

## 7. Credits and external sources

- Internal lineage: report (`M2_LEAKAGE_PROOF`, RP Gaussian `675/3619`), earlier working reports/report (product-Gaussian and flat-face `R_{\rm coh}`, RP curve at `a=1`), report/129/131/134/135/136 (Opening-15 compressed-operator, `(W)`, exact checks and corrections), report (`[internal archive]`, `research/GLOBAL_EXTERNAL_SURVEY.md`).
- External (no direct mathematical input to the exact algebra above; scope/context per report): Shoal, `shoal/yang-mills-mass-gap`, <https://shoal.club/shoal/yang-mills-mass-gap>, issues #8 (V-2) and #11 (V-5); OpenAI October Yang-Mills Lean package, `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0; Wightman QFT from Wilson lattice, no unique infinite-volume limit and no mass gap); L. Alpöge & E. Sussman, `ethanwsussman/Yang--Mills-LLM-experiment` (cite only; no licence file); KITP Yang-Mills Working Group statements 3 (Nov 9, 2026) and 4 (Nov 25, 2026); Clay Mathematics Institute Yang-Mills problem page (status: unsolved, fetched 2026-12-23); M. Goldstein & A. Guevara, `marikgoldstein/qed3-mass-gap` (Apache-2.0) and Hexagon `2611.00321v2`, `2611.00369v2` (CC-BY-4.0); A. Francescato, Hexagon `2612.00919v3`, `2612.03348v2` (CC-BY-4.0); T. Grover, arXiv:2611.07400; OpenAI Haldane-gap preprint (Sept 24, 2026); J. Piazza & H. Shen, arXiv:2610.35286; H. Shen, arXiv:2611.39042; R. Nissim, arXiv:2510.22788; T. Misumi, arXiv:2612.00849; rStation AI-generated preprints <https://rstation.ai/problems/yang_mills/papers> (no explicit licence; cite only, unrefereed, `CLAIMED`); arhancanli/yang-mills-mass-gap (no licence; cite only, WIP conditional, no mass gap); Yi Yu, Zenodo 25530047 (no licence; cite only); Smith Zenodo 24094979 (CC-BY-4.0); da Silva Jr Zenodo 25508176 (MIT); J. G. George Zenodo 23227070 (CC-BY-4.0); Rémondière Zenodo 24287758 v1.3.2 (CC-BY-4.0); Maloney Zenodo 24628312 (CC-BY-4.0); `bharathsrivats/fisher-lorentz-formalization` (Apache-2.0); `ColinBundschu/mass-gap` (Apache-2.0); `scottnarmstrong/yang-mills-informalization` (Apache-2.0); `hairer/humanise-yang-mills` (CC-BY-4.0); `AIdevsmartdata/yang-mills-lean-statement` (Apache-2.0). All external claims remain `CLAIMED`/not independently verified here; no unlicensed files copied.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
