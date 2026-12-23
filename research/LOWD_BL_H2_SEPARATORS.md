# Low-D BL vs H2/X_avg separators: exact all-L 2D Z2 tube solution

**Slot:** report (E2 Exploit-Bridge, Opening 23) · **Wave:** report · **Date:** 2026-12-23
**Work dir (all writes):** `[redacted]/yang-mills/[internal archive]`
**Labels:** `QUOTE`, `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`.

---

## 0. Verdict at a glance

1. **No actual 4D SU(2) Wilson breakthrough; wall unchanged (`OPEN`, no breakthrough claim is made).** `(BL)`, `p=1` `(X_avg)`, diagonal `(H2)`, weak-coupling `(F)/(BP_f)/(D)`, and the mass gap remain `OPEN`. All new `PROVED` statements below are exact finite-lattice/operator-algebra results or exact low-dimensional testbed theorems; they do not refute or prove actual 4D Wilson `(BL)`/`(H2)`.

2. **New all-`L_x` exact solution of the 2D Z2 gauge tube (`PROVED`, closes report's `OPEN` all-`L_x` item).** For the 2D Z2 gauge torus `L_x×2` (`L_x=2L_c≥4` even), weight `∝∏_p(1+mU_p)` with `m=tanhβ∈(0,1)`, block map `b=2` onto the `L_c×1` coarse tube, and cube side `n'=2`:
   \[
   \boxed{\ \delta(m):=\frac{r^2}{1+r^2+r^4}=\frac{m^4}{1+m^4+m^8},\qquad r=m^2.\ }
   \]
   On the `b_h`-even subspace (functions of the even vertical-loop holonomies `z_X=V_{2X}`), each cube operator satisfies the exact scalar identity
   \[
   D_x=\delta(m)\,(I-P_{T(x)})\qquad\text{for every cube translate }x,
   \]
   and `D_x=0` on the `b_h`-odd subspace. Hence
   \[
   S=\delta(m)A\quad\text{on }b_h\text{-even},\qquad
   \boxed{\ \varepsilon_X^{\rm opt}=\delta(m)=\frac{m^4}{1+m^4+m^8}\quad\text{for all even }L_x\ge4,\ }
   \]
   \[
   \boxed{\ \|S\|=\delta(m)\|A_{\rm even}\|=4L_c\,\delta(m)=2L_x\frac{m^4}{1+m^4+m^8},\qquad C_\partial=\frac{\|S\|}{n'}=L_x\,\delta(m)\to\infty.\ }
   \]
   In particular at `m=1/2`, `δ=16/273` and `‖S‖=32L_x/273` **exactly** (rational certificate in `src/checks.py`: `128/273, 64/91, 256/273, 320/273` for `L_x=4,6,8,10`). The formula matches all recorded earlier working reports numerical table values at `L_x=4,6,8,10`, `m∈{0.1,0.2,0.5,0.8}`, to printed precision (`max rel err 3.7×10^{-9}`). This upgrades the former `TOY`/`NUMERICAL` Z2 tube separator to a **`PROVED` interacting gauge separator**: `p=1` `(X_avg)` holds exactly (`n'ε_X=2m^4/(1+m^4+m^8)∈(0,2)`, weak-coupling `→2m^4`) while uniform-in-`L_x` `(BL)` fails linearly in `L_x` for every `m>0`.

3. **Exact rational certificates.** `src/checks.py` (pure stdlib `fractions`) certifies in exact rational arithmetic for `L_x=4`, `m=1/2` and `m=1/3`: all four single-cube identities `D_x=δ(I−P_T)` on `b_h`-even, `D_x=0` on `b_h`-odd, `S=δA` on `b_h`-even, exact rational symmetric `LDL^T` PSD certificates for `S` and `δA−S`, the variance-ratio identity, the exact `m=1/2` norm table, 1D Ising `q_n(t)>0` sum-of-squares checks, and no-bypass constants. Result: **PASS 40 / FAIL 0** (12 D1 loop cases plus 28 emitted checks; reproduce `python3 src/checks.py`; log `checks.log`).

4. **Consolidation of BL vs H2/X_avg separators (rigorous statement).**
   - **`PROVED` 1D full-`L²` product-Gaussian separator** (report Thm 3.1/§3.2; all-`L` gap lemma report §2): `ε_X=1/(n'+1)` for all `L≥n+1`, while `‖S‖≥⌊L/(n+1)⌋→∞`; a local, reflection-positive scalar model with uniform `p=1` `(X_avg)` and non-uniform `(BL)`.
   - **`PROVED` 2D Z2 tube gauge separator** (new theorem above): `ε_X=δ(m)` for all even `L_x≥4`, `‖S‖=2L_xδ(m)→∞`.
   - **1D Ising block-product** (report/167/169; independently checked algebraic identities here): exact coarse law `∝∏(1+tc_y)(1+t^LF)`, all-`L`, all-`β>0`, all-`n` BL divergence `‖S‖≥(q_n(t)/2)L→∞` with `q_n(t)>0` explicit sum-of-squares (`PROVED`). Its full `p=1` `(X_avg)` upper bound and uniform-in-`L` `(H2)` constants remain `OPEN` (report only proves the trivial `X_avg(1)` plus an `L`-independent positive mode ratio; earlier working reports finite-`L` numerics show tame/finite-`L` values, and single-cube contractions approach `2/9` even and `5/9` odd as `β→∞`, so **no uniform-in-`β` `p=1` claim at fixed `n'=2` is made**). The rigorous `p=1` separators are therefore the exact product Gaussian and the new exact Z2 tube theorem.
   - **Boundary-rank route dead** (`COUNTEREXAMPLE` to report Thm 2(5)/Thm 3; report/167 confirmed): `rank(D_x)=2^{L-|T|}` (`8/4` at `L=4`, `32/16` at `L=6`), not `≤q²=4`; `g_x=(I−P_T)F` is not `σ(c_{T(x)})`-measurable (`F=c_0c_1`, `T={0}` gives `g_x=c_1(c_0−E[c_0|c_1])`). Only the full fine-exterior frame `D_x=A_xA_x^*` and report Thm 1/Thm 2(1-4) remain valid. No finite boundary-rank H2 bound independent of `L` exists.

5. **External certificate comparison (`QUOTE`/assessment; no external input to E/H1/H2/P).** report's verified survey records Yi Yu Zenodo 25530047 (4D SU(3) plaquette bounds at `β=6`, exact rational certificates + two checkers; no licence → cite only; fixed spacing, no continuum/gap; unrefereed) and rStation AI preprints (#2/#4/#10/#11/#20, exact rational/`verify.py` claims; unrefereed, no explicit licence → cite URLs only). We did not download/replay Yi Yu's tarball or rStation code; we independently built our own exact rational certificates for the finite Z2 tube and verified every arithmetic identity from scratch. Those external packages supply no `E/H1/H2/P` estimate and are not used as inputs.

---

## 1. Exact operator frame and consolidated BL/X_avg/H2 implications

All identities in this section are algebraic (`PROVED`) for every finite torus, fine law `μ'`, coarse block map `c` with push-forward `μ^c=c_*μ'`, `U F=F∘c`, fine-cube exterior projection `P'_x`, coarse `T(x)` (coarse variables/path supports meeting the fine cube), `P_T=E_{μ^c}[·|c_{E\T(x)}]`:

\[
M_x:=U^*P'_xU,\qquad D_x:=M_x-P_T=(I-P_T)M_x(I-P_T)\succeq0,\qquad
S:=\sum_{x\in X'}D_x,\qquad A:=\sum_{x\in X'}(I-P_{T(x)}).
\tag{1.1}
\]

1. `0≼M_x≼I`, `M_xP_T=P_TM_x=P_T`; hence `0≼D_x≼I−P_T`. Therefore
   \[
   0\preceq D_x\preceq I-P_{T(x)},\qquad 0\preceq S\preceq A\preceq |X'|\,I,\qquad |X'|=(bL)^d.
   \tag{1.2}
   \]
   `S≤A` gives the universal trivial `(X_avg)(1)`; the entire content of `p=1` `(X_avg)` is the gain `ε_X≤B/n'`.
2. For every coarse `F`, with `g_x=(I−P_T)F`:
   \[
   \langle F,D_xF\rangle_{\mu^c}=\|P'_x(g_x\circ c)\|^2_{\mu'},\qquad
   \langle F,AF\rangle_{\mu^c}=\sum_x\|g_x\|^2_{\mu^c},
   \tag{1.3}
   \]
   and `(X_avg)(ε_X) ⇔ S≼ε_X A` on mean-zero coarse functions; optimal `ε_X^*=‖A^{-1/2}SA^{-1/2}‖`.
