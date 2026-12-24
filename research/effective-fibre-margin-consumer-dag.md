# Effective fibre margin in the block-averaging consumer DAG: sharp replacement, strict hierarchy, and missing-estimate register

## Integrator card

| Field | Content |
|---|---|
| **Title** | Effective fibre margin `rho` in the block-averaging consumer DAG: sharp transport constant, strict hypothesis hierarchy, and updated missing-estimate register |
| **Ledger item moved** | Campaign C06-L7 (bridge to SDPI/Gram/mass-gap routeI: sufficient, necessary, or only conservative?) and the consumer-side cut of C06-L8 (actual-Wilson instantiation and exact missing-estimate list). Before: raw fibre-margin classification with `alpha_D` and `K_1=min(A_D,u-m)K_W/8`. After: range-compressed effective margin `rho`, strict hierarchy `(F_eff) < (F) < (S)`, effective Consumer Theorem with `(F)` redundant, `K_1=min(R_D,u-m)K_W/8`, machine-checked 27-node/29-edge consumer DAG, and failure certificates for every missing gate. |
| **Exact claims** | (1) **Effective transport** (`PROVED`, finite-block algebra): with `R=cl range C*` and `rho:=||(P_R D^{-1} P_R)|_R||=1/lambda_min(D|_R)` (`rho=0` if `C=0`), `kappa <= rho * W/n'^2`, and the constant is attained. Moreover `kappa = c_* W/n'^2` with `c_* <= rho <= alpha_D <= alpha_SDPI`, and on any block class containing the S1 tower, uniform `(W)=>M2` holds iff `sup rho<infinity`. (2) **Strict hierarchy** (`PROVED`): `(F_eff) rho<=R_D` is implied by `(F) alpha_D<=A_D`, which is implied by `(S) alpha_SDPI<=u-m`; both arrows are strict, with certified admissible witnesses (`rho=1`, `alpha_D=alpha_SDPI=1/eps->infinity`; and `T_c` with `rho=alpha_D=1`, `alpha_SDPI=1/(1-c^2)->infinity`). (3) **Effective Consumer Theorem** (`PROVED-CONDITIONAL`): `(W)`, `(S)`, `(B)` alone imply `kappa_j<=K_1/n_{j-1}`, `C_B^*`, dyadic `Gamma_k`, `BP` and the repaired gap, with sharp `K_1=min(R_D,u-m)K_W/8<= (u-m)K_W/8`; raw `(F)` is redundant. A certified witness gives an arbitrarily large constant gain (`100x` at `eps=1/100`), and the sample bound improves from `log Gamma<=7/12` (`varpi~0.279018`) to `log Gamma<=13/48` (`varpi~0.381372`). (4) **Updated DAG/register** (`PROVED-CONDITIONAL` structure): 27 nodes, 29 edges, acyclic; fibre-side inputs reach the block-averaging gap but have no path to the mass-gap route `(B_*)`, `E`, or constructive-existence gates `I1,I2,OPE,WARD,WIGHT`; mass-gap route does not reach mass-gap routeI; 17 missing gates with exact statements and failure certificates. (5) **Consumer erratum**: inherited "exact" digits `varpi=0.2790175986...` are wrong in the 8th decimal; exact is `0.279017572885...`; the certified interval `0.2790175<varpi<0.2790177` and corrected display survive. |
| **Labels** | Finite-block/algebra theorems, effective transport, sharpness and hierarchy witnesses: `PROVED`. Consumer chain for actual Wilson: `PROVED-CONDITIONAL`. Counterexamples/witnesses: `COUNTEREXAMPLE` in the stated finite-block or model classes. Actual 4D SU(2) Wilson inputs `(F_eff)`, `(F)`, `(W)`, `(S)`, `(B)`, `(H1)`, `(M4)`, endpoints and all mass-gap/existence gates: `OPEN`. |
| **Scope** | Exact finite-dimensional operator algebra and conditional consumer statements. **No actual 4D SU(2) Wilson estimate is proved** and no toy/model-class result is promoted to actual Wilson; the Clay problem remains open. |
| **Key constants** | `R=cl range C*`; `rho=1/lambda_min(D|_R)`; `s=W/n'^2=||C^*A^{-1/2}||^2`; `kappa<=rho s`; `K_1=min(R_D,u-m)K_W/8`; `K_1^*=n_0(1-a)^2/[4(1+a)]`; `C_B^*(n)=(1+K_0/n)(1+rK_1/(n-K_1))`, `r=u/m>1`; `Gamma_k<=exp(2K_inf/n_0+8rK_1^2/(3n_0^2))`, `K_inf=K_0+rK_1`, `n_0>=2K_1`; `varpi=min(1/2,1/u)/Gamma_k`; `m_*^{imp}=varpi/(16e^2 ell)`, `ell=n_0 frak a_0`. Samples: effective `log Gamma=13/48`, `Gamma~1.311056543`, `varpi~0.381371805`, `m_*^{imp}~0.003225816` (`ell=1`); raw `log Gamma=7/12`, `Gamma~1.792001826`, `varpi~0.279017573`. |
| **Files** | `REPORT.md` (this report), `CLAIM.md`, `checks.py` -> `checks.log` (pure Python 3 stdlib, deterministic, **800 PASS / 0 FAIL**, exit 0, includes negative/tamper controls). |
| **One-line public summary** | The sharp fibre-side input to the block-averaging consumer chain is the range-compressed effective margin `rho`, strictly weaker than the raw fibre margin and implied by the SDPI margin; the updated consumer theorem, strict hierarchy, DAG, and missing-estimate register are fully certified. |
| **Opening exploited** | The raw `alpha_D` transport bound is arbitrarily lossy when the coupling range misses soft fibre modes (hidden-channel witness), yet the previous consumer map carried `alpha_D` and did not express the effective margin, its strict hierarchy versus `(S)`, or its consequence that raw `(F)` is redundant in the complete consumer chain. |