3. `(BL)` `‖S‖≤C_∂ n'^{d-1}` plus `(BP_f)(ϖ)` (`n'^{-d}⟨F,AF⟩≥ϖ Var(F)`) implies `(X_avg)` with `ε_X≤C_∂/(ϖ n')` (`PROVED` algebra, earlier working reports; sufficient, not necessary).
4. **General-aspect no-bypass (`PROVED`, report/167/169):** if `(X_avg)` holds with `ε_X≤B/n'`, then `‖S‖≤(B/n')‖A‖≤(B/n')|X'|=B(bL/n')^d n'^{d-1}`, i.e. `(BL)` holds with `C_∂≤B(bL/n')^d`. On bounded aspect `bL/n'≤κ_0`, `p=1` `(X_avg)` and `(BL)` are equivalent up to constants (`C_∂≤Bκ_0^d`; converse with `(BP_f)`, `B≤C_∂/ϖ`). On the v7 minimal torus `d=4,b=2,L=2n+4,n'=2n`, `bL/n'=2+8/n'=:κ`, `C_∂≤B(2+8/n')^4≤256B` (`n'≥4`; max `256` at `n'=4`, limit `16B`). Thus on minimal/constant-aspect tori `p=1` `(X_avg)` cannot bypass `(BL)` logically.
5. **Separation only at unbounded aspect or via `X_avg` not implying BL with `L`-uniform constant.** The exact separators in §2,§3 live at fixed `n'`, `L→∞` (aspect ratio `→∞`): the no-bypass bound degrades as `(bL/n')^d` and the actual `‖S‖` grows linearly in `L`/`L_x`, exactly matching the aspect factor. On actual minimal-torus Wilson towers (bounded aspect `κ≤4`), a uniform `B` still gives a uniform BL cap `≤256B` (`→16B`); the two uniformities stand or fall together there.
6. **Exact H2 form (`PROVED`, report Thm 1 / H2_RP_SPECTRAL):** `S(n',n;C_A,C_B) ⇔ C_A^{-1}Π_V+C_B^{-1}T_c≼L'` on `L²_0(μ')`; sharp constants are exact Schur quantities `C_A^{min}=1/λ_min(S_V)`, `C_B^{sep}`, with admissible `(C_A,C_B)` frontier `C_B^{min}(C_A)`. This is dimension-free/exact; no analytic uniform Wilson bound is supplied by our low-D results.
7. **report `N_0` correction (carry forward):** for the conditional `C_B≤1+K/√n'` chain (`E=400√(B/ϖ)`, `K=B+2E`) the unqualified threshold is `√n'_0=E+√(E^2+2B)` (only differs from `(B+2E)^2` for tiny `B<1`).

---

## 2. New theorem: exact all-`L_x` solution of the 2D Z2 gauge tube (`PROVED`)

### 2.1 Model and gauge-invariant coordinates

Fine torus `L_x×2` with `L_x=2L_c≥4` even (columns `x∈Z_{L_x}`, rows `y∈{0,1}`); edges: horizontal `h_x^y` from `(x,y)→(x+1,y)`, vertical `v_x^0` from `(x,0)→(x,1)` and `v_x^1` from `(x,1)→(x,0)` (parallel edges between the two rows at column `x`). Fine Z2 gauge weight `∝∏_{p}(1+m U_p)`, `m=tanhβ∈(0,1)`, `U_p` plaquette products; plaquettes at column `x`: `p_x^0=h_x^0 v_{x+1}^0 h_x^1 v_x^1`, `p_x^1=h_x^1 v_{x+1}^1 h_x^0 v_x^0`.

Gauge-invariant coordinates (`PROVED`): fix `v_x^1=1` using gauges at row `1`; then `V_x:=v_x^0 v_x^1=v_x^0` (`x∈Z_{L_x}`), `t_x:=h_x^0h_x^1` (`x∈Z_{L_x}`), and `H^0:=∏_x h_x^0` are complete independent coordinates (`2L_x+1` bits; residual diagonal gauge can fix `h_x^0=1` for `x<L_x−1` without changing `V_x,t_x`). In these coordinates
\[
p_x^0=V_{x+1}t_x,\qquad p_x^1=V_x t_x,\qquad
W(V,t)=\prod_{x\in Z_{L_x}}(1+m t_xV_{x+1})(1+m t_xV_x).
\tag{2.1}
\]
Summing each `t_x∈{±1}` independently (for fixed `V`) gives
\[
\sum_{t_x=\pm1}(1+m t_xV_{x+1})(1+m t_xV_x)=2(1+rV_xV_{x+1}),\qquad r:=m^2,
\tag{2.2}
\]
so the marginal on `V` is a 1D periodic Ising chain with pair weight `(1+rV_xV_{x+1})`; `H^0` is uniform and independent (the weight is independent of `H^0`).

Coarse block map (`b=2`, straight path): coarse torus `L_c×1`; coarse invariants `c=(b_h=H^0,\;z_X=V_{2X},\;X=0,\dots,L_c−1)`. Summing the odd `V_{2X+1}` from the `V`-chain gives the coarse marginal on `z`:
\[
\mu^z(z)\propto\prod_{X=0}^{L_c-1}(1+\rho z_Xz_{X+1}),\qquad \rho=r^2=m^4,
\tag{2.3}
\]
(with `b_h` uniform independent). Indeed `∑_{V_odd}(1+r z_X V_odd)(1+r V_odd z_{X+1})=2(1+r^2z_Xz_{X+1})`. This recovers the observed `L_x=4` correlation `32/257` at `m=1/2` (`2ρ/(1+ρ^2)`, `ρ=1/16`) and all coarse weights reproduced by report's exact orbit builder (`NUMERICAL` agreement).

Cube convention (`base-link`, `n'=2`): cube anchor `(x_0,y_0)` covers fine edges with base in `x_0,x_0+1` (columns) `×` all `y∈{0,1}` (since `L_y=2`); anchors `y_0=0,1` give identical operators, so there are `2L_x=4L_c` cube translates (`L_x` column anchors `x_0`, each counted twice).

### 2.2 Coarse `T(x)` and exterior observations

For column anchor `x_0`:
- `x_0=2X` even: coarse `T` includes `ch(X),cv(X)`, so the coarse exterior cycle space is generated by `cv(Y)` for `Y≠X` (removing `ch(X)` breaks the horizontal cycle; `b_h=H^0` is not observable). Thus `P_T=E_{\mu^c}[·|z_{Y},Y≠X]`; omits `z_j` with `j=X`.
- `x_0=2X+1` odd: coarse `T` includes `ch(X),ch(X+1),cv(X+1)`; again the horizontal cycle is broken and `b_h` is invisible; `P_T=E_{\mu^c}[·|z_{Y},Y≠X+1]`; omits `z_j` with `j=X+1 (mod L_c)`.

In both cases `b_h` is not observable from any exterior (removing horizontal edges at the two cube columns breaks the horizontal cycle), and on functions odd in `b_h`: `P_TF=0`, `P'_x(F∘c)=0`, hence `M_xF=0`, `D_xF=0`; while `(I−P_T)F=F`. On `b_h`-even functions `F=f(z)`, `P_T f=E_{\mu^z}[f|z_{≠j}]`.