---

## 0. Verdict at a glance

1. **The sharp transport coefficient is `rho`, not `alpha_D` (`PROVED`).** Let `T=[[A,C],[C^*,D]]>0` on `H_c direct-sum H_v`, `X:=C^*A^{-1/2}:H_c->H_v`, `W:=n'^2||X||^2`, `kappa:=||X^*D^{-1}X||`, `alpha_D:=1/lambda_min(D)`, `S_V:=D-C^*A^{-1}C`, `alpha_SDPI:=1/lambda_min(S_V)`. With `R:=cl range C* subset H_v` and
   \[
   \rho:=\|(P_R D^{-1}P_R)|_R\|=\frac{1}{\lambda_{\min}(D|_R)}\qquad(\rho:=0\text{ if }C=0),
   \]
   one has the sharp bound
   \[
   \boxed{\ \kappa\ \le\ \rho\,\frac{W}{n'^2}\ }
   \tag{0.1}
   \]
   and the constant is attained. Writing `s:=W/n'^2=||X||^2` and `c_*:=kappa/s` (`c_*:=0` if `X=0`),
   \[
   \kappa=\frac{c_*W}{n'^2},\qquad \frac{1}{\lambda_{\max}(D)}\le c_*\le \rho\le \alpha_D\le \alpha_{\rm SDPI}.
   \tag{0.2}
   \]
   On any block class containing the S1 tower (`A=1`, `C=1/n'`, `D=1/n'^2`), uniform `(W)=>M2` holds iff `sup rho<infinity` with sharp constant `sup rho`; `sup alpha_D<infinity` is sufficient but strictly stronger.

2. **Strict hypothesis hierarchy (`PROVED`).** Define `(F_eff): rho<=R_D`, `(F): alpha_D<=A_D`, `(S): alpha_SDPI<=u-m`. Then
   \[
   (S)\ \Longrightarrow\ (F)\ \Longrightarrow\ (F_{\rm eff}),
   \]
   and **neither converse holds**, even on admissible blocks with `0<=T<=c_0 I`:
   - `(F_eff)` holds while `(F)` and `(S)` fail: `n'=4`, `A=1`, `C=(1/4,0)`, `D=diag(1,eps)` gives `rho=1`, `W=1`, `kappa=1/16`, `alpha_D=alpha_SDPI=1/eps->infinity`.
   - `(F)` holds while `(S)` fails: `T_c=[[1,c],[c,1]]` gives `rho=alpha_D=1`, `alpha_SDPI=1/(1-c^2)->infinity` as `c->1`.

   Thus `(F)` is **not** the irreducible fibre-side consumer input; `(F_eff)` is strictly weaker, and `(S)` alone implies both.

3. **Effective Consumer Theorem (`PROVED-CONDITIONAL`).** On every rung `j=1..k` of a dyadic tower (`n_j=2n_{j-1}`, `n'=n_j`, `n_{j-1}>=2`), assume only
   - `(W) W_j<=K_W<infinity`;
   - `(S) alpha_{SDPI,j}<=u-m`, `m>0`, `u>=1/2`;
   - `(B) beta_{0,j}<=1+K_0/n_{j-1}`.

   Then automatically `rho_j<=u-m`, and with the sharper optional data `rho_j<=R_D` (or raw `alpha_{D,j}<=A_D`), setting
   \[
   K_1:=\frac{\min(R_D,u-m)K_W}{8}
   \]
   gives `kappa_j<=K_1/n_{j-1}` and the full chain
   \[
   C_{B,j}\le\Bigl(1+\frac{K_0}{n_{j-1}}\Bigr)\Bigl(1+\frac{rK_1}{n_{j-1}-K_1}\Bigr),\quad
   \Gamma_k\le\exp\!\Bigl(\frac{2K_\infty}{n_0}+\frac{8rK_1^2}{3n_0^2}\Bigr),
   \]
   \[
   BP(n_k,\varpi),\quad \varpi=\frac{\min(1/2,1/u)}{\Gamma_k},\quad m_*^{imp}=\frac{\varpi}{16e^2\ell}.
   \]
   **Raw `(F)` is redundant** in the complete consumer theorem; if `(S)` is not assumed, replace `(F)` by the strictly weaker `(F_eff)` in the transport slot. The improvement is strict and can be an unbounded factor in `K_1` (certified `100x` witness at `eps=1/100`).

4. **Updated consumer DAG and missing-gate register.** The machine-checked DAG has 27 nodes and 29 edges, is acyclic, and verifies: fibre-side inputs reach the block-averaging gap `m_*^{imp}`, `BP`, `Gamma` and the mass-gap routeI consumer, but have **no path** to the mass-gap route `(B_*)`/`E` or to constructive-existence gates `I1,I2,OPE,WARD,WIGHT`; mass-gap route does not reach mass-gap routeI; cross-wall edges `SC-W` and `FT-W` are independent `OPEN` gates, not outputs of the fibre-margin chain. Every missing gate has an exact statement and, where applicable, a certified failure witness (§4).

5. **Erratum to the inherited numeric display.** The previous bridge report quoted `varpi=(1/2)e^{-7/12}=0.2790175986...`; the correct value is `0.279017572885...` (wrong in the 8th decimal). The certified interval `0.2790175<varpi<0.2790177` and the instruction to use `>=0.2790175` (not `>=0.279018`) remain valid; `checks.log` §E certifies the corrected digits.

6. **Scope.** All exact statements above are finite-block algebra or conditional consumer statements. Actual 4D SU(2) Wilson inputs stay `OPEN`; no model-class or finite-block result is an actual-Wilson theorem.

---

## 1. Definitions and effective transport

Let `T=L'=[[A,C],[C^*,D]]` on `L^2(mu')=H_c direct-sum H_v`, with `A>0`, `D=D_block>0`, `0<=T<=c_0 I`. Write `S_V:=D-C^*A^{-1}C>0` (finite torus, finite `beta_W`). Definitions are as in earlier report/earlier report:

\[
W:=n'^2\|C^*A^{-1/2}\|^2,\quad
\kappa:=\|A^{-1/2}CD^{-1}C^*A^{-1/2}\|,\quad
\alpha_D:=\|D^{-1}\|=\frac1{\lambda_{\min}(D)},\quad
\alpha_{\rm SDPI}:=\frac1{\lambda_{\min}(S_V)}.
\]

Put `X:=C^*A^{-1/2}:H_c->H_v` (so `X^*=A^{-1/2}C`) and `R:=cl range C* = cl range X subset H_v`. If `R={0}` then `C=0`, `W=kappa=0`; set `rho=0`. Otherwise define

\[
\rho:=\|(P_R D^{-1}P_R)|_R\|=\frac{1}{\min_{0\ne x\in R}\langle x,Dx\rangle/\|x\|^2}=\frac{1}{\lambda_{\min}(D|_R)}.
\tag{1.1}
\]

**Lemma 1.1 (effective transport; `PROVED`).** `W/n'^2=||X||^2=s` and
\[
\kappa=\|X^*D^{-1}X\|\le \rho\,\|X\|^2=\rho\,\frac{W}{n'^2}.
\tag{1.2}
\]
*Proof.* For every unit `v in H_c`, `Xv in R`, hence `0<=<Xv,D^{-1}Xv><=rho||Xv||^2<=rho||X||^2`. Taking the supremum over unit `v` gives `||X^*D^{-1}X||<=rho||X||^2`. ∎

**Lemma 1.2 (exact chain and sharpness; `PROVED`).** Let `v_*` be a top right singular vector of `X` (so `||Xv_*||=||X||`). Then
\[
\kappa=\frac{c_*W}{n'^2},\qquad c_*:=\frac{\langle Xv_*,D^{-1}Xv_*\rangle}{\|X\|^2},\qquad
\frac{1}{\lambda_{\max}(D)}\le c_*\le \rho\le \alpha_D\le \alpha_{\rm SDPI}.
\tag{1.3}
\]
The bound (1.2) is attained whenever `Xv_*` lies in the top eigenspace of `D^{-1}|_R` (i.e. `D|_R v = lambda_min(D|_R)v`); in that case `c_*=rho` and `kappa=rho s`. `rho<=alpha_SDPI` follows from `S_V<=D` and `lambda_min(S_V)<=lambda_min(D)<=lambda_min(D|_R)=1/rho`.
*Proof.* `kappa=||X^*D^{-1}X||=sup_{||v||=1}<Xv,D^{-1}Xv>`, attained at a top singular vector; the lower bound is `||Xv||^2/lambda_max(D)`, the upper bound `rho||Xv||^2`; divide by `||X||^2`. The hierarchy `lambda_min(S_V)<=lambda_min(D)` uses `S_V=D-C^*A^{-1}C<=D`; `lambda_min(D)<=lambda_min(D|_R)` because `R` is a subspace of `H_v`. ∎

**Corollary 1.3 (sharp criterion and S1 witness; `PROVED`).** On any class of positive blocks containing, at each `n'`, the scalar family `A=1`, `C=1/n'`, `D=1/n'^2` (admissible in `0<=T<=c_0 I` iff `c_0>=1+1/n'^2`, e.g. on legal cube-Dirichlet tori with `c_0=(L/n)^4>1` and `n'` large):
\[
\sup_{n'}\rho<\infty \iff \text{uniform } (W)\Rightarrow M_2 \text{ with finite constant}.
\tag{1.4}
\]
*Proof.* Sufficiency is (1.2): `W<=K_W => kappa<=rho K_W/n'^2`. Necessity: the S1 family has `W=1`, `kappa=1`, `rho=alpha_D=n'^2`, so `kappa=1` violates any bound `kappa<=K_1/n'^2` with fixed `K_1` once `n'^2>K_1`; `rho` is unbounded. ∎

*Certified checks.* `checks.log` §A verifies (1.2)-(1.3) on: hidden-channel blocks (`n'=2,4,8`, `eps=1,1/2,1/100,1/1000`), scalar `T_c` blocks (`c=1/2,3/4,9/10,99/100`), S1 (`n'=2,4,8,16`), the `(W)`-failure block `A=C=D=1`, and a 2x2 diagonal block where `kappa<rho s` strictly (`kappa=1/2 < rho s=8/9`, `rho=alpha_D=2<alpha_SDPI=4`).

---

## 2. Strict hierarchy and consumer theorem

### 2.1 Hierarchy `(F_eff) < (F) < (S)` (`PROVED`)

Let `(F_eff): rho<=R_D`, `(F): alpha_D<=A_D`, `(S): alpha_SDPI<=u-m` (`m>0`).

**Proposition 2.1 (implications and strictness).**
1. `(S)=>(F)=>(F_eff)`.
2. `(F_eff)` does **not** imply `(F)` or `(S)`: for `n'=4`, `A=1`, `C=(1/4,0)`, `D=diag(1,eps)` (`0<eps<=1`):
   \[
   R=\operatorname{span}(e_1),\quad rho=1,\quad W=1,\quad \kappa=\tfrac1{16},\quad
   \alpha_D=\frac1\epsilon,\quad \alpha_{\rm SDPI}=\frac1{\min(15/16,\epsilon)},\quad T>0,\ T\le2I.
   \]
   At `eps=1/100`, `rho=1`, `W=1`, `kappa=1/16`, `alpha_D=alpha_SDPI=100`; therefore `(F_eff)` holds with `R_D=1` while `(F)` fails for every `A_D<100`, `(S)` fails for every `u-m<100`, and the effective transport `rho s=1/16` is exact whereas the raw bound `alpha_D s=100/16=25/4` is `100x` loose.
3. `(F)` does **not** imply `(S)`: for `T_c` (`A=D=1`, `C=c`, `0<c<1`),
   \[
   rho=\alpha_D=1,\quad W=n'^2c^2,\quad \kappa=c^2,\quad S_V=1-c^2,\quad \alpha_{\rm SDPI}=\frac1{1-c^2}=\frac{\alpha_D}{1-\kappa}.
   \]
   At `c=99/100`, `alpha_SDPI=10000/199>50` while `rho=alpha_D=1`. The `T_c` family also saturates the Schur bracket `alpha_SDPI<=alpha_D/(1-kappa)`.

*Proof.* `(S)=>(F)`: `alpha_D<=alpha_SDPI` because `S_V<=D` (earlier report/earlier report Thm 2.4). `(F)=>(F_eff)`: `D|_R>=lambda_min(D)I_R`, so `rho=1/lambda_min(D|_R)<=1/lambda_min(D)=alpha_D`. Strictness by direct substitution in the two families; `T>0` for the first family because its Schur complement `diag(15/16,eps)>0`, and `T<=2I` because `2I-D=diag(1,2-eps)>=I>0` and `(2I-A)-C(2I-D)^{-1}C^* = 1 - (1/16)/(2-eps) > 0` for `eps<=1`. ∎

**Consequence.** The fibre-side hypothesis hierarchy is a strict chain of three levels:
\[
\underbrace{(F_{\rm eff})}_{R_D}\ \Longleftarrow\ \underbrace{(F)}_{A_D}\ \Longleftarrow\ \underbrace{(S)}_{u-m}.
\]
Neither `(F)` nor `(F_eff)` can replace `(S)`. Conversely `(S)` implies both, so raw `(F)` is redundant once `(S)` is assumed.

### 2.2 Effective Consumer Theorem (`PROVED-CONDITIONAL`)

**Theorem 2.2.** Fix a dyadic tower `n_j=2^j n_0`, `L_j=2^j L_0`, `n'_j=n_j`, `n_{j-1}>=2`. On every rung `j=1..k` assume:
- `(W) W_j<=K_W<infinity`;
- `(S) alpha_{SDPI,j}<=u-m` with `m>0`, `u>=1/2`;
- `(B) beta_{0,j}<=1+K_0/n_{j-1}`.

Let `R_D` be any uniform bound on the effective margin (`rho_j<=R_D`; if only raw fibre margin `alpha_{D,j}<=A_D` is known take `R_D=A_D`; if neither is known take `R_D=u-m`, which is implied by `(S)` via `rho_j<=alpha_D,j<=alpha_SDPI,j`). Set
\[
K_1:=\frac{\min(R_D,u-m)K_W}{8}.
\tag{2.1}
\]
Then for `r:=u/m>1`, `K_inf:=K_0+rK_1`, and all rungs with `n_{j-1}>K_1`,
\[
\kappa_j\le\frac{K_1}{n_{j-1}},
\qquad
C_{B,j}\le\Bigl(1+\frac{K_0}{n_{j-1}}\Bigr)\Bigl(1+\frac{rK_1}{n_{j-1}-K_1}\Bigr),
\tag{2.2}
\]
\[
\Gamma_k\le\exp\!\Bigl(\frac{2K_\infty}{n_0}+\frac{8rK_1^2}{3n_0^2}\Bigr)\quad(n_0\ge2K_1),
\tag{2.3}
\]
and Corollary 102 gives `BP(n_k,varpi)` with `varpi=min(1/2,1/u)/Gamma_k` and the repaired gap `m_*^{imp}=varpi/(16e^2 ell)`, `ell=n_0 frak a_0`.

*Proof.* By Proposition 2.1, `(S)` gives `alpha_D,j<=u-m`, hence `rho_j<=min(R_D,u-m)` (or take `R_D=A_D` for raw `(F)`). By Lemma 1.1,
\[
\kappa_j\le\rho_j\frac{W_j}{n_j^2}\le\min(R_D,u-m)K_W\cdot\frac1{4n_{j-1}^2}\le\frac{\min(R_D,u-m)K_W}{8n_{j-1}}=\frac{K_1}{n_{j-1}},
\]
using `n_j=2n_{j-1}` and `n_{j-1}>=2` in the last step. The Gram frontier, dyadic product, Corollary 102 and gap chain are the exact algebra of the sharp block lemma and earlier report Thm 5.1 with `K_1` as above. ∎

**Corollary 2.3 (raw `(F)` redundant; effective-only restatement).** The complete consumer theorem holds without assuming `(F)` or `(F_eff)`: `(S)` implies `rho<=u-m`, so `K_1=min(R_D,u-m)K_W/8` is available with `R_D=u-m` (or with any sharper effective bound). If `(S)` is dropped, the exact minimal replacement is `(F_eff)` with `K_1=min(R_D,u-m)K_W/8`; `(F)` is only one sufficient bound on `R_D`, never necessary. ∎

**Corollary 2.4 (monotone gain).** `C_B^*(n)` is strictly increasing in `K_1` for `n>K_1` (`d/dK_1[rK_1/(n-K_1)]=rn/(n-K_1)^2>0`), so every strict improvement `rho<alpha_D` strictly lowers `C_B`, `Gamma`, and raises `varpi` and `m_*^{imp}`. ∎

### 2.3 Certified arithmetic and strict gain

**Sample A** (`n_0=2`, `a=0`, `u=2`, `m=1`, `K_0=0`, `K_W=1`, `r=2`, `K_1^*=1/2`):

| Input | `K_1` | `K_inf` | `log Gamma` | `Gamma` (interval) | `varpi` (interval) | `m_*^{imp}` (`ell=1`) |
|---|---|---|---|---|---|---|
| Effective `R_D=1` | `1/8` | `1/4` | `13/48` | `1.311056542...` | `0.381371804...` (certified `0.3812<...<0.3814`) | `>0.0032258` |
| Raw report sample `A_D=2` | `1/4` | `1/2` | `7/12` | `1.792001825...` | `0.2790175728...` (certified `0.2790175<...<0.2790177`) | `>0.00235` |

Both satisfy `K_1<=K_1^*=1/2`; the effective route improves `log Gamma` by `7/12-13/48=5/16=0.3125`, i.e. `Gamma` and `varpi` by a factor `exp(5/16)=1.367...`, exactly because `rho=1<alpha_D=2`. (The certified effective gap lower bound is `0.003225816...`; the raw certified gap lower bound is `>0.00235`; the effective gap exceeds the raw gap by the same factor `exp(5/16)`.) For a second `(S)` setting `u=3,m=1,r=3,K_0=0`, the effective route gives `K_1=1/8`, `K_inf=3/8`, `log Gamma=13/32`, `Gamma~1.5011778`, `varpi=min(1/2,1/3)/Gamma~0.22204787`.

**Sample B (arbitrarily lossy raw constant; `100x`).** The hidden-channel block `n'=4`, `A=1`, `C=(1/4,0)`, `D=diag(1,1/100)` has `W=1`, `kappa=1/16`, `rho=1`, `alpha_D=alpha_SDPI=100`. Effective `K_1=rho K_W/8=1/8`; raw-derived `K_1=100K_W/8=25/2=12.5`. The raw constant exceeds `K_1^*=1/2` and violates the Gram-frontier domain `n_{j-1}>K_1` at `n_0=2`; the effective constant gives `K_1=1/8<=K_1^*` and `n_0=2>1/8`. More generally `alpha_D/rho` can be any prescribed factor via `eps=rho/alpha_D`.

**earlier report interaction (consumer reading, read-only opening).** The sibling P3 opening claims the sharp Schur ceiling under `(F)` and `(W)`: `alpha_SDPI<=a_0/(1-a_0 K_W/n'^2)` when `a_0 K_W<n'^2` (this is immediate from `alpha_SDPI<=alpha_D/(1-kappa)` and `kappa<=a_0K_W/n'^2`), attained on the scalar `T_c` family (`a_0=1`, `K_W=n'^2c^2`, ceiling `1/(1-c^2)=alpha_SDPI`; certified in `checks.log` §C6). Consumer consequence: fibre margin plus weighted coherence alone can bound the SDPI margin only inside the region `a_0 K_W<n'^2`, and the implied bound degenerates as `a_0 K_W/n'^2 -> 1`; outside that region no finite `(S)` margin follows from `(F)+(W)` alone, so the effective Consumer Theorem must assume `(S)` (or a separate direct `rho` bound) as a primitive input.  At `a_0 K_W>=n'^2` the bracket denominator is nonpositive and the implied `(S)` bound is vacuous; we do not claim more than this vacuity.

---

## 3. Consumer DAG, edge table, and missing hypotheses

### 3.1 Exact edge table (accepted C06 outputs -> consumer)

| Edge | Consumer input(s) | Exact output / constant | Label | Missing for actual Wilson |
|---|---|---|---|---|
| E1 sandwich | `T=[[A,C],[C*,D]]`, `0<=T<=c_0I` | `W/(c_0n'^2)<=kappa<=alpha_D W/n'^2` | `PROVED` | - |
| E1' effective transport | `T>0`, `R=cl range C*`, `rho=1/lambda_min(D|_R)` | `kappa<=rho W/n'^2`, sharp; `kappa=c_*W/n'^2` | `PROVED` | - |
| E2 effective fibre + coherence | `(F_eff) rho<=R_D`, `(W) W<=K_W` | `kappa<=R_DK_W/(4n_{j-1}^2)<=K_1/n_{j-1}`, `K_1=R_DK_W/8` | `PROVED` algebra; `PROVED-CONDITIONAL` Wilson | `(F_eff)`, `(W)` |
| E2raw raw fibre + coherence | `(F) alpha_D<=A_D`, `(W)` | same with `A_D` replacing `R_D`; strictly weaker when `rho<A_D` | `PROVED-CONDITIONAL` | `(F)`, `(W)` |
| E2'' SDPI redundancy | `(S) alpha_SDPI<=u-m` | `rho<=alpha_D<=u-m`; `K_1=min(R_D,u-m)K_W/8` | `PROVED` algebra | `(S)` |
| E2' coherence route | `R_coh<=Cn'^3`, `(F_eff)` | `kappa<=rho C/n'=rho C/(2n_{j-1})`; `C=2`: `K_1=rho`; `C=1` (gapped): `K_1=rho/2` | `PROVED-CONDITIONAL` | `(F_eff)`; residual coherence lemma for `C=1` |
| E3 sharp block | positive block `T` | `delta^2<=alpha beta kappa`, `alpha=alpha_SDPI`, `beta=beta_0/(1-kappa)` | `PROVED` | - |
| E4 sharp Gram frontier | `alpha<=u-m`, `beta_0<=1+K_0/n`, `kappa<=K_1/n`, `n>K_1` | `C_B^*(n)=(1+K_0/n)(1+rK_1/(n-K_1))`, `r=u/m>1` | `PROVED` algebra | `(S),(B),(W)` |
| E5 margin + product | `u=1+a+m`, `alpha<=1+a` | `K_1^*=n_0(1-a)^2/[4(1+a)]` (`0<=a<1`); boundary/interior `varpi_max`; `logGamma_k<=2K_inf/n_0+8rK_1^2/(3n_0^2)` | `PROVED` algebra | - |
| E6 Cor. 102 | `(H1)`, `S(n_j,n_{j-1})`, `C_{A,j}<=C_A`, `prod C_{B,i}<=Gamma` | `BP(n_k,varpi)`, `varpi=min(1/2,1/C_A)/Gamma` | `PROVED-CONDITIONAL` | `(H1)`, uniform `C_A,Gamma` |
| E7 repaired gap | `BP(n_k,varpi)`, Def.-44 limit, regularity, nontriviality | `m_*^{imp}=varpi/(16e^2 ell)`, `ell=n_0 frak a_0` | `PROVED-CONDITIONAL` | `Def44_limit`, `ThmAprime_regularity`, `nontriviality`, `boundedZ_AC` |
| E8 mass-gap route (mass-gap route) | - | `E <=> (B_*)`: `theta_N^{cub}(s)<=e^{x_*}-1`, `x_*` root of `2 sum_{i=0}^3 2^{3-i} log(1+(e^{3^i x}-1)^2)=2/137`, `x_*=0.002711571818...` | `PROVED-CONDITIONAL` / `QUOTE` | `(B_*)`, `FVC`, `R47`, `R_F1`; **no C06 input** |
| E9 cross-wall | independent `SC-W`, `FT-W` | `SC-W`: single-slice spatial fibre+Schur bounds at all scales; `FT-W`: finite-box thermal/multiplicity/unique-vacuum trace bound | `OPEN` | `SC-W`, `FT-W`; **not outputs of C06 or of the chain** |
| E10 existence | `I1`, `I2`, `E` | `I1->OPE`; `I2->FT->WARD`; `E->E4`, `E+I2->E1S->WIGHT` | `PROVED-CONDITIONAL` | `I1`, `I2`, `E`; **no C06 input** |

### 3.2 Graph structure (`checks.log` §D)

The machine-checked graph has **27 nodes / 29 directed edges** (edges point from input to consumer):
- Fibre-side nodes: `sandwich_T`, `eff_transport`, `rho_hierarchy`, `w_coh`, `fibre_F`, `eff_margin`, `sdpi_margin`, `coarse_excess`, `kappa_bound_K1`.
- mass-gap routeI (block-averaging route) nodes: `sharp_gram_frontier`, `dyadic_product_Gamma`, `cor102_BP`, `gap_mstar_imp`, `wallII_consumer`.
- mass-gap route (mass-gap route) nodes: `wallI_Bstar`, `wallI_theta`, `wallI_E`.
- Independent cross-wall gates: `cross_SCW`, `cross_FTW`.
- Constructive-existence nodes: `existence_I1`, `existence_I2`, `existence_E`, `OPE`, `FT`, `WARD`, `WIGHT`.

Verified properties (all PASS in `checks.py` §D):
1. Every edge endpoint exists; no self-loops; Kahn topological order covers all 27 nodes (acyclic).
2. Every `PROVED` node has empty missing-tuple; every `PROVED-CONDITIONAL`/`OPEN` node names at least one missing gate; no actual-Wilson node is labelled `PROVED`.
3. `eff_margin`, `fibre_F`, `sdpi_margin`, `w_coh`, `kappa_bound_K1` reach mass-gap routeI sinks (`gap_mstar_imp`, `cor102_BP`, `dyadic_product_Gamma`, `wallII_consumer`) but have **no path** to `wallI_Bstar`, `wallI_E`, `existence_I1`, `existence_I2`, `existence_E`, `OPE`, `WARD`, `WIGHT` (and likewise for `sandwich_T`, `eff_transport`, `rho_hierarchy`, `coarse_excess`).
4. `sdpi_margin` reaches both `fibre_F` and `eff_margin`; `fibre_F` reaches `eff_margin`; `fibre_F` does not reach `sdpi_margin`; `eff_margin` reaches neither `fibre_F` nor `sdpi_margin`.
5. `wallI_Bstar` reaches neither mass-gap routeI nor existence nodes; `wallII_consumer` is terminal; cross-wall gates feed `wallI_E` independently.
6. All 17 missing-gate names appearing in the graph are in the failure-certificate register.

### 3.3 Missing-hypothesis register and failure certificates

All gates are `OPEN` for actual finite-`beta` 4D SU(2) Wilson along the dyadic/weak-coupling tower and intermediate laws unless labelled otherwise.

| Gate | Exact statement | Edge | Status / failure certificate |
|---|---|---|---|
| `(F_eff)` | uniform `rho_j<=R_D<infinity` on every rung and intermediate law | E1', E2, E2' | `OPEN` actual Wilson. Fails in S1 tower: `rho=n'^2->infinity`, `W=1`, `kappa=1` |
| `(F)` | uniform `alpha_{D,j}<=A_D<infinity` | implies `(F_eff)` | `OPEN`; fails in hidden-channel block `rho=1`, `alpha_D=1/eps->infinity`, and local `SU(2)xZ2` model |
| `(W)` | uniform `W_j=n_j'^2||C_j^*A_j^{-1/2}||^2<=K_W` | E2, E2' | `OPEN`; fails in block `A=C=D=1`: `W=n'^2->infinity`, `rho=1`, `kappa=1`; product-Gaussian testbed `K_W=1` conditional, 4-star `K_W>=1` |
| `(S)` | uniform `alpha_{SDPI,j}<=u-m`, `m>0`, `u>=1/2` | E2'', E4, E6 | `OPEN`; fails on `T_c` with `rho=alpha_D=1`, `alpha_SDPI=1/(1-c^2)->infinity`; earlier report ceiling restricts what `(F)+(W)` alone can supply |
| `(B)`=`(M1)` | `beta_{0,j}<=1+K_0/n_{j-1}` | E4, E5 | `OPEN`; strong-coupling scale-independent positive excess cannot iterate as `1+K/n` |
| `(M2)` | uniform leakage `kappa_j<=K_1/n_{j-1}^2` or `<=K_1/n_{j-1}` | E2->E4 | `OPEN` actual Wilson; supplied conditionally by `(F_eff)+(W)` at the `1/n` scale |
| `(M4)` | uniformity of `(M1)-(M3)` over all intermediate non-Wilson laws and weak-coupling tuning | E5->E6 | `OPEN`; strong-coupling `C_B=1+18beta_W+...` iterates to `(1+18beta_W)^k`, failing `1+K/n` once `n>K/(18beta_W)` |
| `(H1)` | `BP(n_0,1/2)` on the base coarse law | E6 | `PROVED-CONDITIONAL`/`QUOTE`; actual-Wilson base open unless Cor. 166 hypotheses invoked |
| `Def44_limit`, `ThmAprime_regularity`, `nontriviality`, `boundedZ_AC` | diagonal Def.-44 limit, regularity, nontriviality, bounded-`Z`/AC | E7 | `OPEN` actual Wilson |
| `(B_*)` | `theta_N^{cub}(s)<=e^{x_*}-1` for all `N>=K`, `S_N=sL^N`, `x_*=0.002711571818...` | E8 | `OPEN`; no fibre-margin input |
| `SC-W` | single-slice spatial fibre+Schur bounds at all scales and intermediate laws | E9 | `OPEN`; independent cross-wall gate |
| `FT-W` | finite-box thermal/multiplicity/unique-vacuum trace bound | E9 | `OPEN`; independent cross-wall gate |
| `I1` | joining-scale history-weighted local-norm conditional expectation of born coefficients | E10 | `OPEN`; no C06 edge |
| `I2` | increment-birth bound `(IB)` / OPE of residual with coincident subtractions | E10 | `OPEN`; no C06 edge |
| `E` | Hypothesis 10.16 / mass-gap seed | E10 | `OPEN`; no C06 edge |
| `Bstar`,`E_wallI`,`FVC`,`R47`,`R_F1` | mass-gap route stability/reading gates | E8/E10 | `OPEN` source-reading residuals; no C06 edge |
| `CM/SO` (model-level obstruction) | common-mode elimination or summable seam Gram | coherence all-`g` | `OPEN` actual Wilson; dense reflection-positive Gaussian gives `R_coh=720/47=15.319...` at `N=16,V=1,M=16` and `Theta(n'^4)`, `R_coh/n'^3=Theta(n')` (`checks.log` §D certifies `720/47>15`) |
| hidden-layer / layered hidden-holonomy witnesses | local hidden `SU(2)xZ2`: `lambda_min(D_block)<=96 r n'^4 e^{-2beta_2}`; layered pure-link `E'(f_4)=0`, `C_A=infinity` | C06-L4 scope | `COUNTEREXAMPLE` in stated non-Wilson classes only; not actual Wilson |

**What fibre margin does not supply.** `(B_*)`, `FVC`, mass-gap route, and the constructive-existence gates `I1,I2,E` do not consume `alpha_D`, `rho`, `D_block`, `W`, or `T` at all; `SC-W` and `FT-W` are separate Wilson-specific bridges. The complete answer to C06-L7 is therefore: **the sharp fibre-side consumer input is the effective margin `rho`, jointly sufficient with `(W)` for `kappa`/M2 with exact constant `rho`, strictly weaker than raw fibre margin `alpha_D` and implied by the SDPI margin `(S)`; raw `(F)` is redundant in the full consumer theorem; no fibre-side quantity feeds the mass-gap route or constructive existence.**

---

## 4. Ledger move, next-wave targets, and remaining OPEN items

**C06-L7 (moved).** Before: raw-`alpha_D` three-way classification with `K_1=min(A_D,u-m)K_W/8`. After: sharp effective-margin classification with strict hierarchy `(F_eff)<(F)<(S)`, effective transport `kappa<=rho W/n'^2`, effective Consumer Theorem with raw `(F)` redundant, exact sharpness and strict-gain witnesses, and certified DAG separation from mass-gap route/existence. **C06-L8 (consumer side).** Updated missing-hypothesis register (17 named gates), failure certificates, and earlier report Schur-ceiling interaction.

**Remaining OPEN items (actual 4D SU(2) Wilson).**
1. `(F_eff)`: uniform `rho_j<=R_D` on the actual Wilson dyadic tower and all intermediate laws. Since `(F_eff)` can hold while `(F)` fails (hidden-channel witness), it is the strictly weaker and correct consumer target; alternatively prove the directly weaker `c_*<=C` bound (`kappa=c_*W/n'^2`).
2. `(W)`: uniform weighted coherence `W_j<=K_W` for actual Wilson, or the `R_coh<=C n'^3` route with residual `C=1` lemma (weaker constant `K_1=rho C/2`).
3. `(S)`: uniform SDPI margin `alpha_SDPI<=u-m`; once proved, `rho<=u-m` and the effective transport is automatic, with no separate fibre-margin theorem needed.
4. `(B)`, `(H1)`, `(M4)`, endpoint regularity, and cross-wall `SC-W`/`FT-W`; all remain `OPEN` and none follows from fibre-side bounds alone.
5. No actual-Wilson counterexample is known; all model-class witnesses (hidden `SU(2)xZ2`, layered pure-link, dense RP Gaussian, 4D Z2 Ising spin, `T_c`, S1) stay strictly inside their stated model classes.

**Scope reminder.** Nothing here proves an actual 4D SU(2) Wilson estimate, a mass gap, or any top-tier/a breakthrough claim; all finite-block, model-class and conditional results are labelled as such.

---

## 5. Files and reproducibility

All files in `the working archive report/`; pure Python 3 stdlib, deterministic, no network, no external packages.

- `checks.py` -> `checks.log`: **800 PASS / 0 FAIL**, exit 0. Sections: A effective transport/sharpness witnesses (hidden channel, `T_c`, S1, `(W)` failure, 2x2 strict block, chain `c_*<=rho<=alpha_D<=alpha_SDPI`); B strict hierarchy separations and scan; C Consumer Theorem constants, rigorous rational `exp` intervals, sample comparisons, `100x` witness gain, earlier report scalar ceiling, monotonicity, `K_1^*`; D 27-node/29-edge DAG integrity, acyclicity, reachability separation, labels, missing-gate register and failure certificates; E inherited-sample errata and sanity/tamper controls.
- `REPORT.md` (this report); `CLAIM.md`.

Run from the report directory: `python3 checks.py > checks.log` (exit 0).

**Credits and inputs (read-only).** Internal seed/bridge algebra: earlier report/earlier report/earlier report and earlier report (sandwich, Schur bracket, ragged raw-margin consumer map, failure constants); sibling earlier report opening (effective-range/Schur-ceiling P3 program, consumed read-only); report C06 dossier/ledger errata; standard external inequality context only as recorded in seeds. No external material copied; no unlicensed repository material used.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