Fine exterior for `x_0=0` (even; columns `0,1` removed) consists of all edges based at columns `R={2,3,\dots,L_x−1}` except dangling horizontal edges `h_{L_x−1}` (which connect column `L_x−1` to removed column `0` and lie in no cycle). Its cycle space is generated by `V_y` for `y∈R` and plaquettes between consecutive `R` columns, which yield `t_y` for `y=2,\dots,L_x−2` (equivalently `V_y,t_y` for `y∈R` except `t_{L_x−1}`). Since the observed `t_y` (`y=2,\dots,L_x−2`) enter the weight `(2.1)` only through observed `V_y,V_{y+1}`, they cancel from the conditional law of the hidden variables. The hidden variables are `V_0,V_1,t_0,t_1,t_{L_x−1}`; summing hidden `t`'s gives the segment weight (`z_{-1}:=V_{L_x−2}`, `z_1:=V_2`):
\[
\Pr(V_0,V_1\mid V_R)\propto (1+r\,V_{L_x-1}V_0)(1+r\,V_0V_1)(1+r\,V_1V_2).
\tag{2.4}
\]
For the odd anchor `x_0=1` (columns `1,2`), the identical computation holds with `V_0` and `V_3` as boundary spins and hidden `V_1,V_2` (omitted coarse `z_1=V_2`).

### 2.3 Single-cube identity `D_x=δ(m)(I−P_T)`

Let `g=(I−P_T)f` on `b_h`-even functions. Since `z_j∈{±1}` and `P_T` conditions on `z_{≠j}`, we can write uniquely
\[
g(z)=h(z_{≠j})\big(z_j-m_j(z_{≠j})\big),\qquad
m_j(z_{≠j}):=E_{\mu^z}[z_j\mid z_{≠j}].
\tag{2.5}
\]
Because `P_T g=0`, `D_x g=M_x g` and
\[
\langle f,D_xf\rangle=\|P'_xg\|^2_{\rm fine}.
\tag{2.6}
\]
Take the even anchor `x_0=0` (`j=0`, `z_j=V_0`). Fine exterior observes all `V_y` outside `{0,1}` (and `h(z_{≠j})`, `z_{≠j}` are exterior measurable), so
\[
(P'_xg)=h(z_{≠j})\big(E[V_0\mid V_R]-m_j(z_{≠j})\big).
\tag{2.7}
\]
Here `m_j` depends only on the two coarse neighbours `z_{-1}=V_{L_x-2}` and `z_1=V_2`:
\[
m_j=\frac{\rho(z_{-1}+z_1)}{1+\rho^2z_{-1}z_1}.
\tag{2.8}
\]
The fine exterior additionally observes the odd boundary spin `a:=V_{L_x−1}` adjacent to `V_0` on the other side. Summing `V_1` in (2.4) (giving `2(1+\rho V_0z_1)`) gives the conditional mean of `V_0` given `a,z_1`:
\[
M(a,z_1):=E[V_0\mid a,z_1]=\frac{r\,a+\rho\,z_1}{1+r\rho\,a z_1},\qquad \rho=r^2.
\tag{2.9}
\]
(Indeed numerator `∑_v v(1+rav)(1+\rho v z_1)=2(ra+\rho z_1)`, denominator `2(1+r\rho a z_1)`.) The law of `a` given `z_{≠0}` depends only on `z_{-1},z_1`:
\[
\Pr(a\mid z_{-1},z_1)\propto (1+r a z_{-1})(1+r\rho a z_1).
\tag{2.10}
\]

**Variance-ratio lemma (`PROVED`, exact algebra):** Let `s:=z_{-1}z_1∈{±1}`. Set `z_{-1}=1,z_1=s` by symmetry. Then:
\[
V_c(s):=\operatorname{Var}(z_0\mid z_{-1},z_1)=1-m_j^2=\frac{(1-\rho^2)^2}{(1+\rho^2s)^2}
\tag{2.11}
\]
(independent numerator `(1-\rho^2)^2` for both `s=±1`), while
\[
C(s):=\operatorname{Var}\big(M(a,z_1)\mid z_{-1},z_1\big)=\delta\,V_c(s),\qquad
\delta=\frac{r^2}{1+r^2+r^4}.
\tag{2.12}
\]
For `s=-1`, `V_c(-1)=1`, `m_j(-1)=0`, `Pr(a=1)=(1+r+r^2)/(2(1+r^2))`, `Pr(a=-1)=(1-r+r^2)/(2(1+r^2))`, `M(1,-1)=r/(1+r+r^2)`, `M(-1,-1)=-r/(1-r+r^2)`, giving
\[
C(-1)=\frac{r^2}{2(1+r^2)}\Big(\frac{1}{1+r+r^2}+\frac{1}{1-r+r^2}\Big)=\frac{r^2}{1+r^2+r^4}=\delta.
\tag{2.13}
\]
For `s=+1`, `V_c(+1)=(1-\rho^2)^2/(1+\rho^2)^2` and direct substitution gives `C(+1)=δ V_c(+1)`; both cases are also verified in exact `Fraction` arithmetic in `checks.py` (`B1`, six rational `r`). Therefore for every `h(z_{≠j})`,
\[
\|P'_xg\|^2_{\rm fine}
=E_{\rm fine}\big[h(z_{≠j})^2(M(a,z_1)-m_j)^2\big]
=\delta\,E_{\rm fine}\big[h(z_{≠j})^2 V_c(s)\big]
=\delta\,\|g\|^2_{\mu^z}.
\tag{2.14}
\]
The odd anchor `x_0=1` has the mirrored calculation (hidden `V_1,V_2`, boundary `V_0` odd/even; `a=V_3`; same equations with `z_{≠j}` roles), so the same `δ`. Hence
\[
D_x=\delta(m)(I-P_{T(x)})\quad\text{on }b_h\text{-even},\qquad D_x=0\quad\text{on }b_h\text{-odd}.
\tag{2.15}
\]

### 2.4 Summation, exact `ε_X`, and exact `‖S‖`

Each omitted index `j∈Z_{L_c}` occurs from two column anchors (`x_0=2j` even and `x_0=2j−1` odd) and two `y_0` anchors, i.e. four cubes; hence on `b_h`-even
\[
S=4\delta\sum_{j=0}^{L_c-1}(I-P_j),\qquad
A=4\sum_{j=0}^{L_c-1}(I-P_j)\qquad\Longrightarrow\qquad S=\delta A
\tag{2.16}
\]
with `P_j=E_{\mu^z}[·|z_{≠j}]`. On `b_h`-odd, `S=0`, `A=4L_c I=2L_x I`.

**Optimal `(X_avg)` constant:** on `b_h`-even nonconstant functions `S=δA`; on `b_h`-odd `S=0≤δA`. Thus
\[
S\preceq\delta A,\qquad \varepsilon_X^{\rm opt}=\lambda_{\max}(A^{-1/2}SA^{-1/2})=\delta(m)=\frac{m^4}{1+m^4+m^8}.
\tag{2.17}
\]
(`δ>0`; equality attained on any nonconstant `b_h`-even function.)

**Operator norm of `S` (`PROVED`):** `A_{\rm even}=4\sum_j(I-P_j)≼4L_c I`, so `‖A_{\rm even}‖≤4L_c`. Let `V_j={\rm Ran}\,P_j` be the subspace of `L²(μ^z)` depending only on `z_{≠j}` (`dim V_j=2^{L_c-1}`). In the vector space of all real functions on `{±1}^{L_c}`, the span of all `V_j` consists of all multilinear monomials `∏_{i∈S}z_i` with `S` a proper subset of `{0,\dots,L_c-1}` (a function missing coordinate `j` has no monomial containing `j`; every proper monomial misses some `j`), hence has dimension `2^{L_c}-1`. Therefore its orthogonal complement in `L²(μ^z)` has dimension one; pick nonzero `F` with `P_jF=0` for all `j`. Then `A_{\rm even}F=4\sum_j(I-P_j)F=4L_cF`, so `‖A_{\rm even}‖=4L_c=2L_x`. Consequently
\[
\|S\|=\delta\|A_{\rm even}\|=4L_c\delta=2L_x\frac{m^4}{1+m^4+m^8}.
\tag{2.18}
\]
All steps are exact; the `L_x=4` finite identities and PSD certificates are additionally verified in exact rational arithmetic (`checks.py` A1-A6, B1), and `D_x=δ(I−P_T)` for every `x_0` is confirmed numerically at `L_x=4,6`, `m=0.5,0.2` (`src/z2_singlecube.py`, max error `0.0` to double precision).

### 2.5 Corollaries, scope, and exact tables

- **`PROVED` all-`L_x` Z2 tube separator:** for every even `L_x≥4` and every `m∈(0,1)`,
  \[
  n'\varepsilon_X=2\frac{m^4}{1+m^4+m^8}\in(0,2)\quad(\sim2m^4\ \text{as }m\downarrow0),\qquad
  C_\partial=\frac{\|S\|}{n'}=L_x\frac{m^4}{1+m^4+m^8}\ \xrightarrow{L_x\to\infty}\ \infty.
  \]
  Thus `p=1` `(X_avg)` holds with an explicit `L_x`-independent `B=2m^4/(1+m^4+m^8)`, while `(BL)` at fixed `n'=2` fails by linear growth in `L_x` for every `m>0`. This closes the `OPEN` all-`L_x` Z2 tube formula flagged in report §4/report and upgrades earlier working reports's `TOY`/`NUMERICAL` gauge separator to `PROVED`.
- **Exact rational values at `m=1/2` (`r=1/4`):** `δ=16/273`;
  `‖S‖=32L_x/273`: `L_x=4: 128/273=0.4688644689`, `L_x=6: 64/91=0.7032967033`, `L_x=8: 256/273=0.9377289377`, `L_x=10: 320/273=1.1721611722`; `ε_X=16/273`, `n'ε_X=32/273`, `C_∂=16L_x/273`. These match earlier working reports/report table values to all printed digits.
- **Comparison with recorded tables (`checks.py` C1):** 12 rows across `L_x=4,6,8,10`, `m∈{0.1,0.2,0.5,0.8}` have `max rel err 3.7×10^{-9}` (consistent with printed decimal rounding); weak-coupling `m=0.1` gives `ε_X=10000/101010001≈9.9990×10^{-5}` matching `≈m^4` and `n'ε_X≈2m^4`.
- **Scope warnings:** This is a 2D Z2 gauge model on a `L_x×2` tube with coarse torus `L_c×1` (degenerate coarse `y`, fixed `n'=2`, sub-legal relative to v7's 4D cube tower). It is **not** a 4D SU(2) Wilson measure and does not refute actual-Wilson `(BL)` on bounded aspect/minimal tori; it does show rigorously that `(BL)` is not a necessary consequence of `p=1` `(X_avg)` at unbounded aspect, and it exhibits the exact scalar single-cube mechanism (`D_x=δ(I−P_T)`) against which any proposed coarse-only/RP/gauge-invariance proof architecture must be tested. For `L_x=2` the cube covers the whole torus (`D_x=0`, `ε_X=0`); our theorem covers `L_x≥4` even.

---

## 3. Consolidation of 1D Ising, product Gaussian, and boundary-rank results

### 3.1 1D Ising block-product (`QUOTE`/re-verified algebraic identities; uniform `p=1`/`H2` `OPEN`)

Fine periodic Ising chain `M=2L` spins, `t=tanhβ∈(0,1)`, block map `c_y=σ_{2y}σ_{2y+1}`, cube `n'=2n`. report/167 prove (`PROVED`):
\[
\mu^c(c)=\frac{\prod_y(1+tc_y)\,(1+t^LF(c))}{2^L(1+t^{2L})},\qquad F(c)=\prod_yc_y,\quad \|F\|=1,
\tag{3.1}
\]
\[
q_n(t):=\lim_{L\to\infty}\frac{\langle F,SF\rangle}{L}
=\frac{t^{2n}\big[(1+t^2)(1+t^{4n+2})-4t^{2n+2}\big]}{1-t^{4n+2}}
=\frac{t^{2n}\big[(t-t^{2n+1})^2+(1-t^{2n+2})^2\big]}{1-t^{4n+2}}>0,
\tag{3.2}
\]
with sum-of-squares numerator `N_n(t)=2t(1-t^{2n+1})^2+2t^{2n+1}(1-t)^2+(1-t)^2(1-t^{2n+1})^2>0` (`checks.py` D1/D2 re-verify exact identity/positivity for `n=1,2,3`, four rational `t`; at `t=1/2,n=1`, `q=29/112`, `a=27/16`, `q/a=29/189`). Hence for every `β>0`, every `n≥1`, `‖S‖≥⟨F,SF⟩≥(q_n(t)/2)L→∞`: **uniform-in-`L` `(BL)` fails for every `β>0,n≥1`** (`PROVED`). On the same mode `⟨F,AF⟩/L→a_n(t)=2−t^{2n}(1+t^2)`, and `ε_X(L)≤1` universally (`S≤A`), giving an `L`-independent positive mode ratio lower bound `q_n/a_n` and trivial upper bound `1`.

**Open gap (state honestly):** report/169 do not prove the full `p=1` operator bound `ε_X(L)≤B(β,n)/n'` uniformly in `L` for interacting 1D Ising; report proves only `ε_X≤1` plus the mode ratio, and report's single-cube contraction `ρ²<1` (numerical `L≤6,β≤3`) gives only `L`-uniform `ε_X≤ρ²` (not `p=1`), with `ρ²_even→2/9`, `ρ²_odd→5/9` as `β→∞`. Full `p=1`/uniform H2 for 1D Ising remains `OPEN`; do not cite report's `ε_X≤1` as a `p=1` separation. The rigorous `p=1` separators are product Gaussian (§3.2) and our new Z2 tube theorem (§2).

### 3.2 Full-`L²` product Gaussian (`PROVED` all-`L` in `d=1`; higher-`d` `OPEN`)

For iid `N(0,1)` fine sites on `(Z_{2L})^d`, `b=2` block averages, full `L²`, `n'=2n`:
- **1D all-`L` (`PROVED`, report Thm 3.1/§3.2; report gap lemma):** `ε_X=1/(n'+1)` for all `L≥n+1`, while isolated blocks `n+1` apart give `‖S‖≥⌊L/(n+1)⌋→∞`; a local RP scalar model with `n'ε_X=n'/(n'+1)<1` and unbounded `(BL)`.
- **`d`-dim first chaos (`PROVED`):** `ε_lin=1−(n'/(n'+1))^d~d/n'`, `‖S‖_lin=(n'+1)^d−n'^d`, `C_∂^lin→d` (`p=1` sharp; `p≥2` false in RP Gaussian block models).
- **Higher-`d` full-`L²` extremal (`CONJECTURE`/`NUMERICAL`, report):** candidate exact constant `ρ_d(n')=s_d(n')/(n'+1)^d=d/n'+O(n'^{-2})`, `s_d(n')=Σ_{r=1}^d C(d,r)(2^r−1)(n'−1)^{d−r}`; exhaustive `d=2,L≤4`, `d=3,L=2`, local search beyond; proof for `d≥2` remains `OPEN`. Nothing here proves 4D Wilson `(X_avg)`.

### 3.3 Boundary-rank counterexample (`COUNTEREXAMPLE` to report Thm 2(5)/Thm 3)

Exact frame `D_x=A_xA_x^*`, `A_xh=(I−P_T)E_{\mu'}[h|c]` with `h` over the **full** fine-exterior `L²(F'_x)` is valid (`PROVED`). The claimed factorization through two boundary fine states (`rank(D_x)≤q²=4` in 1D) is false: `g_x=(I−P_T)F` is not `σ(c_{T(x)})`-measurable; e.g. `F=c_0c_1`, `T={0}` gives `g_x=c_1(c_0−E[c_0|c_1])`, depending on `c_1∉T`. Exact rational/modular ranks (report/167; independently confirmed by report): `rank(D_x)=2^{L-|T|}` in tested 1D Ising cases - `L=4`: `8` (even `|T|=1`) and `4` (odd `|T|=2`); `L=6`: `≥32` and `≥16`; exponential in `L`, not `≤4`. The 4-boundary-function frame misses `D_x` by `2.2×10^{-5}`-`1.5×10^{-2}` while full-exterior frame matches to `≤3.5×10^{-18}`. Consequence: no `L`-independent finite boundary-rank H2/BL bound; report Thm 1 and Thm 2(1)-(4) remain valid; report Thm 2(5)/Thm 3 must not be cited.

### 3.4 Additional non-Wilson obstructions and scope (carried forward)

- RP Gaussian block/fibre model `‖ΣD_x‖~ (15/45632)(n')^4`, `ε_X≥15/1472`; coarse-product Gaussian `~ (15/4336)(n')^4`, `ε_X≥15/271` (report; `PROVED` algebra / `COUNTEREXAMPLE` to RP/coarse-law-only arguments; not local Wilson).
- Constrained hidden-fibre Gaussian `u~N(0,I_N−J_N/N)`, `c_y=u_y+v_y`: `‖S‖≥Nq(1−q)/(1+q)~ (15/272)(n')^4`, `ε_X≥(1−q)/2≥15/32` (report §5; `COUNTEREXAMPLE`, nonlocal).
- `(Loc)` false for finite-range positive Gibbs (1D Z2 hidden-Markov exact rational counterexample); `(BC_K)` with `L`-independent `K` false for actual Wilson `0≤β_W≤1/300` and for product Haar `β_W=0` (BL_BCK; report); `(WLE)_ξ` false at `β_W=0`; unweighted boundary-cluster routes must not be relaunched.
- `p=2` `(X_avg)` is false in RP Gaussian block models; literal `C_B≤1+K/n'` needs `p=2` or sharper shell cancellation `R=O(n'^3)`; `p=1` gives summable `C_B≤1+K/√n'`.
- All these obstructions are all-to-all/nonlocal or low-dimensional toy models and do **not** refute actual 4D SU(2) Wilson; actual `(BL)`/`p=1(X_avg)`/`(H2)` remain `OPEN` at every `β_W>0`.

---

## 4. Exact rational certificates and external certificate comparison

`src/checks.py` is pure Python 3 stdlib (`fractions.Fraction`, `collections.deque`), deterministic, no network. It builds the exact rational `L_x=4` Z2 tube orbit/conditional-expectation tables from first principles (`N_f=512` fine states, coarse dim `8`), and performs:

- **A0-A4 (`L_x=4`, `m=1/2` and `m=1/3`, exact `Fraction`):** `δ(m)=16/273` and `81/6643`; for every column anchor `x_0=0,1,2,3`, `D_x f=δ(I−P_T)f` for all four `b_h`-even basis indicators `{2k,2k+1}` and `D_x g=0` for all four `b_h`-odd basis vectors `{+1 at 2k,−1 at 2k+1}`. Summing with the `y_0` multiplicity 2 gives `S=δA` on `b_h`-even and `S=0` on `b_h`-odd.
- **A5-A6 exact rational PSD certificates:** symmetrized value-basis quadratic-form matrices `G_S`, `G_{δA−S}` admit exact symmetric `LDL^T` decompositions with all pivots positive/nonnegative (`G_S` rank 3, pivots positive; `δA−S` has 4 positive pivots and vanishing remainder), certifying `S≽0` and `δA−S≽0` exactly in `Q` (not floating point). Sample pivot `600/23387` (`m=1/2`), `129600/21795683` (`m=1/3`).
- **B1 variance-ratio lemma:** exact `Fraction` verification of `E[M]=m_c` and `C(s)=δ V_c(s)` for `r∈{1/10,1/4,1/3,1/2,2/3,9/10}` and both `s=±1`, `δ=r²/(1+r²+r^4)`.
- **C1-C3 table/formula:** 12 recorded Z2 tube table rows match `‖S‖=2L_xδ(m)`, `ε_X=δ(m)` (`max rel err 3.7×10^{-9}`); exact rational `m=1/2` table `128/273, 64/91, 256/273, 320/273`; `δ(1/2)=16/273`.
- **D1-D2:** exact 1D Ising `q_n(t)>0`, sum-of-squares/closed-form identity for `n=1,2,3`, `t∈{1/10,1/3,1/2,9/10}`, and exact ratio `q_1(1/2)/a_1(1/2)=29/189`.
- **E1-E4:** exact no-bypass constants `(2+8/n')^4`: `256` (`n'=4`), `10000/81` (`6`), `81` (`8`), limit check `16.0128…` at `n'=20000`.

Expected output `SUMMARY PASS=40 FAIL=0`; log in `checks.log`. Build time `<15 s` (typically `<1 s` on an unloaded machine; `/usr/bin/python3` 3.9.6).

**External certificate packages (credit/accuracy):**
- **Yi Yu, Zenodo 25530047** (*Certified bounds on the plaquette of 4D SU(3) lattice Yang-Mills at β=6*, created 2026-12-22, DOI 10.5281/zenodo.25530047; no licence listed → cite only, do not copy): per report survey, 16 exact rational certificates + two independent checkers; bounds `0.262983≤P≤0.721948` for all translation-invariant Gibbs states, narrower `0.428520≤P≤0.638572` under RP/loop equations & uniqueness; AI agents, no human peer review, no Lean, fixed spacing, no continuum/gap. Its certificate-plus-independent-checker format is the right model; we did **not** independently replay its 213 MB archive and use none of its numbers as inputs to E/H1/H2/P. Our §2/§4 certificates are independently derived and replayed exact rational arithmetic for the low-D Z2 testbed only.
- **rStation** (`https://rstation.ai/problems/yang_mills/papers`, 20 AI-generated preprints, #2/#4/#10/#11/#20; unrefereed, no explicit licence → cite URLs only): claimed exact rational/forced-Hessian/Dobrushin/purity constants (e.g. `β_W<9/56`, `1−Q≤1/69`, `1/450`) are fixed-spacing strong-coupling claims with no 4D continuum/gap proof; we do not rely on them. Our rational certificates were generated and checked independently.
- All other external items credited in report's `REPORT.md`/`HANDOFF.md` remain context only; no external result closes `(BL)`, `(X_avg)`, `(H2)`, or `(E)`.

---

## 5. Bridge: what this moves downstream

- **Targets moved:** (i) earlier working reports `OPEN` item "all-`L_x` Z2 tube formula" is now `PROVED` with exact `δ(m)` and exact `‖S‖`,`ε_X`; (ii) the separator taxonomy gains a `PROVED` interacting gauge-separator alongside the `PROVED` 1D product-Gaussian separator; (iii) the exact mechanism `D_x=δ(I−P_T)` on the `b_h`-even sector gives a sharp finite benchmark and a structural test for future low-D/intermediate-law computations (the scalar single-cube identity is exact there, unlike 1D Ising's boundary-rank failure and unlike actual 4D Wilson where boundary rank grows, `(Loc)`/`(BC_K)` fail, and no scalar contraction is known); (iv) exact rational PSD certificates (`S≽0`, `δA−S≽0`, rational pivots) supply a reproducible template for auditing finite rational claims in the style of Yi Yu/Zenodo 25530047 without treating external packages as authority.
- **Targets not moved (explicit):** Actual 4D SU(2) Wilson `(BL)` (`‖S‖≤C_∂ n'^3`), `p=1` `(X_avg)` (`ε_X≤B/n'`), `(H2)_diag`, `(BP_f)/(F)/(D)` at weak coupling/tuning, and the mass gap remain `OPEN`. On minimal/constant-aspect tori (v7 `L=2n+4`), a `p=1(X_avg)` proof would still imply `(BL)` via no-bypass (`C_∂≤256B→16B`), so the Z2 tube separation does not apply to the actual bounded-aspect Wilson tower; it confirms instead that the correct Wilson target is the normalized `p=1(X_avg)`/direct Schur inequality with aspect/scale-uniform constants, not literal volume-uniform BL, and that finite boundary rank/generic RP/coarse-law arguments cannot supply it. The surviving concrete Wilson targets remain (A) weighted boundary-layer `(LD)+(SC)` / `XAVG_RP (3.2)` with covering `O(n'^3)`, (B) exact Schur/leakage `δ_j^2=O(1/n_{j-1})` plus cross-angle bound, (C) Wilson pinning/curvature-coupling bound excluding hidden-holonomy obstruction laws.

---

## 6. Files and reproduction (`[internal archive]`)

| File | Contents |
|---|---|
| `REPORT.md` | this report (synthesis, proofs, labels, credit, bridge) |
| `src/checks.py` | pure-stdlib exact rational checks A0-E4; writes `checks.log` |
| `checks.log` | reproducible check output (`SUMMARY PASS=40 FAIL=0`) |
| `src/exact_z2.py` | exact `Fraction` `L_x=4` Z2 tube builder (`build_exact`, `SA_exact`) |
| `src/z2_ratio4.py` | `S−εA` numerical sanity at `L_x=4`, `m=0.1,0.2,0.5,0.8` (4 negative, 0 positive eigenvalues) |
| `src/z2_singlecube.py` | numerical single-cube `D_x=c_x(I−P_T)` confirmation (`L_x=4,6`, all `x_0`, `maxerr=0.0`) |
| `src/z2_eps_check.py` | exact `Fraction` variance-ratio table (origin of `δ=r²/(1+r²+r^4)`) |
| `src/explore_z2.py`, `src/z2_eigs.py`, `src/z2_ratio.py`, `src/walsh_check.py`, `src/test_z2.py`, `src/t.py` | exploratory diagnostics (not part of proof; kept for audit) |
| `pub/` / submission | created via `the release process/submit_public.py --wave report --slot report` (see final submission note) |

Reproduce: from `[internal archive]`: `python3 src/checks.py` (expects `/usr/bin/python3` 3.9+; pure stdlib); optional diagnostics `python3 src/z2_singlecube.py`.

---

## 7. Open items and blockers

1. **Actual 4D SU(2) Wilson:** `(BL)`, `p=1` `(X_avg)`, `(H2)_diag`, weak-coupling `(BP_f)/(F)/(D)`, `E`/mass gap - all `OPEN`; no breakthrough claim is made. No proof or counterexample generated here for actual Wilson.
2. **1D Ising interacting block-product:** full `p=1` `(X_avg)` uniform in `L` (all `β,n`) and uniform-in-`L` H2 constants remain `OPEN`; report's `ε_X≤1` is trivial, report single-cube contraction `ρ²<1` is numerical for `L≤6,β≤3` and only gives `L`-uniform `ε_X≤ρ²` (and `ρ²→5/9` at `β→∞`, so no uniform-in-`β` `p=1` at `n'=2`); do not overclaim.
3. **Product-Gaussian `d≥2` full-`L²` extremal** `S(O)≤ρ_d(n')A(O)` remains `CONJECTURE`/`OPEN` beyond `d=1`; `d=2` exhaustive `L≤4`, `d=3,L=2` only.
4. **Z2 tube `n'=4` wrap / square `4×4` / 2D SU(2) / 3D Z2 `4×2×2`:** exact all-`L_x` theorem proved only for `n'=2` tube; `n'=4` wrapping `L_y=2` and square tori remain `NUMERICAL`/`TOY`; no 3D/SU(2) nontrivial exact `C_∂` computed.
5. **External packages:** Yi Yu Zenodo 25530047 and rStation not replayed/copied (unlicensed/closed); their claims remain `CLAIMED`/unrefereed, no input to our proofs.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
